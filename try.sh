#!/bin/sh

# this file it is made for testing things 

ls -la > /dev/null 2>&1

check=$?

if [ "$check" = "0" ]; then
    echo "hi"
fi