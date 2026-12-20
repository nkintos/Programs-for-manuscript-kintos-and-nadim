% fig2_nullclines.m
% Components of the VL-nullclines and the nullclines of the unforced (p = 0)
% 2-D models of the CabPK-elicited (red) and MCN1-elicited (blue) gastric
% mill rhythms (Fig. 2). Runs in GNU Octave or MATLAB.
% Units: g (mS/cm^2), V, E, k (mV), t (ms).

clear; clf;

% ===================================== PARAMETERS ===============
% ===== LG leak current =====
IextL=0;
gleakL=1; EleakL=-60;

% ===== Int1-LG synapse =====
IextI=0;
gIL=5; EIL=-80;
vIL=-30; kIL=5;
gleakI=0.75; EleakI=10;
gLI=2; ELI=-80;
vLI=-30; kLI=5;
gP=0; Ep=-60;
per=1000; dur=500;
vq=-35; kq=3;   

% ===== MCN1-LG synapse =====
gs=10.5; Es=0;	 
vmis=-44; kmis=20;
vthrs=-33;
tauHIs=5000; tauLOs=14000;

% ======= MCN1 electrical coupling =====
ge=0.3; Ee=25;
vz=-35; kz=2;

% ======= CabPK I_LTS current =======
glts=5.9; Elts=-2;
vmlts=-48; kmlts=8;
vthrh=-53;
tauHIh=4000; tauLOh=5000;

% ======== CabPK I_MI current ========
gmion=0.8; Emi=0;
vmi=-44; kmi=20;

% ========= I_CCAP current ===========
gccapoff=0;
gccapon=0.4; Eccap=0;
gccapon_MCN1=0.8;
vccap=-44;
kccap_MCN1=20; kccap=20;



% =============================================== VARIABLES ==============
v0 = [-80:0.01:vthrs]; v1 = [vthrs:0.01:50];
v = [v0 v1]; 
s0 = ones(size(v0)); s1 = zeros(size(v1));
s = [s0 s1];

vh0 = [-80:0.01:vthrh]; vh1 = [vthrh:0.01:50];
vh = [vh0 vh1];
h0 = ones(size(vh0)); h1 = zeros(size(vh1));
h = [h0 h1];



% =============================================== FUNCTIONS ==============
IleakL = gleakL*(v-EleakL);
    

mLI = 1./(1+exp(-(v-vLI)/kLI));
u = (IextI + (gleakI*EleakI) + (gLI*mLI*ELI)) ./ (gleakI + (gLI*mLI)); 
mIL = 1./(1+exp(-(u-vIL)./kIL));
IIL = gIL*mIL.*(v-EIL);   
q = 1./(1+exp((v-vq)/kq));


% MCN1 electrical coupling
z = 1./(1+exp(-(v-vz)/kz));
Ie_vg = ge*z.*(v-Ee);


% CabPK IMI
mmi = 1./(1+exp(-(v-vmi)/kmi));
IMIon = gmion*mmi.*(v-Emi);

mccap_MCN1 = 1./(1+exp(-(v-vccap)/kccap_MCN1));
ICCAPoff_MCN1 = gccapoff*mccap_MCN1.*(v-Eccap);
ICCAPon_MCN1 = gccapon_MCN1*mccap_MCN1.*(v-Eccap);

mccap = 1./(1+exp(-(v-vccap)/kccap));
ICCAPoff_CabPK = gccapoff*mccap.*(v-Eccap);
ICCAPon_CabPK = gccapon*mccap.*(v-Eccap);


% ============================================== NUMERATORS ==========        
Num_MCN1_vg = IleakL + IIL + Ie_vg + ICCAPoff_MCN1 - IextL;

Num_MCN1_ccap_vg = IleakL + IIL + Ie_vg + ICCAPon_MCN1 - IextL;

Num_CabPK = IleakL + IIL + IMIon + ICCAPoff_CabPK - IextL;

Num_CabPK_ccap = IleakL + IIL + IMIon + ICCAPon_CabPK - IextL;


% ================================================ DENOMINATORS =========
mmis = 1./(1+exp(-(v-vmis)/kmis));
Den_MCN1 = gs*(mmis).*(v-Es);


mlts = 1./(1+exp(-(v-vmlts)/kmlts));
Den_CabPK = glts*(mlts).*(v-Elts);


% ================================================ NULLCLINES ==========
Nul_MCN1_vg = (-1*Num_MCN1_vg) ./ Den_MCN1;

Nul_ccap_MCN1_vg = (-1*Num_MCN1_ccap_vg) ./ Den_MCN1;

Nul_CabPK = (-1*Num_CabPK) ./ Den_CabPK;

Nul_ccap_CabPK = (-1*Num_CabPK_ccap) ./ Den_CabPK;



% =============================================== PLOTS =============
 
% ============================= Ileak IIL =========================
subplot(2,3,1), plot(v,IleakL,'r'), axis([-80 50 -30 250]), grid on
xlabel('V_L'), ylabel('Leak')


subplot(2,3,2), plot(v,IIL,'r'), axis([-80 50 -50 250]), grid on
	% hold on, plot(v,IILf,'r') 
xlabel ('V_L'), ylabel ('IIL')


subplot(2,3,3), plot(v,IMIon,'r'), axis([-80 50 -50 50]), grid on
hold on, plot(v, Ie_vg, 'b')
xlabel ('V_L'), ylabel('IMI')


subplot(2,3,4), plot(v,Den_MCN1,'b'), axis([-80 50 -300 100]), grid on
hold on, plot(v,Den_CabPK,'r')
xlabel ('V_L'), ylabel ('Denominators')


subplot(2,3,5), plot(v,Nul_MCN1_vg,'b'), axis([-80 50 -0.1 1.5]), grid on
hold on, plot(v,s,'b')
hold on, plot(v,Nul_CabPK,'r')
hold on, plot(vh,h,'r')
xlabel ('V_L'), ylabel ('h (red), s (blue)')

% The VL-nullclines with CCAP (Nul_ccap_CabPK, Nul_ccap_MCN1_vg) are computed
% above but not plotted in Fig. 2.


