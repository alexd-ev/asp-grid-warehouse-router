#const max_t = 10.
#include "standalone_nav.lp".

grid(1..4, 1..4).

% Shelves completely wall off cell (4,4)
wall(3,4). wall(4,3). wall(3,3).

agent(r1, 1, 1, 4, 4).

% EXPECTED OUTPUT (python -m clingo tests/test_04_dead_end_trap.lp):
% UNSATISFIABLE
