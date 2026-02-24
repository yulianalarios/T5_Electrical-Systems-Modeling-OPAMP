% Llamar al ODE (Sistema eléctrico)
T = [0 0.01];
x0 = [0 0];   % Condiciones iniciales

[t,x] = ode45(@dinamica5, T, x0);

% Parámetros
R3 = 10000;
R4 = 15000;

% Salida          
Vo  = (1 + R4/R3)*x(:,1);

% Gráficas
figure
plot(t, Vo);
grid on;

xlabel('Tiempo (s)');
ylabel('Voltaje (V)');

legend('V_o(t)');
title('Salida del sistema');
