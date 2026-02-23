local SkillLevel = 0
RegisterNetEvent("Pimping:UpdateReputation")
AddEventHandler("Pimping:UpdateReputation", function(level)
	SkillLevel = level
end)

TriggerServerEvent("Pimping:PullReputation")

RegisterNetEvent(RepPullEvent)
AddEventHandler(RepPullEvent, function()
	Wait(100) 
	TriggerServerEvent("Pimping:PullReputation")
end)

local IsPimping = false

function SpawnPedInArea(model)
	local hash = GetHashKey(model)

	RequestModel(hash)
	while not HasModelLoaded(hash) do Citizen.Wait(0) end
	local radius = MaxSpawnRadius
	local spawn
	
	local trials = 0 
	while true do
		Citizen.Wait(0)
		local flag = 1
		if trials > 150 then
			flag = 16
		end
		local x,y,z = table.unpack(GetEntityCoords(PlayerPedId()))
		x = x + math.random((radius*-1), radius)
		y = y + math.random((radius*-1), radius)
		local ret, pos = GetSafeCoordForPed(x,y,z, 0, flag)

		trials = trials + 1

		if ret then spawn = pos break end
	end

	local _, _, h = GetClosestVehicleNodeWithHeading(spawn.x, spawn.y, spawn.z, 1, 3.0, 0) 
	h = h or 0
	h = h + 90.0

	local ped = CreatePed(4, hash, spawn.x, spawn.y, spawn.z, h, 1, 1)
	
	SetEntityHeading(ped, h)
	
	SetEntityAsMissionEntity(ped, 1,1)

	return ped
end

function PayPlayer(customers)
	TriggerServerEvent("Pimping:Pay", GetEntityCoords(PlayerPedId()), customers)
end

function SetPed(ped)
	SetBlockingOfNonTemporaryEvents(ped, true)
	SetPedMaxHealth(ped, 500.0)
	SetEntityMaxHealth(ped, 500.0)
	SetEntityHealth(ped, 500.0)
end

function GetInCarSmoothly(ped)
	local x,y,z = table.unpack(GetOffsetFromEntityInWorldCoords(GetVehiclePedIsIn(PlayerPedId()), 2.5, 0.0, 0.0))
	TaskFollowNavMeshToCoord(ped, x,y,z, 1.0, -1, 0, 1, 0)
	TaskEnterVehicle(ped, GetVehiclePedIsIn(PlayerPedId()), 5000, 0, 1.0, 1, 0)
end

function SetBlipName(blip, name)
    BeginTextCommandSetBlipName("STRING")
    AddTextComponentString(name)
    EndTextCommandSetBlipName(blip)
end

function SpawnHostilePed(model, coordinates)
	RequestModel(GetHashKey(model))
	while not HasModelLoaded(GetHashKey(model)) do
	    Wait(1)
	end

	local ped = CreatePed(4, GetHashKey(model), coordinates.x, coordinates.y, coordinates.z, 0, false, true)

    SetPedCanSwitchWeapon(ped, true)

    SetPedConfigFlag(ped, 24, true)
	SetPedConfigFlag(ped, 226, true)

    SetPedAlertness(ped, 3)
    SetPedSeeingRange(ped, 250.0)
    SetPedAccuracy(ped, math.random(50,75))
    SetEntityInvincible(ped, false)
    SetEntityVisible(ped, true)
    SetEntityAsMissionEntity(ped, 1, 1)

    GiveWeaponToPed(ped, GetHashKey(RivalWeapons[math.random(1, #RivalWeapons)]), 255, false, false)

    SetPedDropsWeaponsWhenDead(ped, false)
    SetPedFleeAttributes(ped, 0, false)    
    SetPedRelationshipGroupHash(ped, GetHashKey("PIMPING_RIVALS"))    
    SetEntityAsMissionEntity(ped, 1,1)

    return ped
end

function ProstituteThread(instant)
	Citizen.CreateThread(function()
		local timeoutofvehicle = 0
		local customercount = 0
		local state = 0
		local model = ProstituteModels[math.random(1,#ProstituteModels)]
		local ped = SpawnPedInArea(model)
		local name = ProstituteNames[math.random(1, #ProstituteNames)]
		local icon = ProstituteContacts[math.random(1, #ProstituteContacts)]
		local customer
		local customerblip

		SetPedRelationshipGroupHash(ped, GetHashKey("PIMPING_GIRL"))
		SetPed(ped)

		if not instant then
			Citizen.Wait(math.random(5000, 120000))	
		end

		TextMessage(icon, name, TextCategory, InitialPickup[math.random(1, #InitialPickup)], true)
		
		local pedblip = AddBlipForEntity(ped)
		SetBlipName(pedblip, "Prostitute")
		SetBlipColour(pedblip, 3)

		while true do
			Citizen.Wait(0)
			local EndJob = false
			if (not IsPimping) or IsPlayerDead(PlayerId()) then
				EndJob = true
			end

			if IsPedInAnyVehicle(PlayerPedId(), false) then
				timeoutofvehicle = 0
				if state == 0 then
					local pickupradius = 6.0
					if IsControlPressed(0, 38) then pickupradius = 20.0 end
					if (#(GetEntityCoords(PlayerPedId()) - GetEntityCoords(ped)) < pickupradius) and (GetEntitySpeed(PlayerPedId()) < 0.1) and (GetPedInVehicleSeat(GetVehiclePedIsIn(PlayerPedId(), true), 0) == 0)  then
						GetInCarSmoothly(ped)
						Citizen.Wait(3000)
						if customer ~= nil then
							RemoveBlip(customerblip)
							TaskWanderStandard(customer, 10.0, 10.0)
							SetEntityAsNoLongerNeeded(customer)
						end

						while not IsPedInAnyVehicle(ped, true) do Citizen.Wait(0) end
						if UseOutfitGeneration then
							customer = SpawnPedInArea("mp_m_freemode_01")
							TriggerEvent("Outfits:Generate", customer)
						else
							customer = SpawnPedInArea(CustomerModels[math.random(1,#CustomerModels)])
						end
						customerblip = AddBlipForEntity(customer)
						SetPed(customer)
						SetBlipColour(customerblip, 2)
						SetBlipName(customerblip, "Customer")
						TextMessage(icon, name, TextCategory, CustomerReady[math.random(1, #PickMeUp)], true)
						state = 1
					end
				elseif state == 1 then
					if not IsPedInAnyVehicle(ped, true) then
						GetInCarSmoothly(ped)
					else
						if (#(GetEntityCoords(ped) - GetEntityCoords(customer)) < 15.0) and (GetEntitySpeed(PlayerPedId()) < 0.1) then
							TaskLeaveVehicle(ped, GetVehiclePedIsIn(ped), 0)
							local x,y,z = table.unpack(GetOffsetFromEntityInWorldCoords(customer, 1.25, 0.0, 1.0))
							TaskGoToCoordAnyMeans(ped, x,y,z, 1.0, 0, 0, 786603, 0xbf800000)

							Citizen.Wait(1500)
							if IsPedInAnyVehicle(ped, true) then
								TaskLeaveVehicle(ped, GetVehiclePedIsIn(ped), 16)
							end

							TextMessage(icon, name, TextCategory, GoAway[math.random(1, #PickMeUp)], true)
							SetBlipDisplay(pedblip, 0)
							SetBlipDisplay(customerblip, 0)
							state = 2
						end
					end
				elseif state == 2 then
					Citizen.Wait(math.random(40000,120000))
					SetBlipDisplay(pedblip, 2)
					state = 0

					if math.random(1,10000) < (IssueChance * 100) then
						TextMessage(icon, name, TextCategory, Issues[math.random(1, #Issues)], true)
						SetBlipDisplay(customerblip, 2)
						SetBlipColour(customerblip, 1)
						state = 3
					elseif math.random(1,10000) < (RivalChance * 100) then
						TextMessage(icon, name, TextCategory, Rivals[math.random(1, #Rivals)], true)
						SetBlipDisplay(customerblip, 2)
						SetBlipColour(customerblip, 1)
						state = 4
					else
						TextMessage(icon, name, TextCategory, PickMeUp[math.random(1, #PickMeUp)], true)
						PayPlayer(customercount)

						customercount = customercount + 1
						state = 0
					end
				elseif state == 3 then
					Citizen.Wait(math.random(10000,30000))
					TaskSmartFleePed(customer, PlayerPedId(), -1, -1, 0, 0)

					while #(GetEntityCoords(customer)-GetEntityCoords(PlayerPedId())) < 75.0 do
						if GetEntityHealth(customer) < 100 then
							break
						end
					end

					if GetEntityHealth(customer) < 100 then
						TextMessage(icon, name, TextCategory, IssueSuccess[math.random(1, #IssueSuccess)], true)
	                    TriggerServerEvent("Pimping:AddReputation", IssueSuccessBonus)
					else
						TextMessage(icon, name, TextCategory, IssueFail[math.random(1, #IssueFail)], true)
						TriggerServerEvent("Pimping:AddReputation", IssueFailPenalty)
						customercount = 0
					end

					state = 0
				elseif state == 4 then
					local coords = GetEntityCoords(customer)
					while (#(GetEntityCoords(PlayerPedId()) - coords) > 250.0) do Citizen.Wait(0) end
					local rival = SpawnHostilePed(RivalModels[math.random(1, #RivalModels)], coords)
	            	local backup = SpawnHostilePed(RivalModels[math.random(1, #RivalModels)], coords)
	            	local startTime = GetGameTimer()

	            	Citizen.Wait(1000)

	            	local targeted = false
	            	while (#(GetEntityCoords(PlayerPedId()) - GetEntityCoords(rival)) > 150.0) do
	            		Citizen.Wait(0)

	            		if ((GetGameTimer() - startTime) > RivalTimeout) then
	            			break
	            		end
	            	end

	                while true do
	                    Wait(1000)
	                    local rivalDistance = #(GetEntityCoords(PlayerPedId()) - GetEntityCoords(rival))
	                    if not targeted and (rivalDistance < 50.0) then
	                    	targeted = true
	                    	TaskCombatPed(rival, PlayerPedId(), 0, 16)
	                    	TaskCombatPed(backup, PlayerPedId(), 0, 16)
	                    end

	                    if IsEntityDead(rival) and IsEntityDead(backup) then
	                    	TextMessage(icon, name, TextCategory, IssueSuccess[math.random(1, #IssueSuccess)], true)
	                        TriggerServerEvent("Pimping:AddReputation", RivalKillBonus)
	                        break
	                    elseif ((GetGameTimer() - startTime) > RivalTimeout) or (rivalDistance > 150.0) then -- 5 minute timeout
	                    	TextMessage(icon, name, TextCategory, IssueFail[math.random(1, #IssueFail)], true)
	                        TriggerServerEvent("Pimping:AddReputation", RivalSurvivalPenalty)
	                        break
	                    end
	                end

	                SetEntityAsNoLongerNeeded(rival)
	                SetEntityAsNoLongerNeeded(backup)

					state = 0
				end
			else
				if timeoutofvehicle < 1 then
					TextMessage("CHAR_ARTHUR", "Pimping", "Vehicle", VehicleTimer[math.random(1, #VehicleTimer)], true)
				end

				if timeoutofvehicle > 120 then
					IsPimping = true
				end
				timeoutofvehicle = timeoutofvehicle + 1
				Citizen.Wait(1000)
			end

			if EndJob then
				RemoveBlip(pedblip)
				RemoveBlip(customerblip)
				TaskWanderStandard(ped, 10.0, 10.0)
				Citizen.Wait(10000)
				SetPedAsNoLongerNeeded(ped)

				return
			end
		end
	end)
end

function StartPimping(girls)
	if not IsPimping then
		IsPimping = true

		SetRelationshipBetweenGroups(0, GetHashKey("PLAYER"), GetHashKey("PIMPING_GIRL"))
		SetRelationshipBetweenGroups(0, GetHashKey("PIMPING_GIRL"), GetHashKey("PLAYER"))
		for i=1,girls do
			ProstituteThread((i==1))
		end

		AlertPlayer("Pimping started!")
		AlertPlayer("/pimp_stats - view your statistics")
		AlertPlayer("/pimp_end - stop pimping")
	end
end

function AlertPlayer(text) --Change this if your chat is different or you have a notification system
    TriggerEvent('chatMessage', '', { 255, 255, 255 }, text)
end

function TextMessage(NotiPic, SenderName, Subject, MessageText, PlaySound)
	RequestStreamedTextureDict(NotiPic,1)
	while not HasStreamedTextureDictLoaded(NotiPic)  do
		Wait(1)
	end

   	BeginTextCommandThefeedPost("STRING")
   	AddTextComponentString(MessageText)
    ThefeedSetNextPostBackgroundColor(140)
    EndTextCommandThefeedPostMessagetext(NotiPic, NotiPic, true, 4, SenderName, Subject, MessageText)

	if PlaySound then
		PlaySoundFrontend(GetSoundId(), "Text_Arrive_Tone", "Phone_SoundSet_Default", true)
	end
end

RegisterNetEvent("Pimping:Start") --for other resources
AddEventHandler("Pimping:Start", function(girls)
	girls = girls or 2
	StartPimping(girls)
end)

RegisterCommand('pimp', function()
	local girls = GetReputationStats(SkillLevel).girls or 2
	StartPimping(girls)
end)

RegisterCommand('pimp_end', function()
	IsPimping = false
end)

RegisterCommand('stoppimping', function()
	IsPimping = false
end)