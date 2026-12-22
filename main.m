clear
addpath("Subfunctions\");
addpath("TestImage\");
m = 256;
n = 256;
InputImgFilePath='0085.png';
InputImg = im2double(imread(InputImgFilePath));
if size(InputImg, 3) == 3
    InputImg = rgb2gray(InputImg);
end
InputImg = imresize(InputImg, [m,n]);
imgo=mat2gray(InputImg);

Nstep=4;  % four-step
IPhase = (0:Nstep-1)*2*pi/Nstep;
[II,JJ] = getFourierpath(m,n);
num =length(II);
Intensity=zeros(Nstep*num,1);
for i = 1 : num
    for j =1 : Nstep
        temp=zeros(m,n);
        temp(II(i),JJ(i)) = m*n*exp(1i*IPhase(j));
        Pattern=  real(ifft2(ifftshift(temp)));
        Patterndither= Floyd_Steinberg_pn(Pattern);
        Intensity((i-1)*Nstep+j,1)=sum( Patterndither.*InputImg,'all');
     end
end          
N_Measurement=Intensity(1:4:end)-Intensity(3:4:end)+1i*(Intensity(2:4:end)-Intensity(4:4:end));
OutputImg=cell(1,20);
SSIM_sR=zeros(1,20);
PSNR_sR=zeros(1,20);
for i=1:20
    SamplingRatio=i*0.05;
    sample_num = round(num* SamplingRatio);
    Ffull = complete_Fspec(II(1:sample_num), JJ(1:sample_num), N_Measurement(1:sample_num),  m, n);
    OutputImg{1,i}=mat2gray(real((ifft2(ifftshift(Ffull)))));
    SSIM_sR(1,i) = ssim(OutputImg{1,i},imgo);
    PSNR_sR(1,i)=psnr(OutputImg{1,i},imgo);
end

figure
tiledlayout(1,1,"TileSpacing","tight","Padding","tight")
plot(5:5:100,PSNR_sR(1,:),'r-s','LineWidth',2)
% ylim([16 32])
legend('PN')
ylabel('PSNR(dB)','FontSize',18,'FontName','Times New Roman','FontWeight','bold')
xlabel('Sampling rate(%)','FontSize',18,'FontName','Times New Roman','FontWeight','bold')
set(gca, 'FontName', 'Times New Roman', 'FontSize', 15,'FontWeight','bold','LineWidth',1)

figure
tiledlayout(1,1,"TileSpacing","tight","Padding","tight")
plot(5:5:100,SSIM_sR(1,:),'r-s','LineWidth',2)
% ylim([0.3 0.9])
legend('PN')
ylabel('SSIM','FontSize',18,'FontName','Times New Roman','FontWeight','bold')
xlabel('Sampling rate(%)','FontSize',18,'FontName','Times New Roman','FontWeight','bold')
set(gca, 'FontName', 'Times New Roman', 'FontSize', 15,'FontWeight','bold','LineWidth',1)
