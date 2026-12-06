-- discord.gg/syncrypt

do
local _clientState = { Dead = false, Owner = false, Premium = false }
-- The loader passes its session context; Owner and Premium are the backend's signed claims.
local _context = ...
local _activeRun = shared._barrageGameRun

if type(_activeRun) == "table" and _activeRun.Active then
	return
end

local _gameRun = { Active = true, StartedAt = os.clock() }

shared._barrageGameRun = _gameRun
task.delay(30, function()
	if shared._barrageGameRun == _gameRun and shared._barrageGameReady ~= true then
		_gameRun.Active = false
		shared._barrageGameRun = nil
	end
end)
pcall(function()
	local authenticationGui = game:GetService("CoreGui"):FindFirstChild("BARRAGEKeySystem")

	if authenticationGui then
		authenticationGui:Destroy()
	end
end)
task.wait()
task.wait()

shared._barrageClientState = _clientState

local _lp = game:GetService("Players").LocalPlayer

if type(_context) == "table" and _context.version == 2 then
	if _context.owner == true then
		_clientState.Owner = true
	end

	_clientState.Premium = _context.premium == true
end

shared._barrageWebhook = shared._barrageWebhook or "https://barrage.cc"
shared._barrageUID = _lp.UserId

if type(shared._barrageRequest) ~= "function" then
	local _requestFns = {}

	local function _addRequest(fn)
		if type(fn) ~= "function" then
			return
		end

		for _, existing in ipairs(_requestFns) do
			if existing == fn then
				return
			end
		end

		_requestFns[#_requestFns + 1] = fn
	end

	_addRequest(type(syn) == "table" and syn.request)
	_addRequest(type(http) == "table" and http.request)
	_addRequest(type(fluxus) == "table" and fluxus.request)
	_addRequest(request)
	_addRequest(http_request)

	local _requestPrimary

	-- Executors may rewrite the table they are given (Xeno base64-encodes Body in place),
	-- so each call gets a fresh copy.
	local function _copyOptions(options)
		local copy = {}

		for key, value in next, options do
			copy[key] = value
		end

		if type(options.Headers) == "table" then
			local headers = {}

			for key, value in next, options.Headers do
				headers[key] = value
			end

			copy.Headers = headers
		end

		return copy
	end
	local function _normalize(response)
			-- Some executors (Real) return the error text as a bare string instead of a response.
			if type(response) ~= "table" then
				return nil
			end

			local body = response.Body or response.body or response.ResponseBody or response.responseBody or ""
			local status = tonumber(response.StatusCode or response.Status or response.status_code or response.statusCode)
			local failed = response.Success == false or response.success == false
			local succeeded = response.Success == true or response.success == true

			if not status or status == 0 and succeeded then
				status = failed and 0 or 200
			end

			return {
				Body = type(body) == "string" and body or tostring(body or ""),
				Headers = response.Headers or response.headers or {},
				StatusCode = status,
				StatusMessage = response.StatusMessage or response.statusMessage or response.Message or response.message or "",
				Success = status >= 200 and status < 300,
			}
	end

	shared._barrageRequest = function(options)
		if type(options) ~= "table" then
			return nil, "invalid options"
		end

		local lastError = "request unavailable"

		if _requestPrimary then
			local ok, response = pcall(_requestPrimary, _copyOptions(options))
			local normalized = ok and _normalize(response)

			if normalized then
				return normalized
			end

			lastError = ok and "invalid response" or tostring(response)
			_requestPrimary = nil
		end

		for _, fn in ipairs(_requestFns) do
			local ok, response = pcall(fn, _copyOptions(options))
			local normalized = ok and _normalize(response)

			if normalized then
				_requestPrimary = fn

				return normalized
			end

			lastError = ok and "invalid response" or tostring(response)
		end

		return nil, lastError
	end
end
end


local function geniter(f, s, c)
	if type(f) ~= "function" then
		local mt = getmetatable(f)

		if type(mt) == "table" and mt.__iter then
			f, s, c = mt.__iter(f)
		elseif type(f) == "table" then
			f, s, c = next, f, nil
		end
	end

	return function()
		local r = table.pack(f(s, c))

		if r[1] == nil then
			return false
		end

		c = r[1]

		return true, table.unpack(r, 1, r.n)
	end
end

local v4 = ...
local _barrageClientState = shared._barrageClientState

if type(_barrageClientState) ~= "table" or _barrageClientState.Dead or v4 == nil and (type(shared._barrageUILibrary) ~= "table" or shared._barrageUILibrary._destroyed) then
	shared._barrageEmbedded = true
	pcall(function()
		loadstring(game:HttpGet("https://barrage.cc/loader"))()
	end)
	shared._barrageEmbedded = nil
	_barrageClientState = shared._barrageClientState
end

if type(_barrageClientState) ~= "table" or _barrageClientState.Dead then
	return
end

local Players = game:GetService("Players")
local UserInputService = game:GetService("UserInputService")
local VirtualUser = game:GetService("VirtualUser")
local RunService = game:GetService("RunService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local HttpService = game:GetService("HttpService")
local TweenService = game:GetService("TweenService")
local LocalPlayer, t1, t2, v16, t3, t4, t5, t6, t7, t8
local t9, t10, t11, t12, t13, t14, t15, t16, v31, t17
local t18, t19, v35, v36

do
	local CollectionService = game:GetService("CollectionService")

	LocalPlayer = Players.LocalPlayer
	game:GetService("TeleportService")

	if type(shared._barrageToiletTowerDefenseShutdown) == "function" then
		pcall(shared._barrageToiletTowerDefenseShutdown)
	end

	shared._barrageToiletTowerDefenseShutdown = nil
	t1 = {}
	t2 = {
		DeployDelay = {
			0,
			10
		},
		UpgradeDelay = {
			0,
			10
		},
		TargetDelay = {
			0,
			10
		},
		AbilityDelay = {
			0,
			10
		},
		MacroDelay = {
			0,
			10
		},
		AssistDelay = {
			0,
			10
		},
		QueueDelay = {
			0,
			30
		},
		TurkeyDelay = {
			0,
			10
		},
		MapTurkeyDelay = {
			0,
			10
		},
		GiftDelay = {
			0,
			10
		},
		VoteDelay = {
			0,
			15
		},
		SkipDelay = {
			0,
			30
		},
		EndDelay = {
			0,
			30
		},
		SummonDelay = {
			0,
			30
		},
		CodeDelay = {
			0,
			30
		},
		ClaimDelay = {
			0,
			30
		},
		CrateDelay = {
			0,
			10
		},
		InvSellDelay = {
			0,
			30
		},
		TraitDelay = {
			0,
			10
		},
		RollDelay = {
			0,
			10
		},
		EvoDelay = {
			0,
			10
		},
		EvolveDelay = {
			0,
			10
		},
		BoostDelay = {
			0,
			30
		},
		CrateShopDelay = {
			0,
			30
		},
		QuestDelay = {
			0,
			15
		},
		PassTierDelay = {
			0,
			15
		},
		PassQuestDelay = {
			0,
			15
		},
		EquipDelay = {
			0,
			15
		},
		WalkDelay = {
			0,
			10
		},
		WalkRange = {
			0,
			100
		},
		AutosellDelay = {
			0,
			15
		},
		GameSpeedDelay = {
			0,
			15
		}
	}

	do
		v16 = function(p1, p2)
			local v38 = t2[p1] or {
				0,
				10
			}
			local v39, v40

			if type(p2) == "table" then
				v39 = tonumber(p2.Min) or tonumber(p2[1]) or 0
				v40 = tonumber(p2.Max) or tonumber(p2[2]) or 0
			else
				v39 = tonumber(p2) or 0
				v40 = v39
			end

			local v41 = math.clamp(math.floor(v39 + 0.5), v38[1], v38[2])
			local v42 = math.clamp(math.floor(v40 + 0.5), v38[1], v38[2])

			if v42 < v41 then
				local v43 = v41

				v41 = v42
				v42 = v43
			end

			return {
				Min = v41,
				Max = v42
			}
		end
	end

	t3 = {
		"Front",
		"Center",
		"Last"
	}
	t4 = {
		"25%",
		"50%",
		"75%",
		"100%"
	}

	local t20 = {
		"Easy",
		"Medium",
		"Hard",
		"Nightmare",
		"Abysmal",
		"AstroMode",
		"Endless",
		"Christmas2024Easy",
		"Christmas2024Hard",
		"FutureMode",
		"FutureModeHard"
	}

	t5 = {
		"Easy",
		"Hard"
	}
	t6 = {
		"1x",
		"2x",
		"3x"
	}
	t7 = {
		"Basic",
		"Uncommon",
		"Rare",
		"Epic",
		"Legendary",
		"Mythic",
		"Godly"
	}
	t8 = {
		"REBALANCE",
		"10KCoins",
		"NiceUpdate",
		"ScientistBoost",
		"Parasites"
	}
	t9 = {
		"Daily Login",
		"Playtime Rewards",
		"Level Rewards",
		"VIP Chest",
		"Index Mount",
		"Index XP Boost",
		"Chest Spins",
		"Mail"
	}

	local t21 = {
		["Mute Music"] = {
			"Music",
			false
		},
		["Mute Sound Effects"] = {
			"SoundEffects",
			false
		},
		["Low Graphics"] = {
			"LowGFX",
			true
		},
		["Hide Gift Notifications"] = {
			"GiftedNotifications",
			false
		},
		["Hide Money Notifications"] = {
			"MoneyNotifications",
			false
		},
		["Ability Keybinds"] = {
			"AbilityKeybinds",
			true
		},
		["Arrow Select"] = {
			"ArrowSelect",
			true
		},
		["Show Your Nametag"] = {
			"ShowOwnNametag",
			true
		}
	}

	t10 = {}

	for k in pairs(t21) do
		t10[#t10 + 1] = k
	end

	table.sort(t10)
	t11 = {
		"Ability Actions",
		"Boss In Range",
		"Boss Waves",
		"Enemies In Range",
		"Off",
		"On Cooldown",
		"With Enemies"
	}
	t12 = {
		"Daily Quests",
		"Weekly Quests",
		"Quest Bonus"
	}
	t13 = { "Season Pass Tiers" }
	t14 = { "Season Pass Quests" }

	local t22 = {}

	for i, v in ipairs(t20) do
		t22[i] = tostring(v):gsub("(%l)(%u)", "%1 %2"):gsub("(%d)(%a)", "%1 %2")
	end

	t15 = {
		WalkUnits = {},
		WalkUnitsSeen = {},
		HotbarPreset = "Follow Actions",
		PickSpots = "One",
		HideEmptyAbilitySlots = true,
		HideEmptyDeploySlots = true,
		HideEmptyPlacementSlots = true,
		HideEmptyTargetSlots = true,
		HideEmptyUpgradeSlots = true,
		AutoPlay = false,
		PlayPreset = "Blatant",
		PlayStrategy = "Balanced",
		PlaceMode = "Smart Deploy",
		UseSavedPositions = false,
		DeployActions = {
			"Save For Top Pick",
			"Skip Late Farms"
		},
		SmartDeployPaths = { "Auto (All Paths)" },
		CashReserve = 0,
		DeployDelay = {
			Min = 0,
			Max = 0
		},
		DeployCoverage = 100,
		CoverageQuick = "100%",
		CoveragePreset = "Whole Lane",
		CoverageFrom = "Front",
		EspCoverage = false,
		EspCoverageColor = {
			255,
			0,
			0
		},
		EspCoverageTransparency = 30,
		EspNearBase = false,
		EspNearBaseColor = {
			255,
			170,
			0
		},
		EspNearBaseTransparency = 40,
		SmartDeployPreview = false,
		SmartDeployPreviewTransparency = 50,
		SmartDeployPreviewShow = {
			"Highlight",
			"Text"
		},
		SmartDeployPreviewColor = {
			255,
			0,
			0
		},
		PlacementQueuePreset = "Highlight And Text",
		DeployPreset = "Loadout Order",
		DeployRarities = {},
		DeployRaritiesSeen = {},
		UnitSpacing = 0,
		GridDesign = "Honeycomb",
		CustomPriority = false,
		DeployFill = "Spread",
		TopPickWait = 0,
		TargetPreset = "All Smart",
		AutoTarget = false,
		SmartTargetRules = {
			"Boss In Range: Strongest",
			"Leaking Enemy: First",
			"Last Unit Before Base: First",
			"Flying In Range: Flying Or Soaring",
			"Area Units On Crowds: First",
			"Low Health Swarm: Weakest",
			"Split Bosses Across Units"
		},
		SmartLeakPct = 80,
		SmartSwitchHold = 1500,
		TargetDelay = {
			Min = 0,
			Max = 0
		},
		TargetModesSeen = {},
		AbilityPreset = "With Enemies",
		AutoAbility = false,
		AbilityActions = { "Only With Enemies" },
		AbilityPicks = {},
		AbilityPicksSeen = {},
		AbilityMinEnemies = 1,
		AbilityFromWave = 0,
		AbilityDelay = {
			Min = 0,
			Max = 0
		},
		AutoUpgrade = false,
		UpgradeStrategy = "Balanced",
		UpgradePreset = "Instant",
		UpgradeTiming = "Best Value",
		UpgradeTimingV = 2,
		UpgradeActions = {
			"Farms Early",
			"Skip Late Farm Upgrades"
		},
		FarmUpgradeMode = "Payback",
		FarmsEarlyWave = 10,
		SkipLateFarmWaves = 4,
		UpgradeReserve = 0,
		UpgradeDelay = {
			Min = 0,
			Max = 0
		},
		UpgradePriority = false,
		UpgradeOrderPreset = "Best Value",
		RecordPreset = "Full Strategy",
		MacroRecord = false,
		MacroRecordActions = {
			"Placements",
			"Sells",
			"Targets",
			"Upgrades"
		},
		MacroStopWave = 0,
		RunPreset = "Wave Safe",
		MacroRun = false,
		MacroSelected = "",
		MacroName = "",
		MacroPause = {
			"Auto Play",
			"Auto Sell",
			"Auto Target",
			"Auto Upgrade"
		},
		MacroActions = { "Wait For Recorded Wave" },
		MacroDelay = {
			Min = 0,
			Max = 0
		},
		MacroRetries = 3,
		AssistPreset = "One Tap",
		DeployAssist = false,
		DeployAssistKeybind = "F",
		AssistUnit = "Auto Play's Pick",
		AssistSpot = "Same As Auto Play",
		AssistCount = "1",
		AssistUpgrades = 0,
		AssistReserve = 0,
		AssistDelay = {
			Min = 0,
			Max = 0
		},
		WaveLeave = false,
		WavePreset = "Quick Loop",
		WaveAt = 20,
		AutoQueue = false,
		QueuePreset = "Solo Fast",
		QueueInto = "Lift",
		QueueMaps = {},
		QueueMapsSeen = {},
		LiftDifficulty = "Easy",
		QueueActions = {
			"Empty Lift First",
			"Wait For Lobby Chores"
		},
		QueueDelay = {
			Min = 0,
			Max = 0
		},
		AutoRejoin = false,
		RejoinPreset = "Accept Offers",
		RejoinAction = "Accept",
		HostPreset = "Wait For Alts",
		AltPreset = "Follow",
		PartyRole = "Off",
		PartyAltNames = "",
		AutoInvite = true,
		WaitForAlts = true,
		AltWaitTime = 60,
		PartyHostName = "",
		AutoAccept = true,
		SettingsPreset = "Light",
		GameSettings = false,
		GameSettingPicks = {
			"Hide Money Notifications",
			"Hide Gift Notifications"
		},
		DiffVotePreset = "Highest Picked",
		AutoDifficulty = false,
		DifficultyPicks = table.clone(t22),
		DifficultyPicksSeen = {},
		DifficultyOrder = "Highest",
		VoteDelay = {
			Min = 0,
			Max = 0
		},
		SkipPreset = "Safe",
		AutoSkip = false,
		SkipHoldWhen = {
			"Boss",
			"Health",
			"Leak",
			"Crowd"
		},
		SkipMinHP = 30,
		SkipMaxEnemies = 20,
		SkipLeakAt = 75,
		SkipIntermission = true,
		SkipFromWave = 1,
		SkipUntilWave = 0,
		SkipDelay = {
			Min = 0,
			Max = 0
		},
		SpeedPreset = "Fastest",
		AutoSpeed = false,
		AutoSpeedKeybind = "None",
		MatchSpeed = "3x",
		GameSpeedPreset = "Max Speed",
		AutoGameSpeed = false,
		AutoGameSpeedKeybind = "None",
		GameSpeedPick = "Fastest Unlocked",
		GameSpeedDelay = {
			Min = 0,
			Max = 0
		},
		EndPreset = "Farm Replay",
		AutoMatchEnd = false,
		WinAction = "Replay",
		LossAction = "Replay",
		EndActions = {
			"Lobby If Stuck",
			"Retry Until Teleported"
		},
		EndTries = 5,
		EndDelay = {
			Min = 0,
			Max = 0
		},
		StopAfterRounds = 0,
		StopAfterMinutes = 0,
		StopAction = "Stay In Lobby",
		SellPreset = "Sell Farms Late",
		AutoSell = false,
		SellActions = { "Sell Farms Before End" },
		SellTowers = {},
		SellFarmsBeforeEnd = 2,
		SellFarmUnits = {},
		SellFarmUnitsSeen = {},
		UpgradeFarmUnits = {},
		UpgradeFarmUnitsSeen = {},
		SellAllAtWave = 0,
		SellSelectedWave = 0,
		Positions = {},
		PlacementPreview = true,
		PlacementPreviewColor = {
			255,
			0,
			0
		},
		PlacementPreviewTransparency = 40,
		PlacementGhostColor = {
			0,
			200,
			255
		},
		MarkerPreset = "Labeled",
		PlacementLabels = true,
		PlacementMarkerSize = 3,
		AutoQuests = false,
		QuestsPreset = "Whole Chain",
		QuestActions = {
			"Start Quests",
			"Claim Rewards",
			"Watch Intros"
		},
		AutoTurkeys = false,
		TurkeyPreset = "Every Turkey",
		TurkeyDelay = {
			Min = 0,
			Max = 0
		},
		AutoMapTurkeys = false,
		MapTurkeyPreset = "Every Turkey",
		MapTurkeyDelay = {
			Min = 0,
			Max = 0
		},
		AutoGifts = false,
		GiftPreset = "Every Gift",
		GiftPicks = {},
		GiftPicksSeen = {},
		GiftDelay = {
			Min = 0,
			Max = 0
		},
		AutoRoll = false,
		RollPreset = "Keep Rare Plus",
		RollKeep = {
			"Rare",
			"Epic",
			"Legendary",
			"Mythic",
			"Godly",
			"Exclusive",
			"Ultimate",
			"Celestial"
		},
		RollKeepSeen = {},
		RollDelay = {
			Min = 0,
			Max = 0
		},
		RollBuySlots = false,
		RollSlotReserve = 0,
		ClaimPreset = "Everything",
		AutoClaim = false,
		ClaimList = table.clone(t9),
		ClaimDelay = {
			Min = 0,
			Max = 0
		},
		QuestPreset = "Every Quest",
		AutoDailyQuests = false,
		QuestSelection = table.clone(t12),
		QuestDelay = {
			Min = 0,
			Max = 0
		},
		TierPreset = "Every Track",
		AutoPassTiers = false,
		PassTracks = table.clone(t13),
		PassTierDelay = {
			Min = 0,
			Max = 0
		},
		PassQuestPreset = "Every Chain",
		AutoPassQuests = false,
		PassChains = table.clone(t14),
		PassQuestDelay = {
			Min = 0,
			Max = 0
		},
		CodesPreset = "All Known Codes",
		AutoCodes = false,
		CodeList = table.clone(t8),
		CodeExtra = "",
		CodeDelay = {
			Min = 0,
			Max = 0
		},
		CodesTried = {},
		CratesPreset = "Open All",
		AutoCrates = false,
		CrateList = {},
		CrateListSeen = {},
		CrateOrder = "Most",
		CrateMode = "Max",
		CrateKeep = 0,
		CrateDelay = {
			Min = 0,
			Max = 0
		},
		SummonPreset = "Cheapest Crate",
		AutoSummon = false,
		SummonList = {},
		SummonListSeen = {},
		SummonAmount = "Ten",
		SummonWanted = {},
		SummonStopWanted = false,
		CoinReserve = 0,
		SummonDelay = {
			Min = 0,
			Max = 0
		},
		AutosellPreset = "Lowest Two",
		AutoAutosell = false,
		AutoSellRarities = {
			"Basic",
			"Uncommon"
		},
		AutosellDelay = {
			Min = 0,
			Max = 0
		},
		LoadoutPreset = "Best Copies",
		AutoLoadout = false,
		LoadoutTeams = {},
		EquipPreset = "Instant",
		AutoEquip = false,
		EquipBy = "Smart",
		EquipFarms = 1,
		EquipRarities = {},
		EquipTeam = {},
		EquipDelay = {
			Min = 0,
			Max = 0
		},
		WalkPreset = "Centre",
		AutoWalk = false,
		WalkTo = {
			"Ability",
			"Placement",
			"Sell",
			"Target Change",
			"Upgrade"
		},
		WalkSellV1 = true,
		WalkRange = {
			Min = 0,
			Max = 0
		},
		WalkDelay = {
			Min = 0,
			Max = 0
		},
		AutoInvSell = false,
		InvSellPreset = "Fodder Only",
		InvSellRarities = {
			"Basic",
			"Uncommon"
		},
		InvSellKeep = {
			"Shiny",
			"Traited",
			"Evolved"
		},
		TradeDupes = false,
		InvSellDelay = {
			Min = 0,
			Max = 0
		},
		AutoEvolve = false,
		EvolvePreset = "Every Ready Unit",
		EvolveUnits = {},
		EvolveUnitsSeen = {},
		EvolveDelay = {
			Min = 0,
			Max = 0
		},
		AutoLock = false,
		LockPreset = "Rare Pulls",
		LockRarities = {
			"Legendary",
			"Mythic",
			"Godly",
			"Exclusive",
			"Ultimate",
			"Celestial"
		},
		LockAlso = { "Shiny" },
		AutoTrait = false,
		TraitPreset = "Top Traits",
		TraitUnit = "",
		TraitTargets = {},
		TraitsSeen = {},
		TraitMaxRolls = 0,
		ShardReserve = 0,
		TraitDelay = {
			Min = 0,
			Max = 0
		},
		AutoBoosts = false,
		BoostsPreset = "Every Boost",
		BoostPicks = {},
		BoostPicksSeen = {},
		BoostDelay = {
			Min = 0,
			Max = 0
		},
		BuyBoosts = false,
		GemReserve = 0,
		AutoCrateShop = false,
		CrateShopPreset = "Event Crates",
		CrateShopPicks = {
			"OG Camera Crate",
			"Raid Crate"
		},
		CrateShopReserve = 0,
		CrateShopDelay = {
			Min = 0,
			Max = 0
		},
		AutoEvo = false,
		EvoPreset = "Cores",
		EvoKinds = { "Evo Core" },
		EvoAmount = "One",
		EvoMaxBuys = 5,
		EvoDelay = {
			Min = 0,
			Max = 0
		},
		MovePreset = "Blatant",
		MoveMode = "Teleport",
		TweenSpeed = 150,
		WalkSpeed = 50,
		MoveModPreset = "Blatant",
		MoveMods = false,
		MoveModActions = {
			"Fly",
			"Infinite Jump",
			"Jump Boost",
			"Noclip",
			"Speed"
		},
		ModWalkSpeed = 100,
		ModFlySpeed = 120,
		ModJumpPower = 120,
		EspRoute = false,
		EspRouteColor = {
			255,
			0,
			0
		},
		EspRouteTransparency = 35,
		EspNodes = false,
		EspNodesColor = {
			255,
			0,
			0
		},
		EspNodesTransparency = 25,
		EspDirection = false,
		EspDirectionColor = {
			255,
			0,
			0
		},
		EspDirectionTransparency = 30,
		EspRanges = false,
		EspRangesColor = {
			255,
			0,
			0
		},
		EspRangesTransparency = 35,
		EspEnemies = false,
		EspEnemiesColor = {
			255,
			0,
			0
		},
		EspEnemiesTransparency = 0,
		EspEnemyDetail = {
			"Health",
			"Tags"
		},
		EspSpots = false,
		EspSpotsColor = {
			255,
			0,
			0
		},
		EspSpotsTransparency = 35,
		EspSpotLimit = 1500,
		SpotsPreset = "Every Spot",
		EspSpotKinds = { "Ground" },
		EspHillSpotsColor = {
			255,
			170,
			0
		},
		EspGround = false,
		EspGroundColor = {
			255,
			0,
			0
		},
		EspGroundTransparency = 70,
		GroundPreset = "Both Surfaces",
		EspGroundKinds = { "Ground" },
		EspGroundHillColor = {
			255,
			170,
			0
		},
		EspGroundOutline = false,
		EspPath = false,
		EspPathColor = {
			255,
			0,
			0
		},
		EspPathTransparency = 60,
		EspMaxRange = false,
		EspMaxRangeColor = {
			255,
			200,
			0
		},
		EspMaxRangeTransparency = 40,
		BlackScreen = false,
		BlackScreenWhen = "Always",
		DeleteMap = false,
		FpsCap = 0,
		Webhook = false,
		WebhookUrl = "",
		WebhookUserId = "",
		HookMatch = true,
		HistoryView = "Matches",
		HistoryOrder = "Newest",
		HistoryAmount = 25,
		HistoryPreview = true,
		HookMatchSend = "Every Match",
		HookMatchDetails = {
			"Difficulty",
			"Map And Mode",
			"Rewards",
			"Session Record",
			"Time",
			"Waves"
		},
		HookMatchActions = {},
		HookSummaryEvery = 10,
		HookWaves = true,
		HookWaveEvery = 5,
		HookWaveActions = {
			"Cash",
			"Enemies Left",
			"Towers Placed",
			"Wave Time"
		},
		HookSummons = true,
		HookSummonRarity = "Legendary And Above",
		HookSummonPing = true,
		HookDrops = true,
		HookDropTypes = {
			"Crates",
			"Items"
		},
		HookDropActions = { "Ping On Crate" },
		AntiAFK = true,
		LiveSeen = {}
	}

	for i = 1, 6 do
		t15["SlotPri" .. i] = tostring(i)
		t15["SlotLimit" .. i] = "Game Limit"
		t15["SlotTarget" .. i] = "Smart"
		t15["SlotUpgPri" .. i] = tostring(i)
		t15["SlotMaxLevel" .. i] = 0
		t15["SlotAbility" .. i] = "Ability Actions"
	end

	for k, v in pairs(table.clone(t15)) do
		if type(v) == "boolean" and t15[k .. "Keybind"] == nil then
			t15[k .. "Keybind"] = "None"
		end
	end

	t16 = {}

	for k, v in pairs(t15) do
		t16[k] = type(v) == "table" and table.clone(v) or v
	end

	do
		local t23 = {}

		for k in pairs(t15) do
			if k ~= "MacroRecord" and k ~= "PlayStrategy" then
				t23[#t23 + 1] = k
			end
		end

		table.sort(t23)

		local s1 = ""

		local function v58()
			if not writefile then
				return false
			end

			local t24 = {}

			for _, v in ipairs(t23) do
				if t15[v] ~= nil then
					t24[v] = t15[v]
				end
			end

			local ok, result = pcall(HttpService.JSONEncode, HttpService, t24)

			if not ok or result == s1 then
				return ok
			end

			s1 = result

			local function v64()
				writefile("barrage_toilettowerdefense.json", HttpService:JSONEncode({
					version = "2.0",
					timestamp = os.time(),
					settings = t24
				}))
			end

			return pcall(v64)
		end

		t1._farmMigrate = function(p3)
			if type(p3) ~= "table" then
				return p3
			end

			if p3.UpgradeTimingV == nil and p3.UpgradeOrderPreset == "Place All, Then Upgrade" and (p3.UpgradeTiming == nil or p3.UpgradeTiming == "Place All First") then
				p3.UpgradeOrderPreset = "Best Value"
				p3.UpgradeTiming = "Best Value"
			end

			p3.UpgradeTimingV = 2

			if p3.SkipHoldWhen == nil and (p3.SkipHoldBoss ~= nil or p3.SkipHoldLeak ~= nil) then
				local skipHoldWhen = {}

				if p3.SkipHoldBoss ~= false then
					skipHoldWhen[#skipHoldWhen + 1] = "Boss"
				end

				if p3.SkipMinHP ~= 0 then
					skipHoldWhen[#skipHoldWhen + 1] = "Health"
				end

				if p3.SkipHoldLeak ~= false then
					skipHoldWhen[#skipHoldWhen + 1] = "Leak"
				end

				p3.SkipHoldWhen = skipHoldWhen
			end

			if p3.DeployFill == nil and p3.FillSlotFirst ~= nil then
				local DeployPreset = p3.DeployPreset

				if DeployPreset == "One Of Each" then
					p3.DeployFill = "Spread"
				elseif DeployPreset == nil or DeployPreset == "Custom" then
					p3.DeployFill = p3.FillSlotFirst == true and "Fill" or "Spread"
				else
					p3.DeployFill = "Fill"
				end
			end

			if type(p3) == "table" and p3.WalkSellV1 == nil then
				if not (type(p3.WalkTo) ~= "table" or table.find(p3.WalkTo, "Sell")) then
					table.insert(p3.WalkTo, "Sell")
				end

				p3.WalkSellV1 = true
			end

			if type(p3) ~= "table" then
				return p3
			end

			local function v67(p4, p5)
				if p3[p4] ~= nil and p3[p5] == nil then
					p3[p5] = p3[p4]
				end

				p3[p4] = nil
			end

			v67("AutoVote", "AutoDifficulty")
			v67("AutoVoteKeybind", "AutoDifficultyKeybind")
			v67("VoteOrder", "DifficultyOrder")
			v67("VotePreset", "DiffVotePreset")

			if type(p3.VotePicks) == "table" and p3.DifficultyPicks == nil then
				local difficultyPicks = {}

				for _, votePick in ipairs(p3.VotePicks) do
					difficultyPicks[#difficultyPicks + 1] = tostring(votePick):gsub("(%l)(%u)", "%1 %2"):gsub("(%d)(%a)", "%1 %2")
				end

				p3.DifficultyPicks = difficultyPicks
			end

			p3.VotePicks = nil

			if p3.SaveForTopPick ~= nil and p3.DeployActions == nil then
				p3.DeployActions = p3.SaveForTopPick and {
					"Save For Top Pick",
					"Skip Late Farms"
				} or { "Skip Late Farms" }
			end

			p3.SaveForTopPick = nil
			p3.SaveForTopPickKeybind = nil

			if p3.FarmsEarly ~= nil and p3.UpgradeActions == nil then
				p3.UpgradeActions = p3.FarmsEarly and {
					"Farms Early",
					"Skip Late Farm Upgrades"
				} or { "Skip Late Farm Upgrades" }
			end

			p3.FarmsEarly = nil
			p3.FarmsEarlyKeybind = nil

			if p3.LobbyIfStuck ~= nil and p3.EndActions == nil then
				p3.EndActions = p3.LobbyIfStuck and {
					"Lobby If Stuck",
					"Retry Until Teleported"
				} or { "Retry Until Teleported" }
			end

			p3.LobbyIfStuck = nil
			p3.LobbyIfStuckKeybind = nil

			if type(p3.SellFarmsWave) == "number" then
				p3.SellFarmsWave = nil
			end

			v67("SellAllWave", "SellAllAtWave")
			v67("SellUnits", "SellTowers")

			for i = 1, 6 do
				if p3["SlotTarget" .. i] == "Keep" then
					p3["SlotTarget" .. i] = "Smart"
				end
			end

			if p3.CoveragePreset == "Whole Route" then
				p3.CoveragePreset = "Whole Lane"
			end

			if p3.StopAction ~= nil and p3.StopAction ~= "Stay In Lobby" and p3.StopAction ~= "Close Game" then
				p3.StopAction = nil
			end

			if type(p3.SkipActions) == "table" and p3.SkipHoldBoss == nil then
				p3.SkipHoldBoss = table.find(p3.SkipActions, "Hold On Boss") ~= nil
			end

			p3.SkipActions = nil

			if type(p3.ClaimList) == "table" then
				local claimList = {}
				local questSelection = {}
				local passTracks = {}
				local passChains = {}

				for _, v in ipairs(p3.ClaimList) do
					if table.find(t12, v) then
						questSelection[#questSelection + 1] = v
					elseif table.find(t13, v) then
						passTracks[#passTracks + 1] = v
					elseif table.find(t14, v) then
						passChains[#passChains + 1] = v
					else
						claimList[#claimList + 1] = v
					end
				end

				if #claimList < #p3.ClaimList then
					p3.ClaimList = claimList

					if p3.QuestSelection == nil and #questSelection > 0 then
						local AutoClaim = p3.AutoClaim

						p3.QuestSelection = questSelection
						p3.AutoDailyQuests = AutoClaim
					end

					if p3.PassTracks == nil and #passTracks > 0 then
						local AutoClaim = p3.AutoClaim

						p3.PassTracks = passTracks
						p3.AutoPassTiers = AutoClaim
					end

					if p3.PassChains == nil and #passChains > 0 then
						local AutoClaim = p3.AutoClaim

						p3.PassChains = passChains
						p3.AutoPassQuests = AutoClaim
					end
				end
			end

			return p3
		end
		v31 = function()
			if readfile then
				if isfile then
					local ok, result = pcall(isfile, "barrage_toilettowerdefense.json")

					if not ok or not result then
						return false
					end

					local ok2, result2 = pcall(function()
						return HttpService:JSONDecode(readfile("barrage_toilettowerdefense.json"))
					end)

					if ok2 and type(result2) == "table" then
						if type(result2.settings) == "table" then
							local v85 = t1._farmMigrate(result2.settings)

							for k in pairs(t2) do
								if type(v85[k]) == "number" or type(v85[k]) == "table" then
									v85[k] = v16(k, v85[k])
								end
							end

							for k, v in pairs(v85) do
								if t15[k] ~= nil and type(v) == type(t15[k]) then
									t15[k] = v
								end
							end

							return true
						end
					end

					return false
				end
			end

			return false
		end
		pcall(v31)
		t15.MacroRecord = false
		t1.ICON = "rbxthumb://type=AvatarHeadShot&id=583572860&w=420&h=420"
		t1.DISCORD = "https://discord.gg/nXPZeBPTdA"
		t1.Hub = nil
		t1.Notify = nil
		t1.Win = nil
		t1.CfgMgr = nil
		t1.Running = true
		t1.Generation = 0
		t1.Conns = {}
		t1._ctl = {}
		t1._shutdown = function()
			if not t1.Running then
				return
			end

			pcall(v58)
			t1.Running = false
			t1.Generation += 1

			for _, conn in ipairs(t1.Conns) do
				pcall(function()
					conn:Disconnect()
				end)
			end

			table.clear(t1.Conns)

			local _cleanups = t1._cleanups or {}

			for _, _cleanup in ipairs(_cleanups) do
				pcall(_cleanup)
			end

			if t1.Walk then
				pcall(t1.Walk.clear)
			end

			if t1.Esp then
				pcall(t1.Esp.clear)
			end

			if t1.Pick then
				pcall(t1.Pick.cancel)
			end

			if t1.Move then
				pcall(t1.Move.cancel)
			end

			if t1._moveEnd then
				pcall(function()
					t1._moveEnd:Destroy()
				end)
			end

			if shared._barrageToiletTowerDefenseShutdown == t1._shutdown then
				shared._barrageToiletTowerDefenseShutdown = nil
			end
		end
		shared._barrageToiletTowerDefenseShutdown = t1._shutdown
		t1._cleanups = {}
		t1._saveQueued = false

		local function saveSoon()
			if t1._saveQueued then
				return
			end

			t1._saveQueued = true
			task.delay(1, function()
				t1._saveQueued = false
				pcall(v58)
			end)
		end

		t1._saveSoon = saveSoon
	end

	t1._conn = function(p6, p7, p8)
		local connection = p6:Connect(p7)
		local Conns = p8 or t1.Conns

		Conns[#Conns + 1] = connection

		return connection
	end
	t1._ids = setmetatable({}, {
		__mode = "k"
	})
	t1._idN = 0
	t1._key = function(p9)
		local _idN = t1._ids[p9]

		if not _idN then
			t1._idN += 1
			_idN = t1._idN
			t1._ids[p9] = _idN
		end

		return _idN
	end
	t1._drop = function(p10)
		local v98, v99, v100 = ipairs(p10)
		local v101 = geniter(v98, v99, v100)
		local v102 = table.pack(v101())

		if v102[1] then
			local v103 = v102[3]

			while true do
				pcall(function()
					v103:Disconnect()
				end)

				local v104 = table.pack(v101())

				if not v104[1] then
					break
				end

				v103 = v104[3]
			end
		end

		table.clear(p10)
	end
	t1._multiList = function(p11, p12)
		if type(p11) ~= "table" then
			return p12
		end

		local t25 = {}

		for k, v in pairs(p11) do
			if type(k) == "string" then
				if v then
					t25[#t25 + 1] = k
				end

				continue
			end

			if type(v) ~= "string" then
				return p12
			end

			t25[#t25 + 1] = v
		end

		table.sort(t25)

		return t25
	end
	t1._set = function(p13)
		local t26 = {}

		if type(p13) == "table" then
			for _, v in ipairs(p13) do
				t26[v] = true
			end
		end

		return t26
	end
	t1._has = function(p14, p15)
		if type(p14) ~= "table" then
			return false
		end

		for _, v in ipairs(p14) do
			if v == p15 then
				return true
			end
		end

		return false
	end
	t1._fmt = function(p16)
		local v113 = math.floor(tonumber(p16) or 0)

		return (v113 < 0 and "-" or "") .. tostring(math.abs(v113)):reverse():gsub("(%d%d%d)", "%1,"):reverse():gsub("^,", "")
	end
	t1._n = function(p17, p18)
		return tonumber(p17) or p18 or 0
	end
	t1._flat = function(p19)
		return Vector3.new(p19.X, 0, p19.Z)
	end

	do
		t1._display = function(p20)
			return p20
		end
	end

	t1._title = function(p21)
		local v114 = tostring(p21 or ""):gsub("(%l)(%u)", "%1 %2"):gsub("(%d)(%a)", "%1 %2"):gsub("_", " ")
		local _display = t1._display
		local v116 = v114:gsub("(%f[%w]%l)", string.upper)

		return _display(v116)
	end

	do
		local getthreadidentity_ = getthreadidentity or getidentity

		if type(getthreadidentity_) == "function" then
			pcall(function()
				t1._ownIdentity = getthreadidentity_()
			end)
		end

		local thread = coroutine.create(function(p22)
			while true do
				task.spawn(p22)
				p22 = coroutine.yield()
			end
		end)

		t1._clean = function(p23, ...)
			local value = select("#", ...)
			local t27 = { ... }

			local function v121()
				p23(table.unpack(t27, 1, value))
			end

			if coroutine.status(thread) ~= "suspended" or not coroutine.resume(thread, v121) then
				task.spawn(v121)

				return
			end
		end
	end

	t1._restoreIdentity = function()
		local setthreadidentity_ = setthreadidentity or setidentity

		if t1._ownIdentity ~= nil and type(setthreadidentity_) == "function" then
			pcall(setthreadidentity_, t1._ownIdentity)
		end
	end
	t1._require = function(p24)
		local v123 = coroutine.running()
		local u124 = false
		local v125 = false
		local u126 = false
		local u127

		task.spawn(function()
			local ok, result = pcall(require, p24)

			u126 = ok
			u127 = result
			u124 = true

			if v125 then
				task.spawn(v123)
			end
		end)

		if not u124 then
			v125 = true
			coroutine.yield()
		end

		t1._restoreIdentity()

		return u126, u127
	end
	t1.fw = function()
		local M = t1.M

		if type(M) == "table" then
			return M
		end

		if t1._fwRetry and os.clock() < t1._fwRetry then
			return nil
		end

		t1._fwRetry = os.clock() + 5

		local MultiboxFramework = ReplicatedStorage:FindFirstChild("MultiboxFramework")

		if MultiboxFramework and MultiboxFramework:IsA("ModuleScript") then
			local v132, v133 = t1._require(MultiboxFramework)

			if v132 and type(v133) == "table" and rawget(v133, "WaitForModule") then
				t1.M = v133

				return v133
			end
		end

		if not (t1._fwScanned or type(getgc) ~= "function") then
			t1._fwScanned = true

			local getupvalues_ = type(debug) == "table" and debug.getupvalues or getupvalues
			local ok, result = pcall(getgc)

			if ok and type(result) == "table" and type(getupvalues_) == "function" and type(isexecutorclosure) == "function" then
				local now = os.clock()

				for i, v in ipairs(result) do
					local ok2, result2 = pcall(isexecutorclosure, v)

					if type(v) == "function" and ok2 and not result2 and (type(iscclosure) ~= "function" or not iscclosure(v)) then
						local ok3, result3 = pcall(getupvalues_, v)

						if ok3 and type(result3) == "table" then
							for _, v2 in pairs(result3) do
								if type(v2) ~= "table" or not rawget(v2, "WaitForModule") or not rawget(v2, "Network") or rawget(v2, "Loaded") == nil then
									continue
								end

								t1.M = v2

								return v2
							end
						end
					end

					if i % 2000 == 0 and os.clock() - now > 1 then
						break
					end
				end
			end
		end

		return nil
	end
	t1.mod = function(p25)
		local v146 = t1.fw()

		return v146 and rawget(v146, p25) or nil
	end
	t1._dep = {}
	t1._depRetry = {}
	t1.dep = function(p26)
		local v147 = t1._dep[p26]

		if v147 then
			return v147
		end

		if os.clock() < (t1._depRetry[p26] or 0) then
			return nil
		end

		t1._depRetry[p26] = os.clock() + 30

		local FrameworkDependencies = ReplicatedStorage:FindFirstChild("FrameworkDependencies")

		if not FrameworkDependencies then
			return nil
		end

		for _, descendant in ipairs(FrameworkDependencies:GetDescendants()) do
			if descendant.Name == p26 then
				if not descendant:IsA("ModuleScript") then
					continue
				end

				local v151, v152 = t1._require(descendant)

				if not v151 or type(v152) ~= "table" then
					continue
				end

				t1._dep[p26] = v152

				return v152
			end
		end

		return nil
	end
	t1.Net = {
		ids = {},
		funcs = {},
		hashes = {},
		handlers = {},
		byId = {},
		replyOf = {},
		pending = {}
	}

	do
		local function v153(p27)
			local IdentifiersContainer = ReplicatedStorage:FindFirstChild("IdentifiersContainer")
			local v155 = IdentifiersContainer and IdentifiersContainer:FindFirstChild(p27)

			return v155 and v155:IsA("StringValue") and v155.Value or nil
		end

		t1.Net.hash = function(p28)
			local v156 = t1.Net.hashes[p28]

			if v156 then
				return v156
			end

			local Hash = t1.mod("Hash")

			if type(Hash) ~= "table" or type(Hash.sha512_256) ~= "function" then
				return nil
			end

			local ok, result = pcall(Hash.sha512_256, p28)

			if not ok or type(result) ~= "string" then
				return nil
			end

			t1.Net.hashes[p28] = result

			return result
		end
		t1.Net.event = function(p29)
			local v160 = t1.Net.ids[p29]

			if v160 then
				return v160
			end

			local v161 = t1.Net.hash(p29)
			local v162 = v161 and v153("RE_" .. v161)

			if v162 then
				t1.Net.ids[p29] = v162
			end

			return v162
		end
		t1.Net.func = function(p30)
			local v163 = t1.Net.funcs[p30]

			if v163 then
				return v163
			end

			local v164 = t1.Net.hash(p30)
			local v165 = v164

			v165 = v165 and v153("RF_" .. v164 .. "_S")

			local v166 = v164 and v153("RF_" .. v164 .. "_R")

			if v165 and v166 then
				v163 = {
					s = v165,
					r = v166
				}
				t1.Net.funcs[p30] = v163
				t1.Net.replyOf[v166] = true
			end

			return v163
		end
		t1.Net.remote = function()
			local NetworkingContainer = ReplicatedStorage:FindFirstChild("NetworkingContainer")
			local DataRemote = NetworkingContainer and NetworkingContainer:FindFirstChild("DataRemote")

			return DataRemote and DataRemote:IsA("RemoteEvent") and DataRemote or nil
		end
		t1.Net.has = function(p31)
			return t1.Net.event(p31) ~= nil or t1.Net.func(p31) ~= nil
		end

		local function v169(p32, ...)
			local t28 = { p32 }
			local NilIdentifier

			for i = 1, select("#", ...) do
				local value = select(i, ...)

				if value == nil then
					NilIdentifier = NilIdentifier or v153("NilIdentifier")
					value = NilIdentifier
				end

				t28[i + 1] = value
			end

			return t28
		end

		t1.Net.fire = function(p33, ...)
			local v174 = t1.Net.event(p33)
			local v175 = t1.Net.remote()

			if not v174 or not v175 then
				t1._seamMissing(p33)

				return false
			end

			if t1._gate(p33) then
				return (pcall(v175.FireServer, v175, { v169(v174, ...) }))
			end

			return false
		end
		t1.Net.invoke = function(p34, p35, ...)
			local v176 = t1.Net.func(p34)
			local v177 = t1.Net.remote()

			if not v176 or not v177 then
				t1._seamMissing(p34)

				return false, "NoRemote"
			end

			if not t1._gate(p34) then
				return false, "Stopped"
			end

			local v178 = HttpService:GenerateGUID(false)
			local v179 = v178:gsub("-", ""):gsub("..", function(p36)
				return string.char(tonumber(p36, 16))
			end)
			local t29 = {
				thread = coroutine.running()
			}

			t1.Net.pending[v179] = t29

			if not pcall(v177.FireServer, v177, { v169(v176.s, v179, ...) }) then
				t1.Net.pending[v179] = nil

				return false, "FireFailed"
			end

			task.delay(p35 or 4, function()
				if t1.Net.pending[v179] == t29 then
					t1.Net.pending[v179] = nil
					task.spawn(t29.thread, false, "Timeout")
				end
			end)

			return coroutine.yield()
		end
		t1.Net.on = function(p37, p38)
			local v181 = t1.Net.handlers[p37]

			if not v181 then
				v181 = {}
				t1.Net.handlers[p37] = v181
			end

			v181[#v181 + 1] = p38
			t1.Net._unbound = true
		end
		t1.Net.bind = function()
			t1.Net._unbound = false

			for k in pairs(t1.Net.handlers) do
				local v183 = t1.Net.event(k)

				if v183 then
					t1.Net.byId[v183] = k
				else
					t1.Net._unbound = true
				end
			end
		end

		local function v184(p39, p40)
			local NilIdentifier = v153("NilIdentifier")
			local t30 = {}
			local n1 = 0

			for i = p40, #p39 do
				local v189 = p39[i]

				n1 = i - p40 + 1

				if v189 ~= NilIdentifier then
					t30[n1] = v189
				end
			end

			return t30, n1
		end

		t1.Net.dispatch = function(p41)
			if type(p41) ~= "table" or not t1.Running then
				return
			end

			if t1.Net._unbound and not t1._backed("net:bind") then
				t1._backoff("net:bind", 10)
				t1.Net.bind()
			end

			local NetworkFunc_Success
			local v191, v192, v193 = ipairs(p41)
			local v194 = geniter(v191, v192, v193)
			local v195 = table.pack(v194())

			if v195[1] then
				local v196 = v195[3]

				while true do
					if type(v196) == "table" and type(v196[1]) == "string" then
						local v197 = v196[1]

						if t1.Net.replyOf[v197] then
							local v198 = t1.Net.pending[v196[2]]

							if v198 then
								t1.Net.pending[v196[2]] = nil
								NetworkFunc_Success = NetworkFunc_Success or v153("NetworkFunc_Success")

								local v199, v200 = v184(v196, 4)

								task.spawn(v198.thread, v196[3] == NetworkFunc_Success, table.unpack(v199, 1, v200))
							end
						else
							local v201 = t1.Net.byId[v197]
							local v202 = v201 and t1.Net.handlers[v201]

							if v202 then
								local v203, v204 = v184(v196, 2)
								local v205, v206, v207 = ipairs(v202)
								local v208 = geniter(v205, v206, v207)
								local v209 = table.pack(v208())

								if v209[1] then
									local v210 = v209[3]

									while true do
										task.spawn(pcall, v210, table.unpack(v203, 1, v204))

										local v211 = table.pack(v208())

										if not v211[1] then
											break
										end

										v210 = v211[3]
									end
								end
							end
						end
					end

					local v212 = table.pack(v194())

					if not v212[1] then
						break
					end

					v196 = v212[3]
				end
			end
		end
	end

	do
		task.spawn(function()
			local NetworkingContainer = ReplicatedStorage:WaitForChild("NetworkingContainer", 30)
			local DataRemote = NetworkingContainer and NetworkingContainer:WaitForChild("DataRemote", 30)

			if DataRemote and t1.Running then
				t1._conn(DataRemote.OnClientEvent, t1.Net.dispatch)
			end
		end)
	end

	local t31 = {
		autowalk = "AutoWalk",
		play = "AutoPlay",
		upgrade = "AutoUpgrade",
		target = "AutoTarget",
		ability = "AutoAbility",
		sell = "AutoSell",
		skip = "AutoSkip",
		diffvote = "AutoDifficulty",
		matchend = "AutoMatchEnd",
		leave = "WaveLeave",
		assist = "DeployAssist",
		macro = "MacroRun",
		roll = "AutoRoll",
		mapturkeys = "AutoMapTurkeys",
		gifts = "AutoGifts",
		queue = "AutoQueue",
		rejoin = "AutoRejoin",
		claim = "AutoClaim",
		dquests = "AutoDailyQuests",
		passtiers = "AutoPassTiers",
		passquests = "AutoPassQuests",
		codes = "AutoCodes",
		summon = "AutoSummon",
		crates = function()
			return t15.AutoCrates or t1.Crates.manual == true
		end,
		invsell = "AutoInvSell",
		evolve = "AutoEvolve",
		lock = "AutoLock",
		loadout = "AutoLoadout",
		equip = "AutoEquip",
		trait = "AutoTrait",
		boosts = "AutoBoosts",
		crateshop = "AutoCrateShop",
		evo = "AutoEvo",
		quests = "AutoQuests",
		turkeys = "AutoTurkeys",
		settings = "GameSettings",
		speed = "AutoSpeed",
		mspeed = "AutoGameSpeed"
	}

	do
		local t32 = {
			TryPlaceTroop = 0.35,
			UpgradeTroop = 0.25,
			SellTroop = 0.35,
			ChangeTargetting = 0.25,
			MatchAbilities_UseAbility = 0.5,
			VoteSkipWave = 1,
			VoteMap = 1,
			PlayMatchAgain = 3,
			TeleportToLobby = 4,
			SetLiftDifficulty = 1,
			StartTeleport = 2,
			SetMatchSpeedPreference = 1,
			RejoinMatch = 3,
			CancelRejoinMatch = 2,
			Matchmaking_JoinQueue_RankedPVP = 3,
			TeleportToAFKArea = 5,
			Daily_Rewards_Try_Claim = 1,
			PlayTimeRewards_Try_Claim = 0.6,
			ClaimQuestReward = 0.6,
			ClaimQuestsAllCompletedReward = 1,
			ClaimRewardChest = 1,
			SeasonPass_ClainQuest = 0.6,
			SeasonPass_ClaimPassReward = 0.6,
			ClaimUnitIndexXPBoost = 1,
			ClaimUnitIndexMount = 1,
			ChestSpinRequest = 1.5,
			PostOffice_BulkClaimPackages = 2,
			Codes_Redeem = 1.5,
			Summon1 = 1.5,
			Summon10 = 2.5,
			Summon_GetCrateDatas = 2,
			OpenCrates = 1.5,
			SellTroops = 2,
			SetItemsLocked = 1,
			TradeInDupes = 3,
			EvolveSelectedUnit = 2,
			RerollUnitTrait = 1,
			UseTimedBoost = 2,
			PurchaseBoosts = 2,
			PurchaseCrates = 2,
			BuyEvoCore = 1.5,
			BuyEnergizedEvoCore = 1.5,
			Thanksgiving_StartQuests = 2,
			Thanksgiving_SeenIntro = 1,
			Thanksgiving_ClaimQuest = 1,
			Thanksgiving_FindTurkey = 0.6,
			RNG_GetRandomUnit = 0.8,
			RNG_AcceptUnit = 0.5,
			RNG_DenyUnit = 0.5,
			RNG_BuySlotForUnit = 1,
			PlayerSettingChanged = 0.4,
			Parties_InvitePlayer = 1.5,
			Parties_AcceptInvite = 1.5,
			ToggleEquipTroop = 0.6,
			RequestRejoinMatchData = 3,
			TroopModelRequest = 1,
			ThanksgivingMapTurkeysRequest = 3,
			FindChristmasGift = 0.6,
			RNG_DeleteUnitFromSlot = 0.6,
			UnequipAllTroops = 1,
			GetTroopsPlacedCount = 1,
			CancelPlayAgain = 2,
			Matchmaking_LeaveQueue = 2,
			PostOffice_GetInbox = 3,
			MatchSpeedControl = 1,
			LevelRewards = 1
		}

		t1._flagOn = function(p42)
			local v217 = t31[p42]

			if v217 == nil then
				return true
			end

			if type(v217) == "function" then
				return v217() == true
			end

			return t15[v217] == true
		end
		t1._owners = setmetatable({}, {
			__mode = "k"
		})
		t1._remoteNext = {}
		t1._globalNext = 0
		t1._manualPass = {}
		t1._gate = function(p43)
			local now = os.clock()
			local v219 = math.max(now, t1._remoteNext[p43] or 0, t1._globalNext)

			t1._remoteNext[p43] = v219 + (t32[p43] or 0.3)
			t1._globalNext = v219 + 0.06

			if now < v219 then
				task.wait(v219 - now)
			end

			if not t1.Running then
				return false
			end

			local v220 = t1._owners[coroutine.running()]

			if not v220 or v220 == "macro" or t1._flagOn(v220) or t1._manualPass[v220] then
				return true
			end

			return false
		end
	end

	t1._seamMissing = function(p44)
		local seam = t1._owners[coroutine.running()]
		local v222 = seam and t1._ownerOf[seam]

		if v222 and t1.Running then
			v222.text = "[NO SEAM] " .. p44
			t1._alarm(seam, 10, "seam:" .. seam)
			t1._wake("status")
		end
	end
	t1._invoke = function(p45, ...)
		local v223 = t1.AutoWalk and t1.AutoWalk.KIND[p45] == "Sell" and t1.AutoWalk.spotOf(...)

		v223 = v223 or nil

		local v224

		if t1.Net.func(p45) then
			v224 = table.pack(t1.Net.invoke(p45, 6, ...))
		else
			v224 = table.pack(t1.Net.fire(p45, ...), nil)
		end

		if v224[1] and v224[2] ~= false and t1.AutoWalk and t1.AutoWalk.KIND[p45] then
			if v223 then
				pcall(t1.AutoWalk.note, p45, v223)
			else
				pcall(t1.AutoWalk.note, p45, ...)
			end
		end

		return table.unpack(v224, 1, v224.n)
	end
	t1._reply = function(p46, p47, p48)
		if not p46 then
			return false, tostring(p47 or "Timeout")
		end

		if p47 == false then
			return false, tostring(p48 or "Refused")
		end

		return true, p47, p48
	end
	t1._back = {}
	t1._backCount = 0
	t1._backoff = function(p49, p50)
		t1._backCount += 1

		if t1._backCount % 100 == 0 then
			local now = os.clock()

			for k, v in pairs(t1._back) do
				if v <= now then
					t1._back[k] = nil
				end
			end
		end

		t1._back[p49] = os.clock() + p50

		local v228 = t1._owners[coroutine.running()]

		if v228 and t1._alarm then
			t1._alarm(v228, p50 + 0.25, "back:" .. p49)
		end
	end
	t1._backed = function(p51)
		local v229 = t1._back[p51]

		if v229 == nil then
			return false
		end

		if os.clock() < v229 then
			return true
		end

		t1._back[p51] = nil

		return false
	end
	t1._confirm = function(p52, p53)
		local v230 = os.clock() + (p53 or 2)
		local result

		while true do
			local ok

			ok, result = pcall(p52)

			if ok then
				if result then
					break
				end
			end

			task.wait(0.1)

			if v230 < os.clock() or not t1.Running then
				return nil
			end
		end

		return result
	end
	t1._statusRegistry = {}

	do
		t1.registerStatus = function(p54)
			t1._statusRegistry[#t1._statusRegistry + 1] = p54
		end
	end

	t1._timers = {}

	do
		local t33 = {
			autowalk = "AutoWalk",
			deploy = "AutoPlay",
			upgrade = "AutoUpgrade",
			target = "AutoTarget",
			ability = "AutoAbility",
			sell = "AutoSell",
			diffvote = "AutoDifficulty",
			skip = "AutoSkip",
			matchend = "AutoMatchEnd",
			macro = "MacroRun",
			assist = "DeployAssist",
			queue = "AutoQueue",
			claim = function()
				return t15.AutoClaim or t1._manualPass.claim == true
			end,
			dquests = "AutoDailyQuests",
			passtiers = "AutoPassTiers",
			passquests = "AutoPassQuests",
			codes = "AutoCodes",
			summon = "AutoSummon",
			crates = function()
				return t15.AutoCrates or t1.Crates.manual == true
			end,
			crateshop = "AutoCrateShop",
			invsell = "AutoInvSell",
			evolve = "AutoEvolve",
			lock = "AutoLock",
			loadout = "AutoLoadout",
			equip = "AutoEquip",
			trait = "AutoTrait",
			boosts = "AutoBoosts",
			evo = "AutoEvo",
			quests = "AutoQuests",
			turkeys = "AutoTurkeys",
			mapturkeys = "AutoMapTurkeys",
			gifts = "AutoGifts",
			roll = "AutoRoll",
			speed = "AutoSpeed",
			mspeed = "AutoGameSpeed"
		}

		t1._timerTag = function(p55)
			return "{timer:" .. p55 .. "}"
		end
		t1._timer = function(p56, p57)
			local _timers = t1._timers
			local now = os.clock()

			_timers[p56] = now + math.max(0, tonumber(p57) or 0)
			t1._startTicker()
		end
		t1._pause = function(p58, p59, p60, p61, p62)
			if type(p59) == "table" then
				local v236 = t1._n(p59.Min)
				local v237 = t1._n(p59.Max)

				p59 = v237 > v236 and v236 + math.random() * (v237 - v236) or v236
			end

			local v238 = tonumber(p59) or 0

			if v238 <= 0 then
				return true
			end

			t1._timer(p58, v238)
			p60.text = "[" .. (p62 or "DELAY") .. "] " .. p61 .. " | " .. t1._timerTag(p58)
			t1._wake("status")

			local v239 = t33[p58]

			local function v240()
				if type(v239) == "function" then
					return not v239()
				end

				return v239 ~= nil and t15[v239] ~= true
			end

			local Generation = t1.Generation
			local v242 = os.clock() + v238

			while os.clock() < v242 do
				task.wait(math.min(0.5, v242 - os.clock()))

				if not t1.Running or Generation ~= t1.Generation or v240() then
					return false
				end
			end

			local v243 = t1.Running and not v240()

			return v243
		end
		t1._startTicker = function(p63)
			if t1._ticking then
				return
			end

			t1._ticking = true

			local Generation = t1.Generation

			task.delay(p63 or 1, function()
				t1._ticking = false

				if t1.Running then
					if Generation == t1.Generation then
						local now = os.clock()
						local v246

						for k, timer in pairs(t1._timers) do
							local v249 = t33[k]
							local v250 = type(v249) == "function" and not v249() or type(v249) == "string" and not t15[v249]

							if timer <= now or v250 then
								t1._timers[k] = nil
							else
								v246 = math.min(v246 or math.huge, timer - now)
							end
						end

						t1._wake("status")

						if v246 then
							t1._startTicker(v246 > 150 and 30 or 1)
						end

						return
					end
				end
			end)
		end
	end

	t1._liveStatusText = function(p64)
		local v251 = tostring(p64 or "[WAITING]")
		local v252 = v251:gsub("{timer:([%w_]+)}", function(p65)
			local v253 = math.max(0, math.ceil((t1._timers[p65] or 0) - os.clock()))

			if v253 >= 3600 then
				return math.floor(v253 / 3600) .. "h " .. math.floor(v253 % 3600 / 60) .. "m"
			end

			if v253 >= 150 then
				return math.ceil(v253 / 60) .. "m"
			end

			if v253 >= 60 then
				return math.floor(v253 / 60) .. "m " .. v253 % 60 .. "s"
			end

			return v253 .. "s"
		end):gsub("{cash}", function()
			return t1._fmt(t1.Match and t1.Match.cash() or 0)
		end):gsub("^%[IDLE%]", "[WAITING]")

		return (v252:gsub("(%f[%w]%l)", string.upper))
	end

	do
		local function v254(p66, p67)
			if p66._busy then
				if os.clock() - (p66._busyAt or 0) < 5 then
					local _result = p66._result

					if not _result then
						return nil, nil, true
					end

					return _result[1], _result[2]
				end

				p66._busy = false

				if p66._co then
					pcall(task.cancel, p66._co)
				end

				p66._co = nil
				t1._note("status:stuck:" .. tostring(p67), "Status line " .. tostring(p67) .. ": its text never finished; re-run.")
			end

			local u256 = false
			local v257 = false
			local gen = (p66._gen or 0) + 1
			local now = os.clock()

			p66._gen = gen
			p66._busy = true
			p66._busyAt = now

			local thread = coroutine.create(function()
				local ok, result = pcall(p66.live)

				if p66._gen ~= gen then
					return
				end

				u256 = true
				p66._busy = false
				p66._co = nil

				local _result = p66._result

				p66._result = {
					ok,
					result
				}

				if v257 and (not _result or _result[1] ~= ok or _result[2] ~= result) then
					t1._wakeThrottled("status", 0.25)
				end
			end)
			local v264, v265 = coroutine.resume(thread)

			if not v264 then
				p66._busy = false

				return false, v265
			end

			if u256 then
				return p66._result[1], p66._result[2]
			end

			v257 = true
			p66._co = thread

			local _result = p66._result

			if not _result then
				return nil, nil, true
			end

			return _result[1], _result[2]
		end

		t1.syncStatuses = function()
			for i, v in ipairs(t1._statusRegistry) do
				if v.para then
					local ok, result = pcall(v.on)
					local v271 = ok and result
					local idle = v.idle or "[IDLE]"

					if v271 then
						local v273, v274, v275 = v254(v, i)

						t1._restoreIdentity()

						if v275 then
							idle = "[WAITING]"
						elseif v273 then
							idle = t1._liveStatusText(v274)
						else
							idle = "[ERROR] " .. tostring(v274):gsub("^.-:%d+: ", "")
						end
					end

					if v._last ~= idle and pcall(function()
						v.para:SetContent(idle)
					end) then
						v._last = idle
					end

					local lastIcon = ""

					if v271 and v.icon then
						local ok2, result2 = pcall(v.icon)

						t1._restoreIdentity()
						lastIcon = ok2 and type(result2) == "string" and result2 or ""
					end

					if v._lastIcon ~= lastIcon then
						if pcall(function()
							v.para:SetIcon(lastIcon)
						end) then
							v._lastIcon = lastIcon
						end
					end
				end
			end

			if t1.syncBars then
				t1.syncBars()
			end
		end
	end

	do
		t1._resyncStatuses = function()
			for _, v in ipairs(t1._statusRegistry) do
				v._last = nil
				v._lastIcon = nil
			end

			t1.syncStatuses()
		end
	end

	t1._wakeQueued = {}
	t1._ownerOf = {}
	t1._statusAt = 0
	t1._statusLater = false
	t1._wakeHandlers = {
		status = function()
			local now = os.clock()

			if now - t1._statusAt >= 0.1 then
				t1._statusAt = now
				t1.syncStatuses()

				return
			end

			if t1._statusLater then
				return
			end

			t1._statusLater = true

			local Generation = t1.Generation

			task.delay(0.1 - (now - t1._statusAt), function()
				t1._statusLater = false

				if t1.Running and Generation == t1.Generation then
					t1._statusAt = os.clock()
					t1.syncStatuses()
				end
			end)
		end
	}

	do
		local getthreadidentity_ = getthreadidentity or getidentity
		local setthreadidentity_ = setthreadidentity or setidentity

		t1._identity = t1._ownIdentity

		if t1._identity == nil and type(getthreadidentity_) == "function" then
			pcall(function()
				t1._identity = getthreadidentity_()
			end)
		end

		t1._wakeList = {}
		t1._dispatchQueued = false
		t1._dispatchAt = 0
		t1._wakeDepth = 0
		t1._scheduleWakes = function()
			local now = os.clock()

			t1._dispatchQueued = true
			t1._dispatchAt = now

			local v286 = t1._wakeDepth + 1

			if v286 > 8 then
				t1._clean(task.delay, 0, t1._runWakes, 1)
			else
				t1._clean(task.defer, t1._runWakes, v286)
			end
		end
		t1._runWakes = function(p68)
			if type(setthreadidentity_) == "function" and t1._identity ~= nil then
				pcall(setthreadidentity_, t1._identity)
			end

			t1._dispatchQueued = false

			if t1._notes and next(t1._notes) ~= nil then
				task.spawn(t1._flushNotes)
			end

			t1._wakeDepth = tonumber(p68) or 1
			pcall(function()
				local now = os.clock()
				local _wakeList = t1._wakeList

				t1._wakeList = {}

				for i, v in ipairs(_wakeList) do
					if i > 1 and os.clock() - now > 0.05 then
						local v291 = table.move(_wakeList, i, #_wakeList, 1, {})

						table.move(t1._wakeList, 1, #t1._wakeList, #v291 + 1, v291)
						t1._wakeList = v291

						break
					end

					t1._wakeQueued[v] = false

					local v292 = t1._wakeHandlers[v]

					if t1.Running then
						if v292 then
							task.spawn(pcall, v292)
						end
					end
				end
			end)

			if #t1._wakeList > 0 and not t1._dispatchQueued then
				t1._scheduleWakes()
			end

			t1._wakeDepth = 0
		end
	end

	t1._noted = {}
	t1._notes = {}

	do
		t1._note = function(p69, p70)
			if t1._noted[p69] then
				return
			end

			t1._notes[p69] = p70
		end
	end

	do
		t1._flushNotes = function()
			if not t1.Running or not t1.Notify then
				return
			end

			for k, note in pairs(t1._notes) do
				t1._notes[k] = nil

				if pcall(t1.Notify, "Recovered", note, 6) then
					t1._noted[k] = true
				end
			end
		end
	end

	t1._wakeAt = {}

	do
		t1._wake = function(p71)
			local now = os.clock()

			if t1._wakeQueued[p71] then
				if now - (t1._wakeAt[p71] or now) < 2 then
					return
				end
			end

			local v296 = t1._wakeQueued[p71] == true
			local _wakeAt = t1._wakeAt

			t1._wakeQueued[p71] = true
			_wakeAt[p71] = now

			local v298 = t1._dispatchQueued and now - t1._dispatchAt > 2

			if v296 or v298 then
				local wakeList = {}
				local t34 = {}

				for _, v in ipairs(t1._wakeList) do
					if not t34[v] then
						t34[v] = true
						wakeList[#wakeList + 1] = v
					end
				end

				for k, v in pairs(t1._wakeQueued) do
					if v and not t34[k] then
						t34[k] = true
						wakeList[#wakeList + 1] = k
					end
				end

				t1._wakeList = wakeList

				local _note = t1._note
				local v306 = v298 and "wake:stuck" or "wake:lost"

				_note(v306, v298 and "Automation wakes: a scheduled run never ran; rescheduled." or "Automation wakes: a queued wake was dropped; re-queued.")
				t1._dispatchQueued = false
			else
				t1._wakeList[#t1._wakeList + 1] = p71
			end

			if not t1._dispatchQueued then
				t1._scheduleWakes()
			end
		end
	end

	t1._throttle = {}
	t1._wakeThrottled = function(p72, p73)
		local v307 = t1._throttle[p72] or {}

		t1._throttle[p72] = v307

		local now = os.clock()

		if p73 <= now - (v307.at or 0) then
			v307.at = now
			t1._wake(p72)
		elseif not v307.queued then
			v307.queued = true

			local Generation = t1.Generation

			task.delay(p73 - (now - v307.at), function()
				v307.queued = false
				v307.at = os.clock()

				if t1.Running then
					if Generation == t1.Generation then
						t1._wake(p72)
					end
				end
			end)
		end
	end
	t1._alarms = {}

	do
		t1._alarm = function(p74, p75, p76)
			local Generation = t1.Generation
			local t35 = {}
			local v312 = p76 or p74

			t1._alarms[v312] = t35
			task.delay(math.max(0.2, p75), function()
				if t1._alarms[v312] ~= t35 then
					return
				end

				t1._alarms[v312] = nil

				if t1.Running and Generation == t1.Generation then
					t1._wake(p74)
				end
			end)
		end
	end

	t1._needs = function(p77, p78, p79)
		if type(t15[p77]) == "table" and #t15[p77] > 0 then
			return true
		end

		p79.text = "[WAITING] Awaiting Selection | " .. p78
		t1._wake("status")

		return false
	end

	do
		local t36 = {
			"Awaiting Match",
			"Awaiting Lobby",
			"Awaiting Quest",
			"Awaiting Selection",
			"Awaiting URL",
			"Awaiting Webhook",
			"No HTTP Request",
			"Awaiting Results",
			"Awaiting Rotation",
			"Awaiting Merchant",
			"Awaiting Egg",
			"Mode Locked",
			"Awaiting Raid",
			"Awaiting Unlock",
			"Awaiting Level",
			"Awaiting World",
			"Awaiting Portal",
			"Awaiting Mode",
			"Awaiting Dungeon",
			"Awaiting Run",
			"No Base Panel",
			"Awaiting Settings",
			"Mode Off",
			"Awaiting Players",
			"Awaiting Key",
			"Awaiting Event",
			"Awaiting Hunt",
			"Awaiting Spawn",
			"Awaiting Alts",
			"Awaiting Invite",
			"Awaiting Host",
			"Awaiting Fodder",
			"Awaiting Food",
			"Awaiting Units",
			"Awaiting Enemies",
			"Awaiting Abilities"
		}

		local function evented(p80)
			local Ctx = t1.Ctx and t1.Ctx.place()

			if Ctx ~= "LOBBY" then
				if Ctx ~= "MATCH" then
					return true
				end
			end

			for _, v in ipairs(t36) do
				if p80:find(v, 1, true) then
					return true
				end
			end

			return false
		end

		t1._evented = evented
	end

	t1._worker = function(p81, p82, p83)
		t1._ownerOf[p81] = p82
		t1._wakeHandlers[p81] = function()
			if p82.running then
				local thread = p82.thread

				if not (os.clock() - (p82.runAt or 0) > 30) or thread and coroutine.status(thread) ~= "dead" then
					p82.pending = true

					return
				end

				p82.running = false
			end

			local now = os.clock()

			p82.running = true
			p82.runAt = now
			p82.thread = nil

			local thread = task.spawn(function()
				t1._owners[coroutine.running()] = p81
				pcall(function()
					repeat
						p82.pending = false
						t1._restoreIdentity()

						local ok, result = pcall(p83, p82)

						t1._restoreIdentity()

						if not ok then
							p82.text = "[ERROR] " .. tostring(result):gsub("^.-:%d+: ", "")
						end
					until not p82.pending or not t1.Running
				end)
				p82.running = false
				p82.thread = nil
				pcall(function()
					local v323 = t31[p81]
					local text = type(p82.text) == "string" and p82.text or ""

					if t1.Running and (not v323 or t15[v323] == true) then
						if not (text:find("^%[WAITING%]") or text:find("^%[UNAVAILABLE%]") or text:find("^%[ERROR%]") or text:find("^%[NO SEAM%]")) then
							p82._fbText = nil
							p82._fbN = 0

							return
						end

						if t1._evented(text) then
							p82._fbText = nil
							p82._fbN = 0

							return
						end

						local fbN = 0

						if (not t1.Ctx or t1.Ctx.place() ~= "MATCH") and p82._fbText == text then
							fbN = math.min((p82._fbN or 0) + 1, 3)
						end

						p82._fbText = text
						p82._fbN = fbN

						local v326 = "fallback:" .. p81

						t1._alarm(p81, math.min(5 * 2 ^ fbN, 30), v326)
					else
						p82._fbText = nil
						p82._fbN = 0
					end
				end)
				t1._wake("status")
			end)

			if p82.running then
				p82.thread = thread
			end
		end
	end
	t1._allWorkers = {}
	t1._wakeAll = function()
		for _, allWorker in ipairs(t1._allWorkers) do
			t1._wake(allWorker)
		end

		t1._wake("status")
		t1._wake("esp")
	end
	t1.Lease = {
		RANK = {},
		LABEL = {},
		WANT_TTL = 5,
		HOLD_TTL = 12,
		MIN_HOLD = 3,
		list = {},
		clock = os.clock
	}
	t1.Lease.rank = function(p84)
		return t1.Lease.RANK[p84] or 5
	end
	t1.Lease.new = function(p85)
		local t37 = {
			name = p85,
			owner = nil,
			last = nil,
			since = 0,
			renewed = 0,
			waiting = {},
			retrying = {},
			cleanup = {}
		}

		t1.Lease.list[#t1.Lease.list + 1] = t37

		local function v330(p86)
			if t37.retrying[p86] then
				return
			end

			t37.retrying[p86] = true
			task.delay(1, function()
				t37.retrying[p86] = nil

				if t37.waiting[p86] then
					t1._wake(p86)
				end
			end)
		end
		local function v331(p87)
			local v332 = t37.cleanup[p87]

			if v332 then
				pcall(v332)
			end

			if t37.onRelease then
				pcall(t37.onRelease, p87)
			end
		end

		t37.lease = function(p88)
			local v333 = t1.Lease.clock()
			local v334 = t1.Lease.rank(p88)

			if t37.owner == p88 then
				t37.renewed = v333

				return true
			end

			if t37.owner ~= nil and t1.Lease.HOLD_TTL < v333 - t37.renewed then
				t37.release(t37.owner)
			end

			local v335

			if t37.owner == nil then
				for k, v in pairs(t37.waiting) do
					v335 = t1.Lease.rank(k)

					if k ~= p88 then
						if not (v333 - v < t1.Lease.WANT_TTL) or not (v335 < v334) and (v335 ~= v334 or t37.last ~= p88) then
							continue
						end

						t37.waiting[p88] = v333
						v330(p88)

						return false
					end
				end

				t37.waiting[p88] = nil
				t37.owner = p88
				t37.since = v333
				t37.renewed = v333

				return true
			end

			if v334 == 1 then
				if t1.Lease.rank(t37.owner) ~= 1 then
					local owner = t37.owner

					t37.owner = nil
					v331(owner)

					if t37.cancel then
						pcall(t37.cancel)
					end

					t37.waiting[owner] = v333
					v330(owner)

					for k, v in pairs(t37.waiting) do
						v335 = t1.Lease.rank(k)

						if k ~= p88 then
							if not (v333 - v < t1.Lease.WANT_TTL) or not (v335 < v334) and (v335 ~= v334 or t37.last ~= p88) then
								continue
							end

							t37.waiting[p88] = v333
							v330(p88)

							return false
						end
					end

					t37.waiting[p88] = nil
					t37.owner = p88
					t37.since = v333
					t37.renewed = v333

					return true
				end
			end

			t37.waiting[p88] = v333
			v330(p88)

			return false
		end
		t37.release = function(p89)
			if t37.owner ~= p89 then
				return
			end

			t37.owner = nil
			t37.last = p89
			t37.waiting[p89] = nil
			v331(p89)

			local v341 = t1.Lease.clock()
			local t38 = {}

			for k, v in pairs(t37.waiting) do
				if v341 - v < t1.Lease.WANT_TTL then
					t38[#t38 + 1] = k
				else
					t37.waiting[k] = nil
				end
			end

			task.defer(function()
				local v345, v346, v347 = ipairs(t38)
				local v348 = geniter(v345, v346, v347)
				local v349 = table.pack(v348())

				if v349[1] then
					local v350 = v349[3]

					while true do
						t1._wake(v350)

						local v351 = table.pack(v348())

						if not v351[1] then
							break
						end

						v350 = v351[3]
					end
				end
			end)
		end
		t37.drop = function(p90)
			t37.waiting[p90] = nil
			t37.release(p90)
		end
		t37.held = function(p91)
			if t37.owner ~= p91 then
				return false
			end

			t37.renewed = t1.Lease.clock()

			return true
		end
		t37.contested = function(p92)
			local v352 = t1.Lease.clock()
			local v353 = t1.Lease.rank(p92)

			for k, v in pairs(t37.waiting) do
				local v356 = t1.Lease.rank(k)

				if k ~= p92 and v352 - v < t1.Lease.WANT_TTL and (v356 < v353 or v356 == v353 and t1.Lease.MIN_HOLD <= v352 - t37.since) then
					return true
				end
			end

			return false
		end
		t37.busyText = function()
			return "[WAITING] Awaiting " .. t37.name .. " | " .. (t1.Lease.LABEL[t37.owner] or "Busy")
		end
		t37.run = function(p93, p94, ...)
			if not t37.lease(p93) then
				return false
			end

			local ok, result = pcall(p94, ...)

			t37.release(p93)

			return ok, result
		end

		return t37
	end

	do
		t1.Lease.all = function(p95, p96, p97, ...)
			for i, v in ipairs(p96) do
				if v.lease(p95) then
					continue
				end

				for i2 = i - 1, 1, -1 do
					p96[i2].release(p95)
				end

				return false
			end

			local ok, result = pcall(p97, ...)

			for i = #p96, 1, -1 do
				p96[i].release(p95)
			end

			return ok, result
		end
	end

	t1.Lease.dropAll = function(p98)
		for _, v in ipairs(t1.Lease.list) do
			v.drop(p98)
		end
	end
	t1.Move = t1.Lease.new("Movement")
	t1.Lease.RANK = {
		manual = 2,
		turkeys = 3,
		mapturkeys = 3,
		queue = 4,
		gifts = 5,
		autowalk = 6
	}
	t1.Lease.LABEL = {
		manual = "Teleport",
		turkeys = "Turkey Hunt",
		mapturkeys = "Map Turkeys",
		queue = "Auto Queue",
		gifts = "Gift Hunt",
		autowalk = "Auto Walk"
	}
	t1.Need = {
		rows = {},
		waiting = {},
		timer = {},
		LABEL = {},
		RECHECK = 1,
		PLACE = {
			Match = true,
			Lobby = true
		}
	}

	local function def(p99, p100, p101, p102)
		t1.Need.rows[p99] = {
			by = p100,
			read = p101,
			detail = p102
		}
	end

	t1.Need.def = def
	t1.Need.met = function(p103, p104, p105)
		local v368 = t1.Need.rows[p104]
		local ok, result = pcall(v368.read)

		v368.failed = not ok

		if ok and result then
			t1.Need.waiting[p103] = nil

			return true
		end

		local v371 = t1.Need.waiting[p103] ~= p104

		t1.Need.waiting[p103] = p104

		if t1.Lease and not p105 then
			t1.Lease.dropAll(p103)
		end

		if v371 and v368.by ~= "game" and v368.by ~= "player" then
			t1._wake(v368.by)
		end

		if not (t1.Need.timer[p103] or t1.Need.PLACE[p104]) then
			t1.Need.timer[p103] = true
			task.delay(t1.Need.RECHECK, function()
				t1.Need.timer[p103] = nil

				if t1.Need.waiting[p103] then
					t1._wake(p103)
				end
			end)
		end

		return false
	end
	t1.Need.text = function(p106)
		local v372 = t1.Need.waiting[p106]
		local v373 = v372 and t1.Need.rows[v372]

		if not v373 then
			return nil
		end

		local s2

		if v373.failed then
			s2 = "Read Failed"
		elseif v373.detail then
			local ok, result = pcall(v373.detail)

			if ok then
				if result ~= nil then
					s2 = tostring(result)
				end
			end
		end

		local by = v373.by

		if by ~= "game" and by ~= "player" and t1.Need.on and not t1.Need.on(by) then
			local v378 = (t1.Need.LABEL[by] or t1.Lease and t1.Lease.LABEL[by] or by) .. " Off"

			s2 = s2 and s2 .. ", " .. v378 or v378
		end

		return "[WAITING] Awaiting " .. v372 .. (s2 and " | " .. s2 or "")
	end

	do
		t1.Need.clear = function(p107)
			t1.Need.waiting[p107] = nil
		end
	end

	t1.Need.LABEL = {
		play = "Auto Play",
		upgrade = "Auto Upgrade",
		claim = "Auto Claim",
		codes = "Codes",
		summon = "Auto Summon",
		quests = "Event Quests",
		loadout = "Auto Loadout",
		invsell = "Auto Sell Units",
		crates = "Open Crates",
		queue = "Auto Queue",
		matchend = "Match End",
		dquests = "Daily Quests",
		pass = "Battlepass",
		equipbest = "Equip Best"
	}
	t1.Need.on = function(p108)
		return t1._flagOn(p108)
	end

	do
		t1._await = function(p109, p110, p111, p112)
			if t1.Need.met(p109, p111, p112) then
				return true
			end

			p110.text = t1.Need.text(p109) or "[WAITING] Awaiting " .. p111

			return false
		end
	end

	t1.Need.def("Match", "queue", function()
		return t1.Ctx.place() == "MATCH"
	end)
	t1.Need.def("Lobby", "matchend", function()
		return t1.Ctx.place() == "LOBBY"
	end)

	do
		t1._lobbyGate = function(p113, p114)
			return t1._await(p113, p114, "Lobby")
		end
	end

	t1._hum = function()
		local Character = LocalPlayer.Character

		return Character and Character:FindFirstChildOfClass("Humanoid")
	end
	t1._hrp = function()
		local Character = LocalPlayer.Character
		local HumanoidRootPart = Character and Character:FindFirstChild("HumanoidRootPart")

		return HumanoidRootPart and HumanoidRootPart:IsA("BasePart") and HumanoidRootPart or nil
	end
	t1.Move.text = "[READY] Teleport"
	t1.Move.moves = 0
	t1._moveEnd = Instance.new("BindableEvent")

	do
		t1.Move.cancel = function()
			local tween = t1.Move.tween

			t1.Move.tween = nil

			if tween then
				pcall(function()
					tween:Cancel()
				end)
			end

			pcall(function()
				t1._moveEnd:Fire()
			end)

			if t1.Move.walkConn then
				t1.Move.walkConn:Disconnect()
				t1.Move.walkConn = nil
			end

			local walkRestore = t1.Move.walkRestore

			t1.Move.walkRestore = nil

			if walkRestore and walkRestore.hum.Parent then
				walkRestore.hum.WalkSpeed = walkRestore.speed
			end
		end
	end

	for k in pairs(t1.Lease.RANK) do
		t1.Move.cleanup[k] = t1.Move.cancel
	end

	t1.Move.await = function(p115, p116)
		local v385 = coroutine.running()
		local u386 = false
		local t39 = {}

		local function v388()
			if u386 then
				return
			end

			u386 = true

			for _, v in ipairs(t39) do
				v:Disconnect()
			end

			task.spawn(v385)
		end

		for _, v in ipairs(p116) do
			t39[#t39 + 1] = v:Connect(v388)
		end

		t39[#t39 + 1] = p115.AncestryChanged:Connect(function()
			if not p115:IsDescendantOf(workspace) then
				v388()
			end
		end)
		t39[#t39 + 1] = t1._moveEnd.Event:Connect(v388)
		coroutine.yield()
	end
	t1.Move.to = function(p117, p118)
		local v393 = t1._hrp()
		local v394 = t1._hum()

		if t1.Running and v393 then
			if v394 then
				local v395 = p117 + Vector3.new(0, 3, 0)
				local Rotation = v393.CFrame.Rotation

				if p118 and (Vector3.new(p118.X, v395.Y, p118.Z) - v395).Magnitude > 0.5 then
					Rotation = CFrame.lookAt(v395, Vector3.new(p118.X, v395.Y, p118.Z)).Rotation
				end

				local MoveMode = t15.MoveMode

				t1.Move.moves += 1
				t1.Move.text = "[" .. MoveMode:upper() .. "] " .. math.floor((v393.Position - v395).Magnitude) .. " Studs | x" .. t1.Move.moves
				t1._wake("status")

				if MoveMode == "Walk" then
					t1.Move.cancel()
					t1.Move.walkRestore = {
						hum = v394,
						speed = v394.WalkSpeed
					}
					t1.Move.walkConn = RunService.Stepped:Connect(function()
						if t15.MoveMods and t1._has(t15.MoveModActions, "Speed") then
							return
						end

						local walkSpeed = math.max(8, t1._n(t15.WalkSpeed, 50))

						if v394.Parent and v394.WalkSpeed ~= walkSpeed then
							v394.WalkSpeed = walkSpeed
						end
					end)

					for i = 1, 6 do
						if t1.Running and not ((v393.Position - v395).Magnitude < 6) then
							v394:MoveTo(p117)
							t1.Move.await(v393, {
								v394.MoveToFinished,
								v394.Died
							})

							if not (v394.Health <= 0) and t1.Move.walkRestore then
								continue
							end
						end

						break
					end

					t1.Move.cancel()
				elseif MoveMode == "Tween" then
					t1.Move.cancel()

					local tween = TweenService:Create(v393, TweenInfo.new(math.max(0.05, (v393.Position - v395).Magnitude / math.max(10, t1._n(t15.TweenSpeed, 150))), Enum.EasingStyle.Linear), {
						CFrame = CFrame.new(v395) * Rotation
					})

					t1.Move.tween = tween
					tween:Play()
					t1.Move.await(v393, { tween.Completed })

					if t1.Move.tween == tween then
						t1.Move.tween = nil
					end

					pcall(function()
						v393.AssemblyLinearVelocity = Vector3.zero
					end)
				else
					v393.CFrame = CFrame.new(v395) * Rotation
					v393.AssemblyLinearVelocity = Vector3.zero
				end

				RunService.Heartbeat:Wait()
				t1.Move.text = "[READY] " .. t15.MoveMode .. " | x" .. t1.Move.moves .. " Moves"
				t1._wake("status")

				local v401 = t1.Running and v393:IsDescendantOf(workspace) and (MoveMode ~= "Walk" or (v393.Position - v395).Magnitude < 12)

				return v401
			end
		end

		return false
	end
	t1.Ctx = {}

	do
		t1.Ctx.place = function()
			if ReplicatedStorage:FindFirstChild("MatchData") then
				return "MATCH"
			end

			local IsLobby = ReplicatedStorage:FindFirstChild("IsLobby")

			if IsLobby and IsLobby:IsA("BoolValue") then
				return IsLobby.Value == true and "LOBBY" or "OTHER"
			end

			local NewWorlds = workspace:FindFirstChild("NewWorlds")

			if NewWorlds and NewWorlds:FindFirstChild("Lobby") then
				return "LOBBY"
			end

			local PlayerGui = LocalPlayer:FindFirstChildOfClass("PlayerGui")

			if PlayerGui and PlayerGui:FindFirstChild("Lobby") then
				return "LOBBY"
			end

			return "OTHER"
		end
	end

	t1.Match = {
		roundId = 0
	}
	t1.G = {
		result = nil
	}

	local function node(...)
		local MatchData = ReplicatedStorage:FindFirstChild("MatchData")

		for _, v in ipairs({ ... }) do
			MatchData = MatchData and MatchData:FindFirstChild(v)
		end

		return MatchData
	end

	t1.Match.node = node
	t1.Match.value = function(...)
		local v409 = node(...)

		return v409 and v409:IsA("ValueBase") and v409.Value or nil
	end
	t1.Match.val = t1.Match.value

	do
		t1.Match.state = function()
			if t1.Ctx.place() ~= "MATCH" then
				return "LOBBY"
			end

			if t1.G.result then
				return "RESULTS"
			end

			if t1.Match.voting() or t1._n(t1.Match.value("CurrentWave")) == 0 then
				return "PREGAME"
			end

			return "MATCH"
		end
	end

	t1.Match.cash = function()
		local leaderstats = LocalPlayer:FindFirstChild("leaderstats")
		local Money = leaderstats and leaderstats:FindFirstChild("Money")

		return Money and tonumber(Money.Value) or 0
	end

	do
		t1.Match.diffData = function(p119)
			local v412 = p119
			local DifficultyId = v412 or t1.Match.value("DifficultyId")

			if type(DifficultyId) ~= "string" or DifficultyId == "" then
				return nil
			end

			local SharedData = t1.mod("SharedData")
			local DifficultyDatas = type(SharedData) == "table" and SharedData.DifficultyDatas
			local v416 = type(DifficultyDatas) == "table"

			v416 = v416 and DifficultyDatas[DifficultyId]

			if type(v416) ~= "table" then
				v416 = t1.dep(DifficultyId)
			end

			return type(v416) == "table" and v416 or nil
		end
	end

	t1.Match.level = function()
		if t1.Ctx.place() ~= "MATCH" then
			return nil
		end

		local MapId = t1.Match.value("MapId")
		local DifficultyId = t1.Match.value("DifficultyId")

		if MapId == nil and DifficultyId == nil then
			return nil
		end

		local t40 = {
			id = tostring(MapId or "") .. "/" .. tostring(DifficultyId or ""),
			map = MapId and tostring(MapId) or nil
		}
		local difficulty = DifficultyId and tostring(DifficultyId)

		t40.difficulty = difficulty or nil
		t40.data = t1.Match.diffData(DifficultyId)

		return t40
	end
	t1.Match.fetchLevel = function()
	end

	do
		t1.Match.levelId = function()
			local v421 = t1.Match.level()

			return v421 and v421.id or nil
		end
	end

	t1.Match.modeName = function()
		if t1.Ctx.place() ~= "MATCH" then
			return "Other"
		end

		if workspace:GetAttribute("RNGMODE") then
			return "Dice World"
		end

		if workspace:GetAttribute("ISRANKED") then
			return "Ranked"
		end

		local v422 = t1.Match.level()

		if not v422 then
			return "Other"
		end

		if t1.Match.endless() then
			return "Endless"
		end

		if table.find(t20, v422.difficulty or "") then
			return "Normal"
		end

		return "Event"
	end

	local function artifact()
		return false
	end

	t1.Match.artifact = artifact
	t1.Match.mapKey = function(p120)
		local map = type(p120) == "table" and p120.map

		return map or nil
	end
	t1.Match.mapId = function()
		local v425 = t1.Match.mapKey(t1.Match.level())

		if v425 and v425 ~= "" then
			return v425
		end

		return t1.Paths and t1.Paths.signature and t1.Paths.signature() or nil
	end

	do
		t1.Match.mapName = function(p121)
			local v426 = p121 or t1.Match.mapId()
			local SharedData = t1.mod("SharedData")
			local MapDatas = type(SharedData) == "table" and SharedData.MapDatas
			local v429 = type(MapDatas) == "table" and v426 and MapDatas[v426]

			if type(v429) == "table" and type(v429.DisplayName) == "string" then
				return v429.DisplayName
			end

			return v426 and t1._title(tostring(v426)) or "Unknown Map"
		end
	end

	t1.Match.gamemode = function()
		return t1.Match.modeName()
	end
	t1.Match.difficulty = function()
		local v430 = t1.Match.level()
		local difficulty = v430 and v430.difficulty

		return difficulty or nil
	end
	t1.Match.wave = function()
		return tonumber(t1.Match.value("CurrentWave")) or 0, t1.Match.totalWaves()
	end
	t1.Match.totalWaves = function()
		local v432 = t1.Match.level()
		local data = v432 and v432.data

		return data and tonumber(data.Waves) or 0
	end
	t1.Match.lastWave = function()
		local v434, v435 = t1.Match.wave()

		return v435 > 0 and v434 >= v435
	end
	t1.Match.endless = function()
		return t1.Match.totalWaves() <= 0
	end

	do
		t1.Match.wavesLeft = function()
			if t1.Match.lastWave() then
				return 0
			end

			if t1.Match.endless() then
				return math.huge
			end

			local v436, v437 = t1.Match.wave()

			return math.max(0, v437 - v436)
		end
	end

	do
		t1.Match.livesPct = function()
			return nil
		end
	end

	t1.Match.solo = function()
		return #Players:GetPlayers() <= 1
	end
	t1.Match.cap = function()
		return tonumber(LocalPlayer:GetAttribute("MAX_PLACEMENT_SLOTS")) or 15
	end
	t1.Match.voting = function()
		local Voting = t1.Match.value("Voting")
		local v439 = Voting == true

		if not v439 then
			local v440 = tonumber(Voting)

			v439 = (v440 or 0) > 0
		end

		return v439
	end

	do
		t1.Match.canSkip = function()
			return t1.Match.value("Skip", "CanSkip") == true
		end
	end

	t1.Match.skipVoted = function()
		local Skip = node("Skip", "VotedPlayers")

		if not Skip then
			return false
		end

		for _, child in ipairs(Skip:GetChildren()) do
			if child.Name == LocalPlayer.Name or child.Name == tostring(LocalPlayer.UserId) or child:IsA("ObjectValue") and child.Value == LocalPlayer then
				return true
			end
		end

		return false
	end
	t1.Data = {
		roles = {},
		radii = {}
	}
	t1.Data.troops = function()
		if t1.Data._troops then
			return t1.Data._troops
		end

		local SharedSettings = t1.mod("SharedSettings")

		if type(SharedSettings) ~= "table" then
			return nil
		end

		local ok, troops = pcall(function()
			return SharedSettings.TroopDatas
		end)

		if not ok or type(troops) ~= "table" or next(troops) == nil then
			local ok2, result = pcall(function()
				return SharedSettings.InventoryItems
			end)

			troops = ok2 and type(result) == "table" and result.Troops or nil
		end

		if type(troops) == "table" and next(troops) ~= nil then
			t1.Data._troops = troops

			return troops
		end

		return nil
	end
	t1.Data.cfg = function(p122)
		local v449 = t1.Data.troops()
		local v450 = v449 and p122 and v449[p122]

		if type(v450) == "table" then
			return v450
		end

		local Inventory = p122 and t1.mod("Inventory")

		if type(Inventory) == "table" and type(Inventory.GetItemConfig) == "function" then
			local ok, result = pcall(Inventory.GetItemConfig, "Troops", p122)

			if ok and type(result) == "table" then
				return result
			end
		end

		return nil
	end
	t1.Data.troop = t1.Data.cfg
	t1.Data.exists = function(p123)
		return t1.Data.cfg(p123) ~= nil
	end

	do
		local function call(p124, p125, ...)
			local v455 = t1.Data.cfg(p124)
			local v456 = v455 and v455[p125]

			if type(v456) ~= "function" then
				return nil
			end

			local ok, result = pcall(v456, ...)

			return ok and result or nil
		end

		t1.Data.call = call
		t1.Data.name = function(p126)
			local v459 = t1.Data.cfg(p126)
			local DisplayName = v459

			DisplayName = DisplayName and v459.DisplayName

			local v461 = type(DisplayName) == "string" and DisplayName ~= "" and DisplayName

			if not v461 then
				v461 = t1._title(tostring(p126 or "Unit"))
			end

			return v461
		end
		t1.Data.display = t1.Data.name
		t1.Data.maxLevel = function(p127)
			return tonumber(call(p127, "GetMaxLevel")) or 1
		end
		t1.Data.nextPrice = function(p128, p129)
			return tonumber(call(p128, "GetNextLevelPrice", p129))
		end
		t1.Data.price = function(p130)
			local v462 = t1.Data.cfg(p130)

			return v462 and tonumber(v462.Price) or nil
		end
		t1.Data.stats = function(p131, p132)
			if not t1.Data.cfg(p131) then
				return nil
			end

			local v463 = math.max(1, math.min(p132 or 1, t1.Data.maxLevel(p131)))

			return {
				damage = tonumber(call(p131, "GetDamage", v463)) or 0,
				attack_cooldown = tonumber(call(p131, "GetAttackCooldown", v463)) or 1,
				range = tonumber(call(p131, "GetAttackRadius", v463)) or 0,
				farm_amount = tonumber(call(p131, "GetExtraIncome", v463)) or 0
			}
		end
	end

	t1.Data.has = function(p133, p134)
		local v464 = t1.Data.cfg(p133)

		return v464 ~= nil and v464[p134] ~= nil and v464[p134] ~= false
	end
	t1.Data.isFarm = function(p135)
		return t1.Data.has(p135, "Farm")
	end
	t1.Data.role = function(p136)
		local v465 = t1.Data.roles[p136]

		if v465 then
			return v465
		end

		if not t1.Data.cfg(p136) then
			return "Damage"
		end

		local s3 = "Damage"

		if t1.Data.has(p136, "Farm") then
			s3 = "Farm"
		elseif t1.Data.has(p136, "Booster") then
			s3 = "Support"
		end

		t1.Data.roles[p136] = s3

		return s3
	end
	t1.Data.farms = function()
		local v467 = t1.Data.troops()

		if type(v467) ~= "table" then
			return {}
		end

		if t1.Data._farmsFor == v467 and t1.Data._farms then
			return table.clone(t1.Data._farms)
		end

		local farms = {}
		local t41 = {}

		for k, v in pairs(v467) do
			if type(v) == "table" and t1.Data.role(k) == "Farm" then
				local v472 = t1.Data.name(k)

				if not t41[v472] then
					t41[v472] = true
					farms[#farms + 1] = v472
				end
			end
		end

		table.sort(farms)

		local Data = t1.Data

		t1.Data._farmsFor = v467
		Data._farms = farms

		return table.clone(farms)
	end

	do
		local t42 = {
			"Farm",
			"Booster",
			"Spawner",
			"Stun",
			"Slowing",
			"AOE"
		}

		t1.Data.label = function(p137)
			return p137, true
		end
		t1.Data.tags = {}
		t1.Data.tag = function(p138)
			if p138 == nil then
				return "Unit"
			end

			local v475 = t1.Data.tags[p138]

			if v475 then
				return v475
			end

			local v476 = t1.Data.role(p138) == "Support" and "Support" or "Attack"

			for _, v in ipairs(t42) do
				if t1.Data.has(p138, v) then
					v476 = v

					break
				end
			end

			local v479 = t1.Data.name(p138) .. " [" .. string.upper(v476) .. "]"

			if t1.Data.cfg(p138) then
				t1.Data.tags[p138] = v479
			end

			return v479
		end
	end

	do
		t1.Data.rarity = function(p139)
			local v480 = t1.Data.cfg(p139)
			local v481 = v480

			if v481 then
				v481 = tostring(v480.Rarity or "")
			end

			return v481 or ""
		end
	end

	do
		local t43 = {
			"Basic",
			"Uncommon",
			"Rare",
			"Epic",
			"Legendary",
			"Mythic",
			"Godly",
			"Exclusive",
			"Ultimate",
			"Celestial"
		}

		t1.Data.rarities = function(p140, p141)
			local SharedSettings = t1.mod("SharedSettings")
			local Rarities = type(SharedSettings) == "table" and SharedSettings.Rarities

			if type(Rarities) ~= "table" then
				Rarities = t1.dep("Rarities")
			end

			local t44 = {}

			if type(Rarities) == "table" then
				for k, Rarity in pairs(Rarities) do
					if type(Rarity) == "table" then
						t44[#t44 + 1] = {
							id = tostring(Rarity.Id or k),
							order = tonumber(Rarity.Order) or 99
						}
					end
				end
			end

			if #t44 == 0 then
				for i, v in ipairs(t43) do
					t44[i] = {
						id = v,
						order = i
					}
				end
			end

			table.sort(t44, function(p142, p143)
				return p142.order < p143.order
			end)

			local t45 = {}

			for _, v in ipairs(t44) do
				if (not p140 or p140 <= v.order) and (not p141 or v.order <= p141) then
					t45[#t45 + 1] = v.id
				end
			end

			return t45
		end
	end

	do
		t1.Data.worth = function(p144, p145)
			local v493 = t1.Data.stats(p144, p145)

			if not v493 then
				return 0
			end

			if t1.Data.role(p144) == "Farm" then
				return t1._n(v493.farm_amount) / 30
			end

			return t1._n(v493.damage) / math.max(t1._n(v493.attack_cooldown, 1), 0.2)
		end
	end

	t1.Data.modifier = function()
		return nil
	end
	t1.Data.costScale = function()
		return 1
	end
	t1.Data.placeCost = function(p146)
		local huge = t1.Data.price(p146) or math.huge

		return t1.Cash and t1.Cash.price("p:" .. tostring(p146), huge) or huge
	end
	t1.Data.range = function(p147, p148)
		local v495 = t1.Data.stats(p147, p148)

		return math.max(t1._n(v495 and v495.range, 12), 4)
	end
	t1.Data.onPath = function()
		return false
	end
	t1.Data.baseUnit = function(p149)
		return p149
	end
	t1.Data.hill = function()
		return false
	end
	t1.Data.hybrid = function()
		return false
	end
	t1.Data.radius = function(p150)
		local v496 = t1.Data.radii[p150]

		if v496 then
			return v496
		end

		local Place = p150 and t1.Place

		Place = Place and t1.Place.dummy and t1.Place.dummy(p150)

		if Place then
			t1.Data.learnRadius(p150, Place)
		end

		return t1.Data.radii[p150] or 1.75
	end

	do
		t1.Data.sized = function()
			local _sizeT0 = t1.Data._sizeT0 or os.clock()

			t1.Data._sizeT0 = _sizeT0

			local v499 = t1.Match.slots()
			local v500 = #v499 > 0
			local v501, v502, v503 = ipairs(v499)
			local v504 = geniter(v501, v502, v503)
			local exitTo2
			local v506

			while true do
				local v507 = table.pack(v504())

				if not v507[1] then
					exitTo2 = 1

					break
				end

				v506 = v507[3]

				if not t1.Data.radii[v506.id] then
					break
				end

				if not t1.Data.radii[v506.id] then
					v500 = false
				end
			end

			local v508

			if exitTo2 == 1 then
				v508 = v500 or os.clock() - _sizeT0 > 10
			else
				local exitTo

				repeat
					t1.Data.radius(v506.id)
					exitTo = nil

					while true do
						if not t1.Data.radii[v506.id] then
							v500 = false
						end

						local v510 = table.pack(v504())

						if not v510[1] then
							break
						end

						v506 = v510[3]

						if t1.Data.radii[v506.id] then
							continue
						end

						exitTo = 1

						break
					end
				until exitTo ~= 1

				v508 = v500 or os.clock() - _sizeT0 > 10
			end

			return v508
		end
	end

	do
		t1.Data.learnRadius = function(p151, p152)
			if not p151 or t1.Data.radii[p151] then
				return
			end

			local Hitbox = p152:FindFirstChild("Hitbox")
			local attribute = Hitbox and Hitbox:GetAttribute("HitboxSize")

			if typeof(attribute) ~= "Vector3" and Hitbox and Hitbox:IsA("BasePart") then
				attribute = Hitbox.Size
			end

			if typeof(attribute) == "Vector3" and attribute.X > 0 then
				t1.Data.radii[p151] = math.clamp(math.max(attribute.X, attribute.Z) / 2, 0.6, 6)
			end
		end
	end

	t1.Data.cap = function()
		return nil
	end
	t1.Data.profiles = {}
	t1.Data.planLevel = function(p153)
		if not t15.AutoUpgrade then
			return 1
		end

		local v513 = t1.Data.maxLevel(p153)
		local v514 = t1.Match.slotOf(p153)
		local UpgradePriority = t15.UpgradePriority and v514 and t1._n(t15["SlotMaxLevel" .. v514]) or 0

		if UpgradePriority > 0 then
			v513 = math.min(v513, UpgradePriority)
		end

		return v513
	end
	t1.Data.shape = function(p154)
		local t46 = {
			kind = "Single",
			rank = 1,
			rangeAdd = 0,
			buffs = {}
		}

		if t1.Data.has(p154, "AOE") then
			t46.kind = "Splash"
			t46.rank = 2
		end

		if t1.Data.has(p154, "Stun") then
			t46.buffs.stun = true
		end

		if t1.Data.has(p154, "Slowing") then
			t46.buffs.slow = true
		end

		return t46
	end

	local function profile(p155)
		local v518 = t1.Data.planLevel(p155)
		local v519 = tostring(p155) .. ":" .. v518
		local v520 = t1.Data.profiles[v519]

		if v520 then
			return v520
		end

		local v521 = t1.Data.stats(p155, v518)
		local v522 = t1.Data.shape(p155)
		local t47 = {
			id = p155,
			level = v518,
			role = t1.Data.role(p155),
			shape = v522.kind,
			area = v522.rank > 1,
			hold = v522.buffs.stun or v522.buffs.slow or false,
			range = math.max(t1._n(v521 and v521.range, 12), 4)
		}

		t47.summon = t1.Data.has(p155, "Spawner")
		t47.hill = false
		t47.hybrid = false
		t47.dps = t1.Data.worth(p155, v518)

		local v524 = t47

		t1.Data.profiles[v519] = v524

		return v524
	end

	t1.Data.profile = profile

	do
		t1.Data.replica = function()
			if t1._replica then
				return t1._replica
			end

			if t1._replicaWaiting then
				return nil
			end

			local PlrDataHandler = t1.mod("PlrDataHandler")

			if type(PlrDataHandler) ~= "table" or type(PlrDataHandler.WaitForLocalDataReplica) ~= "function" then
				return nil
			end

			t1._replicaWaiting = true
			task.spawn(function()
				local ok, replica = pcall(PlrDataHandler.WaitForLocalDataReplica, PlrDataHandler)

				t1._replicaWaiting = false

				if ok and type(replica) == "table" and t1.Running then
					t1._replica = replica
					pcall(t1.Data.hook, replica)
					t1._wake("hydrateSoon")
					t1._wakeAll()
				end
			end)

			return nil
		end
	end

	t1.Data.get = function()
		local v528 = t1.Data.replica()

		if not v528 then
			return nil
		end

		local ok, result = pcall(function()
			return v528:GetData()
		end)

		if not ok or type(result) ~= "table" then
			return nil
		end

		return result
	end

	do
		local t48 = {
			"EquippedTroops",
			"EquippedTroopIds",
			"Inventory",
			"HotbarSlots",
			"Currencies",
			"BoostInv",
			"ClaimedTimedRewards",
			"BattlePassXP",
			"BattlePassClaimedRewards",
			"Thanksgiving_2026_Quest",
			"Thanksgiving_2026_QuestProgress",
			"Thanksgiving_2026_FoundTurkeys",
			"GameSettings",
			"ClaimedMounts",
			"ClaimedEndlessXPBoostIndex",
			"Quests",
			"SeasonPassData",
			"LevelXP",
			"LevelRewardsClaimed",
			"Speed15Unlocked",
			"Gamepasses"
		}

		t1.Data.hook = function(p156)
			if type(p156.ConnectIndexesChanged) ~= "function" then
				return
			end

			local v532 = table.clone(t48)
			local ok, result = pcall(function()
				return t1.Event and t1.Event.list and t1.Event.list()
			end)

			if ok then
				if type(result) == "table" and type(result.DataKeys) == "table" then
					for _, dataKey in pairs(result.DataKeys) do
						if not (type(dataKey) ~= "string" or table.find(v532, dataKey)) then
							v532[#v532 + 1] = dataKey
						end
					end
				end
			end

			local ok2, result2 = pcall(p156.ConnectIndexesChanged, p156, v532, function()
				if not t1.Running then
					return
				end

				t1._wakeThrottled("hydrateSoon", 1)

				for _, allWorker in ipairs(t1._allWorkers) do
					t1._wakeThrottled(allWorker, 0.5)
				end
			end)

			if ok2 and result2 ~= nil then
				t1._cleanups[#t1._cleanups + 1] = function()
					pcall(function()
						if type(result2) == "function" then
							result2()
						elseif result2.Disconnect then
							result2:Disconnect()
						end
					end)
				end
			end
		end
	end

	do
		t1.Data.currency = function(p157)
			local v541 = t1.Data.get()
			local Currencies = v541 and v541.Currencies

			return type(Currencies) == "table" and tonumber(Currencies[p157]) or 0
		end
	end

	do
		local t49 = {
			Traits = "TR",
			Evolution = "EVO",
			Transferable = "T",
			FirstOwner = "FO",
			RecordedExist = "RE",
			DevLocked = "DL",
			Shiney = "SH",
			Locked = "L",
			CreationTime = "CT",
			Serial = "S",
			SignedBy = "SB"
		}

		t1.Data.copies = function(p158)
			local Inventory = t1.mod("Inventory")

			if type(Inventory) ~= "table" or type(Inventory.GetAllCopies) ~= "function" then
				return {}
			end

			local ok, result = pcall(Inventory.GetAllCopies, p158 or {
				"Troops",
				"Crates"
			})

			if not ok or type(result) ~= "table" then
				return {}
			end

			local CopyDataKeys = type(Inventory.CopyDataKeys) == "table" and Inventory.CopyDataKeys or t49
			local t50 = {}

			for _, v in pairs(result) do
				if type(v) == "table" and v[2] ~= nil and v[3] ~= nil then
					local v551 = type(v[4]) == "table" and v[4] or {}
					local v552 = table.clone(v551)

					for k, CopyDataKey in pairs(CopyDataKeys) do
						if v552[k] == nil and v551[CopyDataKey] ~= nil then
							v552[k] = v551[CopyDataKey]
						end
					end

					t50[#t50 + 1] = {
						kind = v[1],
						id = v[2],
						uid = v[3],
						copy = v552,
						entry = v
					}
				end
			end

			return t50
		end
	end

	do
		t1.Data.equippedUids = function()
			local v555 = t1.Data.get()
			local t51 = {}

			if v555 and type(v555.EquippedTroopIds) == "table" then
				for _, equippedTroopId in pairs(v555.EquippedTroopIds) do
					t51[equippedTroopId] = true
				end
			end

			return t51
		end
	end

	t1.Data.hotbar = function()
		local t52 = {}
		local v560 = t1.Data.get()

		if not v560 then
			return t52
		end

		local EquippedTroops = v560.EquippedTroops
		local SpeedRunModeData = t1.mod("SpeedRunModeData")

		if type(SpeedRunModeData) == "table" and SpeedRunModeData.InSpeedRun == true and type(SpeedRunModeData.SetTroops) == "table" then
			EquippedTroops = SpeedRunModeData.SetTroops
		end

		local v563 = math.min(6, tonumber(v560.HotbarSlots) or 5)

		if type(EquippedTroops) ~= "table" then
			return t52
		end

		for i = 1, v563 do
			local v565 = EquippedTroops[i] or EquippedTroops[tostring(i)]

			if type(v565) == "string" and v565 ~= "" and t1.Data.cfg(v565) then
				t52[#t52 + 1] = {
					slot = i,
					name = v565
				}
			end
		end

		return t52
	end

	local function slotUnit(p159)
		for _, v in ipairs(t1.Data.hotbar()) do
			if v.slot == p159 then
				return v.name, {
					unit_id = v.name
				}
			end
		end

		return nil, nil
	end

	t1.Match.slotUnit = slotUnit
	t1.Match.slots = function()
		local now = os.clock()

		if t1.Match._slots and now - t1.Match._slotsAt < 0.25 then
			return t1.Match._slots
		end

		local slots = {}

		for _, v in ipairs(t1.Data.hotbar()) do
			slots[#slots + 1] = {
				slot = v.slot,
				uuid = v.name,
				id = v.name,
				role = t1.Data.role(v.name),
				name = t1.Data.name(v.name),
				tag = t1.Data.tag(v.name),
				entry = {
					unit_id = v.name
				}
			}
		end

		local Match = t1.Match

		t1.Match._slots = slots
		Match._slotsAt = now

		return slots
	end

	do
		t1.Data.spawnCfg = function(p160)
			return t1.Data.cfg(p160)
		end
	end

	t1.Match.slotOf = function(p161)
		for _, v in ipairs(t1.Match.slots()) do
			if v.id == p161 then
				return v.slot
			end
		end

		return nil
	end
	t1.Match.slotRec = function(p162)
		for _, v in ipairs(t1.Match.slots()) do
			if v.id == p162 then
				return v
			end
		end

		return nil
	end
	t1.Match.byHash = setmetatable({}, {
		__mode = "v"
	})
	t17 = {
		"Troops",
		"StunnedTroops"
	}
	t1.Match.statOf = function(p163, p164)
		if p164 == "player" then
			local TroopOwner = p163:FindFirstChild("TroopOwner")

			return TroopOwner and TroopOwner:IsA("ObjectValue") and TroopOwner.Value or nil
		end

		if p164 ~= "upgrade" then
			if p164 == "id" then
				return p163.Name
			end

			if p164 == "uuid" then
				return p163:GetAttribute("TroopId")
			end

			local v579 = p163:FindFirstChild(p164)

			if v579 and v579:IsA("ValueBase") then
				return v579.Value
			end

			return p163:GetAttribute(p164)
		end

		local TroopLevel = p163:FindFirstChild("TroopLevel")
		local v581 = TroopLevel

		if v581 then
			v581 = math.max(0, (tonumber(TroopLevel.Value) or 1) - 1)
		end

		return v581 or 0
	end
	t1.Match.pos = function(p165)
		local HumanoidRootPart = p165:FindFirstChild("HumanoidRootPart")

		if HumanoidRootPart and HumanoidRootPart:IsA("BasePart") then
			return HumanoidRootPart.Position
		end

		local ok, result = pcall(p165.GetPivot, p165)

		return ok and result.Position or nil
	end
	t1.Match.isMine = function(p166)
		return p166:IsA("Model") and t1.Match.statOf(p166, "player") == LocalPlayer
	end
	t1.Match.levelOf = function(p167)
		local TroopLevel = p167:FindFirstChild("TroopLevel")

		return TroopLevel and tonumber(TroopLevel.Value) or 1
	end

	do
		t1.Match.row = function(p168)
			local Name = p168.Name
			local v587 = t1._key(p168)

			t1.Match.byHash[v587] = p168
			t1.Data.learnRadius(Name, p168)

			local v588 = t1.Match.levelOf(p168)

			return {
				rec = p168,
				hash = v587,
				id = Name,
				uuid = p168:GetAttribute("TroopId"),
				level = v588,
				pos = t1.Match.pos(p168),
				range = t1.Data.range(Name, v588)
			}
		end
	end

	do
		t1.Match.towers = function()
			local now = os.clock()

			if t1.Match._towers and now - t1.Match._towersAt < 0.1 then
				return t1.Match._towers
			end

			local towers = {}

			for _, v in ipairs(t17) do
				local v593 = workspace:FindFirstChild(v)
				local ipairs_ = ipairs
				local children = v593 and v593:GetChildren() or {}

				for _, child in ipairs_(children) do
					if t1.Match.isMine(child) then
						towers[#towers + 1] = t1.Match.row(child)
					end
				end
			end

			local Match = t1.Match

			t1.Match._towers = towers
			Match._towersAt = now

			return towers
		end
	end

	do
		t1.Match.mine = function()
			local t53 = {}

			for _, v in ipairs(t1.Match.towers()) do
				t53[#t53 + 1] = v.rec
			end

			return t53
		end
	end

	t1.Match.dirty = function()
		local Match = t1.Match

		t1.Match._towers = nil
		Match._enemies = nil
	end
	t1.Match.tower = function(p169)
		local v603 = t1.Match.byHash[p169]

		return v603 and v603.Parent and t1.Match.isMine(v603) and v603 or nil
	end
	t1.Match.recent = {}
	t1.Match.placed = function()
		local t54 = {}

		for _, v in ipairs(t17) do
			local v607 = workspace:FindFirstChild(v)
			local ipairs_ = ipairs
			local children = v607 and v607:GetChildren() or {}

			for _, child in ipairs_(children) do
				if child:IsA("Model") and t1.Match.statOf(child, "player") ~= nil then
					local v612 = t1.Match.pos(child)

					if v612 then
						t54[#t54 + 1] = {
							pos = v612,
							r = t1.Data.radius(child.Name)
						}
					end
				end
			end
		end

		local recent = t1.Match.recent
		local now = os.clock()
		local v615 = #t54

		for i = #recent, 1, -1 do
			local v617 = recent[i]
			local v618 = false

			for i2 = 1, v615 do
				local v620 = t1._flat(t54[i2].pos - v617.pos)

				if v620.X * v620.X + v620.Z * v620.Z < 1 then
					v618 = true

					break
				end
			end

			if v618 or v617.till < now then
				table.remove(recent, i)
			else
				t54[#t54 + 1] = {
					pos = v617.pos,
					r = v617.r
				}
			end
		end

		return t54
	end
	t1.Match.enemies = function()
		local now = os.clock()

		if t1.Match._enemies and now - t1.Match._enemiesAt < 0.1 then
			return t1.Match._enemies
		end

		local enemies = {}
		local Match = t1.Match

		t1.Match._enemies = enemies
		Match._enemiesAt = now

		local Attackers = workspace:FindFirstChild("Attackers")
		local children = Attackers and Attackers:GetChildren() or {}

		for _, child in ipairs(children) do
			if child:IsA("Model") then
				local Humanoid = child:FindFirstChildOfClass("Humanoid")

				if not Humanoid or Humanoid.Health > 0 then
					local v629 = #enemies + 1
					local t55 = {
						rec = child,
						id = t1._key(child),
						name = t1._title(child.Name)
					}
					local v631 = Humanoid

					t55.hp = v631 and Humanoid.Health or 1
					t55.maxHp = Humanoid and Humanoid.MaxHealth or 1
					t55.boss = child:GetAttribute("IsBoss") == true
					t55.pos = t1.Match.pos(child)
					t55.path = 1
					enemies[v629] = t55
				end
			end
		end

		return enemies
	end
	t1.Match.present = function()
		local v632 = t1.Match.enemies()
		local t56 = {
			boss = false,
			count = #v632,
			lead = 0
		}

		for _, v in ipairs(v632) do
			t56.boss = t56.boss or v.boss

			local pos = v.pos and t1.Target.progress(v) or 0

			if t56.lead < pos then
				local pos2 = v.pos

				t56.lead = pos
				t56.leadPos = pos2
			end
		end

		return t56
	end
	t1.Match.ready = function()
		return t1.Net.has("TryPlaceTroop") and workspace:FindFirstChild("Troops") ~= nil
	end

	do
		t1.Match.maxedOut = function()
			return t1.Match.cap() <= #t1.Match.towers()
		end
	end

	t1.Paths = {
		rev = 0,
		AUTO = "Auto (All Paths)"
	}

	do
		t1.Paths.routes = function()
			local t57 = {}

			for _, child in ipairs(workspace:GetChildren()) do
				local v641 = child.Name == "Route" and 1 or tonumber(child.Name:match("^Route(%d+)$"))

				if v641 and (child:IsA("Folder") or child:IsA("Model")) then
					t57[#t57 + 1] = {
						index = v641,
						inst = child
					}
				end
			end

			table.sort(t57, function(p170, p171)
				return p170.index < p171.index
			end)

			return t57
		end
	end

	t1.Paths.ground = function(p172, p173)
		local raycastParams = RaycastParams.new()

		raycastParams.FilterType = Enum.RaycastFilterType.Exclude
		raycastParams.RespectCanCollide = true

		local filterDescendantsInstances = { p173 }

		for _, v in ipairs({
			"Troops",
			"StunnedTroops",
			"Attackers"
		}) do
			local v646 = workspace:FindFirstChild(v)

			if v646 then
				filterDescendantsInstances[#filterDescendantsInstances + 1] = v646
			end
		end

		for _, player in ipairs(Players:GetPlayers()) do
			if player.Character then
				filterDescendantsInstances[#filterDescendantsInstances + 1] = player.Character
			end
		end

		raycastParams.FilterDescendantsInstances = filterDescendantsInstances

		local hit = workspace:Raycast(p172 + Vector3.new(0, 3, 0), Vector3.new(0, -80, 0), raycastParams)

		return hit and Vector3.new(p172.X, hit.Position.Y, p172.Z) or p172
	end

	do
		t1.Paths.waypoints = function()
			local t58 = {}

			for _, v in ipairs(t1.Paths.routes()) do
				local t59 = {}

				local function v654(p174)
					local v655 = v.inst:FindFirstChild(p174)

					if v655 and v655:IsA("BasePart") then
						t59[#t59 + 1] = t1.Paths.ground(v655.Position, v.inst)
					end
				end

				v654("Start")

				local n2 = 1

				while n2 <= 500 do
					if not v.inst:FindFirstChild("Point" .. n2) then
						break
					end

					v654("Point" .. n2)
					n2 += 1
				end

				v654("End")

				if #t59 >= 2 then
					t58[#t58 + 1] = {
						index = v.index,
						points = t59
					}
				end
			end

			return t58
		end
	end

	t1.Paths.signature = function()
		local v657 = t1.Paths.waypoints()

		if #v657 == 0 then
			return nil
		end

		local v658 = v657[1].points[1]

		return "lanes:" .. #v657 .. ":" .. math.floor(v658.X) .. ":" .. math.floor(v658.Z)
	end
	t1.Paths.stamp = function()
		local Paths = t1.Paths
		local now = os.clock()

		if Paths._st and now - Paths._stAt < 0.5 then
			return Paths._st
		end

		Paths._st = t1.Paths._stamp0()
		Paths._stAt = now

		return Paths._st
	end
	t1.Paths._stamp0 = function()
		local v661 = tostring(t1.Match.mapId())
		local Route = workspace:FindFirstChild("Route")

		if not Route then
			return v661
		end

		local Start = Route:FindFirstChild("Start")
		local Position = Start and Start:IsA("BasePart") and Start.Position

		return v661 .. ":" .. tostring(Route) .. ":" .. #Route:GetChildren() .. ":" .. (Position and math.floor(Position.X) .. ":" .. math.floor(Position.Z) or "")
	end

	do
		t1.Paths.get = function()
			local Paths = t1.Paths
			local v666 = t1.Paths.stamp()

			if Paths._data and Paths._stamp == v666 then
				return Paths._data
			end

			local v667 = t1.Paths.waypoints()

			if #v667 == 0 then
				return nil
			end

			local data = {
				paths = {},
				samples = {},
				nums = {}
			}
			local t60 = {}

			local function v670(p175, p176)
				local v671 = math.floor(p175.pos.X / 3) .. ":" .. math.floor(p175.pos.Z / 3)
				local v672 = t60[v671]

				if v672 then
					v672.walkers[p176] = true
				else
					t60[v671] = p175
					p175.walkers = {
						[p176] = true
					}
					data.samples[#data.samples + 1] = p175
				end
			end

			for _, v in ipairs(v667) do
				local n3 = 0

				for i = 1, #v.points - 1 do
					n3 += (v.points[i + 1] - v.points[i]).Magnitude
				end

				if n3 > 1 then
					local t61 = {
						index = #data.paths + 1,
						id = #data.paths + 1,
						pathIndex = v.index,
						samples = {},
						length = n3,
						points = v.points,
						entry = v.points[1],
						finish = v.points[#v.points]
					}

					data.nums[v.index] = true

					local n4 = 0

					for i = 1, #v.points - 1 do
						local v680 = v.points[i]
						local v681 = v.points[i + 1]
						local Magnitude = (v681 - v680).Magnitude
						local Unit = Magnitude > 0 and (v681 - v680).Unit or Vector3.new(1, 0, 0)
						local v684 = math.max(1, math.floor(Magnitude / 2))

						for i2 = 0, v684 - 1 do
							local v686 = i2 / v684
							local t62 = {
								pos = v680:Lerp(v681, v686),
								progress = (n4 + Magnitude * v686) / n3,
								path = t61.index,
								pathIndex = v.index,
								dist = n4 + Magnitude * v686,
								dir = Unit
							}

							t61.samples[#t61.samples + 1] = t62
							v670(t62, v.index)
						end

						n4 += Magnitude
					end

					local v688 = v.points[#v.points]
					local t63 = {
						pos = v688,
						progress = 1,
						path = t61.index,
						pathIndex = v.index,
						dist = n3,
						dir = (v688 - v.points[#v.points - 1]).Unit
					}

					t61.samples[#t61.samples + 1] = t63
					v670(t63, v.index)
					data.paths[t61.index] = t61
				end
			end

			if #data.paths == 0 then
				return nil
			end

			t1.Paths.weigh(data)

			if Paths._stamp ~= nil and Paths._stamp ~= v666 then
				Paths.rev += 1
			end

			Paths._data = data
			Paths._stamp = v666
			Paths.rev += 1

			if t1.Place then
				local Place = t1.Place

				t1.Place._cands = nil
				Place._candKey = nil
			end

			if t1.Play and t1.Play.refreshPaths then
				task.defer(pcall, t1.Play.refreshPaths)
			end

			return data
		end
	end

	t1.Paths.laneWalk = function(p177)
		local v691 = t1.Match.pos(p177)
		local v692 = v691 and t1.Paths.nearest(v691)
		local v693 = t1.Paths.get()
		local v694 = v692 and v693 and v693.paths[v692.path]

		if v694 then
			return v694.length - v692.dist, v692.dist
		end

		return nil
	end
	t1.Paths.count = function()
		local v695 = t1.Paths.get()

		return v695 and #v695.paths or 0
	end
	t1.Paths.selected = function()
		local v696 = t1.Paths.get()
		local SmartDeployPaths = t15.SmartDeployPaths

		if not v696 or type(SmartDeployPaths) ~= "table" or t1._has(SmartDeployPaths, t1.Paths.AUTO) then
			return nil
		end

		local t64 = {}
		local n5 = 0

		for _, SmartDeployPath in ipairs(SmartDeployPaths) do
			local v702 = tonumber(tostring(SmartDeployPath):match("^Path (%d+)$"))

			if not v702 or not v696.paths[v702] then
				return nil
			end

			if not t64[v702] then
				n5 += 1
				t64[v702] = true
			end
		end

		if n5 == 0 or n5 >= #v696.paths then
			return nil
		end

		return t64
	end

	do
		t1.Paths.selKey = function()
			local v703 = t1.Paths.selected()

			if not v703 then
				return "all"
			end

			local t65 = {}

			for k in pairs(v703) do
				t65[#t65 + 1] = k
			end

			table.sort(t65)

			return table.concat(t65, "+")
		end
	end

	t1.Paths.samples = function()
		local v706 = t1.Paths.get()

		if not v706 then
			return {}
		end

		local v707 = t1.Paths.selected()

		if not v707 then
			return v706.samples
		end

		local v708 = t1.Paths.selKey()

		if v706._selKey == v708 then
			return v706._sel
		end

		local t66 = {}

		for k in pairs(v707) do
			t66[v706.paths[k].pathIndex] = true
		end

		local sel = {}

		for _, sample in ipairs(v706.samples) do
			local pairs_ = pairs
			local walkers = sample.walkers or {}

			for k in pairs_(walkers) do
				if t66[k] then
					sel[#sel + 1] = sample

					break
				end
			end
		end

		v706._selKey = v708
		v706._sel = sel

		return sel
	end
	t1.Paths.nearest = function(p178)
		local v717
		local huge = math.huge
		local v719 = t1.Paths.get()
		local v720 = t1._flat(p178)
		local samples = v719 and v719.samples or {}

		for _, sample in ipairs(samples) do
			local Magnitude = (t1._flat(sample.pos) - v720).Magnitude

			if Magnitude < huge then
				v717 = sample
				huge = Magnitude
			end
		end

		return v717, huge
	end
	t1.Paths.reset = function()
		local Paths = t1.Paths

		t1.Paths._data = nil
		Paths._stamp = nil
		t1.Paths.rev += 1
	end
	t1.Paths.traffic = {
		map = nil,
		seen = {},
		counts = {},
		total = 0,
		weighed = 0
	}

	do
		t1.Paths.weigh = function(p179)
			local traffic = t1.Paths.traffic
			local n6 = 0

			for _ in pairs(p179.nums) do
				n6 += 1
			end

			local v729 = traffic.total / math.max(n6, 1)

			for _, sample in ipairs(p179.samples) do
				local n7 = 0
				local pairs_ = pairs
				local walkers = sample.walkers or {}

				for k in pairs_(walkers) do
					n7 += ((traffic.counts[k] or 0) + 3) / (v729 + 3)
				end

				sample.w = n7 > 0 and n7 or 1
			end
		end
	end

	t1.Paths.watch = function()
		local traffic = t1.Paths.traffic
		local v737 = t1.Match.mapId()

		if traffic.map ~= v737 then
			traffic.map = v737
			traffic.seen = {}
			traffic.counts = {}
			traffic.total = 0
			traffic.weighed = 0
		end

		local seen = {}

		for _, v in ipairs(t1.Match.enemies()) do
			if v.id ~= nil then
				if not traffic.seen[v.id] then
					local path = v.path
					local pos = v.pos and t1.Paths.nearest(v.pos)

					if pos and pos.walkers then
						path = next(pos.walkers) or path
					end

					traffic.counts[path] = (traffic.counts[path] or 0) + 1
					traffic.total += 1
				end

				seen[v.id] = true
			end
		end

		traffic.seen = seen

		if traffic.total > 0 and (traffic.weighed == 0 or traffic.total - traffic.weighed >= 10 or traffic.weighed * 1.25 <= traffic.total) then
			local v743 = t1.Paths.get()

			if v743 then
				t1.Paths.weigh(v743)
				traffic.weighed = traffic.total
			end
		end
	end
	t1.Map = {}
	t1.Map.paths = function()
		local v744 = t1.Paths.get()

		return v744 and v744.paths or {}
	end
	t1.Place = {
		refused = {},
		dummies = {},
		asked = {},
		askN = {}
	}

	do
		t1.Place.sf = function()
			local SharedFunctions = t1.dep("SharedFunctions")

			if type(SharedFunctions) == "table" and type(SharedFunctions.Filters) == "table" and type(SharedFunctions.Checkers) == "table" then
				return SharedFunctions
			end

			return nil
		end
	end

	t1.Place.dummy = function(p180)
		local v746 = t1.Place.dummies[p180]

		if v746 ~= nil then
			local v747 = v746 or nil

			return v747
		end

		local v748 = t1.Data.troop(p180)
		local v749 = t1.Place.sf()
		local v750 = t1.fw()

		if not v748 or not v749 or not v750 or type(v749.setupHitbox) ~= "function" then
			return nil
		end

		local PreviewModel = v748.PreviewModel or v748.Model

		if typeof(PreviewModel) ~= "Instance" then
			if not t1.Place.asked[p180] then
				t1.Place.asked[p180] = true

				local TroopModelRequest = ReplicatedStorage:FindFirstChild("TroopModelRequest")

				if TroopModelRequest and TroopModelRequest:IsA("RemoteEvent") then
					pcall(TroopModelRequest.FireServer, TroopModelRequest, p180)
				end

				local v753 = (t1.Place.askN[p180] or 0) + 1

				t1.Place.askN[p180] = v753
				task.delay(v753 <= 5 and 2 or 30, function()
					t1.Place.asked[p180] = nil
					t1._wake("play")
					t1._wake("esp")
				end)
			end

			return nil
		end

		local ok, result = pcall(PreviewModel.Clone, PreviewModel)

		if not ok or not result then
			t1.Place.dummies[p180] = false

			return nil
		end

		if pcall(v749.setupHitbox, v750, result, v748) then
			t1.Place.dummies[p180] = result

			return result
		end

		pcall(result.Destroy, result)
		t1.Place.dummies[p180] = false

		return nil
	end
	t1._cleanups[#t1._cleanups + 1] = function()
		for _, dummy in pairs(t1.Place.dummies) do
			if dummy then
				pcall(dummy.Destroy, dummy)
			end
		end

		t1.Place.dummies = {}
	end

	do
		t1.Place.params = function()
			local _params = t1.Place._params

			if _params then
				if os.clock() - _params.at < 10 then
					return _params.params, _params.ground
				end
			end

			local v759 = t1.Place.sf()

			if not v759 then
				return nil
			end

			local ok, result, result2 = pcall(v759.Filters.getGroundFilter, LocalPlayer)

			if not ok or type(result) ~= "table" then
				return nil
			end

			local combineFilters = v759.Filters.combineFilters
			local t67 = {}
			local v765 = result2 or result

			do
				local values = table.pack(v765, v759.Filters.getObstructionFilter(LocalPlayer))

				table.move(values, 1, values.n, 1, t67)
			end

			local ok2, filterDescendantsInstances = pcall(combineFilters, t67)

			if not ok2 or type(filterDescendantsInstances) ~= "table" then
				return nil
			end

			local raycastParams = RaycastParams.new()

			raycastParams.FilterType = Enum.RaycastFilterType.Include
			raycastParams.FilterDescendantsInstances = filterDescendantsInstances
			t1.Place._params = {
				at = os.clock(),
				params = raycastParams,
				ground = result
			}

			return raycastParams, result
		end
	end

	t1.Place.rp = function(p181, p182, p183, p184)
		local Place = t1.Place

		Place._rp = Place._rp or {}

		local v771 = Place._rp[p181]

		if v771 and v771[2] == p182 and v771[3] == p183 and v771[4] == p184 then
			return v771[1]
		end

		local raycastParams = RaycastParams.new()

		raycastParams.FilterType = Enum.RaycastFilterType.Include
		raycastParams.FilterDescendantsInstances = {
			p182,
			p183,
			p184
		}
		Place._rp[p181] = {
			raycastParams,
			p182,
			p183,
			p184
		}

		return raycastParams
	end

	do
		t1.Place.top = function()
			local Place = t1.Place
			local v774 = t1.Paths.get()

			if not v774 then
				return 500
			end

			if Place._topFor == v774 then
				return Place._top
			end

			local Y
			local Y2

			for _, path in pairs(v774.paths) do
				local ipairs_ = ipairs
				local points = path.points or {}

				for _, point in ipairs_(points) do
					if not Y or Y < point.Y then
						Y = point.Y
					end

					if not Y2 or point.Y < Y2 then
						Y2 = point.Y
					end
				end
			end

			local top = Y and Y + 20 or 500

			Place._topFor = v774
			Place._top = top
			Place._low = Y2

			return Place._top
		end
	end

	do
		t1.Place.castRange = function()
			local Place = t1.Place

			return t1.Place.top() + 200, (Place._low or 0) - 300
		end
	end

	t1.Place.surface = function(p185)
		local Position = p185.Position

		return Vector3.new(math.round(Position.X * 10) / 10, math.round(Position.Y * 10) / 10, math.round(Position.Z * 10) / 10)
	end
	t1.Place.bottom = function(p186)
		local CFrame_ = p186.CFrame
		local Size = p186.Size

		return CFrame_.Position.Y - (math.abs(CFrame_.RightVector.Y) * Size.X + math.abs(CFrame_.UpVector.Y) * Size.Y + math.abs(CFrame_.LookVector.Y) * Size.Z) / 2
	end
	t1.Place.ground = function(p187, p188)
		local v788, v789 = t1.Place.params()

		if not v788 then
			return nil
		end

		local v790, v791 = t1.Place.castRange()
		local Y
		local n8 = 1
		local n9 = 12
		local hit, Instance_, v797

		if n8 <= n9 then
			while true do
				hit = workspace:Raycast(Vector3.new(p187, v790, p188), Vector3.new(0, v791 - v790, 0), v788)

				if not hit or not hit.Instance then
					return nil
				end

				for _, v in ipairs(v789) do
					Instance_ = hit.Instance

					if not Instance_:IsDescendantOf(v) then
						continue
					end

					if Y and Y - hit.Position.Y < 10 then
						return nil
					end

					t1.Place._lastPart = hit.Instance

					return t1.Place.surface(hit)
				end

				Y = hit.Position.Y
				v790 = hit.Position.Y - 0.05
				v797 += nil

				if nil <= 0 then
					if v797 >= nil then
						continue
					end

					return nil
				end

				if not (v797 <= nil) then
					return nil
				end
			end
		end

		return nil
	end
	t1._cleanups[#t1._cleanups + 1] = function()
		local Place = t1.Place

		Place._rp = nil
		Place._params = nil
	end

	do
		t1.Place.open = function(p189, p190)
			return t1.Place.ground(p189, p190)
		end
	end

	t1.Place.valid = function(p191, p192)
		local v801 = t1.Place.ground(p191.X, p191.Z)

		if not v801 then
			return false, "ground"
		end

		if p192 == nil then
			return true, v801
		end

		local v802 = t1.Place.sf()
		local v803 = t1.Place.dummy(p192)

		if not v802 or not v803 then
			return false, "model"
		end

		local ok, result = pcall(v802.Checkers.checkNoCover, LocalPlayer, v801, v803, 1)

		if not ok or not result then
			return false, "cover"
		end

		local ok2, result2 = pcall(v802.Checkers.checkNoObstruction, LocalPlayer, v801, v803, 1)

		if ok2 and result2 == true then
			return true, v801
		end

		return false, "obstruction"
	end

	do
		t1.Place.check = function(p193, p194, p195, p196, p197)
			local v808, rejects

			if t1.Place.clear(p193, p195, p196, p197) then
				local v810, v811 = t1.Place.valid(p193, p194)

				if v810 then
					return true, v811
				end

				v808 = v811 or "ground"
				rejects = t1.Place.rejects or {}
			else
				v808 = "clear"
				rejects = t1.Place.rejects or {}
			end

			t1.Place.rejects = rejects
			rejects[v808] = (rejects[v808] or 0) + 1

			return false
		end
	end

	do
		t1.Place.rejectText = function()
			local rejects = t1.Place.rejects

			if not rejects then
				return ""
			end

			local t68 = {}

			for _, v in ipairs({
				"cover",
				"obstruction",
				"ground",
				"model",
				"clear"
			}) do
				if rejects[v] then
					t68[#t68 + 1] = t1._title(v) .. " " .. rejects[v]
				end
			end

			return #t68 > 0 and " (" .. table.concat(t68, ", ") .. ")" or ""
		end
	end

	t1.Place.isRefused = function(p198)
		return (t1.Place.refused[p198] or 0) > os.clock()
	end
	t1.Place.gap = function()
		return math.clamp(t1._n(t15.UnitSpacing), -1, 1)
	end
	t1.Place.clear = function(p199, p200, p201, p202)
		for _, v in ipairs(p201) do
			local v818 = t1._flat(v.pos) - t1._flat(p199)
			local v819 = (p200 + v.r) * (1 + (p202 or 0))

			if v818.X * v818.X + v818.Z * v818.Z < v819 * v819 then
				return false
			end
		end

		return true
	end

	do
		t1.Place.yaw = function(p203)
			local v820 = t1.Paths.nearest(p203)

			if not v820 then
				return 180
			end

			local v821 = t1._flat(v820.pos - p203)

			if v821.Magnitude < 0.05 then
				return 180
			end

			return math.floor(math.deg(math.atan2(-v821.X, -v821.Z)) / 45 + 0.5) * 45 % 360
		end
	end

	t1.Place.look = function(p204)
		local v822 = math.rad(t1._n(p204, 180))

		return Vector3.new(-math.sin(v822), 0, -math.cos(v822))
	end

	local t69 = {
		4,
		5.5,
		7,
		8.5,
		10,
		12,
		14.5,
		17,
		20,
		24
	}

	t1.Place.candidates = function()
		local v824 = t1.Paths.get()

		if not v824 then
			return nil
		end

		local Place = t1.Place
		local candKey = tostring(t1.Paths._stamp)

		if Place._candKey == candKey and Place._cands then
			return Place._cands
		end

		local v827 = t1.Match.mapId()
		local cands = {}
		local t70 = {}
		local n10 = 0

		for _, path in ipairs(v824.paths) do
			local samples = path.samples

			for i = 1, #samples, 2 do
				local v835 = samples[i]
				local vector3 = Vector3.new(-v835.dir.Z, 0, v835.dir.X)

				for _, v in ipairs(t69) do
					for i2 = -1, 1, 2 do
						local v840 = v835.pos + vector3 * v * i2
						local v841 = math.floor(v840.X / 2) .. ":" .. math.floor(v840.Z / 2)

						if t70[v841] then
							continue
						end

						t70[v841] = true

						local v842 = t1.Place.ground(v840.X, v840.Z)

						if v842 then
							cands[#cands + 1] = {
								pos = v842,
								key = v841
							}
						end

						n10 += 1

						if n10 % 60 ~= 0 then
							continue
						end

						task.wait()

						if not t1.Running or t1.Match.mapId() ~= v827 then
							return nil
						end
					end
				end
			end
		end

		Place._candKey = candKey
		Place._cands = cands

		return cands
	end
	t1.Place.coverage = function(p205, p206, p207)
		local n11 = 0
		local huge = math.huge
		local v845 = t1._flat(p205)
		local v846 = p206 * p206

		for _, v in ipairs(t1.Paths.samples()) do
			local v849 = t1._flat(v.pos) - v845
			local v850 = v849.X * v849.X + v849.Z * v849.Z

			if v850 < huge then
				huge = v850
			end

			if v850 <= v846 then
				n11 += (p207 and p207(v.progress) or 1) * (v.w or 1)
			end
		end

		return n11, math.sqrt(huge)
	end
	t1.Place.rowPitch = function(p208)
		local t71 = {}

		for _, v in ipairs(t1.Match.slots()) do
			if v.role ~= "Farm" then
				t71[#t71 + 1] = t1.Data.radius(v.id)
			end
		end

		if #t71 == 0 then
			for _, v in ipairs(t1.Match.slots()) do
				t71[#t71 + 1] = t1.Data.radius(v.id)
			end
		end

		table.sort(t71)

		local v856 = #t71
		local n12 = 1.75

		if v856 > 0 then
			n12 = v856 % 2 == 1 and t71[(v856 + 1) / 2] or (t71[v856 / 2] + t71[v856 / 2 + 1]) / 2
		end

		return math.max(1.3, n12 * 2 * (1 + (p208 or t1.Place.gap())) + 0.1)
	end
	t1.Place.hillSpots = function()
		return {}
	end
	t1.Place.folders = function()
		local _, v859 = t1.Place.params()
		local v860 = type(v859) == "table" and v859[1] or nil

		if typeof(v860) ~= "Instance" then
			v860 = workspace:FindFirstChild("Ground")
		end

		return v860, nil, nil
	end

	do
		t1.Place.roadBlocks = function()
			return false
		end
	end

	do
		t1.Place.onRoad = function()
			return false
		end
	end

	t1.Place.inBounds = function()
		return false
	end
	t1.Cash = {
		holds = {},
		floor = {},
		busy = nil,
		waiters = {},
		names = {
			play = "Deploy",
			assist = "Deploy Assist",
			upgrade = "Upgrade",
			spell = "Spell",
			worker = "Worker Upgrade",
			macro = "Strategy",
			rebuild = "Rebuild"
		}
	}
	t1.Cash.expired = function(p209, p210)
		if p209.replied then
			return p210 - p209.replied > 4
		end

		return p210 - p209.at >= 13 or p209.thread ~= nil and coroutine.status(p209.thread) == "dead"
	end

	do
		t1.Cash.reset = function()
			table.clear(t1.Cash.holds)
			t1.Cash.busy = nil
			t1.Cash.waiters = {}
		end
	end

	t1._cleanups[#t1._cleanups + 1] = t1.Cash.reset
	t1.Cash.held = function()
		local now = os.clock()
		local v862 = t1.Match.cash()
		local n13 = 0
		local holds = t1.Cash.holds

		for i = #holds, 1, -1 do
			local v866 = holds[i]

			if v866.done and (now - v866.done > 1.5 or v862 <= v866.cash0 - 0.9 * v866.amount) or t1.Cash.expired(v866, now) then
				table.remove(holds, i)

				if t1.Cash.busy == v866 then
					t1.Cash.busy = nil
				end
			else
				n13 += v866.amount
			end
		end

		return n13
	end

	do
		t1.Cash.free = function(p211)
			return t1.Match.cash() - t1.Cash.held() - t1._n(p211)
		end
	end

	t1.Cash.name = function(p212)
		local v867 = t1.Cash.names[p212]

		if not v867 then
			v867 = t1._title(tostring(p212 or "Spend"))
		end

		return v867
	end

	do
		t1.Cash.wait = function(p213, p214)
			if not p213 then
				return
			end

			t1.Cash.waiters[p213] = true
			t1._alarm(p213, p214, p213 .. ":cash")
		end
	end

	do
		local function claim(p215, p216)
			local v869 = t1._owners[coroutine.running()]
			local v870 = t1._n(p215)
			local v871 = t1.Cash.held()
			local busy = t1.Cash.busy

			if busy then
				local now = os.clock()

				t1.Cash.wait(v869, busy.replied and 4.1 - (now - busy.replied) or math.min(13 - (now - busy.at), 2))

				return nil, "busy", busy.who
			end

			local v874 = t1.Match.cash()

			if v874 - v871 - t1._n(p216) < v870 then
				if v871 > 0 then
					t1.Cash.wait(v869, 1.6)
				end

				return nil, "cash"
			end

			local busy2 = {
				who = v869,
				amount = v870,
				at = os.clock(),
				cash0 = v874,
				thread = coroutine.running()
			}

			t1.Cash.holds[#t1.Cash.holds + 1] = busy2
			t1.Cash.busy = busy2

			return busy2
		end

		t1.Cash.claim = claim
	end

	t1.Cash.replied = function(p217)
		if p217 then
			p217.replied = os.clock()
		end
	end

	do
		t1.Cash.release = function(p218, p219)
			if not p218 then
				return
			end

			if p219 == false then
				p218.amount = 0
			end

			p218.replied = p218.replied or os.clock()
			p218.done = p218.done or os.clock()

			if t1.Cash.busy == p218 then
				t1.Cash.busy = nil
			end

			local waiters = t1.Cash.waiters

			if next(waiters) == nil then
				return
			end

			t1.Cash.waiters = {}

			for k in pairs(waiters) do
				if k ~= p218.who then
					t1._wake(k)
				end

				t1._alarm(k, 1.6, k .. ":cash")
			end
		end
	end

	t1.Cash.price = function(p220, p221)
		local v878 = t1.Cash.floor[p220]

		return v878 and math.max(t1._n(p221), v878) or p221
	end

	local function refused(p222, p223)
		if p223 then
			if p223.amount <= p223.cash0 then
				t1.Cash.floor[p222] = math.floor(p223.cash0) + 1

				return t1.Cash.floor[p222]
			end
		end
	end

	t1.Cash.refused = refused
	t1.Cash.busyText = function(p224)
		return "[WAITING] Awaiting " .. t1.Cash.name(p224) .. " | In Progress"
	end
	t1.Cash.value = function()
		return t15.AutoPlay and t15.AutoUpgrade and t15.UpgradeTiming == "Best Value"
	end
	t1.Cash.upgradeKeep = function(p225)
		if not t1.Cash.value() then
			return 0, nil
		end

		local plan = t1.Upg and t1.Upg.plan

		plan = plan and t1.Upg.plan[1]

		if plan and t1.Play.upgradeWins(p225, plan) then
			return t1._n(plan.cost), plan
		end

		return 0, nil
	end
	t1.Cash.deployKeep = function()
		local saving = t15.AutoPlay and t1.Play.saving

		if not saving then
			return 0
		end

		if t15.UpgradeTiming == "Deploy First" or t1._has(t15.DeployActions, "Save For Top Pick") or t15.DeployFill == "Fill" then
			return t1._n(saving.cost)
		end

		return 0
	end

	do
		t1.Cash.turn = function()
			local want = t1.Play.want

			if not t1.Cash.value() then
				if t15.AutoPlay and want and t1.Play.owner.running then
					local v883 = t1.Cash.free(t15.CashReserve)

					if t1._n(want.cost) <= v883 then
						return "play", want
					end
				end

				return "upgrade"
			end

			local running = want and t1.Play.owner.running and want or t1.Play.saving

			if not running or t1.Play.upgradeWins(running, t1.Upg and t1.Upg.plan and t1.Upg.plan[1]) then
				return "upgrade"
			end

			return "play", running
		end
	end

	t1.Play = {
		owner = {
			text = "[IDLE]"
		},
		fails = {},
		capped = {},
		done = false
	}

	local owner = t1.Play.owner

	t1._allWorkers[#t1._allWorkers + 1] = "play"
	t1.Play.upgradeWins = function(p226, p227)
		if p226 then
			if p227 and #t1.Match.towers() ~= 0 then
				local v886 = t1._n(p226.cost, 0)

				if v886 <= 0 or v886 == math.huge then
					v886 = t1.Data.placeCost(p226.id)
				end

				if v886 == math.huge then
					return true
				end

				local v887 = t1.Data.role(p226.id)

				if v887 == "Support" then
					return false
				end

				local v888 = t1.Data.worth(p226.id, 1) / math.max(v886, 1)
				local v889 = t1._n(p227.value)

				if v888 <= 0 or v889 <= 0 then
					return false
				end

				if v887 == "Farm" == (p227.role == "Farm") then
					return v889 > v888
				end

				local v890 = t1.Match.wavesLeft() < 6

				if p227.role == "Farm" then
					return not v890
				end

				return v890
			end
		end

		return false
	end
	t1.Play.count = function(p228)
		local n14 = 0

		for _, v in ipairs(t1.Match.towers()) do
			if v.id == p228 then
				n14 += 1
			end
		end

		return n14
	end
	t1.Play.groups = function(p229)
		local v894 = t1.Data.cfg(p229)
		local LimitGroups = v894

		LimitGroups = LimitGroups and (v894.LimitGroups or v894.LimitGroup)

		if type(LimitGroups) == "string" then
			return { LimitGroups }
		end

		return type(LimitGroups) == "table" and LimitGroups or {}
	end
	t1.Play.groupCap = function(p230)
		local TroopsLimitGroups = t1.dep("TroopsLimitGroups")
		local v897 = type(TroopsLimitGroups) == "table" and TroopsLimitGroups[p230]

		return type(v897) == "table" and tonumber(v897.Limit) or nil
	end

	do
		t1.Play.typeLimit = function(p231)
			local v898 = t1.Match.cap()

			for _, v in ipairs(t1.Play.groups(p231)) do
				local v901 = t1.Play.groupCap(v)

				if v901 and v901 < v898 then
					v898 = v901
				end
			end

			return v898
		end
	end

	do
		t1.Play.groupFull = function(p232)
			for _, v in ipairs(t1.Play.groups(p232)) do
				local v904 = t1.Play.groupCap(v)

				if not v904 then
					continue
				end

				local n15 = 0

				for _, v2 in ipairs(t1.Match.towers()) do
					if table.find(t1.Play.groups(v2.id), v) then
						n15 += 1
					end
				end

				if v904 <= n15 then
					return true
				end
			end

			return false
		end
	end

	t1.Play.full = function(p233)
		return t1.Match.maxedOut() or t1.Play.count(p233) >= t1.Play.typeLimit(p233) or t1.Play.groupFull(p233)
	end
	t1.Play.limit = function(p234)
		local huge = t1.Play.typeLimit(p234.id) or math.huge

		if not p234.slot then
			return huge
		end

		if t15.CustomPriority and t15["SlotPri" .. p234.slot] == "EXCLUDE" then
			return 0
		end

		local v909 = tonumber(t15["SlotLimit" .. p234.slot])

		if v909 then
			return math.min(huge, v909)
		end

		return huge
	end
	t1.Play.priority = function(p235)
		return tonumber(t15["SlotPri" .. p235]) or 99
	end
	t1.Play.cooldown = function()
		return 0
	end

	do
		local t72 = {
			Balanced = {
				Damage = 1,
				Farm = 2,
				Support = 3
			},
			["Damage First"] = {
				Damage = 1,
				Support = 2,
				Farm = 3
			},
			["Economy First"] = {
				Farm = 1,
				Damage = 2,
				Support = 3
			},
			["Spread Evenly"] = {
				Damage = 1,
				Farm = 1,
				Support = 1
			}
		}

		t1.Play.rarities = function()
			local SharedSettings = t1.mod("SharedSettings")

			return t1.Data.rarities(), type(SharedSettings) == "table" and type(SharedSettings.Rarities) == "table"
		end
		t1.Play.rarityOk = function(p236)
			local DeployRarities = t15.DeployRarities

			if type(DeployRarities) ~= "table" or #DeployRarities == 0 then
				return true
			end

			local v913 = t1.Data.rarity(p236)

			if v913 == "" or table.find(DeployRarities, v913) then
				return true
			end

			return not t1.Play.rarityActive()
		end
		t1.Play.rarityActive = function()
			local DeployRarities = t15.DeployRarities

			if type(DeployRarities) ~= "table" or #DeployRarities == 0 then
				return false
			end

			local v915 = t1.Play.rarities()

			for _, v in ipairs(v915) do
				if table.find(DeployRarities, v) then
					continue
				end

				return true
			end

			return false
		end
		t1.Play.names = function(p237)
			if type(p237) == "table" then
				return table.concat(p237, ", ")
			end

			return ""
		end
		t1.Play.progress = function()
			local n16 = 0
			local n17 = 0

			for _, v in ipairs(t1.Match.slots()) do
				if t1.Play.rarityOk(v.id) then
					local v922 = t1.Play.limit(v)
					local v923 = t1.Play.count(v.id)

					if v922 == math.huge then
						v922 = v923
					end

					n16 += math.min(v923, v922)
					n17 += v922
				end
			end

			return n16, n17
		end
		t1.Play.rank = function(p238)
			if t15.CustomPriority then
				return t1.Play.priority(p238.slot)
			end

			for i, v in ipairs(t1.Play.order(t1.Match.slots(), {})) do
				if v.slot == p238.slot then
					return i
				end
			end

			return 99
		end
		t1.Play.order = function(p239, p240)
			local t73 = {}

			for _, v in ipairs(p239) do
				if t1.Play.rarityOk(v.id) then
					t73[#t73 + 1] = v
				end
			end

			local Balanced = t72.Balanced or t72.Balanced
			local v930 = t15.DeployFill == "Fill"
			local n18 = 0

			for _, v in ipairs(p239) do
				if v.role == "Damage" then
					n18 += p240[v.id] or 0
				end
			end

			local function v934(p241)
				if p241.role == "Damage" and n18 > 0 then
					return 2
				end

				if p241.role == "Farm" and n18 > 0 then
					return 1
				end

				return Balanced[p241.role] or 3
			end

			table.sort(t73, function(p242, p243)
				local v935 = p240[p242.id] or 0
				local v936 = p240[p243.id] or 0

				if t15.CustomPriority then
					local v937 = t1.Play.priority(p242.slot)
					local v938 = t1.Play.priority(p243.slot)

					if v930 or v935 == v936 then
						if v937 == v938 then
							return p242.slot < p243.slot
						end

						return v937 < v938
					end

					return v935 < v936
				end

				local v939 = v934(p242)
				local v940 = v934(p243)

				if v939 ~= v940 then
					return v939 < v940
				end

				if not v930 then
					if v935 ~= v936 then
						return v935 < v936
					end
				end

				return p242.slot < p243.slot
			end)

			return t73
		end
	end

	t1.Play.savingSince = {}
	t1.Play.pick = function(p244)
		local t74 = {}

		for _, v in ipairs(p244) do
			t74[v.id] = (t74[v.id] or 0) + 1
		end

		local v944 = t1._owners[coroutine.running()] == "play"
		local unplaced = false

		local function v946(...)
			if v944 then
				t1.Play.unplaced = unplaced
			end

			return ...
		end

		local v947, v948, v949 = t1.Sell.phase()

		if v947 then
			return v946(nil, nil, "sold")
		end

		local v950 = t1.Match.slots()

		if #v950 == 0 then
			return v946(nil, nil, "empty")
		end

		local v951 = t1.Play.order(v950, t74)

		if #v951 == 0 then
			return v946(nil, nil, "rarity")
		end

		local v952 = t1.Match.cash()
		local v953 = t1._n(t15.CashReserve)
		local v954 = t1._has(t15.DeployActions, "Save For Top Pick")
		local v955 = t1._has(t15.DeployActions, "Skip Late Farms")
		local v956 = t1.Match.wavesLeft()
		local v957 = t1.Cash.value()
		local v958 = t15.DeployFill == "Fill"
		local v959
		local v960
		local v961
		local v962
		local v963

		for _, v in ipairs(v951) do
			local v966 = t1.Play.limit(v)
			local v967 = v.role == "Farm" and (v948 and t1.Sell.farmPicked(v.id) or v955 and v956 < 6)
			local v968 = (t74[v.id] or 0) < v966 and not v967 and not t1.Play.capped[v.id]

			if v968 then
				v968 = not (v949 and v949[v.name])
			end

			v968 = v968 and not t1.Play.full(v.id) and not t1.Play.unsaved(v)

			if v968 and t1.Play.fails[v.id] then
				local v969 = t1.Play.fails[v.id]

				if os.clock() < v969 then
					v963 = v963 or v

					continue
				end
			end

			if not v968 then
				continue
			end

			unplaced = true

			local v970 = t1.Play.cooldown(v.id)

			if v970 > 0 then
				v960 = v960 and math.min(v960, v970) or v970

				continue
			end

			local v971 = t1.Data.placeCost(v.id)

			v.cost = v971

			local v972, v973 = t1.Cash.upgradeKeep(v)

			if v971 <= v952 - v953 - v972 then
				table.clear(t1.Play.savingSince)

				return v946(v)
			end

			if v973 and v971 <= v952 - v953 then
				v961 = v961 or v973
			end

			if v958 and v971 < math.huge then
				if v961 then
					return v946(nil, nil, "upgrade", v961)
				end

				if not v973 then
					return v946(nil, v, "cash")
				end

				return v946(nil, nil, "short", v)
			end

			if v952 - v953 < v971 and v971 < math.huge then
				v962 = v962 or v
			end

			if not (not v957 or v954 or v959 or v973 or not (v971 < math.huge)) then
				v959 = v
			end

			if not v954 or v959 or v973 then
				continue
			end

			local now = t1.Play.savingSince[v.id] or os.clock()

			t1.Play.savingSince[v.id] = now

			local v975 = t1._n(t15.TopPickWait)

			if not (v975 <= 0) and not (os.clock() - now < v975) then
				v959 = v

				continue
			end

			if v975 > 0 then
				t1._alarm("play", v975 - (os.clock() - now) + 0.1, "play:toppick")
			end

			return v946(nil, v, "cash")
		end

		if v959 then
			return v946(nil, v959, "cash")
		end

		if v961 then
			return v946(nil, nil, "upgrade", v961)
		end

		if v960 then
			t1._alarm("play", v960 + 0.1, "play:cooldown")

			return v946(nil, nil, "cooldown", v960)
		end

		if v962 then
			return v946(nil, nil, "short", v962)
		end

		if not v963 then
			return v946(nil, nil, "done")
		end

		return v946(nil, nil, "blocked", v963)
	end

	local t75 = {
		["Smart Deploy"] = function(p245)
			return 1.3 - 0.6 * p245
		end
	}

	t1.Cover = {}

	do
		t1.Cover.share = function()
			return math.clamp(t1._n(t15.DeployCoverage, 100), 10, 100)
		end
	end

	t1.Cover.from = function()
		local CoverageFrom = t15.CoverageFrom

		if CoverageFrom == "Center" or CoverageFrom == "Last" then
			return CoverageFrom
		end

		return "Front"
	end
	t1.Cover.window = function()
		local v978 = t1.Cover.share()

		if v978 >= 100 then
			return nil
		end

		local v979 = v978 / 100
		local v980 = t1.Cover.from()
		local v981 = v980 == "Last" and 1 - v979 or v980 == "Center" and (1 - v979) / 2 or 0

		return v981, v981 + v979
	end
	t1.Cover.mode = function()
		return "Smart Deploy"
	end

	do
		t1.Cover.text = function()
			local v982 = t1.Cover.share()

			return v982 >= 100 and "Whole Lane" or t1.Cover.from() .. " " .. v982 .. "% Of Each Lane"
		end
	end

	t1.Cover.short = function()
		return t1.Cover.from() .. " " .. t1.Cover.share() .. "%"
	end
	t1.Cover.span = function()
		local v983, v984 = t1.Cover.window()

		if v983 then
			return math.floor(v983 * 100 + 0.5) .. "-" .. math.floor(v984 * 100 + 0.5) .. "%"
		end

		return "0-100%"
	end
	t1.Cover.inside = function(p246)
		local v985, v986 = t1.Cover.window()

		return not v985 or p246 == nil or p246 >= v985 - 1e-06 and p246 <= v986 + 1e-06
	end
	t1.Cover.key = function()
		return t1.Cover.share() .. ":" .. t1.Cover.from()
	end
	t1.Cover.weight = function(p247, p248)
		local v987, v988 = t1.Cover.window()

		if not v987 then
			return p248
		end

		local function v989(p249)
			if p249 < v987 - 1e-06 or v988 + 1e-06 < p249 then
				return 0
			end

			return p248(p249)
		end

		return v989
	end
	t18 = {
		reach = 24,
		corner = 35,
		farm = 2,
		touch = 1.6
	}
	t1.Plan = {
		ghosts = {},
		ghostFail = {}
	}
	t1.Plan.segDist = function(p250, p251, p252)
		local v990 = p252.X - p251.X
		local v991 = p252.Z - p251.Z
		local v992 = p250.X - p251.X
		local v993 = p250.Z - p251.Z
		local v994 = v990 * v990 + v991 * v991
		local v995, v996

		if v994 > 0 then
			v995 = math.clamp((v992 * v990 + v993 * v991) / v994, 0, 1) or 0
			v996 = v992 - v990 * v995
		else
			v995 = 0
			v996 = v992 - v990 * v995
		end

		local v997 = v993 - v991 * v995

		return math.sqrt(v996 * v996 + v997 * v997)
	end
	t1.Plan.laneDist = function(p253, p254)
		local huge = math.huge

		for _, path in ipairs(p253.paths) do
			local points = path.points

			for i = 1, #points - 1 do
				huge = math.min(huge, t1.Plan.segDist(p254, points[i], points[i + 1]))
			end
		end

		return huge
	end
	t1.Plan.offset = function(p255, p256, p257)
		local points = p255.points
		local t76 = {}
		local v1005 = #points
		local n19 = 0
		local v1007
		local n20 = 1
		local v1009 = v1005 + 0
		local v1010 = 1 - n20

		for i = 1, v1005 do
			if i > 1 then
				n19 += t1._flat(points[i] - points[i - 1]).Magnitude
			end

			local Unit

			if i < v1005 then
				local v1013 = t1._flat(points[i + 1] - points[i])

				if v1013.Magnitude > 0.001 then
					Unit = v1013.Unit
				end
			end

			local v1014 = points[i]

			if v1007 and Unit then
				local exitTo

				repeat
					local v1016 = Vector3.new(-v1007.Z, 0, v1007.X) * p257
					local v1017 = Vector3.new(-Unit.Z, 0, Unit.X) * p257
					local v1018 = math.deg(math.acos(math.clamp(v1007:Dot(Unit), -1, 1)))
					local v1019 = v1016 + v1017
					local v1020 = v1019.Magnitude > 0.001 and v1019.Unit:Dot(v1017) or 0

					if v1020 >= 0.5 then
						t76[#t76 + 1] = {
							pos = v1014 + v1019.Unit * (p256 / v1020),
							dist = n19,
							turn = v1018
						}
					else
						t76[#t76 + 1] = {
							pos = v1014 + v1016 * p256,
							dist = n19,
							turn = v1018
						}
						t76[#t76 + 1] = {
							pos = v1014 + v1017 * p256,
							dist = n19,
							turn = v1018
						}
					end

					exitTo = nil

					while true do
						v1007 = Unit or v1007
						v1010 += n20

						local v1021, v1022, v1023

						if n20 <= 0 then
							if v1010 >= v1009 then
								v1021 = v1010

								if v1021 > 1 then
									n19 += t1._flat(points[v1021] - points[v1021 - 1]).Magnitude
								end

								Unit = nil

								if v1021 < v1005 then
									v1022 = t1._flat(points[v1021 + 1] - points[v1021])

									if v1022.Magnitude > 0.001 then
										Unit = v1022.Unit
									end
								end

								v1014 = points[v1021]

								if not Unit then
									v1023 = #t76 + 1
									t76[v1023] = {
										pos = v1014 + Vector3.new(-v1007.Z, 0, v1007.X) * p257 * p256,
										dist = n19,
										turn = 0
									}

									continue
								end

								exitTo = 1

								break
							end
						elseif v1010 <= v1009 then
							v1021 = v1010

							if v1021 > 1 then
								n19 += t1._flat(points[v1021] - points[v1021 - 1]).Magnitude
							end

							Unit = nil

							if v1021 < v1005 then
								v1022 = t1._flat(points[v1021 + 1] - points[v1021])

								if v1022.Magnitude > 0.001 then
									Unit = v1022.Unit
								end
							end

							v1014 = points[v1021]

							if not Unit then
								v1023 = #t76 + 1
								t76[v1023] = {
									pos = v1014 + Vector3.new(-v1007.Z, 0, v1007.X) * p257 * p256,
									dist = n19,
									turn = 0
								}

								continue
							end

							exitTo = 1

							break
						end

						break
					end
				until exitTo ~= 1

				return t76
			else
				if v1007 or Unit then
					local v1024 = v1007 or Unit

					t76[#t76 + 1] = {
						pos = v1014 + Vector3.new(-v1024.Z, 0, v1024.X) * p257 * p256,
						dist = n19,
						turn = 0
					}
				end

				v1007 = Unit or v1007
			end
		end

		return t76
	end

	do
		t1.Plan.slots = function()
			local v1025 = t1.Paths.get()

			if not v1025 then
				return nil
			end

			local Plan = t1.Plan
			local v1027 = t1.Place.rowPitch()
			local v1028 = v1027 / 2 + 0.1
			local slotKey = tostring(v1025) .. ":" .. v1027 .. ":" .. tostring(t1.Place.roadBlocks())

			if Plan._slotKey == slotKey and Plan._slots then
				return Plan._slots
			end

			local v1030 = t1.Match.mapId()
			local n21 = 0

			local function v1032(p258)
				n21 += p258

				if n21 < 120 then
					return true
				end

				n21 = 0
				task.wait()

				return t1.Running and t1.Match.mapId() == v1030
			end

			local slots = {}
			local t77 = {}
			local v1035 = (v1027 * 0.9) ^ 2

			local function v1036(p259)
				local v1037 = math.floor(p259.X / v1027)
				local v1038 = math.floor(p259.Z / v1027)

				for i = -1, 1 do
					for i2 = -1, 1 do
						local ipairs_ = ipairs
						local v1042 = t77[v1037 + i .. ":" .. v1038 + i2] or {}

						for _, v in ipairs_(v1042) do
							local v1045 = v.pos - p259

							if v1045.X * v1045.X + v1045.Z * v1045.Z < v1035 then
								return true
							end
						end
					end
				end

				return false
			end

			local n22 = 0

			for _, path in ipairs(v1025.paths) do
				n22 += math.max(#path.points - 1, 0)
			end

			for _, path in ipairs(v1025.paths) do
				for i = -1, 1, 2 do
					local t78 = {}

					for i2 = 1, #path.samples, 4 do
						local v1054 = path.samples[i2]
						local dir = v1054.dir or Vector3.new(0, 0, 1)
						local v1056 = Vector3.new(-dir.Z, 0, dir.X) * i

						for i3 = 0, t18.reach, 0.5 do
							local v1058 = v1054.pos + v1056 * i3
							local v1059 = t1.Place.open(v1058.X, v1058.Z)

							if v1032(2) then
								if not v1059 then
									continue
								end

								t78[#t78 + 1] = i3

								break
							end

							return nil
						end
					end

					if #t78 > 0 then
						table.sort(t78)

						local v1060 = t78[math.ceil(#t78 / 2)] + v1028

						for i2, v in ipairs({
							v1060,
							v1060 + v1027,
							v1060 + t18.farm * v1027
						}) do
							local t79 = {}
							local v1064 = t1.Plan.offset(path, v, i)
							local t80 = {}
							local n23 = 0

							for i3, v2 in ipairs(v1064) do
								if i3 > 1 then
									n23 += t1._flat(v2.pos - v1064[i3 - 1].pos).Magnitude
								end

								t80[i3] = n23
							end

							local t81 = {}

							for i3, v2 in ipairs(v1064) do
								if t18.corner <= v2.turn then
									t81[#t81 + 1] = t80[i3]
								end
							end

							local v1072 = 4 + math.ceil(n22 / 16 + #t81 / 32)
							local v1073 = v1027 / 2

							for i3 = 1, #v1064 - 1 do
								local v1075 = v1064[i3]
								local v1076 = v1064[i3 + 1]
								local Magnitude = t1._flat(v1076.pos - v1075.pos).Magnitude

								while v1073 <= Magnitude do
									local v1078 = Magnitude > 0 and v1073 / Magnitude or 0
									local v1079 = v1075.pos:Lerp(v1076.pos, v1078)
									local v1080 = t1.Place.open(v1079.X, v1079.Z)

									if v1080 and math.abs(v1080.Y - v1079.Y) < 6 and v1060 - 0.5 <= t1.Plan.laneDist(v1025, v1080) and not v1036(v1080) and not t1.Place.inBounds(v1080) then
										local v1081 = t80[i3] + v1073
										local v1082 = false

										for _, v2 in ipairs(t81) do
											if math.abs(v2 - v1081) <= v1027 * 1.5 then
												v1082 = true

												break
											end
										end

										local t82 = {
											pos = v1080,
											key = "plan:" .. math.floor(v1080.X * 2) .. ":" .. math.floor(v1080.Z * 2),
											lane = i2,
											path = path.index,
											sign = i,
											corner = v1082,
											chain = t79,
											progress = math.clamp((v1075.dist + (v1076.dist - v1075.dist) * v1078) / path.length, 0, 1)
										}

										t79[#t79 + 1] = t82
										t82.ci = #t79

										local v1086 = math.floor(v1080.X / v1027) .. ":" .. math.floor(v1080.Z / v1027)

										t77[v1086] = t77[v1086] or {}
										table.insert(t77[v1086], t82)
										slots[#slots + 1] = t82
									end

									v1073 += v1027

									if v1032(v1072) then
										continue
									end

									return nil
								end

								v1073 -= Magnitude
							end
						end
					end
				end
			end

			Plan._slotKey = slotKey
			Plan._slots = slots

			return slots
		end
	end

	do
		t1.Plan.reach = function(p260, p261, p262)
			p260.inr = p260.inr or {}

			local v1087 = math.floor(p261 * 2)
			local v1088 = p260.inr[v1087]

			if v1088 then
				return v1088
			end

			local t83 = {}
			local t84 = {}
			local v1091 = t1._flat(p260.pos)
			local v1092 = p261 * p261

			for i, v in ipairs(p262) do
				local v1095 = t1._flat(v.pos) - v1091

				if v1095.X * v1095.X + v1095.Z * v1095.Z <= v1092 then
					t83[#t83 + 1] = i

					local v1096 = t84[v.path] or {}

					t84[v.path] = v1096
					v1096[#v1096 + 1] = v.dist
				end
			end

			local n24 = 0

			for _, v in pairs(t84) do
				table.sort(v)
				n24 += 1

				for i = 2, #v do
					if v[i] - v[i - 1] > 5 then
						n24 += 1
					end
				end
			end

			local t85 = {
				list = t83,
				passes = n24
			}

			p260.inr[v1087] = t85

			return t85
		end
	end

	t1.Plan.weights = function(p263, p264)
		local v1102 = t1.Paths.get()

		if not v1102 then
			return nil
		end

		local samples = v1102.samples
		local v1104 = t1.Cover.weight(p264, t75[p264] or t75["Smart Deploy"])
		local v1105, v1106 = t1.Cover.window()
		local v1107 = t1.Paths.selected()
		local t86 = {}

		for _, path in ipairs(v1102.paths) do
			if not v1107 or v1107[path.index] then
				t86[path.pathIndex] = path.index
			end
		end

		local t87 = {}
		local t88 = {}
		local t89 = {}

		for i, sample in ipairs(samples) do
			local v1116 = false
			local pairs_ = pairs
			local walkers = sample.walkers or {}

			for k in pairs_(walkers) do
				if t86[k] then
					v1116 = true
				end
			end

			t89[i] = v1116 and (not v1105 or sample.progress >= v1105 - 1e-06 and sample.progress <= v1106 + 1e-06)

			local v1120 = v1116

			if v1120 then
				v1120 = v1104(sample.progress) * (sample.w or 1)
			end

			t87[i] = v1120 or 0
			t88[i] = 0
		end

		for _, v in ipairs(p263) do
			if v.pos and t1.Data.role(v.id) ~= "Farm" then
				local v1123 = math.max(v.range or t1.Data.range(v.id, v.level), 4)
				local v1124 = t1._flat(v.pos)
				local v1125 = v1123 * v1123

				for i, sample in ipairs(samples) do
					if t87[i] > 0 or t89[i] then
						local v1128 = t1._flat(sample.pos) - v1124

						if v1128.X * v1128.X + v1128.Z * v1128.Z <= v1125 then
							t88[i] += 1
							t87[i] *= 0.5
						end
					end
				end
			end
		end

		local t90 = {}
		local n25 = 0
		local n26 = 0

		for i in ipairs(samples) do
			if t89[i] then
				n25 += 1

				if t88[i] > 0 then
					n26 += 1
				end
			end
		end

		for k, v in pairs(t86) do
			local n27 = 0
			local n28 = 0

			for i, sample in ipairs(samples) do
				if t89[i] and sample.walkers[k] then
					n27 += 1

					if t88[i] > 0 then
						n28 += 1
					end
				end
			end

			t90[v] = {
				num = k,
				total = n27,
				covered = n28,
				share = n27 > 0 and n28 / n27 or 1
			}
		end

		return {
			samples = samples,
			base = t87,
			hits = t88,
			want = t89,
			shares = t90,
			all = n25 > 0 and n26 / n25 or 1
		}
	end
	t1.Plan.coverage = function()
		local Plan = t1.Plan
		local v1140 = t1.Match.towers()
		local v1141 = t1.Cover.mode()
		local covKey = #v1140 .. ":" .. t1.Paths.selKey() .. ":" .. t1.Cover.key() .. ":" .. t1.Paths.rev .. ":" .. tostring(v1141)

		if Plan._covKey == covKey then
			if os.clock() - (Plan._covAt or 0) < 2 then
				return Plan._cov
			end
		end

		local v1143 = t1.Plan.weights(v1140, v1141)
		local now = os.clock()
		local cov = v1143 and {
			shares = v1143.shares,
			all = v1143.all,
			block = t1.Plan.blockSpan(v1140)
		}

		Plan._covKey = covKey
		Plan._covAt = now
		Plan._cov = cov

		return Plan._cov
	end
	t1.Plan.blockSpan = function(p265)
		local v1146
		local v1147
		local n29 = 0
		local t91 = {}

		for _, v in ipairs(p265) do
			if v.pos and t1.Data.role(v.id) ~= "Farm" then
				local v1152 = t1.Paths.nearest(v.pos)

				if v1152 and v1152.progress then
					n29 += 1
					v1146 = math.min(v1146 or 1, v1152.progress)
					v1147 = math.max(v1147 or 0, v1152.progress)

					if v1152.path then
						t91[v1152.path] = true
					end
				end
			end
		end

		if n29 == 0 then
			return nil
		end

		local t92 = {}

		for k in pairs(t91) do
			t92[#t92 + 1] = k
		end

		table.sort(t92)

		return {
			n = n29,
			lo = v1146,
			hi = v1147,
			paths = t92
		}
	end
	t1.Plan.coverText = function()
		local v1155 = t1.Plan.coverage()

		if not v1155 then
			return ""
		end

		local t93 = {}

		for k in pairs(v1155.shares) do
			t93[#t93 + 1] = k
		end

		table.sort(t93)

		local t94 = {}

		for _, v in ipairs(t93) do
			t94[#t94 + 1] = "Path " .. v .. " | " .. math.floor(v1155.shares[v].share * 100 + 0.5) .. "%"
		end

		if #t93 > 1 then
			t94[#t94 + 1] = "Paths " .. table.concat(t93, "+") .. " | " .. math.floor(v1155.all * 100 + 0.5) .. "%"
		end

		local block = v1155.block

		if block then
			local v1162 = #block.paths > 0

			if v1162 then
				v1162 = (#block.paths > 1 and "Paths " or "Path ") .. table.concat(block.paths, "+") .. " "
			end

			t94[#t94 + 1] = "Block | " .. (v1162 or "") .. math.floor(block.lo * 100) .. "-" .. math.ceil(block.hi * 100) .. "% | " .. block.n .. (block.n == 1 and " Unit" or " Units")
		end

		return #t94 > 0 and "\n" .. table.concat(t94, "\n") or ""
	end
	t1.Plan.savedPoints = function()
		local v1163 = type(t15.Positions) == "table"

		if v1163 then
			v1163 = t15.Positions[t1.Match.mapId() or ""]
		end

		local t95 = {}
		local v1165 = type(v1163) == "table" and v1163 or {}

		for _, v in pairs(v1165) do
			local ipairs_ = ipairs
			local v1169 = type(v) == "table" and v or {}

			for _, v2 in ipairs_(v1169) do
				if type(v2) == "table" then
					t95[#t95 + 1] = Vector3.new(t1._n(v2[1]), t1._n(v2[2]), t1._n(v2[3]))
				end
			end
		end

		return t95
	end

	do
		t1.Plan.near = function(p266, p267)
			local huge = math.huge
			local v1173 = t1._flat(p267)

			for _, v in ipairs(p266) do
				huge = math.min(huge, (t1._flat(v) - v1173).Magnitude)
			end

			return huge
		end
	end

	do
		t1.Plan.onHill = function(p268, p269, p270)
			local v1176 = t1._flat(p269)
			local v1177 = (p270 * 0.8) ^ 2

			for _, v in ipairs(p268) do
				local v1180 = t1._flat(v.pos) - v1176

				if v1180.X * v1180.X + v1180.Z * v1180.Z <= v1177 and v.pos.Y - 1.5 < p269.Y then
					return v.hill
				end
			end

			return nil
		end
	end

	t1.Plan.spot = function(p271, p272, p273, p274)
		local v1181 = t1.Plan.slots()

		if not v1181 then
			return nil, "map"
		end

		t1.Paths.watch()

		local v1182 = t1.Plan.weights(p272, p274)

		if not v1182 then
			return nil, "map"
		end

		local samples = v1182.samples
		local base = v1182.base
		local v1185 = t1.Data.profile(p271.id, p271.entry)
		local role = v1185.role
		local v1187 = t1.Place.rowPitch()
		local v1188 = t1.Cover.window()
		local v1189
		local n30 = 0

		for k, share in pairs(v1182.shares) do
			n30 += 1

			if share.total > 0 and share.covered == 0 and (not v1189 or k < v1189) then
				v1189 = k
			end
		end

		if n30 < 2 or role == "Farm" then
			v1189 = nil
		end

		if v1189 then
			local v1193 = v1182.shares[v1189].num

			base = table.clone(base)

			for i, sample in ipairs(samples) do
				if sample.walkers[v1193] then
					base[i] *= 3
				end
			end
		end

		local v1196 = t1.Place.hillSpots()
		local t96 = {}
		local t97 = {}
		local t98 = {}
		local t99 = {}
		local t100 = {}
		local t101 = {}
		local t102 = {}

		for _, v in ipairs(p272) do
			if v.pos then
				local v1206 = t1.Data.role(v.id)

				if v1206 == "Farm" then
					t99[#t99 + 1] = v.pos
				else
					t98[#t98 + 1] = v.pos

					local v1207 = #v1196 > 0 and t1.Plan.onHill(v1196, v.pos, v1187)

					if v1207 then
						t97[#t97 + 1] = v.pos
						t102[v1207] = true
					else
						t96[#t96 + 1] = v.pos
					end
				end

				if v1206 == "Damage" then
					t100[#t100 + 1] = v.pos

					local v1208 = t1.Paths.nearest(v.pos)

					t101[#t100] = v1208 and v1208.walkers or {}
				end
			end
		end

		local v1209

		if #t98 > 0 then
			local vector3 = Vector3.zero

			for _, v in ipairs(t98) do
				vector3 += v
			end

			v1209 = vector3 / #t98
		end

		local progress

		for i, sample in ipairs(samples) do
			if v1182.want[i] and v1182.hits[i] > 0 and (not progress or sample.progress < progress) then
				progress = sample.progress
			end
		end

		local v1216 = false
		local v1217 = false

		if role ~= "Farm" then
			local huge = math.huge
			local v1219 = false

			for _, v in ipairs(t1.Match.slots()) do
				if v.role ~= "Farm" and v.role ~= "Support" and v.id ~= p271.id and not t1.Data.hill(v.id) then
					local v1222 = t1.Data.profile(v.id, v.entry)
					local v1223 = t1.Play.count(v.id) < t1.Play.limit(v)

					if v1222.range < huge then
						huge = v1222.range
						v1219 = v1223
					end

					if v1223 then
						if v1185.dps < v1222.dps then
							v1217 = true
						end
					end
				end
			end

			v1216 = v1219 and v1185.range >= huge * 1.6
		end

		local v1224 = role == "Support" and not v1185.hold and #t100 > 0
		local t103 = {}

		if v1185.hill then
			for _, v in ipairs(v1196) do
				t103[#t103 + 1] = v
			end
		else
			for _, v in ipairs(v1181) do
				if role == "Farm" == (v.lane == 3) then
					t103[#t103 + 1] = v
				end
			end

			if v1185.hybrid and role ~= "Farm" then
				for _, v in ipairs(v1196) do
					t103[#t103 + 1] = v
				end
			end
		end

		if #t103 == 0 then
			return nil, "none"
		end

		if v1188 and not v1224 then
			local t104 = {}

			for _, v in ipairs(t103) do
				if v.progress and t1.Cover.inside(v.progress) then
					t104[#t104 + 1] = v
				end
			end

			if #t104 == 0 then
				local v1235
				local v1236 = role == "Farm" and "space" or "full"

				return v1235, v1236
			end

			t103 = t104
		end

		local v1237 = t1.Plan.savedPoints()
		local t105 = {}

		local function v1239(p275)
			local v1240 = t105[p275]

			if v1240 then
				return v1240[1], v1240[2], v1240[3]
			end

			local v1241 = t1.Plan.reach(p275, v1185.range, samples)
			local n31 = 0
			local n32 = 0

			for _, v in ipairs(v1241.list) do
				local v1246 = base[v]

				n31 += v1246

				if progress and samples[v].progress <= progress + 0.02 then
					n32 += v1246
				end
			end

			t105[p275] = {
				n31,
				n32,
				v1241.passes
			}

			return n31, n32, v1241.passes
		end

		local t106 = {}

		for i, v in ipairs(t103) do
			if not t1.Place.isRefused(v.key) and (#v1237 == 0 or v1187 <= t1.Plan.near(v1237, v.pos)) then
				local v1250
				local v1251

				if role ~= "Farm" then
					if v1224 then
						local n33 = 0
						local t107 = {}
						local n34 = 0

						for i2, v2 in ipairs(t100) do
							if (t1._flat(v2) - t1._flat(v.pos)).Magnitude <= v1185.range then
								n33 += 1

								for k in pairs(t101[i2]) do
									t107[k] = true
								end
							end
						end

						for _ in pairs(t107) do
							n34 += 1
						end

						if n33 > 0 then
							v1250 = n33 * 10 + n34 * 5 - t1.Plan.near({ v1209 }, v.pos) * 0.05
							v1251 = n33 .. " In Aura"
						end
					else
						local v1259, v1260, v1261 = v1239(v)

						if v1259 > 0 then
							local v1262 = 1 + (v1185.area and 0.3 or 0.1) * math.min(v1261 - 1, 3)

							if v.corner and v1185.area then
								v1262 *= 1.15
							end

							if v.lane == 1 and v1216 then
								v1262 *= 0.75
							elseif not (v.lane ~= 2 or v1216) then
								v1262 *= 0.9
							end

							if v.hill then
								if v.edge then
									v1262 *= 1.15
								end

								if t102[v.hill] then
									v1262 *= 1.1
								end
							end

							if v1185.hybrid then
								if #(v.hill and t97 or t96) == 0 and #(v.hill and t96 or t97) > 0 then
									v1262 *= 0.8
								end
							end

							if v1217 and v1261 >= 2 then
								v1262 *= 0.85
							end

							if (v1185.hold or v1185.summon) and progress then
								v1262 *= 1 + 0.6 * v1260 / v1259
							end

							v1250 = v1259 * v1262

							local t108 = { v.hill and "Hill" or "Lane " .. tostring(v.lane) }

							if v.hill and v.edge then
								t108[#t108 + 1] = "Front Row"
							end

							if v1189 then
								t108[#t108 + 1] = "Path " .. v1189 .. " Uncovered"
							end

							if v.corner then
								t108[#t108 + 1] = "Corner"
							end

							if v1261 >= 2 then
								t108[#t108 + 1] = v1261 .. " Passes"
							end

							if (v1185.hold or v1185.summon) and v1260 > 0 then
								t108[#t108 + 1] = "Road Entry"
							end

							if v1188 then
								t108[#t108 + 1] = "In Coverage " .. t1.Cover.span()
							end

							v1251 = table.concat(t108, ", ")
						end
					end
				elseif #t99 > 0 then
					v1250 = -t1.Plan.near(t99, v.pos)
					v1251 = "Back Row, Beside Farms"
				elseif #t98 > 0 and v1188 then
					v1250 = -t1.Plan.near(t98, v.pos)
					v1251 = "Back Row, Behind Block"
				elseif #t98 > 0 then
					v1250 = math.min(t1.Plan.near(t98, v.pos), 80)
					v1251 = "Back Row, Away From Block"
				else
					v1250 = v.progress or 0
					v1251 = "Back Row"
				end

				if v1250 then
					t106[#t106 + 1] = {
						c = v,
						score = v1250,
						why = v1251
					}
				end
			end

			if i % 100 == 0 then
				task.wait()
			end
		end

		if #t106 == 0 then
			local v1264
			local v1265 = role == "Farm" and "space" or "full"

			return v1264, v1265
		end

		if not (role == "Farm" or v1224) then
			for _, v in ipairs(t106) do
				local c = v.c

				if #(c.hill and t97 or t96) == 0 then
					if c.chain then
						for i = -2, 2 do
							local v1270 = i ~= 0 and c.chain[c.ci + i]

							if v1270 and t1.Cover.inside(v1270.progress) then
								v.score += 0.5 * v1239(v1270)
							end
						end
					else
						local ipairs_ = ipairs
						local nb = c.nb or {}

						for _, v2 in ipairs_(nb) do
							if t1.Cover.inside(v2.progress) then
								v.score += 0.5 * v1239(v2)
							end
						end
					end
				end
			end
		end

		table.sort(t106, function(p276, p277)
			if p276.score == p277.score then
				return p276.c.key < p277.c.key
			end

			return p276.score > p277.score
		end)

		local v1275 = t18.touch * v1187
		local v1276 = t1.Data.radius(p271.id)
		local v1277 = t1.Place.gap()

		local function v1278(p278)
			local n35 = 0

			for _, v in ipairs(t106) do
				local hill = role == "Farm" and t99 or v.c.hill and t97 or t96

				if not p278 or #hill == 0 or t1.Plan.near(hill, v.c.pos) <= v1275 then
					n35 += 1

					if n35 > 40 then
						return nil
					end

					local v1283, v1284 = t1.Place.check(v.c.pos, p271.id, v1276, p273, v1277)

					if not v1283 then
						continue
					end

					v.at = v1284

					return v
				end
			end

			return nil
		end

		local v1285 = not v1189 and v1278(true) or nil or v1278(false)

		if not v1285 then
			return nil, "space"
		end

		local t109 = {
			pos = v1285.at or v1285.c.pos,
			key = v1285.c.key,
			why = v1285.why
		}

		return t109
	end
	t18.pod = {
		{
			0,
			0
		},
		{
			-1,
			0,
			1
		},
		{
			1,
			0,
			1
		},
		{
			-0.5,
			1,
			2,
			1
		},
		{
			0.5,
			1,
			1,
			3
		},
		{
			2,
			0,
			3
		},
		{
			1.5,
			1,
			3,
			6
		},
		{
			0,
			2,
			4,
			5
		},
		{
			1,
			2,
			5,
			7
		},
		{
			-1,
			2,
			4
		}
	}
	t18.caps = {
		5,
		7,
		10
	}
	t18.tries = 40
	t18.PATTERNS = {
		Honeycomb = {
			a = {
				1,
				0
			},
			b = {
				0.5,
				0.866
			},
			sites = { {
				0,
				0,
				{
					{
						0,
						0.48497422611928565
					},
					{
						0.42,
						0.24248711305964282
					},
					{
						0.42,
						-0.24248711305964282
					},
					{
						0,
						-0.48497422611928565
					},
					{
						-0.42,
						-0.24248711305964282
					},
					{
						-0.42,
						0.24248711305964282
					}
				}
			} }
		},
		Square = {
			a = {
				1,
				0
			},
			b = {
				0,
				1
			},
			sites = { {
				0,
				0,
				{
					{
						0.42,
						0.42
					},
					{
						0.42,
						-0.42
					},
					{
						-0.42,
						-0.42
					},
					{
						-0.42,
						0.42
					}
				}
			} }
		},
		Diamond = {
			a = {
				1.414,
				0
			},
			b = {
				0.707,
				0.707
			},
			sites = { {
				0,
				0,
				{
					{
						0.6,
						0
					},
					{
						0,
						-0.6
					},
					{
						-0.6,
						0
					},
					{
						0,
						0.6
					}
				}
			} }
		},
		Brick = {
			a = {
				1.7,
				0
			},
			b = {
				0.85,
				1
			},
			sites = { {
				0,
				0,
				{
					{
						0.78,
						0.42
					},
					{
						0.78,
						-0.42
					},
					{
						-0.78,
						-0.42
					},
					{
						-0.78,
						0.42
					}
				}
			} }
		},
		Triangle = {
			a = {
				1.8,
				0
			},
			b = {
				0.9,
				1.5588
			},
			sites = {
				{
					0.9,
					0.5196,
					{
						{
							-0.738,
							-0.42607199999999995
						},
						{
							0.738,
							-0.42607199999999995
						},
						{
							0,
							0.8521439999999999
						}
					}
				},
				{
					1.8,
					1.0392,
					{
						{
							0,
							-0.8521439999999999
						},
						{
							0.738,
							0.42607199999999995
						},
						{
							-0.738,
							0.42607199999999995
						}
					}
				}
			}
		}
	}
	t18.PATTERN_LIST = {
		"Honeycomb",
		"Square",
		"Diamond",
		"Brick",
		"Triangle",
		"Random"
	}
	t1.Plan.design = function()
		local GridDesign = t15.GridDesign

		if not (GridDesign == "Random" or t18.PATTERNS[GridDesign]) then
			GridDesign = "Honeycomb"
		end

		return GridDesign, false
	end
	t1.Plan.midRange = function()
		local t110 = {}

		for _, v in ipairs(t1.Match.slots()) do
			if v.role ~= "Farm" and v.role ~= "Support" and not t1.Data.hill(v.id) and t1.Play.rarityOk(v.id) then
				t110[#t110 + 1] = t1.Data.range(v.id, 1)
			end
		end

		if #t110 == 0 then
			return 12, 12
		end

		table.sort(t110)

		return math.max(t110[math.ceil(#t110 / 2)], 4), math.max(t110[1], 4)
	end
	t1.Plan.hillRange = function()
		local t111 = {}

		for _, v in ipairs(t1.Match.slots()) do
			if v.role ~= "Farm" and v.role ~= "Support" and (t1.Data.hill(v.id) or t1.Data.hybrid(v.id)) and t1.Play.rarityOk(v.id) then
				t111[#t111 + 1] = t1.Data.range(v.id, 1)
			end
		end

		if #t111 == 0 then
			return 12
		end

		table.sort(t111)

		return math.max(t111[math.ceil(#t111 / 2)], 4)
	end

	do
		t1.Plan.hillsUsed = function(p279, p280)
			local v1294 = p280 or t1.Place.hillSpots()
			local t112 = {}
			local n36 = 0
			local v1297 = t1.Place.rowPitch()
			local v1298 = p279 or {}

			for _, v in ipairs(v1298) do
				local pos = v.pos and t1.Plan.onHill(v1294, v.pos, v1297)

				if pos and not t112[pos] then
					n36 += 1
					t112[pos] = true
				end
			end

			return t112, n36
		end
	end

	do
		t1.Plan.dead = function()
			local Plan = t1.Plan
			local v1303 = tostring(t1.Match.mapId()) .. ":" .. tostring(t1.Match.roundId) .. ":" .. t1.Cover.key() .. ":" .. tostring(t1.Place.roadBlocks())

			if not Plan._dead or Plan._dead.key ~= v1303 then
				Plan._dead = {
					key = v1303,
					set = {}
				}
			end

			return Plan._dead.set
		end
	end

	t1.Plan.copies = function(p281)
		local n37 = 0

		for _, v in ipairs(t1.Match.slots()) do
			if v.role ~= "Farm" and t1.Data.hill(v.id) == true == p281 and t1.Play.rarityOk(v.id) then
				n37 += math.min(t1.Play.limit(v), 6)
			end
		end

		return math.max(n37, 1)
	end
	t1.Plan.hillPitch = function(p282)
		local t113 = {}

		for _, v in ipairs(t1.Match.slots()) do
			if (t1.Data.hill(v.id) or t1.Data.hybrid(v.id)) and t1.Play.rarityOk(v.id) then
				t113[#t113 + 1] = t1.Data.radius(v.id)
			end
		end

		if #t113 == 0 then
			return t1.Place.rowPitch(p282)
		end

		table.sort(t113)

		local n38 = 1.3
		local v1311 = t113[math.ceil(#t113 / 2)] * 2
		local v1312 = p282

		return math.max(n38, v1311 * (1 + (v1312 or t1.Place.gap())) + 0.1)
	end

	do
		t1.Plan.legs = function(p283)
			local v1313 = t1.Paths.get()
			local t114 = {}
			local huge = math.huge

			if not v1313 then
				return t114, huge
			end

			local v1316 = t1._flat(p283)

			for _, path in ipairs(v1313.paths) do
				local points = path.points

				for i = 1, #points - 1 do
					local v1321 = t1._flat(points[i])
					local v1322 = t1._flat(points[i + 1]) - v1321
					local v1323 = v1322:Dot(v1322)
					local v1324 = v1323 > 0 and v1321 + v1322 * math.clamp((v1316 - v1321):Dot(v1322) / v1323, 0, 1) or v1321
					local Magnitude = (v1316 - v1324).Magnitude

					if Magnitude > 0.001 then
						t114[#t114 + 1] = {
							d = Magnitude,
							v = (v1316 - v1324) / Magnitude
						}
					end

					huge = math.min(huge, Magnitude)
				end
			end

			return t114, huge
		end
	end

	t1.Plan.frame = function(p284, p285)
		local v1326, v1327 = t1.Plan.legs(p284.pos)
		local v1328

		for _, v in ipairs(v1326) do
			if v.d == v1327 then
				v1328 = v.v

				break
			end
		end

		if not v1328 or v1327 < 0.5 then
			return nil
		end

		return {
			e = p284.pos - v1328 * p285,
			t = Vector3.new(-v1328.Z, 0, v1328.X),
			n = v1328,
			ld = v1327 - p285,
			c = p284,
			hill = p284.hill
		}
	end
	t1.Plan.shift = function(p286, p287)
		return {
			e = p286.e + p286.n * p287,
			t = p286.t,
			n = p286.n,
			ld = p286.ld + p287,
			c = p286.c,
			hill = p286.hill
		}
	end
	t1.Plan.toFrame = function(p288, p289)
		local v1331 = t1._flat(p289 - p288.e)

		return v1331:Dot(p288.t), v1331:Dot(p288.n)
	end
	t1.Plan.fromFrame = function(p290, p291, p292)
		return p290.e + p290.t * p291 + p290.n * p292
	end
	t1.Plan.curl = function(p293, p294)
		local v1332 = ((t1.Paths.get() or {}).paths or {})[p293.path]
		local samples = v1332 and v1332.samples

		if not samples or #samples < 3 then
			return 0
		end

		if not v1332._cum then
			local cum = { 0 }

			for i = 2, #samples do
				local v1336 = t1._flat(samples[i - 1].dir)
				local v1337 = t1._flat(samples[i].dir)
				local vector3 = Vector3.new(-v1336.Z, 0, v1336.X)

				cum[i] = cum[i - 1] + math.atan2(v1337:Dot(vector3), v1337:Dot(v1336))
			end

			v1332._cum = cum
		end

		local v1339 = p293.progress * v1332.length

		local function v1340(p295)
			local n39 = 1
			local v1342 = #samples

			while n39 < v1342 do
				local v1343 = (n39 + v1342) // 2

				if samples[v1343].dist < p295 then
					n39 = v1343 + 1
				else
					v1342 = v1343
				end
			end

			return n39
		end

		return (v1332._cum[v1340(v1339 + p294)] - v1332._cum[v1340(v1339 - p294)]) * p293.sign
	end
	t1.Plan.anchors = function(p296, p297)
		local v1344 = t1.Plan.slots()

		if not v1344 then
			return nil
		end

		local Plan = t1.Plan
		local v1346 = t1.Place.rowPitch()
		local ancKey = tostring(Plan._slotKey) .. ":" .. t1.Cover.key() .. ":" .. t1.Paths.selKey() .. ":" .. math.floor(p297 * 2)

		if Plan._ancKey == ancKey and Plan._anc then
			return Plan._anc, Plan._bend
		end

		local v1348 = t1.Cover.window()
		local v1349 = v1346 / 2 + 0.1
		local t115 = {}

		for i, v in ipairs(v1344) do
			if v.lane == 1 and v.progress and (not v1348 or t1.Cover.inside(v.progress)) then
				if v._f == nil then
					v._f = t1.Plan.frame(v, v1349) or false
				end

				local _f = v._f

				if _f then
					if v._pod == nil then
						local v1354 = t1.Plan.fromFrame(_f, 0, v1346 * 0.85)
						local v1355 = t1.Place.open(v1354.X, v1354.Z)

						v._pod = v1355 and math.abs(v1355.Y - _f.e.Y) < 6 and {
							pos = v1355
						} or false
					end

					local v1356 = t1.Plan.reach(v._pod or v, p297, p296.samples)
					local t116 = {}
					local n40 = 0

					for _, v2 in ipairs(v1356.list) do
						if p296.want[v2] and p296.base[v2] > 0 then
							t116[#t116 + 1] = v2
							n40 += p296.base[v2]
						end
					end

					local v1361 = 1 + 0.5 * math.clamp(t1.Plan.curl(v, p297) / 1.5707963267948966, -1, 1)

					if n40 > 0 then
						t115[#t115 + 1] = {
							c = v,
							f = _f,
							list = t116,
							score = n40,
							passes = v1356.passes,
							m = v1361
						}
					end
				end
			end

			if i % 100 == 0 then
				task.wait()
			end
		end

		local t117 = {}
		local paths = (t1.Paths.get() or {}).paths or {}

		for _, path in ipairs(paths) do
			t117[path.index] = path.length
		end

		local anc = {}
		local v1367 = (v1346 * 4) ^ 2
		local v1368 = v1346 * 5
		local v1369 = table.clone(p296.base)

		local function v1370(p298)
			for _, v in ipairs(anc) do
				local v1373 = t1._flat(v.c.pos - p298.c.pos)
				local v1374 = v.c.path == p298.c.path and t117[p298.c.path]

				if v1373.X * v1373.X + v1373.Z * v1373.Z < v1367 or v1374 and math.abs(v.c.progress - p298.c.progress) * v1374 < v1368 then
					return false
				end
			end

			return true
		end

		while #anc < 6 do
			local v1375
			local n41 = 0

			for _, v in ipairs(t115) do
				if not v.out then
					if v1370(v) then
						local n42 = 0

						for _, v2 in ipairs(v.list) do
							n42 += v1369[v2]
						end

						local v1382 = n42 * v.m

						if not v1375 or n41 + 1e-06 < v1382 or n41 - 1e-06 < v1382 and (v1375.passes < v.passes or v.passes == v1375.passes and v.c.key < v1375.c.key) then
							v1375 = v
							n41 = v1382
						end
					else
						v.out = true
					end
				end
			end

			if not v1375 or n41 <= 0 then
				break
			end

			v1375.out = true
			v1375.f.m = v1375.m
			anc[#anc + 1] = v1375.f

			for _, v in ipairs(v1375.list) do
				v1369[v] *= 0.5
			end
		end

		local v1385
		local t118

		for _, v in ipairs(t115) do
			if v.c.corner then
				local v1389 = t1.Plan.bendFrame(v.c, v1349, v1346)

				if v1389 and (not t118 or t118[1] < v1389.legs or v1389.legs == t118[1] and t118[2] < v.passes) then
					t118 = {
						v1389.legs,
						v.passes
					}
					v1385 = v1389
				end
			end
		end

		Plan._ancKey = ancKey
		Plan._anc = anc
		Plan._bend = v1385

		return anc, v1385
	end
	t1.Plan.bendFrame = function(p299, p300, p301)
		local v1390, v1391 = t1.Plan.legs(p299.pos)
		local vector3 = Vector3.zero
		local n43 = 0

		for _, v in ipairs(v1390) do
			if v.d <= v1391 + p301 * 0.5 then
				vector3 += v.v
				n43 += 1
			end
		end

		if n43 == 0 or vector3.Magnitude < 0.001 then
			local v1396 = t1.Plan.frame(p299, p300)

			if v1396 then
				v1396.legs = 0
			end

			return v1396
		end

		local Unit = vector3.Unit

		return {
			e = p299.pos - Unit * p300,
			t = Vector3.new(-Unit.Z, 0, Unit.X),
			n = Unit,
			ld = v1391 - p300,
			c = p299,
			legs = n43
		}
	end
	t1.Plan.hillFrames = function(p302, p303, p304, p305)
		local v1398 = t1.Place.hillSpots()
		local Plan = t1.Plan
		local hfKey = tostring(t1.Place._hillKey) .. ":" .. t1.Cover.key() .. ":" .. t1.Paths.selKey() .. ":" .. math.floor(p303 * 2)

		if Plan._hfKey ~= hfKey or not Plan._hf then
			local v1401 = t1.Cover.window()
			local t119 = {}

			for i, v in ipairs(v1398) do
				if v.edge and (not v1401 or v.progress and t1.Cover.inside(v.progress)) then
					local n44 = 0

					for _, v2 in ipairs(t1.Plan.reach(v, p303, p302.samples).list) do
						if p302.want[v2] then
							n44 += p302.base[v2]
						end
					end

					local v1408 = t119[v.hill]

					if n44 > 0 and (not v1408 or v1408.score < n44) then
						t119[v.hill] = {
							c = v,
							score = n44
						}
					end
				end

				if i % 150 == 0 then
					task.wait()
				end
			end

			local t120 = {}

			for _, v in pairs(t119) do
				t120[#t120 + 1] = v
			end

			table.sort(t120, function(p306, p307)
				if p306.score == p307.score then
					return p306.c.key < p307.c.key
				end

				return p306.score > p307.score
			end)

			local hf = {}
			local v1413 = t1.Place.rowPitch() / 2 + 0.1
			local _, v1415 = t1.Place.folders()
			local descendants = v1415 and v1415:GetDescendants() or {}

			for _, v in ipairs(t120) do
				local v1419 = t1.Plan.frame(v.c, v1413)

				if v1419 then
					local v1420 = descendants[v.c.hill]

					if v1420 and v1420:IsA("BasePart") and math.abs(v1420.CFrame.UpVector.Y) >= 0.9 then
						local CFrame_ = v1420.CFrame
						local Size = v1420.Size
						local v1423 = t1._flat(v.c.pos - CFrame_.Position)
						local v1424
						local v1425
						local v1426

						for _, v2 in ipairs({
							{
								CFrame_.RightVector,
								Size.X / 2,
								Size.Z / 2
							},
							{
								-CFrame_.RightVector,
								Size.X / 2,
								Size.Z / 2
							},
							{
								CFrame_.LookVector,
								Size.Z / 2,
								Size.X / 2
							},
							{
								-CFrame_.LookVector,
								Size.Z / 2,
								Size.X / 2
							}
						}) do
							local v1429 = t1._flat(v2[1])

							if v1429.Magnitude > 0.5 then
								local Unit = v1429.Unit

								if v1424 then
									local v1431 = Unit:Dot(v1419.n)

									if not (v1424:Dot(v1419.n) < v1431) then
										continue
									end
								end

								v1425 = v2[2]
								v1426 = v2[3]
								v1424 = Unit
							end
						end

						local vector3 = v1424 and Vector3.new(-v1424.Z, 0, v1424.X)

						if v1424 and math.abs(v1423:Dot(v1424)) <= v1425 + 0.5 and math.abs(v1423:Dot(vector3)) <= v1426 + 0.5 then
							v1419.n = v1424
							v1419.t = vector3
							v1419.e = v.c.pos - v1424 * (v1423:Dot(v1424) + v1425)
						end
					end

					v1419.score = v.score
					hf[#hf + 1] = v1419
				end
			end

			Plan._hfKey = hfKey
			Plan._hf = hf
		end

		local v1433 = table.clone(Plan._hf)
		local t121 = {}
		local v1435 = t1.Plan.hillsUsed(p305, v1398)

		for i, v in ipairs(v1433) do
			t121[v] = {
				v1435[v.hill] and 0 or 1,
				p304 and t1._flat(v.e - p304).Magnitude or i
			}
		end

		table.sort(v1433, function(p308, p309)
			local v1438 = t121[p308]
			local v1439 = t121[p309]

			if v1438[1] == v1439[1] then
				return v1438[2] < v1439[2]
			end

			return v1438[1] < v1439[1]
		end)

		return v1433
	end
	t1.Plan.podPoint = function(p310, p311, p312, p313)
		local v1440 = t18.pod[p310]
		local v1441 = v1440[1]
		local v1442 = v1440[2]
		local v1443 = v1440[3]
		local v1444 = v1440[4]
		local v1445 = v1443 and p312[v1443]
		local v1446 = v1444 and p312[v1444]

		if v1442 == 0 then
			local v1447 = p311 + 0.1

			if v1445 then
				local v1448 = (v1445.r + p311) * (1 + p313) + 0.1
				local v1449 = v1447 - v1445.b
				local v1450 = math.sqrt(math.max(v1448 * v1448 - v1449 * v1449, 0))

				return v1445.a + (v1441 > t18.pod[v1443][1] and v1450 or -v1450), v1447
			end

			return v1441 * (2 * p311 * (1 + p313) + 0.1), v1447
		end

		local v1451, v1452

		if v1445 and v1446 then
			local v1453 = (v1445.r + p311) * (1 + p313) + 0.1
			local v1454 = (v1446.r + p311) * (1 + p313) + 0.1
			local v1455 = v1446.a - v1445.a
			local v1456 = v1446.b - v1445.b
			local v1457 = math.sqrt(v1455 * v1455 + v1456 * v1456)

			if v1457 > 0.001 and v1457 < v1453 + v1454 then
				if math.abs(v1453 - v1454) < v1457 then
					local v1458 = (v1453 * v1453 - v1454 * v1454 + v1457 * v1457) / (2 * v1457)
					local v1459 = math.sqrt(math.max(v1453 * v1453 - v1458 * v1458, 0))
					local v1460 = v1445.a + v1455 * v1458 / v1457
					local v1461 = v1445.b + v1456 * v1458 / v1457
					local v1462 = -v1456 / v1457 * v1459
					local v1463 = v1455 / v1457 * v1459

					if v1463 >= 0 then
						return v1460 + v1462, v1461 + v1463
					end

					return v1460 - v1462, v1461 - v1463
				end
			end

			v1451 = v1445
			v1452 = v1443 or v1444
		else
			v1451 = v1445 or v1446
			v1452 = v1445 and v1443 or v1444

			if not v1451 then
				local v1464 = 2 * p311 * (1 + p313) + 0.1

				return v1441 * v1464, p311 + 0.1 + v1442 * v1464 * 0.866
			end
		end

		local v1465 = (v1451.r + p311) * (1 + p313) + 0.1
		local v1466 = v1441 - t18.pod[v1452][1]
		local v1467 = (v1442 - t18.pod[v1452][2]) * 0.866
		local v1468 = math.sqrt(v1466 * v1466 + v1467 * v1467)

		return v1451.a + v1465 * v1466 / v1468, v1451.b + v1465 * v1467 / v1468
	end
	t1.Plan.podState = function(p314, p315, p316)
		local t122 = {}
		local t123 = {}
		local n45 = 0

		for i = 1, #t18.pod do
			for i2, v in ipairs(p315) do
				if not t123[i2] then
					local v1475, v1476 = t1.Plan.toFrame(p314, v.pos)

					if v1476 > -2 and v1476 < 18 and math.abs(v1475) < 20 then
						local v1477, v1478 = t1.Plan.podPoint(i, v.r, t122, p316)

						if (v1477 - v1475) ^ 2 + (v1478 - v1476) ^ 2 <= 0.5625 then
							n45 += 1
							t122[i] = {
								a = v1475,
								b = v1476,
								r = v.r
							}
							t123[i2] = true

							break
						end
					end
				end
			end
		end

		if n45 < #p315 then
			for i = 1, #t18.pod do
				if not t122[i] then
					for i2, v in ipairs(p315) do
						if not t123[i2] then
							local v1482, v1483 = t1.Plan.toFrame(p314, v.pos)
							local v1484, v1485 = t1.Plan.podPoint(i, v.r, {}, p316)

							if (v1484 - v1482) ^ 2 + (v1485 - v1483) ^ 2 <= v.r * v.r then
								n45 += 1
								t122[i] = {
									a = v1482,
									b = v1483,
									r = v.r
								}
								t123[i2] = true

								break
							end
						end
					end
				end
			end
		end

		return t122, n45
	end
	t1.Plan.capOf = function(p317)
		for _, cap in ipairs(t18.caps) do
			if p317 <= cap then
				return cap
			end
		end

		return t18.caps[#t18.caps]
	end
	t1.Plan.gridNodes = function(p318, p319, p320, p321, p322, p323)
		local t124 = {}
		local v1489 = p318 and p321 * 0.866 or p321
		local t125 = {}

		for i = 0, p320 * 2 do
			t125[#t125 + 1] = i == 0 and 0 or i % 2 == 1 and (i + 1) / 2 or -i / 2
		end

		local function v1492(p324, p325)
			local v1493 = #t124 + 1
			local v1495 = p318 and p325 % 2 == 1 and 0.5 or 0
			local t126 = {
				(p324 + v1495) * p321,
				p321 / 2 + 0.1 + p325 * v1489
			}

			t124[v1493] = t126
		end

		if not p323 then
			for _, v in ipairs(t125) do
				for i = 0, p319 - 1 do
					v1492(v, p322 and p319 - 1 - i or i)
				end
			end

			return t124
		end

		local v1500 = p319 > 1 and (p322 and 0 or p319 - 1)

		v1500 = v1500 or nil

		local function v1501(p326, p327)
			for i = 0, p319 - 1 do
				local v1503 = p322 and p319 - 1 - i or i

				if v1503 ~= v1500 then
					for i2 = p326, p327 do
						v1492(t125[i2], v1503)
					end
				end
			end
		end

		local v1505 = math.min(p323, #t125)

		v1501(1, v1505)
		v1501(v1505 + 1, #t125)

		if v1500 then
			for _, v in ipairs(t125) do
				v1492(v, v1500)
			end
		end

		return t124
	end
	t1.Plan.gridDepth = function(p328, p329, p330, p331)
		return math.max(1, math.floor((p331 - 0.5 - p328.ld - p329 / 2) / p330) + 1)
	end

	do
		t1.Plan.taken = function(p332, p333, p334, p335, p336)
			local v1508 = t1._flat(t1.Plan.fromFrame(p332, p333, p334))

			for _, v in ipairs(p335) do
				local v1511 = t1._flat(v.pos) - v1508

				if v1511.X * v1511.X + v1511.Z * v1511.Z < p336 * p336 then
					return true
				end
			end

			return false
		end
	end

	t1.Plan.fit = function(p337, p338, p339, p340)
		local v1512 = t1.Plan.fromFrame(p338, p339, p340)

		if not t1.Place.clear(v1512, p337.r, p337.placed, p337.gap) then
			local rejects = t1.Place.rejects or {}
			local Place = t1.Place
			local clear = rejects.clear or 0

			Place.rejects = rejects
			rejects.clear = clear + 1

			return nil
		end

		local v1516 = t1.Plan.dead()
		local v1517 = (p337.cls or "g") .. (p338.hill and "H" or "G") .. ":" .. math.floor(v1512.X * 2) .. ":" .. math.floor(v1512.Z * 2)
		local v1518 = p337.lo and not p337.aura

		if v1516[v1517] or v1518 and v1516["c" .. v1517] then
			return nil
		end

		if not p338.hill and t1.Plan.laneDist(p337.data, v1512) < p338.ld - 0.5 then
			return nil
		end

		p337.tries += 1

		if t18.tries < p337.tries then
			return nil
		end

		local v1519 = t1.Place.ground(v1512.X, v1512.Z, p337.rec.id)

		if not v1519 or (p338.hill and p337.cls ~= "h" and 1.5 or 6) <= math.abs(v1519.Y - p338.e.Y) then
			v1516[v1517] = true

			return nil
		end

		if v1518 then
			local v1520 = t1.Paths.nearest(v1519)

			if not v1520 or not v1520.progress or not t1.Cover.inside(v1520.progress) then
				v1516["c" .. v1517] = true

				return nil
			end
		end

		local v1521 = "grid:" .. math.floor(v1519.X * 2) .. ":" .. math.floor(v1519.Z * 2)

		if t1.Place.isRefused(v1521) then
			return nil
		end

		if t1.Place.check(v1519, p337.rec.id, p337.r, p337.placed, p337.gap) then
			return v1519, v1521
		end

		return nil
	end
	t1.Plan.honeyTry = function(p341, p342, p343)
		local t127 = {}

		for i, v in ipairs(p342) do
			local v1525, v1526 = t1.Plan.podState(v, p341.placed, p341.gap)

			t127[i] = {
				at = v1525,
				n = v1526
			}
		end

		local t128 = {}

		if p341.aura then
			local t129 = {}

			for i in ipairs(p342) do
				if t127[i].n > 0 then
					t129[#t129 + 1] = i
				end
			end

			table.sort(t129, function(p344, p345)
				if t127[p344].n == t127[p345].n then
					return p344 < p345
				end

				return t127[p344].n > t127[p345].n
			end)

			for _, v in ipairs(t129) do
				t128[#t128 + 1] = {
					v,
					#t18.pod
				}
			end
		elseif p341.value then
			local t130 = {}

			for i, v in ipairs(p342) do
				local v1535 = t127[i]

				for i2 = 1, #t18.pod do
					if not v1535.at[i2] then
						local v1537, v1538 = t1.Plan.podPoint(i2, p341.r, v1535.at, p341.gap)

						t130[#t130 + 1] = {
							i = i,
							v = p341.value(t1.Plan.fromFrame(v, v1537, v1538)) * (v.m or 1)
						}

						break
					end
				end
			end

			table.sort(t130, function(p346, p347)
				if math.abs(p346.v - p347.v) > 1e-06 then
					return p346.v > p347.v
				end

				return p346.i < p347.i
			end)

			for _, v in ipairs(t130) do
				local i = v.i
				local v1542 = t127[v.i]

				for i2 = 1, #t18.pod do
					if v1542.at[i2] then
						continue
					end

					local v1544, v1545 = t1.Plan.podPoint(i2, p341.r, v1542.at, p341.gap)
					local v1546, v1547 = t1.Plan.fit(p341, p342[i], v1544, v1545)

					if v1546 then
						return {
							pos = v1546,
							key = v1547,
							why = p343 .. " " .. i .. " " .. v1542.n + 1 .. "/" .. t1.Plan.capOf(v1542.n + 1)
						}
					end

					if not (t18.tries < p341.tries) then
						continue
					end

					return nil, "space"
				end
			end

			return nil, "space"
		end

		local caps = p341.lo and {
			3,
			5,
			7,
			10
		} or t18.caps

		for _, cap in ipairs(caps) do
			for i in ipairs(p342) do
				t128[#t128 + 1] = {
					i,
					cap
				}
			end
		end

		local t131 = {}

		for _, v in ipairs(t128) do
			local v1555 = v[1]
			local v1556 = v[2]
			local v1557 = t127[v1555]

			if v1557.n < v1556 then
				for i = 1, v1556 do
					if v1557.at[i] or t131[v1555 * 100 + i] then
						continue
					end

					t131[v1555 * 100 + i] = true

					local v1559, v1560 = t1.Plan.podPoint(i, p341.r, v1557.at, p341.gap)
					local v1561, v1562 = t1.Plan.fit(p341, p342[v1555], v1559, v1560)

					if not v1561 then
						if not (t18.tries < p341.tries) then
							continue
						end

						return nil, "space"
					end

					local t132 = {
						pos = v1561,
						key = v1562,
						why = p343 .. " " .. v1555 .. " " .. v1557.n + 1 .. "/" .. (p341.aura and t1.Plan.capOf(v1557.n + 1) or v1556)
					}

					return t132
				end
			end
		end

		return nil, "space"
	end

	do
		t1.Plan.blockTry = function(p348, p349, p350, p351, p352)
			local v1564 = p350 and p352 * 0.866 or p352
			local v1565 = math.ceil(math.sqrt(p348.copies))

			for i, v in ipairs(p349) do
				local v1568 = p348.hill and math.min(v1565, 4) or math.min(v1565, t1.Plan.gridDepth(v, p352, v1564, p348.range))
				local v1569 = t1.Plan.gridNodes(p350, v1568, math.ceil(p348.copies / v1568) + 1, p352, p348.long, math.ceil(p348.copies / v1568))
				local n46 = 0

				for _, v2 in ipairs(v1569) do
					if t1.Plan.taken(v, v2[1], v2[2], p348.placed, p352 * 0.45) then
						n46 += 1
					end
				end

				for _, v2 in ipairs(v1569) do
					if t1.Plan.taken(v, v2[1], v2[2], p348.placed, p352 * 0.45) then
						continue
					end

					local v1575, v1576 = t1.Plan.fit(p348, v, v2[1], v2[2])

					if v1575 then
						return {
							pos = v1575,
							key = v1576,
							why = p351 .. (p348.hill and " Hill " .. i or i > 1 and " Area " .. i or "") .. " " .. math.ceil((n46 + 1) / v1568) .. "x" .. v1568
						}
					end

					if t18.tries < p348.tries then
						return nil, "space"
					end
				end
			end

			return nil, "space"
		end
	end

	t1.Plan.cornerNodes = function(p353, p354, p355)
		if p353._wrap and p353._wrapP == p354 then
			return p353._wrap
		end

		local t133 = {}

		for _, v in ipairs(t1.Plan.gridNodes(false, math.min(t1.Plan.gridDepth(p353, p354, p354, p355), 3), 2, p354)) do
			t133[#t133 + 1] = {
				v[1],
				v[2]
			}
		end

		local v1580 = (p354 * 8) ^ 2
		local v1581 = t1.Plan.slots() or {}

		for _, v in ipairs(v1581) do
			if v.lane ~= 3 and v.path == p353.c.path and v.sign == p353.c.sign then
				local v1584, v1585 = t1.Plan.toFrame(p353, v.pos)

				if v1584 * v1584 + v1585 * v1585 <= v1580 then
					t133[#t133 + 1] = {
						v1584,
						v1585
					}
				end
			end
		end

		local v1586 = p354 / 2 + 0.1

		table.sort(t133, function(p356, p357)
			local v1587 = p356[1] * p356[1] + (p356[2] - v1586) ^ 2
			local v1588 = p357[1] * p357[1] + (p357[2] - v1586) ^ 2

			if v1587 == v1588 then
				return p356[1] < p357[1]
			end

			return v1587 < v1588
		end)

		local wrap = {}
		local v1590 = (p354 * 0.9) ^ 2

		for _, v in ipairs(t133) do
			local v1593 = true

			for _, v2 in ipairs(wrap) do
				if (v[1] - v2[1]) ^ 2 + (v[2] - v2[2]) ^ 2 < v1590 then
					v1593 = false

					break
				end
			end

			if v1593 then
				wrap[#wrap + 1] = v
			end
		end

		p353._wrap = wrap
		p353._wrapP = p354

		return wrap
	end

	do
		t1.Plan.cornerTry = function(p358, p359, p360)
			local pitch = p358.pitch
			local areaLeft = p358.area and 0 or p358.areaLeft

			for i, v in ipairs(t1.Plan.cornerNodes(p359, pitch, p358.range)) do
				if t1.Plan.taken(p359, v[1], v[2], p358.placed, pitch * 0.45) then
					continue
				end

				if areaLeft > 0 then
					areaLeft -= 1

					continue
				end

				local v1600, v1601 = t1.Plan.fit(p358, p359, v[1], v[2])

				if v1600 then
					return {
						pos = v1600,
						key = v1601,
						why = p360 .. " Cell " .. i
					}
				end

				if t18.tries < p358.tries then
					return nil, "space"
				end
			end

			return nil, "space"
		end
	end

	do
		t1.Plan.mirror = function(p361)
			if p361._m ~= nil then
				return p361._m or nil
			end

			local v1602 = t1.Paths.nearest(p361.c.pos)
			local v1603
			local v1604 = (t1.Place.rowPitch() * 2) ^ 2

			if v1602 then
				local v1605 = v1602.pos - t1._flat(p361.c.pos - v1602.pos)
				local ipairs_ = ipairs
				local v1607 = t1.Plan.slots() or {}

				for _, v in ipairs_(v1607) do
					if v.lane == 1 and v.path == p361.c.path and v.sign ~= p361.c.sign then
						local v1610 = t1._flat(v.pos - v1605)
						local v1611 = v1610.X * v1610.X + v1610.Z * v1610.Z

						if v1611 < v1604 then
							v1603 = v
							v1604 = v1611
						end
					end
				end
			end

			p361._m = v1603 and t1.Plan.frame(v1603, t1.Place.rowPitch() / 2 + 0.1) or false

			return p361._m or nil
		end
	end

	t1.Plan.sidesTry = function(p362, p363, p364)
		local pitch = p362.pitch

		for _, v in ipairs(p363) do
			local v1615 = t1.Plan.mirror(v)
			local v1616 = t1.Plan.gridNodes(false, math.min(2, t1.Plan.gridDepth(v, pitch, pitch, p362.range)), math.ceil(p362.copies / 4) + 1, pitch)
			local t134 = {
				v,
				v1615
			}
			local t135 = {
				0,
				0
			}

			for i, v2 in ipairs(t134) do
				for _, v3 in ipairs(v1616) do
					if t1.Plan.taken(v2, v3[1], v3[2], p362.placed, pitch * 0.45) then
						t135[i] += 1
					end
				end
			end

			local v1623 = v1615 and t135[2] < t135[1] and 2 or 1

			for _, v2 in ipairs({
				v1623,
				3 - v1623
			}) do
				local v1626 = t134[v2]

				if not v1626 then
					continue
				end

				for _, v3 in ipairs(v1616) do
					if t1.Plan.taken(v1626, v3[1], v3[2], p362.placed, pitch * 0.45) then
						continue
					end

					local v1629, v1630 = t1.Plan.fit(p362, v1626, v3[1], v3[2])

					if not v1629 then
						if t18.tries < p362.tries then
							return nil, "space"
						end

						continue
					end

					t135[v2] += 1

					return {
						pos = v1629,
						key = v1630,
						why = p364 .. " " .. t135[1] .. "+" .. t135[2]
					}
				end
			end
		end

		return nil, "space"
	end
	t1.Plan.grid = function(p365, p366, p367, p368, p369, p370)
		local v1631 = t1.Paths.get()

		if not v1631 or not t1.Plan.slots() then
			return nil, "map"
		end

		t1.Paths.watch()

		local v1632 = t1.Plan.weights({}, p368)

		if not v1632 then
			return nil, "map"
		end

		local v1633 = t1.Data.profile(p365.id, p365.entry)
		local v1634 = t1.Place.rowPitch()
		local v1635, v1636 = t1.Plan.midRange()
		local t136 = {
			rec = p365,
			data = v1631,
			placed = p367,
			gap = t1.Place.gap(),
			r = t1.Data.radius(p365.id),
			pitch = v1634,
			range = v1635,
			lo = t1.Cover.window(),
			tries = 0,
			aura = v1633.role == "Support" and not v1633.hold,
			area = v1633.area,
			long = v1633.role ~= "Farm" and v1633.range >= v1636 * 1.4,
			areaLeft = 0,
			cls = v1633.hill and "h" or v1633.hybrid and "y" or "g"
		}

		if not (v1633.role == "Farm" or t136.aura) then
			local v1638 = math.max(t1._n(v1633.range, v1635), 4) ^ 2
			local samples = v1632.samples

			t136.value = function(p371)
				local v1640 = t1._flat(p371)
				local n47 = 0

				for i, sample in ipairs(samples) do
					if v1632.want[i] and v1632.base[i] > 0 then
						local v1644 = t1._flat(sample.pos) - v1640

						if v1644.X * v1644.X + v1644.Z * v1644.Z <= v1638 then
							n47 += v1632.base[i]
						end
					end
				end

				return n47
			end
		end

		if not v1633.area then
			if p369 == "Corner Wrap" then
				for _, v in ipairs(t1.Match.slots()) do
					if v.id ~= p365.id and v.role ~= "Farm" and t1.Play.rarityOk(v.id) and t1.Data.profile(v.id, v.entry).area then
						t136.areaLeft += math.max(math.min(t1.Play.limit(v), 6) - t1.Play.count(v.id), 0)
					end
				end
			end
		end

		local v1647, v1648 = t1.Plan.anchors(v1632, v1635)

		if not v1647 then
			return nil, "map"
		end

		local v1649 = (p370 and "Auto: " or "") .. (p369 == "Honeycomb" and "Honeycomb" or "Grid " .. p369)
		local v1650 = v1633.hill and { true } or v1633.hybrid and v1633.role ~= "Farm" and {
			false,
			true
		} or { false }
		local s4 = "none"

		for _, v in ipairs(v1650) do
			local v1654
			local v1655

			t136.hill = v
			t136.tries = 0

			if v then
				local v1656 = p369 == "Corner Wrap" or p369 == "Both Sides"

				if v1656 then
					v1656 = (v1648 or v1647[1] or {}).e
				end

				v1656 = v1656 or nil

				local v1657 = t1.Plan.hillFrames(v1632, t1.Plan.hillRange(), v1656, p366)

				t136.copies = t1.Plan.copies(true)

				if #v1657 > 0 then
					if p369 == "Honeycomb" then
						v1654, v1655 = t1.Plan.honeyTry(t136, v1657, v1649 .. " Hill")
					else
						v1654, v1655 = t1.Plan.blockTry(t136, v1657, p369 == "Staggered", v1649, t1.Plan.hillPitch())
					end
				elseif #t1.Place.hillSpots() > 0 then
					v1655 = "full"
				end
			elseif #v1647 == 0 then
				v1655 = v1633.role == "Farm" and "space" or "full"
			elseif v1633.role == "Farm" then
				t136.copies = t1.Plan.copies(false)

				local t137 = {}
				local v1659 = math.min(math.ceil(math.sqrt(t136.copies)), 4)

				for _, v2 in ipairs(v1647) do
					t137[#t137 + 1] = t1.Plan.shift(v2, p369 == "Honeycomb" and v1634 * 2.75 or math.min(v1659, t1.Plan.gridDepth(v2, v1634, v1634, v1635)) * v1634)
				end

				if p369 == "Honeycomb" then
					v1654, v1655 = t1.Plan.honeyTry(t136, t137, v1649 .. " Farms")
				else
					t136.copies = 6
					t136.long = false
					v1654, v1655 = t1.Plan.blockTry(t136, t137, false, v1649 .. " Farm Row", v1634)
				end
			else
				t136.copies = t1.Plan.copies(false)

				if p369 == "Honeycomb" then
					v1654, v1655 = t1.Plan.honeyTry(t136, v1647, v1649 .. " Pod")
				elseif p369 == "Corner Wrap" then
					v1654, v1655 = t1.Plan.cornerTry(t136, v1648 or v1647[1], v1649)
				elseif p369 == "Both Sides" then
					v1654, v1655 = t1.Plan.sidesTry(t136, v1647, v1649)
				else
					v1654, v1655 = t1.Plan.blockTry(t136, v1647, p369 == "Staggered", v1649, v1634)
				end
			end

			if not v1654 then
				if v1655 then
					if s4 ~= "space" then
						s4 = v1655
					end
				end

				continue
			end

			if not v then
				local _, v1663 = t1.Plan.hillsUsed(p366)

				if v1663 > 0 then
					v1654.why ..= " | Hill " .. v1663
				end
			end

			return v1654
		end

		return nil, s4
	end

	do
		t1.Play.savedList = function(p372)
			local v1664 = type(t15.Positions) == "table"

			if v1664 then
				v1664 = t15.Positions[t1.Match.mapId() or ""]
			end

			local v1665 = type(v1664) == "table" and p372 and v1664[p372]

			return type(v1665) == "table" and v1665 or nil, v1664
		end
	end

	t1.Play.savedSpot = function(p373, p374, p375)
		local v1666 = t1.Play.savedList(p373.id)

		if not v1666 or #v1666 == 0 then
			return nil, false
		end

		local v1667 = t1.Data.radius(p373.id)
		local v1668 = t1.Place.gap()
		local v1669 = math.max(1.3, v1667 * 2 * (1 + v1668) + 0.1)
		local t138 = {}
		local t139 = {}
		local t140 = {}

		for i, v in ipairs(v1666) do
			t138[i] = Vector3.new(t1._n(v[1]), t1._n(v[2]), t1._n(v[3]))
			t139[i] = 0
			t140[i] = i
		end

		local v1675 = p375 or t1.Match.towers()

		for _, v in ipairs(v1675) do
			if v.id == p373.id and v.pos then
				local v1678
				local v1679

				for i, v2 in ipairs(t138) do
					local Magnitude = (t1._flat(v.pos) - t1._flat(v2)).Magnitude

					if not v1679 or Magnitude < v1679 then
						v1678 = i
						v1679 = Magnitude
					end
				end

				t139[v1678] += 1
			end
		end

		table.sort(t140, function(p376, p377)
			if t139[p376] == t139[p377] then
				return p376 < p377
			end

			return t139[p376] < t139[p377]
		end)

		local n48 = 0

		for _, v in ipairs(t140) do
			local v1686 = t138[v]
			local v1687 = "saved:" .. math.floor(v1686.X * 4) .. ":" .. math.floor(v1686.Z * 4)

			if not t1.Place.isRefused(v1687) and t1.Place.clear(v1686, v1667, p374) then
				return {
					pos = v1686,
					key = v1687
				}, true
			end

			for i = 1, 4 do
				local v1689 = v1669 * i
				local v1690 = math.max(6, math.floor(6.2831853071795862 * v1689 / v1669))

				for i2 = 0, v1690 - 1 do
					local v1692 = i2 / v1690 * 2 * math.pi
					local v1693 = v1686.X + math.cos(v1692) * v1689
					local v1694 = v1686.Z + math.sin(v1692) * v1689
					local v1695 = "saved:" .. math.floor(v1693 * 4) .. ":" .. math.floor(v1694 * 4)

					if not t1.Place.isRefused(v1695) then
						local v1696 = t1.Place.ground(v1693, v1694, p373.id)

						if v1696 and t1.Place.clear(v1696, v1667, p374, v1668) and t1.Place.valid(v1696, p373.id) then
							return {
								pos = v1696,
								key = v1695
							}, true
						end
					end

					n48 += 1

					if n48 % 20 == 0 then
						task.wait()
					end
				end
			end
		end

		return nil, true
	end
	t1.Play.unsaved = function(p378)
		if t15.PlaceMode ~= "Set Positions" then
			return false
		end

		local v1697, v1698 = t1.Play.savedList(p378.id)

		if type(v1698) ~= "table" or next(v1698) == nil then
			return false
		end

		return not v1697 or #v1697 == 0
	end
	t1.Plan.roadEdge = function(p379, p380)
		local t141 = {}

		for _, path in ipairs(p379.paths) do
			for i = -1, 1, 2 do
				for i2 = 1, #path.samples, 4 do
					local v1704 = path.samples[i2]
					local dir = v1704.dir or Vector3.new(0, 0, 1)
					local v1706 = Vector3.new(-dir.Z, 0, dir.X) * i

					for i3 = 0, t18.reach, 0.5 do
						local v1708 = v1704.pos + v1706 * i3

						if not p380(2) then
							return nil
						end

						if not t1.Place.open(v1708.X, v1708.Z) then
							continue
						end

						t141[#t141 + 1] = i3

						break
					end
				end
			end
		end

		if #t141 == 0 then
			return nil
		end

		table.sort(t141)

		return t141[math.ceil(#t141 / 2)]
	end
	t1.Plan.shapeKey = function(p381)
		local v1709 = t1.Paths.get()

		if not v1709 then
			return nil
		end

		if not t1.Data.sized() then
			t1._alarm("esp", 1, "esp:sized")
			t1._alarm("play", 1, "play:sized")

			return nil
		end

		local v1710, v1711 = t1.Place.folders()

		return table.concat({
			tostring(v1709),
			tostring(t1.Match.mapId()),
			t1.Place.rowPitch(),
			p381,
			t1.Paths.selKey(),
			t1.Cover.key(),
			math.floor(t1.Plan.midRange()),
			tostring(v1710),
			tostring(v1711),
			v1711 and #v1711:GetChildren() or 0
		}, "|"), v1709
	end
	t1.Plan.emptyWait = function()
		return (t1.Plan._emptyN or 0) >= 4 and 30 or 3
	end
	t1.Plan.emptyDue = function()
		local Plan = t1.Plan
		local v1713 = Plan._shape ~= nil and #Plan._shape == 0

		if v1713 then
			v1713 = os.clock() - (Plan._shapeAt or 0) >= Plan.emptyWait()
		end

		return v1713
	end
	t1.Plan.shapeSpots = function(p382, p383)
		local v1714, v1715 = t1.Plan.shapeKey(p382)

		if not v1714 then
			return nil
		end

		local Plan = t1.Plan

		if Plan._shapeKey == v1714 and Plan._shape and not Plan.emptyDue() then
			return Plan._shape
		end

		if Plan._shapeBuilding == v1714 then
			if p383 then
				return nil
			end

			while Plan._shapeBuilding == v1714 and t1.Running do
				task.wait(0.2)
			end

			local _shape = Plan._shapeKey == v1714 and Plan._shape or nil

			return _shape
		end

		Plan._shapeBuilding = v1714

		if p383 then
			task.spawn(function()
				local ok, result = pcall(t1.Plan.build, v1715, v1714, p382)

				Plan._shapeErr = not ok and tostring(result):gsub("^.-:%d+: ", "") or nil

				if Plan._shapeBuilding == v1714 then
					Plan._shapeBuilding = nil
				end

				if Plan._shapeKey == v1714 then
					t1._wake("play")
				end

				t1._wake("esp")
			end)

			return nil
		end

		local ok, result = pcall(t1.Plan.build, v1715, v1714, p382)
		local shapeErr = not ok and tostring(result):gsub("^.-:%d+: ", "")

		Plan._shapeErr = shapeErr or nil

		if Plan._shapeBuilding == v1714 then
			Plan._shapeBuilding = nil
		end

		if Plan._shapeKey == v1714 then
			t1._wake("play")
		end

		local v1723 = ok and result or nil

		return v1723
	end
	t1.Plan.build = function(p384, p385, p386)
		local Plan = t1.Plan
		local Honeycomb = t18.PATTERNS[p386] or t18.PATTERNS.Honeycomb
		local v1726 = t1.Place.rowPitch()
		local v1727 = t1.Match.mapId()
		local n49 = 0

		Plan._buildN = (Plan._buildN or 0) + 1

		local _buildN = Plan._buildN

		local function v1730(p387)
			n49 += p387

			if n49 < 160 then
				return true
			end

			n49 = 0
			task.wait()

			return t1.Running and t1.Match.mapId() == v1727 and Plan._buildN == _buildN
		end

		local v1731 = t1.Plan.roadEdge(p384, v1730) or 1

		if Plan._buildN ~= _buildN then
			return nil
		end

		local v1732 = v1726 / 2 + 0.1
		local shape = {}
		local t142 = {}
		local shapeTally = {}
		local v1736 = (v1726 * 0.8) ^ 2

		local function v1737(p388, p389)
			local v1738 = math.floor(p388.X / v1726)
			local v1739 = math.floor(p388.Z / v1726)

			for i = -1, 1 do
				for i2 = -1, 1 do
					local ipairs_ = ipairs
					local v1743 = t142[v1738 + i .. ":" .. v1739 + i2] or {}

					for _, v in ipairs_(v1743) do
						local v1746 = v.pos - p388

						if v1746.X * v1746.X + v1746.Z * v1746.Z < v1736 then
							return true
						end
					end
				end
			end

			local v1747 = p389 or {}

			for _, v in ipairs(v1747) do
				local v1750 = v.pos - p388

				if v1750.X * v1750.X + v1750.Z * v1750.Z < v1736 then
					return true
				end
			end

			return false
		end
		local function v1751(p390)
			shapeTally[p390] = (shapeTally[p390] or 0) + 1
		end
		local function v1752(p391, p392)
			if not v1730(5) then
				return false
			end

			local v1753, v1754 = t1.Place.valid(p391, nil)

			if not v1753 then
				v1751(v1754 or "ground")

				return nil
			end

			if t1.Plan.laneDist(p384, v1754) < v1731 then
				v1751("road")

				return nil
			end

			if not v1737(v1754, p392) then
				return v1754, false
			end

			v1751("overlap")

			return nil
		end
		local function v1755(p393, p394)
			for _, v in ipairs(p393) do
				v.batch = p394

				if not v.progress then
					local v1758 = t1.Paths.nearest(v.pos)

					v.progress = v1758 and v1758.progress or 0
				end

				v.key = "pat:" .. math.floor(v.pos.X * 2) .. ":" .. math.floor(v.pos.Z * 2)

				local v1759 = math.floor(v.pos.X / v1726) .. ":" .. math.floor(v.pos.Z / v1726)

				t142[v1759] = t142[v1759] or {}
				table.insert(t142[v1759], v)
				shape[#shape + 1] = v
			end
		end

		local v1760 = t1.Paths.selected()
		local t143 = {}

		for _, path in ipairs(p384.paths) do
			if v1760 == nil or v1760[path.index] then
				t143[#t143 + 1] = path
			end
		end

		if #t143 == 0 then
			local now = os.clock()

			Plan._shapeKey = p385
			Plan._shape = shape
			Plan._shapeTally = shapeTally
			Plan._shapeAt = now

			return shape
		end

		local v1765 = v1731
		local v1766 = math.max(v1731 + v1732 + 3 * v1726 * 0.866, math.min(t1.Plan.midRange() * 0.8, 32))
		local n50 = 0
		local n51 = 0
		local huge = math.huge
		local huge2 = math.huge
		local v1771 = -math.huge
		local v1772 = -math.huge

		for _, v in ipairs(t143) do
			local points = v.points

			for i = 1, #points do
				local v1777 = points[i]

				huge = math.min(huge, v1777.X)
				huge2 = math.min(huge2, v1777.Z)
				v1771 = math.max(v1771, v1777.X)
				v1772 = math.max(v1772, v1777.Z)

				if i > 1 then
					local v1778 = t1._flat(v1777 - points[i - 1])
					local v1779 = math.atan2(v1778.Z, v1778.X) * 4

					n50 += math.cos(v1779) * v1778.Magnitude
					n51 += math.sin(v1779) * v1778.Magnitude
				end
			end
		end

		local shapeTheta = math.atan2(n51, n50) / 4

		Plan._shapeTheta = shapeTheta

		local vector3 = Vector3.new(math.cos(shapeTheta), 0, math.sin(shapeTheta))
		local vector32 = Vector3.new(-vector3.Z, 0, vector3.X)
		local vector33 = Vector3.new((huge + v1771) / 2, 0, (huge2 + v1772) / 2)
		local v1784 = math.max(v1771 - huge, v1772 - huge2) / 2 + v1766 + v1726 * 2
		local v1785 = math.ceil(v1784 / (Honeycomb.b[2] * v1726)) + 1
		local v1786 = math.ceil(v1784 / (Honeycomb.a[1] * v1726) + v1785 * Honeycomb.b[1] / Honeycomb.a[1]) + 2
		local v1787 = math.max(v1766, 4)
		local t144 = {}

		for _, v in ipairs(t143) do
			local points = v.points
			local n52 = 0

			for i = 1, #points - 1 do
				local v1794 = points[i]
				local v1795 = points[i + 1]
				local Magnitude = t1._flat(v1795 - v1794).Magnitude

				if Magnitude > 0.001 then
					local t145 = {
						a = v1794,
						b = v1795,
						run = n52,
						len = Magnitude,
						total = math.max(v.length, 0.001)
					}

					for i2 = math.floor((math.min(v1794.X, v1795.X) - v1766) / v1787), math.floor((math.max(v1794.X, v1795.X) + v1766) / v1787) do
						for i3 = math.floor((math.min(v1794.Z, v1795.Z) - v1766) / v1787), math.floor((math.max(v1794.Z, v1795.Z) + v1766) / v1787) do
							local v1800 = i2 .. ":" .. i3
							local v1801 = t144[v1800]

							if not v1801 then
								v1801 = {}
								t144[v1800] = v1801
							end

							v1801[#v1801 + 1] = t145
						end
					end
				end

				n52 += Magnitude
			end
		end

		local function v1802(p395)
			local huge3 = math.huge
			local n53 = 0
			local n54 = 0
			local v1806 = false
			local v1807 = t144[math.floor(p395.X / v1787) .. ":" .. math.floor(p395.Z / v1787)]

			if not v1807 then
				return huge3, n53, n54
			end

			local v1808 = t1._flat(p395)

			for _, v in ipairs(v1807) do
				local a = v.a
				local b = v.b
				local v1813 = t1._flat(b - a)
				local v1814 = (v1808 - t1._flat(a)):Dot(v1813) / (v.len * v.len)
				local v1815 = math.clamp(v1814, 0, 1)
				local Magnitude = (t1._flat(a) + v1813 * v1815 - v1808).Magnitude

				if Magnitude < huge3 then
					n53 = math.clamp((v.run + v.len * v1815) / v.total, 0, 1)
					n54 = a.Y + (b.Y - a.Y) * v1815
					huge3 = Magnitude
					v1806 = v1814 < 0 and v.run < 0.001 or v1814 > 1 and v.run + v.len >= v.total - 0.001
				end
			end

			if v1806 then
				return math.huge, n53, n54
			end

			return huge3, n53, n54
		end

		for i = -v1785, v1785 do
			for i2 = -v1786, v1786 do
				for _, site in ipairs(Honeycomb.sites) do
					local v1821 = vector33 + vector3 * ((Honeycomb.a[1] * i2 + Honeycomb.b[1] * i + site[1]) * v1726) + vector32 * ((Honeycomb.a[2] * i2 + Honeycomb.b[2] * i + site[2]) * v1726)

					if not v1730(0.25) then
						return nil
					end

					local v1822, v1823, v1824 = v1802(v1821)

					if not (v1765 <= v1822) or not (v1822 <= v1766) or not t1.Cover.inside(v1823) then
						continue
					end

					local v1825, v1826 = v1752(v1821 + Vector3.new(0, v1824, 0))

					if v1825 == false then
						return nil
					end

					if v1825 then
						v1755({ {
							pos = v1825,
							dir = vector3,
							tile = site[3],
							progress = v1823,
							onHill = v1826 or nil,
							row = math.max(0, math.floor((v1822 - v1765) / (v1726 * 0.866)))
						} }, 0)
					end
				end
			end
		end

		local emptyN = #shape == 0 and t1.Place.params() ~= nil

		if emptyN then
			emptyN = (Plan._shapeKey == p385 and (Plan._emptyN or 0) or 0) + 1
		end

		Plan._emptyN = emptyN or 0

		local now = os.clock()

		Plan._shapeKey = p385
		Plan._shape = shape
		Plan._shapeTally = shapeTally
		Plan._shapeAt = now

		if #shape == 0 then
			t1._alarm("play", Plan.emptyWait() + 0.1, "play:pattern")
			t1._alarm("esp", Plan.emptyWait() + 0.1, "esp:pattern")
		end

		return shape
	end
	t1.Plan.bandText = function()
		local _shape = t1.Plan._shape
		local _shapeTally = t1.Plan._shapeTally
		local v1831 = t1.Plan.design()

		if v1831 == "Random" then
			return "[RANDOM] Any Open Ground | No Pattern"
		end

		if t1.Plan._shapeErr then
			return "[ERROR] " .. v1831 .. " | " .. t1.Plan._shapeErr
		end

		if t1.Plan._shapeBuilding then
			return "[WAITING] Awaiting " .. v1831 .. " | Building Spots"
		end

		if not _shape then
			return "[WAITING] Awaiting Lanes | Match"
		end

		local t146 = {}

		for _, v in ipairs({
			"props",
			"bounds",
			"ground",
			"road",
			"overlap"
		}) do
			if _shapeTally and _shapeTally[v] then
				t146[#t146 + 1] = t1._title(v) .. " " .. _shapeTally[v]
			end
		end

		local n55 = 0

		for _, v in ipairs(_shape) do
			if not v.onHill then
				n55 += 1
			end
		end

		if n55 ~= 0 then
			return "[SPOTS] " .. n55 .. " " .. v1831 .. " Spots" .. (#t146 > 0 and " | Refused: " .. table.concat(t146, ", ") or "")
		end

		local v1838 = t1.Cover.short()

		return "[NONE] " .. v1831 .. " Spots | No Open Ground In " .. v1838 .. (#t146 > 0 and ", Refused: " .. table.concat(t146, ", ") or "")
	end
	t1.Plan.spotsText = function()
		local t147 = {}

		if t1._has(t15.EspSpotKinds, "Ground") then
			t147[#t147 + 1] = t1.Plan.bandText()
		end

		if t1._has(t15.EspSpotKinds, "Hill") and t1.Plan._shape and t1.Plan.design() ~= "Random" then
			local n56 = 0

			for _, v in ipairs(t1.Plan._shape) do
				if v.onHill then
					n56 += 1
				end
			end

			local _, v1844 = t1.Place.folders()

			if v1844 then
				if n56 == 0 then
					t147[#t147 + 1] = "[NONE] Hill Tiles | No Hill In Deploy Coverage"
				else
					t147[#t147 + 1] = "[SPOTS] " .. n56 .. " Hill Tiles | " .. t1.Plan.design()
				end
			else
				t147[#t147 + 1] = "[NONE] Hill Tiles | No Hills On This Map"
			end
		end

		return #t147 > 0 and table.concat(t147, "\n") or "[IDLE] Show Spots | None Picked"
	end
	t1.Plan.drawn = function(p396, p397)
		local Plan = t1.Plan
		local orderKey = tostring(p396) .. ":" .. t1.Cover.key()

		if Plan._orderKey ~= orderKey then
			local order = {}

			for _, v in ipairs(p396) do
				if t1.Cover.inside(v.progress) then
					order[#order + 1] = v
				end
			end

			table.sort(order, function(p398, p399)
				if p398.row == p399.row then
					return p398.progress < p399.progress
				end

				return p398.row < p399.row
			end)
			Plan._orderKey = orderKey
			Plan._order = order
		end

		local t148 = {}
		local v1851 = t1._n(t15.EspSpotLimit, 1500)
		local n57 = 0
		local n58 = 0
		local v1854 = coroutine.isyieldable()

		for i, v in ipairs(Plan._order) do
			if v1851 <= n57 and v1851 <= n58 then
				break
			end

			if (v.onHill and n58 or n57) < v1851 and t1.Place.clear(v.pos, 0.9, p397) then
				t148[#t148 + 1] = v

				if v.onHill then
					n58 += 1
				else
					n57 += 1
				end
			end

			if v1854 and i % 400 == 0 then
				task.wait()
			end
		end

		return t148
	end
	t1.Plan.bandPick = function(p400, p401, p402, p403, p404)
		local v1857 = t1.Plan.design()
		local v1858 = t1.Plan.shapeSpots(v1857, true)

		if not v1858 or #v1858 == 0 then
			return nil
		end

		local v1859 = t1.Plan.drawn(v1858, p402)
		local v1860 = t1.Data.hill(p400.id)
		local v1861 = t1.Data.hybrid(p400.id)
		local v1862 = t1.Data.profile(p400.id, p400.entry)
		local role = v1862.role
		local range = v1862.range
		local v1865 = t1.Data.radius(p400.id)
		local v1866 = t1.Place.gap()
		local v1867 = t1.Place.rowPitch()
		local v1868 = p404 and t75[p403] or t1.Cover.weight(p403, t75[p403])
		local t149 = {}
		local t150 = {}
		local n59 = 0

		for _, v in ipairs(p401) do
			if v.pos then
				t149[#t149 + 1] = v.pos

				local v1874 = t1.Data.role(v.id)

				if v1874 ~= "Farm" and v1874 ~= "Support" then
					local v1875 = t1._n(t1.Data.profile(v.id).dps)

					t150[#t150 + 1] = {
						pos = t1._flat(v.pos),
						dps = v1875
					}
					n59 = math.max(n59, v1875)
				end
			end
		end

		local v1876 = role == "Support" and not v1862.hold

		if v1876 and #t150 == 0 then
			for _, v in ipairs(t1.Match.slots()) do
				if v.role == "Farm" or v.role == "Support" or not t1.Play.rarityOk(v.id) then
					continue
				end

				if t1.Play.fails[v.id] then
					local v1879 = t1.Play.fails[v.id]

					if os.clock() < v1879 then
						continue
					end
				end

				if t1.Play.count(v.id) < t1.Play.limit(v) then
					return nil, "attackers"
				end
			end
		end

		local Plan = t1.Plan
		local bandCovKey = tostring(Plan._shapeKey) .. ":" .. t1.Paths.selKey() .. ":" .. t1.Cover.key() .. (p404 and ":wide" or "")

		if Plan._bandCovKey ~= bandCovKey then
			Plan._bandCovKey = bandCovKey
			Plan._bandCovs = {}
		end

		local v1882 = math.floor(range * 2)

		Plan._bandCovs[v1882] = Plan._bandCovs[v1882] or {}

		local v1883 = Plan._bandCovs[v1882]
		local t151 = {}
		local n60 = 0

		for _, v in ipairs(v1859) do
			local key = v.key

			if (v1861 or v.onHill == true == v1860) and not t1.Place.isRefused(v.key) then
				if t1.Place.clear(v.pos, v1865, p402, v1866) then
					local v1889 = false
					local v1890, v1891, v1892 = ipairs(t149)
					local v1893 = geniter(v1890, v1891, v1892)

					while true do
						local v1894 = table.pack(v1893())

						if not v1894[1] then
							break
						end

						local v1895 = t1._flat(v1894[3] - v.pos)

						if v1895.X * v1895.X + v1895.Z * v1895.Z <= (v1867 * 1.6) ^ 2 then
							v1889 = true

							break
						end
					end

					local v1896
					local v1897

					if role == "Farm" then
						v1897 = v.row * 10 + (v1889 and 5 or 0) - v.progress
					elseif v1876 and #t150 > 0 then
						local n61 = 0
						local n62 = 0
						local v1900 = t1._flat(v.pos)
						local v1901, v1902, v1903 = ipairs(t150)

						for _, v2 in v1901, v1902, v1903 do
							if (v2.pos - v1900).Magnitude <= range then
								n61 += 1
								n62 += n59 > 0 and v2.dps / n59 or 1
							end
						end

						if not v1883[key] then
							v1883[key] = t1.Place.coverage(v.pos, range, v1868)
							n60 += 1
						end

						v1897 = n61 * 1000000 + n62 * 10000 + v1883[key]

						local v1906 = n61 > 0

						if v1906 then
							v1906 = "Buffs " .. n61 .. " Unit" .. (n61 == 1 and "" or "s")
						end

						v1896 = v1906 or nil
					else
						if not v1883[key] then
							v1883[key] = t1.Place.coverage(v.pos, range, v1868)
							n60 += 1
						end

						v1897 = v1883[key] * (v1889 and 1.3 or 1)
					end

					t151[#t151 + 1] = {
						c = v,
						v = v1897,
						why = v1896
					}

					if n60 >= 40 then
						n60 = 0
						task.wait()
					end
				end
			end
		end

		table.sort(t151, function(p405, p406)
			return p405.v > p406.v
		end)

		local c
		local why

		for i = 1, #t151 do
			local v1910 = t151[i]

			if v1910.v <= 0 and not (role == "Farm" or v1876) then
				break
			end

			if not t1.Place.check(v1910.c.pos, p400.id, v1865, p402, v1866) then
				t1.Place.refused[v1910.c.key] = os.clock() + 20

				if i % 10 == 0 then
					task.wait()
				end

				continue
			end

			c = v1910.c
			why = v1910.why

			break
		end

		if not c then
			return nil
		end

		local t152 = {
			pos = c.pos,
			key = c.key,
			why = v1857 .. " Row " .. c.row + 1 .. (why and ", " .. why or "")
		}

		return t152
	end
	t1.Play.spot = function(p407, p408, p409)
		local v1912 = t1.Match.placed()

		if t15.PlaceMode == "Set Positions" then
			local v1913, v1914 = t1.Play.savedSpot(p407, v1912, p408)

			if v1914 then
				return v1913, "positions"
			end
		end

		t1.Place.rejects = nil

		local v1915, v1916 = t1.Plan.design()

		if v1915 == "Random" then
			return t1.Play.scatter(p407, p408, "Smart Deploy", p409 and t75["Smart Deploy"] or t1.Cover.weight("Smart Deploy", t75["Smart Deploy"]), v1912, p409)
		end

		if t1.Data.hill(p407.id) then
			if t1.Plan.shapeSpots(v1915, true) then
				local v1917, v1918 = t1.Plan.bandPick(p407, p408, v1912, "Smart Deploy", p409)

				if v1917 then
					return v1917, "spot"
				end

				if v1918 == "attackers" then
					return nil, v1918
				end
			end

			v1915 = "Honeycomb"
		end

		if not t1.Data.hill(p407.id) then
			if not t1.Plan.shapeSpots(v1915, true) then
				return nil, "building"
			end

			local v1919, v1920 = t1.Plan.bandPick(p407, p408, v1912, "Smart Deploy", p409)

			if v1919 then
				return v1919, "spot"
			end

			return nil, v1920 or "full"
		end

		if v1915 ~= "Free" then
			local v1921
			local v1922

			if v1915 ~= "Rows" then
				v1921, v1922 = t1.Plan.grid(p407, p408, v1912, "Smart Deploy", v1915, v1916)
			end

			if not v1921 and (v1915 == "Rows" or v1922 == "none" or v1922 == "space") then
				local v1923, v1924 = t1.Plan.spot(p407, p408, v1912, "Smart Deploy")

				if v1923 and v1916 then
					v1923.why = "Auto: Rows, " .. tostring(v1923.why)
				end

				if v1923 or v1915 == "Rows" or v1922 == "none" then
					v1921 = v1923
					v1922 = v1924
				end
			end

			if v1921 then
				if v1916 and t1.Plan._auto then
					t1.Plan._auto.locked = t1.Match.roundId
				end

				return v1921, "spot"
			end

			if v1922 ~= "none" then
				return nil, v1922
			end
		end

		return t1.Play.scatter(p407, p408, "Smart Deploy", p409 and t75["Smart Deploy"] or t1.Cover.weight("Smart Deploy", t75["Smart Deploy"]), v1912, p409)
	end
	t1.Play.scatter = function(p410, p411, p412, p413, p414, p415)
		local v1925 = t1.Place.candidates()

		if not v1925 then
			return nil, "map"
		end

		local role = p410.role
		local v1927 = t1.Data.range(p410.id, 1)
		local v1928 = p412 .. ":" .. math.floor(v1927) .. ":" .. t1.Paths.selKey() .. ":" .. t1.Cover.key() .. (p415 and ":wide" or "")
		local t153 = {}
		local t154 = {}

		for _, v in ipairs(p411) do
			if v.pos then
				t154[#t154 + 1] = v.pos
			end

			if v.pos and t1.Data.role(v.id) == "Damage" then
				t153[#t153 + 1] = v.pos
			end
		end

		local function v1933(p416, p417)
			local huge = math.huge

			for _, v in ipairs(p416) do
				huge = math.min(huge, (t1._flat(v) - t1._flat(p417)).Magnitude)
			end

			return huge
		end

		local v1937 = t1.Data.radius(p410.id)
		local v1938 = t1.Place.gap()
		local v1939 = table.clone(v1925)

		if t1.Data.hill(p410.id) or t1.Data.hybrid(p410.id) then
			for _, v in ipairs(t1.Place.hillSpots()) do
				v1939[#v1939 + 1] = v
			end
		end

		for i, v in ipairs(p414) do
			local v1944 = (v1937 + v.r) * (1 + v1938) + 0.2

			for i2 = 0, 15 do
				local v1946 = i2 * math.pi / 8
				local v1947 = v.pos.X + math.cos(v1946) * v1944
				local v1948 = v.pos.Z + math.sin(v1946) * v1944
				local v1949 = t1.Place.ground(v1947, v1948, p410.id)

				if v1949 then
					v1939[#v1939 + 1] = {
						pos = v1949,
						key = "ring:" .. math.floor(v1947 * 2) .. ":" .. math.floor(v1948 * 2)
					}
				end
			end

			if i % 4 == 0 then
				task.wait()
			end
		end

		local t155 = {}

		for i, v in ipairs(v1939) do
			if not t1.Place.isRefused(v.key) and t1.Place.clear(v.pos, v1937 + 0.1, p414, v1938) then
				v.cov = v.cov or {}

				local v1953 = v.cov[v1928]

				if not v1953 then
					local v1954

					v1953, v1954 = t1.Place.coverage(v.pos, v1927, p413)
					v.cov[v1928] = v1953
					v.lane = v1954
				end

				local lane = v.lane or 0
				local v1956

				if role == "Farm" then
					v1956 = -select(1, t1.Place.coverage(v.pos, 8)) * 10 - (#t154 > 0 and math.min(v1933(t154, v.pos), 60) or lane) * 0.2
				elseif role == "Support" and #t153 > 0 then
					v1956 = v1953 * 0.2 - v1933(t153, v.pos)
				else
					v1956 = v1953 * (1 + 0.25 * (1 - math.min(1, lane / v1927))) - lane * 0.01
				end

				if role ~= "Farm" and #t154 > 0 then
					v1956 -= math.min(v1933(t154, v.pos), 20) * 0.05
				end

				if role == "Farm" or role == "Support" or v1953 > 0 then
					t155[#t155 + 1] = {
						c = v,
						score = v1956
					}
				end
			end

			if i % 150 == 0 then
				task.wait()
			end
		end

		table.sort(t155, function(p418, p419)
			return p418.score > p419.score
		end)

		for i = 1, #t155 do
			local c = t155[i].c
			local v1959, v1960 = t1.Place.check(c.pos, p410.id, v1937, p414, v1938)

			if not v1959 then
				t1.Place.refused[c.key] = os.clock() + 20
			end

			if i % 10 == 0 then
				task.wait()
			end

			if not v1959 then
				continue
			end

			if v1960 and v1960 ~= c.pos then
				c = table.clone(c)
				c.pos = v1960
			end

			return c, "spot"
		end

		local v1961
		local v1962 = #t155 == 0 and "range" or "full"

		return v1961, v1962
	end
	t1.Play.lastReason = nil
	t1.Play.cframe = function(p420, p421)
		return CFrame.lookAt(p420, p420 + t1.Place.look(p421), Vector3.yAxis)
	end

	do
		local function v1963(p422)
			return Vector3.new(math.round(p422.X * 10) / 10, math.round(p422.Y * 10) / 10, math.round(p422.Z * 10) / 10)
		end

		t1.Play._send = function(p423, p424, p425, p426)
			local t156 = {}

			for _, v in ipairs(t1.Match.towers()) do
				t156[v.hash] = true
			end

			local v1967, v1968 = t1._reply(t1._invoke("TryPlaceTroop", p423.id, v1963(p424), 1))

			t1.Cash.replied(p426)

			if not v1967 then
				return nil, v1968
			end

			local recent = t1.Match.recent

			recent[#recent + 1] = {
				pos = p424,
				r = t1.Data.radius(p423.id),
				till = os.clock() + 6
			}

			if t15.EspSpots then
				task.delay(6.2, function()
					if t1.Running then
						t1._wakeThrottled("espTowers", 0.5)
					end
				end)
			end

			t1.Match.dirty()

			local v1970 = t1._confirm(function()
				t1.Match.dirty()

				for _, v in ipairs(t1.Match.towers()) do
					if t156[v.hash] or v.id ~= p423.id then
						continue
					end

					return v.hash
				end
			end, 2.5)

			if not v1970 then
				return nil, "Unit Sync"
			end

			return v1970
		end
	end

	t1.Play.send = function(p427, p428, p429, p430)
		local v1973 = t1.Data.placeCost(p427.id)
		local v1974, v1975, v1976 = t1.Cash.claim(v1973 < math.huge and v1973 or 0, p430)

		if not v1974 then
			return nil, v1975 == "busy" and "Busy" or "Need Cash", v1976
		end

		local ok, result, result2 = pcall(t1.Play._send, p427, p428, p429, v1974)

		t1.Cash.release(v1974, ok and (result ~= nil or result2 == "Unit Sync" or result2 == "Timeout"))

		if not ok then
			return nil, "Refused"
		end

		local v1980 = "p:" .. tostring(p427.id)

		if result then
			t1.Cash.floor[v1980] = nil
		else
			local v1981 = tostring(result2 or ""):lower()

			if (v1981:find("money", 1, true) or v1981:find("cash", 1, true) or v1981:find("afford", 1, true)) and t1.Cash.refused(v1980, v1974) then
				return nil, "Price", t1.Cash.floor[v1980]
			end
		end

		return result, result2
	end
	t1.Play.place = function(p431, p432)
		local v1982, v1983, v1984 = t1.Play.send(p431, p432.pos, p432.rot or t1.Place.yaw(p432.pos), t15.CashReserve)

		if v1982 then
			t1.Place.refused[p432.key] = nil
			t1.Play.lastReason = nil

			return true
		end

		local v1985 = tostring(v1983 or "")

		if v1985 == "Stopped" then
			return false
		end

		if v1985 == "Busy" then
			local Play = t1.Play

			t1.Play.lastReason = "Busy"
			Play.busyBy = v1984

			return false
		end

		if v1985 == "Price" then
			local Play = t1.Play

			t1.Play.lastReason = "Price"
			Play.floorAt = v1984
			t1.Play.fails[p431.id] = os.clock() + 3
			t1._alarm("play", 3.2, "play:price")

			return false
		end

		if v1985 == "Need Cash" or t1.Cash.free(t15.CashReserve) < t1._n(p431.cost) then
			t1.Play.lastReason = "Need Cash"
			t1._alarm("play", 3, "play:cash")

			return false
		end

		if t1.Play.full(p431.id) then
			t1.Play.capped[p431.id] = true
			t1.Play.lastReason = "Unit Limit"
		elseif t1.Play.cooldown(p431.id) > 0 then
			t1.Play.lastReason = "Cooldown"
		else
			t1.Play.lastReason = "Spot Refused"

			if not t1.Place.roadBlocks() and t1.Place.onRoad(p432.pos.X, p432.pos.Z, p432.pos) then
				local Place = t1.Place

				if Place._roadMap ~= t1.Match.mapId() then
					Place._roadMap = t1.Match.mapId()
					Place._roadNo = 0
				end

				Place._roadNo += 1
			end

			local _fails = t1.Place._fails and t1.Place._failsMap == t1.Match.mapId() and t1.Place._fails or {}

			t1.Place._failsMap = t1.Match.mapId()
			t1.Place._fails = _fails
			_fails[p432.key] = (_fails[p432.key] or 0) + 1

			if (v1985 == "Timeout" and 2 or 1) <= _fails[p432.key] then
				_fails[p432.key] = 0
				t1.Place.refused[p432.key] = os.clock() + 60
				t1._alarm("play", 60, "play:refused")
			end
		end

		t1.Play.fails[p431.id] = os.clock() + 2
		t1._alarm("play", 2.2, "play:fail")

		return false
	end
	t1.Play.resetCaps = function()
		table.clear(t1.Play.capped)
		table.clear(t1.Cash.floor)
		t1.Cash.reset()
	end
	t1.Play.release = function(p433, p434)
		local Play = t1.Play
		local Play2 = t1.Play

		t1.Play.done = true
		Play.saving = p433
		Play2.want = nil

		if not p434 then
			t1.Play.unplaced = false
		end

		t1._wake("upgrade")
	end
	t1.Play.timingText = function()
		local v1992 = tostring(t15.UpgradeTiming)

		if v1992 == "Place All First" then
			local v1993, v1994 = t1.Play.progress()

			return "Place All First: " .. v1993 .. "/" .. v1994 .. " Placed"
		end

		if v1992 == "Best Value" then
			return "Best Value: Most Worth Per Cash"
		end

		return v1992
	end

	do
		local function v1995()
			local v1996 = t1._n(t15.CashReserve)

			if v1996 > 0 then
				return " (Reserve " .. t1._fmt(v1996) .. ")"
			end
		end

		t1.Play.run = function(p435)
			if not t15.AutoPlay then
				local Play = t1.Play

				t1.Play.done = false
				Play.saving = nil
				p435.text = "[IDLE]"

				return
			end

			if t1.Macro and t1.Macro.pausing("Auto Play") then
				p435.text = "[PAUSED] Strategy Running"
				t1.Play.release()

				return
			end

			local v1998 = t1.Match.state()

			if v1998 == "LOBBY" then
				local Play = t1.Play

				t1.Play.done = false
				Play.saving = nil
				p435.text = "[WAITING] Awaiting Match"

				return
			end

			if v1998 ~= "MATCH" then
				local Play = t1.Play

				t1.Play.done = false
				Play.saving = nil
				p435.text = t1.Match.idle("[WAITING] Awaiting Match | Vote Start")

				return
			end

			if not t1.Match.ready() then
				p435.text = "[UNAVAILABLE] Game Modules"
				t1.Play.release()

				return
			end

			if not (t1.Paths.get() or t15.PlaceMode == "Set Positions") then
				p435.text = "[WAITING] Awaiting Paths"
				t1._alarm("play", 5, "play:paths")
				t1.Play.release()

				return
			end

			while true do
				if not t15.AutoPlay or not t1.Running or t1.Match.state() ~= "MATCH" then
					return
				end

				local v2001 = t1.Match.towers()

				if t15.AutoUpgrade and t15.UpgradeTiming == "Upgrade First" and #v2001 > 0 and t1.Upg and t1.Upg.next(v2001) then
					break
				end

				local v2002, v2003, v2004, v2005 = t1.Play.pick(v2001)

				if not v2002 then
					t1.Play.want = nil

					if v2004 == "cooldown" then
						local Play = t1.Play

						t1.Play.done = false
						Play.saving = nil
					else
						t1.Play.release(v2003, true)
					end

					if v2004 == "sold" then
						p435.text = "[COMPLETED] Deploy | Sell Wave Reached"
					elseif v2003 then
						p435.text = "[SAVING] " .. v2003.name .. " | {cash}/" .. t1._fmt(v2003.cost) .. (v1995() or "")
						t1.Plan.mark = t1.Plan.shown ~= nil

						if not t1.Plan._previewing then
							t1.Plan._previewing = true
							task.spawn(function()
								pcall(t1.Plan.preview, v2003, v2001)
								t1.Plan._previewing = false
							end)
						end
					elseif v2004 == "cooldown" then
						p435.text = "[WAITING] Awaiting Cooldown | " .. math.ceil(v2005 or 1) .. "s"
					elseif v2004 == "empty" then
						p435.text = "[WAITING] Awaiting Loadout"
					elseif v2004 == "rarity" then
						p435.text = "[WAITING] Awaiting Unit | No " .. t1.Play.names(t15.DeployRarities) .. " Equipped"
					elseif v2004 == "upgrade" then
						p435.text = "[WAITING] Awaiting Upgrade | " .. tostring(v2005 and v2005.tag or "Unit") .. " Is Better Value"
						t1._alarm("play", 3, "play:upgturn")
					elseif v2004 == "short" then
						p435.text = "[SAVING] " .. v2005.name .. " | {cash}/" .. t1._fmt(v2005.cost) .. (v1995() or "")
					elseif v2004 ~= "blocked" then
						p435.text = "[COMPLETED] Deploy Plan | " .. #v2001 .. " Placed"
					elseif not tostring(p435.text):find("Awaiting Space", 1, true) then
						p435.text = "[WAITING] Awaiting Space | " .. v2005.tag .. t1.Place.rejectText()
					end

					return
				end

				local Play = t1.Play
				local Play2 = t1.Play

				t1.Play.done = false
				Play.saving = nil
				Play2.want = v2002

				local spot
				local v2010
				local previewSpot = t1.Plan.previewSpot

				t1.Plan.previewSpot = nil

				if previewSpot and previewSpot.id == v2002.id and previewSpot.map == t1.Match.mapId() and not t1.Place.isRefused(previewSpot.spot.key) and t1.Place.check(previewSpot.spot.pos, v2002.id, t1.Data.radius(v2002.id), t1.Match.placed(), t1.Place.gap()) then
					spot = previewSpot.spot
				end

				if not spot then
					spot, v2010 = t1.Play.spot(v2002, v2001)
				end

				if not spot and v2010 == "full" and t1.Cover.window() and v2002.role ~= "Farm" then
					local v2012 = t1.Play.spot(v2002, v2001, true)

					if v2012 then
						spot = table.clone(v2012)
						spot.why = tostring(v2012.why or "Slot " .. v2002.slot) .. ", Past " .. t1.Cover.short()
					end
				end

				if not spot then
					t1.Play.lastReason = v2010 == "building" and "Building Spots" or "No Space"

					if v2010 == "building" then
						p435.text = "[WAITING] Awaiting " .. t1.Plan.design() .. " | Building Spots"
						t1.Play.release()
						t1._alarm("play", 1, "play:pattern")

						return
					end

					if v2010 == "positions" then
						p435.text = "[WAITING] Awaiting Spots | " .. v2002.tag .. " Full"
					elseif v2010 == "attackers" then
						p435.text = "[WAITING] Awaiting Attackers | " .. v2002.tag .. " Buffs Them"
					elseif v2010 == "map" then
						p435.text = "[WAITING] Awaiting Spots"
					elseif v2010 == "full" and t1.Cover.window() and v2002.role ~= "Farm" then
						p435.text = "[WAITING] Awaiting Space | Coverage Full (" .. t1.Cover.short() .. ")"
					else
						p435.text = "[WAITING] Awaiting Space | " .. v2002.tag .. t1.Place.rejectText()
					end

					t1.Play.fails[v2002.id] = os.clock() + 5
					t1._alarm("play", 5.2, "play:spot")
					t1.Play.release()

					return
				end

				t1.Play.want = v2002
				p435.text = "[DEPLOY] " .. v2002.tag .. " | " .. (spot.why or "Slot " .. v2002.slot)
				t1.Plan.show(v2002, spot, spot.why or "Slot " .. v2002.slot)
				t1._wake("status")

				local v2013 = t1.Play.place(v2002, spot)

				if v2013 then
					t1.Plan.hide()
				end

				if not v2013 and t1.Play.lastReason then
					p435.text = "[RETRY] " .. v2002.tag .. " | " .. t1._title(t1.Play.lastReason)

					if t1.Play.lastReason == "Busy" then
						p435.text = t1.Cash.busyText(t1.Play.busyBy)

						return
					end

					if t1.Play.lastReason == "Price" then
						t1.Play.want = nil
						p435.text = "[SAVING] " .. v2002.tag .. " | {cash}/" .. t1._fmt(t1.Play.floorAt) .. " (price above estimate)"

						return
					end

					if t1.Play.lastReason == "Need Cash" or t1.Play.lastReason == "Cooldown" then
						if t1.Play.lastReason == "Need Cash" then
							t1.Play.release(v2002)
						end

						return
					end
				end

				if t1._pause("deploy", t15.DeployDelay, p435, "Next Placement") then
					continue
				end

				return
			end

			p435.text = "[WAITING] Awaiting Upgrades | Upgrade First"

			local Play = t1.Play

			t1.Play.done = false
			Play.saving = nil
		end
	end

	t1._worker("play", owner, function(p436)
		t1.Plan.mark = false

		local ok, result = pcall(t1.Play.run, p436)

		if not t1.Plan.mark then
			t1.Plan.hide()
		end

		if not ok then
			error(result, 0)
		end
	end)
	t1.Upg = {
		owner = {
			text = "[IDLE]"
		}
	}

	do
		local owner2 = t1.Upg.owner

		t1._allWorkers[#t1._allWorkers + 1] = "upgrade"
		t1.Upg.slotOf = function(p437)
			local v2018 = t1.Match.slots()
			local id = p437
			local uuid

			if type(p437) == "table" then
				id = p437.id
				uuid = p437.uuid
			end

			if uuid ~= nil then
				for _, v in ipairs(v2018) do
					if v.uuid == uuid then
						return v.slot
					end
				end
			end

			for _, v in ipairs(v2018) do
				if v.id == id then
					return v.slot
				end
			end

			return nil
		end
		t1.Upg.cost = function(p438)
			local level = p438.level

			if t1.Data.maxLevel(p438.id) <= level then
				return math.huge
			end

			local v2026 = t1.Data.nextPrice(p438.id, p438.level)

			if not v2026 then
				return math.huge
			end

			local v2027 = p438.rec and tonumber(p438.rec:GetAttribute("UpgradeDiscount")) or 0

			if v2027 > 0 then
				local v2028 = v2026 * (1 - math.min(v2027, 0.5))
				local v2029 = v2028 < 1000 and 5 or v2028 < 10000 and 25 or 50

				v2026 = math.max(v2029, math.round(v2028 / v2029) * v2029)
			end

			local price = t1.Cash.price
			local v2031 = tostring(p438.hash)
			local v2032 = tostring(p438.level)
			local v2033 = v2027 > 0 and ":" .. v2027

			return price("u:" .. v2031 .. ":" .. v2032 .. (v2033 or ""), math.ceil(v2026))
		end
		t1.Upg._info = {}
		t1.Upg.info = function(p439, p440)
			local v2034 = tostring(p439) .. ":" .. tostring(p440)
			local v2035 = t1.Upg._info[v2034]

			if not v2035 then
				v2035 = {
					role = t1.Data.role(p439),
					max = t1.Data.maxLevel(p439),
					gain = math.max(t1.Data.worth(p439, p440 + 1) - t1.Data.worth(p439, p440), 0)
				}

				if t1.Data.cfg(p439) ~= nil then
					t1.Upg._info[v2034] = v2035
				end
			end

			return v2035
		end
		t1._cleanups[#t1._cleanups + 1] = function()
			t1.Upg._info = {}
		end
		t1.Upg.strategy = function()
			return tostring(t15.UpgradeStrategy or "Balanced")
		end
		t1.Upg.source = function()
			local v2036 = t1.Upg.strategy()
			local v2037 = t15.FarmUpgradeMode == "Farms First" and " | Farms First" or t15.FarmUpgradeMode == "Never" and " | Farms Never" or ""

			return (t15.UpgradePriority and "Upgrade Priority > " .. v2036 or v2036) .. v2037
		end
		t1.Upg.farmPicked = function(p441)
			return table.find(t15.UpgradeFarmUnits, t1.Data.name(p441)) ~= nil
		end
		t1.Upg.header = function()
			return "[ORDER] " .. t1.Upg.source()
		end
		t1.Upg.roleRank = function(p442, p443)
			local v2038 = t1.Upg.strategy()

			if v2038 == "Damage First" then
				return p442 == "Damage" and 0 or p442 == "Support" and 1 or 2
			end

			if v2038 == "Cheapest First" or v2038 == "Lowest Level First" then
				return 0
			end

			local v2039 = t1._has(t15.UpgradeActions, "Farms Early") and p442 == "Farm"

			if v2039 then
				v2039 = (p443 or 0) <= t1._n(t15.FarmsEarlyWave, 10)
			end

			return v2039 and 0 or 1
		end
		t1.Upg.build = function(p444)
			local v2040 = t15.UpgradePriority == true
			local value = select(1, t1.Match.wave())
			local v2042 = t1.Upg.strategy()
			local v2043 = t1._has(t15.UpgradeActions, "Skip Late Farm Upgrades") and t1.Match.wavesLeft() < t1._n(t15.SkipLateFarmWaves, 4)
			local FarmUpgradeMode = t15.FarmUpgradeMode
			local t157 = {}

			t1.Upg.backed = 0

			for _, v in ipairs(p444) do
				local v2048 = t1.Upg.slotOf(v)
				local v2049 = v2040 and v2048 and t15["SlotUpgPri" .. v2048] or nil
				local v2050 = v2049 ~= "OFF" and t1._backed("upgrade:" .. tostring(v.hash))

				if v2050 then
					t1.Upg.backed += 1
				end

				if not (v2049 == "OFF" or v2050) then
					local v2051 = t1.Upg.info(v.id, v.level)
					local v2052 = v2040 and v2048 and t1._n(t15["SlotMaxLevel" .. v2048]) or 0
					local max = v2052 > 0 and math.min(v2051.max, v2052) or v2051.max
					local v2054 = v.level < max

					if v2054 then
						v2054 = not ((v2043 or FarmUpgradeMode == "Never" or not t1.Upg.farmPicked(v.id)) and v2051.role == "Farm")
					end

					v2054 = v2054 and t1.Upg.cost(v) or math.huge

					if v2054 < math.huge then
						local v2055 = v2051.gain / math.max(v2054, 1)
						local v2056 = FarmUpgradeMode == "Farms First" and v2051.role == "Farm" and 0 or 1
						local level = t1.Upg.roleRank(v2051.role, value)
						local level2

						if v2042 == "Cheapest First" then
							level2 = v.level
							level = v2054
						elseif v2042 == "Lowest Level First" then
							level = v.level
							level2 = v2054
						elseif v2042 == "Finish One First" then
							level = -v.level
							level2 = v2054
						elseif v2042 == "Priciest First" then
							level = -v2054
							level2 = v.level
						elseif v2042 == "Strongest First" then
							level = -t1._n(t1.Data.profile(v.id).dps)
							level2 = v2054
						elseif v2056 == 0 or v2042 == "Damage First" then
							level2 = v2051.role == "Farm" and v2054 or -v2055
						else
							level2 = level == 0 and v2054 or -v2055
						end

						t157[#t157 + 1] = {
							t = v,
							slot = v2048,
							group = v2040 and (tonumber(v2049) or v2048 or 99) or 0,
							cost = v2054,
							capped = max < v2051.max,
							tag = t1.Data.tag(v.id),
							role = v2051.role,
							value = v2055,
							k0 = v2056,
							k1 = level,
							k2 = level2
						}
					end
				end
			end

			table.sort(t157, function(p445, p446)
				if p445.group ~= p446.group then
					return p445.group < p446.group
				end

				if p445.k0 ~= p446.k0 then
					return p445.k0 < p446.k0
				end

				if p445.k1 ~= p446.k1 then
					return p445.k1 < p446.k1
				end

				if p445.k2 == p446.k2 then
					return tostring(p445.t.hash) < tostring(p446.t.hash)
				end

				return p445.k2 < p446.k2
			end)

			return t157
		end
		t1.Upg.restNote = function(p447, p448)
			if #p447 == 0 then
				return "[WAITING] Awaiting Units"
			end

			if #p448 == 0 then
				if (t1.Upg.backed or 0) > 0 then
					return "[RETRY] Upgrade | " .. t1.Upg.backed .. " Backing Off"
				end
			end

			return "[COMPLETED] Settings Reached"
		end
		t1.Upg.next = function(p449)
			return t1.Upg.build(p449)[1]
		end
		t1.Upg.publish = function(p450, p451)
			t1.Match.slots()

			local v2059 = t1.Upg.header()
			local t158 = {
				v2059,
				tostring(p451),
				#p450
			}

			for i = 1, math.min(5, #p450) do
				local v2062 = p450[i]

				t158[#t158 + 1] = tostring(v2062.t.hash) .. ":" .. v2062.t.level .. ":" .. v2062.cost .. ":" .. v2062.group
			end

			local planSig = table.concat(t158, "|")
			local Upg = t1.Upg
			local Upg2 = t1.Upg
			local Upg3 = t1.Upg
			local Upg4 = t1.Upg
			local now = os.clock()

			Upg.plan = p450
			Upg2.planNote = p451
			Upg3.planHead = v2059
			Upg4.planAt = now

			if planSig ~= t1.Upg.planSig then
				t1.Upg.planSig = planSig
				t1._wake("status")
			end
		end
		t1.Upg._one = function(p452, p453)
			local level = p452.level
			local v2070, v2071 = t1._reply(t1._invoke("UpgradeTroop", p452.rec))

			t1.Cash.replied(p453)

			if v2070 then
				return t1._confirm(function()
					local v2072 = t1.Match.tower(p452.hash)

					return v2072 and t1._n(t1.Match.statOf(v2072, "upgrade")) + 1 > level
				end, 2) ~= nil, false
			end

			return false, v2071 ~= "Timeout"
		end
		t1.Upg.one = function(p454, p455)
			local v2073 = t1.Upg.cost(p454)
			local v2074, v2075, v2076 = t1.Cash.claim(v2073 < math.huge and v2073 or 0, p455)

			if not v2074 then
				return false, v2075, v2076
			end

			local ok, result, result2 = pcall(t1.Upg._one, p454, v2074)

			t1.Cash.release(v2074, ok and result2 ~= true)

			local v2080 = "u:" .. tostring(p454.hash) .. ":" .. tostring(p454.level)

			if ok and result then
				t1.Cash.floor[v2080] = nil

				if t1.Upg.info(p454.id, p454.level).role == "Farm" then
					t1.Upg.lastFarm = {
						tag = t1.Data.tag(p454.id),
						level = p454.level + 1,
						at = os.clock(),
						round = t1.Match.roundId
					}
				end

				if t1.Cash.value() then
					t1._wake("play")
				end

				return true
			end

			local v2081 = ok and result2 and t1.Cash.refused(v2080, v2074)

			if v2081 then
				return false, "price", v2081
			end

			return false, ok and result2 and "refused" or "sync"
		end
		t1._worker("upgrade", owner2, function(p456)
			if not t15.AutoUpgrade then
				t1.Upg.publish({})
				p456.text = "[IDLE]"

				return
			end

			local v2082 = " | " .. t1.Upg.source()

			if t1.Match.state() ~= "MATCH" then
				local v2083 = t1.Match.idle()

				t1.Upg.publish({}, v2083)
				p456.text = v2083 .. v2082

				return
			end

			if not t1.Match.ready() then
				t1.Upg.publish({}, "[UNAVAILABLE] Game Modules")
				p456.text = "[UNAVAILABLE] Game Modules" .. v2082

				return
			end

			local v2084

			while true do
				if not t15.AutoUpgrade or not t1.Running or t1.Match.state() ~= "MATCH" then
					return
				end

				v2084 = " | " .. t1.Upg.source()

				local v2085 = t1.Match.towers()
				local v2086 = t1.Upg.build(v2085)

				t1.Upg.publish(v2086, t1.Upg.restNote(v2085, v2086))

				if t1.Macro and t1.Macro.pausing("Auto Upgrade") then
					break
				end

				if t15.AutoPlay and t15.UpgradeTiming == "Deploy First" and not t1.Play.done then
					p456.text = "[WAITING] Awaiting Deploys | Deploy First" .. v2084

					return
				end

				if t15.AutoPlay and t15.UpgradeTiming == "Place All First" and t1.Play.unplaced then
					local v2087, v2088 = t1.Play.progress()

					p456.text = "[WAITING] Awaiting Deploys | " .. v2087 .. "/" .. v2088 .. " Placed" .. v2084

					return
				end

				if #v2085 == 0 then
					p456.text = "[WAITING] Awaiting Units" .. v2084

					return
				end

				local v2089 = v2086[1]

				if not v2089 then
					if t1.Upg.backed > 0 then
						p456.text = "[RETRY] Upgrade | " .. t1.Upg.backed .. " Backing Off" .. v2084

						return
					end

					p456.text = "[COMPLETED] Upgrades | " .. #v2085 .. " Units" .. v2084

					return
				end

				local t = v2089.t
				local tag = v2089.tag
				local v2092 = tag .. " Lv" .. t.level + 1
				local v2093 = t1.Cash.deployKeep()
				local v2094, v2095 = t1.Cash.turn()

				if v2094 == "play" then
					if v2089.cost <= t1.Cash.free(t1._n(t15.UpgradeReserve) + v2093) and t1.Cash.free(t1._n(t15.UpgradeReserve) + v2093 + t1._n(v2095.cost)) < v2089.cost then
						p456.text = "[WAITING] Awaiting Deploy | " .. v2095.tag .. v2084
						t1._alarm("upgrade", 1.5, "upgrade:turn")

						return
					end

					v2093 += t1._n(v2095.cost)
				end

				local v2096 = t1._n(t15.UpgradeReserve) + v2093

				if t1.Cash.free(v2096) < v2089.cost then
					p456.text = "[SAVING] " .. v2092 .. " | {cash}/" .. t1._fmt(v2089.cost + v2093) .. v2084

					return
				end

				p456.text = "[UPGRADE] " .. tag .. " | Level " .. t.level + 1 .. v2084
				t1._wake("status")

				local v2097, v2098, v2099 = t1.Upg.one(t, v2096)

				if v2097 then
					t1.Match.dirty()

					local v2100 = t1.Match.towers()
					local v2101 = t1.Upg.build(v2100)

					t1.Upg.publish(v2101, t1.Upg.restNote(v2100, v2101))

					if t1._pause("upgrade", t15.UpgradeDelay, p456, "Next Upgrade") then
						continue
					end

					return
				end

				if v2098 == "busy" then
					p456.text = t1.Cash.busyText(v2099) .. v2084

					return
				end

				if v2098 == "cash" then
					p456.text = "[SAVING] " .. v2092 .. " | {cash}/" .. t1._fmt(v2089.cost + v2093) .. v2084

					return
				end

				t1._backoff("upgrade:" .. tostring(t.hash), v2098 == "price" and 3 or 4)

				if v2098 == "price" then
					p456.text = "[SAVING] " .. v2092 .. " | {cash}/" .. t1._fmt(v2099) .. " (price above estimate)" .. v2084
				else
					p456.text = "[RETRY] " .. v2092 .. " | Server Refused" .. v2084
				end

				return
			end

			p456.text = "[PAUSED] Strategy Running" .. v2084
		end)
	end

	t1.Assist = {
		owner = {
			text = "[IDLE]"
		},
		want = false,
		fromKey = false
	}

	do
		local owner2 = t1.Assist.owner

		t1._allWorkers[#t1._allWorkers + 1] = "assist"
		t1.Assist.UNITS = {
			"Auto Play's Pick",
			"Cheapest",
			"Priciest",
			"Slot 1",
			"Slot 2",
			"Slot 3",
			"Slot 4",
			"Slot 5",
			"Slot 6"
		}
		t1.Assist.SPOTS = {
			"Near Character",
			"Near Mouse",
			"Same As Auto Play"
		}
		t1.Assist.COUNTS = {
			"1",
			"2",
			"3",
			"All Affordable"
		}
		t1.Assist.press = function(p457)
			local Assist = t1.Assist

			t1.Assist.want = true
			Assist.fromKey = p457 == true
			t1._wake("assist")
		end
		t1.Assist.summary = function()
			return (t15.AssistCount == "All Affordable" and "All Affordable" or tostring(t15.AssistCount) .. "x") .. " " .. tostring(t15.AssistUnit) .. " | " .. tostring(t15.AssistSpot)
		end
		t1.Assist.pick = function(p458)
			local v2104 = tostring(t15.AssistUnit)

			if v2104 == "Auto Play's Pick" then
				return (t1.Play.pick(p458))
			end

			local v2105 = t1.Cash.free(t15.AssistReserve)
			local v2106

			for _, v in ipairs(t1.Match.slots()) do
				if (v2104 == "Cheapest" or v2104 == "Priciest" or v2104 == "Slot " .. v.slot) and not t1.Play.full(v.id) and t1.Play.cooldown(v.id) <= 0 then
					local v2109 = t1.Data.placeCost(v.id)

					v.cost = v2109

					if v2109 <= v2105 and (not v2106 or v2104 == "Priciest" and v2106.cost < v2109 or v2104 ~= "Priciest" and v2109 < v2106.cost) then
						v2106 = v
					end
				end
			end

			return v2106
		end
		t1.Assist.aim = function()
			if t15.AssistSpot == "Near Mouse" and t1.Assist.fromKey and UserInputService.MouseEnabled then
				local CurrentCamera = workspace.CurrentCamera
				local v2111, v2112, v2113 = t1.Place.folders()

				if CurrentCamera and v2111 then
					local mouseLocation = UserInputService:GetMouseLocation()
					local v2115 = CurrentCamera:ViewportPointToRay(mouseLocation.X, mouseLocation.Y)
					local raycastParams = RaycastParams.new()

					raycastParams.FilterType = Enum.RaycastFilterType.Include
					raycastParams.FilterDescendantsInstances = {
						v2111,
						v2112,
						v2113
					}

					local hit = workspace:Raycast(v2115.Origin, v2115.Direction * 1000, raycastParams)

					if hit then
						return hit.Position
					end
				end
			end

			local v2118 = t1._hrp()

			return v2118 and v2118.Position or nil
		end
		t1.Assist.near = function(p459, p460)
			local v2119 = t1.Match.placed()
			local v2120 = t1.Data.radius(p459.id)
			local v2121 = t1.Place.gap()
			local v2122 = math.max(v2120 * 2 * (1 + v2121), 1.5)

			local function v2123(p461, p462)
				local v2124 = t1.Place.ground(p461, p462, p459.id)

				if v2124 and t1.Place.clear(v2124, v2120, v2119, v2121) and t1.Place.valid(v2124, p459.id) then
					return {
						pos = v2124,
						key = "assist:" .. math.floor(p461 * 2) .. ":" .. math.floor(p462 * 2)
					}
				end

				return nil
			end

			local v2125 = v2123(p460.X, p460.Z)

			if v2125 then
				return v2125
			end

			for i = 1, 6 do
				local v2127 = v2122 * i
				local v2128 = math.max(8, math.floor(6.2831853071795862 * v2127 / v2122))

				for i2 = 0, v2128 - 1 do
					local v2130 = i2 / v2128 * 2 * math.pi
					local v2131 = v2123(p460.X + math.cos(v2130) * v2127, p460.Z + math.sin(v2130) * v2127)

					if not v2131 then
						continue
					end

					return v2131
				end

				task.wait()
			end

			return nil
		end
		t1.Assist.spot = function(p463, p464)
			if t15.AssistSpot == "Same As Auto Play" then
				return (t1.Play.spot(p463, p464))
			end

			local v2132 = t1.Assist.aim()

			return v2132 and t1.Assist.near(p463, v2132) or nil
		end
		t1.Assist.upgrade = function(p465, p466, p467)
			local v2133

			for i = 1, math.floor(t1._n(t15.AssistUpgrades)) do
				if t15.DeployAssist and t1.Running and t1.Match.state() == "MATCH" then
					local v2135 = t1.Match.tower(p467)

					if v2135 then
						local v2136 = t1.Match.row(v2135)
						local v2137 = t1.Upg.cost(v2136)
						local level = v2136.level

						if not (t1.Data.maxLevel(v2136.id) <= level) and v2137 ~= math.huge then
							if t1.Cash.free(t15.AssistReserve) < v2137 then
								v2133 = "[SAVING] " .. p466.tag .. " Lv" .. v2136.level + 1 .. " | {cash}/" .. t1._fmt(v2137)

								break
							end

							p465.text = "[UPGRADE] " .. p466.tag .. " | Level " .. v2136.level + 1
							t1._wake("status")

							local v2139, v2140, v2141 = t1.Upg.one(v2136, t15.AssistReserve)

							if v2139 then
								v2133 = "[UPGRADED] " .. p466.tag .. " | Level " .. v2136.level + 1

								continue
							end

							if v2140 == "busy" then
								v2133 = t1.Cash.busyText(v2141)
							elseif v2140 == "cash" or v2140 == "price" then
								v2133 = "[SAVING] " .. p466.tag .. " Lv" .. v2136.level + 1 .. " | {cash}/" .. t1._fmt(v2140 == "price" and v2141 or v2137)
							else
								v2133 = "[REFUSED] " .. p466.tag .. " Lv" .. v2136.level + 1 .. " | Server Refused"
							end

							break
						end
					end
				end

				break
			end

			return v2133
		end
		t1._worker("assist", owner2, function(p468)
			local Assist = t1.Assist

			if not t15.DeployAssist then
				Assist.want = false
				p468.text = "[IDLE]"

				return
			end

			if t1.Match.state() ~= "MATCH" then
				Assist.want = false
				p468.text = t1.Match.idle()

				return
			end

			if not t1.Match.ready() then
				p468.text = "[UNAVAILABLE] Game Modules"

				return
			end

			if not Assist.want then
				p468.text = "[READY] Press " .. tostring(t15.DeployAssistKeybind) .. " | " .. t1.Assist.summary()

				return
			end

			Assist.want = false

			local huge = t15.AssistCount == "All Affordable" and math.huge or math.max(1, math.floor(t1._n(tonumber(t15.AssistCount), 1)))
			local n63 = 0
			local text

			while n63 < huge and t15.DeployAssist and t1.Running and t1.Match.state() == "MATCH" and (not (n63 > 0) or t1._pause("assist", t15.AssistDelay, p468, "Next Unit")) do
				local v2146 = t1.Match.towers()
				local v2147 = t1.Assist.pick(v2146)

				if v2147 then
					local v2148 = t1.Assist.spot(v2147, v2146)

					if not v2148 then
						text = "[BLOCKED] " .. v2147.tag .. " | No Free Spot"

						break
					end

					p468.text = "[DEPLOY] " .. v2147.tag .. " | Slot " .. v2147.slot
					t1._wake("status")

					local v2149, v2150, v2151 = t1.Play.send(v2147, v2148.pos, v2148.rot or t1.Place.yaw(v2148.pos), t15.AssistReserve)

					if v2150 == "Busy" then
						Assist.want = true
						text = t1.Cash.busyText(v2151)

						break
					end

					if v2149 then
						n63 += 1
						text = "[PLACED] " .. v2147.tag .. " | " .. n63 .. " This Press"

						local v2152 = t1.Assist.upgrade(p468, v2147, v2149)

						text = v2152 or text

						if not v2152 or v2152:find("^%[UPGRADED%]") then
							continue
						end
					else
						text = "[REFUSED] " .. v2147.tag .. " | " .. t1._title(tostring(v2150 or "Refused"))

						break
					end
				else
					text = text or "[WAITING] Awaiting Cash | " .. tostring(t15.AssistUnit)

					break
				end

				break
			end

			p468.text = text or "[READY] Press " .. tostring(t15.DeployAssistKeybind) .. " | " .. t1.Assist.summary()
			t1.Match.dirty()
			t1._wake("upgrade")
			t1._wake("target")
		end)
	end

	t1.Settings = {
		owner = {
			text = "[IDLE]"
		},
		tries = {}
	}

	do
		local owner2 = t1.Settings.owner

		t1._allWorkers[#t1._allWorkers + 1] = "settings"

		local t159 = {
			MoneyNotifications = true,
			ArrowSelect = true
		}

		t1._worker("settings", owner2, function(p469)
			if not t15.GameSettings then
				p469.text = "[IDLE]"

				return
			end

			local v2155 = t1.Data.get()
			local GameSettings = v2155 and type(v2155.GameSettings) == "table" and v2155.GameSettings

			if not GameSettings then
				p469.text = "[WAITING] Awaiting Settings"

				return
			end

			if #t15.GameSettingPicks == 0 then
				p469.text = "[WAITING] Awaiting Picks | Game Settings"

				return
			end

			local n64 = 0
			local n65 = 0
			local n66 = 0

			for _, gameSettingPick in ipairs(t15.GameSettingPicks) do
				local v2162 = t21[gameSettingPick]

				if v2162 and (not t159[v2162[1]] or t1.Ctx.place() == "MATCH") then
					local tries = t1.Settings.tries

					if GameSettings[v2162[1]] == v2162[2] then
						tries[v2162[1]] = nil
					elseif (tries[v2162[1]] or 0) >= 3 then
						n66 += 1
					elseif t1._backed("setting:" .. v2162[1]) then
						t1._alarm("settings", 5.2, "settings:retry")
					else
						tries[v2162[1]] = (tries[v2162[1]] or 0) + 1
						t1._backoff("setting:" .. v2162[1], 5)
						t1._invoke("PlayerSettingChanged", v2162[1], v2162[2])
						n64 += 1
					end
				else
					n65 += 1
				end
			end

			local v2164 = #t15.GameSettingPicks - n65 - n66
			local v2165 = n64 > 0 and "[APPLIED] "

			p469.text = (v2165 or "[ACTIVE] ") .. v2164 .. " Game Settings" .. (n65 > 0 and " | " .. n65 .. " Not In This Place" or "") .. (n66 > 0 and " | " .. n66 .. " Refused" or "")
		end)
	end

	t1.Sell = {
		owner = {
			text = "[IDLE]"
		}
	}

	do
		local owner2 = t1.Sell.owner

		t1._allWorkers[#t1._allWorkers + 1] = "sell"
		t1.Sell.one = function(p470)
			t1.Life.mark(t1.Life.sold, p470.hash)
			t1._invoke("SellTroop", p470.rec)
			t1.Match.dirty()

			local v2167 = t1._confirm(function()
				t1.Match.dirty()

				return t1.Match.tower(p470.hash) == nil
			end, 2) ~= nil

			if not v2167 then
				t1.Life.sold[p470.hash] = nil
			end

			return v2167
		end
		t1.Sell.farmPicked = function(p471)
			return t1.Data.role(p471) == "Farm" and table.find(t15.SellFarmUnits, t1.Data.name(p471)) ~= nil
		end
		t1.Sell.phase = function()
			if not t15.AutoSell or t1.Match.state() ~= "MATCH" then
				return false, false
			end

			if t1.Macro and t1.Macro.pausing("Auto Sell") then
				return false, false
			end

			local v2168, v2169 = t1.Match.wave()
			local v2170 = t1._has(t15.SellActions, "Sell All At Wave") and t1._n(t15.SellAllAtWave) > 0
			local v2171 = t1._has(t15.SellActions, "Sell Farms Before End") and t1._n(t15.SellFarmsBeforeEnd) > 0

			return v2170 and v2168 >= t1._n(t15.SellAllAtWave), v2171 and not t1.Match.endless() and v2169 > 0 and v2168 >= v2169 - t1._n(t15.SellFarmsBeforeEnd), t1._has(t15.SellActions, "Sell Selected At Wave") and t1._n(t15.SellSelectedWave) > 0 and #t15.SellTowers > 0 and v2168 >= t1._n(t15.SellSelectedWave) and t1._set(t15.SellTowers) or nil
		end
		t1._worker("sell", owner2, function(p472)
			if not t15.AutoSell then
				p472.text = "[IDLE]"

				return
			end

			if t1.Macro and t1.Macro.pausing("Auto Sell") then
				p472.text = "[PAUSED] Strategy Running"

				return
			end

			if t1.Match.state() ~= "MATCH" then
				p472.text = t1.Match.idle()

				return
			end

			if not t1._needs("SellActions", "Sell", p472) then
				return
			end

			local v2172, v2173 = t1.Match.wave()
			local v2174 = t1._has(t15.SellActions, "Sell All At Wave") and t1._n(t15.SellAllAtWave) > 0
			local v2175 = t1._has(t15.SellActions, "Sell Farms Before End") and t1._n(t15.SellFarmsBeforeEnd) > 0 and not t1.Match.endless()
			local v2176 = t1._has(t15.SellActions, "Sell Selected At Wave") and t1._n(t15.SellSelectedWave) > 0 and #t15.SellTowers > 0
			local v2177, v2178, v2179 = t1.Sell.phase()

			if not (v2177 or v2178 or v2179) then
				local v2180
				local ipairs_ = ipairs
				local t160 = {
					v2174 and t1._n(t15.SellAllAtWave) or false,
					v2175 and v2173 - t1._n(t15.SellFarmsBeforeEnd) or false,
					v2176 and t1._n(t15.SellSelectedWave) or false
				}

				for _, v in ipairs_(t160) do
					if v and v2172 < v and (not v2180 or v < v2180) then
						v2180 = v
					end
				end

				p472.text = v2180 and "[WAITING] Awaiting Wave | " .. v2172 .. "/" .. math.max(v2180, 1) or "[WAITING] Awaiting Rule"

				return
			end

			local n67 = 0
			local v2189 = t1.Match.towers()

			if not (not v2178 or v2177 or v2179) then
				if #t15.SellFarmUnits == 0 then
					p472.text = "[WAITING] Awaiting Farms | None Picked"

					return
				end

				local v2190 = false

				for _, v in ipairs(v2189) do
					if t1.Sell.farmPicked(v.id) then
						v2190 = true

						break
					end
				end

				if not v2190 then
					p472.text = "[WAITING] Awaiting Farm | Wave " .. v2172

					return
				end
			end

			for _, v in ipairs(v2189) do
				if v2177 or v2178 and t1.Sell.farmPicked(v.id) or v2179 and v2179[t1.Data.name(v.id)] then
					p472.text = "[SELL] " .. t1.Data.name(v.id) .. " | Wave " .. v2172
					t1._wake("status")

					if t1.Sell.one(v) then
						n67 += 1
					end

					if t15.AutoSell then
						continue
					end

					return
				end
			end

			p472.text = "[COMPLETED] " .. (n67 > 0 and "Sold " .. n67 or "Nothing Sold") .. " | Wave " .. v2172
		end)
	end

	t1.Macro = {
		owner = {
			text = "[IDLE]"
		},
		rec = {
			text = "[IDLE]"
		},
		recording = false,
		events = {},
		snap = {},
		index = {},
		step = 1,
		map = {}
	}

	local owner2 = t1.Macro.owner

	t1._allWorkers[#t1._allWorkers + 1] = "macro"
	t1.Macro.pausing = function(p473)
		return t15.MacroRun == true and t1.Macro.active == true and t1._has(t15.MacroPause, p473)
	end
	t1.Macro.folder = function()
		if not makefolder or not isfolder then
			return false
		end

		pcall(function()
			if not isfolder("BARRAGE") then
				makefolder("BARRAGE")
			end

			if not isfolder("BARRAGE/ToiletTowerDefenseStrategies") then
				makefolder("BARRAGE/ToiletTowerDefenseStrategies")
			end
		end)

		return true
	end
	t1.Macro.list = function()
		if t1.Macro._list and os.clock() - t1.Macro._listAt < 30 then
			return table.clone(t1.Macro._list)
		end

		local list = {}

		if not listfiles or not t1.Macro.folder() then
			return list
		end

		local ok, result = pcall(listfiles, "BARRAGE/ToiletTowerDefenseStrategies")
		local v2199 = ok and result or {}

		for _, v in ipairs(v2199) do
			local match = tostring(v):match("([^/\\]+)%.json$")

			if match then
				list[#list + 1] = match
			end
		end

		table.sort(list)

		local Macro = t1.Macro
		local Macro2 = t1.Macro
		local now = os.clock()

		Macro._list = list
		Macro2._listAt = now

		return table.clone(list)
	end

	do
		t1.Macro.load = function(p474)
			if not readfile or not isfile or p474 == "" then
				return nil
			end

			local v2206 = "BARRAGE/ToiletTowerDefenseStrategies" .. "/" .. p474 .. ".json"
			local ok, result = pcall(function()
				return isfile(v2206) and HttpService:JSONDecode(readfile(v2206))
			end)

			if not ok or type(result) ~= "table" or type(result.events) ~= "table" then
				return nil
			end

			return result
		end
	end

	local function save(p475)
		t1.Macro._list = nil

		local v2210 = tostring(p475 or ""):gsub("[^%w%-_ ]", ""):sub(1, 40)

		if v2210 == "" or not writefile or not t1.Macro.folder() then
			return false, "Name"
		end

		if #(t1.Macro.events or {}) ~= 0 then
			return pcall(function()
				writefile("BARRAGE/ToiletTowerDefenseStrategies" .. "/" .. v2210 .. ".json", HttpService:JSONEncode({
					version = 1,
					map = t1.Match.mapId(),
					level = t1.Match.levelId(),
					difficulty = t1.Match.difficulty(),
					events = t1.Macro.events
				}))
			end), v2210
		end

		return false, "Empty"
	end

	t1.Macro.save = save
	t1.Macro.delete = function(p476)
		t1.Macro._list = nil

		if delfile then
			if isfile and p476 ~= "" then
				local v2211 = "BARRAGE/ToiletTowerDefenseStrategies" .. "/" .. p476 .. ".json"

				local function v2212()
					if isfile(v2211) then
						delfile(v2211)
					end
				end

				return pcall(v2212)
			end
		end

		return false
	end

	do
		local function v2213()
			local t161 = {}

			t1.Match.dirty()

			for _, v in ipairs(t1.Match.towers()) do
				v.target = t1.Target and t1.Target.current(v.rec) or nil
				t161[v.hash] = v
			end

			return t161
		end

		t1.Macro.startRecording = function()
			t1.Macro.events = {}
			t1.Macro.index = {}
			t1.Macro.snap = v2213()

			local count = 0

			for k in pairs(t1.Macro.snap) do
				count += 1
				t1.Macro.index[k] = count
			end

			t1.Macro.count = count
			t1.Macro.lost = {}
			t1.Macro.recording = true
			t1.Macro.rec.text = "[RECORDING] 0 Actions | Wave " .. select(1, t1.Match.wave())
			t1._wake("status")
		end
		t1.Macro.stopRecording = function()
			if not t1.Macro.recording then
				return
			end

			t1.Macro.recording = false
			t15.MacroRecord = false

			if t1._setControl then
				t1._setControl("MacroRecord", false)
			end

			local v2219, v2220 = t1.Macro.save(t15.MacroName ~= "" and t15.MacroName or "Strategy " .. os.date("%m-%d %H%M"))

			if v2219 then
				t1.Macro.rec.text = "[SAVED] " .. v2220 .. " | " .. #t1.Macro.events .. " Actions"

				if t1.Macro.refreshList then
					t1.Macro.refreshList()
				end
			else
				t1.Macro.rec.text = v2220 == "Empty" and "[STOPPED] Nothing Recorded" or "[FAILED] Save | Executor File Access"
			end

			t1._wake("status")
		end
		t1.Macro.diff = function()
			if not t1.Macro.recording then
				return
			end

			local v2221 = v2213()
			local value = select(1, t1.Match.wave())

			if t1._n(t15.MacroStopWave) > 0 and t1._n(t15.MacroStopWave) < value then
				t1.Macro.stopRecording()

				return
			end

			local events = t1.Macro.events
			local v2224 = t1._set(t15.MacroRecordActions)

			local function v2225(p477)
				if t1.Match.waveAt then
					p477.t = math.floor((os.clock() - t1.Match.waveAt) * 10 + 0.5) / 10
				end

				if v2224[({
					place = "Placements",
					upgrade = "Upgrades",
					sell = "Sells",
					target = "Targets"
				})[p477.a]] then
					events[#events + 1] = p477
				end
			end

			for k, v in pairs(v2221) do
				local v2228 = t1.Macro.snap[k]
				local v2229 = not v2228 and t1.Macro.retake(v)

				if v2229 then
					t1.Macro.index[k] = v2229.n

					for i = v2229.level + 1, v.level do
						v2225({
							a = "upgrade",
							n = v2229.n,
							lvl = i,
							wave = value
						})
					end

					v.level = math.max(v.level, v2229.level)
				elseif v2228 then
					for i = v2228.level + 1, v.level do
						v2225({
							a = "upgrade",
							n = t1.Macro.index[k],
							lvl = i,
							wave = value
						})
					end

					if v.target and v.target ~= v2228.target then
						v2225({
							a = "target",
							n = t1.Macro.index[k],
							mode = v.target,
							wave = value
						})
					end
				else
					t1.Macro.count = (t1.Macro.count or 0) + 1
					t1.Macro.index[k] = t1.Macro.count

					local pos = v.pos or Vector3.zero

					v2225({
						a = "place",
						n = t1.Macro.count,
						id = v.id,
						x = pos.X,
						y = pos.Y,
						z = pos.Z,
						r = t1.Place.yaw(pos),
						wave = value,
						cost = t1.Data.placeCost(v.id)
					})

					for i = 2, v.level do
						v2225({
							a = "upgrade",
							n = t1.Macro.count,
							lvl = i,
							wave = value
						})
					end
				end
			end

			for k, v in pairs(t1.Macro.snap) do
				if not v2221[k] and t1.Macro.index[k] then
					if t1.Life.destroyed(k) then
						t1.Macro.lost[#t1.Macro.lost + 1] = {
							n = t1.Macro.index[k],
							h = k,
							id = v.id,
							pos = v.pos,
							level = v.level
						}
					else
						v2225({
							a = "sell",
							n = t1.Macro.index[k],
							wave = value
						})
					end
				end
			end

			t1.Macro.snap = v2221
			t1.Macro.rec.text = "[RECORDING] " .. #events .. " Actions | Wave " .. value
			t1._wake("status")
		end
	end

	t1.Macro.retake = function(p478)
		local lost = t1.Macro.lost or {}

		for i, v in ipairs(lost) do
			local v2239 = v.pos and p478.pos and math.abs(v.pos.X - p478.pos.X) < 3 and math.abs(v.pos.Z - p478.pos.Z) < 3

			if v.id == p478.id and (v2239 or t1.Act.moved[v.h] == p478.hash) then
				return table.remove(t1.Macro.lost, i)
			end
		end

		return nil
	end
	t1.Life = {
		sold = {},
		died = {}
	}

	do
		t1.Life.mark = function(p479, p480)
			local now = os.clock()

			for k, v in pairs(p479) do
				if now - v > 60 then
					p479[k] = nil
				end
			end

			p479[p480] = now
		end
	end

	t1.Life.recent = function(p481, p482)
		local v2243 = p482 ~= nil and p481[p482] or nil

		return v2243 ~= nil and os.clock() - v2243 <= 60
	end
	t1.Life.destroyed = function(p483)
		return p483 ~= nil and t1.Life.recent(t1.Life.died, p483) and not t1.Life.recent(t1.Life.sold, p483)
	end
	t1.Act = {
		moved = {}
	}
	t1.Act.resolve = function(p484)
		for i = 1, 8 do
			local v2245 = p484 ~= nil and t1.Act.moved[p484] or nil

			if v2245 == nil then
				return p484
			end

			p484 = v2245
		end

		return p484
	end
	t1.Act.place = function(p485, p486, p487, p488, p489, p490, p491)
		local v2246 = t1.Data.tag(p485)
		local v2247 = t1.Match.slotRec(p485)

		if not v2247 then
			return nil, "[BLOCKED] " .. v2246 .. " | Not Equipped"
		end

		local v2248 = t1.Play.cooldown(p485)

		if v2248 > 0 then
			return nil, "[WAITING] Awaiting Cooldown | " .. math.ceil(v2248) .. "s"
		end

		p490.text = "[PLACE] " .. v2246 .. " | " .. p491
		t1._wake("status")

		local v2249, v2250, v2251 = t1.Play.send(v2247, Vector3.new(t1._n(p486), t1._n(p487), t1._n(p488)), t1._n(p489, 180))

		if v2250 == "Busy" then
			return nil, t1.Cash.busyText(v2251)
		end

		if v2250 == "Need Cash" or v2250 == "Price" then
			return nil, "[SAVING] " .. v2246 .. " | {cash}/" .. t1._fmt(v2250 == "Price" and v2251 or t1.Data.placeCost(p485))
		end

		if v2249 then
			t1.Act.moved[v2249] = nil

			return v2249
		end

		return nil, "[RETRY] " .. v2246 .. " | " .. t1._title(tostring(v2250 or "Refused"):sub(1, 24))
	end
	t1.Act.row = function(p492)
		local v2252 = p492 and t1.Match.tower(p492)

		return v2252 and t1.Match.row(v2252) or nil
	end
	t1.Act.upgrade = function(p493, p494, p495)
		local v2253 = t1.Act.row(p493)

		if not v2253 then
			return false, "[WAITING] Awaiting Unit"
		end

		local v2254 = t1.Data.tag(v2253.id)
		local level = v2253.level

		if t1._n(p494) <= level then
			return true
		end

		local v2256 = t1.Upg.cost(v2253)

		if v2256 < math.huge and t1.Cash.free() < v2256 then
			return false, "[SAVING] " .. v2254 .. " Lv" .. t1._n(p494) .. " | {cash}/" .. t1._fmt(v2256)
		end

		p495.text = "[UPGRADE] " .. v2254 .. " | Level " .. t1._n(p494)
		t1._wake("status")

		local v2257, v2258, v2259 = t1.Upg.one(v2253)

		if v2257 then
			return true
		end

		if v2258 == "busy" then
			return false, t1.Cash.busyText(v2259)
		end

		if v2258 == "cash" or v2258 == "price" then
			return false, "[SAVING] " .. v2254 .. " Lv" .. t1._n(p494) .. " | {cash}/" .. t1._fmt(v2258 == "price" and v2259 or v2256)
		end

		return false, "[RETRY] Upgrade | Refused"
	end
	t1.Act.target = function(p496, p497)
		local v2260 = t1.Match.tower(p496)

		if v2260 then
			t1.Target.set(v2260, p497)
		end

		return true
	end
	t1.Macro.run = function(p498, p499)
		if p498.a == "place" then
			local v2261, v2262 = t1.Act.place(p498.id, p498.x, p498.y, p498.z, p498.r, p499, "Step " .. t1.Macro.step)

			if v2261 then
				t1.Macro.map[p498.n] = v2261

				return true
			end

			return false, v2262
		end

		local v2263 = t1.Act.resolve(t1.Macro.map[p498.n])

		t1.Macro.map[p498.n] = v2263

		local v2264 = t1.Act.row(v2263)

		if not v2264 then
			return true
		end

		if p498.a == "upgrade" then
			return t1.Act.upgrade(v2263, p498.lvl, p499)
		end

		if p498.a == "sell" then
			t1.Sell.one(v2264)

			return true
		end

		if p498.a == "target" then
			return t1.Act.target(v2263, p498.mode)
		end

		return true
	end
	t1.Macro.pick = function()
		return t15.MacroSelected or ""
	end
	t1._worker("macro", owner2, function(p500)
		if not t15.MacroRun then
			t1.Macro.active = false
			p500.text = "[IDLE]"

			return
		end

		local v2265 = t1.Macro.pick()

		if v2265 == "" then
			p500.text = "[WAITING] Awaiting Strategy"

			return
		end

		if t1.Match.state() ~= "MATCH" then
			t1.Macro.active = false
			p500.text = t1.Match.idle()

			return
		end

		local roundKey = tostring(t1.Match.levelId()) .. ":" .. tostring(t1.Match.roundId)

		if t1.Macro.roundKey ~= roundKey or t1.Macro.loadedName ~= v2265 then
			t1.Macro.roundKey = roundKey
			t1.Macro.loadedName = v2265
			t1.Macro.data = t1.Macro.load(v2265)
			t1.Macro.step = 1
			t1.Macro.map = {}
		end

		local data = t1.Macro.data

		if not data then
			p500.text = "[ERROR] Strategy File | Unreadable"

			return
		end

		t1.Macro.active = t1.Macro.step <= #data.events

		local exitTo
		local v2269, v2270, v2271, v2272

		while true do
			if not t15.MacroRun or not t1.Running or not (t1.Macro.step <= #data.events) or t1.Match.state() ~= "MATCH" then
				exitTo = 1

				break
			end

			v2269 = data.events[t1.Macro.step]

			local value = select(1, t1.Match.wave())

			if t1._has(t15.MacroActions, "Wait For Recorded Wave") and value < t1._n(v2269.wave) then
				break
			end

			local ok = not t1._has(t15.MacroActions, "Recorded Timing") or type(v2269.t) ~= "number" or not t1.Match.waveAt or t1._n(v2269.wave) ~= value

			if not ok then
				v2270 = v2269.t - (os.clock() - t1.Match.waveAt)
				ok = not (v2270 > 0.05)
			end

			if not ok then
				exitTo = 2

				break
			end

			v2271 = v2269.a == "place" and t1._n(v2269.cost) or 0

			if v2271 > 0 and v2271 < math.huge and t1.Cash.free() < v2271 then
				exitTo = 3

				break
			end

			local v2275

			v2275, v2272 = t1.Macro.run(v2269, p500)

			if v2275 then
				t1.Macro.fails = 0
				t1.Macro.step += 1

				if t1._pause("macro", t15.MacroDelay, p500, "Next Step") then
					continue
				end

				exitTo = 6

				break
			end

			if tostring(v2272):find("^%[SAVING%]") then
				exitTo = 4

				break
			end

			if tostring(v2272):find("^%[WAITING%]") then
				exitTo = 4

				break
			end

			t1.Macro.fails = (t1.Macro.fails or 0) + 1

			if t1._n(t15.MacroRetries) > 0 then
				local fails = t1.Macro.fails

				if t1._n(t15.MacroRetries) <= fails and t1._has(t15.MacroActions, "Skip Failed Steps") then
					t1.Macro.fails = 0
					t1.Macro.step += 1

					continue
				end

				exitTo = 5

				break
			end

			exitTo = 5

			break
		end

		if exitTo == 1 then
			if t1.Macro.step > #data.events then
				t1.Macro.active = false
				p500.text = "[COMPLETED] " .. v2265 .. " | " .. #data.events .. " Steps"

				for _, v in ipairs({
					"play",
					"upgrade",
					"sell",
					"target"
				}) do
					t1._wake(v)
				end
			end

			return
		end

		if exitTo == 2 then
			p500.text = "[WAITING] Awaiting Timing | " .. math.ceil(v2270) .. "s"
			t1._alarm("macro", v2270, "macro:time")

			return
		end

		if exitTo == 3 then
			p500.text = "[SAVING] Step " .. t1.Macro.step .. "/" .. #data.events .. " | {cash}/" .. t1._fmt(v2271)

			return
		end

		if exitTo == 4 then
			p500.text = v2272
			t1._alarm("macro", 1.5, "macro:wait")

			return
		end

		if exitTo == 5 then
			p500.text = v2272 or "[RETRY] Step " .. t1.Macro.step
			t1._alarm("macro", 2, "macro:retry")

			return
		end

		if exitTo == 6 then
			return
		end

		p500.text = "[WAITING] Awaiting Wave " .. t1._n(v2269.wave) .. " | Step " .. t1.Macro.step .. "/" .. #data.events
	end)
	t1.AutoWalk = {
		owner = {
			text = "[IDLE]"
		},
		walks = 0,
		seq = 0,
		want = nil,
		last = nil,
		STEP = 0.5,
		jumps = 0,
		LIST = {
			"Ability",
			"Placement",
			"Sell",
			"Target Change",
			"Upgrade"
		},
		KIND = {
			TryPlaceTroop = "Placement",
			UpgradeTroop = "Upgrade",
			MatchAbilities_UseAbility = "Ability",
			ChangeTargetting = "Target Change",
			SellTroop = "Sell"
		},
		conns = {},
		watched = {}
	}
	t1._allWorkers[#t1._allWorkers + 1] = "autowalk"
	t1.AutoWalk.halt = function()
		local v2279 = t1._hrp()
		local v2280 = t1._hum()

		if v2279 then
			if v2280 and v2280.Health > 0 then
				pcall(v2280.MoveTo, v2280, v2279.Position)
			end
		end
	end
	t1.Move.cleanup.autowalk = t1.AutoWalk.halt

	do
		local function interrupt()
			if t1.Move.owner == "autowalk" then
				pcall(function()
					t1._moveEnd:Fire()
				end)
			end
		end

		t1.AutoWalk.interrupt = interrupt
	end

	t1.AutoWalk.aim = function(p501, p502)
		local AutoWalk = t1.AutoWalk

		if t15.AutoWalk ~= true or not t1._has(t15.WalkTo, p501) or not p502 then
			return
		end

		local want = AutoWalk.want

		if want and want.kind == p501 and want.target == p502 then
			if os.clock() - (want.at or 0) < 1 then
				return
			end
		end

		AutoWalk.seq += 1
		AutoWalk.want = {
			kind = p501,
			target = p502,
			seq = AutoWalk.seq,
			at = os.clock()
		}
		AutoWalk.interrupt()
		t1._wake("autowalk")
	end
	t1.AutoWalk.spotOf = function(p503)
		local byUuid = typeof(p503) == "Instance" and p503 or t1.AutoWalk.byUuid and t1.AutoWalk.byUuid(p503) or nil

		if typeof(byUuid) ~= "Instance" then
			return nil
		end

		local ok, result = pcall(t1.Match.pos, byUuid)

		return ok and result or nil
	end

	do
		t1.AutoWalk.note = function(p504, p505, p506)
			local AutoWalk = t1.AutoWalk
			local v2288 = AutoWalk.KIND[p504]

			if t15.AutoWalk ~= true or not t1._has(t15.WalkTo, v2288) then
				return
			end

			local Position

			if p504 ~= "TryPlaceTroop" then
				if typeof(p505) == "Vector3" then
					Position = p505
				elseif typeof(p505) == "Instance" then
					Position = p505
				elseif typeof(p506) == "Instance" then
					Position = p506
				end
			elseif typeof(p506) == "Vector3" then
				Position = p506
			elseif typeof(p506) == "CFrame" then
				Position = p506.Position
			end

			AutoWalk.aim(v2288, Position)
		end
	end

	do
		t1.AutoWalk.unbind = function()
			local AutoWalk = t1.AutoWalk

			t1._drop(AutoWalk.conns)

			for _, v in pairs(AutoWalk.watched) do
				for _, v2 in ipairs(v) do
					pcall(function()
						v2:Disconnect()
					end)
				end
			end

			table.clear(AutoWalk.watched)
			AutoWalk.boundTo = nil
		end
	end

	t1.AutoWalk.watchUnit = function(p507)
		local AutoWalk = t1.AutoWalk
		local TroopLevel = p507:FindFirstChild("TroopLevel")

		if not TroopLevel or not TroopLevel:IsA("ValueBase") or AutoWalk.watched[TroopLevel] then
			return
		end

		local u2297 = t1._n(TroopLevel.Value)
		local connection = TroopLevel.Changed:Connect(function(p508)
			local v2299 = t1._n(p508)

			if u2297 < v2299 and p507.Parent and t1.Match.isMine(p507) then
				AutoWalk.aim("Upgrade", p507)
			end

			u2297 = v2299
		end)
		local connection2

		connection2 = p507.Destroying:Connect(function()
			pcall(function()
				connection:Disconnect()
			end)
			pcall(function()
				connection2:Disconnect()
			end)
			AutoWalk.watched[TroopLevel] = nil
		end)
		AutoWalk.watched[TroopLevel] = {
			connection,
			connection2
		}
	end
	t1.AutoWalk.bind = function()
		local AutoWalk = t1.AutoWalk
		local Troops = workspace:FindFirstChild("Troops")

		if not Troops or AutoWalk.boundTo == Troops then
			return
		end

		AutoWalk.unbind()
		AutoWalk.boundTo = Troops

		for _, child in ipairs(Troops:GetChildren()) do
			if child:IsA("Model") and t1.Match.isMine(child) then
				AutoWalk.watchUnit(child)
			end
		end

		AutoWalk.conns[#AutoWalk.conns + 1] = Troops.ChildAdded:Connect(function(child)
			task.delay(0.4, function()
				if not t1.Running or not t15.AutoWalk or not child.Parent or not child:IsA("Model") or not t1.Match.isMine(child) then
					return
				end

				AutoWalk.watchUnit(child)
				AutoWalk.aim("Placement", child)
			end)
		end)
	end
	t1._cleanups[#t1._cleanups + 1] = t1.AutoWalk.unbind
	t1.AutoWalk.resolve = function(p509)
		local target = p509.target

		if typeof(target) == "Vector3" and p509.kind == "Sell" then
			return target, nil
		end

		if typeof(target) == "Vector3" then
			t1.Match.dirty()

			local rec
			local v2307

			for _, v in ipairs(t1.Match.towers()) do
				local pos = v.pos
				local Magnitude = pos and Vector2.new(pos.X - target.X, pos.Z - target.Z).Magnitude

				if Magnitude and Magnitude < 4 and (not v2307 or Magnitude < v2307) then
					rec = v.rec
					v2307 = Magnitude
				end
			end

			if not rec then
				return target, nil
			end

			p509.target = rec
			target = rec
		end

		if target.Parent and t1.Match.isMine(target) then
			return t1.Match.pos(target), target
		end

		return nil
	end
	t1.AutoWalk.unitNames = function()
		local t162 = {}
		local t163 = {}

		for _, v in ipairs(t1.Match.slots()) do
			t162[#t162 + 1] = t1.Data.name(tostring(v.id))
		end

		for _, v in ipairs(t162) do
			if not (type(v) ~= "string" or v == "" or table.find(t163, v)) then
				t163[#t163 + 1] = v
			end
		end

		table.sort(t163)

		return t163
	end
	t1.AutoWalk.nameOf = function(p510)
		if not p510 then
			return nil
		end

		local ok, result = pcall(function()
			return t1.Data.name(p510.Name)
		end)

		if not ok or type(result) ~= "string" then
			return nil
		end

		local v2320 = table.find(t1.AutoWalk.unitNames(), result) and result or nil

		return v2320
	end

	do
		t1.AutoWalk.wants = function(p511)
			if #t15.WalkUnitsSeen ~= 0 then
				if p511 ~= nil then
					return table.find(t15.WalkUnits, p511) ~= nil
				end
			end

			return true
		end
	end

	t1.AutoWalk.syncUnits = function()
		local AutoWalk = t1.AutoWalk
		local v2322 = AutoWalk.unitNames()

		if #v2322 == 0 then
			return
		end

		local unitSig = table.concat(v2322, "\31")

		if unitSig == AutoWalk.unitSig and AutoWalk.unitDrop == AutoWalk.unitSigDrop then
			return
		end

		local unitDrop = AutoWalk.unitDrop

		AutoWalk.unitSig = unitSig
		AutoWalk.unitSigDrop = unitDrop

		local WalkUnits = type(t15.WalkUnits) == "table" and t15.WalkUnits or {}
		local WalkUnitsSeen = type(t15.WalkUnitsSeen) == "table" and t15.WalkUnitsSeen or {}
		local v2327 = #WalkUnitsSeen == 0

		if not v2327 then
			v2327 = true

			local v2328, v2329, v2330 = ipairs(WalkUnitsSeen)
			local v2331 = geniter(v2328, v2329, v2330)

			while true do
				local v2332 = table.pack(v2331())

				if not v2332[1] then
					break
				elseif not table.find(WalkUnits, v2332[3]) then
					v2327 = false

					break
				end
			end
		end

		local walkUnits = {}

		if v2327 then
			walkUnits = table.clone(v2322)
		else
			local v2334, v2335, v2336 = ipairs(WalkUnits)

			for _, v in v2334, v2335, v2336 do
				if table.find(v2322, v) then
					walkUnits[#walkUnits + 1] = v
				end
			end
		end

		local v2339 = table.concat(walkUnits, "\31") ~= table.concat(WalkUnits, "\31") or unitSig ~= table.concat(WalkUnitsSeen, "\31")
		local v2340 = table.clone(v2322)

		t15.WalkUnits = walkUnits
		t15.WalkUnitsSeen = v2340

		local unitDrop2 = AutoWalk.unitDrop

		if unitDrop2 then
			if t1._refreshValues then
				pcall(t1._refreshValues, unitDrop2, v2322, t1._set(walkUnits))
			elseif t1._refill then
				t1._refill(unitDrop2, "WalkUnits", v2322)
			end
		end

		if v2339 then
			t1._saveSoon()
		end
	end
	t1.AutoWalk.goal = function(p512, p513, p514, p515)
		if not p514 then
			return p513
		end

		if p512.offset == nil then
			local WalkRange = v16("WalkRange", t15.WalkRange)
			local v2343 = tonumber(t1.Data.range(p514.Name, t1.Match.levelOf(p514))) or 0

			p512.offset = Vector3.zero

			if WalkRange.Max > 0 and v2343 > 0 then
				for i = 1, 6 do
					local v2345 = WalkRange.Min + math.random() * (WalkRange.Max - WalkRange.Min)
					local v2346 = math.random() * math.pi * 2
					local v2347 = v2343 * v2345 / 100
					local vector3 = Vector3.new(math.cos(v2346) * v2347, 0, math.sin(v2346) * v2347)
					local hit = workspace:Raycast(p513 + vector3 + Vector3.new(0, 12, 0), Vector3.new(0, -40, 0), p515)

					if hit and math.abs(hit.Position.Y - p513.Y) < 12 then
						p512.offset = Vector3.new(vector3.X, hit.Position.Y - p513.Y, vector3.Z)

						break
					end
				end
			end
		end

		return p513 + p512.offset
	end
	t1.AutoWalk.jumpHeight = function(p516)
		if p516.UseJumpPower then
			return p516.JumpPower ^ 2 / (2 * workspace.Gravity)
		end

		return p516.JumpHeight
	end
	t1.AutoWalk.wallAhead = function(p517, p518, p519, p520)
		local Position = p517.Position
		local vector3 = Vector3.new(p519.X - Position.X, 0, p519.Z - Position.Z)
		local Magnitude = vector3.Magnitude

		if Magnitude < 1 then
			return false
		end

		local v2353 = vector3 / Magnitude
		local v2354 = Position.Y - p518.HipHeight - p517.Size.Y / 2
		local v2355 = math.min(Magnitude, math.max(2.5, p518.WalkSpeed * 0.3))
		local v2356 = t1.AutoWalk.jumpHeight(p518)

		for _, v in ipairs({
			0.4,
			1.2,
			2.2,
			3.4
		}) do
			local hit = workspace:Raycast(Vector3.new(Position.X, v2354 + v, Position.Z), v2353 * v2355, p520)

			if not hit or not (hit.Normal.Y < 0.7) then
				continue
			end

			local v2360 = hit.Position + v2353 * 0.6
			local hit2 = workspace:Raycast(Vector3.new(v2360.X, v2354 + v2356 + 2, v2360.Z), Vector3.new(0, -(v2356 + 2), 0), p520)

			return not hit2 or hit2.Position.Y - v2354 <= v2356 + 0.5
		end

		return false
	end
	t1.AutoWalk.jumpStep = function(p521, p522)
		local AutoWalk = t1.AutoWalk
		local v2363 = t1._hrp()
		local v2364 = t1._hum()
		local goalPos = AutoWalk.goalPos

		if not v2363 or not v2364 or not goalPos or not (v2364.Health > 0) then
			return
		end

		local state = v2364:GetState()

		if v2364.FloorMaterial == Enum.Material.Air or state == Enum.HumanoidStateType.Jumping or state == Enum.HumanoidStateType.Freefall then
			AutoWalk.slow = 0

			return
		end

		local Position = v2363.Position

		if Vector2.new(goalPos.X - Position.X, goalPos.Z - Position.Z).Magnitude < 1.5 then
			return
		end

		local AssemblyLinearVelocity = v2363.AssemblyLinearVelocity
		local slow = Vector2.new(AssemblyLinearVelocity.X, AssemblyLinearVelocity.Z).Magnitude < math.max(2, v2364.WalkSpeed * 0.25)

		if slow then
			slow = (AutoWalk.slow or 0) + p521
		end

		AutoWalk.slow = slow or 0

		local now = os.clock()

		if now - (AutoWalk.jumpedAt or 0) < 0.4 then
			return
		end

		p522.FilterDescendantsInstances = { LocalPlayer.Character }

		if AutoWalk.slow > 0.25 or AutoWalk.wallAhead(v2363, v2364, goalPos, p522) then
			local jumps = AutoWalk.jumps + 1

			AutoWalk.jumpedAt = now
			AutoWalk.slow = 0
			AutoWalk.jumps = jumps
			v2364.Jump = true
			v2364:ChangeState(Enum.HumanoidStateType.Jumping)
		end
	end
	t1._worker("autowalk", t1.AutoWalk.owner, function(p523)
		local AutoWalk = t1.AutoWalk

		if not t15.AutoWalk then
			AutoWalk.want = nil
			AutoWalk.unbind()
			t1.Move.drop("autowalk")
			p523.text = "[IDLE]"

			return
		end

		pcall(t1.AutoWalk.syncUnits)

		if not t1._needs("WalkTo", "Walk To", p523) then
			AutoWalk.want = nil
			t1.Move.drop("autowalk")

			return
		end

		if #t15.WalkUnitsSeen > 0 and not t1._needs("WalkUnits", "Walk Units", p523) then
			AutoWalk.want = nil
			t1.Move.drop("autowalk")

			return
		end

		if t1.Ctx.place() ~= "MATCH" then
			AutoWalk.want = nil
			AutoWalk.last = nil
			AutoWalk.unbind()
			t1.Move.drop("autowalk")
			p523.text = "[WAITING] Awaiting Match"

			return
		end

		AutoWalk.bind()

		if not AutoWalk.boundTo then
			t1._alarm("autowalk", 2, "autowalk:bind")
		end

		local want = AutoWalk.want

		if not want then
			t1.Move.drop("autowalk")
			p523.text = AutoWalk.last or "[READY] Next Action | " .. table.concat(t15.WalkTo, ", ")

			return
		end

		if not want.paused then
			if not t1._pause("autowalk", t15.WalkDelay, p523, "Walk") then
				return
			end

			local want2 = AutoWalk.want

			if not want2 then
				return
			end

			want2.paused = true
		end

		if not t1.Move.lease("autowalk") then
			p523.text = t1.Move.busyText()

			return
		end

		local Generation = t1.Generation
		local n68 = 0
		local v2377
		local BindableEvent = Instance.new("BindableEvent")
		local raycastParams = RaycastParams.new()

		raycastParams.FilterType = Enum.RaycastFilterType.Exclude
		raycastParams.RespectCanCollide = true

		local raycastParams2 = RaycastParams.new()

		raycastParams2.FilterType = Enum.RaycastFilterType.Exclude
		raycastParams2.RespectCanCollide = true

		local connection

		connection = RunService.Heartbeat:Connect(function(dt)
			if not t1.Running or Generation ~= t1.Generation or t1.Move.owner ~= "autowalk" then
				connection:Disconnect()

				return
			end

			AutoWalk.jumpStep(dt, raycastParams2)
		end)

		while t1.Running and Generation == t1.Generation and t15.AutoWalk and t1.Move.held("autowalk") do
			local want2 = AutoWalk.want

			if not want2 or not t1._has(t15.WalkTo, want2.kind) then
				AutoWalk.want = nil
				p523.text = AutoWalk.last or "[READY] Next Action | " .. table.concat(t15.WalkTo, ", ")

				break
			end

			local v2383 = t1._hrp()
			local v2384 = t1._hum()

			if not v2383 or not v2384 or not (v2384.Health > 0) then
				p523.text = "[WAITING] Awaiting Character"

				break
			end

			local v2385, v2386 = AutoWalk.resolve(want2)

			if not v2385 then
				if AutoWalk.want == want2 then
					AutoWalk.want = nil
				end

				AutoWalk.last = "[GONE] Unit | " .. want2.kind
				p523.text = AutoWalk.last

				break
			end

			if v2386 and not AutoWalk.wants(AutoWalk.nameOf(v2386)) then
				if AutoWalk.want == want2 then
					AutoWalk.want = nil
				end

				AutoWalk.last = "[SKIPPED] " .. tostring(AutoWalk.nameOf(v2386)) .. " | Not In Walk Units"
				p523.text = AutoWalk.last

				break
			end

			raycastParams.FilterDescendantsInstances = {
				LocalPlayer.Character,
				v2386
			}

			local v2387 = AutoWalk.goal(want2, v2385, v2386, raycastParams)

			AutoWalk.goalPos = v2387

			local v2388 = v2386 and t1.Data.name(v2386.Name) or "Unit"
			local Magnitude = Vector2.new(v2387.X - v2383.Position.X, v2387.Z - v2383.Position.Z).Magnitude

			if Magnitude <= 1 then
				AutoWalk.walks += 1

				if AutoWalk.want == want2 then
					AutoWalk.want = nil
				end

				AutoWalk.last = "[ARRIVED] " .. v2388 .. " | " .. want2.kind .. " | x" .. AutoWalk.walks
				p523.text = AutoWalk.last

				break
			end

			if t1.Move.contested("autowalk") then
				p523.pending = true

				break
			end

			if want2 ~= AutoWalk.cur then
				AutoWalk.cur = want2
				n68 = 0
			elseif v2377 and v2377 - Magnitude < 0.5 then
				n68 += 1
			else
				n68 = 0
			end

			v2377 = Magnitude

			if n68 >= 10 then
				if AutoWalk.want == want2 then
					AutoWalk.want = nil
				end

				AutoWalk.last = "[BLOCKED] " .. v2388 .. " | " .. math.floor(Magnitude + 0.5) .. " Studs"
				p523.text = AutoWalk.last

				break
			end

			p523.text = "[WALKING] " .. v2388 .. " | " .. want2.kind .. ", " .. math.floor(Magnitude + 0.5) .. " Studs"
			t1._wake("status")
			v2384:MoveTo(v2387)
			task.delay(AutoWalk.STEP, function()
				pcall(function()
					BindableEvent:Fire()
				end)
			end)
			t1.Move.await(v2383, {
				v2384.MoveToFinished,
				v2384.Died,
				BindableEvent.Event
			})
		end

		connection:Disconnect()
		BindableEvent:Destroy()
		AutoWalk.cur = nil
		AutoWalk.goalPos = nil
		AutoWalk.slow = 0
		t1.Move.release("autowalk")
	end)
	t1.Target = {
		owner = {
			text = "[IDLE]"
		},
		asked = {}
	}

	do
		local owner3 = t1.Target.owner

		t1._allWorkers[#t1._allWorkers + 1] = "target"

		local t164 = {
			"First",
			"Last",
			"Strongest",
			"Weakest",
			"Closest"
		}

		t1.Target.learn = function(p524)
			if type(p524) ~= "string" or p524 == "" or t1._has(t15.TargetModesSeen, p524) then
				return
			end

			t15.TargetModesSeen[#t15.TargetModesSeen + 1] = p524
			t1._saveSoon()
			t1._wake("hydrateSoon")
		end

		local function modes()
			if type(t15.TargetModesSeen) == "table" and #t15.TargetModesSeen > 0 then
				return table.clone(t15.TargetModesSeen)
			end

			return table.clone(t164)
		end

		t1.Target.modes = modes
		t1.Target.valid = function()
			local t165 = {}

			for _, v in ipairs(t1.Target.modes()) do
				t165[v:lower()] = true
			end

			return t165
		end
		t1.Target.raw = function(p525)
			local TroopTarget = typeof(p525) == "Instance" and p525:FindFirstChild("TroopTarget")

			return TroopTarget and TroopTarget:IsA("ValueBase") and tostring(TroopTarget.Value) or nil
		end
		t1.Target.current = function(p526)
			local v2397 = t1.Target.raw(p526)

			if v2397 then
				t1.Target.learn(v2397)
			end

			return v2397 and t1._title(v2397:lower()) or nil
		end
		t1.Target.set = function(p527, p528)
			if type(p528) ~= "string" then
				return true
			end

			local v2398 = p528:lower()

			for i = 1, #t1.Target.modes() + 2 do
				local v2400 = t1.Target.raw(p527)

				if v2400 and v2400:lower() == v2398 then
					return true
				end

				if t1._invoke("ChangeTargetting", p527) then
					t1._confirm(function()
						return t1.Target.raw(p527) ~= v2400
					end, 1)
					t1.Target.current(p527)

					continue
				end

				return false
			end

			local v2401 = t1.Target.raw(p527)
			local v2402 = v2401 ~= nil and v2401:lower() == v2398

			return v2402
		end

		local Target = t1.Target
		local Target2 = t1.Target

		t1.Target.pend = {}
		Target.slotWhy = {}
		Target2.cover = {}
		t1.Target.RULES = {
			"Boss In Range: Strongest",
			"Leaking Enemy: First",
			"Last Unit Before Base: First",
			"Flying In Range: Flying Or Soaring",
			"Area Units On Crowds: First",
			"Low Health Swarm: Weakest",
			"Split Bosses Across Units"
		}
		t1.Target.rule = function(p529)
			return t1._has(t15.SmartTargetRules, p529)
		end
		t1.Target.progress = function(p530)
			if p530.prog then
				return p530.prog
			end

			if p530.rec then
				local v2405, v2406 = t1.Paths.laneWalk(p530.rec)

				if v2405 and v2405 + v2406 > 0 then
					p530.prog = math.clamp(v2406 / (v2405 + v2406), 0, 1)

					return p530.prog
				end
			end

			local v2407 = t1.Paths.get()
			local prog = 0
			local huge = math.huge

			if v2407 and p530.pos then
				local v2410 = t1._flat(p530.pos)
				local v2411 = false

				for _, path in ipairs(v2407.paths) do
					if path.pathIndex == p530.path then
						v2411 = true
					end
				end

				for _, path in ipairs(v2407.paths) do
					if not v2411 or path.pathIndex == p530.path then
						for _, sample in ipairs(path.samples) do
							local Magnitude = (t1._flat(sample.pos) - v2410).Magnitude

							if Magnitude < huge then
								prog = sample.progress
								huge = Magnitude
							end
						end
					end
				end
			end

			p530.prog = prog

			return prog
		end
		t1.Target.reach = function(p531, p532)
			local v2419 = math.floor(p531.pos.X) .. ":" .. math.floor(p531.pos.Z) .. ":" .. math.floor(p532) .. ":" .. t1.Paths.rev
			local v2420 = t1.Target.cover[p531.hash]

			if v2420 and v2420.key == v2419 then
				return v2420.top
			end

			local t166 = {}
			local v2422 = t1.Paths.get()
			local v2423 = p532 * p532
			local paths = v2422 and v2422.paths or {}

			for _, path in ipairs(paths) do
				for _, sample in ipairs(path.samples) do
					local v2429 = sample.pos.X - p531.pos.X
					local v2430 = sample.pos.Z - p531.pos.Z

					if v2429 * v2429 + v2430 * v2430 <= v2423 then
						if (t166[path.pathIndex] or -1) < sample.progress then
							t166[path.pathIndex] = sample.progress
						end
					end
				end
			end

			t1.Target.cover[p531.hash] = {
				key = v2419,
				top = t166
			}

			return t166
		end
		t1.Target.plan = function(p533, p534)
			local Target3 = t1.Target
			local t167 = {}
			local t168 = {}
			local v2434 = Target3.rule("Last Unit Before Base: First")
			local v2435 = Target3.rule("Leaking Enemy: First")
			local v2436 = math.clamp(t1._n(t15.SmartLeakPct, 80), 50, 95) / 100
			local v2437 = Target3.rule("Boss In Range: Strongest")
			local v2438 = Target3.rule("Split Bosses Across Units")
			local v2439 = Target3.rule("Flying In Range: Flying Or Soaring")
			local v2440 = Target3.rule("Area Units On Crowds: First")
			local v2441 = Target3.rule("Low Health Swarm: Weakest")
			local v2442 = type(t15.SmartTargetRules) == "table" and next(t15.SmartTargetRules) ~= nil
			local t169 = {}

			for _, v in ipairs(p533) do
				local v2446 = t1.Upg.slotOf(v)
				local v2447 = v2446 and t15["SlotTarget" .. v2446] or "Smart"

				if v2447 == "Smart" then
					if t1.Data.role(v.id) == "Damage" and v.pos then
						local range = t1._n(v.range, 0) > 0 and v.range or t1.Data.range(v.id, v.level)
						local v2449 = range * range
						local t170 = {}
						local v2451, v2452, v2453 = ipairs(p534)

						for _, v2 in v2451, v2452, v2453 do
							if v2.pos then
								local v2456 = v2.pos.X - v.pos.X
								local v2457 = v2.pos.Z - v.pos.Z

								if v2456 * v2456 + v2457 * v2457 <= v2449 then
									t170[#t170 + 1] = v2
								end
							end
						end

						local t171 = {
							t = v,
							slot = v2446,
							near = t170,
							r = range
						}

						t168[#t168 + 1] = t171

						if v2434 then
							local v2459, v2460, v2461 = pairs(Target3.reach(v, range))

							for k, v2 in v2459, v2460, v2461 do
								if not t169[k] or t169[k].top < v2 then
									t169[k] = {
										top = v2,
										u = t171
									}
								end
							end
						end
					end
				else
					t167[v.hash] = {
						mode = v2447,
						why = "fixed"
					}
				end
			end

			local t172 = {}

			for _, v in ipairs(t168) do
				local t = v.t
				local near = v.near
				local v2469 = t1.Target.valid()
				local mode
				local why

				if v2442 then
					if #near == 0 then
						mode = nil
						why = "waiting (no enemies in range)"
					end
				else
					mode = "First"
					why = "no rules on"
				end

				if v2442 and #near > 0 then
					if v2434 then
						local v2472, v2473, v2474 = pairs(t169)
						local v2475 = geniter(v2472, v2473, v2474)

						repeat
							local v2476 = table.pack(v2475())

							if not v2476[1] then
								break
							end

							local v2477 = v2476[2]

							if (v2476[3]).u == v then
								for _, v2 in ipairs(near) do
									if v2.path == v2477 or t1.Paths.count() <= 1 then
										mode = "First"
										why = "last unit before base"

										break
									end
								end
							end
						until mode
					end

					if not mode and v2435 then
						local n69 = 0
						local v2481, v2482, v2483 = ipairs(near)

						for _, v2 in v2481, v2482, v2483 do
							n69 = math.max(n69, Target3.progress(v2))
						end

						if v2436 <= n69 then
							why = "leak " .. math.floor(n69 * 100) .. "%"
							mode = "First"
						end
					end

					local area = t1.Data.profile(t.id).area

					if not mode and v2437 then
						local n70 = 0
						local v2488, v2489, v2490 = ipairs(near)

						for _, v2 in v2488, v2489, v2490 do
							if v2.boss then
								n70 += 1
							end
						end

						if n70 > 0 and (not area or n70 == #near) and v2469.strongest then
							why = area and "boss alone in range" or "boss in range"
							mode = "Strongest"

							if v2438 then
								t172[#t172 + 1] = v
							end
						end
					end

					if not mode and v2439 then
						local v2493 = false
						local v2494 = false
						local v2495, v2496, v2497 = ipairs(near)

						for _, v2 in v2495, v2496, v2497 do
							if t1._n(t1.Match.statOf(v2.rec, "Soaring")) > 0 then
								v2493 = true
							end

							if t1._n(t1.Match.statOf(v2.rec, "Flying")) > 0 then
								v2494 = true
							end
						end

						if v2493 and v2469.soaring then
							mode = "Soaring"
							why = "soaring in range"
						elseif (v2494 or v2493) and v2469.flying then
							mode = "Flying"
							why = "flying in range"
						end
					end

					if not mode and v2440 and area and #near >= 3 then
						why = "crowd of " .. #near
						mode = "First"
					end

					if not mode and v2441 and not area and #near >= 4 and v2469.weakest then
						local n71 = 0
						local v2501, v2502, v2503 = ipairs(near)

						for _, v2 in v2501, v2502, v2503 do
							if v2.maxHp > 0 and v2.hp / v2.maxHp < 0.4 then
								n71 += 1
							end
						end

						if n71 * 2 >= #near then
							mode = "Weakest"
							why = "low health swarm"
						end
					end

					if not mode then
						why = #near .. " in range"
						mode = "First"
					end
				end

				v.mode = mode
				v.why = why
			end

			table.sort(t172, function(p535, p536)
				return t1.Data.worth(p535.t.id, p535.t.level) > t1.Data.worth(p536.t.id, p536.t.level)
			end)

			local t173 = {}

			for _, v in ipairs(t172) do
				local v2509
				local v2510, v2511, v2512 = ipairs(v.near)

				for _, v2 in v2510, v2511, v2512 do
					if v2.boss and not t173[v2.id] and (not v2509 or v2509.hp < v2.hp) then
						v2509 = v2
					end
				end

				if v2509 then
					t173[v2509.id] = true
				else
					v.mode = "First"
					v.why = "boss split"
				end
			end

			table.clear(Target3.slotWhy)

			for _, v in ipairs(t168) do
				t167[v.t.hash] = {
					mode = v.mode,
					why = v.why,
					smart = true
				}

				local slot = v.slot and Target3.slotWhy[v.slot]

				if v.slot and (not slot or slot.mode == nil and v.mode ~= nil or slot.mode == "First" and v.mode and v.mode ~= "First") then
					Target3.slotWhy[v.slot] = {
						mode = v.mode,
						why = v.why
					}
				end
			end

			return t167
		end
		t1.Target.slotText = function(p537)
			if t15["SlotTarget" .. p537] ~= "Smart" then
				return "Fixed: " .. tostring(t15["SlotTarget" .. p537])
			end

			local id

			for _, v in ipairs(t1.Match.slots()) do
				if v.slot == p537 then
					id = v.id
				end
			end

			if id and t1.Data.role(id) ~= "Damage" then
				return "Smart: not managed (" .. t1._title((tostring(t1.Data.tag(id)):match("%[([^%]]+)%]$") or t1.Data.role(id)):lower()) .. " unit)"
			end

			local v2521 = t1.Target.slotWhy[p537]

			if v2521 and v2521.mode then
				return "Smart now: " .. v2521.mode .. " â€” " .. v2521.why
			end

			return "Smart: waiting (no enemies in range)"
		end
		t1._worker("target", owner3, function(p538)
			if not t15.AutoTarget then
				p538.text = "[IDLE]"

				return
			end

			if t1.Macro.pausing("Auto Target") then
				p538.text = "[PAUSED] Strategy Running"

				return
			end

			if t1.Match.state() ~= "MATCH" then
				table.clear(t1.Target.slotWhy)
				p538.text = t1.Match.idle()

				return
			end

			local v2522 = t1.Match.towers()

			if #v2522 == 0 then
				p538.text = "[WAITING] Awaiting Units"

				return
			end

			local Target3 = t1.Target
			local v2524 = t1.Match.enemies()
			local v2525 = Target3.plan(v2522, v2524)
			local now = os.clock()
			local u2527
			local v2528 = math.clamp(t1._n(t15.SmartSwitchHold, 1500), 500, 5000) / 1000

			local function v2529(p539)
				u2527 = u2527 and math.min(u2527, p539) or p539
			end

			for _, v in ipairs(v2522) do
				local v2532 = v2525[v.hash]
				local mode = v2532 and v2532.mode
				local v2534 = t1.Target.current(v.rec)

				if t1.Data.role(v.id) == "Farm" or not mode or not (v2534 ~= mode and t1.Target.valid()[mode:lower()]) then
					Target3.pend[v.hash] = nil

					continue
				end

				local v2535 = Target3.pend[v.hash]

				if not v2535 or v2535.mode ~= mode then
					v2535 = {
						mode = mode,
						at = now
					}
					Target3.pend[v.hash] = v2535
				end

				local v2536 = Target3.asked[v.hash]

				if t1._backed("target:" .. v.hash) then
					v2529(5)

					continue
				end

				if v2532.smart and v2534 ~= nil and now - v2535.at < v2528 then
					v2529(v2528 - (now - v2535.at))

					continue
				end

				if v2536 and (v2536.mode == mode and now - v2536.at < 10 or now - v2536.at < 3) then
					v2529((v2536.mode == mode and 10 or 3) - (now - v2536.at))

					continue
				end

				p538.text = "[TARGET] " .. t1.Data.name(v.id) .. " | " .. mode
				t1._wake("status")
				Target3.asked[v.hash] = {
					mode = mode,
					at = now
				}

				if not t1.Target.set(v.rec, mode) then
					t1._backoff("target:" .. v.hash, 30)
				end

				if not t15.AutoTarget then
					return
				end

				if t1._pause("target", t15.TargetDelay, p538, "Next Target") then
					continue
				end

				return
			end

			if u2527 then
				t1._alarm("target", u2527 + 0.1, "target:hold")
			end

			if #v2524 > 0 then
				t1._alarm("target", 0.75, "target:tick")
			end

			local v2537 = false

			for _, v in ipairs(v2524) do
				v2537 = v2537 or v.boss
			end

			local text = #v2524 == 0 and "[WAITING] Awaiting Enemies"

			if not text then
				text = "[COMPLETED] Targets Set | " .. (v2537 and "Boss Up" or #v2522 .. " Units")
			end

			p538.text = text
		end)
	end

	t1.Ability = {
		owner = {
			text = "[IDLE]"
		},
		used = 0
	}

	do
		local owner3 = t1.Ability.owner

		t1._allWorkers[#t1._allWorkers + 1] = "ability"
		t1.Ability.datas = function()
			local SharedSettings = t1.mod("SharedSettings")

			return type(SharedSettings) == "table" and type(SharedSettings.MatchAbilityDatas) == "table" and SharedSettings.MatchAbilityDatas or nil
		end
		t1.Ability.name = function(p540)
			local v2543 = t1.Ability.datas()
			local v2544 = v2543 and v2543[p540]

			return type(v2544) == "table" and type(v2544.Display) == "string" and v2544.Display or t1._title(tostring(p540))
		end
		t1.Ability.list = function(p541)
			local t174 = {}
			local MatchAbilities = t1.mod("MatchAbilities")

			if type(MatchAbilities) ~= "table" or type(MatchAbilities.GetAbilities) ~= "function" then
				return t174
			end

			local ok, result = pcall(MatchAbilities.GetAbilities, MatchAbilities, "Global")

			if ok and type(result) == "table" then
				for _, v in pairs(result) do
					t174[#t174 + 1] = {
						id = v,
						name = t1.Ability.name(v)
					}
				end
			end

			local ok2, result2 = pcall(MatchAbilities.GetAbilities, MatchAbilities, "Troop")
			local v2553 = ok2 and type(result2) == "table" and result2 or {}

			for _, v in ipairs(p541) do
				local ok3, result3 = pcall(MatchAbilities.GetAbilities, MatchAbilities, "Troop", v.rec)

				if ok3 and type(result3) == "table" then
					for _, v2 in pairs(result3) do
						if table.find(v2553, v2) then
							t174[#t174 + 1] = {
								id = v2,
								t = v,
								name = t1.Ability.name(v2)
							}
						end
					end
				end
			end

			return t174
		end
		t1.Ability.names = function()
			local t175 = {}
			local t176 = {}
			local v2562 = t1.Ability.datas() or {}

			for k in pairs(v2562) do
				local v2564 = t1.Ability.name(k)

				if not t175[v2564] then
					t175[v2564] = true
					t176[#t176 + 1] = v2564
				end
			end

			table.sort(t176)

			return t176
		end
		t1.Ability.inRange = function(p542, p543, p544)
			if not p542.pos then
				return 0
			end

			local range = p542.range or t1.Data.range(p542.id, p542.level)
			local n72 = 0

			for _, v in ipairs(p543) do
				if v.pos and (not p544 or v.boss) then
					local v2569 = v.pos - p542.pos

					if Vector3.new(v2569.X, 0, v2569.Z).Magnitude <= range then
						n72 += 1
					end
				end
			end

			return n72
		end
		t1.Ability.left = function(p545)
			local MatchAbilities = t1.mod("MatchAbilities")

			if type(MatchAbilities) ~= "table" or type(MatchAbilities.GetAbilityDebounceData) ~= "function" then
				return 0
			end

			local ok, result = pcall(MatchAbilities.GetAbilityDebounceData, MatchAbilities, LocalPlayer, p545.id, p545.t and p545.t.uuid or nil)

			if not ok or type(result) ~= "table" then
				return 0
			end

			if result.Type == "Cooldown" then
				return math.max(0, tonumber(result.Value) or 0)
			end

			if result.Type == "Uses" then
				return (tonumber(result.Value) or 0) > 0 and 0 or math.huge
			end

			return 0
		end
		t1._worker("ability", owner3, function(p546)
			if not t15.AutoAbility then
				p546.text = "[IDLE]"

				return
			end

			if t1.Match.state() ~= "MATCH" then
				p546.text = t1.Match.idle()

				return
			end

			local v2573 = t1.Match.towers()
			local v2574 = t1.Match.present()
			local value = select(1, t1.Match.wave())

			if t1._n(t15.AbilityFromWave) > 0 and value < t1._n(t15.AbilityFromWave) then
				p546.text = "[WAITING] Awaiting Wave | " .. value .. "/" .. t1._n(t15.AbilityFromWave)
				t1._alarm("ability", 3, "ability:wave")

				return
			end

			local v2576 = math.max(1, t1._n(t15.AbilityMinEnemies, 1))
			local u2577

			local function v2578(p547)
				local t = p547.t

				if type(t15.AbilityPicks) == "table" and #t15.AbilityPicks > 0 and not table.find(t15.AbilityPicks, p547.name) then
					return false, "Off"
				end

				local v2580 = t and t1.Match.slotOf(t.id)
				local v2581 = v2580 and t15["SlotAbility" .. v2580] or "Ability Actions"

				if v2581 == "Off" then
					return false, "Off"
				end

				if v2581 == "On Cooldown" then
					return true
				end

				if v2581 == "Boss In Range" or v2581 == "Enemies In Range" then
					u2577 = u2577 or t1.Match.enemies()

					if t then
						if v2581 == "Boss In Range" then
							return t1.Ability.inRange(t, u2577, true) > 0, "Range"
						end

						return t1.Ability.inRange(t, u2577) >= v2576, "Range"
					end

					return v2581 == "Boss In Range" and v2574.boss == true or v2581 ~= "Boss In Range" and v2574.count >= v2576, "Range"
				end

				if v2581 == "Boss Waves" then
					return v2574.boss == true, "Boss"
				end

				if v2581 == "With Enemies" then
					return v2574.count >= v2576, "Enemies"
				end

				if t and t1._has(t15.AbilityActions, "Skip Farm Units") and t1.Data.role(t.id) == "Farm" then
					return false, "Off"
				end

				if t1._has(t15.AbilityActions, "Only On Boss Waves") and not v2574.boss then
					return false, "Boss"
				end

				if t1._has(t15.AbilityActions, "Only With Enemies") and v2574.count < v2576 then
					return false, "Enemies"
				end

				return true
			end

			local v2582 = false
			local v2583
			local v2584
			local v2585 = false

			for _, v in ipairs(t1.Ability.list(v2573)) do
				local name = v.name
				local v2589, v2590 = v2578(v)

				if not (v2589 or v2590 == "Off") then
					v2584 = v2584 or v2590
				end

				if not (v2589 or v2590 ~= "Range") then
					v2585 = true
				end

				if not v2589 then
					continue
				end

				v2582 = true

				local v2591 = "ability:" .. tostring(v.id) .. ":" .. tostring(v.t and v.t.hash or 0)
				local v2592 = t1.Ability.left(v)

				if v2592 > 0 then
					if v2592 < math.huge then
						v2583 = v2583 and math.min(v2583, v2592) or v2592
					end

					continue
				end

				if t1._backed(v2591) then
					continue
				end

				p546.text = "[ABILITY] " .. (v.t and t1.Data.name(v.t.id) or "Global") .. " | " .. name
				t1._wake("status")

				local MatchAbilities_UseAbility

				if v.t then
					MatchAbilities_UseAbility = t1._invoke("MatchAbilities_UseAbility", v.id, v.t.rec)
				else
					MatchAbilities_UseAbility = t1._invoke("MatchAbilities_UseAbility", v.id)
				end

				if MatchAbilities_UseAbility and t1._confirm(function()
					return t1.Ability.left(v) > 0
				end, 1) then
					t1.Ability.used += 1
					t1._backoff(v2591, 1)
				else
					t1._backoff(v2591, 3)
				end

				if not t15.AutoAbility then
					return
				end

				if t1._pause("ability", t15.AbilityDelay, p546, "Next Ability") then
					continue
				end

				return
			end

			if v2582 or not v2584 then
				if v2582 then
					p546.text = "[READY] Abilities | x" .. t1.Ability.used
					t1._alarm("ability", math.clamp(v2583 or 1, 0.5, v2585 and 1 or 10), "ability:poll")
				else
					p546.text = "[WAITING] Awaiting Abilities"
					t1._alarm("ability", 5, "ability:poll")
				end
			else
				p546.text = v2584 == "Boss" and "[WAITING] Awaiting Boss" or v2584 == "Range" and "[WAITING] Awaiting Range" or "[WAITING] Awaiting Enemies | " .. v2574.count .. "/" .. v2576
				t1._alarm("ability", v2584 == "Boss" and 3 or v2584 == "Range" and 1 or 2, "ability:held")
			end
		end)
	end

	t1.DiffVote = {
		owner = {
			text = "[IDLE]"
		}
	}

	do
		local owner3 = t1.DiffVote.owner

		t1._allWorkers[#t1._allWorkers + 1] = "diffvote"
		t1.DiffVote.frame = function()
			local PlayerGui = LocalPlayer:FindFirstChildOfClass("PlayerGui")
			local VotingUI = PlayerGui and PlayerGui:FindFirstChild("VotingUI")
			local VoteFrame = VotingUI and VotingUI:FindFirstChild("VoteFrame")
			local VoteMainFrame = VoteFrame and VoteFrame:FindFirstChild("VoteMainFrame")

			return VoteMainFrame and VoteMainFrame:FindFirstChild("MainFrame"), VoteFrame
		end
		t1.DiffVote.cards = function()
			local v2599 = t1.DiffVote.frame()
			local t177 = {}

			if not v2599 then
				return t177
			end

			for _, child in ipairs(v2599:GetChildren()) do
				if child:IsA("Frame") and child.Visible then
					if (child:FindFirstChild("Card") or child):FindFirstChild("Vote") then
						t177[#t177 + 1] = child.Name
					end
				end
			end

			return t177
		end
		t1.DiffVote.list = function()
			local t178 = {}

			for _, v in ipairs(t20) do
				t178[#t178 + 1] = t1._title(v)
			end

			for _, v in ipairs(t1.DiffVote.cards()) do
				if not table.find(t178, t1._title(v)) then
					t178[#t178 + 1] = t1._title(v)
				end
			end

			return t178
		end
		t1.DiffVote.open = function()
			return t1.Match.voting() == true
		end
		t1.DiffVote.mine = function()
			local VotingFolder = ReplicatedStorage:FindFirstChild("VotingFolder")
			local Players2 = VotingFolder

			Players2 = Players2 and VotingFolder:FindFirstChild("Players")

			local v2610 = Players2 and Players2:FindFirstChild("Player_" .. LocalPlayer.UserId)

			return v2610 and v2610:IsA("StringValue") and v2610.Value or nil
		end
		t1.DiffVote.choice = function()
			local v2611
			local v2612

			for _, v in ipairs(t1.DiffVote.cards()) do
				if t1._has(t15.DifficultyPicks, t1._title(v)) then
					local v2615 = table.find(t20, v) or t15.DifficultyOrder == "Lowest" and 99 or 0

					if not v2611 or t15.DifficultyOrder == "Lowest" and v2615 < v2612 or t15.DifficultyOrder ~= "Lowest" and v2612 < v2615 then
						v2611 = v
						v2612 = v2615
					end
				end
			end

			return v2611
		end
		t1.DiffVote.nextText = function()
			local v2616 = t1.DiffVote.open() and t1.DiffVote.choice()

			if v2616 then
				return "[NEXT] " .. t1._title(v2616) .. " | On The Board"
			end

			local v2617 = #t15.DifficultyPicks

			if v2617 == 0 then
				return "[WAITING] Awaiting Selection | Cards"
			end

			return "[READY] Next Vote | " .. (t15.DifficultyOrder == "Lowest" and "Easiest" or "Hardest") .. " Of " .. v2617 .. (v2617 == 1 and " Card" or " Cards")
		end
		t1._worker("diffvote", owner3, function(p548)
			if not t15.AutoDifficulty then
				p548.text = "[IDLE]"

				return
			end

			if t1.Match.state() == "LOBBY" then
				p548.text = "[WAITING] Awaiting Match"

				return
			end

			if not t1.DiffVote.open() then
				p548.text = "[COMPLETED] Difficulty | " .. tostring(t1.Match.difficulty() or "Decided")

				return
			end

			local v2618 = t1.DiffVote.choice()

			if not v2618 then
				p548.text = "[WAITING] Awaiting Vote | No Picked Card Shown"

				return
			end

			if t1.DiffVote.mine() == v2618 then
				p548.text = "[WAITING] Awaiting Players | Voted " .. t1._title(v2618)

				return
			end

			if not t1._pause("diffvote", t15.VoteDelay, p548, "Vote") then
				return
			end

			p548.text = "[VOTE] " .. t1._title(v2618) .. " | " .. t1.Match.mapName()
			t1._wake("status")
			t1._invoke("VoteMap", v2618)

			if t1._confirm(function()
				return not t1.DiffVote.open() or t1.DiffVote.mine() == v2618
			end, 3) then
				if t1.DiffVote.open() then
					p548.text = "[WAITING] Awaiting Players | Voted " .. t1._title(v2618)
				else
					p548.text = "[COMPLETED] Difficulty | " .. t1._title(v2618)
				end
			else
				p548.text = "[RETRY] Difficulty | Vote Not Counted"
				t1._alarm("diffvote", 3, "diffvote:retry")
			end
		end)
	end

	t1.Skip = {
		owner = {
			text = "[IDLE]"
		},
		skipped = 0,
		open = false
	}

	do
		local owner3 = t1.Skip.owner

		t1._allWorkers[#t1._allWorkers + 1] = "skip"
		t1.Skip.isOpen = function()
			return t1.Match.canSkip() == true and not t1.Match.skipVoted()
		end
		t1.Skip.hold = function()
			local SkipHoldWhen = t15.SkipHoldWhen
			local v2621 = t1._has(SkipHoldWhen, "Boss")
			local v2622 = t1._has(SkipHoldWhen, "Leak")
			local v2623 = t1._has(SkipHoldWhen, "Crowd")
			local v2624 = (v2621 or v2622 or v2623) and t1.Match.present()

			if v2621 and v2624.boss then
				return "[WAITING] Awaiting Boss | Alive", 2
			end

			if v2622 then
				local v2625 = v2624.lead * 100

				if t1._n(t15.SkipLeakAt, 75) <= v2625 then
					return "[WAITING] Awaiting Path | Lead " .. math.floor(v2624.lead * 100) .. "%", 1
				end
			end

			if t1._has(SkipHoldWhen, "Health") then
				local v2626 = t1.Match.livesPct()

				if v2626 and v2626 < t1._n(t15.SkipMinHP, 30) then
					return "[WAITING] Awaiting Health | " .. math.floor(v2626) .. "%", 2
				end
			end

			if v2623 then
				local count = v2624.count

				if t1._n(t15.SkipMaxEnemies, 20) < count then
					return "[WAITING] Awaiting Clear | " .. v2624.count .. "/" .. t1._n(t15.SkipMaxEnemies, 20) .. " Enemies", 2
				end
			end

			return nil
		end
		t1._worker("skip", owner3, function(p549)
			if not t15.AutoSkip then
				p549.text = "[IDLE]"

				return
			end

			local v2628 = t1.Match.state()
			local v2629 = v2628 == "PREGAME" and not t1.Match.voting()

			if not (v2628 == "MATCH" or v2629) then
				p549.text = t1.Match.idle()

				return
			end

			local wave = v2629 and 0 or select(1, t1.Match.wave())

			if v2629 and not t15.SkipIntermission then
				p549.text = "[WAITING] Awaiting Wave | Intermission"

				return
			end

			if not v2629 and wave < t1._n(t15.SkipFromWave, 1) then
				p549.text = "[WAITING] Awaiting Wave | " .. wave .. "/" .. t1._n(t15.SkipFromWave, 1)

				return
			end

			local v2631 = t1._n(t15.SkipUntilWave)

			if v2631 > 0 and v2631 <= wave then
				p549.text = "[COMPLETED] Skip Until Wave " .. v2631 .. " | x" .. t1.Skip.skipped

				return
			end

			if not t1.Skip.isOpen() then
				if v2629 then
					p549.text = "[WAITING] Awaiting Skip | Intermission"
				else
					p549.text = "[READY] Skip | x" .. t1.Skip.skipped
				end

				return
			end

			local v2632, v2633 = t1.Skip.hold()

			if v2632 then
				p549.text = v2632
				t1._alarm("skip", v2633, "skip:hold")

				return
			end

			if t1.Skip.wave == wave then
				return
			end

			if not t1._pause("skip", t15.SkipDelay, p549, "Skip") then
				return
			end

			p549.text = v2629 and "[SKIP] Intermission" or "[SKIP] Wave " .. wave
			t1._wake("status")
			t1._invoke("VoteSkipWave")

			if not t1._confirm(function()
				return t1.Match.skipVoted() or not t1.Match.canSkip()
			end, 1.5) then
				p549.text = "[RETRY] Skip Vote | Not Counted"
				t1._alarm("skip", 2, "skip:retry")

				return
			end

			t1.Skip.wave = wave
			t1.Skip.skipped += 1
			p549.text = "[READY] Skip | x" .. t1.Skip.skipped
		end)
	end

	t1.End = {
		owner = {
			text = "[IDLE]"
		},
		tries = 0
	}

	do
		local owner3 = t1.End.owner

		t1._allWorkers[#t1._allWorkers + 1] = "matchend"
		t1.End.canReplay = function()
			return not workspace:GetAttribute("ISRANKED")
		end
		t1.End.result = function()
			if t1.G.result then
				return t1.G.result
			end

			return nil
		end
		t1.Match.result = function()
			local v2635 = t1.End.result()

			if type(v2635) == "table" then
				return v2635.victory == true and "Victory" or "Defeat"
			end

			return nil
		end
		t1.Match.idle = function(p550)
			if t1.Match.state() ~= "RESULTS" then
				return p550 or "[WAITING] Awaiting Match"
			end

			local v2636 = t1.Match.result()

			return v2636 and "[COMPLETED] " .. v2636 or "[WAITING] Awaiting Verdict"
		end
		t1.End.action = function()
			local v2637 = t1.End.result()
			local v2638 = type(v2637) == "table" and v2637.victory == true
			local WinAction = v2638 and t15.WinAction or t15.LossAction

			if WinAction == "Stay" then
				return WinAction, v2638
			end

			if not (WinAction ~= "Replay" or t1.End.canReplay()) then
				WinAction = "Lobby"
			end

			return WinAction, v2638
		end
		t1.End.goalFile = "barrage_toilettowerdefense_goal.json"
		t1.End.goalData = function()
			local _goal = t1.End._goal

			if not _goal then
				if readfile then
					local ok, result = pcall(function()
						return HttpService:JSONDecode(readfile(t1.End.goalFile))
					end)

					if ok and type(result) == "table" then
						_goal = result
					end
				end

				_goal = _goal or {}
				t1.End._goal = _goal
			end

			return _goal
		end
		t1.End.saveGoal = function()
			if writefile then
				pcall(function()
					writefile(t1.End.goalFile, HttpService:JSONEncode(t1.End.goalData()))
				end)
			end
		end
		t1.End.goal = function()
			local v2643 = t1.End.goalData()
			local v2644 = t1._n(t15.StopAfterRounds)
			local v2645 = t1._n(t15.StopAfterMinutes)

			if v2644 <= 0 and v2645 <= 0 then
				return nil
			end

			local sig = v2644 .. ":" .. v2645

			if v2643.sig ~= sig or not v2643.at then
				local now = os.time()

				v2643.sig = sig
				v2643.rounds = 0
				v2643.at = now
				t1.End.saveGoal()
			end

			if v2644 > 0 and v2644 <= t1._n(v2643.rounds) then
				return v2644 .. (v2644 == 1 and " Round" or " Rounds") .. " Played"
			end

			if v2645 > 0 and v2645 * 60 <= os.time() - t1._n(v2643.at) then
				return t1.Hook.clock(os.time() - t1._n(v2643.at)) .. " Played"
			end

			return nil
		end
		t1.End.countRound = function()
			local v2648 = t1.End.goalData()

			if v2648.sig then
				v2648.rounds = t1._n(v2648.rounds) + 1
				t1.End.saveGoal()
			end
		end
		t1.End.sessionText = function()
			local v2649 = t1.Hook.record()
			local v2650 = v2649.wins + v2649.losses
			local v2651 = v2650 == 0 and "[SESSION] No Matches | This Session"

			if not v2651 then
				v2651 = "[SESSION] " .. v2650 .. (v2650 == 1 and " Match" or " Matches") .. " | " .. v2649.wins .. "W " .. v2649.losses .. "L, " .. t1.Hook.clock(math.max(os.time() - v2649.startedAt, 0))
			end

			local v2652 = t1._n(t15.StopAfterRounds)
			local v2653 = t1._n(t15.StopAfterMinutes)

			if v2652 > 0 or v2653 > 0 then
				local v2654 = t1.End.goalData()
				local t179 = {}

				if v2652 > 0 then
					t179[#t179 + 1] = math.min(t1._n(v2654.rounds), v2652) .. "/" .. v2652 .. " Rounds"
				end

				if v2653 > 0 then
					t179[#t179 + 1] = math.floor((os.time() - t1._n(v2654.at, os.time())) / 60) .. "/" .. v2653 .. " Min"
				end

				v2651 ..= "\n[GOAL] " .. table.concat(t179, ", ")
			end

			return v2651
		end
		t1.End.close = function(p551, p552)
			if p552 then
				p552.text = "[CLOSING] Game | " .. p551
			end

			t1._wake("status")

			if not t1.End.closing then
				t1.End.closing = true
				task.delay(2, function()
					if not t1.Running then
						return
					end

					if not pcall(game.Shutdown, game) then
						pcall(LocalPlayer.Kick, LocalPlayer, "Barrage: session goal reached (" .. p551 .. ")")
					end
				end)

				return
			end
		end
		t1._worker("matchend", owner3, function(p553)
			if not t15.AutoMatchEnd then
				p553.text = "[IDLE]"

				return
			end

			if t1.Match.state() ~= "RESULTS" then
				t1.End.tries = 0
				p553.text = t1.Ctx.place() == "MATCH" and "[WAITING] Awaiting Results" or "[WAITING] Awaiting Match"

				return
			end

			if t1.End.key ~= t1.Match.roundId then
				t1.End.key = t1.Match.roundId
				t1.End.tries = 0
			end

			if t1.End.result() == nil then
				p553.text = "[WAITING] Awaiting Verdict"
				t1._alarm("matchend", 1, "matchend:verdict")

				return
			end

			local v2656, v2657 = t1.End.action()
			local v2658 = t1.End.goal()

			if v2658 then
				if t15.StopAction == "Close Game" then
					return t1.End.close(v2658, p553)
				end

				v2656 = "Lobby"
			end

			if v2656 == "Stay" then
				local v2659 = v2657 and "Victory"

				p553.text = "[COMPLETED] " .. (v2659 or "Defeat") .. " | Staying"

				return
			end

			local v2660 = v2656
			local tries = t1.End.tries

			if t1._n(t15.EndTries, 5) <= tries then
				if not t1._has(t15.EndActions, "Lobby If Stuck") or v2656 == "Lobby" then
					p553.text = "[FAILED] " .. v2660 .. " | " .. t1.End.tries .. " Tries"

					return
				end

				v2656 = "Lobby"
				v2660 = "Lobby"
			end

			if t1.End.tries == 0 then
				if not t1._pause("matchend", t15.EndDelay, p553, v2660, v2657 and "VICTORY" or "DEFEAT") then
					return
				end
			end

			t1.End.tries += 1
			p553.text = "[" .. (v2657 and "VICTORY" or "DEFEAT") .. "] " .. v2660 .. " | Try " .. t1.End.tries
			t1._wake("status")
			t1.End.send(v2656)

			if t1._confirm(function()
				return t1.Match.state() ~= "RESULTS"
			end, 8) then
				p553.text = "[COMPLETED] " .. v2660 .. " | " .. (v2657 and "Victory" or "Defeat")

				return
			end

			if t1._has(t15.EndActions, "Retry Until Teleported") then
				t1._alarm("matchend", 3, "matchend:retry")
			elseif t1.End.tries < t1._n(t15.EndTries, 5) then
				t1._alarm("matchend", 3, "matchend:retry")

				return
			end
		end)
	end

	t1.End.send = function(p554)
		if p554 == "Lobby" then
			t1._invoke("TeleportToLobby")
		else
			t1._invoke("PlayMatchAgain")
		end
	end
	t1.Leave = {
		owner = {
			text = "[IDLE]"
		}
	}

	local owner3 = t1.Leave.owner

	t1._allWorkers[#t1._allWorkers + 1] = "leave"
	t1._worker("leave", owner3, function(p555)
		if not t15.WaveLeave then
			p555.text = "[IDLE]"

			return
		end

		if t1.Match.state() ~= "MATCH" then
			p555.text = t1.Match.idle()

			return
		end

		local v2663 = math.max(1, t1._n(t15.WaveAt, 20))
		local value = select(1, t1.Match.wave())

		if value < v2663 then
			p555.text = "[WAITING] Awaiting Wave | " .. value .. "/" .. v2663

			return
		end

		p555.text = "[LEAVING] Wave " .. value .. " | Lobby"
		t1._wake("status")
		t1._invoke("TeleportToLobby")
		t1._alarm("leave", 8, "leave:retry")
	end)

	do
		local t180 = {
			"claim",
			"dquests",
			"passtiers",
			"passquests",
			"codes",
			"summon",
			"crates",
			"invsell",
			"evolve",
			"lock",
			"loadout",
			"equip",
			"trait",
			"boosts",
			"crateshop",
			"evo",
			"quests",
			"turkeys",
			"speed"
		}

		t1._liveMulti = function(p556, p557, p558)
			if type(p557) ~= "table" or #p557 == 0 then
				return
			end

			local v2666 = type(t15[p556]) == "table" and t15[p556] or {}
			local v2667 = type(t15[p556 .. "Seen"]) == "table" and t15[p556 .. "Seen"] or {}
			local v2668 = #v2667 == 0

			if not v2668 then
				v2668 = true

				local v2669, v2670, v2671 = ipairs(v2667)
				local v2672 = geniter(v2669, v2670, v2671)

				while true do
					local v2673 = table.pack(v2672())

					if not v2673[1] then
						break
					elseif not table.find(v2666, v2673[3]) then
						v2668 = false

						break
					end
				end
			end

			local t181 = {}

			if v2668 then
				t181 = table.clone(p557)
			else
				local v2675, v2676, v2677 = ipairs(v2666)

				for _, v in v2675, v2676, v2677 do
					if table.find(p557, v) then
						t181[#t181 + 1] = v
					end
				end
			end

			local v2680 = table.concat(t181, "\31") ~= table.concat(v2666, "\31") or table.concat(p557, "\31") ~= table.concat(v2667, "\31")
			local v2681 = p556 .. "Seen"
			local v2682 = table.clone(p557)

			t15[p556] = t181
			t15[v2681] = v2682

			if p558 then
				t1._refreshValues(p558, p557, t1._set(t181))
			end

			if v2680 then
				t1._saveSoon()
			end
		end
		t1.Queue = {
			owner = {
				text = "[IDLE]"
			},
			state = nil,
			joinedAt = 0
		}

		local owner4 = t1.Queue.owner

		t1._allWorkers[#t1._allWorkers + 1] = "queue"
		t1.Net.on("QueueLeaderChanged", function(p559)
			if type(p559) ~= "table" then
				return
			end

			local v2684 = false
			local Queue, state

			if type(p559.inAreaUserIds) == "table" then
				for _, inAreaUserId in pairs(p559.inAreaUserIds) do
					if tonumber(inAreaUserId) == LocalPlayer.UserId then
						v2684 = true

						break
					end
				end

				Queue = t1.Queue
				state = v2684

				if state then
					state = {
						at = os.clock(),
						id = p559.queueId,
						map = p559.mapId,
						players = tonumber(p559.playersInArea) or 0,
						max = tonumber(p559.maxPlayers) or 0,
						leader = p559.queueLeader == LocalPlayer,
						mode = p559.readyMode,
						difficulty = p559.difficulty
					}
				end

				if not state then
					state = nil
					Queue.state = state
					t1._wake("queue")
					t1._wake("status")

					return
				end
			else
				Queue = t1.Queue
				state = nil
			end

			Queue.state = state
			t1._wake("queue")
			t1._wake("status")
		end)
		t1.Queue.floorY = function()
			local NewWorlds = workspace:FindFirstChild("NewWorlds")
			local Lobby = NewWorlds and NewWorlds:FindFirstChild("Lobby")
			local Spawns = Lobby and Lobby:FindFirstChild("Spawns")
			local SpawnLocation = Spawns and Spawns:FindFirstChildWhichIsA("SpawnLocation", true)

			return SpawnLocation and SpawnLocation.Position.Y or nil
		end
		t1.Queue.buried = function(p560, p561, p562)
			local v2693 = t1.Queue.floorY()

			if not v2693 then
				return p562 == true
			end

			local _buried = t1.Queue._buried

			if not _buried then
				_buried = setmetatable({}, {
					__mode = "k"
				})
				t1.Queue._buried = _buried
			end

			local v2695 = _buried[p561]

			if v2695 and os.clock() - v2695.at < 30 then
				return v2695.v
			end

			local raycastParams = RaycastParams.new()

			raycastParams.FilterType = Enum.RaycastFilterType.Exclude
			raycastParams.RespectCanCollide = true

			local filterDescendantsInstances = { p560 }

			for _, player in ipairs(Players:GetPlayers()) do
				if player.Character then
					filterDescendantsInstances[#filterDescendantsInstances + 1] = player.Character
				end
			end

			raycastParams.FilterDescendantsInstances = filterDescendantsInstances

			local v2700 = p561.Position + Vector3.new(0, p561.Size.Y / 2, 0)
			local v2701 = math.max(v2700.Y, v2693) + 300
			local hit = workspace:Raycast(Vector3.new(v2700.X, v2701, v2700.Z), Vector3.new(0, v2700.Y - v2701, 0), raycastParams)
			local v2703 = hit ~= nil and hit.Position.Y > v2700.Y + 3
			local v2704

			if p562 then
				v2704 = v2703 or v2700.Y < v2693 - 6
			else
				v2704 = v2703 and v2700.Y < v2693 - 25
			end

			_buried[p561] = {
				v = v2704,
				at = os.clock()
			}

			return v2704
		end
		t1.Queue.models = function()
			local Queue = t1.Queue

			if Queue._models then
				if os.clock() - Queue._modelsAt < (#Queue._models > 0 and 10 or 1) then
					return Queue._models
				end
			end

			local models = {}
			local t182 = {}
			local Lifts = workspace:FindFirstChild("Lifts")

			local function v2709(p563, p564)
				if t182[p563] or not p563:IsA("Model") or not p563:IsDescendantOf(workspace) or p563:HasTag("OGPVPLift") then
					return
				end

				if not p564 and Lifts and p563:IsDescendantOf(Lifts) then
					return
				end

				local attribute = p563:GetAttribute("Map")
				local Area = p563:FindFirstChild("Area")

				if type(attribute) ~= "string" or not Area or not Area:IsA("BasePart") then
					return
				end

				t182[p563] = true

				local v2712

				for _, descendant in ipairs(p563:GetDescendants()) do
					if descendant.Name == "PlayersCount" and descendant:IsA("TextLabel") then
						v2712 = descendant

						break
					end
				end

				models[#models + 1] = {
					model = p563,
					area = Area,
					map = attribute,
					label = v2712,
					old = p564
				}
			end

			for _, v in ipairs(CollectionService:GetTagged("OGLift")) do
				v2709(v)
			end

			local NewWorlds = workspace:FindFirstChild("NewWorlds")
			local Lobby = NewWorlds and NewWorlds:FindFirstChild("Lobby")
			local descendants = Lobby and Lobby:GetDescendants() or {}

			for _, descendant in ipairs(descendants) do
				if descendant.Name == "Area" and descendant.Parent then
					v2709(descendant.Parent)
				end
			end

			if #models == 0 and Lifts then
				for _, child in ipairs(Lifts:GetChildren()) do
					v2709(child, true)
				end
			end

			local now = os.clock()

			Queue._models = models
			Queue._modelsAt = now

			return models
		end
		t1.Queue.lifts = function()
			local t183 = {}
			local serverTimeNow = workspace:GetServerTimeNow()

			for _, v in ipairs(t1.Queue.models()) do
				local model = v.model
				local v2730 = tonumber(model:GetAttribute("StartTime"))
				local v2731 = tonumber(model:GetAttribute("EndTime"))
				local v2732 = not (v2730 and serverTimeNow < v2730)

				if v2732 then
					v2732 = not (v2731 and serverTimeNow >= v2731)
				end

				if v2732 and model:IsDescendantOf(workspace) and v.area.Parent == model and not t1.Queue.buried(model, v.area, v.old) then
					t183[#t183 + 1] = {
						model = model,
						area = v.area,
						map = v.map,
						difficulty = model:GetAttribute("Difficulty"),
						players = v.label and tonumber(v.label.Text:match("^%s*(%d+)")) or 0,
						max = tonumber(model:GetAttribute("MaxPlayers")) or 4
					}
				end
			end

			return t183
		end
		t1.Queue.refused = setmetatable({}, {
			__mode = "k"
		})
		t1.Queue.best = function()
			local v2733 = t1._set(t15.QueueMaps)
			local v2734 = t1._hrp()
			local now = os.clock()
			local v2736 = t1._has(t15.QueueActions, "Empty Lift First")
			local v2737
			local v2738
			local n73 = 0
			local n74 = 0

			for _, v in ipairs(t1.Queue.lifts()) do
				if v2733[t1._title(v.map)] then
					n73 += 1

					if now < (t1.Queue.refused[v.area] or 0) then
						n74 += 1
					elseif v.players < v.max then
						local v2743 = (v2734 and (v.area.Position - v2734.Position).Magnitude or 0) + (v2736 and v.players > 0 and 1000000 or 0)

						if not v2737 or v2743 < v2738 then
							v2737 = v
							v2738 = v2743
						end
					end
				end
			end

			if v2737 then
				return v2737
			end

			if n73 == 0 then
				return nil, "No Open Lift For Your Maps"
			end

			if n74 == n73 then
				return nil, n74 .. " Lifts Closed To You"
			end

			return nil, "Picked Lifts Full"
		end
		t1.Queue.mapNames = function()
			local t184 = {}
			local t185 = {}

			local function v2746(p565)
				local v2747 = t1._title(p565)

				if not (v2747 == "" or t184[v2747]) then
					t184[v2747] = true
					t185[#t185 + 1] = v2747
				end
			end

			local SharedData = t1.mod("SharedData")
			local ok, result = pcall(function()
				return type(SharedData) == "table" and SharedData.MapDatas
			end)

			if ok and type(result) == "table" then
				for k in pairs(result) do
					if type(k) == "string" then
						v2746(k)
					end
				end
			end

			for _, v in ipairs(t1.Queue.models()) do
				v2746(v.map)
			end

			table.sort(t185)

			return t185
		end
		t1.Queue.inArea = function(p566)
			local v2754 = t1._hrp()

			if not v2754 or not p566 or not p566.Parent then
				return false
			end

			local v2755 = p566.CFrame:PointToObjectSpace(v2754.Position)
			local v2756 = p566.Size / 2

			return math.abs(v2755.X) <= v2756.X + 1 and math.abs(v2755.Z) <= v2756.Z + 1 and math.abs(v2755.Y) <= v2756.Y + 8
		end
		t1.Queue.choreBusy = function()
			if not t1._has(t15.QueueActions, "Wait For Lobby Chores") then
				return nil
			end

			for _, v in ipairs(t180) do
				local v2759 = t1._ownerOf[v]

				if v2759 and t31[v] and t1._flagOn(v) and v2759.running then
					return t1.Need.LABEL[v] or t1._title(v)
				end
			end

			return nil
		end
		t1.Need.def("Chores", "game", function()
			return t1.Queue.choreBusy() == nil
		end, function()
			return t1.Queue.choreBusy()
		end)
		t1.Need.def("Party", "game", function()
			return t1.Party.ready()
		end, function()
			return t1.Party.detail()
		end)
		t1._worker("queue", owner4, function(p567)
			if not t15.AutoQueue then
				t1.Move.drop("queue")
				p567.text = "[IDLE]"

				return
			end

			if not t1._await("queue", p567, "Lobby") then
				t1.Move.drop("queue")

				return
			end

			if t15.PartyRole == "Alt" then
				t1.Move.drop("queue")
				p567.text = "[COMPLETED] Party Alt | Host Starts The Match"

				return
			end

			if not t1._await("queue", p567, "Chores") then
				return
			end

			if t15.QueueInto == "Ranked" then
				p567.text = "[JOINING] Ranked | Matchmaking"
				t1.Net.fire("Matchmaking_JoinQueue_RankedPVP")
				t1._alarm("queue", 20, "retry:queue")

				return
			end

			if t15.QueueInto == "AFK" then
				p567.text = "[JOINING] AFK Area | Teleport"
				t1.Net.fire("TeleportToAFKArea")
				t1._alarm("queue", 20, "retry:queue")

				return
			end

			local state = t1.Queue.state

			if not state or not (os.clock() - state.at < 60) then
				local v2761, v2762 = t1.Queue.best()

				if not v2761 then
					p567.text = "[WAITING] Awaiting Lift | " .. v2762
					t1._alarm("queue", 2, "retry:queue")

					return
				end

				if not t1.Move.lease("queue") then
					p567.text = t1.Move.busyText()

					return
				end

				t1.Queue.state = nil

				local v2763 = false

				p567.text = "[JOINING] " .. t1._title(v2761.map) .. " | " .. v2761.players .. " / " .. v2761.max
				t1._wake("status")

				if t1.Move.held("queue") and t1.Move.to(v2761.area.Position) then
					v2763 = t1._confirm(function()
						return t1.Queue.state ~= nil
					end, 3) == nil
				end

				if t1.Queue.state then
					t1.Queue.joinedAt = os.clock()
					t1._wake("queue")
				else
					if v2763 and t15.AutoQueue and t1.Queue.inArea(v2761.area) then
						t1.Queue.refused[v2761.area] = os.clock() + 30
					end

					t1.Move.release("queue")
					t1._alarm("queue", 2, "retry:queue")
				end

				return
			end

			if t1.Move.held("queue") then
				t1._alarm("queue", 8, "hold:queue")
			end

			if not state.leader then
				p567.text = "[WAITING] Awaiting Leader | " .. state.players .. " / " .. state.max

				return
			end

			if t15.PartyRole == "Host" and t15.WaitForAlts then
				if not t1._await("queue", p567, "Party", true) then
					return
				end
			end

			if state.difficulty ~= nil and state.difficulty ~= t15.LiftDifficulty and t1._has(t5, t15.LiftDifficulty) and not t1._backed("liftdiff") then
				p567.text = "[SETTING] Difficulty | " .. t15.LiftDifficulty
				t1.Net.fire("SetLiftDifficulty", state.id, t15.LiftDifficulty)
				t1._backoff("liftdiff", 3)

				return
			end

			local thread = t1.Move.held("queue") and task.spawn(function()
				while t1.Move.held("queue") do
					task.wait(4)
				end
			end)
			local queue = t1._pause("queue", t15.QueueDelay, p567, "Start Match")

			if thread then
				pcall(task.cancel, thread)
			end

			if not queue then
				return
			end

			p567.text = "[STARTING] " .. t1._title(state.map) .. " | " .. state.players .. " / " .. state.max
			t1._wake("status")
			t1.Net.fire("StartTeleport", state.id)
			t1._alarm("queue", 10, "retry:queue")
		end)
	end

	t1.Rejoin = {
		owner = {
			text = "[IDLE]"
		},
		offer = nil,
		asked = false
	}

	do
		local owner4 = t1.Rejoin.owner

		t1._allWorkers[#t1._allWorkers + 1] = "rejoin"
		t1.Net.on("NewRejoinMatchData", function(p568)
			t1.Rejoin.offer = type(p568) == "table" and p568 or nil
			t1._wake("rejoin")
		end)
		t1.Need.def("Offer", "game", function()
			return t1.Rejoin.offer ~= nil
		end)
		t1._worker("rejoin", owner4, function(p569)
			if not t15.AutoRejoin then
				p569.text = "[IDLE]"

				return
			end

			if not t1._lobbyGate("rejoin", p569) then
				return
			end

			if not t1.Rejoin.asked then
				t1.Rejoin.asked = true

				local RequestRejoinMatchData, v2768 = t1.Net.invoke("RequestRejoinMatchData", 4)

				if RequestRejoinMatchData and type(v2768) == "table" then
					t1.Rejoin.offer = v2768
				end
			end

			if not t1._await("rejoin", p569, "Offer") then
				return
			end

			local v2769 = t15.RejoinAction == "Accept"

			p569.text = "[" .. (v2769 and "REJOINING" or "DECLINING") .. "] Match | Offer"
			t1._wake("status")
			t1.Net.fire(v2769 and "RejoinMatch" or "CancelRejoinMatch")
			t1.Rejoin.offer = nil
			p569.text = "[COMPLETED] Offer " .. (v2769 and "Accepted" or "Declined")
		end)
	end

	t1.Party = {
		owner = {
			text = "[IDLE]"
		},
		since = nil
	}

	do
		local owner4 = t1.Party.owner

		t1._allWorkers[#t1._allWorkers + 1] = "party"
		t31.party = function()
			return t15.PartyRole ~= "Off"
		end
		t1.Party.alts = function()
			local t186 = {}
			local PartyAltNames = t15.PartyAltNames or ""

			for match in tostring(PartyAltNames):gmatch("[^,%s]+") do
				local v2774 = Players:FindFirstChild(match)

				if v2774 and v2774 ~= LocalPlayer then
					t186[#t186 + 1] = v2774
				end
			end

			return t186
		end
		t1.Party.ready = function()
			local state = t1.Queue.state

			if not state then
				return true
			end

			local v2776 = t1.Party.alts()

			if #v2776 == 0 then
				return true
			end

			local now = os.clock()
			local joinedAt = t1.Queue.joinedAt or 0

			if math.max(5, t1._n(t15.AltWaitTime, 60)) < now - joinedAt then
				return true
			end

			return state.players >= #v2776 + 1
		end
		t1.Party.detail = function()
			local state = t1.Queue.state

			return (state and state.players or 1) .. " / " .. #t1.Party.alts() + 1 .. " In Lift"
		end
		t1.Party.altsText = function()
			local t187 = {}
			local PartyAltNames = t15.PartyAltNames or ""

			for match in tostring(PartyAltNames):gmatch("[^,%s]+") do
				local v2783 = Players:FindFirstChild(match)

				t187[#t187 + 1] = (v2783 and v2783 ~= LocalPlayer and "[HERE] " or "[AWAY] ") .. match
			end

			return #t187 > 0 and table.concat(t187, "\n") or "[NONE] Alts | No Alt Names Typed"
		end
		t1._worker("party", owner4, function(p570)
			if t15.PartyRole == "Off" then
				p570.text = "[IDLE]"

				return
			end

			if not t1._lobbyGate("party", p570) then
				return
			end

			if t15.PartyRole == "Host" then
				if not t15.AutoInvite then
					p570.text = "[READY] Host | Auto Invite Requirement"

					return
				end

				local n75 = 0

				for _, v in ipairs(t1.Party.alts()) do
					if not t1._backed("invite:" .. v.UserId) then
						p570.text = "[INVITING] " .. v.Name .. " | Party"
						t1.Net.fire("Parties_InvitePlayer", v)
						t1._backoff("invite:" .. v.UserId, 60)
						n75 += 1
					end
				end

				p570.text = "[READY] Host | " .. #t1.Party.alts() .. " Alts Here"

				if not t1.Party.hostBound then
					t1.Party.hostBound = true
					t1._conn(Players.PlayerAdded, function()
						if t15.PartyRole == "Host" then
							t1._wake("party")
						end
					end)
				end

				if n75 > 0 then
					t1._alarm("party", 61, "again:party")
				end

				return
			end

			if not t15.AutoAccept then
				p570.text = "[READY] Alt | Auto Accept Requirement"

				return
			end

			local Invites = ReplicatedStorage:FindFirstChild("Invites")
			local v2788 = Invites and Invites:FindFirstChild(tostring(LocalPlayer.UserId))
			local v2789 = tostring(t15.PartyHostName or "")
			local v2790 = v2789 ~= "" and Players:FindFirstChild(v2789) or nil

			if v2788 then
				for _, child in ipairs(v2788:GetChildren()) do
					if v2789 == "" or child.Name == v2789 or v2790 and (child.Name == v2790.DisplayName or child.Name == tostring(v2790.UserId)) then
						p570.text = "[JOINING] Party | " .. child.Name
						t1.Net.fire("Parties_AcceptInvite", child.Name)
						t1._alarm("party", 5, "again:party")

						return
					end
				end

				if t1.Party.bound ~= v2788 then
					t1.Party.bound = v2788
					t1._conn(v2788.ChildAdded, function()
						t1._wake("party")
					end)
				end
			end

			local v2793 = v2789 ~= "" and v2789

			p570.text = "[WAITING] Awaiting Invite | " .. (v2793 or "Any Host")

			if not t1.Party.bound or not t1.Party.bound.Parent then
				t1._alarm("party", 30, "again:party")
			end
		end)
	end

	t1.Claim = {
		owner = {
			text = "[IDLE]"
		},
		claimed = 0
	}

	do
		local owner4 = t1.Claim.owner

		t1._allWorkers[#t1._allWorkers + 1] = "claim"
		t1.Claim.ready = function(p571)
			local v2795 = t1.Data.get()

			if not v2795 then
				return {}
			end

			local t188 = {}

			local function v2797(p572)
				return t1._has(p571, p572)
			end
			local function v2798(p573, ...)
				if not t1._backed("claim:" .. p573) then
					t188[#t188 + 1] = {
						key = p573,
						args = table.pack(...)
					}
				end
			end

			local SharedSettings = t1.mod("SharedSettings")

			if v2797("Daily Login") then
				v2798("daily", "Daily_Rewards_Try_Claim")
			end

			if v2797("Playtime Rewards") and type(SharedSettings) == "table" and type(SharedSettings.PlaytimeRewards) == "table" then
				local v2800 = tonumber(LocalPlayer:GetAttribute("PLAYTIME_REWARDS_TIME_PLAYED")) or 0
				local ClaimedTimedRewards = type(v2795.ClaimedTimedRewards) == "table" and v2795.ClaimedTimedRewards or {}

				for k, playtimeReward in pairs(SharedSettings.PlaytimeRewards) do
					if type(playtimeReward) == "table" and tonumber(playtimeReward.timeNeeded) and playtimeReward.timeNeeded <= v2800 and not table.find(ClaimedTimedRewards, k) then
						v2798("play:" .. tostring(k), "PlayTimeRewards_Try_Claim", tonumber(k) or k)
					end
				end
			end

			local SharedData = t1.mod("SharedData")
			local Quests = type(SharedData) == "table" and type(SharedData.QuestsData) == "table" and SharedData.QuestsData.Quests
			local Quests2 = type(v2795.Quests) == "table" and v2795.Quests or nil

			for _, v in ipairs({
				"Daily",
				"Weekly"
			}) do
				local Quests3 = Quests2 and type(Quests2[v]) == "table" and Quests2[v].Quests

				if type(Quests3) == "table" and type(Quests) == "table" then
					local v2810 = true
					local v2811 = false

					for k, v2 in pairs(Quests3) do
						v2811 = true

						local v2814 = Quests[k]
						local huge = type(v2814) == "table" and type(v2814.Requirements) == "table" and tonumber(v2814.Requirements[2]) or math.huge
						local v2816 = type(v2) == "table" and tonumber(v2[1]) or 0
						local v2817 = type(v2) == "table" and v2[2] == true

						if not v2817 then
							v2810 = false
						end

						if v2797(v .. " Quests") and not v2817 and huge <= v2816 then
							v2798("q:" .. v .. ":" .. tostring(k), "ClaimQuestReward", v, k)
						end
					end

					if v2797("Quest Bonus") and v2811 and v2810 then
						v2798("bonus:" .. v, "ClaimQuestsAllCompletedReward", v == "Weekly")
					end
				end
			end

			if v2797("Level Rewards") and ReplicatedStorage:FindFirstChild("LevelRewards") then
				local v2818 = t1.MSpeed.levels()

				if v2818 and type(v2818.Rewards) == "table" then
					local ok, result = pcall(v2818.GetLevel, v2795[v2818.DATA_XP or "LevelXP"])
					local v2821 = tonumber(v2795[v2818.DATA_CLAIMED or "LevelRewardsClaimed"]) or 0
					local v2822 = v2818.Rewards[v2821 + 1]
					local levelTry = t1.Claim.levelTry
					local v2824 = not (levelTry and levelTry.got == v2821 and os.clock() - levelTry.at < 30)

					if ok and tonumber(result) and type(v2822) == "table" and tonumber(v2822.Level) and v2822.Level <= result and v2824 and not t1._backed("claim:level") then
						t188[#t188 + 1] = {
							key = "level",
							plain = "LevelRewards",
							got = v2821,
							args = table.pack("Claim")
						}
					end
				end
			end

			if v2797("VIP Chest") and LocalPlayer:GetAttribute("VIP_REWARD_READY") then
				v2798("vip", "ClaimRewardChest", "VIPReward")
			end

			local SeasonPass = t1.mod("SeasonPass")
			local v2826 = type(SeasonPass) == "table" and type(v2795.SeasonPassData) == "table" and v2795.SeasonPassData[SeasonPass.CurrentSeasonKey]

			if type(v2826) == "table" then
				if v2797("Season Pass Tiers") and type(SeasonPass.EventPassRewards) == "table" and type(SeasonPass.calculateLevel) == "function" then
					local ok, result = pcall(SeasonPass.calculateLevel, v2826.BattlePassXP or 0)
					local BattlePassClaimedRewards = type(v2826.BattlePassClaimedRewards) == "table" and v2826.BattlePassClaimedRewards or {}

					if ok and tonumber(result) then
						for k in pairs(SeasonPass.EventPassRewards) do
							if tonumber(k) and k <= result and BattlePassClaimedRewards["T" .. k] ~= true then
								v2798("tier:" .. k, "SeasonPass_ClaimPassReward", k)
							end
						end
					end
				end

				local SeasonPassQuests = type(SharedSettings) == "table" and SharedSettings.SeasonPassQuests

				if v2797("Season Pass Quests") and type(SeasonPassQuests) == "table" and type(v2826.BattlePassQuests) == "table" then
					for k, battlePassQuest in pairs(v2826.BattlePassQuests) do
						local v2834 = SeasonPassQuests[k]
						local v2835 = type(battlePassQuest) == "table" and type(v2834) == "table" and type(v2834.Steps) == "table" and v2834.Steps[battlePassQuest[1]]
						local v2836 = type(v2835) == "table" and type(v2835.Requirement) == "table" and tonumber(v2835.Requirement[2])

						if v2836 then
							if v2836 <= (tonumber(battlePassQuest[2]) or 0) and battlePassQuest[3] ~= true then
								v2798("spq:" .. tostring(k), "SeasonPass_ClainQuest", k)
							end
						end
					end
				end
			end

			if v2797("Index Mount") then
				v2798("mount", "ClaimUnitIndexMount")
			end

			if v2797("Index XP Boost") then
				v2798("xpboost", "ClaimUnitIndexXPBoost")
			end

			if v2797("Chest Spins") then
				local Currencies = type(v2795.Currencies) == "table" and v2795.Currencies or {}

				if (tonumber(Currencies.Keys) or 0) > 0 then
					v2798("spin:n", "ChestSpinRequest", "Normal")
				end

				if (tonumber(Currencies.LuckyKeys) or 0) > 0 then
					v2798("spin:l", "ChestSpinRequest", "Lucky")
				end
			end

			return t188
		end

		local t189 = {
			daily = 900,
			mount = 900,
			xpboost = 900,
			level = 2
		}

		t1.Claim.fire = function(p574)
			if not p574.plain then
				return t1.Net.fire(table.unpack(p574.args, 1, p574.args.n))
			end

			local v2839 = ReplicatedStorage:FindFirstChild(p574.plain)

			if not v2839 or not v2839:IsA("RemoteEvent") then
				return false
			end

			if not t1._gate(p574.plain) then
				return false
			end

			if p574.got then
				t1.Claim.levelTry = {
					got = p574.got,
					at = os.clock()
				}
			end

			return (pcall(v2839.FireServer, v2839, table.unpack(p574.args, 1, p574.args.n)))
		end
		t1.Claim.send = function(p575, p576, p577, p578, p579)
			for i, v in ipairs(p577) do
				if not t15[p578] or not t1.Running then
					return false
				end

				if i > 1 and not t1._pause(p575, p579, p576, "Next Claim") then
					return false
				end

				local _title = t1._title
				local v2843 = (v.plain or v.args[1]):gsub("_", " ")

				p576.text = "[CLAIMING] " .. _title(v2843) .. " | " .. i .. " / " .. #p577
				t1._wake("status")

				if t1.Claim.fire(v) then
					t1.Claim.claimed += 1
				end

				t1._backoff("claim:" .. v.key, t189[v.key] or v.key:find("^spin") and 4 or 30)
			end

			return true
		end
		t1._worker("claim", owner4, function(p580)
			if not t15.AutoClaim then
				p580.text = "[IDLE]"

				return
			end

			if not t1._lobbyGate("claim", p580) then
				return
			end

			if not t1.Data.get() then
				p580.text = "[UNAVAILABLE] Player Data"

				return
			end

			local v2844

			if not t1._has(t15.ClaimList, "Mail") or t1._backed("claim:mail") then
				v2844 = t1.Claim.ready(t15.ClaimList)

				if #v2844 == 0 then
					p580.text = "[COMPLETED] Nothing To Claim | " .. t1.Claim.claimed .. " Claimed"
					t1._alarm("claim", 60, "again:claim")

					return
				end

				if not t1.Claim.send("claim", p580, v2844, "AutoClaim", t15.ClaimDelay) then
					return
				end

				p580.text = "[COMPLETED] Claimed | " .. t1.Claim.claimed .. " This Session"
				t1._alarm("claim", 5, "again:claim")

				return
			end

			t1._backoff("claim:mail", 300)

			local PostOffice_GetInbox, v2846 = t1.Net.invoke("PostOffice_GetInbox", 5)
			local t190 = {}

			if PostOffice_GetInbox and type(v2846) == "table" then
				for _, v in pairs(v2846) do
					if type(v) == "table" and v._id ~= nil and not v.pinned then
						t190[#t190 + 1] = v._id
					end
				end
			end

			if not (#t190 > 0) then
				v2844 = t1.Claim.ready(t15.ClaimList)

				if #v2844 == 0 then
					p580.text = "[COMPLETED] Nothing To Claim | " .. t1.Claim.claimed .. " Claimed"
					t1._alarm("claim", 60, "again:claim")

					return
				end

				if not t1.Claim.send("claim", p580, v2844, "AutoClaim", t15.ClaimDelay) then
					return
				end

				p580.text = "[COMPLETED] Claimed | " .. t1.Claim.claimed .. " This Session"
				t1._alarm("claim", 5, "again:claim")

				return
			end

			p580.text = "[CLAIMING] Mail | " .. #t190 .. " Packages"
			t1._wake("status")

			local PostOffice_BulkClaimPackages, v2851 = t1.Net.invoke("PostOffice_BulkClaimPackages", 10, t190)

			if PostOffice_BulkClaimPackages and v2851 == true then
				t1.Claim.claimed += #t190
			end

			if t15.AutoClaim then
				if t1.Running then
					v2844 = t1.Claim.ready(t15.ClaimList)

					if #v2844 == 0 then
						p580.text = "[COMPLETED] Nothing To Claim | " .. t1.Claim.claimed .. " Claimed"
						t1._alarm("claim", 60, "again:claim")

						return
					end

					if not t1.Claim.send("claim", p580, v2844, "AutoClaim", t15.ClaimDelay) then
						return
					end

					p580.text = "[COMPLETED] Claimed | " .. t1.Claim.claimed .. " This Session"
					t1._alarm("claim", 5, "again:claim")

					return
				end
			end
		end)
		t1.Quests = {
			owner = {
				text = "[IDLE]"
			}
		}
		t1.Tier = {
			owner = {
				text = "[IDLE]"
			}
		}
		t1.PQ = {
			owner = {
				text = "[IDLE]"
			}
		}

		local function v2852(p581, p582, p583, p584, p585, p586)
			t1._allWorkers[#t1._allWorkers + 1] = p581
			t1._worker(p581, p582.owner, function(p587)
				if not t15[p583] then
					p587.text = "[IDLE]"

					return
				end

				if not t1._lobbyGate(p581, p587) then
					return
				end

				if not t1.Data.get() then
					p587.text = "[UNAVAILABLE] Player Data"

					return
				end

				local v2853 = t15[p584]

				if type(v2853) ~= "table" or #v2853 == 0 then
					p587.text = "[WAITING] Awaiting Selection | " .. p586

					return
				end

				local v2854 = t1.Claim.ready(v2853)

				if #v2854 == 0 then
					p587.text = "[COMPLETED] Nothing To Claim | " .. p586
					t1._alarm(p581, 60, "again:" .. p581)

					return
				end

				if not t1.Claim.send(p581, p587, v2854, p583, t15[p585]) then
					return
				end

				p587.text = "[COMPLETED] Claimed | " .. #v2854 .. " " .. p586
				t1._alarm(p581, 5, "again:" .. p581)
			end)
		end

		v2852("dquests", t1.Quests, "AutoDailyQuests", "QuestSelection", "QuestDelay", "Quests")
		v2852("passtiers", t1.Tier, "AutoPassTiers", "PassTracks", "PassTierDelay", "Tiers")
		v2852("passquests", t1.PQ, "AutoPassQuests", "PassChains", "PassQuestDelay", "Pass Quests")
		t1.Claim.all = function()
			if t1.Claim.allBusy or t1.Ctx.place() == "MATCH" then
				return
			end

			t1.Claim.allBusy = true
			task.spawn(function()
				local v2855 = table.clone(t9)

				for _, v in ipairs({
					t12,
					t13,
					t14
				}) do
					for _, v2 in ipairs(v) do
						v2855[#v2855 + 1] = v2
					end
				end

				local n76 = 0

				for _, v in ipairs(t1.Claim.ready(v2855)) do
					if not t1.Running then
						break
					end

					if t1.Claim.fire(v) then
						n76 += 1
					end

					t1._backoff("claim:" .. v.key, t189[v.key] or 30)
					task.wait(0.4)
				end

				t1.Claim.claimed += n76
				owner4.text = "[COMPLETED] Claim All | " .. n76 .. " Claimed"
				t1.Claim.allBusy = false
				t1._wake("status")
			end)
		end
	end

	t1.Codes = {
		owner = {
			text = "[IDLE]"
		},
		ok = 0
	}

	do
		local owner4 = t1.Codes.owner

		t1._allWorkers[#t1._allWorkers + 1] = "codes"
		t1.Codes.list = function()
			local t191 = {}

			for _, v in ipairs(t15.CodeList) do
				t191[#t191 + 1] = v
			end

			local CodeExtra = t15.CodeExtra or ""

			for match in tostring(CodeExtra):gmatch("[^,%s]+") do
				if not table.find(t191, match) then
					t191[#t191 + 1] = match
				end
			end

			return t191
		end
		t1._worker("codes", owner4, function(p588)
			if not t15.AutoCodes then
				p588.text = "[IDLE]"

				return
			end

			if not t1._lobbyGate("codes", p588) then
				return
			end

			local v2869 = t1._set(t15.CodesTried)
			local t192 = {}

			for _, v in ipairs(t1.Codes.list()) do
				if not v2869[v] then
					t192[#t192 + 1] = v
				end
			end

			if #t192 == 0 then
				p588.text = "[COMPLETED] All Codes Tried | " .. #t15.CodesTried .. " Codes"

				return
			end

			for i, v in ipairs(t192) do
				if not t15.AutoCodes or not t1.Running then
					return
				end

				if i > 1 and not t1._pause("codes", t15.CodeDelay, p588, "Next Code") then
					return
				end

				p588.text = "[REDEEMING] " .. v .. " | " .. i .. " / " .. #t192
				t1._wake("status")

				local Codes_Redeem, v2876, v2877 = t1.Net.invoke("Codes_Redeem", 6, v)

				if Codes_Redeem or v2876 ~= "Timeout" and v2876 ~= "Stopped" then
					t15.CodesTried[#t15.CodesTried + 1] = v
					t1._saveSoon()

					if Codes_Redeem and v2876 then
						t1.Codes.ok += 1
					end
				end

				if v2877 ~= nil then
					p588.text = "[REDEEMED] " .. v .. " | " .. tostring(v2877):sub(1, 40)
				end
			end

			p588.text = "[COMPLETED] All Codes Tried | " .. t1.Codes.ok .. " Accepted"
		end)
	end

	t1.Summon = {
		owner = {
			text = "[IDLE]"
		},
		crates = nil,
		pulls = 0
	}

	do
		local owner4 = t1.Summon.owner

		t1._allWorkers[#t1._allWorkers + 1] = "summon"
		t1.Summon.load = function()
			if t1.Summon.crates then
				return t1.Summon.crates
			end

			if t1._backed("summon:load") then
				return nil
			end

			local Summon_GetCrateDatas, v2880 = t1.Net.invoke("Summon_GetCrateDatas", 5)

			if not Summon_GetCrateDatas or type(v2880) ~= "table" then
				t1._backoff("summon:load", 10)

				return nil
			end

			t1.Summon.crates = v2880
			t1._wake("hydrateSoon")

			return v2880
		end
		t1.Summon.names = function()
			local t193 = {}
			local crates = t1.Summon.crates or {}

			for k, crate in pairs(crates) do
				t193[#t193 + 1] = type(crate) == "table" and type(crate.Display) == "string" and crate.Display or t1._title(k)
			end

			table.sort(t193)

			return t193
		end
		t1.Summon.idOf = function(p589)
			local crates = t1.Summon.crates or {}

			for k, crate in pairs(crates) do
				if type(crate) == "table" and crate.Display == p589 or t1._title(k) == p589 or k == p589 then
					return k
				end
			end

			return nil
		end
		t1._worker("summon", owner4, function(p590)
			if not t15.AutoSummon then
				p590.text = "[IDLE]"

				return
			end

			if not t1._lobbyGate("summon", p590) then
				return
			end

			local v2888 = t1.Summon.load()

			if not v2888 then
				p590.text = "[RETRY] Crate List | Crate Data"

				return
			end

			local v2889 = t15.SummonAmount == "Ten"
			local Coins = t1.Data.currency("Coins")
			local summon
			local v2892

			for _, v in ipairs(t15.SummonList) do
				local summon2 = t1.Summon.idOf(v)
				local v2896 = summon2 and v2888[summon2]
				local v2897 = type(v2896) == "table"

				if v2897 then
					v2897 = tonumber(v2889 and v2896.Price10 or v2896.Price1)
				end

				if v2897 and not t1._backed("summon:" .. summon2) and (not v2892 or v2897 < v2892) then
					summon = summon2
					v2892 = v2897
				end
			end

			if not summon then
				p590.text = "[WAITING] Awaiting Crate | Pick One"

				return
			end

			local v2898 = math.max(0, t1._n(t15.CoinReserve))

			if Coins - v2898 < v2892 then
				p590.text = "[SAVING] " .. t1._title(summon) .. " | " .. t1._fmt(Coins) .. " / " .. t1._fmt(v2892 + v2898) .. " Coins"

				return
			end

			local v2899 = t1.fw()

			if v2899 and rawget(v2899, "SummoningTroop") then
				p590.text = "[WAITING] Awaiting Summon | Animation"
				t1._alarm("summon", 2, "anim:summon")

				return
			end

			if t1.Summon.pulls > 0 and not t1._pause("summon", t15.SummonDelay, p590, "Next Summon") then
				return
			end

			local t194 = {}

			for _, v in ipairs(t1.Summon.autosellRarities()) do
				t194[v] = t15.AutoAutosell == true and t1._has(t15.AutoSellRarities, v)
			end

			p590.text = "[SUMMONING] " .. t1._title(summon) .. " | x" .. (v2889 and 10 or 1)
			t1._wake("status")
			t1.Net.fire(v2889 and "Summon10" or "Summon1", summon, t194)

			if t1._confirm(function()
				return t1.Data.currency("Coins") < Coins
			end, 3) then
				t1.Summon.pulls += v2889 and 10 or 1
				p590.text = "[SUMMONED] " .. t1._title(summon) .. " | " .. t1.Summon.pulls .. " Pulls"
				t1._alarm("summon", 1, "next:summon")
			else
				t1._backoff("summon:" .. summon, 15)
				p590.text = "[REFUSED] " .. t1._title(summon) .. " | Not Charged"
			end
		end)
		t1.Summon.found = nil
		t1.Net.on("SummonedTroops", function(p591)
			if type(p591) ~= "table" or type(t15.SummonWanted) ~= "table" or #t15.SummonWanted == 0 then
				return
			end

			for _, v in pairs(p591) do
				local v2905 = type(v) == "table" and v[1]
				local v2906 = v2905 and t1.Data.display(v2905)

				if not v2906 or not table.find(t15.SummonWanted, v2906) then
					continue
				end

				t1.Summon.found = v2906

				if t15.SummonStopWanted and t15.AutoSummon then
					t15.AutoSummon = false
					t1._setControl("AutoSummon", false)
					t1._saveSoon()
					owner4.text = "[COMPLETED] Wanted Unit | " .. v2906
				end

				t1._wake("summon")
				t1._wake("status")

				return
			end
		end)
	end

	t1.Summon.unitNames = function()
		local t195 = {}
		local t196 = {}
		local v2909 = t1._set(t7)
		local v2910 = t1.Data.troops() or {}

		for k in pairs(v2910) do
			local v2912 = t1.Data.display(k)

			if v2909[t1.Data.rarity(k)] and not t195[v2912] and t1.Data.baseUnit(k) == k then
				t195[v2912] = true
				t196[#t196 + 1] = v2912
			end
		end

		table.sort(t196)

		return t196
	end
	t1.Summon.autosellRarities = function()
		local v2913 = t1._set(t7)
		local t197 = {}

		for _, v in ipairs(t1.Data.rarities()) do
			if v2913[v] then
				t197[#t197 + 1] = v
			end
		end

		return #t197 > 0 and t197 or table.clone(t7)
	end
	t1.Summon.autosellText = function()
		if not t15.AutoAutosell then
			return "[IDLE]"
		end

		if #t15.AutoSellRarities == 0 then
			return "[WAITING] Awaiting Selection | Rarities"
		end

		return "[ACTIVE] Summon Autosell | " .. table.concat(t15.AutoSellRarities, ", ")
	end
	t1.Speed = {
		owner = {
			text = "[IDLE]"
		},
		sent = nil
	}

	local owner4 = t1.Speed.owner

	t1._allWorkers[#t1._allWorkers + 1] = "speed"
	t1._worker("speed", owner4, function(p592)
		if not t15.AutoSpeed then
			p592.text = "[IDLE]"

			return
		end

		local MatchSpeed = t15.MatchSpeed

		if not t1._has(t6, MatchSpeed) then
			p592.text = "[WAITING] Awaiting Selection | Speed"

			return
		end

		if t1.Speed.sent == MatchSpeed then
			p592.text = "[ACTIVE] Speed " .. MatchSpeed .. " | Preference Sent"

			return
		end

		if t1._backed("speed") then
			return
		end

		p592.text = "[SETTING] Speed | " .. MatchSpeed
		t1._wake("status")

		if t1.Net.fire("SetMatchSpeedPreference", MatchSpeed) then
			t1.Speed.sent = MatchSpeed
			p592.text = "[ACTIVE] Speed " .. MatchSpeed .. " | Preference Sent"
		else
			t1._backoff("speed", 10)
			p592.text = "[RETRY] Speed | Not Sent"
			t1._alarm("speed", 10.5, "retry:speed")
		end
	end)
	t1.MSpeed = {
		owner = {
			text = "[IDLE]"
		},
		refused = {},
		reply = nil,
		round = nil,
		LS = nil,
		bound = nil
	}

	do
		local owner5 = t1.MSpeed.owner

		t1._allWorkers[#t1._allWorkers + 1] = "mspeed"

		local t198 = {
			Normal = {
				1.5,
				2
			},
			Endless = {
				2,
				3
			}
		}

		t19 = {
			"Fastest Unlocked",
			"1.5x",
			"2x",
			"3x"
		}

		local function v2921(p593)
			return (p593 == math.floor(p593) and string.format("%d", p593) or tostring(p593)) .. "x"
		end

		t1.MSpeed.remote = function()
			local MatchSpeedControl = ReplicatedStorage:FindFirstChild("MatchSpeedControl")

			return MatchSpeedControl and MatchSpeedControl:IsA("RemoteEvent") and MatchSpeedControl or nil
		end
		t1.MSpeed.current = function()
			local SpeedMultiplier = ReplicatedStorage:FindFirstChild("SpeedMultiplier")

			return SpeedMultiplier and SpeedMultiplier:IsA("NumberValue") and tonumber(SpeedMultiplier.Value) or 1
		end
		t1.MSpeed.offered = function()
			local attribute = workspace:GetAttribute("SpeedControlMode")
			local t199 = {}
			local PlayerGui = LocalPlayer:FindFirstChildOfClass("PlayerGui")
			local MainFrames = PlayerGui and PlayerGui:FindFirstChild("MainFrames")
			local SpeedButtons = MainFrames and MainFrames:FindFirstChild("SpeedButtons")

			if SpeedButtons and SpeedButtons:IsA("GuiObject") and SpeedButtons.Visible then
				for _, v in ipairs({
					"Speed1",
					"Speed2"
				}) do
					local v2931 = SpeedButtons:FindFirstChild(v)
					local v2932 = v2931 and tonumber(v2931:GetAttribute("Speed"))

					if v2932 and v2932 > 1 then
						t199[#t199 + 1] = v2932
					end
				end
			end

			if #t199 == 0 and type(attribute) == "string" and t198[attribute] then
				t199 = table.clone(t198[attribute])
			end

			if #t199 == 0 then
				return nil, attribute
			end

			table.sort(t199)

			return t199, attribute
		end
		t1.MSpeed.levels = function()
			if t1.MSpeed.LS then
				return t1.MSpeed.LS
			end

			if os.clock() < (t1.MSpeed.LSRetry or 0) then
				return nil
			end

			t1.MSpeed.LSRetry = os.clock() + 30

			local LevelSettings = ReplicatedStorage:FindFirstChild("LevelSettings")

			if LevelSettings and LevelSettings:IsA("ModuleScript") then
				local v2934, v2935 = t1._require(LevelSettings)

				if v2934 and type(v2935) == "table" and type(v2935.GetLevel) == "function" then
					t1.MSpeed.LS = v2935
				end
			end

			if not t1.MSpeed.LS then
				t1._alarm("mspeed", 30.5, "levels:mspeed")
			end

			return t1.MSpeed.LS
		end
		t1.MSpeed.rewardIndex = function(p594, p595)
			local Rewards = type(p594.Rewards) == "table" and p594.Rewards or {}

			for i, Reward in ipairs(Rewards) do
				if type(Reward) == "table" and Reward.Unlock == p595 then
					return i
				end
			end

			return nil
		end
		t1.MSpeed.saveLock = function(p596)
			local v2939 = t1.MSpeed.levels()
			local v2940 = t1.Data.get()

			if not v2939 or not v2940 then
				local v2941 = p596 >= 2 and "Level Data" or nil

				return v2941
			end

			local ok, result = pcall(v2939.GetLevel, v2940[v2939.DATA_XP or "LevelXP"])
			local v2944 = ok and tonumber(result) or 0
			local v2945 = tonumber(v2940[v2939.DATA_CLAIMED or "LevelRewardsClaimed"]) or 0

			local function v2946(p597, p598)
				if v2944 < p597 then
					return "Level " .. p597
				end

				local v2947 = t1.MSpeed.rewardIndex(v2939, p598)

				if v2947 and v2945 < v2947 then
					return "Level Reward"
				end

				return nil
			end

			if p596 < 2 then
				if v2940[v2939.DATA_SPEED_15 or "Speed15Unlocked"] ~= true then
					return v2946(t1._n(v2939.SPEED_15_LEVEL, 10), "Speed15")
				end

				return nil
			end

			if (type(v2940.Gamepasses) == "table" and v2940.Gamepasses or {})[v2939.SPEED_GAMEPASS or "2xSpeed"] ~= true then
				return v2946(t1._n(v2939.SPEED_2_LEVEL, 25), "Speed2")
			end

			return nil
		end
		t1.MSpeed.lockLabel = function(p599)
			local v2948 = tostring(p599 or "")
			local v2949 = t1.MSpeed.levels()

			if v2948 == "Speed15" then
				return "Level " .. t1._n(v2949 and v2949.SPEED_15_LEVEL, 10)
			end

			if v2948 == "Speed2" then
				return "Level " .. t1._n(v2949 and v2949.SPEED_2_LEVEL, 25)
			end

			if v2948:sub(1, 11) == "EndlessRank" then
				return "Endless Rank " .. v2948:sub(12)
			end

			return "Server Lock"
		end
		t1.MSpeed.bind = function()
			local v2950 = t1.MSpeed.remote()

			if v2950 and t1.MSpeed.bound ~= v2950 then
				t1.MSpeed.bound = v2950
				t1._conn(v2950.OnClientEvent, function(p600, p601, p602)
					if p600 ~= "Locked" and p600 ~= "NotLeader" then
						return
					end

					if t1.MSpeed.reply then
						return
					end

					t1.MSpeed.reply = {
						kind = p600,
						speed = tonumber(p601),
						reason = p602,
						at = os.clock()
					}
					t1._wake("mspeed")
				end)
			end

			local SpeedMultiplier = ReplicatedStorage:FindFirstChild("SpeedMultiplier")

			if SpeedMultiplier and t1.MSpeed.boundValue ~= SpeedMultiplier then
				t1.MSpeed.boundValue = SpeedMultiplier
				t1._conn(SpeedMultiplier.Changed, function()
					t1._wakeThrottled("mspeed", 0.3)
					t1._wakeThrottled("status", 0.3)
				end)
			end
		end
		t1._conn(workspace:GetAttributeChangedSignal("SpeedControlMode"), function()
			t1._wakeThrottled("mspeed", 0.3)
		end)
		t1._conn(ReplicatedStorage.ChildAdded, function(p603)
			if p603.Name == "SpeedMultiplier" or p603.Name == "MatchSpeedControl" then
				t1._wakeThrottled("mspeed", 0.3)
			end
		end)
		t1.MSpeed.closePopup = function()
			local PlayerGui = LocalPlayer:FindFirstChildOfClass("PlayerGui")
			local MainFrames = PlayerGui and PlayerGui:FindFirstChild("MainFrames")
			local SpeedUnlockFrame = MainFrames and MainFrames:FindFirstChild("SpeedUnlockFrame")

			if SpeedUnlockFrame and SpeedUnlockFrame:IsA("GuiObject") and SpeedUnlockFrame.Visible then
				pcall(function()
					SpeedUnlockFrame.Visible = false
				end)
			end
		end
		t1._worker("mspeed", owner5, function(p604)
			if not t15.AutoGameSpeed then
				p604.text = "[IDLE]"

				return
			end

			if t1.Match.state() ~= "MATCH" and t1.Match.state() ~= "PREGAME" then
				p604.text = t1.Match.idle()

				return
			end

			t1.MSpeed.bind()

			local v2955 = t1.MSpeed.remote()

			if not v2955 then
				p604.text = "[NO SEAM] MatchSpeedControl"
				t1._alarm("mspeed", 10, "seam:mspeed")

				return
			end

			local v2956 = t1.MSpeed.offered()

			if not v2956 then
				p604.text = "[WAITING] Awaiting Mode | Speed Control"

				return
			end

			if t1.MSpeed.round ~= t1.Match.roundId then
				t1.MSpeed.round = t1.Match.roundId
				table.clear(t1.MSpeed.refused)
			end

			if t1._backed("mspeed:leader") then
				p604.text = "[BLOCKED] Speed | Party Leader Requirement"

				return
			end

			local huge = t15.GameSpeedPick == "Fastest Unlocked" and math.huge

			if not huge then
				local tonumber_ = tonumber
				local v2959 = tostring(t15.GameSpeedPick):gsub("x", "")

				huge = tonumber_(v2959)
			end

			huge = huge or math.huge

			local mspeed
			local v2961

			for i = #v2956, 1, -1 do
				local v2963 = v2956[i]

				if v2963 <= huge or i == 1 and not mspeed then
					local v2964 = t1.MSpeed.refused[v2963] or t1.MSpeed.saveLock(v2963)

					if v2964 then
						v2961 = v2961 or {
							v2963,
							v2964
						}
					else
						mspeed = v2963

						break
					end
				end
			end

			local v2965 = t1.MSpeed.current()
			local v2966 = v2961 and " | " .. v2921(v2961[1]) .. " " .. v2961[2] .. " Requirement" or ""

			if not mspeed then
				p604.text = "[LOCKED] " .. v2921(v2961[1]) .. " | " .. v2961[2] .. " Requirement"

				return
			end

			if math.abs(v2965 - mspeed) < 0.01 then
				p604.text = "[SET] Speed " .. v2921(mspeed) .. v2966

				return
			end

			if t1._backed("mspeed:" .. mspeed) then
				return
			end

			if not t1._pause("mspeed", t15.GameSpeedDelay, p604, "Speed " .. v2921(mspeed)) then
				return
			end

			p604.text = "[SETTING] Speed | " .. v2921(v2965) .. " To " .. v2921(mspeed)
			t1._wake("status")
			t1.MSpeed.reply = nil

			if not t1._gate("MatchSpeedControl") then
				return
			end

			if not pcall(v2955.FireServer, v2955, "SetSpeed", mspeed) then
				p604.text = "[RETRY] Speed " .. v2921(mspeed) .. " | Not Sent"
				t1._backoff("mspeed:" .. mspeed, 5)

				return
			end

			t1._confirm(function()
				return math.abs(t1.MSpeed.current() - mspeed) < 0.01 or t1.MSpeed.reply ~= nil
			end, 3)

			local reply = t1.MSpeed.reply

			if math.abs(t1.MSpeed.current() - mspeed) < 0.01 then
				p604.text = "[SET] Speed " .. v2921(mspeed) .. v2966

				return
			end

			if reply and reply.kind == "Locked" then
				t1.MSpeed.refused[mspeed] = t1.MSpeed.lockLabel(reply.reason)
				t1.MSpeed.closePopup()
				t1._wake("mspeed")

				return
			end

			if not reply or reply.kind ~= "NotLeader" then
				t1._backoff("mspeed:" .. mspeed, 10)
				p604.text = "[RETRY] Speed " .. v2921(mspeed) .. " | No Change"

				return
			end

			t1._backoff("mspeed:leader", 30)
			p604.text = "[BLOCKED] Speed | Party Leader Requirement"
		end)
	end

	v35 = function(p605)
		local copy = p605.copy

		return copy.Locked == true or copy.DevLocked == true or copy.SignedBy ~= nil
	end

	do
		v36 = function(p606)
			local v2969 = t1.Data.rarity(p606)

			return v2969 ~= "" and v2969 or "Unknown"
		end
	end
end

t1.Crates = {
	owner = {
		text = "[IDLE]"
	},
	opened = 0
}

local owner = t1.Crates.owner

t1._allWorkers[#t1._allWorkers + 1] = "crates"
t1.Crates.owned = function()
	local t200 = {}

	for _, v in ipairs(t1.Data.copies({ "Crates" })) do
		if v.kind == "Crates" then
			t200[#t200 + 1] = v
		end
	end

	return t200
end

do
	t1.Crates.names = function()
		local t201 = {}
		local t202 = {}

		for _, v in ipairs(t1.Crates.owned()) do
			local v2978 = t1._title(v.id)

			if not t201[v2978] then
				t201[v2978] = true
				t202[#t202 + 1] = v2978
			end
		end

		table.sort(t202)

		return t202
	end

	local function count(p607)
		return math.max(1, math.floor(t1._n(p607.copy.Amount or p607.copy.Count, 1)))
	end

	t1.Crates.count = count
	t1.Crates.held = function()
		local t203 = {}
		local t204 = {}

		for _, v in ipairs(t1.Crates.owned()) do
			local v2984 = t1._title(v.id)
			local v2985 = t203[v2984]

			if not v2985 then
				v2985 = {
					name = v2984,
					total = 0,
					entries = {}
				}
				t203[v2984] = v2985
				t204[#t204 + 1] = v2985
			end

			v2985.total += t1.Crates.count(v)
			v2985.entries[#v2985.entries + 1] = v
		end

		table.sort(t204, function(p608, p609)
			if t15.CrateOrder == "Name" or p608.total == p609.total then
				return p608.name < p609.name
			end

			if t15.CrateOrder == "Least" then
				return p608.total < p609.total
			end

			return p608.total > p609.total
		end)

		return t204
	end
	t1.Crates.heldText = function()
		local t205 = {}

		for _, v in ipairs(t1.Crates.held()) do
			t205[#t205 + 1] = v.name .. " x" .. v.total
		end

		return #t205 > 0 and table.concat(t205, ", ") or "No Crates"
	end
	t1._worker("crates", owner, function(p610)
		if not (t15.AutoCrates or t1.Crates.manual) then
			p610.text = "[IDLE]"

			return
		end

		if not t1._lobbyGate("crates", p610) then
			return
		end

		local v2989 = math.max(0, math.floor(t1._n(t15.CrateKeep)))
		local t206

		for _, v in ipairs(t1.Crates.held()) do
			if not t1._has(t15.CrateList, v.name) or not (v2989 < v.total) then
				continue
			end

			for _, entry in ipairs(v.entries) do
				if not t1._backed("crate:" .. tostring(entry.uid)) then
					t206 = {
						g = v,
						e = entry
					}

					break
				end
			end

			if t206 then
				break
			end
		end

		if not t206 then
			t1.Crates.manual = nil
			p610.text = "[COMPLETED] No Crates | " .. t1.Crates.opened .. " Opened"

			return
		end

		if t1.Crates.opened > 0 and not t1._pause("crates", t15.CrateDelay, p610, "Next Crate") then
			return
		end

		local v2995 = t206.g.total - v2989
		local v2996 = t15.CrateMode == "One" and 1 or math.clamp(math.min(t1.Crates.count(t206.e), v2995), 1, 8)

		p610.text = "[OPENING] " .. t206.g.name .. " | x" .. v2996 .. " of " .. t206.g.total
		t1._wake("status")
		t1.Net.fire("OpenCrates", t206.e.uid, v2996)
		t1.Crates.opened += v2996
		t1._backoff("crate:" .. tostring(t206.e.uid), 5)
		t1._alarm("crates", 1.5, "next:crates")
	end)
	t1.InvSell = {
		owner = {
			text = "[IDLE]"
		},
		sold = 0
	}

	do
		local owner2 = t1.InvSell.owner

		t1._allWorkers[#t1._allWorkers + 1] = "invsell"
		t1.InvSell.pick = function()
			local v2998 = t1.Data.equippedUids()
			local v2999 = t1._set(t15.InvSellKeep)
			local t207 = {}

			for _, v in ipairs(t1.Data.copies({ "Troops" })) do
				local copy = v.copy
				local v3004 = type(copy.Traits) == "table" and next(copy.Traits) ~= nil or copy.Traits ~= nil and type(copy.Traits) ~= "table"

				if v.kind == "Troops" and not v2998[v.uid] and not v35(v) and t1._has(t15.InvSellRarities, v36(v.id)) and (not v2999.Shiny or not copy.Shiney) and (not v2999.Traited or not v3004) then
					if v2999.Evolved then
						if (tonumber(copy.EVO) or 0) > 0 then
							continue
						end
					end

					t207[#t207 + 1] = v
				end
			end

			return t207
		end
		t1._worker("invsell", owner2, function(p611)
			if not t15.AutoInvSell then
				p611.text = "[IDLE]"

				return
			end

			if not t1._lobbyGate("invsell", p611) then
				return
			end

			if t1._backed("invsell") then
				return
			end

			local v3005 = t1.InvSell.pick()

			if #v3005 == 0 then
				p611.text = "[COMPLETED] Nothing To Sell | " .. t1.InvSell.sold .. " Sold"

				return
			end

			if not t1._pause("invsell", t15.InvSellDelay, p611, "Sell Units") then
				return
			end

			local t208 = {}

			for i = 1, math.min(#v3005, 50) do
				t208[i] = v3005[i].uid
			end

			if t15.TradeDupes then
				p611.text = "[TRADING] Dupes | " .. #t208 .. " Units"
				t1._wake("status")

				if t1.Net.invoke("TradeInDupes", 5, t208) then
					t1.InvSell.sold += #t208
				end
			else
				p611.text = "[SELLING] Units | " .. #t208 .. " Copies"
				t1._wake("status")

				if t1.Net.fire("SellTroops", t208) then
					t1.InvSell.sold += #t208
				end
			end

			t1._backoff("invsell", 4)
		end)
	end

	t1.Evolve = {
		owner = {
			text = "[IDLE]"
		},
		done = 0
	}

	local owner2 = t1.Evolve.owner

	t1._allWorkers[#t1._allWorkers + 1] = "evolve"
	t1.Evolve.ready = function()
		local SharedSettings = t1.mod("SharedSettings")
		local EvolvableUnits = type(SharedSettings) == "table" and SharedSettings.EvolvableUnits
		local v3011 = t1.Data.get()

		if type(EvolvableUnits) ~= "table" or not v3011 or type(v3011.Currencies) ~= "table" then
			return nil
		end

		local v3012

		for _, v in ipairs(t1.Data.copies({ "Troops" })) do
			local v3015 = EvolvableUnits[v.id]

			if v.kind ~= "Troops" or type(v3015) ~= "table" or type(v3015.Requirements) ~= "table" or not t1._has(t15.EvolveUnits, t1.Data.display(v.id)) then
				continue
			end

			local v3016 = v3015.Requirements[(tonumber(v.copy.EVO) or 0) + 1]

			if type(v3016) ~= "table" then
				continue
			end

			if t1._backed("evolve:" .. tostring(v.uid)) then
				continue
			end

			local v3017 = true

			for k, v2 in pairs(v3016) do
				if (tonumber(v3011.Currencies[k]) or 0) < (tonumber(v2) or math.huge) then
					v3017 = false

					local v3020 = v3012

					if not v3020 then
						v3020 = t1._title(k) .. " " .. t1._fmt(v3011.Currencies[k] or 0) .. " / " .. t1._fmt(v2)
					end

					v3012 = v3020
				end
			end

			if v3017 then
				return v
			end
		end

		return nil, v3012
	end
	t1.Evolve.names = function()
		local SharedSettings = t1.mod("SharedSettings")
		local EvolvableUnits = type(SharedSettings) == "table" and SharedSettings.EvolvableUnits
		local t209 = {}

		if type(EvolvableUnits) == "table" then
			for k, EvolvableUnit in pairs(EvolvableUnits) do
				if type(EvolvableUnit) == "table" and type(EvolvableUnit.Requirements) == "table" then
					t209[#t209 + 1] = t1.Data.display(k)
				end
			end
		end

		table.sort(t209)

		return t209
	end
	t1._worker("evolve", owner2, function(p612)
		if not t15.AutoEvolve then
			p612.text = "[IDLE]"

			return
		end

		if not t1._lobbyGate("evolve", p612) then
			return
		end

		local v3026, v3027 = t1.Evolve.ready()

		if not v3026 then
			if v3027 then
				p612.text = "[SAVING] Evolve | " .. v3027
			else
				p612.text = "[COMPLETED] Nothing To Evolve | " .. t1.Evolve.done .. " Evolved"
			end

			return
		end

		if not t1._pause("evolve", t15.EvolveDelay, p612, "Evolve") then
			return
		end

		local v3028 = tonumber(v3026.copy.EVO) or 0

		p612.text = "[EVOLVING] " .. t1.Data.display(v3026.id) .. " | Stage " .. v3028 + 1
		t1._wake("status")
		t1.Net.fire("EvolveSelectedUnit", v3026.entry)

		if t1._confirm(function()
			for _, v in ipairs(t1.Data.copies({ "Troops" })) do
				if v.uid == v3026.uid then
					return (tonumber(v.copy.EVO) or 0) > v3028
				end
			end

			return false
		end, 3) then
			t1.Evolve.done += 1
		else
			t1._backoff("evolve:" .. tostring(v3026.uid), 60)
		end

		t1._alarm("evolve", 1, "next:evolve")
	end)
	t1.Lock = {
		owner = {
			text = "[IDLE]"
		},
		locked = 0
	}

	local owner3 = t1.Lock.owner

	t1._allWorkers[#t1._allWorkers + 1] = "lock"
	t1._worker("lock", owner3, function(p613)
		if not t15.AutoLock then
			p613.text = "[IDLE]"

			return
		end

		if not t1._lobbyGate("lock", p613) then
			return
		end

		if t1._backed("lock") then
			return
		end

		local t210 = {}
		local n77 = 0

		for _, v in ipairs(t1.Data.copies({ "Troops" })) do
			local copy = v.copy

			if v.kind ~= "Troops" or copy.Locked == true then
				continue
			end

			if t1._has(t15.LockRarities, v36(v.id)) or t1._has(t15.LockAlso, "Shiny") and copy.Shiney or t1._has(t15.LockAlso, "Traited") and copy.Traits ~= nil then
				t210[v.uid] = true
				n77 += 1

				if not (n77 >= 50) then
					continue
				end
			else
				if not t1._has(t15.LockAlso, "Evolved") then
					continue
				end

				if (tonumber(copy.EVO) or 0) > 0 then
					t210[v.uid] = true
					n77 += 1

					if n77 >= 50 then
						break
					end
				else
					continue
				end
			end

			break
		end

		if n77 == 0 then
			p613.text = "[COMPLETED] All Locked | " .. t1.Lock.locked .. " This Session"

			return
		end

		p613.text = "[LOCKING] Units | " .. n77 .. " Copies"
		t1._wake("status")

		if t1.Net.fire("SetItemsLocked", t210) then
			t1.Lock.locked += n77
		end

		t1._backoff("lock", 3)
		t1._alarm("lock", 3.2, "next:lock")
	end)
	t1.Loadout = {
		owner = {
			text = "[IDLE]"
		}
	}

	do
		local owner4 = t1.Loadout.owner

		t1._allWorkers[#t1._allWorkers + 1] = "loadout"
		t1.Loadout.names = function()
			local t211 = {}
			local t212 = {}

			for _, v in ipairs(t1.Data.copies({ "Troops" })) do
				local v3042 = t1.Data.display(v.id)

				if not (v.kind ~= "Troops" or t211[v3042]) then
					t211[v3042] = true
					t212[#t212 + 1] = v3042
				end
			end

			table.sort(t212)

			return t212
		end
		t1._worker("loadout", owner4, function(p614)
			if not t15.AutoLoadout then
				p614.text = "[IDLE]"

				return
			end

			if not t1._lobbyGate("loadout", p614) then
				return
			end

			local v3043 = t1._set(t15.LoadoutTeams)

			if next(v3043) == nil then
				p614.text = "[WAITING] Awaiting Team | Pick Units"

				return
			end

			local v3044 = t1.Data.equippedUids()
			local v3045 = t1.Data.get()
			local v3046 = math.min(6, v3045 and tonumber(v3045.HotbarSlots) or 5)
			local t213 = {}
			local t214 = {}

			for _, v in ipairs(t1.Data.copies({ "Troops" })) do
				local v3051 = t1.Data.display(v.id)

				if v.kind == "Troops" and v3043[v3051] then
					if v3044[v.uid] then
						t213[v3051] = true
					end

					local v3052 = t214[v3051]
					local v3053 = (tonumber(v.copy.EVO) or 0) * 10 + (v.copy.Shiney and 1 or 0)

					if not v3052 or v3052.score < v3053 then
						t214[v3051] = {
							e = v,
							score = v3053
						}
					end
				end
			end

			local n78 = 0

			for _ in pairs(v3044) do
				n78 += 1
			end

			for k, v in pairs(t214) do
				if t213[k] or not (n78 < v3046) or t1._backed("equip:" .. k) then
					continue
				end

				p614.text = "[EQUIPPING] " .. k .. " | " .. n78 + 1 .. " / " .. v3046
				t1._wake("status")
				t1.Net.fire("ToggleEquipTroop", v.e.uid)
				t1._backoff("equip:" .. k, 10)
				t1._alarm("loadout", 1, "next:loadout")

				return
			end

			p614.text = "[COMPLETED] Team Equipped | " .. n78 .. " / " .. v3046
		end)
	end

	t1.Equip = {
		owner = {
			text = "[IDLE]"
		},
		changes = 0
	}

	do
		local owner4 = t1.Equip.owner

		t1._allWorkers[#t1._allWorkers + 1] = "equip"
		t1.Equip.best = function()
			local v3059 = t1.Data.get()
			local v3060 = math.min(6, v3059 and tonumber(v3059.HotbarSlots) or 5)
			local t215 = {}

			for _, v in ipairs(t1.Data.copies({ "Troops" })) do
				if v.kind == "Troops" and t1.Data.cfg(v.id) then
					local v3064 = t215[v.id]
					local v3065 = (tonumber(v.copy.EVO) or 0) * 10 + (v.copy.Shiney and 1 or 0)

					if not v3064 or v3064.score < v3065 then
						t215[v.id] = {
							e = v,
							score = v3065
						}
					end
				end
			end

			local t216 = {}
			local t217 = {}

			for i, v in ipairs(t1.Data.rarities()) do
				t217[v] = i
			end

			local v3070 = #t15.EquipRarities > 0 and t1._set(t15.EquipRarities) or nil

			for k, v in pairs(t215) do
				if not v3070 or v3070[t1.Data.rarity(k)] then
					local v3073 = t1.Data.maxLevel(k)
					local v3074 = t1.Data.worth(k, v3073)
					local v3075 = t1.Data.stats(k, v3073) or {}
					local v3076 = t1.Data.range(k, v3073)

					t216[#t216 + 1] = {
						id = k,
						e = v.e,
						farm = t1.Data.isFarm(k),
						dps = v3074,
						range = v3076,
						power = v3074 * v3076,
						income = v3075.farm_amount or 0,
						rarity = t217[t1.Data.rarity(k)] or 0
					}
				end
			end

			local EquipBy = t15.EquipBy

			if EquipBy == "Saved Team" then
				local t218 = {}

				for _, v in ipairs(t15.EquipTeam) do
					local v3081 = t215[v]

					if v3081 and v3060 > #t218 then
						t218[#t218 + 1] = v3081.e
					end
				end

				return t218, v3060
			end

			local function v3082(p615)
				if EquipBy == "Smart" then
					return p615.power
				end

				if EquipBy == "Range" then
					return p615.range
				end

				return p615.dps
			end

			table.sort(t216, function(p616, p617)
				if EquipBy == "Rarity" and p616.rarity ~= p617.rarity then
					return p616.rarity > p617.rarity
				end

				local v3083 = v3082(p616)
				local v3084 = v3082(p617)

				if v3083 ~= v3084 then
					return v3083 > v3084
				end

				if p616.rarity == p617.rarity then
					return tostring(p616.id) < tostring(p617.id)
				end

				return p616.rarity > p617.rarity
			end)

			local t219 = {}

			for _, v in ipairs(t216) do
				if v.farm then
					t219[#t219 + 1] = v
				end
			end

			table.sort(t219, function(p618, p619)
				if p618.income == p619.income then
					return p618.rarity > p619.rarity
				end

				return p618.income > p619.income
			end)

			local t220 = {}

			for i = 1, math.min(#t219, t1._n(t15.EquipFarms, 1), v3060) do
				t220[#t220 + 1] = t219[i].e
			end

			for _, v in ipairs(t216) do
				if v3060 <= #t220 then
					break
				end

				if not v.farm then
					t220[#t220 + 1] = v.e
				end
			end

			return t220, v3060
		end
		t1.Equip.saveTeam = function()
			local v3092 = t1.Data.get()
			local equipTeam = {}

			if v3092 and type(v3092.EquippedTroops) == "table" then
				for _, equippedTroop in pairs(v3092.EquippedTroops) do
					if equippedTroop ~= nil then
						if equippedTroop ~= "" then
							equipTeam[#equipTeam + 1] = equippedTroop
						end
					end
				end
			end

			t15.EquipTeam = equipTeam
			t1._saveSoon()
			owner4.text = "[SAVED] Team | " .. #equipTeam .. " Units"
			t1._wake("equip")
			t1._wake("status")
		end
		t1._worker("equip", owner4, function(p620)
			if not t15.AutoEquip then
				p620.text = "[IDLE]"

				return
			end

			if not t1._lobbyGate("equip", p620) then
				return
			end

			if t15.AutoLoadout then
				p620.text = "[PAUSED] Equip Best | Auto Loadout Owns The Team"

				return
			end

			if t15.EquipBy == "Saved Team" and #t15.EquipTeam == 0 then
				p620.text = "[WAITING] Awaiting Team | Save Current Team"

				return
			end

			local v3096, v3097 = t1.Equip.best()

			if #v3096 == 0 and #t15.EquipRarities > 0 then
				p620.text = "[WAITING] Awaiting Units | None In Equip Rarities"

				return
			end

			if #v3096 == 0 then
				p620.text = "[UNAVAILABLE] Units | No Owned Copies"

				return
			end

			local t221 = {}
			local v3099, v3100, v3101 = ipairs(v3096)

			for _, v in v3099, v3100, v3101 do
				t221[v.uid] = v
			end

			local v3104 = t1.Data.equippedUids()
			local n79 = 0
			local v3106, v3107, v3108 = pairs(v3104)

			for _ in v3106, v3107, v3108 do
				n79 += 1
			end

			local v3110
			local v3111
			local v3112, v3113, v3114 = pairs(v3104)
			local v3115 = geniter(v3112, v3113, v3114)

			while true do
				local v3116 = table.pack(v3115())

				if not v3116[1] then
					break
				end

				local v3117 = v3116[2]

				if not t221[v3117] then
					v3110 = v3117

					break
				end
			end

			local v3118, v3119, v3120 = ipairs(v3096)

			for _, v in v3118, v3119, v3120 do
				if not v3104[v.uid] then
					v3111 = v

					break
				end
			end

			if not (v3110 or v3111) then
				p620.text = "[COMPLETED] Best Team | " .. n79 .. " / " .. v3097 .. " " .. t15.EquipBy

				return
			end

			local uid = v3110 and (n79 >= v3097 or not v3111) and v3110 or v3111 and v3111.uid or v3110

			if t1._backed("equipbest:" .. tostring(uid)) then
				p620.text = "[RETRY] Equip | Confirming Last Change"
				t1._alarm("equip", 5.1, "retry:equip")

				return
			end

			if t1.Equip.changes > 0 and not t1._pause("equip", t15.EquipDelay, p620, "Next Change") then
				return
			end

			p620.text = (uid == v3110 and "[UNEQUIPPING] " or "[EQUIPPING] ") .. (uid == v3110 and "Weaker Unit" or t1.Data.display(v3111.id)) .. " | " .. n79 .. " / " .. v3097
			t1._wake("status")
			t1.Net.fire("ToggleEquipTroop", uid)
			t1.Equip.changes += 1
			t1._backoff("equipbest:" .. tostring(uid), 5)
			t1._alarm("equip", 1, "next:equip")
		end)
	end

	t1.Trait = {
		owner = {
			text = "[IDLE]"
		},
		rolls = 0
	}

	do
		local owner4 = t1.Trait.owner

		t1._allWorkers[#t1._allWorkers + 1] = "trait"
		t1.Trait.info = function()
			if t1.Trait._info then
				return t1.Trait._info
			end

			local Assets = ReplicatedStorage:FindFirstChild("Assets")
			local InfoTooltip = Assets and Assets:FindFirstChild("InfoTooltip")
			local TraitInfo = InfoTooltip and InfoTooltip:FindFirstChild("TraitInfo")

			if not TraitInfo or not TraitInfo:IsA("ModuleScript") then
				return nil
			end

			local v3128, v3129 = t1._require(TraitInfo)

			if v3128 and type(v3129) == "table" and type(v3129.Traits) == "table" then
				t1.Trait._info = v3129

				return v3129
			end

			return nil
		end
		t1.Trait.names = function()
			local t222 = {}
			local v3131 = t1.Trait.info()
			local Traits = v3131 and v3131.Traits or {}

			for _, Trait in ipairs(Traits) do
				if not (type(Trait) ~= "table" or type(Trait.Name) ~= "string" or table.find(t222, Trait.Name)) then
					t222[#t222 + 1] = Trait.Name
				end
			end

			for _, v in ipairs(t15.TraitsSeen) do
				if not table.find(t222, v) then
					t222[#t222 + 1] = v
				end
			end

			return t222
		end
		t1.Trait.traitName = function(p621)
			if p621 == nil then
				return nil
			end

			local v3137 = t1.Trait.info()

			if type(p621) == "table" then
				if v3137 and type(v3137.Identify) == "function" then
					local ok, result = pcall(v3137.Identify, p621)

					if ok and type(result) == "table" and type(result.Name) == "string" then
						return result.Name
					end

					return nil
				end
			end

			if type(p621) == "table" then
				p621 = p621.Name
			end

			return p621 ~= nil and tostring(p621) or nil
		end
		t1.Trait.copy = function()
			for _, v in ipairs(t1.Data.copies({ "Troops" })) do
				if v.kind == "Troops" and t1.Data.display(v.id) == t15.TraitUnit then
					return v
				end
			end

			return nil
		end
		t1._worker("trait", owner4, function(p622)
			if not t15.AutoTrait then
				p622.text = "[IDLE]"

				return
			end

			if not t1._lobbyGate("trait", p622) then
				return
			end

			local v3142 = t1.Trait.copy()

			if not v3142 then
				p622.text = "[WAITING] Awaiting Unit | Pick One"

				return
			end

			if t1.Trait.unit ~= v3142.uid then
				local Trait = t1.Trait
				local Trait2 = t1.Trait

				t1.Trait.unit = v3142.uid
				Trait.rolls = 0
				Trait2.hit = nil
			end

			if t1.Trait.hit and t1._has(t15.TraitTargets, t1.Trait.hit) then
				p622.text = "[COMPLETED] " .. t15.TraitUnit .. " | " .. t1.Trait.hit

				return
			end

			local v3145 = t1.Trait.traitName(v3142.copy.Traits)

			if v3145 and t1._has(t15.TraitTargets, v3145) then
				p622.text = "[COMPLETED] " .. t15.TraitUnit .. " | " .. v3145

				return
			end

			if t1._n(t15.TraitMaxRolls) > 0 then
				local rolls = t1.Trait.rolls

				if t1._n(t15.TraitMaxRolls) <= rolls then
					p622.text = "[COMPLETED] Roll Limit | " .. t1.Trait.rolls .. " Rolls"

					return
				end
			end

			local ToiletShards = t1.Data.currency("ToiletShards")

			if ToiletShards < 10 or ToiletShards - 10 < math.max(0, t1._n(t15.ShardReserve)) then
				p622.text = "[SAVING] Toilet Shards | " .. t1._fmt(ToiletShards) .. " / " .. t1._fmt(math.max(10, t1._n(t15.ShardReserve) + 10))

				return
			end

			if t1.Trait.rolls > 0 and not t1._pause("trait", t15.TraitDelay, p622, "Next Roll") then
				return
			end

			p622.text = "[ROLLING] " .. t15.TraitUnit .. " | " .. t1.Trait.rolls .. " Rolls"
			t1._wake("status")

			local RerollUnitTrait, v3149 = t1.Net.invoke("RerollUnitTrait", 5, v3142.entry)

			if RerollUnitTrait then
				t1.Trait.rolls += 1

				local v3150 = t1.Trait.traitName(v3149)

				if v3150 and not t1._has(t15.TraitsSeen, v3150) then
					t15.TraitsSeen[#t15.TraitsSeen + 1] = v3150
					t1._saveSoon()
					t1._wake("hydrateSoon")
				end

				if not v3150 or not t1._has(t15.TraitTargets, v3150) then
					p622.text = "[ROLLED] " .. tostring(v3150) .. " | " .. t1.Trait.rolls .. " Rolls"
					t1._alarm("trait", 0.5, "next:trait")

					return
				end

				t1.Trait.hit = v3150
				p622.text = "[COMPLETED] " .. t15.TraitUnit .. " | " .. v3150

				return
			end

			local _title = t1._title
			local v3152 = v3149

			p622.text = "[RETRY] Trait | " .. _title(tostring(v3152 or "No Reply"))
			t1._alarm("trait", 3, "retry:trait")
		end)
	end

	t1.Boosts = {
		owner = {
			text = "[IDLE]"
		},
		used = 0
	}

	do
		local owner4 = t1.Boosts.owner
		local t223 = {
			["2xOGCoinBoost2025"] = {
				price = 200
			}
		}

		t1._allWorkers[#t1._allWorkers + 1] = "boosts"
		t1.Boosts.names = function()
			local v3155 = t1.Data.get()
			local t224 = {}

			if v3155 and type(v3155.BoostInv) == "table" then
				for k in pairs(v3155.BoostInv) do
					t224[#t224 + 1] = t1._title(k)
				end
			end

			table.sort(t224)

			return t224
		end
		t1._worker("boosts", owner4, function(p623)
			if not t15.AutoBoosts then
				p623.text = "[IDLE]"

				return
			end

			if not t1._lobbyGate("boosts", p623) then
				return
			end

			local v3158 = t1.Data.get()
			local BoostInv = v3158 and type(v3158.BoostInv) == "table" and v3158.BoostInv or {}

			for k, v in pairs(BoostInv) do
				if (tonumber(v) or 0) > 0 and t1._has(t15.BoostPicks, t1._title(k)) and not t1._backed("boost:" .. k) then
					if not t1._pause("boosts", t15.BoostDelay, p623, t1._title(k)) then
						return
					end

					p623.text = "[USING] " .. t1._title(k) .. " | " .. v .. " Owned"
					t1._wake("status")
					t1.Net.fire("UseTimedBoost", k)
					t1.Boosts.used += 1
					t1._backoff("boost:" .. k, 900)

					return
				end
			end

			if t15.BuyBoosts then
				local v3162 = math.max(0, t1._n(t15.GemReserve))

				for k, v in pairs(t223) do
					local PlayerGui = LocalPlayer:FindFirstChild("PlayerGui")

					for _, v2 in ipairs({
						"Lobby",
						"OGShop",
						"Holder",
						"Main",
						"BoostCanvas",
						"Main",
						k,
						"PurchaseBoosts",
						"Purchase1"
					}) do
						PlayerGui = PlayerGui and PlayerGui:FindFirstChild(v2)
					end

					if not PlayerGui then
						continue
					end

					if (tonumber(BoostInv[k]) or 0) ~= 0 or t1._backed("boostbuy:" .. k) then
						continue
					end

					local Gems = t1.Data.currency("Gems")

					if Gems < v.price + v3162 then
						p623.text = "[SAVING] Gems | " .. t1._fmt(Gems) .. " / " .. t1._fmt(v.price + v3162)

						return
					end

					p623.text = "[BUYING] " .. t1._title(k) .. " | " .. v.price .. " Gems"
					t1._wake("status")
					t1.Net.fire("PurchaseBoosts", k, "Purchase1")
					t1._backoff("boostbuy:" .. k, 30)

					if t1._confirm(function()
						local v3169 = t1.Data.get()
						local v3170 = v3169 and type(v3169.BoostInv) == "table"

						if v3170 then
							v3170 = (tonumber(v3169.BoostInv[k]) or 0) > 0
						end

						return v3170
					end, 3) then
						t1._wake("hydrateSoon")
						t1._wake("boosts")
					end

					return
				end
			end

			p623.text = "[COMPLETED] Boosts Used | " .. t1.Boosts.used .. " This Session"
		end)
	end

	do
		local t225 = {
			{
				name = "Raid Crate",
				kind = "RaidCrate",
				currency = "RaidTickets",
				price = 25,
				path = {
					"Lobby",
					"RaidsShop",
					"EventPassHolder",
					"ShopFrame",
					"ShopList",
					"CrateFrame"
				}
			},
			{
				name = "OG Camera Crate",
				kind = "OGCameraCrate",
				currency = "OG_Coins_OGEvent_2025",
				price = 200,
				path = {
					"Lobby",
					"OGShop",
					"Holder",
					"Main",
					"CrateCanvas",
					"Main"
				}
			},
			{
				name = "Speaker Armada Crate",
				kind = "SpeakerArmadaCrate",
				currency = "Gems",
				price = 500,
				path = {
					"Lobby",
					"ShopFrame",
					"ShopHolder",
					"ShopList",
					"ShopList",
					"SpeakerArmadaCrate"
				}
			}
		}

		t1.CrateShop = {
			owner = {
				text = "[IDLE]"
			},
			bought = 0
		}

		local owner4 = t1.CrateShop.owner

		t1._allWorkers[#t1._allWorkers + 1] = "crateshop"
		t1._worker("crateshop", owner4, function(p624)
			if not t15.AutoCrateShop then
				p624.text = "[IDLE]"

				return
			end

			if not t1._lobbyGate("crateshop", p624) then
				return
			end

			if not t1.Data.get() then
				p624.text = "[UNAVAILABLE] Player Data"

				return
			end

			local v3173 = math.max(0, t1._n(t15.CrateShopReserve))
			local n80 = 0
			local v3175

			for _, v in ipairs(t225) do
				local PlayerGui = LocalPlayer:FindFirstChild("PlayerGui")

				for _, v2 in ipairs(v.path) do
					PlayerGui = PlayerGui and PlayerGui:FindFirstChild(v2)
				end

				if not PlayerGui or not t1._has(t15.CrateShopPicks, v.name) or t1._backed("crateshop:" .. v.kind) then
					continue
				end

				n80 += 1

				local v3181 = t1.Data.currency(v.currency)
				local v3182 = v3181 - v3173 >= v.price * 10 and 10 or v3181 - v3173 >= v.price and 1 or 0

				if not (v3182 > 0) then
					v3175 = v3175 or v

					continue
				end

				if not t1._pause("crateshop", t15.CrateShopDelay, p624, v.name) then
					return
				end

				p624.text = "[BUYING] " .. v.name .. " | " .. v3182 .. " For " .. t1._fmt(v.price * v3182)
				t1._wake("status")
				t1.Net.fire("PurchaseCrates", v.kind, "Buy" .. v3182)

				if t1._confirm(function()
					return t1.Data.currency(v.currency) < v3181
				end, 3) then
					t1.CrateShop.bought += v3182
					t1._wake("crates")
					t1._wake("hydrateSoon")
					t1._alarm("crateshop", 0.5, "next:crateshop")
				else
					t1._backoff("crateshop:" .. v.kind, 60)
				end

				return
			end

			if n80 == 0 then
				t1._alarm("crateshop", 60, "restock:crateshop")
				p624.text = "[WAITING] Awaiting Shop | Event Crates"
			elseif v3175 then
				t1._alarm("crateshop", 60, "restock:crateshop")
				p624.text = "[SAVING] " .. v3175.name .. " | " .. t1._fmt(t1.Data.currency(v3175.currency)) .. " / " .. t1._fmt(v3175.price + v3173)
			else
				p624.text = "[COMPLETED] Crates Bought | " .. t1.CrateShop.bought .. " This Session"
			end
		end)
	end

	t1.Evo = {
		owner = {
			text = "[IDLE]"
		},
		bought = 0
	}

	local owner4 = t1.Evo.owner

	t1._allWorkers[#t1._allWorkers + 1] = "evo"
	t1._worker("evo", owner4, function(p625)
		if not t15.AutoEvo then
			p625.text = "[IDLE]"

			return
		end

		if not t1._lobbyGate("evo", p625) then
			return
		end

		local bought = t1.Evo.bought

		if math.max(1, t1._n(t15.EvoMaxBuys, 5)) <= bought then
			p625.text = "[COMPLETED] Max Buys | " .. t1.Evo.bought

			return
		end

		local v3185 = t15.EvoAmount == "Five" and 5 or 1

		for _, evoKind in ipairs(t15.EvoKinds) do
			local evo = evoKind == "Energized Core" and "BuyEnergizedEvoCore" or "BuyEvoCore"

			if t1._backed("evo:" .. evo) then
				continue
			end

			if t1.Evo.bought > 0 and not t1._pause("evo", t15.EvoDelay, p625, evoKind) then
				return
			end

			local json = t1.Data.get()

			if json then
				json = HttpService:JSONEncode(t1.Data.get().Currencies or {})
			end

			json = json or ""
			p625.text = "[BUYING] " .. evoKind .. " | x" .. v3185
			t1._wake("status")
			t1.Net.fire(evo, v3185)

			if t1._confirm(function()
				local v3190 = t1.Data.get()

				if v3190 then
					v3190 = HttpService:JSONEncode(t1.Data.get().Currencies or {}) ~= json
				end

				return v3190
			end, 2) then
				t1.Evo.bought += 1
				t1._alarm("evo", 1, "next:evo")
			else
				t1._backoff("evo:" .. evo, 120)
				p625.text = "[REFUSED] " .. evoKind .. " | Not Enough Currency"
			end

			return
		end

		p625.text = "[RETRY] Evo Cores | Not Enough Currency"
	end)
	t1.Event = {
		owner = {
			text = "[IDLE]"
		}
	}

	do
		local owner5 = t1.Event.owner

		t1._allWorkers[#t1._allWorkers + 1] = "quests"
		t1.Event.list = function()
			if t1.Event._list then
				return t1.Event._list
			end

			local ThanksgivingQuestList = ReplicatedStorage:FindFirstChild("ThanksgivingQuestList")

			if not ThanksgivingQuestList or not ThanksgivingQuestList:IsA("ModuleScript") then
				return nil
			end

			local v3193, v3194 = t1._require(ThanksgivingQuestList)

			if not v3193 or type(v3194) ~= "table" or type(v3194.DataKeys) ~= "table" or type(v3194.Quests) ~= "table" then
				return nil
			end

			t1.Event._list = v3194

			return v3194
		end
		t1.Event.active = function()
			return t1.Event.list() ~= nil
		end
		t1.Event.state = function()
			local v3195 = t1.Event.list()
			local v3196 = t1.Data.get()

			if not v3195 or not v3196 then
				return nil
			end

			local DataKeys = v3195.DataKeys
			local v3198 = tonumber(v3196[DataKeys.Quest]) or 0

			return {
				idx = v3198,
				quest = v3195.Quests[v3198],
				progress = tonumber(v3196[DataKeys.Progress]) or 0,
				intro = tonumber(v3196[DataKeys.IntroSeen]) or 0,
				found = type(v3196[DataKeys.FoundTurkeys]) == "table" and v3196[DataKeys.FoundTurkeys] or {},
				L = v3195
			}
		end
		t1.Need.def("Event", "game", function()
			return t1.Event.active()
		end)
		t1._worker("quests", owner5, function(p626)
			if not t15.AutoQuests then
				p626.text = "[IDLE]"

				return
			end

			if not t1._lobbyGate("quests", p626) then
				return
			end

			if not t1._await("quests", p626, "Event") then
				return
			end

			local v3199 = t1.Event.state()

			if not v3199 then
				p626.text = "[UNAVAILABLE] Player Data"

				return
			end

			if v3199.idx == 0 then
				if not t1._has(t15.QuestActions, "Start Quests") then
					p626.text = "[READY] Event | Start Quests Requirement"

					return
				end

				if t1._backed("ev:start") then
					return
				end

				p626.text = "[STARTING] Event Quests | Turkey Cameraman"
				t1.Net.fire("Thanksgiving_StartQuests")
				t1._backoff("ev:start", 5)

				return
			end

			local quest = v3199.quest

			if not quest then
				p626.text = "[COMPLETED] Event Quests | All " .. #v3199.L.Quests .. " Done"

				return
			end

			if v3199.intro < v3199.idx and t1._has(t15.QuestActions, "Watch Intros") and not t1._backed("ev:intro") then
				p626.text = "[WATCHING] Intro | Quest " .. v3199.idx
				t1.Net.fire("Thanksgiving_SeenIntro", v3199.idx)
				t1._backoff("ev:intro", 5)
				t1._alarm("quests", 1, "next:quests")

				return
			end

			local huge = tonumber(quest.Goal) or math.huge
			local ok, result = pcall(function()
				return type(v3199.L.RewardLocked) == "function" and v3199.L.RewardLocked(quest)
			end)

			if huge <= v3199.progress and (not ok or not result) then
				if not t1._has(t15.QuestActions, "Claim Rewards") then
					p626.text = "[READY] " .. t1._title(quest.Id) .. " | Claim Off"

					return
				end

				if t1._backed("ev:claim") then
					return
				end

				p626.text = "[CLAIMING] " .. t1._title(quest.Id) .. " | Quest " .. v3199.idx
				t1.Net.fire("Thanksgiving_ClaimQuest")
				t1._backoff("ev:claim", 5)
				t1._alarm("quests", 1.5, "next:quests")

				return
			end

			local v3204 = quest.Id == "FindTurkeys" and "Turkey Hunt" or quest.Id == "FindMapTurkeys" and "Map Turkeys" or "Matches"

			p626.text = "[WAITING] Awaiting Quest | " .. t1._title(quest.Id) .. " " .. t1._fmt(v3199.progress) .. " / " .. t1._fmt(huge) .. ", " .. v3204
		end)
	end

	t1.Turkey = {
		owner = {
			text = "[IDLE]"
		},
		found = 0
	}

	do
		local owner5 = t1.Turkey.owner

		t1._allWorkers[#t1._allWorkers + 1] = "turkeys"
		t1.Turkey.list = function()
			local v3206 = t1.Event.state()

			if not v3206 or not v3206.quest or v3206.quest.Id ~= "FindTurkeys" then
				return {}, v3206
			end

			local ok, result = pcall(function()
				return type(v3206.L.GetTurkeyHolders) == "function" and v3206.L.GetTurkeyHolders()
			end)
			local v3209 = ok and type(result) == "table" and result or { workspace }
			local t226 = {}

			for _, v in ipairs(v3209) do
				if typeof(v) == "Instance" then
					for _, child in ipairs(v:GetChildren()) do
						local ok2, result2 = pcall(v3206.L.IsTurkey, child)

						if ok2 and result2 and not table.find(v3206.found, child.Name) and not t1._backed("turkey:" .. child.Name) then
							t226[#t226 + 1] = child
						end
					end
				end
			end

			return t226, v3206
		end
		t1.Need.def("Turkeys", "game", function()
			return #t1.Turkey.list() > 0
		end, function()
			local v3217 = t1.Event.state()

			return v3217 and v3217.quest and t1._title(v3217.quest.Id) or "Quest Not Active"
		end)
		t1._worker("turkeys", owner5, function(p627)
			if not t15.AutoTurkeys then
				t1.Move.drop("turkeys")
				p627.text = "[IDLE]"

				return
			end

			if not t1._lobbyGate("turkeys", p627) then
				t1.Move.drop("turkeys")

				return
			end

			if not t1._await("turkeys", p627, "Event") then
				return
			end

			if not t1._await("turkeys", p627, "Turkeys") then
				return
			end

			if not (t1.Move.waiting.turkeys or t1._pause("turkeys", t15.TurkeyDelay, p627, "Next Turkey")) then
				return
			end

			local v3218 = t1.Turkey.list()
			local v3219 = v3218[1]

			if not v3219 then
				t1._wake("turkeys")

				return
			end

			if not t1.Move.lease("turkeys") then
				p627.text = t1.Move.busyText()

				return
			end

			p627.text = "[HUNTING] Turkey | " .. #v3218 .. " Left"
			t1._wake("status")

			local ok, result = pcall(v3219.GetPivot, v3219)

			if ok and t1.Move.held("turkeys") and t1.Move.to(result.Position) then
				t1.Net.fire("Thanksgiving_FindTurkey", v3219.Name)
				t1.Turkey.found += 1
				t1._backoff("turkey:" .. v3219.Name, 20)
			end

			t1.Move.release("turkeys")
			t1._alarm("turkeys", 0.5, "next:turkeys")
		end)
	end

	t1.Roll = {
		owner = {
			text = "[IDLE]"
		},
		rolls = 0,
		kept = 0
	}

	do
		local owner5 = t1.Roll.owner

		t1._allWorkers[#t1._allWorkers + 1] = "roll"
		t1.Need.def("Dice", "game", function()
			return workspace:GetAttribute("RNGMODE") ~= nil
		end)
		t1._worker("roll", owner5, function(p628)
			if not t15.AutoRoll then
				p628.text = "[IDLE]"

				return
			end

			if not t1._await("roll", p628, "Match") then
				return
			end

			if not t1._await("roll", p628, "Dice") then
				return
			end

			if t15.RollBuySlots and not t1._backed("rollslot") then
				local PlayerGui = LocalPlayer:FindFirstChild("PlayerGui")

				for _, v in ipairs({
					"MainFrames",
					"BottomBar",
					"TroopsRNG",
					"BuySlot"
				}) do
					PlayerGui = PlayerGui and PlayerGui:FindFirstChild(v)
				end

				local Inner = PlayerGui and PlayerGui:IsA("GuiObject") and PlayerGui.Visible and PlayerGui:FindFirstChild("Inner")
				local Price = Inner and Inner:FindFirstChild("Price")
				local isTextLabel = Price and Price:IsA("TextLabel")

				if isTextLabel then
					local tonumber_ = tonumber
					local v3230 = tostring(Price.Text):gsub("[^%d]", "")

					isTextLabel = tonumber_(v3230)
				end

				if isTextLabel then
					local v3231 = t1.Match.cash()

					if isTextLabel + math.max(0, t1._n(t15.RollSlotReserve)) <= v3231 then
						p628.text = "[BUYING] Dice Slot | " .. t1._fmt(isTextLabel)
						t1._wake("status")
						t1.Net.fire("RNG_BuySlotForUnit")
						t1._backoff("rollslot", 2)
					end
				end
			end

			if t1.Roll.rolls > 0 and not t1._pause("roll", t15.RollDelay, p628, "Next Roll") then
				return
			end

			p628.text = "[ROLLING] Dice | " .. t1.Roll.rolls .. " Rolls, " .. t1.Roll.kept .. " Kept"
			t1._wake("status")

			local RNG_GetRandomUnit, v3233, v3234 = t1.Net.invoke("RNG_GetRandomUnit", 4)

			if not RNG_GetRandomUnit or type(v3233) ~= "string" then
				p628.text = "[RETRY] Dice | " .. t1._title(tostring(v3233 or "No Roll"))
				t1._alarm("roll", 3, "retry:roll")

				return
			end

			t1.Roll.rolls += 1

			local v3235 = t1.Data.rarity(v3233)
			local v3236 = t1._has(t15.RollKeep, v3235)

			t1.Net.fire(v3236 and "RNG_AcceptUnit" or "RNG_DenyUnit")

			if v3236 then
				t1.Roll.kept += 1
			end

			local v3237 = v3236 and "KEPT" or "PASSED"
			local v3238 = t1.Data.display(v3233)
			local v3239 = v3235 ~= "" and v3235 or "?"

			p628.text = "[" .. v3237 .. "] " .. v3238 .. " | " .. v3239 .. (v3234 and ", " .. tostring(v3234) or "")
			t1._alarm("roll", 0.3, "next:roll")
		end)
	end

	t1.MapT = {
		owner = {
			text = "[IDLE]"
		},
		found = 0
	}

	do
		local owner5 = t1.MapT.owner

		t1._allWorkers[#t1._allWorkers + 1] = "mapturkeys"
		t1.MapT.list = function()
			local HiddenTurkeys = workspace:FindFirstChild("HiddenTurkeys")
			local t227 = {}

			if not HiddenTurkeys then
				return t227
			end

			for _, child in ipairs(HiddenTurkeys:GetChildren()) do
				if child:GetAttribute("TurkeyKey") and not t1._backed("mapt:" .. t1._key(child)) then
					for _, descendant in ipairs(child:GetDescendants()) do
						if descendant:IsA("ProximityPrompt") and descendant.Enabled or descendant:IsA("ClickDetector") and descendant.MaxActivationDistance > 0 then
							t227[#t227 + 1] = {
								model = child,
								trigger = descendant
							}

							break
						end
					end
				end
			end

			return t227
		end
		t1.Need.def("Hunt", "game", function()
			return #t1.MapT.list() > 0
		end)
		t1._worker("mapturkeys", owner5, function(p629)
			if not t15.AutoMapTurkeys then
				t1.Move.drop("mapturkeys")
				p629.text = "[IDLE]"

				return
			end

			if not t1._await("mapturkeys", p629, "Match") then
				return
			end

			if not t1._await("mapturkeys", p629, "Hunt") then
				return
			end

			if not (t1.Move.waiting.mapturkeys or t1._pause("mapturkeys", t15.MapTurkeyDelay, p629, "Next Turkey")) then
				return
			end

			local v3247 = t1.MapT.list()
			local v3248 = v3247[1]

			if not v3248 then
				t1._wake("mapturkeys")

				return
			end

			local fireproximityprompt_ = v3248.trigger:IsA("ProximityPrompt") and fireproximityprompt or fireclickdetector

			if type(fireproximityprompt_) ~= "function" then
				p629.text = "[UNAVAILABLE] Executor | " .. (v3248.trigger:IsA("ProximityPrompt") and "fireproximityprompt" or "fireclickdetector")

				return
			end

			if not t1.Move.lease("mapturkeys") then
				p629.text = t1.Move.busyText()

				return
			end

			p629.text = "[HUNTING] Turkey | " .. #v3247 .. " Left"
			t1._wake("status")

			local ok, result = pcall(v3248.model.GetPivot, v3248.model)

			if ok and t1.Move.held("mapturkeys") and t1.Move.to(result.Position) then
				pcall(fireproximityprompt_, v3248.trigger)

				if t1._confirm(function()
					return v3248.model.Parent == nil
				end, 2) then
					t1.MapT.found += 1
				else
					t1._backoff("mapt:" .. t1._key(v3248.model), 15)
				end
			end

			t1.Move.release("mapturkeys")
			t1._alarm("mapturkeys", 0.3, "next:mapturkeys")
		end)
	end

	t1.Gift = {
		owner = {
			text = "[IDLE]"
		},
		found = 0
	}

	do
		local owner5 = t1.Gift.owner

		t1._allWorkers[#t1._allWorkers + 1] = "gifts"
		t1.Gift.list = function()
			local LostEggs = workspace:FindFirstChild("LostEggs")
			local SharedSettings = t1.mod("SharedSettings")
			local EasterHuntItems = type(SharedSettings) == "table" and SharedSettings.EasterHuntItems

			if not LostEggs or type(EasterHuntItems) ~= "table" then
				return {}
			end

			local v3256 = t1.Data.get()
			local FoundEggs_Easter_2025 = v3256 and type(v3256.FoundEggs_Easter_2025) == "table" and v3256.FoundEggs_Easter_2025 or {}
			local v3258 = t1.Match.mapId()
			local t228 = {}

			for _, child in ipairs(LostEggs:GetChildren()) do
				if child:IsA("Model") and EasterHuntItems[child.Name] and not table.find(FoundEggs_Easter_2025, child.Name) and table.find(t15.GiftPicks, t1._title(child.Name)) and child:GetAttribute("MapId") == v3258 then
					if not t1._backed("gift:" .. child.Name) then
						t228[#t228 + 1] = child
					end
				end
			end

			return t228
		end
		t1.Gift.names = function()
			local SharedSettings = t1.mod("SharedSettings")
			local EasterHuntItems = type(SharedSettings) == "table" and SharedSettings.EasterHuntItems
			local t229 = {}

			if type(EasterHuntItems) == "table" then
				for k in pairs(EasterHuntItems) do
					t229[#t229 + 1] = t1._title(k)
				end
			end

			table.sort(t229)

			return t229
		end
		t1.Need.def("Gifts", "game", function()
			return #t1.Gift.list() > 0
		end)
		t1._worker("gifts", owner5, function(p630)
			if not t15.AutoGifts then
				t1.Move.drop("gifts")
				p630.text = "[IDLE]"

				return
			end

			if not t1._await("gifts", p630, "Match") then
				return
			end

			if not t1._await("gifts", p630, "Gifts") then
				return
			end

			if not (t1.Move.waiting.gifts or t1._pause("gifts", t15.GiftDelay, p630, "Next Gift")) then
				return
			end

			local v3266 = t1.Gift.list()
			local v3267 = v3266[1]

			if not v3267 then
				t1._wake("gifts")

				return
			end

			if not t1.Move.lease("gifts") then
				p630.text = t1.Move.busyText()

				return
			end

			p630.text = "[COLLECTING] " .. t1._title(v3267.Name) .. " | " .. #v3266 .. " Left"
			t1._wake("status")

			local ok, result = pcall(v3267.GetPivot, v3267)

			if ok and t1.Move.held("gifts") then
				if t1.Move.to(result.Position - Vector3.new(0, 3, 0)) then
					if not t1._confirm(function()
						return v3267.Parent == nil or v3267:GetAttribute("MapId") == nil
					end, 1) then
						t1.Net.fire("FindChristmasGift", v3267.Name)
					end

					t1.Gift.found += 1
					t1._backoff("gift:" .. v3267.Name, 15)
				end
			end

			t1.Move.release("gifts")
			t1._alarm("gifts", 0.5, "next:gifts")
		end)
	end

	t1.Walk = {
		conns = {},
		parts = {},
		hum = nil,
		walk = nil,
		jump = nil
	}

	do
		t1.Walk.clear = function()
			local Walk = t1.Walk

			t1._drop(Walk.conns)

			for k in pairs(Walk.parts) do
				if k.Parent then
					pcall(function()
						k.CanCollide = true
					end)
				end
			end

			table.clear(Walk.parts)

			local hum = Walk.hum

			if hum and hum.Parent then
				pcall(function()
					if Walk.walk then
						hum.WalkSpeed = Walk.walk
					end

					if Walk.jump then
						hum.JumpPower = Walk.jump
					end
				end)
			end

			Walk.hum = nil
			Walk.walk = nil
			Walk.jump = nil
		end
	end

	t1.Walk.run = function()
		local Walk = t1.Walk

		Walk.clear()

		if not t15.MoveMods or #t15.MoveModActions == 0 then
			return t1._wake("status")
		end

		local Character = LocalPlayer.Character
		local v3275 = t1._hum()
		local v3276 = t1._hrp()

		if not Character or not v3275 or not v3276 then
			if Character then
				t1._conn(Character.ChildAdded, function()
					t1._wake("walk")
				end, Walk.conns)
			end

			return t1._wake("status")
		end

		local v3277 = t1._set(t15.MoveModActions)

		Walk.hum = v3275

		if v3277.Speed then
			Walk.walk = v3275.WalkSpeed
			v3275.WalkSpeed = t1._n(t15.ModWalkSpeed, 100)
			t1._conn(v3275:GetPropertyChangedSignal("WalkSpeed"), function()
				local v3278 = t1._n(t15.ModWalkSpeed, 100)

				if v3275.WalkSpeed ~= v3278 and v3275.WalkSpeed > 0 then
					v3275.WalkSpeed = v3278
				end
			end, Walk.conns)
		end

		if v3277["Jump Boost"] then
			Walk.jump = v3275.JumpPower
			v3275.UseJumpPower = true
			v3275.JumpPower = t1._n(t15.ModJumpPower, 120)
			t1._conn(v3275:GetPropertyChangedSignal("JumpPower"), function()
				local v3279 = t1._n(t15.ModJumpPower, 120)

				if v3275.JumpPower ~= v3279 then
					v3275.JumpPower = v3279
				end
			end, Walk.conns)
		end

		if v3277["Infinite Jump"] then
			t1._conn(UserInputService.JumpRequest, function()
				if v3275.Parent and v3275.Health > 0 and not v3275.SeatPart and not v3276.Anchored then
					v3275:ChangeState(Enum.HumanoidStateType.Jumping)
				end
			end, Walk.conns)
		end

		if v3277.Noclip or v3277.Fly then
			local t230 = {}

			for _, descendant in ipairs(Character:GetDescendants()) do
				if descendant:IsA("BasePart") then
					t230[descendant] = true
				end
			end

			t1._conn(Character.DescendantAdded, function(p631)
				if p631:IsA("BasePart") then
					t230[p631] = true
				end
			end, Walk.conns)
			t1._conn(Character.DescendantRemoving, function(p632)
				t230[p632] = nil
			end, Walk.conns)
			t1._conn(RunService.Stepped, function()
				if v3275.SeatPart then
					return
				end

				for k in pairs(t230) do
					if k.CanCollide and k.Parent then
						k.CanCollide = false
						Walk.parts[k] = true
					end
				end
			end, Walk.conns)
		end

		if v3277.Fly then
			t1._conn(RunService.Heartbeat, function()
				if not v3276.Parent or not v3275.Parent or v3276.Anchored or v3275.SeatPart then
					return
				end

				local MoveDirection = v3275.MoveDirection
				local n81 = 0

				if UserInputService:IsKeyDown(Enum.KeyCode.Space) then
					n81 += 1
				end

				if UserInputService:IsKeyDown(Enum.KeyCode.LeftControl) then
					n81 -= 1
				end

				if MoveDirection.Magnitude > 0.05 and workspace.CurrentCamera then
					local LookVector = workspace.CurrentCamera.CFrame.LookVector
					local vector3 = Vector3.new(LookVector.X, 0, LookVector.Z)

					MoveDirection += Vector3.new(0, LookVector.Y * (vector3.Magnitude > 0.001 and MoveDirection:Dot(vector3.Unit) or 0), 0)
				end

				local v3288 = t1._n(t15.ModFlySpeed, 120)
				local vector3 = MoveDirection.Magnitude > 0.001 and MoveDirection.Unit * v3288 or Vector3.zero
				local _flyHold = t1._flyHold
				local now = os.clock()
				local v3292 = n81 * v3288

				if n81 == 0 and math.abs(vector3.Y) < v3288 * 0.5 then
					local vector32 = Vector3.new(vector3.X, 0, vector3.Z)

					vector3 = vector32.Magnitude > 0.001 and vector32.Unit * vector3.Magnitude or Vector3.zero

					if not _flyHold or _flyHold.root ~= v3276 or now - _flyHold.at > 0.5 then
						_flyHold = {
							root = v3276,
							y = v3276.Position.Y,
							at = now
						}
					end

					v3292 = (_flyHold.y - v3276.Position.Y) * 10
				else
					_flyHold = {
						root = v3276,
						y = v3276.Position.Y,
						at = _flyHold and _flyHold.at or now
					}
				end

				local v3294 = math.clamp(now - _flyHold.at, 0.0041666666666666666, 0.1)

				_flyHold.at = now
				t1._flyHold = _flyHold
				v3276.AssemblyLinearVelocity = vector3 + Vector3.new(0, v3292 + workspace.Gravity * v3294, 0)
			end, Walk.conns)
		end

		t1._wake("status")
	end
	t1._wakeHandlers.walk = t1.Walk.run

	do
		t1.Walk.live = function()
			if #t15.MoveModActions == 0 then
				return "[WAITING] Awaiting Selection | Mods"
			end

			local v3295 = t1._hum()

			if v3295 then
				return "[ACTIVE] " .. #t15.MoveModActions .. " Mods | Speed " .. math.floor(v3295.WalkSpeed)
			end

			return "[WAITING] Awaiting Character"
		end
	end

	do
		t1.Walk.modsText = function()
			return t15.MoveMods and t1.Walk.live() or "[IDLE]"
		end
	end

	t1.Esp = {
		folder = nil,
		enemyTags = {},
		conns = {},
		lights = {},
		road = {}
	}
	t1.Esp.TAG = {
		enemy = UDim2.fromOffset(112, 26),
		lane = UDim2.fromOffset(48, 16),
		next = UDim2.fromOffset(180, 34),
		marker = UDim2.fromOffset(98, 16),
		cursor = UDim2.fromOffset(120, 16),
		maxText = 14
	}
	t1.Esp.cap = function(p633)
		local UITextSizeConstraint = Instance.new("UITextSizeConstraint")

		UITextSizeConstraint.MaxTextSize = t1.Esp.TAG.maxText
		UITextSizeConstraint.Parent = p633

		return p633
	end

	local function v3297(p634)
		local v3298 = t15[p634 .. "Color"]

		if type(v3298) == "table" then
			return Color3.fromRGB(t1._n(v3298[1], 255), t1._n(v3298[2]), t1._n(v3298[3]))
		end

		return Color3.new(1, 0, 0)
	end
	local function v3299(p635)
		return math.clamp(t1._n(t15[p635 .. "Transparency"]) / 100, 0, 1)
	end

	do
		t1.Esp.clear = function(p636)
			if not p636 then
				t1.Esp.roadClear()
			end

			t1._drop(t1.Esp.conns)

			if t1.Esp.folder then
				pcall(function()
					t1.Esp.folder:Destroy()
				end)
			end

			t1.Esp.folder = nil

			local Esp = t1.Esp
			local Esp2 = t1.Esp

			t1.Esp._sig = nil
			Esp._rangesSig = nil
			Esp2._spotsSig = nil
			t1.Esp.enemyGroup = nil
			table.clear(t1.Esp.enemyTags)

			local lights = t1.Esp.lights or {}

			for _, light in pairs(lights) do
				pcall(function()
					light:Destroy()
				end)
			end

			t1.Esp.lights = {}
		end
	end

	t1.Esp.roadRoot = function()
		return workspace:FindFirstChild("_road") or workspace:FindFirstChild("Path")
	end
	t1.Esp.roadClear = function()
		local road = t1.Esp.road

		if road.folder then
			pcall(function()
				road.folder:Destroy()
			end)
		end

		road.folder = nil
		road.key = nil
	end
	t1.Esp.roadWidth = function(p637, p638, p639)
		local t231 = {}
		local vector3 = Vector3.new(0, -10, 0)

		for _, path in ipairs(p639.paths) do
			local points = path.points

			for i = 1, #points - 1 do
				if #t231 >= 8 then
					break
				end

				local v3312 = points[i]
				local v3313 = points[i + 1]
				local vector32 = Vector3.new(v3313.X - v3312.X, 0, v3313.Z - v3312.Z)

				if vector32.Magnitude > 4 then
					local v3315 = (v3312 + v3313) / 2
					local Unit = Vector3.new(-vector32.Z, 0, vector32.X).Unit
					local n82 = 0
					local v3318 = true

					for _, v in ipairs({
						1,
						-1
					}) do
						local n83 = 0

						for i2 = 0.5, 20, 0.5 do
							local v3323 = v3315 + Unit * (v * i2)

							if workspace:Raycast(Vector3.new(v3323.X, v3315.Y + 3, v3323.Z), vector3, p638) then
								n83 = i2

								continue
							end

							break
						end

						if n83 >= 20 then
							v3318 = false
						end

						n82 = n82 + n83 + 0.25
					end

					if v3318 and n82 > 1.5 then
						t231[#t231 + 1] = n82
					end
				end
			end
		end

		if #t231 == 0 then
			for _, descendant in ipairs(p637:GetDescendants()) do
				if descendant:IsA("BasePart") then
					local v3326 = math.min(descendant.Size.X, descendant.Size.Z)

					if v3326 >= 2 and v3326 <= 30 then
						t231[#t231 + 1] = v3326
					end
				end
			end
		end

		if #t231 == 0 then
			return 6
		end

		table.sort(t231)

		return math.clamp(t231[math.ceil(#t231 / 2)], 2, 30)
	end
	t1.Esp.floor = function(p640)
		local Esp = t1.Esp
		local v3328 = t1.Paths.stamp()

		if Esp._floorMap ~= v3328 then
			Esp._floorMap = v3328
			Esp._floor = {}
		end

		local v3329 = math.floor(p640.X * 2) .. ":" .. math.floor(p640.Y * 2) .. ":" .. math.floor(p640.Z * 2)
		local v3330 = Esp._floor[v3329]

		if v3330 then
			return v3330
		end

		local _road = workspace:FindFirstChild("_road")

		if not _road then
			local v3332 = t1.Paths.ground(p640, workspace:FindFirstChild("Route"))

			Esp._floor[v3329] = v3332

			return v3332
		end

		local v3333, v3334, v3335 = t1.Place.folders()
		local road = t1.Place.rp("road", _road)
		local ground = v3333 and t1.Place.rp("ground", v3333, v3334, v3335)
		local Y

		for _, v in ipairs({
			8,
			25
		}) do
			for _, v2 in ipairs({
				road,
				ground
			}) do
				if v2 then
					local hit = workspace:Raycast(p640 + Vector3.new(0, v, 0), Vector3.new(0, -(v + 60), 0), v2)

					if hit then
						Y = hit.Position.Y

						break
					end
				end
			end

			if Y then
				break
			end
		end

		local vector3 = Vector3.new(p640.X, Y or p640.Y, p640.Z)

		Esp._floor[v3329] = vector3

		return vector3
	end

	do
		t1.Esp.track = function(p641)
			local t232 = {}

			for i = 1, #p641 do
				if i > 1 then
					local v3347 = p641[i - 1]
					local v3348 = p641[i]
					local v3349 = math.floor(t1._flat(v3348 - v3347).Magnitude / 3)

					for i2 = 1, v3349 - 1 do
						t232[#t232 + 1] = t1.Esp.floor(v3347:Lerp(v3348, i2 / v3349))
					end
				end

				t232[#t232 + 1] = t1.Esp.floor(p641[i])
			end

			local t233 = { t232[1] }

			for i = 2, #t232 - 1 do
				local v3353 = t233[#t233]
				local v3354 = t232[i]
				local v3355 = t232[i + 1] - v3353

				if (v3353 + v3355 * math.clamp((v3354 - v3353):Dot(v3355) / math.max(v3355:Dot(v3355), 1e-06), 0, 1) - v3354).Magnitude > 0.1 then
					t233[#t233 + 1] = v3354
				end
			end

			if #t232 > 1 then
				t233[#t233 + 1] = t232[#t232]
			end

			return t233
		end
	end

	t1.Esp.ribbon = function(p642)
		local v3356 = t1.Esp.roadRoot()
		local road = t1.Esp.road

		if not v3356 or not p642 or not p642.paths or not p642.paths[1] then
			t1.Esp.roadClear()

			return false
		end

		local key = tostring(p642) .. ":" .. t1.Paths.rev .. ":" .. tostring(t1.Match.mapId()) .. ":" .. tostring(v3297("EspPath")) .. ":" .. v3299("EspPath")

		if road.key == key and road.folder and road.folder.Parent then
			return true
		end

		local v3359 = t1.Esp.roadWidth(v3356, t1.Place.rp("road", v3356), p642)
		local v3360 = v3359 / 2
		local Folder = Instance.new("Folder")

		Folder.Name = "BarrageToiletTowerDefenseRoad"

		local function v3362(p643)
			return Vector3.new(p643.X, 0, p643.Z)
		end
		local function v3363(p644)
			return Vector3.new(-p644.Z, 0, p644.X)
		end

		local t234 = {}
		local t235 = {}
		local t236 = {}
		local t237 = {}

		local function v3368(p645, p646, p647)
			t234[#t234 + 1] = {
				p645,
				p646,
				p647
			}
		end

		local t238 = {}

		local function v3370(p648)
			for _, v in ipairs(t238) do
				local v3373 = v[2] - v[1]

				if (v[1] + v3373 * math.clamp((p648 - v[1]):Dot(v3373) / math.max(v3373:Dot(v3373), 1e-06), 0, 1) - p648).Magnitude <= v3359 * 0.25 then
					return true
				end
			end

			return false
		end

		local v3374, v3375

		for _, path in ipairs(p642.paths) do
			local t239 = {}
			local v3379, v3380, v3381 = ipairs(path.points)

			for _, v in v3379, v3380, v3381 do
				local v3384 = t1.Esp.floor(v) + Vector3.new(0, 0.07, 0)
				local v3385 = #t239

				if v3385 == 0 or v3362(v3384 - t239[v3385]).Magnitude > 0.3 then
					if v3385 >= 2 then
						if v3362(t239[v3385] - t239[v3385 - 1]).Unit:Dot(v3362(v3384 - t239[v3385]).Unit) > 0.9986 and v3370(v3362(v3384)) == v3370(v3362(t239[v3385])) then
							t239[v3385] = v3384

							continue
						end
					end

					t239[v3385 + 1] = v3384
				end
			end

			local v3386 = #t239
			local t240 = {}
			local t241 = {}
			local t242 = {}
			local v3390 = v3386 - 1

			for i = 1, v3390 do
				local v3392 = v3362(t239[i + 1] - t239[i])
				local Magnitude = v3392.Magnitude

				t240[i] = v3392.Unit
				t241[i] = Magnitude

				local v3394 = v3362(t239[i])
				local v3395 = v3362(t239[i + 1])

				t242[i] = v3370(v3394) and v3370(v3395) and v3370((v3394 + v3395) / 2)
			end

			local t243 = {}
			local t244 = {}
			local t245 = {}

			v3374 = function(p649)
				local v3399 = t239[p649]
				local v3400 = t240[p649 - 1]
				local v3401 = t240[p649]

				if not v3400 or not v3401 or t245[p649] then
					local v3402 = v3401 or v3400
					local v3403 = v3399 + v3363(v3402) * v3360
					local v3404 = v3399 - v3363(v3402) * v3360

					t243[p649] = v3403
					t244[p649] = v3404

					return
				end

				local v3405 = v3363(v3400) + v3363(v3401)
				local v3406 = v3405.Magnitude > 0.001 and v3405.Unit:Dot(v3363(v3401)) or 0

				if v3406 < 0.34 or t242[p649 - 1] ~= t242[p649] then
					t245[p649] = true

					return v3374(p649)
				end

				local v3407 = v3405.Unit * (v3360 / v3406)

				t243[p649] = v3399 + v3407
				t244[p649] = v3399 - v3407
			end

			local n84 = 1
			local v3409 = v3386 + 0
			local v3410 = 1 - n84

			for i = 1, v3386 do
				v3374(i)
			end

			local function v3412(p650, p651)
				if t245[p650] then
					return 0, 0
				end

				return (t243[p650] - t239[p650]):Dot(t240[p651]), (t244[p650] - t239[p650]):Dot(t240[p651])
			end

			local n85 = 1
			local v3414 = v3386 - 1
			local v3415, exitTo, exitTo2, v3418, v3419, v3420, v3421, v3422, v3423, v3424, n86, v3426, v3427, v3428, n87, v3430, v3431, exitTo3, v3433, v3434, v3435, v3436, v3437, v3438, n88, exitTo4

			if n85 <= v3414 then
				local exitTo5

				while true do
					v3433 = n85
					v3434, v3435 = v3412(v3433, v3433)
					v3436, v3437 = v3412(v3433 + 1, v3433)

					if t241[v3433] + math.min(v3436, v3437) < math.max(v3434, v3435) - 0.01 then
						if v3433 > 1 then
							t245[v3433] = true
							v3374(v3433)
						end

						if v3433 + 1 < v3386 then
							v3438 = v3433 + 1
							t245[v3438] = true
							v3374(v3433 + 1)
						end
					end

					v3410 += n84

					if n84 <= 0 then
						exitTo5 = 1

						break
					elseif v3410 <= v3409 then
						continue
					end

					break
				end

				if exitTo5 == 1 and v3410 >= v3409 then
					repeat
						v3433 = n85
						exitTo3 = nil

						while true do
							v3434, v3435 = v3412(v3433, v3433)
							v3436, v3437 = v3412(v3433 + 1, v3433)

							if t241[v3433] + math.min(v3436, v3437) < math.max(v3434, v3435) - 0.01 then
								if v3433 > 1 then
									t245[v3433] = true
									v3374(v3433)
								end

								if v3433 + 1 < v3386 then
									v3438 = v3433 + 1
									t245[v3438] = true
									v3374(v3433 + 1)
								end
							end

							v3410 += n84

							if n84 <= 0 then
								exitTo3 = 1

								break
							elseif v3410 <= v3409 then
								v3433 = n85

								continue
							end

							break
						end
					until exitTo3 ~= 1 or not (v3410 >= v3409)

					v3375 = v3386 - 1
					n88 = 1
					exitTo4 = nil

					for i = 1, v3375 do
						if not t242[i] then
							exitTo4 = 1

							break
						end
					end

					if exitTo4 == 1 then
						repeat
							v3418 = t240[s46_1]

							if t245[s46_1] or s46_1 == 1 then
								v3419 = t239[s46_1] + v3363(v3418) * v3360
								v3420 = t239[s46_1] - v3363(v3418) * v3360

								if t245[s46_1 + 1] or s46_1 + 1 == v3386 then
									v3421 = t239[s46_1 + 1] + v3363(v3418) * v3360
									v3422 = t239[s46_1 + 1] - v3363(v3418) * v3360
								else
									v3421 = t243[s46_1 + 1]
									v3422 = t244[s46_1 + 1]
								end
							else
								v3419 = t243[s46_1]
								v3420 = t244[s46_1]

								if t245[s46_1 + 1] or s46_1 + 1 == v3386 then
									v3421 = t239[s46_1 + 1] + v3363(v3418) * v3360
									v3422 = t239[s46_1 + 1] - v3363(v3418) * v3360
								else
									v3421 = t243[s46_1 + 1]
									v3422 = t244[s46_1 + 1]
								end
							end

							v3368(v3419, v3420, v3422)
							v3368(v3419, v3422, v3421)
							v3423 = #t236 + 1
							t236[v3423] = {
								t239[s46_1],
								t239[s46_1 + 1]
							}
							exitTo2 = nil

							for i = 1, v3375 do
								if not t242[i] then
									exitTo2 = 1

									break
								end
							end
						until exitTo2 ~= 1

						v3424 = v3386 - 1
						n86 = 1

						for i = 2, v3424 do
							if t245[i] and (not t242[i - 1] or not t242[i]) then
								v3426 = #t235 + 1
								t235[v3426] = t239[i]
							end

							if not t242[i - 1] or not t242[i] then
								v3427 = #t237 + 1
								t237[v3427] = t239[i]
							end
						end
					else
						v3424 = v3386 - 1
						n86 = 1

						for i = 2, v3424 do
							if t245[i] and (not t242[i - 1] or not t242[i]) then
								v3426 = #t235 + 1
								t235[v3426] = t239[i]
							end

							if not t242[i - 1] or not t242[i] then
								v3427 = #t237 + 1
								t237[v3427] = t239[i]
							end
						end
					end
				else
					v3375 = v3386 - 1
					n88 = 1
					exitTo4 = nil

					for i = 1, v3375 do
						if not t242[i] then
							exitTo4 = 1

							break
						end
					end

					if exitTo4 == 1 then
						repeat
							v3418 = t240[s46_1]

							if t245[s46_1] or s46_1 == 1 then
								v3419 = t239[s46_1] + v3363(v3418) * v3360
								v3420 = t239[s46_1] - v3363(v3418) * v3360

								if t245[s46_1 + 1] or s46_1 + 1 == v3386 then
									v3421 = t239[s46_1 + 1] + v3363(v3418) * v3360
									v3422 = t239[s46_1 + 1] - v3363(v3418) * v3360
								else
									v3421 = t243[s46_1 + 1]
									v3422 = t244[s46_1 + 1]
								end
							else
								v3419 = t243[s46_1]
								v3420 = t244[s46_1]

								if t245[s46_1 + 1] or s46_1 + 1 == v3386 then
									v3421 = t239[s46_1 + 1] + v3363(v3418) * v3360
									v3422 = t239[s46_1 + 1] - v3363(v3418) * v3360
								else
									v3421 = t243[s46_1 + 1]
									v3422 = t244[s46_1 + 1]
								end
							end

							v3368(v3419, v3420, v3422)
							v3368(v3419, v3422, v3421)
							v3423 = #t236 + 1
							t236[v3423] = {
								t239[s46_1],
								t239[s46_1 + 1]
							}
							exitTo2 = nil

							for i = 1, v3375 do
								if not t242[i] then
									exitTo2 = 1

									break
								end
							end
						until exitTo2 ~= 1

						v3424 = v3386 - 1
						n86 = 1

						for i = 2, v3424 do
							if t245[i] and (not t242[i - 1] or not t242[i]) then
								v3426 = #t235 + 1
								t235[v3426] = t239[i]
							end

							if not t242[i - 1] or not t242[i] then
								v3427 = #t237 + 1
								t237[v3427] = t239[i]
							end
						end
					else
						v3424 = v3386 - 1
						n86 = 1

						for i = 2, v3424 do
							if t245[i] and (not t242[i - 1] or not t242[i]) then
								v3426 = #t235 + 1
								t235[v3426] = t239[i]
							end

							if not t242[i - 1] or not t242[i] then
								v3427 = #t237 + 1
								t237[v3427] = t239[i]
							end
						end
					end
				end
			else
				v3415 = v3386 - 1
				exitTo = nil

				for i = 1, v3415 do
					if not t242[i] then
						exitTo = 1

						break
					end
				end

				if exitTo == 1 then
					repeat
						v3418 = t240[s46_1]

						if t245[s46_1] or s46_1 == 1 then
							v3419 = t239[s46_1] + v3363(v3418) * v3360
							v3420 = t239[s46_1] - v3363(v3418) * v3360

							if t245[s46_1 + 1] or s46_1 + 1 == v3386 then
								v3421 = t239[s46_1 + 1] + v3363(v3418) * v3360
								v3422 = t239[s46_1 + 1] - v3363(v3418) * v3360
							else
								v3421 = t243[s46_1 + 1]
								v3422 = t244[s46_1 + 1]
							end
						else
							v3419 = t243[s46_1]
							v3420 = t244[s46_1]

							if t245[s46_1 + 1] or s46_1 + 1 == v3386 then
								v3421 = t239[s46_1 + 1] + v3363(v3418) * v3360
								v3422 = t239[s46_1 + 1] - v3363(v3418) * v3360
							else
								v3421 = t243[s46_1 + 1]
								v3422 = t244[s46_1 + 1]
							end
						end

						v3368(v3419, v3420, v3422)
						v3368(v3419, v3422, v3421)
						v3423 = #t236 + 1
						t236[v3423] = {
							t239[s46_1],
							t239[s46_1 + 1]
						}
						exitTo2 = nil

						for i = 1, v3375 do
							if not t242[i] then
								exitTo2 = 1

								break
							end
						end
					until exitTo2 ~= 1

					v3424 = v3386 - 1
					n86 = 1

					for i = 2, v3424 do
						if t245[i] and (not t242[i - 1] or not t242[i]) then
							v3426 = #t235 + 1
							t235[v3426] = t239[i]
						end

						if not t242[i - 1] or not t242[i] then
							v3427 = #t237 + 1
							t237[v3427] = t239[i]
						end
					end
				else
					v3428 = v3386 - 1
					n87 = 1

					for i = 2, v3428 do
						if t245[i] and (not t242[i - 1] or not t242[i]) then
							v3430 = #t235 + 1
							t235[v3430] = t239[i]
						end

						if not t242[i - 1] or not t242[i] then
							v3431 = #t237 + 1
							t237[v3431] = t239[i]
						end
					end
				end
			end

			local v3454 = v3386 - 1

			for i = 1, v3454 do
				if not t242[i] then
					t238[#t238 + 1] = {
						v3362(t239[i]),
						v3362(t239[i + 1])
					}
				end
			end
		end

		local v3456 = table.clone(t234)

		for _, v in ipairs(t235) do
			t1.Esp.fan(v3456, v, v3360, 16)
		end

		if not t1.Esp.mesh(Folder, "EspPath", v3456) then
			for _, v in ipairs(t236) do
				local v3461 = v[1]
				local v3462 = v[2]

				t1.Esp.part(Folder, "EspPath", Vector3.new(v3359, 0.1, (v3462 - v3461).Magnitude), CFrame.lookAt((v3461 + v3462) / 2, v3462))
			end

			for _, v in ipairs(t237) do
				t1.Esp.joint(Folder, "EspPath", v, v3359)
			end
		end

		local folder = road.folder

		Folder.Parent = workspace
		road.folder = Folder
		road.key = key

		if folder and folder ~= Folder then
			pcall(function()
				folder:Destroy()
			end)
		end

		return true
	end
	t1.Esp.strip = function(p652, p653, p654, p655, p656)
		local v3466 = t1.Esp.mesh(p652, p653, t1.Esp.stripTris(p654, p655), p656)

		if v3466 then
			return { v3466 }
		end

		return t1.Esp.stripParts(p652, p653, p654, p655, p656)
	end
	t1.Esp.stripParts = function(p657, p658, p659, p660, p661)
		local t246 = {}

		local function v3468(p662)
			if p661 then
				p662.Transparency = p661
			end

			t246[#t246 + 1] = p662

			return p662
		end

		local v3469 = t1.Esp.stripPoints(p659)
		local v3470 = #v3469

		if v3470 < 2 then
			return t246
		end

		for i = 1, v3470 - 1 do
			local v3472 = v3469[i]
			local v3473 = v3469[i + 1]

			if (v3473 - v3472).Magnitude > 0.02 then
				v3468(t1.Esp.part(p657, p658, Vector3.new(p660, 0.1, (v3473 - v3472).Magnitude), CFrame.lookAt((v3472 + v3473) / 2, v3473)))
			end
		end

		for i = 2, v3470 - 1 do
			t1.Esp.joint(p657, p658, v3469[i], p660, v3468)
		end

		return t246
	end
	t1.Esp.joint = function(p663, p664, p665, p666, p667)
		local v3475 = t1.Esp.part(p663, p664, Vector3.new(0.1, p666, p666), CFrame.new(p665) * CFrame.Angles(0, 0, 1.5707963267948966), Enum.PartType.Cylinder)

		if p667 then
			p667(v3475)
		end

		return v3475
	end

	do
		local function wedgeFace(p668, p669, p670, p671)
			local v3477 = p670 - p669
			local v3478 = p671 - p669
			local v3479 = p671 - p670
			local v3480 = v3477:Dot(v3477)
			local v3481 = v3478:Dot(v3478)
			local v3482 = v3479:Dot(v3479)

			if v3481 < v3480 and v3482 < v3480 then
				local v3483 = p671

				p671 = p669
				p669 = v3483
			elseif v3482 < v3481 and v3480 < v3481 then
				local v3484 = p669

				p669 = p670
				p670 = v3484
			end

			local v3485 = p670 - p669
			local v3486 = p671 - p669
			local v3487 = p671 - p670

			if v3485:Cross(v3486).Magnitude < 0.0001 or v3487.Magnitude < 0.001 then
				return
			end

			local Unit = v3486:Cross(v3485).Unit
			local Unit2 = v3487:Cross(Unit).Unit
			local Unit3 = v3487.Unit
			local v3491 = math.abs(v3485:Dot(Unit2))

			if v3491 < 0.02 then
				return
			end

			local v3492 = math.abs(v3485:Dot(Unit3))
			local v3493 = math.abs(v3486:Dot(Unit3))

			if v3492 > 0.02 then
				p668(Vector3.new(0.1, v3491, v3492), CFrame.fromMatrix((p669 + p670) / 2, Unit, Unit2, Unit3))
			end

			if v3493 > 0.02 then
				p668(Vector3.new(0.1, v3491, v3493), CFrame.fromMatrix((p669 + p671) / 2, -Unit, Unit2, -Unit3))
			end
		end

		t1.Esp.wedgeFace = wedgeFace
	end

	t1.Esp.stripPoints = function(p672)
		local t247 = {}

		local function v3495(p673)
			return Vector3.new(p673.X, 0, p673.Z)
		end

		for _, v in ipairs(p672) do
			local v3498 = #t247

			if v3498 == 0 or v3495(v - t247[v3498]).Magnitude > 0.3 then
				if v3498 >= 2 then
					if v3495(t247[v3498] - t247[v3498 - 1]).Unit:Dot(v3495(v - t247[v3498]).Unit) > 0.9986 then
						t247[v3498] = v

						continue
					end
				end

				t247[v3498 + 1] = v
			end
		end

		return t247
	end
	t1.Esp.stripTris = function(p674, p675)
		local t248 = {}
		local v3500 = p675 / 2

		local function v3501(p676)
			return Vector3.new(p676.X, 0, p676.Z)
		end
		local function v3502(p677)
			return Vector3.new(-p677.Z, 0, p677.X)
		end

		local v3503 = t1.Esp.stripPoints(p674)
		local v3504 = #v3503

		if v3504 < 2 then
			return t248
		end

		local t249 = {}

		for i = 1, v3504 - 1 do
			t249[i] = v3501(v3503[i + 1] - v3503[i]).Unit
		end

		local t250 = {}
		local t251 = {}

		for i = 1, v3504 do
			local v3510 = t249[i - 1]
			local v3511 = t249[i]
			local v3512 = v3510 and v3511 and v3502(v3510) + v3502(v3511) or nil
			local v3513 = v3512 and v3512.Magnitude > 0.001 and v3512.Unit:Dot(v3502(v3511)) or 0

			if v3512 and v3513 >= 0.34 then
				local v3514 = v3512.Unit * (v3500 / v3513)
				local v3515 = v3503[i] - v3514

				t250[i] = v3503[i] + v3514
				t251[i] = v3515
			end
		end

		for i = 1, v3504 - 1 do
			local v3517 = t249[i]
			local v3518 = t250[i]
			local v3519 = t251[i]

			if not v3518 then
				v3518 = v3503[i] + v3502(v3517) * v3500
				v3519 = v3503[i] - v3502(v3517) * v3500
			end

			local v3520 = t250[i + 1]
			local v3521 = t251[i + 1]

			if not v3520 then
				v3520 = v3503[i + 1] + v3502(v3517) * v3500
				v3521 = v3503[i + 1] - v3502(v3517) * v3500
			end

			t248[#t248 + 1] = {
				v3518,
				v3519,
				v3521
			}
			t248[#t248 + 1] = {
				v3518,
				v3521,
				v3520
			}
		end

		return t248
	end
	t1.Esp.tileTris = function(p678, p679, p680)
		local tile = p678.tile or t18.PATTERNS.Honeycomb.sites[1][3]
		local dir = p678.dir
		local vector3 = Vector3.new(-dir.Z, 0, dir.X)
		local v3525 = p678.pos + Vector3.new(0, 0.06, 0)
		local t252 = {}

		for i, v in ipairs(tile) do
			t252[i] = v3525 + dir * (v[1] * p679) + vector3 * (v[2] * p679)
		end

		for i = 2, #t252 - 1 do
			p680[#p680 + 1] = {
				t252[1],
				t252[i],
				t252[i + 1]
			}
		end

		return p680
	end

	do
		t1.Esp.mesh = function(p681, p682, p683, p684)
			if t1.Esp._noMesh or #p683 == 0 then
				return nil
			end

			local u3530
			local ok, result = pcall(function()
				local AssetService = game:GetService("AssetService")
				local v3534 = AssetService:CreateEditableMesh()
				local vector3 = Vector3.new(math.huge, math.huge, math.huge)
				local vector32 = Vector3.new(-math.huge, -math.huge, -math.huge)

				for _, v in ipairs(p683) do
					for i = 1, 3 do
						vector3 = vector3:Min(v[i])
						vector32 = vector32:Max(v[i])
					end
				end

				local v3540 = (vector3 + vector32) / 2

				for _, v in ipairs(p683) do
					local v3543 = v3534:AddVertex(v[1] - v3540)
					local v3544 = v3534:AddVertex(v[2] - v3540)
					local v3545 = v3534:AddVertex(v[3] - v3540)

					v3534:AddTriangle(v3543, v3544, v3545)
					v3534:AddTriangle(v3543, v3545, v3544)
				end

				u3530 = AssetService:CreateMeshPartAsync(Content.fromObject(v3534))
				u3530.Anchored = true
				u3530.CanCollide = false
				u3530.CanTouch = false
				u3530.CanQuery = false
				u3530.CastShadow = false
				u3530.Material = Enum.Material.Neon
				u3530.Color = v3297(p682)
				u3530.Transparency = p684 or v3299(p682)
				u3530.CFrame = CFrame.new(v3540)
				u3530.Parent = p681
			end)

			if ok then
				return u3530
			end

			if tostring(result):find("not accessible", 1, true) or not pcall(function()
				return game:GetService("AssetService").CreateEditableMesh
			end) then
				t1.Esp._noMesh = true
			end

			if u3530 then
				pcall(function()
					u3530:Destroy()
				end)
			end

			return nil
		end
	end

	do
		t1.Esp.fan = function(p685, p686, p687, p688, p689)
			for i = 0, p688 - 1 do
				local v3547 = (p689 or 0) + i / p688 * 2 * math.pi
				local v3548 = (p689 or 0) + (i + 1) / p688 * 2 * math.pi

				p685[#p685 + 1] = {
					p686,
					p686 + Vector3.new(math.cos(v3547), 0, math.sin(v3547)) * p687,
					p686 + Vector3.new(math.cos(v3548), 0, math.sin(v3548)) * p687
				}
			end
		end
	end

	t1.Esp.hexTemplate = function(p690)
		local Esp = t1.Esp
		local hexKey = p690 .. ":" .. tostring(v3297("EspSpots")) .. ":" .. v3299("EspSpots")

		if Esp._hexKey == hexKey then
			local _hex = Esp._hex or nil

			return _hex
		end

		if Esp._hex then
			pcall(function()
				Esp._hex:Destroy()
			end)
		end

		Esp._hexKey = hexKey
		Esp._hex = false

		local v3552 = p690 * 0.42
		local v3553 = v3552 * 2 / math.sqrt(3)
		local Folder = Instance.new("Folder")

		Folder.Name = "BarrageHexTemplate"
		Folder.Parent = workspace

		local vector3 = Vector3.new(1, 0, 0)
		local vector32 = Vector3.new(0, 0, 1)
		local vector33 = Vector3.new(0, 1, 0)
		local v3558 = t1.Esp.part(Folder, "EspSpots", Vector3.new(2 * v3552, 0.06, v3553), CFrame.fromMatrix(Vector3.zero, vector3, vector33, vector32))
		local t253 = {}

		for _, v in ipairs({
			1,
			-1
		}) do
			for _, v2 in ipairs({
				1,
				-1
			}) do
				local v3564 = vector3 * v2
				local v3565 = vector32 * v
				local v3566 = t1.Esp.part(Folder, "EspSpots", Vector3.new(0.06, v3552, v3553 / 2), CFrame.fromMatrix(v3565 * (v3553 / 2) + v3564 * (v3552 / 2) + v3565 * (v3553 / 4), v3564:Cross(-v3565), v3564, -v3565))
				local SpecialMesh = Instance.new("SpecialMesh")

				SpecialMesh.MeshType = Enum.MeshType.Wedge
				SpecialMesh.Parent = v3566
				t253[#t253 + 1] = v3566
			end
		end

		for i, v in ipairs(t253) do
			local WedgePart = Instance.new("WedgePart")

			WedgePart.Anchored = true
			WedgePart.CanCollide = false
			WedgePart.CanTouch = false
			WedgePart.CanQuery = false
			WedgePart.CastShadow = false

			local CFrame_ = v.CFrame

			WedgePart.Size = v.Size
			WedgePart.CFrame = CFrame_
			WedgePart.Parent = Folder
			v:Destroy()
			t253[i] = WedgePart
		end

		local ok, hex = pcall(function()
			return v3558:UnionAsync(t253)
		end)

		if ok and hex then
			hex.Anchored = true
			hex.CanCollide = false
			hex.CanTouch = false
			hex.CanQuery = false
			hex.CastShadow = false
			hex.UsePartColor = true
			hex.Material = Enum.Material.Neon
			hex.Color = v3297("EspSpots")
			hex.Transparency = v3299("EspSpots")
			hex.Parent = nil
			Esp._hex = hex
		end

		Folder:Destroy()

		if Esp._hexKey ~= hexKey then
			return nil
		end

		local _hex = Esp._hex or nil

		return _hex
	end

	do
		t1._cleanups[#t1._cleanups + 1] = function()
			if t1.Esp._hex then
				pcall(function()
					t1.Esp._hex:Destroy()
				end)
			end

			local Esp = t1.Esp

			t1.Esp._hex = nil
			Esp._hexKey = nil
		end
	end

	t1.Esp.part = function(p691, p692, p693, p694, p695)
		local Part = Instance.new("Part")

		Part.Anchored = true
		Part.CanCollide = false
		Part.CanTouch = false
		Part.CanQuery = false
		Part.CastShadow = false
		Part.Material = Enum.Material.Neon
		Part.Color = v3297(p692)
		Part.Transparency = v3299(p692)
		Part.Size = p693
		Part.CFrame = p694

		if p695 then
			Part.Shape = p695
		end

		Part.Parent = p691

		return Part
	end
	t1.Esp.group = function(p696)
		local Folder = Instance.new("Folder")

		Folder.Name = p696
		Folder.Parent = t1.Esp.folder

		return Folder
	end
	t1.Esp.any = function()
		return t15.EspRoute or t15.EspNodes or t15.EspDirection or t15.EspRanges or t15.EspEnemies or t15.EspSpots or t15.EspGround or t15.EspPath or t15.EspCoverage or t15.EspNearBase
	end
	t1.Esp.light = function(p697, p698, p699)
		if not p698 or not p698.Parent or #t1.Esp.lights >= 30 then
			return
		end

		if not (p698:IsA("Model") or p698:IsA("BasePart")) then
			for _, child in ipairs(p698:GetChildren()) do
				t1.Esp.light(p697, child, p699)
			end

			return
		end

		local Highlight = Instance.new("Highlight")

		Highlight.Adornee = p698
		Highlight.FillColor = v3297(p699 or p697)
		Highlight.OutlineColor = v3297(p699 or p697)
		Highlight.FillTransparency = p697 == "EspGround" and t15.EspGroundOutline == true and 1 or v3299(p697)
		Highlight.OutlineTransparency = math.min(1, v3299(p697) + 0.2)
		Highlight.DepthMode = Enum.HighlightDepthMode.Occluded
		Highlight.Parent = t1.Esp.folder
		t1.Esp.lights[#t1.Esp.lights + 1] = Highlight
	end
	t1.Esp.towerGen = 0
	t1.Esp.towerKey = function()
		local t254 = {}

		for _, v in ipairs(t1.Match.towers()) do
			if v.pos then
				t254[#t254 + 1] = math.floor(v.pos.X * 2) .. "," .. math.floor(v.pos.Z * 2)
			end
		end

		return table.concat(t254, "|")
	end
	t1.Esp.spotsCover = function(p700)
		local _spotTiles = t1.Esp._spotTiles or {}

		for _, _spotTile in ipairs(_spotTiles) do
			local v3587 = t1.Place.clear(_spotTile.c.pos, 0.9, p700)

			if _spotTile.vis ~= v3587 then
				_spotTile.vis = v3587

				for i, part in ipairs(_spotTile.parts) do
					if part.Parent then
						part.Transparency = v3587 and _spotTile.alpha[i] or 1
					end
				end
			end
		end
	end
	t1.Esp.towerLayers = function(p701)
		local v3590
		local v3591

		local function v3592(p702)
			local Plan = t1.Plan
			local v3594 = Plan._shape and Plan._shapeKey == Plan.shapeKey(Plan.design())

			if v3594 then
				v3594 = #Plan._shape .. (Plan.emptyDue() and ":due" or "")
			end

			return p702 .. "|" .. (v3594 or "none")
		end

		if t15.EspSpots then
			local v3595 = t1.Plan.design()
			local t255 = {}
			local v3597 = tostring(t1.Plan.shapeKey(v3595))
			local v3598 = v3595
			local concat = table.concat
			local EspSpotKinds = t15.EspSpotKinds or {}

			do
				local values = table.pack(v3597, v3598, concat(EspSpotKinds, ","), tostring(t15.EspSpotLimit), tostring(v3297("EspSpots")), tostring(v3297("EspHillSpots")), tostring(v3299("EspSpots")))

				table.move(values, 1, values.n, 1, t255)
			end

			v3591 = table.concat(t255, "|")
			v3590 = v3592(v3591)
		end

		local _spotsDraw = t1.Esp._spotsDraw
		local v3603 = _spotsDraw ~= nil and v3591 ~= nil and _spotsDraw.base == v3591 and _spotsDraw.group.Parent == p701

		if not v3603 then
			t1.Esp.towerGen += 1
		end

		local towerGen = t1.Esp.towerGen
		local v3605 = v3603 or v3590 ~= nil and t1.Esp._spotsSig == v3590 and p701:FindFirstChild("Spots") ~= nil
		local v3606 = t1.Esp.towerKey()

		if v3605 and not v3603 and t1.Esp._spotsMeshed and t1.Esp._spotsTowers ~= v3606 then
			v3605 = false
		end

		if t15.EspSpots and t1.Plan.design() ~= "Random" and t1.Plan.shapeKey(t1.Plan.design()) == nil then
			v3605 = true
		end

		if v3605 and t15.EspSpots then
			pcall(t1.Esp.spotsCover, t1.Match.placed())
		end

		local rangesSig

		if t15.EspRanges then
			local t256 = {
				tostring(v3297("EspRanges")),
				tostring(v3299("EspRanges"))
			}

			for _, v in ipairs(t1.Match.towers()) do
				if v.pos then
					t256[#t256 + 1] = math.floor(v.pos.X * 2) .. "," .. math.floor(v.pos.Z * 2) .. "," .. tostring(v.id) .. "," .. tostring(v.level) .. "," .. tostring(v.range)
				end
			end

			rangesSig = table.concat(t256, "|")
		end

		local v3611 = rangesSig ~= nil and t1.Esp._rangesSig == rangesSig and p701:FindFirstChild("Ranges") ~= nil
		local Ranges = not v3611 and p701:FindFirstChild("Ranges") or nil

		if Ranges then
			Ranges.Name = "RangesOld"
		end

		local Spots = p701:FindFirstChild("Spots")

		if not t15.EspSpots then
			for _, v in ipairs({
				"Spots",
				"SpotsOld"
			}) do
				local v3616 = p701:FindFirstChild(v)

				if v3616 then
					v3616:Destroy()
				end
			end
		elseif Spots and not v3605 then
			if p701:FindFirstChild("SpotsOld") then
				Spots:Destroy()
			else
				Spots.Name = "SpotsOld"
			end
		end

		if t15.EspRanges and not v3611 then
			t1.Esp._rangesSig = rangesSig

			local Ranges2 = t1.Esp.group("Ranges")

			for _, v in ipairs(t1.Match.towers()) do
				local v3620 = t1._n(v.range, t1.Data.range(v.id, v.level))

				if v.pos and v3620 > 0 and t1.Data.role(v.id) ~= "Farm" then
					local v3621 = t1.Place.ground(v.pos.X, v.pos.Z)
					local Y = v3621 and v3621.Y or v.pos.Y

					t1.Esp.part(Ranges2, "EspRanges", Vector3.new(0.1, v3620 * 2, v3620 * 2), CFrame.new(v.pos.X, Y + 0.15, v.pos.Z) * CFrame.Angles(0, 0, 1.5707963267948966), Enum.PartType.Cylinder)
				end
			end
		end

		if Ranges then
			Ranges:Destroy()
		end

		if t15.EspSpots and not v3605 then
			t1.Esp._spotsSig = nil

			local Spots2 = t1.Esp.group("Spots")
			local spotsDraw = {
				base = v3591,
				group = Spots2
			}

			t1.Esp._spotsDraw = spotsDraw

			local function v3625()
				return t1.Esp.towerGen ~= towerGen or t1.Esp.folder == nil or Spots2.Parent ~= t1.Esp.folder
			end
			local function v3626()
				local SpotsOld = Spots2.Parent and Spots2.Parent:FindFirstChild("SpotsOld")

				if SpotsOld then
					SpotsOld:Destroy()
				end
			end
			local function v3628()
				local spotTiles = {}
				local t257
				local spotsMeshed = false

				local function v3632(p703)
					if t257 then
						t257.parts[#t257.parts + 1] = p703
						t257.alpha[#t257.alpha + 1] = p703.Transparency
					end
				end

				local v3633 = t1.Place.rowPitch()

				if t1.Plan.design() == "Random" then
					if not v3625() then
						v3626()
					end

					return t1._wake("status")
				end

				local v3634 = t1.Plan.shapeSpots(t1.Plan.design())

				t1._wake("status")

				if v3625() then
					return
				end

				if not v3634 then
					if v3591:sub(1, 3) == "nil" or t1.Plan._shapeErr or t1.Plan.shapeKey(t1.Plan.design()) == t1.Plan._shapeKey then
						v3626()
					else
						t1._wakeThrottled("espTowers", 1)
					end

					return
				end

				local v3635 = v3592(v3591)
				local v3636 = t1._has(t15.EspSpotKinds, "Ground")
				local v3637 = t1._has(t15.EspSpotKinds, "Hill")
				local t258 = {}
				local t259 = {}

				for _, v in ipairs(t1.Plan.drawn(v3634, {})) do
					if not v.onHill then
						if v3636 then
							t258[#t258 + 1] = v
						end
					elseif v3637 then
						t259[#t259 + 1] = v
					end
				end

				if v3625() then
					return
				end

				local u3642

				local function v3643(p704, p705, p706)
					if u3642 == nil then
						u3642 = t1.Esp.hexTemplate(v3633) or false
					end

					local vector3 = Vector3.new(-p706.Z, 0, p706.X)
					local cFrame = CFrame.fromMatrix(p705, p706, Vector3.new(0, 1, 0), vector3)

					if u3642 then
						local clone = u3642:Clone()

						clone.CFrame = cFrame
						clone.Parent = p704
						v3632(clone)
					else
						local v3647 = v3633 * 0.42
						local v3648 = v3647 * 2 / math.sqrt(3)

						v3632(t1.Esp.part(p704, "EspSpots", Vector3.new(2 * v3647, 0.06, v3648), cFrame))

						for _, v in ipairs({
							1,
							-1
						}) do
							for _, v2 in ipairs({
								1,
								-1
							}) do
								local v3653 = p706 * v2
								local v3654 = vector3 * v
								local v3655 = t1.Esp.part(p704, "EspSpots", Vector3.new(0.06, v3647, v3648 / 2), CFrame.fromMatrix(p705 + v3654 * (v3648 / 2) + v3653 * (v3647 / 2) + v3654 * (v3648 / 4), v3653:Cross(-v3654), v3653, -v3654))

								v3632(v3655)

								local SpecialMesh = Instance.new("SpecialMesh")

								SpecialMesh.MeshType = Enum.MeshType.Wedge
								SpecialMesh.Parent = v3655
							end
						end
					end
				end

				local v3657 = t1.Plan.design() == "Honeycomb"

				local function v3658(p707, p708)
					if #p707 == 0 or v3625() then
						return
					end

					local t260 = {}

					for _, v in ipairs(p707) do
						t1.Esp.tileTris(v, v3633, t260)
					end

					local v3662 = t1.Esp.mesh(Spots2, p708, t260, v3299("EspSpots"))

					if v3662 then
						spotsMeshed = true
					end

					if v3662 or v3625() then
						return
					end

					local Folder = Instance.new("Folder")

					Folder.Name = p708
					Folder.Parent = Spots2

					local function v3664(p709, p710)
						local v3665 = t1.Esp.part(Folder, "EspSpots", p709, p710)

						v3632(v3665)

						local SpecialMesh = Instance.new("SpecialMesh")

						SpecialMesh.MeshType = Enum.MeshType.Wedge
						SpecialMesh.Parent = v3665
					end

					for i, v in ipairs(p707) do
						if v3625() then
							return
						end

						t257 = {
							c = v,
							parts = {},
							alpha = {}
						}
						spotTiles[#spotTiles + 1] = t257

						if v3657 then
							v3643(Folder, v.pos + Vector3.new(0, 0.06, 0), v.dir)
						else
							for _, v2 in ipairs(t1.Esp.tileTris(v, v3633, {})) do
								t1.Esp.wedgeFace(v3664, v2[1], v2[2], v2[3])
							end
						end

						if i % 120 == 0 then
							task.wait()
						end
					end

					t257 = nil

					if p708 ~= "EspSpots" then
						local v3671 = v3297(p708)

						for _, descendant in ipairs(Folder:GetDescendants()) do
							if descendant:IsA("BasePart") then
								descendant.Color = v3671
							end
						end
					end
				end

				v3658(t258, "EspSpots")
				v3658(t259, "EspHillSpots")

				if not v3625() then
					t1.Esp._spotsSig = v3635

					local Esp = t1.Esp
					local Esp2 = t1.Esp
					local v3676 = v3606

					t1.Esp._spotTiles = spotTiles
					Esp._spotsMeshed = spotsMeshed
					Esp2._spotsTowers = v3676
					t1.Esp.spotsCover(t1.Match.placed())
					v3626()
				end
			end

			task.spawn(function()
				local ok, result = pcall(v3628)

				if t1.Esp._spotsDraw == spotsDraw then
					t1.Esp._spotsDraw = nil
				end

				if not ok then
					error(result, 0)
				end
			end)
		end
	end
	t1.Esp.sig = function(p711)
		local t261 = {}

		for k in pairs(t15) do
			if type(k) == "string" and k:sub(1, 3) == "Esp" then
				t261[#t261 + 1] = k
			end
		end

		table.sort(t261)

		local t262 = {}
		local v3682 = tostring(p711)
		local v3683 = tostring(t1.Paths.rev)
		local v3684 = tostring(t1.Match.mapId())
		local v3685 = tostring(t1.Cover.key())
		local v3686 = tostring(t1.Paths.selKey())
		local v3687 = t1.Place.folders()

		do
			local values = table.pack(v3682, v3683, v3684, v3685, v3686, tostring(v3687), tostring(t1.Esp.roadRoot()))

			table.move(values, 1, values.n, 1, t262)
		end

		for _, v in ipairs(t261) do
			local v3691 = t15[v]

			if type(v3691) == "table" then
				local t263 = {}

				for k, v2 in pairs(v3691) do
					t263[#t263 + 1] = tostring(k) .. ":" .. tostring(v2)
				end

				table.sort(t263)
				v3691 = table.concat(t263, ",")
			end

			t262[#t262 + 1] = v .. "=" .. tostring(v3691)
		end

		return table.concat(t262, "|")
	end
	t1.Esp.run = function()
		local v3695 = t1.Esp.any() and t1.Ctx.place() == "MATCH"
		local v3696 = v3695 and t1.Paths.get() or nil
		local v3697 = v3695 and t1.Esp.sig(v3696) or nil

		if v3697 and t1.Esp._sig == v3697 and t1.Esp.folder and t1.Esp.folder.Parent then
			pcall(t1.Esp.towerLayers, t1.Esp.folder)

			return t1._wake("status")
		end

		local folder = t1.Esp.folder
		local lights = t1.Esp.lights

		t1._drop(t1.Esp.conns)
		t1.Esp.enemyGroup = nil
		table.clear(t1.Esp.enemyTags)
		t1.Esp.lights = {}

		local function v3700()
			if folder then
				pcall(function()
					folder:Destroy()
				end)
			end

			local v3701 = lights or {}

			for _, v in pairs(v3701) do
				pcall(function()
					v:Destroy()
				end)
			end
		end

		local Esp = t1.Esp

		t1.Esp._sig = nil
		Esp._rangesSig = nil

		if not v3695 then
			t1.Esp.folder = nil
			v3700()
			t1.Esp.roadClear()

			return t1._wake("status")
		end

		local Folder = Instance.new("Folder")

		Folder.Name = "BarrageToiletTowerDefenseVisuals"
		t1.Esp.folder = Folder

		if v3696 and (t15.EspRoute or t15.EspNodes or t15.EspDirection) then
			local Route = t15.EspRoute and t1.Esp.group("Route")
			local Nodes = t15.EspNodes and t1.Esp.group("Nodes")
			local Direction = t15.EspDirection and t1.Esp.group("Direction")
			local vector3 = Vector3.new(0, 0.12, 0)
			local t264 = {}
			local t265 = {}

			for _, path in ipairs(v3696.paths) do
				if Nodes then
					for _, point in ipairs(path.points) do
						t1.Esp.fan(t264, t1.Esp.floor(point) + Vector3.new(0, 0.2, 0), 0.8, 4)
					end
				end

				if Route then
					local v3716 = t1.Esp.track(path.points)

					for i, v in ipairs(v3716) do
						v3716[i] = v + vector3
					end

					t1.Esp.strip(Route, "EspRoute", v3716, 0.35)
				end

				local points = path.points

				for i = 1, #points - 1 do
					local v3721 = points[i]
					local v3722 = points[i + 1]
					local Magnitude = t1._flat(v3722 - v3721).Magnitude

					if Direction and Magnitude > 0.05 then
						local Unit = t1._flat(v3722 - v3721).Unit
						local vector32 = Vector3.new(-Unit.Z, 0, Unit.X)

						for i2 = 4, Magnitude, 8 do
							local v3727 = t1.Esp.floor(v3721:Lerp(v3722, i2 / Magnitude)) + Vector3.new(0, 0.25, 0)

							t265[#t265 + 1] = {
								v3727 + Unit * 0.8,
								v3727 - Unit * 0.8 + vector32 * 0.6,
								v3727 - Unit * 0.8 - vector32 * 0.6
							}
						end
					end
				end

				local BillboardGui = Instance.new("BillboardGui")

				BillboardGui.Name = "Path" .. path.id
				BillboardGui.AlwaysOnTop = true
				BillboardGui.Size = t1.Esp.TAG.lane
				BillboardGui.StudsOffsetWorldSpace = Vector3.new(0, 2, 0)
				BillboardGui.SizeOffset = Vector2.new(0, 0.5)

				local TextLabel = Instance.new("TextLabel")

				TextLabel.BackgroundTransparency = 1
				TextLabel.Size = UDim2.fromScale(1, 1)
				TextLabel.Font = Enum.Font.GothamBold
				TextLabel.TextScaled = true
				TextLabel.TextStrokeTransparency = 0.4
				TextLabel.TextColor3 = v3297(Route and "EspRoute" or Nodes and "EspNodes" or "EspDirection")
				TextLabel.Text = "Path " .. path.id
				t1.Esp.cap(TextLabel).Parent = BillboardGui

				local v3730 = t1.Esp.part(Route or Nodes or Direction, Route and "EspRoute" or Nodes and "EspNodes" or "EspDirection", Vector3.new(0.2, 0.2, 0.2), CFrame.new(t1.Esp.floor(path.entry) + vector3))

				v3730.Transparency = 1
				BillboardGui.Adornee = v3730
				BillboardGui.Parent = v3730
			end

			if Nodes and #t264 > 0 then
				if not t1.Esp.mesh(Nodes, "EspNodes", t264) then
					for _, path in ipairs(v3696.paths) do
						for _, point in ipairs(path.points) do
							t1.Esp.part(Nodes, "EspNodes", Vector3.new(1.4, 1.4, 1.4), CFrame.new(t1.Esp.floor(point) + Vector3.new(0, 0.7, 0)), Enum.PartType.Ball)
						end
					end
				end
			end

			if Direction and #t265 > 0 and not t1.Esp.mesh(Direction, "EspDirection", t265) then
				local function v3735(p712, p713)
					local v3736 = t1.Esp.part(Direction, "EspDirection", p712, p713)
					local SpecialMesh = Instance.new("SpecialMesh")

					SpecialMesh.MeshType = Enum.MeshType.Wedge
					SpecialMesh.Parent = v3736
				end

				for _, v in ipairs(t265) do
					t1.Esp.wedgeFace(v3735, v[1], v[2], v[3])
				end
			end
		end

		if v3696 and t15.EspCoverage then
			local Coverage = t1.Esp.group("Coverage")
			local v3741, v3742 = t1.Cover.window()
			local v3743 = v3741 or 0
			local v3744 = v3742 or 1
			local v3745 = t1.Paths.selected()
			local vector3 = Vector3.new(0, 0.16, 0)
			local t266 = {}
			local t267 = {}
			local t268 = {}

			local function v3750(p714)
				if #t266 >= 2 then
					local v3751 = p714 and t268 or t267

					v3751[#v3751 + 1] = t266
				end

				t266 = {}
			end

			for _, path in ipairs(v3696.paths) do
				local v3754 = v3745 ~= nil and not v3745[path.index]
				local samples = path.samples

				for i = 1, #samples - 1 do
					local v3757 = samples[i]
					local v3758 = samples[i + 1]
					local v3759 = t1.Esp.floor(v3757.pos)
					local v3760 = t1.Esp.floor(v3758.pos)
					local Magnitude = (v3760 - v3759).Magnitude

					if v3743 <= v3757.progress and v3758.progress <= v3744 then
						if Magnitude > 0.05 then
							t266[#t266 + 1] = v3759 + vector3
							t266[#t266 + 1] = v3760 + vector3
						end
					else
						v3750(v3754)
					end
				end

				v3750(v3754)
			end

			local EspCoverage = v3299("EspCoverage")

			for _, v in ipairs({
				{
					t267,
					EspCoverage
				},
				{
					t268,
					1 - (1 - EspCoverage) * 0.35
				}
			}) do
				local v3765 = v[1]
				local v3766 = v[2]
				local t269 = {}

				for _, v2 in ipairs(v3765) do
					for _, v3 in ipairs(t1.Esp.stripTris(v2, 1.2)) do
						t269[#t269 + 1] = v3
					end
				end

				if #t269 > 0 and not t1.Esp.mesh(Coverage, "EspCoverage", t269, v3766) then
					for _, v2 in ipairs(v3765) do
						t1.Esp.stripParts(Coverage, "EspCoverage", v2, 1.2, v3766)
					end
				end
			end
		end

		if folder then
			for _, v in ipairs({
				"SpotsOld",
				"Spots"
			}) do
				local v3776 = folder:FindFirstChild(v)

				if v3776 then
					v3776.Parent = Folder
				end
			end
		end

		if v3696 and t15.EspNearBase then
			local NearBase = t1.Esp.group("NearBase")
			local v3778 = math.clamp(t1._n(t15.SkipLeakAt, 75) / 100, 0, 1)
			local vector3 = Vector3.new(0, 0.22, 0)
			local t270 = {}
			local t271 = {}
			local t272 = {}

			local function v3783()
				if #t270 >= 2 then
					for _, v in ipairs(t1.Esp.stripTris(t270, 1.4)) do
						t271[#t271 + 1] = v
					end

					t272[#t272 + 1] = t270
				end

				t270 = {}
			end

			for _, path in ipairs(v3696.paths) do
				local samples = path.samples

				for i = 1, #samples - 1 do
					local v3790 = samples[i + 1]
					local v3791 = t1.Esp.floor(samples[i].pos)
					local v3792 = t1.Esp.floor(v3790.pos)

					if v3778 <= v3790.progress and (v3792 - v3791).Magnitude > 0.05 then
						t270[#t270 + 1] = v3791 + vector3
						t270[#t270 + 1] = v3792 + vector3
					else
						v3783()
					end
				end

				v3783()
			end

			if #t271 > 0 and not t1.Esp.mesh(NearBase, "EspNearBase", t271) then
				for _, v in ipairs(t272) do
					t1.Esp.stripParts(NearBase, "EspNearBase", v, 1.4)
				end
			end
		end

		pcall(t1.Esp.towerLayers, Folder)

		if t15.EspGround then
			local v3795, v3796 = t1.Place.folders()

			if t1._has(t15.EspGroundKinds, "Hill") then
				t1.Esp.light("EspGround", v3796, "EspGroundHillColor")
			end

			if t1._has(t15.EspGroundKinds, "Ground") then
				t1.Esp.light("EspGround", v3795)
			end
		end

		if t15.EspPath then
			if not t1.Esp.ribbon(v3696) then
				t1.Esp.light("EspPath", t1.Esp.roadRoot())
			end
		else
			t1.Esp.roadClear()
		end

		Folder.Parent = workspace
		v3700()
		t1.Esp._sig = v3697

		if t15.EspEnemies then
			t1.Esp.enemyGroup = t1.Esp.group("Enemies")
			t1.Esp.enemies()

			local Generation = t1.Generation

			task.spawn(function()
				while t1.Running and Generation == t1.Generation and t15.EspEnemies do
					if t1.Esp.folder ~= Folder then
						break
					end

					if next(t1.Esp.enemyTags) == nil then
						t1.Esp.idleWait(5)
					else
						task.wait(0.2)
					end

					pcall(t1.Esp.enemies)
				end
			end)
		end

		t1._wake("status")
	end

	do
		t1.Esp.idleWait = function(p715)
			local Attackers = workspace:FindFirstChild("Attackers")

			if not Attackers then
				return task.wait(p715)
			end

			local v3799 = coroutine.running()
			local u3800 = false
			local connection

			local function v3802()
				if u3800 then
					return
				end

				u3800 = true

				if connection then
					connection:Disconnect()
				end

				task.spawn(v3799)
			end

			connection = Attackers.ChildAdded:Connect(v3802)
			task.delay(p715, v3802)
			coroutine.yield()
		end
	end

	t1._wakeHandlers.esp = function()
		t1._wakeThrottled("espBuild", 0.5)
	end
	t1._wakeHandlers.espBuild = t1.Esp.run
	t1._wakeHandlers.espTowers = function()
		local folder = t1.Esp.folder

		if folder and folder.Parent then
			if t1.Ctx.place() ~= "MATCH" then
				t1._wakeThrottled("espBuild", 0.5)

				return
			end

			t1.Esp.towerLayers(folder)
		else
			t1._wakeThrottled("espBuild", 0.5)
		end
	end
	t1.Vis = {
		conns = {},
		mapConns = {},
		ringConns = {},
		veiled = setmetatable({}, {
			__mode = "k"
		}),
		mapGen = 0,
		mapN = 0,
		mapRoot = nil,
		render = false,
		cover = nil,
		ring = nil,
		capped = false
	}
	t1.Vis.blackOff = function()
		local Vis = t1.Vis

		if Vis.render then
			Vis.render = false
			pcall(RunService.Set3dRenderingEnabled, RunService, true)
		end

		if Vis.cover then
			pcall(function()
				Vis.cover:Destroy()
			end)
			Vis.cover = nil
		end
	end
	t1.Vis.capOff = function()
		if t1.Vis.capped then
			t1.Vis.capped = false
			pcall(setfpscap, 0)
		end
	end
	t1.Vis.makeCover = function()
		local parent = type(gethui) == "function" and select(2, pcall(gethui))

		if typeof(parent) ~= "Instance" then
			return nil
		end

		local ScreenGui = Instance.new("ScreenGui")

		ScreenGui.Name = "BarrageToiletTowerDefenseBlack"
		ScreenGui.IgnoreGuiInset = true
		ScreenGui.ResetOnSpawn = false
		ScreenGui.DisplayOrder = -1

		local Frame = Instance.new("Frame")

		Frame.Size = UDim2.fromScale(1, 1)
		Frame.BackgroundColor3 = Color3.new(0, 0, 0)
		Frame.BorderSizePixel = 0
		Frame.Parent = ScreenGui

		local TextLabel = Instance.new("TextLabel")

		TextLabel.BackgroundTransparency = 1
		TextLabel.AnchorPoint = Vector2.new(0.5, 0.5)
		TextLabel.Position = UDim2.fromScale(0.5, 0.5)
		TextLabel.Size = UDim2.fromScale(0.6, 0.06)
		TextLabel.Font = Enum.Font.GothamMedium
		TextLabel.TextScaled = true
		TextLabel.TextColor3 = Color3.fromRGB(120, 120, 120)
		TextLabel.Text = "Black Screen is on. Switch it off in Settings > Performance."
		TextLabel.Parent = Frame
		ScreenGui.Parent = parent

		return ScreenGui
	end

	do
		t1.Vis.hide = function(p716)
			local Vis = t1.Vis

			if Vis.veiled[p716] ~= nil or not (p716:IsA("BasePart") or p716:IsA("Decal")) then
				return
			end

			Vis.veiled[p716] = p716.LocalTransparencyModifier
			p716.LocalTransparencyModifier = 1
			Vis.mapN += 1
		end
	end

	t1.Vis.mapOff = function()
		local Vis = t1.Vis

		Vis.mapGen += 1
		t1._drop(Vis.mapConns)

		for k, v in pairs(Vis.veiled) do
			if k.Parent then
				pcall(function()
					k.LocalTransparencyModifier = v
				end)
			end
		end

		table.clear(Vis.veiled)
		Vis.mapRoot = nil
		Vis.mapKey = nil
		Vis.mapList = nil
		Vis.mapN = 0
	end

	do
		local t273 = {
			Decoration = true,
			Decorations = true
		}

		t1.Vis.mapRoots = function()
			local t274 = {}
			local Path = workspace:FindFirstChild("Path")
			local v3816 = t1.Place.sf()
			local v3817 = false
			local result

			if v3816 and type(v3816.Filters.getObstructionFilter) == "function" then
				v3817, result = pcall(v3816.Filters.getObstructionFilter, LocalPlayer)
			end

			if v3817 and type(result) == "table" then
				for _, v in ipairs(result) do
					if typeof(v) == "Instance" and v ~= Path and v.Parent == workspace and not table.find(t17, v.Name) then
						t274[#t274 + 1] = v
					end
				end
			end

			if #t274 == 0 then
				for k in pairs(t273) do
					local v3822 = workspace:FindFirstChild(k)

					if v3822 then
						t274[#t274 + 1] = v3822
					end
				end
			end

			return t274
		end
		t1.Vis.mapRun = function()
			local Vis = t1.Vis
			local v3824 = t15.DeleteMap == true and t1.Ctx.place() == "MATCH"
			local mapList = v3824 and t1.Vis.mapRoots() or {}
			local t275 = {}

			for i, v in ipairs(mapList) do
				t275[i] = tostring(v)
			end

			local mapKey = table.concat(t275, ",")

			if v3824 and #mapList > 0 and Vis.mapKey == mapKey then
				return
			end

			Vis.mapOff()

			if not v3824 then
				return
			end

			local mapGen = Vis.mapGen

			t1._conn(workspace.ChildAdded, function(p717)
				if t273[p717.Name] then
					t1._wake("vis")
				end
			end, Vis.mapConns)

			if #mapList == 0 then
				return
			end

			Vis.mapRoot = mapList[1]
			Vis.mapKey = mapKey
			Vis.mapList = mapList

			local t276 = {}

			for _, v in ipairs(mapList) do
				t1._conn(v.DescendantAdded, function(p718)
					task.defer(function()
						if Vis.mapGen == mapGen and p718.Parent then
							pcall(Vis.hide, p718)
						end
					end)
				end, Vis.mapConns)
				t1._conn(v.AncestryChanged, function()
					if v.Parent ~= workspace then
						t1._wake("vis")
					end
				end, Vis.mapConns)

				for _, descendant in ipairs(v:GetDescendants()) do
					t276[#t276 + 1] = descendant
				end
			end

			task.spawn(function()
				local now = os.clock()

				for _, v in ipairs(t276) do
					if not t1.Running then
						return
					end

					if Vis.mapGen ~= mapGen then
						return
					end

					pcall(Vis.hide, v)

					if os.clock() - now > 0.004 then
						task.wait()
						now = os.clock()
					end
				end

				t1._wake("status")
			end)
		end
	end

	t1.Vis.focused = true
	t1._conn(UserInputService.WindowFocused, function()
		t1.Vis.focused = true
		t1._wake("vis")
	end)
	t1._conn(UserInputService.WindowFocusReleased, function()
		t1.Vis.focused = false
		t1._wake("vis")
	end)
	t1.Vis.black = function()
		return t15.BlackScreen == true and (t15.BlackScreenWhen ~= "When Unfocused" or not t1.Vis.focused)
	end
	t1.Vis.run = function()
		local Vis = t1.Vis

		if not t1.Running then
			return
		end

		local v3840 = t1.Vis.black()

		if not v3840 or Vis.render then
			if not v3840 and (Vis.render or Vis.cover) then
				Vis.blackOff()
			end
		else
			Vis.render = pcall(RunService.Set3dRenderingEnabled, RunService, false)

			if not Vis.cover then
				Vis.cover = Vis.makeCover()
			end
		end

		local v3841 = t1._n(t15.FpsCap, 0)

		if v3841 > 0 and type(setfpscap) == "function" then
			Vis.capped = pcall(setfpscap, v3841)
		else
			Vis.capOff()
		end

		Vis.mapRun()
		t1._wake("status")
	end
	t1.Vis.ringOff = function()
		local Vis = t1.Vis

		t1._drop(Vis.ringConns)

		if Vis.ring then
			pcall(function()
				Vis.ring:Destroy()
			end)
		end

		Vis.ring = nil
	end
	t1.Vis.previewUnit = function(p719)
		if t1.Data.cfg(p719.Name) then
			return p719.Name
		end

		for _, v in ipairs(t1.Match.slots()) do
			local v3845 = t1.Data.troop(v.id)
			local PreviewModel = type(v3845) == "table" and (v3845.PreviewModel or v3845.Model)

			if typeof(PreviewModel) == "Instance" and PreviewModel.Name == p719.Name then
				return v.id
			end
		end

		return nil
	end

	do
		t1.Vis.track = function(p720)
			local Vis = t1.Vis

			if not p720:IsA("Model") or p720.Parent ~= workspace or not p720:FindFirstChild("Hitbox") or not p720:FindFirstChildOfClass("Highlight") then
				return
			end

			local v3848 = t1.Vis.previewUnit(p720)

			if not v3848 then
				return
			end

			local v3849 = t1.Data.range(v3848, t1.Data.maxLevel(v3848)) * 2

			if v3849 <= t1.Data.range(v3848, 1) * 2 + 0.05 then
				return
			end

			Vis.ringOff()

			local cFrame = CFrame.Angles(0, 0, 1.5707963267948966)

			local function v3851()
				local Position = p720:GetPivot().Position
				local v3853 = t1.Place.ground(Position.X, Position.Z)

				return CFrame.new(Position.X, (v3853 and v3853.Y or Position.Y) + 0.05, Position.Z) * cFrame
			end

			local v3854 = t1.Esp.part(workspace, "EspMaxRange", Vector3.new(0.1, v3849, v3849), v3851(), Enum.PartType.Cylinder)

			v3854.Name = "BarrageToiletTowerDefenseMaxRange"
			Vis.ring = v3854
			t1._conn(RunService.Heartbeat, function()
				if not p720.Parent then
					return Vis.ringOff()
				end

				v3854.CFrame = v3851()
			end, Vis.ringConns)
		end
	end

	t1.Vis.ringRun = function()
		local Vis = t1.Vis

		t1._drop(Vis.conns)
		Vis.ringOff()

		if not t1.Running or t15.EspMaxRange ~= true or t1.Ctx.place() ~= "MATCH" then
			return
		end

		t1._conn(workspace.ChildAdded, function(p721)
			if p721:IsA("Model") then
				task.defer(function()
					if t1.Running and t15.EspMaxRange == true then
						pcall(Vis.track, p721)
					end
				end)

				return
			end
		end, Vis.conns)

		for _, child in ipairs(workspace:GetChildren()) do
			if child:IsA("Model") then
				pcall(Vis.track, child)
			end
		end
	end
	t1.Vis.clear = function()
		t1._drop(t1.Vis.conns)
		t1.Vis.ringOff()
		t1.Vis.blackOff()
		t1.Vis.capOff()
		t1.Vis.mapOff()
	end
	t1.Vis.any = function()
		return t15.BlackScreen == true or t15.DeleteMap == true or t1._n(t15.FpsCap, 0) > 0
	end
	t1.Vis.live = function()
		local Vis = t1.Vis
		local t277 = {}

		if t15.BlackScreen == true then
			t277[#t277 + 1] = not t1.Vis.black() and "Black When Unfocused" or Vis.render and "3D Off" or "3D Off Unsupported"
		end

		if t15.DeleteMap == true then
			t277[#t277 + 1] = t1.Ctx.place() ~= "MATCH" and "Map In Match Only" or Vis.mapRoot and Vis.mapN .. " Map Parts Hidden" or "Awaiting Map"
		end

		local v3860 = t1._n(t15.FpsCap, 0)

		if v3860 > 0 then
			t277[#t277 + 1] = type(setfpscap) == "function" and v3860 .. " FPS Cap" or "FPS Cap Unsupported"
		end

		if #t277 == 0 then
			return "[IDLE]"
		end

		return "[ACTIVE] Performance | " .. table.concat(t277, ", ")
	end
	t1._wakeHandlers.vis = t1.Vis.run
	t1._wakeHandlers.placering = t1.Vis.ringRun
	t1._allWorkers[#t1._allWorkers + 1] = "vis"
	t1._allWorkers[#t1._allWorkers + 1] = "placering"
	t1._cleanups[#t1._cleanups + 1] = t1.Vis.clear
	t1.Esp.enemies = function()
		local enemyGroup = t1.Esp.enemyGroup

		if not enemyGroup or not enemyGroup.Parent then
			return
		end

		local t278 = {}
		local v3863 = t1._set(t15.EspEnemyDetail)
		local Distance = v3863.Distance and t1._hrp()

		for _, v in ipairs(t1.Match.enemies()) do
			local rec = v.rec
			local PrimaryPart = rec.PrimaryPart or rec:FindFirstChild("HumanoidRootPart") or rec:FindFirstChildWhichIsA("BasePart")

			if PrimaryPart and PrimaryPart:IsA("BasePart") then
				t278[v.id] = true

				local BillboardGui = t1.Esp.enemyTags[v.id]

				if not BillboardGui or not BillboardGui.Parent then
					BillboardGui = Instance.new("BillboardGui")
					BillboardGui.Size = t1.Esp.TAG.enemy

					local ok, result, result2 = pcall(rec.GetBoundingBox, rec)

					BillboardGui.StudsOffsetWorldSpace = Vector3.new(0, (ok and math.clamp(result.Y + result2.Y / 2 - PrimaryPart.Position.Y, 0.5, 12) or 3) + 0.6, 0)
					BillboardGui.SizeOffset = Vector2.new(0, 0.5)
					BillboardGui.AlwaysOnTop = true
					BillboardGui.LightInfluence = 0

					local TextLabel = Instance.new("TextLabel")

					TextLabel.Name = "Info"
					TextLabel.Size = UDim2.fromScale(1, 1)
					TextLabel.BackgroundTransparency = 1
					TextLabel.Font = Enum.Font.GothamBold
					TextLabel.TextScaled = true
					TextLabel.TextStrokeTransparency = 0.4
					t1.Esp.cap(TextLabel).Parent = BillboardGui
					BillboardGui.Parent = enemyGroup
					t1.Esp.enemyTags[v.id] = BillboardGui
				end

				if BillboardGui.Adornee ~= PrimaryPart then
					BillboardGui.Adornee = PrimaryPart
				end

				local Info = BillboardGui:FindFirstChild("Info")
				local text = (v3863.Tags and v.boss and "[BOSS] " or "") .. v.name

				if v3863.Health then
					text ..= " | " .. t1._fmt(v.hp) .. "/" .. t1._fmt(v.maxHp)
				end

				if Distance then
					text ..= " | " .. math.floor((Distance.Position - PrimaryPart.Position).Magnitude) .. "m"
				end

				local EspEnemies = v3297("EspEnemies")
				local EspEnemies2 = v3299("EspEnemies")

				if Info.TextColor3 ~= EspEnemies then
					Info.TextColor3 = EspEnemies
				end

				if Info.TextTransparency ~= EspEnemies2 then
					Info.TextTransparency = EspEnemies2
				end

				if Info.Text ~= text then
					Info.Text = text
				end
			end
		end

		for k, enemyTag in pairs(t1.Esp.enemyTags) do
			if not t278[k] then
				enemyTag:Destroy()
				t1.Esp.enemyTags[k] = nil
			end
		end
	end
	t1.Ghost = {
		lifts = setmetatable({}, {
			__mode = "k"
		}),
		tops = setmetatable({}, {
			__mode = "k"
		}),
		mids = setmetatable({}, {
			__mode = "k"
		}),
		orig = setmetatable({}, {
			__mode = "k"
		})
	}

	do
		t1.Ghost.make = function(p722, p723, p724)
			local v3880 = t1.Data.troop(p722)
			local PreviewModel = type(v3880) == "table" and (v3880.PreviewModel or v3880.Model)

			if typeof(PreviewModel) ~= "Instance" or not PreviewModel:IsA("Model") then
				t1.Place.dummy(p722)

				return nil
			end

			local Archivable = PreviewModel.Archivable

			if not Archivable then
				pcall(function()
					PreviewModel.Archivable = true
				end)
			end

			local ok, result = pcall(PreviewModel.Clone, PreviewModel)

			if not Archivable then
				pcall(function()
					PreviewModel.Archivable = false
				end)
			end

			if not ok or typeof(result) ~= "Instance" then
				return nil
			end

			PreviewModel = result
			PreviewModel.Name = "BarrageToiletTowerDefenseGhost"

			local orig = t1.Ghost.orig

			for _, descendant in ipairs(PreviewModel:GetDescendants()) do
				if not (descendant:IsA("LuaSourceContainer") or descendant:IsA("Sound")) then
					if not (descendant:IsA("ParticleEmitter") or descendant:IsA("Trail") or descendant:IsA("Beam") or descendant:IsA("Light") or descendant:IsA("Fire") or descendant:IsA("Smoke") or descendant:IsA("Sparkles") or descendant:IsA("BillboardGui") or descendant:IsA("ProximityPrompt") or descendant:IsA("Highlight")) then
						if descendant:IsA("BasePart") then
							descendant.Anchored = true
							descendant.CanCollide = false
							descendant.CanTouch = false
							descendant.CanQuery = false
							descendant.CastShadow = false
							orig[descendant] = descendant.Name == "_hitbox" and 1 or descendant.Transparency
						elseif descendant:IsA("Decal") or descendant:IsA("Texture") then
							orig[descendant] = descendant.Transparency
						elseif descendant:IsA("Humanoid") then
							descendant.DisplayDistanceType = Enum.HumanoidDisplayDistanceType.None
							descendant.HealthDisplayType = Enum.HumanoidHealthDisplayType.AlwaysOff
						end

						continue
					end
				end

				pcall(descendant.Destroy, descendant)
			end

			t1.Ghost.fade(PreviewModel, p724 or 0.5)

			local pivot = PreviewModel:GetPivot()
			local v3889
			local v3890

			for _, descendant in ipairs(PreviewModel:GetDescendants()) do
				local v3893 = orig[descendant]

				if v3893 then
					if v3893 < 1 and descendant:IsA("BasePart") then
						local CFrame_ = descendant.CFrame
						local v3895 = descendant.Size / 2
						local RightVector = CFrame_.RightVector
						local UpVector = CFrame_.UpVector
						local LookVector = CFrame_.LookVector
						local vector3 = Vector3.new(math.abs(RightVector.X) * v3895.X + math.abs(UpVector.X) * v3895.Y + math.abs(LookVector.X) * v3895.Z, math.abs(RightVector.Y) * v3895.X + math.abs(UpVector.Y) * v3895.Y + math.abs(LookVector.Y) * v3895.Z, math.abs(RightVector.Z) * v3895.X + math.abs(UpVector.Z) * v3895.Y + math.abs(LookVector.Z) * v3895.Z)

						v3889 = v3889 and v3889:Min(CFrame_.Position - vector3) or CFrame_.Position - vector3
						v3890 = v3890 and v3890:Max(CFrame_.Position + vector3) or CFrame_.Position + vector3
					end
				end
			end

			if not v3889 then
				local ok2, result2, result3 = pcall(PreviewModel.GetBoundingBox, PreviewModel)

				if ok2 then
					v3889 = result2.Position - result3 / 2
					v3890 = result2.Position + result3 / 2
				end
			end

			if v3889 then
				t1.Ghost.lifts[PreviewModel] = pivot.Y - v3889.Y
				t1.Ghost.tops[PreviewModel] = v3890.Y - pivot.Y

				local v3903 = pivot:PointToObjectSpace((v3889 + v3890) / 2)

				t1.Ghost.mids[PreviewModel] = Vector3.new(v3903.X, 0, v3903.Z)
			else
				t1.Ghost.lifts[PreviewModel] = 0
			end

			return PreviewModel
		end
	end

	t1.Ghost.fade = function(p725, p726)
		local orig = t1.Ghost.orig

		for _, descendant in ipairs(p725:GetDescendants()) do
			local v3907 = orig[descendant]

			if v3907 then
				descendant.Transparency = 1 - (1 - v3907) * (1 - p726)
			end
		end
	end
	t1.Ghost.outline = function(p727, p728)
		local BarrageOutline = p727:FindFirstChild("BarrageOutline")

		if not BarrageOutline then
			BarrageOutline = Instance.new("Highlight")
			BarrageOutline.Name = "BarrageOutline"
			BarrageOutline.FillTransparency = 1
			BarrageOutline.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
			BarrageOutline.Adornee = p727
			BarrageOutline.Parent = p727
		end

		BarrageOutline.OutlineColor = p728
		BarrageOutline.FillColor = p728

		return BarrageOutline
	end

	do
		t1.Ghost.put = function(p729, p730, p731)
			local n89 = 0
			local v3910 = p730 + Vector3.new(n89, t1.Ghost.lifts[p729] or 0, 0)

			p729:PivotTo(CFrame.lookAt(v3910, v3910 + t1.Place.look(p731), Vector3.yAxis))
		end
	end

	t1.Ghost.folder = function()
		local _folder = t1.Ghost._folder

		if _folder and _folder.Parent then
			return _folder
		end

		local Folder = Instance.new("Folder")

		Folder.Name = "BarrageToiletTowerDefenseGhosts"
		Folder.Parent = workspace
		t1.Ghost._folder = Folder

		return Folder
	end
	t1.Ghost.tag = function(p732, p733)
		local Part = Instance.new("Part")

		Part.Name = p732
		Part.Anchored = true
		Part.CanCollide = false
		Part.CanTouch = false
		Part.CanQuery = false
		Part.CastShadow = false
		Part.Transparency = 1
		Part.Size = Vector3.new(0.05, 0.05, 0.05)

		local BillboardGui = Instance.new("BillboardGui")

		BillboardGui.Name = "Info"
		BillboardGui.Size = p733
		BillboardGui.SizeOffset = Vector2.new(0, 0.5)
		BillboardGui.AlwaysOnTop = true
		BillboardGui.LightInfluence = 0
		BillboardGui.Adornee = Part

		local TextLabel = Instance.new("TextLabel")

		TextLabel.Name = "Info"
		TextLabel.Size = UDim2.fromScale(1, 1)
		TextLabel.BackgroundTransparency = 1
		TextLabel.TextColor3 = Color3.new(1, 1, 1)
		TextLabel.TextXAlignment = Enum.TextXAlignment.Center
		TextLabel.Font = Enum.Font.GothamBold
		TextLabel.TextScaled = true
		TextLabel.TextStrokeTransparency = 0.4
		t1.Esp.cap(TextLabel).Parent = BillboardGui
		BillboardGui.Parent = Part

		return Part, TextLabel
	end
	t1.Ghost.tagAt = function(p734, p735, p736)
		local vector3
		local cFrameNew, v3918

		if p735 and t1.Ghost.tops[p735] then
			local pivot = p735:GetPivot()
			local v3920 = pivot:PointToWorldSpace(t1.Ghost.mids[p735] or Vector3.zero)

			vector3 = Vector3.new(v3920.X, pivot.Y + t1.Ghost.tops[p735] + 0.8, v3920.Z)
			cFrameNew = CFrame.new
			v3918 = vector3 or p736 + Vector3.new(0, 3, 0)
		elseif p735 then
			local ok, result, result2 = pcall(p735.GetBoundingBox, p735)

			if ok then
				vector3 = Vector3.new(result.X, result.Y + result2.Y / 2 + 0.8, result.Z)
			end

			cFrameNew = CFrame.new
			v3918 = vector3 or p736 + Vector3.new(0, 3, 0)
		else
			cFrameNew = CFrame.new
			v3918 = vector3 or p736 + Vector3.new(0, 3, 0)
		end

		p734.CFrame = cFrameNew(v3918)
	end
	t1.Plan.alpha = function()
		return math.clamp(t1._n(t15.SmartDeployPreviewTransparency, 50), 0, 90) / 100
	end
	t1.Plan.faded = setmetatable({}, {
		__mode = "k"
	})
	t1.Plan.fade = function()
		local model = t1.Plan.shown and t1.Plan.shown.model

		if not model then
			return
		end

		local v3925 = t1.Plan.alpha()

		t1.Ghost.fade(model, v3925)
		t1.Plan.faded[model] = v3925
	end
	t1.Plan.text = function(p737, p738)
		return tostring(p737.tag or p737.name or "Unit") .. (p738 and p738 ~= "" and "\n" .. p738 or "")
	end
	t1.Plan.label = function(p739, p740)
		local Plan = t1.Plan

		if not Plan.anchor or not Plan.anchor.Parent then
			local BarrageToiletTowerDefenseNextTag, v3928 = t1.Ghost.tag("BarrageToiletTowerDefenseNextTag", t1.Esp.TAG.next)

			Plan.anchor = BarrageToiletTowerDefenseNextTag
			Plan.anchorText = v3928
		end

		t1.Ghost.tagAt(Plan.anchor, p740, p739)
		Plan.anchor.Parent = t1.Ghost.folder()
	end
	t1.Plan.say = function(p741)
		local Plan = t1.Plan
		local anchorText = Plan.anchor and Plan.anchor.Parent and Plan.anchorText

		if anchorText then
			anchorText.Text = p741
			anchorText.TextColor3 = v3297("SmartDeployPreview")
		end
	end

	local function show(p742, p743, p744)
		local Plan = t1.Plan

		Plan.mark = true

		if not t15.SmartDeployPreview or not t1.Running or not p743 or not p743.pos then
			return t1.Plan.hide()
		end

		local shown = Plan.shown

		if not shown or shown.id ~= p742.id or shown.key ~= p743.key then
			if shown and shown.id ~= p742.id then
				t1.Plan.hide()
			end

			local v3934 = Plan.ghosts[p742.id]

			if not v3934 then
				if (Plan.ghostFail[p742.id] or 0) <= os.clock() then
					v3934 = t1.Ghost.make(p742.id, p742.entry, t1.Plan.alpha())

					if v3934 then
						Plan.faded[v3934] = t1.Plan.alpha()

						local n90 = 0

						for _ in pairs(Plan.ghosts) do
							n90 += 1
						end

						if n90 >= 8 then
							for k, ghost in pairs(Plan.ghosts) do
								pcall(ghost.Destroy, ghost)
								Plan.ghosts[k] = nil
							end
						end

						Plan.ghosts[p742.id] = v3934
					else
						Plan.ghostFail[p742.id] = os.clock() + 30
					end
				end
			end

			if not t15.SmartDeployPreview or not t1.Running then
				return t1.Plan.hide()
			end

			if v3934 then
				local v3939 = t1.Plan.alpha()

				if Plan.faded[v3934] ~= v3939 then
					t1.Ghost.fade(v3934, v3939)
					Plan.faded[v3934] = v3939
				end

				t1.Ghost.put(v3934, p743.pos, p743.rot or t1.Place.yaw(p743.pos))
				v3934.Parent = t1.Ghost.folder()
			end

			Plan.shown = {
				id = p742.id,
				key = p743.key,
				model = v3934,
				pos = p743.pos
			}
			t1._wake("status")
		end

		Plan.shown.saving = nil
		Plan.shown.text = t1.Plan.text(p742, p744)
		t1.Plan.extras()
	end

	t1.Plan.show = show
	t1.Plan.cash = function()
		local shown = t1.Plan.shown
		local saving = shown and shown.saving

		if not saving then
			return
		end

		shown.text = t1.Plan.text(saving, "Saving " .. t1._fmt(t1.Match.cash()) .. "/" .. t1._fmt(saving.cost))
		t1.Plan.say(shown.text)
	end
	t1.Plan.extras = function()
		local Plan = t1.Plan
		local shown = Plan.shown

		if not shown then
			return
		end

		local v3944 = t1._set(type(t15.SmartDeployPreviewShow) == "table" and t15.SmartDeployPreviewShow or {})
		local model = shown.model

		if model then
			local BarrageOutline = model:FindFirstChild("BarrageOutline")

			if v3944.Highlight then
				local v3947 = t1.Ghost.outline(model, v3297("SmartDeployPreview"))

				v3947.FillTransparency = 0.75
				v3947.DepthMode = Enum.HighlightDepthMode.Occluded
			elseif BarrageOutline then
				pcall(BarrageOutline.Destroy, BarrageOutline)
			end
		end

		if v3944.Text then
			t1.Plan.label(shown.pos, model)
			t1.Plan.say(shown.text or "")
		elseif Plan.anchor then
			pcall(function()
				Plan.anchor:Destroy()
			end)
			Plan.anchor = nil
			Plan.anchorText = nil
		end
	end

	do
		t1.Plan.hide = function()
			local Plan = t1.Plan

			if Plan.shown and Plan.shown.model then
				Plan.shown.model.Parent = nil
			end

			if Plan.anchor then
				pcall(function()
					Plan.anchor:Destroy()
				end)
			end

			Plan.anchor = nil
			Plan.anchorText = nil

			if Plan.shown then
				t1._wake("status")
			end

			Plan.shown = nil
			Plan._prevKey = nil
		end
	end

	t1.Plan.preview = function(p745, p746)
		if not t15.SmartDeployPreview or not p745 then
			return
		end

		local Plan = t1.Plan
		local v3950 = "Saving " .. t1._fmt(t1.Match.cash()) .. "/" .. t1._fmt(p745.cost)
		local prevKey = tostring(p745.id) .. ":" .. #p746 .. ":" .. t1.Paths.selKey() .. ":" .. t1.Cover.key() .. ":" .. tostring(t15.PlaceMode) .. ":" .. t1.Paths.rev .. ":" .. tostring(t15.GridDesign)

		if Plan._prevKey == prevKey and Plan.shown and Plan.shown.id == p745.id then
			Plan.mark = true
			Plan.shown.text = t1.Plan.text(p745, v3950)
			Plan.shown.saving = p745
			t1.Plan.say(Plan.shown.text)

			return
		end

		local v3952 = t1.Play.spot(p745, p746)

		t1.Plan.previewSpot = v3952 and {
			id = p745.id,
			spot = v3952,
			map = t1.Match.mapId()
		} or nil

		if v3952 then
			t1.Plan.show(p745, v3952, v3950)

			if Plan.shown then
				Plan.shown.saving = p745
			end

			Plan._prevKey = prevKey
		end
	end

	do
		t1._cleanups[#t1._cleanups + 1] = function()
			t1.Plan.hide()

			for k, ghost in pairs(t1.Plan.ghosts) do
				pcall(ghost.Destroy, ghost)
				t1.Plan.ghosts[k] = nil
			end

			if t1.Ghost._folder then
				pcall(function()
					t1.Ghost._folder:Destroy()
				end)
			end

			t1.Ghost._folder = nil
		end
	end

	t1.Pick = {
		slot = nil,
		conns = {},
		owner = {
			text = "[IDLE]"
		},
		textAt = 0,
		history = {}
	}

	do
		t1.Pick.say = function(p747)
			t1.Pick.owner.text = p747
			t1.Pick.textAt = os.clock()
			t1._wake("status")

			local Generation = t1.Generation

			task.delay(6.1, function()
				if t1.Running and Generation == t1.Generation then
					t1._wake("status")
				end
			end)
		end
	end

	t1.Pick.cancel = function()
		t1._drop(t1.Pick.conns)
		t1.Pick.slot = nil
		pcall(t1.Pick.ghostSync)
		t1._wake("status")
	end
	t1.Pick.positions = function(p748, p749)
		if type(t15.Positions) ~= "table" then
			t15.Positions = {}
		end

		local v3956 = p748 or t1.Match.mapId()

		if not v3956 then
			return nil
		end

		local v3957 = t15.Positions[v3956]

		if type(v3957) ~= "table" and p749 then
			v3957 = {}
			t15.Positions[v3956] = v3957
		end

		return v3957
	end
	t1.Pick.unit = function(p750)
		for _, v in ipairs(t1.Match.slots()) do
			if v.slot == p750 then
				return v.id
			end
		end

		return nil
	end
	t1.Pick.count = function(p751)
		local v3960 = t1.Pick.unit(p751)
		local v3961 = t1.Pick.positions()
		local v3962 = v3961 and v3960 and v3961[v3960]

		return type(v3962) == "table" and #v3962 or 0
	end
	t1.Pick.label = function(p752)
		for _, v in ipairs(t1.Match.slots()) do
			if v.slot == p752 and v.name then
				return v.name
			end
		end

		return "Slot " .. tostring(p752)
	end
	t1.Pick.spotFor = function(p753, p754)
		local raycastParams = RaycastParams.new()

		raycastParams.FilterType = Enum.RaycastFilterType.Exclude

		local filterDescendantsInstances = {}

		if LocalPlayer.Character then
			filterDescendantsInstances[#filterDescendantsInstances + 1] = LocalPlayer.Character
		end

		if t1.Esp.folder then
			filterDescendantsInstances[#filterDescendantsInstances + 1] = t1.Esp.folder
		end

		if t1.Pick.markerFolder then
			filterDescendantsInstances[#filterDescendantsInstances + 1] = t1.Pick.markerFolder
		end

		if t1.Pick.ghost then
			filterDescendantsInstances[#filterDescendantsInstances + 1] = t1.Pick.ghost
		end

		if t1.Ghost._folder then
			filterDescendantsInstances[#filterDescendantsInstances + 1] = t1.Ghost._folder
		end

		if t15.DeleteMap == true then
			local ipairs_ = ipairs
			local mapList = t1.Vis.mapList or {}

			for _, v in ipairs_(mapList) do
				filterDescendantsInstances[#filterDescendantsInstances + 1] = v
			end
		end

		raycastParams.FilterDescendantsInstances = filterDescendantsInstances

		local hit = workspace:Raycast(p754.Origin, p754.Direction * 2000, raycastParams)

		if not hit then
			return nil, "Not A Surface"
		end

		local v3972 = t1.Pick.unit(p753)
		local v3973 = t1.Place.ground(hit.Position.X, hit.Position.Z, v3972)

		if v3973 and (not v3972 or t1.Place.valid(v3973, v3972)) then
			return v3973
		end

		return nil, "Not A Build Spot", hit.Position
	end
	t1.Pick.at = function(p755, p756)
		if t1.Pick.slot ~= p755 then
			return
		end

		if not workspace.CurrentCamera then
			return
		end

		local v3974 = t1.Pick.unit(p755)

		if not v3974 then
			t1.Pick.say("[PICK] Slot " .. p755 .. " | Empty Slot")

			return
		end

		local v3975, v3976 = t1.Pick.spotFor(p755, workspace.CurrentCamera:ScreenPointToRay(p756.X, p756.Y))

		if not v3975 then
			t1.Pick.say("[PICK] " .. t1.Pick.label(p755) .. " | " .. v3976)

			return
		end

		local v3977 = t1.Pick.positions(nil, true)

		v3977[v3974] = type(v3977[v3974]) == "table" and v3977[v3974] or {}
		table.insert(v3977[v3974], {
			math.floor(v3975.X * 100 + 0.5) / 100,
			math.floor(v3975.Y * 100 + 0.5) / 100,
			math.floor(v3975.Z * 100 + 0.5) / 100,
			t1.Place.yaw(v3975)
		})
		table.insert(t1.Pick.history, {
			map = t1.Match.mapId(),
			id = v3974,
			name = t1.Pick.label(p755)
		})
		t1._saveSoon()

		local v3978 = t15.PickSpots == "Many"

		t1.Pick.say("[SAVED] " .. t1.Pick.label(p755) .. " | Spot " .. #v3977[v3974] .. (v3978 and " | Next Spot" or ""))

		if v3978 then
			t1.Pick.arm(p755)
		else
			t1.Pick.cancel()
		end

		t1.Pick.onSaved()
		t1._wake("esp")
		t1._wake("play")
	end
	t1.Pick.arm = function(p757)
		local token = {}

		t1.Pick.token = token
		task.delay(20, function()
			if t1.Pick.token == token and t1.Pick.slot == p757 then
				t1.Pick.say("[IDLE]")
				t1.Pick.cancel()
			end
		end)
	end
	t1.Pick.start = function(p758)
		if t1.Pick.slot == p758 then
			t1.Pick.cancel()
			t1.Pick.say("[CANCELLED] " .. t1.Pick.label(p758))

			return "cancelled"
		end

		t1.Pick.cancel()

		if t1.Ctx.place() ~= "MATCH" or not t1.Match.mapId() then
			t1.Pick.say("[WAITING] Awaiting Match")

			return
		end

		t1.Pick.slot = p758
		t1.Pick.say("[PICK] " .. t1.Pick.label(p758) .. " | " .. (UserInputService.TouchEnabled and "Tap A Spot" or "Click A Spot"))
		t1.Pick.arm(p758)
		t1._conn(UserInputService.InputBegan, function(p759, p760)
			if p760 or p759.UserInputType ~= Enum.UserInputType.MouseButton1 then
				return
			end

			t1.Pick.at(p758, p759.Position)
		end, t1.Pick.conns)
		t1._conn(UserInputService.TouchTapInWorld, function(p761, p762)
			if not p762 then
				t1.Pick.at(p758, p761)
			end
		end, t1.Pick.conns)
		t1.Pick.ghostSync()

		if workspace.CurrentCamera and UserInputService.MouseEnabled then
			local function v3980()
				local mouseLocation = UserInputService:GetMouseLocation()

				t1.Pick.hover(workspace.CurrentCamera:ViewportPointToRay(mouseLocation.X, mouseLocation.Y))
			end

			t1._conn(UserInputService.InputChanged, function(p763)
				if p763.UserInputType == Enum.UserInputType.MouseMovement then
					v3980()
				end
			end, t1.Pick.conns)
			t1._conn(workspace.CurrentCamera:GetPropertyChangedSignal("CFrame"), v3980, t1.Pick.conns)
			v3980()
		end

		return "picking"
	end

	do
		t1.Pick.clear = function(p764)
			local v3982 = t1.Pick.unit(p764)
			local v3983 = t1.Pick.positions()

			if v3983 and v3982 then
				v3983[v3982] = nil
			end

			t1._saveSoon()
			t1.Pick.say("[CLEARED] " .. t1.Pick.label(p764))
			t1.Pick.onSaved()
			t1._wake("play")
		end
	end

	t1.Pick.undo = function()
		while true do
			if #t1.Pick.history > 0 then
				local v3984 = table.remove(t1.Pick.history)
				local v3985 = t1.Pick.positions(v3984.map)
				local v3986 = v3985 and v3985[v3984.id]

				if type(v3986) ~= "table" or not (#v3986 > 0) then
					continue
				end

				table.remove(v3986)

				if #v3986 == 0 then
					v3985[v3984.id] = nil
				end

				t1._saveSoon()
				t1.Pick.say("[UNDONE] " .. v3984.name .. " | Spot " .. #v3986 + 1)
				t1.Pick.onSaved()
				t1._wake("esp")
				t1._wake("play")

				return
			end

			break
		end

		t1.Pick.say("[IDLE] Undo | No Spot Set This Session")
	end

	do
		local function markers()
			pcall(t1.Pick.ghostSync)

			if t1.Pick.markerFolder then
				pcall(function()
					t1.Pick.markerFolder:Destroy()
				end)
			end

			t1.Pick.markerFolder = nil

			if not t1.Running or not t15.PlacementPreview or t1.Ctx.place() ~= "MATCH" then
				return
			end

			local v3988 = t1.Pick.positions()

			if type(v3988) ~= "table" or next(v3988) == nil then
				return
			end

			local Folder = Instance.new("Folder")

			Folder.Name = "BarrageToiletTowerDefensePositions"

			for k, v in pairs(v3988) do
				local ipairs_ = ipairs
				local v3993 = type(v) == "table" and v or {}

				for k2, v2 in ipairs_(v3993) do
					local Part = Instance.new("Part")

					Part.Anchored = true
					Part.CanCollide = false
					Part.CanTouch = false
					Part.CanQuery = false
					Part.CastShadow = false
					Part.Shape = Enum.PartType.Cylinder
					Part.Material = Enum.Material.Neon
					Part.Color = v3297("PlacementPreview")
					Part.Transparency = v3299("PlacementPreview")

					local v3997 = math.clamp(t1._n(t15.PlacementMarkerSize, 3), 1, 8)

					Part.Size = Vector3.new(0.2, v3997, v3997)
					Part.CFrame = CFrame.new(t1._n(v2[1]), t1._n(v2[2]) + 0.1, t1._n(v2[3])) * CFrame.Angles(0, 0, 1.5707963267948966)

					if t15.PlacementLabels ~= false then
						local Tag, v3999 = t1.Ghost.tag("Tag", t1.Esp.TAG.marker)

						v3999.Text = t1.Data.name(k) .. " #" .. k2
						t1.Ghost.tagAt(Tag, nil, Vector3.new(t1._n(v2[1]), t1._n(v2[2]), t1._n(v2[3])))
						Tag.Parent = Folder
					end

					Part.Parent = Folder
				end
			end

			Folder.Parent = workspace
			t1.Pick.markerFolder = Folder
		end

		t1.Pick.markers = markers
	end

	t1.Pick.ghostSync = function()
		local v4000 = t1.Running and t1.Pick.slot ~= nil and t15.PlacementPreview and t1.Ctx.place() == "MATCH"

		if not v4000 then
			if t1.Pick.ghost then
				pcall(function()
					t1.Pick.ghost:Destroy()
				end)
			end

			local Pick = t1.Pick
			local Pick2 = t1.Pick
			local Pick3 = t1.Pick
			local Pick4 = t1.Pick
			local Pick5 = t1.Pick

			t1.Pick.ghost = nil
			Pick.ghostBB = nil
			Pick2.ghostLabel = nil
			Pick3.ghostModel = nil
			Pick4.ghostToken = nil
			Pick5.ghostTag = nil

			return
		end

		if t1.Pick.ghost and t1.Pick.ghost.Parent then
			return
		end

		local Part = Instance.new("Part")

		Part.Name = "BarrageToiletTowerDefensePick"
		Part.Anchored = true
		Part.CanCollide = false
		Part.CanTouch = false
		Part.CanQuery = false
		Part.CastShadow = false
		Part.Shape = Enum.PartType.Cylinder
		Part.Material = Enum.Material.Neon
		Part.Size = Vector3.new(0.2, 3, 3)
		Part.Transparency = 1

		local Tag, v4008 = t1.Ghost.tag("Tag", t1.Esp.TAG.cursor)
		local Info = Tag.Info

		Info.Enabled = false
		Tag.Parent = Part
		Part.Parent = workspace

		local Pick = t1.Pick
		local Pick2 = t1.Pick
		local Pick3 = t1.Pick

		t1.Pick.ghost = Part
		Pick.ghostBB = Info
		Pick2.ghostLabel = v4008
		Pick3.ghostTag = Tag

		local slot = t1.Pick.slot
		local ghostToken = {}

		t1.Pick.ghostToken = ghostToken
		task.spawn(function()
			local v4015

			for _, v in ipairs(t1.Match.slots()) do
				if v.slot == slot then
					v4015 = v
				end
			end

			local v4018 = v4015 and t1.Ghost.make(v4015.id, v4015.entry)

			if not v4018 then
				return
			end

			if t1.Pick.ghostToken ~= ghostToken or t1.Pick.ghost ~= Part or not Part.Parent then
				v4018:Destroy()

				return
			end

			t1.Ghost.outline(v4018, v3297("PlacementGhost"))
			t1.Pick.ghostModel = v4018

			if t1.Pick.lastRay then
				t1.Pick.hover(t1.Pick.lastRay)
			end
		end)
	end

	do
		t1.Pick.hover = function(p765)
			local ghost = t1.Pick.ghost

			if not ghost or not t1.Pick.slot then
				return
			end

			t1.Pick.lastRay = p765

			local v4020, _, v4022 = t1.Pick.spotFor(t1.Pick.slot, p765)
			local v4023 = v4020 or v4022
			local ghostModel = t1.Pick.ghostModel

			if not v4023 then
				ghost.Transparency = 1
				t1.Pick.ghostBB.Enabled = false

				if ghostModel then
					ghostModel.Parent = nil
				end

				return
			end

			ghost.CFrame = CFrame.new(v4023 + Vector3.new(0, 0.1, 0)) * CFrame.Angles(0, 0, 1.5707963267948966)

			local PlacementGhost = v4020 and v3297("PlacementGhost") or Color3.fromRGB(255, 70, 70)

			ghost.Color = PlacementGhost

			if ghostModel then
				ghost.Transparency = 1
				t1.Ghost.put(ghostModel, v4023, t1.Place.yaw(v4023))
				t1.Ghost.outline(ghostModel, PlacementGhost).FillTransparency = v4020 and 1 or 0.6
				ghostModel.Parent = ghost
			else
				ghost.Transparency = v3299("PlacementPreview")
			end

			t1.Ghost.tagAt(t1.Pick.ghostTag, ghostModel, v4023)
			t1.Pick.ghostLabel.Text = "[PREVIEW] " .. t1.Pick.label(t1.Pick.slot)
			t1.Pick.ghostBB.Enabled = true
		end
	end

	do
		t1.Pick.migrate = function()
			local v4026 = t1.Match.level()
			local v4027 = t1.Match.mapKey(v4026)

			if not v4027 or t1.Pick._migrated == v4027 then
				return
			end

			t1.Pick._migrated = v4027

			if type(t15.Positions) ~= "table" then
				return
			end

			local SharedData = t1.mod("SharedData")
			local MapDatas = type(SharedData) == "table" and type(SharedData.MapDatas) == "table" and SharedData.MapDatas or {}
			local t279 = {}

			local function v4031(p766)
				local v4032 = p766 ~= nil and tostring(p766) or nil

				if v4032 and v4032 ~= v4027 and not table.find(t279, v4032) then
					t279[#t279 + 1] = v4032
				end
			end

			if v4026.id and MapDatas[v4026.id] == nil then
				v4031(v4026.id)
			end

			if v4026.map and v4026._override_map == nil then
				v4031(v4026.map)
			end

			for k, MapData in pairs(MapDatas) do
				if type(MapData) == "table" and MapData._use_map_folder ~= nil and tostring(MapData._use_map_folder) == v4027 then
					v4031(k)
				end
			end

			table.sort(t279)

			local n91 = 0

			for _, v in ipairs(t279) do
				local v4038 = t15.Positions[v]

				if type(v4038) == "table" then
					for k, v2 in pairs(v4038) do
						if type(v2) ~= "table" or #v2 == 0 then
							v4038[k] = nil
						else
							local v4041 = t15.Positions[v4027]

							if type(v4041) ~= "table" then
								v4041 = {}
								t15.Positions[v4027] = v4041
							end

							if type(v4041[k]) ~= "table" or #v4041[k] == 0 then
								v4041[k] = v2
								v4038[k] = nil
								n91 += 1
							end
						end
					end

					if next(v4038) == nil then
						t15.Positions[v] = nil
					end
				end
			end

			if n91 > 0 then
				t1._saveSoon()
			end
		end
	end

	t1.Pick.onSaved = function()
		pcall(t1.Pick.migrate)
		pcall(t1.Pick.markers)

		if t1.Pick.refreshMaps then
			pcall(t1.Pick.refreshMaps)
		end

		t1._wake("status")
	end
	t1._wakeHandlers.markers = function()
		pcall(t1.Pick.markers)
	end

	do
		t1._cleanups[#t1._cleanups + 1] = function()
			if t1.Pick.markerFolder then
				pcall(function()
					t1.Pick.markerFolder:Destroy()
				end)
			end

			if t1.Pick.ghost then
				pcall(function()
					t1.Pick.ghost:Destroy()
				end)
			end
		end
	end

	local function v4042(p767, p768)
		for _, v in ipairs(p767) do
			if p768 then
				t1._wakeThrottled(v, p768)
			else
				t1._wake(v)
			end
		end
	end

	do
		local t280 = {
			"play",
			"assist",
			"upgrade",
			"target",
			"ability",
			"sell",
			"skip",
			"matchend",
			"macro",
			"diffvote",
			"leave",
			"roll",
			"mapturkeys",
			"gifts",
			"mspeed"
		}

		t1.Match.roundEnded = false

		local function v4046()
			if not t1.Match.roundEnded then
				return
			end

			t1.Match.roundEnded = false
			t1.Match.roundId += 1
			t1.G.result = nil

			local End = t1.End

			t1.End.tries = 0
			End.key = nil

			local Skip = t1.Skip

			t1.Skip.wave = nil
			Skip.open = false
			pcall(t1.Play.resetCaps)
			table.clear(t1.Place.refused)
			table.clear(t1.Play.fails)
			table.clear(t1.Target.asked)
			table.clear(t1.Target.pend)
			table.clear(t1.Target.slotWhy)
			table.clear(t1.Target.cover)
			t1.Match.dirty()

			if t1.Match._mapSeen ~= nil and t1.Match.mapId() ~= t1.Match._mapSeen then
				t1._wake("mapChanged")
			end

			v4042(t280)
			t1._wake("esp")
			t1._wakeThrottled("status", 0.25)
		end

		t1._wakeHandlers.mapChanged = function()
			t1.Match._mapSeen = t1.Match.mapId()
			pcall(t1.Pick.migrate)
			t1.Paths.reset()
			pcall(t1.Play.resetCaps)
			task.delay(1, function()
				if not t1.Running then
					return
				end

				t1.Pick.onSaved()
				t1._wakeAll()
			end)
		end
		t1._wakeHandlers.macroDiff = function()
			pcall(t1.Macro.diff)
		end
		t1._wakeHandlers.traffic = function()
			pcall(t1.Paths.watch)
		end

		local function v4049()
			t1.Match.dirty()
			v4042({
				"play",
				"upgrade",
				"target",
				"ability",
				"sell",
				"macro"
			}, 0.2)

			if t1.Macro.recording then
				t1._wakeThrottled("macroDiff", 0.3)
			end

			if t15.EspRanges or t15.EspSpots then
				t1._wakeThrottled("espTowers", 0.5)
			end

			t1._wakeThrottled("status", 0.3)
		end
		local function v4050()
			t1.Match._enemies = nil
			v4042({
				"skip",
				"ability",
				"target",
				"sell",
				"speed"
			}, 0.3)
			t1._wakeThrottled("traffic", 1)
		end
		local function v4051()
			v4042({
				"play",
				"upgrade",
				"assist",
				"macro"
			}, 0.15)

			if t1.Plan.shown then
				pcall(t1.Plan.cash)
			end
		end

		t1.Net.on("ShowMatchFinishStat", function(p769, p770, p771, p772, p773)
			t1.G.result = {
				victory = p772 == true or p772 == "Win",
				map = p769,
				rewards = type(p771) == "table" and p771 or nil,
				mode = p773,
				at = os.clock()
			}
			t1.Match.roundEnded = true

			if t1.Macro.recording then
				pcall(t1.Macro.stopRecording)
			end

			t1.End.tries = 0
			t1._wake("matchend")
			t1._wake("leave")
			t1._wakeThrottled("status", 0.25)
		end)
		t1.Match.replayVoters = 0
		t1.Net.on("QueueChanged", function(p774, p775, p776)
			t1.Match.replayVoters = type(p776) == "table" and #p776 or 0
			t1._wake("matchend")
		end)

		local t281 = {}

		local function v4053(...)
			return t1.Match.node(...)
		end
		local function v4054(p777, p778, p779)
			if not p777 then
				return
			end

			t1._conn(p777.Changed, function()
				if p779 then
					p779()
				end

				v4042(p778)
				t1._wakeThrottled("status", 0.25)
			end, t281)
		end

		t1.Match.bind = function()
			t1._drop(t281)

			if t1.Ctx.place() ~= "MATCH" then
				return
			end

			local CurrentWave = v4053("CurrentWave")
			local Voting = v4053("Voting")
			local u4057 = CurrentWave and tonumber(CurrentWave.Value) or 0

			v4054(CurrentWave, {
				"play",
				"upgrade",
				"ability",
				"skip",
				"sell",
				"leave",
				"macro",
				"roll",
				"hookwave"
			}, function()
				local v4058 = tonumber(CurrentWave.Value) or 0

				t1.Match.waveAt = os.clock()

				if v4058 < u4057 and t1.Match.roundEnded then
					v4046()
				end

				u4057 = v4058
			end)
			v4054(Voting, {
				"diffvote",
				"play"
			}, function()
				if (tonumber(Voting.Value) or 0) > 0 and t1.Match.roundEnded then
					v4046()
				end
			end)
			v4054(v4053("Skip", "CanSkip"), { "skip" })
			v4054(v4053("Skip", "VotedPlayers"), { "skip" })
			v4054(v4053("MapId"), {}, function()
				t1._wake("mapChanged")
			end)

			local leaderstats = LocalPlayer:FindFirstChild("leaderstats")
			local Money = leaderstats and leaderstats:FindFirstChild("Money")

			if leaderstats and not Money then
				t1._conn(leaderstats.ChildAdded, t1.Match.late, t281)
			end

			local MatchData = ReplicatedStorage:FindFirstChild("MatchData")

			if MatchData then
				t1._conn(MatchData.ChildAdded, t1.Match.late, t281)
			end

			if Money then
				t1._conn(Money.Changed, v4051, t281)
			end

			for _, v in ipairs({
				"Troops",
				"StunnedTroops"
			}) do
				local v4064 = workspace:FindFirstChild(v)

				if v4064 then
					t1._conn(v4064.ChildAdded, function()
						task.defer(function()
							if t1.Running then
								v4049()
							end
						end)
					end, t281)
					t1._conn(v4064.ChildRemoved, function(p780)
						local v4065 = t1._ids[p780]

						if v4065 and t1.Match.byHash[v4065] == p780 then
							pcall(t1.Play.resetCaps)
						end

						v4049()
					end, t281)
				end
			end

			local Attackers = workspace:FindFirstChild("Attackers")

			if Attackers then
				t1._conn(Attackers.ChildAdded, v4050, t281)
				t1._conn(Attackers.ChildRemoved, v4050, t281)
			end

			t1._conn(LocalPlayer:GetAttributeChangedSignal("MAX_PLACEMENT_SLOTS"), function()
				v4042({
					"play",
					"assist"
				})
			end, t281)
		end

		local t282 = {
			IsLobby = true,
			NewWorlds = true,
			MatchData = true,
			CurrentWave = true,
			Voting = true,
			Skip = true,
			leaderstats = true,
			Money = true,
			Troops = true,
			StunnedTroops = true,
			Attackers = true,
			Route = true
		}
		local u4068 = false

		t1.Match.late = function(p781)
			if u4068 or not t282[p781.Name] then
				return
			end

			u4068 = true
			task.defer(function()
				u4068 = false

				if not t1.Running then
					return
				end

				pcall(t1.Match.bind)
				t1._wakeAll()
			end)
		end
		t1._conn(ReplicatedStorage.ChildAdded, t1.Match.late)
		t1._conn(workspace.ChildAdded, t1.Match.late)
		t1._conn(LocalPlayer.ChildAdded, t1.Match.late)
		t1._cleanups[#t1._cleanups + 1] = function()
			t1._drop(t281)
		end
	end

	pcall(t1.Match.bind)

	do
		if t1.Ctx.place() ~= "MATCH" then
			t1._conn(LocalPlayer.OnTeleport, function(p782)
				if p782 ~= Enum.TeleportState.Failed then
					t1.Queue.tpAt = os.clock()
				end

				if p782 == Enum.TeleportState.Failed then
					t1.Queue.state = nil
					t1._wake("queue")
				end
			end)
		end
	end

	t1._conn(LocalPlayer.CharacterAdded, function(p783)
		v4042({
			"queue",
			"turkeys",
			"mapturkeys",
			"gifts",
			"walk",
			"autowalk"
		})
		task.spawn(function()
			p783:WaitForChild("HumanoidRootPart", 15)

			if t1.Running and LocalPlayer.Character == p783 then
				v4042({
					"queue",
					"turkeys",
					"mapturkeys",
					"gifts",
					"walk",
					"autowalk"
				})
			end
		end)
	end)
	t1._conn(UserInputService.InputEnded, function(p784)
		if not t1.Macro.recording then
			return
		end

		local UserInputType = p784.UserInputType

		if UserInputType == Enum.UserInputType.MouseButton1 or UserInputType == Enum.UserInputType.Touch or UserInputType == Enum.UserInputType.Keyboard then
			t1._wakeThrottled("macroDiff", 0.4)
		end
	end)
	t1._lastInput = os.clock()

	do
		local function v4070()
			pcall(function()
				VirtualUser:CaptureController()
				VirtualUser:ClickButton2(Vector2.new())
			end)
			t1._lastInput = os.clock()
		end

		t1._conn(UserInputService.InputBegan, function()
			t1._lastInput = os.clock()
		end)
		t1._conn(LocalPlayer.Idled, function()
			v4070()
		end)
		t1._wakeHandlers.afk = function()
			if os.clock() - t1._lastInput >= 235 then
				v4070()
			end

			t1._alarm("afk", math.max(5, 240 - (os.clock() - t1._lastInput)))
		end
	end

	t1._alarm("afk", 240)
	t1.Play.slotHeader = function(p785, p786)
		for _, v in ipairs(t1.Match.slots()) do
			if v.slot ~= p785 then
				continue
			end

			local v4073 = t1.Data.rarity(v.id)
			local v4074 = v.tag .. " | $" .. t1._fmt(t1.Data.placeCost(v.id)) .. (v4073 ~= "" and " | " .. v4073 or "")

			if p786 and not t1.Play.rarityOk(v.id) then
				v4074 ..= " | [SKIPPED] Rarity"
			end

			return v4074
		end

		return "[NONE] Empty Slot"
	end
	t1.Play.queueText = function()
		if t1.Match.state() == "LOBBY" then
			return "[WAITING] Awaiting Match"
		end

		local t283 = {}

		for _, v in ipairs(t1.Match.towers()) do
			t283[v.id] = (t283[v.id] or 0) + 1
		end

		local t284 = {}

		for _, v in ipairs(t1.Play.order(t1.Match.slots(), t283)) do
			local v4081 = t1.Play.limit(v)
			local v4082 = t283[v.id] or 0
			local v4083 = v4081 == math.huge and "Any" or tostring(v4081)

			t284[#t284 + 1] = #t284 + 1 .. "). " .. v.tag .. " | x" .. v4082 .. "/" .. v4083 .. (v4082 >= v4081 and " [COMPLETED]" or " | $" .. t1._fmt(t1.Data.placeCost(v.id)))
		end

		return #t284 > 0 and table.concat(t284, "\n") or "[WAITING] Awaiting Loadout"
	end

	do
		t1.Upg.queueText = function()
			local plan = t1.Upg.plan or {}
			local planHead = t1.Upg.planHead or t1.Upg.header()

			if #plan == 0 then
				return planHead .. "\n" .. (t1.Upg.planNote or "[WAITING] Awaiting Match")
			end

			local t285 = { planHead }

			for i = 1, math.min(3, #plan) do
				local v4088 = plan[i]
				local v4089 = v4088.group > 0 and (v4088.slot and " | Group " .. v4088.group or " | No Slot") or ""

				t285[#t285 + 1] = i .. "). " .. v4088.tag .. " Lv" .. v4088.t.level + 1 .. " | $" .. t1._fmt(v4088.cost) .. v4089
			end

			return table.concat(t285, "\n")
		end
	end

	t1.Upg.farmText = function()
		t1.Upg._farmBar = nil

		local v4090 = tostring(t15.FarmUpgradeMode or "Payback")
		local v4091 = t1._has(t15.UpgradeActions, "Farms Early")
		local v4092 = t1._has(t15.UpgradeActions, "Skip Late Farm Upgrades")
		local v4093 = select(1, t1.Match.wave()) or 0
		local v4094 = t1._n(t15.SkipLateFarmWaves, 4)
		local v4095 = t15.UpgradePriority == true
		local n92 = 0
		local n93 = 0
		local n94 = 0
		local n95 = 0
		local n96 = 0
		local t286 = {}
		local n97 = 0
		local v4103

		for _, v in ipairs(t1.Match.towers()) do
			local v4106 = t1.Upg.info(v.id, v.level)

			if v4106.role == "Farm" then
				n97 += 1
			end

			if v4106.role == "Farm" and t1.Upg.farmPicked(v.id) then
				n92 += 1
				t286[#t286 + 1] = v.level

				local v4107 = t1.Upg.slotOf(v)
				local v4108 = v4095 and v4107 and t15["SlotUpgPri" .. v4107] or nil
				local v4109 = v4095 and v4107 and t1._n(t15["SlotMaxLevel" .. v4107]) or 0

				if v.level < v4106.max and (not v4103 or v.level < v4103.level) then
					v4103 = v
				end

				if v4106.max <= v.level then
					n93 += 1
				elseif v4108 == "OFF" then
					n94 += 1
				elseif v4109 > 0 and v4109 <= v.level then
					n95 += 1
				elseif t1._backed("upgrade:" .. tostring(v.hash)) then
					n96 += 1
				end
			end
		end

		local t287 = {}
		local plan = t15.AutoUpgrade and t1.Upg.plan or {}
		local v4112
		local v4113

		for i, v in ipairs(plan) do
			if v.role == "Farm" then
				v4112 = i
				v4113 = v

				break
			end
		end

		local v4116 = v4092 and n92 > 0 and t1.Match.wavesLeft() < v4094

		if not t15.AutoUpgrade then
			t287[1] = "[WAITING] Awaiting Upgrade | Auto Upgrade Requirement"
		elseif #t15.UpgradeFarmUnits == 0 then
			t287[1] = "[WAITING] Awaiting Farms | None Picked"
		elseif n92 == 0 then
			t287[1] = n97 > 0 and "[WAITING] Awaiting Farms | No Picked Farm Placed" or "[WAITING] Awaiting Farms"
		elseif v4090 == "Never" then
			t287[1] = "[OFF] Farms Not Upgraded | Farm Upgrade Mode Never"
		elseif v4116 then
			t287[1] = "[PAUSED] Skip Late Farm Upgrades | Last " .. v4094 .. " Waves"
		elseif n93 == n92 then
			t287[1] = "[COMPLETED] Farms Maxed"
		elseif v4113 then
			t287[1] = (v4112 > 1 and "[QUEUED]" or t1.Cash.free(t15.UpgradeReserve) >= v4113.cost and "[ACTIVE]" or "[SAVING]") .. " " .. v4113.tag .. " Lv" .. v4113.t.level + 1
		elseif n94 + n95 + n96 > 0 then
			t287[1] = "[SKIPPED] No Farm To Upgrade"
		else
			t287[1] = "[WAITING] Awaiting Plan"
		end

		if n92 > 0 then
			local v4117, v4118 = t1.Match.wave()

			if v4117 then
				local v4119 = t1.Match.wavesLeft()

				t287[#t287 + 1] = "Wave: " .. v4117 .. (v4118 and v4118 > 0 and v4119 ~= math.huge and "/" .. v4118 .. " | " .. v4119 .. " Left" or "")
			end

			local v4120 = math.max(t1.Cash.free(t15.UpgradeReserve), 0)
			local t = v4113 and v4113.t or v4103
			local cost = v4113 and v4113.cost or v4103 and t1.Upg.cost(v4103)

			if t and cost and cost < math.huge then
				t287[#t287 + 1] = (v4113 and "Upgrading: " or "Held: ") .. t1.Data.tag(t.id) .. " Lv" .. t.level + 1 .. " | $" .. t1._fmt(cost) .. (v4120 < cost and " | Need $" .. t1._fmt(cost - v4120) or "")

				if v4113 then
					t1.Upg._farmBar = {
						v4120 / math.max(cost, 1) * 100,
						t1.Data.tag(t.id) .. " Lv" .. t.level + 1
					}
				end
			end

			t287[#t287 + 1] = "Money: $" .. t1._fmt(v4120) .. (t1._n(t15.UpgradeReserve) > 0 and " | Reserve $" .. t1._fmt(t1._n(t15.UpgradeReserve)) or "")

			if v4113 and v4112 > 1 then
				t287[#t287 + 1] = "Queue: #" .. v4112 .. " | Now " .. plan[1].tag .. " Lv" .. plan[1].t.level + 1
			end

			local lastFarm = t1.Upg.lastFarm

			if lastFarm and lastFarm.round == t1.Match.roundId then
				t287[#t287 + 1] = "Last: " .. lastFarm.tag .. " Lv" .. lastFarm.level .. " | " .. math.floor(os.clock() - lastFarm.at) .. "s Ago"
			end
		end

		if n92 > 0 then
			table.sort(t286)

			local t288 = {}

			for i = 1, math.min(#t286, 4) do
				t288[i] = "Lv" .. t286[i]
			end

			t287[#t287 + 1] = "Farms: " .. n92 .. " | " .. table.concat(t288, " ") .. (#t286 > 4 and " +" .. #t286 - 4 or "") .. (n93 > 0 and " | " .. n93 .. " Maxed" or "")
		end

		local t289 = {}

		if n94 > 0 then
			t289[#t289 + 1] = n94 .. " OFF In Upgrade Priority"
		end

		if n95 > 0 then
			t289[#t289 + 1] = n95 .. " At Max Level"
		end

		if n96 > 0 then
			t289[#t289 + 1] = n96 .. " Backing Off"
		end

		if #t289 > 0 then
			t287[#t287 + 1] = "Skipped: " .. table.concat(t289, " | ")
		end

		if v4091 and n92 > 0 and v4093 <= t1._n(t15.FarmsEarlyWave, 10) then
			t287[#t287 + 1] = "Farms Early: Until Wave " .. t1._n(t15.FarmsEarlyWave, 10)
		end

		return table.concat(t287, "\n")
	end
	t1.Upg.priorityText = function()
		local t290 = {}
		local t291 = {}
		local t292 = {}
		local t293 = {}

		for _, v in ipairs(t1.Match.slots()) do
			local v4133 = t15["SlotUpgPri" .. v.slot]
			local tag = v.tag

			if t1.Play.rarityOk(v.id) then
				if v4133 == "OFF" then
					t292[#t292 + 1] = tag
				else
					local slot = tonumber(v4133) or v.slot

					if not t290[slot] then
						t290[slot] = {}
						t291[#t291 + 1] = slot
					end

					table.insert(t290[slot], tag)
				end
			else
				t293[#t293 + 1] = v.tag
			end
		end

		if #t291 == 0 and #t292 == 0 and #t293 == 0 then
			return "[WAITING] Awaiting Loadout"
		end

		table.sort(t291)

		local t294 = {
			t15.AutoUpgrade and "[ACTIVE] Upgrade Groups" or "[WAITING] Awaiting Upgrade | Auto Upgrade Requirement",
			"Timing: " .. t1.Play.timingText()
		}

		for _, v in ipairs(t291) do
			t294[#t294 + 1] = "Group " .. v .. ": " .. table.concat(t290[v], ", ")
		end

		t294[#t294 + 1] = "OFF: " .. (#t292 > 0 and table.concat(t292, ", ") or "None")

		if #t293 > 0 then
			t294[#t294 + 1] = "[SKIPPED] Rarity: " .. t1.Play.names(t293)
		end

		return table.concat(t294, "\n")
	end
	t1.Upg.limitText = function(p787)
		local v4139 = t1.Play.slotHeader(p787)
		local id

		for _, v in ipairs(t1.Match.slots()) do
			if v.slot == p787 then
				id = v.id
			end
		end

		if not id then
			return v4139
		end

		local v4143 = t1._n(t15["SlotMaxLevel" .. p787])
		local v4144 = t1.Data.maxLevel(id)
		local v4145 = t15["SlotUpgPri" .. p787]
		local v4146 = not t1.Play.rarityOk(id) and "[SKIPPED] Rarity" or v4145 == "OFF" and "OFF"

		if not v4146 then
			v4146 = "Group " .. (tonumber(v4145) or p787)
		end

		return v4139 .. "\n[LIMIT] Level " .. (v4143 > 0 and math.min(v4143, v4144) or v4144) .. "/" .. v4144 .. " | " .. v4146
	end
	t1.Play.priorityText = function()
		local v4147 = t15.CustomPriority == true
		local t295 = {}

		for _, v in ipairs(t1.Match.slots()) do
			t295[#t295 + 1] = v
		end

		table.sort(t295, function(p788, p789)
			if v4147 then
				local v4151 = t1.Play.priority(p788.slot)
				local v4152 = t1.Play.priority(p789.slot)

				if v4151 ~= v4152 then
					return v4151 < v4152
				end
			end

			return p788.slot < p789.slot
		end)

		local t296 = {}
		local n98 = 0

		for _, v in ipairs(t295) do
			local v4157

			if t1.Play.rarityOk(v.id) then
				local v4158 = t1.Play.limit(v)
				local v4159 = v4147 and t15["SlotPri" .. v.slot] == "EXCLUDE" and " | [EXCLUDED]"

				if not v4159 then
					v4159 = " | Limit " .. (v4158 == math.huge and "Any" or v4158)
				end

				v4157 = v4159
			else
				v4157 = " | [SKIPPED] Rarity"
				n98 += 1
			end

			t296[#t296 + 1] = #t296 + 1 .. "). " .. v.tag .. v4157
		end

		if #t296 == 0 then
			return "[WAITING] Awaiting Loadout"
		end

		if t15.AutoUpgrade then
			t296[#t296 + 1] = "Upgrades: " .. t1.Play.timingText()
		end

		if t1.Play.rarityActive() then
			table.insert(t296, 1, "[FILTER] Rarity | " .. t1.Play.names(t15.DeployRarities) .. " | " .. n98 .. " Skipped")
		elseif #t15.DeployRarities == 0 then
			t296[#t296 + 1] = "(No Rarity Picked = All)"
		end

		return table.concat(t296, "\n")
	end
	t1.Pick.slotText = function(p790)
		local v4160 = t1.Play.slotHeader(p790)

		if t1.Pick.slot == p790 then
			return "[PICK] Slot " .. p790 .. " | " .. (UserInputService.TouchEnabled and "Tap" or "Click") .. " A Spot"
		end

		if t1.Ctx.place() ~= "MATCH" then
			return v4160
		end

		local v4161 = t1.Pick.count(p790)

		if v4161 == 0 then
			return v4160 .. "\n[NONE] Awaiting Spots"
		end

		return v4160 .. "\n[SAVED] " .. v4161 .. " Spots | " .. t1.Match.mapName()
	end
	v31()
	t15.MacroRecord = false

	do
		t1.Hook = {
			owner = {
				text = "[IDLE]"
			},
			queue = {},
			sentAt = {},
			lastBy = {},
			countBy = {},
			nextAt = 0,
			fails = 0,
			sent = 0,
			recordFile = "barrage_toilettowerdefense_record.json",
			game = "Toilet Tower Defense",
			accent = 14433340,
			groups = {
				Connected = "main",
				["Match Finished"] = "match",
				["Session Summary"] = "match",
				Disconnected = "match",
				["Wave Reached"] = "wave",
				["Unit Summoned"] = "summon",
				["Crate Drop"] = "drop",
				["Item Drop"] = "drop"
			},
			hosts = {
				["discord.com"] = true,
				["discordapp.com"] = true,
				["ptb.discord.com"] = true,
				["canary.discord.com"] = true
			}
		}
		t1._allWorkers[#t1._allWorkers + 1] = "webhook"
		t1.Hook.url = function()
			local match = tostring(t15.WebhookUrl or ""):match("^%s*(.-)%s*$")
			local match2 = match:match("^https://([%w%.]+)/api/webhooks/%d+/[%w_%-]+$")

			return match2 and t1.Hook.hosts[match2:lower()] and match or nil
		end
		t1.Hook.req = function()
			local _barrageRequest = shared._barrageRequest

			if type(_barrageRequest) ~= "function" then
				_barrageRequest = syn and syn.request or http and http.request or request
			end

			return type(_barrageRequest) == "function" and _barrageRequest or nil
		end
		t1.Hook.allowed = function(p791)
			if not t15.Webhook then
				return false
			end

			local v4165 = t1.Hook.groups[p791]

			if v4165 == "match" then
				return t15.HookMatch == true
			end

			if v4165 == "wave" then
				return t15.HookWaves == true
			end

			if v4165 == "summon" then
				return t15.HookSummons == true
			end

			if v4165 == "drop" then
				return t15.HookDrops == true
			end

			return v4165 == "main"
		end
		t1.Hook.cooldown = function(p792)
			return (p792 == "Match Finished" or p792 == "Session Summary") and 30 or p792 == "Wave Reached" and 10 or 0
		end
		t1.Hook.clock = function(p793)
			local v4166 = math.max(0, math.floor(t1._n(p793)))

			if v4166 >= 3600 then
				return math.floor(v4166 / 3600) .. "h " .. math.floor(v4166 % 3600 / 60) .. "m"
			end

			return math.floor(v4166 / 60) .. "m " .. v4166 % 60 .. "s"
		end

		local function names(p794)
			local t297 = {}

			for i = 1, math.min(2, #p794) do
				t297[i] = p794[i]
			end

			return table.concat(t297, ", ") .. (#p794 > 2 and " +" .. #p794 - 2 or "")
		end

		t1.Hook.names = names
		t1.Hook.push = function(p795, p796, p797, p798, p799)
			if not t1.Hook.allowed(p795) then
				return
			end

			local queue = t1.Hook.queue

			if #queue >= 40 then
				table.remove(queue, 1)
			end

			local t298 = {}
			local v4172 = type(p798) == "table" and p798 or {}

			for _, v in ipairs(v4172) do
				if v[1] ~= nil and v[2] ~= nil then
					t298[#t298 + 1] = {
						tostring(v[1]):sub(1, 200),
						tostring(v[2]):sub(1, 200)
					}
				end
			end

			queue[#queue + 1] = {
				kind = p795,
				title = tostring(p796):sub(1, 200),
				text = p797 ~= nil and tostring(p797):sub(1, 1000) or nil,
				fields = t298,
				ping = p799 == true
			}
			t1._wake("webhook")
		end
		t1.Hook.groupText = function(p800, p801)
			if not t15.Webhook then
				return "[WAITING] Awaiting Webhook"
			end

			if not t1.Hook.url() then
				return "[WAITING] Awaiting URL"
			end

			if t1.Hook.parked then
				return "[FAILED] Webhook | Invalid URL"
			end

			return t1.Hook.lastBy[p800] or p801
		end
		t1.Hook.greet = function()
			local v4175 = t1.Hook.url()

			if not t15.Webhook or not v4175 or t1.Hook.greeted == v4175 then
				return
			end

			t1.Hook.greeted = v4175

			local t299 = {}

			if t15.HookMatch then
				t299[#t299 + 1] = "Match Results"
			end

			if t15.HookWaves then
				t299[#t299 + 1] = "Waves"
			end

			if t15.HookSummons then
				t299[#t299 + 1] = "Summons"
			end

			if t15.HookDrops then
				t299[#t299 + 1] = "Drops"
			end

			t1.Hook.push("Connected", "Webhook Connected", "-# Alerts for " .. LocalPlayer.Name .. " arrive here while the script runs.", { {
				"Alerts",
				#t299 > 0 and table.concat(t299, ", ") or "None"
			} })
		end
		t1._wakeHandlers.hookGreet = t1.Hook.greet
		t1.Hook.fetchIcon = function(p802)
			local ok, result = pcall(p802, {
				Url = "https://thumbnails.roblox.com/v1/games/icons?universeIds=" .. game.GameId .. "&size=512x512&format=Png&isCircular=false",
				Method = "GET"
			})

			if not ok or type(result) ~= "table" or t1._n(result.StatusCode) ~= 200 then
				return nil
			end

			local ok2, result2 = pcall(HttpService.JSONDecode, HttpService, result.Body or "")
			local v4181 = ok2 and type(result2) == "table" and type(result2.data) == "table" and result2.data[1]
			local imageUrl = type(v4181) == "table" and v4181.state == "Completed" and v4181.imageUrl

			return type(imageUrl) == "string" and imageUrl:match("^https://") and imageUrl or nil
		end
		t1.Hook.embed = function(p803)
			local Hook = t1.Hook
			local t300 = {
				author = {
					name = "BARRAGE"
				},
				color = Hook.accent,
				footer = {
					text = Hook.game .. " | " .. LocalPlayer.Name .. " | " .. DateTime.now():FormatLocalTime("HH:mm", "en-us")
				},
				thumbnail = Hook.icon and {
					url = Hook.icon
				} or nil
			}

			if #p803 == 1 then
				local v4185 = p803[1]

				t300.description = "# " .. v4185.title .. (v4185.text and "\n" .. v4185.text or "")

				local t301 = {}

				for _, field in ipairs(v4185.fields) do
					t301[#t301 + 1] = {
						name = field[1],
						value = "**" .. field[2] .. "**",
						inline = true
					}
				end

				t300.fields = #t301 > 0 and t301 or nil

				return t300
			end

			t300.description = "# " .. #p803 .. " Alerts"

			local fields = {}
			local v4190 = math.min(math.floor(4800 / #p803), 1024)

			for _, v in ipairs(p803) do
				local t302 = { v.text }

				for _, field in ipairs(v.fields) do
					t302[#t302 + 1] = field[1] .. ": **" .. field[2] .. "**"
				end

				local v4196 = table.concat(t302, "\n")

				fields[#fields + 1] = {
					name = v.title,
					value = v4196 ~= "" and v4196:sub(1, v4190) or "Sent",
					inline = false
				}
			end

			t300.fields = fields

			return t300
		end
		t1.Hook.send = function(p804, p805, p806)
			local v4197 = false

			for _, v in ipairs(p806) do
				v4197 = v4197 or v.ping
			end

			local match = tostring(t15.WebhookUserId or ""):match("^%s*(%d+)%s*$")
			local v4201 = v4197 and match or nil
			local ok, result = pcall(HttpService.JSONEncode, HttpService, {
				username = "BARRAGE | " .. t1.Hook.game,
				content = v4201 and "<@" .. v4201 .. ">" or nil,
				allowed_mentions = {
					parse = {},
					users = v4201 and { v4201 } or {}
				},
				embeds = { t1.Hook.embed(p806) }
			})

			if not ok then
				return "rejected"
			end

			local ok2, result2 = pcall(p804, {
				Url = p805,
				Method = "POST",
				Headers = {
					["Content-Type"] = "application/json"
				},
				Body = result
			})

			if not ok2 or type(result2) ~= "table" then
				return "No Reply"
			end

			local v4206 = t1._n(result2.StatusCode)

			if v4206 >= 200 and v4206 < 300 then
				return "ok"
			end

			if v4206 ~= 429 then
				if v4206 == 401 or v4206 == 403 or v4206 == 404 then
					return "invalid"
				end

				if v4206 == 400 or v4206 == 413 then
					return "rejected"
				end

				return v4206 > 0 and "HTTP " .. v4206 or "No Reply"
			end

			local ok3, result3 = pcall(HttpService.JSONDecode, HttpService, result2.Body or "")
			local v4209 = ok3 and type(result3) == "table" and tonumber(result3.retry_after)
			local Headers = type(result2.Headers) == "table" and result2.Headers or {}
			local v4211 = v4209

			if not v4211 then
				v4211 = tonumber(Headers["Retry-After"] or Headers["retry-after"])
			end

			return "limited", math.clamp(v4211 or 5, 1, 300)
		end
		t1._worker("webhook", t1.Hook.owner, function(p807)
			local Hook = t1.Hook

			if not t15.Webhook then
				table.clear(Hook.queue)
				p807.text = "[IDLE]"

				return
			end

			local v4213 = Hook.url()

			if not v4213 then
				p807.text = tostring(t15.WebhookUrl or ""):match("%S") and "[FAILED] Webhook | Invalid URL" or "[WAITING] Awaiting URL"

				return
			end

			if Hook.parked == v4213 then
				return
			end

			Hook.parked = nil

			local v4214 = Hook.req()

			if not v4214 then
				p807.text = "[UNAVAILABLE] Webhook | No HTTP Request"

				return
			end

			local queue, v4216

			while true do
				if not t15.Webhook or not t1.Running or Hook.url() ~= v4213 then
					return
				end

				local now = os.clock()

				if now < Hook.nextAt then
					t1._alarm("webhook", Hook.nextAt - now, "hook:next")

					return
				end

				local t303 = {}

				queue = {}
				v4216 = nil

				for _, v in ipairs(Hook.queue) do
					local v4221 = Hook.cooldown(v.kind)
					local v4222 = v4221 > 0

					if v4222 then
						v4222 = (Hook.sentAt[v.kind] or -math.huge) + v4221
					end

					v4222 = v4222 or 0

					if v4222 <= now and #t303 < 10 then
						t303[#t303 + 1] = v
					else
						queue[#queue + 1] = v

						if now < v4222 then
							v4216 = math.min(v4216 or math.huge, v4222 - now)
						end
					end
				end

				if #t303 == 0 then
					break
				end

				Hook.queue = queue

				if Hook.icon == nil then
					Hook.icon = Hook.fetchIcon(v4214) or false
				end

				p807.text = "[SEND] Webhook | " .. #t303 .. (#t303 == 1 and " Alert" or " Alerts")
				t1._wake("status")

				local v4223, v4224 = Hook.send(v4214, v4213, t303)

				Hook.nextAt = os.clock() + 2

				if v4223 == "ok" then
					Hook.fails = 0
					Hook.sent += #t303

					for _, v in ipairs(t303) do
						Hook.sentAt[v.kind] = os.clock()

						local v4227 = Hook.groups[v.kind] or "main"

						Hook.countBy[v4227] = (Hook.countBy[v4227] or 0) + 1
						Hook.lastBy[v4227] = "[SENT] " .. v.title .. " | " .. Hook.countBy[v4227] .. " Sent"
					end

					Hook.last = "[SENT] " .. (#t303 == 1 and t303[1].title or #t303 .. " Alerts") .. " | " .. Hook.sent .. " Sent"
					p807.text = Hook.last

					continue
				end

				if v4223 == "invalid" then
					Hook.parked = v4213
					table.clear(Hook.queue)
					p807.text = "[FAILED] Webhook | Invalid URL"

					return
				end

				if v4223 == "rejected" then
					p807.text = "[FAILED] Webhook | Message Refused"
				else
					if v4223 == "limited" then
						Hook.nextAt = os.clock() + v4224
					else
						Hook.fails += 1
						Hook.nextAt = os.clock() + (Hook.fails >= 3 and 60 or 3 * Hook.fails)
					end

					if v4223 == "limited" or not (Hook.fails >= 3) then
						for i = #t303, 1, -1 do
							table.insert(Hook.queue, 1, t303[i])
						end

						t1._timer("webhook", Hook.nextAt - os.clock())
						p807.text = "[RETRY] Webhook | " .. (v4223 == "limited" and "Rate Limited" or v4223) .. " " .. t1._timerTag("webhook")
					else
						Hook.fails = 0
						t1._timer("webhook", 60)
						p807.text = "[FAILED] Webhook | " .. v4223 .. " " .. t1._timerTag("webhook")
					end
				end
			end

			if v4216 then
				t1._timer("webhook", v4216)
				t1._alarm("webhook", v4216, "hook:cooldown")
				p807.text = "[WAITING] Awaiting Cooldown | " .. #queue .. " Queued " .. t1._timerTag("webhook")
			else
				p807.text = Hook.last or "[READY] Webhook | Listening"
			end
		end)
		t1.Hook.record = function()
			local _record = t1.Hook._record

			if not _record then
				if readfile then
					local ok, result = pcall(function()
						return HttpService:JSONDecode(readfile(t1.Hook.recordFile))
					end)

					if ok and type(result) == "table" and os.time() - t1._n(result.updatedAt) < 3600 then
						_record = result
					end
				end

				_record = _record or {
					startedAt = os.time()
				}

				for _, v in ipairs({
					"wins",
					"losses",
					"streak",
					"best"
				}) do
					_record[v] = t1._n(_record[v])
				end

				_record.startedAt = t1._n(_record.startedAt, os.time())
				_record.updatedAt = t1._n(_record.updatedAt, os.time())
				t1.Hook._record = _record
			end

			return _record
		end
		t1.Hook.saveRecord = function()
			local v4234 = t1.Hook.record()

			v4234.updatedAt = os.time()

			if writefile then
				pcall(function()
					writefile(t1.Hook.recordFile, HttpService:JSONEncode(v4234))
				end)
			end
		end
		t1.Hook.resetRecord = function()
			local rows = t1.Hook._record and t1.Hook._record.rows

			t1.Hook._record = {
				wins = 0,
				losses = 0,
				streak = 0,
				best = 0,
				startedAt = os.time(),
				updatedAt = os.time(),
				rows = rows
			}
			t1.Hook.saveRecord()
			t1._wake("status")
		end
		t1.Hist = {
			VIEWS = {
				"Matches",
				"Modes",
				"Rewards",
				"Drops"
			}
		}
		t1.Hist.rows = function()
			local v4236 = t1.Hook.record()

			if type(v4236.rows) ~= "table" then
				v4236.rows = {}
			end

			return v4236.rows
		end
		t1.Hist.add = function(p808)
			local t304 = {}
			local drops = p808.drops or {}

			for _, drop in ipairs(drops) do
				t304[#t304 + 1] = drop.name
			end

			local v4241 = t1.Hist.rows()

			table.insert(v4241, 1, {
				t = os.time(),
				won = p808.won == true,
				mode = tostring(p808.mode or "Other"),
				map = tostring(p808.map or "Unknown Map"),
				waves = tonumber(p808.waves) or 0,
				secs = tonumber(p808.secs),
				rewards = p808.rewards or {},
				drops = t304
			})

			for i = #v4241, 101, -1 do
				v4241[i] = nil
			end

			t1.Hook.saveRecord()
			t1.Hist.refresh()
			t1._wake("status")
		end
		t1.Hist.clear = function()
			t1.Hook.record().rows = {}
			t1.Hook.saveRecord()
			t1._wake("status")
		end
		t1.Hist.lines = function(p809)
			local t305 = {}
			local v4244 = t1.Hist.rows()

			if p809 == "Modes" then
				local t306 = {}
				local t307 = {}

				for _, v in ipairs(v4244) do
					local v4249 = t306[v.mode]

					if not v4249 then
						v4249 = {
							w = 0,
							l = 0,
							best = 0
						}
						t306[v.mode] = v4249
						t307[#t307 + 1] = v.mode
					end

					if v.won then
						v4249.w += 1
					else
						v4249.l += 1
					end

					v4249.best = math.max(v4249.best, t1._n(v.waves))
				end

				for _, v in ipairs(t307) do
					local v4252 = t306[v]

					t305[#t305 + 1] = v .. " | " .. v4252.w .. "W " .. v4252.l .. "L (" .. math.floor(v4252.w / (v4252.w + v4252.l) * 100 + 0.5) .. "%) | Best Wave " .. v4252.best
				end

				return t305
			end

			for _, v in ipairs(v4244) do
				local v4255 = os.date("%H:%M", t1._n(v.t, os.time()))

				if p809 ~= "Rewards" then
					if p809 ~= "Drops" then
						t305[#t305 + 1] = v4255 .. " | " .. (v.won and "WIN" or "LOSS") .. " | " .. v.mode .. " | " .. v.map .. " | Wave " .. t1._n(v.waves) .. (v.secs and " | " .. t1.Hook.clock(v.secs) or "")
					elseif type(v.drops) == "table" and #v.drops > 0 then
						t305[#t305 + 1] = v4255 .. " | " .. v.mode .. " | " .. table.concat(v.drops, ", ")
					end
				elseif type(v.rewards) == "table" and #v.rewards > 0 then
					t305[#t305 + 1] = v4255 .. " | " .. v.mode .. " | " .. table.concat(v.rewards, ", ")
				end
			end

			return t305
		end
		t1.Hist.refresh = function()
			local Hist = t1.Hist

			if not t1.Running or not Hist.list then
				return
			end

			local t308 = {}

			if t15.HistoryPreview then
				local v4258 = Hist.lines(t15.HistoryView)

				for i = 1, math.min(math.clamp(math.floor(t1._n(t15.HistoryAmount, 25)), 5, 100), #v4258) do
					if t15.HistoryOrder == "Oldest" then
						table.insert(t308, 1, v4258[i])
					else
						t308[#t308 + 1] = v4258[i]
					end
				end
			end

			local sig = tostring(t15.HistoryView) .. "\0" .. table.concat(t308, "\0")

			if sig == Hist.sig then
				return
			end

			Hist.sig = sig
			pcall(function()
				Hist.list:SetItems(t308)
			end)
		end
		t1.Hist.status = function()
			if #t1.Hist.rows() == 0 then
				return "[WAITING] Awaiting Match | No Matches This Session"
			end

			local v4261 = t1.Hook.record()
			local v4262 = v4261.wins + v4261.losses

			return t1.Hook.recordText() .. "\n[SESSION] " .. v4262 .. (v4262 == 1 and " Match" or " Matches") .. " | Since " .. os.date("%H:%M", t1._n(t1.Hook.record().startedAt, os.time()))
		end
		t1.Hook.recordLine = function(p810)
			local v4263 = p810.wins + p810.losses
			local v4264 = v4263 > 0 and math.floor(p810.wins / v4263 * 100 + 0.5) or 0

			return p810.wins .. "W " .. p810.losses .. "L (" .. v4264 .. "%)", p810.streak > 0 and "W" .. p810.streak or p810.streak < 0 and "L" .. -p810.streak or "None"
		end
		t1.Hook.recordText = function()
			local v4265 = t1.Hook.record()

			if v4265.wins + v4265.losses == 0 then
				return "[RECORD] No Matches | This Session"
			end

			local v4266, v4267 = t1.Hook.recordLine(v4265)

			return "[RECORD] " .. v4266 .. " | " .. v4267 .. " Streak, Best W" .. v4265.best
		end
		t1.Hook.rewardGroups = function(p811)
			local t309 = {}
			local v4269 = type(p811) == "table" and p811 or {}

			for k, v in pairs(v4269) do
				if type(v) == "table" then
					local t310 = {}
					local pairs_ = pairs
					local Rewards = type(v.Rewards) == "table" and v.Rewards or {}

					for k2, Reward in pairs_(Rewards) do
						if type(Reward) == "table" then
							t310[#t310 + 1] = {
								name = t1._display(tostring(Reward.ItemDisplay or t1._title(tostring(k2)))),
								value = Reward.Value,
								order = t1._n(Reward.Order)
							}
						end
					end

					table.sort(t310, function(p812, p813)
						return p812.order < p813.order
					end)
					t309[#t309 + 1] = {
						name = t1._title(tostring(k)),
						total = v.TotalEnabled == true and v.Total or nil,
						rows = t310,
						order = t1._n(v.Order)
					}
				end
			end

			table.sort(t309, function(p814, p815)
				return p814.order < p815.order
			end)

			return t309
		end
		t1.Hook.rewards = function(p816)
			local t311 = {}

			for _, v in ipairs(t1.Hook.rewardGroups(p816)) do
				if v.total ~= nil then
					local v4280 = tonumber(v.total)

					t311[#t311 + 1] = "+" .. (v4280 and t1._fmt(math.floor(v4280)) or tostring(v.total)) .. " " .. v.name
				end
			end

			return t311
		end
		t1.Hook.drops = function(p817)
			local t312 = {}

			for _, v in ipairs(t1.Hook.rewardGroups(p817)) do
				if v.total == nil then
					for _, row in ipairs(v.rows) do
						local v4286 = tonumber(row.value)

						t312[#t312 + 1] = {
							kind = row.name:lower():find("crate") and "Crate" or "Item",
							name = row.name .. (v4286 and v4286 > 1 and " x" .. math.floor(v4286) or "")
						}
					end
				end
			end

			return t312
		end
		t1.Hook.dropAlerts = function(p818, p819)
			local v4287 = t1._set(t15.HookDropTypes)
			local n99 = 0

			for _, v in ipairs(p818) do
				if (v.kind == "Crate" and v4287.Crates or v.kind == "Item" and v4287.Items) and n99 < 8 then
					n99 += 1

					local v4291 = t1._has(t15.HookDropActions, v.kind == "Crate" and "Ping On Crate" or "Ping On Item")

					t1.Hook.push(v.kind .. " Drop", v.kind .. " Drop", "-# " .. p819, { {
						"Drop",
						v.name
					} }, v4291)
				end
			end
		end
		t1.Hook.matchEnd = function(p820, p821, p822, p823)
			local now = os.clock()

			if t1.Hook.reportedAt and now - t1.Hook.reportedAt < 10 then
				return
			end

			t1.Hook.reportedAt = now

			local v4293 = t1.Hook.record()

			if p822 then
				v4293.wins += 1
				v4293.streak = v4293.streak > 0 and v4293.streak + 1 or 1
			else
				v4293.losses += 1
				v4293.streak = v4293.streak < 0 and v4293.streak - 1 or -1
			end

			v4293.best = math.max(v4293.best, v4293.streak)
			t1.Hook.saveRecord()
			t1._wake("status")

			local t313 = {
				won = p822,
				mode = type(p823) == "string" and p823 ~= "" and p823 or t1.Match.modeName(),
				map = type(p820) == "string" and p820 ~= "" and p820 or t1.Match.mapName(),
				difficulty = t1.Match.difficulty(),
				waves = t1.Match.wave(),
				secs = tonumber(t1.Match.value("MatchTimer")),
				rewards = t1.Hook.rewards(p821),
				drops = t1.Hook.drops(p821)
			}

			pcall(t1.End.countRound)
			pcall(t1.Hist.add, t313)
			pcall(t1.Hook.matchAlert, t313)
			pcall(t1.Hook.summary)
		end
		t1.Hook.matchAlert = function(p824)
			local v4295 = tostring(p824.map or "Match") .. " | " .. tostring(p824.mode)

			if t1.Hook.allowed("Match Finished") then
				local HookMatchSend = t15.HookMatchSend

				if HookMatchSend == "Every Match" or HookMatchSend == "Wins Only" and p824.won or HookMatchSend == "Losses Only" and not p824.won then
					local v4297 = t1._set(t15.HookMatchDetails)
					local t314 = {}
					local v4299 = v4297["Map And Mode"] and "-# " .. v4295 or p824.won and "-# Match won" or "-# Match lost"

					if v4297.Difficulty and p824.difficulty then
						t314[#t314 + 1] = {
							"Difficulty",
							t1._title(tostring(p824.difficulty))
						}
					end

					if v4297.Waves and p824.waves then
						t314[#t314 + 1] = {
							"Wave",
							tostring(p824.waves)
						}
					end

					if v4297.Time and p824.secs then
						t314[#t314 + 1] = {
							"Time",
							t1.Hook.clock(p824.secs)
						}
					end

					if v4297.Rewards and #p824.rewards > 0 then
						t314[#t314 + 1] = {
							"Rewards",
							table.concat(p824.rewards, ", ")
						}
					end

					if v4297["Session Record"] then
						local v4300, v4301 = t1.Hook.recordLine(t1.Hook.record())

						t314[#t314 + 1] = {
							"Record",
							v4300
						}
						t314[#t314 + 1] = {
							"Streak",
							v4301
						}
					end

					local v4302 = t1._has(t15.HookMatchActions, p824.won and "Ping On Win" or "Ping On Loss")

					t1.Hook.push("Match Finished", p824.won and "Victory" or "Defeat", v4299, t314, v4302)
				end
			end

			if t1.Hook.allowed("Item Drop") then
				t1.Hook.dropAlerts(p824.drops, v4295)
			end
		end
		t1.Hook.summary = function()
			local v4303 = math.floor(t1._n(t15.HookSummaryEvery))
			local v4304 = t1.Hook.record()
			local v4305 = v4304.wins + v4304.losses

			if v4303 <= 0 or v4305 == 0 or v4305 % v4303 ~= 0 or not t1.Hook.allowed("Session Summary") then
				return
			end

			local v4306, v4307 = t1.Hook.recordLine(v4304)

			t1.Hook.push("Session Summary", "Session Summary", "-# Every " .. v4303 .. " matches", {
				{
					"Matches",
					tostring(v4305)
				},
				{
					"Record",
					v4306
				},
				{
					"Streak",
					v4307
				},
				{
					"Session",
					t1.Hook.clock(os.time() - t1._n(v4304.startedAt, os.time()))
				}
			}, t1._has(t15.HookMatchActions, "Ping On Summary"))
		end
		t1.Hook.wave = function()
			local now = os.clock()
			local v4309 = t1.Hook.waveSeenAt and now - t1.Hook.waveSeenAt or nil

			t1.Hook.waveSeenAt = now

			if not t1.Hook.allowed("Wave Reached") or t1.Ctx.place() ~= "MATCH" then
				return
			end

			local v4310 = t1.Match.wave()
			local v4311 = math.max(1, math.floor(t1._n(t15.HookWaveEvery, 5)))
			local waveSent = tostring(t1.Match.roundId) .. ":" .. v4310

			if v4310 <= 0 or v4310 % v4311 ~= 0 or t1.Hook.waveSent == waveSent then
				return
			end

			t1.Hook.waveSent = waveSent

			local v4313 = t1._set(t15.HookWaveActions)
			local t315 = {}

			if v4313.Cash then
				t315[#t315 + 1] = {
					"Money",
					t1._fmt(t1.Match.cash())
				}
			end

			if v4313["Enemies Left"] then
				t315[#t315 + 1] = {
					"Enemies",
					tostring(#t1.Match.enemies())
				}
			end

			if v4313["Towers Placed"] then
				t315[#t315 + 1] = {
					"Units",
					tostring(#t1.Match.towers())
				}
			end

			if v4313["Wave Time"] and v4309 then
				t315[#t315 + 1] = {
					"Last Wave",
					t1.Hook.clock(v4309)
				}
			end

			t1.Hook.push("Wave Reached", "Wave " .. v4310, "-# " .. tostring(t1.Match.mapName()) .. " | " .. tostring(t1.Match.modeName()), t315, v4313["Ping Me"] == true)
		end
		t1._wakeHandlers.hookwave = function()
			pcall(t1.Hook.wave)
		end
		t1.Hook.SUMMON_MIN = {
			["Every Unit"] = 1,
			["Rare And Above"] = 3,
			["Epic And Above"] = 4,
			["Legendary And Above"] = 5,
			["Mythic Only"] = 6
		}
		t1.Hook.summoned = function(p825, p826)
			if not t1.Hook.allowed("Unit Summoned") or type(p825) ~= "table" then
				return
			end

			local v4315 = t1.Hook.SUMMON_MIN[t15.HookSummonRarity] or 5
			local n100 = 0

			for _, v in pairs(p825) do
				local v4319 = type(v) == "table" and v[1]
				local v4320 = type(v) == "table" and v[2] == true
				local v4321 = v4319 and t1.Data.rarity(v4319) or ""
				local v4322 = table.find(t7, v4321) or 0

				if v4319 and (v4320 or v4315 <= v4322 or v4322 == 0 and v4315 <= 1) and n100 < 8 then
					n100 += 1

					local t317 = {
						"Unit",
						(v4320 and "Shiny " or "") .. t1.Data.name(v4319)
					}
					local t316 = { t317 }

					if v4321 ~= "" then
						t316[#t316 + 1] = {
							"Rarity",
							v4321
						}
					end

					t1.Hook.push("Unit Summoned", "Unit Summoned", "-# " .. t1._title(tostring(p826 or "Crate")), t316, t15.HookSummonPing == true)
				end
			end
		end
		t1.Net.on("ShowMatchFinishStat", function(p827, p828, p829, p830, p831)
			pcall(t1.Hook.matchEnd, p827, p829, p830 == true or p830 == "Win", p831)
		end)
		t1.Net.on("SummonedTroops", function(p832, p833)
			pcall(t1.Hook.summoned, p832, p833)
		end)
		t1.Hook.onError = function()
			local erred = tostring(game:GetService("GuiService"):GetErrorMessage() or "")

			if erred == "" or not (t1.Hook.erred ~= erred and t1._has(t15.HookMatchActions, "Disconnect Alert")) then
				return
			end

			t1.Hook.erred = erred

			local v4328 = t1.Hook.record()
			local v4329 = t1.Hook.recordLine(v4328)

			t1.Hook.push("Disconnected", "Disconnected", "-# " .. erred:sub(1, 300), {
				{
					"Record",
					v4329
				},
				{
					"Session Time",
					t1.Hook.clock(os.time() - t1._n(v4328.startedAt, os.time()))
				}
			}, t1._has(t15.HookMatchActions, "Ping On Disconnect"))
		end
		t1._conn(game:GetService("GuiService").ErrorMessageChanged, function()
			pcall(t1.Hook.onError)
		end)
	end
end

t1.Hook.greeted = t15.Webhook and t1.Hook.url() or nil
t1._restoreIdentity()

local v4330, GlowButton
local v4332, v4333, v4334, v4335, v4336, v4337, t318, v4339

do
	do
		local Body
		local v4341 = "https://barrage.cc/ui?t=" .. tostring(os.time())
		local _barrageRequest = type(shared._barrageRequest) == "function" and shared._barrageRequest or syn and syn.request or http and http.request or request
		local n101 = 1
		local v4344 = type(shared._barrageUISetup) == "function" and 0 or 3
		local result

		for i = n101, v4344 do
			local ok = not _barrageRequest

			if not ok then
				local ok2

				ok2, result = pcall(_barrageRequest, {
					Url = v4341,
					Method = "GET"
				})
				ok = not ok2 or not result or result.StatusCode ~= 200 or not result.Body or not (#result.Body > 1000)
			end

			if not ok then
				Body = result.Body

				break
			end

			if Body then
				if i < 3 then
					task.wait(2)
				end
			else
				local ok2, result2 = pcall(game.HttpGet, game, v4341)

				if ok2 and type(result2) == "string" and #result2 > 1000 then
					Body = result2

					break
				elseif i < 3 then
					task.wait(2)
				end
			end
		end

		local _barrageUISetup = type(shared._barrageUISetup) == "function" and shared._barrageUISetup or nil

		if not _barrageUISetup then
			if not Body or #Body < 1000 then
				pcall(t1._shutdown)

				return
			end

			local chunk = loadstring(Body)

			if not chunk then
				pcall(t1._shutdown)

				return
			end

			local ok, result2 = pcall(chunk)

			if not ok or type(result2) ~= "function" then
				pcall(t1._shutdown)

				return
			end

			_barrageUISetup = result2
		end

		v4330 = _barrageUISetup({
			Version = "2.0",
			Icon = "rbxthumb://type=AvatarHeadShot&id=583572860&w=420&h=420",
			Discord = t1.DISCORD,
			Keybind = "LeftAlt",
			LoaderDuration = 5,
			Info = "Left Alt = Toggle UI\nEvery placement, upgrade, vote, queue and claim uses the game's own calls and waits for the server to confirm it",
			ConfigDir = "BARRAGE",
			ConfigName = "Barrage-ToiletTowerDefense-Configs",
			OnDestroy = function()
				pcall(t1._shutdown)
			end
		})
		t1.Hub = v4330.Lib
		t1.Win = v4330.Window
		t1.Notify = v4330.Notify
		t1.CfgMgr = v4330.ConfigManager

		if not (type(t1.CfgMgr) ~= "table" or t1._cfgWrapped) then
			t1._cfgWrapped = true

			for _, v in ipairs({
				"LoadConfig",
				"LoadConfigFromString"
			}) do
				local v4357 = t1.CfgMgr[v]

				if type(v4357) == "function" then
					t1.CfgMgr[v] = function(p834, ...)
						local _loadingCfg = t1._loadingCfg

						t1._loadingCfg = true

						local v4359 = table.pack(pcall(v4357, p834, ...))

						if v4359[1] and v4359[2] ~= false then
							pcall(t1._profileMigrate, p834, v, ...)
						end

						t1._loadingCfg = _loadingCfg

						if v4359[1] and v4359[2] ~= false and t1.Pick and t1.Pick.migrate then
							t1.Pick._migrated = nil
							pcall(t1.Pick.migrate)
						end

						if v4359[1] then
							return table.unpack(v4359, 2, v4359.n)
						end

						return false, v4359[2]
					end
				end
			end
		end

		t1._profileMigrate = function(p835, p836, p837, p838)
			local v4360

			if p836 == "LoadConfigFromString" then
				local ok, result2 = pcall(HttpService.JSONDecode, HttpService, tostring(p837))

				v4360 = ok and result2 or nil
			elseif type(p838) == "table" then
				v4360 = p838
			elseif type(p835.ReadInfo) == "function" then
				if type(p835._ForgetInfo) == "function" then
					pcall(p835._ForgetInfo, p835)
				end

				local ok, _, result3 = pcall(p835.ReadInfo, p835, p837, true)

				v4360 = ok and result3 or nil
			end

			if type(v4360) ~= "table" then
				return
			end

			local t319 = {}

			for _, v in pairs(v4360) do
				if type(v) == "table" and type(v.Flag) == "string" and type(v.Value) == "table" then
					t319[v.Flag] = v.Value.Value
				end
			end

			local v4369 = t319.TidyFormation == false and t319.GridDesign == nil

			if v4369 then
				t319.GridDesign = "Free"
			end

			local t320 = {
				"GridDesign",
				"AutoClaim",
				"AutoDailyQuests",
				"AutoPassQuests",
				"AutoPassTiers",
				"ClaimList",
				"PassChains",
				"PassTracks",
				"QuestSelection",
				"DeployActions",
				"DifficultyPicks",
				"EndActions",
				"StopAction",
				"UpgradeActions",
				"CoverageFrom"
			}

			for i = 1, 6 do
				t320[#t320 + 1] = "SlotMaxLevel" .. i
			end

			local function v4372()
				local t321 = {}

				for i, v in ipairs(t320) do
					t321[i] = t319[v] == nil and "" or t319[v]
				end

				return HttpService:JSONEncode(t321)
			end

			local v4376 = v4369 and "" or v4372()

			t1._farmMigrate(t319)

			if v4372() == v4376 then
				return
			end

			for _, v in ipairs(t320) do
				local v4379 = t319[v]

				if type(v4379) == "table" and v4379[1] == nil and next(v4379) ~= nil then
					local t322 = {}

					for k, v2 in pairs(v4379) do
						if v2 == true and type(k) == "string" then
							t322[#t322 + 1] = k
						end
					end

					table.sort(t322)
					v4379 = t322
				end

				if v4379 ~= nil and type(v4379) == type(t15[v]) then
					t15[v] = v4379
					t1._setControl(v, v4379)
				end
			end

			t1._saveSoon()
		end
		GlowButton = v4330.GlowButton
		t1._multiFlags = {}
		t1._refreshSig = setmetatable({}, {
			__mode = "k"
		})
		t1._setControl = function(p839, p840)
			local v4383 = t1._ctl[p839]

			if not v4383 or not v4383.SetValue then
				return
			end

			local v4384 = p840

			if t1._multiFlags[p839] and type(p840) == "table" then
				v4384 = t1._set(p840)
			end

			t1._restoreIdentity()
			pcall(function()
				v4383:SetValue(v4384)
			end)
		end
		t1._settingsChanged = function()
			for _, allWorker in ipairs(t1._allWorkers) do
				t1._wakeThrottled(allWorker, 0.2)
			end

			t1._wakeThrottled("walk", 0.2)
			t1._wakeThrottled("status", 0.2)
		end
		t1._secFlags = {}
		t1._kbCtl = {}
		t1._secParent = setmetatable({}, {
			__mode = "k"
		})
		t1._track = function(p841, p842)
			local v4387 = t1._secParent[p841] or p841
			local v4388 = t1._secFlags[v4387]

			if not v4388 then
				v4388 = {}
				t1._secFlags[v4387] = v4388
			end

			if not table.find(v4388, p842) then
				v4388[#v4388 + 1] = p842
			end
		end
		t1._restore = function(p843, p844, p845)
			GlowButton(p843, "Restore Defaults", function()
				t1._applyingPreset = true

				local v4389 = t1._secFlags[p843] or {}

				for _, v in ipairs(v4389) do
					local v4392 = t16[v]

					if v4392 ~= nil then
						if type(v4392) == "table" then
							v4392 = table.clone(v4392)
						end

						t15[v] = v4392
						t1._setControl(v, v4392)

						if t1._kbCtl[v] then
							pcall(function()
								t1._kbCtl[v]:SetValue(v4392)
							end)
						end
					end
				end

				t1._applyingPreset = false

				if t1._slotRowsRefresh then
					pcall(t1._slotRowsRefresh)
				end

				if p845 then
					p845()
				end

				t1._saveSoon()
				t1._settingsChanged()
				t1._wake("esp")
			end)
		end
		t1._presetOwner = {}
		t1._applyingPreset = false
		t1._markCustom = function(p846)
			if t1._applyingPreset or t1._loadingCfg then
				return
			end

			local v4393 = t1._presetOwner[p846]

			if v4393 and t15[v4393] ~= "Custom" then
				t15[v4393] = "Custom"
				t1._applyingPreset = true
				t1._setControl(v4393, "Custom")
				t1._applyingPreset = false
			end
		end
		t1._applyValues = function(p847)
			t1._applyingPreset = true

			for k, v in pairs(p847) do
				if type(v) == "table" then
					v = table.clone(v)
				end

				t15[k] = v
				t1._setControl(k, v)
			end

			t1._applyingPreset = false
			t1._saveSoon()
			t1._settingsChanged()
		end

		local function sorted(p848)
			local v4397 = table.clone(p848)

			local function v4398(p849)
				local v4399 = tostring(p849):lower()

				return (v4399:gsub("%d+", function(p850)
					return ("%012d"):format(tonumber(p850))
				end))
			end

			table.sort(v4397, function(p851, p852)
				return v4398(p851) < v4398(p852)
			end)

			return v4397
		end

		t1._sorted = sorted
		t1._refreshValues = function(p853, p854, p855)
			if not p853 then
				return
			end

			local v4400 = type(p855) == "table" and "" or tostring(p855)

			if type(p855) == "table" then
				local t323 = {}

				for k, v in pairs(p855) do
					if v then
						t323[#t323 + 1] = tostring(k)
					end
				end

				table.sort(t323)
				v4400 = table.concat(t323, ",")
			end

			local v4404 = table.concat(p854, "\31") .. "|" .. v4400

			if t1._refreshSig[p853] == v4404 then
				return
			end

			t1._restoreIdentity()
			t1._refreshing = true

			if pcall(function()
				p853:SetValues(p854)

				if p855 ~= nil then
					p853:SetValue(p855)
				end
			end) then
				t1._refreshSig[p853] = v4404
			end

			t1._refreshing = false
		end
		t1._loadoutPresets = {}
		t1._preset = function(p856, p857, p858, p859, p860, p861)
			t1._track(p856, p858)

			for _, v in ipairs(p860) do
				t1._presetOwner[v] = p858
			end

			local t324 = { "Custom" }

			for k in pairs(p859) do
				t324[#t324 + 1] = k
			end

			local v4409 = p856:AddDropdown({
				Name = p857,
				Values = t1._sorted(t324),
				Default = t15[p858],
				Flag = p858,
				Callback = function(p862)
					if t1._applyingPreset or t1._refreshing or p862 == t15[p858] then
						return
					end

					t15[p858] = p862

					if t1._loadingCfg then
						return
					end

					local v4410 = p859[p862]

					if type(v4410) == "function" then
						v4410 = v4410()
					end

					if type(v4410) == "table" then
						t1._applyValues(v4410)
					end

					t1._saveSoon()
				end
			})

			t1._ctl[p858] = v4409

			if p861 and v4409.Link then
				v4409.Link:AddHelper({
					Text = p861
				})
			end

			return v4409
		end
		t1._flagGen = {}
		t1._toggle = function(p863, p864, p865, p866, p867, p868)
			if p868 == nil and t15[p865 .. "Keybind"] ~= nil then
				p868 = p865 .. "Keybind"
			end

			t1._track(p863, p865)

			if p868 then
				t1._track(p863, p868)
			end

			local v4411 = p863:AddToggle({
				Name = p864,
				Default = t15[p865],
				Flag = p865,
				Callback = function(p869)
					t15[p865] = p869 == true
					t1._flagGen[p865] = (t1._flagGen[p865] or 0) + 1
					t1._saveSoon()

					if p867 then
						p867(t15[p865])
					end

					t1._settingsChanged()
				end
			})

			t1._ctl[p865] = v4411

			if p866 and v4411.Link then
				v4411.Link:AddHelper({
					Text = p866
				})
			end

			if p868 and v4411.Link then
				local v4412 = v4411.Link:AddKeybind({
					Default = t15[p868],
					Flag = p868,
					Callback = function(p870)
						t15[p868] = p870
						t1._saveSoon()
					end
				})

				t1._kbReg = t1._kbReg or {}
				t1._kbReg[#t1._kbReg + 1] = {
					kb = v4412,
					control = v4411,
					flag = p865,
					kbFlag = p868
				}
				t1._kbCtl[p868] = v4412
			end

			return v4411
		end
		t1._dropdown = function(p871, p872, p873, p874, p875, p876, p877, p878)
			t1._track(p871, p874)

			local v4413 = p871:AddDropdown({
				Name = p872,
				Values = p878 and p873 or t1._sorted(p873),
				Default = p875 and t1._set(t15[p874]) or t15[p874],
				Multi = p875 == true,
				Flag = p874,
				Callback = function(p879)
					if t1._refreshing then
						return
					end

					if p875 then
						t15[p874] = t1._multiList(p879, t15[p874])
					else
						t15[p874] = p879
					end

					t1._markCustom(p874)
					t1._saveSoon()

					if p877 then
						p877(t15[p874])
					end

					t1._settingsChanged()
				end
			})

			t1._ctl[p874] = v4413

			if p875 then
				t1._multiFlags[p874] = true
			end

			if p876 and v4413.Link then
				v4413.Link:AddHelper({
					Text = p876
				})
			end

			return v4413
		end
		t1._segmented = function(p880, p881, p882, p883, p884, p885, p886)
			t1._track(p880, p883)

			local t325 = {}

			for i, v in ipairs(p882) do
				t325[i] = string.upper(v)
			end

			local function v4417(p887)
				if p886 and (p887 == nil or p887 == "") then
					return nil
				end

				return string.upper(tostring(p887))
			end

			local v4418 = p880:AddSegmented({
				Name = p881,
				Values = t325,
				Default = v4417(t15[p883]),
				Deselect = p886 == true,
				Callback = function(p888)
					if t1._refreshing then
						return
					end

					if p886 and p888 == nil then
						t15[p883] = ""
					else
						t15[p883] = p882[table.find(t325, p888) or 1]
					end

					t1._markCustom(p883)
					t1._saveSoon()

					if p885 then
						p885(t15[p883])
					end

					t1._settingsChanged()
				end
			})

			t1._ctl[p883] = {
				SetValue = function(p889, p890)
					pcall(function()
						v4418:SetValue(v4417(p890))
					end)
				end
			}

			if p884 and v4418.Link then
				v4418.Link:AddHelper({
					Text = p884
				})
			end

			return v4418
		end
		t1._segmentedMulti = function(p891, p892, p893, p894, p895, p896, p897)
			t1._track(p891, p894)

			local t326 = {}

			for i, v in ipairs(p893) do
				t326[i] = string.upper(v)
			end

			local function v4422(p898)
				local t327 = {}
				local v4424 = type(p898) == "table" and p898 or {}

				for _, v in ipairs(v4424) do
					local v4427 = table.find(p893, v)

					if v4427 then
						t327[t326[v4427]] = true
					end
				end

				return t327
			end

			if p897 and next(v4422(t15[p894])) == nil then
				t15[p894] = { p893[1] }
			end

			local v4428 = p891:AddSegmented({
				Name = p892,
				Values = t326,
				Default = v4422(t15[p894]),
				Multi = true,
				Required = p897 == true,
				Callback = function(p899)
					if t1._refreshing then
						return
					end

					local t328 = {}

					for i, v in ipairs(p893) do
						if type(p899) == "table" and p899[t326[i]] then
							t328[#t328 + 1] = v
						end
					end

					t15[p894] = t328
					t1._markCustom(p894)
					t1._saveSoon()

					if p896 then
						p896(t15[p894])
					end

					t1._settingsChanged()
				end
			})

			t1._ctl[p894] = {
				SetValue = function(p900, p901)
					pcall(function()
						v4428:SetValue(v4422(p901))
					end)
				end
			}

			if p895 and v4428.Link then
				v4428.Link:AddHelper({
					Text = p895
				})
			end

			return v4428
		end
		t1._slider = function(p902, p903, p904, p905, p906, p907, p908, p909, p910)
			t1._track(p902, p906)

			local v4432 = p902:AddSlider({
				Name = p903,
				Min = p904,
				Max = p905,
				Default = t15[p906],
				Round = p910 or 0,
				Suffix = p909,
				Flag = p906,
				Callback = function(p911)
					local v4433 = tonumber(p911) or t16[p906] or p904
					local v4434 = 10 ^ (p910 or 0)

					t15[p906] = math.clamp(p910 and math.floor(v4433 * v4434 + 0.5) / v4434 or math.floor(v4433), p904, p905)
					t1._markCustom(p906)
					t1._saveSoon()

					if p908 then
						p908(t15[p906])
					end

					t1._settingsChanged()
				end
			})

			t1._ctl[p906] = v4432

			if p907 and v4432.Link then
				v4432.Link:AddHelper({
					Text = p907
				})
			end

			return v4432
		end
		t1._range = function(p912, p913, p914, p915, p916)
			t1._track(p912, p914)

			local v4435 = t2[p914]
			local v4436 = p912:AddRangeSlider({
				Name = p913,
				Min = v4435[1],
				Max = v4435[2],
				DefaultMin = t15[p914].Min,
				DefaultMax = t15[p914].Max,
				Round = 0,
				Suffix = " s",
				Flag = p914,
				Callback = function(p917, p918)
					t15[p914] = v16(p914, {
						Min = p917,
						Max = p918
					})
					t1._markCustom(p914)
					t1._saveSoon()

					if p916 then
						p916(t15[p914])
					end

					t1._wake("status")
				end
			})

			t1._ctl[p914] = v4436

			if p915 and v4436.Link then
				v4436.Link:AddHelper({
					Text = p915
				})
			end

			return v4436
		end
		t1._status = function(p919, p920, p921, p922)
			local v4437 = p919:AddParagraph({
				Title = "Status",
				Content = "[IDLE]"
			})

			t1.registerStatus({
				para = v4437,
				on = p920,
				live = p921,
				idle = "[IDLE]",
				icon = p922
			})

			return v4437
		end
		t1._bars = {}
		t1._bar = function(p923, p924, p925, p926)
			local v4438 = p923:AddProgressBar({
				Name = p924,
				Default = 0,
				Max = 100,
				Suffix = "%"
			})

			t1._bars[#t1._bars + 1] = {
				ctl = v4438,
				on = p925,
				read = p926,
				idle = p924
			}

			return v4438
		end
		t1.syncBars = function()
			for _, bar in ipairs(t1._bars) do
				local ok, result2 = pcall(bar.on)
				local v4443 = false
				local n102 = 0
				local text

				if ok and result2 then
					v4443, n102, text = pcall(bar.read)
					t1._restoreIdentity()
				end

				if not v4443 or text == nil then
					text = bar.idle
					n102 = 0
				end

				local pct = math.clamp(math.floor(t1._n(n102) + 0.5), 0, 100)

				if (bar.pct ~= pct or bar.text ~= text) and pcall(function()
					bar.ctl:SetValue(pct)
					bar.ctl:SetText(text)
				end) then
					bar.pct = pct
					bar.text = text
				end
			end
		end
		t1._cashBar = function(p927)
			local function v4447()
				local match, v4449 = tostring(p927.text or ""):match("^%[SAVING%]%s*([^|]-)%s*|%s*{cash}/([%d,]+)")
				local v4450 = tonumber(v4449 and v4449:gsub(",", "") or "")

				if v4450 and v4450 > 0 then
					return t1._n(t1.Match.cash()) / v4450 * 100, match
				end

				return nil
			end

			return v4447
		end
		t1._countBar = function(p928, p929)
			local function v4451()
				local match, v4453 = tostring(p928.text or ""):match(p929 .. " (%d+)/(%d+)")
				local v4454 = tonumber(match)
				local v4455 = tonumber(v4453)

				if v4454 and v4455 and v4455 > 0 then
					return v4454 / v4455 * 100, p929 .. " " .. v4454 .. "/" .. v4455
				end

				return nil
			end

			return v4451
		end

		local function slotPara(p930, p931, p932, p933)
			local v4457 = p930:AddParagraph({
				Title = "Slot " .. p931,
				Content = "[IDLE]"
			})

			t1.registerStatus({
				para = v4457,
				on = p932,
				live = p933,
				idle = "[IDLE]"
			})

			return v4457
		end

		t1._slotPara = slotPara
		t1._slotRows = {}
		t1._slotGroup = function(p934, p935, p936)
			local v4458 = p934:AddCustom({
				Height = 0
			})
			local v4459 = t1.Hub.__SIGNAL(true)
			local value = rawget(p934, "_barrageDeferredSectionState")
			local t329 = {
				Config = {},
				Operations = {},
				Tab = value and value.Tab
			}
			local obj = setmetatable({
				_barrageDeferredSection = true,
				_barrageDeferredSectionState = t329
			}, t1.Hub._deferredSectionMeta)

			t1.Hub:_WhenDeferredControlReady(v4458, function(p937)
				p937.SignalConnection:Disconnect()
				p937.Root.AutomaticSize = Enum.AutomaticSize.Y

				local UIListLayout = Instance.new("UIListLayout")

				UIListLayout.HorizontalAlignment = Enum.HorizontalAlignment.Center
				UIListLayout.SortOrder = Enum.SortOrder.LayoutOrder
				UIListLayout.Padding = UDim.new(0, 5)
				UIListLayout.Parent = p937.Root
				t1.Hub:_RegisterDensityLayout(UIListLayout, "Control")

				local v4464 = t1.Hub:_LoadElement(p937.Root, true, v4459)

				t329.Real = v4464

				for _, operation in ipairs(t329.Operations) do
					if operation.Materialize then
						operation.Materialize(v4464)
					else
						t1.Hub:_BindDeferredControl(operation.Control, v4464[operation.Method](v4464, operation.Config))
					end
				end

				t329.Operations = {}
			end)
			t1._secParent[obj] = p934
			t1._slotRows[#t1._slotRows + 1] = {
				panel = v4458,
				signal = v4459,
				slot = p935,
				flag = p936,
				shown = true
			}

			return obj
		end
		t1._slotRowsRefresh = function()
			local ok, result2 = pcall(t1.Match.slots)

			t1._restoreIdentity()

			if not ok or type(result2) ~= "table" then
				result2 = {}
			end

			local t330 = {}

			for _, v in ipairs(result2) do
				t330[v.slot] = true
			end

			for _, slotRow in ipairs(t1._slotRows) do
				local shown = t15[slotRow.flag] ~= true or #result2 == 0 or t330[slotRow.slot] == true

				if shown ~= slotRow.shown then
					slotRow.shown = shown

					if shown then
						slotRow.panel:SetVisible(true)
						slotRow.signal:Fire(true)
					else
						slotRow.signal:Fire(false)
						slotRow.panel:SetVisible(false)
					end
				end
			end
		end
		v4332 = function(p938, p939)
			t1._toggle(p938, "Hide Empty Slots", p939, "Hides a slot's row while no unit is equipped in it. A slot with a unit always shows.", function()
				t1._slotRowsRefresh()
			end)
		end
	end

	v4333 = function(...)
		local t331 = { ... }

		local function v4476()
			for _, v in ipairs(t331) do
				t1._wake(v)
			end
		end

		return v4476
	end
	t1._flagSeen = {}
	v4334 = function(p940)
		local function v4479()
			if t15[p940] then
				t1._flagSeen[p940] = nil

				return true
			end

			if t1._refreshing then
				return false
			end

			local v4480 = t1._ctl[p940]
			local ok, result = pcall(function()
				return v4480 and v4480:GetValue()
			end)

			if not ok or result ~= true then
				t1._flagSeen[p940] = nil

				return false
			end

			local v4483 = t1._flagSeen[p940]
			local now = os.clock()
			local v4485 = t1._flagGen[p940] or 0

			if not v4483 or v4483.gen ~= v4485 then
				t1._flagSeen[p940] = {
					at = now,
					gen = v4485
				}
				task.delay(1.1, function()
					if t1.Running then
						t1._wake("status")
					end
				end)

				return false
			end

			if now - v4483.at < 1 then
				return false
			end

			t1._flagSeen[p940] = nil
			t15[p940] = true
			t1._note("flag:" .. p940, p940 .. ": flag desync (toggle on, setting off); fixed.")
			t1._settingsChanged()

			for _, allWorker in ipairs(t1._allWorkers) do
				t1._wake(allWorker)
			end

			return true
		end

		return v4479
	end
	v4335 = function(p941)
		local function v4488()
			return p941.text ~= "" and p941.text or "[WAITING]"
		end

		return v4488
	end

	local function v4489(p942)
		local t332 = {}

		for i = 1, 6 do
			t332[i] = p942 .. i
		end

		return t332
	end
	local function v4492(p943, p944, p945)
		local v4493 = p945 or {}

		for i = 1, 6 do
			v4493[p943 .. i] = p944
		end

		return v4493
	end

	local t333 = {}

	for i = 1, 6 do
		t333[i] = tostring(i)
	end

	t333[#t333 + 1] = "EXCLUDE"

	local n103 = 8

	for _, v in ipairs(t1.Match.slots()) do
		n103 = math.max(n103, t1.Data.maxLevel(v.id))
	end

	for i = 1, 6 do
		n103 = math.max(n103, t1._n(t15["SlotMaxLevel" .. i]))
	end

	local v4501 = math.min(n103, 20)

	v4336 = function(p946)
		local function v4502()
			local match, v4504, v4505 = tostring(p946.text or ""):match("^%[SAVING%]%s*([^|]-)%s*|%s*([%d,]+) / ([%d,]+)")
			local v4506 = tonumber(v4504 and v4504:gsub(",", "") or "")
			local v4507 = tonumber(v4505 and v4505:gsub(",", "") or "")

			if v4506 and v4507 and v4507 > 0 then
				return v4506 / v4507 * 100, match
			end

			return nil
		end

		return v4502
	end
	v4337 = function(p947, p948)
		local function v4508()
			if t1.Move.owner == "manual" then
				return
			end

			local ok, result = pcall(p947)

			if not ok or typeof(result) ~= "Vector3" then
				if t1.Notify then
					pcall(t1.Notify, p948, "Nothing to teleport to here", 3)
				end

				return
			end

			if t1.Move.lease("manual") then
				task.spawn(function()
					pcall(function()
						if t1.Running then
							t1.Move.to(result)
						end
					end)
					t1.Move.drop("manual")
				end)

				return
			end

			t1.Move.drop("manual")

			if t1.Notify then
				pcall(t1.Notify, p948, (t1.Lease.LABEL[t1.Move.owner] or "An automation") .. " is moving you", 3)
			end
		end

		return v4508
	end
	t318 = {}
	t1.Win:DrawCategory({
		Name = "AUTOMATION"
	})
	t318.Play = t1.Win:DrawTab({
		Name = "Auto Play",
		Icon = "gamepad-2",
		EnableScrolling = true
	})
	t318.Order = t1.Win:DrawTab({
		Name = "Deploy Order",
		Icon = "list-ordered",
		EnableScrolling = true
	})
	t318.Target = t1.Win:DrawTab({
		Name = "Target Priority",
		Icon = "crosshair",
		EnableScrolling = true
	})
	t1.Win:DrawCategory({
		Name = "UPGRADES"
	})
	t318.Upgrade = t1.Win:DrawTab({
		Name = "Auto Upgrade",
		Icon = "wrench",
		EnableScrolling = true
	})
	t318.FarmUp = t1.Win:DrawTab({
		Name = "Farm Upgrades",
		Icon = "coins",
		EnableScrolling = true
	})
	t1.Win:DrawCategory({
		Name = "MOVEMENT"
	})
	t318.Walk = t1.Win:DrawTab({
		Name = "Auto Walk",
		Icon = "footprints",
		EnableScrolling = true
	})
	t1.Win:DrawCategory({
		Name = "PLACEMENT"
	})
	t318.Place = t1.Win:DrawTab({
		Name = "Custom Placement",
		Icon = "map-pinned",
		EnableScrolling = true
	})
	t318.Macro = t1.Win:DrawTab({
		Name = "Macro",
		Icon = "list-video",
		EnableScrolling = true
	})
	t1.Win:DrawCategory({
		Name = "ABILITIES"
	})
	t318.Ability = t1.Win:DrawTab({
		Name = "Auto Ability",
		Icon = "zap",
		EnableScrolling = true
	})
	t1.Win:DrawCategory({
		Name = "BATTLE"
	})
	t318.Battle = t1.Win:DrawTab({
		Name = "Battle",
		Icon = "swords",
		EnableScrolling = true
	})
	t318.Votes = t1.Win:DrawTab({
		Name = "Votes",
		Icon = "vote",
		EnableScrolling = true
	})
	t318.Speed = t1.Win:DrawTab({
		Name = "Auto Speed",
		Icon = "gauge",
		EnableScrolling = true
	})
	t1.Win:DrawCategory({
		Name = "MATCH"
	})
	t318.End = t1.Win:DrawTab({
		Name = "Match End",
		Icon = "flag",
		EnableScrolling = true
	})
	t318.Flow = t1.Win:DrawTab({
		Name = "Match Flow",
		Icon = "fast-forward",
		EnableScrolling = true
	})
	t318.Session = t1.Win:DrawTab({
		Name = "Session History",
		Icon = "history",
		EnableScrolling = true
	})
	t1.Win:DrawCategory({
		Name = "JOIN"
	})
	t318.Queue = t1.Win:DrawTab({
		Name = "Auto Queue",
		Icon = "list-start",
		EnableScrolling = true
	})
	t318.AltFarm = t1.Win:DrawTab({
		Name = "Alt Farm",
		Icon = "handshake",
		EnableScrolling = true
	})
	t1.Win:DrawCategory({
		Name = "EVENTS"
	})
	t318.Events = t1.Win:DrawTab({
		Name = "Thanksgiving",
		Icon = "calendar",
		EnableScrolling = true
	})
	t318.Dice = t1.Win:DrawTab({
		Name = "Dice World",
		Icon = "dices",
		EnableScrolling = true
	})
	t1.Win:DrawCategory({
		Name = "REWARDS"
	})
	t318.Claim = t1.Win:DrawTab({
		Name = "Auto Claim",
		Icon = "gift",
		EnableScrolling = true
	})
	t318.Quests = t1.Win:DrawTab({
		Name = "Quests",
		Icon = "scroll",
		EnableScrolling = true
	})
	t318.Pass = t1.Win:DrawTab({
		Name = "Season Pass",
		Icon = "crown",
		EnableScrolling = true
	})
	t1.Win:DrawCategory({
		Name = "UNITS"
	})
	t318.Summon = t1.Win:DrawTab({
		Name = "Summon",
		Icon = "sparkles",
		EnableScrolling = true
	})
	t318.Units = t1.Win:DrawTab({
		Name = "Units",
		Icon = "users",
		EnableScrolling = true
	})
	t318.Traits = t1.Win:DrawTab({
		Name = "Traits",
		Icon = "wand-sparkles",
		EnableScrolling = true
	})
	t1.Win:DrawCategory({
		Name = "SHOPS"
	})
	t318.Shop = t1.Win:DrawTab({
		Name = "Shops",
		Icon = "shopping-cart",
		EnableScrolling = true
	})
	t318.Items = t1.Win:DrawTab({
		Name = "Crates",
		Icon = "package-open",
		EnableScrolling = true
	})
	t1.Win:DrawCategory({
		Name = "MODS"
	})
	t318.PlayerMods = t1.Win:DrawTab({
		Name = "Player Mods",
		Icon = "person-standing",
		EnableScrolling = true
	})
	t1.Win:DrawCategory({
		Name = "VISUALS"
	})
	t318.Esp = t1.Win:DrawTab({
		Name = "ESP",
		Icon = "eye",
		EnableScrolling = true
	})
	t318.Grids = t1.Win:DrawTab({
		Name = "Grids",
		Icon = "grid-3x3",
		EnableScrolling = true
	})
	t1.Win:DrawCategory({
		Name = "WEBHOOKS"
	})
	t318.Webhook = t1.Win:DrawTab({
		Name = "Webhook",
		Icon = "send",
		EnableScrolling = true
	})
	t1.Win:DrawCategory({
		Name = "SETTINGS"
	})
	t318.Settings = t1.Win:DrawTab({
		Name = "Settings",
		Icon = "settings",
		EnableScrolling = true
	})
	v4339 = function(p949, p950, p951, p952, p953, p954, p955)
		t1._track(p949, p951 .. "Color")

		local v4511 = t15[p951 .. "Color"]
		local v4512 = p949:AddColorPicker({
			Name = p950 .. " Color",
			Default = Color3.fromRGB(t1._n(v4511 and v4511[1], 255), t1._n(v4511 and v4511[2]), t1._n(v4511 and v4511[3])),
			Callback = function(p956)
				if typeof(p956) ~= "Color3" then
					return
				end

				t15[p951 .. "Color"] = {
					math.floor(p956.R * 255 + 0.5),
					math.floor(p956.G * 255 + 0.5),
					math.floor(p956.B * 255 + 0.5)
				}
				t1._saveSoon()
				t1._wake(p953 or "esp")
			end
		})

		t1._ctl[p951 .. "Color"] = {
			SetValue = function(p957, p958)
				if type(p958) == "table" then
					pcall(function()
						v4512:SetValue(Color3.fromRGB(t1._n(p958[1]), t1._n(p958[2]), t1._n(p958[3])))
					end)
				end
			end
		}
		t1._toggle(p949, p950, p951, p952, function()
			t1._wake(p953 or "esp")
		end)

		if p955 then
			p955(p949)
		end

		t1._slider(p949, p954 or p950 .. " Transparency", 0, 90, p951 .. "Transparency", nil, function()
			t1._wake(p953 or "esp")
		end, "%")
	end

	local function v4513(p959, p960, p961, p962)
		t1._track(p959, p961)

		local v4514 = t15[p961]
		local v4515 = p959:AddColorPicker({
			Name = p960,
			Default = Color3.fromRGB(t1._n(v4514 and v4514[1], 255), t1._n(v4514 and v4514[2]), t1._n(v4514 and v4514[3])),
			Callback = function(p963)
				if typeof(p963) ~= "Color3" then
					return
				end

				t15[p961] = {
					math.floor(p963.R * 255 + 0.5),
					math.floor(p963.G * 255 + 0.5),
					math.floor(p963.B * 255 + 0.5)
				}
				t1._saveSoon()
				t1._wake(p962 or "esp")
			end
		})

		t1._ctl[p961] = {
			SetValue = function(p964, p965)
				if type(p965) == "table" then
					pcall(function()
						v4515:SetValue(Color3.fromRGB(t1._n(p965[1]), t1._n(p965[2]), t1._n(p965[3])))
					end)
				end
			end
		}
	end

	do
		local t334 = {
			"Save For Top Pick",
			"Skip Late Farms"
		}
		local v4517 = t318.Play:DrawSection({
			Name = "Smart Deploy",
			Position = "left"
		})

		t1._status(v4517, v4334("AutoPlay"), v4335(t1.Play.owner))
		t1.registerStatus({
			para = v4517:AddParagraph({
				Title = "Placement Queue",
				Content = "[IDLE]"
			}),
			on = v4334("AutoPlay"),
			idle = "[IDLE]",
			live = t1.Play.queueText
		})
		t1._bar(v4517, "Unit", v4334("AutoPlay"), t1._cashBar(t1.Play.owner))
		t1._preset(v4517, "Play Preset", "PlayPreset", {
			Blatant = {
				DeployActions = t334,
				CashReserve = 0,
				DeployDelay = {
					Min = 0,
					Max = 0
				},
				UnitSpacing = 0
			},
			Economy = {
				DeployActions = { "Skip Late Farms" },
				CashReserve = 0,
				DeployDelay = {
					Min = 0,
					Max = 0
				},
				UnitSpacing = 0
			},
			["Damage Rush"] = {
				DeployActions = {},
				CashReserve = 0,
				DeployDelay = {
					Min = 0,
					Max = 0
				},
				UnitSpacing = 0
			},
			Humanized = {
				DeployActions = t334,
				CashReserve = 0,
				DeployDelay = {
					Min = 1,
					Max = 3
				},
				UnitSpacing = 0.3
			}
		}, {
			"DeployActions",
			"CashReserve",
			"DeployDelay",
			"UnitSpacing"
		}, "Placement only; the order units go in is set in Deploy Order. Every preset places on the picked Pattern. Blatant (recommended): no waits. Economy: no new farms late in the match. Damage Rush: no deploy actions. Humanized: 1-3 seconds between placements with Unit Spacing 0.3.")
		t1._toggle(v4517, "Enable Deployment", "AutoPlay", "Places your equipped units with the hotbar's own TryPlaceTroop, exactly as the unit button sends it, on ground the game's own placement check accepts (ground container, no cover, no obstruction). The game has no reach rule, so your character never moves. Each placement is confirmed by the new unit appearing.", v4333("play"))

		local u4518 = t1._set(t15.SmartDeployPaths)

		t1._dropdown(v4517, "Pattern", t18.PATTERN_LIST, "GridDesign", false, "The tiling Smart Deploy places ground units on, laid over the whole Deploy Coverage on ground the game accepts and drawn by Valid Spots. Honeycomb (recommended): hexagons, the tightest packing. Square: a straight grid. Diamond: the grid turned 45 degrees. Brick: wide tiles in offset rows. Triangle: alternating triangles. Random: any open ground inside Deploy Coverage, no tiles.", function()
			table.clear(t1.Play.fails)
			t1.Plan.previewSpot = nil
			t1._wake("play")
			t1._wake("esp")
		end)
		t1._dropdown(v4517, "Deploy Paths", { t1.Paths.AUTO }, "SmartDeployPaths", true, "Lanes Smart Deploy places on and scores (the path ESP numbers them at their entry). Auto (All Paths): every lane, busier lanes weigh more. Picking lanes limits placement, scoring and Deploy Coverage to them. A saved lane this map lacks falls back to Auto here and stays saved for maps that have it.", function(p966)
			if t1._has(p966, t1.Paths.AUTO) and #p966 > 1 then
				if u4518[t1.Paths.AUTO] then
					local smartDeployPaths = {}

					for _, v in ipairs(p966) do
						if v ~= t1.Paths.AUTO then
							smartDeployPaths[#smartDeployPaths + 1] = v
						end
					end

					t15.SmartDeployPaths = smartDeployPaths
				else
					t15.SmartDeployPaths = { t1.Paths.AUTO }
				end

				task.defer(pcall, t1.Play.refreshPaths)
			end

			u4518 = t1._set(t15.SmartDeployPaths)
			table.clear(t1.Play.fails)
			t1._wake("play")
			t1._wake("esp")
		end, true)
		t1.Play.refreshPaths = function()
			local v4522 = t1.Paths.count()
			local t335 = { t1.Paths.AUTO }

			if v4522 == 1 then
				t335 = { "Path 1" }
			end

			if v4522 > 1 then
				for i = 1, v4522 do
					t335[#t335 + 1] = "Path " .. i
				end
			end

			local t336 = {}
			local v4526 = true
			local SmartDeployPaths = type(t15.SmartDeployPaths) == "table" and t15.SmartDeployPaths or {}

			for _, SmartDeployPath in ipairs(SmartDeployPaths) do
				if table.find(t335, SmartDeployPath) then
					t336[SmartDeployPath] = true
				else
					v4526 = false
				end
			end

			if not v4526 or next(t336) == nil then
				t336 = {
					[t335[1]] = true
				}
			end

			u4518 = t336
			t1._refreshValues(t1._ctl.SmartDeployPaths, t335, t336)
		end
		t1.Play.useSaved = function(p967)
			t15.PlaceMode = p967 and "Set Positions" or "Smart Deploy"
			table.clear(t1.Play.fails)
			t1._wake("play")
		end
		t1._dropdown(v4517, "Deploy Actions", t334, "DeployActions", true, "Save For Top Pick: waits for Money for the next unit in order instead of buying cheaper ones. Skip Late Farms: no new farms when fewer than 6 waves remain (they would not pay back). Nothing selected = none of these.", v4333("play"))
		t1._toggle(v4517, "Use Saved Positions", "UseSavedPositions", "On: units with a saved spot on this map (Placement > Custom Placement) go there; the rest use Smart Deploy.", t1.Play.useSaved)
		t1._slider(v4517, "Cash Reserve", 0, 100000, "CashReserve", "Match Money kept back when placing.", nil, " Money")
		t1._slider(v4517, "Unit Spacing", -1, 1, "UnitSpacing", "Space between units, by their size, in the Honeycomb and on Valid Spots. -1 = inside each other, 0 = edge to edge, 1 = double the space.", v4333("play", "esp"), "", 1)
		t1._range(v4517, "Deploy Delay", "DeployDelay", "Random wait between placements, rolled once per placement; the status counts down. 0-0 = no wait.")
		t1._restore(v4517, "Smart Deploy")
	end

	do
		local function v4530()
			table.clear(t1.Play.fails)
			t1._wake("play")
			t1._wake("esp")
		end

		local v4531 = t318.Play:DrawSection({
			Name = "Deploy Coverage",
			Position = "right"
		})

		t1._status(v4531, function()
			return t15.EspCoverage == true
		end, function()
			local v4532 = "[ACTIVE] " .. t1.Cover.text()

			if t1.Match.state() == "MATCH" then
				v4532 ..= t1.Plan.coverText()
			end

			return v4532
		end)
		t1._preset(v4531, "Coverage Preset", "CoveragePreset", {
			["Whole Lane"] = {
				DeployCoverage = 100,
				CoverageQuick = "100%",
				CoverageFrom = "Front"
			},
			["Front Half"] = {
				DeployCoverage = 50,
				CoverageQuick = "50%",
				CoverageFrom = "Front"
			},
			["Middle Half"] = {
				DeployCoverage = 50,
				CoverageQuick = "50%",
				CoverageFrom = "Center"
			},
			["Base Guard"] = {
				DeployCoverage = 50,
				CoverageQuick = "50%",
				CoverageFrom = "Last"
			}
		}, {
			"DeployCoverage",
			"CoverageQuick",
			"CoverageFrom"
		}, "Whole Lane (recommended): units spread over the whole road. Front Half: the first half, where enemies enter. Middle Half: the middle half. Base Guard: the half right before your base.")
		v4339(v4531, "Deploy Coverage", "EspCoverage", "Draws the covered stretch of each lane on the road; lanes Deploy Paths leaves out are drawn dim. Only you see it; it never blocks placement.", nil, "Coverage Transparency")
		t1._segmented(v4531, "Coverage From", t3, "CoverageFrom", "Which end the covered share starts from. Front: where enemies enter. Center: the middle. Last: right before your base.", v4530)
		t1._segmented(v4531, "Coverage Amount", t4, "CoverageQuick", "Quick Deploy Coverage: sets the slider below to 25, 50, 75 or 100% of each lane.", function(p968)
			t15.DeployCoverage = tonumber(tostring(p968):match("%d+")) or 100

			local DeployCoverage = t1._ctl.DeployCoverage

			if DeployCoverage then
				DeployCoverage:SetValue(t15.DeployCoverage)
			end

			v4530()
		end)
		t1._slider(v4531, "Deploy Coverage", 10, 100, "DeployCoverage", "How much of each lane Smart Deploy defends, from the side picked in Coverage From. 30% = damage units only go where they cover the first 30% of the road, and the whole block stays there. 100 = the whole lane.", v4530, "%")
		t1._restore(v4531, "Deploy Coverage", v4530)
	end

	do
		local v4534 = t318.Play:DrawSection({
			Name = "Placement Queue",
			Position = "right"
		})

		t1._status(v4534, v4334("SmartDeployPreview"), function()
			local shown = t1.Plan.shown

			if shown and shown.text then
				return "[SHOWING] " .. tostring(shown.text):gsub("\n", " | ")
			end

			if t1.Match.state() == "MATCH" then
				return "[WAITING] Awaiting Pick | Smart Deploy"
			end

			return "[WAITING] Awaiting Match"
		end)

		local function v4536(p969, p970)
			local function v4537()
				return {
					SmartDeployPreviewShow = table.clone(p969),
					SmartDeployPreviewTransparency = p970
				}
			end

			return v4537
		end

		t1._preset(v4534, "Placement Queue Preset", "PlacementQueuePreset", {
			["Highlight And Text"] = v4536({
				"Highlight",
				"Text"
			}, 50),
			["Highlight Only"] = v4536({ "Highlight" }, 50),
			["Text Only"] = v4536({ "Text" }, 50),
			Faint = v4536({
				"Highlight",
				"Text"
			}, 80)
		}, {
			"SmartDeployPreviewShow",
			"SmartDeployPreviewTransparency"
		}, "Highlight And Text (recommended): the next unit outlined on its spot with its name and reason above it. Highlight Only: just the outline. Text Only: just the label. Faint: both, with the model nearly see-through.")
		t1._track(v4534, "SmartDeployPreviewColor")

		local SmartDeployPreviewColor = t15.SmartDeployPreviewColor
		local v4539 = v4534:AddColorPicker({
			Name = "Placement Queue Color",
			Default = Color3.fromRGB(t1._n(SmartDeployPreviewColor and SmartDeployPreviewColor[1], 255), t1._n(SmartDeployPreviewColor and SmartDeployPreviewColor[2]), t1._n(SmartDeployPreviewColor and SmartDeployPreviewColor[3])),
			Callback = function(p971)
				if typeof(p971) ~= "Color3" then
					return
				end

				t15.SmartDeployPreviewColor = {
					math.floor(p971.R * 255 + 0.5),
					math.floor(p971.G * 255 + 0.5),
					math.floor(p971.B * 255 + 0.5)
				}
				t1._saveSoon()
				pcall(t1.Plan.extras)
			end
		})

		t1._ctl.SmartDeployPreviewColor = {
			SetValue = function(p972, p973)
				if type(p973) == "table" then
					pcall(function()
						v4539:SetValue(Color3.fromRGB(t1._n(p973[1]), t1._n(p973[2]), t1._n(p973[3])))
					end)
				end
			end
		}
		t1._toggle(v4534, "Enable Placement Queue", "SmartDeployPreview", "Shows the next unit Smart Deploy will place, on the exact spot it picked.", function(p974)
			if not p974 then
				t1.Plan.hide()
			end

			t1._wake("play")
		end)
		t1._dropdown(v4534, "Queue Preview Style", {
			"Highlight",
			"Text"
		}, "SmartDeployPreviewShow", true, "Highlight: outlines the model in your Placement Queue Color. Text: the unit and why it picked that spot.", function()
			pcall(t1.Plan.extras)
		end, true)
		t1._slider(v4534, "Queue Preview Transparency", 0, 90, "SmartDeployPreviewTransparency", "How see-through the Show Placement Queue model is. 0 = as solid as the unit itself, 90 = nearly invisible. The label above it stays solid.", function()
			t1.Plan.fade()
		end, "%")
		t1._restore(v4534, "Placement Queue", function()
			if not t15.SmartDeployPreview then
				t1.Plan.hide()
			end

			pcall(t1.Plan.extras)
			pcall(t1.Plan.fade)
			t1._wake("play")
		end)
	end

	local v4540 = t318.Walk:DrawSection({
		Name = "Auto Walk",
		Position = "left"
	})

	t1._status(v4540, v4334("AutoWalk"), v4335(t1.AutoWalk.owner))
	t1._preset(v4540, "Walk Preset", "WalkPreset", {
		Centre = function()
			return {
				WalkUnits = table.clone(t15.WalkUnitsSeen),
				WalkRange = {
					Min = 0,
					Max = 0
				},
				WalkDelay = {
					Min = 0,
					Max = 0
				}
			}
		end,
		Natural = function()
			return {
				WalkUnits = table.clone(t15.WalkUnitsSeen),
				WalkRange = {
					Min = 40,
					Max = 90
				},
				WalkDelay = {
					Min = 1,
					Max = 3
				}
			}
		end
	}, {
		"WalkUnits",
		"WalkRange",
		"WalkDelay"
	}, "Centre (recommended): walks straight to each unit's centre. Natural: a 1-3 s pause, then a random spot 40-90% of that unit's range away from it.")
	t1._toggle(v4540, "Enable Auto Walk", "AutoWalk", "Walks your character to the unit the newest Walk To action was for (its exact centre, or a spot in its range with Walk Range), jumping over anything in the way. If the walk gets cut off (you move, a respawn, a turkey or gift hunt or Auto Queue needs the character), it walks there again.", function(p975)
		if not p975 then
			t1.AutoWalk.interrupt()
		end

		t1._wake("autowalk")
	end)
	t1._dropdown(v4540, "Walk To", t1.AutoWalk.LIST, "WalkTo", true, "Which actions your character walks to. Placement: each unit you place. Upgrade: each unit upgraded. Ability: each unit whose ability is used. Target Change: each unit whose targeting changes. Sell: the spot of each unit sold. The newest one wins.", v4333("autowalk"), true)
	t1.AutoWalk.unitDrop = t1._dropdown(v4540, "Walk Units", type(t15.WalkUnitsSeen) == "table" and #t15.WalkUnitsSeen > 0 and table.clone(t15.WalkUnitsSeen) or { "" }, "WalkUnits", true, "Your equipped units. Auto Walk walks only for Walk To actions on the picked units; an action on any other unit is skipped. Every unit is picked at first, and a unit you equip joins while all are picked. Nothing picked = waiting.", function()
		if t1.Move.owner == "autowalk" then
			pcall(function()
				t1._moveEnd:Fire()
			end)
		end

		t1._wake("autowalk")
	end)
	t1._range(v4540, "Walk Range", "WalkRange", "Where around the unit you walk to, in % of that unit's own range: a random spot that far from its centre, rolled once per action. 0-0 = the exact centre. 50-100 = somewhere between half and the edge of its range.")
	t1._range(v4540, "Walk Delay", "WalkDelay", "Random wait before each walk starts, rolled once per walk; the status counts down. 0-0 = walk right away.")
	t1._restore(v4540, "Auto Walk", function()
		t1._wake("autowalk")
	end)

	do
		local v4541 = t318.Order:DrawSection({
			Name = "Deploy Priority",
			Position = "left"
		})

		t1._status(v4541, function()
			return t15.CustomPriority == true
		end, t1.Play.priorityText)

		local t337 = {
			["Loadout Order"] = {
				fill = true
			},
			["One Of Each"] = {
				fill = false
			},
			["Farms First"] = {
				roles = {
					Farm = 1,
					Damage = 2,
					Support = 3
				},
				fill = true
			},
			["Damage First"] = {
				roles = {
					Damage = 1,
					Support = 2,
					Farm = 3
				},
				fill = true
			},
			["Damage, Then Farms"] = {
				roles = {
					Damage = 1,
					Farm = 2,
					Support = 3
				},
				fill = true
			},
			["Strongest First"] = {
				sort = "dps",
				fill = true
			},
			["Cheapest First"] = {
				sort = "cheap",
				fill = true
			},
			["Priciest First"] = {
				sort = "pricey",
				fill = true
			},
			["No Farms"] = {
				roles = {
					Damage = 1,
					Support = 2
				},
				skip = {
					Farm = true
				},
				fill = true
			}
		}

		local function orderValues(p976)
			local loadoutOrder = t337[p976] or t337["Loadout Order"]
			local v4545 = t1.Match.slots()
			local t338 = {}

			for _, v in ipairs(v4545) do
				if t1.Play.rarityOk(v.id) and (not loadoutOrder.skip or not loadoutOrder.skip[v.role]) then
					t338[#t338 + 1] = v
				end
			end

			table.sort(t338, function(p977, p978)
				if loadoutOrder.roles then
					local v4549 = loadoutOrder.roles[p977.role] or 9
					local v4550 = loadoutOrder.roles[p978.role] or 9

					if v4549 ~= v4550 then
						return v4549 < v4550
					end
				end

				if loadoutOrder.sort == "dps" then
					local v4551 = t1._n(t1.Data.profile(p977.id, p977.entry).dps)
					local v4552 = t1._n(t1.Data.profile(p978.id, p978.entry).dps)

					if v4551 ~= v4552 then
						return v4551 > v4552
					end
				elseif loadoutOrder.sort then
					local v4553 = t1.Data.placeCost(p977.id)
					local v4554 = t1.Data.placeCost(p978.id)

					if v4553 ~= v4554 then
						if loadoutOrder.sort == "cheap" then
							return v4553 < v4554
						end

						return v4553 > v4554
					end
				end

				return p977.slot < p978.slot
			end)

			local SlotPri = v4492("SlotPri", "EXCLUDE")

			for i = 1, 6 do
				SlotPri["SlotPri" .. i] = tostring(i)
			end

			for _, v in ipairs(v4545) do
				SlotPri["SlotPri" .. v.slot] = "EXCLUDE"
			end

			for i, v in ipairs(t338) do
				SlotPri["SlotPri" .. v.slot] = tostring(i)
			end

			SlotPri.DeployFill = loadoutOrder.fill and "Fill" or "Spread"
			SlotPri.CustomPriority = true

			return SlotPri
		end

		t1.Play.orderValues = orderValues

		local handlers = {}

		for k in pairs(t337) do
			handlers[k] = function()
				return orderValues(k)
			end
		end

		t1._loadoutPresets.DeployPreset = handlers
		t1._preset(v4541, "Deploy Order Preset", "DeployPreset", handlers, v4489("SlotPri"), "Numbers your equipped units in this order and turns Enable Deploy Priority on; only the rarities picked below, the rest EXCLUDE. Each preset also sets Slot Fill when you pick it (Fill: each unit to its limit before the next; Spread: one copy of each per round); change Slot Fill afterwards and it stays. Your Slot Limits stay. Loadout Order: slot 1 to its limit, then slot 2. One Of Each: one copy of every unit, then the next round. Farms First: every farm, then damage, then support. Damage First: damage, support, then farms. Damage, Then Farms: damage, farms, then support. Strongest First: highest DPS first. Cheapest First: the cheapest unit to its limit, then the next cheapest. Priciest First: most expensive first. No Farms: farms EXCLUDE.")
		t1.Play.applyRarities = function()
			if t1._loadingCfg then
				t1._wake("status")

				return
			end

			if not handlers[t15.DeployPreset] then
				t1._applyingPreset = true
				t15.DeployPreset = "Loadout Order"
				t1._setControl("DeployPreset", "Loadout Order")
				t1._applyingPreset = false
			end

			local v4563 = handlers[t15.DeployPreset]()

			v4563.CustomPriority = nil
			t1._applyValues(v4563)
			t1._wake("play")
			t1._wake("status")
		end
		t1.Play.refreshRarities = function(p979)
			local rarityDrop = t1.Play.rarityDrop

			if not rarityDrop then
				return
			end

			local v4565, v4566 = t1.Play.rarities()
			local DeployRarities = t15.DeployRarities
			local DeployRaritiesSeen = t15.DeployRaritiesSeen

			if not (v4566 or p979 or not (#DeployRaritiesSeen > 0)) then
				return
			end

			local v4569 = #DeployRaritiesSeen == 0

			if not v4569 then
				v4569 = true

				local v4570, v4571, v4572 = ipairs(DeployRaritiesSeen)
				local v4573 = geniter(v4570, v4571, v4572)

				while true do
					local v4574 = table.pack(v4573())

					if not v4574[1] then
						break
					elseif not table.find(DeployRarities, v4574[3]) then
						v4569 = false

						break
					end
				end
			end

			local deployRarities = {}

			if v4569 then
				deployRarities = table.clone(v4565)
			else
				local v4576, v4577, v4578 = ipairs(DeployRarities)

				for _, v in v4576, v4577, v4578 do
					if not v4566 or table.find(v4565, v) then
						deployRarities[#deployRarities + 1] = v
					end
				end
			end

			local function v4581(p980)
				for _, v in ipairs(v4565) do
					if #p980 > 0 and not table.find(p980, v) then
						return table.concat(p980, ",")
					end
				end

				return "*"
			end

			local v4584 = v4581(DeployRarities)
			local v4585 = table.clone(v4565)

			t15.DeployRarities = deployRarities
			t15.DeployRaritiesSeen = v4585
			t1._refreshValues(rarityDrop, v4565, t1._set(deployRarities))

			if table.concat(deployRarities, ",") ~= table.concat(DeployRarities, ",") then
				t1._saveSoon()
			end

			if p979 or v4581(deployRarities) ~= v4584 then
				t1.Play.applyRarities()
			end
		end
		t1.Play.rarityDrop = t1._dropdown(v4541, "Deploy Order Rarities", t1.Play.rarities(), "DeployRarities", true, "Only places equipped units of these rarities. Pick Legendary alone for Only Legendary. None picked = every rarity.", t1.Play.applyRarities, true)
		t1._toggle(v4541, "Enable Deploy Priority", "CustomPriority", "Places slots by the numbers below: 1 first, EXCLUDE never, each up to its limit. Off = a balanced order (damage first, then farms, then the rest).", v4333("play"))
		t1._segmented(v4541, "Slot Fill", {
			"Fill",
			"Spread"
		}, "DeployFill", "Fill: every copy of the top slot (Slot Limit, else the game's limit) before the next slot gets one, saving for it when cash is short instead of buying a cheaper unit; a slot at its limit, refused or with no open spot hands the turn on. Spread: one copy of each in order, then repeat. Nothing picked = Spread. Works with Deploy Priority on (its numbers) or off (Auto Play's own order).", v4333("play"), true)
		t1.Play.limitDrops = {}

		for i = 1, 6 do
			local v4587 = t1._slotGroup(v4541, i, "HideEmptyDeploySlots")

			t1._slotPara(v4587, i, v4334("CustomPriority"), function()
				return t1.Play.slotHeader(i, true)
			end)
			t1._dropdown(v4587, "Slot " .. i .. " Priority", t333, "SlotPri" .. i, false, i == 1 and "1 is placed first. EXCLUDE never places this slot." or nil, v4333("play"), true)

			local t339 = { tostring(t15["SlotLimit" .. i]):find("^Game Limit") and t15["SlotLimit" .. i] or "Game Limit" }

			for i2 = 1, 20 do
				t339[#t339 + 1] = tostring(i2)
			end

			t1.Play.limitDrops[i] = t1._dropdown(v4587, "Slot " .. i .. " Limit", t339, "SlotLimit" .. i, false, i == 1 and "Most copies of this slot's unit, with Enable Deploy Priority on or off. Game Limit | N is that unit's own deploy limit here, as the game counts it (its placement limit)." or nil, v4333("play"), true)
		end

		t1._slider(v4541, "Top Pick Wait", 0, 120, "TopPickWait", "Seconds to save for the top unit before buying the next one (with Save For Top Pick). 0 = wait for it.", nil, " s")
		v4332(v4541, "HideEmptyDeploySlots")
		t1._restore(v4541, "Deploy Priority", function()
			t15.DeployRaritiesSeen = {}
			t1.Play.refreshRarities(true)
		end)
	end

	do
		local v4590 = t318.Target:DrawSection({
			Name = "Target Priority",
			Position = "left"
		})

		t1._status(v4590, v4334("AutoTarget"), v4335(t1.Target.owner))

		local RULES = t1.Target.RULES

		local function v4592(...)
			local t340 = { ... }
			local t341 = {}

			for _, v in ipairs(RULES) do
				if not table.find(t340, v) then
					t341[#t341 + 1] = v
				end
			end

			return t341
		end
		local function v4597(p981, p982, p983)
			return v4492("SlotTarget", p981, {
				SmartTargetRules = p982,
				SmartLeakPct = p983,
				SmartSwitchHold = 1500,
				TargetDelay = {
					Min = 0,
					Max = 0
				}
			})
		end

		local t342 = {
			["All Smart"] = v4597("Smart", v4592(), 80),
			["Smart Boss Focus"] = v4597("Smart", v4592("Low Health Swarm: Weakest"), 80),
			["Smart Leak Guard"] = v4597("Smart", v4592(), 70),
			["All First"] = v4597("First", v4592(), 80),
			["All Strongest"] = v4597("Strongest", v4592(), 80),
			["All Last"] = v4597("Last", v4592(), 80)
		}
		local SlotTarget = v4489("SlotTarget")

		for _, v in ipairs({
			"SmartTargetRules",
			"SmartLeakPct",
			"SmartSwitchHold",
			"TargetDelay"
		}) do
			SlotTarget[#SlotTarget + 1] = v
		end

		t1._preset(v4590, "Target Preset", "TargetPreset", t342, SlotTarget, "All Smart (recommended): each unit picks from the enemies in its own range with every Smart Rule on. Boss Focus: no Weakest. Leak Guard: Leaking Enemy fires at 70%.")
		t1._toggle(v4590, "Enable Targeting", "AutoTarget", "Sets each slot's target mode on every placed unit with the unit panel's own cycle button (ChangeTargetting), one step at a time until the unit shows the picked mode. The modes are learned from your units as they show them. Farms are left alone.", v4333("target"))

		local t343 = { "Smart" }

		for _, v in ipairs(t1.Target.modes()) do
			t343[#t343 + 1] = v
		end

		for i = 1, 6 do
			local v4606 = t1._slotGroup(v4590, i, "HideEmptyTargetSlots")

			t1._slotPara(v4606, i, v4334("AutoTarget"), function()
				return t1.Play.slotHeader(i) .. "\n" .. t1.Target.slotText(i)
			end)
			t1._dropdown(v4606, "Slot " .. i .. " Target", t343, "SlotTarget" .. i, false, i == 1 and "Smart: each attack unit picks a mode from the enemies in its own range, by the Smart Rules. The list is the modes learned from your units (the usual cycle until a unit shows its own)." or nil, v4333("target"), true)
		end

		t1._dropdown(v4590, "Smart Rules", RULES, "SmartTargetRules", true, "Checked in this order: Last Unit Before Base, Leaking Enemy, Boss In Range (Split Bosses), Flying, Area/Swarm, else First. Area units take Strongest only when the boss is alone in range. Weakest is for single-target units in a crowd of low-health enemies. Split Bosses: the highest-DPS unit on each boss takes Strongest and the rest stay First. All off: First.", v4333("target"))
		t1._slider(v4590, "Leak Threshold", 50, 95, "SmartLeakPct", "Lane progress at which Leaking Enemy sends a unit to First.", v4333("target"), "%")
		t1._slider(v4590, "Switch Hold", 500, 5000, "SmartSwitchHold", "How long a new Smart mode must stay best before the unit switches. Each unit still changes at most once every 3 s.", v4333("target"), " ms")
		t1._range(v4590, "Target Delay", "TargetDelay", "Random wait between target changes, rolled once per change.")
		v4332(v4590, "HideEmptyTargetSlots")
		t1._restore(v4590, "Target Priority")
	end

	do
		local t344 = {
			"Farms Early",
			"Skip Late Farm Upgrades"
		}
		local v4608 = t318.Upgrade:DrawSection({
			Name = "Auto Upgrade",
			Position = "left"
		})

		t1._status(v4608, v4334("AutoUpgrade"), v4335(t1.Upg.owner))
		t1.registerStatus({
			para = v4608:AddParagraph({
				Title = "Upgrade Queue",
				Content = "[IDLE]"
			}),
			on = v4334("AutoUpgrade"),
			idle = "[IDLE]",
			live = t1.Upg.queueText
		})
		t1._bar(v4608, "Upgrade", v4334("AutoUpgrade"), t1._cashBar(t1.Upg.owner))
		t1._preset(v4608, "Upgrade Preset", "UpgradePreset", {
			Instant = {
				UpgradeReserve = 0,
				UpgradeDelay = {
					Min = 0,
					Max = 0
				}
			},
			["Keep A Buffer"] = {
				UpgradeReserve = 1000,
				UpgradeDelay = {
					Min = 0,
					Max = 0
				}
			},
			Humanized = {
				UpgradeReserve = 0,
				UpgradeDelay = {
					Min = 1,
					Max = 3
				}
			}
		}, {
			"UpgradeReserve",
			"UpgradeDelay"
		}, "Spending only; when upgrades run is Upgrade Timing, a custom order is Upgrade Priority. Instant (recommended): upgrades the moment the Money is there. Keep A Buffer: always keeps 1,000 Money back. Humanized: 1-3 seconds between upgrades.")
		t1._toggle(v4608, "Enable Auto Upgrade", "AutoUpgrade", "Upgrades placed units with the unit panel's own UpgradeTroop at the game's own price (GetNextLevelPrice) and confirms the unit's level rose. Runs on its own: the most damage or farm income gained per Money first, every unit to its last level. Upgrade Priority is optional and sets a custom order.", v4333("upgrade"))
		t1._dropdown(v4608, "Upgrade Timing", {
			"Best Value",
			"Place All First",
			"Deploy First",
			"Upgrade While Deploying",
			"Upgrade First"
		}, "UpgradeTiming", false, "Best Value (recommended): each time cash comes in, it goes to whichever buys more: a new copy of Auto Play's next unit or the next upgrade (damage or farm income per second gained, per cash); the other keeps that price back. Your first unit and support units place first, and farms win while they still pay back. Place All First: no upgrade until every unit Auto Play places is at its deploy limit (your Slot Limit, else the game's own limit; EXCLUDE and Deploy Order Rarities count as done); a unit with no open spot never holds it. Deploy First: upgrades whenever Auto Play cannot place right now, only with the Money beyond the unit it saves for. Upgrade While Deploying: both spend what they can afford; an affordable unit with an open spot goes first. Deploy Priority only orders Auto Play's units and Upgrade Priority only orders upgrades; this setting alone splits the Money between them. Upgrade First: Auto Play waits until nothing is left to upgrade (after the first unit).", v4333("upgrade", "play"))
		t1._slider(v4608, "Upgrade Money Reserve", 0, 100000, "UpgradeReserve", "Match Money kept back when upgrading.", nil, " Money")
		t1._range(v4608, "Upgrade Delay", "UpgradeDelay", "Random wait between upgrades, rolled once per upgrade.")
		t1._restore(v4608, "Auto Upgrade")

		local v4609 = t318.FarmUp:DrawSection({
			Name = "Farm Upgrades",
			Position = "left"
		})

		t1._status(v4609, v4334("AutoUpgrade"), t1.Upg.farmText)
		t1._bar(v4609, "Farm", v4334("AutoUpgrade"), function()
			local _farmBar = t1.Upg._farmBar

			if _farmBar then
				return _farmBar[1], _farmBar[2]
			end
		end)
		t1._dropdown(v4609, "Farm Upgrade Mode", {
			"Payback",
			"Farms First",
			"Never"
		}, "FarmUpgradeMode", false, "How Auto Upgrade treats farms. Payback (recommended): farms take their turn in the upgrade order, and Farm Rules keep them to waves where they pay back. Farms First: farms upgrade before other units (inside each Upgrade Priority group while it is on). Never: farms are never upgraded.", v4333("upgrade"))

		local v4611 = t1.Data.farms()
		local v4612 = t1._dropdown(v4609, "Farm Units", #v4611 > 0 and v4611 or { "" }, "UpgradeFarmUnits", true, "Every farm unit in the game; Auto Upgrade upgrades only the picked farms you have placed. All picked by default; untick a farm to leave it at its level. Nothing selected = waiting.", v4333("upgrade"), true)

		t1._liveMulti("UpgradeFarmUnits", v4611, v4612)
		t1.Upg.farmDrop = v4612
		t1._dropdown(v4609, "Farm Rules", t344, "UpgradeActions", true, "Farms Early: Balanced upgrades farms first until Farms Early Until Wave. Skip Late Farm Upgrades: no farm upgrades in the last Skip Farms In Last Waves waves.", v4333("upgrade"))
		t1._slider(v4609, "Farms Early Until Wave", 1, 50, "FarmsEarlyWave", "The last wave Farms Early puts farms first.", v4333("upgrade"))
		t1._slider(v4609, "Skip Farms In Last Waves", 1, 20, "SkipLateFarmWaves", "Skip Late Farm Upgrades stops farm upgrades during the match's last this many waves.", v4333("upgrade"))
		t1._restore(v4609, "Farm Upgrades")
	end

	do
		local v4613 = t318.Upgrade:DrawSection({
			Name = "Upgrade Priority",
			Position = "right"
		})

		local function v4614()
			return t15.AutoUpgrade == true and t15.UpgradePriority == true
		end

		t1._status(v4613, v4614, t1.Upg.priorityText)

		local t345 = {}

		for i = 1, 6 do
			t345[i] = tostring(i)
		end

		t345[#t345 + 1] = "OFF"

		local function v4617(p984, p985)
			local t346 = {}
			local v4619 = table.clone(t1.Match.slots())
			local v4620 = table.clone(v4619)

			table.sort(v4620, function(p986, p987)
				return t1._n(t1.Data.profile(p986.id, p986.entry).dps) > t1._n(t1.Data.profile(p987.id, p987.entry).dps)
			end)

			local t347 = {}

			for i, v in ipairs(v4620) do
				t347[v.slot] = i
			end

			for i = 1, 6 do
				t346["SlotUpgPri" .. i] = tostring(i)
			end

			for _, v in ipairs(v4619) do
				local v4627 = p984(v, t347[v.slot] or v.slot)
				local v4628 = "SlotUpgPri" .. v.slot
				local v4629 = v4627 == "OFF" and "OFF"

				if not v4629 then
					v4629 = tostring(math.clamp(tonumber(v4627) or 1, 1, 6))
				end

				t346[v4628] = v4629
			end

			t346.UpgradeStrategy = p985 or "Balanced"
			t346.UpgradePriority = true

			return t346
		end
		local function v4630(p988)
			local function v4631(p989)
				return p988[p989.role] or 3
			end

			return v4631
		end
		local function v4632(p990)
			return p990.slot
		end

		local SlotUpgPri = v4489("SlotUpgPri")

		SlotUpgPri[#SlotUpgPri + 1] = "UpgradeStrategy"

		local function v4634()
			return 1
		end

		local upgradeOrderPreset = {
			["Best Value"] = function()
				return v4617(v4634, "Balanced")
			end,
			["Top Carry"] = function()
				return v4617(v4634, "Strongest First")
			end,
			["Farms First"] = function()
				return v4617(v4630({
					Farm = 1,
					Damage = 2,
					Support = 2
				}), "Balanced")
			end,
			["Damage Before Farms"] = function()
				return v4617(v4630({
					Damage = 1,
					Support = 2,
					Farm = 3
				}), "Balanced")
			end,
			["Loadout Order"] = function()
				return v4617(v4632, "Balanced")
			end,
			["One Unit At A Time"] = function()
				local function v4636(p991)
					if t15.CustomPriority and t15["SlotPri" .. p991.slot] == "EXCLUDE" then
						return "OFF"
					end

					return t1.Play.rank(p991)
				end

				return v4617(v4636, "Finish One First")
			end,
			["Damage Only"] = function()
				local function v4637(p992)
					return p992.role == "Damage" and 1 or "OFF"
				end

				return v4617(v4637, "Balanced")
			end
		}

		t1._loadoutPresets.UpgradeOrderPreset = upgradeOrderPreset

		if not (t15.UpgradeOrderPreset == "Custom" or upgradeOrderPreset[t15.UpgradeOrderPreset]) then
			t15.UpgradeOrderPreset = "Custom"
		end

		t1._preset(v4613, "Upgrade Order Preset", "UpgradeOrderPreset", upgradeOrderPreset, SlotUpgPri, "Sets each equipped slot's group and the Upgrade Order, and turns Enable Upgrade Priority on; your Max Level sliders stay, and it re-runs when you change units. Best Value (recommended): one group, the most worth per Money first. Top Carry: the highest-DPS unit first. Farms First: farms, then the rest. Damage Before Farms: damage units, then support, then farms. Loadout Order: slot 1, slot 2 and on. One Unit At A Time: one unit to its Max Level, then the next, in your deploy order (pair with Upgrade While Deploying). Damage Only: only damage units upgrade.")
		t1._toggle(v4613, "Enable Upgrade Priority", "UpgradePriority", "Optional. On: Auto Upgrade follows this order instead of its own: slot numbers group your units (1 first), the Upgrade Order sorts each group, OFF slots never upgrade and each slot stops at its Max Level. Off: every unit is one group in the Upgrade Order, to its last level.", v4333("upgrade", "play"))
		t1._dropdown(v4613, "Upgrade Order", {
			"Balanced",
			"Damage First",
			"Strongest First",
			"Cheapest First",
			"Priciest First",
			"Lowest Level First",
			"Finish One First"
		}, "UpgradeStrategy", false, "How the units inside each group are ordered (Upgrade Priority off: all units, as one group). Balanced (recommended): the most damage gained per Money. Damage First: damage units, then support, then farms. Strongest First: the highest-DPS unit first. Cheapest First: the cheapest upgrade first. Priciest First: the most expensive first. Lowest Level First: evens levels out. Finish One First: the highest-level unit first, so one unit maxes before the next.", v4333("upgrade"))

		for i = 1, 6 do
			local v4639 = t1._slotGroup(v4613, i, "HideEmptyUpgradeSlots")

			t1._slotPara(v4639, i, v4614, function()
				return t1.Upg.limitText(i)
			end)
			t1._dropdown(v4639, "Slot " .. i .. " Upgrade Priority", t345, "SlotUpgPri" .. i, false, i == 1 and "The slot's group: group 1 upgrades first, slots with the same number share a group. OFF never upgrades this slot." or nil, v4333("upgrade"), true)
			t1._slider(v4639, "Slot " .. i .. " Max Level", 0, v4501, "SlotMaxLevel" .. i, i == 1 and "Highest level for this slot's units. 0 = the unit's last level." or nil, v4333("upgrade"))
		end

		v4332(v4613, "HideEmptyUpgradeSlots")
		t1._restore(v4613, "Upgrade Priority")
	end
end

do
	local t348 = {
		"Only On Boss Waves",
		"Only With Enemies",
		"Skip Farm Units"
	}
	local v4641 = t318.Ability:DrawSection({
		Name = "Auto Ability",
		Position = "left"
	})

	t1._status(v4641, v4334("AutoAbility"), v4335(t1.Ability.owner))

	local function v4642(p993, p994)
		return {
			AbilityActions = p993,
			AbilityDelay = {
				Min = 0,
				Max = 0
			},
			AbilityMinEnemies = p994,
			AbilityFromWave = 0
		}
	end

	t1._preset(v4641, "Ability Preset", "AbilityPreset", {
		["On Cooldown"] = v4642({}, 1),
		["With Enemies"] = v4642({ "Only With Enemies" }, 1),
		["Crowds Only"] = v4642({
			"Only With Enemies",
			"Skip Farm Units"
		}, 5),
		["Boss Waves"] = v4642({
			"Only On Boss Waves",
			"Only With Enemies"
		}, 1)
	}, {
		"AbilityActions",
		"AbilityDelay",
		"AbilityMinEnemies",
		"AbilityFromWave"
	}, "With Enemies (recommended): every unit's active ability the moment it is ready while enemies are on the map, so none is wasted on an empty lane. Crowds Only: waits for 5 enemies. Boss Waves: saves abilities for bosses.")
	t1._toggle(v4641, "Enable Auto Ability", "AutoAbility", "Uses your placed units' abilities with the ability button's own MatchAbilities_UseAbility once the game shows the ability ready. Hotbar Abilities sets a rule per slot.", v4333("ability"))
	t1._slider(v4641, "Min Enemies", 1, 20, "AbilityMinEnemies", "Enemies on the map before Only With Enemies (and a slot's With Enemies) uses an ability.", v4333("ability"))
	t1._slider(v4641, "Start From Wave", 0, 50, "AbilityFromWave", "No abilities before this wave. 0 = from the first wave.", v4333("ability"))
	t1._range(v4641, "Ability Delay", "AbilityDelay", "Random wait between abilities, rolled once per ability.")
	t1.Ability.drop = t1._dropdown(v4641, "Abilities", #t1.Ability.names() > 0 and t1.Ability.names() or { "" }, "AbilityPicks", true, "Every ability the game lists (MatchAbilityDatas), all picked; untick an ability to never use it. Abilities the game adds join the picks.", v4333("ability"), true)
	t1._liveMulti("AbilityPicks", t1.Ability.names(), t1.Ability.drop)
	t1._dropdown(v4641, "Ability Actions", t348, "AbilityActions", true, "Only With Enemies: waits for Min Enemies on the map. Only On Boss Waves: waits for a boss. Skip Farm Units: never uses farm abilities. Nothing selected = on cooldown. Slots set to Ability Actions in Hotbar Abilities follow these.", v4333("ability"))
	t1._restore(v4641, "Auto Ability")
end

do
	local v4643 = t318.Ability:DrawSection({
		Name = "Hotbar Abilities",
		Position = "right"
	})

	t1._status(v4643, v4334("AutoAbility"), function()
		local t349 = {}

		for _, v in ipairs(t1.Match.slots()) do
			t349[#t349 + 1] = #t349 + 1 .. "). " .. v.name .. " | " .. tostring(t15["SlotAbility" .. v.slot])
		end

		return #t349 > 0 and table.concat(t349, "\n") or "[WAITING] Awaiting Loadout"
	end)

	local function v4647(p995)
		local t350 = {}

		for i = 1, 6 do
			t350["SlotAbility" .. i] = p995
		end

		return t350
	end

	local t351 = {}

	for i = 1, 6 do
		t351[i] = "SlotAbility" .. i
	end

	t1._preset(v4643, "Hotbar Preset", "HotbarPreset", {
		["Follow Actions"] = v4647("Ability Actions"),
		["Max Uptime"] = v4647("On Cooldown"),
		["Save For Bosses"] = v4647("Boss In Range"),
		["Crowd Control"] = v4647("Enemies In Range")
	}, t351, "Sets every slot's rule. Follow Actions (recommended): each slot follows Auto Ability's actions. Max Uptime: every ability the moment it is ready. Save For Bosses: only with a boss inside the unit's range. Crowd Control: once Min Enemies are inside the unit's range.")

	for i = 1, 6 do
		local v4653 = t1._slotGroup(v4643, i, "HideEmptyAbilitySlots")

		t1._slotPara(v4653, i, v4334("AutoAbility"), function()
			return t1.Play.slotHeader(i)
		end)
		t1._dropdown(v4653, "Slot " .. i .. " Ability", t11, "SlotAbility" .. i, false, i == 1 and "Ability Actions: follows Auto Ability's actions. On Cooldown: as soon as it is ready. With Enemies: once Min Enemies are on the map. Boss Waves: only while a boss is alive. Boss In Range: while a boss is inside the unit's range. Enemies In Range: once Min Enemies are inside it. Off: never." or nil, v4333("ability"))
	end

	v4332(v4643, "HideEmptyAbilitySlots")
	t1._restore(v4643, "Hotbar Abilities")
end

local v4654 = t318.Place:DrawSection({
	Name = "Placement Setup",
	Position = "left"
})

t1._status(v4654, function()
	return true
end, function()
	if (t1.Pick.slot or os.clock() - t1.Pick.textAt < 6) and t1.Pick.owner.text ~= "[IDLE]" then
		return t1.Pick.owner.text
	end

	if t1.Ctx.place() ~= "MATCH" then
		return "[WAITING] Awaiting Match | Positions Save Per Map"
	end

	local n104 = 0

	for i = 1, 6 do
		n104 += t1.Pick.count(i)
	end

	return "[MAP] " .. t1.Match.mapName() .. " | " .. n104 .. " Saved Spots"
end)
t1._segmented(v4654, "Spots Per Press", {
	"One",
	"Many"
}, "PickSpots", "One: each Set press saves one spot. Many: keeps picking after each saved spot until you press that slot's Set again or 20 s pass with no click.")

for i = 1, 6 do
	local v4658 = t1._slotGroup(v4654, i, "HideEmptyPlacementSlots")

	t1._slotPara(v4658, i, function()
		return true
	end, function()
		return t1.Pick.slotText(i)
	end)
	GlowButton(v4658, "Set Slot " .. i .. " Position", function()
		if t1.Pick.start(i) == "cancelled" then
			return
		end

		if not t15.UseSavedPositions then
			t15.UseSavedPositions = true
			t1.Play.useSaved(true)
			t1._setControl("UseSavedPositions", true)
			t1._saveSoon()
			t1._settingsChanged()
		end
	end)
	GlowButton(v4658, "Clear Slot " .. i .. " Positions", function()
		t1.Pick.clear(i)
	end)
end

GlowButton(v4654, "Undo Last Spot", function()
	t1.Pick.undo()
end)
v4332(v4654, "HideEmptyPlacementSlots")
t1._restore(v4654, "Placement Setup")

do
	local v4659 = t318.Place:DrawSection({
		Name = "Saved Positions",
		Position = "right"
	})
	local id
	local s6 = ""
	local u4662
	local n105 = 0

	local function v4664()
		local t352 = {}
		local Positions = type(t15.Positions) == "table" and t15.Positions or {}

		for k, Position in pairs(Positions) do
			if type(Position) == "table" and next(Position) ~= nil then
				t352[#t352 + 1] = {
					id = k,
					label = t1.Match.mapName(k)
				}
			end
		end

		table.sort(t352, function(p996, p997)
			return p996.label < p997.label
		end)

		return t352
	end
	local function v4669(p998)
		local now = os.clock()

		u4662 = p998
		n105 = now
		t1._wake("status")
	end

	t1._status(v4659, function()
		return true
	end, function()
		if u4662 and os.clock() - n105 < 8 then
			return u4662
		end

		local v4671 = id and t15.Positions[id]

		if type(v4671) ~= "table" then
			local v4672 = #v4664()

			return v4672 > 0 and "[SAVED] " .. v4672 .. " Map Configs" or "[EMPTY] No Saved Positions"
		end

		local t353 = { "[SELECTED] " .. t1.Match.mapName(id) }

		for k, v in pairs(v4671) do
			local ipairs_ = ipairs
			local v4677 = type(v) == "table" and v or {}

			for _, v2 in ipairs_(v4677) do
				t353[#t353 + 1] = #t353 .. "). " .. t1.Data.name(k) .. " | " .. string.format("%.1f, %.1f, %.1f", t1._n(v2[1]), t1._n(v2[2]), t1._n(v2[3]))
			end
		end

		return table.concat(t353, "\n")
	end)

	local v4680 = v4659:AddDropdown({
		Name = "Select Map Config",
		Values = { "None" },
		Default = "None",
		Callback = function(p999)
			if t1._refreshing then
				return
			end

			id = nil

			for _, v in ipairs(v4664()) do
				if v.label == p999 then
					id = v.id
				end
			end

			t1._wake("status")
		end
	})

	if v4680 and v4680.Link then
		v4680.Link:AddHelper({
			Text = "Every map you saved positions on. In a match, the current map is selected automatically; Reset Config clears the selected map and Export Code shares it."
		})
	end

	t1.Pick.refreshMaps = function()
		local v4683 = t1.Ctx.place() == "MATCH" and t1.Match.mapId() or nil

		if v4683 and type(t15.Positions) == "table" and type(t15.Positions[v4683]) == "table" and next(t15.Positions[v4683]) ~= nil then
			id = v4683
		end

		local t354 = { "None" }
		local s7 = "None"

		for _, v in ipairs(v4664()) do
			t354[#t354 + 1] = v.label

			if v.id == id then
				s7 = v.label
			end
		end

		if s7 == "None" then
			id = nil
		end

		t1._refreshValues(v4680, t354, s7)
		t1._wake("status")
	end

	local v4688 = v4659:AddTextBox({
		Name = "Share Code",
		Default = "",
		Placeholder = "BRGTTD1:...",
		Callback = function(p1000)
			s6 = tostring(p1000 or "")
		end
	})

	if v4688 and v4688.Link then
		v4688.Link:AddHelper({
			Text = "Paste a code here, then Import Code. Export Code copies the selected map's positions (every map when none is selected)."
		})
	end

	GlowButton(v4659, "Reset Config", function()
		if id and type(t15.Positions) == "table" then
			t15.Positions[id] = nil
			id = nil
			t1._saveSoon()
			t1.Pick.onSaved()
			t1._wake("play")
		end
	end)
	GlowButton(v4659, "Export Code", function()
		local t355 = {}
		local Positions = type(t15.Positions) == "table" and t15.Positions or {}

		for k, Position in pairs(Positions) do
			if type(Position) == "table" and next(Position) ~= nil and (not id or k == id) then
				t355[tostring(k)] = Position
			end
		end

		if next(t355) == nil then
			return v4669("[EMPTY] Export | No Saved Positions")
		end

		local ok, result = pcall(HttpService.JSONEncode, HttpService, {
			maps = t355
		})

		if not ok then
			return v4669("[FAILED] Export | Unreadable Positions")
		end

		local v4695 = "BRGTTD1:" .. result

		s6 = v4695
		pcall(function()
			v4688:SetValue(v4695)
		end)
		v4669(type(setclipboard) == "function" and pcall(setclipboard, v4695) and "[COPIED] Share Code | Clipboard" or "[READY] Share Code | In The Box")
	end)
	GlowButton(v4659, "Import Code", function()
		local match = tostring(s6 or ""):match("BRGTTD1:(.+)$")

		if not match then
			return v4669("[INVALID] Share Code | Missing BRGTTD1 Prefix")
		end

		local ok, result = pcall(HttpService.JSONDecode, HttpService, match)

		if not ok or type(result) ~= "table" or type(result.maps) ~= "table" then
			return v4669("[INVALID] Share Code | Unreadable")
		end

		if type(t15.Positions) ~= "table" then
			t15.Positions = {}
		end

		local n106 = 0
		local n107 = 0

		for k, map in pairs(result.maps) do
			local t356 = {}
			local pairs_ = pairs
			local v4705 = type(map) == "table" and map or {}

			for k2, v in pairs_(v4705) do
				local t357 = {}
				local ipairs_ = ipairs
				local v4710 = type(v) == "table" and v or {}

				for _, v2 in ipairs_(v4710) do
					if type(v2) == "table" and tonumber(v2[1]) and tonumber(v2[2]) and tonumber(v2[3]) then
						t357[#t357 + 1] = {
							tonumber(v2[1]),
							tonumber(v2[2]),
							tonumber(v2[3]),
							tonumber(v2[4]) or 180
						}
					end
				end

				if #t357 > 0 then
					t356[tostring(k2)] = t357
					n107 += #t357
				end
			end

			if next(t356) ~= nil then
				t15.Positions[tostring(k)] = t356
				n106 += 1
			end
		end

		if n106 == 0 then
			return v4669("[INVALID] Share Code | No Positions")
		end

		t1._saveSoon()
		t1.Pick._migrated = nil
		t1.Pick.onSaved()
		t1.Pick.refreshMaps()
		t1._wake("play")
		v4669("[IMPORTED] " .. n106 .. " Maps | " .. n107 .. " Spots")
	end)
end

local v4713 = t318.Place:DrawSection({
	Name = "Position Markers",
	Position = "right"
})

t1._status(v4713, v4334("PlacementPreview"), function()
	if t1.Ctx.place() ~= "MATCH" then
		return "[WAITING] Awaiting Match | Positions Save Per Map"
	end

	local n108 = 0

	for i = 1, 6 do
		n108 += t1.Pick.count(i)
	end

	if n108 == 0 then
		return "[NONE] Saved Positions | This Map"
	end

	return "[ACTIVE] " .. n108 .. " Saved Positions | This Map"
end)
t1._preset(v4713, "Marker Preset", "MarkerPreset", {
	Labeled = {
		PlacementLabels = true,
		PlacementMarkerSize = 3
	},
	["Markers Only"] = {
		PlacementLabels = false,
		PlacementMarkerSize = 3
	},
	["Large Markers"] = {
		PlacementLabels = true,
		PlacementMarkerSize = 5
	}
}, {
	"PlacementLabels",
	"PlacementMarkerSize"
}, "Labeled (recommended): a marker and its unit's name at each saved position. Markers Only: no names. Large Markers: bigger markers with names.")
v4339(v4713, "Saved Positions", "PlacementPreview", "A marker at each position saved in Placement Setup on this map, named for its unit (only you see it; it never blocks placement).", "markers", "Marker Transparency", function(p1001)
	t1._toggle(p1001, "Show Labels", "PlacementLabels", "The unit name and number over each marker.", function()
		t1._wake("markers")
	end)
	t1._track(p1001, "PlacementGhostColor")

	local PlacementGhostColor = t15.PlacementGhostColor
	local v4717 = p1001:AddColorPicker({
		Name = "Preview Color",
		Default = Color3.fromRGB(t1._n(PlacementGhostColor and PlacementGhostColor[1]), t1._n(PlacementGhostColor and PlacementGhostColor[2], 200), t1._n(PlacementGhostColor and PlacementGhostColor[3], 255)),
		Callback = function(p1002)
			if typeof(p1002) ~= "Color3" then
				return
			end

			t15.PlacementGhostColor = {
				math.floor(p1002.R * 255 + 0.5),
				math.floor(p1002.G * 255 + 0.5),
				math.floor(p1002.B * 255 + 0.5)
			}
			t1._saveSoon()
		end
	})

	if v4717 and v4717.Link then
		v4717.Link:AddHelper({
			Text = "Colour of the unit preview that follows your cursor while Set Slot picks a spot; it turns red where the game would refuse the spot."
		})
	end

	t1._ctl.PlacementGhostColor = {
		SetValue = function(p1003, p1004)
			if type(p1004) == "table" then
				pcall(function()
					v4717:SetValue(Color3.fromRGB(t1._n(p1004[1]), t1._n(p1004[2]), t1._n(p1004[3])))
				end)
			end
		end
	}
end)
t1._slider(v4713, "Marker Size", 1, 8, "PlacementMarkerSize", "Width of each marker.", function()
	t1._wake("markers")
end, " studs")
t1._restore(v4713, "Position Markers", function()
	t1._wake("markers")
end)

local v4718 = t318.Macro:DrawSection({
	Name = "Strategy Recorder",
	Position = "left"
})

t1._status(v4718, v4334("MacroRecord"), v4335(t1.Macro.rec))
t1._preset(v4718, "Record Preset", "RecordPreset", {
	["Full Strategy"] = {
		MacroRecordActions = {
			"Placements",
			"Sells",
			"Targets",
			"Upgrades"
		},
		MacroStopWave = 0
	},
	["Build Only"] = {
		MacroRecordActions = {
			"Placements",
			"Upgrades"
		},
		MacroStopWave = 0
	}
}, {
	"MacroRecordActions",
	"MacroStopWave"
}, "Full Strategy (recommended): records every placement, upgrade, sell and target change you make.")
t1._toggle(v4718, "Record Strategy", "MacroRecord", "Watches your units while you play and records each change with its wave and cost. Turning it off saves the strategy under Strategy Name (or the date).", function(p1005)
	if p1005 then
		if t1.Ctx.place() ~= "MATCH" then
			t1.Macro.rec.text = "[WAITING] Awaiting Match"
			t15.MacroRecord = false
			t1._setControl("MacroRecord", false)
			t1._wake("status")

			return
		end

		t1.Macro.startRecording()
	elseif t1.Macro.recording then
		t1.Macro.stopRecording()
	end
end)
t1._track(v4718, "MacroName")
t1._ctl.MacroName = v4718:AddTextBox({
	Name = "Strategy Name",
	Default = t15.MacroName,
	Placeholder = "BARRAGE_1",
	Flag = "MacroName",
	Callback = function(p1006)
		t15.MacroName = tostring(p1006 or "")
		t1._saveSoon()
	end
})
t1._slider(v4718, "Stop At Wave", 0, 100, "MacroStopWave", "Recording stops by itself after this wave. 0 = until you turn it off.")
t1._dropdown(v4718, "Record Actions", {
	"Placements",
	"Sells",
	"Targets",
	"Upgrades"
}, "MacroRecordActions", true, "What the recording keeps.")
t1._restore(v4718, "Strategy Recorder")

do
	local v4719 = t318.Macro:DrawSection({
		Name = "Run Saved Strategy",
		Position = "right"
	})

	t1._status(v4719, v4334("MacroRun"), v4335(t1.Macro.owner))
	t1._bar(v4719, "Steps", v4334("MacroRun"), t1._countBar(t1.Macro.owner, "Step"))
	t1._preset(v4719, "Run Preset", "RunPreset", {
		["Wave Safe"] = {
			MacroPause = {
				"Auto Play",
				"Auto Sell",
				"Auto Target",
				"Auto Upgrade"
			},
			MacroActions = { "Wait For Recorded Wave" },
			MacroDelay = {
				Min = 0,
				Max = 0
			}
		},
		Fast = {
			MacroPause = {
				"Auto Play",
				"Auto Sell",
				"Auto Target",
				"Auto Upgrade"
			},
			MacroActions = { "Skip Failed Steps" },
			MacroDelay = {
				Min = 0,
				Max = 0
			}
		}
	}, {
		"MacroPause",
		"MacroActions",
		"MacroDelay"
	}, "Wave Safe (recommended): each step waits for its recorded wave and its cost. Fast: steps run as soon as the Money is there.")
	t1._toggle(v4719, "Run Strategy", "MacroRun", "Replays the selected strategy in every match. Placements go to the recorded spots with the hotbar's own TryPlaceTroop.", v4333("macro"))
	t1.Macro.drop = t1._dropdown(v4719, "Strategy", { "" }, "MacroSelected", false, "Saved strategies in your executor's BARRAGE/ToiletTowerDefenseStrategies folder; Strategy Steps lists the selected one.", function()
		t1._wake("macro")

		if t1.Macro.showSteps then
			t1.Macro.showSteps()
		end
	end)
	t1._dropdown(v4719, "Pause While Running", {
		"Auto Play",
		"Auto Sell",
		"Auto Target",
		"Auto Upgrade"
	}, "MacroPause", true, "Features that stand down while the strategy still has steps left.", v4333("macro"))
	t1._range(v4719, "Step Delay", "MacroDelay", "Random wait between steps, rolled once per step.")
	t1._slider(v4719, "Retry Limit", 0, 10, "MacroRetries", "Failed tries before Skip Failed Steps moves on. 0 = never skip.", v4333("macro"))
	t1._dropdown(v4719, "Strategy Actions", {
		"Recorded Timing",
		"Skip Failed Steps",
		"Wait For Recorded Wave"
	}, "MacroActions", true, "Wait For Recorded Wave: each step waits for its recorded wave (off = as soon as it is affordable). Recorded Timing: also waits for the second into the wave it was recorded at. Skip Failed Steps: moves on after Retry Limit failed tries (for example a unit no longer equipped).", v4333("macro"))

	local v4720 = v4719:AddList({
		Name = "Strategy Steps",
		Height = 210,
		MaxItems = 300,
		AutoScroll = false
	})

	t1.Macro.showSteps = function()
		local v4721 = t1.Macro.load(t15.MacroSelected or "")
		local t358 = {}
		local t359 = {}
		local v4724, v4725, v4726 = ipairs(v4721 and v4721.events or {})
		local v4727 = geniter(v4724, v4725, v4726)
		local exitTo2
		local v4729, v4730

		while true do
			local v4731 = table.pack(v4727())

			if not v4731[1] then
				exitTo2 = 1

				break
			end

			v4729 = v4731[3]

			if v4729.a == "place" and v4729.n ~= nil then
				t359[v4729.n] = t1.Data.name(v4729.id)
			end

			v4730 = (t359[v4729.n] or "Unit") .. " #" .. tostring(v4729.n)

			if v4729.a == "place" then
				break
			end

			local v4732 = v4729.a == "upgrade" and "Upgrade " .. v4730 .. " | Lv" .. tostring(v4729.lvl) or v4729.a == "target" and "Target " .. v4730 .. " | " .. tostring(v4729.mode) or "Sell " .. v4730

			t358[#t358 + 1] = #t358 + 1 .. "). Wave " .. tostring(v4729.wave or 0) .. (type(v4729.t) == "number" and " +" .. v4729.t .. "s" or "") .. " | " .. v4732
		end

		if exitTo2 == 1 then
			if #t358 == 0 then
				local v4733 = t15.MacroSelected ~= "" and "[EMPTY] No Steps" or "[EMPTY] Select A Strategy"

				t358[1] = v4733
			end
		else
			local exitTo

			repeat
				local v4735 = "Place " .. v4730 .. " | " .. t1._fmt(t1._n(v4729.cost)) .. " Money"

				exitTo = nil

				while true do
					v4735 = v4735 or v4729.a == "upgrade" and "Upgrade " .. v4730 .. " | Lv" .. tostring(v4729.lvl) or v4729.a == "target" and "Target " .. v4730 .. " | " .. tostring(v4729.mode) or "Sell " .. v4730
					t358[#t358 + 1] = #t358 + 1 .. "). Wave " .. tostring(v4729.wave or 0) .. (type(v4729.t) == "number" and " +" .. v4729.t .. "s" or "") .. " | " .. v4735

					local v4736 = table.pack(v4727())

					if not v4736[1] then
						break
					end

					v4729 = v4736[3]

					if v4729.a == "place" and v4729.n ~= nil then
						t359[v4729.n] = t1.Data.name(v4729.id)
					end

					v4730 = (t359[v4729.n] or "Unit") .. " #" .. tostring(v4729.n)
					v4735 = v4729.a == "place"

					if not v4735 then
						continue
					end

					exitTo = 1

					break
				end
			until exitTo ~= 1

			if #t358 == 0 then
				t358[1] = t15.MacroSelected ~= "" and "[EMPTY] No Steps" or "[EMPTY] Select A Strategy"
			end
		end

		pcall(function()
			v4720:SetItems(t358)
		end)
	end
	t1.Macro.refreshList = function()
		local v4737 = t1.Macro.list()
		local MacroSelected = table.find(v4737, t15.MacroSelected) and t15.MacroSelected or v4737[1] or ""

		if MacroSelected ~= t15.MacroSelected then
			t15.MacroSelected = MacroSelected
		end

		t1._refreshValues(t1.Macro.drop, #v4737 > 0 and v4737 or { "" }, MacroSelected)

		local stepsSig = MacroSelected .. "|" .. table.concat(v4737, "|")

		if stepsSig ~= t1.Macro.stepsSig then
			t1.Macro.stepsSig = stepsSig
			t1.Macro.showSteps()
		end
	end
	GlowButton(v4719, "Delete Selected Strategy", function()
		if t15.MacroSelected ~= "" and t1.Macro.delete(t15.MacroSelected) then
			t15.MacroSelected = ""
			t1.Macro.refreshList()
			t1._wake("status")
		end
	end)
	t1._restore(v4719, "Run Saved Strategy")
end

local v4740 = t318.Flow:DrawSection({
	Name = "Auto Skip",
	Position = "left"
})

t1._status(v4740, v4334("AutoSkip"), v4335(t1.Skip.owner))
t1._preset(v4740, "Skip Preset", "SkipPreset", {
	Safe = {
		SkipHoldWhen = {
			"Boss",
			"Health",
			"Leak",
			"Crowd"
		},
		SkipLeakAt = 75,
		SkipMinHP = 30,
		SkipMaxEnemies = 20,
		SkipFromWave = 1,
		SkipUntilWave = 0,
		SkipDelay = {
			Min = 0,
			Max = 0
		}
	},
	Careful = {
		SkipHoldWhen = {
			"Boss",
			"Health",
			"Leak",
			"Crowd"
		},
		SkipLeakAt = 50,
		SkipMinHP = 60,
		SkipMaxEnemies = 10,
		SkipFromWave = 3,
		SkipUntilWave = 0,
		SkipDelay = {
			Min = 0,
			Max = 0
		}
	},
	["Fast Farm"] = {
		SkipHoldWhen = {
			"Leak",
			"Health"
		},
		SkipLeakAt = 85,
		SkipMinHP = 20,
		SkipMaxEnemies = 20,
		SkipFromWave = 1,
		SkipUntilWave = 0,
		SkipDelay = {
			Min = 0,
			Max = 0
		}
	},
	["Every Wave"] = {
		SkipHoldWhen = {},
		SkipLeakAt = 75,
		SkipMinHP = 30,
		SkipMaxEnemies = 20,
		SkipFromWave = 1,
		SkipUntilWave = 0,
		SkipDelay = {
			Min = 0,
			Max = 0
		}
	}
}, {
	"SkipHoldWhen",
	"SkipLeakAt",
	"SkipMinHP",
	"SkipMaxEnemies",
	"SkipFromWave",
	"SkipUntilWave",
	"SkipDelay"
}, "Safe (recommended): votes skip whenever it opens, except while a boss is alive, the lead enemy is 75% of the way to your base, base health is under 30%, or more than 20 enemies are alive. Careful: from wave 3, holds at 50% route, 60% health and 10 enemies. Fast Farm: holds only for a leak at 85% or base health under 20%. Every Wave: votes on every skip.")
t1._segmentedMulti(v4740, "Hold When", {
	"Boss",
	"Health",
	"Leak",
	"Crowd"
}, "SkipHoldWhen", "Each picked reason holds the skip vote while it lasts. Boss: a boss is alive. Leak: the lead enemy is inside the Near Base Zone (past Near Base At of its route), so a new wave never stacks on a leak. Health: base health is under Min Base Health. Crowd: more enemies alive than Max Enemies. Nothing picked = votes on every skip.", v4333("skip"))
t1._toggle(v4740, "Enable Auto Skip", "AutoSkip", "Votes skip with the skip button's own VoteSkipWave while the game offers it (MatchData Skip.CanSkip), once per wave; your vote shows in Skip.VotedPlayers. Skipping starts the next wave early for more money per minute.", v4333("skip"))
t1._slider(v4740, "Skip From Wave", 1, 100, "SkipFromWave", "First wave to vote skip on.", v4333("skip"))
t1._slider(v4740, "Near Base At", 10, 100, "SkipLeakAt", "How far along its route (in %) the lead enemy may be before Leak holds the vote; the Near Base Zone starts here.", function()
	t1._wake("skip")

	if t15.EspNearBase then
		t1._wakeThrottled("esp", 0.3)
	end
end, "%")
v4339(v4740, "Near Base Zone", "EspNearBase", "Draws the stretch of every lane past Near Base At on the road: an enemy inside it holds the skip (Leak). Only you see it.", nil, "Zone Transparency")
t1._slider(v4740, "Min Base Health", 0, 100, "SkipMinHP", "Health holds the vote while your base health is below this.", v4333("skip"), "%")
t1._slider(v4740, "Max Enemies", 1, 100, "SkipMaxEnemies", "Crowd holds the vote while more enemies than this are alive.", v4333("skip"))
t1._slider(v4740, "Skip Until Wave", 0, 200, "SkipUntilWave", "Skips every wave before this one, then stops skipping for the rest of the match. 45 = skips waves 1-44 and plays wave 45 on normally. 0 = skips every wave.", v4333("skip"))
t1._range(v4740, "Skip Delay", "SkipDelay", "Random wait before each skip vote.")
t1._toggle(v4740, "Skip Intermission", "SkipIntermission", "Votes skip during the intermission before wave 1 (the same skip button vote, while the game offers it), so the match starts at once. Off = the intermission runs out on its own.", v4333("skip"))
t1._restore(v4740, "Auto Skip")

local v4741 = t318.Speed:DrawSection({
	Name = "Auto Speed",
	Position = "left"
})

t1._status(v4741, v4334("AutoSpeed"), v4335(t1.Speed.owner))
t1._preset(v4741, "Speed Preset", "SpeedPreset", {
	Fastest = {
		MatchSpeed = "3x"
	},
	Double = {
		MatchSpeed = "2x"
	},
	Normal = {
		MatchSpeed = "1x"
	}
}, { "MatchSpeed" }, "Fastest (recommended): 3x, the server keeps the top speed your rank allows. Double: 2x. Normal: 1x.")
t1._toggle(v4741, "Enable Auto Speed", "AutoSpeed", "Sets your match speed preference with the lift's own speed button (SetMatchSpeedPreference), once per server and again when you change it.", v4333("speed"))
t1._segmented(v4741, "Speed", t6, "MatchSpeed", "Your match speed preference. A speed above what your rank allows plays at your top speed.", v4333("speed"))
t1._restore(v4741, "Auto Speed")

local v4742 = t318.Speed:DrawSection({
	Name = "Game Speed",
	Position = "right"
})

t1._status(v4742, v4334("AutoGameSpeed"), v4335(t1.MSpeed.owner))
t1._preset(v4742, "Game Speed Preset", "GameSpeedPreset", {
	["Max Speed"] = {
		GameSpeedPick = "Fastest Unlocked",
		GameSpeedDelay = {
			Min = 0,
			Max = 0
		}
	},
	Steady = {
		GameSpeedPick = "1.5x",
		GameSpeedDelay = {
			Min = 0,
			Max = 0
		}
	},
	Human = {
		GameSpeedPick = "Fastest Unlocked",
		GameSpeedDelay = {
			Min = 2,
			Max = 6
		}
	}
}, {
	"GameSpeedPick",
	"GameSpeedDelay"
}, "Max Speed (recommended): the fastest speed this match offers that you have unlocked, set at once. Steady: 1.5x. Human: the fastest unlocked speed after a 2-6 s wait, like a player pressing the button.")
t1._toggle(v4742, "Enable Game Speed", "AutoGameSpeed", "Sets the match speed with the speed buttons' own SetSpeed and checks the speed the server set. Normal matches offer 1.5x and 2x, Endless 2x and 3x. A speed you have not unlocked yet (1.5x at Level 10, 2x at Level 25, each once its level reward is claimed, or the 2x Speed pass) is never asked for, so the game never opens a Robux prompt; a refused speed falls back to the next slower one. Only the party leader can change it.", v4333("mspeed"))
t1._dropdown(v4742, "Speed", t19, "GameSpeedPick", false, "Fastest Unlocked: the fastest speed the match offers that you have unlocked. 1.5x / 2x / 3x: at most this speed; a match without it takes the next slower one it offers.", v4333("mspeed"), true)
t1._range(v4742, "Speed Delay", "GameSpeedDelay", "Random wait before each speed change.", v4333("mspeed"))
t1._restore(v4742, "Game Speed")

local v4743 = t318.Battle:DrawSection({
	Name = "Leave At Wave",
	Position = "left"
})

t1._status(v4743, v4334("WaveLeave"), v4335(t1.Leave.owner))
t1._bar(v4743, "Wave", v4334("WaveLeave"), function()
	local v4744 = math.max(1, t1._n(t15.WaveAt, 20))

	if t1.Ctx.place() ~= "MATCH" then
		return nil
	end

	local value = select(1, t1.Match.wave())

	return value / v4744 * 100, "Wave " .. value .. "/" .. v4744
end)
t1._preset(v4743, "Wave Preset", "WavePreset", {
	["Quick Loop"] = {
		WaveAt = 20
	},
	["Mid Run"] = {
		WaveAt = 35
	},
	["Deep Run"] = {
		WaveAt = 60
	}
}, { "WaveAt" }, "Quick Loop (recommended for Endless farming): leaves for the lobby at wave 20. Mid Run: 35. Deep Run: 60.")
t1._toggle(v4743, "Enable Leave At Wave", "WaveLeave", "Sends the results screen's own TeleportToLobby once the wave is reached, so a long Endless run banks its rewards.", v4333("leave"))
t1._slider(v4743, "Leave At Wave", 1, 200, "WaveAt", "The wave that returns you to the lobby.", v4333("leave"))
t1._restore(v4743, "Leave At Wave")

do
	local v4746 = t318.Battle:DrawSection({
		Name = "Deploy Assist",
		Position = "right"
	})

	t1._status(v4746, v4334("DeployAssist"), v4335(t1.Assist.owner))
	t1._preset(v4746, "Assist Preset", "AssistPreset", {
		["One Tap"] = {
			AssistUnit = "Auto Play's Pick",
			AssistSpot = "Same As Auto Play",
			AssistCount = "1",
			AssistUpgrades = 0
		},
		Precise = {
			AssistUnit = "Auto Play's Pick",
			AssistSpot = "Near Mouse",
			AssistCount = "1",
			AssistUpgrades = 0
		},
		Swarm = {
			AssistUnit = "Cheapest",
			AssistSpot = "Same As Auto Play",
			AssistCount = "All Affordable",
			AssistUpgrades = 0
		},
		Carry = {
			AssistUnit = "Priciest",
			AssistSpot = "Same As Auto Play",
			AssistCount = "1",
			AssistUpgrades = 5
		}
	}, {
		"AssistUnit",
		"AssistSpot",
		"AssistCount",
		"AssistUpgrades"
	}, "One Tap (recommended): each press places Auto Play's next unit on Auto Play's best spot. Precise: on the free spot nearest your mouse. Swarm: the cheapest unit as many times as you can pay. Carry: your priciest unit, upgraded 5 times.")
	t1._toggle(v4746, "Enable Deploy Assist", "DeployAssist", "Manual deploying: the key next to this toggle (F by default) or Place Units places your chosen unit with the hotbar's own TryPlaceTroop on the chosen spot, then upgrades it with UpgradeTroop. The key places units instead of turning this off.", v4333("assist"), "DeployAssistKeybind")

	local _kbReg = t1._kbReg and t1._kbReg[#t1._kbReg]

	if _kbReg and _kbReg.flag == "DeployAssist" then
		_kbReg.press = function()
			t1.Assist.press(true)
		end
	end

	t1._dropdown(v4746, "Unit", t1.Assist.UNITS, "AssistUnit", false, "Auto Play's Pick: the unit Auto Play would place next. Cheapest / Priciest: of the units you can pay for right now. Slot N: that hotbar slot.", v4333("assist"), true)
	t1._dropdown(v4746, "Spot", t1.Assist.SPOTS, "AssistSpot", false, "Same As Auto Play: Auto Play's placement and Deploy Coverage. Near Mouse: the free spot nearest your cursor when you press the key (your character with the button or on touch). Near Character: the free spot nearest your character.", v4333("assist"))
	t1._dropdown(v4746, "Units Per Press", t1.Assist.COUNTS, "AssistCount", false, "Units placed by one press. All Affordable: until the Money runs out.", v4333("assist"), true)
	t1._slider(v4746, "Upgrade After Place", 0, 10, "AssistUpgrades", "Upgrades bought on each unit right after it is placed. 0 = none.", v4333("assist"))
	t1._slider(v4746, "Assist Money Reserve", 0, 100000, "AssistReserve", "Match Money kept back by presses (Auto Play's Pick uses Cash Reserve).", nil, " Money")
	t1._range(v4746, "Assist Delay", "AssistDelay", "Random wait between the units of one press.")
	GlowButton(v4746, "Place Units", function()
		if t15.DeployAssist then
			t1.Assist.press(false)
		end
	end)
	t1._restore(v4746, "Deploy Assist")
end

local v4748 = t318.Votes:DrawSection({
	Name = "Difficulty Vote",
	Position = "left"
})

t1._status(v4748, v4334("AutoDifficulty"), v4335(t1.DiffVote.owner))
t1._preset(v4748, "Vote Preset", "DiffVotePreset", {
	["Highest Picked"] = {
		DifficultyOrder = "Highest",
		VoteDelay = {
			Min = 0,
			Max = 0
		}
	},
	["Easiest Picked"] = {
		DifficultyOrder = "Lowest",
		VoteDelay = {
			Min = 0,
			Max = 0
		}
	}
}, {
	"DifficultyOrder",
	"VoteDelay"
}, "Highest Picked (recommended): the hardest picked card on the board, for the most rewards. Easiest Picked: the easiest picked card, for safer matches.")
t1._toggle(v4748, "Enable Difficulty Vote", "AutoDifficulty", "Votes a difficulty card with the board's own VoteMap while the pregame board is open (MatchData.Voting), confirmed by your vote in the voting folder.", v4333("diffvote"))
t1.DiffVote.drop = t1._dropdown(v4748, "Cards", t1.DiffVote.list(), "DifficultyPicks", true, "Cards you are willing to vote, every card picked; untick the ones never to vote. Cards the board shows that the list does not know yet are added and picked.", v4333("diffvote"), true)
t1._liveMulti("DifficultyPicks", t1.DiffVote.list(), t1.DiffVote.drop)
t1.registerStatus({
	para = v4748:AddParagraph({
		Title = "Next Vote",
		Content = ""
	}),
	on = v4334("AutoDifficulty"),
	live = t1.DiffVote.nextText,
	idle = "[IDLE]"
})
t1._segmented(v4748, "Vote Order", {
	"Highest",
	"Lowest"
}, "DifficultyOrder", "Highest: the hardest picked card shown. Lowest: the easiest.", v4333("diffvote"))
t1._range(v4748, "Vote Delay", "VoteDelay", "Random wait before voting; the status counts down.")
t1._restore(v4748, "Difficulty Vote")

do
	local t360 = {
		"Lobby If Stuck",
		"Retry Until Teleported"
	}
	local v4750 = t318.End:DrawSection({
		Name = "Match End",
		Position = "left"
	})

	t1._status(v4750, v4334("AutoMatchEnd"), v4335(t1.End.owner))
	t1.registerStatus({
		para = v4750:AddParagraph({
			Title = "Session",
			Content = "[IDLE]"
		}),
		on = function()
			return true
		end,
		idle = "[IDLE]",
		live = t1.End.sessionText
	})
	t1._preset(v4750, "Match End Preset", "EndPreset", {
		["Farm Replay"] = {
			WinAction = "Replay",
			LossAction = "Replay",
			EndActions = t360,
			EndTries = 5,
			EndDelay = {
				Min = 0,
				Max = 0
			}
		},
		["Natural Replay"] = {
			WinAction = "Replay",
			LossAction = "Replay",
			EndActions = t360,
			EndTries = 5,
			EndDelay = {
				Min = 3,
				Max = 3
			}
		},
		["Back To Lobby"] = {
			WinAction = "Lobby",
			LossAction = "Lobby",
			EndActions = { "Retry Until Teleported" },
			EndTries = 5,
			EndDelay = {
				Min = 0,
				Max = 0
			}
		}
	}, {
		"WinAction",
		"LossAction",
		"EndActions",
		"EndTries",
		"EndDelay"
	}, "Farm Replay (recommended): votes the results screen's Play Again the moment it shows, so the next round starts in this server. Natural Replay: the same 3 s after the results show. Back To Lobby: returns so Auto Queue picks the next lift.")
	t1._toggle(v4750, "Enable Match End", "AutoMatchEnd", "Answers the results screen with its own buttons: Play Again (PlayMatchAgain) or Lobby (TeleportToLobby), so the next round starts on its own.", v4333("matchend"))
	t1._dropdown(v4750, "On Win", {
		"Lobby",
		"Replay",
		"Stay"
	}, "WinAction", false, "Replay: votes Play Again (a per-player vote; the round restarts once the server starts it). Lobby: back to the lobby. Stay: nothing.", v4333("matchend"))
	t1._dropdown(v4750, "On Loss", {
		"Lobby",
		"Replay",
		"Stay"
	}, "LossAction", false, "Same choices after a loss.", v4333("matchend"))
	t1._slider(v4750, "End Tries", 1, 20, "EndTries", "Tries before Lobby If Stuck returns to the lobby.", v4333("matchend"))
	t1._range(v4750, "End Delay", "EndDelay", "Random wait before answering; the status counts down.")
	t1._dropdown(v4750, "End Actions", t360, "EndActions", true, "Lobby If Stuck: returns to the lobby after the tries run out. Retry Until Teleported: keeps asking every 3 seconds.", v4333("matchend"))
	t1._slider(v4750, "Stop After Rounds", 0, 200, "StopAfterRounds", "Stops farming after this many matches (0 = never): the last match goes to the lobby and Auto Queue holds there. Counts from when you set it, across teleports.", v4333("matchend", "queue"))
	t1._slider(v4750, "Stop After Minutes", 0, 720, "StopAfterMinutes", "Stops farming once this long has passed since you set it (0 = never); the match being played finishes first.", v4333("matchend", "queue"), " Min")
	t1._dropdown(v4750, "When Done", {
		"Stay In Lobby",
		"Close Game"
	}, "StopAction", false, "Stay In Lobby (recommended): goes to the lobby and joins nothing more. Close Game: closes Roblox once the goal is reached.", v4333("matchend", "queue"))
	t1._restore(v4750, "Match End")
end

do
	local v4751 = t318.End:DrawSection({
		Name = "Unit Sell",
		Position = "right"
	})

	t1._status(v4751, v4334("AutoSell"), v4335(t1.Sell.owner))
	t1._preset(v4751, "Sell Preset", "SellPreset", {
		["Sell Farms Late"] = {
			SellActions = { "Sell Farms Before End" },
			SellFarmsBeforeEnd = 2,
			SellAllAtWave = 0,
			SellSelectedWave = 0
		},
		["Farms Last Wave"] = {
			SellActions = { "Sell Farms Before End" },
			SellFarmsBeforeEnd = 1,
			SellAllAtWave = 0,
			SellSelectedWave = 0
		},
		["Clear Board"] = {
			SellActions = { "Sell All At Wave" },
			SellFarmsBeforeEnd = 2,
			SellAllAtWave = 50,
			SellSelectedWave = 0
		}
	}, {
		"SellActions",
		"SellFarmsBeforeEnd",
		"SellAllAtWave",
		"SellSelectedWave"
	}, "Sell Farms Late (recommended): sells farms 2 waves before the end so the Money goes into upgrades for the final waves. Farms Last Wave: 1 wave before. Clear Board: sells every unit at wave 50. Endless never sells farms.")
	t1._toggle(v4751, "Enable Unit Sell", "AutoSell", "Sells placed units with the unit panel's own SellTroop and confirms the unit is gone.", v4333("sell"))
	t1._dropdown(v4751, "Sell Actions", {
		"Sell All At Wave",
		"Sell Farms Before End",
		"Sell Selected At Wave"
	}, "SellActions", true, "Sell Farms Before End: sells farms when the waves left reach the slider. Sell All At Wave: sells every unit at that wave. Sell Selected At Wave: sells the picked units at their wave (Auto Play stops re-placing them). Nothing selected = waiting.", v4333("sell"))

	local v4752 = t1.Data.farms()

	t1.Sell.farmDrop = t1._dropdown(v4751, "Farm Units", #v4752 > 0 and v4752 or { "" }, "SellFarmUnits", true, "Every farm unit in the game; the farm rules sell only the picked farms you have placed. All picked by default; untick a farm to keep it. Nothing selected = waiting.", v4333("sell", "play"), true)
	t1._liveMulti("SellFarmUnits", v4752, t1.Sell.farmDrop)
	t1.Sell.drop = t1._dropdown(v4751, "Sell Units", #t15.SellTowers > 0 and table.clone(t15.SellTowers) or { "" }, "SellTowers", true, "Units for Sell Selected At Wave; the list follows your equipped units.", v4333("sell", "play"))
	t1._slider(v4751, "Farms Before End", 0, 10, "SellFarmsBeforeEnd", "Waves before the last wave to sell farms.")
	t1._slider(v4751, "Sell All At Wave", 0, 200, "SellAllAtWave", "Wave to sell everything. 0 = off.")
	t1._slider(v4751, "Sell Selected At Wave", 0, 200, "SellSelectedWave", "Wave to sell the picked units. 0 = off.")
	t1._restore(v4751, "Unit Sell")
end

do
	local v4753 = t318.Session:DrawSection({
		Name = "SESSION HISTORY",
		Position = "left"
	})

	t1._status(v4753, function()
		return true
	end, t1.Hist.status)
	t1._segmented(v4753, "History View", t1.Hist.VIEWS, "HistoryView", "What the list shows. MATCHES: time, result, map, difficulty, wave reached and length of each match. MODES: wins, losses and best wave per map and mode. REWARDS: each match's rewards. DROPS: the crates and items each match dropped. Every view reads the same session, kept across the lobby and match servers until an hour without a match.", function()
		t1.Hist.refresh()
	end)

	local v4754 = v4753:AddList({
		Name = "Session History",
		Height = 220,
		MaxItems = 100,
		AutoScroll = false
	})

	if v4754 and v4754.Link then
		pcall(v4754.Link.AddHelper, v4754.Link, {
			Text = "One row per finished match, from the game's own results screen (ShowMatchFinishStat)."
		})
	end

	t1.Hist.list = v4754
	t1._segmented(v4753, "History Order", {
		"Newest",
		"Oldest"
	}, "HistoryOrder", "Whether the newest or oldest rows appear first.", function()
		t1.Hist.refresh()
	end)
	t1._slider(v4753, "History Amount", 5, 100, "HistoryAmount", "How many rows the list shows.", function()
		t1.Hist.refresh()
	end)
	t1._toggle(v4753, "Preview History", "HistoryPreview", "Shows or hides the rows. Recording continues while it is off.", function()
		t1.Hist.refresh()
	end)
	GlowButton(v4753, "Clear History", function()
		t1.Hist.clear()
		t1.Hist.sig = nil
		t1.Hist.refresh()
	end)
	t1._restore(v4753, "Session History", function()
		t1.Hist.refresh()
	end)
end

t1.Hist.refresh()

local v4755 = t318.Settings:DrawSection({
	Name = "Game Settings",
	Position = "left"
})

t1._status(v4755, v4334("GameSettings"), v4335(t1.Settings.owner))
t1._preset(v4755, "Settings Preset", "SettingsPreset", {
	Light = {
		GameSettingPicks = {
			"Hide Money Notifications",
			"Hide Gift Notifications"
		}
	},
	Quiet = {
		GameSettingPicks = {
			"Hide Money Notifications",
			"Hide Gift Notifications",
			"Mute Music",
			"Mute Sound Effects"
		}
	},
	["Low End"] = {
		GameSettingPicks = {
			"Hide Money Notifications",
			"Hide Gift Notifications",
			"Mute Music",
			"Mute Sound Effects",
			"Low Graphics"
		}
	}
}, { "GameSettingPicks" }, "Light (recommended): hides the money and gift pop-ups. Quiet: also mutes music and sound effects. Low End: also the game's own low graphics.")
t1._toggle(v4755, "Enable Game Settings", "GameSettings", "Sets the picked options in the game's own settings menu with its own PlayerSettingChanged, and puts them back if the game resets them. Turning this off leaves the settings as they are.", v4333("settings"))
t1._dropdown(v4755, "Settings", t10, "GameSettingPicks", true, "Mute Music / Mute Sound Effects: the menu's sound switches. Low Graphics: the game's low graphics mode. Hide Gift / Money Notifications: hides those pop-ups. Ability Keybinds / Arrow Select: turns those controls on. Nothing selected = waiting.", v4333("settings"))
t1._restore(v4755, "Game Settings")

local v4756 = t318.Settings:DrawSection({
	Name = "Performance",
	Position = "right"
})

t1._status(v4756, t1.Vis.any, t1.Vis.live)
t1._dropdown(v4756, "Black Screen When", {
	"Always",
	"When Unfocused"
}, "BlackScreenWhen", false, "Always: black while Black Screen is on. When Unfocused: black only while you are in another window, and normal as soon as you click back into Roblox.", v4333("vis"))
t1._toggle(v4756, "Black Screen", "BlackScreen", "Stops drawing the world and covers the game with black, for long AFK runs. The game keeps playing and the hub stays on top.", v4333("vis"))
t1._toggle(v4756, "Delete Map", "DeleteMap", "Matches only: hides the map's scenery on your screen and keeps the ground you place on and the enemy road. Placing still works, and the scenery comes back when off.", v4333("vis"))
t1._slider(v4756, "FPS Cap", 0, 240, "FpsCap", "Frame limit (0 = off). Needs an executor with setfpscap.", v4333("vis"), " fps")
t1._restore(v4756, "Performance", function()
	t1._wake("vis")
end)

local v4757 = t318.Queue:DrawSection({
	Name = "Auto Queue",
	Position = "left"
})

t1._status(v4757, v4334("AutoQueue"), v4335(t1.Queue.owner))
t1._preset(v4757, "Queue Preset", "QueuePreset", {
	["Solo Fast"] = {
		QueueInto = "Lift",
		LiftDifficulty = "Easy",
		QueueActions = {
			"Empty Lift First",
			"Wait For Lobby Chores"
		}
	},
	["Hard Lift"] = {
		QueueInto = "Lift",
		LiftDifficulty = "Hard",
		QueueActions = {
			"Empty Lift First",
			"Wait For Lobby Chores"
		}
	},
	Ranked = {
		QueueInto = "Ranked",
		QueueActions = { "Wait For Lobby Chores" }
	}
}, {
	"QueueInto",
	"LiftDifficulty",
	"QueueActions"
}, "Solo Fast (recommended): an empty lift of a picked map, started at once. Hard Lift: the same on Hard. Ranked: ranked matchmaking. Game Speed sets the match speed.")
t1._toggle(v4757, "Enable Auto Queue", "AutoQueue", "Stands in a lift's area (the server joins you on entry), sets its difficulty and starts it with the game's own StartTeleport; or joins ranked or the AFK area.", v4333("queue"))
t1._segmented(v4757, "Queue Into", {
	"Lift",
	"Ranked",
	"AFK"
}, "QueueInto", "Lift: a map lift. Ranked: ranked matchmaking. AFK: the AFK area.", v4333("queue"))
t1.Queue.drop = t1._dropdown(v4757, "Maps", t1.Queue.mapNames(), "QueueMaps", true, "Maps to queue for, every map in the game listed and picked (lobby or match); untick the maps to skip.", v4333("queue"), true)
t1._liveMulti("QueueMaps", t1.Queue.mapNames(), t1.Queue.drop)
t1._segmented(v4757, "Lift Difficulty", t5, "LiftDifficulty", "The lift's difficulty picker (event lifts have their own).", v4333("queue"))
t1._dropdown(v4757, "Queue Actions", {
	"Empty Lift First",
	"Wait For Lobby Chores"
}, "QueueActions", true, "Empty Lift First: prefers a lift with nobody in it. Wait For Lobby Chores: lobby automations finish before the queue. Nothing selected = the first free picked lift at once.", v4333("queue"), true)
t1._range(v4757, "Queue Delay", "QueueDelay", "Random wait before starting the lift; the status counts down.")
GlowButton(v4757, "Teleport", v4337(function()
	local v4758 = t1.Queue.best()

	return v4758 and v4758.area.Position or nil
end, "Auto Queue"))
t1._restore(v4757, "Auto Queue")

local v4759 = t318.Queue:DrawSection({
	Name = "Rejoin Offers",
	Position = "right"
})

t1._status(v4759, v4334("AutoRejoin"), v4335(t1.Rejoin.owner))
t1._preset(v4759, "Rejoin Preset", "RejoinPreset", {
	["Accept Offers"] = {
		RejoinAction = "Accept"
	},
	["Decline Offers"] = {
		RejoinAction = "Decline"
	}
}, { "RejoinAction" }, "Accept Offers (recommended): goes back into an unfinished match. Decline Offers: dismisses it.")
t1._toggle(v4759, "Enable Rejoin Offers", "AutoRejoin", "Answers the game's rejoin offer with its own RejoinMatch or CancelRejoinMatch.", v4333("rejoin"))
t1._segmented(v4759, "Answer", {
	"Accept",
	"Decline"
}, "RejoinAction", "Accept: rejoins the unfinished match. Decline: dismisses the offer.", v4333("rejoin"))
t1._restore(v4759, "Rejoin Offers")

local v4760 = t318.AltFarm:DrawSection({
	Name = "Host",
	Position = "left"
})

t1._status(v4760, function()
	return t15.PartyRole == "Host"
end, v4335(t1.Party.owner))
t1._preset(v4760, "Host Preset", "HostPreset", {
	["Wait For Alts"] = {
		AutoInvite = true,
		WaitForAlts = true,
		AltWaitTime = 60
	},
	["Invite Only"] = {
		AutoInvite = true,
		WaitForAlts = false,
		AltWaitTime = 60
	}
}, {
	"AutoInvite",
	"WaitForAlts",
	"AltWaitTime"
}, "Wait For Alts (recommended): invites your alts and starts the lift once they are in it (or Alt Wait Time ran out). Invite Only: starts without waiting.")
t1._segmented(v4760, "Role", {
	"Off",
	"Host",
	"Alt"
}, "PartyRole", "Host: invites and starts. Alt: accepts the host's invite; its Auto Queue leaves starting to the host.", v4333("party", "queue"))
t1._toggle(v4760, "Auto Invite", "AutoInvite", "Invites each alt in the server with the game's own Parties_InvitePlayer, once a minute.", v4333("party"))
t1._toggle(v4760, "Wait For Alts", "WaitForAlts", "Auto Queue waits for the alts to stand in your lift.", v4333("queue"))
t1._ctl.PartyAltNames = v4760:AddTextBox({
	Name = "Alt Names",
	Default = t15.PartyAltNames,
	Placeholder = "Alt1, Alt2",
	Flag = "PartyAltNames",
	Callback = function(p1007)
		t15.PartyAltNames = tostring(p1007 or "")
		t1._saveSoon()
		t1._wake("party")
	end
})
t1._track(v4760, "PartyAltNames")
t1.registerStatus({
	para = v4760:AddParagraph({
		Title = "Alts",
		Content = ""
	}),
	on = function()
		return t15.PartyRole == "Host"
	end,
	live = t1.Party.altsText,
	idle = "[IDLE]"
})
t1._slider(v4760, "Alt Wait Time", 5, 300, "AltWaitTime", "Seconds the lift waits for alts.", nil, " s")
t1._restore(v4760, "Host")

local v4761 = t318.AltFarm:DrawSection({
	Name = "Alt",
	Position = "right"
})

t1._status(v4761, function()
	return t15.PartyRole == "Alt"
end, v4335(t1.Party.owner))
t1._preset(v4761, "Alt Preset", "AltPreset", {
	Follow = {
		AutoAccept = true
	},
	Manual = {
		AutoAccept = false
	}
}, { "AutoAccept" }, "Follow (recommended): accepts the host's party invite. Manual: you accept.")
t1._toggle(v4761, "Auto Accept Invite", "AutoAccept", "Accepts the invite with the game's own Parties_AcceptInvite. Each alt answers its own results screen with Match End (Play Again is a per-player vote).", v4333("party"))
t1._ctl.PartyHostName = v4761:AddTextBox({
	Name = "Host Name",
	Default = t15.PartyHostName,
	Placeholder = "Empty = any host",
	Flag = "PartyHostName",
	Callback = function(p1008)
		t15.PartyHostName = tostring(p1008 or "")
		t1._saveSoon()
		t1._wake("party")
	end
})
t1._track(v4761, "PartyHostName")
t1._restore(v4761, "Alt")

local v4762 = t318.Events:DrawSection({
	Name = "Event Quests",
	Position = "left"
})

t1._status(v4762, v4334("AutoQuests"), v4335(t1.Event.owner))
t1._bar(v4762, "Quest", v4334("AutoQuests"), function()
	local v4763 = t1.Event.state()
	local v4764 = v4763 and v4763.quest and tonumber(v4763.quest.Goal)

	if v4764 and v4764 > 0 then
		return v4763.progress / v4764 * 100, t1._title(v4763.quest.Id) .. " " .. v4763.progress .. "/" .. v4764
	end

	return nil
end)
t1._preset(v4762, "Quests Preset", "QuestsPreset", {
	["Whole Chain"] = {
		QuestActions = {
			"Start Quests",
			"Claim Rewards",
			"Watch Intros"
		}
	},
	["Claim Only"] = {
		QuestActions = { "Claim Rewards" }
	}
}, { "QuestActions" }, "Whole Chain (recommended): starts the event's quest chain, marks each intro seen and claims every finished quest. Claim Only: only claims.")
t1._toggle(v4762, "Enable Event Quests", "AutoQuests", "Uses the event's own Thanksgiving_StartQuests, Thanksgiving_SeenIntro and Thanksgiving_ClaimQuest; matches, turkeys and map turkeys fill the quests.", v4333("quests"))
t1._dropdown(v4762, "Quest Actions", {
	"Start Quests",
	"Claim Rewards",
	"Watch Intros"
}, "QuestActions", true, "Start Quests: starts the chain. Claim Rewards: claims each finished quest. Watch Intros: marks each intro seen. Nothing selected = waiting.", v4333("quests"), true)
t1._restore(v4762, "Event Quests")

local v4765 = t318.Events:DrawSection({
	Name = "Turkey Hunt",
	Position = "left"
})

t1._status(v4765, v4334("AutoTurkeys"), v4335(t1.Turkey.owner))
t1._preset(v4765, "Turkey Preset", "TurkeyPreset", {
	["Every Turkey"] = {
		TurkeyDelay = {
			Min = 0,
			Max = 0
		}
	},
	Natural = {
		TurkeyDelay = {
			Min = 1,
			Max = 3
		}
	}
}, { "TurkeyDelay" }, "Every Turkey (recommended): picks up every lobby turkey while the Find Turkeys quest is active, one after another. Natural: a 1-3 s pause before each.")
t1._toggle(v4765, "Enable Turkey Hunt", "AutoTurkeys", "Moves to each lobby turkey (Movement mode) and does what its pick up prompt does: the event's own Thanksgiving_FindTurkey.", v4333("turkeys"))
t1._range(v4765, "Turkey Delay", "TurkeyDelay", "Random wait before each turkey. 0-0 = no wait.")
GlowButton(v4765, "Teleport", v4337(function()
	local v4766 = t1.Turkey.list()[1]

	return v4766 and v4766:GetPivot().Position
end, "Turkey Hunt"))
t1._restore(v4765, "Turkey Hunt")

local v4767 = t318.Events:DrawSection({
	Name = "Map Turkeys",
	Position = "right"
})

t1._status(v4767, v4334("AutoMapTurkeys"), v4335(t1.MapT.owner))
t1._preset(v4767, "Map Turkey Preset", "MapTurkeyPreset", {
	["Every Turkey"] = {
		MapTurkeyDelay = {
			Min = 0,
			Max = 0
		}
	},
	Natural = {
		MapTurkeyDelay = {
			Min = 1,
			Max = 3
		}
	}
}, { "MapTurkeyDelay" }, "Every Turkey (recommended): finds every hidden turkey on the match map while the hunt is on. Natural: a 1-3 s pause before each.")
t1._toggle(v4767, "Enable Map Turkeys", "AutoMapTurkeys", "Moves to each hidden map turkey and triggers its own prompt or click detector (executor fireproximityprompt / fireclickdetector).", v4333("mapturkeys"))
t1._range(v4767, "Map Turkey Delay", "MapTurkeyDelay", "Random wait before each map turkey. 0-0 = no wait.")
GlowButton(v4767, "Teleport", v4337(function()
	local v4768 = t1.MapT.list()[1]

	return v4768 and v4768.model:GetPivot().Position
end, "Map Turkeys"))
t1._restore(v4767, "Map Turkeys")

local v4769 = t318.Events:DrawSection({
	Name = "Gift Hunt",
	Position = "right"
})

t1._status(v4769, v4334("AutoGifts"), v4335(t1.Gift.owner))
t1._preset(v4769, "Gift Preset", "GiftPreset", {
	["Every Gift"] = {
		GiftDelay = {
			Min = 0,
			Max = 0
		}
	},
	Natural = {
		GiftDelay = {
			Min = 1,
			Max = 3
		}
	}
}, { "GiftDelay" }, "Every Gift (recommended): collects every lost gift on the match map you have not found. Natural: a 1-3 s pause before each.")
t1._toggle(v4769, "Enable Gift Hunt", "AutoGifts", "Moves onto each lost gift; touching it claims it as the game's own gift script does (FindChristmasGift).", v4333("gifts"))
t1.Gift.drop = t1._dropdown(v4769, "Gifts", t1.Gift.names(), "GiftPicks", true, "Lost gifts to collect, every gift the event lists picked; untick the ones to skip.", v4333("gifts"), true)
t1._liveMulti("GiftPicks", t1.Gift.names(), t1.Gift.drop)
t1._range(v4769, "Gift Delay", "GiftDelay", "Random wait before each gift. 0-0 = no wait.")
GlowButton(v4769, "Teleport", v4337(function()
	local v4770 = t1.Gift.list()[1]

	return v4770 and v4770:GetPivot().Position - Vector3.new(0, 3, 0)
end, "Gift Hunt"))
t1._restore(v4769, "Gift Hunt")

local v4771 = t318.Dice:DrawSection({
	Name = "Auto Roll",
	Position = "left"
})

t1._status(v4771, v4334("AutoRoll"), v4335(t1.Roll.owner))
t1._preset(v4771, "Roll Preset", "RollPreset", {
	["Keep Rare Plus"] = function()
		return {
			RollKeep = t1.Data.rarities(3),
			RollBuySlots = false,
			RollSlotReserve = 0
		}
	end,
	["Keep Epic Plus"] = function()
		return {
			RollKeep = t1.Data.rarities(4),
			RollBuySlots = false,
			RollSlotReserve = 0
		}
	end,
	["Grow Slots"] = function()
		return {
			RollKeep = t1.Data.rarities(3),
			RollBuySlots = true,
			RollSlotReserve = 0
		}
	end
}, {
	"RollKeep",
	"RollBuySlots",
	"RollSlotReserve"
}, "Keep Rare Plus (recommended): keeps a roll of Rare or better, passes the rest. Keep Epic Plus: stricter. Grow Slots: also buys the next unit slot with match money.")
t1._toggle(v4771, "Enable Auto Roll", "AutoRoll", "In Dice World matches, rolls with the game's own RNG_GetRandomUnit and keeps (RNG_AcceptUnit) or passes (RNG_DenyUnit) by rarity.", v4333("roll"))
t1._toggle(v4771, "Buy Slots", "RollBuySlots", "Buys the next unit slot with the bar's own Buy Slot (RNG_BuySlotForUnit) when match money covers its price.", v4333("roll"))
t1.Roll.drop = t1._dropdown(v4771, "Keep Rarities", t1.Data.rarities(), "RollKeep", true, "Rarities kept; a roll of any other rarity is passed. Nothing selected = waiting.", v4333("roll"), true)
t1._slider(v4771, "Slot Reserve", 0, 100000, "RollSlotReserve", "Match money kept back when buying slots.", v4333("roll"), nil)
t1._range(v4771, "Roll Delay", "RollDelay", "Random wait between rolls.")
t1._restore(v4771, "Auto Roll")

local v4772 = t318.Claim:DrawSection({
	Name = "Auto Claim",
	Position = "left"
})

t1._status(v4772, v4334("AutoClaim"), v4335(t1.Claim.owner))
t1._preset(v4772, "Claim Preset", "ClaimPreset", {
	Everything = {
		ClaimList = table.clone(t9),
		ClaimDelay = {
			Min = 0,
			Max = 0
		}
	},
	["Daily Only"] = {
		ClaimList = {
			"Daily Login",
			"Playtime Rewards"
		},
		ClaimDelay = {
			Min = 0,
			Max = 0
		}
	},
	Natural = {
		ClaimList = table.clone(t9),
		ClaimDelay = {
			Min = 2,
			Max = 5
		}
	}
}, {
	"ClaimList",
	"ClaimDelay"
}, "Everything (recommended): every reward family below, the moment each is ready. Daily Only: login and playtime rewards. Natural: everything with a 2-5 s pause before each claim. Quests and the season pass have their own tabs.")
t1._toggle(v4772, "Enable Auto Claim", "AutoClaim", "Claims with each panel's own button packet, only when that panel's own check reads ready (playtime, VIP chest, keys); mail is checked every 5 minutes.", v4333("claim"))
t1._dropdown(v4772, "Claim List", t9, "ClaimList", true, "Daily Login: the daily reward. Playtime Rewards: each playtime tier reached. Level Rewards: each level reward your level has reached, in order. VIP Chest: the VIP reward when ready. Index Mount / Index XP Boost: unit index milestones. Chest Spins: spends your keys. Mail: claims every unpinned package. Nothing selected = waiting.", v4333("claim"), true)
t1._range(v4772, "Claim Delay", "ClaimDelay", "Random wait between claims.")
GlowButton(v4772, "Claim All", function()
	t1.Claim.all()
end)
t1._restore(v4772, "Auto Claim")

local v4773 = t318.Quests:DrawSection({
	Name = "Daily Quests",
	Position = "left"
})

t1._status(v4773, v4334("AutoDailyQuests"), v4335(t1.Quests.owner))
t1._preset(v4773, "Quest Preset", "QuestPreset", {
	["Every Quest"] = {
		QuestSelection = table.clone(t12),
		QuestDelay = {
			Min = 0,
			Max = 0
		}
	},
	["Dailies Only"] = {
		QuestSelection = { "Daily Quests" },
		QuestDelay = {
			Min = 0,
			Max = 0
		}
	},
	Natural = {
		QuestSelection = table.clone(t12),
		QuestDelay = {
			Min = 2,
			Max = 5
		}
	}
}, {
	"QuestSelection",
	"QuestDelay"
}, "Every Quest (recommended): daily and weekly quests plus the all-done bonus, as soon as each is finished. Dailies Only: daily quests. Natural: every quest with a 2-5 s pause before each claim.")
t1._toggle(v4773, "Enable Daily Quests", "AutoDailyQuests", "Claims each finished quest with the Quests panel's own ClaimQuestReward, and the all-done bonus with ClaimQuestsAllCompletedReward, once the progress reaches the quest's goal.", v4333("dquests"))
t1._dropdown(v4773, "Quests", t12, "QuestSelection", true, "Daily Quests / Weekly Quests: each finished quest. Quest Bonus: the reward for finishing every quest of a kind. Nothing selected = waiting.", v4333("dquests"), true)
t1._range(v4773, "Claim Delay", "QuestDelay", "Random wait between claims.")
t1._restore(v4773, "Daily Quests")

local v4774 = t318.Pass:DrawSection({
	Name = "Claim Tiers",
	Position = "left"
})

t1._status(v4774, v4334("AutoPassTiers"), v4335(t1.Tier.owner))
t1._preset(v4774, "Tier Preset", "TierPreset", {
	["Every Track"] = {
		PassTracks = table.clone(t13),
		PassTierDelay = {
			Min = 0,
			Max = 0
		}
	},
	Natural = {
		PassTracks = table.clone(t13),
		PassTierDelay = {
			Min = 2,
			Max = 5
		}
	}
}, {
	"PassTracks",
	"PassTierDelay"
}, "Every Track (recommended): claims every season pass tier your pass XP has reached. Natural: the same with a 2-5 s pause before each claim. Never buys the pass or tier skips.")
t1._toggle(v4774, "Enable Claim Tiers", "AutoPassTiers", "Claims every reached tier with the pass's own SeasonPass_ClaimPassReward (tiers up to the level of your BattlePassXP that are not claimed yet).", v4333("passtiers"))
t1._dropdown(v4774, "Tracks", t13, "PassTracks", true, "Season Pass Tiers: the current season's tier rewards. Nothing selected = waiting.", v4333("passtiers"), true)
t1._range(v4774, "Claim Delay", "PassTierDelay", "Random wait between claims.")
t1._restore(v4774, "Claim Tiers")

local v4775 = t318.Pass:DrawSection({
	Name = "Pass Quests",
	Position = "right"
})

t1._status(v4775, v4334("AutoPassQuests"), v4335(t1.PQ.owner))
t1._preset(v4775, "Pass Quest Preset", "PassQuestPreset", {
	["Every Chain"] = {
		PassChains = table.clone(t14),
		PassQuestDelay = {
			Min = 0,
			Max = 0
		}
	},
	Natural = {
		PassChains = table.clone(t14),
		PassQuestDelay = {
			Min = 2,
			Max = 5
		}
	}
}, {
	"PassChains",
	"PassQuestDelay"
}, "Every Chain (recommended): claims each season pass quest step as soon as it is done, for its pass XP. Natural: the same with a 2-5 s pause before each claim.")
t1._toggle(v4775, "Enable Pass Quests", "AutoPassQuests", "Claims finished season pass quests with each quest's own SeasonPass_ClainQuest; that quest's next step then starts.", v4333("passquests"))
t1._dropdown(v4775, "Quest Lines", t14, "PassChains", true, "Season Pass Quests: every quest line of the current pass. Nothing selected = waiting.", v4333("passquests"), true)
t1._range(v4775, "Quest Delay", "PassQuestDelay", "Random wait between claims.")
t1._restore(v4775, "Pass Quests")

local v4776 = t318.Items:DrawSection({
	Name = "Open Crates",
	Position = "left"
})

t1._status(v4776, v4334("AutoCrates"), v4335(t1.Crates.owner))
t1.registerStatus({
	para = v4776:AddParagraph({
		Title = "Crates Held",
		Content = ""
	}),
	on = function()
		return true
	end,
	live = t1.Crates.heldText,
	idle = ""
})
t1._preset(v4776, "Crates Preset", "CratesPreset", {
	["Open All"] = {
		CrateOrder = "Most",
		CrateMode = "Max",
		CrateKeep = 0,
		CrateDelay = {
			Min = 0,
			Max = 0
		}
	},
	["Keep Ten"] = {
		CrateOrder = "Most",
		CrateMode = "Max",
		CrateKeep = 10,
		CrateDelay = {
			Min = 0,
			Max = 0
		}
	},
	Slow = {
		CrateOrder = "Most",
		CrateMode = "One",
		CrateKeep = 0,
		CrateDelay = {
			Min = 1,
			Max = 2
		}
	}
}, {
	"CrateOrder",
	"CrateMode",
	"CrateKeep",
	"CrateDelay"
}, "Open All (recommended): every picked crate, the one you hold most of first, up to 8 at a time. Keep Ten: the same, keeping 10 of each. Slow: one at a time with a 1-2 s wait.")
t1._toggle(v4776, "Enable Open Crates", "AutoCrates", "Opens the picked crates in the lobby with the inventory's own OpenCrates (up to 8 per open).", v4333("crates"))
t1.Crates.drop = t1._dropdown(v4776, "Crates To Open", t1.Crates.names(), "CrateList", true, "Every crate you own, all picked; untick the ones never to open. New crates are picked.", v4333("crates"), true)
t1._liveMulti("CrateList", t1.Crates.names(), t1.Crates.drop)
t1._segmented(v4776, "Open Order", {
	"Most",
	"Least",
	"Name"
}, "CrateOrder", "Most: the crate you hold the most of first. Least: the fewest first. Name: by name.", v4333("crates"))
t1._segmented(v4776, "Open Mode", {
	"Max",
	"One"
}, "CrateMode", "Max: up to 8 at a time, the inventory's own limit. One: one at a time.", v4333("crates"))
t1._slider(v4776, "Keep Amount", 0, 100, "CrateKeep", "How many of each crate are never opened.", v4333("crates"))
t1._range(v4776, "Crate Delay", "CrateDelay", "Random wait between opens.")
GlowButton(v4776, "Open Crates", function()
	t1.Crates.manual = true
	t1._wake("crates")
end)
t1._restore(v4776, "Open Crates")

local v4777 = t318.Claim:DrawSection({
	Name = "Codes",
	Position = "right"
})

t1._status(v4777, v4334("AutoCodes"), v4335(t1.Codes.owner))
t1._preset(v4777, "Codes Preset", "CodesPreset", {
	["All Known Codes"] = {
		CodeList = table.clone(t8),
		CodeDelay = {
			Min = 0,
			Max = 0
		}
	},
	Natural = {
		CodeList = table.clone(t8),
		CodeDelay = {
			Min = 2,
			Max = 5
		}
	}
}, {
	"CodeList",
	"CodeDelay"
}, "All Known Codes (recommended): tries each listed code once; the server answers. Natural: a 2-5 s pause between codes.")
t1._toggle(v4777, "Enable Codes", "AutoCodes", "Redeems with the code box's own Codes_Redeem; each code is tried once per account.", v4333("codes"))
t1._dropdown(v4777, "Code List", t8, "CodeList", true, "Codes the community lists as active, every code picked. Nothing selected = only Extra Codes.", v4333("codes"), true)
t1._ctl.CodeExtra = v4777:AddTextBox({
	Name = "Extra Codes",
	Default = t15.CodeExtra,
	Placeholder = "CODE1, CODE2",
	Flag = "CodeExtra",
	Callback = function(p1009)
		t15.CodeExtra = tostring(p1009 or "")
		t1._saveSoon()
		t1._wake("codes")
	end
})
t1._track(v4777, "CodeExtra")
t1._range(v4777, "Code Delay", "CodeDelay", "Random wait between codes.")
GlowButton(v4777, "Retry All Codes", function()
	t15.CodesTried = {}
	t1._saveSoon()
	t1._wake("codes")
end)
t1._restore(v4777, "Codes")

local v4778 = t318.Summon:DrawSection({
	Name = "Auto Summon",
	Position = "left"
})

t1._status(v4778, v4334("AutoSummon"), v4335(t1.Summon.owner))
t1._bar(v4778, "Coins", v4334("AutoSummon"), v4336(t1.Summon.owner))
t1._preset(v4778, "Summon Preset", "SummonPreset", {
	["Cheapest Crate"] = {
		SummonAmount = "Ten",
		CoinReserve = 0,
		SummonStopWanted = false
	},
	["Hunt Wanted"] = {
		SummonAmount = "Ten",
		CoinReserve = 0,
		SummonStopWanted = true
	},
	["Keep Coins"] = {
		SummonAmount = "Ten",
		CoinReserve = 10000,
		SummonStopWanted = false
	}
}, {
	"SummonAmount",
	"CoinReserve",
	"SummonStopWanted"
}, "Cheapest Crate (recommended): ten pulls at a time of the cheapest picked crate. Hunt Wanted: the same, stopping once a Wanted Unit drops. Keep Coins: keeps 10,000 coins back.")
t1._toggle(v4778, "Enable Auto Summon", "AutoSummon", "Summons with the game's own Summon1 / Summon10, prices from the crate list the game sends (Summon_GetCrateDatas), confirmed by your coins going down.", v4333("summon"))
t1.Summon.drop = t1._dropdown(v4778, "Crates", t1.Summon.names(), "SummonList", true, "Crates to summon from, every crate listed and picked; the cheapest picked one is used first.", v4333("summon"), true)
t1._liveMulti("SummonList", t1.Summon.names(), t1.Summon.drop)
t1.Summon.wantedDrop = t1._dropdown(v4778, "Wanted Units", { "" }, "SummonWanted", true, "Units you are hunting. With Stop When Found, a pull that gives one of these turns Auto Summon off. Nothing selected = keeps summoning.", v4333("summon"))
t1._toggle(v4778, "Stop When Found", "SummonStopWanted", "Turns Auto Summon off as soon as a pull gives you one of the Wanted Units, so it stops spending coins once you have it.", v4333("summon"))
t1._segmented(v4778, "Summon Amount", {
	"One",
	"Ten"
}, "SummonAmount", "Ten: ten pulls per summon. One: one pull.", v4333("summon"))
t1._slider(v4778, "Coin Reserve", 0, 1000000, "CoinReserve", "Coins kept back.", v4333("summon"))
t1._range(v4778, "Summon Delay", "SummonDelay", "Random wait between summons.")
t1._restore(v4778, "Auto Summon")

local v4779 = t318.Summon:DrawSection({
	Name = "Summon Autosell",
	Position = "right"
})

t1._status(v4779, v4334("AutoAutosell"), t1.Summon.autosellText)
t1._preset(v4779, "Autosell Preset", "AutosellPreset", {
	["Lowest Two"] = function()
		return {
			AutoSellRarities = table.move(t1.Summon.autosellRarities(), 1, 2, 1, {})
		}
	end,
	["Lowest Three"] = function()
		return {
			AutoSellRarities = table.move(t1.Summon.autosellRarities(), 1, 3, 1, {})
		}
	end,
	["Lowest Four"] = function()
		return {
			AutoSellRarities = table.move(t1.Summon.autosellRarities(), 1, 4, 1, {})
		}
	end
}, { "AutoSellRarities" }, "Lowest Two (recommended): the game sells Basic and Uncommon pulls on summon. Lowest Three / Lowest Four: Rare, then Epic too, for more coins and less inventory used.")
t1._toggle(v4779, "Enable Summon Autosell", "AutoAutosell", "Sends the summon screen's own auto-sell switches with every Auto Summon pull (Summon1 / Summon10's auto-sell table); the server then sells those units the moment they are summoned.", v4333("summon"))
t1._dropdown(v4779, "Sell Rarities", t1.Summon.autosellRarities(), "AutoSellRarities", true, "Rarities the game sells on summon. The summon screen has a switch for these seven only. Nothing selected = autosell off for every rarity.", v4333("summon"), true)
t1._restore(v4779, "Summon Autosell")

do
	local v4780 = t1.Data.rarities()
	local v4781 = t318.Units:DrawSection({
		Name = "Equip Best",
		Position = "left"
	})

	t1._status(v4781, v4334("AutoEquip"), v4335(t1.Equip.owner))
	t1._preset(v4781, "Equip Preset", "EquipPreset", {
		Instant = {
			EquipBy = "Smart",
			EquipFarms = 1,
			EquipRarities = {},
			EquipDelay = {
				Min = 0,
				Max = 0
			}
		},
		Natural = {
			EquipBy = "Smart",
			EquipFarms = 1,
			EquipRarities = {},
			EquipDelay = {
				Min = 2,
				Max = 5
			}
		},
		Rarest = {
			EquipBy = "Rarity",
			EquipFarms = 1,
			EquipRarities = {},
			EquipDelay = {
				Min = 0,
				Max = 0
			}
		},
		["Damage Only"] = {
			EquipBy = "Damage",
			EquipFarms = 0,
			EquipRarities = {},
			EquipDelay = {
				Min = 0,
				Max = 0
			}
		}
	}, {
		"EquipBy",
		"EquipFarms",
		"EquipRarities",
		"EquipDelay"
	}, "Instant (recommended): Smart picks plus your best farm, equipped at once. Natural: the same with a 2-5 s pause before each change. Rarest: rarest units first (strongest within a rarity) plus your best farm. Damage Only: highest damage per second, no farms.")
	t1._toggle(v4781, "Enable Equip Best", "AutoEquip", "Fills your hotbar with your strongest units, one copy each (highest stage, then shiny), with the inventory's own ToggleEquipTroop. Auto Loadout owns the team while it is on.", v4333("equip"))
	t1._dropdown(v4781, "Equip By", {
		"Damage",
		"Range",
		"Rarity",
		"Saved Team",
		"Smart"
	}, "EquipBy", false, "How the attackers are ranked after Farm Slots. Smart (recommended): max-level damage per second times range. Damage: highest damage per second. Range: longest max-level range. Rarity: rarest first, strongest within a rarity. Saved Team: the team you saved with Save Current Team, put back whenever it changes.", v4333("equip"))
	t1.Equip.rarDrop = t1._dropdown(v4781, "Equip Rarities", v4780, "EquipRarities", true, "Only equips units of these rarities. None picked = every rarity.", v4333("equip"), true)
	t1._slider(v4781, "Farm Slots", 0, 3, "EquipFarms", "Hotbar slots kept for your best farms (highest max-level wave income); the rest go to attackers. 0 = no farms.", v4333("equip"))
	t1._range(v4781, "Equip Delay", "EquipDelay", "Random wait before each change.")
	GlowButton(v4781, "Save Current Team", function()
		t1.Equip.saveTeam()
	end)
	t1._restore(v4781, "Equip Best")

	local v4782 = t318.Units:DrawSection({
		Name = "Auto Loadout",
		Position = "right"
	})

	t1._status(v4782, v4334("AutoLoadout"), v4335(t1.Loadout.owner))
	t1._preset(v4782, "Loadout Preset", "LoadoutPreset", {
		["Best Copies"] = {
			LoadoutTeams = {}
		}
	}, { "LoadoutTeams" }, "Best Copies: equips the picked units, the highest-stage (then shiny) copy of each; pick your team below.")
	t1._toggle(v4782, "Enable Auto Loadout", "AutoLoadout", "Equips the picked units with the inventory's own ToggleEquipTroop into free hotbar slots.", v4333("loadout"))
	t1.Loadout.drop = t1._dropdown(v4782, "Loadout Units", { "" }, "LoadoutTeams", true, "Units to equip, from every unit you own (the first that fit your slots). Nothing selected = waiting.", v4333("loadout"))
	t1._restore(v4782, "Auto Loadout")

	local v4783 = t318.Units:DrawSection({
		Name = "Auto Sell Units",
		Position = "left"
	})

	t1._status(v4783, v4334("AutoInvSell"), v4335(t1.InvSell.owner))
	t1._preset(v4783, "Sell Units Preset", "InvSellPreset", {
		["Fodder Only"] = function()
			return {
				InvSellRarities = t1.Data.rarities(1, 2),
				InvSellKeep = {
					"Shiny",
					"Traited",
					"Evolved"
				},
				TradeDupes = false
			}
		end,
		["Up To Rare"] = function()
			return {
				InvSellRarities = t1.Data.rarities(1, 3),
				InvSellKeep = {
					"Shiny",
					"Traited",
					"Evolved"
				},
				TradeDupes = false
			}
		end,
		["Trade Dupes"] = function()
			return {
				InvSellRarities = t1.Data.rarities(1, 2),
				InvSellKeep = {
					"Shiny",
					"Traited",
					"Evolved"
				},
				TradeDupes = true
			}
		end
	}, {
		"InvSellRarities",
		"InvSellKeep",
		"TradeDupes"
	}, "Fodder Only (recommended): sells Basic and Uncommon copies. Up To Rare: Rare too. Trade Dupes: trades the fodder in instead of selling. Locked, equipped and signed copies are never sold.")
	t1._toggle(v4783, "Enable Auto Sell Units", "AutoInvSell", "Sells with the inventory's own SellTroops packet.", v4333("invsell"))
	t1._toggle(v4783, "Trade In Dupes", "TradeDupes", "Trades the same copies in with the game's own TradeInDupes instead of selling.", v4333("invsell"))
	t1.InvSell.drop = t1._dropdown(v4783, "Sell Rarities", v4780, "InvSellRarities", true, "Rarities sold. Nothing selected = waiting.", v4333("invsell"), true)
	t1._dropdown(v4783, "Always Keep", {
		"Shiny",
		"Traited",
		"Evolved"
	}, "InvSellKeep", true, "Copies that are never sold. Shiny: shiny copies. Traited: copies with a trait. Evolved: evolved copies.", v4333("invsell"), true)
	t1._range(v4783, "Sell Delay", "InvSellDelay", "Random wait before each sale.")
	t1._restore(v4783, "Auto Sell Units")

	local v4784 = t318.Units:DrawSection({
		Name = "Auto Evolve",
		Position = "right"
	})

	t1._status(v4784, v4334("AutoEvolve"), v4335(t1.Evolve.owner))
	t1._preset(v4784, "Evolve Preset", "EvolvePreset", {
		["Every Ready Unit"] = {
			EvolveDelay = {
				Min = 0,
				Max = 0
			}
		},
		Natural = {
			EvolveDelay = {
				Min = 2,
				Max = 5
			}
		}
	}, { "EvolveDelay" }, "Every Ready Unit (recommended): evolves each picked unit whose next stage's materials you have. Natural: a 2-5 s pause before each.")
	t1._toggle(v4784, "Enable Auto Evolve", "AutoEvolve", "Evolves with the evolution panel's own EvolveSelectedUnit once the game's own requirements (EvolvableUnits) are covered.", v4333("evolve"))
	t1.Evolve.drop = t1._dropdown(v4784, "Evolve Units", t1.Evolve.names(), "EvolveUnits", true, "Every evolvable unit, all picked; untick the ones never to evolve.", v4333("evolve"), true)
	t1._liveMulti("EvolveUnits", t1.Evolve.names(), t1.Evolve.drop)
	t1._range(v4784, "Evolve Delay", "EvolveDelay", "Random wait before each evolve.")
	t1._restore(v4784, "Auto Evolve")

	local v4785 = t318.Units:DrawSection({
		Name = "Auto Lock",
		Position = "left"
	})

	t1._status(v4785, v4334("AutoLock"), v4335(t1.Lock.owner))
	t1._preset(v4785, "Lock Preset", "LockPreset", {
		["Rare Pulls"] = function()
			return {
				LockRarities = t1.Data.rarities(5),
				LockAlso = { "Shiny" }
			}
		end,
		["Everything Good"] = function()
			return {
				LockRarities = t1.Data.rarities(4),
				LockAlso = {
					"Shiny",
					"Traited",
					"Evolved"
				}
			}
		end
	}, {
		"LockRarities",
		"LockAlso"
	}, "Rare Pulls (recommended): locks Legendary and better plus shiny copies, so no sell can take them. Everything Good: Epic and better, traited and evolved too.")
	t1._toggle(v4785, "Enable Auto Lock", "AutoLock", "Locks with the inventory's own SetItemsLocked.", v4333("lock"))
	t1.Lock.drop = t1._dropdown(v4785, "Lock Rarities", v4780, "LockRarities", true, "Rarities locked. Nothing selected = only Also Lock.", v4333("lock"), true)
	t1._dropdown(v4785, "Also Lock", {
		"Shiny",
		"Traited",
		"Evolved"
	}, "LockAlso", true, "Copies locked whatever their rarity.", v4333("lock"), true)
	t1._restore(v4785, "Auto Lock")
end

local v4786 = t318.Traits:DrawSection({
	Name = "Trait Reroll",
	Position = "left"
})

t1._status(v4786, v4334("AutoTrait"), v4335(t1.Trait.owner))
t1._bar(v4786, "Toilet Shards", v4334("AutoTrait"), v4336(t1.Trait.owner))
t1._preset(v4786, "Trait Preset", "TraitPreset", {
	["Top Traits"] = {
		TraitMaxRolls = 0,
		ShardReserve = 0
	},
	["Careful Spend"] = {
		TraitMaxRolls = 25,
		ShardReserve = 100
	}
}, {
	"TraitMaxRolls",
	"ShardReserve"
}, "Top Traits (recommended): rolls until a picked trait. Careful Spend: at most 25 rolls, keeps 100 shards. Never prompts a Robux shard pack.")
t1._toggle(v4786, "Enable Trait Reroll", "AutoTrait", "Rerolls the picked unit with the game's own RerollUnitTrait (10 Toilet Shards a roll) and stops on a picked Target Trait.", v4333("trait"))
t1.Trait.unitDrop = t1._dropdown(v4786, "Unit", { "" }, "TraitUnit", false, "Owned unit to reroll.", v4333("trait"))
t1.Trait.drop = t1._dropdown(v4786, "Target Traits", #t1.Trait.names() > 0 and t1.Trait.names() or { "" }, "TraitTargets", true, "Traits that stop the rolling: every trait the game has (Sharp to Jackpot, farm traits only roll on farm units, Summer traits in the summer zone). Pick the ones to keep; nothing selected = waiting.", v4333("trait"), true)
t1._slider(v4786, "Max Rolls", 0, 1000, "TraitMaxRolls", "0 = no limit.", v4333("trait"))
t1._slider(v4786, "Shard Reserve", 0, 10000, "ShardReserve", "Toilet Shards kept back.", v4333("trait"))
t1._range(v4786, "Roll Delay", "TraitDelay", "Random wait between rolls.")
t1._restore(v4786, "Trait Reroll")

local v4787 = t318.Shop:DrawSection({
	Name = "Auto Boosts",
	Position = "left"
})

t1._status(v4787, v4334("AutoBoosts"), v4335(t1.Boosts.owner))
t1._preset(v4787, "Boosts Preset", "BoostsPreset", {
	["Every Boost"] = {
		BuyBoosts = false,
		GemReserve = 0
	},
	["Buy And Use"] = {
		BuyBoosts = true,
		GemReserve = 1000
	}
}, {
	"BuyBoosts",
	"GemReserve"
}, "Every Boost (recommended): uses each picked owned timed boost, one of a kind at a time. Buy And Use: also buys the shop's Gems boost when none is owned, keeping 1,000 Gems.")
t1._toggle(v4787, "Enable Auto Boosts", "AutoBoosts", "Uses owned timed boosts with the game's own UseTimedBoost.", v4333("boosts"))
t1._toggle(v4787, "Buy Gem Boosts", "BuyBoosts", "Buys the shop's Gems-priced boost (PurchaseBoosts) while it is listed and none is owned. Robux boosts are never bought. Off by default.", v4333("boosts"))
t1.Boosts.drop = t1._dropdown(v4787, "Boosts", t1.Boosts.names(), "BoostPicks", true, "Every owned boost, all picked; untick the ones to keep.", v4333("boosts"), true)
t1._liveMulti("BoostPicks", t1.Boosts.names(), t1.Boosts.drop)
t1._slider(v4787, "Gem Reserve", 0, 100000, "GemReserve", "Gems kept back when buying.", v4333("boosts"))
t1._range(v4787, "Boost Delay", "BoostDelay", "Random wait before each boost.")
t1._restore(v4787, "Auto Boosts")

local v4788 = t318.Shop:DrawSection({
	Name = "Crate Shop",
	Position = "left"
})

t1._status(v4788, v4334("AutoCrateShop"), v4335(t1.CrateShop.owner))
t1._preset(v4788, "Crate Shop Preset", "CrateShopPreset", {
	["Event Crates"] = {
		CrateShopPicks = {
			"OG Camera Crate",
			"Raid Crate"
		},
		CrateShopReserve = 0
	},
	["Raid Only"] = {
		CrateShopPicks = { "Raid Crate" },
		CrateShopReserve = 0
	}
}, {
	"CrateShopPicks",
	"CrateShopReserve"
}, "Event Crates (recommended): spends Raid Tickets and OG Coins on their crates, 10 at a time when affordable. Raid Only: only Raid crates. Robux crates are never bought.")
t1._toggle(v4788, "Enable Crate Shop", "AutoCrateShop", "Buys event crates with the shop's own PurchaseCrates while that shop is open in the lobby; Open Crates then opens them.", v4333("crateshop"))
t1._dropdown(v4788, "Crates", {
	"OG Camera Crate",
	"Raid Crate",
	"Speaker Armada Crate"
}, "CrateShopPicks", true, "OG Camera Crate: bought with OG Coins. Raid Crate: bought with Raid Tickets. Speaker Armada Crate: bought with Gems. Nothing selected = waiting.", v4333("crateshop"), true)
t1._slider(v4788, "Currency Reserve", 0, 10000, "CrateShopReserve", "Currency kept back (tickets, coins or Gems).", v4333("crateshop"))
t1._range(v4788, "Buy Delay", "CrateShopDelay", "Random wait between purchases.")
t1._restore(v4788, "Crate Shop")

local v4789 = t318.Shop:DrawSection({
	Name = "Evo Core Shop",
	Position = "right"
})

t1._status(v4789, v4334("AutoEvo"), v4335(t1.Evo.owner))
t1._preset(v4789, "Evo Preset", "EvoPreset", {
	Cores = {
		EvoKinds = { "Evo Core" },
		EvoAmount = "One",
		EvoMaxBuys = 5
	},
	Energized = {
		EvoKinds = { "Energized Core" },
		EvoAmount = "One",
		EvoMaxBuys = 5
	}
}, {
	"EvoKinds",
	"EvoAmount",
	"EvoMaxBuys"
}, "Cores (recommended): buys Evo Cores with in-game currency. Energized: Energized Cores. Both stop at Max Buys per session.")
t1._toggle(v4789, "Enable Evo Core Shop", "AutoEvo", "Buys with the shop's own BuyEvoCore / BuyEnergizedEvoCore, confirmed by your currency changing.", v4333("evo"))
t1._dropdown(v4789, "Cores", {
	"Evo Core",
	"Energized Core"
}, "EvoKinds", true, "Evo Core / Energized Core: the cores to buy. Nothing selected = waiting.", v4333("evo"), true)
t1._segmented(v4789, "Amount", {
	"One",
	"Five"
}, "EvoAmount", "One: one core per purchase. Five: five.", v4333("evo"))
t1._slider(v4789, "Max Buys", 1, 100, "EvoMaxBuys", "Purchases per session.", v4333("evo"))
t1._range(v4789, "Evo Delay", "EvoDelay", "Random wait between purchases.")
t1._restore(v4789, "Evo Core Shop")

local v4790 = t318.PlayerMods:DrawSection({
	Name = "Movement",
	Position = "left"
})

t1._status(v4790, function()
	return true
end, function()
	return t1.Move.text
end)
t1._dropdown(v4790, "Movement Mode", {
	"Teleport",
	"Tween",
	"Walk"
}, "MoveMode", false, "How Auto Queue reaches a lift and how Turkey Hunt, Map Turkeys and Gift Hunt reach their targets, plus each Teleport button.", function()
	t1.Move.text = "[READY] " .. t15.MoveMode
end, true)
t1._slider(v4790, "Tween Speed", 20, 500, "TweenSpeed", "Glide speed in Tween mode.", nil, " studs/s")
t1._slider(v4790, "Walk Speed", 16, 150, "WalkSpeed", "Walking speed in Walk mode.", nil, " studs/s")
t1._restore(v4790, "Movement")

do
	local t361 = {
		"Fly",
		"Infinite Jump",
		"Jump Boost",
		"Noclip",
		"Speed"
	}
	local v4792 = t318.PlayerMods:DrawSection({
		Name = "Player Mods",
		Position = "right"
	})

	t1._status(v4792, v4334("MoveMods"), t1.Walk.modsText)
	t1._preset(v4792, "Player Mods Preset", "MoveModPreset", {
		Blatant = {
			MoveModActions = t361,
			ModWalkSpeed = 100,
			ModFlySpeed = 120,
			ModJumpPower = 120
		},
		["Speed Only"] = {
			MoveModActions = {
				"Infinite Jump",
				"Speed"
			},
			ModWalkSpeed = 60,
			ModFlySpeed = 120,
			ModJumpPower = 120
		}
	}, {
		"MoveModActions",
		"ModWalkSpeed",
		"ModFlySpeed",
		"ModJumpPower"
	}, "Blatant (recommended): fly, noclip, fast walking and big jumps. Speed Only: faster walking and air jumps.")
	t1._toggle(v4792, "Enable Player Mods", "MoveMods", "Mods on your own character.", v4333("walk"))
	t1._slider(v4792, "Walk Speed", 16, 300, "ModWalkSpeed", "Walking speed for Speed.", v4333("walk"))
	t1._slider(v4792, "Fly Speed", 20, 400, "ModFlySpeed", "Flying speed for Fly.")
	t1._slider(v4792, "Jump Power", 50, 400, "ModJumpPower", "Jump power for Jump Boost.", v4333("walk"))
	t1._dropdown(v4792, "Mod Actions", t361, "MoveModActions", true, "Fly: WASD plus Space and Left Ctrl. Noclip: walk through walls. Speed: Walk Speed. Jump Boost: Jump Power. Infinite Jump: jump again in the air. Nothing selected = no mods.", v4333("walk"))
	t1._restore(v4792, "Player Mods", function()
		t1._wake("walk")
	end)
end

local v4793 = t318.Esp:DrawSection({
	Name = "PATH VISUALS",
	Position = "left"
})

v4339(v4793, "Path Route", "EspRoute", "Every enemy lane on the map.")
v4339(v4793, "Path Nodes", "EspNodes", "The lane's corners.")
v4339(v4793, "Path Direction", "EspDirection", "Arrows in the direction enemies walk.")

local v4794 = t318.Esp:DrawSection({
	Name = "COMBAT VISUALS",
	Position = "right"
})

v4339(v4794, "Unit Ranges", "EspRanges", "Attack range of your placed units at their current level.")
v4339(v4794, "Enemy Info", "EspEnemies", "Name over every enemy, plus the details below.")
t1._dropdown(v4794, "Enemy Detail", {
	"Distance",
	"Health",
	"Tags"
}, "EspEnemyDetail", true, "Health: current and max health. Tags: [BOSS]. Distance: studs from you.", function()
	t1._wake("esp")
end)

local v4795 = t318.Grids:DrawSection({
	Name = "Valid Spots",
	Position = "left"
})

t1.registerStatus({
	para = v4795:AddParagraph({
		Title = "Spots",
		Content = ""
	}),
	on = function()
		return t15.EspSpots == true
	end,
	live = t1.Plan.spotsText,
	idle = "[IDLE]"
})
t1._preset(v4795, "Spots Preset", "SpotsPreset", {
	["Every Spot"] = {
		EspSpotLimit = 1500
	},
	["Inner Rows"] = {
		EspSpotLimit = 300
	}
}, { "EspSpotLimit" }, "Every Spot (recommended): every tile of the Pattern Smart Deploy places on. Inner Rows: the 300 tiles nearest the lanes, for weaker devices.")
v4339(v4795, "Valid Spots", "EspSpots", "Draws the picked Pattern as its own tiles (hexagons, squares, diamonds, bricks or triangles; nothing for Random): every spot Smart Deploy places on, on ground the game's own placement check accepts (a ground container with no cover or obstruction) beside the lanes inside Deploy Coverage. Only you see them.")
t1._slider(v4795, "Spot Limit", 10, 3000, "EspSpotLimit", "Most tiles drawn, inner rows first.", function()
	t1._wake("esp")
end)
t1._restore(v4795, "Valid Spots", function()
	t1._wake("esp")
end)

local v4796 = t318.Grids:DrawSection({
	Name = "Build Ground",
	Position = "right"
})

t1._status(v4796, v4334("EspGround"), function()
	if t1.Ctx.place() ~= "MATCH" then
		return "[IDLE] Build Ground | Match Only"
	end

	if t1.Place.folders() then
		return "[ACTIVE] " .. (t15.EspGroundOutline == true and "Outlining" or "Highlighting") .. " | Ground"
	end

	return "[WAITING] Awaiting Ground | Map Loading"
end)
t1._preset(v4796, "Ground Preset", "GroundPreset", {
	["Both Surfaces"] = {
		EspGroundOutline = false
	},
	Outlines = {
		EspGroundOutline = true
	}
}, { "EspGroundOutline" }, "Both Surfaces (recommended): fills the ground units can be placed on. Outlines: its edges only.")
v4339(v4796, "Build Ground", "EspGround", "Highlights the ground container the game's own placement casts onto (getGroundFilter).")
t1._toggle(v4796, "Outline Only", "EspGroundOutline", "Draws only the edges, so the ground stays visible under them.", function()
	t1._wake("esp")
end)
t1._restore(v4796, "Build Ground", function()
	t1._wake("esp")
end)

local v4797 = t318.Grids:DrawSection({
	Name = "Road",
	Position = "left"
})

t1._status(v4797, v4334("EspPath"), function()
	if t1.Ctx.place() ~= "MATCH" then
		return "[IDLE] Road | Match Only"
	end

	if t1.Paths.get() then
		return "[ACTIVE] Road | Lane Ribbon"
	end

	return "[ACTIVE] Road | Road Parts"
end)
v4339(v4797, "Road", "EspPath", "Highlights the road the enemies walk.")
t1._restore(v4797, "Road", function()
	t1._wake("esp")
end)

local v4798 = t318.Grids:DrawSection({
	Name = "Max Range Ring",
	Position = "left"
})

t1._status(v4798, v4334("EspMaxRange"), function()
	if t1.Ctx.place() ~= "MATCH" then
		return "[IDLE] Max Range Ring | Match Only"
	end

	if t1.Vis.ring then
		return "[ACTIVE] Max Range Ring | Placing"
	end

	return "[READY] Max Range Ring | Place A Unit By Hand"
end)
v4339(v4798, "Max Range On Placement", "EspMaxRange", "While you place a unit by hand, a second ring around the game's own range ring shows its range at max upgrade.", "placering")
t1._restore(v4798, "Max Range Ring", function()
	t1._wake("placering")
end)

do
	local v4799 = t318.Webhook:DrawSection({
		Name = "Webhook",
		Position = "left"
	})

	t1._status(v4799, v4334("Webhook"), v4335(t1.Hook.owner))
	t1._toggle(v4799, "Enable Webhook", "Webhook", "Sends the alerts turned on in Match Results, Wave Alerts, Summon Alerts and Drop Alerts to your Discord webhook, at most one message every 2 seconds; alerts that arrive together are combined into one message. Turning it on sends a connected message as the test.", function(p1010)
		t1.Hook.parked = nil

		if p1010 then
			t1.Hook.greeted = nil
			t1.Hook.greet()
		end

		t1._wake("webhook")
	end)

	local v4800 = v4799:AddTextBox({
		Name = "Webhook URL",
		Default = tostring(t15.WebhookUrl or ""),
		Placeholder = "discord.com/api/webhooks/...",
		Flag = "WebhookUrl",
		Callback = function(p1011)
			t15.WebhookUrl = tostring(p1011 or "")
			t1._saveSoon()
			t1._alarm("hookGreet", 1.5, "hook:greet")
			t1._wakeThrottled("webhook", 0.5)
			t1._wakeThrottled("status", 0.5)
		end
	})

	if v4800 and v4800.Link then
		v4800.Link:AddHelper({
			Text = "Discord channel > Edit Channel > Integrations > Webhooks > Copy Webhook URL. Kept when you restore defaults."
		})
	end

	local v4801 = v4799:AddTextBox({
		Name = "Discord User ID",
		Default = tostring(t15.WebhookUserId or ""),
		Placeholder = "Ping me (optional)",
		Flag = "WebhookUserId",
		Callback = function(p1012)
			t15.WebhookUserId = tostring(p1012 or "")
			t1._saveSoon()
		end
	})

	if v4801 and v4801.Link then
		v4801.Link:AddHelper({
			Text = "Your numeric Discord user ID (Developer Mode > right click your name > Copy User ID). Pinged by the alerts set to ping in each alert section. Kept when you restore defaults."
		})
	end

	GlowButton(v4799, "Send Test Message", function()
		if t15.Webhook then
			if t1.Hook.url() then
				local Hook = t1.Hook

				t1.Hook.parked = nil
				Hook.greeted = nil
				t1.Hook.greet()
			else
				t1.Hook.owner.text = "[WAITING] Awaiting URL"
			end
		else
			t1.Hook.owner.text = "[WAITING] Awaiting Webhook"
		end

		t1._wake("status")
	end)
	t1._restore(v4799, "Webhook")
end

local v4803 = t318.Webhook:DrawSection({
	Name = "Match Results",
	Position = "right"
})

t1._status(v4803, v4334("HookMatch"), t1.Hook.recordText)
t1._dropdown(v4803, "Send On", {
	"Every Match",
	"Wins Only",
	"Losses Only",
	"Summaries Only"
}, "HookMatchSend", false, "Every Match (recommended): a Victory or Defeat alert when each results screen opens. Summaries Only: just the session summary below.", nil, true)
t1._toggle(v4803, "Enable Match Alerts", "HookMatch", "Sends each match's result from the game's own results screen (ShowMatchFinishStat) and the session summaries. The win/loss record above always counts, alerts on or off; it carries across the lobby and match servers (run the script in both) and starts over after an hour without a match.", v4333("status"))
t1._dropdown(v4803, "Match Details", {
	"Difficulty",
	"Map And Mode",
	"Rewards",
	"Session Record",
	"Time",
	"Waves"
}, "HookMatchDetails", true, "Lines in each match alert. Difficulty: the voted difficulty. Rewards: every reward row of the results screen (coins, gems, XP, crates, items). Time: the match length from its timer. Waves: the wave reached. Nothing selected = just the result.")
t1._dropdown(v4803, "Match Actions", {
	"Disconnect Alert",
	"Ping On Disconnect",
	"Ping On Loss",
	"Ping On Summary",
	"Ping On Win"
}, "HookMatchActions", true, "Disconnect Alert: an alert with the reason when Roblox disconnects or kicks you, so you know a farm stopped. The Ping options ping your Discord user ID with that alert. Nothing selected = no pings.")
t1._slider(v4803, "Summary Every", 0, 50, "HookSummaryEvery", "Matches between session summaries (matches, record, best streak, session length). 0 = off.", nil, " matches")
t1._restore(v4803, "Match Results", t1.Hook.resetRecord)

local v4804 = t318.Webhook:DrawSection({
	Name = "Wave Alerts",
	Position = "right"
})

t1._status(v4804, v4334("HookWaves"), function()
	return t1.Hook.groupText("wave", "[READY] Wave Alerts | Every " .. math.max(1, t1._n(t15.HookWaveEvery, 1)) .. " Waves")
end)
t1._toggle(v4804, "Enable Wave Alerts", "HookWaves", "Sends a wave report when a new wave starts, with the details picked in Wave Actions.", v4333("status"))
t1._slider(v4804, "Wave Every", 1, 50, "HookWaveEvery", "Waves between reports. 1 = every wave; 5 (recommended) reports waves 5, 10, 15 and so on.", v4333("status"), " waves")
t1._dropdown(v4804, "Wave Actions", {
	"Cash",
	"Enemies Left",
	"Ping Me",
	"Towers Placed",
	"Wave Time"
}, "HookWaveActions", true, "Cash: your match Money. Enemies Left: enemies on the path. Towers Placed: your units on the board. Wave Time: how long the last wave took. Ping Me: pings your Discord user ID.")
t1._restore(v4804, "Wave Alerts")

local v4805 = t318.Webhook:DrawSection({
	Name = "Summon Alerts",
	Position = "left"
})

t1._status(v4805, v4334("HookSummons"), function()
	return t1.Hook.groupText("summon", "[READY] Summon Alerts | " .. tostring(t15.HookSummonRarity))
end)
t1._dropdown(v4805, "Alert Rarity", {
	"Every Unit",
	"Rare And Above",
	"Epic And Above",
	"Legendary And Above",
	"Mythic Only"
}, "HookSummonRarity", false, "Lowest rarity that sends a summon alert, by the game's own rarity order. Legendary And Above (recommended) keeps it to the rare pulls. Shiny units always alert.", v4333("status"), true)
t1._toggle(v4805, "Enable Summon Alerts", "HookSummons", "One alert per unit at or above the alert rarity, from the units the server sends back after each summon (SummonedTroops), by Auto Summon or by hand.", v4333("status"))
t1._toggle(v4805, "Ping Me", "HookSummonPing", "Pings your Discord user ID with each summon alert.")
t1._restore(v4805, "Summon Alerts")

local v4806 = t318.Webhook:DrawSection({
	Name = "Drop Alerts",
	Position = "left"
})

t1._status(v4806, v4334("HookDrops"), function()
	local HookDropTypes = type(t15.HookDropTypes) == "table" and t15.HookDropTypes or {}

	return t1.Hook.groupText("drop", #HookDropTypes > 0 and "[READY] Drop Alerts | " .. t1.Hook.names(HookDropTypes) or "[WAITING] Awaiting Drops")
end)
t1._toggle(v4806, "Enable Drop Alerts", "HookDrops", "Sends the crates and items a match gives you, read from the results screen's reward rows.", v4333("status"))
t1._dropdown(v4806, "Drop Types", {
	"Crates",
	"Items"
}, "HookDropTypes", true, "Which results-screen drops send an alert, one alert per drop. Crates: unit crates. Items: every other item row (shards, cores, event items). Nothing selected = none.", v4333("status"))
t1._dropdown(v4806, "Drop Actions", {
	"Ping On Crate",
	"Ping On Item"
}, "HookDropActions", true, "Which drops ping your Discord user ID. Nothing selected = no pings.")
t1._restore(v4806, "Drop Alerts")
t1._clean(t1._conn, UserInputService.InputBegan, function(p1013, p1014)
	if p1014 or p1013.KeyCode == Enum.KeyCode.Unknown or not t1._kbReg or UserInputService:GetFocusedTextBox() then
		return
	end

	local Name = p1013.KeyCode.Name

	for _, v in ipairs(t1._kbReg) do
		local ok, result = pcall(function()
			return v.kb:GetValue()
		end)

		if ok and (result == nil or result == "") and t15[v.kbFlag] ~= "None" then
			t15[v.kbFlag] = "None"
			t1._saveSoon()
		end

		if ok and result ~= "None" and Name == result then
			if not v.press then
				t15[v.flag] = not t15[v.flag]
				pcall(function()
					v.control:SetValue(t15[v.flag])
				end)
			elseif t15[v.flag] then
				v.press()
			end
		end
	end
end)
t1._restoreIdentity()
t1._clean(v4330.BuildSettings)

do
	local function v4813(p1015, p1016, p1017, p1018)
		if not p1015 or #p1017 == 0 then
			return
		end

		if p1018 then
			local t362 = {}

			for _, v in ipairs(t15[p1016]) do
				if table.find(p1017, v) then
					t362[#t362 + 1] = v
				end
			end

			t15[p1016] = t362
			t1._refreshValues(p1015, p1017, t1._set(t362))
		else
			if not table.find(p1017, t15[p1016]) then
				t15[p1016] = p1017[1]
			end

			t1._refreshValues(p1015, p1017, t15[p1016])
		end
	end

	t1._reapplyLoadoutPresets = function()
		local t363 = {}

		for _, v in ipairs(t1.Match.slots()) do
			t363[#t363 + 1] = v.slot .. "=" .. tostring(v.id)
		end

		if #t363 == 0 then
			return
		end

		local loadoutSig = table.concat(t363, ",")

		if loadoutSig == t1._loadoutSig then
			return
		end

		t1._loadoutSig = loadoutSig

		for k, loadoutPreset in pairs(t1._loadoutPresets) do
			local v4823 = loadoutPreset[t15[k]]

			if type(v4823) == "function" then
				local ok, result = pcall(v4823)

				if ok and type(result) == "table" then
					result.UpgradePriority = nil
					result.CustomPriority = nil
					result.DeployFill = nil
					t1._applyValues(result)
				end
			end
		end
	end

	local function v4826(p1019, p1020, p1021)
		if not p1019 then
			return
		end

		local v4827 = table.clone(p1021)
		local v4828 = type(t15[p1020]) == "table" and t15[p1020] or {}

		for _, v in ipairs(v4828) do
			if not table.find(v4827, v) then
				v4827[#v4827 + 1] = v
			end
		end

		if #v4827 > 0 then
			t1._refreshValues(p1019, t1._sorted(v4827), t1._set(t15[p1020]))
		end
	end

	t1.UI_hydrate = function()
		pcall(t1.AutoWalk.syncUnits)

		if t1.Play.refreshRarities then
			pcall(t1.Play.refreshRarities)
		end

		pcall(t1._reapplyLoadoutPresets)

		if t1.Play.refreshPaths then
			pcall(t1.Play.refreshPaths)
		end

		pcall(function()
			if t1.Upg.farmDrop then
				t1._liveMulti("UpgradeFarmUnits", t1.Data.farms(), t1.Upg.farmDrop)
			end

			if t1.Sell.farmDrop then
				t1._liveMulti("SellFarmUnits", t1.Data.farms(), t1.Sell.farmDrop)
			end
		end)
		pcall(function()
			if t1.Ability.drop then
				t1._liveMulti("AbilityPicks", t1.Ability.names(), t1.Ability.drop)
			end
		end)
		pcall(function()
			if t1.DiffVote.drop then
				t1._liveMulti("DifficultyPicks", t1.DiffVote.list(), t1.DiffVote.drop)
			end
		end)
		pcall(function()
			if t1.Gift.drop then
				t1._liveMulti("GiftPicks", t1.Gift.names(), t1.Gift.drop)
			end
		end)
		pcall(function()
			local v4831 = t1.Data.rarities()

			v4813(t1.Roll.drop, "RollKeep", v4831, true)
			v4813(t1.Lock.drop, "LockRarities", v4831, true)

			if t1.InvSell.drop then
				t1._refreshValues(t1.InvSell.drop, v4831, t1._set(t15.InvSellRarities))
			end

			if t1.Equip.rarDrop then
				t1._refreshValues(t1.Equip.rarDrop, v4831, t1._set(t15.EquipRarities))
			end
		end)
		pcall(function()
			v4826(t1.Trait.drop, "TraitTargets", t1.Trait.names())
		end)
		pcall(function()
			if t1.Queue.drop then
				t1._liveMulti("QueueMaps", t1.Queue.mapNames(), t1.Queue.drop)
			end
		end)

		if t1.Ctx.place() == "LOBBY" then
			pcall(function()
				if not (t1.Summon.crates or t1.Summon._loading) then
					t1.Summon._loading = true
					task.spawn(function()
						pcall(t1.Summon.load)
						t1.Summon._loading = false
					end)
				end

				if t1.Summon.drop then
					t1._liveMulti("SummonList", t1.Summon.names(), t1.Summon.drop)
				end

				v4826(t1.Summon.wantedDrop, "SummonWanted", t1.Summon.unitNames())
			end)
			pcall(function()
				if t1.Crates.drop then
					t1._liveMulti("CrateList", t1.Crates.names(), t1.Crates.drop)
				end
			end)
			pcall(function()
				if t1.Evolve.drop then
					t1._liveMulti("EvolveUnits", t1.Evolve.names(), t1.Evolve.drop)
				end
			end)
			pcall(function()
				if t1.Boosts.drop then
					t1._liveMulti("BoostPicks", t1.Boosts.names(), t1.Boosts.drop)
				end
			end)
			pcall(function()
				local v4832 = t1.Loadout.names()

				v4826(t1.Loadout.drop, "LoadoutTeams", v4832)
				v4813(t1.Trait.unitDrop, "TraitUnit", #v4832 > 0 and v4832 or { "" })
			end)
		end

		pcall(function()
			local t364 = {}

			for _, v in ipairs(t1.Match.slots()) do
				if not table.find(t364, v.name) then
					t364[#t364 + 1] = v.name
				end
			end

			for _, sellTower in ipairs(t15.SellTowers) do
				if not table.find(t364, sellTower) then
					t364[#t364 + 1] = sellTower
				end
			end

			if #t364 > 0 then
				t1._refreshValues(t1.Sell.drop, t1._sorted(t364), t1._set(t15.SellTowers))
			end
		end)

		if t1.Macro.refreshList then
			pcall(t1.Macro.refreshList)
		end

		if t1.Pick.refreshMaps then
			pcall(t1.Pick.refreshMaps)
		end

		pcall(function()
			local v4838 = t1.Match.slots()
			local limitDrops = t1.Play.limitDrops or {}

			for k, limitDrop in pairs(limitDrops) do
				local n109 = 20
				local v4843

				for _, v in ipairs(v4838) do
					if v.slot == k then
						v4843 = t1.Play.typeLimit(v.id)
						n109 = math.clamp(v4843 or 20, 1, 20)
					end
				end

				local t365 = { v4843 and "Game Limit | " .. v4843 or "Game Limit" }
				local v4847 = t15["SlotLimit" .. k]

				if tonumber(v4847) then
					n109 = math.clamp(math.max(n109, tonumber(v4847)), 1, 20)
				end

				for i = 1, n109 do
					t365[#t365 + 1] = tostring(i)
				end

				if not table.find(t365, v4847) then
					v4847 = t365[1]
					t15["SlotLimit" .. k] = v4847
				end

				t1._refreshValues(limitDrop, t365, v4847)
			end
		end)

		if t1._slotRowsRefresh then
			pcall(t1._slotRowsRefresh)
		end
	end
end

t1._wakeHandlers.hydrate = function()
	pcall(t1.UI_hydrate)
end

do
	t1._wakeHandlers.hydrateSoon = function()
		t1._wakeThrottled("hydrate", 3)
	end
end

t1._wake("hydrate")
pcall(t1.Pick.onSaved)
t1._wakeAll()
t1._clean(task.defer, t1._resyncStatuses)

local Generation = t1.Generation

task.delay(5, function()
	if not t1.Running or Generation ~= t1.Generation then
		return
	end

	pcall(t1.UI_hydrate)
	t1._wakeAll()
end)