# media

Vectolith Labs media: terminal-style model and feature cards for blud.cpp, the
brand marks, and the tooling that renders cards and syncs them into the
organisation site.

## Layout

- `logo/` — Vectolith marks as SVG and PNG, light and dark
- `cards/` — card scripts for [blud.cpp](https://github.com/vectolith-labs/blud.cpp), plus the renderer they share
- `scripts/sync-to-site.sh` — copies rendered cards into `vectolith-labs/vectolith-labs.github.io`

## Rendering a card

Each card script writes its text and hands it to `cards/_card.sh`, which draws
the frame and the shell bar with ImageMagick. Requirements: `bash`,
`magick` and `fontconfig` with a monospace font installed. Nothing else.

```sh
./cards/blud-model-ash-prime.sh          # writes cards/blud-model-ash-prime.png
./cards/render-all.sh                    # every card
CARD_SCALE=6 CARD_WIDTH=2400 ./cards/render-all.sh   # bigger render
```

The script also prints the card text, so it is readable in a terminal without
rendering anything.

### Card text format

Card scripts pass plain text to `card_render`. The first character of a line
sets its style:

- `@` heading, accent colour
- `#` note, dim
- `~` label, then a TAB, then the value — labels are dim, values ink, and all labels are padded to the same width
- `>` shell line: light monospace on a dark bar
- `|` ink line
- empty line: spacer

## Cards

- `blud-model-ash-prime.sh` — Ash Prime model card
- `blud-feature-gguf.sh` — native GGUF loading
- `blud-feature-sampling.sh` — sampler and generation options
- `blud-feature-arch.sh` — supported GGUF architectures and kernels

Card copy describes only what blud.cpp actually implements. When a feature lands
in the runtime, add the card with it.

## Brand

`logo/vectolith-mark.svg` is the canonical mark. The `-black` and `-white`
SVGs are single-colour variants for light and dark surfaces; the 1024px PNGs are
for avatars and cards.

## License

MIT — see `LICENSE`. Third-party assets are listed in `NOTICE`.
