-- Originally protected by Luraph 15.1

-- The Forest | Made by MrHavoc
-- Discord: discord.gg/znN2aebpZ4

local spilled5 = {}; local spilled4 = {}; local spilled3 = {}; local spilled2 = {}; local spilled = {}; local cider = { Globals = { Key = "CIDER", ["Config Mode"] = "File" } }

spilled5.main = {
["Silent Aim"] = { Selection = "Target" },
Triggerbot = { Selection = "Target" },
Brand = {
Enabled = true,
Feature = Color3.fromRGB(255, 255, 255),
Accent = Color3.fromRGB(100, 180, 255),
Position = "Low Center",
},
Checks = {
Targeting = {
Knocked = true,
Grabbed = true,
Vehicle = true,
Visible = false,
Tool = false,
["Self Knocked"] = false,
Crew = true,
},
Aimbot = {
Knocked = true,
Grabbed = true,
Vehicle = true,
Visible = true,
Tool = false,
["Self Knocked"] = false,
Crew = true,
},
["Silent Aim"] = {
Knocked = true,
Grabbed = true,
Vehicle = true,
Visible = true,
Tool = false,
["Self Knocked"] = false,
Crew = true,
},
Triggerbot = {
Knocked = true,
Grabbed = true,
Vehicle = true,
Visible = true,
Tool = false,
["Self Knocked"] = false,
Crew = true,
},
},
Binds = {
Target = "C",
Aimbot = "C",
ESP = "B",
["Walk Speed"] = "V",
["Jump Power"] = "Z",
["Double Tap"] = "Y",
Sorter = "U",
["Anti Future"] = "N",
["Panic Ground"] = "X",
},
["Gun Whitelist"] = {
Silent = { "[Double-Barrel SG]", "[Revolver]", "[TacticalShotgun]" },
Aimbot = { "[Double-Barrel SG]", "[Revolver]", "[TacticalShotgun]" },
Triggerbot = { "[Double-Barrel SG]", "[Revolver]", "[TacticalShotgun]" },
},
}

spilled5.tbl = {
Options = "2D",
Width = { 1, 1 },
Height = { 1, 1 },
["3D"] = { Width = 6, Height = 6, Depth = 10 },
}

spilled5.tbl.Visualize = { Enabled = false, Color = Color3.fromRGB(255, 255, 255) }

spilled5.fov = {
Silent = spilled5.tbl,
Aimbot = {
Options = "2D",
Width = { 1, 1 },
Height = { 1, 1 },
["3D"] = { Width = 6, Height = 6, Depth = 10 },
Visualize = { Enabled = false, Color = Color3.fromRGB(255, 255, 255) },
},
}

local triggerbot = { Options = "2D" }
spilled5.n = bit32.bxor(36278049, 54143700)
triggerbot.Width = { 1, 1 }
triggerbot.Height = { 1, 1 }
triggerbot["3D"] = { Width = 6, Height = 6, Depth = 10 }
triggerbot.Visualize = { Enabled = false, Color = Color3.fromRGB(255, 255, 255) }
spilled5.fov.Triggerbot = triggerbot
spilled5.main.FOV = spilled5.fov
cider.Main = spilled5.main

local tbl2 = {
Enabled = true,
["Max Range"] = math.huge,
["Closest Point"] = { Enabled = true, Mode = "Scaled", Scale = 3 },
}

local tbl3 = { Enabled = false }
spilled5.n2 = bit32.bxor(spilled5.n, 139555528)
tbl3.Color = Color3.fromRGB(255, 85, 85)
tbl3.Thickness = 0.5
tbl2["Target Tracer"] = tbl3
tbl2["Target Part"] = { Part = "Head" }
tbl2.Prediction = { Enabled = false, Values = { X = 0.13, Y = 0.13, Z = 0.13 } }
tbl2["Auto Shoot"] = { Enabled = true, ["Wall Check"] = true, ["Limit To Weapon Range"] = true }
tbl2["Offscreen Targeting"] = { Enabled = true }

spilled5.future = {
Enabled = true,
Lure = true,
Pistols = { Values = { X = 0.023, Y = 0.023, Z = 0.023 } },
Shotguns = { Values = { X = 0.018, Y = 0.018, Z = 0.018 } },
}

spilled5.tbl4 = { X = 0.013, Y = 0.013 }
spilled5.tbl4.Z = 0.013
spilled5.future.Others = { Values = spilled5.tbl4 }
tbl2.Future = spilled5.future
cider["Silent Aim"] = tbl2

spilled5.aimbot = {
Enabled = true,
Mode = "Toggle",
["Max Range"] = math.huge,
["Target Part"] = { Part = "Head" },
["Closest Point"] = { Enabled = true, Mode = "Scaled", Scale = 3 },
Smoothing = { Enabled = true, X = 0.1, Y = 0.1, Z = 0.1, Easing = { In = "Linear", Out = "InOut" } },
}

spilled5.n3 = bit32.bxor(spilled5.n2, 129564116)
spilled5.aimbot.Prediction = { Enabled = false, Values = { X = 0.13, Y = 0.13, Z = 0.13 } }
cider.Aimbot = spilled5.aimbot
local triggerbot2 = { Enabled = false, ["Max Range"] = math.huge, ["Limit To Weapon Range"] = true }
spilled5.n4 = bit32.bxor(spilled5.n3, 341995783)
triggerbot2.Delay = 0
triggerbot2.Bind = { Key = "MouseButton1", Mode = "Keybind", Type = "Hold" }
triggerbot2["Trigger Mode"] = "FOV"
triggerbot2.Prediction = { Enabled = false, Values = { X = 0.13, Y = 0.13, Z = 0.13 } }
triggerbot2["Offscreen Targeting"] = { Enabled = true }
cider.Triggerbot = triggerbot2

cider["Name ESP"] = {
Enabled = true,
Color = Color3.fromRGB(255, 255, 255),
["Target Color"] = Color3.fromRGB(100, 180, 255),
["Text Size"] = 13,
Font = "SourceSansBold",
}

cider["Health Bar"] = {
Enabled = true,
Position = "Bottom",
["Show Armor"] = true,
["Health Color"] = Color3.fromRGB(90, 255, 90),
["Armor Color"] = Color3.fromRGB(115, 115, 255),
}

spilled5.settings = { Enabled = true, Mode = "Toggle" }

spilled5.settings["Weapon Configs"] = {
Enabled = true,
Shotguns = { Enabled = true },
Pistols = { Enabled = true },
Others = { Enabled = false },
}

local modifications = { ["Double Tap"] = spilled5.settings }
local settings2 = { Enabled = true, Value = 0.2 }
local randomizer = { Enabled = false }
local n5 = bit32.bxor(spilled5.n4, 371067416)
randomizer.Min = 0.3
randomizer.Max = 0.5
settings2.Randomizer = randomizer
settings2["Spread Angles"] = { Enabled = false, Game = "zee" }
modifications["Spread Modifications"] = settings2
modifications["Misc Gun Modifications"] = { ["No Recoil"] = true, ["Range Enhancer"] = { Enabled = true, Value = 16, ["Use Hooks"] = true } }
spilled5.tbl5 = { ["Inf Range"] = { Enabled = false }, Wallbang = { Enabled = false } }
spilled5.tbl6 = { Enabled = true }
local weapons = { Shotguns = { Enabled = true, Mode = "full" } }
weapons.Pistols = { Enabled = true, Mode = "full" }
spilled5.others = { Enabled = true }
spilled5.n6 = bit32.band(n5, 4294967295)
spilled5.n7 = bit32.band(spilled5.n6, 65535)
spilled5.n8 = bit32.band(40819 * spilled5.n7 + bit32.lshift(bit32.band(40819 * bit32.rshift(spilled5.n6, 16) + 7801 * spilled5.n7, 65535), 16), 4294967295)
spilled5.n9 = spilled5.n8 % 4294967296 - spilled5.n8 % 4294967296 % 1 + 193716594
spilled5.n10 = bit32.band(bit32.bor(n5, 510302278), 4294967295)
spilled5.n11 = bit32.band(spilled5.n10, 65535)
spilled5.n12 = bit32.band(24718 * spilled5.n11 + bit32.lshift(bit32.band(24718 * bit32.rshift(spilled5.n10, 16) + 57734 * spilled5.n11, 65535), 16), 4294967295)
spilled5.n13 = spilled5.n12 % 4294967296 - spilled5.n12 % 4294967296 % 1
spilled5.n14 = bit32.band(bit32.band(n5, 510302278), 4294967295)
spilled5.n15 = bit32.band(spilled5.n14, 65535)
spilled5.n16 = bit32.band(24716 * spilled5.n15 + bit32.lshift(bit32.band(24716 * bit32.rshift(spilled5.n14, 16) + 57734 * spilled5.n15, 65535), 16), 4294967295)
spilled5.n17 = spilled5.n9 + spilled5.n13 + spilled5.n16 % 4294967296 - spilled5.n16 % 4294967296 % 1
spilled5.n18 = spilled5.n17 % 4294967296 - spilled5.n17 % 4294967296 % 1
spilled5.others.Mode = "full"
weapons.Others = spilled5.others
spilled5.tbl6.Weapons = weapons
spilled5.tbl5["Damage Modifier"] = spilled5.tbl6
modifications["Das Hood"] = spilled5.tbl5
spilled5.tbl7 = { Enabled = true }
spilled5.tbl7.Delay = 0
spilled5.tbl8 = { Enabled = false, Shotguns = { Delay = 0.05 }, Pistols = { Delay = 0.01 } }
spilled5.tbl8.Others = { Delay = 0.02 }
spilled5.n19 = bit32.bxor(spilled5.n18, 495227083)
spilled5.tbl7["Weapon Configs"] = spilled5.tbl8
modifications["Delay Changer"] = spilled5.tbl7
cider.Modifications = modifications
spilled5.movement = { ["Anti Trip"] = true, ["No Jump Cooldown"] = true }
spilled5.tbl9 = { Enabled = true, Mode = "Number", Values = { Number = 600, Multiplier = 6.2 } }
local conditions = { Normal = { Enabled = true, Multiplier = 1 }, Knife = { Enabled = true, Multiplier = 1 } }
spilled5.reload = { Enabled = true }
spilled5.reload.Multiplier = 1
conditions.Reload = spilled5.reload
conditions.Shooting = { Enabled = true, Multiplier = 1 }
conditions["Low Health"] = { Enabled = true, Multiplier = 1 }
spilled5.tbl9.Conditions = conditions
spilled5.movement["Speed Modifications"] = spilled5.tbl9
local tbl10 = { Enabled = true }
tbl10["Spiderman Mode"] = false
tbl10.Mode = "Number"
tbl10.Values = { Number = 300, Multiplier = 4 }
spilled5.tbl11 = { Enabled = true }
spilled5.n20 = bit32.bxor(spilled5.n19, 11615346)
spilled5.tbl11.Multiplier = 1
local conditions2 = { Normal = spilled5.tbl11, Knife = { Enabled = true, Multiplier = 1 } }
spilled5.reload2 = { Enabled = true }
spilled5.reload2.Multiplier = 1
conditions2.Reload = spilled5.reload2
conditions2.Shooting = { Enabled = true, Multiplier = 1 }
conditions2["Low Health"] = { Enabled = true, Multiplier = 1 }
tbl10.Conditions = conditions2
spilled5.movement["Jump Modifications"] = tbl10
cider.Movement = spilled5.movement

local utilities = {
["Inventory Sorter"] = {
Enabled = true,
Order = { "[Knife]", "[Revolver]", "[Double-Barrel SG]", "[Tactical-Shotgun]" },
},
}

spilled5.tbl12 = { Enabled = true }
local skins = { ["[Double-Barrel SG]"] = "Galaxy" }
spilled5.n21 = bit32.band(spilled5.n20, 4294967295)
spilled5.n22 = bit32.band(spilled5.n21, 65535)
spilled5.n23 = bit32.band(59706 * spilled5.n22 + bit32.lshift(bit32.band(59706 * bit32.rshift(spilled5.n21, 16) + 3743 * spilled5.n22, 65535), 16), 4294967295)
spilled5.n24 = spilled5.n23 % 4294967296 - spilled5.n23 % 4294967296 % 1 + 2855664298
spilled5.n25 = bit32.band(bit32.bor(spilled5.n20, 147350041), 4294967295)
spilled5.n26 = bit32.band(spilled5.n25, 65535)
spilled5.n27 = bit32.band(11660 * spilled5.n26 + bit32.lshift(bit32.band(11660 * bit32.rshift(spilled5.n25, 16) + 58048 * spilled5.n26, 65535), 16), 4294967295)
spilled5.n28 = spilled5.n27 % 4294967296 - spilled5.n27 % 4294967296 % 1
spilled5.n29 = bit32.band(bit32.bxor(spilled5.n20, 147350041), 4294967295)
spilled5.n30 = bit32.band(spilled5.n29, 65535)
spilled5.n31 = bit32.band(59707 * spilled5.n30 + bit32.lshift(bit32.band(59707 * bit32.rshift(spilled5.n29, 16) + 3743 * spilled5.n30, 65535), 16), 4294967295)
spilled5.n32 = spilled5.n24 + spilled5.n28 + spilled5.n31 % 4294967296 - spilled5.n31 % 4294967296 % 1
spilled5.n33 = spilled5.n32 % 4294967296 - spilled5.n32 % 4294967296 % 1
skins["[Revolver]"] = "Galaxy"
skins["[TacticalShotgun]"] = "Galaxy"
skins["[Knife]"] = "Golden Age Tanto"
skins["[AUG]"] = "GPOII"
spilled5.tbl12.Skins = skins
utilities["Skin Changer"] = spilled5.tbl12
spilled5.tbl13 = { Enabled = true }

spilled5.animations = {
Idle = "Zombie",
Run = "Zombie",
Walk = "Zombie",
Jump = "Ninja",
Fall = "Ninja",
Climb = "Ninja",
Swim = "Default",
}

spilled5.animations.SwimIdle = "Default"
spilled5.tbl13.Animations = spilled5.animations
utilities["Animation Changer"] = spilled5.tbl13
utilities["Hitbox Expander"] = { Enabled = true, Size = 15, ["Target Only"] = true, Visualize = false }
cider.Utilities = utilities
cider["Anti Stomp"] = { Enabled = false }
spilled5.tbl14 = { Enabled = true }
spilled5.tbl14.Auto = { Enabled = false, ["Health Amount"] = 25 }
cider["Panic Ground"] = spilled5.tbl14
local tbl15 = { Enabled = true }
local options = { Strength = 75 }
options.Randomness = 3
options["Spoof Chance"] = 100
spilled5.n34 = bit32.bxor(spilled5.n33, 131077581)
options["Air Only"] = true
options.Vertical = true
tbl15.Options = options
tbl15["Visualize Server"] = true
tbl15.Direction = "Kinematic"
tbl15["Adjust Dynamically"] = { Enabled = true, Multiplier = 3 }
cider["Anti Future"] = tbl15

cider.Char = {
Enabled = false,
Target = "richoffluau",
["Override Animation"] = false,
Accessories = { Enabled = true, Headless = true, Korblox = true },
["Body Size"] = { Enabled = true, Mode = "Skinny" },
}

shared.Cider = cider

if getgenv().cidercc_cleanup then
getgenv().cidercc_cleanup()
getgenv().cidercc_cleanup = nil
end

local Players = game:GetService("Players")
local Workspace = game:GetService("Workspace")
local RunService = game:GetService("RunService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local UserInputService = game:GetService("UserInputService")
local TweenService = game:GetService("TweenService")
local HttpService = game:GetService("HttpService")
local CoreGui = game:GetService("CoreGui")
local GuiService = game:GetService("GuiService")
local localPlayer = Players.LocalPlayer
local mouse = localPlayer:GetMouse()
local currentCamera = Workspace.CurrentCamera
spilled5.y = GuiService:GetGuiInset().Y

local function fn()
return shared.Cider
end

local cider2 = fn()
local tbl16 = {}

local function fn3(cider3)
shared.Cider = cider3
cider2 = cider3

if spilled4.fn2 then
spilled4.fn2()
end
end

_Conns = {}
_Draws = {}

spilled3.fn4 = function(_, arg2, arg3)
local tbl17 = {}

for k, v in next, arg2, nil do
local text = type(v)

if text == "table" then
tbl17[k] = spilled3.fn4(152964477, v, arg3)
elseif text == "boolean" then
tbl17[k] = false
elseif text == "string" then
tbl17[k] = ""
elseif text == "number" then
tbl17[k] = 0
else
tbl17[k] = v
end
end

return tbl17
end

spilled5.v = fn()

if (spilled5.v.Globals["Config Mode"] or "File") == "Cloud" then
shared.Cider = spilled3.fn4(152964477, spilled5.v, 347816838)
spilled5.n35__2 = bit32.bxor(spilled5.n34, 38873609)
cider2 = shared.Cider

local tbl17 = {
LicenseKey = spilled5.v.Globals.Key,
Hosts = {},
ActiveHost = nil,
LastConfigUpdate = nil,
HeartbeatInterval = 0.1,
}

local function fn5()
if tbl17.LastConfigUpdate ~= nil and fn().Globals["Config Mode"] ~= "Cloud" then
return
end
local flag = type(game.HttpGet) == "function"

if flag then
flag = function(arg)
return game:HttpGet(arg)
end
end

flag = flag or type(getgenv) == "function" and getgenv().http_request and function()
local v2 = getgenv().http_request({ Url = 3971338240, Method = "GET" })
return v2 and v2.Body
end or type(getgenv) == "function" and getgenv().request and function(arg)
local v2 = getgenv().request({ Url = arg, Method = "GET" })
local v3

if v2 then
local body = v2.Body
v3 = body
else
v3 = v2
end

return v3
end

local flag2

if flag then
flag2 = flag
else
local function fn6(arg)
local getAsync = HttpService.GetAsync
if pcall(getAsync, HttpService, "https://pastebin.com/raw/0uZ107WE", true) then
return function(arg2)
return HttpService:GetAsync(arg2, true)
end
end
return nil
end

flag2 = fn6(395150284, 19103739)
end

if not flag2 then
return
end

if not tbl17.ActiveHost then
local activeHost
local n36 = #tbl17.Hosts

for _, host in ipairs(tbl17.Hosts) do
task.spawn(function()
if type(0) == "thread" then
end

if pcall(function()
return flag2(host .. "/api/health")
end) then
end

n36 -= 1
end)
end

local now = tick()

while not activeHost and n36 > 0 and tick() - now < 5 do
task.wait(0.05)
end

if not activeHost then
return
end
tbl17.ActiveHost = activeHost
end

local ok, result = pcall(function()
local ok, result = pcall(function()
return identifyexecutor()
end)

local str = "Unknown"

if ok then
str = result
end

local name = CurrentGame and CurrentGame.Name ~= "Universal" and CurrentGame.Name or nil
local activeHost = tbl17.ActiveHost
return flag2(activeHost .. "/api/script/heartbeat" .. "?license=" .. tbl17.LicenseKey .. (name and "&game=" .. HttpService:UrlEncode(name) or "") .. "&executor=" .. HttpService:UrlEncode(str))
end)

if not ok then
tbl17.ActiveHost = nil
return
end

local ok2, result2 = pcall(function()
return HttpService:JSONDecode(result)
end)

if not ok2 or not result2.ok then
return
end
local flag3 = false

if result2.activeConfigLua then
if tbl17.LastConfigUpdate == nil then
flag3 = true
else
local flag4 = false

if result2.activeConfigUpdatedAt ~= tbl17.LastConfigUpdate then
flag4 = true
end

flag3 = flag4
end
end

if flag3 then
local tbl18 = {}
setmetatable(tbl18, { __index = getfenv(0) })
local chunk = loadstring(result2.activeConfigLua)

if chunk then
setfenv(chunk, tbl18)
local ok3 = pcall(chunk)
local luxxcc = tbl18.luxxcc or tbl18.shared and tbl18.shared.Cider or nil

if ok3 and type(luxxcc) == "table" then
fn3(luxxcc)
tbl17.LastConfigUpdate = result2.activeConfigUpdatedAt
end
end
end
end

for i = 1, 600 do
fn5()
if tbl17.LastConfigUpdate == nil then
task.wait(0.1)
continue
end
break
end

task.spawn(function()
while true do
task.wait(tbl17.HeartbeatInterval)
fn5()
end
end)

spilled5.n34 = bit32.bxor(spilled5.n35__2, 38873609)
end

TrackConn = function(arg)
_Conns[#_Conns + 1] = arg
return arg
end

spilled5.floor = math.floor
spilled5.ceil = math.ceil
spilled5.clamp = math.clamp
spilled5.abs = math.abs
spilled5.sqrt = math.sqrt
spilled5.atan2 = math.atan2
MathRandom = math.random
MathFloor = spilled5.floor
MathCeil = spilled5.ceil
MathClamp = spilled5.clamp
MathAbs = spilled5.abs
MathSqrt = spilled5.sqrt
MathAtan2 = spilled5.atan2
spilled5.min = math.min
spilled5.max = math.max
spilled5.n35 = bit32.bxor(spilled5.n34, 391365474)
spilled5.rad = math.rad
spilled5.deg = math.deg
spilled5.noise = math.noise
MathHuge = math.huge
MathMin = spilled5.min
MathMax = spilled5.max
MathRad = spilled5.rad
MathDeg = spilled5.deg
MathPi = 3.1415926535897931
MathNoise = spilled5.noise
spilled5.vector = Vector3.new
Vector2New = Vector2.new
Vector3New = spilled5.vector
Vector3Zero = Vector3.zero
spilled5.cframe = CFrame.Angles
spilled5.cframe2 = CFrame.identity
CFrameNew = CFrame.new
CFrameAngles = spilled5.cframe
CFrameIdentity = spilled5.cframe2
spilled5.color = Color3.fromHSV
spilled5.udim2 = UDim2.new
Color3RGB = Color3.fromRGB
Color3HSV = spilled5.color
UDim2New = spilled5.udim2
spilled5.raycastParams = RaycastParams.new
RayNew = Ray.new
RaycastParamsNew = spilled5.raycastParams
spilled5.spawn = task.spawn
spilled5.defer = task.defer
spilled5.delay = task.delay
spilled5.wait = task.wait
local n36 = bit32.bxor(spilled5.n35, 112821466)
spilled5.cancel = task.cancel
Spawn = spilled5.spawn
Defer = spilled5.defer
Delay = spilled5.delay
Wait = spilled5.wait
Cancel = spilled5.cancel
spilled5.clock = os.clock
Tick = tick
Clock = spilled5.clock
Typeof = typeof
Unpack = unpack
Select = select
Tonumber = tonumber
Tostring = tostring
Pcall = pcall
Xpcall = xpcall

ErrHandler = function(arg)
warn("nigger heres an error:", tostring(arg))
return arg
end

local ciderState = shared.__cider_state
local tbl17 = { Connections = {} }
spilled5.v2 = ciderState and ciderState.Targets

if spilled5.v2 then
spilled5.targets = ciderState.Targets
spilled5.v2 = spilled5.targets.Silent
end

tbl17.Targets = {
Silent = spilled5.v2 or nil,
Aimbot = ciderState and ciderState.Targets and ciderState.Targets.Aimbot or nil,
Triggerbot = ciderState and ciderState.Targets and ciderState.Targets.Triggerbot or nil,
}

spilled5.toggles = {
SilentAim = ciderState and ciderState.Toggles and ciderState.Toggles.SilentAim ~= nil and ciderState.Toggles.SilentAim or true,
}

spilled5.aimbot2 = ciderState and ciderState.Toggles and ciderState.Toggles.Aimbot ~= nil

if spilled5.aimbot2 then
spilled5.toggles2 = ciderState.Toggles
spilled5.n37 = bit32.bxor(n36, 48329921)
spilled5.aimbot2 = spilled5.toggles2.Aimbot
n36 = bit32.bxor(spilled5.n37, 48329921)
end

spilled5.toggles.Aimbot = spilled5.aimbot2 or true
spilled5.toggles.Triggerbot = ciderState and ciderState.Toggles and ciderState.Toggles.Triggerbot ~= nil and ciderState.Toggles.Triggerbot or true
tbl17.Toggles = spilled5.toggles
tbl17.Cache = { Previous = {}, Tracked = {} }
tbl17.Ticks = { Triggerbot = 0, Rage = {} }
tbl17.AutoShootStatus = "Idle"
tbl17.TriggerState = false
tbl17.CanTriggerbotShoot = true
tbl17.LastTriggerShot = 0
tbl17.SpeedModificationsActive = false
tbl17.SpeedModificationHumanoid = nil
tbl17.OriginalWalkSpeed = nil
tbl17.JumpModificationsActive = false
tbl17.IsShooting = false
tbl17.SorterActive = false
tbl17.DoubleTapActive = false

tbl17.Future = {
LastNetworkSample = 0,
Ping = 0,
Jitter = 0,
LastTarget = nil,
LastWeaponClass = nil,
CurrentValues = nil,
}

tbl17.AntiFuture = {
Active = false,
Connection = nil,
LastSpoofedVelocity = nil,
LastServerPosition = nil,
LastSpoofTime = nil,
BoostPending = false,
}

spilled5.n37__2 = bit32.band(n36, 4294967295)
spilled5.n38 = bit32.band(spilled5.n37__2, 65535)
spilled5.n39 = bit32.band(36247 * spilled5.n38 + bit32.lshift(bit32.band(36247 * bit32.rshift(spilled5.n37__2, 16) + 154 * spilled5.n38, 65535), 16), 4294967295)
spilled5.n40 = spilled5.n39 % 4294967296 - spilled5.n39 % 4294967296 % 1 + 3562128914
spilled5.n41 = bit32.band(bit32.bor(n36, 473878718), 4294967295)
spilled5.n42 = bit32.band(spilled5.n41, 65535)
spilled5.n43 = bit32.band(58578 * spilled5.n42 + bit32.lshift(bit32.band(58578 * bit32.rshift(spilled5.n41, 16) + 65226 * spilled5.n42, 65535), 16), 4294967295)
spilled5.n44 = spilled5.n43 % 4294967296 - spilled5.n43 % 4294967296 % 1
spilled5.n45 = bit32.band(bit32.bxor(n36, 473878718), 4294967295)
spilled5.n46 = bit32.band(spilled5.n45, 65535)
spilled5.n47 = bit32.band(36248 * spilled5.n46 + bit32.lshift(bit32.band(36248 * bit32.rshift(spilled5.n45, 16) + 154 * spilled5.n46, 65535), 16), 4294967295)
spilled5.n48 = spilled5.n40 + spilled5.n44 + spilled5.n47 % 4294967296 - spilled5.n47 % 4294967296 % 1
spilled5.n49 = spilled5.n48 % 4294967296 - spilled5.n48 % 4294967296 % 1
tbl17.PanicGround = { AutoTriggered = false }
State = tbl17
shared.__cider_state = State

local function fn5(arg)
if not arg then
return
end
local speedModificationHumanoid = arg.SpeedModificationHumanoid
local originalWalkSpeed = arg.OriginalWalkSpeed
local v3

if speedModificationHumanoid then
v3 = speedModificationHumanoid.Parent
else
v3 = speedModificationHumanoid
end

if v3 and originalWalkSpeed ~= nil then
Pcall(function()
speedModificationHumanoid.WalkSpeed = originalWalkSpeed
end)
end

arg.SpeedModificationHumanoid = nil
arg.OriginalWalkSpeed = nil
end

CachedIgnored = Workspace:FindFirstChild("Ignored")
CachedBush = Workspace:FindFirstChild("Bush")
CachedSkinAssets = ReplicatedStorage:FindFirstChild("SkinAssets")
spilled5.n50 = bit32.bxor(spilled5.n49, 468963654)
spilled5.animations2 = ReplicatedStorage:FindFirstChild("Animations")

if spilled5.animations2 then

CachedAnimations = spilled5.animations2
ShootFilter = {}
RageFilter = {}
EnumExclude = Enum.RaycastFilterType.Exclude
EnumJumping = Enum.HumanoidStateType.Jumping
EnumFreefall = Enum.HumanoidStateType.Freefall
EnumLanded = Enum.HumanoidStateType.Landed
EnumAir = Enum.Material.Air
EnumDead = Enum.HumanoidStateType.Dead
EnumFallingDown = Enum.HumanoidStateType.FallingDown
EnumRagdoll = Enum.HumanoidStateType.Ragdoll
EnumGettingUp = Enum.HumanoidStateType.GettingUp

BuildFilter = function(list, arg)
local n51 = 0

if arg then
list[1] = arg
n51 = 1
end

if CachedIgnored then
n51 += 1
list[n51] = CachedIgnored
end

if CachedBush then
n51 += 1
list[n51] = CachedBush
end

for i = n51 + 1, #list do
list[i] = nil
end

return list
end

ResolveBodyEffect = function(player, arg)
player = player and player.Character
player = player and player:FindFirstChild("BodyEffects")
local player2 = player and player:FindFirstChild(arg)

if player2 then
local v3 = player[arg]
player2 = v3.Value
end

return player2 or false
end

ResolveConstraint = function(player, arg)
player = player and player.Character

if player then
local v3 = player:FindFirstChild(arg)
player = v3 ~= nil
end

return player or false
end

ResolveRemote = function(arg)
if type(0) == "userdata" then
end

local function fn6()
return ReplicatedStorage:FindFirstChild(arg)
end

return fn6
end

Stub = function()
return false
end

spilled4.tbl18 = {}

spilled5.tbl19 = {
Name = "Da Hood",
Updater = "UpdateMousePosI2",
Knocked = function(arg)
return ResolveBodyEffect(arg, "K.O")
end,
Grabbed = function(arg)
return ResolveConstraint(arg, "GRABBING_CONSTRAINT")
end,
Remote = ResolveRemote("MainEvent"),
Args = { "Handle", "MuzzlePos", "HitPosition", "HitInstance", "HitNormal" },
Method = "Emulate",
Hooks = nil,
}

spilled4.tbl18[1008451066] = spilled5.tbl19
spilled4.sixseveeen = { Name = "Das Hood", Updater = "UpdateMousePos" }

spilled4.sixseveeen.Knocked = function(arg)
return ResolveBodyEffect(arg, "K.O")
end

spilled4.sixseveeen.Grabbed = function(arg)
return ResolveConstraint(arg, "GRABBING_CONSTRAINT")
end

spilled5.fn6 = ResolveRemote
spilled.n51 = bit32.bxor(spilled5.n50, 261126243)
spilled4.sixseveeen.Remote = spilled5.fn6("MainEvent")
spilled4.sixseveeen.Args = { "Handle", "MuzzlePos", "HitInstance", "MuzzlePos", "HitPosition" }
spilled4.sixseveeen.Method = "Mouse.Hit"
spilled4.sixseveeen.Hooks = nil
spilled4.tbl18.sixseveeen = spilled4.sixseveeen
spilled4.universal = { Name = "Universal" }
spilled4.universal.Updater = nil

spilled4.universal.Knocked = function(arg)
return ResolveBodyEffect(arg, "K.O")
end

spilled4.universal.Grabbed = function(arg)
return ResolveConstraint(arg, "GRABBING_CONSTRAINT")
end

spilled4.universal.Remote = ResolveRemote("MainEvent")
spilled4.universal.Args = nil
spilled5.n52 = bit32.band(t690_3020_1[1], 65535)
spilled5.n53 = bit32.rshift(t690_3020_1[1], 16)
spilled4.universal.Method = "Hooks"
spilled4.universal.Hooks = "Raycast"
spilled4.tbl18.Universal = spilled4.universal
Games = spilled4.tbl18
local tbl20 = { Name = "Universal" }
tbl20.Updater = "UpdateMousePos"
tbl20.Knocked = Stub
tbl20.Grabbed = Stub
tbl20.Remote = ResolveRemote("MainEvent")
Fallback = tbl20
spilled5.tbl21 = Games
CurrentGame = spilled5.tbl21[game.GameId] or Games.Universal or Fallback

CleanScripts = function(instance)
if type(0) == "function" then
end

if not instance then
return
end

for _, instance2 in next, instance:GetDescendants() do
if instance2:IsA("LocalScript") then
instance2:Destroy()
end
end

local fn7 = TrackConn
local descendantAdded = instance.DescendantAdded

fn7(descendantAdded:Connect(function(instance2)
if instance2:IsA("LocalScript") then
instance2:Destroy()
end
end))
end

if CurrentGame.Name ~= "Da Hood" then

PositionCache = {}
spilled.n55 = bit32.bxor(spilled.n51, 392322323)
PositionHistorySize = 8
PositionSampleInterval = 0.03
LastPositionCacheUpdate = 0
PositionEntryPool = {}
PositionPoolSize = 0

AcquireEntry = function(position, time)
local tbl23

if PositionPoolSize > 0 then
tbl23 = PositionEntryPool[PositionPoolSize]
PositionEntryPool[PositionPoolSize] = nil
PositionPoolSize = PositionPoolSize - 1
tbl23.Position = position
tbl23.Time = time
else
tbl23 = { Position = position, Time = time }
end

return tbl23
end

ReleaseEntry = function(arg)
PositionPoolSize = PositionPoolSize + 1
PositionEntryPool[PositionPoolSize] = arg
end

UpdatePositionCache = function()
local num = Clock()
if num - LastPositionCacheUpdate < PositionSampleInterval then
return
end
LastPositionCacheUpdate = num

for _, player in next, Players:GetPlayers() do
if player ~= localPlayer and player.Character then
local humanoidRootPart = player.Character:FindFirstChild("HumanoidRootPart")

if humanoidRootPart then
if not PositionCache[player] then
PositionCache[player] = {}
end

local list = PositionCache[player]
local v3 = list[1]

if not v3 or num - v3.Time >= PositionSampleInterval then
table.insert(list, 1, AcquireEntry(humanoidRootPart.Position, num))

if #list > PositionHistorySize then
ReleaseEntry(list[#list])
list[#list] = nil
end
end
end
end
end

for k in next, PositionCache, nil do
if not k.Parent then
PositionCache[k] = nil
end
end
end

GetDeltaVelocity = function(arg)
return (GetSmoothedTargetMotion(arg))
end

GetSmoothedTargetMotion = function(arg)
local list = PositionCache[arg]
if not list or #list < 2 then
return Vector3Zero, Vector3Zero
end
local v3 = list[1]
local v4 = list[MathMin(#list, 4)]
local n56 = v3.Time - v4.Time
if n56 <= 0.001 then
return Vector3Zero, Vector3Zero
end
local vector2 = (v3.Position - v4.Position) / n56
local vector3 = Vector3Zero

if #list >= 4 then
local n57 = list[1].Time - list[2].Time
local n58 = list[3].Time - list[4].Time
local n59 = (list[1].Time + list[2].Time - list[3].Time + list[4].Time) * 0.5

if n57 > 0.001 and n58 > 0.001 and n59 > 0.001 then
vector3 = ((list[1].Position - list[2].Position) / n57 - (list[3].Position - list[4].Position) / n58) / n59
end
end

if vector2.Magnitude > 350 then
vector2 = Vector3Zero
end

if vector3.Magnitude > 1500 then
vector3 = Vector3Zero
end

return vector2, vector3
end

spilled5.tbl23 = { Shotguns = 0.018, Pistols = 0.023 }
spilled5.tbl23.Others = 0.013
LureFutureBaselines = spilled5.tbl23

UpdateFutureNetwork = function()
if type(210046265) == "thread" then
end

local future2 = State.Future
local lastNetworkSample = Clock()
if lastNetworkSample - (future2.LastNetworkSample or 0) < 0.1 then
return
end
future2.LastNetworkSample = lastNetworkSample

local flag, num = Pcall(function()
return localPlayer:GetNetworkPing()
end)

flag = flag and type(num) == "number" and num >= 0
local ping

if flag then
ping = num > 1 and num / 1000 or num
end

if not ping then
return
end
local ping2 = future2.Ping

if ping2 <= 0 then
future2.Ping = ping
future2.Jitter = 0
else
future2.Jitter = future2.Jitter + (MathAbs(ping - future2.Ping) - future2.Jitter) * 0.15
future2.Ping = future2.Ping + (ping - future2.Ping) * 0.15
end
end

GetLureFutureValues = function(lastTarget, arg, arg2)
UpdateFutureNetwork()
local future2 = State.Future
local weaponClass = GetWeaponClass(arg or "")

if future2.LastTarget ~= lastTarget or future2.LastWeaponClass ~= weaponClass then
future2.LastTarget = lastTarget
future2.LastWeaponClass = weaponClass
future2.CurrentValues = nil
end

local values = arg2 and arg2.Values or nil
local others2 = values and tonumber(values.X) or LureFutureBaselines[weaponClass] or LureFutureBaselines.Others
local others3 = values and tonumber(values.Y) or others2
local others4 = values and tonumber(values.Z) or others2
local n56 = (future2.Ping or 0) * 0.5 + 0.01 + (future2.Jitter or 0) * 0.5
local currentValues = future2.CurrentValues
local fn7 = Vector3New
local v3 = MathClamp(others2 + n56, 0.01, 0.2)
local v4 = MathClamp(others3 + n56, 0.01, 0.2)
local fn8 = MathClamp
local currentValues2 = fn7(v3, v4, fn8(others4 + n56, 0.01, 0.2))

if currentValues then
currentValues2 = currentValues + (currentValues2 - currentValues) * 0.15
end

future2.CurrentValues = currentValues2
local smoothedTargetMotion, v5 = GetSmoothedTargetMotion(lastTarget)

if smoothedTargetMotion.Magnitude < 2 then
smoothedTargetMotion = Vector3Zero
v5 = Vector3Zero
end

return currentValues2, smoothedTargetMotion, v5
end

ApplyPrediction = function(num, player, arg)
local character = player.Character
if not character or not character:FindFirstChild("HumanoidRootPart") then
return num
end
local prediction = arg.Prediction
local flag = not prediction

if not flag then
flag = prediction.Enabled ~= true
end

if flag then
return num
end
local deltaVelocity = GetDeltaVelocity(player)
local values = prediction.Values or {}
return num + deltaVelocity * Vector3New(values.X or 0.13, values.Y or 0.13, values.Z or 0.13)
end

ApplyFuture = function(num, player, arg, arg2)
local character = player and player.Character
if not character or not character:FindFirstChild("HumanoidRootPart") or not arg2 or arg2.Enabled == false then
return num
end
local v3 = arg2[GetWeaponClass(arg or "")] or arg2.Others

if not (arg2.Lure == true) then
v3 = v3 and v3.Values
local tbl24 = v3 or {}
local deltaVelocity = GetDeltaVelocity(player)
local fn7 = Vector3New
return num + deltaVelocity * fn7(tbl24.X or 0.02301, tbl24.Y or 0.08002, tbl24.Z or 0.013005)
end

local lureFutureValues, num2, v4 = GetLureFutureValues(player, arg, v3)
local n56 = num + num2 * lureFutureValues
local n57 = Vector3New(lureFutureValues.X * lureFutureValues.X, lureFutureValues.Y * lureFutureValues.Y, lureFutureValues.Z * lureFutureValues.Z) * 0.5
return n56 + Vector3New(v4.X * n57.X, v4.Y * n57.Y, v4.Z * n57.Z)
end

spilled5.v3 = RaycastParamsNew()
VisibilityParams = spilled5.v3
VisibilityParams.FilterType = EnumExclude
VisibilityParams.IgnoreWater = true

IsTyping = function()
return UserInputService:GetFocusedTextBox() ~= nil
end

IsCrew = function(instance)
instance = instance and instance:GetAttribute("CrewID")
local attribute = localPlayer:GetAttribute("CrewID")
return instance and attribute and instance == attribute or false
end

VisibilityFilter = {}
VisibilityCache = {}
VisibilityCacheFrame = 0

IsVisible = function(num, arg)
local v4 = MathFloor(Clock() * 60 + 0.5)

if v4 ~= VisibilityCacheFrame then
VisibilityCacheFrame = v4
table.clear(VisibilityCache)
end

if arg and VisibilityCache[arg] ~= nil then
return VisibilityCache[arg]
end
local position = currentCamera.CFrame.Position
local n56 = num - position
local character = localPlayer.Character
local n57 = 0

if character then
VisibilityFilter[1] = character
n57 = 1
end

if CachedIgnored then
n57 += 1
VisibilityFilter[n57] = CachedIgnored
end

if CachedBush then
n57 += 1
VisibilityFilter[n57] = CachedBush
end

for i = n57 + 1, #VisibilityFilter do
VisibilityFilter[i] = nil
end

VisibilityParams.FilterDescendantsInstances = VisibilityFilter
local hit = Workspace:Raycast(position, n56, VisibilityParams)
local flag = true

if hit then
local instance = hit.Instance

if instance then
local model = instance:FindFirstAncestorOfClass("Model")

if not model or not model:FindFirstChildOfClass("Humanoid") then
flag = false
end
else
flag = false
end
end

if arg then
VisibilityCache[arg] = flag
end

return flag
end

GetGroundPosition = function(arg, filterDescendantsInstances)
local raycastParams2 = RaycastParams.new()
raycastParams2.FilterType = EnumExclude
raycastParams2.FilterDescendantsInstances = filterDescendantsInstances or {}
local v4 = Workspace:Raycast(arg, Vector3New(0, -2000, 0), raycastParams2)

if v4 then
v4 = v4.Position
end

return v4 or nil
end

RunPanicGround = function()
local character = localPlayer.Character
local humanoidRootPart = character and character:FindFirstChild("HumanoidRootPart")
local humanoid = character and character:FindFirstChildOfClass("Humanoid")
if not humanoidRootPart then
return
end
local groundPosition = GetGroundPosition(humanoidRootPart.Position, { character })
if not groundPosition then
return
end
local fn7 = CFrameNew
local num = fn7(groundPosition.X, groundPosition.Y + 3, groundPosition.Z)
local n56 = humanoidRootPart.CFrame - humanoidRootPart.CFrame.Position
humanoidRootPart.CFrame = num * n56
humanoidRootPart.AssemblyLinearVelocity = Vector3Zero
humanoidRootPart.AssemblyAngularVelocity = Vector3Zero

if humanoid then
humanoid.Jump = false
humanoid:ChangeState(EnumLanded)
end
end

GetAntiFutureBoostMultiplier = function(arg)
local adjustDynamically = arg["Adjust Dynamically"]
local flag = not adjustDynamically

if not flag then
local enabled = adjustDynamically.Enabled
flag = not enabled
end

if flag or not State.AntiFuture.BoostPending then
return 1
end
State.AntiFuture.BoostPending = false
local multiplier = adjustDynamically.Multiplier
return multiplier or 3
end

TriggerAntiFutureBoost = function()
local antiFuture = fn()["Anti Future"]
local adjustDynamically = antiFuture["Adjust Dynamically"]
local flag = not antiFuture.Enabled
local flag2

if flag then
flag2 = flag
else
flag2 = not State.AntiFuture.Active
end

if flag2 or not adjustDynamically or not adjustDynamically.Enabled then
return
end
State.AntiFuture.BoostPending = true
end

DistancePointToSegment = function(num, num2, num3)
local vector2 = num3 - num2
local num4 = vector2:Dot(vector2)
if num4 <= 1e-06 then
return (num - num2).Magnitude
end
return (num - num2 + vector2 * MathClamp((num - num2):Dot(vector2) / num4, 0, 1)).Magnitude
end

RunAntiFutureToggle = function()
if not fn()["Anti Future"].Enabled then
return
end

if State.AntiFuture.Active then
State.AntiFuture.Active = false
State.AntiFuture.LastSpoofedVelocity = nil
State.AntiFuture.LastServerPosition = nil
State.AntiFuture.LastSpoofTime = nil
State.AntiFuture.BoostPending = false

if State.AntiFuture.Connection then
State.AntiFuture.Connection:Disconnect()
State.AntiFuture.Connection = nil
end

return
end

State.AntiFuture.Active = true
State.AntiFuture.BoostPending = false

local function fn7(arg, arg2)
local num = MathRandom(arg, arg2)
local n56

if MathRandom(0, 1) == 0 then
n56 = -num
else
n56 = num
end

return n56
end

local v4 = State

v4.AntiFuture.Connection = TrackConn(RunService.Heartbeat:Connect(function()
error("The Forest Deobfuscator ErrorID - contact MrHavoc on Discord: fcfd148594")
end))
end

PassesConditions = function(player, gui)
local checks = fn().Main.Checks
gui = gui and checks[gui] or {}
local character = player and player.Character
if not character then
return false
end
local humanoid = character:FindFirstChildOfClass("Humanoid")

if gui.Knocked then
local flag = not humanoid or humanoid.Health <= 0

if not flag then
local v4 = EnumDead
flag = humanoid:GetState() == v4
end

if flag or CurrentGame.Knocked(player) then
return false
end
end

if gui.Grabbed and CurrentGame.Grabbed(player) then
return false
end

if gui.Vehicle and humanoid and humanoid.Sit then
return false
end

if gui.Visible then
local humanoidRootPart = character:FindFirstChild("HumanoidRootPart")
if humanoidRootPart and not IsVisible(humanoidRootPart.Position, player) then
return false
end
end

if gui.Tool then
local character2 = localPlayer.Character
if character2 and not character2:FindFirstChildOfClass("Tool") then
return false
end
end

if gui["Self Knocked"] and CurrentGame.Knocked(localPlayer) then
return false
end

if gui.Crew then
local fn7 = IsCrew
if fn7(player) then
return false
end
end

return true
end

spilled4.tbl22 = {}
spilled5.n56 = bit32.band(t10568_3250_1[1], 65535)
spilled5.n57 = bit32.band(spilled5.n56 * 10695 + bit32.lshift(bit32.band(spilled5.n56 * 0 + bit32.rshift(t10568_3250_1[1], 16) * 10695, 65535), 16), 4294967295)
spilled4.tbl22["[Deagle]"] = CFrameNew(0, 0.382, -1.568)
spilled4.tbl22["[Revolver]"] = CFrameNew(-0.1, 0.4, 1.8)
spilled4.tbl22["[Double-Barrel SG]"] = CFrameNew(0, 0.25, -2.5)
spilled4.tbl22["[TacticalShotgun]"] = CFrameNew(0, 0.7, -3.8)
spilled5.fn7 = CFrameNew
spilled4.tbl22["[Silencer]"] = spilled5.fn7(0, 0.4, 1.3)
spilled.n54 = bit32.bxor(spilled.n55, 263403988)
spilled4.tbl22["[SMG]"] = CFrameNew(2.5, 0.35, 0)
spilled5.v4 = CFrameNew(0, 0.2, -1.7)
spilled4.tbl22["[Rifle]"] = spilled5.v4

spilled4.tbl22["[Shotgun]"] = CFrameNew(0, 0.4, 2.4)
spilled4.tbl22["[Flintlock]"] = CFrameNew(0, 0.25, 2.5)
spilled4.tbl22["[AK47]"] = CFrameNew(0.6, 0.25, 0)
spilled4.tbl22["[Glock]"] = CFrameNew(0, 0.4, 1.5)
spilled4.tbl22["[AR]"] = CFrameNew(0, 0.3, -2)
spilled5.v5 = CFrameNew(0, 0.3, -2.5)
spilled4.tbl22["[AUG]"] = spilled5.v5
spilled4.tbl22["[Drum-Shotgun]"] = CFrameNew(0, 0.4, -2)
spilled4.tbl22["[DrumGun]"] = CFrameNew(0, 0.3, -1.5)
spilled4.tbl22["[LMG]"] = CFrameNew(0, 0.3, -2.5)
spilled4.tbl22["[P90]"] = CFrameNew(0, 0.3, -1.8)
spilled4.tbl22["[SilencerAR]"] = CFrameNew(0, 0.3, -2)
MuzzleOffsets = spilled4.tbl22
spilled.n58 = bit32.bxor(spilled.n54, 193555802)
local tbl24 = { ["[Double-Barrel SG]"] = true }
tbl24["[TacticalShotgun]"] = true
tbl24["[Tactical Shotgun]"] = true
tbl24["[Tactical-Shotgun]"] = true
tbl24["[Shotgun]"] = true
tbl24["[Drum-Shotgun]"] = true
ShotgunWeapons = tbl24

PistolWeapons = {
["[Revolver]"] = true,
["[Silencer]"] = true,
["[Glock]"] = true,
["[Deagle]"] = true,
}

spilled4.fn8 = function(arg)
if ShotgunWeapons[arg] then
return "Shotguns"
end

if PistolWeapons[arg] then
return "Pistols"
end
return "Others"
end

spilled3.fn9 = function(instance)
local shootingCooldown = instance and instance:FindFirstChild("ShootingCooldown")
local n59 = 0.3

if shootingCooldown then
n59 = shootingCooldown.Value
end

local delayChanger = fn().Modifications["Delay Changer"]
local enabled = delayChanger.Enabled
if not enabled then
return n59
end
local delay2 = delayChanger.Delay
local weaponConfigs = delayChanger["Weapon Configs"]

if weaponConfigs and weaponConfigs.Enabled and instance then
delay2 = weaponConfigs[spilled4.fn8(instance.Name)].Delay or delay2
end

return delay2
end

local flag = false

local str = [[

local t = {
"[Shotgun]",
"[Drum-Shotgun]",
"[Rifle]",
"[TacticalShotgun]",
"[AR]",
"[AUG]",
"[AK47]",
"[LMG]",
"[SilencerAR]"
}
local t2 = {
Brainrot = "All"
}
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Players = game:GetService("Players")
local CurrentCamera = workspace.CurrentCamera
local TweenService = game:GetService("TweenService")

game:GetService("UserInputService")

local LocalPlayer = Players.LocalPlayer
local v1 = LocalPlayer:GetMouse()
local SkinAssets = ReplicatedStorage.SkinAssets
local v2 = LocalPlayer.Character or LocalPlayer.CharacterAdded:Wait()
local v3 = LocalPlayer.Character.Humanoid.Animator:LoadAnimation(ReplicatedStorage:WaitForChild("Animations"):WaitForChild("GunCombat"):WaitForChild("Shoot"))
local v4 = LocalPlayer.Character.Humanoid.Animator:LoadAnimation(ReplicatedStorage:WaitForChild("Animations"):WaitForChild("GunCombat"):WaitForChild("ShootLeft"))
local v5 = LocalPlayer.Character.Humanoid.Animator:LoadAnimation(ReplicatedStorage.Animations.GunCombat.ShootRight)
local v6 = LocalPlayer.Character.Humanoid.Animator:LoadAnimation(ReplicatedStorage:WaitForChild("Animations"):WaitForChild("GunCombat"):WaitForChild("AimShoot"))
local v7 = workspace:GetServerTimeNow()
local isPlaceId = game.PlaceId == 88976059384565
local GunSoundPlay = require(ReplicatedStorage:WaitForChild("GunSoundPlay"))

local function evalColorSequence(p1, p2)
if p2 == 0 then
return p1.Keypoints[1].Value
end

if p2 == 1 then
return p1.Keypoints[#p1.Keypoints].Value
end

for i = 1, #p1.Keypoints - 1 do
local v1 = p1.Keypoints[i]
local v2 = p1.Keypoints[i + 1]

if v1.Time <= p2 and p2 < v2.Time then
local v3 = (p2 - v1.Time) / (v2.Time - v1.Time)

return Color3.new((v2.Value.R - v1.Value.R) * v3 + v1.Value.R, (v2.Value.G - v1.Value.G) * v3 + v1.Value.G, (v2.Value.B - v1.Value.B) * v3 + v1.Value.B)
end
end
end

local function playerShot(p1)
if v2 ~= LocalPlayer.Character then
v3 = LocalPlayer.Character.Humanoid.Animator:LoadAnimation(ReplicatedStorage.Animations.GunCombat.Shoot)
v4 = LocalPlayer.Character.Humanoid.Animator:LoadAnimation(ReplicatedStorage.Animations.GunCombat.ShootLeft)
v5 = LocalPlayer.Character.Humanoid.Animator:LoadAnimation(ReplicatedStorage.Animations.GunCombat.ShootRight)
v6 = LocalPlayer.Character.Humanoid.Animator:LoadAnimation(ReplicatedStorage.Animations.GunCombat.AimShoot)
end

if _G.Aimed or (_G.MobleAimingIn or table.find(t, p1.Parent.Name)) then
v6:Play()

return
end

if p1:GetAttribute("DualWield") then
v4:Play()
v5:Play()
else
v3:Play()
end
end

shared.playerShot = playerShot

local t3 = {
getCanShoot = require(script.CanShoot),
getAim = function(p1, p2)
local v12 = RaycastParams.new()
local t = { LocalPlayer.Character }
local v2 = p2 or 200

for v3, v4 in workspace.Ignored:GetChildren() do
table.insert(t, v4)
end

v12.FilterDescendantsInstances = t
v12.FilterType = Enum.RaycastFilterType.Exclude
v12.IgnoreWater = true

local v5

if _G.MobileShiftLock or _G.MobleAimingIn then
local Position = CurrentCamera.CFrame.Position
local v6 = CurrentCamera.CFrame.LookVector * v2
local v7 = workspace:Raycast(Position, v6, v12)

v5 = if v7 then v7.Position else Position + v6
else
local v8 = CurrentCamera:ScreenPointToRay(v1.X, v1.Y)
local v9 = workspace:Raycast(v8.Origin, v8.Direction * v2, v12)

if v9 then
v5 = v9.Position
else
local v10 = CurrentCamera.CFrame
local LookVector = v10.LookVector
local Origin = v8.Origin
local Direction = v8.Direction

v5 = Origin + Direction * ((v10.Position + v10.LookVector * v2 - Origin):Dot(LookVector) / Direction:Dot(LookVector))
end
end

local v122 = v5 - p1

return v122.Unit, v122.Magnitude
end
}
local t4 = {}

function t3.shoot(p1)
local Shooter = p1.Shooter
local Handle = p1.Handle
local BeamColor = p1.BeamColor
local isReflecting = p1.isReflecting
local Hit = p1.Hit
local v1 = p1.Range or 200
local v2 = Handle and Handle:GetAttribute("SkinName")
local IsLeftHand = p1.IsLeftHand
local v3 = Players:GetPlayerFromCharacter(Shooter)
local v4 = v3 and v3:GetAttribute("GunFX") == true
local _, v5 = t3.getAim(Handle.Position, v1)

if Shooter ~= LocalPlayer.Character then
v5 = v1
end

local v6 = p1.ForcedOrigin or Handle.Muzzle.WorldPosition
local Unit = (p1.AimPosition - v6).Unit
local v72 = RaycastParams.new()
local t = {}
local Ignored = require(game.ReplicatedStorage.MainModule).Ignored

t[1] = Shooter
t[2] = unpack(Ignored)
v72.FilterDescendantsInstances = t
v72.FilterType = Enum.RaycastFilterType.Exclude
v72.IgnoreWater = true

local v8, v9, v10

if Hit then
v8 = p1.Hit
v9 = p1.AimPosition
v10 = p1.Normal
else
local v11 = workspace:Raycast(v6, Unit * v1, v72)

if v11 then
v8 = v11.Instance
v9 = v11.Position
v10 = v11.Normal
else
v9 = v6 + Unit * math.min(v5, v1)
v8 = nil
v10 = nil
end
end

if v8 then
local isName = v8.Name == "Head"
end

if Shooter ~= LocalPlayer.Character then
local BoostChar = LocalPlayer.Character;
local BoostHRP = BoostChar and BoostChar:FindFirstChild('HumanoidRootPart');
if BoostHRP then
local RayTouchingMe = (v8 and v8:IsDescendantOf(BoostChar)) or DistancePointToSegment(BoostHRP.Position, v6, v9) <= 4;
if RayTouchingMe then
TriggerAntiFutureBoost();
end;
end;
end;

local BULLET_RAYS = Instance.new("Part")

BULLET_RAYS:SetAttribute("OwnerCharacter", Shooter.Name)
BULLET_RAYS.Name = "BULLET_RAYS"
BULLET_RAYS.Anchored = true
BULLET_RAYS.CanCollide = false
BULLET_RAYS.Size = Vector3.new(0, 0, 0)
BULLET_RAYS.Transparency = 1
game.Debris:AddItem(BULLET_RAYS, 1)
BULLET_RAYS.CFrame = CFrame.new(v6, v9)
BULLET_RAYS.Material = Enum.Material.SmoothPlastic
BULLET_RAYS.Parent = workspace.Ignored.Siren.Radius

local Attachment = Instance.new("Attachment")

Attachment.Position = Vector3.new(0, 0, 0)
Attachment.Parent = BULLET_RAYS

local Attachment2 = Instance.new("Attachment")
local v12 = -(v9 - v6).magnitude

Attachment2.Position = Vector3.new(0, 0, v12)
Attachment2.Parent = BULLET_RAYS

local v13 = false
local v14
local NewGunBeam

if Handle then
local v15 = Handle.Parent and Handle.Parent.Name

if v15 and not v4 and (v2 and v2 ~= "" or SkinAssets.GunSkinMuzzleParticle:FindFirstChild(v15)) then
v2 = v2 ~= "" and v2 or v15

local v19 = if IsLeftHand then "LeftMuzzle" else "Muzzle"

if SkinAssets.GunSkinMuzzleParticle:FindFirstChild(v2) then
if not isReflecting and (SkinAssets.GunSkinMuzzleParticle[v2]:FindFirstChild(v19) or IsLeftHand) then
local v20 = Handle.Parent:FindFirstChild("Default") and Handle.Parent.Default:FindFirstChild("Mesh") and Handle.Parent.Default.Mesh:FindFirstChild(v19) or Handle:FindFirstChild(v19)
local v21

if IsLeftHand then
local v22 = Handle.Parent:FindFirstChild("Default") and Handle.Parent.Default:FindFirstChild("Mesh") and Handle.Parent.Default.Mesh.DualWieldLeftHandMesh:FindFirstChild(v19) or v20

v21 = if v22 == v20 then false else true

if v21 then
v20 = v22
end
else
v21 = false
end

if v20 then
for v24, v25 in (if v21 then v20 elseif SkinAssets.GunSkinMuzzleParticle[v2].Muzzle:FindFirstChild("Different_GunMuzzle") then SkinAssets.GunSkinMuzzleParticle[v2][v19].Different_GunMuzzle[v15] else SkinAssets.GunSkinMuzzleParticle[v2][v19]):GetChildren() do
local v26 = v25:GetAttribute("EmitCount") or 1
local v27 = IsLeftHand and v25 or v25:Clone()

v27.Parent = v20
v27:Emit(v26)

if not v21 then
task.delay(v27.Lifetime.Max, function()
v27:Destroy()
end)
end
end
end
elseif not isReflecting then
local v28 = SkinAssets.GunSkinMuzzleParticle[v2]:GetChildren()
local v29 = v28[math.random(#v28)]:Clone()

v29.Parent = Attachment
v29:Emit(v29.Rate)
end

v13 = true
end

if SkinAssets.GunBeam:FindFirstChild(v2) then
local v30 = SkinAssets.GunBeam[v2]
local v31 = if IsLeftHand then "LeftGunBeam" else "GunBeam"
local v32 = v30:FindFirstChild(v31) or v30.GunBeam
local _2 = IsLeftHand and (v32:IsA("BasePart") and v32:FindFirstChild("LeftHandBeam"))

if v32:IsA("BasePart") then
local t5 = {
Parent = nil,
Attachment0 = nil,
Attachment1 = nil
}
local Different_GunBeam = v32:FindFirstChild("Different_GunBeam")

if Different_GunBeam and Different_GunBeam:FindFirstChild(v15) then
local v33 = Different_GunBeam[v15][v31]

if v33 and v33:IsA("BasePart") then
v14 = v33:Clone()
NewGunBeam = t5
else
NewGunBeam = v33 and v33:Clone() or t5
end
else
v14 = v32:Clone()
NewGunBeam = t5
end
else
NewGunBeam = v32:Clone()
end
else
local v36 = game.ReplicatedStorage.GunBeam:Clone()

NewGunBeam = v36
v36.Color = BeamColor and ColorSequence.new(BeamColor) or v36.Color
end
else
local v16, v17

v16 = game.ReplicatedStorage.GunBeam:Clone()
v17 = BeamColor and ColorSequence.new(BeamColor) or v16.Color
NewGunBeam = v16
v16.Color = v17
end
else
NewGunBeam = nil
end

task.spawn(function()
if v14 then
local magnitude = (v9 - v6).magnitude
local v1 = magnitude / 725

v14.Anchored = true
v14.CanCollide = false
v14.CanQuery = false
v14.CFrame = CFrame.new(v6, v9)

local v22 = v14.CFrame * CFrame.new(0, 0, -magnitude)

v14.Parent = workspace.Ignored.Siren.Radius
task.delay(v1 + 5, function()
v14:Destroy()
v14 = nil
end)

if v14:GetAttribute("SpecialEffects") then
for k, v in pairs(v14:GetDescendants()) do
if v:IsA("Trail") and v:GetAttribute("ColorRandom") then
v.Color = ColorSequence.new(evalColorSequence(v:GetAttribute("ColorRandom"), math.random()))
end
end
end

local v42 = game:GetService("TweenService"):Create(v14, TweenInfo.new(0.05, Enum.EasingStyle.Linear), {
CFrame = v14.CFrame * CFrame.new(0, 0, -0.1)
})

v42:Play()
task.wait(0.05)

if v42.PlaybackState ~= Enum.PlaybackState.Completed then
v42:Pause()
end

local v5

if _G.Reduce_Lag and not v14:GetAttribute("NoSlow") or v14:GetAttribute("LOWGFX") then
v14.CFrame = v22
else
local v62 = game:GetService("TweenService"):Create(v14, TweenInfo.new(v1, Enum.EasingStyle.Linear), {
CFrame = v22
})

v62:Play()
task.wait(v1)
v5 = v62
end

if v14:FindFirstChild("Impact") and (v8 and (v10 and not v8.Parent:FindFirstChild("Humanoid"))) then
if v5 and v5.PlaybackState ~= Enum.PlaybackState.Completed then
task.wait(0.05)
end

if not v14:FindFirstChild("NoNormal") then
v14.CFrame = CFrame.new(v9, v9 - v10)
end

for k, v in pairs(v14.Impact:GetChildren()) do
if v:IsA("ParticleEmitter") then
v:Emit(v:GetAttribute("EmitCount") or 1)
end
end
else
for k, v in pairs(v14:GetChildren()) do
if v:IsA("BasePart") then
v.Transparency = 1
end
end
end

if v14 then
for k, v in pairs(v14:GetDescendants()) do
if v:IsA("ParticleEmitter") then
v.Enabled = false
end
end
end
elseif v8 and (v8:IsDescendantOf(workspace.MAP) and (not v4 and (v2 and (SkinAssets.GunBeam:FindFirstChild(v2) and SkinAssets.GunBeam[v2]:FindFirstChild("Impact"))))) then
local v7 = SkinAssets.GunBeam[v2].Impact:Clone()

v7.Parent = workspace.Ignored
v7:PivotTo(CFrame.new(v9, v9 + v10 * 5) * CFrame.Angles(-1.5707963267948966, 0, 0))

for k, v in pairs(v7:GetDescendants()) do
if v:IsA("ParticleEmitter") then
v:Emit(v:GetAttribute("EmitCount") or 1)
end
end

task.delay(1.5, function()
v7:Destroy()
v7 = nil
end)
end

local PointLight = Instance.new("PointLight")

PointLight.Brightness = 0.5
PointLight.Range = 15
PointLight.Shadows = true
PointLight.Color = Color3.new(255 / 255, 255 / 255, 255 / 255)
PointLight.Parent = BULLET_RAYS

local ShootBBGUI = Handle:FindFirstChild("ShootBBGUI")

if not ShootBBGUI or v13 then
return
end

local Shoot = ShootBBGUI:FindFirstChild("Shoot")

if not Shoot then
return
end

Shoot.Size = UDim2.new(0, 0, 0, 0)
Shoot.ImageTransparency = 1
Shoot.Visible = true
TweenService:Create(Shoot, TweenInfo.new(0.4, Enum.EasingStyle.Bounce, Enum.EasingDirection.In, 0, false, 0), {
ImageTransparency = 0.4,
Size = UDim2.new(1, 0, 1, 0)
}):Play()
TweenService:Create(PointLight, TweenInfo.new(0.4, Enum.EasingStyle.Bounce, Enum.EasingDirection.In, 0, false, 0), {
Range = 0
}):Play()
wait(0.4)
BULLET_RAYS:Destroy()
TweenService:Create(Shoot, TweenInfo.new(0.2, Enum.EasingStyle.Bounce, Enum.EasingDirection.In, 0, false, 0), {
ImageTransparency = 1,
Size = UDim2.new(1, 0, 1, 0)
}):Play()
wait(0.2)
Shoot.Visible = false
end)
NewGunBeam.Attachment0 = Attachment
NewGunBeam.Attachment1 = Attachment2
NewGunBeam.Name = "NewGunBeam"
NewGunBeam.Parent = BULLET_RAYS

if Shooter == LocalPlayer.Character and workspace:GetServerTimeNow() - v7 > 0.95 then
playerShot(Handle)
end

if not t4[Handle] then
local v39 = v2 or "None"

task.spawn(GunSoundPlay.SoundPlay, Handle, t2[v39] ~= "All" and not (t2[v39] and t2[v39][Handle.Parent.Name]), v4)
t4[Handle] = true
task.delay(0.021, function()
t4[Handle] = nil
end)
end

task.spawn(function()
if not Handle:GetAttribute("DualWield") or IsLeftHand then
return
end

t3.shoot({
IsLeftHand = true,
Shooter = Shooter,
Handle = Handle,
ForcedOrigin = Handle.Parent.Default.Mesh.DualWieldLeftHandMesh.LeftMuzzle.WorldPosition,
AimPosition = v9,
BeamColor = BeamColor,
Hit = Hit,
Range = v1
})
end)

return v9, v8, v10
end

return t3
]]

spilled3.fn10 = function()
if type(0) ~= "number" then
end

if flag then
return spilled3.v6
end
flag = true

if type(loadstring) ~= "function" or type([[

local t = {
"[Shotgun]",
"[Drum-Shotgun]",
"[Rifle]",
"[TacticalShotgun]",
"[AR]",
"[AUG]",
"[AK47]",
"[LMG]",
"[SilencerAR]"
}
local t2 = {
Brainrot = "All"
}
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Players = game:GetService("Players")
local CurrentCamera = workspace.CurrentCamera
local TweenService = game:GetService("TweenService")

game:GetService("UserInputService")

local LocalPlayer = Players.LocalPlayer
local v1 = LocalPlayer:GetMouse()
local SkinAssets = ReplicatedStorage.SkinAssets
local v2 = LocalPlayer.Character or LocalPlayer.CharacterAdded:Wait()
local v3 = LocalPlayer.Character.Humanoid.Animator:LoadAnimation(ReplicatedStorage:WaitForChild("Animations"):WaitForChild("GunCombat"):WaitForChild("Shoot"))
local v4 = LocalPlayer.Character.Humanoid.Animator:LoadAnimation(ReplicatedStorage:WaitForChild("Animations"):WaitForChild("GunCombat"):WaitForChild("ShootLeft"))
local v5 = LocalPlayer.Character.Humanoid.Animator:LoadAnimation(ReplicatedStorage.Animations.GunCombat.ShootRight)
local v6 = LocalPlayer.Character.Humanoid.Animator:LoadAnimation(ReplicatedStorage:WaitForChild("Animations"):WaitForChild("GunCombat"):WaitForChild("AimShoot"))
local v7 = workspace:GetServerTimeNow()
local isPlaceId = game.PlaceId == 88976059384565
local GunSoundPlay = require(ReplicatedStorage:WaitForChild("GunSoundPlay"))

local function evalColorSequence(p1, p2)
if p2 == 0 then
return p1.Keypoints[1].Value
end

if p2 == 1 then
return p1.Keypoints[#p1.Keypoints].Value
end

for i = 1, #p1.Keypoints - 1 do
local v1 = p1.Keypoints[i]
local v2 = p1.Keypoints[i + 1]

if v1.Time <= p2 and p2 < v2.Time then
local v3 = (p2 - v1.Time) / (v2.Time - v1.Time)

return Color3.new((v2.Value.R - v1.Value.R) * v3 + v1.Value.R, (v2.Value.G - v1.Value.G) * v3 + v1.Value.G, (v2.Value.B - v1.Value.B) * v3 + v1.Value.B)
end
end
end

local function playerShot(p1)
if v2 ~= LocalPlayer.Character then
v3 = LocalPlayer.Character.Humanoid.Animator:LoadAnimation(ReplicatedStorage.Animations.GunCombat.Shoot)
v4 = LocalPlayer.Character.Humanoid.Animator:LoadAnimation(ReplicatedStorage.Animations.GunCombat.ShootLeft)
v5 = LocalPlayer.Character.Humanoid.Animator:LoadAnimation(ReplicatedStorage.Animations.GunCombat.ShootRight)
v6 = LocalPlayer.Character.Humanoid.Animator:LoadAnimation(ReplicatedStorage.Animations.GunCombat.AimShoot)
end

if _G.Aimed or (_G.MobleAimingIn or table.find(t, p1.Parent.Name)) then
v6:Play()

return
end

if p1:GetAttribute("DualWield") then
v4:Play()
v5:Play()
else
v3:Play()
end
end

shared.playerShot = playerShot

local t3 = {
getCanShoot = require(script.CanShoot),
getAim = function(p1, p2)
local v12 = RaycastParams.new()
local t = { LocalPlayer.Character }
local v2 = p2 or 200

for v3, v4 in workspace.Ignored:GetChildren() do
table.insert(t, v4)
end

v12.FilterDescendantsInstances = t
v12.FilterType = Enum.RaycastFilterType.Exclude
v12.IgnoreWater = true

local v5

if _G.MobileShiftLock or _G.MobleAimingIn then
local Position = CurrentCamera.CFrame.Position
local v6 = CurrentCamera.CFrame.LookVector * v2
local v7 = workspace:Raycast(Position, v6, v12)

v5 = if v7 then v7.Position else Position + v6
else
local v8 = CurrentCamera:ScreenPointToRay(v1.X, v1.Y)
local v9 = workspace:Raycast(v8.Origin, v8.Direction * v2, v12)

if v9 then
v5 = v9.Position
else
local v10 = CurrentCamera.CFrame
local LookVector = v10.LookVector
local Origin = v8.Origin
local Direction = v8.Direction

v5 = Origin + Direction * ((v10.Position + v10.LookVector * v2 - Origin):Dot(LookVector) / Direction:Dot(LookVector))
end
end

local v122 = v5 - p1

return v122.Unit, v122.Magnitude
end
}
local t4 = {}

function t3.shoot(p1)
local Shooter = p1.Shooter
local Handle = p1.Handle
local BeamColor = p1.BeamColor
local isReflecting = p1.isReflecting
local Hit = p1.Hit
local v1 = p1.Range or 200
local v2 = Handle and Handle:GetAttribute("SkinName")
local IsLeftHand = p1.IsLeftHand
local v3 = Players:GetPlayerFromCharacter(Shooter)
local v4 = v3 and v3:GetAttribute("GunFX") == true
local _, v5 = t3.getAim(Handle.Position, v1)

if Shooter ~= LocalPlayer.Character then
v5 = v1
end

local v6 = p1.ForcedOrigin or Handle.Muzzle.WorldPosition
local Unit = (p1.AimPosition - v6).Unit
local v72 = RaycastParams.new()
local t = {}
local Ignored = require(game.ReplicatedStorage.MainModule).Ignored

t[1] = Shooter
t[2] = unpack(Ignored)
v72.FilterDescendantsInstances = t
v72.FilterType = Enum.RaycastFilterType.Exclude
v72.IgnoreWater = true

local v8, v9, v10

if Hit then
v8 = p1.Hit
v9 = p1.AimPosition
v10 = p1.Normal
else
local v11 = workspace:Raycast(v6, Unit * v1, v72)

if v11 then
v8 = v11.Instance
v9 = v11.Position
v10 = v11.Normal
else
v9 = v6 + Unit * math.min(v5, v1)
v8 = nil
v10 = nil
end
end

if v8 then
local isName = v8.Name == "Head"
end

if Shooter ~= LocalPlayer.Character then
local BoostChar = LocalPlayer.Character;
local BoostHRP = BoostChar and BoostChar:FindFirstChild('HumanoidRootPart');
if BoostHRP then
local RayTouchingMe = (v8 and v8:IsDescendantOf(BoostChar)) or DistancePointToSegment(BoostHRP.Position, v6, v9) <= 4;
if RayTouchingMe then
TriggerAntiFutureBoost();
end;
end;
end;

local BULLET_RAYS = Instance.new("Part")

BULLET_RAYS:SetAttribute("OwnerCharacter", Shooter.Name)
BULLET_RAYS.Name = "BULLET_RAYS"
BULLET_RAYS.Anchored = true
BULLET_RAYS.CanCollide = false
BULLET_RAYS.Size = Vector3.new(0, 0, 0)
BULLET_RAYS.Transparency = 1
game.Debris:AddItem(BULLET_RAYS, 1)
BULLET_RAYS.CFrame = CFrame.new(v6, v9)
BULLET_RAYS.Material = Enum.Material.SmoothPlastic
BULLET_RAYS.Parent = workspace.Ignored.Siren.Radius

local Attachment = Instance.new("Attachment")

Attachment.Position = Vector3.new(0, 0, 0)
Attachment.Parent = BULLET_RAYS

local Attachment2 = Instance.new("Attachment")
local v12 = -(v9 - v6).magnitude

Attachment2.Position = Vector3.new(0, 0, v12)
Attachment2.Parent = BULLET_RAYS

local v13 = false
local v14
local NewGunBeam

if Handle then
local v15 = Handle.Parent and Handle.Parent.Name

if v15 and not v4 and (v2 and v2 ~= "" or SkinAssets.GunSkinMuzzleParticle:FindFirstChild(v15)) then
v2 = v2 ~= "" and v2 or v15

local v19 = if IsLeftHand then "LeftMuzzle" else "Muzzle"

if SkinAssets.GunSkinMuzzleParticle:FindFirstChild(v2) then
if not isReflecting and (SkinAssets.GunSkinMuzzleParticle[v2]:FindFirstChild(v19) or IsLeftHand) then
local v20 = Handle.Parent:FindFirstChild("Default") and Handle.Parent.Default:FindFirstChild("Mesh") and Handle.Parent.Default.Mesh:FindFirstChild(v19) or Handle:FindFirstChild(v19)
local v21

if IsLeftHand then
local v22 = Handle.Parent:FindFirstChild("Default") and Handle.Parent.Default:FindFirstChild("Mesh") and Handle.Parent.Default.Mesh.DualWieldLeftHandMesh:FindFirstChild(v19) or v20

v21 = if v22 == v20 then false else true

if v21 then
v20 = v22
end
else
v21 = false
end

if v20 then
for v24, v25 in (if v21 then v20 elseif SkinAssets.GunSkinMuzzleParticle[v2].Muzzle:FindFirstChild("Different_GunMuzzle") then SkinAssets.GunSkinMuzzleParticle[v2][v19].Different_GunMuzzle[v15] else SkinAssets.GunSkinMuzzleParticle[v2][v19]):GetChildren() do
local v26 = v25:GetAttribute("EmitCount") or 1
local v27 = IsLeftHand and v25 or v25:Clone()

v27.Parent = v20
v27:Emit(v26)

if not v21 then
task.delay(v27.Lifetime.Max, function()
v27:Destroy()
end)
end
end
end
elseif not isReflecting then
local v28 = SkinAssets.GunSkinMuzzleParticle[v2]:GetChildren()
local v29 = v28[math.random(#v28)]:Clone()

v29.Parent = Attachment
v29:Emit(v29.Rate)
end

v13 = true
end

if SkinAssets.GunBeam:FindFirstChild(v2) then
local v30 = SkinAssets.GunBeam[v2]
local v31 = if IsLeftHand then "LeftGunBeam" else "GunBeam"
local v32 = v30:FindFirstChild(v31) or v30.GunBeam
local _2 = IsLeftHand and (v32:IsA("BasePart") and v32:FindFirstChild("LeftHandBeam"))

if v32:IsA("BasePart") then
local t5 = {
Parent = nil,
Attachment0 = nil,
Attachment1 = nil
}
local Different_GunBeam = v32:FindFirstChild("Different_GunBeam")

if Different_GunBeam and Different_GunBeam:FindFirstChild(v15) then
local v33 = Different_GunBeam[v15][v31]

if v33 and v33:IsA("BasePart") then
v14 = v33:Clone()
NewGunBeam = t5
else
NewGunBeam = v33 and v33:Clone() or t5
end
else
v14 = v32:Clone()
NewGunBeam = t5
end
else
NewGunBeam = v32:Clone()
end
else
local v36 = game.ReplicatedStorage.GunBeam:Clone()

NewGunBeam = v36
v36.Color = BeamColor and ColorSequence.new(BeamColor) or v36.Color
end
else
local v16, v17

v16 = game.ReplicatedStorage.GunBeam:Clone()
v17 = BeamColor and ColorSequence.new(BeamColor) or v16.Color
NewGunBeam = v16
v16.Color = v17
end
else
NewGunBeam = nil
end

task.spawn(function()
if v14 then
local magnitude = (v9 - v6).magnitude
local v1 = magnitude / 725

v14.Anchored = true
v14.CanCollide = false
v14.CanQuery = false
v14.CFrame = CFrame.new(v6, v9)

local v22 = v14.CFrame * CFrame.new(0, 0, -magnitude)

v14.Parent = workspace.Ignored.Siren.Radius
task.delay(v1 + 5, function()
v14:Destroy()
v14 = nil
end)

if v14:GetAttribute("SpecialEffects") then
for k, v in pairs(v14:GetDescendants()) do
if v:IsA("Trail") and v:GetAttribute("ColorRandom") then
v.Color = ColorSequence.new(evalColorSequence(v:GetAttribute("ColorRandom"), math.random()))
end
end
end

local v42 = game:GetService("TweenService"):Create(v14, TweenInfo.new(0.05, Enum.EasingStyle.Linear), {
CFrame = v14.CFrame * CFrame.new(0, 0, -0.1)
})

v42:Play()
task.wait(0.05)

if v42.PlaybackState ~= Enum.PlaybackState.Completed then
v42:Pause()
end

local v5

if _G.Reduce_Lag and not v14:GetAttribute("NoSlow") or v14:GetAttribute("LOWGFX") then
v14.CFrame = v22
else
local v62 = game:GetService("TweenService"):Create(v14, TweenInfo.new(v1, Enum.EasingStyle.Linear), {
CFrame = v22
})

v62:Play()
task.wait(v1)
v5 = v62
end

if v14:FindFirstChild("Impact") and (v8 and (v10 and not v8.Parent:FindFirstChild("Humanoid"))) then
if v5 and v5.PlaybackState ~= Enum.PlaybackState.Completed then
task.wait(0.05)
end

if not v14:FindFirstChild("NoNormal") then
v14.CFrame = CFrame.new(v9, v9 - v10)
end

for k, v in pairs(v14.Impact:GetChildren()) do
if v:IsA("ParticleEmitter") then
v:Emit(v:GetAttribute("EmitCount") or 1)
end
end
else
for k, v in pairs(v14:GetChildren()) do
if v:IsA("BasePart") then
v.Transparency = 1
end
end
end

if v14 then
for k, v in pairs(v14:GetDescendants()) do
if v:IsA("ParticleEmitter") then
v.Enabled = false
end
end
end
elseif v8 and (v8:IsDescendantOf(workspace.MAP) and (not v4 and (v2 and (SkinAssets.GunBeam:FindFirstChild(v2) and SkinAssets.GunBeam[v2]:FindFirstChild("Impact"))))) then
local v7 = SkinAssets.GunBeam[v2].Impact:Clone()

v7.Parent = workspace.Ignored
v7:PivotTo(CFrame.new(v9, v9 + v10 * 5) * CFrame.Angles(-1.5707963267948966, 0, 0))

for k, v in pairs(v7:GetDescendants()) do
if v:IsA("ParticleEmitter") then
v:Emit(v:GetAttribute("EmitCount") or 1)
end
end

task.delay(1.5, function()
v7:Destroy()
v7 = nil
end)
end

local PointLight = Instance.new("PointLight")

PointLight.Brightness = 0.5
PointLight.Range = 15
PointLight.Shadows = true
PointLight.Color = Color3.new(255 / 255, 255 / 255, 255 / 255)
PointLight.Parent = BULLET_RAYS

local ShootBBGUI = Handle:FindFirstChild("ShootBBGUI")

if not ShootBBGUI or v13 then
return
end

local Shoot = ShootBBGUI:FindFirstChild("Shoot")

if not Shoot then
return
end

Shoot.Size = UDim2.new(0, 0, 0, 0)
Shoot.ImageTransparency = 1
Shoot.Visible = true
TweenService:Create(Shoot, TweenInfo.new(0.4, Enum.EasingStyle.Bounce, Enum.EasingDirection.In, 0, false, 0), {
ImageTransparency = 0.4,
Size = UDim2.new(1, 0, 1, 0)
}):Play()
TweenService:Create(PointLight, TweenInfo.new(0.4, Enum.EasingStyle.Bounce, Enum.EasingDirection.In, 0, false, 0), {
Range = 0
}):Play()
wait(0.4)
BULLET_RAYS:Destroy()
TweenService:Create(Shoot, TweenInfo.new(0.2, Enum.EasingStyle.Bounce, Enum.EasingDirection.In, 0, false, 0), {
ImageTransparency = 1,
Size = UDim2.new(1, 0, 1, 0)
}):Play()
wait(0.2)
Shoot.Visible = false
end)
NewGunBeam.Attachment0 = Attachment
NewGunBeam.Attachment1 = Attachment2
NewGunBeam.Name = "NewGunBeam"
NewGunBeam.Parent = BULLET_RAYS

if Shooter == LocalPlayer.Character and workspace:GetServerTimeNow() - v7 > 0.95 then
playerShot(Handle)
end

if not t4[Handle] then
local v39 = v2 or "None"

task.spawn(GunSoundPlay.SoundPlay, Handle, t2[v39] ~= "All" and not (t2[v39] and t2[v39][Handle.Parent.Name]), v4)
t4[Handle] = true
task.delay(0.021, function()
t4[Handle] = nil
end)
end

task.spawn(function()
if not Handle:GetAttribute("DualWield") or IsLeftHand then
return
end

t3.shoot({
IsLeftHand = true,
Shooter = Shooter,
Handle = Handle,
ForcedOrigin = Handle.Parent.Default.Mesh.DualWieldLeftHandMesh.LeftMuzzle.WorldPosition,
AimPosition = v9,
BeamColor = BeamColor,
Hit = Hit,
Range = v1
})
end)

return v9, v8, v10
end

return t3
]]) ~= "string" or str == "" then
return nil
end

local chunk, v7 = loadstring([[

local t = {
"[Shotgun]",
"[Drum-Shotgun]",
"[Rifle]",
"[TacticalShotgun]",
"[AR]",
"[AUG]",
"[AK47]",
"[LMG]",
"[SilencerAR]"
}
local t2 = {
Brainrot = "All"
}
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Players = game:GetService("Players")
local CurrentCamera = workspace.CurrentCamera
local TweenService = game:GetService("TweenService")

game:GetService("UserInputService")

local LocalPlayer = Players.LocalPlayer
local v1 = LocalPlayer:GetMouse()
local SkinAssets = ReplicatedStorage.SkinAssets
local v2 = LocalPlayer.Character or LocalPlayer.CharacterAdded:Wait()
local v3 = LocalPlayer.Character.Humanoid.Animator:LoadAnimation(ReplicatedStorage:WaitForChild("Animations"):WaitForChild("GunCombat"):WaitForChild("Shoot"))
local v4 = LocalPlayer.Character.Humanoid.Animator:LoadAnimation(ReplicatedStorage:WaitForChild("Animations"):WaitForChild("GunCombat"):WaitForChild("ShootLeft"))
local v5 = LocalPlayer.Character.Humanoid.Animator:LoadAnimation(ReplicatedStorage.Animations.GunCombat.ShootRight)
local v6 = LocalPlayer.Character.Humanoid.Animator:LoadAnimation(ReplicatedStorage:WaitForChild("Animations"):WaitForChild("GunCombat"):WaitForChild("AimShoot"))
local v7 = workspace:GetServerTimeNow()
local isPlaceId = game.PlaceId == 88976059384565
local GunSoundPlay = require(ReplicatedStorage:WaitForChild("GunSoundPlay"))

local function evalColorSequence(p1, p2)
if p2 == 0 then
return p1.Keypoints[1].Value
end

if p2 == 1 then
return p1.Keypoints[#p1.Keypoints].Value
end

for i = 1, #p1.Keypoints - 1 do
local v1 = p1.Keypoints[i]
local v2 = p1.Keypoints[i + 1]

if v1.Time <= p2 and p2 < v2.Time then
local v3 = (p2 - v1.Time) / (v2.Time - v1.Time)

return Color3.new((v2.Value.R - v1.Value.R) * v3 + v1.Value.R, (v2.Value.G - v1.Value.G) * v3 + v1.Value.G, (v2.Value.B - v1.Value.B) * v3 + v1.Value.B)
end
end
end

local function playerShot(p1)
if v2 ~= LocalPlayer.Character then
v3 = LocalPlayer.Character.Humanoid.Animator:LoadAnimation(ReplicatedStorage.Animations.GunCombat.Shoot)
v4 = LocalPlayer.Character.Humanoid.Animator:LoadAnimation(ReplicatedStorage.Animations.GunCombat.ShootLeft)
v5 = LocalPlayer.Character.Humanoid.Animator:LoadAnimation(ReplicatedStorage.Animations.GunCombat.ShootRight)
v6 = LocalPlayer.Character.Humanoid.Animator:LoadAnimation(ReplicatedStorage.Animations.GunCombat.AimShoot)
end

if _G.Aimed or (_G.MobleAimingIn or table.find(t, p1.Parent.Name)) then
v6:Play()

return
end

if p1:GetAttribute("DualWield") then
v4:Play()
v5:Play()
else
v3:Play()
end
end

shared.playerShot = playerShot

local t3 = {
getCanShoot = require(script.CanShoot),
getAim = function(p1, p2)
local v12 = RaycastParams.new()
local t = { LocalPlayer.Character }
local v2 = p2 or 200

for v3, v4 in workspace.Ignored:GetChildren() do
table.insert(t, v4)
end

v12.FilterDescendantsInstances = t
v12.FilterType = Enum.RaycastFilterType.Exclude
v12.IgnoreWater = true

local v5

if _G.MobileShiftLock or _G.MobleAimingIn then
local Position = CurrentCamera.CFrame.Position
local v6 = CurrentCamera.CFrame.LookVector * v2
local v7 = workspace:Raycast(Position, v6, v12)

v5 = if v7 then v7.Position else Position + v6
else
local v8 = CurrentCamera:ScreenPointToRay(v1.X, v1.Y)
local v9 = workspace:Raycast(v8.Origin, v8.Direction * v2, v12)

if v9 then
v5 = v9.Position
else
local v10 = CurrentCamera.CFrame
local LookVector = v10.LookVector
local Origin = v8.Origin
local Direction = v8.Direction

v5 = Origin + Direction * ((v10.Position + v10.LookVector * v2 - Origin):Dot(LookVector) / Direction:Dot(LookVector))
end
end

local v122 = v5 - p1

return v122.Unit, v122.Magnitude
end
}
local t4 = {}

function t3.shoot(p1)
local Shooter = p1.Shooter
local Handle = p1.Handle
local BeamColor = p1.BeamColor
local isReflecting = p1.isReflecting
local Hit = p1.Hit
local v1 = p1.Range or 200
local v2 = Handle and Handle:GetAttribute("SkinName")
local IsLeftHand = p1.IsLeftHand
local v3 = Players:GetPlayerFromCharacter(Shooter)
local v4 = v3 and v3:GetAttribute("GunFX") == true
local _, v5 = t3.getAim(Handle.Position, v1)

if Shooter ~= LocalPlayer.Character then
v5 = v1
end

local v6 = p1.ForcedOrigin or Handle.Muzzle.WorldPosition
local Unit = (p1.AimPosition - v6).Unit
local v72 = RaycastParams.new()
local t = {}
local Ignored = require(game.ReplicatedStorage.MainModule).Ignored

t[1] = Shooter
t[2] = unpack(Ignored)
v72.FilterDescendantsInstances = t
v72.FilterType = Enum.RaycastFilterType.Exclude
v72.IgnoreWater = true

local v8, v9, v10

if Hit then
v8 = p1.Hit
v9 = p1.AimPosition
v10 = p1.Normal
else
local v11 = workspace:Raycast(v6, Unit * v1, v72)

if v11 then
v8 = v11.Instance
v9 = v11.Position
v10 = v11.Normal
else
v9 = v6 + Unit * math.min(v5, v1)
v8 = nil
v10 = nil
end
end

if v8 then
local isName = v8.Name == "Head"
end

if Shooter ~= LocalPlayer.Character then
local BoostChar = LocalPlayer.Character;
local BoostHRP = BoostChar and BoostChar:FindFirstChild('HumanoidRootPart');
if BoostHRP then
local RayTouchingMe = (v8 and v8:IsDescendantOf(BoostChar)) or DistancePointToSegment(BoostHRP.Position, v6, v9) <= 4;
if RayTouchingMe then
TriggerAntiFutureBoost();
end;
end;
end;

local BULLET_RAYS = Instance.new("Part")

BULLET_RAYS:SetAttribute("OwnerCharacter", Shooter.Name)
BULLET_RAYS.Name = "BULLET_RAYS"
BULLET_RAYS.Anchored = true
BULLET_RAYS.CanCollide = false
BULLET_RAYS.Size = Vector3.new(0, 0, 0)
BULLET_RAYS.Transparency = 1
game.Debris:AddItem(BULLET_RAYS, 1)
BULLET_RAYS.CFrame = CFrame.new(v6, v9)
BULLET_RAYS.Material = Enum.Material.SmoothPlastic
BULLET_RAYS.Parent = workspace.Ignored.Siren.Radius

local Attachment = Instance.new("Attachment")

Attachment.Position = Vector3.new(0, 0, 0)
Attachment.Parent = BULLET_RAYS

local Attachment2 = Instance.new("Attachment")
local v12 = -(v9 - v6).magnitude

Attachment2.Position = Vector3.new(0, 0, v12)
Attachment2.Parent = BULLET_RAYS

local v13 = false
local v14
local NewGunBeam

if Handle then
local v15 = Handle.Parent and Handle.Parent.Name

if v15 and not v4 and (v2 and v2 ~= "" or SkinAssets.GunSkinMuzzleParticle:FindFirstChild(v15)) then
v2 = v2 ~= "" and v2 or v15

local v19 = if IsLeftHand then "LeftMuzzle" else "Muzzle"

if SkinAssets.GunSkinMuzzleParticle:FindFirstChild(v2) then
if not isReflecting and (SkinAssets.GunSkinMuzzleParticle[v2]:FindFirstChild(v19) or IsLeftHand) then
local v20 = Handle.Parent:FindFirstChild("Default") and Handle.Parent.Default:FindFirstChild("Mesh") and Handle.Parent.Default.Mesh:FindFirstChild(v19) or Handle:FindFirstChild(v19)
local v21

if IsLeftHand then
local v22 = Handle.Parent:FindFirstChild("Default") and Handle.Parent.Default:FindFirstChild("Mesh") and Handle.Parent.Default.Mesh.DualWieldLeftHandMesh:FindFirstChild(v19) or v20

v21 = if v22 == v20 then false else true

if v21 then
v20 = v22
end
else
v21 = false
end

if v20 then
for v24, v25 in (if v21 then v20 elseif SkinAssets.GunSkinMuzzleParticle[v2].Muzzle:FindFirstChild("Different_GunMuzzle") then SkinAssets.GunSkinMuzzleParticle[v2][v19].Different_GunMuzzle[v15] else SkinAssets.GunSkinMuzzleParticle[v2][v19]):GetChildren() do
local v26 = v25:GetAttribute("EmitCount") or 1
local v27 = IsLeftHand and v25 or v25:Clone()

v27.Parent = v20
v27:Emit(v26)

if not v21 then
task.delay(v27.Lifetime.Max, function()
v27:Destroy()
end)
end
end
end
elseif not isReflecting then
local v28 = SkinAssets.GunSkinMuzzleParticle[v2]:GetChildren()
local v29 = v28[math.random(#v28)]:Clone()

v29.Parent = Attachment
v29:Emit(v29.Rate)
end

v13 = true
end

if SkinAssets.GunBeam:FindFirstChild(v2) then
local v30 = SkinAssets.GunBeam[v2]
local v31 = if IsLeftHand then "LeftGunBeam" else "GunBeam"
local v32 = v30:FindFirstChild(v31) or v30.GunBeam
local _2 = IsLeftHand and (v32:IsA("BasePart") and v32:FindFirstChild("LeftHandBeam"))

if v32:IsA("BasePart") then
local t5 = {
Parent = nil,
Attachment0 = nil,
Attachment1 = nil
}
local Different_GunBeam = v32:FindFirstChild("Different_GunBeam")

if Different_GunBeam and Different_GunBeam:FindFirstChild(v15) then
local v33 = Different_GunBeam[v15][v31]

if v33 and v33:IsA("BasePart") then
v14 = v33:Clone()
NewGunBeam = t5
else
NewGunBeam = v33 and v33:Clone() or t5
end
else
v14 = v32:Clone()
NewGunBeam = t5
end
else
NewGunBeam = v32:Clone()
end
else
local v36 = game.ReplicatedStorage.GunBeam:Clone()

NewGunBeam = v36
v36.Color = BeamColor and ColorSequence.new(BeamColor) or v36.Color
end
else
local v16, v17

v16 = game.ReplicatedStorage.GunBeam:Clone()
v17 = BeamColor and ColorSequence.new(BeamColor) or v16.Color
NewGunBeam = v16
v16.Color = v17
end
else
NewGunBeam = nil
end

task.spawn(function()
if v14 then
local magnitude = (v9 - v6).magnitude
local v1 = magnitude / 725

v14.Anchored = true
v14.CanCollide = false
v14.CanQuery = false
v14.CFrame = CFrame.new(v6, v9)

local v22 = v14.CFrame * CFrame.new(0, 0, -magnitude)

v14.Parent = workspace.Ignored.Siren.Radius
task.delay(v1 + 5, function()
v14:Destroy()
v14 = nil
end)

if v14:GetAttribute("SpecialEffects") then
for k, v in pairs(v14:GetDescendants()) do
if v:IsA("Trail") and v:GetAttribute("ColorRandom") then
v.Color = ColorSequence.new(evalColorSequence(v:GetAttribute("ColorRandom"), math.random()))
end
end
end

local v42 = game:GetService("TweenService"):Create(v14, TweenInfo.new(0.05, Enum.EasingStyle.Linear), {
CFrame = v14.CFrame * CFrame.new(0, 0, -0.1)
})

v42:Play()
task.wait(0.05)

if v42.PlaybackState ~= Enum.PlaybackState.Completed then
v42:Pause()
end

local v5

if _G.Reduce_Lag and not v14:GetAttribute("NoSlow") or v14:GetAttribute("LOWGFX") then
v14.CFrame = v22
else
local v62 = game:GetService("TweenService"):Create(v14, TweenInfo.new(v1, Enum.EasingStyle.Linear), {
CFrame = v22
})

v62:Play()
task.wait(v1)
v5 = v62
end

if v14:FindFirstChild("Impact") and (v8 and (v10 and not v8.Parent:FindFirstChild("Humanoid"))) then
if v5 and v5.PlaybackState ~= Enum.PlaybackState.Completed then
task.wait(0.05)
end

if not v14:FindFirstChild("NoNormal") then
v14.CFrame = CFrame.new(v9, v9 - v10)
end

for k, v in pairs(v14.Impact:GetChildren()) do
if v:IsA("ParticleEmitter") then
v:Emit(v:GetAttribute("EmitCount") or 1)
end
end
else
for k, v in pairs(v14:GetChildren()) do
if v:IsA("BasePart") then
v.Transparency = 1
end
end
end

if v14 then
for k, v in pairs(v14:GetDescendants()) do
if v:IsA("ParticleEmitter") then
v.Enabled = false
end
end
end
elseif v8 and (v8:IsDescendantOf(workspace.MAP) and (not v4 and (v2 and (SkinAssets.GunBeam:FindFirstChild(v2) and SkinAssets.GunBeam[v2]:FindFirstChild("Impact"))))) then
local v7 = SkinAssets.GunBeam[v2].Impact:Clone()

v7.Parent = workspace.Ignored
v7:PivotTo(CFrame.new(v9, v9 + v10 * 5) * CFrame.Angles(-1.5707963267948966, 0, 0))

for k, v in pairs(v7:GetDescendants()) do
if v:IsA("ParticleEmitter") then
v:Emit(v:GetAttribute("EmitCount") or 1)
end
end

task.delay(1.5, function()
v7:Destroy()
v7 = nil
end)
end

local PointLight = Instance.new("PointLight")

PointLight.Brightness = 0.5
PointLight.Range = 15
PointLight.Shadows = true
PointLight.Color = Color3.new(255 / 255, 255 / 255, 255 / 255)
PointLight.Parent = BULLET_RAYS

local ShootBBGUI = Handle:FindFirstChild("ShootBBGUI")

if not ShootBBGUI or v13 then
return
end

local Shoot = ShootBBGUI:FindFirstChild("Shoot")

if not Shoot then
return
end

Shoot.Size = UDim2.new(0, 0, 0, 0)
Shoot.ImageTransparency = 1
Shoot.Visible = true
TweenService:Create(Shoot, TweenInfo.new(0.4, Enum.EasingStyle.Bounce, Enum.EasingDirection.In, 0, false, 0), {
ImageTransparency = 0.4,
Size = UDim2.new(1, 0, 1, 0)
}):Play()
TweenService:Create(PointLight, TweenInfo.new(0.4, Enum.EasingStyle.Bounce, Enum.EasingDirection.In, 0, false, 0), {
Range = 0
}):Play()
wait(0.4)
BULLET_RAYS:Destroy()
TweenService:Create(Shoot, TweenInfo.new(0.2, Enum.EasingStyle.Bounce, Enum.EasingDirection.In, 0, false, 0), {
ImageTransparency = 1,
Size = UDim2.new(1, 0, 1, 0)
}):Play()
wait(0.2)
Shoot.Visible = false
end)
NewGunBeam.Attachment0 = Attachment
NewGunBeam.Attachment1 = Attachment2
NewGunBeam.Name = "NewGunBeam"
NewGunBeam.Parent = BULLET_RAYS

if Shooter == LocalPlayer.Character and workspace:GetServerTimeNow() - v7 > 0.95 then
playerShot(Handle)
end

if not t4[Handle] then
local v39 = v2 or "None"

task.spawn(GunSoundPlay.SoundPlay, Handle, t2[v39] ~= "All" and not (t2[v39] and t2[v39][Handle.Parent.Name]), v4)
t4[Handle] = true
task.delay(0.021, function()
t4[Handle] = nil
end)
end

task.spawn(function()
if not Handle:GetAttribute("DualWield") or IsLeftHand then
return
end

t3.shoot({
IsLeftHand = true,
Shooter = Shooter,
Handle = Handle,
ForcedOrigin = Handle.Parent.Default.Mesh.DualWieldLeftHandMesh.LeftMuzzle.WorldPosition,
AimPosition = v9,
BeamColor = BeamColor,
Hit = Hit,
Range = v1
})
end)

return v9, v8, v10
end

return t3
]], "@embedded dumped gunhandler.lua")

if not chunk then
warn("cider error: gunhandler emulation failed;", v7)
return nil
end

local tbl25 = { CanShoot = function()
return CanShoot
end }

local obj = setmetatable({
script = tbl25,
require = function(arg)
if arg == tbl25.CanShoot then
return CanShoot
end
return require(arg)
end,
}, {
__index = function(_, arg2)
return getfenv()[arg2]
end,
__newindex = function(_, arg2, arg3)
getfenv()[arg2] = arg3
end,
})

setfenv(chunk, obj)
local ok, result = pcall(chunk)
local flag2 = not ok
local flag3

if flag2 then
flag3 = flag2
else
local flag4 = type(result) ~= "table"
flag3 = flag4
end

if not flag3 then
flag3 = type(result.shoot) ~= "function"
end

if flag3 or type(result.getAim) ~= "function" then
warn("cider error: gunhandler emulation failed;", result)
return nil
end
spilled3.v6 = result
shared.__cider_emulated_gunhandler = true
return spilled3.v6
end

if hookfunction then

if not shared.__cider_require_gunhandler_hooked then

spilled.fn16 = hookfunction(require, function(arg)
local instance = ReplicatedStorage:FindFirstChild("Modules")
instance = instance and instance:FindFirstChild("GunHandler")

if instance and arg == instance then
local v7 = spilled3.fn10()
if v7 then
shared.__cider_require_gunhandler_source = "emulated"
return v7
end
end

return spilled.fn16(arg)
end)

shared.__cider_require_gunhandler_hooked = true
spilled5.n70 = bit32.band(t4144_3581_1[1], 65535)
spilled5.n71 = bit32.band(spilled5.n70 * 24322 + bit32.lshift(bit32.band(spilled5.n70 * 0 + bit32.rshift(t4144_3581_1[1], 16) * 24322, 65535), 16), 4294967295)
end

local tbl27 = { ["[SMG]"] = true }
spilled.n69 = bit32.bxor(spilled.n58, 23445440)
tbl27["[Rifle]"] = true
tbl27["[Shotgun]"] = true
tbl27["[AK47]"] = true
tbl27["[AR]"] = true
tbl27["[Drum-Shotgun]"] = true
tbl27["[DrumGun]"] = true
tbl27["[LMG]"] = true
tbl27["[P90]"] = true
tbl27["[SilencerAR]"] = true
AutoWeapons = tbl27
BurstWeapons = { ["[AUG]"] = true }
ShootRayParams = RaycastParamsNew()
ShootRayParams.FilterType = EnumExclude
ShootRayParams.IgnoreWater = true

CanShootCheck = function(instance, arg)
if not instance then
return false
end
local humanoid = instance:FindFirstChild("Humanoid")
local flag3 = not humanoid or humanoid.Health <= 0

if not flag3 then
local v7 = EnumDead
flag3 = humanoid:GetState() == v7
end

if flag3 then
return false
end
local bodyEffects = instance:FindFirstChild("BodyEffects")
if not bodyEffects then
return false
end
local tool = instance:FindFirstChildOfClass("Tool")
if not tool or not tool:FindFirstChild("Handle") or not tool:FindFirstChild("Ammo") or tool.Ammo.Value <= 0 then
return false
end

if instance:FindFirstChild("FULLY_LOADED_CHAR") == nil or instance:FindFirstChild("FORCEFIELD") or instance:FindFirstChild("GRABBING_CONSTRAINT") then
return false
end

if instance:FindFirstChild("Christmas_Sock") then
return false
end

if bodyEffects:FindFirstChild("Cuff") and bodyEffects.Cuff.Value or bodyEffects:FindFirstChild("Attacking") and bodyEffects.Attacking.Value or bodyEffects:FindFirstChild("K.O") and bodyEffects["K.O"].Value then
return false
end
local grabbed = bodyEffects:FindFirstChild("Grabbed")

if grabbed then
grabbed = bodyEffects.Grabbed.Value
end

if grabbed or bodyEffects:FindFirstChild("Reload") and bodyEffects.Reload.Value then
return false
end
local dead = bodyEffects:FindFirstChild("Dead")
if dead and bodyEffects.Dead.Value or bodyEffects:FindFirstChild("Block") then
return false
end
local flag4 = not arg
if flag4 and tool:GetAttribute("Cooldown") then
return false
end
local attribute = instance:GetAttribute("LastGunShot")
if attribute ~= tool.Name and instance:GetAttribute("ShotgunDebounce") then
return false
end
return true
end

CanShoot = function(instance)
if not CanShootCheck(instance) then
return false
end
local tool = instance:FindFirstChildOfClass("Tool")
local flag3 = tool.Name == "[Shotgun]" or tool.Name == "[Double-Barrel SG]"

if not flag3 then
flag3 = tool.Name == "TacticalShotgun"
end

if (flag3 or tool.Name == "Drum-Shotgun") and not instance:GetAttribute("ShotgunDebounce") then
instance:SetAttribute("ShotgunDebounce", true)

task.delay(0.65, function()
instance:SetAttribute("ShotgunDebounce", nil)
end)
end

instance:SetAttribute("LastGunShot", tool.Name)
return true
end

GetMuzzlePosition = function(instance)
local handle = instance:FindFirstChild("Handle")
if not handle then
return nil
end
local num = MuzzleOffsets[instance.Name]

if not num then
num = CFrameNew(0, 0.4, 1.8)
end

local position = (handle.CFrame * num).Position
local default = instance:FindFirstChild("Default")

if default then
local mesh = default:FindFirstChild("Mesh")

if mesh then
local muzzle = mesh:FindFirstChild("Muzzle")
if muzzle then
return muzzle.WorldPosition
end
end
end

local muzzle = handle:FindFirstChild("Muzzle")
if muzzle then
return muzzle.WorldPosition
end
return position
end

spilled4.fn11 = function()
local guiInset = GuiService:GetGuiInset()
return UserInputService:GetMouseLocation() - guiInset
end

GetClosestPointOnPart = function(part, arg, arg2)
local currentCamera2 = Workspace.CurrentCamera
arg2 = arg2 or spilled4.fn11()
local v7 = currentCamera2:ViewportPointToRay(arg2.X, arg2.Y)
local num = v7.Direction:Dot(v7.Direction)
local flag3 = num > 0
local v8 = part.CFrame:PointToObjectSpace(v7.Origin + v7.Direction * MathMax(flag3 and v7.Direction:Dot(part.Position - v7.Origin) / num or 0, 0))
local n70 = part.Size * (arg or 1) / 2
local cFrame = part.CFrame
local fn16 = Vector3New
local v9 = MathClamp(v8.X, -n70.X, n70.X)
local fn17 = MathClamp
local y2 = v8.Y
local n71 = -n70.Y
local y3 = n70.Y
return cFrame * fn16(v9, fn17(y2, n71, y3), MathClamp(v8.Z, -n70.Z, n70.Z))
end

GetClosestPartToCursor = function(instance, arg, arg2)
local currentCamera2 = Workspace.CurrentCamera
local num = spilled4.fn11()
local num2 = MathHuge
local v7
local v8

for _, instance2 in next, instance:GetChildren() do
if instance2:IsA("BasePart") then
local closestPointOnPart = arg and GetClosestPointOnPart(instance2, arg2, num) or instance2.Position
local v9, v10 = currentCamera2:WorldToViewportPoint(closestPointOnPart)

if not (not v10 or v9.Z <= 0) then
local magnitude = (num - Vector2New(v9.X, v9.Y)).Magnitude

if magnitude < num2 then
num2 = magnitude
v7 = instance2
v8 = closestPointOnPart
end
end
end
end

return v7, v8
end

spilled3.fn12 = function(instance, arg)
local targetPart = arg["Target Part"]
local part = type(targetPart) == "table" and targetPart.Part or targetPart or "HumanoidRootPart"
local closestPoint = type(targetPart) == "table" and targetPart["Closest Point"] or arg["Closest Point"]
local flag3 = type(closestPoint) == "table" and closestPoint.Enabled == true
local text = string.lower(tostring(part))
local flag4 = type(closestPoint) == "table" and string.lower(tostring(closestPoint.Mode)) == "scaled"
local n70

if flag4 then
local fn16 = MathClamp
n70 = 1 - fn16(closestPoint.Scale or 0, 0, 100) / 100
end

if text == "closest point" then
part = "Head"
flag3 = true
elseif text == "closest part" then
part = "Closest"
flag3 = false
end

local closestPartToCursor, v7

if part == "Closest" then
closestPartToCursor, v7 = GetClosestPartToCursor(instance, flag3, n70)
else
closestPartToCursor = instance:FindFirstChild(part)
v7 = nil
end

if closestPartToCursor then
return v7 or flag3 and GetClosestPointOnPart(closestPartToCursor, n70) or closestPartToCursor.Position, closestPartToCursor
end
local humanoidRootPart = instance:FindFirstChild("HumanoidRootPart")

if humanoidRootPart then
flag3 = flag3 and GetClosestPointOnPart(humanoidRootPart, n70)

if not flag3 then
flag3 = humanoidRootPart.Position
end

return flag3, humanoidRootPart
end

return nil, nil
end

spilled4.fn13 = nil

spilled3.fn14 = function()
local silentAim = fn()["Silent Aim"]
local silent = silentAim.Enabled and State.Targets.Silent

if silent then
silent = PassesConditions(State.Targets.Silent, "Silent Aim")
end

if silent then
local silent2 = State.Targets.Silent
local character = silent2.Character

if character then
local humanoidRootPart = character:FindFirstChild("HumanoidRootPart")

if humanoidRootPart then
local currentCamera2 = Workspace.CurrentCamera
local maxRange = silentAim["Max Range"]
if maxRange and maxRange < MathHuge and (currentCamera2.CFrame.Position - humanoidRootPart.Position).Magnitude > maxRange then
return mouse.Hit.Position
end
local flag3 = silentAim["Offscreen Targeting"]
flag3 = flag3 and flag3.Enabled
local v7, flag4 = currentCamera2:WorldToViewportPoint(humanoidRootPart.Position)
flag4 = flag3 or flag4 and v7.Z > 1
local flag5 = spilled4.fn13

if spilled4.fn13 then
flag5 = not spilled4.fn13(humanoidRootPart.Position, "Silent Aim")
end

if flag5 then
flag4 = false
end

if flag4 then
if not flag3 then
local silent3 = fn().Main.FOV.Silent

if string.lower(tostring(silent3.Options or "2D")) == "3d" or not silent3.Visualize.Enabled then
flag3 = true
else
local mouseLocation = UserInputService:GetMouseLocation()
local n70 = humanoidRootPart.Size.Y * currentCamera2.ViewportSize.Y / v7.Z * 2 * 80 / currentCamera2.FieldOfView
local n71 = (silent3.Width and (silent3.Width[1] or 150) or 150) * n70
local n72 = (silent3.Height and (silent3.Height[1] or 150) or 150) * n70
local n73 = Vector2New(v7.X, v7.Y) - mouseLocation
flag3 = MathAbs(n73.X) <= n71 / 2 and MathAbs(n73.Y) <= n72 / 2
end
end

if flag3 then
local position = spilled3.fn12(character, silentAim) or humanoidRootPart.Position
local tool = localPlayer.Character and localPlayer.Character:FindFirstChildOfClass("Tool")
local future2 = silentAim.Future
local v8

if future2 and future2.Enabled ~= false then
v8 = ApplyFuture(position, silent2, tool and tool.Name, future2)
else
v8 = ApplyPrediction(position, silent2, silentAim)
end

return v8
end
end
end
end
end

return mouse.Hit.Position
end

spilled4.n65 = bit32.bxor(spilled.n69, 388441728)

spilled4.tbl25 = {}
spilled3.flag2 = false
spilled.n72 = bit32.bxor(spilled4.n65, 0)

ScopedWeapons = {
"[Shotgun]",
"[Drum-Shotgun]",
"[Rifle]",
"[TacticalShotgun]",
"[AR]",
"[AUG]",
"[AK47]",
"[LMG]",
"[SilencerAR]",
}

spilled4.tbl26 = { SoulII = Vector3New(-90, 0, 0) }
spilled.n70 = bit32.bxor(spilled4.n65, 0)
spilled4.tbl26.Sushi = "Position"
spilled5.fn16 = Vector3New
spilled.n71 = bit32.lshift(spilled.n72, 18)
spilled4.tbl26.XMAS = spilled5.fn16(180, 0, 0)
spilled4.tbl26.Gift = Vector3New(180, 0, 0)
spilled4.tbl26.Jellyfish = Vector3New(180, 0, 0)
spilled4.tbl26.Halloween23 = Vector3New(180, 0, 0)
spilled.n68 = spilled.n71 // 4
spilled4.tbl26["Wild West"] = Vector3New(180, 0, 0)
spilled5.fn17 = Vector3New
spilled.n67 = bit32.bor(spilled.n70 + 1273088883, spilled.n68)
spilled4.tbl26.Cat = spilled5.fn17(180, 0, 0)
spilled5.fn18 = Vector3New
spilled4.tbl26.Ninja = spilled5.fn18(180, 0, 0)

spilled4.tbl26.Void = Vector3New(180, 0, 0)
spilled5.fn19 = Vector3New
spilled2.n73 = spilled.n67 + bit32.bxor(spilled4.n65, 0)
spilled4.tbl26.Ice = spilled5.fn19(180, 0, 0)

spilled3.beary = {}
spilled5.fn20 = CFrameNew
spilled2.v7 = spilled5.fn20(0, 0, -0.45)
spilled5.fn21 = Vector3New
spilled.n66 = bit32.bxor(spilled2.n73, 3903982293)
spilled3.beary[1] = spilled2.v7

do
spilled5.values__2 = table.pack(spilled5.fn21(180, 0, 0))
table.move(spilled5.values__2, 1, spilled5.values__2.n, 2, spilled3.beary)
end

spilled4.tbl26.Beary = spilled3.beary
spilled4.tbl26.XMAS24 = Vector3New(-90, 0, 0)
spilled4.tbl26.Heartbreak = "Position"
spilled4.tbl26.Blaze = "Position"
spilled4.tbl26["Short Cake"] = "Position"
spilled4.tbl26.Shrimp = Vector3New(-90, 0, 0)
spilled5.arcane = Vector3New(-90, 0, 0)
spilled4.tbl26.Arcane = spilled5.arcane

spilled4.tbl26.PrestigeCandyCane = "Position"
spilled2.n74 = spilled.n66 - bit32.bxor(spilled4.n65, 0)
spilled4.tbl26.Duck = "Position"
spilled5.n75 = bit32.band(spilled4.n65, 4294967295)
spilled5.n76 = bit32.band(spilled5.n75, 65535)
spilled5.n77 = bit32.band(46017 * spilled5.n76 + bit32.lshift(bit32.band(46017 * bit32.rshift(spilled5.n75, 16) + 39728 * spilled5.n76, 65535), 16), 4294967295)
spilled5.n78 = spilled5.n77 % 4294967296 - spilled5.n77 % 4294967296 % 1 + 4097589907
spilled5.n79 = bit32.band(bit32.bor(spilled4.n65, 153402195), 4294967295)
spilled5.n80 = bit32.band(spilled5.n79, 65535)
spilled5.n81 = bit32.band(39038 * spilled5.n80 + bit32.lshift(bit32.band(39038 * bit32.rshift(spilled5.n79, 16) + 51614 * spilled5.n80, 65535), 16), 4294967295)
spilled5.n82 = spilled5.n81 % 4294967296 - spilled5.n81 % 4294967296 % 1
spilled5.n83 = bit32.band(bit32.bxor(spilled4.n65, 153402195), 4294967295)
spilled5.n84 = bit32.band(spilled5.n83, 65535)
spilled5.n85 = bit32.band(46018 * spilled5.n84 + bit32.lshift(bit32.band(46018 * bit32.rshift(spilled5.n83, 16) + 39728 * spilled5.n84, 65535), 16), 4294967295)
spilled5.n86 = spilled5.n78 + spilled5.n82 + spilled5.n85 % 4294967296 - spilled5.n85 % 4294967296 % 1
spilled4.n62 = spilled5.n86 % 4294967296 - spilled5.n86 % 4294967296 % 1
spilled4.tbl26.Flower = Vector3New(180, 0, 0)
spilled5.fn22 = Vector3New
spilled.n63 = bit32.bxor(spilled4.n62, 0)
spilled5.n87 = spilled2.n74 // 164 - bit32.bxor(spilled4.n62, 0)
spilled.n64 = spilled5.n87 % 4294967296 - spilled5.n87 % 4294967296 % 1
spilled4.tbl26.Car = spilled5.fn22(180, 0, 0)

spilled5.music = Vector3New(180, 0, 0)
spilled2.n90 = spilled.n63 - bit32.bxor(spilled4.n62, 0)
spilled4.tbl26.Music = spilled5.music
spilled5.v8 = CFrameNew(0, 0, -0.25)
spilled5.fn23 = Vector3New
spilled2.n88 = bit32.bxor(spilled2.n90, 2212980608)
spilled3.n61 = bit32.bxor(spilled4.n62, 199146709)
spilled5.brainrot = { spilled5.v8, spilled5.fn23(0, 0, 0) }
spilled4.tbl26.Brainrot = spilled5.brainrot
CustomBulletHoleRotations = spilled4.tbl26
spilled4.tbl28 = {}
spilled5.color3 = Color3.fromRGB
spilled2.n89 = bit32.bor(spilled.n64, 3929575622)
spilled2.color2 = spilled5.color3(248, 147, 255)

spilled5.color5 = Color3.fromRGB
spilled5.n92 = bit32.band(spilled2.n88, 4294967295)
spilled5.n93 = bit32.band(spilled5.n92, 65535)
spilled5.n94 = bit32.band(spilled5.n93 * 19493 + bit32.lshift(bit32.band(spilled5.n93 * 0 + bit32.rshift(spilled5.n92, 16) * 19493, 65535), 16), 4294967295)
spilled3.n91 = spilled5.n94 % 4294967296 - spilled5.n94 % 4294967296 % 1
spilled2.color4 = spilled5.color5(255, 160, 64)
spilled5.color6 = Color3.fromRGB(76, 255, 82)
spilled5.color7 = Color3.fromRGB
spilled5.n95 = spilled2.n89 + spilled3.n91
spilled.n59 = spilled5.n95 % 4294967296 - spilled5.n95 % 4294967296 % 1
spilled4.tbl28[1] = spilled2.color2
spilled4.tbl28[2] = spilled2.color4
spilled4.tbl28[3] = spilled5.color6

do
spilled5.values = table.pack(spilled5.color7(110, 149, 255))
table.move(spilled5.values, 1, spilled5.values.n, 4, spilled4.tbl28)
end

UndeadBeamColors = spilled4.tbl28
spilled.n60 = spilled3.n91 - spilled.n59

DoMuzzleEmit = function(instance, instance2)
if type(469388884) == "userdata" then
end

local function fn24()
local function fn25()
if not instance2 then
return
end
local tool = instance2:FindFirstChildOfClass("Tool")
if not tool then
return
end
local handle = tool:FindFirstChild("Handle")
if not handle then
return
end
local parent = tool:FindFirstChild("Default")

if parent then
parent = tool.Default:FindFirstChild("Mesh")
end

parent = parent and tool.Default.Mesh:FindFirstChild("Muzzle") or handle:FindFirstChild("Muzzle")
if not parent or handle:GetAttribute("Emitted") then
return
end
handle:SetAttribute("Emitted", true)
local fn26 = Delay

local function fn27()
if handle then
handle:SetAttribute("Emitted", nil)
end
end

fn26(0.05, fn27)

for _, instance3 in next, instance:GetChildren() do
if instance3:IsA("ParticleEmitter") then
local clone = instance3:Clone()
clone.Parent = parent
clone.Enabled = true
clone:Emit(clone:GetAttribute("EmitCount") or 1)
clone.Enabled = false
game.Debris:AddItem(clone, 2)
end
end
end

Xpcall(fn25, ErrHandler)
end

Spawn(fn24)
end

CachedGunBeam = ReplicatedStorage:FindFirstChild("GunBeam")
CachedAnimChar = nil
CachedShootAnim = nil
CachedAimShootAnim = nil

Animate = function(instance)
if not instance then
return
end
local character = localPlayer.Character
local flag3 = not character

if not flag3 then
local humanoid = character:FindFirstChild("Humanoid")
flag3 = not humanoid
end

if flag3 or not character.Humanoid:FindFirstChild("Animator") then
return
end

if not CachedAnimations then
CachedAnimations = ReplicatedStorage:FindFirstChild("Animations") or ReplicatedStorage:FindFirstChild("ClientAnimations")
end

if not CachedAnimations then
return
end
local gunCombat = CachedAnimations:FindFirstChild("GunCombat")
if not gunCombat then
return
end
local animator = character.Humanoid.Animator

if CachedAnimChar ~= character then
CachedAnimChar = character
CachedShootAnim = animator:LoadAnimation(gunCombat.Shoot)
CachedAimShootAnim = animator:LoadAnimation(gunCombat.AimShoot)
end

if CachedShootAnim then
CachedShootAnim:Stop(0)
end

if CachedAimShootAnim then
CachedAimShootAnim:Stop(0)
end

if spilled3.flag2 or table.find(ScopedWeapons, instance.Name) then
CachedAimShootAnim:Play()
else
CachedShootAnim:Play()
end
end

ShowPellet = function(instance, parent, num, num2, num3, arg, arg2)
if type(0) ~= "number" then
end

arg = arg or Color3.new(1, 0.54509800672531128, 0.1490200012922287)
local unit = (num2 - num).Unit
ShootRayParams.FilterDescendantsInstances = BuildFilter(ShootFilter, instance)
local hit = Workspace:Raycast(num, unit * num3, ShootRayParams)
local position = hit and hit.Position or num + unit * num3
local v9

if hit then
v9 = hit.Normal
else
v9 = hit
end

local num4 = v9 or nil
local instance2 = hit and hit.Instance or nil
if arg2 then
return position, instance2, num4
end
local v10 = parent and parent.Parent

if v10 then
v10 = parent.Parent.Name
end

local str2 = v10 or ""
local attribute

Pcall(function()
attribute = parent:GetAttribute("SkinName")
end)

local flag3 = not attribute

if flag3 or attribute == "" then
local fn24 = Pcall

fn24(function()
local data = HttpService:JSONDecode(localPlayer.DataFolder.Information.EquipSkins.Value)
data = data and data[str2]
local data2

if data then
data2 = data
else
data2 = nil
end

attribute = data2
end)
end

if flag3 or attribute == "" then
attribute = "Default"
end

local instance3 = CachedSkinAssets
local part = Instance.new("Part")
part.Name = "BULLET_RAYS"
part.Anchored = true
part.CanCollide = false
part.CanTouch = false
part.CanQuery = false
part.Size = Vector3New(0, 0, 0)
part.Transparency = 1
part.CFrame = CFrameNew(num, position)
local v11 = CachedIgnored and CachedIgnored:FindFirstChild("Siren")

if v11 then
v11 = CachedIgnored.Siren:FindFirstChild("Radius")
end

part.Parent = v11 and CachedIgnored.Siren.Radius or CachedIgnored or Workspace
local v12 = CachedGunBeam
local impact
local instance4, leftGunBeam, flag4

if instance3 and instance3:FindFirstChild("GunBeam") and instance3.GunBeam:FindFirstChild(attribute) then
local instance5 = instance3.GunBeam[attribute]

if instance5:FindFirstChildOfClass("Beam") then
if instance5:FindFirstChild("GunBeam") and instance5:FindFirstChild("LeftGunBeam") then
instance4 = instance5:FindFirstChild("GunBeam")
leftGunBeam = instance5:FindFirstChild("LeftGunBeam")
else
instance4 = instance5:FindFirstChildOfClass("Beam")
leftGunBeam = nil
end

if instance5:FindFirstChild("Impact") then
impact = instance5.Impact
end

flag4 = false
else
if instance5:FindFirstChildWhichIsA("BasePart") then
instance4 = instance5:FindFirstChildWhichIsA("BasePart")

if instance4:FindFirstChild("Different_GunBeam") then
local differentGunBeam = instance4.Different_GunBeam
flag4 = false

if differentGunBeam:FindFirstChild(str2) then
local instance6 = differentGunBeam[str2]

if instance6:FindFirstChildWhichIsA("BasePart") then
instance4 = instance6:FindFirstChildWhichIsA("BasePart")

if instance4:FindFirstChild("Impact") then
impact = instance4.Impact
end
elseif instance6:FindFirstChildOfClass("Beam") then
instance4 = instance6:FindFirstChildOfClass("Beam")

if instance6:FindFirstChild("Impact") then
impact = instance6.Impact
end
else
instance4 = CachedGunBeam
flag4 = true
end
else
instance4 = v12
end
else
if instance4:FindFirstChild("Impact") then
impact = instance4.Impact
end

flag4 = false
end
else
instance4 = CachedGunBeam
flag4 = true
end

leftGunBeam = nil
end
else
if not v12 and instance3 then
local gunBeam = instance3:FindFirstChild("GunBeam")

if gunBeam then
local default = gunBeam:FindFirstChild("Default")

if default then
instance4 = default:FindFirstChildOfClass("Beam") or v12
else
instance4 = v12
end
else
instance4 = v12
end
else
instance4 = v12
end

leftGunBeam = nil
flag4 = true
end

local clone = instance4 and instance4:Clone() or nil
local magnitude = (position - num).Magnitude
local n97 = magnitude / 725

if not clone or clone:IsA("Beam") then
game.Debris:AddItem(part, 0.5)
else
game.Debris:AddItem(part, n97 + 5)
end

if clone then
local new = Instance.new
local attachment = new("Attachment")
attachment.Position = Vector3New(0, 0, 0)
attachment.Parent = part
local attachment2 = Instance.new("Attachment")
attachment2.Position = Vector3New(0, 0, -magnitude)
attachment2.Parent = part
local isBeam = clone:IsA("Beam")

if isBeam then
if flag4 and arg then
clone.Color = ColorSequence.new(arg)
end

clone.Attachment0 = attachment
clone.Attachment1 = attachment2
clone.Parent = part
elseif clone:IsA("BasePart") then
clone.Anchored = true
clone.CanCollide = false
clone.CanQuery = false
clone.CFrame = CFrameNew(num, position)
local n98 = clone.CFrame * CFrameNew(0, 0, -magnitude)
clone.Parent = part.Parent

if clone:GetAttribute("SpecialEffects") then
for _, instance5 in next, clone:GetDescendants() do
if instance5:IsA("Trail") and instance5:GetAttribute("ColorRandom") then
local attribute2 = instance5:GetAttribute("ColorRandom")
instance5.Color = ColorSequence.new(Color3.new(attribute2.X, attribute2.Y, attribute2.Z):Lerp(Color3.new(1, 1, 1), MathRandom()))
end
end
end

if attribute == "Undead" and str2 == "[Revolver]" then
local v13 = UndeadBeamColors[MathRandom(1, #UndeadBeamColors)]
local trail = clone:FindFirstChildOfClass("Trail")

if trail then
local new2 = ColorSequenceKeypoint.new
trail.Color = ColorSequence.new({ ColorSequenceKeypoint.new(0, v13), new2(1, v13) })
end
end

Spawn(function()
local tween = TweenService:Create(clone, TweenInfo.new(0.05, Enum.EasingStyle.Linear), { CFrame = clone.CFrame * CFrameNew(0, 0, -0.1) })
tween:Play()
Wait(0.05)

if tween.PlaybackState ~= Enum.PlaybackState.Completed then
tween:Pause()
end

local tbl30 = { CFrame = n98 }
local tween2 = TweenService:Create(clone, TweenInfo.new(n97, Enum.EasingStyle.Linear), tbl30)
tween2:Play()
Wait(n97)

if clone:FindFirstChild("Impact") and instance2 and num4 and not instance2.Parent:FindFirstChild("Humanoid") then
if tween2.PlaybackState ~= Enum.PlaybackState.Completed then
Wait(0.05)
end

if not clone:FindFirstChild("NoNormal") then
clone.CFrame = CFrameNew(position, position - num4)
end

for _, instance5 in next, clone.Impact:GetChildren() do
if instance5:IsA("ParticleEmitter") then
instance5:Emit(instance5:GetAttribute("EmitCount") or 1)
end
end
else
for _, instance5 in next, clone:GetChildren() do
if instance5:IsA("BasePart") then
instance5.Transparency = 1
end
end
end

if clone then
for _, instance5 in next, clone:GetDescendants() do
if instance5:IsA("ParticleEmitter") then
instance5.Enabled = false
end
end
end
end)
end

if leftGunBeam then
local parent2 = parent and parent.Parent
local instance5

if parent2 then
local default = parent2:FindFirstChild("Default")
instance5 = nil

if default then
local mesh = default:FindFirstChild("Mesh")
instance5 = nil

if mesh then
local children, v13 = mesh:GetChildren()
instance5 = nil

for _, instance6 in next, children, v13 do
if instance6:IsA("BasePart") and instance6:GetAttribute("SecondaryMesh") then
instance5 = instance6
end
end
end
end
end

if instance5 then
local leftMuzzle = instance5:FindFirstChild("LeftMuzzle") or instance5:FindFirstChildOfClass("Attachment")

if leftMuzzle then
local worldPosition = leftMuzzle.WorldPosition
local magnitude2 = (position - worldPosition).Magnitude
local n98 = magnitude2 / 725
local part2 = Instance.new("Part")
part2.Name = "BULLET_RAYS"
part2.Size = Vector3New(0, 0, 0)
part2.Transparency = 1
part2.CanCollide = false
part2.CanTouch = false
part2.CanQuery = false
part2.Anchored = true
part2.CFrame = CFrameNew(worldPosition, position)
part2.Parent = part.Parent
local clone2 = leftGunBeam:Clone()

if clone2:IsA("Beam") then
local attachment3 = Instance.new("Attachment")
attachment3.Position = Vector3New(0, 0, 0)
attachment3.Parent = part2
local attachment4 = Instance.new("Attachment")
attachment4.Position = Vector3New(0, 0, -magnitude2)
attachment4.Parent = part2

if flag4 and arg then
clone2.Color = ColorSequence.new(arg)
end

clone2.Attachment0 = attachment3
clone2.Attachment1 = attachment4
clone2.Parent = part2
game.Debris:AddItem(part2, 0.5)
elseif clone2:IsA("BasePart") then
clone2.Anchored = true
clone2.CanCollide = false
clone2.CanQuery = false
local fn24 = CFrameNew
clone2.CFrame = fn24(worldPosition, position)
local n99 = clone2.CFrame * CFrameNew(0, 0, -magnitude2)
clone2.Parent = part2.Parent
game.Debris:AddItem(part2, n98 + 5)
local fn25 = Spawn

fn25(function()
local tbl30 = { CFrame = n99 }
TweenService:Create(clone2, TweenInfo.new(n98, Enum.EasingStyle.Linear), tbl30):Play()
Wait(n98)

if clone2 then
for _, instance6 in next, clone2:GetDescendants() do
if instance6:IsA("ParticleEmitter") then
instance6.Enabled = false
end
end
end
end)
end

Spawn(function()
for _, instance6 in next, leftMuzzle:GetChildren() do
local isParticleEmitter = instance6:IsA("ParticleEmitter")

if isParticleEmitter then
instance6:Emit(instance6:GetAttribute("EmitCount") or 1)
end
end
end)
end
end
end

Spawn(function()
if hit and impact then
if type(1641498569) == "string" then
end

Xpcall(function()
local instance5 = instance2

if instance2 then
instance5 = not instance2.Parent:FindFirstChildOfClass("Humanoid")
end

if instance5 then
if type(instance5) == "number" then
end

local part2 = Instance.new("Part")
local fn24 = Delay

local function fn25()
if part2 then
part2:Destroy()
end
end

fn24(5, fn25)
part2.Transparency = 1
part2.Name = "BULLETHOLE"
local fn26 = Vector3New
part2.Size = fn26(0.83, 0.731, 0.001)
part2.Anchored = true
part2.CanCollide = false
part2.CanTouch = false
part2.CanQuery = false
local clone2 = impact:Clone()
clone2.Parent = part2
local n98 = num4 and num4 * 0.1 or Vector3New(0, 0, 0)
part2.Position = position + n98
part2.CFrame = CFrameNew(position + n98, position + (num4 or Vector3New(0, 1, 0)))
local v13 = CustomBulletHoleRotations[attribute]

if v13 then
if typeof(v13) == "string" then
if v13 == "Position" then
clone2.Position = part2.Position
else
clone2.CFrame = part2.CFrame
end
elseif typeof(v13) == "table" then
local fn27 = MathRad
local z = v13[2].Z
clone2.CFrame = clone2.CFrame * v13[1] * CFrame.Angles(MathRad(v13[2].X), MathRad(v13[2].Y), fn27(z))
else
local fn27 = MathRad
local z = v13.Z
clone2.CFrame = clone2.CFrame * CFrame.Angles(MathRad(v13.X), MathRad(v13.Y), fn27(z))
end
elseif clone2:IsA("Part") then
clone2.CFrame = part2.CFrame
end

part2.Parent = part.Parent

for _, instance6 in next, part2:GetDescendants() do
if instance6:IsA("ParticleEmitter") then
instance6:Emit(instance6:GetAttribute("EmitCount") or 1)
end
end
end
end, ErrHandler)
end
end)
end

local function fn24(parent2, arg3)
local shootSound = parent2:FindFirstChild("ShootSound")
if not shootSound then
return
end

if attribute and attribute ~= "Default" and instance3 then
local gunShootSounds = instance3:FindFirstChild("GunShootSounds")

if gunShootSounds then
local instance5 = gunShootSounds:FindFirstChild(str2)

if instance5 then
local instance6 = instance5:FindFirstChild(attribute)

if instance6 and instance6:IsA("StringValue") and instance6.Value ~= "" then
shootSound.SoundId = instance6.Value
end
end
end
end

local attribute2 = shootSound:GetAttribute("SequenceSFX")

if attribute2 then
if shootSound:GetAttribute("CurrentSequence") == nil then
shootSound:SetAttribute("CurrentSequence", 1)
else
shootSound:SetAttribute("CurrentSequence", shootSound:GetAttribute("CurrentSequence") + 1)
end

local attribute3 = shootSound:GetAttribute("CurrentSequence")
local list = {}

for match in string.gmatch(attribute2, "%d+") do
table.insert(list, match)
end

if #list > 0 then
shootSound.SoundId = "rbxassetid://" .. list[attribute3 % #list + 1]
end
end

if arg3 then
if type("ShootSound") == "thread" then
end

local clone2 = shootSound:Clone()
clone2.Name = "\0"
clone2.Parent = parent2
clone2:Play()

clone2.Ended:Once(function()
local v13 = clone2

if clone2 then
v13 = clone2.Parent
end

if v13 then
clone2:Destroy()
end
end)
else
shootSound:Play()
end
end

if ShotgunWeapons[str2] then
local flag5 = not parent:GetAttribute("PlayingSound")

if flag5 then
parent:SetAttribute("PlayingSound", true)

Delay(0.075, function()
local parent2 = parent

if parent then
parent2 = parent.Parent
end

if parent2 then
parent:SetAttribute("PlayingSound", nil)
end
end)

Spawn(function()
if not spilled4.tbl25[parent] then
fn24(parent, true)
spilled4.tbl25[parent] = true

Delay(0.021, function()
spilled4.tbl25[parent] = nil
end)
end
end)
end
elseif attribute == "Toilet" then
local list = { 125391056005695, 132466522418892, 129999172684348 }
local new = Instance.new
local sound = new("Sound")
sound.Name = "ShootSound"
local v13 = list[MathRandom(1, #list)]
sound.SoundId = "rbxassetid://" .. v13
sound.Parent = parent

sound.Ended:Once(function()
sound:Destroy()
end)

sound:Play()
else
Spawn(function()
if not spilled4.tbl25[parent] then
fn24(parent, true)
spilled4.tbl25[parent] = true
local fn25 = Delay

fn25(0.021, function()
spilled4.tbl25[parent] = nil
end)
end
end)
end

local flag5 = false

Spawn(function()
local gunSkinMuzzleParticle = instance3:FindFirstChild("GunSkinMuzzleParticle")
if not gunSkinMuzzleParticle then
return
end
local instance5 = gunSkinMuzzleParticle:FindFirstChild(str2)

if instance5 then
local muzzle = instance5:FindFirstChild("Muzzle")

if muzzle then
DoMuzzleEmit(muzzle, instance)
else
DoMuzzleEmit(instance5, instance)
end

flag5 = true
else
local instance6 = gunSkinMuzzleParticle:FindFirstChild(attribute)

if instance6 then
local muzzle = instance6:FindFirstChild("Muzzle")

if muzzle then
local differentGunMuzzle = muzzle:FindFirstChild("Different_GunMuzzle")

if differentGunMuzzle and differentGunMuzzle:FindFirstChild(str2) then
DoMuzzleEmit(differentGunMuzzle[str2], instance)
else
DoMuzzleEmit(muzzle, instance)
end

flag5 = true
else
local particleEmitter = instance6:FindFirstChildOfClass("ParticleEmitter")

if particleEmitter then
local parent2 = parent.Parent
local muzzle2

if parent2 then
local default = parent2:FindFirstChild("Default")
muzzle2 = nil

if default then
local mesh = default:FindFirstChild("Mesh")
muzzle2 = nil

if mesh then
muzzle2 = mesh:FindFirstChild("Muzzle")
end
end
end

muzzle2 = muzzle2 or parent:FindFirstChild("Muzzle")

if muzzle2 then
local clone2 = particleEmitter:Clone()
clone2.Rotation = NumberRange.new(MathRandom(-180, 180))
clone2.RotSpeed = NumberRange.new(MathRandom(-90, 90))
clone2.Parent = muzzle2
clone2:Emit(1)
flag5 = true
end
end
end
end
end
end)

Xpcall(function()
local shootBBGUI = parent.Parent.Handle:FindFirstChild("ShootBBGUI")

if shootBBGUI then
shootBBGUI.Enabled = not flag5
end
end, ErrHandler)

local pointLight = Instance.new("PointLight")
pointLight.Brightness = 0.5
pointLight.Range = 15
pointLight.Shadows = false
pointLight.Color = Color3.new(1, 1, 1)
pointLight.Parent = part
local tween = TweenService:Create(pointLight, TweenInfo.new(0.5, Enum.EasingStyle.Bounce, Enum.EasingDirection.In), { Range = 0 })
tween:Play()
local connection

connection = tween.Completed:Connect(function()
if pointLight then
pointLight:Destroy()
end

local connection2 = connection
connection2:Disconnect()
end)

local bodyEffects = instance:FindFirstChild("BodyEffects")

if bodyEffects then
local movement2 = bodyEffects:FindFirstChild("Movement")

if movement2 then
local intValue = Instance.new("IntValue")
intValue.Name = "ReduceWalk"
intValue.Value = 5
intValue.Parent = movement2
local shootingCooldown = parent.Parent and parent.Parent:FindFirstChild("ShootingCooldown")

Delay(shootingCooldown and tonumber(shootingCooldown.Value) or 0.3, function()
local v13 = intValue

if intValue then
v13 = intValue.Parent
end

if v13 then
intValue:Destroy()
end
end)
end
end

local function fn25()
Animate(parent.Parent)
end

Spawn(fn25)
return position, instance2, num4
end

GetDoubleTapCount = function(arg)
local doubleTap = fn().Modifications["Double Tap"]
if not doubleTap.Enabled or doubleTap.Mode ~= "Always" and not State.DoubleTapActive then
return 1
end
local weaponConfigs = doubleTap["Weapon Configs"]

if weaponConfigs and weaponConfigs.Enabled then
local v9 = weaponConfigs[spilled4.fn8(arg)]
if v9 and not v9.Enabled then
return 1
end
end

return 2
end

spilled4.tbl29 = {}
spilled3.defaultConfig = { Enabled = true }
spilled5.weapons2 = { Shotguns = { Enabled = true, Mode = "half" } }
spilled5.pistols = { Enabled = true }
spilled5.n97 = bit32.band(spilled.n60, 278829241)
spilled5.n98 = bit32.bxor(spilled3.n61, 0)
spilled5.n99 = bit32.band(spilled5.n97, 4294967295)
spilled5.n100 = bit32.band(spilled5.n98, 4294967295)
spilled5.n101 = bit32.band(spilled5.n99, 65535)
spilled5.n102 = bit32.rshift(spilled5.n99, 16)
spilled5.n103 = bit32.band(spilled5.n100, 65535)
spilled5.n104 = bit32.band(spilled5.n101 * spilled5.n103 + bit32.lshift(bit32.band(spilled5.n101 * bit32.rshift(spilled5.n100, 16) + spilled5.n102 * spilled5.n103, 65535), 16), 4294967295)
spilled2.n96 = spilled5.n104 % 4294967296 - spilled5.n104 % 4294967296 % 1
spilled5.pistols.Mode = "full"
spilled5.weapons2.Pistols = spilled5.pistols
spilled5.weapons2.Others = { Enabled = true, Mode = "full" }
spilled3.defaultConfig.Weapons = spilled5.weapons2
spilled4.tbl29.DefaultConfig = spilled3.defaultConfig
local shotgunWeapons = { ["[Double-Barrel SG]"] = true }
shotgunWeapons["[TacticalShotgun]"] = true
shotgunWeapons["[Tactical Shotgun]"] = true
shotgunWeapons["[Tactical-Shotgun]"] = true
spilled5.bxor = bit32.bxor
spilled5.n105 = bit32.bxor(spilled3.n61, 0)
spilled5.n106 = spilled5.bxor(spilled2.n96, spilled5.n105)
shotgunWeapons["[Shotgun]"] = true
shotgunWeapons["[Drum-Shotgun]"] = true
spilled4.tbl29.ShotgunWeapons = shotgunWeapons

spilled4.tbl29.PistolWeapons = {
["[Revolver]"] = true,
["[Silencer]"] = true,
["[Glock]"] = true,
["[Deagle]"] = true,
}

spilled4.tbl29.GetWeaponClass = function(arg)
if spilled4.tbl29.ShotgunWeapons[arg] then
return "Shotguns"
end
local tbl30 = spilled4.tbl29
if tbl30.PistolWeapons[arg] then
return "Pistols"
end
return "Others"
end

spilled4.tbl29.GetOverridePart = function(instance, text)
if not instance then
return nil
end

if text == "full" then
return instance:FindFirstChild("Head")
end

if text == "half" then
return instance:FindFirstChild("HumanoidRootPart")
end

if text == "min" then
return instance:FindFirstChild("Right Leg") or instance:FindFirstChild("RightLeg")
end
return nil
end

spilled4.tbl29.GetConfig = function(arg)
local defaultConfig2

if arg then
defaultConfig2 = arg
else
local tbl30 = spilled4.tbl29
defaultConfig2 = tbl30.DefaultConfig
end

return defaultConfig2
end

spilled4.tbl29.Apply = function(arg, arg2, instance, arg3, arg4, arg5)
local config = spilled4.tbl29.GetConfig(arg4)
if not config or not config.Enabled or not instance or not instance.Parent then
return arg2, instance, arg3
end
local weapons3 = config.Weapons
if not weapons3 then
return arg2, instance, arg3
end
local v9 = (arg5 or spilled4.tbl29.GetWeaponClass)(arg)
weapons3 = weapons3 and weapons3[v9]
if not weapons3 or not weapons3.Enabled then
return arg2, instance, arg3
end
local model = instance:FindFirstAncestorOfClass("Model")
if not model or not model:FindFirstChildOfClass("Humanoid") then
return arg2, instance, arg3
end
local overridePart = spilled4.tbl29.GetOverridePart(model, weapons3.Mode)
if not overridePart then
return arg2, instance, arg3
end
return arg2, overridePart, arg3
end

local tbl30 = spilled4.tbl29

ApplyDamageModifierHit = function(arg, arg2, instance, arg3)
local damageModifier = fn().Modifications["Das Hood"]["Damage Modifier"]
local tbl31 = tbl30

if tbl30 then
tbl31 = type(tbl30.Apply) == "function"
end

if tbl31 then
return tbl30.Apply(arg, arg2, instance, arg3, damageModifier, spilled4.fn8)
end

if not damageModifier or not damageModifier.Enabled or not instance or not instance.Parent then
return arg2, instance, arg3
end
local weapons3 = damageModifier.Weapons
if not weapons3 then
return arg2, instance, arg3
end
local v9 = weapons3[spilled4.fn8(arg)]
if not v9 or not v9.Enabled then
return arg2, instance, arg3
end
local model = instance:FindFirstAncestorOfClass("Model")
if not model or not model:FindFirstChildOfClass("Humanoid") then
return arg2, instance, arg3
end
local flag3 = v9.Mode == "full"
local v10

if flag3 then
v10 = model:FindFirstChild("Head")
elseif v9.Mode == "half" then
v10 = model:FindFirstChild("HumanoidRootPart")
else
v10 = nil

if v9.Mode == "min" then
v10 = model:FindFirstChild("Right Leg") or model:FindFirstChild("RightLeg")
end
end

if not v10 then
return arg2, instance, arg3
end
return arg2, v10, arg3
end

EmulateGunFire = function(instance)
local character = localPlayer.Character
if not character or _G.GUN_COMBAT_TOGGLE or not CanShoot(character) then
return
end
local handle = instance:FindFirstChild("Handle")
if not handle then
return
end
local ammo = instance:FindFirstChild("Ammo")
local flag3 = not ammo

if not flag3 then
flag3 = ammo.Value <= 0
end

if flag3 then
local noAmmo = handle:FindFirstChild("NoAmmo")

if noAmmo then
noAmmo:Play()
end

return
end

local range = instance:FindFirstChild("Range")
range = range and range.Value or 200
local remoteEvent = instance:FindFirstChild("RemoteEvent")

if not remoteEvent then
local function fn24()
end

remoteEvent = { FireServer = fn24 }
end

local muzzlePosition = GetMuzzlePosition(instance)
if not muzzlePosition then
return
end
local flag4 = ShotgunWeapons[instance.Name] or false
ShootRayParams.FilterDescendantsInstances = BuildFilter(ShootFilter, character)
remoteEvent:FireServer("Shoot")
local fn24 = GetDoubleTapCount
local name = instance.Name

for i = 1, fn24(name) do
if flag4 then
local serverTimeNow = Workspace:GetServerTimeNow()
local spreadModifications = fn().Modifications["Spread Modifications"]
local n107 = 1

if spreadModifications.Enabled then
n107 = spreadModifications.Value or 1
local randomizer2 = spreadModifications.Randomizer

if randomizer2 and randomizer2.Enabled then
local min2 = randomizer2.Min or 1
local max2 = randomizer2.Max or 1
local fn25 = MathRandom
n107 *= min2 + (max2 - min2) * fn25()
end
end

for i2 = 1, 5 do
local num = Vector3New((MathRandom() > 0.5 and MathRandom() * 0.05 or -MathRandom() * 0.05) * n107, (MathRandom() > 0.5 and MathRandom() * 0.1 or -MathRandom() * 0.1) * n107, (MathRandom() > 0.5 and MathRandom() * 0.05 or -MathRandom() * 0.05) * n107)
local n108 = (spilled3.fn14(muzzlePosition, range) - muzzlePosition).Unit + num
local n109 = muzzlePosition + n108 * range
local position
local instance2
local hit

if i == 1 then
position, instance2, hit = ShowPellet(character, handle, muzzlePosition, n109, range)
end

if not position then
local n110 = n108 * range
hit = Workspace:Raycast(muzzlePosition, n110, ShootRayParams)
position = hit and hit.Position or muzzlePosition + n110
instance2 = hit and hit.Instance or nil
hit = hit and hit.Normal or Vector3New(0, 1, 0)
end

local v9, v10, v11 = ApplyDamageModifierHit(instance.Name, position, instance2, hit)
ReplicatedStorage.MainEvent:FireServer("ShootGun", handle, muzzlePosition, v9, v10, v11, serverTimeNow)
end
else
local num = spilled3.fn14(muzzlePosition, range)
local n107 = muzzlePosition + (num - muzzlePosition).Unit * range
local v9
local v10
local v11

if i == 1 then
v9, v10, v11 = ShowPellet(character, handle, muzzlePosition, n107, range)
end

if not v9 then
local n108 = (num - muzzlePosition).Unit * range
local hit = Workspace:Raycast(muzzlePosition, n108, ShootRayParams)
local position = hit and hit.Position or muzzlePosition + n108
local instance2 = hit and hit.Instance or nil
hit = hit and hit.Normal
v9 = position
v10 = instance2
v11 = hit or Vector3New(0, 1, 0)
end

local v12, v13, v14 = ApplyDamageModifierHit(instance.Name, v9, v10, v11)
ReplicatedStorage.MainEvent:FireServer("ShootGun", handle, muzzlePosition, v12, v13, v14)
end
end

remoteEvent:FireServer()
end

CachedMainEvent = nil
HookedTools = {}

HookGunActivation = function(instance)
if not instance then
return
end

instance.ChildAdded:Connect(function(child)
if not child:IsA("Tool") then
return
end
local tbl31 = MuzzleOffsets
local name = child.Name
if not tbl31[name] or HookedTools[child] then
return
end
local tbl32 = HookedTools
tbl32[child] = true
local n107 = 0

local function fn24()
return spilled3.fn9(child)
end

local flag3

if not AutoWeapons[child.Name] then
flag3 = false
end

local flag4 = BurstWeapons[child.Name] or false

child.Activated:Connect(function()
State.IsShooting = true
local num = fn24()
if Tick() - n107 < num + 0.0095 then
return
end
n107 = Tick()
local flag5 = true

Spawn(function()
while flag5 and child.Parent == instance do
EmulateGunFire(child)
local fn25 = Wait
fn25(num + 0.0095)
n107 = Tick()
end
end)

child.Deactivated:Wait()
flag5 = false
State.IsShooting = false
end)

child.Deactivated:Connect(function()
State.IsShooting = false
end)
end)
end

spilled4.fn13 = function(num, text)
local fov2 = fn().Main.FOV
fov2 = fov2 and fov2[text == "Silent Aim" and "Silent" or text]
local n3D = fov2 and fov2["3D"]
local flag3 = not fov2
local flag4

if flag3 then
flag4 = flag3
else
local lower = string.lower
flag4 = lower(tostring(fov2.Options or "2D")) ~= "3d"
end

if flag4 or not n3D then
return true
end
local currentCamera2 = Workspace.CurrentCamera
local v9 = spilled4.fn11()
local v10 = currentCamera2:ViewportPointToRay(v9.X, v9.Y)
local num2 = (num - v10.Origin):Dot(v10.Direction)
local num3 = MathMax(tonumber(n3D.Depth) or 10, 0)
if num2 <= 0 or num2 > num3 then
return false
end
local v11 = currentCamera2.CFrame:VectorToObjectSpace(num - v10.Origin + v10.Direction * num2)
local num4 = MathMax(tonumber(n3D.Width) or 6, 0)
local fn24 = MathMax
local num5 = fn24(tonumber(n3D.Height) or 6, 0)
return MathAbs(v11.X) <= num4 / 2 and MathAbs(v11.Y) <= num5 / 2
end

GetClosestPlayerToCursor = function(num, arg, arg2, arg3)
local currentCamera2 = Workspace.CurrentCamera
local num2 = spilled4.fn11()
local position = currentCamera2.CFrame.Position
local lookVector = currentCamera2.CFrame.LookVector
local num3 = MathHuge
local v9

for _, player in next, Players:GetPlayers() do
if player ~= localPlayer and PassesConditions(player, arg2) then
local character = player.Character

if character then
local humanoidRootPart = character:FindFirstChild("HumanoidRootPart")

if humanoidRootPart and not (arg3 and not spilled4.fn13(humanoidRootPart.Position, arg3)) then
if num and num < MathHuge and (position - humanoidRootPart.Position).Magnitude > num then
continue
end
local v10, flag3 = currentCamera2:WorldToViewportPoint(humanoidRootPart.Position)

if arg then
local num4 = lookVector:Dot((humanoidRootPart.Position - position).Unit)

if not (num4 <= 0) then
flag3 = flag3 and v10.Z > 0
local magnitude

if flag3 then
magnitude = (Vector2New(v10.X, v10.Y) - num2).Magnitude
else
magnitude = (1 - num4) * 10000
end

if magnitude < num3 then
num3 = magnitude
v9 = player
end
end
elseif flag3 and not (v10.Z <= 0) then
local magnitude = (Vector2New(v10.X, v10.Y) - num2).Magnitude

if magnitude < num3 then
num3 = magnitude
v9 = player
end
end
end
end
end
end

return v9
end

ActivateTool = function()
local character = localPlayer.Character
if not character then
return
end
local tool = character:FindFirstChildOfClass("Tool")
local tool2 = tool and tool:IsDescendantOf(character)

if tool2 then
local name = tool.Name
tool2 = name ~= "[Knife]"
end

if tool2 then
tool:Activate()
end
end

spilled3.fn15 = nil

TriggerShot = function(num, arg, arg2, arg3, num2, num3, arg4)
local unixTimestampMillis = DateTime.now().UnixTimestampMillis

if num * 1000 <= unixTimestampMillis - State.LastTriggerShot then
State.LastTriggerShot = unixTimestampMillis
local vector2 = num3 - num2
local magnitude = vector2.Magnitude
if magnitude <= 0 then
return
end
local n107 = vector2 / magnitude
local v9 = fn().Modifications["Spread Modifications"]
v9 = v9.Enabled and v9 or nil

for i = 1, GetDoubleTapCount(arg3) do
spilled3.fn15(arg, arg2, arg3, num2, n107, arg4, v9)
end
end
end

RunTriggerbot = function()
local triggerbot3 = fn().Triggerbot
if not triggerbot3.Enabled or not State.TriggerState then
return
end
local triggerbot4 = State.Targets.Triggerbot
local character = triggerbot4 and triggerbot4.Character
if not character then
return
end
local character2 = localPlayer.Character
if not character2 then
return
end
local tool = character2:FindFirstChildOfClass("Tool")
local flag3 = not tool

if not flag3 then
local ammo = tool:FindFirstChild("Ammo")
flag3 = not ammo
end

if flag3 or tool.Name == "[Knife]" or not State.CanTriggerbotShoot then
return
end
local humanoid = character2:FindFirstChild("Humanoid")
if not humanoid or humanoid.Health <= 0 then
return
end
local bodyEffects = character2:FindFirstChild("BodyEffects")
if not bodyEffects then
return
end
local ko = bodyEffects:FindFirstChild("K.O")

if ko then
ko = bodyEffects["K.O"].Value
end

if ko then
return
end
local reload3 = bodyEffects:FindFirstChild("Reload")

if reload3 then
local reload4 = bodyEffects.Reload
reload3 = reload4.Value
end

if reload3 or bodyEffects:FindFirstChild("Dead") and bodyEffects.Dead.Value or not PassesConditions(triggerbot4, "Triggerbot") then
return
end
local humanoidRootPart = character2:FindFirstChild("HumanoidRootPart")
local humanoidRootPart2 = character:FindFirstChild("HumanoidRootPart")
if not humanoidRootPart or not humanoidRootPart2 then
return
end
local position = humanoidRootPart.Position
local flag4 = (position - humanoidRootPart2.Position).Magnitude > (triggerbot3["Max Range"] or MathHuge)
if flag4 then
return
end
local handle = tool:FindFirstChild("Handle")
if not handle then
return
end
local name = tool.Name
local range = tool:FindFirstChild("Range")
range = range and range.Value or 200
if triggerbot3["Limit To Weapon Range"] and ((GetMuzzlePosition(tool) or humanoidRootPart.Position) - humanoidRootPart2.Position).Magnitude > range then
return
end
local currentCamera2 = Workspace.CurrentCamera
local y2 = currentCamera2.ViewportSize.Y
local fieldOfView = currentCamera2.FieldOfView
local position2 = humanoidRootPart2.Position
local prediction = triggerbot3.Prediction

if prediction and prediction.Enabled == true then
local deltaVelocity = GetDeltaVelocity(humanoidRootPart2)
local fn24 = Vector3New
local x = deltaVelocity.X
local n107 = x * (prediction.X or 0.13)
local n108 = deltaVelocity.Y * (prediction.Y or 0.13)
local z = deltaVelocity.Z
position2 += fn24(n107, n108, z * (prediction.Z or 0.13))
end

local v9 = triggerbot3["Offscreen Targeting"]
v9 = v9 and v9.Enabled
local v10, v11 = currentCamera2:WorldToViewportPoint(position2)
if not v11 and not v9 then
return
end

if not spilled4.fn13(position2, "Triggerbot") then
return
end
local triggerMode = triggerbot3["Trigger Mode"] or "FOV"
local triggerbot5 = fn().Main.FOV.Triggerbot
local target

if string.lower(tostring(triggerbot5.Options or "2D")) == "3d" or v9 then
target = true
else
if triggerMode == "Player" then
local mouse2 = localPlayer:GetMouse()
target = mouse2.Target
target = target and target:IsDescendantOf(character)
else
local mouseLocation = UserInputService:GetMouseLocation()
local n107 = Vector2New(v10.X, v10.Y) - mouseLocation
local z = v10.Z
if z <= 1 then
return
end
local n108 = humanoidRootPart2.Size.Y * y2 / z * 2 * 80 / fieldOfView
local n109 = (triggerbot5.Width and (triggerbot5.Width[1] or 9e9) or 9e9) * n108
local n110 = (triggerbot5.Height and (triggerbot5.Height[1] or 9e9) or 9e9) * n108
target = not triggerbot5.Visualize.Enabled or MathAbs(n107.X) <= n109 / 2 and MathAbs(n107.Y) <= n110 / 2
end
end

if target then
local muzzlePosition = GetMuzzlePosition(tool) or humanoidRootPart.Position

if not CachedMainEvent then
local mainEvent = ReplicatedStorage:FindFirstChild("MainEvent")
CachedMainEvent = mainEvent
end

if not CachedMainEvent then
return
end
local delay2 = triggerbot3.Delay or 0
local v12 = spilled3.fn9(tool)
TriggerShot(MathMax(delay2, v12), tool, handle, name, muzzlePosition, position2, range)
end
end

SilentTargetLocked = false
UtilityUI = Instance.new("ScreenGui")
spilled5.instance = UtilityUI
spilled5.instance.Name = "ciderui"
UtilityUI.IgnoreGuiInset = true
UtilityUI.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
spilled5.instance2 = UtilityUI
spilled5.instance2.Parent = CoreGui

CreateSquare = function()
local tbl31 = {
_Size = Vector2New(0, 0),
_Position = Vector2New(0, 0),
_Color = Color3.new(1, 1, 1),
_Visible = false,
_Filled = false,
_Thickness = 1,
_Transparency = 1,
}

local frame = Instance.new("Frame")
frame.BorderSizePixel = 0
frame.BackgroundTransparency = 1
frame.BackgroundColor3 = tbl31._Color
frame.Visible = tbl31._Visible
frame.Parent = UtilityUI
local uiStroke = Instance.new("UIStroke")
uiStroke.Thickness = tbl31._Thickness
uiStroke.Enabled = true
uiStroke.LineJoinMode = Enum.LineJoinMode.Miter
uiStroke.Parent = frame
local uiCorner = Instance.new("UICorner")
uiCorner.CornerRadius = UDim.new(0, 0)
uiCorner.Parent = frame

return setmetatable({}, {
__newindex = function(_, text, size)
if text == "Size" then
tbl31._Size = size
frame.Size = UDim2.fromOffset(size.X, size.Y)
elseif text == "Round" then
tbl31._Round = size
size = size and UDim.new(1, 0) or UDim.new(0, 0)
uiCorner.CornerRadius = size
elseif text == "Position" then
tbl31._Position = size
frame.Position = UDim2.fromOffset(size.X, size.Y)
elseif text == "Color" then
tbl31._Color = size
frame.BackgroundColor3 = size
uiStroke.Color = size
elseif text == "Visible" then
tbl31._Visible = size
frame.Visible = size
elseif text == "Filled" then
tbl31._Filled = size
frame.BackgroundTransparency = size and MathClamp(1 - tbl31._Transparency, 0, 1) or 1
uiStroke.Enabled = not size
elseif text == "Thickness" then
tbl31._Thickness = size
uiStroke.Thickness = MathClamp(size, 0.6, 2147483647)
elseif text == "Transparency" then
tbl31._Transparency = size
local transparency = MathClamp(1 - size, 0, 1)
frame.BackgroundTransparency = tbl31._Filled and transparency or 1
uiStroke.Transparency = transparency
end
end,
__index = function(_, text)
if text == "Remove" or text == "Destroy" then
return function()
frame:Destroy()
end
end

if text == "Size" then
return tbl31._Size
end

if text == "Round" then
return tbl31._Round
end

if text == "Position" then
return tbl31._Position
end

if text == "Color" then
return tbl31._Color
end

if text == "Visible" then
return tbl31._Visible
end

if text == "Filled" then
return tbl31._Filled
end

if text == "Thickness" then
return tbl31._Thickness
end

if text == "Transparency" then
return tbl31._Transparency
end
return nil
end,
})
end

CreateLine = function()
local tbl31 = {
_From = Vector2New(0, 0),
_To = Vector2New(0, 0),
_Color = Color3.new(1, 1, 1),
_Visible = false,
_Thickness = 1,
_Transparency = 1,
}

local frame = Instance.new("Frame")
frame.AnchorPoint = Vector2New(0.5, 0.5)
frame.BorderSizePixel = 0
frame.BackgroundColor3 = tbl31._Color
frame.Visible = tbl31._Visible
frame.BackgroundTransparency = 0
frame.Size = UDim2.new()
frame.Parent = UtilityUI

local function fn25()
local vector2 = tbl31._To - tbl31._From
local n107 = (tbl31._To + tbl31._From) / 2
local magnitude = vector2.Magnitude
local rotation = MathDeg(MathAtan2(vector2.Y, vector2.X))
frame.Position = UDim2.fromOffset(n107.X, n107.Y)
frame.Rotation = rotation
frame.Size = UDim2.fromOffset(magnitude, tbl31._Thickness)
end

return setmetatable({}, {
__newindex = function(_, text, from)
if text == "From" then
tbl31._From = from
fn25()
elseif text == "To" then
tbl31._To = from
fn25()
elseif text == "Color" then
tbl31._Color = from
frame.BackgroundColor3 = from
elseif text == "Visible" then
tbl31._Visible = from
frame.Visible = from
else
if text == "Thickness" then
tbl31._Thickness = from
fn25()
elseif text == "Transparency" then
tbl31._Transparency = from
frame.BackgroundTransparency = MathClamp(1 - from, 0, 1)
end
end
end,
__index = function(_, text)
bit32.bxor(nil % 4294967296 - nil % 4294967296 % 1, 3821869371)
local flag3 = text == "Remove"

if not flag3 then
flag3 = text == "Destroy"
end

if flag3 then
local flag4 = bit32.bxor(bit32.bxor(nil % 4294967296 - nil % 4294967296 % 1, 0), 253688716) ~= 265571912

return function()
frame:Destroy()
end
end

if text == "From" then
return tbl31._From
end

if text == "To" then
return tbl31._To
end

if text == "Color" then
return tbl31._Color
end

if text == "Visible" then
return tbl31._Visible
end

if text == "Thickness" then
return tbl31._Thickness
end

if text == "Transparency" then
return tbl31._Transparency
end
return nil
end,
})
end

SilentFOVBox = CreateSquare()
SilentFOVBox.Visible = false
spilled5.v9 = SilentFOVBox
spilled5.v9.Filled = false
SilentFOVBox.Thickness = 1
SilentFOVBox.Transparency = 1
spilled5.fn25 = CreateSquare
TriggerFOVBox = spilled5.fn25()
TriggerFOVBox.Visible = false
spilled5.v10 = TriggerFOVBox
spilled5.v10.Filled = false
TriggerFOVBox.Thickness = 1
TriggerFOVBox.Transparency = 1
spilled5.fn26 = CreateSquare
AimbotFOVBox = spilled5.fn26()
AimbotFOVBox.Visible = false
AimbotFOVBox.Filled = false
AimbotFOVBox.Thickness = 1
spilled5.v11 = AimbotFOVBox
spilled5.v11.Transparency = 1

spilled3.fn27 = function()
local list = {}

for i = 1, 12 do
local gui = CreateLine()
gui.Visible = false
gui.Thickness = 1
gui.Transparency = 1
list[#list + 1] = gui
end

return list
end

local function fn28(arg)
for _, gui in next, arg, nil do
gui.Visible = false
end
end

spilled3.fn24 = function(tbl31, arg, color8)
local n3D = arg and arg["3D"]
local flag3 = not arg
local flag4 = flag3 or not arg.Visualize.Enabled

if not flag4 then
flag4 = string.lower(tostring(arg.Options or "2D")) ~= "3d"
end

if flag4 or not n3D then
fn28(tbl31)
return
end
local currentCamera2 = Workspace.CurrentCamera
local v12 = spilled4.fn11()
local v13 = currentCamera2:ViewportPointToRay(v12.X, v12.Y)
local rightVector = currentCamera2.CFrame.RightVector
local upVector = currentCamera2.CFrame.UpVector
local fn29 = MathMax
local num = fn29(tonumber(n3D.Width) or 6, 0)
local fn30 = MathMax
local num2 = fn30(tonumber(n3D.Height) or 6, 0)
local num3 = MathMax(tonumber(n3D.Depth) or 10, 0)
local fn31 = MathMin
local n107 = v13.Origin + v13.Direction * num3
local list = {}

for _, v14 in ipairs({ v13.Origin + v13.Direction * fn31(MathMax(num, num2, 1), num3), n107 }) do
local n108 = rightVector * num / 2
local n109 = upVector * num2 / 2
list[#list + 1] = v14 - n108 - n109
list[#list + 1] = v14 + n108 - n109
list[#list + 1] = v14 + n108 + n109
list[#list + 1] = v14 - n108 + n109
end

local tbl32 = {}

for i, v14 in ipairs(list) do
local v15, v16 = currentCamera2:WorldToViewportPoint(v14)
if not v16 or v15.Z <= 0 then
fn28(tbl31)
return
end
tbl32[i] = Vector2New(v15.X, v15.Y)
end

local tbl33 = { 6, 7 }

local list2 = {
{ 1, 2 },
{ 2, 3 },
{ 3, 4 },
{ 4, 1 },
{ 5, 6 },
tbl33,
{ 7, 8 },
{ 8, 5 },
{ 1, 5 },
{ 2, 6 },
{ 3, 7 },
{ 4, 8 },
}

for i, v14 in ipairs(list2) do
local gui = tbl31[i]
gui.From = tbl32[v14[1]]
gui.To = tbl32[v14[2]]
gui.Color = color8
gui.Visible = true
end
end

Silent3DFOVBox = spilled3.fn27(480011069, 246964350)
Trigger3DFOVBox = spilled3.fn27(480011069, 426037971)
spilled5.v12 = spilled3.fn27(480011069, 510821440)
Aimbot3DFOVBox = spilled5.v12
spilled5.color8 = Color3.fromRGB
SilentFOVOutColor = spilled5.color8(255, 255, 255)
SilentFOVInColor = Color3.fromRGB(100, 180, 255)
spilled5.color9 = Color3.fromRGB
TriggerFOVOutColor = spilled5.color9(255, 255, 255)
spilled5.color10 = Color3.fromRGB
TriggerFOVInColor = spilled5.color10(100, 180, 255)
AimbotFOVOutColor = Color3.fromRGB(255, 255, 255)
AimbotFOVInColor = Color3.fromRGB(100, 180, 255)
SilentTargetLine = CreateLine()
spilled5.gui = SilentTargetLine
spilled5.gui.Visible = false
SilentTargetLine.Thickness = 0.5
SilentTargetLine.Transparency = 1
SilentTargetLine.Parent = DrawingGui
spilled5.fn29 = CreateLine
OffscreenSilentLine = spilled5.fn29()
OffscreenSilentLine.Visible = false
spilled5.v13 = OffscreenSilentLine
spilled5.v13.Thickness = 0.5
OffscreenSilentLine.Transparency = 1

CreateTextLabel = function()
local tbl31 = {
_Text = "",
_Size = 13,
_Position = Vector2New(0, 0),
_Color = Color3.new(1, 1, 1),
_Visible = false,
_Center = false,
_Outline = true,
_OutlineColor = Color3.new(0, 0, 0),
_Transparency = 1,
_FontFace = nil,
}

local textLabel = Instance.new("TextLabel")
textLabel.AnchorPoint = Vector2New(0.5, 0.5)
textLabel.BorderSizePixel = 0
textLabel.BackgroundTransparency = 1
textLabel.RichText = true
textLabel.Font = Enum.Font.SourceSansBold
textLabel.TextSize = tbl31._Size
textLabel.TextColor3 = tbl31._Color
textLabel.Visible = tbl31._Visible
textLabel.Text = ""
textLabel.Parent = UtilityUI
local uiStroke = Instance.new("UIStroke")
uiStroke.Thickness = 1
uiStroke.Color = tbl31._OutlineColor
uiStroke.Enabled = tbl31._Outline
uiStroke.Parent = textLabel

local function fn30()
local textBounds = textLabel.TextBounds
local n107 = tbl31._Center and 0
local n108

if n107 then
n108 = n107
else
n108 = textBounds.X / 2
end

textLabel.Position = UDim2.fromOffset(tbl31._Position.X + n108, tbl31._Position.Y + textBounds.Y / 2)
end

textLabel:GetPropertyChangedSignal("TextBounds"):Connect(fn30)

return setmetatable({}, {
__newindex = function(_, text, text2)
bit32.bxor(nil % 4294967296 - nil % 4294967296 % 1, 2119665058)

if text == "Text" then
tbl31._Text = text2
textLabel.Text = text2
elseif text == "Size" then
tbl31._Size = text2
textLabel.TextSize = text2
elseif text == "Position" then
tbl31._Position = text2
fn30()
elseif text == "Color" then
tbl31._Color = text2
textLabel.TextColor3 = text2
elseif text == "Visible" then
tbl31._Visible = text2
textLabel.Visible = text2
elseif text == "Center" then
tbl31._Center = text2
fn30()
elseif text == "Outline" then
tbl31._Outline = text2
uiStroke.Enabled = text2
elseif text == "OutlineColor" then
tbl31._OutlineColor = text2
uiStroke.Color = text2
elseif text == "Transparency" then
tbl31._Transparency = text2
local textTransparency = MathClamp(1 - text2, 0, 1)
textLabel.TextTransparency = textTransparency
uiStroke.Transparency = textTransparency
elseif text == "Font" then
textLabel.Font = text2
elseif text == "FontFace" then
tbl31._FontFace = text2
textLabel.FontFace = text2
elseif text == "StrokeThickness" then
uiStroke.Thickness = text2
elseif text == "StrokeTransparency" then
uiStroke.Transparency = text2
end
end,
__index = function(_, text)
if text == "TextBounds" then
return textLabel.TextBounds
end

if text == "Label" then
return textLabel
end

if text == "Stroke" then
return uiStroke
end
local flag3 = text == "Remove"
if flag3 or text == "Destroy" then
return function()
textLabel:Destroy()
end
end

if text == "Text" then
return tbl31._Text
end

if text == "Size" then
return tbl31._Size
end

if text == "Position" then
return tbl31._Position
end

if text == "Color" then
return tbl31._Color
end

if text == "FontFace" then
return tbl31._FontFace
end

if text == "Visible" then
return tbl31._Visible
end

if text == "Center" then
return tbl31._Center
end

if text == "Outline" then
return tbl31._Outline
end

if text == "Transparency" then
return tbl31._Transparency
end
return nil
end,
})
end

NameESPDrawings = {}
HealthBarDrawings = {}
HealthBarValueCache = {}

local function fn30(player)
local instance3 = player and player.Character
instance3 = instance3 and instance3:FindFirstChild("BodyEffects")

if instance3 then
local v14 = instance3:FindFirstChild("Armor")

if not v14 then
v14 = instance3:FindFirstChild("Armour")
end

instance3 = v14 or instance3:FindFirstChild("Defense")
end

if instance3 and tonumber(instance3.Value) then
return tonumber(instance3.Value), true
end
player = player and player:FindFirstChild("leaderstats")
local armor = player and (player:FindFirstChild("Armor") or player:FindFirstChild("Armour") or player:FindFirstChild("Defense") or player:FindFirstChild("Vest"))
local armor2

if armor then
armor2 = tonumber(armor.Value)
else
armor2 = armor
end

if armor2 then
return tonumber(armor.Value), true
end
return 0, false
end

GetHealthBarArmor = fn30

GetStableHealthBarValues = function(player, humanoid)
local zeroSince = Clock()
local humanoid2 = HealthBarValueCache[player]
local flag3 = not humanoid2

if not flag3 then
flag3 = humanoid2.Character ~= player.Character
end

if flag3 then
humanoid2 = { Character = player.Character, Health = tonumber(humanoid.Health) or 0 }
humanoid2.MaxHealth = tonumber(humanoid.MaxHealth) or 100
humanoid2.Armor = 0
humanoid2.ZeroSince = nil
humanoid2.ArmorMissingSince = nil
HealthBarValueCache[player] = humanoid2
end

local maxHealth = tonumber(humanoid.MaxHealth)

if maxHealth and maxHealth > 0 and maxHealth == maxHealth then
humanoid2.MaxHealth = maxHealth
end

local maxHealth2 = humanoid2.MaxHealth > 0

if maxHealth2 then
maxHealth2 = humanoid2.MaxHealth
end

maxHealth2 = maxHealth2 or 100
local num = tonumber(humanoid.Health)
local v14 = EnumDead
local flag4 = humanoid:GetState() == v14 or not humanoid.Parent

if num and num == num and num > 0 then
humanoid2.Health = MathClamp(num, 0, maxHealth2)
humanoid2.ZeroSince = nil
elseif flag4 then
humanoid2.Health = 0
humanoid2.ZeroSince = zeroSince
else
humanoid2.ZeroSince = nil
end

local healthBarArmor, v15 = GetHealthBarArmor(player)

if v15 then
humanoid2.Armor = MathMax(tonumber(healthBarArmor) or 0, 0)
humanoid2.ArmorMissingSince = nil
else
humanoid2.ArmorMissingSince = humanoid2.ArmorMissingSince or zeroSince

if zeroSince - humanoid2.ArmorMissingSince >= 0.3 then
humanoid2.Armor = 0
end
end

return humanoid2.Health, maxHealth2, humanoid2.Armor, flag4
end

RemoveHealthBarSet = function(arg)
if not arg then
return
end

for _, instance3 in next, arg, nil do
pcall(function()
instance3:Remove()
end)
end
end

HideHealthBarSet = function(arg)
if not arg then
return
end

for _, gui2 in next, arg, nil do
gui2.Visible = false
end
end

Cleanup = function()
fn5(State)

for i = #_Conns, 1, -1 do
local connection = _Conns[i]
_Conns[i] = nil

if connection and connection.Connected then
pcall(function()
connection:Disconnect()
end)
end
end

local function fn31()
RunService:UnbindFromRenderStep("ciderrage")
end

pcall(fn31)

if UtilityUI and UtilityUI.Parent then
pcall(function()
UtilityUI:Destroy()
end)
end

for _, instance3 in next, NameESPDrawings, nil do
pcall(function()
instance3:Remove()
end)
end

for k in next, NameESPDrawings, nil do
NameESPDrawings[k] = nil
end

for _, v14 in next, HealthBarDrawings, nil do
RemoveHealthBarSet(v14)
end

for k in next, HealthBarDrawings, nil do
HealthBarDrawings[k] = nil
end

for k in next, HealthBarValueCache, nil do
HealthBarValueCache[k] = nil
end
end

spilled5.ciderccCleanup = Cleanup
getgenv().cidercc_cleanup = spilled5.ciderccCleanup

CleanNameESP = function()
for k, instance3 in next, NameESPDrawings, nil do
if not k.Parent then
instance3:Remove()
NameESPDrawings[k] = nil
end
end

for k, v14 in next, HealthBarDrawings, nil do
local flag3 = not k.Parent

if flag3 then
RemoveHealthBarSet(v14)
HealthBarDrawings[k] = nil
HealthBarValueCache[k] = nil
end
end
end

spilled5.fn31 = TrackConn
spilled5.playerRemoving = Players.PlayerRemoving

spilled5.fn31(spilled5.playerRemoving:Connect(function(arg)
if State.Future.LastTarget == arg then
State.Future.LastTarget = nil
State.Future.LastWeaponClass = nil
local future2 = State.Future
future2.CurrentValues = nil
end

local instance3 = NameESPDrawings[arg]

if instance3 then
instance3:Remove()
NameESPDrawings[arg] = nil
end

local v14 = HealthBarDrawings[arg]

if v14 then
RemoveHealthBarSet(v14)
HealthBarDrawings[arg] = nil
end

HealthBarValueCache[arg] = nil
end))

PanelTitle = CreateTextLabel()
PanelTitle.Visible = false
PanelTitle.Size = 18
PanelTitle.Outline = true
PanelTitle.Center = true

spilled5.n107 = bit32.band(t10868_4745_1[1], 65535)
spilled5.n108 = bit32.rshift(t10868_4745_1[1], 16)
PanelTitle.Font = Enum.Font.GothamMedium
spilled2.label = PanelTitle
spilled2.font = Font.new
spilled5.semiBold = Enum.FontWeight.SemiBold
spilled5.fontStyle = Enum.FontStyle
spilled2.label.FontFace = spilled2.font("rbxasset://fonts/families/GothamSSm.json", spilled5.semiBold, spilled5.fontStyle.Normal)
PanelTitle.StrokeThickness = 0.7
spilled5.v14 = PanelTitle
spilled5.v14.StrokeTransparency = 0
PanelLabels = {}

for i = 1, 14 do
local label2 = CreateTextLabel()
label2.Visible = false
label2.Size = 12
label2.Outline = true
label2.Center = true
label2.Font = Enum.Font.GothamMedium
spilled5.font2__2 = Font.new
spilled5.semiBold2 = Enum.FontWeight.SemiBold
spilled5.fontStyle2 = Enum.FontStyle
label2.FontFace = spilled5.font2__2("rbxasset://fonts/families/GothamSSm.json", spilled5.semiBold2, spilled5.fontStyle2.Normal)
label2.StrokeThickness = 0.7
label2.StrokeTransparency = 0
PanelLabels[i] = label2
end

BrandHealthBarObject = nil
BrandHealthBarScanAt = 0

GetBrandHealthBarAnchor = function(arg)
local gui2 = BrandHealthBarObject

if gui2 and gui2.Parent and gui2.Visible then
local absoluteSize = gui2.AbsoluteSize
local absolutePosition = gui2.AbsolutePosition
if absoluteSize.X > 40 and absoluteSize.Y > 0 then
return absolutePosition.X + absoluteSize.X / 2, arg.Y - 100
end
end

local num = Clock()
if num - BrandHealthBarScanAt < 0.75 then
return arg.X * 0.625, arg.Y - 100
end
BrandHealthBarScanAt = num
local playerGui = localPlayer:FindFirstChildOfClass("PlayerGui")
local n109 = -MathHuge
local gui3

if playerGui then
local descendants, v15 = playerGui:GetDescendants()
gui3 = nil

for _, label2 in next, descendants, v15 do
if not (not label2:IsA("GuiObject") or not label2.Visible) then
local text = string.lower(label2.Name)
local isTextLabel = label2:IsA("TextLabel") or label2:IsA("TextButton")
local str2 = ""

if isTextLabel then
str2 = string.lower(label2.Text or "")
end

if text == "hp" or string.find(text, "health", 1, true) or str2 == "health" or str2 == "hp" then
local absoluteSize = label2.AbsoluteSize
local absolutePosition = label2.AbsolutePosition

if not (absoluteSize.X < 40 or absoluteSize.Y <= 0 or absolutePosition.Y < arg.Y * 0.55) then
local n110 = absolutePosition.Y + absoluteSize.X

if text == "hp" or text == "health" then
n110 += 500
end

if n109 < n110 then
n109 = n110
gui3 = label2
end
end
end
end
end
end

BrandHealthBarObject = gui3
if gui3 then
return gui3.AbsolutePosition.X + gui3.AbsoluteSize.X / 2, arg.Y - 100
end
local n110 = arg.X * 0.625
return n110, arg.Y - 100
end

TriggerTargetLocked = false
AimbotTargetLocked = false
AntiFutureVisDot = CreateSquare()
spilled5.n109 = bit32.band(t2766_4890_1[1], 65535)
spilled5.n110 = bit32.rshift(t2766_4890_1[1], 16)
AntiFutureVisDot.Visible = false
AntiFutureVisDot.Color = Color3.fromRGB(255, 80, 80)
AntiFutureVisDot.Filled = true
AntiFutureVisDot.Size = Vector2New(8, 8)
AntiFutureVisLabel = CreateTextLabel()
AntiFutureVisLabel.Visible = false
AntiFutureVisLabel.Size = 11
spilled5.v15 = AntiFutureVisLabel
spilled5.v15.Outline = true
AntiFutureVisLabel.Center = true
AntiFutureVisLabel.Font = Enum.Font.SourceSansBold
spilled5.label2 = AntiFutureVisLabel
spilled5.font2 = Font.new("rbxasset://fonts/families/LegacyArial.json", Enum.FontWeight.Bold, Enum.FontStyle.Normal)
spilled5.label2.FontFace = spilled5.font2

TrackConn(UserInputService.InputBegan:Connect(function(input, gameProcessed)
if not gameProcessed or input.UserInputType == Enum.UserInputType.MouseButton2 then
local userInputType = input.UserInputType

if userInputType == Enum.UserInputType.MouseButton2 then
spilled3.flag2 = true
end
end
end))

TrackConn(UserInputService.InputEnded:Connect(function(input)
if input.UserInputType == Enum.UserInputType.MouseButton2 then
spilled3.flag2 = false
end
end))

local function fn32(input, tableValue)
if type(tableValue) ~= "table" then
return false
end
local key = tableValue.Key
if key == nil then
return false
end
local str2 = Tostring(key):lower()

if Tostring(tableValue.Mode or ""):lower() == "mouse" or str2:sub(1, 5) == "mouse" or str2:find("mousebutton", 1, true) ~= nil then
local str3 = ({
mouse1 = "mousebutton1",
mouse2 = "mousebutton2",
mouse3 = "mousebutton3",
leftmouse = "mousebutton1",
rightmouse = "mousebutton2",
middlemouse = "mousebutton3",
})[str2] or str2

local match = Tostring(input.UserInputType):match("([^%.]+)$")
return match ~= nil and match:lower() == str3
end

local match = Tostring(input.KeyCode):match("([^%.]+)$")
return match ~= nil and match:lower() == str2
end

spilled5.fn33 = TrackConn

spilled5.fn33(UserInputService.InputBegan:Connect(function(input, gameProcessed)
local silentAim = fn()["Silent Aim"]
local triggerbot3 = fn().Triggerbot
local bind = triggerbot3.Bind

if fn32(input, bind) then
local fn34 = Tostring
local str2 = fn34(bind.Type or "Hold"):lower()

if str2 == "toggle" then
State.TriggerState = not State.TriggerState
elseif str2 == "hold" then
State.TriggerState = true
end
end

if gameProcessed then
return
end
local typing = fn().Main.Checks["Silent Aim"].Typing
local bor = bit32.bor
local n111 = bit32.bxor(87176071, 0)
bor(3100461996, n111)
if typing and IsTyping() then
return
end
local enabled = silentAim.Enabled

if enabled then
local main2 = fn().Main
enabled = main2["Silent Aim"].Selection == "Target"
end

if enabled then
local target = fn().Main.Binds and fn().Main.Binds.Target

if target then
local flag3 = false

Pcall(function()
if input.KeyCode == Enum.KeyCode[target:upper()] then
flag3 = true
end
end)

if not flag3 then
Pcall(function()
if input.UserInputType == Enum.UserInputType[target] then
flag3 = true
end
end)
end

if flag3 then
local flag4 = not SilentTargetLocked
SilentTargetLocked = flag4

if SilentTargetLocked then
local offscreenTargeting = fn()["Silent Aim"]["Offscreen Targeting"]
local targets = State.Targets
local fn34 = GetClosestPlayerToCursor
local v16 = fn()
targets.Silent = fn34(v16["Silent Aim"]["Max Range"], offscreenTargeting and offscreenTargeting.Enabled, "Targeting", "Silent Aim")
else
State.Targets.Silent = nil
end
end
end
end

if triggerbot3.Enabled and fn().Main.Triggerbot.Selection == "Target" then
local target = fn().Main.Binds and fn().Main.Binds.Target

if target then
local flag3 = false

Pcall(function()
if input.KeyCode == Enum.KeyCode[target:upper()] then
flag3 = true
end
end)

if not flag3 then
local fn34 = Pcall

local function fn35()
if input.UserInputType == Enum.UserInputType[target] then
flag3 = true
end
end

fn34(fn35)
end

if flag3 then
TriggerTargetLocked = not TriggerTargetLocked

if TriggerTargetLocked then
local offscreenTargeting = fn().Triggerbot["Offscreen Targeting"]
local targets = State.Targets
local fn34 = GetClosestPlayerToCursor
local triggerbot4 = fn().Triggerbot
targets.Triggerbot = fn34(triggerbot4["Max Range"], offscreenTargeting and offscreenTargeting.Enabled, "Targeting", "Triggerbot")
else
State.Targets.Triggerbot = nil
end
end
end
end

local v16 = fn()
local aimbot3 = v16.Main.Binds and fn().Main.Binds.Aimbot

if aimbot3 then
local flag3 = false

Pcall(function()
if input.KeyCode == Enum.KeyCode[aimbot3:upper()] then
flag3 = true
end
end)

if not flag3 then
Pcall(function()
if input.UserInputType == Enum.UserInputType[aimbot3] then
flag3 = true
end
end)
end

if flag3 then
local v17 = fn()
local mode = v17.Aimbot.Mode

if not mode then
mode = "Toggle"
end

if mode == "Hold" then
AimbotTargetLocked = true
State.Targets.Aimbot = GetClosestPlayerToCursor(fn().Aimbot["Max Range"], nil, "Targeting", "Aimbot")
else
AimbotTargetLocked = not AimbotTargetLocked

if AimbotTargetLocked then
local targets = State.Targets
local fn34 = GetClosestPlayerToCursor
local aimbot4 = fn().Aimbot
local maxRange = aimbot4["Max Range"]
targets.Aimbot = fn34(maxRange, nil, "Targeting", "Aimbot")
else
State.Targets.Aimbot = nil
end
end
end
end

local walkSpeed = fn().Main.Binds and fn().Main.Binds["Walk Speed"]

if walkSpeed then
local flag3 = false

Pcall(function()
if input.KeyCode == Enum.KeyCode[walkSpeed:upper()] then
flag3 = true
end
end)

if flag3 then
State.SpeedModificationsActive = not State.SpeedModificationsActive

if not State.SpeedModificationsActive then
fn5(State)
end
end
end

local jumpPower = fn().Main.Binds and fn().Main.Binds["Jump Power"]

if jumpPower then
local flag3 = false

Pcall(function()
if input.KeyCode == Enum.KeyCode[jumpPower:upper()] then
flag3 = true
end
end)

if flag3 then
State.JumpModificationsActive = not State.JumpModificationsActive
end
end

local doubleTap = fn().Modifications["Double Tap"]
local v17 = fn()
error("The Forest Deobfuscator ErrorID - contact MrHavoc on Discord: f6e61c59ee")
end))

TrackConn(UserInputService.InputEnded:Connect(function(input)
if fn().Aimbot.Mode == "Hold" then
local aimbot3 = fn().Main.Binds and fn().Main.Binds.Aimbot

if aimbot3 then
local flag3 = false

Pcall(function()
if input.KeyCode == Enum.KeyCode[aimbot3:upper()] then
flag3 = true
end
end)

if not flag3 then
Pcall(function()
if input.UserInputType == Enum.UserInputType[aimbot3] then
flag3 = true
end
end)
end

if flag3 then
AimbotTargetLocked = false
State.Targets.Aimbot = nil
end
end
end

local bind = fn().Triggerbot.Bind
local bind2

if bind then
local fn34 = Tostring
local str2 = fn34(bind.Type or "Hold"):lower()
bind2 = str2 == "hold"
else
bind2 = bind
end

if bind2 and fn32(input, bind) then
State.TriggerState = false
end

if input.KeyCode == Enum.KeyCode.LeftControl then
State.CanTriggerbotShoot = true
end
end))

TrackConn(RunService.Heartbeat:Connect(function()
cider2 = shared.Cider or cider2
local fn34 = UpdatePositionCache
fn34()
CachedIgnored = Workspace:FindFirstChild("Ignored")
CachedBush = Workspace:FindFirstChild("Bush")
end))

TrackConn(RunService.Heartbeat:Connect(function()
local panicGround = fn()["Panic Ground"]
local auto = panicGround and panicGround.Auto
if not panicGround or not panicGround.Enabled or not auto or not auto.Enabled then
State.PanicGround.AutoTriggered = false
return
end
local humanoid = localPlayer.Character
humanoid = humanoid and humanoid:FindFirstChildOfClass("Humanoid")
if not humanoid or humanoid.Health <= 0 then
State.PanicGround.AutoTriggered = false
return
end

if humanoid.Health <= (auto["Health Amount"] or 25) then
if not State.PanicGround.AutoTriggered then
State.PanicGround.AutoTriggered = true
RunPanicGround()
end
else
State.PanicGround.AutoTriggered = false
end
end))

TrackConn(RunService.PreRender:Connect(function()
local silentAim = fn()["Silent Aim"]
local triggerbot3 = fn().Triggerbot
local aimbot3 = fn().Aimbot
local currentCamera2 = Workspace.CurrentCamera
local n111 = 134314783
local y2 = currentCamera2.ViewportSize.Y
local fieldOfView = currentCamera2.FieldOfView
local from = spilled4.fn11()
local enabled = silentAim["Offscreen Targeting"] and silentAim["Offscreen Targeting"].Enabled
local enabled2 = triggerbot3["Offscreen Targeting"] and triggerbot3["Offscreen Targeting"].Enabled
local closestPlayerToCursor = GetClosestPlayerToCursor(nil, nil, "Automatic")

if silentAim.Enabled and fn().Main["Silent Aim"].Selection == "Automatic" then
State.Targets.Silent = GetClosestPlayerToCursor(silentAim["Max Range"], enabled, "Automatic", "Silent Aim")
end

local enabled3 = triggerbot3.Enabled

if enabled3 then
local main2 = fn().Main
enabled3 = main2.Triggerbot.Selection == "Automatic"
end

if enabled3 then
local targets = State.Targets
local fn34 = GetClosestPlayerToCursor
local maxRange = triggerbot3["Max Range"]
targets.Triggerbot = fn34(maxRange, enabled2, "Automatic", "Triggerbot")
end

local silent = State.Targets.Silent
local silent2 = fn().Main.FOV.Silent
local lower = string.lower
local flag3 = lower(tostring(silent2.Options or "2D")) == "3d"
local v16 = Silent3DFOVBox
local visualize = silent2.Visualize
spilled3.fn24(v16, silent2, visualize.Color or SilentFOVOutColor)
local enabled4 = not silent

if enabled4 then
enabled4 = silent2.Visualize.Enabled
n111 = bit32.bxor(bit32.bxor(n111, 328813655), 328813655)
end

local player

if enabled4 then
player = closestPlayerToCursor
else
player = silent
end

local x = currentCamera2.ViewportSize.X

if not flag3 and silent2.Visualize.Enabled and player then
local instance3 = player.Character
instance3 = instance3 and instance3:FindFirstChild("HumanoidRootPart")
local instance4

if instance3 then
instance4 = IsVisible(instance3.Position, player)
local n112 = bit32.band(n111, 4294967295)
local n113 = bit32.band(n112, 65535)
local n114 = bit32.band(30843 * n113 + bit32.lshift(bit32.band(30843 * bit32.rshift(n112, 16) + 34237 * n113, 65535), 16), 4294967295)
local n115 = n114 % 4294967296 - n114 % 4294967296 % 1 + 661350164
local n116 = bit32.band(bit32.bor(n111, 173804284), 4294967295)
local n117 = bit32.band(n116, 65535)
local n118 = bit32.band(3850 * n117 + bit32.lshift(bit32.band(3850 * bit32.rshift(n116, 16) + 62597 * n117, 65535), 16), 4294967295)
local n119 = n118 % 4294967296 - n118 % 4294967296 % 1
local n120 = bit32.band(bit32.bxor(n111, 173804284), 4294967295)
local n121 = bit32.band(n120, 65535)
local n122 = bit32.band(30844 * n121 + bit32.lshift(bit32.band(30844 * bit32.rshift(n120, 16) + 34237 * n121, 65535), 16), 4294967295)
local n123 = n115 + n119 + n122 % 4294967296 - n122 % 4294967296 % 1
n111 = bit32.bxor(n123 % 4294967296 - n123 % 4294967296 % 1, 173804284)
else
instance4 = instance3
end

if instance4 then
local v17, v18 = currentCamera2:WorldToViewportPoint(instance3.Position)

if v18 and v17.Z > 1 then
local n112 = instance3.Size.Y * y2 / v17.Z * 2 * 80 / fieldOfView
local width = silent2.Width

if width then
local width2 = silent2.Width
width = width2[1] or 150
end

width = width or 150
local n113 = silent2.Height and (silent2.Height[1] or 150) or 150
local fn34 = MathMin
local num = fn34(width * n112, x * 2)
local num2 = MathMin(n113 * n112, y2 * 2)
SilentFOVBox.Round = false
local v19 = SilentFOVBox
local fn35 = Vector2New
local v20 = MathFloor(num + 0.5)
local fn36 = MathFloor
v19.Size = fn35(v20, fn36(num2 + 0.5))
local v21 = SilentFOVBox
local fn37 = Vector2New
local fn38 = MathFloor
local n114 = bit32.bxor(n111, 131709248)
v21.Position = fn37(fn38(v17.X - num / 2 + 0.5), MathFloor(v17.Y - num2 / 2 + 0.5))
local n115 = Vector2New(v17.X, v17.Y) - from
local color11 = MathAbs(n115.X) <= num / 2 and MathAbs(n115.Y) <= num2 / 2
local v22 = SilentFOVBox

if color11 then
color11 = SilentFOVInColor
end

v22.Color = color11 or SilentFOVOutColor
SilentFOVBox.Visible = silent2.Visualize.Enabled
n111 = bit32.bxor(bit32.bxor(n114, 9348756), 123150292)
else
SilentFOVBox.Visible = false
end
else
SilentFOVBox.Visible = false
end
else
SilentFOVBox.Visible = false
end

local targetTracer = silentAim["Target Tracer"]
local v17 = silentAim["Offscreen Targeting"]
v17 = v17 and v17.Enabled

if targetTracer and targetTracer.Enabled and silent then
local character = silent.Character
local head = character and character:FindFirstChild("Head")

if head then
local v18, flag4 = currentCamera2:WorldToViewportPoint(head.Position)
local thickness = targetTracer.Thickness or 0.5

if flag4 then
flag4 = v18.Z > 0
end

if flag4 then
SilentTargetLine.From = Vector2New(from.X, from.Y)
SilentTargetLine.To = Vector2New(v18.X, v18.Y)
local v19 = SilentTargetLine
local color11 = targetTracer.Color

if not color11 then
local color12 = Color3.fromRGB
color11 = color12(255, 255, 255)
end

v19.Color = color11
SilentTargetLine.Thickness = thickness
SilentTargetLine.Visible = true
OffscreenSilentLine.Visible = false
n111 = bit32.bxor(bit32.bxor(n111, 218640222), 218640222)
elseif v17 then
local unit = ((character:FindFirstChild("HumanoidRootPart") or head).Position - currentCamera2.CFrame.Position).Unit
local upVector = currentCamera2.CFrame.UpVector
local unit2 = Vector2New(unit:Dot(currentCamera2.CFrame.RightVector), -unit:Dot(upVector)).Unit
local fn34 = MathMin
local fn35 = MathAbs
local n112 = unit2.X + 0.0001
local n113 = (x / 2 - 10) / fn35(n112)
local fn36 = MathAbs
local y3 = unit2.Y
local num = fn34(n113, (y2 / 2 - 10) / fn36(y3 + 0.0001))
local to = Vector2New(x / 2, y2 / 2) + unit2 * num
SilentTargetLine.Visible = false
local v19 = OffscreenSilentLine
v19.From = from
OffscreenSilentLine.To = to
local v20 = OffscreenSilentLine
local n114 = bit32.bxor(n111, 62870135)
v20.Color = targetTracer.Color or Color3.fromRGB(255, 255, 255)
OffscreenSilentLine.Thickness = thickness
OffscreenSilentLine.Visible = true
n111 = bit32.bxor(n114, 62870135)
else
SilentTargetLine.Visible = false
OffscreenSilentLine.Visible = false
end
else
SilentTargetLine.Visible = false
OffscreenSilentLine.Visible = false
end
else
SilentTargetLine.Visible = false
OffscreenSilentLine.Visible = false
end

local player2 = State.Targets.Triggerbot
local triggerbot4 = fn().Main.FOV.Triggerbot
local flag4 = string.lower(tostring(triggerbot4.Options or "2D")) == "3d"
local v18 = Trigger3DFOVBox
spilled3.fn24(v18, triggerbot4, triggerbot4.Visualize.Color or TriggerFOVOutColor)

if not player2 and triggerbot4.Visualize.Enabled then
player2 = closestPlayerToCursor
end

if not flag4 and triggerbot4.Visualize.Enabled and player2 then
local instance3 = player2.Character
instance3 = instance3 and instance3:FindFirstChild("HumanoidRootPart")
local instance4

if instance3 then
local fn34 = IsVisible
local n112 = bit32.bxor(n111, 135374830)
instance4 = fn34(instance3.Position, player2)
n111 = bit32.bxor(n112, 135374830)
else
instance4 = instance3
end

if instance4 then
local v19, v20 = currentCamera2:WorldToViewportPoint(instance3.Position)

if v20 and v19.Z > 1 then
local n112 = instance3.Size.Y * y2 / v19.Z * 2 * 80 / fieldOfView
local n113 = triggerbot4.Width and (triggerbot4.Width[1] or 9e9) or 9e9
local height = triggerbot4.Height
local n114 = height and (triggerbot4.Height[1] or 9e9) or 9e9
local fn34 = MathMin
local num = fn34(n113 * n112, x * 2)
local num2 = MathMin(n114 * n112, y2 * 2)
TriggerFOVBox.Round = false
local fn35 = MathFloor
TriggerFOVBox.Size = Vector2New(MathFloor(num + 0.5), fn35(num2 + 0.5))
local v21 = TriggerFOVBox
local fn36 = Vector2New
local v22 = MathFloor(v19.X - num / 2 + 0.5)
local fn37 = MathFloor
local y3 = v19.Y
local n115 = bit32.bxor(n111, 270799091)
v21.Position = fn36(v22, fn37(y3 - num2 / 2 + 0.5))
local n116 = Vector2New(v19.X, v19.Y) - from
local num3 = MathAbs(n116.X)
local n117 = num / 2
local flag5 = num3 <= n117
local n118 = bit32.bxor(n115, 519067290)
TriggerFOVBox.Color = flag5 and MathAbs(n116.Y) <= num2 / 2 and TriggerFOVInColor or TriggerFOVOutColor
TriggerFOVBox.Visible = triggerbot4.Visualize.Enabled
n111 = bit32.bxor(n118, 248792681)
else
TriggerFOVBox.Visible = false
end
else
TriggerFOVBox.Visible = false
end
else
TriggerFOVBox.Visible = false
end

local aimbot4 = State.Targets.Aimbot
local aimbot5 = fn().Main.FOV.Aimbot
local flag5 = string.lower(tostring(aimbot5.Options or "2D")) == "3d"
spilled3.fn24(Aimbot3DFOVBox, aimbot5, aimbot5.Visualize.Color or AimbotFOVOutColor)

if not (not aimbot4 and aimbot5.Visualize.Enabled) then
closestPlayerToCursor = aimbot4
end

if not flag5 and aimbot5.Visualize.Enabled and closestPlayerToCursor then
local instance3 = closestPlayerToCursor.Character
instance3 = instance3 and instance3:FindFirstChild("HumanoidRootPart")
local instance4

if instance3 then
local fn34 = IsVisible
local position = instance3.Position
instance4 = fn34(position, closestPlayerToCursor)
else
instance4 = instance3
end

if instance4 then
local v19, v20 = currentCamera2:WorldToViewportPoint(instance3.Position)
local flag6

if v20 then
local z = v19.Z
n111 = bit32.bxor(bit32.bxor(n111, 78020801), 78020801)
flag6 = z > 1
else
flag6 = v20
end

if flag6 then
local n112 = instance3.Size.Y * y2
local z = v19.Z
local n113 = n112 / z * 2 * 80 / fieldOfView
local width = aimbot5.Width
local n114 = width and (aimbot5.Width[1] or 9e9) or 9e9
local height = aimbot5.Height
local height2

if height then
local v21 = aimbot5.Height[1]
height2 = v21 or 9e9
else
height2 = height
end

local height3 = height2 or 9e9
local num = MathMin(n114 * n113, x * 2)
local num2 = MathMin(height3 * n113, y2 * 2)
AimbotFOVBox.Round = false
local fn34 = MathFloor
AimbotFOVBox.Size = Vector2New(MathFloor(num + 0.5), fn34(num2 + 0.5))
local v21 = AimbotFOVBox
local fn35 = Vector2New
local fn36 = MathFloor
local n115 = v19.X - num / 2
local n116 = bit32.band(n111, 4294967295)
local n117 = bit32.band(n116, 65535)
local n118 = bit32.band(39616 * n117 + bit32.lshift(bit32.band(39616 * bit32.rshift(n116, 16) + 6689 * n117, 65535), 16), 4294967295)
local n119 = n118 % 4294967296 - n118 % 4294967296 % 1 + 3119841600
local n120 = bit32.band(bit32.bor(n111, 353323855), 4294967295)
local n121 = bit32.band(n120, 65535)
local n122 = bit32.band(25921 * n121 + bit32.lshift(bit32.band(25921 * bit32.rshift(n120, 16) + 58846 * n121, 65535), 16), 4294967295)
local n123 = n122 % 4294967296 - n122 % 4294967296 % 1
local n124 = bit32.band(bit32.band(n111, 353323855), 4294967295)
local n125 = bit32.band(n124, 65535)
local n126 = bit32.band(25919 * n125 + bit32.lshift(bit32.band(25919 * bit32.rshift(n124, 16) + 58846 * n125, 65535), 16), 4294967295)
local n127 = n119 + n123 + n126 % 4294967296 - n126 % 4294967296 % 1
local n128 = n127 % 4294967296 - n127 % 4294967296 % 1
local fn37 = MathFloor
local n129 = v19.Y - num2 / 2 + 0.5
v21.Position = fn35(fn36(n115 + 0.5), fn37(n129))
local n130 = Vector2New(v19.X, v19.Y) - from
local num3 = MathAbs(n130.X)
local flag7 = num3 <= num / 2
local flag8

if flag7 then
local num4 = MathAbs(n130.Y)
flag8 = num4 <= num2 / 2
else
flag8 = flag7
end

AimbotFOVBox.Color = flag8 and AimbotFOVInColor or AimbotFOVOutColor
AimbotFOVBox.Visible = aimbot5.Visualize.Enabled
n111 = bit32.bxor(n128, 353323855)
else
AimbotFOVBox.Visible = false
end
else
AimbotFOVBox.Visible = false
end
else
AimbotFOVBox.Visible = false
end

local nameEsp = fn()["Name ESP"]

if nameEsp.Enabled then
local color11 = nameEsp.Color or Color3.fromRGB(180, 180, 180)
local v19 = nameEsp["Target Color"]

if not v19 then
local color12 = Color3.fromRGB
local n112 = bit32.band(n111, 4294967295)
local n113 = bit32.band(n112, 65535)
local n114 = bit32.band(377 * n113 + bit32.lshift(bit32.band(377 * bit32.rshift(n112, 16) + 5009 * n113, 65535), 16), 4294967295)
local n115 = n114 % 4294967296 - n114 % 4294967296 % 1
local n116 = bit32.band(bit32.bor(n111, 57233876), 4294967295)
local n117 = bit32.band(n116, 65535)
local n118 = bit32.band(65160 * n117 + bit32.lshift(bit32.band(65160 * bit32.rshift(n116, 16) + 60526 * n117, 65535), 16), 4294967295)
local n119 = n118 % 4294967296 - n118 % 4294967296 % 1
local n120 = bit32.band(bit32.band(n111, 57233876), 4294967295)
local n121 = bit32.band(n120, 65535)
local n122 = bit32.band(65158 * n121 + bit32.lshift(bit32.band(65158 * bit32.rshift(n120, 16) + 60526 * n121, 65535), 16), 4294967295)
local n123 = n115 + 455967028 + n119 + n122 % 4294967296 - n122 % 4294967296 % 1
local n124 = n123 % 4294967296 - n123 % 4294967296 % 1
v19 = color12(100, 180, 255)
n111 = bit32.bxor(n124, 57233876)
end

local textSize = nameEsp["Text Size"] or 13
local flag6 = silentAim.Enabled and fn().Main["Silent Aim"].Selection == "Target"

for _, player3 in next, Players:GetPlayers() do
if player3 ~= localPlayer then
local character = player3.Character

if not character then
if NameESPDrawings[player3] then
local gui2 = NameESPDrawings[player3]
local n112 = bit32.bxor(n111 % 4294967296 - n111 % 4294967296 % 1, 403873612)
gui2.Visible = false
n111 = bit32.bxor(n112, 403873612)
end
else
local humanoidRootPart = character:FindFirstChild("HumanoidRootPart")

if not humanoidRootPart then
if NameESPDrawings[player3] then
NameESPDrawings[player3].Visible = false
end
else
local v20, v21 = currentCamera2:WorldToViewportPoint(humanoidRootPart.Position - Vector3New(0, 3, 0))

if not v21 then
if NameESPDrawings[player3] then
NameESPDrawings[player3].Visible = false
end
else
if not NameESPDrawings[player3] then
local v22 = CreateTextLabel()
v22.Outline = true
v22.Center = true
NameESPDrawings[player3] = v22
end

local label3 = NameESPDrawings[player3]
local flag7 = player3 == State.Targets.Silent or player3 == State.Targets.Aimbot

if not flag7 then
flag7 = not flag6

if flag7 then
flag7 = player3 == State.Targets.Triggerbot
n111 = bit32.bxor(bit32.bxor(n111 % 4294967296 - n111 % 4294967296 % 1, 322445269), 322445269)
end
end

label3.Text = player3.DisplayName
label3.Size = textSize
label3.Color = flag7 and v19 or color11
local fn34 = MathFloor
local n112 = v20.Y + 0.5
label3.Position = Vector2New(MathFloor(v20.X + 0.5), fn34(n112))
label3.Visible = true
end
end
end
end
end
else
for _, gui2 in next, NameESPDrawings, nil do
gui2.Visible = false
end
end

local healthBar = fn()["Health Bar"]

if healthBar and healthBar.Enabled then
local position = healthBar.Position or "Bottom"
local showArmor = healthBar["Show Armor"]
local healthColor = healthBar["Health Color"] or Color3.fromRGB(85, 255, 255)
local armorColor = healthBar["Armor Color"] or Color3.fromRGB(120, 185, 255)
local player3 = State.Targets.Silent or State.Targets.Aimbot

if not player3 then
player3 = State.Targets.Triggerbot
n111 = bit32.bxor(bit32.bxor(n111 % 4294967296 - n111 % 4294967296 % 1, 47364863), 47364863)
end

for k, v19 in next, HealthBarDrawings, nil do
if k ~= player3 then
HideHealthBarSet(v19)
end
end

local instance3 = player3 and player3.Character
local humanoidRootPart = instance3 and instance3:FindFirstChild("HumanoidRootPart")
instance3 = instance3 and instance3:FindFirstChildOfClass("Humanoid")

if player3 and humanoidRootPart and instance3 then
local v19, v20 = currentCamera2:WorldToViewportPoint(humanoidRootPart.Position + Vector3New(0, 3, 0))
local v21, v22 = currentCamera2:WorldToViewportPoint(humanoidRootPart.Position - Vector3New(0, 3.5, 0))

if v20 or v22 then
if not HealthBarDrawings[player3] then
local tbl31 = {}

for _, v23 in next, { "HealthBack", "HealthFill", "ArmorBack", "ArmorFill" }, nil do
local gui2 = CreateSquare()
gui2.Filled = true
gui2.Visible = false
tbl31[v23] = gui2
end

HealthBarDrawings[player3] = tbl31
end

local v23 = HealthBarDrawings[player3]
local fn34 = GetStableHealthBarValues
local num, num2, num3, v24 = fn34(player3, instance3)
local num4 = MathClamp(num / num2, 0, 1)
local num5 = MathClamp(num3 / 100, 0, 1)
showArmor = showArmor and num3 > 0
v23.HealthBack.Color = Color3.fromRGB(8, 8, 12)
v23.HealthFill.Color = healthColor
v23.ArmorBack.Color = Color3.fromRGB(8, 8, 12)
v23.ArmorFill.Color = armorColor
local n112 = bit32.bxor(n111 % 4294967296 - n111 % 4294967296 % 1, 448604385)
local n113 = (v19.X + v21.X) / 2
local nameEsp2 = fn()["Name ESP"]
local textSize = nameEsp2["Text Size"] or 13
local num6 = MathFloor(n113 - 34 + 0.5)
local fn35 = MathMax
local y3 = v19.Y
local y4 = v21.Y
local num7 = fn35(y3, y4)
local num8

if position == "Top" then
local fn36 = MathFloor
local fn37 = MathMin
local y5 = v19.Y
local n114 = bit32.bxor(n112, 98825348)
num8 = fn36(fn37(y5, v21.Y) - 4 - 4 + 0.5)
n112 = bit32.bxor(n114, 98825348)
elseif nameEsp2.Enabled then
local label3 = NameESPDrawings[player3]
num8 = MathFloor((label3 and label3.Position.Y or num7) + MathMax(label3 and label3.TextBounds.Y or textSize, textSize) + 2 + 0.5)
else
local fn36 = MathFloor
num8 = fn36(num7 + 3 + 0.5)
end

local n114 = num8 + 2 + 2 + 1
local n115 = n114 + 1
local healthBack = v23.HealthBack
healthBack.Size = Vector2New(68, 4)
v23.HealthBack.Position = Vector2New(num6, num8)
v23.HealthFill.Size = Vector2New(MathFloor(66 * num4 + 0.5), 2)
local healthFill = v23.HealthFill
local fn36 = Vector2New
local n116 = bit32.bxor(n112, 160868591)
healthFill.Position = fn36(num6 + 1, num8 + 1)
v23.ArmorBack.Size = Vector2New(68, 4)
v23.ArmorBack.Position = Vector2New(num6, n114)
v23.ArmorFill.Size = Vector2New(MathFloor(66 * num5 + 0.5), 2)
local armorFill = v23.ArmorFill
local fn37 = Vector2New
armorFill.Position = fn37(num6 + 1, n115)
local visible = num4 > 0 and not v24
v23.HealthBack.Visible = visible
v23.HealthFill.Visible = visible
local armorBack = v23.ArmorBack
armorBack.Visible = showArmor and not v24
local armorFill2 = v23.ArmorFill

if showArmor then
showArmor = num5 > 0
n116 = bit32.bxor(bit32.bxor(n116, 381697553), 381697553)
end

armorFill2.Visible = showArmor and not v24
n111 = bit32.bxor(n116, 321617934)
else
HideHealthBarSet(HealthBarDrawings[player3])
end
end
else
for _, v19 in next, HealthBarDrawings, nil do
HideHealthBarSet(v19)
end
end

local brand = fn().Main.Brand

if brand.Enabled then
local accent = brand.Accent or Color3.fromRGB(100, 180, 255)
local viewportSize = currentCamera2.ViewportSize
local x2 = viewportSize.X
local y3 = viewportSize.Y
local num = MathClamp(MathMin(x2 / 1920, y3 / 1080), 0.55, 1.35)
local size = MathFloor(15 * num + 0.5)
local size2 = MathFloor(12 * num + 0.5)
local num2 = MathFloor(14 * num + 0.5)
local num3 = MathFloor(18 * num + 0.5)
local silent3 = silentAim.Enabled and State.Toggles.SilentAim and State.Targets.Silent
local n112 = 0

if silent3 then
local character = State.Targets.Silent and State.Targets.Silent.Character
n112 = 1

if character then
n112 = 2
end
end

if aimbot3.Enabled and AimbotTargetLocked then
n112 += 1
n111 = bit32.bxor(bit32.bxor(n111 % 4294967296 - n111 % 4294967296 % 1, 79028879), 79028879)
end

if triggerbot3.Enabled and State.TriggerState and State.Targets.Triggerbot then
n112 += 1
end

if silentAim.Enabled and State.Targets.Silent and silentAim["Auto Shoot"] and silentAim["Auto Shoot"].Enabled then
n112 += 1
end

if fn().Movement["Speed Modifications"].Enabled and State.SpeedModificationsActive then
n112 += 1
end

local sorterActive = State.SorterActive
local n113 = bit32.bxor(n111 % 4294967296 - n111 % 4294967296 % 1, 65518243)

if sorterActive then
n112 += 1
end

if fn().Modifications["Double Tap"].Enabled and (fn().Modifications["Double Tap"].Mode == "Always" or State.DoubleTapActive) then
n112 += 1
end

local v19 = fn()["Anti Future"].Enabled

if v19 then
local v20 = State
v19 = v20.AntiFuture.Active
end

if v19 then
n112 += 1
end

if fn().Movement["Jump Modifications"].Enabled and State.JumpModificationsActive then
n112 += 1
end

local n114 = num3 + n112 * num2
local brandHealthBarAnchor, num4 = GetBrandHealthBarAnchor(viewportSize)
local n115 = num4 - n114 - MathFloor(7 * num + 0.5)
local fn34 = MathFloor
local label3 = PanelTitle
local num5 = fn34(label3.TextBounds.X / 2 + 0.5)
local n116 = num5 + 4
local n117 = x2 - num5 - 4
local v20 = MathClamp(MathFloor(brandHealthBarAnchor + 0.5), n116, n117)
local fn35 = MathClamp
local v21 = MathFloor(n115 + 0.5)
local n118 = bit32.bxor(n113, 30609071)
local num6 = fn35(v21, 6, y3 - n114 - 6)
PanelTitle.Size = size

for i = 1, #PanelLabels do
PanelLabels[i].Size = size2
end

local fn36 = MathFloor
PanelTitle.Text = string.format("cider.wtf", MathFloor(accent.R * 255 + 0.5), fn36(accent.G * 255 + 0.5), MathFloor(accent.B * 255 + 0.5))
local n119 = bit32.band(n118, 4294967295)
local n120 = bit32.band(n119, 65535)
local n121 = bit32.band(38175 * n120 + bit32.lshift(bit32.band(38175 * bit32.rshift(n119, 16) + 33620 * n120, 65535), 16), 4294967295)
local n122 = n121 % 4294967296 - n121 % 4294967296 % 1 + 4053079584
local n123 = bit32.band(bit32.bor(241887712, n118), 4294967295)
local n124 = bit32.band(n123, 65535)
local n125 = bit32.band(2 * n124 + bit32.lshift(bit32.band(2 * bit32.rshift(n123, 16) + 0 * n124, 65535), 16), 4294967295)
local n126 = n125 % 4294967296 - n125 % 4294967296 % 1
local n127 = bit32.band(bit32.bnot(n118), 4294967295)
local n128 = bit32.band(n127, 65535)
local n129 = bit32.band(38176 * n128 + bit32.lshift(bit32.band(38176 * bit32.rshift(n127, 16) + 33620 * n128, 65535), 16), 4294967295)
local n130 = n122 + n126 + 2203358496 + n129 % 4294967296 - n129 % 4294967296 % 1
local n131 = n130 % 4294967296 - n130 % 4294967296 % 1
local v22 = PanelTitle
v22.Position = Vector2New(v20, num6)
PanelTitle.Visible = true
local n132 = num6 + num3
local v23 = silentAim.Enabled

if v23 then
local toggles2 = State.Toggles
v23 = toggles2.SilentAim
end

if v23 then
local v24 = State
v23 = v24.Targets.Silent
end

local n133 = 0

if v23 then
local silent4 = State.Targets.Silent
local feature = brand.Feature
local label4 = PanelLabels[1]

if label4 then
local displayName = silent4 and silent4.DisplayName or "none"
local accent2 = silent4 and accent or brand.Feature
local format = string.format
local v24 = MathFloor(feature.R * 255 + 0.5)
local v25 = MathFloor(feature.G * 255 + 0.5)
local v26 = MathFloor(feature.B * 255 + 0.5)
local fn37 = MathFloor
local r = accent2.R
local n134 = bit32.bxor(n131, 126479552)
label4.Text = format("silent aim > %s", v24, v25, v26, fn37(r * 255 + 0.5), MathFloor(accent2.G * 255 + 0.5), MathFloor(accent2.B * 255 + 0.5), displayName)
local n135 = bit32.bxor(n134, 243962438)
label4.Color = Color3.new(1, 1, 1)
label4.Position = Vector2New(v20, n132)
label4.Visible = true
n132 += num2
n131 = bit32.bxor(n135, 151223942)
end

local v24

if silent4 then
v24 = silent4.Character
else
v24 = silent4
end

n133 = 1

if v24 then
local label5 = PanelLabels[2]

if label5 then
local humanoid = silent4.Character:FindFirstChildOfClass("Humanoid")
local n134 = 0

if humanoid then
n134 = MathFloor(humanoid.Health + 0.5)
end

local bodyEffects = silent4.Character:FindFirstChild("BodyEffects")
local n135 = 0

if bodyEffects then
local armor = bodyEffects:FindFirstChild("Armor") or bodyEffects:FindFirstChild("Armour") or bodyEffects:FindFirstChild("Defense")
local flag6 = armor and armor.Value and armor.Value > 0

if flag6 then
n135 = MathFloor(armor.Value + 0.5)
else
n135 = 0
end
end

if n135 == 0 and silent4 then
local leaderstats = silent4:FindFirstChild("leaderstats")

if leaderstats then
local v25 = leaderstats:FindFirstChild("Armor")

if not v25 then
v25 = leaderstats:FindFirstChild("Armour")
end

v25 = v25 or leaderstats:FindFirstChild("Defense") or leaderstats:FindFirstChild("Vest")

if v25 and v25.Value then
n135 = MathFloor(v25.Value + 0.5)
end
end
end

local n136 = bit32.bxor(n131, 254616257)
local str2 = string.format("health > %d", MathFloor(feature.R * 255 + 0.5), MathFloor(feature.G * 255 + 0.5), MathFloor(feature.B * 255 + 0.5), n134)
local text

if n135 > 0 then
text = str2 .. string.format(" / %d", n135)
else
text = str2
end

label5.Text = text
label5.Color = Color3.new(1, 1, 1)
local position = Vector2New(v20, n132)
label5.Position = position
label5.Visible = true
n132 += num2
n131 = bit32.bxor(n136, 254616257)
end

n133 = 2
end
end

if aimbot3.Enabled and AimbotTargetLocked then
n133 += 1
local label4 = PanelLabels[n133]

if label4 then
local aimbot6 = State.Targets.Aimbot
local displayName = aimbot6 and aimbot6.DisplayName or "none"
local feature = brand.Feature
local accent2 = aimbot6 and accent or brand.Feature
local format = string.format
local v24 = MathFloor(feature.R * 255 + 0.5)
local v25 = MathFloor(feature.G * 255 + 0.5)
local v26 = MathFloor(feature.B * 255 + 0.5)
local fn37 = MathFloor
local n134 = accent2.R * 255
local n135 = bit32.bxor(n131, 373157225) + 1142592543 + 3152374753
local bor = bit32.bor
local n136 = bit32.bxor(n131, 0)
bor(278210236, n136)
local n137 = n135 % 4294967296 - n135 % 4294967296 % 1
label4.Text = format("aimbot > %s", v24, v25, v26, fn37(n134 + 0.5), MathFloor(accent2.G * 255 + 0.5), MathFloor(accent2.B * 255 + 0.5), displayName)
label4.Color = Color3.new(1, 1, 1)
label4.Position = Vector2New(v20, n132)
label4.Visible = true
n132 += num2
n131 = bit32.bxor(n137, 373157225)
end
end

if triggerbot3.Enabled and State.TriggerState and State.Targets.Triggerbot then
n133 += 1
local tbl31 = PanelLabels
local label4 = tbl31[n133]

if label4 then
local triggerbot5 = State.Targets.Triggerbot
local n134 = bit32.bxor(n131, 469506943)
local displayName = triggerbot5 and triggerbot5.DisplayName or "none"
local feature = brand.Feature
local accent2 = triggerbot5 and accent or brand.Feature
local format = string.format
local fn37 = MathFloor
local n135 = feature.R * 255
local v24 = fn37(n135 + 0.5)
local v25 = MathFloor(feature.G * 255 + 0.5)
local v26 = MathFloor(feature.B * 255 + 0.5)
local fn38 = MathFloor
local n136 = accent2.R * 255 + 0.5
local n137 = bit32.bxor(n134, 525847107)
local text = format("triggerbot > %s", v24, v25, v26, fn38(n136), MathFloor(accent2.G * 255 + 0.5), MathFloor(accent2.B * 255 + 0.5), displayName)
label4.Text = text
label4.Color = Color3.new(1, 1, 1)
label4.Position = Vector2New(v20, n132)
label4.Visible = true
n132 += num2
n131 = bit32.bxor(n137, 78369084)
end
end

local enabled5 = silentAim.Enabled
local v24

if enabled5 then
local targets = State.Targets
v24 = targets.Silent
else
v24 = enabled5
end

if v24 and silentAim["Auto Shoot"] and silentAim["Auto Shoot"].Enabled then
n133 += 1
local label4 = PanelLabels[n133]

if label4 then
local feature = brand.Feature
local v25 = string.lower(State.AutoShootStatus or "idle")
local n134 = bit32.bxor(n131, 265504393)
local format = string.format
local v26 = MathFloor(feature.R * 255 + 0.5)
local v27 = MathFloor(feature.G * 255 + 0.5)
local v28 = MathFloor(feature.B * 255 + 0.5)
local v29 = MathFloor(accent.R * 255 + 0.5)
local v30 = MathFloor(accent.G * 255 + 0.5)
local fn37 = MathFloor
local b = accent.B
local v31 = fn37(b * 255 + 0.5)
local n135 = bit32.band(n134, 4294967295)
local n136 = bit32.band(n135, 65535)
local n137 = bit32.band(0 * n136 + bit32.lshift(bit32.band(0 * bit32.rshift(n135, 16) + 32768 * n136, 65535), 16), 4294967295)
local n138 = 3078252685 + n137 % 4294967296 - n137 % 4294967296 % 1
local n139 = bit32.bxor(n134, 84952828)
local n140 = bit32.band(bit32.bnot(n139), 4294967295)
local n141 = bit32.band(n140, 65535)
local n142 = bit32.band(65535 * n141 + bit32.lshift(bit32.band(65535 * bit32.rshift(n140, 16) + 32767 * n141, 65535), 16), 4294967295)
local n143 = n142 % 4294967296 - n142 % 4294967296 % 1
local n144 = n138 + 1677049800 + n143 + 1687148458
local n145 = n144 % 4294967296 - n144 % 4294967296 % 1
label4.Text = format("auto shoot > %s", v26, v27, v28, v29, v30, v31, v25)
label4.Color = Color3.new(1, 1, 1)
label4.Position = Vector2New(v20, n132)
label4.Visible = true
n132 += num2
n131 = bit32.bxor(n145, 180551797)
end
end

if fn().Movement["Speed Modifications"].Enabled and State.SpeedModificationsActive then
n133 += 1
local label4 = PanelLabels[n133]

if label4 then
local feature = brand.Feature
local format = string.format
local v25 = MathFloor(feature.R * 255 + 0.5)
local v26 = MathFloor(feature.G * 255 + 0.5)
local fn37 = MathFloor
label4.Text = format("speed", v25, v26, fn37(feature.B * 255 + 0.5))
label4.Color = Color3.new(1, 1, 1)
local fn38 = Vector2New
label4.Position = fn38(v20, n132)
label4.Visible = true
n132 += num2
end
end

local v25 = State

if v25.SorterActive then
n133 += 1
local label4 = PanelLabels[n133]

if label4 then
local feature = brand.Feature
local format = string.format
local v26 = MathFloor(feature.R * 255 + 0.5)
local fn37 = MathFloor
local g = feature.G
local n134 = bit32.bxor(n131, 152755035)
local v27 = fn37(g * 255 + 0.5)
local v28 = MathFloor(feature.B * 255 + 0.5)
local fn38 = MathFloor
local n135 = accent.R * 255 + 0.5
local v29 = fn38(n135)
local v30 = MathFloor(accent.G * 255 + 0.5)
local fn39 = MathFloor
local b = accent.B
local n136 = bit32.bxor(n134, 171124783)
label4.Text = format("sorter > active", v26, v27, v28, v29, v30, fn39(b * 255 + 0.5))
label4.Color = Color3.new(1, 1, 1)
label4.Position = Vector2New(v20, n132)
label4.Visible = true
n132 += num2
n131 = bit32.bxor(n136, 53080948)
end
end

if fn().Modifications["Double Tap"].Enabled and (fn().Modifications["Double Tap"].Mode == "Always" or State.DoubleTapActive) then
n133 += 1
local label4 = PanelLabels[n133]

if label4 then
local feature = brand.Feature
local format = string.format
local fn37 = MathFloor
local n134 = feature.R * 255 + 0.5
local v26 = fn37(n134)
local v27 = MathFloor(feature.G * 255 + 0.5)
local v28 = MathFloor(feature.B * 255 + 0.5)
local v29 = MathFloor(accent.R * 255 + 0.5)
local fn38 = MathFloor
label4.Text = format("double tap > active", v26, v27, v28, v29, fn38(accent.G * 255 + 0.5), MathFloor(accent.B * 255 + 0.5))
label4.Color = Color3.new(1, 1, 1)
local n135 = bit32.bxor(n131, 11800817)
label4.Position = Vector2New(v20, n132)
label4.Visible = true
n132 += num2
n131 = bit32.bxor(n135, 11800817)
end
end

if fn()["Anti Future"].Enabled and State.AntiFuture.Active then
n133 += 1
local label4 = PanelLabels[n133]

if label4 then
local feature = brand.Feature
local n134 = bit32.bxor(n131, 111442524)
local options2 = fn()["Anti Future"].Options or {}
local strength = options2.Strength or 400
local str2 = options2["Air Only"] and " (air)" or ""
local format = string.format
local v26 = MathFloor(feature.R * 255 + 0.5)
local v27 = MathFloor(feature.G * 255 + 0.5)
local v28 = MathFloor(feature.B * 255 + 0.5)
local fn37 = MathFloor
label4.Text = format("anti future > %d%s", v26, v27, v28, MathFloor(accent.R * 255 + 0.5), MathFloor(accent.G * 255 + 0.5), fn37(accent.B * 255 + 0.5), strength, str2)
label4.Color = Color3.new(1, 1, 1)
label4.Position = Vector2New(v20, n132)
label4.Visible = true
n132 += num2
n131 = bit32.bxor(n134, 111442524)
end
end

if fn().Movement["Jump Modifications"].Enabled and State.JumpModificationsActive then
n133 += 1
local label4 = PanelLabels[n133]

if label4 then
local n134 = bit32.bxor(n131, 129513969)
local feature = brand.Feature
label4.Text = string.format("jump", MathFloor(feature.R * 255 + 0.5), MathFloor(feature.G * 255 + 0.5), MathFloor(feature.B * 255 + 0.5))
label4.Color = Color3.new(1, 1, 1)
label4.Position = Vector2New(v20, n132)
local n135 = bit32.bxor(n134, 99716570)
label4.Visible = true
n131 = bit32.bxor(n135, 38384683)
end
end

for i = n133 + 1, #PanelLabels do
PanelLabels[i].Visible = false
end

n111 = bit32.bxor(n131, 207511020)
else
PanelTitle.Visible = false

for _, gui2 in next, PanelLabels, nil do
gui2.Visible = false
end
end

local active = State.AntiFuture.Active
local visualizeServer = fn()["Anti Future"]["Visualize Server"]
local v19 = State
local lastServerPosition = v19.AntiFuture.LastServerPosition
local lastSpoofedVelocity = State.AntiFuture.LastSpoofedVelocity
local lastSpoofTime = State.AntiFuture.LastSpoofTime

if active and visualizeServer and lastServerPosition ~= nil then
local humanoidRootPart = localPlayer.Character and localPlayer.Character:FindFirstChild("HumanoidRootPart")
local flag6 = lastSpoofedVelocity ~= nil

if flag6 then
flag6 = lastSpoofTime ~= nil
n111 = bit32.bxor(bit32.bxor(n111 % 4294967296 - n111 % 4294967296 % 1, 159557589), 159557589)
end

if flag6 then
lastServerPosition += lastSpoofedVelocity * MathClamp(Clock() - lastSpoofTime, 0, 0.05)
end

local v20, v21 = currentCamera2:WorldToViewportPoint(lastServerPosition)

if v21 and v20.Z > 0.5 then
local x2 = v20.X
local y3 = v20.Y
humanoidRootPart = humanoidRootPart and MathFloor((lastServerPosition - humanoidRootPart.Position).Magnitude + 0.5) or 0
local v22 = AntiFutureVisDot
v22.Size = Vector2New(8, 8)
AntiFutureVisDot.Position = Vector2New(x2 - 4, y3 - 4)
AntiFutureVisDot.Color = Color3.fromRGB(255, 80, 80)
AntiFutureVisDot.Visible = true
local label3 = AntiFutureVisLabel
label3.Text = string.format("server %d studs", humanoidRootPart)
AntiFutureVisLabel.Position = Vector2New(x2, y3 + 8 + 6)
AntiFutureVisLabel.Visible = true
else
AntiFutureVisDot.Visible = false
AntiFutureVisLabel.Visible = false
n111 = bit32.bxor(bit32.bxor(n111 % 4294967296 - n111 % 4294967296 % 1, 63220771), 63220771)
end
else
AntiFutureVisDot.Visible = false
AntiFutureVisLabel.Visible = false
end

RunTriggerbot()

if aimbot3.Enabled and aimbot4 and PassesConditions(aimbot4, "Aimbot") then
local character = aimbot4.Character

if character then
local humanoidRootPart = character:FindFirstChild("HumanoidRootPart")

if humanoidRootPart then
local aimbot6 = (humanoidRootPart.Position - currentCamera2.CFrame.Position).Magnitude <= (aimbot3["Max Range"] or 750)

if aimbot6 then
local fn34 = spilled4.fn13
local position = humanoidRootPart.Position
local n112 = n111 % 4294967296 - n111 % 4294967296 % 1
local n113 = bit32.band(n112, 4294967295)
local n114 = bit32.band(n113, 65535)
local n115 = bit32.band(4620 * n114 + bit32.lshift(bit32.band(4620 * bit32.rshift(n113, 16) + 253 * n114, 65535), 16), 4294967295)
local n116 = n115 % 4294967296 - n115 % 4294967296 % 1
local n117 = bit32.band(bit32.bor(n112, 90825428), 4294967295)
local n118 = bit32.band(n117, 65535)
local n119 = bit32.band(56296 * n118 + bit32.lshift(bit32.band(56296 * bit32.rshift(n117, 16) + 65029 * n118, 65535), 16), 4294967295)
local n120 = n119 % 4294967296 - n119 % 4294967296 % 1
local n121 = bit32.band(bit32.bxor(n112, 90825428), 4294967295)
local n122 = bit32.band(n121, 65535)
local n123 = bit32.band(4621 * n122 + bit32.lshift(bit32.band(4621 * bit32.rshift(n121, 16) + 253 * n122, 65535), 16), 4294967295)
local n124 = n116 + 3731720688 + n120 + n123 % 4294967296 - n123 % 4294967296 % 1
aimbot6 = fn34(position, "Aimbot")
n111 = bit32.bxor(n124 % 4294967296 - n124 % 4294967296 % 1, 90825428)
end

if aimbot6 then
local v20 = spilled3.fn12(character, aimbot3)
local v21 = ApplyPrediction(v20 or humanoidRootPart.Position, aimbot4, aimbot3)
local position = currentCamera2.CFrame.Position
local cFrame = CFrameNew(position, v21)
local smoothing = aimbot3.Smoothing

if smoothing and smoothing.Enabled then
local x2 = smoothing.X or 0.09
local y3 = smoothing.Y or 0.09
local z = smoothing.Z or 0.09
local easing = smoothing.Easing
local v22 = easing and Enum.EasingStyle[easing.In or "Linear"]

if not v22 then
v22 = Enum.EasingStyle.Linear
end

local easing2 = easing and Enum.EasingDirection[easing.Out or "InOut"]
local v23

if easing2 then
v23 = easing2
else
local easingDirection = Enum.EasingDirection
v23 = easingDirection.InOut
end

local lookVector = currentCamera2.CFrame.LookVector
local lookVector2 = cFrame.LookVector
local fn34 = Vector3New
local n112 = bit32.bxor(n111 % 4294967296 - n111 % 4294967296 % 1, 528007748)
local x3 = lookVector.X
local n113 = x3 + (lookVector2.X - lookVector.X) * TweenService:GetValue(x2, v22, v23)
local n114 = lookVector.Y + (lookVector2.Y - lookVector.Y) * TweenService:GetValue(y3, v22, v23)
local z2 = lookVector.Z
local z3 = lookVector2.Z
local z4 = lookVector.Z
local bxor2 = bit32.bxor
local n115 = bit32.bxor(n112, 0)
bxor2(0, n115)
currentCamera2.CFrame = CFrameNew(position, position + fn34(n113, n114, z2 + (z3 - z4) * TweenService:GetValue(z, v22, v23)))
else
currentCamera2.CFrame = cFrame
end
end
end
end
end
end))

spilled3.fn15 = function(_, arg2, arg3, num, num2, num3, arg4)
if ShotgunWeapons[arg3] then
local serverTimeNow = Workspace:GetServerTimeNow()
local n111 = 1

if arg4 then
n111 = arg4.Value or 1
local randomizer2 = arg4.Randomizer

if randomizer2 and randomizer2.Enabled then
local min2 = randomizer2.Min or 1
n111 *= min2 + ((randomizer2.Max or 1) - min2) * MathRandom()
end
end

for i = 1, 5 do
local n112 = (MathRandom() > 0.5 and MathRandom() * 0.05 or -MathRandom() * 0.05) * n111
local n113 = (MathRandom() > 0.5 and MathRandom() * 0.1 or -MathRandom() * 0.1) * n111
local flag3 = MathRandom() > 0.5

if flag3 then
local num4 = MathRandom()
flag3 = num4 * 0.05
end

local v16, v17, v18 = ShowPellet(localPlayer.Character, arg2, num, num + (num2 + Vector3New(n112, n113, (flag3 or -MathRandom() * 0.05) * n111)) * num3, num3)
local v19, v20, v21 = ApplyDamageModifierHit(arg3, v16, v17, v18)
CachedMainEvent:FireServer("ShootGun", arg2, num, v19, v20, v21, serverTimeNow)
end
else
local v16, v17, v18 = ShowPellet(localPlayer.Character, arg2, num, num + num2 * num3, num3)
local v19, v20, v21 = ApplyDamageModifierHit(arg3, v16, v17, v18)
CachedMainEvent:FireServer("ShootGun", arg2, num, v19, v20, v21)
end
end

local function fn34()
local silentAim = fn()["Silent Aim"]
local autoShoot = silentAim["Auto Shoot"]
local flag3 = not autoShoot

if not flag3 then
local enabled = autoShoot.Enabled
flag3 = not enabled
end

if flag3 or not silentAim.Enabled then
State.AutoShootStatus = "Disabled"
return
end
local silent = State.Targets.Silent
if not silent then
State.AutoShootStatus = "No Target"
return
end
local character = localPlayer.Character
if not character then
State.AutoShootStatus = "No Character"
return
end
local tool = character:FindFirstChildOfClass("Tool")
if not tool or not tool:FindFirstChild("Ammo") or tool.Name == "[Knife]" then
State.AutoShootStatus = "No Gun"
return
end

if not PassesConditions(silent, "Silent Aim") then
State.AutoShootStatus = "Conditions"
return
end
local instance3 = silent.Character
instance3 = instance3 and instance3:FindFirstChild("HumanoidRootPart")
if not instance3 then
State.AutoShootStatus = "No Target"
return
end
local humanoidRootPart = character:FindFirstChild("HumanoidRootPart")
if not humanoidRootPart then
return
end
local range = tool:FindFirstChild("Range")
if (range and range.Value or 200) < ((GetMuzzlePosition(tool) or humanoidRootPart.Position) - instance3.Position).Magnitude then
State.AutoShootStatus = "Out of Range"
return
end

if autoShoot["Wall Check"] and not IsVisible(instance3.Position, silent) then
State.AutoShootStatus = "Blocked"
return
end
local v16 = silentAim["Offscreen Targeting"]
v16 = v16 and v16.Enabled
local currentCamera2 = Workspace.CurrentCamera
local v17, v18 = currentCamera2:WorldToViewportPoint(instance3.Position)

if not v16 then
if not (v18 and v17.Z > 1) then
State.AutoShootStatus = "Blocked"
return
end
local silent2 = fn().Main.FOV and fn().Main.FOV.Silent

if silent2 and (silent2.Width or silent2.Height) then
local mouseLocation = UserInputService:GetMouseLocation()
local n111 = instance3.Size.Y * currentCamera2.ViewportSize.Y / v17.Z * 2 * 80 / currentCamera2.FieldOfView
local width = silent2.Width
local n112 = (width and silent2.Width[2] or 9e9) * n111
local height = silent2.Height and silent2.Height[2]

if not height then
height = 9e9
end

local n113 = height * n111
local n114 = Vector2New(v17.X, v17.Y) - mouseLocation
if not (MathAbs(n114.X) <= n112 / 2 and MathAbs(n114.Y) <= n113 / 2) then
State.AutoShootStatus = "Blocked"
return
end
end
end

State.AutoShootStatus = "Shooting"
tool:Activate()
end

RunService:BindToRenderStep("ciderrage", 1, fn34)
TrackConn(RunService.RenderStepped:Connect(fn34))
TrackConn(RunService.Stepped:Connect(fn34))
TrackConn(RunService.Heartbeat:Connect(fn34))

if CurrentGame.Name ~= "Da Hood" then

spilled5.modifications2 = fn().Modifications
spilled3.dasHood = spilled5.modifications2["Das Hood"]

spilled5.infRange = spilled3.dasHood["Inf Range"]
spilled2.wallbang = spilled3.dasHood.Wallbang

if spilled5.infRange.Enabled then
error("The Forest Deobfuscator ErrorID - contact MrHavoc on Discord: 756712daa5")
end

if spilled2.wallbang.Enabled then
error("The Forest Deobfuscator ErrorID - contact MrHavoc on Discord: 0c11dfc92a")
end

spilled2.instance3 = CurrentGame
spilled5.name = spilled2.instance3.Name

if spilled5.name ~= "Da Hood" and type(hookfunction) == "function" then
spilled5.spreadModifications = fn().Modifications["Spread Modifications"]

if spilled5.spreadModifications.Enabled then
local spreadAngles = spilled5.spreadModifications["Spread Angles"]

spilled4.fn35 = hookfunction(math.random, function(...)
local v16 = table.pack(...)
local list = { ... }
if checkcaller() then
return spilled4.fn35(table.unpack(v16, 1, v16.n))
end
local flag3 = #list == 0

if not flag3 then
flag3 = list[1] == -0.05

if flag3 then
flag3 = list[2] == 0.05
end
end

flag3 = flag3 or list[1] == -0.1 and list[2] == 0.1 or list[1] == -0.05

if flag3 or list[1] == -0.1 then
local spreadModifications2 = fn().Modifications["Spread Modifications"]
if not spreadModifications2.Enabled or spreadAngles and spreadAngles.Enabled then
return spilled4.fn35(table.unpack(v16, 1, v16.n))
end
local num = MathClamp((spreadModifications2.Value or 0) / 100, 0, 1)
local n111 = #list

if num == 0 then
if n111 == 0 or n111 == 1 then
return 0
end
return (list[1] + list[2]) / 2
end

local num2 = spilled4.fn35(table.unpack(v16, 1, v16.n))
if n111 == 0 then
return (num2 - 0.5) * num + 0.5
end

if n111 == 1 then
return num2 * num
end
local n112 = (list[1] + list[2]) / 2
return n112 + (num2 - n112) * num
end

return spilled4.fn35(table.unpack(v16, 1, v16.n))
end)
end

spilled5.rangeEnhancer = fn().Modifications["Misc Gun Modifications"]["Range Enhancer"]

if spilled5.rangeEnhancer then

do
do
if spilled5.rangeEnhancer.Enabled then

do
do
local function fn36(arg)
local v16 = spilled3.fn10()
if v16 and type(v16.shoot) == "function" and type(v16.getAim) == "function" then
return v16, "emulated"
end

if arg then
local ok, result = pcall(require, arg)
ok = ok and type(result) == "table" and type(result.shoot) == "function"

if ok then
local getAim = result.getAim
ok = type(getAim) == "function"
end

if ok then
return result, "require"
end
end

return nil, "missing"
end

local function fn37(instance4)
if not instance4 or not instance4:IsA("Tool") then
return
end
local range = instance4:FindFirstChild("Range")
if not range then
return
end
local attribute = instance4:GetAttribute("__CiderBaseRange")

if type(attribute) ~= "number" then
attribute = range.Value
instance4:SetAttribute("__CiderBaseRange", attribute)
end

local rangeEnhancer2 = fn().Modifications["Misc Gun Modifications"]["Range Enhancer"]
local n111 = rangeEnhancer2 and rangeEnhancer2.Enabled and rangeEnhancer2.Value or 0
range.Value = attribute + n111
end

spilled3.fn35 = function()
local character = localPlayer.Character

if character then
local children, v16 = character:GetChildren()

for _, v17 in next, children, v16 do
fn37(v17)
end
end

local backpack = localPlayer:FindFirstChild("Backpack")

if backpack then
for _, v16 in next, backpack:GetChildren() do
fn37(v16)
end
end
end

task.spawn(function()
local modules = ReplicatedStorage:FindFirstChild("Modules") or ReplicatedStorage:WaitForChild("Modules", 5)

local function fn38()
local v16 = modules

if modules then
v16 = modules:WaitForChild("GunHandler", 5)
end

return v16
end

local ok, result = pcall(fn38)

if ok and result then
local v16, ciderRangeGunhandlerSource = fn36(result)
shared.__cider_range_gunhandler_source = ciderRangeGunhandlerSource

if v16 then
if v16.shoot and type(v16.shoot) == "function" and not v16.__CiderRangeWrapped then
local shoot = v16.shoot

v16.shoot = function(arg)
local rangeEnhancer2 = fn().Modifications["Misc Gun Modifications"]["Range Enhancer"]
local n111 = rangeEnhancer2 and rangeEnhancer2.Enabled and rangeEnhancer2.Value or 0

if arg and arg.Range then
arg.Range = arg.Range + n111
end

return shoot(arg)
end

v16.__CiderRangeWrapped = true
end

if v16.getAim and type(v16.getAim) == "function" and not v16.__CiderRangeAimWrapped then
local getAim = v16.getAim

v16.getAim = function(arg, num)
local rangeEnhancer2 = fn().Modifications["Misc Gun Modifications"]["Range Enhancer"]
local n111 = rangeEnhancer2 and rangeEnhancer2.Enabled and rangeEnhancer2.Value or 0
return getAim(arg, num + n111)
end

v16.__CiderRangeAimWrapped = true
end
end
end
end)
end
end

do
spilled5.spawn2 = task.spawn

local function fn36()
if type(107990103) ~= "number" then
end

spilled3.fn35()

TrackConn(RunService.Heartbeat:Connect(function()
spilled3.fn35()
end))

TrackConn(localPlayer.CharacterAdded:Connect(function()
task.wait(1)
spilled3.fn35()
end))
end

spilled5.spawn2(fn36)

if not (spilled5.rangeEnhancer["Use Hooks"] and getgc) then
error("The Forest Deobfuscator ErrorID - contact MrHavoc on Discord: 5123a54153")
end

if not islclosure then
error("The Forest Deobfuscator ErrorID - contact MrHavoc on Discord: d3e5c3cf9c")
end

if getfunctionhash and debug then
do
spilled5.spawn3 = task.spawn

local function fn37()
local value = fn().Modifications["Misc Gun Modifications"]["Range Enhancer"].Value or 12

for _, v16 in getgc() do
if type(v16) == "function" and islclosure(v16) and getfunctionhash(v16) == "f01a12bbf0fe1944cdca10883eb444581d9a6bbd8f40472dbf23b6b39fd412f21769d9bfccef6b899f802bae846d2bb3" then
local v17 = debug.getupvalue(v16, 10)

if v17 then
v17.Value = value
end

debug.setupvalue(v16, 2, 0)
debug.setconstant(v16, 26, 0)
debug.setconstant(v16, 27, 0)
end
end
end

spilled5.spawn3(fn37)
end
end
end
end

if CurrentGame.Hooks == "Raycast" then
do
if not hookmetamethod then
error("The Forest Deobfuscator ErrorID - contact MrHavoc on Discord: 01836c8ec9")
end

local function fn36(arg, ...)
local tbl32 = { ... }
local text = getnamecallmethod()
local flag3 = not checkcaller()

if flag3 and text == "Raycast" and arg == Workspace and fn()["Silent Aim"].Enabled and State.Targets.Silent and PassesConditions(State.Targets.Silent, "Silent Aim") then
local num = tbl32[1]
local vector2 = tbl32[2]
local magnitude = vector2.Magnitude
local num2 = spilled3.fn14(num, magnitude)

if num2 ~= mouse.Hit.Position then
local unit = (num2 - num).Unit
tbl32[2] = unit * magnitude
return spilled3.fn35(arg, Unpack(tbl32))
end
end

return spilled3.fn35(arg, Unpack(tbl32))
end

spilled3.fn35 = hookmetamethod(game, "__namecall", fn36)
end
end

do
local function fn35(character)
if type(0) == "table" then
end

if not character then
return
end
local humanoid = character:FindFirstChildOfClass("Humanoid") or character:WaitForChild("Humanoid", 10)
if not humanoid then
return
end

TrackConn(humanoid.StateChanged:Connect(function(old, new)
if not fn().Movement["Anti Trip"] then
return
end
local flag3 = new == EnumFallingDown

if not flag3 then
local v16 = EnumRagdoll
flag3 = new == v16
end

if flag3 then
humanoid:ChangeState(EnumGettingUp)
end
end))
end

if localPlayer.Character then
do
spilled5.character__2 = localPlayer.Character
fn35(spilled5.character__2)
end
end

TrackConn(localPlayer.CharacterAdded:Connect(fn35))
end
end

do
local function fn35(character)
if type(0) == "nil" then
end

if not character then
return
end
local humanoid = character:FindFirstChildOfClass("Humanoid") or character:WaitForChild("Humanoid", 10)
if not humanoid then
return
end
local health = humanoid.Health

TrackConn(humanoid.HealthChanged:Connect(function(health2)
if health2 < health then
TriggerAntiFutureBoost()
end

health = health2
end))
end

if localPlayer.Character then
do
spilled5.character = localPlayer.Character
fn35(spilled5.character)
end
end

TrackConn(localPlayer.CharacterAdded:Connect(fn35))
end
end

spilled4.tbl31 = {}

do
local ninja = {
Idle = "rbxassetid://656118341",
}

ninja.Run = "rbxassetid://656118852"
ninja.Walk = "rbxassetid://656121766"
ninja.Jump = "rbxassetid://656117878"
ninja.Fall = "rbxassetid://10921159222"
ninja.Climb = "rbxassetid://656114359"
ninja.Swim = "rbxassetid://10921161002"
ninja.SwimIdle = "rbxassetid://10922757002"
spilled4.tbl31.Ninja = ninja
end

local robot = {
Idle = "rbxassetid://616089559",
Run = "rbxassetid://616091570",
Walk = "rbxassetid://616095330",
}

robot.Jump = "rbxassetid://616090535"
robot.Fall = "rbxassetid://616092998"
robot.Climb = "rbxassetid://616086039"
robot.Swim = "rbxassetid://10921253142"
robot.SwimIdle = "rbxassetid://10921253767"
spilled4.tbl31.Robot = robot

spilled4.default = {
Idle = "rbxassetid://507766666",
Run = "rbxassetid://10921261968",
}

spilled4.default.Walk = "rbxassetid://10921269718"
spilled4.default.Jump = "rbxassetid://10921263860"
spilled4.default.Fall = "rbxassetid://10921262864"
spilled4.default.Climb = "rbxassetid://10921257536"
spilled4.default.Swim = "rbxassetid://10921264784"
spilled4.default.SwimIdle = "rbxassetid://10921265698"
spilled4.tbl31.Default = spilled4.default

local custom = {
Idle = "rbxassetid://92080889861410",
Run = "rbxassetid://16738337225",
}

custom.Walk = "rbxassetid://16738340646"
custom.Jump = "rbxassetid://104325245285198"
custom.Fall = "rbxassetid://616003713"
custom.Climb = "rbxassetid://18537363391"
custom.Swim = "rbxassetid://133308483266208"
custom.SwimIdle = "rbxassetid://109346520324160"
spilled4.tbl31.Custom = custom

spilled4.levitate = {
Idle = "rbxassetid://616008087",
Run = "rbxassetid://616010382",
Walk = "rbxassetid://616013216",
Jump = "rbxassetid://616008936",
}

spilled5.n111 = bit32.band(t2867_5650_1[1], 65535)
spilled5.n112 = bit32.rshift(t2867_5650_1[1], 16)
spilled5.n113 = bit32.band(t2867_5650_2[1], 65535)
spilled5.n114 = bit32.band(spilled5.n111 * spilled5.n113 + bit32.lshift(bit32.band(spilled5.n111 * bit32.rshift(t2867_5650_2[1], 16) + spilled5.n112 * spilled5.n113, 65535), 16), 4294967295)
spilled4.levitate.Fall = "rbxassetid://616005863"
spilled4.levitate.Climb = "rbxassetid://616003713"
spilled4.levitate.Swim = "rbxassetid://10921139478"
spilled4.levitate.SwimIdle = "rbxassetid://10921138209"
spilled4.tbl31.Levitate = spilled4.levitate

spilled5.mage = {
Idle = "rbxassetid://707855907",
Run = "rbxassetid://707861613",
Walk = "rbxassetid://707897309",
Jump = "rbxassetid://707853694",
Fall = "rbxassetid://707829716",
Climb = "rbxassetid://707826056",
}

spilled5.mage.Swim = "rbxassetid://10921150788"
spilled5.mage.SwimIdle = "rbxassetid://10921151661"
spilled4.tbl31.Mage = spilled5.mage

local stylish = {
Idle = "rbxassetid://616138447",
}

stylish.Run = "rbxassetid://616140816"
stylish.Walk = "rbxassetid://616146177"
stylish.Jump = "rbxassetid://616139451"
stylish.Fall = "rbxassetid://616134815"
stylish.Climb = "rbxassetid://616133594"
stylish.Swim = "rbxassetid://10921281000"
stylish.SwimIdle = "rbxassetid://10921281964"
spilled4.tbl31.Stylish = stylish

spilled4.tbl31.Hero = {
Idle = "rbxassetid://616113536",
Run = "rbxassetid://616117076",
Walk = "rbxassetid://616122287",
Jump = "rbxassetid://616115533",
Fall = "rbxassetid://616108001",
Climb = "rbxassetid://616104706",
Swim = "rbxassetid://10921295495",
SwimIdle = "rbxassetid://10921297391",
}

local toy = {
Idle = "rbxassetid://782845736",
Run = "rbxassetid://782842708",
Walk = "rbxassetid://782843345",
Jump = "rbxassetid://782847020",
}

toy.Fall = "rbxassetid://782846423"
toy.Climb = "rbxassetid://782843869"
toy.Swim = "rbxassetid://10921309319"
toy.SwimIdle = "rbxassetid://10921310341"
spilled4.tbl31.Toy = toy
local astronaut = { Idle = "rbxassetid://891633237" }
astronaut.Run = "rbxassetid://891636393"
astronaut.Walk = "rbxassetid://891667138"
astronaut.Jump = "rbxassetid://891627522"
astronaut.Fall = "rbxassetid://891617961"
astronaut.Climb = "rbxassetid://891609353"
astronaut.Swim = "rbxassetid://10921044000"
astronaut.SwimIdle = "rbxassetid://10921045006"
spilled4.tbl31.Astronaut = astronaut
local bubbly = { Idle = "rbxassetid://910009958" }
bubbly.Run = "rbxassetid://910025107"
bubbly.Walk = "rbxassetid://910034870"
bubbly.Jump = "rbxassetid://910016857"
bubbly.Fall = "rbxassetid://910001910"
bubbly.Climb = "rbxassetid://742636889"
bubbly.Swim = "rbxassetid://10921063569"
bubbly.SwimIdle = "rbxassetid://10922582160"
spilled4.tbl31.Bubbly = bubbly
local cartoony = { Idle = "rbxassetid://742638445" }
cartoony.Run = "rbxassetid://742638842"
cartoony.Walk = "rbxassetid://742640026"
cartoony.Jump = "rbxassetid://742637942"
cartoony.Fall = "rbxassetid://742637151"
cartoony.Climb = "rbxassetid://742636889"
cartoony.Swim = "rbxassetid://10921079380"
cartoony.SwimIdle = "rbxassetid://10921081059"
spilled4.tbl31.Cartoony = cartoony
spilled4.elder = { Idle = "rbxassetid://845400520" }

spilled4.elder.Run = "rbxassetid://845386501"
spilled4.elder.Walk = "rbxassetid://845403856"
spilled4.elder.Jump = "rbxassetid://845398858"
spilled4.elder.Fall = "rbxassetid://845396048"
spilled4.elder.Climb = "rbxassetid://845392038"
spilled4.elder.Swim = "rbxassetid://10921108971"
spilled4.elder.SwimIdle = "rbxassetid://10921110146"
spilled4.tbl31.Elder = spilled4.elder

spilled5.ghost = {
Idle = "rbxassetid://616008087",
Run = "rbxassetid://616013216",
Walk = "rbxassetid://616013216",
Jump = "rbxassetid://616008936",
Fall = "rbxassetid://616005863",
Climb = "rbxassetid://616156119",
}

spilled5.ghost.Swim = "rbxassetid://133308483266208"
spilled5.ghost.SwimIdle = "rbxassetid://109346520324160"
spilled4.tbl31.Ghost = spilled5.ghost
local knight = { Idle = "rbxassetid://657568135" }
knight.Run = "rbxassetid://657564596"
knight.Walk = "rbxassetid://657552124"
knight.Jump = "rbxassetid://658409194"
knight.Fall = "rbxassetid://657600338"
knight.Climb = "rbxassetid://658360781"
knight.Swim = "rbxassetid://10921125160"
knight.SwimIdle = "rbxassetid://10921125935"
spilled4.tbl31.Knight = knight

local vampire = {
Idle = "rbxassetid://1083450166",
Run = "rbxassetid://1083462077",
}

vampire.Walk = "rbxassetid://1083473930"
vampire.Jump = "rbxassetid://1083455352"
vampire.Fall = "rbxassetid://1083443587"
vampire.Climb = "rbxassetid://1083439238"
vampire.Swim = "rbxassetid://10921324408"
vampire.SwimIdle = "rbxassetid://10921325443"
spilled4.tbl31.Vampire = vampire

spilled4.werewolf = {}
spilled4.werewolf.Idle = "rbxassetid://1083214717"
spilled4.werewolf.Run = "rbxassetid://1083216690"
spilled4.werewolf.Walk = "rbxassetid://1083178339"
spilled4.werewolf.Jump = "rbxassetid://1083218792"
spilled4.werewolf.Fall = "rbxassetid://1083189019"
spilled4.werewolf.Climb = "rbxassetid://1083182000"
spilled4.werewolf.Swim = "rbxassetid://10921340419"
spilled4.werewolf.SwimIdle = "rbxassetid://10921341319"
spilled4.tbl31.Werewolf = spilled4.werewolf

spilled5.zombie = {
Idle = "rbxassetid://616160636",
Run = "rbxassetid://616163682",
Walk = "rbxassetid://616168032",
Jump = "rbxassetid://616161997",
Fall = "rbxassetid://616157476",
Climb = "rbxassetid://616156119",
Swim = "rbxassetid://10921352344",
SwimIdle = "rbxassetid://10921353442",
}

spilled4.tbl31.Zombie = spilled5.zombie

spilled4.bold = {
Idle = "rbxassetid://16738334710",
Run = "rbxassetid://16738337225",
Walk = "rbxassetid://16738340646",
}

spilled4.bold.Jump = "rbxassetid://16738336650"
spilled4.bold.Fall = "rbxassetid://16738333171"
spilled4.bold.Climb = "rbxassetid://16738332169"
spilled4.bold.Swim = "rbxassetid://16738339158"
spilled4.bold.SwimIdle = "rbxassetid://16738339817"
spilled4.tbl31.Bold = spilled4.bold

local adidas = {
Idle = "rbxassetid://18537371272",
Run = "rbxassetid://18537384940",
Walk = "rbxassetid://18537392113",
}

adidas.Jump = "rbxassetid://18537380791"
adidas.Fall = "rbxassetid://18537367238"
adidas.Climb = "rbxassetid://18537363391"
adidas.Swim = "rbxassetid://18537389531"
adidas.SwimIdle = "rbxassetid://18537387180"
spilled4.tbl31.Adidas = adidas
spilled4.catwalk = {}
spilled4.catwalk.Idle = "rbxassetid://94970088341563"
spilled4.catwalk.Run = "rbxassetid://81024476153754"
spilled4.catwalk.Walk = "rbxassetid://109168724482748"
spilled4.catwalk.Jump = "rbxassetid://116936326516985"
spilled4.catwalk.Fall = "rbxassetid://119377220967554"
spilled4.catwalk.Climb = "rbxassetid://92294537340807"
spilled4.catwalk.Swim = "rbxassetid://134591743181628"
spilled4.catwalk.SwimIdle = "rbxassetid://98854111361360"
spilled4.tbl31.Catwalk = spilled4.catwalk

spilled5.walmart = {
Idle = "rbxassetid://18747063918",
Run = "rbxassetid://18747070484",
Walk = "rbxassetid://18747074203",
Jump = "rbxassetid://18747069148",
Fall = "rbxassetid://18747062535",
Climb = "rbxassetid://18747060903",
}

spilled5.walmart.Swim = "rbxassetid://18747073181"
spilled5.walmart.SwimIdle = "rbxassetid://18747071682"
spilled4.tbl31.Walmart = spilled5.walmart
spilled4.wicked = { Idle = "rbxassetid://76049494037641" }
spilled4.wicked.Run = "rbxassetid://72301599441680"
spilled4.wicked.Walk = "rbxassetid://92072849924640"
spilled4.wicked.Jump = "rbxassetid://104325245285198"
spilled4.wicked.Fall = "rbxassetid://121152442762481"
spilled4.wicked.Climb = "rbxassetid://131326830509784"
spilled4.wicked.Swim = "rbxassetid://99384245425157"
spilled4.wicked.SwimIdle = "rbxassetid://113199415118199"
spilled4.tbl31.Wicked = spilled4.wicked

spilled4.tbl31.NFL = {
Idle = "rbxassetid://74451233229259",
Run = "rbxassetid://117333533048078",
Walk = "rbxassetid://110358958299415",
Jump = "rbxassetid://119846112151352",
Fall = "rbxassetid://129773241321032",
Climb = "rbxassetid://134630013742019",
Swim = "rbxassetid://132697394189921",
SwimIdle = "rbxassetid://79090109939093",
}

local pirate = {
Idle = "rbxassetid://750782770",
Run = "rbxassetid://750783738",
}

pirate.Walk = "rbxassetid://750785693"
pirate.Jump = "rbxassetid://750782230"
pirate.Fall = "rbxassetid://750780242"
pirate.Climb = "rbxassetid://750779899"
pirate.Swim = "rbxassetid://750784579"
pirate.SwimIdle = "rbxassetid://750785176"
spilled4.tbl31.Pirate = pirate

spilled4.tbl31.Adidas2 = {
Idle = "rbxassetid://102357151005774",
Run = "rbxassetid://82598234841035",
Walk = "rbxassetid://122150855457006",
Jump = "rbxassetid://75290611992385",
Fall = "rbxassetid://98600215928904",
Climb = "rbxassetid://88763136693023",
Swim = "rbxassetid://133308483266208",
SwimIdle = "rbxassetid://109346520324160",
}

local animals = {
Idle = "rbxassetid://102357151005774",
Run = "rbxassetid://87721497492370",
}

animals.Walk = "rbxassetid://122150855457006"
animals.Jump = "rbxassetid://75290611992385"
animals.Fall = "rbxassetid://98600215928904"
animals.Climb = "rbxassetid://88763136693023"
animals.Swim = "rbxassetid://133308483266208"
animals.SwimIdle = "rbxassetid://109346520324160"
spilled4.tbl31.Animals = animals
spilled4.aura = {}
spilled4.aura.Idle = "rbxassetid://114191137265065"
spilled4.aura.Run = "rbxassetid://118320322718866"
spilled4.aura.Walk = "rbxassetid://83842218823011"
spilled5.n115 = bit32.band(t5497_6457_1[1], 65535)
spilled5.n116 = bit32.rshift(t5497_6457_1[1], 16)
spilled4.aura.Jump = "rbxassetid://109996626521204"
spilled4.aura.Fall = "rbxassetid://95603166884636"
spilled4.aura.Climb = "rbxassetid://97824616490448"
spilled4.aura.Swim = "rbxassetid://134530128383903"
spilled4.aura.SwimIdle = "rbxassetid://94922130551805"
spilled4.tbl31.Aura = spilled4.aura

spilled5.wicked2 = {
Idle = "rbxassetid://132238900951109",
Run = "rbxassetid://135515454877967",
Walk = "rbxassetid://73718308412641",
Jump = "rbxassetid://78508480717326",
Fall = "rbxassetid://78147885297412",
Climb = "rbxassetid://129447497744818",
}

spilled5.wicked2.Swim = "rbxassetid://110657013921774"
spilled5.wicked2.SwimIdle = "rbxassetid://129183123083281"
spilled4.tbl31.Wicked2 = spilled5.wicked2

local unboxed = {
Idle = "rbxassetid://138183121662404",
Run = "rbxassetid://134824450619865",
}

unboxed.Walk = "rbxassetid://90478085024465"
unboxed.Jump = "rbxassetid://121454505477205"
unboxed.Fall = "rbxassetid://94788218468396"
unboxed.Climb = "rbxassetid://121145883950231"
unboxed.Swim = "rbxassetid://105962919001086"
unboxed.SwimIdle = "rbxassetid://129126268464847"
spilled4.tbl31.Unboxed = unboxed
local ud = { Idle = "rbxassetid://3303162549" }
ud.Run = "rbxassetid://3236836670"
ud.Walk = "rbxassetid://3303162967"
ud.Jump = "rbxassetid://10921263860"
ud.Fall = "rbxassetid://10921262864"
ud.Climb = "rbxassetid://10921257536"
ud.Swim = "rbxassetid://10921264784"
ud.SwimIdle = "rbxassetid://10921265698"
spilled4.tbl31.Ud = ud

local toilet = {
Idle = "rbxassetid://4417978624",
Run = "rbxassetid://4417979645",
Walk = "rbxassetid://10921269718",
}

toilet.Jump = "rbxassetid://10921263860"
toilet.Fall = "rbxassetid://10921262864"
toilet.Climb = "rbxassetid://10921257536"
toilet.Swim = "rbxassetid://10921264784"
toilet.SwimIdle = "rbxassetid://10921265698"
spilled4.tbl31.Toilet = toilet

spilled5.gm = {
Idle = "rbxassetid://96439737641086",
Run = "rbxassetid://101925097435036",
Walk = "rbxassetid://85809016093530",
Jump = "rbxassetid://74159004634379",
Fall = "rbxassetid://98070939608691",
Climb = "rbxassetid://108236155509584",
}

spilled5.gm.Swim = "rbxassetid://83003487432457"
spilled5.gm.SwimIdle = "rbxassetid://112946194103503"
spilled4.tbl31.Gm = spilled5.gm

local kat = {
Idle = "rbxassetid://72329200359275",
Run = "rbxassetid://73117360545482",
}

kat.Walk = "rbxassetid://99182913548783"
kat.Jump = "rbxassetid://103632305262747"
kat.Fall = "rbxassetid://127802717128367"
kat.Climb = "rbxassetid://106213237973858"
kat.Swim = "rbxassetid://134148268480210"
kat.SwimIdle = "rbxassetid://138619485942849"
spilled4.tbl31.Kat = kat

local oldschool = {
Idle = "rbxassetid://10921232093",
Run = "rbxassetid://10921240218",
}

oldschool.Walk = "rbxassetid://10921244891"
oldschool.Jump = "rbxassetid://10921242013"
oldschool.Fall = "rbxassetid://10921241244"
oldschool.Climb = "rbxassetid://10921229866"
oldschool.Swim = "rbxassetid://10921243048"
oldschool.SwimIdle = "rbxassetid://10921244018"
spilled4.tbl31.Oldschool = oldschool
spilled5.n117 = bit32.band(t5777_6756_1[1], 65535)
spilled5.n118 = bit32.band(60342 * spilled5.n117 + bit32.lshift(bit32.band(60342 * bit32.rshift(t5777_6756_1[1], 16) + 62307 * spilled5.n117, 65535), 16), 4294967295)
spilled4.humanoid = {}
spilled5.idle = { Folder = "idle" }
spilled5.idle.Children = { "Animation1", "Animation2" }
spilled4.humanoid.Idle = spilled5.idle
spilled5.run = { Folder = "run" }
spilled5.run.Children = { "RunAnim" }
spilled4.humanoid.Run = spilled5.run
spilled4.humanoid.Walk = { Folder = "walk", Children = { "WalkAnim" } }
spilled4.humanoid.Jump = { Folder = "jump", Children = { "JumpAnim" } }
spilled4.humanoid.Fall = { Folder = "fall", Children = { "FallAnim" } }
spilled5.climb = { Folder = "climb" }
spilled5.climb.Children = { "ClimbAnim" }
spilled4.humanoid.Climb = spilled5.climb

spilled5.swim = { Folder = "swim", Children = { "Swim" } }
spilled4.humanoid.Swim = spilled5.swim
spilled5.swimIdle = { Folder = "swimidle" }
spilled5.swimIdle.Children = { "SwimIdleAnim" }
spilled4.humanoid.SwimIdle = spilled5.swimIdle
spilled5.n119 = bit32.band(t3431_6907_1[1], 65535)
spilled5.n120 = bit32.rshift(t3431_6907_1[1], 16)
spilled5.n121 = bit32.band(t3431_6907_2[1], 65535)
spilled5.n122 = bit32.band(spilled5.n119 * spilled5.n121 + bit32.lshift(bit32.band(spilled5.n119 * bit32.rshift(t3431_6907_2[1], 16) + spilled5.n120 * spilled5.n121, 65535), 16), 4294967295)

local function fn36(text, arg)
if not text then
return nil
end

if text:sub(1, 13) == "rbxassetid://" or text:match("^%d+$") then
return "rbxassetid://" .. text:match("%d+")
end
local tbl35 = spilled4.tbl31[text]
if not tbl35 then
return nil
end
local text2 = tbl35[arg]
if not text2 then
return nil
end

if text2:sub(1, 13) == "rbxassetid://" then
return text2
end
return "rbxassetid://" .. text2
end

local function ciderApplyAnimationChanger(instance4, arg)
local animationChanger = fn().Utilities["Animation Changer"]
if not arg and not animationChanger.Enabled then
return
end
local animate = instance4:FindFirstChild("Animate")
if not animate then
return
end
local humanoid2 = instance4:FindFirstChildOfClass("Humanoid")
if not humanoid2 then
return
end
local animations3 = animationChanger.Animations or {}

for k, v16 in next, spilled4.humanoid, nil do
local v17 = animations3[k]

if v17 then
local animationId = fn36(v17, k)

if animationId then
local instance5 = animate:FindFirstChild(v16.Folder)

if instance5 then
for _, v18 in next, v16.Children, nil do
local instance6 = instance5:FindFirstChild(v18)

if instance6 and instance6:IsA("Animation") then
instance6.AnimationId = animationId
end
end
end
end
end
end

for _, v16 in next, humanoid2:GetPlayingAnimationTracks() do
local function fn37()
v16:Stop(0)
end

pcall(fn37)
end

local function fn37()
local animate2 = instance4:FindFirstChild("Animate")

if animate2 then
animate2.Disabled = true
animate2.Disabled = false
end
end

pcall(fn37)
end

shared.__CiderApplyAnimationChanger = ciderApplyAnimationChanger

if fn().Utilities["Animation Changer"].Enabled then
if not localPlayer.Character then
error("The Forest Deobfuscator ErrorID - contact MrHavoc on Discord: 16e2d9010f")
end

local function fn37()
ciderApplyAnimationChanger(localPlayer.Character)
end

task.delay(0.5, fn37)

TrackConn(localPlayer.CharacterAdded:Connect(function(character)
if type(462096289) == "table" then
end

task.delay(1, function()
ciderApplyAnimationChanger(character)
end)
end))
end

spilled5.v16 = fn()

if spilled5.v16.Utilities["Hitbox Expander"].Enabled then
local function fn38(part)
if not part then
return
end
part.Size = Vector3New(2, 2, 1)
part.Transparency = 1
part.Material = Enum.Material.Plastic
part.BrickColor = BrickColor.new("Medium stone grey")
end

TrackConn(RunService.Heartbeat:Connect(function()
local hitboxExpander = fn().Utilities["Hitbox Expander"]

if not hitboxExpander.Enabled then
for _, player in next, Players:GetPlayers() do
if player ~= localPlayer then
local instance4 = player.Character
instance4 = instance4 and instance4:FindFirstChild("HumanoidRootPart")

if instance4 then
fn38(instance4)
end
end
end

return
end

local size = hitboxExpander.Size
size = size or 8
local targetOnly = hitboxExpander["Target Only"]
local visualize = hitboxExpander.Visualize
local silent = targetOnly and (State.Targets.Silent or State.Targets.Triggerbot or State.Targets.Aimbot)

for _, player in next, Players:GetPlayers() do
if player ~= localPlayer then
local character = player.Character

if character then
local humanoidRootPart = character:FindFirstChild("HumanoidRootPart")

if humanoidRootPart then
if targetOnly and silent ~= player then
fn38(humanoidRootPart)
else
humanoidRootPart.Size = Vector3New(size, size, size)
humanoidRootPart.CanCollide = false

if visualize then
humanoidRootPart.Transparency = 0.5
humanoidRootPart.BrickColor = BrickColor.new("Really black")
humanoidRootPart.Material = Enum.Material.SmoothPlastic
else
humanoidRootPart.Transparency = 1
humanoidRootPart.Material = Enum.Material.Plastic
humanoidRootPart.BrickColor = BrickColor.new("Medium stone grey")
end
end
end
end
end
end
end))
end

spilled3.fn37 = function(instance4, humanoid2, arg)
local tool = instance4 and instance4:FindFirstChildOfClass("Tool")
local flag3 = false
local flag4 = false

if tool then
local name2 = tool.Name
local text = string.lower(name2)
flag3 = name2 == "[Knife]"
flag3 = flag3 or text:find("knife") ~= nil
local ammo = tool:FindFirstChild("Ammo")

if ammo and ammo.Value == 0 then
flag4 = true
else
local reloading = tool:FindFirstChild("Reloading")

if reloading and reloading.Value then
flag4 = true
end
end
end

instance4 = instance4 and instance4:FindFirstChild("BodyEffects")

if instance4 then
local reload3 = instance4:FindFirstChild("Reload")

if reload3 and reload3.Value == true then
flag4 = true
end
end

local flag5 = humanoid2 and humanoid2.Health > 0 and humanoid2.Health <= 25
local str2

if flag3 then
str2 = "Knife"
elseif flag5 then
str2 = "Low Health"
elseif flag4 then
str2 = "Reload"
else
local isShooting = State.IsShooting
str2 = "Normal"

if isShooting then
str2 = "Shooting"
end
end

local v17 = (arg and arg.Conditions or {})[str2]
if v17 and v17.Enabled == false then
return "Normal"
end
return str2
end

local function fn38(character)
if not character then
return
end
local humanoid2 = character:FindFirstChildOfClass("Humanoid")
if not humanoid2 then
return
end
local jumpPower = humanoid2.JumpPower
local fn39 = TrackConn

fn39(humanoid2:GetPropertyChangedSignal("JumpPower"):Connect(function()
if not fn().Movement["No Jump Cooldown"] then
return
end

if humanoid2.JumpPower == 0 then
local jumpModifications = fn().Movement["Jump Modifications"]

if jumpModifications.Enabled and State.JumpModificationsActive and not jumpModifications["Spiderman Mode"] then
local v17 = spilled3.fn37(character, humanoid2, jumpModifications)
local v18 = (jumpModifications.Conditions or {})[v17]
local multiplier = v18 and v18.Enabled ~= false and v18.Multiplier or 1
local values = jumpModifications.Values or jumpModifications
local flag3 = jumpModifications.Mode == "Multiplier"

if flag3 then
flag3 = (values.Multiplier or 1) * 100
end

humanoid2.JumpPower = (flag3 or values.Number or 50) * multiplier
else
humanoid2.JumpPower = jumpPower
end
end
end))
end

if localPlayer.Character then
fn38(localPlayer.Character)
end

TrackConn(localPlayer.CharacterAdded:Connect(fn38))

local function fn39()
local character = localPlayer.Character
local humanoid2 = character and character:FindFirstChildOfClass("Humanoid")
if not humanoid2 then
return
end
local speedModifications = fn().Movement["Speed Modifications"]

if State.SpeedModificationHumanoid ~= humanoid2 then
fn5(State)
end

if not speedModifications.Enabled or not State.SpeedModificationsActive then
fn5(State)
return
end

if not State.SpeedModificationHumanoid then
State.SpeedModificationHumanoid = humanoid2
State.OriginalWalkSpeed = humanoid2.WalkSpeed
end

local v17 = (speedModifications.Conditions or {})[spilled3.fn37(character, humanoid2, speedModifications)]
local multiplier = v17 and v17.Enabled ~= false and v17.Multiplier or 1
local v18 = speedModifications.Values
v18 = v18 or speedModifications

if speedModifications.Mode == "Multiplier" then
humanoid2.WalkSpeed = (v18.Multiplier or 1) * 100 * multiplier
else
local number = v18.Number
humanoid2.WalkSpeed = (number or 16) * multiplier
end
end

TrackConn(RunService.RenderStepped:Connect(fn39))

local function fn40(character)
if not character then
return
end
local humanoid2 = character:FindFirstChildOfClass("Humanoid") or character:WaitForChild("Humanoid", 10)
if not humanoid2 then
return
end
local jumpPower = humanoid2.JumpPower
local v17 = RaycastParamsNew()
v17.FilterType = EnumExclude
v17.FilterDescendantsInstances = { character }

local function fn41(part)
local position = part.Position
local cFrame = part.CFrame

for _, v18 in next, {
cFrame.LookVector,
-cFrame.LookVector,
cFrame.RightVector,
-cFrame.RightVector,
(cFrame.LookVector + cFrame.RightVector).Unit,
(cFrame.LookVector - cFrame.RightVector).Unit,
(-cFrame.LookVector + cFrame.RightVector).Unit,
(-cFrame.LookVector - cFrame.RightVector).Unit,
}, nil do
if Workspace:Raycast(position, v18 * 5, v17) then
return true
end
end

return false
end

local function fn42()
error("The Forest Deobfuscator ErrorID - contact MrHavoc on Discord: b39a950284")
end

local connection
local flag3 = false

connection = TrackConn(RunService.RenderStepped:Connect(function()
if not character.Parent then
connection:Disconnect()
return
end
local jumpModifications = fn().Movement["Jump Modifications"]

if not jumpModifications.Enabled or not State.JumpModificationsActive or jumpModifications["Spiderman Mode"] then
if flag3 then
humanoid2.JumpPower = jumpPower
flag3 = false
end

return
end

humanoid2.UseJumpPower = true
fn42()
LPH_CRASH()
end))

local connection2
local n123 = 0

connection2 = TrackConn(UserInputService.JumpRequest:Connect(function()
if not character.Parent then
connection2:Disconnect()
return
end
local jumpModifications = fn().Movement["Jump Modifications"]
local flag4 = not jumpModifications.Enabled
if flag4 or not State.JumpModificationsActive or not jumpModifications["Spiderman Mode"] then
return
end
local humanoidRootPart = character:FindFirstChild("HumanoidRootPart")
if not humanoidRootPart or humanoid2.FloorMaterial ~= EnumAir or Tick() - n123 < 0.3 or not fn41(humanoidRootPart) then
return
end
n123 = Tick()
humanoid2.UseJumpPower = true
humanoid2.JumpPower = fn42()
humanoid2:ChangeState(EnumJumping)
local connection3

connection3 = TrackConn(humanoid2.StateChanged:Connect(function(old, new)
if new == EnumFreefall or new == EnumLanded then
connection3:Disconnect()
humanoid2.JumpPower = jumpPower
end
end))
end))
end

if localPlayer.Character then
fn40(localPlayer.Character)
end

TrackConn(localPlayer.CharacterAdded:Connect(fn40))

spilled3.fn35 = function()
return fn().Utilities["Skin Changer"]
end

if type(getgenv) == "function" then
if getgenv().__scAppliedSkins then
error("The Forest Deobfuscator ErrorID - contact MrHavoc on Discord: 4ab25c0f09")
end

if getgenv().__scKnifeData then
error("The Forest Deobfuscator ErrorID - contact MrHavoc on Discord: f8940a9ac0")
end
end

spilled4.scAppliedSkins = {}
spilled4.scKnifeData = {}
spilled3.tbl32 = {}
spilled3.tbl33 = {}

if type(getgenv) == "function" then
getgenv().__scAppliedSkins = spilled4.scAppliedSkins
getgenv().__scKnifeData = spilled4.scKnifeData
end

spilled4.tbl34 = {}

spilled4.instance4 = CachedSkinAssets
spilled4.skinModules = ReplicatedStorage:FindFirstChild("SkinModules")

task.spawn(function()
if not spilled4.skinModules then
local ok, result = pcall(function()
return ReplicatedStorage:WaitForChild("SkinModules", 3)
end)

if ok and result then
spilled4.skinModules = result
end
end

local skinModules3 = spilled4.skinModules

if spilled4.skinModules then
skinModules3 = typeof(spilled4.skinModules) == "Instance"
end

if skinModules3 and spilled4.skinModules:IsA("ModuleScript") then
local ok, result = pcall(require, spilled4.skinModules)
if ok and type(result) == "table" then
spilled4.skinModules2 = result
return
end
end

local fn50 = type(game.HttpGet) == "function" and function(arg)
return game:HttpGet(arg)
end

local flag3

if fn50 then
flag3 = fn50
else
flag3 = type(getgenv) == "function"

if flag3 then
flag3 = getgenv().http_request
end

flag3 = flag3 and function(arg)
local body = getgenv().http_request({ Url = arg, Method = "GET" })

if body then
body = body.Body
end

return body
end
end

if not flag3 then
flag3 = type(getgenv) == "function" and getgenv().request

if flag3 then
flag3 = function(arg)
local v17 = getgenv().request({ Url = arg, Method = "GET" })
return v17 and v17.Body
end
end
end

if flag3 then
local ok, source = pcall(flag3, "https://pastebin.com/raw/0uZ107WE")

if ok and source then
local chunk = loadstring(source)

if chunk then
local ok2, result = pcall(chunk)

if ok2 and type(result) == "table" then
spilled4.skinModules2 = result
elseif ok2 and shared.skin_modules and next(shared.skin_modules) then
spilled4.skinModules2 = shared.skin_modules
end
end
end
end

local wait2 = task.wait
wait2(0.5)

if spilled4.skinModules2 then
local v17 = spilled3.fn35()

if v17 and v17.Enabled then
local skins2 = v17.Skins

local function fn51(instance5)
if not instance5 then
return
end
local children, v18 = instance5:GetChildren()

for _, instance6 in next, children, v18 do
if instance6:IsA("Tool") then
local text = skins2[instance6.Name]

if not text then
local str2 = instance6.Name:gsub("%[", ""):gsub("%]", "")
text = skins2["[" .. str2 .. "]"]
end

if text and text ~= "" and text ~= "None" then
pcall(function()
(nil)(instance6)
end)

spilled4.tbl34[instance6] = nil

pcall(function()
ProcessTool(instance6)
end)
end
end
end
end

pcall(function()
fn51(localPlayer.Character)
end)

pcall(function()
fn51(localPlayer:FindFirstChild("Backpack"))
end)
end
end
end)

spilled3.fn41 = function(text)
local str2 = text:gsub(" ", "")
local flag3 = str2 == "GoldenAgeTanto" or str2 == "GPO-Knife" or str2 == "GPO-KnifePrestige" or str2 == "Heaven" or str2 == "LoveKukri"

if not flag3 then
flag3 = str2 == "PurpleDagger"
end

flag3 = flag3 or str2 == "BlueDagger" or str2 == "GreenDagger"

if not flag3 then
flag3 = str2 == "RedDagger"
end

return flag3
end

spilled3.fn42 = function(instance5)
local v17 = spilled4.scKnifeData[instance5]

if v17 then
if v17.conns then
for _, connection in next, v17.conns, nil do
if connection then
connection:Disconnect()
end
end

v17.conns = nil
end

if v17.track then
v17.track:Stop()
v17.track:Destroy()
v17.track = nil
end

if v17.welds then
for _, instance6 in next, v17.welds, nil do
if instance6 then
instance6:Destroy()
end
end
end

if v17.sounds then
for _, instance6 in next, v17.sounds, nil do
if instance6 and instance6.Parent then
instance6:Destroy()
end
end
end
end

local default2 = instance5:FindFirstChild("Default")

if default2 then
for _, instance6 in next, default2:GetChildren() do
if instance6.Name == "Handle.R" or instance6:IsA("Model") or instance6:IsA("BasePart") and instance6.Name ~= "Default" then
instance6:Destroy()
end
end

default2.Transparency = 0
end

for _, instance6 in next, instance5:GetChildren() do
if (instance6:IsA("Model") or instance6:IsA("MeshPart")) and instance6 ~= default2 and instance6.Name ~= "Handle" then
instance6:Destroy()
end
end

spilled4.scKnifeData[instance5] = nil
end

spilled3.fn43 = function(instance5, instance6, name2)
if not spilled3.fn41(name2) or instance6.Parent ~= instance5 then
return
end
local humanoid2 = instance5:FindFirstChild("Humanoid")
local rightHand = instance5:FindFirstChild("RightHand")
if not humanoid2 or not rightHand then
return
end
local v17 = spilled4.scKnifeData[instance6]

if v17 and v17.welds and #v17.welds > 0 then
local handleR = instance6:FindFirstChild("Default") and instance6:FindFirstChild("Default"):FindFirstChild("Handle.R")

if handleR and handleR.Parent then
local motor6D = handleR:FindFirstChildOfClass("Motor6D")

if motor6D then
motor6D.Part0 = rightHand
end

local default2 = instance6:FindFirstChild("Default")

if default2 then
default2.Transparency = 1

for _, instance7 in next, default2:GetChildren() do
if (instance7:IsA("Model") or instance7:IsA("MeshPart")) and instance7.Name ~= name2 then
instance7:Destroy()
end
end
end

for _, instance7 in next, instance6:GetChildren() do
if (instance7:IsA("Model") or instance7:IsA("MeshPart")) and instance7 ~= default2 and instance7.Name ~= "Handle" and instance7.Name ~= name2 then
instance7:Destroy()
end
end

local animator = humanoid2:FindFirstChildOfClass("Animator")

if animator then
local str2 = name2:gsub(" ", "")
local animationId, soundId

if str2 == "GoldenAgeTanto" then
animationId = "rbxassetid://13473404819"
soundId = "rbxassetid://5917819099"
elseif str2 == "GPO-Knife" or str2 == "GPO-KnifePrestige" then
animationId = "rbxassetid://14014278925"
soundId = "rbxassetid://4604390759"
elseif str2 == "Heaven" then
animationId = "rbxassetid://14500266726"
soundId = "rbxassetid://14489860007"
elseif str2 == "PurpleDagger" then
animationId = "rbxassetid://17824999722"
soundId = "rbxassetid://17822743153"
elseif str2 == "BlueDagger" then
animationId = "rbxassetid://17824995184"
soundId = "rbxassetid://17822737046"
elseif str2 == "GreenDagger" then
animationId = "rbxassetid://17825004320"
soundId = "rbxassetid://17822741762"
else
animationId = nil
soundId = nil

if str2 == "RedDagger" then
animationId = "rbxassetid://17825008844"
soundId = "rbxassetid://17822952417"
end
end

if animationId then
if v17.track then
v17.track:Stop()
v17.track:Destroy()
v17.track = nil
end

local animation = Instance.new("Animation")
animation.AnimationId = animationId
local animation2 = animator:LoadAnimation(animation)
animation2.Looped = false
animation2:Play()
v17.track = animation2
animation:Destroy()

animation2.Ended:Once(function()
if v17.track == animation2 then
v17.track = nil
end

animation2:Destroy()
end)
end

if soundId then
local new = Instance.new
local sound = new("Sound")
sound.SoundId = soundId
sound.Parent = Workspace
sound:Play()
local insert = table.insert
local sounds = v17.sounds
insert(sounds, sound)

sound.Ended:Connect(function()
sound:Destroy()
end)
end
end

return
end
end

spilled3.fn42(instance6)
local scKnifeData2 = spilled4.scKnifeData
local tbl35 = { track = nil }
tbl35.welds = {}
tbl35.sounds = {}
scKnifeData2[instance6] = tbl35
local v18 = spilled4.scKnifeData[instance6]
local default2 = instance6:FindFirstChild("Default")
if not default2 then
return
end
default2.Transparency = 1
local knives = spilled4.skinModules and spilled4.skinModules:FindFirstChild("Knives")
if not knives then
return
end
local instance7 = knives:FindFirstChild(name2)
if not instance7 then
return
end
local clone = instance7:Clone()
clone.Name = name2
local part = Instance.new("Part")
part.Name = "Handle.R"
part.Transparency = 1
part.CanCollide = false
part.Anchored = false
part.Size = Vector3New(0.001, 0.001, 0.001)
part.Massless = true
part.Parent = default2
local motor6D = Instance.new("Motor6D")
motor6D.Name = "Handle.R"
motor6D.Part0 = rightHand
motor6D.Part1 = part
motor6D.Parent = part
local str2 = name2:gsub(" ", "")
local c0, animationId, soundId

if str2 == "GoldenAgeTanto" then
local num = CFrameNew(0, -0.2, -1.2)
local cframe3 = CFrame.Angles
local num2 = MathRad(90)
local num3 = MathRad(263.7)
local fn50 = MathRad
c0 = num * cframe3(num2, num3, fn50(180))
animationId = "rbxassetid://13473404819"
soundId = "rbxassetid://5917819099"
elseif str2 == "GPO-Knife" or str2 == "GPO-KnifePrestige" then
local num = CFrameNew(0, -0.32, -1.07)
local cframe3 = CFrame.Angles
local num2 = MathRad(90)
local fn50 = MathRad
c0 = num * cframe3(num2, fn50(-97.4), MathRad(90))
animationId = "rbxassetid://14014278925"
soundId = "rbxassetid://4604390759"
elseif str2 == "Heaven" then
local cframe3 = CFrame.Angles
local fn50 = MathRad
c0 = CFrameNew(-0.02, -0.82, 0.2) * cframe3(MathRad(64.42), MathRad(3.79), fn50(0))
animationId = "rbxassetid://14500266726"
soundId = "rbxassetid://14489860007"
elseif str2 == "LoveKukri" then
local cframe3 = CFrame.Angles
local fn50 = MathRad
c0 = CFrameNew(-0.14, 0.14, -1.62) * cframe3(MathRad(-90), MathRad(180), fn50(-4.97))
animationId = nil
soundId = nil
elseif str2 == "PurpleDagger" then
local num = CFrameNew(-0.13, -0.24, -1.8)
local cframe3 = CFrame.Angles
local num2 = MathRad(89.05)
local fn50 = MathRad
local fn51 = MathRad
c0 = num * cframe3(num2, fn50(96.63), fn51(180))
animationId = "rbxassetid://17824999722"
soundId = "rbxassetid://17822743153"
elseif str2 == "BlueDagger" then
local fn50 = CFrameNew
local num = fn50(-0.13, -0.24, -1.8)
local fn51 = MathRad
local cframe3 = CFrame.Angles(MathRad(89.05), MathRad(96.63), fn51(180))
c0 = num * cframe3
animationId = "rbxassetid://17824995184"
soundId = "rbxassetid://17822737046"
elseif str2 == "GreenDagger" then
local cframe3 = CFrame.Angles
local fn50 = MathRad
c0 = CFrameNew(-0.13, -0.24, -1.07) * cframe3(MathRad(89.05), MathRad(96.63), fn50(180))
animationId = "rbxassetid://17825004320"
soundId = "rbxassetid://17822741762"
else
c0 = nil
animationId = nil
soundId = nil

if str2 == "RedDagger" then
local num = CFrameNew(-0.13, -0.24, -1.07)
local cframe3 = CFrame.Angles
local fn50 = MathRad
local num2 = fn50(89.05)
local fn51 = MathRad
c0 = num * cframe3(num2, MathRad(96.63), fn51(180))
animationId = "rbxassetid://17825008844"
soundId = "rbxassetid://17822952417"
end
end

if not c0 then
return
end

if clone:IsA("Model") then
if not clone.PrimaryPart then
for _, instance8 in next, clone:GetChildren() do
if instance8:IsA("BasePart") then
clone.PrimaryPart = instance8
break
end
end
end

if clone.PrimaryPart then
for _, part2 in next, clone:GetDescendants() do
if part2:IsA("BasePart") then
part2.CanCollide = false
part2.Massless = true
part2.Anchored = false
local weld = Instance.new("Weld")
weld.Part0 = part
weld.Part1 = part2
weld.C0 = c0
weld.C1 = part2.CFrame:ToObjectSpace(clone.PrimaryPart.CFrame)
weld.Parent = part2
table.insert(v18.welds, weld)
end
end
end

clone.Parent = default2
elseif clone:IsA("BasePart") then
clone.CanCollide = false
clone.Massless = true
clone.Anchored = false
clone.Parent = default2
local weld = Instance.new("Weld")
weld.Part0 = part
weld.Part1 = clone
weld.C0 = c0
weld.Parent = clone
local insert = table.insert
insert(v18.welds, weld)
end

local animator = humanoid2:FindFirstChildOfClass("Animator")

if not animator then
animator = Instance.new("Animator")
animator.Parent = humanoid2
end

if animationId then
local animation = Instance.new("Animation")
animation.AnimationId = animationId
local animation2 = animator:LoadAnimation(animation)
animation2.Looped = false
animation2:Play()
v18.track = animation2
animation:Destroy()

local function fn50()
if v18.track == animation2 then
v18.track = nil
end

animation2:Destroy()
end

animation2.Ended:Once(fn50)
end

if soundId then
local sound = Instance.new("Sound")
sound.SoundId = soundId
sound.Parent = Workspace
sound:Play()
table.insert(v18.sounds, sound)

sound.Ended:Connect(function()
sound:Destroy()
end)

error("The Forest Deobfuscator ErrorID - contact MrHavoc on Discord: 0b82777aea")
end

v18.conns = v18.conns or {}

local function fn50()
if spilled4.scKnifeData[instance6] ~= v18 then
return
end

if default2 and default2.Parent then
default2.Transparency = 1

for _, instance8 in next, default2:GetChildren() do
local isModel = instance8:IsA("Model") or instance8:IsA("MeshPart")

if isModel then
local name3 = instance8.Name
isModel = name3 ~= name2
end

if isModel then
instance8:Destroy()
end
end
end

local children, v19 = instance6:GetChildren()

for _, instance8 in next, children, v19 do
if (instance8:IsA("Model") or instance8:IsA("MeshPart")) and instance8 ~= default2 and instance8.Name ~= "Handle" and instance8.Name ~= name2 then
instance8:Destroy()
end
end
end

local connection = instance6.ChildAdded:Connect(function(child)
local flag3 = (child:IsA("Model") or child:IsA("MeshPart")) and child ~= default2 and child.Name ~= "Handle"

if flag3 then
local name3 = child.Name
flag3 = name3 ~= name2
end

if flag3 then
task.defer(fn50)
end
end)

table.insert(v18.conns, connection)
local childAdded = default2.ChildAdded

local connection2 = childAdded:Connect(function(instance8)
local isModel = instance8:IsA("Model") or instance8:IsA("MeshPart")

if isModel then
isModel = instance8.Name ~= name2
end

if isModel then
task.defer(fn50)
end
end)

table.insert(v18.conns, connection2)

local function fn51()
local flag3 = spilled4.scKnifeData[instance6] == v18

if flag3 and default2.Transparency ~= 1 then
default2.Transparency = 1
end
end

local connection3 = default2:GetPropertyChangedSignal("Transparency"):Connect(fn51)
table.insert(v18.conns, connection3)
end

spilled3.fn44 = function()
if spilled4.skinModules2 then
return spilled4.skinModules2
end

if spilled4.skinModules and typeof(spilled4.skinModules) == "Instance" and spilled4.skinModules:IsA("ModuleScript") then
local ok, result = pcall(require, spilled4.skinModules)

if ok then
ok = type(result) == "table"
end

if ok then
spilled4.skinModules2 = result
end
end

local skinModules3 = not spilled4.skinModules2 and shared.skin_modules
local skinModules4

if skinModules3 then
skinModules4 = next(shared.skin_modules)
else
skinModules4 = skinModules3
end

if skinModules4 then
spilled4.skinModules2 = shared.skin_modules
end

if spilled4.skinModules2 then
for k, v17 in next, spilled3.tbl33, nil do
if k and k.Parent and v17 and v17 ~= "" and v17 ~= "None" then
task.defer(function()
spilled4.tbl34[k] = nil
ProcessTool(k)
end)
end

spilled3.tbl33[k] = nil
end
end

return spilled4.skinModules2
end

spilled2.fn45 = function(text, text2)
local tbl35 = spilled3.fn44()
if not tbl35 then
return nil
end
local tbl36 = tbl35[text] or tbl35["[" .. text:gsub("%[", ""):gsub("%]", "") .. "]"]
if not tbl36 then
return nil
end
local v17 = tbl36[text2] or tbl36[text2:gsub("-", " ")]

if not v17 then
local str2 = text2:gsub("-", "")
v17 = tbl36[str2]
end

return v17
end

local function fn50(arg, arg2)
if not spilled4.instance4 then
return nil
end
local gunShootSounds = spilled4.instance4:FindFirstChild("GunShootSounds")
if not gunShootSounds then
return nil
end
local instance5 = gunShootSounds:FindFirstChild(arg)
if not instance5 then
return nil
end
local instance6 = instance5:FindFirstChild(arg2)
if instance6 and instance6:IsA("StringValue") then
return instance6.Value
end
return nil
end

spilled4.fn46 = nil

spilled3.fn47 = function(instance5)
if not instance5 then
return nil
end

for _, instance6 in next, instance5:GetDescendants() do
if instance6:IsA("Sound") and (instance6.Name == "Shoot" or instance6.Name == "ShootSound") then
return instance6
end
end

return nil
end

spilled3.fn48 = function(instance5)
local v17 = spilled4.scAppliedSkins[instance5]
if not v17 then
return
end
local shootSound = spilled3.fn47(instance5)
if not shootSound then
return
end

if not v17.ShootSoundOriginals then
v17.ShootSoundOriginals = {}
end

if v17.ShootSoundOriginals[shootSound] == nil then
v17.ShootSoundOriginals[shootSound] = shootSound.SoundId
end

v17.ShootSound = shootSound
local soundId = fn50(instance5.Name, v17.SkinName)

if soundId and soundId ~= "" then
shootSound.SoundId = soundId
end
end

local function fn51(instance5, instance6, arg)
if type(0) ~= "number" then
end

if not instance5 or not instance6 then
return
end

local function fn52(arg2, num)
local bxor2 = bit32.bxor
local n123 = bit32.bxor(num % 4294967296 - num % 4294967296 % 1, 0)
bxor2(2439487574, n123)
return #arg2 == 0 or arg2 == "\0"
end

for _, instance7 in next, instance5:GetChildren() do
if instance7:IsA("MeshPart") and instance7 ~= instance6 and instance7 ~= arg and not fn52(instance7.Name, 237367316, 229648844) then
instance7:Destroy()
end
end

for _, instance7 in next, instance6:GetChildren() do
local isMeshPart = instance7:IsA("MeshPart")

if isMeshPart then
local name2 = instance7.Name
isMeshPart = not fn52(name2, 237367316, 41139669)
end

if isMeshPart then
instance7:Destroy()
end
end
end

spilled3.fn49 = function(instance5)
local v17 = spilled4.scAppliedSkins[instance5]
if not v17 then
return
end
local default2 = v17.Default
local flag3 = not default2
if flag3 or not default2.Parent then
return
end
local v18

if instance5 then
v18 = instance5:FindFirstChild("Handle")
else
v18 = instance5
end

fn51(instance5, default2, v18)

if v17.HideDefault then
local transparency = default2.Transparency

if transparency ~= 1 then
default2.Transparency = 1
end
else
if v17.DesiredTransparency ~= nil and default2.Transparency ~= v17.DesiredTransparency then
default2.Transparency = v17.DesiredTransparency
end

local flag4 = v17.DesiredTextureID ~= nil

if flag4 and default2.TextureID ~= v17.DesiredTextureID then
default2.TextureID = v17.DesiredTextureID
end
end
end

spilled3.fn52 = function(instance5)
if not instance5 or not spilled4.scAppliedSkins[instance5] then
return
end
spilled3.fn42(instance5)
local v17 = spilled4.scAppliedSkins[instance5]

if v17.Connections then
for _, connection in next, v17.Connections, nil do
if connection and connection.Connected then
connection:Disconnect()
end
end
end

local clonedChildren = v17.ClonedChildren or {}

for _, instance6 in next, clonedChildren, nil do
if instance6 and instance6.Parent then
instance6:Destroy()
end
end

if v17.Default and v17.Default.Parent then
local default2 = v17.Default

for _, instance6 in next, default2:GetChildren() do
if instance6.Name == "\0" then
instance6:Destroy()
end
end

v17.Default.Transparency = v17.OriginalTransparency or 0
v17.Default.TextureID = v17.OriginalTextureID or ""
end

if v17.ShootSoundOriginals then
for k, v18 in next, v17.ShootSoundOriginals, nil do
if k and k.Parent and v18 then
k.SoundId = v18
end
end
elseif v17.ShootSound and v17.OriginalShootSoundId then
v17.ShootSound.SoundId = v17.OriginalShootSoundId
end

local handle = instance5:FindFirstChild("Handle")

if handle then
handle:SetAttribute("SkinName", v17.OriginalSkinName or "")
end

spilled4.scAppliedSkins[instance5] = nil
end

local function fn53(arg, arg2)
if type(19664087) == "table" then
end

if not arg or spilled3.tbl32[arg] then
return
end
local tbl35 = spilled3.tbl32
tbl35[arg] = true

task.delay(0.35, function()
local v17 = spilled4.scAppliedSkins[arg]
if not v17 or v17.SkinName ~= arg2 then
return
end
spilled3.fn52(arg)
local fn54 = spilled4.fn46
fn54(arg, arg2)
end)
end

spilled4.fn46 = function(parent, text)
if not parent or spilled4.scAppliedSkins[parent] and spilled4.scAppliedSkins[parent].SkinName == text then
return
end
local handle = parent:FindFirstChild("Handle")
if not handle then
return
end
local default2 = parent:FindFirstChild("Default")

if not default2 or not default2:IsA("MeshPart") then
default2 = handle:FindFirstChildOfClass("MeshPart")

if not default2 then
for _, instance5 in next, parent:GetDescendants() do
if instance5:IsA("MeshPart") then
default2 = instance5
break
end
end
end
end

if not default2 then
return
end
local shootSound = spilled3.fn47(parent)

if spilled4.scAppliedSkins[parent] then
spilled3.fn52(parent)
end

local scAppliedSkins2 = spilled4.scAppliedSkins
local tbl35 = { SkinName = text }
tbl35.OriginalTextureID = default2.TextureID
tbl35.OriginalTransparency = default2.Transparency
tbl35.OriginalSkinName = handle:GetAttribute("SkinName") or ""
tbl35.Default = default2
tbl35.ShootSound = shootSound
tbl35.OriginalShootSoundId = shootSound and shootSound.SoundId or nil
local shootSoundOriginals = shootSound and { [shootSound] = shootSound.SoundId }

if not shootSoundOriginals then
shootSoundOriginals = {}
end

tbl35.ShootSoundOriginals = shootSoundOriginals
tbl35.ClonedChildren = {}
tbl35.Connections = {}
tbl35.DesiredTextureID = default2.TextureID
local transparency = default2.Transparency
tbl35.DesiredTransparency = transparency
tbl35.HideDefault = false
scAppliedSkins2[parent] = tbl35
handle:SetAttribute("SkinName", text)

local connection = handle:GetAttributeChangedSignal("SkinName"):Connect(function()
if handle:GetAttribute("SkinName") ~= text then
handle:SetAttribute("SkinName", text)
end
end)

local insert = table.insert
local connections = spilled4.scAppliedSkins[parent].Connections
insert(connections, connection)
local flag3 = parent.Name:lower():find("knife") ~= nil or parent.Name == "[Knife]"
local str2 = parent.Name:lower():sub(2, -2)
local fn54 = spilled2.fn45
local name2 = parent.Name
local part = fn54(name2, text)
local flag4 = not flag3
local flag5 = flag4 and part and type(part.TextureID) == "string" and part.TextureID ~= ""

if flag4 and not part then
spilled3.tbl33[parent] = text
task.defer(spilled3.fn44)
spilled3.fn48(parent)
return
end

if flag4 then
for _, instance5 in next, parent:GetChildren() do
if instance5:IsA("MeshPart") and instance5 ~= default2 and instance5 ~= handle then
instance5:Destroy()
end
end

for _, instance5 in next, default2:GetChildren() do
if instance5:IsA("MeshPart") then
instance5:Destroy()
end
end

default2.Transparency = spilled4.scAppliedSkins[parent].OriginalTransparency or 0
local originalTextureID = spilled4.scAppliedSkins[parent].OriginalTextureID
default2.TextureID = originalTextureID or ""
end

local flag6 = flag4 and part and part.TextureID and not flag5
local instance5

if flag6 then
local textureID = part.TextureID
instance5 = nil

if typeof(textureID) == "Instance" then
if textureID:IsA("MeshPart") then
instance5 = textureID
else
local isModel = textureID:IsA("Model") or textureID:IsA("Folder")
instance5 = nil

if isModel then
instance5 = textureID:GetChildren()
end
end
end
end

local flag7 = flag4 and not instance5

if flag7 then
flag7 = not flag5
end

if flag7 and spilled4.skinModules and typeof(spilled4.skinModules) == "Instance" then
local meshes = spilled4.skinModules:FindFirstChild("Meshes")

if meshes then
local v17 = meshes:FindFirstChild(text) or meshes:FindFirstChild(text:gsub(" ", "")) or meshes:FindFirstChild(text:gsub(" ", "_"))
local instance6

if v17 then
instance6 = v17
else
local v18 = meshes:FindFirstChild(text:gsub("-", " "))
instance6 = v18
end

instance6 = instance6 or meshes:FindFirstChild(text:gsub("-", ""))

if instance6 then
if instance6:IsA("MeshPart") then
instance5 = instance6
else
instance5 = instance6:GetChildren()
end
end
end

if not instance5 then
local gunModels = spilled4.skinModules:FindFirstChild("GunModels")

if gunModels then
local instance6 = gunModels:FindFirstChild(text) or gunModels:FindFirstChild("[" .. text .. "]") or gunModels:FindFirstChild(text:gsub("-", " ")) or gunModels:FindFirstChild(text:gsub("-", ""))

if instance6 then
if instance6:IsA("MeshPart") then
instance5 = instance6
elseif instance6:IsA("Model") then
instance5 = instance6:FindFirstChildOfClass("MeshPart")
end
end
end
end
end

local flag8 = instance5 and not flag3
local instance6

if flag8 then
if typeof(instance5) == "Instance" and instance5:IsA("MeshPart") then
instance6 = instance5
else
instance6 = nil

if type(instance5) == "table" then
instance6 = nil

for _, instance7 in next, instance5, nil do
if typeof(instance7) == "Instance" and instance7:IsA("MeshPart") then
local str3 = instance7.Name:lower()

if str3:find("rpg") and str2 == "rpg" or str3:find("aug") and str2 == "aug" or str3:find("tac") and str2 == "tacticalshotgun" or str3:find("rev") and str2 == "revolver" then
instance6 = instance7
break
else
local pos = str3:find("db") or str3:find("double")

if pos then
pos = str2 == "double-barrel sg"

if not pos then
pos = str2 == "double-barrelsg"
end
end

if pos or str3:find("rifle") and str2 == "rifle" or str3:find("flame") and str2 == "flamethrower" then
instance6 = instance7
break
else
instance6 = nil
end
end
else
instance6 = nil
end
end

if not instance6 then
for _, instance7 in next, instance5, nil do
if typeof(instance7) == "Instance" and instance7:IsA("MeshPart") then
instance6 = instance7
break
end
end
end
end
end
end

local flag9

if instance6 and not flag3 then
local clone = instance6:Clone()
clone.Anchored = false
clone.CanCollide = false
clone.CFrame = default2.CFrame
local cFrame = part and part.CFrame

if cFrame then
local cFrame2 = part.CFrame
cFrame = typeof(cFrame2) == "CFrame"
end

local cFrame2 = cFrame and part.CFrame or CFrame.new()
local weld = Instance.new("Weld")
weld.Part0 = clone
weld.Part1 = default2
weld.C0 = cFrame2:Inverse()
weld.Name = "\0"
weld.Parent = clone
clone.Name = "\0"
clone.Parent = parent
default2.Transparency = 1

if spilled4.scAppliedSkins[parent] then
local v17 = spilled4.scAppliedSkins[parent]
v17.HideDefault = true
local v18 = spilled4.scAppliedSkins[parent]
v18.DesiredTransparency = 1
spilled4.scAppliedSkins[parent].DesiredTextureID = spilled4.scAppliedSkins[parent].OriginalTextureID or ""
local insert2 = table.insert
local v19 = spilled4.scAppliedSkins[parent]
insert2(v19.ClonedChildren, clone)
end

flag9 = true
else
local part2 = not flag3 and part
flag9 = false

if part2 then
local textureID = part.TextureID

if textureID then
local flag10 = typeof(textureID) == "Instance"

if flag10 and textureID:IsA("MeshPart") then
local clone = textureID:Clone()
clone.Anchored = false
clone.CanCollide = false
clone.CFrame = default2.CFrame
clone.Name = "\0"
clone.Parent = parent
local cFrame = part.CFrame
local cFrame2 = cFrame and typeof(part.CFrame) == "CFrame" and part.CFrame or CFrame.new()
local weld = Instance.new("Weld")
weld.Part0 = clone
weld.Part1 = default2
weld.C0 = cFrame2:Inverse()
weld.Name = "\0"
weld.Parent = clone
default2.Transparency = 1

if spilled4.scAppliedSkins[parent] then
spilled4.scAppliedSkins[parent].HideDefault = true
spilled4.scAppliedSkins[parent].DesiredTransparency = 1
spilled4.scAppliedSkins[parent].DesiredTextureID = spilled4.scAppliedSkins[parent].OriginalTextureID or ""
table.insert(spilled4.scAppliedSkins[parent].ClonedChildren, clone)
end

flag9 = true
elseif type(textureID) == "string" then
default2.TextureID = textureID
default2.Transparency = 0

if spilled4.scAppliedSkins[parent] then
spilled4.scAppliedSkins[parent].HideDefault = false
spilled4.scAppliedSkins[parent].DesiredTransparency = 0
spilled4.scAppliedSkins[parent].DesiredTextureID = textureID
end
end
end
end
end

if flag4 and spilled4.scAppliedSkins[parent] then
local function fn55()
if not spilled4.scAppliedSkins[parent] then
return
end
spilled3.fn49(parent)
end

local function fn56(arg)
local flag10 = #arg == 0
local flag11

if flag10 then
flag11 = flag10
else
flag11 = arg == "\0"
end

return flag11
end

local connection2 = parent.ChildAdded:Connect(function(child)
local isMeshPart = child:IsA("MeshPart")

if isMeshPart then
local name3 = child.Name
isMeshPart = not fn56(name3)
end

local flag10 = isMeshPart and child ~= default2

if flag10 then
flag10 = child ~= handle
end

if flag10 then
task.defer(fn55)
end
end)

table.insert(spilled4.scAppliedSkins[parent].Connections, connection2)

local connection3 = default2.ChildAdded:Connect(function(child)
if child:IsA("MeshPart") and not fn56(child.Name) then
task.defer(fn55)
end
end)

table.insert(spilled4.scAppliedSkins[parent].Connections, connection3)

if flag9 then
local connection4 = default2:GetPropertyChangedSignal("Transparency"):Connect(function()
local v17 = spilled4.scAppliedSkins[parent]

if v17 and default2.Transparency ~= 1 then
default2.Transparency = 1
end
end)

table.insert(spilled4.scAppliedSkins[parent].Connections, connection4)
else
local signal = default2:GetPropertyChangedSignal("Transparency")
local connect = signal.Connect

local function fn57()
local v17 = spilled4.scAppliedSkins[parent]
local flag10 = v17 and v17.DesiredTransparency ~= nil

if flag10 then
local transparency2 = default2.Transparency
flag10 = transparency2 ~= v17.DesiredTransparency
end

if flag10 then
default2.Transparency = v17.DesiredTransparency
end
end

if type(3580528602) == "table" then
end

local v17 = connect(signal, fn57)
local insert2 = table.insert
local v18 = spilled4.scAppliedSkins[parent]
insert2(v18.Connections, v17)
end

local connection4 = default2:GetPropertyChangedSignal("TextureID"):Connect(function()
local v17 = spilled4.scAppliedSkins[parent]
local flag10

if v17 then
local default3 = default2
flag10 = default3.TextureID ~= spilled4.scAppliedSkins[parent].DesiredTextureID
else
flag10 = v17
end

if flag10 then
local default3 = default2
default3.TextureID = spilled4.scAppliedSkins[parent].DesiredTextureID or ""
end
end)

table.insert(spilled4.scAppliedSkins[parent].Connections, connection4)
task.defer(fn55)

task.delay(0.1, function()
if spilled4.scAppliedSkins[parent] then
spilled3.fn49(parent)
end
end)

local function fn57()
if spilled4.scAppliedSkins[parent] then
local fn58 = spilled3.fn49
fn58(parent)
end
end

task.delay(0.35, fn57)
end

for _, instance7 in next, handle:GetChildren() do
if #instance7.Name == 0 then
instance7:Destroy()
end
end

if spilled4.instance4 then
local gunHandleParticle = spilled4.instance4:FindFirstChild("GunHandleParticle")

if gunHandleParticle then
local instance7 = gunHandleParticle:FindFirstChild(text) or gunHandleParticle:FindFirstChild(text:gsub("-", " ")) or gunHandleParticle:FindFirstChild(text:gsub("-", ""))

if instance7 then
local particleEmitter = instance7:FindFirstChildOfClass("ParticleEmitter")

if particleEmitter then
local clone = particleEmitter:Clone()
clone.Parent = handle
clone.Name = "\0"
table.insert(spilled4.scAppliedSkins[parent].ClonedChildren, clone)
end
end
end
end

if flag3 and spilled4.instance4 then
local skinScripts = spilled4.instance4:FindFirstChild("SkinScripts")

if skinScripts then
local exitTo

for _, instance7 in next, skinScripts:GetChildren() do
if instance7.Name:lower():gsub(" ", "") == text:lower():gsub(" ", "") then
exitTo = 1
break
end
end

if exitTo == 1 then
local sound = s24_1:FindFirstChildOfClass("Sound")

if sound then
local clone = sound:Clone()
clone.Name = "\0"
clone.Parent = handle
clone:Play()
game.Debris:AddItem(clone, 3)
end

for _, sound2 in next, s24_1:GetDescendants() do
if sound2:IsA("Sound") or sound2:IsA("StringValue") then
local str3 = sound2.Name:lower():gsub(" ", "")

if str3 == "equipsfx" or str3 == "sfx" or str3 == "equip" or str3 == "tantoequip" then
spilled4.scAppliedSkins[parent].KnifeEquipSound = sound2:IsA("Sound") and sound2.SoundId or sound2.Value
elseif str3 == "attacksfx" or str3 == "attack" then
spilled4.scAppliedSkins[parent].KnifeAttackSound = sound2:IsA("Sound") and sound2.SoundId or sound2.Value
end
end
end
end
end

local skinScriptsStorage = spilled4.instance4:FindFirstChild("SkinScriptsStorage")

if skinScriptsStorage then
local exitTo2

for _, instance7 in next, skinScriptsStorage:GetChildren() do
if instance7.Name:lower():gsub(" ", "") == text:lower():gsub(" ", "") then
exitTo2 = 1
break
end
end

if exitTo2 == 1 then
for _, instance7 in next, s28_1:GetDescendants() do
if instance7:IsA("Animation") then
local str3 = instance7.Name:lower():gsub(" ", "")
if str3 == "knife" or str3 == "equipknife" or str3 == "knifeequip" or str3 == "tantoequip" then
spilled4.scAppliedSkins[parent].KnifeEquipAnim = instance7
break
end
end
end
end
end

local knifeSkinAnimation = spilled4.instance4:FindFirstChild("KnifeSkinAnimation")

if knifeSkinAnimation then
local exitTo3

for _, instance7 in next, knifeSkinAnimation:GetChildren() do
if instance7.Name:lower():gsub(" ", "") == text:lower():gsub(" ", "") then
exitTo3 = 1
break
end
end

if exitTo3 == 1 then
for _, instance7 in next, s33_4:GetDescendants() do
if instance7:IsA("Animation") then
spilled4.scAppliedSkins[parent].KnifeAttackAnim = instance7
break
end
end
end
end
end

if flag3 and text:lower():gsub(" ", "") == "goldenagetanto" then
if not spilled4.scAppliedSkins[parent].KnifeEquipAnim then
local animation = Instance.new("Animation")
animation.AnimationId = "rbxassetid://13473404819"
spilled4.scAppliedSkins[parent].KnifeEquipAnim = animation
else
spilled4.scAppliedSkins[parent].KnifeEquipAnim.AnimationId = "rbxassetid://13473404819"
end
end

if flag3 then
flag3 = text:lower():gsub(" ", "") == "gpoknife"

if not flag3 then
local str3 = text:lower():gsub(" ", "")
flag3 = str3 == "gpoknifeprestige"
end
end

if flag3 then
if not spilled4.scAppliedSkins[parent].KnifeEquipAnim then
local animation = Instance.new("Animation")
animation.AnimationId = "rbxassetid://102007904524177"
local v17 = spilled4.scAppliedSkins[parent]
v17.KnifeEquipAnim = animation
else
spilled4.scAppliedSkins[parent].KnifeEquipAnim.AnimationId = "rbxassetid://102007904524177"
end
end

spilled3.fn48(parent)

local connection2 = parent.DescendantAdded:Connect(function(descendant)
if descendant:IsA("Sound") and (descendant.Name == "Shoot" or descendant.Name == "ShootSound") then
local defer2 = task.defer

local function fn55()
local v17 = spilled4.scAppliedSkins[parent]

if v17 and spilled4.scAppliedSkins[parent].SkinName == text then
spilled3.fn48(parent)
end
end

defer2(fn55)
end
end)

local insert2 = table.insert
local v17 = spilled4.scAppliedSkins[parent]
insert2(v17.Connections, connection2)

if flag4 then
fn53(parent, text)
end
end

ProcessTool = function(tool)
if spilled4.tbl34[tool] then
return
end
spilled4.tbl34[tool] = true
local v17 = spilled3.fn35()
if not v17.Enabled then
return
end
local skins2 = v17.Skins
local text = skins2[tool.Name] or skins2["[" .. tool.Name:gsub("%[", ""):gsub("%]", "") .. "]"]
local flag3 = not text
if flag3 or text == "" or text == "None" then
return
end

if (tool.Name:lower():find("knife") ~= nil or tool.Name == "[Knife]") and spilled3.fn41(text) then
spilled4.fn46(tool, text)
local connection

connection = tool.Equipped:Connect(function()
if not spilled4.scAppliedSkins[tool] then
connection:Disconnect()
return
end
local parent = tool.Parent
if parent ~= localPlayer.Character then
return
end
spilled3.fn43(parent, tool, text)
end)

if not spilled4.scAppliedSkins[tool].Connections then
spilled4.scAppliedSkins[tool].Connections = {}
end

table.insert(spilled4.scAppliedSkins[tool].Connections, connection)

if localPlayer.Character and tool.Parent == localPlayer.Character then
spilled3.fn43(localPlayer.Character, tool, text)
end

if spilled4.scAppliedSkins[tool] and (spilled4.scAppliedSkins[tool].KnifeAttackAnim or spilled4.scAppliedSkins[tool].KnifeAttackSound) then
local connection2

connection2 = tool.Activated:Connect(function()
local v18 = spilled4.scAppliedSkins[tool]

if not v18 then
if connection2 then
connection2:Disconnect()
end

return
end

if v18.KnifeAttackSound then
local sound = Instance.new("Sound")
sound.SoundId = v18.KnifeAttackSound
sound.Volume = 1
sound.Parent = tool:FindFirstChild("Handle") or tool
sound:Play()
game.Debris:AddItem(sound, 3)
end

if v18.KnifeAttackAnim then
local character = localPlayer.Character

if character then
local humanoid2 = character:FindFirstChildOfClass("Humanoid")

if humanoid2 then
local animator = humanoid2:FindFirstChildOfClass("Animator")

if not animator then
animator = Instance.new("Animator")
animator.Parent = humanoid2
end

local animation = Instance.new("Animation")
animation.AnimationId = v18.KnifeAttackAnim.AnimationId
local animation2 = animator:LoadAnimation(animation)
animation2.Priority = Enum.AnimationPriority.Action
animation2:Play()
animation:Destroy()
end
end
end
end)

table.insert(spilled4.scAppliedSkins[tool].Connections, connection2)
end
else
spilled4.fn46(tool, text)
local equipped = tool.Equipped

equipped:Connect(function()
if tool.Parent ~= localPlayer.Character then
return
end
spilled4.fn46(tool, text)
end)

if localPlayer.Character and tool.Parent == localPlayer.Character then
spilled4.fn46(tool, text)
end
end
end

ProcessCharacter = function(instance5)
if type(0) == "userdata" then
end

if not instance5 then
return
end

for _, instance6 in next, instance5:GetChildren() do
if instance6:IsA("Tool") then
ProcessTool(instance6)
end
end

local childAdded = instance5.ChildAdded

childAdded:Connect(function(instance6)
if instance6:IsA("Tool") then
Wait(0.1)
ProcessTool(instance6)
end
end)
end

ProcessBackpack = function(instance5)
if type(0) == "table" then
end

if not instance5 then
return
end
local children, v17 = instance5:GetChildren()

for _, instance6 in next, children, v17 do
if instance6:IsA("Tool") then
ProcessTool(instance6)
end
end

instance5.ChildAdded:Connect(function(child)
if child:IsA("Tool") then
Wait(0.1)
ProcessTool(child)
end
end)
end

task.spawn(spilled3.fn44)
spilled5.character__3 = localPlayer.Character

if spilled5.character__3 then
spilled5.backpack = localPlayer:FindFirstChild("Backpack")

if spilled5.backpack then

spilled5.fn56 = ProcessCharacter
spilled5.fn56(spilled5.character__3)
ProcessBackpack(spilled5.backpack)

localPlayer.CharacterAdded:Connect(function(character2)
Wait(0.5)
ProcessCharacter(character2)
local backpack2 = localPlayer:FindFirstChild("Backpack") or localPlayer:WaitForChild("Backpack", 5)

if backpack2 then
ProcessBackpack(backpack2)
end
end)

spilled2.fn55 = function(instance5)
local v17 = spilled3.fn35()
if not v17 or not v17.Enabled then
return nil
end
local skins2 = v17.Skins
local text = skins2[instance5.Name]

if not text then
text = skins2["[" .. instance5.Name:gsub("%[", ""):gsub("%]", "") .. "]"]
end

if not text or text == "" or text == "None" then
return nil
end
return text
end

spilled2.fn54 = function()
if type(0) == "buffer" then
end

local function fn57(arg, arg2, instance5)
if not instance5 then
return
end

for _, instance6 in next, instance5:GetChildren() do
if instance6:IsA("Tool") and spilled2.fn55(instance6) ~= (spilled4.scAppliedSkins[instance6] and spilled4.scAppliedSkins[instance6].SkinName or nil) then
spilled4.tbl34[instance6] = nil
local tbl35 = spilled3.tbl32
tbl35[instance6] = nil

pcall(function()
spilled3.fn52(instance6)
end)

pcall(function()
ProcessTool(instance6)
end)
end
end
end

fn57(533300698, 222049900, localPlayer.Character)
fn57(53703083, 222049900, localPlayer:FindFirstChild("Backpack"))
end

local fn57 = spilled4.fn2

spilled4.fn2 = function()
if fn57 then
fn57()
end

spilled2.fn54()
end

KOConnection = nil

SetupAntiStomp = function(instance5)
if KOConnection then
KOConnection:Disconnect()
KOConnection = nil
end

local bodyEffects = instance5:WaitForChild("BodyEffects", 5)
if not bodyEffects then
return
end
local ko = bodyEffects:WaitForChild("K.O", 5)
if not ko then
return
end
local changed = ko.Changed

KOConnection = changed:Connect(function(arg)
local v17 = fn()
local n123 = 3624524526
local n124 = 1360749395
local n125 = bit32.bxor(n123, n124)
local antiStomp = v17["Anti Stomp"]
local flag3 = not antiStomp
local n126 = 1443712344
local flag4, n127

if flag3 then
flag4 = flag3
else
local flag5 = not antiStomp.Enabled
n127 = 3049724296
n123 = n127 % 4294967296 - n127 % 4294967296 % 1
n124 = 84360695
n125 = bit32.bxor(n123, n124)
flag3 = 3140655717
flag4 = flag5
n126 = flag3
end

if flag4 then
return
end
local flag5 = not arg

if flag5 then
local flag6 = nil < nil
;(nil)[46] = nil
;(nil)[47] = nil
;(nil)[48] = nil
;(nil)[49] = nil
;(nil)[50] = nil
;(nil)[51] = nil
;(nil)[52] = nil
;(nil)[53] = nil
;(nil)[54] = nil
;(nil)[55] = nil
;(nil)[56] = nil
;(nil)[57] = nil
;(nil)[58] = nil
;(nil)[59] = nil
;(nil)[60] = nil
;(nil)[61] = nil
;(nil)[62] = nil
;(nil)[63] = nil
;(nil)[64] = nil
;(nil)[65] = nil
;(nil)[66] = nil
;(nil)[67] = nil
;(nil)[68] = nil
;(nil)[69] = nil
;(nil)[70] = nil
;(nil)[71] = nil
;(nil)[72] = nil
;(nil)[73] = nil
;(nil)[74] = nil
;(nil)[75] = nil
;(nil)[76] = nil
;(nil)[77] = nil
;(nil)[78] = nil
;(nil)[79] = nil
;(nil)[80] = nil
;(nil)[81] = nil
;(nil)[82] = nil
;(nil)[83] = nil
;(nil)[84] = nil
;(nil)[85] = nil
;(nil)[86] = nil
;(nil)[87] = nil
;(nil)[88] = nil
;(nil)[89] = nil
;(nil)[90] = nil
;(nil)[91] = nil
;(nil)[92] = nil
;(nil)[93] = nil
;(nil)[94] = nil
;(nil)[95] = nil
;(nil)[96] = nil
;(nil)[97] = nil
;(nil)[98] = nil
;(nil)[99] = nil
;(nil)[100] = nil
;(nil)[101] = nil
;(nil)[102] = nil
;(nil)[103] = nil
;(nil)[104] = nil
;(nil)[105] = nil
;(nil)[106] = nil
;(nil)[107] = nil
;(nil)[108] = nil
;(nil)[109] = nil
;(nil)[110] = nil
;(nil)[111] = nil
;(nil)[112] = nil
;(nil)[113] = nil
;(nil)[114] = nil
;(nil)[115] = nil
;(nil)[116] = nil
;(nil)[117] = nil
;(nil)[118] = nil
;(nil)[119] = nil
;(nil)[120] = nil
;(nil)[121] = nil
;(nil)[122] = nil
;(nil)[123] = nil
;(nil)[124] = nil
;(nil)[125] = nil
;(nil)[126] = nil
;(nil)[127] = nil
;(nil)[128] = nil
;(nil)[129] = nil
;(nil)[130] = nil
;(nil)[131] = nil
;(nil)[132] = nil
;(nil)[133] = nil
;(nil)[134] = nil
;(nil)[135] = nil
;(nil)[136] = nil
;(nil)[137] = nil
;(nil)[138] = nil
;(nil)[139] = nil
;(nil)[140] = nil
;(nil)[141] = nil
;(nil)[142] = nil
;(nil)[143] = nil
;(nil)[144] = nil
;(nil)[145] = nil
;(nil)[146] = nil
;(nil)[147] = nil
;(nil)[148] = nil
;(nil)[149] = nil
;(nil)[150] = nil
;(nil)[151] = nil
;(nil)[152] = nil

if nil <= 0 then
error("The Forest Deobfuscator ErrorID - contact MrHavoc on Discord: 0bbe971cee")
end
;(nil)[73] = nil
;(nil)[74] = nil
;(nil)[75] = nil
;(nil)[76] = flag6
;(nil)[77] = n125
;(nil)[78] = n123
;(nil)[79] = n124
;(nil)[80] = arg
;(nil)[81] = nil
;(nil)[82] = nil
;(nil)[83] = nil
;(nil)[84] = nil
;(nil)[85] = nil
;(nil)[86] = nil
;(nil)[87] = nil
;(nil)[88] = nil
;(nil)[89] = nil
;(nil)[90] = nil
;(nil)[91] = nil
;(nil)[92] = nil
;(nil)[93] = nil
;(nil)[94] = nil
;(nil)[95] = nil
;(nil)[96] = nil
;(nil)[97] = nil
;(nil)[98] = nil
;(nil)[99] = nil
;(nil)[100] = nil
;(nil)[101] = nil
;(nil)[102] = nil
;(nil)[103] = nil
;(nil)[104] = nil
;(nil)[105] = nil
;(nil)[106] = nil
;(nil)[107] = nil
;(nil)[108] = nil
;(nil)[109] = nil
;(nil)[110] = nil
;(nil)[111] = nil
;(nil)[112] = nil
;(nil)[113] = nil
;(nil)[114] = nil
;(nil)[115] = nil
;(nil)[116] = nil
;(nil)[117] = nil
;(nil)[118] = nil
;(nil)[119] = nil
;(nil)[120] = nil
;(nil)[121] = nil
;(nil)[122] = nil
;(nil)[123] = nil
;(nil)[124] = nil
;(nil)[125] = nil
;(nil)[126] = nil
;(nil)[127] = nil
;(nil)[128] = nil
;(nil)[129] = nil
;(nil)[130] = nil
;(nil)[131] = nil
;(nil)[132] = nil
;(nil)[133] = nil
;(nil)[134] = nil
;(nil)[135] = nil
;(nil)[136] = nil
;(nil)[137] = nil
;(nil)[138] = nil
;(nil)[139] = nil
;(nil)[140] = nil
;(nil)[141] = nil
;(nil)[142] = nil
;(nil)[143] = nil
;(nil)[144] = nil
;(nil)[145] = nil
;(nil)[146] = nil
;(nil)[147] = nil
;(nil)[148] = nil
;(nil)[149] = nil
;(nil)[150] = nil
;(nil)[151] = nil
;(nil)[152] = nil
;(nil)[153] = nil
;(nil)[154] = nil
;(nil)[155] = nil
;(nil)[156] = nil
;(nil)[157] = nil
;(nil)[158] = nil
;(nil)[159] = nil
;(nil)[160] = nil
;(nil)[161] = nil
;(nil)[162] = nil
;(nil)[163] = nil
;(nil)[164] = nil
;(nil)[165] = nil
;(nil)[166] = nil
;(nil)[167] = nil
;(nil)[168] = nil
;(nil)[169] = nil
;(nil)[170] = nil
;(nil)[171] = nil
;(nil)[172] = nil
;(nil)[173] = nil
;(nil)[174] = nil
;(nil)[175] = nil
;(nil)[176] = nil
;(nil)[177] = nil
;(nil)[178] = nil
;(nil)[179] = nil
;(nil)[180] = nil
;(nil)[181] = nil
;(nil)[182] = nil
;(nil)[183] = nil
;(nil)[184] = nil
;(nil)[185] = nil
;(nil)[186] = nil
;(nil)[187] = nil
;(nil)[188] = nil
;(nil)[189] = nil
;(nil)[190] = nil
;(nil)[191] = nil
;(nil)[192] = nil
;(nil)[193] = nil
;(nil)[194] = nil
;(nil)[195] = nil
;(nil)[196] = nil
;(nil)[197] = nil
;(nil)[198] = nil
;(nil)[199] = nil
;(nil)[200] = nil
;(nil)[201] = nil
;(nil)[202] = nil
;(nil)[203] = nil
;(nil)[204] = nil
;(nil)[205] = nil
;(nil)[206] = nil
;(nil)[1] = flag5
;(nil)[2] = flag3
;(nil)[3] = nil
;(nil)[4] = n126
;(nil)[5] = flag4
;(nil)[6] = nil
;(nil)[7] = n127
;(nil)[8] = nil
;(nil)[9] = nil
;(nil)[10] = nil
;(nil)[11] = nil
;(nil)[12] = nil
;(nil)[13] = nil
;(nil)[14] = nil
;(nil)[15] = nil
;(nil)[16] = nil
;(nil)[17] = nil
;(nil)[18] = nil
;(nil)[19] = nil
;(nil)[20] = flag6
;(nil)[21] = n125
;(nil)[22] = n123
;(nil)[23] = n124
;(nil)[24] = arg
;(nil)[25] = nil
;(nil)[26] = nil
;(nil)[27] = nil
;(nil)[28] = nil
;(nil)[29] = nil
;(nil)[30] = nil
;(nil)[31] = nil
;(nil)[32] = nil
;(nil)[33] = nil
;(nil)[34] = nil
;(nil)[35] = nil
;(nil)[36] = nil
;(nil)[37] = nil
;(nil)[38] = nil
;(nil)[39] = nil
;(nil)[40] = nil
;(nil)[41] = nil
;(nil)[42] = nil
;(nil)[43] = nil
;(nil)[44] = nil
;(nil)[45] = nil
;(nil)[46] = nil
;(nil)[47] = nil
;(nil)[48] = nil
;(nil)[49] = nil
;(nil)[50] = nil
;(nil)[51] = nil
;(nil)[52] = nil
;(nil)[53] = nil
;(nil)[54] = nil
;(nil)[55] = nil
;(nil)[56] = nil
;(nil)[57] = nil
;(nil)[58] = nil
;(nil)[59] = nil
;(nil)[60] = nil
;(nil)[61] = nil
;(nil)[62] = nil
;(nil)[63] = nil
;(nil)[64] = nil
;(nil)[65] = nil
;(nil)[66] = nil
;(nil)[67] = nil
;(nil)[68] = nil
;(nil)[69] = nil
;(nil)[70] = nil
;(nil)[71] = nil
;(nil)[72] = nil
;(nil)[73] = nil
;(nil)[74] = nil
;(nil)[75] = nil
;(nil)[76] = nil
;(nil)[77] = nil
;(nil)[78] = nil
;(nil)[79] = nil
;(nil)[80] = nil
;(nil)[81] = nil
;(nil)[82] = nil
;(nil)[83] = nil
;(nil)[84] = nil
;(nil)[85] = nil
;(nil)[86] = nil
;(nil)[87] = nil
;(nil)[88] = nil
;(nil)[89] = nil
;(nil)[90] = nil
;(nil)[91] = nil
;(nil)[92] = nil
;(nil)[93] = nil
;(nil)[94] = nil
;(nil)[95] = nil
;(nil)[96] = nil
;(nil)[97] = nil
;(nil)[98] = nil
;(nil)[99] = nil
;(nil)[100] = nil
;(nil)[101] = nil
;(nil)[102] = nil
;(nil)[103] = nil
;(nil)[104] = nil
;(nil)[105] = nil
;(nil)[106] = nil
;(nil)[107] = nil
;(nil)[108] = nil
;(nil)[109] = nil
;(nil)[110] = nil
;(nil)[111] = nil
;(nil)[112] = nil
;(nil)[113] = nil
;(nil)[114] = nil
;(nil)[115] = nil
;(nil)[116] = nil
;(nil)[117] = nil
;(nil)[118] = nil
;(nil)[119] = nil
;(nil)[120] = nil
;(nil)[121] = nil
;(nil)[122] = nil
;(nil)[123] = nil
;(nil)[124] = nil
;(nil)[125] = nil
;(nil)[126] = nil
;(nil)[127] = nil
;(nil)[128] = nil
;(nil)[129] = nil
;(nil)[130] = nil
;(nil)[131] = nil
;(nil)[132] = nil
;(nil)[133] = nil
;(nil)[134] = nil
;(nil)[135] = nil
;(nil)[136] = nil
;(nil)[137] = nil
;(nil)[138] = nil
;(nil)[139] = nil
;(nil)[140] = nil
;(nil)[141] = nil
;(nil)[142] = nil
return (nil)(flag5, table.unpack(nil, 1, (nil).n))
end

local humanoidRootPart = instance5:FindFirstChild("HumanoidRootPart")
local flag6 = not humanoidRootPart
if flag6 then
return (nil)(flag6, table.unpack(flag6, 1, flag6.n))
end
humanoidRootPart.CFrame = CFrameNew(0, -2147483647, 0)
humanoidRootPart.Velocity = Vector3New(65536, 65534, 65536)
error("The Forest Deobfuscator ErrorID - contact MrHavoc on Discord: 72f6eb39a5")
end)
end

if localPlayer.Character then
Spawn(SetupAntiStomp, localPlayer.Character)
end

localPlayer.CharacterAdded:Connect(SetupAntiStomp)

GetMiscGunCfg = function()
return fn().Modifications["Misc Gun Modifications"]
end

CurrentCamera = Workspace.CurrentCamera
SavedCFrame = CurrentCamera.CFrame
RestorePending = false

QueueRestore = function()
if type(303997018) == "userdata" then
end

if RestorePending then
return
end
RestorePending = true

Defer(function()
if RestorePending then
CurrentCamera.CFrame = SavedCFrame
RestorePending = false
end
end)
end

RunService.RenderStepped:Connect(function()
CurrentCamera = Workspace.CurrentCamera

if not RestorePending then
SavedCFrame = CurrentCamera.CFrame
end
end)

spilled5.mainEvent = ReplicatedStorage:FindFirstChild("MainEvent")

if spilled5.mainEvent then
if spilled5.mainEvent:IsA("RemoteEvent") then
spilled5.mainEvent.OnClientEvent:Connect(function(text)
local noRecoil = text == "ShootingRecoil"

if noRecoil then
local miscGunCfg = GetMiscGunCfg()
noRecoil = miscGunCfg["No Recoil"]
end

if noRecoil then
QueueRestore()
end
end)

local function fn58(instance5)
if type(481878980) ~= "number" then
end

local bodyEffects = instance5:WaitForChild("BodyEffects", 5)
if not bodyEffects then
return
end
local gunShotChanges = bodyEffects:FindFirstChild("GunShotChanges")
if not gunShotChanges then
return
end

gunShotChanges.Changed:Connect(function()
if GetMiscGunCfg()["No Recoil"] then
QueueRestore()
end
end)
end

if localPlayer.Character then
Spawn(fn58, localPlayer.Character)
end

localPlayer.CharacterAdded:Connect(function(character2)
Spawn(fn58, character2)
end)

if type("Enabled") ~= "table" then
spilled5.char = fn().Char

if spilled5.char then

spilled4.char2 = spilled5.char
spilled5.bodySize = spilled4.char2["Body Size"]

if spilled5.bodySize then

spilled2.bodySize2 = spilled5.bodySize
spilled4.tbl35 = {}

spilled4.skinny = {
width = 0.52,
depth = 0.52,
}

do
spilled4.skinny.height = 1
spilled4.skinny.head = 1
spilled4.skinny.proportion = 1
spilled4.skinny.bodyType = 0
end

spilled5.n123 = bit32.band(t1700_7604_1[1], 65535)
spilled5.n124 = bit32.rshift(t1700_7604_1[1], 16)

do
spilled4.tbl35.Skinny = spilled4.skinny

spilled4.normal = {
width = 1,
depth = 1,
height = 1,
}

spilled4.normal.head = 1
end

spilled4.normal.proportion = 1

spilled4.normal.bodyType = 0
spilled4.tbl35.Normal = spilled4.normal
spilled4.fat = {}
spilled4.fat.width = 1.5
spilled4.fat.depth = 1.5
spilled4.fat.height = 1
spilled4.fat.head = 1
spilled4.fat.proportion = 1
spilled4.fat.bodyType = 0
spilled4.tbl35.Fat = spilled4.fat
local v17 = spilled4.tbl35[spilled2.bodySize2.Mode]

if v17 then
local tbl36 = {}
spilled5.target = spilled4.char2.Target

if spilled5.target then

do
do

do
tbl36.target = spilled5.target
spilled4.charchanger = {}

do
spilled5.enabled = spilled4.char2.Enabled == true

if spilled5.enabled then
error("The Forest Deobfuscator ErrorID - contact MrHavoc on Discord: 4e8c60798a")
end

spilled4.charchanger.enabled = spilled5.enabled
end
end

spilled4.charchanger.width = v17.width
spilled4.charchanger.depth = v17.depth

do
spilled4.charchanger.height = v17.height
spilled4.charchanger.head = v17.head
spilled4.charchanger.proportion = v17.proportion
spilled4.charchanger.bodyType = v17.bodyType
spilled4.charchanger.targetScales = nil
spilled4.charchanger.enforceIntervalSeconds = 0.8
tbl36.charchanger = spilled4.charchanger
spilled4.Players2 = game:GetService("Players")
game:GetService("RunService")
spilled2.InsertService = game:GetService("InsertService")
spilled4.localPlayer2 = spilled4.Players2.LocalPlayer
spilled4.v18 = nil
spilled4.connection = nil
spilled4.list = {}
spilled4.connection2 = nil
spilled4.connection3 = nil
end
end

spilled4.n125 = 0
spilled4.tbl37 = {}
spilled4.tbl38 = {}
end

do
spilled4.tbl39 = {}
end

do
local tbl40 = {}
local tbl41 = {}
local tbl42 = {}
local tbl43 = {}

local tbl44 = {
faceTexture = 80,
description = 40,
appearanceModel = 24,
appearanceInfo = 60,
resolvedUserId = 120,
animationSet = 64,
}

tbl44.emoteData = 80

local ok, result = pcall(function()
return getgenv()
end)

if ok then

do
do
do
if result and result.__CopyOutfitState then
error("The Forest Deobfuscator ErrorID - contact MrHavoc on Discord: 6d141ec9e3")
end

spilled4.copyOutfitState = {
currentUserId = nil,
}
end

spilled5.n126__2 = bit32.band(t11107_8042_1[1], 65535)
spilled5.n127__2 = bit32.band(24267 * spilled5.n126__2 + bit32.lshift(bit32.band(24267 * bit32.rshift(t11107_8042_1[1], 16) + 54653 * spilled5.n126__2, 65535), 16), 4294967295)
end

do
spilled5.active = spilled4.char2.Enabled == true
spilled4.copyOutfitState.active = spilled5.active
end
end

do
spilled4.copyOutfitState.teardown = nil
spilled4.copyOutfitState.colorSnapshot = nil
end

do
spilled4.copyOutfitState.guiIdentity = nil

if ok then

do
do

do
do
if result then
result.__CopyOutfitState = spilled4.copyOutfitState
end

do
spilled5.options3 = {
"Shirt",
"Pants",
"ShirtGraphic",
"Accessory",
"Hat",
"BodyColors",
"CharacterMesh",
}

spilled3.tbl45 = {}

for _, key in ipairs(spilled5.options3) do
spilled3.tbl45[key] = true
end
end
end

do
spilled5.n126 = bit32.band(t1883_8174_1[1], 65535)
spilled5.n127 = bit32.band(spilled5.n126 * 4575 + bit32.lshift(bit32.band(spilled5.n126 * 0 + bit32.rshift(t1883_8174_1[1], 16) * 4575, 65535), 16), 4294967295)
spilled3.tbl46 = {}

spilled2.v21, spilled2.v19, spilled2.v20 = ipairs({
"BodyHeightScale",
"BodyWidthScale",
"BodyDepthScale",
"HeadScale",
"BodyTypeScale",
"BodyProportionScale",
})
end
end

for _, v22 in spilled2.v21, spilled2.v19, spilled2.v20 do
spilled3.tbl46[v22] = true
end

spilled2.options2 = {
"ClimbAnimation",
"FallAnimation",
"IdleAnimation",
"JumpAnimation",
"RunAnimation",
"SwimAnimation",
"WalkAnimation",
}
end

do
spilled4.list2 = {}
spilled4.list2[1] = "Head"
spilled4.list2[2] = "Torso"
spilled4.list2[3] = "UpperTorso"
spilled4.list2[4] = "LowerTorso"
spilled4.list2[5] = "LeftArm"
spilled4.list2[6] = "RightArm"
spilled4.list2[7] = "LeftLeg"
spilled4.list2[8] = "RightLeg"
spilled4.list2[9] = "LeftUpperArm"
spilled4.list2[10] = "LeftLowerArm"
spilled4.list2[11] = "LeftHand"
spilled4.list2[12] = "RightUpperArm"
spilled4.list2[13] = "RightLowerArm"
spilled4.list2[14] = "RightHand"
spilled4.list2[15] = "LeftUpperLeg"
spilled4.list2[16] = "LeftLowerLeg"
spilled4.list2[17] = "LeftFoot"
spilled4.list2[18] = "RightUpperLeg"
spilled4.list2[19] = "RightLowerLeg"
spilled4.list2[20] = "RightFoot"
spilled2.head = 134082579
spilled2.rightLeg = 139607718

spilled4.tbl47 = {
RightLowerLeg = {
mesh = 902942093,
hidden = true,
},
}

do
spilled4.tbl47.RightUpperLeg = { mesh = 902942096, texture = 902843398 }
end
end

do
spilled4.tbl47.RightFoot = {
mesh = 902942089,
hidden = true,
}

do
local function fn65()
return fn().Char or spilled4.char2 or {}
end

spilled4.fn59 = function(arg)
local v19 = fn65()
local accessories = v19.Accessories
if type(accessories) == "table" then
local flag3 = accessories.Enabled == true
return flag3 and accessories[arg] == true
end
local v20 = v19[arg]
return v20 == true
end

spilled4.fn60 = function(character2)
if not character2 then
return nil
end

if spilled4.fn59("Headless") then
pcall(function()
character2.Head = spilled2.head
end)

pcall(function()
character2.Face = 0
end)
end

if spilled4.fn59("Korblox") then
pcall(function()
character2.RightLeg = spilled2.rightLeg
end)
end

return character2
end

spilled3.fn61 = function(instance5)
if not instance5 then
return
end
local v19, v20, v21 = ipairs(instance5:GetChildren())

for _, instance6 in v19, v20, v21 do
if instance6:IsA("Decal") then
instance6.Transparency = 1
end
end
end

local function fn66(instance5)
if not spilled4.fn59("Headless") then
return
end
instance5 = instance5 and instance5:FindFirstChild("Head")
if not instance5 then
return
end
instance5.Transparency = 1
spilled3.fn61(instance5)
end

local function fn67(parent)
if not parent then
return
end
local phantomShell = parent:FindFirstChild("PhantomShell")

if not spilled4.fn59("Korblox") then
if phantomShell then
phantomShell:Destroy()
end

return
end

local humanoid2 = parent:FindFirstChildOfClass("Humanoid")
if not humanoid2 then
return
end

if humanoid2.RigType == Enum.HumanoidRigType.R15 then
if phantomShell then
phantomShell:Destroy()
end

for k, v19 in pairs(spilled4.tbl47) do
local v20 = parent:FindFirstChild(k)

if v20 then
pcall(function()
v20.MeshId = "rbxassetid://" .. v19.mesh
end)

if v19.texture then
pcall(function()
v20.TextureID = "rbxassetid://" .. v19.texture
end)
end

if v19.hidden then
v20.Transparency = 1
end
end
end

return
end

local rightLeg2 = parent:FindFirstChild("Right Leg")
if not rightLeg2 then
return
end
rightLeg2.Transparency = 1

if phantomShell then
phantomShell:Destroy()
end

local part = Instance.new("Part")
part.Name = "PhantomShell"
part.Size = Vector3.new(1, 2, 1)
part.CanCollide = false
part.CanTouch = false
part.Massless = true
part.CFrame = rightLeg2.CFrame * CFrame.new(0, 0.75, 0)
part.Parent = parent
local weldConstraint = Instance.new("WeldConstraint")
weldConstraint.Part0 = part
weldConstraint.Part1 = rightLeg2
weldConstraint.Parent = part
local specialMesh = Instance.new("SpecialMesh")
specialMesh.MeshType = Enum.MeshType.FileMesh
specialMesh.MeshId = "rbxassetid://902942093"
specialMesh.TextureId = "rbxassetid://902843398"
specialMesh.Scale = Vector3.new(0.85, 1.25, 0.85)
specialMesh.Parent = part
end

spilled4.fn62 = function(arg)
fn66(arg)
fn67(arg)
end

spilled4.fn63 = function(arg, arg2)
if fn65()["Override Animation"] == true then
local ciderApplyAnimationChanger2 = shared.__CiderApplyAnimationChanger

if type(ciderApplyAnimationChanger2) == "function" then
ciderApplyAnimationChanger2(arg, true)
end

return
end

if typeof(mimicAnimationsFromUserId) == "function" then
mimicAnimationsFromUserId(arg2, true)
end
end
end
end

do
local function fn65(instance5)
if spilled4.connection3 then
spilled4.connection3:Disconnect()
spilled4.connection3 = nil
end

if not instance5 then
return
end
spilled4.fn62(instance5)

spilled4.connection3 = instance5.DescendantAdded:Connect(function(descendant)
local parent = descendant:IsA("Decal") and descendant.Parent

if parent then
local name2 = descendant.Parent.Name
parent = name2 == "Head"
end

if parent then
if spilled4.fn59("Headless") then
descendant.Transparency = 1
end

return
end

local name2 = descendant.Name
local flag3 = name2 == "Head"

if flag3 or name2 == "Humanoid" or name2 == "Right Leg" or spilled4.tbl47[name2] then
task.defer(function()
if instance5.Parent then
local fn66 = spilled4.fn62
fn66(instance5)
end
end)
end
end)
end

spilled3.fn64 = function(instance5)
fn65(instance5)

for _, seconds in ipairs({ 0.1, 0.35, 0.75, 1.5 }) do
task.delay(seconds, function()
if instance5.Parent then
local fn66 = spilled4.fn62
fn66(instance5)
end
end)
end
end
end
end

do
do
spilled3.fn65 = function(instance5)
if type(0) == "thread" then
end

if not instance5 or not spilled4.fn59("Headless") then
return
end

spilled4.list[#spilled4.list + 1] = instance5.ChildAdded:Connect(function(child)
if child:IsA("Decal") then
child.Transparency = 1
end
end)
end

spilled4.fn66 = function()
if spilled4.connection then
spilled4.connection:Disconnect()
spilled4.connection = nil
end

for i = #spilled4.list, 1, -1 do
local connection4 = spilled4.list[i]

if connection4 and connection4.Connected then
connection4:Disconnect()
end

spilled4.list[i] = nil
end
end

do
spilled3.fn67 = function(arg)
return spilled3.tbl45[arg] == true
end
end
end

spilled2.fn68 = function(text)
local v19 = spilled3.fn67(text)
local flag3

if v19 then
flag3 = text ~= "BodyColors"
else
flag3 = v19
end

return flag3
end

spilled4.fn69 = function(text)
local flag3 = text == "Accessory"
local flag4

if flag3 then
flag4 = flag3
else
flag4 = text == "Hat"
end

return flag4
end

spilled4.fn70 = function(instance5)
local tbl47 = {}
if not instance5 then
return tbl47
end

for _, child in ipairs(instance5:GetChildren()) do
if child:IsA("BasePart") then
tbl47[child.Name] = child
end
end

return tbl47
end
end

do
do
spilled4.fn71 = function(tbl47)
local tbl48 = {}
tbl47 = tbl47 or {}

for k, instance5 in pairs(tbl47) do
for _, child in ipairs(instance5:GetChildren()) do
if child:IsA("Attachment") then
local v19 = tbl48[child.Name]

if v19 == nil then
tbl48[child.Name] = k
elseif v19 ~= k then
tbl48[child.Name] = false
end
end
end
end

return tbl48
end

countMapEntries = nil
pruneTimestampedCache = nil
prunePairedTimestampCache = nil
cacheGetTimed = nil
cacheSetTimed = nil
cacheGetEntry = nil
cacheSetEntry = nil

spilled3.fn72 = function(instance5)
if not instance5 then
return nil
end

for _, child in ipairs(instance5:GetChildren()) do
if child:IsA("Decal") and child.Face == Enum.NormalId.Front and child.Texture ~= "" then
return child.Texture
end
end

for _, child in ipairs(instance5:GetChildren()) do
if child:IsA("Decal") and child.Texture ~= "" then
return child.Texture
end
end

return nil
end

spilled4.fn73 = function(arg, text)
if text and text ~= "" then
local fn75 = cacheSetTimed
fn75(spilled4.tbl37, spilled4.tbl38, arg, text, tbl44.faceTexture)
end

return text
end

spilled3.fn74 = function(arg, arg2)
if type(0) == "thread" then
end

local ok2, instance5 = pcall(function()
return spilled2.InsertService:LoadAsset(arg)
end)

if ok2 and instance5 then
local v19, v20, v21 = ipairs(instance5:GetDescendants())
local texture

for _, instance6 in v19, v20, v21 do
if instance6:IsA("Decal") and instance6.Texture ~= "" then
texture = instance6.Texture
break
else
texture = nil
end
end

instance5:Destroy()
if texture then
return spilled4.fn73(arg2, texture)
end
end

return spilled4.fn73(arg2, "rbxassetid://" .. tostring(arg))
end

countMapEntries = function(tbl47)
local n126 = 0

for k in pairs(tbl47) do
n126 += 1
end

return n126
end

pruneTimestampedCache = function(tbl47, num, callback)
local num2 = countMapEntries(tbl47)

while num2 > num do
local huge = math.huge
local v19

for k, v20 in pairs(tbl47) do
v20 = v20 and v20.timestamp or 0

if v20 < huge then
huge = v20
v19 = k
end
end

if v19 ~= nil then
local v20 = tbl47[v19]
tbl47[v19] = nil

if callback then
callback(v19, v20)
end

num2 -= 1
continue
end

break
end
end

prunePairedTimestampCache = function(tbl47, tbl48, num)
local num2 = countMapEntries(tbl47)

while num < num2 do
local v19, v20, v21 = pairs(tbl47)
local huge = math.huge
local v22

for k in v19, v20, v21 do
local n126 = tbl48[k] or 0

if n126 < huge then
huge = n126
v22 = k
end
end

if v22 ~= nil then
tbl47[v22] = nil
tbl48[v22] = nil
num2 -= 1
continue
end

break
end
end

do
local function fn75(tbl47, tbl48, arg, num)
local v19 = tbl47[arg]
local num2 = tbl48[arg]
if v19 ~= nil and num2 and os.clock() - num2 <= num then
return v19
end

if v19 ~= nil then
tbl47[arg] = nil
end

if num2 ~= nil then
tbl48[arg] = nil
end

return nil
end

cacheGetTimedNow = fn75
end
end

cacheSetTimedNow = function(tbl47, tbl48, arg, arg2, arg3)
tbl47[arg] = arg2
tbl48[arg] = os.clock()
prunePairedTimestampCache(tbl47, tbl48, arg3)
return arg2
end

do
local function fn75(tbl47, arg, num, callback)
local v19 = tbl47[arg]
if not v19 then
return nil
end
local now = os.clock()
if now - (v19.timestamp or 0) <= num then
return v19
end

if callback then
callback(v19)
end

tbl47[arg] = nil
return nil
end

cacheGetEntryNow = fn75
end
end

do
cacheSetEntryNow = function(tbl47, arg, arg2, arg3, arg4)
tbl47[arg] = arg2
pruneTimestampedCache(tbl47, arg3, arg4)
return arg2
end

cacheGetTimed = cacheGetTimedNow
cacheSetTimed = cacheSetTimedNow
cacheGetEntry = cacheGetEntryNow
cacheSetEntry = cacheSetEntryNow

do
local function fn75(arg)
local v19 = cacheGetEntry(tbl40, arg, 20, function(arg2)
if arg2 and arg2.model then
local function fn76()
arg2.model:Destroy()
end

pcall(fn76)
end
end)

if v19 and v19.model then
local ok2, result2 = pcall(function()
return v19.model:Clone()
end)

if ok2 and result2 then
return result2
end
end

local instance5
local flag3 = false

for i = 1, 2 do
local ok2, result2 = pcall(function()
return spilled4.Players2:GetCharacterAppearanceAsync(arg)
end)

if ok2 and result2 then
instance5 = result2
flag3 = true
break
elseif i == 1 then
task.wait(0.15)
end
end

if not (flag3 and instance5) then
return nil
end

local function fn76()
return instance5:Clone()
end

local ok2, result2 = pcall(fn76)

if ok2 and result2 then
local v20 = tbl40[arg]

if v20 and v20.model then
pcall(function()
v20.model:Destroy()
end)
end

local fn77 = cacheSetEntry
local tbl47 = { model = result2 }
local clock2 = os.clock
tbl47.timestamp = clock2()

fn77(tbl40, arg, tbl47, tbl44.appearanceModel, function(_, arg3)
local model

if arg3 then
model = arg3.model
else
model = arg3
end

if model then
pcall(function()
arg3.model:Destroy()
end)
end
end)
end

return instance5
end

getCharacterAppearanceModel = fn75
end
end

do
getTargetDescriptionCached = function(arg)
local v19 = cacheGetEntry(spilled4.tbl39, arg, 20, function(arg2)
local desc

if arg2 then
desc = arg2.desc
else
desc = arg2
end

if desc then
local flag3 = bit32.bxor(987404796 % 4294967296 - 987404796 % 4294967296 % 1, 0) == 441524647

pcall(function()
arg2.desc:Destroy()
end)
end
end)

if v19 and v19.desc then
local ok2, result2 = pcall(function()
return v19.desc:Clone()
end)

if ok2 and result2 then
return result2
end
end

local ok2, instance5 = pcall(function()
return spilled4.Players2:GetHumanoidDescriptionFromUserId(arg)
end)

if not ok2 or not instance5 then
return nil
end

local ok3, result2 = pcall(function()
return instance5:Clone()
end)

if ok3 and result2 then
local v20 = spilled4.tbl39[arg]

if v20 and v20.desc then
pcall(function()
v20.desc:Destroy()
end)
end

local fn75 = cacheSetEntry
local tbl47 = { desc = result2 }
tbl47.timestamp = os.clock()

fn75(spilled4.tbl39, arg, tbl47, tbl44.description, function(_, arg3)
local desc

if arg3 then
desc = arg3.desc
else
desc = arg3
end

if desc then
pcall(function()
arg3.desc:Destroy()
end)
end
end)
end

local ok4, result3 = pcall(function()
return instance5:Clone()
end)

return ok4 and result3 or instance5
end

getCharacterAppearanceInfoCached = function(arg)
if type(449290514) ~= "number" then
end

local v19 = cacheGetEntry(tbl41, arg, 20)
if v19 and v19.info then
return v19.info
end

local ok2, result2 = pcall(function()
return spilled4.Players2:GetCharacterAppearanceInfoAsync(arg)
end)

if ok2 and result2 then
local fn75 = cacheSetEntry
local tbl47 = { info = result2 }
tbl47.timestamp = os.clock()
fn75(tbl41, arg, tbl47, tbl44.appearanceInfo)
return result2
end

return nil
end

clearAvatarCaches = function()
for k, v19 in pairs(spilled4.tbl39) do
if v19 and v19.desc then
pcall(function()
v19.desc:Destroy()
end)
end

spilled4.tbl39[k] = nil
end

for k, v19 in pairs(tbl40) do
if v19 and v19.model then
pcall(function()
v19.model:Destroy()
end)
end

tbl40[k] = nil
end

for k in pairs(tbl41) do
tbl41[k] = nil
end

for k in pairs(spilled4.tbl37) do
spilled4.tbl37[k] = nil
spilled4.tbl38[k] = nil
end

for k in pairs(tbl43) do
tbl42[k] = nil
tbl43[k] = nil
end
end

clearCopyChildren = function(instance5)
for _, child in ipairs(instance5:GetChildren()) do
if spilled3.fn67(child.ClassName) then
pcall(function()
child:Destroy()
end)
end
end
end

hasAnySourceBodyPart = function(instance5)
for _, v19 in ipairs(spilled4.list2) do
if instance5:FindFirstChild(v19) then
return true
end
end

return false
end

normalizeForLookup = function(arg)
local text = string.gsub(string.gsub(string.lower(tostring(arg or "")), "^@", ""), "%s+", "")
local gsub = string.gsub
return (gsub(text, "_+", ""))
end

findUserIdInServerByNameOrDisplay = function(arg)
local str2 = tostring(arg or ""):gsub("^%s+", ""):gsub("%s+$", "")
local v19 = string.lower(str2)
local v20 = normalizeForLookup(str2)
if v20 == "" then
return nil
end
local list3 = {}
local userId
local n126 = 0
local userId2

for _, player in ipairs(spilled4.Players2:GetPlayers()) do
local text = string.lower(player.Name)
local text2 = string.lower(player.DisplayName)
local text3 = normalizeForLookup(player.Name)
local text4 = normalizeForLookup(player.DisplayName)

if text == v19 or text3 == v20 then
userId2 = player.UserId
break
else
if text2 == v19 or text4 == v20 then
userId = player.UserId
n126 += 1
end

local flag3 = v19 ~= "" and string.sub(text, 1, #v19) == v19 or string.sub(text3, 1, #v20) == v20
local flag4 = v19 ~= "" and string.sub(text2, 1, #v19) == v19 or string.sub(text4, 1, #v20) == v20

if flag3 or flag4 then
list3[#list3 + 1] = player.UserId
end

userId2 = nil
end
end

if userId2 then
return userId2
end

if n126 == 1 then
return userId
end

if #list3 > 0 then
return list3[1]
end

if userId then
return userId
end
return nil
end

resolveUserToId = function(text)
if type(356867471) == "nil" then
end

if text == nil then
return nil
end
local text2 = type(text)
if text2 == "number" then
return math.floor(text)
end

if type(text) ~= "string" then
return nil
end
local str2 = text:gsub("^%s+", ""):gsub("%s+$", "")
if str2 == "" then
return nil
end
local num = tonumber(str2)
if num then
return math.floor(num)
end
local str3 = str2:gsub("^@", "")
if str3 == "" then
return nil
end
local text3 = normalizeForLookup(str3)
if text3 == "" then
return nil
end
local v19 = cacheGetTimed(tbl42, tbl43, text3, 600)
if v19 then
return v19
end
local v20 = findUserIdInServerByNameOrDisplay(str3)
if v20 then
return cacheSetTimed(tbl42, tbl43, text3, v20, tbl44.resolvedUserId)
end

local ok2, result2 = pcall(function()
return spilled4.Players2:GetUserIdFromNameAsync(str3)
end)

if ok2 and result2 then
local fn75 = cacheSetTimed
return fn75(tbl42, tbl43, text3, result2, tbl44.resolvedUserId)
end
return nil
end

if ok then
if result then

do
result.__ResolveUserToIdShared = resolveUserToId

spilled4.fn75 = function()
return resolveUserToId(tbl36.target)
end

spilled4.tbl47 = {
active = false,
serial = 0,
identity = nil,
}

do
spilled4.tbl47.originals = setmetatable({}, { __mode = "k" })
end
end

do
spilled4.tbl47.identityCache = {}
spilled4.tbl47.connections = {}

do
spilled5.tbl48 = { __mode = "k" }
spilled4.tbl47.boundObjects = setmetatable({}, spilled5.tbl48)
end
end

spilled4.tbl47.boundRoots = setmetatable({}, {
__mode = "k",
})

do
if ok then
if result then
if result.__CiderInspectTargetState then
error("The Forest Deobfuscator ErrorID - contact MrHavoc on Discord: 3758810aaa")
end

do
if type(nil) ~= "table" then

do
spilled4.ciderInspectTargetState = {
active = false,
targetUserId = nil,
}

spilled4.ciderInspectTargetState.targetName = nil
spilled4.ciderInspectTargetState.targetDescription = nil
spilled4.ciderInspectTargetState.hookInstalled = false
end

do
spilled4.ciderInspectTargetState.hookVersion = 0

if ok then

do
do

do
do
do
do
do
if result then
result.__CiderInspectTargetState = spilled4.ciderInspectTargetState
end
end

spilled4.ciderInspectTargetState.refreshing = false
spilled4.ciderInspectTargetState.lastRefresh = tonumber(spilled4.ciderInspectTargetState.lastRefresh) or 0
spilled4.fn76 = nil

do
local function fn91()
local targetDescription = spilled4.ciderInspectTargetState.targetDescription
spilled4.ciderInspectTargetState.targetDescription = nil
spilled4.ciderInspectTargetState.preferDescription = false

if targetDescription then
pcall(function()
targetDescription:Destroy()
end)
end
end

spilled3.fn77 = function()
spilled4.ciderInspectTargetState.active = false
spilled4.ciderInspectTargetState.targetUserId = nil
spilled4.ciderInspectTargetState.targetName = nil
spilled4.ciderInspectTargetState.refreshing = false
spilled4.ciderInspectTargetState.lastRefresh = 0
fn91()
end

spilled4.fn78 = function(text, arg, targetDescription)
local targetUserId = tonumber(text)
if not targetUserId then
return
end

if spilled4.ciderInspectTargetState.targetUserId ~= targetUserId then
pcall(function()
GuiService:CloseInspectMenu()
end)

fn91()
spilled4.ciderInspectTargetState.refreshing = false
local ciderInspectTargetState2 = spilled4.ciderInspectTargetState
ciderInspectTargetState2.lastRefresh = 0
end

spilled4.ciderInspectTargetState.active = true
spilled4.ciderInspectTargetState.targetUserId = targetUserId

if arg ~= nil then
spilled4.ciderInspectTargetState.targetName = tostring(arg)
end

if targetDescription then
spilled4.fn60(targetDescription)
fn91()
spilled4.ciderInspectTargetState.targetDescription = targetDescription
spilled4.ciderInspectTargetState.preferDescription = true
end
end
end
end

do
do
local function fn91(player)
if type(0) == "thread" then
end

local num = tonumber(player)
if num then
return num
end

local function fn92()
return player.Id or player.UserId
end

local ok2, text = pcall(fn92)
if ok2 then
return tonumber(text)
end
return nil
end

if spilled4.ciderInspectTargetState.hookVersion ~= 2 then

do
do
if not hookmetamethod then
error("The Forest Deobfuscator ErrorID - contact MrHavoc on Discord: 1a86fcc25f")
end

spilled3.fn92 = hookmetamethod
end

do
if not getnamecallmethod then
error("The Forest Deobfuscator ErrorID - contact MrHavoc on Discord: dc1696bdba")
end

spilled3.fn93 = getnamecallmethod
end
end

do
spilled5.text = type(spilled3.fn92)

if spilled5.text == "function" and type(spilled3.fn93) == "function" then

do
spilled4.fn94 = nil

do
local function fn95(arg, ...)
local text2 = spilled3.fn93()
local ciderInspectTargetState2 = ok and result and result.__CiderInspectTargetState or spilled4.ciderInspectTargetState

if ciderInspectTargetState2 and ciderInspectTargetState2.active and arg == GuiService then
local list4 = { ... }

if text2 == "InspectPlayerFromUserId" then
local userId = spilled4.localPlayer2.UserId
local flag3 = fn91(list4[1]) == userId

if flag3 and ciderInspectTargetState2.targetUserId then
if ciderInspectTargetState2.preferDescription and ciderInspectTargetState2.targetDescription then
if type("preferDescription") == "table" then
end

local targetDescription = ciderInspectTargetState2.targetDescription
local targetName = ciderInspectTargetState2.targetName
targetName = targetName or tostring(ciderInspectTargetState2.targetUserId)
local defer2 = task.defer

defer2(function()
pcall(function()
GuiService:CloseInspectMenu()
end)

pcall(function()
GuiService:InspectPlayerFromHumanoidDescription(targetDescription, targetName)
end)
end)

return nil
end

list4[1] = ciderInspectTargetState2.targetUserId
end
elseif text2 == "InspectPlayerFromHumanoidDescription" then
local str2 = tostring(list4[2] or "")

if (str2 == spilled4.localPlayer2.Name or str2 == spilled4.localPlayer2.DisplayName) and ciderInspectTargetState2.targetDescription then
list4[1] = ciderInspectTargetState2.targetDescription
list4[2] = ciderInspectTargetState2.targetName or str2
end
end

return spilled4.fn94(arg, table.unpack(list4))
end

return spilled4.fn94(arg, ...)
end

spilled5.flag3 = type(newcclosure) == "function" and newcclosure(fn95)

if not spilled5.flag3 then
error("The Forest Deobfuscator ErrorID - contact MrHavoc on Discord: ca31902a4a")
end

spilled3.v19 = spilled5.flag3
end
end

do
local ok2, result2 = pcall(function()
return spilled3.fn92(game, "__namecall", spilled3.v19)
end)

if not ok2 then
error("The Forest Deobfuscator ErrorID - contact MrHavoc on Discord: 30f23cb8a3")
end

if type(result2) == "function" then
spilled4.fn94 = result2
spilled4.ciderInspectTargetState.hookInstalled = true

do
spilled4.ciderInspectTargetState.hookVersion = 2
end
end
end
end
end
end
end
end
end

spilled2.fn79 = function(text)
if type(text) ~= "string" then
return false
end
local v19 = string.lower(text)

for _, v20 in ipairs({ spilled4.localPlayer2.Name, spilled4.localPlayer2.DisplayName }) do
local text2 = string.lower(tostring(v20 or ""))
if text2 == "" then
continue
end

if v19 == text2 .. "'s avatar" or v19 == text2 .. "’s avatar" then
return true
end
end

return false
end

spilled2.fn80 = function()
if not spilled4.ciderInspectTargetState.active or not spilled4.ciderInspectTargetState.targetUserId then
return
end
local now = os.clock()
if spilled4.ciderInspectTargetState.refreshing or now - spilled4.ciderInspectTargetState.lastRefresh < 1.5 then
return
end
spilled4.ciderInspectTargetState.refreshing = true
spilled4.ciderInspectTargetState.lastRefresh = now

local function fn91()
local flag3 = not spilled4.ciderInspectTargetState.active
if flag3 or not spilled4.ciderInspectTargetState.targetUserId then
spilled4.ciderInspectTargetState.refreshing = false
return
end

pcall(function()
GuiService:CloseInspectMenu()
end)

task.wait()
local ok2 = false

if spilled4.ciderInspectTargetState.targetDescription then
local function fn92()
local inspectPlayerFromHumanoidDescrip = GuiService.InspectPlayerFromHumanoidDescription
local targetDescription = spilled4.ciderInspectTargetState.targetDescription
local targetName = spilled4.ciderInspectTargetState.targetName
local targetName2

if targetName then
targetName2 = targetName
else
local ciderInspectTargetState2 = spilled4.ciderInspectTargetState
targetName2 = tostring(ciderInspectTargetState2.targetUserId)
end

inspectPlayerFromHumanoidDescrip(GuiService, targetDescription, targetName2)
end

ok2 = pcall(fn92)
end

if not ok2 then
pcall(function()
GuiService:InspectPlayerFromUserId(spilled4.ciderInspectTargetState.targetUserId)
end)
end

task.delay(1.25, function()
spilled4.ciderInspectTargetState.refreshing = false
end)
end

task.defer(fn91)
end

spilled3.fn81 = function(instance5)
if spilled4.copyOutfitState.active then
return
end
local flag3 = not spilled4.fn59("Headless")
local flag4

if flag3 then
local flag5 = not spilled4.fn59("Korblox")
flag4 = flag5
else
flag4 = flag3
end

if flag4 then
spilled3.fn77()

if spilled4.fn76 then
local fn91 = spilled4.fn76
fn91(nil)
end

return
end

task.spawn(function()
local humanoid2 = instance5 and instance5:FindFirstChildOfClass("Humanoid")

if not humanoid2 and instance5 then
humanoid2 = instance5:WaitForChild("Humanoid", 10)
end

if not humanoid2 or not instance5.Parent or spilled4.copyOutfitState.active then
error("The Forest Deobfuscator ErrorID - contact MrHavoc on Discord: a76cfc317a")
end

local v19

pcall(function()
v19 = humanoid2:GetAppliedDescription()
end)

v19 = v19 or getTargetDescriptionCached(spilled4.localPlayer2.UserId)

if not v19 or spilled4.copyOutfitState.active then
(nil)[72] = nil
;(nil)[25] = nil
;(nil)[26] = nil
;(nil)[27] = nil
;(nil)[28] = nil
;(nil)[29] = nil
;(nil)[30] = nil
;(nil)[31] = nil
;(nil)[32] = nil
;(nil)[33] = nil
;(nil)[34] = nil
;(nil)[35] = nil
;(nil)[36] = nil
;(nil)[37] = nil
;(nil)[38] = nil
;(nil)[39] = nil
;(nil)[40] = nil
;(nil)[41] = nil
;(nil)[42] = nil
;(nil)[43] = nil
;(nil)[44] = nil
;(nil)[45] = nil
;(nil)[46] = nil
;(nil)[47] = nil
;(nil)[48] = nil
;(nil)[49] = nil
;(nil)[50] = nil
;(nil)[51] = nil
;(nil)[52] = nil
;(nil)[53] = nil
;(nil)[54] = nil
;(nil)[55] = nil
;(nil)[56] = nil
;(nil)[57] = nil
;(nil)[58] = nil
;(nil)[59] = nil
;(nil)[60] = nil
;(nil)[61] = nil
;(nil)[62] = nil
;(nil)[63] = nil
;(nil)[64] = nil
;(nil)[65] = nil
;(nil)[66] = nil
;(nil)[67] = nil
;(nil)[68] = nil
;(nil)[69] = nil
;(nil)[70] = nil
;(nil)[71] = nil
;(nil)[72] = nil
;(nil)[73] = nil
;(nil)[74] = nil
;(nil)[75] = nil
;(nil)[76] = nil
;(nil)[77] = nil
;(nil)[78] = nil
;(nil)[79] = nil
;(nil)[80] = nil
;(nil)[81] = nil
;(nil)[82] = nil
;(nil)[83] = nil
;(nil)[84] = nil
;(nil)[85] = nil
;(nil)[86] = nil
;(nil)[87] = nil
;(nil)[88] = nil
;(nil)[89] = nil
;(nil)[90] = nil
;(nil)[91] = nil
;(nil)[92] = nil
;(nil)[93] = nil
;(nil)[94] = nil
;(nil)[95] = nil
;(nil)[96] = nil
;(nil)[97] = nil
;(nil)[98] = nil
;(nil)[99] = nil
;(nil)[100] = nil
;(nil)[101] = nil
;(nil)[102] = nil
;(nil)[103] = nil
;(nil)[104] = nil
;(nil)[105] = nil
;(nil)[106] = nil
;(nil)[107] = nil
;(nil)[108] = nil
;(nil)[109] = nil
;(nil)[110] = nil
;(nil)[111] = nil
;(nil)[112] = nil
;(nil)[113] = nil
;(nil)[114] = nil
;(nil)[115] = nil
;(nil)[116] = nil
;(nil)[117] = nil
;(nil)[118] = nil
;(nil)[119] = nil
;(nil)[120] = nil
;(nil)[121] = nil
;(nil)[122] = nil
;(nil)[123] = nil
;(nil)[124] = nil
;(nil)[125] = nil
;(nil)[126] = nil
;(nil)[127] = nil
;(nil)[128] = nil
;(nil)[129] = nil
;(nil)[130] = nil
;(nil)[131] = nil
;(nil)[132] = nil
;(nil)[133] = nil
;(nil)[134] = nil
;(nil)[135] = nil
;(nil)[136] = nil
;(nil)[137] = nil
;(nil)[138] = nil
;(nil)[139] = nil
;(nil)[140] = nil
;(nil)[141] = nil
;(nil)[142] = nil
;(nil)[143] = nil
;(nil)[144] = nil
;(nil)[145] = nil
;(nil)[146] = nil
;(nil)[147] = nil
;(nil)[148] = nil
;(nil)[149] = nil
;(nil)[150] = nil
;(nil)[151] = nil
;(nil)[152] = nil
;(nil)[153] = nil
;(nil)[154] = nil
;(nil)[155] = nil
;(nil)[156] = nil
;(nil)[157] = nil
;(nil)[158] = nil
;(nil)[159] = nil
;(nil)[160] = nil
;(nil)[161] = nil
;(nil)[162] = nil
;(nil)[163] = nil
;(nil)[164] = nil
;(nil)[165] = nil
;(nil)[166] = nil
;(nil)[167] = nil
;(nil)[168] = nil
;(nil)[169] = nil
;(nil)[170] = nil
;(nil)[171] = nil
;(nil)[172] = nil
;(nil)[173] = nil
;(nil)[174] = nil
;(nil)[175] = nil
;(nil)[176] = nil
;(nil)[177] = nil
;(nil)[178] = nil
;(nil)[179] = nil
;(nil)[180] = nil
;(nil)[181] = nil
;(nil)[182] = nil
;(nil)[183] = nil
;(nil)[184] = nil
;(nil)[185] = nil
;(nil)[186] = nil
;(nil)[187] = nil
;(nil)[188] = nil
;(nil)[189] = nil
;(nil)[190] = nil
;(nil)[191] = nil
;(nil)[192] = nil
;(nil)[193] = nil
;(nil)[194] = nil
;(nil)[195] = nil
;(nil)[196] = nil
;(nil)[197] = nil
;(nil)[198] = nil
;(nil)[199] = nil
;(nil)[200] = nil
;(nil)[201] = nil
;(nil)[202] = nil
;(nil)[203] = nil
;(nil)[204] = nil
;(nil)[205] = nil
;(nil)[206] = nil
;(nil)[207] = nil
;(nil)[208] = nil
;(nil)[209] = nil
;(nil)[210] = nil
;(nil)[211] = nil
;(nil)[212] = nil
;(nil)[213] = nil
;(nil)[214] = nil
;(nil)[215] = nil
;(nil)[216] = nil
;(nil)[217] = nil
;(nil)[218] = nil
;(nil)[219] = nil
;(nil)[220] = nil
;(nil)[221] = nil
;(nil)[222] = nil
;(nil)[223] = nil
;(nil)[224] = nil
;(nil)[225] = nil
;(nil)[226] = nil
;(nil)[227] = nil
;(nil)[228] = nil
;(nil)[229] = nil
;(nil)[230] = nil
;(nil)[231] = nil
;(nil)[232] = nil
;(nil)[233] = nil
;(nil)[234] = nil
;(nil)[235] = nil
;(nil)[236] = nil
;(nil)[237] = nil
;(nil)[238] = nil
;(nil)[239] = nil
;(nil)[240] = nil
;(nil)[241] = nil
;(nil)[242] = nil
;(nil)[243] = nil
;(nil)[244] = nil
;(nil)[245] = nil
;(nil)[246] = nil
;(nil)[247] = nil
;(nil)[248] = nil
;(nil)[249] = nil
;(nil)[250] = nil
;(nil)[251] = nil
;(nil)[252] = nil
;(nil)[253] = nil
;(nil)[254] = nil
;(nil)[255] = nil
;(nil)[256] = nil
;(nil)[257] = nil
;(nil)[258] = nil
;(nil)[259] = nil
;(nil)[260] = nil
;(nil)[261] = nil
;(nil)[262] = nil
;(nil)[263] = nil
;(nil)[264] = nil
;(nil)[265] = nil
;(nil)[266] = nil
;(nil).Play = nil
if nil ~= "climb" then
return " ", "Enabled"
end
else
spilled4.fn60(v19)
local fn91 = spilled4.fn78
local userId = spilled4.localPlayer2.UserId
local localPlayer3 = spilled4.localPlayer2
fn91(userId, localPlayer3.DisplayName, v19)

if spilled4.fn76 then
spilled4.fn76(v19, spilled4.localPlayer2.UserId)
end

return
end

spilled4.fn76(v19, spilled4.localPlayer2.UserId)
end)
end

spilled3.fn82 = function(text, text2, arg)
if type(0) == "table" then
end

local text3 = type(text)
local flag3 = text3 ~= "string"

if not flag3 then
flag3 = type(text2) ~= "string"
end

if flag3 or text2 == "" then
return text
end

return text:gsub(text2:gsub("([^%w])", "%%%1"), function()
return tostring(arg or "")
end)
end

do
local function fn91(text)
local flag3 = type(text) == "string" and text ~= ""
return flag3 and string.match(text, "[%w_]") ~= nil
end

spilled2.fn83 = function(arg, text, arg2)
if type(arg) ~= "string" or type(text) ~= "string" or text == "" then
return arg, false
end
local list4 = {}
local v19 = fn91(string.sub(text, 1, 1))
local v20 = fn91(string.sub(text, -1))
local n126 = 1
local flag3 = false

while n126 <= #arg do
local num, num2 = string.find(arg, text, n126, true)

if not num then
list4[#list4 + 1] = string.sub(arg, n126)
break
else
local str2 = num > 1 and string.sub(arg, num - 1, num - 1) or ""
local str3 = num2 < #arg and string.sub(arg, num2 + 1, num2 + 1) or ""
local flag4 = not v19 or not fn91(str2)
local flag5 = not v20 or not fn91(str3)

if flag4 and flag5 then
list4[#list4 + 1] = string.sub(arg, n126, num - 1)
list4[#list4 + 1] = tostring(arg2 or "")
n126 = num2 + 1
flag3 = true
else
list4[#list4 + 1] = string.sub(arg, n126, num)
n126 = num + 1
end
end
end

return table.concat(list4), flag3
end
end
end

do
do
do
local function fn91(list4, tbl57, text, arg)
if type(text) ~= "string" or text == "" or tbl57[text] then
return
end
tbl57[text] = true
list4[#list4 + 1] = { from = text, to = tostring(arg or "") }
end

spilled2.fn84 = function(arg)
if type(0) == "vector" then
end

local list4 = {}
local tbl57 = {}

local function fn92(arg2, text, arg3, text2)
fn91(list4, tbl57, text, text2)
local lower = string.lower
fn91(list4, tbl57, string.lower(text), lower(text2))
local upper = string.upper
fn91(list4, tbl57, string.upper(text), upper(text2))
end

fn92(66848741, "@" .. spilled4.localPlayer2.Name, 343600480, "@" .. arg.username)
fn92(66848741, spilled4.localPlayer2.DisplayName, 435134908, arg.displayName)
fn92(66848741, spilled4.localPlayer2.Name, 486828789, arg.username)

table.sort(list4, function(arg2, arg3)
return #arg2.from > #arg3.from
end)

return list4
end
end
end

spilled4.fn85 = function(arg, arg2, arg3)
if type(0) == "table" then
end

local ok2, text = pcall(function()
return spilled4.Players2:GetUserThumbnailAsync(arg, arg2, arg3)
end)

if ok2 and type(text) == "string" and text ~= "" then
return text
end
return nil
end

spilled4.list3 = {}

spilled3.tbl49 = {
Enum.ThumbnailType.HeadShot,
"Size48x48",
"headshot",
}

do
spilled3.tbl50 = {
Enum.ThumbnailType.HeadShot,
"Size60x60",
"headshot",
}
end
end

do
spilled3.tbl51 = {
Enum.ThumbnailType.HeadShot,
"Size100x100",
"headshot",
}

spilled4.tbl52 = {}

do
spilled5.thumbnailType = Enum.ThumbnailType
spilled4.tbl52[1] = spilled5.thumbnailType.HeadShot
end
end

do
spilled4.tbl52[2] = "Size150x150"
spilled4.tbl52[3] = "headshot"

spilled3.tbl53 = {
Enum.ThumbnailType.HeadShot,
"Size420x420",
"headshot",
}

spilled4.tbl54 = {}

do
spilled5.avatarBust = Enum.ThumbnailType.AvatarBust
spilled4.tbl54[1] = spilled5.avatarBust
end
end

spilled4.tbl54[2] = "Size150x150"
spilled4.tbl54[3] = "bust"

spilled3.tbl55 = {
Enum.ThumbnailType.AvatarBust,
"Size352x352",
"bust",
}

spilled4.tbl56 = {}

do
spilled4.tbl56[1] = Enum.ThumbnailType.AvatarBust
end
end

do

do
spilled4.tbl56[2] = "Size420x420"
spilled4.tbl56[3] = "bust"
spilled4.tbl57 = {}

do
spilled5.avatarThumbnail__2 = Enum.ThumbnailType.AvatarThumbnail
spilled4.tbl57[1] = spilled5.avatarThumbnail__2
end
end

do
spilled4.tbl57[2] = "Size150x150"
spilled4.tbl57[3] = "full"

spilled3.tbl58 = {
Enum.ThumbnailType.AvatarThumbnail,
"Size352x352",
"full",
}

spilled4.tbl59 = {}

do
spilled5.avatarThumbnail = Enum.ThumbnailType.AvatarThumbnail
spilled4.tbl59[1] = spilled5.avatarThumbnail
end
end

spilled4.tbl59[2] = "Size420x420"
spilled4.tbl59[3] = "full"

do
spilled5.tbl60 = {
Enum.ThumbnailType.AvatarThumbnail,
"Size720x720",
"full",
}

spilled4.list3[1] = spilled3.tbl49
spilled4.list3[2] = spilled3.tbl50
spilled4.list3[3] = spilled3.tbl51
spilled4.list3[4] = spilled4.tbl52
spilled4.list3[5] = spilled3.tbl53
spilled4.list3[6] = spilled4.tbl54
spilled4.list3[7] = spilled3.tbl55
spilled4.list3[8] = spilled4.tbl56
spilled4.list3[9] = spilled4.tbl57
spilled4.list3[10] = spilled3.tbl58
spilled4.list3[11] = spilled4.tbl59
spilled4.list3[12] = spilled5.tbl60
end
end
end

do
do
do
spilled2.fn86 = function(arg)
local tbl49 = {}

for _, v19 in ipairs(spilled4.list3) do
local ok2, result2 = pcall(function()
return Enum.ThumbnailSize[v19[2]]
end)

if ok2 and result2 then
local v20 = spilled4.fn85(spilled4.localPlayer2.UserId, v19[1], result2)
local v21 = spilled4.fn85(arg, v19[1], result2)

if v20 and v21 then
tbl49[v20] = v21
end
end
end

return tbl49
end

spilled4.tbl48 = {}
spilled4.tbl48.serial = 0
spilled4.tbl48.active = false
spilled4.tbl48.userId = nil

do
spilled4.tbl48.description = nil
spilled4.tbl48.modelTemplate = nil
spilled4.tbl48.contentKinds = {}
end
end

spilled4.tbl48.overlays = setmetatable({}, {
__mode = "k",
})
end

spilled4.tbl48.boundImages = setmetatable({}, {
__mode = "k",
})

do
spilled4.tbl48.boundRoots = setmetatable({}, {
__mode = "k",
})

spilled4.tbl48.connections = {}

local function fn91()
for i = #spilled4.tbl48.connections, 1, -1 do
local connection4 = spilled4.tbl48.connections[i]
spilled4.tbl48.connections[i] = nil

if connection4 and connection4.Connected then
pcall(function()
connection4:Disconnect()
end)
end
end

spilled4.tbl48.boundImages = setmetatable({}, { __mode = "k" })
local tbl49 = spilled4.tbl48
tbl49.boundRoots = setmetatable({}, { __mode = "k" })
end

spilled4.fn87 = function(gui2)
local v19 = spilled4.tbl48.overlays[gui2]
if not v19 then
return
end
spilled4.tbl48.overlays[gui2] = nil

if gui2 and gui2.Parent then
pcall(function()
if gui2.ImageTransparency == 1 then
gui2.ImageTransparency = v19.imageTransparency
end
end)
end

if v19.viewport then
pcall(function()
v19.viewport:Destroy()
end)
end
end

spilled4.fn88 = function()
spilled4.tbl48.active = false
spilled4.tbl48.serial = spilled4.tbl48.serial + 1
fn91()

for k in pairs(spilled4.tbl48.overlays) do
spilled4.fn87(k)
end

spilled4.tbl48.overlays = setmetatable({}, { __mode = "k" })
spilled4.tbl48.contentKinds = {}
spilled4.tbl48.userId = nil

if spilled4.tbl48.modelTemplate then
pcall(function()
spilled4.tbl48.modelTemplate:Destroy()
end)

spilled4.tbl48.modelTemplate = nil
end

if spilled4.tbl48.description then
pcall(function()
spilled4.tbl48.description:Destroy()
end)

spilled4.tbl48.description = nil
end
end

spilled2.fn89 = function(gui2)
if not spilled4.tbl48.active or not gui2 then
return nil
end

local ok2, text = pcall(function()
return gui2.Image
end)

local flag3 = not ok2 or type(text) ~= "string"
if flag3 or text == "" then
return nil
end
local str2 = spilled4.tbl48.contentKinds[text]

if not str2 then
local text2 = string.lower(text)
local str3 = tostring(spilled4.localPlayer2.UserId)
local str4 = tostring(spilled4.tbl48.userId or "")
if not string.find(text, str3, 1, true) and (str4 == "" or not string.find(text, str4, 1, true)) then
return nil
end

if string.find(text2, "headshot", 1, true) then
str2 = "headshot"
elseif string.find(text2, "bust", 1, true) then
str2 = "bust"
else
if string.find(text2, "avatar", 1, true) or string.find(text2, "thumbnail", 1, true) then
str2 = "full"
end
end
end

if not str2 then
return nil
end

if str2 == "full" then
for i = 1, 8 do
if not gui2 then
break
end
local text2 = string.lower(gui2.Name or "")
if string.find(text2, "playerlist", 1, true) or string.find(text2, "player_list", 1, true) or string.find(text2, "player list", 1, true) or string.find(text2, "playercard", 1, true) or string.find(text2, "playerprofile", 1, true) then
return nil
end
local descendants = gui2:GetDescendants()

for i2 = 1, MathMin(#descendants, 100) do
local label3 = descendants[i2]

if label3:IsA("TextLabel") or label3:IsA("TextButton") then
local ok3, text3 = pcall(function()
local lower = string.lower
local text3 = label3.Text
local text4

if text3 then
text4 = text3
else
text4 = ""
end

return lower(text4)
end)

if ok3 and string.find(text3, "in this server", 1, true) then
return nil
end
end
end

gui2 = gui2.Parent
end
end

return str2
end
end
end

spilled2.fn90 = function(arg)
if type(0) ~= "number" then
end

local humanoidModelFromDescription
if not pcall(function()
humanoidModelFromDescription = spilled4.Players2:CreateHumanoidModelFromDescription(arg, Enum.HumanoidRigType.R15)
end) or not humanoidModelFromDescription then
return nil
end

for _, descendant in ipairs(humanoidModelFromDescription:GetDescendants()) do
if descendant:IsA("BasePart") then
descendant.Anchored = true
descendant.CanCollide = false
descendant.CanTouch = false
descendant.CanQuery = false
elseif descendant:IsA("Script") or descendant:IsA("LocalScript") then
descendant:Destroy()
end
end

local humanoid2 = humanoidModelFromDescription:FindFirstChildOfClass("Humanoid")

if humanoid2 then
humanoid2.DisplayDistanceType = Enum.HumanoidDisplayDistanceType.None
end

return humanoidModelFromDescription
end
end

do
do
do

do

do
do
local function fn95(instance5, arg)
local v19
local v20

for _, child in ipairs(instance5:GetChildren()) do
if child:IsA("BasePart") then
local n126 = child.Size / 2
local n127 = child.Position - n126
local n128 = child.Position + n126

if v19 then
local fn96 = MathMin
local z = v19.Z
local z2 = n127.Z
v19 = Vector3New(MathMin(v19.X, n127.X), MathMin(v19.Y, n127.Y), fn96(z, z2))
end

v19 = v19 or n127

if v20 then
local fn96 = MathMax
local z = v20.Z
local z2 = n128.Z
v20 = Vector3New(MathMax(v20.X, n128.X), MathMax(v20.Y, n128.Y), fn96(z, z2))
end

v20 = v20 or n128
end
end

if not v19 or not v20 then
return nil, nil
end
local n126 = v20 - v19
local n127 = (v19 + v20) / 2
local fn96 = MathMax
local y2 = n126.Y
return n127, fn96(y2, n126.X * 1.35, 4) / 2 * math.tan(MathRad(arg) / 2) * 1.08
end

spilled3.fn94 = function(parent, instance5, text)
local camera = Instance.new("Camera")
camera.FieldOfView = text == "full" and 28 or 24
camera.Parent = parent
parent.CurrentCamera = camera
local flag3 = text == "headshot"
local flag4

if flag3 then
flag4 = flag3
else
flag4 = text == "bust"
end

local humanoidRootPart
local n126

if flag4 then
local head = instance5:FindFirstChild("Head")
local upperTorso = instance5:FindFirstChild("UpperTorso") or instance5:FindFirstChild("Torso")

if head then
humanoidRootPart = head.Position + Vector3New(0, text == "bust" and -0.35 or -0.05, 0)
n126 = text == "bust" and 6.2 or 4.3
else
humanoidRootPart = nil
n126 = nil

if upperTorso then
humanoidRootPart = upperTorso.Position + Vector3New(0, 0.7, 0)
n126 = 5
end
end
end

if not humanoidRootPart then
humanoidRootPart, n126 = fn95(instance5, camera.FieldOfView)
end

if not humanoidRootPart then
humanoidRootPart = instance5:FindFirstChild("HumanoidRootPart")
humanoidRootPart = humanoidRootPart and humanoidRootPart.Position + Vector3New(0, 0.25, 0) or Vector3Zero
n126 = 12
end

local part = instance5:FindFirstChild("HumanoidRootPart")
part = part and part.CFrame.LookVector or Vector3New(0, 0, -1)
camera.CFrame = CFrameNew(humanoidRootPart + part * n126, humanoidRootPart)
end
end
end

do
local function fn95(parent)
if not spilled4.tbl48.active or not spilled4.tbl48.description or not parent.Parent then
return
end
local v19 = spilled2.fn89(parent)
if not v19 then
spilled4.fn87(parent)
return
end
local v20 = spilled4.tbl48.overlays[parent]
if v20 and v20.kind == v19 and v20.viewport and v20.viewport.Parent then
return
end
spilled4.fn87(parent)
local clone

if spilled4.tbl48.modelTemplate then
pcall(function()
clone = spilled4.tbl48.modelTemplate:Clone()
end)
end

if not clone then
return
end
local viewportFrame = Instance.new("ViewportFrame")
viewportFrame.Name = "CiderAvatarVisual"
viewportFrame.BackgroundTransparency = 1
viewportFrame.BorderSizePixel = 0
viewportFrame.Size = UDim2.new(1, 0, 1, 0)
viewportFrame.Position = UDim2.new(0, 0, 0, 0)
local fn96 = Vector2New
viewportFrame.AnchorPoint = fn96(0, 0)
viewportFrame.ZIndex = parent.ZIndex + 1
viewportFrame.Active = false
viewportFrame.Ambient = Color3RGB(190, 190, 190)
viewportFrame.LightColor = Color3RGB(255, 255, 255)
viewportFrame.LightDirection = Vector3New(-1, -1, -1)
local worldModel = Instance.new("WorldModel")
worldModel.Parent = viewportFrame
clone.Parent = worldModel
spilled3.fn94(viewportFrame, clone, v19)
local uiCorner = parent:FindFirstChildOfClass("UICorner")

if uiCorner then
uiCorner:Clone().Parent = viewportFrame
end

spilled4.tbl48.overlays[parent] = { viewport = viewportFrame, imageTransparency = parent.ImageTransparency, kind = v19 }
viewportFrame.Parent = parent
parent.ImageTransparency = 1
end

spilled3.fn93 = function(instance5)
if type(304591307) == "table" then
end

local n126 = bit32.bxor(304591307, 337554241)
if not instance5 or spilled4.tbl48.boundImages[instance5] or not instance5:IsA("ImageLabel") and not instance5:IsA("ImageButton") then
return
end
local tbl49 = spilled4.tbl48
local n127 = bit32.band(n126, 4294967295)
local n128 = bit32.band(n127, 65535)
local n129 = bit32.band(47808 * n128 + bit32.lshift(bit32.band(47808 * bit32.rshift(n127, 16) + 26885 * n128, 65535), 16), 4294967295)
local n130 = n129 % 4294967296 - n129 % 4294967296 % 1 + 2147890496
local n131 = bit32.band(bit32.bor(n126, 25698111), 4294967295)
local n132 = bit32.band(n131, 65535)
local n133 = bit32.band(17729 * n132 + bit32.lshift(bit32.band(17729 * bit32.rshift(n131, 16) + 38650 * n132, 65535), 16), 4294967295)
local n134 = n133 % 4294967296 - n133 % 4294967296 % 1
local n135 = bit32.band(bit32.band(n126, 25698111), 4294967295)
local n136 = bit32.band(n135, 65535)
local n137 = bit32.band(17727 * n136 + bit32.lshift(bit32.band(17727 * bit32.rshift(n135, 16) + 38650 * n136, 65535), 16), 4294967295)
local n138 = n130 + n134 + n137 % 4294967296 - n137 % 4294967296 % 1
local n139 = n138 % 4294967296 - n138 % 4294967296 % 1
tbl49.boundImages[instance5] = true

spilled4.tbl48.connections[#spilled4.tbl48.connections + 1] = instance5:GetPropertyChangedSignal("Image"):Connect(function()
local flag3 = bit32.bxor(bit32.bxor(n139 % 4294967296 - n139 % 4294967296 % 1, 0), 253565167) == 265927255
if not spilled4.tbl48.active then
return
end

task.defer(function()
if instance5.Parent then
fn95(instance5)
end
end)
end)

fn95(instance5)
end
end
end

do
do
local function fn94(instance5)
if type(496551046) == "function" then
end

local flag3 = not instance5

if not flag3 then
flag3 = spilled4.tbl48.boundRoots[instance5]
end

if flag3 then
return
end
spilled4.tbl48.boundRoots[instance5] = true
local descendantAdded = instance5.DescendantAdded

local connection4 = descendantAdded:Connect(function(arg)
if not spilled4.tbl48.active then
return
end
local fn95 = spilled3.fn93
fn95(arg)
end)

local tbl49 = spilled4.tbl48
tbl49.connections[#spilled4.tbl48.connections + 1] = connection4
end

local function fn95()
if not spilled4.tbl48.active then
return
end
local v19 = table.pack(spilled4.localPlayer2:FindFirstChildOfClass("PlayerGui"))

local list4 = {
CoreGui,
table.unpack(v19, 1, v19.n),
}

for _, instance5 in ipairs(list4) do
if instance5 then
fn94(instance5)

for _, descendant in ipairs(instance5:GetDescendants()) do
spilled3.fn93(descendant)
end
end
end
end

spilled4.fn76 = function(instance5, text)
spilled4.fn88()
if not instance5 or not spilled4.fn59("Headless") and not spilled4.fn59("Korblox") then
return
end
local clone

pcall(function()
clone = instance5:Clone()
end)

if not clone then
return
end
spilled4.fn60(clone)
local modelTemplate = spilled2.fn90(clone)
if not modelTemplate then
clone:Destroy()
return
end
spilled4.tbl48.description = clone
spilled4.tbl48.modelTemplate = modelTemplate
spilled4.tbl48.userId = tonumber(text) or spilled4.localPlayer2.UserId
spilled4.tbl48.active = true
spilled4.tbl48.serial = spilled4.tbl48.serial + 1
local serial = spilled4.tbl48.serial
fn95()

task.spawn(function()
local list4 = { spilled4.localPlayer2.UserId }
local flag3 = spilled4.tbl48.userId ~= spilled4.localPlayer2.UserId

if flag3 then
error("The Forest Deobfuscator ErrorID - contact MrHavoc on Discord: 4ed4df326a")
end

local contentKinds = {}

for _, v19 in ipairs(list4) do
for _, v20 in ipairs(spilled4.list3) do
local tbl49 = spilled4.tbl48
local flag4 = not tbl49.active

if flag4 or serial ~= spilled4.tbl48.serial then
error("The Forest Deobfuscator ErrorID - contact MrHavoc on Discord: e601efe063")
end

local ok2, result2 = pcall(function()
return Enum.ThumbnailSize[v20[2]]
end)

if ok2 then
if result2 then
local v21 = spilled4.fn85(v19, v20[1], result2)

if v21 then
contentKinds[v21] = v20[3]
end
end

continue
end

error("The Forest Deobfuscator ErrorID - contact MrHavoc on Discord: d0005a5cfd")
end
end

if not spilled4.tbl48.active then
error("The Forest Deobfuscator ErrorID - contact MrHavoc on Discord: f576420cf7")
end

local flag4 = serial ~= spilled4.tbl48.serial
if flag4 then
return
end
spilled4.tbl48.contentKinds = contentKinds
fn95()
end)
end
end
end
end
end

do

do

do
spilled3.fn93 = function(arg)
local v19 = spilled4.tbl47.identityCache[arg]
local flag3

if v19 then
local timestamp = v19.timestamp
flag3 = os.clock() - timestamp <= 60
else
flag3 = v19
end

if flag3 then
return v19.identity
end
local playerByUserId

pcall(function()
playerByUserId = spilled4.Players2:GetPlayerByUserId(arg)
end)

local v20 = playerByUserId and playerByUserId.Name or nil
local displayName = playerByUserId and playerByUserId.DisplayName or nil

if not v20 or not displayName then
local function fn97()
return game:GetService("UserService")
end

local ok2, result2 = pcall(fn97)

if ok2 and result2 then
local ok3, tbl49 = pcall(function()
return result2:GetUserInfosByUserIdsAsync({ arg })
end)

ok3 = ok3 and type(tbl49) == "table" and tbl49[1] or nil

if ok3 then
v20 = v20 or ok3.Username or ok3.Name
displayName = displayName or ok3.DisplayName
end
end
end

local v21

if not v20 then
local ok2, result2 = pcall(function()
return spilled4.Players2:GetNameFromUserIdAsync(arg)
end)

if not ok2 then
result2 = v20
end

v21 = result2
else
v21 = v20
end

local str2 = tostring(v21 or arg)
local tbl49 = { userId = arg, username = str2, displayName = tostring(displayName or str2), thumbnailMap = {} }
tbl49.replacements = spilled2.fn84(tbl49)
local identityCache = spilled4.tbl47.identityCache
local tbl50 = { identity = tbl49 }
tbl50.timestamp = os.clock()
identityCache[arg] = tbl50

task.spawn(function()
local thumbnailMap = spilled2.fn86(arg)
local v22 = spilled4.tbl47.identityCache[arg]

if v22 and v22.identity == tbl49 then
tbl49.thumbnailMap = thumbnailMap
end
end)

return tbl49
end

spilled3.fn96 = function(arg, arg2, arg3, spoofed)
local tbl49 = spilled4.tbl47.originals[arg]

if not tbl49 then
tbl49 = {}
spilled4.tbl47.originals[arg] = tbl49
end

local v19 = tbl49[arg2]

if not v19 then
tbl49[arg2] = { original = arg3, spoofed = spoofed }
else
v19.spoofed = spoofed
end
end

do
local function fn97()
for i = #spilled4.tbl47.connections, 1, -1 do
local connection4 = spilled4.tbl47.connections[i]
spilled4.tbl47.connections[i] = nil

if connection4 and connection4.Connected then
pcall(function()
connection4:Disconnect()
end)
end
end

spilled4.tbl47.boundObjects = setmetatable({}, { __mode = "k" })
spilled4.tbl47.boundRoots = setmetatable({}, { __mode = "k" })
end

spilled3.fn94 = function()
spilled4.tbl47.active = false
spilled4.tbl47.serial = spilled4.tbl47.serial + 1
fn97()

for k, original in pairs(spilled4.tbl47.originals) do
if k then
for k2, v19 in pairs(original) do
pcall(function()
if k[k2] == v19.spoofed then
k[k2] = v19.original
end
end)
end
end
end

spilled4.tbl47.originals = setmetatable({}, { __mode = "k" })
spilled4.tbl47.identity = nil
spilled4.copyOutfitState.guiIdentity = nil
end
end
end

do
local function fn97(text, arg)
if type(text) ~= "string" or text == "" then
return text
end
local list4 = {}

for i, replacement in ipairs(arg.replacements) do
local str2 = tostring(i)
local str3 = "\1CIDER_ID_" .. str2 .. "\2"
local fn98 = spilled2.fn83
local v19, v20 = fn98(text, replacement.from, str3)

if v20 then
list4[#list4 + 1] = { token = str3, value = replacement.to }
text = v19
end
end

for _, v19 in ipairs(list4) do
text = spilled3.fn82(text, v19.token, v19.value)
end

return text
end

local function fn98(text, arg)
if type(text) ~= "string" or text == "" then
return text
end
local v19 = arg.thumbnailMap[text]
if v19 then
return v19
end
local text2 = string.lower(text)
local str2 = tostring(spilled4.localPlayer2.UserId)
local find = string.find
if not find(text, str2, 1, true) or not (string.find(text2, "rbxthumb", 1, true) or string.find(text2, "thumbnail", 1, true) or string.find(text2, "headshot", 1, true) or string.find(text2, "avatar", 1, true) or string.find(text2, "userid", 1, true) or string.find(text2, "userids", 1, true)) then
return text
end
return spilled3.fn82(text, str2, tostring(arg.userId))
end

spilled4.fn95 = function(label3, arg)
if not label3 then
return
end

if label3:IsA("TextLabel") or label3:IsA("TextButton") or label3:IsA("TextBox") then
local ok2, result2 = pcall(function()
return label3.Text
end)

if ok2 then
if spilled2.fn79(result2) then
spilled2.fn80()
end

local text = fn97(result2, arg)

if text ~= result2 and pcall(function()
label3.Text = text
end) then
spilled3.fn96(label3, "Text", result2, text)
end
end
elseif label3:IsA("ImageLabel") or label3:IsA("ImageButton") then
local ok2, result2 = pcall(function()
return label3.Image
end)

if ok2 then
local image = fn98(result2, arg)

if image ~= result2 then
local function fn99()
label3.Image = image
end

if pcall(fn99) then
local fn100 = spilled3.fn96
fn100(label3, "Image", result2, image)
end
end
end
end
end
end
end

do
local function fn96(instance5, arg)
if type(41382458) == "boolean" then
end

local n126 = bit32.bxor(41382458, 126751968)
local n127 = bit32.band(n126, 4294967295)
local n128 = bit32.band(n127, 65535)
local n129 = bit32.band(8415 * n128 + bit32.lshift(bit32.band(8415 * bit32.rshift(n127, 16) + 25957 * n128, 65535), 16), 4294967295)
local n130 = n129 % 4294967296 - n129 % 4294967296 % 1 + 2512996974
local n131 = bit32.band(bit32.bor(n126, 88382802), 4294967295)
local n132 = bit32.band(n131, 65535)
local n133 = bit32.band(48706 * n132 + bit32.lshift(bit32.band(48706 * bit32.rshift(n131, 16) + 13621 * n132, 65535), 16), 4294967295)
local n134 = n133 % 4294967296 - n133 % 4294967296 % 1
local n135 = bit32.band(bit32.bxor(n126, 88382802), 4294967295)
local n136 = bit32.band(n135, 65535)
local n137 = bit32.band(8416 * n136 + bit32.lshift(bit32.band(8416 * bit32.rshift(n135, 16) + 25957 * n136, 65535), 16), 4294967295)
local n138 = n130 + n134 + n137 % 4294967296 - n137 % 4294967296 % 1
local n139 = n138 % 4294967296 - n138 % 4294967296 % 1
if not instance5 or spilled4.tbl47.boundObjects[instance5] then
return
end
local str2
local isTextLabel = instance5:IsA("TextLabel")

if isTextLabel or instance5:IsA("TextButton") or instance5:IsA("TextBox") then
str2 = "Text"
else
local isImageLabel = instance5:IsA("ImageLabel")

if isImageLabel or instance5:IsA("ImageButton") then
str2 = "Image"
end
end

if not str2 then
return
end

local ok2, result2 = pcall(function()
local flag3 = bit32.bxor(n139 % 4294967296 - n139 % 4294967296 % 1, 0) ~= 12450696

return instance5:GetPropertyChangedSignal(str2):Connect(function()
local flag4 = not spilled4.tbl47.active
if flag4 or spilled4.tbl47.identity ~= arg then
return
end
spilled4.fn95(instance5, arg)
end)
end)

if ok2 and result2 then
spilled4.tbl47.boundObjects[instance5] = true
spilled4.tbl47.connections[#spilled4.tbl47.connections + 1] = result2
end
end

local function fn97(instance5, arg)
if type(0) == "boolean" then
end

local flag3 = not instance5
if flag3 or spilled4.tbl47.boundRoots[instance5] then
return
end

local ok2, result2 = pcall(function()
return instance5.DescendantAdded:Connect(function(descendant)
local flag4 = not spilled4.tbl47.active
if flag4 or spilled4.tbl47.identity ~= arg then
return
end
fn96(descendant, arg)
local fn98 = spilled4.fn95
fn98(descendant, arg)
end)
end)

if ok2 and result2 then
spilled4.tbl47.boundRoots[instance5] = true
spilled4.tbl47.connections[#spilled4.tbl47.connections + 1] = result2
end
end

local function fn98(arg)
local v19 = table.pack(spilled4.localPlayer2:FindFirstChildOfClass("PlayerGui"))

local list4 = {
CoreGui,
table.unpack(v19, 1, v19.n),
}

for _, instance5 in ipairs(list4) do
if instance5 then
fn97(instance5, arg)
spilled4.fn95(instance5, arg)

local ok2, list5 = pcall(function()
return instance5:GetDescendants()
end)

if ok2 then
for _, v20 in ipairs(list5) do
fn96(v20, arg)
spilled4.fn95(v20, arg)
end
end
end
end
end

spilled3.fn91 = function(arg, arg2)
spilled3.fn94()
spilled4.fn88()
spilled4.fn78(arg)
spilled4.tbl47.active = true
spilled4.tbl47.serial = spilled4.tbl47.serial + 1
local serial = spilled4.tbl47.serial

task.spawn(function()
if type(0) == "boolean" then
end

local identity = spilled3.fn93(arg)
if not spilled4.tbl47.active or serial ~= spilled4.tbl47.serial then
return
end
local active = spilled4.copyOutfitState.active
local flag3 = not active

if not flag3 then
flag3 = arg2 ~= spilled4.n125
end

if flag3 then
return
end
spilled4.tbl47.identity = identity
spilled4.copyOutfitState.guiIdentity = identity
spilled4.fn78(arg, identity.displayName)

task.spawn(function()
local targetDescriptionCached = getTargetDescriptionCached(arg)
local flag4 = not spilled4.tbl47.active

if flag4 or serial ~= spilled4.tbl47.serial then
if targetDescriptionCached then
pcall(function()
targetDescriptionCached:Destroy()
end)
end

return
end

if targetDescriptionCached then
spilled4.fn78(arg, identity.displayName, targetDescriptionCached)
spilled4.fn76(targetDescriptionCached, arg)
end
end)

while spilled4.tbl47.active and serial == spilled4.tbl47.serial and spilled4.copyOutfitState.active and arg2 == spilled4.n125 do
fn98(identity)
task.wait(2)
end
end)
end
end

spilled4.fn92 = function(arg)
if not arg then
return
end

if arg.bodyColors then
pcall(function()
arg.bodyColors:Destroy()
end)

arg.bodyColors = nil
end
end

spilled4.teardown = function()
local colorSnapshot = spilled4.copyOutfitState.colorSnapshot
spilled4.copyOutfitState.active = false
spilled4.n125 += 1
spilled4.copyOutfitState.currentUserId = nil
spilled4.fn92(colorSnapshot)
spilled4.copyOutfitState.colorSnapshot = nil
spilled4.v18 = nil
spilled4.fn66()
spilled3.fn94()
spilled3.fn77()
spilled4.fn88()

if spilled4.connection2 then
spilled4.connection2:Disconnect()
spilled4.connection2 = nil
end

if spilled4.connection3 then
spilled4.connection3:Disconnect()
spilled4.connection3 = nil
end

clearAvatarCaches()

if typeof(animCleanup) == "function" then
animCleanup()
end

if ok and result then
if result.__CopyOutfitColorSnapshot and result.__CopyOutfitColorSnapshot ~= colorSnapshot then
spilled4.fn92(result.__CopyOutfitColorSnapshot)
end

result.__CopyOutfitColorSnapshot = nil
local copyOutfitState2 = result.__CopyOutfitState

if copyOutfitState2 == spilled4.copyOutfitState then
result.__CopyOutfitState = nil
end
end
end
end
end

do
do
spilled4.copyOutfitState.teardown = spilled4.teardown

spilled3.fn93 = function(instance5)
if not instance5 then
return nil
end
local tbl49 = { bodyColors = nil, partColors = {} }
local bodyColors = instance5:FindFirstChildOfClass("BodyColors")

if bodyColors then
tbl49.bodyColors = bodyColors:Clone()
end

for _, child in ipairs(instance5:GetChildren()) do
local isBasePart = child:IsA("BasePart")

if isBasePart then
tbl49.partColors[child.Name] = child.BrickColor
end
end

return tbl49
end

spilled3.fn94 = function(arg)
spilled4.fn92(spilled4.copyOutfitState.colorSnapshot)
local colorSnapshot = spilled3.fn93(arg)
spilled4.copyOutfitState.colorSnapshot = colorSnapshot

if ok and result then
result.__CopyOutfitColorSnapshot = colorSnapshot
end
end

spilled4.fn95 = function(arg)
return spilled4.copyOutfitState.active and arg == spilled4.n125
end

spilled4.fn96 = function(instance5, texture)
local head = instance5:FindFirstChild("Head")
if not head then
return
end

if spilled4.fn59("Headless") then
head.Transparency = 1
spilled3.fn61(head)
return
end

for _, child in ipairs(head:GetChildren()) do
local isDecal = child:IsA("Decal")
local flag3 = isDecal and (child.Name == "face" or child.Face == Enum.NormalId.Front)

if flag3 then
child:Destroy()
end
end

if head:IsA("MeshPart") then
local function fn103()
head.TextureID = ""
end

pcall(fn103)
end

local specialMesh = head:FindFirstChildOfClass("SpecialMesh")

if specialMesh then
pcall(function()
specialMesh.TextureId = ""
end)
end

local surfaceAppearance = head:FindFirstChildOfClass("SurfaceAppearance")

if surfaceAppearance then
pcall(function()
surfaceAppearance:Destroy()
end)
end

local flag3 = not texture

if not flag3 then
flag3 = texture == ""
end

if flag3 then
texture = "rbxassetid://0"
end

local decal = Instance.new("Decal")
decal.Name = "face"
decal.Face = Enum.NormalId.Front
decal.Texture = texture
decal.Parent = head
end

spilled3.fn97 = function(arg, instance5, arg2)
if type(334235051) == "boolean" then
end

local v19 = cacheGetTimed(spilled4.tbl37, spilled4.tbl38, arg, 20)
if v19 then
return v19
end
instance5 = instance5 and instance5:FindFirstChild("Head")
local fn103 = spilled3.fn72
local v20 = fn103(instance5)
if v20 then
return spilled4.fn73(arg, v20)
end

if arg2 and arg2.Face and arg2.Face ~= 0 then
return spilled3.fn74(arg2.Face, arg)
end
local fn104 = getCharacterAppearanceInfoCached
local v21 = fn104(arg)

if v21 and v21.assets then
for _, asset in ipairs(v21.assets) do
if asset.assetType and asset.assetType.id == 18 and asset.id then
return spilled3.fn74(asset.id, arg)
end
end
end

local ok2, instance6 = pcall(function()
return spilled4.Players2:CreateHumanoidModelFromUserId(arg)
end)

if ok2 and instance6 then
local head = instance6:FindFirstChild("Head")
local v22 = spilled3.fn72(head)
instance6:Destroy()
if v22 then
return spilled4.fn73(arg, v22)
end
end

return nil
end

spilled3.fn98 = function(instance5)
local tbl49 = {}

for _, child in ipairs(instance5:GetChildren()) do
if child:IsA("BasePart") then
tbl49[child.Name] = child.Size
end
end

return tbl49
end

spilled4.fn99 = function(instance5, instance6, tbl49, arg, tbl50)
local handle = instance5:FindFirstChild("Handle")
local flag3 = not handle
if flag3 or not handle:IsA("BasePart") then
return
end
local v19
local v20

for _, child in ipairs(handle:GetChildren()) do
if child:IsA("Attachment") then
local tbl51 = tbl50 and tbl50[child.Name] or nil

if type(tbl51) == "string" then
v19 = tbl51
break
else
if not (tbl51 ~= false) then
local tbl52 = arg or spilled4.fn70(instance6)

for k, instance7 in pairs(tbl52) do
if instance7 and instance7:IsA("BasePart") and instance7:FindFirstChild(child.Name) then
v19 = k
break
end
end
end

v20 = v19
end
else
v20 = v19
end

if v20 then
v19 = v20
break
else
v19 = v20
end
end

if not handle:GetAttribute("_cpBaseSizeX") then
handle:SetAttribute("_cpBaseSizeX", handle.Size.X)
handle:SetAttribute("_cpBaseSizeY", handle.Size.Y)
handle:SetAttribute("_cpBaseSizeZ", handle.Size.Z)

for _, child in ipairs(handle:GetChildren()) do
if child:IsA("Attachment") then
child:SetAttribute("_cpBasePosX", child.Position.X)
child:SetAttribute("_cpBasePosY", child.Position.Y)
child:SetAttribute("_cpBasePosZ", child.Position.Z)
end
end

local specialMesh = handle:FindFirstChildOfClass("SpecialMesh")

if specialMesh then
specialMesh:SetAttribute("_cpBaseScaleX", specialMesh.Scale.X)
specialMesh:SetAttribute("_cpBaseScaleY", specialMesh.Scale.Y)
specialMesh:SetAttribute("_cpBaseScaleZ", specialMesh.Scale.Z)
end
end

local n126

if v19 then
local v21 = tbl49[v19]
local instance7 = instance6:FindFirstChild(v19)
local isBasePart = v21 and instance7 and instance7:IsA("BasePart")
n126 = nil

if isBasePart then
n126 = (instance7.Size.X / math.max(v21.X, 0.001) + instance7.Size.Y / math.max(v21.Y, 0.001) + instance7.Size.Z / math.max(v21.Z, 0.001)) / 3
end
end

local function fn103(arg2)
handle:GetAttribute("_cpBaseSizeX")
handle:GetAttribute("_cpBaseSizeY")
error("The Forest Deobfuscator ErrorID - contact MrHavoc on Discord: de62f1ccea")
end

if n126 and math.abs(n126 - 1) > 0.01 then
fn103(152048623, n126, 44151661)
else
fn103(214348906, 1, 44151661)
end
end

spilled3.fn100 = function(instance5, arg, arg2, arg3)
for _, child in ipairs(instance5:GetChildren()) do
if spilled4.fn69(child.ClassName) then
spilled4.fn99(child, instance5, arg, arg2, arg3)
end
end
end
end

spilled3.fn101 = function(tbl49, instance5)
local humanoid2 = instance5:FindFirstChildOfClass("Humanoid")
if not humanoid2 or not tbl49 then
return false
end

for _, key in ipairs(spilled2.options2) do
pcall(function()
tbl49[key] = 0
end)
end

local function fn103()
humanoid2:ApplyDescription(tbl49)
end

return (pcall(fn103))
end

do
local function fn103(arg)
local text = typeof(arg)
if text == "Color3" then
return arg
end

if text == "BrickColor" then
return arg.Color
end

if text == "number" then
if type("number") == "thread" then
end

local ok2, result2 = pcall(function()
return BrickColor.new(arg)
end)

if ok2 and result2 then
return result2.Color
end
end

return nil
end

spilled4.fn102 = function(arg, parent, instance5, arg2)
if type(435600856) == "nil" then
end

if not parent then
return
end
local bodyColors = parent:FindFirstChildOfClass("BodyColors")

if not bodyColors then
bodyColors = Instance.new("BodyColors")
bodyColors.Parent = parent
end

local bodyColors2 = arg2 and arg2.bodyColors or nil
instance5 = instance5 and instance5:FindFirstChildOfClass("BodyColors")
local headColor3 = bodyColors2 and bodyColors2.HeadColor3 or arg and fn103(arg.HeadColor) or instance5 and instance5.HeadColor3
local leftArmColor3 = bodyColors2 and bodyColors2.LeftArmColor3 or arg and fn103(arg.LeftArmColor) or instance5 and instance5.LeftArmColor3
local rightArmColor3 = bodyColors2 and bodyColors2.RightArmColor3 or arg and fn103(arg.RightArmColor) or instance5 and instance5.RightArmColor3
local torsoColor3 = bodyColors2 and bodyColors2.TorsoColor3 or arg and fn103(arg.TorsoColor)

if not torsoColor3 then
if instance5 then
torsoColor3 = instance5.TorsoColor3
else
torsoColor3 = instance5
end
end

local leftLegColor3 = bodyColors2 and bodyColors2.LeftLegColor3 or arg and fn103(arg.LeftLegColor) or instance5 and instance5.LeftLegColor3
local rightLegColor3 = bodyColors2 and bodyColors2.RightLegColor3 or arg and fn103(arg.RightLegColor) or instance5 and instance5.RightLegColor3
local partColors = arg2 and arg2.partColors or nil

local function fn104(arg3, arg4, arg5)
if partColors then
local v19 = fn103(partColors[arg4])
if v19 then
return v19
end
end

return arg5
end

if headColor3 then
bodyColors.HeadColor3 = headColor3
end

if leftArmColor3 then
bodyColors.LeftArmColor3 = leftArmColor3
end

if rightArmColor3 then
bodyColors.RightArmColor3 = rightArmColor3
end

if torsoColor3 then
bodyColors.TorsoColor3 = torsoColor3
end

if leftLegColor3 then
bodyColors.LeftLegColor3 = leftLegColor3
end

if rightLegColor3 then
bodyColors.RightLegColor3 = rightLegColor3
end

for k, v19 in pairs({
Head = fn104(455801534, "Head", 4041325240, 417593404),
LeftArm = fn104(239255052, "LeftArm", leftArmColor3, 417593404),
RightArm = fn104(85525528, "RightArm", rightArmColor3, 417593404),
["Left Arm"] = fn104(191413798, "Left Arm", leftArmColor3, 417593404),
["Right Arm"] = fn104(100725384, "Right Arm", rightArmColor3, 417593404),
LeftUpperArm = fn104(64316617, "LeftUpperArm", leftArmColor3, 417593404),
LeftLowerArm = fn104(69280917, "LeftLowerArm", leftArmColor3, 417593404),
LeftHand = fn104(272911310, "LeftHand", leftArmColor3, 417593404),
RightUpperArm = fn104(10464876, "RightUpperArm", rightArmColor3, 417593404),
RightLowerArm = fn104(292217627, "RightLowerArm", rightArmColor3, 417593404),
RightHand = fn104(101706172, "RightHand", rightArmColor3, 417593404),
Torso = fn104(31415590, "Torso", torsoColor3, 417593404),
UpperTorso = fn104(115777505, "UpperTorso", torsoColor3, 417593404),
LowerTorso = fn104(451108791, "LowerTorso", torsoColor3, 417593404),
LeftLeg = fn104(419705412, "LeftLeg", leftLegColor3, 417593404),
LeftUpperLeg = fn104(455245041, "LeftUpperLeg", leftLegColor3, 417593404),
LeftLowerLeg = fn104(470705408, "LeftLowerLeg", leftLegColor3, 417593404),
LeftFoot = fn104(284211346, "LeftFoot", leftLegColor3, 417593404),
["Left Leg"] = fn104(130658249, "Left Leg", leftLegColor3, 417593404),
["Right Leg"] = fn104(529898873, "Right Leg", rightLegColor3, 417593404),
RightLeg = fn104(138164489, "RightLeg", rightLegColor3, 417593404),
RightUpperLeg = fn104(83142504, "RightUpperLeg", rightLegColor3, 417593404),
RightLowerLeg = fn104(493018955, "RightLowerLeg", rightLegColor3, 417593404),
RightFoot = fn104(44827915, "RightFoot", rightLegColor3, 417593404),
}) do
if v19 then
local instance6 = parent:FindFirstChild(k)

if instance6 and instance6:IsA("BasePart") then
pcall(function()
instance6.Color = v19
end)
end
end
end
end
end
end

do
spilled4.n126 = 0
spilled4.fn103 = nil

spilled3.fn104 = function(arg, arg2)
if type(0) == "vector" then
end

local tbl49 = {
width = arg2 and arg2.WidthScale or 1,
depth = arg2 and arg2.DepthScale or 1,
height = arg2 and arg2.HeightScale or 1,
head = arg2 and arg2.HeadScale or 1,
proportion = arg2 and arg2.ProportionScale or 0,
}

tbl49.bodyType = arg2 and arg2.BodyTypeScale or 0

local ok2, player = pcall(function()
return spilled4.Players2:GetPlayerByUserId(arg)
end)

local character2 = ok2 and player and player.Character
local humanoid2 = character2 and character2:FindFirstChildOfClass("Humanoid")
if not humanoid2 then
return tbl49
end

local ok3, tbl50 = pcall(function()
return humanoid2:GetAppliedDescription()
end)

local function fn106(arg3, arg4, arg5, arg6, arg7)
local instance5 = humanoid2:FindFirstChild(arg3)
if instance5 and instance5:IsA("NumberValue") then
return instance5.Value
end

if tbl50 then
local ok4, result2 = pcall(function()
return tbl50[arg5]
end)

if ok4 then
ok4 = type(result2) == "number"
end

if ok4 then
return result2
end
end

return arg7
end

tbl49.width = fn106("BodyWidthScale", 501413084, "WidthScale", 453523933, tbl49.width)
tbl49.depth = fn106("BodyDepthScale", 399439417, "DepthScale", 453523933, tbl49.depth)
tbl49.height = fn106("BodyHeightScale", 363434415, "HeightScale", 453523933, tbl49.height)
tbl49.head = fn106("HeadScale", 250694264, "HeadScale", 453523933, tbl49.head)
tbl49.proportion = fn106("BodyProportionScale", 487825281, "ProportionScale", 453523933, tbl49.proportion)
tbl49.bodyType = fn106("BodyTypeScale", 193840070, "BodyTypeScale", 453523933, tbl49.bodyType)
return tbl49
end

do
spilled4.fn105 = function(instance5)
local charchanger = tbl36 and tbl36.charchanger

if not charchanger then
error("The Forest Deobfuscator ErrorID - contact MrHavoc on Discord: f6f55e27bd")
end

if not instance5 then
error("The Forest Deobfuscator ErrorID - contact MrHavoc on Discord: 9790d8be0e")
end

if not instance5.Parent then
error("The Forest Deobfuscator ErrorID - contact MrHavoc on Discord: 44d5e4d0d7")
end

local humanoid2 = instance5:FindFirstChildOfClass("Humanoid")

if not humanoid2 then
error("The Forest Deobfuscator ErrorID - contact MrHavoc on Discord: ecbd1ae52f")
end

if charchanger.enabled then
local tbl49 = { BodyWidthScale = charchanger.width, BodyDepthScale = charchanger.depth, BodyHeightScale = charchanger.height }
tbl49.HeadScale = charchanger.head
tbl49.BodyProportionScale = charchanger.proportion
tbl49.BodyTypeScale = charchanger.bodyType
local v19, v20, v21 = pairs(tbl49)
local v22, v23, num = q_1()

if v22 then
if type(num) ~= "number" then
error("The Forest Deobfuscator ErrorID - contact MrHavoc on Discord: 30f5fe845b")
end

local instance6 = humanoid2:FindFirstChild(v23)

if instance6 then
if instance6:IsA("NumberValue") and math.abs(instance6.Value - num) > 0.001 then
error("The Forest Deobfuscator ErrorID - contact MrHavoc on Discord: fc28efd8cb")
end

error("The Forest Deobfuscator ErrorID - contact MrHavoc on Discord: c05ef1ec20")
end

error("The Forest Deobfuscator ErrorID - contact MrHavoc on Discord: 9709ccee17")
end

error("The Forest Deobfuscator ErrorID - contact MrHavoc on Discord: 49335ea81a")
end

error("The Forest Deobfuscator ErrorID - contact MrHavoc on Discord: 46cfb90132")
end
end
end

do
local function fn106(arg)
if type(274437596) == "buffer" then
end

spilled4.n126 += 1
local n127 = spilled4.n126
local charchanger = tbl36

if tbl36 then
charchanger = tbl36.charchanger
end

local seconds = charchanger and tonumber(charchanger.enforceIntervalSeconds) or 0.8
local spawn2 = task.spawn

spawn2(function()
while n127 == spilled4.n126 do
task.wait(seconds)
local character2 = spilled4.localPlayer2.Character
local flag3 = not character2

if not flag3 then
flag3 = not character2.Parent
end

if flag3 then
arg = nil
else
arg = character2
end

if arg then
spilled4.fn105(arg)
end
end
end)
end

if ok then

do
if result then
spilled5.util = {
Set = function(tableValue)
if type(tableValue) ~= "table" then
return
end

for k, v19 in pairs(tableValue) do
if tbl36.charchanger[k] ~= nil then
tbl36.charchanger[k] = v19
end
end

if tableValue.enabled ~= nil then
local bodySize3 = shared.Cider.Char["Body Size"]
local enabled = tableValue.enabled == true
bodySize3.Enabled = enabled
end

spilled4.fn105(spilled4.localPlayer2.Character)
end,
Enable = function()
tbl36.charchanger.enabled = true
shared.Cider.Char["Body Size"].Enabled = true
spilled4.fn105(spilled4.localPlayer2.Character)
fn106(spilled4.localPlayer2.Character)
local currentUserId = spilled4.copyOutfitState.currentUserId or spilled4.v18 or spilled4.fn75()

if currentUserId then
spilled4.fn103(currentUserId)
end
end,
}

spilled5.util.Disable = function()
tbl36.charchanger.enabled = false
shared.Cider.Char["Body Size"].Enabled = false
spilled4.n126 += 1
local currentUserId = spilled4.copyOutfitState.currentUserId or spilled4.v18
local currentUserId2

if currentUserId then
currentUserId2 = currentUserId
else
currentUserId2 = spilled4.fn75()
end

if currentUserId2 then
spilled4.fn103(currentUserId2)
end
end

spilled5.util.Reapply = function()
spilled4.fn105(spilled4.localPlayer2.Character)
local currentUserId = spilled4.copyOutfitState.currentUserId or spilled4.v18 or spilled4.fn75()

if currentUserId then
spilled4.fn103(currentUserId)
end
end

result.nxhbtc = spilled5.util
end

spilled3.fn107 = function(arg, parent, arg2)
if not spilled4.fn95(arg2) then
return
end
local fn109 = getCharacterAppearanceModel
local instance5 = fn109(arg)
if not instance5 then
return
end

if not spilled4.fn95(arg2) then
instance5:Destroy()
return
end
clearCopyChildren(parent)
local flag3 = instance5:FindFirstChild("Head") ~= nil
local fn110 = hasAnySourceBodyPart
local v19 = fn110(instance5)
local flag4 = not flag3 or not v19
local instance6
local instance7

if flag4 then
local v20

v20, instance7 = pcall(function()
return spilled4.Players2:CreateHumanoidModelFromUserId(arg)
end)

v20 = v20 and instance7
instance6 = nil

if v20 then
instance6 = instance7
else
instance7 = instance5
end
else
instance7 = instance5
end

if not spilled4.fn95(arg2) then
if instance6 then
instance6:Destroy()
end

instance5:Destroy()
return
end

local v20 = spilled4.fn60(getTargetDescriptionCached(arg))
tbl36.charchanger.targetScales = spilled3.fn104(arg, v20)
local v21 = spilled3.fn101(v20, parent)
task.wait()
local n127 = bit32.band(108395218, 4294967295)
local n128 = bit32.band(n127, 65535)
local n129 = bit32.band(33423 * n128 + bit32.lshift(bit32.band(33423 * bit32.rshift(n127, 16) + 1114 * n128, 65535), 16), 4294967295)
local n130 = n129 % 4294967296 - n129 % 4294967296 % 1 + 2958889377
local n131 = bit32.band(bit32.bor(108395218, 314212559), 4294967295)
local n132 = bit32.band(n131, 65535)
local n133 = bit32.band(32114 * n132 + bit32.lshift(bit32.band(32114 * bit32.rshift(n131, 16) + 64421 * n132, 65535), 16), 4294967295)
local n134 = n133 % 4294967296 - n133 % 4294967296 % 1
local n135 = bit32.band(bit32.band(108395218, 314212559), 4294967295)
local n136 = bit32.band(n135, 65535)
local n137 = bit32.band(32112 * n136 + bit32.lshift(bit32.band(32112 * bit32.rshift(n135, 16) + 64421 * n136, 65535), 16), 4294967295)
local n138 = n137 % 4294967296 - n137 % 4294967296 % 1
local n139 = n130 + n134 + n138
local n140 = n139 % 4294967296 - n139 % 4294967296 % 1
local v22

if v21 then
v22 = spilled3.fn93(parent)
end

local tbl49

if v22 and v22.bodyColors then
tbl49 = { bodyColors = v22.bodyColors:Clone(), partColors = {} }
local partColors = v22.partColors or {}

for k, partColor in pairs(partColors) do
tbl49.partColors[k] = partColor
end
end

if not spilled4.fn95(arg2) then
spilled4.fn92(v22)
spilled4.fn92(tbl49)

if instance6 then
instance6:Destroy()
end

instance5:Destroy()
return
end

local instance8

if v21 then
local function fn111()
return spilled4.Players2:CreateHumanoidModelFromUserId(arg)
end

local ok2, result2 = pcall(fn111)
ok2 = ok2 and result2
instance8 = nil

if ok2 then
instance8 = result2
end
else
instance8 = nil
end

local instance9 = instance8 or instance7
local fn111 = spilled3.fn97
local n141 = bit32.bxor(n140, 194056537)
local n142 = n141
local v23 = fn111(arg, instance9, v20)
local v24 = spilled3.fn98(instance9)
local v25 = spilled4.fn70(parent)
local v26 = spilled4.fn71(v25)

for _, v27 in ipairs(spilled4.list2) do
if v21 then
if v27 == "Head" then
local fn112 = spilled4.fn96
local n143 = bit32.bxor(n142 % 4294967296 - n142 % 4294967296 % 1, 368907383)
fn112(parent, v23)
n142 = bit32.bxor(n143, 368907383)
end
else
local instance10 = instance9:FindFirstChild(v27) or instance7:FindFirstChild(v27)
local parent2 = parent:FindFirstChild(v27)

if instance10 and parent2 then
parent2.Transparency = instance10.Transparency
local specialMesh = instance10:FindFirstChildOfClass("SpecialMesh")
local specialMesh2 = parent2:FindFirstChildOfClass("SpecialMesh")

if specialMesh then
if not specialMesh2 then
specialMesh:Clone().Parent = parent2
else
specialMesh2.MeshId = specialMesh.MeshId
specialMesh2.TextureId = specialMesh.TextureId
specialMesh2.Scale = specialMesh.Scale
specialMesh2.Offset = specialMesh.Offset
end
elseif specialMesh2 then
specialMesh2:Destroy()
end

local function fn112()
if instance10:IsA("MeshPart") and parent2:IsA("MeshPart") then
parent2.MeshId = instance10.MeshId
parent2.TextureID = instance10.TextureID
end
end

pcall(fn112)

for _, child in ipairs(instance10:GetChildren()) do
if child:IsA("Attachment") then
local part = parent2:FindFirstChild(child.Name)

if part then
part.Position = child.Position
part.Orientation = child.Orientation
else
child:Clone().Parent = parent2
end
end
end

if v27 == "Head" then
spilled4.fn96(parent, v23)
end
end
end
end

if not spilled4.fn95(arg2) then
spilled4.fn92(v22)

if instance8 then
instance8:Destroy()
end

if instance6 then
instance6:Destroy()
end

instance5:Destroy()
return
end

for _, child in ipairs(instance7:GetChildren()) do
if spilled2.fn68(child.ClassName) and not (v21 and child.ClassName == "CharacterMesh") then
local clone = child:Clone()
clone.Parent = parent

if spilled4.fn69(clone.ClassName) then
spilled4.fn99(clone, parent, v24, v25, v26)
end
end
end

local n143 = 0
local n144 = n142 % 4294967296 - n142 % 4294967296 % 1
local n145 = bit32.bxor(n144, 167554666)

local function fn112(arg3)
n143 += 1
local n146 = n143
local delay2 = task.delay
local seconds = arg3 or 0

local function fn113()
if n146 ~= n143 or not spilled4.fn95(arg2) then
return
end

if not parent.Parent then
return
end
local humanoid2 = parent:FindFirstChildOfClass("Humanoid")

if humanoid2 then
pcall(function()
humanoid2:BuildRigFromAttachments()
end)
end

spilled4.fn96(parent, v23)
spilled4.fn62(parent)
local fn114 = spilled4.fn63
fn114(parent, arg)
end

delay2(seconds, fn113)
end

local humanoid2 = parent:FindFirstChildOfClass("Humanoid")

if humanoid2 then
local function fn113()
humanoid2:BuildRigFromAttachments()
end

pcall(fn113)
end

if not spilled4.fn95(arg2) then
spilled4.fn92(v22)
spilled4.fn92(tbl49)

if instance8 then
instance8:Destroy()
end

if instance6 then
instance6:Destroy()
end

instance5:Destroy()
return
end

spilled4.fn102(v20, parent, instance9, v22)
spilled4.fn92(v22)
spilled4.fn96(parent, v23)
spilled4.fn62(parent)
spilled3.fn94(parent)
spilled4.fn105(parent)

task.defer(function()
for _, seconds in ipairs({ 0.1, 0.28, 0.55 }) do
task.wait(seconds)
if not spilled4.fn95(arg2) or not parent.Parent then
spilled4.fn92(tbl49)
return
end

if tbl49 then
if tbl49.bodyColors then
local ok2, instance10 = pcall(function()
return tbl49.bodyColors:Clone()
end)

if ok2 and instance10 then
pcall(function()
local bodyColors = parent:FindFirstChildOfClass("BodyColors")

if bodyColors then
bodyColors:Destroy()
end

instance10.Parent = parent
end)
end
end

local partColors = tbl49.partColors

if not partColors then
partColors = {}
end

for k, partColor in pairs(partColors) do
local part = parent:FindFirstChild(k)

if part and part:IsA("BasePart") and partColor then
pcall(function()
part.BrickColor = partColor
end)
end
end

local fn113 = spilled4.fn102
fn113(nil, parent, nil, tbl49)
else
spilled4.fn102(v20, parent, nil, nil)
end

spilled4.fn105(parent)
spilled4.fn62(parent)
end

spilled4.fn92(tbl49)
end)

spilled4.fn66()
local childAdded = parent.ChildAdded
local n146 = bit32.bxor(n145, 300926014)

spilled4.connection = childAdded:Connect(function(instance10)
if spilled4.fn69(instance10.ClassName) then
local function fn113()
if not spilled4.fn95(arg2) then
return
end

if not parent.Parent then
return
end
local v27 = spilled4.fn70(parent)
local v28 = spilled4.fn71(v27)
spilled4.fn99(instance10, parent, v24, v27, v28)
fn112(0.03)
end

task.defer(fn113)
else
local flag5 = instance10.Name == "Head"

if flag5 or instance10:IsA("Decal") then
if instance10.Name == "Head" then
local fn113 = spilled3.fn65
fn113(instance10)
end

fn112(0.02)
end
end
end)

spilled3.fn65(parent:FindFirstChild("Head"))
local spawn2 = task.spawn

local function fn113()
for _, seconds in ipairs({ 0.05, 0.12, 0.24, 0.4, 0.65, 0.95 }) do
task.wait(seconds)
if not spilled4.fn95(arg2) or not parent.Parent then
return
end
fn112(0.02)
end
end

spawn2(fn113)
local flag5 = false
local flag6 = false
local fn114

fn114 = function()
if flag5 then
flag6 = true
return
end
flag5 = true

task.delay(0.03, function()
flag5 = false
if not spilled4.fn95(arg2) then
spilled4.fn66()
return
end
local parent2 = parent.Parent
if not parent2 then
spilled4.fn66()
return
end
local v27 = spilled4.fn70(parent)
local v28 = spilled4.fn71(v27)
spilled3.fn100(parent, v24, v27, v28)
fn112(0.02)

if flag6 then
flag6 = false
fn114()
end
end)
end

local function fn115()
fn114()
end

local humanoid3 = parent:FindFirstChildOfClass("Humanoid")

if humanoid3 then
local function fn116(instance10)
if not instance10 or not instance10:IsA("NumberValue") or not spilled3.tbl46[instance10.Name] then
return
end
local connection4 = instance10:GetPropertyChangedSignal("Value"):Connect(fn115)
local list4 = spilled4.list
local n147 = #spilled4.list
list4[n147 + 1] = connection4
end

for _, child in ipairs(humanoid3:GetChildren()) do
fn116(child)
end

spilled4.list[#spilled4.list + 1] = humanoid3.ChildAdded:Connect(function(child)
fn116(child)
end)
end

task.delay(0.2, fn115)

if instance8 then
instance8:Destroy()
end

if instance6 then
instance6:Destroy()
local bxor2 = bit32.bxor
local n147 = bit32.bxor(n146, 0)
bxor2(3688019424, n147)
end

instance5:Destroy()
end

spilled3.fn108 = function(arg)
spilled4.fn66()
if not arg then
return
end
clearCopyChildren(arg)
end
end

do
local function fn109(arg, arg2)
local flag3 = false

for _, seconds in ipairs({ 0, 0.45, 1.25, 3 }) do
task.delay(seconds, function()
local flag4 = flag3
local flag5

if flag3 then
flag5 = flag4
else
flag5 = not spilled4.copyOutfitState.active
end

if flag5 or arg2 ~= spilled4.n125 then
return
end
local emoteMimic = result and result.EmoteMimic

if emoteMimic and type(emoteMimic.SetTargetUserId) == "function" then
local ok2, result2 = pcall(function()
return emoteMimic.SetTargetUserId(arg)
end)

if ok2 and result2 then
flag3 = true
end
end
end)
end
end

spilled4.fn103 = function(currentUserId)
if not spilled4.copyOutfitState.active or not shared.Cider.Char.Enabled then
return
end
local character2 = spilled4.localPlayer2.Character
if not character2 then
return
end
spilled4.n125 += 1
local n127 = spilled4.n125
spilled4.v18 = currentUserId
spilled4.copyOutfitState.currentUserId = currentUserId
spilled3.fn108(character2)
local fn110 = spilled3.fn91
fn110(currentUserId, n127)

task.spawn(function()
if not spilled4.copyOutfitState.active or n127 ~= spilled4.n125 then
return
end
local fn111 = spilled3.fn107
fn111(currentUserId, character2, n127)
fn109(currentUserId, n127)
local fn112 = spilled4.fn63
fn112(character2, currentUserId)

task.delay(1, function()
local active = n127 == spilled4.n125 and spilled4.copyOutfitState.active
local active2

if active then
local parent = character2.Parent
active2 = parent
else
active2 = active
end

if active2 then
spilled4.fn63(character2, currentUserId)
end
end)

task.delay(3, function()
local active = n127 == spilled4.n125

if active then
local copyOutfitState2 = spilled4.copyOutfitState
active = copyOutfitState2.active
end

if active and character2.Parent then
local fn113 = spilled4.fn63
fn113(character2, currentUserId)
end
end)
end)
end
end

if ok then
if result then

do
do
do
spilled4.setTargetUserId = function(arg)
local currentUserId = resolveUserToId(arg)
if not currentUserId then
return
end
spilled4.v18 = currentUserId
spilled4.copyOutfitState.currentUserId = currentUserId
spilled4.fn103(currentUserId)
end
end
end
end

do
do
local function reapply()
local currentUserId = spilled4.copyOutfitState.currentUserId or spilled4.v18 or spilled4.fn75()

if currentUserId then
spilled4.fn103(currentUserId)
end
end

local function useDefaultTarget()
spilled4.copyOutfitState.currentUserId = nil
spilled4.v18 = nil
local v19 = spilled4.fn75()

if v19 then
spilled4.fn103(v19)
end
end

local outfitCopy = {
SetTarget = spilled4.setTargetUserId,
}

outfitCopy.SetTargetUserId = spilled4.setTargetUserId
outfitCopy.SetTargetUsername = spilled4.setTargetUserId
outfitCopy.Reapply = reapply
outfitCopy.UseDefaultTarget = useDefaultTarget
outfitCopy.Cleanup = spilled4.teardown
result.OutfitCopy = outfitCopy
result.CopySetUserId = spilled4.setTargetUserId
result.CopyReapplyOutfit = reapply
result.CopyUseDefaultTarget = useDefaultTarget
end
end

result.CopyOutfitCleanup = spilled4.teardown
end

do
spilled5.characterAdded = spilled4.localPlayer2.CharacterAdded

spilled4.connection2 = spilled5.characterAdded:Connect(function(instance5)
if type(0) == "boolean" then
end

spilled3.fn64(instance5)

task.delay(1.5, function()
if instance5.Parent then
spilled3.fn81(instance5)
end
end)

if not spilled4.copyOutfitState.active then
return
end
local n127 = spilled4.n125
spilled4.fn66()
local currentUserId = spilled4.copyOutfitState.currentUserId

if not currentUserId then
currentUserId = spilled4.v18
end

currentUserId = currentUserId or spilled4.fn75()
if not currentUserId or not instance5:WaitForChild("Humanoid", 10) then
return
end
task.wait(0.5)
local flag3 = not spilled4.copyOutfitState.active or n127 ~= spilled4.n125

if not flag3 then
flag3 = not instance5.Parent
end

if flag3 then
return
end
spilled4.fn103(currentUserId)
spilled4.fn105(instance5)
fn106(instance5)
end)
end

if spilled4.localPlayer2.Character then
spilled3.fn64(spilled4.localPlayer2.Character)

do
if spilled4.localPlayer2.Character:WaitForChild("Humanoid", 10) then
do
spilled4.fn62(spilled4.localPlayer2.Character)
spilled3.fn81(spilled4.localPlayer2.Character)

do
spilled5.currentUserId = spilled4.copyOutfitState.currentUserId or spilled4.fn75()

if spilled5.currentUserId then
spilled4.fn103(spilled5.currentUserId)
end
end
end

do
spilled5.character2 = spilled4.localPlayer2.Character
spilled4.fn105(spilled5.character2)
end

fn106(spilled4.localPlayer2.Character)
error("The Forest Deobfuscator ErrorID - contact MrHavoc on Discord: 0042549de4")
end
end

error("The Forest Deobfuscator ErrorID - contact MrHavoc on Discord: cbf60bc4fd")
end

error("The Forest Deobfuscator ErrorID - contact MrHavoc on Discord: defd626bf1")
end

error("The Forest Deobfuscator ErrorID - contact MrHavoc on Discord: d0f197df65")
end
end

error("The Forest Deobfuscator ErrorID - contact MrHavoc on Discord: 510da76e65")
end
end

error("The Forest Deobfuscator ErrorID - contact MrHavoc on Discord: 95e9ecefe6")
end
end

error("The Forest Deobfuscator ErrorID - contact MrHavoc on Discord: 3cac15827c")
end

error("The Forest Deobfuscator ErrorID - contact MrHavoc on Discord: 0aebb0a9ab")
end
end

error("The Forest Deobfuscator ErrorID - contact MrHavoc on Discord: 2a05cf4e30")
end

error("The Forest Deobfuscator ErrorID - contact MrHavoc on Discord: 9865f2276f")
end
end

error("The Forest Deobfuscator ErrorID - contact MrHavoc on Discord: 619fe14dde")
end
end

error("The Forest Deobfuscator ErrorID - contact MrHavoc on Discord: 9a9532dd83")
end
end

error("The Forest Deobfuscator ErrorID - contact MrHavoc on Discord: b207edd1fc")
end

error("The Forest Deobfuscator ErrorID - contact MrHavoc on Discord: 0576a55ee7")
end

error("The Forest Deobfuscator ErrorID - contact MrHavoc on Discord: 391404f996")
end

error("The Forest Deobfuscator ErrorID - contact MrHavoc on Discord: 832ab5a1ff")
end

error("The Forest Deobfuscator ErrorID - contact MrHavoc on Discord: 89758b035e")
end

error("The Forest Deobfuscator ErrorID - contact MrHavoc on Discord: e708b35c08")
end

error("The Forest Deobfuscator ErrorID - contact MrHavoc on Discord: 7e71bc8708")
end

error("The Forest Deobfuscator ErrorID - contact MrHavoc on Discord: 09529552d5")
end

error("The Forest Deobfuscator ErrorID - contact MrHavoc on Discord: 49344cf8c4")
end

error("The Forest Deobfuscator ErrorID - contact MrHavoc on Discord: f244b68508")
end

error("The Forest Deobfuscator ErrorID - contact MrHavoc on Discord: 6aaa5566ec")
end

error("The Forest Deobfuscator ErrorID - contact MrHavoc on Discord: 7afe5d830f")
end

error("The Forest Deobfuscator ErrorID - contact MrHavoc on Discord: bdab59ca95")
end

error("The Forest Deobfuscator ErrorID - contact MrHavoc on Discord: 1eae9a030f")
end

local function fn7(instance, arg)
if not instance then
return
end
local skinChanger = fn().Utilities["Skin Changer"]
if not skinChanger or not skinChanger.Enabled then
return
end
local skins2 = skinChanger.Skins

if skins2 then
skins2 = skinChanger.Skins[instance.Name]
end

if not arg and tbl16[instance] == skins2 then
return
end
tbl16[instance] = skins2
local instance2 = CachedSkinAssets
if not instance2 then
return
end
local instance3

if instance.Name == "[Knife]" then
instance3 = instance2:FindFirstChild("KnifeSkins") and instance2.KnifeSkins:FindFirstChild(skins2)
else
instance3 = instance2:FindFirstChild("GunSkins") and instance2.GunSkins:FindFirstChild(skins2)
end

local default = instance:FindFirstChild("Default")
if not default then
return
end
local mesh = default:FindFirstChild("Mesh")

if mesh then
mesh:Destroy()
end

if instance3 then
local basePart = instance3:FindFirstChildWhichIsA("BasePart") or instance3:FindFirstChild("Mesh")

if basePart then
local clone = basePart:Clone()
clone.Parent = default
clone.Name = "Mesh"
end
end

local handle = instance:FindFirstChild("Handle")

if handle then
handle:SetAttribute("SkinName", skins2 or "")
end
end

spilled4.fn2 = function()
local character = localPlayer.Character

if character then
for _, instance in next, character:GetChildren() do
if instance:IsA("Tool") then
fn7(instance)
end
end
end

local backpack = localPlayer:FindFirstChild("Backpack")

if backpack then
for _, instance in next, backpack:GetChildren() do
if instance:IsA("Tool") then
fn7(instance)
end
end
end
end

error("The Forest Deobfuscator ErrorID - contact MrHavoc on Discord: 74e61590c7")
end

error("The Forest Deobfuscator ErrorID - contact MrHavoc on Discord: 71a6778265")
