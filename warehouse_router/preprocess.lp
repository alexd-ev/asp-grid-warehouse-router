#include "map_data.lp".

% Flag invalid agent placements
error(invalid_start(A)) :- agent(A, X, Y, _, _), wall(X, Y).
error(invalid_goal(A))  :- agent(A, _, _, X, Y), wall(X, Y).
error(out_of_bounds(A)) :- agent(A, X, Y, _, _), not grid(X, Y).

% Compute minimum theoretical steps (Manhattan distance)
min_steps(A, |X1 - X2| + |Y1 - Y2|) :- agent(A, X1, Y1, X2, Y2).

#show error/1.
#show min_steps/2.
