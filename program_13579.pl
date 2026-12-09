% my_last(X,[a,b,c,d]).
my_last(X, [X]).
my_last(X, [_|T]) :-
    my_last(X, T).

% almost_my_last(X,[a,b,c,d]).
almost_my_last(X, [X,_]).
almost_my_last(X, [_,Y|T]) :-
    almost_my_last(X, [Y|T]).

% element_at(X,[a,b,c,d,e],3).
element_at(X, [X|_], 1).
element_at(X, [_|T], N) :-
    element_at(X, T, N1),
    N is N1 + 1,
    N > 1.

% my_len([a,b,c,d,e], N)
my_len([], 0).
my_len([_|L], N) :-
    my_len(L, N1),
    N is N1 + 1.

% rev([a,b,c,d], L)
rev(In, Out) :- rev(In, [], Out).

rev([], Out, Out).
rev([X|Xs], Acc, Out) :-
    rev(Xs, [X|Acc], Out).

% pali([a,n,n,a])
pali(L) :- rev(L, L).

% my_flatten([a, [b, [c, d], e]], X).
my_flatten(X, [X]) :- \+ is_list(X).
my_flatten([], []).
my_flatten([H|T], Out) :-
    my_flatten(H, Out1),
    my_flatten(T, Out2),
    append(Out1, Out2, Out).

% compress([a,a,a,a,b,c,c,a,a,d,e,e,e,e],X).
compress([], []).
compress([X], [X]).
compress([X,X|T], Out) :-
    compress([X|T], Out).
compress([X,Y|T], [X|Out]) :-
    X \= Y,
    compress([Y|T], Out).

% ?- pack([a,a,a,a,b,c,c,a,a,d,e,e,e,e],X).
% X = [[a,a,a,a],[b],[c,c],[a,a],[d],[e,e,e,e]]

collect_same(_, [], [], []).
collect_same(X, [X|T], [X|T1], Rest) :-
    collect_same(X, T, T1, Rest).
collect_same(X, [Y|T], [], [Y|T]) :-
    X \= Y.

pack([], []).
pack([X|Xs], Out) :-
    collect_same(X, Xs, Xg, Rest),
    pack(Rest, Work),
    append([[X|Xg]], Work, Out).

% ?- encode([a,a,a,a,b,c,c,a,a,d,e,e,e,e],X).
% X = [[4,a],[1,b],[2,c],[2,a],[1,d][4,e]]

encode([], []).
encode([X|Xs], [(Count, X)|Rest]) :-
    collect_same(X, Xs, Xg, Rem),
    length([X|Xg], Count),
    encode(Rem, Rest).

encode_mod([], []).
encode_mod([X|Xs], [Elem|Rest]) :-
    collect_same(X, Xs, Xg, Rem),
    length([X|Xg], Count),
    ( Count =< 1 ->
        Elem = X;
        Elem = (Count, X)
    ),
    encode_mod(Rem, Rest).

% decode([(4, a), (1, b), (2, c), (2, a), (1, d), (4, e)], X).
% X = [a,a,a,a,b,c,c,a,a,d,e,e,e,e]
decode([], []).
decode([(0, _)|T], Rest) :- decode(T, Rest).
decode([(Count, X)|T], [X|Rest]) :-
    C1 is Count - 1,
    decode([(C1, X)|T], Rest).

decode_mod([], []).
decode_mod([(0, _)|T], Rest) :- decode_mod(T, Rest).
decode_mod([(Count, X)|T], [X|Rest]) :-
    C1 is Count - 1,
    decode_mod([(C1, X)|T], Rest).
decode_mod([X|T], [X|Rest]) :-
    decode_mod(T, Rest).

% count_same_seq(a, [a,a,a,b,d,a], N, Rest).
% N = 3, Rest = [b,d,a]

count_same_seq(_, [], 0, []).
count_same_seq(X, [X|T], Count, Rest) :-
    count_same_seq(X, T, C1, Rest),
    Count is C1 + 1.
count_same_seq(X, [Y|T], 0, [Y|T]) :-
    X \= Y.

% encode_direct([a,a,a,a,b,c,c,a,a,d,e,e,e,e],X).
% X = [[4,a],b,[2,c],[2,a],d,[4,e]]

encode_direct([], []).
encode_direct([X|Xs],[Elem|Rest]) :-
    count_same_seq(X, Xs, C1, Rem),
    Count is C1 + 1,
    (
        Count > 1 ->
        Elem = (Count, X);
        Elem = X
    ),
    encode_direct(Rem, Rest).

% dupli([a,b,c,c,d],X).
dupli([], []).
dupli([X|T], [X,X|Rest]) :-
    dupli(T, Rest).

% dupli([a,b,c],3,X).
dupli(In, N, Out) :- dupli(In, N, N, Out).

dupli([], _, _, []).
dupli([_|T1], N, 0, Out) :- dupli(T1, N, N, Out).
dupli([H1|T1], N, Left, [H1|Rest]) :-
    Left > 0,
    L1 is Left - 1,
    dupli([H1|T1], N, L1, Rest).

% drop([a,b,c,d,e,f,g,h,i,k],3,X).
drop(In, N, Out) :- drop(In, N, N, Out).

drop([], _, _, []).
drop([_|T], N, 1, Rest) :-
    drop(T, N, N, Rest).
drop([H|T], N, L, [H|Rest]) :-
    L > 1,
    L1 is L - 1,
    drop(T, N, L1, Rest).

% split_2([a,b,c,d,e,f,g,h,i,k],3,L1,L2).
split_2(L, 0, [], L).
split_2([H|T], N, [H|Rest], L2) :-
    N > 0,
    N1 is N - 1,
    split_2(T, N1, Rest, L2).

% slice([a,b,c,d,e,f,g,h,i,k],3,7,L).
slice([X|_], 1, 1, [X]).
slice([H|T], 1, E, [H|Rest]) :-
    E > 1,
    E1 is E - 1,
    slice(T, 1, E1, Rest).
slice([_|T], S, E, Out) :-
    S > 1,
    S1 is S - 1,
    E1 is E - 1,
    slice(T, S1, E1, Out).

% ?- rotate([a,b,c,d,e,f,g,h],3,X).
% X = [d,e,f,g,h,a,b,c]
% 
% ?- rotate([a,b,c,d,e,f,g,h],-2,X).
% X = [g,h,a,b,c,d,e,f]

rotate(In, 0, In).
rotate(In, N, Out) :-
    N > 0,
    length(In, TotLen),
    N1 is N mod TotLen,
    SLen is TotLen - N1,
    length(S, SLen),
    length(E, N1),
	append(E, S, In),
	append(S, E, Out).

rotate(In, N, Out) :-
    N < 0,
    length(In, TotLen),
    N1 is (N mod TotLen) + TotLen,
    rotate(In, N1, Out).

% ?- remove_at(X,[a,b,c,d],2,R).
% X = b
% R = [a,c,d]
remove_at(X, [X|Rest], 1, Rest).
remove_at(X, [Y|Ys], N, [Y|Out]) :-
    N > 0,
    N1 is N - 1,
    remove_at(X, Ys, N1, Out).

% ?- insert_at(alfa,[a,b,c,d],2,L).
% L = [a,alfa,b,c,d]
insert_at(Atom, [X|Xs], 1, [Atom,X|Xs]).
insert_at(Atom, [X|Xs], N, [X|Out]) :-
    N > 0,
    N1 is N - 1,
    insert_at(Atom, Xs, N1, Out).

% range(4,9,L).
% L = [4,5,6,7,8,9]
range(E, E, [E]).
range(S, E, [S|Rest]) :-
    S < E,
    S1 is S + 1,
    range(S1, E, Rest).

% fib
fib(N, F) :- fib(N, F, 0, 1).

fib(0, A, A, _).
fib(1, A, _, A).
fib(N, F, Acc1, Acc2) :-
    N > 1,
    A2 is Acc1 + Acc2,
    N1 is N - 1,
    fib(N1, F, Acc2, A2).

% sub_set
sub_set([], []).
sub_set([H|T], [H|Rest]) :-
    sub_set(T, Rest).
sub_set([_|T], Rest) :-
    sub_set(T, Rest).

subsetWithCardinality(In, N, Out) :-
    length(Out, N),
    sub_set(In, Out).

allSubsetsWithCardinality(In, N, Out) :-
    findall(S, subsetWithCardinality(In, N, S), Out).

% partsOf
partsOf(Set, Parts) :-
    findall(S, sub_set(Set, S), Parts).

% my_sort
my_sort(List, Sorted) :-
    setof(X, member(X, List), Sorted).

% my_arg
my_arg(Arg, Term, Value) :-
    nonvar(Term),
    Term =.. [_|Args],
    (nonvar(Arg) ->
        Arg > 0,
        Arg1 is Arg - 1,
        nth0(Arg1, Args, Value)
    ;
        nth0(Arg1, Args, Value),
        Arg is Arg1 + 1
    ).

my_arg1(Arg, Term, Value) :-
    nonvar(Term),
    Term =.. [_|Args],
    (nonvar(Arg) ->
        Arg > 0,
        nth1(Arg, Args, Value)
    ;
        nth1(Arg, Args, Value)
    ).

% my_functor
my_functor(Term, Name, Arity) :-
    nonvar(Term),
    Term =.. [Name|Args],
    length(Args, Arity).

my_functor(Term, Name, Arity) :-
    var(Term),
    nonvar(Name),
    nonvar(Arity),
    length(Args, Arity),
    Term =.. [Name|Args].

% my_univ
my_univ(Term, [Name|Args]) :-
    nonvar(Term),
    functor(Term, Name, Arity),
    collect_args(0, Arity, Term, Args).

my_univ(Term, List) :-
    nonvar(List),
    List = [Name|Args],
    length(Args, Arity),
    functor(Term, Name, Arity),
    collect_args(0, Arity, Term, Args).

collect_args(Tot, Tot, _, []).
collect_args(N, Tot, Term, [Value|Rest]) :-
    arg(N1, Term, Value),
    N1 is N + 1,
    collect_args(N1, Tot, Term, Rest).

% oddArgs
oddArgs(Term, Out) :-
    Term =.. [_|Args],
    pickOdd(Args, 0, Out).

pickOdd([], _, []).
pickOdd([H|T], N, [H|Rest]) :-
    0 is N mod 2,
    N1 is N + 1, 
    pickOdd(T, N1, Rest).
pickOdd([_|T], N, Rest) :-
    1 is N mod 2,
    N1 is N + 1, 
    pickOdd(T, N1, Rest).

% evenArgs
evenArgs(Term, Out) :-
    Term =.. [_|Args],
    pickEven(Args, 0, Out).

pickEven([], _, []).
pickEven([H|T], N, [H|Rest]) :-
    1 is N mod 2,
    N1 is N + 1,
    pickEven(T, N1, Rest).
pickEven([_|T], N, Rest) :-
    0 is N mod 2,
    N1 is N + 1,
    pickEven(T, N1, Rest).

% functor_list
functor_list([], []).
functor_list([H|T], [Functor|Rest]) :-
    functor(H, Functor, _),
    functor_list(T, Rest).

% all_functors (recursive)
all_functors(Term, List) :- 
    all_functors(Term, List, []).

all_functors(Term, [Name|List1], List0) :-
    functor(Term, Name, Arity),
    Arity > 0,
    all_functors_aux(Arity, Term, List1, List0).

all_functors(Term, List0, List0) :-
    functor(Term, _, Arity),
    Arity =:= 0.

all_functors_aux(0, _, List0, List0).

all_functors_aux(N, Term, List, List0) :-
    N > 0,
    arg(N, Term, Arg),
    all_functors(Arg, List1, List0),
    N1 is N - 1,
    all_functors_aux(N1, Term, List, List1).

% findall/setof
all_indices(Elem, List, Indices) :-
    findall(X, element_at(Elem, List, X), Indices).

pair_element(_, [], []).
pair_element(X, [Y|Ys], [(X,Y)|Rest]) :-
    pair_element(X, Ys, Rest).

cartesian([], _, []).
cartesian([H|T], List2, Product) :-
    pair_element(H, List2, HeadPairs),
    cartesian(T, List2, TailPairs),
    append(HeadPairs, TailPairs, Product).

cartesian_2(List1, List2, Product) :-
    findall((X, Y), (member(X, List1), member(Y, List2)), Product).

diff_2(ListA, ListB, Result) :-
    setof(Elem, (
        (member(Elem, ListA), \+ member(Elem, ListB)); % In A but not in B
        (member(Elem, ListB), \+ member(Elem, ListA))  % In B but not in A
    ), Result).

collect_values(Key, PairList, Values) :-
    bagof(V, member(Key-V, PairList), Values).

msort([], []).
msort([X], [X]).
msort(List, Sorted) :-
    length(List, Len),
    Half is Len // 2,
    length(Left, Half),
    append(Left, Right, List),
    msort(Left, SortedLeft),
    msort(Right, SortedRight),
    merge(SortedLeft, SortedRight, Sorted),
    !.

merge([], Right, Right).
merge(Left, [], Left).
merge([H1|T1], [H2|T2], Result) :-
    (H1 =< H2 ->
        Result = [H1|Merged],
        merge(T1, [H2|T2], Merged);

    	Result = [H2|Merged],
        merge([H1|T1], T2, Merged)
    ).

% my_set

my_set(In, Out) :-
    setof(X, member(X, In), Out).

my_set2([], []).
my_set2([X|Xs], [X|Rest]) :-
    delete(Xs, X, NoX),
    my_set2(NoX, Rest).

% ?- intersection([1,2,3],[2,3,4],R).  % R = [2,3]
% ?- difference([1,2,3],[2,3],R).      % R = [1]
% ?- difference([1,2,2,3],[2],R).      % R = [1,3]

difference(L1, L2, Out) :-
    findall(X, (member(X, L1), \+ member(X, L2)), Out).

intersection(L1, L2, Out) :-
    findall(X, (member(X, L1), member(X, L2)), Out).

diff([], _, []).
diff([X|Xs], Ys, Out) :-
    member(X, Ys),
    !,
    diff(Xs, Ys, Out).

diff([X|Xs], Ys, [X|Out]) :-
    diff(Xs, Ys, Out).

inter([], _, []).
inter([X|Xs], Ys, [X|Out]) :-
    member(X, Ys),
    !,
    inter(Xs, Ys, Out).

inter([_|Xs], Ys, Out) :-
    inter(Xs, Ys, Out).

union(L1, L2, Out) :-
    findall(X, (member(X, L1); member(X, L2)), Out).

union(L1, [], L1).
union([], L2, L2).
union([X|L1], L2, [X|Out]) :-
    !,
    union(L1, L2, Out).
union([_|L1], L2, Out) :-
    union(L1, L2, Out).
