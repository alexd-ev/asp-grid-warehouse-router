#include "map_data.lp".

error(invalid_start(A)) :- agent(A, X, Y, _, _), wall(X, Y).
error(invalid_goal(A))  :- agent(A, _, _, X, Y), wall(X, Y).
error(out_of_bounds(A)) :- agent(A, X, Y, _, _), not grid(X, Y).

min_steps(A, |X1 - X2| + |Y1 - Y2|) :- agent(A, X1, Y1, X2, Y2).
lower_bound(M) :- M = #max { D : min_steps(_, D) }.

#show error/1.
#show lower_bound/1.
