% Paramétros simulink_electrico2

R1 = 1000;
R2 = 1000;
R3 = 10000;
R4 = 15000;
C1 = 1e-7;
C2 = 1e-7;

n  = 1 + R4/R3;
a2 = R1*R2*C1*C2;
a1 = (R1*C1) - (R1*R4/R3)*C2 + (R2*C1);

num = [n];
den = [a2 a1 1];