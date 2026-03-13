function fsk = tm_get_fsk(steelClass)

arguments (Input)
    steelClass (1,:) char
end

arguments (Output)
    fsk (1,1) double
end

% Body
switch lower(steelClass)

    case {'b500a' 'b500b' 'b500c'}

        fsk = 500;

   

    otherwise

        error("The requested steel class is not supported.")

end


end