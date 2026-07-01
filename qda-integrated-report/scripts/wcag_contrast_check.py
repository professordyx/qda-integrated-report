#!/usr/bin/env python3
"""
WCAG 2.1 AA Contrast Checker — qda-integrated-report skill

Verifica contraste entre pares de cores conforme WCAG 2.1.
Pode ser usado para validar paleta antes de gerar HTML, ou para
auditar cores extraídas de um HTML já gerado.

Uso:
    python wcag_contrast_check.py --pairs "#0E4F66:#FFFFFF" "#9D174D:#FFFFFF"
    python wcag_contrast_check.py --palette /path/to/color_palette.css
    python wcag_contrast_check.py --html /path/to/report.html

Saída: tabela com razão de contraste e veredicto (AA / AA Large / Fail).
"""

import argparse
import re
import sys
from pathlib import Path


def hex_to_rgb(hex_color: str) -> tuple[int, int, int]:
    """Converte #RRGGBB ou #RGB em tupla (R, G, B)."""
    h = hex_color.lstrip("#")
    if len(h) == 3:
        h = "".join(c * 2 for c in h)
    if len(h) != 6:
        raise ValueError(f"Formato hex inválido: {hex_color}")
    return tuple(int(h[i : i + 2], 16) for i in (0, 2, 4))


def relative_luminance(rgb: tuple[int, int, int]) -> float:
    """Luminância relativa conforme WCAG 2.1 (https://www.w3.org/WAI/GL/wiki/Relative_luminance)."""

    def channel(c: int) -> float:
        c_norm = c / 255.0
        return c_norm / 12.92 if c_norm <= 0.03928 else ((c_norm + 0.055) / 1.055) ** 2.4

    r, g, b = (channel(c) for c in rgb)
    return 0.2126 * r + 0.7152 * g + 0.0722 * b


def contrast_ratio(c1_hex: str, c2_hex: str) -> float:
    """Calcula razão de contraste WCAG entre duas cores hex."""
    l1 = relative_luminance(hex_to_rgb(c1_hex))
    l2 = relative_luminance(hex_to_rgb(c2_hex))
    lighter, darker = max(l1, l2), min(l1, l2)
    return (lighter + 0.05) / (darker + 0.05)


def verdict(ratio: float) -> str:
    """Veredicto WCAG 2.1 AA."""
    if ratio >= 7.0:
        return "AAA (≥ 7:1)"
    if ratio >= 4.5:
        return "AA texto normal (≥ 4.5:1)"
    if ratio >= 3.0:
        return "AA texto grande / gráficos (≥ 3:1)"
    return "FALHA — abaixo de 3:1"


def check_pair(fg: str, bg: str) -> dict:
    """Verifica um par fg/bg."""
    ratio = contrast_ratio(fg, bg)
    return {
        "fg": fg,
        "bg": bg,
        "ratio": round(ratio, 2),
        "verdict": verdict(ratio),
        "passes_normal": ratio >= 4.5,
        "passes_large": ratio >= 3.0,
    }


def parse_pairs(pair_strings: list[str]) -> list[dict]:
    """Faz parse de strings 'fg:bg' e retorna lista de resultados."""
    results = []
    for ps in pair_strings:
        if ":" not in ps:
            print(f"AVISO: par inválido (sem ':'): {ps}", file=sys.stderr)
            continue
        fg, bg = ps.split(":", 1)
        results.append(check_pair(fg.strip(), bg.strip()))
    return results


def extract_hex_from_text(text: str) -> list[str]:
    """Extrai todas as cores hex de um trecho de texto/CSS/HTML."""
    pattern = re.compile(r"#[0-9A-Fa-f]{6}\b|#[0-9A-Fa-f]{3}\b")
    return list(dict.fromkeys(pattern.findall(text)))


def audit_palette(css_path: Path) -> None:
    """Audita um arquivo CSS de paleta verificando cores principais sobre branco/preto."""
    css_text = css_path.read_text(encoding="utf-8")
    colors = extract_hex_from_text(css_text)
    print(f"\nAuditoria de paleta: {css_path}")
    print(f"Cores únicas encontradas: {len(colors)}\n")
    print(f"{'Cor':<10} {'vs. #FFFFFF':<25} {'vs. #0F172A':<25}")
    print("-" * 60)
    for c in colors:
        try:
            r_white = contrast_ratio(c, "#FFFFFF")
            r_dark = contrast_ratio(c, "#0F172A")
            v_white = "✓" if r_white >= 4.5 else ("•" if r_white >= 3 else "✗")
            v_dark = "✓" if r_dark >= 4.5 else ("•" if r_dark >= 3 else "✗")
            print(f"{c:<10} {r_white:>5.2f}:1  {v_white}             {r_dark:>5.2f}:1  {v_dark}")
        except ValueError as e:
            print(f"{c:<10} ERRO: {e}")


def audit_html(html_path: Path) -> None:
    """Audita HTML verificando todos os pares de cores explícitos."""
    html_text = html_path.read_text(encoding="utf-8")
    colors = extract_hex_from_text(html_text)
    print(f"\nCores hex únicas no HTML: {len(colors)}")
    for c in colors:
        print(f"  {c}")
    print("\nObs.: este script não infere fg/bg de regras CSS variáveis.")
    print("      Para auditoria completa, use ferramenta como axe DevTools ou WAVE.")


def main():
    parser = argparse.ArgumentParser(description="WCAG contrast checker para qda-integrated-report")
    g = parser.add_mutually_exclusive_group(required=True)
    g.add_argument("--pairs", nargs="+", help="Pares fg:bg, ex: '#0E4F66:#FFFFFF'")
    g.add_argument("--palette", type=Path, help="CSS de paleta para auditoria completa")
    g.add_argument("--html", type=Path, help="HTML para auditoria")
    args = parser.parse_args()

    if args.pairs:
        results = parse_pairs(args.pairs)
        print(f"\n{'FG':<10} {'BG':<10} {'Contraste':>10}  {'Veredicto'}")
        print("-" * 70)
        for r in results:
            print(f"{r['fg']:<10} {r['bg']:<10} {r['ratio']:>9.2f}:1  {r['verdict']}")
        all_pass = all(r["passes_normal"] for r in results)
        print()
        sys.exit(0 if all_pass else 1)

    if args.palette:
        if not args.palette.exists():
            print(f"ERRO: arquivo não encontrado: {args.palette}", file=sys.stderr)
            sys.exit(2)
        audit_palette(args.palette)
        return

    if args.html:
        if not args.html.exists():
            print(f"ERRO: arquivo não encontrado: {args.html}", file=sys.stderr)
            sys.exit(2)
        audit_html(args.html)
        return


if __name__ == "__main__":
    main()
