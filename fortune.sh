#!/bin/bash
#Program to tell a persons fortune
echo -e "\n~~ Fortune Teller ~~\n"
#an array of responses 
RESPONSES=("Yes" "No" "Maybe" "Outlook good" "Don't count on it" "Ask again later")
#testing to see how to access any of the array in bash
echo ${RESPONSES[5]}
#generating a random number which would be used to access randomly the indexes in the arrray between 0-5
N=$((RANDOM%6))
#a function that 
GET_FORTUNE () {
  if [[ ! $1 ]] #if the first line-argument is empty
  then
echo Ask a yes or no question:
else
echo Try again. Make sure it ends with a question mark:
fi
read QUESTION #requets the user's input
}
GET_FORTUNE #function call
until [[ $QUESTION =~ \?$ ]] #untill loop; until the text inputed by the user contains a ?
do
GET_FORTUNE again #run the function again but this time with a first-line argument
done
echo -e "\n${RESPONSES[$N]}" #print responses, leaving a line before printing.