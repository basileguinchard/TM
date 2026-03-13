clear all
epsi2 = -2/1000;
beta = 90; % [°]
ductility = 'B'; %Classe de ductilité
ksy = 0.7412;
ksu = 0.4548;
fsm = 550;
Es = 205000;
epsis_uk = 50/1000;
gamma_s = 1.15;
epsis_y = fsm/Es;
epsis_ud = epsis_uk/gamma_s;
epsi_beta_sup = ksy * epsis_y;
epsi_beta_inf = ksu * epsis_ud;

epsi_x = linspace(-1e-3, 4e-3, 1000);

den_sup = sqrt((epsi_beta_sup - epsi2) ./ (epsi_x - epsi2)) - cosd(beta);
den_inf = sqrt((epsi_beta_inf - epsi2) ./ (epsi_x - epsi2)) - cosd(beta);

alpha_sup = atand( sind(beta) ./ den_sup );
alpha_inf = atand( sind(beta) ./ den_inf );

%SIA 262
alpha_SIA_262 = min( max(20 + 10000 .* epsi_x, 20), 45 );

%Model Code 2020
switch ductility
    case 'A'
        alpha_MC2020 = 20 + 4000 .* epsi_x;
    case 'B'
        alpha_MC2020 = 15 + 3000 .* epsi_x;
    case {'C','D'}
        alpha_MC2020 = 13 + 2500 .* epsi_x;
    otherwise
        error('Classe de ductilité inconnue. Choisissez A, B, C ou D.');
end


figure;
plot(epsi_x, alpha_sup, 'Color', 'b', 'LineWidth', 2, 'LineStyle','--'); hold on;
plot(epsi_x, alpha_inf, 'Color', 'b', 'LineWidth', 2, 'LineStyle','-');hold on;
plot(epsi_x,alpha_SIA_262, 'Color', 'r', 'LineWidth', 2, 'LineStyle','-');hold on;
plot(epsi_x, alpha_MC2020, 'Color', 'g', 'LineWidth', 2);
grid on; box on;
xticks(-1e-3:0.5e-3:4e-3);
xticklabels(string((-1:0.5:4))); % affichage en ‰
xlabel('\epsilon_x [‰]');
ylabel('\alpha [°]');
title('\alpha_{sup} et \alpha_{inf} en fonction de \epsilon_x');
legend({'\alpha_{sup}', '\alpha_{inf}', 'SIA 262', 'Model Code'}, 'Location', 'best');




%%
alpha_sup = atand( sind(beta) ./ ( sqrt((epsi_beta_sup - epsi2) ./ (epsi_x - epsi2)) - cosd(beta) ) );
alpha_inf = atand( sind(beta) ./ ( sqrt((epsi_beta_inf - epsi2) ./ (epsi_x - epsi2)) - cosd(beta) ) );
