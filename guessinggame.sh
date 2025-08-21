#!/bin/bash
# Guessing Game: how many regular files are in the current directory?

# Count only regular (non-hidden) files in the current directory
file_count() {
    find . -maxdepth 1 -type f -not -name ".*" | wc -l
}

target=$(file_count)

echo "Welcome to the Guessing Game!"
echo "How many regular files are in the current directory? Enter a number:"

while true; do
    read -r guess
    # Validate: guess must be a non-negative integer
    if ! [[ "$guess" =~ ^[0-9]+$ ]]; then
        echo "Please enter a valid non-negative integer:"
        continue
    fi

    if [[ "$guess" -eq "$target" ]]; then
        echo "🎉 Congratulations! $guess is correct."
        break
    elif [[ "$guess" -lt "$target" ]]; then
        echo "Too low. Try again:"
    else
        echo "Too high. Try again:"
    fi
done

echo "Thanks for playing!"
