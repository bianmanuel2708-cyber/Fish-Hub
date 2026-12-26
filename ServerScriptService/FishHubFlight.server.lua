-- FISH HUB — server-authorized flight for YOUR OWN Roblox experience.
-- Place in ServerScriptService as FishHubFlight.server.lua.
-- Only the experience creator can activate this prototype.

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")

local REMOTE_NAME = "FishHubFlightRemote"
local SPEED = 55
local MAX_INPUT = 1

local remote = ReplicatedStorage:FindFirstChild(REMOTE_NAME)
if not remote then
    remote = Instance.new("RemoteEvent")
    remote.Name = REMOTE_NAME
    remote.Parent = ReplicatedStorage
end

local active = {}

local function authorized(player)
    return game.CreatorType == Enum.CreatorType.User and player.UserId == game.CreatorId
end

local function stopFlight(player)
    local state = active[player]
    if not state then return end
    if state.velocity then state.velocity:Destroy() end
    if state.attachment then state.attachment:Destroy() end
    local character = player.Character
    local root = character and character:FindFirstChild("HumanoidRootPart")
    if root then
        root.AssemblyLinearVelocity = Vector3.zero
        pcall(function() root:SetNetworkOwnershipAuto() end)
    end
    active[player] = nil
end

local function startFlight(player)
    if not authorized(player) then return end
    stopFlight(player)

    local character = player.Character
    local humanoid = character and character:FindFirstChildOfClass("Humanoid")
    local root = character and character:FindFirstChild("HumanoidRootPart")
    if not humanoid or not root or humanoid.Health <= 0 then return end

    pcall(function() root:SetNetworkOwner(nil) end)

    local attachment = Instance.new("Attachment")
    attachment.Name = "FishHubFlightAttachment"
    attachment.Parent = root

    local velocity = Instance.new("LinearVelocity")
    velocity.Name = "FishHubFlightVelocity"
    velocity.Attachment0 = attachment
    velocity.RelativeTo = Enum.ActuatorRelativeTo.World
    velocity.VectorVelocity = Vector3.zero
    velocity.MaxForce = 100000
    velocity.Parent = root

    active[player] = {
        root = root,
        humanoid = humanoid,
        attachment = attachment,
        velocity = velocity,
        direction = Vector3.zero,
    }
end

remote.OnServerEvent:Connect(function(player, action, direction)
    if not authorized(player) then return end

    if action == "Start" then
        startFlight(player)
    elseif action == "Stop" then
        stopFlight(player)
    elseif action == "Move" then
        local state = active[player]
        if not state or typeof(direction) ~= "Vector3" then return end
        if direction.X ~= direction.X or direction.Y ~= direction.Y or direction.Z ~= direction.Z then return end
        if direction.Magnitude > MAX_INPUT + 0.05 then
            direction = direction.Unit
        end
        state.direction = direction
    end
end)

RunService.Heartbeat:Connect(function()
    for player, state in pairs(active) do
        if not player.Parent or not state.root.Parent or state.humanoid.Health <= 0 then
            stopFlight(player)
        else
            state.velocity.VectorVelocity = state.direction * SPEED
        end
    end
end)

Players.PlayerRemoving:Connect(stopFlight)
Players.PlayerAdded:Connect(function(player)
    player.CharacterAdded:Connect(function()
        stopFlight(player)
    end)
end)
