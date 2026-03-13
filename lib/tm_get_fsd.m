function fsd = tm_get_fsd(fsk,gamma_s)

arguments (Input)
    fsk     (1,1) double
    gamma_s (1,1) double = tm_get_gamma_s
end

arguments (Output)
    fsd (1,1) double
end

% Body
fsd = fsk / gamma_s;
end