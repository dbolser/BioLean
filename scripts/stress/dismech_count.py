"""Count what is in the pinned DisMech Parkinson's file (program 12, section 2.1).

Run: uv run --with pyyaml python scripts/stress/dismech_count.py
"""
import collections
import sys
from pathlib import Path

import yaml

DEFAULT = Path(__file__).parents[2] / "data/stress/12/dismech/Parkinsons_Disease.yaml"


def reachable(graph, start):
    seen, stack = set(), list(graph[start])
    while stack:
        node = stack.pop()
        if node not in seen:
            seen.add(node)
            stack += graph[node]
    return seen


def main(path):
    doc = yaml.safe_load(Path(path).read_text())
    steps = doc["pathophysiology"]
    step_names = {s["name"] for s in steps}
    symptom_names = {p["name"] for p in doc["phenotypes"]}
    links = [(s["name"], link) for s in steps for link in s.get("downstream") or []]

    to = collections.Counter(
        "step" if l["target"] in step_names else "symptom" if l["target"] in symptom_names else "other"
        for _, l in links
    )
    link_marks = collections.Counter(e["supports"] for _, l in links for e in l.get("evidence") or [])
    link_papers = {e["reference"] for _, l in links for e in l.get("evidence") or []}

    all_marks, all_papers = collections.Counter(), set()

    def walk(node):
        if isinstance(node, dict):
            if "reference" in node and "supports" in node:
                all_marks[node["supports"]] += 1
                all_papers.add(node["reference"])
            for value in node.values():
                walk(value)
        elif isinstance(node, list):
            for value in node:
                walk(value)

    walk(doc)
    graph = {s["name"]: [l["target"] for l in s.get("downstream") or [] if l["target"] in step_names] for s in steps}

    print(f"steps\t{len(steps)}")
    print(f"links\t{len(links)}\tto a step {to['step']}, to a symptom {to['symptom']}, other {to['other']}")
    print(f"links with no evidence\t{sum(1 for _, l in links if not l.get('evidence'))}")
    print(f"evidence items on links\t{sum(link_marks.values())}\t{dict(link_marks)}\tpapers {len(link_papers)}")
    print(f"evidence items on steps\t{sum(len(s.get('evidence') or []) for s in steps)}")
    print(f"evidence items in the whole file\t{sum(all_marks.values())}\t{dict(all_marks)}\tpapers {len(all_papers)}")
    on_loop = {n for n in graph if n in reachable(graph, n)}
    loop_links = sum(1 for src, l in links if src in on_loop and l["target"] in on_loop)
    print(f"steps on a loop\t{len(on_loop)}\tseparate loops {len({frozenset(reachable(graph, n) & on_loop) for n in on_loop})}\tlinks inside {loop_links}")
    print(f"steps with a level tag\t{sum(1 for s in steps if s.get('biological_scale'))}")
    print(f"steps with no link in or out\t{sum(1 for n in graph if not graph[n] and not any(l['target'] == n for _, l in links) and not any(src == n for src, _ in links))}")
    full = {s["name"]: [l["target"] for l in s.get("downstream") or []] for s in steps} | {p: [] for p in symptom_names}
    for goal in ("Resting Tremor", "Bradykinesia"):
        lead = {n for n in full if goal in reachable(full, n)} | {goal}
        print(f"links on a route to {goal}\t{sum(1 for src, l in links if src in lead and l['target'] in lead)}")
    print(f"links with no account tag\t{sum(1 for _, l in links if not l.get('hypothesis_groups'))}")
    print(f"distinct quotes on links\t{len({(e['reference'], e.get('snippet')) for _, l in links for e in l.get('evidence') or []})}")
    def count_items(node):
        if isinstance(node, dict):
            return ("reference" in node and "supports" in node) + sum(count_items(v) for v in node.values())
        if isinstance(node, list):
            return sum(count_items(v) for v in node)
        return 0

    sections = collections.Counter({key: count_items(value) for key, value in doc.items()})
    sections = collections.Counter({k: v for k, v in sections.items() if v})
    print("evidence items by section\t" + ", ".join(f"{k} {v}" for k, v in sections.most_common()))
    for h in doc["mechanistic_hypotheses"]:
        marks = collections.Counter(e["supports"] for e in h.get("evidence") or [])
        tagged = sum(1 for _, l in links if h["hypothesis_group_id"] in (l.get("hypothesis_groups") or []))
        print(f"account\t{h['status']}\t{h['hypothesis_group_id']}\t{dict(marks)}\tlinks tagged {tagged}")
    for source, l in links:
        if l["target"] in symptom_names:
            print(f"to symptom\t{source}\t{l['target']}\t{len(l.get('evidence') or [])}\t{l.get('causal_link_type')}")


if __name__ == "__main__":
    main(sys.argv[1] if len(sys.argv) > 1 else DEFAULT)
