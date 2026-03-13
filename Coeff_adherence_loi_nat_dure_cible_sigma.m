clearvars
% Hot rolled
diam = 12; 
c = 40;  
s = 200;  
fr = 0.056;
Es = 200000;
Ec = 30000; 
n = Es/Ec; 
rho = 1/100;
fsy = 550; % fsm pour ksy, fsk pour ksu  
fsu = 710; % ftm pour ksy, ftk pour ksu 
fc = 58;   % fcm pour ksy, fck pour ksu
fct = 0.3*fc^(2/3);

% 
% clear
% clc
% tm_addPath
% 
% 
% OPTS.Materials.Core.Type = 'Concrete';
% %OPTS.Materials.Core.Class = 'C12/15';
% OPTS.Materials.Core.fck = 30;
% 
% 
% 
% OPTS.Materials.Reinforcements{1}.Type = 'Steel';
% %OPTS.Materials.Reinforcements{1}.Class = 'B500C';
% OPTS.Materials.Reinforcements{1}.Es = 205000;
% OPTS.Materials.Reinforcements{1}.fsm = 550;
% OPTS.Materials.Reinforcements{1}.ftm = 710;
% OPTS.Materials.Reinforcements{1}.fsk = 500;
% OPTS.Materials.Reinforcements{1}.ftk = 600;
% OPTS.Materials.Reinforcements{1}.epsi_uk = 50/1000;
% 
% OPTS.Geometry.Reinforcements{1}.diam = 18;
% OPTS.Geometry.Reinforcements{1}.c = 40;
% OPTS.Geometry.Reinforcements{1}.s = 200;
% OPTS.Geometry.Reinforcements{1}.fr = 0.057;
% OPTS.Geometry.Reinforcements{1}.rho = 1/100;
% 
% 
% this = tm_initialize(OPTS);

kb_c  = min(0.5 + 0.5*c/diam, 1);
kb_s  = min((s - diam)/(5*diam), 1);
kb_fr = min(0.55 + 8*fr, 1);

taub0 = kb_fr*kb_c*kb_s*(0.6*fc^(2/3));
taub1 = taub0/2;


Esh = 6; 
epsisu = 4.5/100;
epsisy = 0.2/100;
epsish = 2/100;
l0 = (diam*fct*(1-rho))/(4*taub0*rho);
% longueur moyenne des fissures
%srm = 1.5*l0; 
srm    = 200;

% Paramètres d'écrouissage
ka = 0.0245;
kc = 1.019858734;
kb = 0.1165; 
alpha = ka * ((epsish - epsisu)/(epsish - kb));

% === Choisir UNE valeur de sigma_s,max (MPa) ===
sigmasmax = 550;   % fsm pour ksy, ftk pour ksu

if sigmasmax < 0 || sigmasmax > fsu
    error('sigmasmax=%.1f MPa hors domaine [0, %.1f].', sigmasmax, fsu);
end

% --- ε_s,max (loi matériau)
if sigmasmax <= fsy
    epsis = sigmasmax/Es;
else
    z = 1 - (sigmasmax - fsy)/(kc*(fsu - fsy));
    z = max(min(z, 1-1e-12), 1e-12); % sûreté numérique pour log()
    epsis = epsish - alpha*log(z);
end

% --- ε_sm (tension-stiffening), pièce-par-pièce
lim2 = fsy + (2*taub1*srm)/diam;

if sigmasmax <= fsy
    % Zone 1
    epsism = sigmasmax/Es - (taub0*srm)/(Es*diam);

elseif sigmasmax <= lim2
    % Zone 2
    x  = ((sigmasmax - fsy)*diam)/(4*taub1);
    z1 = 1 - ((sigmasmax - fsy)/(kc*(fsu - fsy)));
    z1 = max(min(z1, 1-1e-12), 1e-12);

    term1 = (diam/(2*taub1*srm)) * ...
            ( epsish*(sigmasmax - fsy) + kc*(fsu - fsy)*alpha*(1 + z1*(log(z1)-1)) );
    term2 = ((srm - 2*x)/srm) * ( epsisy - ((taub0*(srm - 2*x))/(Es*diam)) );
    epsism = term1 + term2;

else
    % Zone 3
    z1 = 1 - ((sigmasmax - fsy)/(kc*(fsu - fsy)));
    z2 = 1 - ((sigmasmax - fsy - (2*taub1*srm)/diam)/(kc*(fsu - fsy)));
    z1 = max(min(z1, 1-1e-12), 1e-12);
    z2 = max(min(z2, 1-1e-12), 1e-12);

    epsism = epsish - (diam/(2*taub1*srm)) * kc*(fsu - fsy)*alpha * ...
             ( z2*(log(z2)-1) - z1*(log(z1)-1) );
end

% --- Résultats pour CE sigma
kappa_s = epsism/epsis;
fprintf('sigma_s,max = %.1f MPa\n', sigmasmax);
fprintf('  epsis   = %.6f (-)\n', epsis);
fprintf('  epsism  = %.6f (-)\n', epsism);
fprintf('  kappa_s = %.4f (-)\n', kappa_s);
