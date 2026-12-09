%%%%%%%%% ES1 %%%%%%%%%%%%%%%
% Implement a predicate remAdjDup(+List, ?CleanedList, ?LongestDupSequence) that 
% removes all adjacent duplicates from List, that must be a ground term, and unifies 
% the result with CleanedList, that may be either a variable or a ground term. 
% The LongestDupSequence argument may be either ground or variable, 
% and must be unified with the maximum number of adjacent duplicates found in List.  

% ?- remAdjDup([a, a, a, b, b, a, a, a, a, a, a, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, c, c, c, b, a], List, 11).
% List = [a, b, a, 1, c, b, a]

% ?- remAdjDup([a, a, a, b, b, a, a, a, a, a, a, c, c, c, b, a], CleanedList, LongestDupSequence).
% CleanedList = [a, b, a, c, b, a],
% LongestDupSequence = 6

% ?- remAdjDup([a, b, c, d, e, f, g], List, 11). 
% false

% ?- remAdjDup([a, b, c, d, e, f, g], List, X). 
% List = [a, b, c, d, e, f, g],
% X = 1

% ?- remAdjDup([], List, X).
% List = [],
% X = 0

duplicateRemover(H, [], H, [], 1).

duplicateRemover(H, [H|T], El, Rest, Count):-
    duplicateRemover(H, T, El, Rest, Count1),
    Count is Count1 + 1.

duplicateRemover(H, [H1|T], H, [H1|T], 1):-
    \+ H = H1.
    	
maximum(X, Y, X) :-
    X >= Y, !.

maximum(X, Y, Y):-
    Y > X.

remAdjDup([], [], 0).

% HEAD REC
remAdjDup(List, CleanedList, LongestDupSequence):-
 	removerWrapper(List, CleanedList, LongestDupSequence).
    
removerWrapper([], [], 0).

removerWrapper([H|T], [El|R], MAX):-
    duplicateRemover(H, T, El, Rest, Count1),
    removerWrapper(Rest, R, PREVMAX),
    maximum(Count1, PREVMAX, MAX).

% TAIL REC
remAdjDup_tailrec(List, CleanedList, LongestDupSequence):-
 	removerWrapper__tailrec(List, CleanedList, 0, LongestDupSequence).

removerWrapper__tailrec([], [], MAX, MAX).

removerWrapper__tailrec([H|T], [El|R], Count0, LongestDupSequence):-
    duplicateRemover(H, T, El, Rest, Count1),
     maximum(Count0, Count1, MAX),
    removerWrapper(Rest, R, MAX, LongestDupSequence).
  

%%%%%%%%% ES2 %%%%%%%%%%%%%%%
% Given the following program 

:- dynamic final/1.

road_distance(arad, zerind, 75).
road_distance(arad, timisoara, 118).
road_distance(sibiu, arad, 140).
road_distance(zerind, oradea, 71).
road_distance(oradea, sibiu, 151).
road_distance(timisoara, lugoj, 111).
road_distance(lugoj, mehadia, 70).
road_distance(mehadia, dobreta, 75).
road_distance(dobreta, craiova, 120).
road_distance(craiova, rimnicuvilcea, 146).
road_distance(craiova, pitesti, 138).
road_distance(rimnicuvilcea, pitesti, 97).
road_distance(rimnicuvilcea, sibiu, 80).
road_distance(sibiu, fagaras, 99).
road_distance(fagaras, bucharest, 211).
road_distance(pitesti, bucharest, 101).
road_distance(bucharest, giurgiu, 90).
road_distance(bucharest, urziceni, 85).
road_distance(urziceni, hirsova, 98).
road_distance(hirsova, eforie, 86).
road_distance(urziceni, vaslui, 142).
road_distance(vaslui, iasi, 92).
road_distance(iasi, neamt, 87).

road_distance(zerind, arad, 75).
road_distance(timisoara, arad, 118).
road_distance(arad, sibiu, 140).
road_distance(oradea, zerind, 71).
road_distance(sibiu, oradea, 151).
road_distance(lugoj, timisoara, 111).
road_distance(mehadia, lugoj, 70).
road_distance(dobreta, mehadia, 75).
road_distance(craiova, dobreta, 120).
road_distance(rimnicuvilcea, craiova, 146).
road_distance(pitesti, craiova, 138).
road_distance(pitesti, rimnicuvilcea, 97).
road_distance(sibiu, rimnicuvilcea, 80).
road_distance(fagaras, sibiu, 99).
road_distance(bucharest, fagaras, 211).
road_distance(bucharest, pitesti, 101).
road_distance(giurgiu, bucharest, 90).
road_distance(urziceni, bucharest, 85).
road_distance(hirsova, urziceni, 98).
road_distance(eforie, hirsova, 86).
road_distance(vaslui, urziceni, 142).
road_distance(iasi, vaslui, 92).
road_distance(neamt, iasi, 87).

dfscc_solve(Node, Solution) :-
  dfscc([], Node, Solution).

dfscc(Path, Node, FinalSolution) :- 
  final(Node),
  append(Path, [Node], FinalSolution).    

dfscc(Path, Node, Solution) :-
  move(Node, Node1),
  not(member(Node1, Path)), 
  append(Path, [Node], PathNew),    
  dfscc(PathNew, Node1, Solution).

% add further facts and clauses to the program, if needed, and implement 
% the all_paths(+X, +Y, -Paths) predicate that computes all the paths 
% - without cycles - from city X to city Y, and unifies them with the Paths
% variable (X and Y must be ground, Paths must be variable)

% Testing this program is trivial, since you can 
% use dfscc_solve; try with

% ?- all_paths(bucharest, bucharest, Paths).
% Paths = [[bucharest]]


% ?- all_paths(bucharest, sibiu, Paths).
% Paths = [
%        [bucharest, fagaras, sibiu], 
%        [bucharest, pitesti, craiova, rimnicuvilcea, sibiu], 
%        [bucharest, pitesti, craiova, dobreta, mehadia, lugoj, timisoara, arad, zerind, oradea, sibiu], 
%        [bucharest, pitesti, craiova, dobreta, mehadia, lugoj, timisoara, arad, sibiu], 
%        [bucharest, pitesti, rimnicuvilcea, sibiu], 
%        [bucharest, pitesti, rimnicuvilcea, craiova, dobreta, mehadia, lugoj, timisoara, arad, zerind, oradea, sibiu], 
%        [bucharest, pitesti, rimnicuvilcea, craiova, dobreta, mehadia, lugoj, timisoara, arad, sibiu]
%        ]


% ?- all_paths(aaa, bbb, Paths).
% Paths = []

move(A, B):-
    road_distance(A, B, _).

all_paths(StartingCity, GoalCity, Paths):-
    assert(final(GoalCity)),
    findall(X, (dfscc_solve(StartingCity, X)), Paths),
    retract(final(GoalCity)).

