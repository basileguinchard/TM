clear all
% Diamètre en [mm]
diam = 16;
Es = 200000;
Ec = 30000;
n = Es/Ec;
rho = 1/100;
fsy = 500;
fsu = 600;
fc = 32;
fct = 0.3*fc^(2/3);
taub0 = 0.6*fc^(2/3);
taub1 = 0.3*fc^(2/3);
% Module d'écrouissage => jusqu'a quel valeur epsi courbe sigma epsi va
Esh = 6;
epsisu = 10/100;
epsismax = epsisu;
sigmasr = (fct/rho) * (1*rho*(n-1));
sigmasmax = sigmasr;
pas = 1;
sigmasmax_fin = fsu;
l0 = (diam*fct*(1-rho))/(4*taub0*rho);
% longueur moyenne des fissures
srm = 1.5*l0; 
epsisy = 0.2/100;
epsish = 0.2/100; 
kb = 2/1000;
ka = kb;
alpha = (log((epsisu-fsu/Es)/ka))/(log(fsu/fsy));
kc = fsy/(kb^(1/alpha));

%% Acier armature avec loi bilinéaire 

eps =[];
kappa_s  = [];
sigma_vals = [];
while sigmasmax <= sigmasmax_fin
    if sigmasmax <= fsy
% Pour sigmasmax ≤ fsy
epsism = sigmasmax/Es - (taub0*srm)/(Es*diam);


    elseif sigmasmax <= (fsy + (2*taub1*srm)/diam)
% Pour fsy ≤ sigmasmax ≤ (fsy + (2*taub1*srm)/diam)
epsism = (((sigmasmax-fsy)^2)*diam)/(4*Esh*taub1*srm)*(1-(Esh*taub0)/(Es*taub1))+ (((sigmasmax-fsy)/Es)*taub0/taub1+(epsisy- (taub0*srm)/(Es*diam)));


    elseif sigmasmax <= fsu
% Pour (fsy + ((2*taub1*srm)/diam) ≤ sigmasmax ≤ fsu
epsism = (sigmasmax-fsy)/Esh + (epsisy-((taub1*srm)/(Esh*diam)));

    end
    eps = [eps; epsism];
     kappa_s = [kappa_s; epsism/epsismax];
    sigma_vals = [sigma_vals; sigmasmax];
    

    sigmasmax = sigmasmax + pas;
end
figure;
subplot(2,1,1);
plot(eps, sigma_vals, 'b-', 'LineWidth', 2);
ylabel('\sigma_{max} [MPa]');
xlabel('\epsilon_{sm}');
title('Courbe \epsilon_{sm} en fonction de \sigma_{max}');
grid on;

subplot(2,1,2);
plot(eps, kappa_s, 'r-', 'LineWidth', 2);
xlabel('\epsilon_{sm}');
ylabel('\kappa_s = \epsilon_{sm}/\epsilon_{smax}');
title('Diagramme \kappa_s - \epsilon_{sm}');
grid on;


%% Contrainte-défromation armature formé à froid
epsis = (sigmas/Es) + (sigmas/kc)^alpha ;
%% Acier armature formé à froid
eps =[];
kappa_s  = [];
sigma_vals = [];
while sigmasmax <= sigmasmax_fin
    if sigmasmax <= fsy
% Pour sigmasmax ≤ fsy
%epsism = sigmasmax/Es - (taub0*srm)/(Es*diam) + (diam/(2*taub0*srm))*(1/((alpha+1)*((kc)^alpha)))*(((sigmasmax)^(alpha+1))-((sigmasmax-(2*taub0*srm)/(diam))^(alpha+1)));
epsism = (sigmasmax./Es)-(taub0.*srm)./(Es.*diam)+(diam./(2.*taub0.*srm)) .* (1./((alpha+1).*(kc.^alpha))) .*( (sigmasmax.^(alpha+1)) - ((sigmasmax - (2.*taub0.*srm)./diam).^(alpha+1)) );
    
    elseif sigmasmax <=  fsy + (2*taub1*srm)/diam
% Pour fsy ≤ sigmasmax ≤ (fsy + (2*taub1*srm)/diam)
%epsism = (diam/(4*Es*taub1*srm)) * (((sigmasmax-fsy)^2)*(1-taub0/taub1)+(2*Es)/((alpha+1)*(kc^alpha))* (((sigmasmax)^(alpha+1))-((fsy)^(alpha+1))*(1-taub1/taub0)-(taub1/taub0)*(fsy+(taub0/taub1)*(sigmasmax-fsy)-((2*taub0*srm)/diam))^(alpha+1)))+(taub0/taub1)*((sigmasmax/Es)-(fsy/Es)*(1-(taub1/taub0)))-((taub0*srm)/(Es*diam)); 
epsism = (diam./(4.*Es.*taub1.*srm)) .* (((sigmasmax - fsy).^2) .* (1 - taub0./taub1) + (2.*Es)./((alpha+1).*(kc.^alpha)) .* ((sigmasmax.^(alpha+1)) - (fsy.^(alpha+1)) .* (1 - taub1./taub0) - (taub1./taub0) .* (fsy + (taub0./taub1).*(sigmasmax - fsy) - (2.*taub0.*srm)./diam).^(alpha+1))) + (taub0./taub1) .* ((sigmasmax./Es) - (fsy./Es).*(1 - taub1./taub0)) - (taub0.*srm)./(Es.*diam);

    elseif sigmasmax <= fsu 
% Pour (fsy + ((2*taub1*srm)/diam) ≤ sigmasmax ≤ fsu
%epsism = sigmasmax/Es - (taub1*srm)/(Es*diam) + (diam/(2*taub1*srm))*(1/((alpha+1)*((kc)^alpha)))*(((sigmasmax)^(alpha+1))-((sigmasmax-(2*taub1*srm)/(diam))^(alpha+1)));
epsism = (sigmasmax./Es) - (taub1.*srm)./(Es.*diam) + (diam./(2.*taub1.*srm)) .* (1./((alpha+1).*(kc.^alpha))) .* ((sigmasmax.^(alpha+1)) - ((sigmasmax - (2.*taub1.*srm)./diam).^(alpha+1)));

    
    end
    eps = [eps; epsism];
     kappa_s = [kappa_s; epsism/epsismax];
    sigma_vals = [sigma_vals; sigmasmax];
    sigmasmax = sigmasmax + pas;
end
figure;
subplot(2,1,1);
plot(eps, sigma_vals, 'b-', 'LineWidth', 2);
ylabel('\sigma_{max} [MPa]');
xlabel('\epsilon_{sm}');
title('Courbe \epsilon_{sm} en fonction de \sigma_{max}');
grid on;

subplot(2,1,2);
plot(eps, kappa_s, 'r-', 'LineWidth', 2);
xlabel('\epsilon_{sm}');
ylabel('\kappa_s = \epsilon_{sm}/\epsilon_{smax}');
title('Diagramme \kappa_s - \epsilon_{sm}');
grid on;
%% Acier armature naturellement dur
% Explication ka, kb, kc page 12 thèse Alvarez
ka = 0.0245;
kc = 1.019858734;
kb = 0.1165;
alpha = ka*((epsish-epsisu)/(epsish-kb)); 


% Pour sigmasmax ≤ fsy
epsism = sigmasmax/Es - (taub0*srm)/(Es*diam);

% Pour fsy ≤ sigmasmax ≤ (fsy + (2*taub1*srm)/diam)
epsism = (diam/(2*taub1*srm))*(epsish*(sigmasmax-fsy)+kc*(fsu-fsy)*alpha*(1+z1*(ln(z1)-1)))+((srm-2*x)/srm)*(epsisy-((taub0*(srm-2*x))/(Es*diam)));
% avec
x = ((sigmasmax-fsy)*diam)/(4*taub1);
z1 = 1-((sigmasmax-fsy)/(kc*(fsu-fsy)));
z2 = 1- ((sigmasmax-fsy-2*taub1*srm/diam)/(kc*(fsu-fsy)));

% Pour (fsy + ((2*taub1*srm)/diam) ≤ sigmasmax ≤ fsu
epsism = epsish-((diam)/2*taub1*srm)*kc*(fsu-fsy)*alpha*(z2*(log(z2)-1)-z1*(log(z1)-1));

