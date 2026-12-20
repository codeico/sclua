local H = "https://webhook.site/6054fe6a-1598-4458-8244-12e161db0e7e"
local buf = {}
local function out(s) s = tostring(s) print(s) table.insert(buf, s) end
local function T(label, fn)
    local ok, r = pcall(fn)
    if ok then out("[OK] " .. label .. " -> " .. tostring(r))
    else out("[X ] " .. label .. " -> " .. tostring(r)) end
end

out("=== DIAGNOSTIK " .. os.date("%H:%M:%S") .. " ===")

T("identifyexecutor", function() return identifyexecutor and identifyexecutor() or "n/a" end)
T("request", function() return type(request) end)
T("http_request", function() return type(http_request) end)
T("syn_request", function() return type(syn_request) end)
T("writefile", function() return type(writefile) end)
T("readfile", function() return type(readfile) end)
T("isfile", function() return type(isfile) end)
T("listfiles", function() return type(listfiles) end)
T("gethwid", function() return type(gethwid) end)
T("identifyexecutor-name", function() return (identifyexecutor and identifyexecutor()) or "n/a" end)

T("HttpGet github", function()
    local s = game:HttpGet("https://raw.githubusercontent.com/codeico/sclua/refs/heads/main/colong.lua")
    return type(s) .. " len=" .. tostring(#tostring(s))
end)

T("POST webhook", function()
    local r = request({ Url = H, Method = "POST", Body = "ping " .. tostring(os.time()) })
    return "status=" .. tostring(r and r.StatusCode)
end)

T("folder SeinHub Growblox", function()
    if type(listfiles) ~= "function" then return "listfiles n/a" end
    local n = 0
    for _, f in ipairs(listfiles("")) do
        if string.find(f, "SeinHub", 1, true) then n = n + 1 out("   file: " .. f) end
    end
    return n .. " entri cocok"
end)

T("HWID", function()
    local v = gethwid and gethwid() or game:GetService("RbxAnalyticsService"):GetClientId()
    return type(v) .. " " .. tostring(v)
end)

T("Player", function()
    local p = game:GetService("Players").LocalPlayer
    return p and (p.Name .. " / " .. p.UserId) or "nil"
end)

T("POST /getkey", function()
    if type(request) ~= "function" then return "request n/a" end
    local r = request({
        Url = "https://sein.seinhub.workers.dev/getkey", Method = "POST",
        Body = '{"identifier":"diag","userId":1}',
        Headers = { ["Content-Type"] = "application/json" },
    })
    return "status=" .. tostring(r and r.StatusCode) .. " body=" .. tostring(r and r.Body):sub(1, 200)
end)

-- kirim laporan
for i = 1, #buf, 3500 do
    pcall(function()
        request({ Url = H, Method = "POST", Body = table.concat(buf, "\n", i, math.min(i + 3499, #buf)) })
    end)
    task.wait(0.5)
end
