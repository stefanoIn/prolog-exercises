nat(0).
nat(s(X)) :- nat(X).

% addition
add(0, Y, Y).
add(s(X), Y, s(Z)):-
    add(X, Y, Z).

add_y(X, 0, X).
add_y(X, s(Y), s(Z)):-
    add_y(X, Y, Z).

% multiplication
mul(0, _, 0).
mul(s(X), Y, Z):-
    mul(X, Y, Z1),
    add(Y, Z1, Z).

% division
int_div(X, Y, Z):-
    mul(Y, Z, X).

% subtraction
int_sub(X, Y, Z):-
    add(Y, Z, X).