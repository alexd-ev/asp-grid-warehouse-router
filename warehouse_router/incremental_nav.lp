#include "map_data.lp".

#program base.
% Allowed movement deltas (stay, up, down, left, right)
delta(0,0). delta(0,1). delta(0,-1). delta(1,0). delta(-1,0).

% Initial positions at t = 0
at(A, X, Y, 0) :- agent(A, X, Y, _, _).

#program step(t).
% Each agent chooses one valid move from its position at t-1
{ move(A, DX, DY, t) : delta(DX, DY) } = 1 :- agent(A, _, _, _, _).

% Calculate new coordinates using a Python helper function (@next_coord)
at(A, @next_coord(X, DX), @next_coord(Y, DY), t) :- 
    at(A, X, Y, t-1), move(A, DX, DY, t).

% Constraint 1: Stay inside grid and avoid walls
:- at(A, X, Y, t), not grid(X, Y).
:- at(A, X, Y, t), wall(X, Y).

% Constraint 2: Vertex collision (two agents in the same cell at time t)
:- at(A1, X, Y, t), at(A2, X, Y, t), A1 != A2.

% Constraint 3: Swap collision (two agents swapping cells between t-1 and t)
:- at(A1, X1, Y1, t-1), at(A1, X2, Y2, t),
    at(A2, X2, Y2, t-1), at(A2, X1, Y1, t), A1 != A2.

#program check(t).
#external query(t).
% Must be at goal when query(t) is assumed true
:- query(t), agent(A, _, _, GX, GY), not at(A, GX, GY, t).

#show at/4.
