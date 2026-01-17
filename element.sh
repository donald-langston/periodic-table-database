#!/bin/bash

PSQL="psql --username=freecodecamp --dbname=periodic_table -t -A -F"," -c "

if [ -z "$1" ]
then
    echo "Please provide an element as an argument."
elif [[ "$1" =~ ^[0-9]+$  ]]
then
    RESULT=$($PSQL "SELECT name, symbol, atomic_mass, types.type, melting_point_celsius, boiling_point_celsius FROM properties LEFT JOIN elements ON properties.atomic_number = elements.atomic_number LEFT JOIN types ON properties.type_id = types.type_id WHERE properties.atomic_number = $1") 
    if [[ -z $RESULT ]]
    then
      echo "I could not find that element in the database."
    else
       echo "$RESULT" | while IFS="," read -r NAME SYMBOL ATOMIC_MASS TYPE MELTING_POINT BOILING_POINT
      do
        echo "The element with atomic number $1 is $NAME ($SYMBOL). It's a $TYPE, with a mass of $ATOMIC_MASS amu. $NAME has a melting point of $MELTING_POINT celsius and a boiling point of $BOILING_POINT celsius."
      done   
    fi
elif [[ ${#1} -gt 2 ]]
then
   RESULT=$($PSQL "SELECT properties.atomic_number, symbol, atomic_mass, types.type, melting_point_celsius, boiling_point_celsius FROM properties LEFT JOIN elements ON properties.atomic_number = elements.atomic_number LEFT JOIN types ON properties.type_id = types.type_id WHERE name = '$1'") 
    if [[ -z $RESULT ]]
    then
      echo "I could not find that element in the database."
    else
       echo "$RESULT" | while IFS="," read -r ATOMIC_NUMBER SYMBOL ATOMIC_MASS TYPE MELTING_POINT BOILING_POINT
      do
        echo "The element with atomic number $ATOMIC_NUMBER is $1 ($SYMBOL). It's a $TYPE, with a mass of $ATOMIC_MASS amu. $1 has a melting point of $MELTING_POINT celsius and a boiling point of $BOILING_POINT celsius."
      done   
    fi
else
  RESULT=$($PSQL "SELECT properties.atomic_number, name, atomic_mass, types.type, melting_point_celsius, boiling_point_celsius FROM properties LEFT JOIN elements ON properties.atomic_number = elements.atomic_number LEFT JOIN types ON properties.type_id = types.type_id WHERE symbol = '$1'") 
    if [[ -z $RESULT ]]
    then
      echo "I could not find that element in the database."
    else
       echo "$RESULT" | while IFS="," read -r ATOMIC_NUMBER NAME ATOMIC_MASS TYPE MELTING_POINT BOILING_POINT
      do
        echo "The element with atomic number $ATOMIC_NUMBER is $NAME ($1). It's a $TYPE, with a mass of $ATOMIC_MASS amu. $NAME has a melting point of $MELTING_POINT celsius and a boiling point of $BOILING_POINT celsius."
      done   
    fi
fi
