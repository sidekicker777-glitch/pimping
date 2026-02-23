local UseESX = true

if UseESX then  
    ESX = nil

    Citizen.CreateThread(function()
        while ESX == nil do
            if GetResourceState('es_extended') == "started" and exports['es_extended']['getSharedObject'] ~= nil then
                ESX = exports['es_extended']:getSharedObject()
            else
                TriggerEvent('esx:getSharedObject', function(obj) ESX = obj end) --remove this line if using the newest version of ESX.
            end
            
            Citizen.Wait(0)
        end
    end)

    function GetCharacterIdentifier(id)
        if ESX ~= nil then
            local p = ESX.GetPlayerFromId(id) or ESX.GetPlayerFromIdentifier(id)
            if p ~= nil then
              local esxID = p.identifier
              if esxID ~= nil and id ~= "" then return esxID end
            end
        end
        return 'none'
    end

    function GivePlayerCash(id, amount)
        if ESX ~= nil then
            local p = ESX.GetPlayerFromId(id) or ESX.GetPlayerFromIdentifier(id)
            if p ~= nil then
              p.addMoney(amount)
              return true
            end
        end
        return false
    end
else
    --QBCore
    function GetCharacterIdentifier(id)
        local QBCore = exports['qb-core']:GetCoreObject()
        if QBCore ~= nil then
            local pData = QBCore.Functions.GetPlayer(id)
            if pData ~= nil then
              local QBID = ''..pData.PlayerData.citizenid
              if QBID ~= nil and id ~= "" then return QBID end
            end
        end
        return 'none'
    end

    function GivePlayerCash(id, amount)
        local QBCore = exports['qb-core']:GetCoreObject()
        if QBCore ~= nil then
            local pData = QBCore.Functions.GetPlayer(id)
            pData.Functions.AddMoney('cash', amount, 'gangs')
        end
    end
end

--[[
Standalone/Testing

function GetCharacterIdentifier(id)
    return 'none'
end

function GivePlayerCash(id, amount)
    return true
end
]]