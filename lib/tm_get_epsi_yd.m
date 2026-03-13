function epsi_yd = tm_get_epsi_yd(fsd,Es)

arguments (Input)
    fsd     (1,1) double
    Es (1,1) double 
end

arguments (Output)
    epsi_yd (1,1) double
end

% Body
epsi_yd = fsd / Es;
end