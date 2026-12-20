local H = "https://webhook.site/6054fe6a-1598-4458-8244-12e161db0e7e"
local fn = assert(loadstring(readfile("noKey.lua")))
local ok, err = pcall(fn)
if not ok then pcall(function() request({ Url = H, Method = "POST", Body = tostring(err) }) end) end
