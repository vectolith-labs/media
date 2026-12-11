# media

Vectolith Labs media assets: terminal feature and model cards, the brand marks, the monospace font the cards use, and the tooling that syncs renders into the organisation site.

## Layout

- `logo/` — Vectolith marks as SVG and PNG, light and dark
- `cards/` — card scripts for [blud.cpp](https://github.com/vectolith-labs/blud.cpp); each script prints the card as text and, when `textimg` is installed, writes a matching PNG
- `fonts/ProFontWinTweaked/` — the monospace font used by the cards, under its own license
- `scripts/sync-to-site.sh` — copies rendered cards into `vectolith-labs/vectolith-labs.github.io`

## Rendering a card

Each card is a shell script that sources `cards/common.sh`, emits the card text, and pipes it through `textimg` and ImageMagick. Requires `textimg` and `magick` on `PATH` for image output.

```sh
./cards/blud-model-ash-prime.sh
```

That prints the card and, if `textimg` is available, writes `cards/blud-model-ash-prime.png`.

## Cards

- `blud-model-ash-prime.sh` — Ash Prime model card
- `blud-feature-gguf.sh` — native GGUF loading
- `blud-feature-sampling.sh` — sampler and generation options
- `blud-feature-arch.sh` — supported GGUF architectures

Card copy describes only what blud.cpp actually implements. When a feature lands in the runtime, add the card with it.

## Brand

`logo/vectolith-mark.svg` is the canonical mark. The `-black` and `-white` SVGs are single-colour variants for light and dark surfaces; the 1024px PNGs are for avatars and cards.

## License

MIT — see `LICENSE`. Third-party assets are listed in `NOTICE`.
