% Comparaison τ_b(fck) — Ø=12 mm, cy=30 mm, cx=cs/2, cs=150 mm
% Cohérent avec tes scripts cy/phi :
% - SIA 262:2025 : correction k_lbd si c_d,act < Ø
% - MC2020 : alpha_2 borné à 1.6
% - EC2 : alpha_2 borné à [0.7 ; 1.0]
clear all

% ----------------------------
% Données communes
% ----------------------------
phi      = 12;      % mm
cy       = 30;      % mm
cs       = 150;     % mm  (espacement)
cx       = cs/2;    % mm
sigma_sd = 435;     % MPa
gamma_c  = 1.5;

fck = 25:5:70;      % MPa

% ----------------------------
% Préallocation
% ----------------------------
tau_SIA262 = zeros(size(fck));
tau_MC2020 = zeros(size(fck));
tau_EC2    = zeros(size(fck));
tau_SIA269 = zeros(size(fck));

% ========================================================================
% 1) SIA 262:2025
% ========================================================================
kcp = 1;

cd_act = min([0.5*cs, cx, cy, 3.75*phi]);

if cd_act < phi
    cd_used = phi;
    k_lbd   = 1 / (0.5 + 0.5*(cd_act/phi));
else
    cd_used = cd_act;
    k_lbd   = 1;
end

for i = 1:length(fck)
    lbd = 50 * kcp * phi * ...
          ((sigma_sd/435)^(3/2)) * ...
          ((25/fck(i))^(1/2)) * ...
          ((phi/20)^(1/3)) * ...
          ((1.5*phi/cd_used)^(1/2));

    lbd = k_lbd * lbd;

    tau_SIA262(i) = (phi * sigma_sd) / (4 * lbd);
end

% ========================================================================
% 2) Model Code 2020
% ========================================================================
ktcPO   = 1;
kbeb    = 0;
gamma_c = 1.5;   % déjà défini, gardé pour lisibilité
alpha_3 = 0;
ptr     = 0;
ktcSP   = 1;

% Géométrie (constante)
cmin = min([cx, cy, cs/2]);      % ici = min(cx, cy) car cx=cs/2
cmax = max([cs/2, cx]);          % ici = cs/2 = cx

alpha_2 = (cmin/phi)^0.5 * (cmax/cmin)^0.15;
alpha_2 = min(alpha_2, 1.6);     % borne comme ton script cy/phi

m     = max([sigma_sd/435, (sigma_sd/435)^1.8]);
kconf = min([alpha_2 + alpha_3 + 1.5*ptr, 3.2 + 0.04*ptr]);

for i = 1:length(fck)
    kmin = max([10*phi, 100, (sigma_sd*ktcPO/(8*fck(i)^0.4))*phi]);

    klbs = 67*m*ktcSP * ...
           ((gamma_c/1.5)^0.65) * ...
           ((25/fck(i))^0.45) * ...
           ((phi/25)^0.35) / kconf;

    lbd = max([(klbs - kbeb)*phi, kmin]);

    tau_MC2020(i) = (phi * sigma_sd) / (4 * lbd);
end

% ========================================================================
% 3) Eurocode 2
% ========================================================================
neta_1  = 1;
neta_2  = 1;
alpha_1 = 1; alpha_3 = 1; alpha_4 = 1; alpha_5 = 1;

cd_EC2 = min([cs/2, cx, cy]);    % constant

alpha_2_EC2 = 1 - 0.15 * (cd_EC2 - phi) / phi;
alpha_2_EC2 = min(max(alpha_2_EC2, 0.7), 1.0);

for i = 1:length(fck)
    % Relation imposée fctm(fck)
    fctm = 0.3 * fck(i)^(2/3);   % MPa

    fctk_0_05 = 0.7 * fctm;
    fctd      = fctk_0_05 / gamma_c;
    fbd       = 2.25 * fctd * neta_1 * neta_2;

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
kb_s  = min((cs - phi) / (5*phi), 1);
kb_fr = min(0.55 + 8*fr, 1);
kb_total = kb_c * kb_s * kb_fr;

for i = 1:length(fck)
    fctm = 0.3 * fck(i)^(2/3);   % MPa (même relation imposée)
    fbd  = 1.4 * fctm / 1.5;

    tau_SIA269(i) = kb_total * fbd;
end

% ========================================================================
% Tracé (style rapport)
% ========================================================================
figure; hold on
plot(fck, tau_SIA262, 'k-',  'LineWidth', 1.2, 'DisplayName','SIA 262:2025');
plot(fck, tau_MC2020, 'k--', 'LineWidth', 1.2, 'DisplayName','Model Code 2020');
plot(fck, tau_EC2,    'k-.', 'LineWidth', 1.2, 'DisplayName','Eurocode 2');
plot(fck, tau_SIA269, 'k:',  'LineWidth', 1.2, 'DisplayName','SIA 269/2:2011');

grid on
xlabel('$f_{ck}$ [MPa]', 'Interpreter','latex', 'FontSize',10)
ylabel('$\tau_b$ [MPa]', 'Interpreter','latex', 'FontSize',10)
ylim([0 7])

yticks(0:0.5:7)

legend('Location','southeast', 'FontName','Times New Roman', 'FontSize',10)
set(gca, 'FontName','Times New Roman', 'FontSize',10)