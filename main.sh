#!/bin/bash

# HCB

start() {
    echo "----------------------------------------------------------------------"
    echo "Welcome to BashBoard! An interactive file and folder menu!"
    echo "----------------------------------------------------------------------"
}

menu() {
    echo ""
    echo "----------------------------------------------------------------------"
    echo "Choose an option from below!"
    echo "1. Files"
    echo "2. Folders"
    echo "3. WebPages"
    echo "4. NetWork"
    echo "5. Quit"
    echo "----------------------------------------------------------------------"
}

quit() {
    echo "----------------------------------------------------------------------"
    echo "Good to see you! I am waiting for you back!"
    echo ""
}

# start
while [ 1 -eq 1 ]; do
    menu
    read -p "Your choice: " -r choice

    if [ $choice -lt 1 ]; then  
        echo "You cannot choose an option less than 1!"
        continue
    fi

    if [ $choice -gt 5 ]; then
        echo "You cannot choose an option greater than 5!"
        continue
    fi

    if [ $choice -eq 1 ]; then
        echo "todo_files"

    elif [ $choice -eq 2 ]; then
        echo "todo_folders"

    elif [ $choice -eq 3 ]; then 
        echo "todo_webpages"

    elif [ $choice -eq 4 ]; then
        echo "todo_network"

    elif [ $choice -eq 5 ]; then
        quit
        exit 0
    fi
done

exit 0