if game.GameId == 6035872082 then
    local _env = (getgenv and getgenv()) or _G
    if _env.PatchHub_Rivals_Loaded then return end

    local _cg = game:GetService("CoreGui")
    local _lp = game:GetService("Players").LocalPlayer
    local _lockContainer = (pcall(gethui) and gethui()) or _cg or (_lp and _lp:FindFirstChild("PlayerGui")) or game:GetService("RobloxReplicatedStorage")
    if _lockContainer and _lockContainer:FindFirstChild("PatchHub_Rivals_ActiveLock") then
        local _lock = _lockContainer:FindFirstChild("PatchHub_Rivals_ActiveLock")
        local _lockTime = tonumber(_lock.Value) or 0
        if os.clock() - _lockTime < 8 then
            return
        end
    end
end
local scripts = {
    [17625359962] = "https://raw.githubusercontent.com/patch-ez/patch-hub/main/rivals-patch-hub-protected.lua",
    [117398147513099] = "https://raw.githubusercontent.com/patch-ez/patch-hub/main/rivals-patch-hub-protected.lua",
    [16732694052] = "https://raw.githubusercontent.com/patch-ez/patch-hub/main/fisch-patch-hub-protected.lua",
    [131716211654599] = "https://raw.githubusercontent.com/patch-ez/patch-hub/main/fisch-patch-hub-protected.lua",
    [97927337336367] = "https://raw.githubusercontent.com/patch-ez/patch-hub/main/scrooms-patch-hub-protected.lua",
    [117020342702668] = "https://raw.githubusercontent.com/patch-ez/patch-hub/main/foresters-patch-hub-protected.lua",
    [120219252362013] = "https://raw.githubusercontent.com/patch-ez/patch-hub/main/throw-food-patch-hub-protected.lua",
    [104522435597696] = "https://raw.githubusercontent.com/patch-ez/patch-hub/main/animal-hospital-patch-hub-protected.lua",
    [6447798030] = "https://raw.githubusercontent.com/patch-ez/patch-hub/main/funky-friday-patch-hub-protected.lua",
    [106809703371658] = "https://raw.githubusercontent.com/patch-ez/patch-hub/main/project-rusher-patch-hub-protected.lua",
    [78884249003161] = "https://raw.githubusercontent.com/patch-ez/patch-hub/main/voxel-wars-patch-hub-protected.lua",
    [155615604] = "https://raw.githubusercontent.com/patch-ez/patch-hub/main/prison-life-patch-hub-protected.lua",
}

local universes = {
    [6035872082] = "https://raw.githubusercontent.com/patch-ez/patch-hub/main/rivals-patch-hub-protected.lua",
    [5750914919] = "https://raw.githubusercontent.com/patch-ez/patch-hub/main/fisch-patch-hub-protected.lua",
    [10773416193] = "https://raw.githubusercontent.com/patch-ez/patch-hub/main/voxel-wars-patch-hub-protected.lua",
    [73885730] = "https://raw.githubusercontent.com/patch-ez/patch-hub/main/prison-life-patch-hub-protected.lua",
}

local url = scripts[game.PlaceId] or universes[game.GameId]
if not url then
    warn("[Patch Hub]: Game not supported. PlaceId: " .. tostring(game.PlaceId) .. ", GameId: " .. tostring(game.GameId))
    return
end
if not game:IsLoaded() then game.Loaded:Wait() end

local fetchUrl = url
local okRef, refBody = pcall(function()
    return game:HttpGet("https://api.github.com/repos/patch-ez/patch-hub/git/ref/heads/main?t=" .. tostring(os.time()))
end)
if okRef and type(refBody) == "string" then
    local sha = refBody:match('"sha"%s*:%s*"([0-9a-f]+)"')
    if sha and #sha == 40 then
        fetchUrl = url:gsub("/main/", "/" .. sha .. "/", 1)
    end
end
local ok, source = pcall(function() return game:HttpGet(fetchUrl) end)
if not ok or type(source) ~= "string" or #source <= 100 then
    ok, source = pcall(function() return game:HttpGet(url .. "?t=" .. tostring(os.time())) end)
end
if not ok or type(source) ~= "string" or #source <= 100 then
    ok, source = pcall(function() return game:HttpGet(url) end)
end
assert(ok and type(source) == "string" and #source > 100, "Patch Hub: script download failed. Please try again.")
local run, err = loadstring(source, "PatchHub_" .. tostring(game.PlaceId))
assert(run, "Patch Hub: could not load script: " .. tostring(err))
local runOk, res = pcall(run)
if not runOk then
    error(res, 0)
end
return res
