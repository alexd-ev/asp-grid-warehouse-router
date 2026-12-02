from pathlib import Path
import re
import subprocess
import sys
import clingo


class Context:
    """Provides custom Python functions callable inside ASP rules via @func_name."""
    @staticmethod
    def next_coord(coord: clingo.Symbol, delta: clingo.Symbol) -> clingo.Symbol:
        return clingo.Number(coord.number + delta.number)


def validate_map() -> int:
    """Phase 1: Run Clingo CLI in human-readable mode to validate map and get lower bound."""
    print("[1/2] Validating map via Clingo binary...")
    project_dir = Path(__file__).resolve().parent
    preprocess_file = project_dir / "preprocess.lp"

    cmd = [sys.executable, "-m", "clingo", str(preprocess_file), "0"]
    proc = subprocess.run(cmd, capture_output=True, text=True, cwd=project_dir)

    if proc.returncode not in (0, 10, 20, 30):
        details = proc.stderr.strip() or proc.stdout.strip() or "No output captured."
        raise RuntimeError(f"Clingo binary failed (exit {proc.returncode}):\n{details}")

    print(proc.stdout.strip())

    # Extract the witness line immediately following "Answer: 1"
    lines = proc.stdout.splitlines()
    witness_line = ""
    for i, line in enumerate(lines):
        if line.startswith("Answer:") and i + 1 < len(lines):
            witness_line = lines[i + 1]
            break

    # Check for error(...) atoms in the witness line
    errors = re.findall(r"error\([^)]+\)", witness_line)
    if errors:
        raise ValueError(f"Map validation failed: {errors}")

    # Extract minimum steps from min_steps(agent, dist) atoms
    distances = [int(d) for d in re.findall(r"min_steps\(\w+,(\d+)\)", witness_line)]
    lower_bound = max(distances) if distances else 1
    print(f"\nMap valid. Minimum theoretical horizon: {lower_bound} steps.\n")
    return lower_bound


def solve_incremental(min_horizon: int, max_horizon: int = 15) -> bool:
    """Phase 2: Multi-shot incremental solving using the Clingo Python API."""
    print("[2/2] Running incremental multi-shot solver via Python API...")
    project_dir = Path(__file__).resolve().parent
    nav_file = project_dir / "incremental_nav.lp"

    ctl = clingo.Control(["--opt-mode=optN", "1"])
    ctl.load(str(nav_file))

    ctx = Context()
    ctl.ground([("base", [])], context=ctx)

    step = 0
    while step <= max_horizon:
        if step > 0:
            ctl.ground([("step", [clingo.Number(step)])], context=ctx)

        ctl.ground([("check", [clingo.Number(step)])], context=ctx)

        # Skip solving until we reach the binary's theoretical lower bound
        if step >= min_horizon:
            query_atom = clingo.Function("query", [clingo.Number(step)])
            ctl.assign_external(query_atom, True)

            print(f"Testing horizon t = {step}...")
            solution: list[str] = []

            def on_model(model: clingo.Model) -> None:
                nonlocal solution
                solution = [str(s) for s in model.symbols(shown=True)]

            result = ctl.solve(on_model=on_model)

            if result.satisfiable:
                print(f"\nOptimal collision-free plan found at t = {step}!")
                for atom in sorted(solution, key=lambda x: int(x.split(",")[-1][:-1])):
                    print(f"  {atom}")
                return True

            # Release the external assumption before advancing to t + 1
            ctl.release_external(query_atom)

        step += 1

    print("No plan found within max horizon.")
    return False


def main() -> int:
    try:
        min_steps = validate_map()
        found = solve_incremental(min_horizon=min_steps)
        return 0 if found else 20
    except ValueError as err:
        print(f"Configuration error: {err}", file=sys.stderr)
        return 2
    except (RuntimeError, FileNotFoundError) as err:
        print(f"Execution error: {err}", file=sys.stderr)
        return 1


if __name__ == "__main__":
    sys.exit(main())
