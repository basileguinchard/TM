function ftk = tm_get_ftk(steelClass)

arguments (Input)
    steelClass (1,:) char
end

arguments (Output)
    ftk (1,1) double
end

% Body
switch lower(steelClass)

    case 'b500a'

        ftk = 525;

    case 'b500b'

        ftk = 540;

    case 'b500c'

        ftk = 675;

    otherwise

        error("The requested steel class is not supported.")

end


end