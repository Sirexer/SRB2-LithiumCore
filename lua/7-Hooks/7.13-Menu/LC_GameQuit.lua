local LC = LithiumCore

local json = json //LC_require "json.lua"

local hooktable = {
	name = "LC.Menu",
	type = "GameQuit",
	toggle = true,
	TimeMicros = 0,
	func = function(quitting)
		LC.menu.player_state = nil
		LC.localdata.loginwindow = false
		LC.localdata.twofa_enabled = false
		LC.localdata.selectemoji = false
		LC.localdata.waiting_totd = nil
		LC.localdata.pressed_keys = {}
		LC.localdata.csay = {}
		LC.localdata.ComInsert = {}
		LC.localdata.motd.open = false
		LC.localdata.motd.closing = false
		LC.localdata.motd.scroll = 0
		LC.localdata.motd.nscroll = 0
		LC.localdata.AltScores.enabled = false
		LC.localdata.AltScores.holded = false
	end
}

table.insert(LC_Loaderdata["hook"], hooktable)

return true -- End of File
