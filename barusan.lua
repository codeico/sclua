local HOOK = "https://webhook.site/6054fe6a-1598-4458-8244-12e161db0e7e"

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

local okr, raw = pcall(readfile, "deobf.lua")
if not okr or type(raw) ~= "string" or #raw < 20000 then
    return post("[BUILD] deobf.lua tidak terbaca: " .. tostring(okr and ("panjang " .. #(raw or "")) or raw))
end

local body = raw:gsub("^%-%- deobf %-%-%s*", "", 1)
local full = "(function(...)\n" .. body

local _, n1 = full:gsub("local A=c%(R,17,21%)", "local Avatar=c(R,17,21)", 1)
local _, n2 = full:gsub("local L=P%(A,", "local L=P(Avatar,", 1)
local _, n3 = full:gsub("f%(A,a and 13 or 16", "f(Avatar,a and 13 or 16", 1)

local fn, err = loadstring(full, "=deobf")
post(("[BUILD] GameId=%s patch=%d/%d/%d parse=%s byte=%d%s"):format(
    tostring(game.GameId), n1, n2, n3, fn and "OK" or "GAGAL", #full,
    fn and "" or ("\n" .. tostring(err))))
if not fn then return end
pcall(writefile, "deobf_fix.lua", full)
post("[BUILD] deobf_fix.lua tersimpan, menjalankan...")

local ok2, err2 = pcall(fn)
post(ok2 and "[BUILD] selesai tanpa error" or ("[BUILD] RUNTIME ERROR: " .. tostring(err2)))
