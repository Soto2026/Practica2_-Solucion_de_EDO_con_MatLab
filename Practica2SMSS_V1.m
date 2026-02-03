

function dxdt = Practica2SMSS_V1(~,x)
    % x(1) = x_c
    % x(2) = x_c punto
    % x(3) = alpha
    % x(4) = alpha punto
    
    % Parametros 
    Ip = 0.0079;
    Mc = 0.7031;
    Lp = 0.3302;
    Mp = 0.23;
    Fc = 0;
    Beq = 4.3;
    g = 9.81;
    Bp = 0.0024;

    A = (Ip + Mp*(Lp^2))*Fc;
    B = (Mp^2)*(Lp^2)*g;
    C = (Ip + Mp*(Lp^2))*Beq;
    D = Ip*Mp*Lp - (Mp^2)*(Lp^3);
    E = Mp*Lp*Bp;
    F = (Mc + Mp)*Mp*g*Lp;
    G = (Mc + Mp)*Bp;
    H = Fc*Mp*Lp;
    K = (Mp^2)*(Lp^2);
    M = Beq*Mp*Lp;
    N = (Mc + Mp)*Ip + Mc*Mp*(Lp^2);
    P = (Mp^2)*(Lp^2);

    dxdt = zeros(4,1);
    
    dxdt(1) = x(2);
    dxdt(2) = (A + B*cos(x(3))*sin(x(3)) - C*x(2) - D*x(4)^2*sin(x(3)) - E*x(4)*cos(x(3))) ...
               / (N + P*sin(x(3))^2);
    dxdt(3) = x(4);
    dxdt(4) = (F*sin(x(3)) - G*x(4) + H*cos(x(3)) - K*x(4)^2*sin(x(3))*cos(x(3)) - M*x(2)*cos(x(3))) ...
               / (N + P*sin(x(3))^2);
end
