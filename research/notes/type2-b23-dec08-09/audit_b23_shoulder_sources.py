"""Check the source inputs of the B23 single-box argument (read-only).

Usage: python audit_b23_shoulder_sources.py GRH_SRC B22_DIRECTORY
Both paths are local. The two reference trees are read using GitHub CLI.
This is a source audit, not a Lean kernel invocation.
"""

import argparse
import hashlib
import json
import re
import subprocess
from pathlib import Path


REPO = "CGandGameEngineLearner/goldbach-proofs"
GRH_TREE = "8e5673083e5d0871e08976a3c06ea925e80ada3b"
B22_TREE = "e7754598611aa916cabfd4092335615c7c0eef26"
B22_MAIN = "d7a0411b357419c12f8618d4bc7470a8d1115633"


def source_tree(sha):
    endpoint = f"repos/{REPO}/git/trees/{sha}?recursive=1"
    tree = json.loads(subprocess.check_output(["gh", "api", endpoint]))
    if tree["sha"] != sha or tree["truncated"]:
        raise ValueError(f"Incomplete reference tree {sha}")
    return {e["path"]: e["sha"] for e in tree["tree"] if e["path"].endswith(".lean")}


def checked_text(file, sha):
    raw = file.read_bytes()
    for data in (raw, raw.replace(b"\r\n", b"\n")):
        header = f"blob {len(data)}\0".encode()
        if hashlib.sha1(header + data).hexdigest() == sha:
            return data.decode("utf-8-sig")
    raise ValueError(f"Git blob mismatch in {file}")


def code_only(text):
    # For the lexical checks, mask strings, line comments and nested block comments.
    token = re.compile(r'"(?:\\.|[^"\\])*"|--[^\n]*|/-|-/')
    out = list(text)
    i = 0
    depth = 0
    while i < len(out):
        if depth:
            if text.startswith("/-", i):
                out[i:i+2] = "  "
                depth += 1
                i += 2
            elif text.startswith("-/", i):
                out[i:i+2] = "  "
                depth -= 1
                i += 2
            else:
                if text[i] != "\n":
                    out[i] = " "
                i += 1
        else:
            match = token.search(text, i)
            if not match:
                break
            i = match.end()
            out[match.start():i] = re.sub(r"[^\n]", " ", match.group())
            if match.group() == "/-":
                depth = 1
    if depth:
        raise ValueError("Unclosed block comment")
    return "".join(out)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("grh_src", type=Path)
    parser.add_argument("b22_directory", type=Path)
    args = parser.parse_args()
    pins = source_tree(GRH_TREE)
    seen = set()
    external = set()
    todo = ["Main"]
    while todo:
        module = todo.pop()
        if module in seen:
            continue
        seen.add(module)
        path = module.replace(".", "/") + ".lean"
        code = code_only(checked_text(args.grh_src / path, pins[path]))
        holes = re.search(r"\b(sorry|admit|sorryAx|axiom)\b", code)
        if holes:
            raise ValueError(f"{module}: found token {holes.group()}")
        for line in re.findall(r"(?m)^\s*(?:(?:public|private|meta|all)\s+)*import[ \t]+([^\n]+)", code):
            for dep in line.split():
                if dep.replace(".", "/") + ".lean" in pins:
                    todo.append(dep)
                else:
                    external.add(dep)
    if any(dep.split(".")[0] != "Mathlib" for dep in external):
        raise ValueError(f"Unexpected external imports {sorted(external)}")
    b22 = source_tree(B22_TREE)
    for path, sha in b22.items():
        checked_text(args.b22_directory / path, sha)
    checked_text(args.b22_directory.with_suffix(".lean"), B22_MAIN)
    print(f"Production GRH Main import closure: {len(seen)} matched blobs.")
    print(f"External imports: {', '.join(sorted(external))}.")
    print("No explicit sorry/admit/sorryAx/axiom tokens in that source closure.")
    print(f"B22: main and {len(b22)} subsidiary Lean source blobs matched.")


if __name__ == "__main__":
    main()
