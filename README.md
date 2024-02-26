# InfoProcTeam08

## Team Profile
Our group is focused on using the DE10-Lite boards as controllers for a multiplayer video game. The game will be multiplayer with 2 or more WLAN clients. We will work to create a network which implements the game, interprets the controllers' inputs and stores important metrics in a database.

## Role Allocation
- __Josh__ - Game development & integration for EC2
- __Dhyey__ -
- __Jay__ -
- __Adam__ -
- __Ziean__ -
- __Arav__ -

### Game Description
The game has the player control a marble on a floating platform where the objective is to roll into other players and knock them off. The game ends when only one player remains - the winner. The gyroscope angle of the onboard ADXL345 is used to determine the force and direction to impart on the players' marble. After successful abstraction, the game will be expanded to offer power-ups and have the platform shrink over time to limit match duration and add stress. New clients can join on the restart phase of a match. Clients can join as a new player, or a returning one with a username, high score and K/D.

### Network Description
The game will be hosted on the AWS EC2 instance and distributed to connected clients. PCs will buffer the input data from the DE10-Lite, receive score data for the dev-board display and run the web game. The DE10-Lite's are the end nodes which generate the controller data and display scores. Finally, a database will be used in conjunction with the EC2 instance to store metrics on returning player's names, their high scores and K/D.
