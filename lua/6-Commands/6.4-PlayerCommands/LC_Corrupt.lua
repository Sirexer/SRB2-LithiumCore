local LC = LithiumCore
local RNG = RNG

local rc = FU/16

COM_AddCommand("LC_corrupt", function(player, arg)
	//if player == server then return end
	if player != consoleplayer then return end
	
	for side in sides.iterate do
		
		if side.toptexture != "-" and side.toptexture != ""
		and side.toptexture and RNG.RandomChance(rc)
			side.toptexture = R_TextureNumForName("SMISSTXE")
		end
		
		if side.midtexture != "-" and side.midtexture != ""
		and side.midtexture and RNG.RandomChance(rc)
			side.midtexture = R_TextureNumForName("SMISSTXE")
		end
		
		if side.bottomtexture != "-" and side.bottomtexture != ""
		and side.bottomtexture and RNG.RandomChance(rc)
			side.bottomtexture = R_TextureNumForName("SMISSTXE")
		end
		
	end
	
	for sector in sectors.iterate do
		if sector.floorpic != "-" and sector.floorpic != "" //and sector.floorpic != "F_SKY1"
		and sector.floorpic and RNG.RandomChance(rc)
			sector.floorpic = "SMISSTXE"
		end
		
		if sector.ceilingpic != "-" and sector.ceilingpic != "" //and sector.ceilingpic != "F_SKY1"
		and sector.ceilingpic and RNG.RandomChance(rc)
			sector.ceilingpic = "SMISSTXE"
		end
	end
	
	for mo in mobjs.iterate() do
		if mo and mo.valid and RNG.RandomChance(rc)
			mo.state = S_UNKNOWN
		end
	end
	
end, COM_LOCAL)

return true
