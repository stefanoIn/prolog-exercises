/*
  Implement rotate(L, N, R) that shifts a list L of N places to the left, resulting into the list R. The
  absolute value of N must be lower or equal than the length of L. N must be instantiated. You may
  assume that N is an integer number, without checking it.
  If N is positive you move the first N elements of the list after the list's end; if it is negative you
  move the last N elements of the list before the list's beginning.
  If the following five tests work, you will get at least 3 points.
  ?- rotate([a,b,c,d,e,f,g,h], 3, R).
  R = [d,e,f,g,h,a,b,c]
  ?- rotate([a,b,c,d,e,f,g,h], -2, R).
  R = [g,h,a,b,c,d,e,f]
  ?- rotate([a,b,c,d,e,f,g,h], 0, R).
  R = [a,b,c,d,e,f,g,h]
  ?- rotate([a,b,c,d,e,f,g,h], 100, R).
  false
  ?- rotate([a,b,c,d,e,f,g,h], -10, R).
  false
  If the following tests work, you will get 1 more point.
  ?- rotate([a,b,c,d,e,f,g,h], -3, [f, g, h, a, b, c, d, e]).
  true
  ?- rotate([a,b,c,d,e,f,g,h], 6, [g, h, a, b, c, d, e, f]).
*/

take_last_el([H], [], [H]).
take_last_el([H|T], [H|Rest], R) :-
    take_last_el(T, Rest, R).

take_last_N_el(L, 0, L, []).

take_last_N_el([], _, [], []).

take_last_N_el([H|T], N, Rest, R) :-
    N > 0,
    N1 is N - 1,
    take_last_el([H|T], Rest1, LastEl),
    take_last_N_el(Rest1, N1, Rest, R1),
    append(R1, LastEl, R).

take_first_N_el([], _, [], []).

take_first_N_el([H|T], 0, [H|T], []).

take_first_N_el([H|T], N, Rest, [H|R]):-
    N > 0,
    N1 is N -1,
    take_first_N_el(T, N1, Rest, R).

rotate([], _, []).

rotate(List, 0, List).

rotate(List, N, RotatedList):-
    N < 0, 
    length(List, LENGTH),
    N_pos is - N, 
    N_pos =< LENGTH,
    take_last_N_el(List, N_pos, Rest, LastEl),
    append(LastEl, Rest, RotatedList).

rotate(List, N, RotatedList):-
    N > 0, 
    length(List, LENGTH), 
    N =< LENGTH, 
    take_first_N_el(List, N, Rest, LastEl),
    append(Rest, LastEl, RotatedList).

