clearvars % Faux dans la définiton de Es => ne prend pas défo plastique de 2 pour mille a espsi s y 
% --- Paramètres géométriques et matériaux ---
diam = 8;     % mm
c = 40;       % mm
s = 200;      % mm
fr = 0.040;
Es = 200000;  % MPa
Ec = 30000;   % MPa
n  = Es/Ec;
rho = 1/100;
fsy = 550;    % MPa
fsu = 710;    % MPa
fc  = 58;     % MPa
fct = 0.3*fc^(2/3);

kb_c  = min(0.5 + 0.5*c/diam, 1);
kb_s  = min((s - diam)/(5*diam), 1);
kb_fr = min(0.55 + 8*fr, 1);

taub0 = kb_fr*kb_c*kb_s*(0.6*fc^(2/3));
taub1 = taub0/2;

% Paramètres matériau acier formé à froid
Esh     = 6;          % module d’écrouissage (MPa, ici symbolique)
epsisu  = 1/100;      % déformation max (5%)
epsisy  = 0.27/100;    % déformation à la limite élastique
epsish  = 0.2/100;    % début écrouissage
l0 = (diam*fct*(1-rho))/(4*taub0*rho);
% longueur moyenne des fissures
%srm = 1.5*l0; 
srm     = 200;        % mm (longueur moyenne fissures)
kb      = 2/1000;
ka      = kb;
alpha_h = (log((epsisu - fsu/Es)/ka)) / (log(fsu/fsy));
kc      = fsy / (kb^(1/alpha_h));

% === Choisir UNE valeur de déformation acier ===
epsis = fsy/Es;   % <-- modifie ici (exemple : 1% = 0.01)

% --- Inversion de la loi matériau pour trouver sigma_s,max ---
% Loi : epsis = sigma/Es + (sigma/kc)^alpha_h
% On résout cette équation numériquement pour sigma (scalaire)

fun = @(sigma) (sigma/Es) + (sigma/kc)^alpha_h - epsis;
sigmasmax = fzero(fun, fsy);   % point de départ raisonnable fsy

% Vérification du domaine
if sigmasmax < 0 || sigmasmax > fsu
    warning('σ_s,max = %.1f MPa hors domaine [0, %.1f].', sigmasmax, fsu);
end

% --- Calcul de epsism (pièce-par-pièce) selon sigmasmax ---
lim2 = fsy + (2*taub1*srm)/diam;

if sigmasmax <= fsy
    epsism = (sigmasmax/Es) ...
           - (taub0*srm)/(Es*diam) ...
           + (diam/(2*taub0*srm)) * (1/((alpha_h+1)*(kc^alpha_h))) * ...
             ( sigmasmax^(alpha_h+1) - (sigmasmax - (2*taub0*srm)/diam)^(alpha_h+1) );

elseif sigmasmax <= lim2
    epsism = ( diam/(4*Es*taub1*srm) ) * ...
             ( (sigmasmax - fsy)^2 * (1 - taub0/taub1) ...
               + (2*Es)/((alpha_h+1)*(kc^alpha_h)) * ...
                 ( sigmasmax^(alpha_h+1) ...
                   - fsy^(alpha_h+1)*(1 - taub1/taub0) ...
                   - (taub1/taub0) * ( fsy + (taub0/taub1)*(sigmasmax - fsy) - (2*taub0*srm)/diam )^(alpha_h+1) ) ) ...
             + (taub0/taub1) * ( (sigmasmax/Es) - (fsy/Es)*(1 - taub1/taub0) ) ...
             - (taub0*srm)/(Es*diam);

elseif sigmasmax <= fsu
    epsism = (sigmasmax/Es) ...
           - (taub1*srm)/(Es*diam) ...
           + (diam/(2*taub1*srm)) * (1/((alpha_h+1)*(kc^alpha_h))) * ...
             ( sigmasmax^(alpha_h+1) - (sigmasmax - (2*taub1*srm)/diam)^(alpha_h+1) );
else
    error('sigmasmax dépasse fsu (%.1f MPa).', fsu);
end

% --- Calcul de kappa_s ---
kappa_s = epsism / epsis;

% --- Affichage des résultats ---
fprintf('Pour epsis = %.6f (-):\n', epsis);
fprintf('  sigma_s,max = %.2f MPa\n', sigmasmax);
fprintf('  epsism      = %.6f (-)\n', epsism);
fprintf('  kappa_s     = %.4f (-)\n', kappa_s);
