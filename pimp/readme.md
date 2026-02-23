# Pimping
A simple resource that allows the player to make money from chauffeuring girls around

Join our [Discord](https://discord.gg/mdFwR4HPHu) for support and more! 

## Setup
This resource is plug and play for ESX, if using QBCore, go into framework.lua and set `UseESX` to false

## Configuration
The configuration can be found in library.lua

## Usage
/pimp - start pimping (you will start with the maximum amount of girls available for your level)

/pimp_end - stop pimping

/pimp_stats - view your stats

## Random Events
There are two random events included
	1. Client is causing issues, they might not want to pay, or might've hit the girl.
	   You must beat up or kill the client and you will get a bonus

	2. Rivals will follow the girl and wait for you, and attack with weapons
	   You must kill them to get a bonus

Random events can be configured in `library.lua`

## Reputation
Reputation is included with pimping, and allows players with higher reputation to gain more money and have more girls.
Take a look at the `RepLevels` in library.lua for configuration.

There are two ways to use reputation, using "Skills", or using the pimping resource itself
Skills provides a GUI, and is more advanced, this is recommended.
To use skills, simply set UseSkills to true in library.lua