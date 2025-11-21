% --- 8 Puzzle Test & Initialization ---
test(Plan) :-
    writeln('Initial state:'),
    Init = [at(tile4,1), at(tile3,2), at(tile8,3), at(empty,4), at(tile2,5), at(tile6,6), at(tile5,7), at(tile1,8), at(tile7,9)],
    write_sol(Init), nl,
    Goal = [at(tile1,1), at(tile2,2), at(tile3,3), at(tile4,4), at(empty,5), at(tile5,6), at(tile6,7), at(tile7,8), at(tile8,9)],
    writeln('Goal state:'), write_sol(Goal), nl,
    solve(Init, Goal, Plan), writeln('Solution Plan:'), write_sol(Plan).

% --- Main Solve Predicate ---
solve(State, Goal, Plan) :- solve(State, Goal, [], Plan).

% --- 8-Puzzle Move Validity ---
is_movable(X1, Y1) :- D is X1-Y1, member(D, [1, -1, 3, -3]).

% --- Recursion: Find Solution Plan ---
solve(State, Goal, Plan, Plan) :-
    is_subset(Goal, State),
    !.

solve(State, Goal, Sofar, Plan) :-
    act(Action, Preconditions, Delete, Add),
    is_subset(Preconditions, State),
    \+ member(Action, Sofar),       % Avoid repeating same actions
    delete_list(Delete, State, Remainder),
    append(Add, Remainder, NewState),
    solve(NewState, Goal, [Action|Sofar], Plan).

% --- Operators (8-Puzzle Moves) ---
act(move(X,Y,Z), [at(X,Y), at(empty,Z), is_movable(Y,Z)], [at(X,Y), at(empty,Z)], [at(X,Z), at(empty,Y)]).

% --- Utility Predicates ---
is_subset([], _).
is_subset([H|T], Set) :- member(H, Set), is_subset(T, Set).

delete_list([], Curstate, Curstate).
delete_list([H|T], Curstate, Newstate) :- remove(H, Curstate, Remainder), delete_list(T, Remainder, Newstate).

remove(X, [X|T], T).
remove(X, [H|T], [H|R]) :- remove(X, T, R).

write_sol([]).
write_sol([H|T]) :- write_sol(T), writeln(H).

member(X, [X|_]).
member(X, [_|T]) :- member(X, T).

append([], L, L).
append([H|T], L, [H|L2]) :- append(T, L, L2).
