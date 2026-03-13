clearvars
% Bilinéaire
diam = 16; 
c = 40; 
s = 200; 
fr = 0.057;
Es = 200000; 
Ec = 30000; 
n = Es/Ec; 
rho = 1/100;
fsy = 500; % fsm pour ksy, fsk pour ksu 
fsu = 600; % ftm pour ksy, ftk pour ksu 
fc = 32;   % fcm pour ksy, fck pour ksu 
fct = 0.3*fc^(2/3);

kb_c  = min(0.5 + 0.5*c/diam, 1);
kb_s  = min((s - diam)/(5*diam), 1);
kb_fr = min(0.55 + 8*fr, 1);

taub0 = kb_fr*kb_c*kb_s*(2*0.6*fc^(2/3));
taub1 = 2*taub0/2;

% Matériau acier (bilinéaire)
Esh     = 6000;         % MPa
epsisu  = 0.10;         % 10%
sigmasr = (fct/rho) * (rho*(n-1)); 
l0      = (diam*fct*(1-rho))/(4*taub0*rho);
%srm     = 1.5*l0;      
srm = 200;
epsisy  = fsy/Es;
epsish  = epsisy;      

% === Choisir UNE valeur de sigma_s,max (MPa) ===
sigmasmax = 500;   % fsm pour ksy, ftk pour ksu  <-- modifie ici

if sigmasmax < 0
    error('sigmasmax doit être ≥ 0.');
end

% ----- Déformation acier ε_s (loi matériau) -----
if sigmasmax <= fsy
    epsis = sigmasmax/Es;
elseif sigmasmax <= fsu
    epsis = epsisy + (sigmasmax - fsy)/Esh;
else
     % au-delà de fsu on sature à epsisu (choix de modélisation)
    epsis = epsisu;
end

% ----- Déformation moyenne ε_sm (tension-stiffening) -----
lim2 = fsy + (2*taub1*srm)/diam;

if sigmasmax <= fsy
    % Zone 1
    epsism = sigmasmax/Es - (taub0*srm)/(Es*diam);

elseif sigmasmax <= lim2
    % Zone 2
    epsism = (((sigmasmax - fsy)^2)*diam)/(4*Esh*taub1*srm) * ...
             (1 - (Esh*taub0)/(Es*taub1)) ...
           + (((sigmasmax - fsy)/Es)*(taub0/taub1) + (epsisy - (taub0*srm)/(Es*diam)));

elseif sigmasmax <= fsu
    % Zone 3
    epsism = (sigmasmax - fsy)/Esh + (epsisy - (taub1*srm)/(Esh*diam));
else
    % Au-delà de fsu : on prolonge la dernière expression (ou lève une erreur)
    epsism = (sigmasmax - fsy)/Esh + (epsisy - (taub1*srm)/(Esh*diam));
    % alternative stricte :
    % error('sigmasmax dépasse fsu (%.1f MPa).', fsu);
end

% ----- Résultats pour CE sigma -----
kappa_s = epsism/epsis;

fprintf('sigma_s,max = %.1f MPa\n', sigmasmax);
fprintf('  epsis   = %.6f (-)\n', epsis);
fprintf('  epsism  = %.6f (-)\n', epsism);
fprintf('  kappa_s = %.4f (-)\n', kappa_s);
