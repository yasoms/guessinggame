#!/usr/bin/env bash
function get_file_count {
 local file_counter=0
 for entry in *;do
 if [[ -f"$entry" ]]; then 
 ((file_counter++))
 fi
 done
  echo "file_counter"
  }
  
 actual_files=$(get_file_count)
 user_guess=-1
 
echo "Welcome! Can you guess how many files are in this folder?"

while [[ "$user_guess" -ne "$actual_files" ]];do
read -p "Enter your guess : " user_guess
if [[ ! "$user_guess" =~ ^[0-9]+$ ]]; then
echo "Invalid input . Please enter a whole number."
user_guess=-1
elif [[ "$user_guess" -lt "$actual_files" ]]; then 
echo " Too low ! Guess a higher number."
elif [[ "$user_guess" -gt "$actual_files" ]]; then 
echo "Too high ! Guess a lower number."
else 
echo "Correct ! There are $actual_files files in this directory."
 fi
done 
