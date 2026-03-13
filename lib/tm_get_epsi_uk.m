function epsi_uk = tm_get_epsi_uk(steelClass)

arguments (Input)
    steelClass (1,:) char
end

arguments (Output)
    epsi_uk (1,1) double
end

% Body
switch lower(steelClass)

    case 'b500a'

        epsi_uk = 25/1000;

    case 'b500b'

       epsi_uk = 50/1000;

    case 'b500c'

       epsi_uk = 75/1000;

    otherwise

        error("The requested steel class is not supported.")

end


end