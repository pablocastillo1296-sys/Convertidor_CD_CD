function dx = Convertidor_CD_DC_funcion(t,x,L,C,R,Uin,D)

iL = x(1);
Vc = x(2);

d = D;   % Modelo promedio

%if mod(t,T) < D*T
 %   d = 1;
%else
 %   d = 0;
%end

diL = -(1/L)*Vc + (Uin/L)*d;
dVc = (1/C)*iL - (1/(R*C))*Vc;

dx = [diL; dVc];

end