% SIA 269/2:2011 — tau_b = f(cy/phi)
clear all
% ----------------------------
% Données matériaux / géométrie
% ----------------------------
diam = 12;        % mm (diamètre de référence, sans influence si kb_s = 1)
s    = 150;       % mm (espacement des barres)
fr   = 0.056;      % [-] aire relative des nervures
fctm = 4.1;       % MPa résistance moyenne en traction du béton

% ----------------------------
% Axe horizontal : cy/phi
% ----------------------------
ratio = linspace(0.1, 4, 180);   % cy/phi [-]
cy = ratio * diam;

% ----------------------------
% Facteurs de réduction
% ----------------------------

% Enrobage (entièrement normalisé)
kb_c = min(0.5 + 0.5 * ratio, 1);

% Espacement (constant ici)
kb_s = min((s - diam) / (5 * diam), 1);

% Nervures
kb_fr = min(0.55 + 8 * fr, 1);

% Facteur global
kb_total = kb_c * kb_s * kb_fr;

% ----------------------------
% Contrainte d'adhérence
% ----------------------------
fbd  = 1.4 * fctm / 1.5;
taub = kb_total * fbd;

% ----------------------------
% Tracé
% ----------------------------
figure; hold on

plot(ratio, taub, ...
    'Color','k', ...
    'LineStyle','-', ...
    'LineWidth', 1.2)

grid on
ylim([0 7])
xlim([0.1 4])
yticks(0:0.5:7)
xlabel('$c_y/\phi$ [-]', ...
    'Interpreter','latex', ...
    'FontSize',10)

ylabel('$\tau_b$ [MPa]', ...
    'Interpreter','latex', ...
    'FontSize',10)


set(gca, ...
    'FontName','Times New Roman', ...
    'FontSize',10)