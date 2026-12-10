local Library = loadstring(game:HttpGet("https://raw.githubusercontent.com/14273l/Vergil-Ui-Library/main/Library"))()

-- Theme matching the fallen reference
Library:ChangeTheme("Background", Color3.fromRGB(18, 18, 18))
Library:ChangeTheme("Window", Color3.fromRGB(15, 15, 15))
Library:ChangeTheme("Border", Color3.fromRGB(28, 28, 28))
Library:ChangeTheme("Outline", Color3.fromRGB(35, 35, 35))
Library:ChangeTheme("Button Outline", Color3.fromRGB(55, 55, 55))
Library:ChangeTheme("Text", Color3.fromRGB(220, 220, 220))
Library:ChangeTheme("Dim Text", Color3.fromRGB(160, 160, 160))
Library:ChangeTheme("Inactive Text", Color3.fromRGB(100, 100, 100))
Library:ChangeTheme("Option Text", Color3.fromRGB(90, 90, 90))
Library:ChangeTheme("Accent", Color3.fromRGB(140, 150, 170))
Library:ChangeTheme("Element Accent", Color3.fromRGB(95, 100, 115))
Library:ChangeTheme("Hover", Color3.fromRGB(25, 25, 25))

Library.Animation.Time = 0.15
Library.Animation.FadeTime = 0.3

local Window = Library:Window({
    Name = 'fallen | external | attached',
    Rank = "user",
})

Window:Watermark({ Name = "fallen", SubName = "roblox" })
Window:KeybindList({ Name = 'hotkeys' })

-- Main tabs matching the reference
local Combat  = Window:Page({ Name = "combat" })
local Visuals = Window:Page({ Name = "visuals" })
local Players = Window:Page({ Name = "players" })
local Misc    = Window:Page({ Name = "misc" })
local Settings = Window:Page({ Name = "settings" })

-- ═══════════════════════════════════════════════════════════
-- COMBAT PAGE
-- ═══════════════════════════════════════════════════════════
local Aimbot = Combat:Section({ Name = "aimbot", Side = 1 })
local GunMods = Combat:Section({ Name = "gun mods", Side = 2 })

Aimbot:Toggle({ Name = "enabled", Flag = "aim_on", Default = false })
Aimbot:Toggle({ Name = "silent aim", Flag = "aim_silent", Default = false })

Aimbot:Dropdown({
    Name = "target part",
    Flag = "aim_part",
    Items = { "Head", "Torso", "Random" },
    Default = "Head",
})

Aimbot:Dropdown({
    Name = "hitboxes",
    Flag = "aim_hitboxes",
    Items = { "Head", "Torso", "Arms", "Legs" },
    Default = { "Head", "Torso" },
    Multi = true,
})

Aimbot:Slider({ Name = "fov", Flag = "aim_fov", Min = 0, Max = 360, Default = 90, Decimals = 1, Suffix = "°" })
Aimbot:Slider({ Name = "smoothness", Flag = "aim_smooth", Min = 1, Max = 20, Default = 4, Decimals = 1 })
Aimbot:Slider({ Name = "prediction", Flag = "aim_pred", Min = 0, Max = 1, Default = 0.15, Decimals = 0.01, Suffix = "s" })

local fov = Aimbot:Toggle({ Name = "draw fov", Flag = "aim_drawfov", Default = true })
fov:Colorpicker({ Flag = "aim_fovcolor", Default = Color3.fromRGB(126, 192, 255), Alpha = 0.35 })
fov:Keybind({ Flag = "aim_fovkey", Default = Enum.KeyCode.F, Mode = "Toggle" })

local adv = Aimbot:Toggle({ Name = "advanced", Flag = "aim_adv", Default = false })
local advS = adv:Settings()
advS:Toggle({ Name = "team check", Flag = "aim_team", Default = true })
advS:Toggle({ Name = "wall check", Flag = "aim_wall", Default = true })
advS:Slider({ Name = "max distance", Flag = "aim_dist", Min = 1, Max = 2000, Default = 500, Decimals = 0, Suffix = " studs" })

Aimbot:Button({
    Name = "reset",
    Callback = function() Library:Notification({ Name = "aimbot reset", Time = 2 }) end,
})

GunMods:Toggle({ Name = "no recoil", Flag = "gun_norecoil", Default = false })
GunMods:Toggle({ Name = "no spread", Flag = "gun_nospread", Default = false })
GunMods:Toggle({ Name = "infinite ammo", Flag = "gun_infammo", Default = false })
GunMods:Slider({ Name = "fire rate", Flag = "gun_firerate", Min = 1, Max = 100, Default = 50, Decimals = 0, Suffix = " rpm" })
GunMods:Slider({ Name = "damage x", Flag = "gun_dmgmult", Min = 1, Max = 10, Default = 2, Decimals = 0.1, Suffix = "x" })

GunMods:Dropdown({
    Name = "hit sound",
    Flag = "gun_hitsound",
    Items = { "None", "Beep", "Bell", "Click", "Pop" },
    Default = "Beep",
})

GunMods:Textbox({
    Name = "custom sound id",
    Flag = "gun_soundid",
    Placeholder = "1234567890",
    Numeric = true,
    Finished = true,
})

GunMods:Label({ Name = "tracer color" }):Colorpicker({
    Flag = "gun_tracer",
    Default = Color3.fromRGB(255, 80, 80),
    Alpha = 0.8,
})

-- ═══════════════════════════════════════════════════════════
-- VISUALS PAGE
-- ═══════════════════════════════════════════════════════════
local ESP = Visuals:Section({ Name = "esp", Side = 1 })
local World = Visuals:Section({ Name = "world", Side = 2 })

ESP:Toggle({ Name = "enabled", Flag = "esp_on", Default = false })

ESP:Toggle({ Name = "box", Flag = "esp_box", Default = true }):Colorpicker({
    Flag = "esp_boxcolor",
    Default = Color3.fromRGB(255, 255, 255),
})

ESP:Toggle({ Name = "name", Flag = "esp_name", Default = true })
ESP:Toggle({ Name = "health bar", Flag = "esp_health", Default = true })
ESP:Toggle({ Name = "distance", Flag = "esp_distance", Default = false })

ESP:Dropdown({
    Name = "box style",
    Flag = "esp_boxstyle",
    Items = { "2D Flat", "2D Corner", "3D", "Skeleton" },
    Default = "2D Corner",
})

ESP:Slider({ Name = "max distance", Flag = "esp_maxdist", Min = 10, Max = 5000, Default = 1500, Decimals = 0, Suffix = " studs" })
ESP:Slider({ Name = "opacity", Flag = "esp_opacity", Min = 0, Max = 1, Default = 1, Decimals = 0.01 })

ESP:Label({ Name = "toggle esp" }):Keybind({
    Name = "esp",
    Flag = "esp_bind",
    Default = Enum.KeyCode.RightAlt,
    Mode = "Toggle",
})

World:Toggle({ Name = "fullbright", Flag = "world_bright", Default = false })
World:Toggle({ Name = "fog removal", Flag = "world_nofog", Default = false })
World:Toggle({ Name = "no particles", Flag = "world_noparts", Default = false })
World:Slider({ Name = "brightness", Flag = "world_level", Min = 0, Max = 5, Default = 2, Decimals = 0.1 })

World:Dropdown({
    Name = "time of day",
    Flag = "world_time",
    Items = { "Day", "Sunset", "Night", "Custom" },
    Default = "Day",
})

World:Button({
    Name = "reset lighting",
    Callback = function() Library:Notification({ Name = "lighting reset", Time = 2 }) end,
})

-- ═══════════════════════════════════════════════════════════
-- PLAYERS PAGE
-- ═══════════════════════════════════════════════════════════
local PlayerList = Players:Section({ Name = "player list", Side = 1 })
local PlayerActions = Players:Section({ Name = "actions", Side = 2 })

PlayerList:Label({ Name = "select a player" })

local playerDropdown = PlayerList:Dropdown({
    Name = "target",
    Flag = "player_target",
    Items = { "refresh to load" },
    Default = "refresh to load",
})

PlayerList:Button({
    Name = "refresh list",
    Callback = function()
        local players = {}
        for _, p in ipairs(game.Players:GetPlayers()) do
            if p ~= game.Players.LocalPlayer then
                table.insert(players, p.Name)
            end
        end
        table.sort(players)
        playerDropdown:Refresh(players)
        Library:Notification({ Name = "player list refreshed", Time = 2 })
    end,
})

PlayerActions:Toggle({ Name = "spectate", Flag = "player_spectate", Default = false })
PlayerActions:Toggle({ Name = "follow", Flag = "player_follow", Default = false })

PlayerActions:Slider({ Name = "teleport distance", Flag = "player_tpdist", Min = 1, Max = 100, Default = 10, Decimals = 1, Suffix = " studs" })

PlayerActions:Button({
    Name = "teleport to",
    Callback = function()
        Library:Notification({ Name = "teleporting...", Time = 2 })
    end,
})

PlayerActions:Button({
    Name = "bring player",
    Callback = function()
        Library:Notification({ Name = "bringing player...", Time = 2 })
    end,
})

-- ═══════════════════════════════════════════════════════════
-- MISC PAGE
-- ═══════════════════════════════════════════════════════════
local Movement = Misc:Section({ Name = "movement", Side = 1 })
local Exploits = Misc:Section({ Name = "exploits", Side = 2 })

Movement:Toggle({ Name = "speed hack", Flag = "move_speed", Default = false })
Movement:Slider({ Name = "walk speed", Flag = "move_ws", Min = 16, Max = 200, Default = 16, Decimals = 1 })

Movement:Toggle({ Name = "jump hack", Flag = "move_jump", Default = false })
Movement:Slider({ Name = "jump power", Flag = "move_jp", Min = 50, Max = 300, Default = 50, Decimals = 1 })

Movement:Toggle({ Name = "fly", Flag = "move_fly", Default = false })
Movement:Slider({ Name = "fly speed", Flag = "move_flyspeed", Min = 1, Max = 300, Default = 50, Decimals = 1 })

Movement:Label({ Name = "fly keybind" }):Keybind({
    Name = "fly",
    Flag = "move_flybind",
    Default = Enum.KeyCode.G,
    Mode = "Hold",
})

Exploits:Button({
    Name = "rejoin server",
    Callback = function()
        Library:Notification({ Name = "rejoining...", Time = 2 })
        task.delay(1, function()
            game:GetService("TeleportService"):Teleport(game.PlaceId, game.Players.LocalPlayer)
        end)
    end,
})

Exploits:Button({
    Name = "copy job id",
    Callback = function()
        if setclipboard then
            setclipboard(tostring(game.JobId))
            Library:Notification({ Name = "job id copied", Time = 2 })
        end
    end,
})

Exploits:Textbox({
    Name = "script url",
    Flag = "exploit_url",
    Placeholder = "https://...",
})

Exploits:Button({
    Name = "execute script",
    Callback = function()
        local url = Library.Flags["exploit_url"]
        if url and url ~= "" then
            pcall(function() loadstring(game:HttpGet(url))() end)
            Library:Notification({ Name = "script executed", Time = 2 })
        else
            Library:Notification({ Name = "enter a url first", Time = 3 })
        end
    end,
})

Exploits:Toggle({ Name = "anti afk", Flag = "exploit_antiafk", Default = true })

Exploits:Dropdown({
    Name = "action on join",
    Flag = "exploit_onjoin",
    Items = { "Nothing", "Notify", "Rejoin", "Hop" },
    Default = "Notify",
})

-- ═══════════════════════════════════════════════════════════
-- SETTINGS PAGE
-- ═══════════════════════════════════════════════════════════
local MenuSettings = Settings:Section({ Name = "menu", Side = 1 })
local Effects = Settings:Section({ Name = "effects", Side = 2 })
local ThemeSection = Settings:Section({ Name = "theme", Side = 1 })

MenuSettings:Label({ Name = "menu bind" }):Keybind({
    Name = "menu",
    Flag = "menu_bind",
    Default = Enum.KeyCode.Delete,
    Mode = "Toggle",
})

MenuSettings:Toggle({ Name = "config window", Flag = "menu_config", Default = true })
MenuSettings:Toggle({ Name = "watermark", Flag = "menu_watermark", Default = true })
MenuSettings:Toggle({ Name = "keybind list", Flag = "menu_keylist", Default = true })
MenuSettings:Toggle({ Name = "esp preview", Flag = "menu_esppreview", Default = true })
MenuSettings:Toggle({ Name = "explorer", Flag = "menu_explorer", Default = true })

MenuSettings:Dropdown({
    Name = "animation style",
    Flag = "menu_animstyle",
    Items = { "Linear", "Quad", "Cubic", "Quart", "Quint", "Sine", "Expo", "Back", "Elastic", "Bounce" },
    Default = "Linear",
})

MenuSettings:Slider({ Name = "animation time", Flag = "menu_animtime", Min = 0.05, Max = 1, Default = 0.2, Decimals = 0.05, Suffix = "s" })
MenuSettings:Slider({ Name = "fade time", Flag = "menu_fadetime", Min = 0.1, Max = 2, Default = 0.4, Decimals = 0.05, Suffix = "s" })

MenuSettings:Button({
    Name = "unload",
    Callback = function()
        Library:Notification({ Name = "unloading...", Time = 2 })
        task.delay(1, function()
            Library:Exit()
        end)
    end,
})

Effects:Toggle({ Name = "background dim", Flag = "fx_dim", Default = true })
Effects:Slider({ Name = "dim amount", Flag = "fx_dimamount", Min = 0, Max = 100, Default = 52, Decimals = 0, Suffix = "%" })

Effects:Toggle({ Name = "snow", Flag = "fx_snow", Default = true })
Effects:Slider({ Name = "snow amount", Flag = "fx_snowamount", Min = 0, Max = 500, Default = 246, Decimals = 0 })

ThemeSection:Label({ Name = "accent" }):Colorpicker({ Flag = "theme_accent", Default = Color3.fromRGB(140, 150, 170) })
ThemeSection:Label({ Name = "background" }):Colorpicker({ Flag = "theme_background", Default = Color3.fromRGB(18, 18, 18) })
ThemeSection:Label({ Name = "border" }):Colorpicker({ Flag = "theme_border", Default = Color3.fromRGB(28, 28, 28) })
ThemeSection:Label({ Name = "button outline" }):Colorpicker({ Flag = "theme_buttonoutline", Default = Color3.fromRGB(55, 55, 55) })
ThemeSection:Label({ Name = "dim text" }):Colorpicker({ Flag = "theme_dimtext", Default = Color3.fromRGB(160, 160, 160) })
ThemeSection:Label({ Name = "element accent" }):Colorpicker({ Flag = "theme_elementaccent", Default = Color3.fromRGB(95, 100, 115) })
ThemeSection:Label({ Name = "hover" }):Colorpicker({ Flag = "theme_hover", Default = Color3.fromRGB(25, 25, 25) })
ThemeSection:Label({ Name = "inactive text" }):Colorpicker({ Flag = "theme_inactivetext", Default = Color3.fromRGB(100, 100, 100) })
ThemeSection:Label({ Name = "option text" }):Colorpicker({ Flag = "theme_optiontext", Default = Color3.fromRGB(90, 90, 90) })
ThemeSection:Label({ Name = "outline" }):Colorpicker({ Flag = "theme_outline", Default = Color3.fromRGB(35, 35, 35) })
ThemeSection:Label({ Name = "text" }):Colorpicker({ Flag = "theme_text", Default = Color3.fromRGB(220, 220, 220) })
ThemeSection:Label({ Name = "window" }):Colorpicker({ Flag = "theme_window", Default = Color3.fromRGB(15, 15, 15) })

ThemeSection:Button({
    Name = "reset theme",
    Callback = function()
        Library:ChangeTheme("Accent", Color3.fromRGB(140, 150, 170))
        Library:ChangeTheme("Background", Color3.fromRGB(18, 18, 18))
        Library:ChangeTheme("Border", Color3.fromRGB(28, 28, 28))
        Library:ChangeTheme("Button Outline", Color3.fromRGB(55, 55, 55))
        Library:ChangeTheme("Dim Text", Color3.fromRGB(160, 160, 160))
        Library:ChangeTheme("Element Accent", Color3.fromRGB(95, 100, 115))
        Library:ChangeTheme("Hover", Color3.fromRGB(25, 25, 25))
        Library:ChangeTheme("Inactive Text", Color3.fromRGB(100, 100, 100))
        Library:ChangeTheme("Option Text", Color3.fromRGB(90, 90, 90))
        Library:ChangeTheme("Outline", Color3.fromRGB(35, 35, 35))
        Library:ChangeTheme("Text", Color3.fromRGB(220, 220, 220))
        Library:ChangeTheme("Window", Color3.fromRGB(15, 15, 15))
        Library:Notification({ Name = "theme reset", Time = 2 })
    end,
})

-- ═══════════════════════════════════════════════════════════
-- DEX EXPLORER PANEL
-- ═══════════════════════════════════════════════════════════
local DexExplorer = {
    IsOpen = false,
}

local DexFrame = Instance.new("Frame")
DexFrame.Name = "DexExplorer"
DexFrame.Size = UDim2.fromOffset(320, 480)
DexFrame.Position = UDim2.fromOffset(100, 200)
DexFrame.BackgroundColor3 = Color3.fromRGB(15, 15, 15)
DexFrame.BorderSizePixel = 0
DexFrame.Visible = false
DexFrame.Parent = Library.Holder

local DexOutline = Instance.new("UIStroke")
DexOutline.Color = Color3.fromRGB(35, 35, 35)
DexOutline.Thickness = 1
DexOutline.Parent = DexFrame

local DexTitle = Instance.new("TextLabel")
DexTitle.Size = UDim2.new(1, 0, 0, 24)
DexTitle.BackgroundColor3 = Color3.fromRGB(18, 18, 18)
DexTitle.Text = "dex explorer"
DexTitle.TextColor3 = Color3.fromRGB(220, 220, 220)
DexTitle.TextSize = 12
DexTitle.Font = Enum.Font.Code
DexTitle.TextXAlignment = Enum.TextXAlignment.Left
DexTitle.Parent = DexFrame

local DexClose = Instance.new("TextButton")
DexClose.Size = UDim2.fromOffset(24, 24)
DexClose.Position = UDim2.new(1, -24, 0, 0)
DexClose.BackgroundColor3 = Color3.fromRGB(18, 18, 18)
DexClose.Text = "x"
DexClose.TextColor3 = Color3.fromRGB(160, 160, 160)
DexClose.TextSize = 12
DexClose.Font = Enum.Font.Code
DexClose.Parent = DexTitle

DexClose.MouseButton1Click:Connect(function()
    DexExplorer.IsOpen = false
    DexFrame.Visible = false
end)

local DexContent = Instance.new("Frame")
DexContent.Size = UDim2.new(1, -8, 1, -32)
DexContent.Position = UDim2.fromOffset(4, 28)
DexContent.BackgroundTransparency = 1
DexContent.Parent = DexFrame

local DexTreeView = Library:CreateTreeView({
    Parent = DexContent,
    Root = game,
    MaxDepth = 4,
    Size = UDim2.fromScale(1, 1),
})

-- Make DexFrame draggable
local DexDragging = false
local DexDragStart = nil
local DexStartPos = nil

DexTitle.InputBegan:Connect(function(Input)
    if Input.UserInputType == Enum.UserInputType.MouseButton1 then
        DexDragging = true
        DexDragStart = Input.Position
        DexStartPos = DexFrame.Position
    end
end)

game:GetService("UserInputService").InputEnded:Connect(function(Input)
    if Input.UserInputType == Enum.UserInputType.MouseButton1 then
        DexDragging = false
    end
end)

game:GetService("UserInputService").InputChanged:Connect(function(Input)
    if DexDragging and Input.UserInputType == Enum.UserInputType.MouseMovement then
        local Delta = Input.Position - DexDragStart
        DexFrame.Position = UDim2.fromOffset(
            DexStartPos.X.Offset + Delta.X,
            DexStartPos.Y.Offset + Delta.Y
        )
    end
end)

-- ═══════════════════════════════════════════════════════════
-- ESP PREVIEW PANEL
-- ═══════════════════════════════════════════════════════════
local EspPreview = {
    IsOpen = false,
}

local EspFrame = Instance.new("Frame")
EspFrame.Name = "EspPreview"
EspFrame.Size = UDim2.fromOffset(200, 280)
EspFrame.Position = UDim2.fromOffset(450, 200)
EspFrame.BackgroundColor3 = Color3.fromRGB(15, 15, 15)
EspFrame.BorderSizePixel = 0
EspFrame.Visible = false
EspFrame.Parent = Library.Holder

local EspOutline = Instance.new("UIStroke")
EspOutline.Color = Color3.fromRGB(35, 35, 35)
EspOutline.Thickness = 1
EspOutline.Parent = EspFrame

local EspTitle = Instance.new("TextLabel")
EspTitle.Size = UDim2.new(1, 0, 0, 24)
EspTitle.BackgroundColor3 = Color3.fromRGB(18, 18, 18)
EspTitle.Text = "esp preview"
EspTitle.TextColor3 = Color3.fromRGB(220, 220, 220)
EspTitle.TextSize = 12
EspTitle.Font = Enum.Font.Code
EspTitle.TextXAlignment = Enum.TextXAlignment.Left
EspTitle.Parent = EspFrame

local EspClose = Instance.new("TextButton")
EspClose.Size = UDim2.fromOffset(24, 24)
EspClose.Position = UDim2.new(1, -24, 0, 0)
EspClose.BackgroundColor3 = Color3.fromRGB(18, 18, 18)
EspClose.Text = "x"
EspClose.TextColor3 = Color3.fromRGB(160, 160, 160)
EspClose.TextSize = 12
EspClose.Font = Enum.Font.Code
EspClose.Parent = EspTitle

EspClose.MouseButton1Click:Connect(function()
    EspPreview.IsOpen = false
    EspFrame.Visible = false
end)

local EspContent = Instance.new("Frame")
EspContent.Size = UDim2.new(1, -8, 1, -32)
EspContent.Position = UDim2.fromOffset(4, 28)
EspContent.BackgroundTransparency = 1
EspContent.Parent = EspFrame

local EspView = Library:CreateEspPreview({
    Parent = EspContent,
    Username = "dea98uigjhaw8sc",
    Distance = 12,
    AvatarId = "rbxassetid://18274452449",
    Size = UDim2.fromScale(1, 1),
})

-- Make EspFrame draggable
local EspDragging = false
local EspDragStart = nil
local EspStartPos = nil

EspTitle.InputBegan:Connect(function(Input)
    if Input.UserInputType == Enum.UserInputType.MouseButton1 then
        EspDragging = true
        EspDragStart = Input.Position
        EspStartPos = EspFrame.Position
    end
end)

game:GetService("UserInputService").InputEnded:Connect(function(Input)
    if Input.UserInputType == Enum.UserInputType.MouseButton1 then
        EspDragging = false
    end
end)

game:GetService("UserInputService").InputChanged:Connect(function(Input)
    if EspDragging and Input.UserInputType == Enum.UserInputType.MouseMovement then
        local Delta = Input.Position - EspDragStart
        EspFrame.Position = UDim2.fromOffset(
            EspStartPos.X.Offset + Delta.X,
            EspStartPos.Y.Offset + Delta.Y
        )
    end
end)

-- ═══════════════════════════════════════════════════════════
-- CONFIG PANEL
-- ═══════════════════════════════════════════════════════════
local ConfigPanel = {
    IsOpen = false,
}

local ConfigFrame = Instance.new("Frame")
ConfigFrame.Name = "ConfigPanel"
ConfigFrame.Size = UDim2.fromOffset(220, 180)
ConfigFrame.Position = UDim2.fromOffset(780, 200)
ConfigFrame.BackgroundColor3 = Color3.fromRGB(15, 15, 15)
ConfigFrame.BorderSizePixel = 0
ConfigFrame.Visible = false
ConfigFrame.Parent = Library.Holder

local ConfigOutline = Instance.new("UIStroke")
ConfigOutline.Color = Color3.fromRGB(35, 35, 35)
ConfigOutline.Thickness = 1
ConfigOutline.Parent = ConfigFrame

local ConfigTitle = Instance.new("TextLabel")
ConfigTitle.Size = UDim2.new(1, 0, 0, 24)
ConfigTitle.BackgroundColor3 = Color3.fromRGB(18, 18, 18)
ConfigTitle.Text = "config"
ConfigTitle.TextColor3 = Color3.fromRGB(220, 220, 220)
ConfigTitle.TextSize = 12
ConfigTitle.Font = Enum.Font.Code
ConfigTitle.TextXAlignment = Enum.TextXAlignment.Left
ConfigTitle.Parent = ConfigFrame

local ConfigClose = Instance.new("TextButton")
ConfigClose.Size = UDim2.fromOffset(24, 24)
ConfigClose.Position = UDim2.new(1, -24, 0, 0)
ConfigClose.BackgroundColor3 = Color3.fromRGB(18, 18, 18)
ConfigClose.Text = "x"
ConfigClose.TextColor3 = Color3.fromRGB(160, 160, 160)
ConfigClose.TextSize = 12
ConfigClose.Font = Enum.Font.Code
ConfigClose.Parent = ConfigTitle

ConfigClose.MouseButton1Click:Connect(function()
    ConfigPanel.IsOpen = false
    ConfigFrame.Visible = false
end)

local ConfigContent = Instance.new("Frame")
ConfigContent.Size = UDim2.new(1, -8, 1, -32)
ConfigContent.Position = UDim2.fromOffset(4, 28)
ConfigContent.BackgroundTransparency = 1
ConfigContent.Parent = ConfigFrame

local ConfigView = Library:CreateConfigPanel({
    Parent = ConfigContent,
    DefaultConfig = "cfg1",
    Size = UDim2.fromScale(1, 1),
})

-- Make ConfigFrame draggable
local ConfigDragging = false
local ConfigDragStart = nil
local ConfigStartPos = nil

ConfigTitle.InputBegan:Connect(function(Input)
    if Input.UserInputType == Enum.UserInputType.MouseButton1 then
        ConfigDragging = true
        ConfigDragStart = Input.Position
        ConfigStartPos = ConfigFrame.Position
    end
end)

game:GetService("UserInputService").InputEnded:Connect(function(Input)
    if Input.UserInputType == Enum.UserInputType.MouseButton1 then
        ConfigDragging = false
    end
end)

game:GetService("UserInputService").InputChanged:Connect(function(Input)
    if ConfigDragging and Input.UserInputType == Enum.UserInputType.MouseMovement then
        local Delta = Input.Position - ConfigDragStart
        ConfigFrame.Position = UDim2.fromOffset(
            ConfigStartPos.X.Offset + Delta.X,
            ConfigStartPos.Y.Offset + Delta.Y
        )
    end
end)

-- ═══════════════════════════════════════════════════════════
-- FOOTER
-- ═══════════════════════════════════════════════════════════
local Footer = Instance.new("TextLabel")
Footer.Size = UDim2.fromOffset(300, 16)
Footer.Position = UDim2.new(1, -310, 1, -20)
Footer.BackgroundTransparency = 1
Footer.Text = "fallen | external | esp          @laera [user]"
Footer.TextColor3 = Color3.fromRGB(100, 100, 100)
Footer.TextSize = 10
Footer.Font = Enum.Font.Code
Footer.TextXAlignment = Enum.TextXAlignment.Right
Footer.Parent = Library.Holder

-- ═══════════════════════════════════════════════════════════
-- TOGGLE PANELS WITH KEYBINDS
-- ═══════════════════════════════════════════════════════════
local DexKeybind = Library:CreateKeybind({
    Name = "explorer",
    Flag = "panel_dex",
    Default = Enum.KeyCode.F1,
    Mode = "Toggle",
    Callback = function(Toggled)
        DexExplorer.IsOpen = Toggled
        DexFrame.Visible = Toggled
    end,
})

local EspKeybind = Library:CreateKeybind({
    Name = "esp preview",
    Flag = "panel_esp",
    Default = Enum.KeyCode.F2,
    Mode = "Toggle",
    Callback = function(Toggled)
        EspPreview.IsOpen = Toggled
        EspFrame.Visible = Toggled
    end,
})

local ConfigKeybind = Library:CreateKeybind({
    Name = "config",
    Flag = "panel_config",
    Default = Enum.KeyCode.F3,
    Mode = "Toggle",
    Callback = function(Toggled)
        ConfigPanel.IsOpen = Toggled
        ConfigFrame.Visible = Toggled
    end,
})

-- ═══════════════════════════════════════════════════════════
-- INIT
-- ═══════════════════════════════════════════════════════════
Window:InitWindow()

Library:Notification({ Name = "fallen loaded", Time = 3 })
