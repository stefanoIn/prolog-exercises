stored(eggplant, 100).
stored(salad, 1200).
stored(tomato, 250).
stored(potato, 480).
stored(orange, 100).
stored(lemon, 200).
stored(lime, 50).
stored(grapefruit, 400).
stored(apple, 456).

stored(cheese, 4000).

isa(orange, citrus).
isa(lemon, citrus).
isa(lime, citrus).
isa(grapefruit, citrus).
isa(citrus, fruit).
isa(apple, fruit).
isa(fruit, vegetable).
isa(eggplant, vegetable).
isa(potato, vegetable).
isa(tomato, vegetable).
isa(salad, vegetable).

transitive_isa(X, Y):-
    isa(X, Y).

transitive_isa(X, Z):-
    isa(X, Y),
    transitive_isa(Y, Z).


transitive_stored(Superclass, Amount):-
    findall(st(Subclass, X), (stored(Subclass, X), 
                            transitive_isa(Subclass, Superclass)),
            				List),
	sum(List, Amount).

sum([], 0).
sum([st(_, N) | T], Z):-
    sum(T, Z1),
    Z is N + Z1. 

