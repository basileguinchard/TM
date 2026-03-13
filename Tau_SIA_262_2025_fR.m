% SIA 262:2025 — tau_b en fonction de fR (interpolation linéaire)
clear all

% ----------------------------
% Constantes
% ----------------------------
cx          = 20;      % mm
s           = 150;     % mm
kcp         = 1;
sigma_sd    = 300;    % MPa (modifié)

% Paramètres fixés
diam = 12;            % mm
cy   = 30;            % mm
fck  = 50;            % MPa (fixé)

% Axe horizontal : fR
fR = linspace(0, 0.056, 40);

% Préallocation
taub = zeros(size(fR));

% ----------------------------
% Calcul de lbd "normal" (cas fR=0.056)
% ----------------------------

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

% Longueur d'ancrage de base (eq. 108)
lbd_norm = 50 * kcp * diam * ...
           ((sigma_sd/435)^(3/2)) * ...
           ((25/fck)^(1/2)) * ...
           ((diam/20)^(1/3)) * ...
           ((1.5*diam/cd_used)^(1/2));

% Majoration par k_lbd
lbd_norm = k_lbd * lbd_norm;

% Cas fR = 0 (pénalisation)
lbd_zero = 3.5 * lbd_norm;

% Tau aux deux extrêmes
tau_norm = (diam * sigma_sd) / (4 * lbd_norm);   % fR = 0.056
tau_zero = (diam * sigma_sd) / (4 * lbd_zero);   % fR = 0

% ----------------------------
% Interpolation linéaire entre (fR=0, tau_zero) et (fR=0.056, tau_norm)
% ----------------------------
taub = tau_zero + (fR / 0.056) * (tau_norm - tau_zero);

% ----------------------------
% Tracé (style rapport)
% ----------------------------
figure; hold on

plot(fR, taub, ...
    'Color','k', ...
    'LineStyle','-', ...
    'LineWidth',1.2)

grid on
ylim([0 6])

xlabel('f_R [-]', ...
    'FontName','Times New Roman', ...
    'FontSize',10)

ylabel('\tau_b [MPa]', ...
    'FontName','Times New Roman', ...
    'FontSize',10)

set(gca, ...
    'FontName','Times New Roman', ...
    'FontSize',10)
