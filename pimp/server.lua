function AlertPlayer(player, text) --Change this if your chat is different or you have a notification system
    TriggerClientEvent('chatMessage', player, '', { 255, 255, 255 }, text)
end

local LastPayments = {}

local function ValidatePayment(source, coords, customers)
    if not source or not coords then return false end
    
    -- Rate limiting
    local lastPay = LastPayments[source]
    if lastPay and (os.time() - lastPay.timestamp) < 10 then
        return false
    end
    
    -- Distance verification
    local playerPed = GetPlayerPed(source)
    local playerCoords = GetEntityCoords(playerPed)
    if #(playerCoords - coords) > 100.0 then
        return false
    end
    
    return true
end

RegisterNetEvent("Pimping:Pay")
AddEventHandler("Pimping:Pay", function(coords, customers)
    local source = source
    
    if not ValidatePayment(source, coords, customers) then
        -- Log potential exploitation attempt
        print("Warning! Player "..source.." is getting paid too much from pimping.")
        return
    end

    local multiplier = GetReputationStats(GetLevel(source)).payMultiplier

    local bonus = math.min(Bonus * customers, BonusCap)
    local basePay = math.random(PayMin, PayMax)
    local increasedPay = basePay * multiplier
    local finalAmount = increasedPay + bonus
    
    LastPayments[source] = {
        coords = coords,
        timestamp = os.time(),
        amount = finalAmount
    }

    AlertPlayer(source, string.format(PaymentAlert, basePay, (increasedPay-basePay), bonus, finalAmount))    
    GivePlayerCash(source, finalAmount)
    AddRep(source, RepPerMission)
end)

--Reputation
local StoredRepJSON = LoadResourceFile(GetCurrentResourceName(), "reputation")
local StoredRep = json.decode(StoredRepJSON) or {}

local ReputationLog = {}
function AddRep(player, amount)
    local LastHourReputation = 0
    for k,v in pairs(ReputationLog) do
        if v.player == player and (os.time()-v.time) < 3600 then
            LastHourReputation = LastHourReputation + v.rep
        end
    end

    if LastHourReputation < MaxRepPerHour then
        table.insert(ReputationLog, {
            player = player,
            time = os.time(),
            rep = amount
        })

        local char = GetCharacterIdentifier(player)
        if UseSkills then
            TriggerEvent("Skills:Increment", char, SkillName, amount, SubskillName or nil)

            if amount > 0 then
            	AlertPlayer(player, string.format(SkillIncreaseAlert, (SubskillName or SkillName), amount))
            else
            	AlertPlayer(player, string.format(SkillDecreaseAlert, (SubskillName or SkillName), amount))
            end
        else
            if StoredRep[char] == nil then
                StoredRep[char] = 0
            end
            StoredRep[char] = StoredRep[char] + amount
            SaveResourceFile(GetCurrentResourceName(), "reputation", json.encode(StoredRep))

            if amount > 0 then
            	AlertPlayer(player, string.format(SkillIncreaseAlert, "Pimping skill", amount))
            else
            	AlertPlayer(player, string.format(SkillDecreaseAlert, "Pimping skill", amount))
            end
        end

        TriggerClientEvent("Pimping:UpdateReputation", player, GetLevel(player))
    end
end

function GetLevel(player)
    local level = 1
    local char = GetCharacterIdentifier(player)

    if UseSkills then
        level = exports['skills']:GetLevel(char, SkillName, SubskillName or nil)
    else
        if StoredRep[char] == nil then
            StoredRep[char] = 0
        end

        level = math.floor(StoredRep[char]/RepPerLevel) or 0
    end

    return level
end

RegisterServerEvent("Pimping:PullReputation")
AddEventHandler("Pimping:PullReputation", function()
    TriggerClientEvent("Pimping:UpdateReputation", source, GetLevel(source))
end)

RegisterServerEvent("Pimping:AddReputation")
AddEventHandler("Pimping:AddReputation", function(amount)
    AddRep(source, amount)
end)

RegisterCommand("pimp_stats", function(s,a,c)
    local level = GetLevel(s)
    local stats = GetReputationStats(level)

    AlertPlayer(s, string.format(StatsAlert, level, stats.name, stats.payMultiplier, stats.girls))
end)