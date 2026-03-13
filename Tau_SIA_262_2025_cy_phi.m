% SIA 262:2025 — tau_b en fonction de cy/phi (avec correction k_lbd si c_d,act < Ø)
clear all

% Constantes
cx          = 75;
s           = 160;
kcp         = 1;
fck         = 50;
sigma_sd    = 435;

% Diamètres fixes (une courbe par Ø)
diam = [8 12 16];

% Axe horizontal : cy/Ø
ratio = linspace(0.1, 4, 180);

% Préallocation
taub = zeros(length(diam), length(ratio));

% Calculs
for j = 1:length(diam)
    phi = diam(j);

    for i = 1:length(ratio)
        cy = ratio(i) * phi;

        % Enrobage effectif "actuel"
        cd_act = min([0.5*s, cx, cy, 3.75*phi]);

        % Correction SIA 262:2025 (si c_d,act < Ø)
        if cd_act < phi
            cd_used = phi;
            k_lbd = 1 / (0.5 + 0.5 * (cd_act/phi));
        else
            cd_used = cd_act;
            k_lbd = 1;
        end

        % Longueur d'ancrage (eq. 108 avec cd_used)
        lbd = 50 * kcp * phi * ...
              ((sigma_sd/435)^(3/2)) * ...
              ((25/fck)^(1/2)) * ...
              ((phi/20)^(1/3)) * ...
              ((1.5*phi/cd_used)^(1/2));

        % Majoration par k_lbd
        lbd = k_lbd * lbd;

        % Contrainte d'adhérence
        taub(j,i) = (phi * sigma_sd) / (4 * lbd);
    end
end

% Tracé
figure; hold on

lineStyles = {'-','--','-.'};   % plein, tireté, tiret-point

for j = 1:length(diam)
    plot(ratio, taub(j,:), ...
        'Color','k', ...
        'LineStyle', lineStyles{j}, ...
        'LineWidth', 1.2, ...
        'DisplayName', sprintf('\\phi = %d mm', diam(j)));
end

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


legend('Location','southeast', ...
    'FontName','Times New Roman', ...
    'FontSize',10)

set(gca, ...
    'FontName','Times New Roman', ...
    'FontSize',10)
