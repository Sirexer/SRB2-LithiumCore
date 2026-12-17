local LC = LithiumCore

local cv_color = CV_FindVar("color")

local hooktable = {
	name = "LC.Skincolor",
	type = "PlayerQuit",
	toggle = true,
	TimeMicros = 0,
	func = function(player, reason)
		local node = tostring(#player)
		if node:len() == 1
			node = "0"..node
		end
		local slot_color = _G["SKINCOLOR_LCSEND"..node]
		for p in players.iterate do
			local prefcolor = SKINCOLOR_BLUE
			if p.realmo and p.realmo.valid and skins[p.realmo.skin] then
				prefcolor = skins[p.realmo.skin].prefcolor
			elseif skins[p.skin] then
				prefcolor = skins[p.skin].prefcolor
			end
			local rcs = skincolors[prefcolor] or skincolors[SKINCOLOR_BLUE]
			local changed = false
			if p.skincolor == slot_color
				p.skincolor = prefcolor
				changed = true
			end
			if p.realmo and p.realmo.valid and p.realmo.color == slot_color
				p.realmo.color = prefcolor
				changed = true
			end
			if changed and p == consoleplayer then CV_StealthSet(cv_color, rcs.name) end
		end
		skincolors[_G["SKINCOLOR_LCSEND"..node]] = {
		name = "SKINCOLOR_LCSEND"..node,
		ramp = {0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0},
		invcolor = SKINCOLOR_WHITE,
		invshade = 1,
		chatcolor = V_WHITEMAP,
		accessible = false 
		}
		LC.serverdata.skincolors["SKINCOLOR_LCSEND"..node] = {
			name = "SKINCOLOR_LCSEND"..node,
			ramp = {0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0},
			invcolor = SKINCOLOR_WHITE,
			invshade = 1,
			chatcolor = V_WHITEMAP,
			accessible = false 
		}
	end
}

table.insert(LC_Loaderdata["hook"], hooktable)

return true
