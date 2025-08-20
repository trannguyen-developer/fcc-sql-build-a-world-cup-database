#! /bin/bash

if [[ $1 == "test" ]]
then
  PSQL="psql --username=postgres --dbname=worldcuptest -t --no-align -c"
else
  PSQL="psql --username=freecodecamp --dbname=worldcup -t --no-align -c"
fi

# Do not change code above this line. Use the PSQL variable above to query your database.

echo $($PSQL "TRUNCATE TABLE games, teams")

# Add teams

cat ./games.csv | while IFS=',' read YEAR ROUND WINNER_TEAM LOSER_TEAM REST
do
  WINNER_TEAM_ID=$($PSQL "SELECT team_id FROM teams WHERE name='$WINNER_TEAM'")
  LOSER_TEAM_ID=$($PSQL "SELECT team_id FROM teams WHERE name='$LOSER_TEAM'")

  if [[ $WINNER_TEAM != 'winner' ]]
  then
    if [[ -z $WINNER_TEAM_ID ]]
    then
      echo $($PSQL "INSERT INTO teams(name) VALUES('$WINNER_TEAM')")
    fi

    if [[ -z $LOSER_TEAM_ID ]]
    then
      echo $($PSQL "INSERT INTO teams(name) VALUES('$LOSER_TEAM')")
    fi
  fi
done

cat ./games.csv | while IFS=',' read YEAR ROUND WINNER_TEAM LOSER_TEAM WINNER_GOALS LOSER_GOALS
do
  WINNER_TEAM_ID=$($PSQL "SELECT team_id FROM teams WHERE name='$WINNER_TEAM'")
  LOSER_TEAM_ID=$($PSQL "SELECT team_id FROM teams WHERE name='$LOSER_TEAM'")

  if [[ $WINNER_TEAM != 'winner' ]]
  then
    echo $($PSQL "INSERT INTO games(year, round, winner_id, opponent_id, winner_goals, opponent_goals) VALUES($YEAR, '$ROUND', $WINNER_TEAM_ID, $LOSER_TEAM_ID, $WINNER_GOALS, $LOSER_GOALS)")
  fi
done


