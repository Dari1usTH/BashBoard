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
    echo "Curent path: $(pwd)"
    echo "1. Files"
    echo "2. Folders"
    echo "3. WebPages"
    echo "4. NetWork"
    echo "0. Quit"
    echo "----------------------------------------------------------------------"
}

quit() {
    echo "----------------------------------------------------------------------"
    echo "Good to see you! I am waiting for you back!"
    echo ""
}

files_choices() {
    echo "----------------------------------------------------------------------"
    echo "Choose an option from below! - FILES"
    echo "Curent path: $(pwd)"
    echo "1. Open with nano"
    echo "2. Open with micro"
    echo "3. Delete "
    echo "4. Move"
    echo "5. Rename"
    echo "6. Modify permisions"
    echo "7. Verify permisions"
    echo "0. Back"
    echo "----------------------------------------------------------------------"
}

file_name() {
    echo "" >&2
    echo "----------------------------------------------------------------------" >&2
    echo "Curent path: $(pwd)" >&2
    echo "Files in curent path:" >&2
    ls -la >&2
    echo "----------------------------------------------------------------------" >&2

    read -p "Enter file (only name if it is in curent folder): " file_path
    echo "$file_path"
}

files() {
    local file_path
    file_path=$(file_name)

    ls -la $file_path > /dev/null 2>&1
    local check
    check=$?

    if [ "$check" != "0" ]; then
        return 2
    fi 

    files_choices
    read -p "Your choice: " -r file_choice

    if [ $file_choice -lt 0 ]; then
        echo "You cannot choose an option less than 0!"
        return 1
    fi

    if [ $file_choice -gt 7 ]; then
        echo "You cannot choose an option greater than 7!"
        return 1
    fi

    if [ $file_choice -eq 0 ]; then
        return 0
    fi

    return 0
}

# start
while [ 1 -eq 1 ]; do
    menu
    read -p "Your choice: " -r choice

    if [ $choice -lt 0 ]; then  
        echo "You cannot choose an option less than 0!"
        continue
    fi

    if [ $choice -gt 4 ]; then
        echo "You cannot choose an option greater than 4!"
        continue
    fi

    if [ $choice -eq 1 ]; then
        # calling files function
        files
        check=$?

        if [ "$check" = "2" ]; then
            echo "File does not exist!"
            continue
        fi

    elif [ $choice -eq 2 ]; then
        echo "todo_folders"

    elif [ $choice -eq 3 ]; then 
        echo "todo_webpages"

    elif [ $choice -eq 4 ]; then
        echo "todo_network"

    elif [ $choice -eq 0 ]; then
        quit
        exit 0
    fi
done

exit 0