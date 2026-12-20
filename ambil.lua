local KEY = "SEIN-PREM-2678C95E-8C4D3573-34AAD3D2-54031B5F"
local WORKER = "https://sein.seinhub.workers.dev"
local OUT = "sein_main.lua"

--==== SHA-256 ====
local V=4294967296
local a=V-1
local function v(m,K)local a,v=0,1 while m~=0 or K~=0 do local V,q=m%2,K%2 local W=((V+q))%2 a=a+W*v m=math.floor(m/2)K=math.floor(K/2)v=v*2 end return a%V end
local function q(m,s,Z,...)local u if s then m=m%V s=s%V u=v(m,s)if Z then u=q(u,Z,...)end return u elseif m then return m%V else return 0 end end
local function W(m,s,Z,...)local u if s then m=m%V s=s%V u=(((m+s)-v(m,s)))/2 if Z then u=W(u,Z,...)end return u elseif m then return m%V else return a end end
local function f(m)return a-m end
local function U(m,K)if K<0 then return lshift(m,-K)end return math.floor((m%4294967296)/2^K)end
local function O(m,s)if s>31 or s<-31 then return 0 end return U(m%V,s)end
local function p(m,s)if s<0 then return O(m,-s)end return(m*2^s)%4294967296 end
local function B(m,s)m=m%V s=s%32 local Z=W(m,2^s-1)return O(m,s)+p(Z,32-s)end
local l={1116352408,1899447441,3049323471,3921009573;961987163;1508970993,2453635748;2870763221;3624381080,310598401,607225278;1426881987;1925078388,2162078206;2614888103;3248222580,3835390401;4022224774,264347078,604807628,770255983;1249150122;1555081692;1996064986;2554220882;2821834349,2952996808,3210313671;3336571891;3584528711,113926993,338241895;666307205,773529912,1294757372;1396182291;1695183700;1986661051,2177026350,2456956037;2730485921,2820302411,3259730800;3345764771,3516065817,3600352804;4094571909,275423344,430227734;506948616;659060556;883997877;958139571;1322822218,1537002063,1747873779,1955562222,2024104815,2227730452,2361852424;2428436474;2756734187,3204031479,3329325298}
local function d(m)return string.gsub(m,".",function(m)return string.format("%02x",string.byte(m))end)end
local function b(m,K)local V=""for K=1,K,1 do local a=m%256 V=string.char(a)..V m=((m-a))/256 end return V end
local function c(m,K)local V=0 for K=K,K+3,1 do V=V*256+string.byte(m,K)end return V end
local function R(m,K)local V=64-((K+9))%64 K=b(8*K,8)m=m..("?"..(string.rep("\000",V)..K))assert(#m%64==0)return m end
local function y(m)m[1]=1779033703 m[2]=3144134277 m[3]=1013904242 m[4]=2773480762 m[5]=1359893119 m[6]=2600822924 m[7]=528734635 m[8]=1541459225 return m end
local function o(m,s,Z)local u={}for Z=1,16,1 do u[Z]=c(m,s+((Z-1))*4)end for m=17,64,1 do local s=u[m-15]local Z=q(B(s,7),B(s,18),O(s,3))s=u[m-2]u[m]=((((u[m-16]+Z)+u[m-7])+q(B(s,17),B(s,19),O(s,10))))%V end local K,a,v,U,p,d,b,R=Z[1],Z[2],Z[3],Z[4],Z[5],Z[6],Z[7],Z[8]for m=1,64,1 do local s=q(B(K,2),B(K,13),B(K,22))local Z=q(W(K,a),W(K,v),W(a,v))local O=((s+Z))%V local c=q(B(p,6),B(p,11),B(p,25))local y=q(W(p,d),W(f(p),b))local o=(((((R+c)+y)+l[m])+u[m]))%V R=b b=d d=p p=((U+o))%V U=v v=a a=K K=((o+O))%V end Z[1]=((Z[1]+K))%V Z[2]=((Z[2]+a))%V Z[3]=((Z[3]+v))%V Z[4]=((Z[4]+U))%V Z[5]=((Z[5]+p))%V Z[6]=((Z[6]+d))%V Z[7]=((Z[7]+b))%V Z[8]=((Z[8]+R))%V end
local function A(m)m=R(m,#m)local s=y({})for Z=1,#m,64 do o(m,Z,s)end return d(b(s[1],4)..(b(s[2],4)..(b(s[3],4)..(b(s[4],4)..(b(s[5],4)..(b(s[6],4)..(b(s[7],4)..b(s[8],4))))))))end
--==================

local Players = game:GetService("Players")
local HS = game:GetService("HttpService")
local out = {}

local gui = Instance.new("ScreenGui")
gui.Name, gui.ResetOnSpawn, gui.DisplayOrder = "SeinLog", false, 99999
gui.Parent = Players.LocalPlayer:WaitForChild("PlayerGui")

local frame = Instance.new("Frame")
frame.Size, frame.Position = UDim2.fromOffset(340, 300), UDim2.fromOffset(12, 45)
frame.BackgroundColor3, frame.BorderSizePixel = Color3.fromRGB(16,16,16), 0
frame.Parent = gui
local co = Instance.new("UICorner") co.CornerRadius = UDim.new(0,10) co.Parent = frame

local function btn(txt, x, fn)
    local b = Instance.new("TextButton")
    b.Size, b.Position = UDim2.fromOffset(56,24), UDim2.new(1,x,0,8)
    b.BackgroundColor3, b.Text, b.Font = Color3.fromRGB(45,45,45), txt, Enum.Font.Code
    b.TextColor3, b.TextSize, b.BorderSizePixel = Color3.fromRGB(230,230,230), 12, 0
    b.Parent = frame
    b.MouseButton1Click:Connect(fn)
end
btn("SALIN", -130, function() setclipboard(table.concat(out, "\n")) end)
btn("x", -66, function() gui:Destroy() end)

local scroll = Instance.new("ScrollingFrame")
scroll.Size, scroll.Position = UDim2.new(1,-20,1,-48), UDim2.fromOffset(12,42)
scroll.BackgroundTransparency, scroll.BorderSizePixel = 1, 0
scroll.AutomaticCanvasSize, scroll.CanvasSize = Enum.AutomaticSize.Y, UDim2.new()
scroll.ScrollBarThickness = 4
scroll.Parent = frame
local lay = Instance.new("UIListLayout") lay.Padding = UDim.new(0,3) lay.Parent = scroll

local function log(s)
    s = tostring(s)
    table.insert(out, s)
    local t = Instance.new("TextLabel")
    t.BackgroundTransparency, t.Size = 1, UDim2.new(1,0,0,0)
    t.AutomaticSize, t.Font, t.TextSize = Enum.AutomaticSize.Y, Enum.Font.Code, 12
    t.TextWrapped, t.TextXAlignment = true, Enum.TextXAlignment.Left
    t.TextColor3, t.Text = Color3.fromRGB(215,215,215), s
    t.Parent = scroll
end

task.spawn(function()
    local uid = Players.LocalPlayer.UserId
    KEY = KEY:gsub("^%s*(.-)%s*$", "%1")
    log("key: " .. #KEY .. " char, awalan " .. KEY:sub(1, 10))
    log("uid: " .. uid)

    local hwid = gethwid and gethwid() or game:GetService("RbxAnalyticsService"):GetClientId()
    local identifier = A(tostring(hwid))
    log("identifier: " .. identifier)

    local function post(tbl)
        local ok, r = pcall(request, {
            Url = WORKER .. "/script", Method = "POST",
            Body = HS:JSONEncode(tbl),
            Headers = { ["Content-Type"] = "application/json" },
        })
        if not ok then return nil, tostring(r) end
        return r
    end

    log("--- kirim /script ---")
    local r, err = post({ identifier = identifier, userId = uid, key = KEY })

    if not r then
        log("TRANSPORT GAGAL: " .. tostring(err))
    else
        log("STATUS: " .. tostring(r.StatusCode))
        log("BODY: " .. tostring(r.Body):sub(1, 400):gsub("%s+", " "))
        if r.StatusCode == 200 and type(r.Body) == "string" and #r.Body > 0 then
            log("PANJANG: " .. #r.Body)
            local ok2, e2 = pcall(writefile, OUT, r.Body)
            log(ok2 and ("TERSIMPAN: " .. OUT) or ("writefile gagal: " .. tostring(e2)))
        end
    end

    log("--- pembanding /getkey ---")
    local ok3, r3 = pcall(request, {
        Url = WORKER .. "/getkey", Method = "POST",
        Body = HS:JSONEncode({ identifier = identifier, userId = uid }),
        Headers = { ["Content-Type"] = "application/json" },
    })
    log(ok3 and ("status " .. tostring(r3.StatusCode) .. " " ..
        tostring(r3.Body):sub(1, 200):gsub("%s+", " ")) or ("gagal " .. tostring(r3)))

    pcall(writefile, "sein_log.txt", table.concat(out, "\n"))
end)
