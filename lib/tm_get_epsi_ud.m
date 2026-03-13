function epsi_ud = tm_get_epsi_ud(epsi_uk,gamma_s)

arguments (Input)
    epsi_uk     (1,1) double
    gamma_s (1,1) double = tm_get_gamma_s
end

arguments (Output)
    epsi_ud (1,1) double
end

% Body
epsi_ud = epsi_uk / gamma_s;
end