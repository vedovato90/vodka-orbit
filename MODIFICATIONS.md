# Modifications (GPL-3.0 §5a)

This is a modified version of VODKA 0.7.5 by skuza (a fork of `larp`), changed by
vedovato90. It is the exact source of the VODKA + Orbit 1.4.0 release.

- `crates/larp-gpu/src/cardmem.rs`: VRAM / FPS fix (v2). Near the card's budget the
  streaming pressure rises to its top level (0.7.2+ does so only past the budget; Orbit within a sixty-fourth of it), and `LARP_CARD_MARGIN_MB` (default 300 MB) widens
  the margin under the budget.
- `launcher-orbit/`: launcher "Orbit" 1.4.0, derived from the VODKA 0.7.5 launcher
  (`launcher/`), with a new look (purple planet logo, new palette) and pt-BR text.
  The VODKA community buttons (Fluxer, Ko-fi) were removed from its side rail.
- `scripts/orbit-setup.nsi`: the per-user NSIS installer for Orbit.

Everything else is unchanged from VODKA 0.7.5. License: GNU GPL v3 (see `LICENSE`).

The upstream GitHub Actions workflows (.github/workflows) were removed from this copy.
