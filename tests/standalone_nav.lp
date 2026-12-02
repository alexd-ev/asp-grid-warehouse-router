% Pure ASP single-shot solver for direct CLI binary execution

delta(0,0). delta(0,1). delta(0,-1). delta(1,0). delta(-1,0).
time(1..max_t).

% Initial positions
at(A, X, Y, 0) :- agent(A, X, Y, _, _).

% Choose one move per agent per step
{ move(A, DX, DY, T) : delta(DX, DY) } = 1:- agent(A, _, _, _, _), time(T).

% Pure ASP coordinate transition
at(A, X + DX, Y + DY, T) :- at(A, X, Y, T-1), move(A, DX, DY, T).

% Stay on grid and avoid walls
:- at(A, X, Y, T), not grid(X, Y).
:- at(A, X, Y, T), wall(X, Y).

% Vertex collision constraint
:- at(A1, X, Y, T), at(A2, X, Y, T), A1 != A2.

% Swap collision constraint
:- at(A1, X1, Y1, T-1), at(A1, X2, Y2, T),
    at(A2, X2, Y2, T-1), at(A2, X1, Y1, T), A1 != A2.

% Goal condition at max_t
:- agent(A, _, _, GX, GY), not at(A, GX, GY, max_t).

#show at/4.
