clear
close all
clc

L = 2e-3;
C = 10e-6;
R = 10;
Uin = 32;

D = 0.4;



tspan = [0 0.002];

x0 = [0 0];

[t,x] = ode45(@(t,x) Convertidor_CD_DC_funcion(t,x,L,C,R,Uin,D),tspan,x0);

iL = x(:,1);
Vc = x(:,2);

figure
plot(t,iL,'LineWidth',2)
title('Corriente del Inductor')
xlabel('Tiempo (s)')
ylabel('i_L (A)')
grid on

figure
plot(t,Vc,'LineWidth',2)
title('Voltaje del Capacitor')
xlabel('Tiempo (s)')
ylabel('V_c (V)')
grid on