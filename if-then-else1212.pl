max_ifthenelse(X, Y, MAX):- ( X > Y ->  MAX is X ; MAX is Y).

max(X, Y, X):-
    X >= Y, !.

max(X, Y, Y):-
    Y > X.