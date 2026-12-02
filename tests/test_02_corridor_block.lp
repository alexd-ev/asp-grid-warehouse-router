% tests/test_02_corridor_block.lp
#const max_t = 10.
#include "standalone_nav.lp".

% 4x1 narrow corridor
grid(1..4, 1..1).

agent(r1, 1, 1, 4, 1).
agent(r2, 4, 1, 1, 1).

% EXPECTED OUTPUT (python -m clingo tests/test_02_corridor_block.lp):
% UNSATISFIABLE
