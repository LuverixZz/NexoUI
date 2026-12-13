# Components guide

How to use every part of NexoUI, with a short example for each. All examples assume this at the top:

```lua
local Library = loadstring(game:HttpGet("https://raw.githubusercontent.com/LuverixZz/NexoUI/refs/heads/main/NexoUI.lua"))()
local Window = Library:CreateWindow({ Name = "Nexo", Title = "My Hub", ConfigFolder = "MyHub" })
local Tab = Window:AddTab({ Name = "Main", Icon = "home", Group = "MAIN" })
local Sec = Tab:AddSection({ Name = "Features", Icon = "bolt", Side = "Left" })
```

`Sec` is the section the controls are added to. You can build the whole UI with these four lines plus the controls below. `Example.lua` in this repo shows every component working.

Contents: [Common rules](#common-rules) · [Toggle](#toggle) · [Toggle with settings](#toggle-with-settings) · [Checkbox](#checkbox) · [Slider](#slider) · [Stepper](#stepper) · [Dropdown](#dropdown) · [Radio](#radio) · [Segmented](#segmented) · [Chips](#chips) · [Textbox](#textbox) · [Keybind](#keybind) · [Color picker](#color-picker) · [Button](#button) · [Label](#label) · [Divider](#divider) · [Progress](#progress) · [Log](#log) · [Sections](#sections) · [Tabs, sub tabs and pages](#tabs-sub-tabs-and-pages) · [Home page](#home-page) · [Settings page](#settings-page) · [Notifications](#notifications) · [Dialogs](#dialogs) · [Key screen](#key-screen) · [Configs](#configs) · [Window and library calls](#window-and-library-calls)

## Common rules

- Every control takes one table. `Name` is the label, `Icon` is an icon name (optional), `Callback` runs when the value changes.
- `Flag` is optional. A unique flag puts the value in `Library.Flags[flag]`, the control in `Library.Options[flag]`, and includes it in saved configs.
- Controls return an object. Most have `:Set(value)` and `:Get()`. `:Set(value, true)` changes the value without running the callback.
- If you do not want a control to remember anything, leave `Flag` out.

## Toggle

<p>
<img src="images/card-switch-basic.webp" width="40%" alt="Switches">
</p>

```lua
local t = Sec:AddToggle({
	Name = "Auto Farm",
	Icon = "play",
	Default = false,
	Flag = "AutoFarm",
	Callback = function(on) print("auto farm:", on) end,
})

t:Set(true)        -- turn on from code
print(t:Get())     -- true
```

| Option | Notes |
|---|---|
| `Default` | Start state, `false` if left out |
| `Options` | Function that fills the settings panel. See the next part |

## Toggle with settings

<p>
<img src="images/card-switch-basic.webp" width="40%" alt="Switch with settings button">
</p>

Give the toggle an `Options` function and it gets a small gear button. Tapping the gear opens a panel under the toggle. The function receives that panel, and you add controls to it the same way you do on a section.

```lua
Sec:AddToggle({
	Name = "Aimbot",
	Icon = "bolt",
	Flag = "Aimbot",
	Callback = function(on) print("aimbot", on) end,
	Options = function(panel, toggle)
		panel:AddSlider({ Name = "FOV", Icon = "gauge", Min = 10, Max = 360, Default = 90, Flag = "AimFov" })
		panel:AddDropdown({ Name = "Target", Icon = "list", Options = { "Head", "Torso", "Closest" }, Default = "Head", Flag = "AimTarget" })
		panel:AddToggle({ Name = "Smooth", Icon = "wand", Default = true, Flag = "AimSmooth" })
		panel:AddKeybind({ Name = "Hold key", Icon = "keyboard", Default = Enum.KeyCode.E, Flag = "AimKey" })
	end,
})
```

What you can put in the panel: any control from this guide (toggle, slider, dropdown, checkbox, textbox, keybind, color picker, button, label, and so on).

The second argument (`toggle`) is the toggle itself. The panel can be opened or closed from code through `toggle.Drawer:SetCollapsed(false)`.

Read the settings the usual way, from the flags: `Library.Flags.AimFov`, `Library.Flags.AimTarget`.

## Checkbox

<p>
<img src="images/card-choice-checkbox.webp" width="40%" alt="Checkbox">
</p>

Same as a toggle but drawn as a checkbox. Good for lists of options.

```lua
Sec:AddCheckbox({ Name = "Show names", Icon = "eye", Default = true, Flag = "ShowNames", Callback = function(v) end })
```

## Slider

<p>
<img src="images/card-slider-integer.webp" width="40%" alt="Sliders">
</p>

```lua
local s = Sec:AddSlider({
	Name = "Walk Speed", Icon = "bolt",
	Min = 16, Max = 200, Default = 16, Increment = 1, Suffix = " st",
	Flag = "WalkSpeed",
	Callback = function(v) print(v) end,
})
s:Set(100)
```

The small number box next to the slider lets the user type a value. Turn it off with `Input = false`.

## Stepper

<p>
<img src="images/card-value-stepper.webp" width="40%" alt="Stepper">
</p>

Plus and minus buttons. Hold a button to repeat faster.

```lua
Sec:AddStepper({ Name = "Quantity", Icon = "hash", Min = 0, Max = 20, Step = 1, Default = 5, Suffix = "", Flag = "Qty", Callback = function(v) end })
```

## Dropdown

<p>
<img src="images/card-dropdown-basic.webp" width="38%" alt="Dropdown">
<img src="images/card-dropdown-dynamic.webp" width="38%" alt="Dynamic dropdown">
</p>

```lua
local d = Sec:AddDropdown({
	Name = "Mode", Icon = "list",
	Options = { "Teleport", "Drive", "Safe" },
	Default = "Teleport",
	Placeholder = "Select...",
	AllowNone = false,
	Flag = "Mode",
	Callback = function(v) print(v) end,
})

d:Set("Safe")
d:Refresh({ "New A", "New B" })   -- replace the list at runtime
```

`AllowNone = false` stops the user from clearing the choice. Long lists scroll.

## Radio

<p>
<img src="images/card-choice-radio-segmented.webp" width="40%" alt="Radio buttons and segmented controls">
</p>

One choice from a few, all visible.

```lua
Sec:AddRadio({ Name = "Target Part", Icon = "user", Options = { "Head", "Torso", "Legs" }, Default = "Head", Flag = "Part", Callback = function(v) end })
```

## Segmented

<p>
<img src="images/card-choice-radio-segmented.webp" width="40%" alt="Segmented control, in the same card as radio">
</p>

One choice from a few, shown as a pill with segments. Fits short words.

```lua
Sec:AddSegmented({ Name = "Speed", Icon = "bolt", Options = { "Slow", "Normal", "Fast" }, Default = "Normal", Flag = "Speed", Callback = function(v) end })
```

## Chips

<p>
<img src="images/card-choice-chips.webp" width="40%" alt="Chips">
</p>

Pick several. The value is a list.

```lua
Sec:AddChips({
	Name = "Collect", Icon = "grid",
	Options = { "Coins", "Gems", "Chests", "Pets" },
	Default = { "Coins", "Gems" },
	Flag = "Targets",
	Callback = function(list) print(table.concat(list, ", ")) end,
})
```

## Textbox

<p>
<img src="images/card-input-box.webp" width="40%" alt="Textbox">
</p>

```lua
local box = Sec:AddTextbox({
	Name = "Username", Icon = "edit", Placeholder = "Type a name...", Default = "",
	Flag = "User",
	OnChanged = function(text) end,   -- every keystroke
	Callback = function(text) end,    -- when the user leaves the box
})
box:Set("")
print(box:Get())
```

## Keybind

<p>
<img src="images/card-input-keybind.webp" width="40%" alt="Keybind">
</p>

```lua
Sec:AddKeybind({
	Name = "Action", Icon = "keyboard", Default = Enum.KeyCode.F, Flag = "ActionKey",
	Callback = function(key) print("pressed", key.Name) end,   -- the bound key was pressed
	Changed = function(key) print("now bound to", key and key.Name or "nothing") end,
})
```

While rebinding: any key sets it, Escape cancels, Backspace clears. `Default` is optional.

## Color picker

<p>
<img src="images/card-value-color.webp" width="40%" alt="Color picker">
</p>

```lua
Sec:AddColorPicker({ Name = "ESP Color", Icon = "palette", Default = Color3.fromRGB(120, 80, 255), Flag = "EspColor", Callback = function(c) end })
```

Value is a `Color3`. The user can also type a hex code.

## Button

<p>
<img src="images/card-button-buttons.webp" width="40%" alt="Buttons">
</p>

```lua
Sec:AddButton({ Name = "Teleport", Icon = "globe", ButtonText = "Go", Callback = function() end })
Sec:AddButton({ Name = "Save", Icon = "check", Style = "Primary", Callback = function() end })   -- full width 3D button
local b = Sec:AddButton({ Name = "Refresh", Icon = "refresh", Callback = function() end })
b:SetText("Done")
```

`Style` can be `"Primary"` (full width, accent) or `"Ghost"`. Without a style you get the normal row with a small button on the right, whose text is `ButtonText`.

## Label

<p>
<img src="images/component-label.webp" width="45%" alt="Label">
</p>

```lua
local info = Sec:AddLabel({ Title = "Status", Text = "Idle" })
info:Set("Status", "Running")     -- title, text
info:Set(nil, "Still running")    -- keep the title, change the text
info:SetLive("Status", "Typing: abc")   -- for fast updates (for example from OnChanged)
```

## Divider

<p>
<img src="images/component-divider.webp" width="45%" alt="Divider">
</p>

```lua
Sec:AddDivider()
Sec:AddDivider("Advanced")   -- with a caption
```

## Progress

<p>
<img src="images/card-value-progress.webp" width="40%" alt="Progress">
</p>

```lua
local bar = Sec:AddProgress({
	Name = "Download", Icon = "down", Min = 0, Max = 100, Default = 0,
	OnComplete = function() print("done") end,
})
bar:Set(40)
bar:Set(100)   -- runs OnComplete
```

## Log

<p>
<img src="images/component-log.webp" width="70%" alt="Event log">
</p>

A scrolling box for messages, handy as a console.

```lua
local log = Sec:AddLog({ Name = "Events", Icon = "chat", Height = 160, MaxLines = 60 })
log:Log("Started", "info")
log:Log("Saved", "ok")
log:Log("Slow response", "warn")
log:Log("Failed", "err")
log:Clear()
```

## Sections

<p>
<img src="images/card-switch-master.webp" width="40%" alt="Section with master switch">
</p>

<p>
<img src="images/card-columns-left.webp" width="40%" alt="Left column">
<img src="images/card-columns-right.webp" width="40%" alt="Right column">
</p>

<p>
<img src="images/card-collapse-open.webp" width="80%" alt="Open section">
</p>

<p>
<img src="images/card-collapse-closed.webp" width="80%" alt="Section collapsed at start">
</p>

A section is a card in a tab.

```lua
local a = Tab:AddSection({ Name = "Player", Icon = "user", Description = "Local player options", Side = "Left" })
local b = Tab:AddSection({ Name = "World", Icon = "globe", Side = "Right", Collapsed = true })
```

- `Side` is `"Left"` or `"Right"`. If nothing is on the right the left card is full width.
- `Collapsed = true` starts it closed. The header toggles it.
- `Description` adds a small line under the name.
- `Toggle` adds a master switch in the header. It turns the whole section on or off:

```lua
Tab:AddSection({
	Name = "Combat", Icon = "shield",
	Toggle = { Default = true, Flag = "CombatEnabled", Callback = function(on) print("combat", on) end },
})
```

## Tabs, sub tabs and pages

<p>
<img src="images/component-tabs.webp" width="30%" alt="Tabs and sub tabs in the sidebar">
</p>

```lua
local Home  = Window:AddTab({ Name = "Main", Icon = "home", Group = "MAIN", Description = "Basic features", Badge = "New" })
local Misc  = Window:AddTab({ Name = "Misc", Icon = "grid", Group = "MAIN", NoPage = true })   -- parent only, holds sub tabs
local Stuff = Misc:AddSubTab({ Name = "Stuff", Icon = "list", Description = "Under Misc" })
```

- Tabs with the same `Group` text are listed under one heading in the sidebar.
- `Badge` puts a small tag next to the tab name.
- `NoPage = true` makes a tab that only contains sub tabs.
- A tab can have extra pages with `Tab:AddPage({ Name = "Page 2" })`. The returned page takes sections like a tab does, and `Tab:SelectPage(page)` switches to it from code.

## Home page

<p>
<img src="images/card-home-server.webp" width="32%" alt="Server card">
<img src="images/card-home-delta.webp" width="32%" alt="Executor card">
<img src="images/card-home-discord.webp" width="32%" alt="Discord card">
</p>
<p>
<img src="images/card-home-friends.webp" width="40%" alt="Friends card">
<img src="images/card-home-monitor.webp" width="40%" alt="Monitor card">
</p>
<p>
<img src="images/home-quick-actions.webp" width="80%" alt="Quick actions">
</p>

A ready-made dashboard: greeting, player card, server info, executor info, friends, Discord and quick actions.

```lua
Window:CreateDashboard({
	Name = "Home", Icon = "home", Group = "MAIN",
	Greeting = "Welcome back",      -- optional, default depends on the time of day
	GameName = "My Game",           -- optional, default is the place name
	Discord = "discord.gg/yourinvite",   -- or false / { Enabled = false }, see the README
	Actions = {
		{ Name = "Rejoin", Icon = "refresh", Sub = "Join again", Callback = function() end },
		{ Name = "Fullbright", Icon = "sun", Toggle = true, Default = false, Callback = function(on) end },
	},
})
```

Quick actions are extra cards in the grid. A plain action runs `Callback()` when tapped. With `Toggle = true` it keeps a state and calls `Callback(on)`. `Default = true` starts it on.

Create the dashboard right after the window so it is the first tab in the sidebar.

## Settings page

<p>
<img src="images/card-settings-notifications.webp" width="32%" alt="Notifications">
<img src="images/card-settings-lighting.webp" width="32%" alt="Lighting">
<img src="images/card-settings-keybinds.webp" width="32%" alt="Keybinds">
</p>

```lua
Window:CreateSettingsTab({ Group = "ACCOUNT", Description = "Appearance, notifications and configs." })
```

It adds a page where the user changes the theme, font, accent color, transparency, background, window size, the UI key, notification placement and length, and manages saved configs. Call it last. Skip it if you do not want it.

## Notifications

<p>
<img src="images/notify-info.webp" width="49%" alt="info notification">
<img src="images/notify-success.webp" width="49%" alt="success notification">
</p>

<p>
<img src="images/notify-warning.webp" width="49%" alt="warning notification">
<img src="images/notify-error.webp" width="49%" alt="error notification">
</p>

<p>
<img src="images/notify-actions.webp" width="49%" alt="actions notification">
<img src="images/notify-loading.webp" width="49%" alt="loading notification">
</p>

```lua
Library:Notify({ Title = "Saved", Content = "Config saved.", Type = "success", Duration = 3 })
Library:Info("Title", "Text", 3)
Library:Success("Title", "Text", 3)
Library:Warn("Title", "Text", 3)
Library:Error("Title", "Text", 3)
```

| Option | Notes |
|---|---|
| `Type` | `info`, `success`, `warning`, `error`, `continue`, `loading` |
| `Duration` | Seconds. `0` keeps it until it is closed (`loading` does this by default) |
| `Icon` | Icon name, overrides the default one |
| `Color` | `Color3`, overrides the tone color |
| `Actions` | List of buttons, each `{ Text = "...", Callback = function() end }` |

A notification with buttons:

```lua
Library:Notify({
	Title = "Update ready", Content = "A new version is available.", Type = "continue", Duration = 8,
	Actions = {
		{ Text = "Update", Callback = function() print("updating") end },
		{ Text = "Later" },
	},
})
```

A loading notification you close yourself:

```lua
local h = Library:Notify({ Title = "Loading", Content = "Fetching data...", Type = "loading" })
task.wait(2)
h.Dismiss()
Library:Success("Loaded", "Data is ready.", 3)
```

Do Not Disturb (in Settings) hides notifications except warnings and errors.

## Dialogs

<p>
<img src="images/dialog-info.webp" width="32%" alt="info dialog">
<img src="images/dialog-question.webp" width="32%" alt="question dialog">
<img src="images/dialog-warning.webp" width="32%" alt="warning dialog">
</p>

<p>
<img src="images/dialog-danger.webp" width="32%" alt="danger dialog">
<img src="images/dialog-three-buttons.webp" width="32%" alt="three-buttons dialog">
<img src="images/dialog-input.webp" width="32%" alt="input dialog">
</p>

```lua
Library:Confirm({
	Type = "question",            -- info, success, warning, danger, question, continue
	Title = "Save changes?",
	Content = "Your settings were modified.",
	ConfirmText = "Save",
	CancelText = "Discard",
	Callback = function() print("saved") end,     -- confirm
	OnCancel = function() print("discarded") end, -- cancel
})
```

- `ShowCancel = false` gives a single button dialog.
- `Themed = true` makes the dialog use the UI accent color instead of the tone color of its type.
- A dialog with a text input passes the typed text to `Callback`:

```lua
Library:Confirm({
	Type = "question", Title = "Rename", Content = "Enter a new name.",
	Input = { Placeholder = "New name" }, ConfirmText = "Rename",
	Callback = function(name) print(name) end,
})
```

If you open several dialogs at once they are queued and shown one after another.

## Key screen

```lua
if not Library:KeySystem({
	Key = "my-key",
	Title = "My Hub",
	Subtitle = "Enter your key to continue.",
	Link = "https://example.com/key",   -- optional, adds a Get Key button that copies it
	Save = true,                        -- remember the key (default), false to ask every time
	File = "NexoKey.txt",               -- where the key is remembered
}) then
	return
end
```

It waits until the key is right and returns `true`, or `false` if the user closes it. The check is on the client, so the key can be read from the script. Use it as a gate for casual use only.

## Configs

All controls that have a `Flag` can be saved and loaded. Needs an executor with file functions.

```lua
Library:SaveConfig("default")
Library:LoadConfig("default")
Library:ListConfigs()
local text = Library:ExportConfig()   -- string you can share
Library:ImportConfig(text)
Library:ResetAll()                    -- put every control back to its default
Window:LoadAutoConfig()               -- load the config the user marked as auto load
```

The Settings page has buttons for all of this.

## Window and library calls

```lua
Window:Toggle(true)          -- show, false hides
Window:SelectTab(Tab)
Window:SetSize(700, 420)
Window:SetMinimized(true)
Window:SetMaximized(true)
Window:Destroy()             -- same as Library:Unload()

Library:SetTheme("Aurora")
Library:SetAccent(Color3.fromRGB(120, 80, 255))
Library:SetFont("Gotham")
Library:SetTransparency(0.1)
Library:Copy("text")
Library:Unload()
```

Window options (`CreateWindow`): `Name`, `Title`, `Subtitle`, `Version`, `ConfigFolder`, `ToggleKey`, `Discord`, `Profile`, `ToggleButton`. See the README for what each does and how to turn parts off.
