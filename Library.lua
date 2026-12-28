-- Generated from src/ by tools/build.sh: edit src/, not this. To write a script with it, read API.md instead.
--[[
    FishyUI — liquid glass UI library by Fishy Studios
    Drop-in API replacement for deividcomsono/Obsidian

    Target : Roblox client, Luau, any executor. Also previews in Studio edit mode.
    Load   : loadstring(game:HttpGet("https://raw.githubusercontent.com/centvindisc-byte/FishyUI/main/Library.lua"))()
]]
local cA=(typeof(cloneref)=="function"and cloneref)or function(i)
return i end
local function as(i)
return cA(game:GetService(i))end
local cB=as"CoreGui"
local a4=as"GuiService"
local bm=as"HttpService"
local cC=as"LocalizationService"
local aB=as"Players"
local aO=as"RunService"
local cD=as"StarterGui"
local cE=as"Stats"
local b6=as"TextService"
local b7=as"TweenService"
local ap=as"UserInputService"
local a5=as"Workspace"
local function av(...)
local i,j={},{...}
for k=1,#j,2 do
table.insert(i,NumberSequenceKeypoint.new(j[k],j[k+1]))end
return NumberSequence.new(i)end
local cF=aO:IsStudio()and not aO:IsRunning()
local cG=(typeof(getgenv)=="function"and getgenv())or _G
local aX=Font.fromEnum(Enum.Font.GothamBold)
local ag=Font.new(aX.Family,Enum.FontWeight.Medium)
local bn=Font.fromEnum(Enum.Font.RobotoMono)
local ah={Bold=aX,Medium=ag,Mono=bn,Room=1}
local cH="PaneTop PaneMid PaneBottom Rim EdgeMid EdgeLow LensTint Field Accent AccentDeep Knob Glyph Shadow TextPrimary TextSecondary TextMuted"
local cI="PaneTransparency EdgeTransparency BorderTransparency SheenTransparency CardTransparency FieldTransparency ShadowTransparency"
local at={Dusk={"323337 292A2E 232427 B2B5C0 AAADB8 8C8F9A D6D9E4 0E0E11 9DB3E0 7B93C8 F4F5F9 A8ABB6 060609 F1F2F6 BABDC7 9497A2","0.04 0.88 0.72 0.97 0.94 0.62 0.62",Deep="191A1D",CardFill=.66,Calm=.6},Slate={"242933 1A1E26 14171E 96A4BC 92A0B8 74829C C8D6EE 06080C 86AAD2 6A8FBB F2F6FB 98A4B8 020408 EEF2F8 B0BACA 8893A6","0.04 0.88 0.72 0.97 0.94 0.62 0.62",Deep="0F1218",CardFill=.66,Calm=.6},Sand={"353332 2A2827 222120 BEB8B0 B6B0A8 98928A E6DFD6 100F0E D6BA96 BFA079 FAF7F3 B4AEA6 080706 F5F3F0 C5C0B9 A09A92","0.04 0.88 0.72 0.97 0.94 0.62 0.62",Deep="1B1A19",CardFill=.66,Calm=.6},Amethyst={"261642 0F091B 07030F E2D2FF E8E0FF C0A6F8 DECEFF 000000 CD91FF 9D5BFF FFFFFF B2A0CD 030108 F8F6FD C0B7D8 968BB4","0.3 0.66 0.5 0.9 0.94 0.72 0.55"},Glacier={"183250 0A1526 040712 CEEAFF DEF0FF 94C6F4 C8E6FF 000814 7CD0FF 3E96EE FFFFFF 9AB8D2 01040A F4FAFF B4CCE2 809AB4","0.44 0.46 0.34 0.82 0.93 0.66 0.62"},Sakura={"4E1E38 1C0A18 0B040C FFD8EA FFE4F0 F6A2CC FFD2E6 0A0006 FF8EC2 E85298 FFFFFF D6AAC0 080206 FFF7FB E6C0D2 B28A9E","0.3 0.62 0.48 0.9 0.94 0.72 0.55"},Aurora={"10423E 091822 0D0618 C6FFEC D6FFF2 96CEEE BEFAE4 000808 62F2C2 26C696 FFFFFF 9ACEC0 010606 F2FFFA B0DED0 7CAA9E","0.3 0.6 0.45 0.88 0.94 0.72 0.55"},Onyx={"24221F 131211 0A0A09 96886E D2C4AA 968468 ECD4A4 000000 EAC278 C69646 FCF6EA ACA292 000000 F6F1E8 C0B7A8 8A8276","0.04 0.9 0.7 1 0.95 0.6 0.35"},Frost={"FCFDFF EAEFF8 D6DEEE A0AECC FFFFFF CED8EC 2E4074 2E4074 4070F0 2852D6 FFFFFF 606A84 1E2848 161A28 465068 7A8498","0.16 0.3 0.42 0.78 0.95 0.93 0.72"},Neon={"240836 0D0419 04020C FF54CC FF8CDE 5CDEFF FF7ADE 000000 48ECFF FF48C0 FFFFFF CC98E0 961496 FFF4FC DEB6E8 A27AB2","0.2 0.42 0.08 1 0.95 0.58 0.62"},Ember={"522610 1F0E08 0C0604 FFD6B2 FFE4CC F0A064 FFD0A2 080200 FF9E4A E86A28 FFFAF4 D6B092 0A0402 FFF8F0 E8C4A8 B08A6E","0.28 0.62 0.5 0.88 0.94 0.72 0.55"},Midnight={"08080A 030304 000000 484854 787882 50505A FFFFFF FFFFFF 8EA2FF 6270F2 F2F2F8 8E8E98 000000 EEEEF4 A2A2AC 666670","0.02 1 0.25 1 0.965 0.95 0.3"},Smoke={"303036 151518 08080A ECECF2 F0F0F6 B2B2BE F0F0F8 000000 EEEEF6 AAAAB8 1C1C20 AAAAB2 000000 F8F8FA C0C0C6 8C8C94","0.34 0.6 0.55 0.88 0.94 0.72 0.55"}}
for i,j in pairs(at)do
local k={Deep=j.Deep and Color3.fromHex(j.Deep),CardFill=j.CardFill,Calm=j.Calm}
for l,m in ipairs{cH,cI}do
local n=j[l]:gmatch"%S+"
for o in m:gmatch"%S+"do
k[o]=if l==1 then Color3.fromHex(n())else tonumber(n())end end
at[i]=k end
for i,j in pairs(at)do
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
local c=table.clone(at.Dusk)
local au="FishyUI"
local bo=au.."/theme.txt"
local b8=.45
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
local j=table.clone(at[i.base]or at.Amethyst)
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
if m=="b"and rawget(at,n)then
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
while j==b.DEFAULT_NAME or rawget(at,j)or b.Find(j)do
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
writefile(b.FILE,bm:JSONEncode{version=2,current=b.Encode(b.Current),mine=b.Current.mine==true,saved=i})end)end
function b.Load()
if typeof(readfile)~="function"or typeof(isfile)~="function"then
return nil end
local i
pcall(function()
if isfile(b.FILE)then
local j=bm:JSONDecode(readfile(b.FILE))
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
table.insert(b.Saved,{name=n,look=m})end end elseif isfile(bo)then
local j=readfile(bo)
if j~="Amethyst"and rawget(at,j)then
i={base=j,paint={},set={}}end end end)
return i end
local bp={b.DEFAULT_NAME}
function b.Find(i)
for j,k in ipairs(b.Saved)do
if k.name==i then
return k,j end end
return nil end
function b.Relist()
table.clear(bp)
table.insert(bp,b.DEFAULT_NAME)
for i,j in ipairs(b.Saved)do
table.insert(bp,j.name)end end
setmetatable(at,{__index=function(i,j)
if j==b.DEFAULT_NAME then
return c end
local k=b.Find(j)
return k and(b.Resolve(k.look))or nil end})
local function ao()
local i=c.Accent
local j=.3*i.R+.59*i.G+.11*i.B>.55
return j and c.Ink or Color3.new(1,1,1)end
local function bD()
if b.Painted.Window then
return b.Painted.Window.Sequence end
local i=c.LensTint
local j=Color3.new(i.R*.6,i.G*.6,i.B*.6)
local k=if c.PaneMid.G<.5 then math.min(c.PaneTransparency,.3)*.9 else 0
return ColorSequence.new{ColorSequenceKeypoint.new(.0,c.PaneTop:Lerp(j,k)),ColorSequenceKeypoint.new(.5,c.PaneMid:Lerp(j,k)),ColorSequenceKeypoint.new(1.0,c.PaneBottom:Lerp(j,k))}end
local function cJ()
return ColorSequence.new{ColorSequenceKeypoint.new(.00,b.Current.paint.Edge and c.EdgeMid or Color3.new(1,1,1)),ColorSequenceKeypoint.new(.40,c.EdgeMid),ColorSequenceKeypoint.new(1.00,c.EdgeLow)}end
local function b9()
local i=c.SheenTransparency
return av(0,i,.55,i+(1-i)*.65,1,1)end
local ca={GlassEdge="rbxassetid://108437916503362",GlassGlow="rbxassetid://99623734860368",Spark="rbxassetid://86707188750389"}
local g={Reflow=TweenInfo.new(.46,Enum.EasingStyle.Quint,Enum.EasingDirection.Out),DragReflow=TweenInfo.new(.3,Enum.EasingStyle.Quint,Enum.EasingDirection.Out),Settle=TweenInfo.new(.5,Enum.EasingStyle.Quint,Enum.EasingDirection.Out),Hover=TweenInfo.new(.2,Enum.EasingStyle.Quart,Enum.EasingDirection.Out),Leave=TweenInfo.new(.55,Enum.EasingStyle.Quart,Enum.EasingDirection.Out),Press=TweenInfo.new(.1,Enum.EasingStyle.Quad,Enum.EasingDirection.Out),Pop=TweenInfo.new(.34,Enum.EasingStyle.Back,Enum.EasingDirection.Out),Drop=TweenInfo.new(.42,Enum.EasingStyle.Back,Enum.EasingDirection.Out),Collapse=TweenInfo.new(.5,Enum.EasingStyle.Quart,Enum.EasingDirection.InOut),Reveal=TweenInfo.new(.32,Enum.EasingStyle.Quint,Enum.EasingDirection.Out),FadeIn=TweenInfo.new(.34,Enum.EasingStyle.Quint,Enum.EasingDirection.Out),PopOut=TweenInfo.new(.24,Enum.EasingStyle.Back,Enum.EasingDirection.In),FadeOut=TweenInfo.new(.24,Enum.EasingStyle.Quart,Enum.EasingDirection.Out),Scroll=TweenInfo.new(.55,Enum.EasingStyle.Quint,Enum.EasingDirection.Out),Intro=TweenInfo.new(.52,Enum.EasingStyle.Quint,Enum.EasingDirection.Out),IntroSoft=TweenInfo.new(.38,Enum.EasingStyle.Quart,Enum.EasingDirection.Out),Outro=TweenInfo.new(.2,Enum.EasingStyle.Quad,Enum.EasingDirection.In),Slide=TweenInfo.new(.42,Enum.EasingStyle.Quint,Enum.EasingDirection.Out)}
local d={ViewportFill=.94,MinWindow=Vector2.new(600,400),FooterHeight=28,ResizeGrip=18,HeaderButton=32,HeaderButtons=2,SliceBaseRadius=18,GlowRingInset=28,SidebarWidth=208,SidebarInset=12,BrandHeight=56,TabHeight=38,TabGap=4,TabRadius=10,IconX=12,IconSize=16,SubHeight=28,DrawerPadTop=2,DrawerPadBottom=6,BeadHeight=24,DragHold=.22,DragSlop=8,LiftScale=1.05,MagnetRange=44,PageHeaderHeight=60,PagePadding=14,ColumnGap=12,CardPadding=12,CardRadius=12,ElementGap=8,Grip=72,TapSlop=6,PingGood=100,PingFair=200}
d.RailX=d.IconX+d.IconSize/2
d.SubLabelX=d.RailX+14
d.HeaderReserve=14+d.HeaderButtons*d.HeaderButton+14
local bq={TabLens={Height=d.TabHeight,Stiffness=170,Damping=.8,MaxStretch=22,StretchPerSpeed=.045,Squash=5,PressX=4,PressY=2,FlareRest=.62,FlarePeak=.24},Bead={Height=d.BeadHeight,Stiffness=210,Damping=.75,MaxStretch=9,StretchPerSpeed=.035,Squash=1,PressX=0,PressY=0},Slot={Height=d.TabHeight,Stiffness=260,Damping=.78,MaxStretch=12,StretchPerSpeed=.04,Squash=3,PressX=0,PressY=0},ListLens={Height=28,Stiffness=320,Damping=.82,MaxStretch=10,StretchPerSpeed=.03,Squash=3,PressX=0,PressY=0}}
local f={LocalPlayer=aB.LocalPlayer,IsMobile=ap.TouchEnabled and not ap.KeyboardEnabled,ScreenGui=nil,Window=nil,KeybindFrame=nil,Toggled=false,Unloaded=false,Options={},Toggles={},Labels={},Buttons={},DependencyBoxes={},Signals={},UnloadSignals={},Icons={},Themes=at,ThemeOrder=bp,Theme=b.DEFAULT_NAME,StartTheme=b.START,Language="en",FontFamily="Gotham",AccentGradient=nil,Registry={},ActivityLog={},ActivityListeners={},CornerRadius=14,DPIScale=1,NotifySide="Right",ShowCustomCursor=true,Cursor="Default",CursorStyles={"Default"},ForceCheckbox=false,ShowToggleFrameInKeybinds=true,ToggleKeybind=Enum.KeyCode.RightControl,Scheme={BackgroundColor=c.PaneMid,MainColor=c.PaneTop,AccentColor=c.AccentDeep,OutlineColor=c.PaneTop,FontColor=c.TextPrimary,RedColor=c.Danger,DarkColor=c.PaneBottom,WhiteColor=Color3.new(1,1,1),Font=aX}}
local function a(i,j,k)
local l=Instance.new(i)
for m,n in pairs(j)do
l[m]=n end
if k then
l.Parent=k end
return l end
local function h(i,j,k)
local l=b7:Create(i,j,k)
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
local function cb(i)
i.Thickness=ab.Get("Border",1)end
function ab.Border(i,j)
local k=a("UIStroke",{ApplyStrokeMode=Enum.ApplyStrokeMode.Border,Transparency=j},i)
ab.Bound[k]=cb
if ab.Get("Border",1)~=1 then
cb(k)end
return k end
local aP={}
local function aI()
return ab.Get("TextSize",100)/100 end
local function aQ(i)
local j=i.TextSize
aP[i]=j
if aI()~=1 then
i.TextSize=j*aI()end
return i end
function ab.Apply()
local i=aI()
for j,k in pairs(aP)do
if j.Parent==nil then
aP[j]=nil else
j.TextSize=k*i end end
for j,k in pairs(ab.Bound)do
if j.Parent==nil then
ab.Bound[j]=nil else
k(j)end end end
local ae
local function bE(i)
if typeof(i)=="function"then
return i()end
return c[i]end
local function cc(i)
for j,k in ipairs(i)do
local l=f.Registry[k[1]]
k[3]=k[3]or l and l[k[2]]or k[1][k[2]]end
return function(j,k)
for l,m in ipairs(i)do
local n=m[3]
if typeof(n)~="number"then
n=bE(n)end
local o=1-(1-n)*j
if m[4]then
m[4]:Cancel()end
m[4]=k and h(m[1],k,{[m[2]]=o})
if not k then
m[1][m[2]]=o end end end end
local aY={}
local aJ=nil
local br={}
local aZ={Members={}}
local bF={aZ}
local function cK(i)
local j={hidden=i,stale=false,Members={}}
table.insert(bF,j)
return j end
local function cd(i)
local j=br[i]or aZ
j.Members[i],br[i],aY[i],f.Registry[i]=nil,nil,nil,nil end
setmetatable(f.Registry,{__newindex=function(i,j,k)
rawset(i,j,k)
aZ.Members[j]=k end})
local cL=1000
local bG,bH=0,false
local function cM()
local i=f.Registry
for j in pairs(i)do
if j.Parent==nil then
cd(j)end end
for j in pairs(ab.Bound)do
if j.Parent==nil then
ab.Bound[j]=nil end end
for j in pairs(aP)do
if j.Parent==nil then
aP[j]=nil end end end
local function e(i,j)
local k=f.Registry[i]
local l=aY[i]
if not k then
k={}
rawset(f.Registry,i,k)
br[i]=aJ
local m=aJ or aZ
m.Members[i]=k
bG+=1
if bG>=cL and not bH then
bH=true
task.defer(function()
bH,bG=false,0
if not f.Unloaded then
cM()end end)end end
if not l then
l={}
aY[i]=l end
for m,n in pairs(j)do
local o=bE(n)
k[m]=n
l[m]=o
i[m]=o end
return i end
local function ce(i,j,k)
if not k and i.Parent==nil then
return cd(i)end
local l=aY[i]
if not l then
l={}
aY[i]=l end
for m,n in pairs(j)do
local o=bE(n)
if l[m]~=o or not(k or m=="Rotation")then
l[m]=o
i[m]=o end end end
local function a6(i,j,k)
for l,m in ipairs(bF)do
if m.hidden or(j and m~=aZ)then
m.stale=true else
for n,o in pairs(m.Members)do
if not(k and k[n])then
ce(n,o,i)end end end end end
local function cf(i)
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
local function cN(i)
if not i.stale then
return end
i.stale=false
for j,k in pairs(i.Members)do
ce(j,k,false)end end
local function aq()
local i={}
return function(j,k,l)
local m=i[j]
if not m then
m={}
i[j]=m elseif m[k]==l then
return end
m[k]=l
j[k]=l end end
local function aK()
local i=b.Painted.Accent
return i and i.Sequence or ColorSequence.new(c.AccentDeep,c.Accent)end
local function cg()
local i=b.Painted.Toggles
return i and i.Sequence or aK()end
local function cO()
local i=b.Painted.Sliders
return i and i.Sequence or aK()end
local bI=ColorSequence.new(Color3.new(1,1,1))
local function aC(i,j,k)
return{Color=function()
local l=b.Painted[i]
if l then
return l.Sequence end
return k and k()or bI end,Rotation=function()
local l=b.Painted[i]
return l and l.Angle or j end}end
function f:Log(i)
table.insert(self.ActivityLog,1,{time=os.date"%H:%M:%S",title=tostring(i)})
while#self.ActivityLog>20 do
table.remove(self.ActivityLog)end
for j,k in ipairs(self.ActivityListeners)do
self:SafeCallback(k)end end
local function bJ()
local i=f.Scheme
i.BackgroundColor=c.PaneMid
i.MainColor=c.PaneTop
i.AccentColor=c.AccentDeep
i.OutlineColor=c.PaneTop:Lerp(c.AccentDeep,.35)
i.FontColor=c.TextPrimary
i.DarkColor=c.PaneBottom end
local cP={BackgroundTransparency=1,TextSize=14,TextXAlignment=Enum.TextXAlignment.Left,TextTruncate=Enum.TextTruncate.AtEnd}
local a_={Bold={FontFace=function()
return ah.Bold end},Medium={FontFace=function()
return ah.Medium end},Mono={FontFace=function()
return ah.Mono end}}
local function ac(i,j,k)
local l=Instance.new"TextLabel"
for m,n in pairs(cP)do
if j[m]==nil then
l[m]=n end end
for m,n in pairs(j)do
if m~="FontFace"then
l[m]=n end end
local m=j.FontFace
e(l,a_[if m==bn then"Mono"elseif m==ag then"Medium"else"Bold"])
if not k then
aQ(l)end
l.Parent=i
return l end
local function am(i,j,k)
local l=b6:GetTextSize(i,j,k,Vector2.new(4000,200)).X
return math.ceil(l*aI()*ah.Room)end
local function bK(i,j)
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
local a7,a8
local function aD()
if a7 then
return a7 end
local i=f.ScreenGui
local j=i and i.Parent and i.AbsoluteSize
if j and j.X>0 then
a7=j
return j end
local k=a5.CurrentCamera
return k and k.ViewportSize or Vector2.new(1280,720)end
local function ch()
local i=f.ScreenGui
if not(i and i.Parent)then
return a4:GetGuiInset().Y end
a8=a8 or math.max(0,-i.AbsolutePosition.Y)
return a8 end
local function ci()
local i=a5.CurrentCamera
return i and i.ViewportSize or Vector2.new(1280,720)end
local function cR(i)
local j=ci()
return Vector2.new(i.X.Scale*j.X+i.X.Offset,i.Y.Scale*j.Y+i.Y.Offset)end
local function cj(i)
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
local function bL(i)
if not i or i==""or i=="None"then
return"None"end
return cT[i]or i end
local function aw(i)
return i.UserInputType==Enum.UserInputType.MouseButton1 or i.UserInputType==Enum.UserInputType.Touch end
local function cU(i)
return i.UserInputType==Enum.UserInputType.MouseMovement or i.UserInputType==Enum.UserInputType.Touch end
local bM={}
local function aE(i,j,k)
local l=i.UserInputType==Enum.UserInputType.Touch
local m,n
local function o()
m:Disconnect()
n:Disconnect()
bM[o]=nil end
bM[o]=true
m=ap.InputChanged:Connect(function(p)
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
return cE.Network.ServerStatsItem["Data Ping"]:GetValue()end)
if i and typeof(j)=="number"and j>0 then
return j end
local k=aB.LocalPlayer
if k then
local l,m=pcall(k.GetNetworkPing,k)
if l and typeof(m)=="number"and m>0 then
return m*1000 end end
return nil end
local function bN(i)
local j={}
if cF then
table.insert(j,cD)else
if typeof(gethui)=="function"then
local k,l=pcall(gethui)
if k and typeof(l)=="Instance"then
table.insert(j,l)end end
table.insert(j,cB)
if aB.LocalPlayer then
table.insert(j,aB.LocalPlayer:WaitForChild"PlayerGui")end end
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
ad.connection=aO.Heartbeat:Connect(function(j)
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
local function bs(i,j,k,l,m)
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
local function ck(i,j,k)
if typeof(k)=="number"then
i[j]=k else
e(i,{[j]=k})end end
local function bt(i,j,k,l)
local m=e(a("ImageLabel",{Name="GlassEdge",Size=UDim2.fromScale(1,1),BackgroundTransparency=1,BorderSizePixel=0,Image=ca.GlassEdge,ScaleType=Enum.ScaleType.Slice,SliceCenter=Rect.new(50,50,78,78),SliceScale=math.max(j,1)/d.SliceBaseRadius,ZIndex=l or 1},i),{ImageColor3=function()
return b.Current.paint.Edge and Color3.new(1,1,1)or c.Rim end})
ck(m,"ImageTransparency",k)
e(a("UIGradient",{Rotation=104,Transparency=av(0,0,.50,.30,1,.08)},m),{Color=cJ})
return m end
local function a0(i,j,k,l)
local m=e(a("ImageLabel",{Name="Shadow",AnchorPoint=Vector2.new(.5,.5),Position=UDim2.fromScale(.5,.5),Size=UDim2.new(1,j*2,1,j*2),BackgroundTransparency=1,Image=ca.GlassGlow,ScaleType=Enum.ScaleType.Slice,SliceCenter=Rect.new(50,50,78,78),SliceScale=j/d.GlowRingInset,ZIndex=l or 0},i),{ImageColor3="Shadow"})
ck(m,"ImageTransparency",k)
return m end
local function cY(i,j,k,l)
local m=e(a("Frame",{Name="Specular",AnchorPoint=Vector2.new(.5,0),Position=UDim2.new(.5,0,0,1),Size=UDim2.new(1,-j,0,1),BackgroundColor3=Color3.new(1,1,1),BorderSizePixel=0,ZIndex=l or 1},i),{BackgroundTransparency=function()
return 1-(1-k)*(1-c.Calm)end})
a("UIGradient",{Transparency=av(0,1,.5,0,1,1)},m)
return m end
local function bu()
local i=c.PaneMid
return math.clamp((i.R*.3+i.G*.6+i.B*.1-.35)/.3,0,1)end
local function aR(i)
local j,k=b.Painted.Popups,b.Painted.Window
if j then
return b.Sample(j.Stops,i)end
local l=if k and#k.Stops>1 then.3 else 1
local m=c.LensTint
local n=(1-bu())*(.2+.8*math.clamp((math.max(c.Rim.R,c.Rim.G,c.Rim.B)-.58)/.42,0,1))*(1-.7*c.Calm)
local o=Color3.new(m.R*.54,m.G*.56,m.B*(.76-.2*c.Calm))
local p,q=c.PaneMid:Lerp(c.PaneTop,l):Lerp(o,.42*n),c.PaneMid:Lerp(o,.3*n)
local r=c.PaneMid:Lerp(c.PaneBottom,l):Lerp(o,.2*n):Lerp(c.AccentDeep,.08)
if i<.5 then
return p:Lerp(q,i*2)end
return q:Lerp(r,i*2-1)end
local function bv()
return ColorSequence.new{ColorSequenceKeypoint.new(0,aR(0)),ColorSequenceKeypoint.new(.5,aR(.5)),ColorSequenceKeypoint.new(1,aR(1))}end
local function a9()
local i,j=aR(.5),c.Accent
for k=1,20 do
if b.Contrast(j,i)>=b.READABLE then
break end
j=j:Lerp(c.TextPrimary,.1)end
return j end
local function ba()
return math.max(0,c.BorderTransparency-.12)end
local function bO(i,j,k,l)
i.BackgroundColor3=Color3.new(1,1,1)
i.BorderSizePixel=0
e(i,{BackgroundTransparency=l and"WindowClear"or"PaneTransparency"})
local m=aa(i,j)
local n=e(a("UIGradient",{Rotation=115},i),l and aC("Window",115,bD)or aC("Popups",90,bv))
if l then
e(n,{Transparency=function()
return av(0,.05*(1-c.Calm),1,.08*(1-c.Calm))end})end
local o=e(ab.Border(i),{Color="Rim",Transparency="BorderTransparency"})
a("UIGradient",{Rotation=110,Transparency=av(0,0,.45,.72,1,.4)},o)
local p=cY(i,j*4,.35,k-1)
local q=bt(i,j,"EdgeTransparency",k)
return{Corner=m,Border=o,Specular=p,Edge=q}end
local function cZ()
return 1-c.CardFill end
local function c_()
return b.Current.paint.Borders and.4 or.68+c.BorderTransparency*.3 end
local function cl(i)
return function()
return b.Painted[i]and Color3.new(1,1,1)or c.Deep end end
local function bP()
return.5+.28*math.max(bu(),c.Field.G)end
local function bb()
return if b.Current.paint.Borders then c.Rim else c.Rim:Lerp(c.LensTint,math.max(bu(),.85))end
local function bw(i,j,k)
local l=bO(i,j,k)
e(i,{BackgroundTransparency="PopupClear"})
return l end
local aS,aL,bc,ax=1,2,3,4
local function bd(i,j)
local k={t=-1}
k.Clip=a("Frame",{Name="Join",BackgroundTransparency=1,ClipsDescendants=true,Visible=false,ZIndex=j},i)
k.Ring=a("Frame",{BackgroundTransparency=1,AnchorPoint=Vector2.new(.5,.5)},k.Clip)
local function l(m,n)
local o=a("Frame",{BackgroundTransparency=1,Position=UDim2.fromOffset(n,n),Size=UDim2.new(1,-n*2,1,-n*2),ZIndex=m},k.Ring)
a("UICorner",{CornerRadius=UDim.new(.5,0)},o)
return a("UIStroke",{},o)end
k.GlassStroke,k.RimStroke=l(1,0),l(2,1)
e(k.RimStroke,{Color="Rim",Transparency=ba})
e(k.GlassStroke,{Color=function()
return aR(math.max(0,k.t))end})
function k.Place(m,n,o,p,q,r,s,t,u)
m(k.Clip,"Visible",p>=1)
if p<1 then
return end
local v=3
local w=if n<=aL then not o else o
local x,y,z,A
if n%2==1 then
x,y=w and q-p or s-v,n==aS and r or t-p
z,A=w and 0 or p+v,n==aS and p or 0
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
k.GlassStroke.Color=aR(B)end end
return k end
local function bx(i,j)
i.BorderSizePixel=0
e(i,{BackgroundColor3=cl"Cards",BackgroundTransparency=cZ})
ab.Corner(i,j,"CardCorner",12)
e(a("UIGradient",{},i),aC("Cards",90))
return e(ab.Border(i),{Color="Rim",Transparency=c_})end
local function aT(i,j,k)
local function l()
return not k and b.Painted.Fields end
i.BorderSizePixel=0
e(i,{BackgroundColor3=function()
return l()and Color3.new(1,1,1)or c.Field end,BackgroundTransparency=function()
if l()then
return.12 end
return math.min(c.FieldTransparency,.5+.4*math.max(bu(),c.Field.G))end})
ab.Corner(i,j,"ButtonCorner",9)
local m=a("UIGradient",{Transparency=av(0,0,1,.35),Rotation=90},i)
if not k then
e(m,aC("Fields",90))end
return e(ab.Border(i,.78),{Color=bb})end
local function cm(i,j,k,l)
local m=f.Registry[i].BackgroundTransparency
local function n()
local o=m()
return k.Disabled and o+(1-o)*.5 or o end
e(i,{BackgroundTransparency=n})
return function()
l.TextTransparency=k.Disabled and.5 or 0
i.BackgroundTransparency,j.Transparency=n(),k.Disabled and.9 or.78 end end
local function bQ(i,j,k,l)
local m=a("Frame",{Name="Fill",BackgroundColor3=Color3.new(1,1,1),BorderSizePixel=0,ZIndex=j},i)
e(a("UIGradient",{},m),{Color=k,Rotation=function()
local n=b.Painted[l]or b.Painted.Accent
return n and n.Angle or 0 end})
return m end
local function bR(i,j,k,l)
local m=e(a("Frame",{Name="Knob",AnchorPoint=Vector2.new(.5,.5),Size=UDim2.fromOffset(j,j),BorderSizePixel=0,ZIndex=l},i),{BackgroundColor3=function()
return(b.Current.paint.Knobs or c.Knob.G>.5)and c.Knob or Color3.new(1,1,1)end})
if k then
aa(m,k)end
e(a("UIStroke",{Transparency=.65},m),{Color=function()
return b.Current.paint.Knobs and b.Luminance(c.Knob)<.2 and Color3.new(1,1,1)or c.Ink end})
return m end
local function bS()
return b.Painted.Tabs and.25 or.62 end
local function aU(i,j,k,l,m)
local n=e(a("Frame",{Name="Lens",AnchorPoint=Vector2.new(.5,.5),Position=UDim2.fromScale(.5,.5),Size=UDim2.fromScale(1,1),BackgroundColor3=Color3.new(1,1,1),BorderSizePixel=0,ZIndex=k},i),{BackgroundTransparency=bS})
aa(n,j)
e(a("UIGradient",{Transparency=NumberSequence.new(0,m and 0 or.63)},n),aC("Tabs",0,aK))
if l then
e(a("UIStroke",{ApplyStrokeMode=Enum.ApplyStrokeMode.Border,Transparency=.6},n),{Color="Accent"})end
return n end
local function be(i,j,k,l,m)
local n=a("Frame",{Name="Tile",AnchorPoint=Vector2.new(.5,.5),Size=UDim2.fromOffset(k,l),BackgroundColor3=Color3.new(1,1,1),BorderSizePixel=0,ZIndex=j},i)
aa(n,m or 8)
e(a("UIGradient",{Rotation=45},n),{Color=aK})
return n end
local function c0(i,j)
local k=math.max(i.AbsoluteSize.X,i.AbsoluteSize.Y)
local l=e(a("Frame",{Name="Pulse",AnchorPoint=Vector2.new(.5,.5),Position=UDim2.fromScale(.5,.5),Size=UDim2.fromOffset(0,0),BackgroundTransparency=.72,BorderSizePixel=0,ZIndex=j or 5},i),{BackgroundColor3="Accent"})
aa(l,999)
h(l,TweenInfo.new(.55,Enum.EasingStyle.Quint,Enum.EasingDirection.Out),{Size=UDim2.fromOffset(k*1.3,k*1.3),BackgroundTransparency=1})
task.delay(.6,function()
l:Destroy()end)end
local function cn(i,j,k)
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
local function a1(i,j,k,l)
local m=k.Axis~="X"
local n,o=m and i.Position.X or i.Position.Y,m and i.Size.X or i.Size.Y
local p={value=0,velocity=0,target=0,targetFn=nil,length=k.Height or k.Width,press=0,pressVelocity=0,pressTarget=0,holdUntil=0}
local function q()
if p.targetFn then
return p.targetFn()end
return p.target end
local r=aq()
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
local ai={New={},Lists={}}
function ai.Clip(i,j)
local k=ai.Lists[i]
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
function ai.Look(i)
local j={}
for k in pairs(i)do
if ai.Lists[k]then
ai.Clip(k,j)end end
for k,l in pairs(j)do
k.Visible=l end end
function ai.Sort()
ai.Due=false
local i,j={},{}
for k,l in ipairs(ai.New)do
local m=l:FindFirstAncestorWhichIsA"ScrollingFrame"
if m then
local n=ai.Lists[m]
if not n then
n={}
ai.Lists[m]=n
local function o()
if#ai.New>0 then
ai.Sort()end
ai.Look{[m]=true}end
for p,q in ipairs{"CanvasPosition","AbsoluteSize","AbsoluteCanvasSize"}do
m:GetPropertyChangedSignal(q):Connect(o)end
m.Destroying:Connect(function()
ai.Lists[m]=nil end)end
table.insert(n,l)
i[m]=true elseif l.Parent and not l:FindFirstAncestorWhichIsA"ScreenGui"then
table.insert(j,l)end end
ai.New=j
ai.Look(i)end
function ai.Add(i)
table.insert(ai.New,i)
if ai.Due then
return end
ai.Due=true
task.delay(0,ai.Sort)end
local function co(i,j)
local k=a("Frame",{Name="Chevron",AnchorPoint=Vector2.new(.5,.5),BackgroundTransparency=1,Size=UDim2.fromOffset(10,10),ZIndex=j},i)
local l={}
for m,n in ipairs{45,-45}do
l[m]=a("Frame",{AnchorPoint=Vector2.new(.5,.5),Position=UDim2.new(.5,0,.5,m==1 and-2 or 2),Size=UDim2.fromOffset(6,1.5),Rotation=n,BorderSizePixel=0,ZIndex=j},k)
ai.Add(l[m])end
return k,l end
local function c2(i,j)
local k=a("Frame",{Name="Check",AnchorPoint=Vector2.new(.5,.5),Position=UDim2.fromScale(.5,.5),BackgroundTransparency=1,Size=UDim2.fromOffset(12,12),ZIndex=j},i)
local l=e(a("Frame",{AnchorPoint=Vector2.new(.5,.5),Position=UDim2.fromOffset(2.9,7.3),Size=UDim2.fromOffset(0,2),Rotation=45,BorderSizePixel=0,ZIndex=j},k),{BackgroundColor3=ao})
local m=e(a("Frame",{AnchorPoint=Vector2.new(.5,.5),Position=UDim2.fromOffset(7.3,5.6),Size=UDim2.fromOffset(0,2),Rotation=-50,BorderSizePixel=0,ZIndex=j},k),{BackgroundColor3=ao})
aa(l,1)
aa(m,1)
ai.Add(l)
ai.Add(m)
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
local i=aB.LocalPlayer
if not i then
return end
local j,k=pcall(function()
return cC:GetCountryRegionForPlayerAsync(i)end)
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
local bT,aM={},nil
function af.CountFrames(i,j)
bT[i]=j or nil
if next(bT)==nil then
if aM then
aM:Disconnect()end
aM=nil elseif not aM then
local k,l,m=0,0,.25
aM=aO.Heartbeat:Connect(function(n)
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
table.clear(bT)
if aM then
aM:Disconnect()end
aM=nil
if af.Timer then
task.cancel(af.Timer)end
af.Timer=nil end
local bf=au.."/setup.json"
local an={FontFamily="Gotham",Pill=""}
local function bg()
if typeof(writefile)~="function"then
return end
pcall(function()
if typeof(isfolder)=="function"and typeof(makefolder)=="function"and not isfolder(au)then
makefolder(au)end
writefile(bf,bm:JSONEncode(an))end)end
local function c3()
if typeof(readfile)~="function"or typeof(isfile)~="function"then
return end
pcall(function()
if not isfile(bf)then
return end
local i=bm:JSONDecode(readfile(bf))
if typeof(i)~="table"then
return end
for j,k in pairs(i)do
if typeof(k)==typeof(an[j])then
an[j]=k end end end)end
local function c4()
an.FontFamily,an.Pill,an.SoundEnabled,an.SoundVolume="Gotham","",true,.6
if typeof(delfile)=="function"and typeof(isfile)=="function"then
pcall(function()
if isfile(bf)then
delfile(bf)end
if isfile(bo)then
delfile(bo)end end)else
bg()end end
function f:SetLanguage()
return true end
function f:T(i)
return i=="factory_reset"and"Factory Reset"or i end
local bh={{Name="Gotham",Font=Enum.Font.Gotham,Weights={400,500,700,900}},{Name="Builder",Font=Enum.Font.BuilderSans},{Name="Roboto",Font=Enum.Font.Roboto},{Name="Nunito",Font=Enum.Font.Nunito,Label=11},{Name="Ubuntu",Font=Enum.Font.Ubuntu},{Name="Source",Font=Enum.Font.SourceSans,Label=12},{Name="Titillium",Font=Enum.Font.TitilliumWeb,Label=12},{Name="Josefin",Font=Enum.Font.JosefinSans,Label=11},{Name="Oswald",Font=Enum.Font.Oswald,Label=12},{Name="Merriweather",Font=Enum.Font.Merriweather,Room=1.08},{Name="Fredoka",Font=Enum.Font.FredokaOne,Weights={400}},{Name="Mono",Font=Enum.Font.RobotoMono,Room=1.12}}
for i,j in ipairs(bh)do
j.Family=Font.fromEnum(j.Font).Family
j.Weights=j.Weights or{400,700}
b.Fonts[j.Name]=j end
local bU={[100]="Thin",[200]="ExtraLight",[300]="Light",[400]="Regular",[500]="Medium",[600]="SemiBold",[700]="Bold",[800]="ExtraBold",[900]="Heavy"}
local function bi(i,j)
return Font.new(i.Family,Enum.FontWeight[bU[math.clamp(math.floor(j/100+.5),1,9)*100]])end
local function c5(i)
if i.Learned then
return true end
local j,k=pcall(function()
return b6:GetFamilyInfoAsync(i.Family)end)
if not j or typeof(k)~="table"or typeof(k.Faces)~="table"then
return false end
local l,m={},{}
for n,o in pairs(k.Faces)do
local p=typeof(o.Weight)=="EnumItem"and o.Weight.Value or tonumber(o.Weight)
if p and bU[p]and not l[p]then
l[p]=true
table.insert(m,p)end end
if#m==0 then
return false end
table.sort(m)
i.Weights,i.Learned=m,true
return true end
local function by()
local i=b.Current
local j=b.Fonts[i.font or an.FontFamily]or bh[1]
local k=i.set.Weight or 500
local l=math.min(900,k+200)
local m=j.Name..k
f.FontFamily=j.Name
if ah.Id==m then
return false end
ah.Id=m
ah.Bold,ah.Medium=bi(j,l),bi(j,k)
ah.Mono=if j.Name=="Mono"then ah.Bold else bn
ah.Room=(j.Room or 1)*(1+math.max(0,l-700)/200*.08)
f.Scheme.Font=ah.Bold
return true end
function f:SetFontFamily(i)
local j=b.Current
if j.font and not self:_mayRestyle()then
return true end
an.FontFamily=(b.Fonts[i]or bh[1]).Name
bg()
if j.font then
j.font=nil
b.Save()end
if by()then
ab.Apply()end
a6()
return true end
local cp,bj,bV
do
cp=as"SoundService"
local i="rbxasset://sounds/electronicpingshort.wav"
an.SoundEnabled=true
an.SoundVolume=.6
local j={ToggleOn={Speed=1.65,Volume=.30},ToggleOff={Speed=1.12,Volume=.24},Tick={Speed=2.30,Volume=.07,MinGap=.035},Tab={Speed=.72,Volume=.26},Open={Speed=.95,Volume=.32},Close={Speed=.66,Volume=.26},Hover={Speed=2.60,Volume=.045,MinGap=.05},Deploy={Speed=1.35,Volume=.24},Press={Speed=1.90,Volume=.16}}
local k
bj,k={},{}
local function l(m)
local n=bj[m]
if n and n.Parent then
return n end
local o=j[m]
local p=a("Sound",{Name="FishyUI_"..m,SoundId=i,PlaybackSpeed=o.Speed,Volume=o.Volume,RollOffMaxDistance=0},cp)
bj[m]=p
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
bg()end
function f:SetSoundVolume(m)
self.SoundVolume=math.clamp(tonumber(m)or.6,0,1)
an.SoundVolume=self.SoundVolume
bg()end
function f:PlaySound(m)
ae(m)end
function bV()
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
local F=l:ToLocal(ap:GetMouseLocation()).X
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
local O=aq()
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
local ar=T[_]-R[_]
if math.abs(ar)>.12 or math.abs(S[_])>3 then
S[_]+=(ak*ar-2*math.sqrt(ak)*al*S[_])*W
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
local ar=math.floor(math.min(math.max(s,al),_/2,math.max(aj,4))+.5)
local ay=z and math.floor(ar*math.clamp(1-ak/6,0,1)+.5)or 0
local az=t and X or X-ay
O(m,"Position",UDim2.fromOffset(W+J,az+K))
O(m,"Size",UDim2.fromOffset(_,aj+ay))
O(r,"CornerRadius",UDim.new(0,ar))
local aA=math.floor(math.clamp(1-math.abs(R[P]-A)/p,0,1)*18+.5)
O(L,"Position",UDim2.fromOffset(0,w[2]-az-B*aA))
O(L,"Size",UDim2.fromOffset(q and o or _,p))
O(L,"Visible",aj>26)
O(M,"Position",UDim2.fromOffset(W-20+J,az-20+K))
O(M,"Size",UDim2.fromOffset(_+40,aj+ay+40))
for aF,aG in ipairs(N)do
local aH=if aF==2 then y.X-Y else W-x.X
local aN=math.floor(math.clamp(math.min(aH,aj*.5,k*(1-ak/4)),0,k)+.5)
aG.Place(O,t and bc or aS,(aF==2)~=t,aN,W+J,X+K,Y+J,Z+K,t and 4000 or aj+ay)end
if not U and not V.gone and math.abs(R[P]-A)<=3 then
V.gone=true
task.defer(function()
H:Destroy()
if f.Unloaded or not n.Parent or n:FindFirstChildOfClass"UIScale"then
return end
local aF=a("UIScale",{Scale=1.025},n)
h(aF,g.Settle,{Scale=1})
task.delay(g.Settle.Time,function()
aF:Destroy()end)end)end end
function V.Close()
U,m.Interactable=false,false
for W=1,4 do
S[W]*=.3 end
ad.Wake(V)end
V:Render()
ad.Wake(V)
return V end end
local ar,bz,aF,a2,cq,cr,aj,bW,cs
do
local i="iVBORw0KGgoAAAANSUhEUgAABAAAAAEYBAMAAAAwjpnhAAAAG1BMVEX///////////////////////////////////8HBRbfAAAACXRSTlMAKFB9r+taqv8mVsscAAAcaUlEQVR42u1dPXPcRrY9AKmmI7vJQHa0DzMBxdA/wT/B8UbQBEOFJAPtWAHXYiDPMpCYPWqCITbZ2OvV5rIk59RXFTnBEPrYKlvBqCnZr5awDbygu9EXPRiSkvbVC3BPlaTRDNBfuH37nntvNwBGoxEEEsXbz/H7PoD5L/DbvQh5CiCQKI693x6YP3fNzaG51n5+HiF/acp4Zu59KFH88iV+vfMFfrv/OX5/RO4JJIo35NonpGz7+1tzz8sv8NsPX+LXb73flfl84Uv8+h1puzL//vIlfv27+f+8KeM7rw1N7n/Ic6DZYAFgAWCwADBYABgMBoPROD9AaDgm5biWAysAc4YHX/gSv/7jc/z+2PDSZ4bDWj45T+6134cR8n8Z7urz1GPz502E/IXhwPcNbz4m/DbwOOy3hHc/83iw/xvl8bb9T0g7Kcduav/ZBmAjkMECwGABYLAAMBgMBqNZfgDLH20s/LkXr6Yc9M4X+O17wmGPSRzbj5Nbnmzj2P809dgybfz8GanD5+AWlovD49m0jSBlpuTeecOv92mnSRv+1fD+sw3ARiCDBYDBAsBgAWAwGAxGs/wAln9Sf8D3hIsGJGa973HcZybv3HLcOZL37ue873u89iHh0Y89nqu8+9+QmL3ltD7/fenl9Nsyfib9+47EyZVpx5OG959tADYCGSwADBYABgsAg8FgMJrlB5gzPPQxyXn3Y+J2f/sPJrf8occzHxgO+oJwWspT52ti5ZRn+zw59PgsCMd+WbOHXnl10DJsLH3uc/z+lPD1fVJ3k/vPNgAbgQwWAAYLAIMFgMFgMBjN8gP4nPGxt0fd/mb3lz8l+e3HHk99bH6/4+W4/0zy6v14NuWxDzwui5oyvvX4scUFUi/No/c/0/bVceam9Z9tADYCGSwADBYABgsAg8FgMJrlB6Dn5f3Ly2/3c8gpz/X3nM8TDkrPvafxaHpGneXYNu/9ufkzK6ZOc9x9/k7rp5z8kbf//h7pI+XYTe4/2wBsBDJYABgsAAwWAAaDwWA0yw8wR/a9v/Ti1cfeeXr0vPwXJG7+xsulpzFoe6/dQ1+X8055bN25dqFXdt1+evrbQ+8sP//cvbCmrU3tP9sAbAQyWAAYLAAMFgAGg8FgNMsPQPPev4U7T+4F2QdPuaOfv055aUjO05vzeHJaw3mDmt9D8s69Z179LwjP9cu84J3JX/fePxvHf1Lzjr+m9p9tADYCGSwADBYABgsAg8FgMJrlBwi899/d9+LNlOs+IWfl7cOdcffkjHPyAu899995HHauJsf+Xg0Pfu7ltVfWMu9sv5+9c//pOXkXPL7c5P6zDcBGIIMFgMECwGABYDAYDEYz/QAK1fPzH3k81L5Pz+5RD2fw1JeGK//dy5m3efVPyD76hzX1Uj4czHh3H83lT0n7fiDv/rvr8XyF6vn+d0kdTe4/2wBsBDJYABgsAAwWAAaDwWA00w9wbN6P9y3c2fiPPa76xvDZO4TrWh7s55/freGyPxMO/Ii88/4ZaQPlqXM19aek3J+99/GlpC1PvDZa3v625rz+JvefbQA2AhksAAwWAAYLAIPBYDCa5wewPPMXkvNuuWpKeOYzwlN/IPnt/jv0Qo/bnhbLDma8n2+fNtKLy9+r2U8P0uYX5t/nXswepIy7mM4FaGL/2QZgI5DBAsBgAWCwADAYDAajmX4Aeg6ePUvugbfH3HJImvdel3d+l3DN0NsLb/mqPevumVe+5cnzpO7jGk79xIu5/+zlxd/zyg69WP63mH4nQBP7zzYAG4EMFgAGCwCDBYDBYDAYzfMDHHt72Z97+ef0d8slvyc8lvLZN+S8e1qG5bk23v2IxMPf1Jyb99iLx9PzDPdpBwgHp1z6qRdXD0m/7Dl5c9479prYf7YB2AhksAAwWAAYLAAMBoPBaJYfYK7mXfUvyBn4Kfk+RTWP/WXNeXtvzPf3yRn7d+Fy5S3nnSO5689r4uKUu77w9rTPezF3W/9bL/d+znvHXh2Xbnr/2QZgI5DBAsBgAWCwADAYDAajWX6AeRLbfl6TG3/f46D0jLv7hE9SjnqPxMSfeWfi75tr7B77O2SvuiJ1759SluXvT2e8Q8/W9fSUvfa0H03uP9sAbAQyWAAYLAAMFgAGg8FgNMsPQOPbL0gu+hyJZdPceMsv75D98288jhp4OfbPZuzDv1cT6647J4+CnqEPTMfE7Zn792e8/4/eQ7l1U/vPNgAbgQwWAAYLAIMFgMFgMBjN9ANQf4DNRX9qzsSn587TveePavLZQ8KjHxpO+v2MfHcbU39Yc/884bL++/vou/UsN35E8vRnvffvrfnuqXc+QJP7zzYAG4EMFgAGCwCDBYDBYDAYzfIDhF5M+njGO/AoB73v5dQfe7FwhWqcuu7d9ve9vezweLJ/Jj688uGV7b9b7wGJ1ytU3w0wT/jydw3vP9sAbAQyWAAYLAAMFgAGg8FgNMsPMF/DFe25+HXn2lNO/EvN/vSAvNvu6Zf49Z/kHXsK1f3pj8mf/RqOO0fi17QM+m69u6Revw4aU98nnN5/D2CT+882ABuBDBYABgsAgwWAwWAwGM3yA9iY+EvCh/3c+G9RjTtTruzz4NDLofc5qOWnD8hZeX83OesPPa5N75/3zu+/QM7YA6oxd8uL35L2+7F+G5f/oeH9ZxuAjUAGCwCDBYDBAsBgMBiMZvkBaGz5ey8f/iV5Px09D+9nw0lfkn/ve/ntc+S9efe8OLqC28P+xDsvP6w51y6oybu3mK/JnZ/33tt3z+PIdA//44b3n20ANgIZLAAMFgAGCwCDwWAwmuUH8PeX07ixf+68ve4t2eP+qGZ/vS2H5tfvexX78fjU47mhudeey3+ftIGeaQDC048Jx/7OO/+f5sS/8c7sb3L/2QZgI5DBAsBgAWCwADAYDAajWX6AeZKbrmoumPPOxT/28uK/q4l1W25613y+QPLn6f75fUzH4cu1ycu7rzvDz7ZvH9Xz9uYIP39EOLbv87C59U3uP9sAbAQyWAAYLAAMFgAGg8FgNMsPQHPj7bvujsk75uj+9pc1e9R9nmpz52ks3M+N9/nwI3JP6nHhlyQeTtuS1nDfhzUc+SmJx8/XtKPp/WcbgI1ABgsAgwWAwQLAYDAYjGb5Aea98+oUqjny9kz8CyT2TfPm7xLOmqKaGz9Hzqmb987he0HevXffe5ceCFd+a77zz8Xz4+j+2fl++22M/DnJk39Zc15f0/rPNgAbgQwWAAYLAIMFgMFgMBjN8gNcIDzXf7+dz0EfGK5p95q/Je+1u+PxUPruPHqvhT0nz49xBzNy5FOPH6ua32hM/rlp4y81+/ODGp7e1P6zDcBGIIMFgMECwGABYDAYDEaz/AD+u+hDbz+5fX/eY+8sPHpm/g/eu/Us6Jn5dz0eSnly3Tl6ATmnz56n9w+St3/s5fY/IvnuIcmz98/8V4QHz5MYfFP7zzYAG4EMFgAGCwCDBYDBYDAYzfIDXPgSv/7T5Lw/J3nvinDhl2R/+kMvt93msz8ke+OVx4ln7aNPCYdNPQ6sUN3/Tjn5vse1KY+ndRyTmD59D6CfD9Dk/rMNwEYggwWAwQLAYAFgMBgMBoPBYDQEQfmpmyXvXYr449S94vInr85V4AfUO6OOuhKrl4rYfKBX6ttEPPBKw+Bc3QC8C/WgTA3N9NfdwTnHVNdT7Z2I8QEPjgjAwnUcvG9Bqy3/XrEhARSHyXvce+7HP6OOup4sXAfw4469c6v8wV3ZkzhIILaQX6s2D+dpoNiauu7KH66VfxP0cZBUv+7n12oLrKlWbMia9tXdf17M25LXgZU4Oe0JifXF8svJNh3dln+vfjYILlVLXG1VbwSAFnCp0u2yN39aPHXkZ9QBrAPSv/Y6AHxmr+y4X5bLTkjgErABhGs71fGdMTBnU+zu4idplHtNmWqdqL15g7SNfCuB0LXGjEH4zeF7KwHrB+jIIq2rEVdatiUd9/yxtFYZ3SLFSuy1Uz8d7/lj6arf+yINYtqc8IapeBGITmn5hkShCuXVASzIAhe9azvA5MiNaFSMDZwf5DImKlgTspiQu0ULxeQI1c4BotuNvRqy8Xg8rj6FIdqLYRujqQGXQFcGXaeEg5phl4WyI0G/xaTSL4licqQQLH+oI0hEOBwijKfnmXsGladBBmkDxeFuRQIWJCYKqjhCQAWlBQBLsbcEHQ69KaFbIaLTG74gMflKFf1qHQDWcZhOd+Jg+/am7Z/AycAgRXlzvn0TFzs43E4DIjjF4fbtXnVqiNWtdnul69UxGAy8pTxLASD35mZcKAHRlkE7ni0A3V6Ew5sIb3Sn+rEDJOT/k6+2b/fHmJaVdxSADvIkq1MBHUx6qRm2/M846Gm4QRIbsjhMMFTk5nVMdmSugpMjfEqLKg42lVdHgCSrTFg72h3kvcqo976pTLt1s5rcrtQBLMg8iaY6+WMCZH82MtxB6maprTvKkKVhlCdIXN8ibWHspnRqdFoA0D51yIX+dbypJy5teOFfGwOegum1JSZJliL0a5kkHeRkmdBjMNh0c1f0+gbfxOcXABEVI2CoplWAzN2iPXJtd4O0IXGYANlNJ4ULMt8OMRpC3k7J9JTFYZLdVETcV7vdtRxQQXe1SzRnGAMiqujO7lZLBu2KkrENq9QBrGMkkFU7sYYddGOcYMF0VnQN4nLklAD2gFdAXLjBMWvrkIjtlQjFeKz8SSdWr5LBCwMAyAdZGgCIKipOBcjGqqALhqcCpTaydsdAuFaZjdsiwsiSGKHHQMRwc1dslWUFK/G5BWADPyVAdguXpgQgO/3+K9JYatlmOSTrGCHWM3vopqeQRQJkyq34V1rttgSggnbLiHqBWHcmRJ4462i1rf91XVp38jGkKmBB5gmQ+lIM0V4GrN4K2iXc4AcxCkBByFIAYqu/MxVQtXs4GPTH1QVzdau1tOLsmyKIgSirsfJ0dQNVlAuGbyYixuuxntnjo4p2jHI9LhvGKNNj0FkBdm0DO7Sg5fMKwKrMdwDgJA1u+DZa6jpSp+oiTOwgWT0kZJ4gyoE0QOYsvACvAGDPiXsEACNg6FZ+YNmoAIycqhYtFOODzbEzNIR0a2tGrch1jKYCXAKZXmYTxJgR/1qVwUp/C1jpb8nwqlsWIHrfxIAT2w4m2wmAQWXB1GzBt3A/6vejAAAUnVFJMNU6z2jN/2KkY3C7KsoZYozQkXqwojwRV2NEcA0UUWFX6d5mjUKvFwDRstOJ2oHdbtlC0/6LlwFoxYkaQpgd6Wcb4BUEMiAJYvK8A11MUX4hkI9fjxMgG7+emI6eINQqIJ8kIkLibLFBkg2G5aAbaRqOPJlakHmCGD4pUjhRZPkdE+h7tYFacpzYSf+GDC6RKkRklx5qGCy0tDVekqMCy7iiP96ozEoBFIhtyzVSdU7HBxRknljzWOAVwiUJhQQY6ukUwBHC7NYUHZ7hB+iUpmqWRstOpvsHibbyTQOXlgDRrtgxIQiv39syhEoBSPVllJLppYLYfyNT7cCtXWm0jOFWGCfbKM0da4shG25ITYJ1HcYHRurQK0PuO7sUoD52wjeo+GWqDlGip0MkWJBAsLZTim2HLD1by67a/BqAK5FdjDIlu+Y5hatRhQmkUy5IqE/OabIrKBl/hCLQzVOIITHJAWTqY2NTu6tPziMAIYCIrqdGrBda0B6alS2jbbN0tiFrFZTUxl5iL5N09Zx2QiawKtbei6FVAaRZHfyU6Ouym0YFlHVUV2htAUTZezhENbnJe71er2cHrgAu42ATF5GpchkmS0/oXA/XAGBXlfaoQhuTXq/XO0JLaysyerL6BBIE52ymRILlCEeGUCZIkGKwbUxLAHEOLJSKSYlzCYAol3GnxnEZr8cwFoF5DrvjI+PwGJ3eykL3Ss8kIgBx1SIqEMOqWK1utZgZK0BYvSSifMdelxm9KwvPriYKQOB/qqtUOeJBuRhrO1qcvkbGAGSeaEteGLU7ciXsWfp2GT/pD7dKXbSbQq8VtxUK51nsbiABLnYrjgFX0NnIESL/aznO/9ZcQsSEl11etlGD8ywtoa/Gy1H7y2ATQQcoSn/sYM84PM7wO2bmWWdKEK9FYS0ERdZJo2KJ9epUQDGyTRy566zXqDLJk4oCAJbajjGKXgwnACWhWnZ/z0ahWRCx2kJaQmF9Y9I+4hMn7kPbxB0cOl9GW+bI0rBNfRoFcB5drbVklgIjrTtlVq5mnRUznajF0I7Po1nCejVuzeuoOPjqHd3M2mbMq/PcrdSXSwHI0jC2KlZEzgwxKiCzFcdISlVsLGZRFW5bh7YAMkqtxYaUmVU7xDoM/Efd7/f7/Sjs9/v9vi09oKtvlRiKyAg4ACFPrPdnhxCSVGvjgjBFaVkP8WlEM5fU6ZEVwO7RQRLn3hhEdpAl0IveyS04XyqnqnGUfB0nGG5hKsrQ9S2YmoZ2YVzdQdcNYqY+iRPjDbBWlITME6T/5dYZaBPQGaOGJ5fXpVGc6DoGZYuCKjfcjIGli6W3XEFJYPhHICrqbL0aq8YNrfpYe4akx9k7GJXGW2CWr06AvDqXL/+BFN0C8Pp1AmSbnQhYsW1/ZXlgF6dHnjvIANyGKFshjJZR0jhNZC5MuChOxsmVdwgGrbbbbep3zLEMZGqKUIl2u92+dLo9tdRuy6Dd1n+3yiFRwaVYbJDVO4O0KjYEsa2cL8CyHaKK98o64rJFpo7QSFE2GAyU854n2MEasgQLOHGezBgQzsuVVTSKmeZJAKgwFlHhHGJZyQYTU0ppeouoqCjQqflbTA40wc92N8cKsWm7MgK32i77NMvnYgTNWJUKW+aJTSZ2EmRZChQJxCUMkLzDEhB4Ki/TXoR81tr4HhgiWNmSGJ19nbYCxLsGOOKchEky061JAuT4LAbEdechzLFciQlA5Y4FpGRl2cPKFl5ZfVuqXc0Gi9KMc0pBz8Re36UcYKV/w1csZKgnibZiq66IWgWQJ9Be8h0rU6aYwbYjgLtp/hUQFO+4BER5ipAGUZRc6S7KKQHIxr4FNi0dE4WlT44ALH1yhKClXJEACH8TSK2KLWCD3CLLjC9gIyCRR6uKcRmJqSMpW2TrCLp2ebLP9jK2tXtj5epxi0TmMiWvBovFWeaNxImS2opX9BmKKE+mJyiRP08PhHGCDEEbN0YJgO7iojZds7HR+gEQkD7NUAAjXImuBot2Wko6FeOKgOJEC+jZiQylEZh5xv2uQnuxxow8DwsYDBQGg8FAFfRak8Bxg4h0qWKL0q/auWFVgFksNN22qtiuwpkLvpZ17AXtdnul8jBkjtUbwBBYaoEqn9dYWsTrs0jAReCmKg6nbGXjDioc77XfaRqQecGIIgGwCSBciQHRXgR0YN/EkPcQ4zK2bZ+CWQpARFhaLOkRMudDdHYBhq8oM3pXFuBws6qzzo2s6uwvVdOqxORgk4SuRZQnVsVmpV9VGhY4LJ/XHmLY67SP2V9qTR1FORWsv07ITLTCGNmfAeBHMii3UyDfPqMnKgCy/lcJWV1kxUpAjeWgp09v0/3noPeVDpaMFfTSg2JysO3bo3m9DqIKoAOUSXAZJHa3PZGEArKdd3lcswUg643HlNW8CxG05lFGQt0tTLaTjIauMQJOFFDsOH4PVZqAeUL8BfY6q9uF77HRIzw+8rSx0oN4snk0OagMzO54fGYmnQsBRZ6ZMqIzVc96/R2xcaecD9mgP07DGFEx/mo78Y0qJ9LUdivtVKMADsZjS49LP5/odnsRmfLCxmuKDxIAYDB4L2tPBaZqgdSNyIKZcFlqu6otf61i3Zy2JqBzumvtoK9bMI+26mC2dWSDwV+RVBz2KhvjIoDs9nbi9+7MnpQhoAXPdC15cFLz3ZQAkB8Ge4DA4WBKa14kgXfi0xGeAsgT12w7BmKr3aapYmKj3W63L8UfqgFq3NYAsNrv9/v9r9GPvbZW5k15Yxldv+wijhdpP7WKdeaLZYERpQWXYn2dsGkAiqomEsFHnPsm2iB97/2PZZTpsnmIU0vP7BkL532KTx9RragETWKQfuzIKgAqh0bL6nXBLmcS6Ghba/k/IQA1KMnKJWeiW9nQrdXzRuqyAxsJIa6+oFTtq3+KAaD7p26H2BthnKUg6QxZGizHxq1nSjFzUxge/grU7CAKABLYwxrE1fcRAGuZOAurGl4x/K8yY203Nqx4RGVHTIA9nKE1p+UO6CCpKoAaWZLFmC5nIsJkPB4jjKl35T0FYNqv4QYg0KuMS/Jcbbn2Z0poz6v1/JI0rb1y9oatRWMVt8s1TESAxBA5CbcPES53Y9HdKL0IZoy0M995lyGQVRWAoUrh0nupgD29+IelRNUuPYUzEULblI+kSVZdKPOcF9rtNT2iNY8lCD3jE5bFmHKnFEApJ/KkzEfN1MW4g3x7MBikWBZr/xcawOaFblqFXSbpWJ6dqTCGCoEoh4gM1w6dhrOSq7nSstVhxp3ewRgKHYyGWL5SWncI2ytbbenSj0i2S1mHUZlEAWRKaLIUv98acKIWAGCtfGRJdenJTC0L9qu1ogxgjK33aWx0wTrwKaBEXNRJGs1iKaPKC3ZFiacVQKmfqFZS4YoRkyHCLZl/qACIM4lgmQ9OtnTcwjL2EAtk6NhAKRH7Uq3sjidjFQAoxuPJNTMRonywmegobFgmU2aGVI1L2nPLrRCkDoSeBaDCGNhNpvPuzm3QrgELMp/hA02nHlhRUtxBihUZbiEf6JQ1IQtjudSa1rSFQ3ymx3Tdcp5oWgGUqaoqpF/BTJIsBc72ugKhZ8j5j9wTANmhXhwAGKa4FOvdAaNy3oRXCyx3kK5GNlBKxb4U2cH2QAVAdDIYbJcDPEIGKB00K2vPNseqmBwMyNy0mXuuDgAxEmoBWFthFWfmiAR0ESUD+mklAfXkiNr99j97Ni113VkjIwz1AjQqKe5Pt6YWkXrBskm+HZf5OK0AgEyPAc0myDaVzdHbPSrG5/AGzQMFVvrAR33o/Cgz6Fci48cmW88yfKa/IVM6G24Fy3Z3gJ2e15fW1CdRsdByk3MGo9y7Hv+NSFmW6mp3fddK5jOnW9eXrm5ry+Mn6o2pUoACn8UJRIua2LUO0uRr3a0+Kq7uLI3W/pskoOI2vel2KY3yxjUAV8rEgABAtrlVuz1S1hpbFREdboU3rokNEjiR0woAuLm1dHW7OrJZv76ppwlApqTvtaw208lsSiZHXgrdVnjjjaSB4xMllwAELZoMQzTAx/RpLG9QNTMkee2narATJZe+OQ56slpHsFG5K0ujlavBojd5lrukb2mlN1Sz6/Z8un62Jr11Pfzm9fGiJLKYANmm3rlrB/jTdQDJ1/LfdWMiqa61Y+pStS5u1HgfszRa+ub1h53yEwK4SeouDqd1vxOxoRua187S2kQoq/s4bYllacZBPf05U6GsuFOce7vIT9VgNxUCGUhSB4C9QFbvGqLiPdfdCd2+gBYNcpnfJ5X2+CXWSuMRgqWWxGSnbDuNr6hU2/aySFBM7Voww628RSCULuM6S8PaMOpuimBJFskHCECA/wC6bX/X7/m3h4ut6R3D5/Q419QxvalaTOvhK9Sxe9bW6vpt2lNYbQFndGThOn7cgdhCr+bHK1HvtDGdOUqrLbLt/f9NAD7ogIipExneodrpOmpK6055aWlO5uA9+nbOtkw3ZDCzvOl2V7+ZOUoixgAMBoPBYLw7/hdvjxLdpBWLygAAAABJRU5ErkJggg=="
local j=au.."/sheet1.png"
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
function bz(r,s)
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
t=bz(r,s)end
if not t then
return end
local z=e(a("ImageLabel",{Name="Cells",BackgroundTransparency=1,Image=t,ScaleType=Enum.ScaleType.Tile,TileSize=UDim2.fromScale(1/v,1/w),Size=UDim2.fromScale(1,1),ZIndex=x},u),{ImageColor3=function()
return c.PaneMid:Lerp(c.Deep,.72)end})
if y then
aa(z,y)end end
function aF()
if p==nil then
p=bz(j,i)end
return p end
function a2(u,v)
if not aF()then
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
function cq()
return u"Toggles"end
function cr()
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
local E=aF()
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
function bW(y,z,A,B)
local C=aF()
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
local H=aq()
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
aj.connection=aO.Heartbeat:Connect(function(J)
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
if J and ap:GetLastInputType()==Enum.UserInputType.Touch then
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
function cs(y,z)
for A=0,7 do
local B=A/8*math.pi*2+.3
local C=a("Frame",{Name="Bit",AnchorPoint=Vector2.new(.5,.5),Position=UDim2.fromScale(.5,.5),Size=UDim2.fromOffset(4,4),BackgroundColor3=c.Accent,BorderSizePixel=0,ZIndex=z},y)
h(C,g.Intro,{Position=UDim2.new(.5,math.cos(B)*(15+A%3*7),.5,math.sin(B)*(12+A%2*7)),BackgroundTransparency=1})
task.delay(g.Intro.Time,function()
C:Destroy()end)end end end
local aG,bA,aA,bX,ct,cu
do
local i="iVBORw0KGgoAAAANSUhEUgAAAhwAAAAwAgMAAAAnYUuLAAAADFBMVEX////////////////1pQ5zAAAABHRSTlMAWqr/q1J2EgAABHBJREFUeNrtmLFv20YUxn9HMaJkDWYBB1DaoNKgpV3UApmtC9A/oEMSoJ08ZCjQRf+AIyZTt6p7Bi0BAmXJkG4xdDCQAt1YFOhSDQLaIiqQgYNS0Qql63BHi6I9KJabGKgfIPL4ESS/e+97794JLu3SNrKrt9LRlS9PYu/Milp3zUgMFjKP4f7Hn69N7GCg9cKMKlqP8tiWPjqnDzr9fr/f7wc5uDM3Z08/+lqHBvr723kOE4NjzxS7xe5GE9daa60nOVhrezuGprmppVjkME+/SZ9sTmrxBt6gbgalHH70mfHQ3nfwa9lASn8erGLV2ZXrW+YJH38jrdwzp4P0uiIBCtG2AjAeGEigEMG2WsU6IWJgxNuaNJNNeBys0IFmAFAJvRFAIQZoKsALzS+LLYBmeC5xyVtXAexEyQ5AaQwwrANEkKxizgIY+gAMH74cb8SjEjz72BkdA7sKoB4sXAB3BBD7aaXwDVZQxD6IGIh3AHjdntU34uHe/OKDm34KlKcm2oedFwB15UgR6FKWR13h+ugSlF4Bi5w8ixKETWFHrq+Potwri26qDxvtuRd2AFpGKQmwHYATAS1wAkigosAGa2nbIXiRFf1ofX/MVG+q28fyaAM4b+BpALRIGtUIlX2mBYsAVFrU1eorkwZULY9G9Yw6tfIQMYyMT2flvTbChiS7nIiUglitp9My7PXsrIpvwWNHSCM1eSyP0giSOqDRD+4pFOAr0C6gQcgTbvjk7rVvAFgcStEJ7KzuB+vz+LTYfQzgPIPGEJO2Ng8k9KZmyr4CbekWuwbLyHBZT9vd4iwVfW/vDHEpp/KgHpzMAwlw5ZR3tHLXw0bVVpLGcFxdn8dPs/Yt61ArD1oK9AsjgL2y8cMuwP2lLjUk/vJNEZFNnGn5WB7tWfEMdb0ZVuziOccJ6AD7iHlHsg8iAWhJ2Df1fd+mpTDlfKtb7KUti21OnDl0grfnUZnY6uHE6UqzizephTwHbwJQC2HX8HgOhQn2sGJNu9BUJlBbr4K4QB+4Yxxq5WGmOJIgcIdjHwnuK4BXfpqnSNAlbFFdFYiVhzuEsb8uD3E7FeHi0MqjFIFJ3Egetmc9JwH39W3A8SGSCnASWDhAI8q/dGoDNG3DrLduXITWWst7Zu22TZjCCylMoKZIWw/Tt0VQUxQUhcj0HwwCzsOy/UcltJko8UJEki4QlRF4hkeYxajFeLZ5rnS90dlZrNaIf+wy03rArI0WEFcBGiM4ugPAkyzG2OtfTUyJuHH3++om/sj3hZmL/ZUecLmwLDEx0PoHk6WteLO+sGX8nZzC4wCT/848t6dYYlv6yJaITfvT0/YNHbOnSVb3Ddy9dmIvgWtqyqb9qcsfTwD4LYs+NSnwGhh7j3589IuBv/rwAeSwBMZ1gN8fvnx83pvKZW5k95DH9TqLASLa/IvidPh2mhvw0Z/8dd3W65/tbiuDAUj1bv93EPI9/u9waf9r62g9uQAHtNbJBTg4FyQslzwuKI8AYt7/4aLYv/Gcw74ZhNS5AAAAAElFTkSuQmCC"
local j=au.."/symbols2.png"
local k={"keyboard","check","triangle-alert","circle-x","bell","info","search","grip","chevron-down","chevron-up"}
aG,bA=27,10
local l
local function m()
if l==nil then
l=bz(j,i)end
return l end
function aA(n,o,p,q,r)
local s,t
local u=table.find(k,o)
if u then
s,t=m(),Vector2.new((u-1)*ar,0)else
t=a2(o,p or"")
s=t and aF()end
if not s then
return nil end
return a("ImageLabel",{Name="Icon",BackgroundTransparency=1,Image=s,ImageRectOffset=t,ImageRectSize=Vector2.new(ar,ar),ScaleType=Enum.ScaleType.Fit,AnchorPoint=Vector2.new(.5,.5),Size=UDim2.fromOffset(q,q),ZIndex=r},n)end
function bX(n,o,p)
local q=aA(n,"chevron-down",nil,15,o)
if not q then
local r,s=co(n,o)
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
q.ImageRectOffset=Vector2.new((table.find(k,s and"chevron-up"or"chevron-down")-1)*ar,0)end
if not f.Toggled then
return u()end
h(q,r,{Size=UDim2.fromOffset(15,1)})
task.delay(r.Time,function()
u()
h(q,g.Reveal,{Size=UDim2.fromOffset(15,15)})end)end,q,{q},"ImageColor3"end
function ct(n,o)
local p=aA(n,"check",nil,14,o)
if not p then
local q,r=c2(n,o)
return r end
p.Position,p.ImageTransparency=UDim2.fromScale(.5,.5),1
e(p,{ImageColor3=ao})
return function(q,r)
if r then
p.ImageTransparency=q and 0 or 1 else
h(p,g.Hover,{ImageTransparency=q and 0 or 1})end end end
b.BAR_CELLS=aG
function b.Bar(n,o,p,q)
local r=m()
local s=a(r and"ImageLabel"or"Frame",{Name="Bar",BackgroundTransparency=1,BorderSizePixel=0,ZIndex=o},n)
if r then
s.Image,s.ImageRectOffset=r,Vector2.new(0,ar)end
e(s,{[r and"ImageColor3"or"BackgroundColor3"]=p})
return function(t,u,v,w,x)
q(s,"Visible",u>0)
q(s,"Position",UDim2.fromOffset(0,t))
q(s,"Size",UDim2.fromOffset(u*w/v,4))
if r then
q(s,"ImageRectSize",Vector2.new(u*bA*2,8))end
q(s,r and"ImageTransparency"or"BackgroundTransparency",x)end end
function cu(n,o,p)
local q,r=aG*bA,aq()
local s=a("Frame",{Name="Fuse",BackgroundTransparency=1,Size=UDim2.fromOffset(q,4),ZIndex=p},n)
local t,u=b.Bar(s,p,"TextMuted",r),b.Bar(s,p,function()
return o end,r)
t(0,aG,aG,q,.78)
return s,function(v)
u(0,v,aG,q,0)end end end
local bk,ay,bY,bZ,al,bl,aV,b_,b0,b1,b2,cv
do
bk={}
ay={}
ay.__index=ay
local i={Frame=true,Card=true,Container=true,Instance=true,Holder=true,Page=true,Scroller=true,Button=true,Label=true}
function bY(j)
local k=setmetatable({W=j,Built=false,Queue={},Tracks={},Scope=cK(true)},ay)
k.Meta={__index=function(l,m)
if not i[m]or k.Built then
return nil end
k:Build()
return rawget(l,m)end}
return k end
function ay:Mount(j)
if self.Built then
local k=aJ
aJ=self.Scope
local l,m=pcall(j)
aJ=k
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
local j,k=self.Queue,aJ
self.Queue,self.Building=nil,true
aJ=self.Scope
for l,m in ipairs(j)do
local n,o=xpcall(m,debug.traceback)
if not n then
warn("[FishyUI] could not build a control: "..tostring(o))end end
self.Attach()
aJ,self.Building=k,false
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
function bl(n,o)
return setmetatable({W=n,Host=o,Order=0},al)end
function al:Mount(n)
self.Host:Mount(n)end
function al:Control(n)
return setmetatable(n,self.Host.Meta)end
function al:NextOrder()
self.Order+=1
return self.Order end
function aV(n,o)
return a("UIListLayout",{Padding=UDim.new(0,o),SortOrder=Enum.SortOrder.LayoutOrder,HorizontalAlignment=Enum.HorizontalAlignment.Center},n)end
function b_(n,o,p)
o.MouseEnter:Connect(function()
local q=p()
if q and q~=""then
n:ShowTooltip(o,q)end end)
o.MouseLeave:Connect(function()
n:HideTooltip(o)end)end
function bZ(n,o,p,q,r,s)
local t,u=0,aq()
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
function b0(n,o,p)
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
function b1(n,o,p)
local function q()
return p().Strip()end
function n:AddKeyPicker(r,s)
bk.KeyPicker(o,q,n,r,s)
return n end
function n:AddColorPicker(r,s)
bk.ColorPicker(o,q,n,r,s)
return n end end
local function n(o,p,q)
local r=a("Frame",{Name="Header",BackgroundTransparency=1,Size=UDim2.new(1,0,0,20),LayoutOrder=1},o)
local s=cj(q)
local t=not s and a2(q,p)
local u=13
if s or t then
local v=e(a("ImageLabel",{AnchorPoint=Vector2.new(0,.5),Position=UDim2.new(0,0,.5,0),Size=UDim2.fromOffset(16,16),BackgroundTransparency=1,Image=s or aF(),ScaleType=Enum.ScaleType.Fit,ZIndex=3},r),{ImageColor3="Accent"})
if t then
v.ImageRectOffset,v.ImageRectSize=t,Vector2.new(ar,ar)end
u=24 else
local v=e(a("Frame",{AnchorPoint=Vector2.new(0,.5),Position=UDim2.fromScale(0,.5),Size=UDim2.fromOffset(4,13),BorderSizePixel=0,ZIndex=3},r),{BackgroundColor3="Accent"})
aa(v,2)end
local v=e(ac(r,{Text=p,TextSize=14,Position=UDim2.fromOffset(u,0),Size=UDim2.new(1,-u,1,0),ZIndex=3}),{TextColor3="TextPrimary"})
return r,v end
local function o(p,q,r)
local s=a("Frame",{Name=q,Size=UDim2.new(1,0,0,0),AutomaticSize=Enum.AutomaticSize.Y,LayoutOrder=r},p)
bx(s,d.CardRadius)
a("UIPadding",{PaddingTop=UDim.new(0,d.CardPadding),PaddingBottom=UDim.new(0,d.CardPadding+2),PaddingLeft=UDim.new(0,d.CardPadding),PaddingRight=UDim.new(0,d.CardPadding)},s)
aV(s,9)
return s,s end
function b2(p,q,r,s,t,u)
local v=bl(p,q)
v.Name=s
q:Mount(function()
local w,x=o(nil,"Groupbox_"..s,u)
n(x,s,t)
local y=a("Frame",{Name="Content",BackgroundTransparency=1,Size=UDim2.new(1,0,0,0),AutomaticSize=Enum.AutomaticSize.Y,LayoutOrder=3},x)
aV(y,d.ElementGap)
v.Card,v.Frame=w,y
w.Parent=r()end)
return v end
function cv(p,q,r,s)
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
aT(u,9)
w=a("Frame",{Name="Lens",BackgroundTransparency=1,Position=UDim2.new(0,0,0,3),Size=UDim2.new(0,0,1,-6),ZIndex=3},u)
x=a1(w,aU(w,7,3,false,true),{Axis="X",Width=0,Stiffness=260,Damping=.8,MaxStretch=16,StretchPerSpeed=.04,Squash=2,PressX=0,PressY=0})
t.Card=C
C.Parent=r()
q:Track(u,function(D)
y=D
return B end)end)
function t:AddTab(C)
local D=bl(p,q)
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
aV(E,d.ElementGap)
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
local r=bl(self.W,self.Host)
r.Dependencies={}
local s=nil
local t
self:Mount(function()
t=a("Frame",{Name="DependencyBox",BackgroundTransparency=1,Size=UDim2.new(1,0,0,0),AutomaticSize=Enum.AutomaticSize.Y,LayoutOrder=q,Visible=s~=false},p.Frame)
aV(t,d.ElementGap)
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
x=b0(self,22,u)
w=x.Label
w.Text=t.Text
t.Instance=x.Row end
if not v then
t.Instance.Visible=false end
t.Instance.Parent=self.Frame end)
if not s.DoesWrap then
b1(t,self,function()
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
local D=aq()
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
O.Bar=O.Bar or b.Bar(E,3,a9,D)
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
e(a("UIGradient",{Transparency=av(0,0,1,.2)},L),aC("Buttons",90))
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
h(G,g.Hover,{TextColor3=R and ao()or r.Text(E)})
if M then
M.ImageColor3=R and ao()or r.Light(E)end end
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
local r=e(a("Frame",{Name="Switch",Size=UDim2.fromOffset(i,j),BorderSizePixel=0,LayoutOrder=1000,ZIndex=3}),{BackgroundColor3="Field",BackgroundTransparency=bP})
ab.Corner(r,m,"SwitchCorner",m)
local s=e(a("UIStroke",{},r),{Color=bb})
local t=bR(r,k,nil,6)
ab.Corner(t,n,"SwitchCorner",m)
local u,v,w
local x=b.Lit(q,cg)
local function y()
u=bQ(r,4,x,"Toggles")
v=u:FindFirstChildOfClass"UIGradient"
ab.Corner(u,m,"SwitchCorner",m)
u.Size=UDim2.fromScale(1,1)
u.BackgroundTransparency=1
w=bW(u,5,cq,.1)
w.from=64
w.Label.Size=UDim2.fromOffset(20,20)
w:Fit(26)
w:Draw()end
local z,A,B=q.Value and 1 or 0,0,0
local C=aq()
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
local E=bs(520,.62,z,function(E,F)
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
F=bs(600,.7,0,function(L)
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
aT(s,7,true)
local t=b.Lit(r,cg)
local u=bQ(s,4,t,"Toggles")
u.AnchorPoint,u.Position=Vector2.new(.5,.5),UDim2.fromScale(.5,.5)
ab.Corner(u,7,"ButtonCorner",9)
local v=u:FindFirstChildOfClass"UIGradient"
local function w()
return r.Value and(r.Disabled and.6 or 0)or 1 end
local function x()
return UDim2.fromScale(r.Value and 1 or.6,r.Value and 1 or.6)end
local y=ct(s,5)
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
y=b0(self,30,w)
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
b1(u,self,function()
return y end)
if q then
f.Toggles[q]=u end
return u end
function al:AddCheckbox(q,r)
return self:AddToggle(q,bK(r or{},{Checkbox=true}))end end
local bB
do
local function i()
return ab.Get("SliderHeight",20)end
local function j()
return math.floor(i()/2)end
function bB(k)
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
local B=e(ac(u,{Name="Value",TextSize=12,FontFace=aX,TextTruncate=Enum.TextTruncate.None,TextXAlignment=Enum.TextXAlignment.Right,AnchorPoint=Vector2.new(1,t and.5 or 0),Position=t and UDim2.new(1,0,.5,0)or UDim2.new(1,0,0,0),ZIndex=2}),{TextColor3="TextPrimary"})
local C=e(a("Frame",{Name="Tube",AnchorPoint=Vector2.new(0,t and.5 or 1),Position=t and UDim2.new(0,x,.5,0)or UDim2.new(0,0,1,0),Size=UDim2.new(1,-x-y,0,v),BorderSizePixel=0,ZIndex=2},u),{BackgroundColor3="Field",BackgroundTransparency=bP})
ab.Bind(a("UICorner",{},C),bB)
e(a("UIStroke",{Transparency=.78},C),{Color=bb})
local D=b.Lit(n,cO)
local E=bQ(C,3,D,"Sliders")
ab.Bind(a("UICorner",{},E),bB)
local F=bW(E,4,cr,.1)
local G=bR(C,v-4,nil,6)
ab.Bind(a("UICorner",{},G),k)
local H,I
local J=aq()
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
H=e(ac(C,{Name="Bubble",Text=M,TextSize=11,TextTruncate=Enum.TextTruncate.None,TextXAlignment=Enum.TextXAlignment.Center,AnchorPoint=Vector2.new(.5,1),Size=UDim2.fromOffset(N+12,20),BackgroundTransparency=0,BorderSizePixel=0,ZIndex=8}),{BackgroundColor3="Accent",TextColor3=ao})
aa(H,6)
I=a("UIScale",{Scale=0},H)end
h(I,Q and g.Pop or g.PopOut,{Scale=Q and 1 or 0})end
local Q=a("TextButton",{Name="Hitbox",Text="",AutoButtonColor=false,BackgroundTransparency=1,Position=UDim2.fromOffset(0,-4),Size=UDim2.new(1,0,1,8),ZIndex=10},C)
local R=aq()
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
for aH,aN in ipairs(K)do
local aW=aN.Pct<=W+.001
aN.Lit=aW
R(aN.Frame,"BackgroundColor3",aW and c.Knob or c.Rim)
R(aN.Frame,"BackgroundTransparency",aW and 1 or.6)end end
s:Track(C,function(ak)
Y=ak
return _ end)
local ak
if t then
s:Track(u,function(az)
ak=function()
local aH=math.floor(math.clamp(az-y-56,0,x))
J(A,"Size",UDim2.new(0,math.max(0,aH-8),1,0))
J(C,"Position",UDim2.new(0,aH,.5,0))
C.Size=UDim2.new(1,-aH-y,0,v)end
return ak end,true)end
local function az()
z()
if ak then
ak()end end
local aH=v
local aN=ah.Room*aI()
ab.Bind(u,function()
v,w=i(),j()
u.Size=UDim2.new(1,0,0,t and math.max(26,v)or 26+v)
if aN~=ah.Room*aI()then
aN=ah.Room*aI()
az()
local aW=M
if aW then
M=nil
O(aW)end end
if v==aH then
return end
aH=v
C.Size=UDim2.new(1,C.Size.X.Offset,0,v)
L()
_()end)
local function aW(a3)
if n.Max==n.Min then
return 0 end
return math.clamp((a3-n.Min)/(n.Max-n.Min),0,1)end
W=aW(n.Value)
local a3=bs(420,.72,W,function(a3,bC)
W,X=math.clamp(a3,0,1),bC
_()end,.0005)
local function bC(b3)
local b4,b5=C.AbsolutePosition.X,C.AbsoluteSize.X
if b5<=0 then
return end
local cw=(w+4)/2*r.Scale.Scale
local cx=math.clamp((b3-b4-cw)/math.max(1,b5-cw*2),0,1)
n:SetValue(n.Min+(n.Max-n.Min)*cx)end
local function b3()
V=V or bs(320,.7,0,function(b4)
U=b4
Z()end,.02)
V:Set(T and 3 or S and 1.5 or 0)end
local function b4(b5)
T=b5
ae(b5 and"Press"or"ToggleOff")
F:Hold(b5)
P(b5)
b3()end
Q.MouseEnter:Connect(function()
S=true
if not n.Disabled then
F:Hover(true)end
ae"Hover"
b3()
local b5=n.Disabled and o.DisabledTooltip or n.Tooltip
if b5 and b5~=""then
r:ShowTooltip(Q,b5)end end)
Q.MouseLeave:Connect(function()
S=false
F:Hover(false)
b3()
r:HideTooltip(Q)end)
Q.InputBegan:Connect(function(b5)
if not aw(b5)or n.Disabled then
return end
b4(true)
bC(b5.Position.X)
aE(b5,function(cw)
bC(cw.X)end,function()
b4(false)end)end)
local b5={Holder=u,Label=A,Refit=az}
function b5.range()
az()
L()
_()end
function b5.show(cw)
O(q(n.Value))
if cw then
a3:Set(aW(n.Value))elseif a3.value~=aW(n.Value)or a3.velocity~=0 then
a3:Snap(aW(n.Value))end end
function b5.changed(cw)
if cw then
F:Wake(1.2)end
if T and n.Value==n.Max then
cs(G,9)end
if T then
ae"Tick"end end
function b5.disable(cw)
A.TextTransparency=cw and.5 or 0
B.TextTransparency=cw and.5 or 0
E:FindFirstChildOfClass"UIGradient".Color=D()
E.BackgroundTransparency=cw and.6 or 0
F:Show(not cw,true)
G.BackgroundTransparency=cw and.3 or 0 end
return b5 end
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
for v,w in ipairs(aB:GetPlayers())do
if w~=aB.LocalPlayer or n.ExcludeLocalPlayer==false then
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
bw(T,12,40)
o:PlacePopup(T,y,6,S)
local U
if M then
local V=aA(T,"search",nil,15,3)
if V then
V.Position=UDim2.fromOffset(21,22)
e(V,{ImageColor3="TextMuted"})end
e(a("Frame",{Position=UDim2.fromOffset(10,N+1),Size=UDim2.new(1,-20,0,1),BackgroundTransparency=.82,BorderSizePixel=0,ZIndex=3},T),{BackgroundColor3="Rim"})
U=e(a("TextBox",{BackgroundTransparency=1,Position=UDim2.fromOffset(36,4),Size=UDim2.new(1,-46,0,N-2),Text="",PlaceholderText="Search",FontFace=ag,TextSize=13,TextXAlignment=Enum.TextXAlignment.Left,ClearTextOnFocus=false,ZIndex=3},T),{TextColor3="TextPrimary",PlaceholderColor3="TextMuted",FontFace=a_.Medium.FontFace})
aQ(U)end
local V=a("ScrollingFrame",{BackgroundTransparency=1,BorderSizePixel=0,Position=UDim2.fromOffset(0,6+N),Size=UDim2.new(1,0,1,-(12+N+Q)),CanvasSize=UDim2.new(),ScrollBarThickness=2,ScrollingDirection=Enum.ScrollingDirection.Y,ZIndex=2},T)
e(V,{ScrollBarImageColor3="Accent"})
local W=a("Frame",{BackgroundTransparency=1,Position=UDim2.fromOffset(6,0),Size=UDim2.new(1,-12,0,i),Visible=false,ZIndex=2},V)
local X=e(a("Frame",{AnchorPoint=Vector2.new(.5,.5),Position=UDim2.fromScale(.5,.5),Size=UDim2.fromScale(1,1),BackgroundTransparency=.92,BorderSizePixel=0,ZIndex=2},W),{BackgroundColor3="LensTint"})
aa(X,8)
local Y=a1(W,X,bq.ListLens)
local Z=cc{{X,"BackgroundTransparency"}}
Z(0)
local _
local ak=S-(12+N+Q)
local az,aH,aN,aW={},{},{},{}
H=function()
for a3,bC in pairs(aW)do
bC()end end
local function a3(bC)
local b3=aH[bC]
local b4=(bC-1)*i
local b5=a("TextButton",{Name=b3.Label,Text="",AutoButtonColor=false,BackgroundTransparency=1,Position=UDim2.fromOffset(6,b4),Size=UDim2.new(1,-12,0,i),ZIndex=3},V)
table.insert(az,b5)
local cw=ac(b5,{Text=b3.Label,FontFace=ag,TextSize=13,Position=UDim2.fromOffset(10,0),Size=UDim2.new(0,P-52,1,0),TextColor3=u(b3.Key)and c.TextPrimary or c.TextSecondary,ZIndex=4})
local cx,cy
local function cz()
cx=aU(b5,8,2)
cx.Size,cx.BackgroundTransparency=UDim2.new(1,0,1,-2),1
cy=be(b5,4,20,20,6)
cy.Position=UDim2.new(0,P-30,.5,0)
local c6=aA(cy,"check",nil,14,5)
if c6 then
c6.Position,c6.ImageColor3=UDim2.fromScale(.5,.5),ao()end end
local c6
local function c7(c8)
local c9=u(b3.Key)
if c9==c6 then
return end
c6=c9
local da=c9 and c.TextPrimary or c.TextSecondary
if c9 and not cx then
cz()end
if cx then
cy.Visible=c9
local db=c9 and bS()or 1
if c8 then
cx.BackgroundTransparency=db else
h(cx,g.Hover,{BackgroundTransparency=db})end end
if c8 then
cw.TextColor3=da else
h(cw,g.Hover,{TextColor3=da})end end
c7(true)
aW[bC]=c7
b5.MouseEnter:Connect(function()
Y:SetTarget(b4)
if not W.Visible then
Y:Snap()end
W.Visible=true
if not _ then
Z(1,g.Hover)end
_=bC
if not u(b3.Key)then
h(cw,g.Hover,{TextColor3=c.TextPrimary})end end)
b5.MouseLeave:Connect(function()
task.defer(function()
if _~=bC or not b5.Parent then
return end
_=nil
Z(0,g.Leave)end)
if not u(b3.Key)then
h(cw,g.Leave,{TextColor3=c.TextSecondary})end end)
b5.MouseButton1Click:Connect(function()
if p.Multi then
p.Value[b3.Key]=(not p.Value[b3.Key])or nil
I()else
if p.Value==b3.Key and p.AllowNull then
p.Value=nil else
p.Value=b3.Key end
I()
o:ClosePopup()end end)end
local function bC()
local b3=math.max(0,#aH*i-ak)
local b4=math.clamp(V.CanvasPosition.Y,0,b3)
local b5=math.max(1,math.floor(b4/i)-1)
local cw=math.min(#aH,math.ceil((b4+ak)/i)+2)
for cx=b5,cw do
if not aN[cx]then
aN[cx]=true
a3(cx)end end end
local b3
local function b4(b5)
for cw,cx in ipairs(az)do
cx:Destroy()end
table.clear(az)
table.clear(aH)
table.clear(aN)
table.clear(aW)
local cw=b5 and b5~=""and b5:lower()or nil
for cx,cy in ipairs(L)do
if not cw or cy.Label:lower():find(cw,1,true)then
table.insert(aH,cy)end end
V.CanvasSize=UDim2.fromOffset(0,#aH*i)
bC()
if#aH==0 and not b3 then
b3=e(ac(V,{FontFace=ag,TextSize=13,TextXAlignment=Enum.TextXAlignment.Center,Size=UDim2.new(1,0,0,i),ZIndex=4}),{TextColor3="TextMuted"})end
if b3 then
b3.Visible,b3.Text=#aH==0,cw and"Nothing found"or"Nothing here yet"end end
V:GetPropertyChangedSignal"CanvasPosition":Connect(bC)
b4(nil)
if U then
U:GetPropertyChangedSignal"Text":Connect(function()
W.Visible,_=false,nil
Z(0)
b4(U.Text)end)end
if Q>0 then
local function b5(cw,cx,cy)
local cz=e(a("TextButton",{Name=cw,Text=cw,AutoButtonColor=false,BackgroundTransparency=.88,BorderSizePixel=0,TextSize=12,AnchorPoint=Vector2.new(cx,1),Position=UDim2.new(cx,6-12*cx,1,-6),Size=UDim2.new(.5,-9,0,Q-8),ZIndex=4},T),{TextColor3="TextPrimary",BackgroundColor3="LensTint",FontFace=a_.Bold.FontFace})
aa(cz,8)
e(a("UIStroke",{ApplyStrokeMode=Enum.ApplyStrokeMode.Border,Transparency=.6},cz),{Color="Rim"})
cz.MouseEnter:Connect(function()
h(cz,g.Hover,{BackgroundTransparency=.78})end)
cz.MouseLeave:Connect(function()
h(cz,g.Leave,{BackgroundTransparency=.88})end)
aQ(cz)
cz.MouseButton1Click:Connect(cy)end
local function cw(cx)
local cy=false
for cz,c6 in ipairs(aH)do
if u(c6.Key)~=cx then
p.Value[c6.Key],cy=cx or nil,true end end
if cy then
I()end end
b5("Pick all",0,function()
cw(true)end)
b5("Clear",1,function()
cw(false)end)end
h(z,g.Hover,{Transparency=.35})
B(true)
local b5=g.Pour(o,T,y,P,S)
o:OpenPopup(b5.Shell,function()
J,H=false,nil
h(z,g.Leave,{Transparency=p.Disabled and.9 or.78})
B(false)
b5.Close()end)end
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
f:GiveSignal(aB.PlayerAdded:Connect(G))
f:GiveSignal(aB.PlayerRemoving:Connect(G))end
local N=self
self:Mount(function()
w=a("Frame",{Name="Dropdown",BackgroundTransparency=1,Size=UDim2.new(1,0,0,s and 54 or 32),LayoutOrder=q,Visible=r})
if s then
x=e(ac(w,{Text=p.Text,FontFace=ag,TextSize=13,Size=UDim2.new(1,0,0,18)}),{TextColor3="TextSecondary"})end
y=a("TextButton",{Name="Field",Text="",AutoButtonColor=false,AnchorPoint=Vector2.new(0,1),Position=UDim2.new(0,0,1,0),Size=UDim2.new(1,0,0,32),ZIndex=2},w)
z=aT(y,9)
A=ac(y,{FontFace=ag,TextSize=13,Position=UDim2.fromOffset(12,0),Size=UDim2.new(1,-40,1,0),ZIndex=3})
local O
B,O=bX(y,3)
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
local Q=bZ(N,w,x,y,32,P)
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
local Q=cm(y,z,p,A)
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
local B=aT(u,9)
v=e(a("TextBox",{BackgroundTransparency=1,Position=UDim2.fromOffset(12,0),Size=UDim2.new(1,-24,1,0),Text=q,PlaceholderText=k.Placeholder or"",TextSize=13,FontFace=ag,TextXAlignment=Enum.TextXAlignment.Left,TextTruncate=Enum.TextTruncate.AtEnd,ClearTextOnFocus=k.ClearTextOnFocus==true,ZIndex=3},u),{TextColor3="TextPrimary",PlaceholderColor3="TextMuted",FontFace=a_.Medium.FontFace})
aQ(v)
local C=cm(u,B,m,v)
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
h(B,g.Leave,{Transparency=.78,Color=bb()})
if m.Finished and F and v.Text~=m.Value then
A(v.Text)end end)
b_(l,u,function()
if m.Disabled and k.DisabledTooltip then
return k.DisabledTooltip end
return m.Tooltip end)
z()
if m.Disabled then
y()end
if p and not m.MaxLength then
w=bZ(self,r,s,u,32,function()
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
local cw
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
local B={Row=v,Cap=w,Rim=x,Key=y,Label=z,Mode=A,Paint=aq()}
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
v[B]=bL(B.Value)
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
F(D.Key,"TextColor3",C and ao()or c.TextSecondary)
E(D.Label,"Position",UDim2.fromOffset(y+10,0))
E(D.Label,"Size",UDim2.new(1,-y-62,1,0))
E(D.Label,"Text",B.Text)
F(D.Label,"TextColor3",C and c.TextPrimary or c.TextSecondary)
E(D.Mode,"Text",if C then"On"elseif B.Mode=="Toggle"then"Off"else B.Mode)
F(D.Mode,"TextColor3",C and a9()or c.TextMuted)end end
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
function cw(t)
local u=aq()
local v=a("Frame",{Name="Keybinds",BackgroundTransparency=1,Position=UDim2.new(0,0,.4,0),Size=UDim2.fromOffset(m.Width,m.Head),Visible=false,ZIndex=150},t)
local w=a("TextButton",{Name="Body",Text="",AutoButtonColor=false,BackgroundColor3=Color3.new(1,1,1),BorderSizePixel=0},v)
aa(w,m.Radius)
e(a("UIGradient",{Rotation=90},w),{Color=bv})
e(a("UIStroke",{ApplyStrokeMode=Enum.ApplyStrokeMode.Border},w),{Color="Rim",Transparency=ba})
bt(w,m.Radius,.8,2)
local x=a0(w,21,"ShadowTransparency",0)
x.Parent=v
local y={bd(v,2),bd(v,2)}
local z=aA(v,"keyboard",nil,17,3)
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
D.toY=G==aS and 0 or B.Y-C.Y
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
local L=I==aS and H+J or 0
local M=I==aL and B.X-G-C.X+J or 0
local N=I==bc and B.Y-H-C.Y+J or 0
u(w,"Position",UDim2.fromOffset(-K,-L))
u(w,"Size",UDim2.new(1,K+M,1,L+N))
u(x,"Position",UDim2.new(.5,(M-K)/2,.5,(N-L)/2))
u(x,"Size",UDim2.new(1,K+M+42,1,L+N+42))
local O=math.floor(self.join+.5)
if I then
for P,Q in ipairs(y)do
Q.Place(u,I,P==2,O,I==ax and-G or 0,I==aS and-H or 0,I==aL and B.X-G or C.X,I==bc and B.Y-H or C.Y,C.Y)end else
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
u=aq()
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
aE(I,function(N)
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
bk.KeyPicker=function(t,u,v,w,x)
x=x or{}
local y,z=t.W,t.Host
local A=x.Default
if typeof(A)=="EnumItem"then
A=A.Name end
local B=t:Control{Type="KeyPicker",Value=A or"None",Mode=x.Mode or"Toggle",Modes=x.Modes or{"Always","Toggle","Hold"},Text=x.Text or(v and v.Text)or tostring(w),NoUI=x.NoUI==true,SyncToggleState=x.SyncToggleState==true,Callback=x.Callback,ChangedCallback=x.ChangedCallback,Toggled=false,Changed=nil,Clicked=nil}
local C,D
local E,F
local G,H=false,false
local I=aq()
local function J()
if not C then
return end
local K=G and"..."or bL(B.Value)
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
bw(T,12,30)
local function U(V,W,X,Y)
return e(ac(T,{FontFace=ag,TextSize=W,TextXAlignment=Y or Enum.TextXAlignment.Center,Position=UDim2.fromOffset(14,V),Size=UDim2.new(1,-28,0,16),ZIndex=3}),{TextColor3=X})end
local function V(W,X,Y,Z,_)
local ak=e(a(X,{Name=W,BorderSizePixel=0,Position=UDim2.fromOffset(12,Y),Size=UDim2.new(1,-24,0,Z),ZIndex=2},T),{BackgroundColor3="Field",BackgroundTransparency=bP})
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
local aH=V("Modes","Frame",130,32,9)
ak=e(a("Frame",{Name="Lens",BorderSizePixel=0,BackgroundTransparency=.72,Size=UDim2.new(1/#P,-6,1,-6),ZIndex=3},aH),{BackgroundColor3="Accent"})
aa(ak,7)
for aN,aW in ipairs(P)do
local a3=e(a("TextButton",{Text=tostring(aW),AutoButtonColor=false,BackgroundTransparency=1,TextSize=12,TextTruncate=Enum.TextTruncate.AtEnd,Position=UDim2.fromScale((aN-1)/#P,0),Size=UDim2.fromScale(1/#P,1),ZIndex=4},aH),a_.Bold)
aQ(a3)
az[aW]=a3
a3.MouseButton1Click:Connect(function()
B.Mode,B.Toggled=aW,false
J()
f:UpdateKeybindFrame()end)end end
local aH=U(Q and 172 or 130,11,"TextMuted")
E=T
function F()
local aN=G and"Press a key"or bL(B.Value)
I(Z,"Text",aN)
Z.TextColor3=G and c.TextPrimary or ao()
Z.BackgroundTransparency=G and 1 or 0
I(Z,"Size",UDim2.fromOffset(math.clamp(am(aN,16,Enum.Font.GothamBold)+22,38,R-40),36))
X.Color,X.Transparency=G and c.Accent or bb(),G and.1 or.78
if Y then
Y.ImageTransparency=G and b.Faint(.1)or.75 end
_.Text=if not G then(f.IsMobile and"Tap"or"Click").." the key to change it"elseif f.IsMobile then"Needs a keyboard"else"Esc cancels, Backspace clears it"
local aW=table.find(P,B.Mode)
if ak then
ak.Visible=aW~=nil
ak.Position=UDim2.new(((aW or 1)-1)/#P,3,0,3)end
for a3,bC in pairs(az)do
bC.TextColor3=a3==B.Mode and c.TextPrimary or c.TextMuted end
aH.Text=M[B.Mode]or ak and""or tostring(B.Mode)end
L(O)
y:PlacePopup(T,C,8,S,true)
local aN=g.Pour(y,T,C,R,S)
y:OpenPopup(aN.Shell,function()
E=nil
L(false)
aN.Close()end)end
local function O(P)
C=e(a("TextButton",{Name="Keycap",Text="",RichText=true,AutoButtonColor=false,BackgroundTransparency=.84,BorderSizePixel=0,TextSize=11,Visible=not(f.IsMobile and v and v.Type=="Toggle"),LayoutOrder=500,ZIndex=4},P),{BackgroundColor3="LensTint",TextColor3="TextPrimary",FontFace=a_.Bold.FontFace})
aQ(C)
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
if ap:GetFocusedTextBox()then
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
f:GiveSignal(ap.InputBegan:Connect(function(Q)
local R=l(Q)
if not R then
return end
for S,T in ipairs(table.clone(i))do
if T.Value==R or T._listening()then
task.spawn(T._began,R,Q)end end end))
f:GiveSignal(ap.InputEnded:Connect(function(Q)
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
local b3
do
local i=232
local j=i-24
local k=143
local l=16
function b3()
local m={}
for n=0,6 do
table.insert(m,ColorSequenceKeypoint.new(n/6,Color3.fromHSV(n/6,1,1)))end
return ColorSequence.new(m)end
local function m(n)
local o=bR(n,14,4,6)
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
aE(q,r)end)end
bk.ColorPicker=function(o,p,q,r,s)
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
bw(G,12,30)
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
a("UIGradient",{Color=b3()},M)
b.Cells(M,26,2,3,7)
local N=m(M)
H+=l+8
local O,P
if E then
local Q=a("Frame",{Position=UDim2.fromOffset(12,H),Size=UDim2.fromOffset(j,l),ZIndex=2},G)
aT(Q,7)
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
aT(R,8)
local S=e(a("TextBox",{BackgroundTransparency=1,Position=UDim2.fromOffset(10,0),Size=UDim2.new(1,-20,1,0),FontFace=bn,TextSize=13,TextXAlignment=Enum.TextXAlignment.Left,ClearTextOnFocus=false,ZIndex=3},R),{TextColor3="TextPrimary"})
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
local az,a3,aN,aH
do
local i=aG*bA+26
local j=4
local k=1.2
local l={success={"check","Accent"},warning={"triangle-alert","Warning"},error={"circle-x","Danger"},info={"info","Accent"}}
aN,aH={},{}
local function m()
if az and az.Parent then
return az end
local n=f.ScreenGui
if not n then
if a3 and a3.Parent then
n=a3 else
n=a("ScreenGui",{Name="FishyUINotifications",ResetOnSpawn=false,IgnoreGuiInset=true,DisplayOrder=1001},nil)
bN(n)
a3=n end end
az=a("Frame",{Name="Notifications",BackgroundTransparency=1,ZIndex=300},n)
a("UIListLayout",{Padding=UDim.new(0,8),SortOrder=Enum.SortOrder.LayoutOrder},az)
return az end
local function n()
local o=f.IsMobile and f.Window and f.Window._W
if not(o and o.Shape=="side"and o.Holder.Visible and not o.Customizing)then
return nil end
local p,q=o.Holder.AbsolutePosition.X+o.Holder.AbsoluteSize.X,o.Holder.AbsolutePosition.Y-f.ScreenGui.AbsolutePosition.Y
return p>i+120 and p<f.ScreenGui.AbsolutePosition.X+aD().X+40 and q<aD().Y/2 and o or nil end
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
q.Size=UDim2.new(0,i,1,t and-32 or-(a4:GetGuiInset().Y+20))
q.Position=UDim2.new(s,v*(1-2*s),t and 1 or 0,t and-16 or a4:GetGuiInset().Y+4)
q.UIListLayout.VerticalAlignment=t and Enum.VerticalAlignment.Bottom or Enum.VerticalAlignment.Top
return s end
local function q()
local r=aN[1]
for s,t in ipairs(aN)do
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
local C=if B and B[2]~="Accent"then c[B[2]]else a9()
local D,E=u.Title and u.Title~="",u.Description and u.Description~=""
r+=1
local F=a("Frame",{Name="Toast",BackgroundTransparency=1,Size=UDim2.new(1,0,0,0),LayoutOrder=r},x)
local G=a("TextButton",{Text="",AutoButtonColor=false,Size=UDim2.new(1,0,0,0),AutomaticSize=Enum.AutomaticSize.Y,Position=A,BackgroundColor3=Color3.new(1,1,1),BorderSizePixel=0,ZIndex=2},F)
aa(G,14)
a("UIGradient",{Rotation=90,Color=bv()},G)
a("UIStroke",{ApplyStrokeMode=Enum.ApplyStrokeMode.Border,Color=c.Rim,Transparency=ba()},G)
bt(G,14,.8,3)
local H=aA(G,u.Icon,nil,19,5)or aA(G,B and B[1],not B and tostring(D and u.Title or u.Description)or nil,19,5)or aA(G,"bell",nil,19,5)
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
local J,K=cu(G,C,4)
J.AnchorPoint,J.Position=Vector2.new(0,1),UDim2.new(0,13,1,z and-4 or-9)
local L=false
local M,N=os.clock(),false
local O,P,Q=aG,math.clamp(v/aG,0,86400),nil
w._lifetime=v
table.insert(aN,w)
function w:Destroy()
if L then
return end
L=true
local R=table.find(aN,w)
if R then
table.remove(aN,R)end
if Q then
pcall(task.cancel,Q)end
h(G,TweenInfo.new(.3,Enum.EasingStyle.Quint,Enum.EasingDirection.In),{Position=A})
task.delay(.22,function()
h(F,g.Reveal,{Size=UDim2.new(1,0,0,0)})
local S=table.remove(aH,1)
if S then
S()end
if#aH>0 then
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
if#aH>0 then
q()end end)
G.MouseButton1Click:Connect(function()
w:Destroy()end)end
function f:Notify(t,u)
if typeof(t)~="table"then
t={Title="",Description=tostring(t),Time=u}end
local v=tonumber(t.Time or u)or 4
self:Log(t.Title~=nil and t.Title~=""and t.Title or t.Description)
local w={}
if#aN<o()and#aH==0 then
s(self,t,v,w)
return w end
local function x()
s(self,t,v,w)end
table.insert(aH,x)
function w:Destroy()
local y=table.find(aH,x)
if y then
table.remove(aH,y)end end
q()
return w end
function f:SetNotifySide(t)
self.NotifySide=t
if az and az.Parent then
p(az)end end end
local bC,b4,ak=420,16,14
local aW=24
local cx,b5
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
aE(p,function(r)
n(q(r))end,o)end)end
local l,m,n=.88,.85,(aW-1)/aW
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
return n+.5/aW,1-t end
local u=if t>.97 then(1-(1-s)/l)/2 else.5+(1-t)/m/2
return r*n,math.clamp(u,0,1)end
function b5(q,r,s,t,u,v,w,x,y)
local z=t/aW
local A=a("Frame",{Name="ColorField",Position=UDim2.fromOffset(r,s),Size=UDim2.fromOffset(t,math.floor(z*u+.5)),BackgroundColor3=i,BorderSizePixel=0,ZIndex=v},q)
a("UIGradient",{Color=b3()},A)
local function B(C,D,E,F,G,H,I)
local J=a("Frame",{Name=C,BackgroundColor3=D,Position=E,Size=F,BorderSizePixel=0,ZIndex=G},A)
a("UIGradient",{Rotation=90,Transparency=H,Color=I},J)
return J end
B("Tint",i,UDim2.new(),UDim2.fromScale(1,.5),v+1,NumberSequence.new(1-l,1),bI)
B("Shade",j,UDim2.fromScale(0,.5),UDim2.fromScale(1,.5),v+1,NumberSequence.new(1,1-m),bI)
B("Greys",i,UDim2.fromScale(n,0),UDim2.fromScale(1-n,1),v+2,NumberSequence.new(0),ColorSequence.new(i,j))
b.Cells(A,aW,u,v+3)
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
local z=bD().Keypoints
return y(z[1].Value,z[#z].Value)elseif w=="Popups"then
return y(c.PaneTop,c.PaneBottom)elseif w=="Accent"or w=="Toggles"or w=="Sliders"then
local z=aK().Keypoints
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
local F=a2(B,"")
if not F then
return nil end
return e(a("ImageLabel",{Name="Glyph",AnchorPoint=Vector2.new(.5,.5),BackgroundTransparency=1,Image=aF(),ImageRectOffset=F,ImageRectSize=Vector2.new(ar,ar),Size=UDim2.fromOffset(C,C),ZIndex=D},A),{ImageColor3=E})end
function cx(A)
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
for _,cy in pairs(Y)do
c[_]=cy end
a6(true,false,X)
if M then
M()end end
local X
local function Y()
if O then
return end
O=aO.Heartbeat:Connect(function()
O:Disconnect()
O=nil
if S then
return end
X=X or cf(E)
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
if by()then
ab.Apply()end
X=nil
W()
local cy=K[#K]
if cy and b.Encode(cy)==b.Encode(b.Current)then
table.remove(K)
Q=nil
return end
b.Current.mine,b.Current.name=true,nil
f.Theme=b.DEFAULT_NAME
bJ()
f:UpdateKeybindFrame()
P={}
local cz=P
task.delay(.5,function()
if P~=cz then
return end
P=nil
b.Save()end)end
local function cy(cz)
Q=nil
f:_showLook(cz,.3)
if M then
M(true)end
b.Save()end
local cz=a("Frame",{Name="Customize",AnchorPoint=Vector2.new(.5,.5),BackgroundTransparency=1,ZIndex=1},B)
local c6=a("UIScale",{Scale=1},cz)
a0(cz,22,"ShadowTransparency",0)
local c7=a("Frame",{Name="Body",Size=UDim2.fromScale(1,1),Active=true,ClipsDescendants=true,ZIndex=1},cz)
local c8=bO(c7,f.CornerRadius,50,true)
local c9=a("Frame",{Name="Sheen",Size=UDim2.new(1,0,.55,0),BackgroundColor3=i,BorderSizePixel=0,ZIndex=2},c7)
local da=aa(c9,f.CornerRadius)
e(a("UIGradient",{Rotation=90},c9),{Transparency=b9})
local db=setmetatable({Scale=c6,Holder=cz,PinControl=false},{__index=A})
function db:ShowTooltip()end
function db:HideTooltip()end
local function dc(dd,de,df,dg,dh,di,dj,dk)
dk=dk or{}
return e(ac(dd,{Text=de,TextSize=df,FontFace=dk.Bold and aX or ag,TextXAlignment=dk.Align or Enum.TextXAlignment.Left,Position=UDim2.fromOffset(dg,dh),Size=UDim2.fromOffset(di,dk.Height or 18),ZIndex=dk.Z or 8},true),{TextColor3=dj})end
local function dd(de,df,dg,dh,di,dj,dk,dl,dm)
dm=dm or{}
local dn=dm.Medium and"Medium"or"Bold"
local dp=e(a("TextButton",{Name="Link",Text=df,TextSize=dg,AutoButtonColor=false,BackgroundTransparency=1,TextXAlignment=dm.Align or Enum.TextXAlignment.Left,TextTransparency=.08,Position=UDim2.fromOffset(dh,di),Size=UDim2.fromOffset(dj,dm.Height or 28),ZIndex=9},de),{TextColor3=dk,FontFace=function()
return ah[dn]end})
dp.MouseEnter:Connect(function()
h(dp,g.Hover,{TextTransparency=0})end)
dp.MouseLeave:Connect(function()
h(dp,g.Leave,{TextTransparency=.08})end)
dp.MouseButton1Click:Connect(function()
ae"Press"
dl()end)
return dp end
local function de(df,dg,dh,di,dj,dk,dl)
local dm=e(a("TextButton",{Name=dg,Text="",AutoButtonColor=false,BorderSizePixel=0,Position=UDim2.fromOffset(dh,di),Size=UDim2.fromOffset(dj,dk),ZIndex=8},df),{BackgroundColor3=function()
return b.Button.Color{}end,BackgroundTransparency=function()
return b.Button.Clear{}end})
ab.Corner(dm,10,"ButtonCorner",9)
e(a("UIGradient",{},dm),aC("Buttons",90))
local dn=e(ab.Border(dm,b.Button.Rim{}),{Color="Rim"})
dm.MouseEnter:Connect(function()
h(dm,g.Hover,{BackgroundTransparency=b.Button.Clear{}-.08})
h(dn,g.Hover,{Transparency=.5})
ae"Hover"end)
dm.MouseLeave:Connect(function()
h(dm,g.Leave,{BackgroundTransparency=b.Button.Clear{}})
h(dn,g.Leave,{Transparency=b.Button.Rim{}})end)
dm.MouseButton1Click:Connect(function()
ae"Press"
dl()end)
return dm end
local function df(dg,dh,di)
local dj=a("Frame",{Name="Card",Position=UDim2.fromOffset(ak,dh),Size=UDim2.new(1,-ak*2,0,di),ZIndex=3},dg)
bx(dj,d.CardRadius)
return dj end
local function dg(dh,di,dj,dk)
dj,dk=dj or 14,dk or 12
local dl=e(a("Frame",{Name="Mark",AnchorPoint=Vector2.new(0,.5),Position=UDim2.fromOffset(dj,dk+11),Size=UDim2.fromOffset(4,13),BorderSizePixel=0,ZIndex=8},dh),{BackgroundColor3="Accent"})
aa(dl,2)
return dc(dh,di,15,dj+12,dk,150,"TextPrimary",{Bold=true,Height=22})end
local dh=a("Frame",{Name="Head",BackgroundTransparency=1,Size=UDim2.new(1,0,0,0),ZIndex=5},c7)
local di=a("Frame",{Name="Foot",BackgroundTransparency=1,AnchorPoint=Vector2.new(0,1),Position=UDim2.fromScale(0,1),Size=UDim2.new(1,0,0,56),ZIndex=5},c7)
local dj
local dk=a("TextButton",{Name="PaintCover",Text="",AutoButtonColor=false,BackgroundTransparency=1,Size=UDim2.fromScale(1,1),Visible=false,ZIndex=4},A.Overlay)
local dl=a("Frame",{Name="PaintRing",BackgroundTransparency=1,Visible=false,ZIndex=6},A.Overlay)
local dm=aa(dl,12)
local dn=e(a("UIStroke",{Thickness=2,Transparency=1},dl),{Color="TextPrimary"})
local dp,dq=false,0
local function dr()
dp=false
dq+=1
local ds=dq
h(dn,g.FadeOut,{Transparency=1})
task.delay(g.FadeOut.Time,function()
if ds==dq then
dl.Visible=false end end)end
local function ds(dt)
R=dt
if not dt or N~=1 then
return dr()end
local du=dt==C
local dv,dw,dx=4,Vector2.zero,C.AbsoluteSize/D.Scale
if not du then
local dy,dz,dA,dB=u(dt,A.Main)
if dA<=dy or dB<=dz then
return dr()end
dv=math.min(dA-dy,dB-dz)>60*D.Scale and 2 or 5
dw,dx=A:ToLocal(Vector2.new(dy,dz)),Vector2.new(dA-dy,dB-dz)/D.Scale end
local dy={Position=UDim2.fromOffset(dw.X-dv,dw.Y-dv),Size=UDim2.fromOffset(dx.X+dv*2,dx.Y+dv*2)}
local dz=dt:FindFirstChildOfClass"UICorner"
dm.CornerRadius=UDim.new(0,(du and f.CornerRadius or dz and dz.CornerRadius.Offset or 6)+dv)
if dp then
return h(dl,g.Reflow,dy)end
dp=true
dq+=1
dl.Position,dl.Size,dl.Visible=dy.Position,dy.Size,true
h(dn,g.Hover,{Transparency=0})end
local function dt(du)
if du=="Window"or du=="Edge"or du=="Shadow"or du=="Borders"then
return C end
local dv,dw
s(A.Main,function(dx,dy)
if dy~=du or math.min(dx.AbsoluteSize.X,dx.AbsoluteSize.Y)<3*D.Scale then
return end
local dz,dA,dB,dC=u(dx,A.Main)
local dD=math.max(0,dB-dz)*math.max(0,dC-dA)
if dD>0 and(not dv or dD>dw)then
dv,dw=dx,dD end end)
return dv end
local du={}
local function dv(dw,dx,dy,dz)
local dA
k(dw,function(dB,dC)
dA=L
dA.ScrollingEnabled=false
return dx(dB,dC)end,dy,function()
dA.ScrollingEnabled=true
dz()end)end
local function dw(dx,dy,dz,dA,dB,dC,dD,dE)
local dF=a("Frame",{Name="Segments",Position=UDim2.fromOffset(dy,dz),Size=UDim2.fromOffset(dA,dB),ZIndex=4},dx)
aT(dF,8)
local dG=(dA-6)/#dC
local dH=a("Frame",{Name="Choice",BackgroundTransparency=1,Position=UDim2.fromOffset(3,3),Size=UDim2.fromOffset(dG,dB-6),ZIndex=5},dF)
aU(dH,6,5,false,true)
local dI,dJ={},1
for dK,dL in ipairs(dC)do
local dM=a("TextButton",{Name="Segment",Text="",AutoButtonColor=false,BackgroundTransparency=1,Position=UDim2.fromOffset(3+(dK-1)*dG,0),Size=UDim2.new(0,dG,1,0),ZIndex=8},dF)
dI[dK]=dc(dM,dL,12,0,0,dG,function()
return dJ==dK and c.TextPrimary or c.TextMuted end,{Align=Enum.TextXAlignment.Center,Height=dB})
if dD then
e(dI[dK],{FontFace=function()
return dD(dK)end})end
dM.MouseButton1Click:Connect(function()
ae"Tab"
dE(dK)end)end
return dF,function(dK,dL)
dH.Visible=dK~=nil
dJ=dK
for dM,dN in ipairs(dI)do
dN.TextColor3=dJ==dM and c.TextPrimary or c.TextMuted end
if not dK then
return end
local dM={Position=UDim2.fromOffset(3+(dK-1)*dG,3)}
if dL then
dH.Position=dM.Position else
h(dH,g.Reflow,dM)end end end
du[1]=function(dx,dy)
local dz=dj.width-ak*2
local dA=dz-28
local dB=dy<330
local dC=dB and 34 or 42
local dD=dC+(dB and 30 or 38)
local dE=dA/aW
local dF,dG,dH=dB and 38 or 46,dB and 8 or 12,dB and 28 or 36
local dI=dF+dG+dH+(dB and 30 or 36)
local dJ=math.clamp(math.floor((dy-dD-8-dI)/dE),4,14)
local dK=df(dx,0,math.floor(dI+dJ*dE+.5))
dK.Active=true
local dL=dg(dK,"")
local dM={}
local dN=1
local dO=b.PartNamed[G]
local dP=aq()
local function dQ()
local dR=b.Current.paint[dO.Key]
return dR and dR.stops or v(dO.Key),dR end
local function dR()
local dS,dT=dQ()
if not dT then
dT={stops=dS,angle=dO.Key=="Window"and 90 or(dO.Key=="Accent"or dO.Key=="Toggles"or dO.Key=="Sliders")and 0 or 90}
b.Current.paint[dO.Key]=dT end
return dT.stops,dT end
local function dS(dT)
local dU=#dQ()
if dT==(dU>1)then
return end
Z()
local dV,dW=dR()
if dT then
local dX=dW.stops[1].color
local dY,dZ,d_=dX:ToHSV()
dW.stops=dM[dO.Key]or{{color=dX,position=0},{color=dZ<.06 and dX:Lerp(d_>.5 and j or i,.4)or Color3.fromHSV((dY+.11)%1,dZ,d_),position=1}}
dW.stops[1].color=dX else
dM[dO.Key]=dW.stops
dW.stops={{color=dW.stops[dN].color,position=0}}end
dN=1
_()end
local dT,dU=dw(dK,14+dA-142,9,142,28,{"Solid","Gradient"},nil,function(dT)
dS(dT==2)end)
local dV
local dW,dX={},{}
local dY
local function dZ(d_,d0,d1)
local d2=dR()
d2[dN].color=d_
dY={d0,d1}
Y()end
dV=b5(dK,14,dF,dA,dJ,4,function(d_,d0,d1)
Z()
local d2=dV.AbsoluteSize
for d3,d4 in ipairs(dW)do
local d5,d6=(d4.Position.X.Scale-d0)*d2.X,(d4.Position.Y.Scale-d1)*d2.Y
if d3~=dN and d5*d5+d6*d6<(13*c6.Scale)^2 then
dN=d3
M()
return end end
ae"Press"
dZ(d_,d0,d1)end,dZ,function()
dY=nil
_()end)
local d_=dF+math.floor(dJ*dE+.5)+dG
local d0=a("Frame",{Name="Ramp",Position=UDim2.fromOffset(14,d_+(dH-26)/2),Size=UDim2.fromOffset(dA-dH-14,26),BackgroundColor3=i,BorderSizePixel=0,Active=true,ZIndex=4},dK)
aa(d0,9)
local d1=a("UIGradient",{},d0)
b.Hairline(d0)
local d2=a("TextButton",{Name="Direction",Text="",AutoButtonColor=false,Position=UDim2.fromOffset(14+dA-dH,d_),Size=UDim2.fromOffset(dH,dH),BackgroundColor3=i,BorderSizePixel=0,ZIndex=4},dK)
aa(d2,11)
local d3=a("UIGradient",{},d2)
b.Hairline(d2)
local d4=a("Frame",{Name="Arrow",BackgroundTransparency=1,AnchorPoint=Vector2.new(.5,.5),Position=UDim2.fromScale(.5,.5),Size=UDim2.fromOffset(18,18),ZIndex=5},d2)
local d5={}
for d6,d7 in ipairs{{9,9,16,0},{13.6,6.2,8,45},{13.6,11.8,8,-45}}do
d5[d6]=a("Frame",{AnchorPoint=Vector2.new(.5,.5),Position=UDim2.new(d7[1]/18,0,d7[2]/18,0),Size=UDim2.fromOffset(d7[3],2),Rotation=d7[4],BorderSizePixel=0,ZIndex=6},d4)end
d2.MouseButton1Click:Connect(function()
Z()
local d6,d7=dR()
d7.angle=(math.floor(d7.angle/45+.5)*45+45)%360
ae"Tick"
_()end)
k(d0,function(d6)
local d7=dQ()
if#d7<2 then
return false end
local d8,d9=1,math.huge
for ea,eb in ipairs(d7)do
if math.abs(eb.position-d6)<d9 then
d8,d9=ea,math.abs(eb.position-d6)end end
Z()
dN=d8
M()end,function(d6)
local d7=dR()
local d8=d7[dN]
if math.abs(d8.position-d6)<.012 then
return end
d8.position=math.clamp(d6,0,1)
table.sort(d7,function(d9,ea)
return d9.position<ea.position end)
dN=table.find(d7,d8)
Y()end,_)
local d6,d7,d8,d9,ea,eb
local ec=d_+dH+(dB and 1 or 4)
d6=e(a("TextBox",{Name="Hex",BackgroundTransparency=1,ClearTextOnFocus=false,Text="",TextSize=13,TextXAlignment=Enum.TextXAlignment.Left,Position=UDim2.fromOffset(14,ec),Size=UDim2.fromOffset(74,26),ZIndex=9},dK),{TextColor3="TextPrimary",FontFace=function()
return ah.Bold end})
d6.FocusLost:Connect(function()
if S or not d6.Parent or N~=1 then
return end
local ed=d6.Text:gsub("[#%s]","")
if#ed==3 then
ed=ed:gsub("%x","%0%0")end
if#ed==6 and not ed:find"%X"then
Z()
dR()[dN].color=Color3.fromHex(ed)
_()end
M()end)
d7=dd(dK,"Add",13,98,ec,34,y,function()
local ed=#dQ()
if ed>=b.MAX_STOPS then
return end
Z()
local ee=dR()
if ed==1 then
table.remove(K)
return dS(true)end
local ef,eg=.5,-1
for eh=1,#ee-1 do
local ei=ee[eh+1].position-ee[eh].position
if ei>eg then
ef,eg=(ee[eh+1].position+ee[eh].position)/2,ei end end
local eh={color=b.Sample(ee,ef),position=ef}
table.insert(ee,eh)
table.sort(ee,function(ei,ej)
return ei.position<ej.position end)
dN=table.find(ee,eh)
_()end,{Height=26})
d8=dd(dK,"Flip",13,140,ec,34,y,function()
Z()
local ed=dR()
for ee,ef in ipairs(ed)do
ef.position=1-ef.position end
table.sort(ed,function(ee,ef)
return ee.position<ef.position end)
dN=#ed-dN+1
_()end,{Height=26})
d9=dd(dK,"Remove",13,180,ec,56,y,function()
Z()
table.remove(dR(),dN)
dN=1
_()end,{Height=26})
ea=dd(dK,"Reset",13,dA-138,ec,44,"TextMuted",function()
Z()
b.Current.paint[dO.Key],dM[dO.Key]=nil,nil
dN=1
_()end,{Height=26,Align=Enum.TextXAlignment.Right})
eb=dc(dK,"",12,dA-84,ec,98,"TextMuted",{Align=Enum.TextXAlignment.Right,Height=26})
local ed=df(dx,dK.Size.Y.Offset+8,dD)
local ee=a("ScrollingFrame",{Name="Parts",BackgroundTransparency=1,BorderSizePixel=0,Size=UDim2.fromScale(1,1),CanvasSize=UDim2.fromOffset(#b.Parts*62+12,0),ScrollBarThickness=0,ScrollingDirection=Enum.ScrollingDirection.X,ZIndex=4},ed)
local ef=e(a("UIStroke",{Thickness=2.5,ApplyStrokeMode=Enum.ApplyStrokeMode.Border}),{Color="Accent"})
local eg,eh={},{}
local ei,ej
local function ek(el,em)
dO,G,dN=b.PartNamed[el],el,1
ds(em or dt(el))
M()
local en=(dO.Index-1)*62
local eo,ep=ee.CanvasPosition.X,dz-80
if en<eo or en>eo+ep then
h(ee,g.Reflow,{CanvasPosition=Vector2.new(math.max(0,en-ep/2),0)})end end
for el,em in ipairs(b.Parts)do
local en=10+(el-1)*62
local eo=a("TextButton",{Name=em.Key,Text="",AutoButtonColor=false,BackgroundTransparency=1,Position=UDim2.fromOffset(en,0),Size=UDim2.new(0,62,1,0),ZIndex=5},ee)
local ep=e(a("Frame",{Name="Dab",AnchorPoint=Vector2.new(.5,0),Position=UDim2.new(.5,0,0,dB and 7 or 10),Size=UDim2.fromOffset(dC,dC),BorderSizePixel=0,ZIndex=6},eo),{BackgroundColor3=function()
if em.Fill then
return i end
local ep=b.Painted[em.Key]
return ep and ep.Color or v(em.Key)[1].color end})
if em.Fill then
e(a("UIGradient",{},ep),{Color=function()
local eq=b.Painted[em.Key]
return eq and eq.Sequence or b.Sequence(v(em.Key))end,Rotation=function()
local eq=b.Painted[em.Key]
return eq and eq.Angle or 0 end})end
aa(ep,dC*.3)
local eq=dc(eo,em.Name,11,0,(dB and 9 or 13)+dC,62,function()
return dO==em and c.TextPrimary or c.TextMuted end,{Align=Enum.TextXAlignment.Center,Height=16})
eo.MouseButton1Click:Connect(function()
ae"Press"
ek(em.Key)end)
eg[em]={Dab=ep,Name=eq,Line=b.Hairline(ep)}end
M=function()
local el,em=dQ()
dN=math.clamp(dN,1,#el)
local en=#el>1
local eo=dO.Fill==true
dP(dL,"Text",dO.Name)
dP(dT,"Visible",eo)
if eo and ei~=en then
dU(en and 2 or 1,ei==nil)
ei=en end
local ep=b.Sequence(el)
d1.Color,d3.Color=ep,ep
local eq=em and em.angle or 90
if not em and(dO.Key=="Accent"or dO.Key=="Toggles"or dO.Key=="Sliders")then
eq=0 end
dP(d3,"Rotation",eq)
dP(d4,"Rotation",eq)
dP(d2,"Visible",en)
dP(d0,"Size",UDim2.fromOffset(en and dA-dH-14 or dA,26))
local er=b.Luminance(b.Sample(el,.5))>.45 and j or i
for es,et in ipairs(d5)do
dP(et,"BackgroundColor3",er)end
for es=#dW,#el+1,-1 do
dW[es]:Destroy()
dX[es]:Destroy()
dW[es],dX[es],eh[es]=nil,nil,nil end
for es,et in ipairs(el)do
if not dW[es]then
dW[es]=a("Frame",{Name="Knob",AnchorPoint=Vector2.new(.5,.5),BorderSizePixel=0,ZIndex=9},dV)
aa(dW[es],9)
a("UIStroke",{Thickness=3},dW[es])
dX[es]=a("Frame",{Name="Stop",AnchorPoint=Vector2.new(.5,.5),Size=UDim2.fromOffset(18,18),BorderSizePixel=0,ZIndex=6},d0)
aa(dX[es],6)
eh[es]=a("UIStroke",{},dX[es])end
local eu=es==dN
local ev,ew=p(et.color)
if eu and dY then
ev,ew=dY[1],dY[2]end
local ex,ey=dW[es],dX[es]
dP(ex,"BackgroundColor3",et.color)
dP(ey,"BackgroundColor3",et.color)
dP(eh[es],"Color",b.RingColor(et.color))
dP(ex:FindFirstChildOfClass"UIStroke","Color",b.RingColor(et.color))
dP(ex,"Position",UDim2.fromScale(ev,ew))
dP(ex,"Size",eu and UDim2.fromOffset(30,30)or UDim2.fromOffset(22,22))
dP(ex,"ZIndex",eu and 10 or 9)
dP(ey,"Position",UDim2.new(et.position,13*(1-2*et.position),.5,0))
dP(ey,"ZIndex",eu and 7 or 6)
dP(eh[es],"Thickness",eu and 3 or 1.5)
dP(ey,"Visible",en)end
if not d6:IsFocused()then
d6.Text="#"..el[dN].color:ToHex():upper()end
dP(d7,"Visible",eo and#el<b.MAX_STOPS)
dP(d8,"Visible",en)
dP(d9,"Visible",#el>2)
dP(ea,"Visible",em~=nil)
dP(eb,"Text",w[math.floor(eq+.5)]or"")
dP(eb,"Visible",en)
if ej~=dO then
ej=dO
ef.Parent=eg[dO].Dab
for es,et in pairs(eg)do
et.Line.Enabled=dO~=es
et.Name.TextColor3=dO==es and c.TextPrimary or c.TextMuted end end end
local function el(em)
if t(A.MinimizeButton,em)then
return f:Toggle(false)end
if t(A.CustomizeButton,em)then
return A.Customizing.Close()end
for en,eo in ipairs(E.Tabs)do
if eo~=E.ActiveTab and t(eo.Button,em)and t(A.Sidebar,em)then
eo:Show()
task.delay(g.Intro.Time,function()
if not S and N==1 then
ds(dt(dO.Key))end end)
return end end
local en,eo,ep
s(A.Main,function(eq,er)
if er=="Knobs"then
return end
local es,et,eu,ev=u(eq,A.Main)
if em.X<es or em.Y<et or em.X>eu or em.Y>ev then
return end
local ew=eq.AbsoluteSize
local ex=ew.X*ew.Y
if not en or ex<=ep then
en,eo,ep=eq,er,ex end end)
ae"Press"
ek(eo or"Window",en or C)end
local em=dk.InputBegan:Connect(function(em)
if aw(em)then
el(em.Position)end end)
table.insert(T,em)
dk.Visible=true
M()
task.defer(function()
if not S and N==1 then
ds(dt(dO.Key))end end)
return function()
em:Disconnect()
dk.Visible=false end end
local function dx(dy)
local dz=bY(db)
dz.Scope.hidden,dz.Attach,dz.Schedule=false,function()end,function()end
local dA=bl(db,dz)
dA.Frame=dy
return dA end
local function dy(dz,dA,dB)
local dC=a("Frame",{Name="Card",Position=UDim2.fromOffset(ak,0),Size=UDim2.new(1,-ak*2,0,0),AutomaticSize=Enum.AutomaticSize.Y,ZIndex=3},dz)
bx(dC,d.CardRadius)
a("UIPadding",{PaddingTop=UDim.new(0,12),PaddingBottom=UDim.new(0,14),PaddingLeft=UDim.new(0,14),PaddingRight=UDim.new(0,14)},dC)
aV(dC,dB)
local dD=dx(dC)
local dE=a("Frame",{Name="Title",BackgroundTransparency=1,Size=UDim2.new(1,0,0,22),LayoutOrder=dD:NextOrder()},dC)
dg(dE,dA,0,0)
return dD end
local function dz(dA,dB,dC,dD,dE)
local dF=math.clamp(math.floor((dC-26-22-#dD*44-(dE and 30 or 0))/(#dD+(dE and 1 or 0))),10,16)
local dG=dy(dA,dB,dF)
local dH,dI={},false
for dJ,dK in ipairs(dD)do
local dL,dM=dK[1],b.Settings[dK[1]]
local dN=b.Setting(dL)or f.CornerRadius
dH[dL]=dG:AddSlider(nil,{Text=dK[2],Min=dM[1],Max=dM[2],Default=dN,Suffix=dK[3],Callback=function(dO)
if dI or b.Current.set[dL]==dO then
return end
Z(dL)
b.Current.set[dL]=dO
if dK[4]then
if dL=="WindowCorner"then
E:SetCornerRadius(dO)end
ab.Apply()end
_()end})end
local dJ=dE and dE(dG)
dG.Host:Build()
M=function(dK)
if not dK then
return end
dI=true
for dL,dM in pairs(dH)do
dM:SetValue(b.Setting(dL)or f.CornerRadius)end
dI=false
if dJ then
dJ()end end end
local function dA(dB,dC,dD)
local dE=false
local dF=dB:AddToggle(nil,{Text=dC,Default=not b.Current[dD],Callback=function(dF)
if dE then
return end
Z()
b.Current[dD]=not dF or nil
_()end})
return function()
dE=true
dF:SetValue(not b.Current[dD])
dE=false end end
du[2]=function(dB,dC)
dz(dB,"Glass",dC,{{"Clear","See-through","%"},{"Cards","Card strength","%"},{"Edge","Edge light","%"},{"Shine","Shine","%"},{"Shadow","Shadow","%"},{"Popups","See-through popups","%"}})end
du[3]=function(dB,dC)
dz(dB,"Shape",dC,{{"WindowCorner","Window corners"," px",true},{"CardCorner","Card corners"," px",true},{"ButtonCorner","Button corners"," px",true},{"SwitchCorner","Switch corners"," px",true},{"SliderHeight","Slider height"," px",true},{"Border","Border width"," px",true}},function(dD)
return dA(dD,"Moving pixels","still")end)end
local dB={"Titles","Text","Small"}
du[4]=function(dC,dD)
local dE=dj.width-ak*2
local dF=dE-28
local dG=true
local dH,dI=4,6
local dJ=math.floor((dF-(dH-1)*dI)/dH)
local dK=42
local dL=math.ceil(#bh/dH)
local dM=df(dC,0,40+dL*(dK+dI)+6)
dg(dM,"Font")
local dN,dO={},{}
for dP,dQ in ipairs(bh)do
local dR=e(a("TextButton",{Name="Face",Text="",AutoButtonColor=false,BackgroundTransparency=.92,BorderSizePixel=0,Position=UDim2.fromOffset(14+(dP-1)%dH*(dJ+dI),40+(dP-1)//dH*(dK+dI)),Size=UDim2.fromOffset(dJ,dK),ZIndex=4},dM),{BackgroundColor3="LensTint"})
ab.Corner(dR,9,"ButtonCorner",9)
dN[dQ.Name]=e(a("UIStroke",{ApplyStrokeMode=Enum.ApplyStrokeMode.Border},dR),{Color=function()
return f.FontFamily==dQ.Name and c.Accent or c.Rim end})
dO[dP]=dc(dR,"Aa",18,0,3,dJ,"TextPrimary",{Align=Enum.TextXAlignment.Center,Height=22})
e(dO[dP],{FontFace=function()
return bi(dQ,math.min(900,b.Setting"Weight"+200))end})
local dS=dc(dR,dQ.Name,dQ.Label or 10,0,25,dJ,"TextMuted",{Align=Enum.TextXAlignment.Center,Height=13})
e(dS,{FontFace=function()
return bi(dQ,500)end})
dR.MouseEnter:Connect(function()
h(dR,g.Hover,{BackgroundTransparency=.84})end)
dR.MouseLeave:Connect(function()
h(dR,g.Leave,{BackgroundTransparency=.92})end)
dR.MouseButton1Click:Connect(function()
ae"Press"
Z()
b.Current.font=dQ.Name
_()
M(true)end)end
local dP=df(dC,dM.Size.Y.Offset+8,82)
dc(dP,"Boldness",13,14,12,74,"TextSecondary",{Height=28})
local dQ,dR,dS
local function dT()
return b.Fonts[f.FontFamily]end
local function dU()
local dV=dT()
if dS~=dV.Weights then
dS=dV.Weights
if dQ then
dQ:Destroy()end
local dW={}
for dX,dY in ipairs(dV.Weights)do
dW[dX]=#dV.Weights<=4 and bU[dY]or"Aa"end
dQ,dR=dw(dP,90,11,dF-76,30,dW,function(dX)
return bi(dV,dV.Weights[dX])end,function(dX)
Z()
b.Current.set.Weight=dV.Weights[dX]
_()
M(true)end)end
local dW,dX=b.Setting"Weight",1
for dY,dZ in ipairs(dV.Weights)do
if math.abs(dZ-dW)<math.abs(dV.Weights[dX]-dW)then
dX=dY end end
dR(dX)end
local function dV()
local dW=dT()
if dW.Learned then
return end
task.spawn(function()
if c5(dW)and dG and not S and dT()==dW then
dU()end end)end
dc(dP,"Size",13,14,44,74,"TextSecondary",{Height=28})
local dW,dX=false,b.Settings.TextSize
local dY=dx(a("Frame",{Name="Size",BackgroundTransparency=1,Position=UDim2.fromOffset(28,45),Size=UDim2.fromOffset(dF-14,28),ZIndex=4},dP))
local dZ=dY:AddSlider(nil,{Text="",Min=dX[1],Max=dX[2],Default=b.Setting"TextSize",Suffix="%",Compact=true,Callback=function(dZ)
if dW or b.Setting"TextSize"==dZ then
return end
Z"TextSize"
b.Current.set.TextSize=dZ
ab.Apply()
_()end})
dY.Host:Build()
local d_=dF/aW
local d0=dM.Size.Y.Offset+82+16
local d1=math.clamp(math.floor((dD-d0-46-38)/d_),3,8)
local d2=df(dC,d0,math.floor(46+d1*d_+.5)+38)
dg(d2,"Text color")
local d3=1
local d4={"All","Titles","Text","Small"}
local d5,d6=dw(d2,14+dF-206,9,206,28,d4,nil,function(d5)
d3=d5
M(true)end)
local d7,d8,d9
local function ea(eb,ec,ed)
d9={ec,ed}
for ee,ef in ipairs(dB)do
if d3==1 or d3==ee+1 then
b.Current.paint[ef]={stops={{color=eb,position=0}},angle=90}end end
Y()end
d7=b5(d2,14,46,dF,d1,4,function(eb,ec,ed)
dC.ScrollingEnabled=false
Z()
ae"Press"
ea(eb,ec,ed)end,ea,function()
dC.ScrollingEnabled=true
d9=nil
_()end)
d8=a("Frame",{Name="Knob",AnchorPoint=Vector2.new(.5,.5),Size=UDim2.fromOffset(24,24),BorderSizePixel=0,ZIndex=9},d7)
aa(d8,8)
local eb=a("UIStroke",{Thickness=3},d8)
local ec=46+math.floor(d1*d_+.5)+4
local ed=dd(d2,"Reset",13,14+dF-44,ec,44,"TextMuted",function()
Z()
for ed,ee in ipairs(dB)do
if d3==1 or d3==ed+1 then
b.Current.paint[ee]=nil end end
_()end,{Height=30,Align=Enum.TextXAlignment.Right})
local ee=dx(a("Frame",{Name="Readable",BackgroundTransparency=1,Position=UDim2.fromOffset(14,ec),Size=UDim2.fromOffset(206,30),ZIndex=9},d2))
local ef=dA(ee,"Keep text readable","raw")
ee.Host:Build()
M=function(eg)
if eg then
dU()
dV()
for eh,ei in pairs(dN)do
local ej=f.FontFamily==eh
ei.Thickness,ei.Transparency=ej and 2 or 1,ej and 0 or.75
ei.Color=ej and c.Accent or c.Rim end
d6(d3)
dW=true
dZ:SetValue(b.Setting"TextSize")
dW=false
ef()end
local eh=dB[d3==1 and 2 or d3-1]
local ei=b.Current.paint[eh]
local ej=ei and ei.stops[1].color or v(eh)[1].color
local ek,el=p(ej)
if d9 then
ek,el=d9[1],d9[2]end
d8.Position,d8.BackgroundColor3=UDim2.fromScale(ek,el),ej
eb.Color=b.RingColor(ej)
local em=false
for en,eo in ipairs(dB)do
if(d3==1 or d3==en+1)and b.Current.paint[eo]then
em=true end end
ed.Visible=em end
M(true)
return function()
dG=false end end
du[5]=function(dC)
local dD=dj.width-ak*2
local dE=math.floor((dD-12)/2)
local dF=math.floor(dE*.52)
local dG={}
local function dH(dI,dJ,dK)
local dL,dM=b.Resolve(dI.look)
local dN=dJ==0
local dO=dM.Accent and dM.Accent.Sequence or ColorSequence.new(dL.AccentDeep,dL.Accent)
local dP=UDim2.fromOffset(ak+dJ%2*(dE+12),dK+dJ//2*(dF+34))
local dQ=a("TextButton",{Name="Look",Text="",AutoButtonColor=false,BackgroundColor3=i,BorderSizePixel=0,Position=dP,Size=UDim2.fromOffset(dE,dF),ZIndex=4},dC)
ab.Corner(dQ,12,"CardCorner",12)
local dR=a("UIGradient",{Rotation=dM.Window and dM.Window.Angle or 115,Color=dM.Window and dM.Window.Sequence or ColorSequence.new{ColorSequenceKeypoint.new(0,dL.PaneTop),ColorSequenceKeypoint.new(.5,dL.PaneMid),ColorSequenceKeypoint.new(1,dL.PaneBottom)}},dQ)
if dN then
e(dR,{Color=bD,Rotation=aC("Window",115).Rotation})
e(a("UIStroke",{Thickness=2,ApplyStrokeMode=Enum.ApplyStrokeMode.Border},dQ),{Color="Accent"})else
a("UIStroke",{Color=dL.Rim,Transparency=.6,ApplyStrokeMode=Enum.ApplyStrokeMode.Border},dQ)end
local function dS(dT,dU,dV,dW,dX,dY,dZ)
local d_=a("Frame",{Position=UDim2.fromScale(dT,dU),Size=UDim2.fromScale(dV,dW),BackgroundColor3=dL[dX]or i,BackgroundTransparency=dY,BorderSizePixel=0,ZIndex=5},dQ)
if dN and dL[dX]then
e(d_,{BackgroundColor3=dX})end
if dZ then
aa(d_,dZ)end
return d_ end
for dT=0,2 do
dS(.06,.14+dT*.17,.17,.08,dT==0 and"LensTint"or"Glyph",dT==0 and.4 or.7,3)end
local dT=dS(.29,.1,.65,.8,"Deep",.5,8)
if dN then
e(dT,{BackgroundColor3=function()
return b.Painted.Cards and b.Painted.Cards.Color or c.Deep end})elseif dM.Cards then
dT.BackgroundColor3=dM.Cards.Color end
for dU,dV in ipairs{{.34,.4},{.8,.1}}do
local dW=a("UIGradient",{Color=dO},dS(dV[1],.24,dV[2],.13,nil,0,4))
if dN then
e(dW,{Color=aK})end end
for dU=0,1 do
dS(.34,.5+dU*.16,.34-dU*.1,.06,"TextPrimary",.35,2)end
local dU=dc(dC,dI.name,13,dP.X.Offset+2,dP.Y.Offset+dF+6,dE-62,"TextPrimary",{Bold=true})
table.insert(dG,dQ)
table.insert(dG,dU)
if dN then
table.insert(dG,dc(dC,"In use",12,dP.X.Offset+dE-62,dP.Y.Offset+dF+6,60,y,{Align=Enum.TextXAlignment.Right}))else
dQ.MouseButton1Click:Connect(function()
Z()
ae"Open"
local dV=b.Copy(dI.look)
dV.name,dV.mine=dI.name,true
cy(dV)end)
table.insert(dG,dd(dC,"Delete",12,dP.X.Offset+dE-62,dP.Y.Offset+dF+2,60,"TextMuted",function()
local dV,dW=b.Find(dI.name)
if dW then
table.remove(b.Saved,dW)end
b.Relist()
b.Save()
M(true)end,{Medium=true,Align=Enum.TextXAlignment.Right,Height=26}))end end
local dI=df(dC,0,136)
local dJ=dD-28
local function dK(dL,dM,dN,dO,dP)
local dQ=e(a("TextBox",{Name=dM,BackgroundTransparency=1,ClearTextOnFocus=false,Text="",PlaceholderText=dN,TextSize=13,TextXAlignment=Enum.TextXAlignment.Left,ClipsDescendants=true,Position=UDim2.fromOffset(14,dL),Size=UDim2.fromOffset(dJ-112,36),ZIndex=8},dI),{TextColor3="TextPrimary",PlaceholderColor3="TextMuted",FontFace=function()
return ah.Medium end})
local dR
dR=dd(dI,dO,13,14+dJ-108,dL,108,y,function()
dP(dQ,dR)end,{Align=Enum.TextXAlignment.Right,Height=36})
e(a("Frame",{Position=UDim2.fromOffset(14,dL+37),Size=UDim2.new(1,-28,0,1),BackgroundTransparency=.85,BorderSizePixel=0,Visible=dL<80,ZIndex=5},dI),{BackgroundColor3="Rim"})
return dQ,dR end
local dL,dM={},{}
local function dN(dO,dP)
dL[dO]=dL[dO]or dO.Text
local dQ={}
dM[dO],dO.Text=dQ,dP
task.delay(1.6,function()
if dM[dO]==dQ and dO.Parent then
dO.Text=dL[dO]end end)end
dK(10,"NewName","Name this look","Save",function(dO,dP)
local dQ=b.Current.paint.Window
local dR=b.CleanName(dO.Text)
if dR==""then
dR=b.FreeName(dQ and b.Describe(dQ.stops)or"Look")elseif dR==b.DEFAULT_NAME or rawget(at,dR)then
dR=b.FreeName(dR)end
local dS=b.Find(dR)
if dS then
dS.look=b.Copy(b.Current)elseif#b.Saved>=24 then
return dN(dP,"Full, delete one")else
table.insert(b.Saved,1,{name=dR,look=b.Copy(b.Current)})end
dO.Text=""
b.Relist()
b.Save()
M(true)
dN(dP,"Saved")end)
dK(50,"MyCode","Share this look with a code","Copy my code",function(dO,dP)
local dQ=b.Encode(b.Current)
local dR=typeof(setclipboard)=="function"and setclipboard or typeof(toclipboard)=="function"and toclipboard
if dR and pcall(dR,dQ)then
dN(dP,"Copied")else
dO.Text=dQ end end)
dK(90,"Paste","Paste a friend's code here","Use it",function(dO,dP)
local dQ=b.Decode(dO.Text)
if not dQ then
return dN(dP,"Not a code")end
Z()
dO.Text=""
dQ.mine=true
cy(dQ)
dN(dP,"Done")end)
M=function(dO)
if not dO then
return end
for dP,dQ in ipairs(dG)do
dQ:Destroy()end
table.clear(dG)
dH({name="Now",look=b.Current},0,146)
for dP,dQ in ipairs(b.Saved)do
dH(dQ,dP,146)end
dC.CanvasSize=UDim2.fromOffset(0,146+math.ceil((#b.Saved+1)/2)*(dF+34)+6)end
M(true)end
local dC,dD,dE=nil,{},nil
local dF=TweenInfo.new(.06)
local function dG(dH,dI,dJ)
local dK=dH:FindFirstChild("Arrow",true)
for dL,dM in ipairs(dK and dK:GetChildren()or{})do
if dJ then
h(dM,dJ,{BackgroundTransparency=dI})else
dM.BackgroundTransparency=dI end end end
local function dH(dI,dJ,dK)
local dL=dI[dJ]
e(dI,{[dJ]=dK})
local dM=dI[dJ]
if dL==dM then
return end
dI[dJ]=dL
h(dI,g.Hover,{[dJ]=dM})end
function V(dI,dJ,dK)
if typeof(dI)=="string"then
for dL,dM in ipairs(x)do
if dM.Name==dI then
dI=dL end end end
if not x[dI]then
dI=1 end
if dJ and b.PartNamed[dJ]then
G=dJ end
if dI==1 then
A:ClosePopup()end
if dE then
dE()end
dE,M=nil,nil
local dL=N and dI<N and-1 or 1
if L then
local dM=L
if dK then
dM:Destroy()else
dM.Interactable,dM.ScrollingEnabled=false,false
dG(dM,1,dF)
h(dM,g.Slide,{Position=UDim2.new(-dL,0,0,dM.Position.Y.Offset)})
task.delay(g.Slide.Time,function()
dM:Destroy()end)end end
N,F=dI,dI
ds(nil)
local dM=dj.header+dj.tabs+8
local dN=dj.height-dM-58
L=a("ScrollingFrame",{Name="Page",BackgroundTransparency=1,BorderSizePixel=0,Position=UDim2.fromOffset(0,dM),Size=UDim2.new(1,0,0,dN),CanvasSize=UDim2.new(),AutomaticCanvasSize=dI~=5 and Enum.AutomaticSize.Y or Enum.AutomaticSize.None,ScrollingDirection=Enum.ScrollingDirection.Y,ScrollingEnabled=dI~=1,ScrollBarThickness=dI~=1 and 3 or 0,ScrollBarImageTransparency=.5,ZIndex=5},c7)
e(L,{ScrollBarImageColor3="Glyph"})
dE=du[dI](L,dN)
if not dK then
L.Position=UDim2.new(dL,0,0,dM)
local dO=L
dG(dO,1)
task.delay(g.Slide.Time*.7,function()
if dO.Parent then
dG(dO,0,g.Hover)end end)
h(L,g.Slide,{Position=UDim2.fromOffset(0,dM)})end
for dO,dP in ipairs(dD)do
local dQ=dO==dI
if dP.Icon then
dH(dP.Icon,dP.Icon:IsA"TextLabel"and"TextColor3"or"ImageColor3",dQ and"Accent"or"Glyph")end
if dP.Label then
dH(dP.Label,"TextColor3",dQ and"TextPrimary"or"TextMuted")end end
dC:SetTarget(ak+(dI-1)*dC.length)
if dK then
dC:Snap()end end
local function dI()
dh:ClearAllChildren()
di:ClearAllChildren()
table.clear(dD)
local dJ=dj.kind=="side"
local function dK(dL,dM)
local dN=de(dh,"Close",dL-15,dM-15,30,30,function()
A.Customizing.Close()end)
for dO,dP in ipairs{45,-45}do
local dQ=e(a("Frame",{AnchorPoint=Vector2.new(.5,.5),Position=UDim2.fromScale(.5,.5),Size=UDim2.fromOffset(13,2),Rotation=dP,BorderSizePixel=0,ZIndex=9},dN),{BackgroundColor3="TextPrimary"})
aa(dQ,1)end end
if dj.header>0 then
dc(dh,"Customize",20,ak+4,12,240,"TextPrimary",{Bold=true,Height=24})
dc(dh,"Tap any part of your menu to paint it",12,ak+4,36,320,"TextMuted",{Height=16})
dK(dj.width-ak-15,29)elseif dJ then
dK(dj.width-ak-15,27)end
local dL=dj.width-ak*2-(dJ and 40 or 0)
local dM=dL/#x
local dN,dO=dj.header+(dj.header>0 and 0 or 8),dj.tabs-(dj.header>0 and 0 or 8)
local dP=a("Frame",{Name="Lens",BackgroundTransparency=1,Position=UDim2.fromOffset(ak,dN),Size=UDim2.fromOffset(dM,dO),ZIndex=5},dh)
local dQ=aU(dP,d.TabRadius,5,true,true)
dC=a1(dP,dQ,{Axis="X",Width=dM,Stiffness=260,Damping=.8,MaxStretch=26,StretchPerSpeed=.04,Squash=3,PressX=4,PressY=2})
for dR,dS in ipairs(x)do
local dT=a("TextButton",{Name=dS.Name,Text="",AutoButtonColor=false,BackgroundTransparency=1,Position=UDim2.fromOffset(ak+(dR-1)*dM,dN),Size=UDim2.fromOffset(dM,dO),ZIndex=8},dh)
local dU={Icon=dS.Icon and z(dT,dS.Icon,19,9,"Glyph")}
if not dS.Icon then
dU.Icon=dc(dT,"Aa",16,0,0,40,"Glyph",{Align=Enum.TextXAlignment.Center,Bold=true,Height=20,Z=9})
dU.Icon.AnchorPoint=Vector2.new(.5,.5)end
if dU.Icon then
dU.Icon.Position=UDim2.new(.5,0,dJ and.5 or 0,dJ and 0 or 17)end
if not(dJ and dU.Icon)then
dU.Label=dc(dT,dS.Name,12,0,0,dM,"TextMuted",{Align=Enum.TextXAlignment.Center,Bold=true,Z=9})
dU.Label.Position=dU.Icon and UDim2.fromOffset(0,dO-21)or UDim2.new(0,0,.5,-9)end
dD[dR]=dU
dT.MouseButton1Down:Connect(function()
dC:SetPressed(true)end)
dT.MouseButton1Up:Connect(function()
dC:SetPressed(false)end)
dT.MouseLeave:Connect(function()
dC:SetPressed(false)end)
dT.MouseButton1Click:Connect(function()
if N==dR then
return end
ae"Tab"
V(dR)end)end
local function dR(dS,dT,dU,dV)
dc(de(di,dS,ak+dT,6,dU,38,dV),dS,13,0,0,dU,"TextPrimary",{Bold=true,Align=Enum.TextXAlignment.Center,Height=38,Z=9})end
dR("Undo",0,62,function()
local dS=table.remove(K)
if dS then
cy(dS)end end)
dR("Surprise me",70,110,function()
Z()
local dS=b.Copy(b.Current)
dS.name,dS.mine=nil,true
local dT,dU=math.random(),(math.random()<.5 and-1 or 1)*(.06+math.random()*.14)
local dV=math.random()<.2
local dW,dX=dV and.12+math.random()*.2 or.55+math.random()*.4,dV and.97 or.4+math.random()*.6
local dY=(dT+.42+math.random()*.2)%1
dS.paint={Window={angle=45*math.random(0,7),stops={{color=Color3.fromHSV(dT,dW,dX),position=0},{color=Color3.fromHSV((dT+dU)%1,dW,dX*.92),position=1}}},Accent={angle=0,stops={{color=Color3.fromHSV(dY,dV and.85 or.62,dV and.8 or 1),position=0},{color=Color3.fromHSV((dY+.07)%1,dV and.75 or.5,dV and.92 or 1),position=1}}}}
cy(dS)end)
local dS=math.min(124,dj.width-ak*2-188)
local dT=e(a("TextButton",{Name="Done",Text="Done",TextSize=14,AutoButtonColor=false,BorderSizePixel=0,BackgroundColor3=i,AnchorPoint=Vector2.new(1,0),Position=UDim2.new(1,-ak,0,6),Size=UDim2.fromOffset(dS,38),ZIndex=8},di),{FontFace=function()
return ah.Bold end})
dT.Text=""
ab.Corner(dT,10,"ButtonCorner",9)
b.Hairline(dT)
e(a("UIGradient",{},dT),{Color=aK})
dc(dT,"Done",13,0,0,dS,ao,{Bold=true,Align=Enum.TextXAlignment.Center,Height=38,Z=9})
dT.MouseButton1Click:Connect(function()
ae"Close"
A.Customizing.Close()end)end
function U(dJ)
local dK,dL=aD(),ch()
local dM,dN=C.Size.X.Offset,C.Size.Y.Offset
local dO=math.clamp(dN,560,640)
local dP=math.min(1,dK.X*.96/(dM+b4+bC),dK.Y*d.ViewportFill/math.max(dN,dO))*f.DPIScale
local dQ=ap.TouchEnabled and not ap.KeyboardEnabled
local dR,dS,dT
if dP>=(dQ and.78 or.6)then
local dU=(dK.X-(dM+b4+bC)*dP)/2
dR={kind="wide",width=bC,height=dO,header=60,tabs=50,scale=dP,at=Vector2.new(dU+(dM+b4+bC/2)*dP,dK.Y/2)}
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
local dU=not dj or dj.kind~=dR.kind or dj.width~=dR.width or dj.height~=dR.height
dj=dR
cz.Size=UDim2.fromOffset(dR.width,dR.height)
local dV={Position=UDim2.fromOffset(dS.X,dS.Y)}
if dJ then
C.Position,D.Scale=dV.Position,dT
cz.Position,c6.Scale=UDim2.fromOffset(dR.at.X,dR.at.Y),dR.scale else
h(C,g.Settle,dV)
h(D,g.Settle,{Scale=dT})
local dW=dR.kind=="tall"and Vector2.new(0,60)or Vector2.new(60,0)
cz.Position,c6.Scale=UDim2.fromOffset(dR.at.X+dW.X,dR.at.Y+dW.Y),dR.scale*.94
h(cz,g.Settle,{Position=UDim2.fromOffset(dR.at.X,dR.at.Y)})
h(c6,g.Settle,{Scale=dR.scale})end
if dU then
dI()
V(N or F,nil,true)end end
A.Customizing={Place=function(dJ)
U(dJ)
if R then
task.defer(function()
if not S then
ds(R)end end)end end,Show=V,Refresh=function()
if M then
M(true)end end,Corner=function(dJ)
c8.Corner.CornerRadius,da.CornerRadius=UDim.new(0,dJ),UDim.new(0,dJ)
c8.Specular.Size=UDim2.new(1,-dJ*4,0,1)
c8.Edge.SliceScale=math.max(dJ,1)/d.SliceBaseRadius end,Close=function(dJ)
if S then
return end
S=true
A.Customizing,M=nil,nil
if O then
O:Disconnect()
O=nil
W()end
if dE then
dE()end
for dK,dL in ipairs(T)do
dL:Disconnect()end
if P then
P=nil
b.Save()end
dk:Destroy()
dl:Destroy()
local dK=A:FitScale()
local dL=A.Phone and A.RestAt or A.KeepInReach(J,dK)
if dJ then
A.CustomizeHome=nil
h(C,TweenInfo.new(0),{Position=dL})
h(D,TweenInfo.new(0),{Scale=dK})
C.Position,D.Scale=dL,dK
cz:Destroy()
return end
task.delay(g.Settle.Time,function()
if not A.Customizing then
A.CustomizeHome=nil end end)
A.GoingHome=h(C,g.Settle,{Position=dL})
h(D,g.Settle,{Scale=dK})
h(c6,g.Outro,{Scale=c6.Scale*.9})
h(cz,g.Outro,{Position=cz.Position+(dj.kind=="tall"and UDim2.fromOffset(0,dj.height+40)or UDim2.fromOffset(dj.width+60,0))})
task.delay(g.Outro.Time,function()
cz:Destroy()end)end}
N=x[H]and H or nil
if typeof(H)=="string"then
for dJ,dK in ipairs(x)do
if dK.Name==H then
N=dJ end end end
if I and b.PartNamed[I]then
G=I end
ae"Open"
U(false)
dl.Visible=false
task.delay(g.Settle.Time,function()
if not S and N==1 then
ds(dt(G))end end)end end end
local function c6(i,j)
local k=a2("palette","")
if k then
return e(a("ImageLabel",{Name="Glyph",AnchorPoint=Vector2.new(.5,.5),Position=UDim2.fromScale(.5,.5),Size=UDim2.fromOffset(17,17),BackgroundTransparency=1,Image=aF(),ImageRectOffset=k,ImageRectSize=Vector2.new(ar,ar),ZIndex=j},i),{ImageColor3="TextPrimary"})end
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
ab.Bind(a("UICorner",{},p),bB)
e(a("UIGradient",{},p),{Color=aK})
local q=e(ab.Border(p,.6),{Color="Rim"})
p.MouseEnter:Connect(function()
h(q,g.Hover,{Transparency=.25})
ae"Hover"end)
p.MouseLeave:Connect(function()
h(q,g.Leave,{Transparency=.6})end)
p.MouseButton1Click:Connect(function()
o:Open()end)
b_(k,p,function()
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
local cy,cz
local c7={Title="",Footer="",Icon=nil,Position=UDim2.fromOffset(6,6),Size=UDim2.fromOffset(760,600),AutoShow=true,Center=true,AlwaysOnTop=false,CornerRadius=14,NotifySide="Right",ShowCustomCursor=true,ToggleKeybind=Enum.KeyCode.RightControl,Brand="Fishy Studios",Theme=nil,ThemeSelect=nil,Blur=false,Bubble=true,Satellites=false,BubbleText=nil}
function f:CreateWindow(i)
i=bK(c7,i)
self.CornerRadius=i.CornerRadius
self.NotifySide=i.NotifySide
self.ShowCustomCursor=i.ShowCustomCursor
self.ToggleKeybind=i.ToggleKeybind
c3()
bV()
local j=b.Load()
b.Relist()
if i.Theme and rawget(at,i.Theme)and not(j and j.mine)then
j={base=i.Theme,paint={},set={},name=i.Theme}
self.Theme=i.Theme end
if j then
b.Current=j
local k,l=b.Resolve(j)
b.Painted=l
for m,n in pairs(k)do
c[m]=n end end
by()
i.OwnCornerRadius=i.CornerRadius
i.CornerRadius=b.Current.set.WindowCorner or i.CornerRadius
self.CornerRadius=i.CornerRadius
bJ()
local k={AlwaysOnTop=i.AlwaysOnTop,Tabs={},ActiveTab=nil,OnTabOrderChanged=nil,OnThemeChanged=nil}
local l={Info=i,Window=k}
self.Window=k
local m=ci()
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
local t=bO(s,i.CornerRadius,50,true)
local u=a("Frame",{Name="Sheen",Size=UDim2.new(1,0,.55,0),BackgroundColor3=Color3.new(1,1,1),BorderSizePixel=0,ZIndex=2},s)
local v=aa(u,i.CornerRadius)
e(a("UIGradient",{Rotation=90},u),{Transparency=b9})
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
local B=A+aD()/r.Scale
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
local F=bw(A,8,20)
F.Edge.Position,F.Edge.Size=UDim2.fromOffset(-9,-6),UDim2.new(1,18,1,12)
F.Specular.Position=UDim2.new(.5,0,0,-5)
a("UIPadding",{PaddingTop=UDim.new(0,6),PaddingBottom=UDim.new(0,6),PaddingLeft=UDim.new(0,9),PaddingRight=UDim.new(0,9)},A)
B=e(ac(A,{FontFace=ag,TextSize=12,TextWrapped=true,TextTruncate=Enum.TextTruncate.None,AutomaticSize=Enum.AutomaticSize.Y,ZIndex=51}),{TextColor3="TextSecondary"})
C=a("UIScale",{Scale=1},A)
D=cc{{A,"BackgroundTransparency","PopupClear"},{F.Border,"Transparency","BorderTransparency"},{F.Specular,"BackgroundTransparency"},{F.Edge,"ImageTransparency","EdgeTransparency"},{B,"TextTransparency"}}end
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
local M=e(a("Frame",{Name="SidePlate",Position=UDim2.fromOffset(8,8),Size=UDim2.new(0,d.SidebarWidth-12,1,-16),BorderSizePixel=0,ZIndex=1},s),{BackgroundColor3=cl"Sidebar",BackgroundTransparency=function()
return b.Painted.Sidebar and.2 or 1-c.CardFill*.84 end})
ab.Corner(M,10,"CardCorner",12)
e(a("UIGradient",{},M),aC("Sidebar",90))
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
aE(V,function(_)
local c8=r.Scale
local c9=aD()
local da=_-W
local db=math.clamp(Y+da.X/c8,d.MinWindow.X,math.max(d.MinWindow.X,c9.X*d.ViewportFill/c8))
local dc=math.clamp(Z+da.Y/c8,d.MinWindow.Y,math.max(d.MinWindow.Y,c9.Y*d.ViewportFill/c8))
q.Size=UDim2.fromOffset(db,dc)
q.Position=l.KeepInReach(UDim2.new(X.X.Scale,X.X.Offset+(db-Y)*c8/2,X.Y.Scale,X.Y.Offset+(dc-Z)*c8/2),c8)end,function()
T=false
U(false)end)end)
local function V(W)
local X,Y=aD(),q.Size
return(d.HeaderReserve+d.Grip-Y.X.Offset)*W,X.X-(d.SidebarInset+8+d.Grip)*W,n and 6 or math.clamp(X.Y-Y.Y.Offset*W,0,ch()),X.Y-(H.Position.Y.Offset+30)*W end
local function W(X,Y)
local Z=aD()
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
aE(_,function(dh)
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
aE(c8,function(dc)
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
local c8=aD()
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
local dc=a4.TopbarInset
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
local c9=cn(s,"Minimize",n and-8 or-14)
local da=e(a("Frame",{Name="Bar",AnchorPoint=Vector2.new(.5,.5),Position=UDim2.fromScale(.5,.5),Size=UDim2.fromOffset(11,2),BorderSizePixel=0,ZIndex=21},c9),{BackgroundColor3="TextPrimary"})
aa(da,1)
c9.MouseEnter:Connect(function()
h(da,g.Hover,{Size=UDim2.fromOffset(13,2)})end)
c9.MouseLeave:Connect(function()
h(da,g.Leave,{Size=UDim2.fromOffset(11,2)})end)
c9.MouseButton1Click:Connect(function()
f:Toggle(false)end)
local db=cn(s,"Customize",(n and-8 or-14)-d.HeaderButton)
c6(db,21)
db.MouseButton1Click:Connect(function()
f:OpenCustomize()end)
l.MinimizeButton,l.CustomizeButton=c9,db
function l:OnThemeChanged()end
setmetatable(self,{__index=function(dc,dd)
if dd~="KeybindFrame"or dc.Unloaded then
return nil end
dc.KeybindFrame=cw(p)
return rawget(dc,"KeybindFrame")end})
function l:FitScale()
if n then
return Z*f.DPIScale end
local dc=aD()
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
cy(l)
cz(l)
l.Pods={}
l.OpenAttachments=function()end
l.PinControl=function()end
cx(l)
l.OpenCursors=function()end
a7,a8=nil,nil
bN(p)
l.Arrange()
local function dc()
a7,a8=nil,nil
k:_rescale()end
local dd=a5.CurrentCamera
if dd then
f:GiveSignal(dd:GetPropertyChangedSignal"ViewportSize":Connect(function()
dc()
if l.OnViewportChanged then
l.OnViewportChanged()end end))end
f:GiveSignal(p:GetPropertyChangedSignal"AbsoluteSize":Connect(dc))
if n then
f:GiveSignal(a4:GetPropertyChangedSignal"TopbarInset":Connect(dc))end
f:GiveSignal(ap.InputBegan:Connect(function(de)
if not f.PlayerActed and q.Visible and aw(de)then
local df,dg,dh=de.Position,q.AbsolutePosition,q.AbsoluteSize
f.PlayerActed=df.X>=dg.X and df.Y>=dg.Y and df.X<=dg.X+dh.X and df.Y<=dg.Y+dh.Y end
if ap:GetFocusedTextBox()then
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
cy=function(i)
local j,k,l,m,n=i.Window,i.Sidebar,i.Content,i.DragLayer,i.Scale
local o=d.SidebarWidth-d.SidebarInset*2
local p
local function q()
return 1-(1-bS())*.6 end
local r=a("Frame",{Name="Indicator",BackgroundTransparency=1,Position=UDim2.fromOffset(1,0),Size=UDim2.new(1,-2,0,d.TabHeight-2),Visible=false,ZIndex=6},k)
local s=aU(r,11,6,true)
be(s,7,28,28).Position=UDim2.new(0,d.RailX-1,.5,0)
local t=b.Grain(s,7,78,30,424,av(0,1,.3,.9,1,.3),{ImageColor3="Accent",ImageTransparency=function()
return b.Faint(.25)end})
if t then
t.AnchorPoint=Vector2.new(1,.5)
t.Position=UDim2.new(1,i.Phone and-6 or-30,.5,0)end
local u=a1(r,s,bq.TabLens)
u.length=d.TabHeight-2
u:SetTarget(function()
local v=j.ActiveTab
if not v then
return 0 end
return(if p and p.tab==v then v.SlotY else v.Entry.Position.Y.Offset)+1 end)
local v,w,x
local function y()
if x then
return end
local z=a("Frame",{Name="DropSlot",BackgroundTransparency=1,Size=UDim2.new(1,0,0,d.TabHeight),ZIndex=5},k)
v=e(a("Frame",{AnchorPoint=Vector2.new(.5,.5),Position=UDim2.fromScale(.5,.5),Size=UDim2.fromScale(1,1),BackgroundTransparency=1,BorderSizePixel=0,ZIndex=5},z),{BackgroundColor3="LensTint"})
aa(v,d.TabRadius)
w=e(a("UIStroke",{Transparency=1},v),{Color="Rim"})
x=a1(z,v,bq.Slot)
x:SetTarget(function()
return p and p.tab.SlotY or 0 end)end
local function z(A)
if not A.Open or#A.Sections==0 then
return 0 end
return d.DrawerPadTop+#A.Sections*d.SubHeight+d.DrawerPadBottom end
local function A(B)
return d.DrawerPadTop+(B-1)*d.SubHeight+(d.SubHeight-d.BeadHeight)/2 end
local B=nil
local C
local function D(E)
local F=i.Holder.Size.X.Offset+k.Size.X.Offset
local G=#j.Tabs
local H=G<=5 and F/math.max(1,G)or math.max(58,F/5.35)
for I,J in ipairs(j.Tabs)do
J.SlotY,J.RestY=0,nil
J.Entry.AnchorPoint=Vector2.zero
J.Entry.Position,J.Entry.Size=UDim2.fromOffset(math.floor((I-1)*H),0),UDim2.new(0,math.floor(H),1,0)end
k.CanvasSize=UDim2.fromOffset(math.floor(G*H),0)
B=nil
local I=table.find(j.Tabs,j.ActiveTab)
if not I then
return end
if not C then
C=be(k,5,44,27)end
C.Visible=true
local J={Position=UDim2.fromOffset(math.floor((I-.5)*H),18)}
local K={CanvasPosition=Vector2.new(math.clamp((I-.5)*H-F/2,0,math.max(0,G*H-F))*n.Scale,0)}
if E then
h(C,g.Settle,J)
h(k,g.Settle,K)else
C.Position,k.CanvasPosition=J.Position,K.CanvasPosition end end
local function E(F,G,H,I)
if i.Shape=="up"then
return D(F)end
local J=0
for K,L in ipairs(G or j.Tabs)do
L.SlotY=J
if L==H then
J+=d.TabHeight+d.TabGap else
local M=z(L)
local N=L.EntryTween
if N and N.PlaybackState==Enum.PlaybackState.Completed then
N=nil end
if N or L.RestY~=J or L.RestDrawer~=M then
L.RestY,L.RestDrawer=J,M
local O={Position=UDim2.new(.5,0,0,J),Size=UDim2.new(1,0,0,d.TabHeight+M)}
local P={Size=UDim2.new(1,0,0,M)}
if N then
N:Cancel()end
L.EntryTween=nil
if F then
if L.Entry.Size==O.Size and L.Drawer.Size==P.Size then
O.Size=nil else
h(L.Drawer,I or g.Reflow,P)end
L.EntryTween=h(L.Entry,I or g.Reflow,O)else
L.Entry.Position,L.Entry.Size=O.Position,O.Size
L.Drawer.Size=P.Size end end
J+=d.TabHeight+M+d.TabGap end end
local K=math.max(0,J-d.TabGap)
if K~=B then
B=K
k.CanvasSize=UDim2.fromOffset(0,K)end
if F then
u:Wake(.7)else
u:Snap()end end
local function F(G,H)
local I=G==j.ActiveTab
local function J(K,L,M)
if not H or K[L]~=M then
h(K,g.Hover,{[L]=M})end end
J(G.Label,"TextColor3",I and c.TextPrimary or c.TextSecondary)
G.Label.FontFace=I and ah.Bold or ah.Medium
J(G.Mark,G.MarkColor,I and ao()or c.Glyph)
if G.MarkTile then
J(G.MarkTile,"BackgroundTransparency",I and 1 or.9)end
for K,L in ipairs(G.ChevronParts)do
J(L,G.ChevronColor,I and c.TextSecondary or c.TextMuted)end
J(G.Hover,"BackgroundTransparency",1)end
local function G()
for H,I in ipairs(j.Tabs)do
F(I)end end
local function H(I)
I.EffectToken+=1
local J=I.EffectToken
I.Fold(true)
I.BuildDrawer()
for K,L in ipairs(I.Sections)do
local M=L.Label
M.TextTransparency=1
M.Position=UDim2.fromOffset(d.SubLabelX+8,0)
task.delay(.06+K*.035,function()
if I.EffectToken~=J then
return end
h(M,g.FadeIn,{TextTransparency=0,Position=UDim2.fromOffset(d.SubLabelX,0)})end)end
I.BeadBody.BackgroundTransparency=1
task.delay(.14,function()
if I.EffectToken~=J then
return end
h(I.BeadBody,g.FadeIn,{BackgroundTransparency=q()})end)end
local function I(J)
J.EffectToken+=1
J.Fold(false)
if not J.Bead then
return end
h(J.BeadBody,g.FadeOut,{BackgroundTransparency=1})
for K,L in ipairs(J.Sections)do
h(L.Label,g.FadeOut,{TextTransparency=1,Position=UDim2.fromOffset(d.SubLabelX,0)})end end
local J={}
local function K(L,M,N)
if J.old then
J.old.Page.Position=UDim2.new()
J.old.Page.Visible=false end
if J.new then
J:Rest()end
J.old,J.new,J.way,J.flat=L,M,N,i.Shape=="up"
J.value,J.velocity,J.lag,J.lagSpeed=1,0,1,0
local O=N>0 and L or M
local P=i.Holder.Size.Y.Offset+l.Size.Y.Offset
J.length=if J.flat then i.Holder.Size.X.Offset else math.min(P,O and O.Tall or P)
J:Render()
ad.Wake(J)end
function J:Step(L)
self.velocity+=(-210*self.value-26.7*self.velocity)*L
self.value+=self.velocity*L
self.lagSpeed+=(-120*self.lag-18.6*self.lagSpeed)*L
self.lag+=self.lagSpeed*L
if math.abs(self.value)+math.abs(self.lag)>.004 or math.abs(self.velocity)+math.abs(self.lagSpeed)>.04 then
return true end
self.value,self.lag=0,0
return false end
function J:Place(L,M,N,O)
L.Page.Position=self.flat and UDim2.fromOffset(M,0)or UDim2.fromOffset(0,M)
if self.flat or i.Phone or not L.Left then
return end
L.Left.Position,L.Right.Position=UDim2.fromOffset(0,N),UDim2.new(.5,d.ColumnGap/2,0,O)end
function J:Rest()
self:Place(self.new,0,0,0)end
function J:Render()
local L,M=math.floor(self.value*self.length+.5),self.way*self.lag
self:Place(self.new,self.way*L,math.floor(M*26+.5),math.floor(M*80+.5))
if not self.old then
return end
if self.value>.003 then
self.old.Page.Position=self.flat and UDim2.fromOffset(self.way*(L-self.length),0)or UDim2.fromOffset(0,self.way*(L-self.length))else
self.old.Page.Visible,self.old.Page.Position=false,UDim2.new()
self.old=nil end end
local function L(M,N,O)
local P=M.ActiveSection
if P==N then
return end
M.ActiveSection=N
if not M.Bead then
return end
if P then
h(P.Label,g.Hover,{TextColor3=c.TextMuted})end
M.Bead:SetTarget(A(N.Index))
if O then
N.Label.TextColor3=c.TextPrimary
M.Bead:Snap()else
h(N.Label,g.Hover,{TextColor3=c.TextPrimary})end end
local function M(N)
return Vector2.new(k.Position.X.Offset,k.Position.Y.Offset+N-k.CanvasPosition.Y)end
local N={entry=nil,x=0,y=0,vx=0,vy=0,tx=0,ty=0,rotation=0,homing=nil,onLanded=nil}
function N:Step(O)
if self.homing then
local P=self.homing()
self.tx,self.ty=P.X,P.Y end
local P=self.homing and 240 or 700
local Q=2*math.sqrt(P)*(self.homing and.6 or.85)
self.vx+=(P*(self.tx-self.x)-Q*self.vx)*O
self.vy+=(P*(self.ty-self.y)-Q*self.vy)*O
self.x+=self.vx*O
self.y+=self.vy*O
local R=math.clamp(self.vx*.01,-7,7)
self.rotation+=(R-self.rotation)*math.min(1,O*14)
local S=math.abs(self.tx-self.x)<.3 and math.abs(self.ty-self.y)<.3 and math.abs(self.vx)<3 and math.abs(self.vy)<3 and math.abs(self.rotation)<.1
if not S then
return true end
if self.homing then
self.homing=nil
local T=self.onLanded
self.onLanded=nil
if T then
T()end end
return false end
function N:Render()
if self.entry then
self.entry.Position=UDim2.fromOffset(self.x+o/2,self.y)
self.entry.Rotation=self.rotation end
u:Wake(.1)
x:Wake(.1)end
local function O(P)
if P then
x:Snap()
h(v,g.FadeIn,{BackgroundTransparency=.94})
h(w,g.FadeIn,{Transparency=.55})else
h(v,g.FadeOut,{BackgroundTransparency=1})
h(w,g.FadeOut,{Transparency=1})end end
local function P(Q,R)
local S=0
for T,U in ipairs(R)do
local V=d.TabHeight+z(U)
if Q<S+V/2 then
return T end
S+=V+d.TabGap end
return#R+1 end
local function Q(R)
if p then
return end
i:ClosePopup()
local S=R.Open
if S then
R.Open=false
R.EffectToken+=1
R.Fold(false)end
if R.Bead then
R.BeadBody.BackgroundTransparency=1
for T,U in ipairs(R.Sections)do
U.Label.TextTransparency=1 end end
y()
R.RestY=nil
R.Drawer.Size=UDim2.new(1,0,0,0)
if R.EntryTween then
R.EntryTween:Cancel()
R.EntryTween=nil end
local T=M(R.Entry.Position.Y.Offset)
p={tab=R,wasOpen=S,start=T,order=table.clone(j.Tabs)}
p.slot=table.find(p.order,R)
R.Entry.Parent=m
R.Entry.Size=UDim2.fromOffset(o,d.TabHeight)
R.Entry.Position=UDim2.fromOffset(T.X+o/2,T.Y)
R.EntryScale=R.EntryScale or a("UIScale",{Scale=1},R.Entry)
R.LiftShadow=R.LiftShadow or a0(R.Entry,14,1,8)
h(R.EntryScale,g.Pop,{Scale=d.LiftScale})
h(R.LiftShadow,g.Pop,{ImageTransparency=.35})
R.LiftRim=R.LiftRim or e(a("UIStroke",{ApplyStrokeMode=Enum.ApplyStrokeMode.Border,Transparency=1},R.Button),{Color="Rim"})
h(R.LiftRim,g.Pop,{Transparency=.35})
h(R.Label,g.Hover,{TextColor3=c.TextPrimary})
h(R.Mark,g.Hover,{[R.MarkColor]=c.Accent})
R.Button.BackgroundColor3=aR(.3)
h(R.Button,g.Press,{BackgroundTransparency=.04})
u:SetPressed(false)
k.ScrollingEnabled=false
if j.ActiveTab~=R then
O(true)end
N.entry,N.homing,N.onLanded=R.Entry,nil,nil
N.x,N.y,N.tx,N.ty=T.X,T.Y,T.X,T.Y
N.vx,N.vy,N.rotation=0,0,0
ad.Wake(N)
E(true,p.order,R,g.DragReflow)end
local function R(S,T)
local U=p
if not U or U.releasing then
return end
local V=U.tab
local W,X=U.start.X+S,U.start.Y+T
local Y=cQ(j.Tabs,V)
local Z=X-k.Position.Y.Offset+k.CanvasPosition.Y+d.TabHeight/2
local _=P(Z,Y)
if _~=U.slot then
U.slot=_
table.insert(Y,_,V)
U.order=Y
E(true,U.order,V,g.DragReflow)
h(V.EntryScale,g.Press,{Scale=d.LiftScale+.025})
task.delay(g.Press.Time,function()
if p==U and not U.releasing then
h(V.EntryScale,g.Pop,{Scale=d.LiftScale})end end)end
local c8=M(V.SlotY)
local c9=math.clamp(1-(Vector2.new(W,X)-c8).Magnitude/d.MagnetRange,0,1)
c9*=c9
N.tx,N.ty=W+(c8.X-W)*c9,X+(c8.Y-X)*c9
ad.Wake(N)end
local function S(T)
local U=p
if not U then
return end
local V=U.tab
local function W()
if p~=U then
return end
p=nil
N.entry,N.homing,N.onLanded=nil,nil,nil
local X=false
for Y,Z in ipairs(U.order)do
if j.Tabs[Y]~=Z then
X=true
break end end
j.Tabs=U.order
V.Entry.Parent=k
V.Entry.Rotation=0
V.Entry.Size=UDim2.new(1,0,0,d.TabHeight)
V.Entry.Position=UDim2.new(.5,0,0,V.SlotY)
h(V.EntryScale,g.Drop,{Scale=1})
h(V.LiftShadow,g.Settle,{ImageTransparency=1})
h(V.Button,g.Settle,{BackgroundTransparency=1}).Completed:Connect(function()
if not(p and p.tab==V)then
V.Button.BackgroundColor3=c.LensTint end end)
h(V.LiftRim,g.Settle,{Transparency=1})
O(false)
k.ScrollingEnabled=true
if U.wasOpen and j.ActiveTab==V and#V.Sections>0 then
V.Open=true
H(V)end
E(true)
G()
if X and j.OnTabOrderChanged then
task.spawn(j.OnTabOrderChanged,j:GetTabOrder())end end
if T then
W()
return end
if U.releasing then
return end
U.releasing=true
h(V.EntryScale,g.Settle,{Scale=1.02})
N.homing=function()
return M(V.SlotY)end
N.onLanded=W
ad.Wake(N)end
i.EndTabDrag=function()
S(true)end
function j:AddTab(T,U,V)
if typeof(T)=="table"then
U,V,T=T.Icon,T.Description,T.Name end
local W=bY(i)
local X=setmetatable({Name=T,Description=V,Sections={},Open=false,EffectToken=0,SlotY=0,CardOrder=0},W.Meta)
X.Host=W
local function Y()
return j.ActiveTab==X end
local Z=a("Frame",{Name="Tab_"..T,AnchorPoint=Vector2.new(.5,0),BackgroundTransparency=1,Size=UDim2.new(1,0,0,d.TabHeight),ZIndex=10},k)
local _=e(a("TextButton",{Name="Button",Text="",AutoButtonColor=false,BackgroundTransparency=1,BorderSizePixel=0,Size=UDim2.new(1,0,0,d.TabHeight),ZIndex=10},Z),{BackgroundColor3="LensTint"})
aa(_,d.TabRadius)
local c8=_
local function c9()
return Y()and ao()or c.Glyph end
local da,db=cj(U),nil
if not da then
db=a2(U,T)
da=db and aF()end
if da then
X.IconImage=e(a("ImageLabel",{Name="Icon",AnchorPoint=Vector2.new(.5,.5),Position=UDim2.new(0,d.RailX,.5,0),Size=UDim2.fromOffset(d.IconSize+2,d.IconSize+2),BackgroundTransparency=1,Image=da,ImageRectOffset=db or Vector2.zero,ImageRectSize=db and Vector2.new(ar,ar)or Vector2.zero,ScaleType=Enum.ScaleType.Fit,ZIndex=11},_),{ImageColor3=c9})
X.Mark,X.MarkColor=X.IconImage,"ImageColor3"else
X.MarkTile=e(a("Frame",{Name="Icon",AnchorPoint=Vector2.new(.5,.5),Position=UDim2.new(0,d.RailX,.5,0),Size=UDim2.fromOffset(22,22),BorderSizePixel=0,ZIndex=11},_),{BackgroundColor3="LensTint",BackgroundTransparency=function()
return Y()and 1 or.9 end})
aa(X.MarkTile,7)
X.Mark,X.MarkColor=e(ac(X.MarkTile,{Text=b.Initial(T),TextSize=12,TextXAlignment=Enum.TextXAlignment.Center,TextTruncate=Enum.TextTruncate.None,Size=UDim2.fromScale(1,1),ZIndex=12},true),{TextColor3=c9}),"TextColor3"end
X.Label=e(ac(_,{Name="Label",Text=T,TextSize=14,Position=UDim2.fromOffset(d.IconX+d.IconSize+12,0),Size=UDim2.new(1,-(d.IconX+d.IconSize+12+28),1,0),ZIndex=11}),{TextColor3=function()
return Y()and c.TextPrimary or c.TextSecondary end,FontFace=function()
return Y()and ah.Bold or ah.Medium end})
X.Fold,X.Chevron,X.ChevronParts,X.ChevronColor=bX(_,11,function()
return Y()and c.TextSecondary or c.TextMuted end)
X.Chevron.Visible=false
local dc=a("Frame",{Name="Drawer",BackgroundTransparency=1,ClipsDescendants=true,Position=UDim2.fromOffset(0,d.TabHeight),Size=UDim2.new(1,0,0,0),ZIndex=10},Z)
X.Entry,X.Button,X.Hover,X.Drawer=Z,_,c8,dc
local dd,de,df,dg
local dh=0
if i.Phone then
V=nil end
W:Mount(function()
dd=a("Frame",{Name="Page_"..T,BackgroundTransparency=1,Size=UDim2.fromScale(1,1),Visible=j.ActiveTab==X,ZIndex=5})
local di=a("Frame",{Name="Header",BackgroundTransparency=1,Active=true,Size=UDim2.new(1,0,0,d.PageHeaderHeight),ZIndex=5},dd)
i:BindDrag(di)
X.PageTitle=e(ac(di,{Name="Title",Text=T,TextSize=20,Position=UDim2.fromOffset(d.PagePadding+4,V and 12 or 0),Size=UDim2.new(1,-(d.PagePadding+d.HeaderReserve),0,V and 24 or d.PageHeaderHeight),ZIndex=6}),{TextColor3="TextPrimary"})
if i.Phone then
i.PlaceTitle(X)end
if V then
e(ac(di,{Text=V,FontFace=ag,TextSize=12,Position=UDim2.fromOffset(d.PagePadding+4,36),Size=UDim2.new(1,-(d.PagePadding+d.HeaderReserve),0,16),ZIndex=6}),{TextColor3="TextMuted"})end
de=a("ScrollingFrame",{Name="Scroller",BackgroundTransparency=1,BorderSizePixel=0,Position=UDim2.fromOffset(0,d.PageHeaderHeight),Size=UDim2.new(1,-4,1,-d.PageHeaderHeight),CanvasSize=UDim2.new(),AutomaticCanvasSize=Enum.AutomaticSize.Y,ScrollBarThickness=3,ScrollBarImageTransparency=.6,ScrollingDirection=Enum.ScrollingDirection.Y,ZIndex=5},dd)
e(de,{ScrollBarImageColor3="Glyph"})
a("UIPadding",{PaddingTop=UDim.new(0,2),PaddingBottom=UDim.new(0,d.PagePadding),PaddingLeft=UDim.new(0,d.PagePadding),PaddingRight=UDim.new(0,d.PagePadding-4)},de)
a("UIListLayout",{Padding=UDim.new(0,d.ColumnGap),SortOrder=Enum.SortOrder.LayoutOrder},de)
local dj=a("Frame",{Name="Columns",BackgroundTransparency=1,Size=UDim2.new(1,0,0,0),AutomaticSize=Enum.AutomaticSize.Y,LayoutOrder=2},de)
local function dk(dl)
local dm=a("Frame",{Name=dl,BackgroundTransparency=1,Position=UDim2.new(dl=="Left"and 0 or.5,dl=="Left"and 0 or d.ColumnGap/2,0,0),Size=UDim2.new(.5,-d.ColumnGap/2,0,0),AutomaticSize=Enum.AutomaticSize.Y},dj)
a("UIListLayout",{Padding=UDim.new(0,d.ColumnGap),SortOrder=Enum.SortOrder.LayoutOrder},dm)
return dm end
df,dg=dk"Left",dk"Right"
X.Columns,X.Left,X.Right=dj,df,dg
if i.Phone then
i.ArrangeColumns(X)end
X.Page,X.Scroller=dd,de
de:GetPropertyChangedSignal"CanvasPosition":Connect(function()
if os.clock()<dh or#X.Sections==0 then
return end
local dl,dm=de.AbsolutePosition.Y,n.Scale
local dn=X.Sections[1]
local dp=dn.Box.Card.AbsolutePosition.Y
for dq,dr in ipairs(X.Sections)do
local ds=if dr==X.Sections[1]then dp else dr.Box.Card.AbsolutePosition.Y
if(ds-dl)/dm<=48 and ds>=dp then
dn,dp=dr,ds end end
L(X,dn,false)end)end)
W.Attach=function()
dd.Parent=l end
local function di(dj)
local dk=(dj.Box.Card.AbsolutePosition.Y-de.AbsolutePosition.Y)/n.Scale+de.CanvasPosition.Y-2
local dl=math.max(0,de.AbsoluteCanvasSize.Y/n.Scale-de.AbsoluteSize.Y/n.Scale)
dh=os.clock()+g.Scroll.Time+.05
h(de,g.Scroll,{CanvasPosition=Vector2.new(0,math.clamp(dk,0,dl))})end
function X:Show()
if p then
return end
i:ClosePopup()
i:HideTooltip()
if j.ActiveTab==X then
if#X.Sections>0 and not i.Phone then
X.Open=not X.Open
if X.Open then
H(X)else
I(X)end
E(true)end
return end
local dj=j.ActiveTab
aj.Release()
if dj and dj.Host.Built then
dj.Tall=d.PageHeaderHeight+dj.Scroller.AbsoluteCanvasSize.Y/n.Scale+10 end
W.Scope.hidden=false
W:Build()
cN(W.Scope)
W:CatchUp()
j.ActiveTab=X
ae"Tab"
for dk,dl in ipairs(j.Tabs)do
if dl~=X and dl.Open then
dl.Open=false
I(dl)end end
if dj then
dj.Host.Scope.hidden=true end
dd.Visible=true
K(dj and dj.Host.Built and dj or nil,X,dj and table.find(j.Tabs,X)<table.find(j.Tabs,dj)and-1 or 1)
if#X.Sections>0 and not i.Phone then
X.Open=true
H(X)end
E(true)
if dj then
F(dj)end
F(X)end
_.MouseEnter:Connect(function()
if j.ActiveTab~=X and not p then
h(c8,g.Hover,{BackgroundTransparency=.94})
h(X.Label,g.Hover,{TextColor3=c.TextPrimary})end end)
_.MouseLeave:Connect(function()
if p and p.tab==X then
return end
h(c8,g.Leave,{BackgroundTransparency=1})
if j.ActiveTab~=X then
h(X.Label,g.Leave,{TextColor3=c.TextSecondary})end
u:SetPressed(false)end)
_.MouseButton1Down:Connect(function()
if j.ActiveTab==X and not p then
u:SetPressed(true)end
W:Build()end)
_.MouseButton1Up:Connect(function()
u:SetPressed(false)end)
_.MouseButton1Click:Connect(function()
if X.SuppressClick then
X.SuppressClick=false
return end
X:Show()end)
_.InputBegan:Connect(function(dj)
if not aw(dj)or p or i.Shape=="up"then
return end
X.SuppressClick=false
local dk=dj.Position
local dl,dm,dn=false,false,false
local dp=task.delay(d.DragHold,function()
dm=true
if p or f.Unloaded then
return end
X.EntryScale=X.EntryScale or a("UIScale",{Scale=1},X.Entry)
h(X.EntryScale,g.Hover,{Scale=1.03})end)
aE(dj,function(dq)
if dn then
return end
local dr=dq-dk
if not dl then
if dr.Magnitude<d.DragSlop or p then
return end
if not dm then
pcall(task.cancel,dp)
dn=true
return end
dl=true
X.SuppressClick=true
Q(X)end
R(dr.X/n.Scale,dr.Y/n.Scale)end,function()
pcall(task.cancel,dp)
if dl then
S()elseif dm and X.EntryScale then
h(X.EntryScale,g.Hover,{Scale=1})end end)end)
local function dj(dk)
local dl=a("TextButton",{Name="Sub_"..dk.Name,Text="",AutoButtonColor=false,BackgroundTransparency=1,Position=UDim2.fromOffset(0,d.DrawerPadTop+(dk.Index-1)*d.SubHeight),Size=UDim2.new(1,0,0,d.SubHeight),ZIndex=11},dc)
dk.Label=e(ac(dl,{Name="Label",Text=dk.Title,FontFace=ag,TextSize=13,TextTransparency=X.Open and 0 or 1,Position=UDim2.fromOffset(d.SubLabelX,0),Size=UDim2.new(1,-(d.SubLabelX+8),1,0),ZIndex=12}),{TextColor3=function()
return X.ActiveSection==dk and c.TextPrimary or c.TextMuted end})
dl.MouseEnter:Connect(function()
if X.ActiveSection~=dk then
h(dk.Label,g.Hover,{TextColor3=c.TextSecondary})end end)
dl.MouseLeave:Connect(function()
if X.ActiveSection~=dk then
h(dk.Label,g.Leave,{TextColor3=c.TextMuted})end end)
dl.MouseButton1Click:Connect(function()
L(X,dk,false)
di(dk)end)end
local function dk()
local dl=a("Frame",{Name="Bead",BackgroundTransparency=1,Position=UDim2.fromOffset(d.SubLabelX-12,0),Size=UDim2.new(1,12-d.SubLabelX,0,d.BeadHeight),ZIndex=11},dc)
local dm=aU(dl,8,11)
e(dm,{BackgroundTransparency=function()
return X.Open and q()or 1 end})
return dl,dm end
function X.BuildDrawer()
if X.Bead then
return end
local dl,dm=dk()
X.BeadBody=dm
X.Bead=a1(dl,X.BeadBody,bq.Bead)
for dn,dp in ipairs(X.Sections)do
dj(dp)end
if X.ActiveSection then
X.Bead:SetTarget(A(X.ActiveSection.Index))
X.Bead:Snap()end end
local function dl(dm,dn)
local dp=#X.Sections+1
local dq={Name=dm,Title=dm,Index=dp,Box=dn}
table.insert(X.Sections,dq)
if dp==1 then
X.Chevron.Visible=not i.Phone end
if not X.ActiveSection then
X.ActiveSection=dq end
if X.Bead then
dj(dq)end
if j.ActiveTab==X and not X.Open and not i.Phone then
X.Open=true
X.BuildDrawer()
X.Fold(true)
X.BeadBody.BackgroundTransparency=q()
for dr,ds in ipairs(X.Sections)do
ds.Label.TextTransparency=0 end end
if i.Shape~="up"then
E(false)end
return dq end
local function dm()
X.CardOrder+=1
return X.CardOrder end
function X:AddLeftGroupbox(dn,dp)
local dq=b2(i,W,function()
return df end,dn,dp,dm())
dl(dn,dq)
return dq end
function X:AddRightGroupbox(dn,dp)
local dq=b2(i,W,function()
return dg end,dn,dp,dm())
dl(dn,dq)
return dq end
local function dn(dp,dq)
local dr=cv(i,W,dp,dm())
local ds=dl(dq or"Tabbox",dr)
local dt=dr.AddTab
function dr:AddTab(du)
local dv=dt(dr,du)
if not dq then
local dw={}
for dx,dy in ipairs(dr.Tabs)do
table.insert(dw,dy.Name)end
ds.Title=table.concat(dw," / ")
if ds.Label then
ds.Label.Text=ds.Title end end
return dv end
return dr end
function X:AddLeftTabbox(dp)
return dn(function()
return df end,dp)end
function X:AddRightTabbox(dp)
return dn(function()
return dg end,dp)end
local dp,dq
local function dr(ds)
local function dt()
return if dp.IsNormal then a9()else c.Warning end
if not dq then
if ds.Visible==false then
return end
local du=a("Frame",{Name="WarningBox",Size=UDim2.new(1,0,0,0),AutomaticSize=Enum.AutomaticSize.Y,LayoutOrder=1,Visible=false},de)
e(bx(du,d.CardRadius),{Color=dt,Transparency=function()
return.6 end})
local dv=a("Frame",{BackgroundTransparency=1,Size=UDim2.new(1,0,0,0),AutomaticSize=Enum.AutomaticSize.Y},du)
a("UIPadding",{PaddingTop=UDim.new(0,11),PaddingBottom=UDim.new(0,12),PaddingLeft=UDim.new(0,52),PaddingRight=UDim.new(0,14)},dv)
aV(dv,2)
local dw=e(a("Frame",{Name="Tile",BackgroundTransparency=.8,BorderSizePixel=0,Position=UDim2.fromOffset(12,12),Size=UDim2.fromOffset(28,28),ZIndex=3},du),{BackgroundColor3=dt})
aa(dw,8)
dq={Box=du,Tile=dw}
dq.Title=e(ac(dv,{TextSize=14,Size=UDim2.new(1,0,0,18),LayoutOrder=1}),{TextColor3="TextPrimary"})
dq.Text=e(ac(dv,{FontFace=ag,TextSize=13,RichText=true,TextWrapped=true,TextTruncate=Enum.TextTruncate.None,TextYAlignment=Enum.TextYAlignment.Top,Size=UDim2.new(1,0,0,0),AutomaticSize=Enum.AutomaticSize.Y,LayoutOrder=2}),{TextColor3="TextSecondary"})end
local du=if ds.IsNormal then"info"else"triangle-alert"
if dq.Name~=du then
dq.Name=du
if dq.Sign then
dq.Sign:Destroy()end
dq.Sign=aA(dq.Tile,du,nil,17,4)
if dq.Sign then
dq.Sign.Position=UDim2.fromScale(.5,.5)
e(dq.Sign,{ImageColor3=dt})else
dq.Sign=e(ac(dq.Tile,{Text=ds.IsNormal and"i"or"!",TextSize=15,TextXAlignment=Enum.TextXAlignment.Center,Size=UDim2.fromScale(1,1),ZIndex=4}),{TextColor3=dt})end
dq.Tile.BackgroundColor3=dt()
dq.Box:FindFirstChildOfClass"UIStroke".Color=dt()end
dq.Box.Visible=ds.Visible~=false
dq.Title.Text=ds.Title or"Notice"
dq.Text.Text=ds.Text or""end
function X:UpdateWarningBox(ds)
local dt=dp~=nil
dp=bK(dp or{},ds)
dp.Visible=(ds or{}).Visible
if W.Built then
dr(dp)elseif not dt then
W:Mount(function()
dr(dp)end)end end
function X:SelectSection(ds)
for dt,du in ipairs(X.Sections)do
if du.Name==ds then
W:Build()
L(X,du,false)
di(du)
return end end end
table.insert(j.Tabs,X)
if not j.ActiveTab then
j.ActiveTab=X
W.Scope.hidden=false
W:Schedule()
r.Visible=i.Shape~="up"end
if i.Shape=="up"then
i.DressTab(X)end
E(false)
F(X,true)
return X end
function i.DressTab(T)
local U=i.Shape=="up"
local V,W=T.Button:FindFirstChild"Icon",T.Label
T.Button.Size=U and UDim2.fromScale(1,1)or UDim2.new(1,0,0,d.TabHeight)
if V then
V.Position=U and UDim2.new(.5,0,0,18)or UDim2.new(0,d.RailX,.5,0)end
aP[W],W.TextSize=nil,U and 11 or 14
if not U then
aQ(W)end
W.TextXAlignment=U and Enum.TextXAlignment.Center or Enum.TextXAlignment.Left
W.Position=U and UDim2.fromOffset(1,34)or UDim2.fromOffset(d.IconX+d.IconSize+12,0)
W.Size=U and UDim2.new(1,-2,0,15)or UDim2.new(1,-(d.IconX+d.IconSize+12+20),1,0)
if not U then
T.Entry.AnchorPoint=Vector2.new(.5,0)end
T.RestY=nil end
function i.ArrangeColumns(T)
local U=T.Columns
if not U then
return end
local V,W=i.Shape=="up",U:FindFirstChildOfClass"UIListLayout"
if V and not W then
a("UIListLayout",{Padding=UDim.new(0,d.ColumnGap),SortOrder=Enum.SortOrder.LayoutOrder},U)elseif W and not V then
W:Destroy()end
for X,Y in ipairs{"Left","Right"}do
local Z=U[Y]
Z.LayoutOrder=X
Z.Size=V and UDim2.fromScale(1,0)or UDim2.new(.5,-d.ColumnGap/2,0,0)
Z.Position=V and UDim2.new()or UDim2.new(X==1 and 0 or.5,X==1 and 0 or d.ColumnGap/2,0,0)end end
function i.PlaceTitle(T)
local U=d.PagePadding+4+(i.TitleIndent or 0)
T.PageTitle.Position=UDim2.fromOffset(U,0)
T.PageTitle.Size=UDim2.new(1,-(U+d.HeaderReserve),0,d.PageHeaderHeight)end
function i.ArrangeTabs()
if p then
i.EndTabDrag()end
local T=i.Shape=="up"
r.Visible=not T and j.ActiveTab~=nil
if C then
C.Visible=T end
for U,V in ipairs(j.Tabs)do
i.DressTab(V)
if rawget(V,"Columns")then
i.ArrangeColumns(V)end
if rawget(V,"PageTitle")then
i.PlaceTitle(V)end end
E(false)end
function j:GetTabOrder()
local T={}
for U,V in ipairs(j.Tabs)do
T[U]=V.Name end
return T end
function j:SetTabOrder(T)
if p then
return end
local U,V,W={},{},{}
for X,Y in ipairs(j.Tabs)do
U[Y.Name]=Y end
for X,Y in ipairs(T)do
local Z=U[Y]
if Z and not W[Z]then
table.insert(V,Z)
W[Z]=true end end
for X,Y in ipairs(j.Tabs)do
if not W[Y]then
table.insert(V,Y)end end
j.Tabs=V
E(true)end end
do
local i={Tuck={Length=62,Depth=9,Radius=5,Join=9},Rest={Length=104,Depth=40,Radius=15,Join=13},ListWidth=188,ListHead=44,ListFoot=42,ListRow=34,ListRadius=18,ListJoin=16,FloatHeight=42,Magnet=72,Catch=30,Pull=74,TuckAfter=4,HoverDelay=.12,LeaveDelay=.25}
local j={Tuck={Length=66,Depth=11,Radius=6,Join=10},Rest={Length=110,Depth=44,Radius=16,Join=14},ListWidth=196,ListHead=46,ListFoot=38,ListRow=44,ListRadius=18,ListJoin=16,FloatHeight=46,Magnet=72,Catch=34,Pull=84,TuckAfter=4,HoverDelay=.12,LeaveDelay=.25}
local k,l,m,n=aS,aL,bc,ax
local o={"Top","Right","Bottom","Left"}
local p=ac
local q=TweenInfo.new(.12,Enum.EasingStyle.Quad,Enum.EasingDirection.In)
local r=TweenInfo.new(.3,Enum.EasingStyle.Quint,Enum.EasingDirection.Out,0,false,.07)
cz=function(s)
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
local J=aq()
local K=aa(I,z.Rest.Radius)
e(a("UIGradient",{Rotation=90},I),{Color=bv})
local L=bt(I,z.Rest.Radius,.8,3)
local M=e(a("UIStroke",{Transparency=ba()},I),{Color="Rim"})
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
local S=be(R,5,28,28)
local T=e(a("ImageLabel",{Name="Icon",BackgroundTransparency=1,AnchorPoint=Vector2.new(.5,.5),Size=UDim2.fromOffset(18,18),ScaleType=Enum.ScaleType.Fit,ZIndex=6},R),{ImageColor3=ao})
local U=e(t(R,{Name="Letter",Text="",TextSize=14,AnchorPoint=Vector2.new(.5,.5),Size=UDim2.fromOffset(24,20),TextXAlignment=Enum.TextXAlignment.Center,ZIndex=6}),{TextColor3=ao})
local V,W=Q(R)
local X=e(t(R,{Name="Ping",Text="--",TextSize=13,AnchorPoint=Vector2.new(.5,.5),Size=UDim2.fromOffset(36,16),TextXAlignment=Enum.TextXAlignment.Center,TextTruncate=Enum.TextTruncate.None,ZIndex=5}),{TextColor3="TextPrimary"})
local Y=e(t(R,{Name="Label",Text=y,TextSize=14,AnchorPoint=Vector2.new(0,.5),Position=UDim2.new(0,45,.5,0),Size=UDim2.new(1,-116,0,20),Visible=false,ZIndex=5}),{TextColor3="TextPrimary"})
local Z,_
local function c8()
Z=math.min(180,math.ceil(am(y,14,Enum.Font.GothamBold)/aI()*1.06)+4)
_=45+Z+14+11+8+34+8 end
c8()
local c9=a("Frame",{Name="Sliver",BackgroundTransparency=1,Position=UDim2.fromScale(.5,.5),Visible=false,ZIndex=5},P)
local da={}
for db,dc in pairs{Full=R,Tuck=c9}do
da[db]={Frame=dc,Scale=a("UIScale",{Scale=0},dc),On=false,Token=0}end
local function db(dc,dd,de,df)
local dg=da[dc]
if dd==dg.On and not de then
return end
dg.On=dd
dg.Token+=1
local dh=dg.Token
if de or not G.Visible then
h(dg.Scale,TweenInfo.new(0),{Scale=dd and 1 or 0})
dg.Scale.Scale=dd and 1 or 0
dg.Frame.Visible=dd
return end
dg.Frame.Visible=true
if dd and df then
dg.Scale.Scale=0 elseif dd then
dg.Scale.Scale=.55 end
h(dg.Scale,if not dd then q elseif df then r else g.Reveal,{Scale=dd and 1 or 0})
if not dd then
task.delay(q.Time,function()
if dh==dg.Token then
dg.Frame.Visible=false end end)end end
local dc={}
for dd=1,3 do
dc[dd]=a("Frame",{AnchorPoint=Vector2.new(.5,.5),BorderSizePixel=0,Size=UDim2.fromOffset(3,3),ZIndex=5},c9)
aa(dc[dd],1)end
local dd=a("TextButton",{Name="Hitbox",Text="",AutoButtonColor=false,BackgroundTransparency=1,ZIndex=6},G)
local function de()
local df=u.ActiveTab
local dg=df and df.IconImage
J(T,"Visible",dg~=nil)
J(U,"Visible",dg==nil)
if dg then
J(T,"Image",dg.Image)
J(T,"ImageRectOffset",dg.ImageRectOffset)
J(T,"ImageRectSize",dg.ImageRectSize)else
J(U,"Text",b.Initial(df and df.Name or y))end end
local df
local function dg(dh)
local di=af.Strength(af.Ping)
local dj=af.Ping and tostring(math.floor(af.Ping+.5))or"--"
if E.mode=="Tuck"then
if di~=E.sliverShown or dh then
E.sliverShown=di
for dk,dl in ipairs(dc)do
dl.BackgroundColor3=if dk<=math.max(1,di)then af.StrengthColor(di)else c.Glyph
dl.BackgroundTransparency=dk<=math.max(1,di)and 0 or.6 end end
return end
W(di,dh)
if X.Text~=dj then
X.Text=dj end
if df and E.mode=="List"then
df.Refresh(di,dj,dh)end end
e(c9,{BackgroundColor3=function()
task.defer(function()
if not f.Unloaded and G.Visible then
dg(true)end end)
return a9()end})
local dh,di=Vector2.new(1,1),{0,0,0,0}
local function dj()
dh=F.AbsoluteSize
local dk,dl=s.ScreenGui.AbsolutePosition,F.AbsolutePosition
local dm=dl+dh-(dk+s.ScreenGui.AbsoluteSize)
di={dk.Y-dl.Y-10,dm.X-10,dm.Y-10,dk.X-dl.X-10}
for dn,dp in ipairs(di)do
di[dn]=math.max(0,dp)end end
local function dk(dl)
return if dl%2==1 then dh.X else dh.Y end
local function dl(dm)
if dm==k then
return 0 end
if dm==l then
return dh.X end
if dm==m then
return dh.X+dh.Y end
return dh.X*2+dh.Y end
local function dm()
return(dh.X+dh.Y)*2 end
local function dn(dp)
dp=dp%dm()
for dq=n,l,-1 do
if dp>=dl(dq)then
return dq,dp-dl(dq)end end
return k,dp end
local function dp(dq)
local dr,ds=math.clamp(dq.X,0,dh.X),math.clamp(dq.Y,0,dh.Y)
local dt={ds,dh.X-dr,dh.Y-ds,dr}
local du=k
for dv=2,4 do
if dt[dv]<dt[du]then
du=dv end end
local dv=({dr,ds,dh.X-dr,dh.Y-ds})[du]
return dl(du)+dv,dt[du],du end
local function dq(dr,ds)
local dt=dm()
return dr+math.floor((ds-dr)/dt+.5)*dt end
local function dr(ds)
local dt,du=dn(ds)
local dv=dk(dt)
local dw=z.Rest.Length/2+z.Rest.Join+12
local dx,dy=dw,dv-dw
if f.IsMobile then
if dt==l then
dy=math.min(dy,dv*.56)end
if dt==n then
dx=math.max(dx,dv*.44)end
if dt==m then
dx,dy=math.max(dx,dv*.36),math.min(dy,dv*.64)end end
if dx>dy then
dx,dy=dv/2,dv/2 end
return ds+math.clamp(du,dx,dy)-du end
local function ds(dt,du,dv,dw)
if dt==k then
return du,0,dv,dw end
if dt==l then
return dh.X-dw,du,dh.X,dv end
if dt==m then
return dh.X-dv,dh.Y-dw,dh.X-du,dh.Y end
return 0,dh.Y-dv,dw,dh.Y-du end
local function dt(du,dv,dw)
local dx,dy=dn(du)
local dz=dk(dx)
local dA=dy+dv/2-dz
if dA<=0 then
dA=dy+dv/2
if dA>=dv then
return ds(dx,dy-dv/2,dy+dv/2,dw+di[dx])end
dx=(dx-2)%4+1 end
local dB=math.clamp(dA/dv,0,1)
local dC,dD=dw+(dv-dw)*(1-dB)^1.45,dw+(dv-dw)*dB^1.45
local dE=dx%4+1
local dF,dG=dC+di[dE],dD+di[dx]
if dx==k then
return dh.X-dF,0,dh.X,dG end
if dx==l then
return dh.X-dG,dh.Y-dF,dh.X,dh.Y end
if dx==m then
return 0,dh.Y-dG,dF,dh.Y end
return 0,0,dG,dF end
local function du()
local dv=math.max(1,#u.Tabs)*z.ListRow
return math.min(z.ListHead+dv+z.ListFoot,dh.Y-2*z.ListJoin-16)end
local dv={0,0,0,0}
local dw,dx={0,0,0,0},{0,0,0,0}
local dy,dz,dA=0,0,0
local function dB()
local dC=E.mode
if dC=="Window"then
local dD
dx[1],dx[2],dx[3],dx[4],dD=s.PillWindowRect(F)
dz,dA=f.CornerRadius*dD,0
return end
if not E.docked then
local dD,dE=_,z.FloatHeight
if dC=="List"then
dD,dE=z.ListWidth,du()end
local dF=math.clamp(E.at.X,dD/2+6,math.max(dD/2+6,dh.X-dD/2-6))
local dG=math.clamp(E.at.Y,dE/2+6,math.max(dE/2+6,dh.Y-dE/2-6))
dx[1],dx[2],dx[3],dx[4]=dF-dD/2,dG-dE/2,dF+dD/2,dG+dE/2
dz,dA=dC=="List"and z.ListRadius or z.Rest.Radius,0
return end
local dD,dE=dn(E.s)
if dC=="List"then
local dF=dD%2==1
local dG,dH=dF and z.ListWidth or du(),dF and du()or z.ListWidth
local dI=dG/2
local dJ=dk(dD)
dE=math.clamp(dE,dI+z.ListJoin+4,math.max(dI+z.ListJoin+4,dJ-dI-z.ListJoin-4))
dx[1],dx[2],dx[3],dx[4]=ds(dD,dE-dI,dE+dI,dH+di[dD])
dz,dA=z.ListRadius,z.ListJoin
return end
local dF=dC=="Tuck"and z.Tuck or z.Rest
local dG,dH=dF.Depth,dF.Length
if dC=="Drag"then
dG+=math.clamp((E.pull or 0)*.42,0,26)
dG*=1-math.min(.2,math.abs(E.sSpeed)/9000)end
dx[1],dx[2],dx[3],dx[4]=dt(E.s,dH,dG)
local dI=math.min(dE,dk(dD)-dE)
local dJ=dC=="Drag"and math.clamp(1-dI/(dH*.55),0,1)or 0
dz,dA=dF.Radius+(dG*.8-dF.Radius)*dJ,dF.Join+9*dJ end
local dC
local dD
local dE=-1
function E:Step(dF)
local dG=false
local dH=self.mode=="Drag"
local dI=dC and 1800 or 110
local dJ=self.sGoal-self.s
if math.abs(dJ)>.05 or math.abs(self.sSpeed)>1 then
self.sSpeed+=(dI*dJ-2*math.sqrt(dI)*self.sSpeed)*dF
self.s+=self.sSpeed*dF
dG=true elseif self.sSpeed~=0 or dJ~=0 then
self.s,self.sSpeed=self.sGoal,0 end
if dG or dE~=ad.frame then
dE=ad.frame
dB()end
local dK=self.mode=="Window"
for dL=1,4 do
local dM=dx[dL]-dv[dL]
local dN=if dL<=2 then dM<0 else dM>0
local dO=if dK then 460 elseif dN then 620 elseif dH then 340 else 250
local dP=2*math.sqrt(dO)*(if dK then 1 elseif dN then.7 else.78)
if math.abs(dM)>.15 or math.abs(dw[dL])>3 then
dw[dL]+=(dO*dM-dP*dw[dL])*dF
dv[dL]+=dw[dL]*dF
dG=true else
dv[dL],dw[dL]=dx[dL],0 end end
if math.abs(dz-dy)>.1 then
dy+=(dz-dy)*math.min(1,dF*18)
dG=true else
dy=dz end
for dL,dM in ipairs(N)do
local dN=dM.want or 0
if math.abs(dN-dM.size)>.2 then
dM.size+=(dN-dM.size)*math.min(1,dF*26)
dG=true else
dM.size=dN end end
return dG end
local function dF(dG,dH,dI,dJ,dK,dL,dM,dN,dO,dP,dQ)
local dR=dH*2+(dI and 1 or 0)
if dG.key~=dR then
dG.key,dG.size=dR,0 end
local dS,dT,dU
if dH==k then
dS,dT,dU=dI and dh.X-dL or dJ,dI and-dw[3]or dw[1],dM elseif dH==l then
dS,dT,dU=dI and dh.Y-dM or dK,dI and-dw[4]or dw[2],dh.X-dJ elseif dH==m then
dS,dT,dU=dI and dJ or dh.X-dL,dI and dw[1]or-dw[3],dh.Y-dK else
dS,dT,dU=dI and dK or dh.Y-dM,dI and dw[2]or-dw[4],dL end
dG.want=math.clamp(math.min(dA+math.clamp(dT*.03,-5,16),dU-dN,dS),0,40)
if dA==0 then
dG.want=0 end
local dV=math.floor(math.min(dG.size,math.max(0,dS))+.5)
dG.Place(J,dH,dI,dV,math.max(dJ,0)-dO,math.max(dK,0)-dP,math.min(dL,dh.X)-dO,math.min(dM,dh.Y)-dP,dQ)end
function E:Render()
local dG,dH,dI,dJ=math.floor(dv[1]+.5),math.floor(dv[2]+.5),math.floor(dv[3]+.5),math.floor(dv[4]+.5)
dI,dJ=math.max(dI,dG+4),math.max(dJ,dH+4)
local dK=self.docked and self.mode~="Window"
local dL={dK and dH<=1,dK and dI>=dh.X-1,dK and dJ>=dh.Y-1,dK and dG<=1}
local dM=math.floor(math.min(dy,(dI-dG)/2,(dJ-dH)/2)+.5)
local dN=dM+1
local dO,dP=dL[n]and-dN or dG,dL[k]and-dN or dH
local dQ,dR=dL[l]and dh.X+dN or dI,dL[m]and dh.Y+dN or dJ
J(G,"Position",UDim2.fromOffset(dO,dP))
J(G,"Size",UDim2.fromOffset(dQ-dO,dR-dP))
J(K,"CornerRadius",UDim.new(0,dM))
J(L,"SliceScale",math.max(dM,1)/d.SliceBaseRadius)
local dS=math.clamp(dM*1.3,12,28)
J(H,"SliceScale",dS/d.GlowRingInset)
J(H,"Size",UDim2.new(1,dS*2,1,dS*2))
local dT,dU=(dL[n]and dN+di[n]or 0),(dL[k]and dN+di[k]or 0)
local dV,dW=(dL[l]and dN+di[l]or 0),(dL[m]and dN+di[m]or 0)
J(P,"Position",UDim2.fromOffset(dT,dU))
J(P,"Size",UDim2.new(1,-dT-dV,1,-dU-dW))
local dX={}
for dY=1,4 do
if dL[dY]then
dX[#dX+1]=dY end end
if#dX==0 or#dX>2 then
for dY,dZ in ipairs(N)do
dZ.want=0
J(dZ.Clip,"Visible",false)
dZ.key=nil end else
local dY,dZ=dX[1],dX[2]or dX[1]
if dY==k and dZ==n then
dY,dZ=dZ,dY end
dF(N[1],dY,false,dG,dH,dI,dJ,dM,dO,dP,dR-dP)
dF(N[2],dZ,true,dG,dH,dI,dJ,dM,dO,dP,dR-dP)end
if self.opening then
self.opening(dG,dH,dI,dJ)end
local dY=dD and self.mode~="Window"and math.abs(self.s-self.sGoal)<3 and math.abs(self.sSpeed)<40
for dZ=1,4 do
dY=dY and math.abs(dv[dZ]-dx[dZ])<2 end
if dY then
local dZ=dD
dD=nil
task.defer(dZ)end end
local function dG()
ad.Wake(E)end
local dH,dI,dJ
local function dK(dL)
if dL then
pcall(task.cancel,dL)end end
local function dL()
local dM=E.mode
local dN,dO,dP=dM=="List",dM=="Tuck",not E.docked
local dQ=dn(E.s)
local dR=dP or dQ%2==1
local dS=dM=="Drag"and not dP
local dT=not dN and not dO and dM~="Window"
if df then
J(df.Frame,"Visible",dN)end
local dU=not(dN or dM=="Window")
local dV=da.Full.On or da.Tuck.On
db("Full",dT,not dU,dV)
db("Tuck",dO,not dU,dV)
if dT then
J(Y,"Visible",dP)
J(V,"Visible",not dS)
J(X,"Visible",not dS)
de()end
if dO then
for dW,dX in ipairs(dc)do
J(dX,"Position",UDim2.new(.5,dR and(dW-2)*7 or 0,.5,dR and 0 or(dW-2)*7))end elseif dT then
local dW,dX,dY
local dZ=(z.Rest.Depth-z.Rest.Length)/2
if dS then
dW=UDim2.fromScale(.5,.5)elseif dP then
dW,dX,dY=UDim2.new(0,z.FloatHeight/2,.5,0),UDim2.new(1,-56,.5,0),UDim2.new(1,-26,.5,0)elseif dR then
dW,dX,dY=UDim2.new(.5,dZ,.5,0),UDim2.new(.5,1,.5,0),UDim2.new(.5,29,.5,0)else
dW,dX,dY=UDim2.new(.5,0,.5,dZ),UDim2.new(.5,0,.5,5),UDim2.new(.5,0,.5,29)end
J(S,"Position",dW)
J(T,"Position",dW)
J(U,"Position",dW)
if dX then
J(V,"Position",dX)
J(X,"Position",dY)end end
local dW=dO and(f.IsMobile and 34 or 6)or 0
J(dd,"Position",UDim2.fromOffset(-dW,-dW))
J(dd,"Size",UDim2.new(1,dW*2,1,dW*2))
J(dd,"Visible",not dN and dM~="Window")
af.CountFrames("pill",dN)end
local dM
local function dN()
dK(dH)
dH=task.delay(z.TuckAfter,function()
if not f.Unloaded and E.mode=="Rest"and E.docked and not E.press then
dM"Tuck"end end)end
dM=function(dO)
E.mode=dO
dK(dI)
dL()
dg(true)
if dO=="Rest"then
dN()end
if df and dO~="List"then
df.Watch(false)end
dG()end
E.SetMode=dM
local dO
local function dP()
local dQ=a("Frame",{Name="List",BackgroundTransparency=1,Visible=false,ZIndex=6},P)
local dR=a("TextButton",{Name="Head",Text="",AutoButtonColor=false,BackgroundTransparency=1,Size=UDim2.new(1,0,0,z.ListHead),ZIndex=6},dQ)
local dS=e(t(dR,{Text=y,TextSize=14,Position=UDim2.fromOffset(18,2),Size=UDim2.new(1,-52,1,0),ZIndex=7}),{TextColor3="TextPrimary"})
local dT,dU=co(dR,7)
dT.Position=UDim2.new(1,-22,.5,1)
for dV,dW in ipairs(dU)do
e(dW,{BackgroundColor3="TextMuted"})end
local dV=a("ScrollingFrame",{Name="Rows",BackgroundTransparency=1,BorderSizePixel=0,ScrollBarThickness=0,ScrollingDirection=Enum.ScrollingDirection.Y,Position=UDim2.fromOffset(0,z.ListHead),Size=UDim2.new(1,0,1,-z.ListHead-z.ListFoot),CanvasSize=UDim2.new(),ZIndex=6},dQ)
local dW=a("Frame",{Name="Foot",BackgroundTransparency=1,AnchorPoint=Vector2.new(0,1),Position=UDim2.new(0,0,1,-4),Size=UDim2.new(1,0,0,26),ZIndex=6},dQ)
e(a("Frame",{Name="Line",Position=UDim2.fromOffset(18,-5),Size=UDim2.new(1,-36,0,1),BackgroundTransparency=.86,BorderSizePixel=0,ZIndex=6},dW),{BackgroundColor3="Rim"})
local dX,dY=Q(dW)
dX.Position=UDim2.new(0,23,.5,0)
local function dZ(d_,d0,d1,d2,d3)
return e(t(dW,{TextSize=12,FontFace=d3,AnchorPoint=Vector2.new(d0,0),Position=d_,Size=UDim2.new(0,56,1,0),TextXAlignment=d1,TextTruncate=Enum.TextTruncate.None,ZIndex=7}),{TextColor3=d2})end
local d_=dZ(UDim2.fromOffset(35,0),0,Enum.TextXAlignment.Left,"TextPrimary",aX)
local d0=dZ(UDim2.new(.5,14,0,0),.5,Enum.TextXAlignment.Center,"TextSecondary",ag)
local d1=dZ(UDim2.new(1,-18,0,0),1,Enum.TextXAlignment.Right,"TextSecondary",ag)
local d2={Frame=dQ,Title=dS}
function d2.Refresh(d3,d4,d5)
dY(d3,d5)
local d6=af.Clock(os.clock()-af.SessionStart):gsub("^00:","")
for d7,d8 in pairs{[d_]=d4.." ms",[d0]=(af.Fps>0 and af.Fps or"--").." fps",[d1]=d6}do
if d7.Text~=d8 then
d7.Text=d8 end end end
local d3={}
function d2.Fill()
for d4,d5 in ipairs(u.Tabs)do
local d6=d3[d5]
if not d6 then
d6={}
d6.Button=a("TextButton",{Name="Tab_"..d5.Name,Text="",AutoButtonColor=false,BackgroundTransparency=1,Size=UDim2.new(1,0,0,z.ListRow),ZIndex=6},dV)
d6.Plate=e(a("Frame",{Position=UDim2.fromOffset(9,1),Size=UDim2.new(1,-18,1,-3),BorderSizePixel=0,BackgroundTransparency=1,ZIndex=6},d6.Button),{BackgroundColor3="LensTint"})
aa(d6.Plate,9)
d6.Tile=be(d6.Button,6,24,24,7)
d6.Tile.Position=UDim2.new(0,27,.5,0)
d6.Open=aU(d6.Plate,9,6,true)
local d7=function()
return u.ActiveTab==d5 and ao()or c.TextSecondary end
if d5.IconImage then
d6.Glyph=e(a("ImageLabel",{AnchorPoint=Vector2.new(.5,.5),Position=UDim2.new(0,27,.5,0),Size=UDim2.fromOffset(17,17),BackgroundTransparency=1,Image=d5.IconImage.Image,ImageRectOffset=d5.IconImage.ImageRectOffset,ImageRectSize=d5.IconImage.ImageRectSize,ScaleType=Enum.ScaleType.Fit,ZIndex=7},d6.Button),{ImageColor3=d7})else
d6.Mark=e(a("Frame",{AnchorPoint=Vector2.new(.5,.5),Position=UDim2.new(0,27,.5,0),Size=UDim2.fromOffset(22,22),BackgroundTransparency=.9,BorderSizePixel=0,ZIndex=6},d6.Button),{BackgroundColor3="LensTint"})
aa(d6.Mark,7)
d6.Glyph=e(t(d6.Button,{Text=b.Initial(d5.Name),TextSize=12,AnchorPoint=Vector2.new(.5,.5),Position=UDim2.new(0,27,.5,0),Size=UDim2.fromOffset(20,20),TextXAlignment=Enum.TextXAlignment.Center,ZIndex=7}),{TextColor3=d7})end
d6.Label=e(t(d6.Button,{Text=d5.Name,FontFace=ag,TextSize=f.IsMobile and 15 or 13,Position=UDim2.fromOffset(47,0),Size=UDim2.new(1,-63,1,0),ZIndex=7}),{FontFace=function()
return u.ActiveTab==d5 and ah.Bold or ah.Medium end,TextColor3=function()
return u.ActiveTab==d5 and c.TextPrimary or c.TextSecondary end})
d6.Button.MouseEnter:Connect(function()
if u.ActiveTab~=d5 then
h(d6.Plate,g.Hover,{BackgroundTransparency=.92})end
ae"Hover"end)
d6.Button.MouseLeave:Connect(function()
if u.ActiveTab~=d5 then
h(d6.Plate,g.Leave,{BackgroundTransparency=1})end end)
d6.Button.InputBegan:Connect(function(d8)
dO(d8)end)
d6.Button.MouseButton1Click:Connect(function()
if E.carried then
return end
d5:Show()
f:Toggle(true)end)
d3[d5]=d6 end
local d7=u.ActiveTab==d5
d6.Button.Position=UDim2.fromOffset(0,(d4-1)*z.ListRow)
d6.Plate.BackgroundTransparency=1
d6.Open.Visible,d6.Tile.Visible=d7,d7
if d6.Mark then
d6.Mark.Visible=not d7 end
d6.Label.FontFace=d7 and ah.Bold or ah.Medium
d6.Label.TextColor3=d7 and c.TextPrimary or c.TextSecondary
d6.Glyph[d5.IconImage and"ImageColor3"or"TextColor3"]=d7 and ao()or c.TextSecondary end
dV.CanvasSize=UDim2.fromOffset(0,#u.Tabs*z.ListRow)end
dR.InputBegan:Connect(function(d4)
dO(d4)end)
dW.InputBegan:Connect(function(d4)
dO(d4)end)
dR.MouseButton1Click:Connect(function()
if not E.carried then
f:Toggle(true)end end)
local d4={}
local function d5(d6,d7)
local d8=Vector2.new(d6.X,d6.Y)-F.AbsolutePosition
return d8.X<dx[1]-d7 or d8.X>dx[3]+d7 or d8.Y<dx[2]-d7 or d8.Y>dx[4]+d7 end
function d2.Watch(d6)
for d7,d8 in ipairs(d4)do
d8:Disconnect()end
table.clear(d4)
dK(dJ)
dJ=nil
if not d6 then
return end
d4[1]=ap.InputChanged:Connect(function(d7)
if d7.UserInputType~=Enum.UserInputType.MouseMovement or dC then
return end
if not d5(d7.Position,14)then
dK(dJ)
dJ=nil elseif not dJ then
dJ=task.delay(z.LeaveDelay,function()
dJ=nil
if E.mode=="List"and not dC then
dM"Rest"end end)end end)
d4[2]=ap.InputBegan:Connect(function(d7)
if aw(d7)and d5(d7.Position,0)and E.mode=="List"then
dM"Rest"end end)end
return d2 end
function E.OpenList()
if E.mode~="Rest"and E.mode~="Tuck"then
return end
df=df or dP()
df.Fill()
local dQ=dn(E.s)
local dR=df.Frame
dR.Size=UDim2.fromOffset(z.ListWidth,du())
local dS=not E.docked or dQ%2==1
dR.AnchorPoint=Vector2.new(if dQ==n and E.docked then 1 elseif dS then.5 else 0,if dQ==k and E.docked then 1 elseif dS and E.docked then 0 else.5)
dR.Position=UDim2.fromScale(dR.AnchorPoint.X,dR.AnchorPoint.Y)
dK(dH)
ae"Open"
dM"List"
df.Watch(true)end
local function dQ(dR)
return Vector2.new(dR.X,dR.Y)-F.AbsolutePosition end
local function dR()
return Vector2.new((dv[1]+dv[3])/2,(dv[2]+dv[4])/2)end
local function dS()
local dT,dU=dn(E.sGoal)
an.Pill=if E.docked then string.format("%s:%.4f",o[dT],dU/dk(dT))else string.format("Float:%.4f:%.4f",E.at.X/dh.X,E.at.Y/dh.Y)
bg()end
local function dT(dU)
if E.docked then
local dV,dW=dp(dU)
E.pull=math.max(0,dW-z.Rest.Depth/2)
if E.pull>z.Pull then
E.docked,E.at,E.pull=false,dU-dC.grab,0
E.sSpeed,E.sGoal=0,E.s
ae"Tick"
dM"Drag"
return end
E.sGoal=dq(dV,E.s)else
E.at=dU-dC.grab
local dV,dW=dp(dU)
if dW<z.Catch then
E.docked,E.s,E.sGoal,E.sSpeed=true,dV,dV,0
ae"Tick"
dM"Drag"
return end end
dG()end
local function dU()
E.pull=0
if E.docked then
E.sGoal=dr(E.s+math.clamp(E.sSpeed*.2,-520,520))
ae"ToggleOff"else
local dV=dp(E.at)
local dW={dx[2],dh.X-dx[3],dh.Y-dx[4],dx[1]}
local dX=k
for dY=2,4 do
if dW[dY]<dW[dX]then
dX=dY end end
if dW[dX]<z.Magnet then
local dY=({E.at.X,E.at.Y,dh.X-E.at.X,dh.Y-E.at.Y})[dX]
dV=dr(dl(dX)+math.clamp(dY,1,dk(dX)-1))
E.docked,E.s,E.sGoal,E.sSpeed=true,dV,dV,0
ae"Tick"end end
dS()
dL()
dD=function()
if E.mode=="Drag"and not dC then
dM"Rest"end end
dG()end
dO=function(dV)
if not aw(dV)or dC or E.mode=="Window"or E.mode=="Hidden"then
return end
local dW=dV.UserInputType==Enum.UserInputType.Touch
dC={start=dQ(dV.Position),grab=dQ(dV.Position)-dR(),moved=false}
E.press,E.carried=dC,false
dK(dI)
local dX=E.mode=="List"
aE(dV,function(dY)
if E.mode=="Window"or E.mode=="Hidden"then
return end
local dZ=dQ(dY)
if not dC.moved then
if(dZ-dC.start).Magnitude<(dW and 10 or d.TapSlop)then
return end
dC.moved,E.carried=true,true
if dX then
dC.grab=Vector2.zero end
dM"Drag"end
dT(dZ)end,function()
local dY=dC
dC,E.press=nil,nil
if f.Unloaded or E.mode=="Window"or E.mode=="Hidden"then
return end
if dY.moved then
dU()elseif not dX then
if dW then
E.OpenList()else
f:Toggle(true)end end end)end
dd.InputBegan:Connect(dO)
dd.MouseEnter:Connect(function()
if dC or ap:GetLastInputType()==Enum.UserInputType.Touch then
return end
dK(dI)
dI=task.delay(z.HoverDelay,function()
if not dC and not f.Unloaded then
E.OpenList()end end)end)
dd.MouseLeave:Connect(function()
dK(dI)end)
af.OnTick(function()
if G.Visible and E.mode~="Window"and E.mode~="Drag"then
dg()end end)
local dV={}
local function dW(dX,dY)
for dZ,d_ in ipairs(dV)do
d_:Cancel()end
table.clear(dV)
for dZ,d_ in ipairs{{I,"BackgroundTransparency",0},{M,"Transparency",ba()},{L,"ImageTransparency",.8},{H,"ImageTransparency",c.ShadowTransparency}}do
local d0=1-(1-d_[3])*dX
if dY then
table.insert(dV,h(d_[1],dY,{[d_[2]]=d0}))else
d_[1][d_[2]]=d0 end end end
local function dX()
dB()
for dY=1,4 do
dv[dY],dw[dY]=dx[dY],0 end
dy=dz
E:Render()end
local function dY()
dj()
local dZ,d_,d0=tostring(an.Pill):match"^(%a+):([%d%.]+):?([%d%.]*)$"
d_,d0=tonumber(d_),tonumber(d0)
if dZ=="Float"and d_ and d0 then
E.docked,E.at=false,Vector2.new(math.clamp(d_,0,1)*dh.X,math.clamp(d0,0,1)*dh.Y)
E.s=dl(l)+dh.Y/2 else
local d1=table.find(o,dZ)or l
local d2=table.find(o,dZ)and d_ or(f.IsMobile and.38 or.46)
E.docked=true
E.s=dr(dl(d1)+math.clamp(d2,.01,.99)*dk(d1))end
E.sGoal,E.sSpeed=E.s,0 end
function E:Cling(dZ,d_)
dj()
local d0=dZ==l and d_ or dh.Y-d_
self.docked=true
self.s=dr(dl(dZ)+math.clamp(d0,1,dh.Y-1))
self.sGoal,self.sSpeed=self.s,0
dS()end
function E:Pour(dZ)
dj()
c8()
self.opening=nil
if self.mode=="Hidden"then
self.mode="Window"
dL()
dX()
dW(0)
G.Visible=true
dW(1,TweenInfo.new(.07,Enum.EasingStyle.Linear))
task.delay(.07,dZ)else
dZ()end end
function E:Shrink()
dW(1)
dM"Drag"
dD=function()
if self.mode=="Drag"and not dC then
dM"Rest"end end end
function E:Grow(dZ)
dj()
dM"Window"
dB()
local d_=dx[3]-dx[1]
self.opening=function(d0,d1,d2)
if d2-d0<d_*.8 then
return end
self.opening=nil
dZ()
dW(0,TweenInfo.new(.18,Enum.EasingStyle.Quad,Enum.EasingDirection.Out))
local d3=B
task.delay(.2,function()
if d3~=B or self.mode~="Window"then
return end
self:Hide()end)end end
function E:Hide()
dK(dH)
dK(dI)
if df then
df.Watch(false)end
af.CountFrames("pill",false)
G.Visible=false
self.mode,self.opening,dD="Hidden",nil,nil end
function E:Beside(dZ,d_)
return dn(self.sGoal)==dZ and dx[4]>dh.Y-d_ end
function E:Retitle()
Y.Text=y
if df then
df.Title.Text=y end
c8()
if self.mode~="Hidden"then
dL()
dG()end end
function E:Refit()
local dZ,d_=dn(self.sGoal)
local d0=d_/math.max(1,dk(dZ))
local d1,d2=self.at and self.at.X/dh.X,self.at and self.at.Y/dh.Y
dj()
self.s=dr(dl(dZ)+d0*dk(dZ))
self.sGoal,self.sSpeed=self.s,0
if self.at then
self.at=Vector2.new(d1*dh.X,d2*dh.Y)end
if self.mode=="List"then
dM"Rest"end
if self.mode~="Hidden"then
dX()end end
f:OnUnload(function()
dK(dH)
dK(dI)
dK(dJ)
if df then
df.Watch(false)end
F:Destroy()end)
s.ScreenGui:GetPropertyChangedSignal"DisplayOrder":Connect(function()
F.DisplayOrder=s.ScreenGui.DisplayOrder+1 end)
bN(F)
dY()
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
local H,I,J=v.Position,v.Size,a5.CurrentCamera and a5.CurrentCamera.ViewportSize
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
a6()
bJ()
self:UpdateKeybindFrame()
local o=self.Window and self.Window._W
if o and o.Customizing then
o.Customizing.Refresh()end end
if by()then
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
local v=p and p.Holder.Visible and cf(o)
self.ThemeMorph=aO.Heartbeat:Connect(function(w)
r+=w
if r>=j then
self.ThemeMorph:Disconnect()
self.ThemeMorph=nil
return n()end
if r-s<1/61 then
return end
s=r
local x=b7:GetValue(r/j,Enum.EasingStyle.Quint,Enum.EasingDirection.Out)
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
a6(true,not(p and p.Holder.Visible),v and v())end)else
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
if not j and not rawget(at,i)then
return i==b.DEFAULT_NAME end
if not self:_mayRestyle()then
return true end
local k=j and b.Copy(j.look)or{base=i,paint={},set={}}
k.name,k.mine=i,j~=nil
self.AccentGradient=nil
self:_showLook(k,b8)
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
a6(true)
local m=self.Window and self.Window._W
if m and m.Customizing then
m.Customizing.Refresh()end end
function f:FactoryReset()
c4()
bV()
self.AccentGradient=nil
self:_showLook({base=b.START,paint={},set={}},b8)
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
for j in pairs(table.clone(bM))do
j()end
for j,k in ipairs(self.Signals)do
pcall(function()
k:Disconnect()end)end
for j,k in ipairs(self.UnloadSignals)do
task.spawn(k)end
if self.ScreenGui then
pcall(function()
self.ScreenGui:Destroy()end)end
table.clear(aN)
table.clear(aH)
if az then
pcall(function()
az:Destroy()end)end
if a3 then
pcall(function()
a3:Destroy()end)end
for j,k in pairs(bj)do
pcall(function()
k:Destroy()end)
bj[j]=nil end
table.clear(self.Registry)
table.clear(aY)
table.clear(br)
table.clear(bF)
table.clear(aZ.Members)
table.clear(ab.Bound)
table.clear(aP)
table.clear(ai.New)
table.clear(ai.Lists)end
cG.Library=f
return f end
