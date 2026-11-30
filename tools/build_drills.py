#!/usr/bin/env python3
"""Build drill-lab folders from a Python spec.

Usage:
    python3 tools/build_drills.py tools/specs/food.py

The spec module must define LABS: a list of dicts with keys
folder, schema, dataset, title, blurb, sections, tasks.
Each task is a (prompt, solution) tuple.

This is a maintenance tool. It refuses to touch an existing lab folder
unless --force is given, because --force overwrites task files (and any
answers a learner has written in them).
"""
from __future__ import annotations

import argparse
import importlib.util
import stat
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent

DATASETS = {
    "food_delivery": [
        ("restaurant", "restaurant_id, name, city, rating, opened_on"),
        ("menu_item", "item_id, restaurant_id, name, price, category, is_available"),
        ("customer", "customer_id, name, email, phone, city, signup_date, loyalty_points"),
        ("orders", "order_id, customer_id, restaurant_id, order_time, status, total_amount"),
        ("order_item", "order_id, item_id, quantity, unit_price"),
        ("courier", "courier_id, name, phone, vehicle_type, hired_on"),
        ("delivery", "delivery_id, order_id, courier_id, picked_up_at, delivered_at"),
    ],
    "music": [
        ("artist", "artist_id, name, country, active_since"),
        ("album", "album_id, artist_id, title, release_date, genre"),
        ("track", "track_id, album_id, title, duration_sec, explicit"),
        ("app_user", "user_id, username, country, plan, signup_date"),
        ("play", "play_id, user_id, track_id, played_at, completed"),
    ],
    "shop": [
        ("customer", "customer_id, name, city, email, joined_on"),
        ("product", "product_id, name, category, price, stock"),
        ("orders", "order_id, customer_id, order_date, status"),
        ("order_item", "order_id, product_id, quantity, unit_price"),
        ("review", "review_id, customer_id, product_id, rating, comment, reviewed_on"),
    ],
    "bank": [
        ("branch", "branch_id, name, city"),
        ("customer", "customer_id, name, city, phone"),
        ("account", "account_id, customer_id, branch_id, account_type, balance, opened_on"),
        ("txn", "txn_id, account_id, txn_time, amount, kind"),
        ("loan", "loan_id, customer_id, branch_id, amount, status"),
    ],
    "airline": [
        ("airport", "code, name, city, country"),
        ("flight", "flight_id, flight_no, origin, destination, departs_at, arrives_at, aircraft, base_price"),
        ("passenger", "passenger_id, name, email, phone, country"),
        ("booking", "booking_id, passenger_id, flight_id, booked_at, seat, fare, status"),
        ("payment", "payment_id, booking_id, amount, method, paid_at"),
    ],
}

CHECK_SH = """#!/usr/bin/env bash
set -euo pipefail
lab="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
exec "$lab/../../tools/check.sh" "$lab" "$@"
"""

SHELL_SH = """#!/usr/bin/env bash
set -euo pipefail
lab="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
exec "$lab/../../tools/psql-lab.sh" "$lab"
"""


def load_labs(path: Path):
    spec = importlib.util.spec_from_file_location("drill_spec", path)
    if spec is None or spec.loader is None:
        raise SystemExit(f"cannot load spec: {path}")
    module = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(module)
    return module.LABS


def write_exec(path: Path, text: str) -> None:
    path.write_text(text)
    path.chmod(path.stat().st_mode | stat.S_IXUSR | stat.S_IXGRP | stat.S_IXOTH)


def build(lab: dict) -> None:
    folder = ROOT / "chapter3" / lab["folder"]
    tasks = lab["tasks"]
    n = len(tasks)

    (folder / "tasks").mkdir(parents=True, exist_ok=True)
    (folder / "expected").mkdir(exist_ok=True)

    (folder / "lab.conf").write_text(f"SCHEMA={lab['schema']}\nMODE=query\n")

    link = folder / "dataset"
    if link.is_symlink() or link.exists():
        link.unlink()
    link.symlink_to(f"../datasets/{lab['dataset']}")

    lines = [f"# {lab['title']}", "", lab["blurb"].strip(), ""]
    lines.append(f"**Dataset:** `chapter3/datasets/{lab['dataset']}/`")
    lines.append("")
    lines.append("| Table | Columns |")
    lines.append("|---|---|")
    for table, cols in DATASETS[lab["dataset"]]:
        lines.append(f"| `{table}` | {cols} |")
    lines.append("")
    lines.append(f"**Lab schema:** `{lab['schema']}` (created and loaded by `./setup/install.sh`).")
    lines.append("")
    lines.append(f"**Book sections:** {lab['sections']}.")
    lines.append("")
    lines.append("## Workflow")
    lines.append("")
    lines.append("```bash")
    lines.append(f"cd chapter3/{lab['folder']}")
    lines.append("./shell.sh")
    lines.append(f"# fill in tasks/01.sql ... tasks/{n:02d}.sql")
    lines.append("./check.sh")
    lines.append("```")
    lines.append("")
    lines.append("## Tasks")
    lines.append("")
    for i, (prompt, _) in enumerate(tasks, 1):
        first, *rest = prompt.strip().splitlines()
        lines.append(f"{i}. {first}")
        for extra in rest:
            lines.append(f"   {extra}")
    lines.append("")
    lines.append("One query per task file. Every multi-row task must end with `ORDER BY`;")
    lines.append("the checker compares rows in order.")
    lines.append("")
    (folder / "README.md").write_text("\n".join(lines))

    write_exec(folder / "check.sh", CHECK_SH)
    write_exec(folder / "shell.sh", SHELL_SH)

    lab_key = lab["folder"].split("-")[0]
    sol_dir = ROOT / "solutions" / lab_key
    sol_dir.mkdir(parents=True, exist_ok=True)

    for i, (prompt, solution) in enumerate(tasks, 1):
        comment = "\n".join("-- " + line for line in prompt.strip().splitlines())
        (folder / "tasks" / f"{i:02d}.sql").write_text(
            f"-- Task {i:02d}\n{comment}\n--\n-- Write your query below.\n\n"
        )
        (sol_dir / f"{i:02d}.sql").write_text(solution.strip() + "\n")

    print(f"built {folder.relative_to(ROOT)}  ({n} tasks)")


def main() -> int:
    parser = argparse.ArgumentParser()
    parser.add_argument("spec", type=Path)
    parser.add_argument("--force", action="store_true",
                        help="overwrite existing lab folders (this erases answers)")
    args = parser.parse_args()

    labs = load_labs(args.spec)
    for lab in labs:
        folder = ROOT / "chapter3" / lab["folder"]
        if folder.exists() and not args.force:
            print(f"skip   {folder.relative_to(ROOT)}  (exists; use --force to overwrite)")
            continue
        build(lab)
    return 0


if __name__ == "__main__":
    sys.exit(main())
