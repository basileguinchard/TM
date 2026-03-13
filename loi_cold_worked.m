clc
clear all
diam = 8; % Diamètre en [mm]
c = 40; % Enrobage [mm[
s = 200; % Espacement des barres d'armatures [mm]
fr = 0.040; %Surface projetée des nervures
Es = 205000;
Ec = 30000;
n = Es/Ec;
rho = 1/100;
kb_c = 0.5+ 0.5*c/diam;
kb_c = min(kb_c, 1);
kb_s = (s-diam)/(5*diam);
kb_s = min(kb_s, 1);
kb_fr = 0.55 + 8*fr;
kb_fr = min(kb_fr,1);
%Pour caractéristique
fsk = 450;
ftk = 472.5;
fck = 50;
fctk = 0.3*fck^(2/3);
taub0_k = kb_fr*kb_c*kb_s*(0.6*fck^(2/3));
taub1_k = taub0_k/2;
epsisu_k = 5/100;
epsismax_k = epsisu_k;
sigmasr_k = (fctk/rho) * (1*rho*(n-1));
sigmasmax_k = sigmasr_k;
pas = 1;
sigmasmax_fin_k = ftk;

epsisy_k = 0.2/100;
epsish_k = 0.2/100; 
kb_k = 2/1000;
ka_k = kb_k;
alpha_k = (log((epsisu_k-ftk/Es)/ka_k))/(log(ftk/fsk));
kc_k = fsk/(kb_k^(1/alpha_k));
 epsis_k = (sigmasmax_k./Es) + (sigmasmax_k./kc_k).^alpha_k;
%Pour moyen
fsm = 550;
ftm = 580;
fcm = 58;
fctm = 0.3*fcm^(2/3);
taub0_m = kb_fr*kb_c*kb_s*(0.6*fcm^(2/3));
taub1_m = taub0_m/2;
epsisu_m = 5/100;
epsismax_m = epsisu_m;
sigmasr_m = (fctm/rho) * (1*rho*(n-1));
sigmasmax_m = sigmasr_m;
pas = 1;
sigmasmax_fin_m = ftm;

epsisy_m = 0.2/100;
epsish_m = 0.2/100; 
kb_m = 2/1000;
ka_m = kb_m;
alpha_m = (log((epsisu_m-ftm/Es)/ka_m))/(log(ftm/fsm));
kc_m = fsm/(kb_m^(1/alpha_m));
 epsis_m = (sigmasmax_m./Es) + (sigmasmax_m./kc_m).^alpha_m;

%%
clc
clear all

% ------------------ Données géométrie / béton (non utilisées ici) ------------------
diam = 8;            % [mm]
c = 40;              % [mm]
s = 200;             % [mm]
fr = 0.040;          % [-]
Es = 205000;         % MPa
Ec = 30000;          % MPa
n  = Es/Ec;
rho = 1/100;

kb_c  = 0.5 + 0.5*c/diam; kb_c  = min(kb_c, 1);
kb_s  = (s - diam)/(5*diam); kb_s = min(kb_s, 1);
kb_fr = 0.55 + 8*fr;        kb_fr = min(kb_fr, 1);

% ======================= Valeurs CARACTÉRISTIQUES =======================
fsk   = 450;            % MPa (limite d'élasticité caractéristique)
ftk   = 472.5;          % MPa (résistance ultime caractéristique)
fck   = 50;             % MPa
fctk  = 0.3*fck^(2/3);  % MPa

taub0_k = kb_fr*kb_c*kb_s*(0.6*fck^(2/3));
taub1_k = taub0_k/2;

epsisu_k = 5/100;       % 5% (allongement ultime)
pas = 1;                % MPa (pas sigma si tu boucles – ici on vectorise)

% Paramètres loi acier (caractéristique)
kb_k    = 2/1000;       % paramètre (loi écrouissage)
ka_k    = kb_k;
alpha_k = log((epsisu_k - ftk/Es)/ka_k) / log(ftk/fsk);
kc_k    = fsk / (kb_k^(1/alpha_k));

% Courbe sigma-ε (caractéristique)
sig_k   = linspace(0, ftk, 1200);         % MPa
eps_k   = (sig_k./Es) + (sig_k./kc_k).^alpha_k;

% ========================== Valeurs MOYENNES ============================
fsm   = 550;            % MPa (limite d'élasticité moyenne)
ftm   = 580;            % MPa (résistance ultime moyenne)   % <-- corrigé ;
fcm   = 58;             % MPa
fctm  = 0.3*fcm^(2/3);  % MPa

taub0_m = kb_fr*kb_c*kb_s*(0.6*fcm^(2/3));
taub1_m = taub0_m/2;

epsisu_m = 5/100;       % 5%

% Paramètres loi acier (moyenne)
kb_m    = 2/1000;
ka_m    = kb_m;
alpha_m = log((epsisu_m - ftm/Es)/ka_m) / log(ftm/fsm);
kc_m    = fsm / (kb_m^(1/alpha_m));

% Courbe sigma-ε (moyenne)
sig_m   = linspace(0, ftm, 1200);         % MPa
eps_m   = (sig_m./Es) + (sig_m./kc_m).^alpha_m;

% ===== Points à tracer =====
eps_sy = fsm/Es;             % allongement à la limite d'élasticité (moyenne)
eps_ud = (2.5/100)/1.15;  % allongement ultime de calcul (caractéristique)

% Fonctions pour inverser la loi (résolution en σ)
model_m = @(sig) sig/Es + (sig/kc_m).^alpha_m;
model_k = @(sig) sig/Es + (sig/kc_k).^alpha_k;

% Recherche de σ tel que model(sig) = epsilon_cible
sigma_sy_m = fzero(@(sig) model_m(sig) - eps_sy, [0, max(2*ftm, 2*fsm)]);
sigma_ud_k = fzero(@(sig) model_k(sig) - eps_ud, [0, max(2*ftk, 2*fsk)]);

% ============================== Tracé ==================================
figure; hold on; grid on; box on;

plot(eps_k, sig_k, 'b--', 'LineWidth', 2);   % Caractéristique
plot(eps_m, sig_m, 'r-',  'LineWidth', 2);   % Moyenne

% Points repères aux σ calculés
plot(eps_sy, sigma_sy_m, 'ro', 'MarkerFaceColor', 'r', 'DisplayName', '\epsilon_{sy}');
plot(eps_ud, sigma_ud_k, 'bo', 'MarkerFaceColor', 'b', 'DisplayName', '\epsilon_{ud}');

xlabel('\epsilon_s [-]');
ylabel('\sigma_s [MPa]');
title('Courbes contrainte–déformation de l''acier (moyenne vs caractéristique)');
legend('Caractéristique', 'Moyenne', '\epsilon_{sy}', '\epsilon_{ud}', 'Location', 'best');

xlim([0 0.06]);
ylim([0 600]);