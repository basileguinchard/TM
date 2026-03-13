clearvars
% Hot rolled
diam = 8; c = 40; s = 200; fr = 0.04;
Es = 200000; Ec = 30000; n = Es/Ec;
rho = 1/100;
fsy = 550; fsu = 710; fc = 58;
fct = 0.3*fc^(2/3);

kb_c  = min(0.5 + 0.5*c/diam, 1);
kb_s  = min((s - diam)/(5*diam), 1);
kb_fr = min(0.55 + 8*fr, 1);

taub0 = kb_fr*kb_c*kb_s*(0.6*fc^(2/3));
taub1 = taub0/2;

Esh = 6; 
epsisu = 4.3/1000;
epsisy = 0.21/100;
epsish = 2/100;
l0 = (diam*fct*(1-rho))/(4*taub0*rho);
%srm = 1.5*l0;
srm = 200;

ka = 0.0245;
kc = 1.019858734;
kb = 0.1165;
alpha = ka*((epsish - epsisu)/(epsish - kb));

% --- Choisir UNE valeur de déformation acier ---
epsis = fsy/Es;   % <--- modifie ici (par ex. 0.004 = 4‰)

% --- Inversion : calcul de sigma_s,max à partir de epsis ---
if epsis <= epsisy
    % Domaine 1 : élastique
    sigmasmax = Es * epsis;

elseif epsis <= epsish
    % Domaine 2 : palier plastique
    sigmasmax = fsy;

elseif epsis <= epsisu
    % Domaine 3 : écrouissage
    sigmasmax = fsy + kc*(fsu - fsy) * ( 1 - exp( -(epsis - epsish)/alpha ) );

else
    error('ε_s = %.4f dépasse ε_su = %.4f.', epsis, epsisu);
end

% --- Limite du domaine fissuré ---
lim2 = fsy + (2*taub1*srm)/diam;

% --- Calcul de ε_sm selon σ_s,max ---
if sigmasmax <= fsy
    epsism = sigmasmax/Es - (taub0*srm)/(Es*diam);

elseif sigmasmax <= lim2
    x  = ((sigmasmax - fsy)*diam)/(4*taub1);
    z1 = 1 - ((sigmasmax - fsy)/(kc*(fsu - fsy)));
    z1 = max(min(z1, 1-1e-12), 1e-12);

    term1 = (diam/(2*taub1*srm)) * ...
            ( epsish*(sigmasmax - fsy) + kc*(fsu - fsy)*alpha*(1 + z1*(log(z1)-1)) );
    term2 = ((srm - 2*x)/srm) * ( epsisy - ((taub0*(srm - 2*x))/(Es*diam)) );
    epsism = term1 + term2;

else
    z1 = 1 - ((sigmasmax - fsy)/(kc*(fsu - fsy)));
    z2 = 1 - ((sigmasmax - fsy - (2*taub1*srm)/diam)/(kc*(fsu - fsy)));
    z1 = max(min(z1, 1-1e-12), 1e-12);
    z2 = max(min(z2, 1-1e-12), 1e-12);

    epsism = epsish - (diam/(2*taub1*srm)) * kc*(fsu - fsy)*alpha * ...
             ( z2*(log(z2)-1) - z1*(log(z1)-1) );
end

% --- Résultats ---
kappa_s = epsism / epsis;

fprintf('Pour epsis = %.5f :\n', epsis);
fprintf('  sigma_s,max = %.2f MPa\n', sigmasmax);
fprintf('  epsism       = %.6f (-)\n', epsism);
fprintf('  kappa_s      = %.4f (-)\n', kappa_s);