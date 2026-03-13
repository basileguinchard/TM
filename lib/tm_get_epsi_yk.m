function epsi_yk = tm_get_epsi_yk(fsk,Es)

arguments (Input)
    fsk     (1,1) double
    Es (1,1) double 
end

arguments (Output)
    epsi_yk (1,1) double
end

% Body
epsi_yk = fsk / Es;
end