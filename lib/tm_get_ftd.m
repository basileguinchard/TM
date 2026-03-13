function ftd = tm_get_ftd(ftk,gamma_s)

arguments (Input)
    ftk     (1,1) double
    gamma_s (1,1) double = tm_get_gamma_s
end

arguments (Output)
    ftd (1,1) double
end

% Body
ftd = ftk / gamma_s;
end