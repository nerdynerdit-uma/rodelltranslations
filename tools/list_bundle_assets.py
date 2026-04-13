from __future__ import annotations

from pathlib import Path


def main() -> None:
    bundle = Path(__file__).resolve().parents[1] / "assets" / "index-HbeXSvlw.js"
    s = bundle.read_text(encoding="utf-8", errors="ignore")

    stop_chars = set(" \t\r\n\"')>\\")
    out: set[str] = set()

    i = 0
    while True:
        j = s.find("/assets/", i)
        if j < 0:
            break
        k = j
        while k < len(s) and s[k] not in stop_chars:
            k += 1
        out.add(s[j:k])
        i = k

    for a in sorted(out):
        print(a)


if __name__ == "__main__":
    main()

