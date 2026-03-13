clearvars
% Cold worked
diam = 12;     % mm
c = 40;       % mm
s = 150;      % mm
fr = 0.056;
Es = 200000;  % MPa
Ec = 30000;   % MPa
n  = Es/Ec;
rho = 1/100;
fsy = 550;   % fsm pour ksy, fsk pour ksu  % MPa
fsu = 710;   % ftm pour ksy, ftk pour ksu  % MPa
fc  = 58;    % fcm pour ksy, fck pour ksu  % MPa
fct = 0.3*fc^(2/3);

kb_c  = min(0.5 + 0.5*c/diam, 1);
kb_s  = min((s - diam)/(5*diam), 1);
kb_fr = min(0.55 + 8*fr, 1);

taub0 = kb_fr*kb_c*kb_s*(0.6*fc^(2/3));
taub1 = taub0/2;

Esh     = 6;          
epsisu  = 5/100;
epsisy  = 0.2/100;
epsish  = 0.2/100;    
l0 = (diam*fct*(1-rho))/(4*taub0*rho);
% longueur moyenne des fissures
%srm = 1.5*l0; 
srm     = 200;         % mm
kb      = 2/1000;
ka      = kb;
alpha_h = (log((epsisu - fsu/Es)/ka)) / (log(fsu/fsy));
kc      = fsy/(kb^(1/alpha_h));

% --- Choisis ici ta valeur de sigma_s,max ---
sigmasmax = 550;   % fsm pour ksy, ftk pour ksu  MPa  <--- modifie cette valeur

% Seuil de changement de formule
lim2 = fsy + (2*taub1*srm)/diam;

% Calcul de epsism (pièce-par-pièce) pour CE sigma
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
    error('sigmasmax dépasse fsu (%.1f MPa). Choisis une valeur <= fsu.', fsu);
end

% (Optionnel) calcul de epsis et kappa_s pour ce sigma
epsis   = (sigmasmax/Es) + (sigmasmax/kc)^alpha_h;
kappa_s = epsism / epsis;

% Affichage des résultats
fprintf('Pour sigma_s,max = %.1f MPa :\n', sigmasmax);
fprintf('  epsis  = %.6f (-)\n', epsis);
fprintf('  epsism = %.6f (-)\n', epsism);
fprintf('  kappa_s = epsism/epsis = %.4f (-)\n', kappa_s);
