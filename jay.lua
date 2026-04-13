local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local StarterGui = game:GetService("StarterGui")
local LocalPlayer = Players.LocalPlayer
local Camera = workspace.CurrentCamera

-- ==================== KEY SYSTEM ====================
local CORRECT_KEY = "JAY01"

-- Cambia esto si quieres un sistema más avanzado con GUI de key
local enteredKey = "" -- Aquí se guardará la key que ingreses (puedes usar un prompt simple del executor o editarlo manualmente)
if enteredKey ~= CORRECT_KEY then
    print("❌ Key incorrecta. La key es: JAY01")
    print("📋 Edita la variable 'enteredKey' o usa el prompt del executor")
    return -- Detiene la script si la key es incorrecta
end

print("✅ JAY SCRIPT SOUTH BRONX THE TRENCHES - Cargado correctamente con Key JAY01")

-- ==================== BYPASS ANTI-BANEO Y ANTI-INDETECTABLE (BÁSICO) ====================
-- ⚠️ AVISO IMPORTANTE: Este bypass es básico y genérico. Roblox y South Bronx actualizan sus anti-cheats constantemente (Hyperion/Byfron).
-- No garantizo que sea 100% indetectable. Prueba en cuenta secundaria. Actualizaciones del bypass suelen estar en Discords privados.
pcall(function()
    local mt = getrawmetatable(game)
    local oldNamecall = mt.__namecall
    local oldIndex = mt.__index
    
    setreadonly(mt, false)
    
    mt.__namecall = newcclosure(function(self, ...)
        local method = getnamecallmethod()
        local args = {...}
        
        -- Bloquea algunos remotes comunes de anti-cheat (ajusta según updates del juego)
        if method == "FireServer" and (self.Name:find("Anti") or self.Name:find("Ban") or self.Name:find("Kick") or self.Name:find("Detect")) then
            return nil
        end
        
        return oldNamecall(self, ...)
    end)
    
    mt.__index = newcclosure(function(self, key)
        if key == "Kick" or key == "Ban" then
            return nil
        end
        return oldIndex(self, key)
    end)
    
    setreadonly(mt, true)
    
    -- Extra: Desactiva algunos logs del cliente
    hookfunction(game:GetService("LogService").MessageOut, function() end)
end)

print("🛡️ Bypass anti-baneo y anti-indetectable cargado (básico)")

-- ==================== VARIABLES GLOBALES ====================
getgenv().JAY = getgenv().JAY or {}

-- Combat
getgenv().JAY.SilentAim = false
getgenv().JAY.HitboxHead = false
getgenv().JAY.HitboxTorso = false
getgenv().JAY.HitboxSize = 15 -- Máximo 15

-- Visual
getgenv().JAY.ESPEnabled = false
getgenv().JAY.BoxEnabled = false
getgenv().JAY.HealthEnabled = false
getgenv().JAY.HandItemEnabled = false

-- Misc
getgenv().JAY.WalkSpeed = 16
getgenv().JAY.DeltaTool = false -- (Toggle para herramienta Delta - puedes usarlo como no-cooldown o tool personalizado)
getgenv().JAY.AutoFarm = false

-- ==================== ESP (Caja + Vida + Objeto en mano) ====================
local ESPDrawings = {}

local function createESP(player)
    if player == LocalPlayer then return end
    
    local box = Drawing.new("Square")
    box.Thickness = 2
    box.Filled = false
    box.Transparency = 1
    box.Color = Color3.fromRGB(255, 0, 0)
    
    local healthBar = Drawing.new("Square")
    healthBar.Thickness = 1
    healthBar.Filled = true
    healthBar.Transparency = 1
    healthBar.Color = Color3.fromRGB(0, 255, 0)
    
    local nameText = Drawing.new("Text")
    nameText.Size = 14
    nameText.Center = true
    nameText.Outline = true
    nameText.Color = Color3.fromRGB(255, 255, 255)
    
    local toolText = Drawing.new("Text")
    toolText.Size = 13
    toolText.Center = true
    toolText.Outline = true
    toolText.Color = Color3.fromRGB(0, 255, 255)
    
    ESPDrawings[player] = {box = box, health = healthBar, name = nameText, tool = toolText}
end

local function updateESP()
    for player, drawings in pairs(ESPDrawings) do
        if not player.Character or not player.Character:FindFirstChild("HumanoidRootPart") then
            drawings.box.Visible = false
            drawings.health.Visible = false
            drawings.name.Visible = false
            drawings.tool.Visible = false
            return
        end
        
        local root = player.Character.HumanoidRootPart
        local humanoid = player.Character:FindFirstChild("Humanoid")
        local head = player.Character:FindFirstChild("Head")
        
        local screenPos, onScreen = Camera:WorldToViewportPoint(root.Position)
        
        if onScreen and getgenv().JAY.ESPEnabled then
            -- Box
            if getge...
