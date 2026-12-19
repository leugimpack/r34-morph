-- LocalScript: preview visual ao lado do personagem.
-- Uso somente em uma experiência sua, no Roblox Studio.
-- Estrutura esperada:
-- StarterPlayer
--   StarterPlayerScripts
--     MorphPreview.client.lua
--     AssetIds.lua

local Players = game:GetService("Players")
local player = Players.LocalPlayer

local idsModule = script.Parent:WaitForChild("AssetIds")
local assetIds = require(idsModule)

local OFFSETS = {
    Torso = CFrame.new(4, 0, 0),
    LeftArm = CFrame.new(3, 0, 0),
    RightArm = CFrame.new(5, 0, 0),
    LeftLeg = CFrame.new(3.5, -2.5, 0),
    RightLeg = CFrame.new(4.5, -2.5, 0),
}

local SIZES = {
    Torso = Vector3.new(2, 2, 1),
    LeftArm = Vector3.new(1, 2, 1),
    RightArm = Vector3.new(1, 2, 1),
    LeftLeg = Vector3.new(1, 2, 1),
    RightLeg = Vector3.new(1, 2, 1),
}

local folder

local function clearPreview()
    if folder then
        folder:Destroy()
        folder = nil
    end
end

local function makePreview(character)
    clearPreview()

    local root = character:WaitForChild("HumanoidRootPart", 10)
    if not root then
        warn("MorphPreview: HumanoidRootPart não encontrado.")
        return
    end

    folder = Instance.new("Folder")
    folder.Name = "WitheredFexaPreview_LOCAL"
    folder.Parent = workspace

    for partName, meshId in pairs(assetIds) do
        if typeof(meshId) == "string"
            and meshId:match("^rbxassetid://%d+$")
            and not meshId:match("0000000000") then

            local part = Instance.new("MeshPart")
            part.Name = partName
            part.MeshId = meshId
            part.Size = SIZES[partName] or Vector3.new(1, 1, 1)
            part.Anchored = true
            part.CanCollide = false
            part.CastShadow = true
            part.CFrame = root.CFrame * (OFFSETS[partName] or CFrame.new(4, 0, 0))
            part.Parent = folder
        else
            warn("MorphPreview: ID ainda não configurado para " .. tostring(partName))
        end
    end
end

local function onCharacter(character)
    makePreview(character)
end

if player.Character then
    onCharacter(player.Character)
end

player.CharacterAdded:Connect(onCharacter)
