#!/bin/bash
lproject=$(cat /home/alam/lavi/lastproject.txt)

header() {
    clear
    echo -e "\e[1;36m╔══════════════════════════════╗" 
    echo -e "║          👋 LAVI             ║ "
    echo -e "╚══════════════════════════════╝ \e[0m"

    colors=(41 42 43 44 45 46 47 100 101 102 103 104 105 106 107)
    echo -en "\t"
    for i in {2..7}; do
        color=${colors[$i]}
        echo -en "\033[${color}m \033[0m\033[${color}m \033[0m\033[${color}m \033[0m"
    done
    echo
    echo -en "\t"
    for i in {8..13}; do
        color=${colors[$i]}
        echo -en "\033[${color}m \033[0m\033[${color}m \033[0m\033[${color}m \033[0m"
    done
    echo -e "\n"
    echo -e "\e[44mYour terminal day-starter\e[0m\n"

}

last_project() {
    clear
    header
    echo -e "\e[80m1. Open terminal $lproject.\e[0m"
    echo -e "\e[80m2. Open vscode.\e[0m"
    echo -e "\e[80m3. Open files.\e[0m"
    echo -e "\e[80m4. Open vscode and terminal.\e[0m"
    echo -e "\e[80m5. Open vscode and files.\e[0m"
    echo "Please select (1-4, others to back):"
    read choice
    if [ $choice -eq 1 ]; then
        gnome-terminal --working-directory="$lproject"
    elif [ $choice -eq 2 ]; then
        code $lproject
    elif [ $choice -eq 3 ]; then
        nautilus $lproject
    elif [ $choice -eq 4 ]; then
        code $lproject
        gnome-terminal --working-directory="$lproject"
    elif [ $choice -eq 4 ]; then
        code $lproject
        nautilus $lproject
    else
        list_main
    fi
}

list_main() {
    header
    echo -e "\e[80m1. Open Last project \e[4m$(basename $lproject)\e[0m"
    echo -e "\e[80m2. reboot\e[0m"
    echo -e "\e[80m3. poweroff\e[0m"
    echo "Please select (1-2, others to exit):"
    read choice
    if [ $choice -eq 1 ]; then
        last_project
    elif [ $choice -eq 2 ]; then
        echo "Confirm to reboot(y/n):"
        read confirm
        if [ "$confirm" = "y" ]; then
            reboot
        else
            list_main
        fi
    elif [ $choice -eq 3 ]; then
        echo "Confirm to poweroff(y/n):"
        read confirm
        if [ "$confirm" = "y" ]; then
            poweroff
        else
            list_main
        fi
    else 
        echo "exiting..."
        exit
    fi
}

if [ $# -eq 0 ]; then
    list_main
    # last_project
fi

logger() {
    echo -e "\e[1;33mlavi [ \e[1;35m$1\e[0m ] :\e[0m \e[2;33m$2\e[0m"
}

if [ "$1" = "code" ]; then
    pwd > /home/alam/lavi/lastproject.txt
    logger vscode "Open code in \e[4m$(pwd)\e[0m"
    code .
fi