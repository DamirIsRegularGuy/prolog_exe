% Пол
male(ivan).
male(oleg).
male(victor).
male(boris).
male(maksim).
male(georgiy).
male(konstantin).
male(leonid).
male(petr).
male(sergey).
male(semen).

female(anna).
female(nina).
female(vera).
female(alla).
female(larisa).
female(natalia).
female(nadegda).
female(lubov).
female(svetlana).
female(liliya).

% Брак
marriged(ivan, anna).
marriged(anna, ivan).

marriged(oleg, vera).
marriged(vera, oleg).

marriged(larisa, viktor).
marriged(viktor, larisa).

marriged(maksim, nadegda).
marriged(nadegda, maksim).

% Родители и дети
parent(boris, anna).

parent(ivan, nina).
parent(anna, nina).
parent(ivan, oleg).
parent(anna, oleg).

parent(oleg, alla).
parent(vera, alla).
parent(oleg, svetlana).
parent(vera, svetlana).
parent(oleg, larisa).
parent(vera, larisa).
parent(oleg, konstantin).
parent(vera, konstantin).

parent(maksim, vera).
parent(nadegda, vera).
parent(maksim, lubov).
parent(nadegda, lubov).

parent(larisa, natalia).
parent(viktor, natalia).
parent(larisa, leonid).
parent(viktor, leonid).
parent(larisa, liliya).
parent(viktor, liliya).
parent(larisa, petr).
parent(viktor, petr).

parent(lubov, georgiy).

parent(konstantin, sergey).
parent(konstantin, semen).

% ребёнок
child(C, P) :- parent(P, C).

% мать / отец
mother(M, C) :- female(M), parent(M, C).
father(F, C) :- male(F), parent(F, C).

% брат / сестра
sibling(X, Y) :-
    parent(P, X),
    parent(P, Y),
    X \= Y.

brother(B, X) :- 
    setof((B, X), (sibling(B, X), male(B)), Pairs),
    member((B, X), Pairs).
sister(S, X) :- 
    setof((S, X), (sibling(S, X), female(S)), Pairs),
    member((S, X), Pairs).

% дедушка / бабушка
grandparent(G, X) :-
    parent(G, P),
    parent(P, X).

grandmother(G, X) :-
    grandparent(G, X),
    female(G).

grandfather(G, X) :-
    grandparent(G, X),
    male(G).

% предок / потомок
pred(A, X) :- parent(A, X).
pred(A, X) :-
    parent(P, X),
    pred(A, P).

pot(D, X) :- pred(X, D).

% дядя / тётя
aunt(A, X) :-
    parent(P, X),
    sister(A, P).

aunt(A, X) :-
    parent(P, X),
    brother(B, P),
    marriged(B, A).

uncle(U, X) :-
    parent(P, X),
    brother(U, P).

uncle(U, X) :-
    parent(P, X),
    sister(S, P),
    marriged(S, U).


% кузен / кузина
cousin(C, X) :-
    parent(PX, X),
    parent(PC, C),
    sibling(PX, PC).

cousin_male(C, X) :-
    distinct(C, cousin(C, X)),
    male(C).

cousin_female(C, X) :-
    distinct(C, cousin(C, X)),
    female(C).
