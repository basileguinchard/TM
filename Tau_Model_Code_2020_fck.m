% Model Code 2020 — tau_b en fonction de fck (Ø et cy fixes)
clear all

% ----------------------------
% Constantes
% ----------------------------
cx        = 20;      % mm
s         = 150;     % mm
sigma_sd  = 435;     % MPa
ktcPO     = 1;
kbeb      = 0;
gamma_c   = 1.5;
alpha_3   = 0;
ptr       = 0;
ktcSP     = 1;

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

    % Géométrie
    cmin = min([cx, cy, s/2]);
    cmax = max([s/2, cx]);

    alpha_2 = (cmin/diam)^0.5 * (cmax/cmin)^0.15;

    % Effet contrainte acier
    m = max([sigma_sd/435, (sigma_sd/435)^1.8]);

    % Confinement
    kconf = min([alpha_2 + alpha_3 + 1.5*ptr, 3.2 + 0.04*ptr]);

    % Longueur mini
    kmin = max([10*diam, 100, (sigma_sd*ktcPO/(8*fck(i)^0.4))*diam]);

    % Longueur de base (MC2020)
    klbs = 67*m*ktcSP * ...
           ((gamma_c/1.5)^0.65) * ...
           ((25/fck(i))^0.45) * ...
           ((diam/25)^0.35) / kconf;

    % Longueur d'ancrage
    lbd = max([(klbs - kbeb)*diam, kmin]);

    % Contrainte d'adhérence
    taub(i) = (diam*sigma_sd)/(4*lbd);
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
