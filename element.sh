#! /bin/bash 

PSQL="psql --username=freecodecamp --dbname=<database_name> -t --no-align -c"

first_argument=$1 
if [ -z "$first_argument" ]; then
  # Echo main message
  echo "Please provide an element as an argument."
else
  echo "Argument is: $first_argument"
fi




# Message to display
#The element with atomic number 1 is Hydrogen (H). It's a nonmetal, with a mass of 1.008 amu. Hydrogen has a melting point of -259.1 celsius and a boiling point of -252.9 celsius.