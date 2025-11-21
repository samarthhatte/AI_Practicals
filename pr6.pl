% Distance facts between cities (symmetric)
distance(a, b, 10).
distance(a, c, 15).
distance(a, d, 20).
distance(b, c, 35).
distance(b, d, 25).
distance(c, d, 30).

% Distance is symmetric
dist(X, Y, D) :- distance(X, Y, D).
dist(X, Y, D) :- distance(Y, X, D).

% Calculate total distance of a path
path_distance([_], 0).
path_distance([A, B | T], D) :-
    dist(A, B, D1),
    path_distance([B | T], D2),
    D is D1 + D2.

% Permute list to find possible routes
perm([], []).
perm(L, [H|T]) :-
    select(H, L, R),
    perm(R, T).

% Solve traveling salesman: find shortest path starting at Start
traveling_salesman(Start, Path, Distance) :-
    cities(Cities),
    select(Start, Cities, Rest),
    perm(Rest, Route),
    append([Start|Route], [Start], Path),
    path_distance(Path, Distance).

% List of cities
cities([a, b, c, d]).

% Find shortest route by comparing all possible routes
shortest_route(Start, ShortestPath, MinDistance) :-
    setof([D, P], traveling_salesman(Start, P, D), Routes),
    Routes = [[MinDistance, ShortestPath]|_].
