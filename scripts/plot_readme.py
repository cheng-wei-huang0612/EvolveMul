"""Refresh the Pi 5 multiplication comparison in the root README."""

import argparse
from io import BytesIO
from math import isfinite
from pathlib import Path
import re

from matplotlib.figure import Figure
from matplotlib.ticker import StrMethodFormatter


ROOT = Path(__file__).resolve().parents[1]
MULL = Path("aarch64/mull")
README = ROOT / "README.md"
PLOTS = ROOT / "docs/benchmarks"
SERIES = {
    "EvolveMul": "#087D75",
    "GMP (tuned)": "#64748B",
    "s2n-bignum": "#475BB5",
    "FLINT 3.6.0": "#B46B31",
}


def selected_result(directory):
    package = (ROOT / directory / "README.md").read_text()
    standalone = (ROOT / directory / "top/README.md").read_text()
    selected, = re.findall(r"^\| Cortex-A76 \| (.+) \|$", package, re.M)
    assembly, cycles = selected.split(" | ")
    expected = assembly.replace("](opt/", "](cortex-a76/")
    if (f" | {expected} | {cycles} |" not in standalone or
            "| Pi 5 Cortex-A76 (CPU 1) |" not in standalone or cycles == "—"):
        raise ValueError(f"Check the standalone Cortex-A76 selection and median in {directory}")
    return assembly.replace("](opt/", f"]({directory}/opt/"), cycles.strip("*")


def comparison(document):
    """Keep the three comparison columns and read each selection from aarch64/mull/."""
    header = "| Operand size | Archived assembly | " + " | ".join(
        f"{name} cycles/call" for name in SERIES
    ) + " |"
    start = document.index(header)
    end = document.index("\n\n", start)
    headings, rule, *rows = document[start:end].splitlines()
    table = [headings, rule]
    data = {}
    for row in rows:
        size, _, _, *others = row.strip("| ").split(" | ")
        bits = int(size.split()[0].lstrip("["))
        directory = MULL / f"{bits}bits"
        assembly, cycles = selected_result(directory)
        cells = [cycles, *others]
        values = [float(cell.replace(",", "")) for cell in cells]
        if len(values) != len(SERIES) or not all(isfinite(x) and x > 0 for x in values):
            raise ValueError(f"Invalid benchmark row for {bits} bits")
        data[bits] = values
        link = f"[{bits} bits]({directory}/top/README.md)"
        table.append("| " + " | ".join([link, assembly, *cells]) + " |")
    widths = sorted(int(p.name[:-4]) for p in (ROOT / MULL).glob("[0-9]*bits") if p.is_dir())
    if list(data) != widths[:len(rows)] or not data or max(data) != 131072:
        raise ValueError("Expected one comparison row per width through 131072 bits in ascending order")
    document = document[:start] + "\n".join(table) + document[end:]

    # Archive selections beyond the four-library corpus have standalone results only.
    start = document.index("| Operand size | Archived assembly | Standalone Pi 5 cycles/call |")
    end = document.index("\n\n", start)
    standalone = document[start:end].splitlines()[:2]
    for bits in widths[len(rows):]:
        directory = MULL / f"{bits}bits"
        assembly, cycles = selected_result(directory)
        standalone.append(f"| [{bits} bits]({directory}/top/README.md) | {assembly} | {cycles} |")
    document = document[:start] + "\n".join(standalone) + document[end:]

    def savings(column):
        ratios = [1 - row[0] / row[column] for bits, row in data.items() if bits <= 2048]
        if min(ratios) < 0:
            raise ValueError("Review the comparison wording after the benchmark change")
        return f"{min(ratios):.1%}–{max(ratios):.1%}"

    for column, library in [(1, "tuned GMP"), (2, "s2n-bignum")]:
        pattern = rf"[\d.]+%–[\d.]+%(?= lower than\s+{library}\*\*)"
        document, count = re.subn(pattern, savings(column), document)
        if count != 1:
            raise ValueError(f"Expected one percentage range for {library}")
    return document, data


def chart(data, wide):
    widths = [b for b in data if b >= 2048] if wide else [b for b in data if b <= 2048]
    background, ink, muted = "#F5F8FC", "#14253B", "#425874"
    fig = Figure(figsize=(12, 6.8), facecolor=background)
    ax = fig.add_axes([0.115, 0.13, 0.86, 0.62], facecolor=background)
    fig.text(0.045, 0.90, "Full-width multiplication", size=25, weight="bold", color=ink)
    fig.text(0.046, 0.84, "Raspberry Pi 5  ·  Cortex-A76 at 2.4 GHz", size=14, color=muted)
    ax.set_axisbelow(True)
    ax.grid(axis="y", color="#D3DEEB")
    ax.spines[:].set_visible(False)
    ax.tick_params(which="both", length=0, pad=8, labelsize=11, colors=muted)
    ax.set_xticks(range(len(widths)), widths, color=ink)
    ax.set_xlim(-0.5, len(widths) - 0.5)
    ax.set_xlabel("Operand size (bits)", labelpad=10, fontsize=13, color=muted)
    ax.set_ylabel("Hardware cycles per call" + (" (log scale)" if wide else ""),
                  labelpad=12, fontsize=13, color=muted)
    if wide:
        ax.set_yscale("log")
        ax.set_ylim(min(min(data[b]) for b in widths) / 2, 2 * max(max(data[b]) for b in widths))
        ax.yaxis.set_major_formatter(lambda v, _: f"{v / 1e6:g}M" if v >= 1e6 else f"{v / 1e3:g}k")
    else:
        ax.set_ylim(0, 1.1 * max(max(data[b]) for b in widths))
        ax.yaxis.set_major_formatter(StrMethodFormatter("{x:,.0f}"))
    for i, (name, color) in enumerate(SERIES.items()):
        centers = [j + (i - 1.5) * (0.18 if wide else 0.21) for j in range(len(widths))]
        values = [data[b][i] for b in widths]
        bars = ax.bar(centers, values, width=0.15 if wide else 0.17, label=name, color=color)
        if not wide:
            ax.bar_label(bars, labels=[f"{v:,.0f}" for v in values], padding=4,
                         color=ink, fontsize=9, weight="bold" if i == 0 else "normal")
        elif i == 0:
            for x, value in zip(centers, values):
                ax.annotate(f"{value / 1000:.3g}k", (x + 0.075, value), xytext=(0, 4),
                            textcoords="offset points", ha="right", color=ink, size=9, weight="bold",
                            bbox=dict(facecolor=background, edgecolor="none", pad=0.5))
    fig.legend(loc="upper right", bbox_to_anchor=(0.98, 0.95), ncol=2, frameon=False,
               handlelength=1.3, columnspacing=1.6, labelspacing=0.8, fontsize=12, labelcolor=ink)
    png = BytesIO()
    fig.savefig(png, format="png", dpi=200, metadata={"Software": "EvolveMul"})
    return png.getvalue()


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--check", action="store_true", help="report stale outputs without writing")
    args = parser.parse_args()
    document, data = comparison(README.read_text())
    outputs = {
        README: document.encode(),
        PLOTS / "pi5-full-width-multiplication.png": chart(data, False),
        PLOTS / "pi5-wide-full-width-multiplication.png": chart(data, True),
    }
    stale = False
    for path, content in outputs.items():
        if path.exists() and path.read_bytes() == content:
            continue
        if args.check:
            print("Out of date:", path.relative_to(ROOT))
            stale = True
        else:
            path.write_bytes(content)
            print("Updated", path.relative_to(ROOT))
    return int(stale)


if __name__ == "__main__":
    raise SystemExit(main())
