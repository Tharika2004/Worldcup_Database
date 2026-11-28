#! /bin/bash

if [[ $1 == "test" ]]
then
  PSQL="psql --username=postgres --dbname=worldcuptest -t --no-align -c"
else
  PSQL="psql --username=freecodecamp --dbname=worldcup -t --no-align -c"
fi

# Do not change code above this line. Use the PSQL variable above to query your database.
echo $($PSQL "truncate teams, games")
cat games.csv | while IFS=',' read YEAR ROUND WINNER OPPONENT WIN_G OPP_G
do
if [[ $YEAR != 'year' ]]
then
WINNER_ID=$($PSQL "select team_id from teams where name='$WINNER'")

  if [[ -z $WINNER_ID ]]
  then
  INSERT_TO_TEAMS=$($PSQL "insert into teams(name) values('$WINNER')")
  if [[ $INSERT_TO_TEAMS == 'INSERT 0 1' ]]
  then
  echo Inserted to teams, $WINNER
  fi
  WINNER_ID=$($PSQL "select team_id from teams where name='$WINNER'")
  fi
OPPONENT_ID=$($PSQL "select team_id from teams where name='$OPPONENT'")
  if [[ -z $OPPONENT_ID ]]
  then
  INSERT_TO_TEAMS=$($PSQL "insert into teams(name) values('$OPPONENT')")
  if [[ $INSERT_TO_TEAMS == 'INSERT 0 1' ]]
  then
  echo Inserted to teams, $OPPONENT
  fi
  OPPONENT_ID=$($PSQL "select team_id from teams where name='$OPPONENT'")
  fi
INSERT_TO_GAMES=$($PSQL "insert into games(year, round, winner_id, opponent_id, winner_goals, opponent_goals) 
values('$YEAR','$ROUND','$WINNER_ID','$OPPONENT_ID','$WIN_G','$OPP_G')")
if [[ $INSERT_TO_GAMES == 'INSERT 0 1' ]]
then
echo Inserted to games
fi

fi
done