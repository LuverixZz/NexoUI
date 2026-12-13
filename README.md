# NexoUI

UI library for Roblox executors, written in Luau. It is the interface used by NexoHUB. It has a sidebar with tabs, section cards, the usual controls (toggle, slider, dropdown, textbox, keybind, color picker and a few more), notifications, confirm dialogs, themes, saved configs and an optional key screen.

It is one file. No dependencies, no assets to download: icons are `rbxassetid://` images and nothing is written to disk except configs and the saved key.

Not tested on every executor. If something breaks, open an issue with the executor name and the console error.

## Screenshots

Taken from `Example.lua`, theme Aurora. Just the components, nothing else.

Cards:

<p>
<img src="docs/images/card-switch-basic.webp" width="32%" alt="Switches">
<img src="docs/images/card-switch-master.webp" width="32%" alt="Master and child switches">
<img src="docs/images/card-slider-integer.webp" width="32%" alt="Sliders">
</p>
<p>
<img src="docs/images/card-input-box.webp" width="32%" alt="Textbox">
<img src="docs/images/card-input-keybind.webp" width="32%" alt="Keybind">
<img src="docs/images/card-dropdown-basic.webp" width="32%" alt="Dropdown">
</p>
<p>
<img src="docs/images/card-dropdown-dynamic.webp" width="32%" alt="Dynamic dropdown">
<img src="docs/images/card-button-buttons.webp" width="32%" alt="Buttons">
<img src="docs/images/card-value-stepper.webp" width="32%" alt="Stepper">
</p>
<p>
<img src="docs/images/card-value-progress.webp" width="32%" alt="Progress">
<img src="docs/images/card-value-color.webp" width="32%" alt="Color picker">
<img src="docs/images/card-choice-chips.webp" width="32%" alt="Chips">
</p>

Notifications (info, success, warning, error, with actions, loading):

<p>
<img src="docs/images/notify-info.webp" width="49%" alt="Info notification">
<img src="docs/images/notify-success.webp" width="49%" alt="Success notification">
</p>
<p>
<img src="docs/images/notify-warning.webp" width="49%" alt="Warning notification">
<img src="docs/images/notify-error.webp" width="49%" alt="Error notification">
</p>
<p>
<img src="docs/images/notify-actions.webp" width="49%" alt="Actions notification">
<img src="docs/images/notify-loading.webp" width="49%" alt="Loading notification">
</p>

Dialogs (info, question, warning, danger, three buttons, with input):

<p>
<img src="docs/images/dialog-info.webp" width="32%" alt="Info dialog">
<img src="docs/images/dialog-question.webp" width="32%" alt="Question dialog">
<img src="docs/images/dialog-warning.webp" width="32%" alt="Warning dialog">
</p>
<p>
<img src="docs/images/dialog-danger.webp" width="32%" alt="Danger dialog">
<img src="docs/images/dialog-three-buttons.webp" width="32%" alt="Three-buttons dialog">
<img src="docs/images/dialog-input.webp" width="32%" alt="Input dialog">
</p>

## Load it

```lua
local Library = loadstring(game:HttpGet("https://raw.githubusercontent.com/LuverixZz/NexoUI/refs/heads/main/NexoUI.lua"))()
```

`NexoUI.lua` is only the library. Loading it does not open any window, it just returns `Library`.

Want to see every component first? Run `Example.lua` (see Files below).

Loading it a second time unloads the previous copy first, so re-executing is safe.

## Minimal example

```lua
local Library = loadstring(game:HttpGet("https://raw.githubusercontent.com/LuverixZz/NexoUI/refs/heads/main/NexoUI.lua"))()

local Window = Library:CreateWindow({
	Name = "Nexo",
	Title = "My Hub",
	Subtitle = "v1.0",
	ConfigFolder = "MyHub",
	ToggleKey = Enum.KeyCode.J,
})

Window:CreateDashboard({ Name = "Home", Icon = "home", Group = "MAIN" })

local Main = Window:AddTab({ Name = "Main", Icon = "home", Group = "MAIN", Description = "Basic features." })
local Player = Main:AddSection({ Name = "Player", Icon = "user", Side = "Left" })

Player:AddToggle({ Name = "Infinite Jump", Icon = "up", Flag = "InfJump", Callback = function(on)
	print("infinite jump", on)
end })

Player:AddSlider({ Name = "Walk Speed", Icon = "bolt", Min = 16, Max = 200, Default = 16, Increment = 1, Flag = "Walk", Callback = function(v)
	local hum = game.Players.LocalPlayer.Character and game.Players.LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
	if hum then hum.WalkSpeed = v end
end })

Player:AddButton({ Name = "Say hi", Icon = "bell", Style = "Primary", Callback = function()
	Library:Notify({ Title = "Hi", Content = "Button works.", Duration = 3 })
end })

Window:CreateSettingsTab({ Group = "ACCOUNT" })
```

Order matters a little: create the window first, then tabs, then sections, then controls. `CreateSettingsTab` is usually last.

## Structure

```
Library
 └─ Window            Library:CreateWindow(opts)
     ├─ Dashboard     Window:CreateDashboard(opts)      Home page (profile, server, friends)
     ├─ Tab           Window:AddTab(opts)
     │   └─ Section   Tab:AddSection(opts)              A card. Side = "Left" or "Right"
     │       └─ controls   Section:AddToggle(...), AddSlider(...), ...
     └─ Settings      Window:CreateSettingsTab(opts)    Theme, font, background, config, keybind
```

Tabs with the same `Group` text are listed under one heading in the sidebar.

## Window options

| Option | Type | Notes |
|---|---|---|
| `Name` | string | Short name next to the logo |
| `Title` | string | Title in the header |
| `Subtitle` | string | Small text under the title |
| `Version` | string | Small tag next to the name |
| `ConfigFolder` | string | Folder name for saved configs |
| `ToggleKey` | Enum.KeyCode | Show/hide key. Default `J` |
| `Discord` | string, table or `false` | Invite for the sidebar button and the Home card. See below |
| `Profile` | boolean | `false` hides the player card at the bottom of the sidebar |
| `ToggleButton` | boolean | `false` removes the small bar at the top that shows/hides the UI |
| `Style` | string | `"Neon"` gives the window a glowing outline with a pale core, a green glass background with slowly drifting aurora light and a wave in the lower right, a see-through sidebar, and an arrow on the active tab. The window is also a little shorter. Leave it out for the normal look |
| `Theme` | string | Start with a theme other than the default, for example `"Ocean"`. With `Style = "Neon"` and no `Theme`, the green `"Neon"` theme is used |

### Neon style

```lua
local Window = Library:CreateWindow({ Name = "Nexo", Title = "My Hub", Style = "Neon" })
```

It is only a look, nothing else changes. It also picks the green "Neon" theme unless you pass `Theme`. Everything follows the accent color, so another theme or a custom accent gives a different glow. The user can also switch the outline on and off in Settings (Neon Frame) and pick the Neon background from the Background list. From code, `Window:SetNeon(true or false)` does the same for the outline.

### Turning parts off

Discord can be a string, a table, or `false`:

```lua
Discord = "discord.gg/yourinvite"                       -- on
Discord = { Invite = "discord.gg/yourinvite", Title = "Join us", Color = Color3.fromRGB(88, 101, 242) }
Discord = { Enabled = false }                           -- off
Discord = false                                         -- off
```

When it is off the sidebar button is gone and the Home card is replaced by a small "Quick Info" card (UI key and place id, tap the place id to copy it). Leaving `Discord` out does the same thing.

`CreateDashboard` reads the same option. Pass it there only if the Home page should differ from the window.

## Controls

A full guide with an example for every component (toggle with settings, sections, tabs, dialogs, key screen and so on) is in [docs/COMPONENTS.md](docs/COMPONENTS.md). The list below is the short version.

Every control takes a table. `Name` and `Icon` are common to all of them. `Flag` is optional: give a control a unique `Flag` and its value is stored in `Library.Flags[flag]` and included when configs are saved.

```lua
Section:AddToggle({ Name = "Auto Farm", Icon = "play", Default = false, Flag = "Farm", Callback = function(on) end })
Section:AddCheckbox({ Name = "Option", Icon = "check", Default = true, Flag = "Opt", Callback = function(on) end })
Section:AddSlider({ Name = "Speed", Icon = "bolt", Min = 0, Max = 100, Default = 50, Increment = 1, Suffix = "%", Flag = "Spd", Callback = function(v) end })
Section:AddDropdown({ Name = "Mode", Icon = "list", Options = { "A", "B", "C" }, Default = "A", Flag = "Mode", Callback = function(v) end })
Section:AddTextbox({ Name = "Name", Icon = "edit", Placeholder = "Type here...", Flag = "Name",
	OnChanged = function(text) end,   -- every keystroke
	Callback = function(text) end })  -- when the box loses focus / Enter
Section:AddKeybind({ Name = "Action", Icon = "keyboard", Default = Enum.KeyCode.F, Flag = "Key", Callback = function(key) end })
Section:AddColorPicker({ Name = "Color", Icon = "brush", Default = Color3.fromRGB(120, 80, 255), Flag = "Col", Callback = function(c) end })
Section:AddButton({ Name = "Run", Icon = "play", Style = "Primary", Callback = function() end })  -- Style is optional
Section:AddLabel({ Title = "Info", Text = "Plain text block." })
Section:AddDivider("Group name")
```

Also available: `AddRadio`, `AddSegmented`, `AddChips`, `AddStepper`, `AddProgress`, `AddLog`. Their exact options are easiest to read from `Example.lua` (search for the function name).

A toggle can carry a small settings panel with `Options`:

```lua
Section:AddToggle({ Name = "Aimbot", Icon = "bolt", Flag = "Aim", Options = function(g)
	g:AddSlider({ Name = "FOV", Icon = "gauge", Min = 10, Max = 360, Default = 90, Flag = "AimFov" })
	g:AddToggle({ Name = "Smooth", Icon = "wand", Default = true, Flag = "AimSmooth" })
end })
```

Controls that return an object support `:Set(value)` and `:Get()`. Dropdowns also have `:Refresh(list)`. Textboxes have `:SetText(text)`.

```lua
local speed = Section:AddSlider({ Name = "Speed", Icon = "bolt", Min = 0, Max = 100, Default = 10, Flag = "Spd" })
speed:Set(50)
print(speed:Get(), Library.Flags.Spd)
```

## Notifications and dialogs

```lua
Library:Notify({ Title = "Saved", Content = "Config saved.", Type = "success", Duration = 3 })
Library:Info("Title", "Text", 3)
Library:Success("Title", "Text", 3)
Library:Warn("Title", "Text", 3)
Library:Error("Title", "Text", 3)
```

`Type` can be `info`, `success`, `warning`, `error`, `continue` or `loading`. `Icon` overrides the icon.

```lua
Library:Confirm({
	Type = "question",            -- info, success, warning, danger, question, continue
	Title = "Save changes?",
	Content = "Your settings were modified.",
	ConfirmText = "Save",
	CancelText = "Discard",
	Callback = function() end,    -- confirm pressed
	OnCancel = function() end,    -- cancel pressed
})
```

Use `ShowCancel = false` for a single-button dialog.

## Key screen

```lua
if not Library:KeySystem({ Key = "my-key", Title = "My Hub", Subtitle = "Enter your key.", Link = "https://example.com/key" }) then
	return
end
```

It blocks until the key is right or the user closes it, and returns `true` or `false`. A correct key is remembered in `NexoKey.txt` (turn off with `Save = false`, change the file name with `File`). `Link` adds a "Get Key" button that copies the link.

This check runs on the client, so anyone who reads the script can read the key. Treat it as a gate for casual use, not as protection.

## Themes and settings

```lua
Library:SetTheme("Aurora")
Library:SetAccent(Color3.fromRGB(120, 80, 255))
Library:SetFont("Gotham")
```

Built-in themes: Nexo, Aurora (default), Daylight, Monochrome, Crimson, Ocean, Emerald, Violet, Amber, Prism, Synthwave, Cyberpunk, Midnight, Abyss, Nord, Dracula, Mocha, Sunset, Matrix, Sakura, Ice, Lavender.

`Window:CreateSettingsTab()` adds a page where the user can change the theme, font, background, size and the UI key, and manage configs. If you do not want it, just do not call it.

## Configs

Values of controls that have a `Flag` can be saved and loaded:

```lua
Library:SaveConfig("default")
Library:LoadConfig("default")
Library:ListConfigs()
Library:ExportConfig()          -- returns a string
Library:ImportConfig(text)
```

This needs an executor with file functions (`writefile`, `readfile`, `isfile`, `makefolder`). Without them the UI still works and configs are just skipped.

## Other calls

```lua
Window:Toggle(true)       -- show, false = hide
Window:SelectTab(tab)
Window:SetSize(w, h)
Library:Copy(text)        -- to clipboard
Library:Unload()          -- remove the UI and stop everything
Library:RegisterIcon("name", "rbxassetid://123", "?")  -- add your own icon, third value is a text fallback
```

Icons are referred to by name: `home`, `user`, `settings`, `bell`, `check`, `close`, `warning`, `info`, `play`, `bolt`, `list`, `edit`, `key`, `keyboard`, `brush`, `gauge`, `wand`, `refresh`, `trash`, `link` and more. The full table is near the top of `NexoUI.lua`. An unknown name falls back to a small text glyph instead of erroring.

## Notes for people (and tools) that generate scripts with it

- `NexoUI.lua` is the library: load it with `loadstring` and use the returned `Library`. Do not copy the contents of `Example.lua` into a new script, it is only a tester.
- The hierarchy is Window, Tab, Section, control. Controls are only added on a Section, not on a Tab or Window.
- Use unique `Flag` strings. Two controls with the same flag overwrite each other.
- Callbacks receive the new value (boolean for toggles, number for sliders, string for dropdowns/textboxes, `Enum.KeyCode` for keybinds, `Color3` for color pickers).
- `Side` on a section is `"Left"` or `"Right"`. Leave the right side unused and the left one takes the full width.
- Do not call `Library:KeySystem` and then keep building the UI if it returned `false`. Return instead.
- Wrap risky game code inside callbacks with `pcall` so one error does not stop later callbacks.
- `Example.lua` uses every control and is the best reference for exact option names.

## Files

- `NexoUI.lua` the library. Meant to be loaded by other scripts, it does nothing on its own.
- `docs/COMPONENTS.md` how to use every component, with examples.
- `Example.lua` a tester window that uses every component (it asks for the key `123`). Run it to see what the library can do, or read it as a reference.

Run the example:

```lua
loadstring(game:HttpGet("https://raw.githubusercontent.com/LuverixZz/NexoUI/refs/heads/main/Example.lua"))()
```
