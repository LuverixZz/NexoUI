-- NexoUI example: every component in one tester window.
-- Run this file in your executor. It loads the library from GitHub first.
-- Library source: https://github.com/LuverixZz/NexoUI

local Library = loadstring(game:HttpGet("https://raw.githubusercontent.com/LuverixZz/NexoUI/refs/heads/main/NexoUI.lua"))()

local function RunDemo()

if not Library:KeySystem({ Key = "123", Title = "Nexo Key", Subtitle = "Enter your key to continue." }) then return end

local Window = Library:CreateWindow({
	Name = "Nexo",
	Title = "NexoUI Tester",
	Subtitle = "Component playground",
	Version = "v1.0",
	ConfigFolder = "NexoTester",
	ToggleKey = Enum.KeyCode.J,
	Discord = "discord.gg/yourinvite",   -- set to false to remove the Discord button and card
	-- Profile = false,                  -- hide the player card in the sidebar
	-- ToggleButton = false,             -- remove the bar at the top
	Style = "Neon",                      -- glowing outline and green glass background, remove for the normal look
})

local function stamp() return os.date("%H:%M:%S") end

Window:CreateDashboard({
	Name = "Home", Icon = "home", Group = "TESTER",
	Discord = "discord.gg/yourinvite",
})
local Overview = Window:AddTab({
	Name = "Overview", Icon = "info", Group = "TESTER",
	Description = "Playground for testing every NexoUI component.",
})
local about = Overview:AddSection({ Name = "About", Icon = "info", Side = "Left" })
about:AddLabel({ Title = "NexoUI Tester", Text = "Pick a tab in the sidebar to test switches, sliders, inputs, dropdowns, keybinds, buttons, layout, checkboxes, radios, chips, steppers, progress bars, color pickers and the live console." })
about:AddButton({ Name = "Test Notification", Icon = "bell", Style = "Primary", Callback = function()
	Library:Notify({ Title = "Tester", Content = "Notification shown at " .. stamp(), Icon = "info" })
end })

local mon = Overview:AddSection({ Name = "Flag Monitor", Icon = "eye", Side = "Right" })
local monLabel = mon:AddLabel({ Title = "Flags", Text = "Press Refresh to see the value of every flag." })
mon:AddButton({ Name = "Refresh Flags", Icon = "refresh", Callback = function()
	local keys = {}
	for k in pairs(Library.Flags) do keys[#keys + 1] = k end
	table.sort(keys)
	local lines = {}
	for i, k in ipairs(keys) do
		if i > 14 then
			lines[#lines + 1] = "... +" .. (#keys - 14) .. " more"
			break
		end
		lines[#lines + 1] = k .. " = " .. tostring(Library.Flags[k])
	end
	monLabel:Set("Flags (" .. #keys .. ")", #lines > 0 and table.concat(lines, "\n") or "No flags yet.")
end })

local Switches = Window:AddTab({
	Name = "Switch", Icon = "toggle", Group = "TESTER",
	Description = "Switch test: large tap area, instant response, no flicker.",
})
local sb = Switches:AddSection({ Name = "Basic Switch", Icon = "toggle", Side = "Left" })
sb:AddToggle({ Name = "Switch Off (default)", Icon = "toggle", Default = false, Flag = "T_Off" })
sb:AddToggle({ Name = "Switch On (default)", Icon = "check", Default = true, Flag = "T_On" })
sb:AddToggle({ Name = "Switch + Notification", Icon = "info", Flag = "T_Notify", Callback = function(v)
	Library:Notify({ Title = "Switch", Content = v and "Enabled" or "Disabled", Duration = 2 })
end })
sb:AddToggle({ Name = "Switch + Options", Icon = "settings", Default = false, Flag = "T_Gear", Options = function(g)
	g:AddSlider({ Name = "Strength", Icon = "gauge", Min = 0, Max = 100, Increment = 1, Default = 50, Flag = "T_GearStrength" })
	g:AddToggle({ Name = "Smooth", Icon = "wand", Default = true, Flag = "T_GearSmooth" })
	g:AddKeybind({ Name = "Hotkey", Icon = "key", Flag = "T_GearKey" })
end })
sb:AddDivider("Spam Test")
local spamLabel = sb:AddLabel({ Title = "Changes: 0", Text = "Click the switch below rapidly. It must not flicker or get stuck." })
local spamCount = 0
sb:AddToggle({ Name = "Spam Click", Icon = "click", Flag = "T_Spam", Callback = function()
	spamCount += 1
	spamLabel:Set("Changes: " .. spamCount)
end })

local sm = Switches:AddSection({ Name = "Master / Child", Icon = "link", Side = "Right" })
local childFlags = { "T_Child1", "T_Child2", "T_Child3" }
local countLabel = sm:AddLabel({ Title = "Enabled: 0 / 3", Text = "The master switch turns every child on / off." })
local function recount()
	local n = 0
	for _, f in ipairs(childFlags) do
		if Library.Flags[f] then n += 1 end
	end
	countLabel:Set("Enabled: " .. n .. " / " .. #childFlags)
end
sm:AddToggle({ Name = "Master Switch", Icon = "link", Flag = "T_Master", Callback = function(v)
	for _, f in ipairs(childFlags) do
		local o = Library.Options[f]
		if o then o:Set(v, true) end
	end
	recount()
end })
for i, f in ipairs(childFlags) do
	sm:AddToggle({ Name = "Child " .. i, Icon = "check", Flag = f, Callback = recount })
end

local Sliders = Window:AddTab({
	Name = "Slider", Icon = "slider", Group = "TESTER",
	Description = "Slider test: drag, tap on the track, or type a value in the small box.",
})
local si = Sliders:AddSection({ Name = "Integer", Icon = "hash", Side = "Left" })
local lastInt = si:AddLabel({ Title = "Last value", Text = "-" })
si:AddSlider({ Name = "Walk Speed", Icon = "bolt", Min = 16, Max = 200, Default = 16, Increment = 1, Flag = "S_Walk", Callback = function(v)
	lastInt:Set(nil, "Walk Speed = " .. v)
end })
si:AddSlider({ Name = "Jump Power", Icon = "up", Min = 0, Max = 300, Default = 50, Increment = 5, Flag = "S_Jump", Suffix = " st", Callback = function(v)
	lastInt:Set(nil, "Jump Power = " .. v)
end })
si:AddSlider({ Name = "Percent", Icon = "percent", Min = 0, Max = 100, Default = 50, Increment = 1, Flag = "S_Percent", Suffix = "%" })

local sd = Sliders:AddSection({ Name = "Decimal & Range", Icon = "percent", Side = "Right" })
local lastDec = sd:AddLabel({ Title = "Last value", Text = "-" })
sd:AddSlider({ Name = "Gravity Scale", Icon = "down", Min = 0, Max = 2, Default = 1, Increment = 0.05, Flag = "S_Gravity", Suffix = "x", Callback = function(v)
	lastDec:Set(nil, "Gravity Scale = " .. v)
end })
sd:AddSlider({ Name = "Brightness", Icon = "sun", Min = 0, Max = 1, Default = 0.5, Increment = 0.01, Flag = "S_Bright", Callback = function(v)
	lastDec:Set(nil, "Brightness = " .. v)
end })
sd:AddSlider({ Name = "Negative", Icon = "contrast", Min = -100, Max = 100, Default = 0, Increment = 5, Flag = "S_Neg" })
sd:AddSlider({ Name = "Large Range", Icon = "hash", Min = 0, Max = 10000, Default = 2500, Increment = 50, Flag = "S_Big" })
sd:AddButton({ Name = "Reset All Sliders", Icon = "refresh", Callback = function()
	local defaults = {
		S_Walk = 16, S_Jump = 50, S_Percent = 50, S_Gravity = 1, S_Bright = 0.5, S_Neg = 0, S_Big = 2500,
	}
	for flag, v in pairs(defaults) do
		local o = Library.Options[flag]
		if o then o:Set(v, true) end
	end
	lastInt:Set(nil, "Reset")
	lastDec:Set(nil, "Reset")
end })

local Inputs = Window:AddTab({
	Name = "Input", Icon = "input", Group = "TESTER",
	Description = "Input box and keybind test.",
})
local it = Inputs:AddSection({ Name = "Input Box", Icon = "input", Side = "Left" })
local echo = it:AddLabel({ Title = "Echo", Text = "Type something, the text shows up live as you type." })
local nameBox = it:AddTextbox({ Name = "Username", Icon = "user", Placeholder = "Type a name...", Flag = "I_Name",
	OnChanged = function(v)
		echo:SetLive("Echo", v == "" and "(empty)" or ("Typing: " .. v))
	end,
	Callback = function(v)
		echo:Set("Echo", v == "" and "(empty)" or ("Username = " .. v))
	end })
it:AddTextbox({ Name = "Numbers Only", Icon = "hash", Placeholder = "0 - 100", Flag = "I_Number",
	OnChanged = function(v)
		echo:SetLive("Echo", v == "" and "(empty)" or ("Typing: " .. v))
	end,
	Callback = function(v)
	local n = tonumber(v)
	if n then
		echo:Set("Echo", "Valid number: " .. math.clamp(n, 0, 100))
	else
		echo:Set("Echo", "\"" .. v .. "\" is not a number")
		Library:Notify({ Title = "Input", Content = "Enter a valid number.", Duration = 2 })
	end
end })
it:AddTextbox({ Name = "Long Text", Icon = "edit", Placeholder = "Truncation test...", Default = "A very long piece of text to test clipping inside the input box", Flag = "I_Long" })
it:AddButton({ Name = "Clear Username", Icon = "trash", Callback = function()
	nameBox:Set("")
end })

local ik = Inputs:AddSection({ Name = "Keybind", Icon = "keyboard", Side = "Right" })
ik:AddLabel({ Title = "How to use", Text = "Tap the button, then press a keyboard key. Esc = cancel, Backspace = clear." })
ik:AddKeybind({ Name = "Action Key", Icon = "keyboard", Default = Enum.KeyCode.F, Flag = "K_Action", Callback = function(k)
	Library:Notify({ Title = "Keybind", Content = "Pressed: " .. k.Name, Duration = 2 })
end })
ik:AddKeybind({ Name = "No Default", Icon = "key", Flag = "K_None", Callback = function(k)
	Library:Notify({ Title = "Keybind", Content = "Pressed: " .. k.Name, Duration = 2 })
end, Changed = function(k)
	Library:Notify({ Title = "Keybind", Content = "Changed to: " .. (k and k.Name or "None"), Duration = 2 })
end })

local Drops = Window:AddTab({
	Name = "Dropdown", Icon = "list", Group = "TESTER", Badge = "New",
	Description = "Dropdown test: short list, long list (scroll) and dynamic list.",
})
local dr = Drops:AddSection({ Name = "Basic", Icon = "list", Side = "Left" })
local dropEcho = dr:AddLabel({ Title = "Last selection", Text = "-" })
dr:AddDropdown({ Name = "Mode", Icon = "list", Options = { "Teleport", "Drive", "Safe" }, Default = "Teleport", Flag = "D_Mode", Callback = function(v)
	dropEcho:Set(nil, "Mode = " .. tostring(v))
end })
local longList = {}
for i = 1, 14 do longList[i] = "Item " .. i end
dr:AddDropdown({ Name = "Long List", Icon = "grid", Options = longList, Placeholder = "Select an item...", Flag = "D_Long", Callback = function(v)
	dropEcho:Set(nil, "Long List = " .. tostring(v))
end })

local dd = Drops:AddSection({ Name = "Dynamic", Icon = "refresh", Side = "Right" })
local dynItems = { "Alpha", "Beta" }
local dyn = dd:AddDropdown({ Name = "Dynamic List", Icon = "refresh", Options = dynItems, Placeholder = "Empty", Flag = "D_Dyn" })
dd:AddButton({ Name = "Add Option", Icon = "plus", Callback = function()
	dynItems[#dynItems + 1] = "Option " .. (#dynItems + 1)
	dyn:Refresh(dynItems)
end })
dd:AddButton({ Name = "Reset List", Icon = "refresh", Callback = function()
	dynItems = { "Alpha", "Beta" }
	dyn:Refresh(dynItems)
end })

local Buttons = Window:AddTab({
	Name = "Button", Icon = "click", Group = "TESTER",
	Description = "Button and notification test.",
})
local bt = Buttons:AddSection({ Name = "Buttons", Icon = "click", Side = "Left" })
bt:AddButton({ Name = "Primary Button", Style = "Primary", Icon = "crown", Callback = function()
	Library:Notify({ Title = "Button", Content = "Primary clicked", Duration = 2 })
end })
bt:AddButton({ Name = "Normal Button", Icon = "link", Callback = function()
	Library:Notify({ Title = "Button", Content = "Normal clicked", Duration = 2 })
end })
bt:AddButton({ Name = "No Icon", Callback = function()
	Library:Notify({ Title = "Button", Content = "No-icon button clicked", Duration = 2 })
end })
local clicks = 0
local counterBtn
counterBtn = bt:AddButton({ Name = "Clicked: 0", Icon = "plus", Callback = function()
	clicks += 1
	counterBtn:SetText("Clicked: " .. clicks)
end })

local nt = Buttons:AddSection({ Name = "Notifications", Icon = "info", Side = "Right" })
nt:AddButton({ Name = "Short Notification", Icon = "bell", Callback = function()
	Library:Notify({ Title = "Short", Content = "Hello!", Duration = 3 })
end })
nt:AddButton({ Name = "Long Notification", Icon = "clock", Callback = function()
	Library:Notify({
		Title = "Long Notification",
		Content = "This is a fairly long piece of text used to check that the notification height adapts to its content and nothing gets cut off at the bottom.",
		Duration = 6,
	})
end })
nt:AddButton({ Name = "Info Notification", Icon = "info", ButtonText = "Info", Callback = function()
	Library:Notify({ Title = "Information", Content = "Here is something you might want to know.", Type = "info", Duration = 3.5 })
end })
nt:AddButton({ Name = "Success Notification", Icon = "check", ButtonText = "Success", Callback = function()
	Library:Notify({ Title = "Saved", Content = "Your config was saved successfully.", Type = "success", Duration = 3.5 })
end })
nt:AddButton({ Name = "Warning Notification", Icon = "warning", ButtonText = "Warning", Callback = function()
	Library:Notify({ Title = "Heads up", Content = "This action may take a while.", Type = "warning", Duration = 3.5 })
end })
nt:AddButton({ Name = "Error Notification", Icon = "close", ButtonText = "Error", Callback = function()
	Library:Notify({ Title = "Failed", Content = "Could not reach the server.", Type = "error", Duration = 3.5 })
end })
nt:AddButton({ Name = "Continue Notification", Icon = "play", ButtonText = "Continue", Callback = function()
	Library:Notify({
		Title = "Update ready", Content = "A new version is available.", Type = "continue", Duration = 8,
		Actions = {
			{ Text = "Continue", Callback = function() Library:Success("Updating", "Starting the update...") end },
			{ Text = "Later" },
		},
	})
end })
nt:AddButton({ Name = "Loading Notification", Icon = "refresh", ButtonText = "Loading", Callback = function()
	local h = Library:Notify({ Title = "Loading", Content = "Fetching data...", Type = "loading" })
	task.delay(2.5, function()
		h.Dismiss()
		Library:Notify({ Title = "Loaded", Content = "Data is ready.", Type = "success", Duration = 3 })
	end)
end })
nt:AddButton({ Name = "Spam 3 Notifications", Icon = "bell", Callback = function()
	for i = 1, 3 do
		task.delay((i - 1) * 0.25, function()
			Library:Notify({ Title = "Notification " .. i, Content = "Sent at " .. stamp(), Duration = 3 })
		end)
	end
end })

local dg = Buttons:AddSection({ Name = "Dialogs", Icon = "shield", Side = "Right" })
dg:AddButton({ Name = "Info Dialog", Icon = "info", ButtonText = "Open", Callback = function()
	Library:Confirm({ Type = "info", Title = "Information", Content = "Just a heads up before you continue.", ConfirmText = "Got it", ShowCancel = false })
end })
dg:AddButton({ Name = "Question Dialog", Icon = "chat", ButtonText = "Open", Callback = function()
	Library:Confirm({
		Type = "question", Title = "Save changes?", Content = "Your settings have been modified.", ConfirmText = "Save", CancelText = "Discard",
		Callback = function() Library:Success("Saved", "Settings were saved.", 2.5) end,
		OnCancel = function() Library:Warn("Discarded", "Changes were thrown away.", 2.5) end,
	})
end })
dg:AddButton({ Name = "Success Dialog", Icon = "check", ButtonText = "Open", Callback = function()
	Library:Confirm({ Type = "success", Title = "All done", Content = "The process finished without errors.", ConfirmText = "Great", ShowCancel = false })
end })
dg:AddButton({ Name = "Warning Dialog", Icon = "warning", ButtonText = "Open", Callback = function()
	Library:Confirm({ Type = "warning", Title = "Unsaved changes", Content = "Leaving now will skip the pending changes.", ConfirmText = "Leave", CancelText = "Stay" })
end })
dg:AddButton({ Name = "Danger Dialog", Icon = "trash", ButtonText = "Open", Callback = function()
	Library:Confirm({
		Type = "danger", Title = "Delete config?", Content = "This cannot be undone.", ConfirmText = "Delete", CancelText = "Cancel",
		Callback = function() Library:Error("Deleted", "The config was removed.", 2.5) end,
	})
end })
dg:AddButton({ Name = "Three Button Dialog", Icon = "play", ButtonText = "Open", Callback = function()
	Library:Confirm({
		Type = "continue", Title = "Continue setup?", Content = "Pick how you want to proceed.",
		Buttons = {
			{ Text = "Later", Style = "ghost", Cancel = true },
			{ Text = "Skip", Style = "secondary" },
			{ Text = "Continue", Style = "primary" },
		},
	})
end })
dg:AddButton({ Name = "Input Dialog", Icon = "edit", ButtonText = "Open", Callback = function()
	Library:Confirm({
		Type = "question", Title = "Rename", Content = "Enter a new name.", Input = { Placeholder = "New name" }, ConfirmText = "Rename",
		Callback = function(name) Library:Success("Renamed", tostring(name or ""), 2.5) end,
	})
end })

local Layout = Window:AddTab({ Name = "Layout", Icon = "grid", Group = "TESTER", NoPage = true })

local colTab = Layout:AddSubTab({ Name = "Columns", Icon = "columns", Description = "Two columns side by side." })
local cl = colTab:AddSection({ Name = "Left Column", Icon = "columns", Side = "Left" })
cl:AddLabel({ Title = "Left", Text = "This section is in the left column." })
cl:AddToggle({ Name = "Left Toggle", Icon = "toggle", Flag = "L_Left" })
local cr = colTab:AddSection({ Name = "Right Column", Icon = "columns", Side = "Right" })
cr:AddLabel({ Title = "Right", Text = "This section is in the right column." })
cr:AddToggle({ Name = "Right Toggle", Icon = "toggle", Flag = "L_Right" })

local scrollTab = Layout:AddSubTab({ Name = "Scroll", Icon = "down", Description = "Test a long page with many elements." })
local ls = scrollTab:AddSection({ Name = "Many Elements", Icon = "list" })
for i = 1, 14 do
	ls:AddToggle({ Name = "Toggle #" .. i, Icon = "hash", Flag = "L_Many" .. i })
end
ls:AddSlider({ Name = "Bottom Slider", Icon = "slider", Min = 0, Max = 100, Default = 40, Flag = "L_Bottom" })

local colpTab = Layout:AddSubTab({ Name = "Collapse", Icon = "list", Description = "Collapsible sections." })
local c1 = colpTab:AddSection({ Name = "Open (tap the header)", Icon = "chevron" })
c1:AddToggle({ Name = "Content A", Icon = "check", Flag = "L_A" })
c1:AddToggle({ Name = "Content B", Icon = "check", Flag = "L_B" })
local c2 = colpTab:AddSection({ Name = "Collapsed at start", Icon = "chevron", Collapsed = true })
c2:AddToggle({ Name = "Content C", Icon = "check", Flag = "L_C" })
c2:AddSlider({ Name = "Content D", Icon = "slider", Min = 0, Max = 10, Default = 5, Flag = "L_D" })

do
	local function fmt(v)
		local t = typeof(v)
		if t == "Color3" then return "#" .. v:ToHex():upper() end
		if t == "EnumItem" then return v.Name end
		if t == "table" then
			local parts = {}
			for _, x in ipairs(v) do parts[#parts + 1] = tostring(x) end
			return "{" .. table.concat(parts, ", ") .. "}"
		end
		return tostring(v)
	end

	local Choice = Window:AddTab({
		Name = "Choice", Icon = "check", Group = "TESTER",
		Description = "Checkbox, radio, segmented control and multi select chips.",
	})

	local ck = Choice:AddSection({ Name = "Checkbox", Icon = "check", Side = "Left" })
	ck:AddCheckbox({ Name = "Option A", Icon = "check", Flag = "C_A" })
	ck:AddCheckbox({ Name = "Option B", Icon = "check", Default = true, Flag = "C_B" })
	ck:AddCheckbox({ Name = "With Notification", Icon = "info", Flag = "C_Notify", Callback = function(v)
		Library:Notify({ Title = "Checkbox", Content = v and "Checked" or "Unchecked", Duration = 2, Icon = "check" })
	end })
	ck:AddDivider("Select All")
	local groupFlags = { "C_G1", "C_G2", "C_G3" }
	local groupInfo = ck:AddLabel({ Title = "Checked: 0 / 3", Text = "The first checkbox controls the other three." })
	local function regroup()
		local n = 0
		for _, f in ipairs(groupFlags) do
			if Library.Flags[f] then n += 1 end
		end
		groupInfo:Set("Checked: " .. n .. " / " .. #groupFlags)
	end
	ck:AddCheckbox({ Name = "Select All", Icon = "list", Flag = "C_Master", Callback = function(v)
		for i, f in ipairs(groupFlags) do
			task.delay((i - 1) * 0.07, function()
				local ob = Library.Options[f]
				if ob then ob:Set(v, true) end
				if i == #groupFlags then regroup() end
			end)
		end
	end })
	for i, f in ipairs(groupFlags) do
		ck:AddCheckbox({ Name = "Item " .. i, Icon = "hash", Flag = f, Callback = regroup })
	end

	local ch = Choice:AddSection({ Name = "Chips", Icon = "hash", Side = "Left" })
	local chipInfo = ch:AddLabel({ Title = "Selected", Text = "Coins, Gems" })
	ch:AddChips({
		Name = "Collect Targets", Icon = "grid", Options = { "Coins", "Gems", "Chests", "Quests", "Pets", "Keys", "Eggs" },
		Default = { "Coins", "Gems" }, Flag = "CH_Targets", Callback = function(list)
			chipInfo:Set(nil, #list > 0 and table.concat(list, ", ") or "Nothing selected")
		end,
	})

	local rd = Choice:AddSection({ Name = "Radio and Segmented", Icon = "list", Side = "Right" })
	local choiceInfo = rd:AddLabel({ Title = "Last change", Text = "-" })
	rd:AddRadio({
		Name = "Target Part", Icon = "user", Options = { "Head", "Torso", "Legs", "Random" }, Default = "Head", Flag = "R_Part",
		Callback = function(v) choiceInfo:Set(nil, "Target Part = " .. tostring(v)) end,
	})
	rd:AddRadio({
		Name = "Sort By", Icon = "list", Options = { "Name", "Level", "Rarity" }, Flag = "R_Sort",
		Callback = function(v) choiceInfo:Set(nil, "Sort By = " .. tostring(v)) end,
	})
	rd:AddSegmented({
		Name = "Speed Mode", Icon = "bolt", Options = { "Slow", "Normal", "Fast" }, Default = "Normal", Flag = "G_Speed",
		Callback = function(v) choiceInfo:Set(nil, "Speed Mode = " .. tostring(v)) end,
	})
	rd:AddSegmented({
		Name = "Time Of Day", Icon = "sun", Options = { "Dawn", "Day", "Dusk", "Night" }, Default = "Day", Flag = "G_Time",
		Callback = function(v) choiceInfo:Set(nil, "Time Of Day = " .. tostring(v)) end,
	})

	local ValueTab = Window:AddTab({
		Name = "Value", Icon = "percent", Group = "TESTER",
		Description = "Stepper with press and hold, progress bar and color picker.",
	})

	local sp = ValueTab:AddSection({ Name = "Stepper", Icon = "plus", Side = "Left" })
	local stepInfo = sp:AddLabel({ Title = "Last change", Text = "Press and hold + or - to repeat faster." })
	sp:AddStepper({ Name = "Quantity", Icon = "hash", Min = 0, Max = 20, Step = 1, Default = 5, Flag = "V_Qty", Callback = function(v)
		stepInfo:Set(nil, "Quantity = " .. v)
	end })
	sp:AddStepper({ Name = "Delay", Icon = "clock", Min = 0, Max = 2, Step = 0.1, Default = 0.5, Suffix = "s", Flag = "V_Delay", Callback = function(v)
		stepInfo:Set(nil, "Delay = " .. v .. "s")
	end })
	sp:AddStepper({ Name = "Power", Icon = "bolt", Min = 0, Max = 500, Step = 25, Default = 100, Flag = "V_Power", Callback = function(v)
		stepInfo:Set(nil, "Power = " .. v)
	end })

	local pg = ValueTab:AddSection({ Name = "Progress", Icon = "pulse", Side = "Right" })
	local prog = pg:AddProgress({ Name = "Download", Icon = "down", Default = 0, OnComplete = function()
		Library:Notify({ Title = "Progress", Content = "Download complete.", Duration = 2.5, Icon = "check" })
	end })
	local runId = 0
	local function runProgress()
		runId += 1
		local my = runId
		prog:Set(0, true)
		task.spawn(function()
			local val = 0
			task.wait(0.25)
			while val < 100 and runId == my do
				val = math.min(100, val + math.random(3, 12))
				prog:Set(val)
				task.wait(0.22)
			end
		end)
	end
	pg:AddButton({ Name = "Run Progress", Icon = "play", Style = "Primary", Callback = runProgress })
	pg:AddButton({ Name = "Reset Progress", Icon = "refresh", ButtonText = "Reset", Callback = function()
		runId += 1
		prog:Set(0)
	end })
	pg:AddDivider("Static")
	local staticBar = pg:AddProgress({ Name = "Loaded", Icon = "server", Default = 65 })
	pg:AddButton({ Name = "Random Value", Icon = "shuffle", ButtonText = "Roll", Callback = function()
		staticBar:Set(math.random(0, 100))
	end })

	local cp = ValueTab:AddSection({ Name = "Color Picker", Icon = "palette", Side = "Left" })
	local colA, colB = Color3.fromRGB(59, 130, 246), Color3.fromRGB(236, 72, 153)
	local colInfo = cp:AddLabel({ Title = "Gradient", Text = "Pick two colors and the values show here." })
	local function refreshPv()
		colInfo:Set(nil, fmt(colA) .. "  to  " .. fmt(colB))
	end
	cp:AddColorPicker({ Name = "Color A", Icon = "palette", Default = colA, Flag = "P_ColorA", Callback = function(c)
		colA = c
		refreshPv()
	end })
	cp:AddColorPicker({ Name = "Color B", Icon = "palette", Default = colB, Flag = "P_ColorB", Callback = function(c)
		colB = c
		refreshPv()
	end })
	refreshPv()

	local Console = Window:AddTab({
		Name = "Console", Icon = "chat", Group = "TESTER",
		Description = "Live event log and stress tests for every component.",
	})

	local lg = Console:AddSection({ Name = "Event Log", Icon = "chat", Side = "Left" })
	local log = lg:AddLog({ Name = "Events", Height = 160, MaxLines = 60 })
	log:Log("Console ready.", "ok")
	lg:AddToggle({ Name = "Log Flag Changes", Icon = "eye", Default = true, Flag = "X_LogFlags" })
	lg:AddButton({ Name = "Log Info", Icon = "info", ButtonText = "Add", Callback = function()
		log:Log("Information message at " .. stamp(), "info")
	end })
	lg:AddButton({ Name = "Log Success", Icon = "check", ButtonText = "Add", Callback = function()
		log:Log("Operation completed at " .. stamp(), "ok")
	end })
	lg:AddButton({ Name = "Log Warning", Icon = "warning", ButtonText = "Add", Callback = function()
		log:Log("Something looks unusual at " .. stamp(), "warn")
	end })
	lg:AddButton({ Name = "Log Error", Icon = "close", ButtonText = "Add", Callback = function()
		log:Log("Something failed at " .. stamp(), "err")
	end })
	lg:AddButton({ Name = "Spam 10 Logs", Icon = "plus", ButtonText = "Spam", Callback = function()
		local kinds = { "info", "ok", "warn", "err" }
		for i = 1, 10 do
			task.delay((i - 1) * 0.08, function()
				log:Log("Spam line " .. i, kinds[(i - 1) % #kinds + 1])
			end)
		end
	end })
	lg:AddButton({ Name = "Clear Log", Icon = "trash", ButtonText = "Clear", Callback = function() log:Clear() end })

	local lastLog = {}
	Library.OnFlagChanged = function(flag, value)
		if not Library.Flags.X_LogFlags or flag == "X_LogFlags" then return end
		local now = os.clock()
		if lastLog[flag] and now - lastLog[flag] < 0.12 then return end
		lastLog[flag] = now
		log:Log(flag .. " = " .. fmt(value), "info")
	end

	local stt = Console:AddSection({ Name = "Stress Tests", Icon = "bolt", Side = "Left" })

	local function skip(flag)
		return flag:find("^UI_") ~= nil or flag:find("^X_") ~= nil
	end

	stt:AddButton({ Name = "Randomize All Flags", Icon = "shuffle", ButtonText = "Run", Callback = function()
		local n = 0
		for flag, ob in pairs(Library.Options) do
			if not skip(flag) then
				local t = ob.Type
				if t == "Toggle" or t == "Checkbox" then
					ob:Set(math.random() < 0.5)
					n += 1
				elseif t == "Slider" or t == "Stepper" then
					ob:Set(ob.Min + math.random() * (ob.Max - ob.Min))
					n += 1
				elseif (t == "Dropdown" or t == "Radio" or t == "Segmented") and #ob.Options > 0 then
					ob:Set(ob.Options[math.random(#ob.Options)])
					n += 1
				elseif t == "Chips" then
					local pick = {}
					for _, name in ipairs(ob.Options) do
						if math.random() < 0.5 then pick[#pick + 1] = name end
					end
					ob:Set(pick)
					n += 1
				elseif t == "Color" then
					ob:Set(Color3.fromHSV(math.random(), 0.65 + math.random() * 0.35, 0.8 + math.random() * 0.2))
					n += 1
				end
			end
		end
		log:Log("Randomized " .. n .. " flags.", "ok")
	end })

	local allState = false
	stt:AddButton({ Name = "Toggle All Switches", Icon = "toggle", ButtonText = "Flip", Callback = function()
		allState = not allState
		local i = 0
		for flag, ob in pairs(Library.Options) do
			if not skip(flag) and (ob.Type == "Toggle" or ob.Type == "Checkbox") then
				i += 1
				task.delay(i * 0.03, function() ob:Set(allState, true) end)
			end
		end
		log:Log("All switches set to " .. tostring(allState) .. " (" .. i .. ").", "info")
	end })

	local cycling = false
	stt:AddButton({ Name = "Cycle Themes", Icon = "palette", ButtonText = "Play", Callback = function()
		if cycling then return end
		cycling = true
		local start = Library.ThemeName
		task.spawn(function()
			for _, name in ipairs(Library.ThemeList) do
				Library:SetTheme(name)
				local th = Library.Options.UI_Theme
				if th then th:Set(name, true) end
				log:Log("Theme: " .. name, "info")
				task.wait(0.9)
			end
			Library:SetTheme(start)
			local th = Library.Options.UI_Theme
			if th then th:Set(start, true) end
			cycling = false
		end)
	end })

	stt:AddButton({ Name = "Notification Flood", Icon = "bell", ButtonText = "Send", Callback = function()
		for i = 1, 6 do
			task.delay((i - 1) * 0.15, function()
				Library:Notify({ Title = "Flood " .. i, Content = "Queue test at " .. stamp(), Duration = 3, Icon = "info" })
			end)
		end
	end })

	stt:AddButton({ Name = "Confirm Dialog", Icon = "shield", ButtonText = "Open", Callback = function()
		Library:Confirm({
			Title = "Test Dialog", Content = "Pick an option to see the result in the log.", ConfirmText = "Confirm", CancelText = "Cancel", Icon = "shield",
			Callback = function() log:Log("Dialog confirmed.", "ok") end,
			OnCancel = function() log:Log("Dialog cancelled.", "warn") end,
		})
	end })

	local touring = false
	stt:AddButton({ Name = "Tour All Tabs", Icon = "compass", Style = "Primary", Callback = function()
		if touring then return end
		touring = true
		task.spawn(function()
			for _, t in ipairs(Window.Tabs) do
				if t.Page then
					if t.ParentTab and not t.ParentTab.Expanded then Library._toggleSub(t.ParentTab) end
					Window:SelectTab(t)
					task.wait(1.1)
				end
			end
			Window:SelectTab(Console)
			log:Log("Tour finished.", "ok")
			touring = false
		end)
	end })
end

Window:CreateSettingsTab({ Group = "ACCOUNT" })

Window:LoadAutoConfig()
Library:Notify({ Title = "NexoUI Tester", Content = "Ready. Press J or the bar at the top to open/close.", Duration = 5, Icon = "crown" })
end

local okDemo, errDemo = pcall(RunDemo)
if not okDemo then warn("[NexoUI] demo error: " .. tostring(errDemo)) end

