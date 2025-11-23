 local Rayfield = loadstring(game:HttpGet('https://[Log in to view URL]'))()

local Window = Rayfield:CreateWindow({
   Name = "Rebirth Champions",
   Icon = 0, -- Icon in Topbar. Can use Lucide Icons (string) or Roblox Image (number). 0 to use no icon (default).
   LoadingTitle = "Voids Hub",
   LoadingSubtitle = "by Void",
   ShowText = "Rayfield", -- for mobile users to unhide rayfield, change if you'd like
   Theme = "Amethyst", -- Check https://[Log in to view URL]

   ToggleUIKeybind = "K", -- The keybind to toggle the UI visibility (string like "K" or Enum.KeyCode)

   DisableRayfieldPrompts = false,
   DisableBuildWarnings = false, -- Prevents Rayfield from warning when the script has a version mismatch with the interface

   ConfigurationSaving = {
      Enabled = true,
      FolderName = nil, -- Create a custom folder for your hub/game
      FileName = "Voids Hub"
   },

   Discord = {
      Enabled = true, -- Prompt the user to join your Discord server if their executor supports it
      Invite = "https://[Log in to view URL]", -- The Discord invite code, do not include discord.gg/. E.g. discord.gg/ ABCD would be ABCD
      RememberJoins = true -- Set this to false to make them join the discord every time they load it up
   },

   KeySystem = True, -- Set this to true to use our key system
   KeySettings = {
      Title = "Rebirth champions",
      Subtitle = "join discord https://[Log in to view URL]",
      Note = "No method of obtaining the key is provided", -- Use this to tell the user how to get a key
      FileName = "Voidhubkeysystem", -- It is recommended to use something unique as other scripts using Rayfield may overwrite your key file
      SaveKey = true, -- The user's key will be saved, but if you change the key, they will be unable to use your script
      GrabKeyFromSite = false, -- If this is true, set Key below to the RAW site you would like Rayfield to get the key from
      Key = {"V0iding"} -- List of keys that will be accepted by the system, can be RAW file links (pastebin, github etc) or simple strings ("hello","key22")
   }

        
local MainTab = Window:CreateTab(" 🔧Main", nil) -- Title, Image
 local MainSection = Tab:CreateSection("Home")

 Rayfield:Notify({
   Title = "Executed!",
   Content = "Notification Content",
   Duration = 5,
   Image = nil,
})


 local Button = MainTab:CreateButton({
   Name = "Noclip",
   Callback = function()
  for i, v in pairs(game.Workspace:GetDescendants()) do
    is v:IsA("Part") or v:IsA("Meshpart") then -- add more depending on types of blocks.
        v.CanCollide = false
    end
end
   end,
})

   local Slider = MainTab:CreateSlider({
   Name = "Walkspeed",
   Range = {0, 100},
   Increment = 1 ,
   Suffix = "Speed",
   CurrentValue = 10, 
   Flag = "Slider1", -- A flag is the identifier for the configuration file, make sure every element has a different flag if you're using configuration saving to ensure no overlaps
   Callback = function(Value)
   game.Players.LocalPlayer.Character.Humanoid.WalkSpeedpeed = (Value)
   end, 
}) 

    local TeleportTab = Window:CreateTab("Teleport", nil) -- Title, Image
local TeleportSection = Tab:CreateSection("Teleport")

  local Button = TeleportTab:CreateButton({
   Name = "Lvl 1",
   Callback = function()
   local teleportPart = script.Parent
local destination = workspace:WaitForChild("Destination")

teleportPart.Touched:Connect(function(hit)
	local character = hit.Parent
	if not character then return end

	local humanoid = character:FindFirstChildWhichIsA("Humanoid")
	if not humanoid then return end

	local root = character:FindFirstChild("HumanoidRootPart")
	if not root then return end

	-- Teleport the player
	root.CFrame = destination.CFrame + Vector3.new(0, 3, 0) -- Offset so they don’t clip into the floor
end)

   end,
})  

      local Button = TeleportTab:CreateButton({
   Name = "Lvl 1",
   Callback = function()
       local teleportPart = script.Parent
local destination = workspace:WaitForChild("Destination")

teleportPart.Touched:Connect(function(hit)
	local character = hit.Parent
	if not character then return end

	local humanoid = character:FindFirstChildWhichIsA("Humanoid")
	if not humanoid then return end

	local root = character:FindFirstChild("HumanoidRootPart")
	if not root then return end

	-- Teleport the player
	root.CFrame = destination.CFrame + Vector3.new(0, 3, 0) -- Offset so they don’t clip into the floor
end)

   end,
})   
    local EspTab = Window:CreateTab("Esp", nil) -- Title, Image
local EspSection = Tab:CreateSection("Esp")
    
    local Toggle = EspTab:CreateToggle({
   Name = "Esp",
   CurrentValue = false,
   Flag = "Toggle1", -- A flag is the identifier for the configuration file, make sure every element has a different flag if you're using configuration saving to ensure no overlaps
   Callback = function(Value)
  local Players = game:GetService("Players")
local PathfindingService = game:GetService("PathfindingService")

-- Change this to where you want the player to walk to:
local target = workspace:WaitForChild("TargetPoint") :: BasePart

local function walkToTarget(player: Player)
	local character = player.Character
	if not character then return end

	local humanoid = character:FindFirstChildWhichIsA("Humanoid")
	local root = character:FindFirstChild("HumanoidRootPart")
	if not humanoid or not root then return end

	-- Create path
	local path = PathfindingService:CreatePath({
		AgentRadius = 2,
		AgentHeight = humanoid.HipHeight + 4,
		AgentCanJump = true
	})

	path:ComputeAsync(root.Position, target.Position)

	if path.Status ~= Enum.PathStatus.Success then
		warn("No valid path found.")
		return
	end

	local waypoints = path:GetWaypoints()

	for _, waypoint in ipairs(waypoints) do
		-- Jump if needed
		if waypoint.Action == Enum.PathWaypointAction.Jump then
			humanoid.Jump = true
		end

		-- Move to waypoint
		humanoid:MoveTo(waypoint.Position)
		humanoid.MoveToFinished:Wait()
	end
end

-- Example: run pathfinding when player spawns
Players.PlayerAdded:Connect(function(player)
	player.CharacterAdded:Connect(function()
		task.wait(1)
		walkToTarget(player)
	end)
end) = (Value)
            end,
})