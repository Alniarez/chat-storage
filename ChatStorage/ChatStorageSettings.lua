local ADDON_NAME = ...
local addon = {}

-- Helpers ------------------------------
local function IsLogging()
	if LoggingChat then
		return LoggingChat()
	end
	return false
end

local function SetLogging(state)
	if LoggingChat then
		LoggingChat(state)
	end
end

local function InitializeSettings()
	local options = ChatStorageDB.options
	if options.chatLoggingEnabled == nil then
		options.chatLoggingEnabled = true
	end
	if options.enableOnLogin == nil then
		options.enableOnLogin = true
	end

	-- drawn on its own frame (canvas): addon options on Blizzard's settings rows get its Discord settings blocked
	local page = AlnUI:CreateSettingsPage({ name = "ChatStorage" })

	page:AddCheckbox({
		label   = "Log chat",
		tooltip = "Enable or disable WoW chat logging.",
		get     = function() return options.chatLoggingEnabled end,
		set     = function(value)
			options.chatLoggingEnabled = value
			SetLogging(value)
		end,
	})

	page:AddCheckbox({
		label   = "Enable on character login",
		tooltip = "If enabled, ChatStorage will automatically enable chat logging when you log in.",
		get     = function() return options.enableOnLogin end,
		set     = function(value) options.enableOnLogin = value end,
	})

	local category = page:Register()
	addon.settingsCategory = category
	ChatStorage.settingsCategory = category
end

local settingsFrame = CreateFrame("Frame")
settingsFrame:RegisterEvent("ADDON_LOADED")
settingsFrame:SetScript("OnEvent", function(_, event, addonName)
	if addonName == ADDON_NAME then
		InitializeSettings()
		settingsFrame:UnregisterEvent("ADDON_LOADED")
	end
end)