function alphaOpt = tm_get_alphaOpt(eps_x, rho, fsd, fcd, beta)

arguments (Input)
    eps_x    (1,:) double
    rho      (1,1) double
    fsd      (1,1) double
    fcd      (1,1) double
    beta     (1,1) double {mustBeBetween(beta,0,180,"closed")}
  
end

arguments (Output)
    alphaOpt (1,:) double
end

K0 = rho * (fsd/fcd) * sind(beta);

disc = (0.89*K0).^2 + 440*K0.*(eps_x + 0.001);

alphaOpt = nan(size(eps_x));

% indices où le discriminant est OK
idx = find(disc >= 0);

% calcul de s = sin^2(alpha) sur ces indices (racine +)
s = (0.89*K0 + sqrt(disc(idx))) / 2;

% garder seulement les s physiques
okS = (s >= 0) & (s <= 1);

% indices finaux où alpha existe
idx_ok = idx(okS);

% assignation (même taille à gauche/droite)
alphaOpt(idx_ok) = asind(sqrt(s(okS)));
end
