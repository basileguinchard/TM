% Eurocode 2 — tau_b en fonction de fck (Ø et cy fixes)
clear all

% ----------------------------
% Données géométriques / acier
% ----------------------------
cx        = 20;      % mm
s         = 150;     % mm
sigma_sd  = 435;     % MPa
gamma_c   = 1.5;
neta_1    = 1;
neta_2    = 1;
alpha_1   = 1;
alpha_3   = 1;
alpha_4   = 1;
alpha_5   = 1;

% Paramètres fixés
diam = 12;           % mm
cy   = 20;           % mm

% Axe horizontal : fck
fck = 25:5:70;       % MPa

% Préallocation
taub = zeros(size(fck));

% ----------------------------
% Calculs
% ----------------------------
for i = 1:length(fck)

    % Résistance en traction EC2
    fctm = 0.3 * fck(i)^(2/3);        % MPa
    fctk_0_05 = 0.7 * fctm;
    fctd      = fctk_0_05 / gamma_c;
    fbd       = 2.25 * fctd * neta_1 * neta_2;

    % Distance critique
    cd = min([s/2, cx, cy]);

    % Facteur alpha_2
    alpha_2 = 1 - 0.15 * (cd - diam) / diam;
    alpha_2 = min(max(alpha_2, 0.7), 1.0);

    % Longueur d'ancrage requise
    lb_rqd = (diam/4) * (sigma_sd / fbd);

    % Longueur minimale
    lb_min = max([0.3 * lb_rqd, 10 * diam, 100]);

    % Longueur d'ancrage de calcul
    lbd = max([alpha_1 * alpha_2 * alpha_3 * alpha_4 * alpha_5 * lb_rqd, lb_min]);

    % Contrainte d'adhérence
    taub(i) = (diam * sigma_sd) / (4 * lbd);
end

% ----------------------------
% Tracé (style rapport)
% ----------------------------
figure; hold on

plot(fck, taub, ...
    'Color','k', ...
    'LineStyle','-', ...
    'LineWidth',1.2)

grid on
ylim([0 6])

xlabel('f_{ck} [MPa]', ...
    'FontName','Times New Roman', ...
    'FontSize',10)

ylabel('\tau_b [MPa]', ...
    'FontName','Times New Roman', ...
    'FontSize',10)

set(gca, ...
    'FontName','Times New Roman', ...
    'FontSize',10)
