local Rayfield = loadstring(game:HttpGet('https://sirius.menu/rayfield'))()

local Window = Rayfield:CreateWindow({
   Name = "Harraz Hub | Auto Pass Bomb V1",
   LoadingTitle = "Detecting Bombs...",
   LoadingSubtitle = "by HarrazHub",
   ConfigurationSaving = {
      Enabled = true,
      FolderName = "HarrazAutoPass",
      FileName = "BombConfig"
   },
   KeySystem = true,
   KeySettings = {
      Title = "Harraz Hub Access",
      Subtitle = "Key Required",
      Note = "To get key Join discord or paste this into you browser:https://linkvertise.com/4797424/ZdT0wR0hznFr?o=sharing",
      FileName = "HarrazBombKey", 
      SaveKey = true,
      GrabKeyFromSite = false,
      Key = {"HarrazHubBombkey"}
   }
})

local player = game.Players.LocalPlayer
local autoPass = false

local Tab = Window:CreateTab("Main", 4483362458)

Tab:CreateSection("Auto Pass Mode")

Tab:CreateToggle({
   Name = "Enable Auto Pass",
   CurrentValue = false,
   Callback = function(Value)
      autoPass = Value
      
      if autoPass then
          Rayfield:Notify({
             Title = "Auto Pass Active",
             Content = "Hold any tool to auto-teleport to the nearest player!",
             Duration = 3
          })
      end
      
      task.spawn(function()
          while autoPass do
              local char = player.Character
              if char and char:FindFirstChild("HumanoidRootPart") then
                  -- Logic: Cari apa-apa tool (bom) yang tengah dipegang
                  local tool = char:FindFirstChildOfClass("Tool")
                  
                  if tool then
                      local closestTarget = nil
                      local dist = math.huge
                      
                      -- Cari mangsa paling dekat
                      for _, v in pairs(game.Players:GetPlayers()) do
                          if v ~= player and v.Character and v.Character:FindFirstChild("HumanoidRootPart") then
                              local d = (v.Character.HumanoidRootPart.Position - char.HumanoidRootPart.Position).Magnitude
                              if d < dist then
                                  dist = d
                                  closestTarget = v
                              end
                          end
                      end
                      
                      -- Teleport ke target
                      if closestTarget then
                          char.HumanoidRootPart.CFrame = closestTarget.Character.HumanoidRootPart.CFrame * CFrame.new(0, 0, -1)
                      end
                  end
              end
              task.wait(0.05) -- Respon pantas (0.05 saat)
          end
      end)
   end,
})

Tab:CreateSection("Utilities")

Tab:CreateButton({
   Name = "Anti-AFK",
   Callback = function()
       local vu = game:GetService("VirtualUser")
       game:GetService("Players").LocalPlayer.Idled:Connect(function()
           vu:Button2Down(Vector2.new(0,0),workspace.CurrentCamera.CFrame)
           wait(1)
           vu:Button2Up(Vector2.new(0,0),workspace.CurrentCamera.CFrame)
       end)
       Rayfield:Notify({Title = "System", Content = "Anti-AFK is now ON!"})
   end,
})

Tab:CreateButton({
   Name = "Destroy Hub",
   Callback = function()
      Rayfield:Destroy()
   end,
})

Rayfield:LoadConfiguration()
