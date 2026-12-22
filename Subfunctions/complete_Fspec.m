function Ffull = complete_Fspec(II, JJ, Fval,  m, n)

    II  = II(:);
    JJ  = JJ(:);
    Fval = Fval(:);
    Ffull = zeros(m,n);

    idx = sub2ind([m,n],II,JJ);
    Ffull(idx) = Fval;


    centerR = floor(m/2) + 1;
    centerC = floor(n/2) + 1;

    IIc = mod(2*centerR - II - 1,m) + 1;
    JJc = mod(2*centerC - JJ - 1,n) + 1;

    idxc = sub2ind([m,n],IIc,JJc);

    Ffull(idxc) = conj(Fval);

    self = (IIc == II) & (JJc == JJ);

    if any(self)
        Ffull(idx(self)) = real(Fval(self));
    end

end

