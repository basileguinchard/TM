function taub = tm_get_taub_sia_269_2_2011(diam,cy,cx,s,fr,fctm)

arguments (Input)
    diam            (1,1) double
    cy              (1,1) double
    cx              (1,1) double
    s               (1,1) double
    fr              (1,1) double
    fctm            (1,1) double

end

arguments (Output)
    taub   (1,1) double
    
end

% Bond strength reduction factor related to concrete cover thickness
kb_c = min(0.5 + 0.5*cy/diam,1);

% Bond strength reduction factor related to reduced bar spacing
kb_s = min((s-diam)/(5*diam),1);

% Bond strength reduction factor related to relative rib area
kb_fr = min(0.55 + 8*fr, 1);  

% Final bond strength reduction factor
kb_total = kb_c*kb_s*kb_fr;

fbd = 1.4*fctm/1.5;

taub = kb_total * fbd;