#!/usr/bin/env bash
#
# Vectolith card toolkit.
#
# Turns the plain text written by a card script into a bordered PNG.
# Tools used: bash, ImageMagick, fontconfig. No other runtime.
#
# Line markup, one style per line, first character decides:
#   @   heading, accent color
#   #   note, dim color
#   ~   label <TAB> value, label dim, value ink, labels padded to align
#   >   shell line, light mono text on a dark bar
#   |   ink line
#   (blank) spacer
#
# Tuning: CARD_SCALE sets the size of everything (default 4).

set -euo pipefail

CARD_SCALE=${CARD_SCALE:-4}
CARD_WIDTH=${CARD_WIDTH:-1200}

FONT_PX=$((18 * CARD_SCALE))
LINE_PX=$((FONT_PX * 5 / 3))
PAD=$((FONT_PX * 2))
EDGE=$((FONT_PX * 3 / 5))
RADIUS=$((6 * CARD_SCALE))
STROKE=$((2 * CARD_SCALE))
DROP=$((FONT_PX / 2))

BG='#eeeeee'
SHADOW='#b6b6b6'
FRAME='#111111'
INK='#111111'
DIM='#8a8a8a'
ACCENT='#0033cc'
BAR='#101010'
BAR_INK='#eeeeee'

card_font() {
    local f
    f=$(fc-match -f '%{file}' 'DejaVu Sans Mono' 2>/dev/null || true)
    if [ -z "$f" ] || [ ! -f "$f" ]; then
        f=$(fc-match -f '%{file}' monospace 2>/dev/null || true)
    fi
    if [ -z "$f" ] || [ ! -f "$f" ]; then
        printf 'error: no monospace font found via fontconfig\n' >&2
        return 1
    fi
    printf '%s' "$f"
}

card_render() {
    local name=$1
    local here
    here=$(cd "$(dirname "$0")" && pwd)
    local txt=$here/$name.txt
    local png=$here/$name.png

    cat > "$txt"

    command -v magick > /dev/null || { printf 'error: ImageMagick (magick) is required\n' >&2; return 1; }

    local font
    font=$(card_font)

    local cw
    cw=$(magick -font "$font" -pointsize "$FONT_PX" label:'M' -format '%w' info:)

    local -a kind=() left=() right=()
    local line flag body lab val
    local label_cols=0 n=0

    while IFS= read -r line || [ -n "$line" ]; do
        line=${line%$'\r'}
        flag=${line:0:1}
        body=${line:1}

        case "$flag" in
            '~')
                lab=${body%%$'\t'*}
                val=$body
                if [ "$val" = "$lab" ]; then val=''; else val=${val#*$'\t'}; fi
                if [ "${#lab}" -gt "$label_cols" ]; then label_cols=${#lab}; fi
                kind+=('kv'); left+=("$lab"); right+=("$val")
                ;;
            '@') kind+=('head'); left+=("$body"); right+=('') ;;
            '#') kind+=('dim');  left+=("$body"); right+=('') ;;
            '>') kind+=('bar');  left+=("$body"); right+=('') ;;
            '|') kind+=('ink');  left+=("$body"); right+=('') ;;
            '')  kind+=('gap');  left+=(''); right+=('') ;;
            *)   kind+=('ink');  left+=("$line"); right+=('') ;;
        esac
        n=$((n + 1))
    done < "$txt"

    if [ "$n" -eq 0 ]; then printf 'error: %s is empty\n' "$txt" >&2; return 1; fi

    local cols=0 span len row
    for ((row = 0; row < n; row++)); do
        if [ "${kind[row]}" = 'kv' ]; then
            span=$((${#left[row]} + 2 + ${#right[row]}))
        else
            span=${#left[row]}
        fi
        if [ "$span" -gt "$cols" ]; then cols=$span; fi
    done
    if [ "$cols" -lt 1 ]; then cols=1; fi

    local iw=$((PAD * 2 + cols * cw + cw))
    local ih=$((PAD * 2 + n * LINE_PX))

    local -a ops=(-size "${iw}x${ih}" "xc:$BG")
    local inner_l=$EDGE inner_r=$((iw - EDGE))
    local inner_t=$EDGE inner_b=$((ih - EDGE))

    ops+=(-fill "$SHADOW" -stroke none
          -draw "roundrectangle $((inner_l + DROP)),$((inner_t + DROP)) $((inner_r + DROP)),$((inner_b + DROP)) $RADIUS,$RADIUS")
    ops+=(-fill "$BG" -stroke "$FRAME" -strokewidth "$STROKE"
          -draw "roundrectangle $inner_l,$inner_t $inner_r,$inner_b $RADIUS,$RADIUS")

    local bar_top bar_h bar_r=$((RADIUS / 2))
    for ((row = 0; row < n; row++)); do
        if [ "${kind[row]}" != 'bar' ]; then continue; fi
        bar_top=$((PAD + row * LINE_PX))
        bar_h=$LINE_PX
        ops+=(-fill "$BAR" -stroke none
              -draw "roundrectangle $((inner_l + STROKE)),$bar_top $((inner_r - STROKE)),$((bar_top + bar_h)) $bar_r,$bar_r")
    done

    local workdir
    workdir=$(mktemp -d)


    local x y piece seg=0 fill
    for ((row = 0; row < n; row++)); do
        if [ "${kind[row]}" = 'gap' ]; then continue; fi

        y=$((PAD + row * LINE_PX))
        x=$PAD
        if [ "${kind[row]}" = 'bar' ]; then x=$((PAD + cw)); fi

        case "${kind[row]}" in
            kv)
                if [ -n "${left[row]}" ]; then
                    piece=$workdir/l$row.png
                    magick -background none -font "$font" -pointsize "$FONT_PX" -fill "$DIM" \
                        label:"${left[row]}:" "png32:$piece"
                    ops+=("$piece" -geometry "+${x}+${y}" -composite)
                fi
                if [ -n "${right[row]}" ]; then
                    x=$((PAD + (label_cols + 2) * cw))
                    piece=$workdir/v$row.png
                    magick -background none -font "$font" -pointsize "$FONT_PX" -fill "$INK" \
                        label:"${right[row]}" "png32:$piece"
                    ops+=("$piece" -geometry "+${x}+${y}" -composite)
                fi
                ;;
            *)
                fill=$INK
                if [ "${kind[row]}" = 'head' ]; then fill=$ACCENT; fi
                if [ "${kind[row]}" = 'dim' ];  then fill=$DIM; fi
                if [ "${kind[row]}" = 'bar' ];  then fill=$BAR_INK; fi
                seg=$((seg + 1))
                piece=$workdir/t$seg.png
                magick -background none -font "$font" -pointsize "$FONT_PX" -fill "$fill" \
                    label:"${left[row]}" "png32:$piece"
                ops+=("$piece" -geometry "+${x}+${y}" -composite)
                ;;
        esac
    done

    magick "${ops[@]}" -resize "${CARD_WIDTH}x" "png32:$png"

    rm -rf "$workdir"
    printf '%s\n' "$png"
}
