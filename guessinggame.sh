#!/usr/bin/env bash

count_files() {
  find . -maxdepth 1 -type f | wc -l
}

total_files=$(count_files)
guess=-1

echo "How many files are in the current directory?"

while [ "$guess" -ne "$total_files" ]; do
  read -r -p "Enter your guess: " guess

  if ! [[ "$guess" =~ ^[0-9]+$ ]]; then
    echo "Please enter a valid non-negative number."
  elif [ "$guess" -lt "$total_files" ]; then
    echo "Your guess is too low. Try again!"
  elif [ "$guess" -gt "$total_files" ]; then
    echo "Your guess is too high. Try again!"
  fi
done

echo "Congratulations! You guessed the right number of files ($total_files)."
