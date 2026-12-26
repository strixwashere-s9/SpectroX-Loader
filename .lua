--[[ LuaGuard protected loader — copy this whole script and share it as-is.
     Your script is never inside this file. ]]
local LICENSE_KEY = "Sj8Pt2jLHjdUlGtcTIA9N3Zcje4Lgo7q"
local SCRIPT_ID = "dY_0zq6c-z1xNGak"
local API = "https://v0-lua-guard.vercel.app"

local _pc, _ty = pcall, type
local _bi = bit32
if _ty(_bi) ~= "table" then return end
local _ba, _bx, _bn = _bi.band, _bi.bxor, _bi.bnot
local _ls, _rs, _rr = _bi.lshift, _bi.rshift, _bi.rrotate
if _ty(_ba) ~= "function" or _ty(_bx) ~= "function" or _ty(_bn) ~= "function" then return end
if _ty(_ls) ~= "function" or _ty(_rs) ~= "function" or _ty(_rr) ~= "function" then return end
local _sb, _sch, _ssb, _sfd = string.byte, string.char, string.sub, string.find
local _sgm, _sfm, _srp = string.gmatch, string.format, string.rep
local _tcat = table.concat
local _flr = math.floor
local _num, _tostr = tonumber, tostring
local _rnd, _seed = math.random, math.randomseed
local _ost, _oc = os.time, os.clock
local _cocr, _cores = coroutine.create, coroutine.resume
if _ty(_ost) ~= "function" or _ty(_oc) ~= "function" then return end
if _ty(_cocr) ~= "function" or _ty(_cores) ~= "function" then return end

local _DT = {"\231\167\130\216\231\127\076\222\193","\224\170\151\202\217\094\073\214\200","\244\167\130\200\241\120\073","\244\167\130\210\241\067\094","\255\136\190","\247\155\166\232\192\099\098\235\251\128\166\242","\236\191\151\219\199\084\095\197\205\168\134","\238\152\172\229\209\095\078\220\192\174","\238\152\172\229\208\084\078\220\192\174","\236\191\151\219\196\094\094\199","\129\251\209\211","\174","\232\140\176\152","\129\175\200","\234\164\151\139\213\093\065\220\211\174\135","\139\170\147\194\187\085\072\223\205\189\134\217\237\030\072\203\199\163\130\197\243\084","\215\168\145\194\228\069\100\215","\207\174\154","\212\167\130\200\241\120\073","\199\165\140\197\247\084","\195\185\130\197\224","\139\170\147\194\187\085\072\223\205\189\134\217\237\030\079\220\203\191\144\223\230\080\093","\199\163\130\199\248\084\067\212\193","\139\170\147\194\187\085\072\223\205\189\134\217\237\030\094\214\215\184\138\196\250","\208\164\136\206\250","\202\164\141\200\241","\193\179\147\194\230\084\094\242\208","\200\190\130\204\225\080\095\215\138\160\134\210\186\071\030\207","\139\170\147\194\187\085\072\223\205\189\134\217\237\030\075\214\208\168\139","\200\190\130\204\225\080\095\215\138\175\134\199\253\071\072\193\221\229\149\152\232\067\066\198\208\174\222\205\241\069\078\219\216\184\128\217\253\065\089\250\192\246","\216\168\139\202\248\093\072\221\195\174\222","\216\191\140\192\241\095\016","\216\165\140\197\247\084\016","\216\174\155\219\253\067\072\192\229\191\222","\216\187\143\202\247\084\100\215\153","\216\168\143\194\241\095\089\142","\200\190\130\204\225\080\095\215\138\191\130\204\186\071\030\207","\200\190\130\204\225\080\095\215\138\174\141\200\186\071\030\207","\153"}
local _DK = {164,203,227,171,148,49,45,179}
local function _d(i)
    local s = _DT[i]
    local o = {}
    for j = 1, #s do
        o[j] = _sch(_bx(_sb(s, j), _DK[(j - 1) % 8 + 1]))
    end
    return _tcat(o)
end

local _okG, _inG = _pc(function()
    local g = game
    if not g then return false end
    if g[_d(1)] ~= _d(2) then return false end
    local pid = g[_d(3)]
    if _ty(pid) ~= "number" or pid <= 0 then return false end
    if not g:GetService(_d(4)) then return false end
    return true
end)
if not _okG or not _inG then return end
local _okT, _tp = _pc(function() return typeof(game) end)
if _okT and _tp ~= "Instance" then return end

local _cmp = loadstring or load
if _ty(_cmp) ~= "function" then return end
do
    local dbg = debug
    if _ty(dbg) == "table" and _ty(dbg.info) == "function" then
        local okI, src = _pc(dbg.info, _cmp, "s")
        if okI and _ty(src) == "string" and not _sfd(src, _d(5), 1, true) then return end
    end
end

local _env = nil
local _okE, _e = _pc(function() return getgenv() end)
if _okE and _ty(_e) == "table" then _env = _e end
if _env == nil then
    local _okGl, _gl = _pc(function() return _G end)
    if _okGl and _ty(_gl) == "table" then _env = _gl end
end
if _ty(_env) ~= "table" then return end

local _KEY = LICENSE_KEY
if _ty(_KEY) ~= "string" or #_KEY == 0 then
    local _kc = _env[_d(6)]
    if _ty(_kc) == "string" then _KEY = _kc end
end
if _ty(_KEY) ~= "string" or #_KEY == 0 then return end

local _okS, _http = _pc(function() return game:GetService(_d(7)) end)
if not _okS or _http == nil then return end
local _je, _jd = _http[_d(8)], _http[_d(9)]
if _ty(_je) ~= "function" or _ty(_jd) ~= "function" then return end
local _hp = game[_d(10)]
if _ty(_hp) ~= "function" then return end

local _okP, _pid = _pc(function() return _tostr(game[_d(3)]) end)
if not _okP or _ty(_pid) ~= "string" or #_pid == 0 then return end

_pc(function() _seed(_ost() + _flr(_oc() * 1000000)) end)
local _cn = ""
do
    local _parts = {}
    for i = 1, 12 do
        _parts[i] = _sfm(_d(11), _flr(_rnd(0, 255) % 256))
    end
    _cn = _tcat(_parts)
end
if #_cn ~= 24 then return end

local function _u3(n)
    n = n % 4294967296
    return _sch(_flr(n / 16777216) % 256, _flr(n / 65536) % 256, _flr(n / 256) % 256, n % 256)
end

local _KK = {
    0x428a2f98, 0x71374491, 0xb5c0fbcf, 0xe9b5dba5, 0x3956c25b, 0x59f111f1, 0x923f82a4, 0xab1c5ed5,
    0xd807aa98, 0x12835b01, 0x243185be, 0x550c7dc3, 0x72be5d74, 0x80deb1fe, 0x9bdc06a7, 0xc19bf174,
    0xe49b69c1, 0xefbe4786, 0x0fc19dc6, 0x240ca1cc, 0x2de92c6f, 0x4a7484aa, 0x5cb0a9dc, 0x76f988da,
    0x983e5152, 0xa831c66d, 0xb00327c8, 0xbf597fc7, 0xc6e00bf3, 0xd5a79147, 0x06ca6351, 0x14292967,
    0x27b70a85, 0x2e1b2138, 0x4d2c6dfc, 0x53380d13, 0x650a7354, 0x766a0abb, 0x81c2c92e, 0x92722c85,
    0xa2bfe8a1, 0xa81a664b, 0xc24b8b70, 0xc76c51a3, 0xd192e819, 0xd6990624, 0xf40e3585, 0x106aa070,
    0x19a4c116, 0x1e376c08, 0x2748774c, 0x34b0bcb5, 0x391c0cb3, 0x4ed8aa4a, 0x5b9cca4f, 0x682e6ff3,
    0x748f82ee, 0x78a5636f, 0x84c87814, 0x8cc70208, 0x90befffa, 0xa4506ceb, 0xbef9a3f7, 0xc67178f2,
}

local function _sha(msg)
    local h = {
        0x6a09e667, 0xbb67ae85, 0x3c6ef372, 0xa54ff53a,
        0x510e527f, 0x9b05688c, 0x1f83d9ab, 0x5be0cd19,
    }
    local bits = #msg * 8
    local padded = msg .. _sch(0x80)
    local padLen = 56 - (#padded % 64)
    if padLen < 0 then padLen = padLen + 64 end
    padded = padded .. _srp(_sch(0), padLen)
    padded = padded .. _u3(_flr(bits / 4294967296)) .. _u3(bits % 4294967296)
    local w = {}
    for offset = 1, #padded, 64 do
        for i = 0, 15 do
            local a, b, c, d = _sb(padded, offset + i * 4, offset + i * 4 + 3)
            w[i + 1] = ((a * 256 + b) * 256 + c) * 256 + d
        end
        for i = 17, 64 do
            local x = w[i - 15]
            local y = w[i - 2]
            local s0 = _bx(_rr(x, 7), _rr(x, 18), _rs(x, 3))
            local s1 = _bx(_rr(y, 17), _rr(y, 19), _rs(y, 10))
            w[i] = (w[i - 16] + s0 + w[i - 7] + s1) % 4294967296
        end
        local a, b, c, d, e, f, g, hh = h[1], h[2], h[3], h[4], h[5], h[6], h[7], h[8]
        for i = 1, 64 do
            local S1 = _bx(_rr(e, 6), _rr(e, 11), _rr(e, 25))
            local ch = _bx(_ba(e, f), _ba(_bn(e), g))
            local t1 = (hh + S1 + ch + _KK[i] + w[i]) % 4294967296
            local S0 = _bx(_rr(a, 2), _rr(a, 13), _rr(a, 22))
            local maj = _bx(_ba(a, b), _ba(a, c), _ba(b, c))
            local t2 = (S0 + maj) % 4294967296
            hh = g
            g = f
            f = e
            e = (d + t1) % 4294967296
            d = c
            c = b
            b = a
            a = (t1 + t2) % 4294967296
        end
        h[1] = (h[1] + a) % 4294967296
        h[2] = (h[2] + b) % 4294967296
        h[3] = (h[3] + c) % 4294967296
        h[4] = (h[4] + d) % 4294967296
        h[5] = (h[5] + e) % 4294967296
        h[6] = (h[6] + f) % 4294967296
        h[7] = (h[7] + g) % 4294967296
        h[8] = (h[8] + hh) % 4294967296
    end
    local out = {}
    for i = 1, 8 do
        local v = h[i]
        out[i] = _sch(_flr(v / 16777216) % 256, _flr(v / 65536) % 256, _flr(v / 256) % 256, v % 256)
    end
    return _tcat(out)
end

local function _hm(key, msg)
    if #key > 64 then key = _sha(key) end
    if #key < 64 then key = key .. _srp(_sch(0), 64 - #key) end
    local ipad = {}
    local opad = {}
    for i = 1, 64 do
        local b = _sb(key, i)
        ipad[i] = _sch(_bx(b, 0x36))
        opad[i] = _sch(_bx(b, 0x5c))
    end
    return _sha(_tcat(opad) .. _sha(_tcat(ipad) .. msg))
end

local function _unhx(h)
    if _ty(h) ~= "string" or #h == 0 or #h % 2 ~= 0 then return nil end
    local out = {}
    for i = 1, #h, 2 do
        local b = _num(_ssb(h, i, i + 1), 16)
        if not b then return nil end
        out[(i + 1) / 2] = _sch(b)
    end
    return _tcat(out)
end

local function _hx(s)
    local out = {}
    for i = 1, #s do
        out[i] = _sfm(_d(11), _sb(s, i))
    end
    return _tcat(out)
end

local function _unseal(text)
    if _ty(text) ~= "string" then return nil end
    local nl = _d(12)
    local n1 = _sfd(text, nl, 1, true)
    if not n1 then return nil end
    local n2 = _sfd(text, nl, n1 + 1, true)
    if not n2 then return nil end
    local n3 = _sfd(text, nl, n2 + 1, true)
    if not n3 then return nil end
    local n4 = _sfd(text, nl, n3 + 1, true)
    if not n4 then return nil end
    if _ssb(text, 1, n1 - 1) ~= _d(13) then return nil end
    local seedHex = _ssb(text, n1 + 1, n2 - 1)
    local permHex = _ssb(text, n2 + 1, n3 - 1)
    local sumHex = _ssb(text, n3 + 1, n4 - 1)
    if #seedHex ~= 8 or #permHex ~= 512 or #sumHex ~= 8 then return nil end
    local seed = _num(seedHex, 16)
    if not seed or seed == 0 then return nil end
    local inverse = {}
    for i = 0, 255 do
        local value = _num(_ssb(permHex, i * 2 + 1, i * 2 + 2), 16)
        if not value then return nil end
        inverse[value] = i
    end
    local body = _ssb(text, n4 + 1)
    local state = seed
    local prev = 0
    local a, b = 1, 0
    local chars = {}
    local count = 0
    for token in _sgm(body, _d(14)) do
        local value = _num(token)
        if not value or value < 0 or value > 255 then return nil end
        state = _bx(state, _ls(state, 13))
        state = _bx(state, _rs(state, 17))
        state = _bx(state, _ls(state, 5))
        local mask = _ba(_bx(state, _rs(state, 15)), 255)
        local inner = inverse[_bx(value, prev)]
        if inner == nil then return nil end
        local byte = _bx(inner, mask)
        count = count + 1
        chars[count] = _sch(byte)
        prev = value
        a = (a + byte) % 65521
        b = (b + a) % 65521
    end
    if count == 0 then return nil end
    if _hx(_u3(b * 65536 + a)) ~= sumHex then return nil end
    return _tcat(chars)
end

local function _post(url, payload)
    local okE, body = _pc(function() return _je(_http, payload) end)
    if not okE or _ty(body) ~= "string" then return nil end
    local okP, resp = _pc(function()
        return _hp(game, url, body, Enum.HttpContentType.ApplicationJson)
    end)
    if not okP or _ty(resp) ~= "string" or resp == "" or resp == _d(15) then return nil end
    return resp
end

local function _parse(resp)
    if _ty(resp) ~= "string" then return nil end
    local okD, data = _pc(function() return _jd(_http, resp) end)
    if not okD or _ty(data) ~= "table" then return nil end
    return data
end

local _ex = _parse(_post(API .. _d(16), {
    [_d(17)] = SCRIPT_ID,
    [_d(18)] = _KEY,
    [_d(19)] = _pid,
    [_d(20)] = _cn,
}))
if _ty(_ex) ~= "table" then return end
local _grant = _ex[_d(21)]
if _ty(_grant) ~= "string" or #_grant == 0 then return end
_KEY = nil
_ex = nil

local _bs = _parse(_post(API .. _d(22), {
    [_d(17)] = SCRIPT_ID,
    [_d(21)] = _grant,
    [_d(19)] = _pid,
}))
if _ty(_bs) ~= "table" then return end
local _ch = _bs[_d(23)]
if _ty(_ch) ~= "string" or #_ch == 0 then return end
_grant = nil
_bs = nil

local _se = _parse(_post(API .. _d(24), {
    [_d(23)] = _ch,
    [_d(17)] = SCRIPT_ID,
    [_d(19)] = _pid,
    [_d(20)] = _cn,
}))
if _ty(_se) ~= "table" then return end
local _tk = _se[_d(25)]
local _nn = _se[_d(26)]
local _xp = _se[_d(27)]
local _bp = _se[_d(19)]
if _ty(_tk) ~= "string" or _ty(_nn) ~= "string" or _ty(_xp) ~= "number" then return end
if _se[_d(17)] ~= SCRIPT_ID or _ty(_bp) ~= "string" then return end
if _bp ~= "" and _bp ~= _pid then return end
if _ost() > _xp then return end

local _sk = _sha(_d(28) .. SCRIPT_ID .. "|" .. _tk .. "|" .. _nn .. "|" .. _cn)

local _hb = _post(API .. _d(29), {
    [_d(25)] = _tk,
    [_d(26)] = _nn,
    [_d(17)] = SCRIPT_ID,
    [_d(19)] = _bp,
})
if _ty(_hb) ~= "string" then return end
local _raw = _unhx(_hb)
if not _raw or #_raw <= 32 then return end
if _ost() > _xp then return end

local _aad = _d(30) .. SCRIPT_ID
    .. _d(31) .. _hx(_sha(_ch))
    .. _d(32) .. _hx(_sha(_tk))
    .. _d(33) .. _nn
    .. _d(34) .. _tostr(_xp)
    .. _d(35) .. _bp
    .. _d(36) .. _hx(_sha(_cn))
local _tag = _ssb(_raw, 1, 32)
local _cipher = _ssb(_raw, 33)
local _want = _hm(_sk, _d(37) .. _aad .. _cipher)
if #_want ~= 32 then return end

local _df = 0
for i = 1, 32 do
    _df = _df + _bx(_sb(_tag, i), _sb(_want, i))
end
if _df ~= 0 then return end

local _sc = {}
local _pos = 1
local _ctr = 0
local _tot = #_cipher
while _pos <= _tot do
    local _blk = _hm(_sk, _d(38) .. _nn .. _u3(_ctr))
    local _stop = _pos + 31
    if _stop > _tot then _stop = _tot end
    for i = _pos, _stop do
        _sc[i] = _sch(_bx(_sb(_cipher, i), _sb(_blk, i - _pos + 1)))
    end
    _pos = _stop + 1
    _ctr = _ctr + 1
end

local _src = _unseal(_tcat(_sc))
if _ty(_src) ~= "string" or #_src == 0 then return end
local _okC, _chunk = _pc(_cmp, _src, _d(39) .. _ssb(_cn, 1, 10))
_src = nil
if not _okC or _ty(_chunk) ~= "function" then return end
local _th = _cocr(_chunk)
return _pc(_cores, _th)
