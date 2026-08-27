--YLG的垃圾源码 lyy爹替天行道杀野狗
local mftj = "https://raw.githubusercontent.com/ParKe001/ParKe/refs/heads/main/Window1.lua.txt"
local uik = "https://raw.githubusercontent.com/Footagesus/WindUI/main/dist/main.lua"
local wj = "YLQ"
local xb = "https://raw.githubusercontent.com/ylt410/Liquid-glass-script/refs/heads/main/A19A17E7-7AF5-4E1D-998B-DA69A7C0CD77.png"
local bj = 'https://raw.githubusercontent.com/ylt410/Liquid-glass-script/refs/heads/main/E7B068E4-0859-420F-A6B1-AF519C804C39.png'

local A = game:GetService("RunService")
local B = (cloneref or clonereference or function(C) return C end)
local D = game:GetService("ReplicatedStorage")
local E = game:GetService("HttpService")

local F

do
    local G, H = pcall(function()
        return require("./src/Init")
    end)
    
    if G then
        F = H
    else 
        if A:IsStudio() then
            F = require(B(D:WaitForChild("WindUI"):WaitForChild("Init")))
        else
            F = loadstring(game:HttpGet(uik))()
        end
    end
end

local J = F:CreateWindow({
    Title = "<font color='#FF0000'>YLQ</font>script Hub",
    Folder = wj,
    Icon = xb,
    IconThemed = false,
    IconSize = 10*2,
    Background = bj,
    Theme = "Dark",
    NewElements = true,
    Size = UDim2.fromOffset(500,390),
    HideSearchBar = false,
    User = {
        Enabled = true,
        Callback = function()
        end,
        Anonymous = false
    },
    OpenButton = {
        Title = "<font color='#FF0000'>YLQ</font>script Hub",
        Icon = "https://raw.githubusercontent.com/ParKe001/ParKe/refs/heads/main/picture/SEtm.png",
        CornerRadius = UDim.new(0.3,0),
        StrokeThickness = 2,
        Enabled = true,
        Draggable = true,
        OnlyMobile = true,
        Scale = 1,
        Color = ColorSequence.new(
            Color3.fromHex("#1c1c1c"), 
            Color3.fromHex("#EF4F1D")
        )
    },
})

local UserInputService = game:GetService("UserInputService")
local isUIVisible = true

local function toggleUI()
    if J.UIElements and J.UIElements.Main then
        local mainFrame = J.UIElements.Main
        isUIVisible = not isUIVisible
        mainFrame.Visible = isUIVisible
        if J.Toggle then
            J:Toggle()
        end
    elseif J:FindFirstChild("Main") then
        local mainFrame = J.Main
        isUIVisible = not isUIVisible
        mainFrame.Visible = isUIVisible
    end
end

UserInputService.InputBegan:Connect(function(input, gameProcessed)
    if not gameProcessed then
        if input.KeyCode == Enum.KeyCode.Semicolon then
            toggleUI()
        end
    end
end)

task.spawn(function()
    local mainContainer
    if J.UIElements and J.UIElements.Main then
        mainContainer = J.UIElements.Main
    elseif J:FindFirstChild("Main") then
        mainContainer = J.Main
    end
    
    if mainContainer then
        local stroke = Instance.new("UIStroke")
        stroke.Name = "RainbowStroke"
        stroke.Thickness = 2
        stroke.Color = Color3.new(1, 1, 1)
        stroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
        
        local gradient = Instance.new("UIGradient")
        gradient.Name = "RainbowGradient"
        gradient.Color = ColorSequence.new({
            ColorSequenceKeypoint.new(0, Color3.fromRGB(0, 0, 0)),
            ColorSequenceKeypoint.new(0.2, Color3.fromRGB(100, 0, 0)),
            ColorSequenceKeypoint.new(0.4, Color3.fromRGB(255, 0, 0)),
            ColorSequenceKeypoint.new(0.6, Color3.fromRGB(255, 255, 255)),
            ColorSequenceKeypoint.new(0.8, Color3.fromRGB(255, 0, 0)),
            ColorSequenceKeypoint.new(1, Color3.fromRGB(0, 0, 0))
        })
        gradient.Enabled = true
        gradient.Offset = Vector2.new(0, 0)
        
        gradient.Parent = stroke
        stroke.Parent = mainContainer
        
        task.spawn(function()
            local rotationSpeed = 40
            while mainContainer and mainContainer.Parent do
                task.wait(0.01)
                gradient.Rotation = (gradient.Rotation + rotationSpeed * 0.1) % 360
            end
        end)
    end
end)

task.spawn(function()
    task.wait(1)
    
    local screenGui = F.ScreenGui
    
    local blurEffect = Instance.new("BlurEffect")
    blurEffect.Size = 0
    blurEffect.Name = "WindUIMainBlur"
    
    local depthOfField = Instance.new("DepthOfFieldEffect")
    depthOfField.FarIntensity = 0
    depthOfField.InFocusRadius = 0.1
    depthOfField.NearIntensity = 1
    depthOfField.Name = "WindUIDepthOfField"
    
    local lighting = game:GetService("Lighting")
    
    local originalEffects = {}
    
    local function enableBlur()
        for _, effect in pairs(lighting:GetChildren()) do
            if effect:IsA("BlurEffect") or effect:IsA("DepthOfFieldEffect") then
                originalEffects[effect] = {
                    Enabled = effect.Enabled,
                    Parent = effect.Parent
                }
                effect.Enabled = false
            end
        end
        
        if game:GetService("Workspace").CurrentCamera then
            for _, effect in pairs(game:GetService("Workspace").CurrentCamera:GetChildren()) do
                if effect:IsA("BlurEffect") or effect:IsA("DepthOfFieldEffect") then
                    originalEffects[effect] = {
                        Enabled = effect.Enabled,
                        Parent = effect.Parent
                    }
                    effect.Enabled = false
                end
            end
        end
        
        depthOfField.Parent = lighting
        blurEffect.Parent = lighting
        
        local tweenService = game:GetService("TweenService")
        local tweenInfo = TweenInfo.new(0.5, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
        local blurTween = tweenService:Create(blurEffect, tweenInfo, {Size = 10})
        blurTween:Play()
    end
    
    local function disableBlur()
        for effect, data in pairs(originalEffects) do
            if effect and effect.Parent then
                effect.Enabled = data.Enabled
            end
        end
        
        local tweenService = game:GetService("TweenService")
        local tweenInfo = TweenInfo.new(0.3, Enum.EasingStyle.Quad, Enum.EasingDirection.In)
        local blurTween = tweenService:Create(blurEffect, tweenInfo, {Size = 0})
        blurTween:Play()
        
        blurTween.Completed:Connect(function()
            blurEffect.Parent = nil
            depthOfField.Parent = nil
        end)
    end
    
    if J then
        if J.UIElements and J.UIElements.Main then
            J.UIElements.Main:GetPropertyChangedSignal("Visible"):Connect(function()
                if J.UIElements.Main.Visible then
                    enableBlur()
                else
                    disableBlur()
                end
            end)
        end
        
        J.Destroying:Connect(function()
            disableBlur()
        end)
    end
    
    if J and J.UIElements and J.UIElements.Main and J.UIElements.Main.Visible then
        enableBlur()
    end
end)

do
    J:Tag({
        Title = game:GetService("MarketplaceService"):GetProductInfo(game.PlaceId).Name,
        Icon = "rbxassetid://7252023075",
        Color = Color3.fromHex("#ECA201"),
        Border = false,
    })
end

if F and F.InitComplete then
    F.InitComplete:Wait()
end

local K = Color3.fromHex("#7775F2")
local L = Color3.fromHex("#ECA201")
local M = Color3.fromHex("#10C550")
local N = Color3.fromHex("#83889E")
local O = Color3.fromHex("#257AF7")
local P = Color3.fromHex("#EF4F1D")

local function Q(R, S, T, U)
    S = S or 2
    T = T or 0
    U = U or {}
    local V = string.rep(" ", T * S)
    local W = string.rep(" ", (T + 1) * S)
    if R == nil then
        return "null"
    end
    local X = type(R)
    if X == "table" then
        if U[R] then
            return "\"[Circular Reference]\""
        end
        U[R] = true
        local Y = true
        local Z = 0
        for _, _ in pairs(R) do
            if type(_) == "number" and _ > Z then
                Z = _
            end
            if type(_) ~= "number" or _ <= 0 or math.floor(_) ~= _ then
                Y = false
                break
            end
        end
        local a0 = 0
        for _ in pairs(R) do
            a0 = a0 + 1
        end
        if a0 ~= Z and Y then
            Y = false
        end
        if a0 == 0 then
            return "{}"
        end
        if Y then
            if a0 == 0 then
                return "[]"
            end
            local a1 = "[\n"
            for a2 = 1, Z do
                a1 = a1 .. W .. Q(R[a2], S, T + 1, U)
                if a2 < Z then
                    a1 = a1 .. ","
                end
                a1 = a1 .. "\n"
            end
            a1 = a1 .. V .. "]"
            return a1
        else
            local a1 = "{\n"
            local a3 = true
            local a4 = {}
            for a5 in pairs(R) do
                table.insert(a4, a5)
            end
            table.sort(a4, function(a6, a7)
                if type(a6) == type(a7) then
                    return tostring(a6) < tostring(a7)
                else
                    return type(a6) < type(a7)
                end
            end)
            for _, a5 in ipairs(a4) do
                local a8 = R[a5]
                if not a3 then
                    a1 = a1 .. ",\n"
                else
                    a3 = false
                end
                if type(a5) == "string" then
                    a1 = a1 .. W .. "\"" .. a5 .. "\": "
                else
                    a1 = a1 .. W .. "\"" .. tostring(a5) .. "\": "
                end
                a1 = a1 .. Q(a8, S, T + 1, U)
            end
            a1 = a1 .. "\n" .. V .. "}"
            return a1
        end
    elseif X == "string" then
        local a9 = R:gsub("\\", "\\\\")
        a9 = a9:gsub("\"", "\\\"")
        a9 = a9:gsub("\n", "\\n")
        a9 = a9:gsub("\r", "\\r")
        a9 = a9:gsub("\t", "\\t")
        return "\"" .. a9 .. "\""
    elseif X == "number" then
        return tostring(R)
    elseif X == "boolean" then
        return R and "true" or "false"
    elseif X == "function" then
        return "\"function\""
    else
        return "\"" .. X .. "\""
    end
end

local MainTab = Window:Tab({
    Title = "通用",
    Icon = "crown",
})
MainTab:Slider({
    Title = "速度",
    Value = {
        Min = 16,
        Max = 100,
        Default = 16,
    },
    Callback = function(Value)		game.Players.LocalPlayer.Character.Humanoid.WalkSpeed = Value
	end
})
MainTab:Slider({
    Title = "跳跃",
    Value = {
        Min = 1,
        Max = 100,
        Default = 1,
    },
    Callback = function(Value)
		game.Players.LocalPlayer.Character.Humanoid.JumpPower = Value
	end
})
MainTab:Slider({
    Title = "视野",
    Value = {
        Min = 1,
        Max = 100,
        Default = 1,
    },
    Callback = function(Value)
		Workspace.CurrentCamera.FieldOfView = Value
	end
})
MainTab:Toggle({
    Title = "重新加入服务器",
    Value = false,
    Callback = function()
game:GetService("TeleportService"):TeleportToPlaceInstance(
            game.PlaceId,
            game.JobId,
            game:GetService("Players").LocalPlayer
        )
  end
})
MainTab:Toggle({
    Title = "离开当前服务器",
    Value = false,
    Callback = function()
     game:Shutdown()
  end
})
MainTab:Toggle({
    Title = "帧率显示",
    Value = false,
    Callback = function()
 -- Gui to Lua 
 -- Version: 3.2 
  
 -- Instances:
 local ScreenGui = Instance.new("ScreenGui") 
 local FpsLabel = Instance.new("TextLabel")
 
 --Properties:
 
 ScreenGui.Name = "FPSGui" 
 ScreenGui.ResetOnSpawn = false 
 ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling 
 
 FpsLabel.Name = "FPSLabel" 
 FpsLabel.Size = UDim2.new(0, 100, 0, 50) 
 FpsLabel.Position = UDim2.new(0, 10, 0, 10) 
 FpsLabel.BackgroundTransparency = 1 
 FpsLabel.Font = Enum.Font.SourceSansBold 
 FpsLabel.Text = "帧率: 0" 
 FpsLabel.TextSize = 20 
 FpsLabel.TextColor3 = Color3.new(1, 1, 1) 
 FpsLabel.Parent = ScreenGui 
  
 function updateFpsLabel() 
     local fps = math.floor(1 / game:GetService("RunService").RenderStepped:Wait()) 
     FpsLabel.Text = "帧率: " .. fps 
 end 
  
  game:GetService("RunService").RenderStepped:Connect(updateFpsLabel) 
  
 ScreenGui.Parent = game.Players.LocalPlayer:WaitForChild("PlayerGui")


 animateCredits()
  end
})
MainTab:Toggle({
    Title = "重开",
    Value = false,
    Callback = function()

game.Players.LocalPlayer.Character.Head:Remove()

  end
})
MainTab:Toggle({
    Title = "夜视",
    Value = false,
    Callback = function(Value)

		if Value then
		    game.Lighting.Ambient = Color3.new(1, 1, 1)
		else
		    game.Lighting.Ambient = Color3.new(0, 0, 0)
		end
	end
})
MainTab:Toggle({
    Title = "穿墙",
    Value = false,
    Callback = function()
loadstring(game:HttpGet("https://raw.githubusercontent.com/TtmScripter/OtherScript/main/Noclip"))()
  end
})
MainTab:Toggle({
    Title = "子弹追踪",
    Value = false,
    Callback = function()
local Camera = game:GetService("Workspace").CurrentCamera
local Players = game:GetService("Players")
local LocalPlayer = game:GetService("Players").LocalPlayer

local function GetClosestPlayer()
   local ClosestPlayer = nil
   local FarthestDistance = math.huge

   for i, v in pairs(Players.GetPlayers(Players)) do
       if v ~= LocalPlayer and v.Character and v.Character.FindFirstChild(v.Character, "HumanoidRootPart") then
           local DistanceFromPlayer = (LocalPlayer.Character.HumanoidRootPart.Position - v.Character.HumanoidRootPart.Position).Magnitude

           if DistanceFromPlayer < FarthestDistance then
               FarthestDistance = DistanceFromPlayer
               ClosestPlayer = v
           end
       end
   end

   if ClosestPlayer then
       return ClosestPlayer
   end
end

local GameMetaTable = getrawmetatable(game)
local OldGameMetaTableNamecall = GameMetaTable.__namecall
setreadonly(GameMetaTable, false)

GameMetaTable.__namecall = newcclosure(function(object, ...)
   local NamecallMethod = getnamecallmethod()
   local Arguments = {...}

   if tostring(NamecallMethod) == "FindPartOnRayWithIgnoreList" then
       local ClosestPlayer = GetClosestPlayer()
       
       if ClosestPlayer and ClosestPlayer.Character then
           Arguments[1] = Ray.new(Camera.CFrame.Position, (ClosestPlayer.Character.Head.Position - Camera.CFrame.Position).Unit * (Camera.CFrame.Position - ClosestPlayer.Character.Head.Position).Magnitude)
       end
   end

   return OldGameMetaTableNamecall(object, unpack(Arguments))
end)

setreadonly(GameMetaTable, true)
  end
})
MainTab:Toggle({
    Title = "飞行",
    Value = false,
    Callback = function()
  
loadstring(game:HttpGet("https://raw.githubusercontent.com/kongbaNB/9178/refs/heads/main/fly.lua"))()
  end
 })
MainTab:Toggle({
    Title = "快速旋转",
    Value = false,
    Callback = function()
     --BROUGHT TO YOU BY RSCRIPTS.NET--

if game.Players.LocalPlayer.Character.Humanoid.RigType == Enum.HumanoidRigType.R6 then
spawn(function()
local speaker = game.Players.LocalPlayer
local Anim = Instance.new("Animation")
     Anim.AnimationId = "rbxassetid://27432686"
     local bruh = game.Players.LocalPlayer.Character.Humanoid:LoadAnimation(Anim)
bruh:Play()
bruh:AdjustSpeed(0)
speaker.Character.Animate.Disabled = true
local hi = Instance.new("Sound")
hi.Name = "Sound"
hi.SoundId = "http://www.roblox.com/asset/?id=8114290584"
hi.Volume = 2
hi.Looped = false
hi.archivable = false
hi.Parent = game.Workspace
hi:Play()
wait(1.5)
local spinSpeed = 30
local Spin = Instance.new("BodyAngularVelocity")
Spin.Name = "Spinning"
Spin.Parent = game.Players.LocalPlayer.Character.HumanoidRootPart
Spin.MaxTorque = Vector3.new(0, math.huge, 0)
Spin.AngularVelocity = Vector3.new(0,spinSpeed,0)
wait(3.5)
while speaker.Character.Humanoid.Health > 0 do
   wait(0)
speaker.Character.Humanoid.HipHeight = speaker.Character.Humanoid.HipHeight + 0
end
end)
else
spawn(function()
local speaker = game.Players.LocalPlayer
local Anim = Instance.new("Animation")
     Anim.AnimationId = "rbxassetid://507776043"
     local bruh = game.Players.LocalPlayer.Character.Humanoid:LoadAnimation(Anim)
bruh:Play()
bruh:AdjustSpeed(0)
speaker.Character.Animate.Disabled = true
local hi = Instance.new("Sound")
hi.Name = "Sound"
hi.SoundId = "http://www.roblox.com/asset/?id=8114290584"
hi.Volume = 0
hi.Looped = false
hi.archivable = false
hi.Parent = game.Workspace
hi:Play()
wait()
local spinSpeed = 30
local Spin = Instance.new("BodyAngularVelocity")
Spin.Name = "Spinning"
Spin.Parent = game.Players.LocalPlayer.Character.HumanoidRootPart
Spin.MaxTorque = Vector3.new(0, math.huge, 0)
Spin.AngularVelocity = Vector3.new(0,spinSpeed,0)
wait(3.5)
while speaker.Character.Humanoid.Health > 0 do
   wait(0)
speaker.Character.Humanoid.HipHeight = speaker.Character.Humanoid.HipHeight + 0
end
end)    
end
  	end    
})
MainTab:Toggle({
    Title = "锁定视角",
    Value = false,
    Callback = function()
loadstring(game:HttpGet("https://pastebin.com/raw/gdLR5Z7X"))()
  end
})
MainTab:Toggle({
    Title = "动画包",
    Value = false,
    Callback = function()
     loadstring(game:HttpGet("https://raw.githubusercontent.com/GamingScripter/Animation-Hub/main/Animation%20Gui", true))()
  	end    
})


bQ = bP.ExampleTab:Dropdown({
    Title = "Target",
    Values = bR,
    Multi = true,
    Value = { "All" },
    Callback = function(bs)
    end,
})

if F and F.InitComplete then
    F.InitComplete:Wait()
end