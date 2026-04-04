myList([]).
myList([_|T]):-
    myList(T).

listSum([H], H).
listSum([H|T], Z):-
    listSum(T, Z1),
    Z is Z1 + H.

% membership

member(Elem, [Elem|_]).
member(Elem, [_|T]):-
    member(Elem, T).

% reversing lists
reverse([], []).
reverse([H| T], Reversed):-
    reverse(T, Z1),
    append(Z1, [H], Reversed). 
    
% find last element of the list
my_last([Elem|[]], Elem).
my_last([_|T], Z):-
        my_last(T, Z).

% find last element of the list
my_lastbutone([Elem|[_| []]], Elem).
my_lastbutone([_|T], Z):-
        my_lastbutone(T, Z).

% find the k-th element of a list
kthelem([H|_], 1, H).
kthelem([_|T], N, R):-
    N > 1, 
    N1 is N - 1, 
    kthelem(T, N1, R).

% find the number of elements in a list
numelements([], 0).
numelements([_|T], R):-
	numelements(T, R1),
	R is R1 + 1.

% find out wether a list is palindrome [a, b, c, c, b, a]
ispalindrome(List):-
    reverse(List, ListReversed),
    List = ListReversed.

% flatten a nested list structure.
flatten([], []).

flatten([H|T], Flattened) :-
    is_list(H),
    flatten(H, R2),
    flatten(T, R1),
    append(R2, R1, Flattened).

flatten([H|T], Flattened) :-
    \+ is_list(H),
    flatten(T, R1),
    append([H], R1, Flattened).
    
% remove an element
rmelement([], _, []).
rmelement([H|T], El, Cleaned):-
    H = El,
    rmelement(T, El, Cleaned).

rmelement([H|T], El, Cleaned):-
    \+(H = El),
    rmelement(T, El, R1),
    append([H], R1, Cleaned).

% eliminate consecutive duplicates of list elements.
compress([], []).

compress([H|[]], [H]).

compress([Elem|[Elem|T]], R):-
         compress([Elem|T], R).

compress([H|[X|T]], [H|R]):-
    \+ H = X,
    compress([X|T], R).


% pack consecutive duplicates of list elements into sublists.
pack([], []).

pack([H|T], [SUBLIST|R]):-  % builder
    createSublists(H, T, Rest, SUBLIST),
    pack(Rest, R).

createSublists(H, [], [], [H]).

createSublists(H, [H|T], Rest, [H|R]):-
	createSublists(H, T, Rest, R).

createSublists(H, [H1|T], [H1|T], [H]):-
    \+ H = H1.

% run-length encoding of a list.

encode([], []).

encode([H|T], R):-
    pack([H|T], PACKEDLIST),
    lengthEncoder(PACKEDLIST, R).

lengthEncoder([], []).
lengthEncoder([[H|G]|T], [[N, H]| R]):- % H is a list
    length([H|G], N),
    lengthEncoder(T, R).

% Modified run-length encoding.

encode_modified([], []).

encode_modified([H|T], R):-
    pack([H|T], PACKEDLIST),
    lengthEncoder_modified(PACKEDLIST, R).

lengthEncoder_modified([], []).
lengthEncoder_modified([[H|G]|T], [[N, H]| R]):- % H is a list
    length([H|G], N),
    N > 1, 
    lengthEncoder_modified(T, R). 

lengthEncoder_modified([[H|G]|T], [H| R]):- % H is a list
    length([H|G], N),
    N = 1, 
    lengthEncoder_modified(T, R).   


% Decompress list
decompress([], []).
decompress([H|T], R):-
    decompress(T, R1), 
    decompressor(H, Decompressed),
    write("appending "), write(Decompressed), write(" to "), write(R1),nl,
    append(Decompressed, R1, R).

	
decompressor([0, _], []).

decompressor(H, [H]):-
    \+ is_list(H).

decompressor([N, H], [H|R]):-
   	N > 0, 
    N1 is N - 1,
    decompressor([N1, H], R).

% Count elements

encode_direct([], []).

encode_direct([H|T], [[N,H]|R]):-
    countel(H, T, N, Rest), 
    encode_direct(Rest, R).

countel([], [], 0, []).
countel(_, [], 1, []).
countel(H, [H|T], N, Rest):-
    countel(H, T, N1, Rest),
    N is N1 + 1.

countel(H, [H1|T], 1, [H1|T]):-
    H \= H1.

    
  
    

    
    

