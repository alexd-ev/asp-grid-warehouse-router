# Grid Warehouse Router
## Overview
My grid warehouse router multi-agent pathfinding problem written in Answer Set Programming and solved using the Clingo solver. It swaps the agents' exact starting positions on opposite sides of the 5x5 warehouse grid. The solver incrementally increases the number of steps for both agents starting at a minimum without colliding with each other to swap their positions.

## Technical Specification
To build the Python project, [Python](https://www.python.org/about/) is required. Then create a virtual environment and activate via IDE or create a virtual environment by running this command a terminal:
#### macOS/Linux/WSL
```bash
python3 -m venv .venv
```
Activate it:
```bash
source .venv/bin/activate
```
#### Windows
```bash
python -m venv .venv
```
Activate it:
```bash
.venv/Scripts/Activate
```
#### Both
Now install the clingo package and generate executable:
```bash
pip install .
```
Run executable directly:
```bash
warehouse-router
```
Or call the python interpreter directly:
```bash
python -m warehouse_router
```
Testing example (`0` means output all possible answer set models):
```bash
python -m clingo tests/test_01_simple_swap.lp 0 
```

## Libraries
* `clingo` (ASP grounder + solver)

## Project Structure
```
asp-grid-warehouse-router/
├── .venv/                                  - Local Python virtual environment
├── build/                                  - Generated build directory
├── grid_warehouse_router.egg-info          - Project metadata
├── tests/
│   ├── standalone_nav.lp                   - Pure clingo rules (single-shot)
│   └── *.lp                                - Test instances
├── warehouse_router/
│   ├── __pycache__/                        - Python cache
│   ├── __init__.py                         - Python package declaration
│   ├── __main__.py                         - Python package entrypoint
│   ├── incremental_nav.lp                  - Multi-shot with Python API solver
│   ├── map_data.lp                         - Example grid, wall and agent facts
│   └── preprocess.lp                       - Grid map validation
├── .gitignore                              - Ignore virtual environment and build files
├── LICENSE                                 - GPL-3.0 licence
├── README.md                               - Documentation
└── pyproject.toml                          - Python project metadata and build configuration
```

# Author
`alexd-ev` (Alex Davidson)

Copyright Alex Davidson (c) 2026
