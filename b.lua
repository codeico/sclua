local KEY = "SEIN-PREM-2678C95E-8C4D3573-34AAD3D2-54031B5F"
local WORKER = "https://sein.seinhub.workers.dev"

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

local HS = game:GetService("HttpService")
local out = {}
local function log(s)
    s = tostring(s)
    table.insert(out, s)
    print("[probe] " .. s)
end

local function req(method, path, tbl)
    local opt = { Url = WORKER .. path, Method = method, Headers = { ["Content-Type"] = "application/json" } }
    if tbl then opt.Body = HS:JSONEncode(tbl) end
    local ok, r = pcall(request, opt)
    if not ok then return nil, tostring(r) end
    return r
end

task.spawn(function()
    KEY = KEY:gsub("^%s*(.-)%s*$", "%1")
    local uid = game:GetService("Players").LocalPlayer.UserId
    local raw = tostring(gethwid())
    local cid = tostring(game:GetService("RbxAnalyticsService"):GetClientId())
    log("uid " .. uid .. " raw " .. raw:sub(1, 16) .. "...")

    local cands = {
        { "raw", raw },
        { "raw_lower", raw:lower() },
        { "raw_upper", raw:upper() },
        { "A(raw)", A(raw) },
        { "A(raw_upper)", A(raw:upper()) },
        { "A(raw..uid)", A(raw .. uid) },
        { "A(uid..raw)", A(uid .. raw) },
        { "A(raw|uid)", A(raw .. "|" .. uid) },
    }

    local hit = nil
    for _, cd in ipairs(cands) do
        local r, err = req("POST", "/script", { identifier = cd[2], userId = uid, key = KEY, hwid = raw })
        log("script[" .. cd[1] .. "] " .. (r and (tostring(r.StatusCode) .. " " .. tostring(r.Body):sub(1, 150):gsub("%s+", " ")) or ("GAGAL " .. tostring(err))))
        if r and r.StatusCode == 200 then hit = cd[1] break end
        task.wait(0.6)
    end
    log(hit and ("COCOK: " .. hit) or "semua kandidat 403")

    local paths = { "/", "/unbind", "/reset", "/unbindkey", "/resetkey", "/unlink", "/bind",
        "/validate", "/premium", "/api/unbind", "/api/reset", "/api/script", "/v1/script",
        "/openapi.json", "/robots.txt" }
    for _, p in ipairs(paths) do
        for _, m in ipairs({ "GET", "POST" }) do
            local r, err = req(m, p, m == "POST" and { identifier = raw, userId = uid, key = KEY } or nil)
            log(m .. " " .. p .. " -> " .. (r and (tostring(r.StatusCode) .. " " .. tostring(r.Body):sub(1, 90):gsub("%s+", " ")) or ("GAGAL " .. tostring(err))))
            task.wait(0.3)
        end
    end

    pcall(writefile, "sein_probe.txt", table.concat(out, "\n"))
    log("selesai, tersimpan di sein_probe.txt")
end)
