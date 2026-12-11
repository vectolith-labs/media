#!/bin/bash

cd "$(dirname "$0")"

source common.sh

echo -e "
 ${CC}   ${CT}vectolith-labs/blud.cpp                 feature  

                  ${CT}   Architecture dispatch   ${CC}

        ${CC}embedding -> transformer layers -> output ${CC}
        ${CC}norm  ${CA}RMSNorm ${CC}
        ${CC}attn  ${CA}grouped-query, RoPE ${CC}
        ${CC}ffn   ${CA}SwiGLU ${CC}
        ${CC}quant ${CA}f16, Q8_0, Q4_K_M ${CC}

        ${CC}supported GGUF architectures:${CC}
        ${CC}${CA}llama${CC}  ${CA}mistral${CC}  ${CA}qwen2${CC}  ${CA}qwen3${CC}${CC}


        ${TC}                                              ${CC}
        ${TC} > blud_infer ${TA}model.gguf ${TO}--system${TA} \"be brief\" ${CC}
        ${TC}     ${CA}\"prompt\"                            ${CC}
        ${TC}                                              ${CC}
    " > card.txt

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
