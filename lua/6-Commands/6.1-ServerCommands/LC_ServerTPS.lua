local LC = LithiumCore

COM_AddCommand("@LC_serverTPS", function(player, tps)
	if player ~= server then return end
	
	local n = tonumber(tps)
	if n == nil then return end
	LC.serverdata.tps = n
	
end, COM_ADMIN)