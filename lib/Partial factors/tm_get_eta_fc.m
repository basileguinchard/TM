function eta_fc = tm_get_eta_fc(fck)

arguments (Input)
    fck (1,1) double
end

arguments (Output)
    eta_fc (1,1) double
end

% Body
eta_fc = (40/fck)^(1/3);
eta_fc = min(eta_fc,1.0);
end