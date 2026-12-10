-- chateau.haxx clone using LinoriaLib
-- dark theme, green accents, PC-focused

local Library = loadstring(game:HttpGet('https://raw.githubusercontent.com/violin-suzutsuki/LinoriaLib/main/Library.lua'))()
local SaveManager = loadstring(game:HttpGet('https://raw.githubusercontent.com/violin-suzutsuki/LinoriaLib/master/addons/SaveManager.lua'))()
local ThemeManager = loadstring(game:HttpGet('https://raw.githubusercontent.com/violin-suzutsuki/LinoriaLib/master/addons/ThemeManager.lua'))()

-- Theme: dark with green accents (chateau.haxx style)
Library.MainColor = Color3.fromRGB(22, 22, 22)
Library.BackgroundColor = Color3.fromRGB(18, 18, 18)
Library.AccentColor = Color3.fromRGB(120, 160, 60)
Library.OutlineColor = Color3.fromRGB(40, 40, 40)
Library.FontColor = Color3.fromRGB(200, 200, 200)
Library.Font = Enum.Font.Code

local Window = Library:CreateWindow({
    Title = 'chateau.haxx',
    Center = true,
    AutoShow = true,
    TabPadding = 8,
    MenuFadeTime = 0.2
})

-- Tabs
local Visuals = Window:AddTab('visuals')
local Misc = Window:AddTab('misc')
local Settings = Window:AddTab('settings')

-- ═══════════════════════════════════════════════════════════
-- VISUALS TAB
-- ═══════════════════════════════════════════════════════════

-- ESP Groupbox
local ESPBox = Visuals:AddLeftGroupbox('esp')
ESPBox:AddToggle('esp_enabled', { Text = 'enabled', Default = false })
ESPBox:AddToggle('esp_teamcheck', { Text = 'team check', Default = true })
ESPBox:AddSlider('esp_maxdist', { Text = 'max distance', Default = 1000, Min = 100, Max = 5000, Rounding = 0, Suffix = ' studs' })
ESPBox:AddSlider('esp_mindist', { Text = 'min distance', Default = 0, Min = 0, Max = 100, Rounding = 0, Suffix = ' studs' })
ESPBox:AddToggle('esp_hidedead', { Text = 'hide dead players', Default = false })
ESPBox:AddToggle('esp_hidewhiledead', { Text = 'hide while dead', Default = false })

ESPBox:AddDivider()

-- Boxes
ESPBox:AddLabel('boxes')
ESPBox:AddToggle('esp_box', { Text = 'box', Default = true })

ESPBox:AddDivider()

-- Skeleton Tracers
ESPBox:AddLabel('skeleton  tracers')
ESPBox:AddToggle('esp_skeleton', { Text = 'skeleton', Default = false })

ESPBox:AddDivider()

-- Chams Highlight
ESPBox:AddLabel('chams  highlight  ptsmchams')
ESPBox:AddToggle('esp_ptsmchams', { Text = 'ptsmchams', Default = false })
    :AddColorPicker('esp_ptsmchams_color', { Default = Color3.fromRGB(100, 140, 200) })

ESPBox:AddDropdown('esp_effect', {
    Text = 'effect',
    Values = { 'warp', 'glow', 'none' },
    Default = 1,
    Multi = false
})

ESPBox:AddColorPicker('esp_effect_colors', {
    Title = 'effect colours',
    Default = Color3.fromRGB(80, 120, 60),
    Transparency = 0
})

ESPBox:AddSlider('esp_glow', { Text = 'glow', Default = 6, Min = 0, Max = 20, Rounding = 0, Suffix = 'px' })
ESPBox:AddSlider('esp_speed', { Text = 'speed', Default = 1.0, Min = 0.1, Max = 3.0, Rounding = 2, Suffix = 'x' })
ESPBox:AddSlider('esp_transparency', { Text = 'transparency', Default = 0, Min = 0, Max = 100, Rounding = 0, Suffix = '%' })
ESPBox:AddToggle('esp_throughwalls', { Text = 'through walls', Default = false })

ESPBox:AddDivider()

-- Performance
ESPBox:AddLabel('performance')
ESPBox:AddToggle('esp_optimized', { Text = 'optimized', Default = true })

-- Info Groupbox (right side)
local InfoBox = Visuals:AddRightGroupbox('info')
InfoBox:AddToggle('info_name', { Text = 'name', Default = true })
    :AddColorPicker('info_name_color', { Default = Color3.fromRGB(255, 255, 255) })
InfoBox:AddToggle('info_distance', { Text = 'distance', Default = true })
    :AddColorPicker('info_distance_color', { Default = Color3.fromRGB(255, 255, 255) })

InfoBox:AddDropdown('info_font', {
    Text = 'font',
    Values = { 'proggyclean', 'code', 'ui', 'system' },
    Default = 1,
    Multi = false
})

InfoBox:AddSlider('info_textsize', { Text = 'text size', Default = 12, Min = 8, Max = 24, Rounding = 0, Suffix = 'px' })

InfoBox:AddDivider()

InfoBox:AddToggle('info_healthbar', { Text = 'health bar', Default = true })
    :AddColorPicker('info_healthbar_color', { Default = Color3.fromRGB(100, 140, 60) })
InfoBox:AddToggle('info_healthnumber', { Text = 'health number', Default = true })

InfoBox:AddDropdown('info_healthside', {
    Text = 'health side',
    Values = { 'left', 'right', 'top', 'bottom' },
    Default = 1,
    Multi = false
})

InfoBox:AddSlider('info_healthwidth', { Text = 'health width', Default = 2, Min = 1, Max = 10, Rounding = 0, Suffix = 'px' })
InfoBox:AddSlider('info_healthroundness', { Text = 'health roundness', Default = 0, Min = 0, Max = 10, Rounding = 0, Suffix = 'px' })
InfoBox:AddSlider('info_healthspeed', { Text = 'health speed', Default = 1.5, Min = 0.1, Max = 5.0, Rounding = 1, Suffix = 'x' })

InfoBox:AddDivider()

InfoBox:AddToggle('info_healthglow', { Text = 'health glow', Default = false })
InfoBox:AddToggle('info_glowfollowsbar', { Text = 'glow follows bar', Default = false })
InfoBox:AddToggle('info_glowonfillonly', { Text = 'glow on fill only', Default = false })

-- Preview Groupbox
local PreviewBox = Visuals:AddRightGroupbox('preview')
PreviewBox:AddLabel('preview')

-- Model preview placeholder (would need actual 3D rendering)
PreviewBox:AddDropdown('preview_model', {
    Text = 'model',
    Values = { 'player', 'npc', 'custom' },
    Default = 1,
    Multi = false
})

PreviewBox:AddDropdown('preview_modelid', {
    Text = 'model id',
    Values = { 'radiuspsychosoul', 'default', 'custom' },
    Default = 1,
    Multi = false
})

PreviewBox:AddTextbox('preview_customid', {
    Text = 'custom model id',
    Default = '125076102618118',
    Placeholder = 'enter model id',
    Numeric = true,
    Finished = true
})

PreviewBox:AddSlider('preview_emotespeed', { Text = 'emote speed', Default = 1.05, Min = 0.1, Max = 3.0, Rounding = 2, Suffix = 'x' })
PreviewBox:AddToggle('preview_loopemote', { Text = 'loop emote', Default = false })

-- ═══════════════════════════════════════════════════════════
-- MISC TAB
-- ═══════════════════════════════════════════════════════════

local MiscBox = Misc:AddLeftGroupbox('misc')
MiscBox:AddButton('rejoin server', function()
    game:GetService('TeleportService'):Teleport(game.PlaceId, game.Players.LocalPlayer)
end)
MiscBox:AddButton('copy job id', function()
    if setclipboard then
        setclipboard(tostring(game.JobId))
        Library:Notify('job id copied', 2)
    end
end)

MiscBox:AddTextbox('script_url', {
    Text = 'script url',
    Default = '',
    Placeholder = 'https://...',
    Numeric = false,
    Finished = true
})

MiscBox:AddButton('execute script', function()
    local url = Options.script_url.Value
    if url and url ~= '' then
        pcall(function() loadstring(game:HttpGet(url))() end)
        Library:Notify('script executed', 2)
    end
end)

MiscBox:AddToggle('antiafk', { Text = 'anti afk', Default = true })

-- ═══════════════════════════════════════════════════════════
-- SETTINGS TAB
-- ═══════════════════════════════════════════════════════════

ThemeManager:SetLibrary(Library)
SaveManager:SetLibrary(Library)

ThemeManager:BuildSettingsTab(Settings)
SaveManager:BuildConfigSection(Settings)

Window:AddKeyPicker('MenuKeybind', { Default = 'RightShift', Text = 'menu keybind', Mode = 'Toggle' })

-- Load configs
SaveManager:LoadAutoloadConfig()
SaveManager:BuildConfigSection(Settings)
