#const max_t = 6.
#include "standalone_nav.lp".

grid(1..4, 1..4).

% Four agents swapping diagonally opposite corners (Manhattan distance = 6)
agent(r1, 1, 1, 4, 4).
agent(r2, 4, 4, 1, 1).
agent(r3, 1, 4, 4, 1).
agent(r4, 4, 1, 1, 4).

% EXPECTED OUTPUT (python -m clingo tests/test_06_four_corners.lp):
% SATISFIABLE (all 4 agents rotate clockwise/counter-clockwise around the center)
