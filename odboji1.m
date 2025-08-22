function A = odboji1(p,v)
%Funkcija sprejme začetni položaj in hitrost biljardne žogice.
%S pomocjo funkcije rob in prviodboj, dobimo koord prvih n odbojev.
%Matrika A ima v prvem stolpcu x-koord odbojev, v drugem pa y
n = 100;

A = zeros(n,2); %recimo n=100

%dimenzije biljardne mize so standardne: dolzina=254cm, sirina=127cm
%biljardna miza bo kvader z ogljišči (0,0), (254,0), (254,127), (0,127)
vx = v(1);
vy = v(2);
A(1,:) = [p(1),p(2)]; %zacetni polozaj

if vy==0 && vx~=0 %gre vodoravno
    md = [254 ,p(2)];%samo dva mozna odboja
    ml = [0, p(2)];
    for i=2:n
        if vx>0 %gre desno
            A(i,:) = md;
            if p(2)<4 || p(2)>123 %zadane luknjo
                break;
            end
            vx=-vx; %sicer spremeni smer
        else %gre levo
            A(i,:)=ml;
            if p(2)<4 || p(2)>123 %zadane luknjo
                break;
            end
            vx=-vx; %spremeni smer
        end
    end



elseif vx==0 && vy~=0 %gre navpično
    mg = [p(1), 127]; %dva mozna odboja
    md = [p(1), 0];
    for i=2:n
        if vy>0 %gre gor
            A(i,:) = mg;
            if p(1)<4 || p(1)>250 %luknja
                break;
            end
            vy=-vy; %spremeni smer
        else %gre dol
            A(i,:)=md;
            if p(1)<4 || p(1)>250 %luknja
                break;
            end
            vy=-vy; %spremeni smer
        end
    end

elseif vx~=0 && vy~=0 %zogica gre po neki dejanski premici skozi zacetno tocko
    A(2,:) = prviodboj(p,v);
    
    k = vy/vx; %koef premice v smeri hitrosti
    
    %sedaj for loop, ko enkrat zadane stranico
    for i=3:n
        px = A(i-1,1); %nov zacetni polozaj je star koncni
        py = A(i-1,2);
        %break če zadane luknjo takoj na prvem udarcu
        if px>250 && py<4
            break;
        elseif px>250 && py>123
            break;
        elseif px<4 && py<4
            break;
        elseif px<4 && py>123
            break;
        elseif (254/2 - 2  <px) && (px<254/2+2) && py==127
            break;
        elseif (254/2 - 2  <px) && (px<254/2+2) && py==0
            break;
        end
        
        k = -k; %odbojni zakon (matematicno abs vrednost na premicah)
        m = rob(px,py,k);
        %break če zadane luknjo eventually
        if m(1)>250 && m(2)<4
            break;
        elseif m(1)>250 && m(2)>123
            break;
        elseif m(1)<4 && m(2)<4
            break;
        elseif m(1)<4 && m(2)>123
            break;
        elseif (254/2 - 2  <m(1)) && (m(1)<254/2+2) && m(2)==127
            break;
        elseif (254/2 - 2  <m(1)) && (m(1)<254/2+2) && m(2)==0
            break;
        end
            A(i,:) = m; %če ne zadane dodamo odboj
    end
    
    A = A(any(A,2),:); %pobrišemo ničelne vrstice v primeru da se prej ustavi
    
    %dodati je treba še zadnji element, ko gre zogica v luknjo
    k = (-1)^(n)*k;
    z = rob(A(end,1),A(end,2),k);
    A = [A; z];

end




