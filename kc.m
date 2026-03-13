fck = 30;
fcm = fck + 8;
epsi_c1d = -2/1000;
epsi_c0 = -0.6*fcm^(1/3)/1000;
epsi_c2d = -3/1000;
epsi_2 = epsi_c0;

epsi_x = 2/1000;

% Plage d’angles en degrés
alpha = 1:0.1:60;

epsi_1 = epsi_x + (epsi_x - epsi_2) .* (cotd(alpha)).^2;
kc = 1./ (1.25+ 60*epsi_1) ; % ≤1
kc = min(kc, 1);
% Tracé
figure;
plot(alpha, kc, 'LineWidth', 1.8);
grid on;
xlabel('\alpha (deg)');
ylabel('k_c');
title('Variation de k_c en fonction de \alpha (0^\circ à 60^\circ)');
xlim([0 60]);
ylim([0 1]);