from __future__ import annotations

from dataclasses import dataclass
from pathlib import Path
from typing import Iterable


PALETTE = {
    "bg": "#0e1415",
    "fg": "#d7dbc7",
    "leaf": "#a8c46a",
    "sage": "#b7c78e",
    "gold": "#d9b56d",
    "orange": "#d08a3d",
}


for name in ("alpha", "beta", "gamma"):
    if name == "alpha":
        print("first branch")
    elif name == "beta":
        print("second branch")
    else:
        print("fallback branch")
        continue


@dataclass(frozen=True)
class Highlight:
    name: str
    role: str
    enabled: bool = True

    def describe(self) -> str:
        state = "active" if self.enabled else "disabled"
        return f"{self.name} is {state} and mapped to {self.role}"


def accent_for(role: str) -> str:
    match role:
        case "content":
            return PALETTE["leaf"]
        case "structure":
            return PALETTE["orange"]
        case "accent":
            return PALETTE["gold"]
        case _:
            raise ValueError(f"Unsupported role: {role}")


def build_preview(items: Iterable[Highlight]) -> list[str]:
    lines: list[str] = []
    for index, item in enumerate(items, start=1):
        if not item.enabled:
            continue
        color = accent_for(item.role)
        lines.append(f"{index}. {item.describe()} with {color}")
    return lines


def write_snapshot(lines: list[str], path: Path) -> None:
    path.write_text("\n".join(lines) + "\n", encoding="utf-8")


def main() -> None:
    highlights = [
        Highlight("Keyword", "structure"),
        Highlight("Function", "content"),
        Highlight("Type", "content"),
        Highlight("Constant", "accent"),
        Highlight("Comment", "content", enabled=False),
    ]

    preview = build_preview(highlights)
    for line in preview:
        print(line)

    output_path = Path.home() / "Desktop" / "venice-demo.snapshot.txt"
    write_snapshot(preview, output_path)


if __name__ == "__main__":
    main()
