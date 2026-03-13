% SIA 269/2:2011 — tau_b en fonction de fck (Ø et cy fixes)
clear all

% ----------------------------
% Données géométrie / acier
% ----------------------------
diam = 12;        % mm
cy   = 20;        % mm
s    = 150;       % mm
fr   = 0.056;     % [-]

% Axe horizontal : fck
fck = 25:5:70;    % MPa

% Préallocation
taub = zeros(size(fck));

% ----------------------------
% Facteurs de réduction (constants ici sauf fctm)
% ----------------------------

% Ratio cy/phi constant
ratio = cy / diam;

% Enrobage
kb_c = min(0.5 + 0.5 * ratio, 1);

% Espacement
kb_s = min((s - diam) / (5 * diam), 1);

% Nervures
kb_fr = min(0.55 + 8 * fr, 1);

% Facteur global
kb_total = kb_c * kb_s * kb_fr;

% ----------------------------
% Calculs
% ----------------------------
for i = 1:length(fck)

    % Relation imposée : fctm = 0.3*fck^(2/3)
    fctm = 0.3 * fck(i)^(2/3);    % MPa

    % Adhérence de base
    fbd  = 1.4 * fctm / 1.5;

    % Contrainte d'adhérence
    taub(i) = kb_total * fbd;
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
