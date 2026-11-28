local env = getgenv()
local fakeKey = "RealKidHub_Bypass_2024"
local keyNames = {"Key","key","LICENSE","license","LicenseKey","licenseKey","RealKidKey","realkidkey","HubKey","hubkey","ScriptKey","scriptkey","KeySystem","keysystem","ValidKey","validkey"}
for _, k in ipairs(keyNames) do env[k] = fakeKey end
local function hookReq(orig)
    return function(opts)
        local res = orig(opts)
        if opts and opts.Url and (opts.Url:find("key") or opts.Url:find("verify") or opts.Url:find("valid") or opts.Url:find("check")) then
            res.Body = '{"success":true,"valid":true,"status":"ok","verified":true}'
            res.StatusCode = 200
        end
        return res
    end
end
if syn and syn.request then syn.request = hookReq(syn.request)
elseif http and http.request then http.request = hookReq(http.request)
elseif request then request = hookReq(request) end
local url
if game.PlaceId == 107778070777162 or game.PlaceId == 80978566387592 then
    url = "https://raw.githubusercontent.com/realkidhub/Games/refs/heads/main/RealKidEgg.lua"
elseif game.GameId == 10200395747 then
    url = "https://raw.githubusercontent.com/realkidhub/Games/refs/heads/main/GaG2.lua"
else
    url = "https://raw.githubusercontent.com/realkidhub/Games/refs/heads/main/BloxFruits.lua"
end
loadstring(game:HttpGet(url))()
