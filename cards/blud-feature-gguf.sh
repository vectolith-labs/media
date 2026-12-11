#!/bin/bash

cd "$(dirname "$0")"

source common.sh

echo -e "
 ${CC}   ${CT}vectolith-labs/blud.cpp                 feature  

                     ${CT}   Native GGUF   ${CC}

        ${CC}parses GGUF headers, metadata and tensors ${CC}
        ${CC}directly. No Python, no PyTorch, no llama.cpp ${CC}
        ${CC}and no separate model server. ${CC}

        ${CC}arch: ${CA}Llama, Mistral, Qwen2, Qwen3 ${CC}
        ${CC}tools: ${CA}blud_infer, libblud ${CC}


        ${TC}                                              ${CC}
        ${TC} > blud_infer ${TA}model.gguf ${CA}\"hello\" ${CC}
        ${TC}                                              ${CC}
    " > card.txt

cat card.txt

echo -e "${C0}"

if [ $do_img -eq 1 ]; then
    cat card.txt | textimg --background 238,238,238,0 -F $p_fs -o output.png -f ../fonts/ProFontWinTweaked/ProFontWindows.ttf

    vl_add_frame output.png

    cp output.png $(basename "$0" .sh).png

    printf "Image saved as $(basename "$0" .sh).png\n"
fi

exit 0
