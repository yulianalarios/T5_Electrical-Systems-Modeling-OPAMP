% Función dinámica (Sistemas eléctrico)
function dx = dinamica5(t,x)

%Parámetros
R1 = 1000;
R2 = 1000;
R3 = 10000;
R4 = 15000;
C1 = 1e-7;
C2 = 1e-7;

vin = @(t) 1;

dx = zeros(2,1);

% Nuevas variables
vb = x(1);        % dvb = dx(1)
vbp = x(2);       % dvbp = dx(2)

% Espacios de estado
dx(1) = x(2);
dx(2) = ( vin(t) -x(1) -(R1*C1 - ((R1*R4*C2)/R3) + R2*C1)*x(2) )/(R1*R2*C1*C2);

end