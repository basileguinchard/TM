% Comparaison τ_b(cs) — fck=50 MPa, Ø=12 mm, cy=30 mm
% Corrections cohérentes avec tes scripts :
% - SIA 262:2025 : correction k_lbd si c_d,act < Ø
% - MC2020 : poser cx = cs/2 et borner alpha_2 à 1.6
clear all

% ----------------------------
% Données communes
% ----------------------------
phi      = 12;     % mm
cy       = 30;     % mm
sigma_sd = 435;    % MPa
gamma_c  = 1.5;

fck = 50;          % MPa (fixé)

% Axe horizontal : espacement cs
cs = linspace(50, 200, 150);   % 150 points entre 50 mm et 200 mm
% ----------------------------
% Préallocation
% ----------------------------
tau_SIA262 = zeros(size(cs));
tau_MC2020 = zeros(size(cs));
tau_EC2    = zeros(size(cs));
tau_SIA269 = zeros(size(cs));

% ========================================================================
% 1) SIA 262:2025
% ========================================================================
kcp = 1;

for i = 1:length(cs)
    cx = cs(i)/2;   % <-- imposé

    % Enrobage effectif "actuel"
    cd_act = min([0.5*cs(i), cx, cy, 3.75*phi]);

    % Correction SIA 262:2025 (si c_d,act < Ø)
    if cd_act < phi
        cd_used = phi;
        k_lbd   = 1 / (0.5 + 0.5*(cd_act/phi));
    else
        cd_used = cd_act;
        k_lbd   = 1;
    end

    % Longueur d'ancrage (eq. type 108 avec cd_used)
    lbd = 50 * kcp * phi * ...
          ((sigma_sd/435)^(3/2)) * ...
          ((25/fck)^(1/2)) * ...
          ((phi/20)^(1/3)) * ...
          ((1.5*phi/cd_used)^(1/2));

    % Majoration par k_lbd
    lbd = k_lbd * lbd;

    % Contrainte d'adhérence
    tau_SIA262(i) = (phi * sigma_sd) / (4 * lbd);
end

% ========================================================================
% 2) Model Code 2020  (cx = cs/2)
% ========================================================================
ktcPO   = 1;
kbeb    = 0;
alpha_3 = 0;
ptr     = 0;
ktcSP   = 1;

m = max([sigma_sd/435, (sigma_sd/435)^1.8]);

for i = 1:length(cs)
    cx = cs(i)/2;   % <-- imposé

    % Géométrie
    cmin = min([cx, cy, cs(i)/2]);   % ici = min(cy, cs/2) car cx=cs/2
    cmax = max([cs(i)/2, cx]);       % ici = cs/2

    alpha_2 = (cmin/phi)^0.5 * (cmax/cmin)^0.15;
    alpha_2 = min(alpha_2, 1.6);     % <-- borne MC2020

    % Confinement
    kconf = min([alpha_2 + alpha_3 + 1.5*ptr, 3.2 + 0.04*ptr]);

    % Longueur mini
    kmin = max([10*phi, 100, (sigma_sd*ktcPO/(8*fck^0.4))*phi]);

    % Longueur de base (MC2020)
    klbs = 67*m*ktcSP * ...
           ((gamma_c/1.5)^0.65) * ...
           ((25/fck)^0.45) * ...
           ((phi/25)^0.35) / kconf;

    % Longueur d'ancrage
    lbd = max([(klbs - kbeb)*phi, kmin]);

    % Contrainte d'adhérence
    tau_MC2020(i) = (phi * sigma_sd) / (4 * lbd);
end

% ========================================================================
% 3) Eurocode 2  (cx = cs/2)
% ========================================================================
neta_1  = 1;
neta_2  = 1;
alpha_1 = 1; alpha_3 = 1; alpha_4 = 1; alpha_5 = 1;

% Relation imposée
fctm = 0.3 * fck^(2/3);    % MPa

fctk_0_05 = 0.7 * fctm;
fctd      = fctk_0_05 / gamma_c;
fbd       = 2.25 * fctd * neta_1 * neta_2;

for i = 1:length(cs)
    cx = cs(i)/2;   % <-- imposé

    cd_EC2 = min([cs(i)/2, cx, cy]); % ici = min(cs/2, cy) car cx=cs/2

    alpha_2_EC2 = 1 - 0.15 * (cd_EC2 - phi) / phi;
    alpha_2_EC2 = min(max(alpha_2_EC2, 0.7), 1.0);

    lb_rqd = (phi/4) * (sigma_sd / fbd);
    lb_min = max([0.3*lb_rqd, 10*phi, 100]);
    lbd    = max([alpha_1*alpha_2_EC2*alpha_3*alpha_4*alpha_5*lb_rqd, lb_min]);

    tau_EC2(i) = (phi * sigma_sd) / (4 * lbd);
end

% ========================================================================
% 4) SIA 269/2:2011
% ========================================================================
fr = 0.056;

ratio = cy / phi;                 % constant
kb_c  = min(0.5 + 0.5*ratio, 1);
kb_fr = min(0.55 + 8*fr, 1);

% Relation imposée (comme demandé)
fctm = 0.3 * fck^(2/3);           % MPa
fbd  = 1.4 * fctm / 1.5;

for i = 1:length(cs)
    kb_s = min((cs(i) - phi) / (5*phi), 1);
    kb_total = kb_c * kb_s * kb_fr;

    tau_SIA269(i) = kb_total * fbd;
end

% ========================================================================
% Tracé (style rapport)
% ========================================================================
figure; hold on

plot(cs, tau_SIA262, 'k-',  'LineWidth', 1.2, 'DisplayName','SIA 262:2025');
plot(cs, tau_MC2020, 'k--', 'LineWidth', 1.2, 'DisplayName','Model Code 2020');
plot(cs, tau_EC2,    'k-.', 'LineWidth', 1.2, 'DisplayName','Eurocode 2');
plot(cs, tau_SIA269, 'k:',  'LineWidth', 1.2, 'DisplayName','SIA 269/2:2011');

grid on
ylim([0 6])
yticks(0:0.5:6)

xlabel('$c_s$ [mm]', 'Interpreter','latex', 'FontSize',10)
ylabel('$\tau_b$ [MPa]', 'Interpreter','latex', 'FontSize',10)

legend('Location','southeast', 'FontName','Times New Roman', 'FontSize',10)
set(gca, 'FontName','Times New Roman', 'FontSize',10)