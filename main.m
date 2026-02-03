
clc; clear; close all;

tspan = [0 10];
x0 = [0; 0; deg2rad(0.1); 0];

[t,x] = ode45(@Practica2SMSS_V1, tspan, x0);

figure
plot(t,x)
legend('x_c','x_c punto','\alpha','\alpha punto')
grid on