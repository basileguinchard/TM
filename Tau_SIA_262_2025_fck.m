% SIA 262:2025 — tau_b en fonction de fck (avec correction k_lbd si c_d,act < Ø)
clear all

% ----------------------------
% Constantes
% ----------------------------
cx          = 20;      % mm
s           = 150;     % mm
kcp         = 1;
sigma_sd    = 435;     % MPa

% Paramètres fixés
diam = 12;            % mm
cy   = 20;            % mm

% Axe horizontal : fck
fck = 25:5:70;        % MPa

% Préallocation
taub = zeros(size(fck));

% ----------------------------
% Calculs
% ----------------------------
for i = 1:length(fck)

    % Enrobage effectif "actuel"
    cd_act = min([0.5*s, cx, cy, 3.75*diam]);

    % Correction SIA 262:2025 (si c_d,act < Ø)
    if cd_act < diam
        cd_used = diam;
        k_lbd = 1 / (0.5 + 0.5 * (cd_act/diam));
    else
        cd_used = cd_act;
        k_lbd = 1;
    end

    % Longueur d'ancrage (eq. 108 avec cd_used)
    lbd = 50 * kcp * diam * ...
          ((sigma_sd/435)^(3/2)) * ...
          ((25/fck(i))^(1/2)) * ...
          ((diam/20)^(1/3)) * ...
          ((1.5*diam/cd_used)^(1/2));

    % Majorations par k_lbd
    lbd = k_lbd * lbd;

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
