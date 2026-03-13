clearvars
%% --- Paramètres géométriques et matériaux ---
diam = 16;  c = 40;  s = 200;  fr = 0.057;
Es = 200000; Ec = 30000; n = Es/Ec; 
rho = 1/100;
fsy = 500;  fsu = 600;  fc = 32;
fct = 0.3*fc^(2/3);

kb_c  = min(0.5 + 0.5*c/diam, 1);
kb_s  = min((s - diam)/(5*diam), 1);
kb_fr = min(0.55 + 8*fr, 1);

taub0 = kb_fr * kb_c * kb_s * (0.6*fc^(2/3));
taub1 = taub0 / 2;

% Loi bilinéaire acier
Esh     = 6000;          % MPa
epsisu  = 0.10;          % 10%
epsisy  = fsy/Es;        % déformation à la limite d'élasticité
epsish  = epsisy;        % même palier
l0      = (diam*fct*(1-rho))/(4*taub0*rho);
%srm     = 1.5*l0;    
srm     = 200;           % longueur moyenne de fissures

% === Choisir UNE valeur de déformation acier (εs) ===
epsis = 0.04347;   % <--- modifie ici (par ex. 0.004 = 4‰)

% --- Inversion de la loi bilinéaire pour trouver σ_s,max ---
if epsis <= epsisy
    sigmasmax = Es * epsis;                                   % zone élastique
elseif epsis <= epsisu
    sigmasmax = fsy + Esh * (epsis - epsisy);                 % zone écrouissage
else
    sigmasmax = fsu;                                          % saturation (plateau)
end

% --- Calcul de ε_sm selon σ_s,max ---
lim2 = fsy + (2*taub1*srm)/diam;

if sigmasmax <= fsy
    % Zone 1
    epsism = sigmasmax/Es - (taub0*srm)/(Es*diam);

elseif sigmasmax <= lim2
    % Zone 2
    epsism = (((sigmasmax - fsy)^2)*diam)/(4*Esh*taub1*srm) * ...
             (1 - (Esh*taub0)/(Es*taub1)) ...
           + (((sigmasmax - fsy)/Es)*(taub0/taub1) + ...
              (epsisy - (taub0*srm)/(Es*diam)));

elseif sigmasmax <= fsu
    % Zone 3
    epsism = (sigmasmax - fsy)/Esh + (epsisy - (taub1*srm)/(Esh*diam));
else
    % au-delà de fsu
    epsism = (sigmasmax - fsy)/Esh + (epsisy - (taub1*srm)/(Esh*diam));
end

% --- Résultats ---
kappa_s = epsism / epsis;

fprintf('Pour epsis = %.6f (-):\n', epsis);
fprintf('  sigma_s,max = %.2f MPa\n', sigmasmax);
fprintf('  epsism      = %.6f (-)\n', epsism);
fprintf('  kappa_s     = %.4f (-)\n', kappa_s);

lim2 = fsy + (2*taub1*srm)/diam