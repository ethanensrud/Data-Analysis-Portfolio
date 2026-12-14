#!/bin/bash

echo "This script will take a small DNA sequence inputed by the user and find the potential start codons"

# Allows for user input

read -p "Input user sequence (ALL CAPS) : " USERINPUT


# Counts and returns the number of characters in the user input

CHAR=$(wc -L  <<<"$USERINPUT")

echo ""
echo "The user input is $CHAR characters long"
echo ""


# Looks for the number of ATG in the user input

COUNT=$(grep -o "ATG" <<<"$USERINPUT" | wc -l)

#echo $COUNT


# Generates a response based on the number of ATG

if [ $COUNT -eq 0 ]
then
   echo "There are no potential start codons in your input"

else
   echo "The potential start codons and subsequent sequence present in the user input are"
   echo ""
fi


# Each if then statment takes the user input looks for its specific ATG if there is only one only the first if then will run
# The if then statment assings the codon sorting and sequence to the EQ. variable and then counts the characters echoing both at the end


if [ $COUNT -gt 0 ]
then
   EQ1=$(echo $USERINPUT | sed -r 's/ATG/x/1' | sed -r 's/[ACTG]*x/ATG/')
   WC1=$(wc -L <<<"$EQ1")
   echo "$EQ1"
   echo "The first start codon and subsequent sequence is $WC1 characters long"
   echo ""
fi

if [ $COUNT -gt 1 ]
then
   EQ2=$(echo $USERINPUT | sed -r 's/ATG/x/2' | sed -r 's/[ACTG]*x/ATG/')
   WC2=$(wc -L <<<"$EQ2")
   echo "$EQ2"
   echo "The second start codon and subsequent sequence is $WC2 characters long"
   echo	""  
fi

if [ $COUNT -gt 2 ]
then
   EQ3=$(echo $USERINPUT | sed -r 's/ATG/x/3' | sed -r 's/[ACTG]*x/ATG/')
   WC3=$(wc -L <<<"$EQ3")
   echo "$EQ3"
   echo "The third start codon and subsequent sequence is $WC3 characters long"
   echo	""
fi
