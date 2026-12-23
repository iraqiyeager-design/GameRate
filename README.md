gamerate

project overview
gamerate is a flutter application that allows users
to explore video games, view game information,
and submit ratings.

main features

browse a collection of video games.
view game details and cover images.
rate games from 1 to 5 stars.
view personal game ratings.
save and retrieve ratings using firebase.
search real video game deals using cheapshark api.

technologies used

flutter
dart
firebase realtime database
firebase core
http package
cheapshark api

database
firebase realtime database is used to store and
retrieve user ratings, game averages, and vote counts.

api integration
cheapshark api is used to search real pc games
and retrieve their available prices and thumbnails

object oriented programming

the application uses classes such as:

gamerateapp
homescreen
gamecard
gamedetailsscreen
myratingsscreen
databaseservice
apiservice
gamedealsscreen
these classes organize the interface, application
logic, database operations, and api requests.

implementation trace notes

local game information is stored in dart collections.
firebase handles rating storage and retrieval.
cheapshark provides real external game data.
flutter widgets handle navigation and user interaction.