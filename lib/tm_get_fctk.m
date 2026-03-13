function fctk = tm_get_fctk(fctm)

arguments (Input)
    fctm     (1,1) double
    
end

arguments (Output)
    fctk (1,1) double
end

% Body
fctk = 0.7*fctm;
end