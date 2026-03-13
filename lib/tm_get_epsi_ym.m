function epsi_ym = tm_get_epsi_ym(fsm,Es)

arguments (Input)
    fsm     (1,1) double
    Es (1,1) double 
end

arguments (Output)
    epsi_ym (1,1) double
end

% Body
epsi_ym = fsm / Es;
end