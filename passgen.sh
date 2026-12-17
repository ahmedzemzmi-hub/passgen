#!/bin/bash
clear
echo "welcome to PassGen"
echo "the og old school style password manager
"
echo "000000000000000000000000000000000000000000"
echo "000000000000000000000000000000000000000000"
echo "000000000000000000000000000000000000000000"
echo "0000000000000                0000000000000"
echo "000000000000  /000000000000\  000000000000"
echo "00000000000  /00000000000000\  00000000000"
echo "0000000000  /0000000000000000\  0000000000"
echo "000000000  00000000000000000000  000000000"
echo "000000000  00000000000000000000  000000000"
echo "0000000                            0000000"
echo "0000000             000            0000000"
echo "0000000             0 0            0000000"
echo "0000000             000            0000000"
echo "0000000              0             0000000"
echo "0000000             00             0000000"
echo "0000000              0             0000000"
echo "0000000            000             0000000"
echo "0000000                            0000000"
echo "000000000000000000000000000000000000000000
"

main_menu() {
  echo "chose an option(1-5): "
  echo "    1. generate a password"
  echo "    2. store a password"
  echo "    3. list passwords"
  echo "    4. edit a password"
  echo "    5. quit"
  read -p "╰──>>> " option
  if [ "$option" -eq 1 ]; then
    PassGen
  elif [ "$option" -eq 2 ]; then
    PassStore
  elif [ "$option" -eq 3 ]; then
    PassList
  elif [ "$option" -eq 4 ]; then
    PassEdit
  elif [ "$option" -eq 5 ]; then
    exit
  else
    echo "pleas enter a valid option"
  fi
}

PassGen() {
  read -p "how long should your password be: " Pass_len
  echo "do you want to add numbers and symboles"
  read -p "n for numbers 
s for symboles
ns for both: " num_syms
  if [ "$num_syms" == n ]; then
    cat /dev/urandom | tr -dc 'a-zA-Z0-9' | fold -w "$Pass_len" | head -n 1
  elif [ "$num_syms" == s ]; then
    cat /dev/urandom | base64 | tr -d '0-9' | fold -w "$Pass_len" | head -n 1
  elif [ "$num_syms" == ns ]; then
    cat /dev/urandom | base64 | fold -w "$Pass_len" | head -n 1
  else
    echo "pls try again"
  fi
}

PassStore() {
  echo "enter the password then username: "
  read -s -p "password: " password
  echo -e "\n"
  read -p "username: " username
  if [[ -e .passwords.cpt ]]; then
    echo "now enter the encryption key for all of your passwords: "
    ccrypt -d .passwords.cpt
    echo "username: $username" >>.passwords
    echo -e "\n"
    echo "password: $password" >>.passwords
    ccrypt -e .passwords
  elif [[ -e .passwords ]]; then
    ccrypt -e .passwords
  else
    echo "passwords file doesn't exist"
    echo "try running the second option again or
creat it yourself at the same dir as this script by running:
    touch .passwords"
  fi
}

PassList() {
  echo "enter your key: "
  ccrypt -c .passwords.cpt
}

PassEdit() {
  echo "enter your key: "
  ccrypt -d .passwords
  nano .passwords
  ccrypt -e .passwords
  echo "passwords has been updated successfully"
}
while true; do
  main_menu
done
