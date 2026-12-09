#!/bin/bash

# BASH BATTLE - ROCK PAPER SCISSORS

player_score=0
computer_score=0
ties=0

echo "=============================="
echo "       BASH BATTLE!"
echo "=============================="
echo "Welcome to Rock, Paper, Scissors!"
echo ""

while true
do
    echo "Choose your weapon:"
    echo "1) Rock"
    echo "2) Paper"
    echo "3) Scissors"
    echo "Q) Quit"

    read -p "Your choice: " choice

    if [[ "$choice" == "q" || "$choice" == "Q" ]]; then
        break
    fi

    if [[ ! "$choice" =~ ^[123]$ ]]; then
        echo "Invalid choice. Try again."
        echo ""
        continue
    fi

    computer=$((RANDOM % 3 + 1))

    case $choice in
        1) player="Rock" ;;
        2) player="Paper" ;;
        3) player="Scissors" ;;
    esac

    case $computer in
        1) cpu="Rock" ;;
        2) cpu="Paper" ;;
        3) cpu="Scissors" ;;
    esac

    echo ""
    echo "You chose: $player"
    echo "Computer chose: $cpu"

    if [[ $choice -eq $computer ]]; then
        echo "IT'S A TIE!"
        ((ties++))

    elif [[ $choice -eq 1 && $computer -eq 3 ]] ||
         [[ $choice -eq 2 && $computer -eq 1 ]] ||
         [[ $choice -eq 3 && $computer -eq 2 ]]; then

        echo "YOU WIN!"
        ((player_score++))

    else
        echo "COMPUTER WINS!"
        ((computer_score++))
    fi

    echo ""
    echo "========== SCORE =========="
    echo "Player: $player_score"
    echo "Computer: $computer_score"
    echo "Ties: $ties"
    echo "==========================="
    echo ""

done

echo ""
echo "========== FINAL SCORE =========="
echo "Player Wins: $player_score"
echo "Computer Wins: $computer_score"
echo "Ties: $ties"
echo "================================="

echo "Thanks for playing Bash Battle!"
