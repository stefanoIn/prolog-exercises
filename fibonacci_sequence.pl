:- dynamic fib_stupid/2.
:- dynamic fib_smart/2.

fib(0, 0).
fib(1, 1).
fib(N, R):-
    write("Call of fibonacci for "), write(N), nl,
    N > 1,
   	N1 is N - 1,
    N2 is N - 2,
    fib(N1, R1),
    fib(N2, R2),
    R is R1 + R2.

% F(0) = 0; F(1) = 1, F(n) = F(n-1) + F(n-2). 
fib_stupid(0, 0).
fib_stupid(1, 1).
fib_stupid(N, R):-
    write("Call of fibonacci for "), write(N), nl,
    N > 1, 
    N1 is N - 1, 
    N2 is N - 2, 
    fib_stupid(N1, R1),
    fib_stupid(N2, R2), 
    R is R1 + R2,
    assert(fib_stupid(N, R)).


fib_smart(0, 0).
fib_smart(1, 1).
fib_smart(N, R):-
    write("Call of fibonacci for "), write(N), nl,
    N > 1, 
    N1 is N - 1,
    N2 is N - 2, 
    fib_smart(N1, R1), 
    fib_smart(N2, R2), 
    R is R1 + R2,
    asserta(fib_smart(N, R)).