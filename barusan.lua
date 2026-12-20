local H = "https://webhook.site/6054fe6a-1598-4458-8244-12e161db0e7e"
SeinhubKeyRequired = false
local fn = assert(loadstring(readfile("deobf_fix.lua")))
local ok, err = pcall(fn)
SeinhubKeyRequired = nil
if not ok then pcall(function() request({ Url = H, Method = "POST", Body = tostring(err) }) end) end
