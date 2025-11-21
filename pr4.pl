% --- Graph (arc) Facts ---
arc(arad, zerind, 75).
arc(arad, sibiu, 140).
arc(arad, timisoara, 118).
arc(bucharest, fagaras, 211).
arc(bucharest, pitesti, 101).
arc(bucharest, giurgiu, 90).
arc(bucharest, urziceni, 85).
arc(craiova, dobreta, 120).
arc(craiova, rimnicu, 146).
arc(craiova, pitesti, 138).
arc(dobreta, mehadia, 75).
arc(dobreta, craiova, 120).
arc(eforie, hirsova, 86).
arc(fagaras, sibiu, 99).
arc(fagaras, bucharest, 211).
arc(giurgiu, bucharest, 90).
arc(hirsova, urziceni, 98).
arc(hirsova, eforie, 86).
arc(iasi, neamt, 87).
arc(iasi, vaslui, 92).
arc(lugoj, timisoara, 111).
arc(lugoj, mehadia, 70).
arc(mehadia, lugoj, 70).
arc(mehadia, dobreta, 75).
arc(neamt, iasi, 87).
arc(oradea, zerind, 71).
arc(oradea, sibiu, 151).
arc(pitesti, rimnicu, 97).
arc(pitesti, craiova, 138).
arc(pitesti, bucharest, 101).
arc(rimnicu, sibiu, 80).
arc(rimnicu, pitesti, 97).
arc(rimnicu, craiova, 146).
arc(sibiu, arad, 140).
arc(sibiu, oradea, 151).
arc(sibiu, fagaras, 99).
arc(sibiu, rimnicu, 80).
arc(timisoara, arad, 118).
arc(timisoara, lugoj, 111).
arc(urziceni, bucharest, 85).
arc(urziceni, hirsova, 98).
arc(urziceni, vaslui, 142).
arc(vaslui, iasi, 92).
arc(vaslui, urziceni, 142).
arc(zerind, arad, 75).
arc(zerind, oradea, 71).

% --- Straight-Line Distances to Bucharest (heuristic h/2) ---
h(arad, 366).
h(bucharest, 0).
h(craiova, 160).
h(dobreta, 242).
h(eforie, 161).
h(fagaras, 178).
h(giurgiu, 77).
h(hirsova, 151).
h(iasi, 266).
h(lugoj, 244).
h(mehadia, 241).
h(neamt, 234).
h(oradea, 380).
h(pitesti, 98).
h(rimnicu, 193).
h(sibiu, 253).
h(timisoara, 329).
h(urziceni, 80).
h(vaslui, 199).
h(zerind, 374).

% --- Best First Search ---
% State: [CurrentNode|PathSoFar], Queue: [[State1],[State2],...]
best_first([[Goal|Path]|_], Goal, [Goal|Path], _Explored) :- !.
best_first([Path|Queue], Goal, Solution, Explored) :-
    extend(Path, NewPaths),
    append(Queue, NewPaths, Queue1),
    sort_queue(Queue1, SortedQueue),
    best_first(SortedQueue, Goal, Solution, _).

% Extending the path from the current node
extend([Node|Path], NewPaths) :-
    findall([NewNode, Node|Path],
        (
            arc(Node, NewNode, _),
            \+ member(NewNode, [Node|Path])    % avoids cycles
        ),
        NewPaths).

% Sorting the queue by heuristic value (greedy best-first)
sort_queue(Paths, Sorted) :-
    map_list_to_pairs(path_heuristic, Paths, Keyed),
    keysort(Keyed, SortedKeyed),
    pairs_values(SortedKeyed, Sorted).

% Compute heuristic value for a path (use only the head's value)
path_heuristic([Node|_], H) :-
    h(Node, H).

% --- To run the search example ---
% ?- best_first([[arad]], bucharest, Solution, _).
