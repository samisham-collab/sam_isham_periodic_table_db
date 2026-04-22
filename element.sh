PSQL="psql --username=freecodecamp --dbname=periodic_table -t --no-align -c"
JOIN_SELECT_USING_ATOMIC_NUMBER="SELECT e.atomic_number, e.name, e.symbol, t.type, p.atomic_mass, p.melting_point_celsius, p.boiling_point_celsius FROM elements e JOIN properties p USING(atomic_number) JOIN types t USING(type_id)"
if [[ -z $1 ]]
then
    echo "Please provide an element as an argument."
    exit
fi
if [[ $1 =~ ^[0-9]+$ ]]
then
    RESULT=$($PSQL "$JOIN_SELECT_USING_ATOMIC_NUMBER WHERE e.atomic_number = $1")
elif [[ $1 =~ ^[A-Za-z]{1,2}$ ]]
then
    RESULT=$($PSQL "$JOIN_SELECT_USING_ATOMIC_NUMBER WHERE e.symbol = '$1'")
elif [[ $1 =~ ^[A-Za-z] ]]
then
    RESULT=$($PSQL "$JOIN_SELECT_USING_ATOMIC_NUMBER WHERE e.name = '$1'")
else
    echo "Sorry, your input was not valid, please input something else!"
    exit
fi
if [[ -n $RESULT ]]
then
    echo "$RESULT" | while IFS="|" read ATOMIC_NUMBER NAME SYMBOL TYPE MASS MELT BOIL
    do
    echo "The element with atomic number $ATOMIC_NUMBER is $NAME ($SYMBOL). It's a $TYPE, with a mass of $MASS amu. $NAME has a melting point of $MELT celsius and a boiling point of $BOIL celsius."
    done
else
    echo "I could not find that element in the database."
fi