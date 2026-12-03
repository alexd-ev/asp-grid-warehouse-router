from importlib.resources import files
import subprocess
import sys
import clingo


def validate_map(pkg_dir) -> int:
    """Phase 1: Validate map via Clingo CLI and return lower bound horizon."""
    proc = subprocess.run(
        [sys.executable, "-m", "clingo", str(pkg_dir / "preprocess.lp"), "0"],
        capture_output=True,
        text=True,
        cwd=pkg_dir,
    )
    if proc.returncode not in (0, 10, 20, 30):
        raise RuntimeError(proc.stderr or proc.stdout)

    print(proc.stdout.strip())

    lines = proc.stdout.splitlines()
    idx = next((i + 1 for i, l in enumerate(lines) if l.startswith("Answer:")), -1)
    atoms = lines[idx].split() if 0 <= idx < len(lines) else []

    errors = [a for a in atoms if a.startswith("error(")]
    if errors:
        raise ValueError(f"Map validation failed: {errors}")

    bound = next((int(a[12:-1]) for a in atoms if a.startswith("lower_bound(")), 1)
    print(f"[1/2] Map valid. Minimum horizon: {bound} steps.")
    return bound


def solve_incremental(pkg_dir, min_t: int, max_t: int = 15) -> bool:
    """Phase 2: Multi-shot incremental solving via Clingo Python API."""
    ctl = clingo.Control(["1"])
    ctl.load(str(pkg_dir / "incremental_nav.lp"))
    ctl.ground([("base", [])])

    for step in range(max_t + 1):
        if step > 0:
            ctl.ground([("step", [clingo.Number(step)])])
        ctl.ground([("check", [clingo.Number(step)])])

        if step >= min_t:
            query = clingo.Function("query", [clingo.Number(step)])
            ctl.assign_external(query, True)
            solution: list[str] = []

            if ctl.solve(on_model=lambda m: solution.extend(map(str, m.symbols(shown=True)))).satisfiable:
                print(f"[2/2] Plan found at t = {step}:")
                for atom in sorted(solution, key=lambda s: int(s.rsplit(",", 1)[1][:-1])):
                    print(f"  {atom}")
                return True

            ctl.release_external(query)
    return False


def main() -> int:
    try:
        pkg_dir = files("warehouse_router")
        return 0 if solve_incremental(pkg_dir, validate_map(pkg_dir)) else 20
    except (ValueError, RuntimeError, FileNotFoundError) as err:
        print(f"Error: {err}", file=sys.stderr)
        return 1


if __name__ == "__main__":
    sys.exit(main())
