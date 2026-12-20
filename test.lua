local HOOK = "https://webhook.site/6054fe6a-1598-4458-8244-12e161db0e7e"
local UA = "Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/122.0 Safari/537.36"
local URLS = { -- [PATCH] raw dulu, jsdelivr belakangan, plus cache-buster
    "https://raw.githubusercontent.com/codeico/sclua/refs/heads/main/anu.lua?v=" .. os.time(),
    "https://cdn.jsdelivr.net/gh/codeico/sclua@main/anu.lua",
}

local function post(b)
    for _, f in ipairs({
        function(u, x) request({ Url = u, Method = "POST", Body = x, Headers = { ["Content-Type"] = "text/plain" } }) end,
        function(u, x) http_request({ Url = u, Method = "POST", Body = x }) end,
        function(u, x) syn.request({ Url = u, Method = "POST", Body = x }) end,
    }) do
        if pcall(f, HOOK, b) then return true end
    end
    local ch = {}
    for i = 1, #b, 1400 do ch[#ch + 1] = b:sub(i, i + 1399) end
    for i, c in ipairs(ch) do
        local enc = c:gsub("[^%w%-%._~]", function(x) return ("%%%02X"):format(x:byte()) end)
        pcall(function() game:HttpGet(HOOK .. "/c?i=" .. i .. "&n=" .. #ch .. "&d=" .. enc) end)
        task.wait(.12)
    end
    return true
end

-- [PATCH] validasi ketat: file harus utuh dari awal sampai akhir
local function valid(s)
    if type(s) ~= "string" or #s < 20000 then return false end
    if s:sub(1, 8) ~= "local m=" then return false end
    if not s:find("if game and game[", 1, true) then return false end
    if not s:match("%)%(%.%.%.%)%s*$") then return false end
    return true
end

local function get(url, range)
    local h = { ["User-Agent"] = UA }
    if range then h["Range"] = range end
    local ok, r = pcall(function() return request({ Url = url, Method = "GET", Headers = h }) end)
    if ok and type(r) == "table" and type(r.Body) == "string" then return r.Body end
    ok, r = pcall(function() return syn.request({ Url = url, Method = "GET", Headers = h }) end)
    if ok and type(r) == "table" and type(r.Body) == "string" then return r.Body end
    if not range then
        ok, r = pcall(function() return game:HttpGet(url) end)
        if ok and type(r) == "string" then return r end
    end
end

local function fetch(url)
    local full = get(url)
    if valid(full) then return full end -- [PATCH]
    local parts, pos = {}, 0
    for _ = 1, 20 do
        local b = get(url, ("bytes=%d-%d"):format(pos, pos + 15999))
        if not b or #b == 0 then break end
        parts[#parts + 1] = b
        pos = pos + #b
        if #b < 16000 then break end
    end
    if #parts > 1 and parts[2]:sub(1, 24) == parts[1]:sub(1, 24) then return parts[1] end
    return table.concat(parts)
end

local src, diag
for i, u in ipairs(URLS) do
    local body = fetch(u)
    if valid(body) then src = body break end
    -- [PATCH] laporkan awal file, biar kelihatan kalau kepotong
    diag = (diag or "") .. ("URL %d gagal (%s byte) awal=%q\n\n"):format(
        i, tostring(body and #body or "nil"), tostring(body and body:sub(1, 40) or "nil"))
    print("URL", i, "gagal:", body and #body or "nil")
end
if not src then post("=== FETCH GAGAL ===\n" .. tostring(diag)) return print("semua URL gagal") end
print("script diambil:", #src, "byte")

local a = src:find("local m={", 1, true)
local b = src:find("if game and game[", 1, true)
if not a or not b then -- [PATCH] a juga dicek
    post(("GAGAL parsing: %d byte, awal=%s, akhir=%s"):format(#src, src:sub(1, 60), src:sub(-60)))
    return print("gagal parsing, dapat", #src, "byte")
end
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
        if pcall(load, s) and ok() then sync = true break end -- [PATCH] seed error tidak menghentikan loop
    end
end
if not sync then post("GAGAL sync RNG") return print("gagal sync") end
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
if not cut then post("deobf: titik potong hilang") return print("titik potong hilang") end

-- [PATCH] ujung potongan menyisakan "end)(...)" milik IIFE, jadi pembukanya harus disertakan.
-- Dicoba berurutan, yang pertama berhasil di-loadstring itu yang dipakai.
local function build(pos, prefix) return "-- deobf --\n" .. (prefix or "") .. out:sub(pos) end
local cands, how = {}, {}
local w = out:sub(1, cut - 1):match(".*()%(function%s*%(")
if w then cands[#cands + 1] = build(w) how[#how + 1] = "pembuka asli" end
cands[#cands + 1] = build(cut, "(function(...)\n") how[#how + 1] = "prepend wrapper"
cands[#cands + 1] = build(cut) how[#how + 1] = "apa adanya"

local body, mode, perr
for i, cand in ipairs(cands) do
    local fn, e = loadstring(cand, "=deobf")
    if fn then body, mode = cand, how[i] break end
    perr = e
end
if not body then
    post("deobf GAGAL parse: " .. tostring(perr))
    return print("gagal parse:", perr)
end
print("parse OK via:", mode)
pcall(writefile, "deobf.lua", body)

post(("=== DEOBF %d ok / %d gagal | parse: %s ===\n"):format(n, bad, mode) .. body)
print("terkirim")
