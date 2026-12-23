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

show_folders() {
    echo "----------------------------------------------------------------------"
    echo "Choose an option from below! - FOLDERS"
    echo "Curent path: $(pwd)"
    echo "1. Info"
    echo "2. Delete"
    echo "3. Move"
    echo "4. Rename"
    echo "5. Modify permisions"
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

webpages_choice() {
    echo ""
    echo "----------------------------------------------------------------------"
    echo "Choose an option from below! - WEBPAGES"
    echo "Curent path: $(pwd)"
    echo "1. Curl"
    echo "2. Get web content (wget)"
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

    read -p "Enter file (only name if it is in curent path): " file_path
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
        read -p "Enter the path you want to move the file: " move_path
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

folder_name() {
    echo "" >&2
    echo "----------------------------------------------------------------------" >&2
    echo "Curent path: $(pwd)" >&2
    echo "Files in curent path:" >&2
    ls -la >&2

    echo "----------------------------------------------------------------------" >&2

    read -p "Enter folder (only name if it is in curent path): " folder_path
    echo "$folder_path"
}

folders() {
    local folder_path
    folder_path=$(folder_name)

    if [ ! -d  folder_path ]; then 
        return 2
    fi
    
    show_folders
    read -p "Your choice: " -r folder_choice

    if ! [[ "$folder_choice" =~ ^[0-9]+$ ]]; then
        return 3
    fi
    
    if [ $folder_choice -lt 0 ]; then
        echo "You cannot choose an option less than 0!"
        return 1
    fi

    if [ $folder_choice -gt 5 ]; then
        echo "You cannot choose an option greater than 5!"
        return 1
    fi

    if [ $folder_choice -eq 0 ]; then
        return 0
    elif [ $folder_choice -eq 1 ]; then
        echo ""
        ls -ld "$folder_choice"
    elif [ $folder_choice -eq 2 ]; then
        echo ""
        read -p "Are you shure you want to delete $folder_path ? (y/n)" -r choice
        if [ "$choice" = "y" ]; then
            rm -rf "$folder_path"
            echo "Folder removed succesfully!"
        else
            echo "You choose not to remove the folder!"
            return 0
        fi
    elif [ $folder_choice -eq 3 ]; then
        echo ""
        read -p "Enter the path you want to move the folder: " move_path
        mv "$folder_path" "$move_path" > /dev/null 2>&1

        return 0
    elif [ $folder_choice -eq 4 ]; then
        echo ""
        local name
        read -p "Enter the name: " name
        mv "$folder_path" "$name" > /dev/null 2>&1

        return 0;
    elif [ $folder_choice -eq 5 ]; then
        echo ""
        local perm 
        read 


}

webpages() {
    webpages_choice
    local choice
    read -p "Your choice: " -r choice

    if ! [[ "$choice" =~ ^[0-9]+$ ]]; then
        return 3
    fi

    if [ $choice -eq 1 ]; then
        curl --version > /dev/null 2>&1 
        local check 
        check=$?

        if [ "$check" != "0" ]; then
            read -p "Command \"curl\" it is not installed. Do you want to install il? [y/n]: " answer
            if [[ "$answer" = "y" ]] || [[ "$answer" = "Y" ]]; then
                sudo $package install curl > /dev/null 2>&1
            else
                return 0
            fi
        fi

        read -p "Enter web page: " webpage
        curl "$webpage"

        echo "I will go back in 5 seconds..."
        sleep 5
        
        return 0
    elif [ $choice -eq 2 ]; then
        echo ""
    else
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
        host --version > /dev/null 2>&1
        local check
        check=$?

        if [ "$check" != "0" ]; then
            read -p "Command \"host\" it is not installed. Do you want to install il? [y/n]: " answer
            if [[ "$answer" = "y" ]] || [[ "$answer" = "Y" ]]; then
                sudo $package install host > /dev/null 2>&1
            else
                return 0
            fi
        fi

        result=$(host "$target" | grep "has address" | awk '{print $4}')

        echo ""
        if [ -z "$result" ]; then
            echo "No ip adresses for that host!" >&2
            return 1
        fi

        echo "IPV4 addresses for your domain:"
        echo "$result"

        return 0

    elif [ $choice -eq 3 ]; then
        # find subdomains
        echo ""
        subfinder --version > /dev/null 2>&1
        local check
        check=$?

        if [ "$check" != "0" ]; then
            read -p "Command \"subfinder\" it is not installed. Do you want to install il? [y/n]: " answer
            if [[ "$answer" = "y" ]] || [[ "$answer" = "Y" ]]; then
                sudo $package install subfinder > /dev/null 2>&1
            else
                return 0
            fi
        fi

        read -p "Enter domains: " -r domains
        local count
        count=$(wc -w <<< "$domains")

        if [ $count -eq 0 ]; then   
            echo "WARNING: no domain found!"
            return 1
        fi

        domains=$(tr -s ' ' ',' <<< "$domains" | sed 's/^,//; s/,$//')
        timeout 60 subfinder -d "$domains" 
        # here i have to fix the timeout problem somehow

        return 0

    elif [ $choice -eq 4 ]; then 
        echo ""
        echo "I will show the entire route:"
        ip route

        echo ""
        echo "I will return in 5 seconds..."
        sleep 5

        return 0
    elif [ $choice -eq 5 ]; then
        echo ""
        echo "I will show neighbor ip:"

        ip neigh

        echo ""
        echo "I will return in 5 seconds..."
        sleep 5

        return 0
        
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
        folders

        check=$?
        if [ "$check" = "2" ]; then
            echo "WARNING: Folder does not exist!"
            continue
        fi

        if [ "$check" = "3" ]; then
            echo "WARNING: Integer input only!"
            continue
        fi

    elif [ $choice -eq 3 ]; then 
        webpages
        check=$?

        if [ "$check" = "3" ]; then
            echo "WARNING: Integer input only!"
            continue
        fi
        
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