-- Ctrl+N focuses the app; macOS switches to its fullscreen space.
local apps = { "Mattermost", "Brave Browser", "Firefox", "WezTerm" }
for i, app in ipairs(apps) do
  hs.hotkey.bind({ "ctrl" }, tostring(i), function() hs.application.launchOrFocus(app) end)
end

-- Ctrl+6 Rex
hs.hotkey.bind({ "ctrl" }, "6", function() hs.application.launchOrFocus("Rex") end)

-- Go to the Nth space on the main display, in the same order Mission Control shows them
-- local function gotoSpace(n)
--   local ids = hs.spaces.spacesForScreen(hs.screen.primaryScreen())
--   if ids and ids[n] then hs.spaces.gotoSpace(ids[n]) end
-- end
--
-- hs.hotkey.bind({ "ctrl" }, "5", function() gotoSpace(5) end)
