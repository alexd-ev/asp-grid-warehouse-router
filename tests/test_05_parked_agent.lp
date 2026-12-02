#const max_t = 6.
#include "standalone_nav.lp".

grid(1..5, 1..3).
wall(2,1). wall(4,1).

% r1 must go from (1,2) to (5,2), while r2 stays parked at (3,2)
agent(r1, 1, 2, 5, 2).
agent(r2, 3, 2, 3, 2).

% EXPECTED OUTPUT (python -m clingo tests/test_05_parked_agent.lp):
% SATISFIABLE (r1 detours via row 3: (2,2)->(2,3)->(3,3)->(4,3)->(4,2)->(5,2))
