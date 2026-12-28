-- Generated from src/ by tools/build.sh: edit src/, not this. To write a script with it, read API.md instead.
--[[
    FishyUI — liquid glass UI library by Fishy Studios
    Drop-in API replacement for deividcomsono/Obsidian

    Target : Roblox client, Luau, any executor. Also previews in Studio edit mode.
    Load   : loadstring(game:HttpGet("https://raw.githubusercontent.com/centvindisc-byte/FishyUI/main/Library.lua"))()
]]
local cB=(typeof(cloneref)=="function"and cloneref)or function(i)
return i end
local function ar(i)
return cB(game:GetService(i))end
local cC=ar"CoreGui"
local a6=ar"GuiService"
local bo=ar"HttpService"
local cD=ar"LocalizationService"
local aA=ar"Players"
local aP=ar"RunService"
local cE=ar"StarterGui"
local cF=ar"Stats"
local b7=ar"TextService"
local b8=ar"TweenService"
local ao=ar"UserInputService"
local a7=ar"Workspace"
local function av(...)
local i,j={},{...}
for k=1,#j,2 do
table.insert(i,NumberSequenceKeypoint.new(j[k],j[k+1]))end
return NumberSequence.new(i)end
local cG=aP:IsStudio()and not aP:IsRunning()
local cH=(typeof(getgenv)=="function"and getgenv())or _G
local aQ=Font.fromEnum(Enum.Font.GothamBold)
local ag=Font.new(aQ.Family,Enum.FontWeight.Medium)
local bp=Font.fromEnum(Enum.Font.RobotoMono)
local ai={Bold=aQ,Medium=ag,Mono=bp,Room=1}
local cI="PaneTop PaneMid PaneBottom Rim EdgeMid EdgeLow LensTint Field Accent AccentDeep Knob Glyph Shadow TextPrimary TextSecondary TextMuted"
local cJ="PaneTransparency EdgeTransparency BorderTransparency SheenTransparency CardTransparency FieldTransparency ShadowTransparency"
local as={Dusk={"323337 292A2E 232427 B2B5C0 AAADB8 8C8F9A D6D9E4 0E0E11 A2B1CC 8999B8 F4F5F9 A8ABB6 060609 F1F2F6 BABDC7 9497A2","0.06 0.88 0.72 0.97 0.94 0.62 0.62",Deep="191A1D",CardFill=.66,Calm=.6},Slate={"242933 1A1E26 14171E 96A4BC 92A0B8 74829C C8D6EE 06080C 86AAD2 6A8FBB F2F6FB 98A4B8 020408 EEF2F8 B0BACA 8893A6","0.06 0.88 0.72 0.97 0.94 0.62 0.62",Deep="0F1218",CardFill=.66,Calm=.6},Sand={"353332 2A2827 222120 BEB8B0 B6B0A8 98928A E6DFD6 100F0E D6BA96 BFA079 FAF7F3 B4AEA6 080706 F5F3F0 C5C0B9 A09A92","0.06 0.88 0.72 0.97 0.94 0.62 0.62",Deep="1B1A19",CardFill=.66,Calm=.6},Amethyst={"261642 0F091B 07030F E2D2FF E8E0FF C0A6F8 DECEFF 000000 CD91FF 9D5BFF FFFFFF B2A0CD 030108 F8F6FD C0B7D8 968BB4","0.3 0.66 0.5 0.9 0.94 0.72 0.55"},Glacier={"183250 0A1526 040712 CEEAFF DEF0FF 94C6F4 C8E6FF 000814 7CD0FF 3E96EE FFFFFF 9AB8D2 01040A F4FAFF B4CCE2 809AB4","0.44 0.46 0.34 0.82 0.93 0.66 0.62"},Sakura={"4E1E38 1C0A18 0B040C FFD8EA FFE4F0 F6A2CC FFD2E6 0A0006 FF8EC2 E85298 FFFFFF D6AAC0 080206 FFF7FB E6C0D2 B28A9E","0.3 0.62 0.48 0.9 0.94 0.72 0.55"},Aurora={"10423E 091822 0D0618 C6FFEC D6FFF2 96CEEE BEFAE4 000808 62F2C2 26C696 FFFFFF 9ACEC0 010606 F2FFFA B0DED0 7CAA9E","0.3 0.6 0.45 0.88 0.94 0.72 0.55"},Onyx={"24221F 131211 0A0A09 96886E D2C4AA 968468 ECD4A4 000000 EAC278 C69646 FCF6EA ACA292 000000 F6F1E8 C0B7A8 8A8276","0.04 0.9 0.7 1 0.95 0.6 0.35"},Frost={"FCFDFF EAEFF8 D6DEEE A0AECC FFFFFF CED8EC 2E4074 2E4074 4070F0 2852D6 FFFFFF 606A84 1E2848 161A28 465068 7A8498","0.16 0.3 0.42 0.78 0.95 0.93 0.72"},Neon={"240836 0D0419 04020C FF54CC FF8CDE 5CDEFF FF7ADE 000000 48ECFF FF48C0 FFFFFF CC98E0 961496 FFF4FC DEB6E8 A27AB2","0.2 0.42 0.08 1 0.95 0.58 0.62"},Ember={"522610 1F0E08 0C0604 FFD6B2 FFE4CC F0A064 FFD0A2 080200 FF9E4A E86A28 FFFAF4 D6B092 0A0402 FFF8F0 E8C4A8 B08A6E","0.28 0.62 0.5 0.88 0.94 0.72 0.55"},Midnight={"08080A 030304 000000 484854 787882 50505A FFFFFF FFFFFF 8EA2FF 6270F2 F2F2F8 8E8E98 000000 EEEEF4 A2A2AC 666670","0.02 1 0.25 1 0.965 0.95 0.3"},Smoke={"303036 151518 08080A ECECF2 F0F0F6 B2B2BE F0F0F8 000000 EEEEF6 AAAAB8 1C1C20 AAAAB2 000000 F8F8FA C0C0C6 8C8C94","0.34 0.6 0.55 0.88 0.94 0.72 0.55"}}
for i,j in pairs(as)do
local k={Deep=j.Deep and Color3.fromHex(j.Deep),CardFill=j.CardFill,Calm=j.Calm}
for l,m in ipairs{cI,cJ}do
local n=j[l]:gmatch"%S+"
for o in m:gmatch"%S+"do
k[o]=if l==1 then Color3.fromHex(n())else tonumber(n())end end
as[i]=k end
for i,j in pairs(as)do
local k=j.PaneMid.G<.5
local l,m=j.TextSecondary,j.TextMuted
j.TextSecondary=l:Lerp(j.TextPrimary,k and.6 or.25)
j.TextMuted=k and l:Lerp(j.TextPrimary,.42)or m:Lerp(j.TextPrimary,.5)
j.Warning,j.Danger,j.Success=Color3.fromRGB(255,198,112),Color3.fromRGB(255,112,132),Color3.fromRGB(110,232,160)
j.Deep=j.Deep or k and j.PaneMid:Lerp(Color3.new(),.62)or Color3.new(1,1,1)
j.Ink=j.PaneBottom:Lerp(Color3.new(),k and.3 or.8)
j.WindowClear=math.min(j.PaneTransparency*.5,.16)
j.CardFill=j.CardFill or(k and.5 or.64)
j.Calm=j.Calm or 0
j.PopupClear=0 end
local c=table.clone(as.Dusk)
local au="FishyUI"
local bq=au.."/theme.txt"
local b9=.45
local b={MAX_STOPS=8,FILE=au.."/looks.json",DEFAULT_NAME="My look",START="Dusk",READABLE=3.4,Parts={{Key="Window",Fill=true},{Key="Sidebar",Fill=true},{Key="Cards",Fill=true},{Key="Toggles",Fill=true},{Key="Sliders",Fill=true},{Key="Accent",Fill=true},{Key="Buttons",Fill=true},{Key="Fields",Fill=true},{Key="Tabs",Fill=true},{Key="Popups",Fill=true},{Key="Titles"},{Key="Text"},{Key="Small",Name="Small text"},{Key="Icons"},{Key="Knobs"},{Key="Borders"},{Key="Edge",Name="Edge light"},{Key="Shadow"}},PartNamed={},Settings={Clear={0,60,"a"},Cards={0,100,"b"},Edge={0,100,"c"},Shine={0,60,"d"},Shadow={0,100,"e"},Popups={0,40,"f"},WindowCorner={0,28,"g"},CardCorner={0,20,"h"},ButtonCorner={0,16,"i"},SwitchCorner={0,12,"j"},SliderHeight={12,28,"k"},Border={0,3,"l"},Weight={100,900,"m"},TextSize={85,120,"n"}},Current={base="Dusk",paint={},set={}},Saved={},Fonts={},Painted={}}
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
local j=table.clone(as[i.base]or as.Amethyst)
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
if m=="b"and rawget(as,n)then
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
while j==b.DEFAULT_NAME or rawget(as,j)or b.Find(j)do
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
if typeof(isfolder)=="function"and typeof(makefolder)=="function"and not isfolder(au)then
makefolder(au)end
writefile(b.FILE,bo:JSONEncode{version=2,current=b.Encode(b.Current),mine=b.Current.mine==true,saved=i})end)end
function b.Load()
if typeof(readfile)~="function"or typeof(isfile)~="function"then
return nil end
local i
pcall(function()
if isfile(b.FILE)then
local j=bo:JSONDecode(readfile(b.FILE))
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
table.insert(b.Saved,{name=n,look=m})end end elseif isfile(bq)then
local j=readfile(bq)
if j~="Amethyst"and rawget(as,j)then
i={base=j,paint={},set={}}end end end)
return i end
local br={b.DEFAULT_NAME}
function b.Find(i)
for j,k in ipairs(b.Saved)do
if k.name==i then
return k,j end end
return nil end
function b.Relist()
table.clear(br)
table.insert(br,b.DEFAULT_NAME)
for i,j in ipairs(b.Saved)do
table.insert(br,j.name)end end
setmetatable(as,{__index=function(i,j)
if j==b.DEFAULT_NAME then
return c end
local k=b.Find(j)
return k and(b.Resolve(k.look))or nil end})
local function at()
local i=c.Accent
local j=.3*i.R+.59*i.G+.11*i.B>.55
return j and c.Ink or Color3.new(1,1,1)end
local function bG()
if b.Painted.Window then
return b.Painted.Window.Sequence end
local i=c.LensTint
local j=Color3.new(i.R*.6,i.G*.6,i.B*.6)
local k=if c.PaneMid.G<.5 then math.min(c.PaneTransparency,.3)*.9 else 0
return ColorSequence.new{ColorSequenceKeypoint.new(.0,c.PaneTop:Lerp(j,k)),ColorSequenceKeypoint.new(.5,c.PaneMid:Lerp(j,k)),ColorSequenceKeypoint.new(1.0,c.PaneBottom:Lerp(j,k))}end
local function cK()
return ColorSequence.new{ColorSequenceKeypoint.new(.00,b.Current.paint.Edge and c.EdgeMid or Color3.new(1,1,1)),ColorSequenceKeypoint.new(.40,c.EdgeMid),ColorSequenceKeypoint.new(1.00,c.EdgeLow)}end
local function ca()
local i=c.SheenTransparency
return av(0,i,.55,i+(1-i)*.65,1,1)end
local cb={GlassEdge="rbxassetid://108437916503362",GlassGlow="rbxassetid://99623734860368",Spark="rbxassetid://86707188750389"}
local g={Reflow=TweenInfo.new(.46,Enum.EasingStyle.Quint,Enum.EasingDirection.Out),DragReflow=TweenInfo.new(.3,Enum.EasingStyle.Quint,Enum.EasingDirection.Out),Settle=TweenInfo.new(.5,Enum.EasingStyle.Quint,Enum.EasingDirection.Out),Hover=TweenInfo.new(.2,Enum.EasingStyle.Quart,Enum.EasingDirection.Out),Leave=TweenInfo.new(.55,Enum.EasingStyle.Quart,Enum.EasingDirection.Out),Press=TweenInfo.new(.1,Enum.EasingStyle.Quad,Enum.EasingDirection.Out),Pop=TweenInfo.new(.34,Enum.EasingStyle.Back,Enum.EasingDirection.Out),Drop=TweenInfo.new(.42,Enum.EasingStyle.Back,Enum.EasingDirection.Out),Collapse=TweenInfo.new(.5,Enum.EasingStyle.Quart,Enum.EasingDirection.InOut),Reveal=TweenInfo.new(.32,Enum.EasingStyle.Quint,Enum.EasingDirection.Out),FadeIn=TweenInfo.new(.34,Enum.EasingStyle.Quint,Enum.EasingDirection.Out),PopOut=TweenInfo.new(.24,Enum.EasingStyle.Back,Enum.EasingDirection.In),FadeOut=TweenInfo.new(.24,Enum.EasingStyle.Quart,Enum.EasingDirection.Out),Scroll=TweenInfo.new(.55,Enum.EasingStyle.Quint,Enum.EasingDirection.Out),Intro=TweenInfo.new(.52,Enum.EasingStyle.Quint,Enum.EasingDirection.Out),IntroSoft=TweenInfo.new(.38,Enum.EasingStyle.Quart,Enum.EasingDirection.Out),Outro=TweenInfo.new(.2,Enum.EasingStyle.Quad,Enum.EasingDirection.In),Slide=TweenInfo.new(.42,Enum.EasingStyle.Quint,Enum.EasingDirection.Out)}
local d={ViewportFill=.94,MinWindow=Vector2.new(600,400),FooterHeight=28,ResizeGrip=18,HeaderButton=32,HeaderButtons=2,SliceBaseRadius=18,GlowRingInset=28,SidebarWidth=208,SidebarInset=12,BrandHeight=56,TabHeight=38,TabGap=4,TabRadius=10,IconX=12,IconSize=16,SubHeight=28,DrawerPadTop=2,DrawerPadBottom=6,BeadHeight=24,DragHold=.22,DragSlop=8,LiftScale=1.05,MagnetRange=44,PageHeaderHeight=60,PagePadding=14,ColumnGap=12,CardPadding=12,CardRadius=12,ElementGap=8,Grip=72,TapSlop=6,PingGood=100,PingFair=200}
d.RailX=d.IconX+d.IconSize/2
d.SubLabelX=d.RailX+14
d.HeaderReserve=14+d.HeaderButtons*d.HeaderButton+14
local bs={TabLens={Height=d.TabHeight,Stiffness=170,Damping=.8,MaxStretch=22,StretchPerSpeed=.045,Squash=5,PressX=4,PressY=2,FlareRest=.62,FlarePeak=.24},Bead={Height=d.BeadHeight,Stiffness=210,Damping=.75,MaxStretch=9,StretchPerSpeed=.035,Squash=1,PressX=0,PressY=0},Slot={Height=d.TabHeight,Stiffness=260,Damping=.78,MaxStretch=12,StretchPerSpeed=.04,Squash=3,PressX=0,PressY=0},ListLens={Height=28,Stiffness=320,Damping=.82,MaxStretch=10,StretchPerSpeed=.03,Squash=3,PressX=0,PressY=0}}
local f={LocalPlayer=aA.LocalPlayer,IsMobile=ao.TouchEnabled and not ao.KeyboardEnabled,ScreenGui=nil,Window=nil,KeybindFrame=nil,Toggled=false,Unloaded=false,Options={},Toggles={},Labels={},Buttons={},DependencyBoxes={},Signals={},UnloadSignals={},Icons={},Themes=as,ThemeOrder=br,Theme=b.DEFAULT_NAME,StartTheme=b.START,Language="en",FontFamily="Gotham",AccentGradient=nil,Registry={},ActivityLog={},ActivityListeners={},CornerRadius=14,DPIScale=1,NotifySide="Right",ShowCustomCursor=true,Cursor="Default",CursorStyles={"Default"},ForceCheckbox=false,ShowToggleFrameInKeybinds=true,ToggleKeybind=Enum.KeyCode.RightControl,Scheme={BackgroundColor=c.PaneMid,MainColor=c.PaneTop,AccentColor=c.AccentDeep,OutlineColor=c.PaneTop,FontColor=c.TextPrimary,RedColor=c.Danger,DarkColor=c.PaneBottom,WhiteColor=Color3.new(1,1,1),Font=aQ}}
local function a(i,j,k)
local l=Instance.new(i)
for m,n in pairs(j)do
l[m]=n end
if k then
l.Parent=k end
return l end
local function h(i,j,k)
local l=b8:Create(i,j,k)
l:Play()
return l end
local function aa(i,j)
return a("UICorner",{CornerRadius=UDim.new(0,j)},i)end
local ab={Bound={},Corners={}}
function ab.Get(i,j)
return b.Current.set[i]or j end
function ab.Bind(i,j)
ab.Bound[i]=j
j(i)
return i end
function ab.Corner(i,j,k,l)
local m=k..j
local n=ab.Corners[m]
if not n then
n=function(o)
o.CornerRadius=UDim.new(0,math.floor(j*ab.Get(k,l)/l+.5))end
ab.Corners[m]=n end
return ab.Bind(a("UICorner",{},i),n)end
local function cc(i)
i.Thickness=ab.Get("Border",1)end
function ab.Border(i,j)
local k=a("UIStroke",{ApplyStrokeMode=Enum.ApplyStrokeMode.Border,Transparency=j},i)
ab.Bound[k]=cc
if ab.Get("Border",1)~=1 then
cc(k)end
return k end
local aR={}
local function aH()
return ab.Get("TextSize",100)/100 end
local function aS(i)
local j=i.TextSize
aR[i]=j
if aH()~=1 then
i.TextSize=j*aH()end
return i end
function ab.Apply()
local i=aH()
for j,k in pairs(aR)do
if j.Parent==nil then
aR[j]=nil else
j.TextSize=k*i end end
for j,k in pairs(ab.Bound)do
if j.Parent==nil then
ab.Bound[j]=nil else
k(j)end end end
local ae
local function bH(i)
if typeof(i)=="function"then
return i()end
return c[i]end
local function cd(i)
for j,k in ipairs(i)do
local l=f.Registry[k[1]]
k[3]=k[3]or l and l[k[2]]or k[1][k[2]]end
return function(j,k)
for l,m in ipairs(i)do
local n=m[3]
if typeof(n)~="number"then
n=bH(n)end
local o=1-(1-n)*j
if m[4]then
m[4]:Cancel()end
m[4]=k and h(m[1],k,{[m[2]]=o})
if not k then
m[1][m[2]]=o end end end end
local aY={}
local aI=nil
local bt={}
local aZ={Members={}}
local bI={aZ}
local function cL(i)
local j={hidden=i,stale=false,Members={}}
table.insert(bI,j)
return j end
local function ce(i)
local j=bt[i]or aZ
j.Members[i],bt[i],aY[i],f.Registry[i]=nil,nil,nil,nil end
setmetatable(f.Registry,{__newindex=function(i,j,k)
rawset(i,j,k)
aZ.Members[j]=k end})
local cM=1000
local bJ,bK=0,false
local function cN()
local i=f.Registry
for j in pairs(i)do
if j.Parent==nil then
ce(j)end end
for j in pairs(ab.Bound)do
if j.Parent==nil then
ab.Bound[j]=nil end end
for j in pairs(aR)do
if j.Parent==nil then
aR[j]=nil end end end
local function e(i,j)
local k=f.Registry[i]
local l=aY[i]
if not k then
k={}
rawset(f.Registry,i,k)
bt[i]=aI
local m=aI or aZ
m.Members[i]=k
bJ+=1
if bJ>=cM and not bK then
bK=true
task.defer(function()
bK,bJ=false,0
if not f.Unloaded then
cN()end end)end end
if not l then
l={}
aY[i]=l end
for m,n in pairs(j)do
local o=bH(n)
k[m]=n
l[m]=o
i[m]=o end
return i end
local function cf(i,j,k)
if not k and i.Parent==nil then
return ce(i)end
local l=aY[i]
if not l then
l={}
aY[i]=l end
for m,n in pairs(j)do
local o=bH(n)
if l[m]~=o or not(k or m=="Rotation")then
l[m]=o
i[m]=o end end end
local function a8(i,j,k)
for l,m in ipairs(bI)do
if m.hidden or(j and m~=aZ)then
m.stale=true else
for n,o in pairs(m.Members)do
if not(k and k[n])then
cf(n,o,i)end end end end end
local function cg(i)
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
local function cO(i)
if not i.stale then
return end
i.stale=false
for j,k in pairs(i.Members)do
cf(j,k,false)end end
local function ap()
local i={}
return function(j,k,l)
local m=i[j]
if not m then
m={}
i[j]=m elseif m[k]==l then
return end
m[k]=l
j[k]=l end end
local function aJ()
local i=b.Painted.Accent
return i and i.Sequence or ColorSequence.new(c.AccentDeep,c.Accent)end
local function bL()
local i=b.Painted.Toggles
return i and i.Sequence or aJ()end
local function ch()
local i=b.Painted.Sliders
return i and i.Sequence or aJ()end
local bM=ColorSequence.new(Color3.new(1,1,1))
local function aK(i,j,k)
return{Color=function()
local l=b.Painted[i]
if l then
return l.Sequence end
return k and k()or bM end,Rotation=function()
local l=b.Painted[i]
return l and l.Angle or j end}end
function f:Log(i)
table.insert(self.ActivityLog,1,{time=os.date"%H:%M:%S",title=tostring(i)})
while#self.ActivityLog>20 do
table.remove(self.ActivityLog)end
for j,k in ipairs(self.ActivityListeners)do
self:SafeCallback(k)end end
local function bN()
local i=f.Scheme
i.BackgroundColor=c.PaneMid
i.MainColor=c.PaneTop
i.AccentColor=c.AccentDeep
i.OutlineColor=c.PaneTop:Lerp(c.AccentDeep,.35)
i.FontColor=c.TextPrimary
i.DarkColor=c.PaneBottom end
local cP={BackgroundTransparency=1,TextSize=14,TextXAlignment=Enum.TextXAlignment.Left,TextTruncate=Enum.TextTruncate.AtEnd}
local a_={Bold={FontFace=function()
return ai.Bold end},Medium={FontFace=function()
return ai.Medium end},Mono={FontFace=function()
return ai.Mono end}}
local function ac(i,j,k)
local l=Instance.new"TextLabel"
for m,n in pairs(cP)do
if j[m]==nil then
l[m]=n end end
for m,n in pairs(j)do
if m~="FontFace"then
l[m]=n end end
local m=j.FontFace
e(l,a_[if m==bp then"Mono"elseif m==ag then"Medium"else"Bold"])
if not k then
aS(l)end
l.Parent=i
return l end
local function am(i,j,k)
local l=b7:GetTextSize(i,j,k,Vector2.new(4000,200)).X
return math.ceil(l*aH()*ai.Room)end
local function bO(i,j)
local k={}
for l,m in pairs(i)do
k[l]=m end
for l,m in pairs(j or{})do
k[l]=m end
return k end
local function cQ(i,j)
local k={}
for l,m in ipairs(i)do
if m~=j then
table.insert(k,m)end end
return k end
local a9,ba
local function aB()
if a9 then
return a9 end
local i=f.ScreenGui
local j=i and i.Parent and i.AbsoluteSize
if j and j.X>0 then
a9=j
return j end
local k=a7.CurrentCamera
return k and k.ViewportSize or Vector2.new(1280,720)end
local function ci()
local i=f.ScreenGui
if not(i and i.Parent)then
return a6:GetGuiInset().Y end
ba=ba or math.max(0,-i.AbsolutePosition.Y)
return ba end
local function cj()
local i=a7.CurrentCamera
return i and i.ViewportSize or Vector2.new(1280,720)end
local function cR(i)
local j=cj()
return Vector2.new(i.X.Scale*j.X+i.X.Offset,i.Y.Scale*j.Y+i.Y.Offset)end
local function ck(i)
if typeof(i)=="number"then
return"rbxassetid://"..i end
if typeof(i)=="string"then
if i:match"^rbxasset"or i:match"^https?://"then
return i end
if tonumber(i)then
return"rbxassetid://"..i end
return f.Icons[i]end
return nil end
local function cS(i)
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
local cT={LeftShift="LShift",RightShift="RShift",LeftControl="LCtrl",RightControl="RCtrl",LeftAlt="LAlt",RightAlt="RAlt",LeftSuper="LCmd",RightSuper="RCmd",Return="Enter",Backspace="Back",CapsLock="Caps",Escape="Esc",PageUp="PgUp",PageDown="PgDn",MB1="MB1",MB2="MB2",MB3="MB3",Zero="0",One="1",Two="2",Three="3",Four="4",Five="5",Six="6",Seven="7",Eight="8",Nine="9"}
local function bP(i)
if not i or i==""or i=="None"then
return"None"end
return cT[i]or i end
local function aw(i)
return i.UserInputType==Enum.UserInputType.MouseButton1 or i.UserInputType==Enum.UserInputType.Touch end
local function cU(i)
return i.UserInputType==Enum.UserInputType.MouseMovement or i.UserInputType==Enum.UserInputType.Touch end
local bQ={}
local function aC(i,j,k)
local l=i.UserInputType==Enum.UserInputType.Touch
local m,n
local function o()
m:Disconnect()
n:Disconnect()
bQ[o]=nil end
bQ[o]=true
m=ao.InputChanged:Connect(function(p)
if cU(p)and(not l or p==i)then
j(p.Position)end end)
n=i.Changed:Connect(function()
if i.UserInputState~=Enum.UserInputState.End and i.UserInputState~=Enum.UserInputState.Cancel then
return end
o()
if k then
k()end end)end
local function cV()
local i,j=pcall(function()
return cF.Network.ServerStatsItem["Data Ping"]:GetValue()end)
if i and typeof(j)=="number"and j>0 then
return j end
local k=aA.LocalPlayer
if k then
local l,m=pcall(k.GetNetworkPing,k)
if l and typeof(m)=="number"and m>0 then
return m*1000 end end
return nil end
local function bR(i)
local j={}
if cG then
table.insert(j,cE)else
if typeof(gethui)=="function"then
local k,l=pcall(gethui)
if k and typeof(l)=="Instance"then
table.insert(j,l)end end
table.insert(j,cC)
if aA.LocalPlayer then
table.insert(j,aA.LocalPlayer:WaitForChild"PlayerGui")end end
for k,l in ipairs(j)do
if pcall(function()
i.Parent=l end)and i.Parent==l then
return end end end
function f:GiveSignal(i)
table.insert(self.Signals,i)
return i end
local function cW(i,...)
local j,k=pcall(i,...)
if not j then
warn("[FishyUI] callback error: "..tostring(k))end end
function f:SafeCallback(i,...)
if typeof(i)=="function"then
task.spawn(cW,i,...)end end
local ad={active={},pending={},stepping=false,connection=nil,frame=0}
local cX=1/240
function ad.Wake(i)
if f.Unloaded then
return end
if ad.stepping then
ad.pending[i]=true else
ad.active[i]=true end
if ad.connection then
return end
ad.connection=aP.Heartbeat:Connect(function(j)
j=math.min(j,1/20)
local k=math.max(1,math.ceil(j/cX))
local l=j/k
ad.frame+=1
ad.stepping=true
for m in pairs(ad.active)do
local n=false
for o=1,k do
n=m:Step(l)
if not n then
break end end
if m.Render then
m:Render()end
if not n then
ad.active[m]=nil end end
ad.stepping=false
for m in pairs(ad.pending)do
ad.active[m]=true
ad.pending[m]=nil end
if next(ad.active)==nil then
ad.connection:Disconnect()
ad.connection=nil end end)end
function ad.Stop()
if ad.connection then
ad.connection:Disconnect()end
ad.connection=nil
table.clear(ad.active)
table.clear(ad.pending)end
local function bu(i,j,k,l,m)
m=m or.01
local n=2*math.sqrt(i)*j
local o={value=k,velocity=0,target=k}
function o:Step(p)
self.velocity+=(i*(self.target-self.value)-n*self.velocity)*p
self.value+=self.velocity*p
if math.abs(self.target-self.value)<m and math.abs(self.velocity)<m*10 then
self.value,self.velocity=self.target,0
return false end
return true end
function o:Render()
l(self.value,self.velocity)end
function o:Set(p)
if p==self.target and self.value==p and self.velocity==0 then
return end
self.target=p
ad.Wake(self)end
function o:Snap(p)
self.value,self.target,self.velocity=p,p,0
l(p,0)end
l(k,0)
return o end
local function cl(i,j,k)
if typeof(k)=="number"then
i[j]=k else
e(i,{[j]=k})end end
local function bv(i,j,k,l)
local m=e(a("ImageLabel",{Name="GlassEdge",Size=UDim2.fromScale(1,1),BackgroundTransparency=1,BorderSizePixel=0,Image=cb.GlassEdge,ScaleType=Enum.ScaleType.Slice,SliceCenter=Rect.new(50,50,78,78),SliceScale=math.max(j,1)/d.SliceBaseRadius,ZIndex=l or 1},i),{ImageColor3=function()
return b.Current.paint.Edge and Color3.new(1,1,1)or c.Rim end})
cl(m,"ImageTransparency",k)
e(a("UIGradient",{Rotation=104,Transparency=av(0,0,.50,.30,1,.08)},m),{Color=cK})
return m end
local function a0(i,j,k,l)
local m=e(a("ImageLabel",{Name="Shadow",AnchorPoint=Vector2.new(.5,.5),Position=UDim2.fromScale(.5,.5),Size=UDim2.new(1,j*2,1,j*2),BackgroundTransparency=1,Image=cb.GlassGlow,ScaleType=Enum.ScaleType.Slice,SliceCenter=Rect.new(50,50,78,78),SliceScale=j/d.GlowRingInset,ZIndex=l or 0},i),{ImageColor3="Shadow"})
cl(m,"ImageTransparency",k)
return m end
local function cY(i,j,k,l)
local m=e(a("Frame",{Name="Specular",AnchorPoint=Vector2.new(.5,0),Position=UDim2.new(.5,0,0,1),Size=UDim2.new(1,-j,0,1),BackgroundColor3=Color3.new(1,1,1),BorderSizePixel=0,ZIndex=l or 1},i),{BackgroundTransparency=function()
return 1-(1-k)*(1-c.Calm)end})
a("UIGradient",{Transparency=av(0,1,.5,0,1,1)},m)
return m end
local function bw()
local i=c.PaneMid
return math.clamp((i.R*.3+i.G*.6+i.B*.1-.35)/.3,0,1)end
local function aT(i)
local j,k=b.Painted.Popups,b.Painted.Window
if j then
return b.Sample(j.Stops,i)end
local l=if k and#k.Stops>1 then.3 else 1
local m=c.LensTint
local n=(1-bw())*(.2+.8*math.clamp((math.max(c.Rim.R,c.Rim.G,c.Rim.B)-.58)/.42,0,1))*(1-.7*c.Calm)
local o=Color3.new(m.R*.54,m.G*.56,m.B*(.76-.2*c.Calm))
local p,q=c.PaneMid:Lerp(c.PaneTop,l):Lerp(o,.42*n),c.PaneMid:Lerp(o,.3*n)
local r=c.PaneMid:Lerp(c.PaneBottom,l):Lerp(o,.2*n):Lerp(c.AccentDeep,.08)
if i<.5 then
return p:Lerp(q,i*2)end
return q:Lerp(r,i*2-1)end
local function bx()
return ColorSequence.new{ColorSequenceKeypoint.new(0,aT(0)),ColorSequenceKeypoint.new(.5,aT(.5)),ColorSequenceKeypoint.new(1,aT(1))}end
local function a1()
local i,j=aT(.5),c.Accent
for k=1,20 do
if b.Contrast(j,i)>=b.READABLE then
break end
j=j:Lerp(c.TextPrimary,.1)end
return j end
local function bb()
return math.max(0,c.BorderTransparency-.12)end
local function bS(i,j,k,l)
i.BackgroundColor3=Color3.new(1,1,1)
i.BorderSizePixel=0
e(i,{BackgroundTransparency=l and"WindowClear"or"PaneTransparency"})
local m=aa(i,j)
e(a("UIGradient",{Rotation=115,Transparency=l and av(0,.05,1,.08)or NumberSequence.new(0)},i),l and aK("Window",115,bG)or aK("Popups",90,bx))
local n=e(ab.Border(i),{Color="Rim",Transparency="BorderTransparency"})
a("UIGradient",{Rotation=110,Transparency=av(0,0,.45,.72,1,.4)},n)
local o=cY(i,j*4,.35,k-1)
local p=bv(i,j,"EdgeTransparency",k)
return{Corner=m,Border=n,Specular=o,Edge=p}end
local function cZ()
return 1-c.CardFill end
local function c_()
return b.Current.paint.Borders and.4 or.68+c.BorderTransparency*.3 end
local function cm(i)
return function()
return b.Painted[i]and Color3.new(1,1,1)or c.Deep end end
local function by()
return.5+.28*math.max(bw(),c.Field.G)end
local function a2()
return if b.Current.paint.Borders then c.Rim else c.Rim:Lerp(c.LensTint,math.max(bw(),.85))end
local function bz(i,j,k)
local l=bS(i,j,k)
e(i,{BackgroundTransparency="PopupClear"})
return l end
local aU,aL,bc,ax=1,2,3,4
local function bd(i,j)
local k={t=-1}
k.Clip=a("Frame",{Name="Join",BackgroundTransparency=1,ClipsDescendants=true,Visible=false,ZIndex=j},i)
k.Ring=a("Frame",{BackgroundTransparency=1,AnchorPoint=Vector2.new(.5,.5)},k.Clip)
local function l(m,n)
local o=a("Frame",{BackgroundTransparency=1,Position=UDim2.fromOffset(n,n),Size=UDim2.new(1,-n*2,1,-n*2),ZIndex=m},k.Ring)
a("UICorner",{CornerRadius=UDim.new(.5,0)},o)
return a("UIStroke",{},o)end
k.GlassStroke,k.RimStroke=l(1,0),l(2,1)
e(k.RimStroke,{Color="Rim",Transparency=bb})
e(k.GlassStroke,{Color=function()
return aT(math.max(0,k.t))end})
function k.Place(m,n,o,p,q,r,s,t,u)
m(k.Clip,"Visible",p>=1)
if p<1 then
return end
local v=3
local w=if n<=aL then not o else o
local x,y,z,A
if n%2==1 then
x,y=w and q-p or s-v,n==aU and r or t-p
z,A=w and 0 or p+v,n==aU and p or 0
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
k.GlassStroke.Color=aT(B)end end
return k end
local function bT(i,j)
i.BorderSizePixel=0
e(i,{BackgroundColor3=cm"Cards",BackgroundTransparency=cZ})
ab.Corner(i,j,"CardCorner",12)
e(a("UIGradient",{},i),aK("Cards",90))
return e(ab.Border(i),{Color="Rim",Transparency=c_})end
local function aM(i,j,k)
local function l()
return not k and b.Painted.Fields end
i.BorderSizePixel=0
e(i,{BackgroundColor3=function()
return l()and Color3.new(1,1,1)or c.Field end,BackgroundTransparency=function()
if l()then
return.12 end
return math.min(c.FieldTransparency,.5+.4*math.max(bw(),c.Field.G))end})
ab.Corner(i,j,"ButtonCorner",9)
local m=a("UIGradient",{Transparency=av(0,0,1,.35),Rotation=90},i)
if not k then
e(m,aK("Fields",90))end
return e(ab.Border(i,.78),{Color=a2})end
local function cn(i,j,k,l)
local m=f.Registry[i].BackgroundTransparency
local function n()
local o=m()
return k.Disabled and o+(1-o)*.5 or o end
e(i,{BackgroundTransparency=n})
return function()
l.TextTransparency=k.Disabled and.5 or 0
i.BackgroundTransparency,j.Transparency=n(),k.Disabled and.9 or.78 end end
local function be(i,j,k,l)
local m=a("Frame",{Name="Fill",BackgroundColor3=Color3.new(1,1,1),BorderSizePixel=0,ZIndex=j},i)
e(a("UIGradient",{},m),{Color=k,Rotation=function()
local n=b.Painted[l]or b.Painted.Accent
return n and n.Angle or 0 end})
return m end
local function bf(i,j,k,l)
local m=e(a("Frame",{Name="Knob",AnchorPoint=Vector2.new(.5,.5),Size=UDim2.fromOffset(j,j),BorderSizePixel=0,ZIndex=l},i),{BackgroundColor3=function()
return(b.Current.paint.Knobs or c.Knob.G>.5)and c.Knob or Color3.new(1,1,1)end})
if k then
aa(m,k)end
e(a("UIStroke",{Transparency=.65},m),{Color=function()
return b.Current.paint.Knobs and b.Luminance(c.Knob)<.2 and Color3.new(1,1,1)or c.Ink end})
return m end
local function bg()
return b.Painted.Tabs and.25 or.62 end
local function aV(i,j,k,l,m)
local n=e(a("Frame",{Name="Lens",AnchorPoint=Vector2.new(.5,.5),Position=UDim2.fromScale(.5,.5),Size=UDim2.fromScale(1,1),BackgroundColor3=Color3.new(1,1,1),BorderSizePixel=0,ZIndex=k},i),{BackgroundTransparency=bg})
aa(n,j)
e(a("UIGradient",{Transparency=NumberSequence.new(0,m and 0 or.63)},n),aK("Tabs",0,aJ))
if l then
e(a("UIStroke",{ApplyStrokeMode=Enum.ApplyStrokeMode.Border,Transparency=.6},n),{Color="Accent"})end
return n end
local function bA(i,j,k,l,m)
local n=a("Frame",{Name="Tile",AnchorPoint=Vector2.new(.5,.5),Size=UDim2.fromOffset(k,l),BackgroundColor3=Color3.new(1,1,1),BorderSizePixel=0,ZIndex=j},i)
aa(n,m or 8)
e(a("UIGradient",{Rotation=45},n),{Color=aJ})
return n end
local function c0(i,j)
local k=math.max(i.AbsoluteSize.X,i.AbsoluteSize.Y)
local l=e(a("Frame",{Name="Pulse",AnchorPoint=Vector2.new(.5,.5),Position=UDim2.fromScale(.5,.5),Size=UDim2.fromOffset(0,0),BackgroundTransparency=.72,BorderSizePixel=0,ZIndex=j or 5},i),{BackgroundColor3="Accent"})
aa(l,999)
h(l,TweenInfo.new(.55,Enum.EasingStyle.Quint,Enum.EasingDirection.Out),{Size=UDim2.fromOffset(k*1.3,k*1.3),BackgroundTransparency=1})
task.delay(.6,function()
l:Destroy()end)end
local function co(i,j,k)
local l=a("TextButton",{Name=j,Text="",AutoButtonColor=false,BackgroundTransparency=1,AnchorPoint=Vector2.new(1,0),Position=UDim2.new(1,k,0,13),Size=UDim2.fromOffset(d.HeaderButton,d.HeaderButton),ZIndex=20},i)
local m
local function n(o)
if not m then
m=e(a("Frame",{Name="Plate",AnchorPoint=Vector2.new(.5,.5),Position=UDim2.fromScale(.5,.5),Size=UDim2.new(1,-6,0,24),BackgroundTransparency=1,BorderSizePixel=0,ZIndex=20},l),{BackgroundColor3="LensTint"})
aa(m,7)end
h(m,o and g.Hover or g.Leave,{BackgroundTransparency=o and.8 or 1})end
local o=a("UIScale",{Scale=1},l)
l.MouseEnter:Connect(function()
n(true)
h(o,g.Pop,{Scale=1.08})
ae"Hover"end)
l.MouseLeave:Connect(function()
n(false)
h(o,g.Leave,{Scale=1})end)
l.MouseButton1Down:Connect(function()
h(o,g.Press,{Scale=.9})end)
l.MouseButton1Up:Connect(function()
h(o,g.Pop,{Scale=1.08})end)
l.MouseButton1Click:Connect(function()
ae"Press"end)
return l end
local function c1(i,j)
local k=a("TextButton",{Name="Close",Text="",AutoButtonColor=false,BackgroundTransparency=1,AnchorPoint=Vector2.new(1,0),Position=UDim2.new(1,-10,0,10),Size=UDim2.fromOffset(18,18),ZIndex=30},i)
local l=e(a("Frame",{Size=UDim2.fromScale(1,1),BackgroundTransparency=.9,BorderSizePixel=0,ZIndex=30},k),{BackgroundColor3="LensTint"})
aa(l,6)
local m=e(a("Frame",{AnchorPoint=Vector2.new(.5,.5),Position=UDim2.fromScale(.5,.5),Size=UDim2.fromOffset(9,2),BorderSizePixel=0,ZIndex=31},k),{BackgroundColor3="TextSecondary"})
aa(m,1)
k.MouseEnter:Connect(function()
h(l,g.Hover,{BackgroundTransparency=.76})
h(m,g.Hover,{Size=UDim2.fromOffset(11,2),BackgroundColor3=c.TextPrimary})
ae"Hover"end)
k.MouseLeave:Connect(function()
h(l,g.Leave,{BackgroundTransparency=.9})
h(m,g.Leave,{Size=UDim2.fromOffset(9,2),BackgroundColor3=c.TextSecondary})end)
k.MouseButton1Click:Connect(function()
j:ClosePopup()end)
return k end
local function a3(i,j,k,l)
local m=k.Axis~="X"
local n,o=m and i.Position.X or i.Position.Y,m and i.Size.X or i.Size.Y
local p={value=0,velocity=0,target=0,targetFn=nil,length=k.Height or k.Width,press=0,pressVelocity=0,pressTarget=0,holdUntil=0}
local function q()
if p.targetFn then
return p.targetFn()end
return p.target end
local r=ap()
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
if t~=ad.frame then
t,u=ad.frame,q()end
local w=u
local x=2*math.sqrt(k.Stiffness)*k.Damping
self.velocity+=(k.Stiffness*(w-self.value)-x*self.velocity)*v
self.value+=self.velocity*v
local y=2*math.sqrt(420)*.45
self.pressVelocity+=(420*(self.pressTarget-self.press)-y*self.pressVelocity)*v
self.press+=self.pressVelocity*v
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
ad.Wake(self)end
function p:Wake(v)
if v then
self.holdUntil=math.max(self.holdUntil,os.clock()+v)end
ad.Wake(self)end
function p:Snap()
self.value,self.velocity=q(),0
s()end
function p:SetPressed(v)
self.pressTarget=v and 1 or 0
ad.Wake(self)end
return p end
local ah={New={},Lists={}}
function ah.Clip(i,j)
local k=ah.Lists[i]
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
function ah.Look(i)
local j={}
for k in pairs(i)do
if ah.Lists[k]then
ah.Clip(k,j)end end
for k,l in pairs(j)do
k.Visible=l end end
function ah.Sort()
ah.Due=false
local i,j={},{}
for k,l in ipairs(ah.New)do
local m=l:FindFirstAncestorWhichIsA"ScrollingFrame"
if m then
local n=ah.Lists[m]
if not n then
n={}
ah.Lists[m]=n
local function o()
if#ah.New>0 then
ah.Sort()end
ah.Look{[m]=true}end
for p,q in ipairs{"CanvasPosition","AbsoluteSize","AbsoluteCanvasSize"}do
m:GetPropertyChangedSignal(q):Connect(o)end
m.Destroying:Connect(function()
ah.Lists[m]=nil end)end
table.insert(n,l)
i[m]=true elseif l.Parent and not l:FindFirstAncestorWhichIsA"ScreenGui"then
table.insert(j,l)end end
ah.New=j
ah.Look(i)end
function ah.Add(i)
table.insert(ah.New,i)
if ah.Due then
return end
ah.Due=true
task.delay(0,ah.Sort)end
local function cp(i,j)
local k=a("Frame",{Name="Chevron",AnchorPoint=Vector2.new(.5,.5),BackgroundTransparency=1,Size=UDim2.fromOffset(10,10),ZIndex=j},i)
local l={}
for m,n in ipairs{45,-45}do
l[m]=a("Frame",{AnchorPoint=Vector2.new(.5,.5),Position=UDim2.new(.5,0,.5,m==1 and-2 or 2),Size=UDim2.fromOffset(6,1.5),Rotation=n,BorderSizePixel=0,ZIndex=j},k)
ah.Add(l[m])end
return k,l end
local function c2(i,j)
local k=a("Frame",{Name="Check",AnchorPoint=Vector2.new(.5,.5),Position=UDim2.fromScale(.5,.5),BackgroundTransparency=1,Size=UDim2.fromOffset(12,12),ZIndex=j},i)
local l=e(a("Frame",{AnchorPoint=Vector2.new(.5,.5),Position=UDim2.fromOffset(2.9,7.3),Size=UDim2.fromOffset(0,2),Rotation=45,BorderSizePixel=0,ZIndex=j},k),{BackgroundColor3=at})
local m=e(a("Frame",{AnchorPoint=Vector2.new(.5,.5),Position=UDim2.fromOffset(7.3,5.6),Size=UDim2.fromOffset(0,2),Rotation=-50,BorderSizePixel=0,ZIndex=j},k),{BackgroundColor3=at})
aa(l,1)
aa(m,1)
ah.Add(l)
ah.Add(m)
local n=0
local function o(p,q)
n+=1
local r=n
if q then
l.Size=UDim2.fromOffset(p and 4.5 or 0,2)
m.Size=UDim2.fromOffset(p and 9 or 0,2)
return end
if p then
h(l,TweenInfo.new(.1,Enum.EasingStyle.Quad),{Size=UDim2.fromOffset(4.5,2)})
task.delay(.08,function()
if r==n then
h(m,TweenInfo.new(.16,Enum.EasingStyle.Quad),{Size=UDim2.fromOffset(9,2)})end end)else
h(m,g.FadeOut,{Size=UDim2.fromOffset(0,2)})
h(l,g.FadeOut,{Size=UDim2.fromOffset(0,2)})end end
return k,o end
local af={SessionStart=os.clock(),Fps=0,Ping=nil,Region="--",Listeners={},Running=false}
function af.Strength(i)
if not i or i<=0 then
return 0 end
if i<=d.PingGood then
return 3 end
if i<=d.PingFair then
return 2 end
return 1 end
function af.StrengthColor(i)
if i>=3 then
return c.Accent end
if i==2 then
return c.Warning end
return c.Danger end
function af.Clock(i)
i=math.max(0,math.floor(i))
return string.format("%02d:%02d:%02d",math.floor(i/3600),math.floor(i%3600/60),i%60)end
function af.OnTick(i)
table.insert(af.Listeners,i)end
function af.Tell()
for i,j in ipairs(af.Listeners)do
f:SafeCallback(j)end end
function af.Start()
if af.Running then
return end
af.Running=true
task.spawn(function()
local i=aA.LocalPlayer
if not i then
return end
local j,k=pcall(function()
return cD:GetCountryRegionForPlayerAsync(i)end)
if j and typeof(k)=="string"and k~=""then
af.Region=k end end)
local function i()
af.Ping=cV()
af.Tell()end
local function j()
if f.Unloaded then
return end
i()
af.Timer=task.delay(1,j)end
task.defer(j)end
local bU,aN={},nil
function af.CountFrames(i,j)
bU[i]=j or nil
if next(bU)==nil then
if aN then
aN:Disconnect()end
aN=nil elseif not aN then
local k,l,m=0,0,.25
aN=aP.Heartbeat:Connect(function(n)
k+=1
l+=n
if l<m then
return end
af.Fps=math.floor(k/l+.5)
k,l=0,0
if m<1 then
m=1
af.Tell()end end)end end
function af.Stop()
table.clear(bU)
if aN then
aN:Disconnect()end
aN=nil
if af.Timer then
task.cancel(af.Timer)end
af.Timer=nil end
local bh=au.."/setup.json"
local an={FontFamily="Gotham",Pill=""}
local function bi()
if typeof(writefile)~="function"then
return end
pcall(function()
if typeof(isfolder)=="function"and typeof(makefolder)=="function"and not isfolder(au)then
makefolder(au)end
writefile(bh,bo:JSONEncode(an))end)end
local function c3()
if typeof(readfile)~="function"or typeof(isfile)~="function"then
return end
pcall(function()
if not isfile(bh)then
return end
local i=bo:JSONDecode(readfile(bh))
if typeof(i)~="table"then
return end
for j,k in pairs(i)do
if typeof(k)==typeof(an[j])then
an[j]=k end end end)end
local function c4()
an.FontFamily,an.Pill,an.SoundEnabled,an.SoundVolume="Gotham","",true,.6
if typeof(delfile)=="function"and typeof(isfile)=="function"then
pcall(function()
if isfile(bh)then
delfile(bh)end
if isfile(bq)then
delfile(bq)end end)else
bi()end end
function f:SetLanguage()
return true end
function f:T(i)
return i=="factory_reset"and"Factory Reset"or i end
local bj={{Name="Gotham",Font=Enum.Font.Gotham,Weights={400,500,700,900}},{Name="Builder",Font=Enum.Font.BuilderSans},{Name="Roboto",Font=Enum.Font.Roboto},{Name="Nunito",Font=Enum.Font.Nunito,Label=11},{Name="Ubuntu",Font=Enum.Font.Ubuntu},{Name="Source",Font=Enum.Font.SourceSans,Label=12},{Name="Titillium",Font=Enum.Font.TitilliumWeb,Label=12},{Name="Josefin",Font=Enum.Font.JosefinSans,Label=11},{Name="Oswald",Font=Enum.Font.Oswald,Label=12},{Name="Merriweather",Font=Enum.Font.Merriweather,Room=1.08},{Name="Fredoka",Font=Enum.Font.FredokaOne,Weights={400}},{Name="Mono",Font=Enum.Font.RobotoMono,Room=1.12}}
for i,j in ipairs(bj)do
j.Family=Font.fromEnum(j.Font).Family
j.Weights=j.Weights or{400,700}
b.Fonts[j.Name]=j end
local bV={[100]="Thin",[200]="ExtraLight",[300]="Light",[400]="Regular",[500]="Medium",[600]="SemiBold",[700]="Bold",[800]="ExtraBold",[900]="Heavy"}
local function bk(i,j)
return Font.new(i.Family,Enum.FontWeight[bV[math.clamp(math.floor(j/100+.5),1,9)*100]])end
local function c5(i)
if i.Learned then
return true end
local j,k=pcall(function()
return b7:GetFamilyInfoAsync(i.Family)end)
if not j or typeof(k)~="table"or typeof(k.Faces)~="table"then
return false end
local l,m={},{}
for n,o in pairs(k.Faces)do
local p=typeof(o.Weight)=="EnumItem"and o.Weight.Value or tonumber(o.Weight)
if p and bV[p]and not l[p]then
l[p]=true
table.insert(m,p)end end
if#m==0 then
return false end
table.sort(m)
i.Weights,i.Learned=m,true
return true end
local function bB()
local i=b.Current
local j=b.Fonts[i.font or an.FontFamily]or bj[1]
local k=i.set.Weight or 500
local l=math.min(900,k+200)
local m=j.Name..k
f.FontFamily=j.Name
if ai.Id==m then
return false end
ai.Id=m
ai.Bold,ai.Medium=bk(j,l),bk(j,k)
ai.Mono=if j.Name=="Mono"then ai.Bold else bp
ai.Room=(j.Room or 1)*(1+math.max(0,l-700)/200*.08)
f.Scheme.Font=ai.Bold
return true end
function f:SetFontFamily(i)
local j=b.Current
if j.font and not self:_mayRestyle()then
return true end
an.FontFamily=(b.Fonts[i]or bj[1]).Name
bi()
if j.font then
j.font=nil
b.Save()end
if bB()then
ab.Apply()end
a8()
return true end
local cq,bl,bW
do
cq=ar"SoundService"
local i="rbxasset://sounds/electronicpingshort.wav"
an.SoundEnabled=true
an.SoundVolume=.6
local j={ToggleOn={Speed=1.65,Volume=.30},ToggleOff={Speed=1.12,Volume=.24},Tick={Speed=2.30,Volume=.07,MinGap=.035},Tab={Speed=.72,Volume=.26},Open={Speed=.95,Volume=.32},Close={Speed=.66,Volume=.26},Hover={Speed=2.60,Volume=.045,MinGap=.05},Deploy={Speed=1.35,Volume=.24},Press={Speed=1.90,Volume=.16}}
local k
bl,k={},{}
local function l(m)
local n=bl[m]
if n and n.Parent then
return n end
local o=j[m]
local p=a("Sound",{Name="FishyUI_"..m,SoundId=i,PlaybackSpeed=o.Speed,Volume=o.Volume,RollOffMaxDistance=0},cq)
bl[m]=p
return p end
function ae(m)
if not f.SoundEnabled or f.Unloaded then
return end
local n=j[m]
if not n then
return end
local o=os.clock()
if n.MinGap and o-(k[m]or 0)<n.MinGap then
return end
k[m]=o
pcall(function()
local p=l(m)
p.Volume=n.Volume*f.SoundVolume
p.TimePosition=0
p:Play()end)end
f.SoundEnabled=true
f.SoundVolume=.6
function f:SetSoundEnabled(m)
self.SoundEnabled=m==true
an.SoundEnabled=self.SoundEnabled
bi()end
function f:SetSoundVolume(m)
self.SoundVolume=math.clamp(tonumber(m)or.6,0,1)
an.SoundVolume=self.SoundVolume
bi()end
function f:PlaySound(m)
ae(m)end
function bW()
f.SoundEnabled=an.SoundEnabled~=false
f.SoundVolume=tonumber(an.SoundVolume)or.6 end end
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
local F=l:ToLocal(ao:GetMouseLocation()).X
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
local M=a0(I,20,"ShadowTransparency",0)
M.AnchorPoint=Vector2.zero
local N=z and{bd(I,3),bd(I,3)}or{}
local O=ap()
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
local aj=_%2==1
local ak=if aj then(U and 520 or 1300)elseif _==P then(U and 270 or 430)else(U and 300 or 1200)
local al=if not U then 1 elseif aj then.74 elseif _==P then.76 else.66
local aq=T[_]-R[_]
if math.abs(aq)>.12 or math.abs(S[_])>3 then
S[_]+=(ak*aq-2*math.sqrt(ak)*al*S[_])*W
R[_]+=S[_]*W
Z=true else
R[_],S[_]=T[_],0 end end
return Z and(U or math.abs(R[P]-A)>3)end
function V:Render()
local W,X=math.floor(R[1]+.5),math.floor(R[2]+.5)
local Y,Z=math.max(W+2,math.floor(R[3]+.5)),math.max(X+1,math.floor(R[4]+.5))
local _,aj=Y-W,Z-X
local ak=math.abs((t and Z or X)-A)
local al=U and math.min(28,_*.34)*math.clamp(1.3-2*aj/p,0,1)or 0
local aq=math.floor(math.min(math.max(s,al),_/2,math.max(aj,4))+.5)
local ay=z and math.floor(aq*math.clamp(1-ak/6,0,1)+.5)or 0
local az=t and X or X-ay
O(m,"Position",UDim2.fromOffset(W+J,az+K))
O(m,"Size",UDim2.fromOffset(_,aj+ay))
O(r,"CornerRadius",UDim.new(0,aq))
local aD=math.floor(math.clamp(1-math.abs(R[P]-A)/p,0,1)*18+.5)
O(L,"Position",UDim2.fromOffset(0,w[2]-az-B*aD))
O(L,"Size",UDim2.fromOffset(q and o or _,p))
O(L,"Visible",aj>26)
O(M,"Position",UDim2.fromOffset(W-20+J,az-20+K))
O(M,"Size",UDim2.fromOffset(_+40,aj+ay+40))
for aE,aF in ipairs(N)do
local aG=if aE==2 then y.X-Y else W-x.X
local aO=math.floor(math.clamp(math.min(aG,aj*.5,k*(1-ak/4)),0,k)+.5)
aF.Place(O,t and bc or aU,(aE==2)~=t,aO,W+J,X+K,Y+J,Z+K,t and 4000 or aj+ay)end
if not U and not V.gone and math.abs(R[P]-A)<=3 then
V.gone=true
task.defer(function()
H:Destroy()
if f.Unloaded or not n.Parent or n:FindFirstChildOfClass"UIScale"then
return end
local aE=a("UIScale",{Scale=1.025},n)
h(aE,g.Settle,{Scale=1})
task.delay(g.Settle.Time,function()
aE:Destroy()end)end)end end
function V.Close()
U,m.Interactable=false,false
for W=1,4 do
S[W]*=.3 end
ad.Wake(V)end
V:Render()
ad.Wake(V)
return V end end
local aq,bC,aD,a4,cr,cs,aj,bX,ct
do
local i="iVBORw0KGgoAAAANSUhEUgAABAAAAAEYBAMAAAAwjpnhAAAAG1BMVEX///////////////////////////////////8HBRbfAAAACXRSTlMAKFB9r+taqv8mVsscAAAcaUlEQVR42u1dPXPcRrY9AKmmI7vJQHa0DzMBxdA/wT/B8UbQBEOFJAPtWAHXYiDPMpCYPWqCITbZ2OvV5rIk59RXFTnBEPrYKlvBqCnZr5awDbygu9EXPRiSkvbVC3BPlaTRDNBfuH37nntvNwBGoxEEEsXbz/H7PoD5L/DbvQh5CiCQKI693x6YP3fNzaG51n5+HiF/acp4Zu59KFH88iV+vfMFfrv/OX5/RO4JJIo35NonpGz7+1tzz8sv8NsPX+LXb73flfl84Uv8+h1puzL//vIlfv27+f+8KeM7rw1N7n/Ic6DZYAFgAWCwADBYABgMBoPROD9AaDgm5biWAysAc4YHX/gSv/7jc/z+2PDSZ4bDWj45T+6134cR8n8Z7urz1GPz502E/IXhwPcNbz4m/DbwOOy3hHc/83iw/xvl8bb9T0g7Kcduav/ZBmAjkMECwGABYLAAMBgMBqNZfgDLH20s/LkXr6Yc9M4X+O17wmGPSRzbj5Nbnmzj2P809dgybfz8GanD5+AWlovD49m0jSBlpuTeecOv92mnSRv+1fD+sw3ARiCDBYDBAsBgAWAwGAxGs/wAln9Sf8D3hIsGJGa973HcZybv3HLcOZL37ue873u89iHh0Y89nqu8+9+QmL3ltD7/fenl9Nsyfib9+47EyZVpx5OG959tADYCGSwADBYABgsAg8FgMJrlB5gzPPQxyXn3Y+J2f/sPJrf8occzHxgO+oJwWspT52ti5ZRn+zw59PgsCMd+WbOHXnl10DJsLH3uc/z+lPD1fVJ3k/vPNgAbgQwWAAYLAIMFgMFgMBjN8gP4nPGxt0fd/mb3lz8l+e3HHk99bH6/4+W4/0zy6v14NuWxDzwui5oyvvX4scUFUi/No/c/0/bVceam9Z9tADYCGSwADBYABgsAg8FgMJrlB6Dn5f3Ly2/3c8gpz/X3nM8TDkrPvafxaHpGneXYNu/9ufkzK6ZOc9x9/k7rp5z8kbf//h7pI+XYTe4/2wBsBDJYABgsAAwWAAaDwWA0yw8wR/a9v/Ti1cfeeXr0vPwXJG7+xsulpzFoe6/dQ1+X8055bN25dqFXdt1+evrbQ+8sP//cvbCmrU3tP9sAbAQyWAAYLAAMFgAGg8FgNMsPQPPev4U7T+4F2QdPuaOfv055aUjO05vzeHJaw3mDmt9D8s69Z179LwjP9cu84J3JX/fePxvHf1Lzjr+m9p9tADYCGSwADBYABgsAg8FgMJrlBwi899/d9+LNlOs+IWfl7cOdcffkjHPyAu899995HHauJsf+Xg0Pfu7ltVfWMu9sv5+9c//pOXkXPL7c5P6zDcBGIIMFgMECwGABYDAYDEYz/QAK1fPzH3k81L5Pz+5RD2fw1JeGK//dy5m3efVPyD76hzX1Uj4czHh3H83lT0n7fiDv/rvr8XyF6vn+d0kdTe4/2wBsBDJYABgsAAwWAAaDwWA00w9wbN6P9y3c2fiPPa76xvDZO4TrWh7s55/freGyPxMO/Ii88/4ZaQPlqXM19aek3J+99/GlpC1PvDZa3v625rz+JvefbQA2AhksAAwWAAYLAIPBYDCa5wewPPMXkvNuuWpKeOYzwlN/IPnt/jv0Qo/bnhbLDma8n2+fNtKLy9+r2U8P0uYX5t/nXswepIy7mM4FaGL/2QZgI5DBAsBgAWCwADAYDAajmX4Aeg6ePUvugbfH3HJImvdel3d+l3DN0NsLb/mqPevumVe+5cnzpO7jGk79xIu5/+zlxd/zyg69WP63mH4nQBP7zzYAG4EMFgAGCwCDBYDBYDAYzfMDHHt72Z97+ef0d8slvyc8lvLZN+S8e1qG5bk23v2IxMPf1Jyb99iLx9PzDPdpBwgHp1z6qRdXD0m/7Dl5c9479prYf7YB2AhksAAwWAAYLAAMBoPBaJYfYK7mXfUvyBn4Kfk+RTWP/WXNeXtvzPf3yRn7d+Fy5S3nnSO5689r4uKUu77w9rTPezF3W/9bL/d+znvHXh2Xbnr/2QZgI5DBAsBgAWCwADAYDAajWX6AeRLbfl6TG3/f46D0jLv7hE9SjnqPxMSfeWfi75tr7B77O2SvuiJ1759SluXvT2e8Q8/W9fSUvfa0H03uP9sAbAQyWAAYLAAMFgAGg8FgNMsPQOPbL0gu+hyJZdPceMsv75D98288jhp4OfbPZuzDv1cT6647J4+CnqEPTMfE7Zn792e8/4/eQ7l1U/vPNgAbgQwWAAYLAIMFgMFgMBjN9ANQf4DNRX9qzsSn587TveePavLZQ8KjHxpO+v2MfHcbU39Yc/884bL++/vou/UsN35E8vRnvffvrfnuqXc+QJP7zzYAG4EMFgAGCwCDBYDBYDAYzfIDhF5M+njGO/AoB73v5dQfe7FwhWqcuu7d9ve9vezweLJ/Jj688uGV7b9b7wGJ1ytU3w0wT/jydw3vP9sAbAQyWAAYLAAMFgAGg8FgNMsPMF/DFe25+HXn2lNO/EvN/vSAvNvu6Zf49Z/kHXsK1f3pj8mf/RqOO0fi17QM+m69u6Revw4aU98nnN5/D2CT+882ABuBDBYABgsAgwWAwWAwGM3yA9iY+EvCh/3c+G9RjTtTruzz4NDLofc5qOWnD8hZeX83OesPPa5N75/3zu+/QM7YA6oxd8uL35L2+7F+G5f/oeH9ZxuAjUAGCwCDBYDBAsBgMBiMZvkBaGz5ey8f/iV5Px09D+9nw0lfkn/ve/ntc+S9efe8OLqC28P+xDsvP6w51y6oybu3mK/JnZ/33tt3z+PIdA//44b3n20ANgIZLAAMFgAGCwCDwWAwmuUH8PeX07ixf+68ve4t2eP+qGZ/vS2H5tfvexX78fjU47mhudeey3+ftIGeaQDC048Jx/7OO/+f5sS/8c7sb3L/2QZgI5DBAsBgAWCwADAYDAajWX6AeZKbrmoumPPOxT/28uK/q4l1W25613y+QPLn6f75fUzH4cu1ycu7rzvDz7ZvH9Xz9uYIP39EOLbv87C59U3uP9sAbAQyWAAYLAAMFgAGg8FgNMsPQHPj7bvujsk75uj+9pc1e9R9nmpz52ks3M+N9/nwI3JP6nHhlyQeTtuS1nDfhzUc+SmJx8/XtKPp/WcbgI1ABgsAgwWAwQLAYDAYjGb5Aea98+oUqjny9kz8CyT2TfPm7xLOmqKaGz9Hzqmb987he0HevXffe5ceCFd+a77zz8Xz4+j+2fl++22M/DnJk39Zc15f0/rPNgAbgQwWAAYLAIMFgMFgMBjN8gNcIDzXf7+dz0EfGK5p95q/Je+1u+PxUPruPHqvhT0nz49xBzNy5FOPH6ua32hM/rlp4y81+/ODGp7e1P6zDcBGIIMFgMECwGABYDAYDEaz/AD+u+hDbz+5fX/eY+8sPHpm/g/eu/Us6Jn5dz0eSnly3Tl6ATmnz56n9w+St3/s5fY/IvnuIcmz98/8V4QHz5MYfFP7zzYAG4EMFgAGCwCDBYDBYDAYzfIDXPgSv/7T5Lw/J3nvinDhl2R/+kMvt93msz8ke+OVx4ln7aNPCYdNPQ6sUN3/Tjn5vse1KY+ndRyTmD59D6CfD9Dk/rMNwEYggwWAwQLAYAFgMBgMBoPBYDQEQfmpmyXvXYr449S94vInr85V4AfUO6OOuhKrl4rYfKBX6ttEPPBKw+Bc3QC8C/WgTA3N9NfdwTnHVNdT7Z2I8QEPjgjAwnUcvG9Bqy3/XrEhARSHyXvce+7HP6OOup4sXAfw4469c6v8wV3ZkzhIILaQX6s2D+dpoNiauu7KH66VfxP0cZBUv+7n12oLrKlWbMia9tXdf17M25LXgZU4Oe0JifXF8svJNh3dln+vfjYILlVLXG1VbwSAFnCp0u2yN39aPHXkZ9QBrAPSv/Y6AHxmr+y4X5bLTkjgErABhGs71fGdMTBnU+zu4idplHtNmWqdqL15g7SNfCuB0LXGjEH4zeF7KwHrB+jIIq2rEVdatiUd9/yxtFYZ3SLFSuy1Uz8d7/lj6arf+yINYtqc8IapeBGITmn5hkShCuXVASzIAhe9azvA5MiNaFSMDZwf5DImKlgTspiQu0ULxeQI1c4BotuNvRqy8Xg8rj6FIdqLYRujqQGXQFcGXaeEg5phl4WyI0G/xaTSL4licqQQLH+oI0hEOBwijKfnmXsGladBBmkDxeFuRQIWJCYKqjhCQAWlBQBLsbcEHQ69KaFbIaLTG74gMflKFf1qHQDWcZhOd+Jg+/am7Z/AycAgRXlzvn0TFzs43E4DIjjF4fbtXnVqiNWtdnul69UxGAy8pTxLASD35mZcKAHRlkE7ni0A3V6Ew5sIb3Sn+rEDJOT/k6+2b/fHmJaVdxSADvIkq1MBHUx6qRm2/M846Gm4QRIbsjhMMFTk5nVMdmSugpMjfEqLKg42lVdHgCSrTFg72h3kvcqo976pTLt1s5rcrtQBLMg8iaY6+WMCZH82MtxB6maprTvKkKVhlCdIXN8ibWHspnRqdFoA0D51yIX+dbypJy5teOFfGwOegum1JSZJliL0a5kkHeRkmdBjMNh0c1f0+gbfxOcXABEVI2CoplWAzN2iPXJtd4O0IXGYANlNJ4ULMt8OMRpC3k7J9JTFYZLdVETcV7vdtRxQQXe1SzRnGAMiqujO7lZLBu2KkrENq9QBrGMkkFU7sYYddGOcYMF0VnQN4nLklAD2gFdAXLjBMWvrkIjtlQjFeKz8SSdWr5LBCwMAyAdZGgCIKipOBcjGqqALhqcCpTaydsdAuFaZjdsiwsiSGKHHQMRwc1dslWUFK/G5BWADPyVAdguXpgQgO/3+K9JYatlmOSTrGCHWM3vopqeQRQJkyq34V1rttgSggnbLiHqBWHcmRJ4462i1rf91XVp38jGkKmBB5gmQ+lIM0V4GrN4K2iXc4AcxCkBByFIAYqu/MxVQtXs4GPTH1QVzdau1tOLsmyKIgSirsfJ0dQNVlAuGbyYixuuxntnjo4p2jHI9LhvGKNNj0FkBdm0DO7Sg5fMKwKrMdwDgJA1u+DZa6jpSp+oiTOwgWT0kZJ4gyoE0QOYsvACvAGDPiXsEACNg6FZ+YNmoAIycqhYtFOODzbEzNIR0a2tGrch1jKYCXAKZXmYTxJgR/1qVwUp/C1jpb8nwqlsWIHrfxIAT2w4m2wmAQWXB1GzBt3A/6vejAAAUnVFJMNU6z2jN/2KkY3C7KsoZYozQkXqwojwRV2NEcA0UUWFX6d5mjUKvFwDRstOJ2oHdbtlC0/6LlwFoxYkaQpgd6Wcb4BUEMiAJYvK8A11MUX4hkI9fjxMgG7+emI6eINQqIJ8kIkLibLFBkg2G5aAbaRqOPJlakHmCGD4pUjhRZPkdE+h7tYFacpzYSf+GDC6RKkRklx5qGCy0tDVekqMCy7iiP96ozEoBFIhtyzVSdU7HBxRknljzWOAVwiUJhQQY6ukUwBHC7NYUHZ7hB+iUpmqWRstOpvsHibbyTQOXlgDRrtgxIQiv39syhEoBSPVllJLppYLYfyNT7cCtXWm0jOFWGCfbKM0da4shG25ITYJ1HcYHRurQK0PuO7sUoD52wjeo+GWqDlGip0MkWJBAsLZTim2HLD1by67a/BqAK5FdjDIlu+Y5hatRhQmkUy5IqE/OabIrKBl/hCLQzVOIITHJAWTqY2NTu6tPziMAIYCIrqdGrBda0B6alS2jbbN0tiFrFZTUxl5iL5N09Zx2QiawKtbei6FVAaRZHfyU6Ouym0YFlHVUV2htAUTZezhENbnJe71er2cHrgAu42ATF5GpchkmS0/oXA/XAGBXlfaoQhuTXq/XO0JLaysyerL6BBIE52ymRILlCEeGUCZIkGKwbUxLAHEOLJSKSYlzCYAol3GnxnEZr8cwFoF5DrvjI+PwGJ3eykL3Ss8kIgBx1SIqEMOqWK1utZgZK0BYvSSifMdelxm9KwvPriYKQOB/qqtUOeJBuRhrO1qcvkbGAGSeaEteGLU7ciXsWfp2GT/pD7dKXbSbQq8VtxUK51nsbiABLnYrjgFX0NnIESL/aznO/9ZcQsSEl11etlGD8ywtoa/Gy1H7y2ATQQcoSn/sYM84PM7wO2bmWWdKEK9FYS0ERdZJo2KJ9epUQDGyTRy566zXqDLJk4oCAJbajjGKXgwnACWhWnZ/z0ahWRCx2kJaQmF9Y9I+4hMn7kPbxB0cOl9GW+bI0rBNfRoFcB5drbVklgIjrTtlVq5mnRUznajF0I7Po1nCejVuzeuoOPjqHd3M2mbMq/PcrdSXSwHI0jC2KlZEzgwxKiCzFcdISlVsLGZRFW5bh7YAMkqtxYaUmVU7xDoM/Efd7/f7/Sjs9/v9vi09oKtvlRiKyAg4ACFPrPdnhxCSVGvjgjBFaVkP8WlEM5fU6ZEVwO7RQRLn3hhEdpAl0IveyS04XyqnqnGUfB0nGG5hKsrQ9S2YmoZ2YVzdQdcNYqY+iRPjDbBWlITME6T/5dYZaBPQGaOGJ5fXpVGc6DoGZYuCKjfcjIGli6W3XEFJYPhHICrqbL0aq8YNrfpYe4akx9k7GJXGW2CWr06AvDqXL/+BFN0C8Pp1AmSbnQhYsW1/ZXlgF6dHnjvIANyGKFshjJZR0jhNZC5MuChOxsmVdwgGrbbbbep3zLEMZGqKUIl2u92+dLo9tdRuy6Dd1n+3yiFRwaVYbJDVO4O0KjYEsa2cL8CyHaKK98o64rJFpo7QSFE2GAyU854n2MEasgQLOHGezBgQzsuVVTSKmeZJAKgwFlHhHGJZyQYTU0ppeouoqCjQqflbTA40wc92N8cKsWm7MgK32i77NMvnYgTNWJUKW+aJTSZ2EmRZChQJxCUMkLzDEhB4Ki/TXoR81tr4HhgiWNmSGJ19nbYCxLsGOOKchEky061JAuT4LAbEdechzLFciQlA5Y4FpGRl2cPKFl5ZfVuqXc0Gi9KMc0pBz8Re36UcYKV/w1csZKgnibZiq66IWgWQJ9Be8h0rU6aYwbYjgLtp/hUQFO+4BER5ipAGUZRc6S7KKQHIxr4FNi0dE4WlT44ALH1yhKClXJEACH8TSK2KLWCD3CLLjC9gIyCRR6uKcRmJqSMpW2TrCLp2ebLP9jK2tXtj5epxi0TmMiWvBovFWeaNxImS2opX9BmKKE+mJyiRP08PhHGCDEEbN0YJgO7iojZds7HR+gEQkD7NUAAjXImuBot2Wko6FeOKgOJEC+jZiQylEZh5xv2uQnuxxow8DwsYDBQGg8FAFfRak8Bxg4h0qWKL0q/auWFVgFksNN22qtiuwpkLvpZ17AXtdnul8jBkjtUbwBBYaoEqn9dYWsTrs0jAReCmKg6nbGXjDioc77XfaRqQecGIIgGwCSBciQHRXgR0YN/EkPcQ4zK2bZ+CWQpARFhaLOkRMudDdHYBhq8oM3pXFuBws6qzzo2s6uwvVdOqxORgk4SuRZQnVsVmpV9VGhY4LJ/XHmLY67SP2V9qTR1FORWsv07ITLTCGNmfAeBHMii3UyDfPqMnKgCy/lcJWV1kxUpAjeWgp09v0/3noPeVDpaMFfTSg2JysO3bo3m9DqIKoAOUSXAZJHa3PZGEArKdd3lcswUg643HlNW8CxG05lFGQt0tTLaTjIauMQJOFFDsOH4PVZqAeUL8BfY6q9uF77HRIzw+8rSx0oN4snk0OagMzO54fGYmnQsBRZ6ZMqIzVc96/R2xcaecD9mgP07DGFEx/mo78Y0qJ9LUdivtVKMADsZjS49LP5/odnsRmfLCxmuKDxIAYDB4L2tPBaZqgdSNyIKZcFlqu6otf61i3Zy2JqBzumvtoK9bMI+26mC2dWSDwV+RVBz2KhvjIoDs9nbi9+7MnpQhoAXPdC15cFLz3ZQAkB8Ge4DA4WBKa14kgXfi0xGeAsgT12w7BmKr3aapYmKj3W63L8UfqgFq3NYAsNrv9/v9r9GPvbZW5k15Yxldv+wijhdpP7WKdeaLZYERpQWXYn2dsGkAiqomEsFHnPsm2iB97/2PZZTpsnmIU0vP7BkL532KTx9RragETWKQfuzIKgAqh0bL6nXBLmcS6Ghba/k/IQA1KMnKJWeiW9nQrdXzRuqyAxsJIa6+oFTtq3+KAaD7p26H2BthnKUg6QxZGizHxq1nSjFzUxge/grU7CAKABLYwxrE1fcRAGuZOAurGl4x/K8yY203Nqx4RGVHTIA9nKE1p+UO6CCpKoAaWZLFmC5nIsJkPB4jjKl35T0FYNqv4QYg0KuMS/Jcbbn2Z0poz6v1/JI0rb1y9oatRWMVt8s1TESAxBA5CbcPES53Y9HdKL0IZoy0M995lyGQVRWAoUrh0nupgD29+IelRNUuPYUzEULblI+kSVZdKPOcF9rtNT2iNY8lCD3jE5bFmHKnFEApJ/KkzEfN1MW4g3x7MBikWBZr/xcawOaFblqFXSbpWJ6dqTCGCoEoh4gM1w6dhrOSq7nSstVhxp3ewRgKHYyGWL5SWncI2ytbbenSj0i2S1mHUZlEAWRKaLIUv98acKIWAGCtfGRJdenJTC0L9qu1ogxgjK33aWx0wTrwKaBEXNRJGs1iKaPKC3ZFiacVQKmfqFZS4YoRkyHCLZl/qACIM4lgmQ9OtnTcwjL2EAtk6NhAKRH7Uq3sjidjFQAoxuPJNTMRonywmegobFgmU2aGVI1L2nPLrRCkDoSeBaDCGNhNpvPuzm3QrgELMp/hA02nHlhRUtxBihUZbiEf6JQ1IQtjudSa1rSFQ3ymx3Tdcp5oWgGUqaoqpF/BTJIsBc72ugKhZ8j5j9wTANmhXhwAGKa4FOvdAaNy3oRXCyx3kK5GNlBKxb4U2cH2QAVAdDIYbJcDPEIGKB00K2vPNseqmBwMyNy0mXuuDgAxEmoBWFthFWfmiAR0ESUD+mklAfXkiNr99j97Ni113VkjIwz1AjQqKe5Pt6YWkXrBskm+HZf5OK0AgEyPAc0myDaVzdHbPSrG5/AGzQMFVvrAR33o/Cgz6Fci48cmW88yfKa/IVM6G24Fy3Z3gJ2e15fW1CdRsdByk3MGo9y7Hv+NSFmW6mp3fddK5jOnW9eXrm5ry+Mn6o2pUoACn8UJRIua2LUO0uRr3a0+Kq7uLI3W/pskoOI2vel2KY3yxjUAV8rEgABAtrlVuz1S1hpbFREdboU3rokNEjiR0woAuLm1dHW7OrJZv76ppwlApqTvtaw208lsSiZHXgrdVnjjjaSB4xMllwAELZoMQzTAx/RpLG9QNTMkee2narATJZe+OQ56slpHsFG5K0ujlavBojd5lrukb2mlN1Sz6/Z8un62Jr11Pfzm9fGiJLKYANmm3rlrB/jTdQDJ1/LfdWMiqa61Y+pStS5u1HgfszRa+ub1h53yEwK4SeouDqd1vxOxoRua187S2kQoq/s4bYllacZBPf05U6GsuFOce7vIT9VgNxUCGUhSB4C9QFbvGqLiPdfdCd2+gBYNcpnfJ5X2+CXWSuMRgqWWxGSnbDuNr6hU2/aySFBM7Voww628RSCULuM6S8PaMOpuimBJFskHCECA/wC6bX/X7/m3h4ut6R3D5/Q419QxvalaTOvhK9Sxe9bW6vpt2lNYbQFndGThOn7cgdhCr+bHK1HvtDGdOUqrLbLt/f9NAD7ogIipExneodrpOmpK6055aWlO5uA9+nbOtkw3ZDCzvOl2V7+ZOUoixgAMBoPBYLw7/hdvjxLdpBWLygAAAABJRU5ErkJggg=="
local j=au.."/sheet1.png"
local k,l,m
k,l,m,aq=1024,6,40,40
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
function bC(r,s)
local t=false
if typeof(getcustomasset)=="function"and typeof(writefile)=="function"and typeof(isfile)=="function"then
pcall(function()
if not isfile(r)then
if typeof(isfolder)=="function"and typeof(makefolder)=="function"and not isfolder(au)then
makefolder(au)end
writefile(r,q(s))end
local u=getcustomasset(r)
if typeof(u)=="string"and u~=""then
t=u end end)end
return t end
local r=au.."/cell1.png"
local s="iVBORw0KGgoAAAANSUhEUgAAACAAAAAgBAMAAACBVGfHAAAAMFBMVEX///////////////////////////////////////////////////////////////9Or7hAAAAAEHRSTlMAESIzRFVmd4iZqrvM3e7/dpUBFQAAAGlJREFUeNrdkbENgDAQA50oJUNkFAZCsBKjUDEKLR0FBUeDlE8eiR6XZ+nltwOqFdUKWPNjDoBgK+4I4uoLSDvisAcmxGJBR9RswSmRqxSoCYYL9i9Qv6+o3oIkV+FLyW4GN1QzZfhc/wZ2pjY3TCUjrwAAAABJRU5ErkJggg=="
local t
function b.Cells(u,v,w,x,y)
if t==nil then
t=bC(r,s)end
if not t then
return end
local z=e(a("ImageLabel",{Name="Cells",BackgroundTransparency=1,Image=t,ScaleType=Enum.ScaleType.Tile,TileSize=UDim2.fromScale(1/v,1/w),Size=UDim2.fromScale(1,1),ZIndex=x},u),{ImageColor3=function()
return c.PaneMid:Lerp(c.Deep,.72)end})
if y then
aa(z,y)end end
function aD()
if p==nil then
p=bC(j,i)end
return p end
function a4(u,v)
if not aD()then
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
return Vector2.new((w-1)*aq,l*m)end
local function u(v)
local w=b.Painted[v]or b.Painted.Accent
local x=w and w.Stops[#w.Stops].color or c.Accent
if.2126*x.R+.7152*x.G+.0722*x.B>.85 then
return c.Ink:Lerp(c.AccentDeep,.25)end
return Color3.new(1,1,1):Lerp(x,c.Calm)end
function cr()
return u"Toggles"end
function cs()
return u"Sliders"end
aj={live={},connection=nil}
local v=12
local w=.42
function aj.Stop()
if aj.connection then
aj.connection:Disconnect()end
aj.connection=nil
table.clear(aj.live)end
function aj.Release()
for x in pairs(aj.live)do
x.hovered,x.held=false,false end end
function b.Grain(x,y,z,A,B,C,D)
local E=aD()
if not E then
return nil end
local F=e(a("ImageLabel",{Name="Pixels",BackgroundTransparency=1,Image=E,ImageRectOffset=Vector2.new(B,0),ImageRectSize=Vector2.new(z*m/A,m),Size=UDim2.fromOffset(z,A),ZIndex=y},x),D)
a("UIGradient",{Transparency=C},F)
return F end
b.ENDS=av(0,0,.28,1,.72,1,1,0)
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
local x=av(0,.75,.5,.3,1,0)
function bX(y,z,A,B)
local C=aD()
local D=e(a(C and"ImageLabel"or"Frame",{Name="Pixels",AnchorPoint=Vector2.new(0,.5),Position=UDim2.new(0,3,.5,0),Size=UDim2.new(1,-6,0,m/2),BackgroundTransparency=C and 1 or 0,BorderSizePixel=0,ZIndex=z},y),{[C and"ImageColor3"or"BackgroundColor3"]=A})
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
local H=ap()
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
self.pace+=(v-self.pace)*(1-math.exp(-I/.16))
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
if aj.live[G]then
return end
aj.live[G]=true
if aj.connection then
return end
aj.connection=aP.Heartbeat:Connect(function(J)
J=math.min(J,.1)
local K=os.clock()
for L in pairs(aj.live)do
if not L:Step(J,K)then
aj.live[L]=nil end
L:Draw()end
if next(aj.live)==nil then
aj.Stop()end end)end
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
if J and ao:GetLastInputType()==Enum.UserInputType.Touch then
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
return G end
function ct(y,z)
for A=0,7 do
local B=A/8*math.pi*2+.3
local C=a("Frame",{Name="Bit",AnchorPoint=Vector2.new(.5,.5),Position=UDim2.fromScale(.5,.5),Size=UDim2.fromOffset(4,4),BackgroundColor3=c.Accent,BorderSizePixel=0,ZIndex=z},y)
h(C,g.Intro,{Position=UDim2.new(.5,math.cos(B)*(15+A%3*7),.5,math.sin(B)*(12+A%2*7)),BackgroundTransparency=1})
task.delay(g.Intro.Time,function()
C:Destroy()end)end end end
local aE,bD,aF,bY,cu,cv
do
local i="iVBORw0KGgoAAAANSUhEUgAAAhwAAAAwAgMAAAAnYUuLAAAADFBMVEX////////////////1pQ5zAAAABHRSTlMAWqr/q1J2EgAABHBJREFUeNrtmLFv20YUxn9HMaJkDWYBB1DaoNKgpV3UApmtC9A/oEMSoJ08ZCjQRf+AIyZTt6p7Bi0BAmXJkG4xdDCQAt1YFOhSDQLaIiqQgYNS0Qql63BHi6I9KJabGKgfIPL4ESS/e+97794JLu3SNrKrt9LRlS9PYu/Milp3zUgMFjKP4f7Hn69N7GCg9cKMKlqP8tiWPjqnDzr9fr/f7wc5uDM3Z08/+lqHBvr723kOE4NjzxS7xe5GE9daa60nOVhrezuGprmppVjkME+/SZ9sTmrxBt6gbgalHH70mfHQ3nfwa9lASn8erGLV2ZXrW+YJH38jrdwzp4P0uiIBCtG2AjAeGEigEMG2WsU6IWJgxNuaNJNNeBys0IFmAFAJvRFAIQZoKsALzS+LLYBmeC5xyVtXAexEyQ5AaQwwrANEkKxizgIY+gAMH74cb8SjEjz72BkdA7sKoB4sXAB3BBD7aaXwDVZQxD6IGIh3AHjdntU34uHe/OKDm34KlKcm2oedFwB15UgR6FKWR13h+ugSlF4Bi5w8ixKETWFHrq+Potwri26qDxvtuRd2AFpGKQmwHYATAS1wAkigosAGa2nbIXiRFf1ofX/MVG+q28fyaAM4b+BpALRIGtUIlX2mBYsAVFrU1eorkwZULY9G9Yw6tfIQMYyMT2flvTbChiS7nIiUglitp9My7PXsrIpvwWNHSCM1eSyP0giSOqDRD+4pFOAr0C6gQcgTbvjk7rVvAFgcStEJ7KzuB+vz+LTYfQzgPIPGEJO2Ng8k9KZmyr4CbekWuwbLyHBZT9vd4iwVfW/vDHEpp/KgHpzMAwlw5ZR3tHLXw0bVVpLGcFxdn8dPs/Yt61ArD1oK9AsjgL2y8cMuwP2lLjUk/vJNEZFNnGn5WB7tWfEMdb0ZVuziOccJ6AD7iHlHsg8iAWhJ2Df1fd+mpTDlfKtb7KUti21OnDl0grfnUZnY6uHE6UqzizephTwHbwJQC2HX8HgOhQn2sGJNu9BUJlBbr4K4QB+4Yxxq5WGmOJIgcIdjHwnuK4BXfpqnSNAlbFFdFYiVhzuEsb8uD3E7FeHi0MqjFIFJ3Egetmc9JwH39W3A8SGSCnASWDhAI8q/dGoDNG3DrLduXITWWst7Zu22TZjCCylMoKZIWw/Tt0VQUxQUhcj0HwwCzsOy/UcltJko8UJEki4QlRF4hkeYxajFeLZ5rnS90dlZrNaIf+wy03rArI0WEFcBGiM4ugPAkyzG2OtfTUyJuHH3++om/sj3hZmL/ZUecLmwLDEx0PoHk6WteLO+sGX8nZzC4wCT/848t6dYYlv6yJaITfvT0/YNHbOnSVb3Ddy9dmIvgWtqyqb9qcsfTwD4LYs+NSnwGhh7j3589IuBv/rwAeSwBMZ1gN8fvnx83pvKZW5k95DH9TqLASLa/IvidPh2mhvw0Z/8dd3W65/tbiuDAUj1bv93EPI9/u9waf9r62g9uQAHtNbJBTg4FyQslzwuKI8AYt7/4aLYv/Gcw74ZhNS5AAAAAElFTkSuQmCC"
local j=au.."/symbols2.png"
local k={"keyboard","check","triangle-alert","circle-x","bell","info","search","grip","chevron-down","chevron-up"}
aE,bD=27,10
local l
local function m()
if l==nil then
l=bC(j,i)end
return l end
function aF(n,o,p,q,r)
local s,t
local u=table.find(k,o)
if u then
s,t=m(),Vector2.new((u-1)*aq,0)else
t=a4(o,p or"")
s=t and aD()end
if not s then
return nil end
return a("ImageLabel",{Name="Icon",BackgroundTransparency=1,Image=s,ImageRectOffset=t,ImageRectSize=Vector2.new(aq,aq),ScaleType=Enum.ScaleType.Fit,AnchorPoint=Vector2.new(.5,.5),Size=UDim2.fromOffset(q,q),ZIndex=r},n)end
function bY(n,o,p)
local q=aF(n,"chevron-down",nil,15,o)
if not q then
local r,s=cp(n,o)
r.Position,r.Rotation=UDim2.new(1,-16,.5,0),90
for t,u in ipairs(s)do
e(u,{BackgroundColor3=p or"TextSecondary"})end
return function(t)
h(r,g.Settle,{Rotation=t and-90 or 90})end,r,s,"BackgroundColor3"end
q.Position=UDim2.new(1,-16,.5,0)
e(q,{ImageColor3=p or"TextSecondary"})
q.ScaleType=Enum.ScaleType.Stretch
local r,s=TweenInfo.new(.09,Enum.EasingStyle.Quad,Enum.EasingDirection.In),false
return function(t)
if t==s then
return end
s=t
local function u()
q.ImageRectOffset=Vector2.new((table.find(k,s and"chevron-up"or"chevron-down")-1)*aq,0)end
if not f.Toggled then
return u()end
h(q,r,{Size=UDim2.fromOffset(15,1)})
task.delay(r.Time,function()
u()
h(q,g.Reveal,{Size=UDim2.fromOffset(15,15)})end)end,q,{q},"ImageColor3"end
function cu(n,o)
local p=aF(n,"check",nil,14,o)
if not p then
local q,r=c2(n,o)
return r end
p.Position,p.ImageTransparency=UDim2.fromScale(.5,.5),1
e(p,{ImageColor3=at})
return function(q,r)
if r then
p.ImageTransparency=q and 0 or 1 else
h(p,g.Hover,{ImageTransparency=q and 0 or 1})end end end
b.BAR_CELLS=aE
function b.Bar(n,o,p,q)
local r=m()
local s=a(r and"ImageLabel"or"Frame",{Name="Bar",BackgroundTransparency=1,BorderSizePixel=0,ZIndex=o},n)
if r then
s.Image,s.ImageRectOffset=r,Vector2.new(0,aq)end
e(s,{[r and"ImageColor3"or"BackgroundColor3"]=p})
return function(t,u,v,w,x)
q(s,"Visible",u>0)
q(s,"Position",UDim2.fromOffset(0,t))
q(s,"Size",UDim2.fromOffset(u*w/v,4))
if r then
q(s,"ImageRectSize",Vector2.new(u*bD*2,8))end
q(s,r and"ImageTransparency"or"BackgroundTransparency",x)end end
function cv(n,o,p)
local q,r=aE*bD,ap()
local s=a("Frame",{Name="Fuse",BackgroundTransparency=1,Size=UDim2.fromOffset(q,4),ZIndex=p},n)
local t,u=b.Bar(s,p,"TextMuted",r),b.Bar(s,p,function()
return o end,r)
t(0,aE,aE,q,.78)
return s,function(v)
u(0,v,aE,q,0)end end end
local bm,ay,bZ,b_,al,bn,aW,b0,b1,b2,b3,cw
do
bm={}
ay={}
ay.__index=ay
local i={Frame=true,Card=true,Container=true,Instance=true,Holder=true,Page=true,Scroller=true,Button=true,Label=true}
function bZ(j)
local k=setmetatable({W=j,Built=false,Queue={},Tracks={},Scope=cL(true)},ay)
k.Meta={__index=function(l,m)
if not i[m]or k.Built then
return nil end
k:Build()
return rawget(l,m)end}
return k end
function ay:Mount(j)
if self.Built then
local k=aI
aI=self.Scope
local l,m=pcall(j)
aI=k
if not l then
error(m,0)end
return end
table.insert(self.Queue,j)
if not self.Scope.hidden then
self:Schedule()end end
function ay:Schedule()
if self.Built or self.Scheduled then
return end
self.Scheduled=true
task.defer(function()
self.Scheduled=false
if not self.Scope.hidden and not f.Unloaded then
self:Build()end end)end
function ay:Build()
if self.Built or f.Unloaded then
return end
self.Built=true
local j,k=self.Queue,aI
self.Queue,self.Building=nil,true
aI=self.Scope
for l,m in ipairs(j)do
local n,o=xpcall(m,debug.traceback)
if not n then
warn("[FishyUI] could not build a control: "..tostring(o))end end
self.Attach()
aI,self.Building=k,false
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
function ay:Track(n,o,p)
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
function ay:CatchUp()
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
function ay:Shown(n)
if self.Scope.hidden then
self.Waiting=self.Waiting or{}
table.insert(self.Waiting,n)else
task.defer(n)end end
function ay:Seen()
return self.Built and not self.Scope.hidden and self.W.Holder.Visible end
al={}
al.__index=function(n,o)
local p=al[o]
if p~=nil then
return p end
local q=rawget(n,"Host")
if not i[o]or not q or q.Built then
return nil end
q:Build()
return rawget(n,o)end
function bn(n,o)
return setmetatable({W=n,Host=o,Order=0},al)end
function al:Mount(n)
self.Host:Mount(n)end
function al:Control(n)
return setmetatable(n,self.Host.Meta)end
function al:NextOrder()
self.Order+=1
return self.Order end
function aW(n,o)
return a("UIListLayout",{Padding=UDim.new(0,o),SortOrder=Enum.SortOrder.LayoutOrder,HorizontalAlignment=Enum.HorizontalAlignment.Center},n)end
function b0(n,o,p)
o.MouseEnter:Connect(function()
local q=p()
if q and q~=""then
n:ShowTooltip(o,q)end end)
o.MouseLeave:Connect(function()
n:HideTooltip(o)end)end
function b_(n,o,p,q,r,s)
local t,u=0,ap()
local function v()
if t==0 then
return end
local w,x=am(p.Text,13,Enum.Font.GothamMedium)*1.04+12,t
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
function b1(n,o,p)
local q=a("Frame",{Name="Row",BackgroundTransparency=1,Size=UDim2.new(1,0,0,o),LayoutOrder=p})
local r=e(ac(q,{Name="Label",FontFace=ag,TextSize=13,RichText=true,Size=UDim2.new(1,-10,1,0),ZIndex=2}),{TextColor3="TextSecondary"})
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
function b2(n,o,p)
local function q()
return p().Strip()end
function n:AddKeyPicker(r,s)
bm.KeyPicker(o,q,n,r,s)
return n end
function n:AddColorPicker(r,s)
bm.ColorPicker(o,q,n,r,s)
return n end end
local function n(o,p,q)
local r=a("Frame",{Name="Header",BackgroundTransparency=1,Size=UDim2.new(1,0,0,20),LayoutOrder=1},o)
local s=ck(q)
local t=not s and a4(q,p)
local u=14
if s or t then
local v=e(a("ImageLabel",{AnchorPoint=Vector2.new(0,.5),Position=UDim2.new(0,0,.5,0),Size=UDim2.fromOffset(16,16),BackgroundTransparency=1,Image=s or aD(),ScaleType=Enum.ScaleType.Fit,ZIndex=3},r),{ImageColor3="Accent"})
if t then
v.ImageRectOffset,v.ImageRectSize=t,Vector2.new(aq,aq)end
u=24 else
local v=e(a("Frame",{AnchorPoint=Vector2.new(0,.5),Position=UDim2.new(0,2,.5,0),Size=UDim2.fromOffset(4,12),BorderSizePixel=0,ZIndex=3},r),{BackgroundColor3="Accent"})
aa(v,2)end
local v=e(ac(r,{Text=p,TextSize=14,Position=UDim2.fromOffset(u,0),Size=UDim2.new(1,-u,1,0),ZIndex=3}),{TextColor3="TextPrimary"})
return r,v end
local function o(p,q,r)
local s=a("Frame",{Name=q,Size=UDim2.new(1,0,0,0),AutomaticSize=Enum.AutomaticSize.Y,LayoutOrder=r},p)
bT(s,d.CardRadius)
a("UIPadding",{PaddingTop=UDim.new(0,d.CardPadding),PaddingBottom=UDim.new(0,d.CardPadding+2),PaddingLeft=UDim.new(0,d.CardPadding),PaddingRight=UDim.new(0,d.CardPadding)},s)
aW(s,9)
return s,s end
function b3(p,q,r,s,t,u)
local v=bn(p,q)
v.Name=s
q:Mount(function()
local w,x=o(nil,"Groupbox_"..s,u)
n(x,s,t)
local y=a("Frame",{Name="Content",BackgroundTransparency=1,Size=UDim2.new(1,0,0,0),AutomaticSize=Enum.AutomaticSize.Y,LayoutOrder=3},x)
aW(y,d.ElementGap)
v.Card,v.Frame=w,y
w.Parent=r()end)
return v end
function cw(p,q,r,s)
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
aM(u,9)
w=a("Frame",{Name="Lens",BackgroundTransparency=1,Position=UDim2.new(0,0,0,3),Size=UDim2.new(0,0,1,-6),ZIndex=3},u)
x=a3(w,aV(w,7,3,false,true),{Axis="X",Width=0,Stiffness=260,Damping=.8,MaxStretch=16,StretchPerSpeed=.04,Squash=2,PressX=0,PressY=0})
t.Card=C
C.Parent=r()
q:Track(u,function(D)
y=D
return B end)end)
function t:AddTab(C)
local D=bn(p,q)
D.Name=C
function D:Show()
if t.ActiveTab==D then
return end
t.ActiveTab=D
ae"Tab"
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
aW(E,d.ElementGap)
D.Frame=E
D.Button=a("TextButton",{Name=C,Text="",AutoButtonColor=false,BackgroundTransparency=1,ZIndex=4},u)
D.Label=e(ac(D.Button,{Text=C,TextSize=12,TextXAlignment=Enum.TextXAlignment.Center,Size=UDim2.fromScale(1,1),ZIndex=5}),{TextColor3=function()
return t.ActiveTab==D and c.TextPrimary or c.TextMuted end})
D.Button.MouseButton1Click:Connect(function()
D:Show()end)
if not q.Building then
A(true)end end)
return D end
return t end
function al:AddDependencyBox()
local p,q=self,self:NextOrder()
local r=bn(self.W,self.Host)
r.Dependencies={}
local s=nil
local t
self:Mount(function()
t=a("Frame",{Name="DependencyBox",BackgroundTransparency=1,Size=UDim2.new(1,0,0,0),AutomaticSize=Enum.AutomaticSize.Y,LayoutOrder=q,Visible=s~=false},p.Frame)
aW(t,d.ElementGap)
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
function al:AddLabel(p,q)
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
w=e(ac(nil,{Name="Label",Text=t.Text,FontFace=ag,TextSize=13,RichText=true,TextWrapped=true,TextTruncate=Enum.TextTruncate.None,TextYAlignment=Enum.TextYAlignment.Top,Size=UDim2.new(1,0,0,0),AutomaticSize=Enum.AutomaticSize.Y,LineHeight=1.15,LayoutOrder=u}),{TextColor3="TextSecondary"})
t.Instance=w else
x=b1(self,22,u)
w=x.Label
w.Text=t.Text
t.Instance=x.Row end
if not v then
t.Instance.Visible=false end
t.Instance.Parent=self.Frame end)
if not s.DoesWrap then
b2(t,self,function()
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
function al:AddStats(p,q)
local r,s=nil,p
if typeof(p)~="table"then
r,s=p,q end
s=s or{}
local t,u=self.Host,self.W
local v=self:Control{Type="Stats",Text=s.Text,Values={}}
local w,x,y={},0,{}
local z,A,B,C=self:NextOrder(),true,false,0
local D=ap()
local E,F
local function G(H)
local I=y[H]
if I then
return I end
I={Name=e(ac(E,{Name="Name",FontFace=ag,TextSize=13}),{TextColor3="TextSecondary"}),Value=e(ac(E,{Name="Value",TextSize=13,TextXAlignment=Enum.TextXAlignment.Right,TextTruncate=Enum.TextTruncate.None}),{TextColor3="TextPrimary"})}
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
F=F or e(ac(E,{Name="Title",FontFace=ag,TextSize=12,Size=UDim2.new(1,0,0,16)}),{TextColor3="TextMuted"})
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
local R=am(N.Shown,13,Enum.Font.GothamBold)+6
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
O.Bar=O.Bar or b.Bar(E,3,a1,D)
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
ab.Bind(E,J)end)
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
local u=e(a("Frame",{AnchorPoint=Vector2.new(t,.5),Position=UDim2.new(t,0,.5,0),Size=UDim2.new(.5,-9,0,1),BackgroundTransparency=.55,BorderSizePixel=0},s),{BackgroundColor3="Rim"})
a("UIGradient",{Rotation=t==0 and 0 or 180,Transparency=av(0,1,1,.3)},u)end
local t=e(a("Frame",{AnchorPoint=Vector2.new(.5,.5),Position=UDim2.fromScale(.5,.5),Size=UDim2.fromOffset(4,4),BackgroundTransparency=.15,BorderSizePixel=0},s),{BackgroundColor3="Accent"})
aa(t,1)end
function al:AddDivider()
local q=self:NextOrder()
self:Mount(function()
p(self.Frame,q)end)end
local q=1.6
local r={}
function r.Color(s)
if b.Painted.Buttons then
return Color3.new(1,1,1)end
return s.Risky and not s.Disabled and c.Danger or c.LensTint end
function r.Clear(s)
if s.Disabled then
return.95 end
return b.Painted.Buttons and.15 or s.Risky and.78 or.84 end
function r.Rim(s)
return s.Disabled and.9 or s.Risky and.45 or.6 end
function r.Light(s)
return s.Risky and c.Danger or c.Accent end
function r.Text(s)
return s.Risky and b.RiskyText()or c.TextPrimary end
function al:AddButton(s,t)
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
local L=e(a("TextButton",{Name="Button",Text="",AutoButtonColor=false,BorderSizePixel=0,LayoutOrder=F,ClipsDescendants=true,Visible=not A[E]}),{BackgroundColor3=function()
return r.Color(E)end,BackgroundTransparency=function()
return r.Clear(E)end})
ab.Corner(L,9,"ButtonCorner",9)
e(a("UIGradient",{Transparency=av(0,0,1,.6)},L),aK("Buttons",90))
H=e(ab.Border(L),{Color=E.Risky and"Danger"or"Rim"})
G=e(ac(L,{Text=E.Text,TextSize=13,TextXAlignment=Enum.TextXAlignment.Center,Size=UDim2.new(1,-12,1,0),Position=UDim2.fromOffset(6,0),ZIndex=4}),{TextColor3=function()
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
h(G,g.Hover,{TextColor3=R and at()or r.Text(E)})
if M then
M.ImageColor3=R and at()or r.Light(E)end end
local R,S
local function T(U,V)
if not R then
if V==1 then
return end
R=a("UIScale",{Scale=1},L)end
h(R,U,{Scale=V})end
local function U()
I=nil
G.Text=E.Text
h(G,g.Hover,{TextColor3=r.Text(E)})
h(S,g.FadeOut,{Size=UDim2.new(0,0,0,2)})end
L.MouseEnter:Connect(function()
local V=E.Disabled and D.DisabledTooltip or E.Tooltip
if not E.Disabled then
O=true
h(L,g.Hover,{BackgroundTransparency=r.Clear(E)-.1})
h(H,g.Hover,{Transparency=.15,Color=r.Light(E)})
N(true)
ae"Hover"end
if V and V~=""then
v:ShowTooltip(L,V)end end)
L.MouseLeave:Connect(function()
O=false
Q(false)
h(L,g.Leave,{BackgroundTransparency=r.Clear(E)})
h(H,g.Leave,{Transparency=r.Rim(E),Color=E.Risky and c.Danger or c.Rim})
N(false)
T(g.Leave,1)
v:HideTooltip(L)end)
L.MouseButton1Down:Connect(function()
if E.Disabled then
return end
T(g.Press,.965)
Q(true)end)
L.MouseButton1Up:Connect(function()
T(g.Pop,1)
Q(false)end)
L.MouseButton1Click:Connect(function()
if E.Disabled then
return end
c0(L,3)
ae(E.Risky and"Close"or"Press")
if E.DoubleClick and not I then
local V={}
I=V
G.Text="Click again to confirm"
h(G,g.Hover,{TextColor3=c.Warning})
S=S or e(a("Frame",{Name="Fuse",AnchorPoint=Vector2.new(.5,1),Position=UDim2.new(.5,0,1,0),BorderSizePixel=0,ZIndex=4},L),{BackgroundColor3="Warning"})
S.Size=UDim2.new(1,0,0,2)
h(S,TweenInfo.new(q,Enum.EasingStyle.Linear),{Size=UDim2.new(0,0,0,2)})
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
local r=e(a("Frame",{Name="Switch",Size=UDim2.fromOffset(i,j),BorderSizePixel=0,LayoutOrder=1000,ZIndex=3}),{BackgroundColor3="Field",BackgroundTransparency=by})
ab.Corner(r,m,"SwitchCorner",m)
local s=e(a("UIStroke",{},r),{Color=a2})
local t=bf(r,k,nil,6)
ab.Corner(t,n,"SwitchCorner",m)
local u,v,w
local x=b.Lit(q,bL)
local function y()
u=be(r,4,x,"Toggles")
v=u:FindFirstChildOfClass"UIGradient"
ab.Corner(u,m,"SwitchCorner",m)
u.Size=UDim2.fromScale(1,1)
u.BackgroundTransparency=1
w=bX(u,5,cr,.1)
w.from=64
w.Label.Size=UDim2.fromOffset(20,20)
w:Fit(26)
w:Draw()end
local z,A,B=q.Value and 1 or 0,0,0
local C=ap()
local function D()
local E=math.min(8,math.abs(A)*1.6)+B*5
local F=l+(k-l)*z
local G=F-2*z+E
local H=F-math.min(3,E*.3)
local I=j/2
local J=I+(i-j)*z
J+=(z>.5 and-1 or 1)*E/2*(B>.01 and 1 or 0)
C(t,"Position",UDim2.fromOffset(J,j/2))
C(t,"Size",UDim2.fromOffset(G,H))end
local E=bu(520,.62,z,function(E,F)
z,A=E,F
D()end,.002)
local F
local function G()
local H,I=q.Value,c.Knob
if not H then
I=c.Glyph:Lerp(c.Deep,.4)elseif not b.Current.paint.Knobs and c.Knob.G<=.5 then
I=Color3.new(1,1,1)end
return I,q.Disabled and(H and.3 or.5)or 0 end
e(t,{BackgroundColor3=function()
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
F=bu(600,.7,0,function(L)
if L==B then
return end
B=L
D()end,.002)end
F:Set(K)end
function I.hover(K)
J=K
if u then
w:Hover(K and q.Value)end end
p.SetControl(r,i)
return I end
local function p(q,r)
local s=a("Frame",{Name="Checkbox",Size=UDim2.fromOffset(20,20),LayoutOrder=1000,ZIndex=3})
aM(s,7,true)
local t=b.Lit(r,bL)
local u=be(s,4,t,"Toggles")
u.AnchorPoint,u.Position=Vector2.new(.5,.5),UDim2.fromScale(.5,.5)
ab.Corner(u,7,"ButtonCorner",9)
local v=u:FindFirstChildOfClass"UIGradient"
local function w()
return r.Value and(r.Disabled and.6 or 0)or 1 end
local function x()
return UDim2.fromScale(r.Value and 1 or.6,r.Value and 1 or.6)end
local y=cu(s,5)
local z={}
function z.render(A)
local B=r.Value
if A then
u.BackgroundTransparency,u.Size=w(),x()else
h(u,g.Hover,{BackgroundTransparency=w()})
h(u,B and g.Pop or g.PopOut,{Size=x()})end
y(B,A)end
function z.dim()
v.Color=t()
z.render(true)end
q.SetControl(s,20)
return z end
function al:AddToggle(q,r)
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
y=b1(self,30,w)
y.Label.Text=u.Text
e(y.Label,{TextColor3=A})
z=if v then p(y,u)else o(y,u)
local C=e(a("TextButton",{Name="Hitbox",Text="",AutoButtonColor=false,AnchorPoint=Vector2.new(.5,.5),Position=UDim2.fromScale(.5,.5),Size=UDim2.new(1,8,1,6),BackgroundTransparency=1,BorderSizePixel=0,ZIndex=1},y.Row),{BackgroundColor3="LensTint"})
aa(C,11)
C.MouseEnter:Connect(function()
if not u.Disabled then
h(C,g.Hover,{BackgroundTransparency=.94})
if z.hover then
z.hover(true)end
ae"Hover"end
local D=u.Disabled and r.DisabledTooltip or u.Tooltip
if D and D~=""then
s:ShowTooltip(C,D)end end)
C.MouseLeave:Connect(function()
h(C,g.Leave,{BackgroundTransparency=1})
if z.press then
z.press(0)
z.hover(false)end
s:HideTooltip(C)end)
if z.press then
C.MouseButton1Down:Connect(function()
if not u.Disabled then
z.press(1)end end)
C.MouseButton1Up:Connect(function()
z.press(0)end)end
C.MouseButton1Click:Connect(function()
if u.Disabled then
return end
u:SetValue(not u.Value)
ae(u.Value and"ToggleOn"or"ToggleOff")end)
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
b2(u,self,function()
return y end)
if q then
f.Toggles[q]=u end
return u end
function al:AddCheckbox(q,r)
return self:AddToggle(q,bO(r or{},{Checkbox=true}))end end
local bE
do
local function i()
return ab.Get("SliderHeight",20)end
local function j()
return math.floor(i()/2)end
function bE(k)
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
local A=math.max(am(q(n.Min),12,Enum.Font.GothamBold),am(q(n.Max),12,Enum.Font.GothamBold))
x=math.max(62,am(n.Text,13,Enum.Font.GothamMedium)+10)
y=A+16+8 end
z()
local A=e(ac(u,{Name="Label",Text=n.Text,FontFace=ag,TextSize=13,Size=t and UDim2.new(0,x,1,0)or UDim2.new(1,-90,0,18),ZIndex=2}),{TextColor3="TextSecondary"})
local B=e(ac(u,{Name="Value",TextSize=12,FontFace=aQ,TextTruncate=Enum.TextTruncate.None,TextXAlignment=Enum.TextXAlignment.Right,AnchorPoint=Vector2.new(1,t and.5 or 0),Position=t and UDim2.new(1,0,.5,0)or UDim2.new(1,0,0,0),ZIndex=2}),{TextColor3="TextPrimary"})
local C=e(a("Frame",{Name="Tube",AnchorPoint=Vector2.new(0,t and.5 or 1),Position=t and UDim2.new(0,x,.5,0)or UDim2.new(0,0,1,0),Size=UDim2.new(1,-x-y,0,v),BorderSizePixel=0,ZIndex=2},u),{BackgroundColor3="Field",BackgroundTransparency=by})
ab.Bind(a("UICorner",{},C),bE)
e(a("UIStroke",{Transparency=.78},C),{Color=a2})
local D=b.Lit(n,ch)
local E=be(C,3,D,"Sliders")
ab.Bind(a("UICorner",{},E),bE)
local F=bX(E,4,cs,.1)
local G=bf(C,v-4,nil,6)
ab.Bind(a("UICorner",{},G),k)
local H,I
local J=ap()
local K={}
local function L()
local M=n.Max-n.Min
local N=n.Rounding==0 and M>=2 and M<=12 and math.floor(M-1)or 0
for O=1,math.max(N,#K)do
local P=K[O]
if not P then
P={Frame=a("Frame",{AnchorPoint=Vector2.new(.5,.5),Size=UDim2.fromOffset(2,6),BorderSizePixel=0,ZIndex=5},C)}
aa(P.Frame,1)
e(P.Frame,{BackgroundColor3=function()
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
N=am(P,12,Enum.Font.GothamBold)+4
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
H=e(ac(C,{Name="Bubble",Text=M,TextSize=11,TextTruncate=Enum.TextTruncate.None,TextXAlignment=Enum.TextXAlignment.Center,AnchorPoint=Vector2.new(.5,1),Size=UDim2.fromOffset(N+12,20),BackgroundTransparency=0,BorderSizePixel=0,ZIndex=8}),{BackgroundColor3="Accent",TextColor3=at})
aa(H,6)
I=a("UIScale",{Scale=0},H)end
h(I,Q and g.Pop or g.PopOut,{Scale=Q and 1 or 0})end
local Q=a("TextButton",{Name="Hitbox",Text="",AutoButtonColor=false,BackgroundTransparency=1,Position=UDim2.fromOffset(0,-4),Size=UDim2.new(1,0,1,8),ZIndex=10},C)
local R=ap()
local S,T=false,false
local U,V=0,nil
local W,X=0,0
local Y=0
local function Z()
local _,ak=math.min(7,math.abs(X)*3),v-4+U
J(G,"Size",UDim2.fromOffset(w+U+_,ak-math.min(3,_*.35)))end
local function _()
local ak=w+4
local az=math.floor(ak*(1-W)+.5)
J(E,"Size",UDim2.new(W,az,1,0))
F:Fit(W*Y+az,v)
J(G,"Position",UDim2.new(W,az-ak/2,.5,0))
Z()
if H then
H.Position=UDim2.new(W,az-ak/2,0,-5)end
for aG,aO in ipairs(K)do
local aX=aO.Pct<=W+.001
aO.Lit=aX
R(aO.Frame,"BackgroundColor3",aX and c.Knob or c.Rim)
R(aO.Frame,"BackgroundTransparency",aX and 1 or.6)end end
s:Track(C,function(ak)
Y=ak
return _ end)
local ak
if t then
s:Track(u,function(az)
ak=function()
local aG=math.floor(math.clamp(az-y-56,0,x))
J(A,"Size",UDim2.new(0,math.max(0,aG-8),1,0))
J(C,"Position",UDim2.new(0,aG,.5,0))
C.Size=UDim2.new(1,-aG-y,0,v)end
return ak end,true)end
local function az()
z()
if ak then
ak()end end
local aG=v
local aO=ai.Room*aH()
ab.Bind(u,function()
v,w=i(),j()
u.Size=UDim2.new(1,0,0,t and math.max(26,v)or 26+v)
if aO~=ai.Room*aH()then
aO=ai.Room*aH()
az()
local aX=M
if aX then
M=nil
O(aX)end end
if v==aG then
return end
aG=v
C.Size=UDim2.new(1,C.Size.X.Offset,0,v)
L()
_()end)
local function aX(a5)
if n.Max==n.Min then
return 0 end
return math.clamp((a5-n.Min)/(n.Max-n.Min),0,1)end
W=aX(n.Value)
local a5=bu(420,.72,W,function(a5,bF)
W,X=math.clamp(a5,0,1),bF
_()end,.0005)
local function bF(b4)
local b5,b6=C.AbsolutePosition.X,C.AbsoluteSize.X
if b6<=0 then
return end
local cx=(w+4)/2*r.Scale.Scale
local cy=math.clamp((b4-b5-cx)/math.max(1,b6-cx*2),0,1)
n:SetValue(n.Min+(n.Max-n.Min)*cy)end
local function b4()
V=V or bu(320,.7,0,function(b5)
U=b5
Z()end,.02)
V:Set(T and 3 or S and 1.5 or 0)end
local function b5(b6)
T=b6
ae(b6 and"Press"or"ToggleOff")
F:Hold(b6)
P(b6)
b4()end
Q.MouseEnter:Connect(function()
S=true
if not n.Disabled then
F:Hover(true)end
ae"Hover"
b4()
local b6=n.Disabled and o.DisabledTooltip or n.Tooltip
if b6 and b6~=""then
r:ShowTooltip(Q,b6)end end)
Q.MouseLeave:Connect(function()
S=false
F:Hover(false)
b4()
r:HideTooltip(Q)end)
Q.InputBegan:Connect(function(b6)
if not aw(b6)or n.Disabled then
return end
b5(true)
bF(b6.Position.X)
aC(b6,function(cx)
bF(cx.X)end,function()
b5(false)end)end)
local b6={Holder=u,Label=A,Refit=az}
function b6.range()
az()
L()
_()end
function b6.show(cx)
O(q(n.Value))
if cx then
a5:Set(aX(n.Value))elseif a5.value~=aX(n.Value)or a5.velocity~=0 then
a5:Snap(aX(n.Value))end end
function b6.changed(cx)
if cx then
F:Wake(1.2)end
if T and n.Value==n.Max then
ct(G,9)end
if T then
ae"Tick"end end
function b6.disable(cx)
A.TextTransparency=cx and.5 or 0
B.TextTransparency=cx and.5 or 0
E:FindFirstChildOfClass"UIGradient".Color=D()
E.BackgroundTransparency=cx and.6 or 0
F:Show(not cx,true)
G.BackgroundTransparency=cx and.3 or 0 end
return b6 end
function al:AddSlider(m,n)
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
function al:AddDropdown(m,n)
n=n or{}
local o=self.W
local p=self:Control{Type="Dropdown",Values=n.Values or{},Multi=n.Multi==true,AllowNull=n.AllowNull==true,SpecialType=n.SpecialType,Text=n.Text,Disabled=n.Disabled==true,Tooltip=n.Tooltip,Callback=n.Callback,Changed=nil}
local q,r,s=self:NextOrder(),n.Visible~=false,n.Text~=nil
local function t()
local u={}
if p.SpecialType=="Player"then
for v,w in ipairs(aA:GetPlayers())do
if w~=aA.LocalPlayer or n.ExcludeLocalPlayer==false then
table.insert(u,{Key=w.Name,Label=w.DisplayName})end end elseif p.SpecialType=="Team"then
for v,w in ipairs(ar"Teams":GetTeams())do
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
if#H>1 and am(I,13,Enum.Font.GothamMedium)>E-44 then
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
P=math.max(P,math.min(320,am(R.Label,13,Enum.Font.GothamMedium)*1.05+62))end end
P=math.ceil(P)
local Q=p.Multi and#L>1 and j or 0
local R=math.min(#L,k)*i
local S=12+N+math.max(R,i)+Q
local T=a("Frame",{Name="DropdownDrawer",Size=UDim2.fromOffset(P,0),ClipsDescendants=true,ZIndex=1},nil)
bz(T,12,40)
o:PlacePopup(T,y,6,S)
local U
if M then
local V=aF(T,"search",nil,15,3)
if V then
V.Position=UDim2.fromOffset(21,22)
e(V,{ImageColor3="TextMuted"})end
e(a("Frame",{Position=UDim2.fromOffset(10,N+1),Size=UDim2.new(1,-20,0,1),BackgroundTransparency=.82,BorderSizePixel=0,ZIndex=3},T),{BackgroundColor3="Rim"})
U=e(a("TextBox",{BackgroundTransparency=1,Position=UDim2.fromOffset(36,4),Size=UDim2.new(1,-46,0,N-2),Text="",PlaceholderText="Search",FontFace=ag,TextSize=13,TextXAlignment=Enum.TextXAlignment.Left,ClearTextOnFocus=false,ZIndex=3},T),{TextColor3="TextPrimary",PlaceholderColor3="TextMuted",FontFace=a_.Medium.FontFace})
aS(U)end
local V=a("ScrollingFrame",{BackgroundTransparency=1,BorderSizePixel=0,Position=UDim2.fromOffset(0,6+N),Size=UDim2.new(1,0,1,-(12+N+Q)),CanvasSize=UDim2.new(),ScrollBarThickness=2,ScrollingDirection=Enum.ScrollingDirection.Y,ZIndex=2},T)
e(V,{ScrollBarImageColor3="Accent"})
local W=a("Frame",{BackgroundTransparency=1,Position=UDim2.fromOffset(6,0),Size=UDim2.new(1,-12,0,i),Visible=false,ZIndex=2},V)
local X=e(a("Frame",{AnchorPoint=Vector2.new(.5,.5),Position=UDim2.fromScale(.5,.5),Size=UDim2.fromScale(1,1),BackgroundTransparency=.92,BorderSizePixel=0,ZIndex=2},W),{BackgroundColor3="LensTint"})
aa(X,8)
local Y=a3(W,X,bs.ListLens)
local Z=cd{{X,"BackgroundTransparency"}}
Z(0)
local _
local ak=S-(12+N+Q)
local az,aG,aO,aX={},{},{},{}
H=function()
for a5,bF in pairs(aX)do
bF()end end
local function a5(bF)
local b4=aG[bF]
local b5=(bF-1)*i
local b6=a("TextButton",{Name=b4.Label,Text="",AutoButtonColor=false,BackgroundTransparency=1,Position=UDim2.fromOffset(6,b5),Size=UDim2.new(1,-12,0,i),ZIndex=3},V)
table.insert(az,b6)
local cx=ac(b6,{Text=b4.Label,FontFace=ag,TextSize=13,Position=UDim2.fromOffset(10,0),Size=UDim2.new(0,P-52,1,0),TextColor3=u(b4.Key)and c.TextPrimary or c.TextSecondary,ZIndex=4})
local cy,cz
local function cA()
cy=aV(b6,8,2)
cy.Size,cy.BackgroundTransparency=UDim2.new(1,0,1,-2),1
cz=bA(b6,4,20,20,6)
cz.Position=UDim2.new(0,P-30,.5,0)
local c6=aF(cz,"check",nil,14,5)
if c6 then
c6.Position,c6.ImageColor3=UDim2.fromScale(.5,.5),at()end end
local c6
local function c7(c8)
local c9=u(b4.Key)
if c9==c6 then
return end
c6=c9
local da=c9 and c.TextPrimary or c.TextSecondary
if c9 and not cy then
cA()end
if cy then
cz.Visible=c9
local db=c9 and bg()or 1
if c8 then
cy.BackgroundTransparency=db else
h(cy,g.Hover,{BackgroundTransparency=db})end end
if c8 then
cx.TextColor3=da else
h(cx,g.Hover,{TextColor3=da})end end
c7(true)
aX[bF]=c7
b6.MouseEnter:Connect(function()
Y:SetTarget(b5)
if not W.Visible then
Y:Snap()end
W.Visible=true
if not _ then
Z(1,g.Hover)end
_=bF
if not u(b4.Key)then
h(cx,g.Hover,{TextColor3=c.TextPrimary})end end)
b6.MouseLeave:Connect(function()
task.defer(function()
if _~=bF or not b6.Parent then
return end
_=nil
Z(0,g.Leave)end)
if not u(b4.Key)then
h(cx,g.Leave,{TextColor3=c.TextSecondary})end end)
b6.MouseButton1Click:Connect(function()
if p.Multi then
p.Value[b4.Key]=(not p.Value[b4.Key])or nil
I()else
if p.Value==b4.Key and p.AllowNull then
p.Value=nil else
p.Value=b4.Key end
I()
o:ClosePopup()end end)end
local function bF()
local b4=math.max(0,#aG*i-ak)
local b5=math.clamp(V.CanvasPosition.Y,0,b4)
local b6=math.max(1,math.floor(b5/i)-1)
local cx=math.min(#aG,math.ceil((b5+ak)/i)+2)
for cy=b6,cx do
if not aO[cy]then
aO[cy]=true
a5(cy)end end end
local b4
local function b5(b6)
for cx,cy in ipairs(az)do
cy:Destroy()end
table.clear(az)
table.clear(aG)
table.clear(aO)
table.clear(aX)
local cx=b6 and b6~=""and b6:lower()or nil
for cy,cz in ipairs(L)do
if not cx or cz.Label:lower():find(cx,1,true)then
table.insert(aG,cz)end end
V.CanvasSize=UDim2.fromOffset(0,#aG*i)
bF()
if#aG==0 and not b4 then
b4=e(ac(V,{FontFace=ag,TextSize=13,TextXAlignment=Enum.TextXAlignment.Center,Size=UDim2.new(1,0,0,i),ZIndex=4}),{TextColor3="TextMuted"})end
if b4 then
b4.Visible,b4.Text=#aG==0,cx and"Nothing found"or"Nothing here yet"end end
V:GetPropertyChangedSignal"CanvasPosition":Connect(bF)
b5(nil)
if U then
U:GetPropertyChangedSignal"Text":Connect(function()
W.Visible,_=false,nil
Z(0)
b5(U.Text)end)end
if Q>0 then
local function b6(cx,cy,cz)
local cA=e(a("TextButton",{Name=cx,Text=cx,AutoButtonColor=false,BackgroundTransparency=.88,BorderSizePixel=0,TextSize=12,AnchorPoint=Vector2.new(cy,1),Position=UDim2.new(cy,6-12*cy,1,-6),Size=UDim2.new(.5,-9,0,Q-8),ZIndex=4},T),{TextColor3="TextPrimary",BackgroundColor3="LensTint",FontFace=a_.Bold.FontFace})
aa(cA,8)
e(a("UIStroke",{ApplyStrokeMode=Enum.ApplyStrokeMode.Border,Transparency=.6},cA),{Color="Rim"})
cA.MouseEnter:Connect(function()
h(cA,g.Hover,{BackgroundTransparency=.78})end)
cA.MouseLeave:Connect(function()
h(cA,g.Leave,{BackgroundTransparency=.88})end)
aS(cA)
cA.MouseButton1Click:Connect(cz)end
local function cx(cy)
local cz=false
for cA,c6 in ipairs(aG)do
if u(c6.Key)~=cy then
p.Value[c6.Key],cz=cy or nil,true end end
if cz then
I()end end
b6("Pick all",0,function()
cx(true)end)
b6("Clear",1,function()
cx(false)end)end
h(z,g.Hover,{Transparency=.35})
B(true)
local b6=g.Pour(o,T,y,P,S)
o:OpenPopup(b6.Shell,function()
J,H=false,nil
h(z,g.Leave,{Transparency=p.Disabled and.9 or.78})
B(false)
b6.Close()end)end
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
f:GiveSignal(aA.PlayerAdded:Connect(G))
f:GiveSignal(aA.PlayerRemoving:Connect(G))end
local N=self
self:Mount(function()
w=a("Frame",{Name="Dropdown",BackgroundTransparency=1,Size=UDim2.new(1,0,0,s and 54 or 32),LayoutOrder=q,Visible=r})
if s then
x=e(ac(w,{Text=p.Text,FontFace=ag,TextSize=13,Size=UDim2.new(1,0,0,18)}),{TextColor3="TextSecondary"})end
y=a("TextButton",{Name="Field",Text="",AutoButtonColor=false,AnchorPoint=Vector2.new(0,1),Position=UDim2.new(0,0,1,0),Size=UDim2.new(1,0,0,32),ZIndex=2},w)
z=aM(y,9)
A=ac(y,{FontFace=ag,TextSize=13,Position=UDim2.fromOffset(12,0),Size=UDim2.new(1,-40,1,0),ZIndex=3})
local O
B,O=bY(y,3)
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
return am(R,13,Enum.Font.GothamMedium)*1.06+46 end
if s then
local Q=b_(N,w,x,y,32,P)
C=function()
E=Q()or E
G()end end
if p.Multi then
N.Host:Track(y,function(Q)
if y:FindFirstChildOfClass"UIScale"then
return function()end end
E=Q
return G end)
ab.Bind(A,function()
if E>0 then
G()end end)end
G()
e(A,{TextColor3=function()
return A.Text==(n.Placeholder or"Select...")and c.TextMuted or c.TextPrimary end})
local Q=cn(y,z,p,A)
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
local i=TweenInfo.new(.05,Enum.EasingStyle.Sine)
function al:AddInput(j,k)
k=k or{}
local l=self.W
local m=self:Control{Type="Input",Value=tostring(k.Default or""),Numeric=k.Numeric==true,Finished=k.Finished==true,MaxLength=k.MaxLength,Text=k.Text,Disabled=k.Disabled==true,Tooltip=k.Tooltip,Callback=k.Callback,Changed=nil}
local n,o,p=self:NextOrder(),k.Visible~=false,k.Text~=nil
local q=m.Value
local r,s,t,u,v,w
local x=false
local y
local function z()
if t then
t.Text=string.format("%d/%d",utf8.len(v.Text)or#v.Text,m.MaxLength)end end
local function A(B)
m.Value=B
f:SafeCallback(m.Callback,B)
f:SafeCallback(m.Changed,B)
f:UpdateDependencyBoxes()end
self:Mount(function()
r=a("Frame",{Name="Input",BackgroundTransparency=1,Size=UDim2.new(1,0,0,p and 56 or 34),LayoutOrder=n,Visible=o})
if p then
s=e(ac(r,{Text=m.Text,FontFace=ag,TextSize=13,Size=UDim2.new(1,-50,0,18)}),{TextColor3="TextSecondary"})end
if m.MaxLength then
t=e(ac(r,{TextSize=11,FontFace=ag,TextXAlignment=Enum.TextXAlignment.Right,AnchorPoint=Vector2.new(1,0),Position=UDim2.new(1,0,0,0),Size=UDim2.fromOffset(50,18)}),{TextColor3="TextMuted"})end
u=a("Frame",{Name="Field",AnchorPoint=Vector2.new(0,1),Position=UDim2.new(0,0,1,0),Size=UDim2.new(1,0,0,34),ClipsDescendants=true,ZIndex=2},r)
local B=aM(u,9)
v=e(a("TextBox",{BackgroundTransparency=1,Position=UDim2.fromOffset(12,0),Size=UDim2.new(1,-24,1,0),Text=q,PlaceholderText=k.Placeholder or"",TextSize=13,FontFace=ag,TextXAlignment=Enum.TextXAlignment.Left,TextTruncate=Enum.TextTruncate.AtEnd,ClearTextOnFocus=k.ClearTextOnFocus==true,ZIndex=3},u),{TextColor3="TextPrimary",PlaceholderColor3="TextMuted",FontFace=a_.Medium.FontFace})
aS(v)
local C=cn(u,B,m,v)
function y()
v.TextEditable=not m.Disabled
C()end
local D=0
local function E()
D+=1
local F=D
for G,H in ipairs{-4,4,-3,2,0}do
task.delay((G-1)*.04,function()
if F~=D then
return end
h(u,i,{Position=UDim2.new(u.AnchorPoint.X,H,1,0)})end)end end
v:GetPropertyChangedSignal"Text":Connect(function()
if x then
return end
local F=v.Text
local G=F
if m.Numeric then
G=G:gsub("[^%d%.%-]","")end
local H=m.MaxLength and utf8.offset(G,m.MaxLength+1)
if H then
G=G:sub(1,H-1)end
if G~=F then
x=true
v.Text=G
x=false
if m.Numeric then
E()end end
z()
if not m.Finished and G~=m.Value then
A(G)end end)
v.Focused:Connect(function()
h(B,g.Hover,{Transparency=.1,Color=c.Accent})end)
v.FocusLost:Connect(function(F)
h(B,g.Leave,{Transparency=.78,Color=a2()})
if m.Finished and F and v.Text~=m.Value then
A(v.Text)end end)
b0(l,u,function()
if m.Disabled and k.DisabledTooltip then
return k.DisabledTooltip end
return m.Tooltip end)
z()
if m.Disabled then
y()end
if p and not m.MaxLength then
w=b_(self,r,s,u,32,function()
return math.max(110,am(k.Placeholder or"",13,Enum.Font.GothamMedium)+28)end)end
r.Parent=self.Frame end)
function m:SetValue(B)
B=tostring(B or"")
q=B
if v then
x=true
v.Text=B
x=false
z()end
A(B)end
function m:OnChanged(B)
m.Changed=B end
function m:SetText(B)
m.Text=B
if s then
s.Text=B end
if w then
w()end end
function m:SetDisabled(B)
m.Disabled=B
if v then
y()end end
function m:SetVisible(B)
o=B
if r then
r.Visible=B end end
if j then
f.Options[j]=m end
return m end end
local cx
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
aa(w,6)
local x=a("UIStroke",{},w)
local y=ac(w,{TextSize=12,TextXAlignment=Enum.TextXAlignment.Center,TextTruncate=Enum.TextTruncate.None,Size=UDim2.fromScale(1,1),ZIndex=4})
local z=ac(v,{FontFace=ag,TextSize=13,ZIndex=3})
local A=ac(v,{FontFace=ag,TextSize=12,TextXAlignment=Enum.TextXAlignment.Right,TextTruncate=Enum.TextTruncate.None,AnchorPoint=Vector2.new(1,0),Position=UDim2.fromScale(1,0),Size=UDim2.new(0,50,1,0),ZIndex=3})
local B={Row=v,Cap=w,Rim=x,Key=y,Label=z,Mode=A,Paint=ap()}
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
v[B]=bP(B.Value)
y=math.max(y,am(v[B],12,Enum.Font.GothamBold)+14)
z=math.max(z,am(B.Text,13,Enum.Font.GothamMedium)*1.06)end end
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
F(D.Key,"TextColor3",C and at()or c.TextSecondary)
E(D.Label,"Position",UDim2.fromOffset(y+10,0))
E(D.Label,"Size",UDim2.new(1,-y-62,1,0))
E(D.Label,"Text",B.Text)
F(D.Label,"TextColor3",C and c.TextPrimary or c.TextSecondary)
E(D.Mode,"Text",if C then"On"elseif B.Mode=="Toggle"then"Off"else B.Mode)
F(D.Mode,"TextColor3",C and a1()or c.TextMuted)end end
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
function cx(t)
local u=ap()
local v=a("Frame",{Name="Keybinds",BackgroundTransparency=1,Position=UDim2.new(0,0,.4,0),Size=UDim2.fromOffset(m.Width,m.Head),Visible=false,ZIndex=150},t)
local w=a("TextButton",{Name="Body",Text="",AutoButtonColor=false,BackgroundColor3=Color3.new(1,1,1),BorderSizePixel=0},v)
aa(w,m.Radius)
e(a("UIGradient",{Rotation=90},w),{Color=bx})
e(a("UIStroke",{ApplyStrokeMode=Enum.ApplyStrokeMode.Border},w),{Color="Rim",Transparency=bb})
bv(w,m.Radius,.8,2)
local x=a0(w,21,"ShadowTransparency",0)
x.Parent=v
local y={bd(v,2),bd(v,2)}
local z=aF(v,"keyboard",nil,17,3)
if z then
z.Position=UDim2.fromOffset(25,22)
e(z,{ImageColor3="TextMuted"})end
e(ac(v,{Text="Keybinds",TextSize=14,Position=UDim2.fromOffset(z and 42 or m.Pad,12),Size=UDim2.new(1,-110,0,20),ZIndex=3}),{TextColor3="TextPrimary"})
local A=e(ac(v,{FontFace=ag,TextSize=12,Text="",TextXAlignment=Enum.TextXAlignment.Right,AnchorPoint=Vector2.new(1,0),Position=UDim2.new(1,-m.Pad,0,12),Size=UDim2.fromOffset(60,20),ZIndex=3}),{TextColor3="TextMuted"})
a("Frame",{Name="Rows",BackgroundTransparency=1,Position=UDim2.fromOffset(m.Pad,m.Head),Size=UDim2.new(1,-m.Pad*2,1,-m.Head),ZIndex=3},v)
local B,C=Vector2.zero,Vector2.new(m.Width,m.Head)
local D={x=0,y=0,vx=0,vy=0,toX=0,toY=0,join=m.Join,side=ax}
local E
local function F()
B=t.AbsoluteSize
local G=D.side
D.toX,D.toY=math.clamp(D.toX,0,math.max(0,B.X-C.X)),math.clamp(D.toY,0,math.max(0,B.Y-C.Y))
local H=m.Join+4
if G==ax or G==aL then
D.toX=G==ax and 0 or B.X-C.X
D.toY=math.clamp(D.toY,H,math.max(H,B.Y-C.Y-H))elseif G then
D.toY=G==aU and 0 or B.Y-C.Y
D.toX=math.clamp(D.toX,H,math.max(H,B.X-C.X-H))end end
function D:Step(G)
local H=false
for I,J in pairs{x=self.toX,y=self.toY}do
local K="v"..I
local L=J-self[I]
if math.abs(L)>.2 or math.abs(self[K])>4 then
self[K]+=(900*L-52*self[K])*G
self[I]+=self[K]*G
H=true else
self[I],self[K]=J,0 end end
local I=self.side and m.Join or 0
if math.abs(I-self.join)>.3 then
self.join+=(I-self.join)*math.min(1,G*22)
H=true else
self.join=I end
return H end
function D:Render()
local G,H,I=math.floor(self.x+.5),math.floor(self.y+.5),self.side
E=UDim2.fromOffset(G,H)
u(v,"Position",E)
local J=m.Radius+1
local K=I==ax and G+J or 0
local L=I==aU and H+J or 0
local M=I==aL and B.X-G-C.X+J or 0
local N=I==bc and B.Y-H-C.Y+J or 0
u(w,"Position",UDim2.fromOffset(-K,-L))
u(w,"Size",UDim2.new(1,K+M,1,L+N))
u(x,"Position",UDim2.new(.5,(M-K)/2,.5,(N-L)/2))
u(x,"Size",UDim2.new(1,K+M+42,1,L+N+42))
local O=math.floor(self.join+.5)
if I then
for P,Q in ipairs(y)do
Q.Place(u,I,P==2,O,I==ax and-G or 0,I==aU and-H or 0,I==aL and B.X-G or C.X,I==bc and B.Y-H or C.Y,C.Y)end else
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
if D.side==aL then
D.toX-=H-J.X elseif D.side==bc then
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
u=ap()
G()end)
t:GetPropertyChangedSignal"AbsoluteSize":Connect(function()
if not v.Visible then
return end
local I=B
if D.side==ax or D.side==aL then
D.toY*=t.AbsoluteSize.Y/math.max(1,I.Y)end
G()end)
w.InputBegan:Connect(function(I)
if not aw(I)then
return end
local J,K,L=I.Position,D.toX,D.toY
local M=false
aC(I,function(N)
local O=N-J
if not M and Vector2.new(O.X,O.Y).Magnitude<d.TapSlop then
return end
M=true
local P=H(K+O.X,L+O.Y,D.side and 44 or 22)
if P~=D.side then
if P==nil or D.side==nil then
ae"Tick"end
D.side,D.join=P,0 end
D.toX,D.toY=K+O.X,L+O.Y
F()
ad.Wake(D)end)end)
F()
D.toY=B.Y*.4
G()
return v end
bm.KeyPicker=function(t,u,v,w,x)
x=x or{}
local y,z=t.W,t.Host
local A=x.Default
if typeof(A)=="EnumItem"then
A=A.Name end
local B=t:Control{Type="KeyPicker",Value=A or"None",Mode=x.Mode or"Toggle",Modes=x.Modes or{"Always","Toggle","Hold"},Text=x.Text or(v and v.Text)or tostring(w),NoUI=x.NoUI==true,SyncToggleState=x.SyncToggleState==true,Callback=x.Callback,ChangedCallback=x.ChangedCallback,Toggled=false,Changed=nil,Clicked=nil}
local C,D
local E,F
local G,H=false,false
local I=ap()
local function J()
if not C then
return end
local K=G and"..."or bP(B.Value)
local L=not G and B.Value~="None"and B.Mode~="Toggle"and" "..tostring(B.Mode):lower()or""
I(C,"Text",(K:gsub("[<>&]",{["<"]="&lt;",[">"]="&gt;",["&"]="&amp;"}))..(L~=""and'<font transparency="0.4">'..L.."</font>"or""))
I(C,"Size",UDim2.fromOffset(math.max(32,am(K..L,11,Enum.Font.GothamBold)+16),24))
D.Color,D.Transparency=G and c.Accent or c.Rim,G and.05 or.55
if E then
F()end end
local function K()
if not C or not z:Seen()then
return end
h(C,g.Press,{BackgroundTransparency=.5})
task.delay(.1,function()
h(C,g.Pop,{BackgroundTransparency=.84})end)end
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
bz(T,12,30)
local function U(V,W,X,Y)
return e(ac(T,{FontFace=ag,TextSize=W,TextXAlignment=Y or Enum.TextXAlignment.Center,Position=UDim2.fromOffset(14,V),Size=UDim2.new(1,-28,0,16),ZIndex=3}),{TextColor3=X})end
local function V(W,X,Y,Z,_)
local ak=e(a(X,{Name=W,BorderSizePixel=0,Position=UDim2.fromOffset(12,Y),Size=UDim2.new(1,-24,0,Z),ZIndex=2},T),{BackgroundColor3="Field",BackgroundTransparency=by})
aa(ak,_)
return ak end
U(13,13,"TextPrimary",Enum.TextXAlignment.Left).Text=B.Text
local W=V("Well","TextButton",40,56,10)
W.Text,W.AutoButtonColor="",false
local X=a("UIStroke",{ApplyStrokeMode=Enum.ApplyStrokeMode.Border},W)
local Y=b.Grain(W,3,198,45,328,b.ENDS,{ImageColor3="Accent"})
if Y then
Y.AnchorPoint,Y.Position=Vector2.new(.5,.5),UDim2.fromScale(.5,.5)end
local Z=e(ac(W,{Name="Key",TextSize=16,TextXAlignment=Enum.TextXAlignment.Center,AnchorPoint=Vector2.new(.5,.5),Position=UDim2.fromScale(.5,.5),BorderSizePixel=0,ZIndex=4}),{BackgroundColor3="Accent"})
aa(Z,9)
W.MouseButton1Click:Connect(function()
L(not G)end)
local _=U(102,11,"TextMuted")
local ak,az=nil,{}
if Q then
local aG=V("Modes","Frame",130,32,9)
ak=e(a("Frame",{Name="Lens",BorderSizePixel=0,BackgroundTransparency=.72,Size=UDim2.new(1/#P,-6,1,-6),ZIndex=3},aG),{BackgroundColor3="Accent"})
aa(ak,7)
for aO,aX in ipairs(P)do
local a5=e(a("TextButton",{Text=tostring(aX),AutoButtonColor=false,BackgroundTransparency=1,TextSize=12,TextTruncate=Enum.TextTruncate.AtEnd,Position=UDim2.fromScale((aO-1)/#P,0),Size=UDim2.fromScale(1/#P,1),ZIndex=4},aG),a_.Bold)
aS(a5)
az[aX]=a5
a5.MouseButton1Click:Connect(function()
B.Mode,B.Toggled=aX,false
J()
f:UpdateKeybindFrame()end)end end
local aG=U(Q and 172 or 130,11,"TextMuted")
E=T
function F()
local aO=G and"Press a key"or bP(B.Value)
I(Z,"Text",aO)
Z.TextColor3=G and c.TextPrimary or at()
Z.BackgroundTransparency=G and 1 or 0
I(Z,"Size",UDim2.fromOffset(math.clamp(am(aO,16,Enum.Font.GothamBold)+22,38,R-40),36))
X.Color,X.Transparency=G and c.Accent or a2(),G and.1 or.78
if Y then
Y.ImageTransparency=G and b.Faint(.1)or.75 end
_.Text=if not G then(f.IsMobile and"Tap"or"Click").." the key to change it"elseif f.IsMobile then"Needs a keyboard"else"Esc cancels, Backspace clears it"
local aX=table.find(P,B.Mode)
if ak then
ak.Visible=aX~=nil
ak.Position=UDim2.new(((aX or 1)-1)/#P,3,0,3)end
for a5,bF in pairs(az)do
bF.TextColor3=a5==B.Mode and c.TextPrimary or c.TextMuted end
aG.Text=M[B.Mode]or ak and""or tostring(B.Mode)end
L(O)
y:PlacePopup(T,C,8,S,true)
local aO=g.Pour(y,T,C,R,S)
y:OpenPopup(aO.Shell,function()
E=nil
L(false)
aO.Close()end)end
local function O(P)
C=e(a("TextButton",{Name="Keycap",Text="",RichText=true,AutoButtonColor=false,BackgroundTransparency=.84,BorderSizePixel=0,TextSize=11,Visible=not(f.IsMobile and v and v.Type=="Toggle"),LayoutOrder=500,ZIndex=4},P),{BackgroundColor3="LensTint",TextColor3="TextPrimary",FontFace=a_.Bold.FontFace})
aS(C)
aa(C,7)
D=e(a("UIStroke",{ApplyStrokeMode=Enum.ApplyStrokeMode.Border,Transparency=.55},C),{Color="Rim"})
ab.Bind(C,J)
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
if ao:GetFocusedTextBox()then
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
f:GiveSignal(ao.InputBegan:Connect(function(Q)
local R=l(Q)
if not R then
return end
for S,T in ipairs(table.clone(i))do
if T.Value==R or T._listening()then
task.spawn(T._began,R,Q)end end end))
f:GiveSignal(ao.InputEnded:Connect(function(Q)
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
local b4
do
local i=232
local j=i-24
local k=143
local l=16
function b4()
local m={}
for n=0,6 do
table.insert(m,ColorSequenceKeypoint.new(n/6,Color3.fromHSV(n/6,1,1)))end
return ColorSequence.new(m)end
local function m(n)
local o=bf(n,14,4,6)
o.Size,o.Position=UDim2.fromOffset(8,14),UDim2.fromScale(0,.5)
return o end
local function n(o,p)
o.InputBegan:Connect(function(q)
if not aw(q)then
return end
local function r(s)
local t,u=o.AbsolutePosition,o.AbsoluteSize
p(math.clamp((s.X-t.X)/math.max(1,u.X),0,1),math.clamp((s.Y-t.Y)/math.max(1,u.Y),0,1))end
r(q.Position)
aC(q,r)end)end
bm.ColorPicker=function(o,p,q,r,s)
s=s or{}
local t=o.W
local u=o:Control{Type="ColorPicker",Value=s.Default or Color3.new(1,1,1),Transparency=s.Transparency,Title=s.Title or(q and q.Text)or tostring(r),Callback=s.Callback,Changed=nil}
local v,w,x=u.Value:ToHSV()
local y,z,A
o:Mount(function()
y=a("TextButton",{Name="ColorOrb",Text="",AutoButtonColor=false,BackgroundTransparency=1,Size=UDim2.fromOffset(22,22),LayoutOrder=600,ZIndex=4},p())
z=a("Frame",{AnchorPoint=Vector2.new(.5,.5),Position=UDim2.fromScale(.5,.5),Size=UDim2.fromOffset(18,18),BackgroundColor3=u.Value,BorderSizePixel=0,ZIndex=4},y)
aa(z,6)
e(a("UIStroke",{Thickness=1.5,Transparency=.35},z),{Color="Rim"})
a("UIGradient",{Rotation=90,Color=ColorSequence.new(Color3.new(1,1,1),Color3.fromRGB(214,214,222))},z)
local B=a("UIScale",{Scale=1},z)
y.MouseEnter:Connect(function()
h(B,g.Pop,{Scale=1.12})end)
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
bz(G,12,30)
t:PlacePopup(G,y,8,F)
e(ac(G,{Text=u.Title,TextSize=12,Position=UDim2.fromOffset(12,12),Size=UDim2.new(1,-42,0,18),ZIndex=2}),{TextColor3="TextPrimary"})
c1(G,t)
local H=38
local I=a("Frame",{Position=UDim2.fromOffset(12,H),Size=UDim2.fromOffset(j,k),BorderSizePixel=0,ZIndex=2},G)
aa(I,8)
local J=a("Frame",{Size=UDim2.fromScale(1,1),BackgroundColor3=Color3.new(1,1,1),BorderSizePixel=0,ZIndex=3},I)
aa(J,8)
a("UIGradient",{Transparency=NumberSequence.new(0,1)},J)
local K=a("Frame",{Size=UDim2.fromScale(1,1),BackgroundColor3=Color3.new(0,0,0),BorderSizePixel=0,ZIndex=4},I)
aa(K,8)
a("UIGradient",{Rotation=90,Transparency=NumberSequence.new(1,0)},K)
b.Cells(I,16,11,5,8)
local L=a("Frame",{AnchorPoint=Vector2.new(.5,.5),Size=UDim2.fromOffset(20,20),BorderSizePixel=0,ZIndex=6},I)
aa(L,7)
a("UIStroke",{Color=Color3.new(1,1,1),Thickness=3},L)
H+=k+12
local M=a("Frame",{Position=UDim2.fromOffset(12,H),Size=UDim2.fromOffset(j,l),BackgroundColor3=Color3.new(1,1,1),BorderSizePixel=0,ZIndex=2},G)
aa(M,7)
a("UIGradient",{Color=b4()},M)
b.Cells(M,26,2,3,7)
local N=m(M)
H+=l+8
local O,P
if E then
local Q=a("Frame",{Position=UDim2.fromOffset(12,H),Size=UDim2.fromOffset(j,l),ZIndex=2},G)
aM(Q,7)
local R=a("Frame",{Size=UDim2.fromScale(1,1),BackgroundColor3=Color3.new(1,1,1),BorderSizePixel=0,ZIndex=3},Q)
aa(R,7)
P=a("UIGradient",{Color=ColorSequence.new(u.Value),Transparency=NumberSequence.new(0,1)},R)
b.Cells(R,26,2,4,7)
O=m(Q)
n(Q,function(S)
u.Transparency=S
D()end)
H+=l+8 end
H+=4
local Q=a("Frame",{Position=UDim2.fromOffset(12,H+2),Size=UDim2.fromOffset(26,26),BackgroundColor3=u.Value,BorderSizePixel=0,ZIndex=2},G)
aa(Q,8)
e(a("UIStroke",{Transparency=.4},Q),{Color="Rim"})
local R=a("Frame",{Position=UDim2.fromOffset(46,H),Size=UDim2.fromOffset(j-34,30),ZIndex=2},G)
aM(R,8)
local S=e(a("TextBox",{BackgroundTransparency=1,Position=UDim2.fromOffset(10,0),Size=UDim2.new(1,-20,1,0),FontFace=bp,TextSize=13,TextXAlignment=Enum.TextXAlignment.Left,ClearTextOnFocus=false,ZIndex=3},R),{TextColor3="TextPrimary"})
S.FocusLost:Connect(function()
local T,U=pcall(Color3.fromHex,(S.Text:gsub("#","")))
if T and U then
v,w,x=U:ToHSV()
D()else
C()end end)
B={Field=I,Cursor=L,HueThumb=N,Preview=Q,AlphaThumb=O,AlphaGradient=P,Hex=S}
n(I,function(T,U)
w,x=T,1-U
D()end)
n(M,function(T)
v=T
D()end)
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
local az,a5,aO,aG
do
local i=aE*bD+26
local j=4
local k=1.2
local l={success={"check","Accent"},warning={"triangle-alert","Warning"},error={"circle-x","Danger"},info={"info","Accent"}}
aO,aG={},{}
local function m()
if az and az.Parent then
return az end
local n=f.ScreenGui
if not n then
if a5 and a5.Parent then
n=a5 else
n=a("ScreenGui",{Name="FishyUINotifications",ResetOnSpawn=false,IgnoreGuiInset=true,DisplayOrder=1001},nil)
bR(n)
a5=n end end
az=a("Frame",{Name="Notifications",BackgroundTransparency=1,ZIndex=300},n)
a("UIListLayout",{Padding=UDim.new(0,8),SortOrder=Enum.SortOrder.LayoutOrder},az)
return az end
local function n()
local o=f.IsMobile and f.Window and f.Window._W
if not(o and o.Shape=="side"and o.Holder.Visible and not o.Customizing)then
return nil end
local p,q=o.Holder.AbsolutePosition.X+o.Holder.AbsoluteSize.X,o.Holder.AbsolutePosition.Y-f.ScreenGui.AbsolutePosition.Y
return p>i+120 and p<f.ScreenGui.AbsolutePosition.X+aB().X+40 and q<aB().Y/2 and o or nil end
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
q.Position=UDim2.fromOffset(s.X+r.Holder.AbsoluteSize.X-d.HeaderReserve*r.Scale.Scale-4,s.Y+5)
q.UIListLayout.VerticalAlignment=Enum.VerticalAlignment.Top
return.5,true end
local s=if f.NotifySide=="Left"then 0 else 1
local t=not f.IsMobile
if not t then
s=.5 end
local u=f.Window and f.Window._W
local v=if t and u and u.PillBeside(s==0 and ax or aL,330)then 60 else 16
q.AnchorPoint=Vector2.new(s,t and 1 or 0)
q.Size=UDim2.new(0,i,1,t and-32 or-(a6:GetGuiInset().Y+20))
q.Position=UDim2.new(s,v*(1-2*s),t and 1 or 0,t and-16 or a6:GetGuiInset().Y+4)
q.UIListLayout.VerticalAlignment=t and Enum.VerticalAlignment.Bottom or Enum.VerticalAlignment.Top
return s end
local function q()
local r=aO[1]
for s,t in ipairs(aO)do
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
local C=if B and B[2]~="Accent"then c[B[2]]else a1()
local D,E=u.Title and u.Title~="",u.Description and u.Description~=""
r+=1
local F=a("Frame",{Name="Toast",BackgroundTransparency=1,Size=UDim2.new(1,0,0,0),LayoutOrder=r},x)
local G=a("TextButton",{Text="",AutoButtonColor=false,Size=UDim2.new(1,0,0,0),AutomaticSize=Enum.AutomaticSize.Y,Position=A,BackgroundColor3=Color3.new(1,1,1),BorderSizePixel=0,ZIndex=2},F)
aa(G,14)
a("UIGradient",{Rotation=90,Color=bx()},G)
a("UIStroke",{ApplyStrokeMode=Enum.ApplyStrokeMode.Border,Color=c.Rim,Transparency=bb()},G)
bv(G,14,.8,3)
local H=aF(G,u.Icon,nil,19,5)or aF(G,B and B[1],not B and tostring(D and u.Title or u.Description)or nil,19,5)or aF(G,"bell",nil,19,5)
if H then
local I=a("Frame",{Name="Plate",Position=UDim2.fromOffset(z and 8 or 13,z and 6 or 13),Size=UDim2.fromOffset(z and 28 or 36,z and 28 or 36),BackgroundColor3=C,BackgroundTransparency=.82,BorderSizePixel=0,ZIndex=4},G)
aa(I,z and 8 or 10)
H.Position,H.ImageColor3,H.Parent=UDim2.fromScale(.5,.5),C,I end
local I=a("Frame",{Name="Body",BackgroundTransparency=1,Size=UDim2.new(1,0,0,0),AutomaticSize=Enum.AutomaticSize.Y,ZIndex=3},G)
a("UIPadding",{PaddingTop=UDim.new(0,if z then(D and 4 or 12)elseif D then 13 else 22),PaddingBottom=UDim.new(0,if z then(D and 11 or 18)elseif D then 22 else 32),PaddingLeft=UDim.new(0,if not H then 14 elseif z then 46 else 60),PaddingRight=UDim.new(0,14)},I)
a("UIListLayout",{Padding=UDim.new(0,1),SortOrder=Enum.SortOrder.LayoutOrder},I)
if D then
ac(I,{Text=u.Title,TextSize=z and 13 or 14,TextColor3=c.TextPrimary,Size=UDim2.new(1,0,0,if E then(z and 16 or 18)elseif z then 32 else 36),LayoutOrder=1,ZIndex=3})end
if E then
ac(I,{Text=u.Description,FontFace=ag,TextSize=z and 12 or 13,RichText=true,TextColor3=c.TextSecondary,TextWrapped=true,TextTruncate=Enum.TextTruncate.None,TextYAlignment=Enum.TextYAlignment.Top,Size=UDim2.new(1,0,0,0),AutomaticSize=Enum.AutomaticSize.Y,LayoutOrder=2,ZIndex=3})end
local J,K=cv(G,C,4)
J.AnchorPoint,J.Position=Vector2.new(0,1),UDim2.new(0,13,1,z and-4 or-9)
local L=false
local M,N=os.clock(),false
local O,P,Q=aE,math.clamp(v/aE,0,86400),nil
w._lifetime=v
table.insert(aO,w)
function w:Destroy()
if L then
return end
L=true
local R=table.find(aO,w)
if R then
table.remove(aO,R)end
if Q then
pcall(task.cancel,Q)end
h(G,TweenInfo.new(.3,Enum.EasingStyle.Quint,Enum.EasingDirection.In),{Position=A})
task.delay(.22,function()
h(F,g.Reveal,{Size=UDim2.new(1,0,0,0)})
local S=table.remove(aG,1)
if S then
S()end
if#aG>0 then
q()end
task.delay(g.Reveal.Time,function()
F:Destroy()end)end)end
task.defer(function()
if L then
return end
local R=G.AbsoluteSize.Y
h(F,g.Reveal,{Size=UDim2.new(1,0,0,R)})
h(G,g.Drop,{Position=UDim2.fromOffset(0,0)})
local function S()
Q=task.delay(P,function()
O-=1
K(math.max(0,O))
if O<=0 then
Q=nil
w:Destroy()else
S()end end)end
if not N then
S()end
G.MouseEnter:Connect(function()
N=true
if Q then
pcall(task.cancel,Q)end end)
G.MouseLeave:Connect(function()
if N and not L then
S()end
N=false end)
w._hurry=function()
if L or N then
return end
if Q then
pcall(task.cancel,Q)end
P=math.min(P,math.max(.05,k-(os.clock()-M))/O)
S()end
if#aG>0 then
q()end end)
G.MouseButton1Click:Connect(function()
w:Destroy()end)end
function f:Notify(t,u)
if typeof(t)~="table"then
t={Title="",Description=tostring(t),Time=u}end
local v=tonumber(t.Time or u)or 4
self:Log(t.Title~=nil and t.Title~=""and t.Title or t.Description)
local w={}
if#aO<o()and#aG==0 then
s(self,t,v,w)
return w end
local function x()
s(self,t,v,w)end
table.insert(aG,x)
function w:Destroy()
local y=table.find(aG,x)
if y then
table.remove(aG,y)end end
q()
return w end
function f:SetNotifySide(t)
self.NotifySide=t
if az and az.Parent then
p(az)end end end
local bF,b5,ak=420,16,14
local aX=24
local cy,b6
do
local i,j=Color3.new(1,1,1),Color3.new()
local function k(l,m,n,o)
l.InputBegan:Connect(function(p)
if not aw(p)then
return end
local function q(r)
local s,t=l.AbsolutePosition,l.AbsoluteSize
return math.clamp((r.X-s.X)/math.max(1,t.X),0,1),math.clamp((r.Y-s.Y)/math.max(1,t.Y),0,1)end
if m(q(p.Position))==false then
return end
aC(p,function(r)
n(q(r))end,o)end)end
local l,m,n=.88,.85,(aX-1)/aX
local function o(p,q)
if p>=n then
return Color3.new(1-q,1-q,1-q)end
local r=math.clamp(p/n,0,.9999)
if q<.5 then
return Color3.fromHSV(r,1-l*(1-2*q),1)end
return Color3.fromHSV(r,1,1-m*(2*q-1))end
local function p(q)
local r,s,t=q:ToHSV()
if s<.06 then
return n+.5/aX,1-t end
local u=if t>.97 then(1-(1-s)/l)/2 else.5+(1-t)/m/2
return r*n,math.clamp(u,0,1)end
function b6(q,r,s,t,u,v,w,x,y)
local z=t/aX
local A=a("Frame",{Name="ColorField",Position=UDim2.fromOffset(r,s),Size=UDim2.fromOffset(t,math.floor(z*u+.5)),BackgroundColor3=i,BorderSizePixel=0,ZIndex=v},q)
a("UIGradient",{Color=b4()},A)
local function B(C,D,E,F,G,H,I)
local J=a("Frame",{Name=C,BackgroundColor3=D,Position=E,Size=F,BorderSizePixel=0,ZIndex=G},A)
a("UIGradient",{Rotation=90,Transparency=H,Color=I},J)
return J end
B("Tint",i,UDim2.new(),UDim2.fromScale(1,.5),v+1,NumberSequence.new(1-l,1),bM)
B("Shade",j,UDim2.fromScale(0,.5),UDim2.fromScale(1,.5),v+1,NumberSequence.new(1,1-m),bM)
B("Greys",i,UDim2.fromScale(n,0),UDim2.fromScale(1-n,1),v+2,NumberSequence.new(0),ColorSequence.new(i,j))
b.Cells(A,aX,u,v+3)
A.Active=true
k(A,function(C,D)
return w(o(C,D),C,D)end,function(C,D)
x(o(C,D),C,D)end,y)
return A end
local q={Switch="Toggles",Checkbox="Toggles",Tube="Sliders",Field="Fields",Segments="Fields",Keycap="Fields",SidePlate="Sidebar",Indicator="Tabs",Lens="Tabs",LightLeak="Accent",Bead="Accent",Icon="Icons",Title="Titles",Label="Text",Value="Titles",Brand="Small",Footer="Small",Button="Buttons",Knob="Knobs"}
local function r(s)
local t=s.Name
if t=="Button"and s.Parent.Name~="Buttons"then
return nil end
if t=="Knob"and s.Parent.Name~="Switch"and s.Parent.Name~="Tube"then
return nil end
if t:sub(1,9)=="Groupbox_"or t=="Tabbox"then
return"Cards"end
return q[t]end
local function s(t,u)
for v,w in ipairs(t:GetChildren())do
if w:IsA"GuiObject"and w.Visible then
local x=r(w)
if x then
u(w,x)end
s(w,u)end end end
local function t(u,v)
local w,x=u.AbsolutePosition,u.AbsoluteSize
return v.X>=w.X and v.Y>=w.Y and v.X<=w.X+x.X and v.Y<=w.Y+x.Y end
local function u(v,w)
local x,y=v.AbsolutePosition,v.AbsoluteSize
local z,A,B,C=x.X,x.Y,x.X+y.X,x.Y+y.Y
local D=v.Parent
while D do
if D.ClipsDescendants then
local E,F=D.AbsolutePosition,D.AbsoluteSize
z,A=math.max(z,E.X),math.max(A,E.Y)
B,C=math.min(B,E.X+F.X),math.min(C,E.Y+F.Y)end
if D==w then
break end
D=D.Parent end
return z,A,B,C end
local function v(w)
local function x(y)
return{{color=y,position=0}}end
local function y(z,A)
return{{color=z,position=0},{color=A,position=1}}end
if w=="Window"then
local z=bG().Keypoints
return y(z[1].Value,z[#z].Value)elseif w=="Popups"then
return y(c.PaneTop,c.PaneBottom)elseif w=="Accent"or w=="Toggles"or w=="Sliders"then
local z=aJ().Keypoints
return y(z[1].Value,z[#z].Value)end
return x(c[({Sidebar="Deep",Cards="Deep",Buttons="LensTint",Fields="Field",Tabs="LensTint",Titles="TextPrimary",Text="TextSecondary",Small="TextMuted",Icons="Glyph",Knobs="Knob",Borders="Rim",Edge="EdgeMid",Shadow="Shadow"})[w]])end
local w={[0]="Right",[45]="Down right",[90]="Down",[135]="Down left",[180]="Left",[225]="Up left",[270]="Up",[315]="Up right"}
local x={{Name="Paint",Icon="palette"},{Name="Glass",Icon="sparkles"},{Name="Shape",Icon="hexagon"},{Name="Fonts"},{Name="Looks",Icon="user"}}
local function y()
local z,A=c.PaneMid:Lerp(c.Deep,c.CardFill),c.Accent
for B=1,20 do
if b.Contrast(A,z)>=4 then
break end
A=A:Lerp(c.TextPrimary,.12)end
return A end
function b.Hairline(z)
return e(a("UIStroke",{Transparency=.72,ApplyStrokeMode=Enum.ApplyStrokeMode.Border},z),{Color="Glyph"})end
function b.RingColor(z)
return b.Luminance(z)>.8 and Color3.fromRGB(52,52,60)or i end
local function z(A,B,C,D,E)
local F=a4(B,"")
if not F then
return nil end
return e(a("ImageLabel",{Name="Glyph",AnchorPoint=Vector2.new(.5,.5),BackgroundTransparency=1,Image=aD(),ImageRectOffset=F,ImageRectSize=Vector2.new(aq,aq),Size=UDim2.fromOffset(C,C),ZIndex=D},A),{ImageColor3=E})end
function cy(A)
local B,C,D,E=A.ScreenGui,A.Holder,A.Scale,A.Window
local F,G=1,"Window"
function A.OpenCustomize(H,I)
if A.Customizing then
if H then
A.Customizing.Show(H,I)end
return end
if not C.Visible or f.Unloaded then
return end
A:ClosePopup()
A:HideTooltip()
local J=A.CustomizeHome or C.Position
A.CustomizeHome=J
local K={}
local L,M,N,O,P,Q
local R
local S=false
local T={}
local U,V
local function W(X)
local Y,Z=b.Resolve(b.Current)
b.Painted=Z
for _,cz in pairs(Y)do
c[_]=cz end
a8(true,false,X)
if M then
M()end end
local X
local function Y()
if O then
return end
O=aP.Heartbeat:Connect(function()
O:Disconnect()
O=nil
if S then
return end
X=X or cg(E)
W(X())end)end
local function Z(_)
if _ and _==Q and P then
return end
Q=_
table.insert(K,b.Copy(b.Current))
if#K>40 then
table.remove(K,1)end end
local function _()
if O then
O:Disconnect()
O=nil end
if bB()then
ab.Apply()end
X=nil
W()
local cz=K[#K]
if cz and b.Encode(cz)==b.Encode(b.Current)then
table.remove(K)
Q=nil
return end
b.Current.mine,b.Current.name=true,nil
f.Theme=b.DEFAULT_NAME
bN()
f:UpdateKeybindFrame()
P={}
local cA=P
task.delay(.5,function()
if P~=cA then
return end
P=nil
b.Save()end)end
local function cz(cA)
Q=nil
f:_showLook(cA,.3)
if M then
M(true)end
b.Save()end
local cA=a("Frame",{Name="Customize",AnchorPoint=Vector2.new(.5,.5),BackgroundTransparency=1,ZIndex=1},B)
local c6=a("UIScale",{Scale=1},cA)
a0(cA,22,"ShadowTransparency",0)
local c7=a("Frame",{Name="Body",Size=UDim2.fromScale(1,1),Active=true,ClipsDescendants=true,ZIndex=1},cA)
local c8=bS(c7,f.CornerRadius,50,true)
local c9=a("Frame",{Name="Sheen",Size=UDim2.new(1,0,.55,0),BackgroundColor3=i,BorderSizePixel=0,ZIndex=2},c7)
local da=aa(c9,f.CornerRadius)
e(a("UIGradient",{Rotation=90},c9),{Transparency=ca})
local db=setmetatable({Scale=c6,Holder=cA,PinControl=false},{__index=A})
function db:ShowTooltip()end
function db:HideTooltip()end
local function dc(dd,de,df,dg,dh,di,dj,dk)
dk=dk or{}
return e(ac(dd,{Text=de,TextSize=df,FontFace=dk.Bold and aQ or ag,TextXAlignment=dk.Align or Enum.TextXAlignment.Left,Position=UDim2.fromOffset(dg,dh),Size=UDim2.fromOffset(di,dk.Height or 18),ZIndex=dk.Z or 8},true),{TextColor3=dj})end
local function dd(de,df,dg,dh,di,dj,dk,dl,dm)
dm=dm or{}
local dn=dm.Medium and"Medium"or"Bold"
local dp=e(a("TextButton",{Name="Link",Text=df,TextSize=dg,AutoButtonColor=false,BackgroundTransparency=1,TextXAlignment=dm.Align or Enum.TextXAlignment.Left,TextTransparency=.08,Position=UDim2.fromOffset(dh,di),Size=UDim2.fromOffset(dj,dm.Height or 28),ZIndex=9},de),{TextColor3=dk,FontFace=function()
return ai[dn]end})
dp.MouseEnter:Connect(function()
h(dp,g.Hover,{TextTransparency=0})end)
dp.MouseLeave:Connect(function()
h(dp,g.Leave,{TextTransparency=.08})end)
dp.MouseButton1Click:Connect(function()
ae"Press"
dl()end)
return dp end
local function de(df,dg,dh)
local di=a("Frame",{Name="Card",Position=UDim2.fromOffset(ak,dg),Size=UDim2.new(1,-ak*2,0,dh),ZIndex=3},df)
bT(di,d.CardRadius)
return di end
local function df(dg,dh,di,dj)
di,dj=di or 14,dj or 12
local dk=e(a("Frame",{Name="Mark",AnchorPoint=Vector2.new(0,.5),Position=UDim2.fromOffset(di,dj+11),Size=UDim2.fromOffset(4,13),BorderSizePixel=0,ZIndex=8},dg),{BackgroundColor3="Accent"})
aa(dk,2)
return dc(dg,dh,15,di+12,dj,150,"TextPrimary",{Bold=true,Height=22})end
local dg=a("Frame",{Name="Head",BackgroundTransparency=1,Size=UDim2.new(1,0,0,0),ZIndex=5},c7)
local dh=a("Frame",{Name="Foot",BackgroundTransparency=1,AnchorPoint=Vector2.new(0,1),Position=UDim2.fromScale(0,1),Size=UDim2.new(1,0,0,56),ZIndex=5},c7)
local di
local dj=a("TextButton",{Name="PaintCover",Text="",AutoButtonColor=false,BackgroundTransparency=1,Size=UDim2.fromScale(1,1),Visible=false,ZIndex=4},A.Overlay)
local dk=a("Frame",{Name="PaintRing",BackgroundTransparency=1,Visible=false,ZIndex=6},A.Overlay)
local dl=aa(dk,12)
local dm=e(a("UIStroke",{Thickness=2,Transparency=1},dk),{Color="TextPrimary"})
local dn,dp=false,0
local function dq()
dn=false
dp+=1
local dr=dp
h(dm,g.FadeOut,{Transparency=1})
task.delay(g.FadeOut.Time,function()
if dr==dp then
dk.Visible=false end end)end
local function dr(ds)
R=ds
if not ds or N~=1 then
return dq()end
local dt=ds==C
local du,dv,dw=4,Vector2.zero,C.AbsoluteSize/D.Scale
if not dt then
local dx,dy,dz,dA=u(ds,A.Main)
if dz<=dx or dA<=dy then
return dq()end
du=math.min(dz-dx,dA-dy)>60*D.Scale and 2 or 5
dv,dw=A:ToLocal(Vector2.new(dx,dy)),Vector2.new(dz-dx,dA-dy)/D.Scale end
local dx={Position=UDim2.fromOffset(dv.X-du,dv.Y-du),Size=UDim2.fromOffset(dw.X+du*2,dw.Y+du*2)}
local dy=ds:FindFirstChildOfClass"UICorner"
dl.CornerRadius=UDim.new(0,(dt and f.CornerRadius or dy and dy.CornerRadius.Offset or 6)+du)
if dn then
return h(dk,g.Reflow,dx)end
dn=true
dp+=1
dk.Position,dk.Size,dk.Visible=dx.Position,dx.Size,true
h(dm,g.Hover,{Transparency=0})end
local function ds(dt)
if dt=="Window"or dt=="Edge"or dt=="Shadow"or dt=="Borders"then
return C end
local du,dv
s(A.Main,function(dw,dx)
if dx~=dt or math.min(dw.AbsoluteSize.X,dw.AbsoluteSize.Y)<3*D.Scale then
return end
local dy,dz,dA,dB=u(dw,A.Main)
local dC=math.max(0,dA-dy)*math.max(0,dB-dz)
if dC>0 and(not du or dC>dv)then
du,dv=dw,dC end end)
return du end
local dt={}
local function du(dv,dw,dx,dy)
local dz
k(dv,function(dA,dB)
dz=L
dz.ScrollingEnabled=false
return dw(dA,dB)end,dx,function()
dz.ScrollingEnabled=true
dy()end)end
dt[1]=function(dv,dw)
local dx=di.width-ak*2
local dy=dx-28
local dz=dw<330
local dA=dz and 34 or 42
local dB=dA+(dz and 30 or 38)
local dC=dy/aX
local dD,dE,dF=dz and 38 or 46,dz and 8 or 12,dz and 28 or 36
local dG=dD+dE+dF+(dz and 30 or 36)
local dH=math.clamp(math.floor((dw-dB-8-dG)/dC),4,14)
local dI=de(dv,0,math.floor(dG+dH*dC+.5))
dI.Active=true
local dJ=df(dI,"")
local dK={}
local dL=1
local dM=b.PartNamed[G]
local dN=ap()
local function dO()
local dP=b.Current.paint[dM.Key]
return dP and dP.stops or v(dM.Key),dP end
local function dP()
local dQ,dR=dO()
if not dR then
dR={stops=dQ,angle=dM.Key=="Window"and 90 or(dM.Key=="Accent"or dM.Key=="Toggles"or dM.Key=="Sliders")and 0 or 90}
b.Current.paint[dM.Key]=dR end
return dR.stops,dR end
local dQ,dR
local dS=e(a("Frame",{Name="Mode",Size=UDim2.fromOffset(0,2),BorderSizePixel=0,ZIndex=8},dI),{BackgroundColor3="Accent"})
local function dT(dU)
local dV=#dO()
if dU==(dV>1)then
return end
Z()
local dW,dX=dP()
if dU then
local dY=dX.stops[1].color
local dZ,d_,d0=dY:ToHSV()
dX.stops=dK[dM.Key]or{{color=dY,position=0},{color=d_<.06 and dY:Lerp(d0>.5 and j or i,.4)or Color3.fromHSV((dZ+.11)%1,d_,d0),position=1}}
dX.stops[1].color=dY else
dK[dM.Key]=dX.stops
dX.stops={{color=dX.stops[dL].color,position=0}}end
dL=1
_()end
dQ=dd(dI,"Gradient",13,dy-60,8,74,"TextPrimary",function()
dT(true)end,{Align=Enum.TextXAlignment.Right})
dR=dd(dI,"Solid",13,dy-112,8,44,"TextMuted",function()
dT(false)end,{Align=Enum.TextXAlignment.Right})
local dU
local dV,dW={},{}
local dX
local function dY(dZ,d_,d0)
local d1=dP()
d1[dL].color=dZ
dX={d_,d0}
Y()end
dU=b6(dI,14,dD,dy,dH,4,function(dZ,d_,d0)
Z()
local d1=dU.AbsoluteSize
for d2,d3 in ipairs(dV)do
local d4,d5=(d3.Position.X.Scale-d_)*d1.X,(d3.Position.Y.Scale-d0)*d1.Y
if d2~=dL and d4*d4+d5*d5<(13*c6.Scale)^2 then
dL=d2
M()
return end end
ae"Press"
dY(dZ,d_,d0)end,dY,function()
dX=nil
_()end)
local dZ=dD+math.floor(dH*dC+.5)+dE
local d_=a("Frame",{Name="Ramp",Position=UDim2.fromOffset(14,dZ+(dF-26)/2),Size=UDim2.fromOffset(dy-dF-14,26),BackgroundColor3=i,BorderSizePixel=0,Active=true,ZIndex=4},dI)
aa(d_,9)
local d0=a("UIGradient",{},d_)
b.Hairline(d_)
local d1=a("TextButton",{Name="Direction",Text="",AutoButtonColor=false,Position=UDim2.fromOffset(14+dy-dF,dZ),Size=UDim2.fromOffset(dF,dF),BackgroundColor3=i,BorderSizePixel=0,ZIndex=4},dI)
aa(d1,11)
local d2=a("UIGradient",{},d1)
b.Hairline(d1)
local d3=a("Frame",{Name="Arrow",BackgroundTransparency=1,AnchorPoint=Vector2.new(.5,.5),Position=UDim2.fromScale(.5,.5),Size=UDim2.fromOffset(18,18),ZIndex=5},d1)
local d4={}
for d5,d6 in ipairs{{9,9,16,0},{13.6,6.2,8,45},{13.6,11.8,8,-45}}do
d4[d5]=a("Frame",{AnchorPoint=Vector2.new(.5,.5),Position=UDim2.new(d6[1]/18,0,d6[2]/18,0),Size=UDim2.fromOffset(d6[3],2),Rotation=d6[4],BorderSizePixel=0,ZIndex=6},d3)end
d1.MouseButton1Click:Connect(function()
Z()
local d5,d6=dP()
d6.angle=(math.floor(d6.angle/45+.5)*45+45)%360
ae"Tick"
_()end)
k(d_,function(d5)
local d6=dO()
if#d6<2 then
return false end
local d7,d8=1,math.huge
for d9,ea in ipairs(d6)do
if math.abs(ea.position-d5)<d8 then
d7,d8=d9,math.abs(ea.position-d5)end end
Z()
dL=d7
M()end,function(d5)
local d6=dP()
local d7=d6[dL]
if math.abs(d7.position-d5)<.012 then
return end
d7.position=math.clamp(d5,0,1)
table.sort(d6,function(d8,d9)
return d8.position<d9.position end)
dL=table.find(d6,d7)
Y()end,_)
local d5,d6,d7,d8,d9,ea
local eb=dZ+dF+(dz and 1 or 4)
d5=e(a("TextBox",{Name="Hex",BackgroundTransparency=1,ClearTextOnFocus=false,Text="",TextSize=13,TextXAlignment=Enum.TextXAlignment.Left,Position=UDim2.fromOffset(14,eb),Size=UDim2.fromOffset(74,26),ZIndex=9},dI),{TextColor3="TextPrimary",FontFace=function()
return ai.Bold end})
d5.FocusLost:Connect(function()
if S or not d5.Parent or N~=1 then
return end
local ec=d5.Text:gsub("[#%s]","")
if#ec==3 then
ec=ec:gsub("%x","%0%0")end
if#ec==6 and not ec:find"%X"then
Z()
dP()[dL].color=Color3.fromHex(ec)
_()end
M()end)
d6=dd(dI,"Add",13,98,eb,34,y,function()
local ec=#dO()
if ec>=b.MAX_STOPS then
return end
Z()
local ed=dP()
if ec==1 then
table.remove(K)
return dT(true)end
local ee,ef=.5,-1
for eg=1,#ed-1 do
local eh=ed[eg+1].position-ed[eg].position
if eh>ef then
ee,ef=(ed[eg+1].position+ed[eg].position)/2,eh end end
local eg={color=b.Sample(ed,ee),position=ee}
table.insert(ed,eg)
table.sort(ed,function(eh,ei)
return eh.position<ei.position end)
dL=table.find(ed,eg)
_()end,{Height=26})
d7=dd(dI,"Flip",13,140,eb,34,y,function()
Z()
local ec=dP()
for ed,ee in ipairs(ec)do
ee.position=1-ee.position end
table.sort(ec,function(ed,ee)
return ed.position<ee.position end)
dL=#ec-dL+1
_()end,{Height=26})
d8=dd(dI,"Remove",13,180,eb,56,y,function()
Z()
table.remove(dP(),dL)
dL=1
_()end,{Height=26})
d9=dd(dI,"Reset",13,dy-138,eb,44,"TextMuted",function()
Z()
b.Current.paint[dM.Key],dK[dM.Key]=nil,nil
dL=1
_()end,{Height=26,Align=Enum.TextXAlignment.Right})
ea=dc(dI,"",12,dy-84,eb,98,"TextMuted",{Align=Enum.TextXAlignment.Right,Height=26})
local ec=de(dv,dI.Size.Y.Offset+8,dB)
local ed=a("ScrollingFrame",{Name="Parts",BackgroundTransparency=1,BorderSizePixel=0,Size=UDim2.fromScale(1,1),CanvasSize=UDim2.fromOffset(#b.Parts*62+12,0),ScrollBarThickness=0,ScrollingDirection=Enum.ScrollingDirection.X,ZIndex=4},ec)
local ee=e(a("UIStroke",{Thickness=2.5,ApplyStrokeMode=Enum.ApplyStrokeMode.Border}),{Color="Accent"})
local ef,eg={},{}
local eh,ei
local function ej(ek,el)
dM,G,dL=b.PartNamed[ek],ek,1
dr(el or ds(ek))
M()
local em=(dM.Index-1)*62
local en,eo=ed.CanvasPosition.X,dx-80
if em<en or em>en+eo then
h(ed,g.Reflow,{CanvasPosition=Vector2.new(math.max(0,em-eo/2),0)})end end
for ek,el in ipairs(b.Parts)do
local em=10+(ek-1)*62
local en=a("TextButton",{Name=el.Key,Text="",AutoButtonColor=false,BackgroundTransparency=1,Position=UDim2.fromOffset(em,0),Size=UDim2.new(0,62,1,0),ZIndex=5},ed)
local eo=e(a("Frame",{Name="Dab",AnchorPoint=Vector2.new(.5,0),Position=UDim2.new(.5,0,0,dz and 7 or 10),Size=UDim2.fromOffset(dA,dA),BorderSizePixel=0,ZIndex=6},en),{BackgroundColor3=function()
if el.Fill then
return i end
local eo=b.Painted[el.Key]
return eo and eo.Color or v(el.Key)[1].color end})
if el.Fill then
e(a("UIGradient",{},eo),{Color=function()
local ep=b.Painted[el.Key]
return ep and ep.Sequence or b.Sequence(v(el.Key))end,Rotation=function()
local ep=b.Painted[el.Key]
return ep and ep.Angle or 0 end})end
aa(eo,dA*.3)
local ep=dc(en,el.Name,11,0,(dz and 9 or 13)+dA,62,function()
return dM==el and c.TextPrimary or c.TextMuted end,{Align=Enum.TextXAlignment.Center,Height=16})
en.MouseButton1Click:Connect(function()
ae"Press"
ej(el.Key)end)
ef[el]={Dab=eo,Name=ep,Line=b.Hairline(eo)}end
M=function()
local ek,el=dO()
dL=math.clamp(dL,1,#ek)
local em=#ek>1
local en=dM.Fill==true
dN(dJ,"Text",dM.Name)
dN(dQ,"Visible",en)
dN(dR,"Visible",en)
dN(dS,"Visible",en)
if en and eh~=em then
eh=em
e(dQ,{TextColor3=em and"TextPrimary"or"TextMuted"})
e(dR,{TextColor3=em and"TextMuted"or"TextPrimary"})
local eo={Position=em and UDim2.fromOffset(14+dy-56,33)or UDim2.fromOffset(14+dy-104,33),Size=UDim2.fromOffset(em and 56 or 36,2)}
if dS.Size.X.Offset>0 then
h(dS,g.Reflow,eo)else
dS.Position,dS.Size=eo.Position,eo.Size end end
local eo=b.Sequence(ek)
d0.Color,d2.Color=eo,eo
local ep=el and el.angle or 90
if not el and(dM.Key=="Accent"or dM.Key=="Toggles"or dM.Key=="Sliders")then
ep=0 end
dN(d2,"Rotation",ep)
dN(d3,"Rotation",ep)
dN(d1,"Visible",em)
dN(d_,"Size",UDim2.fromOffset(em and dy-dF-14 or dy,26))
local eq=b.Luminance(b.Sample(ek,.5))>.45 and j or i
for er,es in ipairs(d4)do
dN(es,"BackgroundColor3",eq)end
for er=#dV,#ek+1,-1 do
dV[er]:Destroy()
dW[er]:Destroy()
dV[er],dW[er],eg[er]=nil,nil,nil end
for er,es in ipairs(ek)do
if not dV[er]then
dV[er]=a("Frame",{Name="Knob",AnchorPoint=Vector2.new(.5,.5),BorderSizePixel=0,ZIndex=9},dU)
aa(dV[er],9)
a("UIStroke",{Thickness=3},dV[er])
dW[er]=a("Frame",{Name="Stop",AnchorPoint=Vector2.new(.5,.5),Size=UDim2.fromOffset(18,18),BorderSizePixel=0,ZIndex=6},d_)
aa(dW[er],6)
eg[er]=a("UIStroke",{},dW[er])end
local et=er==dL
local eu,ev=p(es.color)
if et and dX then
eu,ev=dX[1],dX[2]end
local ew,ex=dV[er],dW[er]
dN(ew,"BackgroundColor3",es.color)
dN(ex,"BackgroundColor3",es.color)
dN(eg[er],"Color",b.RingColor(es.color))
dN(ew:FindFirstChildOfClass"UIStroke","Color",b.RingColor(es.color))
dN(ew,"Position",UDim2.fromScale(eu,ev))
dN(ew,"Size",et and UDim2.fromOffset(30,30)or UDim2.fromOffset(22,22))
dN(ew,"ZIndex",et and 10 or 9)
dN(ex,"Position",UDim2.new(es.position,13*(1-2*es.position),.5,0))
dN(ex,"ZIndex",et and 7 or 6)
dN(eg[er],"Thickness",et and 3 or 1.5)
dN(ex,"Visible",em)end
if not d5:IsFocused()then
d5.Text="#"..ek[dL].color:ToHex():upper()end
dN(d6,"Visible",en and#ek<b.MAX_STOPS)
dN(d7,"Visible",em)
dN(d8,"Visible",#ek>2)
dN(d9,"Visible",el~=nil)
dN(ea,"Text",w[math.floor(ep+.5)]or"")
dN(ea,"Visible",em)
if ei~=dM then
ei=dM
ee.Parent=ef[dM].Dab
for er,es in pairs(ef)do
es.Line.Enabled=dM~=er
es.Name.TextColor3=dM==er and c.TextPrimary or c.TextMuted end end end
local function ek(el)
if t(A.MinimizeButton,el)then
return f:Toggle(false)end
if t(A.CustomizeButton,el)then
return A.Customizing.Close()end
for em,en in ipairs(E.Tabs)do
if en~=E.ActiveTab and t(en.Button,el)and t(A.Sidebar,el)then
en:Show()
task.delay(g.Intro.Time,function()
if not S and N==1 then
dr(ds(dM.Key))end end)
return end end
local em,en,eo
s(A.Main,function(ep,eq)
if eq=="Knobs"then
return end
local er,es,et,eu=u(ep,A.Main)
if el.X<er or el.Y<es or el.X>et or el.Y>eu then
return end
local ev=ep.AbsoluteSize
local ew=ev.X*ev.Y
if not em or ew<=eo then
em,en,eo=ep,eq,ew end end)
ae"Press"
ej(en or"Window",em or C)end
local el=dj.InputBegan:Connect(function(el)
if aw(el)then
ek(el.Position)end end)
table.insert(T,el)
dj.Visible=true
M()
task.defer(function()
if not S and N==1 then
dr(ds(dM.Key))end end)
return function()
el:Disconnect()
dj.Visible=false end end
local function dv(dw,dx,dy)
local dz=a("Frame",{Name="Card",Position=UDim2.fromOffset(ak,0),Size=UDim2.new(1,-ak*2,0,0),AutomaticSize=Enum.AutomaticSize.Y,ZIndex=3},dw)
bT(dz,d.CardRadius)
a("UIPadding",{PaddingTop=UDim.new(0,12),PaddingBottom=UDim.new(0,14),PaddingLeft=UDim.new(0,14),PaddingRight=UDim.new(0,14)},dz)
aW(dz,dy)
local dA=bZ(db)
dA.Scope.hidden,dA.Attach,dA.Schedule=false,function()end,function()end
local dB=bn(db,dA)
dB.Frame=dz
local dC=a("Frame",{Name="Title",BackgroundTransparency=1,Size=UDim2.new(1,0,0,22),LayoutOrder=dB:NextOrder()},dz)
df(dC,dx,0,0)
return dB end
local function dw(dx,dy,dz,dA,dB)
local dC=math.clamp(math.floor((dz-26-22-#dA*44-(dB and 30 or 0))/(#dA+(dB and 1 or 0))),10,16)
local dD=dv(dx,dy,dC)
local dE,dF={},false
for dG,dH in ipairs(dA)do
local dI,dJ=dH[1],b.Settings[dH[1]]
local dK=b.Setting(dI)or f.CornerRadius
dE[dI]=dD:AddSlider(nil,{Text=dH[2],Min=dJ[1],Max=dJ[2],Default=dK,Suffix=dH[3],Callback=function(dL)
if dF or b.Current.set[dI]==dL then
return end
Z(dI)
b.Current.set[dI]=dL
if dH[4]then
if dI=="WindowCorner"then
E:SetCornerRadius(dL)end
ab.Apply()end
_()end})end
local dG=dB and dB(dD)
dD.Host:Build()
M=function(dH)
if not dH then
return end
dF=true
for dI,dJ in pairs(dE)do
dJ:SetValue(b.Setting(dI)or f.CornerRadius)end
dF=false
if dG then
dG()end end end
local function dx(dy,dz,dA)
local dB=false
local dC=dy:AddToggle(nil,{Text=dz,Default=not b.Current[dA],Callback=function(dC)
if dB then
return end
Z()
b.Current[dA]=not dC or nil
_()end})
return function()
dB=true
dC:SetValue(not b.Current[dA])
dB=false end end
dt[2]=function(dy,dz)
dw(dy,"Glass",dz,{{"Clear","See-through","%"},{"Cards","Card strength","%"},{"Edge","Edge light","%"},{"Shine","Shine","%"},{"Shadow","Shadow","%"},{"Popups","See-through popups","%"}})end
dt[3]=function(dy,dz)
dw(dy,"Shape",dz,{{"WindowCorner","Window corners"," px",true},{"CardCorner","Card corners"," px",true},{"ButtonCorner","Button corners"," px",true},{"SwitchCorner","Switch corners"," px",true},{"SliderHeight","Slider height"," px",true},{"Border","Border width"," px",true}},function(dA)
return dx(dA,"Moving pixels","still")end)end
local function dy(dz,dA,dB,dC,dD,dE,dF,dG)
local dH=a("Frame",{Name="Segments",Position=UDim2.fromOffset(dA,dB),Size=UDim2.fromOffset(dC,dD),ZIndex=4},dz)
aM(dH,8)
local dI=(dC-6)/#dE
local dJ=a("Frame",{Name="Choice",BackgroundTransparency=1,Position=UDim2.fromOffset(3,3),Size=UDim2.fromOffset(dI,dD-6),ZIndex=5},dH)
aV(dJ,6,5,false,true)
local dK,dL={},1
for dM,dN in ipairs(dE)do
local dO=a("TextButton",{Name="Segment",Text="",AutoButtonColor=false,BackgroundTransparency=1,Position=UDim2.fromOffset(3+(dM-1)*dI,0),Size=UDim2.new(0,dI,1,0),ZIndex=8},dH)
dK[dM]=dc(dO,dN,12,0,0,dI,function()
return dL==dM and c.TextPrimary or c.TextMuted end,{Align=Enum.TextXAlignment.Center,Height=dD})
if dF then
e(dK[dM],{FontFace=function()
return dF(dM)end})end
dO.MouseButton1Click:Connect(function()
ae"Tab"
dG(dM)end)end
return dH,function(dM,dN)
dJ.Visible=dM~=nil
dL=dM
for dO,dP in ipairs(dK)do
dP.TextColor3=dL==dO and c.TextPrimary or c.TextMuted end
if not dM then
return end
local dO={Position=UDim2.fromOffset(3+(dM-1)*dI,3)}
if dN then
dJ.Position=dO.Position else
h(dJ,g.Reflow,dO)end end end
local dz={"Titles","Text","Small"}
dt[4]=function(dA,dB)
local dC=di.width-ak*2
local dD=dC-28
local dE=true
local dF,dG=4,6
local dH=math.floor((dD-(dF-1)*dG)/dF)
local dI=42
local dJ=math.ceil(#bj/dF)
local dK=de(dA,0,40+dJ*(dI+dG)+6)
df(dK,"Font")
local dL,dM={},{}
for dN,dO in ipairs(bj)do
local dP=e(a("TextButton",{Name="Face",Text="",AutoButtonColor=false,BackgroundTransparency=.92,BorderSizePixel=0,Position=UDim2.fromOffset(14+(dN-1)%dF*(dH+dG),40+(dN-1)//dF*(dI+dG)),Size=UDim2.fromOffset(dH,dI),ZIndex=4},dK),{BackgroundColor3="LensTint"})
ab.Corner(dP,9,"ButtonCorner",9)
dL[dO.Name]=e(a("UIStroke",{ApplyStrokeMode=Enum.ApplyStrokeMode.Border},dP),{Color=function()
return f.FontFamily==dO.Name and c.Accent or c.Rim end})
dM[dN]=dc(dP,"Aa",18,0,3,dH,"TextPrimary",{Align=Enum.TextXAlignment.Center,Height=22})
e(dM[dN],{FontFace=function()
return bk(dO,math.min(900,b.Setting"Weight"+200))end})
local dQ=dc(dP,dO.Name,dO.Label or 10,0,25,dH,"TextMuted",{Align=Enum.TextXAlignment.Center,Height=13})
e(dQ,{FontFace=function()
return bk(dO,500)end})
dP.MouseEnter:Connect(function()
h(dP,g.Hover,{BackgroundTransparency=.84})end)
dP.MouseLeave:Connect(function()
h(dP,g.Leave,{BackgroundTransparency=.92})end)
dP.MouseButton1Click:Connect(function()
ae"Press"
Z()
b.Current.font=dO.Name
_()
M(true)end)end
local dN=de(dA,dK.Size.Y.Offset+8,82)
dc(dN,"Boldness",13,14,12,74,"TextSecondary",{Height=28})
local dO,dP,dQ
local function dR()
return b.Fonts[f.FontFamily]end
local function dS()
local dT=dR()
if dQ~=dT.Weights then
dQ=dT.Weights
if dO then
dO:Destroy()end
local dU={}
for dV,dW in ipairs(dT.Weights)do
dU[dV]=#dT.Weights<=4 and bV[dW]or"Aa"end
dO,dP=dy(dN,90,11,dD-76,30,dU,function(dV)
return bk(dT,dT.Weights[dV])end,function(dV)
Z()
b.Current.set.Weight=dT.Weights[dV]
_()
M(true)end)end
local dU,dV=b.Setting"Weight",1
for dW,dX in ipairs(dT.Weights)do
if math.abs(dX-dU)<math.abs(dT.Weights[dV]-dU)then
dV=dW end end
dP(dV)end
local function dT()
local dU=dR()
if dU.Learned then
return end
task.spawn(function()
if c5(dU)and dE and not S and dR()==dU then
dS()end end)end
local dU={}
for dV=b.Settings.TextSize[1],b.Settings.TextSize[2],5 do
table.insert(dU,dV)end
dc(dN,"Size",13,14,44,74,"TextSecondary",{Height=28})
local dV=dc(dN,"",12,14+dD-44,44,44,"TextPrimary",{Bold=true,Align=Enum.TextXAlignment.Right,Height=28})
local dW=e(a("Frame",{Name="Size",Position=UDim2.fromOffset(92,48),Size=UDim2.fromOffset(dD-78-54,20),BorderSizePixel=0,Active=true,ZIndex=4},dN),{BackgroundColor3="Field",BackgroundTransparency=by})
ab.Bind(a("UICorner",{},dW),function(dX)
dX.CornerRadius=UDim.new(0,7)end)
e(a("UIStroke",{Transparency=.78},dW),{Color=a2})
local dX=be(dW,5,ch,"Sliders")
aa(dX,7)
local dY=bf(dW,16,5,7)
local function dZ(d_)
local d0=dU[math.clamp(math.floor(d_*(#dU-1)+.5)+1,1,#dU)]
if b.Setting"TextSize"==d0 then
return end
Z"TextSize"
b.Current.set.TextSize=d0
ae"Tick"
ab.Apply()
_()
M(true)end
du(dW,dZ,dZ,function()end)
local d_=dD/aX
local d0=dK.Size.Y.Offset+82+16
local d1=math.clamp(math.floor((dB-d0-46-38)/d_),3,8)
local d2=de(dA,d0,math.floor(46+d1*d_+.5)+38)
df(d2,"Text color")
local d3=1
local d4={"All","Titles","Text","Small"}
local d5,d6=dy(d2,14+dD-206,9,206,28,d4,nil,function(d5)
d3=d5
M(true)end)
local d7,d8,d9
local function ea(eb,ec,ed)
d9={ec,ed}
for ee,ef in ipairs(dz)do
if d3==1 or d3==ee+1 then
b.Current.paint[ef]={stops={{color=eb,position=0}},angle=90}end end
Y()end
d7=b6(d2,14,46,dD,d1,4,function(eb,ec,ed)
dA.ScrollingEnabled=false
Z()
ae"Press"
ea(eb,ec,ed)end,ea,function()
dA.ScrollingEnabled=true
d9=nil
_()end)
d8=a("Frame",{Name="Knob",AnchorPoint=Vector2.new(.5,.5),Size=UDim2.fromOffset(24,24),BorderSizePixel=0,ZIndex=9},d7)
aa(d8,8)
local eb=a("UIStroke",{Thickness=3},d8)
local ec=46+math.floor(d1*d_+.5)+4
local ed=dd(d2,"Reset",13,14+dD-44,ec,44,"TextMuted",function()
Z()
for ed,ee in ipairs(dz)do
if d3==1 or d3==ed+1 then
b.Current.paint[ee]=nil end end
_()end,{Height=30,Align=Enum.TextXAlignment.Right})
local ee=a("TextButton",{Name="Readable",Text="",AutoButtonColor=false,BackgroundTransparency=1,Position=UDim2.fromOffset(14,ec),Size=UDim2.fromOffset(206,30),ZIndex=9},d2)
local ef=a("Frame",{AnchorPoint=Vector2.new(0,.5),Position=UDim2.fromScale(0,.5),Size=UDim2.fromOffset(32,18),ZIndex=9},ee)
aM(ef,7,true)
local eg=be(ef,10,bL,"Toggles")
eg.Size=UDim2.fromScale(1,1)
ab.Corner(eg,7,"SwitchCorner",8)
local eh=bf(ef,14,6,11)
dc(ee,"Keep text readable",13,42,0,164,"TextSecondary",{Height=30,Z=9})
ee.MouseButton1Click:Connect(function()
Z()
b.Current.raw=not b.Current.raw or nil
ae(b.Current.raw and"ToggleOff"or"ToggleOn")
_()end)
local ei
M=function(ej)
if ej then
dS()
dT()
for ek,el in pairs(dL)do
local em=f.FontFamily==ek
el.Thickness,el.Transparency=em and 2 or 1,em and 0 or.75
el.Color=em and c.Accent or c.Rim end
d6(d3)
local ek=b.Setting"TextSize"
local el=(ek-dU[1])/(dU[#dU]-dU[1])
dV.Text=ek.."%"
dX.Size=UDim2.new(el,math.floor(20*(1-el)+.5),1,0)
dY.Position=UDim2.new(el,math.floor(20*(1-el)+.5)-10,.5,0)end
local ek=dz[d3==1 and 2 or d3-1]
local el=b.Current.paint[ek]
local em=el and el.stops[1].color or v(ek)[1].color
local en,eo=p(em)
if d9 then
en,eo=d9[1],d9[2]end
d8.Position,d8.BackgroundColor3=UDim2.fromScale(en,eo),em
eb.Color=b.RingColor(em)
local ep=false
for eq,er in ipairs(dz)do
if(d3==1 or d3==eq+1)and b.Current.paint[er]then
ep=true end end
ed.Visible=ep
local eq=not b.Current.raw
if ei~=eq then
if ei==nil then
eg.BackgroundTransparency=eq and 0 or 1 else
h(eg,g.Hover,{BackgroundTransparency=eq and 0 or 1})end
local er=UDim2.new(0,eq and 23 or 9,.5,0)
if ei==nil then
eh.Position=er else
h(eh,g.Settle,{Position=er})end
ei=eq end end
M(true)
return function()
dE=false end end
dt[5]=function(dA)
local dB=di.width-ak*2
local dC=math.floor((dB-12)/2)
local dD=math.floor(dC*.52)
local dE={}
local function dF(dG,dH,dI)
local dJ,dK=b.Resolve(dG.look)
local dL=dH==0
local dM=dK.Accent and dK.Accent.Sequence or ColorSequence.new(dJ.AccentDeep,dJ.Accent)
local dN=UDim2.fromOffset(ak+dH%2*(dC+12),dI+dH//2*(dD+34))
local dO=a("TextButton",{Name="Look",Text="",AutoButtonColor=false,BackgroundColor3=i,BorderSizePixel=0,Position=dN,Size=UDim2.fromOffset(dC,dD),ZIndex=4},dA)
ab.Corner(dO,12,"CardCorner",12)
local dP=a("UIGradient",{Rotation=dK.Window and dK.Window.Angle or 115,Color=dK.Window and dK.Window.Sequence or ColorSequence.new{ColorSequenceKeypoint.new(0,dJ.PaneTop),ColorSequenceKeypoint.new(.5,dJ.PaneMid),ColorSequenceKeypoint.new(1,dJ.PaneBottom)}},dO)
if dL then
e(dP,{Color=bG,Rotation=aK("Window",115).Rotation})
e(a("UIStroke",{Thickness=2,ApplyStrokeMode=Enum.ApplyStrokeMode.Border},dO),{Color="Accent"})else
a("UIStroke",{Color=dJ.Rim,Transparency=.6,ApplyStrokeMode=Enum.ApplyStrokeMode.Border},dO)end
local function dQ(dR,dS,dT,dU,dV,dW,dX)
local dY=a("Frame",{Position=UDim2.fromScale(dR,dS),Size=UDim2.fromScale(dT,dU),BackgroundColor3=dJ[dV]or i,BackgroundTransparency=dW,BorderSizePixel=0,ZIndex=5},dO)
if dL and dJ[dV]then
e(dY,{BackgroundColor3=dV})end
if dX then
aa(dY,dX)end
return dY end
for dR=0,2 do
dQ(.06,.14+dR*.17,.17,.08,dR==0 and"LensTint"or"Glyph",dR==0 and.4 or.7,3)end
local dR=dQ(.29,.1,.65,.8,"Deep",.5,8)
if dL then
e(dR,{BackgroundColor3=function()
return b.Painted.Cards and b.Painted.Cards.Color or c.Deep end})elseif dK.Cards then
dR.BackgroundColor3=dK.Cards.Color end
for dS,dT in ipairs{{.34,.4},{.8,.1}}do
local dU=a("UIGradient",{Color=dM},dQ(dT[1],.24,dT[2],.13,nil,0,4))
if dL then
e(dU,{Color=aJ})end end
for dS=0,1 do
dQ(.34,.5+dS*.16,.34-dS*.1,.06,"TextPrimary",.35,2)end
local dS=dc(dA,dG.name,13,dN.X.Offset+2,dN.Y.Offset+dD+6,dC-62,"TextPrimary",{Bold=true})
table.insert(dE,dO)
table.insert(dE,dS)
if dL then
table.insert(dE,dc(dA,"In use",12,dN.X.Offset+dC-62,dN.Y.Offset+dD+6,60,y,{Align=Enum.TextXAlignment.Right}))else
dO.MouseButton1Click:Connect(function()
Z()
ae"Open"
local dT=b.Copy(dG.look)
dT.name,dT.mine=dG.name,true
cz(dT)end)
table.insert(dE,dd(dA,"Delete",12,dN.X.Offset+dC-62,dN.Y.Offset+dD+2,60,"TextMuted",function()
local dT,dU=b.Find(dG.name)
if dU then
table.remove(b.Saved,dU)end
b.Relist()
b.Save()
M(true)end,{Medium=true,Align=Enum.TextXAlignment.Right,Height=26}))end end
local dG=de(dA,0,136)
local dH=dB-28
local function dI(dJ,dK,dL,dM,dN)
local dO=e(a("TextBox",{Name=dK,BackgroundTransparency=1,ClearTextOnFocus=false,Text="",PlaceholderText=dL,TextSize=13,TextXAlignment=Enum.TextXAlignment.Left,ClipsDescendants=true,Position=UDim2.fromOffset(14,dJ),Size=UDim2.fromOffset(dH-112,36),ZIndex=8},dG),{TextColor3="TextPrimary",PlaceholderColor3="TextMuted",FontFace=function()
return ai.Medium end})
local dP
dP=dd(dG,dM,13,14+dH-108,dJ,108,y,function()
dN(dO,dP)end,{Align=Enum.TextXAlignment.Right,Height=36})
e(a("Frame",{Position=UDim2.fromOffset(14,dJ+37),Size=UDim2.new(1,-28,0,1),BackgroundTransparency=.85,BorderSizePixel=0,Visible=dJ<80,ZIndex=5},dG),{BackgroundColor3="Rim"})
return dO,dP end
local dJ,dK={},{}
local function dL(dM,dN)
dJ[dM]=dJ[dM]or dM.Text
local dO={}
dK[dM],dM.Text=dO,dN
task.delay(1.6,function()
if dK[dM]==dO and dM.Parent then
dM.Text=dJ[dM]end end)end
dI(10,"NewName","Name this look","Save",function(dM,dN)
local dO=b.Current.paint.Window
local dP=b.CleanName(dM.Text)
if dP==""then
dP=b.FreeName(dO and b.Describe(dO.stops)or"Look")elseif dP==b.DEFAULT_NAME or rawget(as,dP)then
dP=b.FreeName(dP)end
local dQ=b.Find(dP)
if dQ then
dQ.look=b.Copy(b.Current)elseif#b.Saved>=24 then
return dL(dN,"Full, delete one")else
table.insert(b.Saved,1,{name=dP,look=b.Copy(b.Current)})end
dM.Text=""
b.Relist()
b.Save()
M(true)
dL(dN,"Saved")end)
dI(50,"MyCode","Share this look with a code","Copy my code",function(dM,dN)
local dO=b.Encode(b.Current)
local dP=typeof(setclipboard)=="function"and setclipboard or typeof(toclipboard)=="function"and toclipboard
if dP and pcall(dP,dO)then
dL(dN,"Copied")else
dM.Text=dO end end)
dI(90,"Paste","Paste a friend's code here","Use it",function(dM,dN)
local dO=b.Decode(dM.Text)
if not dO then
return dL(dN,"Not a code")end
Z()
dM.Text=""
dO.mine=true
cz(dO)
dL(dN,"Done")end)
M=function(dM)
if not dM then
return end
for dN,dO in ipairs(dE)do
dO:Destroy()end
table.clear(dE)
dF({name="Now",look=b.Current},0,146)
for dN,dO in ipairs(b.Saved)do
dF(dO,dN,146)end
dA.CanvasSize=UDim2.fromOffset(0,146+math.ceil((#b.Saved+1)/2)*(dD+34)+6)end
M(true)end
local dA,dB,dC=nil,{},nil
local dD=TweenInfo.new(.06)
local function dE(dF,dG,dH)
local dI=dF:FindFirstChild("Arrow",true)
for dJ,dK in ipairs(dI and dI:GetChildren()or{})do
if dH then
h(dK,dH,{BackgroundTransparency=dG})else
dK.BackgroundTransparency=dG end end end
local function dF(dG,dH,dI)
local dJ=dG[dH]
e(dG,{[dH]=dI})
local dK=dG[dH]
if dJ==dK then
return end
dG[dH]=dJ
h(dG,g.Hover,{[dH]=dK})end
function V(dG,dH,dI)
if typeof(dG)=="string"then
for dJ,dK in ipairs(x)do
if dK.Name==dG then
dG=dJ end end end
if not x[dG]then
dG=1 end
if dH and b.PartNamed[dH]then
G=dH end
if dG==1 then
A:ClosePopup()end
if dC then
dC()end
dC,M=nil,nil
local dJ=N and dG<N and-1 or 1
if L then
local dK=L
if dI then
dK:Destroy()else
dK.Interactable,dK.ScrollingEnabled=false,false
dE(dK,1,dD)
h(dK,g.Slide,{Position=UDim2.new(-dJ,0,0,dK.Position.Y.Offset)})
task.delay(g.Slide.Time,function()
dK:Destroy()end)end end
N,F=dG,dG
dr(nil)
local dK=di.header+di.tabs+8
local dL=di.height-dK-58
L=a("ScrollingFrame",{Name="Page",BackgroundTransparency=1,BorderSizePixel=0,Position=UDim2.fromOffset(0,dK),Size=UDim2.new(1,0,0,dL),CanvasSize=UDim2.new(),AutomaticCanvasSize=dG~=5 and Enum.AutomaticSize.Y or Enum.AutomaticSize.None,ScrollingDirection=Enum.ScrollingDirection.Y,ScrollingEnabled=dG~=1,ScrollBarThickness=dG~=1 and 3 or 0,ScrollBarImageTransparency=.5,ZIndex=5},c7)
e(L,{ScrollBarImageColor3="Accent"})
dC=dt[dG](L,dL)
if not dI then
L.Position=UDim2.new(dJ,0,0,dK)
local dM=L
dE(dM,1)
task.delay(g.Slide.Time*.7,function()
if dM.Parent then
dE(dM,0,g.Hover)end end)
h(L,g.Slide,{Position=UDim2.fromOffset(0,dK)})end
for dM,dN in ipairs(dB)do
local dO=dM==dG
if dN.Icon then
dF(dN.Icon,dN.Icon:IsA"TextLabel"and"TextColor3"or"ImageColor3",dO and"Accent"or"Glyph")end
if dN.Label then
dF(dN.Label,"TextColor3",dO and"TextPrimary"or"TextMuted")end end
dA:SetTarget(ak+(dG-1)*dA.length)
if dI then
dA:Snap()end end
local function dG()
dg:ClearAllChildren()
dh:ClearAllChildren()
table.clear(dB)
local dH=di.kind=="side"
local function dI(dJ,dK)
local dL=a("TextButton",{Name="Close",Text="",AutoButtonColor=false,BackgroundTransparency=1,AnchorPoint=Vector2.new(.5,.5),Position=UDim2.fromOffset(dJ,dK),Size=UDim2.fromOffset(36,36),ZIndex=9},dg)
for dM,dN in ipairs{45,-45}do
local dO=e(a("Frame",{AnchorPoint=Vector2.new(.5,.5),Position=UDim2.fromScale(.5,.5),Size=UDim2.fromOffset(14,2),Rotation=dN,BorderSizePixel=0,ZIndex=9},dL),{BackgroundColor3="TextPrimary"})
aa(dO,1)end
dL.MouseButton1Click:Connect(function()
A.Customizing.Close()end)end
if di.header>0 then
dc(dg,"Customize",20,ak+4,12,240,"TextPrimary",{Bold=true,Height=24})
dc(dg,"Tap any part of your menu to paint it",12,ak+4,36,320,"TextMuted",{Height=16})
dI(di.width-ak-14,28)elseif dH then
dI(di.width-ak-12,26)end
local dJ=di.width-ak*2-(dH and 40 or 0)
local dK=dJ/#x
local dL,dM=di.header+(di.header>0 and 0 or 8),di.tabs-(di.header>0 and 0 or 8)
local dN=a("Frame",{Name="Lens",BackgroundTransparency=1,Position=UDim2.fromOffset(ak,dL),Size=UDim2.fromOffset(dK,dM),ZIndex=5},dg)
local dO=aV(dN,d.TabRadius,5,true,true)
dA=a3(dN,dO,{Axis="X",Width=dK,Stiffness=260,Damping=.8,MaxStretch=26,StretchPerSpeed=.04,Squash=3,PressX=4,PressY=2})
for dP,dQ in ipairs(x)do
local dR=a("TextButton",{Name=dQ.Name,Text="",AutoButtonColor=false,BackgroundTransparency=1,Position=UDim2.fromOffset(ak+(dP-1)*dK,dL),Size=UDim2.fromOffset(dK,dM),ZIndex=8},dg)
local dS={Icon=dQ.Icon and z(dR,dQ.Icon,19,9,"Glyph")}
if not dQ.Icon then
dS.Icon=dc(dR,"Aa",16,0,0,40,"Glyph",{Align=Enum.TextXAlignment.Center,Bold=true,Height=20,Z=9})
dS.Icon.AnchorPoint=Vector2.new(.5,.5)end
if dS.Icon then
dS.Icon.Position=UDim2.new(.5,0,dH and.5 or 0,dH and 0 or 17)end
if not(dH and dS.Icon)then
dS.Label=dc(dR,dQ.Name,12,0,0,dK,"TextMuted",{Align=Enum.TextXAlignment.Center,Bold=true,Z=9})
dS.Label.Position=dS.Icon and UDim2.fromOffset(0,dM-21)or UDim2.new(0,0,.5,-9)end
dB[dP]=dS
dR.MouseButton1Down:Connect(function()
dA:SetPressed(true)end)
dR.MouseButton1Up:Connect(function()
dA:SetPressed(false)end)
dR.MouseLeave:Connect(function()
dA:SetPressed(false)end)
dR.MouseButton1Click:Connect(function()
if N==dP then
return end
ae"Tab"
V(dP)end)end
dd(dh,"Undo",13,ak+4,8,44,"TextPrimary",function()
local dP=table.remove(K)
if dP then
cz(dP)end end,{Height=36})
dd(dh,"Surprise me",13,ak+60,8,104,"TextPrimary",function()
Z()
local dP=b.Copy(b.Current)
dP.name,dP.mine=nil,true
local dQ,dR=math.random(),(math.random()<.5 and-1 or 1)*(.06+math.random()*.14)
local dS=math.random()<.2
local dT,dU=dS and.12+math.random()*.2 or.55+math.random()*.4,dS and.97 or.4+math.random()*.6
local dV=(dQ+.42+math.random()*.2)%1
dP.paint={Window={angle=45*math.random(0,7),stops={{color=Color3.fromHSV(dQ,dT,dU),position=0},{color=Color3.fromHSV((dQ+dR)%1,dT,dU*.92),position=1}}},Accent={angle=0,stops={{color=Color3.fromHSV(dV,dS and.85 or.62,dS and.8 or 1),position=0},{color=Color3.fromHSV((dV+.07)%1,dS and.75 or.5,dS and.92 or 1),position=1}}}}
cz(dP)end,{Height=36})
local dP=e(a("TextButton",{Name="Done",Text="Done",TextSize=14,AutoButtonColor=false,BorderSizePixel=0,BackgroundColor3=i,AnchorPoint=Vector2.new(1,0),Position=UDim2.new(1,-ak,0,6),Size=UDim2.fromOffset(124,38),ZIndex=8},dh),{FontFace=function()
return ai.Bold end})
dP.Text=""
ab.Corner(dP,12,"ButtonCorner",9)
b.Hairline(dP)
e(a("UIGradient",{},dP),{Color=aJ})
dc(dP,"Done",14,0,0,124,at,{Bold=true,Align=Enum.TextXAlignment.Center,Height=38,Z=9})
dP.MouseButton1Click:Connect(function()
ae"Close"
A.Customizing.Close()end)end
function U(dH)
local dI,dJ=aB(),ci()
local dK,dL=C.Size.X.Offset,C.Size.Y.Offset
local dM=math.clamp(dL,560,640)
local dN=math.min(1,dI.X*.96/(dK+b5+bF),dI.Y*d.ViewportFill/math.max(dL,dM))*f.DPIScale
local dO=ao.TouchEnabled and not ao.KeyboardEnabled
local dP,dQ,dR
if dN>=(dO and.78 or.6)then
local dS=(dI.X-(dK+b5+bF)*dN)/2
dP={kind="wide",width=bF,height=dM,header=60,tabs=50,scale=dN,at=Vector2.new(dS+(dK+b5+bF/2)*dN,dI.Y/2)}
dQ,dR=Vector2.new(dS+dK*dN/2,dI.Y/2),dN elseif dI.X>dI.Y then
local dS,dT=math.clamp(math.floor(dI.X*.45),300,400),math.min(dI.Y-24,560)
local dU,dV=dI.X-dS-36,dI.Y-dJ-12
dP={kind="side",width=dS,height=dT,header=0,tabs=46,scale=1,at=Vector2.new(dI.X-12-dS/2,dI.Y/2)}
dR=math.min(dU/dK,dV/dL)
dQ=Vector2.new(12+dU/2,dJ+dV/2)else
local dS,dT=math.min(dI.X-16,460),math.clamp(math.floor(dI.Y*.56),380,520)
local dU=dI.Y-dJ-dT-24
dP={kind="tall",width=dS,height=dT,header=0,tabs=58,scale=1,at=Vector2.new(dI.X/2,dI.Y-8-dT/2)}
dR=math.min((dI.X-20)/dK,dU/dL)
dQ=Vector2.new(dI.X/2,dJ+4+dU/2)end
local dS=not di or di.kind~=dP.kind or di.width~=dP.width or di.height~=dP.height
di=dP
cA.Size=UDim2.fromOffset(dP.width,dP.height)
local dT={Position=UDim2.fromOffset(dQ.X,dQ.Y)}
if dH then
C.Position,D.Scale=dT.Position,dR
cA.Position,c6.Scale=UDim2.fromOffset(dP.at.X,dP.at.Y),dP.scale else
h(C,g.Settle,dT)
h(D,g.Settle,{Scale=dR})
local dU=dP.kind=="tall"and Vector2.new(0,60)or Vector2.new(60,0)
cA.Position,c6.Scale=UDim2.fromOffset(dP.at.X+dU.X,dP.at.Y+dU.Y),dP.scale*.94
h(cA,g.Settle,{Position=UDim2.fromOffset(dP.at.X,dP.at.Y)})
h(c6,g.Settle,{Scale=dP.scale})end
if dS then
dG()
V(N or F,nil,true)end end
A.Customizing={Place=function(dH)
U(dH)
if R then
task.defer(function()
if not S then
dr(R)end end)end end,Show=V,Refresh=function()
if M then
M(true)end end,Corner=function(dH)
c8.Corner.CornerRadius,da.CornerRadius=UDim.new(0,dH),UDim.new(0,dH)
c8.Specular.Size=UDim2.new(1,-dH*4,0,1)
c8.Edge.SliceScale=math.max(dH,1)/d.SliceBaseRadius end,Close=function(dH)
if S then
return end
S=true
A.Customizing,M=nil,nil
if O then
O:Disconnect()
O=nil
W()end
if dC then
dC()end
for dI,dJ in ipairs(T)do
dJ:Disconnect()end
if P then
P=nil
b.Save()end
dj:Destroy()
dk:Destroy()
local dI=A:FitScale()
local dJ=A.Phone and A.RestAt or A.KeepInReach(J,dI)
if dH then
A.CustomizeHome=nil
h(C,TweenInfo.new(0),{Position=dJ})
h(D,TweenInfo.new(0),{Scale=dI})
C.Position,D.Scale=dJ,dI
cA:Destroy()
return end
task.delay(g.Settle.Time,function()
if not A.Customizing then
A.CustomizeHome=nil end end)
A.GoingHome=h(C,g.Settle,{Position=dJ})
h(D,g.Settle,{Scale=dI})
h(c6,g.Outro,{Scale=c6.Scale*.9})
h(cA,g.Outro,{Position=cA.Position+(di.kind=="tall"and UDim2.fromOffset(0,di.height+40)or UDim2.fromOffset(di.width+60,0))})
task.delay(g.Outro.Time,function()
cA:Destroy()end)end}
N=x[H]and H or nil
if typeof(H)=="string"then
for dH,dI in ipairs(x)do
if dI.Name==H then
N=dH end end end
if I and b.PartNamed[I]then
G=I end
ae"Open"
U(false)
dk.Visible=false
task.delay(g.Settle.Time,function()
if not S and N==1 then
dr(ds(G))end end)end end end
local function c6(i,j)
local k=a4("palette","")
if k then
return e(a("ImageLabel",{Name="Glyph",AnchorPoint=Vector2.new(.5,.5),Position=UDim2.fromScale(.5,.5),Size=UDim2.fromOffset(17,17),BackgroundTransparency=1,Image=aD(),ImageRectOffset=k,ImageRectSize=Vector2.new(aq,aq),ZIndex=j},i),{ImageColor3="TextPrimary"})end
for l=-1,1 do
aa(e(a("Frame",{AnchorPoint=Vector2.new(.5,.5),Position=UDim2.new(.5,l*6,.5,l==0 and-3 or 2),Size=UDim2.fromOffset(5,5),BorderSizePixel=0,ZIndex=j},i),{BackgroundColor3=l==0 and"TextPrimary"or"Accent"}),3)end
return nil end
function f:OpenCustomize(i,j)
local k=self.Window and self.Window._W
if k and k.OpenCustomize then
k.OpenCustomize(i,j)end end
function f:CloseCustomize()
local i=self.Window and self.Window._W
if i and i.Customizing then
i.Customizing.Close()end end
function al:AddPalette(i,j)
j=j or{}
local k,l,m,n=self.W,self:NextOrder(),true,nil
local o=self:Control{Type="Palette",Text=j.Text or"Accent Gradient"}
self:Mount(function()
n=a("Frame",{Name="Palette",BackgroundTransparency=1,Size=UDim2.new(1,0,0,46),LayoutOrder=l,Visible=m})
e(ac(n,{Name="Label",Text=o.Text,FontFace=ag,TextSize=13,Size=UDim2.new(1,0,0,18)}),{TextColor3="TextSecondary"})
local p=a("TextButton",{Name="Ramp",Text="",AutoButtonColor=false,AnchorPoint=Vector2.new(0,1),Position=UDim2.new(0,0,1,0),Size=UDim2.new(1,0,0,20),BackgroundColor3=Color3.new(1,1,1),BorderSizePixel=0,ZIndex=2},n)
ab.Bind(a("UICorner",{},p),bE)
e(a("UIGradient",{},p),{Color=aJ})
local q=e(ab.Border(p,.6),{Color="Rim"})
p.MouseEnter:Connect(function()
h(q,g.Hover,{Transparency=.25})
ae"Hover"end)
p.MouseLeave:Connect(function()
h(q,g.Leave,{Transparency=.6})end)
p.MouseButton1Click:Connect(function()
o:Open()end)
b0(k,p,function()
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
local cz,cA
local c7={Title="",Footer="",Icon=nil,Position=UDim2.fromOffset(6,6),Size=UDim2.fromOffset(760,600),AutoShow=true,Center=true,AlwaysOnTop=false,CornerRadius=14,NotifySide="Right",ShowCustomCursor=true,ToggleKeybind=Enum.KeyCode.RightControl,Brand="Fishy Studios",Theme=nil,ThemeSelect=nil,Blur=false,Bubble=true,Satellites=false,BubbleText=nil}
function f:CreateWindow(i)
i=bO(c7,i)
self.CornerRadius=i.CornerRadius
self.NotifySide=i.NotifySide
self.ShowCustomCursor=i.ShowCustomCursor
self.ToggleKeybind=i.ToggleKeybind
c3()
bW()
local j=b.Load()
b.Relist()
if i.Theme and rawget(as,i.Theme)and not(j and j.mine)then
j={base=i.Theme,paint={},set={},name=i.Theme}
self.Theme=i.Theme end
if j then
b.Current=j
local k,l=b.Resolve(j)
b.Painted=l
for m,n in pairs(k)do
c[m]=n end end
bB()
i.OwnCornerRadius=i.CornerRadius
i.CornerRadius=b.Current.set.WindowCorner or i.CornerRadius
self.CornerRadius=i.CornerRadius
bN()
local k={AlwaysOnTop=i.AlwaysOnTop,Tabs={},ActiveTab=nil,OnTabOrderChanged=nil,OnThemeChanged=nil}
local l={Info=i,Window=k}
self.Window=k
local m=cj()
local n=f.IsMobile and math.min(m.X,m.Y)<600
l.Phone,l.Shape=n,n and(m.X>m.Y and"side"or"up")or"desk"
if n then
d.SidebarWidth,d.HeaderButton,d.PageHeaderHeight,d.FooterHeight,d.PagePadding=172,36,48,0,10
d.HeaderReserve=8+d.HeaderButtons*d.HeaderButton+8 end
local o=cR(i.Size)
o=Vector2.new(math.max(o.X,d.MinWindow.X),math.max(o.Y,d.MinWindow.Y))
local p=a("ScreenGui",{Name="FishyUI",ResetOnSpawn=false,IgnoreGuiInset=true,ClipToDeviceSafeArea=false,ZIndexBehavior=Enum.ZIndexBehavior.Sibling,DisplayOrder=i.AlwaysOnTop and 1000 or 100},nil)
self.ScreenGui=p
local q=a("Frame",{Name="Window",BackgroundTransparency=1,AnchorPoint=Vector2.new(.5,.5),Position=i.Center and UDim2.fromScale(.5,.5)or(i.Position+UDim2.fromOffset(o.X/2,o.Y/2)),Size=UDim2.fromOffset(o.X,o.Y),Visible=false,ZIndex=1},p)
local r=a("UIScale",{Scale=1},q)
a0(q,22,"ShadowTransparency",0)
local s=a("Frame",{Name="Main",Size=UDim2.fromScale(1,1),ClipsDescendants=true,ZIndex=1},q)
local t=bS(s,i.CornerRadius,50,true)
local u=a("Frame",{Name="Sheen",Size=UDim2.new(1,0,.55,0),BackgroundColor3=Color3.new(1,1,1),BorderSizePixel=0,ZIndex=2},s)
local v=aa(u,i.CornerRadius)
e(a("UIGradient",{Rotation=90},u),{Transparency=ca})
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
local B=A+aB()/r.Scale
return math.max(0,A.X),math.max(0,A.Y),math.min(q.Size.X.Offset,B.X),math.min(q.Size.Y.Offset,B.Y)end
function l:PlacePopup(A,B,C,D,E)
local F=l:ToLocal(B.AbsolutePosition)
local G=B.AbsoluteSize/r.Scale
local H=A.Size.X.Offset
local I,J,K,L=z()
if E and L-math.max(J,d.PageHeaderHeight)>=D+16 then
J=math.max(J,d.PageHeaderHeight)end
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
local F=bz(A,8,20)
F.Edge.Position,F.Edge.Size=UDim2.fromOffset(-9,-6),UDim2.new(1,18,1,12)
F.Specular.Position=UDim2.new(.5,0,0,-5)
a("UIPadding",{PaddingTop=UDim.new(0,6),PaddingBottom=UDim.new(0,6),PaddingLeft=UDim.new(0,9),PaddingRight=UDim.new(0,9)},A)
B=e(ac(A,{FontFace=ag,TextSize=12,TextWrapped=true,TextTruncate=Enum.TextTruncate.None,AutomaticSize=Enum.AutomaticSize.Y,ZIndex=51}),{TextColor3="TextSecondary"})
C=a("UIScale",{Scale=1},A)
D=cd{{A,"BackgroundTransparency","PopupClear"},{F.Border,"Transparency","BorderTransparency"},{F.Specular,"BackgroundTransparency"},{F.Edge,"ImageTransparency","EdgeTransparency"},{B,"TextTransparency"}}end
local F,G=nil,0
function l:ShowTooltip(H,I)
F=H
G+=1
local J=G
task.delay(.35,function()
if J~=G or F~=H or not H.Parent then
return end
if not A then
E()end
B.Text=I
B.Size=UDim2.fromOffset(math.min(240,am(I,12,Enum.Font.GothamMedium)*1.05+2),0)
local K=l:ToLocal(H.AbsolutePosition)
local L=H.AbsoluteSize/r.Scale
local M,N,O,P=z()
local Q=K.Y+L.Y+6
local R=Q+44>P+60
A.AnchorPoint=Vector2.new(0,R and 1 or 0)
A.Position=UDim2.fromOffset(math.clamp(K.X,M+8,math.max(M+8,O-260)),R and K.Y-6 or Q)
if not A.Visible then
C.Scale=.92
D(0)end
A.Visible=true
D(1,g.Hover)
h(C,g.Pop,{Scale=1})end)end
function l:HideTooltip(H)
if H and H~=F then
return end
F=nil
G+=1
if not A or not A.Visible then
return end
local I=G
D(0,g.FadeOut)
h(C,g.FadeOut,{Scale=.95})
task.delay(g.FadeOut.Time,function()
if I==G or F==nil then
A.Visible=false end end)end
local H=a("Frame",{Name="BrandHeader",BackgroundTransparency=1,Position=UDim2.fromOffset(d.SidebarInset+8,14),Size=UDim2.new(0,d.SidebarWidth-d.SidebarInset*2-8,0,d.BrandHeight-14),ZIndex=6},s)
local I=i.Brand~=""
local J=e(ac(H,{Name="Title",Text=i.Title~=""and i.Title or"FishyUI",TextSize=16,AnchorPoint=Vector2.new(0,.5),Position=UDim2.new(0,0,.5,I and-8 or 0),Size=UDim2.new(1,0,0,20),ZIndex=6}),{TextColor3="TextPrimary"})
if I then
e(ac(H,{Name="Brand",Text=i.Brand,FontFace=ag,TextSize=11,AnchorPoint=Vector2.new(0,.5),Position=UDim2.new(0,0,.5,10),Size=UDim2.new(1,0,0,14),ZIndex=6}),{TextColor3="TextMuted"})end
local K=d.BrandHeight+12
local L=a("ScrollingFrame",{Name="Sidebar",BackgroundTransparency=1,BorderSizePixel=0,Position=UDim2.fromOffset(d.SidebarInset,K),Size=UDim2.new(0,d.SidebarWidth-d.SidebarInset*2,1,-(K+d.FooterHeight+6)),CanvasSize=UDim2.new(),ScrollBarThickness=0,ScrollingDirection=Enum.ScrollingDirection.Y,ZIndex=5},s)
local M=e(a("Frame",{Name="SidePlate",Position=UDim2.fromOffset(8,8),Size=UDim2.new(0,d.SidebarWidth-12,1,-16),BorderSizePixel=0,ZIndex=1},s),{BackgroundColor3=cm"Sidebar",BackgroundTransparency=function()
return b.Painted.Sidebar and.2 or 1-c.CardFill*.84 end})
ab.Corner(M,10,"CardCorner",12)
e(a("UIGradient",{},M),aK("Sidebar",90))
local N=a("Frame",{Name="Content",BackgroundTransparency=1,Position=UDim2.fromOffset(d.SidebarWidth,0),Size=UDim2.new(1,-d.SidebarWidth,1,-d.FooterHeight),ClipsDescendants=true,ZIndex=5},s)
local O=a("Frame",{Name="DragLayer",BackgroundTransparency=1,Size=UDim2.fromScale(1,1),ZIndex=100},q)
l.Sidebar,l.Content,l.DragLayer=L,N,O
local P=e(ac(s,{Name="Footer",Text=i.Footer,FontFace=ag,TextSize=11,AnchorPoint=Vector2.new(0,1),Visible=not n,ZIndex=15}),{TextColor3="TextMuted"})
local function Q()
if n then
return end
local R=d.SidebarWidth-d.SidebarInset*2-12
local S=am(P.Text,11,Enum.Font.GothamMedium)<=R
P.TextXAlignment=S and Enum.TextXAlignment.Left or Enum.TextXAlignment.Center
P.Position=S and UDim2.new(0,d.SidebarInset+8,1,-14)or UDim2.new(0,d.SidebarWidth,1,0)
P.Size=S and UDim2.fromOffset(R,18)or UDim2.new(1,-d.SidebarWidth-30,0,d.FooterHeight)
N.Size=UDim2.new(1,-d.SidebarWidth,1,S and-8 or-d.FooterHeight)end
Q()
local R=a("TextButton",{Name="ResizeGrip",Text="",AutoButtonColor=false,BackgroundTransparency=1,AnchorPoint=Vector2.new(1,1),Position=UDim2.new(1,-5,1,-5),Size=UDim2.fromOffset(d.ResizeGrip,d.ResizeGrip),Visible=not n,ZIndex=25},s)
local S={}
for T,U in ipairs{{center=Vector2.new(9.5,9.5),size=Vector2.new(9,1.5),rotation=45},{center=Vector2.new(10.75,13),size=Vector2.new(5,1.5),rotation=0},{center=Vector2.new(13,10.75),size=Vector2.new(1.5,5),rotation=0}}do
table.insert(S,e(a("Frame",{AnchorPoint=Vector2.new(.5,.5),Position=UDim2.fromOffset(U.center.X,U.center.Y),Size=UDim2.fromOffset(U.size.X,U.size.Y),Rotation=U.rotation,BackgroundTransparency=.35,BorderSizePixel=0,ZIndex=26},R),{BackgroundColor3="Glyph"}))end
local T
local function U(V)
for W,X in ipairs(S)do
h(X,g.Hover,{BackgroundColor3=V and c.Accent or c.Glyph,BackgroundTransparency=V and 0 or.35})end end
R.MouseEnter:Connect(function()
U(true)end)
R.MouseLeave:Connect(function()
if not T then
U(false)end end)
R.InputBegan:Connect(function(V)
if not aw(V)or l.Customizing then
return end
T=true
U(true)
local W,X,Y,Z=V.Position,q.Position,q.Size.X.Offset,q.Size.Y.Offset
aC(V,function(_)
local c8=r.Scale
local c9=aB()
local da=_-W
local db=math.clamp(Y+da.X/c8,d.MinWindow.X,math.max(d.MinWindow.X,c9.X*d.ViewportFill/c8))
local dc=math.clamp(Z+da.Y/c8,d.MinWindow.Y,math.max(d.MinWindow.Y,c9.Y*d.ViewportFill/c8))
q.Size=UDim2.fromOffset(db,dc)
q.Position=l.KeepInReach(UDim2.new(X.X.Scale,X.X.Offset+(db-Y)*c8/2,X.Y.Scale,X.Y.Offset+(dc-Z)*c8/2),c8)end,function()
T=false
U(false)end)end)
local function V(W)
local X,Y=aB(),q.Size
return(d.HeaderReserve+d.Grip-Y.X.Offset)*W,X.X-(d.SidebarInset+8+d.Grip)*W,n and 6 or math.clamp(X.Y-Y.Y.Offset*W,0,ci()),X.Y-(H.Position.Y.Offset+30)*W end
local function W(X,Y)
local Z=aB()
return X.X.Scale*Z.X+X.X.Offset-q.Size.X.Offset*Y/2,X.Y.Scale*Z.Y+X.Y.Offset-q.Size.Y.Offset*Y/2 end
function l.KeepInReach(X,Y)
local Z,_=W(X,Y)
local c8,c9,da,db=V(Y)
return X+UDim2.fromOffset(math.max(c8,math.min(Z,c9))-Z,math.max(da,math.min(_,db))-_)end
local X
local function Y(Z)
local _=W(q.Position,r.Scale)
local c8,c9=V(r.Scale)
if _<c8-12 or _>c9+12 then
if k.ActiveTab then
return l.EnterPill(_<c8 and"Left"or"Right",Z)end
q.Position=l.KeepInReach(q.Position,r.Scale)end
X,l.RestAt=q.Position,q.Position end
function l:BindDrag(Z)
Z.InputBegan:Connect(function(_)
if not aw(_)or l.Customizing then
return end
if l.Shape=="up"then
return l.PullSheet(_)end
if l.GoingHome then
l.GoingHome:Cancel()end
local c8,c9=_.Position,q.Position
local da,db=W(c9,r.Scale)
local dc,dd,de,df=V(r.Scale)
de,df=math.min(de,db)-db,math.max(df,db)-db
local dg=false
aC(_,function(dh)
local di=dh-c8
dg=dg or di.Magnitude>2
q.Position=c9+UDim2.fromOffset(di.X,math.clamp(di.Y,de,df))end,function()
if dg then
Y(c9)end end)end)end
H.Active=true
l:BindDrag(H)
local Z,_=1,nil
function l.PullSheet(c8)
local c9,da=c8.Position.Y,q.Position
local db=0
aC(c8,function(dc)
db=math.max(0,dc.Y-c9)
q.Position=da+UDim2.fromOffset(0,db)end,function()
if db>90 then
l.AfterPour=function()
q.Position=da end
f:Toggle(false)elseif db>0 then
h(q,g.Drop,{Position=da})end end)end
function l.Arrange()
if not n then
return end
local c8=aB()
local c9=c8.Y>c8.X
local da=c9 and"up"or"side"
if c9 then
Z=math.clamp((c8.X-12)/322,1,1.25)
local db=math.min(c8.Y*.72,640)
q.Size=UDim2.fromOffset(math.floor((c8.X-12)/Z),math.floor(db/Z))
q.Position=UDim2.new(.5,0,1,-math.floor(db/2)-4)else
Z=math.clamp((c8.X-16)/636,1,1.25)
local db,dc=math.min(c8.X-16,820),c8.Y-12
q.Size=UDim2.fromOffset(math.floor(db/Z),math.floor(dc/Z))
q.Position=X and l.KeepInReach(X,l:FitScale())or UDim2.fromScale(.5,.5)end
l.RestAt=q.Position
r.Scale=l:FitScale()
l.Shape=da
H.Visible=not c9
local db=0
if c9 then
local dc=60
L.Position,L.Size=UDim2.new(0,10,1,-dc-4),UDim2.new(1,-20,0,dc-4)
L.ScrollingDirection=Enum.ScrollingDirection.X
M.Position,M.Size=UDim2.new(0,6,1,-dc-6),UDim2.new(1,-12,0,dc)
N.Position,N.Size=UDim2.fromOffset(0,8),UDim2.new(1,0,1,-dc-18)
if not _ then
_=e(a("Frame",{Name="Grabber",AnchorPoint=Vector2.new(.5,0),Position=UDim2.new(.5,0,0,6),Size=UDim2.fromOffset(34,4),BackgroundTransparency=.5,BorderSizePixel=0,ZIndex=22},s),{BackgroundColor3="Rim"})
aa(_,2)end else
local dc=a6.TopbarInset
local dd,de=(c8.X-q.Size.X.Offset*Z)/2,6
local df=if dc.Min.X>dd+20 then math.max(0,(dc.Max.Y-de)/Z-8)else 0
local dg=d.BrandHeight+2+df
H.Position=UDim2.fromOffset(d.SidebarInset+8,10+df)
L.Position,L.Size=UDim2.fromOffset(d.SidebarInset,dg),UDim2.new(0,d.SidebarWidth-d.SidebarInset*2,1,-dg-14)
L.ScrollingDirection=Enum.ScrollingDirection.Y
M.Position,M.Size=UDim2.fromOffset(8,8),UDim2.new(0,d.SidebarWidth-12,1,-16)
N.Position,N.Size=UDim2.fromOffset(d.SidebarWidth,0),UDim2.new(1,-d.SidebarWidth,1,0)
db=math.max(0,math.ceil((dc.Min.X-dd)/Z)-d.SidebarWidth-d.PagePadding)end
l.TitleIndent=db
if _ then
_.Visible=c9 end
for dc,dd in ipairs{l.MinimizeButton,l.CustomizeButton}do
dd.Position=UDim2.new(1,dd.Position.X.Offset,0,c9 and 14 or 6)end
l.HeaderKey.Position=UDim2.new(1,-10,0,c9 and 17 or 9)
if l.ArrangeTabs then
l.ArrangeTabs()end end
local c8=e(a("Frame",{Name="HeaderKey",AnchorPoint=Vector2.new(1,0),Position=UDim2.new(1,n and-10 or-14,0,14),Size=UDim2.fromOffset(d.HeaderButtons*d.HeaderButton-(n and 4 or 0),30),BackgroundTransparency=.88,BorderSizePixel=0,ZIndex=19},s),{BackgroundColor3="LensTint"})
aa(c8,10)
e(a("UIStroke",{Transparency=.7},c8),{Color="Rim"})
e(a("Frame",{Name="Split",Position=UDim2.new(.5,0,0,8),Size=UDim2.new(0,1,1,-16),BackgroundTransparency=.8,BorderSizePixel=0,ZIndex=20},c8),{BackgroundColor3="Rim"})
l.HeaderKey=c8
local c9=co(s,"Minimize",n and-8 or-14)
local da=e(a("Frame",{Name="Bar",AnchorPoint=Vector2.new(.5,.5),Position=UDim2.fromScale(.5,.5),Size=UDim2.fromOffset(11,2),BorderSizePixel=0,ZIndex=21},c9),{BackgroundColor3="TextPrimary"})
aa(da,1)
c9.MouseEnter:Connect(function()
h(da,g.Hover,{Size=UDim2.fromOffset(13,2)})end)
c9.MouseLeave:Connect(function()
h(da,g.Leave,{Size=UDim2.fromOffset(11,2)})end)
c9.MouseButton1Click:Connect(function()
f:Toggle(false)end)
local db=co(s,"Customize",(n and-8 or-14)-d.HeaderButton)
c6(db,21)
db.MouseButton1Click:Connect(function()
f:OpenCustomize()end)
l.MinimizeButton,l.CustomizeButton=c9,db
function l:OnThemeChanged()end
setmetatable(self,{__index=function(dc,dd)
if dd~="KeybindFrame"or dc.Unloaded then
return nil end
dc.KeybindFrame=cx(p)
return rawget(dc,"KeybindFrame")end})
function l:FitScale()
if n then
return Z*f.DPIScale end
local dc=aB()
local dd=q.Size
local de=math.min(1,dc.X*d.ViewportFill/dd.X.Offset,dc.Y*d.ViewportFill/dd.Y.Offset)
return math.max(.4,de)*f.DPIScale end
function k:_rescale()
l.Arrange()
if l.Customizing then
return l.Customizing.Place(true)end
r.Scale=l:FitScale()
if not n then
q.Position=l.KeepInReach(q.Position,r.Scale)end end
af.Start()
cz(l)
cA(l)
l.Pods={}
l.OpenAttachments=function()end
l.PinControl=function()end
cy(l)
l.OpenCursors=function()end
a9,ba=nil,nil
bR(p)
l.Arrange()
local function dc()
a9,ba=nil,nil
k:_rescale()end
local dd=a7.CurrentCamera
if dd then
f:GiveSignal(dd:GetPropertyChangedSignal"ViewportSize":Connect(function()
dc()
if l.OnViewportChanged then
l.OnViewportChanged()end end))end
f:GiveSignal(p:GetPropertyChangedSignal"AbsoluteSize":Connect(dc))
if n then
f:GiveSignal(a6:GetPropertyChangedSignal"TopbarInset":Connect(dc))end
f:GiveSignal(ao.InputBegan:Connect(function(de)
if not f.PlayerActed and q.Visible and aw(de)then
local df,dg,dh=de.Position,q.AbsolutePosition,q.AbsoluteSize
f.PlayerActed=df.X>=dg.X and df.Y>=dg.Y and df.X<=dg.X+dh.X and df.Y<=dg.Y+dh.Y end
if ao:GetFocusedTextBox()then
return end
local df=cS(f.ToggleKeybind)
if df and de.KeyCode==df and not l.Listening then
f:Toggle()end end))
function k:SetCornerRadius(de)
f.CornerRadius=de
t.Corner.CornerRadius=UDim.new(0,de)
t.Specular.Size=UDim2.new(1,-de*4,0,1)
t.Edge.SliceScale=math.max(de,1)/d.SliceBaseRadius
v.CornerRadius=UDim.new(0,de)
if l.Customizing then
l.Customizing.Corner(de)end end
function k:SetFooter(de)
P.Text=de
Q()end
function k:SetTitle(de)
J.Text=de
l.RetitlePill(de)end
function k:SetAlwaysOnTop(de)
k.AlwaysOnTop=de
p.DisplayOrder=de and 1000 or 100 end
k._W=l
k.Holder=q
k.Main=s
function k:ShowSetup(de)
if de then
de()else
f:Toggle(true)end end
if i.AutoShow then
f:Toggle(true)end
return k end
cz=function(i)
local j,k,l,m,n=i.Window,i.Sidebar,i.Content,i.DragLayer,i.Scale
local o=d.SidebarWidth-d.SidebarInset*2
local p
local q=a("Frame",{Name="Indicator",BackgroundTransparency=1,Size=UDim2.new(1,0,0,d.TabHeight),Visible=false,ZIndex=6},k)
local r=aV(q,11,6,true)
bA(r,7,28,28).Position=UDim2.new(0,d.RailX,.5,0)
local s=b.Grain(r,7,78,30,424,av(0,1,.3,.9,1,.3),{ImageColor3="Accent",ImageTransparency=function()
return b.Faint(.25)end})
if s then
s.AnchorPoint=Vector2.new(1,.5)
s.Position=UDim2.new(1,i.Phone and-6 or-30,.5,0)end
local t=a3(q,r,bs.TabLens)
t:SetTarget(function()
local u=j.ActiveTab
if not u then
return 0 end
if p and p.tab==u then
return u.SlotY end
return u.Entry.Position.Y.Offset end)
local u,v,w
local function x()
if w then
return end
local y=a("Frame",{Name="DropSlot",BackgroundTransparency=1,Size=UDim2.new(1,0,0,d.TabHeight),ZIndex=5},k)
u=e(a("Frame",{AnchorPoint=Vector2.new(.5,.5),Position=UDim2.fromScale(.5,.5),Size=UDim2.fromScale(1,1),BackgroundTransparency=1,BorderSizePixel=0,ZIndex=5},y),{BackgroundColor3="LensTint"})
aa(u,d.TabRadius)
v=e(a("UIStroke",{Transparency=1},u),{Color="Rim"})
w=a3(y,u,bs.Slot)
w:SetTarget(function()
return p and p.tab.SlotY or 0 end)end
local function y(z)
if not z.Open or#z.Sections==0 then
return 0 end
return d.DrawerPadTop+#z.Sections*d.SubHeight+d.DrawerPadBottom end
local function z(A)
return d.DrawerPadTop+(A-1)*d.SubHeight+(d.SubHeight-d.BeadHeight)/2 end
local A=nil
local B
local function C(D)
local E=i.Holder.Size.X.Offset+k.Size.X.Offset
local F=#j.Tabs
local G=F<=5 and E/math.max(1,F)or math.max(58,E/5.35)
for H,I in ipairs(j.Tabs)do
I.SlotY,I.RestY=0,nil
I.Entry.AnchorPoint=Vector2.zero
I.Entry.Position,I.Entry.Size=UDim2.fromOffset(math.floor((H-1)*G),0),UDim2.new(0,math.floor(G),1,0)end
k.CanvasSize=UDim2.fromOffset(math.floor(F*G),0)
A=nil
local H=table.find(j.Tabs,j.ActiveTab)
if not H then
return end
if not B then
B=bA(k,5,44,27)end
B.Visible=true
local I={Position=UDim2.fromOffset(math.floor((H-.5)*G),18)}
local J={CanvasPosition=Vector2.new(math.clamp((H-.5)*G-E/2,0,math.max(0,F*G-E))*n.Scale,0)}
if D then
h(B,g.Settle,I)
h(k,g.Settle,J)else
B.Position,k.CanvasPosition=I.Position,J.CanvasPosition end end
local function D(E,F,G,H)
if i.Shape=="up"then
return C(E)end
local I=0
for J,K in ipairs(F or j.Tabs)do
K.SlotY=I
if K==G then
I+=d.TabHeight+d.TabGap else
local L=y(K)
local M=K.EntryTween
if M and M.PlaybackState==Enum.PlaybackState.Completed then
M=nil end
if M or K.RestY~=I or K.RestDrawer~=L then
K.RestY,K.RestDrawer=I,L
local N={Position=UDim2.new(.5,0,0,I),Size=UDim2.new(1,0,0,d.TabHeight+L)}
local O={Size=UDim2.new(1,0,0,L)}
if M then
M:Cancel()end
K.EntryTween=nil
if E then
if K.Entry.Size==N.Size and K.Drawer.Size==O.Size then
N.Size=nil else
h(K.Drawer,H or g.Reflow,O)end
K.EntryTween=h(K.Entry,H or g.Reflow,N)else
K.Entry.Position,K.Entry.Size=N.Position,N.Size
K.Drawer.Size=O.Size end end
I+=d.TabHeight+L+d.TabGap end end
local J=math.max(0,I-d.TabGap)
if J~=A then
A=J
k.CanvasSize=UDim2.fromOffset(0,J)end
if E then
t:Wake(.7)else
t:Snap()end end
local function E(F,G)
local H=F==j.ActiveTab
local function I(J,K,L)
if not G or J[K]~=L then
h(J,g.Hover,{[K]=L})end end
I(F.Label,"TextColor3",H and c.TextPrimary or c.TextSecondary)
I(F.Mark,F.MarkColor,H and at()or c.Glyph)
for J,K in ipairs(F.ChevronParts)do
I(K,F.ChevronColor,H and c.TextSecondary or c.TextMuted)end
I(F.Hover,"BackgroundTransparency",1)end
local function F()
for G,H in ipairs(j.Tabs)do
E(H)end end
local function G(H)
H.EffectToken+=1
local I=H.EffectToken
H.Fold(true)
H.BuildDrawer()
for J,K in ipairs(H.Sections)do
local L=K.Label
L.TextTransparency=1
L.Position=UDim2.fromOffset(d.SubLabelX+8,0)
task.delay(.06+J*.035,function()
if H.EffectToken~=I then
return end
h(L,g.FadeIn,{TextTransparency=0,Position=UDim2.fromOffset(d.SubLabelX,0)})end)end
H.BeadBody.BackgroundTransparency=1
task.delay(.14,function()
if H.EffectToken~=I then
return end
h(H.BeadBody,g.FadeIn,{BackgroundTransparency=bg()})end)end
local function H(I)
I.EffectToken+=1
I.Fold(false)
if not I.Bead then
return end
h(I.BeadBody,g.FadeOut,{BackgroundTransparency=1})
for J,K in ipairs(I.Sections)do
h(K.Label,g.FadeOut,{TextTransparency=1,Position=UDim2.fromOffset(d.SubLabelX,0)})end end
local I={}
local function J(K,L,M)
if I.old then
I.old.Page.Position=UDim2.new()
I.old.Page.Visible=false end
if I.new then
I:Rest()end
I.old,I.new,I.way,I.flat=K,L,M,i.Shape=="up"
I.value,I.velocity,I.lag,I.lagSpeed=1,0,1,0
local N=M>0 and K or L
local O=i.Holder.Size.Y.Offset+l.Size.Y.Offset
I.length=if I.flat then i.Holder.Size.X.Offset else math.min(O,N and N.Tall or O)
I:Render()
ad.Wake(I)end
function I:Step(K)
self.velocity+=(-210*self.value-26.7*self.velocity)*K
self.value+=self.velocity*K
self.lagSpeed+=(-120*self.lag-18.6*self.lagSpeed)*K
self.lag+=self.lagSpeed*K
if math.abs(self.value)+math.abs(self.lag)>.004 or math.abs(self.velocity)+math.abs(self.lagSpeed)>.04 then
return true end
self.value,self.lag=0,0
return false end
function I:Place(K,L,M,N)
K.Page.Position=self.flat and UDim2.fromOffset(L,0)or UDim2.fromOffset(0,L)
if self.flat or i.Phone or not K.Left then
return end
K.Left.Position,K.Right.Position=UDim2.fromOffset(0,M),UDim2.new(.5,d.ColumnGap/2,0,N)end
function I:Rest()
self:Place(self.new,0,0,0)end
function I:Render()
local K,L=math.floor(self.value*self.length+.5),self.way*self.lag
self:Place(self.new,self.way*K,math.floor(L*26+.5),math.floor(L*80+.5))
if not self.old then
return end
if self.value>.003 then
self.old.Page.Position=self.flat and UDim2.fromOffset(self.way*(K-self.length),0)or UDim2.fromOffset(0,self.way*(K-self.length))else
self.old.Page.Visible,self.old.Page.Position=false,UDim2.new()
self.old=nil end end
local function K(L,M,N)
local O=L.ActiveSection
if O==M then
return end
L.ActiveSection=M
if not L.Bead then
return end
if O then
h(O.Label,g.Hover,{TextColor3=c.TextMuted})end
L.Bead:SetTarget(z(M.Index))
if N then
M.Label.TextColor3=c.TextPrimary
L.Bead:Snap()else
h(M.Label,g.Hover,{TextColor3=c.TextPrimary})end end
local function L(M)
return Vector2.new(k.Position.X.Offset,k.Position.Y.Offset+M-k.CanvasPosition.Y)end
local M={entry=nil,x=0,y=0,vx=0,vy=0,tx=0,ty=0,rotation=0,homing=nil,onLanded=nil}
function M:Step(N)
if self.homing then
local O=self.homing()
self.tx,self.ty=O.X,O.Y end
local O=self.homing and 240 or 700
local P=2*math.sqrt(O)*(self.homing and.6 or.85)
self.vx+=(O*(self.tx-self.x)-P*self.vx)*N
self.vy+=(O*(self.ty-self.y)-P*self.vy)*N
self.x+=self.vx*N
self.y+=self.vy*N
local Q=math.clamp(self.vx*.01,-7,7)
self.rotation+=(Q-self.rotation)*math.min(1,N*14)
local R=math.abs(self.tx-self.x)<.3 and math.abs(self.ty-self.y)<.3 and math.abs(self.vx)<3 and math.abs(self.vy)<3 and math.abs(self.rotation)<.1
if not R then
return true end
if self.homing then
self.homing=nil
local S=self.onLanded
self.onLanded=nil
if S then
S()end end
return false end
function M:Render()
if self.entry then
self.entry.Position=UDim2.fromOffset(self.x+o/2,self.y)
self.entry.Rotation=self.rotation end
t:Wake(.1)
w:Wake(.1)end
local function N(O)
if O then
w:Snap()
h(u,g.FadeIn,{BackgroundTransparency=.94})
h(v,g.FadeIn,{Transparency=.55})else
h(u,g.FadeOut,{BackgroundTransparency=1})
h(v,g.FadeOut,{Transparency=1})end end
local function O(P,Q)
local R=0
for S,T in ipairs(Q)do
local U=d.TabHeight+y(T)
if P<R+U/2 then
return S end
R+=U+d.TabGap end
return#Q+1 end
local function P(Q)
if p then
return end
i:ClosePopup()
local R=Q.Open
if R then
Q.Open=false
Q.EffectToken+=1
Q.Fold(false)end
if Q.Bead then
Q.BeadBody.BackgroundTransparency=1
for S,T in ipairs(Q.Sections)do
T.Label.TextTransparency=1 end end
x()
Q.RestY=nil
Q.Drawer.Size=UDim2.new(1,0,0,0)
if Q.EntryTween then
Q.EntryTween:Cancel()
Q.EntryTween=nil end
local S=L(Q.Entry.Position.Y.Offset)
p={tab=Q,wasOpen=R,start=S,order=table.clone(j.Tabs)}
p.slot=table.find(p.order,Q)
Q.Entry.Parent=m
Q.Entry.Size=UDim2.fromOffset(o,d.TabHeight)
Q.Entry.Position=UDim2.fromOffset(S.X+o/2,S.Y)
Q.EntryScale=Q.EntryScale or a("UIScale",{Scale=1},Q.Entry)
Q.LiftShadow=Q.LiftShadow or a0(Q.Entry,14,1,8)
h(Q.EntryScale,g.Pop,{Scale=d.LiftScale})
h(Q.LiftShadow,g.Pop,{ImageTransparency=.35})
Q.LiftRim=Q.LiftRim or e(a("UIStroke",{ApplyStrokeMode=Enum.ApplyStrokeMode.Border,Transparency=1},Q.Button),{Color="Rim"})
h(Q.LiftRim,g.Pop,{Transparency=.35})
h(Q.Label,g.Hover,{TextColor3=c.TextPrimary})
h(Q.Mark,g.Hover,{[Q.MarkColor]=c.Accent})
Q.Button.BackgroundColor3=aT(.3)
h(Q.Button,g.Press,{BackgroundTransparency=.04})
t:SetPressed(false)
k.ScrollingEnabled=false
if j.ActiveTab~=Q then
N(true)end
M.entry,M.homing,M.onLanded=Q.Entry,nil,nil
M.x,M.y,M.tx,M.ty=S.X,S.Y,S.X,S.Y
M.vx,M.vy,M.rotation=0,0,0
ad.Wake(M)
D(true,p.order,Q,g.DragReflow)end
local function Q(R,S)
local T=p
if not T or T.releasing then
return end
local U=T.tab
local V,W=T.start.X+R,T.start.Y+S
local X=cQ(j.Tabs,U)
local Y=W-k.Position.Y.Offset+k.CanvasPosition.Y+d.TabHeight/2
local Z=O(Y,X)
if Z~=T.slot then
T.slot=Z
table.insert(X,Z,U)
T.order=X
D(true,T.order,U,g.DragReflow)
h(U.EntryScale,g.Press,{Scale=d.LiftScale+.025})
task.delay(g.Press.Time,function()
if p==T and not T.releasing then
h(U.EntryScale,g.Pop,{Scale=d.LiftScale})end end)end
local _=L(U.SlotY)
local c8=math.clamp(1-(Vector2.new(V,W)-_).Magnitude/d.MagnetRange,0,1)
c8*=c8
M.tx,M.ty=V+(_.X-V)*c8,W+(_.Y-W)*c8
ad.Wake(M)end
local function R(S)
local T=p
if not T then
return end
local U=T.tab
local function V()
if p~=T then
return end
p=nil
M.entry,M.homing,M.onLanded=nil,nil,nil
local W=false
for X,Y in ipairs(T.order)do
if j.Tabs[X]~=Y then
W=true
break end end
j.Tabs=T.order
U.Entry.Parent=k
U.Entry.Rotation=0
U.Entry.Size=UDim2.new(1,0,0,d.TabHeight)
U.Entry.Position=UDim2.new(.5,0,0,U.SlotY)
h(U.EntryScale,g.Drop,{Scale=1})
h(U.LiftShadow,g.Settle,{ImageTransparency=1})
h(U.Button,g.Settle,{BackgroundTransparency=1}).Completed:Connect(function()
if not(p and p.tab==U)then
U.Button.BackgroundColor3=c.LensTint end end)
h(U.LiftRim,g.Settle,{Transparency=1})
N(false)
k.ScrollingEnabled=true
if T.wasOpen and j.ActiveTab==U and#U.Sections>0 then
U.Open=true
G(U)end
D(true)
F()
if W and j.OnTabOrderChanged then
task.spawn(j.OnTabOrderChanged,j:GetTabOrder())end end
if S then
V()
return end
if T.releasing then
return end
T.releasing=true
h(U.EntryScale,g.Settle,{Scale=1.02})
M.homing=function()
return L(U.SlotY)end
M.onLanded=V
ad.Wake(M)end
i.EndTabDrag=function()
R(true)end
function j:AddTab(S,T,U)
if typeof(S)=="table"then
T,U,S=S.Icon,S.Description,S.Name end
local V=bZ(i)
local W=setmetatable({Name=S,Description=U,Sections={},Open=false,EffectToken=0,SlotY=0,CardOrder=0},V.Meta)
W.Host=V
local function X()
return j.ActiveTab==W end
local Y=a("Frame",{Name="Tab_"..S,AnchorPoint=Vector2.new(.5,0),BackgroundTransparency=1,Size=UDim2.new(1,0,0,d.TabHeight),ZIndex=10},k)
local Z=e(a("TextButton",{Name="Button",Text="",AutoButtonColor=false,BackgroundTransparency=1,BorderSizePixel=0,Size=UDim2.new(1,0,0,d.TabHeight),ZIndex=10},Y),{BackgroundColor3="LensTint"})
aa(Z,d.TabRadius)
local _=Z
local function c8()
return X()and at()or c.Glyph end
local c9,da=ck(T),nil
if not c9 then
da=a4(T,S)
c9=da and aD()end
if c9 then
W.IconImage=e(a("ImageLabel",{Name="Icon",AnchorPoint=Vector2.new(.5,.5),Position=UDim2.new(0,d.RailX,.5,0),Size=UDim2.fromOffset(d.IconSize+2,d.IconSize+2),BackgroundTransparency=1,Image=c9,ImageRectOffset=da or Vector2.zero,ImageRectSize=da and Vector2.new(aq,aq)or Vector2.zero,ScaleType=Enum.ScaleType.Fit,ZIndex=11},Z),{ImageColor3=c8})
W.Mark,W.MarkColor=W.IconImage,"ImageColor3"else
local db=a("Frame",{Name="Icon",AnchorPoint=Vector2.new(.5,.5),Position=UDim2.new(0,d.RailX,.5,0),Size=UDim2.fromOffset(7,7),BackgroundTransparency=1,ZIndex=11},Z)
aa(db,3)
W.Mark,W.MarkColor=e(a("UIStroke",{Thickness=1.5,Transparency=.1},db),{Color=c8}),"Color"end
W.Label=e(ac(Z,{Name="Label",Text=S,TextSize=14,Position=UDim2.fromOffset(d.IconX+d.IconSize+12,0),Size=UDim2.new(1,-(d.IconX+d.IconSize+12+28),1,0),ZIndex=11}),{TextColor3=function()
return X()and c.TextPrimary or c.TextSecondary end})
W.Fold,W.Chevron,W.ChevronParts,W.ChevronColor=bY(Z,11,function()
return X()and c.TextSecondary or c.TextMuted end)
W.Chevron.Visible=false
local db=a("Frame",{Name="Drawer",BackgroundTransparency=1,ClipsDescendants=true,Position=UDim2.fromOffset(0,d.TabHeight),Size=UDim2.new(1,0,0,0),ZIndex=10},Y)
W.Entry,W.Button,W.Hover,W.Drawer=Y,Z,_,db
local dc,dd,de,df
local dg=0
if i.Phone then
U=nil end
V:Mount(function()
dc=a("Frame",{Name="Page_"..S,BackgroundTransparency=1,Size=UDim2.fromScale(1,1),Visible=j.ActiveTab==W,ZIndex=5})
local dh=a("Frame",{Name="Header",BackgroundTransparency=1,Active=true,Size=UDim2.new(1,0,0,d.PageHeaderHeight),ZIndex=5},dc)
i:BindDrag(dh)
W.PageTitle=e(ac(dh,{Name="Title",Text=S,TextSize=20,Position=UDim2.fromOffset(d.PagePadding+4,U and 12 or 0),Size=UDim2.new(1,-(d.PagePadding+d.HeaderReserve),0,U and 24 or d.PageHeaderHeight),ZIndex=6}),{TextColor3="TextPrimary"})
if i.Phone then
i.PlaceTitle(W)end
if U then
e(ac(dh,{Text=U,FontFace=ag,TextSize=12,Position=UDim2.fromOffset(d.PagePadding+4,36),Size=UDim2.new(1,-(d.PagePadding+d.HeaderReserve),0,16),ZIndex=6}),{TextColor3="TextMuted"})end
dd=a("ScrollingFrame",{Name="Scroller",BackgroundTransparency=1,BorderSizePixel=0,Position=UDim2.fromOffset(0,d.PageHeaderHeight),Size=UDim2.new(1,0,1,-d.PageHeaderHeight),CanvasSize=UDim2.new(),AutomaticCanvasSize=Enum.AutomaticSize.Y,ScrollBarThickness=3,ScrollBarImageTransparency=.5,ScrollingDirection=Enum.ScrollingDirection.Y,ZIndex=5},dc)
e(dd,{ScrollBarImageColor3="Accent"})
a("UIPadding",{PaddingTop=UDim.new(0,2),PaddingBottom=UDim.new(0,d.PagePadding),PaddingLeft=UDim.new(0,d.PagePadding),PaddingRight=UDim.new(0,d.PagePadding)},dd)
a("UIListLayout",{Padding=UDim.new(0,d.ColumnGap),SortOrder=Enum.SortOrder.LayoutOrder},dd)
local di=a("Frame",{Name="Columns",BackgroundTransparency=1,Size=UDim2.new(1,0,0,0),AutomaticSize=Enum.AutomaticSize.Y,LayoutOrder=2},dd)
local function dj(dk)
local dl=a("Frame",{Name=dk,BackgroundTransparency=1,Position=UDim2.new(dk=="Left"and 0 or.5,dk=="Left"and 0 or d.ColumnGap/2,0,0),Size=UDim2.new(.5,-d.ColumnGap/2,0,0),AutomaticSize=Enum.AutomaticSize.Y},di)
a("UIListLayout",{Padding=UDim.new(0,d.ColumnGap),SortOrder=Enum.SortOrder.LayoutOrder},dl)
return dl end
de,df=dj"Left",dj"Right"
W.Columns,W.Left,W.Right=di,de,df
if i.Phone then
i.ArrangeColumns(W)end
W.Page,W.Scroller=dc,dd
dd:GetPropertyChangedSignal"CanvasPosition":Connect(function()
if os.clock()<dg or#W.Sections==0 then
return end
local dk,dl=dd.AbsolutePosition.Y,n.Scale
local dm=W.Sections[1]
local dn=dm.Box.Card.AbsolutePosition.Y
for dp,dq in ipairs(W.Sections)do
local dr=if dq==W.Sections[1]then dn else dq.Box.Card.AbsolutePosition.Y
if(dr-dk)/dl<=48 and dr>=dn then
dm,dn=dq,dr end end
K(W,dm,false)end)end)
V.Attach=function()
dc.Parent=l end
local function dh(di)
local dj=(di.Box.Card.AbsolutePosition.Y-dd.AbsolutePosition.Y)/n.Scale+dd.CanvasPosition.Y-2
local dk=math.max(0,dd.AbsoluteCanvasSize.Y/n.Scale-dd.AbsoluteSize.Y/n.Scale)
dg=os.clock()+g.Scroll.Time+.05
h(dd,g.Scroll,{CanvasPosition=Vector2.new(0,math.clamp(dj,0,dk))})end
function W:Show()
if p then
return end
i:ClosePopup()
i:HideTooltip()
if j.ActiveTab==W then
if#W.Sections>0 and not i.Phone then
W.Open=not W.Open
if W.Open then
G(W)else
H(W)end
D(true)end
return end
local di=j.ActiveTab
aj.Release()
if di and di.Host.Built then
di.Tall=d.PageHeaderHeight+di.Scroller.AbsoluteCanvasSize.Y/n.Scale+10 end
V.Scope.hidden=false
V:Build()
cO(V.Scope)
V:CatchUp()
j.ActiveTab=W
ae"Tab"
for dj,dk in ipairs(j.Tabs)do
if dk~=W and dk.Open then
dk.Open=false
H(dk)end end
if di then
di.Host.Scope.hidden=true end
dc.Visible=true
J(di and di.Host.Built and di or nil,W,di and table.find(j.Tabs,W)<table.find(j.Tabs,di)and-1 or 1)
if#W.Sections>0 and not i.Phone then
W.Open=true
G(W)end
D(true)
if di then
E(di)end
E(W)end
Z.MouseEnter:Connect(function()
if j.ActiveTab~=W and not p then
h(_,g.Hover,{BackgroundTransparency=.94})
h(W.Label,g.Hover,{TextColor3=c.TextPrimary})end end)
Z.MouseLeave:Connect(function()
if p and p.tab==W then
return end
h(_,g.Leave,{BackgroundTransparency=1})
if j.ActiveTab~=W then
h(W.Label,g.Leave,{TextColor3=c.TextSecondary})end
t:SetPressed(false)end)
Z.MouseButton1Down:Connect(function()
if j.ActiveTab==W and not p then
t:SetPressed(true)end
V:Build()end)
Z.MouseButton1Up:Connect(function()
t:SetPressed(false)end)
Z.MouseButton1Click:Connect(function()
if W.SuppressClick then
W.SuppressClick=false
return end
W:Show()end)
Z.InputBegan:Connect(function(di)
if not aw(di)or p or i.Shape=="up"then
return end
W.SuppressClick=false
local dj=di.Position
local dk,dl,dm=false,false,false
local dn=task.delay(d.DragHold,function()
dl=true
if p or f.Unloaded then
return end
W.EntryScale=W.EntryScale or a("UIScale",{Scale=1},W.Entry)
h(W.EntryScale,g.Hover,{Scale=1.03})end)
aC(di,function(dp)
if dm then
return end
local dq=dp-dj
if not dk then
if dq.Magnitude<d.DragSlop or p then
return end
if not dl then
pcall(task.cancel,dn)
dm=true
return end
dk=true
W.SuppressClick=true
P(W)end
Q(dq.X/n.Scale,dq.Y/n.Scale)end,function()
pcall(task.cancel,dn)
if dk then
R()elseif dl and W.EntryScale then
h(W.EntryScale,g.Hover,{Scale=1})end end)end)
local function di(dj)
local dk=a("TextButton",{Name="Sub_"..dj.Name,Text="",AutoButtonColor=false,BackgroundTransparency=1,Position=UDim2.fromOffset(0,d.DrawerPadTop+(dj.Index-1)*d.SubHeight),Size=UDim2.new(1,0,0,d.SubHeight),ZIndex=11},db)
dj.Label=e(ac(dk,{Name="Label",Text=dj.Title,FontFace=ag,TextSize=13,TextTransparency=W.Open and 0 or 1,Position=UDim2.fromOffset(d.SubLabelX,0),Size=UDim2.new(1,-(d.SubLabelX+8),1,0),ZIndex=12}),{TextColor3=function()
return W.ActiveSection==dj and c.TextPrimary or c.TextMuted end})
dk.MouseEnter:Connect(function()
if W.ActiveSection~=dj then
h(dj.Label,g.Hover,{TextColor3=c.TextSecondary})end end)
dk.MouseLeave:Connect(function()
if W.ActiveSection~=dj then
h(dj.Label,g.Leave,{TextColor3=c.TextMuted})end end)
dk.MouseButton1Click:Connect(function()
K(W,dj,false)
dh(dj)end)end
local function dj()
local dk=a("Frame",{Name="Bead",BackgroundTransparency=1,Position=UDim2.fromOffset(d.SubLabelX-12,0),Size=UDim2.new(1,12-d.SubLabelX,0,d.BeadHeight),ZIndex=11},db)
local dl=aV(dk,8,11)
e(dl,{BackgroundTransparency=function()
return W.Open and bg()or 1 end})
return dk,dl end
function W.BuildDrawer()
if W.Bead then
return end
local dk,dl=dj()
W.BeadBody=dl
W.Bead=a3(dk,W.BeadBody,bs.Bead)
for dm,dn in ipairs(W.Sections)do
di(dn)end
if W.ActiveSection then
W.Bead:SetTarget(z(W.ActiveSection.Index))
W.Bead:Snap()end end
local function dk(dl,dm)
local dn=#W.Sections+1
local dp={Name=dl,Title=dl,Index=dn,Box=dm}
table.insert(W.Sections,dp)
if dn==1 then
W.Chevron.Visible=not i.Phone end
if not W.ActiveSection then
W.ActiveSection=dp end
if W.Bead then
di(dp)end
if j.ActiveTab==W and not W.Open and not i.Phone then
W.Open=true
W.BuildDrawer()
W.Fold(true)
W.BeadBody.BackgroundTransparency=bg()
for dq,dr in ipairs(W.Sections)do
dr.Label.TextTransparency=0 end end
if i.Shape~="up"then
D(false)end
return dp end
local function dl()
W.CardOrder+=1
return W.CardOrder end
function W:AddLeftGroupbox(dm,dn)
local dp=b3(i,V,function()
return de end,dm,dn,dl())
dk(dm,dp)
return dp end
function W:AddRightGroupbox(dm,dn)
local dp=b3(i,V,function()
return df end,dm,dn,dl())
dk(dm,dp)
return dp end
local function dm(dn,dp)
local dq=cw(i,V,dn,dl())
local dr=dk(dp or"Tabbox",dq)
local ds=dq.AddTab
function dq:AddTab(dt)
local du=ds(dq,dt)
if not dp then
local dv={}
for dw,dx in ipairs(dq.Tabs)do
table.insert(dv,dx.Name)end
dr.Title=table.concat(dv," / ")
if dr.Label then
dr.Label.Text=dr.Title end end
return du end
return dq end
function W:AddLeftTabbox(dn)
return dm(function()
return de end,dn)end
function W:AddRightTabbox(dn)
return dm(function()
return df end,dn)end
local dn,dp,dq,dr,ds
local function dt(du)
if not dn then
if du.Visible==false then
return end
dn=a("Frame",{Name="WarningBox",Size=UDim2.new(1,0,0,0),AutomaticSize=Enum.AutomaticSize.Y,BackgroundColor3=c.Warning,BackgroundTransparency=.9,BorderSizePixel=0,LayoutOrder=1,Visible=false},dd)
aa(dn,d.CardRadius)
dp=a("UIStroke",{Color=c.Warning,Transparency=.45},dn)
local dv=a("Frame",{BackgroundTransparency=1,Size=UDim2.new(1,0,0,0),AutomaticSize=Enum.AutomaticSize.Y},dn)
a("UIPadding",{PaddingTop=UDim.new(0,10),PaddingBottom=UDim.new(0,12),PaddingLeft=UDim.new(0,40),PaddingRight=UDim.new(0,12)},dv)
aW(dv,2)
dq=a("TextLabel",{BackgroundColor3=c.Warning,BorderSizePixel=0,Position=UDim2.fromOffset(12,11),Size=UDim2.fromOffset(18,18),Text="!",FontFace=aQ,TextSize=13,TextColor3=Color3.fromRGB(30,20,5),ZIndex=3},dn)
aa(dq,9)
dr=ac(dv,{TextSize=13,TextColor3=c.Warning,Size=UDim2.new(1,0,0,18),LayoutOrder=1})
ds=e(ac(dv,{FontFace=ag,TextSize=12,RichText=true,TextWrapped=true,TextTruncate=Enum.TextTruncate.None,TextYAlignment=Enum.TextYAlignment.Top,Size=UDim2.new(1,0,0,0),AutomaticSize=Enum.AutomaticSize.Y,LayoutOrder=2}),{TextColor3="TextSecondary"})end
dn.Visible=du.Visible~=false
local dv=du.IsNormal and c.Accent or c.Warning
dn.BackgroundColor3=dv
dp.Color=dv
dq.BackgroundColor3=dv
dq.Text=du.IsNormal and"i"or"!"
dr.TextColor3=dv
dr.Text=du.Title or"Notice"
ds.Text=du.Text or""end
local du
function W:UpdateWarningBox(dv)
local dw=du~=nil
du=bO(du or{},dv)
du.Visible=(dv or{}).Visible
if V.Built then
dt(du)elseif not dw then
V:Mount(function()
dt(du)end)end end
function W:SelectSection(dv)
for dw,dx in ipairs(W.Sections)do
if dx.Name==dv then
V:Build()
K(W,dx,false)
dh(dx)
return end end end
table.insert(j.Tabs,W)
if not j.ActiveTab then
j.ActiveTab=W
V.Scope.hidden=false
V:Schedule()
q.Visible=i.Shape~="up"end
if i.Shape=="up"then
i.DressTab(W)end
D(false)
E(W,true)
return W end
function i.DressTab(S)
local T=i.Shape=="up"
local U,V=S.Button:FindFirstChild"Icon",S.Label
S.Button.Size=T and UDim2.fromScale(1,1)or UDim2.new(1,0,0,d.TabHeight)
if U then
U.Position=T and UDim2.new(.5,0,0,18)or UDim2.new(0,d.RailX,.5,0)end
aR[V],V.TextSize=nil,T and 11 or 14
if not T then
aS(V)end
V.TextXAlignment=T and Enum.TextXAlignment.Center or Enum.TextXAlignment.Left
V.Position=T and UDim2.fromOffset(1,34)or UDim2.fromOffset(d.IconX+d.IconSize+12,0)
V.Size=T and UDim2.new(1,-2,0,15)or UDim2.new(1,-(d.IconX+d.IconSize+12+20),1,0)
if not T then
S.Entry.AnchorPoint=Vector2.new(.5,0)end
S.RestY=nil end
function i.ArrangeColumns(S)
local T=S.Columns
if not T then
return end
local U,V=i.Shape=="up",T:FindFirstChildOfClass"UIListLayout"
if U and not V then
a("UIListLayout",{Padding=UDim.new(0,d.ColumnGap),SortOrder=Enum.SortOrder.LayoutOrder},T)elseif V and not U then
V:Destroy()end
for W,X in ipairs{"Left","Right"}do
local Y=T[X]
Y.LayoutOrder=W
Y.Size=U and UDim2.fromScale(1,0)or UDim2.new(.5,-d.ColumnGap/2,0,0)
Y.Position=U and UDim2.new()or UDim2.new(W==1 and 0 or.5,W==1 and 0 or d.ColumnGap/2,0,0)end end
function i.PlaceTitle(S)
local T=d.PagePadding+4+(i.TitleIndent or 0)
S.PageTitle.Position=UDim2.fromOffset(T,0)
S.PageTitle.Size=UDim2.new(1,-(T+d.HeaderReserve),0,d.PageHeaderHeight)end
function i.ArrangeTabs()
if p then
i.EndTabDrag()end
local S=i.Shape=="up"
q.Visible=not S and j.ActiveTab~=nil
if B then
B.Visible=S end
for T,U in ipairs(j.Tabs)do
i.DressTab(U)
if rawget(U,"Columns")then
i.ArrangeColumns(U)end
if rawget(U,"PageTitle")then
i.PlaceTitle(U)end end
D(false)end
function j:GetTabOrder()
local S={}
for T,U in ipairs(j.Tabs)do
S[T]=U.Name end
return S end
function j:SetTabOrder(S)
if p then
return end
local T,U,V={},{},{}
for W,X in ipairs(j.Tabs)do
T[X.Name]=X end
for W,X in ipairs(S)do
local Y=T[X]
if Y and not V[Y]then
table.insert(U,Y)
V[Y]=true end end
for W,X in ipairs(j.Tabs)do
if not V[X]then
table.insert(U,X)end end
j.Tabs=U
D(true)end end
do
local i={Tuck={Length=62,Depth=9,Radius=5,Join=9},Rest={Length=104,Depth=40,Radius=15,Join=13},ListWidth=188,ListHead=44,ListFoot=42,ListRow=34,ListRadius=18,ListJoin=16,FloatHeight=42,Magnet=72,Catch=30,Pull=74,TuckAfter=4,HoverDelay=.12,LeaveDelay=.25}
local j={Tuck={Length=66,Depth=11,Radius=6,Join=10},Rest={Length=110,Depth=44,Radius=16,Join=14},ListWidth=196,ListHead=46,ListFoot=38,ListRow=44,ListRadius=18,ListJoin=16,FloatHeight=46,Magnet=72,Catch=34,Pull=84,TuckAfter=4,HoverDelay=.12,LeaveDelay=.25}
local k,l,m,n=aU,aL,bc,ax
local o={"Top","Right","Bottom","Left"}
local p=ac
local q=TweenInfo.new(.12,Enum.EasingStyle.Quad,Enum.EasingDirection.In)
local r=TweenInfo.new(.3,Enum.EasingStyle.Quint,Enum.EasingDirection.Out,0,false,.07)
cA=function(s)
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
local H=a0(G,17,"ShadowTransparency",1)
local I=a("Frame",{Name="Body",BackgroundColor3=Color3.new(1,1,1),BorderSizePixel=0,Size=UDim2.fromScale(1,1),ZIndex=2},G)
local J=ap()
local K=aa(I,z.Rest.Radius)
e(a("UIGradient",{Rotation=90},I),{Color=bx})
local L=bv(I,z.Rest.Radius,.8,3)
local M=e(a("UIStroke",{Transparency=bb()},I),{Color="Rim"})
local N={}
for O=1,2 do
N[O]=bd(G,3)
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
local _,c8=if Z then af.StrengthColor(U)else c.Glyph,Z and 0 or.65
if W then
h(Y.Frame,g.Leave,{BackgroundColor3=_,BackgroundTransparency=c8})else
Y.Frame.BackgroundColor3,Y.Frame.BackgroundTransparency=_,c8 end end end
return S,function(W,X)
if W==U and not X then
return end
local Y=U~=nil and not X
U=W
V(Y)end end
local R=a("Frame",{Name="Face",BackgroundTransparency=1,AnchorPoint=Vector2.new(.5,.5),Position=UDim2.fromScale(.5,.5),Size=UDim2.fromScale(1,1),ZIndex=5},P)
local S=e(a("ImageLabel",{Name="Icon",BackgroundTransparency=1,AnchorPoint=Vector2.new(.5,.5),Size=UDim2.fromOffset(20,20),ScaleType=Enum.ScaleType.Fit,ZIndex=5},R),{ImageColor3=a1})
local T=e(t(R,{Name="Letter",Text="",TextSize=16,AnchorPoint=Vector2.new(.5,.5),Size=UDim2.fromOffset(24,20),TextXAlignment=Enum.TextXAlignment.Center,ZIndex=5}),{TextColor3=a1})
local U,V=Q(R)
local W=e(t(R,{Name="Ping",Text="--",TextSize=13,AnchorPoint=Vector2.new(.5,.5),Size=UDim2.fromOffset(36,16),TextXAlignment=Enum.TextXAlignment.Center,TextTruncate=Enum.TextTruncate.None,ZIndex=5}),{TextColor3="TextPrimary"})
local X=e(t(R,{Name="Label",Text=y,TextSize=14,AnchorPoint=Vector2.new(0,.5),Position=UDim2.new(0,41,.5,0),Size=UDim2.new(1,-112,0,20),Visible=false,ZIndex=5}),{TextColor3="TextPrimary"})
local Y,Z
local function _()
Y=math.min(180,math.ceil(am(y,14,Enum.Font.GothamBold)/aH()*1.06)+4)
Z=41+Y+14+11+8+34+8 end
_()
local c8=a("Frame",{Name="Sliver",BackgroundTransparency=1,Position=UDim2.fromScale(.5,.5),Visible=false,ZIndex=5},P)
local c9={}
for da,db in pairs{Full=R,Tuck=c8}do
c9[da]={Frame=db,Scale=a("UIScale",{Scale=0},db),On=false,Token=0}end
local function da(db,dc,dd,de)
local df=c9[db]
if dc==df.On and not dd then
return end
df.On=dc
df.Token+=1
local dg=df.Token
if dd or not G.Visible then
h(df.Scale,TweenInfo.new(0),{Scale=dc and 1 or 0})
df.Scale.Scale=dc and 1 or 0
df.Frame.Visible=dc
return end
df.Frame.Visible=true
if dc and de then
df.Scale.Scale=0 elseif dc then
df.Scale.Scale=.55 end
h(df.Scale,if not dc then q elseif de then r else g.Reveal,{Scale=dc and 1 or 0})
if not dc then
task.delay(q.Time,function()
if dg==df.Token then
df.Frame.Visible=false end end)end end
local db={}
for dc=1,3 do
db[dc]=a("Frame",{AnchorPoint=Vector2.new(.5,.5),BorderSizePixel=0,Size=UDim2.fromOffset(3,3),ZIndex=5},c8)
aa(db[dc],1)end
local dc=a("TextButton",{Name="Hitbox",Text="",AutoButtonColor=false,BackgroundTransparency=1,ZIndex=6},G)
local function dd()
local de=u.ActiveTab
local df=de and de.IconImage
J(S,"Visible",df~=nil)
J(T,"Visible",df==nil)
if df then
J(S,"Image",df.Image)
J(S,"ImageRectOffset",df.ImageRectOffset)
J(S,"ImageRectSize",df.ImageRectSize)else
J(T,"Text",(de and de.Name or y):sub(1,1):upper())end end
local de
local function df(dg)
local dh=af.Strength(af.Ping)
local di=af.Ping and tostring(math.floor(af.Ping+.5))or"--"
if E.mode=="Tuck"then
if dh~=E.sliverShown or dg then
E.sliverShown=dh
for dj,dk in ipairs(db)do
dk.BackgroundColor3=if dj<=math.max(1,dh)then af.StrengthColor(dh)else c.Glyph
dk.BackgroundTransparency=dj<=math.max(1,dh)and 0 or.6 end end
return end
V(dh,dg)
if W.Text~=di then
W.Text=di end
if de and E.mode=="List"then
de.Refresh(dh,di,dg)end end
e(c8,{BackgroundColor3=function()
task.defer(function()
if not f.Unloaded and G.Visible then
df(true)end end)
return a1()end})
local dg,dh=Vector2.new(1,1),{0,0,0,0}
local function di()
dg=F.AbsoluteSize
local dj,dk=s.ScreenGui.AbsolutePosition,F.AbsolutePosition
local dl=dk+dg-(dj+s.ScreenGui.AbsoluteSize)
dh={dj.Y-dk.Y-10,dl.X-10,dl.Y-10,dj.X-dk.X-10}
for dm,dn in ipairs(dh)do
dh[dm]=math.max(0,dn)end end
local function dj(dk)
return if dk%2==1 then dg.X else dg.Y end
local function dk(dl)
if dl==k then
return 0 end
if dl==l then
return dg.X end
if dl==m then
return dg.X+dg.Y end
return dg.X*2+dg.Y end
local function dl()
return(dg.X+dg.Y)*2 end
local function dm(dn)
dn=dn%dl()
for dp=n,l,-1 do
if dn>=dk(dp)then
return dp,dn-dk(dp)end end
return k,dn end
local function dn(dp)
local dq,dr=math.clamp(dp.X,0,dg.X),math.clamp(dp.Y,0,dg.Y)
local ds={dr,dg.X-dq,dg.Y-dr,dq}
local dt=k
for du=2,4 do
if ds[du]<ds[dt]then
dt=du end end
local du=({dq,dr,dg.X-dq,dg.Y-dr})[dt]
return dk(dt)+du,ds[dt],dt end
local function dp(dq,dr)
local ds=dl()
return dq+math.floor((dr-dq)/ds+.5)*ds end
local function dq(dr)
local ds,dt=dm(dr)
local du=dj(ds)
local dv=z.Rest.Length/2+z.Rest.Join+12
local dw,dx=dv,du-dv
if f.IsMobile then
if ds==l then
dx=math.min(dx,du*.56)end
if ds==n then
dw=math.max(dw,du*.44)end
if ds==m then
dw,dx=math.max(dw,du*.36),math.min(dx,du*.64)end end
if dw>dx then
dw,dx=du/2,du/2 end
return dr+math.clamp(dt,dw,dx)-dt end
local function dr(ds,dt,du,dv)
if ds==k then
return dt,0,du,dv end
if ds==l then
return dg.X-dv,dt,dg.X,du end
if ds==m then
return dg.X-du,dg.Y-dv,dg.X-dt,dg.Y end
return 0,dg.Y-du,dv,dg.Y-dt end
local function ds(dt,du,dv)
local dw,dx=dm(dt)
local dy=dj(dw)
local dz=dx+du/2-dy
if dz<=0 then
dz=dx+du/2
if dz>=du then
return dr(dw,dx-du/2,dx+du/2,dv+dh[dw])end
dw=(dw-2)%4+1 end
local dA=math.clamp(dz/du,0,1)
local dB,dC=dv+(du-dv)*(1-dA)^1.45,dv+(du-dv)*dA^1.45
local dD=dw%4+1
local dE,dF=dB+dh[dD],dC+dh[dw]
if dw==k then
return dg.X-dE,0,dg.X,dF end
if dw==l then
return dg.X-dF,dg.Y-dE,dg.X,dg.Y end
if dw==m then
return 0,dg.Y-dF,dE,dg.Y end
return 0,0,dF,dE end
local function dt()
local du=math.max(1,#u.Tabs)*z.ListRow
return math.min(z.ListHead+du+z.ListFoot,dg.Y-2*z.ListJoin-16)end
local du={0,0,0,0}
local dv,dw={0,0,0,0},{0,0,0,0}
local dx,dy,dz=0,0,0
local function dA()
local dB=E.mode
if dB=="Window"then
local dC
dw[1],dw[2],dw[3],dw[4],dC=s.PillWindowRect(F)
dy,dz=f.CornerRadius*dC,0
return end
if not E.docked then
local dC,dD=Z,z.FloatHeight
if dB=="List"then
dC,dD=z.ListWidth,dt()end
local dE=math.clamp(E.at.X,dC/2+6,math.max(dC/2+6,dg.X-dC/2-6))
local dF=math.clamp(E.at.Y,dD/2+6,math.max(dD/2+6,dg.Y-dD/2-6))
dw[1],dw[2],dw[3],dw[4]=dE-dC/2,dF-dD/2,dE+dC/2,dF+dD/2
dy,dz=dB=="List"and z.ListRadius or dD/2,0
return end
local dC,dD=dm(E.s)
if dB=="List"then
local dE=dC%2==1
local dF,dG=dE and z.ListWidth or dt(),dE and dt()or z.ListWidth
local dH=dF/2
local dI=dj(dC)
dD=math.clamp(dD,dH+z.ListJoin+4,math.max(dH+z.ListJoin+4,dI-dH-z.ListJoin-4))
dw[1],dw[2],dw[3],dw[4]=dr(dC,dD-dH,dD+dH,dG+dh[dC])
dy,dz=z.ListRadius,z.ListJoin
return end
local dE=dB=="Tuck"and z.Tuck or z.Rest
local dF,dG=dE.Depth,dE.Length
if dB=="Drag"then
dF+=math.clamp((E.pull or 0)*.42,0,26)
dF*=1-math.min(.2,math.abs(E.sSpeed)/9000)end
dw[1],dw[2],dw[3],dw[4]=ds(E.s,dG,dF)
local dH=math.min(dD,dj(dC)-dD)
local dI=dB=="Drag"and math.clamp(1-dH/(dG*.55),0,1)or 0
dy,dz=dE.Radius+(dF*.8-dE.Radius)*dI,dE.Join+9*dI end
local dB
local dC
local dD=-1
function E:Step(dE)
local dF=false
local dG=self.mode=="Drag"
local dH=dB and 1800 or 110
local dI=self.sGoal-self.s
if math.abs(dI)>.05 or math.abs(self.sSpeed)>1 then
self.sSpeed+=(dH*dI-2*math.sqrt(dH)*self.sSpeed)*dE
self.s+=self.sSpeed*dE
dF=true elseif self.sSpeed~=0 or dI~=0 then
self.s,self.sSpeed=self.sGoal,0 end
if dF or dD~=ad.frame then
dD=ad.frame
dA()end
local dJ=self.mode=="Window"
for dK=1,4 do
local dL=dw[dK]-du[dK]
local dM=if dK<=2 then dL<0 else dL>0
local dN=if dJ then 460 elseif dM then 620 elseif dG then 340 else 250
local dO=2*math.sqrt(dN)*(if dJ then 1 elseif dM then.7 else.78)
if math.abs(dL)>.15 or math.abs(dv[dK])>3 then
dv[dK]+=(dN*dL-dO*dv[dK])*dE
du[dK]+=dv[dK]*dE
dF=true else
du[dK],dv[dK]=dw[dK],0 end end
if math.abs(dy-dx)>.1 then
dx+=(dy-dx)*math.min(1,dE*18)
dF=true else
dx=dy end
for dK,dL in ipairs(N)do
local dM=dL.want or 0
if math.abs(dM-dL.size)>.2 then
dL.size+=(dM-dL.size)*math.min(1,dE*26)
dF=true else
dL.size=dM end end
return dF end
local function dE(dF,dG,dH,dI,dJ,dK,dL,dM,dN,dO,dP)
local dQ=dG*2+(dH and 1 or 0)
if dF.key~=dQ then
dF.key,dF.size=dQ,0 end
local dR,dS,dT
if dG==k then
dR,dS,dT=dH and dg.X-dK or dI,dH and-dv[3]or dv[1],dL elseif dG==l then
dR,dS,dT=dH and dg.Y-dL or dJ,dH and-dv[4]or dv[2],dg.X-dI elseif dG==m then
dR,dS,dT=dH and dI or dg.X-dK,dH and dv[1]or-dv[3],dg.Y-dJ else
dR,dS,dT=dH and dJ or dg.Y-dL,dH and dv[2]or-dv[4],dK end
dF.want=math.clamp(math.min(dz+math.clamp(dS*.03,-5,16),dT-dM,dR),0,40)
if dz==0 then
dF.want=0 end
local dU=math.floor(math.min(dF.size,math.max(0,dR))+.5)
dF.Place(J,dG,dH,dU,math.max(dI,0)-dN,math.max(dJ,0)-dO,math.min(dK,dg.X)-dN,math.min(dL,dg.Y)-dO,dP)end
function E:Render()
local dF,dG,dH,dI=math.floor(du[1]+.5),math.floor(du[2]+.5),math.floor(du[3]+.5),math.floor(du[4]+.5)
dH,dI=math.max(dH,dF+4),math.max(dI,dG+4)
local dJ=self.docked and self.mode~="Window"
local dK={dJ and dG<=1,dJ and dH>=dg.X-1,dJ and dI>=dg.Y-1,dJ and dF<=1}
local dL=math.floor(math.min(dx,(dH-dF)/2,(dI-dG)/2)+.5)
local dM=dL+1
local dN,dO=dK[n]and-dM or dF,dK[k]and-dM or dG
local dP,dQ=dK[l]and dg.X+dM or dH,dK[m]and dg.Y+dM or dI
J(G,"Position",UDim2.fromOffset(dN,dO))
J(G,"Size",UDim2.fromOffset(dP-dN,dQ-dO))
J(K,"CornerRadius",UDim.new(0,dL))
J(L,"SliceScale",math.max(dL,1)/d.SliceBaseRadius)
local dR=math.clamp(dL*1.3,12,28)
J(H,"SliceScale",dR/d.GlowRingInset)
J(H,"Size",UDim2.new(1,dR*2,1,dR*2))
local dS,dT=(dK[n]and dM+dh[n]or 0),(dK[k]and dM+dh[k]or 0)
local dU,dV=(dK[l]and dM+dh[l]or 0),(dK[m]and dM+dh[m]or 0)
J(P,"Position",UDim2.fromOffset(dS,dT))
J(P,"Size",UDim2.new(1,-dS-dU,1,-dT-dV))
local dW={}
for dX=1,4 do
if dK[dX]then
dW[#dW+1]=dX end end
if#dW==0 or#dW>2 then
for dX,dY in ipairs(N)do
dY.want=0
J(dY.Clip,"Visible",false)
dY.key=nil end else
local dX,dY=dW[1],dW[2]or dW[1]
if dX==k and dY==n then
dX,dY=dY,dX end
dE(N[1],dX,false,dF,dG,dH,dI,dL,dN,dO,dQ-dO)
dE(N[2],dY,true,dF,dG,dH,dI,dL,dN,dO,dQ-dO)end
if self.opening then
self.opening(dF,dG,dH,dI)end
local dX=dC and self.mode~="Window"and math.abs(self.s-self.sGoal)<3 and math.abs(self.sSpeed)<40
for dY=1,4 do
dX=dX and math.abs(du[dY]-dw[dY])<2 end
if dX then
local dY=dC
dC=nil
task.defer(dY)end end
local function dF()
ad.Wake(E)end
local dG,dH,dI
local function dJ(dK)
if dK then
pcall(task.cancel,dK)end end
local function dK()
local dL=E.mode
local dM,dN,dO=dL=="List",dL=="Tuck",not E.docked
local dP=dm(E.s)
local dQ=dO or dP%2==1
local dR=dL=="Drag"and not dO
local dS=not dM and not dN and dL~="Window"
if de then
J(de.Frame,"Visible",dM)end
local dT=not(dM or dL=="Window")
local dU=c9.Full.On or c9.Tuck.On
da("Full",dS,not dT,dU)
da("Tuck",dN,not dT,dU)
if dS then
J(X,"Visible",dO)
J(U,"Visible",not dR)
J(W,"Visible",not dR)
dd()end
if dN then
for dV,dW in ipairs(db)do
J(dW,"Position",UDim2.new(.5,dQ and(dV-2)*7 or 0,.5,dQ and 0 or(dV-2)*7))end elseif dS then
local dV,dW,dX
if dR then
dV=UDim2.fromScale(.5,.5)elseif dO then
dV,dW,dX=UDim2.new(0,23,.5,0),UDim2.new(1,-56,.5,0),UDim2.new(1,-26,.5,0)elseif dQ then
dV,dW,dX=UDim2.new(.5,-30,.5,0),UDim2.new(.5,-1,.5,0),UDim2.new(.5,30,.5,0)else
dV,dW,dX=UDim2.new(.5,0,.5,-26),UDim2.new(.5,0,.5,8),UDim2.new(.5,0,.5,32)end
J(S,"Position",dV)
J(T,"Position",dV)
if dW then
J(U,"Position",dW)
J(W,"Position",dX)end end
local dV=dN and(f.IsMobile and 34 or 6)or 0
J(dc,"Position",UDim2.fromOffset(-dV,-dV))
J(dc,"Size",UDim2.new(1,dV*2,1,dV*2))
J(dc,"Visible",not dM and dL~="Window")
af.CountFrames("pill",dM)end
local dL
local function dM()
dJ(dG)
dG=task.delay(z.TuckAfter,function()
if not f.Unloaded and E.mode=="Rest"and E.docked and not E.press then
dL"Tuck"end end)end
dL=function(dN)
E.mode=dN
dJ(dH)
dK()
df(true)
if dN=="Rest"then
dM()end
if de and dN~="List"then
de.Watch(false)end
dF()end
E.SetMode=dL
local dN
local function dO()
local dP=a("Frame",{Name="List",BackgroundTransparency=1,Visible=false,ZIndex=6},P)
local dQ=a("TextButton",{Name="Head",Text="",AutoButtonColor=false,BackgroundTransparency=1,Size=UDim2.new(1,0,0,z.ListHead),ZIndex=6},dP)
local dR=e(t(dQ,{Text=y,TextSize=14,Position=UDim2.fromOffset(18,2),Size=UDim2.new(1,-52,1,0),ZIndex=7}),{TextColor3="TextPrimary"})
local dS,dT=cp(dQ,7)
dS.Position=UDim2.new(1,-22,.5,1)
for dU,dV in ipairs(dT)do
e(dV,{BackgroundColor3="TextMuted"})end
local dU=a("ScrollingFrame",{Name="Rows",BackgroundTransparency=1,BorderSizePixel=0,ScrollBarThickness=0,ScrollingDirection=Enum.ScrollingDirection.Y,Position=UDim2.fromOffset(0,z.ListHead),Size=UDim2.new(1,0,1,-z.ListHead-z.ListFoot),CanvasSize=UDim2.new(),ZIndex=6},dP)
local dV=a("Frame",{Name="Foot",BackgroundTransparency=1,AnchorPoint=Vector2.new(0,1),Position=UDim2.new(0,0,1,-4),Size=UDim2.new(1,0,0,26),ZIndex=6},dP)
local dW,dX=Q(dV)
dW.Position=UDim2.new(0,23,.5,0)
local function dY(dZ,d_,d0,d1,d2)
return e(t(dV,{TextSize=12,FontFace=d2,AnchorPoint=Vector2.new(d_,0),Position=dZ,Size=UDim2.new(0,56,1,0),TextXAlignment=d0,TextTruncate=Enum.TextTruncate.None,ZIndex=7}),{TextColor3=d1})end
local dZ=dY(UDim2.fromOffset(35,0),0,Enum.TextXAlignment.Left,"TextPrimary",aQ)
local d_=dY(UDim2.new(.5,14,0,0),.5,Enum.TextXAlignment.Center,"TextSecondary",ag)
local d0=dY(UDim2.new(1,-18,0,0),1,Enum.TextXAlignment.Right,"TextSecondary",ag)
local d1={Frame=dP,Title=dR}
function d1.Refresh(d2,d3,d4)
dX(d2,d4)
local d5=af.Clock(os.clock()-af.SessionStart):gsub("^00:","")
for d6,d7 in pairs{[dZ]=d3.." ms",[d_]=(af.Fps>0 and af.Fps or"--").." fps",[d0]=d5}do
if d6.Text~=d7 then
d6.Text=d7 end end end
local d2={}
function d1.Fill()
for d3,d4 in ipairs(u.Tabs)do
local d5=d2[d4]
if not d5 then
d5={}
d5.Button=a("TextButton",{Name="Tab_"..d4.Name,Text="",AutoButtonColor=false,BackgroundTransparency=1,Size=UDim2.new(1,0,0,z.ListRow),ZIndex=6},dU)
d5.Plate=e(a("Frame",{Position=UDim2.fromOffset(9,1),Size=UDim2.new(1,-18,1,-3),BorderSizePixel=0,BackgroundTransparency=1,ZIndex=6},d5.Button),{BackgroundColor3="LensTint"})
aa(d5.Plate,9)
d5.Tile=bA(d5.Button,6,24,24,7)
d5.Tile.Position=UDim2.new(0,27,.5,0)
d5.Open=aV(d5.Plate,9,6,true)
local d6=function()
return u.ActiveTab==d4 and at()or c.TextSecondary end
if d4.IconImage then
d5.Glyph=e(a("ImageLabel",{AnchorPoint=Vector2.new(.5,.5),Position=UDim2.new(0,27,.5,0),Size=UDim2.fromOffset(17,17),BackgroundTransparency=1,Image=d4.IconImage.Image,ImageRectOffset=d4.IconImage.ImageRectOffset,ImageRectSize=d4.IconImage.ImageRectSize,ScaleType=Enum.ScaleType.Fit,ZIndex=7},d5.Button),{ImageColor3=d6})else
d5.Glyph=e(t(d5.Button,{Text=d4.Name:sub(1,1):upper(),TextSize=14,AnchorPoint=Vector2.new(.5,.5),Position=UDim2.new(0,27,.5,0),Size=UDim2.fromOffset(20,20),TextXAlignment=Enum.TextXAlignment.Center,ZIndex=7}),{TextColor3=d6})end
d5.Label=e(t(d5.Button,{Text=d4.Name,FontFace=ag,TextSize=f.IsMobile and 15 or 13,Position=UDim2.fromOffset(46,0),Size=UDim2.new(1,-62,1,0),ZIndex=7}),{TextColor3=function()
return u.ActiveTab==d4 and c.TextPrimary or c.TextSecondary end})
d5.Button.MouseEnter:Connect(function()
if u.ActiveTab~=d4 then
h(d5.Plate,g.Hover,{BackgroundTransparency=.92})end
ae"Hover"end)
d5.Button.MouseLeave:Connect(function()
if u.ActiveTab~=d4 then
h(d5.Plate,g.Leave,{BackgroundTransparency=1})end end)
d5.Button.InputBegan:Connect(function(d7)
dN(d7)end)
d5.Button.MouseButton1Click:Connect(function()
if E.carried then
return end
d4:Show()
f:Toggle(true)end)
d2[d4]=d5 end
local d6=u.ActiveTab==d4
d5.Button.Position=UDim2.fromOffset(0,(d3-1)*z.ListRow)
d5.Plate.BackgroundTransparency=1
d5.Open.Visible,d5.Tile.Visible=d6,d6
d5.Label.TextColor3=d6 and c.TextPrimary or c.TextSecondary
d5.Glyph[d4.IconImage and"ImageColor3"or"TextColor3"]=d6 and at()or c.TextSecondary end
dU.CanvasSize=UDim2.fromOffset(0,#u.Tabs*z.ListRow)end
dQ.InputBegan:Connect(function(d3)
dN(d3)end)
dV.InputBegan:Connect(function(d3)
dN(d3)end)
dQ.MouseButton1Click:Connect(function()
if not E.carried then
f:Toggle(true)end end)
local d3={}
local function d4(d5,d6)
local d7=Vector2.new(d5.X,d5.Y)-F.AbsolutePosition
return d7.X<dw[1]-d6 or d7.X>dw[3]+d6 or d7.Y<dw[2]-d6 or d7.Y>dw[4]+d6 end
function d1.Watch(d5)
for d6,d7 in ipairs(d3)do
d7:Disconnect()end
table.clear(d3)
dJ(dI)
dI=nil
if not d5 then
return end
d3[1]=ao.InputChanged:Connect(function(d6)
if d6.UserInputType~=Enum.UserInputType.MouseMovement or dB then
return end
if not d4(d6.Position,14)then
dJ(dI)
dI=nil elseif not dI then
dI=task.delay(z.LeaveDelay,function()
dI=nil
if E.mode=="List"and not dB then
dL"Rest"end end)end end)
d3[2]=ao.InputBegan:Connect(function(d6)
if aw(d6)and d4(d6.Position,0)and E.mode=="List"then
dL"Rest"end end)end
return d1 end
function E.OpenList()
if E.mode~="Rest"and E.mode~="Tuck"then
return end
de=de or dO()
de.Fill()
local dP=dm(E.s)
local dQ=de.Frame
dQ.Size=UDim2.fromOffset(z.ListWidth,dt())
local dR=not E.docked or dP%2==1
dQ.AnchorPoint=Vector2.new(if dP==n and E.docked then 1 elseif dR then.5 else 0,if dP==k and E.docked then 1 elseif dR and E.docked then 0 else.5)
dQ.Position=UDim2.fromScale(dQ.AnchorPoint.X,dQ.AnchorPoint.Y)
dJ(dG)
ae"Open"
dL"List"
de.Watch(true)end
local function dP(dQ)
return Vector2.new(dQ.X,dQ.Y)-F.AbsolutePosition end
local function dQ()
return Vector2.new((du[1]+du[3])/2,(du[2]+du[4])/2)end
local function dR()
local dS,dT=dm(E.sGoal)
an.Pill=if E.docked then string.format("%s:%.4f",o[dS],dT/dj(dS))else string.format("Float:%.4f:%.4f",E.at.X/dg.X,E.at.Y/dg.Y)
bi()end
local function dS(dT)
if E.docked then
local dU,dV=dn(dT)
E.pull=math.max(0,dV-z.Rest.Depth/2)
if E.pull>z.Pull then
E.docked,E.at,E.pull=false,dT-dB.grab,0
E.sSpeed,E.sGoal=0,E.s
ae"Tick"
dL"Drag"
return end
E.sGoal=dp(dU,E.s)else
E.at=dT-dB.grab
local dU,dV=dn(dT)
if dV<z.Catch then
E.docked,E.s,E.sGoal,E.sSpeed=true,dU,dU,0
ae"Tick"
dL"Drag"
return end end
dF()end
local function dT()
E.pull=0
if E.docked then
E.sGoal=dq(E.s+math.clamp(E.sSpeed*.2,-520,520))
ae"ToggleOff"else
local dU=dn(E.at)
local dV={dw[2],dg.X-dw[3],dg.Y-dw[4],dw[1]}
local dW=k
for dX=2,4 do
if dV[dX]<dV[dW]then
dW=dX end end
if dV[dW]<z.Magnet then
local dX=({E.at.X,E.at.Y,dg.X-E.at.X,dg.Y-E.at.Y})[dW]
dU=dq(dk(dW)+math.clamp(dX,1,dj(dW)-1))
E.docked,E.s,E.sGoal,E.sSpeed=true,dU,dU,0
ae"Tick"end end
dR()
dK()
dC=function()
if E.mode=="Drag"and not dB then
dL"Rest"end end
dF()end
dN=function(dU)
if not aw(dU)or dB or E.mode=="Window"or E.mode=="Hidden"then
return end
local dV=dU.UserInputType==Enum.UserInputType.Touch
dB={start=dP(dU.Position),grab=dP(dU.Position)-dQ(),moved=false}
E.press,E.carried=dB,false
dJ(dH)
local dW=E.mode=="List"
aC(dU,function(dX)
if E.mode=="Window"or E.mode=="Hidden"then
return end
local dY=dP(dX)
if not dB.moved then
if(dY-dB.start).Magnitude<(dV and 10 or d.TapSlop)then
return end
dB.moved,E.carried=true,true
if dW then
dB.grab=Vector2.zero end
dL"Drag"end
dS(dY)end,function()
local dX=dB
dB,E.press=nil,nil
if f.Unloaded or E.mode=="Window"or E.mode=="Hidden"then
return end
if dX.moved then
dT()elseif not dW then
if dV then
E.OpenList()else
f:Toggle(true)end end end)end
dc.InputBegan:Connect(dN)
dc.MouseEnter:Connect(function()
if dB or ao:GetLastInputType()==Enum.UserInputType.Touch then
return end
dJ(dH)
dH=task.delay(z.HoverDelay,function()
if not dB and not f.Unloaded then
E.OpenList()end end)end)
dc.MouseLeave:Connect(function()
dJ(dH)end)
af.OnTick(function()
if G.Visible and E.mode~="Window"and E.mode~="Drag"then
df()end end)
local dU={}
local function dV(dW,dX)
for dY,dZ in ipairs(dU)do
dZ:Cancel()end
table.clear(dU)
for dY,dZ in ipairs{{I,"BackgroundTransparency",0},{M,"Transparency",bb()},{L,"ImageTransparency",.8},{H,"ImageTransparency",c.ShadowTransparency}}do
local d_=1-(1-dZ[3])*dW
if dX then
table.insert(dU,h(dZ[1],dX,{[dZ[2]]=d_}))else
dZ[1][dZ[2]]=d_ end end end
local function dW()
dA()
for dX=1,4 do
du[dX],dv[dX]=dw[dX],0 end
dx=dy
E:Render()end
local function dX()
di()
local dY,dZ,d_=tostring(an.Pill):match"^(%a+):([%d%.]+):?([%d%.]*)$"
dZ,d_=tonumber(dZ),tonumber(d_)
if dY=="Float"and dZ and d_ then
E.docked,E.at=false,Vector2.new(math.clamp(dZ,0,1)*dg.X,math.clamp(d_,0,1)*dg.Y)
E.s=dk(l)+dg.Y/2 else
local d0=table.find(o,dY)or l
local d1=table.find(o,dY)and dZ or(f.IsMobile and.38 or.46)
E.docked=true
E.s=dq(dk(d0)+math.clamp(d1,.01,.99)*dj(d0))end
E.sGoal,E.sSpeed=E.s,0 end
function E:Cling(dY,dZ)
di()
local d_=dY==l and dZ or dg.Y-dZ
self.docked=true
self.s=dq(dk(dY)+math.clamp(d_,1,dg.Y-1))
self.sGoal,self.sSpeed=self.s,0
dR()end
function E:Pour(dY)
di()
_()
self.opening=nil
if self.mode=="Hidden"then
self.mode="Window"
dK()
dW()
dV(0)
G.Visible=true
dV(1,TweenInfo.new(.07,Enum.EasingStyle.Linear))
task.delay(.07,dY)else
dY()end end
function E:Shrink()
dV(1)
dL"Drag"
dC=function()
if self.mode=="Drag"and not dB then
dL"Rest"end end end
function E:Grow(dY)
di()
dL"Window"
dA()
local dZ=dw[3]-dw[1]
self.opening=function(d_,d0,d1)
if d1-d_<dZ*.8 then
return end
self.opening=nil
dY()
dV(0,TweenInfo.new(.18,Enum.EasingStyle.Quad,Enum.EasingDirection.Out))
local d2=B
task.delay(.2,function()
if d2~=B or self.mode~="Window"then
return end
self:Hide()end)end end
function E:Hide()
dJ(dG)
dJ(dH)
if de then
de.Watch(false)end
af.CountFrames("pill",false)
G.Visible=false
self.mode,self.opening,dC="Hidden",nil,nil end
function E:Beside(dY,dZ)
return dm(self.sGoal)==dY and dw[4]>dg.Y-dZ end
function E:Retitle()
X.Text=y
if de then
de.Title.Text=y end
_()
if self.mode~="Hidden"then
dK()
dF()end end
function E:Refit()
local dY,dZ=dm(self.sGoal)
local d_=dZ/math.max(1,dj(dY))
local d0,d1=self.at and self.at.X/dg.X,self.at and self.at.Y/dg.Y
di()
self.s=dq(dk(dY)+d_*dj(dY))
self.sGoal,self.sSpeed=self.s,0
if self.at then
self.at=Vector2.new(d0*dg.X,d1*dg.Y)end
if self.mode=="List"then
dL"Rest"end
if self.mode~="Hidden"then
dW()end end
f:OnUnload(function()
dJ(dG)
dJ(dH)
dJ(dI)
if de then
de.Watch(false)end
F:Destroy()end)
s.ScreenGui:GetPropertyChangedSignal"DisplayOrder":Connect(function()
F.DisplayOrder=s.ScreenGui.DisplayOrder+1 end)
bR(F)
dX()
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
local H,I,J=v.Position,v.Size,a7.CurrentCamera and a7.CurrentCamera.ViewportSize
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
ae"Open"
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
ae"Close"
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
aj.Release()end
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
a8()
bN()
self:UpdateKeybindFrame()
local o=self.Window and self.Window._W
if o and o.Customizing then
o.Customizing.Refresh()end end
if bB()then
k=true end
local o=self.Window
local p=o and o._W
if k then
ab.Apply()end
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
local v=p and p.Holder.Visible and cg(o)
self.ThemeMorph=aP.Heartbeat:Connect(function(w)
r+=w
if r>=j then
self.ThemeMorph:Disconnect()
self.ThemeMorph=nil
return n()end
if r-s<1/61 then
return end
s=r
local x=b8:GetValue(r/j,Enum.EasingStyle.Quint,Enum.EasingDirection.Out)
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
a8(true,not(p and p.Holder.Visible),v and v())end)else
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
if not j and not rawget(as,i)then
return i==b.DEFAULT_NAME end
if not self:_mayRestyle()then
return true end
local k=j and b.Copy(j.look)or{base=i,paint={},set={}}
k.name,k.mine=i,j~=nil
self.AccentGradient=nil
self:_showLook(k,b9)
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
a8(true)
local m=self.Window and self.Window._W
if m and m.Customizing then
m.Customizing.Refresh()end end
function f:FactoryReset()
c4()
bW()
self.AccentGradient=nil
self:_showLook({base=b.START,paint={},set={}},b9)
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
ad.Stop()
af.Stop()
aj.Stop()
for j in pairs(table.clone(bQ))do
j()end
for j,k in ipairs(self.Signals)do
pcall(function()
k:Disconnect()end)end
for j,k in ipairs(self.UnloadSignals)do
task.spawn(k)end
if self.ScreenGui then
pcall(function()
self.ScreenGui:Destroy()end)end
table.clear(aO)
table.clear(aG)
if az then
pcall(function()
az:Destroy()end)end
if a5 then
pcall(function()
a5:Destroy()end)end
for j,k in pairs(bl)do
pcall(function()
k:Destroy()end)
bl[j]=nil end
table.clear(self.Registry)
table.clear(aY)
table.clear(bt)
table.clear(bI)
table.clear(aZ.Members)
table.clear(ab.Bound)
table.clear(aR)
table.clear(ah.New)
table.clear(ah.Lists)end
cH.Library=f
return f end
