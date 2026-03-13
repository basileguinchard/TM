A1 = load("alpha_phi12_hot_rolled_model_code_2020_fck50_cy_20_kbeb0.mat");
A2 = load("alpha_phi12_hot_rolled_model_code_2020_fck50_cy_20_kbeb15.mat");

figure; hold on; grid on; box on;

% === cold worked (bleu)
plot(A2.eps_x, A2.alpha(2,:), 'b--',  'LineWidth', 1.6, 'DisplayName', 'ϕ12 kbeb 0 - sup');
plot(A2.eps_x, A2.alpha(1,:), 'b-', 'LineWidth', 1.6, 'DisplayName', 'ϕ12 kbeb 0 - inf');
plot(A2.eps_x, A2.alpha(3,:), 'k','LineWidth', 1.6, 'DisplayName', 'opt');

% === bilinear (vert)
plot(A1.eps_x, A1.alpha(2,:), 'g--',  'LineWidth', 1.6, 'DisplayName', 'ϕ12 kbeb 15 - sup');
plot(A1.eps_x, A1.alpha(1,:), 'g-', 'LineWidth', 1.6, 'DisplayName', 'ϕ12 kbeb 15 - inf');
%plot(A1.eps_x, A1.alpha(3,:), 'g<', 'LineWidth', 1.6, 'DisplayName', 'ϕ12 kbeb 15 - opt');

xlabel('\epsilon_x');
ylabel('\alpha');
title('Comparaison des lois constitutives – α_{sup} et α_{inf}');
legend('Location','best');
