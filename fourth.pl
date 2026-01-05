simple_sum(0, 0).
simple_sum(N, S):-
    N>0,
    N1 is N-1,
    simple_sum(N1, S1),
    S is S1 + N.

new_sum(0, -1).
new_sum(N, S):-
    N>0,
    N1 is N-1,
    new_sum(N1, S1),
    S is S1 + 2*N - 1.

fact(0, 1).
fact(N, F):-
    N>0,
    N1 is N-1,
    fact(N1, F1),
    F is N * F1.

exp_sum(0, 1).
exp_sum(N, S):-
    N>0,
    N1 is N-1,
    exp_sum(N1, S1),
    (fact(N, F)),
    S is S1 + 1/F.

log_sum(1, 1).
log_sum(N, S):-
    N>0,
    N1 is N-1,
    log_sum(N1, S1),
    C is (-1)**(N-1),
    S is S1 + C/N.

pi_4_sum(1, 1).
pi_4_sum(N, S):-
    N>0,
    N1 is N-1,
    pi_4_sum(N1, S1),
    C is (-1)**(N-1),
    S is S1 + C/(2*N-1).

pi2_6_sum(1, 1).
pi2_6_sum(N, S):-
    N>0,
    N1 is N-1,
    pi2_6_sum(N1, S1),
    S is S1 + 1/(N**2).

pi2_12_sum(1, 1).
pi2_12_sum(N, S):-
    N>0,
    N1 is N-1,
    pi2_12_sum(N1, S1),
    C is (-1)**(N-1),
    S is S1 + C/(N**2).

pi2_8_sum(1, 1).
pi2_8_sum(N, S):-
    N>0,
    N1 is N-1,
    pi2_8_sum(N1, S1),
    S is S1 + 1/((2*N-1)**2).

exp_x_sum(_, 0, 1).
exp_x_sum(X, N, S):-
    N>0,
    N1 is N-1,
    exp_x_sum(X, N1, S1),
    fact(N, F),
    C is X**N / F,
    S is S1 + C.


sin_sum(_, 0, 0).
sin_sum(X, N, S):-
    N>0,
    N1 is N-1,
    sin_sum(X, N1, S1),
    fact(2*N1+1, F),
    C is ((-1)**N1) * (X**(2*N1+1)) / F,
    S is S1 + C.

cos_sum(_, 0, 1).
cos_sum(X, N, S) :-
    N > 0,
    N1 is N - 1,
    cos_sum(X, N1, S1),
    fact(2*N, F),
    C is ((-1)**N) * (X**(2*N)) / F,
    S is S1 + C.

atan_sum(_, 0, 0).
atan_sum(X, N, S):-
    N>0,
    N1 is N-1,
    atan_sum(X, N1, S1),
    C is ((-1)**N1) * (X**(2*N1+1)) / (2*N1+1),
    S is S1 + C.



