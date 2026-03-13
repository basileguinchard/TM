function alpha = tm_get_alpha(eps_x, beta, eps_beta, eps_2)

arguments (Input)
    eps_x    (1,:) double
    beta     (1,1) double {mustBeBetween(beta,0,180,"closed")}
    eps_beta (1,1) double
    eps_2    (1,1) double
end

arguments (Output)
    alpha (1,:) double
end


nom   = sind(beta);
denom = sqrt( (eps_beta - eps_2) ./ (eps_x - eps_2) ) - cosd(beta);

alpha = atand(nom./denom);
end
