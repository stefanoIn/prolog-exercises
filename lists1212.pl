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

% duplicate elements of a list

dupl([], []).
dupl([H|T], [H, H|R]):-
    dupl(T, R).

% duplicate elements of a list given a number of times

dupli([], N, []):-
    N > 0.
dupli([H|T], N, R):-
   dupli(T, N, R1),
   duplicate_element(H, N, DuplicatedEl),
   append(DuplicatedEl, R1, R).

duplicate_element(_, 0, []).

duplicate_element(H, N, [H|R]):-
    N >= 1,
    N1 is N - 1,
    duplicate_element(H, N1, R).
   

% drop every n-th element from the list
drop([], _, []).

drop(List, N, R):-
    drop_elements(List, N, 1, R).

drop_elements([], _, _, []).

drop_elements([H|T], N, I, [H|R]):-
    \+ I = N,
    I1 is I +1,
    drop_elements(T, N, I1, R).

drop_elements([_|T], N, I, R):-
    N = I,
    I1 = 1,
    drop_elements(T, N, I1, R).

% Split a list into two parts; the length of the first part is given.

split([], _, [], []).
split(List, N, L1, Rest):-
    splitter(List, N, L1, Rest).

splitter([], N, [], []):-
    N = 0.

/*
splitter([], N, [], []).
*/

splitter([H|T], N, [], [H|T]):-
    N = 0.

splitter([H|T], N, [H|L1], Rest):-
    N > 0,
    N1 is N - 1,
    splitter(T, N1, L1, Rest).

% Extract a slice from a list.

slice([], _, _, []).

slice(List, START, END, Slice):-
    slicer(List, START, END, 1, Slice).

slicer([], _, _, _, []).

slicer([H|T], START, END, Acc, [H|Slice]):-
    Acc >= START,
    Acc =< END,
    Acc1 is Acc + 1,
    slicer(T, START, END, Acc1, Slice).

slicer([_|T], START, END, Acc, Slice):-
    Acc < START,
    Acc1 is Acc + 1,
    slicer(T, START, END, Acc1, Slice).

slicer(_, _, END, Acc, []):-
    Acc > END.
    

%  Rotate a list N places to the left.

rotate([], _, []).

rotate(List, N, Rotated):-
    rotator(List, N, Rotated).

rotator(List, 0, List).

rotator(List, N, Rotated):-
    N > 0,
    length(List, LENGTH),
    slice(List, 1, N, FirstSlice),
    N1 is N + 1,
    slice(List, N1, LENGTH, SecondSlice),
    append(SecondSlice, FirstSlice, Rotated).
            
rotator(List, N, Rotated):-
    N < 0,
    length(List, LENGTH),
    N1 is LENGTH + N + 1,
    slice(List, N1, LENGTH, FirstSlice),
    N2 is N1 - 1,
    slice(List, 1, N2, SecondSlice),
    append(FirstSlice, SecondSlice, Rotated).
           

% Remove the K'th element from a list.
remove_at([], 0, _, []).

remove_at([H|T], N, H, T):-
    N = 1.

remove_at([H|T], N, Elem, [H|R]):-
    N > 0,
    N1 is N - 1, 
    remove_at(T, N1, Elem, R).
    
    

