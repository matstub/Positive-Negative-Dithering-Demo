function   [II,JJ]=getFourierpath(nR,nC)
%Shijian li
%2024-05-29

Xc=round((nR+1)/2);
Yc=round((nC+1)/2);

[mY,mX] = meshgrid(1:nC,1:nR);
[~,Rho]=cart2pol(mX-Xc,mY-Yc);

Halfmask=nan(nR,nC);
Halfmask(1:Xc,:)=1;
Halfmask(Xc,Yc+1:end)=nan;
if mod(nR,2)==0
   Halfmask(1,Yc+1:end)=nan; 
end
rho=Rho.*Halfmask;
[B,I]=sort(rho(:));
I=I(~isnan(B));
[II,JJ]=ind2sub([nR,nC],I);
end