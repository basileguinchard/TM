function fck = tm_get_fck(concreteClass)

arguments (Input)
    concreteClass (1,:) char
end

arguments (Output)
    fck (1,1) double
end

% Body
switch lower(concreteClass)

    case 'c12/15'

        fck = 12;

    case 'c16/20'

        fck = 16;
    
    case 'c20/25'
        
        fck = 20;
     
    case 'c25/30'

        fck = 25;
        
    case 'c30/37'

        fck = 30;

    case 'c35/45'

        fck = 35;

    case 'c40/50'

        fck = 40;

    case 'c45/55'

        fck = 45;

    case 'c50/60'

        fck = 60;
    
    otherwise

        error("The requested concrete class is not supported.")

end


end