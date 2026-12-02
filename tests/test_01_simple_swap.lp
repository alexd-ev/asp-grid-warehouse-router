% tests/test_01_simple_swap.lp
#const max_t = 6.
#include "standalone_nav.lp".

grid(1..5, 1..3).
wall(2,1). wall(4,1).
wall(2,3). wall(4,3).

agent(r1, 1, 2, 5, 2).
agent(r2, 5, 2, 1, 2).

% EXPECTED OUTPUT (python -m clingo tests/test_01_simple_swap.lp):
% Answer: 1
% at(r1,1,2,0) at(r2,5,2,0)
% at(r1,2,2,1) at(r2,4,2,1)
% at(r1,3,1,2) at(r2,3,2,2)
% at(r1,3,2,3) at(r2,2,2,3)
% at(r1,4,2,4) at(r2,1,2,4)
% at(r1,5,2,5) at(r2,1,2,5)
% at(r1,5,2,6) at(r2,1,2,6)
% SATISFIABLE
