# Bounty Hunter Datapack
This datapack is a bounty hunting minigame for Minecraft 1.20.1.
Every few minutes, a different target (player) is chosen to hold the bounty. Killing the target player awards you points.

## Video using it (link)
<p align="center"><a href="https://www.youtube.com/watch?v=WuakQsde5mU" align="center"><img width="720" height="404" alt="hq720" src="https://github.com/user-attachments/assets/877e71c0-0bf4-491b-a9de-116ee8fe50a1" /></a></p>

## Features

 - Lobby area for before the minigame
 - Control book so the user doesn't have to type commands manually
 - Point tracking system
 - Selecting a bounty target on a timer

<p align="center"><img width="3456" height="2102" alt="2026-12-06_01 42 59" src="https://github.com/user-attachments/assets/7a9c9285-96c2-406f-916f-f8330b2d79c1" /></p>
<p align="center">The lobby</p>
<br>

<p align="center"><img width="738" height="902" alt="Screenshot 2026-12-06 at 3 44 29 AM" src="https://github.com/user-attachments/assets/e5026fd5-6c76-4678-9a8b-368937b1af12" /></p>
<p align="center">The control book</p>

## Architecture
Minecraft 1.20.1 datapacks are quite different from traditional modding and programming. The datapack system wasn't designed to act like a programming language, so you have to make creative use of various features.
Some of the features I used:
 - Scoreboards: Meant for keeping track of ingame statistics or scores in minigames, but can be used to store numbers for other uses such as state variables. Scoreboards are also they only way to do math and represent constants, there are no literals or math operators.
 - NBT Data modification: Minecraft entities store their data as NBT (named binary tags), which can be accessed and (sometimes) modified. I used this to teleport players to coordinates given by certain scoreboard variables, since this datapack format didn't support actual variables, but scoreboard entries could be written into entity NBT tags, and players can be teleported to entities.
 - Target Selectors: used to filter Minecraft entities based on ingame statistics like kill count. I used these to make the point system.

[MCStacker.net](https://MCStacker.net) was used to format the NBT data for things like the ingame control book, which is basically a bunch of text which executes .mcfunction files on click.
