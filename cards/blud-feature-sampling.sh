#!/bin/bash

cd "$(dirname "$0")"

source common.sh

echo -e "
 ${CC}   ${CT}vectolith-labs/blud.cpp                 feature  

                     ${CT}   Sampling   ${CC}

        ${CC}--max-tokens     ${CA}128 ${CC}  limit generated tokens ${CC}
        ${CC}--temperature   ${CA}0.7 ${CC}  ${CA}0${CC} for greedy decoding ${CC}
        ${CC}--top-k          ${CA}40 ${CC}  keep k candidates ${CC}
        ${CC}--top-p        ${CA}0.95 ${CC}  nucleus threshold ${CC}
        ${CC}--repeat-penalty ${CA}1.0 ${CC}  repetition penalty ${CC}
        ${CC}--seed             ${CA}- ${CC}  deterministic sampling ${CC}
        ${CC}--stop TEXT        ${CA}- ${CC}  stop sequence, repeatable ${CC}
        ${CC}--threads N        ${CA}- ${CC}  CPU workers, default all ${CC}


        ${TC}                                              ${CC}
        ${TC} > blud_infer ${TA}model.gguf ${TO}--temperature${TA} 0.2 ${CC}
        ${TC}     ${TO}--top-p ${TA}0.9 ${TO}--stop ${TA}\"</answer>\" ${CC}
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
