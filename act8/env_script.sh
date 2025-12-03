#!/bin/bash

# Setting environment variables
MY_VAR1="Hello"
MY_VAR2="World"

# Exporting the variables to make them available to child processes
export MY_VAR1="Hello"
export MY_VAR2="World"

# Displaying the environment variables
echo "Using printenv to display MY_VAR1 and MY_VAR2:"
printenv MY_VAR1
printenv MY_VAR2

echo -e "\nUsing env to show all environment variables:"
env

# End of script

