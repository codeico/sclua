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
local l={1116352408,1899447441,3049323471,3921009573;961987163;1508970993,2453635748;2870763221;3624381080,310598401,607225278;1426881987;1925078388,2162078206;2614888103;3248222580,3835390401;4022224774,264347078,604807628,770255983;1249150122;1555081692,1996064986;2554220882;2821834349,2952996808,3210313671;3336571891;3584528711,113926993,338241895;666307205,773529912,1294757372;1396182291;1695183700,1986661051,2177026350,2456956037;2730485921,2820302411,3259730800;3345764771,3516065817,3600352804;4094571909,275423344,430227734;506948616;659060556;883997877;958139571;1322822218,1537002063,1747873779,1955562222,2024104815,2227730452,2361852424;2428436474;2756734187,3204031479,3329325298}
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
local TS = game:GetService("TextService")
local UIS = game:GetService("UserInputService")

local out = {}
local scroll, lay, frame, gui

local function log(s)
    s = tostring(s)
    table.insert(out, s)
    pcall(print, "[sein] " .. s)
    if not (scroll and lay) or not scroll.Parent then return end
    local t = Instance.new("TextLabel")
    t.BackgroundTransparency = 1
    t.TextXAlignment = Enum.TextXAlignment.Left
    t.TextWrapped = true
    t.Font = Enum.Font.Code
    t.TextSize = 12
    t.TextColor3 = Color3.fromRGB(220,220,220)
    t.Text = s
    t.Parent = scroll
    local w = 306
    local ok, bounds = pcall(function()
        return TS:GetTextSize(s, 12, Enum.Font.Code, Vector2.new(w, 20000))
    end)
    local h = ok and math.max(15, bounds.Y + 3) or 16
    t.Size = UDim2.new(1, 0, 0, h)
    task.defer(function()
        if scroll then scroll.CanvasPosition = Vector2.new(0, math.max(0, lay.AbsoluteContentSize.Y - scroll.AbsoluteSize.Y)) end
    end)
end

local function build()
    local pg = Players.LocalPlayer:WaitForChild("PlayerGui", 10)
    gui = Instance.new("ScreenGui")
    gui.Name = "SeinLog"
    gui.ResetOnSpawn = false
    gui.IgnoreGuiInset = true
    gui.DisplayOrder = 2147483000
    gui.Parent = pg or game:GetService("CoreGui")

    frame = Instance.new("Frame")
    frame.Size = UDim2.fromOffset(330, 340)
    frame.Position = UDim2.fromOffset(10, 40)
    frame.BackgroundColor3 = Color3.fromRGB(14, 14, 16)
    frame.BorderSizePixel = 0
    frame.ClipsDescendants = true
    frame.Parent = gui
    local co = Instance.new("UICorner")
    co.CornerRadius = UDim.new(0, 10)
    co.Parent = frame
    local st = Instance.new("UIStroke")
    st.Color = Color3.fromRGB(60, 60, 70)
    st.Parent = frame

    local bar = Instance.new("Frame")
    bar.Size = UDim2.new(1, 0, 0, 26)
    bar.BackgroundColor3 = Color3.fromRGB(26, 26, 30)
    bar.BorderSizePixel = 0
    bar.Parent = frame
    local barCo = Instance.new("UICorner")
    barCo.CornerRadius = UDim.new(0, 10)
    barCo.Parent = bar
    local title = Instance.new("TextLabel")
    title.Size = UDim2.new(1, -90, 1, 0)
    title.Position = UDim2.fromOffset(10, 0)
    title.BackgroundTransparency = 1
    title.Font = Enum.Font.Code
    title.TextSize = 12
    title.TextXAlignment = Enum.TextXAlignment.Left
    title.TextColor3 = Color3.fromRGB(150, 200, 255)
    title.Text = "SEIN LOG  ·  geser buat pindah"
    title.Parent = bar

    local function mkBtn(txt, x, w, fn)
        local btn = Instance.new("TextButton")
        btn.Size = UDim2.fromOffset(w, 18)
        btn.Position = UDim2.new(1, x, 0, 4)
        btn.BackgroundColor3 = Color3.fromRGB(48, 48, 54)
        btn.BorderSizePixel = 0
        btn.Font = Enum.Font.Code
        btn.TextSize = 11
        btn.TextColor3 = Color3.fromRGB(230, 230, 230)
        btn.Text = txt
        btn.Parent = bar
        local bc = Instance.new("UICorner")
        bc.CornerRadius = UDim.new(0, 5)
        bc.Parent = btn
        btn.MouseButton1Click:Connect(function()
            local ok, err = pcall(fn)
            if not ok then log("btn '" .. txt .. "' error: " .. tostring(err)) end
        end)
        return btn
    end

    mkBtn("x", -22, 16, function() frame.Visible = false end)
    mkBtn("SIMPAN", -76, 50, function()
        pcall(writefile, "sein_log.txt", table.concat(out, "\n"))
        log("tersimpan ke sein_log.txt")
    end)
    mkBtn("SALIN", -130, 50, function()
        if type(setclipboard) == "function" then
            setclipboard(table.concat(out, "\n"))
            log("log disalin")
        else
            log("setclipboard tidak ada")
        end
    end)
    mkBtn("BERSIH", -184, 50, function()
        for _, c in ipairs(scroll:GetChildren()) do
            if c:IsA("TextLabel") then c:Destroy() end
        end
        table.clear(out)
    end)

    local reopen = Instance.new("TextButton")
    reopen.Size = UDim2.fromOffset(44, 22)
    reopen.Position = UDim2.new(1, -56, 0, 44)
    reopen.BackgroundColor3 = Color3.fromRGB(30, 90, 150)
    reopen.BorderSizePixel = 0
    reopen.Font = Enum.Font.Code
    reopen.TextSize = 11
    reopen.TextColor3 = Color3.new(1, 1, 1)
    reopen.Text = "LOG"
    reopen.Visible = false
    reopen.Parent = gui
    local rc = Instance.new("UICorner")
    rc.CornerRadius = UDim.new(0, 6)
    rc.Parent = reopen
    reopen.MouseButton1Click:Connect(function() frame.Visible = true end)
    frame:GetPropertyChangedSignal("Visible"):Connect(function() reopen.Visible = not frame.Visible end)

    scroll = Instance.new("ScrollingFrame")
    scroll.Size = UDim2.new(1, -20, 1, -36)
    scroll.Position = UDim2.fromOffset(10, 30)
    scroll.BackgroundTransparency = 1
    scroll.BorderSizePixel = 0
    scroll.CanvasSize = UDim2.new()
    scroll.ScrollBarThickness = 5
    scroll.ScrollingDirection = Enum.ScrollingDirection.Y
    scroll.Parent = frame
    lay = Instance.new("UIListLayout")
    lay.Padding = UDim.new(0, 3)
    lay.Parent = scroll
    lay:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function()
        scroll.CanvasSize = UDim2.fromOffset(0, lay.AbsoluteContentSize.Y + 8)
    end)

    local dragging, dragStart, startPos
    bar.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.Touch or input.UserInputType == Enum.UserInputType.MouseButton1 then
            dragging, dragStart, startPos = true, input.Position, frame.Position
        end
    end)
    bar.InputChanged:Connect(function(input)
        if dragging and (input.UserInputType == Enum.UserInputType.Touch or input.UserInputType == Enum.UserInputType.MouseMovement) then
            local dl = input.Position - dragStart
            frame.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + dl.X, startPos.Y.Scale, startPos.Y.Offset + dl.Y)
        end
    end)
    UIS.InputEnded:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.Touch or input.UserInputType == Enum.UserInputType.MouseButton1 then
            dragging = false
        end
    end)
end

local okGui, guiErr = pcall(build)
if not okGui then warn("[sein] GUI gagal: " .. tostring(guiErr)) end

task.spawn(function()
    local uid = Players.LocalPlayer.UserId
    KEY = KEY:gsub("^%s*(.-)%s*$", "%1")
    log("== DIAGNOSTIK ==")
    log("key: " .. #KEY .. " char, awalan " .. KEY:sub(1, 10))
    log("uid: " .. uid)

    local hwidType = type(gethwid)
    log("gethwid global: " .. hwidType)
    local raw = nil
    if hwidType == "function" then
        local ok, v = pcall(gethwid)
        if ok then raw = v else log("gethwid error: " .. tostring(v)) end
    end
    log("raw hwid type: " .. type(raw) .. " panjang " .. #tostring(raw))
    log("raw hwid: " .. tostring(raw):sub(1, 150))

    local cid = "?"
    pcall(function()
        cid = tostring(game:GetService("RbxAnalyticsService"):GetClientId())
    end)
    log("clientId: " .. tostring(cid):sub(1, 150))

    log("A('sein') #1: " .. A("sein"))
    log("A('sein') #2: " .. A("sein"))

    local cands = {
        { nama = "gethwid", id = A(tostring(raw)) },
        { nama = "clientId", id = A(tostring(cid)) },
        { nama = "campur", id = A(tostring(raw) .. "|" .. tostring(cid)) },
    }
    for _, cd in ipairs(cands) do
        log(cd.nama .. " -> " .. cd.id:sub(1, 24) .. "...")
    end

    local function post(path, tbl)
        local ok, r = pcall(request, {
            Url = WORKER .. path, Method = "POST",
            Body = HS:JSONEncode(tbl),
            Headers = { ["Content-Type"] = "application/json" },
        })
        if not ok then return nil, tostring(r) end
        return r
    end

    for _, cd in ipairs(cands) do
        log("--- /script [" .. cd.nama .. "] ---")
        local r, err = post("/script", { identifier = cd.id, userId = uid, key = KEY })
        if not r then
            log("TRANSPORT GAGAL: " .. tostring(err))
        else
            log("status " .. tostring(r.StatusCode) .. " :: " .. tostring(r.Body):sub(1, 220):gsub("%s+", " "))
            if r.StatusCode == 200 and type(r.Body) == "string" and #r.Body > 0 then
                local ok2, e2 = pcall(writefile, OUT, r.Body)
                log(ok2 and ("TERSIMPAN: " .. OUT) or ("writefile gagal: " .. tostring(e2)))
                break
            end
        end
        task.wait(0.8)
    end

    for _, ep in ipairs({ "/unbind", "/reset" }) do
        local r, err = post(ep, { identifier = cands[1].id, userId = uid, key = KEY })
        log(ep .. " -> " .. (r and (tostring(r.StatusCode) .. " " .. tostring(r.Body):sub(1, 140):gsub("%s+", " ")) or ("gagal " .. tostring(err))))
        task.wait(0.4)
    end

    local r3, err3 = post("/getkey", { identifier = cands[1].id, userId = uid })
    log("/getkey -> " .. (r3 and (tostring(r3.StatusCode) .. " " .. tostring(r3.Body):sub(1, 160):gsub("%s+", " ")) or ("gagal " .. tostring(err3))))

    log("== SELESAI ==")
    pcall(writefile, "sein_log.txt", table.concat(out, "\n"))
    pcall(setclipboard, table.concat(out, "\n"))
end)
