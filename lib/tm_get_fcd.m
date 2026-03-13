function fcd = tm_get_fcd(fck,gamma_c,eta_fc,eta_t)

arguments (Input)
    fck     (1,1) double
    gamma_c (1,1) double = tm_get_gamma_c
    eta_fc  (1,1) double = tm_get_eta_fc(fck)
    eta_t   (1,1) double = tm_get_eta_t
end

arguments (Output)
    fcd (1,1) double
end

% Body
fcd = (eta_fc * eta_t * fck) / gamma_c;
end