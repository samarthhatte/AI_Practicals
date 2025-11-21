% --- Example distances between cities ---
distance(a, b, 10).
distance(a, c, 15).
distance(a, d, 20).
distance(b, c, 35).
distance(b, d, 25).
distance(c, d, 30).
% --- Distance is symmetric ---
dist(X, Y, D) :- distance(X, Y, D).
dist(X, Y, D) :- distance(Y, X, D).
% --- Calculate total distance of a given path ---
path_distance([_], 0).
path_distance([X, Y | Rest], Total) :-
 dist(X, Y, D1),
 path_distance([Y | Rest], D2),
 Total is D1 + D2.
% --- Generate all city permutations starting and ending at Start ---
permute_cities(Start, [Start | FullPath]) :-
 findall(C, (distance(Start, C, _) ; distance(C, Start, _)), CityDup),
 sort(CityDup, Cities), % Remove duplicates
 delete(Cities, Start, OtherCities),
 permutation(OtherCities, Perm),
 append(Perm, [Start], FullPath).
% --- TSP: find the shortest tour starting from a given city ---
tsp(Start, ShortestPath, MinDist) :-
 findall(Path, permute_cities(Start, Path), Paths),
 findall(Dist-Path,
 (member(Path, Paths), path_distance(Path, Dist)),
 Distances),
 sort(Distances, [MinDist-ShortestPath | _]).
