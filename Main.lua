-- Challe HUB
-- Ultimate Enhanced Script File (FIXED VERSION)

local Rayfield = loadstring(game:HttpGet('https://sirius.menu/rayfield'))()

-- Copy link function
local function copyKeyLink()
   setclipboard("https://rekonise.com/code-snippet-13-b-hbthb")
end

local Window = Rayfield:CreateWindow({
   Name = "Challe HUB",
   Icon = 0,
   LoadingTitle = "Loading Challe HUB",
   LoadingSubtitle = "by Challe",
   ShowText = "Challe HUB",
   Theme = "Default",
   ToggleUIKeybind = Enum.KeyCode.K,
   DisableRayfieldPrompts = false,
   DisableBuildWarnings = false,
   ConfigurationSaving = {
      Enabled = true,
      FolderName = nil,
      FileName = "ChalleHUB"
   },
   Discord = {
      Enabled = false,
      Invite = "noinvitelink",
      RememberJoins = true
   },
   KeySystem = true,
   KeySettings = {
      Title = "Challes Key System",
      Subtitle = "Key System",
      Note = "Tryck på knappen nedan för att kopiera länken till key-sidan!",
      FileName = "ChalleKey",
      SaveKey = false,
      GrabKeyFromSite = false,
      Key = {"Bajs12"}
   }
})

-- Add Copy Link button in KeySystem
if Rayfield.KeySystemUI then
   local CopyButton = Instance.new("TextButton")
   CopyButton.Size = UDim2.new(0, 200, 0, 40)
   CopyButton.Position = UDim2.new(0.5, -100, 0.7, 0)
   CopyButton.BackgroundColor3 = Color3.fromRGB(50, 50, 50)
   CopyButton.TextColor3 = Color3.fromRGB(255, 255, 255)
   CopyButton.Text = "📋 Copy Key Link"
   CopyButton.Font = Enum.Font.GothamBold
   CopyButton.TextSize = 16
   CopyButton.Parent = Rayfield.KeySystemUI
   
   local Corner = Instance.new("UICorner")
   Corner.CornerRadius = UDim.new(0, 8)
   Corner.Parent = CopyButton
   
   CopyButton.MouseButton1Click:Connect(function()
      setclipboard("https://rekonise.com/code-snippet-13-b-hbthb")
      CopyButton.Text = "✅ Länk kopierad!"
      wait(2)
      CopyButton.Text = "📋 Copy Key Link"
   end)
end

-- Services
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local Lighting = game:GetService("Lighting")
local TweenService = game:GetService("TweenService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

-- Player variables
local Player = Players.LocalPlayer
local Character = Player.Character or Player.CharacterAdded:Wait()
local Humanoid = Character:WaitForChild("Humanoid")
local RootPart = Character:WaitForChild("HumanoidRootPart")

-- Variables for features
local InfiniteJumpEnabled = false
local WalkSpeedValue = 16
local JumpPowerValue = 50
local NoClipEnabled = false
local FlyEnabled = false
local FlySpeed = 50
local FOVValue = 70
local SpinBotEnabled = false
local SpinSpeed = 20

-- Main Tab
local MainTab = Window:CreateTab("Main", 4483362458)

MainTab:CreateToggle({
   Name = "Infinite Jump",
   CurrentValue = false,
   Flag = "InfiniteJump",
   Callback = function(Value)
      InfiniteJumpEnabled = Value
   end,
})

MainTab:CreateKeybind({
   Name = "Infinite Jump Keybind",
   CurrentKeybind = "X",
   HoldToInteract = false,
   Flag = "InfiniteJumpKeybind",
   Callback = function(Keybind)
   end,
   ChangedCallback = function(NewKeybind)
      InfiniteJumpEnabled = not InfiniteJumpEnabled
      Rayfield:Notify({
         Title = "Infinite Jump",
         Content = InfiniteJumpEnabled and "Aktiverad!" or "Avaktiverad!",
         Duration = 2,
         Image = 4483362458,
      })
   end
})

UserInputService.JumpRequest:connect(function()
   if InfiniteJumpEnabled and Humanoid then
      Humanoid:ChangeState("Jumping")
   end
end)

MainTab:CreateSlider({
   Name = "WalkSpeed",
   Range = {16, 500},
   Increment = 1,
   CurrentValue = 16,
   Flag = "WalkSpeed",
   Callback = function(Value)
      WalkSpeedValue = Value
      if Humanoid then
         Humanoid.WalkSpeed = Value
      end
   end,
})

MainTab:CreateSlider({
   Name = "JumpPower",
   Range = {50, 500},
   Increment = 1,
   CurrentValue = 50,
   Flag = "JumpPower",
   Callback = function(Value)
      JumpPowerValue = Value
      if Humanoid then
         Humanoid.JumpPower = Value
      end
   end,
})

MainTab:CreateSlider({
   Name = "Gravity",
   Range = {0, 196.2},
   Increment = 1,
   CurrentValue = 196.2,
   Flag = "Gravity",
   Callback = function(Value)
      workspace.Gravity = Value
   end,
})

MainTab:CreateToggle({
   Name = "NoClip",
   CurrentValue = false,
   Flag = "NoClip",
   Callback = function(Value)
      NoClipEnabled = Value
   end,
})

MainTab:CreateKeybind({
   Name = "NoClip Keybind",
   CurrentKeybind = "Q",
   HoldToInteract = false,
   Flag = "NoClipKeybind",
   Callback = function(Keybind)
   end,
   ChangedCallback = function(NewKeybind)
      NoClipEnabled = not NoClipEnabled
      Rayfield:Notify({
         Title = "NoClip",
         Content = NoClipEnabled and "Aktiverad!" or "Avaktiverad!",
         Duration = 2,
         Image = 4483362458,
      })
   end
})

RunService.Stepped:connect(function()
   if NoClipEnabled and Character then
      for _, part in pairs(Character:GetDescendants()) do
         if part:IsA("BasePart") then
            part.CanCollide = false
         end
      end
   end
end)

MainTab:CreateToggle({
   Name = "Fly",
   CurrentValue = false,
   Flag = "Fly",
   Callback = function(Value)
      FlyEnabled = Value
      if FlyEnabled then
         StartFly()
      else
         StopFly()
      end
   end,
})

MainTab:CreateKeybind({
   Name = "Fly Keybind",
   CurrentKeybind = "E",
   HoldToInteract = false,
   Flag = "FlyKeybind",
   Callback = function(Keybind)
   end,
   ChangedCallback = function(NewKeybind)
      FlyEnabled = not FlyEnabled
      if FlyEnabled then
         StartFly()
         Rayfield:Notify({
            Title = "Fly",
            Content = "Aktiverad!",
            Duration = 2,
            Image = 4483362458,
         })
      else
         StopFly()
         Rayfield:Notify({
            Title = "Fly",
            Content = "Avaktiverad!",
            Duration = 2,
            Image = 4483362458,
         })
      end
   end
})

MainTab:CreateSlider({
   Name = "Fly Speed",
   Range = {10, 200},
   Increment = 5,
   CurrentValue = 50,
   Flag = "FlySpeed",
   Callback = function(Value)
      FlySpeed = Value
   end,
})

local Flying = false
local BodyGyro, BodyVelocity

function StartFly()
   if not RootPart then return end
   Flying = true
   
   BodyGyro = Instance.new("BodyGyro", RootPart)
   BodyGyro.P = 9e4
   BodyGyro.maxTorque = Vector3.new(9e9, 9e9, 9e9)
   BodyGyro.cframe = RootPart.CFrame
   
   BodyVelocity = Instance.new("BodyVelocity", RootPart)
   BodyVelocity.velocity = Vector3.new(0, 0, 0)
   BodyVelocity.maxForce = Vector3.new(9e9, 9e9, 9e9)
   
   spawn(function()
      repeat
         wait()
         if Character and Humanoid then
            Humanoid.PlatformStand = true
            local Camera = workspace.CurrentCamera
            local Direction = Vector3.new(0, 0, 0)
            
            if UserInputService:IsKeyDown(Enum.KeyCode.W) then
               Direction = Direction + (Camera.CFrame.LookVector * FlySpeed)
            end
            if UserInputService:IsKeyDown(Enum.KeyCode.S) then
               Direction = Direction - (Camera.CFrame.LookVector * FlySpeed)
            end
            if UserInputService:IsKeyDown(Enum.KeyCode.A) then
               Direction = Direction - (Camera.CFrame.RightVector * FlySpeed)
            end
            if UserInputService:IsKeyDown(Enum.KeyCode.D) then
               Direction = Direction + (Camera.CFrame.RightVector * FlySpeed)
            end
            if UserInputService:IsKeyDown(Enum.KeyCode.Space) then
               Direction = Direction + (Vector3.new(0, 1, 0) * FlySpeed)
            end
            if UserInputService:IsKeyDown(Enum.KeyCode.LeftShift) then
               Direction = Direction - (Vector3.new(0, 1, 0) * FlySpeed)
            end
            
            if BodyVelocity then
               BodyVelocity.velocity = Direction
            end
            if BodyGyro then
               BodyGyro.cframe = Camera.CFrame
            end
         end
      until not Flying
   end)
end

function StopFly()
   Flying = false
   if Humanoid then
      Humanoid.PlatformStand = false
   end
   if BodyGyro then
      BodyGyro:Destroy()
   end
   if BodyVelocity then
      BodyVelocity:Destroy()
   end
end

-- Emote Tab - Load all dances from external script
local EmoteTab = Window:CreateTab("Emotes", 4483362458)

EmoteTab:CreateParagraph({
   Title = "Dance Emotes",
   Content = "Laddar alla tillgängliga danser från extern databas..."
})

EmoteTab:CreateButton({
   Name = "Load All Dances",
   Callback = function()
      local success, err = pcall(function()
         loadstring(game:HttpGet("https://raw.githubusercontent.com/taldodisman-a11y/Challe-hub-v.1/main/main.lua"))()
      end)
      
      if success then
         Rayfield:Notify({
            Title = "Dances Loaded",
            Content = "Alla danser har laddats!",
            Duration = 3,
            Image = 4483362458,
         })
      else
         Rayfield:Notify({
            Title = "Error",
            Content = "Kunde inte ladda danser. Kontrollera anslutningen.",
            Duration = 3,
            Image = 4483362458,
         })
      end
   end,
})

EmoteTab:CreateButton({
   Name = "Stop All Animations",
   Callback = function()
      for _, track in pairs(Humanoid:GetPlayingAnimationTracks()) do
         track:Stop()
      end
   end,
})

EmoteTab:CreateInput({
   Name = "Custom Emote ID",
   PlaceholderText = "Animation ID",
   RemoveTextAfterFocusLost = false,
   Callback = function(Text)
      local animation = Instance.new("Animation")
      animation.AnimationId = "rbxassetid://" .. Text
      local animTrack = Humanoid:LoadAnimation(animation)
      animTrack:Play()
   end,
})

-- Troll Tab
local TrollTab = Window:CreateTab("Troll", 4483362458)

TrollTab:CreateToggle({
   Name = "SpinBot",
   CurrentValue = false,
   Flag = "SpinBot",
   Callback = function(Value)
      SpinBotEnabled = Value
   end,
})

TrollTab:CreateSlider({
   Name = "Spin Speed",
   Range = {1, 100},
   Increment = 1,
   CurrentValue = 20,
   Flag = "SpinSpeed",
   Callback = function(Value)
      SpinSpeed = Value
   end,
})

RunService.RenderStepped:Connect(function()
   if SpinBotEnabled and RootPart then
      RootPart.CFrame = RootPart.CFrame * CFrame.Angles(0, math.rad(SpinSpeed), 0)
   end
end)

TrollTab:CreateButton({
   Name = "Fling All Players",
   Callback = function()
      local power = 500
      for _, player in pairs(Players:GetPlayers()) do
         if player ~= Player and player.Character and player.Character:FindFirstChild("HumanoidRootPart") then
            local bodyVelocity = Instance.new("BodyVelocity")
            bodyVelocity.MaxForce = Vector3.new(math.huge, math.huge, math.huge)
            bodyVelocity.Velocity = Vector3.new(power, power, power)
            bodyVelocity.Parent = player.Character.HumanoidRootPart
            wait(0.1)
            bodyVelocity:Destroy()
         end
      end
      Rayfield:Notify({
         Title = "Fling",
         Content = "Försökte flinga alla spelare!",
         Duration = 3,
         Image = 4483362458,
      })
   end,
})

TrollTab:CreateButton({
   Name = "Invisible Character",
   Callback = function()
      for _, part in pairs(Character:GetDescendants()) do
         if part:IsA("BasePart") or part:IsA("Decal") then
            part.Transparency = 1
         end
      end
      Rayfield:Notify({
         Title = "Invisible",
         Content = "Din karaktär är nu osynlig!",
         Duration = 3,
         Image = 4483362458,
      })
   end,
})

TrollTab:CreateButton({
   Name = "Visible Character",
   Callback = function()
      for _, part in pairs(Character:GetDescendants()) do
         if part:IsA("BasePart") then
            part.Transparency = 0
         elseif part:IsA("Decal") then
            part.Transparency = 0
         end
      end
      if Character:FindFirstChild("Head") and Character.Head:FindFirstChild("face") then
         Character.Head.face.Transparency = 0
      end
      Rayfield:Notify({
         Title = "Visible",
         Content = "Din karaktär är nu synlig igen!",
         Duration = 3,
         Image = 4483362458,
      })
   end,
})

TrollTab:CreateButton({
   Name = "Seizure Mode",
   Callback = function()
      spawn(function()
         for i = 1, 50 do
            Lighting.Brightness = math.random(0, 5)
            Lighting.Ambient = Color3.fromRGB(math.random(0, 255), math.random(0, 255), math.random(0, 255))
            wait(0.1)
         end
         Lighting.Brightness = 1
         Lighting.Ambient = Color3.fromRGB(0, 0, 0)
      end)
      Rayfield:Notify({
         Title = "Seizure Mode",
         Content = "Blinkar ljuset som en galning!",
         Duration = 2,
         Image = 4483362458,
      })
   end,
})

TrollTab:CreateButton({
   Name = "Spam Jump",
   Callback = function()
      spawn(function()
         for i = 1, 30 do
            if Humanoid then
               Humanoid:ChangeState("Jumping")
            end
            wait(0.1)
         end
      end)
      Rayfield:Notify({
         Title = "Spam Jump",
         Content = "Hoppar som en kanin!",
         Duration = 2,
         Image = 4483362458,
      })
   end,
})

TrollTab:CreateButton({
   Name = "Ragdoll",
   Callback = function()
      if Humanoid then
         Humanoid:ChangeState("Physics")
      end
      Rayfield:Notify({
         Title = "Ragdoll",
         Content = "Du är nu en ragdoll!",
         Duration = 3,
         Image = 4483362458,
      })
   end,
})

TrollTab:CreateButton({
   Name = "Teleport to Random Player",
   Callback = function()
      local players = Players:GetPlayers()
      local randomPlayer = players[math.random(1, #players)]
      if randomPlayer ~= Player and randomPlayer.Character and randomPlayer.Character:FindFirstChild("HumanoidRootPart") then
         RootPart.CFrame = randomPlayer.Character.HumanoidRootPart.CFrame
         Rayfield:Notify({
            Title = "Teleport",
            Content = "Teleporterade till " .. randomPlayer.Name,
            Duration = 3,
            Image = 4483362458,
         })
      end
   end,
})

-- Utility Tab
local UtilityTab = Window:CreateTab("Utility", 4483362458)

UtilityTab:CreateButton({
   Name = "Rejoin Server",
   Callback = function()
      game:GetService("TeleportService"):Teleport(game.PlaceId, Player)
   end,
})

UtilityTab:CreateButton({
   Name = "Server Hop",
   Callback = function()
      local Http = game:GetService("HttpService")
      local TeleportService = game:GetService("TeleportService")
      local Api = "https://games.roblox.com/v1/games/"
      
      local _place = game.PlaceId
      local _servers = Api.._place.."/servers/Public?sortOrder=Asc&limit=100"
      
      function ListServers(cursor)
         local Raw = game:HttpGet(_servers .. ((cursor and "&cursor="..cursor) or ""))
         return Http:JSONDecode(Raw)
      end
      
      local Server, Next
      repeat
         local Servers = ListServers(Next)
         Server = Servers.data[1]
         Next = Servers.nextPageCursor
      until Server
      
      TeleportService:TeleportToPlaceInstance(_place, Server.id, Player)
   end,
})

UtilityTab:CreateButton({
   Name = "Copy Game Link",
   Callback = function()
      setclipboard("https://www.roblox.com/games/" .. game.PlaceId)
      Rayfield:Notify({
         Title = "Copied",
         Content = "Spel-länk kopierad till urklipp!",
         Duration = 3,
         Image = 4483362458,
      })
   end,
})

UtilityTab:CreateButton({
   Name = "FPS Counter",
   Callback = function()
      local ScreenGui = Instance.new("ScreenGui")
      ScreenGui.Parent = game.CoreGui
      
      local FPSLabel = Instance.new("TextLabel")
      FPSLabel.Size = UDim2.new(0, 100, 0, 50)
      FPSLabel.Position = UDim2.new(0, 10, 0, 10)
      FPSLabel.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
      FPSLabel.BackgroundTransparency = 0.5
      FPSLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
      FPSLabel.TextScaled = true
      FPSLabel.Text = "FPS: 0"
      FPSLabel.Parent = ScreenGui
      
      local lastTime = tick()
      local frameCount = 0
      
      RunService.RenderStepped:Connect(function()
         frameCount = frameCount + 1
         local currentTime = tick()
         if currentTime - lastTime >= 1 then
            FPSLabel.Text = "FPS: " .. frameCount
            frameCount = 0
            lastTime = currentTime
         end
      end)
      
      Rayfield:Notify({
         Title = "FPS Counter",
         Content = "FPS räknare aktiverad!",
         Duration = 3,
         Image = 4483362458,
      })
   end,
})

UtilityTab:CreateButton({
   Name = "Anti-AFK",
   Callback = function()
      local VirtualUser = game:GetService("VirtualUser")
      Player.Idled:connect(function()
         VirtualUser:CaptureController()
         VirtualUser:ClickButton2(Vector2.new())
      end)
      Rayfield:Notify({
         Title = "Anti-AFK",
         Content = "Anti-AFK är nu aktiverad!",
         Duration = 3,
         Image = 4483362458,
      })
   end,
})

UtilityTab:CreateButton({
   Name = "Low Graphics",
   Callback = function()
      for _, obj in pairs(workspace:GetDescendants()) do
         if obj:IsA("BasePart") then
            obj.Material = Enum.Material.SmoothPlastic
            obj.Reflectance = 0
         elseif obj:IsA("ParticleEmitter") or obj:IsA("Trail") then
            obj.Enabled = false
         elseif obj:IsA("Explosion") then
            obj.BlastPressure = 1
            obj.BlastRadius = 1
         elseif obj:IsA("Fire") or obj:IsA("Smoke") then
            obj.Enabled = false
         end
      end
      
      for _, effect in pairs(Lighting:GetChildren()) do
         if effect:IsA("BlurEffect") or effect:IsA("SunRaysEffect") or effect:IsA("ColorCorrectionEffect") or effect:IsA("BloomEffect") or effect:IsA("DepthOfFieldEffect") then
            effect.Enabled = false
         end
      end
      
      settings().Rendering.QualityLevel = Enum.QualityLevel.Level01
      
      Rayfield:Notify({
         Title = "Low Graphics",
         Content = "Grafiken är nu sänkt för bättre FPS!",
         Duration = 3,
         Image = 4483362458,
      })
   end,
})

UtilityTab:CreateInput({
   Name = "Chat Message",
   PlaceholderText = "Meddelande...",
   RemoveTextAfterFocusLost = false,
   Callback = function(Text)
      game:GetService("ReplicatedStorage").DefaultChatSystemChatEvents.SayMessageRequest:FireServer(Text, "All")
   end,
})

-- Credits Tab
local CreditsTab = Window:CreateTab("Credits", 4483362458)

CreditsTab:CreateParagraph({
   Title = "Challe HUB",
   Content = "Skapad av Challe\n\nVersion: 1.0\n\nTack för att du använder Challe HUB!"
})

CreditsTab:CreateButton({
   Name = "Destroy GUI",
   Callback = function()
      Rayfield:Destroy()
   end,
})

-- Character respawn handler
Player.CharacterAdded:Connect(function(char)
   Character = char
   Humanoid = char:WaitForChild("Humanoid")
   RootPart = char:WaitForChild("HumanoidRootPart")
   
   -- Återställ WalkSpeed och JumpPower
   Humanoid.WalkSpeed = WalkSpeedValue
   Humanoid.JumpPower = JumpPowerValue
end)

-- Notify user that script loaded
Rayfield:Notify({
   Title = "Challe HUB",
   Content = "Scriptet har laddats klart! Tryck K för att öppna/stänga menyn.",
   Duration = 5,
   Image = 4483362458,
})

print("Challe HUB loaded successfully!")
