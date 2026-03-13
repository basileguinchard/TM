function epsi_c0 = tm_get_epsi_c0(fcm)

arguments (Input)
    fcm     (1,1) double
end

arguments (Output)
    epsi_c0 (1,1) double
end

% Body
epsi_c0 = (-0.6*(fcm^(1/3)))/1000;
end