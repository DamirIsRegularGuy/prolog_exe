add(X, Y, R) :- R is X + Y.
sub(X, Y, R) :- R is X - Y.
mul(X, Y, R) :- R is X * Y.

div_int(X, Y, R) :- 
    Y =\= 0, 
    R is X div Y.

div_float(X, Y, R) :- 
    Y =\= 0, 
    R is X / Y.

div_quot(X, Y, R) :-
    Y =\= 0,
    R is X // Y.

div_mod(X, Y, R) :-
    Y =\= 0,
    R is X mod Y.

div_rem(X, Y, R) :-
    Y =\= 0,
    R is X rem Y.

pow(X, Y, R) :- R is X ** Y.

menu :-
    write('Select an operation:'), nl,
    write('1. Add(+)'), nl,
    write('2. Sub(-)'), nl,
    write('3. Mult(*)'), nl,
    write('4. Div_Int(/)'), nl,
    write('5. Div_Double'), nl,
    write('6. Quot'), nl,
    write('7. Mod'), nl,
    write('8. Rem'), nl,
    write('9. Power'), nl,
    write('0. Exit'), nl,
    read(Choice),
    handle_choice(Choice).

handle_choice(0) :-
    write('Exiting program.'), nl, !.

handle_choice(Choice) :-
    Choice >= 1, Choice =< 9,
    write('Enter first number: '), read(X),
    write('Enter second number: '), read(Y),
    calculate(Choice, X, Y, Result),
    write('Result: '), write(Result), nl,
    nl,
    menu.

calculate(1, X, Y, R) :- add(X, Y, R).
calculate(2, X, Y, R) :- sub(X, Y, R).
calculate(3, X, Y, R) :- mul(X, Y, R).
calculate(4, X, Y, R) :- div_int(X, Y, R).
calculate(5, X, Y, R) :- div_float(X, Y, R).
calculate(6, X, Y, R) :- div_quot(X, Y, R).
calculate(7, X, Y, R) :- div_mod(X, Y, R).
calculate(8, X, Y, R) :- div_rem(X, Y, R).
calculate(9, X, Y, R) :- pow(X, Y, R).