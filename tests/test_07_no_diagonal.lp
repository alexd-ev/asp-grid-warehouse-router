#const max_t = 1.
#include "standalone_nav.lp".

grid(1..3, 1..3).

% Diagonal step (1,1) -> (2,2) must be impossible in 1 step
agent(r1, 1, 1, 2, 2).

% EXPECTED OUTPUT (python -m clingo tests/test_07_no_diagonal.lp):
% UNSATISFIABLE (at max_t=1; becomes SATISFIABLE if run with -c max_t=2)
