function o = prviodboj(p,v)
%Sprejme zacetne koordinate p in zacetno hitrost v (nekje na mizi) ter
%vrne koord prvega odboja

%standardne dimenzije mize
a=254;
b=127;

px = p(1);
py = p(2);
vx = v(1);
vy = v(2);

k = vy/vx; %koef zac premice
y = @(x) k*(x-px) + py;

%kje premica seka robove mize?
%ker zogice zacne znotraj kvadra, bosta v kvadru dve presecisci
%glede na predznak vx (gre levo/desno) dolocimo pravega

%presecisca
x1 = fzero(@(x) y(x), a/2); %spodnja
x2 = fzero(@(x) y(x) - b, a/2); %zgornja
%ostali presecisci so pri x=0 in x=a

A = [x1, round(y(x1))];
B = [x2, round(y(x2))];
C = [0, -k*px + py];
D = [a, k*(a-px)+py];

M = [A;B;C;D];
%iz matrike M najprej vrzemo ven presecisca izven kvadra
TF3 = M(:,1)<0;
TF4 = M(:,1)>a;
TFF = TF3 | TF4;
M(TFF,:) = [];
%
TF5 = M(:,2)<0;
TF6 = M(:,2)>b;
TFFF = TF5 | TF6;
M(TFFF,:) = [];

%sedaj ostaneta še presecisci znotraj kvadra
if vx > 0 %gre desno, vzamemo tistega z večjim x
    if M(1,1) > M(2,1)
        o = M(1,:);
    else
        o = M(2,:);
    end
else %gre levo
    if M(1,1) <M(2,1)
        o = M(1,:);
    else
        o = M(2,:);
    end
end

%OPOMBA: funkcija ne deluje, če se zogica premika samo levo desno ali gor
%dol.
%Handling za to je v  funkciji odboji1