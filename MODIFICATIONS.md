# Modifications (GPL-3.0 §5a)

This is a modified version of VODKA 0.7.0 by skuza (a fork of `larp`), changed by
vedovato90 on 2026-12-12. It is the exact source of the VODKA + Orbit 1.0.0 release.

- `crates/larp-gpu/src/cardmem.rs`, `cardmem/placeline.rs`, `host.rs`, `shadow.rs`:
  VRAM / FPS fix (v2) for video-memory placement.
- `launcher-orbit/`: new launcher "Orbit" 1.0.0, derived from the VODKA launcher
  (`launcher/`), with a new look (purple planet logo, new palette) and pt-BR text.
  The VODKA community buttons (Fluxer, Ko-fi) were removed from its side rail.
- `scripts/orbit-setup.nsi`: the per-user NSIS installer for Orbit.

Everything else is unchanged from VODKA 0.7.0. License: GNU GPL v3 (see `LICENSE`).

The upstream GitHub Actions workflows (.github/workflows) were removed from this copy.
