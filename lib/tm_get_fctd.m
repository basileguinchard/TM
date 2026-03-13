function fctd = tm_get_fctd(fctk, gamma_c)

arguments (Input)
    fctk     (1,1) double
    gamma_c (1,1) double

    
end

arguments (Output)
    fctd (1,1) double
end

% Body
fctd = fctk/gamma_c;
end