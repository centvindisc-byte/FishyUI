--!nocheck
-- A stand-in of the Roblox client for the Luau CLI: value types, strict instances, layout, input, services, a virtual
-- clock and the usual executor functions. StandIn.new(options) gives one separate client; run_scene.luau drives it.
-- Class, property and enum names, types and defaults come from the public API dump (api.luau).
local Api = require("./api")
local HERE = debug.info(1, "s")
local floor, min, max, abs, huge = math.floor, math.min, math.max, math.abs, math.huge
local getmt = getmetatable

-- errors carry the first line outside the bench, like a real client error in the script
local function where(level)
	for l = level or 2, 60 do
		local s, n = debug.info(l, "sl")
		if not s then return "?" end
		if s ~= "[C]" and s ~= HERE then return `{s}:{n}` end
	end
	return "?"
end
local function fail(msg) error(`{where(3)}: {msg}`, 0) end

------------------------------------------------------------------------------------------------ value types
local function typeOf(x)
	local t = type(x)
	if t == "userdata" then local m = getmt(x) return m and m.T or "userdata" end
	return t == "vector" and "Vector3" or t
end
local function newtype(name, spec)
	local methods, get, str, eq = spec.methods or {}, spec.get, spec.str, spec.eq
	local function index(u, k)
		local v = getmt(u).v
		local r = v[k]
		if r ~= nil and not (type(k) == "string" and k:sub(1, 1) == "_") then return r end
		r = methods[k]
		if r ~= nil then return r end
		if get then r = get(v, k, u) if r ~= nil then return r end end
		fail(`{tostring(k)} is not a valid member of {name}`)
	end
	local function newindex(_, k) fail(`{tostring(k)} cannot be assigned to`) end
	local function tostr(u) return str(getmt(u).v) end
	local function equal(a, b) return eq(getmt(a).v, getmt(b).v) end
	return function(v)
		local u = newproxy(true)
		local m = getmt(u)
		m.T, m.v, m.__index, m.__newindex, m.__tostring = name, v, index, newindex, tostr
		if eq then m.__eq = equal end
		for k, f in (spec.ops or {}) do m[k] = f end
		return u
	end
end
local function num(v, n, fname, default)
	if v == nil and default ~= nil then return default end
	if type(v) == "string" and tonumber(v) then v = tonumber(v) end
	if type(v) ~= "number" then fail(`invalid argument #{n} to '{fname}' (number expected, got {v == nil and "nil" or typeOf(v)})`) end
	return v
end
local function want(v, t, n, fname)
	if typeOf(v) ~= t then fail(`invalid argument #{n} to '{fname}' ({t} expected, got {v == nil and "nil" or typeOf(v)})`) end
	return getmt(v).v
end
local function g(x) return string.format("%.6g", x) end
-- offsets are whole numbers in the real UDim; the part after the point is cut
local function int(x) if x ~= x then return -2147483648 end return x >= 0 and floor(x) or -floor(-x) end
local function round(x) return floor(x + 0.5) end

local Vector2, Vector3, UDim, UDim2, Color3, Rect = {}, {}, {}, {}, {}, {}
local V = {} -- raw constructors by type name

local function vecops(name, keys)
	local function mk(f) local o = {} for _, k in keys do o[k] = f(k) end return V[name](o) end
	local function two(sym, op)
		return function(a, b)
			local ta, tb = typeOf(a), typeOf(b)
			if (sym == "+" or sym == "-") and (ta ~= name or tb ~= name) then fail(`attempt to perform arithmetic ({sym == "+" and "add" or "sub"}) on {ta} and {tb}`) end
			local va, vb = ta == name and getmt(a).v or nil, tb == name and getmt(b).v or nil
			if (not va and ta ~= "number") or (not vb and tb ~= "number") then fail(`attempt to perform arithmetic on {ta} and {tb}`) end
			return mk(function(k) return op(va and va[k] or a, vb and vb[k] or b) end)
		end
	end
	local ops = {
		__add = two("+", function(a, b) return a + b end), __sub = two("-", function(a, b) return a - b end),
		__mul = two("*", function(a, b) return a * b end), __div = two("/", function(a, b) return a / b end),
		__idiv = two("//", function(a, b) return a // b end),
		__unm = function(a) local v = getmt(a).v return mk(function(k) return -v[k] end) end,
	}
	local function dot(a, b) local s = 0 for _, k in keys do s += a[k] * b[k] end return s end
	local methods = {
		Lerp = function(a, b, t) local x, y = getmt(a).v, want(b, name, 1, "Lerp") return mk(function(k) return x[k] + (y[k] - x[k]) * num(t, 2, "Lerp") end) end,
		Dot = function(a, b) return dot(getmt(a).v, want(b, name, 1, "Dot")) end,
		Floor = function(a) local v = getmt(a).v return mk(function(k) return floor(v[k]) end) end,
		Ceil = function(a) local v = getmt(a).v return mk(function(k) return math.ceil(v[k]) end) end,
		Abs = function(a) local v = getmt(a).v return mk(function(k) return abs(v[k]) end) end,
		Min = function(a, b) local x, y = getmt(a).v, want(b, name, 1, "Min") return mk(function(k) return min(x[k], y[k]) end) end,
		Max = function(a, b) local x, y = getmt(a).v, want(b, name, 1, "Max") return mk(function(k) return max(x[k], y[k]) end) end,
	}
	local function get(v, k)
		if k == "Magnitude" or k == "magnitude" then return math.sqrt(dot(v, v)) end
		if k == "Unit" or k == "unit" then local m = math.sqrt(dot(v, v)) return mk(function(q) return v[q] / m end) end
		if k == "x" or k == "y" or k == "z" then return v[k:upper()] end
		return nil
	end
	V[name] = newtype(name, {
		ops = ops, methods = methods, get = get,
		str = function(v) local s = {} for i, k in keys do s[i] = g(v[k]) end return table.concat(s, ", ") end,
		eq = function(a, b) for _, k in keys do if a[k] ~= b[k] then return false end end return true end,
	})
end
vecops("Vector2", { "X", "Y" })
vecops("Vector3", { "X", "Y", "Z" })
Vector2.new = function(x, y) return V.Vector2({ X = num(x, 1, "new", 0), Y = num(y, 2, "new", 0) }) end
Vector2.zero, Vector2.one, Vector2.xAxis, Vector2.yAxis = Vector2.new(0, 0), Vector2.new(1, 1), Vector2.new(1, 0), Vector2.new(0, 1)
Vector3.new = function(x, y, z) return V.Vector3({ X = num(x, 1, "new", 0), Y = num(y, 2, "new", 0), Z = num(z, 3, "new", 0) }) end
Vector3.zero, Vector3.one = Vector3.new(0, 0, 0), Vector3.new(1, 1, 1)

-- A CFrame: its position, and the directions of its right, its top and its back.
local CFrame = {}
local function cross(a, b) return Vector3.new(a.Y * b.Z - a.Z * b.Y, a.Z * b.X - a.X * b.Z, a.X * b.Y - a.Y * b.X) end
local function cframe(p, x, y, z) return V.CFrame({ Position = p, XVector = x, YVector = y, ZVector = z }) end
local function turnOf(c, v) return c.XVector * v.X + c.YVector * v.Y + c.ZVector * v.Z end
V.CFrame = newtype("CFrame", {
	get = function(v, k)
		if k == "RightVector" then return v.XVector elseif k == "UpVector" then return v.YVector elseif k == "LookVector" then return -v.ZVector end
		if k == "X" or k == "Y" or k == "Z" then return v.Position[k] end
		return nil
	end,
	methods = { Inverse = function(u)
		local c = getmt(u).v
		local x, y, z, p = c.XVector, c.YVector, c.ZVector, c.Position
		return cframe(Vector3.new(-x:Dot(p), -y:Dot(p), -z:Dot(p)), Vector3.new(x.X, y.X, z.X), Vector3.new(x.Y, y.Y, z.Y), Vector3.new(x.Z, y.Z, z.Z))
	end },
	str = function(v) return `{tostring(v.Position)}, {tostring(v.XVector)}, {tostring(v.YVector)}, {tostring(v.ZVector)}` end,
	eq = function(a, b) return a.Position == b.Position and a.XVector == b.XVector and a.YVector == b.YVector end,
	ops = {
		__mul = function(a, b)
			local c = want(a, "CFrame", 1, "mul")
			if typeOf(b) == "Vector3" then return turnOf(c, b) + c.Position end
			local d = want(b, "CFrame", 2, "mul")
			return cframe(turnOf(c, d.Position) + c.Position, turnOf(c, d.XVector), turnOf(c, d.YVector), turnOf(c, d.ZVector))
		end,
		__add = function(a, b) local c = want(a, "CFrame", 1, "add") want(b, "Vector3", 2, "add") return cframe(c.Position + b, c.XVector, c.YVector, c.ZVector) end,
	},
})
CFrame.new = function(x, y, z)
	if typeOf(x) == "Vector3" and y ~= nil then fail("CFrame.new(position, lookAt) is the old one; use CFrame.lookAt") end
	return cframe(typeOf(x) == "Vector3" and x or Vector3.new(x, y, z), Vector3.new(1, 0, 0), Vector3.new(0, 1, 0), Vector3.new(0, 0, 1))
end
CFrame.identity = CFrame.new()
CFrame.lookAt = function(at, target)
	want(at, "Vector3", 1, "lookAt") want(target, "Vector3", 2, "lookAt")
	local z = (at - target).Unit
	local x = cross(Vector3.new(0, 1, 0), z).Unit
	return cframe(at, x, cross(z, x), z)
end
CFrame.fromAxisAngle = function(axis, angle)
	want(axis, "Vector3", 1, "fromAxisAngle")
	local k, sin, cos = axis.Unit, math.sin(angle), math.cos(angle)
	local function turn(v) return v * cos + cross(k, v) * sin + k * (k:Dot(v) * (1 - cos)) end
	return cframe(Vector3.zero, turn(Vector3.new(1, 0, 0)), turn(Vector3.new(0, 1, 0)), turn(Vector3.new(0, 0, 1)))
end

V.UDim = newtype("UDim", {
	str = function(v) return `{g(v.Scale)}, {v.Offset}` end,
	eq = function(a, b) return a.Scale == b.Scale and a.Offset == b.Offset end,
	ops = {
		__add = function(a, b) a, b = want(a, "UDim", 1, "add"), want(b, "UDim", 2, "add") return UDim.new(a.Scale + b.Scale, a.Offset + b.Offset) end,
		__sub = function(a, b) a, b = want(a, "UDim", 1, "sub"), want(b, "UDim", 2, "sub") return UDim.new(a.Scale - b.Scale, a.Offset - b.Offset) end,
		__unm = function(a) a = getmt(a).v return UDim.new(-a.Scale, -a.Offset) end,
	},
})
UDim.new = function(s, o) return V.UDim({ Scale = num(s, 1, "new", 0), Offset = int(num(o, 2, "new", 0)) }) end

local function udim2(sx, ox, sy, oy) return V.UDim2({ _a = sx, _b = int(ox), _c = sy, _d = int(oy) }) end
V.UDim2 = newtype("UDim2", {
	get = function(v, k)
		if k == "X" or k == "Width" then return UDim.new(v._a, v._b) end
		if k == "Y" or k == "Height" then return UDim.new(v._c, v._d) end
		return nil
	end,
	methods = {
		Lerp = function(a, b, t)
			local x, y = getmt(a).v, want(b, "UDim2", 1, "Lerp")
			t = num(t, 2, "Lerp")
			return udim2(x._a + (y._a - x._a) * t, round(x._b + (y._b - x._b) * t), x._c + (y._c - x._c) * t, round(x._d + (y._d - x._d) * t))
		end,
	},
	str = function(v) return `\{{g(v._a)}, {v._b}}, \{{g(v._c)}, {v._d}}` end,
	eq = function(a, b) return a._a == b._a and a._b == b._b and a._c == b._c and a._d == b._d end,
	ops = {
		__add = function(a, b) a, b = want(a, "UDim2", 1, "add"), want(b, "UDim2", 2, "add") return udim2(a._a + b._a, a._b + b._b, a._c + b._c, a._d + b._d) end,
		__sub = function(a, b) a, b = want(a, "UDim2", 1, "sub"), want(b, "UDim2", 2, "sub") return udim2(a._a - b._a, a._b - b._b, a._c - b._c, a._d - b._d) end,
		__unm = function(a) a = getmt(a).v return udim2(-a._a, -a._b, -a._c, -a._d) end,
	},
})
UDim2.new = function(a, b, c, d)
	if typeOf(a) == "UDim" then
		local x, y = getmt(a).v, b ~= nil and want(b, "UDim", 2, "new") or { Scale = 0, Offset = 0 }
		return udim2(x.Scale, x.Offset, y.Scale, y.Offset)
	end
	return udim2(num(a, 1, "new", 0), num(b, 2, "new", 0), num(c, 3, "new", 0), num(d, 4, "new", 0))
end
UDim2.fromScale = function(x, y) return udim2(num(x, 1, "fromScale", 0), 0, num(y, 2, "fromScale", 0), 0) end
UDim2.fromOffset = function(x, y) return udim2(0, num(x, 1, "fromOffset", 0), 0, num(y, 2, "fromOffset", 0)) end

V.Color3 = newtype("Color3", {
	get = function(v, k) if k == "r" or k == "g" or k == "b" then return v[k:upper()] end return nil end,
	methods = {
		Lerp = function(a, b, t)
			local x, y = getmt(a).v, want(b, "Color3", 1, "Lerp")
			t = num(t, 2, "Lerp")
			return Color3.new(x.R + (y.R - x.R) * t, x.G + (y.G - x.G) * t, x.B + (y.B - x.B) * t)
		end,
		ToHex = function(a) a = getmt(a).v local function c(x) return round(math.clamp(x, 0, 1) * 255) end return string.format("%02x%02x%02x", c(a.R), c(a.G), c(a.B)) end,
		ToHSV = function(a)
			a = getmt(a).v
			local hi, lo = max(a.R, a.G, a.B), min(a.R, a.G, a.B)
			local d, h = hi - lo, 0
			if d > 0 then
				if hi == a.R then h = ((a.G - a.B) / d) % 6 elseif hi == a.G then h = (a.B - a.R) / d + 2 else h = (a.R - a.G) / d + 4 end
			end
			return h / 6, hi > 0 and d / hi or 0, hi
		end,
	},
	str = function(v) return `{g(v.R)}, {g(v.G)}, {g(v.B)}` end,
	eq = function(a, b) return a.R == b.R and a.G == b.G and a.B == b.B end,
})
Color3.new = function(r, gg, b) return V.Color3({ R = num(r, 1, "new", 0), G = num(gg, 2, "new", 0), B = num(b, 3, "new", 0) }) end
Color3.fromRGB = function(r, gg, b) return V.Color3({ R = num(r, 1, "fromRGB", 0) / 255, G = num(gg, 2, "fromRGB", 0) / 255, B = num(b, 3, "fromRGB", 0) / 255 }) end
Color3.fromHex = function(s)
	if type(s) ~= "string" then fail("invalid argument #1 to 'fromHex' (string expected)") end
	local h = s:gsub("^#", "")
	if #h == 3 then h = h:gsub(".", "%0%0") end
	if #h ~= 6 or h:find("%X") then fail("Unable to convert characters to hex value") end
	return Color3.fromRGB(tonumber(h:sub(1, 2), 16), tonumber(h:sub(3, 4), 16), tonumber(h:sub(5, 6), 16))
end
Color3.fromHSV = function(h, s, v)
	h, s, v = num(h, 1, "fromHSV"), num(s, 2, "fromHSV"), num(v, 3, "fromHSV")
	local function f(n) local k = (n + h * 6) % 6 return v - v * s * max(0, min(k, 4 - k, 1)) end
	return Color3.new(f(5), f(3), f(1))
end

V.NumberRange = newtype("NumberRange", { str = function(v) return `{g(v.Min)} {g(v.Max)} ` end, eq = function(a, b) return a.Min == b.Min and a.Max == b.Max end })
local NumberRange = { new = function(a, b) a = num(a, 1, "new") b = num(b, 2, "new", a) if a > b then fail("NumberRange: invalid range") end return V.NumberRange({ Min = a, Max = b }) end }

V.Rect = newtype("Rect", {
	get = function(v, k)
		if k == "Width" then return v._c - v._a elseif k == "Height" then return v._d - v._b end
		if k == "Min" then return Vector2.new(v._a, v._b) elseif k == "Max" then return Vector2.new(v._c, v._d) end
		return nil
	end,
	str = function(v) return `{g(v._a)}, {g(v._b)}, {g(v._c)}, {g(v._d)}` end,
	eq = function(a, b) return a._a == b._a and a._b == b._b and a._c == b._c and a._d == b._d end,
})
Rect.new = function(a, b, c, d)
	if typeOf(a) == "Vector2" then local p, q = getmt(a).v, want(b, "Vector2", 2, "new") a, b, c, d = p.X, p.Y, q.X, q.Y end
	return V.Rect({ _a = num(a, 1, "new", 0), _b = num(b, 2, "new", 0), _c = num(c, 3, "new", 0), _d = num(d, 4, "new", 0) })
end

local function sequence(name, kpname, valname, checkval)
	V[kpname] = newtype(kpname, { str = function(v) return `{g(v.Time)} {tostring(v.Value)} ` end, eq = function(a, b) return a.Time == b.Time and a.Value == b.Value and a.Envelope == b.Envelope end })
	V[name] = newtype(name, {
		str = function(v) local s = "" for _, k in v.Keypoints do s ..= tostring(k) end return s end,
		eq = function(a, b)
			if #a.Keypoints ~= #b.Keypoints then return false end
			for i, k in a.Keypoints do if k ~= b.Keypoints[i] then return false end end
			return true
		end,
	})
	local KP, Seq = {}, {}
	KP.new = function(t, v, e)
		t = num(t, 1, "new")
		if t < 0 or t > 1 then fail(`{kpname}: time must be between 0 and 1`) end -- the client refuses it once it is in a sequence at the latest
		checkval(v, 2)
		return V[kpname]({ Time = t, Value = v, Envelope = valname == "number" and num(e, 3, "new", 0) or nil })
	end
	Seq.new = function(a, b)
		local kps
		if type(a) == "table" then
			kps = table.clone(a)
			for i, k in kps do if typeOf(k) ~= kpname then fail(`{name}.new(): table must be an array of {kpname}s`) end end
			if #kps < 2 then fail(`{name}: requires at least 2 keypoints`) end
			if #kps > 20 then fail(`{name}: exceeded maximum of 20 keypoints`) end
			if kps[1].Time ~= 0 then fail(`{name} must start at time=0.0`) end
			if kps[#kps].Time ~= 1 then fail(`{name} must end at time=1.0`) end
			for i = 2, #kps do if kps[i].Time < kps[i - 1].Time then fail(`{name}: all points must be ordered by time`) end end
		else
			checkval(a, 1)
			if b ~= nil then checkval(b, 2) end
			kps = { KP.new(0, a), KP.new(1, b == nil and a or b) }
		end
		return V[name]({ Keypoints = table.freeze(kps) })
	end
	return Seq, KP
end
local ColorSequence, ColorSequenceKeypoint = sequence("ColorSequence", "ColorSequenceKeypoint", "Color3", function(v, n) want(v, "Color3", n, "new") end)
local NumberSequence, NumberSequenceKeypoint = sequence("NumberSequence", "NumberSequenceKeypoint", "number", function(v, n) num(v, n, "new") end)

-- enums, strict: every name comes from the dump
local EnumTypes, Enum = {}, nil
local enumItem = newtype("EnumItem", {
	str = function(v) return `Enum.{tostring(v.EnumType)}.{v.Name}` end,
	methods = { IsA = function(u, n) return tostring(getmt(u).v.EnumType) == n end },
})
local enumType = newtype("Enum", {
	str = function(v) return v._name end,
	get = function(v, k) return v._items[k] end,
	methods = {
		GetEnumItems = function(u) return table.clone(getmt(u).v._list) end,
		FromName = function(u, n) return getmt(u).v._items[n] end,
		FromValue = function(u, n) return getmt(u).v._byValue[n] end,
	},
})
local function getEnum(name)
	local e = EnumTypes[name]
	if e or not Api.Enums[name] then return e end
	local v = { _name = name, _items = {}, _byValue = {}, _list = {} }
	e = enumType(v)
	EnumTypes[name] = e
	for n, x in Api.Enums[name]:gmatch("(%S+)=(%-?%d+)") do
		local item = v._byValue[tonumber(x)] -- a second name for a value is the item's old name
		if not item then
			item = enumItem({ Name = n, Value = tonumber(x), EnumType = e })
			v._byValue[tonumber(x)] = item
			table.insert(v._list, item)
		end
		v._items[n] = item
	end
	return e
end
Enum = newtype("Enums", { str = function() return "Enums" end, get = function(_, k) return getEnum(k) end, methods = { GetEnums = function() local l = {} for n in Api.Enums do table.insert(l, getEnum(n)) end return l end } })({})

-- fonts
local FontNames = {
	Legacy = { "LegacyArial", 400 }, Arial = { "Arimo", 400 }, ArialBold = { "Arimo", 700 }, Arimo = { "Arimo", 400 }, ArimoBold = { "Arimo", 700 },
	SourceSans = { "SourceSansPro", 400 }, SourceSansBold = { "SourceSansPro", 700 }, SourceSansLight = { "SourceSansPro", 300 }, SourceSansItalic = { "SourceSansPro", 400, "Italic" }, SourceSansSemibold = { "SourceSansPro", 600 },
	Gotham = { "GothamSSm", 400 }, GothamMedium = { "GothamSSm", 500 }, GothamBold = { "GothamSSm", 700 }, GothamBlack = { "GothamSSm", 900 },
	BuilderSans = { "BuilderSans", 400 }, BuilderSansMedium = { "BuilderSans", 500 }, BuilderSansBold = { "BuilderSans", 700 }, BuilderSansExtraBold = { "BuilderSans", 800 },
	Code = { "Inconsolata", 400 }, SciFi = { "Zekton", 400 }, Highway = { "HighwayGothic", 400 }, Arcade = { "PressStart2P", 400 }, Fantasy = { "Balthazar", 400 }, Antique = { "RomanAntique", 400 }, Cartoon = { "ComicNeueAngular", 400 }, Bodoni = { "AccanthisADFStd", 400 }, Garamond = { "Guru", 400 },
}
V.Font = newtype("Font", {
	get = function(v, k) if k == "Bold" then return v.Weight.Value >= 600 end return nil end,
	str = function(v) return `Font \{ Family = {v.Family}, Weight = {v.Weight.Name}, Style = {v.Style.Name} }` end,
	eq = function(a, b) return a.Family == b.Family and a.Weight == b.Weight and a.Style == b.Style end,
})
local function enumArg(v, etype, n, fname, default)
	if v == nil then return getEnum(etype)[default] end
	if typeOf(v) == "EnumItem" and tostring(v.EnumType) == etype then return v end
	if type(v) == "string" and getmt(getEnum(etype)).v._items[v] then return getmt(getEnum(etype)).v._items[v] end
	fail(`invalid argument #{n} to '{fname}' ({etype} expected, got {typeOf(v)})`)
end
local Font = {}
Font.new = function(family, weight, style)
	if type(family) ~= "string" then fail(`invalid argument #1 to 'new' (string expected, got {typeOf(family)})`) end
	return V.Font({ Family = family, Weight = enumArg(weight, "FontWeight", 2, "new", "Regular"), Style = enumArg(style, "FontStyle", 3, "new", "Normal") })
end
Font.fromEnum = function(e)
	if typeOf(e) ~= "EnumItem" then fail("invalid argument #1 to 'fromEnum' (Font expected)") end
	local f = FontNames[e.Name] or { e.Name, 400 }
	return Font.new(`rbxasset://fonts/families/{f[1]}.json`, getEnum("FontWeight"):FromValue(f[2]), f[3] and Enum.FontStyle[f[3]] or nil)
end
Font.fromName = function(n, w, s) if type(n) ~= "string" then fail("invalid argument #1 to 'fromName' (string expected)") end return Font.new(`rbxasset://fonts/families/{n}.json`, w, s) end
Font.fromId = function(id, w, s) return Font.new(`rbxassetid://{string.format("%d", num(id, 1, "fromId"))}`, w, s) end

V.TweenInfo = newtype("TweenInfo", { str = function(v) return `Time:{g(v.Time)} DelayTime:{g(v.DelayTime)} RepeatCount:{v.RepeatCount} Reverses:{tostring(v.Reverses)} EasingDirection:{v.EasingDirection.Name} EasingStyle:{v.EasingStyle.Name}` end })
local TweenInfo = { new = function(t, st, di, rep, rev, del)
	if rev ~= nil and type(rev) ~= "boolean" then fail("invalid argument #5 to 'new' (boolean expected)") end
	return V.TweenInfo({ Time = num(t, 1, "new", 1), EasingStyle = enumArg(st, "EasingStyle", 2, "new", "Quad"), EasingDirection = enumArg(di, "EasingDirection", 3, "new", "Out"),
		RepeatCount = int(num(rep, 4, "new", 0)), Reverses = rev or false, DelayTime = num(del, 6, "new", 0) })
end }
V.Content = newtype("Content", { str = function(v) return v.Uri or "" end, eq = function(a, b) return a.Uri == b.Uri end })
local Content = { fromUri = function(s) return V.Content({ Uri = s, SourceType = Enum.ContentSourceType.Uri }) end, fromAssetId = function(n) return V.Content({ Uri = `rbxassetid://{string.format("%d", n)}`, SourceType = Enum.ContentSourceType.Uri }) end, none = V.Content({ Uri = "", SourceType = Enum.ContentSourceType.None }) }

local Random = {}
V.Random = newtype("Random", { str = function() return "Random" end, methods = {
	NextNumber = function(u, a, b) local s = getmt(u).v s._s = (s._s * 1103515245 + 12345) % 2147483648 local r = s._s / 2147483648 if a then return a + (b - a) * r end return r end,
	NextInteger = function(u, a, b) if a > b then fail("invalid argument #2 to 'NextInteger' (interval is empty)") end return min(b, a + floor(u:NextNumber() * (b - a + 1))) end,
	Shuffle = function(u, t) for i = #t, 2, -1 do local j = u:NextInteger(1, i) t[i], t[j] = t[j], t[i] end end,
	NextUnitVector = function(u) local a = u:NextNumber() * 6.2831853 return Vector3.new(math.cos(a), math.sin(a), 0) end,
	Clone = function(u) return V.Random({ _s = getmt(u).v._s }) end,
} })
Random.new = function(seed) return V.Random({ _s = (seed or 1234567) % 2147483648 }) end

-- easing, as TweenService:GetValue
local In = {
	Linear = function(t) return t end, Sine = function(t) return 1 - math.cos(t * math.pi / 2) end,
	Quad = function(t) return t * t end, Cubic = function(t) return t ^ 3 end, Quart = function(t) return t ^ 4 end, Quint = function(t) return t ^ 5 end,
	Exponential = function(t) return t <= 0 and 0 or 2 ^ (10 * (t - 1)) end, Circular = function(t) return 1 - math.sqrt(max(0, 1 - t * t)) end,
	Back = function(t) return t * t * (2.70158 * t - 1.70158) end,
	Elastic = function(t) if t <= 0 then return 0 elseif t >= 1 then return 1 end return -(2 ^ (10 * (t - 1))) * math.sin((t - 1 - 0.075) * 2 * math.pi / 0.3) end,
	Bounce = function(t)
		t = 1 - t
		local n, d, r = 7.5625, 2.75, nil
		if t < 1 / d then r = n * t * t elseif t < 2 / d then t -= 1.5 / d r = n * t * t + 0.75 elseif t < 2.5 / d then t -= 2.25 / d r = n * t * t + 0.9375 else t -= 2.625 / d r = n * t * t + 0.984375 end
		return 1 - r
	end,
}
local function ease(t, style, dir)
	t = math.clamp(t, 0, 1)
	local f = In[style.Name]
	if dir.Name == "In" then return f(t) elseif dir.Name == "Out" then return 1 - f(1 - t) end
	if t < 0.5 then return f(t * 2) / 2 end
	return 1 - f((1 - t) * 2) / 2
end

local lerps = {
	number = function(a, b, t) return a + (b - a) * t end,
	boolean = function(a, b, t) return if t >= 1 then b else a end,
	UDim = function(a, b, t) return UDim.new(a.Scale + (b.Scale - a.Scale) * t, round(a.Offset + (b.Offset - a.Offset) * t)) end,
	Rect = function(a, b, t) local x, y = getmt(a).v, getmt(b).v return Rect.new(x._a + (y._a - x._a) * t, x._b + (y._b - x._b) * t, x._c + (y._c - x._c) * t, x._d + (y._d - x._d) * t) end,
}
for _, n in { "UDim2", "Vector2", "Vector3", "Color3" } do lerps[n] = function(a, b, t) return a:Lerp(b, t) end end

------------------------------------------------------------------------------------------------ classes
local Classes = {}
local function class(name)
	local c = Classes[name]
	if c then return c end
	local raw = Api.Classes[name]
	if not raw then return nil end
	local up = raw.s ~= "<<<ROOT>>>" and class(raw.s) or nil
	c = { name = name, up = up, creatable = raw.c, service = raw.v, props = {}, events = {}, methods = {}, hidden = {}, isa = { [name] = true }, defaults = {}, impl = {} }
	if up then
		for k, v in up.props do c.props[k] = v end
		for k in up.events do c.events[k] = true end
		for k in up.methods do c.methods[k] = true end
		for k in up.hidden do c.hidden[k] = true end
		for k in up.isa do c.isa[k] = true end
	end
	for k, s in raw.p do
		local kind, flags = s:match("^(.-)|(.*)$")
		c.props[k] = { name = k, kind = kind, off = flags:find("x") ~= nil, ro = flags:find("r") ~= nil, locked = flags:find("w") ~= nil, old = flags:find("d") ~= nil }
	end
	for k in raw.e:gmatch("%S+") do c.events[k] = true end
	for k in raw.m:gmatch("%S+") do c.methods[k] = true end
	for k in raw.x:gmatch("%S+") do c.hidden[k] = true end
	local function make(v, prop)
		if type(v) ~= "table" then return v end
		local t = v[1]
		if t == "Enum" then local e = getEnum(prop.kind:sub(3)) return e and (e:FromValue(v[2]) or e:GetEnumItems()[1]) end
		if t == "Font" then return Font.new(v[2], v[3], v[4]) end
		if t == "ColorSequence" then local k = {} for i = 2, #v do k[i - 1] = ColorSequenceKeypoint.new(v[i][1], Color3.new(v[i][2], v[i][3], v[i][4])) end return ColorSequence.new(k) end
		if t == "NumberSequence" then local k = {} for i = 2, #v do k[i - 1] = NumberSequenceKeypoint.new(v[i][1], v[i][2]) end return NumberSequence.new(k) end
		return ({ Vector2 = Vector2, Vector3 = Vector3, UDim = UDim, UDim2 = UDim2, Color3 = Color3, Rect = Rect, NumberRange = NumberRange })[t].new(table.unpack(v, 2))
	end
	for k, v in raw.d do if c.props[k] then c.defaults[k] = make(v, c.props[k]) end end
	Classes[name] = c
	return c
end
local GuiWatch = { AbsoluteSize = true, AbsolutePosition = true, AbsoluteRotation = true, TextBounds = true, AbsoluteContentSize = true, AbsoluteCanvasSize = true, AbsoluteWindowSize = true, TextFits = true }
local Families = {}
for f in Api.Families:gmatch("%S+") do Families[`rbxasset://fonts/families/{f}.json`] = true end
-- properties newer than many executors' clients or without a picture here
local Recent = { ["UIGradient.Type"] = 1, ["UIGradient.Scale"] = 1, ["UIGradient.TileMode"] = 1, ["UICorner.TopLeftRadius"] = 1, ["UICorner.TopRightRadius"] = 1, ["UICorner.BottomLeftRadius"] = 1, ["UICorner.BottomRightRadius"] = 1, ["UIStroke.BorderOffset"] = 1, ["UIStroke.BorderStrokePosition"] = 1, ["UIStroke.StrokeSizingMode"] = 1, ["UIStroke.ZIndex"] = 1 }

-- text: Inter's widths; TextSize is the height of a line, so one em is TextSize / 1.21
local FamilyWidth = { GothamSSm = 1.07, Montserrat = 1.07, BuilderSans = 0.94, SourceSansPro = 0.88 }
local function plain(s, rich)
	if rich then s = s:gsub("<br%s*/?>", "\n"):gsub("<[^<>]+>", ""):gsub("&lt;", "<"):gsub("&gt;", ">"):gsub("&quot;", '"'):gsub("&apos;", "'"):gsub("&amp;", "&") end
	return s
end
local function measure(text, size, font, limit, lineHeight)
	local f = getmt(font).v
	local tab = Api.Widths[f.Weight.Value] or Api.Widths[400]
	local k = size / tab[1] * (FamilyWidth[f.Family:match("(%w+)%.json$") or ""] or 1)
	local w = tab[2]
	local function width(s) local x = 0 if utf8.len(s) then for _, c in utf8.codes(s) do x += w[c] or (c >= 0x1100 and 2048 or 1240) end else x = #s * 1240 end return x * k end
	local widest, lines = 0, 0
	for _, para in string.split(text, "\n") do
		local x = width(para)
		if limit and x > limit + 0.01 then
			local cur, space = 0, width(" ")
			lines += 1
			for i, word in string.split(para, " ") do
				local ww = width(word)
				if cur > 0 and cur + space + ww > limit then widest = max(widest, cur) lines += 1 cur = ww else cur += (i > 1 and cur > 0 and space or 0) + ww end
				while cur > limit do lines += 1 widest = limit cur -= limit end
			end
			widest = max(widest, cur)
		else lines += 1 widest = max(widest, x) end
	end
	return widest, lines * size * (lineHeight or 1), lines
end

-- JSON
local esc = { ['"'] = '\\"', ["\\"] = "\\\\", ["\n"] = "\\n", ["\r"] = "\\r", ["\t"] = "\\t" }
local function quote(s) return '"' .. s:gsub('[%c"\\]', function(c) return esc[c] or string.format("\\u%04x", c:byte()) end) .. '"' end
local function encode(v, seen)
	local t = type(v)
	if t == "string" then return quote(v) elseif t == "number" then return (v ~= v or v == huge or v == -huge) and "null" or (v % 1 == 0 and abs(v) < 1e15 and string.format("%d", v) or string.format("%.14g", v)) elseif t == "boolean" then return tostring(v) elseif t == "table" then
		seen = seen or {}
		if seen[v] then error("tables cannot be cyclic", 0) end
		seen[v] = true
		local out = {}
		if #v > 0 or next(v) == nil then
			for i, x in ipairs(v) do out[i] = encode(x, seen) end
			seen[v] = nil
			return "[" .. table.concat(out, ",") .. "]"
		end
		for k, x in v do table.insert(out, quote(tostring(k)) .. ":" .. encode(x, seen)) end
		table.sort(out)
		seen[v] = nil
		return "{" .. table.concat(out, ",") .. "}"
	end
	return t == "nil" and "null" or quote(tostring(v))
end
local function decode(s)
	local i = 1
	local function bad() error("Can't parse JSON", 0) end
	local function ws() i = s:find("%S", i) or #s + 1 end
	local value
	local function str()
		local out = {}
		i += 1
		while true do
			local j = s:find('["\\]', i) or bad()
			table.insert(out, s:sub(i, j - 1))
			if s:sub(j, j) == '"' then i = j + 1 return table.concat(out) end
			local c = s:sub(j + 1, j + 1)
			if c == "u" then
				local cp = tonumber(s:sub(j + 2, j + 5), 16) or bad()
				i = j + 6
				if cp >= 0xD800 and cp < 0xDC00 and s:sub(i, i + 1) == "\\u" then cp = 0x10000 + (cp - 0xD800) * 1024 + (tonumber(s:sub(i + 2, i + 5), 16) - 0xDC00) i += 6 end
				table.insert(out, utf8.char(cp))
			else table.insert(out, ({ n = "\n", t = "\t", r = "\r", b = "\b", f = "\f" })[c] or c) i = j + 2 end
		end
	end
	function value()
		ws()
		local c = s:sub(i, i)
		if c == "{" then
			local t = {}
			i += 1 ws()
			if s:sub(i, i) == "}" then i += 1 return t end
			while true do
				ws() if s:sub(i, i) ~= '"' then bad() end
				local k = str()
				ws() if s:sub(i, i) ~= ":" then bad() end
				i += 1 t[k] = value() ws()
				local d = s:sub(i, i) i += 1
				if d == "}" then return t elseif d ~= "," then bad() end
			end
		elseif c == "[" then
			local t, n = {}, 0
			i += 1 ws()
			if s:sub(i, i) == "]" then i += 1 return t end
			while true do
				n += 1 t[n] = value() ws()
				local d = s:sub(i, i) i += 1
				if d == "]" then return t elseif d ~= "," then bad() end
			end
		elseif c == '"' then return str() end
		for w, v in { ["true"] = true, ["false"] = false } do if s:sub(i, i + #w - 1) == w then i += #w return v end end
		if s:sub(i, i + 3) == "null" then i += 4 return nil end
		local n = s:match("^-?%d+%.?%d*[eE]?[+-]?%d*", i) or bad()
		i += #n
		return tonumber(n) or bad()
	end
	local v = value()
	ws()
	if i <= #s then bad() end
	return v
end
local B64 = "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/"
local function base64(s)
	local out = {}
	for i = 1, #s, 3 do
		local a, b, c = s:byte(i, i + 2)
		local n = a * 65536 + (b or 0) * 256 + (c or 0)
		local p, q, r, t = n // 262144 + 1, n // 4096 % 64 + 1, n // 64 % 64 + 1, n % 64 + 1
		table.insert(out, B64:sub(p, p) .. B64:sub(q, q) .. (b and B64:sub(r, r) or "=") .. (c and B64:sub(t, t) or "="))
	end
	return table.concat(out)
end

------------------------------------------------------------------------------------------------ one client
local StandIn = {
	typeOf = typeOf, encode = encode, decode = decode, base64 = base64, measure = measure, HERE = HERE,
	Types = { Vector2 = Vector2, UDim2 = UDim2, Color3 = Color3, Enum = Enum },
}
local Defaults = {
	viewport = { 1600, 900 }, fps = 60, inset = 58, notch = { 0, 0, 0, 0 }, touch = false, keyboard = 0.42, reducedMotion = false, signals = "deferred", studio = false,
	player = { Name = "Player", DisplayName = "Player", UserId = 1 }, placeId = 1234567891, gameId = 1234567890, jobId = "00000000-0000-0000-0000-000000000000",
	product = { Name = "Test Game", Description = "", Creator = { Name = "Test Group", CreatorType = "Group", Id = 1, CreatorTargetId = 1 }, IconImageAssetId = 1, PriceInRobux = 0 },
	latency = 0.15, images = "ok", imageLatency = 0.1, ping = 42, epoch = 1798321260, executor = "full", executorName = "Bench", coreGui = true, serverPlayers = 18, maxPlayers = 24, http = {}, files = {}, thumbnails = "ok",
}

function StandIn.new(options)
	local opt = table.clone(Defaults)
	for k, v in options or {} do if Defaults[k] ~= nil then opt[k] = v end end
	local B = { opt = opt, errors = {}, logs = {}, lints = {}, requests = {}, clipboard = nil, files = {}, folders = {}, out = print, time = 0, frame = 0 }
	local R = {} -- record of an instance: getmt(ud).r
	local nextId = 0
	local stat = { created = 0, byClass = {}, tweens = 0, tweensLive = 0, writes = 0, same = 0, frames = 0, byProp = {}, worst = 0, worstAt = 0, worstBy = {}, dead = 0, deadAt = nil, cpu = 0, cpuWorst = 0, maxSteppers = 0, connects = 0 }
	B.stat = stat
	local cur, curN = {}, 0 -- this frame's property writes
	local all = setmetatable({}, { __mode = "k" }) -- every record the script made, weak
	local conns = {} -- live connections
	local quiet = 0 -- above 0 while the bench itself is acting
	local layoutDirty, layoutFrame = true, 0
	local treeAt, pass = 0, 0 -- counts changes of the tree, and layout passes
	local watchers = {} -- records whose computed properties are listened to

	function B.lint(msg, at)
		local k = msg
		if not B.lints[k] then B.lints[k] = at or where(3) table.insert(B.lints, k) end
	end
	local lint = B.lint

	------------------------------------------------------------ scheduler
	local queue, qhead, depth = {}, 1, 0
	local timers, seq = {}, 0
	local flushing = false
	local function report(err, th, what)
		local e = { at = B.time, error = tostring(err), trace = th and debug.traceback(th) or debug.traceback(), what = what }
		table.insert(B.errors, e)
		B.out(encode({ t = "error", at = e.at, error = e.error, trace = e.trace, what = what }))
	end
	local function resume(th, ...)
		if coroutine.status(th) ~= "suspended" then return end
		local ok, err = coroutine.resume(th, ...)
		if not ok then report(err, th) end
	end
	local qtail = 0
	local function enqueue(d, fn, ...) qtail += 1 queue[qtail] = { d, fn, ... } end
	local function flush()
		if flushing then return end
		flushing = true
		while qhead <= qtail do
			local q = queue[qhead]
			queue[qhead] = nil
			qhead += 1
			depth = q[1]
			q[2](table.unpack(q, 3, table.maxn(q)))
		end
		table.clear(queue)
		qhead, qtail, depth, flushing = 1, 0, 0, false
	end
	B.flush = flush
	local function timer(delay, fn)
		seq += 1
		local t = { due = B.time + max(delay or 0, 0), seq = seq, frame = B.frame, fn = fn }
		table.insert(timers, t)
		return t
	end
	B.after = timer
	local function sleep(n) local th = coroutine.running() timer(n, function() resume(th) end) return coroutine.yield() end
	local function thread(f, fname)
		if type(f) == "thread" then return f end
		if type(f) ~= "function" then fail(`invalid argument #1 to '{fname}' (function or thread expected)`) end
		return coroutine.create(f)
	end
	local waiting = setmetatable({}, { __mode = "k" }) -- thread -> its timer
	local task = {
		spawn = function(f, ...) local th = thread(f, "spawn") resume(th, ...) return th end,
		defer = function(f, ...) local th = thread(f, "defer") local a = table.pack(...) enqueue(depth, function() resume(th, table.unpack(a, 1, a.n)) end) return th end,
		delay = function(n, f, ...)
			if n ~= nil and type(n) ~= "number" then fail("invalid argument #1 to 'delay' (number expected)") end
			local th, a = thread(f, "delay"), table.pack(...)
			waiting[th] = timer(n, function() waiting[th] = nil resume(th, table.unpack(a, 1, a.n)) end)
			waiting[th].at = where(3)
			return th
		end,
		wait = function(n)
			if n ~= nil and type(n) ~= "number" then fail("invalid argument #1 to 'wait' (number expected)") end
			local th, t0 = coroutine.running(), B.time
			waiting[th] = timer(n, function() waiting[th] = nil resume(th, max(B.time - t0, n or 0)) end)
			waiting[th].at = where(3)
			return coroutine.yield()
		end,
		cancel = function(th)
			if type(th) ~= "thread" then fail("invalid argument #1 to 'cancel' (thread expected)") end
			local st = coroutine.status(th)
			if st == "running" or st == "normal" then fail("cannot cancel thread") end
			local t = waiting[th]
			if t then t.fn = nil waiting[th] = nil end
			if st == "suspended" then coroutine.close(th) end
		end,
		synchronize = function() end, desynchronize = function() end,
	}

	------------------------------------------------------------ signals
	local connMeta, signalMeta = {}, {}
	local function disconnect(c) if c.on then c.on = false conns[c] = nil local s = c.sig for i, x in s.list do if x == c then s.list = table.clone(s.list) table.remove(s.list, i) break end end end end
	local wrapConn = newtype("RBXScriptConnection", {
		str = function() return "Connection" end, get = function(v, k) if k == "Connected" then return v._c.on end return nil end,
		methods = { Disconnect = function(u) disconnect(getmt(u).v._c) end, disconnect = function(u) disconnect(getmt(u).v._c) end },
	})
	local function connect(sig, fn, once)
		if type(fn) ~= "function" then fail("Attempt to connect failed: Passed value is not a function") end
		local c = { sig = sig, fn = fn, once = once, on = true, at = where(3), quiet = quiet > 0 }
		if sig.owner and sig.owner.dead then c.on = false return wrapConn({ _c = c }) end -- signals of a destroyed instance never fire
		sig.list = table.clone(sig.list)
		table.insert(sig.list, c)
		conns[c] = true
		stat.connects += 1
		return wrapConn({ _c = c })
	end
	local wrapSignal = newtype("RBXScriptSignal", {
		str = function(v) return `Signal {v._s.name}` end,
		methods = {
			Connect = function(u, f) return connect(getmt(u).v._s, f) end,
			Once = function(u, f) return connect(getmt(u).v._s, f, true) end,
			ConnectParallel = function(u, f) return connect(getmt(u).v._s, f) end,
			Wait = function(u)
				local th = coroutine.running()
				connect(getmt(u).v._s, function(...) resume(th, ...) end, true)
				return coroutine.yield()
			end,
		},
	})
	local function newSignal(name, owner) local s = { name = name, owner = owner, list = {} } s.ud = wrapSignal({ _s = s }) return s end
	local function fireSig(s, ...)
		for _, c in s.list do
			if c.on then
				if c.once then disconnect(c) end
				if opt.signals == "immediate" then
					local th = coroutine.create(c.fn)
					resume(th, ...)
				else
					if depth >= 10 then report(`Maximum event re-entrancy depth exceeded for {s.name}`, nil, "event") return end
					local fn, a = c.fn, table.pack(...)
					-- a handler disconnected by hand before its turn is dropped; one cut by Destroy still runs
					enqueue(depth + 1, function() if c.on or c.once or c.cut then resume(coroutine.create(fn), table.unpack(a, 1, a.n)) end end)
				end
			end
		end
	end

	------------------------------------------------------------ instances
	local wrap, setProp, getProp, setParent, destroy, childNamed
	local Methods = {} -- [class][name] = function(rec, ...)
	local function fullName(r)
		local s, p = r.p.Name, r.parent
		while p and p.c.name ~= "DataModel" do s = p.p.Name .. "." .. s p = p.parent end
		return s
	end
	B.fullName = fullName
	local function rec(u) if type(u) ~= "userdata" then return nil end local m = getmt(u) return m and m.r end
	B.rec = rec
	local function fire(r, name, ...) local s = r.sig and r.sig[name] if s then fireSig(s, ...) end end
	B.fire = fire
	local function signal(r, name)
		r.sig = r.sig or {}
		local s = r.sig[name]
		if not s then s = newSignal(name, r) r.sig[name] = s end
		return s
	end
	local function changed(r, k)
		local sig = r.sig
		if not sig then return end
		local s = sig["@" .. k]
		if s then fireSig(s) end
		if sig.Changed then fireSig(sig.Changed, k) end
	end
	local function touch(r) -- its picture must be sent again
		r.fresh = false
		local c = r.c.isa
		while c.UIComponent and r.parent do r = r.parent r.fresh = false c = r.c.isa end
	end
	local NoLayout = { BackgroundColor3 = true, BackgroundTransparency = true, BorderColor3 = true, ImageColor3 = true, ImageTransparency = true, TextColor3 = true, TextTransparency = true, Color = true, Transparency = true,
		Offset = true, GroupTransparency = true, GroupColor3 = true, Image = true, ImageRectOffset = true, ImageRectSize = true, ZIndex = true, Thickness = true, CornerRadius = true, Active = true, AutoButtonColor = true, TextStrokeColor3 = true, TextStrokeTransparency = true, Enabled = true }
	local function bound(cname, k, impl)
		return function(u, ...)
			local r = rec(u)
			if not r then fail(`Expected ':' not '.' calling member function {k}`) end
			return impl(r, ...)
		end
	end
	local impls = {} -- [class][method], this client's own
	local function method(c, k)
		local impl = impls[c]
		if not impl then impl = {} impls[c] = impl end
		local f = impl[k]
		if f then return f end
		local q = c
		while q do
			local m = Methods[q.name]
			if m and m[k] then f = bound(q.name, k, m[k]) impl[k] = f return f end
			q = q.up
		end
		return nil
	end
	local computed = {}
	local function index(u, k)
		local r = getmt(u).r
		local c = r.c
		local d = c.props[k]
		if d and not d.off then
			if quiet == 0 and B.window then B.window.reads = (B.window.reads or 0) + 1 end
			if computed[k] then return computed[k](r) end
			if k == "Parent" then return r.parent and r.parent.ud end
			return r.p[k]
		end
		local f = method(c, k)
		if f then return f end
		if c.events[k] then return signal(r, k).ud end
		local kid = childNamed(r, k)
		if kid then return kid.ud end
		if c.methods[k] then lint(`{c.name}:{k}() is real but not modelled here`) return function() fail(`bench: {c.name}:{k}() is not modelled`) end end
		if d or c.hidden[k] then fail(`The current thread cannot access '{k}' (lacking capability RobloxScript)`) end
		fail(`{tostring(k)} is not a valid member of {c.name} "{fullName(r)}"`)
	end
	local numeric = { float = true, double = true, int = true, int64 = true }
	local function convert(r, k, d, v)
		local kind, t = d.kind, typeOf(v)
		local function wrong(exp) fail(`Unable to assign property {k}. {exp} expected, got {t}`) end
		if numeric[kind] then
			if t ~= "number" then wrong("number") end
			if v ~= v or v == huge or v == -huge then lint(`{r.c.name}.{k} was set to {tostring(v)}`) end
			return if kind == "int" or kind == "int64" then int(v) else v
		elseif kind == "string" then if t == "number" then return tostring(v) end if t ~= "string" then wrong("string") end return v
		elseif kind == "bool" then if t ~= "boolean" then wrong("boolean") end return v
		elseif kind == "ContentId" then if t ~= "string" then wrong("ContentId") end return v
		elseif kind:sub(1, 2) == "E:" then
			local e = getmt(getEnum(kind:sub(3))).v
			local item = if t == "string" then e._items[v] elseif t == "number" then e._byValue[v] elseif t == "EnumItem" and v.EnumType == getEnum(kind:sub(3)) then v else nil
			if not item then
				if t == "EnumItem" then fail(`Unable to assign property {k}. EnumItem of type {kind:sub(3)} expected, got an EnumItem of type {tostring(v.EnumType)}`) end
				fail(`Invalid value "{tostring(v)}" for enum {kind:sub(3)}`)
			end
			return item
		elseif kind:sub(1, 2) == "C:" then
			if v == nil then return nil end
			if t ~= "Instance" or not rec(v).c.isa[kind:sub(3)] then wrong(kind:sub(3)) end
			return v
		end
		if t ~= kind then wrong(kind) end
		return v
	end
	local alias = {
		Font = function(r, v) if r.p.FontFace then r.p.FontFace = Font.fromEnum(v) changed(r, "FontFace") end end,
		CornerRadius = function(r, v) for _, q in { "TopLeftRadius", "TopRightRadius", "BottomLeftRadius", "BottomRightRadius" } do r.p[q] = v end end,
		TopLeftRadius = function(r, v) r.p.CornerRadius = v end,
		IgnoreGuiInset = function(r, v) r.p.ScreenInsets = if v then Enum.ScreenInsets.DeviceSafeInsets else Enum.ScreenInsets.CoreUISafeInsets end,
		ScreenInsets = function(r, v) r.p.IgnoreGuiInset = v ~= Enum.ScreenInsets.CoreUISafeInsets and v ~= Enum.ScreenInsets.TopbarSafeInsets end,
		Image = function(r, v) r.p.ImageContent = Content.fromUri(v) B.request(v, r) end,
		ImageContent = function(r, v) r.p.Image = getmt(v).v.Uri or "" B.request(r.p.Image, r) end,
		TextWrap = function(r, v) r.p.TextWrapped = v end, TextWrapped = function(r, v) r.p.TextWrap = v end,
		Text = function(r, v)
			if not utf8.len(v) then lint(`{r.c.name}.Text was given bytes that are not UTF-8`) end
			if r.c.name == "TextBox" then r.p.CursorPosition = r.focused and #v + 1 or -1 end
		end,
		FontFace = function(r, v) local f = getmt(v).v.Family if not Families[f] and not f:find("^rbxassetid://%d+$") then lint(`font family {f} is not one of Roblox's documented built-in families`) end end,
		ClipsDescendants = function(r, v) if r.c.name == "CanvasGroup" and not v then r.p.ClipsDescendants = true lint("CanvasGroup always clips; ClipsDescendants = false does nothing") end end,
		TextSize = function(r, v) if v > 100 then r.p.TextSize = 100 lint("TextSize above 100 is cut to 100") elseif v < 1 then r.p.TextSize = 1 end end,
	}
	function B.live_(r) while r.parent do r = r.parent end return r == B.game end
	function B.shown(r) -- would a change here be drawn?
		local c = r.c.isa
		if not (c.GuiObject or c.UIComponent) then return false end
		while r do
			if r.p.Visible == false or r.c.name == "ScreenGui" and r.p.Enabled == false then return false end
			if r == B.game then return true end
			r = r.parent
		end
		return false
	end
	function setProp(r, k, v, how)
		local d = r.c.props[k]
		if not d or d.off then
			if r.c.events[k] or method(r.c, k) or r.c.methods[k] then fail(`{k} is not a valid member of {r.c.name} "{fullName(r)}"`) end
			if d or r.c.hidden[k] then fail(`The current thread cannot access '{k}' (lacking capability RobloxScript)`) end
			fail(`{tostring(k)} is not a valid member of {r.c.name} "{fullName(r)}"`)
		end
		if k == "Parent" then
			if v ~= nil and not rec(v) then fail(`invalid argument #3 to 'newindex' (Instance expected, got {typeOf(v)})`) end
			return setParent(r, rec(v))
		end
		if d.ro then fail(`Unable to assign property {k}. Property is read only`) end
		if d.locked then fail(`The current thread cannot write '{k}' (lacking capability RobloxScript)`) end
		v = convert(r, k, d, v)
		local id = r.c.name .. "." .. k
		if d.old then lint(`{id} is deprecated`) end
		if Recent[id] then lint(`{id} is a recent property; old clients may not have it`) end
		if quiet == 0 then
			curN += 1
			cur[id] = (cur[id] or 0) + 1
			if B.window then
				local w = B.window
				w.live = (w.live or 0) + (B.live_(r) and 1 or 0)
			end
			if r.dead then stat.dead += 1 stat.deadAt = stat.deadAt or `{id} at {where(3)}` end
		end
		if quiet == 0 and B.window and r.p[k] ~= v and B.shown(r) then B.window.drew = B.frame end
		if r.p[k] == v then if quiet == 0 then stat.same += 1 if B.window then B.window.same = (B.window.same or 0) + 1 end stat.sameBy = stat.sameBy or {} stat.sameBy[id] = (stat.sameBy[id] or 0) + 1 end return end
		r.p[k] = v
		if alias[k] then alias[k](r, v) end
		if not NoLayout[k] then layoutDirty = true end
		touch(r)
		changed(r, k)
	end
	local lastRec, lastName
	local function newindex(u, k, v)
		setProp(getmt(u).r, k, v)
	end
	local function instStr(u) return getmt(u).r.p.Name end
	local function instEq(a, b) return getmt(a).r == getmt(b).r end
	function wrap(r)
		local u = newproxy(true)
		local m = getmt(u)
		m.T, m.r, m.__index, m.__newindex, m.__tostring, m.__eq = "Instance", r, index, newindex, instStr, instEq
		return u
	end
	local function create(name, parent, props)
		local c = class(name)
		nextId += 1
		local r = { c = c, p = table.clone(c.defaults), kids = {}, id = nextId, fresh = false }
		r.p.Name, r.p.ClassName = name, name
		if r.p.Archivable == nil then r.p.Archivable = true end
		if c.isa.PVInstance then
			for _, k in { "CFrame", "WorldPivot" } do if c.props[k] then r.p[k] = r.p[k] or CFrame.identity end end
			if c.isa.BasePart then r.p.Size = r.p.Size or Vector3.new(4, 1.2, 2) end
		end
		r.ud = wrap(r)
		if parent then r.parent = parent table.insert(parent.kids, r) end
		for k, v in props or {} do r.p[k] = v end
		return r
	end
	B.create = create
	function childNamed(r, k) for _, x in r.kids do if x.p.Name == k then return x end end return nil end
	local function descend(r, fn) for _, x in table.clone(r.kids) do fn(x) descend(x, fn) end end
	local function hasAncestorSig(r, name) while r do if r.sig and r.sig[name] then return true end r = r.parent end return false end
	function setParent(r, p)
		if r.dead then fail(`The Parent property of {r.p.Name} is locked, current parent: NULL, new parent {p and p.p.Name or "NULL"}`) end
		if r.c.service or r.c.name == "DataModel" or r.fixed then fail(`The Parent property of {r.p.Name} is locked, current parent: {r.parent and r.parent.p.Name or "NULL"}, new parent {p and p.p.Name or "NULL"}`) end
		if p == r.parent then return end
		if p and p.dead then lint("something was parented into a destroyed instance") end
		if p and p.c.name == "CoreGui" and not opt.coreGui then fail("The current thread cannot access 'CoreGui' (lacking capability RobloxScript)") end
		local q = p
		while q do if q == r then fail(`Attempt to set parent of {fullName(r)} to {fullName(p)} would result in circular reference`) end q = q.parent end
		local old = r.parent
		if old then
			local i = table.find(old.kids, r)
			if i then table.remove(old.kids, i) end
			if r.c.isa.UIComponent then touch(old) old.fresh = false end
			if hasAncestorSig(old, "DescendantRemoving") then
				local a = old
				while a do fire(a, "DescendantRemoving", r.ud) descend(r, function(x) fire(a, "DescendantRemoving", x.ud) end) a = a.parent end
			end
		end
		r.parent = p
		if p then table.insert(p.kids, r) end
		layoutDirty = true
		if r.c.isa.UIComponent then treeAt += 1 end
		touch(r)
		if old then fire(old, "ChildRemoved", r.ud) end
		if p then
			fire(p, "ChildAdded", r.ud)
			if hasAncestorSig(p, "DescendantAdded") then
				local a = p
				while a do fire(a, "DescendantAdded", r.ud) descend(r, function(x) fire(a, "DescendantAdded", x.ud) end) a = a.parent end
			end
		end
		changed(r, "Parent")
		fire(r, "AncestryChanged", r.ud, p and p.ud)
		descend(r, function(x) fire(x, "AncestryChanged", r.ud, p and p.ud) end)
	end
	function destroy(r)
		if r.dead then return end
		if r.fixed or r.c.service then fail(`The Parent property of {r.p.Name} is locked`) end
		fire(r, "Destroying")
		setParent(r, nil)
		r.dead = true
		if B.focus == r then B.blurBox(false) end
		if r.sig then
			for _, s in r.sig do for _, c in s.list do c.on, c.cut = false, true conns[c] = nil end s.list = {} end
			r.sig = nil
		end
		watchers[r] = nil
		for _, x in table.clone(r.kids) do destroy(x) end
	end
	local function find(r, n, deep)
		if type(n) ~= "string" then fail(`Argument 1 missing or nil`) end
		for _, x in r.kids do if x.p.Name == n then return x end end
		if deep then for _, x in r.kids do local y = find(x, n, true) if y then return y end end end
		return nil
	end
	local function clone(r, parent)
		local c = create(r.c.name, parent, r.p)
		if r.attr then c.attr = table.clone(r.attr) end
		if c.p.Image then B.request(c.p.Image, c) end
		if quiet == 0 then all[c] = true stat.created += 1 stat.byClass[r.c.name] = (stat.byClass[r.c.name] or 0) + 1 end
		for _, x in r.kids do if x.p.Archivable ~= false then clone(x, c) end end
		return c
	end
	local function opt1(r) return r and r.ud end
	Methods.Instance = {
		FindFirstChild = function(r, n, deep) return opt1(find(r, n, deep)) end,
		FindFirstChildOfClass = function(r, n) for _, x in r.kids do if x.c.name == n then return x.ud end end return nil end,
		FindFirstChildWhichIsA = function(r, n, deep)
			for _, x in r.kids do if x.c.isa[n] then return x.ud end end
			if deep then for _, x in r.kids do local y = Methods.Instance.FindFirstChildWhichIsA(x, n, true) if y then return y end end end
			return nil
		end,
		FindFirstAncestor = function(r, n) r = r.parent while r do if r.p.Name == n then return r.ud end r = r.parent end return nil end,
		FindFirstAncestorOfClass = function(r, n) r = r.parent while r do if r.c.name == n then return r.ud end r = r.parent end return nil end,
		FindFirstAncestorWhichIsA = function(r, n) r = r.parent while r do if r.c.isa[n] then return r.ud end r = r.parent end return nil end,
		WaitForChild = function(r, n, limit)
			local t0 = B.time
			while true do
				local x = find(r, n)
				if x then return x.ud end
				if limit and B.time - t0 >= limit then return nil end
				if not limit and B.time - t0 > 5 then lint(`Infinite yield possible on '{fullName(r)}:WaitForChild("{n}")'`) end
				sleep(0)
			end
		end,
		GetChildren = function(r) local t = {} for i, x in r.kids do t[i] = x.ud end return t end,
		GetDescendants = function(r) local t = {} descend(r, function(x) table.insert(t, x.ud) end) return t end,
		IsA = function(r, n) return r.c.isa[n] == true end,
		IsDescendantOf = function(r, a) local q = rec(a) r = r.parent while r do if r == q then return true end r = r.parent end return a == nil end,
		IsAncestorOf = function(r, a) local q = rec(a) or fail("Argument 1 missing or nil") q = q.parent while q do if q == r then return true end q = q.parent end return false end,
		GetFullName = function(r) return fullName(r) end,
		Destroy = function(r) destroy(r) end,
		Remove = function(r) lint("Instance:Remove() is deprecated") setParent(r, nil) end,
		ClearAllChildren = function(r) for _, x in table.clone(r.kids) do destroy(x) end end,
		Clone = function(r) if r.p.Archivable == false then return nil end return clone(r).ud end,
		GetPropertyChangedSignal = function(r, k)
			local d = r.c.props[k]
			if not d or d.off then fail(`{tostring(k)} is not a valid property name.`) end
			if GuiWatch[k] and not watchers[r] then quiet += 1 B.layout() watchers[r] = true B.look(r, true) quiet -= 1 end
			return signal(r, "@" .. k).ud
		end,
		GetAttribute = function(r, k) return r.attr and r.attr[k] end,
		GetAttributes = function(r) return table.clone(r.attr or {}) end,
		SetAttribute = function(r, k, v)
			if type(k) ~= "string" or not k:find("^[%w_%-%./ ]+$") then fail("Attribute name contains invalid characters") end
			local t = typeOf(v)
			if t == "table" or t == "function" or t == "Instance" or t == "thread" then fail(`Attribute value type {t} is not supported`) end
			r.attr = r.attr or {}
			if r.attr[k] == v then return end
			r.attr[k] = v
			fire(r, "AttributeChanged", k)
			fire(r, "#" .. k)
		end,
		GetAttributeChangedSignal = function(r, k) return signal(r, "#" .. k).ud end,
		AddTag = function(r, t) r.tags = r.tags or {} r.tags[t] = true end, HasTag = function(r, t) return r.tags ~= nil and r.tags[t] == true end,
		RemoveTag = function(r, t) if r.tags then r.tags[t] = nil end end, GetTags = function(r) local o = {} for t in r.tags or {} do table.insert(o, t) end return o end,
		GetDebugId = function(r) return `0_{r.id}` end,
		IsPropertyModified = function(r, k) return r.p[k] ~= r.c.defaults[k] end,
	}
	Methods.PVInstance = { GetPivot = function(r) return r.p.CFrame or r.p.PrimaryPart and r.p.PrimaryPart.CFrame or r.p.WorldPivot end }
	Methods.Model = { GetExtentsSize = function(r) -- of parts that aren't turned
		local low, high
		descend(r, function(x)
			if not x.c.isa.BasePart then return end
			local at, half = x.p.CFrame.Position, x.p.Size / 2
			low, high = low and low:Min(at - half) or at - half, high and high:Max(at + half) or at + half
		end)
		return low and high - low or Vector3.zero
	end }
	Methods.BindableEvent = { Fire = function(r, ...) fire(r, "Event", ...) end }
	local Instance = {
		new = function(name, parent)
			if type(name) ~= "string" then fail(`invalid argument #1 to 'new' (string expected, got {typeOf(name)})`) end
			local c = class(name)
			if not c then
				if (` {Api.OtherClasses} `):find(` {name} `, 1, true) then fail(`bench: Instance.new("{name}") is real but not modelled`) end
				fail(`Unable to create an Instance of type "{name}"`)
			end
			if not c.creatable or c.service then fail(`Unable to create an Instance of type "{name}"`) end
			if parent ~= nil and not rec(parent) then fail(`invalid argument #2 to 'new' (Instance expected, got {typeOf(parent)})`) end
			local r = create(name)
			all[r] = true
			stat.created += 1
			stat.byClass[name] = (stat.byClass[name] or 0) + 1
			if parent then lint("Instance.new with a parent as second argument lays out on every later property (slow)") setParent(r, rec(parent)) end
			return r.ud
		end,
		fromExisting = function(u) return clone(rec(u)).ud end,
	}

	------------------------------------------------------------ the tree of services
	local Game = create("DataModel", nil, { Name = "Game", PlaceId = opt.placeId, GameId = opt.gameId, JobId = opt.jobId, PlaceVersion = 1, CreatorId = 1, CreatorType = Enum.CreatorType.Group, PrivateServerId = "", PrivateServerOwnerId = 0 })
	Game.fixed = true
	local services = {}
	local function service(n)
		local s = services[n]
		if s then return s end
		if not class(n) then return nil end
		s = create(n, Game)
		s.fixed = true
		services[n] = s
		return s
	end
	B.game = Game
	local Workspace, Players, UIS, Gui, Light, RunS, TweenS, StatsS, CoreG = service("Workspace"), service("Players"), service("UserInputService"), service("GuiService"), service("Lighting"), service("RunService"), service("TweenService"), service("Stats"), service("CoreGui")
	Workspace.p.Name = "Workspace"
	local Camera = create("Camera", Workspace, { ViewportSize = Vector2.new(table.unpack(opt.viewport)), FieldOfView = 70 })
	Workspace.p.CurrentCamera = Camera.ud
	Workspace.p.DistributedGameTime = 0
	local Player = create("Player", Players, opt.player)
	Player.p.Name, Player.p.DisplayName, Player.p.UserId, Player.p.AccountAge = opt.player.Name, opt.player.DisplayName or opt.player.Name, opt.player.UserId, 900
	Player.fixed = true
	local PlayerGui = create("PlayerGui", Player, { Name = "PlayerGui" })
	create("PlayerScripts", Player) create("Backpack", Player)
	Players.p.LocalPlayer, Players.p.MaxPlayers = Player.ud, opt.maxPlayers
	local Hui = create("Folder", CoreG, { Name = "HiddenUI" })
	Hui.fixed = true
	local crowd = {}
	for i = 2, opt.serverPlayers do crowd[i] = create("Player", Players, { Name = `Player{i}`, DisplayName = `Player{i}`, UserId = i, AccountAge = 100 }) crowd[i].fixed = true end
	local bootTime = 300 -- how long the client was open before the script
	Methods.Player = { GetNetworkPing = function() return opt.ping / 1000 end, GetMouse = function() fail("bench: Player:GetMouse() is not modelled") end, Kick = function(_, m) lint(`Player:Kick("{tostring(m)}") was called`) end, IsInGroup = function() sleep(opt.latency) return false end, GetJoinData = function() return {} end }
	Methods.Teams = {
		GetTeams = function(r) local t = {} for _, x in r.kids do if x.c.name == "Team" then table.insert(t, x.ud) end end return t end,
	}
	Methods.Players = {
		GetPlayers = function(r) local t = {} for _, x in r.kids do if x.c.name == "Player" then table.insert(t, x.ud) end end return t end,
		GetPlayerByUserId = function(r, id) for _, x in r.kids do if x.p.UserId == id then return x.ud end end return nil end,
		GetUserThumbnailAsync = function(_, id, t, s)
			if typeOf(t) ~= "EnumItem" or typeOf(s) ~= "EnumItem" then fail("Unable to cast to ThumbnailType/ThumbnailSize") end
			if opt.thumbnails == "hang" then return coroutine.yield() end
			sleep(opt.latency)
			if opt.thumbnails == "fail" then fail("Players:GetUserThumbnailAsync() failed: HTTP 429 (Too Many Requests)") end
			local wh = s.Name:match("%d+")
			return `rbxthumb://type={t.Name == "HeadShot" and "AvatarHeadShot" or "Avatar"}&id={id}&w={wh}&h={wh}`, true
		end,
		GetNameFromUserIdAsync = function(_, id) sleep(opt.latency) return `User{id}` end,
	}
	Methods.DataModel = {
		GetService = function(_, n)
			if type(n) ~= "string" then fail("Argument 1 missing or nil") end
			local s = service(n)
			if s and (s.c.service or n == "Workspace") then return s.ud end
			if (` {Api.Services} `):find(` {n} `, 1, true) then fail(`bench: service {n} is real but not modelled`) end
			fail(`'{n}' is not a valid Service name`)
		end,
		FindService = function(_, n) return opt1(services[n]) end,
		IsLoaded = function() return true end, BindToClose = function() fail("BindToClose can only be called on the server") end,
		HttpGet = function(_, url) return B.http(url) end, HttpGetAsync = function(_, url) return B.http(url) end,
		GetObjects = function(_, id) if id == "rbxassetid://900" then return { { Texture = "rbxassetid://101", IsA = function(_, k) return k == "Decal" end } } end error("bench: nothing to load at " .. tostring(id)) end,
	}
	Methods.DataModel.service = Methods.DataModel.GetService
	Game.p.Workspace = Workspace.ud
	function B.http(url)
		if type(url) ~= "string" then fail("invalid argument #1 to 'HttpGet' (string expected)") end
		table.insert(B.requests, { at = B.time, url = url })
		local a = opt.http[url]
		if type(a) == "function" then a = a(url) end
		if a == "hang" then return coroutine.yield() end
		local d = type(a) == "table" and a.delay or opt.latency
		sleep(d)
		if type(a) == "table" then if a.fail then fail(a.fail) end a = a.body end
		if a == nil then lint(`request to {url}, which the scenario does not answer`) fail("HTTP 404 (Not Found)") end
		return a
	end

	-- pictures: asked for once, then there after a while (or never)
	local pictures = {}
	function B.request(id, r)
		if id == "" or type(id) ~= "string" then return nil end
		local p = pictures[id]
		if not p then
			local how = opt.images
			if type(how) == "table" then how = how[id] or how.default or "ok" end
			local known = id:find("^rbxassetid://%d+$") or id:find("^rbxthumb://") or id:find("^rbxasset://") or id:find("^https?://www%.roblox%.com/asset") or id:find("^rbxgameasset://")
			if not known then how = "fail" lint(`picture address "{id:sub(1, 60)}" is not a form Roblox loads`) end
			p = { state = "loading", who = {} }
			pictures[id] = p
			if id:find("^rbxasset://bench/") then if B.files[id:sub(18)] then p.state = "ok" else p.state = "fail" end
			elseif how ~= "hang" then timer(opt.imageLatency, function()
				p.state = how == "ok" and "ok" or "fail"
				for x in p.who do if x.p.Image == id then x.p.IsLoaded = p.state == "ok" touch(x) changed(x, "IsLoaded") end end
				p.who = {}
			end) end
		end
		if r then r.p.IsLoaded = p.state == "ok" if p.state == "loading" then p.who[r] = true end end
		return p
	end
	Methods.ContentProvider = {
		PreloadAsync = function(_, list, cb)
			if type(list) ~= "table" then fail("Unable to cast value to Objects") end
			local ids = {}
			local function add(x)
				if type(x) == "string" then table.insert(ids, x) return end
				local r = rec(x) or fail("Unable to cast value to Object")
				for _, k in { "Image", "SoundId", "Texture" } do if r.p[k] and r.p[k] ~= "" then table.insert(ids, r.p[k]) end end
				for _, q in r.kids do add(q.ud) end
			end
			for _, x in list do add(x) end
			if #ids == 0 then return end
			for _, id in ids do B.request(id) end
			for _, id in ids do
				local p = pictures[id]
				while p and p.state == "loading" do sleep(0) end
				if cb then resume(coroutine.create(cb), id, p and p.state == "ok" and Enum.AssetFetchStatus.Success or Enum.AssetFetchStatus.Failure) end
			end
		end,
		GetAssetFetchStatus = function(_, id) local p = pictures[id] return Enum.AssetFetchStatus[p and ({ ok = "Success", fail = "Failure", loading = "Loading" })[p.state] or "None"] end,
	}
	services.ContentProvider = nil
	service("ContentProvider").p.RequestQueueSize = 0

	Methods.MarketplaceService = { GetProductInfo = function(_, id)
		if opt.product == "hang" then return coroutine.yield() end
		sleep(opt.latency)
		if opt.product == "fail" then fail("MarketplaceService:GetProductInfo() failed because HTTP 429 (Too Many Requests)") end
		num(id, 1, "GetProductInfo")
		return decode(encode(opt.product))
	end }
	Methods.MarketplaceService.GetProductInfoAsync = Methods.MarketplaceService.GetProductInfo

	local binds = {}
	Methods.RunService = {
		IsStudio = function() return opt.studio end, IsClient = function() return true end, IsServer = function() return false end, IsRunning = function() return true end, IsEdit = function() return false end, IsRunMode = function() return false end,
		BindToRenderStep = function(_, n, pr, f)
			if type(n) ~= "string" or type(f) ~= "function" then fail("invalid argument to 'BindToRenderStep'") end
			table.insert(binds, { n = n, pr = typeOf(pr) == "EnumItem" and pr.Value or num(pr, 2, "BindToRenderStep"), f = f, at = where(3) })
			table.sort(binds, function(a, b) return a.pr < b.pr end)
		end,
		UnbindFromRenderStep = function(_, n)
			local hit = false
			for i = #binds, 1, -1 do if binds[i].n == n then table.remove(binds, i) hit = true end end
			if not hit then lint(`RunService:UnbindFromRenderStep removed no functions with name {n}`) end
		end,
	}

	------------------------------------------------------------ tweens
	local tweens, owner = {}, setmetatable({}, { __mode = "k" }) -- owner[record][property] = tween
	Methods.TweenService = {
		GetValue = function(_, a, st, di) return ease(num(a, 1, "GetValue"), enumArg(st, "EasingStyle", 2, "GetValue"), enumArg(di, "EasingDirection", 3, "GetValue")) end,
		Create = function(_, inst, info, goals)
			local r = rec(inst) or fail(`Argument 1 missing or nil`)
			if typeOf(info) ~= "TweenInfo" then fail("Unable to cast value to TweenInfo") end
			if type(goals) ~= "table" then fail("Unable to cast value to Dictionary") end
			for k, v in goals do
				local d = r.c.props[k]
				if not d or d.off or d.ro then fail(`TweenService:Create no property named '{tostring(k)}' for object '{r.p.Name}'`) end
				local a, b = typeOf(index(r.ud, k)), typeOf(v)
				if a ~= b then fail(`TweenService:Create property named '{k}' cannot be tweened due to type mismatch (property is a '{a}', but given type is '{b}')`) end
				if not lerps[a] and a ~= "EnumItem" then fail(`TweenService:Create property named '{k}' cannot be tweened due to type '{a}'`) end
				if (d.kind == "int" or d.kind == "int64") then lint(`{r.c.name}.{k} is a whole number; tweening it jumps`) end
			end
			stat.tweens += 1
			local t = create("Tween", nil, { TweenInfo = info, Instance = inst, PlaybackState = Enum.PlaybackState.Begin })
			t.goals, t.target, t.info, t.pos = table.clone(goals), r, getmt(info).v, 0
			return t.ud
		end,
	}
	local function stopTween(t, state)
		tweens[t] = nil
		local o = owner[t.target]
		if o then for k in t.goals do if o[k] == t then o[k] = nil end end end
		t.p.PlaybackState = Enum.PlaybackState[state]
		changed(t, "PlaybackState")
		fire(t, "Completed", t.p.PlaybackState)
	end
	Methods.Tween = {
		Play = function(t)
			if tweens[t] then return end
			if t.p.PlaybackState ~= Enum.PlaybackState.Paused then t.pos, t.from = 0, nil end
			tweens[t] = true
			t.p.PlaybackState = t.info.DelayTime > 0 and Enum.PlaybackState.Delayed or Enum.PlaybackState.Playing
		end,
		Pause = function(t) if tweens[t] then tweens[t] = nil t.p.PlaybackState = Enum.PlaybackState.Paused end end,
		Cancel = function(t) if tweens[t] or t.p.PlaybackState == Enum.PlaybackState.Paused then stopTween(t, "Cancelled") end t.pos, t.from = 0, nil end,
	}
	local function stepTweens(dt)
		local live = {}
		for t in tweens do table.insert(live, t) end
		table.sort(live, function(a, b) return a.id < b.id end)
		stat.tweensLive = max(stat.tweensLive, #live)
		for _, t in live do
			if not tweens[t] then continue end
			local i = t.info
			t.pos += dt
			local e = t.pos - i.DelayTime
			if e < 0 then continue end
			if not t.from then
				t.from = {}
				t.p.PlaybackState = Enum.PlaybackState.Playing
				local o = owner[t.target] or {}
				owner[t.target] = o
				for k in t.goals do
					if o[k] and o[k] ~= t and tweens[o[k]] then stopTween(o[k], "Cancelled") end
					o[k] = t
					t.from[k] = index(t.target.ud, k)
				end
			end
			local len = max(i.Time, 1e-6)
			local one = i.Reverses and len * 2 or len
			local rounds = i.RepeatCount < 0 and huge or i.RepeatCount + 1
			local done = e >= one * rounds
			local x = done and one or e % one
			local a = x > len and (one - x) / len or x / len
			if done and i.Reverses then a = 0 end
			a = ease(a, i.EasingStyle, i.EasingDirection)
			for k, goal in t.goals do
				local f = lerps[typeOf(goal)]
				local v = if a == 1 or not f then goal elseif a == 0 then t.from[k] else f(t.from[k], goal, a)
				local ok, err = pcall(setProp, t.target, k, v, "tween")
				if not ok then report(err, nil, "tween") end
			end
			if done then stopTween(t, "Completed") end
		end
	end

	------------------------------------------------------------ other services
	Methods.GuiService = {
		GetGuiInset = function() return Vector2.new(0, opt.inset), Vector2.new(0, 0) end, IsTenFootInterface = function() return false end,
		GetInsetArea = function(_, e) local v = Camera.p.ViewportSize return if e == Enum.ScreenInsets.CoreUISafeInsets then Rect.new(0, 0, v.X, v.Y - opt.inset) else Rect.new(0, -opt.inset, v.X, v.Y - opt.inset) end,
		Select = function(r, u) r.ud.SelectedObject = u end, SetMenuIsOpen = nil,
	}
	Gui.p.ReducedMotionEnabled, Gui.p.PreferredTransparency, Gui.p.MenuIsOpen, Gui.p.TopbarInset = opt.reducedMotion, opt.preferredTransparency or 1, false, Rect.new(0, 0, opt.viewport[1], opt.inset)
	alias.SelectedObject = function(r, v) if r.lastSel and not rec(r.lastSel).dead then fire(rec(r.lastSel), "SelectionLost") end r.lastSel = v if v then fire(rec(v), "SelectionGained") end end
	local mouse = Vector2.new(opt.viewport[1] - 5, opt.viewport[2] - 5)
	B.lastInput = opt.touch and Enum.UserInputType.Touch or Enum.UserInputType.MouseMovement
	UIS.p.TouchEnabled, UIS.p.KeyboardEnabled, UIS.p.MouseEnabled, UIS.p.GamepadEnabled, UIS.p.VREnabled = opt.touch, not opt.touch, not opt.touch, false, false
	UIS.p.OnScreenKeyboardVisible, UIS.p.OnScreenKeyboardSize, UIS.p.OnScreenKeyboardPosition = false, Vector2.zero, Vector2.zero
	UIS.p.MouseIconEnabled = true
	if class("UserInputService").props.PreferredInput then UIS.p.PreferredInput = opt.touch and Enum.PreferredInput.Touch or Enum.PreferredInput.KeyboardAndMouse end
	local keysDown = {}
	Methods.UserInputService = {
		GetMouseLocation = function() return mouse end, GetLastInputType = function() return B.lastInput end, GetFocusedTextBox = function() return opt1(B.focus) end,
		IsKeyDown = function(_, k) return keysDown[k] == true end, IsMouseButtonPressed = function() return B.pressed ~= nil end, GetConnectedGamepads = function() return {} end, GetGamepadConnected = function() return false end,
		GetMouseDelta = function() return Vector2.zero end, GetStringForKeyCode = function(_, k) return k.Name end, IsGamepadButtonDown = function() return false end, GetKeysPressed = function() return {} end, GetMouseButtonsPressed = function() return {} end,
		GetPlatform = function() return opt.touch and Enum.Platform.IOS or Enum.Platform.Windows end,
	}
	Methods.ContextActionService = { BindAction = function() lint("ContextActionService:BindAction is accepted but never fires here") end, UnbindAction = function() end, BindActionAtPriority = function() end }
	local function textSize(text, size, font, w) return measure(text, size, font, w) end
	Methods.TextService = {
		GetTextSize = function(_, text, size, font, box)
			local f = Font.fromEnum(enumArg(font, "Font", 3, "GetTextSize"))
			local b = want(box, "Vector2", 4, "GetTextSize")
			local w, h = textSize(text, num(size, 2, "GetTextSize"), f, b.X)
			return Vector2.new(math.ceil(w), min(h, b.Y > 0 and b.Y or h))
		end,
		GetTextBoundsAsync = function(_, p)
			local r = rec(p)
			if not r or r.c.name ~= "GetTextBoundsParams" then fail("Unable to cast value to GetTextBoundsParams") end
			sleep(0)
			local w, h = textSize(plain(r.p.Text or "", r.p.RichText), r.p.Size or 20, r.p.Font or Font.fromEnum(Enum.Font.SourceSans), (r.p.Width or 0) > 0 and r.p.Width or nil)
			return Vector2.new(w, h)
		end,
	}
	Methods.HttpService = {
		JSONEncode = function(_, v) local ok, s = pcall(encode, v) if not ok then fail(s) end return s end,
		JSONDecode = function(_, s) if type(s) ~= "string" then fail("Can't parse JSON") end local ok, v = pcall(decode, s) if not ok then fail(v) end return v end,
		GenerateGUID = function(_, wrapIt) B.guid = (B.guid or 0) + 1 local s = string.format("%08X-0000-4000-8000-%012X", B.guid * 2654435, B.guid) return if wrapIt == false then s else `\{{s}}` end,
		UrlEncode = function(_, s) return (s:gsub("[^%w%-_%.~]", function(c) return string.format("%%%02X", c:byte()) end)) end,
		GetAsync = function() fail("Http requests can only be executed by game server") end, RequestAsync = function() fail("Http requests can only be executed by game server") end,
	}
	Methods.StarterGui = { SetCore = function(_, n) lint(`StarterGui:SetCore("{tostring(n)}") is accepted, nothing is shown`) end, GetCore = function() return nil end, GetCoreGuiEnabled = function() return true end, SetCoreGuiEnabled = function() end }
	Methods.Debris = { AddItem = function(_, u, n) timer(n or 10, function() destroy(rec(u)) end) end }
	Methods.Sound = { Play = function() end, Stop = function() end, Pause = function() end, Resume = function() end }
	Methods.SoundService = { PlayLocalSound = function() end }
	Methods.CollectionService = { AddTag = function(_, u, t) Methods.Instance.AddTag(rec(u), t) end, HasTag = function(_, u, t) return Methods.Instance.HasTag(rec(u), t) end, GetTagged = function() return {} end }
	Methods.Workspace = { GetServerTimeNow = function() return opt.epoch + B.time end, GetRealPhysicsFPS = function() return 60 end }
	Methods.LocalizationService = { GetCountryRegionForPlayerAsync = function() sleep(opt.latency) return "GB" end }
	local net = create("StatsItem", StatsS, { Name = "Network" })
	local items = create("StatsItem", net, { Name = "ServerStatsItem" })
	local dataPing = create("StatsItem", items, { Name = "Data Ping" })
	create("StatsItem", create("StatsItem", StatsS, { Name = "PerformanceStats" }), { Name = "Ping" })
	Methods.StatsItem = { GetValue = function(r) return (r == dataPing or r.p.Name == "Ping") and opt.ping or 0 end, GetValueString = function(r) return r == dataPing and string.format("%.2f (0%% CV)", opt.ping) or "0" end }
	Methods.Stats = { GetTotalMemoryUsageMb = function() return 900 end }

	------------------------------------------------------------ layout
	-- the layout objects of an instance, found once until its children change
	local Mods = { UIListLayout = true, UIGridLayout = true, UIPageLayout = true, UITableLayout = true, UIFlexItem = true, UIPadding = true, UIScale = true, UISizeConstraint = true, UIAspectRatioConstraint = true }
	local function mod(r, name)
		if not Mods[name] then for _, x in r.kids do if x.c.name == name then return x.p, x end end return nil end
		local m = r.mods
		if not m or r.modsN ~= #r.kids or r.modsAt ~= treeAt then
			m = {}
			for _, x in r.kids do if Mods[x.c.name] and not m[x.c.name] then m[x.c.name] = x end end
			r.mods, r.modsN, r.modsAt = m, #r.kids, treeAt
		end
		local x = m[name]
		if x then return x.p, x end
		return nil
	end
	local function inset(pad, w, h, s)
		if not pad then return 0, 0, 0, 0 end
		local function u(d, n) d = getmt(d).v return d.Scale * n + d.Offset * s end
		return u(pad.PaddingLeft, w), u(pad.PaddingTop, h), u(pad.PaddingRight, w), u(pad.PaddingBottom, h)
	end
	local function shownText(r)
		local p = r.p
		if r.c.name == "TextBox" and p.Text == "" then return p.PlaceholderText end
		return plain(p.Text, p.RichText)
	end
	local sizeOf
	local function listed(r, l)
		local items = {}
		for i, x in r.kids do if x.c.isa.GuiObject and x.p.Visible then table.insert(items, { x, i }) end end
		if l.SortOrder == Enum.SortOrder.LayoutOrder then
			table.sort(items, function(a, b) if a[1].p.LayoutOrder ~= b[1].p.LayoutOrder then return a[1].p.LayoutOrder < b[1].p.LayoutOrder end return a[2] < b[2] end)
		else table.sort(items, function(a, b) if a[1].p.Name ~= b[1].p.Name then return a[1].p.Name < b[1].p.Name end return a[2] < b[2] end) end
		return items
	end
	local function content(r, w, h, s) -- how big the inside of r is, for AutomaticSize; w,h = inner size to measure in
		local l = mod(r, "UIListLayout")
		local cw, ch = 0, 0
		if r.p.Text and r.p.FontFace then
			local tw, th = measure(shownText(r), r.p.TextSize * s, r.p.FontFace, r.p.TextWrapped and w > 0 and w or nil, r.p.LineHeight)
			cw, ch = math.ceil(tw), th
		end
		if l then
			local along, n = 0, 0
			local horizontal = l.FillDirection == Enum.FillDirection.Horizontal
			local pd = getmt(l.Padding).v
			local gap = pd.Scale * (horizontal and w or h) + pd.Offset * s
			for _, it in listed(r, l) do
				local a, b = sizeOf(it[1], w, h, s)
				if horizontal then along += a ch = max(ch, b) else along += b cw = max(cw, a) end
				n += 1
			end
			along += max(0, n - 1) * gap
			if horizontal then cw = max(cw, along) else ch = max(ch, along) end
		else
			for _, x in r.kids do
				if x.c.isa.GuiObject and x.p.Visible then
					local a, b = sizeOf(x, w, h, s)
					local q, an = getmt(x.p.Position).v, getmt(x.p.AnchorPoint).v
					cw = max(cw, q._b * s - an.X * a + a) ch = max(ch, q._d * s - an.Y * b + b)
				end
			end
		end
		return cw, ch
	end
	local function sizeOf_(r, pw, ph, s)
		local p = r.p
		local z = getmt(p.Size).v
		local rw, rh = pw, ph
		if p.SizeConstraint == Enum.SizeConstraint.RelativeXX then rh = pw elseif p.SizeConstraint == Enum.SizeConstraint.RelativeYY then rw = ph end
		local own = mod(r, "UIScale")
		local k = own and max(0, own.Scale) or 1
		local w, h = (rw * z._a + z._b * s) * k, (rh * z._c + z._d * s) * k
		if p.AutomaticSize ~= Enum.AutomaticSize.None then
			local ins = s * k
			local l, t, rr, b = inset(mod(r, "UIPadding"), w, h, ins)
			local ax, ay = p.AutomaticSize ~= Enum.AutomaticSize.Y, p.AutomaticSize ~= Enum.AutomaticSize.X
			local cw, ch = content(r, ax and 0 or w - l - rr, ay and 0 or h - t - b, ins)
			if ax then w = max(w, cw + l + rr) end
			if ay then h = max(h, ch + t + b) end
		end
		local lim = mod(r, "UISizeConstraint")
		if lim then
			local a, b = getmt(lim.MinSize).v, getmt(lim.MaxSize).v
			w = max(min(w, b.X * s * k), a.X * s * k) h = max(min(h, b.Y * s * k), a.Y * s * k)
		end
		local ar = mod(r, "UIAspectRatioConstraint")
		if ar and ar.AspectRatio > 0 and w > 0 and h > 0 then
			local q = ar.AspectRatio
			if ar.AspectType == Enum.AspectType.ScaleWithParentSize then w, h = pw * k, ph * k end
			if ar.AspectType == Enum.AspectType.FitWithinMaxSize or ar.AspectType == Enum.AspectType.ScaleWithParentSize then
				if w / h > q then w = h * q else h = w / q end
			elseif ar.DominantAxis == Enum.DominantAxis.Width then h = w / q else w = h * q end
		end
		return max(w, 0), max(h, 0), s * k
	end
	function sizeOf(r, pw, ph, s) -- the same question is asked many times in one pass
		local q = r.asked
		if q and q[1] == pass and q[2] == pw and q[3] == ph and q[4] == s then return q[5], q[6], q[7] end
		local w, h, k = sizeOf_(r, pw, ph, s)
		r.asked = { pass, pw, ph, s, w, h, k }
		return w, h, k
	end
	-- a turned ancestor gives a matrix {cos, sin, tx, ty} from layout space to the screen
	local function turn(m, deg, cx, cy)
		local a = math.rad(deg)
		local c, s = math.cos(a), math.sin(a)
		local t = { c, s, cx - c * cx + s * cy, cy - s * cx - c * cy }
		if not m then return t end
		return { m[1] * t[1] - m[2] * t[2], m[2] * t[1] + m[1] * t[2], m[1] * t[3] - m[2] * t[4] + m[3], m[2] * t[3] + m[1] * t[4] + m[4] }
	end
	local place
	local function inside(r, x, y, w, h, s, m, rot)
		local pad = mod(r, "UIPadding")
		local l, t, rr, b = inset(pad, w, h, s)
		x += l y += t w -= l + rr h -= t + b
		if r.c.name == "ScrollingFrame" then
			local cs, cp = getmt(r.p.CanvasSize).v, getmt(r.p.CanvasPosition).v
			local W, H = w * cs._a + cs._b * s, h * cs._c + cs._d * s
			if r.p.AutomaticCanvasSize ~= Enum.AutomaticSize.None then
				local cw, ch = content(r, w, h, s)
				if r.p.AutomaticCanvasSize ~= Enum.AutomaticSize.Y then W = max(W, cw) end
				if r.p.AutomaticCanvasSize ~= Enum.AutomaticSize.X then H = max(H, ch) end
			end
			r.canvas = { W, H }
			x -= cp.X y -= cp.Y w, h = max(w, W), max(h, H)
		end
		local list = mod(r, "UIListLayout")
		local grid = mod(r, "UIGridLayout")
		if mod(r, "UIPageLayout") or mod(r, "UITableLayout") or mod(r, "UIFlexItem") then lint("UIPageLayout, UITableLayout and UIFlexItem are not modelled") end
		if list or grid then
			local items = listed(r, list or grid)
			local pos, along, cross = {}, 0, 0
			if list then
				if list.Wraps or list.HorizontalFlex ~= Enum.UIFlexAlignment.None or list.VerticalFlex ~= Enum.UIFlexAlignment.None then lint("UIListLayout.Wraps and Flex are not modelled") end
				local hz = list.FillDirection == Enum.FillDirection.Horizontal
				local pd = getmt(list.Padding).v
				local gap = pd.Scale * (hz and w or h) + pd.Offset * s
				local sz = {}
				for i, it in items do sz[i] = { sizeOf(it[1], w, h, s) } along += (hz and sz[i][1] or sz[i][2]) + (i > 1 and gap or 0) cross = max(cross, hz and sz[i][2] or sz[i][1]) end
				local HA, VA = list.HorizontalAlignment.Name, list.VerticalAlignment.Name
				local fx = HA == "Center" and 0.5 or HA == "Right" and 1 or 0
				local fy = VA == "Center" and 0.5 or VA == "Bottom" and 1 or 0
				local at = hz and x + (w - along) * fx or y + (h - along) * fy
				for i, it in items do
					if hz then pos[it[1]] = { at, y + (h - sz[i][2]) * fy } at += sz[i][1] + gap else pos[it[1]] = { x + (w - sz[i][1]) * fx, at } at += sz[i][2] + gap end
				end
				r.contentSize = hz and { along, cross } or { cross, along }
				local _, lr = mod(r, "UIListLayout")
				lr.contentSize = r.contentSize
			else
				local c, pd = getmt(grid.CellSize).v, getmt(grid.CellPadding).v
				local cw, ch, gx, gy = c._a * w + c._b * s, c._c * h + c._d * s, pd._a * w + pd._b * s, pd._c * h + pd._d * s
				local per = max(1, floor((w + gx + 0.01) / (cw + gx)))
				if grid.FillDirectionMaxCells > 0 then per = min(per, grid.FillDirectionMaxCells) end
				for i, it in items do pos[it[1]] = { x + (i - 1) % per * (cw + gx), y + floor((i - 1) / per) * (ch + gy), cw, ch } end
			end
			for _, q in r.kids do if q.c.isa.GuiObject then place(q, x, y, w, h, s, m, rot, pos[q]) end end
		else
			for _, q in r.kids do if q.c.isa.GuiObject then place(q, x, y, w, h, s, m, rot) end end
		end
	end
	function place(r, px, py, pw, ph, s, m, rot, at)
		local p = r.p
		local w, h, ins = sizeOf(r, pw, ph, s)
		local x, y
		if at then x, y = at[1], at[2] if at[3] then w, h = at[3], at[4] end else
			local q, a = getmt(p.Position).v, getmt(p.AnchorPoint).v
			x, y = px + pw * q._a + q._b * s - a.X * w, py + ph * q._c + q._d * s - a.Y * h
		end
		if p.Rotation ~= 0 then m = turn(m, p.Rotation, x + w / 2, y + h / 2) rot += p.Rotation end
		local b = r.box
		if not b or b[1] ~= x or b[2] ~= y or b[3] ~= w or b[4] ~= h or b[5] ~= ins then r.box = { x, y, w, h, ins } r.fresh = false end
		r.m, r.rot = m, rot
		inside(r, x, y, w, h, ins, m, rot)
	end
	local function absPos(r)
		local b = r.box
		if not r.m then return b[1], b[2] end
		local cx, cy = b[1] + b[3] / 2, b[2] + b[4] / 2
		return r.m[1] * cx - r.m[2] * cy + r.m[3] - b[3] / 2, r.m[2] * cx + r.m[1] * cy + r.m[4] - b[4] / 2
	end
	local function screens(all_)
		local out = {}
		for _, root in { CoreG, PlayerGui } do descend(root, function(x) if x.c.name == "ScreenGui" and (all_ or x.p.Enabled) then table.insert(out, x) end end) end
		for i, x in out do x.nth = i end
		table.sort(out, function(a, b) if a.p.DisplayOrder ~= b.p.DisplayOrder then return a.p.DisplayOrder < b.p.DisplayOrder end return a.nth < b.nth end)
		return out
	end
	local function layout()
		if not layoutDirty then return end
		layoutDirty = false
		pass += 1
		if B.window and not B.framing and quiet == 0 then B.window.forced = (B.window.forced or 0) + 1 end
		local v = getmt(Camera.p.ViewportSize).v
		for _, sg in screens(true) do
			local y, h = 0, v.Y - opt.inset
			if sg.p.IgnoreGuiInset then y, h = -opt.inset, v.Y end
			local x, w = 0, v.X
			if sg.p.ScreenInsets ~= Enum.ScreenInsets.None then -- the notch and the home bar: left, top, right, bottom
				local n = opt.notch
				x, w, y, h = n[1], w - n[1] - n[3], y + n[2], h - n[2] - n[4]
			end
			sg.box, sg.rot = { x, y, w, h, 1 }, 0
			local own = mod(sg, "UIScale")
			inside(sg, x, y, w, h, own and own.Scale or 1, nil, 0)
		end
		for r in watchers do B.look(r) end
	end
	function B.look(r, first) -- compares the computed properties somebody listens to
		local prev, now, b = r.seen or {}, {}, r.box
		if b then
			local x, y = absPos(r)
			now.AbsoluteSize, now.AbsolutePosition, now.AbsoluteRotation = `{b[3]},{b[4]}`, `{x},{y}`, r.rot
			if r.p.FontFace then now.TextBounds = tostring(computed.TextBounds(r)) end
			if r.canvas then now.AbsoluteCanvasSize = `{r.canvas[1]},{r.canvas[2]}` end
		end
		if r.contentSize then now.AbsoluteContentSize = `{r.contentSize[1]},{r.contentSize[2]}` end
		r.seen = now
		if not first then for k, q in now do if prev[k] ~= q then changed(r, k) end end end
	end
	B.layout = layout
	computed.AbsoluteSize = function(r) layout() return r.box and Vector2.new(r.box[3], r.box[4]) or Vector2.zero end
	computed.AbsolutePosition = function(r) layout() if not r.box then return Vector2.zero end return Vector2.new(absPos(r)) end
	computed.AbsoluteRotation = function(r) layout() return r.rot or 0 end
	computed.AbsoluteContentSize = function(r) layout() local c = r.contentSize return c and Vector2.new(c[1], c[2]) or Vector2.zero end
	computed.AbsoluteCanvasSize = function(r) layout() local c = r.canvas return c and Vector2.new(c[1], c[2]) or Vector2.zero end
	computed.AbsoluteWindowSize = computed.AbsoluteSize
	computed.ContentText = function(r) return plain(r.p.Text, r.p.RichText) end
	local function textBox(r) -- final size of the letters and the room they have
		local b = r.box or { 0, 0, 0, 0, 1 }
		local l, t, rr, bb = inset(mod(r, "UIPadding"), b[3], b[4], b[5])
		local w, h = max(0, b[3] - l - rr), max(0, b[4] - t - bb)
		local size = r.p.TextSize * b[5]
		if r.p.TextScaled then
			local lim = mod(r, "UITextSizeConstraint")
			local text = shownText(r)
			local lo, hi = 1, lim and lim.MaxTextSize or 100
			for q = hi, lo, -1 do
				size = q
				local tw, th = measure(text, q, r.p.FontFace, w, r.p.LineHeight)
				if tw <= w + 0.5 and th <= h + 0.5 then break end
			end
			if lim then size = max(size, lim.MinTextSize) end
		end
		return size, w, h, l, t, rr, bb
	end
	computed.TextBounds = function(r)
		layout()
		local size, w = textBox(r)
		local text = shownText(r)
		if text == "" then return Vector2.new(0, size) end
		local tw, th = measure(text, size, r.p.FontFace, (r.p.TextWrapped or r.p.TextScaled) and w or nil, r.p.LineHeight)
		return Vector2.new(tw, th)
	end
	computed.TextFits = function(r) local b = computed.TextBounds(r) return b.X <= (r.box and r.box[3] or 0) + 0.5 and b.Y <= (r.box and r.box[4] or 0) + 0.5 end
	computed.Font = function(r)
		if not r.p.FontFace then return r.p.Font end
		local f = getmt(r.p.FontFace).v
		for n, v in FontNames do if f.Family == `rbxasset://fonts/families/{v[1]}.json` and f.Weight.Value == v[2] then return Enum.Font[n] end end
		return Enum.Font.Unknown
	end

	------------------------------------------------------------ pointer and keys
	local function toLocal(r, x, y)
		if not r.m then return x, y end
		local m = r.m
		x -= m[3] y -= m[4]
		return m[1] * x + m[2] * y, -m[2] * x + m[1] * y
	end
	local function contains(r, x, y)
		local b = r.box
		if not b or b[3] <= 0 or b[4] <= 0 then return false end
		x, y = toLocal(r, x, y)
		if x < b[1] or y < b[2] or x >= b[1] + b[3] or y >= b[2] + b[4] then return false end
		local c = mod(r, "UICorner")
		if c then
			local d = getmt(c.CornerRadius).v
			local q = min(d.Scale * min(b[3], b[4]) + d.Offset * b[5], b[3] / 2, b[4] / 2)
			local dx, dy = max(b[1] + q - x, x - (b[1] + b[3] - q), 0), max(b[2] + q - y, y - (b[2] + b[4] - q), 0)
			if dx * dx + dy * dy > q * q and dx > 0 and dy > 0 then return false end
		end
		return true
	end
	-- everything under a point (space of AbsolutePosition), front first
	local function under(x, y)
		layout()
		local out = {}
		local function walk(r, global)
			for i, q in r.kids do q.nth = i end
			local kids = {}
			for _, q in r.kids do if q.c.isa.GuiObject and q.p.Visible then table.insert(kids, q) end end
			table.sort(kids, function(a, b) if a.p.ZIndex ~= b.p.ZIndex then return a.p.ZIndex < b.p.ZIndex end return a.nth < b.nth end)
			for _, q in kids do
				if contains(q, x, y) then table.insert(out, q) end
				local clipped = (q.p.ClipsDescendants and q.rot == 0 or q.c.name == "CanvasGroup") and not contains(q, x, y)
				if not clipped then walk(q, global) end
			end
		end
		for _, sg in screens() do
			local from = #out + 1
			walk(sg)
			if sg.p.ZIndexBehavior == Enum.ZIndexBehavior.Global then
				local part = {}
				for i = from, #out do table.insert(part, { out[i], i }) out[i] = nil end
				table.sort(part, function(a, b) if a[1].p.ZIndex ~= b[1].p.ZIndex then return a[1].p.ZIndex < b[1].p.ZIndex end return a[2] < b[2] end)
				for _, q in part do table.insert(out, q[1]) end
			end
		end
		local front = {}
		for i = #out, 1, -1 do table.insert(front, out[i]) end
		return front
	end
	B.under = under
	local function sinks(r) return r.p.Active or r.c.isa.GuiButton or r.c.name == "TextBox" end
	local function input(kind, state, x, y, key)
		local r = create("InputObject", nil, { UserInputType = kind, UserInputState = state, Position = Vector3.new(x or 0, y or 0, 0), Delta = Vector3.zero, KeyCode = key or Enum.KeyCode.Unknown })
		return r
	end
	local inside_ = {} -- objects the pointer is in
	local function hover(x, y)
		local now, list = {}, x and under(x, y) or {}
		for _, r in list do now[r] = true end
		for r in inside_ do if not now[r] then
			inside_[r] = nil
			if r.p.GuiState then r.p.GuiState = Enum.GuiState.Idle touch(r) end
			if not r.dead then fire(r, "MouseLeave", x or 0, (y or 0) + opt.inset) end
		end end
		for i = #list, 1, -1 do
			local r = list[i]
			if not inside_[r] then inside_[r] = true if r.p.GuiState then r.p.GuiState = Enum.GuiState.Hover touch(r) end fire(r, "MouseEnter", x, y + opt.inset) else fire(r, "MouseMoved", x, y + opt.inset) end
		end
		return list
	end
	local function deliver(event, inp, list)
		local eaten = false
		for _, r in list do
			fire(r, event, inp.ud)
			if sinks(r) then eaten = true break end
		end
		fire(UIS, event, inp.ud, eaten)
		return eaten
	end
	-- the bench's own actions: not counted as the script's writes
	local function acting(fn) return function(...) quiet += 1 local a = table.pack(pcall(fn, ...)) quiet -= 1 if not a[1] then error(a[2], 0) end flush() return table.unpack(a, 2, a.n) end end
	function B.setFocus(r)
		if B.focus == r then return end
		if B.focus then B.blurBox(false) end
		B.focus, r.focused = r, true
		if r.p.ClearTextOnFocus and r.p.TextEditable then setProp(r, "Text", "") end
		r.p.CursorPosition = #r.p.Text + 1
		touch(r)
		if opt.touch and r.p.ShowNativeInput ~= false then
			local v = getmt(Camera.p.ViewportSize).v
			UIS.p.OnScreenKeyboardVisible, UIS.p.OnScreenKeyboardSize, UIS.p.OnScreenKeyboardPosition = true, Vector2.new(v.X, v.Y * opt.keyboard), Vector2.new(0, v.Y * (1 - opt.keyboard))
			for _, k in { "OnScreenKeyboardSize", "OnScreenKeyboardPosition", "OnScreenKeyboardVisible" } do changed(UIS, k) end
		end
		fire(r, "Focused")
		fire(UIS, "TextBoxFocused", r.ud)
	end
	function B.blurBox(enter, inp)
		local r = B.focus
		if not r then return end
		B.focus, r.focused = nil, nil
		r.p.CursorPosition = -1
		touch(r)
		if UIS.p.OnScreenKeyboardVisible then
			UIS.p.OnScreenKeyboardVisible, UIS.p.OnScreenKeyboardSize = false, Vector2.zero
			changed(UIS, "OnScreenKeyboardVisible") changed(UIS, "OnScreenKeyboardSize")
		end
		fire(r, "FocusLost", enter == true, inp and inp.ud)
		fire(UIS, "TextBoxFocusReleased", r.ud)
	end
	Methods.TextBox = {
		CaptureFocus = function(r) if r.parent then B.setFocus(r) end end,
		ReleaseFocus = function(r, enter) if B.focus == r then B.blurBox(enter == true) end end,
		IsFocused = function(r) return B.focus == r end,
	}
	Methods.GuiObject = {}
	for _, k in { "TweenPosition", "TweenSize", "TweenSizeAndPosition" } do Methods.GuiObject[k] = function() fail(`bench: GuiObject:{k} is deprecated and not modelled`) end end
	B.move = acting(function(x, y)
		mouse = Vector2.new(x, y)
		if not opt.touch then B.lastInput = Enum.UserInputType.MouseMovement end
		local i = input(Enum.UserInputType.MouseMovement, Enum.UserInputState.Change, x, y - opt.inset)
		if opt.touch and B.pressed then -- a finger keeps its InputObject
			i = B.pressed.input
			i.p.UserInputState, i.p.Position = Enum.UserInputState.Change, Vector3.new(x, y - opt.inset, 0)
		end
		local list = hover(x, y - opt.inset)
		deliver("InputChanged", i, list)
	end)
	-- the wheel, a notch up or down, and two fingers on something: `scale` is how far apart they are since they went down
	B.wheel = acting(function(x, y, notches)
		local list = hover(x, y - opt.inset)
		local i = input(Enum.UserInputType.MouseWheel, Enum.UserInputState.Change, x, y - opt.inset)
		i.p.Position = Vector3.new(x, y - opt.inset, notches)
		deliver("InputChanged", i, list)
	end)
	B.pinch = acting(function(u, scale, state) if u.Active then fire(rec(u), "TouchPinch", {}, scale, 0, Enum.UserInputState[state]) end end)
	B.leave = acting(function() hover(nil) end)
	B.down = acting(function(x, y, right)
		mouse = Vector2.new(x, y)
		local kind = if right then Enum.UserInputType.MouseButton2 elseif opt.touch then Enum.UserInputType.Touch else Enum.UserInputType.MouseButton1
		B.lastInput = kind
		local ly = y - opt.inset
		local list = hover(x, ly)
		local i = input(kind, Enum.UserInputState.Begin, x, ly)
		B.pressed = { input = i, x = x, y = y }
		local top
		for _, r in list do if sinks(r) then top = r break end end
		if B.focus and top ~= B.focus then B.blurBox(false, i) end
		deliver("InputBegan", i, list)
		if top and top.p.Interactable ~= false and not right then
			B.pressed.on = top
			if top.c.isa.GuiButton then top.p.GuiState = Enum.GuiState.Press touch(top) fire(top, "MouseButton1Down", x, y) end
		end
		return top
	end)
	B.up = acting(function(x, y)
		local P = B.pressed
		if not P then return nil end
		x, y = x or P.x, y or P.y
		mouse = Vector2.new(x, y)
		B.pressed = nil
		local ly = y - opt.inset
		local list = hover(x, ly)
		local i = P.input
		i.p.UserInputState, i.p.Position = Enum.UserInputState.End, Vector3.new(x, ly, 0)
		changed(i, "UserInputState")
		local on = P.on
		if on and not on.dead then
			if on.c.isa.GuiButton then
				on.p.GuiState = Enum.GuiState.Hover touch(on)
				if table.find(list, on) then
					fire(on, "MouseButton1Up", x, y)
					fire(on, "MouseButton1Click")
					fire(on, "Activated", i.ud, 1)
					if opt.touch then fire(on, "TouchTap", { Vector2.new(x, y) }) end
				end
			elseif on.c.name == "TextBox" and table.find(list, on) and on.p.TextEditable then B.setFocus(on) end
		end
		deliver("InputEnded", i, list)
		if opt.touch then hover(nil) end
		return on
	end)
	-- a second finger somewhere else on the screen, and a touch the system takes away (a call, a gesture of its own)
	B.otherFinger = acting(function(x, y) fire(UIS, "InputChanged", input(Enum.UserInputType.Touch, Enum.UserInputState.Change, x, y - opt.inset).ud, false) end)
	B.cancel = acting(function()
		local P = B.pressed
		if not P then return end
		B.pressed = nil
		P.input.p.UserInputState = Enum.UserInputState.Cancel
		changed(P.input, "UserInputState")
	end)
	B.enter = acting(function(text) -- typing or pasting into the focused box
		local r = B.focus or error("no TextBox has the focus", 0)
		if not r.p.TextEditable then return end
		if text:find("\n") and not r.p.MultiLine then text = text:gsub("[\r\n]", "") end
		setProp(r, "Text", r.p.Text .. text)
	end)
	B.erase = acting(function(n) local r = B.focus or error("no TextBox has the focus", 0) setProp(r, "Text", r.p.Text:sub(1, max(0, #r.p.Text - n))) end)
	B.key = acting(function(name, state)
		local k = Enum.KeyCode[name]
		local inBox = B.focus ~= nil
		B.lastInput = Enum.UserInputType.Keyboard
		if state ~= "up" then
			keysDown[k] = true
			local i = input(Enum.UserInputType.Keyboard, Enum.UserInputState.Begin, 0, 0, k)
			fire(UIS, "InputBegan", i.ud, inBox)
			if inBox and ((name == "Return" or name == "KeypadEnter") and not B.focus.p.MultiLine) then B.blurBox(true, i) elseif inBox and name == "Escape" then B.blurBox(false, i) end
			local sel = Gui.p.SelectedObject
			if not inBox and sel and (name == "Return" or name == "ButtonA") and rec(sel).c.isa.GuiButton then fire(rec(sel), "MouseButton1Click") fire(rec(sel), "Activated", i.ud, 1) end
		end
		if state ~= "down" then
			keysDown[k] = nil
			fire(UIS, "InputEnded", input(Enum.UserInputType.Keyboard, Enum.UserInputState.End, 0, 0, k).ud, inBox)
		end
	end)
	B.resize = acting(function(w, h) Camera.p.ViewportSize = Vector2.new(w, h) layoutDirty = true changed(Camera, "ViewportSize") layout() end)
	B.windowFocus = acting(function(on) fire(UIS, on and "WindowFocused" or "WindowFocusReleased") end)
	B.option = function(k, v) opt[k] = v if k == "reducedMotion" then Gui.p.ReducedMotionEnabled = v changed(Gui, "ReducedMotionEnabled") end end
	B.setPlayers = acting(function(n)
		for i = #Players.kids, 1, -1 do local x = Players.kids[i] if x.c.name == "Player" and x ~= Player and #Methods.Players.GetPlayers(Players) > n then x.fixed = nil fire(Players, "PlayerRemoving", x.ud) destroy(x) end end
		while #Methods.Players.GetPlayers(Players) < n do local x = create("Player", Players, { Name = "Joined", DisplayName = "Joined", UserId = 1000 + nextId }) fire(Players, "PlayerAdded", x.ud) end
	end)
	function B.viewport() return Camera.p.ViewportSize.X, Camera.p.ViewportSize.Y end

	------------------------------------------------------------ frames
	local real = os.clock
	function B.step(dt)
		local t0 = real()
		dt = dt or 1 / opt.fps
		B.frame += 1
		B.time += dt
		for _, b in table.clone(binds) do resume(coroutine.create(b.f), dt) end
		fire(RunS, "PreRender", dt) fire(RunS, "RenderStepped", dt) flush()
		fire(RunS, "PreAnimation", dt) fire(RunS, "Stepped", B.time, dt) fire(RunS, "PreSimulation", dt) flush()
		stepTweens(dt) flush()
		fire(RunS, "PostSimulation", dt) fire(RunS, "Heartbeat", dt) flush()
		local due, rest = {}, {}
		for _, t in timers do if t.fn then table.insert((t.due <= B.time + 1e-9 and t.frame < B.frame) and due or rest, t) end end
		timers = rest
		table.sort(due, function(a, b) if a.due ~= b.due then return a.due < b.due end return a.seq < b.seq end)
		for _, t in due do if t.fn then t.fn() flush() end end
		B.framing = true
		layout() flush()
		B.framing = false
		local steppers = #binds
		for _, n in { "PreRender", "RenderStepped", "PreAnimation", "Stepped", "PreSimulation", "PostSimulation", "Heartbeat" } do local s = RunS.sig and RunS.sig[n] if s then steppers += #s.list end end
		stat.maxSteppers = max(stat.maxSteppers, steppers)
		local used = real() - t0
		stat.frames += 1 stat.writes += curN stat.cpu += used stat.cpuWorst = max(stat.cpuWorst, used)
		for k, n in cur do stat.byProp[k] = (stat.byProp[k] or 0) + n end
		if curN > stat.worst then stat.worst, stat.worstAt, stat.worstBy = curN, B.time, cur end
		if B.window then
			local q = B.window
			if q.drew == B.frame then q.redrawn = (q.redrawn or 0) + 1 end
			q.frames += 1 q.writes += curN q.cpu += used q.cpuWorst = max(q.cpuWorst, used)
			for k, n in cur do q.byProp[k] = (q.byProp[k] or 0) + n end
			if curN > q.worst then q.worst, q.worstAt = curN, B.time end
		end
		cur, curN = {}, 0
	end
	function B.live()
		local L = { connections = {}, threads = {}, instances = 0, parented = 0, classes = {}, steppers = {}, tweens = 0, binds = #binds, roots = {}, blur = 0 }
		for c in conns do if not c.quiet then table.insert(L.connections, `{c.at} {c.sig.owner and fullName(c.sig.owner) or "?"}.{c.sig.name}`) end end
		for n, s in RunS.sig or {} do for _, c in s.list do table.insert(L.steppers, `{n} {c.at}`) end end
		for _, b in binds do table.insert(L.steppers, `BindToRenderStep {b.at}`) end
		for _, t in timers do if t.fn and t.at then table.insert(L.threads, t.at) end end
		for t in tweens do L.tweens += 1 end
		for r in all do
			if not r.dead then
				L.instances += 1
				L.classes[r.c.name] = (L.classes[r.c.name] or 0) + 1
				local q = r
				while q.parent do q = q.parent end
				if q == Game then L.parented += 1 if not all[r.parent] then table.insert(L.roots, fullName(r)) end end
			end
		end
		table.sort(L.connections) table.sort(L.threads) table.sort(L.roots)
		return L
	end

	------------------------------------------------------------ picture of the tree
	local function n2(x) x = floor(x * 100 + 0.5) / 100 return x == floor(x) and string.format("%d", x) or tostring(x) end
	local function n4(x) x = floor(x * 10000 + 0.5) / 10000 return x ~= x and "0" or tostring(x) end
	local function col(c, a) c = getmt(c).v return `[{n4(c.R)},{n4(c.G)},{n4(c.B)}{a and "," .. n4(a) or ""}]` end
	local function gradJson(r)
		local gp = mod(r, "UIGradient")
		if not gp or not gp.Enabled then return nil end
		local c, t = {}, {}
		for i, k in gp.Color.Keypoints do c[i] = `[{n4(k.Time)},{n4(k.Value.R)},{n4(k.Value.G)},{n4(k.Value.B)}]` end
		for i, k in gp.Transparency.Keypoints do t[i] = `[{n4(k.Time)},{n4(k.Value)}]` end
		return `\{"c":[{table.concat(c, ",")}],"t":[{table.concat(t, ",")}],"rot":{n4(gp.Rotation)},"o":[{n4(gp.Offset.X)},{n4(gp.Offset.Y)}],"sc":{n4(gp.Scale)},"tile":"{gp.TileMode.Name}","type":"{gp.Type.Name}"}`
	end
	local function nodeJson(r)
		local p, b, c = r.p, r.box, r.c
		local o = { `"i":{r.id}`, `"p":{r.parent.id}`, `"k":"{c.name}"`, `"n":{quote(p.Name)}`, `"r":[{n2(b[1])},{n2(b[2])},{n2(b[3])},{n2(b[4])}]`, `"z":{p.ZIndex or 0}` }
		local function add(s) table.insert(o, s) end
		if c.name == "ScreenGui" then
			add(`"g":{p.ZIndexBehavior == Enum.ZIndexBehavior.Global and 1 or 0}`)
			return "{" .. table.concat(o, ",") .. "}"
		end
		local s = b[5]
		if p.Rotation ~= 0 then add(`"rot":{n4(p.Rotation)}`) end
		local bg = p.BackgroundColor3
		if c.isa.GuiButton and p.AutoButtonColor and p.GuiState ~= Enum.GuiState.Idle and p.GuiState then local k = p.GuiState == Enum.GuiState.Press and 0.6 or 0.8 bg = Color3.new(bg.R * k, bg.G * k, bg.B * k) end
		if p.BackgroundTransparency < 1 then add(`"bg":{col(bg, 1 - p.BackgroundTransparency)}`) end
		if p.BorderSizePixel > 0 and p.BackgroundTransparency < 1 then add(`"bd":[{p.BorderSizePixel},{col(p.BorderColor3)}]`) end
		local cr = mod(r, "UICorner")
		if cr and c.name ~= "ScrollingFrame" then
			local q, m = {}, min(b[3], b[4])
			for i, k in { "TopLeftRadius", "TopRightRadius", "BottomRightRadius", "BottomLeftRadius" } do local d = getmt(cr[k]).v q[i] = n2(math.clamp(d.Scale * m + d.Offset * s, 0, m / 2)) end
			add(`"cr":[{table.concat(q, ",")}]`)
		end
		if p.ClipsDescendants or c.name == "ScrollingFrame" and p.ClipsDescendants then add('"clip":1') end
		if c.name == "CanvasGroup" then add(`"cg":{col(p.GroupColor3, 1 - p.GroupTransparency)}`) end
		local gj = gradJson(r)
		if gj then if c.name == "TextBox" or c.name == "ScrollingFrame" then lint(`UIGradient does nothing on a {c.name}`) else add(`"gr":{gj}`) end end
		local st, sh = {}, {}
		for _, x in r.kids do
			local q = x.p
			if x.c.name == "UIStroke" and q.Enabled and q.Transparency < 1 then
				local text = q.ApplyStrokeMode == Enum.ApplyStrokeMode.Contextual and p.Text ~= nil
				local off = getmt(q.BorderOffset).v
				local th = q.StrokeSizingMode == Enum.StrokeSizingMode.ScaledSize and q.Thickness * (text and p.TextSize * s or min(b[3], b[4])) or q.Thickness * s
				local gq = gradJson(x)
				table.insert(st, `\{"w":{n4(th)},"c":{col(q.Color, 1 - q.Transparency)},"j":"{q.LineJoinMode.Name}","at":"{q.BorderStrokePosition.Name}","off":{n2(off.Scale * min(b[3], b[4]) + off.Offset * s)},"tx":{text and 1 or 0},"z":{q.ZIndex}{gq and `,"gr":{gq}` or ""}}`)
				if c.name == "CanvasGroup" then lint("a UIStroke directly on a CanvasGroup: the real client may cut it at the group's edge") end
			elseif x.c.name == "UIShadow" and q.Enabled and q.Transparency < 1 then
				lint("UIShadow is new: old clients can't create it")
				local br, of, sp = getmt(q.BlurRadius).v, getmt(q.Offset).v, getmt(q.Spread).v
				local gq = gradJson(x)
				table.insert(sh, `\{"b":{n2(br.Scale * min(b[3], b[4]) + br.Offset * s)},"c":{col(q.Color, 1 - q.Transparency)},"o":[{n2(of._a * b[3] + of._b * s)},{n2(of._c * b[4] + of._d * s)}],"s":[{n2(sp._a * b[3] + sp._b * s)},{n2(sp._c * b[4] + sp._d * s)}],"in":{q.Inset and 1 or 0},"bh":{q.ShowBehindParent and 1 or 0},"tx":{q.Mode == Enum.ApplyShadowMode.Text and 1 or 0},"z":{q.ZIndex}{gq and `,"gr":{gq}` or ""}}`)
			elseif x.c.name == "UIBlur" then lint("UIBlur has no picture here") end
		end
		if #st > 0 then add(`"st":[{table.concat(st, ",")}]`) end
		if #sh > 0 then add(`"sh":[{table.concat(sh, ",")}]`) end
		if p.Image and p.Image ~= "" and p.ImageTransparency < 1 then
			local img = pictures[p.Image]
			if img and img.state == "ok" then
				local ro, rs, sl, ts = p.ImageRectOffset, p.ImageRectSize, getmt(p.SliceCenter).v, getmt(p.TileSize).v
				add(`"im":\{"id":{quote(p.Image)},"c":{col(p.ImageColor3, 1 - p.ImageTransparency)},"st":"{p.ScaleType.Name}","ro":[{n4(ro.X)},{n4(ro.Y)}],"rs":[{n4(rs.X)},{n4(rs.Y)}],"sl":[{n4(sl._a)},{n4(sl._b)},{n4(sl._c)},{n4(sl._d)}],"ss":{n4(p.SliceScale)},"ts":[{n2(ts._a * b[3] + ts._b * s)},{n2(ts._c * b[4] + ts._d * s)}],"px":{p.ResampleMode == Enum.ResamplerMode.Pixelated and 1 or 0}}`)
				if p.ScaleType == Enum.ScaleType.Tile and rs.X ~= 0 then lint("ScaleType.Tile together with ImageRectSize: check in the real client, a sheet part may not tile") end
			end
		end
		if p.Text and p.FontFace and (p.TextTransparency < 1 or #st > 0 or p.TextStrokeTransparency < 1) then
			local ph = c.name == "TextBox" and p.Text == ""
			local text = ph and p.PlaceholderText or p.Text
			if p.MaxVisibleGraphemes >= 0 and not p.RichText then local q = utf8.offset(text, p.MaxVisibleGraphemes + 1) if q then text = text:sub(1, q - 1) end end
			if text ~= "" or r.focused then
				local size, _, _, l, t, rr, bb = textBox(r)
				local f = getmt(p.FontFace).v
				add(`"tx":\{"t":{quote(text)},"s":{n4(size)},"f":{quote(f.Family)},"w":{f.Weight.Value},"it":{f.Style.Name == "Italic" and 1 or 0},"c":{col(ph and p.PlaceholderColor3 or p.TextColor3, 1 - p.TextTransparency)},"xa":"{p.TextXAlignment.Name}","ya":"{p.TextYAlignment.Name}","wrap":{(p.TextWrapped or p.TextScaled) and 1 or 0},"tr":"{p.TextTruncate.Name}","rich":{p.RichText and 1 or 0},"lh":{n4(p.LineHeight)},"sk":{col(p.TextStrokeColor3, 1 - p.TextStrokeTransparency)},"pad":[{n2(l)},{n2(t)},{n2(rr)},{n2(bb)}],"fx":{FamilyWidth[f.Family:match("(%w+)%.json$") or ""] or 1}{r.focused and `,"cur":1` or ""}}`)
			end
		end
		if c.name == "ScrollingFrame" and r.canvas and p.ScrollBarThickness > 0 and p.ScrollBarImageTransparency < 1 then add(`"bar":[{n2(r.canvas[1])},{n2(r.canvas[2])},{n2(p.CanvasPosition.X)},{n2(p.CanvasPosition.Y)},{p.ScrollBarThickness},{col(p.ScrollBarImageColor3, 1 - p.ScrollBarImageTransparency)}]`) end
		return "{" .. table.concat(o, ",") .. "}"
	end
	-- What is on screen, back to front, one line for each thing that is drawn: no names and no tree, so two builds
	-- that look the same give the same list however they are put together.
	function B.paint()
		quiet += 1
		layout()
		local out = {}
		local function walk(r, x0, y0, x1, y1, alpha)
			local b = r.box
			if not b or b[3] <= 0 and b[4] <= 0 and not r.kids[1] then return end
			local line = nodeJson(r):gsub('^{"i":%d+,"p":%d+,"k":"%w+","n":.-,"r":', '{"r":'):gsub(',"z":%-?%d+', "", 1):gsub(',"clip":1', ""):gsub(',"cg":%b[]', "")
			if b[1] < x1 and b[2] < y1 and b[1] + b[3] > x0 and b[2] + b[4] > y0 and not line:find('^{"r":%b[]}$') and not line:find('^{"r":%b[],"cr":%b[]}$')
				and not line:find('^{"r":%b[],"rot":[^,]+}$') then
				local seen = false
				for _, k in { '"bg":', '"st":', '"im":', '"tx":', '"bar":', '"sh":' } do if line:find(k, 1, true) then seen = true end end
				if seen and b[3] > 0 and b[4] > 0 then table.insert(out, `{line} in {n2(x0)},{n2(y0)},{n2(x1)},{n2(y1)} x{n4(alpha)}`) end
			end
			if r.p.ClipsDescendants and r.rot == 0 or r.c.name == "CanvasGroup" then
				x0, y0, x1, y1 = max(x0, b[1]), max(y0, b[2]), min(x1, b[1] + b[3]), min(y1, b[2] + b[4])
				if x1 <= x0 or y1 <= y0 then return end
			end
			if r.c.name == "CanvasGroup" then alpha *= 1 - r.p.GroupTransparency if alpha <= 0 then return end end
			local kids = {}
			for i, q in r.kids do q.nth = i if q.c.isa.GuiObject and q.p.Visible then table.insert(kids, q) end end
			table.sort(kids, function(a, c) if a.p.ZIndex ~= c.p.ZIndex then return a.p.ZIndex < c.p.ZIndex end return a.nth < c.nth end)
			for _, q in kids do walk(q, x0, y0, x1, y1, alpha) end
		end
		for _, sg in screens() do for _, q in sg.kids do q.nth = 0 end walk(sg, -1e5, -1e5, 1e5, 1e5, 1) end
		quiet -= 1
		return out
	end
	local lastOrder
	function B.dump(tags)
		quiet += 1
		layout()
		local ids, fresh = {}, {}
		local function walk(r)
			if not r.box then return end
			table.insert(ids, r.id)
			if not r.fresh then r.fresh = true table.insert(fresh, nodeJson(r)) end
			for _, x in r.kids do if x.c.isa.GuiObject and x.p.Visible then walk(x) end end
		end
		for _, sg in screens() do walk(sg) end
		local blur = 0
		for _, root in { Light, Camera } do for _, x in root.kids do
			if x.c.name == "BlurEffect" and x.p.Enabled then blur = max(blur, x.p.Size) elseif x.c.isa.PostEffect and x.c.name ~= "BlurEffect" and x.p.Enabled then lint(`{x.c.name} has no picture here`) end
		end end
		local order = table.concat(ids, ",")
		local w, h = B.viewport()
		B.out(`\{"t":"f","at":{n4(B.time)},"w":{w},"h":{h},"inset":{opt.inset},"blur":{n4(blur)},"m":[{mouse.X},{mouse.Y},{opt.touch and 1 or 0},{B.pressed and 1 or 0}],"kb":{UIS.p.OnScreenKeyboardVisible and opt.keyboard or 0},"tags":{encode(tags)}{order ~= lastOrder and `,"ids":[{order}]` or ""},"n":[{table.concat(fresh, ",")}]}`)
		lastOrder = order
		quiet -= 1
	end

	------------------------------------------------------------ the script's globals
	local genv = {}
	B.genv = genv
	local function log(level) return function(...) local s = {} for i = 1, select("#", ...) do s[i] = tostring((select(i, ...))) end local m = table.concat(s, " ") table.insert(B.logs, { level = level, text = m }) B.out(encode({ t = "log", level = level, text = m, at = B.time })) end end
	local tick0 = 0
	local function clock() tick0 += 1e-7 return bootTime + B.time + tick0 % 1e-3 end
	local now = function() return opt.epoch + B.time end
	local DateTime = {}
	local wrapDate = newtype("DateTime", {
		str = function(v) return tostring(v.UnixTimestampMillis) end,
		methods = {
			ToLocalTime = function(u) local d = os.date("!*t", getmt(u).v.UnixTimestamp) return { Year = d.year, Month = d.month, Day = d.day, Hour = d.hour, Minute = d.min, Second = d.sec, Millisecond = 0 } end,
			ToIsoDate = function(u) return os.date("!%Y-%m-%dT%H:%M:%SZ", getmt(u).v.UnixTimestamp) end,
			FormatLocalTime = function(u, f)
				local t = getmt(u).v.UnixTimestamp
				local map = { YYYY = "%Y", MMMM = "%B", MMM = "%b", MM = "%m", DD = "%d", dddd = "%A", ddd = "%a", HH = "%H", hh = "%I", mm = "%M", ss = "%S", A = "%p" }
				local out = f:gsub("%a+", function(w)
					if map[w] then return os.date("!" .. map[w], t) end
					local d = os.date("!*t", t)
					if w == "D" then return tostring(d.day) elseif w == "M" then return tostring(d.month) elseif w == "H" then return tostring(d.hour) elseif w == "h" then return tostring((d.hour + 11) % 12 + 1) elseif w == "a" then return os.date("!%p", t):lower() end
					lint(`DateTime format word "{w}" is not modelled`)
					return w
				end)
				return out
			end,
		},
	})
	DateTime.fromUnixTimestamp = function(s) return wrapDate({ UnixTimestamp = floor(s), UnixTimestampMillis = floor(s * 1000) }) end
	DateTime.now = function() return DateTime.fromUnixTimestamp(now()) end
	local env = {}
	local function compile(src, name)
		if type(src) ~= "string" then return nil, "invalid argument #1 to 'loadstring' (string expected)" end
		local f, err = loadstring(src, name or "=loadstring")
		if f then setfenv(f, env) end
		return f, err
	end
	local base = {
		game = Game.ud, Game = Game.ud, workspace = Workspace.ud, Workspace = Workspace.ud, Instance = Instance, Enum = Enum,
		Vector2 = Vector2, Vector3 = Vector3, CFrame = CFrame, UDim = UDim, UDim2 = UDim2, Color3 = Color3, Rect = Rect, NumberRange = NumberRange, ColorSequence = ColorSequence, ColorSequenceKeypoint = ColorSequenceKeypoint,
		NumberSequence = NumberSequence, NumberSequenceKeypoint = NumberSequenceKeypoint, TweenInfo = TweenInfo, Font = Font, Content = Content, Random = Random, DateTime = DateTime,
		task = table.freeze(task), typeof = typeOf, print = log("print"), warn = log("warn"), tick = function() return now() end, time = function() return bootTime + B.time end, elapsedTime = clock,
		wait = function(n) lint("wait() is the old, slow one; use task.wait") return task.wait(max(n or 0.03, 0.03)), clock() end,
		spawn = function(f) lint("spawn() is the old one; use task.spawn") task.delay(0, f) end, delay = function(n, f) lint("delay() is the old one; use task.delay") task.delay(n, f) end,
		os = table.freeze({ clock = clock, time = function(t) return if t then os.time(t) else floor(now()) end, date = function(f, t) f = f or "%c" t = t or floor(now()) return os.date(f:sub(1, 1) == "!" and f or "!" .. f, t) end, difftime = os.difftime }),
		getmetatable = function(x) if type(x) == "userdata" then return "The metatable is locked" end return getmetatable(x) end,
		setmetatable = function(a, b) if type(a) ~= "table" then fail(`invalid argument #1 to 'setmetatable' (table expected, got {typeOf(a)})`) end return setmetatable(a, b) end,
		debug = table.freeze({ traceback = debug.traceback, info = debug.info, profilebegin = function() end, profileend = function() end, setmemorycategory = function() end, resetmemorycategory = function() end }),
		require = function() fail("Attempted to call require with invalid argument(s).") end, settings = function() fail("The current thread cannot access 'settings' (lacking capability)") end,
		UserSettings = function() return { GetService = function(_, n) return service(n) and service(n).ud or fail(`{n} is not a valid Service name`) end, IsUserFeatureEnabled = function() return false end } end,
		shared = {}, _G = {}, _VERSION = "Luau", collectgarbage = function(o) if o ~= "count" then fail("collectgarbage must be called with 'count'; use gcinfo instead") end return collectgarbage("count") end,
		newproxy = newproxy, gcinfo = gcinfo, getfenv = function() return env end, setfenv = setfenv,
	}
	for _, k in { "assert", "error", "ipairs", "pairs", "next", "pcall", "xpcall", "rawequal", "rawget", "rawset", "rawlen", "select", "tonumber", "tostring", "type", "unpack", "math", "string", "table", "coroutine", "bit32", "buffer", "utf8", "vector" } do base[k] = getfenv(0)[k] or _G[k] end
	class("UserGameSettings")
	service("UserGameSettings") services.UserGameSettings.p.SavedQualityLevel = Enum.SavedQualitySetting.Automatic

	-- executor functions
	local ex = {}
	ex.getgenv = function() return genv end
	ex.getrenv = function() return base end
	ex.gethui = function() return Hui.ud end
	ex.setclipboard = function(s) if type(s) ~= "string" then fail("invalid argument #1 to 'setclipboard' (string expected)") end B.clipboard = s end
	ex.toclipboard = ex.setclipboard
	ex.identifyexecutor = function() return opt.executorName, "1.0" end
	ex.getexecutorname = function() return opt.executorName end
	ex.cloneref = function(u) local r = rec(u) or fail("invalid argument #1 to 'cloneref' (Instance expected)") return wrap(r) end
	ex.compareinstances = function(a, b) return rec(a) == rec(b) end
	ex.protect_gui = function(u) if not rec(u) then fail("invalid argument #1 to 'protect_gui'") end end
	ex.protectgui = ex.protect_gui
	ex.loadstring = compile
	ex.checkcaller = function() return true end
	ex.isluau = function() return true end
	ex.gethwid = function() return "BENCH-HWID" end
	ex.request = function(o) local b = B.http(o.Url or o.url) return { Success = true, StatusCode = 200, StatusMessage = "OK", Body = b, Headers = {} } end
	ex.http_request = ex.request
	local function norm(p) if type(p) ~= "string" then fail("invalid argument #1 (string expected)") end return (p:gsub("\\", "/"):gsub("^%./", ""):gsub("/+$", "")) end
	local function parentOk(p) local d = p:match("^(.*)/[^/]*$") return not d or B.folders[d] end
	ex.writefile = function(p, s) p = norm(p) if type(s) ~= "string" then fail("invalid argument #2 to 'writefile' (string expected)") end if not parentOk(p) then fail(`writefile: the folder of {p} does not exist`) end B.files[p] = s stat.fileWrites = (stat.fileWrites or 0) + 1 end
	ex.appendfile = function(p, s) p = norm(p) B.files[p] = (B.files[p] or "") .. s end
	ex.readfile = function(p) p = norm(p) return B.files[p] or fail(`readfile: file {p} does not exist`) end
	ex.isfile = function(p) return B.files[norm(p)] ~= nil end
	ex.isfolder = function(p) return B.folders[norm(p)] ~= nil end
	ex.makefolder = function(p) local at = "" for part in norm(p):gmatch("[^/]+") do at = at == "" and part or at .. "/" .. part B.folders[at] = true end end
	ex.delfile = function(p) p = norm(p) if not B.files[p] then fail(`delfile: file {p} does not exist`) end B.files[p] = nil end
	ex.delfolder = function(p) p = norm(p) B.folders[p] = nil for f in B.files do if f:sub(1, #p + 1) == p .. "/" then B.files[f] = nil end end end
	ex.listfiles = function(p) p = norm(p) local t = {} for f in B.files do if (p == "" and not f:find("/")) or f:match("^(.*)/[^/]*$") == p then table.insert(t, f) end end return t end
	local sent = {}
	ex.getcustomasset = function(p)
		p = norm(p)
		local s = B.files[p] or fail(`getcustomasset: file {p} does not exist`)
		if sent[p] ~= s then sent[p] = s B.out(`\{"t":"file","path":{quote(p)},"b64":"{base64(s)}"}`) end
		return "rbxasset://bench/" .. p
	end
	ex.getsynasset = ex.getcustomasset
	for p, s in opt.files do local d = p:match("^(.*)/[^/]*$") if d then ex.makefolder(d) end B.files[p] = s end
	local sets = { full = {}, none = {}, bare = {} }
	if opt.executor == "none" then ex = {} elseif opt.executor == "bare" then ex = { loadstring = ex.loadstring, getgenv = ex.getgenv }
	elseif type(opt.executor) == "table" then
		for k, v in opt.executor do
			if v == false then ex[k] = nil elseif v == "error" then ex[k] = function() fail(`{k} failed`) end elseif v == "hang" then ex[k] = function() return coroutine.yield() end else ex[k] = v end
		end
	end
	for k, v in ex do base[k] = v end
	if not ex.loadstring then base.loadstring = function() fail("loadstring() is not available") end end
	B.unknown, B.globals = {}, {}
	setmetatable(genv, { __index = base })
	setmetatable(env, {
		__index = function(_, k)
			local v = base[k]
			if v ~= nil then return v end
			v = rawget(genv, k)
			if v == nil then B.unknown[k] = B.unknown[k] or where(3) end
			return v
		end,
		__newindex = function(t, k, v) B.globals[k] = B.globals[k] or where(3) rawset(t, k, v) end,
	})
	B.env = env
	function B.load(src, name)
		local f, err = compile(src, "=" .. name)
		if not f then report(err, nil, "compile") return nil end
		local run = { done = false }
		run.thread = coroutine.create(function() run.result = f() run.done = true run.at = B.time end)
		resume(run.thread)
		flush()
		return run
	end
	return B
end
return StandIn
