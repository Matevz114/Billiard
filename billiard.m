function h = billiard(p,v)
%Sprejme zacetni polozaj in hitrost zogice, vrne animacijo.

k=0.1; %koef trenja
g=9.81; %gravitacijski pospesek

if p(1)<0 || p(1) > 254 || p(2)<0 || p(2)>127
    error('Žogica ni na mizi!')
elseif norm(v)>1000
    error('Žogice je odletela iz mize!')
elseif norm(v)==0
    hold on
    plot(p(1),p(2),Marker="O",MarkerFaceColor="red")
    plot([0 0 254 254 0], [0 127 127 0 0],'LineWidth',3,'Color','b')
    viscircles([0 0; 0 127; 254 0; 254 127; 127 0; 127 127], [2 2 2 2 2 2],'Color','black',LineWidth=8)
    hold off
    error('Mogoče je pametno žogico malo udariti;)')
end

A = odboji1(p,v); %dobim matriko odbojev

t=norm(v)/(g*k); %koliko casa potuje zogica
s= -g*k*t^2 / 2 + norm(v)*t; %koliko poti prepotuje

B = zeros(size(A)); %B bo matrika le prvih nekaj odbojev ob upoštevanju trenja
B = [p(1) p(2);B]; %zacetni polozaj bo ziher noter

for i=1:length(A)-1
    c = sqrt((A(i,1) - A(i+1,1))^2 + (A(i,2) - A(i+1,2))^2);
    if s>c %c je razdalja med dvema odbojema na robu. Če je s>c pride do naslednjega roba
        B(i+1,:) = A(i+1,:); %dodam naslednji rob
        s=s-c; %pot ki jo še prepotuje se zmanjša
    elseif s>0 %če pa preostala pot ni zadosti velika se premaknemo samo v smeri vektorja med odboji
        B(i+1,:) = [A(i,1) A(i,2)] + s.*([A(i+1,1)-A(i,1), A(i+1,2)-A(i,2)]./norm([A(i+1,1)-A(i,1), A(i+1,2)-A(i,2)]));
        s=-1; %pač neka vrednost da se if stavek ne zgodi
    end
end

B = B(any(B,2),:);%pobrišemo potencialne ničelne vrstice (B je bila zeros(...))

%v primeru, da takoj zadane luknjo je treba zaradi specialnega
%programiranja vzeti le prvi dve vrstici matrike A
if A(2,1)>250 && A(2,2)<4
    B = A(1:2,:);
elseif A(2,1)>250 && A(2,2)>123
    B = A(1:2,:);
elseif A(2,1)<4 && A(2,2)<4
    B = A(1:2,:);
elseif A(2,1)<4 && A(2,2)>123
    B = A(1:2,:);
elseif (254/2 - 2  <A(2,1)) && (A(2,1)<254/2+2) && A(2,2)==127
    B = A(1:2,:);
elseif (254/2 - 2  <A(2,1)) && (A(2,1)<254/2+2) && A(2,2)==0
    B = A(1:2,:);
end


A1 = B(:,1); % x-koord odbojev
A2 = B(:,2);% y-koord odbojev
[M,G] = premice(A1,A2);

h=figure;
hold on;
plot([0 0 254 254 0], [0 127 127 0 0],'LineWidth',3,'Color','b')%pool table
viscircles([0 0; 0 127; 254 0; 254 127; 127 0; 127 127], [2 2 2 2 2 2],'Color','black',LineWidth=8) %luknje
axis([0 300 0 150]);
grid on;
box on;
hPlot = plot(NaN,NaN,'O','MarkerFaceColor','red');
for k = 2:length(M) %loop za risanje
    set(hPlot, 'XData', M(k), 'YData', G(k));
    drawnow();
    %pause(k/10000);?
end
hold off;


