epsilon_sy  = 0.214/100;
epsilon_su  = 4.5/100;
ftm         = 710;
fym         = 550;
epsilon_s  =  linspace(epsilon_sy, epsilon_su, 1000);

a           = (epsilon_s-epsilon_sy)/(epsilon_su-epsilon_sy);
b           = (2-(ftm/fym))^2;

omega_y     = 1-0.85*(1-exp(-5*a.^b));

plot(epsilon_s, omega_y, 'LineWidth', 2)
grid on
xlabel('\epsilon_s (‰)')
ylabel('\Omega_y')

xticks_values = linspace(epsilon_sy, epsilon_su, 6);
xticks(xticks_values);
xticklabels(xticks_values * 1000);   % conversion en ‰