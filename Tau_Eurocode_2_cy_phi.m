 clear all
%Eurocode 2 — tau_b en fonction de cy/phi
% ----------------------------
% Données matériaux / géométrie
% ----------------------------
cx        = 75;      % mm
s         = 150;     % mm
fctm      = 4.1;     % MPa
neta_1    = 1;
neta_2    = 1;
sigma_sd  = 435;     % MPa
gamma_c   = 1.5;
alpha_1   = 1;
alpha_3   = 1;
alpha_4   = 1;
alpha_5   = 1;

% ----------------------------
% Diamètres (une courbe par Ø)
% ----------------------------
diam = [8 12 16];

% ----------------------------
% Axe horizontal : cy/phi
% ----------------------------
ratio = linspace(1, 4, 180);   % cy/phi

% Préallocation
taub = zeros(length(diam), length(ratio));

% ----------------------------
% Calculs
% ----------------------------
for j = 1:length(diam)
    phi = diam(j);

    for i = 1:length(ratio)
        cy = ratio(i) * phi;

        % Distance critique
        cd = min([s/2, cx, cy]);

        % Facteur alpha_2
        alpha_2 = 1 - 0.15 * (cd - phi) / phi;
        alpha_2 = min(max(alpha_2, 0.7), 1.0);

        % Résistances
        fctk_0_05 = 0.7 * fctm;
        fctd      = fctk_0_05 / gamma_c;
        fbd       = 2.25 * fctd * neta_1 * neta_2;

        % Longueur d'ancrage requise
        lb_rqd = (phi/4) * (sigma_sd / fbd);

        % Longueur minimale
        lb_min = max([0.3 * lb_rqd, 10 * phi, 100]);

        % Longueur d'ancrage de calcul
        lbd = max([alpha_1 * alpha_2 * alpha_3 * alpha_4 * alpha_5 * lb_rqd, lb_min]);

        % Contrainte d'adhérence
        taub(j,i) = (phi * sigma_sd) / (4 * lbd);
    end
end

% ----------------------------
% Tracé (style rapport)
% ----------------------------
figure; hold on

lineStyles = {'-','--','-.'};     % plein, tireté, tiret-point
markers    = {'o','d','^'};       % cercle, carré, triangle

Nmark = 9;                        % espacement commun des marqueurs (équidsistant)
phase = [0 3 6];                  % déphasage pour éviter la superposition

for j = 1:length(diam)
    idx = (1+phase(j)) : Nmark : length(ratio);   % indices des marqueurs

    plot(ratio, taub(j,:), ...
        'Color','k', ...
        'LineStyle', lineStyles{j}, ...
        'LineWidth', 1, ...
        'Marker', markers{j}, ...
        'MarkerSize', 5, ...
        'MarkerIndices', idx, ...
        'DisplayName', sprintf('\\phi = %d mm', diam(j)));
end

grid on
ylim([0 7])
xlim([1 4])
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
