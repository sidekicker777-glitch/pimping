UseOutfitGeneration = false --outfits resource required
UseSkills = false --skills resource required (https://avalanche.tebex.io/package/4853935)

SkillName = "charisma"
SubskillName = "charm" --If you don't want to use a subskill, delete this line

MaxSpawnRadius = 350.0 --How far away from the player peds can spawn

RepPerMission = 200 --How much rep the player gets from a successful job (does not multiply)
RepPerLevel = 25000 --How much reputation is in each level (when not using skills)
MaxRepPerHour = 15000 --Hard cap for reputation per hour
RepPullEvent = "playerSpawned" --Change this if you have an event when you switch characters

RepLevels = {
    {name = "Amateur", minLevel = 0, payMultiplier = 1.0, girls = 2},
    {name = "Known Player", minLevel = 10, payMultiplier = 1.2, girls = 3},
    {name = "Street Boss", minLevel = 25, payMultiplier = 1.5, girls = 4},
    {name = "Territory Owner", minLevel = 50, payMultiplier = 1.8, girls = 5},
    {name = "Kingpin", minLevel = 100, payMultiplier = 2.0, girls = 5}
}

Bonus = 20 --For each success in a row (this is reset if you fail)
BonusCap = 300 --Max amount that can be given as a bonus (with a bonus of 20, it will take 15 successions to reach a cap of 300)
PayMin, PayMax = 200, 500 --Minimum and maximum the player is paid for each job

IssueChance = 1 --Percent Chance
IssueSuccessBonus = 750 --XP bonus for dealing with issue
IssueFailPenalty = -500 --Penalty for failing

RivalChance = 1 --Percent Chance
RivalWeapons = {"WEAPON_PISTOL", "WEAPON_KNIFE", "WEAPON_BAT", "WEAPON_SWITCHBLADE", "WEAPON_KNUCKLE"}
RivalModels = {"g_m_y_ballasout_01", "g_m_y_ballaeast_01", "g_m_y_ballaorig_01"}
RivalKillBonus = 5000 --XP bonus for killing rivals
RivalSurvivalPenalty = -1000 --Penalty for rivals getting away
RivalTimeout = 300000 --Time you have to kill rivals before you fail (in milliseconds)

ProstituteModels = {"s_f_y_hooker_01", "s_f_y_hooker_02", "s_f_y_hooker_03"}
ProstituteNames = {"Cinnamon", "Nikki", "Fufu", "Sugar", "Donut", "Crystal", "Tiffany", "Brandy", "Cherry", "Kitty", "Star", "Diamond", "Coco", "Candy", "Destiny", "Luna", "Ruby", "Angel", "Jade", "Peach", "Rosie", "Storm", "Mercedes", "Trinity", "Phoenix", "Raven", "Sparkle", "Sapphire", "Paradise", "Venus", "Bambi", "Honey", "Ginger", "Sky", "Autumn", "Summer", "Rain", "Chanel", "Paris", "London", "Miami", "Lexus", "Porsche", "Bentley", "Blaze", "Misty", "Jasmine", "Violet", "Rose", "Lily", "Daisy", "Shadow"}
ProstituteContacts = {"CHAR_STRIPPER_CHASTITY", "CHAR_STRIPPER_CHEETAH", "CHAR_STRIPPER_FUFU", "CHAR_STRIPPER_INFERNUS", "CHAR_STRIPPER_JULIET", "CHAR_STRIPPER_NIKKI", "CHAR_STRIPPER_PEACH", "CHAR_STRIPPER_SAPPHIRE"}
CustomerModels = {"a_m_m_indian_01", "a_m_m_polynesian_01", "a_m_y_business_03", "a_m_m_afriamer_01", "a_m_m_bevhills_01", "a_m_m_eastsa_01", "a_m_m_salton_03", "a_m_o_ktown_01"}

PaymentAlert = "You have been given a cut of $%d, plus a reputation bonus of $%d, and a loyalty bonus of $%d [$%d total]"
SkillIncreaseAlert = "%s increased by %dxp"
SkillDecreaseAlert = "%s decreased %dxp"
StatsAlert = "You are a level %d %s with a pay multiplier of %.2fx and have %d girls working for you"

TextCategory = "Work"

InitialPickup = {
	"Come pick me up!",
	"I'm waiting for you",
	"I'm standing outside",
	"Need some protection, come get me",
    "Don't keep me waiting",
    "Over here, quick!",
    "Ready when you are!",
}

PickMeUp = {
	"That was fast! Come pick me up!",
	"We're all done, ready for you",
	"Waiting for you, just finished.",
	"Finished with him. I'm standing outside",
    "All wrapped up! Come get me!",
    "Job's done, ready for pickup",
    "That's taken care of. I'm outside",
    "Just finished here. Come on by",
    "Wrapped it up quick. Coming?",
    "All set here, need a ride",
}

CustomerReady = {
	"Got a guy waiting",
	"I have a customer ready",
	"Head over to the customer",
	"I have one ready, go to him",
    "Found a customer",
    "Got another one waiting",
    "Got one lined up",
}

GoAway = {
	"Drive around for a bit and come back",
	"I might be a while with him",
	"I'll text you when I need you",
	"Thanks for the ride, don't go too far",
	"We'll finish sooner or later",
    "This might take some time",
    "Go grab a coffee, I'll let you know",
    "Take five, I'll message you",
    "Hang around the area, I'll call",
    "I'll ping you when we're done",
    "Keep the engine warm, be back soon"
} 

Issues = {
	"This guy doesn't want to pay. Come and fix this.",
	"The guy hit me. Can you teach him a lesson?",
    "Customer's getting rough. Come quick.",
    "We've got a problem here. Handle this.",
    "Client's causing trouble. Need support.",
    "Things got messy. Need your help here.",
    "Situation's bad. Come show him how we work.",
    "Got a difficult one. Need you to explain things."
}

Rivals = {
	"A rival is trying to take over my corner!",
	"Someone's threatening my business, help!",
	"Got some competition causing trouble.",
    "Someone's trying to steal my clients!",
    "Need help, rival's pushing into my area",
    "Got unwanted competition here, hurry!",
    "They're trying to take over, get here quick!"
}

IssueFail = {
    "Useless! I'm paying you for nothing!",
    "What am I wasting money on you for?",
    "Can't believe they got away. Some help you are!",
    "This is what I'm paying for? Really?",
    "All that money for nothing!"
}

IssueSuccess = {
    "Now that's what I'm talking about!",
    "Perfect work! Your cut just went up!",
    "That's how it's done! You earned extra!",
    "Great job! I'll make it worth your while!",
    "Exactly what I needed! You deserve more!"
}

VehicleTimer = {
	"You have two minutes to get in a vehicle before pimping ends!",
    "Two minute warning! Get in a vehicle now!",
    "Clock's ticking! Two minutes to get in a vehicle!",
    "Find a ride in two minutes or pimping stops!",
}

function GetReputationStats(level)
    for i = #RepLevels, 1, -1 do
        if level >= RepLevels[i].minLevel then
            return RepLevels[i]
        end
    end

    return RepLevels[1]
end