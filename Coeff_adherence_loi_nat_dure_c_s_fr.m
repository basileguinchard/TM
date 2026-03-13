clear all
diam = 8; % Diamètre en [mm]
c = 40; % Enrobage [mm[
s = 200; % Espacement des barres d'armatures [mm]
fr = 0.04; %Surface projetée des nervures
Es = 205000;
Ec = 30000;
n = Es/Ec;
rho =1/100;
fsy = 550;
fsu = 580;
fc = 58;
fct = 0.3*fc^(2/3);
kb_c = 0.5+ 0.5 * c/diam;
kb_c = min(kb_c, 1);
kb_s = (s-diam)/(5*diam);
kb_s = min(kb_s, 1);
kb_fr = 0.55 + 8*fr;
kb_fr = min(kb_fr,1);
taub0 = kb_fr*kb_c*kb_s*(0.6*fc^(2/3));
taub1 = taub0/2;

% Module d'écrouissage => jusqu'a quel valeur epsi courbe sigma epsi va
Esh = 6;
epsisu = 5/100;
epsismax = epsisu;
sigmasr = (fct/rho) * (1*rho*(n-1));
sigmasmax = sigmasr;
pas = 1;
sigmasmax_fin = fsu;
l0 = (diam*fct*(1-rho))/(4*taub0*rho);
% longueur moyenne des fissures
%srm = 1.25*l0;  
srm = 200;
epsisy = 0.2/100;
epsish = 2/100; 
% Explication ka, kb, kc page 12 thèse Alvarez
ka = 0.0245;
kc = 1.019858734;
kb = 0.1165;
alpha = ka*((epsish-epsisu)/(epsish-kb)); 
%%
% --- Stockage ---
eps     = [];
sigma_vals = [];
epsis_vals = [];
kappa_s = [];

% --- Boucle sur sigmasmax ---
while sigmasmax <= sigmasmax_fin
    
    % ====== eps_s,max (loi matériau) ======
    if sigmasmax <= fsy
        epsis = sigmasmax/Es;
    else
        epsis = epsish - alpha*log(1 - (sigmasmax - fsy)/(kc*(fsu - fsy)));
    end
    
    % ====== eps_sm (tension-stiffening) ======
    if sigmasmax <= fsy
        % Zone 1
        epsism = sigmasmax/Es - (taub0*srm)/(Es*diam);
        
    elseif sigmasmax <= fsy + ((2*taub1*srm)/diam)
        % Zone 2
        x  = ((sigmasmax - fsy)*diam)/(4*taub1);
        z1 = 1 - ((sigmasmax - fsy)/(kc*(fsu - fsy)));
        
        term1 = (diam/(2*taub1*srm)) * ...
                ( epsish*(sigmasmax - fsy) + kc*(fsu - fsy)*alpha*(1 + z1*(log(z1)-1)) );
        
        term2 = ((srm - 2*x)/srm) * ( epsisy - ((taub0*(srm - 2*x))/(Es*diam)) );
        
        epsism = term1 + term2;
        
    else
        % Zone 3
        z1 = 1 - ((sigmasmax - fsy)/(kc*(fsu - fsy)));
        z2 = 1 - ((sigmasmax - fsy - (2*taub1*srm)/diam)/(kc*(fsu - fsy)));
        
        epsism = epsish - (diam/(2*taub1*srm)) * kc*(fsu - fsy)*alpha * ...
                 ( z2*(log(z2)-1) - z1*(log(z1)-1) );
    end
    
    % ====== Sauvegarde ======
    eps = [eps; epsism];
    sigma_vals = [sigma_vals; sigmasmax];
    epsis_vals = [epsis_vals; epsis];
    kappa_s = [kappa_s; epsism/epsis];
    
    sigmasmax = sigmasmax + pas;
end

% --- Tracés ---
figure;
subplot(3,1,1);
plot(epsis_vals, sigma_vals, 'b-', 'LineWidth', 2);
ylabel('\sigma_{max} [MPa]');
xlabel('\epsilon_{s}');
title('Courbe \epsilon_{s} en fonction de \sigma_{max}');
grid on;

subplot(3,1,2);
plot(epsis_vals, kappa_s, 'r-', 'LineWidth', 2);
xlabel('\epsilon_{s,max}');
ylabel('\kappa_s = \epsilon_{sm}/\epsilon_{s,max}');
title('Diagramme \kappa_s - \epsilon_{s,max}');
ylim([0 1]);
grid on;

subplot(3,1,3);
plot(epsis_vals, eps, 'r-', 'LineWidth', 2);
xlabel('\epsilon_{smax}');
ylabel('\epsilon_{sm}');
title('Diagramme \epsilon_{sm} - \epsilon_{sm}');
%ylim([0 1]);
grid on;
%% Contrainte déformation
% Pour 0 <= epsis <= epsisy
sigmas = Es*epsis; 
% Pour epsisy <= epsis <= epsish
sigmas = fsy;
%Pour epsish <= epsis <= epsisu
sigmas = fsy + (fsu-fsy)*kc*(1-exp^((epsish-epsis)/alpha)
%% Acier armature naturellement dur
eps     = [];
sigma_vals = [];
epsis_vals = [];
kappa_s = [];

while sigmasmax <= sigmasmax_fin
% Pour sigmasmax ≤ fsy
epsism = sigmasmax/Es - (taub0*srm)/(Es*diam);

% Pour fsy ≤ sigmasmax ≤ (fsy + (2*taub1*srm)/diam)
epsism = (diam/(2*taub1*srm))*(epsish*(sigmasmax-fsy)+kc*(fsu-fsy)*alpha*(1+z1*(ln(z1)-1)))+((srm-2*x)/srm)*(epsisy-((taub0*(srm-2*x))/(Es*diam)));
% avec
x = ((sigmasmax-fsy)*diam)/(4*taub1);
z1 = 1-((sigmasmax-fsy)/(kc*(fsu-fsy)));
z2 = 1- ((sigmasmax-fsy-2*taub1*srm/diam)/(kc*(fsu-fsy)));

% Pour (fsy + ((2*taub1*srm)/diam) ≤ sigmasmax ≤ fsu
epsism = epsish-((diam)/2*taub1*srm)*kc*(fsu-fsy)*alpha*(z2*(log(z2)-1)-z1*(log(z1)-1));
