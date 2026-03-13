function fctm = tm_get_fctm(fck)

arguments (Input)
    fck     (1,1) double
    
end

arguments (Output)
    fctm (1,1) double
end

% Body
fctm = 0.3*(fck^(2/3));
end