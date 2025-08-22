function [M,G] = premice(x_touch, y_touch)
% x_touch so x-koord dotikov roba mize, y_touch pa y-koord
%funkcija vrne premice med zaporednimi dotikalisci, kjer je
%M linspaci (pravilno orientirani), G pa premice nad temi linspaci
n = length(x_touch); %število odbojev. Opomba: length(x_touch) = length(y_touch)

M1 = zeros(n-1, 90); %90 je pač neka cifra za razdelitev linspace
G1 = zeros(n-1, 90);

for i=1:n-1
    M1(i,:) = linspace(x_touch(i),x_touch(i+1),90);
end
M = M1'; %da uporabimo plot, rabim spremeniti matriko v list
M = M(:)';

if all(M==M(1)) %žogica gre samo gor in dol
    for i=1:n-1
        G1(i,:) = linspace(y_touch(i),y_touch(i+1),90);
    end
else
    %premica skozi tocki (a,b) in (c,d)
    for i=1:n-1
        x = linspace(x_touch(i),x_touch(i+1),90);
        a = x_touch(i);
        b = y_touch(i);
        c = x_touch(i+1);
        d = y_touch(i+1);
        G1(i,:) = (d-b)./(c-a).*(x-c) +d;
    end
end



G = G1';
G = G(:)';