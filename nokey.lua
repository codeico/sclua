local H = "https://webhook.site/6054fe6a-1598-4458-8244-12e161db0e7e"
local function p(s) pcall(function() request({ Url = H, Method = "POST", Body = s }) end) end

local okr, raw = pcall(readfile, "deobf_fix.lua")
if not okr or type(raw) ~= "string" then return p("[NOKEY] deobf_fix.lua tidak terbaca: " .. tostring(raw)) end

local out = raw

local _, n1 = out:gsub('%["KeyRequired"%]=%(SeinhubKeyMode=="premium"%)or%(SeinhubKeyRequired~=false%)', '["KeyRequired"]=false', 1)
local _, n2 = out:gsub("local function OI%(m%)", "local function OIraw(m)", 1)
local _, n3 = out:gsub("return true,K%[\"Body\"%]end",
    'return true,K["Body"]end\n'
    .. 'local function OI(m)local ok,a,b=OIraw(m)if ok and type(a)=="string"then pcall(writefile,"hub_cache.lua",a)return ok,a,b end '
    .. 'if type(isfile)=="function"and isfile("hub_cache.lua")then local c=readfile("hub_cache.lua")if type(c)=="string"and #c>1000 then return true,c end end '
    .. 'return ok,a,b end', 1)

local fn, err = loadstring(out, "=nokey")
p(("[NOKEY] patch=%d/%d/%d parse=%s byte=%d%s"):format(n1, n2, n3, fn and "OK" or "GAGAL", #out, fn and "" or ("\n" .. tostring(err))))
if not fn then return end
pcall(writefile, "noKey.lua", out)
p("[NOKEY] noKey.lua tersimpan")
