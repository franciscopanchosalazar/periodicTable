#! /bin/bash 

PSQL="psql --username=freecodecamp --dbname=periodic_table -t --no-align -c"

first_argument=$1 
if [ -z "$first_argument" ]; then
  # Echo main message
  echo "Please provide an element as an argument."
else
  if [[ "$first_argument" =~ ^[0-9]+$ ]]; then
    ATOMIC_NUMBER=$($PSQL "SELECT atomic_number FROM elements WHERE atomic_number=$first_argument;")
    ELEMENT_NAME=$($PSQL "SELECT name FROM elements WHERE atomic_number=$first_argument;")
    SYMBOL=$($PSQL "SELECT symbol FROM elements WHERE atomic_number=$first_argument;")
    # Message to display
    echo "The element with atomic number $first_argument is $ELEMENT_NAME ($SYMBOL). It's a nonmetal, with a mass of 1.008 amu. Hydrogen has a melting point of -259.1 celsius and a boiling point of -252.9 celsius."
  else
    echo "Argument is not an integer"
fi
fi




# Message to display
#The element with atomic number 1 is Hydrogen (H). It's a nonmetal, with a mass of 1.008 amu. Hydrogen has a melting point of -259.1 celsius and a boiling point of -252.9 celsius.