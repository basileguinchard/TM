% SIA 269/2:2011 — tau_b en fonction de fr (Ø et cy fixes, fck = 50 MPa)
clear all

% ----------------------------
% Données géométrie / acier
% ----------------------------
diam = 12;        % mm
cy   = 20;        % mm
s    = 150;       % mm

% Béton
fck = 50;         % MPa (fixé)

% Axe horizontal : fr
fr = linspace(0, 0.06, 40);   % [-]

% Préallocation
taub = zeros(size(fr));

% ----------------------------
% Facteurs constants
% ----------------------------

% Ratio cy/phi
ratio = cy / diam;

% Enrobage
kb_c = min(0.5 + 0.5 * ratio, 1);

% Espacement
kb_s = min((s - diam) / (5 * diam), 1);

% Résistance en traction (relation imposée)
fctm = 0.3 * fck^(2/3);    % MPa
fbd  = 1.4 * fctm / 1.5;

% ----------------------------
% Calculs
% ----------------------------
for i = 1:length(fr)

    % Nervures
    kb_fr = min(0.55 + 8 * fr(i), 1);

    % Facteur global
    kb_total = kb_c * kb_s * kb_fr;

    % Contrainte d'adhérence
    taub(i) = kb_total * fbd;
end

% ----------------------------
% Tracé (style rapport)
% ----------------------------
figure; hold on

plot(fr, taub, ...
    'Color','k', ...
    'LineStyle','-', ...
    'LineWidth',1.2)

grid on
ylim([0 6])

xlabel('f_r [-]', ...
    'FontName','Times New Roman', ...
    'FontSize',10)

ylabel('\tau_b [MPa]', ...
    'FontName','Times New Roman', ...
    'FontSize',10)

set(gca, ...
    'FontName','Times New Roman', ...
    'FontSize',10)
