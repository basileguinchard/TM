% Comparaison τ_b(phi) — fck=50 MPa, cs=150 mm, cy=30 mm, cx=cs/2
% Corrections cohérentes avec tes scripts :
% - SIA 262:2025 : correction k_lbd si c_d,act < Ø
% - MC2020 : alpha_2 borné à 1.6 (et possibilité de masquer hors-domaine)
clear all

% ----------------------------
% Données communes
% ----------------------------
cy       = 30;     % mm
cs       = 150;    % mm
cx       = cs/2;   % mm  <-- imposé
sigma_sd = 435;    % MPa
gamma_c  = 1.5;

fck = 50;          % MPa (fixé)

% Axe horizontal : diamètre
phi = 8:1:16;      % mm

% ----------------------------
% Préallocation
% ----------------------------
tau_SIA262 = zeros(size(phi));
tau_MC2020 = zeros(size(phi));
tau_EC2    = zeros(size(phi));
tau_SIA269 = zeros(size(phi));

% (option) contrôle du domaine de validité MC2020
mc_ok = false(size(phi));  % true si (cmin/phi) et (cmax/cmin) respectés

% ========================================================================
% 1) SIA 262:2025
% ========================================================================
kcp = 1;

for i = 1:length(phi)
    d = phi(i);

    % Enrobage effectif "actuel"
    cd_act = min([0.5*cs, cx, cy, 3.75*d]);

    % Correction SIA 262:2025 (si c_d,act < Ø)
    if cd_act < d
        cd_used = d;
        k_lbd   = 1 / (0.5 + 0.5*(cd_act/d));
    else
        cd_used = cd_act;
        k_lbd   = 1;
    end

    % Longueur d'ancrage (eq. 108 avec cd_used)
    lbd = 50 * kcp * d * ...
          ((sigma_sd/435)^(3/2)) * ...
          ((25/fck)^(1/2)) * ...
          ((d/20)^(1/3)) * ...
          ((1.5*d/cd_used)^(1/2));

    % Majoration par k_lbd
    lbd = k_lbd * lbd;

    % Contrainte d'adhérence
    tau_SIA262(i) = (d * sigma_sd) / (4 * lbd);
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

% Géométrie (constante ici car cy, cx, cs fixes)
cmin = min([cx, cy, cs/2]);   % = min(cx, cy) car cx=cs/2
cmax = max([cs/2, cx]);       % = cs/2

for i = 1:length(phi)
    d = phi(i);

    % Domaine MC2020 (comme dans ton script cy/phi "validité garantie")
    % phi <= cmin <= 3.5*phi  et  1 <= cmax/cmin <= 5
    mc_ok(i) = (cmin >= d) && (cmin <= 3.5*d) && ((cmax/cmin) >= 1) && ((cmax/cmin) <= 5);

    alpha_2 = (cmin/d)^0.5 * (cmax/cmin)^0.15;
    alpha_2 = min(alpha_2, 1.6);     % <-- borne MC2020 (correction clé)

    kconf = min([alpha_2 + alpha_3 + 1.5*ptr, 3.2 + 0.04*ptr]);

    % Longueur mini
    kmin = max([10*d, 100, (sigma_sd*ktcPO/(8*fck^0.4))*d]);

    % Longueur de base (MC2020)
    klbs = 67*m*ktcSP * ...
           ((gamma_c/1.5)^0.65) * ...
           ((25/fck)^0.45) * ...
           ((d/25)^0.35) / kconf;

    lbd = max([(klbs - kbeb)*d, kmin]);

    tau_MC2020(i) = (d * sigma_sd) / (4 * lbd);
end

% (option) si tu veux masquer les points hors domaine MC2020 :
% tau_MC2020(~mc_ok) = NaN;

% ========================================================================
% 3) Eurocode 2
% ========================================================================
neta_1  = 1;
neta_2  = 1;
alpha_1 = 1; alpha_3 = 1; alpha_4 = 1; alpha_5 = 1;

% Relation imposée
fctm = 0.3 * fck^(2/3);    % MPa
fctk_0_05 = 0.7 * fctm;
fctd      = fctk_0_05 / gamma_c;
fbd       = 2.25 * fctd * neta_1 * neta_2;

% cd constant (cy, cx, cs fixes)
cd_EC2 = min([cs/2, cx, cy]);   % = min(cs/2, cy) car cx=cs/2

for i = 1:length(phi)
    d = phi(i);

    alpha_2_EC2 = 1 - 0.15 * (cd_EC2 - d) / d;
    alpha_2_EC2 = min(max(alpha_2_EC2, 0.7), 1.0);

    lb_rqd = (d/4) * (sigma_sd / fbd);
    lb_min = max([0.3*lb_rqd, 10*d, 100]);
    lbd    = max([alpha_1*alpha_2_EC2*alpha_3*alpha_4*alpha_5*lb_rqd, lb_min]);

    tau_EC2(i) = (d * sigma_sd) / (4 * lbd);
end

% ========================================================================
% 4) SIA 269/2:2011
% ========================================================================
fr = 0.056;
kb_fr = min(0.55 + 8*fr, 1);

% Relation imposée (comme demandé)
fctm = 0.3 * fck^(2/3);     % MPa
fbd  = 1.4 * fctm / 1.5;

for i = 1:length(phi)
    d = phi(i);

    ratio = cy / d;
    kb_c  = min(0.5 + 0.5*ratio, 1);

    kb_s = min((cs - d) / (5*d), 1);

    kb_total = kb_c * kb_s * kb_fr;
    tau_SIA269(i) = kb_total * fbd;
end

% ========================================================================
% Tracé (style rapport)
% ========================================================================
figure; hold on
plot(phi, tau_SIA262, 'k-',  'LineWidth', 1.2, 'DisplayName','SIA 262:2025');
plot(phi, tau_MC2020, 'k--', 'LineWidth', 1.2, 'DisplayName','Model Code 2020');
plot(phi, tau_EC2,    'k-.', 'LineWidth', 1.2, 'DisplayName','Eurocode 2');
plot(phi, tau_SIA269, 'k:',  'LineWidth', 1.2, 'DisplayName','SIA 269/2:2011');

grid on
xlabel('$\phi$ [mm]', 'Interpreter','latex', 'FontSize',10)
ylabel('$\tau_b$ [MPa]', 'Interpreter','latex', 'FontSize',10)
ylim ([0,7])
yticks(0:0.5:7)

legend('Location','southeast', 'FontName','Times New Roman', 'FontSize',10)
set(gca, 'FontName','Times New Roman', 'FontSize',10)

% (option) afficher un petit bilan du domaine MC2020
% disp(table(phi(:), mc_ok(:), 'VariableNames', {'phi_mm','MC2020_ok'}));