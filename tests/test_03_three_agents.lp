#const max_t = 4.
#include "standalone_nav.lp".

grid(1..4, 1..4).
wall(1,1). wall(4,4).

agent(r1, 1, 2, 4, 2).
agent(r2, 2, 1, 2, 4).
agent(r3, 4, 3, 1, 3).

% EXPECTED OUTPUT (python -m clingo tests/test_03_three_agents.lp):
% Answer: 1
% at(r1,1,2,0) at(r2,2,1,0) at(r3,4,3,0)
% at(r1,2,2,1) at(r2,2,1,1) at(r3,3,3,1)
% at(r1,3,2,2) at(r2,2,2,2) at(r3,2,3,2)
% at(r1,4,2,3) at(r2,2,3,3) at(r3,1,3,3)
% at(r1,4,2,4) at(r2,2,4,4) at(r3,1,3,4)
% SATISFIABLE
