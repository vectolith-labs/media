#!/bin/bash

cd "$(dirname "$0")"

source common.sh

echo -e "
 ${CC}   ${CT}vectolith-labs                        model   

                       ${CT}   Ash Prime   ${CC}

            ${CC}author: ${CA}Vectolith Labs ${CC}
            ${CC}base:   ${CA}Qwen3-8B ${CC}
            ${CC}format: ${CA}GGUF ${CC}

            ${CC}capab: ${CA}Reasoning, Instructions ${CC}
            ${CC}uses:  ${CA}Local inference, agents ${CC}

            ${CC}quants:  ${CA}see vectolith-labs/ash-prime-GGUF ${CC}
            ${CC}runtime: ${CA}blud.cpp ${CC}


        ${TC}                                              ${CC}
        ${TC} > blud_infer ${TA}ash-prime-Q4_K_M.gguf ${CC}
        ${TC}     ${CA}\"Explain the architecture\"     ${CC}
        ${TC}                                              ${CC}" > card.txt

cat card.txt

echo -e "${C0}"

if [ $do_img -eq 1 ]; then
    cat card.txt | textimg --background 238,238,238,0 -F $p_fs -o output.png -f ../fonts/ProFontWinTweaked/ProFontWindows.ttf

    vl_add_frame output.png

    magick output.png -resize 1200x $(basename "$0" .sh).png

    printf "Image saved as $(basename "$0" .sh).png\n"
else
    :
fi

exit 0
