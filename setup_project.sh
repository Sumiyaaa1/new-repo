#!/bin/bash

PROJECT_NAME=$1
if [-z "$PROJECT_NAME" ]; then 
echo " tusliin neriig argument bolgon oruulna uu."
exit 1 
fi

cd $PROJECT_NAME
git init 
git add .
git commit -m "test"

mkdir $PROJECT_NAME 
mkdir -p $PROJECT_NAME/src
mkdir -p $PROJECT_NAME/docs
touch  $PROJECT_NAME/src/app.y
touch  $PROJECT_NAME/docs/README.md
echo -e  ".pyc \n pycache" > $PROJECT_NAME/.gitignore 
read -p "githubiin repo https url oruulna uu" GIT_URL  
git remote add origin $GIT_URL
git branch -M main 
git push -u origin main 
echo "Tusul amjilltai uusej Githun ruu push hiigdlee"
echo "Tanii tusul '$PROJECT_NAME' hawtasand uuslee. "
