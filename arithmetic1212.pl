mult(X, Y, R):-
    R is X * Y.

/*
is/2 can supports:

E1 + E2 addition 
float(E1) float equivalent of E1
E1 − E2 subtraction 
E1 << E2 left shift
E1 ∗ E2 multiplication 
E1 >> E2 right shift
E1/E2 division 
E1/ \ E2 bitwise and
E1//E2 integer division 
E1 \ /E2 bitwise or
E1 mod E2 modulo (sign of E1) 
\E1 bitwise complement
−E1 unary minus 
min(E1, E2) minimum
abs(E1) absolute value 
max(E1, E2) maximum
integer(E1) truncate toward 0

Some useful arithmetic predicates:
E1 < E2 less than
E1 =< E2 equal or less Danger: not <= !!!
E1 >= E2 greater or equal
E1 > E2 greater than
E1 =:= E2 equal (only numbers)
E1 = \ = E2 not equal (only numbers)
All of these take ground arithmetic expressions as both arguments
*/