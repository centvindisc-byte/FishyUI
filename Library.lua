-- Generated from src/ by tools/build.sh: edit src/, not this. To write a script with it, read API.md instead.
--[[
    FishyUI — liquid glass UI library by Fishy Studios
    Drop-in API replacement for deividcomsono/Obsidian

    Target : Roblox client, Luau, any executor. Also previews in Studio edit mode.
    Load   : loadstring(game:HttpGet("https://raw.githubusercontent.com/centvindisc-byte/FishyUI/main/Library.lua"))()
]]
local cC=(typeof(cloneref)=="function"and cloneref)or function(i)
return i end
local function as(i)
return cC(game:GetService(i))end
local cD=as"CoreGui"
local a9=as"GuiService"
local bp=as"HttpService"
local cE=as"LocalizationService"
local aE=as"Players"
local aQ=as"RunService"
local cF=as"StarterGui"
local cG=as"Stats"
local b9=as"TextService"
local ca=as"TweenService"
local at=as"UserInputService"
local ba=as"Workspace"
local function ay(...)
local i,j={},{...}
for k=1,#j,2 do
table.insert(i,NumberSequenceKeypoint.new(j[k],j[k+1]))end
return NumberSequence.new(i)end
local cH=aQ:IsStudio()and not aQ:IsRunning()
local cI=(typeof(getgenv)=="function"and getgenv())or _G
local a0=Font.fromEnum(Enum.Font.GothamBold)
local ah=Font.new(a0.Family,Enum.FontWeight.Medium)
local bq=Font.fromEnum(Enum.Font.RobotoMono)
local ai={Bold=a0,Medium=ah,Mono=bq,Room=1}
local cJ="PaneTop PaneMid PaneBottom Rim EdgeMid EdgeLow LensTint Field Accent AccentDeep Knob Glyph Shadow TextPrimary TextSecondary TextMuted"
local cK="PaneTransparency EdgeTransparency BorderTransparency SheenTransparency CardTransparency FieldTransparency ShadowTransparency"
local au={Dusk={"323337 292A2E 232427 B2B5C0 AAADB8 8C8F9A D6D9E4 0E0E11 9DB3E0 7B93C8 F4F5F9 A8ABB6 060609 F1F2F6 BABDC7 9497A2","0.04 0.88 0.72 0.97 0.94 0.62 0.62",Deep="191A1D",CardFill=.66,Calm=.6},Slate={"242933 1A1E26 14171E 96A4BC 92A0B8 74829C C8D6EE 06080C 86AAD2 6A8FBB F2F6FB 98A4B8 020408 EEF2F8 B0BACA 8893A6","0.04 0.88 0.72 0.97 0.94 0.62 0.62",Deep="0F1218",CardFill=.66,Calm=.6},Sand={"353332 2A2827 222120 BEB8B0 B6B0A8 98928A E6DFD6 100F0E D6BA96 BFA079 FAF7F3 B4AEA6 080706 F5F3F0 C5C0B9 A09A92","0.04 0.88 0.72 0.97 0.94 0.62 0.62",Deep="1B1A19",CardFill=.66,Calm=.6},Amethyst={"261642 0F091B 07030F E2D2FF E8E0FF C0A6F8 DECEFF 000000 CD91FF 9D5BFF FFFFFF B2A0CD 030108 F8F6FD C0B7D8 968BB4","0.3 0.66 0.5 0.9 0.94 0.72 0.55"},Glacier={"183250 0A1526 040712 CEEAFF DEF0FF 94C6F4 C8E6FF 000814 7CD0FF 3E96EE FFFFFF 9AB8D2 01040A F4FAFF B4CCE2 809AB4","0.44 0.46 0.34 0.82 0.93 0.66 0.62"},Sakura={"4E1E38 1C0A18 0B040C FFD8EA FFE4F0 F6A2CC FFD2E6 0A0006 FF8EC2 E85298 FFFFFF D6AAC0 080206 FFF7FB E6C0D2 B28A9E","0.3 0.62 0.48 0.9 0.94 0.72 0.55"},Aurora={"10423E 091822 0D0618 C6FFEC D6FFF2 96CEEE BEFAE4 000808 62F2C2 26C696 FFFFFF 9ACEC0 010606 F2FFFA B0DED0 7CAA9E","0.3 0.6 0.45 0.88 0.94 0.72 0.55"},Onyx={"24221F 131211 0A0A09 96886E D2C4AA 968468 ECD4A4 000000 EAC278 C69646 FCF6EA ACA292 000000 F6F1E8 C0B7A8 8A8276","0.04 0.9 0.7 1 0.95 0.6 0.35"},Frost={"FCFDFF EAEFF8 D6DEEE A0AECC FFFFFF CED8EC 2E4074 2E4074 4070F0 2852D6 FFFFFF 606A84 1E2848 161A28 465068 7A8498","0.16 0.3 0.42 0.78 0.95 0.93 0.72"},Neon={"240836 0D0419 04020C FF54CC FF8CDE 5CDEFF FF7ADE 000000 48ECFF FF48C0 FFFFFF CC98E0 961496 FFF4FC DEB6E8 A27AB2","0.2 0.42 0.08 1 0.95 0.58 0.62"},Ember={"522610 1F0E08 0C0604 FFD6B2 FFE4CC F0A064 FFD0A2 080200 FF9E4A E86A28 FFFAF4 D6B092 0A0402 FFF8F0 E8C4A8 B08A6E","0.28 0.62 0.5 0.88 0.94 0.72 0.55"},Midnight={"08080A 030304 000000 484854 787882 50505A FFFFFF FFFFFF 8EA2FF 6270F2 F2F2F8 8E8E98 000000 EEEEF4 A2A2AC 666670","0.02 1 0.25 1 0.965 0.95 0.3"},Smoke={"303036 151518 08080A ECECF2 F0F0F6 B2B2BE F0F0F8 000000 EEEEF6 AAAAB8 1C1C20 AAAAB2 000000 F8F8FA C0C0C6 8C8C94","0.34 0.6 0.55 0.88 0.94 0.72 0.55"}}
for i,j in pairs(au)do
local k={Deep=j.Deep and Color3.fromHex(j.Deep),CardFill=j.CardFill,Calm=j.Calm}
for l,m in ipairs{cJ,cK}do
local n=j[l]:gmatch"%S+"
for o in m:gmatch"%S+"do
k[o]=if l==1 then Color3.fromHex(n())else tonumber(n())end end
au[i]=k end
for i,j in pairs(au)do
local k=j.PaneMid.G<.5
local l,m=j.TextSecondary,j.TextMuted
j.TextSecondary=l:Lerp(j.TextPrimary,j.Calm and.3 or k and.6 or.25)
j.TextMuted=if j.Calm then m:Lerp(l,.4)elseif k then l:Lerp(j.TextPrimary,.42)else m:Lerp(j.TextPrimary,.5)
j.Warning,j.Danger,j.Success=Color3.fromRGB(255,198,112),Color3.fromRGB(255,112,132),Color3.fromRGB(110,232,160)
j.Deep=j.Deep or k and j.PaneMid:Lerp(Color3.new(),.62)or Color3.new(1,1,1)
j.Ink=j.PaneBottom:Lerp(Color3.new(),k and.3 or.8)
j.WindowClear=math.min(j.PaneTransparency*.5,.16)
j.CardFill=j.CardFill or(k and.5 or.64)
j.Calm=j.Calm or 0
j.PopupClear=0 end
local c=table.clone(au.Dusk)
local av="FishyUI"
local br=av.."/theme.txt"
local cb=.45
local b={MAX_STOPS=8,FILE=av.."/looks.json",DEFAULT_NAME="My look",START="Dusk",READABLE=3.4,Parts={{Key="Window",Fill=true},{Key="Sidebar",Fill=true},{Key="Cards",Fill=true},{Key="Toggles",Fill=true},{Key="Sliders",Fill=true},{Key="Accent",Fill=true},{Key="Buttons",Fill=true},{Key="Fields",Fill=true},{Key="Tabs",Fill=true},{Key="Popups",Fill=true},{Key="Titles"},{Key="Text"},{Key="Small",Name="Small text"},{Key="Icons"},{Key="Knobs"},{Key="Borders"},{Key="Edge",Name="Edge light"},{Key="Shadow"}},PartNamed={},Settings={Clear={0,60,"a"},Cards={0,100,"b"},Edge={0,100,"c"},Shine={0,60,"d"},Shadow={0,100,"e"},Popups={0,40,"f"},WindowCorner={0,28,"g"},CardCorner={0,20,"h"},ButtonCorner={0,16,"i"},SwitchCorner={0,12,"j"},SliderHeight={12,28,"k"},Border={0,3,"l"},Weight={100,900,"m"},TextSize={85,120,"n"}},Current={base="Dusk",paint={},set={}},Saved={},Fonts={},Painted={}}
for i,j in ipairs(b.Parts)do
j.Index,j.Name=i,j.Name or j.Key
b.PartNamed[j.Key]=j end
function b.Luminance(i)
local function j(k)
return k<=.04045 and k/12.92 or((k+.055)/1.055)^2.4 end
return.2126*j(i.R)+.7152*j(i.G)+.0722*j(i.B)end
function b.Contrast(i,j)
local k,l=b.Luminance(i),b.Luminance(j)
return(math.max(k,l)+.05)/(math.min(k,l)+.05)end
function b.Copy(i)
local j={base=i.base,paint={},set=table.clone(i.set),font=i.font,still=i.still,raw=i.raw,mine=i.mine,name=i.name}
j.tokens=i.tokens and table.clone(i.tokens)
for k,l in pairs(i.paint)do
local m={}
for n,o in ipairs(l.stops)do
m[n]={color=o.color,position=o.position}end
j.paint[k]={stops=m,angle=l.angle}end
return j end
function b.Sample(i,j)
if j<=i[1].position then
return i[1].color end
for k=2,#i do
local l,m=i[k-1],i[k]
if j<=m.position then
local n=m.position-l.position
return n>0 and l.color:Lerp(m.color,(j-l.position)/n)or m.color end end
return i[#i].color end
function b.Sequence(i)
local j={ColorSequenceKeypoint.new(0,i[1].color)}
local k=0
for l,m in ipairs(i)do
local n=math.clamp(m.position,0,1)
if n>k+.001 and n<.998 then
table.insert(j,ColorSequenceKeypoint.new(n,m.color))
k=n end end
table.insert(j,ColorSequenceKeypoint.new(1,i[#i].color))
return ColorSequence.new(j)end
function b.Readable(i,j,k,l)
local m=b.Luminance(j)>.4 and Color3.new()or Color3.new(1,1,1)
for n=1,40 do
if b.Contrast(k:Lerp(i,l),j)>=b.READABLE then
break end
i=i:Lerp(m,.06)end
return i end
function b.Resolve(i)
local j=table.clone(au[i.base]or au.Amethyst)
local k={}
local l,m=i.paint,i.set
local n=not i.raw
local o,p=Color3.new(1,1,1),Color3.new()
for q,r in pairs(i.tokens or{})do
j[q]=r end
local q=l.Window and l.Window.stops
if q then
local r=b.Sample(q,0):Lerp(b.Sample(q,1),.5):Lerp(b.Sample(q,.5),.34)
local s,t=r:ToHSV()
local u=math.min(1,t*2)
local function v(w,x)
return Color3.fromHSV(s,w*u,x)end
local w=.3*r.R+.59*r.G+.11*r.B<.6
if w then
local x,y=1,0
for z=0,4 do
local A=b.Sample(q,z/4)
local B=.3*A.R+.59*A.G+.11*A.B
x,y=math.min(x,B),y+B/5 end
local z=math.clamp((x+y)/2/.38,0,1)
z=z*z*(3-2*z)
local function A(B,C)
return B+(C-B)*z end
j.Rim,j.EdgeMid,j.EdgeLow=v(.26,A(.58,1)),v(.2,A(.5,1)),v(.4,A(.45,.96))
j.LensTint,j.Field,j.Glyph=v(.16,1),v(.6,.02),v(.14,.88)
j.TextPrimary,j.TextSecondary,j.TextMuted=v(.03,1),v(.08,.95),v(.11,.9)
j.PaneTransparency,j.EdgeTransparency=.3,l.Edge and.6 or A(.8,.6)
j.BorderTransparency=A(.66,.5)
j.SheenTransparency,j.FieldTransparency,j.ShadowTransparency=A(.95,.88),.72,.55
j.Shadow,j.Ink,j.Deep=v(.6,.03),v(.7,.08),r:Lerp(p,.8)
j.CardFill=.5 else
j.Rim,j.EdgeMid,j.EdgeLow=v(.3,.76),o,v(.14,.93)
j.LensTint,j.Field,j.Glyph=v(.6,.42),v(.6,.42),v(.4,.4)
j.TextPrimary,j.TextSecondary,j.TextMuted=v(.5,.13),v(.45,.24),v(.4,.3)
j.PaneTransparency,j.EdgeTransparency,j.BorderTransparency=.16,.3,.42
j.SheenTransparency,j.FieldTransparency,j.ShadowTransparency=.78,.93,.72
j.Shadow,j.Ink,j.Deep=v(.6,.28),v(.5,.1),o
j.CardFill=.64 end
j.WindowClear,j.PopupClear=w and.15 or.08,0
j.Knob=o end
local function r(s)
return l[s]and l[s].stops[1].color end
j.TextPrimary=r"Titles"or j.TextPrimary
j.TextSecondary=r"Text"or j.TextSecondary
j.TextMuted=r"Small"or j.TextMuted
j.Glyph=r"Icons"or j.Glyph
j.Knob=r"Knobs"or j.Knob
j.Rim=r"Borders"or j.Rim
j.Shadow=r"Shadow"or j.Shadow
if l.Edge then
j.EdgeMid,j.EdgeLow=r"Edge",r"Edge"end
if l.Accent then
local s=l.Accent.stops
j.Accent=s[#s].color
j.AccentDeep=#s>1 and s[1].color or s[1].color:Lerp(p,.2)end
if l.Borders then
j.BorderTransparency=.12 end
if m.Clear then
j.WindowClear=m.Clear/100 end
if m.Cards then
j.CardFill=m.Cards/100 end
if m.Edge then
j.EdgeTransparency=1-m.Edge/100 end
if m.Shine then
j.SheenTransparency=1-m.Shine/100 end
if m.Shadow then
j.ShadowTransparency=1-m.Shadow/100 end
if m.Popups then
j.PopupClear=m.Popups/100 end
local s=b.Luminance(j.TextSecondary)>.4
local t=s and o or p
local function u()
return 1-(1-j.WindowClear)*.93 end
if n and(q or m.Clear)then
local v=m.Clear and not q and math.min(m.Clear/100,.15)or 0
local w=q and b.Sample(q,.5)or j.PaneMid
while j.WindowClear>v do
local x=w:Lerp(s and p or o,.75)
if b.Contrast(x:Lerp(t,u()),j.TextMuted)>=b.READABLE then
break end
j.WindowClear=math.max(v,j.WindowClear-.02)end end
local function v(w,x,y,z)
local A=l[w]
if not A then
return end
local B={}
for C,D in ipairs(A.stops)do
local E=D.color
if n and x then
E=b.Readable(E,x,y,z)end
B[C]={color=E,position=D.position}end
k[w]={Sequence=b.Sequence(B),Angle=A.angle or 90,Color=B[1].color,Stops=B}
return B end
local w=v("Window",j.TextMuted,t,1-u())
if w then
if#w==1 then
local x=w[1].color
w={{color=x,position=0},{color=x:Lerp(s and p or o,.2),position=1}}
k.Window.Sequence,k.Window.Angle=b.Sequence(w),115 end
j.PaneTop,j.PaneMid,j.PaneBottom=b.Sample(w,0),b.Sample(w,.5),b.Sample(w,1)
j.Deep=s and j.PaneMid:Lerp(p,.68)or o end
local x=j.PaneMid:Lerp(t,u())
v("Sidebar",j.TextMuted,x,.8)
v("Cards",j.TextSecondary,x,math.max(.4,j.CardFill))
v("Buttons",j.TextPrimary,x,.8)
v("Fields",j.TextPrimary,x,.85)
v("Tabs",j.TextPrimary,x,.7)
v("Popups",j.TextMuted,t,1-j.PopupClear)
v"Accent"
v"Toggles"
v"Sliders"
if n then
for y,z in pairs{Titles="TextPrimary",Text="TextSecondary",Small="TextMuted"}do
if l[y]then
local A=b.Luminance(x)<.18 and o or p
for B=1,40 do
if b.Contrast(j[z],x)>=b.READABLE then
break end
j[z]=j[z]:Lerp(A,.08)end end end end
if n then
local y=k.Cards and k.Cards.Color or j.PaneMid:Lerp(j.Deep,j.CardFill)
for z,A in ipairs{"Danger","Warning","Success"}do
for B=1,30 do
local C=k.Buttons and k.Buttons.Color or y
if math.min(b.Contrast(j[A],y),b.Contrast(j[A],C))>=b.READABLE then
break end
j[A]=j[A]:Lerp(s and o or p,.08)end end
for z=1,30 do
if b.Contrast(j.Accent,y)>=(s and 3 or 2)and b.Contrast(j.Accent,j.PaneMid)>=1.8 then
break end
j.Accent=j.Accent:Lerp(s and o or p,.08)end end
return j,k end
function b.Setting(i)
local j=b.Current.set[i]
if j then
return j end
local k=b.Resolve(b.Current)
local l={Clear=k.WindowClear,Cards=k.CardFill,Edge=1-k.EdgeTransparency,Shine=1-k.SheenTransparency,Shadow=1-k.ShadowTransparency,Popups=k.PopupClear}
if l[i]then
return math.floor(l[i]*100+.5)end
return({CardCorner=12,ButtonCorner=9,SwitchCorner=8,SliderHeight=20,Border=1,Weight=500,TextSize=100})[i]end
function b.Encode(i)
local j={"FISHY1","b"..i.base}
for k,l in ipairs(b.Parts)do
local m=i.paint[l.Key]
if m then
local n=string.format("p%d_%d_",l.Index,(m.angle or 90)%360)
for o,p in ipairs(m.stops)do
n..=p.color:ToHex():upper()..string.format("%02X",math.floor(p.position*100+.5))end
table.insert(j,n)end end
local k={}
for l,m in pairs(i.set)do
table.insert(k,"s"..b.Settings[l][3]..string.format("%d",math.floor(m+.5)))end
for l,m in pairs(i.tokens or{})do
if typeof(m)=="Color3"then
table.insert(k,"t"..l.."_"..m:ToHex():upper())else
table.insert(k,"n"..l.."_"..string.format("%d",math.floor(m*1000+.5)))end end
table.sort(k)
for l,m in ipairs(k)do
table.insert(j,m)end
if i.font then
table.insert(j,"f"..i.font)end
if i.still then
table.insert(j,"x")end
if i.raw then
table.insert(j,"r")end
return table.concat(j,".")end
function b.Decode(i)
if typeof(i)~="string"or#i>6000 then
return nil end
i=i:gsub("%s","")
if not i:match"^FISHY1%."then
return nil end
local j={base="Amethyst",paint={},set={}}
local function k(l)
return Color3.fromRGB(tonumber(l:sub(1,2),16),tonumber(l:sub(3,4),16),tonumber(l:sub(5,6),16))end
for l in i:gmatch"[^%.]+"do
local m,n=l:sub(1,1),l:sub(2)
if m=="b"and rawget(au,n)then
j.base=n elseif m=="p"then
local o,p,q=n:match"^(%d%d?)_(%d%d?%d?)_(%x+)$"
local r=o and b.Parts[tonumber(o)]
if r and#q%8==0 then
local s={}
for t=1,math.min(#q/8,r.Fill and b.MAX_STOPS or 1)do
local u=(t-1)*8
table.insert(s,{color=k(q:sub(u+1,u+6)),position=math.clamp(tonumber(q:sub(u+7,u+8),16)/100,0,1)})end
table.sort(s,function(t,u)
return t.position<u.position end)
j.paint[r.Key]={stops=s,angle=tonumber(p)%360}end elseif m=="s"then
local o,p=n:match"^(%l)(%d%d?%d?)$"
for q,r in pairs(b.Settings)do
if r[3]==o then
j.set[q]=math.clamp(tonumber(p),r[1],r[2])end end elseif m=="t"or m=="n"then
local o,p=n:match"^(%a+)_(%x+)$"
local q=o and c[o]
if m=="t"and typeof(q)=="Color3"and#p==6 then
j.tokens=j.tokens or{}
j.tokens[o]=k(p)elseif m=="n"and typeof(q)=="number"and tonumber(p)then
j.tokens=j.tokens or{}
j.tokens[o]=math.clamp(tonumber(p)/1000,0,1)end elseif m=="f"and b.Fonts[n]then
j.font=n elseif l=="x"then
j.still=true elseif l=="r"then
j.raw=true end end
return j end
function b.CleanName(i)
i=tostring(i or""):gsub("%c",""):gsub("^%s+",""):gsub("%s+$","")
local j,k=pcall(function()
return utf8.offset(i,25)end)
return if j and k then i:sub(1,k-1)else i:sub(1,96)end
function b.FreeName(i)
local j,k=i,1
while j==b.DEFAULT_NAME or rawget(au,j)or b.Find(j)do
k+=1
j=i.." "..k end
return j end
function b.Describe(i)
local function j(k)
local l,m,n=k:ToHSV()
if n<.16 then
return"Black"end
if m<.14 then
return n>.85 and"White"or"Grey"end
local o={"Red","Orange","Yellow","Green","Mint","Cyan","Blue","Purple","Pink","Red"}
local p={.035,.11,.19,.4,.46,.54,.69,.81,.955,1.01}
for q,r in ipairs(p)do
if l<r then
return o[q]end end
return"Red"end
local k,l=j(i[1].color),j(i[#i].color)
return k==l and k or k.." to "..l:lower()end
function b.Save()
if typeof(writefile)~="function"then
return end
local i={}
for j,k in ipairs(b.Saved)do
i[j]={name=k.name,code=b.Encode(k.look)}end
pcall(function()
if typeof(isfolder)=="function"and typeof(makefolder)=="function"and not isfolder(av)then
makefolder(av)end
writefile(b.FILE,bp:JSONEncode{version=2,current=b.Encode(b.Current),mine=b.Current.mine==true,saved=i})end)end
function b.Load()
if typeof(readfile)~="function"or typeof(isfile)~="function"then
return nil end
local i
pcall(function()
if isfile(b.FILE)then
local j=bp:JSONDecode(readfile(b.FILE))
i=b.Decode(j.current)
if i then
i.mine=j.mine==true end
if not j.version and j.current=="FISHY1.bAmethyst"and not i.mine then
i=nil end
table.clear(b.Saved)
for k,l in ipairs(typeof(j.saved)=="table"and j.saved or{})do
local m=typeof(l)=="table"and b.Decode(l.code)
local n=m and b.FreeName(b.CleanName(l.name))
if m and n~=""and#b.Saved<24 then
table.insert(b.Saved,{name=n,look=m})end end elseif isfile(br)then
local j=readfile(br)
if j~="Amethyst"and rawget(au,j)then
i={base=j,paint={},set={}}end end end)
return i end
local bs={b.DEFAULT_NAME}
function b.Find(i)
for j,k in ipairs(b.Saved)do
if k.name==i then
return k,j end end
return nil end
function b.Relist()
table.clear(bs)
table.insert(bs,b.DEFAULT_NAME)
for i,j in ipairs(b.Saved)do
table.insert(bs,j.name)end end
setmetatable(au,{__index=function(i,j)
if j==b.DEFAULT_NAME then
return c end
local k=b.Find(j)
return k and(b.Resolve(k.look))or nil end})
local function aq()
local i=c.Accent
local j=.3*i.R+.59*i.G+.11*i.B>.55
return j and c.Ink or Color3.new(1,1,1)end
local function bI()
if b.Painted.Window then
return b.Painted.Window.Sequence end
local i=c.LensTint
local j=Color3.new(i.R*.6,i.G*.6,i.B*.6)
local k=if c.PaneMid.G<.5 then math.min(c.PaneTransparency,.3)*.9 else 0
return ColorSequence.new{ColorSequenceKeypoint.new(.0,c.PaneTop:Lerp(j,k)),ColorSequenceKeypoint.new(.5,c.PaneMid:Lerp(j,k)),ColorSequenceKeypoint.new(1.0,c.PaneBottom:Lerp(j,k))}end
local function cL()
return ColorSequence.new{ColorSequenceKeypoint.new(.00,b.Current.paint.Edge and c.EdgeMid or Color3.new(1,1,1)),ColorSequenceKeypoint.new(.40,c.EdgeMid),ColorSequenceKeypoint.new(1.00,c.EdgeLow)}end
local function cc()
local i=c.SheenTransparency
return ay(0,i,.55,i+(1-i)*.65,1,1)end
local cd={GlassEdge="rbxassetid://108437916503362",GlassGlow="rbxassetid://99623734860368",Spark="rbxassetid://86707188750389"}
local function aR(i,j)
return TweenInfo.new(i,Enum.EasingStyle[j],Enum.EasingDirection.Out)end
local g={Now=aR(0,"Quad"),Press=aR(.1,"Quad"),Hover=aR(.18,"Quart"),Leave=aR(.32,"Quart"),Enter=aR(.26,"Quint"),Exit=aR(.16,"Quad"),Move=aR(.4,"Quint")}
local e={ViewportFill=.94,MinWindow=Vector2.new(600,400),FooterHeight=28,ResizeGrip=18,HeaderButton=32,HeaderButtons=2,SliceBaseRadius=18,GlowRingInset=28,SidebarWidth=208,SidebarInset=12,BrandHeight=56,TabHeight=38,TabGap=4,TabRadius=10,IconX=12,IconSize=16,SubHeight=28,DrawerPadTop=2,DrawerPadBottom=6,BeadHeight=24,DragHold=.22,DragSlop=8,LiftScale=1.03,PageHeaderHeight=60,PagePadding=14,ColumnGap=12,CardPadding=12,CardRadius=12,ElementGap=8,Grip=72,TapSlop=6,PingGood=100,PingFair=200}
e.RailX=e.IconX+e.IconSize/2
e.SubLabelX=e.RailX+14
e.HeaderReserve=14+e.HeaderButtons*e.HeaderButton+14
local af={Quick=900,Move=420,Glide=150,Give=.9}
local bt={TabLens={Height=e.TabHeight,MaxStretch=22,StretchPerSpeed=.045,Squash=5,PressX=4,PressY=2,FlareRest=.62,FlarePeak=.24},Bead={Height=e.BeadHeight,MaxStretch=9,StretchPerSpeed=.035,Squash=1,PressX=0,PressY=0},Slot={Height=e.TabHeight,MaxStretch=12,StretchPerSpeed=.04,Squash=3,PressX=0,PressY=0},ListLens={Height=28,MaxStretch=10,StretchPerSpeed=.03,Squash=3,PressX=0,PressY=0}}
local f={LocalPlayer=aE.LocalPlayer,IsMobile=at.TouchEnabled and not at.KeyboardEnabled,ScreenGui=nil,Window=nil,KeybindFrame=nil,Toggled=false,Unloaded=false,Options={},Toggles={},Labels={},Buttons={},DependencyBoxes={},Signals={},UnloadSignals={},Icons={},Themes=au,ThemeOrder=bs,Theme=b.DEFAULT_NAME,StartTheme=b.START,Language="en",FontFamily="Gotham",AccentGradient=nil,Registry={},ActivityLog={},ActivityListeners={},CornerRadius=14,DPIScale=1,NotifySide="Right",ShowCustomCursor=true,Cursor="Default",CursorStyles={"Default"},ForceCheckbox=false,ShowToggleFrameInKeybinds=true,ToggleKeybind=Enum.KeyCode.RightControl,Scheme={BackgroundColor=c.PaneMid,MainColor=c.PaneTop,AccentColor=c.AccentDeep,OutlineColor=c.PaneTop,FontColor=c.TextPrimary,RedColor=c.Danger,DarkColor=c.PaneBottom,WhiteColor=Color3.new(1,1,1),Font=a0}}
local function a(i,j,k)
local l=Instance.new(i)
for m,n in pairs(j)do
l[m]=n end
if k then
l.Parent=k end
return l end
local function h(i,j,k)
local l=ca:Create(i,j,k)
l:Play()
return l end
local function ab(i,j)
return a("UICorner",{CornerRadius=UDim.new(0,j)},i)end
local ac={Bound={},Corners={}}
function ac.Get(i,j)
return b.Current.set[i]or j end
function ac.Bind(i,j)
ac.Bound[i]=j
j(i)
return i end
function ac.Corner(i,j,k,l)
local m=k..j
local n=ac.Corners[m]
if not n then
n=function(o)
o.CornerRadius=UDim.new(0,math.floor(j*ac.Get(k,l)/l+.5))end
ac.Corners[m]=n end
return ac.Bind(a("UICorner",{},i),n)end
local function ce(i)
i.Thickness=ac.Get("Border",1)end
function ac.Border(i,j)
local k=a("UIStroke",{ApplyStrokeMode=Enum.ApplyStrokeMode.Border,Transparency=j},i)
ac.Bound[k]=ce
if ac.Get("Border",1)~=1 then
ce(k)end
return k end
local aS={}
local function aF()
return ac.Get("TextSize",100)/100 end
local function aT(i)
local j=i.TextSize
aS[i]=j
if aF()~=1 then
i.TextSize=j*aF()end
return i end
function ac.Apply()
local i=aF()
for j,k in pairs(aS)do
if j.Parent==nil then
aS[j]=nil else
j.TextSize=k*i end end
for j,k in pairs(ac.Bound)do
if j.Parent==nil then
ac.Bound[j]=nil else
k(j)end end end
local ad
local function bJ(i)
if typeof(i)=="function"then
return i()end
return c[i]end
local function cf(i)
for j,k in ipairs(i)do
local l=f.Registry[k[1]]
k[3]=k[3]or l and l[k[2]]or k[1][k[2]]end
return function(j,k)
for l,m in ipairs(i)do
local n=m[3]
if typeof(n)~="number"then
n=bJ(n)end
local o=1-(1-n)*j
if m[4]then
m[4]:Cancel()end
m[4]=k and h(m[1],k,{[m[2]]=o})
if not k then
m[1][m[2]]=o end end end end
local a1={}
local aL=nil
local bu={}
local a2={Members={}}
local bK={a2}
local function cM(i)
local j={hidden=i,stale=false,Members={}}
table.insert(bK,j)
return j end
local function cg(i)
local j=bu[i]or a2
j.Members[i],bu[i],a1[i],f.Registry[i]=nil,nil,nil,nil end
setmetatable(f.Registry,{__newindex=function(i,j,k)
rawset(i,j,k)
a2.Members[j]=k end})
local cN=1000
local bL,bM=0,false
local function cO()
local i=f.Registry
for j in pairs(i)do
if j.Parent==nil then
cg(j)end end
for j in pairs(ac.Bound)do
if j.Parent==nil then
ac.Bound[j]=nil end end
for j in pairs(aS)do
if j.Parent==nil then
aS[j]=nil end end end
local function d(i,j)
local k=f.Registry[i]
local l=a1[i]
if not k then
k={}
rawset(f.Registry,i,k)
bu[i]=aL
local m=aL or a2
m.Members[i]=k
bL+=1
if bL>=cN and not bM then
bM=true
task.defer(function()
bM,bL=false,0
if not f.Unloaded then
cO()end end)end end
if not l then
l={}
a1[i]=l end
for m,n in pairs(j)do
local o=bJ(n)
k[m]=n
l[m]=o
i[m]=o end
return i end
local function ch(i,j,k)
if not k and i.Parent==nil then
return cg(i)end
local l=a1[i]
if not l then
l={}
a1[i]=l end
for m,n in pairs(j)do
local o=bJ(n)
if l[m]~=o or not(k or m=="Rotation")then
l[m]=o
i[m]=o end end end
local function bb(i,j,k)
for l,m in ipairs(bK)do
if m.hidden or(j and m~=a2)then
m.stale=true else
for n,o in pairs(m.Members)do
if not(k and k[n])then
ch(n,o,i)end end end end end
local function ci(i)
local j=i.ActiveTab
local k=j and rawget(j,"Scroller")
if not k then
return function()
return nil end end
local l={}
local m,n=k.CanvasPosition.Y,k.AbsoluteSize.Y
local o=k.AbsolutePosition.Y-n/2
for p in pairs(j.Host.Scope.Members)do
local q=p
while q and not q:IsA"GuiObject"do
q=q.Parent end
if q then
local r=q.AbsolutePosition.Y
if r>o+n*2 or r+q.AbsoluteSize.Y<o then
l[p]=true end end end
for p,q in ipairs(i.Tabs)do
if q~=j and not q.Open and q.Drawer.Size.Y.Offset==0 then
for r,s in ipairs(q.Drawer:GetDescendants())do
l[s]=true end end end
return function()
if l and(i.ActiveTab~=j or math.abs(k.CanvasPosition.Y-m)>n/4)then
l=nil end
return l end end
local function cP(i)
if not i.stale then
return end
i.stale=false
for j,k in pairs(i.Members)do
ch(j,k,false)end end
local function ao()
local i={}
return function(j,k,l)
local m=i[j]
if not m then
m={}
i[j]=m elseif m[k]==l then
return end
m[k]=l
j[k]=l end end
local function aM()
local i=b.Painted.Accent
return i and i.Sequence or ColorSequence.new(c.AccentDeep,c.Accent)end
local function cj()
local i=b.Painted.Toggles
return i and i.Sequence or aM()end
local function cQ()
local i=b.Painted.Sliders
return i and i.Sequence or aM()end
local bN=ColorSequence.new(Color3.new(1,1,1))
local function aG(i,j,k)
return{Color=function()
local l=b.Painted[i]
if l then
return l.Sequence end
return k and k()or bN end,Rotation=function()
local l=b.Painted[i]
return l and l.Angle or j end}end
function f:Log(i)
table.insert(self.ActivityLog,1,{time=os.date"%H:%M:%S",title=tostring(i)})
while#self.ActivityLog>20 do
table.remove(self.ActivityLog)end
for j,k in ipairs(self.ActivityListeners)do
self:SafeCallback(k)end end
local function bO()
local i=f.Scheme
i.BackgroundColor=c.PaneMid
i.MainColor=c.PaneTop
i.AccentColor=c.AccentDeep
i.OutlineColor=c.PaneTop:Lerp(c.AccentDeep,.35)
i.FontColor=c.TextPrimary
i.DarkColor=c.PaneBottom end
local cR={BackgroundTransparency=1,TextSize=14,TextXAlignment=Enum.TextXAlignment.Left,TextTruncate=Enum.TextTruncate.AtEnd}
local a3={Bold={FontFace=function()
return ai.Bold end},Medium={FontFace=function()
return ai.Medium end},Mono={FontFace=function()
return ai.Mono end}}
local function ae(i,j,k)
local l=Instance.new"TextLabel"
for m,n in pairs(cR)do
if j[m]==nil then
l[m]=n end end
for m,n in pairs(j)do
if m~="FontFace"then
l[m]=n end end
local m=j.FontFace
d(l,a3[if m==bq then"Mono"elseif m==ah then"Medium"else"Bold"])
if not k then
aT(l)end
l.Parent=i
return l end
local function ap(i,j,k)
local l=b9:GetTextSize(i,j,k,Vector2.new(4000,200)).X
return math.ceil(l*aF()*ai.Room)end
local function bP(i,j)
local k={}
for l,m in pairs(i)do
k[l]=m end
for l,m in pairs(j or{})do
k[l]=m end
return k end
local function cS(i,j)
local k={}
for l,m in ipairs(i)do
if m~=j then
table.insert(k,m)end end
return k end
local bc,bd
local function aH()
if bc then
return bc end
local i=f.ScreenGui
local j=i and i.Parent and i.AbsoluteSize
if j and j.X>0 then
bc=j
return j end
local k=ba.CurrentCamera
return k and k.ViewportSize or Vector2.new(1280,720)end
local function ck()
local i=f.ScreenGui
if not(i and i.Parent)then
return a9:GetGuiInset().Y end
bd=bd or math.max(0,-i.AbsolutePosition.Y)
return bd end
local function cl()
local i=ba.CurrentCamera
return i and i.ViewportSize or Vector2.new(1280,720)end
local function cT(i)
local j=cl()
return Vector2.new(i.X.Scale*j.X+i.X.Offset,i.Y.Scale*j.Y+i.Y.Offset)end
local function cm(i)
if typeof(i)=="number"then
return"rbxassetid://"..i end
if typeof(i)=="string"then
if i:match"^rbxasset"or i:match"^https?://"then
return i end
if tonumber(i)then
return"rbxassetid://"..i end
return f.Icons[i]end
return nil end
local function cU(i)
if typeof(i)=="EnumItem"then
return i end
local j=i
if typeof(i)=="table"then
j=i.Value end
if typeof(j)=="string"then
local k,l=pcall(function()
return Enum.KeyCode[j]end)
if k then
return l end end
return nil end
local cV={LeftShift="LShift",RightShift="RShift",LeftControl="LCtrl",RightControl="RCtrl",LeftAlt="LAlt",RightAlt="RAlt",LeftSuper="LCmd",RightSuper="RCmd",Return="Enter",Backspace="Back",CapsLock="Caps",Escape="Esc",PageUp="PgUp",PageDown="PgDn",MB1="MB1",MB2="MB2",MB3="MB3",Zero="0",One="1",Two="2",Three="3",Four="4",Five="5",Six="6",Seven="7",Eight="8",Nine="9"}
local function bQ(i)
if not i or i==""or i=="None"then
return"None"end
return cV[i]or i end
local function aw(i)
return i.UserInputType==Enum.UserInputType.MouseButton1 or i.UserInputType==Enum.UserInputType.Touch end
local function cW(i)
return i.UserInputType==Enum.UserInputType.MouseMovement or i.UserInputType==Enum.UserInputType.Touch end
local bv={}
local function aB(i,j,k)
local l=i.UserInputType==Enum.UserInputType.Touch
local m,n={os.clock()},{i.Position}
local o,p
local function q()
o:Disconnect()
p:Disconnect()
bv[q]=nil end
bv[q]=true
o=at.InputChanged:Connect(function(r)
if not cW(r)or l and r~=i then
return end
local s=#m
if s>=64 then
m,n,s=table.move(m,33,s,1,{}),table.move(n,33,s,1,{}),s-32 end
m[s+1],n[s+1]=os.clock(),r.Position
j(r.Position)end)
p=i.Changed:Connect(function()
local r=i.UserInputState
if r~=Enum.UserInputState.End and r~=Enum.UserInputState.Cancel then
return end
q()
if not k then
return end
local s,t,u,v=os.clock(),1,#m,Vector2.zero
while t<u and s-m[t]>.1 do
t+=1 end
local w=m[u]-m[t]
if r==Enum.UserInputState.End and s-m[u]<.05 and w>.005 then
local x=n[u]-n[t]
v=Vector2.new(x.X,x.Y)/w end
k(v,r==Enum.UserInputState.Cancel)end)end
local function bw(i,j,k,l,m)
m=m or 0
i.InputBegan:Connect(function(n)
if not aw(n)then
return end
local o,p=0,0
local function q(r)
local s,t=i.AbsolutePosition,i.AbsoluteSize
local u=m*t.Y/math.max(1,i.Size.Y.Offset)
return math.clamp((r.X-o-s.X-u)/math.max(1,t.X-u*2),0,1),math.clamp((r.Y-p-s.Y)/math.max(1,t.Y),0,1)end
local r,s=q(n.Position)
local t,u=j(r,s)
if t==false then
return end
if t then
local v=i.AbsoluteSize
local w,x=(r-t)*v.X,u and(s-u)*v.Y or 0
if math.abs(w)<14 and math.abs(x)<14 then
o,p=w,x else
k(r,s)end end
aB(n,function(v)
k(q(v))end,l)end)end
local function cX()
local i,j=pcall(function()
return cG.Network.ServerStatsItem["Data Ping"]:GetValue()end)
if i and typeof(j)=="number"and j>0 then
return j end
local k=aE.LocalPlayer
if k then
local l,m=pcall(k.GetNetworkPing,k)
if l and typeof(m)=="number"and m>0 then
return m*1000 end end
return nil end
local function bR(i)
local j={}
if cH then
table.insert(j,cF)else
if typeof(gethui)=="function"then
local k,l=pcall(gethui)
if k and typeof(l)=="Instance"then
table.insert(j,l)end end
table.insert(j,cD)
if aE.LocalPlayer then
table.insert(j,aE.LocalPlayer:WaitForChild"PlayerGui")end end
for k,l in ipairs(j)do
if pcall(function()
i.Parent=l end)and i.Parent==l then
return end end end
function f:GiveSignal(i)
table.insert(self.Signals,i)
return i end
local function cY(i,...)
local j,k=pcall(i,...)
if not j then
warn("[FishyUI] callback error: "..tostring(k))end end
function f:SafeCallback(i,...)
if typeof(i)=="function"then
task.spawn(cY,i,...)end end
local aa={active={},pending={},stepping=false,connection=nil,frame=0}
local cZ=1/240
function aa.Solve(i,j,k,l,m,n)
local o,p=math.sqrt(l),i-k
local q=math.exp(-o*m*n)
if m>=1 then
local r=j+o*p
return k+(p+r*n)*q,(j-o*r*n)*q end
local r,s=o*math.sqrt(1-m*m),o*m
local t,u=math.sin(r*n),math.cos(r*n)
local v=(j+s*p)/r
return k+(p*u+v*t)*q,(j*u-(s*v+r*p)*t)*q end
function aa.Wake(i)
if f.Unloaded then
return end
if aa.stepping then
aa.pending[i]=true else
aa.active[i]=true end
if aa.connection then
return end
aa.connection=aQ.RenderStepped:Connect(function(j)
j=math.min(j,.25)
local k=math.min(j,1/20)
local l=math.max(1,math.ceil(k/cZ))
local m=k/l
aa.frame+=1
aa.stepping=true
for n in pairs(aa.active)do
local o=false
if n.Whole then
o=n:Step(j)else
for p=1,l do
o=n:Step(m)
if not o then
break end end end
if n.Render then
n:Render()end
if not o then
aa.active[n]=nil end end
aa.stepping=false
for n in pairs(aa.pending)do
aa.active[n]=true
aa.pending[n]=nil end
if next(aa.active)==nil then
aa.connection:Disconnect()
aa.connection=nil end end)end
function aa.Stop()
if aa.connection then
aa.connection:Disconnect()end
aa.connection=nil
table.clear(aa.active)
table.clear(aa.pending)end
local function be(i,j,k,l,m)
m=m or.01
local n={value=k,velocity=0,target=k,Whole=true}
function n:Step(o)
self.value,self.velocity=aa.Solve(self.value,self.velocity,self.target,i,j,o)
if math.abs(self.target-self.value)<m and math.abs(self.velocity)<m*10 then
self.value,self.velocity=self.target,0
return false end
return true end
function n:Render()
l(self.value,self.velocity)end
function n:Set(o)
if o==self.target and self.value==o and self.velocity==0 then
return end
self.target=o
aa.Wake(self)end
function n:Snap(o)
self.value,self.target,self.velocity=o,o,0
l(o,0)end
l(k,0)
return n end
local function cn(i,j,k)
if typeof(k)=="number"then
i[j]=k else
d(i,{[j]=k})end end
local function bx(i,j,k,l)
local m=d(a("ImageLabel",{Name="GlassEdge",Size=UDim2.fromScale(1,1),BackgroundTransparency=1,BorderSizePixel=0,Image=cd.GlassEdge,ScaleType=Enum.ScaleType.Slice,SliceCenter=Rect.new(50,50,78,78),SliceScale=math.max(j,1)/e.SliceBaseRadius,ZIndex=l or 1},i),{ImageColor3=function()
return b.Current.paint.Edge and Color3.new(1,1,1)or c.Rim end})
cn(m,"ImageTransparency",k)
d(a("UIGradient",{Rotation=104,Transparency=ay(0,0,.50,.30,1,.08)},m),{Color=cL})
return m end
local function a4(i,j,k,l)
local m=d(a("ImageLabel",{Name="Shadow",AnchorPoint=Vector2.new(.5,.5),Position=UDim2.fromScale(.5,.5),Size=UDim2.new(1,j*2,1,j*2),BackgroundTransparency=1,Image=cd.GlassGlow,ScaleType=Enum.ScaleType.Slice,SliceCenter=Rect.new(50,50,78,78),SliceScale=j/e.GlowRingInset,ZIndex=l or 0},i),{ImageColor3="Shadow"})
cn(m,"ImageTransparency",k)
return m end
local function c_(i,j,k,l)
local m=d(a("Frame",{Name="Specular",AnchorPoint=Vector2.new(.5,0),Position=UDim2.new(.5,0,0,1),Size=UDim2.new(1,-j,0,1),BackgroundColor3=Color3.new(1,1,1),BorderSizePixel=0,ZIndex=l or 1},i),{BackgroundTransparency=function()
return 1-(1-k)*(1-c.Calm)end})
a("UIGradient",{Transparency=ay(0,1,.5,0,1,1)},m)
return m end
local function by()
local i=c.PaneMid
return math.clamp((i.R*.3+i.G*.6+i.B*.1-.35)/.3,0,1)end
local function aU(i)
local j,k=b.Painted.Popups,b.Painted.Window
if j then
return b.Sample(j.Stops,i)end
local l=if k and#k.Stops>1 then.3 else 1
local m=c.LensTint
local n=(1-by())*(.2+.8*math.clamp((math.max(c.Rim.R,c.Rim.G,c.Rim.B)-.58)/.42,0,1))*(1-.7*c.Calm)
local o=Color3.new(m.R*.54,m.G*.56,m.B*(.76-.2*c.Calm))
local p,q=c.PaneMid:Lerp(c.PaneTop,l):Lerp(o,.42*n),c.PaneMid:Lerp(o,.3*n)
local r=c.PaneMid:Lerp(c.PaneBottom,l):Lerp(o,.2*n):Lerp(c.AccentDeep,.08)
if i<.5 then
return p:Lerp(q,i*2)end
return q:Lerp(r,i*2-1)end
local function bz()
return ColorSequence.new{ColorSequenceKeypoint.new(0,aU(0)),ColorSequenceKeypoint.new(.5,aU(.5)),ColorSequenceKeypoint.new(1,aU(1))}end
local function aV()
local i,j=aU(.5),c.Accent
for k=1,20 do
if b.Contrast(j,i)>=b.READABLE then
break end
j=j:Lerp(c.TextPrimary,.1)end
return j end
local function bf()
return math.max(0,c.BorderTransparency-.12)end
local function bS(i,j,k,l)
i.BackgroundColor3=Color3.new(1,1,1)
i.BorderSizePixel=0
d(i,{BackgroundTransparency=l and"WindowClear"or"PaneTransparency"})
local m=ab(i,j)
local n=d(a("UIGradient",{Rotation=115},i),l and aG("Window",115,bI)or aG("Popups",90,bz))
if l then
d(n,{Transparency=function()
return ay(0,.05*(1-c.Calm),1,.08*(1-c.Calm))end})end
local o=d(ac.Border(i),{Color="Rim",Transparency="BorderTransparency"})
a("UIGradient",{Rotation=110,Transparency=ay(0,0,.45,.72,1,.4)},o)
local p=c_(i,j*4,.35,k-1)
local q=bx(i,j,"EdgeTransparency",k)
return{Corner=m,Border=o,Specular=p,Edge=q}end
local function c0()
return 1-c.CardFill end
local function c1()
return b.Current.paint.Borders and.4 or.68+c.BorderTransparency*.3 end
local function co(i)
return function()
return b.Painted[i]and Color3.new(1,1,1)or c.Deep end end
local function bT()
return.5+.28*math.max(by(),c.Field.G)end
local function bg()
return if b.Current.paint.Borders then c.Rim else c.Rim:Lerp(c.LensTint,math.max(by(),.85))end
local function bA(i,j,k)
local l=bS(i,j,k)
d(i,{BackgroundTransparency="PopupClear"})
return l end
local aN,aI,a5,ax=1,2,3,4
local function bh(i,j)
local k={t=-1}
k.Clip=a("Frame",{Name="Join",BackgroundTransparency=1,ClipsDescendants=true,Visible=false,ZIndex=j},i)
k.Ring=a("Frame",{BackgroundTransparency=1,AnchorPoint=Vector2.new(.5,.5)},k.Clip)
local function l(m,n)
local o=a("Frame",{BackgroundTransparency=1,Position=UDim2.fromOffset(n,n),Size=UDim2.new(1,-n*2,1,-n*2),ZIndex=m},k.Ring)
a("UICorner",{CornerRadius=UDim.new(.5,0)},o)
return a("UIStroke",{},o)end
k.GlassStroke,k.RimStroke=l(1,0),l(2,1)
d(k.RimStroke,{Color="Rim",Transparency=bf})
d(k.GlassStroke,{Color=function()
return aU(math.max(0,k.t))end})
function k.Place(m,n,o,p,q,r,s,t,u)
m(k.Clip,"Visible",p>=1)
if p<1 then
return end
local v=3
local w=if n<=aI then not o else o
local x,y,z,A
if n%2==1 then
x,y=w and q-p or s-v,n==aN and r or t-p
z,A=w and 0 or p+v,n==aN and p or 0
m(k.Clip,"Size",UDim2.fromOffset(p+v,p))else
x,y=n==ax and q or s-p,w and r-p or t-v
z,A=n==ax and p or 0,w and 0 or p+v
m(k.Clip,"Size",UDim2.fromOffset(p,p+v))end
m(k.Clip,"Position",UDim2.fromOffset(x,y))
m(k.Ring,"Position",UDim2.fromOffset(z,A))
m(k.Ring,"Size",UDim2.fromOffset(p*2,p*2))
m(k.GlassStroke,"Thickness",math.ceil(p*.45)+v+2)
local B=math.floor(math.clamp((y+p/2)/math.max(1,u),0,1)*20+.5)/20
if B~=k.t then
k.t=B
k.GlassStroke.Color=aU(B)end end
return k end
local function bB(i,j)
i.BorderSizePixel=0
d(i,{BackgroundColor3=co"Cards",BackgroundTransparency=c0})
ac.Corner(i,j,"CardCorner",12)
d(a("UIGradient",{},i),aG("Cards",90))
return d(ac.Border(i),{Color="Rim",Transparency=c1})end
local function aW(i,j,k)
local function l()
return not k and b.Painted.Fields end
i.BorderSizePixel=0
d(i,{BackgroundColor3=function()
return l()and Color3.new(1,1,1)or c.Field end,BackgroundTransparency=function()
if l()then
return.12 end
return math.min(c.FieldTransparency,.5+.4*math.max(by(),c.Field.G))end})
ac.Corner(i,j,"ButtonCorner",9)
local m=a("UIGradient",{Transparency=ay(0,0,1,.35),Rotation=90},i)
if not k then
d(m,aG("Fields",90))end
return d(ac.Border(i,.78),{Color=bg})end
local function cp(i,j,k,l)
local m=f.Registry[i].BackgroundTransparency
local function n()
local o=m()
return k.Disabled and o+(1-o)*.5 or o end
d(i,{BackgroundTransparency=n})
return function()
l.TextTransparency=k.Disabled and.5 or 0
i.BackgroundTransparency,j.Transparency=n(),k.Disabled and.9 or.78 end end
local function bU(i,j,k,l)
local m=a("Frame",{Name="Fill",BackgroundColor3=Color3.new(1,1,1),BorderSizePixel=0,ZIndex=j},i)
d(a("UIGradient",{},m),{Color=k,Rotation=function()
local n=b.Painted[l]or b.Painted.Accent
return n and n.Angle or 0 end})
return m end
local function bV(i,j,k,l)
local m=d(a("Frame",{Name="Knob",AnchorPoint=Vector2.new(.5,.5),Size=UDim2.fromOffset(j,j),BorderSizePixel=0,ZIndex=l},i),{BackgroundColor3=function()
return(b.Current.paint.Knobs or c.Knob.G>.5)and c.Knob or Color3.new(1,1,1)end})
if k then
ab(m,k)end
d(a("UIStroke",{Transparency=.65},m),{Color=function()
return b.Current.paint.Knobs and b.Luminance(c.Knob)<.2 and Color3.new(1,1,1)or c.Ink end})
return m end
local function bW()
return b.Painted.Tabs and.25 or.62 end
local function aX(i,j,k,l,m)
local n=d(a("Frame",{Name="Lens",AnchorPoint=Vector2.new(.5,.5),Position=UDim2.fromScale(.5,.5),Size=UDim2.fromScale(1,1),BackgroundColor3=Color3.new(1,1,1),BorderSizePixel=0,ZIndex=k},i),{BackgroundTransparency=bW})
ab(n,j)
d(a("UIGradient",{Transparency=NumberSequence.new(0,m and 0 or.63)},n),aG("Tabs",0,aM))
if l then
d(a("UIStroke",{ApplyStrokeMode=Enum.ApplyStrokeMode.Border,Transparency=.6},n),{Color="Accent"})end
return n end
local function bi(i,j,k,l,m)
local n=a("Frame",{Name="Tile",AnchorPoint=Vector2.new(.5,.5),Size=UDim2.fromOffset(k,l),BackgroundColor3=Color3.new(1,1,1),BorderSizePixel=0,ZIndex=j},i)
ab(n,m or 8)
d(a("UIGradient",{Rotation=45},n),{Color=aM})
return n end
local function c2(i,j)
local k=math.max(i.AbsoluteSize.X,i.AbsoluteSize.Y)
local l=d(a("Frame",{Name="Pulse",AnchorPoint=Vector2.new(.5,.5),Position=UDim2.fromScale(.5,.5),Size=UDim2.fromOffset(0,0),BackgroundTransparency=.72,BorderSizePixel=0,ZIndex=j or 5},i),{BackgroundColor3="Accent"})
ab(l,999)
h(l,g.Move,{Size=UDim2.fromOffset(k*1.3,k*1.3),BackgroundTransparency=1})
task.delay(g.Move.Time,function()
l:Destroy()end)end
local function cq(i,j,k)
local l=a("TextButton",{Name=j,Text="",AutoButtonColor=false,BackgroundTransparency=1,AnchorPoint=Vector2.new(1,0),Position=UDim2.new(1,k,0,13),Size=UDim2.fromOffset(e.HeaderButton,e.HeaderButton),ZIndex=20},i)
local m
local function n(o)
if not m then
m=d(a("Frame",{Name="Plate",AnchorPoint=Vector2.new(.5,.5),Position=UDim2.fromScale(.5,.5),Size=UDim2.new(1,-6,0,24),BackgroundTransparency=1,BorderSizePixel=0,ZIndex=20},l),{BackgroundColor3="LensTint"})
ab(m,7)end
h(m,o and g.Hover or g.Leave,{BackgroundTransparency=o and.8 or 1})end
local o=a("UIScale",{Scale=1},l)
l.MouseEnter:Connect(function()
n(true)
h(o,g.Enter,{Scale=1.08})
ad"Hover"end)
l.MouseLeave:Connect(function()
n(false)
h(o,g.Leave,{Scale=1})end)
l.MouseButton1Down:Connect(function()
h(o,g.Press,{Scale=.9})end)
l.MouseButton1Up:Connect(function()
h(o,g.Enter,{Scale=1.08})end)
l.MouseButton1Click:Connect(function()
ad"Press"end)
return l end
local function c3(i,j)
local k=a("TextButton",{Name="Close",Text="",AutoButtonColor=false,BackgroundTransparency=1,AnchorPoint=Vector2.new(1,0),Position=UDim2.new(1,-10,0,10),Size=UDim2.fromOffset(18,18),ZIndex=30},i)
local l=d(a("Frame",{Size=UDim2.fromScale(1,1),BackgroundTransparency=.9,BorderSizePixel=0,ZIndex=30},k),{BackgroundColor3="LensTint"})
ab(l,6)
local m=d(a("Frame",{AnchorPoint=Vector2.new(.5,.5),Position=UDim2.fromScale(.5,.5),Size=UDim2.fromOffset(9,2),BorderSizePixel=0,ZIndex=31},k),{BackgroundColor3="TextSecondary"})
ab(m,1)
k.MouseEnter:Connect(function()
h(l,g.Hover,{BackgroundTransparency=.76})
h(m,g.Hover,{Size=UDim2.fromOffset(11,2),BackgroundColor3=c.TextPrimary})
ad"Hover"end)
k.MouseLeave:Connect(function()
h(l,g.Leave,{BackgroundTransparency=.9})
h(m,g.Leave,{Size=UDim2.fromOffset(9,2),BackgroundColor3=c.TextSecondary})end)
k.MouseButton1Click:Connect(function()
j:ClosePopup()end)
return k end
local function a6(i,j,k,l)
local m=k.Axis~="X"
local n,o=m and i.Position.X or i.Position.Y,m and i.Size.X or i.Size.Y
local p={Whole=true,value=0,velocity=0,target=0,targetFn=nil,length=k.Height or k.Width,press=0,pressVelocity=0,pressTarget=0,holdUntil=0}
local function q()
if p.targetFn then
return p.targetFn()end
return p.target end
local r=ao()
local function s()
local t=math.abs(p.velocity)
local u=math.min(k.MaxStretch,t*k.StretchPerSpeed)
local v=p.value-u*(p.velocity>=0 and.65 or.35)
local w=(u/k.MaxStretch)*k.Squash
local x=math.max(0,p.press)
if m then
r(i,"Position",UDim2.new(n.Scale,n.Offset,0,v))
r(i,"Size",UDim2.new(o.Scale,o.Offset,0,p.length+u))
r(j,"Size",UDim2.new(1,-(w+x*k.PressX)*2,1,-x*k.PressY*2))else
r(i,"Position",UDim2.new(0,v,n.Scale,n.Offset))
r(i,"Size",UDim2.new(0,p.length+u,o.Scale,o.Offset))
r(j,"Size",UDim2.new(1,-x*k.PressX*2,1,-(w+x*k.PressY)*2))end
if l then
local y=math.min(1,t/700)
l.ImageTransparency=k.FlareRest-(k.FlareRest-k.FlarePeak)*y end end
local t,u=-1,0
function p:Step(v)
if t~=aa.frame then
t,u=aa.frame,q()end
local w=u
self.value,self.velocity=aa.Solve(self.value,self.velocity,w,af.Move,af.Give,v)
self.press,self.pressVelocity=aa.Solve(self.press,self.pressVelocity,self.pressTarget,af.Quick,af.Give,v)
if os.clock()>=self.holdUntil and math.abs(w-self.value)<.05 and math.abs(self.velocity)<.5 and math.abs(self.pressTarget-self.press)<.002 and math.abs(self.pressVelocity)<.02 then
self.value,self.velocity=w,0
self.press,self.pressVelocity=self.pressTarget,0
return false end
return true end
p.Render=s
function p:SetTarget(v)
if typeof(v)=="function"then
self.targetFn=v else
self.targetFn,self.target=nil,v end
t=-1
aa.Wake(self)end
function p:Wake(v)
if v then
self.holdUntil=math.max(self.holdUntil,os.clock()+v)end
aa.Wake(self)end
function p:Snap()
self.value,self.velocity=q(),0
s()end
function p:SetPressed(v)
self.pressTarget=v and 1 or 0
aa.Wake(self)end
return p end
local aj={New={},Lists={}}
function aj.Clip(i,j)
local k=aj.Lists[i]
local l=i.AbsolutePosition.Y
local m=l+i.AbsoluteWindowSize.Y
for n=#k,1,-1 do
local o=k[n]
if not o.Parent then
table.remove(k,n)else
local p=o.AbsoluteSize
local q,r=o.AbsolutePosition.Y+p.Y/2,math.max(p.X,p.Y)/2
local s=q-r>=l-.5 and q+r<=m+.5
if o.Visible~=s then
j[o]=s end end end end
function aj.Look(i)
local j={}
for k in pairs(i)do
if aj.Lists[k]then
aj.Clip(k,j)end end
for k,l in pairs(j)do
k.Visible=l end end
function aj.Sort()
aj.Due=false
local i,j={},{}
for k,l in ipairs(aj.New)do
local m=l:FindFirstAncestorWhichIsA"ScrollingFrame"
if m then
local n=aj.Lists[m]
if not n then
n={}
aj.Lists[m]=n
local function o()
if#aj.New>0 then
aj.Sort()end
aj.Look{[m]=true}end
for p,q in ipairs{"CanvasPosition","AbsoluteSize","AbsoluteCanvasSize"}do
m:GetPropertyChangedSignal(q):Connect(o)end
m.Destroying:Connect(function()
aj.Lists[m]=nil end)end
table.insert(n,l)
i[m]=true elseif l.Parent and not l:FindFirstAncestorWhichIsA"ScreenGui"then
table.insert(j,l)end end
aj.New=j
aj.Look(i)end
function aj.Add(i)
table.insert(aj.New,i)
if aj.Due then
return end
aj.Due=true
task.delay(0,aj.Sort)end
local function cr(i,j)
local k=a("Frame",{Name="Chevron",AnchorPoint=Vector2.new(.5,.5),BackgroundTransparency=1,Size=UDim2.fromOffset(10,10),ZIndex=j},i)
local l={}
for m,n in ipairs{45,-45}do
l[m]=a("Frame",{AnchorPoint=Vector2.new(.5,.5),Position=UDim2.new(.5,0,.5,m==1 and-2 or 2),Size=UDim2.fromOffset(6,1.5),Rotation=n,BorderSizePixel=0,ZIndex=j},k)
aj.Add(l[m])end
return k,l end
local function c4(i,j)
local k=a("Frame",{Name="Check",AnchorPoint=Vector2.new(.5,.5),Position=UDim2.fromScale(.5,.5),BackgroundTransparency=1,Size=UDim2.fromOffset(12,12),ZIndex=j},i)
local l=d(a("Frame",{AnchorPoint=Vector2.new(.5,.5),Position=UDim2.fromOffset(2.9,7.3),Size=UDim2.fromOffset(0,2),Rotation=45,BorderSizePixel=0,ZIndex=j},k),{BackgroundColor3=aq})
local m=d(a("Frame",{AnchorPoint=Vector2.new(.5,.5),Position=UDim2.fromOffset(7.3,5.6),Size=UDim2.fromOffset(0,2),Rotation=-50,BorderSizePixel=0,ZIndex=j},k),{BackgroundColor3=aq})
ab(l,1)
ab(m,1)
aj.Add(l)
aj.Add(m)
local n=0
local function o(p,q)
n+=1
local r=n
if q then
l.Size=UDim2.fromOffset(p and 4.5 or 0,2)
m.Size=UDim2.fromOffset(p and 9 or 0,2)
return end
if p then
h(l,g.Press,{Size=UDim2.fromOffset(4.5,2)})
task.delay(.08,function()
if r==n then
h(m,g.Exit,{Size=UDim2.fromOffset(9,2)})end end)else
h(m,g.Exit,{Size=UDim2.fromOffset(0,2)})
h(l,g.Exit,{Size=UDim2.fromOffset(0,2)})end end
return k,o end
local ag={SessionStart=os.clock(),Fps=0,Ping=nil,Region="--",Listeners={},Running=false}
function ag.Strength(i)
if not i or i<=0 then
return 0 end
if i<=e.PingGood then
return 3 end
if i<=e.PingFair then
return 2 end
return 1 end
function ag.StrengthColor(i)
if i>=3 then
return c.Accent end
if i==2 then
return c.Warning end
return c.Danger end
function ag.Clock(i)
i=math.max(0,math.floor(i))
return string.format("%02d:%02d:%02d",math.floor(i/3600),math.floor(i%3600/60),i%60)end
function ag.OnTick(i)
table.insert(ag.Listeners,i)end
function ag.Tell()
for i,j in ipairs(ag.Listeners)do
f:SafeCallback(j)end end
function ag.Start()
if ag.Running then
return end
ag.Running=true
task.spawn(function()
local i=aE.LocalPlayer
if not i then
return end
local j,k=pcall(function()
return cE:GetCountryRegionForPlayerAsync(i)end)
if j and typeof(k)=="string"and k~=""then
ag.Region=k end end)
local function i()
ag.Ping=cX()
ag.Tell()end
local function j()
if f.Unloaded then
return end
i()
ag.Timer=task.delay(1,j)end
task.defer(j)end
local bX,aO={},nil
function ag.CountFrames(i,j)
bX[i]=j or nil
if next(bX)==nil then
if aO then
aO:Disconnect()end
aO=nil elseif not aO then
local k,l,m=0,0,.25
aO=aQ.Heartbeat:Connect(function(n)
k+=1
l+=n
if l<m then
return end
ag.Fps=math.floor(k/l+.5)
k,l=0,0
if m<1 then
m=1
ag.Tell()end end)end end
function ag.Stop()
table.clear(bX)
if aO then
aO:Disconnect()end
aO=nil
if ag.Timer then
task.cancel(ag.Timer)end
ag.Timer=nil end
local bj=av.."/setup.json"
local ak={TabOrder={},Folds={},FontFamily="Gotham",Pill=""}
local function aY()
if typeof(writefile)~="function"then
return end
pcall(function()
if typeof(isfolder)=="function"and typeof(makefolder)=="function"and not isfolder(av)then
makefolder(av)end
writefile(bj,bp:JSONEncode(ak))end)end
local function c5()
if typeof(readfile)~="function"or typeof(isfile)~="function"then
return end
pcall(function()
if not isfile(bj)then
return end
local i=bp:JSONDecode(readfile(bj))
if typeof(i)~="table"then
return end
for j,k in pairs(i)do
if typeof(k)==typeof(ak[j])then
ak[j]=k end end end)end
local function c6()
ak.FontFamily,ak.Pill,ak.SoundEnabled,ak.SoundVolume,ak.TabOrder,ak.Folds="Gotham","",true,.6,{},{}
if typeof(delfile)=="function"and typeof(isfile)=="function"then
pcall(function()
if isfile(bj)then
delfile(bj)end
if isfile(br)then
delfile(br)end end)else
aY()end end
function f:SetLanguage()
return true end
function f:T(i)
return i=="factory_reset"and"Factory Reset"or i end
local bk={{Name="Gotham",Font=Enum.Font.Gotham,Weights={400,500,700,900}},{Name="Builder",Font=Enum.Font.BuilderSans},{Name="Roboto",Font=Enum.Font.Roboto},{Name="Nunito",Font=Enum.Font.Nunito,Label=11},{Name="Ubuntu",Font=Enum.Font.Ubuntu},{Name="Source",Font=Enum.Font.SourceSans,Label=12},{Name="Titillium",Font=Enum.Font.TitilliumWeb,Label=12},{Name="Josefin",Font=Enum.Font.JosefinSans,Label=11},{Name="Oswald",Font=Enum.Font.Oswald,Label=12},{Name="Merriweather",Font=Enum.Font.Merriweather,Room=1.08},{Name="Fredoka",Font=Enum.Font.FredokaOne,Weights={400}},{Name="Mono",Font=Enum.Font.RobotoMono,Room=1.12}}
for i,j in ipairs(bk)do
j.Family=Font.fromEnum(j.Font).Family
j.Weights=j.Weights or{400,700}
b.Fonts[j.Name]=j end
local bY={[100]="Thin",[200]="ExtraLight",[300]="Light",[400]="Regular",[500]="Medium",[600]="SemiBold",[700]="Bold",[800]="ExtraBold",[900]="Heavy"}
local function bl(i,j)
return Font.new(i.Family,Enum.FontWeight[bY[math.clamp(math.floor(j/100+.5),1,9)*100]])end
local function c7(i)
if i.Learned then
return true end
local j,k=pcall(function()
return b9:GetFamilyInfoAsync(i.Family)end)
if not j or typeof(k)~="table"or typeof(k.Faces)~="table"then
return false end
local l,m={},{}
for n,o in pairs(k.Faces)do
local p=typeof(o.Weight)=="EnumItem"and o.Weight.Value or tonumber(o.Weight)
if p and bY[p]and not l[p]then
l[p]=true
table.insert(m,p)end end
if#m==0 then
return false end
table.sort(m)
i.Weights,i.Learned=m,true
return true end
local function bC()
local i=b.Current
local j=b.Fonts[i.font or ak.FontFamily]or bk[1]
local k=i.set.Weight or 500
local l=math.min(900,k+200)
local m=j.Name..k
f.FontFamily=j.Name
if ai.Id==m then
return false end
ai.Id=m
ai.Bold,ai.Medium=bl(j,l),bl(j,k)
ai.Mono=if j.Name=="Mono"then ai.Bold else bq
ai.Room=(j.Room or 1)*(1+math.max(0,l-700)/200*.08)
f.Scheme.Font=ai.Bold
return true end
function f:SetFontFamily(i)
local j=b.Current
if j.font and not self:_mayRestyle()then
return true end
ak.FontFamily=(b.Fonts[i]or bk[1]).Name
aY()
if j.font then
j.font=nil
b.Save()end
if bC()then
ac.Apply()end
bb()
return true end
local cs,bm,bZ
do
cs=as"SoundService"
local i="rbxasset://sounds/electronicpingshort.wav"
ak.SoundEnabled=true
ak.SoundVolume=.6
local j={ToggleOn={Speed=1.65,Volume=.30},ToggleOff={Speed=1.12,Volume=.24},Tick={Speed=2.30,Volume=.07,MinGap=.035},Tab={Speed=.72,Volume=.26},Open={Speed=.95,Volume=.32},Close={Speed=.66,Volume=.26},End={Speed=.8,Volume=.10,MinGap=.08},Hover={Speed=2.60,Volume=.045,MinGap=.05},Deploy={Speed=1.35,Volume=.24},Press={Speed=1.90,Volume=.16}}
local k
bm,k={},{}
local function l(m)
local n=bm[m]
if n and n.Parent then
return n end
local o=j[m]
local p=a("Sound",{Name="FishyUI_"..m,SoundId=i,PlaybackSpeed=o.Speed,Volume=o.Volume,RollOffMaxDistance=0},cs)
bm[m]=p
return p end
function ad(m,n)
if not f.SoundEnabled or f.Unloaded then
return end
local o=j[m]
if not o then
return end
local p=os.clock()
if o.MinGap and p-(k[m]or 0)<o.MinGap then
return end
k[m]=p
pcall(function()
local q=l(m)
q.Volume=o.Volume*f.SoundVolume
if n then
q.PlaybackSpeed=o.Speed*n end
q.TimePosition=0
q:Play()end)end
f.SoundEnabled=true
f.SoundVolume=.6
function f:SetSoundEnabled(m)
self.SoundEnabled=m==true
ak.SoundEnabled=self.SoundEnabled
aY()end
function f:SetSoundVolume(m)
self.SoundVolume=math.clamp(tonumber(m)or.6,0,1)
ak.SoundVolume=self.SoundVolume
aY()end
function f:PlaySound(m)
ad(m)end
function bZ()
f.SoundEnabled=ak.SoundEnabled~=false
f.SoundVolume=tonumber(ak.SoundVolume)or.6 end end
do
local i,j,k=12,124,15
function g.Pour(l,m,n,o,p,q)
local r=m:FindFirstChildOfClass"UICorner"
local s=r.CornerRadius.Offset
local t=m.AnchorPoint.Y==1
local u,v=m.Position.X.Offset,m.Position.Y.Offset-(t and p or 0)
local w={u,v,u+o,v+p}
local x=l:ToLocal(n.AbsolutePosition)
local y=x+n.AbsoluteSize/l.Scale.Scale
local z=if t then w[4]<=x.Y+1 else w[2]>=y.Y-1
local A=if not z then(x.Y+y.Y)/2 elseif t then x.Y else y.Y
local B=t and-1 or 1
local C=y.X-x.X
local D=C<60
local E=math.clamp(C/2,math.min(C,i),j)
local F=l:ToLocal(at:GetMouseLocation()).X
if F<x.X or F>y.X then
F=(x.X+y.X)/2 end
local G=E/2+math.min(k*.8,(C-E)/2)
F=math.clamp(F,x.X+G,math.max(x.X+G,y.X-G))
local H=a("Frame",{Name="Pour",BackgroundTransparency=1,Size=UDim2.fromScale(1,1)})
local I=a("Frame",{Name="Cut",BackgroundTransparency=1,ClipsDescendants=z,ZIndex=2,Position=z and UDim2.fromOffset(-4000,t and A-4000 or A)or nil,Size=UDim2.fromOffset(9000,4000)},H)
local J,K=z and 4000 or 0,if not z then 0 elseif t then 4000-A else-A
local L=a("Frame",{Name="Inner",BackgroundTransparency=1,Size=UDim2.fromOffset(o,p),ZIndex=2})
for M,N in ipairs(m:GetChildren())do
if N:IsA"GuiObject"and N.Name~="Specular"and N.Name~="GlassEdge"then
N.Parent=L end end
L.Parent=m
a("TextButton",{Name="Catcher",Text="",AutoButtonColor=false,BackgroundTransparency=1,Size=UDim2.fromScale(1,1),ZIndex=0},m)
a("Folder",{Name="PopupCatcher"},H)
m.AnchorPoint,m.ZIndex,m.ClipsDescendants=Vector2.zero,2,true
m.Parent=I
local M=a4(I,20,"ShadowTransparency",0)
M.AnchorPoint=Vector2.zero
local N=z and{bh(I,3),bh(I,3)}or{}
local O=ao()
local P,Q=t and 2 or 4,t and 4 or 2
local R={F-E/2,A,F+E/2,A}
local S,T={0,0,0,0},{R[1],A,R[3],A}
local U=true
local V={Shell=H}
function V:Step(W)
local X=(R[P]-A)/(w[P]-A)
T[P],T[Q]=U and w[P]or A,U and X>.86 and w[Q]or A
local Y=math.clamp(if not U then X*1.1-.25 elseif D then X*1.1 else X*1.25-.12,0,1)
if U then
Y=D and Y^.6 or Y*Y*(3-2*Y)end
T[1]=F-E/2+(w[1]-F+E/2)*Y
T[3]=F+E/2+(w[3]-F-E/2)*Y
local Z=false
for _=1,4 do
local al=T[_]-R[_]
if math.abs(al)>.12 or math.abs(S[_])>3 then
R[_],S[_]=aa.Solve(R[_],S[_],T[_],U and _%2==0 and af.Move or af.Quick,1,W)
Z=true else
R[_],S[_]=T[_],0 end end
return Z and(U or math.abs(R[P]-A)>3)end
function V:Render()
local W,X=math.floor(R[1]+.5),math.floor(R[2]+.5)
local Y,Z=math.max(W+2,math.floor(R[3]+.5)),math.max(X+1,math.floor(R[4]+.5))
local _,al=Y-W,Z-X
local am=math.abs((t and Z or X)-A)
local an=U and math.min(28,_*.34)*math.clamp(1.3-2*al/p,0,1)or 0
local ar=math.floor(math.min(math.max(s,an),_/2,math.max(al,4))+.5)
local az=z and math.floor(ar*math.clamp(1-am/6,0,1)+.5)or 0
local aA=t and X or X-az
O(m,"Position",UDim2.fromOffset(W+J,aA+K))
O(m,"Size",UDim2.fromOffset(_,al+az))
O(r,"CornerRadius",UDim.new(0,ar))
local aC=math.floor(math.clamp(1-math.abs(R[P]-A)/p,0,1)*18+.5)
O(L,"Position",UDim2.fromOffset(0,w[2]-aA-B*aC))
O(L,"Size",UDim2.fromOffset(q and o or _,p))
O(L,"Visible",al>26)
O(M,"Position",UDim2.fromOffset(W-20+J,aA-20+K))
O(M,"Size",UDim2.fromOffset(_+40,al+az+40))
for aD,aJ in ipairs(N)do
local aK=if aD==2 then y.X-Y else W-x.X
local aP=math.floor(math.clamp(math.min(aK,al*.5,k*(1-am/4)),0,k)+.5)
aJ.Place(O,t and a5 or aN,(aD==2)~=t,aP,W+J,X+K,Y+J,Z+K,t and 4000 or al+az)end
if not U and not V.gone and math.abs(R[P]-A)<=3 then
V.gone=true
task.defer(function()
H:Destroy()
if f.Unloaded or not n.Parent or n:FindFirstChildOfClass"UIScale"then
return end
local aD=a("UIScale",{Scale=1.025},n)
h(aD,g.Move,{Scale=1})
task.delay(g.Move.Time,function()
aD:Destroy()end)end)end end
function V.Close()
U,m.Interactable=false,false
aa.Wake(V)end
V:Render()
aa.Wake(V)
return V end end
local ar,bD,aJ,a7,ct,cu,al,b_
do
local i="iVBORw0KGgoAAAANSUhEUgAABAAAAAEYBAMAAAAwjpnhAAAAG1BMVEX///////////////////////////////////8HBRbfAAAACXRSTlMAKFB9r+taqv8mVsscAAAcaUlEQVR42u1dPXPcRrY9AKmmI7vJQHa0DzMBxdA/wT/B8UbQBEOFJAPtWAHXYiDPMpCYPWqCITbZ2OvV5rIk59RXFTnBEPrYKlvBqCnZr5awDbygu9EXPRiSkvbVC3BPlaTRDNBfuH37nntvNwBGoxEEEsXbz/H7PoD5L/DbvQh5CiCQKI693x6YP3fNzaG51n5+HiF/acp4Zu59KFH88iV+vfMFfrv/OX5/RO4JJIo35NonpGz7+1tzz8sv8NsPX+LXb73flfl84Uv8+h1puzL//vIlfv27+f+8KeM7rw1N7n/Ic6DZYAFgAWCwADBYABgMBoPROD9AaDgm5biWAysAc4YHX/gSv/7jc/z+2PDSZ4bDWj45T+6134cR8n8Z7urz1GPz502E/IXhwPcNbz4m/DbwOOy3hHc/83iw/xvl8bb9T0g7Kcduav/ZBmAjkMECwGABYLAAMBgMBqNZfgDLH20s/LkXr6Yc9M4X+O17wmGPSRzbj5Nbnmzj2P809dgybfz8GanD5+AWlovD49m0jSBlpuTeecOv92mnSRv+1fD+sw3ARiCDBYDBAsBgAWAwGAxGs/wAln9Sf8D3hIsGJGa973HcZybv3HLcOZL37ue873u89iHh0Y89nqu8+9+QmL3ltD7/fenl9Nsyfib9+47EyZVpx5OG959tADYCGSwADBYABgsAg8FgMJrlB5gzPPQxyXn3Y+J2f/sPJrf8occzHxgO+oJwWspT52ti5ZRn+zw59PgsCMd+WbOHXnl10DJsLH3uc/z+lPD1fVJ3k/vPNgAbgQwWAAYLAIMFgMFgMBjN8gP4nPGxt0fd/mb3lz8l+e3HHk99bH6/4+W4/0zy6v14NuWxDzwui5oyvvX4scUFUi/No/c/0/bVceam9Z9tADYCGSwADBYABgsAg8FgMJrlB6Dn5f3Ly2/3c8gpz/X3nM8TDkrPvafxaHpGneXYNu/9ufkzK6ZOc9x9/k7rp5z8kbf//h7pI+XYTe4/2wBsBDJYABgsAAwWAAaDwWA0yw8wR/a9v/Ti1cfeeXr0vPwXJG7+xsulpzFoe6/dQ1+X8055bN25dqFXdt1+evrbQ+8sP//cvbCmrU3tP9sAbAQyWAAYLAAMFgAGg8FgNMsPQPPev4U7T+4F2QdPuaOfv055aUjO05vzeHJaw3mDmt9D8s69Z179LwjP9cu84J3JX/fePxvHf1Lzjr+m9p9tADYCGSwADBYABgsAg8FgMJrlBwi899/d9+LNlOs+IWfl7cOdcffkjHPyAu899995HHauJsf+Xg0Pfu7ltVfWMu9sv5+9c//pOXkXPL7c5P6zDcBGIIMFgMECwGABYDAYDEYz/QAK1fPzH3k81L5Pz+5RD2fw1JeGK//dy5m3efVPyD76hzX1Uj4czHh3H83lT0n7fiDv/rvr8XyF6vn+d0kdTe4/2wBsBDJYABgsAAwWAAaDwWA00w9wbN6P9y3c2fiPPa76xvDZO4TrWh7s55/freGyPxMO/Ii88/4ZaQPlqXM19aek3J+99/GlpC1PvDZa3v625rz+JvefbQA2AhksAAwWAAYLAIPBYDCa5wewPPMXkvNuuWpKeOYzwlN/IPnt/jv0Qo/bnhbLDma8n2+fNtKLy9+r2U8P0uYX5t/nXswepIy7mM4FaGL/2QZgI5DBAsBgAWCwADAYDAajmX4Aeg6ePUvugbfH3HJImvdel3d+l3DN0NsLb/mqPevumVe+5cnzpO7jGk79xIu5/+zlxd/zyg69WP63mH4nQBP7zzYAG4EMFgAGCwCDBYDBYDAYzfMDHHt72Z97+ef0d8slvyc8lvLZN+S8e1qG5bk23v2IxMPf1Jyb99iLx9PzDPdpBwgHp1z6qRdXD0m/7Dl5c9479prYf7YB2AhksAAwWAAYLAAMBoPBaJYfYK7mXfUvyBn4Kfk+RTWP/WXNeXtvzPf3yRn7d+Fy5S3nnSO5689r4uKUu77w9rTPezF3W/9bL/d+znvHXh2Xbnr/2QZgI5DBAsBgAWCwADAYDAajWX6AeRLbfl6TG3/f46D0jLv7hE9SjnqPxMSfeWfi75tr7B77O2SvuiJ1759SluXvT2e8Q8/W9fSUvfa0H03uP9sAbAQyWAAYLAAMFgAGg8FgNMsPQOPbL0gu+hyJZdPceMsv75D98288jhp4OfbPZuzDv1cT6647J4+CnqEPTMfE7Zn792e8/4/eQ7l1U/vPNgAbgQwWAAYLAIMFgMFgMBjN9ANQf4DNRX9qzsSn587TveePavLZQ8KjHxpO+v2MfHcbU39Yc/884bL++/vou/UsN35E8vRnvffvrfnuqXc+QJP7zzYAG4EMFgAGCwCDBYDBYDAYzfIDhF5M+njGO/AoB73v5dQfe7FwhWqcuu7d9ve9vezweLJ/Jj688uGV7b9b7wGJ1ytU3w0wT/jydw3vP9sAbAQyWAAYLAAMFgAGg8FgNMsPMF/DFe25+HXn2lNO/EvN/vSAvNvu6Zf49Z/kHXsK1f3pj8mf/RqOO0fi17QM+m69u6Revw4aU98nnN5/D2CT+882ABuBDBYABgsAgwWAwWAwGM3yA9iY+EvCh/3c+G9RjTtTruzz4NDLofc5qOWnD8hZeX83OesPPa5N75/3zu+/QM7YA6oxd8uL35L2+7F+G5f/oeH9ZxuAjUAGCwCDBYDBAsBgMBiMZvkBaGz5ey8f/iV5Px09D+9nw0lfkn/ve/ntc+S9efe8OLqC28P+xDsvP6w51y6oybu3mK/JnZ/33tt3z+PIdA//44b3n20ANgIZLAAMFgAGCwCDwWAwmuUH8PeX07ixf+68ve4t2eP+qGZ/vS2H5tfvexX78fjU47mhudeey3+ftIGeaQDC048Jx/7OO/+f5sS/8c7sb3L/2QZgI5DBAsBgAWCwADAYDAajWX6AeZKbrmoumPPOxT/28uK/q4l1W25613y+QPLn6f75fUzH4cu1ycu7rzvDz7ZvH9Xz9uYIP39EOLbv87C59U3uP9sAbAQyWAAYLAAMFgAGg8FgNMsPQHPj7bvujsk75uj+9pc1e9R9nmpz52ks3M+N9/nwI3JP6nHhlyQeTtuS1nDfhzUc+SmJx8/XtKPp/WcbgI1ABgsAgwWAwQLAYDAYjGb5Aea98+oUqjny9kz8CyT2TfPm7xLOmqKaGz9Hzqmb987he0HevXffe5ceCFd+a77zz8Xz4+j+2fl++22M/DnJk39Zc15f0/rPNgAbgQwWAAYLAIMFgMFgMBjN8gNcIDzXf7+dz0EfGK5p95q/Je+1u+PxUPruPHqvhT0nz49xBzNy5FOPH6ua32hM/rlp4y81+/ODGp7e1P6zDcBGIIMFgMECwGABYDAYDEaz/AD+u+hDbz+5fX/eY+8sPHpm/g/eu/Us6Jn5dz0eSnly3Tl6ATmnz56n9w+St3/s5fY/IvnuIcmz98/8V4QHz5MYfFP7zzYAG4EMFgAGCwCDBYDBYDAYzfIDXPgSv/7T5Lw/J3nvinDhl2R/+kMvt93msz8ke+OVx4ln7aNPCYdNPQ6sUN3/Tjn5vse1KY+ndRyTmD59D6CfD9Dk/rMNwEYggwWAwQLAYAFgMBgMBoPBYDQEQfmpmyXvXYr449S94vInr85V4AfUO6OOuhKrl4rYfKBX6ttEPPBKw+Bc3QC8C/WgTA3N9NfdwTnHVNdT7Z2I8QEPjgjAwnUcvG9Bqy3/XrEhARSHyXvce+7HP6OOup4sXAfw4469c6v8wV3ZkzhIILaQX6s2D+dpoNiauu7KH66VfxP0cZBUv+7n12oLrKlWbMia9tXdf17M25LXgZU4Oe0JifXF8svJNh3dln+vfjYILlVLXG1VbwSAFnCp0u2yN39aPHXkZ9QBrAPSv/Y6AHxmr+y4X5bLTkjgErABhGs71fGdMTBnU+zu4idplHtNmWqdqL15g7SNfCuB0LXGjEH4zeF7KwHrB+jIIq2rEVdatiUd9/yxtFYZ3SLFSuy1Uz8d7/lj6arf+yINYtqc8IapeBGITmn5hkShCuXVASzIAhe9azvA5MiNaFSMDZwf5DImKlgTspiQu0ULxeQI1c4BotuNvRqy8Xg8rj6FIdqLYRujqQGXQFcGXaeEg5phl4WyI0G/xaTSL4licqQQLH+oI0hEOBwijKfnmXsGladBBmkDxeFuRQIWJCYKqjhCQAWlBQBLsbcEHQ69KaFbIaLTG74gMflKFf1qHQDWcZhOd+Jg+/am7Z/AycAgRXlzvn0TFzs43E4DIjjF4fbtXnVqiNWtdnul69UxGAy8pTxLASD35mZcKAHRlkE7ni0A3V6Ew5sIb3Sn+rEDJOT/k6+2b/fHmJaVdxSADvIkq1MBHUx6qRm2/M846Gm4QRIbsjhMMFTk5nVMdmSugpMjfEqLKg42lVdHgCSrTFg72h3kvcqo976pTLt1s5rcrtQBLMg8iaY6+WMCZH82MtxB6maprTvKkKVhlCdIXN8ibWHspnRqdFoA0D51yIX+dbypJy5teOFfGwOegum1JSZJliL0a5kkHeRkmdBjMNh0c1f0+gbfxOcXABEVI2CoplWAzN2iPXJtd4O0IXGYANlNJ4ULMt8OMRpC3k7J9JTFYZLdVETcV7vdtRxQQXe1SzRnGAMiqujO7lZLBu2KkrENq9QBrGMkkFU7sYYddGOcYMF0VnQN4nLklAD2gFdAXLjBMWvrkIjtlQjFeKz8SSdWr5LBCwMAyAdZGgCIKipOBcjGqqALhqcCpTaydsdAuFaZjdsiwsiSGKHHQMRwc1dslWUFK/G5BWADPyVAdguXpgQgO/3+K9JYatlmOSTrGCHWM3vopqeQRQJkyq34V1rttgSggnbLiHqBWHcmRJ4462i1rf91XVp38jGkKmBB5gmQ+lIM0V4GrN4K2iXc4AcxCkBByFIAYqu/MxVQtXs4GPTH1QVzdau1tOLsmyKIgSirsfJ0dQNVlAuGbyYixuuxntnjo4p2jHI9LhvGKNNj0FkBdm0DO7Sg5fMKwKrMdwDgJA1u+DZa6jpSp+oiTOwgWT0kZJ4gyoE0QOYsvACvAGDPiXsEACNg6FZ+YNmoAIycqhYtFOODzbEzNIR0a2tGrch1jKYCXAKZXmYTxJgR/1qVwUp/C1jpb8nwqlsWIHrfxIAT2w4m2wmAQWXB1GzBt3A/6vejAAAUnVFJMNU6z2jN/2KkY3C7KsoZYozQkXqwojwRV2NEcA0UUWFX6d5mjUKvFwDRstOJ2oHdbtlC0/6LlwFoxYkaQpgd6Wcb4BUEMiAJYvK8A11MUX4hkI9fjxMgG7+emI6eINQqIJ8kIkLibLFBkg2G5aAbaRqOPJlakHmCGD4pUjhRZPkdE+h7tYFacpzYSf+GDC6RKkRklx5qGCy0tDVekqMCy7iiP96ozEoBFIhtyzVSdU7HBxRknljzWOAVwiUJhQQY6ukUwBHC7NYUHZ7hB+iUpmqWRstOpvsHibbyTQOXlgDRrtgxIQiv39syhEoBSPVllJLppYLYfyNT7cCtXWm0jOFWGCfbKM0da4shG25ITYJ1HcYHRurQK0PuO7sUoD52wjeo+GWqDlGip0MkWJBAsLZTim2HLD1by67a/BqAK5FdjDIlu+Y5hatRhQmkUy5IqE/OabIrKBl/hCLQzVOIITHJAWTqY2NTu6tPziMAIYCIrqdGrBda0B6alS2jbbN0tiFrFZTUxl5iL5N09Zx2QiawKtbei6FVAaRZHfyU6Ouym0YFlHVUV2htAUTZezhENbnJe71er2cHrgAu42ATF5GpchkmS0/oXA/XAGBXlfaoQhuTXq/XO0JLaysyerL6BBIE52ymRILlCEeGUCZIkGKwbUxLAHEOLJSKSYlzCYAol3GnxnEZr8cwFoF5DrvjI+PwGJ3eykL3Ss8kIgBx1SIqEMOqWK1utZgZK0BYvSSifMdelxm9KwvPriYKQOB/qqtUOeJBuRhrO1qcvkbGAGSeaEteGLU7ciXsWfp2GT/pD7dKXbSbQq8VtxUK51nsbiABLnYrjgFX0NnIESL/aznO/9ZcQsSEl11etlGD8ywtoa/Gy1H7y2ATQQcoSn/sYM84PM7wO2bmWWdKEK9FYS0ERdZJo2KJ9epUQDGyTRy566zXqDLJk4oCAJbajjGKXgwnACWhWnZ/z0ahWRCx2kJaQmF9Y9I+4hMn7kPbxB0cOl9GW+bI0rBNfRoFcB5drbVklgIjrTtlVq5mnRUznajF0I7Po1nCejVuzeuoOPjqHd3M2mbMq/PcrdSXSwHI0jC2KlZEzgwxKiCzFcdISlVsLGZRFW5bh7YAMkqtxYaUmVU7xDoM/Efd7/f7/Sjs9/v9vi09oKtvlRiKyAg4ACFPrPdnhxCSVGvjgjBFaVkP8WlEM5fU6ZEVwO7RQRLn3hhEdpAl0IveyS04XyqnqnGUfB0nGG5hKsrQ9S2YmoZ2YVzdQdcNYqY+iRPjDbBWlITME6T/5dYZaBPQGaOGJ5fXpVGc6DoGZYuCKjfcjIGli6W3XEFJYPhHICrqbL0aq8YNrfpYe4akx9k7GJXGW2CWr06AvDqXL/+BFN0C8Pp1AmSbnQhYsW1/ZXlgF6dHnjvIANyGKFshjJZR0jhNZC5MuChOxsmVdwgGrbbbbep3zLEMZGqKUIl2u92+dLo9tdRuy6Dd1n+3yiFRwaVYbJDVO4O0KjYEsa2cL8CyHaKK98o64rJFpo7QSFE2GAyU854n2MEasgQLOHGezBgQzsuVVTSKmeZJAKgwFlHhHGJZyQYTU0ppeouoqCjQqflbTA40wc92N8cKsWm7MgK32i77NMvnYgTNWJUKW+aJTSZ2EmRZChQJxCUMkLzDEhB4Ki/TXoR81tr4HhgiWNmSGJ19nbYCxLsGOOKchEky061JAuT4LAbEdechzLFciQlA5Y4FpGRl2cPKFl5ZfVuqXc0Gi9KMc0pBz8Re36UcYKV/w1csZKgnibZiq66IWgWQJ9Be8h0rU6aYwbYjgLtp/hUQFO+4BER5ipAGUZRc6S7KKQHIxr4FNi0dE4WlT44ALH1yhKClXJEACH8TSK2KLWCD3CLLjC9gIyCRR6uKcRmJqSMpW2TrCLp2ebLP9jK2tXtj5epxi0TmMiWvBovFWeaNxImS2opX9BmKKE+mJyiRP08PhHGCDEEbN0YJgO7iojZds7HR+gEQkD7NUAAjXImuBot2Wko6FeOKgOJEC+jZiQylEZh5xv2uQnuxxow8DwsYDBQGg8FAFfRak8Bxg4h0qWKL0q/auWFVgFksNN22qtiuwpkLvpZ17AXtdnul8jBkjtUbwBBYaoEqn9dYWsTrs0jAReCmKg6nbGXjDioc77XfaRqQecGIIgGwCSBciQHRXgR0YN/EkPcQ4zK2bZ+CWQpARFhaLOkRMudDdHYBhq8oM3pXFuBws6qzzo2s6uwvVdOqxORgk4SuRZQnVsVmpV9VGhY4LJ/XHmLY67SP2V9qTR1FORWsv07ITLTCGNmfAeBHMii3UyDfPqMnKgCy/lcJWV1kxUpAjeWgp09v0/3noPeVDpaMFfTSg2JysO3bo3m9DqIKoAOUSXAZJHa3PZGEArKdd3lcswUg643HlNW8CxG05lFGQt0tTLaTjIauMQJOFFDsOH4PVZqAeUL8BfY6q9uF77HRIzw+8rSx0oN4snk0OagMzO54fGYmnQsBRZ6ZMqIzVc96/R2xcaecD9mgP07DGFEx/mo78Y0qJ9LUdivtVKMADsZjS49LP5/odnsRmfLCxmuKDxIAYDB4L2tPBaZqgdSNyIKZcFlqu6otf61i3Zy2JqBzumvtoK9bMI+26mC2dWSDwV+RVBz2KhvjIoDs9nbi9+7MnpQhoAXPdC15cFLz3ZQAkB8Ge4DA4WBKa14kgXfi0xGeAsgT12w7BmKr3aapYmKj3W63L8UfqgFq3NYAsNrv9/v9r9GPvbZW5k15Yxldv+wijhdpP7WKdeaLZYERpQWXYn2dsGkAiqomEsFHnPsm2iB97/2PZZTpsnmIU0vP7BkL532KTx9RragETWKQfuzIKgAqh0bL6nXBLmcS6Ghba/k/IQA1KMnKJWeiW9nQrdXzRuqyAxsJIa6+oFTtq3+KAaD7p26H2BthnKUg6QxZGizHxq1nSjFzUxge/grU7CAKABLYwxrE1fcRAGuZOAurGl4x/K8yY203Nqx4RGVHTIA9nKE1p+UO6CCpKoAaWZLFmC5nIsJkPB4jjKl35T0FYNqv4QYg0KuMS/Jcbbn2Z0poz6v1/JI0rb1y9oatRWMVt8s1TESAxBA5CbcPES53Y9HdKL0IZoy0M995lyGQVRWAoUrh0nupgD29+IelRNUuPYUzEULblI+kSVZdKPOcF9rtNT2iNY8lCD3jE5bFmHKnFEApJ/KkzEfN1MW4g3x7MBikWBZr/xcawOaFblqFXSbpWJ6dqTCGCoEoh4gM1w6dhrOSq7nSstVhxp3ewRgKHYyGWL5SWncI2ytbbenSj0i2S1mHUZlEAWRKaLIUv98acKIWAGCtfGRJdenJTC0L9qu1ogxgjK33aWx0wTrwKaBEXNRJGs1iKaPKC3ZFiacVQKmfqFZS4YoRkyHCLZl/qACIM4lgmQ9OtnTcwjL2EAtk6NhAKRH7Uq3sjidjFQAoxuPJNTMRonywmegobFgmU2aGVI1L2nPLrRCkDoSeBaDCGNhNpvPuzm3QrgELMp/hA02nHlhRUtxBihUZbiEf6JQ1IQtjudSa1rSFQ3ymx3Tdcp5oWgGUqaoqpF/BTJIsBc72ugKhZ8j5j9wTANmhXhwAGKa4FOvdAaNy3oRXCyx3kK5GNlBKxb4U2cH2QAVAdDIYbJcDPEIGKB00K2vPNseqmBwMyNy0mXuuDgAxEmoBWFthFWfmiAR0ESUD+mklAfXkiNr99j97Ni113VkjIwz1AjQqKe5Pt6YWkXrBskm+HZf5OK0AgEyPAc0myDaVzdHbPSrG5/AGzQMFVvrAR33o/Cgz6Fci48cmW88yfKa/IVM6G24Fy3Z3gJ2e15fW1CdRsdByk3MGo9y7Hv+NSFmW6mp3fddK5jOnW9eXrm5ry+Mn6o2pUoACn8UJRIua2LUO0uRr3a0+Kq7uLI3W/pskoOI2vel2KY3yxjUAV8rEgABAtrlVuz1S1hpbFREdboU3rokNEjiR0woAuLm1dHW7OrJZv76ppwlApqTvtaw208lsSiZHXgrdVnjjjaSB4xMllwAELZoMQzTAx/RpLG9QNTMkee2narATJZe+OQ56slpHsFG5K0ujlavBojd5lrukb2mlN1Sz6/Z8un62Jr11Pfzm9fGiJLKYANmm3rlrB/jTdQDJ1/LfdWMiqa61Y+pStS5u1HgfszRa+ub1h53yEwK4SeouDqd1vxOxoRua187S2kQoq/s4bYllacZBPf05U6GsuFOce7vIT9VgNxUCGUhSB4C9QFbvGqLiPdfdCd2+gBYNcpnfJ5X2+CXWSuMRgqWWxGSnbDuNr6hU2/aySFBM7Voww628RSCULuM6S8PaMOpuimBJFskHCECA/wC6bX/X7/m3h4ut6R3D5/Q419QxvalaTOvhK9Sxe9bW6vpt2lNYbQFndGThOn7cgdhCr+bHK1HvtDGdOUqrLbLt/f9NAD7ogIipExneodrpOmpK6055aWlO5uA9+nbOtkw3ZDCzvOl2V7+ZOUoixgAMBoPBYLw7/hdvjxLdpBWLygAAAABJRU5ErkJggg=="
local j=av.."/sheet1.png"
local k,l,m
k,l,m,ar=1024,6,40,40
local n={"house","sprout","scroll","hexagon","globe","user","settings","swords","eye","crosshair","zap","coins","shopping","gift","map","gauge","timer","bug","sparkles","activity","shield","wrench","palette","gamepad"}
local o={{"house","home main dashboard welcome"},{"sprout","farm field garden plant grow harvest"},{"scroll","quest mission task"},{"hexagon","hive honey"},{"eye","esp visual render wallhack see"},{"crosshair","aim target silent gun weapon"},{"swords","combat fight kill boss mob pvp battle"},{"shield","defen protect safe anti"},{"shopping","shop store buy market sell"},{"gift","reward gift code redeem event"},{"coins","money cash coin token currency gem"},{"map","teleport travel location warp"},{"globe","world map server island"},{"user","player character local self"},{"bug","bee pet debug"},{"zap","boost power speed exploit"},{"timer","timer time cooldown"},{"gauge","performance fps stat"},{"activity","status live info log"},{"sparkles","auto feature egg"},{"palette","theme colour color appearance"},{"settings","setting config option interface ui"},{"gamepad","game mode mini"},{"wrench","misc tool other util extra"}}
local p
local function q(r)
local s={}
for t=1,64 do
s[("ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/"):byte(t)]=t-1 end
local t={}
for u=1,#r,4 do
local v,w,x,y=r:byte(u,u+3)
local z=s[v]*262144+s[w]*4096+(s[x]or 0)*64+(s[y]or 0)
local A=string.char(z//65536,z//256%256,z%256)
t[#t+1]=s[y]and A or A:sub(1,s[x]and 2 or 1)end
return table.concat(t)end
function bD(r,s)
local t=false
if typeof(getcustomasset)=="function"and typeof(writefile)=="function"and typeof(isfile)=="function"then
pcall(function()
if not isfile(r)then
if typeof(isfolder)=="function"and typeof(makefolder)=="function"and not isfolder(av)then
makefolder(av)end
writefile(r,q(s))end
local u=getcustomasset(r)
if typeof(u)=="string"and u~=""then
t=u end end)end
return t end
local r=av.."/cell1.png"
local s="iVBORw0KGgoAAAANSUhEUgAAACAAAAAgBAMAAACBVGfHAAAAMFBMVEX///////////////////////////////////////////////////////////////9Or7hAAAAAEHRSTlMAESIzRFVmd4iZqrvM3e7/dpUBFQAAAGlJREFUeNrdkbENgDAQA50oJUNkFAZCsBKjUDEKLR0FBUeDlE8eiR6XZ+nltwOqFdUKWPNjDoBgK+4I4uoLSDvisAcmxGJBR9RswSmRqxSoCYYL9i9Qv6+o3oIkV+FLyW4GN1QzZfhc/wZ2pjY3TCUjrwAAAABJRU5ErkJggg=="
local t
function b.Cells(u,v,w,x,y)
if t==nil then
t=bD(r,s)end
if not t then
return end
local z=d(a("ImageLabel",{Name="Cells",BackgroundTransparency=1,Image=t,ScaleType=Enum.ScaleType.Tile,TileSize=UDim2.fromScale(1/v,1/w),Size=UDim2.fromScale(1,1),ZIndex=x},u),{ImageColor3=function()
return c.PaneMid:Lerp(c.Deep,.72)end})
if y then
ab(z,y)end end
function aJ()
if p==nil then
p=bD(j,i)end
return p end
function a7(u,v)
if not aJ()then
return nil end
local w
if typeof(u)=="string"and u~=""then
local x=u:lower()
for y,z in ipairs(n)do
if x=="home"or x:sub(1,#z)==z then
w=x=="home"and 1 or y
break end end end
if not w then
local x=" "..v:lower():gsub("[^%w]+"," ")
for y,z in ipairs(o)do
for A in z[2]:gmatch"%S+"do
if x:find(" "..A,1,true)then
w=table.find(n,z[1])
break end end
if w then
break end end end
if not w then
return nil end
return Vector2.new((w-1)*ar,l*m)end
function b.Initial(u)
return(u:match"^%s*([%z\1-\127\194-\244][\128-\191]*)"or"?"):upper()end
local function u(v)
local w=b.Painted[v]or b.Painted.Accent
local x=w and w.Stops[#w.Stops].color or c.Accent
if.2126*x.R+.7152*x.G+.0722*x.B>.85 then
return c.Ink:Lerp(c.AccentDeep,.25)end
return Color3.new(1,1,1):Lerp(x,c.Calm)end
function ct()
return u"Toggles"end
function cu()
return u"Sliders"end
al={live={},connection=nil}
local v=12
local w=.42
function al.Stop()
if al.connection then
al.connection:Disconnect()end
al.connection=nil
table.clear(al.live)end
function al.Release()
for x in pairs(al.live)do
x.hovered,x.held=false,false end end
function b.Grain(x,y,z,A,B,C,D)
local E=aJ()
if not E then
return nil end
local F=d(a("ImageLabel",{Name="Pixels",BackgroundTransparency=1,Image=E,ImageRectOffset=Vector2.new(B,0),ImageRectSize=Vector2.new(z*m/A,m),Size=UDim2.fromOffset(z,A),ZIndex=y},x),D)
a("UIGradient",{Transparency=C},F)
return F end
b.ENDS=ay(0,0,.28,1,.72,1,1,0)
function b.Faint(x)
return x+(1-x)*.4*(c.Calm or 0)end
function b.Lit(x,y)
return function()
if x.Disabled then
return ColorSequence.new(c.Glyph:Lerp(c.Deep,.35))end
if x.Risky then
return ColorSequence.new(c.Danger:Lerp(Color3.new(),.28),c.Danger)end
return y()end end
function b.RiskyText()
return c.Danger:Lerp(c.TextPrimary,.3)end
local x=ay(0,.75,.5,.3,1,0)
function b_(y,z,A,B)
local C=aJ()
local D=d(a(C and"ImageLabel"or"Frame",{Name="Pixels",AnchorPoint=Vector2.new(0,.5),Position=UDim2.new(0,3,.5,0),Size=UDim2.new(1,-6,0,m/2),BackgroundTransparency=C and 1 or 0,BorderSizePixel=0,ZIndex=z},y),{[C and"ImageColor3"or"BackgroundColor3"]=A})
local E,F
if C then
D.Image=C
D.ImageTransparency=B
a("UIGradient",{Transparency=x},D)else
local G={}
for H=0,8 do
G[H+1]=NumberSequenceKeypoint.new(H/8,H%2==0 and 1 or.55+B*.45)end
E=a("UIGradient",{Transparency=NumberSequence.new(G)},D)end
local G={Label=D,width=0,height=m/2,from=0,restAt=0,held=false,hovered=false,soft=false,phase=0,pace=0,glow=0,shown=1,showing=true}
local H=ao()
function G:Draw()
if not C then
H(E,"Offset",Vector2.new(self.phase%l/l*.25,0))
return end
local I=math.floor(self.phase)
local J=(1-B+.2*self.glow)*self.shown
local function K(L,M,N)
H(L,"ImageRectOffset",Vector2.new(self.from,M%l*m))
H(L,"ImageTransparency",1-math.floor(math.min(1,J)*N*40+.5)/40)end
local L=0
if self.soft and self.stop and self.pace<v*.7 then
L=math.clamp((self.phase-I-.5)*(1+self.pace/3)+.5,0,1)
if not F then
F=D:Clone()
F.Parent=y end
K(F,I+1,math.sin(L*math.pi/2))elseif F then
F:Destroy()
F=nil end
K(D,I,math.cos(L*math.pi/2))end
function G:Fit(I,J)
I=math.max(0,math.floor(I-5.5))
J=J or m/2
if I==self.width and J==self.height then
return end
if J~=self.height then
D.Size=UDim2.new(1,-6,0,J)end
self.width,self.height=I,J
if C then
D.ImageRectSize=Vector2.new(math.min(I*m/J,k),m)end
if F then
F.Size,F.ImageRectSize=D.Size,D.ImageRectSize end end
function G:Step(I,J)
if self.held or self.hovered or J<self.restAt then
self.stop=nil
self.pace+=((self.drive or v)-self.pace)*(1-math.exp(-I/.16))
self.phase+=self.pace*I else
if not self.stop then
self.stop=math.ceil(self.phase+self.pace*w)
self.brake=(self.stop-self.phase)/math.max(self.pace,1.5)end
local K=(self.stop-self.phase)*math.exp(-I/self.brake)
self.phase,self.pace=self.stop-K,K/self.brake
if K<.03 then
self.phase,self.pace=self.stop,0 end end
self.glow+=(self.pace/v-self.glow)*(1-math.exp(-I/.14))
local K=self.showing and 1 or 0
self.shown+=(K-self.shown)*(1-math.exp(-I/.09))
if math.abs(K-self.shown)<.02 then
self.shown=K end
if not self.showing and self.shown==0 or self.pace==0 and self.stop and self.glow<.02 and self.shown==K then
self.glow,self.pace,self.soft=0,0,false
self.phase=(self.stop or math.ceil(self.phase))%l
self.stop=nil
D.Visible=self.showing
return false end
return true end
local function I()
if al.live[G]then
return end
al.live[G]=true
if al.connection then
return end
al.connection=aQ.Heartbeat:Connect(function(J)
J=math.min(J,.1)
local K=os.clock()
for L in pairs(al.live)do
if not L:Step(J,K)then
al.live[L]=nil end
L:Draw()end
if next(al.live)==nil then
al.Stop()end end)end
function G:Wake(J)
if f.Unloaded or b.Current.still or not self.showing then
return end
self.restAt=math.max(self.restAt,os.clock()+J)
I()end
function G:Hold(J)
self.held=J and not b.Current.still
self.soft=true
if J then
self:Wake(0)end end
function G:Hover(J)
if J and at:GetLastInputType()==Enum.UserInputType.Touch then
self.soft=true
return self:Wake(.9)end
self.hovered=J and not b.Current.still
if J then
self.soft=true
self:Wake(0)end end
function G:Show(J,K)
if J==self.showing and not K then
return end
self.showing=J
if J then
D.Visible=true end
if K then
self.shown=J and 1 or 0
D.Visible=J
self:Draw()else
I()end end
G:Draw()
return G end end
local aC,bE,aD,bF,cv,cw
do
local i="iVBORw0KGgoAAAANSUhEUgAAAhwAAAAwAgMAAAAnYUuLAAAADFBMVEX////////////////1pQ5zAAAABHRSTlMAWqr/q1J2EgAABHBJREFUeNrtmLFv20YUxn9HMaJkDWYBB1DaoNKgpV3UApmtC9A/oEMSoJ08ZCjQRf+AIyZTt6p7Bi0BAmXJkG4xdDCQAt1YFOhSDQLaIiqQgYNS0Qql63BHi6I9KJabGKgfIPL4ESS/e+97794JLu3SNrKrt9LRlS9PYu/Milp3zUgMFjKP4f7Hn69N7GCg9cKMKlqP8tiWPjqnDzr9fr/f7wc5uDM3Z08/+lqHBvr723kOE4NjzxS7xe5GE9daa60nOVhrezuGprmppVjkME+/SZ9sTmrxBt6gbgalHH70mfHQ3nfwa9lASn8erGLV2ZXrW+YJH38jrdwzp4P0uiIBCtG2AjAeGEigEMG2WsU6IWJgxNuaNJNNeBys0IFmAFAJvRFAIQZoKsALzS+LLYBmeC5xyVtXAexEyQ5AaQwwrANEkKxizgIY+gAMH74cb8SjEjz72BkdA7sKoB4sXAB3BBD7aaXwDVZQxD6IGIh3AHjdntU34uHe/OKDm34KlKcm2oedFwB15UgR6FKWR13h+ugSlF4Bi5w8ixKETWFHrq+Potwri26qDxvtuRd2AFpGKQmwHYATAS1wAkigosAGa2nbIXiRFf1ofX/MVG+q28fyaAM4b+BpALRIGtUIlX2mBYsAVFrU1eorkwZULY9G9Yw6tfIQMYyMT2flvTbChiS7nIiUglitp9My7PXsrIpvwWNHSCM1eSyP0giSOqDRD+4pFOAr0C6gQcgTbvjk7rVvAFgcStEJ7KzuB+vz+LTYfQzgPIPGEJO2Ng8k9KZmyr4CbekWuwbLyHBZT9vd4iwVfW/vDHEpp/KgHpzMAwlw5ZR3tHLXw0bVVpLGcFxdn8dPs/Yt61ArD1oK9AsjgL2y8cMuwP2lLjUk/vJNEZFNnGn5WB7tWfEMdb0ZVuziOccJ6AD7iHlHsg8iAWhJ2Df1fd+mpTDlfKtb7KUti21OnDl0grfnUZnY6uHE6UqzizephTwHbwJQC2HX8HgOhQn2sGJNu9BUJlBbr4K4QB+4Yxxq5WGmOJIgcIdjHwnuK4BXfpqnSNAlbFFdFYiVhzuEsb8uD3E7FeHi0MqjFIFJ3Egetmc9JwH39W3A8SGSCnASWDhAI8q/dGoDNG3DrLduXITWWst7Zu22TZjCCylMoKZIWw/Tt0VQUxQUhcj0HwwCzsOy/UcltJko8UJEki4QlRF4hkeYxajFeLZ5rnS90dlZrNaIf+wy03rArI0WEFcBGiM4ugPAkyzG2OtfTUyJuHH3++om/sj3hZmL/ZUecLmwLDEx0PoHk6WteLO+sGX8nZzC4wCT/848t6dYYlv6yJaITfvT0/YNHbOnSVb3Ddy9dmIvgWtqyqb9qcsfTwD4LYs+NSnwGhh7j3589IuBv/rwAeSwBMZ1gN8fvnx83pvKZW5k95DH9TqLASLa/IvidPh2mhvw0Z/8dd3W65/tbiuDAUj1bv93EPI9/u9waf9r62g9uQAHtNbJBTg4FyQslzwuKI8AYt7/4aLYv/Gcw74ZhNS5AAAAAElFTkSuQmCC"
local j=av.."/symbols2.png"
local k={"keyboard","check","triangle-alert","circle-x","bell","info","search","grip","chevron-down","chevron-up"}
aC,bE=27,10
local l
local function m()
if l==nil then
l=bD(j,i)end
return l end
function aD(n,o,p,q,r)
local s,t
local u=table.find(k,o)
if u then
s,t=m(),Vector2.new((u-1)*ar,0)else
t=a7(o,p or"")
s=t and aJ()end
if not s then
return nil end
return a("ImageLabel",{Name="Icon",BackgroundTransparency=1,Image=s,ImageRectOffset=t,ImageRectSize=Vector2.new(ar,ar),ScaleType=Enum.ScaleType.Fit,AnchorPoint=Vector2.new(.5,.5),Size=UDim2.fromOffset(q,q),ZIndex=r},n)end
function bF(n,o,p)
local q=aD(n,"chevron-down",nil,15,o)
if not q then
local r,s=cr(n,o)
r.Position,r.Rotation=UDim2.new(1,-16,.5,0),90
for t,u in ipairs(s)do
d(u,{BackgroundColor3=p or"TextSecondary"})end
return function(t,u)
h(r,u and g.Now or g.Move,{Rotation=t and-90 or 90})end,r,s,"BackgroundColor3"end
q.Position=UDim2.new(1,-16,.5,0)
d(q,{ImageColor3=p or"TextSecondary"})
q.ScaleType=Enum.ScaleType.Stretch
local r,s=false,0
return function(t,u)
if t==r then
return end
r=t
s+=1
local v=s
local function w()
q.ImageRectOffset=Vector2.new((table.find(k,r and"chevron-up"or"chevron-down")-1)*ar,0)end
if u or not f.Toggled then
return w()end
h(q,g.Press,{Size=UDim2.fromOffset(15,1)})
task.delay(g.Press.Time,function()
w()
if v~=s then
return end
h(q,g.Move,{Size=UDim2.fromOffset(15,15)})end)end,q,{q},"ImageColor3"end
function cv(n,o)
local p=aD(n,"check",nil,14,o)
if not p then
local q,r=c4(n,o)
return r end
p.Position,p.ImageTransparency=UDim2.fromScale(.5,.5),1
d(p,{ImageColor3=aq})
return function(q,r)
if r then
p.ImageTransparency=q and 0 or 1 else
h(p,g.Hover,{ImageTransparency=q and 0 or 1})end end end
b.BAR_CELLS=aC
function b.Bar(n,o,p,q)
local r=m()
local s=a(r and"ImageLabel"or"Frame",{Name="Bar",BackgroundTransparency=1,BorderSizePixel=0,ZIndex=o},n)
if r then
s.Image,s.ImageRectOffset=r,Vector2.new(0,ar)end
d(s,{[r and"ImageColor3"or"BackgroundColor3"]=p})
return function(t,u,v,w,x)
q(s,"Visible",u>0)
q(s,"Position",UDim2.fromOffset(0,t))
q(s,"Size",UDim2.fromOffset(u*w/v,4))
if r then
q(s,"ImageRectSize",Vector2.new(u*bE*2,8))end
q(s,r and"ImageTransparency"or"BackgroundTransparency",x)end end
function cw(n,o,p)
local q,r=aC*bE,ao()
local s=a("Frame",{Name="Fuse",BackgroundTransparency=1,Size=UDim2.fromOffset(q,4),ZIndex=p},n)
local t,u=b.Bar(s,p,"TextMuted",r),b.Bar(s,p,function()
return o end,r)
t(0,aC,aC,q,.78)
return s,function(v)
u(0,v,aC,q,0)end end end
local bn,az,b0,b1,an,bo,aZ,b2,b3,b4,b5,cx
do
bn={}
az={}
az.__index=az
local i={Frame=true,Card=true,Container=true,Instance=true,Holder=true,Page=true,Scroller=true,Button=true,Label=true}
function b0(j)
local k=setmetatable({W=j,Built=false,Queue={},Tracks={},Scope=cM(true)},az)
k.Meta={__index=function(l,m)
if not i[m]or k.Built then
return nil end
k:Build()
return rawget(l,m)end}
return k end
function az:Mount(j)
if self.Built then
local k=aL
aL=self.Scope
local l,m=pcall(j)
aL=k
if not l then
error(m,0)end
return end
table.insert(self.Queue,j)
if not self.Scope.hidden then
self:Schedule()end end
function az:Schedule()
if self.Built or self.Scheduled then
return end
self.Scheduled=true
task.defer(function()
self.Scheduled=false
if not self.Scope.hidden and not f.Unloaded then
self:Build()end end)end
function az:Build()
if self.Built or f.Unloaded then
return end
self.Built=true
local j,k=self.Queue,aL
self.Queue,self.Building=nil,true
aL=self.Scope
for l,m in ipairs(j)do
local n,o=xpcall(m,debug.traceback)
if not n then
warn("[FishyUI] could not build a control: "..tostring(o))end end
self.Attach()
aL,self.Building=k,false
local l=self.Tracks
self.Tracks=nil
for m,n in ipairs{true,false}do
local o={}
for p,q in ipairs(l)do
if q.Early==n then
q:Measure()
table.insert(o,q.Read(q.Width))end end
for p,q in ipairs(o)do
q()end end end
local j={}
j.__index=j
function j:Measure()
self.Scale=self.W.Scale.Scale
self.Width=self.Inst.AbsoluteSize.X/self.Scale end
local k,l={},{}
local function m(n)
local o=k
k={}
if f.Unloaded then
return end
for p,q in ipairs{true,false}do
local r={}
for s in pairs(o)do
if s.Early==q then
local t,u=s.Width,s.Scale
s:Measure()
local v=math.abs(s.Width-t)
if v<1 and s.Scale~=u and not n then
s.Width=t
if next(l)==nil then
task.delay(.12,function()
for w in pairs(l)do
k[w]=true end
l={}
m()end)end
l[s]=true elseif v>.01 then
table.insert(r,s.Read(s.Width))else
s.Width=t end end end
for s,t in ipairs(r)do
t()end end end
function az:Track(n,o,p)
local q=setmetatable({Inst=n,Read=o,Early=p==true,W=self.W},j)
n:GetPropertyChangedSignal"AbsoluteSize":Connect(function()
if l[q]or not q.Width then
return end
if self.Scope.hidden then
self.Late=self.Late or{}
self.Late[q]=true
return end
if next(k)==nil then
task.defer(m,false)end
k[q]=true end)
if self.Building then
table.insert(self.Tracks,q)else
q:Measure()
o(q.Width)()end end
function az:CatchUp()
local n,o=self.Waiting,self.Late
self.Waiting=nil
for p,q in ipairs(n or{})do
q()end
if not o then
return end
self.Late=nil
for p=1,2 do
for q in pairs(o)do
k[q]=true end
m(true)end end
function az:Shown(n)
if self.Scope.hidden then
self.Waiting=self.Waiting or{}
table.insert(self.Waiting,n)else
task.defer(n)end end
function az:Seen()
return self.Built and not self.Scope.hidden and self.W.Holder.Visible end
an={}
an.__index=function(n,o)
local p=an[o]
if p~=nil then
return p end
local q=rawget(n,"Host")
if not i[o]or not q or q.Built then
return nil end
q:Build()
return rawget(n,o)end
function bo(n,o)
return setmetatable({W=n,Host=o,Order=0},an)end
function an:Mount(n)
self.Host:Mount(n)end
function an:Control(n)
return setmetatable(n,self.Host.Meta)end
function an:NextOrder()
self.Order+=1
return self.Order end
function aZ(n,o)
return a("UIListLayout",{Padding=UDim.new(0,o),SortOrder=Enum.SortOrder.LayoutOrder,HorizontalAlignment=Enum.HorizontalAlignment.Center},n)end
function b2(n,o,p)
o.MouseEnter:Connect(function()
local q=p()
if q and q~=""then
n:ShowTooltip(o,q)end end)
o.MouseLeave:Connect(function()
n:HideTooltip(o)end)end
function b1(n,o,p,q,r,s)
local t,u=0,ao()
local function v()
if t==0 then
return end
local w,x=ap(p.Text,13,Enum.Font.GothamMedium)*1.04+12,t
local y=s()
local z=w+y<=x
local A=math.floor(z and math.min(x-w,math.max(y,x*.52))or x)
u(o,"Size",UDim2.new(1,0,0,z and r or r+22))
u(p,"Size",z and UDim2.new(1,-A-8,1,0)or UDim2.new(1,0,0,18))
u(q,"AnchorPoint",Vector2.new(1,1))
u(q,"Position",UDim2.fromScale(1,1))
u(q,"Size",UDim2.new(0,A,0,r))
return A end
n.Host:Track(o,function(w)
t=w
return v end)
return v end
function b3(n,o,p)
local q=a("Frame",{Name="Row",BackgroundTransparency=1,Size=UDim2.new(1,0,0,o),LayoutOrder=p})
local r=d(ae(q,{Name="Label",FontFace=ah,TextSize=13,RichText=true,Size=UDim2.new(1,-10,1,0),ZIndex=2}),{TextColor3="TextSecondary"})
local s={Row=q,Label=r}
local t,u
function s.SetControl(v,w)
t=v
v.AnchorPoint,v.Position=Vector2.new(1,.5),UDim2.fromScale(1,.5)
v.Parent=q
r.Size=UDim2.new(1,-w-10,1,0)end
function s.Strip()
if u then
return u end
u=a("Frame",{Name="Accessories",BackgroundTransparency=1,AnchorPoint=Vector2.new(1,.5),Position=UDim2.new(1,0,.5,0),Size=UDim2.fromScale(0,1),AutomaticSize=Enum.AutomaticSize.X,ZIndex=3})
a("UIListLayout",{FillDirection=Enum.FillDirection.Horizontal,HorizontalAlignment=Enum.HorizontalAlignment.Right,VerticalAlignment=Enum.VerticalAlignment.Center,SortOrder=Enum.SortOrder.LayoutOrder,Padding=UDim.new(0,6)},u)
if t then
t.AnchorPoint,t.Position=Vector2.zero,UDim2.new()
t.Parent=u end
u.Parent=q
n.Host:Track(u,function(v)
return function()
r.Size=UDim2.new(1,-v-10,1,0)end end)
return u end
return s end
function b4(n,o,p)
local function q()
return p().Strip()end
function n:AddKeyPicker(r,s)
bn.KeyPicker(o,q,n,r,s)
return n end
function n:AddColorPicker(r,s)
bn.ColorPicker(o,q,n,r,s)
return n end end
local function n(o,p,q)
local r=a("Frame",{Name="Header",BackgroundTransparency=1,Size=UDim2.new(1,0,0,20),LayoutOrder=1},o)
local s=cm(q)
local t=not s and a7(q,p)
local u=13
if s or t then
local v=d(a("ImageLabel",{AnchorPoint=Vector2.new(0,.5),Position=UDim2.new(0,0,.5,0),Size=UDim2.fromOffset(16,16),BackgroundTransparency=1,Image=s or aJ(),ScaleType=Enum.ScaleType.Fit,ZIndex=3},r),{ImageColor3="Accent"})
if t then
v.ImageRectOffset,v.ImageRectSize=t,Vector2.new(ar,ar)end
u=24 else
local v=d(a("Frame",{AnchorPoint=Vector2.new(0,.5),Position=UDim2.fromScale(0,.5),Size=UDim2.fromOffset(4,13),BorderSizePixel=0,ZIndex=3},r),{BackgroundColor3="Accent"})
ab(v,2)end
local v=d(ae(r,{Text=p,TextSize=14,Position=UDim2.fromOffset(u,0),Size=UDim2.new(1,-u,1,0),ZIndex=3}),{TextColor3="TextPrimary"})
return r,v end
local function o(p,q,r)
local s=a("Frame",{Name=q,Size=UDim2.new(1,0,0,0),AutomaticSize=Enum.AutomaticSize.Y,LayoutOrder=r},p)
bB(s,e.CardRadius)
a("UIPadding",{PaddingTop=UDim.new(0,e.CardPadding),PaddingBottom=UDim.new(0,e.CardPadding+2),PaddingLeft=UDim.new(0,e.CardPadding),PaddingRight=UDim.new(0,e.CardPadding)},s)
aZ(s,9)
return s,s end
function b5(p,q,r,s,t,u,v)
local w=bo(p,q)
w.Name=s
local x,y=string.format("%s/%s/%s",p.Info.Title,tostring(q.Name),s),nil
w.Collapsed=v==true
if ak.Folds[x]~=nil then
w.Collapsed=ak.Folds[x]end
function w:SetCollapsed(z)
if self.Collapsed==(z==true)then
return end
self.Collapsed=z==true
if y then
y(not q:Seen())end end
q:Mount(function()
local z,A=o(nil,"Groupbox_"..s,u)
local B,C=n(A,s,t)
C.Size-=UDim2.fromOffset(22,0)
local D=a("TextButton",{Name="Fold",Text="",AutoButtonColor=false,BackgroundTransparency=1,Position=UDim2.fromOffset(0,-10),Size=UDim2.new(1,0,1,18),ZIndex=4},B)
local E,F=bF(B,3,"TextMuted")
F.Position=UDim2.new(1,-7,.5,0)
local G=a("Frame",{Name="Content",BackgroundTransparency=1,Size=UDim2.new(1,0,0,0),AutomaticSize=Enum.AutomaticSize.Y,LayoutOrder=3},A)
aZ(G,e.ElementGap)
w.Card,w.Frame=z,G
local H,I=G:FindFirstChildOfClass"UIListLayout",A:FindFirstChildOfClass"UIListLayout"
local J,K=0,nil
function y(L)
local M=w.Collapsed and 0 or 1
E(M==1,L)
if not K then
I.Padding=UDim.new()
a("UIPadding",{PaddingTop=UDim.new(0,9)},G)
K=be(af.Move,1,1-M,function(N)
G.Visible=N>0
G.ClipsDescendants=N<1
G.AutomaticSize=N<1 and Enum.AutomaticSize.None or Enum.AutomaticSize.Y
G.Size=UDim2.new(1,0,0,N<1 and math.floor(N*J+.5)or 0)end,.002)end
if L then
return K:Snap(M)end
G.Visible=true
J=H.AbsoluteContentSize.Y/p.Scale.Scale+9
K:Set(M)end
E(not w.Collapsed,true)
if w.Collapsed then
G.Visible=false end
D.MouseButton1Click:Connect(function()
w:SetCollapsed(not w.Collapsed)
ak.Folds[x]=if w.Collapsed==(v==true)then nil else w.Collapsed
aY()
ad(w.Collapsed and"ToggleOff"or"ToggleOn")end)
z.Parent=r()end)
return w end
function cx(p,q,r,s)
local t=setmetatable({Tabs={},ActiveTab=nil,Name="Tabbox"},q.Meta)
local u,v,w,x
local y=0
local function z(A)
local B=y-6
local C=B/math.max(1,#t.Tabs)
return 3+(A-1)*C,C end
local function A(B)
for C,D in ipairs(t.Tabs)do
local E=rawget(D,"Button")
if E then
local F,G=z(C)
E.Position=UDim2.fromOffset(F,0)
E.Size=UDim2.new(0,G,1,0)end end
local C=t.ActiveTab
if C then
local D,E=z(table.find(t.Tabs,C))
x.length=E
x:SetTarget(D)
if B then
x:Snap()end end end
local function B()
A(true)end
q:Mount(function()
local C
C,v=o(nil,"Tabbox",s)
u=a("Frame",{Name="Segments",Size=UDim2.new(1,0,0,30),LayoutOrder=1},v)
aW(u,9)
w=a("Frame",{Name="Lens",BackgroundTransparency=1,Position=UDim2.new(0,0,0,3),Size=UDim2.new(0,0,1,-6),ZIndex=3},u)
x=a6(w,aX(w,7,3,false,true),{Axis="X",Width=0,MaxStretch=16,StretchPerSpeed=.04,Squash=2,PressX=0,PressY=0})
t.Card=C
C.Parent=r()
q:Track(u,function(D)
y=D
return B end)end)
function t:AddTab(C)
local D=bo(p,q)
D.Name=C
function D:Show()
if t.ActiveTab==D then
return end
t.ActiveTab=D
ad"Tab"
if not u then
return end
for E,F in ipairs(t.Tabs)do
if rawget(F,"Frame")then
F.Frame.Visible=F==D
h(F.Label,g.Hover,{TextColor3=F==D and c.TextPrimary or c.TextMuted})end end
A(false)end
table.insert(t.Tabs,D)
if not t.ActiveTab then
t.ActiveTab=D end
q:Mount(function()
local E=a("Frame",{Name="Tab_"..C,BackgroundTransparency=1,Size=UDim2.new(1,0,0,0),AutomaticSize=Enum.AutomaticSize.Y,LayoutOrder=3,Visible=t.ActiveTab==D},v)
aZ(E,e.ElementGap)
D.Frame=E
D.Button=a("TextButton",{Name=C,Text="",AutoButtonColor=false,BackgroundTransparency=1,ZIndex=4},u)
D.Label=d(ae(D.Button,{Text=C,TextSize=12,TextXAlignment=Enum.TextXAlignment.Center,Size=UDim2.fromScale(1,1),ZIndex=5}),{TextColor3=function()
return t.ActiveTab==D and c.TextPrimary or c.TextMuted end})
D.Button.MouseButton1Click:Connect(function()
D:Show()end)
if not q.Building then
A(true)end end)
return D end
return t end
function an:AddDependencyBox()
local p,q=self,self:NextOrder()
local r=bo(self.W,self.Host)
r.Dependencies={}
local s=nil
local t
self:Mount(function()
t=a("Frame",{Name="DependencyBox",BackgroundTransparency=1,Size=UDim2.new(1,0,0,0),AutomaticSize=Enum.AutomaticSize.Y,LayoutOrder=q,Visible=s~=false},p.Frame)
aZ(t,e.ElementGap)
r.Frame=t end)
function r:SetupDependencies(u)
r.Dependencies=u
r:Update()end
function r:Update()
local u=true
for v,w in ipairs(r.Dependencies)do
local x,y=w[1],w[2]
local z=x and x.Value
if typeof(z)=="table"then
z=z[y]and y end
if x and z~=y then
u=false
break end end
if u~=s then
s=u
if t then
t.Visible=u end end end
table.insert(f.DependencyBoxes,r)
return r end
function f:UpdateDependencyBoxes()
for p,q in ipairs(self.DependencyBoxes)do
q:Update()end end
function an:AddLabel(p,q)
local r,s
if typeof(p)=="table"then
s=p elseif typeof(q)=="table"then
r,s=p,q else
s={Text=p,DoesWrap=q}end
local t=self:Control{Type="Label",Text=s.Text or""}
local u,v=self:NextOrder(),true
local w,x
self:Mount(function()
if s.DoesWrap then
w=d(ae(nil,{Name="Label",Text=t.Text,FontFace=ah,TextSize=13,RichText=true,TextWrapped=true,TextTruncate=Enum.TextTruncate.None,TextYAlignment=Enum.TextYAlignment.Top,Size=UDim2.new(1,0,0,0),AutomaticSize=Enum.AutomaticSize.Y,LineHeight=1.15,LayoutOrder=u}),{TextColor3="TextSecondary"})
t.Instance=w else
x=b3(self,22,u)
w=x.Label
w.Text=t.Text
t.Instance=x.Row end
if not v then
t.Instance.Visible=false end
t.Instance.Parent=self.Frame end)
if not s.DoesWrap then
b4(t,self,function()
return x end)end
function t:SetText(y)
t.Text=y
if w then
w.Text=y end end
function t:SetVisible(y)
v=y
if w then
t.Instance.Visible=y end end
if r then
f.Labels[r]=t end
return t end
function an:AddStats(p,q)
local r,s=nil,p
if typeof(p)~="table"then
r,s=p,q end
s=s or{}
local t,u=self.Host,self.W
local v=self:Control{Type="Stats",Text=s.Text,Values={}}
local w,x,y={},0,{}
local z,A,B,C=self:NextOrder(),true,false,0
local D=ao()
local E,F
local function G(H)
local I=y[H]
if I then
return I end
I={Name=d(ae(E,{Name="Name",FontFace=ah,TextSize=13}),{TextColor3="TextSecondary"}),Value=d(ae(E,{Name="Value",TextSize=13,TextXAlignment=Enum.TextXAlignment.Right,TextTruncate=Enum.TextTruncate.None}),{TextColor3="TextPrimary"})}
y[H]=I
return I end
local function H(I)
if I.Rest then
I.Rest(0,0,1,0,0)end
if I.Bar then
I.Bar(0,0,1,0,0)end end
local function I()
B=false
if not E or not E.Parent or f.Unloaded then
return end
local J,K=0,s.Max or 0
if v.Text then
F=F or d(ae(E,{Name="Title",FontFace=ah,TextSize=12,Size=UDim2.new(1,0,0,16)}),{TextColor3="TextMuted"})
J=24 end
if F then
D(F,"Text",v.Text or"")
D(F,"Visible",v.Text~=nil)end
for L,M in ipairs(w)do
K=math.max(K,M.Amount or 0)end
if s.Sort~=false and not s.Max then
table.sort(w,function(L,M)
local N,O=L.Amount or-math.huge,M.Amount or-math.huge
if N==O then
return L.Added<M.Added end
return N>O end)end
local L=math.clamp(math.floor(C/10),1,b.BAR_CELLS)
for M,N in ipairs(w)do
local O=G(M)
local P,Q=N.Shown:match"^([%d%.,%-]+)([^%d<>&]+)$"
local R=ap(N.Shown,13,Enum.Font.GothamBold)+6
D(O.Name,"Text",N.Name)
D(O.Name,"Position",UDim2.fromOffset(0,J))
D(O.Name,"Size",UDim2.new(1,-R-8,0,17))
D(O.Value,"RichText",P~=nil)
D(O.Value,"Text",if P then P..'<font transparency="0.35">'..Q.."</font>"else N.Shown)
D(O.Value,"Position",UDim2.new(1,-R,0,J))
D(O.Value,"Size",UDim2.fromOffset(R,17))
local S=N.Amount and s.Bars~=false
if S then
local T=K>0 and N.Amount>0 and math.clamp(math.floor(L*N.Amount/K+.5),1,L)or 0
if s.Max then
O.Rest=O.Rest or b.Bar(E,2,"TextMuted",D)
O.Rest(J+21,L,L,C,.78)end
O.Bar=O.Bar or b.Bar(E,3,aV,D)
O.Bar(J+21,T,L,C,s.Max and 0 or math.min(.6,(M-1)*.2))else
H(O)end
J+=S and 33 or 25 end
for M,N in ipairs(y)do
D(N.Name,"Visible",M<=#w)
D(N.Value,"Visible",M<=#w)
if M>#w then
H(N)end end
D(E,"Size",UDim2.new(1,0,0,math.max(0,J-8)))
D(E,"Visible",A and J>0)end
local function J()
if B or not E then
return end
B=true
t:Shown(I)end
self:Mount(function()
E=a("Frame",{Name="Stats",BackgroundTransparency=1,Size=UDim2.new(1,0,0,0),LayoutOrder=z},self.Frame)
v.Instance=E
t:Track(E,function(K)
C=K
return I end)
ac.Bind(E,J)end)
function v:Set(K,L,M)
K=tostring(K)
local N
for O,P in ipairs(w)do
if P.Name==K then
N=O end end
v.Values[K]=L
if L==nil then
if N then
table.remove(w,N)end
return J()end
local O=typeof(L)=="number"and L==L and math.abs(L)<math.huge and L or nil
M=tostring(M or(O and math.floor(O*100+.5)/100 ..(s.Suffix or""))or L)
local P=w[N]
if not P then
x+=1
P={Name=K,Added=x}
table.insert(w,P)elseif P.Amount==O and P.Shown==M then
return end
P.Amount,P.Shown=O,M
J()end
function v:Remove(K)
v:Set(K)end
function v:Clear()
w={}
table.clear(v.Values)
J()end
function v:SetText(K)
v.Text=K
J()end
function v:SetVisible(K)
A=K
J()end
if r then
f.Labels[r]=v end
return v end
local function p(q,r)
local s=a("Frame",{Name="Divider",BackgroundTransparency=1,Size=UDim2.new(1,0,0,10),LayoutOrder=r},q)
for t=0,1 do
local u=d(a("Frame",{AnchorPoint=Vector2.new(t,.5),Position=UDim2.new(t,0,.5,0),Size=UDim2.new(.5,-9,0,1),BackgroundTransparency=.55,BorderSizePixel=0},s),{BackgroundColor3="Rim"})
a("UIGradient",{Rotation=t==0 and 0 or 180,Transparency=ay(0,1,1,.3)},u)end
local t=d(a("Frame",{AnchorPoint=Vector2.new(.5,.5),Position=UDim2.fromScale(.5,.5),Size=UDim2.fromOffset(4,4),BackgroundTransparency=.15,BorderSizePixel=0},s),{BackgroundColor3="Accent"})
ab(t,1)end
function an:AddDivider()
local q=self:NextOrder()
self:Mount(function()
p(self.Frame,q)end)end
local q=1.6
local r={}
b.Button=r
function r.Color(s)
if b.Painted.Buttons then
return Color3.new(1,1,1)end
return s.Risky and not s.Disabled and c.Danger or c.LensTint end
function r.Clear(s)
if s.Disabled then
return.95 end
return b.Painted.Buttons and.15 or s.Risky and.82 or.83 end
function r.Rim(s)
return s.Disabled and.9 or s.Risky and.55 or.76 end
function r.Light(s)
return s.Risky and c.Danger or c.Accent end
function r.Text(s)
return s.Risky and b.RiskyText()or c.TextPrimary end
function an:AddButton(s,t)
local u
if typeof(s)=="table"then
u=s elseif typeof(t)=="table"then
u=t else
u={Text=s,Func=t}end
local v,w=self.W,self.Host
local x=self:NextOrder()
local y
self:Mount(function()
y=a("Frame",{Name="Buttons",BackgroundTransparency=1,Size=UDim2.new(1,0,0,32),LayoutOrder=x},self.Frame)
a("UIListLayout",{FillDirection=Enum.FillDirection.Horizontal,SortOrder=Enum.SortOrder.LayoutOrder,Padding=UDim.new(0,8)},y)end)
local z,A={},{}
local function B()
local C=0
for D,E in ipairs(z)do
if not A[E]then
C+=1 end end
for D,E in ipairs(z)do
local F=not A[E]and rawget(E,"Holder")
if F then
F.Size=UDim2.new(1/C,-(8*(C-1))/C,1,0)end end
y.Visible=C>0 end
local function C(D)
local E=self:Control{Type="Button",Text=D.Text or"Button",Func=D.Func or D.Callback,Disabled=D.Disabled==true,Risky=D.Risky==true,DoubleClick=D.DoubleClick==true,Tooltip=D.Tooltip}
local F=#z+1
local G,H,I,J
local function K()
local L=d(a("TextButton",{Name="Button",Text="",AutoButtonColor=false,BorderSizePixel=0,LayoutOrder=F,ClipsDescendants=true,Visible=not A[E]}),{BackgroundColor3=function()
return r.Color(E)end,BackgroundTransparency=function()
return r.Clear(E)end})
ac.Corner(L,9,"ButtonCorner",9)
d(a("UIGradient",{Transparency=ay(0,0,1,.2)},L),aG("Buttons",90))
H=d(ac.Border(L),{Color=E.Risky and"Danger"or"Rim"})
G=d(ae(L,{Text=E.Text,TextSize=13,TextXAlignment=Enum.TextXAlignment.Center,Size=UDim2.new(1,-12,1,0),Position=UDim2.fromOffset(6,0),ZIndex=4}),{TextColor3=function()
return r.Text(E)end})
function J()
G.TextTransparency=E.Disabled and.55 or 0
H.Transparency=r.Rim(E)
L.BackgroundColor3,L.BackgroundTransparency=r.Color(E),r.Clear(E)end
J()
local M
local function N(O)
if not M and O then
M=b.Grain(L,3,L.AbsoluteSize.X/v.Scale.Scale-8,25,328,b.ENDS,{ImageColor3=function()
return r.Light(E)end})
if not M then
return end
M.AnchorPoint,M.Position,M.Size=Vector2.new(.5,.5),UDim2.fromScale(.5,.5),UDim2.new(1,-8,0,25)
M.ImageTransparency=1 end
if M then
h(M,O and g.Hover or g.Leave,{ImageTransparency=O and b.Faint(.1)or 1})end end
local O,P=false,false
local function Q(R)
if R==P or(R and b.Painted.Buttons)then
return end
P=R
h(L,g.Hover,{BackgroundColor3=R and r.Light(E)or r.Color(E),BackgroundTransparency=R and 0 or r.Clear(E)-(O and.1 or 0)})
h(G,g.Hover,{TextColor3=R and aq()or r.Text(E)})
if M then
M.ImageColor3=R and aq()or r.Light(E)end end
local R,S
local function T(U)
if not S then
if U==0 then
return end
local V=a("UIScale",{},L)
S=be(af.Quick,af.Give,0,function(W)
V.Scale=1-W*.035 end,.004)end
S:Set(U)
if U==1 then
S.velocity+=20 end end
local function U()
I=nil
G.Text=E.Text
h(G,g.Hover,{TextColor3=r.Text(E)})
h(R,g.Exit,{Size=UDim2.new(0,0,0,2)})end
L.MouseEnter:Connect(function()
local V=E.Disabled and D.DisabledTooltip or E.Tooltip
if not E.Disabled then
O=true
h(L,g.Hover,{BackgroundTransparency=r.Clear(E)-.1})
h(H,g.Hover,{Transparency=.15,Color=r.Light(E)})
N(true)
ad"Hover"end
if V and V~=""then
v:ShowTooltip(L,V)end end)
L.MouseLeave:Connect(function()
O=false
Q(false)
h(L,g.Leave,{BackgroundTransparency=r.Clear(E)})
h(H,g.Leave,{Transparency=r.Rim(E),Color=E.Risky and c.Danger or c.Rim})
N(false)
T(0)
v:HideTooltip(L)end)
L.MouseButton1Down:Connect(function()
if E.Disabled then
return end
T(1)
Q(true)end)
L.MouseButton1Up:Connect(function()
T(0)
Q(false)end)
L.MouseButton1Click:Connect(function()
if E.Disabled then
return end
c2(L,3)
ad(E.Risky and"Close"or"Press")
if E.DoubleClick and not I then
local V={}
I=V
G.Text="Click again to confirm"
h(G,g.Hover,{TextColor3=c.Warning})
R=R or d(a("Frame",{Name="Fuse",AnchorPoint=Vector2.new(.5,1),Position=UDim2.new(.5,0,1,0),BorderSizePixel=0,ZIndex=4},L),{BackgroundColor3="Warning"})
R.Size=UDim2.new(1,0,0,2)
h(R,TweenInfo.new(q,Enum.EasingStyle.Linear),{Size=UDim2.new(0,0,0,2)})
task.delay(q,function()
if I==V then
U()end end)
return end
if I then
U()end
f:SafeCallback(E.Func)end)
E.Holder=L
L.Parent=y
B()end
function E:SetText(L)
E.Text=L
if G and not I then
G.Text=L end end
function E:SetDisabled(L)
E.Disabled=L
if G then
J()end end
function E:SetVisible(L)
A[E]=not L or nil
if G then
E.Holder.Visible=L
B()end end
function E:AddButton(L,M)
local N=typeof(L)=="table"and L or(typeof(M)=="table"and M or{Text=L,Func=M})
return C(N)end
table.insert(z,E)
w:Mount(K)
return E end
return C(u)end end
do
local i,j,k=44,24,18
local l=14
local m,n=8,5
local function o(p,q)
local r=d(a("Frame",{Name="Switch",Size=UDim2.fromOffset(i,j),BorderSizePixel=0,LayoutOrder=1000,ZIndex=3}),{BackgroundColor3="Field",BackgroundTransparency=bT})
ac.Corner(r,m,"SwitchCorner",m)
local s=d(a("UIStroke",{},r),{Color=bg})
local t=bV(r,k,nil,6)
ac.Corner(t,n,"SwitchCorner",m)
local u,v,w
local x=b.Lit(q,cj)
local function y()
u=bU(r,4,x,"Toggles")
v=u:FindFirstChildOfClass"UIGradient"
ac.Corner(u,m,"SwitchCorner",m)
u.Size=UDim2.fromScale(1,1)
u.BackgroundTransparency=1
w=b_(u,5,ct,.1)
w.from=64
w.Label.Size=UDim2.fromOffset(20,20)
w:Fit(26)
w:Draw()end
local z,A,B=q.Value and 1 or 0,0,0
local C=ao()
local function D()
local E=math.min(6,math.abs(A)*1.2)+B*5
local F=l+(k-l)*z
local G=F-2*z+E
local H=F-math.min(3,E*.3)
local I=j/2
local J=I+(i-j)*z+(.5-math.clamp(z,0,1))*B*5
C(t,"Position",UDim2.fromOffset(J,j/2))
C(t,"Size",UDim2.fromOffset(G,H))end
local E=be(520,af.Give,z,function(E,F)
z,A=E,F
D()end,.002)
local F
local function G()
local H,I=q.Value,c.Knob
if not H then
I=c.Glyph:Lerp(c.Deep,.4)elseif not b.Current.paint.Knobs and c.Knob.G<=.5 then
I=Color3.new(1,1,1)end
return I,q.Disabled and(H and.3 or.5)or 0 end
d(t,{BackgroundColor3=function()
return(G())end,BackgroundTransparency=function()
return(select(2,G()))end})
local function H()
return q.Value and(q.Disabled and.6 or 0)or 1 end
local I={}
local J=false
function I.render(K)
local L=q.Value
if L and not u then
y()end
if u then
w:Show(L and not q.Disabled,K)
w:Hover(L and J and not q.Disabled)end
local M,N=G()
s.Transparency=L and.55 or.78
if K then
E:Snap(L and 1 or 0)
if u then
u.BackgroundTransparency=H()end
t.BackgroundColor3,t.BackgroundTransparency=M,N else
E:Set(L and 1 or 0)
if u then
h(u,g.Hover,{BackgroundTransparency=H()})end
h(t,g.Hover,{BackgroundColor3=M})
if L then
w:Wake(1.2)end end end
function I.dim()
if u then
v.Color=x()end
I.render(true)end
function I.press(K)
if not F then
if K==0 then
return end
F=be(af.Quick,af.Give,0,function(L)
if L==B then
return end
B=L
D()end,.002)end
F:Set(K)end
function I.hold(K,L,M)
local N=(K.Position.X-r.AbsolutePosition.X)/L
local O,P,Q,R=K.Position,nil,i-j,nil
I.press(1)
aB(K,function(S)
local T=S-O
if N<-8 or N>i+8 then
return end
if not P then
if math.abs(T.X)<5 or math.abs(T.Y)>math.abs(T.X)then
return end
P,I.sliding=z-T.X/L/Q,true
R=K.UserInputType==Enum.UserInputType.Touch and r:FindFirstAncestorWhichIsA"ScrollingFrame"
if R then
R.ScrollingEnabled=false end end
E:Snap(math.clamp(P+T.X/L/Q,0,1))end,function(S,T)
I.press(0)
if not P then
return end
I.sliding=false
if R then
R.ScrollingEnabled=true end
local U=S.X/L/Q
E.velocity=math.clamp(U,-8,8)
if T then
M(q.Value)else
M(if math.abs(U)>12 then U>0 else z>.5)end end)end
function I.hover(K)
J=K
if u then
w:Hover(K and q.Value)end end
p.SetControl(r,i)
return I end
local function p(q,r)
local s=a("Frame",{Name="Checkbox",Size=UDim2.fromOffset(20,20),LayoutOrder=1000,ZIndex=3})
aW(s,7,true)
local t=b.Lit(r,cj)
local u=bU(s,4,t,"Toggles")
u.AnchorPoint,u.Position=Vector2.new(.5,.5),UDim2.fromScale(.5,.5)
ac.Corner(u,7,"ButtonCorner",9)
local v=u:FindFirstChildOfClass"UIGradient"
local function w()
return r.Value and(r.Disabled and.6 or 0)or 1 end
local function x()
return UDim2.fromScale(r.Value and 1 or.6,r.Value and 1 or.6)end
local y=cv(s,5)
local z={}
function z.render(A)
local B=r.Value
if A then
u.BackgroundTransparency,u.Size=w(),x()else
h(u,g.Hover,{BackgroundTransparency=w()})
h(u,B and g.Enter or g.Exit,{Size=x()})end
y(B,A)end
function z.dim()
v.Color=t()
z.render(true)end
q.SetControl(s,20)
return z end
function an:AddToggle(q,r)
r=r or{}
local s,t=self.W,self.Host
local u=self:Control{Type="Toggle",Value=r.Default==true,Text=r.Text or tostring(q),Risky=r.Risky==true,Disabled=r.Disabled==true,Tooltip=r.Tooltip,Callback=r.Callback,Changed=nil}
local v=r.Checkbox==true or f.ForceCheckbox
local w,x=self:NextOrder(),r.Visible~=false
local y,z
local function A()
if u.Risky then
return b.RiskyText()end
return u.Value and c.TextPrimary or c.TextSecondary end
local function B()
y.Label.TextTransparency=u.Disabled and.5 or 0
z.dim()end
self:Mount(function()
y=b3(self,30,w)
y.Label.Text=u.Text
d(y.Label,{TextColor3=A})
z=if v then p(y,u)else o(y,u)
local C=d(a("TextButton",{Name="Hitbox",Text="",AutoButtonColor=false,AnchorPoint=Vector2.new(.5,.5),Position=UDim2.fromScale(.5,.5),Size=UDim2.new(1,8,1,6),BackgroundTransparency=1,BorderSizePixel=0,ZIndex=1},y.Row),{BackgroundColor3="LensTint"})
ab(C,11)
C.MouseEnter:Connect(function()
if not u.Disabled then
h(C,g.Hover,{BackgroundTransparency=.94})
if z.hover then
z.hover(true)end
ad"Hover"end
local D=u.Disabled and r.DisabledTooltip or u.Tooltip
if D and D~=""then
s:ShowTooltip(C,D)end end)
C.MouseLeave:Connect(function()
h(C,g.Leave,{BackgroundTransparency=1})
if z.press then
z.press(0)
z.hover(false)end
s:HideTooltip(C)end)
local D=0
if z.hold then
C.InputBegan:Connect(function(E)
if u.Disabled or not aw(E)then
return end
z.hold(E,s.Scale.Scale,function(F)
D=os.clock()
if F==u.Value then
return z.render(false)end
u:SetValue(F)
ad(F and"ToggleOn"or"ToggleOff")end)end)end
C.MouseButton1Click:Connect(function()
if u.Disabled or z.sliding or os.clock()-D<.05 then
return end
u:SetValue(not u.Value)
ad(u.Value and"ToggleOn"or"ToggleOff")end)
B()
if not x then
y.Row.Visible=false end
u.Container=y.Row
y.Row.Parent=self.Frame end)
function u:SetValue(C)
u.Value=C==true
if y then
local D=t:Seen()
z.render(not D)
if D then
h(y.Label,g.Hover,{TextColor3=A()})else
y.Label.TextColor3=A()end end
f:SafeCallback(u.Callback,u.Value)
f:SafeCallback(u.Changed,u.Value)
f:UpdateDependencyBoxes()
if u._synced then
f:UpdateKeybindFrame()end end
function u:OnChanged(C)
u.Changed=C end
function u:SetText(C)
u.Text=C
if y then
y.Label.Text=C end end
function u:SetDisabled(C)
u.Disabled=C
if y then
B()end end
function u:SetVisible(C)
x=C
if y then
y.Row.Visible=C end end
b4(u,self,function()
return y end)
if q then
f.Toggles[q]=u end
return u end
function an:AddCheckbox(q,r)
return self:AddToggle(q,bP(r or{},{Checkbox=true}))end end
local bG
do
local function i()
return ac.Get("SliderHeight",20)end
local function j()
return math.floor(i()/2)end
function bG(k)
k.CornerRadius=UDim.new(0,math.floor(i()*.35+.5))end
local function k(l)
l.CornerRadius=UDim.new(0,math.floor(i()*.2+.5))end
local function l(m,n,o,p,q)
local r,s=m.W,m.Host
local t=n.Compact
local u=a("Frame",{Name="Slider",BackgroundTransparency=1,LayoutOrder=p})
local v,w=i(),j()
local x,y=0,0
local function z()
if not t then
return end
local A=math.max(ap(q(n.Min),12,Enum.Font.GothamBold),ap(q(n.Max),12,Enum.Font.GothamBold))
x=math.max(62,ap(n.Text,13,Enum.Font.GothamMedium)+10)
y=A+16+8 end
z()
local A=d(ae(u,{Name="Label",Text=n.Text,FontFace=ah,TextSize=13,Size=t and UDim2.new(0,x,1,0)or UDim2.new(1,-90,0,18),ZIndex=2}),{TextColor3="TextSecondary"})
local B=d(ae(u,{Name="Value",TextSize=12,FontFace=a0,TextTruncate=Enum.TextTruncate.None,TextXAlignment=Enum.TextXAlignment.Right,AnchorPoint=Vector2.new(1,t and.5 or 0),Position=t and UDim2.new(1,0,.5,0)or UDim2.new(1,0,0,0),ZIndex=2}),{TextColor3="TextPrimary"})
local C=d(a("Frame",{Name="Tube",AnchorPoint=Vector2.new(0,t and.5 or 1),Position=t and UDim2.new(0,x,.5,0)or UDim2.new(0,0,1,0),Size=UDim2.new(1,-x-y,0,v),BorderSizePixel=0,ZIndex=2},u),{BackgroundColor3="Field",BackgroundTransparency=bT})
ac.Bind(a("UICorner",{},C),bG)
d(a("UIStroke",{Transparency=.78},C),{Color=bg})
local D=b.Lit(n,cQ)
local E=bU(C,3,D,"Sliders")
ac.Bind(a("UICorner",{},E),bG)
local F=b_(E,4,cu,.1)
local G=bV(C,v-4,nil,6)
ac.Bind(a("UICorner",{},G),k)
local H,I
local J=ao()
local K={}
local function L()
local M=n.Max-n.Min
local N=n.Rounding==0 and M>=2 and M<=12 and math.floor(M-1)or 0
for O=1,math.max(N,#K)do
local P=K[O]
if not P then
P={Frame=a("Frame",{AnchorPoint=Vector2.new(.5,.5),Size=UDim2.fromOffset(2,6),BorderSizePixel=0,ZIndex=5},C)}
ab(P.Frame,1)
d(P.Frame,{BackgroundColor3=function()
return P.Lit and c.Knob or c.Rim end})
K[O]=P end
P.Pct=O/M
if O<=N then
J(P.Frame,"Position",UDim2.new(P.Pct,(w+4)*(.5-P.Pct),.5,0))end
if N<#K then
J(P.Frame,"Visible",O<=N)end end end
L()
local M,N
local function O(P)
if P==M then
return end
M=P
N=ap(P,12,Enum.Font.GothamBold)+4
local Q,R=P:match"^([%d%.,%-]+)([^%d<>&]+)$"
J(B,"RichText",Q~=nil)
B.Text=if Q then Q..'<font transparency="0.35">'..R.."</font>"else P
J(B,"Size",UDim2.fromOffset(N,18))
if H then
H.Text=P
J(H,"Size",UDim2.fromOffset(N+12,20))end end
local function P(Q)
if not H then
if not Q then
return end
H=d(ae(C,{Name="Bubble",Text=M,TextSize=11,TextTruncate=Enum.TextTruncate.None,TextXAlignment=Enum.TextXAlignment.Center,AnchorPoint=Vector2.new(.5,1),Size=UDim2.fromOffset(N+12,20),BackgroundTransparency=0,BorderSizePixel=0,ZIndex=8}),{BackgroundColor3="Accent",TextColor3=aq})
ab(H,6)
I=a("UIScale",{Scale=0},H)end
h(I,Q and g.Enter or g.Exit,{Scale=Q and 1 or 0})end
local Q=a("TextButton",{Name="Hitbox",Text="",AutoButtonColor=false,BackgroundTransparency=1,Position=UDim2.fromOffset(0,-4),Size=UDim2.new(1,0,1,8),ZIndex=10},C)
local R=ao()
local S,T=false,false
local U,V
local W,X=0,0
local Y=0
local Z,_=0,0
local am,aA=0,0
local aK,aP=0,0
local a_=0
local function a8()
local bH=w+4
local b6=math.floor(bH*(1-W)+.5)
J(E,"Size",UDim2.new(W,b6,1,0))
F:Fit(W*a_+b6,v)
local b7=math.min(4,math.abs(X)/160)
local b8=(W>.5 and 1 or-1)*aK-math.sign(X)*b7/2
J(G,"Position",UDim2.new(W,b6-bH/2+b8,.5,0))
J(G,"Size",UDim2.fromOffset(w+am*3+b7-aK*2,v-4+am*2-b7*.3+aK))
if H then
J(H,"Position",UDim2.new(W,b6-bH/2,0,-5))end
for cy,cz in ipairs(K)do
local cA=cz.Pct<=W+.001
cz.Lit=cA
R(cz.Frame,"BackgroundColor3",cA and c.Knob or c.Rim)
R(cz.Frame,"BackgroundTransparency",cA and 1 or.6)end end
s:Track(C,function(bH)
a_=bH
return a8 end)
local bH
if t then
s:Track(u,function(b6)
bH=function()
local b7=math.floor(math.clamp(b6-y-56,0,x))
J(A,"Size",UDim2.new(0,math.max(0,b7-8),1,0))
J(C,"Position",UDim2.new(0,b7,.5,0))
C.Size=UDim2.new(1,-b7-y,0,v)end
return bH end,true)end
local function b6()
z()
if bH then
bH()end end
local b7=v
local b8=ai.Room*aF()
ac.Bind(u,function()
v,w=i(),j()
u.Size=UDim2.new(1,0,0,t and math.max(26,v)or 26+v)
if b8~=ai.Room*aF()then
b8=ai.Room*aF()
b6()
local cy=M
if cy then
M=nil
O(cy)end end
if v==b7 then
return end
b7=v
C.Size=UDim2.new(1,C.Size.X.Offset,0,v)
L()
a8()end)
local function cy(cz)
if n.Max==n.Min then
return 0 end
return math.clamp((cz-n.Min)/(n.Max-n.Min),0,1)end
W=cy(n.Value)
local function cz(cA)
if not V then
return cA end
local cB=cA*V
local c8=math.floor(cB+.5)
local c9=(cB-c8)*2
return(c8+math.sign(c9)*math.abs(c9)^2.2/2)/V end
local cA={Whole=true}
function cA:Step(cB)
local c8=math.max(1,a_-w-4)
local c9,da=cy(n.Value),0
if U then
c9=cz(math.clamp(U,0,1))
Y+=((c9-W+Z)*c8/cB-Y)*(1-math.exp(-cB/.04))
Z,_=aa.Solve(Z,_,0,1400,1,cB)
W,X=c9+Z,Y+_*c8
da=math.min(1,math.max(-U,U-1,0)*c8/40)else
local db
W,db=aa.Solve(W,X/c8,c9,af.Move,af.Give,cB)
X=db*c8
if W<0 or W>1 then
W,aP,X=math.clamp(W,0,1),aP+math.min(8,math.abs(X)/40),0 end end
local db=T and 1 or S and.4 or 0
am,aA=aa.Solve(am,aA,db,T and af.Quick or af.Move,af.Give,cB)
aK,aP=aa.Solve(aK,aP,da,af.Quick,af.Give,cB)
if math.abs(W-c9)*c8>.15 or math.abs(X)>3 or math.abs(_)*c8>3 or math.abs(am-db)+math.abs(aK-da)>.02 or math.abs(aA)+math.abs(aP)>.4 then
return true end
W,X,Z,_,am,aA,aK,aP=c9,0,0,0,db,0,da,0
return false end
function cA:Render()
F.drive=T and 3+math.min(15,math.abs(X)/40)or nil
a8()end
local cB=0
local function c8(c9)
local da,db=C.AbsolutePosition.X,C.AbsoluteSize.X
if db<=0 then
return end
local dc=(w+4)/2*r.Scale.Scale
local dd=U
U=(c9-cB-da-dc)/math.max(1,db-dc*2)
if dd and(U>=1 and dd<1 or U<=0 and dd>0)then
aP+=math.min(8,math.abs(X)/40)
ad"End"end
n:SetValue(n.Min+(n.Max-n.Min)*math.clamp(U,0,1))
aa.Wake(cA)end
local function c9(da,db)
local dc=math.floor((n.Max-n.Min)*10^n.Rounding+.5)
V=dc>=1 and a_/dc>=10 and dc or nil
local dd=W
U,Y=W,0
cB=da-C.AbsolutePosition.X-((w+4)/2+W*(a_-w-4))*r.Scale.Scale
if not db then
cB=0
c8(da)end
Z,_=dd-cz(math.clamp(U,0,1)),db and 0 or X/math.max(1,a_-w-4)end
local function da(db)
T=db
ad(db and"Press"or"ToggleOff")
F:Hold(db)
P(db)
aa.Wake(cA)end
Q.MouseEnter:Connect(function()
S=true
if not n.Disabled then
F:Hover(true)end
ad"Hover"
aa.Wake(cA)
local db=n.Disabled and o.DisabledTooltip or n.Tooltip
if db and db~=""then
r:ShowTooltip(Q,db)end end)
Q.MouseLeave:Connect(function()
S=false
F:Hover(false)
aa.Wake(cA)
r:HideTooltip(Q)end)
Q.InputBegan:Connect(function(db)
if not aw(db)or n.Disabled or T then
return end
local dc=db.UserInputType==Enum.UserInputType.Touch
local dd,de=db.Position,nil
local df=C.AbsolutePosition.X+((w+4)/2+W*(a_-w-4))*r.Scale.Scale
local dg=math.abs(dd.X-df)<=(w/2+(dc and 14 or 3))*r.Scale.Scale
local function dh(di)
de=dc and Q:FindFirstAncestorWhichIsA"ScrollingFrame"
if de then
de.ScrollingEnabled=false end
da(true)
c9(di,dg)end
if dg or not dc then
dh(dd.X)end
local di=false
aB(db,function(dj)
if n.Disabled then
return end
if not T and not di then
local dk,dl=math.abs(dj.X-dd.X),math.abs(dj.Y-dd.Y)
if math.max(dk,dl)<8 then
return end
di=dl>dk
if not di then
dh(dj.X)end end
if T then
c8(dj.X)end end,function(dj,dk)
if not T then
if di or dk or n.Disabled then
return end
dh(dd.X)end
if de then
de.ScrollingEnabled=true end
U=nil
X=math.clamp(dj.X/r.Scale.Scale*.3,-160,160)
da(false)end)end)
local db
local dc=a("TextButton",{Name="Type",Text="",AutoButtonColor=false,BackgroundTransparency=1,AnchorPoint=Vector2.new(1,.5),Position=UDim2.new(1,4,.5,0),Size=UDim2.new(1,12,1,6),ZIndex=11},B)
dc.MouseButton1Click:Connect(function()
if n.Disabled or db then
return end
db=a("TextBox",{Name="Number",BackgroundTransparency=1,TextXAlignment=Enum.TextXAlignment.Right,TextSize=12*aF(),FontFace=ai.Bold,TextColor3=aV(),Text=string.format("%."..n.Rounding.."f",n.Value),ClearTextOnFocus=false,AnchorPoint=B.AnchorPoint,Position=B.Position,Size=UDim2.fromOffset(math.max(64,N),18),ZIndex=12},u)
a("Frame",{BackgroundColor3=aV(),BorderSizePixel=0,AnchorPoint=Vector2.new(1,1),Position=UDim2.fromScale(1,1),Size=UDim2.fromOffset(math.max(28,N),1),ZIndex=12},db)
B.Visible=false
db.FocusLost:Connect(function()
local dd=tonumber((db.Text:gsub("[^%d%.%-]","")))
db:Destroy()
db,B.Visible=nil,true
if dd then
n:SetValue(dd)end end)
db:CaptureFocus()
db.CursorPosition,db.SelectionStart=#db.Text+1,1 end)
local dd={Holder=u,Label=A,Refit=b6}
function dd.range()
b6()
L()
a8()end
function dd.show(de)
O(q(n.Value))
if U then
return end
if de then
if W~=cy(n.Value)then
aa.Wake(cA)end else
W,X=cy(n.Value),0
a8()end end
function dd.changed(de)
if de then
F:Wake(1.2)end
if T then
ad("Tick",.9+.25*cy(n.Value))end end
function dd.disable(de)
A.TextTransparency=de and.5 or 0
B.TextTransparency=de and.5 or 0
E:FindFirstChildOfClass"UIGradient".Color=D()
E.BackgroundTransparency=de and.6 or 0
F:Show(not de,true)
G.BackgroundTransparency=de and.3 or 0 end
return dd end
function an:AddSlider(m,n)
n=n or{}
local o=self.Host
local p=self:Control{Type="Slider",Min=n.Min or 0,Max=n.Max or 100,Rounding=n.Rounding or 0,Suffix=n.Suffix or"",Prefix=n.Prefix or"",Text=n.Text or tostring(m),Compact=n.Compact==true,Disabled=n.Disabled==true,Tooltip=n.Tooltip,Callback=n.Callback,Changed=nil}
local q,r=self:NextOrder(),n.Visible~=false
local s
local function t(u)
local v=p.Rounding>0 and string.format("%."..p.Rounding.."f",u)or tostring(math.floor(u+.5))
return p.Prefix..v..p.Suffix end
local function u(v)
local w,x,y=p.Min,math.max(p.Min,p.Max),10^p.Rounding
v=math.floor(math.clamp(v,w,x)*y+.5)/y
if v>x then
v=math.floor(x*y)/y elseif v<w then
v=math.ceil(w*y)/y end
return math.clamp(v,w,x)end
function p:SetValue(v)
v=tonumber(v)
if not v or v~=v then
return end
v=u(v)
local w=v~=p.Value
p.Value=v
local x=s and o:Seen()
if s then
s.show(x)end
if w then
if s then
s.changed(x)end
f:SafeCallback(p.Callback,v)
f:SafeCallback(p.Changed,v)
f:UpdateDependencyBoxes()end end
function p:OnChanged(v)
p.Changed=v end
function p:SetMin(v)
p.Min=v
if s then
s.range()end
p:SetValue(p.Value)end
function p:SetMax(v)
p.Max=v
if s then
s.range()end
p:SetValue(p.Value)end
function p:SetPrefix(v)
p.Prefix=tostring(v or"")
if s then
s.show(false)end end
function p:SetSuffix(v)
p.Suffix=tostring(v or"")
if s then
s.show(false)end end
function p:SetText(v)
p.Text=v
if s then
s.Label.Text=v
s.Refit()end end
function p:SetDisabled(v)
p.Disabled=v
if s then
s.disable(v)end end
function p:SetVisible(v)
r=v
if s then
s.Holder.Visible=v end end
p.Value=u(tonumber(n.Default)or p.Min)
self:Mount(function()
s=l(self,p,n,q,t)
s.show(false)
if p.Disabled then
s.disable(true)end
if not r then
s.Holder.Visible=false end
s.Holder.Parent=self.Frame end)
if m then
f.Options[m]=p end
return p end end
do
local i=f.IsMobile and 37 or 32
local j=38
local k=7
local l=8
function an:AddDropdown(m,n)
n=n or{}
local o=self.W
local p=self:Control{Type="Dropdown",Values=n.Values or{},Multi=n.Multi==true,AllowNull=n.AllowNull==true,SpecialType=n.SpecialType,Text=n.Text,Disabled=n.Disabled==true,Tooltip=n.Tooltip,Callback=n.Callback,Changed=nil}
local q,r,s=self:NextOrder(),n.Visible~=false,n.Text~=nil
local function t()
local u={}
if p.SpecialType=="Player"then
for v,w in ipairs(aE:GetPlayers())do
if w~=aE.LocalPlayer or n.ExcludeLocalPlayer==false then
table.insert(u,{Key=w.Name,Label=w.DisplayName})end end elseif p.SpecialType=="Team"then
for v,w in ipairs(as"Teams":GetTeams())do
table.insert(u,{Key=w.Name,Label=w.Name})end elseif#p.Values>0 then
for v,w in ipairs(p.Values)do
table.insert(u,{Key=w,Label=tostring(w)})end else
local v={}
for w in pairs(p.Values)do
table.insert(v,w)end
table.sort(v,function(w,x)
return tostring(w)<tostring(x)end)
for w,x in ipairs(v)do
table.insert(u,{Key=x,Label=tostring(p.Values[x])})end end
return u end
local function u(v)
if p.Multi then
return p.Value[v]==true end
return p.Value==v end
local function v()
if p.Multi or p.SpecialType or#p.Values==0 then
local w={}
for x,y in ipairs(t())do
if u(y.Key)then
table.insert(w,y.Label)end end
return w end
local w=p.Value
if w==nil or not table.find(p.Values,w)then
return{}end
return{tostring(w)}end
local w,x,y,z,A,B,C,D
local E=0
local function F(G,H)
if A.Text~=G then
A.Text=G end
if A.TextColor3~=H then
A.TextColor3=H end end
local function G()
if not A then
return end
local H=v()
if#H==0 then
F(n.Placeholder or"Select...",c.TextMuted)else
local I=table.concat(H,", ")
if#H>1 and ap(I,13,Enum.Font.GothamMedium)>E-44 then
I=#H.." picked"end
F(I,c.TextPrimary)end end
local H
local function I()
G()
if H then
H()end
f:SafeCallback(p.Callback,p.Value)
f:SafeCallback(p.Changed,p.Value)
f:UpdateDependencyBoxes()end
local J=false
local function K()
if J or p.Disabled then
return end
J=true
local L=t()
local M=n.Searchable==true or#L>l
local N=M and 38 or 0
local O=0
for P,Q in ipairs(L)do
O=math.max(O,#Q.Label)end
local P=y.AbsoluteSize.X/o.Scale.Scale
for Q,R in ipairs(L)do
if#R.Label>O-3 then
P=math.max(P,math.min(320,ap(R.Label,13,Enum.Font.GothamMedium)*1.05+62))end end
P=math.ceil(P)
local Q=p.Multi and#L>1 and j or 0
local R=math.min(#L,k)*i
local S=12+N+math.max(R,i)+Q
local T=a("Frame",{Name="DropdownDrawer",Size=UDim2.fromOffset(P,0),ClipsDescendants=true,ZIndex=1},nil)
bA(T,12,40)
o:PlacePopup(T,y,6,S)
local U
if M then
local V=aD(T,"search",nil,15,3)
if V then
V.Position=UDim2.fromOffset(21,22)
d(V,{ImageColor3="TextMuted"})end
d(a("Frame",{Position=UDim2.fromOffset(10,N+1),Size=UDim2.new(1,-20,0,1),BackgroundTransparency=.82,BorderSizePixel=0,ZIndex=3},T),{BackgroundColor3="Rim"})
U=d(a("TextBox",{BackgroundTransparency=1,Position=UDim2.fromOffset(36,4),Size=UDim2.new(1,-46,0,N-2),Text="",PlaceholderText="Search",FontFace=ah,TextSize=13,TextXAlignment=Enum.TextXAlignment.Left,ClearTextOnFocus=false,ZIndex=3},T),{TextColor3="TextPrimary",PlaceholderColor3="TextMuted",FontFace=a3.Medium.FontFace})
aT(U)end
local V=a("ScrollingFrame",{BackgroundTransparency=1,BorderSizePixel=0,Position=UDim2.fromOffset(0,6+N),Size=UDim2.new(1,0,1,-(12+N+Q)),CanvasSize=UDim2.new(),ScrollBarThickness=2,ScrollingDirection=Enum.ScrollingDirection.Y,ZIndex=2},T)
d(V,{ScrollBarImageColor3="Accent"})
local W=a("Frame",{BackgroundTransparency=1,Position=UDim2.fromOffset(6,0),Size=UDim2.new(1,-12,0,i),Visible=false,ZIndex=2},V)
local X=d(a("Frame",{AnchorPoint=Vector2.new(.5,.5),Position=UDim2.fromScale(.5,.5),Size=UDim2.fromScale(1,1),BackgroundTransparency=.92,BorderSizePixel=0,ZIndex=2},W),{BackgroundColor3="LensTint"})
ab(X,8)
local Y=a6(W,X,bt.ListLens)
local Z=cf{{X,"BackgroundTransparency"}}
Z(0)
local _
local am=S-(12+N+Q)
local aA,aK,aP,a_={},{},{},{}
H=function()
for a8,bH in pairs(a_)do
bH()end end
local function a8(bH)
local b6=aK[bH]
local b7=(bH-1)*i
local b8=a("TextButton",{Name=b6.Label,Text="",AutoButtonColor=false,BackgroundTransparency=1,Position=UDim2.fromOffset(6,b7),Size=UDim2.new(1,-12,0,i),ZIndex=3},V)
table.insert(aA,b8)
local cy=ae(b8,{Text=b6.Label,FontFace=ah,TextSize=13,Position=UDim2.fromOffset(10,0),Size=UDim2.new(0,P-52,1,0),TextColor3=u(b6.Key)and c.TextPrimary or c.TextSecondary,ZIndex=4})
local cz,cA
local function cB()
cz=aX(b8,8,2)
cz.Size,cz.BackgroundTransparency=UDim2.new(1,0,1,-2),1
cA=bi(b8,4,20,20,6)
cA.Position=UDim2.new(0,P-30,.5,0)
local c8=aD(cA,"check",nil,14,5)
if c8 then
c8.Position,c8.ImageColor3=UDim2.fromScale(.5,.5),aq()end end
local c8
local function c9(da)
local db=u(b6.Key)
if db==c8 then
return end
c8=db
local dc=db and c.TextPrimary or c.TextSecondary
if db and not cz then
cB()end
if cz then
cA.Visible=db
local dd=db and bW()or 1
if da then
cz.BackgroundTransparency=dd else
h(cz,g.Hover,{BackgroundTransparency=dd})end end
if da then
cy.TextColor3=dc else
h(cy,g.Hover,{TextColor3=dc})end end
c9(true)
a_[bH]=c9
b8.MouseEnter:Connect(function()
Y:SetTarget(b7)
if not W.Visible then
Y:Snap()end
W.Visible=true
if not _ then
Z(1,g.Hover)end
_=bH
if not u(b6.Key)then
h(cy,g.Hover,{TextColor3=c.TextPrimary})end end)
b8.MouseLeave:Connect(function()
task.defer(function()
if _~=bH or not b8.Parent then
return end
_=nil
Z(0,g.Leave)end)
if not u(b6.Key)then
h(cy,g.Leave,{TextColor3=c.TextSecondary})end end)
b8.MouseButton1Click:Connect(function()
if p.Multi then
p.Value[b6.Key]=(not p.Value[b6.Key])or nil
I()else
if p.Value==b6.Key and p.AllowNull then
p.Value=nil else
p.Value=b6.Key end
I()
o:ClosePopup()end end)end
local function bH()
local b6=math.max(0,#aK*i-am)
local b7=math.clamp(V.CanvasPosition.Y,0,b6)
local b8=math.max(1,math.floor(b7/i)-1)
local cy=math.min(#aK,math.ceil((b7+am)/i)+2)
for cz=b8,cy do
if not aP[cz]then
aP[cz]=true
a8(cz)end end end
local b6
local function b7(b8)
for cy,cz in ipairs(aA)do
cz:Destroy()end
table.clear(aA)
table.clear(aK)
table.clear(aP)
table.clear(a_)
local cy=b8 and b8~=""and b8:lower()or nil
for cz,cA in ipairs(L)do
if not cy or cA.Label:lower():find(cy,1,true)then
table.insert(aK,cA)end end
V.CanvasSize=UDim2.fromOffset(0,#aK*i)
bH()
if#aK==0 and not b6 then
b6=d(ae(V,{FontFace=ah,TextSize=13,TextXAlignment=Enum.TextXAlignment.Center,Size=UDim2.new(1,0,0,i),ZIndex=4}),{TextColor3="TextMuted"})end
if b6 then
b6.Visible,b6.Text=#aK==0,cy and"Nothing found"or"Nothing here yet"end end
V:GetPropertyChangedSignal"CanvasPosition":Connect(bH)
b7(nil)
if U then
U:GetPropertyChangedSignal"Text":Connect(function()
W.Visible,_=false,nil
Z(0)
b7(U.Text)end)end
if Q>0 then
local function b8(cy,cz,cA)
local cB=d(a("TextButton",{Name=cy,Text=cy,AutoButtonColor=false,BackgroundTransparency=.88,BorderSizePixel=0,TextSize=12,AnchorPoint=Vector2.new(cz,1),Position=UDim2.new(cz,6-12*cz,1,-6),Size=UDim2.new(.5,-9,0,Q-8),ZIndex=4},T),{TextColor3="TextPrimary",BackgroundColor3="LensTint",FontFace=a3.Bold.FontFace})
ab(cB,8)
d(a("UIStroke",{ApplyStrokeMode=Enum.ApplyStrokeMode.Border,Transparency=.6},cB),{Color="Rim"})
cB.MouseEnter:Connect(function()
h(cB,g.Hover,{BackgroundTransparency=.78})end)
cB.MouseLeave:Connect(function()
h(cB,g.Leave,{BackgroundTransparency=.88})end)
aT(cB)
cB.MouseButton1Click:Connect(cA)end
local function cy(cz)
local cA=false
for cB,c8 in ipairs(aK)do
if u(c8.Key)~=cz then
p.Value[c8.Key],cA=cz or nil,true end end
if cA then
I()end end
b8("Pick all",0,function()
cy(true)end)
b8("Clear",1,function()
cy(false)end)end
h(z,g.Hover,{Transparency=.35})
B(true)
local b8=g.Pour(o,T,y,P,S)
o:OpenPopup(b8.Shell,function()
J,H=false,nil
h(z,g.Leave,{Transparency=p.Disabled and.9 or.78})
B(false)
b8.Close()end)end
local function L(M)
local N={}
for O,P in pairs(typeof(M)=="table"and M or{M})do
if typeof(O)=="number"and typeof(P)~="boolean"then
N[P]=true elseif P then
N[O]=true end end
return N end
function p:SetValue(M)
p.Value=if p.Multi then L(M)else M
I()end
function p:SetValues(M)
p.Values=M or{}
local N={}
for O,P in ipairs(t())do
N[P.Key]=true end
if p.Multi then
for O in pairs(p.Value)do
if not N[O]then
p.Value[O]=nil end end elseif p.Value~=nil and not N[p.Value]then
p.Value=nil end
if J then
o:ClosePopup()end
if C then
C()end
G()end
function p:GetActiveValues()
if not p.Multi then
return p.Value~=nil and 1 or 0 end
local M={}
for N in pairs(p.Value)do
table.insert(M,N)end
return M end
function p:OnChanged(M)
p.Changed=M end
function p:SetText(M)
p.Text=M
if x then
x.Text=M end
if C then
C()end end
function p:SetDisabled(M)
p.Disabled=M
if D then
D()end end
function p:SetVisible(M)
r=M
if w then
w.Visible=M end end
local M=n.Default
if typeof(M)=="number"and#p.Values>0 and p.Values[M]~=nil then
M=p.Values[M]end
p.Value=if p.Multi then L(M)else M
if p.SpecialType then
f:GiveSignal(aE.PlayerAdded:Connect(G))
f:GiveSignal(aE.PlayerRemoving:Connect(G))end
local N=self
self:Mount(function()
w=a("Frame",{Name="Dropdown",BackgroundTransparency=1,Size=UDim2.new(1,0,0,s and 54 or 32),LayoutOrder=q,Visible=r})
if s then
x=d(ae(w,{Text=p.Text,FontFace=ah,TextSize=13,Size=UDim2.new(1,0,0,18)}),{TextColor3="TextSecondary"})end
y=a("TextButton",{Name="Field",Text="",AutoButtonColor=false,AnchorPoint=Vector2.new(0,1),Position=UDim2.new(0,0,1,0),Size=UDim2.new(1,0,0,32),ZIndex=2},w)
z=aW(y,9)
A=ae(y,{FontFace=ah,TextSize=13,Position=UDim2.fromOffset(12,0),Size=UDim2.new(1,-40,1,0),ZIndex=3})
local O
B,O=bF(y,3)
y.MouseButton1Click:Connect(function()
if J then
o:ClosePopup()else
K()end end)
y.MouseEnter:Connect(function()
if not J and not p.Disabled then
h(z,g.Hover,{Transparency=.6})end
local P=p.Disabled and n.DisabledTooltip or p.Tooltip
if P and P~=""then
o:ShowTooltip(y,P)end end)
y.MouseLeave:Connect(function()
if not J and not p.Disabled then
h(z,g.Leave,{Transparency=.78})end
o:HideTooltip(y)end)
local function P()
local Q,R=0,"Nothing yet"
for S,T in ipairs(t())do
if#T.Label>Q then
Q,R=#T.Label,T.Label end end
if p.Multi then
R="10 picked"end
return ap(R,13,Enum.Font.GothamMedium)*1.06+46 end
if s then
local Q=b1(N,w,x,y,32,P)
C=function()
E=Q()or E
G()end end
if p.Multi then
N.Host:Track(y,function(Q)
if y:FindFirstChildOfClass"UIScale"then
return function()end end
E=Q
return G end)
ac.Bind(A,function()
if E>0 then
G()end end)end
G()
d(A,{TextColor3=function()
return A.Text==(n.Placeholder or"Select...")and c.TextMuted or c.TextPrimary end})
local Q=cp(y,z,p,A)
function D()
Q()
if O:IsA"ImageLabel"then
O.ImageTransparency=p.Disabled and.5 or 0 end end
if p.Disabled then
D()end
w.Parent=N.Frame end)
if m then
f.Options[m]=p end
return p end end
do
function an:AddInput(i,j)
j=j or{}
local k=self.W
local l=self:Control{Type="Input",Value=tostring(j.Default or""),Numeric=j.Numeric==true,Finished=j.Finished==true,MaxLength=j.MaxLength,Text=j.Text,Disabled=j.Disabled==true,Tooltip=j.Tooltip,Callback=j.Callback,Changed=nil}
local m,n,o=self:NextOrder(),j.Visible~=false,j.Text~=nil
local p=l.Value
local q,r,s,t,u,v
local w=false
local x
local function y()
if s then
s.Text=string.format("%d/%d",utf8.len(u.Text)or#u.Text,l.MaxLength)end end
local function z(A)
l.Value=A
f:SafeCallback(l.Callback,A)
f:SafeCallback(l.Changed,A)
f:UpdateDependencyBoxes()end
self:Mount(function()
q=a("Frame",{Name="Input",BackgroundTransparency=1,Size=UDim2.new(1,0,0,o and 56 or 34),LayoutOrder=m,Visible=n})
if o then
r=d(ae(q,{Text=l.Text,FontFace=ah,TextSize=13,Size=UDim2.new(1,-50,0,18)}),{TextColor3="TextSecondary"})end
if l.MaxLength then
s=d(ae(q,{TextSize=11,FontFace=ah,TextXAlignment=Enum.TextXAlignment.Right,AnchorPoint=Vector2.new(1,0),Position=UDim2.new(1,0,0,0),Size=UDim2.fromOffset(50,18)}),{TextColor3="TextMuted"})end
t=a("Frame",{Name="Field",AnchorPoint=Vector2.new(0,1),Position=UDim2.new(0,0,1,0),Size=UDim2.new(1,0,0,34),ClipsDescendants=true,ZIndex=2},q)
local A=aW(t,9)
u=d(a("TextBox",{BackgroundTransparency=1,Position=UDim2.fromOffset(12,0),Size=UDim2.new(1,-24,1,0),Text=p,PlaceholderText=j.Placeholder or"",TextSize=13,FontFace=ah,TextXAlignment=Enum.TextXAlignment.Left,TextTruncate=Enum.TextTruncate.AtEnd,ClearTextOnFocus=j.ClearTextOnFocus==true,ZIndex=3},t),{TextColor3="TextPrimary",PlaceholderColor3="TextMuted",FontFace=a3.Medium.FontFace})
aT(u)
local B=cp(t,A,l,u)
function x()
u.TextEditable=not l.Disabled
B()end
local C
local function D()
C=C or be(af.Quick,.35,0,function(E)
t.Position=UDim2.new(t.AnchorPoint.X,math.floor(E+.5),1,0)end,.4)
C.velocity=-200
aa.Wake(C)end
u:GetPropertyChangedSignal"Text":Connect(function()
if w then
return end
local E=u.Text
local F=E
if l.Numeric then
F=F:gsub("[^%d%.%-]","")end
local G=l.MaxLength and utf8.offset(F,l.MaxLength+1)
if G then
F=F:sub(1,G-1)end
if F~=E then
w=true
u.Text=F
w=false
if l.Numeric then
D()end end
y()
if not l.Finished and F~=l.Value then
z(F)end end)
u.Focused:Connect(function()
h(A,g.Hover,{Transparency=.1,Color=c.Accent})end)
u.FocusLost:Connect(function(E)
h(A,g.Leave,{Transparency=.78,Color=bg()})
if l.Finished and E and u.Text~=l.Value then
z(u.Text)end end)
b2(k,t,function()
if l.Disabled and j.DisabledTooltip then
return j.DisabledTooltip end
return l.Tooltip end)
y()
if l.Disabled then
x()end
if o and not l.MaxLength then
v=b1(self,q,r,t,32,function()
return math.max(110,ap(j.Placeholder or"",13,Enum.Font.GothamMedium)+28)end)end
q.Parent=self.Frame end)
function l:SetValue(A)
A=tostring(A or"")
p=A
if u then
w=true
u.Text=A
w=false
y()end
z(A)end
function l:OnChanged(A)
l.Changed=A end
function l:SetText(A)
l.Text=A
if r then
r.Text=A end
if v then
v()end end
function l:SetDisabled(A)
l.Disabled=A
if u then
x()end end
function l:SetVisible(A)
n=A
if q then
q.Visible=A end end
if i then
f.Options[i]=l end
return l end end
local cy
do
local i={}
local j=false
local k={[Enum.UserInputType.MouseButton1]="MB1",[Enum.UserInputType.MouseButton2]="MB2",[Enum.UserInputType.MouseButton3]="MB3"}
local function l(m)
if m.UserInputType==Enum.UserInputType.Keyboard then
return m.KeyCode.Name end
return k[m.UserInputType]end
local m={Width=238,MaxWidth=330,Head=40,Row=34,Foot=10,Radius=16,Join=14,Pad=14}
local n={}
local o,p=false,false
local q
local function r(s,t)
local u=n[t]
if u and u.Row.Parent==s then
return u end
local v=a("Frame",{BackgroundTransparency=1,Size=UDim2.new(1,0,0,m.Row),ZIndex=3},s)
local w=a("Frame",{Name="Cap",AnchorPoint=Vector2.new(0,.5),Position=UDim2.new(0,0,.5,0),BorderSizePixel=0,ZIndex=3},v)
ab(w,6)
local x=a("UIStroke",{},w)
local y=ae(w,{TextSize=12,TextXAlignment=Enum.TextXAlignment.Center,TextTruncate=Enum.TextTruncate.None,Size=UDim2.fromScale(1,1),ZIndex=4})
local z=ae(v,{FontFace=ah,TextSize=13,ZIndex=3})
local A=ae(v,{FontFace=ah,TextSize=12,TextXAlignment=Enum.TextXAlignment.Right,TextTruncate=Enum.TextTruncate.None,AnchorPoint=Vector2.new(1,0),Position=UDim2.fromScale(1,0),Size=UDim2.new(0,50,1,0),ZIndex=3})
local B={Row=v,Cap=w,Rim=x,Key=y,Label=z,Mode=A,Paint=ao()}
local C={}
function B.Glide(D,E,F)
local G=C[D]or{}
if G[E]==F then
return end
if G[E]==nil then
D[E]=F else
h(D,g.Hover,{[E]=F})end
G[E],C[D]=F,G end
n[t]=B
return B end
local function s()
p=false
local t=rawget(f,"KeybindFrame")
if not t then
o=true end
if f.Unloaded or not t or not t:FindFirstChild"Rows"then
return end
if not t.Visible then
o=true
return end
o=false
local u=t.Rows
local v,w,x,y,z={},0,0,27,0
for A,B in ipairs(i)do
if not B.NoUI and B.Value~="None"then
v[B]=bQ(B.Value)
y=math.max(y,ap(v[B],12,Enum.Font.GothamBold)+14)
z=math.max(z,ap(B.Text,13,Enum.Font.GothamMedium)*1.06)end end
for A,B in ipairs(i)do
if v[B]then
w+=1
local C=B:GetState()
if C then
x+=1 end
local D=r(u,B)
local E,F=D.Paint,D.Glide
E(D.Row,"Position",UDim2.fromOffset(0,(w-1)*m.Row))
E(D.Cap,"Size",UDim2.fromOffset(y,24))
F(D.Cap,"BackgroundColor3",C and c.Accent or c.LensTint)
F(D.Cap,"BackgroundTransparency",C and 0 or.88)
E(D.Rim,"Color",c.Rim)
F(D.Rim,"Transparency",C and.4 or.7)
E(D.Key,"Text",v[B])
F(D.Key,"TextColor3",C and aq()or c.TextSecondary)
E(D.Label,"Position",UDim2.fromOffset(y+10,0))
E(D.Label,"Size",UDim2.new(1,-y-62,1,0))
E(D.Label,"Text",B.Text)
F(D.Label,"TextColor3",C and c.TextPrimary or c.TextSecondary)
E(D.Mode,"Text",if C then"On"elseif B.Mode=="Toggle"then"Off"else B.Mode)
F(D.Mode,"TextColor3",C and aV()or c.TextMuted)end end
for A,B in pairs(n)do
if not v[A]then
B.Row:Destroy()
n[A]=nil end end
q.Paint(q.Count,"Text",x>0 and x.." on"or"")
q.Resize(math.clamp(math.ceil(m.Pad*2+y+z+64),m.Width,m.MaxWidth),m.Head+w*m.Row+(w>0 and m.Foot or 0))end
function f:UpdateKeybindFrame()
if p then
return end
p=true
task.defer(s)end
function cy(t)
local u=ao()
local v=a("Frame",{Name="Keybinds",BackgroundTransparency=1,Position=UDim2.new(0,0,.4,0),Size=UDim2.fromOffset(m.Width,m.Head),Visible=false,ZIndex=150},t)
local w=a("TextButton",{Name="Body",Text="",AutoButtonColor=false,BackgroundColor3=Color3.new(1,1,1),BorderSizePixel=0},v)
ab(w,m.Radius)
d(a("UIGradient",{Rotation=90},w),{Color=bz})
d(a("UIStroke",{ApplyStrokeMode=Enum.ApplyStrokeMode.Border},w),{Color="Rim",Transparency=bf})
bx(w,m.Radius,.8,2)
local x=a4(w,21,"ShadowTransparency",0)
x.Parent=v
local y={bh(v,2),bh(v,2)}
local z=aD(v,"keyboard",nil,17,3)
if z then
z.Position=UDim2.fromOffset(25,22)
d(z,{ImageColor3="TextMuted"})end
d(ae(v,{Text="Keybinds",TextSize=14,Position=UDim2.fromOffset(z and 42 or m.Pad,12),Size=UDim2.new(1,-110,0,20),ZIndex=3}),{TextColor3="TextPrimary"})
local A=d(ae(v,{FontFace=ah,TextSize=12,Text="",TextXAlignment=Enum.TextXAlignment.Right,AnchorPoint=Vector2.new(1,0),Position=UDim2.new(1,-m.Pad,0,12),Size=UDim2.fromOffset(60,20),ZIndex=3}),{TextColor3="TextMuted"})
a("Frame",{Name="Rows",BackgroundTransparency=1,Position=UDim2.fromOffset(m.Pad,m.Head),Size=UDim2.new(1,-m.Pad*2,1,-m.Head),ZIndex=3},v)
local B,C=Vector2.zero,Vector2.new(m.Width,m.Head)
local D={x=0,y=0,vx=0,vy=0,toX=0,toY=0,Whole=true,join=m.Join,side=ax}
local E
local function F()
B=t.AbsoluteSize
local G=D.side
D.toX,D.toY=math.clamp(D.toX,0,math.max(0,B.X-C.X)),math.clamp(D.toY,0,math.max(0,B.Y-C.Y))
local H=m.Join+4
if G==ax or G==aI then
D.toX=G==ax and 0 or B.X-C.X
D.toY=math.clamp(D.toY,H,math.max(H,B.Y-C.Y-H))elseif G then
D.toY=G==aN and 0 or B.Y-C.Y
D.toX=math.clamp(D.toX,H,math.max(H,B.X-C.X-H))end end
function D:Step(G)
local H=math.abs(self.toX-self.x)+math.abs(self.toY-self.y)>.3 or math.abs(self.vx)+math.abs(self.vy)>6
local I=self.held and af.Quick or af.Glide
if H then
self.x,self.vx=aa.Solve(self.x,self.vx,self.toX,I,1,G)
self.y,self.vy=aa.Solve(self.y,self.vy,self.toY,I,1,G)else
self.x,self.y,self.vx,self.vy=self.toX,self.toY,0,0 end
local J=self.side and m.Join or 0
if math.abs(J-self.join)>.3 then
self.join+=(J-self.join)*(1-math.exp(-22*G))
H=true else
self.join=J end
return H end
function D:Render()
local G,H,I=math.floor(self.x+.5),math.floor(self.y+.5),self.side
E=UDim2.fromOffset(G,H)
u(v,"Position",E)
local J=m.Radius+1
local K=I==ax and G+J or 0
local L=I==aN and H+J or 0
local M=I==aI and B.X-G-C.X+J or 0
local N=I==a5 and B.Y-H-C.Y+J or 0
u(w,"Position",UDim2.fromOffset(-K,-L))
u(w,"Size",UDim2.new(1,K+M,1,L+N))
u(x,"Position",UDim2.new(.5,(M-K)/2,.5,(N-L)/2))
u(x,"Size",UDim2.new(1,K+M+42,1,L+N+42))
local O=math.floor(self.join+.5)
if I then
for P,Q in ipairs(y)do
Q.Place(u,I,P==2,O,I==ax and-G or 0,I==aN and-H or 0,I==aI and B.X-G or C.X,I==a5 and B.Y-H or C.Y,C.Y)end else
for P,Q in ipairs(y)do
u(Q.Clip,"Visible",false)end end end
local function G()
F()
D.x,D.y,D.vx,D.vy=D.toX,D.toY,0,0
D.join=D.side and m.Join or 0
D:Render()end
q={Paint=u,Count=A,Resize=function(H,I)
if H==C.X and I==C.Y then
return end
local J=C
C=Vector2.new(H,I)
u(v,"Size",UDim2.fromOffset(H,I))
if D.side==aI then
D.toX-=H-J.X elseif D.side==a5 then
D.toY-=I-J.Y end
G()end}
local function H(I,J,K)
local L={J,B.X-I-C.X,B.Y-J-C.Y,I}
local M=ax
for N,O in ipairs(L)do
if O<L[M]then
M=N end end
return L[M]<K and M or nil end
v:GetPropertyChangedSignal"Visible":Connect(function()
if not v.Visible then
return end
G()
if o then
s()end end)
v:GetPropertyChangedSignal"Position":Connect(function()
if v.Position==E then
return end
local I=v.AbsolutePosition-t.AbsolutePosition
B=t.AbsoluteSize
D.toX,D.toY,D.side=I.X,I.Y,H(I.X,I.Y,6)
u=ao()
G()end)
t:GetPropertyChangedSignal"AbsoluteSize":Connect(function()
if not v.Visible then
return end
local I=B
if D.side==ax or D.side==aI then
D.toY*=t.AbsoluteSize.Y/math.max(1,I.Y)end
G()end)
w.InputBegan:Connect(function(I)
if not aw(I)then
return end
local J,K,L=I.Position,D.x,D.y
local M=false
D.toX,D.toY,D.vx,D.vy=K,L,0,0
aB(I,function(N)
local O=N-J
if not M and Vector2.new(O.X,O.Y).Magnitude<e.TapSlop then
return end
M,D.held=true,true
local P,Q,R=D.side,D.toX,D.toY
local S=H(K+O.X,L+O.Y,D.side and 44 or 22)
if S~=D.side then
if S==nil or D.side==nil then
ad"Tick"end
D.side,D.join=S,0 end
D.toX,D.toY=K+O.X,L+O.Y
F()
if S==P then
D.x,D.y=D.x+D.toX-Q,D.y+D.toY-R end
aa.Wake(D)end,function(N)
D.held=false
if not M then
return end
local O=D.side
D.vx,D.vy=O~=ax and O~=aI and N.X or 0,O~=aN and O~=a5 and N.Y or 0
local P=1/math.sqrt(af.Glide)
D.toX,D.toY=D.toX+D.vx*P,D.toY+D.vy*P
D.side=O or H(D.toX,D.toY,22)
if D.side~=O then
D.join=0 end
F()
aa.Wake(D)end)end)
F()
D.toY=B.Y*.4
G()
return v end
bn.KeyPicker=function(t,u,v,w,x)
x=x or{}
local y,z=t.W,t.Host
local A=x.Default
if typeof(A)=="EnumItem"then
A=A.Name end
local B=t:Control{Type="KeyPicker",Value=A or"None",Mode=x.Mode or"Toggle",Modes=x.Modes or{"Always","Toggle","Hold"},Text=x.Text or(v and v.Text)or tostring(w),NoUI=x.NoUI==true,SyncToggleState=x.SyncToggleState==true,Callback=x.Callback,ChangedCallback=x.ChangedCallback,Toggled=false,Changed=nil,Clicked=nil}
local C,D
local E,F
local G,H=false,false
local I=ao()
local function J()
if not C then
return end
local K=G and"..."or bQ(B.Value)
local L=not G and B.Value~="None"and B.Mode~="Toggle"and" "..tostring(B.Mode):lower()or""
I(C,"Text",(K:gsub("[<>&]",{["<"]="&lt;",[">"]="&gt;",["&"]="&amp;"}))..(L~=""and'<font transparency="0.4">'..L.."</font>"or""))
I(C,"Size",UDim2.fromOffset(math.max(32,ap(K..L,11,Enum.Font.GothamBold)+16),24))
D.Color,D.Transparency=G and c.Accent or c.Rim,G and.05 or.55
if E then
F()end end
local function K()
if not C or not z:Seen()then
return end
h(C,g.Press,{BackgroundTransparency=.5})
task.delay(.1,function()
h(C,g.Enter,{BackgroundTransparency=.84})end)end
local function L(M)
G=M
if M then
y.Listening=true elseif y.Listening then
task.defer(function()
y.Listening=G end)end
J()end
local M={Toggle="Each press turns it on or off",Hold="On only while you hold the key",Always="Always on, no key needed"}
local function N(O)
y:ClosePopup()
local P={}
for Q,R in ipairs{"Toggle","Hold","Always"}do
if table.find(B.Modes,R)then
table.insert(P,R)end end
for Q,R in ipairs(B.Modes)do
if not table.find(P,R)then
table.insert(P,R)end end
local Q=#P>1
local R,S=236,Q and 206 or 164
local T=a("Frame",{Name="KeyCard",Size=UDim2.fromOffset(R,0),ClipsDescendants=true})
bA(T,12,30)
local function U(V,W,X,Y)
return d(ae(T,{FontFace=ah,TextSize=W,TextXAlignment=Y or Enum.TextXAlignment.Center,Position=UDim2.fromOffset(14,V),Size=UDim2.new(1,-28,0,16),ZIndex=3}),{TextColor3=X})end
local function V(W,X,Y,Z,_)
local am=d(a(X,{Name=W,BorderSizePixel=0,Position=UDim2.fromOffset(12,Y),Size=UDim2.new(1,-24,0,Z),ZIndex=2},T),{BackgroundColor3="Field",BackgroundTransparency=bT})
ab(am,_)
return am end
U(13,13,"TextPrimary",Enum.TextXAlignment.Left).Text=B.Text
local W=V("Well","TextButton",40,56,10)
W.Text,W.AutoButtonColor="",false
local X=a("UIStroke",{ApplyStrokeMode=Enum.ApplyStrokeMode.Border},W)
local Y=b.Grain(W,3,198,45,328,b.ENDS,{ImageColor3="Accent"})
if Y then
Y.AnchorPoint,Y.Position=Vector2.new(.5,.5),UDim2.fromScale(.5,.5)end
local Z=d(ae(W,{Name="Key",TextSize=16,TextXAlignment=Enum.TextXAlignment.Center,AnchorPoint=Vector2.new(.5,.5),Position=UDim2.fromScale(.5,.5),BorderSizePixel=0,ZIndex=4}),{BackgroundColor3="Accent"})
ab(Z,9)
W.MouseButton1Click:Connect(function()
L(not G)end)
local _=U(102,11,"TextMuted")
local am,aA=nil,{}
if Q then
local aK=V("Modes","Frame",130,32,9)
am=d(a("Frame",{Name="Lens",BorderSizePixel=0,BackgroundTransparency=.72,Size=UDim2.new(1/#P,-6,1,-6),ZIndex=3},aK),{BackgroundColor3="Accent"})
ab(am,7)
for aP,a_ in ipairs(P)do
local a8=d(a("TextButton",{Text=tostring(a_),AutoButtonColor=false,BackgroundTransparency=1,TextSize=12,TextTruncate=Enum.TextTruncate.AtEnd,Position=UDim2.fromScale((aP-1)/#P,0),Size=UDim2.fromScale(1/#P,1),ZIndex=4},aK),a3.Bold)
aT(a8)
aA[a_]=a8
a8.MouseButton1Click:Connect(function()
B.Mode,B.Toggled=a_,false
J()
f:UpdateKeybindFrame()end)end end
local aK=U(Q and 172 or 130,11,"TextMuted")
E=T
function F()
local aP=G and"Press a key"or bQ(B.Value)
I(Z,"Text",aP)
Z.TextColor3=G and c.TextPrimary or aq()
Z.BackgroundTransparency=G and 1 or 0
I(Z,"Size",UDim2.fromOffset(math.clamp(ap(aP,16,Enum.Font.GothamBold)+22,38,R-40),36))
X.Color,X.Transparency=G and c.Accent or bg(),G and.1 or.78
if Y then
Y.ImageTransparency=G and b.Faint(.1)or.75 end
_.Text=if not G then(f.IsMobile and"Tap"or"Click").." the key to change it"elseif f.IsMobile then"Needs a keyboard"else"Esc cancels, Backspace clears it"
local a_=table.find(P,B.Mode)
if am then
local a8=UDim2.new(((a_ or 1)-1)/#P,3,0,3)
if am.Visible and am.Parent.AbsoluteSize.Y>0 and a_ then
h(am,g.Move,{Position=a8})else
am.Position=a8 end
am.Visible=a_~=nil end
for a8,bH in pairs(aA)do
bH.TextColor3=a8==B.Mode and c.TextPrimary or c.TextMuted end
aK.Text=M[B.Mode]or am and""or tostring(B.Mode)end
L(O)
y:PlacePopup(T,C,8,S,true)
local aP=g.Pour(y,T,C,R,S)
y:OpenPopup(aP.Shell,function()
E=nil
L(false)
aP.Close()end)end
local function O(P)
C=d(a("TextButton",{Name="Keycap",Text="",RichText=true,AutoButtonColor=false,BackgroundTransparency=.84,BorderSizePixel=0,TextSize=11,Visible=not(f.IsMobile and v and v.Type=="Toggle"),LayoutOrder=500,ZIndex=4},P),{BackgroundColor3="LensTint",TextColor3="TextPrimary",FontFace=a3.Bold.FontFace})
aT(C)
ab(C,7)
D=d(a("UIStroke",{ApplyStrokeMode=Enum.ApplyStrokeMode.Border,Transparency=.55},C),{Color="Rim"})
ac.Bind(C,J)
C.MouseButton1Click:Connect(function()
N(true)end)
C.MouseButton2Click:Connect(function()
N(false)end)
J()end
function B:GetState()
if B.Mode=="Always"then
return true end
if B.SyncToggleState and v and v.Type=="Toggle"then
return v.Value end
return B.Toggled end
local function P(Q)
B.Toggled=Q
if B.SyncToggleState and v and v.Type=="Toggle"and v.Value~=Q then
v:SetValue(Q)end
K()
f:SafeCallback(B.Callback,Q)
f:SafeCallback(B.Clicked,Q)
f:UpdateKeybindFrame()end
function B:SetValue(Q)
local R,S=Q,nil
if typeof(Q)=="table"then
R,S=Q[1],Q[2]end
if typeof(R)=="EnumItem"then
R=R.Name end
B._ended()
B.Value=R or"None"
if S and table.find(B.Modes,S)then
B.Mode=S end
J()
f:SafeCallback(B.ChangedCallback,B.Value)
f:SafeCallback(B.Changed,B.Value)
f:UpdateKeybindFrame()end
function B:OnClick(Q)
B.Clicked=Q end
function B:OnChanged(Q)
B.Changed=Q end
function B._began(Q,R)
if G then
if Q=="MB1"then
local S,T,U=R.Position,E.AbsolutePosition,E.AbsoluteSize
if S.X<T.X or S.Y<T.Y or S.X>T.X+U.X or S.Y>T.Y+U.Y then
y:ClosePopup()end elseif Q=="Escape"then
y:ClosePopup()else
L(false)
B:SetValue{Q=="Backspace"and"None"or Q,B.Mode}end
return end
if at:GetFocusedTextBox()then
return end
if B.Mode=="Toggle"then
P(not B:GetState())elseif B.Mode=="Hold"then
H=true
P(true)end end
function B._ended()
if not H then
return end
H=false
P(false)end
function B._listening()
return G end
if not j then
j=true
f:GiveSignal(at.InputBegan:Connect(function(Q)
local R=l(Q)
if not R then
return end
for S,T in ipairs(table.clone(i))do
if T.Value==R or T._listening()then
task.spawn(T._began,R,Q)end end end))
f:GiveSignal(at.InputEnded:Connect(function(Q)
local R=l(Q)
if not R then
return end
for S,T in ipairs(table.clone(i))do
if T.Value==R then
task.spawn(T._ended)end end end))end
z:Mount(function()
O(u())end)
if v and B.SyncToggleState then
v._synced=true end
table.insert(i,B)
f:UpdateKeybindFrame()
if w then
f.Options[w]=B end
return B end end
local b6
do
local i=232
local j=i-24
local k=143
local l=16
function b6()
local m={}
for n=0,6 do
table.insert(m,ColorSequenceKeypoint.new(n/6,Color3.fromHSV(n/6,1,1)))end
return ColorSequence.new(m)end
local function m(n)
local o=bV(n,14,4,6)
o.Size,o.Position=UDim2.fromOffset(8,14),UDim2.fromScale(0,.5)
return o end
local function n(o,p,q,r,s)
local t=a("UIScale",{Scale=1},p)
bw(o,function(u,v)
h(t,g.Enter,{Scale=1.2})
return q()end,r,function()
h(t,g.Leave,{Scale=1})end,s)end
bn.ColorPicker=function(o,p,q,r,s)
s=s or{}
local t=o.W
local u=o:Control{Type="ColorPicker",Value=s.Default or Color3.new(1,1,1),Transparency=s.Transparency,Title=s.Title or(q and q.Text)or tostring(r),Callback=s.Callback,Changed=nil}
local v,w,x=u.Value:ToHSV()
local y,z,A
o:Mount(function()
y=a("TextButton",{Name="ColorOrb",Text="",AutoButtonColor=false,BackgroundTransparency=1,Size=UDim2.fromOffset(22,22),LayoutOrder=600,ZIndex=4},p())
z=a("Frame",{AnchorPoint=Vector2.new(.5,.5),Position=UDim2.fromScale(.5,.5),Size=UDim2.fromOffset(18,18),BackgroundColor3=u.Value,BorderSizePixel=0,ZIndex=4},y)
ab(z,6)
d(a("UIStroke",{Thickness=1.5,Transparency=.35},z),{Color="Rim"})
a("UIGradient",{Rotation=90,Color=ColorSequence.new(Color3.new(1,1,1),Color3.fromRGB(214,214,222))},z)
local B=a("UIScale",{Scale=1},z)
y.MouseEnter:Connect(function()
h(B,g.Enter,{Scale=1.12})end)
y.MouseLeave:Connect(function()
h(B,g.Leave,{Scale=1})end)
z.BackgroundTransparency=u.Transparency or 0
y.MouseButton1Click:Connect(function()
A()end)end)
local B
local function C()
if not z then
return end
z.BackgroundColor3=u.Value
z.BackgroundTransparency=u.Transparency or 0
if not B then
return end
B.Field.BackgroundColor3=Color3.fromHSV(v,1,1)
B.Cursor.BackgroundColor3=u.Value
B.Cursor.Position=UDim2.fromScale(w,1-x)
B.HueThumb.Position=UDim2.new(v,7-14*v,.5,0)
B.Preview.BackgroundColor3=u.Value
if B.AlphaThumb then
B.AlphaThumb.Position=UDim2.new(u.Transparency or 0,7-14*(u.Transparency or 0),.5,0)
B.AlphaGradient.Color=ColorSequence.new(u.Value)end
if not B.Hex:IsFocused()then
B.Hex.Text="#"..u.Value:ToHex():upper()end end
local function D()
u.Value=Color3.fromHSV(v,w,x)
C()
f:SafeCallback(u.Callback,u.Value)
f:SafeCallback(u.Changed,u.Value)end
function A()
o.Host:Build()
local E=u.Transparency~=nil
local F=12+18+8+k+12+l+(E and l+8 or 0)+12+30+12
local G=a("Frame",{Name="ColorPanel",Size=UDim2.fromOffset(i,0),ClipsDescendants=true},nil)
bA(G,12,30)
t:PlacePopup(G,y,8,F)
d(ae(G,{Text=u.Title,TextSize=12,Position=UDim2.fromOffset(12,12),Size=UDim2.new(1,-42,0,18),ZIndex=2}),{TextColor3="TextPrimary"})
c3(G,t)
local H=38
local I=a("Frame",{Position=UDim2.fromOffset(12,H),Size=UDim2.fromOffset(j,k),BorderSizePixel=0,ZIndex=2},G)
ab(I,8)
local J=a("Frame",{Size=UDim2.fromScale(1,1),BackgroundColor3=Color3.new(1,1,1),BorderSizePixel=0,ZIndex=3},I)
ab(J,8)
a("UIGradient",{Transparency=NumberSequence.new(0,1)},J)
local K=a("Frame",{Size=UDim2.fromScale(1,1),BackgroundColor3=Color3.new(0,0,0),BorderSizePixel=0,ZIndex=4},I)
ab(K,8)
a("UIGradient",{Rotation=90,Transparency=NumberSequence.new(1,0)},K)
b.Cells(I,16,11,5,8)
local L=a("Frame",{AnchorPoint=Vector2.new(.5,.5),Size=UDim2.fromOffset(20,20),BorderSizePixel=0,ZIndex=6},I)
ab(L,7)
a("UIStroke",{Color=Color3.new(1,1,1),Thickness=3},L)
H+=k+12
local M=a("Frame",{Position=UDim2.fromOffset(12,H),Size=UDim2.fromOffset(j,l),BackgroundColor3=Color3.new(1,1,1),BorderSizePixel=0,ZIndex=2},G)
ab(M,7)
a("UIGradient",{Color=b6()},M)
b.Cells(M,26,2,3,7)
local N=m(M)
H+=l+8
local O,P
if E then
local Q=a("Frame",{Position=UDim2.fromOffset(12,H),Size=UDim2.fromOffset(j,l),ZIndex=2},G)
aW(Q,7)
local R=a("Frame",{Size=UDim2.fromScale(1,1),BackgroundColor3=Color3.new(1,1,1),BorderSizePixel=0,ZIndex=3},Q)
ab(R,7)
P=a("UIGradient",{Color=ColorSequence.new(u.Value),Transparency=NumberSequence.new(0,1)},R)
b.Cells(R,26,2,4,7)
O=m(Q)
n(Q,O,function()
return u.Transparency end,function(S)
u.Transparency=S
D()end,7)
H+=l+8 end
H+=4
local Q=a("Frame",{Position=UDim2.fromOffset(12,H+2),Size=UDim2.fromOffset(26,26),BackgroundColor3=u.Value,BorderSizePixel=0,ZIndex=2},G)
ab(Q,8)
d(a("UIStroke",{Transparency=.4},Q),{Color="Rim"})
local R=a("Frame",{Position=UDim2.fromOffset(46,H),Size=UDim2.fromOffset(j-34,30),ZIndex=2},G)
aW(R,8)
local S=d(a("TextBox",{BackgroundTransparency=1,Position=UDim2.fromOffset(10,0),Size=UDim2.new(1,-20,1,0),FontFace=bq,TextSize=13,TextXAlignment=Enum.TextXAlignment.Left,ClearTextOnFocus=false,ZIndex=3},R),{TextColor3="TextPrimary"})
S.FocusLost:Connect(function()
local T,U=pcall(Color3.fromHex,(S.Text:gsub("#","")))
if T and U then
v,w,x=U:ToHSV()
D()else
C()end end)
B={Field=I,Cursor=L,HueThumb=N,Preview=Q,AlphaThumb=O,AlphaGradient=P,Hex=S}
n(I,L,function()
return w,1-x end,function(T,U)
w,x=T,1-U
D()end)
n(M,N,function()
return v end,function(T)
v=T
D()end,7)
C()
local T=g.Pour(t,G,y,i,F,true)
t:OpenPopup(T.Shell,function()
B=nil
T.Close()end)end
u.Open=A
function u:SetValueRGB(E,F)
v,w,x=E:ToHSV()
if F~=nil then
u.Transparency=F end
D()end
function u:SetValue(E,F)
v,w,x=E[1],E[2],E[3]
if F~=nil then
u.Transparency=F end
D()end
function u:OnChanged(E)
u.Changed=E end
if r then
f.Options[r]=u end
return u end end
local aA,a8,aP,aK
do
local i=aC*bE+26
local j=4
local k=1.2
local l={success={"check","Accent"},warning={"triangle-alert","Warning"},error={"circle-x","Danger"},info={"info","Accent"}}
aP,aK={},{}
local function m()
if aA and aA.Parent then
return aA end
local n=f.ScreenGui
if not n then
if a8 and a8.Parent then
n=a8 else
n=a("ScreenGui",{Name="FishyUINotifications",ResetOnSpawn=false,IgnoreGuiInset=true,DisplayOrder=1001},nil)
bR(n)
a8=n end end
aA=a("Frame",{Name="Notifications",BackgroundTransparency=1,ZIndex=300},n)
a("UIListLayout",{Padding=UDim.new(0,8),SortOrder=Enum.SortOrder.LayoutOrder},aA)
return aA end
local function n()
local o=f.IsMobile and f.Window and f.Window._W
if not(o and o.Shape=="side"and o.Holder.Visible and not o.Customizing)then
return nil end
local p,q=o.Holder.AbsolutePosition.X+o.Holder.AbsoluteSize.X,o.Holder.AbsolutePosition.Y-f.ScreenGui.AbsolutePosition.Y
return p>i+120 and p<f.ScreenGui.AbsolutePosition.X+aH().X+40 and q<aH().Y/2 and o or nil end
local function o()
local p=f.IsMobile and f.Window and f.Window._W
if p and p.Shape=="side"and p.Holder.Visible and not p.Customizing then
return 1 end
return p and p.Shape=="up"and p.Holder.Visible and 2 or j end
local function p(q)
local r=n()
if r then
local s=r.Holder.AbsolutePosition-f.ScreenGui.AbsolutePosition
q.AnchorPoint,q.Size=Vector2.new(1,0),UDim2.new(0,i,1,-8)
q.Position=UDim2.fromOffset(s.X+r.Holder.AbsoluteSize.X-e.HeaderReserve*r.Scale.Scale-4,s.Y+5)
q.UIListLayout.VerticalAlignment=Enum.VerticalAlignment.Top
return.5,true end
local s=if f.NotifySide=="Left"then 0 else 1
local t=not f.IsMobile
if not t then
s=.5 end
local u=f.Window and f.Window._W
local v=if t and u and u.PillBeside(s==0 and ax or aI,330)then 60 else 16
q.AnchorPoint=Vector2.new(s,t and 1 or 0)
q.Size=UDim2.new(0,i,1,t and-32 or-(a9:GetGuiInset().Y+20))
q.Position=UDim2.new(s,v*(1-2*s),t and 1 or 0,t and-16 or a9:GetGuiInset().Y+4)
q.UIListLayout.VerticalAlignment=t and Enum.VerticalAlignment.Bottom or Enum.VerticalAlignment.Top
return s end
local function q()
local r=aP[1]
for s,t in ipairs(aP)do
if t._lifetime<=60 then
r=t
break end end
if r and r._hurry then
r._hurry()end end
local r=0
local function s(t,u,v,w)
local x=m()
local y,z=p(x)
local A=y==.5 and UDim2.fromOffset(0,-160)or UDim2.fromOffset((y*2-1)*(i+40),0)
local B=l[tostring(u.Type):lower()]
local C=if B and B[2]~="Accent"then c[B[2]]else aV()
r+=1
local D=a("Frame",{Name="Toast",BackgroundTransparency=1,Size=UDim2.new(1,0,0,0),LayoutOrder=r},x)
local E=a("TextButton",{Text="",AutoButtonColor=false,Size=UDim2.new(1,0,0,0),AutomaticSize=Enum.AutomaticSize.Y,Position=A,BackgroundColor3=Color3.new(1,1,1),BorderSizePixel=0,ZIndex=2},D)
ab(E,14)
a("UIGradient",{Rotation=90,Color=bz()},E)
a("UIStroke",{ApplyStrokeMode=Enum.ApplyStrokeMode.Border,Color=c.Rim,Transparency=bf()},E)
bx(E,14,.8,3)
local F=aD(E,u.Icon,nil,19,5)or aD(E,B and B[1],not B and tostring((u.Title or"")~=""and u.Title or u.Description)or nil,19,5)or aD(E,"bell",nil,19,5)
if F then
local G=a("Frame",{Name="Plate",Position=UDim2.fromOffset(z and 8 or 13,z and 6 or 13),Size=UDim2.fromOffset(z and 28 or 36,z and 28 or 36),BackgroundColor3=C,BackgroundTransparency=.82,BorderSizePixel=0,ZIndex=4},E)
ab(G,z and 8 or 10)
F.Position,F.ImageColor3,F.Parent=UDim2.fromScale(.5,.5),C,G end
local G=a("Frame",{Name="Body",BackgroundTransparency=1,Size=UDim2.new(1,0,0,0),AutomaticSize=Enum.AutomaticSize.Y,ZIndex=3},E)
local H=a("UIPadding",{PaddingLeft=UDim.new(0,if not F then 14 elseif z then 46 else 60),PaddingRight=UDim.new(0,14)},G)
a("UIListLayout",{Padding=UDim.new(0,1),SortOrder=Enum.SortOrder.LayoutOrder},G)
local I,J
local function K()
local L,M=u.Title and u.Title~="",u.Description and u.Description~=""
H.PaddingTop=UDim.new(0,if z then(L and 4 or 12)elseif L then 13 else 22)
H.PaddingBottom=UDim.new(0,if z then(L and 11 or 18)elseif L then 22 else 32)
if L then
I=I or ae(G,{TextSize=z and 13 or 14,TextColor3=c.TextPrimary,LayoutOrder=1,ZIndex=3})
I.Text,I.Size=tostring(u.Title),UDim2.new(1,0,0,if M then(z and 16 or 18)elseif z then 32 else 36)end
if M then
J=J or ae(G,{FontFace=ah,TextSize=z and 12 or 13,RichText=true,TextColor3=c.TextSecondary,TextWrapped=true,TextTruncate=Enum.TextTruncate.None,TextYAlignment=Enum.TextYAlignment.Top,Size=UDim2.new(1,0,0,0),AutomaticSize=Enum.AutomaticSize.Y,LayoutOrder=2,ZIndex=3})
J.Text=tostring(u.Description)end
if I then
I.Visible=L end
if J then
J.Visible=M end end
K()
local L,M=cw(E,C,4)
L.AnchorPoint,L.Position=Vector2.new(0,1),UDim2.new(0,13,1,z and-4 or-9)
local N=false
local O,P=os.clock(),false
local Q,R,S=aC,math.clamp(v/aC,0,86400),nil
table.insert(aP,w)
local T,U=tonumber(u.Steps),nil
w._lifetime=T and math.huge or v
local function V()
if not N then
h(D,g.Move,{Size=UDim2.new(1,0,0,E.AbsoluteSize.Y)})end end
w._changed=function()
if N then
return end
K()
task.defer(V)
if T then
local W=math.clamp((tonumber(u.Step)or 0)/math.max(1,T),0,1)
M(math.floor(aC*W+.5))
if W==1 and not w._done then
w._done=true
S=task.delay(math.min(v,4),function()
w:Destroy()end)end end end
function w:Destroy()
if N then
return end
N=true
local W=table.find(aP,w)
if W then
table.remove(aP,W)end
if S then
pcall(task.cancel,S)end
h(E,g.Leave,{Position=A})
task.delay(g.Exit.Time,function()
h(D,g.Move,{Size=UDim2.new(1,0,0,0)})
local X=table.remove(aK,1)
if X then
X()end
if#aK>0 then
q()end
task.delay(g.Move.Time,function()
D:Destroy()end)end)end
task.defer(function()
if N then
return end
V()
U=h(E,g.Move,{Position=UDim2.new()})
local function W()
if T then
return end
S=task.delay(R,function()
Q-=1
M(math.max(0,Q))
if Q<=0 then
S=nil
w:Destroy()else
W()end end)end
if T then
w._changed()elseif not P then
W()end
E.MouseEnter:Connect(function()
P=true
if S and not T then
pcall(task.cancel,S)end end)
E.MouseLeave:Connect(function()
if P and not N then
W()end
P=false end)
w._hurry=function()
if N or P or T then
return end
if S then
pcall(task.cancel,S)end
R=math.min(R,math.max(.05,k-(os.clock()-O))/Q)
W()end
if#aK>0 then
q()end end)
E.InputBegan:Connect(function(W)
if not aw(W)or N then
return end
local X,Y=W.Position,Vector2.new(math.sign(A.X.Offset),math.sign(A.Y.Offset))
local Z,_=0,false
aB(W,function(am)
if N then
return end
local a_=am-X
_=_ or Vector2.new(a_.X,a_.Y).Magnitude>e.TapSlop
if not _ then
return end
Z=a_.X*Y.X+a_.Y*Y.Y
if Z<0 then
Z=Z/(1-Z/24)end
if U then
U:Cancel()end
E.Position=UDim2.fromOffset(math.floor(Z*Y.X+.5),math.floor(Z*Y.Y+.5))end,function(am,a_)
if N or a_ and not _ then
return end
if not _ or not a_ and(Z>90 or Z>8 and am:Dot(Y)>500)then
return w:Destroy()end
U=h(E,g.Move,{Position=UDim2.new()})end)end)end
function f:Notify(t,u)
if typeof(t)~="table"then
t={Title="",Description=tostring(t),Time=u}end
local v=tonumber(t.Time or u)or 4
self:Log(t.Title~=nil and t.Title~=""and t.Title or t.Description)
t=table.clone(t)
local w={}
local function x(y,z)
t[y]=z
if w._changed then
w._changed()end end
function w:ChangeTitle(y)
x("Title",y)end
function w:ChangeDescription(y)
x("Description",y)end
function w:ChangeStep(y)
x("Step",y)end
if#aP<o()and#aK==0 then
s(self,t,v,w)
return w end
local function y()
s(self,t,v,w)end
table.insert(aK,y)
function w:Destroy()
local z=table.find(aK,y)
if z then
table.remove(aK,z)end end
q()
return w end
function f:SetNotifySide(t)
self.NotifySide=t
if aA and aA.Parent then
p(aA)end end end
local bH,b7,am=420,16,14
local a_=24
local cz,b8
do
local i,j=Color3.new(1,1,1),Color3.new()
local k,l,m=.88,.85,(a_-1)/a_
local function n(o,p)
if o>=m then
return Color3.new(1-p,1-p,1-p)end
local q=math.clamp(o/m,0,.9999)
if p<.5 then
return Color3.fromHSV(q,1-k*(1-2*p),1)end
return Color3.fromHSV(q,1,1-l*(2*p-1))end
local function o(p)
local q,r,s=p:ToHSV()
if r<.06 then
return m+.5/a_,1-s end
local t=if s>.97 then(1-(1-r)/k)/2 else.5+(1-s)/l/2
return q*m,math.clamp(t,0,1)end
function b8(p,q,r,s,t,u,v,w,x)
local y=s/a_
local z=a("Frame",{Name="ColorField",Position=UDim2.fromOffset(q,r),Size=UDim2.fromOffset(s,math.floor(y*t+.5)),BackgroundColor3=i,BorderSizePixel=0,ZIndex=u},p)
a("UIGradient",{Color=b6()},z)
local function A(B,C,D,E,F,G,H)
local I=a("Frame",{Name=B,BackgroundColor3=C,Position=D,Size=E,BorderSizePixel=0,ZIndex=F},z)
a("UIGradient",{Rotation=90,Transparency=G,Color=H},I)
return I end
A("Tint",i,UDim2.new(),UDim2.fromScale(1,.5),u+1,NumberSequence.new(1-k,1),bN)
A("Shade",j,UDim2.fromScale(0,.5),UDim2.fromScale(1,.5),u+1,NumberSequence.new(1,1-l),bN)
A("Greys",i,UDim2.fromScale(m,0),UDim2.fromScale(1-m,1),u+2,NumberSequence.new(0),ColorSequence.new(i,j))
b.Cells(z,a_,t,u+3)
z.Active=true
bw(z,function(B,C)
return v(n(B,C),B,C)end,function(B,C)
w(n(B,C),B,C)end,x)
return z end
local p={Switch="Toggles",Checkbox="Toggles",Tube="Sliders",Field="Fields",Segments="Fields",Keycap="Fields",SidePlate="Sidebar",Indicator="Tabs",Lens="Tabs",LightLeak="Accent",Bead="Accent",Icon="Icons",Title="Titles",Label="Text",Value="Titles",Brand="Small",Footer="Small",Button="Buttons",Knob="Knobs"}
local function q(r)
local s=r.Name
if s=="Button"and r.Parent.Name~="Buttons"then
return nil end
if s=="Knob"and r.Parent.Name~="Switch"and r.Parent.Name~="Tube"then
return nil end
if s:sub(1,9)=="Groupbox_"or s=="Tabbox"then
return"Cards"end
return p[s]end
local function r(s,t)
for u,v in ipairs(s:GetChildren())do
if v:IsA"GuiObject"and v.Visible then
local w=q(v)
if w then
t(v,w)end
r(v,t)end end end
local function s(t,u)
local v,w=t.AbsolutePosition,t.AbsoluteSize
return u.X>=v.X and u.Y>=v.Y and u.X<=v.X+w.X and u.Y<=v.Y+w.Y end
local function t(u,v)
local w,x=u.AbsolutePosition,u.AbsoluteSize
local y,z,A,B=w.X,w.Y,w.X+x.X,w.Y+x.Y
local C=u.Parent
while C do
if C.ClipsDescendants then
local D,E=C.AbsolutePosition,C.AbsoluteSize
y,z=math.max(y,D.X),math.max(z,D.Y)
A,B=math.min(A,D.X+E.X),math.min(B,D.Y+E.Y)end
if C==v then
break end
C=C.Parent end
return y,z,A,B end
local function u(v)
local function w(x)
return{{color=x,position=0}}end
local function x(y,z)
return{{color=y,position=0},{color=z,position=1}}end
if v=="Window"then
local y=bI().Keypoints
return x(y[1].Value,y[#y].Value)elseif v=="Popups"then
return x(c.PaneTop,c.PaneBottom)elseif v=="Accent"or v=="Toggles"or v=="Sliders"then
local y=aM().Keypoints
return x(y[1].Value,y[#y].Value)end
return w(c[({Sidebar="Deep",Cards="Deep",Buttons="LensTint",Fields="Field",Tabs="LensTint",Titles="TextPrimary",Text="TextSecondary",Small="TextMuted",Icons="Glyph",Knobs="Knob",Borders="Rim",Edge="EdgeMid",Shadow="Shadow"})[v]])end
local v={[0]="Right",[45]="Down right",[90]="Down",[135]="Down left",[180]="Left",[225]="Up left",[270]="Up",[315]="Up right"}
local w={{Name="Paint",Icon="palette"},{Name="Glass",Icon="sparkles"},{Name="Shape",Icon="hexagon"},{Name="Fonts"},{Name="Looks",Icon="user"}}
local function x()
local y,z=c.PaneMid:Lerp(c.Deep,c.CardFill),c.Accent
for A=1,20 do
if b.Contrast(z,y)>=4 then
break end
z=z:Lerp(c.TextPrimary,.12)end
return z end
function b.Hairline(y)
return d(a("UIStroke",{Transparency=.72,ApplyStrokeMode=Enum.ApplyStrokeMode.Border},y),{Color="Glyph"})end
function b.RingColor(y)
return b.Luminance(y)>.8 and Color3.fromRGB(52,52,60)or i end
local function y(z,A,B,C,D)
local E=a7(A,"")
if not E then
return nil end
return d(a("ImageLabel",{Name="Glyph",AnchorPoint=Vector2.new(.5,.5),BackgroundTransparency=1,Image=aJ(),ImageRectOffset=E,ImageRectSize=Vector2.new(ar,ar),Size=UDim2.fromOffset(B,B),ZIndex=C},z),{ImageColor3=D})end
function cz(z)
local A,B,C,D=z.ScreenGui,z.Holder,z.Scale,z.Window
local E,F=1,"Window"
function z.OpenCustomize(G,H)
if z.Customizing then
if G then
z.Customizing.Show(G,H)end
return end
if not B.Visible or f.Unloaded then
return end
z:ClosePopup()
z:HideTooltip()
local I=z.CustomizeHome or B.Position
z.CustomizeHome=I
local J={}
local K,L,M,N,O,P
local Q
local R=false
local S={}
local T,U
local function V(W)
local X,Y=b.Resolve(b.Current)
b.Painted=Y
for Z,_ in pairs(X)do
c[Z]=_ end
bb(true,false,W)
if L then
L()end end
local W
local function X()
if N then
return end
N=aQ.Heartbeat:Connect(function()
N:Disconnect()
N=nil
if R then
return end
W=W or ci(D)
V(W())end)end
local function Y(Z)
if Z and Z==P and O then
return end
P=Z
table.insert(J,b.Copy(b.Current))
if#J>40 then
table.remove(J,1)end end
local function Z()
if N then
N:Disconnect()
N=nil end
if bC()then
ac.Apply()end
W=nil
V()
local _=J[#J]
if _ and b.Encode(_)==b.Encode(b.Current)then
table.remove(J)
P=nil
return end
b.Current.mine,b.Current.name=true,nil
f.Theme=b.DEFAULT_NAME
bO()
f:UpdateKeybindFrame()
O={}
local cA=O
task.delay(.5,function()
if O~=cA then
return end
O=nil
b.Save()end)end
local function _(cA)
P=nil
f:_showLook(cA,.3)
if L then
L(true)end
b.Save()end
local cA=a("Frame",{Name="Customize",AnchorPoint=Vector2.new(.5,.5),BackgroundTransparency=1,ZIndex=1},A)
local cB=a("UIScale",{Scale=1},cA)
a4(cA,22,"ShadowTransparency",0)
local c8=a("Frame",{Name="Body",Size=UDim2.fromScale(1,1),Active=true,ClipsDescendants=true,ZIndex=1},cA)
local c9=bS(c8,f.CornerRadius,50,true)
local da=a("Frame",{Name="Sheen",Size=UDim2.new(1,0,.55,0),BackgroundColor3=i,BorderSizePixel=0,ZIndex=2},c8)
local db=ab(da,f.CornerRadius)
d(a("UIGradient",{Rotation=90},da),{Transparency=cc})
local dc=setmetatable({Scale=cB,Holder=cA,PinControl=false},{__index=z})
function dc:ShowTooltip()end
function dc:HideTooltip()end
local function dd(de,df,dg,dh,di,dj,dk,dl)
dl=dl or{}
return d(ae(de,{Text=df,TextSize=dg,FontFace=dl.Bold and a0 or ah,TextXAlignment=dl.Align or Enum.TextXAlignment.Left,Position=UDim2.fromOffset(dh,di),Size=UDim2.fromOffset(dj,dl.Height or 18),ZIndex=dl.Z or 8},true),{TextColor3=dk})end
local function de(df,dg,dh,di,dj,dk,dl,dm,dn)
dn=dn or{}
local dp=dn.Medium and"Medium"or"Bold"
local dq=d(a("TextButton",{Name="Link",Text=dg,TextSize=dh,AutoButtonColor=false,BackgroundTransparency=1,TextXAlignment=dn.Align or Enum.TextXAlignment.Left,TextTransparency=.08,Position=UDim2.fromOffset(di,dj),Size=UDim2.fromOffset(dk,dn.Height or 28),ZIndex=9},df),{TextColor3=dl,FontFace=function()
return ai[dp]end})
dq.MouseEnter:Connect(function()
h(dq,g.Hover,{TextTransparency=0})end)
dq.MouseLeave:Connect(function()
h(dq,g.Leave,{TextTransparency=.08})end)
dq.MouseButton1Click:Connect(function()
ad"Press"
dm()end)
return dq end
local function df(dg,dh,di,dj,dk,dl,dm)
local dn=d(a("TextButton",{Name=dh,Text="",AutoButtonColor=false,BorderSizePixel=0,Position=UDim2.fromOffset(di,dj),Size=UDim2.fromOffset(dk,dl),ZIndex=8},dg),{BackgroundColor3=function()
return b.Button.Color{}end,BackgroundTransparency=function()
return b.Button.Clear{}end})
ac.Corner(dn,10,"ButtonCorner",9)
d(a("UIGradient",{},dn),aG("Buttons",90))
local dp=d(ac.Border(dn,b.Button.Rim{}),{Color="Rim"})
dn.MouseEnter:Connect(function()
h(dn,g.Hover,{BackgroundTransparency=b.Button.Clear{}-.08})
h(dp,g.Hover,{Transparency=.5})
ad"Hover"end)
dn.MouseLeave:Connect(function()
h(dn,g.Leave,{BackgroundTransparency=b.Button.Clear{}})
h(dp,g.Leave,{Transparency=b.Button.Rim{}})end)
dn.MouseButton1Click:Connect(function()
ad"Press"
dm()end)
return dn end
local function dg(dh,di,dj)
local dk=a("Frame",{Name="Card",Position=UDim2.fromOffset(am,di),Size=UDim2.new(1,-am*2,0,dj),ZIndex=3},dh)
bB(dk,e.CardRadius)
return dk end
local function dh(di,dj,dk,dl)
dk,dl=dk or 14,dl or 12
local dm=d(a("Frame",{Name="Mark",AnchorPoint=Vector2.new(0,.5),Position=UDim2.fromOffset(dk,dl+11),Size=UDim2.fromOffset(4,13),BorderSizePixel=0,ZIndex=8},di),{BackgroundColor3="Accent"})
ab(dm,2)
return dd(di,dj,15,dk+12,dl,150,"TextPrimary",{Bold=true,Height=22})end
local di=a("Frame",{Name="Head",BackgroundTransparency=1,Size=UDim2.new(1,0,0,0),ZIndex=5},c8)
local dj=a("Frame",{Name="Foot",BackgroundTransparency=1,AnchorPoint=Vector2.new(0,1),Position=UDim2.fromScale(0,1),Size=UDim2.new(1,0,0,56),ZIndex=5},c8)
local dk
local dl=a("TextButton",{Name="PaintCover",Text="",AutoButtonColor=false,BackgroundTransparency=1,Size=UDim2.fromScale(1,1),Visible=false,ZIndex=4},z.Overlay)
local dm=a("Frame",{Name="PaintRing",BackgroundTransparency=1,Visible=false,ZIndex=6},z.Overlay)
local dn=ab(dm,12)
local dp=d(a("UIStroke",{Thickness=2,Transparency=1},dm),{Color="TextPrimary"})
local dq,dr=false,0
local function ds()
dq=false
dr+=1
local dt=dr
h(dp,g.Exit,{Transparency=1})
task.delay(g.Exit.Time,function()
if dt==dr then
dm.Visible=false end end)end
local function dt(du)
Q=du
if not du or M~=1 then
return ds()end
local dv=du==B
local dw,dx,dy=4,Vector2.zero,B.AbsoluteSize/C.Scale
if not dv then
local dz,dA,dB,dC=t(du,z.Main)
if dB<=dz or dC<=dA then
return ds()end
dw=math.min(dB-dz,dC-dA)>60*C.Scale and 2 or 5
dx,dy=z:ToLocal(Vector2.new(dz,dA)),Vector2.new(dB-dz,dC-dA)/C.Scale end
local dz={Position=UDim2.fromOffset(dx.X-dw,dx.Y-dw),Size=UDim2.fromOffset(dy.X+dw*2,dy.Y+dw*2)}
local dA=du:FindFirstChildOfClass"UICorner"
dn.CornerRadius=UDim.new(0,(dv and f.CornerRadius or dA and dA.CornerRadius.Offset or 6)+dw)
if dq then
return h(dm,g.Move,dz)end
dq=true
dr+=1
dm.Position,dm.Size,dm.Visible=dz.Position,dz.Size,true
h(dp,g.Hover,{Transparency=0})end
local function du(dv)
if dv=="Window"or dv=="Edge"or dv=="Shadow"or dv=="Borders"then
return B end
local dw,dx
r(z.Main,function(dy,dz)
if dz~=dv or math.min(dy.AbsoluteSize.X,dy.AbsoluteSize.Y)<3*C.Scale then
return end
local dA,dB,dC,dD=t(dy,z.Main)
local dE=math.max(0,dC-dA)*math.max(0,dD-dB)
if dE>0 and(not dw or dE>dx)then
dw,dx=dy,dE end end)
return dw end
local dv={}
local function dw(dx,dy,dz,dA)
local dB
bw(dx,function(dC,dD)
dB=K
dB.ScrollingEnabled=false
return dy(dC,dD)end,dz,function()
dB.ScrollingEnabled=true
dA()end)end
local function dx(dy,dz,dA,dB,dC,dD,dE,dF)
local dG=a("Frame",{Name="Segments",Position=UDim2.fromOffset(dz,dA),Size=UDim2.fromOffset(dB,dC),ZIndex=4},dy)
aW(dG,8)
local dH=(dB-6)/#dD
local dI=a("Frame",{Name="Choice",BackgroundTransparency=1,Position=UDim2.fromOffset(3,3),Size=UDim2.fromOffset(dH,dC-6),ZIndex=5},dG)
aX(dI,6,5,false,true)
local dJ,dK={},1
for dL,dM in ipairs(dD)do
local dN=a("TextButton",{Name="Segment",Text="",AutoButtonColor=false,BackgroundTransparency=1,Position=UDim2.fromOffset(3+(dL-1)*dH,0),Size=UDim2.new(0,dH,1,0),ZIndex=8},dG)
dJ[dL]=dd(dN,dM,12,0,0,dH,function()
return dK==dL and c.TextPrimary or c.TextMuted end,{Align=Enum.TextXAlignment.Center,Height=dC})
if dE then
d(dJ[dL],{FontFace=function()
return dE(dL)end})end
dN.MouseButton1Click:Connect(function()
ad"Tab"
dF(dL)end)end
return dG,function(dL,dM)
dI.Visible=dL~=nil
dK=dL
for dN,dO in ipairs(dJ)do
dO.TextColor3=dK==dN and c.TextPrimary or c.TextMuted end
if not dL then
return end
local dN={Position=UDim2.fromOffset(3+(dL-1)*dH,3)}
if dM then
dI.Position=dN.Position else
h(dI,g.Move,dN)end end end
dv[1]=function(dy,dz)
local dA=dk.width-am*2
local dB=dA-28
local dC=dz<330
local dD=dC and 34 or 42
local dE=dD+(dC and 30 or 38)
local dF=dB/a_
local dG,dH,dI=dC and 38 or 46,dC and 8 or 12,dC and 28 or 36
local dJ=dG+dH+dI+(dC and 30 or 36)
local dK=math.clamp(math.floor((dz-dE-8-dJ)/dF),4,14)
local dL=dg(dy,0,math.floor(dJ+dK*dF+.5))
dL.Active=true
local dM=dh(dL,"")
local dN={}
local dO=1
local dP=b.PartNamed[F]
local dQ=ao()
local function dR()
local dS=b.Current.paint[dP.Key]
return dS and dS.stops or u(dP.Key),dS end
local function dS()
local dT,dU=dR()
if not dU then
dU={stops=dT,angle=dP.Key=="Window"and 90 or(dP.Key=="Accent"or dP.Key=="Toggles"or dP.Key=="Sliders")and 0 or 90}
b.Current.paint[dP.Key]=dU end
return dU.stops,dU end
local function dT(dU)
local dV=#dR()
if dU==(dV>1)then
return end
Y()
local dW,dX=dS()
if dU then
local dY=dX.stops[1].color
local dZ,d_,d0=dY:ToHSV()
dX.stops=dN[dP.Key]or{{color=dY,position=0},{color=d_<.06 and dY:Lerp(d0>.5 and j or i,.4)or Color3.fromHSV((dZ+.11)%1,d_,d0),position=1}}
dX.stops[1].color=dY else
dN[dP.Key]=dX.stops
dX.stops={{color=dX.stops[dO].color,position=0}}end
dO=1
Z()end
local dU,dV=dx(dL,14+dB-142,9,142,28,{"Solid","Gradient"},nil,function(dU)
dT(dU==2)end)
local dW
local dX,dY={},{}
local dZ
local function d_(d0,d1,d2)
local d3=dS()
d3[dO].color=d0
dZ={d1,d2}
X()end
dW=b8(dL,14,dG,dB,dK,4,function(d0,d1,d2)
Y()
local d3=dW.AbsoluteSize
for d4,d5 in ipairs(dX)do
local d6,d7=(d5.Position.X.Scale-d1)*d3.X,(d5.Position.Y.Scale-d2)*d3.Y
if d4~=dO and d6*d6+d7*d7<(13*cB.Scale)^2 then
dO=d4
L()
return end end
ad"Press"
d_(d0,d1,d2)end,d_,function()
dZ=nil
Z()end)
local d0=dG+math.floor(dK*dF+.5)+dH
local d1=a("Frame",{Name="Ramp",Position=UDim2.fromOffset(14,d0+(dI-26)/2),Size=UDim2.fromOffset(dB-dI-14,26),BackgroundColor3=i,BorderSizePixel=0,Active=true,ZIndex=4},dL)
ab(d1,9)
local d2=a("UIGradient",{},d1)
b.Hairline(d1)
local d3=a("TextButton",{Name="Direction",Text="",AutoButtonColor=false,Position=UDim2.fromOffset(14+dB-dI,d0),Size=UDim2.fromOffset(dI,dI),BackgroundColor3=i,BorderSizePixel=0,ZIndex=4},dL)
ab(d3,11)
local d4=a("UIGradient",{},d3)
b.Hairline(d3)
local d5=a("Frame",{Name="Arrow",BackgroundTransparency=1,AnchorPoint=Vector2.new(.5,.5),Position=UDim2.fromScale(.5,.5),Size=UDim2.fromOffset(18,18),ZIndex=5},d3)
local d6={}
for d7,d8 in ipairs{{9,9,16,0},{13.6,6.2,8,45},{13.6,11.8,8,-45}}do
d6[d7]=a("Frame",{AnchorPoint=Vector2.new(.5,.5),Position=UDim2.new(d8[1]/18,0,d8[2]/18,0),Size=UDim2.fromOffset(d8[3],2),Rotation=d8[4],BorderSizePixel=0,ZIndex=6},d5)end
d3.MouseButton1Click:Connect(function()
Y()
local d7,d8=dS()
d8.angle=(math.floor(d8.angle/45+.5)*45+45)%360
ad"Tick"
Z()end)
bw(d1,function(d7)
local d8=dR()
if#d8<2 then
return false end
local d9,ea=1,math.huge
for eb,ec in ipairs(d8)do
if math.abs(ec.position-d7)<ea then
d9,ea=eb,math.abs(ec.position-d7)end end
Y()
dO=d9
L()
return ea*d1.AbsoluteSize.X<14 and d8[d9].position or nil end,function(d7)
local d8=dS()
local d9=d8[dO]
if math.abs(d9.position-d7)<.002 then
return end
d9.position=math.clamp(d7,0,1)
table.sort(d8,function(ea,eb)
return ea.position<eb.position end)
dO=table.find(d8,d9)
X()end,Z)
local d7,d8,d9,ea,eb,ec
local ed=d0+dI+(dC and 1 or 4)
d7=d(a("TextBox",{Name="Hex",BackgroundTransparency=1,ClearTextOnFocus=false,Text="",TextSize=13,TextXAlignment=Enum.TextXAlignment.Left,Position=UDim2.fromOffset(14,ed),Size=UDim2.fromOffset(74,26),ZIndex=9},dL),{TextColor3="TextPrimary",FontFace=function()
return ai.Bold end})
d7.FocusLost:Connect(function()
if R or not d7.Parent or M~=1 then
return end
local ee=d7.Text:gsub("[#%s]","")
if#ee==3 then
ee=ee:gsub("%x","%0%0")end
if#ee==6 and not ee:find"%X"then
Y()
dS()[dO].color=Color3.fromHex(ee)
Z()end
L()end)
d8=de(dL,"Add",13,98,ed,34,x,function()
local ee=#dR()
if ee>=b.MAX_STOPS then
return end
Y()
local ef=dS()
if ee==1 then
table.remove(J)
return dT(true)end
local eg,eh=.5,-1
for ei=1,#ef-1 do
local ej=ef[ei+1].position-ef[ei].position
if ej>eh then
eg,eh=(ef[ei+1].position+ef[ei].position)/2,ej end end
local ei={color=b.Sample(ef,eg),position=eg}
table.insert(ef,ei)
table.sort(ef,function(ej,ek)
return ej.position<ek.position end)
dO=table.find(ef,ei)
Z()end,{Height=26})
d9=de(dL,"Flip",13,140,ed,34,x,function()
Y()
local ee=dS()
for ef,eg in ipairs(ee)do
eg.position=1-eg.position end
table.sort(ee,function(ef,eg)
return ef.position<eg.position end)
dO=#ee-dO+1
Z()end,{Height=26})
ea=de(dL,"Remove",13,180,ed,56,x,function()
Y()
table.remove(dS(),dO)
dO=1
Z()end,{Height=26})
eb=de(dL,"Reset",13,dB-138,ed,44,"TextMuted",function()
Y()
b.Current.paint[dP.Key],dN[dP.Key]=nil,nil
dO=1
Z()end,{Height=26,Align=Enum.TextXAlignment.Right})
ec=dd(dL,"",12,dB-84,ed,98,"TextMuted",{Align=Enum.TextXAlignment.Right,Height=26})
local ee=dg(dy,dL.Size.Y.Offset+8,dE)
local ef=a("ScrollingFrame",{Name="Parts",BackgroundTransparency=1,BorderSizePixel=0,Size=UDim2.fromScale(1,1),CanvasSize=UDim2.fromOffset(#b.Parts*62+12,0),ScrollBarThickness=0,ScrollingDirection=Enum.ScrollingDirection.X,ZIndex=4},ee)
local eg=d(a("UIStroke",{Thickness=2.5,ApplyStrokeMode=Enum.ApplyStrokeMode.Border}),{Color="Accent"})
local eh,ei={},{}
local ej,ek
local function el(em,en)
dP,F,dO=b.PartNamed[em],em,1
dt(en or du(em))
L()
local eo=(dP.Index-1)*62
local ep,eq=ef.CanvasPosition.X,dA-80
if eo<ep or eo>ep+eq then
h(ef,g.Move,{CanvasPosition=Vector2.new(math.max(0,eo-eq/2),0)})end end
for em,en in ipairs(b.Parts)do
local eo=10+(em-1)*62
local ep=a("TextButton",{Name=en.Key,Text="",AutoButtonColor=false,BackgroundTransparency=1,Position=UDim2.fromOffset(eo,0),Size=UDim2.new(0,62,1,0),ZIndex=5},ef)
local eq=d(a("Frame",{Name="Dab",AnchorPoint=Vector2.new(.5,0),Position=UDim2.new(.5,0,0,dC and 7 or 10),Size=UDim2.fromOffset(dD,dD),BorderSizePixel=0,ZIndex=6},ep),{BackgroundColor3=function()
if en.Fill then
return i end
local eq=b.Painted[en.Key]
return eq and eq.Color or u(en.Key)[1].color end})
if en.Fill then
d(a("UIGradient",{},eq),{Color=function()
local er=b.Painted[en.Key]
return er and er.Sequence or b.Sequence(u(en.Key))end,Rotation=function()
local er=b.Painted[en.Key]
return er and er.Angle or 0 end})end
ab(eq,dD*.3)
local er=dd(ep,en.Name,11,0,(dC and 9 or 13)+dD,62,function()
return dP==en and c.TextPrimary or c.TextMuted end,{Align=Enum.TextXAlignment.Center,Height=16})
ep.MouseButton1Click:Connect(function()
ad"Press"
el(en.Key)end)
eh[en]={Dab=eq,Name=er,Line=b.Hairline(eq)}end
L=function()
local em,en=dR()
dO=math.clamp(dO,1,#em)
local eo=#em>1
local ep=dP.Fill==true
dQ(dM,"Text",dP.Name)
dQ(dU,"Visible",ep)
if ep and ej~=eo then
dV(eo and 2 or 1,ej==nil)
ej=eo end
local eq=b.Sequence(em)
d2.Color,d4.Color=eq,eq
local er=en and en.angle or 90
if not en and(dP.Key=="Accent"or dP.Key=="Toggles"or dP.Key=="Sliders")then
er=0 end
dQ(d4,"Rotation",er)
dQ(d5,"Rotation",er)
dQ(d3,"Visible",eo)
dQ(d1,"Size",UDim2.fromOffset(eo and dB-dI-14 or dB,26))
local es=b.Luminance(b.Sample(em,.5))>.45 and j or i
for et,eu in ipairs(d6)do
dQ(eu,"BackgroundColor3",es)end
for et=#dX,#em+1,-1 do
dX[et]:Destroy()
dY[et]:Destroy()
dX[et],dY[et],ei[et]=nil,nil,nil end
for et,eu in ipairs(em)do
if not dX[et]then
dX[et]=a("Frame",{Name="Knob",AnchorPoint=Vector2.new(.5,.5),BorderSizePixel=0,ZIndex=9},dW)
ab(dX[et],9)
a("UIStroke",{Thickness=3},dX[et])
dY[et]=a("Frame",{Name="Stop",AnchorPoint=Vector2.new(.5,.5),Size=UDim2.fromOffset(18,18),BorderSizePixel=0,ZIndex=6},d1)
ab(dY[et],6)
ei[et]=a("UIStroke",{},dY[et])end
local ev=et==dO
local ew,ex=o(eu.color)
if ev and dZ then
ew,ex=dZ[1],dZ[2]end
local ey,ez=dX[et],dY[et]
dQ(ey,"BackgroundColor3",eu.color)
dQ(ez,"BackgroundColor3",eu.color)
dQ(ei[et],"Color",b.RingColor(eu.color))
dQ(ey:FindFirstChildOfClass"UIStroke","Color",b.RingColor(eu.color))
dQ(ey,"Position",UDim2.fromScale(ew,ex))
dQ(ey,"Size",ev and UDim2.fromOffset(30,30)or UDim2.fromOffset(22,22))
dQ(ey,"ZIndex",ev and 10 or 9)
dQ(ez,"Position",UDim2.new(eu.position,13*(1-2*eu.position),.5,0))
dQ(ez,"ZIndex",ev and 7 or 6)
dQ(ei[et],"Thickness",ev and 3 or 1.5)
dQ(ez,"Visible",eo)end
if not d7:IsFocused()then
d7.Text="#"..em[dO].color:ToHex():upper()end
dQ(d8,"Visible",ep and#em<b.MAX_STOPS)
dQ(d9,"Visible",eo)
dQ(ea,"Visible",#em>2)
dQ(eb,"Visible",en~=nil)
dQ(ec,"Text",v[math.floor(er+.5)]or"")
dQ(ec,"Visible",eo)
if ek~=dP then
ek=dP
eg.Parent=eh[dP].Dab
for et,eu in pairs(eh)do
eu.Line.Enabled=dP~=et
eu.Name.TextColor3=dP==et and c.TextPrimary or c.TextMuted end end end
local function em(en)
if s(z.MinimizeButton,en)then
return f:Toggle(false)end
if s(z.CustomizeButton,en)then
return z.Customizing.Close()end
for eo,ep in ipairs(D.Tabs)do
if ep~=D.ActiveTab and s(ep.Button,en)and s(z.Sidebar,en)then
ep:Show()
task.delay(g.Move.Time,function()
if not R and M==1 then
dt(du(dP.Key))end end)
return end end
local eo,ep,eq
r(z.Main,function(er,es)
if es=="Knobs"then
return end
local et,eu,ev,ew=t(er,z.Main)
if en.X<et or en.Y<eu or en.X>ev or en.Y>ew then
return end
local ex=er.AbsoluteSize
local ey=ex.X*ex.Y
if not eo or ey<=eq then
eo,ep,eq=er,es,ey end end)
ad"Press"
el(ep or"Window",eo or B)end
local en=dl.InputBegan:Connect(function(en)
if aw(en)then
em(en.Position)end end)
table.insert(S,en)
dl.Visible=true
L()
task.defer(function()
if not R and M==1 then
dt(du(dP.Key))end end)
return function()
en:Disconnect()
dl.Visible=false end end
local function dy(dz)
local dA=b0(dc)
dA.Scope.hidden,dA.Attach,dA.Schedule=false,function()end,function()end
local dB=bo(dc,dA)
dB.Frame=dz
return dB end
local function dz(dA,dB,dC)
local dD=a("Frame",{Name="Card",Position=UDim2.fromOffset(am,0),Size=UDim2.new(1,-am*2,0,0),AutomaticSize=Enum.AutomaticSize.Y,ZIndex=3},dA)
bB(dD,e.CardRadius)
a("UIPadding",{PaddingTop=UDim.new(0,12),PaddingBottom=UDim.new(0,14),PaddingLeft=UDim.new(0,14),PaddingRight=UDim.new(0,14)},dD)
aZ(dD,dC)
local dE=dy(dD)
local dF=a("Frame",{Name="Title",BackgroundTransparency=1,Size=UDim2.new(1,0,0,22),LayoutOrder=dE:NextOrder()},dD)
dh(dF,dB,0,0)
return dE end
local function dA(dB,dC,dD,dE,dF)
local dG=math.clamp(math.floor((dD-26-22-#dE*44-(dF and 30 or 0))/(#dE+(dF and 1 or 0))),10,16)
local dH=dz(dB,dC,dG)
local dI,dJ={},false
for dK,dL in ipairs(dE)do
local dM,dN=dL[1],b.Settings[dL[1]]
local dO=b.Setting(dM)or f.CornerRadius
dI[dM]=dH:AddSlider(nil,{Text=dL[2],Min=dN[1],Max=dN[2],Default=dO,Suffix=dL[3],Callback=function(dP)
if dJ or b.Current.set[dM]==dP then
return end
Y(dM)
b.Current.set[dM]=dP
if dL[4]then
if dM=="WindowCorner"then
D:SetCornerRadius(dP)end
ac.Apply()end
Z()end})end
local dK=dF and dF(dH)
dH.Host:Build()
L=function(dL)
if not dL then
return end
dJ=true
for dM,dN in pairs(dI)do
dN:SetValue(b.Setting(dM)or f.CornerRadius)end
dJ=false
if dK then
dK()end end end
local function dB(dC,dD,dE)
local dF=false
local dG=dC:AddToggle(nil,{Text=dD,Default=not b.Current[dE],Callback=function(dG)
if dF then
return end
Y()
b.Current[dE]=not dG or nil
Z()end})
return function()
dF=true
dG:SetValue(not b.Current[dE])
dF=false end end
dv[2]=function(dC,dD)
dA(dC,"Glass",dD,{{"Clear","See-through","%"},{"Cards","Card strength","%"},{"Edge","Edge light","%"},{"Shine","Shine","%"},{"Shadow","Shadow","%"},{"Popups","See-through popups","%"}})end
dv[3]=function(dC,dD)
dA(dC,"Shape",dD,{{"WindowCorner","Window corners"," px",true},{"CardCorner","Card corners"," px",true},{"ButtonCorner","Button corners"," px",true},{"SwitchCorner","Switch corners"," px",true},{"SliderHeight","Slider height"," px",true},{"Border","Border width"," px",true}},function(dE)
return dB(dE,"Moving pixels","still")end)end
local dC={"Titles","Text","Small"}
dv[4]=function(dD,dE)
local dF=dk.width-am*2
local dG=dF-28
local dH=true
local dI,dJ=4,6
local dK=math.floor((dG-(dI-1)*dJ)/dI)
local dL=42
local dM=math.ceil(#bk/dI)
local dN=dg(dD,0,40+dM*(dL+dJ)+6)
dh(dN,"Font")
local dO,dP={},{}
for dQ,dR in ipairs(bk)do
local dS=d(a("TextButton",{Name="Face",Text="",AutoButtonColor=false,BackgroundTransparency=.92,BorderSizePixel=0,Position=UDim2.fromOffset(14+(dQ-1)%dI*(dK+dJ),40+(dQ-1)//dI*(dL+dJ)),Size=UDim2.fromOffset(dK,dL),ZIndex=4},dN),{BackgroundColor3="LensTint"})
ac.Corner(dS,9,"ButtonCorner",9)
dO[dR.Name]=d(a("UIStroke",{ApplyStrokeMode=Enum.ApplyStrokeMode.Border},dS),{Color=function()
return f.FontFamily==dR.Name and c.Accent or c.Rim end})
dP[dQ]=dd(dS,"Aa",18,0,3,dK,"TextPrimary",{Align=Enum.TextXAlignment.Center,Height=22})
d(dP[dQ],{FontFace=function()
return bl(dR,math.min(900,b.Setting"Weight"+200))end})
local dT=dd(dS,dR.Name,dR.Label or 10,0,25,dK,"TextMuted",{Align=Enum.TextXAlignment.Center,Height=13})
d(dT,{FontFace=function()
return bl(dR,500)end})
dS.MouseEnter:Connect(function()
h(dS,g.Hover,{BackgroundTransparency=.84})end)
dS.MouseLeave:Connect(function()
h(dS,g.Leave,{BackgroundTransparency=.92})end)
dS.MouseButton1Click:Connect(function()
ad"Press"
Y()
b.Current.font=dR.Name
Z()
L(true)end)end
local dQ=dg(dD,dN.Size.Y.Offset+8,82)
dd(dQ,"Boldness",13,14,12,74,"TextSecondary",{Height=28})
local dR,dS,dT
local function dU()
return b.Fonts[f.FontFamily]end
local function dV()
local dW=dU()
if dT~=dW.Weights then
dT=dW.Weights
if dR then
dR:Destroy()end
local dX={}
for dY,dZ in ipairs(dW.Weights)do
dX[dY]=#dW.Weights<=4 and bY[dZ]or"Aa"end
dR,dS=dx(dQ,90,11,dG-76,30,dX,function(dY)
return bl(dW,dW.Weights[dY])end,function(dY)
Y()
b.Current.set.Weight=dW.Weights[dY]
Z()
L(true)end)end
local dX,dY=b.Setting"Weight",1
for dZ,d_ in ipairs(dW.Weights)do
if math.abs(d_-dX)<math.abs(dW.Weights[dY]-dX)then
dY=dZ end end
dS(dY)end
local function dW()
local dX=dU()
if dX.Learned then
return end
task.spawn(function()
if c7(dX)and dH and not R and dU()==dX then
dV()end end)end
dd(dQ,"Size",13,14,44,74,"TextSecondary",{Height=28})
local dX,dY=false,b.Settings.TextSize
local dZ=dy(a("Frame",{Name="Size",BackgroundTransparency=1,Position=UDim2.fromOffset(28,45),Size=UDim2.fromOffset(dG-14,28),ZIndex=4},dQ))
local d_=dZ:AddSlider(nil,{Text="",Min=dY[1],Max=dY[2],Default=b.Setting"TextSize",Suffix="%",Compact=true,Callback=function(d_)
if dX or b.Setting"TextSize"==d_ then
return end
Y"TextSize"
b.Current.set.TextSize=d_
ac.Apply()
Z()end})
dZ.Host:Build()
local d0=dG/a_
local d1=dN.Size.Y.Offset+82+16
local d2=math.clamp(math.floor((dE-d1-46-38)/d0),3,8)
local d3=dg(dD,d1,math.floor(46+d2*d0+.5)+38)
dh(d3,"Text color")
local d4=1
local d5={"All","Titles","Text","Small"}
local d6,d7=dx(d3,14+dG-206,9,206,28,d5,nil,function(d6)
d4=d6
L(true)end)
local d8,d9,ea
local function eb(ec,ed,ee)
ea={ed,ee}
for ef,eg in ipairs(dC)do
if d4==1 or d4==ef+1 then
b.Current.paint[eg]={stops={{color=ec,position=0}},angle=90}end end
X()end
d8=b8(d3,14,46,dG,d2,4,function(ec,ed,ee)
dD.ScrollingEnabled=false
Y()
ad"Press"
eb(ec,ed,ee)end,eb,function()
dD.ScrollingEnabled=true
ea=nil
Z()end)
d9=a("Frame",{Name="Knob",AnchorPoint=Vector2.new(.5,.5),Size=UDim2.fromOffset(24,24),BorderSizePixel=0,ZIndex=9},d8)
ab(d9,8)
local ec=a("UIStroke",{Thickness=3},d9)
local ed=46+math.floor(d2*d0+.5)+4
local ee=de(d3,"Reset",13,14+dG-44,ed,44,"TextMuted",function()
Y()
for ee,ef in ipairs(dC)do
if d4==1 or d4==ee+1 then
b.Current.paint[ef]=nil end end
Z()end,{Height=30,Align=Enum.TextXAlignment.Right})
local ef=dy(a("Frame",{Name="Readable",BackgroundTransparency=1,Position=UDim2.fromOffset(14,ed),Size=UDim2.fromOffset(206,30),ZIndex=9},d3))
local eg=dB(ef,"Keep text readable","raw")
ef.Host:Build()
L=function(eh)
if eh then
dV()
dW()
for ei,ej in pairs(dO)do
local ek=f.FontFamily==ei
ej.Thickness,ej.Transparency=ek and 2 or 1,ek and 0 or.75
ej.Color=ek and c.Accent or c.Rim end
d7(d4)
dX=true
d_:SetValue(b.Setting"TextSize")
dX=false
eg()end
local ei=dC[d4==1 and 2 or d4-1]
local ej=b.Current.paint[ei]
local ek=ej and ej.stops[1].color or u(ei)[1].color
local el,em=o(ek)
if ea then
el,em=ea[1],ea[2]end
d9.Position,d9.BackgroundColor3=UDim2.fromScale(el,em),ek
ec.Color=b.RingColor(ek)
local en=false
for eo,ep in ipairs(dC)do
if(d4==1 or d4==eo+1)and b.Current.paint[ep]then
en=true end end
ee.Visible=en end
L(true)
return function()
dH=false end end
dv[5]=function(dD)
local dE=dk.width-am*2
local dF=math.floor((dE-12)/2)
local dG=math.floor(dF*.52)
local dH={}
local function dI(dJ,dK,dL)
local dM,dN=b.Resolve(dJ.look)
local dO=dK==0
local dP=dN.Accent and dN.Accent.Sequence or ColorSequence.new(dM.AccentDeep,dM.Accent)
local dQ=UDim2.fromOffset(am+dK%2*(dF+12),dL+dK//2*(dG+34))
local dR=a("TextButton",{Name="Look",Text="",AutoButtonColor=false,BackgroundColor3=i,BorderSizePixel=0,Position=dQ,Size=UDim2.fromOffset(dF,dG),ZIndex=4},dD)
ac.Corner(dR,12,"CardCorner",12)
local dS=a("UIGradient",{Rotation=dN.Window and dN.Window.Angle or 115,Color=dN.Window and dN.Window.Sequence or ColorSequence.new{ColorSequenceKeypoint.new(0,dM.PaneTop),ColorSequenceKeypoint.new(.5,dM.PaneMid),ColorSequenceKeypoint.new(1,dM.PaneBottom)}},dR)
if dO then
d(dS,{Color=bI,Rotation=aG("Window",115).Rotation})
d(a("UIStroke",{Thickness=2,ApplyStrokeMode=Enum.ApplyStrokeMode.Border},dR),{Color="Accent"})else
a("UIStroke",{Color=dM.Rim,Transparency=.6,ApplyStrokeMode=Enum.ApplyStrokeMode.Border},dR)end
local function dT(dU,dV,dW,dX,dY,dZ,d_)
local d0=a("Frame",{Position=UDim2.fromScale(dU,dV),Size=UDim2.fromScale(dW,dX),BackgroundColor3=dM[dY]or i,BackgroundTransparency=dZ,BorderSizePixel=0,ZIndex=5},dR)
if dO and dM[dY]then
d(d0,{BackgroundColor3=dY})end
if d_ then
ab(d0,d_)end
return d0 end
for dU=0,2 do
dT(.06,.14+dU*.17,.17,.08,dU==0 and"LensTint"or"Glyph",dU==0 and.4 or.7,3)end
local dU=dT(.29,.1,.65,.8,"Deep",.5,8)
if dO then
d(dU,{BackgroundColor3=function()
return b.Painted.Cards and b.Painted.Cards.Color or c.Deep end})elseif dN.Cards then
dU.BackgroundColor3=dN.Cards.Color end
for dV,dW in ipairs{{.34,.4},{.8,.1}}do
local dX=a("UIGradient",{Color=dP},dT(dW[1],.24,dW[2],.13,nil,0,4))
if dO then
d(dX,{Color=aM})end end
for dV=0,1 do
dT(.34,.5+dV*.16,.34-dV*.1,.06,"TextPrimary",.35,2)end
local dV=dd(dD,dJ.name,13,dQ.X.Offset+2,dQ.Y.Offset+dG+6,dF-62,"TextPrimary",{Bold=true})
table.insert(dH,dR)
table.insert(dH,dV)
if dO then
table.insert(dH,dd(dD,"In use",12,dQ.X.Offset+dF-62,dQ.Y.Offset+dG+6,60,x,{Align=Enum.TextXAlignment.Right}))else
dR.MouseButton1Click:Connect(function()
Y()
ad"Open"
local dW=b.Copy(dJ.look)
dW.name,dW.mine=dJ.name,true
_(dW)end)
table.insert(dH,de(dD,"Delete",12,dQ.X.Offset+dF-62,dQ.Y.Offset+dG+2,60,"TextMuted",function()
local dW,dX=b.Find(dJ.name)
if dX then
table.remove(b.Saved,dX)end
b.Relist()
b.Save()
L(true)end,{Medium=true,Align=Enum.TextXAlignment.Right,Height=26}))end end
local dJ=dg(dD,0,136)
local dK=dE-28
local function dL(dM,dN,dO,dP,dQ)
local dR=d(a("TextBox",{Name=dN,BackgroundTransparency=1,ClearTextOnFocus=false,Text="",PlaceholderText=dO,TextSize=13,TextXAlignment=Enum.TextXAlignment.Left,ClipsDescendants=true,Position=UDim2.fromOffset(14,dM),Size=UDim2.fromOffset(dK-112,36),ZIndex=8},dJ),{TextColor3="TextPrimary",PlaceholderColor3="TextMuted",FontFace=function()
return ai.Medium end})
local dS
dS=de(dJ,dP,13,14+dK-108,dM,108,x,function()
dQ(dR,dS)end,{Align=Enum.TextXAlignment.Right,Height=36})
d(a("Frame",{Position=UDim2.fromOffset(14,dM+37),Size=UDim2.new(1,-28,0,1),BackgroundTransparency=.85,BorderSizePixel=0,Visible=dM<80,ZIndex=5},dJ),{BackgroundColor3="Rim"})
return dR,dS end
local dM,dN={},{}
local function dO(dP,dQ)
dM[dP]=dM[dP]or dP.Text
local dR={}
dN[dP],dP.Text=dR,dQ
task.delay(1.6,function()
if dN[dP]==dR and dP.Parent then
dP.Text=dM[dP]end end)end
dL(10,"NewName","Name this look","Save",function(dP,dQ)
local dR=b.Current.paint.Window
local dS=b.CleanName(dP.Text)
if dS==""then
dS=b.FreeName(dR and b.Describe(dR.stops)or"Look")elseif dS==b.DEFAULT_NAME or rawget(au,dS)then
dS=b.FreeName(dS)end
local dT=b.Find(dS)
if dT then
dT.look=b.Copy(b.Current)elseif#b.Saved>=24 then
return dO(dQ,"Full, delete one")else
table.insert(b.Saved,1,{name=dS,look=b.Copy(b.Current)})end
dP.Text=""
b.Relist()
b.Save()
L(true)
dO(dQ,"Saved")end)
dL(50,"MyCode","Share this look with a code","Copy my code",function(dP,dQ)
local dR=b.Encode(b.Current)
local dS=typeof(setclipboard)=="function"and setclipboard or typeof(toclipboard)=="function"and toclipboard
if dS and pcall(dS,dR)then
dO(dQ,"Copied")else
dP.Text=dR end end)
dL(90,"Paste","Paste a friend's code here","Use it",function(dP,dQ)
local dR=b.Decode(dP.Text)
if not dR then
return dO(dQ,"Not a code")end
Y()
dP.Text=""
dR.mine=true
_(dR)
dO(dQ,"Done")end)
L=function(dP)
if not dP then
return end
for dQ,dR in ipairs(dH)do
dR:Destroy()end
table.clear(dH)
dI({name="Now",look=b.Current},0,146)
for dQ,dR in ipairs(b.Saved)do
dI(dR,dQ,146)end
dD.CanvasSize=UDim2.fromOffset(0,146+math.ceil((#b.Saved+1)/2)*(dG+34)+6)end
L(true)end
local dD,dE,dF=nil,{},nil
local function dG(dH,dI,dJ)
local dK=dH:FindFirstChild("Arrow",true)
for dL,dM in ipairs(dK and dK:GetChildren()or{})do
if dJ then
h(dM,dJ,{BackgroundTransparency=dI})else
dM.BackgroundTransparency=dI end end end
local function dH(dI,dJ,dK)
local dL=dI[dJ]
d(dI,{[dJ]=dK})
local dM=dI[dJ]
if dL==dM then
return end
dI[dJ]=dL
h(dI,g.Hover,{[dJ]=dM})end
function U(dI,dJ,dK)
if typeof(dI)=="string"then
for dL,dM in ipairs(w)do
if dM.Name==dI then
dI=dL end end end
if not w[dI]then
dI=1 end
if dJ and b.PartNamed[dJ]then
F=dJ end
if dI==1 then
z:ClosePopup()end
if dF then
dF()end
dF,L=nil,nil
local dL=M and dI<M and-1 or 1
local dM=0
if K then
local dN=K
if dK then
dN:Destroy()else
dN.Interactable,dN.ScrollingEnabled=false,false
dM=dN.Position.X.Scale
dG(dN,1,g.Press)
h(dN,g.Move,{Position=UDim2.new(-dL,0,0,dN.Position.Y.Offset)})
task.delay(g.Move.Time,function()
dN:Destroy()end)end end
M,E=dI,dI
dt(nil)
local dN=dk.header+dk.tabs+8
local dO=dk.height-dN-58
K=a("ScrollingFrame",{Name="Page",BackgroundTransparency=1,BorderSizePixel=0,Position=UDim2.fromOffset(0,dN),Size=UDim2.new(1,0,0,dO),CanvasSize=UDim2.new(),AutomaticCanvasSize=dI~=5 and Enum.AutomaticSize.Y or Enum.AutomaticSize.None,ScrollingDirection=Enum.ScrollingDirection.Y,ScrollingEnabled=dI~=1,ScrollBarThickness=dI~=1 and 3 or 0,ScrollBarImageTransparency=.5,ZIndex=5},c8)
d(K,{ScrollBarImageColor3="Glyph"})
dF=dv[dI](K,dO)
if not dK then
K.Position=UDim2.new(dM+dL,0,0,dN)
local dP=K
dG(dP,1)
task.delay(g.Move.Time*.7,function()
if dP.Parent then
dG(dP,0,g.Hover)end end)
h(K,g.Move,{Position=UDim2.fromOffset(0,dN)})end
for dP,dQ in ipairs(dE)do
local dR=dP==dI
if dQ.Icon then
dH(dQ.Icon,dQ.Icon:IsA"TextLabel"and"TextColor3"or"ImageColor3",dR and"Accent"or"Glyph")end
if dQ.Label then
dH(dQ.Label,"TextColor3",dR and"TextPrimary"or"TextMuted")end end
dD:SetTarget(am+(dI-1)*dD.length)
if dK then
dD:Snap()end end
local function dI()
di:ClearAllChildren()
dj:ClearAllChildren()
table.clear(dE)
local dJ=dk.kind=="side"
local function dK(dL,dM)
local dN=df(di,"Close",dL-15,dM-15,30,30,function()
z.Customizing.Close()end)
for dO,dP in ipairs{45,-45}do
local dQ=d(a("Frame",{AnchorPoint=Vector2.new(.5,.5),Position=UDim2.fromScale(.5,.5),Size=UDim2.fromOffset(13,2),Rotation=dP,BorderSizePixel=0,ZIndex=9},dN),{BackgroundColor3="TextPrimary"})
ab(dQ,1)end end
if dk.header>0 then
dd(di,"Customize",20,am+4,12,240,"TextPrimary",{Bold=true,Height=24})
dd(di,"Tap any part of your menu to paint it",12,am+4,36,320,"TextMuted",{Height=16})
dK(dk.width-am-15,29)elseif dJ then
dK(dk.width-am-15,27)end
local dL=dk.width-am*2-(dJ and 40 or 0)
local dM=dL/#w
local dN,dO=dk.header+(dk.header>0 and 0 or 8),dk.tabs-(dk.header>0 and 0 or 8)
local dP=a("Frame",{Name="Lens",BackgroundTransparency=1,Position=UDim2.fromOffset(am,dN),Size=UDim2.fromOffset(dM,dO),ZIndex=5},di)
local dQ=aX(dP,e.TabRadius,5,true,true)
dD=a6(dP,dQ,{Axis="X",Width=dM,MaxStretch=26,StretchPerSpeed=.04,Squash=3,PressX=4,PressY=2})
for dR,dS in ipairs(w)do
local dT=a("TextButton",{Name=dS.Name,Text="",AutoButtonColor=false,BackgroundTransparency=1,Position=UDim2.fromOffset(am+(dR-1)*dM,dN),Size=UDim2.fromOffset(dM,dO),ZIndex=8},di)
local dU={Icon=dS.Icon and y(dT,dS.Icon,19,9,"Glyph")}
if not dS.Icon then
dU.Icon=dd(dT,"Aa",16,0,0,40,"Glyph",{Align=Enum.TextXAlignment.Center,Bold=true,Height=20,Z=9})
dU.Icon.AnchorPoint=Vector2.new(.5,.5)end
if dU.Icon then
dU.Icon.Position=UDim2.new(.5,0,dJ and.5 or 0,dJ and 0 or 17)end
if not(dJ and dU.Icon)then
dU.Label=dd(dT,dS.Name,12,0,0,dM,"TextMuted",{Align=Enum.TextXAlignment.Center,Bold=true,Z=9})
dU.Label.Position=dU.Icon and UDim2.fromOffset(0,dO-21)or UDim2.new(0,0,.5,-9)end
dE[dR]=dU
dT.MouseButton1Down:Connect(function()
dD:SetPressed(true)end)
dT.MouseButton1Up:Connect(function()
dD:SetPressed(false)end)
dT.MouseLeave:Connect(function()
dD:SetPressed(false)end)
dT.MouseButton1Click:Connect(function()
if M==dR then
return end
ad"Tab"
U(dR)end)end
local function dR(dS,dT,dU,dV)
dd(df(dj,dS,am+dT,6,dU,38,dV),dS,13,0,0,dU,"TextPrimary",{Bold=true,Align=Enum.TextXAlignment.Center,Height=38,Z=9})end
dR("Undo",0,62,function()
local dS=table.remove(J)
if dS then
_(dS)end end)
dR("Surprise me",70,110,function()
Y()
local dS=b.Copy(b.Current)
dS.name,dS.mine=nil,true
local dT,dU=math.random(),(math.random()<.5 and-1 or 1)*(.06+math.random()*.14)
local dV=math.random()<.2
local dW,dX=dV and.12+math.random()*.2 or.55+math.random()*.4,dV and.97 or.4+math.random()*.6
local dY=(dT+.42+math.random()*.2)%1
dS.paint={Window={angle=45*math.random(0,7),stops={{color=Color3.fromHSV(dT,dW,dX),position=0},{color=Color3.fromHSV((dT+dU)%1,dW,dX*.92),position=1}}},Accent={angle=0,stops={{color=Color3.fromHSV(dY,dV and.85 or.62,dV and.8 or 1),position=0},{color=Color3.fromHSV((dY+.07)%1,dV and.75 or.5,dV and.92 or 1),position=1}}}}
_(dS)end)
local dS=math.min(124,dk.width-am*2-188)
local dT=d(a("TextButton",{Name="Done",Text="Done",TextSize=14,AutoButtonColor=false,BorderSizePixel=0,BackgroundColor3=i,AnchorPoint=Vector2.new(1,0),Position=UDim2.new(1,-am,0,6),Size=UDim2.fromOffset(dS,38),ZIndex=8},dj),{FontFace=function()
return ai.Bold end})
dT.Text=""
ac.Corner(dT,10,"ButtonCorner",9)
b.Hairline(dT)
d(a("UIGradient",{},dT),{Color=aM})
dd(dT,"Done",13,0,0,dS,aq,{Bold=true,Align=Enum.TextXAlignment.Center,Height=38,Z=9})
dT.MouseButton1Click:Connect(function()
ad"Close"
z.Customizing.Close()end)end
function T(dJ)
local dK,dL=aH(),ck()
local dM,dN=B.Size.X.Offset,B.Size.Y.Offset
local dO=math.clamp(dN,560,640)
local dP=math.min(1,dK.X*.96/(dM+b7+bH),dK.Y*e.ViewportFill/math.max(dN,dO))*f.DPIScale
local dQ=at.TouchEnabled and not at.KeyboardEnabled
local dR,dS,dT
if dP>=(dQ and.78 or.6)then
local dU=(dK.X-(dM+b7+bH)*dP)/2
dR={kind="wide",width=bH,height=dO,header=60,tabs=50,scale=dP,at=Vector2.new(dU+(dM+b7+bH/2)*dP,dK.Y/2)}
dS,dT=Vector2.new(dU+dM*dP/2,dK.Y/2),dP elseif dK.X>dK.Y then
local dU,dV=math.clamp(math.floor(dK.X*.45),300,400),math.min(dK.Y-24,560)
local dW,dX=dK.X-dU-36,dK.Y-dL-12
dR={kind="side",width=dU,height=dV,header=0,tabs=46,scale=1,at=Vector2.new(dK.X-12-dU/2,dK.Y/2)}
dT=math.min(dW/dM,dX/dN)
dS=Vector2.new(12+dW/2,dL+dX/2)else
local dU,dV=math.min(dK.X-16,460),math.clamp(math.floor(dK.Y*.56),380,520)
local dW=dK.Y-dL-dV-24
dR={kind="tall",width=dU,height=dV,header=0,tabs=58,scale=1,at=Vector2.new(dK.X/2,dK.Y-8-dV/2)}
dT=math.min((dK.X-20)/dM,dW/dN)
dS=Vector2.new(dK.X/2,dL+4+dW/2)end
local dU=not dk or dk.kind~=dR.kind or dk.width~=dR.width or dk.height~=dR.height
dk=dR
cA.Size=UDim2.fromOffset(dR.width,dR.height)
local dV={Position=UDim2.fromOffset(dS.X,dS.Y)}
if dJ then
B.Position,C.Scale=dV.Position,dT
cA.Position,cB.Scale=UDim2.fromOffset(dR.at.X,dR.at.Y),dR.scale else
h(B,g.Move,dV)
h(C,g.Move,{Scale=dT})
local dW=dR.kind=="tall"and Vector2.new(0,60)or Vector2.new(60,0)
cA.Position,cB.Scale=UDim2.fromOffset(dR.at.X+dW.X,dR.at.Y+dW.Y),dR.scale*.94
h(cA,g.Move,{Position=UDim2.fromOffset(dR.at.X,dR.at.Y)})
h(cB,g.Move,{Scale=dR.scale})end
if dU then
dI()
U(M or E,nil,true)end end
z.Customizing={Place=function(dJ)
T(dJ)
if Q then
task.defer(function()
if not R then
dt(Q)end end)end end,Show=U,Refresh=function()
if L then
L(true)end end,Corner=function(dJ)
c9.Corner.CornerRadius,db.CornerRadius=UDim.new(0,dJ),UDim.new(0,dJ)
c9.Specular.Size=UDim2.new(1,-dJ*4,0,1)
c9.Edge.SliceScale=math.max(dJ,1)/e.SliceBaseRadius end,Close=function(dJ)
if R then
return end
R=true
z.Customizing,L=nil,nil
if N then
N:Disconnect()
N=nil
V()end
if dF then
dF()end
for dK,dL in ipairs(S)do
dL:Disconnect()end
if O then
O=nil
b.Save()end
dl:Destroy()
dm:Destroy()
local dK=z:FitScale()
local dL=z.Phone and z.RestAt or z.KeepInReach(I,dK)
if dJ then
z.CustomizeHome=nil
h(B,g.Now,{Position=dL})
h(C,g.Now,{Scale=dK})
B.Position,C.Scale=dL,dK
cA:Destroy()
return end
task.delay(g.Move.Time,function()
if not z.Customizing then
z.CustomizeHome=nil end end)
z.GoingHome=h(B,g.Move,{Position=dL})
h(C,g.Move,{Scale=dK})
h(cB,g.Exit,{Scale=cB.Scale*.9})
h(cA,g.Exit,{Position=cA.Position+(dk.kind=="tall"and UDim2.fromOffset(0,dk.height+40)or UDim2.fromOffset(dk.width+60,0))})
task.delay(g.Exit.Time,function()
cA:Destroy()end)end}
M=w[G]and G or nil
if typeof(G)=="string"then
for dJ,dK in ipairs(w)do
if dK.Name==G then
M=dJ end end end
if H and b.PartNamed[H]then
F=H end
ad"Open"
T(false)
dm.Visible=false
task.delay(g.Move.Time,function()
if not R and M==1 then
dt(du(F))end end)end end end
local function c8(i,j)
local k=a7("palette","")
if k then
return d(a("ImageLabel",{Name="Glyph",AnchorPoint=Vector2.new(.5,.5),Position=UDim2.fromScale(.5,.5),Size=UDim2.fromOffset(17,17),BackgroundTransparency=1,Image=aJ(),ImageRectOffset=k,ImageRectSize=Vector2.new(ar,ar),ZIndex=j},i),{ImageColor3="TextPrimary"})end
for l=-1,1 do
ab(d(a("Frame",{AnchorPoint=Vector2.new(.5,.5),Position=UDim2.new(.5,l*6,.5,l==0 and-3 or 2),Size=UDim2.fromOffset(5,5),BorderSizePixel=0,ZIndex=j},i),{BackgroundColor3=l==0 and"TextPrimary"or"Accent"}),3)end
return nil end
function f:OpenCustomize(i,j)
local k=self.Window and self.Window._W
if k and k.OpenCustomize then
k.OpenCustomize(i,j)end end
function f:CloseCustomize()
local i=self.Window and self.Window._W
if i and i.Customizing then
i.Customizing.Close()end end
function an:AddPalette(i,j)
j=j or{}
local k,l,m,n=self.W,self:NextOrder(),true,nil
local o=self:Control{Type="Palette",Text=j.Text or"Accent Gradient"}
self:Mount(function()
n=a("Frame",{Name="Palette",BackgroundTransparency=1,Size=UDim2.new(1,0,0,46),LayoutOrder=l,Visible=m})
d(ae(n,{Name="Label",Text=o.Text,FontFace=ah,TextSize=13,Size=UDim2.new(1,0,0,18)}),{TextColor3="TextSecondary"})
local p=a("TextButton",{Name="Ramp",Text="",AutoButtonColor=false,AnchorPoint=Vector2.new(0,1),Position=UDim2.new(0,0,1,0),Size=UDim2.new(1,0,0,20),BackgroundColor3=Color3.new(1,1,1),BorderSizePixel=0,ZIndex=2},n)
ac.Bind(a("UICorner",{},p),bG)
d(a("UIGradient",{},p),{Color=aM})
local q=d(ac.Border(p,.6),{Color="Rim"})
p.MouseEnter:Connect(function()
h(q,g.Hover,{Transparency=.25})
ad"Hover"end)
p.MouseLeave:Connect(function()
h(q,g.Leave,{Transparency=.6})end)
p.MouseButton1Click:Connect(function()
o:Open()end)
b2(k,p,function()
return j.Tooltip or"Change the accent"end)
n.Parent=self.Frame end)
function o:Open()
f:OpenCustomize("Paint","Accent")end
function o:SetVisible(p)
m=p
if n then
n.Visible=p end end
if i then
f.Options[i]=o end
return o end
local cA,cB
local c9={Title="",Footer="",Icon=nil,Position=UDim2.fromOffset(6,6),Size=UDim2.fromOffset(760,600),AutoShow=true,Center=true,AlwaysOnTop=false,CornerRadius=14,NotifySide="Right",ShowCustomCursor=true,ToggleKeybind=Enum.KeyCode.RightControl,Brand="Fishy Studios",Theme=nil,ThemeSelect=nil,Blur=false,Bubble=true,Satellites=false,BubbleText=nil}
function f:CreateWindow(i)
i=bP(c9,i)
self.CornerRadius=i.CornerRadius
self.NotifySide=i.NotifySide
self.ShowCustomCursor=i.ShowCustomCursor
self.ToggleKeybind=i.ToggleKeybind
c5()
bZ()
local j=b.Load()
b.Relist()
if i.Theme and rawget(au,i.Theme)and not(j and j.mine)then
j={base=i.Theme,paint={},set={},name=i.Theme}
self.Theme=i.Theme end
if j then
b.Current=j
local k,l=b.Resolve(j)
b.Painted=l
for m,n in pairs(k)do
c[m]=n end end
bC()
i.OwnCornerRadius=i.CornerRadius
i.CornerRadius=b.Current.set.WindowCorner or i.CornerRadius
self.CornerRadius=i.CornerRadius
bO()
local k={AlwaysOnTop=i.AlwaysOnTop,Tabs={},ActiveTab=nil,OnTabOrderChanged=nil,OnThemeChanged=nil}
local l={Info=i,Window=k}
self.Window=k
local m=cl()
local n=f.IsMobile and math.min(m.X,m.Y)<600
l.Phone,l.Shape=n,n and(m.X>m.Y and"side"or"up")or"desk"
if n then
e.SidebarWidth,e.HeaderButton,e.PageHeaderHeight,e.FooterHeight,e.PagePadding=172,36,48,0,10
e.HeaderReserve=8+e.HeaderButtons*e.HeaderButton+8 end
local o=cT(i.Size)
o=Vector2.new(math.max(o.X,e.MinWindow.X),math.max(o.Y,e.MinWindow.Y))
local p=a("ScreenGui",{Name="FishyUI",ResetOnSpawn=false,IgnoreGuiInset=true,ClipToDeviceSafeArea=false,ZIndexBehavior=Enum.ZIndexBehavior.Sibling,DisplayOrder=i.AlwaysOnTop and 1000 or 100},nil)
self.ScreenGui=p
local q=a("Frame",{Name="Window",BackgroundTransparency=1,AnchorPoint=Vector2.new(.5,.5),Position=i.Center and UDim2.fromScale(.5,.5)or(i.Position+UDim2.fromOffset(o.X/2,o.Y/2)),Size=UDim2.fromOffset(o.X,o.Y),Visible=false,ZIndex=1},p)
local r=a("UIScale",{Scale=1},q)
a4(q,22,"ShadowTransparency",0)
local s=a("Frame",{Name="Main",Size=UDim2.fromScale(1,1),ClipsDescendants=true,ZIndex=1},q)
local t=bS(s,i.CornerRadius,50,true)
local u=a("Frame",{Name="Sheen",Size=UDim2.new(1,0,.55,0),BackgroundColor3=Color3.new(1,1,1),BorderSizePixel=0,ZIndex=2},s)
local v=ab(u,i.CornerRadius)
d(a("UIGradient",{Rotation=90},u),{Transparency=cc})
l.ScreenGui,l.Holder,l.Scale,l.Main=p,q,r,s
local w=a("Frame",{Name="Overlay",BackgroundTransparency=1,Size=UDim2.fromScale(1,1),ZIndex=150},q)
local x=a("TextButton",{Name="Scrim",Text="",AutoButtonColor=false,BackgroundTransparency=1,Position=UDim2.fromOffset(-4000,-4000),Size=UDim2.new(1,8000,1,8000),Visible=false,ZIndex=1},w)
l.Overlay=w
local y
function l:OpenPopup(z,A)
if y then
l:ClosePopup()end
z.ZIndex=10
z.Parent=w
if not z:FindFirstChild"PopupCatcher"then
a("TextButton",{Name="PopupCatcher",Text="",AutoButtonColor=false,BackgroundTransparency=1,Size=UDim2.fromScale(1,1),ZIndex=0},z)end
x.Visible=true
y={Frame=z,OnClose=A}end
function l:ClosePopup()
local z=y
if not z then
return end
y=nil
x.Visible=false
if z.OnClose then
z.OnClose()else
z.Frame:Destroy()end end
x.MouseButton1Click:Connect(function()
l:ClosePopup()end)
x.MouseButton2Click:Connect(function()
l:ClosePopup()end)
function l:ToLocal(z)
return(z-q.AbsolutePosition)/r.Scale end
local function z()
local A=l:ToLocal(p.AbsolutePosition)
local B=A+aH()/r.Scale
return math.max(0,A.X),math.max(0,A.Y),math.min(q.Size.X.Offset,B.X),math.min(q.Size.Y.Offset,B.Y)end
function l:PlacePopup(A,B,C,D,E)
local F=l:ToLocal(B.AbsolutePosition)
local G=B.AbsoluteSize/r.Scale
local H=A.Size.X.Offset
local I,J,K,L=z()
if E and L-math.max(J,e.PageHeaderHeight)>=D+16 then
J=math.max(J,e.PageHeaderHeight)end
local M=H>=G.X-1 and F.X or(F.X+G.X-H)
M=math.min(math.clamp(M,I+8,math.max(I+8,K-H-8)),math.max(K,H+16)-H-8)
local N=F.Y+G.Y+C
if N+D>L-8 and F.Y-C-D>J+8 then
A.AnchorPoint=Vector2.new(0,1)
A.Position=UDim2.fromOffset(M,math.max(J+D+8,math.min(F.Y-C,L-8)))else
A.AnchorPoint=Vector2.new(0,0)
A.Position=UDim2.fromOffset(M,math.min(math.clamp(N,J+8,math.max(J+8,L-D-8)),math.max(L,D+16)-D-8))end end
local A,B,C,D
local function E()
A=a("Frame",{Name="Tooltip",Size=UDim2.fromOffset(0,0),AutomaticSize=Enum.AutomaticSize.XY,Visible=false,ZIndex=50},w)
local F=bA(A,8,20)
F.Edge.Position,F.Edge.Size=UDim2.fromOffset(-9,-6),UDim2.new(1,18,1,12)
F.Specular.Position=UDim2.new(.5,0,0,-5)
a("UIPadding",{PaddingTop=UDim.new(0,6),PaddingBottom=UDim.new(0,6),PaddingLeft=UDim.new(0,9),PaddingRight=UDim.new(0,9)},A)
B=d(ae(A,{FontFace=ah,TextSize=12,TextWrapped=true,TextTruncate=Enum.TextTruncate.None,AutomaticSize=Enum.AutomaticSize.Y,ZIndex=51}),{TextColor3="TextSecondary"})
C=a("UIScale",{Scale=1},A)
D=cf{{A,"BackgroundTransparency","PopupClear"},{F.Border,"Transparency","BorderTransparency"},{F.Specular,"BackgroundTransparency"},{F.Edge,"ImageTransparency","EdgeTransparency"},{B,"TextTransparency"}}end
local F,G,H=nil,0,0
function l:ShowTooltip(I,J)
F=I
G+=1
local K=G
task.delay(os.clock()-H<.3 and.05 or.35,function()
if K~=G or F~=I or not I.Parent or next(bv)then
return end
if y and not I:IsDescendantOf(y.Frame)then
return end
if not A then
E()end
B.Text=J
B.Size=UDim2.fromOffset(math.min(240,ap(J,12,Enum.Font.GothamMedium)*1.05+2),0)
local L=l:ToLocal(I.AbsolutePosition)
local M=I.AbsoluteSize/r.Scale
local N,O,P,Q=z()
local R=L.Y+M.Y+6
local S=R+44>Q+60
A.AnchorPoint=Vector2.new(0,S and 1 or 0)
A.Position=UDim2.fromOffset(math.clamp(L.X,N+8,math.max(N+8,P-260)),S and L.Y-6 or R)
if not A.Visible then
C.Scale=.92
D(0)end
A.Visible=true
D(1,g.Hover)
h(C,g.Enter,{Scale=1})end)end
function l:HideTooltip(I)
if I and I~=F then
return end
F=nil
G+=1
if not A or not A.Visible then
return end
local J=G
H=os.clock()
D(0,g.Exit)
h(C,g.Exit,{Scale=.95})
task.delay(g.Exit.Time,function()
if J==G then
A.Visible=false end end)end
local I=a("Frame",{Name="BrandHeader",BackgroundTransparency=1,Position=UDim2.fromOffset(e.SidebarInset+8,14),Size=UDim2.new(0,e.SidebarWidth-e.SidebarInset*2-8,0,e.BrandHeight-14),ZIndex=6},s)
local J=i.Brand~=""
local K=d(ae(I,{Name="Title",Text=i.Title~=""and i.Title or"FishyUI",TextSize=16,AnchorPoint=Vector2.new(0,.5),Position=UDim2.new(0,0,.5,J and-8 or 0),Size=UDim2.new(1,0,0,20),ZIndex=6}),{TextColor3="TextPrimary"})
if J then
d(ae(I,{Name="Brand",Text=i.Brand,FontFace=ah,TextSize=11,AnchorPoint=Vector2.new(0,.5),Position=UDim2.new(0,0,.5,10),Size=UDim2.new(1,0,0,14),ZIndex=6}),{TextColor3="TextMuted"})end
local L=e.BrandHeight+12
local M=a("ScrollingFrame",{Name="Sidebar",BackgroundTransparency=1,BorderSizePixel=0,Position=UDim2.fromOffset(e.SidebarInset,L),Size=UDim2.new(0,e.SidebarWidth-e.SidebarInset*2,1,-(L+e.FooterHeight+6)),CanvasSize=UDim2.new(),ScrollBarThickness=0,ScrollingDirection=Enum.ScrollingDirection.Y,ZIndex=5},s)
local N=d(a("Frame",{Name="SidePlate",Position=UDim2.fromOffset(8,8),Size=UDim2.new(0,e.SidebarWidth-12,1,-16),BorderSizePixel=0,ZIndex=1},s),{BackgroundColor3=co"Sidebar",BackgroundTransparency=function()
return b.Painted.Sidebar and.2 or 1-c.CardFill*.84 end})
ac.Corner(N,10,"CardCorner",12)
d(a("UIGradient",{},N),aG("Sidebar",90))
local O=a("Frame",{Name="Content",BackgroundTransparency=1,Position=UDim2.fromOffset(e.SidebarWidth,0),Size=UDim2.new(1,-e.SidebarWidth,1,-e.FooterHeight),ClipsDescendants=true,ZIndex=5},s)
local P=a("Frame",{Name="DragLayer",BackgroundTransparency=1,Size=UDim2.fromScale(1,1),ZIndex=100},q)
l.Sidebar,l.Content,l.DragLayer=M,O,P
local Q=d(ae(s,{Name="Footer",Text=i.Footer,FontFace=ah,TextSize=11,AnchorPoint=Vector2.new(0,1),Visible=not n,ZIndex=15}),{TextColor3="TextMuted"})
local function R()
if n then
return end
local S=e.SidebarWidth-e.SidebarInset*2-12
local T=ap(Q.Text,11,Enum.Font.GothamMedium)<=S
Q.TextXAlignment=T and Enum.TextXAlignment.Left or Enum.TextXAlignment.Center
Q.Position=T and UDim2.new(0,e.SidebarInset+8,1,-14)or UDim2.new(0,e.SidebarWidth,1,0)
Q.Size=T and UDim2.fromOffset(S,18)or UDim2.new(1,-e.SidebarWidth-30,0,e.FooterHeight)
O.Size=UDim2.new(1,-e.SidebarWidth,1,T and-8 or-e.FooterHeight)end
R()
local S=a("TextButton",{Name="ResizeGrip",Text="",AutoButtonColor=false,BackgroundTransparency=1,AnchorPoint=Vector2.new(1,1),Position=UDim2.new(1,-5,1,-5),Size=UDim2.fromOffset(e.ResizeGrip,e.ResizeGrip),Visible=not n,ZIndex=25},s)
local T={}
for U,V in ipairs{{center=Vector2.new(9.5,9.5),size=Vector2.new(9,1.5),rotation=45},{center=Vector2.new(10.75,13),size=Vector2.new(5,1.5),rotation=0},{center=Vector2.new(13,10.75),size=Vector2.new(1.5,5),rotation=0}}do
table.insert(T,d(a("Frame",{AnchorPoint=Vector2.new(.5,.5),Position=UDim2.fromOffset(V.center.X,V.center.Y),Size=UDim2.fromOffset(V.size.X,V.size.Y),Rotation=V.rotation,BackgroundTransparency=.35,BorderSizePixel=0,ZIndex=26},S),{BackgroundColor3="Glyph"}))end
local U
local function V(W)
for X,Y in ipairs(T)do
h(Y,g.Hover,{BackgroundColor3=W and c.Accent or c.Glyph,BackgroundTransparency=W and 0 or.35})end end
S.MouseEnter:Connect(function()
V(true)end)
S.MouseLeave:Connect(function()
if not U then
V(false)end end)
S.InputBegan:Connect(function(W)
if not aw(W)or l.Customizing then
return end
U=true
V(true)
local X,Y,Z,_=W.Position,q.Position,q.Size.X.Offset,q.Size.Y.Offset
aB(W,function(da)
local db=r.Scale
local dc=aH()
local dd=da-X
local de=math.clamp(Z+dd.X/db,e.MinWindow.X,math.max(e.MinWindow.X,dc.X*e.ViewportFill/db))
local df=math.clamp(_+dd.Y/db,e.MinWindow.Y,math.max(e.MinWindow.Y,dc.Y*e.ViewportFill/db))
q.Size=UDim2.fromOffset(de,df)
q.Position=l.KeepInReach(UDim2.new(Y.X.Scale,Y.X.Offset+(de-Z)*db/2,Y.Y.Scale,Y.Y.Offset+(df-_)*db/2),db)end,function()
U=false
V(false)end)end)
local function W(X)
local Y,Z=aH(),q.Size
return(e.HeaderReserve+e.Grip-Z.X.Offset)*X,Y.X-(e.SidebarInset+8+e.Grip)*X,n and 6 or math.clamp(Y.Y-Z.Y.Offset*X,0,ck()),Y.Y-(I.Position.Y.Offset+30)*X end
local function X(Y,Z)
local _=aH()
return Y.X.Scale*_.X+Y.X.Offset-q.Size.X.Offset*Z/2,Y.Y.Scale*_.Y+Y.Y.Offset-q.Size.Y.Offset*Z/2 end
function l.KeepInReach(Y,Z)
local _,da=X(Y,Z)
local db,dc,dd,de=W(Z)
return Y+UDim2.fromOffset(math.max(db,math.min(_,dc))-_,math.max(dd,math.min(da,de))-da)end
local Y={Whole=true,x=0,y=0,vx=0,vy=0}
local function Z(_,da,db)
Y.x,Y.y,Y.vx,Y.vy=q.Position.X.Offset,q.Position.Y.Offset,da.X,da.Y
Y.to,Y.stiffness,Y.seen=_,db,q.Position
aa.Wake(Y)end
function Y:Step(_)
if q.Position~=self.seen then
return false end
local da=self.to
self.x,self.vx=aa.Solve(self.x,self.vx,da.X.Offset,self.stiffness,1,_)
self.y,self.vy=aa.Solve(self.y,self.vy,da.Y.Offset,self.stiffness,1,_)
local db=math.abs(self.x-da.X.Offset)+math.abs(self.y-da.Y.Offset)>.4 or math.abs(self.vx)+math.abs(self.vy)>6
self.seen=db and UDim2.new(da.X.Scale,math.floor(self.x+.5),da.Y.Scale,math.floor(self.y+.5))or da
q.Position=self.seen
return db end
local function _(da,db)
return db*(1-math.exp(-da/(db*2.5)))end
local da
local function db(dc,dd)
local de=X(q.Position,r.Scale)
local df,dg=W(r.Scale)
if de<df-12 or de>dg+12 then
if k.ActiveTab then
return l.EnterPill(de<df and"Left"or"Right",dc)end end
dd=Vector2.new(math.clamp(dd.X,-750,750),math.clamp(dd.Y,-750,750))
local dh=l.KeepInReach(q.Position+UDim2.fromOffset(dd.X*.08,dd.Y*.08),r.Scale)
dh=UDim2.new(dh.X.Scale,math.floor(dh.X.Offset+.5),dh.Y.Scale,math.floor(dh.Y.Offset+.5))
da,l.RestAt=dh,dh
Z(dh,dd,af.Glide)end
function l:BindDrag(dc)
dc.InputBegan:Connect(function(dd)
if not aw(dd)or l.Customizing then
return end
if l.Shape=="up"then
return l.PullSheet(dd)end
if l.GoingHome then
l.GoingHome:Cancel()end
Y.seen=nil
local de,df=dd.Position,q.Position
local dg,dh=X(df,r.Scale)
local di,dj,dk,dl=W(r.Scale)
dk,dl=math.min(dk,dh)-dh,math.max(dl,dh)-dh
local dm=false
aB(dd,function(dn)
local dp=dn-de
dm=dm or dp.Magnitude>2
local dq=math.clamp(dp.Y,dk,dl)
dq+=math.sign(dp.Y-dq)*_(math.abs(dp.Y-dq),24)
q.Position=df+UDim2.fromOffset(dp.X,dq)end,function(dn)
if dm then
db(df,dn)end end)end)end
I.Active=true
l:BindDrag(I)
local dc,dd=1,nil
function l.PullSheet(de)
Y.seen=nil
local df=l.RestAt or q.Position
local dg,dh=de.Position.Y-q.Position.Y.Offset+df.Y.Offset,0
aB(de,function(di)
dh=di.Y-dg
q.Position=df+UDim2.fromOffset(0,dh>0 and dh or-_(-dh,10))end,function(di)
if di.Y>-200 and(dh>90 or dh>12 and di.Y>700)then
l.AfterPour=function()
q.Position=df end
f:Toggle(false)elseif dh~=0 then
Z(df,di,af.Move)end end)end
function l.Arrange()
if not n then
return end
local de=aH()
local df=de.Y>de.X
local dg=df and"up"or"side"
if df then
dc=math.clamp((de.X-12)/322,1,1.25)
local dh=math.min(de.Y*.72,640)
q.Size=UDim2.fromOffset(math.floor((de.X-12)/dc),math.floor(dh/dc))
q.Position=UDim2.new(.5,0,1,-math.floor(dh/2)-4)else
dc=math.clamp((de.X-16)/636,1,1.25)
local dh,di=math.min(de.X-16,820),de.Y-12
q.Size=UDim2.fromOffset(math.floor(dh/dc),math.floor(di/dc))
q.Position=da and l.KeepInReach(da,l:FitScale())or UDim2.fromScale(.5,.5)end
l.RestAt=q.Position
r.Scale=l:FitScale()
l.Shape=dg
I.Visible=not df
local dh=0
if df then
local di=60
M.Position,M.Size=UDim2.new(0,10,1,-di-4),UDim2.new(1,-20,0,di-4)
M.ScrollingDirection=Enum.ScrollingDirection.X
N.Position,N.Size=UDim2.new(0,6,1,-di-6),UDim2.new(1,-12,0,di)
O.Position,O.Size=UDim2.fromOffset(0,8),UDim2.new(1,0,1,-di-18)
if not dd then
dd=d(a("Frame",{Name="Grabber",AnchorPoint=Vector2.new(.5,0),Position=UDim2.new(.5,0,0,6),Size=UDim2.fromOffset(34,4),BackgroundTransparency=.5,BorderSizePixel=0,ZIndex=22},s),{BackgroundColor3="Rim"})
ab(dd,2)end else
local di=a9.TopbarInset
local dj,dk=(de.X-q.Size.X.Offset*dc)/2,6
local dl=if di.Min.X>dj+20 then math.max(0,(di.Max.Y-dk)/dc-8)else 0
local dm=e.BrandHeight+2+dl
I.Position=UDim2.fromOffset(e.SidebarInset+8,10+dl)
M.Position,M.Size=UDim2.fromOffset(e.SidebarInset,dm),UDim2.new(0,e.SidebarWidth-e.SidebarInset*2,1,-dm-14)
M.ScrollingDirection=Enum.ScrollingDirection.Y
N.Position,N.Size=UDim2.fromOffset(8,8),UDim2.new(0,e.SidebarWidth-12,1,-16)
O.Position,O.Size=UDim2.fromOffset(e.SidebarWidth,0),UDim2.new(1,-e.SidebarWidth,1,0)
dh=math.max(0,math.ceil((di.Min.X-dj)/dc)-e.SidebarWidth-e.PagePadding)end
l.TitleIndent=dh
if dd then
dd.Visible=df end
for di,dj in ipairs{l.MinimizeButton,l.CustomizeButton}do
dj.Position=UDim2.new(1,dj.Position.X.Offset,0,df and 14 or 6)end
l.HeaderKey.Position=UDim2.new(1,-10,0,df and 17 or 9)
if l.ArrangeTabs then
l.ArrangeTabs()end end
local de=d(a("Frame",{Name="HeaderKey",AnchorPoint=Vector2.new(1,0),Position=UDim2.new(1,n and-10 or-14,0,14),Size=UDim2.fromOffset(e.HeaderButtons*e.HeaderButton-(n and 4 or 0),30),BackgroundTransparency=.88,BorderSizePixel=0,ZIndex=19},s),{BackgroundColor3="LensTint"})
ab(de,10)
d(a("UIStroke",{Transparency=.7},de),{Color="Rim"})
d(a("Frame",{Name="Split",Position=UDim2.new(.5,0,0,8),Size=UDim2.new(0,1,1,-16),BackgroundTransparency=.8,BorderSizePixel=0,ZIndex=20},de),{BackgroundColor3="Rim"})
l.HeaderKey=de
local df=cq(s,"Minimize",n and-8 or-14)
local dg=d(a("Frame",{Name="Bar",AnchorPoint=Vector2.new(.5,.5),Position=UDim2.fromScale(.5,.5),Size=UDim2.fromOffset(11,2),BorderSizePixel=0,ZIndex=21},df),{BackgroundColor3="TextPrimary"})
ab(dg,1)
df.MouseEnter:Connect(function()
h(dg,g.Hover,{Size=UDim2.fromOffset(13,2)})end)
df.MouseLeave:Connect(function()
h(dg,g.Leave,{Size=UDim2.fromOffset(11,2)})end)
df.MouseButton1Click:Connect(function()
f:Toggle(false)end)
local dh=cq(s,"Customize",(n and-8 or-14)-e.HeaderButton)
c8(dh,21)
dh.MouseButton1Click:Connect(function()
f:OpenCustomize()end)
l.MinimizeButton,l.CustomizeButton=df,dh
function l:OnThemeChanged()end
setmetatable(self,{__index=function(di,dj)
if dj~="KeybindFrame"or di.Unloaded then
return nil end
di.KeybindFrame=cy(p)
return rawget(di,"KeybindFrame")end})
function l:FitScale()
if n then
return dc*f.DPIScale end
local di=aH()
local dj=q.Size
local dk=math.min(1,di.X*e.ViewportFill/dj.X.Offset,di.Y*e.ViewportFill/dj.Y.Offset)
return math.max(.4,dk)*f.DPIScale end
function k:_rescale()
l.Arrange()
if l.Customizing then
return l.Customizing.Place(true)end
r.Scale=l:FitScale()
if not n then
q.Position=l.KeepInReach(q.Position,r.Scale)end end
ag.Start()
cA(l)
cB(l)
l.Pods={}
l.OpenAttachments=function()end
l.PinControl=function()end
cz(l)
l.OpenCursors=function()end
bc,bd=nil,nil
bR(p)
l.Arrange()
local function di()
bc,bd=nil,nil
k:_rescale()end
local dj=ba.CurrentCamera
if dj then
f:GiveSignal(dj:GetPropertyChangedSignal"ViewportSize":Connect(function()
di()
if l.OnViewportChanged then
l.OnViewportChanged()end end))end
f:GiveSignal(p:GetPropertyChangedSignal"AbsoluteSize":Connect(di))
if n then
f:GiveSignal(a9:GetPropertyChangedSignal"TopbarInset":Connect(di))end
f:GiveSignal(at.InputBegan:Connect(function(dk)
if not f.PlayerActed and q.Visible and aw(dk)then
local dl,dm,dn=dk.Position,q.AbsolutePosition,q.AbsoluteSize
f.PlayerActed=dl.X>=dm.X and dl.Y>=dm.Y and dl.X<=dm.X+dn.X and dl.Y<=dm.Y+dn.Y end
if at:GetFocusedTextBox()then
return end
local dl=cU(f.ToggleKeybind)
if dl and dk.KeyCode==dl and not l.Listening then
f:Toggle()end end))
function k:SetCornerRadius(dk)
f.CornerRadius=dk
t.Corner.CornerRadius=UDim.new(0,dk)
t.Specular.Size=UDim2.new(1,-dk*4,0,1)
t.Edge.SliceScale=math.max(dk,1)/e.SliceBaseRadius
v.CornerRadius=UDim.new(0,dk)
if l.Customizing then
l.Customizing.Corner(dk)end end
function k:SetFooter(dk)
Q.Text=dk
R()end
function k:SetTitle(dk)
K.Text=dk
l.RetitlePill(dk)end
function k:SetAlwaysOnTop(dk)
k.AlwaysOnTop=dk
p.DisplayOrder=dk and 1000 or 100 end
k._W=l
k.Holder=q
k.Main=s
function k:ShowSetup(dk)
if dk then
dk()else
f:Toggle(true)end end
if i.AutoShow then
f:Toggle(true)end
return k end
cA=function(i)
local j,k,l,m,n=i.Window,i.Sidebar,i.Content,i.DragLayer,i.Scale
local o=e.SidebarWidth-e.SidebarInset*2
local p
local function q()
return 1-(1-bW())*.6 end
local r=a("Frame",{Name="Indicator",BackgroundTransparency=1,Position=UDim2.fromOffset(1,0),Size=UDim2.new(1,-2,0,e.TabHeight-2),Visible=false,ZIndex=6},k)
local s=aX(r,11,6,true)
bi(s,7,28,28).Position=UDim2.new(0,e.RailX-1,.5,0)
local t=b.Grain(s,7,78,30,424,ay(0,1,.3,.9,1,.3),{ImageColor3="Accent",ImageTransparency=function()
return b.Faint(.25)end})
if t then
t.AnchorPoint=Vector2.new(1,.5)
t.Position=UDim2.new(1,i.Phone and-6 or-30,.5,0)end
local u=a6(r,s,bt.TabLens)
u.length=e.TabHeight-2
u:SetTarget(function()
local v=j.ActiveTab
if not v then
return 0 end
return(if p and p.tab==v then v.SlotY else v.Entry.Position.Y.Offset)+1 end)
local v,w,x
local function y()
if x then
return end
local z=a("Frame",{Name="DropSlot",BackgroundTransparency=1,Size=UDim2.new(1,0,0,e.TabHeight),ZIndex=5},k)
v=d(a("Frame",{AnchorPoint=Vector2.new(.5,.5),Position=UDim2.fromScale(.5,.5),Size=UDim2.fromScale(1,1),BackgroundTransparency=1,BorderSizePixel=0,ZIndex=5},z),{BackgroundColor3="LensTint"})
ab(v,e.TabRadius)
w=d(a("UIStroke",{Transparency=1},v),{Color="Rim"})
x=a6(z,v,bt.Slot)
x:SetTarget(function()
return p and p.tab.SlotY or 0 end)end
local function z(A)
if not A.Open or#A.Sections==0 then
return 0 end
return e.DrawerPadTop+#A.Sections*e.SubHeight+e.DrawerPadBottom end
local function A(B)
return e.DrawerPadTop+(B-1)*e.SubHeight+(e.SubHeight-e.BeadHeight)/2 end
local function B(C)
local D={Whole=true,at=0,speed=0,to=0,drawer=0,pace=0,drawerTo=0}
function D:Step(E)
if p and p.tab==C then
return false end
self.at,self.speed=aa.Solve(self.at,self.speed,self.to,af.Move,1,E)
self.drawer,self.pace=aa.Solve(self.drawer,self.pace,self.drawerTo,260,1,E)
if math.abs(self.at-self.to)+math.abs(self.drawer-self.drawerTo)>.3 or math.abs(self.speed)+math.abs(self.pace)>6 then
return true end
self.at,self.speed,self.drawer,self.pace=self.to,0,self.drawerTo,0
return false end
local E=ao()
function D:Render()
if p and p.tab==C then
return end
local F=math.floor(self.at+.5)
if i.Shape=="up"then
return E(C.Entry,"Position",UDim2.fromOffset(F,0))end
E(C.Entry,"Position",UDim2.new(.5,0,0,F))
local G=math.floor(self.drawer+.5)
E(C.Drawer,"Size",UDim2.new(1,0,0,G))
E(C.Entry,"Size",UDim2.new(1,0,0,e.TabHeight+G))end
function D:Go(F,G,H)
self.to,self.drawerTo=F,G
if H and(self.at~=F or self.drawer~=G)then
return aa.Wake(self)end
self.at,self.speed,self.drawer,self.pace=F,0,G,0 end
function D:Fresh()
E=ao()end
return D end
local C=nil
local D
local E=0
local function F(G,H)
local I=i.Holder.Size.X.Offset+k.Size.X.Offset
local J=#j.Tabs
E=math.floor(J<=5 and I/math.max(1,J)or math.max(58,I/5.35))
for K,L in ipairs(H or j.Tabs)do
L.SlotY=(K-1)*E
L.Entry.AnchorPoint,L.Entry.Size=Vector2.zero,UDim2.new(0,E,1,0)
L.Mover:Go(L.SlotY,0,G)
if not G then
L.Mover:Render()end end
k.CanvasSize=UDim2.fromOffset(J*E,0)
C=J*E
local K=table.find(H or j.Tabs,j.ActiveTab)
if not K then
return end
if not D then
D=bi(k,5,44,27)end
D.Visible=true
local L={Position=UDim2.fromOffset(math.floor((K-.5)*E),18)}
if G then
h(D,g.Move,L)else
D.Position=L.Position end
if p then
return end
local M={CanvasPosition=Vector2.new(math.clamp((K-.5)*E-I/2,0,math.max(0,J*E-I))*n.Scale,0)}
if G then
h(k,g.Move,M)else
k.CanvasPosition=M.CanvasPosition end end
local function G(H,I)
if i.Shape=="up"then
return F(H,I)end
local J=0
for K,L in ipairs(I or j.Tabs)do
local M,N=L.Mover,z(L)
L.SlotY=J
if M.to~=J or M.drawerTo~=N or not H then
M:Go(J,N,H)
if not H then
M:Render()end end
J+=e.TabHeight+N+e.TabGap end
local K=math.max(0,J-e.TabGap)
if K~=C then
C=K
k.CanvasSize=UDim2.fromOffset(0,K)end
if H then
u:Wake(.7)else
u:Snap()end end
local function H(I,J)
local K=I==j.ActiveTab
local function L(M,N,O)
if not J or M[N]~=O then
h(M,g.Hover,{[N]=O})end end
L(I.Label,"TextColor3",K and c.TextPrimary or c.TextSecondary)
I.Label.FontFace=K and ai.Bold or ai.Medium
L(I.Mark,I.MarkColor,K and aq()or c.Glyph)
if I.MarkTile then
L(I.MarkTile,"BackgroundTransparency",K and 1 or.9)end
for M,N in ipairs(I.ChevronParts)do
L(N,I.ChevronColor,K and c.TextSecondary or c.TextMuted)end
L(I.Hover,"BackgroundTransparency",1)end
local function I()
for J,K in ipairs(j.Tabs)do
H(K)end end
local function J(K)
K.EffectToken+=1
local L=K.EffectToken
K.Fold(true)
K.BuildDrawer()
for M,N in ipairs(K.Sections)do
local O=N.Label
O.TextTransparency=1
O.Position=UDim2.fromOffset(e.SubLabelX+8,0)
task.delay(.06+M*.035,function()
if K.EffectToken~=L then
return end
h(O,g.Enter,{TextTransparency=0,Position=UDim2.fromOffset(e.SubLabelX,0)})end)end
K.BeadBody.BackgroundTransparency=1
task.delay(.14,function()
if K.EffectToken~=L then
return end
h(K.BeadBody,g.Enter,{BackgroundTransparency=q()})end)end
local function K(L)
L.EffectToken+=1
L.Fold(false)
if not L.Bead then
return end
h(L.BeadBody,g.Exit,{BackgroundTransparency=1})
for M,N in ipairs(L.Sections)do
h(N.Label,g.Exit,{TextTransparency=1,Position=UDim2.fromOffset(e.SubLabelX,0)})end end
local L={Whole=true,at=0,speed=0,lag=0,lagSpeed=0,strip={}}
local function M(N,O,P)
local Q,R=i.Shape=="up",i.Holder.Size.Y.Offset+l.Size.Y.Offset
if Q~=L.flat then
L:Finish()end
L.flat,L.full=Q,Q and i.Holder.Size.X.Offset or R
local S,T,U=L.strip,nil,false
for V,W in ipairs(S)do
if W.Tab==O then
T,U=W.At,true
table.remove(S,V)
break end end
if not T then
local V=P>0 and N or O
T=P*(Q and L.full or math.min(R,V and V.Tall or R))end
for V,W in ipairs(S)do
W.At-=T end
if N then
table.insert(S,{Tab=N,At=-T})end
L.new,L.way,L.at=O,P,L.at+T
L.lag,L.lagSpeed=U and 0 or 1,0
L:Render()
aa.Wake(L)end
function L:Step(N)
self.at,self.speed=aa.Solve(self.at,self.speed,0,af.Move,1,N)
self.lag,self.lagSpeed=aa.Solve(self.lag,self.lagSpeed,0,af.Glide,1,N)
if math.abs(self.at)>.4 or self.lag>.01 or math.abs(self.speed)>8 then
return true end
self.at,self.speed,self.lag,self.lagSpeed=0,0,0,0
return false end
function L:Place(N,O,P,Q)
N.Page.Position=self.flat and UDim2.fromOffset(O,0)or UDim2.fromOffset(0,O)
if self.flat or i.Phone or not N.Left or not P then
return end
N.Left.Position,N.Right.Position=UDim2.fromOffset(0,P),UDim2.new(.5,e.ColumnGap/2,0,Q)end
function L:Render()
if not self.new then
return end
local N,O=math.floor(self.at+.5),self.way*self.lag
self:Place(self.new,N,math.floor(O*14+.5),math.floor(O*40+.5))
for P=#self.strip,1,-1 do
local Q=self.strip[P]
if math.abs(N+Q.At)>=self.full-1 or self.at==0 then
Q.Tab.Page.Visible=false
self:Place(Q.Tab,0,0,0)
table.remove(self.strip,P)else
self:Place(Q.Tab,N+Q.At)end end end
function L:Finish()
self.at,self.speed,self.lag,self.lagSpeed=0,0,0,0
self:Render()end
local function N(O,P,Q)
local R=O.ActiveSection
if R==P then
return end
O.ActiveSection=P
if not O.Bead then
return end
if R then
h(R.Label,g.Hover,{TextColor3=c.TextMuted})end
O.Bead:SetTarget(A(P.Index))
if Q then
P.Label.TextColor3=c.TextPrimary
O.Bead:Snap()else
h(P.Label,g.Hover,{TextColor3=c.TextPrimary})end end
local function O()
local P=k.CanvasPosition
return(i.Shape=="up"and P.X or P.Y)/n.Scale end
local function P(Q)
local R=k.Position
if i.Shape=="up"then
return Vector2.new(R.X.Offset+Q-O(),i.Holder.Size.Y.Offset+R.Y.Offset)end
return Vector2.new(R.X.Offset,R.Y.Offset+Q-O())end
local function Q(R)
if not x then
return end
if R then
x:Snap()end
h(v,R and g.Enter or g.Exit,{BackgroundTransparency=R and.94 or 1})
h(w,R and g.Enter or g.Exit,{Transparency=R and.55 or 1})end
local function R(S,T)
local U=0
for V,W in ipairs(T)do
local X=if i.Shape=="up"then E else e.TabHeight+e.TabGap+z(W)
if S<U+X/2 then
return V end
U+=X end
return#T+1 end
local S={Whole=true,x=0,y=0,vx=0,vy=0}
function S:Step(T)
local U=p
if not U then
return false end
local V,W=U.tab,i.Shape=="up"
if U.releasing then
local X=P(V.SlotY)
self.x,self.vx=aa.Solve(self.x,self.vx,X.X,af.Move,1,T)
self.y,self.vy=aa.Solve(self.y,self.vy,X.Y,af.Move,1,T)
if math.abs(X.X-self.x)+math.abs(X.Y-self.y)>.4 or math.abs(self.vx)+math.abs(self.vy)>8 then
return true end
U.releasing()
return false end
self.x,self.y=U.start.X+U.dx,U.start.Y+U.dy
local X=k.Position
local Y=W and i.Holder.Size.X.Offset+k.Size.X.Offset or i.Holder.Size.Y.Offset+k.Size.Y.Offset
local Z=W and self.x-X.X.Offset or self.y-X.Y.Offset
local _,da=W and E or e.TabHeight,math.max(0,(C or 0)-Y)
local db=if Z<16 then Z-16 elseif Z+_>Y-16 then Z+_-Y+16 else 0
local dc=O()
local dd=math.clamp(dc+math.clamp(db*12,-520,520)*T,0,da)
local de=db~=0 and math.abs(dd-dc)>.01
if de then
k.CanvasPosition=(W and Vector2.new(dd,0)or Vector2.new(0,dd))*n.Scale end
local df=W and math.abs(U.dy)>90 or not W and self.x-X.X.Offset>o*.75
local dg=cS(U.first,V)
local dh=df and U.slot0 or R(Z+dd,dg)
if dh~=U.slot then
U.slot=dh
table.insert(dg,dh,V)
U.order=dg
G(true,dg)
ad"Tick"end
return de end
function S:Render()
if not p then
return end
p.tab.Entry.Position=UDim2.fromOffset(math.floor(self.x+p.width/2+.5),math.floor(self.y+.5))
u:Wake(.1)
if x then
x:Wake(.1)end end
local function T(U)
if p then
return end
i:ClosePopup()
i:HideTooltip()
local V,W=i.Shape=="up",U.Open
if W then
U.Open=false
U.EffectToken+=1
U.Fold(false)end
if U.Bead then
U.BeadBody.BackgroundTransparency=1
for X,Y in ipairs(U.Sections)do
Y.Label.TextTransparency=1 end end
local X=P(V and U.Entry.Position.X.Offset or U.Entry.Position.Y.Offset)
local Y=V and E or o
p={tab=U,width=Y,wasOpen=W,start=X,dx=0,dy=0,first=table.clone(j.Tabs),order=j.Tabs,began=os.clock()}
p.slot0=table.find(j.Tabs,U)
p.slot=p.slot0
S.x,S.y,S.vx,S.vy=X.X,X.Y,0,0
U.Entry.Parent,U.Entry.AnchorPoint=m,Vector2.new(.5,0)
U.Entry.Size=UDim2.fromOffset(Y,V and i.Holder.Size.Y.Offset*k.Size.Y.Scale+k.Size.Y.Offset or e.TabHeight)
U.Drawer.Size=UDim2.new(1,0,0,0)
U.Entry.Position=UDim2.fromOffset(X.X+Y/2,X.Y)
U.EntryScale=U.EntryScale or a("UIScale",{Scale=1},U.Entry)
U.LiftShadow=U.LiftShadow or a4(U.Entry,14,1,8)
h(U.EntryScale,g.Enter,{Scale=e.LiftScale})
h(U.LiftShadow,g.Enter,{ImageTransparency=.35})
U.LiftRim=U.LiftRim or d(a("UIStroke",{ApplyStrokeMode=Enum.ApplyStrokeMode.Border,Transparency=1},U.Button),{Color="Rim"})
h(U.LiftRim,g.Enter,{Transparency=.35})
h(U.Label,g.Hover,{TextColor3=c.TextPrimary})
h(U.Mark,g.Hover,{[U.MarkColor]=c.Accent})
U.Button.BackgroundColor3=aU(.3)
h(U.Button,g.Press,{BackgroundTransparency=.04})
u:SetPressed(false)
k.ScrollingEnabled=false
if not V then
y()
if j.ActiveTab~=U then
Q(true)end end
ad"Press"
G(true)
aa.Wake(S)end
local function U(V,W,X)
local Y=p
if not Y then
return end
local Z=Y.tab
if X then
Y.order=Y.first
G(true,Y.order)end
local function _()
if p~=Y then
return end
p=nil
local da=Y.order~=j.Tabs
if da then
da=false
for db,dc in ipairs(Y.order)do
da=da or j.Tabs[db]~=dc end end
j.Tabs=Y.order
Z.Entry.Parent,Z.Entry.AnchorPoint=k,i.Shape=="up"and Vector2.zero or Vector2.new(.5,0)
Z.Mover:Fresh()
Z.Mover:Go(Z.SlotY,0)
Z.Mover:Render()
h(Z.EntryScale,g.Move,{Scale=1})
h(Z.LiftShadow,g.Move,{ImageTransparency=1})
h(Z.Button,g.Move,{BackgroundTransparency=1}).Completed:Connect(function()
if not(p and p.tab==Z)then
Z.Button.BackgroundColor3=c.LensTint end end)
h(Z.LiftRim,g.Move,{Transparency=1})
Q(false)
k.ScrollingEnabled=true
if Y.wasOpen and j.ActiveTab==Z and#Z.Sections>0 then
Z.Open=true
J(Z)end
G(not V)
I()
if not da then
return end
local db=j:GetTabOrder()
if j.OnTabOrderChanged then
return task.spawn(j.OnTabOrderChanged,db)end
ak.TabOrder[i.Info.Title]=db
aY()end
if V then
return _()end
if Y.releasing then
return end
Y.releasing=_
W=W/n.Scale
S.vx,S.vy=math.clamp(W.X,-900,900),math.clamp(W.Y,-900,900)
ad"ToggleOff"
aa.Wake(S)end
i.EndTabDrag=function()
U(true)end
local V=false
local function W()
local X=ak.TabOrder[i.Info.Title]
if V or typeof(X)~="table"then
return end
V=true
task.defer(function()
V=false
if not f.Unloaded and not j.OnTabOrderChanged and not j.Ordered then
j:_order(X)end end)end
function j:AddTab(X,Y,Z)
if typeof(X)=="table"then
Y,Z,X=X.Icon,X.Description,X.Name end
local _=b0(i)
_.Name=X
local da=setmetatable({Name=X,Description=Z,Sections={},Open=false,EffectToken=0,SlotY=0,CardOrder=0},_.Meta)
da.Host=_
local function db()
return j.ActiveTab==da end
local dc=a("Frame",{Name="Tab_"..X,AnchorPoint=Vector2.new(.5,0),BackgroundTransparency=1,Size=UDim2.new(1,0,0,e.TabHeight),ZIndex=10},k)
local dd=d(a("TextButton",{Name="Button",Text="",AutoButtonColor=false,BackgroundTransparency=1,BorderSizePixel=0,Size=UDim2.new(1,0,0,e.TabHeight),ZIndex=10},dc),{BackgroundColor3="LensTint"})
ab(dd,e.TabRadius)
local de=dd
local function df()
return db()and aq()or c.Glyph end
local dg,dh=cm(Y),nil
if not dg then
dh=a7(Y,X)
dg=dh and aJ()end
if dg then
da.IconImage=d(a("ImageLabel",{Name="Icon",AnchorPoint=Vector2.new(.5,.5),Position=UDim2.new(0,e.RailX,.5,0),Size=UDim2.fromOffset(e.IconSize+2,e.IconSize+2),BackgroundTransparency=1,Image=dg,ImageRectOffset=dh or Vector2.zero,ImageRectSize=dh and Vector2.new(ar,ar)or Vector2.zero,ScaleType=Enum.ScaleType.Fit,ZIndex=11},dd),{ImageColor3=df})
da.Mark,da.MarkColor=da.IconImage,"ImageColor3"else
da.MarkTile=d(a("Frame",{Name="Icon",AnchorPoint=Vector2.new(.5,.5),Position=UDim2.new(0,e.RailX,.5,0),Size=UDim2.fromOffset(22,22),BorderSizePixel=0,ZIndex=11},dd),{BackgroundColor3="LensTint",BackgroundTransparency=function()
return db()and 1 or.9 end})
ab(da.MarkTile,7)
da.Mark,da.MarkColor=d(ae(da.MarkTile,{Text=b.Initial(X),TextSize=12,TextXAlignment=Enum.TextXAlignment.Center,TextTruncate=Enum.TextTruncate.None,Size=UDim2.fromScale(1,1),ZIndex=12},true),{TextColor3=df}),"TextColor3"end
da.Label=d(ae(dd,{Name="Label",Text=X,TextSize=14,Position=UDim2.fromOffset(e.IconX+e.IconSize+12,0),Size=UDim2.new(1,-(e.IconX+e.IconSize+12+28),1,0),ZIndex=11}),{TextColor3=function()
return db()and c.TextPrimary or c.TextSecondary end,FontFace=function()
return db()and ai.Bold or ai.Medium end})
da.Fold,da.Chevron,da.ChevronParts,da.ChevronColor=bF(dd,11,function()
return db()and c.TextSecondary or c.TextMuted end)
da.Chevron.Visible=false
local di=a("Frame",{Name="Drawer",BackgroundTransparency=1,ClipsDescendants=true,Position=UDim2.fromOffset(0,e.TabHeight),Size=UDim2.new(1,0,0,0),ZIndex=10},dc)
da.Entry,da.Button,da.Hover,da.Drawer=dc,dd,de,di
local dj,dk,dl,dm
local dn=0
if i.Phone then
Z=nil end
_:Mount(function()
dj=a("Frame",{Name="Page_"..X,BackgroundTransparency=1,Size=UDim2.fromScale(1,1),Visible=j.ActiveTab==da,ZIndex=5})
local dp=a("Frame",{Name="Header",BackgroundTransparency=1,Active=true,Size=UDim2.new(1,0,0,e.PageHeaderHeight),ZIndex=5},dj)
i:BindDrag(dp)
da.PageTitle=d(ae(dp,{Name="Title",Text=X,TextSize=20,Position=UDim2.fromOffset(e.PagePadding+4,Z and 12 or 0),Size=UDim2.new(1,-(e.PagePadding+e.HeaderReserve),0,Z and 24 or e.PageHeaderHeight),ZIndex=6}),{TextColor3="TextPrimary"})
if i.Phone then
i.PlaceTitle(da)end
if Z then
d(ae(dp,{Text=Z,FontFace=ah,TextSize=12,Position=UDim2.fromOffset(e.PagePadding+4,36),Size=UDim2.new(1,-(e.PagePadding+e.HeaderReserve),0,16),ZIndex=6}),{TextColor3="TextMuted"})end
dk=a("ScrollingFrame",{Name="Scroller",BackgroundTransparency=1,BorderSizePixel=0,Position=UDim2.fromOffset(0,e.PageHeaderHeight),Size=UDim2.new(1,-4,1,-e.PageHeaderHeight),CanvasSize=UDim2.new(),AutomaticCanvasSize=Enum.AutomaticSize.Y,ScrollBarThickness=3,ScrollBarImageTransparency=.6,ScrollingDirection=Enum.ScrollingDirection.Y,ZIndex=5},dj)
d(dk,{ScrollBarImageColor3="Glyph"})
a("UIPadding",{PaddingTop=UDim.new(0,2),PaddingBottom=UDim.new(0,e.PagePadding),PaddingLeft=UDim.new(0,e.PagePadding),PaddingRight=UDim.new(0,e.PagePadding-4)},dk)
a("UIListLayout",{Padding=UDim.new(0,e.ColumnGap),SortOrder=Enum.SortOrder.LayoutOrder},dk)
local dq=a("Frame",{Name="Columns",BackgroundTransparency=1,Size=UDim2.new(1,0,0,0),AutomaticSize=Enum.AutomaticSize.Y,LayoutOrder=2},dk)
local function dr(ds)
local dt=a("Frame",{Name=ds,BackgroundTransparency=1,Position=UDim2.new(ds=="Left"and 0 or.5,ds=="Left"and 0 or e.ColumnGap/2,0,0),Size=UDim2.new(.5,-e.ColumnGap/2,0,0),AutomaticSize=Enum.AutomaticSize.Y},dq)
a("UIListLayout",{Padding=UDim.new(0,e.ColumnGap),SortOrder=Enum.SortOrder.LayoutOrder},dt)
return dt end
dl,dm=dr"Left",dr"Right"
da.Columns,da.Left,da.Right=dq,dl,dm
if i.Phone then
i.ArrangeColumns(da)end
da.Page,da.Scroller=dj,dk
dk:GetPropertyChangedSignal"CanvasPosition":Connect(function()
if os.clock()<dn or#da.Sections==0 then
return end
local ds,dt=dk.AbsolutePosition.Y,n.Scale
local du=da.Sections[1]
local dv=du.Box.Card.AbsolutePosition.Y
for dw,dx in ipairs(da.Sections)do
local dy=if dx==da.Sections[1]then dv else dx.Box.Card.AbsolutePosition.Y
if(dy-ds)/dt<=48 and dy>=dv then
du,dv=dx,dy end end
N(da,du,false)end)end)
_.Attach=function()
dj.Parent=l end
local function dp(dq)
local dr=(dq.Box.Card.AbsolutePosition.Y-dk.AbsolutePosition.Y)/n.Scale+dk.CanvasPosition.Y-2
local ds=math.max(0,dk.AbsoluteCanvasSize.Y/n.Scale-dk.AbsoluteSize.Y/n.Scale)
dn=os.clock()+g.Move.Time+.05
h(dk,g.Move,{CanvasPosition=Vector2.new(0,math.clamp(dr,0,ds))})end
function da:Show()
if p then
return end
i:ClosePopup()
i:HideTooltip()
if j.ActiveTab==da then
if#da.Sections>0 and not i.Phone then
da.Open=not da.Open
if da.Open then
J(da)else
K(da)end
G(true)end
return end
local dq=j.ActiveTab
al.Release()
if dq and dq.Host.Built then
dq.Tall=e.PageHeaderHeight+dq.Scroller.AbsoluteCanvasSize.Y/n.Scale+10 end
_.Scope.hidden=false
_:Build()
cP(_.Scope)
_:CatchUp()
j.ActiveTab=da
ad"Tab"
for dr,ds in ipairs(j.Tabs)do
if ds~=da and ds.Open then
ds.Open=false
K(ds)end end
if dq then
dq.Host.Scope.hidden=true end
dj.Visible=true
M(dq and dq.Host.Built and dq or nil,da,dq and table.find(j.Tabs,da)<table.find(j.Tabs,dq)and-1 or 1)
if#da.Sections>0 and not i.Phone then
da.Open=true
J(da)end
G(true)
if dq then
H(dq)end
H(da)end
dd.MouseEnter:Connect(function()
if j.ActiveTab~=da and not p then
h(de,g.Hover,{BackgroundTransparency=.94})
h(da.Label,g.Hover,{TextColor3=c.TextPrimary})end end)
dd.MouseLeave:Connect(function()
if p and p.tab==da then
return end
h(de,g.Leave,{BackgroundTransparency=1})
if j.ActiveTab~=da then
h(da.Label,g.Leave,{TextColor3=c.TextSecondary})end
u:SetPressed(false)end)
dd.MouseButton1Down:Connect(function()
if j.ActiveTab==da and not p then
u:SetPressed(true)end
_:Build()end)
dd.MouseButton1Up:Connect(function()
u:SetPressed(false)end)
dd.MouseButton1Click:Connect(function()
if da.SuppressClick then
da.SuppressClick=false
return end
da:Show()end)
dd.InputBegan:Connect(function(dq)
if not aw(dq)or p then
return end
da.SuppressClick=false
local dr,ds=dq.UserInputType==Enum.UserInputType.Touch,dq.Position
local dt,du,dv=false,false,nil
local function dw()
if p or du or f.Unloaded or#j.Tabs<2 then
return end
dt,da.SuppressClick=true,true
T(da)end
if dr then
dv=task.delay(e.DragHold,dw)end
aB(dq,function(dx)
local dy=dx-ds
if not dt and not du and dy.Magnitude>=e.DragSlop then
if dr then
du=true else
dw()end end
if not dt or not p or p.releasing then
return end
p.dx,p.dy=dy.X/n.Scale,dy.Y/n.Scale
aa.Wake(S)end,function(dx,dy)
if dv then
pcall(task.cancel,dv)end
if not dt or not p then
return end
local dz=p.slot==p.slot0 and os.clock()-p.began<.25
U(dz,dx,dy)
if dz and not dy then
da:Show()end end)end)
local function dq(dr)
local ds=a("TextButton",{Name="Sub_"..dr.Name,Text="",AutoButtonColor=false,BackgroundTransparency=1,Position=UDim2.fromOffset(0,e.DrawerPadTop+(dr.Index-1)*e.SubHeight),Size=UDim2.new(1,0,0,e.SubHeight),ZIndex=11},di)
dr.Label=d(ae(ds,{Name="Label",Text=dr.Title,FontFace=ah,TextSize=13,TextTransparency=da.Open and 0 or 1,Position=UDim2.fromOffset(e.SubLabelX,0),Size=UDim2.new(1,-(e.SubLabelX+8),1,0),ZIndex=12}),{TextColor3=function()
return da.ActiveSection==dr and c.TextPrimary or c.TextMuted end})
ds.MouseEnter:Connect(function()
if da.ActiveSection~=dr then
h(dr.Label,g.Hover,{TextColor3=c.TextSecondary})end end)
ds.MouseLeave:Connect(function()
if da.ActiveSection~=dr then
h(dr.Label,g.Leave,{TextColor3=c.TextMuted})end end)
ds.MouseButton1Click:Connect(function()
N(da,dr,false)
dp(dr)end)end
local function dr()
local ds=a("Frame",{Name="Bead",BackgroundTransparency=1,Position=UDim2.fromOffset(e.SubLabelX-12,0),Size=UDim2.new(1,12-e.SubLabelX,0,e.BeadHeight),ZIndex=11},di)
local dt=aX(ds,8,11)
d(dt,{BackgroundTransparency=function()
return da.Open and q()or 1 end})
return ds,dt end
function da.BuildDrawer()
if da.Bead then
return end
local ds,dt=dr()
da.BeadBody=dt
da.Bead=a6(ds,da.BeadBody,bt.Bead)
for du,dv in ipairs(da.Sections)do
dq(dv)end
if da.ActiveSection then
da.Bead:SetTarget(A(da.ActiveSection.Index))
da.Bead:Snap()end end
local function ds(dt,du)
local dv=#da.Sections+1
local dw={Name=dt,Title=dt,Index=dv,Box=du}
table.insert(da.Sections,dw)
if dv==1 then
da.Chevron.Visible=not i.Phone end
if not da.ActiveSection then
da.ActiveSection=dw end
if da.Bead then
dq(dw)end
if j.ActiveTab==da and not da.Open and not i.Phone then
da.Open=true
da.BuildDrawer()
da.Fold(true)
da.BeadBody.BackgroundTransparency=q()
for dx,dy in ipairs(da.Sections)do
dy.Label.TextTransparency=0 end end
if i.Shape~="up"then
G(false)end
return dw end
local function dt()
da.CardOrder+=1
return da.CardOrder end
function da:AddLeftGroupbox(du,dv,dw)
local dx=b5(i,_,function()
return dl end,du,dv,dt(),dw)
ds(du,dx)
return dx end
function da:AddRightGroupbox(du,dv,dw)
local dx=b5(i,_,function()
return dm end,du,dv,dt(),dw)
ds(du,dx)
return dx end
local function du(dv,dw)
local dx=cx(i,_,dv,dt())
local dy=ds(dw or"Tabbox",dx)
local dz=dx.AddTab
function dx:AddTab(dA)
local dB=dz(dx,dA)
if not dw then
local dC={}
for dD,dE in ipairs(dx.Tabs)do
table.insert(dC,dE.Name)end
dy.Title=table.concat(dC," / ")
if dy.Label then
dy.Label.Text=dy.Title end end
return dB end
return dx end
function da:AddLeftTabbox(dv)
return du(function()
return dl end,dv)end
function da:AddRightTabbox(dv)
return du(function()
return dm end,dv)end
local dv,dw
local function dx(dy)
local function dz()
return if dv.IsNormal then aV()else c.Warning end
if not dw then
if dy.Visible==false then
return end
local dA=a("Frame",{Name="WarningBox",Size=UDim2.new(1,0,0,0),AutomaticSize=Enum.AutomaticSize.Y,LayoutOrder=1,Visible=false},dk)
d(bB(dA,e.CardRadius),{Color=dz,Transparency=function()
return.6 end})
local dB=a("Frame",{BackgroundTransparency=1,Size=UDim2.new(1,0,0,0),AutomaticSize=Enum.AutomaticSize.Y},dA)
a("UIPadding",{PaddingTop=UDim.new(0,11),PaddingBottom=UDim.new(0,12),PaddingLeft=UDim.new(0,52),PaddingRight=UDim.new(0,14)},dB)
aZ(dB,2)
local dC=d(a("Frame",{Name="Tile",BackgroundTransparency=.8,BorderSizePixel=0,Position=UDim2.fromOffset(12,12),Size=UDim2.fromOffset(28,28),ZIndex=3},dA),{BackgroundColor3=dz})
ab(dC,8)
dw={Box=dA,Tile=dC}
dw.Title=d(ae(dB,{TextSize=14,Size=UDim2.new(1,0,0,18),LayoutOrder=1}),{TextColor3="TextPrimary"})
dw.Text=d(ae(dB,{FontFace=ah,TextSize=13,RichText=true,TextWrapped=true,TextTruncate=Enum.TextTruncate.None,TextYAlignment=Enum.TextYAlignment.Top,Size=UDim2.new(1,0,0,0),AutomaticSize=Enum.AutomaticSize.Y,LayoutOrder=2}),{TextColor3="TextSecondary"})end
local dA=if dy.IsNormal then"info"else"triangle-alert"
if dw.Name~=dA then
dw.Name=dA
if dw.Sign then
dw.Sign:Destroy()end
dw.Sign=aD(dw.Tile,dA,nil,17,4)
if dw.Sign then
dw.Sign.Position=UDim2.fromScale(.5,.5)
d(dw.Sign,{ImageColor3=dz})else
dw.Sign=d(ae(dw.Tile,{Text=dy.IsNormal and"i"or"!",TextSize=15,TextXAlignment=Enum.TextXAlignment.Center,Size=UDim2.fromScale(1,1),ZIndex=4}),{TextColor3=dz})end
dw.Tile.BackgroundColor3=dz()
dw.Box:FindFirstChildOfClass"UIStroke".Color=dz()end
dw.Box.Visible=dy.Visible~=false
dw.Title.Text=dy.Title or"Notice"
dw.Text.Text=dy.Text or""end
function da:UpdateWarningBox(dy)
local dz=dv~=nil
dv=bP(dv or{},dy)
dv.Visible=(dy or{}).Visible
if _.Built then
dx(dv)elseif not dz then
_:Mount(function()
dx(dv)end)end end
function da:SelectSection(dy)
for dz,dA in ipairs(da.Sections)do
if dA.Name==dy then
_:Build()
N(da,dA,false)
dp(dA)
return end end end
da.Mover=B(da)
table.insert(j.Tabs,da)
W()
if not j.ActiveTab then
j.ActiveTab=da
_.Scope.hidden=false
_:Schedule()
r.Visible=i.Shape~="up"end
if i.Shape=="up"then
i.DressTab(da)end
G(false)
H(da,true)
return da end
function i.DressTab(X)
local Y=i.Shape=="up"
local Z,_=X.Button:FindFirstChild"Icon",X.Label
X.Button.Size=Y and UDim2.fromScale(1,1)or UDim2.new(1,0,0,e.TabHeight)
if Z then
Z.Position=Y and UDim2.new(.5,0,0,18)or UDim2.new(0,e.RailX,.5,0)end
aS[_],_.TextSize=nil,Y and 11 or 14
if not Y then
aT(_)end
_.TextXAlignment=Y and Enum.TextXAlignment.Center or Enum.TextXAlignment.Left
_.Position=Y and UDim2.fromOffset(1,34)or UDim2.fromOffset(e.IconX+e.IconSize+12,0)
_.Size=Y and UDim2.new(1,-2,0,15)or UDim2.new(1,-(e.IconX+e.IconSize+12+20),1,0)
if not Y then
X.Entry.AnchorPoint=Vector2.new(.5,0)end end
function i.ArrangeColumns(X)
local Y=X.Columns
if not Y then
return end
local Z,_=i.Shape=="up",Y:FindFirstChildOfClass"UIListLayout"
if Z and not _ then
a("UIListLayout",{Padding=UDim.new(0,e.ColumnGap),SortOrder=Enum.SortOrder.LayoutOrder},Y)elseif _ and not Z then
_:Destroy()end
for da,db in ipairs{"Left","Right"}do
local dc=Y[db]
dc.LayoutOrder=da
dc.Size=Z and UDim2.fromScale(1,0)or UDim2.new(.5,-e.ColumnGap/2,0,0)
dc.Position=Z and UDim2.new()or UDim2.new(da==1 and 0 or.5,da==1 and 0 or e.ColumnGap/2,0,0)end end
function i.PlaceTitle(X)
local Y=e.PagePadding+4+(i.TitleIndent or 0)
X.PageTitle.Position=UDim2.fromOffset(Y,0)
X.PageTitle.Size=UDim2.new(1,-(Y+e.HeaderReserve),0,e.PageHeaderHeight)end
function i.ArrangeTabs()
if p then
i.EndTabDrag()end
local X=i.Shape=="up"
r.Visible=not X and j.ActiveTab~=nil
if D then
D.Visible=X end
for Y,Z in ipairs(j.Tabs)do
i.DressTab(Z)
Z.Mover:Fresh()
if rawget(Z,"Columns")then
i.ArrangeColumns(Z)end
if rawget(Z,"PageTitle")then
i.PlaceTitle(Z)end end
G(false)end
function j:GetTabOrder()
local X={}
for Y,Z in ipairs(j.Tabs)do
X[Y]=Z.Name end
return X end
function j:SetTabOrder(X)
j.Ordered=true
j:_order(X)end
function j:_order(X)
if p then
return end
local Y,Z,_={},{},{}
for da,db in ipairs(j.Tabs)do
Y[db.Name]=db end
for da,db in ipairs(X)do
local dc=Y[db]
if dc and not _[dc]then
table.insert(Z,dc)
_[dc]=true end end
for da,db in ipairs(j.Tabs)do
if not _[db]then
table.insert(Z,db)end end
j.Tabs=Z
G(true)end end
do
local i={Tuck={Length=62,Depth=9,Radius=5,Join=9},Rest={Length=104,Depth=40,Radius=15,Join=13},ListWidth=188,ListHead=44,ListFoot=42,ListRow=34,ListRadius=18,ListJoin=16,FloatHeight=42,Magnet=72,Catch=30,Pull=74,TuckAfter=4}
local j={Tuck={Length=66,Depth=11,Radius=6,Join=10},Rest={Length=110,Depth=44,Radius=16,Join=14},ListWidth=196,ListHead=46,ListFoot=38,ListRow=44,ListRadius=18,ListJoin=16,FloatHeight=46,Magnet=72,Catch=34,Pull=84,TuckAfter=4}
local k,l,m,n=aN,aI,a5,ax
local o={"Top","Right","Bottom","Left"}
local p=ae
local q=.35
local r=.15
cB=function(s)
local function t(u,v)
return p(u,v,true)end
local u,v,w,x=s.Window,s.Holder,s.Scale,s.Info
local y=x.BubbleText or((x.Title~=""and x.Title)or"Menu")
local z=if f.IsMobile then j else i
local A=false
local B=0
local C
local function D()
local E={mode="Hidden",docked=true,s=0,sGoal=0,sSpeed=0}
local F=a("ScreenGui",{Name="FishyUIPill",ResetOnSpawn=false,IgnoreGuiInset=true,ScreenInsets=Enum.ScreenInsets.None,ClipToDeviceSafeArea=false,ZIndexBehavior=Enum.ZIndexBehavior.Sibling,DisplayOrder=s.ScreenGui.DisplayOrder+1},nil)
local G=a("Frame",{Name="Bubble",BackgroundTransparency=1,Visible=false},F)
local H=a4(G,17,"ShadowTransparency",1)
local I=a("Frame",{Name="Body",BackgroundColor3=Color3.new(1,1,1),BorderSizePixel=0,Size=UDim2.fromScale(1,1),ZIndex=2},G)
local J=ao()
local K=ab(I,z.Rest.Radius)
d(a("UIGradient",{Rotation=90},I),{Color=bz})
local L=bx(I,z.Rest.Radius,.8,3)
local M=d(a("UIStroke",{Transparency=bf()},I),{Color="Rim"})
local N={}
for O=1,2 do
N[O]=bh(G,3)
N[O].size=0 end
local O=a("Frame",{Name="Clip",BackgroundTransparency=1,ClipsDescendants=true,Size=UDim2.fromScale(1,1),ZIndex=4},G)
local P=a("Frame",{Name="Inner",BackgroundTransparency=1,Size=UDim2.fromScale(1,1)},O)
local function Q(R)
local S=a("Frame",{Name="Signal",BackgroundTransparency=1,AnchorPoint=Vector2.new(.5,.5),Size=UDim2.fromOffset(11,11),ZIndex=5},R)
local T={}
for U=0,2 do
for V=0,U do
T[#T+1]={Column=U,Frame=a("Frame",{BorderSizePixel=0,Position=UDim2.fromOffset(U*4,8-V*4),Size=UDim2.fromOffset(3,3),ZIndex=5},S)}end end
local U
local function V(W)
for X,Y in ipairs(T)do
local Z=Y.Column<(U or 0)
local _,da=if Z then ag.StrengthColor(U)else c.Glyph,Z and 0 or.65
if W then
h(Y.Frame,g.Leave,{BackgroundColor3=_,BackgroundTransparency=da})else
Y.Frame.BackgroundColor3,Y.Frame.BackgroundTransparency=_,da end end end
return S,function(W,X)
if W==U and not X then
return end
local Y=U~=nil and not X
U=W
V(Y)end end
local R=a("Frame",{Name="Face",BackgroundTransparency=1,AnchorPoint=Vector2.new(.5,.5),Position=UDim2.fromScale(.5,.5),Size=UDim2.fromScale(1,1),ZIndex=5},P)
local S=bi(R,5,28,28)
local T=d(a("ImageLabel",{Name="Icon",BackgroundTransparency=1,AnchorPoint=Vector2.new(.5,.5),Size=UDim2.fromOffset(18,18),ScaleType=Enum.ScaleType.Fit,ZIndex=6},R),{ImageColor3=aq})
local U=d(t(R,{Name="Letter",Text="",TextSize=14,AnchorPoint=Vector2.new(.5,.5),Size=UDim2.fromOffset(24,20),TextXAlignment=Enum.TextXAlignment.Center,ZIndex=6}),{TextColor3=aq})
local V=a("Frame",{Name="Stats",BackgroundTransparency=1,AnchorPoint=Vector2.new(.5,.5),Position=UDim2.fromScale(.5,.5),Size=UDim2.fromScale(1,1),ZIndex=5},R)
local W,X=Q(V)
local Y=d(t(V,{Name="Ping",Text="--",TextSize=13,AnchorPoint=Vector2.new(.5,.5),Size=UDim2.fromOffset(36,16),TextXAlignment=Enum.TextXAlignment.Center,TextTruncate=Enum.TextTruncate.None,ZIndex=5}),{TextColor3="TextPrimary"})
local Z=d(t(R,{Name="Label",Text=y,TextSize=14,AnchorPoint=Vector2.new(0,.5),Position=UDim2.new(0,45,.5,0),Size=UDim2.new(1,-116,0,20),Visible=false,ZIndex=5}),{TextColor3="TextPrimary"})
local _,da
local function db()
_=math.min(180,math.ceil(ap(y,14,Enum.Font.GothamBold)/aF()*1.06)+4)
da=45+_+14+11+8+34+8 end
db()
local dc=a("Frame",{Name="Sliver",BackgroundTransparency=1,Position=UDim2.fromScale(.5,.5),Visible=false,ZIndex=5},P)
local dd={}
local function de(df,dg,dh)
dd[df]={Frame=dg,Scale=a("UIScale",{Scale=dh},dg),Small=dh,On=false,Token=0}end
de("Full",R,0)
de("Stats",V,0)
de("Tuck",dc,0)
local function df(dg,dh,di)
local dj=dd[dg]
if not dj or dh==dj.On then
return end
dj.On=dh
dj.Token+=1
local dk=dj.Token
if not G.Visible then
h(dj.Scale,g.Now,{Scale=dh and 1 or dj.Small})
dj.Frame.Visible=dh elseif not dh then
h(dj.Scale,g.Press,{Scale=dj.Small})
task.delay(g.Press.Time,function()
if dk==dj.Token then
dj.Frame.Visible=false end end)else
task.delay(di and g.Press.Time or 0,function()
if dk~=dj.Token then
return end
dj.Frame.Visible=true
h(dj.Scale,g.Enter,{Scale=1})end)end end
local dg={}
for dh=1,3 do
dg[dh]=a("Frame",{AnchorPoint=Vector2.new(.5,.5),BorderSizePixel=0,Size=UDim2.fromOffset(3,3),ZIndex=5},dc)
ab(dg[dh],1)end
local dh=a("TextButton",{Name="Hitbox",Text="",AutoButtonColor=false,BackgroundTransparency=1,ZIndex=6},G)
local function di()
local dj=u.ActiveTab
local dk=dj and dj.IconImage
J(T,"Visible",dk~=nil)
J(U,"Visible",dk==nil)
if dk then
J(T,"Image",dk.Image)
J(T,"ImageRectOffset",dk.ImageRectOffset)
J(T,"ImageRectSize",dk.ImageRectSize)else
J(U,"Text",b.Initial(dj and dj.Name or y))end end
local dj
local function dk(dl)
local dm=ag.Strength(ag.Ping)
local dn=ag.Ping and tostring(math.floor(ag.Ping+.5))or"--"
if E.mode=="Tuck"then
if dm~=E.sliverShown or dl then
E.sliverShown=dm
for dp,dq in ipairs(dg)do
dq.BackgroundColor3=if dp<=math.max(1,dm)then ag.StrengthColor(dm)else c.Glyph
dq.BackgroundTransparency=dp<=math.max(1,dm)and 0 or.6 end end
return end
X(dm,dl)
if Y.Text~=dn then
Y.Text=dn end
if dj and E.mode=="List"then
dj.Refresh(dm,dn,dl)end end
d(dc,{BackgroundColor3=function()
task.defer(function()
if not f.Unloaded and G.Visible then
dk(true)end end)
return aV()end})
local dl,dm=Vector2.new(1,1),{0,0,0,0}
local function dn()
dl=F.AbsoluteSize
local dp,dq=s.ScreenGui.AbsolutePosition,F.AbsolutePosition
local dr=dq+dl-(dp+s.ScreenGui.AbsoluteSize)
dm={dp.Y-dq.Y-10,dr.X-10,dr.Y-10,dp.X-dq.X-10}
for ds,dt in ipairs(dm)do
dm[ds]=math.max(0,dt)end end
local function dp(dq)
return if dq%2==1 then dl.X else dl.Y end
local function dq(dr)
if dr==k then
return 0 end
if dr==l then
return dl.X end
if dr==m then
return dl.X+dl.Y end
return dl.X*2+dl.Y end
local function dr()
return(dl.X+dl.Y)*2 end
local function ds(dt)
dt=dt%dr()
for du=n,l,-1 do
if dt>=dq(du)then
return du,dt-dq(du)end end
return k,dt end
local function dt(du)
local dv,dw=math.clamp(du.X,0,dl.X),math.clamp(du.Y,0,dl.Y)
local dx={dw,dl.X-dv,dl.Y-dw,dv}
local dy=k
for dz=2,4 do
if dx[dz]<dx[dy]then
dy=dz end end
local dz=({dv,dw,dl.X-dv,dl.Y-dw})[dy]
return dq(dy)+dz,dx[dy],dy end
local function du(dv,dw)
local dx=dr()
return dv+math.floor((dw-dv)/dx+.5)*dx end
local function dv(dw)
local dx,dy=ds(dw)
local dz=dp(dx)
local dA=z.Rest.Length/2+z.Rest.Join+12
local dB,dC=dA,dz-dA
if f.IsMobile then
if dx==l then
dC=math.min(dC,dz*.56)end
if dx==n then
dB=math.max(dB,dz*.44)end
if dx==m then
dB,dC=math.max(dB,dz*.36),math.min(dC,dz*.64)end end
if dB>dC then
dB,dC=dz/2,dz/2 end
return dw+math.clamp(dy,dB,dC)-dy end
local function dw(dx,dy,dz,dA)
if dx==k then
return dy,0,dz,dA end
if dx==l then
return dl.X-dA,dy,dl.X,dz end
if dx==m then
return dl.X-dz,dl.Y-dA,dl.X-dy,dl.Y end
return 0,dl.Y-dz,dA,dl.Y-dy end
local function dx(dy,dz,dA)
local dB,dC=ds(dy)
local dD=dp(dB)
local dE=dC+dz/2-dD
if dE<=0 then
dE=dC+dz/2
if dE>=dz then
return dw(dB,dC-dz/2,dC+dz/2,dA+dm[dB])end
dB=(dB-2)%4+1 end
local dF=math.clamp(dE/dz,0,1)
local dG,dH=dA+(dz-dA)*(1-dF)^1.45,dA+(dz-dA)*dF^1.45
local dI=dB%4+1
local dJ,dK=dG+dm[dI],dH+dm[dB]
if dB==k then
return dl.X-dJ,0,dl.X,dK end
if dB==l then
return dl.X-dK,dl.Y-dJ,dl.X,dl.Y end
if dB==m then
return 0,dl.Y-dK,dJ,dl.Y end
return 0,0,dK,dJ end
local function dy()
local dz=math.max(1,#u.Tabs)*z.ListRow
return math.min(z.ListHead+dz+z.ListFoot,dl.Y-2*z.ListJoin-16)end
local dz={0,0,0,0}
local dA,dB={0,0,0,0},{0,0,0,0}
local dC,dD,dE=0,0,0
local function dF()
local dG=E.mode
if dG=="Window"then
local dH
dB[1],dB[2],dB[3],dB[4],dH=s.PillWindowRect(F)
dD,dE=f.CornerRadius*dH,0
return end
if not E.docked then
local dH,dI=da,z.FloatHeight
if dG=="List"then
dH,dI=z.ListWidth,dy()end
local dJ=math.clamp(E.at.X,dH/2+6,math.max(dH/2+6,dl.X-dH/2-6))
local dK=math.clamp(E.at.Y,dI/2+6,math.max(dI/2+6,dl.Y-dI/2-6))
dB[1],dB[2],dB[3],dB[4]=dJ-dH/2,dK-dI/2,dJ+dH/2,dK+dI/2
dD,dE=dG=="List"and z.ListRadius or z.Rest.Radius,0
return end
local dH,dI=ds(E.s)
if dG=="List"then
local dJ=dH%2==1
local dK,dL=dJ and z.ListWidth or dy(),dJ and dy()or z.ListWidth
local dM=dK/2
local dN=dp(dH)
dI=math.clamp(dI,dM+z.ListJoin+4,math.max(dM+z.ListJoin+4,dN-dM-z.ListJoin-4))
dB[1],dB[2],dB[3],dB[4]=dw(dH,dI-dM,dI+dM,dL+dm[dH])
dD,dE=z.ListRadius,z.ListJoin
return end
local dJ=dG=="Tuck"and z.Tuck or z.Rest
local dK,dL=dJ.Depth,dJ.Length
if dG=="Drag"then
dK+=math.clamp((E.pull or 0)*.42,0,26)elseif dG=="Rest"then
dK+=(E.near and 4 or 0)-(E.press and 3 or 0)end
dB[1],dB[2],dB[3],dB[4]=dx(E.s,dL,dK)
local dM=math.min(dI,dp(dH)-dI)
local dN=dG=="Drag"and math.clamp(1-dM/(dL*.55),0,1)or 0
E.corner=dN>0
dD,dE=dJ.Radius+(dK*.8-dJ.Radius)*dN,dJ.Join+9*dN end
local dG
local dH
local function dI(dJ)
dF()
local dK,dL,dM,dN=dB[1],dB[2],dB[3],dB[4]
dJ()
dF()
dz[1]+=dB[1]-dK
dz[2]+=dB[2]-dL
dz[3]+=dB[3]-dM
dz[4]+=dB[4]-dN end
local dJ=false
E.Whole=true
function E:Step(dK)
local dL=false
local dM,dN=self.s-self.sGoal,dG and af.Quick or self.glide or af.Glide
if math.abs(dM)>.3 or math.abs(self.sSpeed)>4 then
dI(function()
self.s,self.sSpeed=aa.Solve(self.s,self.sSpeed,self.sGoal,dN,1,dK)end)
dL=true else
self.s,self.sSpeed=self.sGoal,0
dF()end
if self.corner~=dJ then
dJ=self.corner
self.Layout()end
local dO=self.mode=="Window"
for dP=1,4 do
local dQ=dB[dP]-dz[dP]
if math.abs(dQ)>.15 or math.abs(dA[dP])>3 then
local dR=if dP<=2 then dQ<0 else dQ>0
dz[dP],dA[dP]=aa.Solve(dz[dP],dA[dP],dB[dP],dR and not dO and af.Quick or af.Move,1,dK)
dL=true else
dz[dP],dA[dP]=dB[dP],0 end end
if math.abs(dD-dC)>.1 then
dC+=(dD-dC)*(1-math.exp(-18*dK))
dL=true else
dC=dD end
for dP,dQ in ipairs(N)do
local dR=dQ.want or 0
if math.abs(dR-dQ.size)>.2 then
dQ.size+=(dR-dQ.size)*(1-math.exp(-26*dK))
dL=true else
dQ.size=dR end end
return dL end
local function dK(dL,dM,dN,dO,dP,dQ,dR,dS,dT,dU,dV)
local dW=dM*2+(dN and 1 or 0)
if dL.key~=dW then
dL.key,dL.size=dW,0 end
local dX,dY,dZ
if dM==k then
dX,dY,dZ=dN and dl.X-dQ or dO,dN and-dA[3]or dA[1],dR elseif dM==l then
dX,dY,dZ=dN and dl.Y-dR or dP,dN and-dA[4]or dA[2],dl.X-dO elseif dM==m then
dX,dY,dZ=dN and dO or dl.X-dQ,dN and dA[1]or-dA[3],dl.Y-dP else
dX,dY,dZ=dN and dP or dl.Y-dR,dN and dA[2]or-dA[4],dQ end
dL.want=math.clamp(math.min(dE+math.clamp(dY*.03,-5,16),dZ-dS,dX),0,40)
if dE==0 then
dL.want=0 end
local d_=math.floor(math.min(dL.size,math.max(0,dX))+.5)
dL.Place(J,dM,dN,d_,math.max(dO,0)-dT,math.max(dP,0)-dU,math.min(dQ,dl.X)-dT,math.min(dR,dl.Y)-dU,dV)end
function E:Render()
local dL,dM,dN,dO=math.floor(dz[1]+.5),math.floor(dz[2]+.5),math.floor(dz[3]+.5),math.floor(dz[4]+.5)
dN,dO=math.max(dN,dL+4),math.max(dO,dM+4)
local dP=self.docked and self.mode~="Window"
local dQ={dP and dM<=1,dP and dN>=dl.X-1,dP and dO>=dl.Y-1,dP and dL<=1}
local dR=math.floor(math.min(dC,(dN-dL)/2,(dO-dM)/2)+.5)
local dS=dR+1
local dT,dU=dQ[n]and-dS or dL,dQ[k]and-dS or dM
local dV,dW=dQ[l]and dl.X+dS or dN,dQ[m]and dl.Y+dS or dO
J(G,"Position",UDim2.fromOffset(dT,dU))
J(G,"Size",UDim2.fromOffset(dV-dT,dW-dU))
J(K,"CornerRadius",UDim.new(0,dR))
J(L,"SliceScale",math.max(dR,1)/e.SliceBaseRadius)
local dX=math.clamp(dR*1.3,12,28)
J(H,"SliceScale",dX/e.GlowRingInset)
J(H,"Size",UDim2.new(1,dX*2,1,dX*2))
local dY,dZ=(dQ[n]and dS+dm[n]or 0),(dQ[k]and dS+dm[k]or 0)
local d_,d0=(dQ[l]and dS+dm[l]or 0),(dQ[m]and dS+dm[m]or 0)
J(P,"Position",UDim2.fromOffset(dY,dZ))
J(P,"Size",UDim2.new(1,-dY-d_,1,-dZ-d0))
local d1={}
for d2=1,4 do
if dQ[d2]then
d1[#d1+1]=d2 end end
if#d1==0 or#d1>2 then
for d2,d3 in ipairs(N)do
d3.want=0
J(d3.Clip,"Visible",false)
d3.key=nil end else
local d2,d3=d1[1],d1[2]or d1[1]
if d2==k and d3==n then
d2,d3=d3,d2 end
dK(N[1],d2,false,dL,dM,dN,dO,dR,dT,dU,dW-dU)
dK(N[2],d3,true,dL,dM,dN,dO,dR,dT,dU,dW-dU)end
if self.opening then
self.opening(dL,dM,dN,dO)end
local d2=dH and self.mode~="Window"and math.abs(self.s-self.sGoal)<3 and math.abs(self.sSpeed)<40
for d3=1,4 do
d2=d2 and math.abs(dz[d3]-dB[d3])<2 end
if d2 then
local d3=dH
dH=nil
task.defer(d3)end end
local function dL()
aa.Wake(E)end
local dM,dN
local function dO(dP)
if dP then
pcall(task.cancel,dP)end end
local function dP(dQ,dR,dS)
if dQ.Position==dR then
return end
if dS and G.Visible then
h(dQ,g.Hover,{Position=dR})else
h(dQ,g.Now,{Position=dR})
dQ.Position=dR end end
local function dQ()
local dR=E.mode
local dS,dT,dU=dR=="List",dR=="Tuck",not E.docked
local dV=ds(E.s)
local dW=dU or dV%2==1
local dX=dR=="Drag"and not dU and E.corner
local dY=not dS and not dT and dR~="Window"
local dZ,d_=dd.Full.On,dd.Stats.On
local d0=dZ or dd.Tuck.On or dd.List~=nil and dd.List.On
if dT then
for d1,d2 in ipairs(dg)do
J(d2,"Position",UDim2.new(.5,dW and(d1-2)*7 or 0,.5,dW and 0 or(d1-2)*7))end elseif dY then
J(Z,"Visible",dU)
di()
local d1,d2,d3
local d4=(z.Rest.Depth-z.Rest.Length)/2
if dX then
d1=UDim2.fromScale(.5,.5)elseif dU then
d1,d2,d3=UDim2.new(0,z.FloatHeight/2,.5,0),UDim2.new(1,-56,.5,0),UDim2.new(1,-26,.5,0)elseif dW then
d1,d2,d3=UDim2.new(.5,d4,.5,0),UDim2.new(.5,1,.5,0),UDim2.new(.5,29,.5,0)else
d1,d2,d3=UDim2.new(.5,0,.5,d4),UDim2.new(.5,0,.5,5),UDim2.new(.5,0,.5,29)end
for d5,d6 in ipairs{S,T,U}do
dP(d6,d1,dZ)end
if d2 then
dP(W,d2,dZ and d_)
dP(Y,d3,dZ and d_)end
df("Stats",not dX)end
df("Full",dY,d0)
df("Tuck",dT,d0)
df("List",dS,d0)
local d1=dT and(f.IsMobile and 34 or 6)or 0
J(dh,"Position",UDim2.fromOffset(-d1,-d1))
J(dh,"Size",UDim2.new(1,d1*2,1,d1*2))
J(dh,"Visible",not dS and dR~="Window")
ag.CountFrames("pill",dS)end
E.Layout=dQ
local dR
local function dS()
dO(dM)
dM=task.delay(z.TuckAfter,function()
if not f.Unloaded and E.mode=="Rest"and E.docked and not E.press and not E.near then
dR"Tuck"end end)end
dR=function(dT)
E.mode=dT
dQ()
dk(true)
if dT=="Rest"then
dS()end
if dj and dT~="List"then
dj.Watch(false)end
dL()end
E.SetMode=dR
local dT
local function dU(dV)
return Vector2.new(dV.X,dV.Y)-F.AbsolutePosition end
local function dV()
local dW=a("Frame",{Name="List",BackgroundTransparency=1,Visible=false,ZIndex=6},P)
local dX=a("TextButton",{Name="Head",Text="",AutoButtonColor=false,BackgroundTransparency=1,Size=UDim2.new(1,0,0,z.ListHead),ZIndex=6},dW)
local dY=d(t(dX,{Text=y,TextSize=14,Position=UDim2.fromOffset(18,2),Size=UDim2.new(1,-52,1,0),ZIndex=7}),{TextColor3="TextPrimary"})
local dZ,d_=cr(dX,7)
dZ.Position=UDim2.new(1,-22,.5,1)
for d0,d1 in ipairs(d_)do
d(d1,{BackgroundColor3="TextMuted"})end
local d0=a("ScrollingFrame",{Name="Rows",BackgroundTransparency=1,BorderSizePixel=0,ScrollBarThickness=0,ScrollingDirection=Enum.ScrollingDirection.Y,Position=UDim2.fromOffset(0,z.ListHead),Size=UDim2.new(1,0,1,-z.ListHead-z.ListFoot),CanvasSize=UDim2.new(),ZIndex=6},dW)
local d1=a("Frame",{Name="Foot",BackgroundTransparency=1,AnchorPoint=Vector2.new(0,1),Position=UDim2.new(0,0,1,-4),Size=UDim2.new(1,0,0,26),ZIndex=6},dW)
d(a("Frame",{Name="Line",Position=UDim2.fromOffset(18,-5),Size=UDim2.new(1,-36,0,1),BackgroundTransparency=.86,BorderSizePixel=0,ZIndex=6},d1),{BackgroundColor3="Rim"})
local d2,d3=Q(d1)
d2.Position=UDim2.new(0,23,.5,0)
local function d4(d5,d6,d7,d8,d9)
return d(t(d1,{TextSize=12,FontFace=d9,AnchorPoint=Vector2.new(d6,0),Position=d5,Size=UDim2.new(0,56,1,0),TextXAlignment=d7,TextTruncate=Enum.TextTruncate.None,ZIndex=7}),{TextColor3=d8})end
local d5=d4(UDim2.fromOffset(35,0),0,Enum.TextXAlignment.Left,"TextPrimary",a0)
local d6=d4(UDim2.new(.5,14,0,0),.5,Enum.TextXAlignment.Center,"TextSecondary",ah)
local d7=d4(UDim2.new(1,-18,0,0),1,Enum.TextXAlignment.Right,"TextSecondary",ah)
local d8={Frame=dW,Title=dY}
function d8.Refresh(d9,ea,eb)
d3(d9,eb)
local ec=ag.Clock(os.clock()-ag.SessionStart):gsub("^00:","")
for ed,ee in pairs{[d5]=ea.." ms",[d6]=(ag.Fps>0 and ag.Fps or"--").." fps",[d7]=ec}do
if ed.Text~=ee then
ed.Text=ee end end end
local d9={}
function d8.Fill()
for ea,eb in ipairs(u.Tabs)do
local ec=d9[eb]
if not ec then
ec={}
ec.Button=a("TextButton",{Name="Tab_"..eb.Name,Text="",AutoButtonColor=false,BackgroundTransparency=1,Size=UDim2.new(1,0,0,z.ListRow),ZIndex=6},d0)
ec.Plate=d(a("Frame",{Position=UDim2.fromOffset(9,1),Size=UDim2.new(1,-18,1,-3),BorderSizePixel=0,BackgroundTransparency=1,ZIndex=6},ec.Button),{BackgroundColor3="LensTint"})
ab(ec.Plate,9)
ec.Tile=bi(ec.Button,6,24,24,7)
ec.Tile.Position=UDim2.new(0,27,.5,0)
ec.Open=aX(ec.Plate,9,6,true)
local ed=function()
return u.ActiveTab==eb and aq()or c.TextSecondary end
if eb.IconImage then
ec.Glyph=d(a("ImageLabel",{AnchorPoint=Vector2.new(.5,.5),Position=UDim2.new(0,27,.5,0),Size=UDim2.fromOffset(17,17),BackgroundTransparency=1,Image=eb.IconImage.Image,ImageRectOffset=eb.IconImage.ImageRectOffset,ImageRectSize=eb.IconImage.ImageRectSize,ScaleType=Enum.ScaleType.Fit,ZIndex=7},ec.Button),{ImageColor3=ed})else
ec.Mark=d(a("Frame",{AnchorPoint=Vector2.new(.5,.5),Position=UDim2.new(0,27,.5,0),Size=UDim2.fromOffset(22,22),BackgroundTransparency=.9,BorderSizePixel=0,ZIndex=6},ec.Button),{BackgroundColor3="LensTint"})
ab(ec.Mark,7)
ec.Glyph=d(t(ec.Button,{Text=b.Initial(eb.Name),TextSize=12,AnchorPoint=Vector2.new(.5,.5),Position=UDim2.new(0,27,.5,0),Size=UDim2.fromOffset(20,20),TextXAlignment=Enum.TextXAlignment.Center,ZIndex=7}),{TextColor3=ed})end
ec.Label=d(t(ec.Button,{Text=eb.Name,FontFace=ah,TextSize=f.IsMobile and 15 or 13,Position=UDim2.fromOffset(47,0),Size=UDim2.new(1,-63,1,0),ZIndex=7}),{FontFace=function()
return u.ActiveTab==eb and ai.Bold or ai.Medium end,TextColor3=function()
return u.ActiveTab==eb and c.TextPrimary or c.TextSecondary end})
function ec.Light(ee)
if ee then
ad"Hover"end
if u.ActiveTab==eb then
return end
h(ec.Plate,ee and g.Hover or g.Leave,{BackgroundTransparency=ee and.92 or 1})end
ec.Button.MouseEnter:Connect(function()
if not dG then
ec.Light(true)end end)
ec.Button.MouseLeave:Connect(function()
if not dG then
ec.Light(false)end end)
function ec.Pick()
eb:Show()
f:Toggle(true)end
ec.Button.MouseButton1Click:Connect(ec.Pick)
d9[eb]=ec end
local ed=u.ActiveTab==eb
ec.Button.Position=UDim2.fromOffset(0,(ea-1)*z.ListRow)
ec.Plate.BackgroundTransparency=1
ec.Open.Visible,ec.Tile.Visible=ed,ed
if ec.Mark then
ec.Mark.Visible=not ed end
ec.Label.FontFace=ed and ai.Bold or ai.Medium
ec.Label.TextColor3=ed and c.TextPrimary or c.TextSecondary
ec.Glyph[eb.IconImage and"ImageColor3"or"TextColor3"]=ed and aq()or c.TextSecondary end
d0.CanvasSize=UDim2.fromOffset(0,#u.Tabs*z.ListRow)end
dX.InputBegan:Connect(function(ea)
dT(ea)end)
d1.InputBegan:Connect(function(ea)
dT(ea)end)
dX.MouseButton1Click:Connect(function()
if not E.carried then
f:Toggle(true)end end)
local ea
function d8.Point(eb)
local ec=eb+F.AbsolutePosition-d0.AbsolutePosition
local ed=ec.X>0 and ec.Y>0 and ec.X<d0.AbsoluteSize.X and ec.Y<d0.AbsoluteSize.Y
local ee=ed and u.Tabs[math.floor((ec.Y+d0.CanvasPosition.Y)/z.ListRow)+1]
local ef=ee and d9[ee]or nil
if ef==ea then
return end
if ea then
ea.Light(false)end
if ef then
ef.Light(true)end
ea=ef end
function d8.LetGo()
local eb=ea
if eb then
eb.Light(false)
ea=nil
eb.Pick()end end
local eb
function d8.Watch(ec)
if eb then
eb:Disconnect()end
eb=ec and at.InputBegan:Connect(function(ed)
if not aw(ed)and ed.UserInputType~=Enum.UserInputType.MouseButton2 or dG or E.mode~="List"then
return end
local ee=dU(ed.Position)
if ee.X<dB[1]or ee.X>dB[3]or ee.Y<dB[2]or ee.Y>dB[4]then
dR"Rest"end end)or nil end
return d8 end
function E.OpenList()
if E.mode=="List"or E.mode=="Window"or E.mode=="Hidden"then
return end
if not dj then
dj=dV()
de("List",dj.Frame,.94)end
dj.Fill()
local dW=ds(E.s)
local dX=dj.Frame
dX.Size=UDim2.fromOffset(z.ListWidth,dy())
local dY=not E.docked or dW%2==1
dX.AnchorPoint=Vector2.new(if dW==n and E.docked then 1 elseif dY then.5 else 0,if dW==k and E.docked then 1 elseif dY and E.docked then 0 else.5)
dX.Position=UDim2.fromScale(dX.AnchorPoint.X,dX.AnchorPoint.Y)
dO(dM)
E.near,dH=false,nil
ad"Open"
dR"List"
task.defer(function()
if E.mode=="List"then
dj.Watch(true)end end)end
local function dW()
return Vector2.new((dz[1]+dz[3])/2,(dz[2]+dz[4])/2)end
local function dX()
local dY,dZ=ds(E.sGoal)
ak.Pill=if E.docked then string.format("%s:%.4f",o[dY],dZ/dp(dY))else string.format("Float:%.4f:%.4f",E.at.X/dl.X,E.at.Y/dl.Y)
aY()end
local dY={Vector2.new(1,0),Vector2.new(0,1),Vector2.new(-1,0),Vector2.new(0,-1)}
local function dZ(d_,d0)
E.docked,E.pull,E.sSpeed=d_,0,0
if d_ then
E.s,E.sGoal=d0,d0 end
ad"Tick"
dR"Drag"end
local function d_(d0)
if E.docked then
local d1,d2,d3=dt(d0)
if d2-z.Rest.Depth/2>z.Pull then
E.at=d0-dG.grab
dZ(false)
return end
local d4=du(d1-dG.lead,E.s)
local d5=dG.side~=d3
dG.side=d3
dI(function()
E.pull=math.max(0,d2-z.Rest.Depth/2)
if not d5 then
E.s+=d4-E.sGoal end
E.sGoal=d4 end)else
if dG.side then
dI(function()
E.at=d0-dG.grab end)else
E.at=d0-dG.grab end
dG.side=dG.side or k
local d1,d2,d3=dt(d0)
if d2<z.Catch then
dG.lead,dG.side=0,d3
dZ(true,d1)
return end end
dL()end
local function d0(d1)
if E.docked then
dI(function()
E.pull=0 end)
local d2=dY[ds(E.s)]:Dot(d1)
local d3=dv(E.s+math.clamp(d2*r,-520,520))
local d4=d3-E.s
E.glide=af.Glide
E.sSpeed,E.sGoal=0,d3
if d4*d2>0 then
local d5=math.clamp(math.abs(d2/d4),1/r,math.sqrt(af.Move))
E.glide,E.sSpeed=d5*d5,math.clamp(d2,-math.abs(d5*d4),math.abs(d5*d4))end
ad"ToggleOff"else
local d2=d1*r
if d2.Magnitude>260 then
d2=d2.Unit*260 end
E.at+=d2
dF()
E.at=Vector2.new((dB[1]+dB[3])/2,(dB[2]+dB[4])/2)
for d3=1,4 do
dA[d3]=d3%2==1 and d1.X or d1.Y end
local d3={dB[2],dl.X-dB[3],dl.Y-dB[4],dB[1]}
local d4=k
for d5=2,4 do
if d3[d5]<d3[d4]then
d4=d5 end end
if d3[d4]<z.Magnet then
local d5=({E.at.X,E.at.Y,dl.X-E.at.X,dl.Y-E.at.Y})[d4]
dZ(true,dv(dq(d4)+math.clamp(d5,1,dp(d4)-1)))end end
dX()
dQ()
dH=function()
if E.mode=="Drag"and not dG then
dR"Rest"end end
dL()end
dT=function(d1)
if dG or E.mode=="Window"or E.mode=="Hidden"then
return end
local d2=E.mode=="List"
if d1.UserInputType==Enum.UserInputType.MouseButton2 and not d2 then
return E.OpenList()end
if not aw(d1)then
return end
local d3=d1.UserInputType==Enum.UserInputType.Touch
local d4=dU(d1.Position)
dG={moved=false}
local d5=dG
E.press,E.carried=dG,false
E.sGoal,E.sSpeed=E.s,0
dL()
dO(dN)
if not d2 then
dN=task.delay(q,function()
if dG~=d5 or d5.moved or f.Unloaded then
return end
E.OpenList()
d5.list=E.mode=="List"end)end
aB(d1,function(d6)
if dG~=d5 or E.mode=="Window"or E.mode=="Hidden"then
return end
local d7=dU(d6)
if d5.list then
d5.moved=d5.moved or(d7-d4).Magnitude>10
if d5.moved then
dj.Point(d7)end
return end
if not d5.moved then
if(d7-d4).Magnitude<(d3 and 10 or e.TapSlop)then
return end
d5.moved,E.carried=true,true
d5.grab,d5.lead=d4-dW(),du((dt(d4)),E.s)-E.s
if d2 then
d5.grab,d5.lead=Vector2.zero,0 end
dR"Drag"end
d_(d7)end,function(d6,d7)
if dG~=d5 then
return end
dG,E.press=nil,nil
if f.Unloaded or E.mode=="Window"or E.mode=="Hidden"then
return end
if d5.list then
if not d7 then
dj.LetGo()end elseif d5.moved then
d0(d6)else
dL()
if d7 and E.mode=="Drag"then
d0(Vector2.zero)elseif not d2 and not d7 then
f:Toggle(true)end end end)end
dh.InputBegan:Connect(dT)
dh.MouseEnter:Connect(function()
if at:GetLastInputType()==Enum.UserInputType.Touch then
return end
E.near=true
if E.mode=="Tuck"then
dR"Rest"else
dL()end end)
dh.MouseLeave:Connect(function()
if not E.near then
return end
E.near=false
dL()
if E.mode=="Rest"then
dS()end end)
ag.OnTick(function()
if G.Visible and E.mode~="Window"and E.mode~="Drag"then
dk()end end)
local d1={}
local function d2(d3,d4)
for d5,d6 in ipairs(d1)do
d6:Cancel()end
table.clear(d1)
for d5,d6 in ipairs{{I,"BackgroundTransparency",0},{M,"Transparency",bf()},{L,"ImageTransparency",.8},{H,"ImageTransparency",c.ShadowTransparency}}do
local d7=1-(1-d6[3])*d3
if d4 then
table.insert(d1,h(d6[1],d4,{[d6[2]]=d7}))else
d6[1][d6[2]]=d7 end end end
local function d3()
dF()
for d4=1,4 do
dz[d4],dA[d4]=dB[d4],0 end
dC=dD
E:Render()end
local function d4()
dn()
local d5,d6,d7=tostring(ak.Pill):match"^(%a+):([%d%.]+):?([%d%.]*)$"
d6,d7=tonumber(d6),tonumber(d7)
if d5=="Float"and d6 and d7 then
E.docked,E.at=false,Vector2.new(math.clamp(d6,0,1)*dl.X,math.clamp(d7,0,1)*dl.Y)
E.s=dq(l)+dl.Y/2 else
local d8=table.find(o,d5)or l
local d9=table.find(o,d5)and d6 or(f.IsMobile and.38 or.46)
E.docked=true
E.s=dv(dq(d8)+math.clamp(d9,.01,.99)*dp(d8))end
E.sGoal,E.sSpeed=E.s,0 end
function E:Cling(d5,d6)
dn()
local d7=d5==l and d6 or dl.Y-d6
self.docked=true
self.s=dv(dq(d5)+math.clamp(d7,1,dl.Y-1))
self.sGoal,self.sSpeed=self.s,0
dX()end
function E:Pour(d5)
dn()
db()
self.opening=nil
if self.mode=="Hidden"then
self.mode="Window"
dQ()
d3()
d2(0)
G.Visible=true end
d2(1,g.Press)
task.delay(g.Press.Time,d5)end
function E:Shrink()
d2(1)
dR"Drag"
dH=function()
if self.mode=="Drag"and not dG then
dR"Rest"end end end
function E:Grow(d5)
dn()
dR"Window"
dF()
local d6=dB[3]-dB[1]
self.opening=function(d7,d8,d9)
if d9-d7<d6*.8 then
return end
self.opening=nil
d5()
d2(0,g.Hover)
local ea=B
task.delay(g.Hover.Time,function()
if ea~=B or self.mode~="Window"then
return end
self:Hide()end)end end
function E:Hide()
dO(dM)
dO(dN)
if dj then
dj.Watch(false)end
ag.CountFrames("pill",false)
G.Visible=false
self.mode,self.opening,dH,self.near="Hidden",nil,nil,false end
function E:Beside(d5,d6)
return ds(self.sGoal)==d5 and dB[4]>dl.Y-d6 end
function E:Retitle()
Z.Text=y
if dj then
dj.Title.Text=y end
db()
if self.mode~="Hidden"then
dQ()
dL()end end
function E:Refit()
local d5,d6=ds(self.sGoal)
local d7=d6/math.max(1,dp(d5))
local d8,d9=self.at and self.at.X/dl.X,self.at and self.at.Y/dl.Y
dn()
self.s=dv(dq(d5)+d7*dp(d5))
self.sGoal,self.sSpeed=self.s,0
if self.at then
self.at=Vector2.new(d8*dl.X,d9*dl.Y)end
if self.mode=="List"then
dR"Rest"end
if self.mode~="Hidden"then
d3()end end
f:OnUnload(function()
dO(dM)
dO(dN)
if dj then
dj.Watch(false)end
F:Destroy()end)
s.ScreenGui:GetPropertyChangedSignal"DisplayOrder":Connect(function()
F.DisplayOrder=s.ScreenGui.DisplayOrder+1 end)
bR(F)
d4()
E.Shape,E.Gui=G,F
return E end
local function E()
if not C and not f.Unloaded then
C=D()end
return C end
function s.PillBeside(F,G)
if not C or not C.docked or C.mode=="Hidden"or C.mode=="Window"then
return false end
return C:Beside(F,G)end
function s.RetitlePill(F)
if x.BubbleText then
return end
y=F~=""and F or"Menu"
if C then
C:Retitle()end end
local F
function s.PillWindowRect(G)
local H,I,J=v.Position,v.Size,ba.CurrentCamera and ba.CurrentCamera.ViewportSize
if not F or F.At~=H or F.Extent~=I or F.Screen~=J or F.DPI~=f.DPIScale then
local K=v.AbsolutePosition+v.AbsoluteSize/2-G.AbsolutePosition
local L=s:FitScale()
F={At=H,Extent=I,Screen=J,DPI=f.DPIScale,Middle=K,Scale=L}end
local K,L=F.Middle,Vector2.new(I.X.Offset,I.Y.Offset)*F.Scale/2
return K.X-L.X,K.Y-L.Y,K.X+L.X,K.Y+L.Y,F.Scale end
function u:_setVisible(G,H)
B+=1
local I=B
if not G then
s:ClosePopup()
s:HideTooltip()end
local J=C and C.mode~="Hidden"
if(not(x.Bubble or H)and not J)or not A then
if G then
A=true
w.Scale=s:FitScale()end
v.Visible=G
return end
s.EndTabDrag()
local K=E()
if G then
if not J then
w.Scale=s:FitScale()
v.Visible=true
return end
ad"Open"
K:Grow(function()
if I~=B then
return end
local L=s:FitScale()
w.Scale=L*.96
v.Visible=true
h(w,g.Hover,{Scale=L})end)elseif v.Visible or not J then
if s.BeforePour then
s.BeforePour(K)end
s.BeforePour=nil
ad"Close"
K:Pour(function()
if I~=B then
return end
v.Visible=false
if s.AfterPour then
s.AfterPour()end
s.AfterPour=nil
K:Shrink()end)elseif K.mode=="Window"then
K:Shrink()end end
function s.EnterPill(G,H)
local I=G=="Left"and n or l
s.BeforePour=function(J)
J:Cling(I,v.AbsolutePosition.Y+v.AbsoluteSize.Y/2-J.Gui.AbsolutePosition.Y)end
s.AfterPour=function()
v.Position=H end
f.Toggled=false
u:_setVisible(false,true)end
local G=s.OnViewportChanged
s.OnViewportChanged=function()
if G then
G()end
if C then
C:Refit()end end
setmetatable(u,{__index=function(H,I)
if I~="Bubble"or not x.Bubble then
return nil end
local J=E()
return J and J.Shape end})end end
do
function f:Toggle(i)
if self.Unloaded or not self.Window then
return end
if i==nil then
i=not self.Toggled end
local j=self.Window._W
if j and j.Customizing and not i then
j.Customizing.Close(true)end
self.Toggled=i
if not i then
al.Release()end
self.Window:_setVisible(i)end
function f:_showLook(i,j)
if self.Unloaded then
return end
local k=false
for l in pairs(b.Settings)do
k=k or i.set[l]~=b.Current.set[l]end
b.Current=i
local l,m=b.Resolve(i)
if self.ThemeMorph then
self.ThemeMorph:Disconnect()
self.ThemeMorph=nil end
self.Theme=i.name or b.DEFAULT_NAME
local function n()
b.Painted=m
for o,p in pairs(l)do
c[o]=p end
bb()
bO()
self:UpdateKeybindFrame()
local o=self.Window and self.Window._W
if o and o.Customizing then
o.Customizing.Refresh()end end
if bC()then
k=true end
local o=self.Window
local p=o and o._W
if k then
ac.Apply()end
if p and k then
o:SetCornerRadius(i.set.WindowCorner or p.Info.OwnCornerRadius)end
if j and j>0 then
local q,r,s={},0,0
for t in pairs(l)do
q[t]=c[t]end
local t={}
for u in pairs(b.Painted)do
t[u]=true end
for u in pairs(m)do
t[u]=true end
local u={}
for v in pairs(t)do
local w,x=b.Painted[v],m[v]
if w and x then
u[v]={a=w,b=x}end end
b.Painted=table.clone(m)
local v=p and p.Holder.Visible and ci(o)
self.ThemeMorph=aQ.Heartbeat:Connect(function(w)
r+=w
if r>=j then
self.ThemeMorph:Disconnect()
self.ThemeMorph=nil
return n()end
if r-s<1/61 then
return end
s=r
local x=ca:GetValue(r/j,Enum.EasingStyle.Quint,Enum.EasingDirection.Out)
for y,z in pairs(l)do
local A=q[y]
if typeof(A)=="number"then
c[y]=A+(z-A)*x elseif A then
c[y]=A:Lerp(z,x)end end
for y,z in pairs(u)do
local A={}
for B=0,4 do
local C=B/4
A[B+1]=ColorSequenceKeypoint.new(C,b.Sample(z.a.Stops,C):Lerp(b.Sample(z.b.Stops,C),x))end
b.Painted[y]={Sequence=ColorSequence.new(A),Color=z.b.Color,Stops=z.b.Stops,Angle=z.a.Angle+(z.b.Angle-z.a.Angle)*x}end
bb(true,not(p and p.Holder.Visible),v and v())end)else
n()end
if p then
p:OnThemeChanged()
if o.OnThemeChanged then
task.spawn(o.OnThemeChanged,self.Theme)end end end
function f:_mayRestyle()
return not b.Current.mine or self.PlayerActed==true end
function f:SetTheme(i)
if self.Unloaded then
return false end
local j=b.Find(i)
if not j and not rawget(au,i)then
return i==b.DEFAULT_NAME end
if not self:_mayRestyle()then
return true end
local k=j and b.Copy(j.look)or{base=i,paint={},set={}}
k.name,k.mine=i,j~=nil
self.AccentGradient=nil
self:_showLook(k,cb)
b.Save()
return true end
function f:SetAccentGradient(i)
self.AccentGradient=i
if not self:_mayRestyle()then
return end
local j
if i then
j={}
for k,l in ipairs(i.Keypoints)do
table.insert(j,{color=l.Value,position=l.Time})end end
b.Current.paint.Accent=j and{stops=j,angle=0}or nil
local k,l=b.Resolve(b.Current)
b.Painted=l
c.Accent,c.AccentDeep=k.Accent,k.AccentDeep
bb(true)
local m=self.Window and self.Window._W
if m and m.Customizing then
m.Customizing.Refresh()end end
function f:FactoryReset()
c6()
bZ()
self.AccentGradient=nil
self:_showLook({base=b.START,paint={},set={}},cb)
b.Save()
return true end
local i={BackgroundColor="PaneMid",MainColor="PaneTop",AccentColor="AccentDeep",OutlineColor="Rim",FontColor="TextPrimary",RedColor="Danger",DarkColor="PaneBottom"}
function f:ApplyScheme(j)
if typeof(j)~="table"then
return false end
if not self:_mayRestyle()then
return true end
local k=b.Copy(b.Current)
k.tokens=k.tokens or{}
for l,m in pairs(j)do
local n=i[l]or l
local o=c[n]
if o~=nil and typeof(m)==typeof(o)then
k.tokens[n]=m end end
if j.PaneMid or j.MainColor or j.BackgroundColor then
k.paint={}
for l,m in ipairs{"Clear","Cards","Edge","Shine","Shadow","Popups"}do
k.set[m]=nil end elseif j.Accent or j.AccentColor then
k.paint.Accent,k.paint.Toggles,k.paint.Sliders=nil,nil,nil end
local l=k.tokens
if l.PaneMid and not j.Deep then
local m=l.PaneMid.G<.5
l.Deep=m and l.PaneMid:Lerp(Color3.new(),.62)or Color3.new(1,1,1)
l.CardFill=j.CardFill or(m and.5 or.64)
l.Ink=(l.PaneBottom or c.PaneBottom):Lerp(Color3.new(),m and.3 or.8)end
if j.PaneTransparency and not j.WindowClear then
l.WindowClear,l.PopupClear=math.min(j.PaneTransparency*.5,.16),0 end
self:_showLook(k)
if self.PlayerActed then
b.Save()end
return true end
function f:GetScheme()
local j={}
for k,l in pairs(c)do
j[k]=l end
return j end
function f:SetCursor()
return true end
function f:SetDPIScale(j)
self.DPIScale=j/100
if self.Window then
self.Window:_rescale()end end
function f:OnUnload(j)
table.insert(self.UnloadSignals,j)end
function f:Unload()
if self.Unloaded then
return end
if self.Window and self.Window._W.Customizing then
self.Window._W.Customizing.Close(true)end
self.Unloaded=true
if self.ThemeMorph then
self.ThemeMorph:Disconnect()end
aa.Stop()
ag.Stop()
al.Stop()
for j in pairs(table.clone(bv))do
j()end
for j,k in ipairs(self.Signals)do
pcall(function()
k:Disconnect()end)end
for j,k in ipairs(self.UnloadSignals)do
task.spawn(k)end
if self.ScreenGui then
pcall(function()
self.ScreenGui:Destroy()end)end
table.clear(aP)
table.clear(aK)
if aA then
pcall(function()
aA:Destroy()end)end
if a8 then
pcall(function()
a8:Destroy()end)end
for j,k in pairs(bm)do
pcall(function()
k:Destroy()end)
bm[j]=nil end
table.clear(self.Registry)
table.clear(a1)
table.clear(bu)
table.clear(bK)
table.clear(a2.Members)
table.clear(ac.Bound)
table.clear(aS)
table.clear(aj.New)
table.clear(aj.Lists)end
cI.Library=f
return f end
