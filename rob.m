function M = rob(px,py,k)
%Funkcija rob sprejme polozaj na enem od robov in koeficient k, ki predstavlja naklon
%premice, po kateri želimo da se žogica premika.
%Vrne koordinate na nekem drugem robu mize.


%standardne dimenzije mize
a=254;
b=127;

y = @(x) k*(x-px) + py; %zacetna premica

%najdem presecisca z vsemi stranicami
x1 = fzero(@(x) y(x), a/2); %spodnja
x2 = fzero(@(x) y(x) - b, a/2); %zgornja
%ostali dve presecisci so pri 0 in a=254

%presecisca, roundamo y vrednosti presecisca zaradi numerike (MORAJO biti 0 ali 127)
A = [x1, round(y(x1))]; %prvo presecisce
B = [x2, round(y(x2))];
C = [0, -k*px + py];
D = [a, k*(254-px) + py];

M= [A;B;C;D];
%sedaj iscem pravo presecisce

%tisto presecisce, kjer zacnemo ni pravo
tol1 = 1; %ker ocitno matlabu ni jasno da 127 ni manjse od 127

TF1 = abs(M(:,1)-px)<tol1/2; 
TF2 = abs(M(:,2)-py)<tol1/2;
TF = TF1 & TF2;
M(TF,:) = [];  

%ostanejo 3 presecisca
%zaradi monotonosti premice je lahko samo eno z x\in[0,a] in y\in[0,b]

TF3 = M(:,1)<0;
TF4 = M(:,1)>a;
TFF = TF3 | TF4;
M(TFF,:) = [];
%
TF5 = M(:,2)<0;
TF6 = M(:,2)>b;
TFFF = TF5 | TF6;
M(TFFF,:) = [];

%OPOMBA: funkcija ne deluje, če se zogica premika samo levo desno ali gor
%dol.
%Handling za to je v  funkciji odboji1
