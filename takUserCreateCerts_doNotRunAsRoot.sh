#!/bin/bash

#Ryan Schilder - April 2023

#This script should not be run on its own. This will be run as the 'tak' user from the main script


echo "Running as TAK user"

echo "creating Root CA - USER MUST ENTER CA NAME"
./makeRootCa.sh

echo "creating Intermediate CA for signing"
echo "Answer Y when prompted"
./makeCert.sh ca intermediate-ca

echo "Make server ceftificate"
./makeCert.sh server takserver

echo "Make admin certificate"
./makeCert.sh client admin

echo "Make personal admin certificate"
admincertvar="${1:-$admincertvar}"
if [ -z "$admincertvar" ]; then read -p 'Your admin certificate name (e.g. firstname.lastname): ' admincertvar; fi
./makeCert.sh client "$admincertvar"


##end of script
