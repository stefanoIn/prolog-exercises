% list sum
sumList([H|[]], H).
sumList([H|T], S):-
    sumList(T, S1),
    S is S1 + H.

% tail recoursive list sum
sumList([H|T], S):-
    sumListv2([H|T], S).

sumListv2([], ACC, ACC).
sumListv2([H|T], ACC, S):-
    ACC1 is ACC + H,
    sumListv2(T, ACC1, S).

% computing the max of a list
maximum(X, Y, X):-
    X >= Y.

maximum(X, Y, Y):-
    X < Y.

maxList([H], H).
maxList([H|T], R):-
    maxList(T, R1),
    maximum(R1, H, R).

    
