function Ec = tm_get_Ec(fcm)

arguments (Input)
    fcm     (1,1) double
    
end

arguments (Output)
    Ec (1,1) double
end

% Body
Ec = 10000*(fcm^(1/3));
end