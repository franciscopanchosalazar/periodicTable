#! /bin/bash

PSQL="psql --username=freecodecamp --dbname=periodic_table -t --no-align -c"

first_argument=$1
if [ -z "$first_argument" ]; then
  echo "Please provide an element as an argument."
else
  if [[ "$first_argument" =~ ^[0-9]+$ ]]; then
    ATOMIC_NUMBER=$($PSQL "SELECT atomic_number FROM elements WHERE atomic_number=$first_argument;")
  elif [[ ${#first_argument} -eq 1 || ${#first_argument} -eq 2 ]]; then
    ATOMIC_NUMBER=$($PSQL "SELECT atomic_number FROM elements WHERE symbol='$first_argument';")
  else
    ATOMIC_NUMBER=$($PSQL "SELECT atomic_number FROM elements WHERE name='$first_argument';")
  fi

  # Trim whitespace
  ATOMIC_NUMBER=$(echo $ATOMIC_NUMBER | xargs)

  # If not found, exit with message
  if [ -z "$ATOMIC_NUMBER" ]; then
    echo "I could not find that element in the database."
    exit 0
  fi

  ELEMENT_NAME=$($PSQL "SELECT name FROM elements WHERE atomic_number=$ATOMIC_NUMBER;")
  SYMBOL=$($PSQL "SELECT symbol FROM elements WHERE atomic_number=$ATOMIC_NUMBER;")
  TYPE=$($PSQL "SELECT t.type FROM types t WHERE t.type_id = (SELECT p.type_id FROM properties p WHERE p.atomic_number = $ATOMIC_NUMBER);")
  MASS=$($PSQL "SELECT atomic_mass FROM properties WHERE atomic_number=$ATOMIC_NUMBER;")
  MELTING_POINT=$($PSQL "SELECT melting_point_celsius FROM properties WHERE atomic_number=$ATOMIC_NUMBER;")
  BOILING_POINT=$($PSQL "SELECT boiling_point_celsius FROM properties WHERE atomic_number=$ATOMIC_NUMBER;")

  # Trim all outputs
  ELEMENT_NAME=$(echo $ELEMENT_NAME | xargs)
  SYMBOL=$(echo $SYMBOL | xargs)
  TYPE=$(echo $TYPE | xargs)
  MASS=$(echo $MASS | xargs)
  MELTING_POINT=$(echo $MELTING_POINT | xargs)
  BOILING_POINT=$(echo $BOILING_POINT | xargs)

  echo "The element with atomic number $ATOMIC_NUMBER is $ELEMENT_NAME ($SYMBOL). It's a $TYPE, with a mass of $MASS amu. $ELEMENT_NAME has a melting point of $MELTING_POINT celsius and a boiling point of $BOILING_POINT celsius."
fi
