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
    TYPE=$($PSQL "SELECT t.type FROM types t WHERE t.type_id = (SELECT p.type_id FROM properties p WHERE p.atomic_number = $ATOMIC_NUMBER);")
    MASS=$($PSQL "SELECT atomic_mass FROM properties WHERE atomic_number=$ATOMIC_NUMBER;")
    MELTING_POINT=$($PSQL "SELECT melting_point_celsius FROM properties WHERE atomic_number=$ATOMIC_NUMBER;")
    BOILING_POINT=$($PSQL "SELECT boiling_point_celsius FROM properties WHERE atomic_number=$ATOMIC_NUMBER;")
    # Message to display
    echo "The element with atomic number $first_argument is $ELEMENT_NAME ($SYMBOL). It's a $TYPE, with a mass of $MASS amu. $ELEMENT_NAME has a melting point of $MELTING_POINT celsius and a boiling point of $BOILING_POINT celsius."
  else
    echo "Argument is not an integer"
fi
fi




# Message to display
#The element with atomic number 1 is Hydrogen (H). It's a nonmetal, with a mass of 1.008 amu. Hydrogen has a melting point of -259.1 celsius and a boiling point of -252.9 celsius.