% Comparaison effet des nervures
% SIA 269/2:2011 vs SIA 262:2025 vs Model Code 2020
clear all; close all; clc

%% =======================================================================
% Données communes
%% =======================================================================

diam     = 12;        % mm
cy       = 30;        % mm
cx       = 75;        % mm
s        = 150;       % mm
fck      = 50;        % MPa
sigma_sd = 300;       % MPa
kcp      = 1;

% Axe horizontal
fR = linspace(0, 0.056, 40);

% Préallocation
tau_SIA269 = zeros(size(fR));
tau_SIA262 = zeros(size(fR));
tau_MC2020 = zeros(size(fR));

%% =======================================================================
% 1) SIA 269/2:2011 — contrainte d'adhérence locale
%% =======================================================================

fctm = 0.3 * fck^(2/3);          % MPa
fbd  = 1.4 * fctm / 1.5;

ratio = cy / diam;
kb_c  = min(0.5 + 0.5 * ratio, 1);
kb_s  = min((s - diam) / (5 * diam), 1);

for i = 1:length(fR)
    kb_fr = min(0.55 + 8 * fR(i), 1);
    kb_total = kb_c * kb_s * kb_fr;
    tau_SIA269(i) = kb_total * fbd;
end

%% =======================================================================
% 2) SIA 262:2025 — interpolation équivalente
%% =======================================================================

cd_act = min([0.5*s, cx, cy, 3.75*diam]);

if cd_act < diam
    cd_used = diam;
    k_lbd = 1 / (0.5 + 0.5 * (cd_act/diam));
else
    cd_used = cd_act;
    k_lbd = 1;
end

lbd_norm = 50 * kcp * diam * ...
           ((sigma_sd/435)^(3/2)) * ...
           ((25/fck)^(1/2)) * ...
           ((diam/20)^(1/3)) * ...
           ((1.5*diam/cd_used)^(1/2));

lbd_norm = k_lbd * lbd_norm;
lbd_zero = 3.5 * lbd_norm;

tau_norm = (diam * sigma_sd) / (4 * lbd_norm);
tau_zero = (diam * sigma_sd) / (4 * lbd_zero);

tau_SIA262 = tau_zero + (fR / 0.056) .* (tau_norm - tau_zero);

%% =======================================================================
% 3) MODEL CODE 2020
%    fR = 0     → Eq. (20.3-5)
%    fR = 0.056 → modèle MC2020 (klbs)
%    interpolation linéaire
%% =======================================================================

% -------- fR = 0 → Eq. (20.3-5)
ktc     = 1.0;
eta1    = 0.5;
eta2    = 1.0;
kbeb    = 0;
gamma_c = 1.5;

cmin = min(cx, cy);

lb_MC_0 = diam * ( ...
    ( sigma_sd / ( ...
        9 * ktc * ...
        (fck/25)^0.5 * ...
        (cmin/diam)^eta1 * ...
        (gamma_c/1.5)^(-eta2) ...
      ) )^1.25 ...
    - kbeb ...
    );

lb_MC_0 = max(lb_MC_0, 10*diam);
tau_MC_0 = (diam * sigma_sd) / (4 * lb_MC_0);

% -------- fR = 0.056 → MC2020 klbs
ktcPO   = 1;
ktcSP   = 1;
alpha_3 = 0;
ptr     = 0;

cmin_MC = min([cx, cy, s/2]);
cmax_MC = max([s/2, cx]);

alpha_2 = (cmin_MC/diam)^0.5 * (cmax_MC/cmin_MC)^0.15;
m       = max([sigma_sd/435, (sigma_sd/435)^1.8]);
kconf   = min([alpha_2 + alpha_3 + 1.5*ptr, 3.2 + 0.04*ptr]);

kmin = max([10*diam, 100, (sigma_sd*ktcPO/(8*fck^0.4))*diam]);

klbs = 67 * m * ktcSP * ...
       ((gamma_c/1.5)^0.65) * ...
       ((25/fck)^0.45) * ...
       ((diam/25)^0.35) / kconf;

lbd_MC_056 = max([(klbs - kbeb)*diam, kmin]);
tau_MC_056 = (diam * sigma_sd) / (4 * lbd_MC_056);

% -------- Interpolation linéaire
tau_MC2020 = tau_MC_0 + (fR / 0.056) .* (tau_MC_056 - tau_MC_0);

%% =======================================================================
% Tracé (style rapport)
%% =======================================================================

figure; hold on

plot(fR, tau_SIA262, 'k-', 'LineWidth',1.2, 'DisplayName','SIA 262:2025');
plot(fR, tau_MC2020, 'k--', 'LineWidth',1.2, 'DisplayName','Model Code 2020');
plot(fR, tau_SIA269, 'k:',  'LineWidth',1.2, 'DisplayName','SIA 269/2:2011');


grid on
% Limites des axes
xlim([0 0.056])
ylim([0 6])

% Graduations
yticks(0:0.5:6)
xticks([0 0.01 0.02 0.03 0.04 0.05 0.056])

xlabel('$f_R$ [-]', ...
    'Interpreter','latex', ...
    'FontSize',10)

ylabel('$\tau_b$ [MPa]', ...
    'Interpreter','latex', ...
    'FontSize',10)


legend('Location','southeast', ...
    'FontName','Times New Roman', ...
    'FontSize',10)

set(gca, ...
    'FontName','Times New Roman', ...
    'FontSize',10)