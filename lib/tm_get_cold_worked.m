function [y,Es] = tm_get_cold_worked(x,ft,fs,eps_u,eps_y,eps_pl_0_002)

arguments (Input)
    x             (1,:) double
    ft            (1,1) double
    fs            (1,1) double
    eps_u         (1,1) double
    eps_y         (1,1) double
    eps_pl_0_002  (1,1) double
end

arguments (Output)
    y   (1,:) double
    Es  (1,1) double
end

Es  = fs/(eps_y - eps_pl_0_002);
alpha = (log((eps_u - ft/Es)/eps_pl_0_002)) / (log(ft/fs));
kc = fs/(eps_pl_0_002^(1/alpha));
fun = @(y) (y/Es) + ((y/kc)^alpha) - x;
y = fzero(fun, fs);   % point de départ raisonnable fsy

% Vérification du domaine
if y < 0 || y > ft
    warning('σ_s = %.1f MPa hors domaine [0, %.1f].', y, ft);
end



end