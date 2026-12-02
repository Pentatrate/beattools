utilitools.try(mod, function()
	local data = {}
	local pathes = {}
	local function recursion(t, prev, recursions, prevTable)
		prev = prev or ""
		recursions = recursions and recursions + 1 or 0
		prevTable = prevTable or {}
		if recursions > 20 then modlog(mod, "too much recursions!!!") modlog(mod, prev) return end
		local function try(k, v)
			if type(k) ~= "string" then return end
			if not ({ table = true, boolean = true, number = true, ["nil"] = true })[type(v)] then return end
			if ({
				["__index"] = true,
				class = true
			})[k] then return end

			local path = prev .. (prev == "" and "" or ".") .. k

			if ({
				playedLevelsJson = true,
				-- beattools
				beattoolsPrevAcc = true,
				CHEATlagBack = true,
				beattoolsLoadingBeats = true,
				-- replay
				replay = true,
				lastReplayState = true,
				-- level transition
				resetBgColor = true,
				-- lemontweaks
				time = true,
				progessBarStartOffset = true,
				pBarelies = true,
				pCombo = true,
				pMisses = true,
				holdingTime = true,
				holdNoteCount = true,
				addedDithers = true,
				HSVAVGtiming = true
			})[path] then return end

			if type(v) == "table" then
				if prevTable[tostring(v)] then return end -- circular table
				prevTable[tostring(v)] = true
				recursion(v, path, recursions, prevTable)
				return
			end
			table.insert(pathes, path)
			data[path] = v
		end
		for k, v in pairs(t) do
			try(k, v)
		end
	end

	utilitools.try(mod, function() recursion(cs) end)

	table.sort(pathes, function(a, b)
		if a:sub(1, #"vfx.vars") == "vfx.vars" and b:sub(1, #"vfx.vars") == "vfx.vars" then
			return tonumber(a:sub(#"vfx.vars" + 1)) < tonumber(b:sub(#"vfx.vars" + 1))
		end
		return a < b
	end)

	local jsonText = "{\n\t\"missing\": { \n"
	for _, path in ipairs(pathes) do
		local v = data[path]
		local v2 = beattools.easeList.unsorted.all[path]
		if v ~= v2 then
			jsonText = jsonText .. "\t\t\"" .. path .. "\": " .. ({ ["boolean"] = tostring(v), string = '"' .. tostring(v) .. '"', number = v, ["nil"] = "null" })[type(v)] .. ",\n"
			if v2 ~= nil then
				jsonText = jsonText .. "\t\t\"" .. path .. (type(v) ~= type(v2) and " ||||| " .. type(v) .. " was originally " .. type(v2) or "") .. " ||||| original value" .. "\": " .. ({ ["boolean"] = tostring(v2), string = '"' .. tostring(v2) .. '"', number = v2, ["nil"] = "null" })[type(v2)] .. ",\n"
			end
		end
	end
	jsonText = jsonText:sub(1, -3) .. "\n\t},\n\t\"too much\": { \n"
	for _, path in ipairs(beattools.easeList.sorted) do
		local v = beattools.easeList.unsorted.all[path]
		local v2 = data[path]
		if v ~= v2 and v ~= "nil" and v2 == nil then
			jsonText = jsonText .. "\t\t\"" .. path .. "\": " .. ({ ["boolean"] = tostring(v), string = '"' .. tostring(v) .. '"', number = v, ["nil"] = "null" })[type(v)] .. ",\n"
		end
	end
	jsonText = jsonText:sub(1, -3) .. "\n\t}\n}"

	modlog(mod, jsonText)

	if cLevel == "Custom Levels/{All}/Test 3_-_Penatwate_Test/" then
		modlog(mod, "SAVING")
		if not love.filesystem.inSaveData(cLevel) then love.filesystem.forceSaveInSource(true) end
		local success, e = love.filesystem.write(cLevel .. "test2.json", jsonText)
		if not success then modlog(mod, e) end
		love.filesystem.forceSaveInSource(false)
	end
end)