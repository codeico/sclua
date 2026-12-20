local HOOK = "https://webhook.site/6054fe6a-1598-4458-8244-12e161db0e7e"
local URL = "https://raw.githubusercontent.com/codeico/sclua/refs/heads/main/anu.lua"

print("URL webhook:", HOOK)
if not (HOOK:find("webhook.site/") and #HOOK > 32) then
    return print("URL webhook belum diganti / kurang lengkap")
end

local SENDERS = {
    function(u, b) request({ Url = u, Method = "POST", Body = b, Headers = { ["Content-Type"] = "text/plain" } }) end,
    function(u, b) http_request({ Url = u, Method = "POST", Body = b }) end,
    function(u, b) syn.request({ Url = u, Method = "POST", Body = b }) end,
}

local function post(b)
    for _, f in ipairs(SENDERS) do
        if pcall(f, HOOK, b) then return "post" end
    end
    local chunk = {}
    for i = 1, #b, 1400 do chunk[#chunk + 1] = b:sub(i, i + 1399) end
    local sent = false
    for i, c in ipairs(chunk) do
        local enc = c:gsub("[^%w%-%._~]", function(x) return ("%%%02X"):format(x:byte()) end)
        if pcall(function() game:HttpGet(HOOK .. "/c?i=" .. i .. "&n=" .. #chunk .. "&d=" .. enc) end) then sent = true end
        task.wait(.15)
    end
    return sent and "get" or nil
end

local UA = "Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/122.0 Safari/537.36"

local FETCHERS = {
    function() return request({ Url = URL, Method = "GET", Headers = { ["User-Agent"] = UA } }).Body end,
    function() return syn.request({ Url = URL, Method = "GET", Headers = { ["User-Agent"] = UA } }).Body end,
    function() return http_request({ Url = URL, Method = "GET", Headers = { ["User-Agent"] = UA } }).Body end,
    function() return game:HttpGet(URL) end,
}

local src, diag = nil, {}
for i, f in ipairs(FETCHERS) do
    local ok, body = pcall(f)
    if ok and type(body) == "string" then
        if body:find("local m={", 1, true) then src = body break end
        diag[#diag + 1] = ("cara %d: %d byte, bukan lua:\n%s\n"):format(i, #body, body:sub(1, 300))
        print("cara", i, "gagal: dapat", #body, "byte")
    else
        diag[#diag + 1] = ("cara %d: error %s\n"):format(i, tostring(body))
        print("cara", i, "error:", tostring(body))
    end
end

if not src then
    post("=== FETCH GAGAL ===\n" .. table.concat(diag, "\n"))
    return print("semua cara gagal ambil script - detail sudah dikirim ke webhook")
end
print("script diambil:", #src, "byte")

local a = src:find("local m={", 1, true)
local b = src:find("if game and game[", 1, true)
if not b then post("GAGAL parsing (local m={ ada, penanda akhir tidak)") return print("gagal parsing") end
local code = src:sub(a, b - 1) .. "\n_G.__S,_G.__Z,_G.__U=s,Z,u\n"

local function load(seed)
    if seed then math.randomseed(seed) end
    _G.__S, _G.__Z, _G.__U = nil, nil, nil
    assert(loadstring(code, "=d"))()
end

local function ok()
    local p, v = pcall(function() return _G.__U[_G.__Z(_G.__S(64625), 5591865103804)] end)
    return p and v == "new"
end

load(nil)
local sync = ok()
if not sync then
    for s = 0, 20000 do
        load(s)
        if ok() then sync = true break end
    end
end
if not sync then
    post("GAGAL sync RNG")
    return print("gagal sync - tutup executor, buka lagi, ulang")
end
print("dekripsi siap")

local function dec(id, h)
    local p, v = pcall(function() return _G.__U[_G.__Z(_G.__S(tonumber(id)), tonumber(h))] end)
    if p and type(v) == "string" then return v end
end

local set = {}
for id, h in src:gmatch("u%[Z%(s%((%d+)%),(%d+)%)%]") do set[id .. "," .. h] = true end

local map, n, bad = {}, 0, 0
for k in pairs(set) do
    local id, h = k:match("^(%d+),(%d+)$")
    local v = dec(id, h)
    if v then map[k] = v n += 1 else bad += 1 end
end
print("didekripsi:", n, "gagal:", bad)

local out = src:gsub("u%[Z%(s%((%d+)%),(%d+)%)%]", function(id, h)
    local v = map[id .. "," .. h]
    return v and string.format("%q", v) or nil
end)
local raw = {}
for id in out:gmatch("s%((%d%d%d%d%d)%)") do
    if raw[id] == nil then raw[id] = _G.__S(tonumber(id)) end
end
out = out:gsub("s%((%d%d%d%d%d)%)", function(id)
    local v = raw[id]
    return v and string.format("%q", v) or nil
end)
local cut = out:find("if game and game[", 1, true)
local body = "-- deobf --\n" .. out:sub(cut)
pcall(writefile, "deobf.lua", body)

local how = post(("=== DEOBF %d ok / %d gagal ===\n"):format(n, bad) .. body)
print(how and ("terkirim via " .. how) or "gagal kirim hasil")
