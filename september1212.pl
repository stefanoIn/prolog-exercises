/*
 
  Given a list of couples (Number, Elem), implement the
  repli(ListOfCouples, ListWithReplications)
  predicate that replicates the second element of each couple as many times as indicated in its first
  element.
   Example (you should succeed in executing it, with the arguments in the given order and the same
  expected result):
   ?- repli([(2,a), (3,b), (1,c), (3,c), (0,d), (1,a)], Result).
    Result = [a, a, b, b, b, c, c, c, c, a]
*/

replicateElement(_, 0, []).

replicateElement(EL, N, [EL|R]):-
    N > 0, 
    N1 is N - 1, 
    replicateElement(EL, N1, R).

repli([], []).

repli(ListOfCouples, ListWithReplications):-
    replicator(ListOfCouples, ListWithReplications).

replicator([], []).

replicator([(N, EL)|T], ListWithReplications):-
    replicator(T, R1),
    replicateElement(EL, N, ReplicatedEl),
    append(ReplicatedEl, R1, ListWithReplications).

/*
  Implement the predicate
  evenArg(Term, EvenArgs)
  that collects the even arguments of Term (arguments in position 2, 4, 6, 8, 10, ..., counting arguments
  starting from 1) in the EvenArgs list. If Term has no arguments (it is a constant like f, and not a
  compound term like f(x, y, z)) the evenArg predicate should fail.
  At least the three tests below must be passed to obtain 3 points. To test your code they will be called
  exactly as they are, with the arguments in the given order and the same expected result.
  evenArg(f(a(1,2), b(2,3), c(3,4), d(4,5), e(5,6), f(6,7), g(7,8),
  h(8,9)), EvenArgs).
  EvenArgs = [b(2,3), d(4,5), f(6,7), h(8,9)]
  evenArg(f(a(1,2), b(2,3), c(3,4), d(4,5), e(5,6), f(6,7), g(7,8)),
  EvenArgs).
  EvenArgs = [b(2,3), d(4,5), f(6,7)]
  evenArg(f, EvenArgs).
  false
*/

evenArg(Term, EvenArgs):-
    functor(Term, _, Arity),
    Arity > 0,
    Term =.. [_|T], 
    evenator(T, EvenArgs).

evenator([], []).

evenator([H|T], [H|R]):-
    evenator(T, R),
    arg(1, H, ARG),
    ARG mod 2 =:= 0.

evenator([H|T], R):-
    evenator(T, R),
    arg(1, H, ARG),
    ARG mod 2 =\= 0. 
    