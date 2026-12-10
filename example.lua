-- chateau.haxx — LinoriaLib API showcase
-- demonstrates all available UI components
-- no actual features, just UI elements

local Library = loadstring(game:HttpGet('https://raw.githubusercontent.com/violin-suzutsuki/LinoriaLib/main/Library.lua'))()
local SaveManager = loadstring(game:HttpGet('https://raw.githubusercontent.com/violin-suzutsuki/LinoriaLib/master/addons/SaveManager.lua'))()
local ThemeManager = loadstring(game:HttpGet('https://raw.githubusercontent.com/violin-suzutsuki/LinoriaLib/master/addons/ThemeManager.lua'))()

-- Theme: chateau.haxx style (dark with green accents)
Library.MainColor = Color3.fromRGB(22, 22, 22)
Library.BackgroundColor = Color3.fromRGB(18, 18, 18)
Library.AccentColor = Color3.fromRGB(120, 160, 60)
Library.OutlineColor = Color3.fromRGB(40, 40, 40)
Library.FontColor = Color3.fromRGB(200, 200, 200)
Library.Font = Enum.Font.Code

-- ═══════════════════════════════════════════════════════════
-- WINDOW
-- ═══════════════════════════════════════════════════════════
local Window = Library:CreateWindow({
    Title = 'chateau.haxx',
    Center = true,
    AutoShow = true,
    TabPadding = 8,
    MenuFadeTime = 0.2
})

-- ═══════════════════════════════════════════════════════════
-- TABS
-- ═══════════════════════════════════════════════════════════
local Tab1 = Window:AddTab('visuals')
local Tab2 = Window:AddTab('misc')
local Tab3 = Window:AddTab('settings')

-- ═══════════════════════════════════════════════════════════
-- TOGGLES
-- ═══════════════════════════════════════════════════════════
local ToggleGroup = Tab1:AddLeftGroupbox('toggles')

ToggleGroup:AddToggle('toggle1', {
    Text = 'enabled',
    Default = true,
    Callback = function(Value)
        print('toggle1:', Value)
    end
})

ToggleGroup:AddToggle('toggle2', {
    Text = 'team check',
    Default = false
})

ToggleGroup:AddToggle('toggle3', {
    Text = 'hide dead players',
    Default = false
})

-- ═══════════════════════════════════════════════════════════
-- SLIDERS
-- ═══════════════════════════════════════════════════════════
local SliderGroup = Tab1:AddLeftGroupbox('sliders')

SliderGroup:AddSlider('slider1', {
    Text = 'max distance',
    Default = 1000,
    Min = 100,
    Max = 5000,
    Rounding = 0,
    Suffix = ' studs',
    Callback = function(Value)
        print('slider1:', Value)
    end
})

SliderGroup:AddSlider('slider2', {
    Text = 'opacity',
    Default = 100,
    Min = 0,
    Max = 100,
    Rounding = 0,
    Suffix = '%'
})

SliderGroup:AddSlider('slider3', {
    Text = 'speed',
    Default = 1.5,
    Min = 0.1,
    Max = 5.0,
    Rounding = 2,
    Suffix = 'x'
})

-- ═══════════════════════════════════════════════════════════
-- DROPDOWNS
-- ═══════════════════════════════════════════════════════════
local DropdownGroup = Tab1:AddRightGroupbox('dropdowns')

DropdownGroup:AddDropdown('dropdown1', {
    Text = 'box style',
    Values = { '2D Flat', '2D Corner', '3D', 'Skeleton' },
    Default = 1,
    Multi = false,
    Callback = function(Value)
        print('dropdown1:', Value)
    end
})

DropdownGroup:AddDropdown('dropdown2', {
    Text = 'hitboxes',
    Values = { 'Head', 'Torso', 'Arms', 'Legs' },
    Default = { 'Head', 'Torso' },
    Multi = true
})

DropdownGroup:AddDropdown('dropdown3', {
    Text = 'font',
    Values = { 'proggyclean', 'code', 'ui', 'system' },
    Default = 1,
    Multi = false
})

-- ═══════════════════════════════════════════════════════════
-- COLOR PICKERS
-- ═══════════════════════════════════════════════════════════
local ColorGroup = Tab1:AddRightGroupbox('color pickers')

ColorGroup:AddToggle('color_toggle1', { Text = 'box color' })
    :AddColorPicker('color1', {
        Default = Color3.fromRGB(255, 255, 255),
        Transparency = 0,
        Callback = function(Value)
            print('color1:', Value)
        end
    })

ColorGroup:AddToggle('color_toggle2', { Text = 'glow color' })
    :AddColorPicker('color2', {
        Default = Color3.fromRGB(120, 160, 60),
        Transparency = 0.5
    })

ColorGroup:AddToggle('color_toggle3', { Text = 'tracer color' })
    :AddColorPicker('color3', {
        Default = Color3.fromRGB(255, 80, 80),
        Transparency = 0
    })

-- ═══════════════════════════════════════════════════════════
-- KEYBINDS
-- ═══════════════════════════════════════════════════════════
local KeybindGroup = Tab2:AddLeftGroupbox('keybinds')

KeybindGroup:AddToggle('keybind_toggle1', { Text = 'esp toggle' })
    :AddKeyPicker('keybind1', {
        Default = 'RightAlt',
        Text = 'esp',
        Mode = 'Toggle',
        Callback = function(Value)
            print('keybind1:', Value)
        end
    })

KeybindGroup:AddToggle('keybind_toggle2', { Text = 'fly' })
    :AddKeyPicker('keybind2', {
        Default = 'G',
        Text = 'fly',
        Mode = 'Hold'
    })

KeybindGroup:AddToggle('keybind_toggle3', { Text = 'menu' })
    :AddKeyPicker('keybind3', {
        Default = 'RightShift',
        Text = 'menu',
        Mode = 'Toggle'
    })

-- ═══════════════════════════════════════════════════════════
-- BUTTONS
-- ═══════════════════════════════════════════════════════════
local ButtonGroup = Tab2:AddLeftGroupbox('buttons')

ButtonGroup:AddButton('button 1', function()
    Library:Notify('button 1 clicked', 2)
end)

ButtonGroup:AddButton('button 2', function()
    Library:Notify('button 2 clicked', 2)
end)

ButtonGroup:AddButton('button 3', function()
    Library:Notify('button 3 clicked', 2)
end)

-- ═══════════════════════════════════════════════════════════
-- TEXTBOXES
-- ═══════════════════════════════════════════════════════════
local TextboxGroup = Tab2:AddRightGroupbox('textboxes')

TextboxGroup:AddTextbox('textbox1', {
    Text = 'script url',
    Default = '',
    Placeholder = 'https://...',
    Numeric = false,
    Finished = true,
    Callback = function(Value)
        print('textbox1:', Value)
    end
})

TextboxGroup:AddTextbox('textbox2', {
    Text = 'custom id',
    Default = '123456789',
    Placeholder = 'enter id',
    Numeric = true,
    Finished = true
})

TextboxGroup:AddTextbox('textbox3', {
    Text = 'username',
    Default = '',
    Placeholder = 'enter username',
    Numeric = false,
    Finished = false
})

-- ═══════════════════════════════════════════════════════════
-- LABELS & DIVIDERS
-- ═══════════════════════════════════════════════════════════
local LabelGroup = Tab2:AddRightGroupbox('labels & dividers')

LabelGroup:AddLabel('this is a label')
LabelGroup:AddDivider()
LabelGroup:AddLabel('section header')
LabelGroup:AddDivider()
LabelGroup:AddLabel('another label')

-- ═══════════════════════════════════════════════════════════
-- ESP PREVIEW (placeholder for 3D model preview)
-- ═══════════════════════════════════════════════════════════
local PreviewGroup = Tab1:AddRightGroupbox('esp preview')

PreviewGroup:AddLabel('preview')
PreviewGroup:AddBlank(50) -- space for preview render

PreviewGroup:AddDropdown('preview_model', {
    Text = 'model',
    Values = { 'player', 'npc', 'custom' },
    Default = 1,
    Multi = false
})

PreviewGroup:AddSlider('preview_emotespeed', {
    Text = 'emote speed',
    Default = 1.0,
    Min = 0.1,
    Max = 3.0,
    Rounding = 2,
    Suffix = 'x'
})

PreviewGroup:AddToggle('preview_loop', { Text = 'loop emote' })

-- ═══════════════════════════════════════════════════════════
-- CURVE GRAPH (custom component)
-- ═══════════════════════════════════════════════════════════
local CurveGroup = Tab1:AddLeftGroupbox('curve graph')

local CurveGraph = CurveGroup:AddCurveGraph('curve1', {
    Text = 'damage falloff',
    Width = 200,
    Height = 120,
    Smoothing = 'linear',
    Points = {
        { X = 0, Y = 1 },
        { X = 0.2, Y = 0.9 },
        { X = 0.5, Y = 0.6 },
        { X = 0.8, Y = 0.3 },
        { X = 1, Y = 0.1 }
    },
    Callback = function(Points)
        print('curve updated:', #Points, 'points')
    end
})

CurveGroup:AddLabel('click canvas to add points')
CurveGroup:AddLabel('drag points to move')
CurveGroup:AddLabel('use buttons to add/remove')

CurveGroup:AddButton('reset curve', function()
    CurveGraph:SetPoints({
        { X = 0, Y = 1 },
        { X = 1, Y = 0 }
    })
    Library:Notify('curve reset', 2)
end)

CurveGroup:AddButton('add preset', function()
    CurveGraph:SetPoints({
        { X = 0, Y = 0.2 },
        { X = 0.25, Y = 0.8 },
        { X = 0.5, Y = 0.6 },
        { X = 0.75, Y = 0.9 },
        { X = 1, Y = 0.4 }
    })
    Library:Notify('preset loaded', 2)
end)

-- ═══════════════════════════════════════════════════════════
-- SETTINGS TAB (Theme + SaveManager)
-- ═══════════════════════════════════════════════════════════
ThemeManager:SetLibrary(Library)
SaveManager:SetLibrary(Library)

ThemeManager:BuildSettingsTab(Tab3)
SaveManager:BuildConfigSection(Tab3)

-- ═══════════════════════════════════════════════════════════
-- MENU KEYBIND
-- ═══════════════════════════════════════════════════════════
Window:AddKeyPicker('MenuKeybind', {
    Default = 'RightShift',
    Text = 'menu keybind',
    Mode = 'Toggle'
})

-- ═══════════════════════════════════════════════════════════
-- NOTIFICATIONS DEMO
-- ═══════════════════════════════════════════════════════════
Library:Notify('chateau.haxx loaded', 3)

-- ═══════════════════════════════════════════════════════════
-- LOAD CONFIGS
-- ═══════════════════════════════════════════════════════════
SaveManager:LoadAutoloadConfig()
