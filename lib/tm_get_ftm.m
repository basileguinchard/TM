function ftm = tm_get_ftm(steelClass)

arguments (Input)
    steelClass (1,:) char
end

arguments (Output)
    ftm (1,1) double
end

% Body
switch lower(steelClass)

    case 'b500a'

        ftm = 600;

    case 'b500b'

        ftm = 710;

    case 'b500c'

        ftm = 640;

    otherwise

        error("The requested steel class is not supported.")

end


end