#!/bin/bash

# HCB

package="apt"

start() {
    echo "----------------------------------------------------------------------"
    echo "Welcome to BashBoard! An interactive file, folder and others menu!"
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
    echo "4. Network"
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

network_choice() {
    echo ""
    echo "----------------------------------------------------------------------"
    echo "Choose an option from below! - NETWORK"
    echo "Curent path: $(pwd)"
    echo "1. Ping"
    echo "2. Find ip of a domani"
    echo "3. Find subdomains of a domain"
    echo "4. Find route to an ip"
    echo "5. List neighbourhood ips"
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

    if [ ! -f $file_path ]; then
        return 2
    fi

    files_choices
    read -p "Your choice: " -r file_choice

    if ! [[ "$file_choice" =~ ^[0-9]+$ ]]; then
        return 3
    fi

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
    elif [ $file_choice -eq 1 ]; then 
        # checking if nano it is installed
        nano --version > /dev/null 2>&1
        local check=$?
        if [ "$check" != "0" ]; then
            echo ""
            read -p "Command \"nano\" it is not installed. Do you want to install il? [y/n]: " answer
            if [[ "$answer" = "y" ]] || [[ "$answer" = "Y" ]]; then
                sudo $package install nano > /dev/null 2>&1
            else
                return 0
            fi
            echo ""
        fi

        nano "$file_path"

        return 0

    elif [ $file_choice -eq 2 ]; then 
        # checking if micro it is installed
        micro --version > /dev/null 2>&1
        local check=$?
        if [ "$check" != "0" ]; then
            echo ""
            read -p "Command \"micro\" it is not installed. Do you want to install il? [y/n]: " answer
            if [[ "$answer" = "y" ]] || [[ "$answer" = "Y" ]]; then
                sudo $package install micro > /dev/null 2>&1
            else
                return 0
            fi
            echo ""
        fi

        micro "$file_path"

        return 0
    
    elif [ $file_choice -eq 3 ]; then  
        echo ""
        read -p "Are you shure that you want to delete file: $file_path ? [y/n]: " answer

        if [[ "$answer" = "y" ]] || [[ "$answer" = "Y" ]]; then
            rm -rf $file_path
        fi

        return 0
    
    elif [ $file_choice -eq 4 ]; then   
        echo ""
        local move_path
        read -p "Enter path you want to move the file: " move_path
        mv "$file_path" "$move_path" > /dev/null 2>&1

        return 0
    
    elif [ $file_choice -eq 5 ]; then
        echo ""
        local name
        read -p "Enter new name: " name
        mv "$file_path" "$name" > /dev/null 2>&1

        return 0

    elif [ $file_choice -eq 6 ]; then   
        echo ""
        local permissions
        read -p "Enter new permissions (ex: 740) : " -r permissions

        if ! [[ "$permissions" =~ ^[0-9]+$ ]]; then
            return 3
        fi 

        chmod "$permissions" "$file_path" > /dev/null 2>&1

        return 0

    elif [ $file_choice -eq 7 ]; then   
        ls -la "$file_path" | awk '{printf "User: %s\nGroup: %s\nPermissions: %s\n", $3, $4, $1 }'

        return 0
    fi 

    return 0
}

network() {
    network_choice
    local choice
    read -p "Your choice: " -r choice

    if ! [[ "$choice" =~ ^[0-9]+$ ]]; then
        return 3
    fi

    if [ $choice -eq 1 ]; then
        # ping
        ping --version > /dev/null 2>&1
        local check
        check=$?

        if [ "$check" != "0" ]; then
            read -p "Command \"ping\" it is not installed. Do you want to install il? [y/n]: " answer
            if [[ "$answer" = "y" ]] || [[ "$answer" = "Y" ]]; then
                sudo $package install ping > /dev/null 2>&1
            else
                return 0
            fi
        fi

        echo ""
        read -p "Enter ip target: " target
        if ! [[ "$target" =~ ^([0-9]{1,3})\.([0-9]{1,3})\.([0-9]{1,3})\.([0-9]{1,3})$ ]]; then
            return 4
        fi

        read -p "Enter number of packets to send: " -r packets
        if ! [[ "$packets" =~ ^[0-9]+$ ]]; then
            return 3
        fi
        
        read -p "Enter size of packets (1-65507): " -r size
        if ! [[ "$size" =~ ^[0-9]+$ ]]; then   
            return 3
        fi

        echo ""
        ping "$target" -s "$size" -c "$packets"
        
        echo "I will return you in 5 seconds..."
        sleep 5

        return 0

    elif [ $choice -eq 2 ]; then
        # find ip of a domain
        echo ""
        read -p "Enter domain: " target
        host "$target" | grep "has address" | awk '{print $4}'

        return 0

    elif [ $choice -eq 3 ]; then
        # find subdomains
        echo ""
    elif [ $choice -eq 4 ]; then 
        # ip route
        echo ""
    elif [$choice -eq 5 ]; then
        #ip neigh
        echo ""
    elif [ $choice -eq 0 ]; then
        return 0
    fi

    return 0
}

# start
while [ 1 -eq 1 ]; do
    menu
    read -p "Your choice: " -r choice

    if ! [[ "$choice" =~ ^[0-9]+$ ]]; then
        echo "WARNING: Integer input only!"
        continue
    fi

    if [ $choice -lt 0 ]; then  
        echo "You cannot choose an option less than 0!"
        continue
    fi

    if [ $choice -gt 4 ]; then
        echo "You cannot choose an option greater than 4!"
        continue
    fi

    if [ $choice -eq 1 ]; then
        # files function
        files
        check=$?

        if [ "$check" = "2" ]; then
            echo "WARNING: File does not exist!"
            continue
        elif [ "$check" = "3" ]; then   
            echo "WARNING: Integer input only!"
            continue
        fi

    elif [ $choice -eq 2 ]; then
        echo "todo_folders"

    elif [ $choice -eq 3 ]; then 
        echo "todo_webpages"

    elif [ $choice -eq 4 ]; then
        network
        check=$?

        if [ "$check" = "3" ]; then
            echo "WARNING: Integer input only!"
            continue
        fi

        if [ "$check" = "4" ]; then 
            echo "WARNING: Invalid ip!"
            continue
        fi

    elif [ $choice -eq 0 ]; then
        quit
        exit 0
    fi
done

exit 0