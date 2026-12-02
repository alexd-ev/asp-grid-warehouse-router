grid(1..5, 1..5).

% Obstacles (shelves)
wall(2,2). wall(2,4).
wall(4,2). wall(4,4).

% Agents: agent(ID, StartX, StartY, GoalX, GoalY)
agent(r1, 1, 3, 5, 3).
agent(r2, 5, 3, 1, 3).
