function fsm = tm_get_fsm(steelClass)

arguments (Input)
    steelClass (1,:) char
end

arguments (Output)
    fsm (1,1) double
end

% Body
switch lower(steelClass)

    case 'b500a'

        fsm = 545;

    case 'b500b'

        fsm = 550;

    case 'b500c'

        fsm = 535;

    otherwise

        error("The requested steel class is not supported.")

end


end