-- Generated from src/ by tools/build.sh: edit src/, not this. To write a script with it, read API.md instead.
--[[
    FishyUI — liquid glass UI library by Fishy Studios
    Drop-in API replacement for deividcomsono/Obsidian

    Target : Roblox client, Luau, any executor. Also previews in Studio edit mode.
    Load   : loadstring(game:HttpGet("https://raw.githubusercontent.com/centvindisc-byte/FishyUI/main/Library.lua"))()
]]
local d,c,ag,ap,ab,an,ad,ai,ae,af,ah,aj,ao,as=UDim2.new,UDim2.fromOffset,UDim2.fromScale,UDim.new,Vector2.new,Color3.new,math.max,math.min,math.clamp,math.floor,math.abs,table.insert,Enum.TextXAlignment,task.delay
local function aH(i)
local j=game:GetService(i)
return typeof(cloneref)=="function"and cloneref(j)or j end
local bp=aH"GuiService"
local bJ=aH"HttpService"
local aT=aH"Players"
local a5=aH"RunService"
local bK=aH"TextService"
local cr=aH"TweenService"
local aG=aH"UserInputService"
local bq=aH"Workspace"
local function aM(...)
local i,j={},{...}
for k=1,#j,2 do
aj(i,NumberSequenceKeypoint.new(j[k],j[k+1]))end
return NumberSequence.new(i)end
local br=Font.fromEnum(Enum.Font.GothamBold)
local av=Font.new(br.Family,Enum.FontWeight.Medium)
local bL=Font.fromEnum(Enum.Font.RobotoMono)
local aw={Bold=br,Medium=av,Mono=bL,Room=1}
local aI={Dusk={"323337 292A2E 232427 B2B5C0 AAADB8 8C8F9A D6D9E4 0E0E11 9DB3E0 7B93C8 F4F5F9 A8ABB6 060609 F1F2F6 BABDC7 9497A2","0.04 0.88 0.72 0.97 0.94 0.62 0.62",Deep="191A1D",CardFill=.66,Calm=.6},Slate={"242933 1A1E26 14171E 96A4BC 92A0B8 74829C C8D6EE 06080C 86AAD2 6A8FBB F2F6FB 98A4B8 020408 EEF2F8 B0BACA 8893A6","0.04 0.88 0.72 0.97 0.94 0.62 0.62",Deep="0F1218",CardFill=.66,Calm=.6},Sand={"353332 2A2827 222120 BEB8B0 B6B0A8 98928A E6DFD6 100F0E D6BA96 BFA079 FAF7F3 B4AEA6 080706 F5F3F0 C5C0B9 A09A92","0.04 0.88 0.72 0.97 0.94 0.62 0.62",Deep="1B1A19",CardFill=.66,Calm=.6},Amethyst={"261642 0F091B 07030F E2D2FF E8E0FF C0A6F8 DECEFF 000000 CD91FF 9D5BFF FFFFFF B2A0CD 030108 F8F6FD C0B7D8 968BB4","0.3 0.66 0.5 0.9 0.94 0.72 0.55"},Glacier={"183250 0A1526 040712 CEEAFF DEF0FF 94C6F4 C8E6FF 000814 7CD0FF 3E96EE FFFFFF 9AB8D2 01040A F4FAFF B4CCE2 809AB4","0.44 0.46 0.34 0.82 0.93 0.66 0.62"},Sakura={"4E1E38 1C0A18 0B040C FFD8EA FFE4F0 F6A2CC FFD2E6 0A0006 FF8EC2 E85298 FFFFFF D6AAC0 080206 FFF7FB E6C0D2 B28A9E","0.3 0.62 0.48 0.9 0.94 0.72 0.55"},Aurora={"10423E 091822 0D0618 C6FFEC D6FFF2 96CEEE BEFAE4 000808 62F2C2 26C696 FFFFFF 9ACEC0 010606 F2FFFA B0DED0 7CAA9E","0.3 0.6 0.45 0.88 0.94 0.72 0.55"},Onyx={"24221F 131211 0A0A09 96886E D2C4AA 968468 ECD4A4 000000 EAC278 C69646 FCF6EA ACA292 000000 F6F1E8 C0B7A8 8A8276","0.04 0.9 0.7 1 0.95 0.6 0.35"},Frost={"FCFDFF EAEFF8 D6DEEE A0AECC FFFFFF CED8EC 2E4074 2E4074 4070F0 2852D6 FFFFFF 606A84 1E2848 161A28 465068 7A8498","0.16 0.3 0.42 0.78 0.95 0.93 0.72"},Neon={"240836 0D0419 04020C FF54CC FF8CDE 5CDEFF FF7ADE 000000 48ECFF FF48C0 FFFFFF CC98E0 961496 FFF4FC DEB6E8 A27AB2","0.2 0.42 0.08 1 0.95 0.58 0.62"},Ember={"522610 1F0E08 0C0604 FFD6B2 FFE4CC F0A064 FFD0A2 080200 FF9E4A E86A28 FFFAF4 D6B092 0A0402 FFF8F0 E8C4A8 B08A6E","0.28 0.62 0.5 0.88 0.94 0.72 0.55"},Midnight={"08080A 030304 000000 484854 787882 50505A FFFFFF FFFFFF 8EA2FF 6270F2 F2F2F8 8E8E98 000000 EEEEF4 A2A2AC 666670","0.02 1 0.25 1 0.965 0.95 0.3"},Smoke={"303036 151518 08080A ECECF2 F0F0F6 B2B2BE F0F0F8 000000 EEEEF6 AAAAB8 1C1C20 AAAAB2 000000 F8F8FA C0C0C6 8C8C94","0.34 0.6 0.55 0.88 0.94 0.72 0.55"}}
for i,j in pairs(aI)do
local k={"PaneTop PaneMid PaneBottom Rim EdgeMid EdgeLow LensTint Field Accent AccentDeep Knob Glyph Shadow TextPrimary TextSecondary TextMuted","PaneTransparency EdgeTransparency BorderTransparency SheenTransparency CardTransparency FieldTransparency ShadowTransparency"}
local l={Deep=j.Deep and Color3.fromHex(j.Deep),CardFill=j.CardFill,Calm=j.Calm}
for m,n in ipairs(k)do
local o=j[m]:gmatch"%S+"
for p in n:gmatch"%S+"do
l[p]=if m==1 then Color3.fromHex(o())else tonumber(o())end end
aI[i]=l end
for i,j in pairs(aI)do
local k=j.PaneMid.G<.5
local l,m=j.TextSecondary,j.TextMuted
j.TextSecondary=l:Lerp(j.TextPrimary,j.Calm and.3 or k and.6 or.25)
j.TextMuted=if j.Calm then m:Lerp(l,.4)elseif k then l:Lerp(j.TextPrimary,.42)else m:Lerp(j.TextPrimary,.5)
j.Warning,j.Danger,j.Success=Color3.fromRGB(255,198,112),Color3.fromRGB(255,112,132),Color3.fromRGB(110,232,160)
j.Deep=j.Deep or k and j.PaneMid:Lerp(an(),.62)or an(1,1,1)
j.Ink=j.PaneBottom:Lerp(an(),k and.3 or.8)
j.WindowClear=ai(j.PaneTransparency*.5,.16)
j.CardFill=j.CardFill or(k and.5 or.64)
j.Calm=j.Calm or 0
j.PopupClear=0 end
local g=table.clone(aI.Dusk)
local aJ="FishyUI"
local bM=aJ.."/theme.txt"
local cs=.45
local b={MAX_STOPS=8,FILE=aJ.."/looks.json",DEFAULT_NAME="My look",START="Dusk",READABLE=3.4,Parts={{Key="Window",Fill=true},{Key="Sidebar",Fill=true},{Key="Cards",Fill=true},{Key="Toggles",Fill=true},{Key="Sliders",Fill=true},{Key="Accent",Fill=true},{Key="Buttons",Fill=true},{Key="Fields",Fill=true},{Key="Tabs",Fill=true},{Key="Popups",Fill=true},{Key="Titles"},{Key="Text"},{Key="Small",Name="Small text"},{Key="Icons"},{Key="Knobs"},{Key="Borders"},{Key="Edge",Name="Edge light"},{Key="Shadow"}},PartNamed={},Settings={Clear={0,60,"a"},Cards={0,100,"b"},Edge={0,100,"c"},Shine={0,60,"d"},Shadow={0,100,"e"},Popups={0,40,"f"},WindowCorner={0,28,"g"},CardCorner={0,20,"h"},ButtonCorner={0,16,"i"},SwitchCorner={0,12,"j"},SliderHeight={12,28,"k"},Border={0,3,"l"},Weight={100,900,"m"},TextSize={85,120,"n"}},Current={base="Dusk",paint={},set={}},Saved={},Fonts={},Painted={}}
for i,j in ipairs(b.Parts)do
j.Index,j.Name=i,j.Name or j.Key
b.PartNamed[j.Key]=j end
function b.Luminance(i)
local function j(k)
return k<=.04045 and k/12.92 or((k+.055)/1.055)^2.4 end
return.2126*j(i.R)+.7152*j(i.G)+.0722*j(i.B)end
function b.Contrast(i,j)
local k,l=b.Luminance(i),b.Luminance(j)
return(ad(k,l)+.05)/(ai(k,l)+.05)end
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
local n=ae(m.position,0,1)
if n>k+.001 and n<.998 then
aj(j,ColorSequenceKeypoint.new(n,m.color))
k=n end end
aj(j,ColorSequenceKeypoint.new(1,i[#i].color))
return ColorSequence.new(j)end
function b.Readable(i,j,k,l)
local m=b.Luminance(j)>.4 and an()or an(1,1,1)
for n=1,40 do
if b.Contrast(k:Lerp(i,l),j)>=b.READABLE then
break end
i=i:Lerp(m,.06)end
return i end
function b.Resolve(i)
local j=table.clone(aI[i.base]or aI.Amethyst)
local k={}
local l,m=i.paint,i.set
local n=not i.raw
local o,p=an(1,1,1),an()
for q,r in pairs(i.tokens or{})do
j[q]=r end
local q=l.Window and l.Window.stops
if q then
local r=b.Sample(q,0):Lerp(b.Sample(q,1),.5):Lerp(b.Sample(q,.5),.34)
local s,t=r:ToHSV()
local u=ai(1,t*2)
local function v(w,x)
return Color3.fromHSV(s,w*u,x)end
local w=.3*r.R+.59*r.G+.11*r.B<.6
if w then
local x,y=1,0
for z=0,4 do
local A=b.Sample(q,z/4)
local B=.3*A.R+.59*A.G+.11*A.B
x,y=ai(x,B),y+B/5 end
local z=ae((x+y)/2/.38,0,1)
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
local v=m.Clear and not q and ai(m.Clear/100,.15)or 0
local w=q and b.Sample(q,.5)or j.PaneMid
while j.WindowClear>v do
local x=w:Lerp(s and p or o,.75)
if b.Contrast(x:Lerp(t,u()),j.TextMuted)>=b.READABLE then
break end
j.WindowClear=ad(v,j.WindowClear-.02)end end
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
v("Cards",j.TextSecondary,x,ad(.4,j.CardFill))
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
if ai(b.Contrast(j[A],y),b.Contrast(j[A],C))>=b.READABLE then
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
return af(l[i]*100+.5)end
return({CardCorner=12,ButtonCorner=9,SwitchCorner=8,SliderHeight=20,Border=1,Weight=500,TextSize=100})[i]end
function b.Encode(i)
local j={"FISHY1","b"..i.base}
for k,l in ipairs(b.Parts)do
local m=i.paint[l.Key]
if m then
local n=string.format("p%d_%d_",l.Index,(m.angle or 90)%360)
for o,p in ipairs(m.stops)do
n..=p.color:ToHex():upper()..string.format("%02X",af(p.position*100+.5))end
aj(j,n)end end
local k={}
for l,m in pairs(i.set)do
aj(k,"s"..b.Settings[l][3]..string.format("%d",af(m+.5)))end
for l,m in pairs(i.tokens or{})do
if typeof(m)=="Color3"then
aj(k,"t"..l.."_"..m:ToHex():upper())else
aj(k,"n"..l.."_"..string.format("%d",af(m*1000+.5)))end end
table.sort(k)
for l,m in ipairs(k)do
aj(j,m)end
if i.font then
aj(j,"f"..i.font)end
if i.still then
aj(j,"x")end
if i.raw then
aj(j,"r")end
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
if m=="b"and rawget(aI,n)then
j.base=n elseif m=="p"then
local o,p,q=n:match"^(%d%d?)_(%d%d?%d?)_(%x+)$"
local r=o and b.Parts[tonumber(o)]
if r and#q%8==0 then
local s={}
for t=1,ai(#q/8,r.Fill and b.MAX_STOPS or 1)do
local u=(t-1)*8
aj(s,{color=k(q:sub(u+1,u+6)),position=ae(tonumber(q:sub(u+7,u+8),16)/100,0,1)})end
table.sort(s,function(t,u)
return t.position<u.position end)
j.paint[r.Key]={stops=s,angle=tonumber(p)%360}end elseif m=="s"then
local o,p=n:match"^(%l)(%d%d?%d?)$"
for q,r in pairs(b.Settings)do
if r[3]==o then
j.set[q]=ae(tonumber(p),r[1],r[2])end end elseif m=="t"or m=="n"then
local o,p=n:match"^(%a+)_(%x+)$"
local q=o and g[o]
if m=="t"and typeof(q)=="Color3"and#p==6 then
j.tokens=j.tokens or{}
j.tokens[o]=k(p)elseif m=="n"and typeof(q)=="number"and tonumber(p)then
j.tokens=j.tokens or{}
j.tokens[o]=ae(tonumber(p)/1000,0,1)end elseif m=="f"and b.Fonts[n]then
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
while j==b.DEFAULT_NAME or rawget(aI,j)or b.Find(j)do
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
if typeof(isfolder)=="function"and typeof(makefolder)=="function"and not isfolder(aJ)then
makefolder(aJ)end
writefile(b.FILE,bJ:JSONEncode{version=2,current=b.Encode(b.Current),mine=b.Current.mine==true,saved=i})end)end
function b.Load()
if typeof(readfile)~="function"or typeof(isfile)~="function"then
return nil end
local i
pcall(function()
if isfile(b.FILE)then
local j=bJ:JSONDecode(readfile(b.FILE))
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
aj(b.Saved,{name=n,look=m})end end elseif isfile(bM)then
local j=readfile(bM)
if j~="Amethyst"and rawget(aI,j)then
i={base=j,paint={},set={}}end end end)
return i end
local bN={b.DEFAULT_NAME}
function b.Find(i)
for j,k in ipairs(b.Saved)do
if k.name==i then
return k,j end end
return nil end
function b.Relist()
table.clear(bN)
aj(bN,b.DEFAULT_NAME)
for i,j in ipairs(b.Saved)do
aj(bN,j.name)end end
setmetatable(aI,{__index=function(i,j)
if j==b.DEFAULT_NAME then
return g end
local k=b.Find(j)
return k and(b.Resolve(k.look))or nil end})
local function aD()
local i=g.Accent
local j=.3*i.R+.59*i.G+.11*i.B>.55
return j and g.Ink or an(1,1,1)end
local function b3()
if b.Painted.Window then
return b.Painted.Window.Sequence end
local i=g.LensTint
local j=an(i.R*.6,i.G*.6,i.B*.6)
local k=if g.PaneMid.G<.5 then ai(g.PaneTransparency,.3)*.9 else 0
return ColorSequence.new{ColorSequenceKeypoint.new(.0,g.PaneTop:Lerp(j,k)),ColorSequenceKeypoint.new(.5,g.PaneMid:Lerp(j,k)),ColorSequenceKeypoint.new(1.0,g.PaneBottom:Lerp(j,k))}end
local function cS()
return ColorSequence.new{ColorSequenceKeypoint.new(.00,b.Current.paint.Edge and g.EdgeMid or an(1,1,1)),ColorSequenceKeypoint.new(.40,g.EdgeMid),ColorSequenceKeypoint.new(1.00,g.EdgeLow)}end
local function ct()
local i=g.SheenTransparency
return aM(0,i,.55,i+(1-i)*.65,1,1)end
local cu={GlassEdge="rbxassetid://108437916503362",GlassGlow="rbxassetid://99623734860368",Spark="rbxassetid://86707188750389"}
local function a6(i,j)
return TweenInfo.new(i,Enum.EasingStyle[j],Enum.EasingDirection.Out)end
local h={Now=a6(0,"Quad"),Press=a6(.1,"Quad"),Hover=a6(.18,"Quart"),Leave=a6(.32,"Quart"),Enter=a6(.26,"Quint"),Exit=a6(.16,"Quad"),Move=a6(.4,"Quint")}
local aa={ViewportFill=.94,MinWindow=ab(600,400),FooterHeight=28,ResizeGrip=18,HeaderButton=32,HeaderButtons=3,SliceBaseRadius=18,GlowRingInset=28,SidebarWidth=208,SidebarInset=12,BrandHeight=56,TabHeight=38,TabGap=4,TabRadius=10,IconX=12,IconSize=16,SubHeight=28,DrawerPadTop=2,DrawerPadBottom=6,BeadHeight=24,DragHold=.22,DragSlop=8,LiftScale=1.03,PageHeaderHeight=60,PagePadding=14,ColumnGap=12,CardPadding=12,CardRadius=12,ElementGap=8,Grip=72,TapSlop=6,PingGood=100,PingFair=200}
aa.RailX=aa.IconX+aa.IconSize/2
aa.SubLabelX=aa.RailX+14
aa.HeaderReserve=14+aa.HeaderButtons*aa.HeaderButton+14
local at={Quick=900,Move=420,Glide=150,Give=.9}
local bO={TabLens={Height=aa.TabHeight,MaxStretch=22,StretchPerSpeed=.045,Squash=5,PressX=4,PressY=2,FlareRest=.62,FlarePeak=.24},Bead={Height=aa.BeadHeight,MaxStretch=9,StretchPerSpeed=.035,Squash=1,PressX=0,PressY=0},Slot={Height=aa.TabHeight,MaxStretch=12,StretchPerSpeed=.04,Squash=3,PressX=0,PressY=0},ListLens={Height=28,MaxStretch=10,StretchPerSpeed=.03,Squash=3,PressX=0,PressY=0}}
local e={LocalPlayer=aT.LocalPlayer,IsMobile=aG.TouchEnabled and not aG.KeyboardEnabled,ScreenGui=nil,Window=nil,KeybindFrame=nil,Toggled=false,Unloaded=false,Options={},Toggles={},Labels={},Buttons={},DependencyBoxes={},Signals={},UnloadSignals={},Icons={},Themes=aI,ThemeOrder=bN,Theme=b.DEFAULT_NAME,StartTheme=b.START,Language="en",FontFamily="Gotham",AccentGradient=nil,Registry={},ActivityLog={},ActivityListeners={},CornerRadius=14,DPIScale=1,NotifySide="Right",ShowCustomCursor=true,CursorStyles={"Default"},ForceCheckbox=false,ShowToggleFrameInKeybinds=true,ToggleKeybind=Enum.KeyCode.RightControl,Scheme={BackgroundImage=""}}
b.Scheme={BackgroundColor="PaneMid",MainColor="PaneTop",AccentColor="AccentDeep",FontColor="TextPrimary",RedColor="Danger",DarkColor="PaneBottom",OutlineColor=function()
return g.PaneTop:Lerp(g.AccentDeep,.35)end,DestructiveColor=function()
return g.Danger end,WhiteColor=function()
return an(1,1,1)end,Red="Danger",Dark="PaneBottom",Font=function()
return aw.Bold end}
b.Synced={}
local function a(i,j,k)
local l=Instance.new(i)
for m,n in pairs(j)do
l[m]=n end
if k then
l.Parent=k end
return l end
local function ac(i,j,k)
local l=cr:Create(i,j,k)
l:Play()
return l end
local function al(i,j)
return a("UICorner",{CornerRadius=ap(0,j)},i)end
local am={Bound={},Corners={}}
function am.Get(i,j)
return b.Current.set[i]or j end
function am.Bind(i,j)
am.Bound[i]=j
j(i)
return i end
function am.Corner(i,j,k,l)
local m=k..j
local n=am.Corners[m]
if not n then
n=function(o)
o.CornerRadius=ap(0,af(j*am.Get(k,l)/l+.5))end
am.Corners[m]=n end
return am.Bind(a("UICorner",{},i),n)end
local function cv(i)
i.Thickness=am.Get("Border",1)end
function am.Border(i,j)
local k=a("UIStroke",{ApplyStrokeMode=Enum.ApplyStrokeMode.Border,Transparency=j},i)
am.Bound[k]=cv
if am.Get("Border",1)~=1 then
cv(k)end
return k end
local a7={}
local function aN()
return am.Get("TextSize",100)/100 end
local function aR(i)
local j=i.TextSize
a7[i]=j
if aN()~=1 then
i.TextSize=j*aN()end
return i end
function am.Apply()
local i=aN()
for j,k in pairs(a7)do
if j.Parent==nil then
a7[j]=nil else
j.TextSize=k*i end end
for j,k in pairs(am.Bound)do
if j.Parent==nil then
am.Bound[j]=nil else
k(j)end end end
local ar
local function bf(i)
if typeof(i)=="function"then
return i()end
local j=g[i]
if j==nil and b.Scheme[i]then
return bf(b.Scheme[i])end
return j end
local function cw(i)
for j,k in ipairs(i)do
local l=e.Registry[k[1]]
k[3]=k[3]or l and l[k[2]]or k[1][k[2]]end
return function(j,k)
for l,m in ipairs(i)do
local n=m[3]
if typeof(n)~="number"then
n=bf(n)end
local o=1-(1-n)*j
if m[4]then
m[4]:Cancel()end
m[4]=k and ac(m[1],k,{[m[2]]=o})
if not k then
m[1][m[2]]=o end end end end
local bg={}
local aZ=nil
local bP={}
local bh={Members={}}
local b4={bh}
local function cT(i)
local j={hidden=i,stale=false,Members={}}
aj(b4,j)
return j end
local function bQ(i)
local j=bP[i]or bh
j.Members[i],bP[i],bg[i],e.Registry[i]=nil,nil,nil,nil end
setmetatable(e.Registry,{__newindex=function(i,j,k)
rawset(i,j,k)
bh.Members[j]=k end})
local b5,b6=0,false
local function cU()
local i=e.Registry
for j in pairs(i)do
if j.Parent==nil then
bQ(j)end end
for j in pairs(am.Bound)do
if j.Parent==nil then
am.Bound[j]=nil end end
for j in pairs(a7)do
if j.Parent==nil then
a7[j]=nil end end end
local function f(i,j)
local k=e.Registry[i]
local l=bg[i]
if not k then
k={}
rawset(e.Registry,i,k)
bP[i]=aZ
local m=aZ or bh
m.Members[i]=k
b5+=1
if b5>=1000 and not b6 then
b6=true
task.defer(function()
b6,b5=false,0
if not e.Unloaded then
cU()end end)end end
if not l then
l={}
bg[i]=l end
for m,n in pairs(j)do
local o=bf(n)
k[m]=n
l[m]=o
i[m]=o end
return i end
local function cx(i,j,k)
if not k and i.Parent==nil then
return bQ(i)end
local l=bg[i]
if not l then
l={}
bg[i]=l end
for m,n in pairs(j)do
local o=bf(n)
if o~=nil and(l[m]~=o or not(k or m=="Rotation"))then
l[m]=o
i[m]=o end end end
local function bi(i,j,k)
for l,m in ipairs(b4)do
if m.hidden or(j and m~=bh)then
m.stale=true else
for n,o in pairs(m.Members)do
if not(k and k[n])then
cx(n,o,i)end end end end end
local function cy(i)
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
if l and(i.ActiveTab~=j or ah(k.CanvasPosition.Y-m)>n/4)then
l=nil end
return l end end
local function cV(i)
if not i.stale then
return end
i.stale=false
for j,k in pairs(i.Members)do
cx(j,k,false)end end
local function aE()
local i={}
return function(j,k,l)
local m=i[j]
if not m then
m={}
i[j]=m elseif m[k]==l then
return end
m[k]=l
j[k]=l end end
local function a_()
local i=b.Painted.Accent
return i and i.Sequence or ColorSequence.new(g.AccentDeep,g.Accent)end
local function cz()
local i=b.Painted.Toggles
return i and i.Sequence or a_()end
local function cW()
local i=b.Painted.Sliders
return i and i.Sequence or a_()end
local b7=ColorSequence.new(an(1,1,1))
local function aU(i,j,k)
return{Color=function()
local l=b.Painted[i]
if l then
return l.Sequence end
return k and k()or b7 end,Rotation=function()
local l=b.Painted[i]
return l and l.Angle or j end}end
function e:Log(i)
aj(self.ActivityLog,1,{time=os.date"%H:%M:%S",title=tostring(i)})
while#self.ActivityLog>20 do
table.remove(self.ActivityLog)end
for j,k in ipairs(self.ActivityListeners)do
self:SafeCallback(k)end end
local function bj()
for i,j in pairs(b.Scheme)do
local k=bf(j)
e.Scheme[i],b.Synced[i]=k,k end end
bj()
local aV={Bold={FontFace=function()
return aw.Bold end},Medium={FontFace=function()
return aw.Medium end},Mono={FontFace=function()
return aw.Mono end}}
local aq
do
local i={BackgroundTransparency=1,TextSize=14,TextXAlignment=ao.Left,TextTruncate=Enum.TextTruncate.AtEnd}
function aq(j,k,l)
local m=Instance.new"TextLabel"
for n,o in pairs(i)do
if k[n]==nil then
m[n]=o end end
for n,o in pairs(k)do
if n~="FontFace"then
m[n]=o end end
local n=k.FontFace
f(m,aV[if n==bL then"Mono"elseif n==av then"Medium"else"Bold"])
if not l then
aR(m)end
m.Parent=j
return m end end
local function az(i,j,k)
local l=bK:GetTextSize(i,j,k,ab(4000,200)).X
return math.ceil(l*aN()*aw.Room)end
local function bR(i,j)
local k={}
for l,m in pairs(i)do
k[l]=m end
for l,m in pairs(j or{})do
k[l]=m end
return k end
local bs,bt
local function aW()
if bs then
return bs end
local i=e.ScreenGui
local j=i and i.Parent and i.AbsoluteSize
if j and j.X>0 then
bs=j
return j end
local k=bq.CurrentCamera
return k and k.ViewportSize or ab(1280,720)end
local function cA()
local i=e.ScreenGui
if not(i and i.Parent)then
return bp:GetGuiInset().Y end
bt=bt or ad(0,-i.AbsolutePosition.Y)
return bt end
local function bu()
local i=bq.CurrentCamera
return i and i.ViewportSize or ab(1280,720)end
local function cX(i)
if typeof(i)=="number"then
return"rbxassetid://"..i end
if typeof(i)=="string"then
if i:match"^%a+://"then
return i end
if tonumber(i)then
return"rbxassetid://"..i end
return e.Icons[i]end
return nil end
local function cY(i)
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
local bS
do
local i={LeftShift="LShift",RightShift="RShift",LeftControl="LCtrl",RightControl="RCtrl",LeftAlt="LAlt",RightAlt="RAlt",LeftSuper="LCmd",RightSuper="RCmd",Return="Enter",Backspace="Back",CapsLock="Caps",Escape="Esc",PageUp="PgUp",PageDown="PgDn",MB1="MB1",MB2="MB2",MB3="MB3",Zero="0",One="1",Two="2",Three="3",Four="4",Five="5",Six="6",Seven="7",Eight="8",Nine="9"}
function bS(j)
if not j or j==""or j=="None"then
return"None"end
return i[j]or j end end
local function aK(i)
return i.UserInputType==Enum.UserInputType.MouseButton1 or i.UserInputType==Enum.UserInputType.Touch end
local bT={}
local function aO(i,j,k)
local l=i.UserInputType==Enum.UserInputType.Touch
local m,n={os.clock()},{i.Position}
local o,p
local function q()
o:Disconnect()
p:Disconnect()
bT[q]=nil end
bT[q]=true
o=aG.InputChanged:Connect(function(r)
local s=r.UserInputType
if s~=Enum.UserInputType.MouseMovement and s~=Enum.UserInputType.Touch or l and r~=i then
return end
local t=#m
if t>=64 then
m,n,t=table.move(m,33,t,1,{}),table.move(n,33,t,1,{}),t-32 end
m[t+1],n[t+1]=os.clock(),r.Position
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
v=ab(x.X,x.Y)/w end
k(v,r==Enum.UserInputState.Cancel)end)end
local function bU(i,j,k,l,m)
m=m or 0
i.InputBegan:Connect(function(n)
if not aK(n)then
return end
local o,p=0,0
local function q(r)
local s,t=i.AbsolutePosition,i.AbsoluteSize
local u=m*t.Y/ad(1,i.Size.Y.Offset)
return ae((r.X-o-s.X-u)/ad(1,t.X-u*2),0,1),ae((r.Y-p-s.Y)/ad(1,t.Y),0,1)end
local r,s=q(n.Position)
local t,u=j(r,s)
if t==false then
return end
if t then
local v=i.AbsoluteSize
local w,x=(r-t)*v.X,u and(s-u)*v.Y or 0
if ah(w)<14 and ah(x)<14 then
o,p=w,x else
k(r,s)end end
aO(n,function(v)
k(q(v))end,l)end)end
local function cZ()
local i,j=pcall(function()
return aH"Stats".Network.ServerStatsItem["Data Ping"]:GetValue()end)
if i and typeof(j)=="number"and j>0 then
return j end
local k=aT.LocalPlayer
if k then
local l,m=pcall(k.GetNetworkPing,k)
if l and typeof(m)=="number"and m>0 then
return m*1000 end end
return nil end
local function bV(i)
local j={}
if a5:IsStudio()and not a5:IsRunning()then
aj(j,aH"StarterGui")else
if typeof(gethui)=="function"then
local k,l=pcall(gethui)
if k and typeof(l)=="Instance"then
aj(j,l)end end
aj(j,aH"CoreGui")
if aT.LocalPlayer then
aj(j,aT.LocalPlayer:WaitForChild"PlayerGui")end end
for k,l in ipairs(j)do
if pcall(function()
i.Parent=l end)and i.Parent==l then
return end end end
function e:GiveSignal(i)
aj(self.Signals,i)
return i end
function e:SafeCallback(i,...)
if typeof(i)~="function"then
return end
local j
task.spawn(function(...)
j=table.pack(pcall(i,...))
if j[1]then
return end
warn("[FishyUI] callback error: "..tostring(j[2]))
if e.NotifyOnError then
e:Notify{Title="Error",Description=tostring(j[2]),Type="Error"}end end,...)
if j and j[1]then
return table.unpack(j,2,j.n)end end
local ak={active={},pending={},stepping=false,connection=nil,frame=0}
function ak.Solve(i,j,k,l,m,n)
local o,p=math.sqrt(l),i-k
local q=math.exp(-o*m*n)
if m>=1 then
local r=j+o*p
return k+(p+r*n)*q,(j-o*r*n)*q end
local r,s=o*math.sqrt(1-m*m),o*m
local t,u=math.sin(r*n),math.cos(r*n)
local v=(j+s*p)/r
return k+(p*u+v*t)*q,(j*u-(s*v+r*p)*t)*q end
function ak.Wake(i)
if e.Unloaded then
return end
if ak.stepping then
ak.pending[i]=true else
ak.active[i]=true end
if ak.connection then
return end
ak.connection=a5.RenderStepped:Connect(function(j)
j=ai(j,.25)
local k=ai(j,1/20)
local l=ad(1,math.ceil(k*240))
local m=k/l
ak.frame+=1
ak.stepping=true
for n in pairs(ak.active)do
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
ak.active[n]=nil end end
ak.stepping=false
for n in pairs(ak.pending)do
ak.active[n]=true
ak.pending[n]=nil end
if next(ak.active)==nil then
ak.connection:Disconnect()
ak.connection=nil end end)end
function ak.Stop()
if ak.connection then
ak.connection:Disconnect()end
ak.connection=nil
table.clear(ak.active)
table.clear(ak.pending)end
local function bv(i,j,k,l,m)
m=m or.01
local n={value=k,velocity=0,target=k,Whole=true}
function n:Step(o)
self.value,self.velocity=ak.Solve(self.value,self.velocity,self.target,i,j,o)
if ah(self.target-self.value)<m and ah(self.velocity)<m*10 then
self.value,self.velocity=self.target,0
return false end
return true end
function n:Render()
l(self.value,self.velocity)end
function n:Set(o)
if o==self.target and self.value==o and self.velocity==0 then
return end
self.target=o
ak.Wake(self)end
function n:Snap(o)
self.value,self.target,self.velocity=o,o,0
l(o,0)end
l(k,0)
return n end
local function cB(i,j,k)
if typeof(k)=="number"then
i[j]=k else
f(i,{[j]=k})end end
local function bw(i,j,k,l)
local m=f(a("ImageLabel",{Name="GlassEdge",Size=ag(1,1),BackgroundTransparency=1,BorderSizePixel=0,Image=cu.GlassEdge,ScaleType=Enum.ScaleType.Slice,SliceCenter=Rect.new(50,50,78,78),SliceScale=ad(j,1)/aa.SliceBaseRadius,ZIndex=l or 1},i),{ImageColor3=function()
return b.Current.paint.Edge and an(1,1,1)or g.Rim end})
cB(m,"ImageTransparency",k)
f(a("UIGradient",{Rotation=104,Transparency=aM(0,0,.50,.30,1,.08)},m),{Color=cS})
return m end
local function bk(i,j,k,l)
local m=f(a("ImageLabel",{Name="Shadow",AnchorPoint=ab(.5,.5),Position=ag(.5,.5),Size=d(1,j*2,1,j*2),BackgroundTransparency=1,Image=cu.GlassGlow,ScaleType=Enum.ScaleType.Slice,SliceCenter=Rect.new(50,50,78,78),SliceScale=j/aa.GlowRingInset,ZIndex=l or 0},i),{ImageColor3="Shadow"})
cB(m,"ImageTransparency",k)
return m end
local function c_(i,j,k,l)
local m=f(a("Frame",{Name="Specular",AnchorPoint=ab(.5,0),Position=d(.5,0,0,1),Size=d(1,-j,0,1),BackgroundColor3=an(1,1,1),BorderSizePixel=0,ZIndex=l or 1},i),{BackgroundTransparency=function()
return 1-(1-k)*(1-g.Calm)end})
a("UIGradient",{Transparency=aM(0,1,.5,0,1,1)},m)
return m end
local function bx()
local i=g.PaneMid
return ae((i.R*.3+i.G*.6+i.B*.1-.35)/.3,0,1)end
local function a0(i)
local j,k=b.Painted.Popups,b.Painted.Window
if j then
return b.Sample(j.Stops,i)end
local l=if k and#k.Stops>1 then.3 else 1
local m=g.LensTint
local n=(1-bx())*(.2+.8*ae((ad(g.Rim.R,g.Rim.G,g.Rim.B)-.58)/.42,0,1))*(1-.7*g.Calm)
local o=an(m.R*.54,m.G*.56,m.B*(.76-.2*g.Calm))
local p,q=g.PaneMid:Lerp(g.PaneTop,l):Lerp(o,.42*n),g.PaneMid:Lerp(o,.3*n)
local r=g.PaneMid:Lerp(g.PaneBottom,l):Lerp(o,.2*n):Lerp(g.AccentDeep,.08)
if i<.5 then
return p:Lerp(q,i*2)end
return q:Lerp(r,i*2-1)end
local function bW()
return ColorSequence.new{ColorSequenceKeypoint.new(0,a0(0)),ColorSequenceKeypoint.new(.5,a0(.5)),ColorSequenceKeypoint.new(1,a0(1))}end
local function a8()
local i,j=a0(.5),g.Accent
for k=1,20 do
if b.Contrast(j,i)>=b.READABLE then
break end
j=j:Lerp(g.TextPrimary,.1)end
return j end
local function a9()
return ad(0,g.BorderTransparency-.12)end
local function b8(i,j,k,l)
i.BackgroundColor3=an(1,1,1)
i.BorderSizePixel=0
f(i,{BackgroundTransparency=l and"WindowClear"or"PaneTransparency"})
local m=al(i,j)
local n=f(a("UIGradient",{Rotation=115},i),l and aU("Window",115,b3)or aU("Popups",90,bW))
if l then
f(n,{Transparency=function()
return aM(0,.05*(1-g.Calm),1,.08*(1-g.Calm))end})end
local o=f(am.Border(i),{Color="Rim",Transparency="BorderTransparency"})
a("UIGradient",{Rotation=110,Transparency=aM(0,0,.45,.72,1,.4)},o)
local p=c_(i,j*4,.35,k-1)
local q=bw(i,j,"EdgeTransparency",k)
return{Corner=m,Border=o,Specular=p,Edge=q}end
local function c0()
return 1-g.CardFill end
local function c1()
return b.Current.paint.Borders and.4 or.68+g.BorderTransparency*.3 end
local function cC(i)
return function()
return b.Painted[i]and an(1,1,1)or g.Deep end end
local function b9()
return.5+.28*ad(bx(),g.Field.G)end
local function by()
return if b.Current.paint.Borders then g.Rim else g.Rim:Lerp(g.LensTint,ad(bx(),.85))end
local function bl(i,j,k)
local l=b8(i,j,k)
f(i,{BackgroundTransparency="PopupClear"})
return l end
local a1,aX,bm,aL=1,2,3,4
local function bz(i,j)
local k={t=-1}
k.Clip=a("Frame",{Name="Join",BackgroundTransparency=1,ClipsDescendants=true,Visible=false,ZIndex=j},i)
k.Ring=a("Frame",{BackgroundTransparency=1,AnchorPoint=ab(.5,.5)},k.Clip)
local function l(m,n)
local o=a("Frame",{BackgroundTransparency=1,Position=c(n,n),Size=d(1,-n*2,1,-n*2),ZIndex=m},k.Ring)
a("UICorner",{CornerRadius=ap(.5,0)},o)
return a("UIStroke",{},o)end
k.GlassStroke,k.RimStroke=l(1,0),l(2,1)
f(k.RimStroke,{Color="Rim",Transparency=a9})
f(k.GlassStroke,{Color=function()
return a0(ad(0,k.t))end})
function k.Place(m,n,o,p,q,r,s,t,u)
m(k.Clip,"Visible",p>=1)
if p<1 then
return end
local v=3
local w=if n<=aX then not o else o
local x,y,z,A
if n%2==1 then
x,y=w and q-p or s-v,n==a1 and r or t-p
z,A=w and 0 or p+v,n==a1 and p or 0
m(k.Clip,"Size",c(p+v,p))else
x,y=n==aL and q or s-p,w and r-p or t-v
z,A=n==aL and p or 0,w and 0 or p+v
m(k.Clip,"Size",c(p,p+v))end
m(k.Clip,"Position",c(x,y))
m(k.Ring,"Position",c(z,A))
m(k.Ring,"Size",c(p*2,p*2))
m(k.GlassStroke,"Thickness",math.ceil(p*.45)+v+2)
local B=af(ae((y+p/2)/ad(1,u),0,1)*20+.5)/20
if B~=k.t then
k.t=B
k.GlassStroke.Color=a0(B)end end
return k end
local function bX(i,j)
i.BorderSizePixel=0
f(i,{BackgroundColor3=cC"Cards",BackgroundTransparency=c0})
am.Corner(i,j,"CardCorner",12)
f(a("UIGradient",{},i),aU("Cards",90))
return f(am.Border(i),{Color="Rim",Transparency=c1})end
local function ba(i,j,k)
local function l()
return not k and b.Painted.Fields end
i.BorderSizePixel=0
f(i,{BackgroundColor3=function()
return l()and an(1,1,1)or g.Field end,BackgroundTransparency=function()
if l()then
return.12 end
return ai(g.FieldTransparency,.5+.4*ad(bx(),g.Field.G))end})
am.Corner(i,j,"ButtonCorner",9)
local m=a("UIGradient",{Transparency=aM(0,0,1,.35),Rotation=90},i)
if not k then
f(m,aU("Fields",90))end
return f(am.Border(i,.78),{Color=by})end
local function cD(i,j,k,l)
local m=e.Registry[i].BackgroundTransparency
local function n()
local o=m()
return k.Disabled and o+(1-o)*.5 or o end
f(i,{BackgroundTransparency=n})
return function()
l.TextTransparency=k.Disabled and.5 or 0
i.BackgroundTransparency,j.Transparency=n(),k.Disabled and.9 or.78 end end
local function ca(i,j,k,l)
local m=a("Frame",{Name="Fill",BackgroundColor3=an(1,1,1),BorderSizePixel=0,ZIndex=j},i)
f(a("UIGradient",{},m),{Color=k,Rotation=function()
local n=b.Painted[l]or b.Painted.Accent
return n and n.Angle or 0 end})
return m end
local function cb(i,j,k,l)
local m=f(a("Frame",{Name="Knob",AnchorPoint=ab(.5,.5),Size=c(j,j),BorderSizePixel=0,ZIndex=l},i),{BackgroundColor3=function()
return(b.Current.paint.Knobs or g.Knob.G>.5)and g.Knob or an(1,1,1)end})
if k then
al(m,k)end
f(a("UIStroke",{Transparency=.65},m),{Color=function()
return b.Current.paint.Knobs and b.Luminance(g.Knob)<.2 and an(1,1,1)or g.Ink end})
return m end
local function cc()
return b.Painted.Tabs and.25 or.62 end
local function bb(i,j,k,l,m)
local n=f(a("Frame",{Name="Lens",AnchorPoint=ab(.5,.5),Position=ag(.5,.5),Size=ag(1,1),BackgroundColor3=an(1,1,1),BorderSizePixel=0,ZIndex=k},i),{BackgroundTransparency=cc})
al(n,j)
f(a("UIGradient",{Transparency=NumberSequence.new(0,m and 0 or.63)},n),aU("Tabs",0,a_))
if l then
f(a("UIStroke",{ApplyStrokeMode=Enum.ApplyStrokeMode.Border,Transparency=.6},n),{Color="Accent"})end
return n end
local function bA(i,j,k,l,m)
local n=a("Frame",{Name="Tile",AnchorPoint=ab(.5,.5),Size=c(k,l),BackgroundColor3=an(1,1,1),BorderSizePixel=0,ZIndex=j},i)
al(n,m or 8)
f(a("UIGradient",{Rotation=45},n),{Color=a_})
return n end
local function c2(i,j)
local k=ad(i.AbsoluteSize.X,i.AbsoluteSize.Y)
local l=f(a("Frame",{Name="Pulse",AnchorPoint=ab(.5,.5),Position=ag(.5,.5),Size=c(0,0),BackgroundTransparency=.72,BorderSizePixel=0,ZIndex=j or 5},i),{BackgroundColor3="Accent"})
al(l,999)
ac(l,h.Move,{Size=c(k*1.3,k*1.3),BackgroundTransparency=1})
as(h.Move.Time,function()
l:Destroy()end)end
local function cd(i,j,k)
local l=a("TextButton",{Name=j,Text="",AutoButtonColor=false,BackgroundTransparency=1,AnchorPoint=ab(1,0),Position=d(1,k,0,13),Size=c(aa.HeaderButton,aa.HeaderButton),ZIndex=20},i)
local m
local function n(o)
if not m then
m=f(a("Frame",{Name="Plate",AnchorPoint=ab(.5,.5),Position=ag(.5,.5),Size=d(1,-6,0,24),BackgroundTransparency=1,BorderSizePixel=0,ZIndex=20},l),{BackgroundColor3="LensTint"})
al(m,7)end
ac(m,o and h.Hover or h.Leave,{BackgroundTransparency=o and.8 or 1})end
local o=a("UIScale",{Scale=1},l)
l.MouseEnter:Connect(function()
n(true)
ac(o,h.Enter,{Scale=1.08})
ar"Hover"end)
l.MouseLeave:Connect(function()
n(false)
ac(o,h.Leave,{Scale=1})end)
l.MouseButton1Down:Connect(function()
ac(o,h.Press,{Scale=.9})end)
l.MouseButton1Up:Connect(function()
ac(o,h.Enter,{Scale=1.08})end)
l.MouseButton1Click:Connect(function()
ar"Press"end)
return l end
local function c3(i,j)
local k=a("TextButton",{Name="Close",Text="",AutoButtonColor=false,BackgroundTransparency=1,AnchorPoint=ab(1,0),Position=d(1,-10,0,10),Size=c(18,18),ZIndex=30},i)
local l=f(a("Frame",{Size=ag(1,1),BackgroundTransparency=.9,BorderSizePixel=0,ZIndex=30},k),{BackgroundColor3="LensTint"})
al(l,6)
local m=f(a("Frame",{AnchorPoint=ab(.5,.5),Position=ag(.5,.5),Size=c(9,2),BorderSizePixel=0,ZIndex=31},k),{BackgroundColor3="TextSecondary"})
al(m,1)
k.MouseEnter:Connect(function()
ac(l,h.Hover,{BackgroundTransparency=.76})
ac(m,h.Hover,{Size=c(11,2),BackgroundColor3=g.TextPrimary})
ar"Hover"end)
k.MouseLeave:Connect(function()
ac(l,h.Leave,{BackgroundTransparency=.9})
ac(m,h.Leave,{Size=c(9,2),BackgroundColor3=g.TextSecondary})end)
k.MouseButton1Click:Connect(function()
j:ClosePopup()end)
return k end
local function bn(i,j,k,l)
local m=k.Axis~="X"
local n,o=m and i.Position.X or i.Position.Y,m and i.Size.X or i.Size.Y
local p={Whole=true,value=0,velocity=0,target=0,targetFn=nil,length=k.Height or k.Width,press=0,pressVelocity=0,pressTarget=0,holdUntil=0}
local function q()
if p.targetFn then
return p.targetFn()end
return p.target end
local r=aE()
local function s()
local t=ah(p.velocity)
local u=ai(k.MaxStretch,t*k.StretchPerSpeed)
local v=p.value-u*(p.velocity>=0 and.65 or.35)
local w=(u/k.MaxStretch)*k.Squash
local x=ad(0,p.press)
if m then
r(i,"Position",d(n.Scale,n.Offset,0,v))
r(i,"Size",d(o.Scale,o.Offset,0,p.length+u))
r(j,"Size",d(1,-(w+x*k.PressX)*2,1,-x*k.PressY*2))else
r(i,"Position",d(0,v,n.Scale,n.Offset))
r(i,"Size",d(0,p.length+u,o.Scale,o.Offset))
r(j,"Size",d(1,-x*k.PressX*2,1,-(w+x*k.PressY)*2))end
if l then
local y=ai(1,t/700)
l.ImageTransparency=k.FlareRest-(k.FlareRest-k.FlarePeak)*y end end
local t,u=-1,0
function p:Step(v)
if t~=ak.frame then
t,u=ak.frame,q()end
local w=u
self.value,self.velocity=ak.Solve(self.value,self.velocity,w,at.Move,at.Give,v)
self.press,self.pressVelocity=ak.Solve(self.press,self.pressVelocity,self.pressTarget,at.Quick,at.Give,v)
if os.clock()>=self.holdUntil and ah(w-self.value)<.05 and ah(self.velocity)<.5 and ah(self.pressTarget-self.press)<.002 and ah(self.pressVelocity)<.02 then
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
ak.Wake(self)end
function p:Wake(v)
if v then
self.holdUntil=ad(self.holdUntil,os.clock()+v)end
ak.Wake(self)end
function p:Snap()
self.value,self.velocity=q(),0
s()end
function p:SetPressed(v)
self.pressTarget=v and 1 or 0
ak.Wake(self)end
return p end
local ax={New={},Lists={}}
function ax.Clip(i,j)
local k=ax.Lists[i]
local l=i.AbsolutePosition.Y
local m=l+i.AbsoluteWindowSize.Y
for n=#k,1,-1 do
local o=k[n]
if not o.Parent then
table.remove(k,n)else
local p=o.AbsoluteSize
local q,r=o.AbsolutePosition.Y+p.Y/2,ad(p.X,p.Y)/2
local s=q-r>=l-.5 and q+r<=m+.5
if o.Visible~=s then
j[o]=s end end end end
function ax.Look(i)
local j={}
for k in pairs(i)do
if ax.Lists[k]then
ax.Clip(k,j)end end
for k,l in pairs(j)do
k.Visible=l end end
function ax.Sort()
ax.Due=false
local i,j={},{}
for k,l in ipairs(ax.New)do
local m=l:FindFirstAncestorWhichIsA"ScrollingFrame"
if m then
local n=ax.Lists[m]
if not n then
n={}
ax.Lists[m]=n
local function o()
if#ax.New>0 then
ax.Sort()end
ax.Look{[m]=true}end
for p,q in ipairs{"CanvasPosition","AbsoluteSize","AbsoluteCanvasSize"}do
m:GetPropertyChangedSignal(q):Connect(o)end
m.Destroying:Connect(function()
ax.Lists[m]=nil end)end
aj(n,l)
i[m]=true elseif l.Parent and not l:FindFirstAncestorWhichIsA"ScreenGui"then
aj(j,l)end end
ax.New=j
ax.Look(i)end
function ax.Add(i)
aj(ax.New,i)
if ax.Due then
return end
ax.Due=true
as(0,ax.Sort)end
local function cE(i,j)
local k=a("Frame",{Name="Chevron",AnchorPoint=ab(.5,.5),BackgroundTransparency=1,Size=c(10,10),ZIndex=j},i)
local l={}
for m,n in ipairs{45,-45}do
l[m]=a("Frame",{AnchorPoint=ab(.5,.5),Position=d(.5,0,.5,m==1 and-2 or 2),Size=c(6,1.5),Rotation=n,BorderSizePixel=0,ZIndex=j},k)
ax.Add(l[m])end
return k,l end
local function c4(i,j)
local k=a("Frame",{Name="Check",AnchorPoint=ab(.5,.5),Position=ag(.5,.5),BackgroundTransparency=1,Size=c(12,12),ZIndex=j},i)
local l=f(a("Frame",{AnchorPoint=ab(.5,.5),Position=c(2.9,7.3),Size=c(0,2),Rotation=45,BorderSizePixel=0,ZIndex=j},k),{BackgroundColor3=aD})
local m=f(a("Frame",{AnchorPoint=ab(.5,.5),Position=c(7.3,5.6),Size=c(0,2),Rotation=-50,BorderSizePixel=0,ZIndex=j},k),{BackgroundColor3=aD})
al(l,1)
al(m,1)
ax.Add(l)
ax.Add(m)
local n=0
local function o(p,q)
n+=1
local r=n
if q then
l.Size=c(p and 4.5 or 0,2)
m.Size=c(p and 9 or 0,2)
return end
if p then
ac(l,h.Press,{Size=c(4.5,2)})
as(.08,function()
if r==n then
ac(m,h.Exit,{Size=c(9,2)})end end)else
ac(m,h.Exit,{Size=c(0,2)})
ac(l,h.Exit,{Size=c(0,2)})end end
return k,o end
local au={SessionStart=os.clock(),Fps=0,Ping=nil,Region="--",Listeners={},Running=false}
function au.Strength(i)
if not i or i<=0 then
return 0 end
if i<=aa.PingGood then
return 3 end
if i<=aa.PingFair then
return 2 end
return 1 end
function au.StrengthColor(i)
if i>=3 then
return g.Accent end
if i==2 then
return g.Warning end
return g.Danger end
function au.Clock(i)
i=ad(0,af(i))
return string.format("%02d:%02d:%02d",af(i/3600),af(i%3600/60),i%60)end
function au.OnTick(i)
aj(au.Listeners,i)end
function au.Tell()
for i,j in ipairs(au.Listeners)do
e:SafeCallback(j)end end
function au.Start()
if au.Running then
return end
au.Running=true
task.spawn(function()
local i=aT.LocalPlayer
if not i then
return end
local j,k=pcall(function()
return aH"LocalizationService":GetCountryRegionForPlayerAsync(i)end)
if j and typeof(k)=="string"and k~=""then
au.Region=k end end)
local function i()
au.Ping=cZ()
au.Tell()end
local function j()
if e.Unloaded then
return end
i()
au.Timer=as(1,j)end
task.defer(j)end
local ce,a2={},nil
function au.CountFrames(i,j)
ce[i]=j or nil
if next(ce)==nil then
if a2 then
a2:Disconnect()end
a2=nil elseif not a2 then
local k,l,m=0,0,.25
a2=a5.Heartbeat:Connect(function(n)
k+=1
l+=n
if l<m then
return end
au.Fps=af(k/l+.5)
k,l=0,0
if m<1 then
m=1
au.Tell()end end)end end
function au.Stop()
table.clear(ce)
if a2 then
a2:Disconnect()end
a2=nil
if au.Timer then
task.cancel(au.Timer)end
au.Timer=nil end
local bB=aJ.."/setup.json"
local ay={TabOrder={},Folds={},FontFamily="Gotham",Pill=""}
local function bc()
if typeof(writefile)~="function"then
return end
pcall(function()
if typeof(isfolder)=="function"and typeof(makefolder)=="function"and not isfolder(aJ)then
makefolder(aJ)end
writefile(bB,bJ:JSONEncode(ay))end)end
local function c5()
if typeof(readfile)~="function"or typeof(isfile)~="function"then
return end
pcall(function()
if not isfile(bB)then
return end
local i=bJ:JSONDecode(readfile(bB))
if typeof(i)~="table"then
return end
for j,k in pairs(i)do
if typeof(k)==typeof(ay[j])then
ay[j]=k end end end)end
local function c6()
ay.FontFamily,ay.Pill,ay.SoundEnabled,ay.SoundVolume,ay.TabOrder,ay.Folds="Gotham","",true,.6,{},{}
if typeof(delfile)=="function"and typeof(isfile)=="function"then
pcall(function()
if isfile(bB)then
delfile(bB)end
if isfile(bM)then
delfile(bM)end end)else
bc()end end
function e:SetLanguage()
return true end
function e:T(i)
return i=="factory_reset"and"Factory Reset"or i end
local bC={{Name="Gotham",Font=Enum.Font.Gotham,Weights={400,500,700,900}},{Name="Builder",Font=Enum.Font.BuilderSans},{Name="Roboto",Font=Enum.Font.Roboto},{Name="Nunito",Font=Enum.Font.Nunito,Label=11},{Name="Ubuntu",Font=Enum.Font.Ubuntu},{Name="Source",Font=Enum.Font.SourceSans,Label=12},{Name="Titillium",Font=Enum.Font.TitilliumWeb,Label=12},{Name="Josefin",Font=Enum.Font.JosefinSans,Label=11},{Name="Oswald",Font=Enum.Font.Oswald,Label=12},{Name="Merriweather",Font=Enum.Font.Merriweather,Room=1.08},{Name="Fredoka",Font=Enum.Font.FredokaOne,Weights={400}},{Name="Mono",Font=Enum.Font.RobotoMono,Room=1.12}}
for i,j in ipairs(bC)do
j.Family=Font.fromEnum(j.Font).Family
j.Weights=j.Weights or{400,700}
b.Fonts[j.Name]=j end
local cf={[100]="Thin",[200]="ExtraLight",[300]="Light",[400]="Regular",[500]="Medium",[600]="SemiBold",[700]="Bold",[800]="ExtraBold",[900]="Heavy"}
local function bD(i,j)
return Font.new(i.Family,Enum.FontWeight[cf[ae(af(j/100+.5),1,9)*100]])end
local function c7(i)
if i.Learned then
return true end
local j,k=pcall(function()
return bK:GetFamilyInfoAsync(i.Family)end)
if not j or typeof(k)~="table"or typeof(k.Faces)~="table"then
return false end
local l,m={},{}
for n,o in pairs(k.Faces)do
local p=typeof(o.Weight)=="EnumItem"and o.Weight.Value or tonumber(o.Weight)
if p and cf[p]and not l[p]then
l[p]=true
aj(m,p)end end
if#m==0 then
return false end
table.sort(m)
i.Weights,i.Learned=m,true
return true end
local function bY()
local i=b.Current
local j=b.Fonts[i.font or ay.FontFamily]or bC[1]
local k=i.set.Weight or 500
local l=ai(900,k+200)
local m=j.Name..k
e.FontFamily=j.Name
if aw.Id==m then
return false end
aw.Id=m
aw.Bold,aw.Medium=bD(j,l),bD(j,k)
aw.Mono=if j.Name=="Mono"then aw.Bold else bL
aw.Room=(j.Room or 1)*(1+ad(0,l-700)/200*.08)
e.Scheme.Font,b.Synced.Font=aw.Bold,aw.Bold
return true end
function e:SetFontFamily(i)
local j=b.Current
if j.font and not self:_mayRestyle()then
return true end
ay.FontFamily=(b.Fonts[i]or bC[1]).Name
bc()
if j.font then
j.font=nil
b.Save()end
if bY()then
am.Apply()end
bi()
return true end
do
local i,j,k=12,124,15
function h.Pour(l,m,n,o,p,q)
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
local E=ae(C/2,ai(C,i),j)
local F=l:ToLocal(aG:GetMouseLocation()).X
if F<x.X or F>y.X then
F=(x.X+y.X)/2 end
local G=E/2+ai(k*.8,(C-E)/2)
F=ae(F,x.X+G,ad(x.X+G,y.X-G))
local H=a("Frame",{Name="Pour",BackgroundTransparency=1,Size=ag(1,1)})
local I=a("Frame",{Name="Cut",BackgroundTransparency=1,ClipsDescendants=z,ZIndex=2,Position=z and c(-4000,t and A-4000 or A)or nil,Size=c(9000,4000)},H)
local J,K=z and 4000 or 0,if not z then 0 elseif t then 4000-A else-A
local L=a("Frame",{Name="Inner",BackgroundTransparency=1,Size=c(o,p),ZIndex=2})
for M,N in ipairs(m:GetChildren())do
if N:IsA"GuiObject"and N.Name~="Specular"and N.Name~="GlassEdge"then
N.Parent=L end end
L.Parent=m
a("TextButton",{Name="Catcher",Text="",AutoButtonColor=false,BackgroundTransparency=1,Size=ag(1,1),ZIndex=0},m)
a("Folder",{Name="PopupCatcher"},H)
m.AnchorPoint,m.ZIndex,m.ClipsDescendants=Vector2.zero,2,true
m.Parent=I
local M=bk(I,20,"ShadowTransparency",0)
M.AnchorPoint=Vector2.zero
local N=z and{bz(I,3),bz(I,3)}or{}
local O=aE()
local P,Q=t and 2 or 4,t and 4 or 2
local R={F-E/2,A,F+E/2,A}
local S,T={0,0,0,0},{R[1],A,R[3],A}
local U=true
local V={Shell=H}
function V:Step(W)
local X=(R[P]-A)/(w[P]-A)
T[P],T[Q]=U and w[P]or A,U and X>.86 and w[Q]or A
local Y=ae(if not U then X*1.1-.25 elseif D then X*1.1 else X*1.25-.12,0,1)
if U then
Y=D and Y^.6 or Y*Y*(3-2*Y)end
T[1]=F-E/2+(w[1]-F+E/2)*Y
T[3]=F+E/2+(w[3]-F-E/2)*Y
local Z=false
for _=1,4 do
local aA=T[_]-R[_]
if ah(aA)>.12 or ah(S[_])>3 then
R[_],S[_]=ak.Solve(R[_],S[_],T[_],U and _%2==0 and at.Move or at.Quick,1,W)
Z=true else
R[_],S[_]=T[_],0 end end
return Z and(U or ah(R[P]-A)>3)end
function V:Render()
local W,X=af(R[1]+.5),af(R[2]+.5)
local Y,Z=ad(W+2,af(R[3]+.5)),ad(X+1,af(R[4]+.5))
local _,aA=Y-W,Z-X
local aB=ah((t and Z or X)-A)
local aC=U and ai(28,_*.34)*ae(1.3-2*aA/p,0,1)or 0
local aF=af(ai(ad(s,aC),_/2,ad(aA,4))+.5)
local aP=z and af(aF*ae(1-aB/6,0,1)+.5)or 0
local aQ=t and X or X-aP
O(m,"Position",c(W+J,aQ+K))
O(m,"Size",c(_,aA+aP))
O(r,"CornerRadius",ap(0,aF))
local aS=af(ae(1-ah(R[P]-A)/p,0,1)*18+.5)
O(L,"Position",c(0,w[2]-aQ-B*aS))
O(L,"Size",c(q and o or _,p))
O(L,"Visible",aA>26)
O(M,"Position",c(W-20+J,aQ-20+K))
O(M,"Size",c(_+40,aA+aP+40))
for aY,a3 in ipairs(N)do
local a4=if aY==2 then y.X-Y else W-x.X
local bd=af(ae(ai(a4,aA*.5,k*(1-aB/4)),0,k)+.5)
a3.Place(O,t and bm or a1,(aY==2)~=t,bd,W+J,X+K,Y+J,Z+K,t and 4000 or aA+aP)end
if not U and not V.gone and ah(R[P]-A)<=3 then
V.gone=true
task.defer(function()
H:Destroy()
if e.Unloaded or not n.Parent or n:FindFirstChildOfClass"UIScale"then
return end
local aY=a("UIScale",{Scale=1.025},n)
ac(aY,h.Move,{Scale=1})
as(h.Move.Time,function()
aY:Destroy()end)end)end end
function V.Close()
U,m.Interactable=false,false
ak.Wake(V)end
V:Render()
ak.Wake(V)
return V end end
local bd,bE,bF,cF,cG,cH,aA,cg
do
local i="iVBORw0KGgoAAAANSUhEUgAABAAAAAEYBAMAAAAwjpnhAAAAG1BMVEX///////////////////////////////////8HBRbfAAAACXRSTlMAKFB9r+taqv8mVsscAAAcaUlEQVR42u1dPXPcRrY9AKmmI7vJQHa0DzMBxdA/wT/B8UbQBEOFJAPtWAHXYiDPMpCYPWqCITbZ2OvV5rIk59RXFTnBEPrYKlvBqCnZr5awDbygu9EXPRiSkvbVC3BPlaTRDNBfuH37nntvNwBGoxEEEsXbz/H7PoD5L/DbvQh5CiCQKI693x6YP3fNzaG51n5+HiF/acp4Zu59KFH88iV+vfMFfrv/OX5/RO4JJIo35NonpGz7+1tzz8sv8NsPX+LXb73flfl84Uv8+h1puzL//vIlfv27+f+8KeM7rw1N7n/Ic6DZYAFgAWCwADBYABgMBoPROD9AaDgm5biWAysAc4YHX/gSv/7jc/z+2PDSZ4bDWj45T+6134cR8n8Z7urz1GPz502E/IXhwPcNbz4m/DbwOOy3hHc/83iw/xvl8bb9T0g7Kcduav/ZBmAjkMECwGABYLAAMBgMBqNZfgDLH20s/LkXr6Yc9M4X+O17wmGPSRzbj5Nbnmzj2P809dgybfz8GanD5+AWlovD49m0jSBlpuTeecOv92mnSRv+1fD+sw3ARiCDBYDBAsBgAWAwGAxGs/wAln9Sf8D3hIsGJGa973HcZybv3HLcOZL37ue873u89iHh0Y89nqu8+9+QmL3ltD7/fenl9Nsyfib9+47EyZVpx5OG959tADYCGSwADBYABgsAg8FgMJrlB5gzPPQxyXn3Y+J2f/sPJrf8occzHxgO+oJwWspT52ti5ZRn+zw59PgsCMd+WbOHXnl10DJsLH3uc/z+lPD1fVJ3k/vPNgAbgQwWAAYLAIMFgMFgMBjN8gP4nPGxt0fd/mb3lz8l+e3HHk99bH6/4+W4/0zy6v14NuWxDzwui5oyvvX4scUFUi/No/c/0/bVceam9Z9tADYCGSwADBYABgsAg8FgMJrlB6Dn5f3Ly2/3c8gpz/X3nM8TDkrPvafxaHpGneXYNu/9ufkzK6ZOc9x9/k7rp5z8kbf//h7pI+XYTe4/2wBsBDJYABgsAAwWAAaDwWA0yw8wR/a9v/Ti1cfeeXr0vPwXJG7+xsulpzFoe6/dQ1+X8055bN25dqFXdt1+evrbQ+8sP//cvbCmrU3tP9sAbAQyWAAYLAAMFgAGg8FgNMsPQPPev4U7T+4F2QdPuaOfv055aUjO05vzeHJaw3mDmt9D8s69Z179LwjP9cu84J3JX/fePxvHf1Lzjr+m9p9tADYCGSwADBYABgsAg8FgMJrlBwi899/d9+LNlOs+IWfl7cOdcffkjHPyAu899995HHauJsf+Xg0Pfu7ltVfWMu9sv5+9c//pOXkXPL7c5P6zDcBGIIMFgMECwGABYDAYDEYz/QAK1fPzH3k81L5Pz+5RD2fw1JeGK//dy5m3efVPyD76hzX1Uj4czHh3H83lT0n7fiDv/rvr8XyF6vn+d0kdTe4/2wBsBDJYABgsAAwWAAaDwWA00w9wbN6P9y3c2fiPPa76xvDZO4TrWh7s55/freGyPxMO/Ii88/4ZaQPlqXM19aek3J+99/GlpC1PvDZa3v625rz+JvefbQA2AhksAAwWAAYLAIPBYDCa5wewPPMXkvNuuWpKeOYzwlN/IPnt/jv0Qo/bnhbLDma8n2+fNtKLy9+r2U8P0uYX5t/nXswepIy7mM4FaGL/2QZgI5DBAsBgAWCwADAYDAajmX4Aeg6ePUvugbfH3HJImvdel3d+l3DN0NsLb/mqPevumVe+5cnzpO7jGk79xIu5/+zlxd/zyg69WP63mH4nQBP7zzYAG4EMFgAGCwCDBYDBYDAYzfMDHHt72Z97+ef0d8slvyc8lvLZN+S8e1qG5bk23v2IxMPf1Jyb99iLx9PzDPdpBwgHp1z6qRdXD0m/7Dl5c9479prYf7YB2AhksAAwWAAYLAAMBoPBaJYfYK7mXfUvyBn4Kfk+RTWP/WXNeXtvzPf3yRn7d+Fy5S3nnSO5689r4uKUu77w9rTPezF3W/9bL/d+znvHXh2Xbnr/2QZgI5DBAsBgAWCwADAYDAajWX6AeRLbfl6TG3/f46D0jLv7hE9SjnqPxMSfeWfi75tr7B77O2SvuiJ1759SluXvT2e8Q8/W9fSUvfa0H03uP9sAbAQyWAAYLAAMFgAGg8FgNMsPQOPbL0gu+hyJZdPceMsv75D98288jhp4OfbPZuzDv1cT6647J4+CnqEPTMfE7Zn792e8/4/eQ7l1U/vPNgAbgQwWAAYLAIMFgMFgMBjN9ANQf4DNRX9qzsSn587TveePavLZQ8KjHxpO+v2MfHcbU39Yc/884bL++/vou/UsN35E8vRnvffvrfnuqXc+QJP7zzYAG4EMFgAGCwCDBYDBYDAYzfIDhF5M+njGO/AoB73v5dQfe7FwhWqcuu7d9ve9vezweLJ/Jj688uGV7b9b7wGJ1ytU3w0wT/jydw3vP9sAbAQyWAAYLAAMFgAGg8FgNMsPMF/DFe25+HXn2lNO/EvN/vSAvNvu6Zf49Z/kHXsK1f3pj8mf/RqOO0fi17QM+m69u6Revw4aU98nnN5/D2CT+882ABuBDBYABgsAgwWAwWAwGM3yA9iY+EvCh/3c+G9RjTtTruzz4NDLofc5qOWnD8hZeX83OesPPa5N75/3zu+/QM7YA6oxd8uL35L2+7F+G5f/oeH9ZxuAjUAGCwCDBYDBAsBgMBiMZvkBaGz5ey8f/iV5Px09D+9nw0lfkn/ve/ntc+S9efe8OLqC28P+xDsvP6w51y6oybu3mK/JnZ/33tt3z+PIdA//44b3n20ANgIZLAAMFgAGCwCDwWAwmuUH8PeX07ixf+68ve4t2eP+qGZ/vS2H5tfvexX78fjU47mhudeey3+ftIGeaQDC048Jx/7OO/+f5sS/8c7sb3L/2QZgI5DBAsBgAWCwADAYDAajWX6AeZKbrmoumPPOxT/28uK/q4l1W25613y+QPLn6f75fUzH4cu1ycu7rzvDz7ZvH9Xz9uYIP39EOLbv87C59U3uP9sAbAQyWAAYLAAMFgAGg8FgNMsPQHPj7bvujsk75uj+9pc1e9R9nmpz52ks3M+N9/nwI3JP6nHhlyQeTtuS1nDfhzUc+SmJx8/XtKPp/WcbgI1ABgsAgwWAwQLAYDAYjGb5Aea98+oUqjny9kz8CyT2TfPm7xLOmqKaGz9Hzqmb987he0HevXffe5ceCFd+a77zz8Xz4+j+2fl++22M/DnJk39Zc15f0/rPNgAbgQwWAAYLAIMFgMFgMBjN8gNcIDzXf7+dz0EfGK5p95q/Je+1u+PxUPruPHqvhT0nz49xBzNy5FOPH6ua32hM/rlp4y81+/ODGp7e1P6zDcBGIIMFgMECwGABYDAYDEaz/AD+u+hDbz+5fX/eY+8sPHpm/g/eu/Us6Jn5dz0eSnly3Tl6ATmnz56n9w+St3/s5fY/IvnuIcmz98/8V4QHz5MYfFP7zzYAG4EMFgAGCwCDBYDBYDAYzfIDXPgSv/7T5Lw/J3nvinDhl2R/+kMvt93msz8ke+OVx4ln7aNPCYdNPQ6sUN3/Tjn5vse1KY+ndRyTmD59D6CfD9Dk/rMNwEYggwWAwQLAYAFgMBgMBoPBYDQEQfmpmyXvXYr449S94vInr85V4AfUO6OOuhKrl4rYfKBX6ttEPPBKw+Bc3QC8C/WgTA3N9NfdwTnHVNdT7Z2I8QEPjgjAwnUcvG9Bqy3/XrEhARSHyXvce+7HP6OOup4sXAfw4469c6v8wV3ZkzhIILaQX6s2D+dpoNiauu7KH66VfxP0cZBUv+7n12oLrKlWbMia9tXdf17M25LXgZU4Oe0JifXF8svJNh3dln+vfjYILlVLXG1VbwSAFnCp0u2yN39aPHXkZ9QBrAPSv/Y6AHxmr+y4X5bLTkjgErABhGs71fGdMTBnU+zu4idplHtNmWqdqL15g7SNfCuB0LXGjEH4zeF7KwHrB+jIIq2rEVdatiUd9/yxtFYZ3SLFSuy1Uz8d7/lj6arf+yINYtqc8IapeBGITmn5hkShCuXVASzIAhe9azvA5MiNaFSMDZwf5DImKlgTspiQu0ULxeQI1c4BotuNvRqy8Xg8rj6FIdqLYRujqQGXQFcGXaeEg5phl4WyI0G/xaTSL4licqQQLH+oI0hEOBwijKfnmXsGladBBmkDxeFuRQIWJCYKqjhCQAWlBQBLsbcEHQ69KaFbIaLTG74gMflKFf1qHQDWcZhOd+Jg+/am7Z/AycAgRXlzvn0TFzs43E4DIjjF4fbtXnVqiNWtdnul69UxGAy8pTxLASD35mZcKAHRlkE7ni0A3V6Ew5sIb3Sn+rEDJOT/k6+2b/fHmJaVdxSADvIkq1MBHUx6qRm2/M846Gm4QRIbsjhMMFTk5nVMdmSugpMjfEqLKg42lVdHgCSrTFg72h3kvcqo976pTLt1s5rcrtQBLMg8iaY6+WMCZH82MtxB6maprTvKkKVhlCdIXN8ibWHspnRqdFoA0D51yIX+dbypJy5teOFfGwOegum1JSZJliL0a5kkHeRkmdBjMNh0c1f0+gbfxOcXABEVI2CoplWAzN2iPXJtd4O0IXGYANlNJ4ULMt8OMRpC3k7J9JTFYZLdVETcV7vdtRxQQXe1SzRnGAMiqujO7lZLBu2KkrENq9QBrGMkkFU7sYYddGOcYMF0VnQN4nLklAD2gFdAXLjBMWvrkIjtlQjFeKz8SSdWr5LBCwMAyAdZGgCIKipOBcjGqqALhqcCpTaydsdAuFaZjdsiwsiSGKHHQMRwc1dslWUFK/G5BWADPyVAdguXpgQgO/3+K9JYatlmOSTrGCHWM3vopqeQRQJkyq34V1rttgSggnbLiHqBWHcmRJ4462i1rf91XVp38jGkKmBB5gmQ+lIM0V4GrN4K2iXc4AcxCkBByFIAYqu/MxVQtXs4GPTH1QVzdau1tOLsmyKIgSirsfJ0dQNVlAuGbyYixuuxntnjo4p2jHI9LhvGKNNj0FkBdm0DO7Sg5fMKwKrMdwDgJA1u+DZa6jpSp+oiTOwgWT0kZJ4gyoE0QOYsvACvAGDPiXsEACNg6FZ+YNmoAIycqhYtFOODzbEzNIR0a2tGrch1jKYCXAKZXmYTxJgR/1qVwUp/C1jpb8nwqlsWIHrfxIAT2w4m2wmAQWXB1GzBt3A/6vejAAAUnVFJMNU6z2jN/2KkY3C7KsoZYozQkXqwojwRV2NEcA0UUWFX6d5mjUKvFwDRstOJ2oHdbtlC0/6LlwFoxYkaQpgd6Wcb4BUEMiAJYvK8A11MUX4hkI9fjxMgG7+emI6eINQqIJ8kIkLibLFBkg2G5aAbaRqOPJlakHmCGD4pUjhRZPkdE+h7tYFacpzYSf+GDC6RKkRklx5qGCy0tDVekqMCy7iiP96ozEoBFIhtyzVSdU7HBxRknljzWOAVwiUJhQQY6ukUwBHC7NYUHZ7hB+iUpmqWRstOpvsHibbyTQOXlgDRrtgxIQiv39syhEoBSPVllJLppYLYfyNT7cCtXWm0jOFWGCfbKM0da4shG25ITYJ1HcYHRurQK0PuO7sUoD52wjeo+GWqDlGip0MkWJBAsLZTim2HLD1by67a/BqAK5FdjDIlu+Y5hatRhQmkUy5IqE/OabIrKBl/hCLQzVOIITHJAWTqY2NTu6tPziMAIYCIrqdGrBda0B6alS2jbbN0tiFrFZTUxl5iL5N09Zx2QiawKtbei6FVAaRZHfyU6Ouym0YFlHVUV2htAUTZezhENbnJe71er2cHrgAu42ATF5GpchkmS0/oXA/XAGBXlfaoQhuTXq/XO0JLaysyerL6BBIE52ymRILlCEeGUCZIkGKwbUxLAHEOLJSKSYlzCYAol3GnxnEZr8cwFoF5DrvjI+PwGJ3eykL3Ss8kIgBx1SIqEMOqWK1utZgZK0BYvSSifMdelxm9KwvPriYKQOB/qqtUOeJBuRhrO1qcvkbGAGSeaEteGLU7ciXsWfp2GT/pD7dKXbSbQq8VtxUK51nsbiABLnYrjgFX0NnIESL/aznO/9ZcQsSEl11etlGD8ywtoa/Gy1H7y2ATQQcoSn/sYM84PM7wO2bmWWdKEK9FYS0ERdZJo2KJ9epUQDGyTRy566zXqDLJk4oCAJbajjGKXgwnACWhWnZ/z0ahWRCx2kJaQmF9Y9I+4hMn7kPbxB0cOl9GW+bI0rBNfRoFcB5drbVklgIjrTtlVq5mnRUznajF0I7Po1nCejVuzeuoOPjqHd3M2mbMq/PcrdSXSwHI0jC2KlZEzgwxKiCzFcdISlVsLGZRFW5bh7YAMkqtxYaUmVU7xDoM/Efd7/f7/Sjs9/v9vi09oKtvlRiKyAg4ACFPrPdnhxCSVGvjgjBFaVkP8WlEM5fU6ZEVwO7RQRLn3hhEdpAl0IveyS04XyqnqnGUfB0nGG5hKsrQ9S2YmoZ2YVzdQdcNYqY+iRPjDbBWlITME6T/5dYZaBPQGaOGJ5fXpVGc6DoGZYuCKjfcjIGli6W3XEFJYPhHICrqbL0aq8YNrfpYe4akx9k7GJXGW2CWr06AvDqXL/+BFN0C8Pp1AmSbnQhYsW1/ZXlgF6dHnjvIANyGKFshjJZR0jhNZC5MuChOxsmVdwgGrbbbbep3zLEMZGqKUIl2u92+dLo9tdRuy6Dd1n+3yiFRwaVYbJDVO4O0KjYEsa2cL8CyHaKK98o64rJFpo7QSFE2GAyU854n2MEasgQLOHGezBgQzsuVVTSKmeZJAKgwFlHhHGJZyQYTU0ppeouoqCjQqflbTA40wc92N8cKsWm7MgK32i77NMvnYgTNWJUKW+aJTSZ2EmRZChQJxCUMkLzDEhB4Ki/TXoR81tr4HhgiWNmSGJ19nbYCxLsGOOKchEky061JAuT4LAbEdechzLFciQlA5Y4FpGRl2cPKFl5ZfVuqXc0Gi9KMc0pBz8Re36UcYKV/w1csZKgnibZiq66IWgWQJ9Be8h0rU6aYwbYjgLtp/hUQFO+4BER5ipAGUZRc6S7KKQHIxr4FNi0dE4WlT44ALH1yhKClXJEACH8TSK2KLWCD3CLLjC9gIyCRR6uKcRmJqSMpW2TrCLp2ebLP9jK2tXtj5epxi0TmMiWvBovFWeaNxImS2opX9BmKKE+mJyiRP08PhHGCDEEbN0YJgO7iojZds7HR+gEQkD7NUAAjXImuBot2Wko6FeOKgOJEC+jZiQylEZh5xv2uQnuxxow8DwsYDBQGg8FAFfRak8Bxg4h0qWKL0q/auWFVgFksNN22qtiuwpkLvpZ17AXtdnul8jBkjtUbwBBYaoEqn9dYWsTrs0jAReCmKg6nbGXjDioc77XfaRqQecGIIgGwCSBciQHRXgR0YN/EkPcQ4zK2bZ+CWQpARFhaLOkRMudDdHYBhq8oM3pXFuBws6qzzo2s6uwvVdOqxORgk4SuRZQnVsVmpV9VGhY4LJ/XHmLY67SP2V9qTR1FORWsv07ITLTCGNmfAeBHMii3UyDfPqMnKgCy/lcJWV1kxUpAjeWgp09v0/3noPeVDpaMFfTSg2JysO3bo3m9DqIKoAOUSXAZJHa3PZGEArKdd3lcswUg643HlNW8CxG05lFGQt0tTLaTjIauMQJOFFDsOH4PVZqAeUL8BfY6q9uF77HRIzw+8rSx0oN4snk0OagMzO54fGYmnQsBRZ6ZMqIzVc96/R2xcaecD9mgP07DGFEx/mo78Y0qJ9LUdivtVKMADsZjS49LP5/odnsRmfLCxmuKDxIAYDB4L2tPBaZqgdSNyIKZcFlqu6otf61i3Zy2JqBzumvtoK9bMI+26mC2dWSDwV+RVBz2KhvjIoDs9nbi9+7MnpQhoAXPdC15cFLz3ZQAkB8Ge4DA4WBKa14kgXfi0xGeAsgT12w7BmKr3aapYmKj3W63L8UfqgFq3NYAsNrv9/v9r9GPvbZW5k15Yxldv+wijhdpP7WKdeaLZYERpQWXYn2dsGkAiqomEsFHnPsm2iB97/2PZZTpsnmIU0vP7BkL532KTx9RragETWKQfuzIKgAqh0bL6nXBLmcS6Ghba/k/IQA1KMnKJWeiW9nQrdXzRuqyAxsJIa6+oFTtq3+KAaD7p26H2BthnKUg6QxZGizHxq1nSjFzUxge/grU7CAKABLYwxrE1fcRAGuZOAurGl4x/K8yY203Nqx4RGVHTIA9nKE1p+UO6CCpKoAaWZLFmC5nIsJkPB4jjKl35T0FYNqv4QYg0KuMS/Jcbbn2Z0poz6v1/JI0rb1y9oatRWMVt8s1TESAxBA5CbcPES53Y9HdKL0IZoy0M995lyGQVRWAoUrh0nupgD29+IelRNUuPYUzEULblI+kSVZdKPOcF9rtNT2iNY8lCD3jE5bFmHKnFEApJ/KkzEfN1MW4g3x7MBikWBZr/xcawOaFblqFXSbpWJ6dqTCGCoEoh4gM1w6dhrOSq7nSstVhxp3ewRgKHYyGWL5SWncI2ytbbenSj0i2S1mHUZlEAWRKaLIUv98acKIWAGCtfGRJdenJTC0L9qu1ogxgjK33aWx0wTrwKaBEXNRJGs1iKaPKC3ZFiacVQKmfqFZS4YoRkyHCLZl/qACIM4lgmQ9OtnTcwjL2EAtk6NhAKRH7Uq3sjidjFQAoxuPJNTMRonywmegobFgmU2aGVI1L2nPLrRCkDoSeBaDCGNhNpvPuzm3QrgELMp/hA02nHlhRUtxBihUZbiEf6JQ1IQtjudSa1rSFQ3ymx3Tdcp5oWgGUqaoqpF/BTJIsBc72ugKhZ8j5j9wTANmhXhwAGKa4FOvdAaNy3oRXCyx3kK5GNlBKxb4U2cH2QAVAdDIYbJcDPEIGKB00K2vPNseqmBwMyNy0mXuuDgAxEmoBWFthFWfmiAR0ESUD+mklAfXkiNr99j97Ni113VkjIwz1AjQqKe5Pt6YWkXrBskm+HZf5OK0AgEyPAc0myDaVzdHbPSrG5/AGzQMFVvrAR33o/Cgz6Fci48cmW88yfKa/IVM6G24Fy3Z3gJ2e15fW1CdRsdByk3MGo9y7Hv+NSFmW6mp3fddK5jOnW9eXrm5ry+Mn6o2pUoACn8UJRIua2LUO0uRr3a0+Kq7uLI3W/pskoOI2vel2KY3yxjUAV8rEgABAtrlVuz1S1hpbFREdboU3rokNEjiR0woAuLm1dHW7OrJZv76ppwlApqTvtaw208lsSiZHXgrdVnjjjaSB4xMllwAELZoMQzTAx/RpLG9QNTMkee2narATJZe+OQ56slpHsFG5K0ujlavBojd5lrukb2mlN1Sz6/Z8un62Jr11Pfzm9fGiJLKYANmm3rlrB/jTdQDJ1/LfdWMiqa61Y+pStS5u1HgfszRa+ub1h53yEwK4SeouDqd1vxOxoRua187S2kQoq/s4bYllacZBPf05U6GsuFOce7vIT9VgNxUCGUhSB4C9QFbvGqLiPdfdCd2+gBYNcpnfJ5X2+CXWSuMRgqWWxGSnbDuNr6hU2/aySFBM7Voww628RSCULuM6S8PaMOpuimBJFskHCECA/wC6bX/X7/m3h4ut6R3D5/Q419QxvalaTOvhK9Sxe9bW6vpt2lNYbQFndGThOn7cgdhCr+bHK1HvtDGdOUqrLbLt/f9NAD7ogIipExneodrpOmpK6055aWlO5uA9+nbOtkw3ZDCzvOl2V7+ZOUoixgAMBoPBYLw7/hdvjxLdpBWLygAAAABJRU5ErkJggg=="
local j=aJ.."/sheet1.png"
local k,l,m
k,l,m,bd=1024,6,40,40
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
function bE(r,s)
local t=false
if typeof(getcustomasset)=="function"and typeof(writefile)=="function"and typeof(isfile)=="function"then
pcall(function()
if not isfile(r)then
if typeof(isfolder)=="function"and typeof(makefolder)=="function"and not isfolder(aJ)then
makefolder(aJ)end
writefile(r,typeof(s)=="function"and s()or q(s))end
local u=getcustomasset(r)
if typeof(u)=="string"and u~=""then
t=u end end)end
return t end
local r=aJ.."/cell1.png"
local s="iVBORw0KGgoAAAANSUhEUgAAACAAAAAgBAMAAACBVGfHAAAAMFBMVEX///////////////////////////////////////////////////////////////9Or7hAAAAAEHRSTlMAESIzRFVmd4iZqrvM3e7/dpUBFQAAAGlJREFUeNrdkbENgDAQA50oJUNkFAZCsBKjUDEKLR0FBUeDlE8eiR6XZ+nltwOqFdUKWPNjDoBgK+4I4uoLSDvisAcmxGJBR9RswSmRqxSoCYYL9i9Qv6+o3oIkV+FLyW4GN1QzZfhc/wZ2pjY3TCUjrwAAAABJRU5ErkJggg=="
local t
function b.Cells(u,v,w,x,y)
if t==nil then
t=bE(r,s)end
if not t then
return end
local z=f(a("ImageLabel",{Name="Cells",BackgroundTransparency=1,Image=t,ScaleType=Enum.ScaleType.Tile,TileSize=ag(1/v,1/w),Size=ag(1,1),ZIndex=x},u),{ImageColor3=function()
return g.PaneMid:Lerp(g.Deep,.72)end})
if y then
al(z,y)end end
function bF()
if p==nil then
p=bE(j,i)end
return p end
function cF(u,v)
if not bF()then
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
return ab((w-1)*bd,l*m)end
function b.Initial(u)
return(u:match"^%s*([%z\1-\127\194-\244][\128-\191]*)"or"?"):upper()end
local function u(v)
local w=b.Painted[v]or b.Painted.Accent
local x=w and w.Stops[#w.Stops].color or g.Accent
if.2126*x.R+.7152*x.G+.0722*x.B>.85 then
return g.Ink:Lerp(g.AccentDeep,.25)end
return an(1,1,1):Lerp(x,g.Calm)end
function cG()
return u"Toggles"end
function cH()
return u"Sliders"end
aA={live={},connection=nil}
local v=12
local w=.42
function aA.Stop()
if aA.connection then
aA.connection:Disconnect()end
aA.connection=nil
table.clear(aA.live)end
function aA.Release()
for x in pairs(aA.live)do
x.hovered,x.held=false,false end end
function b.Grain(x,y,z,A,B,C,D)
local E=bF()
if not E then
return nil end
local F=f(a("ImageLabel",{Name="Pixels",BackgroundTransparency=1,Image=E,ImageRectOffset=ab(B,0),ImageRectSize=ab(z*m/A,m),Size=c(z,A),ZIndex=y},x),D)
a("UIGradient",{Transparency=C},F)
return F end
b.ENDS=aM(0,0,.28,1,.72,1,1,0)
function b.Faint(x)
return x+(1-x)*.4*(g.Calm or 0)end
function b.Lit(x,y)
return function()
if x.Disabled then
return ColorSequence.new(g.Glyph:Lerp(g.Deep,.35))end
if x.Risky then
return ColorSequence.new(g.Danger:Lerp(an(),.28),g.Danger)end
return y()end end
function b.RiskyText()
return g.Danger:Lerp(g.TextPrimary,.3)end
local x=aM(0,.75,.5,.3,1,0)
function cg(y,z,A,B)
local C=bF()
local D=f(a(C and"ImageLabel"or"Frame",{Name="Pixels",AnchorPoint=ab(0,.5),Position=d(0,3,.5,0),Size=d(1,-6,0,m/2),BackgroundTransparency=C and 1 or 0,BorderSizePixel=0,ZIndex=z},y),{[C and"ImageColor3"or"BackgroundColor3"]=A})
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
local H=aE()
function G:Draw()
if not C then
H(E,"Offset",ab(self.phase%l/l*.25,0))
return end
local I=af(self.phase)
local J=(1-B+.2*self.glow)*self.shown
local function K(L,M,N)
H(L,"ImageRectOffset",ab(self.from,M%l*m))
H(L,"ImageTransparency",1-af(ai(1,J)*N*40+.5)/40)end
local L=0
if self.soft and self.stop and self.pace<v*.7 then
L=ae((self.phase-I-.5)*(1+self.pace/3)+.5,0,1)
if not F then
F=D:Clone()
F.Parent=y end
K(F,I+1,math.sin(L*math.pi/2))elseif F then
F:Destroy()
F=nil end
K(D,I,math.cos(L*math.pi/2))end
function G:Fit(I,J)
I=ad(0,af(I-5.5))
J=J or m/2
if I==self.width and J==self.height then
return end
if J~=self.height then
D.Size=d(1,-6,0,J)end
self.width,self.height=I,J
if C then
D.ImageRectSize=ab(ai(I*m/J,k),m)end
if F then
F.Size,F.ImageRectSize=D.Size,D.ImageRectSize end end
function G:Step(I,J)
if self.held or self.hovered or J<self.restAt then
self.stop=nil
self.pace+=((self.drive or v)-self.pace)*(1-math.exp(-I/.16))
self.phase+=self.pace*I else
if not self.stop then
self.stop=math.ceil(self.phase+self.pace*w)
self.brake=(self.stop-self.phase)/ad(self.pace,1.5)end
local K=(self.stop-self.phase)*math.exp(-I/self.brake)
self.phase,self.pace=self.stop-K,K/self.brake
if K<.03 then
self.phase,self.pace=self.stop,0 end end
self.glow+=(self.pace/v-self.glow)*(1-math.exp(-I/.14))
local K=self.showing and 1 or 0
self.shown+=(K-self.shown)*(1-math.exp(-I/.09))
if ah(K-self.shown)<.02 then
self.shown=K end
if not self.showing and self.shown==0 or self.pace==0 and self.stop and self.glow<.02 and self.shown==K then
self.glow,self.pace,self.soft=0,0,false
self.phase=(self.stop or math.ceil(self.phase))%l
self.stop=nil
D.Visible=self.showing
return false end
return true end
local function I()
if aA.live[G]then
return end
aA.live[G]=true
if aA.connection then
return end
aA.connection=a5.Heartbeat:Connect(function(J)
J=ai(J,.1)
local K=os.clock()
for L in pairs(aA.live)do
if not L:Step(J,K)then
aA.live[L]=nil end
L:Draw()end
if next(aA.live)==nil then
aA.Stop()end end)end
function G:Wake(J)
if e.Unloaded or b.Current.still or not self.showing then
return end
self.restAt=ad(self.restAt,os.clock()+J)
I()end
function G:Hold(J)
self.held=J and not b.Current.still
self.soft=true
if J then
self:Wake(0)end end
function G:Hover(J)
if J and aG:GetLastInputType()==Enum.UserInputType.Touch then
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
local cI,bG,ch
do
cI=aH"SoundService"
local i="rbxasset://sounds/electronicpingshort.wav"
local j=22050
ay.SoundEnabled=true
ay.SoundVolume=.6
local k={Hover={.11,.05,.05,2.6,{0,1175,1175,2,7,1,.5}},Tick={.17,.03,.035,2.3,{0,880,840,1,8,1,.35}},End={.22,.02,.08,.8,{0,220,165,2,22,1,.3}},Press={.42,.02,0,1.9,{0,587,540,1,18,1,.45},{0,294,280,2,24,.5,0}},ToggleOn={.29,.01,0,1.65,{0,587,587,2,26,.7,.3},{60,880,880,2,48,1,.1}},ToggleOff={.29,.01,0,1.12,{0,880,880,2,24,.7,.3},{60,587,580,2,44,1,.1}},Tab={.3,.02,0,.72,{0,700,1500,45,40,0,.9},{20,440,440,3,42,1,.1}},Open={.31,0,0,.95,{0,294,294,6,70,.7,.15},{45,440,440,6,80,.8,0},{95,587,587,6,110,1,0}},Close={.3,0,0,.66,{0,587,587,5,50,.8,.15},{45,440,440,5,60,.8,0},{95,294,290,5,90,1,0}},Lift={.22,.02,0,1.4,{0,440,587,4,24,1,.3}},Drop={.36,.02,0,1.0,{0,294,235,1,34,1,.5},{0,587,560,1,14,.4,.2}},Deploy={.28,0,0,1.35,{0,587,587,3,60,1,.2},{70,740,740,3,90,1,0}},Ask={.33,0,0,1.2,{0,587,587,5,110,1,.1},{0,880,880,5,90,.6,0}},Notify={.27,0,0,1.2,{0,880,880,4,100,.8,.1},{90,1175,1175,4,160,1,0}},Success={.29,0,0,1.3,{0,587,587,4,80,.7,.1},{80,880,880,4,90,.8,0},{160,1175,1175,4,170,1,0}},Warning={.26,0,0,.9,{0,740,740,4,70,1,.1},{130,740,740,4,130,1,.1}},Error={.28,0,0,.75,{0,440,440,4,80,.9,.2},{110,311,306,4,150,1,.1}}}
local function l(m)
local n=0
for o=5,#m do
n=ad(n,m[o][1]+m[o][4]+m[o][5]*6)end
local o,p,q,r=math.ceil(n/1000*j),7,0,0
local s,t,u=table.create(o,0),math.sin,math.pi*2/j
for v=5,#m do
local w=m[v]
local x,y,z=af(w[1]/1000*j),w[4]/1000*j,w[5]/1000*j
local A,B,C,D,E=w[3],w[2]-w[3],w[6],w[7],w[4]>30
local F,G,H,I=0,0,0,1
local J,K=math.exp(-1/z),math.exp(-1/(y+z))
for L=1,ai(o-x,math.ceil(y+z*6))do
local M=1
if L<y then
M=.5-.5*math.cos(math.pi*L/y)else
I*=J end
M*=I
B*=K
F+=(A+B)*u
p=(p*16807)%2147483647
local N,O=(A+B)*u*1.5,M*M
G+=N*H
H+=N*(p/1073741823.5-1-G-.9*H)
local P=s[x+L]+M*(C*(t(F)+O*.2*t(F*2)+O*O*.07*t(F*3.01))+D*H*(E and 1 or O))
s[x+L]=P
q=ad(q,ah(P))
r+=1
if r%2500==0 then
task.wait()end end end
local v=buffer.create(44+o*2)
buffer.writestring(v,0,"RIFF    WAVEfmt                     data")
for w,x in pairs{[4]=36+o*2,[16]=16,[20]=65537,[24]=j,[28]=j*2,[32]=1048578,[40]=o*2}do
buffer.writeu32(v,w,x)end
for w,x in ipairs(s)do
buffer.writei16(v,42+w*2,af(x/q*23000*ai(1,(o-w)/100)))end
return buffer.tostring(v)end
local m,n
bG,m,n={},{},{}
local function o(p)
local q=bG[p]
if q and q.Parent then
return q end
local r=k[p]
local s=bE(aJ.."/s1_"..p..".wav",function()
return l(r)end)
local t=a("Sound",{Name="FishyUI_"..p,SoundId=s or i,RollOffMaxDistance=0},cI)
t:SetAttribute("Speed",s and 1 or r[4])
bG[p]=t
return t end
function ar(p,q)
if not e.SoundEnabled or e.Unloaded or e.SoundVolume==0 then
return end
local r=k[p]
if not r then
return end
local s=os.clock()
if s-(m[p]or 0)<r[3]then
return end
m[p]=s
task.spawn(pcall,function()
if n[p]then
return end
n[p]=true
local t=o(p)
n[p]=nil
t.Volume=r[1]*e.SoundVolume*(1-r[2]*4*math.random())
t.PlaybackSpeed=t:GetAttribute"Speed"*(q or 1)*(1+r[2]*(math.random()*2-1))
t.TimePosition=0
t:Play()end)end
e.SoundEnabled=true
e.SoundVolume=.6
function e:SetSoundEnabled(p)
self.SoundEnabled=p==true
ay.SoundEnabled=self.SoundEnabled
bc()end
function e:SetSoundVolume(p)
self.SoundVolume=ae(tonumber(p)or.6,0,1)
ay.SoundVolume=self.SoundVolume
bc()end
function e:PlaySound(p)
ar(p)end
function ch()
e.SoundEnabled=ay.SoundEnabled~=false
e.SoundVolume=tonumber(ay.SoundVolume)or.6 end end
local aS,bZ,ci,aF,b_,cJ,cK
do
local i="iVBORw0KGgoAAAANSUhEUgAAAhwAAAAwAgMAAAAnYUuLAAAADFBMVEX////////////////1pQ5zAAAABHRSTlMAWqr/q1J2EgAABHBJREFUeNrtmLFv20YUxn9HMaJkDWYBB1DaoNKgpV3UApmtC9A/oEMSoJ08ZCjQRf+AIyZTt6p7Bi0BAmXJkG4xdDCQAt1YFOhSDQLaIiqQgYNS0Qql63BHi6I9KJabGKgfIPL4ESS/e+97794JLu3SNrKrt9LRlS9PYu/Milp3zUgMFjKP4f7Hn69N7GCg9cKMKlqP8tiWPjqnDzr9fr/f7wc5uDM3Z08/+lqHBvr723kOE4NjzxS7xe5GE9daa60nOVhrezuGprmppVjkME+/SZ9sTmrxBt6gbgalHH70mfHQ3nfwa9lASn8erGLV2ZXrW+YJH38jrdwzp4P0uiIBCtG2AjAeGEigEMG2WsU6IWJgxNuaNJNNeBys0IFmAFAJvRFAIQZoKsALzS+LLYBmeC5xyVtXAexEyQ5AaQwwrANEkKxizgIY+gAMH74cb8SjEjz72BkdA7sKoB4sXAB3BBD7aaXwDVZQxD6IGIh3AHjdntU34uHe/OKDm34KlKcm2oedFwB15UgR6FKWR13h+ugSlF4Bi5w8ixKETWFHrq+Potwri26qDxvtuRd2AFpGKQmwHYATAS1wAkigosAGa2nbIXiRFf1ofX/MVG+q28fyaAM4b+BpALRIGtUIlX2mBYsAVFrU1eorkwZULY9G9Yw6tfIQMYyMT2flvTbChiS7nIiUglitp9My7PXsrIpvwWNHSCM1eSyP0giSOqDRD+4pFOAr0C6gQcgTbvjk7rVvAFgcStEJ7KzuB+vz+LTYfQzgPIPGEJO2Ng8k9KZmyr4CbekWuwbLyHBZT9vd4iwVfW/vDHEpp/KgHpzMAwlw5ZR3tHLXw0bVVpLGcFxdn8dPs/Yt61ArD1oK9AsjgL2y8cMuwP2lLjUk/vJNEZFNnGn5WB7tWfEMdb0ZVuziOccJ6AD7iHlHsg8iAWhJ2Df1fd+mpTDlfKtb7KUti21OnDl0grfnUZnY6uHE6UqzizephTwHbwJQC2HX8HgOhQn2sGJNu9BUJlBbr4K4QB+4Yxxq5WGmOJIgcIdjHwnuK4BXfpqnSNAlbFFdFYiVhzuEsb8uD3E7FeHi0MqjFIFJ3Egetmc9JwH39W3A8SGSCnASWDhAI8q/dGoDNG3DrLduXITWWst7Zu22TZjCCylMoKZIWw/Tt0VQUxQUhcj0HwwCzsOy/UcltJko8UJEki4QlRF4hkeYxajFeLZ5rnS90dlZrNaIf+wy03rArI0WEFcBGiM4ugPAkyzG2OtfTUyJuHH3++om/sj3hZmL/ZUecLmwLDEx0PoHk6WteLO+sGX8nZzC4wCT/848t6dYYlv6yJaITfvT0/YNHbOnSVb3Ddy9dmIvgWtqyqb9qcsfTwD4LYs+NSnwGhh7j3589IuBv/rwAeSwBMZ1gN8fvnx83pvKZW5k95DH9TqLASLa/IvidPh2mhvw0Z/8dd3W65/tbiuDAUj1bv93EPI9/u9waf9r62g9uQAHtNbJBTg4FyQslzwuKI8AYt7/4aLYv/Gcw74ZhNS5AAAAAElFTkSuQmCC"
local j=aJ.."/symbols2.png"
local k={"keyboard","check","triangle-alert","circle-x","bell","info","search","grip","chevron-down","chevron-up"}
aS,bZ=27,10
local l
local function m()
if l==nil then
l=bE(j,i)end
return l end
local n
function ci(o,p)
local q,r,s=cX(o),Vector2.zero,Vector2.zero
if q then
return{Url=q,ImageRectOffset=r,ImageRectSize=s}end
if n and o then
local t,u=pcall(n.GetAsset,o)
if t and u and u.Url then
return u end end
local t=table.find(k,o)
if t then
q,r=m(),ab((t-1)*bd,0)else
q,r=bF(),cF(o,p or"")end
return q and r and{Url=q,IconName=o,ImageRectOffset=r,ImageRectSize=ab(bd,bd)}or nil end
function e:SetIconModule(o)
n=o end
function e:ApplyIcon(o,p)
p=p or{Url="",ImageRectOffset=Vector2.zero,ImageRectSize=Vector2.zero}
o.Image,o.ImageRectOffset,o.ImageRectSize=p.Url,p.ImageRectOffset,p.ImageRectSize
return o end
function e:CreateIcon(o,p,q,r)
local s=self:ApplyIcon(a(q and"ImageButton"or"ImageLabel",{BackgroundTransparency=1,ScaleType=Enum.ScaleType.Fit}),o)
for t,u in pairs(p or{})do
if typeof(u)=="function"or typeof(u)=="string"and t~="Name"and bf(u)then
f(s,{[t]=u})else
s[t]=u end end
s.Parent=r or s.Parent
return s end
function aF(o,p,q,r,s)
local t=ci(p,q)
return t and e:CreateIcon(t,{Name="Icon",AnchorPoint=ab(.5,.5),Size=c(r,r),ZIndex=s},false,o)end
function b_(o,p,q)
local r=aF(o,"chevron-down",nil,15,p)
if not r then
local s,t=cE(o,p)
s.Position,s.Rotation=d(1,-16,.5,0),90
for u,v in ipairs(t)do
f(v,{BackgroundColor3=q or"TextSecondary"})end
return function(u,v)
ac(s,v and h.Now or h.Move,{Rotation=u and-90 or 90})end,s,t,"BackgroundColor3"end
r.Position=d(1,-16,.5,0)
f(r,{ImageColor3=q or"TextSecondary"})
r.ScaleType=Enum.ScaleType.Stretch
local s,t=false,0
return function(u,v)
if u==s then
return end
s=u
t+=1
local w=t
local function x()
r.ImageRectOffset=ab((table.find(k,s and"chevron-up"or"chevron-down")-1)*bd,0)end
if v or not e.Toggled then
return x()end
ac(r,h.Press,{Size=c(15,1)})
as(h.Press.Time,function()
x()
if w~=t then
return end
ac(r,h.Move,{Size=c(15,15)})end)end,r,{r},"ImageColor3"end
function cJ(o,p)
local q=aF(o,"check",nil,14,p)
if not q then
local r,s=c4(o,p)
return s end
q.Position,q.ImageTransparency=ag(.5,.5),1
f(q,{ImageColor3=aD})
return function(r,s)
if s then
q.ImageTransparency=r and 0 or 1 else
ac(q,h.Hover,{ImageTransparency=r and 0 or 1})end end end
b.BAR_CELLS=aS
function b.Bar(o,p,q,r)
local s=m()
local t=a(s and"ImageLabel"or"Frame",{Name="Bar",BackgroundTransparency=1,BorderSizePixel=0,ZIndex=p},o)
if s then
t.Image,t.ImageRectOffset=s,ab(0,bd)end
f(t,{[s and"ImageColor3"or"BackgroundColor3"]=q})
return function(u,v,w,x,y)
r(t,"Visible",v>0)
r(t,"Position",c(0,u))
r(t,"Size",c(v*x/w,4))
if s then
r(t,"ImageRectSize",ab(v*bZ*2,8))end
r(t,s and"ImageTransparency"or"BackgroundTransparency",y)end end
function cK(o,p,q)
local r,s=aS*bZ,aE()
local t=a("Frame",{Name="Fuse",BackgroundTransparency=1,Size=c(r,4),ZIndex=q},o)
local u,v=b.Bar(t,q,"TextMuted",s),b.Bar(t,q,function()
return p end,s)
u(0,aS,aS,r,.78)
return t,function(w)
v(0,w,aS,r,0)end end end
local bH,aP,cj,ck,aC,bI,a3,b0,cl,cm,cn,cL
do
bH={}
aP={}
aP.__index=aP
local i={Frame=true,Card=true,Container=true,Instance=true,Holder=true,Page=true,Scroller=true,Button=true,Label=true}
function cj(j)
local k=setmetatable({W=j,Built=false,Queue={},Tracks={},Scope=cT(true)},aP)
k.Meta={__index=function(l,m)
if not i[m]or k.Built then
return nil end
k:Build()
return rawget(l,m)end}
return k end
function aP:Mount(j)
if self.Built then
local k=aZ
aZ=self.Scope
local l,m=pcall(j)
aZ=k
if not l then
error(m,0)end
return end
aj(self.Queue,j)
if not self.Scope.hidden then
self:Schedule()end end
function aP:Schedule()
if self.Built or self.Scheduled then
return end
self.Scheduled=true
task.defer(function()
self.Scheduled=false
if not self.Scope.hidden and not e.Unloaded then
self:Build()end end)end
function aP:Build()
if self.Built or e.Unloaded then
return end
self.Built=true
local j,k=self.Queue,aZ
self.Queue,self.Building=nil,true
aZ=self.Scope
for l,m in ipairs(j)do
local n,o=xpcall(m,debug.traceback)
if not n then
warn("[FishyUI] could not build a control: "..tostring(o))end end
self.Attach()
aZ,self.Building=k,false
local l=self.Tracks
self.Tracks=nil
for m,n in ipairs{true,false}do
local o={}
for p,q in ipairs(l)do
if q.Early==n then
q:Measure()
aj(o,q.Read(q.Width))end end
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
if e.Unloaded then
return end
for p,q in ipairs{true,false}do
local r={}
for s in pairs(o)do
if s.Early==q then
local t,u=s.Width,s.Scale
s:Measure()
local v=ah(s.Width-t)
if v<1 and s.Scale~=u and not n then
s.Width=t
if next(l)==nil then
as(.12,function()
for w in pairs(l)do
k[w]=true end
l={}
m()end)end
l[s]=true elseif v>.01 then
aj(r,s.Read(s.Width))else
s.Width=t end end end
for s,t in ipairs(r)do
t()end end end
function aP:Track(n,o,p)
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
aj(self.Tracks,q)else
q:Measure()
o(q.Width)()end end
function aP:CatchUp()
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
function aP:Shown(n)
if self.Scope.hidden then
self.Waiting=self.Waiting or{}
aj(self.Waiting,n)else
task.defer(n)end end
function aP:Seen()
return self.Built and not self.Scope.hidden and self.W.Holder.Visible end
aC={}
aC.__index=function(n,o)
local p=aC[o]
if p~=nil then
return p end
local q=rawget(n,"Host")
if not i[o]or not q or q.Built then
return nil end
q:Build()
return rawget(n,o)end
function bI(n,o)
return setmetatable({W=n,Host=o,Order=0},aC)end
function aC:Mount(n)
self.Host:Mount(n)end
function aC:Control(n)
if self.W.Found and n.Type~="Label"and n.Type~="Stats"then
aj(self.W.Found,{n,self})end
return setmetatable(n,self.Host.Meta)end
function aC:NextOrder()
self.Order+=1
return self.Order end
function a3(n,o)
return a("UIListLayout",{Padding=ap(0,o),SortOrder=Enum.SortOrder.LayoutOrder,HorizontalAlignment=Enum.HorizontalAlignment.Center},n)end
function b0(n,o,p)
return o.MouseEnter:Connect(function()
local q=p()
n=n or e.Window and e.Window._W
if n and q and q~=""then
n:ShowTooltip(o,q)end end),o.MouseLeave:Connect(function()
if n then
n:HideTooltip(o)end end)end
function ck(n,o,p,q,r,s)
local t,u=0,aE()
local function v()
if t==0 then
return end
local w,x=az(p.Text,13,Enum.Font.GothamMedium)*1.04+12,t
local y=s()
local z=w+y<=x
local A=af(z and ai(x-w,ad(y,x*.52))or x)
u(o,"Size",d(1,0,0,z and r or r+22))
u(p,"Size",z and d(1,-A-8,1,0)or d(1,0,0,18))
u(q,"AnchorPoint",ab(1,1))
u(q,"Position",ag(1,1))
u(q,"Size",d(0,A,0,r))
return A end
n.Host:Track(o,function(w)
t=w
return v end)
return v end
function cl(n,o,p)
local q=a("Frame",{Name="Row",BackgroundTransparency=1,Size=d(1,0,0,o),LayoutOrder=p})
local r=f(aq(q,{Name="Label",FontFace=av,TextSize=13,RichText=true,Size=d(1,-10,1,0),ZIndex=2}),{TextColor3="TextSecondary"})
local s={Row=q,Label=r}
local t,u
function s.SetControl(v,w)
t=v
v.AnchorPoint,v.Position=ab(1,.5),ag(1,.5)
v.Parent=q
r.Size=d(1,-w-10,1,0)end
function s.Strip()
if u then
return u end
u=a("Frame",{Name="Accessories",BackgroundTransparency=1,AnchorPoint=ab(1,.5),Position=d(1,0,.5,0),Size=ag(0,1),AutomaticSize=Enum.AutomaticSize.X,ZIndex=3})
a("UIListLayout",{FillDirection=Enum.FillDirection.Horizontal,HorizontalAlignment=Enum.HorizontalAlignment.Right,VerticalAlignment=Enum.VerticalAlignment.Center,SortOrder=Enum.SortOrder.LayoutOrder,Padding=ap(0,6)},u)
if t then
t.AnchorPoint,t.Position=Vector2.zero,d()
t.Parent=u end
u.Parent=q
n.Host:Track(u,function(v)
return function()
r.Size=d(1,-v-10,1,0)end end)
return u end
return s end
function cm(n,o,p)
local function q()
return p().Strip()end
function n:AddKeyPicker(r,s)
bH.KeyPicker(o,q,n,r,s)
return n end
function n:AddColorPicker(r,s)
bH.ColorPicker(o,q,n,r,s)
return n end end
local function n(o,p,q)
local r=a("Frame",{Name="Header",BackgroundTransparency=1,Size=d(1,0,0,20),LayoutOrder=1},o)
local s=aF(r,q,p,16,3)
local t=13
if s then
s.Position=d(0,8,.5,0)
f(s,{ImageColor3="Accent"})
t=24 else
local u=f(a("Frame",{AnchorPoint=ab(0,.5),Position=ag(0,.5),Size=c(4,13),BorderSizePixel=0,ZIndex=3},r),{BackgroundColor3="Accent"})
al(u,2)end
local u=f(aq(r,{Text=p,TextSize=14,Position=c(t,0),Size=d(1,-t,1,0),ZIndex=3}),{TextColor3="TextPrimary"})
return r,u end
local function o(p,q,r)
local s=a("Frame",{Name=q,Size=d(1,0,0,0),AutomaticSize=Enum.AutomaticSize.Y,LayoutOrder=r},p)
bX(s,aa.CardRadius)
a("UIPadding",{PaddingTop=ap(0,aa.CardPadding),PaddingBottom=ap(0,aa.CardPadding+2),PaddingLeft=ap(0,aa.CardPadding),PaddingRight=ap(0,aa.CardPadding)},s)
a3(s,9)
return s,s end
function cn(p,q,r,s,t,u,v)
local w=bI(p,q)
w.Name=s
local x,y=string.format("%s/%s/%s",p.Info.Title,tostring(q.Name),s),nil
w.Collapsed=v==true
if ay.Folds[x]~=nil then
w.Collapsed=ay.Folds[x]end
function w:SetCollapsed(z,A)
if self.Collapsed==(z==true)then
return end
self.Collapsed=z==true
if y then
y(A==true or not q:Seen())end end
q:Mount(function()
local z,A=o(nil,"Groupbox_"..s,u)
local B,C=n(A,s,t)
C.Size-=c(22,0)
local D=a("TextButton",{Name="Fold",Text="",AutoButtonColor=false,BackgroundTransparency=1,Position=c(0,-10),Size=d(1,0,1,18),ZIndex=4},B)
local E,F=b_(B,3,"TextMuted")
F.Position=d(1,-7,.5,0)
local G=a("Frame",{Name="Content",BackgroundTransparency=1,Size=d(1,0,0,0),AutomaticSize=Enum.AutomaticSize.Y,LayoutOrder=3},A)
a3(G,aa.ElementGap)
w.Card,w.Frame=z,G
local H,I=G:FindFirstChildOfClass"UIListLayout",A:FindFirstChildOfClass"UIListLayout"
local J,K=0,nil
function y(L)
local M=w.Collapsed and 0 or 1
E(M==1,L)
if not K then
I.Padding=ap()
a("UIPadding",{PaddingTop=ap(0,9)},G)
K=bv(at.Move,1,1-M,function(N)
G.Visible=N>0
G.ClipsDescendants=N<1
G.AutomaticSize=N<1 and Enum.AutomaticSize.None or Enum.AutomaticSize.Y
G.Size=d(1,0,0,N<1 and af(N*J+.5)or 0)end,.002)end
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
ay.Folds[x]=if w.Collapsed==(v==true)then nil else w.Collapsed
bc()
ar(w.Collapsed and"ToggleOff"or"ToggleOn")end)
z.Parent=r()end)
return w end
function cL(p,q,r,s)
local t=setmetatable({Tabs={},ActiveTab=nil,Name="Tabbox"},q.Meta)
local u,v,w,x
local y=0
local function z(A)
local B=y-6
local C=B/ad(1,#t.Tabs)
return 3+(A-1)*C,C end
local function A(B)
for C,D in ipairs(t.Tabs)do
local E=rawget(D,"Button")
if E then
local F,G=z(C)
E.Position=c(F,0)
E.Size=d(0,G,1,0)end end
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
u=a("Frame",{Name="Segments",Size=d(1,0,0,30),LayoutOrder=1},v)
ba(u,9)
w=a("Frame",{Name="Lens",BackgroundTransparency=1,Position=d(0,0,0,3),Size=d(0,0,1,-6),ZIndex=3},u)
x=bn(w,bb(w,7,3,false,true),{Axis="X",Width=0,MaxStretch=16,StretchPerSpeed=.04,Squash=2,PressX=0,PressY=0})
t.Card=C
C.Parent=r()
q:Track(u,function(D)
y=D
return B end)end)
function t:AddTab(C)
local D=bI(p,q)
D.Name,D.Tabbox=C,t
function D:Show()
if t.ActiveTab==D then
return end
t.ActiveTab=D
ar"Tab"
if not u then
return end
for E,F in ipairs(t.Tabs)do
if rawget(F,"Frame")then
F.Frame.Visible=F==D
ac(F.Label,h.Hover,{TextColor3=F==D and g.TextPrimary or g.TextMuted})end end
A(false)end
aj(t.Tabs,D)
if not t.ActiveTab then
t.ActiveTab=D end
q:Mount(function()
local E=a("Frame",{Name="Tab_"..C,BackgroundTransparency=1,Size=d(1,0,0,0),AutomaticSize=Enum.AutomaticSize.Y,LayoutOrder=3,Visible=t.ActiveTab==D},v)
a3(E,aa.ElementGap)
D.Frame=E
D.Button=a("TextButton",{Name=C,Text="",AutoButtonColor=false,BackgroundTransparency=1,ZIndex=4},u)
D.Label=f(aq(D.Button,{Text=C,TextSize=12,TextXAlignment=ao.Center,Size=ag(1,1),ZIndex=5}),{TextColor3=function()
return t.ActiveTab==D and g.TextPrimary or g.TextMuted end})
D.Button.MouseButton1Click:Connect(function()
D:Show()end)
if not q.Building then
A(true)end end)
return D end
return t end
function aC:AddDependencyBox()
local p,q=self,self:NextOrder()
local r=bI(self.W,self.Host)
r.Dependencies,r.Within={},self
local s=nil
local t
self:Mount(function()
t=a("Frame",{Name="DependencyBox",BackgroundTransparency=1,Size=d(1,0,0,0),AutomaticSize=Enum.AutomaticSize.Y,LayoutOrder=q,Visible=s~=false},p.Frame)
a3(t,aa.ElementGap)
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
s,r.Hidden=u,not u
if t then
t.Visible=u end end end
aj(e.DependencyBoxes,r)
return r end
function e:UpdateDependencyBoxes()
if self._changed then
self._changed()end
for p,q in ipairs(self.DependencyBoxes)do
q:Update()end end
function aC:AddLabel(p,q)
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
w=f(aq(nil,{Name="Label",Text=t.Text,FontFace=av,TextSize=13,RichText=true,TextWrapped=true,TextTruncate=Enum.TextTruncate.None,TextYAlignment=Enum.TextYAlignment.Top,Size=d(1,0,0,0),AutomaticSize=Enum.AutomaticSize.Y,LineHeight=1.15,LayoutOrder=u}),{TextColor3="TextSecondary"})
t.Instance=w else
x=cl(self,22,u)
w=x.Label
w.Text=t.Text
t.Instance=x.Row end
if not v then
t.Instance.Visible=false end
t.Instance.Parent=self.Frame end)
if not s.DoesWrap then
cm(t,self,function()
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
e.Labels[r]=t end
return t end
function aC:AddStats(p,q)
local r,s=nil,p
if typeof(p)~="table"then
r,s=p,q end
s=s or{}
local t,u=self.Host,self.W
local v=self:Control{Type="Stats",Text=s.Text,Values={}}
local w,x,y={},0,{}
local z,A,B,C=self:NextOrder(),true,false,0
local D=aE()
local E,F
local function G(H)
local I=y[H]
if I then
return I end
I={Name=f(aq(E,{Name="Name",FontFace=av,TextSize=13}),{TextColor3="TextSecondary"}),Value=f(aq(E,{Name="Value",TextSize=13,TextXAlignment=ao.Right,TextTruncate=Enum.TextTruncate.None}),{TextColor3="TextPrimary"})}
y[H]=I
return I end
local function H(I)
if I.Rest then
I.Rest(0,0,1,0,0)end
if I.Bar then
I.Bar(0,0,1,0,0)end end
local function I()
B=false
if not E or not E.Parent or e.Unloaded then
return end
local J,K=0,s.Max or 0
if v.Text then
F=F or f(aq(E,{Name="Title",FontFace=av,TextSize=12,Size=d(1,0,0,16)}),{TextColor3="TextMuted"})
J=24 end
if F then
D(F,"Text",v.Text or"")
D(F,"Visible",v.Text~=nil)end
for L,M in ipairs(w)do
K=ad(K,M.Amount or 0)end
if s.Sort~=false and not s.Max then
table.sort(w,function(L,M)
local N,O=L.Amount or-math.huge,M.Amount or-math.huge
if N==O then
return L.Added<M.Added end
return N>O end)end
local L=ae(af(C/10),1,b.BAR_CELLS)
for M,N in ipairs(w)do
local O=G(M)
local P,Q=N.Shown:match"^([%d%.,%-]+)([^%d<>&]+)$"
local R=az(N.Shown,13,Enum.Font.GothamBold)+6
D(O.Name,"Text",N.Name)
D(O.Name,"Position",c(0,J))
D(O.Name,"Size",d(1,-R-8,0,17))
D(O.Value,"RichText",P~=nil)
D(O.Value,"Text",if P then P..'<font transparency="0.35">'..Q.."</font>"else N.Shown)
D(O.Value,"Position",d(1,-R,0,J))
D(O.Value,"Size",c(R,17))
local S=N.Amount and s.Bars~=false
if S then
local T=K>0 and N.Amount>0 and ae(af(L*N.Amount/K+.5),1,L)or 0
if s.Max then
O.Rest=O.Rest or b.Bar(E,2,"TextMuted",D)
O.Rest(J+21,L,L,C,.78)end
O.Bar=O.Bar or b.Bar(E,3,a8,D)
O.Bar(J+21,T,L,C,s.Max and 0 or ai(.6,(M-1)*.2))else
H(O)end
J+=S and 33 or 25 end
for M,N in ipairs(y)do
D(N.Name,"Visible",M<=#w)
D(N.Value,"Visible",M<=#w)
if M>#w then
H(N)end end
D(E,"Size",d(1,0,0,ad(0,J-8)))
D(E,"Visible",A and J>0)end
local function J()
if B or not E then
return end
B=true
t:Shown(I)end
self:Mount(function()
E=a("Frame",{Name="Stats",BackgroundTransparency=1,Size=d(1,0,0,0),LayoutOrder=z},self.Frame)
v.Instance=E
t:Track(E,function(K)
C=K
return I end)
am.Bind(E,J)end)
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
local O=typeof(L)=="number"and L==L and ah(L)<math.huge and L or nil
M=tostring(M or(O and af(O*100+.5)/100 ..(s.Suffix or""))or L)
local P=w[N]
if not P then
x+=1
P={Name=K,Added=x}
aj(w,P)elseif P.Amount==O and P.Shown==M then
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
e.Labels[r]=v end
return v end
local function p(q,r)
local s=a("Frame",{Name="Divider",BackgroundTransparency=1,Size=d(1,0,0,10),LayoutOrder=r},q)
for t=0,1 do
local u=f(a("Frame",{AnchorPoint=ab(t,.5),Position=d(t,0,.5,0),Size=d(.5,-9,0,1),BackgroundTransparency=.55,BorderSizePixel=0},s),{BackgroundColor3="Rim"})
a("UIGradient",{Rotation=t==0 and 0 or 180,Transparency=aM(0,1,1,.3)},u)end
local t=f(a("Frame",{AnchorPoint=ab(.5,.5),Position=ag(.5,.5),Size=c(4,4),BackgroundTransparency=.15,BorderSizePixel=0},s),{BackgroundColor3="Accent"})
al(t,1)end
function aC:AddDivider()
local q=self:NextOrder()
self:Mount(function()
p(self.Frame,q)end)end
local q=1.6
local r={}
b.Button=r
function r.Color(s)
if b.Painted.Buttons then
return an(1,1,1)end
return s.Risky and not s.Disabled and g.Danger or g.LensTint end
function r.Clear(s)
if s.Disabled then
return.95 end
return b.Painted.Buttons and.15 or s.Risky and.82 or.83 end
function r.Rim(s)
return s.Disabled and.9 or s.Risky and.55 or.76 end
function r.Light(s)
return s.Risky and g.Danger or g.Accent end
function r.Text(s)
return s.Risky and b.RiskyText()or g.TextPrimary end
function aC:AddButton(s,t)
local u
if typeof(s)=="table"then
u=s elseif typeof(t)=="table"then
u=t else
u={Text=s,Func=t}end
local v,w=self.W,self.Host
local x=self:NextOrder()
local y
self:Mount(function()
y=a("Frame",{Name="Buttons",BackgroundTransparency=1,Size=d(1,0,0,32),LayoutOrder=x},self.Frame)
a("UIListLayout",{FillDirection=Enum.FillDirection.Horizontal,SortOrder=Enum.SortOrder.LayoutOrder,Padding=ap(0,8)},y)end)
local z,A={},{}
local function B()
local C=0
for D,E in ipairs(z)do
if not A[E]then
C+=1 end end
for D,E in ipairs(z)do
local F=not A[E]and rawget(E,"Holder")
if F then
F.Size=d(1/C,-(8*(C-1))/C,1,0)end end
y.Visible=C>0 end
local function C(D)
local E=self:Control{Type="Button",Text=D.Text or"Button",Func=D.Func or D.Callback,Disabled=D.Disabled==true,Risky=D.Risky==true,DoubleClick=D.DoubleClick==true,Tooltip=D.Tooltip}
local F=#z+1
local G,H,I,J
local function K()
local L=f(a("TextButton",{Name="Button",Text="",AutoButtonColor=false,BorderSizePixel=0,LayoutOrder=F,ClipsDescendants=true,Visible=not A[E]}),{BackgroundColor3=function()
return r.Color(E)end,BackgroundTransparency=function()
return r.Clear(E)end})
am.Corner(L,9,"ButtonCorner",9)
f(a("UIGradient",{Transparency=aM(0,0,1,.2)},L),aU("Buttons",90))
H=f(am.Border(L),{Color=E.Risky and"Danger"or"Rim"})
G=f(aq(L,{Text=E.Text,TextSize=13,TextXAlignment=ao.Center,Size=d(1,-12,1,0),Position=c(6,0),ZIndex=4}),{TextColor3=function()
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
M.AnchorPoint,M.Position,M.Size=ab(.5,.5),ag(.5,.5),d(1,-8,0,25)
M.ImageTransparency=1 end
if M then
ac(M,O and h.Hover or h.Leave,{ImageTransparency=O and b.Faint(.1)or 1})end end
local O,P=false,false
local function Q(R)
if R==P or(R and b.Painted.Buttons)then
return end
P=R
ac(L,h.Hover,{BackgroundColor3=R and r.Light(E)or r.Color(E),BackgroundTransparency=R and 0 or r.Clear(E)-(O and.1 or 0)})
ac(G,h.Hover,{TextColor3=R and aD()or r.Text(E)})
if M then
M.ImageColor3=R and aD()or r.Light(E)end end
local R,S
local function T(U)
if not S then
if U==0 then
return end
local V=a("UIScale",{},L)
S=bv(at.Quick,at.Give,0,function(W)
V.Scale=1-W*.035 end,.004)end
S:Set(U)
if U==1 then
S.velocity+=20 end end
local function U()
I=nil
G.Text=E.Text
ac(G,h.Hover,{TextColor3=r.Text(E)})
ac(R,h.Exit,{Size=d(0,0,0,2)})end
L.MouseEnter:Connect(function()
local V=E.Disabled and D.DisabledTooltip or E.Tooltip
if not E.Disabled then
O=true
ac(L,h.Hover,{BackgroundTransparency=r.Clear(E)-.1})
ac(H,h.Hover,{Transparency=.15,Color=r.Light(E)})
N(true)
ar"Hover"end
if V and V~=""then
v:ShowTooltip(L,V)end end)
L.MouseLeave:Connect(function()
O=false
Q(false)
ac(L,h.Leave,{BackgroundTransparency=r.Clear(E)})
ac(H,h.Leave,{Transparency=r.Rim(E),Color=E.Risky and g.Danger or g.Rim})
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
ar(E.Risky and"Close"or"Press")
if E.DoubleClick and not I then
local V={}
I=V
G.Text="Click again to confirm"
ac(G,h.Hover,{TextColor3=g.Warning})
R=R or f(a("Frame",{Name="Fuse",AnchorPoint=ab(.5,1),Position=d(.5,0,1,0),BorderSizePixel=0,ZIndex=4},L),{BackgroundColor3="Warning"})
R.Size=d(1,0,0,2)
ac(R,TweenInfo.new(q,Enum.EasingStyle.Linear),{Size=d(0,0,0,2)})
as(q,function()
if I==V then
U()end end)
return end
if I then
U()end
if D.Confirm then
return v:Ask({Title=E.Text,Text=D.Confirm,Buttons={"Cancel",{Text=E.Text,Risky=E.Risky,Primary=true,Func=E.Func}}},L)end
e:SafeCallback(E.Func)end)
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
A[E],E.Visible=not L or nil,L
if G then
E.Holder.Visible=L
B()end end
function E:AddButton(L,M)
local N=typeof(L)=="table"and L or(typeof(M)=="table"and M or{Text=L,Func=M})
return C(N)end
aj(z,E)
w:Mount(K)
return E end
return C(u)end end
do
local i,j,k=44,24,18
local l=14
local m,n=8,5
local function o(p,q)
local r=f(a("Frame",{Name="Switch",Size=c(i,j),BorderSizePixel=0,LayoutOrder=1000,ZIndex=3}),{BackgroundColor3="Field",BackgroundTransparency=b9})
am.Corner(r,m,"SwitchCorner",m)
local s=f(a("UIStroke",{},r),{Color=by})
local t=cb(r,k,nil,6)
am.Corner(t,n,"SwitchCorner",m)
local u,v,w
local x=b.Lit(q,cz)
local function y()
u=ca(r,4,x,"Toggles")
v=u:FindFirstChildOfClass"UIGradient"
am.Corner(u,m,"SwitchCorner",m)
u.Size=ag(1,1)
u.BackgroundTransparency=1
w=cg(u,5,cG,.1)
w.from=64
w.Label.Size=c(20,20)
w:Fit(26)
w:Draw()end
local z,A,B=q.Value and 1 or 0,0,0
local C=aE()
local function D()
local E=ai(6,ah(A)*1.2)+B*5
local F=l+(k-l)*z
local G=F-2*z+E
local H=F-ai(3,E*.3)
local I=j/2
local J=I+(i-j)*z+(.5-ae(z,0,1))*B*5
C(t,"Position",c(J,j/2))
C(t,"Size",c(G,H))end
local E=bv(520,at.Give,z,function(E,F)
z,A=E,F
D()end,.002)
local F
local function G()
local H,I=q.Value,g.Knob
if not H then
I=g.Glyph:Lerp(g.Deep,.4)elseif not b.Current.paint.Knobs and g.Knob.G<=.5 then
I=an(1,1,1)end
return I,q.Disabled and(H and.3 or.5)or 0 end
f(t,{BackgroundColor3=function()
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
ac(u,h.Hover,{BackgroundTransparency=H()})end
ac(t,h.Hover,{BackgroundColor3=M})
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
F=bv(at.Quick,at.Give,0,function(L)
if L==B then
return end
B=L
D()end,.002)end
F:Set(K)end
function I.hold(K,L,M)
local N=(K.Position.X-r.AbsolutePosition.X)/L
local O,P,Q,R=K.Position,nil,i-j,nil
I.press(1)
aO(K,function(S)
local T=S-O
if N<-8 or N>i+8 then
return end
if not P then
if ah(T.X)<5 or ah(T.Y)>ah(T.X)then
return end
P,I.sliding=z-T.X/L/Q,true
R=K.UserInputType==Enum.UserInputType.Touch and r:FindFirstAncestorWhichIsA"ScrollingFrame"
if R then
R.ScrollingEnabled=false end end
E:Snap(ae(P+T.X/L/Q,0,1))end,function(S,T)
I.press(0)
if not P then
return end
I.sliding=false
if R then
R.ScrollingEnabled=true end
local U=S.X/L/Q
E.velocity=ae(U,-8,8)
if T then
M(q.Value)else
M(if ah(U)>12 then U>0 else z>.5)end end)end
function I.hover(K)
J=K
if u then
w:Hover(K and q.Value)end end
p.SetControl(r,i)
return I end
local function p(q,r)
local s=a("Frame",{Name="Checkbox",Size=c(20,20),LayoutOrder=1000,ZIndex=3})
ba(s,7,true)
local t=b.Lit(r,cz)
local u=ca(s,4,t,"Toggles")
u.AnchorPoint,u.Position=ab(.5,.5),ag(.5,.5)
am.Corner(u,7,"ButtonCorner",9)
local v=u:FindFirstChildOfClass"UIGradient"
local function w()
return r.Value and(r.Disabled and.6 or 0)or 1 end
local function x()
return ag(r.Value and 1 or.6,r.Value and 1 or.6)end
local y=cJ(s,5)
local z={}
function z.render(A)
local B=r.Value
if A then
u.BackgroundTransparency,u.Size=w(),x()else
ac(u,h.Hover,{BackgroundTransparency=w()})
ac(u,B and h.Enter or h.Exit,{Size=x()})end
y(B,A)end
function z.dim()
v.Color=t()
z.render(true)end
q.SetControl(s,20)
return z end
function aC:AddToggle(q,r)
r=r or{}
local s,t=self.W,self.Host
local u=self:Control{Type="Toggle",Value=r.Default==true,Text=r.Text or tostring(q),Risky=r.Risky==true,Disabled=r.Disabled==true,Tooltip=r.Tooltip,Callback=r.Callback,Changed=nil}
local v=r.Checkbox==true or e.ForceCheckbox
local w,x=self:NextOrder(),r.Visible~=false
u.Visible=x
local y,z
local function A()
if u.Risky then
return b.RiskyText()end
return u.Value and g.TextPrimary or g.TextSecondary end
local function B()
y.Label.TextTransparency=u.Disabled and.5 or 0
z.dim()end
self:Mount(function()
y=cl(self,30,w)
y.Label.Text=u.Text
f(y.Label,{TextColor3=A})
z=if v then p(y,u)else o(y,u)
local C=f(a("TextButton",{Name="Hitbox",Text="",AutoButtonColor=false,AnchorPoint=ab(.5,.5),Position=ag(.5,.5),Size=d(1,8,1,6),BackgroundTransparency=1,BorderSizePixel=0,ZIndex=1},y.Row),{BackgroundColor3="LensTint"})
al(C,11)
C.MouseEnter:Connect(function()
if not u.Disabled then
ac(C,h.Hover,{BackgroundTransparency=.94})
if z.hover then
z.hover(true)end
ar"Hover"end
local D=u.Disabled and r.DisabledTooltip or u.Tooltip
if D and D~=""then
s:ShowTooltip(C,D)end end)
C.MouseLeave:Connect(function()
ac(C,h.Leave,{BackgroundTransparency=1})
if z.press then
z.press(0)
z.hover(false)end
s:HideTooltip(C)end)
local D=0
if z.hold then
C.InputBegan:Connect(function(E)
if u.Disabled or not aK(E)then
return end
z.hold(E,s.Scale.Scale,function(F)
D=os.clock()
if F==u.Value then
return z.render(false)end
u:SetValue(F)
ar(F and"ToggleOn"or"ToggleOff")end)end)end
C.MouseButton1Click:Connect(function()
if u.Disabled or z.sliding or os.clock()-D<.05 then
return end
u:SetValue(not u.Value)
ar(u.Value and"ToggleOn"or"ToggleOff")end)
B()
if not x then
y.Row.Visible=false end
u.Container=y.Row
y.Row.Parent,u.Holder=self.Frame,y.Row end)
function u:SetValue(C)
u.Value=C==true
if y then
local D=t:Seen()
z.render(not D)
if D then
ac(y.Label,h.Hover,{TextColor3=A()})else
y.Label.TextColor3=A()end end
e:SafeCallback(u.Callback,u.Value)
e:SafeCallback(u.Changed,u.Value)
e:UpdateDependencyBoxes()
if u._synced then
e:UpdateKeybindFrame()end end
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
x,u.Visible=C,C
if y then
y.Row.Visible=C end end
cm(u,self,function()
return y end)
if q then
e.Toggles[q]=u end
return u end
function aC:AddCheckbox(q,r)
return self:AddToggle(q,bR(r or{},{Checkbox=true}))end end
local b1
do
local function i()
return am.Get("SliderHeight",20)end
local function j()
return af(i()/2)end
function b1(k)
k.CornerRadius=ap(0,af(i()*.35+.5))end
local function k(l)
l.CornerRadius=ap(0,af(i()*.2+.5))end
local function l(m,n,o,p,q)
local r,s=m.W,m.Host
local t=n.Compact
local u=a("Frame",{Name="Slider",BackgroundTransparency=1,LayoutOrder=p})
local v,w=i(),j()
local x,y=0,0
local function z()
if not t then
return end
local A=ad(az(q(n.Min),12,Enum.Font.GothamBold),az(q(n.Max),12,Enum.Font.GothamBold))
x=ad(62,az(n.Text,13,Enum.Font.GothamMedium)+10)
y=A+16+8 end
z()
local A=f(aq(u,{Name="Label",Text=n.Text,FontFace=av,TextSize=13,Size=t and d(0,x,1,0)or d(1,-90,0,18),ZIndex=2}),{TextColor3="TextSecondary"})
local B=f(aq(u,{Name="Value",TextSize=12,FontFace=br,TextTruncate=Enum.TextTruncate.None,TextXAlignment=ao.Right,AnchorPoint=ab(1,t and.5 or 0),Position=t and d(1,0,.5,0)or d(1,0,0,0),ZIndex=2}),{TextColor3="TextPrimary"})
local C=f(a("Frame",{Name="Tube",AnchorPoint=ab(0,t and.5 or 1),Position=t and d(0,x,.5,0)or d(0,0,1,0),Size=d(1,-x-y,0,v),BorderSizePixel=0,ZIndex=2},u),{BackgroundColor3="Field",BackgroundTransparency=b9})
am.Bind(a("UICorner",{},C),b1)
f(a("UIStroke",{Transparency=.78},C),{Color=by})
local D=b.Lit(n,cW)
local E=ca(C,3,D,"Sliders")
am.Bind(a("UICorner",{},E),b1)
local F=cg(E,4,cH,.1)
local G=cb(C,v-4,nil,6)
am.Bind(a("UICorner",{},G),k)
local H,I
local J=aE()
local K={}
local function L()
local M=n.Max-n.Min
local N=n.Rounding==0 and M>=2 and M<=12 and af(M-1)or 0
for O=1,ad(N,#K)do
local P=K[O]
if not P then
P={Frame=a("Frame",{AnchorPoint=ab(.5,.5),Size=c(2,6),BorderSizePixel=0,ZIndex=5},C)}
al(P.Frame,1)
f(P.Frame,{BackgroundColor3=function()
return P.Lit and g.Knob or g.Rim end})
K[O]=P end
P.Pct=O/M
if O<=N then
J(P.Frame,"Position",d(P.Pct,(w+4)*(.5-P.Pct),.5,0))end
if N<#K then
J(P.Frame,"Visible",O<=N)end end end
L()
local M,N
local function O(P)
if P==M then
return end
M=P
N=az(P,12,Enum.Font.GothamBold)+4
local Q,R=P:match"^([%d%.,%-]+)([^%d<>&]+)$"
J(B,"RichText",Q~=nil)
B.Text=if Q then Q..'<font transparency="0.35">'..R.."</font>"else P
J(B,"Size",c(N,18))
if H then
H.Text=P
J(H,"Size",c(N+12,20))end end
local function P(Q)
if not H then
if not Q then
return end
H=f(aq(C,{Name="Bubble",Text=M,TextSize=11,TextTruncate=Enum.TextTruncate.None,TextXAlignment=ao.Center,AnchorPoint=ab(.5,1),Size=c(N+12,20),BackgroundTransparency=0,BorderSizePixel=0,ZIndex=8}),{BackgroundColor3="Accent",TextColor3=aD})
al(H,6)
I=a("UIScale",{Scale=0},H)end
ac(I,Q and h.Enter or h.Exit,{Scale=Q and 1 or 0})end
local Q=a("TextButton",{Name="Hitbox",Text="",AutoButtonColor=false,BackgroundTransparency=1,Position=c(0,-4),Size=d(1,0,1,8),ZIndex=10},C)
local R=aE()
local S,T=false,false
local U,V
local W,X=0,0
local Y=0
local Z,_=0,0
local aB,aQ=0,0
local aY,a4=0,0
local be=0
local function bo()
local b2=w+4
local co=af(b2*(1-W)+.5)
J(E,"Size",d(W,co,1,0))
F:Fit(W*be+co,v)
local cp=ai(4,ah(X)/160)
local cq=(W>.5 and 1 or-1)*aY-math.sign(X)*cp/2
J(G,"Position",d(W,co-b2/2+cq,.5,0))
J(G,"Size",c(w+aB*3+cp-aY*2,v-4+aB*2-cp*.3+aY))
if H then
J(H,"Position",d(W,co-b2/2,0,-5))end
for cM,cN in ipairs(K)do
local cO=cN.Pct<=W+.001
cN.Lit=cO
R(cN.Frame,"BackgroundColor3",cO and g.Knob or g.Rim)
R(cN.Frame,"BackgroundTransparency",cO and 1 or.6)end end
s:Track(C,function(b2)
be=b2
return bo end)
local b2
if t then
s:Track(u,function(co)
b2=function()
local cp=af(ae(co-y-56,0,x))
J(A,"Size",d(0,ad(0,cp-8),1,0))
J(C,"Position",d(0,cp,.5,0))
C.Size=d(1,-cp-y,0,v)end
return b2 end,true)end
local function co()
z()
if b2 then
b2()end end
local cp=v
local cq=aw.Room*aN()
am.Bind(u,function()
v,w=i(),j()
u.Size=d(1,0,0,t and ad(26,v)or 26+v)
if cq~=aw.Room*aN()then
cq=aw.Room*aN()
co()
local cM=M
if cM then
M=nil
O(cM)end end
if v==cp then
return end
cp=v
C.Size=d(1,C.Size.X.Offset,0,v)
L()
bo()end)
local function cM(cN)
if n.Max==n.Min then
return 0 end
return ae((cN-n.Min)/(n.Max-n.Min),0,1)end
W=cM(n.Value)
local function cN(cO)
if not V then
return cO end
local cP=cO*V
local cQ=af(cP+.5)
local cR=(cP-cQ)*2
return(cQ+math.sign(cR)*ah(cR)^2.2/2)/V end
local cO={Whole=true}
function cO:Step(cP)
local cQ=ad(1,be-w-4)
local cR,c8=cM(n.Value),0
if U then
cR=cN(ae(U,0,1))
Y+=((cR-W+Z)*cQ/cP-Y)*(1-math.exp(-cP/.04))
Z,_=ak.Solve(Z,_,0,1400,1,cP)
W,X=cR+Z,Y+_*cQ
c8=ai(1,ad(-U,U-1,0)*cQ/40)else
local c9
W,c9=ak.Solve(W,X/cQ,cR,at.Move,at.Give,cP)
X=c9*cQ
if W<0 or W>1 then
W,a4,X=ae(W,0,1),a4+ai(8,ah(X)/40),0 end end
local c9=T and 1 or S and.4 or 0
aB,aQ=ak.Solve(aB,aQ,c9,T and at.Quick or at.Move,at.Give,cP)
aY,a4=ak.Solve(aY,a4,c8,at.Quick,at.Give,cP)
if ah(W-cR)*cQ>.15 or ah(X)>3 or ah(_)*cQ>3 or ah(aB-c9)+ah(aY-c8)>.02 or ah(aQ)+ah(a4)>.4 then
return true end
W,X,Z,_,aB,aQ,aY,a4=cR,0,0,0,c9,0,c8,0
return false end
function cO:Render()
F.drive=T and 3+ai(15,ah(X)/40)or nil
bo()end
local cP=0
local function cQ(cR)
local c8,c9=C.AbsolutePosition.X,C.AbsoluteSize.X
if c9<=0 then
return end
local da=(w+4)/2*r.Scale.Scale
local db=U
U=(cR-cP-c8-da)/ad(1,c9-da*2)
if db and(U>=1 and db<1 or U<=0 and db>0)then
a4+=ai(8,ah(X)/40)
ar"End"end
n:SetValue(n.Min+(n.Max-n.Min)*ae(U,0,1))
ak.Wake(cO)end
local function cR(c8,c9)
local da=af((n.Max-n.Min)*10^n.Rounding+.5)
V=da>=1 and be/da>=10 and da or nil
local db=W
U,Y=W,0
cP=c8-C.AbsolutePosition.X-((w+4)/2+W*(be-w-4))*r.Scale.Scale
if not c9 then
cP=0
cQ(c8)end
Z,_=db-cN(ae(U,0,1)),c9 and 0 or X/ad(1,be-w-4)end
local function c8(c9)
T=c9
ar(c9 and"Press"or"ToggleOff")
F:Hold(c9)
P(c9)
ak.Wake(cO)end
Q.MouseEnter:Connect(function()
S=true
if not n.Disabled then
F:Hover(true)end
ar"Hover"
ak.Wake(cO)
local c9=n.Disabled and o.DisabledTooltip or n.Tooltip
if c9 and c9~=""then
r:ShowTooltip(Q,c9)end end)
Q.MouseLeave:Connect(function()
S=false
F:Hover(false)
ak.Wake(cO)
r:HideTooltip(Q)end)
Q.InputBegan:Connect(function(c9)
if not aK(c9)or n.Disabled or T then
return end
local da=c9.UserInputType==Enum.UserInputType.Touch
local db,dc=c9.Position,nil
local dd=C.AbsolutePosition.X+((w+4)/2+W*(be-w-4))*r.Scale.Scale
local de=ah(db.X-dd)<=(w/2+(da and 14 or 3))*r.Scale.Scale
local function df(dg)
dc=da and Q:FindFirstAncestorWhichIsA"ScrollingFrame"
if dc then
dc.ScrollingEnabled=false end
c8(true)
cR(dg,de)end
if de or not da then
df(db.X)end
local dg=false
aO(c9,function(dh)
if n.Disabled then
return end
if not T and not dg then
local di,dj=ah(dh.X-db.X),ah(dh.Y-db.Y)
if ad(di,dj)<8 then
return end
dg=dj>di
if not dg then
df(dh.X)end end
if T then
cQ(dh.X)end end,function(dh,di)
if not T then
if dg or di or n.Disabled then
return end
df(db.X)end
if dc then
dc.ScrollingEnabled=true end
U=nil
X=ae(dh.X/r.Scale.Scale*.3,-160,160)
c8(false)end)end)
local c9
local da=a("TextButton",{Name="Type",Text="",AutoButtonColor=false,BackgroundTransparency=1,AnchorPoint=ab(1,.5),Position=d(1,4,.5,0),Size=d(1,12,1,6),ZIndex=11},B)
da.MouseButton1Click:Connect(function()
if n.Disabled or c9 then
return end
c9=a("TextBox",{Name="Number",BackgroundTransparency=1,TextXAlignment=ao.Right,TextSize=12*aN(),FontFace=aw.Bold,TextColor3=a8(),Text=string.format("%."..n.Rounding.."f",n.Value),ClearTextOnFocus=false,AnchorPoint=B.AnchorPoint,Position=B.Position,Size=c(ad(64,N),18),ZIndex=12},u)
a("Frame",{BackgroundColor3=a8(),BorderSizePixel=0,AnchorPoint=ab(1,1),Position=ag(1,1),Size=c(ad(28,N),1),ZIndex=12},c9)
B.Visible=false
c9.FocusLost:Connect(function()
local db=tonumber((c9.Text:gsub("[^%d%.%-]","")))
c9:Destroy()
c9,B.Visible=nil,true
if db then
n:SetValue(db)end end)
c9:CaptureFocus()
c9.CursorPosition,c9.SelectionStart=#c9.Text+1,1 end)
local db={Holder=u,Label=A,Refit=co}
function db.range()
co()
L()
bo()end
function db.show(dc)
O(q(n.Value))
if U then
return end
if dc then
if W~=cM(n.Value)then
ak.Wake(cO)end else
W,X=cM(n.Value),0
bo()end end
function db.changed(dc)
if dc then
F:Wake(1.2)end
if T then
ar("Tick",.9+.25*cM(n.Value))end end
function db.disable(dc)
A.TextTransparency=dc and.5 or 0
B.TextTransparency=dc and.5 or 0
E:FindFirstChildOfClass"UIGradient".Color=D()
E.BackgroundTransparency=dc and.6 or 0
F:Show(not dc,true)
G.BackgroundTransparency=dc and.3 or 0 end
return db end
function aC:AddSlider(m,n)
n=n or{}
local o=self.Host
local p=self:Control{Type="Slider",Min=n.Min or 0,Max=n.Max or 100,Rounding=n.Rounding or 0,Suffix=n.Suffix or"",Prefix=n.Prefix or"",Text=n.Text or tostring(m),Compact=n.Compact==true,Disabled=n.Disabled==true,Tooltip=n.Tooltip,Callback=n.Callback,Changed=nil}
local q,r=self:NextOrder(),n.Visible~=false
p.Visible=r
local s
local function t(u)
local v=p.Rounding>0 and string.format("%."..p.Rounding.."f",u)or tostring(af(u+.5))
return p.Prefix..v..p.Suffix end
local function u(v)
local w,x,y=p.Min,ad(p.Min,p.Max),10^p.Rounding
v=af(ae(v,w,x)*y+.5)/y
if v>x then
v=af(x*y)/y elseif v<w then
v=math.ceil(w*y)/y end
return ae(v,w,x)end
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
e:SafeCallback(p.Callback,v)
e:SafeCallback(p.Changed,v)
e:UpdateDependencyBoxes()end end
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
r,p.Visible=v,v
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
s.Holder.Parent,p.Holder=self.Frame,s.Holder end)
if m then
e.Options[m]=p end
return p end end
do
local i=e.IsMobile and 37 or 32
local j=38
local k=7
local l=8
function aC:AddDropdown(m,n)
n=n or{}
local o=self.W
local p=self:Control{Type="Dropdown",Values=n.Values or{},Multi=n.Multi==true,AllowNull=n.AllowNull==true,SpecialType=n.SpecialType,Text=n.Text,Disabled=n.Disabled==true,Tooltip=n.Tooltip,Callback=n.Callback,Changed=nil}
local q,r,s=self:NextOrder(),n.Visible~=false,n.Text~=nil
p.Visible=r
local function t()
local u={}
if p.SpecialType=="Player"then
for v,w in ipairs(aT:GetPlayers())do
if w~=aT.LocalPlayer or n.ExcludeLocalPlayer==false then
aj(u,{Key=w.Name,Label=w.DisplayName})end end elseif p.SpecialType=="Team"then
for v,w in ipairs(aH"Teams":GetTeams())do
aj(u,{Key=w.Name,Label=w.Name})end elseif#p.Values>0 then
for v,w in ipairs(p.Values)do
aj(u,{Key=w,Label=tostring(w)})end else
local v={}
for w in pairs(p.Values)do
aj(v,w)end
table.sort(v,function(w,x)
return tostring(w)<tostring(x)end)
for w,x in ipairs(v)do
aj(u,{Key=x,Label=tostring(p.Values[x])})end end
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
aj(w,y.Label)end end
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
F(n.Placeholder or"Select...",g.TextMuted)else
local I=table.concat(H,", ")
if#H>1 and az(I,13,Enum.Font.GothamMedium)>E-44 then
I=#H.." picked"end
F(I,g.TextPrimary)end end
local H
local function I()
G()
if H then
H()end
e:SafeCallback(p.Callback,p.Value)
e:SafeCallback(p.Changed,p.Value)
e:UpdateDependencyBoxes()end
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
O=ad(O,#Q.Label)end
local P=y.AbsoluteSize.X/o.Scale.Scale
for Q,R in ipairs(L)do
if#R.Label>O-3 then
P=ad(P,ai(320,az(R.Label,13,Enum.Font.GothamMedium)*1.05+62))end end
P=math.ceil(P)
local Q=p.Multi and#L>1 and j or 0
local R=ai(#L,k)*i
local S=12+N+ad(R,i)+Q
local T=a("Frame",{Name="DropdownDrawer",Size=c(P,0),ClipsDescendants=true,ZIndex=1},nil)
bl(T,12,40)
o:PlacePopup(T,y,6,S)
local U
if M then
local V=aF(T,"search",nil,15,3)
if V then
V.Position=c(21,22)
f(V,{ImageColor3="TextMuted"})end
f(a("Frame",{Position=c(10,N+1),Size=d(1,-20,0,1),BackgroundTransparency=.82,BorderSizePixel=0,ZIndex=3},T),{BackgroundColor3="Rim"})
U=f(a("TextBox",{BackgroundTransparency=1,Position=c(36,4),Size=d(1,-46,0,N-2),Text="",PlaceholderText="Search",FontFace=av,TextSize=13,TextXAlignment=ao.Left,ClearTextOnFocus=false,ZIndex=3},T),{TextColor3="TextPrimary",PlaceholderColor3="TextMuted",FontFace=aV.Medium.FontFace})
aR(U)end
local V=a("ScrollingFrame",{BackgroundTransparency=1,BorderSizePixel=0,Position=c(0,6+N),Size=d(1,0,1,-(12+N+Q)),CanvasSize=d(),ScrollBarThickness=2,ScrollingDirection=Enum.ScrollingDirection.Y,ZIndex=2},T)
f(V,{ScrollBarImageColor3="Accent"})
local W=a("Frame",{BackgroundTransparency=1,Position=c(6,0),Size=d(1,-12,0,i),Visible=false,ZIndex=2},V)
local X=f(a("Frame",{AnchorPoint=ab(.5,.5),Position=ag(.5,.5),Size=ag(1,1),BackgroundTransparency=.92,BorderSizePixel=0,ZIndex=2},W),{BackgroundColor3="LensTint"})
al(X,8)
local Y=bn(W,X,bO.ListLens)
local Z=cw{{X,"BackgroundTransparency"}}
Z(0)
local _
local aB=S-(12+N+Q)
local aQ,aY,a4,be={},{},{},{}
H=function()
for bo,b2 in pairs(be)do
b2()end end
local function bo(b2)
local co=aY[b2]
local cp=(b2-1)*i
local cq=a("TextButton",{Name=co.Label,Text="",AutoButtonColor=false,BackgroundTransparency=1,Position=c(6,cp),Size=d(1,-12,0,i),ZIndex=3},V)
aj(aQ,cq)
local cM=p.DisabledValues[co.Key]
local cN=aq(cq,{Text=co.Label,FontFace=av,TextSize=13,Position=c(10,0),Size=d(0,P-52,1,0),TextColor3=u(co.Key)and g.TextPrimary or g.TextSecondary,TextTransparency=cM and.55 or 0,ZIndex=4})
local cO,cP
local function cQ()
cO=bb(cq,8,2)
cO.Size,cO.BackgroundTransparency=d(1,0,1,-2),1
cP=bA(cq,4,20,20,6)
cP.Position=d(0,P-30,.5,0)
local cR=aF(cP,"check",nil,14,5)
if cR then
cR.Position,cR.ImageColor3=ag(.5,.5),aD()end end
local cR
local function c8(c9)
local da=u(co.Key)
if da==cR then
return end
cR=da
local db=da and g.TextPrimary or g.TextSecondary
if da and not cO then
cQ()end
if cO then
cP.Visible=da
local dc=da and cc()or 1
if c9 then
cO.BackgroundTransparency=dc else
ac(cO,h.Hover,{BackgroundTransparency=dc})end end
if c9 then
cN.TextColor3=db else
ac(cN,h.Hover,{TextColor3=db})end end
c8(true)
be[b2]=c8
cq.MouseEnter:Connect(function()
Y:SetTarget(cp)
if not W.Visible then
Y:Snap()end
W.Visible=true
if not _ then
Z(1,h.Hover)end
_=b2
if not u(co.Key)then
ac(cN,h.Hover,{TextColor3=g.TextPrimary})end end)
cq.MouseLeave:Connect(function()
task.defer(function()
if _~=b2 or not cq.Parent then
return end
_=nil
Z(0,h.Leave)end)
if not u(co.Key)then
ac(cN,h.Leave,{TextColor3=g.TextSecondary})end end)
cq.MouseButton1Click:Connect(function()
if cM then
return end
if p.Multi then
p.Value[co.Key]=(not p.Value[co.Key])or nil
I()else
if p.Value==co.Key and p.AllowNull then
p.Value=nil else
p.Value=co.Key end
I()
o:ClosePopup()end end)end
local function b2()
local co=ad(0,#aY*i-aB)
local cp=ae(V.CanvasPosition.Y/o.Scale.Scale,0,co)
local cq=ad(1,af(cp/i)-1)
local cM=ai(#aY,math.ceil((cp+aB)/i)+2)
for cN=cq,cM do
if not a4[cN]then
a4[cN]=true
bo(cN)end end end
local co
local function cp(cq)
for cM,cN in ipairs(aQ)do
cN:Destroy()end
table.clear(aQ)
table.clear(aY)
table.clear(a4)
table.clear(be)
local cM=cq and cq~=""and cq:lower()or nil
for cN,cO in ipairs(L)do
if not cM or cO.Label:lower():find(cM,1,true)then
aj(aY,cO)end end
V.CanvasSize=c(0,#aY*i)
b2()
if#aY==0 and not co then
co=f(aq(V,{FontFace=av,TextSize=13,TextXAlignment=ao.Center,Size=d(1,0,0,i),ZIndex=4}),{TextColor3="TextMuted"})end
if co then
co.Visible,co.Text=#aY==0,cM and"Nothing found"or"Nothing here yet"end end
V:GetPropertyChangedSignal"CanvasPosition":Connect(b2)
cp(nil)
if U then
U:GetPropertyChangedSignal"Text":Connect(function()
W.Visible,_=false,nil
Z(0)
cp(U.Text)end)end
if Q>0 then
local function cq(cM,cN,cO)
local cP=f(a("TextButton",{Name=cM,Text=cM,AutoButtonColor=false,BackgroundTransparency=.88,BorderSizePixel=0,TextSize=12,AnchorPoint=ab(cN,1),Position=d(cN,6-12*cN,1,-6),Size=d(.5,-9,0,Q-8),ZIndex=4},T),{TextColor3="TextPrimary",BackgroundColor3="LensTint",FontFace=aV.Bold.FontFace})
al(cP,8)
f(a("UIStroke",{ApplyStrokeMode=Enum.ApplyStrokeMode.Border,Transparency=.6},cP),{Color="Rim"})
cP.MouseEnter:Connect(function()
ac(cP,h.Hover,{BackgroundTransparency=.78})end)
cP.MouseLeave:Connect(function()
ac(cP,h.Leave,{BackgroundTransparency=.88})end)
aR(cP)
cP.MouseButton1Click:Connect(cO)end
local function cM(cN)
local cO=false
for cP,cQ in ipairs(aY)do
if u(cQ.Key)~=cN and not p.DisabledValues[cQ.Key]then
p.Value[cQ.Key],cO=cN or nil,true end end
if cO then
I()end end
cq("Pick all",0,function()
cM(true)end)
cq("Clear",1,function()
cM(false)end)end
ac(z,h.Hover,{Transparency=.35})
B(true)
local cq=h.Pour(o,T,y,P,S)
o:OpenPopup(cq.Shell,function()
J,H=false,nil
ac(z,h.Leave,{Transparency=p.Disabled and.9 or.78})
B(false)
cq.Close()end)end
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
function p:AddValues(M)
local N=table.clone(p.Values)
for O,P in pairs(typeof(M)=="table"and M or{M})do
if typeof(O)=="number"then
aj(N,P)else
N[O]=P end end
p:SetValues(N)end
function p:SetDisabledValues(M)
p.DisabledValues=L(M)
if J then
o:ClosePopup()end end
function p:GetActiveValues()
if not p.Multi then
return p.Value~=nil and 1 or 0 end
local M={}
for N in pairs(p.Value)do
aj(M,N)end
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
r,p.Visible=M,M
if w then
w.Visible=M end end
local M=n.Default
if typeof(M)=="number"and#p.Values>0 and p.Values[M]~=nil then
M=p.Values[M]end
p.Value=if p.Multi then L(M)else M
p.DisabledValues=L(n.DisabledValues or{})
if p.SpecialType then
e:GiveSignal(aT.PlayerAdded:Connect(G))
e:GiveSignal(aT.PlayerRemoving:Connect(G))end
local N=self
self:Mount(function()
w=a("Frame",{Name="Dropdown",BackgroundTransparency=1,Size=d(1,0,0,s and 54 or 32),LayoutOrder=q,Visible=r})
if s then
x=f(aq(w,{Text=p.Text,FontFace=av,TextSize=13,Size=d(1,0,0,18)}),{TextColor3="TextSecondary"})end
y=a("TextButton",{Name="Field",Text="",AutoButtonColor=false,AnchorPoint=ab(0,1),Position=d(0,0,1,0),Size=d(1,0,0,32),ZIndex=2},w)
z=ba(y,9)
A=aq(y,{FontFace=av,TextSize=13,Position=c(12,0),Size=d(1,-40,1,0),ZIndex=3})
local O
B,O=b_(y,3)
y.MouseButton1Click:Connect(function()
if J then
o:ClosePopup()else
K()end end)
y.MouseEnter:Connect(function()
if not J and not p.Disabled then
ac(z,h.Hover,{Transparency=.6})end
local P=p.Disabled and n.DisabledTooltip or p.Tooltip
if P and P~=""then
o:ShowTooltip(y,P)end end)
y.MouseLeave:Connect(function()
if not J and not p.Disabled then
ac(z,h.Leave,{Transparency=.78})end
o:HideTooltip(y)end)
local function P()
local Q,R=0,"Nothing yet"
for S,T in ipairs(t())do
if#T.Label>Q then
Q,R=#T.Label,T.Label end end
if p.Multi then
R="10 picked"end
return az(R,13,Enum.Font.GothamMedium)*1.06+46 end
if s then
local Q=ck(N,w,x,y,32,P)
C=function()
E=Q()or E
G()end end
if p.Multi then
N.Host:Track(y,function(Q)
if y:FindFirstChildOfClass"UIScale"then
return function()end end
E=Q
return G end)
am.Bind(A,function()
if E>0 then
G()end end)end
G()
f(A,{TextColor3=function()
return A.Text==(n.Placeholder or"Select...")and g.TextMuted or g.TextPrimary end})
local Q=cD(y,z,p,A)
function D()
Q()
if O:IsA"ImageLabel"then
O.ImageTransparency=p.Disabled and.5 or 0 end end
if p.Disabled then
D()end
w.Parent,p.Holder=N.Frame,w end)
if m then
e.Options[m]=p end
return p end end
do
function aC:AddInput(i,j)
j=j or{}
local k=self.W
local l=self:Control{Type="Input",Value=tostring(j.Default or""),Numeric=j.Numeric==true,Finished=j.Finished==true,MaxLength=j.MaxLength,Text=j.Text,Disabled=j.Disabled==true,Tooltip=j.Tooltip,Callback=j.Callback,Changed=nil}
local m,n,o=self:NextOrder(),j.Visible~=false,j.Text~=nil
l.Visible=n
local p=l.Value
local q,r,s,t,u,v
local w=false
local x
local function y()
if s then
s.Text=string.format("%d/%d",utf8.len(u.Text)or#u.Text,l.MaxLength)end end
local function z(A)
l.Value=A
e:SafeCallback(l.Callback,A)
e:SafeCallback(l.Changed,A)
e:UpdateDependencyBoxes()end
self:Mount(function()
q=a("Frame",{Name="Input",BackgroundTransparency=1,Size=d(1,0,0,o and 56 or 34),LayoutOrder=m,Visible=n})
if o then
r=f(aq(q,{Text=l.Text,FontFace=av,TextSize=13,Size=d(1,-50,0,18)}),{TextColor3="TextSecondary"})end
if l.MaxLength then
s=f(aq(q,{TextSize=11,FontFace=av,TextXAlignment=ao.Right,AnchorPoint=ab(1,0),Position=d(1,0,0,0),Size=c(50,18)}),{TextColor3="TextMuted"})end
t=a("Frame",{Name="Field",AnchorPoint=ab(0,1),Position=d(0,0,1,0),Size=d(1,0,0,34),ClipsDescendants=true,ZIndex=2},q)
local A=ba(t,9)
u=f(a("TextBox",{BackgroundTransparency=1,Position=c(12,0),Size=d(1,-24,1,0),Text=p,PlaceholderText=j.Placeholder or"",TextSize=13,FontFace=av,TextXAlignment=ao.Left,TextTruncate=Enum.TextTruncate.AtEnd,ClearTextOnFocus=j.ClearTextOnFocus==true,ZIndex=3},t),{TextColor3="TextPrimary",PlaceholderColor3="TextMuted",FontFace=aV.Medium.FontFace})
aR(u)
local B=cD(t,A,l,u)
function x()
u.TextEditable=not l.Disabled
B()end
local C
local function D()
C=C or bv(at.Quick,.35,0,function(E)
t.Position=d(t.AnchorPoint.X,af(E+.5),1,0)end,.4)
C.velocity=-200
ak.Wake(C)end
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
ac(A,h.Hover,{Transparency=.1,Color=g.Accent})end)
u.FocusLost:Connect(function(E)
ac(A,h.Leave,{Transparency=.78,Color=by()})
if l.Finished and E and u.Text~=l.Value then
z(u.Text)end end)
b0(k,t,function()
if l.Disabled and j.DisabledTooltip then
return j.DisabledTooltip end
return l.Tooltip end)
y()
if l.Disabled then
x()end
if o and not l.MaxLength then
v=ck(self,q,r,t,32,function()
return ad(110,az(j.Placeholder or"",13,Enum.Font.GothamMedium)+28)end)end
q.Parent,l.Holder=self.Frame,q end)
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
n,l.Visible=A,A
if q then
q.Visible=A end end
if i then
e.Options[i]=l end
return l end end
local cM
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
local v=a("Frame",{BackgroundTransparency=1,Size=d(1,0,0,m.Row),ZIndex=3},s)
local w=a("Frame",{Name="Cap",AnchorPoint=ab(0,.5),Position=d(0,0,.5,0),BorderSizePixel=0,ZIndex=3},v)
al(w,6)
local x=a("UIStroke",{},w)
local y=aq(w,{TextSize=12,TextXAlignment=ao.Center,TextTruncate=Enum.TextTruncate.None,Size=ag(1,1),ZIndex=4})
local z=aq(v,{FontFace=av,TextSize=13,ZIndex=3})
local A=aq(v,{FontFace=av,TextSize=12,TextXAlignment=ao.Right,TextTruncate=Enum.TextTruncate.None,AnchorPoint=ab(1,0),Position=ag(1,0),Size=d(0,50,1,0),ZIndex=3})
local B={Row=v,Cap=w,Rim=x,Key=y,Label=z,Mode=A,Paint=aE()}
local C={}
function B.Glide(D,E,F)
local G=C[D]or{}
if G[E]==F then
return end
if G[E]==nil then
D[E]=F else
ac(D,h.Hover,{[E]=F})end
G[E],C[D]=F,G end
n[t]=B
return B end
local function s()
p=false
local t=rawget(e,"KeybindFrame")
if not t then
o=true end
if e.Unloaded or not t or not t:FindFirstChild"Rows"then
return end
if not t.Visible then
o=true
return end
o=false
local u=t.Rows
local v,w,x,y,z={},0,0,27,0
for A,B in ipairs(i)do
if not B.NoUI and B.Value~="None"then
v[B]=bS(B.Value)
y=ad(y,az(v[B],12,Enum.Font.GothamBold)+14)
z=ad(z,az(B.Text,13,Enum.Font.GothamMedium)*1.06)end end
for A,B in ipairs(i)do
if v[B]then
w+=1
local C=B:GetState()
if C then
x+=1 end
local D=r(u,B)
local E,F=D.Paint,D.Glide
E(D.Row,"Position",c(0,(w-1)*m.Row))
E(D.Cap,"Size",c(y,24))
F(D.Cap,"BackgroundColor3",C and g.Accent or g.LensTint)
F(D.Cap,"BackgroundTransparency",C and 0 or.88)
E(D.Rim,"Color",g.Rim)
F(D.Rim,"Transparency",C and.4 or.7)
E(D.Key,"Text",v[B])
F(D.Key,"TextColor3",C and aD()or g.TextSecondary)
E(D.Label,"Position",c(y+10,0))
E(D.Label,"Size",d(1,-y-62,1,0))
E(D.Label,"Text",B.Text)
F(D.Label,"TextColor3",C and g.TextPrimary or g.TextSecondary)
E(D.Mode,"Text",if C then"On"elseif B.Mode=="Toggle"then"Off"else B.Mode)
F(D.Mode,"TextColor3",C and a8()or g.TextMuted)end end
for A,B in pairs(n)do
if not v[A]then
B.Row:Destroy()
n[A]=nil end end
q.Paint(q.Count,"Text",x>0 and x.." on"or"")
q.Resize(ae(math.ceil(m.Pad*2+y+z+64),m.Width,m.MaxWidth),m.Head+w*m.Row+(w>0 and m.Foot or 0))end
function e:UpdateKeybindFrame()
if p then
return end
p=true
task.defer(s)end
function cM(t)
local u=aE()
local v=a("Frame",{Name="Keybinds",BackgroundTransparency=1,Position=d(0,0,.4,0),Size=c(m.Width,m.Head),Visible=false,ZIndex=150},t)
local w=a("TextButton",{Name="Body",Text="",AutoButtonColor=false,BackgroundColor3=an(1,1,1),BorderSizePixel=0},v)
al(w,m.Radius)
f(a("UIGradient",{Rotation=90},w),{Color=bW})
f(a("UIStroke",{ApplyStrokeMode=Enum.ApplyStrokeMode.Border},w),{Color="Rim",Transparency=a9})
bw(w,m.Radius,.8,2)
local x=bk(w,21,"ShadowTransparency",0)
x.Parent=v
local y={bz(v,2),bz(v,2)}
local z=aF(v,"keyboard",nil,17,3)
if z then
z.Position=c(25,22)
f(z,{ImageColor3="TextMuted"})end
f(aq(v,{Text="Keybinds",TextSize=14,Position=c(z and 42 or m.Pad,12),Size=d(1,-110,0,20),ZIndex=3}),{TextColor3="TextPrimary"})
local A=f(aq(v,{FontFace=av,TextSize=12,Text="",TextXAlignment=ao.Right,AnchorPoint=ab(1,0),Position=d(1,-m.Pad,0,12),Size=c(60,20),ZIndex=3}),{TextColor3="TextMuted"})
a("Frame",{Name="Rows",BackgroundTransparency=1,Position=c(m.Pad,m.Head),Size=d(1,-m.Pad*2,1,-m.Head),ZIndex=3},v)
local B,C=Vector2.zero,ab(m.Width,m.Head)
local D={x=0,y=0,vx=0,vy=0,toX=0,toY=0,Whole=true,join=m.Join,side=aL}
local E
local function F()
B=t.AbsoluteSize
local G=D.side
D.toX,D.toY=ae(D.toX,0,ad(0,B.X-C.X)),ae(D.toY,0,ad(0,B.Y-C.Y))
local H=m.Join+4
if G==aL or G==aX then
D.toX=G==aL and 0 or B.X-C.X
D.toY=ae(D.toY,H,ad(H,B.Y-C.Y-H))elseif G then
D.toY=G==a1 and 0 or B.Y-C.Y
D.toX=ae(D.toX,H,ad(H,B.X-C.X-H))end end
function D:Step(G)
local H=ah(self.toX-self.x)+ah(self.toY-self.y)>.3 or ah(self.vx)+ah(self.vy)>6
local I=self.held and at.Quick or at.Glide
if H then
self.x,self.vx=ak.Solve(self.x,self.vx,self.toX,I,1,G)
self.y,self.vy=ak.Solve(self.y,self.vy,self.toY,I,1,G)else
self.x,self.y,self.vx,self.vy=self.toX,self.toY,0,0 end
local J=self.side and m.Join or 0
if ah(J-self.join)>.3 then
self.join+=(J-self.join)*(1-math.exp(-22*G))
H=true else
self.join=J end
return H end
function D:Render()
local G,H,I=af(self.x+.5),af(self.y+.5),self.side
E=c(G,H)
u(v,"Position",E)
local J=m.Radius+1
local K=I==aL and G+J or 0
local L=I==a1 and H+J or 0
local M=I==aX and B.X-G-C.X+J or 0
local N=I==bm and B.Y-H-C.Y+J or 0
u(w,"Position",c(-K,-L))
u(w,"Size",d(1,K+M,1,L+N))
u(x,"Position",d(.5,(M-K)/2,.5,(N-L)/2))
u(x,"Size",d(1,K+M+42,1,L+N+42))
local O=af(self.join+.5)
if I then
for P,Q in ipairs(y)do
Q.Place(u,I,P==2,O,I==aL and-G or 0,I==a1 and-H or 0,I==aX and B.X-G or C.X,I==bm and B.Y-H or C.Y,C.Y)end else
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
C=ab(H,I)
u(v,"Size",c(H,I))
if D.side==aX then
D.toX-=H-J.X elseif D.side==bm then
D.toY-=I-J.Y end
G()end}
local function H(I,J,K)
local L={J,B.X-I-C.X,B.Y-J-C.Y,I}
local M=aL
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
u=aE()
G()end)
t:GetPropertyChangedSignal"AbsoluteSize":Connect(function()
if not v.Visible then
return end
local I=B
if D.side==aL or D.side==aX then
D.toY*=t.AbsoluteSize.Y/ad(1,I.Y)end
G()end)
w.InputBegan:Connect(function(I)
if not aK(I)then
return end
local J,K,L=I.Position,D.x,D.y
local M=false
D.toX,D.toY,D.vx,D.vy=K,L,0,0
aO(I,function(N)
local O=N-J
if not M and ab(O.X,O.Y).Magnitude<aa.TapSlop then
return end
M,D.held=true,true
local P,Q,R=D.side,D.toX,D.toY
local S=H(K+O.X,L+O.Y,D.side and 44 or 22)
if S~=D.side then
if S==nil or D.side==nil then
ar"Tick"end
D.side,D.join=S,0 end
D.toX,D.toY=K+O.X,L+O.Y
F()
if S==P then
D.x,D.y=D.x+D.toX-Q,D.y+D.toY-R end
ak.Wake(D)end,function(N)
D.held=false
if not M then
return end
local O=D.side
D.vx,D.vy=O~=aL and O~=aX and N.X or 0,O~=a1 and O~=bm and N.Y or 0
local P=1/math.sqrt(at.Glide)
D.toX,D.toY=D.toX+D.vx*P,D.toY+D.vy*P
D.side=O or H(D.toX,D.toY,22)
if D.side~=O then
D.join=0 end
F()
ak.Wake(D)end)end)
F()
D.toY=B.Y*.4
G()
return v end
bH.KeyPicker=function(t,u,v,w,x)
x=x or{}
local y,z=t.W,t.Host
local A=x.Default
if typeof(A)=="EnumItem"then
A=A.Name end
local B=t:Control{Type="KeyPicker",Value=A or"None",Mode=x.Mode or"Toggle",Modes=x.Modes or{"Always","Toggle","Hold"},Text=x.Text or(v and v.Text)or tostring(w),NoUI=x.NoUI==true,SyncToggleState=x.SyncToggleState==true,Callback=x.Callback,ChangedCallback=x.ChangedCallback,Toggled=false,Changed=nil,Clicked=nil}
local C,D
local E,F
local G,H=false,false
local I=aE()
local function J()
if not C then
return end
local K=G and"..."or bS(B.Value)
local L=not G and B.Value~="None"and B.Mode~="Toggle"and" "..tostring(B.Mode):lower()or""
I(C,"Text",(K:gsub("[<>&]",{["<"]="&lt;",[">"]="&gt;",["&"]="&amp;"}))..(L~=""and'<font transparency="0.4">'..L.."</font>"or""))
I(C,"Size",c(ad(32,az(K..L,11,Enum.Font.GothamBold)+16),24))
D.Color,D.Transparency=G and g.Accent or g.Rim,G and.05 or.55
if E then
F()end end
local function K()
if not C or not z:Seen()then
return end
ac(C,h.Press,{BackgroundTransparency=.5})
as(.1,function()
ac(C,h.Enter,{BackgroundTransparency=.84})end)end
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
aj(P,R)end end
for Q,R in ipairs(B.Modes)do
if not table.find(P,R)then
aj(P,R)end end
local Q=#P>1
local R,S=236,Q and 206 or 164
local T=a("Frame",{Name="KeyCard",Size=c(R,0),ClipsDescendants=true})
bl(T,12,30)
local function U(V,W,X,Y)
return f(aq(T,{FontFace=av,TextSize=W,TextXAlignment=Y or ao.Center,Position=c(14,V),Size=d(1,-28,0,16),ZIndex=3}),{TextColor3=X})end
local function V(W,X,Y,Z,_)
local aB=f(a(X,{Name=W,BorderSizePixel=0,Position=c(12,Y),Size=d(1,-24,0,Z),ZIndex=2},T),{BackgroundColor3="Field",BackgroundTransparency=b9})
al(aB,_)
return aB end
U(13,13,"TextPrimary",ao.Left).Text=B.Text
local W=V("Well","TextButton",40,56,10)
W.Text,W.AutoButtonColor="",false
local X=a("UIStroke",{ApplyStrokeMode=Enum.ApplyStrokeMode.Border},W)
local Y=b.Grain(W,3,198,45,328,b.ENDS,{ImageColor3="Accent"})
if Y then
Y.AnchorPoint,Y.Position=ab(.5,.5),ag(.5,.5)end
local Z=f(aq(W,{Name="Key",TextSize=16,TextXAlignment=ao.Center,AnchorPoint=ab(.5,.5),Position=ag(.5,.5),BorderSizePixel=0,ZIndex=4}),{BackgroundColor3="Accent"})
al(Z,9)
W.MouseButton1Click:Connect(function()
L(not G)end)
local _=U(102,11,"TextMuted")
local aB,aQ=nil,{}
if Q then
local aY=V("Modes","Frame",130,32,9)
aB=f(a("Frame",{Name="Lens",BorderSizePixel=0,BackgroundTransparency=.72,Size=d(1/#P,-6,1,-6),ZIndex=3},aY),{BackgroundColor3="Accent"})
al(aB,7)
for a4,be in ipairs(P)do
local bo=f(a("TextButton",{Text=tostring(be),AutoButtonColor=false,BackgroundTransparency=1,TextSize=12,TextTruncate=Enum.TextTruncate.AtEnd,Position=ag((a4-1)/#P,0),Size=ag(1/#P,1),ZIndex=4},aY),aV.Bold)
aR(bo)
aQ[be]=bo
bo.MouseButton1Click:Connect(function()
B.Mode,B.Toggled=be,false
J()
e:UpdateKeybindFrame()end)end end
local aY=U(Q and 172 or 130,11,"TextMuted")
E=T
function F()
local a4=G and"Press a key"or bS(B.Value)
I(Z,"Text",a4)
Z.TextColor3=G and g.TextPrimary or aD()
Z.BackgroundTransparency=G and 1 or 0
I(Z,"Size",c(ae(az(a4,16,Enum.Font.GothamBold)+22,38,R-40),36))
X.Color,X.Transparency=G and g.Accent or by(),G and.1 or.78
if Y then
Y.ImageTransparency=G and b.Faint(.1)or.75 end
_.Text=if not G then(e.IsMobile and"Tap"or"Click").." the key to change it"elseif e.IsMobile then"Needs a keyboard"else"Esc cancels, Backspace clears it"
local be=table.find(P,B.Mode)
if aB then
local bo=d(((be or 1)-1)/#P,3,0,3)
if aB.Visible and aB.Parent.AbsoluteSize.Y>0 and be then
ac(aB,h.Move,{Position=bo})else
aB.Position=bo end
aB.Visible=be~=nil end
for bo,b2 in pairs(aQ)do
b2.TextColor3=bo==B.Mode and g.TextPrimary or g.TextMuted end
aY.Text=M[B.Mode]or aB and""or tostring(B.Mode)end
L(O)
y:PlacePopup(T,C,8,S,true)
local a4=h.Pour(y,T,C,R,S)
y:OpenPopup(a4.Shell,function()
E=nil
L(false)
a4.Close()end)end
local function O(P)
C=f(a("TextButton",{Name="Keycap",Text="",RichText=true,AutoButtonColor=false,BackgroundTransparency=.84,BorderSizePixel=0,TextSize=11,Visible=not(e.IsMobile and v and v.Type=="Toggle"),LayoutOrder=500,ZIndex=4},P),{BackgroundColor3="LensTint",TextColor3="TextPrimary",FontFace=aV.Bold.FontFace})
aR(C)
al(C,7)
D=f(a("UIStroke",{ApplyStrokeMode=Enum.ApplyStrokeMode.Border,Transparency=.55},C),{Color="Rim"})
am.Bind(C,J)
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
e:SafeCallback(B.Callback,Q)
e:SafeCallback(B.Clicked,Q)
e:UpdateKeybindFrame()end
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
e:SafeCallback(B.ChangedCallback,B.Value)
e:SafeCallback(B.Changed,B.Value)
if e._changed then
e._changed()end
e:UpdateKeybindFrame()end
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
if aG:GetFocusedTextBox()then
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
e:GiveSignal(aG.InputBegan:Connect(function(Q)
local R=l(Q)
if not R then
return end
for S,T in ipairs(table.clone(i))do
if T.Value==R or T._listening()then
task.spawn(T._began,R,Q)end end end))
e:GiveSignal(aG.InputEnded:Connect(function(Q)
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
aj(i,B)
e:UpdateKeybindFrame()
if w then
e.Options[w]=B end
return B end end
local co
do
local i=232
local j=i-24
local k=143
local l=16
function co()
local m={}
for n=0,6 do
aj(m,ColorSequenceKeypoint.new(n/6,Color3.fromHSV(n/6,1,1)))end
return ColorSequence.new(m)end
local function m(n)
local o=cb(n,14,4,6)
o.Size,o.Position=c(8,14),ag(0,.5)
return o end
local function n(o,p,q,r,s)
local t=a("UIScale",{Scale=1},p)
bU(o,function(u,v)
ac(t,h.Enter,{Scale=1.2})
return q()end,r,function()
ac(t,h.Leave,{Scale=1})end,s)end
bH.ColorPicker=function(o,p,q,r,s)
s=s or{}
local t=o.W
local u=o:Control{Type="ColorPicker",Value=s.Default or an(1,1,1),Transparency=s.Transparency,Title=s.Title or(q and q.Text)or tostring(r),Callback=s.Callback,Changed=nil}
local v,w,x=u.Value:ToHSV()
local y,z,A
o:Mount(function()
y=a("TextButton",{Name="ColorOrb",Text="",AutoButtonColor=false,BackgroundTransparency=1,Size=c(22,22),LayoutOrder=600,ZIndex=4},p())
z=a("Frame",{AnchorPoint=ab(.5,.5),Position=ag(.5,.5),Size=c(18,18),BackgroundColor3=u.Value,BorderSizePixel=0,ZIndex=4},y)
al(z,6)
f(a("UIStroke",{Thickness=1.5,Transparency=.35},z),{Color="Rim"})
a("UIGradient",{Rotation=90,Color=ColorSequence.new(an(1,1,1),Color3.fromRGB(214,214,222))},z)
local B=a("UIScale",{Scale=1},z)
y.MouseEnter:Connect(function()
ac(B,h.Enter,{Scale=1.12})end)
y.MouseLeave:Connect(function()
ac(B,h.Leave,{Scale=1})end)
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
B.Cursor.Position=ag(w,1-x)
B.HueThumb.Position=d(v,7-14*v,.5,0)
B.Preview.BackgroundColor3=u.Value
if B.AlphaThumb then
B.AlphaThumb.Position=d(u.Transparency or 0,7-14*(u.Transparency or 0),.5,0)
B.AlphaGradient.Color=ColorSequence.new(u.Value)end
if not B.Hex:IsFocused()then
B.Hex.Text="#"..u.Value:ToHex():upper()end end
local function D()
u.Value=Color3.fromHSV(v,w,x)
C()
e:SafeCallback(u.Callback,u.Value)
e:SafeCallback(u.Changed,u.Value)
if e._changed then
e._changed()end end
function A()
o.Host:Build()
local E=u.Transparency~=nil
local F=12+18+8+k+12+l+(E and l+8 or 0)+12+30+12
local G=a("Frame",{Name="ColorPanel",Size=c(i,0),ClipsDescendants=true},nil)
bl(G,12,30)
t:PlacePopup(G,y,8,F)
f(aq(G,{Text=u.Title,TextSize=12,Position=c(12,12),Size=d(1,-42,0,18),ZIndex=2}),{TextColor3="TextPrimary"})
c3(G,t)
local H=38
local I=a("Frame",{Position=c(12,H),Size=c(j,k),BorderSizePixel=0,ZIndex=2},G)
al(I,8)
local J=a("Frame",{Size=ag(1,1),BackgroundColor3=an(1,1,1),BorderSizePixel=0,ZIndex=3},I)
al(J,8)
a("UIGradient",{Transparency=NumberSequence.new(0,1)},J)
local K=a("Frame",{Size=ag(1,1),BackgroundColor3=an(0,0,0),BorderSizePixel=0,ZIndex=4},I)
al(K,8)
a("UIGradient",{Rotation=90,Transparency=NumberSequence.new(1,0)},K)
b.Cells(I,16,11,5,8)
local L=a("Frame",{AnchorPoint=ab(.5,.5),Size=c(20,20),BorderSizePixel=0,ZIndex=6},I)
al(L,7)
a("UIStroke",{Color=an(1,1,1),Thickness=3},L)
H+=k+12
local M=a("Frame",{Position=c(12,H),Size=c(j,l),BackgroundColor3=an(1,1,1),BorderSizePixel=0,ZIndex=2},G)
al(M,7)
a("UIGradient",{Color=co()},M)
b.Cells(M,26,2,3,7)
local N=m(M)
H+=l+8
local O,P
if E then
local Q=a("Frame",{Position=c(12,H),Size=c(j,l),ZIndex=2},G)
ba(Q,7)
local R=a("Frame",{Size=ag(1,1),BackgroundColor3=an(1,1,1),BorderSizePixel=0,ZIndex=3},Q)
al(R,7)
P=a("UIGradient",{Color=ColorSequence.new(u.Value),Transparency=NumberSequence.new(0,1)},R)
b.Cells(R,26,2,4,7)
O=m(Q)
n(Q,O,function()
return u.Transparency end,function(S)
u.Transparency=S
D()end,7)
H+=l+8 end
H+=4
local Q=a("Frame",{Position=c(12,H+2),Size=c(26,26),BackgroundColor3=u.Value,BorderSizePixel=0,ZIndex=2},G)
al(Q,8)
f(a("UIStroke",{Transparency=.4},Q),{Color="Rim"})
local R=a("Frame",{Position=c(46,H),Size=c(j-34,30),ZIndex=2},G)
ba(R,8)
local S=f(a("TextBox",{BackgroundTransparency=1,Position=c(10,0),Size=d(1,-20,1,0),FontFace=bL,TextSize=13,TextXAlignment=ao.Left,ClearTextOnFocus=false,ZIndex=3},R),{TextColor3="TextPrimary"})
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
local T=h.Pour(t,G,y,i,F,true)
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
e.Options[r]=u end
return u end end
local aQ,bo,a4,aY
do
local i=aS*bZ+26
local j=4
local k=1.2
local l={success={"check","Accent"},warning={"triangle-alert","Warning"},error={"circle-x","Danger"},info={"info","Accent"}}
a4,aY={},{}
local function m()
if aQ and aQ.Parent then
return aQ end
local n=e.ScreenGui
if not n then
if bo and bo.Parent then
n=bo else
n=a("ScreenGui",{Name="FishyUINotifications",ResetOnSpawn=false,IgnoreGuiInset=true,DisplayOrder=1001},nil)
bV(n)
bo=n end end
aQ=a("Frame",{Name="Notifications",BackgroundTransparency=1,ZIndex=300},n)
a("UIListLayout",{Padding=ap(0,8),SortOrder=Enum.SortOrder.LayoutOrder},aQ)
return aQ end
local function n()
local o=e.IsMobile and e.Window and e.Window._W
if not(o and o.Shape=="side"and o.Holder.Visible and not o.Customizing)then
return nil end
local p,q=o.Holder.AbsolutePosition.X+o.Holder.AbsoluteSize.X,o.Holder.AbsolutePosition.Y-e.ScreenGui.AbsolutePosition.Y
return p>i+120 and p<e.ScreenGui.AbsolutePosition.X+aW().X+40 and q<aW().Y/2 and o or nil end
local function o()
local p=e.IsMobile and e.Window and e.Window._W
if p and p.Shape=="side"and p.Holder.Visible and not p.Customizing then
return 1 end
return p and p.Shape=="up"and p.Holder.Visible and 2 or j end
local function p(q)
local r=n()
if r then
local s=r.Holder.AbsolutePosition-e.ScreenGui.AbsolutePosition
q.AnchorPoint,q.Size=ab(1,0),d(0,i,1,-8)
q.Position=c(s.X+r.Holder.AbsoluteSize.X-aa.HeaderReserve*r.Scale.Scale-4,s.Y+5)
q.UIListLayout.VerticalAlignment=Enum.VerticalAlignment.Top
return.5,true end
local s=if e.NotifySide=="Left"then 0 else 1
local t=not e.IsMobile
if not t then
s=.5 end
local u=e.Window and e.Window._W
local v=if t and u and u.PillBeside(s==0 and aL or aX,330)then 60 else 16
q.AnchorPoint=ab(s,t and 1 or 0)
q.Size=d(0,i,1,t and-32 or-(bp:GetGuiInset().Y+20))
q.Position=d(s,v*(1-2*s),t and 1 or 0,t and-16 or bp:GetGuiInset().Y+4)
q.UIListLayout.VerticalAlignment=t and Enum.VerticalAlignment.Bottom or Enum.VerticalAlignment.Top
return s end
local function q()
local r=a4[1]
for s,t in ipairs(a4)do
if t._lifetime<=60 then
r=t
break end end
if r and r._hurry then
r._hurry()end end
local r=0
local function s(t,u,v,w)
local x=m()
local y,z=p(x)
local A=y==.5 and c(0,-160)or c((y*2-1)*(i+40),0)
local B=l[tostring(u.Type):lower()]
local C=if B and B[2]~="Accent"then g[B[2]]else a8()
r+=1
local D=a("Frame",{Name="Toast",BackgroundTransparency=1,Size=d(1,0,0,0),LayoutOrder=r},x)
local E=a("TextButton",{Text="",AutoButtonColor=false,Size=d(1,0,0,0),AutomaticSize=Enum.AutomaticSize.Y,Position=A,BackgroundColor3=an(1,1,1),BorderSizePixel=0,ZIndex=2},D)
al(E,14)
a("UIGradient",{Rotation=90,Color=bW()},E)
a("UIStroke",{ApplyStrokeMode=Enum.ApplyStrokeMode.Border,Color=g.Rim,Transparency=a9()},E)
bw(E,14,.8,3)
local F=aF(E,u.Icon,nil,19,5)or aF(E,B and B[1],not B and tostring((u.Title or"")~=""and u.Title or u.Description)or nil,19,5)or aF(E,"bell",nil,19,5)
if F then
local G=a("Frame",{Name="Plate",Position=c(z and 8 or 13,z and 6 or 13),Size=c(z and 28 or 36,z and 28 or 36),BackgroundColor3=C,BackgroundTransparency=.82,BorderSizePixel=0,ZIndex=4},E)
al(G,z and 8 or 10)
F.Position,F.ImageColor3,F.Parent=ag(.5,.5),C,G end
local G=a("Frame",{Name="Body",BackgroundTransparency=1,Size=d(1,0,0,0),AutomaticSize=Enum.AutomaticSize.Y,ZIndex=3},E)
local H=a("UIPadding",{PaddingLeft=ap(0,if not F then 14 elseif z then 46 else 60),PaddingRight=ap(0,14)},G)
a("UIListLayout",{Padding=ap(0,1),SortOrder=Enum.SortOrder.LayoutOrder},G)
local I,J
local function K()
local L,M=u.Title and u.Title~="",u.Description and u.Description~=""
H.PaddingTop=ap(0,if z then(L and 4 or 12)elseif L then 13 else 22)
H.PaddingBottom=ap(0,if z then(L and 11 or 18)elseif L then 22 else 32)
if L then
I=I or aq(G,{TextSize=z and 13 or 14,TextColor3=g.TextPrimary,LayoutOrder=1,ZIndex=3})
I.Text,I.Size=tostring(u.Title),d(1,0,0,if M then(z and 16 or 18)elseif z then 32 else 36)end
if M then
J=J or aq(G,{FontFace=av,TextSize=z and 12 or 13,RichText=true,TextColor3=g.TextSecondary,TextWrapped=true,TextTruncate=Enum.TextTruncate.None,TextYAlignment=Enum.TextYAlignment.Top,Size=d(1,0,0,0),AutomaticSize=Enum.AutomaticSize.Y,LayoutOrder=2,ZIndex=3})
J.Text=tostring(u.Description)end
if I then
I.Visible=L end
if J then
J.Visible=M end end
K()
local L,M=cK(E,C,4)
L.AnchorPoint,L.Position=ab(0,1),d(0,13,1,z and-4 or-9)
local N=false
local O,P=os.clock(),false
local Q,R,S=aS,ae(v/aS,0,86400),nil
aj(a4,w)
local T,U=tonumber(u.Steps),nil
w._lifetime=T and math.huge or v
local function V()
if not N then
ac(D,h.Move,{Size=d(1,0,0,E.AbsoluteSize.Y)})end end
w._changed=function()
if N then
return end
K()
task.defer(V)
if T then
local W=ae((tonumber(u.Step)or 0)/ad(1,T),0,1)
M(af(aS*W+.5))
if W==1 and not w._done then
w._done=true
S=as(ai(v,4),function()
w:Destroy()end)end end end
function w:Destroy()
if N then
return end
N=true
local W=table.find(a4,w)
if W then
table.remove(a4,W)end
if S then
pcall(task.cancel,S)end
ac(E,h.Leave,{Position=A})
as(h.Exit.Time,function()
ac(D,h.Move,{Size=d(1,0,0,0)})
local X=table.remove(aY,1)
if X then
X()end
if#aY>0 then
q()end
as(h.Move.Time,function()
D:Destroy()end)end)end
task.defer(function()
if N then
return end
V()
U=ac(E,h.Move,{Position=d()})
local function W()
if T then
return end
S=as(R,function()
Q-=1
M(ad(0,Q))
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
R=ai(R,ad(.05,k-(os.clock()-O))/Q)
W()end
if#aY>0 then
q()end end)
E.InputBegan:Connect(function(W)
if not aK(W)or N then
return end
local X,Y=W.Position,ab(math.sign(A.X.Offset),math.sign(A.Y.Offset))
local Z,_=0,false
aO(W,function(aB)
if N then
return end
local be=aB-X
_=_ or ab(be.X,be.Y).Magnitude>aa.TapSlop
if not _ then
return end
Z=be.X*Y.X+be.Y*Y.Y
if Z<0 then
Z=Z/(1-Z/24)end
if U then
U:Cancel()end
E.Position=c(af(Z*Y.X+.5),af(Z*Y.Y+.5))end,function(aB,be)
if N or be and not _ then
return end
if not _ or not be and(Z>90 or Z>8 and aB:Dot(Y)>500)then
return w:Destroy()end
U=ac(E,h.Move,{Position=d()})end)end)end
function e:Notify(t,u)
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
if#a4<o()and#aY==0 then
s(self,t,v,w)
return w end
local function y()
s(self,t,v,w)end
aj(aY,y)
function w:Destroy()
local z=table.find(aY,y)
if z then
table.remove(aY,z)end end
q()
return w end
function e:SetNotifySide(t)
self.NotifySide=t
if aQ and aQ.Parent then
p(aQ)end end end
local b2,cp,aB=420,16,14
local be=24
local cN,cq
do
local i,j=an(1,1,1),an()
local k,l,m=.88,.85,(be-1)/be
local function n(o,p)
if o>=m then
return an(1-p,1-p,1-p)end
local q=ae(o/m,0,.9999)
if p<.5 then
return Color3.fromHSV(q,1-k*(1-2*p),1)end
return Color3.fromHSV(q,1,1-l*(2*p-1))end
local function o(p)
local q,r,s=p:ToHSV()
if r<.06 then
return m+.5/be,1-s end
local t=if s>.97 then(1-(1-r)/k)/2 else.5+(1-s)/l/2
return q*m,ae(t,0,1)end
function cq(p,q,r,s,t,u,v,w,x)
local y=s/be
local z=a("Frame",{Name="ColorField",Position=c(q,r),Size=c(s,af(y*t+.5)),BackgroundColor3=i,BorderSizePixel=0,ZIndex=u},p)
a("UIGradient",{Color=co()},z)
local function A(B,C,D,E,F,G,H)
local I=a("Frame",{Name=B,BackgroundColor3=C,Position=D,Size=E,BorderSizePixel=0,ZIndex=F},z)
a("UIGradient",{Rotation=90,Transparency=G,Color=H},I)
return I end
A("Tint",i,d(),ag(1,.5),u+1,NumberSequence.new(1-k,1),b7)
A("Shade",j,ag(0,.5),ag(1,.5),u+1,NumberSequence.new(1,1-l),b7)
A("Greys",i,ag(m,0),ag(1-m,1),u+2,NumberSequence.new(0),ColorSequence.new(i,j))
b.Cells(z,be,t,u+3)
z.Active=true
bU(z,function(B,C)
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
y,z=ad(y,D.X),ad(z,D.Y)
A,B=ai(A,D.X+E.X),ai(B,D.Y+E.Y)end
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
local y=b3().Keypoints
return x(y[1].Value,y[#y].Value)elseif v=="Popups"then
return x(g.PaneTop,g.PaneBottom)elseif v=="Accent"or v=="Toggles"or v=="Sliders"then
local y=a_().Keypoints
return x(y[1].Value,y[#y].Value)end
return w(g[({Sidebar="Deep",Cards="Deep",Buttons="LensTint",Fields="Field",Tabs="LensTint",Titles="TextPrimary",Text="TextSecondary",Small="TextMuted",Icons="Glyph",Knobs="Knob",Borders="Rim",Edge="EdgeMid",Shadow="Shadow"})[v]])end
local v={[0]="Right",[45]="Down right",[90]="Down",[135]="Down left",[180]="Left",[225]="Up left",[270]="Up",[315]="Up right"}
local w={{Name="Paint",Icon="palette"},{Name="Glass",Icon="sparkles"},{Name="Shape",Icon="hexagon"},{Name="Fonts"},{Name="Looks",Icon="user"}}
local function x()
local y,z=g.PaneMid:Lerp(g.Deep,g.CardFill),g.Accent
for A=1,20 do
if b.Contrast(z,y)>=4 then
break end
z=z:Lerp(g.TextPrimary,.12)end
return z end
function b.Hairline(y)
return f(a("UIStroke",{Transparency=.72,ApplyStrokeMode=Enum.ApplyStrokeMode.Border},y),{Color="Glyph"})end
function b.RingColor(y)
return b.Luminance(y)>.8 and Color3.fromRGB(52,52,60)or i end
local function y(z,A,B,C,D)
local E=aF(z,A,nil,B,C)
if E then
E.ScaleType=Enum.ScaleType.Stretch end
return E and f(E,{ImageColor3=D})end
function cN(z)
local A,B,C,D=z.ScreenGui,z.Holder,z.Scale,z.Window
local E,F=1,"Window"
function z.OpenCustomize(G,H)
if z.Customizing then
if G then
z.Customizing.Show(G,H)end
return end
if not B.Visible or e.Unloaded then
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
g[Z]=_ end
bi(true,false,W)
if L then
L()end end
local W
local function X()
if N then
return end
N=a5.Heartbeat:Connect(function()
N:Disconnect()
N=nil
if R then
return end
W=W or cy(D)
V(W())end)end
local function Y(Z)
if Z and Z==P and O then
return end
P=Z
aj(J,b.Copy(b.Current))
if#J>40 then
table.remove(J,1)end end
local function Z()
if N then
N:Disconnect()
N=nil end
if bY()then
am.Apply()end
W=nil
V()
local _=J[#J]
if _ and b.Encode(_)==b.Encode(b.Current)then
table.remove(J)
P=nil
return end
b.Current.mine,b.Current.name=true,nil
e.Theme=b.DEFAULT_NAME
bj()
e:UpdateKeybindFrame()
O={}
local cO=O
as(.5,function()
if O~=cO then
return end
O=nil
b.Save()end)end
local function _(cO)
P=nil
e:_showLook(cO,.3)
if L then
L(true)end
b.Save()end
local cO=a("Frame",{Name="Customize",AnchorPoint=ab(.5,.5),BackgroundTransparency=1,ZIndex=1},A)
local cP=a("UIScale",{Scale=1},cO)
bk(cO,22,"ShadowTransparency",0)
local cQ=a("Frame",{Name="Body",Size=ag(1,1),Active=true,ClipsDescendants=true,ZIndex=1},cO)
local cR=b8(cQ,e.CornerRadius,50,true)
local c8=a("Frame",{Name="Sheen",Size=d(1,0,.55,0),BackgroundColor3=i,BorderSizePixel=0,ZIndex=2},cQ)
local c9=al(c8,e.CornerRadius)
f(a("UIGradient",{Rotation=90},c8),{Transparency=ct})
local da=setmetatable({Scale=cP,Holder=cO,PinControl=false},{__index=z})
function da:ShowTooltip()end
function da:HideTooltip()end
local function db(dc,dd,de,df,dg,dh,di,dj)
dj=dj or{}
return f(aq(dc,{Text=dd,TextSize=de,FontFace=dj.Bold and br or av,TextXAlignment=dj.Align or ao.Left,Position=c(df,dg),Size=c(dh,dj.Height or 18),ZIndex=dj.Z or 8},true),{TextColor3=di})end
local function dc(dd,de,df,dg,dh,di,dj,dk,dl)
dl=dl or{}
local dm=dl.Medium and"Medium"or"Bold"
local dn=f(a("TextButton",{Name="Link",Text=de,TextSize=df,AutoButtonColor=false,BackgroundTransparency=1,TextXAlignment=dl.Align or ao.Left,TextTransparency=.08,Position=c(dg,dh),Size=c(di,dl.Height or 28),ZIndex=9},dd),{TextColor3=dj,FontFace=function()
return aw[dm]end})
dn.MouseEnter:Connect(function()
ac(dn,h.Hover,{TextTransparency=0})end)
dn.MouseLeave:Connect(function()
ac(dn,h.Leave,{TextTransparency=.08})end)
dn.MouseButton1Click:Connect(function()
ar"Press"
dk()end)
return dn end
local function dd(de,df,dg,dh,di,dj,dk)
local dl=f(a("TextButton",{Name=df,Text="",AutoButtonColor=false,BorderSizePixel=0,Position=c(dg,dh),Size=c(di,dj),ZIndex=8},de),{BackgroundColor3=function()
return b.Button.Color{}end,BackgroundTransparency=function()
return b.Button.Clear{}end})
am.Corner(dl,10,"ButtonCorner",9)
f(a("UIGradient",{},dl),aU("Buttons",90))
local dm=f(am.Border(dl,b.Button.Rim{}),{Color="Rim"})
dl.MouseEnter:Connect(function()
ac(dl,h.Hover,{BackgroundTransparency=b.Button.Clear{}-.08})
ac(dm,h.Hover,{Transparency=.5})
ar"Hover"end)
dl.MouseLeave:Connect(function()
ac(dl,h.Leave,{BackgroundTransparency=b.Button.Clear{}})
ac(dm,h.Leave,{Transparency=b.Button.Rim{}})end)
dl.MouseButton1Click:Connect(function()
ar"Press"
dk()end)
return dl end
local function de(df,dg,dh)
local di=a("Frame",{Name="Card",Position=c(aB,dg),Size=d(1,-aB*2,0,dh),ZIndex=3},df)
bX(di,aa.CardRadius)
return di end
local function df(dg,dh,di,dj)
di,dj=di or 14,dj or 12
local dk=f(a("Frame",{Name="Mark",AnchorPoint=ab(0,.5),Position=c(di,dj+11),Size=c(4,13),BorderSizePixel=0,ZIndex=8},dg),{BackgroundColor3="Accent"})
al(dk,2)
return db(dg,dh,15,di+12,dj,150,"TextPrimary",{Bold=true,Height=22})end
local dg=a("Frame",{Name="Head",BackgroundTransparency=1,Size=d(1,0,0,0),ZIndex=5},cQ)
local dh=a("Frame",{Name="Foot",BackgroundTransparency=1,AnchorPoint=ab(0,1),Position=ag(0,1),Size=d(1,0,0,56),ZIndex=5},cQ)
local di
local dj=a("TextButton",{Name="PaintCover",Text="",AutoButtonColor=false,BackgroundTransparency=1,Size=ag(1,1),Visible=false,ZIndex=4},z.Overlay)
local dk=a("Frame",{Name="PaintRing",BackgroundTransparency=1,Visible=false,ZIndex=6},z.Overlay)
local dl=al(dk,12)
local dm=f(a("UIStroke",{Thickness=2,Transparency=1},dk),{Color="TextPrimary"})
local dn,dp=false,0
local function dq()
dn=false
dp+=1
local dr=dp
ac(dm,h.Exit,{Transparency=1})
as(h.Exit.Time,function()
if dr==dp then
dk.Visible=false end end)end
local function dr(ds)
Q=ds
if not ds or M~=1 then
return dq()end
local dt=ds==B
local du,dv,dw=4,Vector2.zero,B.AbsoluteSize/C.Scale
if not dt then
local dx,dy,dz,dA=t(ds,z.Main)
if dz<=dx or dA<=dy then
return dq()end
du=ai(dz-dx,dA-dy)>60*C.Scale and 2 or 5
dv,dw=z:ToLocal(ab(dx,dy)),ab(dz-dx,dA-dy)/C.Scale end
local dx={Position=c(dv.X-du,dv.Y-du),Size=c(dw.X+du*2,dw.Y+du*2)}
local dy=ds:FindFirstChildOfClass"UICorner"
dl.CornerRadius=ap(0,(dt and e.CornerRadius or dy and dy.CornerRadius.Offset or 6)+du)
if dn then
return ac(dk,h.Move,dx)end
dn=true
dp+=1
dk.Position,dk.Size,dk.Visible=dx.Position,dx.Size,true
ac(dm,h.Hover,{Transparency=0})end
local function ds(dt)
if dt=="Window"or dt=="Edge"or dt=="Shadow"or dt=="Borders"then
return B end
local du,dv
r(z.Main,function(dw,dx)
if dx~=dt or ai(dw.AbsoluteSize.X,dw.AbsoluteSize.Y)<3*C.Scale then
return end
local dy,dz,dA,dB=t(dw,z.Main)
local dC=ad(0,dA-dy)*ad(0,dB-dz)
if dC>0 and(not du or dC>dv)then
du,dv=dw,dC end end)
return du end
local dt={}
local function du(dv,dw,dx,dy)
local dz
bU(dv,function(dA,dB)
dz=K
dz.ScrollingEnabled=false
return dw(dA,dB)end,dx,function()
dz.ScrollingEnabled=true
dy()end)end
local function dv(dw,dx,dy,dz,dA,dB,dC,dD)
local dE=a("Frame",{Name="Segments",Position=c(dx,dy),Size=c(dz,dA),ZIndex=4},dw)
ba(dE,8)
local dF=(dz-6)/#dB
local dG=a("Frame",{Name="Choice",BackgroundTransparency=1,Position=c(3,3),Size=c(dF,dA-6),ZIndex=5},dE)
bb(dG,6,5,false,true)
local dH,dI={},1
for dJ,dK in ipairs(dB)do
local dL=a("TextButton",{Name="Segment",Text="",AutoButtonColor=false,BackgroundTransparency=1,Position=c(3+(dJ-1)*dF,0),Size=d(0,dF,1,0),ZIndex=8},dE)
dH[dJ]=db(dL,dK,12,0,0,dF,function()
return dI==dJ and g.TextPrimary or g.TextMuted end,{Align=ao.Center,Height=dA})
if dC then
f(dH[dJ],{FontFace=function()
return dC(dJ)end})end
dL.MouseButton1Click:Connect(function()
ar"Tab"
dD(dJ)end)end
return dE,function(dJ,dK)
dG.Visible=dJ~=nil
dI=dJ
for dL,dM in ipairs(dH)do
dM.TextColor3=dI==dL and g.TextPrimary or g.TextMuted end
if not dJ then
return end
local dL={Position=c(3+(dJ-1)*dF,3)}
if dK then
dG.Position=dL.Position else
ac(dG,h.Move,dL)end end end
dt[1]=function(dw,dx)
local dy=di.width-aB*2
local dz=dy-28
local dA=dx<330
local dB=dA and 34 or 42
local dC=dB+(dA and 30 or 38)
local dD=dz/be
local dE,dF,dG=dA and 38 or 46,dA and 8 or 12,dA and 28 or 36
local dH=dE+dF+dG+(dA and 30 or 36)
local dI=ae(af((dx-dC-8-dH)/dD),4,14)
local dJ=de(dw,0,af(dH+dI*dD+.5))
dJ.Active=true
local dK=df(dJ,"")
local dL={}
local dM=1
local dN=b.PartNamed[F]
local dO=aE()
local function dP()
local dQ=b.Current.paint[dN.Key]
return dQ and dQ.stops or u(dN.Key),dQ end
local function dQ()
local dR,dS=dP()
if not dS then
dS={stops=dR,angle=dN.Key=="Window"and 90 or(dN.Key=="Accent"or dN.Key=="Toggles"or dN.Key=="Sliders")and 0 or 90}
b.Current.paint[dN.Key]=dS end
return dS.stops,dS end
local function dR(dS)
local dT=#dP()
if dS==(dT>1)then
return end
Y()
local dU,dV=dQ()
if dS then
local dW=dV.stops[1].color
local dX,dY,dZ=dW:ToHSV()
dV.stops=dL[dN.Key]or{{color=dW,position=0},{color=dY<.06 and dW:Lerp(dZ>.5 and j or i,.4)or Color3.fromHSV((dX+.11)%1,dY,dZ),position=1}}
dV.stops[1].color=dW else
dL[dN.Key]=dV.stops
dV.stops={{color=dV.stops[dM].color,position=0}}end
dM=1
Z()end
local dS,dT=dv(dJ,14+dz-142,9,142,28,{"Solid","Gradient"},nil,function(dS)
dR(dS==2)end)
local dU
local dV,dW={},{}
local dX
local function dY(dZ,d_,d0)
local d1=dQ()
d1[dM].color=dZ
dX={d_,d0}
X()end
dU=cq(dJ,14,dE,dz,dI,4,function(dZ,d_,d0)
Y()
local d1=dU.AbsoluteSize
for d2,d3 in ipairs(dV)do
local d4,d5=(d3.Position.X.Scale-d_)*d1.X,(d3.Position.Y.Scale-d0)*d1.Y
if d2~=dM and d4*d4+d5*d5<(13*cP.Scale)^2 then
dM=d2
L()
return end end
ar"Press"
dY(dZ,d_,d0)end,dY,function()
dX=nil
Z()end)
local dZ=dE+af(dI*dD+.5)+dF
local d_=a("Frame",{Name="Ramp",Position=c(14,dZ+(dG-26)/2),Size=c(dz-dG-14,26),BackgroundColor3=i,BorderSizePixel=0,Active=true,ZIndex=4},dJ)
al(d_,9)
local d0=a("UIGradient",{},d_)
b.Hairline(d_)
local d1=a("TextButton",{Name="Direction",Text="",AutoButtonColor=false,Position=c(14+dz-dG,dZ),Size=c(dG,dG),BackgroundColor3=i,BorderSizePixel=0,ZIndex=4},dJ)
al(d1,11)
local d2=a("UIGradient",{},d1)
b.Hairline(d1)
local d3=a("Frame",{Name="Arrow",BackgroundTransparency=1,AnchorPoint=ab(.5,.5),Position=ag(.5,.5),Size=c(18,18),ZIndex=5},d1)
local d4={}
for d5,d6 in ipairs{{9,9,16,0},{13.6,6.2,8,45},{13.6,11.8,8,-45}}do
d4[d5]=a("Frame",{AnchorPoint=ab(.5,.5),Position=d(d6[1]/18,0,d6[2]/18,0),Size=c(d6[3],2),Rotation=d6[4],BorderSizePixel=0,ZIndex=6},d3)end
d1.MouseButton1Click:Connect(function()
Y()
local d5,d6=dQ()
d6.angle=(af(d6.angle/45+.5)*45+45)%360
ar"Tick"
Z()end)
bU(d_,function(d5)
local d6=dP()
if#d6<2 then
return false end
local d7,d8=1,math.huge
for d9,ea in ipairs(d6)do
if ah(ea.position-d5)<d8 then
d7,d8=d9,ah(ea.position-d5)end end
Y()
dM=d7
L()
return d8*d_.AbsoluteSize.X<14 and d6[d7].position or nil end,function(d5)
local d6=dQ()
local d7=d6[dM]
if ah(d7.position-d5)<.002 then
return end
d7.position=ae(d5,0,1)
table.sort(d6,function(d8,d9)
return d8.position<d9.position end)
dM=table.find(d6,d7)
X()end,Z)
local d5,d6,d7,d8,d9,ea
local eb=dZ+dG+(dA and 1 or 4)
d5=f(a("TextBox",{Name="Hex",BackgroundTransparency=1,ClearTextOnFocus=false,Text="",TextSize=13,TextXAlignment=ao.Left,Position=c(14,eb),Size=c(74,26),ZIndex=9},dJ),{TextColor3="TextPrimary",FontFace=function()
return aw.Bold end})
d5.FocusLost:Connect(function()
if R or not d5.Parent or M~=1 then
return end
local ec=d5.Text:gsub("[#%s]","")
if#ec==3 then
ec=ec:gsub("%x","%0%0")end
if#ec==6 and not ec:find"%X"then
Y()
dQ()[dM].color=Color3.fromHex(ec)
Z()end
L()end)
d6=dc(dJ,"Add",13,98,eb,34,x,function()
local ec=#dP()
if ec>=b.MAX_STOPS then
return end
Y()
local ed=dQ()
if ec==1 then
table.remove(J)
return dR(true)end
local ee,ef=.5,-1
for eg=1,#ed-1 do
local eh=ed[eg+1].position-ed[eg].position
if eh>ef then
ee,ef=(ed[eg+1].position+ed[eg].position)/2,eh end end
local eg={color=b.Sample(ed,ee),position=ee}
aj(ed,eg)
table.sort(ed,function(eh,ei)
return eh.position<ei.position end)
dM=table.find(ed,eg)
Z()end,{Height=26})
d7=dc(dJ,"Flip",13,140,eb,34,x,function()
Y()
local ec=dQ()
for ed,ee in ipairs(ec)do
ee.position=1-ee.position end
table.sort(ec,function(ed,ee)
return ed.position<ee.position end)
dM=#ec-dM+1
Z()end,{Height=26})
d8=dc(dJ,"Remove",13,180,eb,56,x,function()
Y()
table.remove(dQ(),dM)
dM=1
Z()end,{Height=26})
d9=dc(dJ,"Reset",13,dz-138,eb,44,"TextMuted",function()
Y()
b.Current.paint[dN.Key],dL[dN.Key]=nil,nil
dM=1
Z()end,{Height=26,Align=ao.Right})
ea=db(dJ,"",12,dz-84,eb,98,"TextMuted",{Align=ao.Right,Height=26})
local ec=de(dw,dJ.Size.Y.Offset+8,dC)
local ed=a("ScrollingFrame",{Name="Parts",BackgroundTransparency=1,BorderSizePixel=0,Size=ag(1,1),CanvasSize=c(#b.Parts*62+12,0),ScrollBarThickness=0,ScrollingDirection=Enum.ScrollingDirection.X,ZIndex=4},ec)
local ee=f(a("UIStroke",{Thickness=2.5,ApplyStrokeMode=Enum.ApplyStrokeMode.Border}),{Color="Accent"})
local ef,eg={},{}
local eh,ei
local function ej(ek,el)
dN,F,dM=b.PartNamed[ek],ek,1
dr(el or ds(ek))
L()
local em=(dN.Index-1)*62
local en,eo=ed.CanvasPosition.X,dy-80
if em<en or em>en+eo then
ac(ed,h.Move,{CanvasPosition=ab(ad(0,em-eo/2),0)})end end
for ek,el in ipairs(b.Parts)do
local em=10+(ek-1)*62
local en=a("TextButton",{Name=el.Key,Text="",AutoButtonColor=false,BackgroundTransparency=1,Position=c(em,0),Size=d(0,62,1,0),ZIndex=5},ed)
local eo=f(a("Frame",{Name="Dab",AnchorPoint=ab(.5,0),Position=d(.5,0,0,dA and 7 or 10),Size=c(dB,dB),BorderSizePixel=0,ZIndex=6},en),{BackgroundColor3=function()
if el.Fill then
return i end
local eo=b.Painted[el.Key]
return eo and eo.Color or u(el.Key)[1].color end})
if el.Fill then
f(a("UIGradient",{},eo),{Color=function()
local ep=b.Painted[el.Key]
return ep and ep.Sequence or b.Sequence(u(el.Key))end,Rotation=function()
local ep=b.Painted[el.Key]
return ep and ep.Angle or 0 end})end
al(eo,dB*.3)
local ep=db(en,el.Name,11,0,(dA and 9 or 13)+dB,62,function()
return dN==el and g.TextPrimary or g.TextMuted end,{Align=ao.Center,Height=16})
en.MouseButton1Click:Connect(function()
ar"Press"
ej(el.Key)end)
ef[el]={Dab=eo,Name=ep,Line=b.Hairline(eo)}end
L=function()
local ek,el=dP()
dM=ae(dM,1,#ek)
local em=#ek>1
local en=dN.Fill==true
dO(dK,"Text",dN.Name)
dO(dS,"Visible",en)
if en and eh~=em then
dT(em and 2 or 1,eh==nil)
eh=em end
local eo=b.Sequence(ek)
d0.Color,d2.Color=eo,eo
local ep=el and el.angle or 90
if not el and(dN.Key=="Accent"or dN.Key=="Toggles"or dN.Key=="Sliders")then
ep=0 end
dO(d2,"Rotation",ep)
dO(d3,"Rotation",ep)
dO(d1,"Visible",em)
dO(d_,"Size",c(em and dz-dG-14 or dz,26))
local eq=b.Luminance(b.Sample(ek,.5))>.45 and j or i
for er,es in ipairs(d4)do
dO(es,"BackgroundColor3",eq)end
for er=#dV,#ek+1,-1 do
dV[er]:Destroy()
dW[er]:Destroy()
dV[er],dW[er],eg[er]=nil,nil,nil end
for er,es in ipairs(ek)do
if not dV[er]then
dV[er]=a("Frame",{Name="Knob",AnchorPoint=ab(.5,.5),BorderSizePixel=0,ZIndex=9},dU)
al(dV[er],9)
a("UIStroke",{Thickness=3},dV[er])
dW[er]=a("Frame",{Name="Stop",AnchorPoint=ab(.5,.5),Size=c(18,18),BorderSizePixel=0,ZIndex=6},d_)
al(dW[er],6)
eg[er]=a("UIStroke",{},dW[er])end
local et=er==dM
local eu,ev=o(es.color)
if et and dX then
eu,ev=dX[1],dX[2]end
local ew,ex=dV[er],dW[er]
dO(ew,"BackgroundColor3",es.color)
dO(ex,"BackgroundColor3",es.color)
dO(eg[er],"Color",b.RingColor(es.color))
dO(ew:FindFirstChildOfClass"UIStroke","Color",b.RingColor(es.color))
dO(ew,"Position",ag(eu,ev))
dO(ew,"Size",et and c(30,30)or c(22,22))
dO(ew,"ZIndex",et and 10 or 9)
dO(ex,"Position",d(es.position,13*(1-2*es.position),.5,0))
dO(ex,"ZIndex",et and 7 or 6)
dO(eg[er],"Thickness",et and 3 or 1.5)
dO(ex,"Visible",em)end
if not d5:IsFocused()then
d5.Text="#"..ek[dM].color:ToHex():upper()end
dO(d6,"Visible",en and#ek<b.MAX_STOPS)
dO(d7,"Visible",em)
dO(d8,"Visible",#ek>2)
dO(d9,"Visible",el~=nil)
dO(ea,"Text",v[af(ep+.5)]or"")
dO(ea,"Visible",em)
if ei~=dN then
ei=dN
ee.Parent=ef[dN].Dab
for er,es in pairs(ef)do
es.Line.Enabled=dN~=er
es.Name.TextColor3=dN==er and g.TextPrimary or g.TextMuted end end end
local function ek(el)
if s(z.MinimizeButton,el)then
return e:Toggle(false)end
if s(z.CustomizeButton,el)then
return z.Customizing.Close()end
for em,en in ipairs(D.Tabs)do
if en~=D.ActiveTab and s(en.Button,el)and s(z.Sidebar,el)then
en:Show()
as(h.Move.Time,function()
if not R and M==1 then
dr(ds(dN.Key))end end)
return end end
local em,en,eo
r(z.Main,function(ep,eq)
if eq=="Knobs"then
return end
local er,es,et,eu=t(ep,z.Main)
if el.X<er or el.Y<es or el.X>et or el.Y>eu then
return end
local ev=ep.AbsoluteSize
local ew=ev.X*ev.Y
if not em or ew<=eo then
em,en,eo=ep,eq,ew end end)
ar"Press"
ej(en or"Window",em or B)end
local el=dj.InputBegan:Connect(function(el)
if aK(el)then
ek(el.Position)end end)
aj(S,el)
dj.Visible=true
L()
task.defer(function()
if not R and M==1 then
dr(ds(dN.Key))end end)
return function()
el:Disconnect()
dj.Visible=false end end
local function dw(dx)
local dy=cj(da)
dy.Scope.hidden,dy.Attach,dy.Schedule=false,function()end,function()end
local dz=bI(da,dy)
dz.Frame=dx
return dz end
local function dx(dy,dz,dA)
local dB=a("Frame",{Name="Card",Position=c(aB,0),Size=d(1,-aB*2,0,0),AutomaticSize=Enum.AutomaticSize.Y,ZIndex=3},dy)
bX(dB,aa.CardRadius)
a("UIPadding",{PaddingTop=ap(0,12),PaddingBottom=ap(0,14),PaddingLeft=ap(0,14),PaddingRight=ap(0,14)},dB)
a3(dB,dA)
local dC=dw(dB)
local dD=a("Frame",{Name="Title",BackgroundTransparency=1,Size=d(1,0,0,22),LayoutOrder=dC:NextOrder()},dB)
df(dD,dz,0,0)
return dC end
local function dy(dz,dA,dB,dC,dD)
local dE=ae(af((dB-26-22-#dC*44-(dD and 30 or 0))/(#dC+(dD and 1 or 0))),10,16)
local dF=dx(dz,dA,dE)
local dG,dH={},false
for dI,dJ in ipairs(dC)do
local dK,dL=dJ[1],b.Settings[dJ[1]]
local dM=b.Setting(dK)or e.CornerRadius
dG[dK]=dF:AddSlider(nil,{Text=dJ[2],Min=dL[1],Max=dL[2],Default=dM,Suffix=dJ[3],Callback=function(dN)
if dH or b.Current.set[dK]==dN then
return end
Y(dK)
b.Current.set[dK]=dN
if dJ[4]then
if dK=="WindowCorner"then
D:SetCornerRadius(dN)end
am.Apply()end
Z()end})end
local dI=dD and dD(dF)
dF.Host:Build()
L=function(dJ)
if not dJ then
return end
dH=true
for dK,dL in pairs(dG)do
dL:SetValue(b.Setting(dK)or e.CornerRadius)end
dH=false
if dI then
dI()end end end
local function dz(dA,dB,dC)
local dD=false
local dE=dA:AddToggle(nil,{Text=dB,Default=not b.Current[dC],Callback=function(dE)
if dD then
return end
Y()
b.Current[dC]=not dE or nil
Z()end})
return function()
dD=true
dE:SetValue(not b.Current[dC])
dD=false end end
dt[2]=function(dA,dB)
dy(dA,"Glass",dB,{{"Clear","See-through","%"},{"Cards","Card strength","%"},{"Edge","Edge light","%"},{"Shine","Shine","%"},{"Shadow","Shadow","%"},{"Popups","See-through popups","%"}})end
dt[3]=function(dA,dB)
dy(dA,"Shape",dB,{{"WindowCorner","Window corners"," px",true},{"CardCorner","Card corners"," px",true},{"ButtonCorner","Button corners"," px",true},{"SwitchCorner","Switch corners"," px",true},{"SliderHeight","Slider height"," px",true},{"Border","Border width"," px",true}},function(dC)
return dz(dC,"Moving pixels","still")end)end
local dA={"Titles","Text","Small"}
dt[4]=function(dB,dC)
local dD=di.width-aB*2
local dE=dD-28
local dF=true
local dG,dH=4,6
local dI=af((dE-(dG-1)*dH)/dG)
local dJ=42
local dK=math.ceil(#bC/dG)
local dL=de(dB,0,40+dK*(dJ+dH)+6)
df(dL,"Font")
local dM,dN={},{}
for dO,dP in ipairs(bC)do
local dQ=f(a("TextButton",{Name="Face",Text="",AutoButtonColor=false,BackgroundTransparency=.92,BorderSizePixel=0,Position=c(14+(dO-1)%dG*(dI+dH),40+(dO-1)//dG*(dJ+dH)),Size=c(dI,dJ),ZIndex=4},dL),{BackgroundColor3="LensTint"})
am.Corner(dQ,9,"ButtonCorner",9)
dM[dP.Name]=f(a("UIStroke",{ApplyStrokeMode=Enum.ApplyStrokeMode.Border},dQ),{Color=function()
return e.FontFamily==dP.Name and g.Accent or g.Rim end})
dN[dO]=db(dQ,"Aa",18,0,3,dI,"TextPrimary",{Align=ao.Center,Height=22})
f(dN[dO],{FontFace=function()
return bD(dP,ai(900,b.Setting"Weight"+200))end})
local dR=db(dQ,dP.Name,dP.Label or 10,0,25,dI,"TextMuted",{Align=ao.Center,Height=13})
f(dR,{FontFace=function()
return bD(dP,500)end})
dQ.MouseEnter:Connect(function()
ac(dQ,h.Hover,{BackgroundTransparency=.84})end)
dQ.MouseLeave:Connect(function()
ac(dQ,h.Leave,{BackgroundTransparency=.92})end)
dQ.MouseButton1Click:Connect(function()
ar"Press"
Y()
b.Current.font=dP.Name
Z()
L(true)end)end
local dO=de(dB,dL.Size.Y.Offset+8,82)
db(dO,"Boldness",13,14,12,74,"TextSecondary",{Height=28})
local dP,dQ,dR
local function dS()
return b.Fonts[e.FontFamily]end
local function dT()
local dU=dS()
if dR~=dU.Weights then
dR=dU.Weights
if dP then
dP:Destroy()end
local dV={}
for dW,dX in ipairs(dU.Weights)do
dV[dW]=#dU.Weights<=4 and cf[dX]or"Aa"end
dP,dQ=dv(dO,90,11,dE-76,30,dV,function(dW)
return bD(dU,dU.Weights[dW])end,function(dW)
Y()
b.Current.set.Weight=dU.Weights[dW]
Z()
L(true)end)end
local dV,dW=b.Setting"Weight",1
for dX,dY in ipairs(dU.Weights)do
if ah(dY-dV)<ah(dU.Weights[dW]-dV)then
dW=dX end end
dQ(dW)end
local function dU()
local dV=dS()
if dV.Learned then
return end
task.spawn(function()
if c7(dV)and dF and not R and dS()==dV then
dT()end end)end
db(dO,"Size",13,14,44,74,"TextSecondary",{Height=28})
local dV,dW=false,b.Settings.TextSize
local dX=dw(a("Frame",{Name="Size",BackgroundTransparency=1,Position=c(28,45),Size=c(dE-14,28),ZIndex=4},dO))
local dY=dX:AddSlider(nil,{Text="",Min=dW[1],Max=dW[2],Default=b.Setting"TextSize",Suffix="%",Compact=true,Callback=function(dY)
if dV or b.Setting"TextSize"==dY then
return end
Y"TextSize"
b.Current.set.TextSize=dY
am.Apply()
Z()end})
dX.Host:Build()
local dZ=dE/be
local d_=dL.Size.Y.Offset+82+16
local d0=ae(af((dC-d_-46-38)/dZ),3,8)
local d1=de(dB,d_,af(46+d0*dZ+.5)+38)
df(d1,"Text color")
local d2=1
local d3={"All","Titles","Text","Small"}
local d4,d5=dv(d1,14+dE-206,9,206,28,d3,nil,function(d4)
d2=d4
L(true)end)
local d6,d7,d8
local function d9(ea,eb,ec)
d8={eb,ec}
for ed,ee in ipairs(dA)do
if d2==1 or d2==ed+1 then
b.Current.paint[ee]={stops={{color=ea,position=0}},angle=90}end end
X()end
d6=cq(d1,14,46,dE,d0,4,function(ea,eb,ec)
dB.ScrollingEnabled=false
Y()
ar"Press"
d9(ea,eb,ec)end,d9,function()
dB.ScrollingEnabled=true
d8=nil
Z()end)
d7=a("Frame",{Name="Knob",AnchorPoint=ab(.5,.5),Size=c(24,24),BorderSizePixel=0,ZIndex=9},d6)
al(d7,8)
local ea=a("UIStroke",{Thickness=3},d7)
local eb=46+af(d0*dZ+.5)+4
local ec=dc(d1,"Reset",13,14+dE-44,eb,44,"TextMuted",function()
Y()
for ec,ed in ipairs(dA)do
if d2==1 or d2==ec+1 then
b.Current.paint[ed]=nil end end
Z()end,{Height=30,Align=ao.Right})
local ed=dw(a("Frame",{Name="Readable",BackgroundTransparency=1,Position=c(14,eb),Size=c(206,30),ZIndex=9},d1))
local ee=dz(ed,"Keep text readable","raw")
ed.Host:Build()
L=function(ef)
if ef then
dT()
dU()
for eg,eh in pairs(dM)do
local ei=e.FontFamily==eg
eh.Thickness,eh.Transparency=ei and 2 or 1,ei and 0 or.75
eh.Color=ei and g.Accent or g.Rim end
d5(d2)
dV=true
dY:SetValue(b.Setting"TextSize")
dV=false
ee()end
local eg=dA[d2==1 and 2 or d2-1]
local eh=b.Current.paint[eg]
local ei=eh and eh.stops[1].color or u(eg)[1].color
local ej,ek=o(ei)
if d8 then
ej,ek=d8[1],d8[2]end
d7.Position,d7.BackgroundColor3=ag(ej,ek),ei
ea.Color=b.RingColor(ei)
local el=false
for em,en in ipairs(dA)do
if(d2==1 or d2==em+1)and b.Current.paint[en]then
el=true end end
ec.Visible=el end
L(true)
return function()
dF=false end end
dt[5]=function(dB)
local dC=di.width-aB*2
local dD=af((dC-12)/2)
local dE=af(dD*.52)
local dF={}
local function dG(dH,dI,dJ)
local dK,dL=b.Resolve(dH.look)
local dM=dI==0
local dN=dL.Accent and dL.Accent.Sequence or ColorSequence.new(dK.AccentDeep,dK.Accent)
local dO=c(aB+dI%2*(dD+12),dJ+dI//2*(dE+34))
local dP=a("TextButton",{Name="Look",Text="",AutoButtonColor=false,BackgroundColor3=i,BorderSizePixel=0,Position=dO,Size=c(dD,dE),ZIndex=4},dB)
am.Corner(dP,12,"CardCorner",12)
local dQ=a("UIGradient",{Rotation=dL.Window and dL.Window.Angle or 115,Color=dL.Window and dL.Window.Sequence or ColorSequence.new{ColorSequenceKeypoint.new(0,dK.PaneTop),ColorSequenceKeypoint.new(.5,dK.PaneMid),ColorSequenceKeypoint.new(1,dK.PaneBottom)}},dP)
if dM then
f(dQ,{Color=b3,Rotation=aU("Window",115).Rotation})
f(a("UIStroke",{Thickness=2,ApplyStrokeMode=Enum.ApplyStrokeMode.Border},dP),{Color="Accent"})else
a("UIStroke",{Color=dK.Rim,Transparency=.6,ApplyStrokeMode=Enum.ApplyStrokeMode.Border},dP)end
local function dR(dS,dT,dU,dV,dW,dX,dY)
local dZ=a("Frame",{Position=ag(dS,dT),Size=ag(dU,dV),BackgroundColor3=dK[dW]or i,BackgroundTransparency=dX,BorderSizePixel=0,ZIndex=5},dP)
if dM and dK[dW]then
f(dZ,{BackgroundColor3=dW})end
if dY then
al(dZ,dY)end
return dZ end
for dS=0,2 do
dR(.06,.14+dS*.17,.17,.08,dS==0 and"LensTint"or"Glyph",dS==0 and.4 or.7,3)end
local dS=dR(.29,.1,.65,.8,"Deep",.5,8)
if dM then
f(dS,{BackgroundColor3=function()
return b.Painted.Cards and b.Painted.Cards.Color or g.Deep end})elseif dL.Cards then
dS.BackgroundColor3=dL.Cards.Color end
for dT,dU in ipairs{{.34,.4},{.8,.1}}do
local dV=a("UIGradient",{Color=dN},dR(dU[1],.24,dU[2],.13,nil,0,4))
if dM then
f(dV,{Color=a_})end end
for dT=0,1 do
dR(.34,.5+dT*.16,.34-dT*.1,.06,"TextPrimary",.35,2)end
local dT=db(dB,dH.name,13,dO.X.Offset+2,dO.Y.Offset+dE+6,dD-62,"TextPrimary",{Bold=true})
aj(dF,dP)
aj(dF,dT)
if dM then
aj(dF,db(dB,"In use",12,dO.X.Offset+dD-62,dO.Y.Offset+dE+6,60,x,{Align=ao.Right}))else
dP.MouseButton1Click:Connect(function()
Y()
ar"Open"
local dU=b.Copy(dH.look)
dU.name,dU.mine=dH.name,true
_(dU)end)
aj(dF,dc(dB,"Delete",12,dO.X.Offset+dD-62,dO.Y.Offset+dE+2,60,"TextMuted",function()
local dU,dV=b.Find(dH.name)
if dV then
table.remove(b.Saved,dV)end
b.Relist()
b.Save()
L(true)end,{Medium=true,Align=ao.Right,Height=26}))end end
local dH=de(dB,0,136)
local dI=dC-28
local function dJ(dK,dL,dM,dN,dO)
local dP=f(a("TextBox",{Name=dL,BackgroundTransparency=1,ClearTextOnFocus=false,Text="",PlaceholderText=dM,TextSize=13,TextXAlignment=ao.Left,ClipsDescendants=true,Position=c(14,dK),Size=c(dI-112,36),ZIndex=8},dH),{TextColor3="TextPrimary",PlaceholderColor3="TextMuted",FontFace=function()
return aw.Medium end})
local dQ
dQ=dc(dH,dN,13,14+dI-108,dK,108,x,function()
dO(dP,dQ)end,{Align=ao.Right,Height=36})
f(a("Frame",{Position=c(14,dK+37),Size=d(1,-28,0,1),BackgroundTransparency=.85,BorderSizePixel=0,Visible=dK<80,ZIndex=5},dH),{BackgroundColor3="Rim"})
return dP,dQ end
local dK,dL={},{}
local function dM(dN,dO)
dK[dN]=dK[dN]or dN.Text
local dP={}
dL[dN],dN.Text=dP,dO
as(1.6,function()
if dL[dN]==dP and dN.Parent then
dN.Text=dK[dN]end end)end
dJ(10,"NewName","Name this look","Save",function(dN,dO)
local dP=b.Current.paint.Window
local dQ=b.CleanName(dN.Text)
if dQ==""then
dQ=b.FreeName(dP and b.Describe(dP.stops)or"Look")elseif dQ==b.DEFAULT_NAME or rawget(aI,dQ)then
dQ=b.FreeName(dQ)end
local dR=b.Find(dQ)
if dR then
dR.look=b.Copy(b.Current)elseif#b.Saved>=24 then
return dM(dO,"Full, delete one")else
aj(b.Saved,1,{name=dQ,look=b.Copy(b.Current)})end
dN.Text=""
b.Relist()
b.Save()
L(true)
dM(dO,"Saved")end)
dJ(50,"MyCode","Share this look with a code","Copy my code",function(dN,dO)
local dP=b.Encode(b.Current)
local dQ=typeof(setclipboard)=="function"and setclipboard or typeof(toclipboard)=="function"and toclipboard
if dQ and pcall(dQ,dP)then
dM(dO,"Copied")else
dN.Text=dP end end)
dJ(90,"Paste","Paste a friend's code here","Use it",function(dN,dO)
local dP=b.Decode(dN.Text)
if not dP then
return dM(dO,"Not a code")end
Y()
dN.Text=""
dP.mine=true
_(dP)
dM(dO,"Done")end)
L=function(dN)
if not dN then
return end
for dO,dP in ipairs(dF)do
dP:Destroy()end
table.clear(dF)
dG({name="Now",look=b.Current},0,146)
for dO,dP in ipairs(b.Saved)do
dG(dP,dO,146)end
dB.CanvasSize=c(0,146+math.ceil((#b.Saved+1)/2)*(dE+34)+6)end
L(true)end
local dB,dC,dD=nil,{},nil
local function dE(dF,dG,dH)
local dI=dF:FindFirstChild("Arrow",true)
for dJ,dK in ipairs(dI and dI:GetChildren()or{})do
if dH then
ac(dK,dH,{BackgroundTransparency=dG})else
dK.BackgroundTransparency=dG end end end
local function dF(dG,dH,dI)
local dJ=dG[dH]
f(dG,{[dH]=dI})
local dK=dG[dH]
if dJ==dK then
return end
dG[dH]=dJ
ac(dG,h.Hover,{[dH]=dK})end
function U(dG,dH,dI)
if typeof(dG)=="string"then
for dJ,dK in ipairs(w)do
if dK.Name==dG then
dG=dJ end end end
if not w[dG]then
dG=1 end
if dH and b.PartNamed[dH]then
F=dH end
if dG==1 then
z:ClosePopup()end
if dD then
dD()end
dD,L=nil,nil
local dJ=M and dG<M and-1 or 1
local dK=0
if K then
local dL=K
if dI then
dL:Destroy()else
dL.Interactable,dL.ScrollingEnabled=false,false
dK=dL.Position.X.Scale
dE(dL,1,h.Press)
ac(dL,h.Move,{Position=d(-dJ,0,0,dL.Position.Y.Offset)})
as(h.Move.Time,function()
dL:Destroy()end)end end
M,E=dG,dG
dr(nil)
local dL=di.header+di.tabs+8
local dM=di.height-dL-58
K=a("ScrollingFrame",{Name="Page",BackgroundTransparency=1,BorderSizePixel=0,Position=c(0,dL),Size=d(1,0,0,dM),CanvasSize=d(),AutomaticCanvasSize=dG~=5 and Enum.AutomaticSize.Y or Enum.AutomaticSize.None,ScrollingDirection=Enum.ScrollingDirection.Y,ScrollingEnabled=dG~=1,ScrollBarThickness=dG~=1 and 3 or 0,ScrollBarImageTransparency=.5,ZIndex=5},cQ)
f(K,{ScrollBarImageColor3="Glyph"})
dD=dt[dG](K,dM)
if not dI then
K.Position=d(dK+dJ,0,0,dL)
local dN=K
dE(dN,1)
as(h.Move.Time*.7,function()
if dN.Parent then
dE(dN,0,h.Hover)end end)
ac(K,h.Move,{Position=c(0,dL)})end
for dN,dO in ipairs(dC)do
local dP=dN==dG
if dO.Icon then
dF(dO.Icon,dO.Icon:IsA"TextLabel"and"TextColor3"or"ImageColor3",dP and"Accent"or"Glyph")end
if dO.Label then
dF(dO.Label,"TextColor3",dP and"TextPrimary"or"TextMuted")end end
dB:SetTarget(aB+(dG-1)*dB.length)
if dI then
dB:Snap()end end
local function dG()
dg:ClearAllChildren()
dh:ClearAllChildren()
table.clear(dC)
local dH=di.kind=="side"
local function dI(dJ,dK)
local dL=dd(dg,"Close",dJ-15,dK-15,30,30,function()
z.Customizing.Close()end)
for dM,dN in ipairs{45,-45}do
local dO=f(a("Frame",{AnchorPoint=ab(.5,.5),Position=ag(.5,.5),Size=c(13,2),Rotation=dN,BorderSizePixel=0,ZIndex=9},dL),{BackgroundColor3="TextPrimary"})
al(dO,1)end end
if di.header>0 then
db(dg,"Customize",20,aB+4,12,240,"TextPrimary",{Bold=true,Height=24})
db(dg,"Tap any part of your menu to paint it",12,aB+4,36,320,"TextMuted",{Height=16})
dI(di.width-aB-15,29)elseif dH then
dI(di.width-aB-15,27)end
local dJ=di.width-aB*2-(dH and 40 or 0)
local dK=dJ/#w
local dL,dM=di.header+(di.header>0 and 0 or 8),di.tabs-(di.header>0 and 0 or 8)
local dN=a("Frame",{Name="Lens",BackgroundTransparency=1,Position=c(aB,dL),Size=c(dK,dM),ZIndex=5},dg)
local dO=bb(dN,aa.TabRadius,5,true,true)
dB=bn(dN,dO,{Axis="X",Width=dK,MaxStretch=26,StretchPerSpeed=.04,Squash=3,PressX=4,PressY=2})
for dP,dQ in ipairs(w)do
local dR=a("TextButton",{Name=dQ.Name,Text="",AutoButtonColor=false,BackgroundTransparency=1,Position=c(aB+(dP-1)*dK,dL),Size=c(dK,dM),ZIndex=8},dg)
local dS={Icon=dQ.Icon and y(dR,dQ.Icon,19,9,"Glyph")}
if not dQ.Icon then
dS.Icon=db(dR,"Aa",16,0,0,40,"Glyph",{Align=ao.Center,Bold=true,Height=20,Z=9})
dS.Icon.AnchorPoint=ab(.5,.5)end
if dS.Icon then
dS.Icon.Position=d(.5,0,dH and.5 or 0,dH and 0 or 17)end
if not(dH and dS.Icon)then
dS.Label=db(dR,dQ.Name,12,0,0,dK,"TextMuted",{Align=ao.Center,Bold=true,Z=9})
dS.Label.Position=dS.Icon and c(0,dM-21)or d(0,0,.5,-9)end
dC[dP]=dS
dR.MouseButton1Down:Connect(function()
dB:SetPressed(true)end)
dR.MouseButton1Up:Connect(function()
dB:SetPressed(false)end)
dR.MouseLeave:Connect(function()
dB:SetPressed(false)end)
dR.MouseButton1Click:Connect(function()
if M==dP then
return end
ar"Tab"
U(dP)end)end
local function dP(dQ,dR,dS,dT)
db(dd(dh,dQ,aB+dR,6,dS,38,dT),dQ,13,0,0,dS,"TextPrimary",{Bold=true,Align=ao.Center,Height=38,Z=9})end
dP("Undo",0,62,function()
local dQ=table.remove(J)
if dQ then
_(dQ)end end)
dP("Surprise me",70,110,function()
Y()
local dQ=b.Copy(b.Current)
dQ.name,dQ.mine=nil,true
local dR,dS=math.random(),(math.random()<.5 and-1 or 1)*(.06+math.random()*.14)
local dT=math.random()<.2
local dU,dV=dT and.12+math.random()*.2 or.55+math.random()*.4,dT and.97 or.4+math.random()*.6
local dW=(dR+.42+math.random()*.2)%1
dQ.paint={Window={angle=45*math.random(0,7),stops={{color=Color3.fromHSV(dR,dU,dV),position=0},{color=Color3.fromHSV((dR+dS)%1,dU,dV*.92),position=1}}},Accent={angle=0,stops={{color=Color3.fromHSV(dW,dT and.85 or.62,dT and.8 or 1),position=0},{color=Color3.fromHSV((dW+.07)%1,dT and.75 or.5,dT and.92 or 1),position=1}}}}
_(dQ)end)
local dQ=ai(124,di.width-aB*2-188)
local dR=f(a("TextButton",{Name="Done",Text="Done",TextSize=14,AutoButtonColor=false,BorderSizePixel=0,BackgroundColor3=i,AnchorPoint=ab(1,0),Position=d(1,-aB,0,6),Size=c(dQ,38),ZIndex=8},dh),{FontFace=function()
return aw.Bold end})
dR.Text=""
am.Corner(dR,10,"ButtonCorner",9)
b.Hairline(dR)
f(a("UIGradient",{},dR),{Color=a_})
db(dR,"Done",13,0,0,dQ,aD,{Bold=true,Align=ao.Center,Height=38,Z=9})
dR.MouseButton1Click:Connect(function()
ar"Close"
z.Customizing.Close()end)end
function T(dH)
local dI,dJ=aW(),cA()
local dK,dL=B.Size.X.Offset,B.Size.Y.Offset
local dM=ae(dL,560,640)
local dN=ai(1,dI.X*.96/(dK+cp+b2),dI.Y*aa.ViewportFill/ad(dL,dM))*e.DPIScale
local dO=aG.TouchEnabled and not aG.KeyboardEnabled
local dP,dQ,dR
if dN>=(dO and.78 or.6)then
local dS=(dI.X-(dK+cp+b2)*dN)/2
dP={kind="wide",width=b2,height=dM,header=60,tabs=50,scale=dN,at=ab(dS+(dK+cp+b2/2)*dN,dI.Y/2)}
dQ,dR=ab(dS+dK*dN/2,dI.Y/2),dN elseif dI.X>dI.Y then
local dS,dT=ae(af(dI.X*.45),300,400),ai(dI.Y-24,560)
local dU,dV=dI.X-dS-36,dI.Y-dJ-12
dP={kind="side",width=dS,height=dT,header=0,tabs=46,scale=1,at=ab(dI.X-12-dS/2,dI.Y/2)}
dR=ai(dU/dK,dV/dL)
dQ=ab(12+dU/2,dJ+dV/2)else
local dS,dT=ai(dI.X-16,460),ae(af(dI.Y*.56),380,520)
local dU=dI.Y-dJ-dT-24
dP={kind="tall",width=dS,height=dT,header=0,tabs=58,scale=1,at=ab(dI.X/2,dI.Y-8-dT/2)}
dR=ai((dI.X-20)/dK,dU/dL)
dQ=ab(dI.X/2,dJ+4+dU/2)end
local dS=not di or di.kind~=dP.kind or di.width~=dP.width or di.height~=dP.height
di=dP
cO.Size=c(dP.width,dP.height)
local dT={Position=c(dQ.X,dQ.Y)}
if dH then
B.Position,C.Scale=dT.Position,dR
cO.Position,cP.Scale=c(dP.at.X,dP.at.Y),dP.scale else
ac(B,h.Move,dT)
ac(C,h.Move,{Scale=dR})
local dU=dP.kind=="tall"and ab(0,60)or ab(60,0)
cO.Position,cP.Scale=c(dP.at.X+dU.X,dP.at.Y+dU.Y),dP.scale*.94
ac(cO,h.Move,{Position=c(dP.at.X,dP.at.Y)})
ac(cP,h.Move,{Scale=dP.scale})end
if dS then
dG()
U(M or E,nil,true)end end
z.Customizing={Place=function(dH)
T(dH)
if Q then
task.defer(function()
if not R then
dr(Q)end end)end end,Show=U,Refresh=function()
if L then
L(true)end end,Corner=function(dH)
cR.Corner.CornerRadius,c9.CornerRadius=ap(0,dH),ap(0,dH)
cR.Specular.Size=d(1,-dH*4,0,1)
cR.Edge.SliceScale=ad(dH,1)/aa.SliceBaseRadius end,Close=function(dH)
if R then
return end
R=true
z.Customizing,L=nil,nil
if N then
N:Disconnect()
N=nil
V()end
if dD then
dD()end
for dI,dJ in ipairs(S)do
dJ:Disconnect()end
if O then
O=nil
b.Save()end
dj:Destroy()
dk:Destroy()
local dI=z:FitScale()
local dJ=z.Phone and z.RestAt or z.KeepInReach(I,dI)
if dH then
z.CustomizeHome=nil
ac(B,h.Now,{Position=dJ})
ac(C,h.Now,{Scale=dI})
B.Position,C.Scale=dJ,dI
cO:Destroy()
return end
as(h.Move.Time,function()
if not z.Customizing then
z.CustomizeHome=nil end end)
z.GoingHome=ac(B,h.Move,{Position=dJ})
ac(C,h.Move,{Scale=dI})
ac(cP,h.Exit,{Scale=cP.Scale*.9})
ac(cO,h.Exit,{Position=cO.Position+(di.kind=="tall"and c(0,di.height+40)or c(di.width+60,0))})
as(h.Exit.Time,function()
cO:Destroy()end)end}
M=w[G]and G or nil
if typeof(G)=="string"then
for dH,dI in ipairs(w)do
if dI.Name==G then
M=dH end end end
if H and b.PartNamed[H]then
F=H end
ar"Open"
T(false)
dk.Visible=false
as(h.Move.Time,function()
if not R and M==1 then
dr(ds(F))end end)end end end
local function c8(i,j)
local k=aF(i,"palette",nil,17,j)
if k then
k.Position,k.ScaleType=ag(.5,.5),Enum.ScaleType.Stretch
return f(k,{ImageColor3="TextPrimary"})end
for l=-1,1 do
al(f(a("Frame",{AnchorPoint=ab(.5,.5),Position=d(.5,l*6,.5,l==0 and-3 or 2),Size=c(5,5),BorderSizePixel=0,ZIndex=j},i),{BackgroundColor3=l==0 and"TextPrimary"or"Accent"}),3)end
return nil end
function e:OpenCustomize(i,j)
local k=self.Window and self.Window._W
if k and k.OpenCustomize then
k.OpenCustomize(i,j)end end
function e:CloseCustomize()
local i=self.Window and self.Window._W
if i and i.Customizing then
i.Customizing.Close()end end
function aC:AddPalette(i,j)
j=j or{}
local k,l,m,n=self.W,self:NextOrder(),true,nil
local o=self:Control{Type="Palette",Text=j.Text or"Accent Gradient"}
self:Mount(function()
n=a("Frame",{Name="Palette",BackgroundTransparency=1,Size=d(1,0,0,46),LayoutOrder=l,Visible=m})
f(aq(n,{Name="Label",Text=o.Text,FontFace=av,TextSize=13,Size=d(1,0,0,18)}),{TextColor3="TextSecondary"})
local p=a("TextButton",{Name="Ramp",Text="",AutoButtonColor=false,AnchorPoint=ab(0,1),Position=d(0,0,1,0),Size=d(1,0,0,20),BackgroundColor3=an(1,1,1),BorderSizePixel=0,ZIndex=2},n)
am.Bind(a("UICorner",{},p),b1)
f(a("UIGradient",{},p),{Color=a_})
local q=f(am.Border(p,.6),{Color="Rim"})
p.MouseEnter:Connect(function()
ac(q,h.Hover,{Transparency=.25})
ar"Hover"end)
p.MouseLeave:Connect(function()
ac(q,h.Leave,{Transparency=.6})end)
p.MouseButton1Click:Connect(function()
o:Open()end)
b0(k,p,function()
return j.Tooltip or"Change the accent"end)
n.Parent=self.Frame end)
function o:Open()
e:OpenCustomize("Paint","Accent")end
function o:SetVisible(p)
m=p
if n then
n.Visible=p end end
if i then
e.Options[i]=o end
return o end
local cO,cP,cQ,cR
local c9={Title="",Footer="",Icon=nil,Position=c(6,6),Size=c(760,600),AutoShow=true,Center=true,AlwaysOnTop=false,CornerRadius=14,NotifySide="Right",ShowCustomCursor=true,ToggleKeybind=Enum.KeyCode.RightControl,Brand="Fishy Studios",Theme=nil,ThemeSelect=nil,Blur=false,Bubble=true,Satellites=false,BubbleText=nil}
function e:CreateWindow(i)
i=bR(c9,i)
self.CornerRadius=i.CornerRadius
self.NotifySide=i.NotifySide
self.ShowCustomCursor=i.ShowCustomCursor
self.ToggleKeybind=i.ToggleKeybind
c5()
ch()
local j=b.Load()
b.Relist()
if i.Theme and rawget(aI,i.Theme)and not(j and j.mine)then
j={base=i.Theme,paint={},set={},name=i.Theme}
self.Theme=i.Theme end
if j then
b.Current=j
local k,l=b.Resolve(j)
b.Painted=l
for m,n in pairs(k)do
g[m]=n end end
bY()
i.OwnCornerRadius=i.CornerRadius
i.CornerRadius=b.Current.set.WindowCorner or i.CornerRadius
self.CornerRadius=i.CornerRadius
bj()
local k={AlwaysOnTop=i.AlwaysOnTop,Tabs={},ActiveTab=nil,OnTabOrderChanged=nil,OnThemeChanged=nil}
local l={Info=i,Window=k,Found={}}
self.Window=k
local m=bu()
local n=e.IsMobile and ai(m.X,m.Y)<600
l.Phone,l.Shape=n,n and(m.X>m.Y and"side"or"up")or"desk"
if n then
aa.SidebarWidth,aa.HeaderButton,aa.PageHeaderHeight,aa.FooterHeight,aa.PagePadding=172,36,48,0,10
aa.HeaderReserve=8+aa.HeaderButtons*aa.HeaderButton+8 end
local o=bu()
local p=ab(i.Size.X.Scale*o.X+i.Size.X.Offset,i.Size.Y.Scale*o.Y+i.Size.Y.Offset)
p=ab(ad(p.X,aa.MinWindow.X),ad(p.Y,aa.MinWindow.Y))
local q=a("ScreenGui",{Name="FishyUI",ResetOnSpawn=false,IgnoreGuiInset=true,ClipToDeviceSafeArea=false,ZIndexBehavior=Enum.ZIndexBehavior.Sibling,DisplayOrder=i.AlwaysOnTop and 1000 or 100},nil)
self.ScreenGui=q
local r=a("Frame",{Name="Window",BackgroundTransparency=1,AnchorPoint=ab(.5,.5),Position=i.Center and ag(.5,.5)or(i.Position+c(p.X/2,p.Y/2)),Size=c(p.X,p.Y),Visible=false,ZIndex=1},q)
local s=a("UIScale",{Scale=1},r)
bk(r,22,"ShadowTransparency",0)
local t=a("Frame",{Name="Main",Size=ag(1,1),ClipsDescendants=true,ZIndex=1},r)
local u=b8(t,i.CornerRadius,50,true)
local v=a("Frame",{Name="Sheen",Size=d(1,0,.55,0),BackgroundColor3=an(1,1,1),BorderSizePixel=0,ZIndex=2},t)
local w=al(v,i.CornerRadius)
f(a("UIGradient",{Rotation=90},v),{Transparency=ct})
l.ScreenGui,l.Holder,l.Scale,l.Main=q,r,s,t
local x=a("Frame",{Name="Overlay",BackgroundTransparency=1,Size=ag(1,1),ZIndex=150},r)
local y=a("TextButton",{Name="Scrim",Text="",AutoButtonColor=false,BackgroundTransparency=1,Position=c(-4000,-4000),Size=d(1,8000,1,8000),Visible=false,ZIndex=1},x)
l.Overlay=x
local z
function l:OpenPopup(A,B,C)
if z then
l:ClosePopup()end
A.ZIndex=10
A.Parent=x
if not A:FindFirstChild"PopupCatcher"then
a("TextButton",{Name="PopupCatcher",Text="",AutoButtonColor=false,BackgroundTransparency=1,Size=ag(1,1),ZIndex=0},A)end
y.Visible=true
z={Frame=A,OnClose=B,Stays=C}end
function l:ClosePopup()
local A=z
if not A then
return end
z=nil
y.Visible=false
if A.OnClose then
A.OnClose()else
A.Frame:Destroy()end end
local function A()
if z and not z.Stays then
l:ClosePopup()end end
y.MouseButton1Click:Connect(A)
y.MouseButton2Click:Connect(A)
function l:ToLocal(B)
return(B-r.AbsolutePosition)/s.Scale end
local function B(C)
local D=l:ToLocal(q.AbsolutePosition)
local E=D+aW()/s.Scale
if C then
return D.X,D.Y,E.X,E.Y end
return ad(0,D.X),ad(0,D.Y),ai(r.Size.X.Offset,E.X),ai(r.Size.Y.Offset,E.Y)end
function l:PlacePopup(C,D,E,F,G)
local H=l:ToLocal(D.AbsolutePosition)
local I=D.AbsoluteSize/s.Scale
local J=C.Size.X.Offset
local K,L,M,N=B()
if G and N-ad(L,aa.PageHeaderHeight)>=F+16 then
L=ad(L,aa.PageHeaderHeight)end
local O=J>=I.X-1 and H.X or(H.X+I.X-J)
O=ai(ae(O,K+8,ad(K+8,M-J-8)),ad(M,J+16)-J-8)
local P=H.Y+I.Y+E
if P+F>N-8 and H.Y-E-F>L+8 then
C.AnchorPoint=ab(0,1)
C.Position=c(O,ad(L+F+8,ai(H.Y-E,N-8)))else
C.AnchorPoint=ab(0,0)
C.Position=c(O,ai(ae(P,L+8,ad(L+8,N-F-8)),ad(N,F+16)-F-8))end end
local C,D,E,F
local function G()
C=a("Frame",{Name="Tooltip",Size=c(0,0),AutomaticSize=Enum.AutomaticSize.XY,Visible=false,ZIndex=50},x)
local H=bl(C,8,20)
H.Edge.Position,H.Edge.Size=c(-9,-6),d(1,18,1,12)
H.Specular.Position=d(.5,0,0,-5)
a("UIPadding",{PaddingTop=ap(0,6),PaddingBottom=ap(0,6),PaddingLeft=ap(0,9),PaddingRight=ap(0,9)},C)
D=f(aq(C,{FontFace=av,TextSize=12,TextWrapped=true,TextTruncate=Enum.TextTruncate.None,AutomaticSize=Enum.AutomaticSize.Y,ZIndex=51}),{TextColor3="TextSecondary"})
E=a("UIScale",{Scale=1},C)
F=cw{{C,"BackgroundTransparency","PopupClear"},{H.Border,"Transparency","BorderTransparency"},{H.Specular,"BackgroundTransparency"},{H.Edge,"ImageTransparency","EdgeTransparency"},{D,"TextTransparency"}}end
local H,I,J=nil,0,0
function l:ShowTooltip(K,L)
H=K
I+=1
local M=I
as(os.clock()-J<.3 and.05 or.35,function()
if M~=I or H~=K or not K.Parent or next(bT)then
return end
if z and not K:IsDescendantOf(z.Frame)then
return end
if not C then
G()end
D.Text=L
D.Size=c(ai(240,az(L,12,Enum.Font.GothamMedium)*1.05+2),0)
local N=l:ToLocal(K.AbsolutePosition)
local O=K.AbsoluteSize/s.Scale
local P,Q,R,S=B(not K:IsDescendantOf(r))
local T=N.Y+O.Y+6
local U=T+44>S+60
C.AnchorPoint=ab(0,U and 1 or 0)
C.Position=c(ae(N.X,P+8,ad(P+8,R-260)),U and N.Y-6 or T)
if not C.Visible then
E.Scale=.92
F(0)end
C.Visible=true
F(1,h.Hover)
ac(E,h.Enter,{Scale=1})end)end
function l:HideTooltip(K)
if K and K~=H then
return end
H=nil
I+=1
if not C or not C.Visible then
return end
local L=I
J=os.clock()
F(0,h.Exit)
ac(E,h.Exit,{Scale=.95})
as(h.Exit.Time,function()
if L==I then
C.Visible=false end end)end
local K=a("Frame",{Name="BrandHeader",BackgroundTransparency=1,Position=c(aa.SidebarInset+8,14),Size=d(0,aa.SidebarWidth-aa.SidebarInset*2-8,0,aa.BrandHeight-14),ZIndex=6},t)
local L=i.Brand~=""
local M=f(aq(K,{Name="Title",Text=i.Title~=""and i.Title or"FishyUI",TextSize=16,AnchorPoint=ab(0,.5),Position=d(0,0,.5,L and-8 or 0),Size=d(1,0,0,20),ZIndex=6}),{TextColor3="TextPrimary"})
if L then
f(aq(K,{Name="Brand",Text=i.Brand,FontFace=av,TextSize=11,AnchorPoint=ab(0,.5),Position=d(0,0,.5,10),Size=d(1,0,0,14),ZIndex=6}),{TextColor3="TextMuted"})end
local N=aa.BrandHeight+12
local O=a("ScrollingFrame",{Name="Sidebar",BackgroundTransparency=1,BorderSizePixel=0,Position=c(aa.SidebarInset,N),Size=d(0,aa.SidebarWidth-aa.SidebarInset*2,1,-(N+aa.FooterHeight+6)),CanvasSize=d(),ScrollBarThickness=0,ScrollingDirection=Enum.ScrollingDirection.Y,ZIndex=5},t)
local P=f(a("Frame",{Name="SidePlate",Position=c(8,8),Size=d(0,aa.SidebarWidth-12,1,-16),BorderSizePixel=0,ZIndex=1},t),{BackgroundColor3=cC"Sidebar",BackgroundTransparency=function()
return b.Painted.Sidebar and.2 or 1-g.CardFill*.84 end})
am.Corner(P,10,"CardCorner",12)
f(a("UIGradient",{},P),aU("Sidebar",90))
local Q=a("Frame",{Name="Content",BackgroundTransparency=1,Position=c(aa.SidebarWidth,0),Size=d(1,-aa.SidebarWidth,1,-aa.FooterHeight),ClipsDescendants=true,ZIndex=5},t)
local R=a("Frame",{Name="DragLayer",BackgroundTransparency=1,Size=ag(1,1),ZIndex=100},r)
l.Sidebar,l.Content,l.DragLayer=O,Q,R
local S=f(aq(t,{Name="Footer",Text=i.Footer,FontFace=av,TextSize=11,AnchorPoint=ab(0,1),Visible=not n,ZIndex=15}),{TextColor3="TextMuted"})
local function T()
if n then
return end
local U=aa.SidebarWidth-aa.SidebarInset*2-12
local V=az(S.Text,11,Enum.Font.GothamMedium)<=U
S.TextXAlignment=V and ao.Left or ao.Center
S.Position=V and d(0,aa.SidebarInset+8,1,-14)or d(0,aa.SidebarWidth,1,0)
S.Size=V and c(U,18)or d(1,-aa.SidebarWidth-30,0,aa.FooterHeight)
Q.Size=d(1,-aa.SidebarWidth,1,V and-8 or-aa.FooterHeight)end
T()
local U=a("TextButton",{Name="ResizeGrip",Text="",AutoButtonColor=false,BackgroundTransparency=1,AnchorPoint=ab(1,1),Position=d(1,-5,1,-5),Size=c(aa.ResizeGrip,aa.ResizeGrip),Visible=not n,ZIndex=25},t)
local V={}
for W,X in ipairs{{center=ab(9.5,9.5),size=ab(9,1.5),rotation=45},{center=ab(10.75,13),size=ab(5,1.5),rotation=0},{center=ab(13,10.75),size=ab(1.5,5),rotation=0}}do
aj(V,f(a("Frame",{AnchorPoint=ab(.5,.5),Position=c(X.center.X,X.center.Y),Size=c(X.size.X,X.size.Y),Rotation=X.rotation,BackgroundTransparency=.35,BorderSizePixel=0,ZIndex=26},U),{BackgroundColor3="Glyph"}))end
local W
local function X(Y)
for Z,_ in ipairs(V)do
ac(_,h.Hover,{BackgroundColor3=Y and g.Accent or g.Glyph,BackgroundTransparency=Y and 0 or.35})end end
U.MouseEnter:Connect(function()
X(true)end)
U.MouseLeave:Connect(function()
if not W then
X(false)end end)
U.InputBegan:Connect(function(Y)
if not aK(Y)or l.Customizing then
return end
W=true
X(true)
local Z,_,da,db=Y.Position,r.Position,r.Size.X.Offset,r.Size.Y.Offset
aO(Y,function(dc)
local dd=s.Scale
local de=aW()
local df=dc-Z
local dg=ae(da+df.X/dd,aa.MinWindow.X,ad(aa.MinWindow.X,de.X*aa.ViewportFill/dd))
local dh=ae(db+df.Y/dd,aa.MinWindow.Y,ad(aa.MinWindow.Y,de.Y*aa.ViewportFill/dd))
r.Size=c(dg,dh)
r.Position=l.KeepInReach(d(_.X.Scale,_.X.Offset+(dg-da)*dd/2,_.Y.Scale,_.Y.Offset+(dh-db)*dd/2),dd)end,function()
W=false
X(false)end)end)
local function Y(Z)
local _,da=aW(),r.Size
return(aa.HeaderReserve+aa.Grip-da.X.Offset)*Z,_.X-(aa.SidebarInset+8+aa.Grip)*Z,n and 6 or ae(_.Y-da.Y.Offset*Z,0,cA()),_.Y-(K.Position.Y.Offset+30)*Z end
local function Z(_,da)
local db=aW()
return _.X.Scale*db.X+_.X.Offset-r.Size.X.Offset*da/2,_.Y.Scale*db.Y+_.Y.Offset-r.Size.Y.Offset*da/2 end
function l.KeepInReach(_,da)
local db,dc=Z(_,da)
local dd,de,df,dg=Y(da)
return _+c(ad(dd,ai(db,de))-db,ad(df,ai(dc,dg))-dc)end
local _={Whole=true,x=0,y=0,vx=0,vy=0}
local function da(db,dc,dd)
_.x,_.y,_.vx,_.vy=r.Position.X.Offset,r.Position.Y.Offset,dc.X,dc.Y
_.to,_.stiffness,_.seen=db,dd,r.Position
ak.Wake(_)end
function _:Step(db)
if r.Position~=self.seen then
return false end
local dc=self.to
self.x,self.vx=ak.Solve(self.x,self.vx,dc.X.Offset,self.stiffness,1,db)
self.y,self.vy=ak.Solve(self.y,self.vy,dc.Y.Offset,self.stiffness,1,db)
local dd=ah(self.x-dc.X.Offset)+ah(self.y-dc.Y.Offset)>.4 or ah(self.vx)+ah(self.vy)>6
self.seen=dd and d(dc.X.Scale,af(self.x+.5),dc.Y.Scale,af(self.y+.5))or dc
r.Position=self.seen
return dd end
local function db(dc,dd)
return dd*(1-math.exp(-dc/(dd*2.5)))end
local dc
local function dd(de,df)
local dg=Z(r.Position,s.Scale)
local dh,di=Y(s.Scale)
if dg<dh-12 or dg>di+12 then
if k.ActiveTab then
return l.EnterPill(dg<dh and"Left"or"Right",de)end end
df=ab(ae(df.X,-750,750),ae(df.Y,-750,750))
local dj=l.KeepInReach(r.Position+c(df.X*.08,df.Y*.08),s.Scale)
dj=d(dj.X.Scale,af(dj.X.Offset+.5),dj.Y.Scale,af(dj.Y.Offset+.5))
dc,l.RestAt=dj,dj
da(dj,df,at.Glide)end
function l:BindDrag(de)
de.InputBegan:Connect(function(df)
if not aK(df)or l.Customizing or e.CantDragForced then
return end
if l.Shape=="up"then
return l.PullSheet(df)end
if l.GoingHome then
l.GoingHome:Cancel()end
_.seen=nil
local dg,dh=df.Position,r.Position
local di,dj=Z(dh,s.Scale)
local dk,dl,dm,dn=Y(s.Scale)
dm,dn=ai(dm,dj)-dj,ad(dn,dj)-dj
local dp=false
aO(df,function(dq)
local dr=dq-dg
dp=dp or dr.Magnitude>2
local ds=ae(dr.Y,dm,dn)
ds+=math.sign(dr.Y-ds)*db(ah(dr.Y-ds),24)
r.Position=dh+c(dr.X,ds)end,function(dq)
if dp then
dd(dh,dq)end end)end)end
K.Active=true
l:BindDrag(K)
local de,df=1,nil
function l.PullSheet(dg)
_.seen=nil
local dh=l.RestAt or r.Position
local di,dj=dg.Position.Y-r.Position.Y.Offset+dh.Y.Offset,0
aO(dg,function(dk)
dj=dk.Y-di
r.Position=dh+c(0,dj>0 and dj or-db(-dj,10))end,function(dk)
if dk.Y>-200 and(dj>90 or dj>12 and dk.Y>700)then
l.AfterPour=function()
r.Position=dh end
e:Toggle(false)elseif dj~=0 then
da(dh,dk,at.Move)end end)end
function l.Arrange()
if not n then
return end
local dg=aW()
local dh=dg.Y>dg.X
local di=dh and"up"or"side"
if dh then
de=ae((dg.X-12)/322,1,1.25)
local dj=ai(dg.Y*.72,640)
r.Size=c(af((dg.X-12)/de),af(dj/de))
r.Position=d(.5,0,1,-af(dj/2)-4)else
de=ae((dg.X-16)/636,1,1.25)
local dj,dk=ai(dg.X-16,820),dg.Y-12
r.Size=c(af(dj/de),af(dk/de))
r.Position=dc and l.KeepInReach(dc,l:FitScale())or ag(.5,.5)end
l.RestAt=r.Position
s.Scale=l:FitScale()
l.Shape=di
K.Visible=not dh
local dj=0
if dh then
local dk=60
O.Position,O.Size=d(0,10,1,-dk-4),d(1,-20,0,dk-4)
O.ScrollingDirection=Enum.ScrollingDirection.X
P.Position,P.Size=d(0,6,1,-dk-6),d(1,-12,0,dk)
Q.Position,Q.Size=c(0,8),d(1,0,1,-dk-18)
if not df then
df=f(a("Frame",{Name="Grabber",AnchorPoint=ab(.5,0),Position=d(.5,0,0,6),Size=c(34,4),BackgroundTransparency=.5,BorderSizePixel=0,ZIndex=22},t),{BackgroundColor3="Rim"})
al(df,2)end else
local dk=bp.TopbarInset
local dl,dm=(dg.X-r.Size.X.Offset*de)/2,6
local dn=if dk.Min.X>dl+20 then ad(0,(dk.Max.Y-dm)/de-8)else 0
local dp=aa.BrandHeight+2+dn
K.Position=c(aa.SidebarInset+8,10+dn)
O.Position,O.Size=c(aa.SidebarInset,dp),d(0,aa.SidebarWidth-aa.SidebarInset*2,1,-dp-14)
O.ScrollingDirection=Enum.ScrollingDirection.Y
P.Position,P.Size=c(8,8),d(0,aa.SidebarWidth-12,1,-16)
Q.Position,Q.Size=c(aa.SidebarWidth,0),d(1,-aa.SidebarWidth,1,0)
dj=ad(0,math.ceil((dk.Min.X-dl)/de)-aa.SidebarWidth-aa.PagePadding)end
l.TitleIndent=dj
if df then
df.Visible=dh end
for dk,dl in ipairs{l.MinimizeButton,l.CustomizeButton,l.SearchButton}do
dl.Position=d(1,dl.Position.X.Offset,0,dh and 14 or 6)end
l.HeaderKey.Position=d(1,-10,0,dh and 17 or 9)
if l.ArrangeTabs then
l.ArrangeTabs()end end
local dg=f(a("Frame",{Name="HeaderKey",AnchorPoint=ab(1,0),Position=d(1,n and-10 or-14,0,14),Size=c(aa.HeaderButtons*aa.HeaderButton-(n and 4 or 0),30),BackgroundTransparency=.88,BorderSizePixel=0,ZIndex=19},t),{BackgroundColor3="LensTint"})
al(dg,10)
f(a("UIStroke",{Transparency=.7},dg),{Color="Rim"})
for dh=1,aa.HeaderButtons-1 do
f(a("Frame",{Name="Split",Position=d(dh/aa.HeaderButtons,0,0,8),Size=d(0,1,1,-16),BackgroundTransparency=.8,BorderSizePixel=0,ZIndex=20},dg),{BackgroundColor3="Rim"})end
l.HeaderKey=dg
local dh=cd(t,"Minimize",n and-8 or-14)
local di=f(a("Frame",{Name="Bar",AnchorPoint=ab(.5,.5),Position=ag(.5,.5),Size=c(11,2),BorderSizePixel=0,ZIndex=21},dh),{BackgroundColor3="TextPrimary"})
al(di,1)
dh.MouseEnter:Connect(function()
ac(di,h.Hover,{Size=c(13,2)})end)
dh.MouseLeave:Connect(function()
ac(di,h.Leave,{Size=c(11,2)})end)
dh.MouseButton1Click:Connect(function()
e:Toggle(false)end)
local dj=cd(t,"Customize",(n and-8 or-14)-aa.HeaderButton)
c8(dj,21)
dj.MouseButton1Click:Connect(function()
e:OpenCustomize()end)
local dk=cd(t,"Search",(n and-8 or-14)-aa.HeaderButton*2)
local dl=aF(dk,"search",nil,15,21)
if dl then
dl.Position=ag(.5,.5)
f(dl,{ImageColor3="TextPrimary"})end
l.MinimizeButton,l.CustomizeButton,l.SearchButton=dh,dj,dk
function l:OnThemeChanged()end
local dm=getmetatable(self).__index
setmetatable(self,{__index=function(dn,dp)
if dp~="KeybindFrame"or dn.Unloaded then
return dm(dn,dp)end
dn.KeybindFrame=cM(q)
return rawget(dn,"KeybindFrame")end})
function l:FitScale()
if n then
return de*e.DPIScale end
local dn=aW()
local dp=r.Size
local dq=ai(1,dn.X*aa.ViewportFill/dp.X.Offset,dn.Y*aa.ViewportFill/dp.Y.Offset)
return ad(.4,dq)*e.DPIScale end
function k:_rescale()
l.Arrange()
if l.Customizing then
return l.Customizing.Place(true)end
s.Scale=l:FitScale()
if not n then
r.Position=l.KeepInReach(r.Position,s.Scale)end end
au.Start()
cO(l)
cP(l)
cQ(l,dk)
cR(l)
l.Pods={}
l.OpenAttachments=function()end
l.PinControl=function()end
cN(l)
l.OpenCursors=function()end
bs,bt=nil,nil
bV(q)
l.Arrange()
local function dn()
bs,bt=nil,nil
k:_rescale()end
local dp=bq.CurrentCamera
if dp then
e:GiveSignal(dp:GetPropertyChangedSignal"ViewportSize":Connect(function()
dn()
if l.OnViewportChanged then
l.OnViewportChanged()end end))end
e:GiveSignal(q:GetPropertyChangedSignal"AbsoluteSize":Connect(dn))
if n then
e:GiveSignal(bp:GetPropertyChangedSignal"TopbarInset":Connect(dn))end
e:GiveSignal(aG.InputBegan:Connect(function(dq)
if not e.PlayerActed and r.Visible and aK(dq)then
local dr,ds,dt=dq.Position,r.AbsolutePosition,r.AbsoluteSize
e.PlayerActed=dr.X>=ds.X and dr.Y>=ds.Y and dr.X<=ds.X+dt.X and dr.Y<=ds.Y+dt.Y end
if aG:GetFocusedTextBox()then
return end
if dq.KeyCode==Enum.KeyCode.F and aG:IsKeyDown(Enum.KeyCode.LeftControl)then
l:OpenSearch()end
local dr=cY(e.ToggleKeybind)
if dr and dq.KeyCode==dr and not l.Listening then
e:Toggle()end end))
function k:SetCornerRadius(dq)
e.CornerRadius=dq
u.Corner.CornerRadius=ap(0,dq)
u.Specular.Size=d(1,-dq*4,0,1)
u.Edge.SliceScale=ad(dq,1)/aa.SliceBaseRadius
w.CornerRadius=ap(0,dq)
if l.Customizing then
l.Customizing.Corner(dq)end end
function k:SetFooter(dq)
S.Text=dq
T()end
function k:SetTitle(dq)
M.Text=dq
l.RetitlePill(dq)end
function k:SetAlwaysOnTop(dq)
k.AlwaysOnTop=dq
q.DisplayOrder=dq and 1000 or 100 end
k._W=l
k.Holder=r
k.Main=t
function k:ShowSetup(dq)
if dq then
dq()else
e:Toggle(true)end end
if i.AutoShow then
e:Toggle(true)end
return k end
cO=function(i)
local j,k,l,m,n=i.Window,i.Sidebar,i.Content,i.DragLayer,i.Scale
local o=aa.SidebarWidth-aa.SidebarInset*2
local p
local function q(r,s)
local t={}
for u,v in ipairs(r)do
if v~=s then
aj(t,v)end end
return t end
local function r()
return 1-(1-cc())*.6 end
local s=a("Frame",{Name="Indicator",BackgroundTransparency=1,Position=c(1,0),Size=d(1,-2,0,aa.TabHeight-2),Visible=false,ZIndex=6},k)
local t=bb(s,11,6,true)
bA(t,7,28,28).Position=d(0,aa.RailX-1,.5,0)
local u=b.Grain(t,7,78,30,424,aM(0,1,.3,.9,1,.3),{ImageColor3="Accent",ImageTransparency=function()
return b.Faint(.25)end})
if u then
u.AnchorPoint=ab(1,.5)
u.Position=d(1,i.Phone and-6 or-30,.5,0)end
local v=bn(s,t,bO.TabLens)
v.length=aa.TabHeight-2
v:SetTarget(function()
local w=j.ActiveTab
if not w then
return 0 end
return(if p and p.tab==w then w.SlotY else w.Entry.Position.Y.Offset)+1 end)
local w,x,y
local function z()
if y then
return end
local A=a("Frame",{Name="DropSlot",BackgroundTransparency=1,Size=d(1,0,0,aa.TabHeight),ZIndex=5},k)
w=f(a("Frame",{AnchorPoint=ab(.5,.5),Position=ag(.5,.5),Size=ag(1,1),BackgroundTransparency=1,BorderSizePixel=0,ZIndex=5},A),{BackgroundColor3="LensTint"})
al(w,aa.TabRadius)
x=f(a("UIStroke",{Transparency=1},w),{Color="Rim"})
y=bn(A,w,bO.Slot)
y:SetTarget(function()
return p and p.tab.SlotY or 0 end)end
local function A(B)
if not B.Open or#B.Sections==0 then
return 0 end
return aa.DrawerPadTop+#B.Sections*aa.SubHeight+aa.DrawerPadBottom end
local function B(C)
return aa.DrawerPadTop+(C-1)*aa.SubHeight+(aa.SubHeight-aa.BeadHeight)/2 end
local function C(D)
local E={Whole=true,at=0,speed=0,to=0,drawer=0,pace=0,drawerTo=0}
function E:Step(F)
if p and p.tab==D then
return false end
self.at,self.speed=ak.Solve(self.at,self.speed,self.to,at.Move,1,F)
self.drawer,self.pace=ak.Solve(self.drawer,self.pace,self.drawerTo,260,1,F)
if ah(self.at-self.to)+ah(self.drawer-self.drawerTo)>.3 or ah(self.speed)+ah(self.pace)>6 then
return true end
self.at,self.speed,self.drawer,self.pace=self.to,0,self.drawerTo,0
return false end
local F=aE()
function E:Render()
if p and p.tab==D then
return end
local G=af(self.at+.5)
if i.Shape=="up"then
return F(D.Entry,"Position",c(G,0))end
F(D.Entry,"Position",d(.5,0,0,G))
local H=af(self.drawer+.5)
F(D.Drawer,"Size",d(1,0,0,H))
F(D.Entry,"Size",d(1,0,0,aa.TabHeight+H))end
function E:Go(G,H,I)
self.to,self.drawerTo=G,H
if I and(self.at~=G or self.drawer~=H)then
return ak.Wake(self)end
self.at,self.speed,self.drawer,self.pace=G,0,H,0 end
function E:Fresh()
F=aE()end
return E end
local D=nil
local E
local F=0
local function G(H,I)
local J=i.Holder.Size.X.Offset+k.Size.X.Offset
local K=#j.Tabs
F=af(K<=5 and J/ad(1,K)or ad(58,J/5.35))
for L,M in ipairs(I or j.Tabs)do
M.SlotY=(L-1)*F
M.Entry.AnchorPoint,M.Entry.Size=Vector2.zero,d(0,F,1,0)
M.Mover:Go(M.SlotY,0,H)
if not H then
M.Mover:Render()end end
k.CanvasSize=c(K*F,0)
D=K*F
local L=table.find(I or j.Tabs,j.ActiveTab)
if not L then
return end
if not E then
E=bA(k,5,44,27)end
E.Visible=true
local M={Position=c(af((L-.5)*F),18)}
if H then
ac(E,h.Move,M)else
E.Position=M.Position end
if p then
return end
local N={CanvasPosition=ab(ae((L-.5)*F-J/2,0,ad(0,K*F-J))*n.Scale,0)}
if H then
ac(k,h.Move,N)else
k.CanvasPosition=N.CanvasPosition end end
local function H(I,J)
if i.Shape=="up"then
return G(I,J)end
local K=0
for L,M in ipairs(J or j.Tabs)do
local N,O=M.Mover,A(M)
M.SlotY=K
if N.to~=K or N.drawerTo~=O or not I then
N:Go(K,O,I)
if not I then
N:Render()end end
K+=aa.TabHeight+O+aa.TabGap end
local L=ad(0,K-aa.TabGap)
if L~=D then
D=L
k.CanvasSize=c(0,L)end
if I then
v:Wake(.7)else
v:Snap()end end
local function I(J,K)
local L=J==j.ActiveTab
local function M(N,O,P)
if not K or N[O]~=P then
ac(N,h.Hover,{[O]=P})end end
M(J.Label,"TextColor3",L and g.TextPrimary or g.TextSecondary)
J.Label.FontFace=L and aw.Bold or aw.Medium
M(J.Mark,J.MarkColor,L and aD()or g.Glyph)
if J.MarkTile then
M(J.MarkTile,"BackgroundTransparency",L and 1 or.9)end
for N,O in ipairs(J.ChevronParts)do
M(O,J.ChevronColor,L and g.TextSecondary or g.TextMuted)end
M(J.Hover,"BackgroundTransparency",1)end
local function J()
for K,L in ipairs(j.Tabs)do
I(L)end end
local function K(L)
L.EffectToken+=1
local M=L.EffectToken
L.Fold(true)
L.BuildDrawer()
for N,O in ipairs(L.Sections)do
local P=O.Label
P.TextTransparency=1
P.Position=c(aa.SubLabelX+8,0)
as(.06+N*.035,function()
if L.EffectToken~=M then
return end
ac(P,h.Enter,{TextTransparency=0,Position=c(aa.SubLabelX,0)})end)end
L.BeadBody.BackgroundTransparency=1
as(.14,function()
if L.EffectToken~=M then
return end
ac(L.BeadBody,h.Enter,{BackgroundTransparency=r()})end)end
local function L(M)
M.EffectToken+=1
M.Fold(false)
if not M.Bead then
return end
ac(M.BeadBody,h.Exit,{BackgroundTransparency=1})
for N,O in ipairs(M.Sections)do
ac(O.Label,h.Exit,{TextTransparency=1,Position=c(aa.SubLabelX,0)})end end
local M={Whole=true,at=0,speed=0,lag=0,lagSpeed=0,strip={}}
local function N(O,P,Q)
local R,S=i.Shape=="up",i.Holder.Size.Y.Offset+l.Size.Y.Offset
if R~=M.flat then
M:Finish()end
M.flat,M.full=R,R and i.Holder.Size.X.Offset or S
local T,U,V=M.strip,nil,false
for W,X in ipairs(T)do
if X.Tab==P then
U,V=X.At,true
table.remove(T,W)
break end end
if not U then
local W=Q>0 and O or P
U=Q*(R and M.full or ai(S,W and W.Tall or S))end
for W,X in ipairs(T)do
X.At-=U end
if O then
aj(T,{Tab=O,At=-U})end
M.new,M.way,M.at=P,Q,M.at+U
M.lag,M.lagSpeed=V and 0 or 1,0
M:Render()
ak.Wake(M)end
function M:Step(O)
self.at,self.speed=ak.Solve(self.at,self.speed,0,at.Move,1,O)
self.lag,self.lagSpeed=ak.Solve(self.lag,self.lagSpeed,0,at.Glide,1,O)
if ah(self.at)>.4 or self.lag>.01 or ah(self.speed)>8 then
return true end
self.at,self.speed,self.lag,self.lagSpeed=0,0,0,0
return false end
function M:Place(O,P,Q,R)
O.Page.Position=self.flat and c(P,0)or c(0,P)
if self.flat or i.Phone or not O.Left or not Q then
return end
O.Left.Position,O.Right.Position=c(0,Q),d(.5,aa.ColumnGap/2,0,R)end
function M:Render()
if not self.new then
return end
local O,P=af(self.at+.5),self.way*self.lag
self:Place(self.new,O,af(P*14+.5),af(P*40+.5))
for Q=#self.strip,1,-1 do
local R=self.strip[Q]
if ah(O+R.At)>=self.full-1 or self.at==0 then
R.Tab.Page.Visible=false
self:Place(R.Tab,0,0,0)
table.remove(self.strip,Q)else
self:Place(R.Tab,O+R.At)end end end
function M:Finish()
self.at,self.speed,self.lag,self.lagSpeed=0,0,0,0
self:Render()end
local function O(P,Q,R)
local S=P.ActiveSection
if S==Q then
return end
P.ActiveSection=Q
if not P.Bead then
return end
if S then
ac(S.Label,h.Hover,{TextColor3=g.TextMuted})end
P.Bead:SetTarget(B(Q.Index))
if R then
Q.Label.TextColor3=g.TextPrimary
P.Bead:Snap()else
ac(Q.Label,h.Hover,{TextColor3=g.TextPrimary})end end
local function P()
local Q=k.CanvasPosition
return(i.Shape=="up"and Q.X or Q.Y)/n.Scale end
local function Q(R)
local S=k.Position
if i.Shape=="up"then
return ab(S.X.Offset+R-P(),i.Holder.Size.Y.Offset+S.Y.Offset)end
return ab(S.X.Offset,S.Y.Offset+R-P())end
local function R(S)
if not y then
return end
if S then
y:Snap()end
ac(w,S and h.Enter or h.Exit,{BackgroundTransparency=S and.94 or 1})
ac(x,S and h.Enter or h.Exit,{Transparency=S and.55 or 1})end
local function S(T,U)
local V=0
for W,X in ipairs(U)do
local Y=if i.Shape=="up"then F else aa.TabHeight+aa.TabGap+A(X)
if T<V+Y/2 then
return W end
V+=Y end
return#U+1 end
local T={Whole=true,x=0,y=0,vx=0,vy=0}
function T:Step(U)
local V=p
if not V then
return false end
local W,X=V.tab,i.Shape=="up"
if V.releasing then
local Y=Q(W.SlotY)
self.x,self.vx=ak.Solve(self.x,self.vx,Y.X,at.Move,1,U)
self.y,self.vy=ak.Solve(self.y,self.vy,Y.Y,at.Move,1,U)
if ah(Y.X-self.x)+ah(Y.Y-self.y)>.4 or ah(self.vx)+ah(self.vy)>8 then
return true end
V.releasing()
return false end
self.x,self.y=V.start.X+V.dx,V.start.Y+V.dy
local Y=k.Position
local Z=X and i.Holder.Size.X.Offset+k.Size.X.Offset or i.Holder.Size.Y.Offset+k.Size.Y.Offset
local _=X and self.x-Y.X.Offset or self.y-Y.Y.Offset
local da,db=X and F or aa.TabHeight,ad(0,(D or 0)-Z)
local dc=if _<16 then _-16 elseif _+da>Z-16 then _+da-Z+16 else 0
local dd=P()
local de=ae(dd+ae(dc*12,-520,520)*U,0,db)
local df=dc~=0 and ah(de-dd)>.01
if df then
k.CanvasPosition=(X and ab(de,0)or ab(0,de))*n.Scale end
local dg=X and ah(V.dy)>90 or not X and self.x-Y.X.Offset>o*.75
local dh=q(V.first,W)
local di=dg and V.slot0 or S(_+de,dh)
if di~=V.slot then
V.slot=di
aj(dh,di,W)
V.order=dh
H(true,dh)
ar"Tick"end
return df end
function T:Render()
if not p then
return end
p.tab.Entry.Position=c(af(self.x+p.width/2+.5),af(self.y+.5))
v:Wake(.1)
if y then
y:Wake(.1)end end
local function U(V)
if p then
return end
i:ClosePopup()
i:HideTooltip()
local W,X=i.Shape=="up",V.Open
if X then
V.Open=false
V.EffectToken+=1
V.Fold(false)end
if V.Bead then
V.BeadBody.BackgroundTransparency=1
for Y,Z in ipairs(V.Sections)do
Z.Label.TextTransparency=1 end end
local Y=Q(W and V.Entry.Position.X.Offset or V.Entry.Position.Y.Offset)
local Z=W and F or o
p={tab=V,width=Z,wasOpen=X,start=Y,dx=0,dy=0,first=table.clone(j.Tabs),order=j.Tabs,began=os.clock()}
p.slot0=table.find(j.Tabs,V)
p.slot=p.slot0
T.x,T.y,T.vx,T.vy=Y.X,Y.Y,0,0
V.Entry.Parent,V.Entry.AnchorPoint=m,ab(.5,0)
V.Entry.Size=c(Z,W and i.Holder.Size.Y.Offset*k.Size.Y.Scale+k.Size.Y.Offset or aa.TabHeight)
V.Drawer.Size=d(1,0,0,0)
V.Entry.Position=c(Y.X+Z/2,Y.Y)
V.EntryScale=V.EntryScale or a("UIScale",{Scale=1},V.Entry)
V.LiftShadow=V.LiftShadow or bk(V.Entry,14,1,8)
ac(V.EntryScale,h.Enter,{Scale=aa.LiftScale})
ac(V.LiftShadow,h.Enter,{ImageTransparency=.35})
V.LiftRim=V.LiftRim or f(a("UIStroke",{ApplyStrokeMode=Enum.ApplyStrokeMode.Border,Transparency=1},V.Button),{Color="Rim"})
ac(V.LiftRim,h.Enter,{Transparency=.35})
ac(V.Label,h.Hover,{TextColor3=g.TextPrimary})
ac(V.Mark,h.Hover,{[V.MarkColor]=g.Accent})
V.Button.BackgroundColor3=a0(.3)
ac(V.Button,h.Press,{BackgroundTransparency=.04})
v:SetPressed(false)
k.ScrollingEnabled=false
if not W then
z()
if j.ActiveTab~=V then
R(true)end end
ar"Press"
H(true)
ak.Wake(T)end
local function V(W,X,Y)
local Z=p
if not Z then
return end
local _=Z.tab
if Y then
Z.order=Z.first
H(true,Z.order)end
local function da()
if p~=Z then
return end
p=nil
local db=Z.order~=j.Tabs
if db then
db=false
for dc,dd in ipairs(Z.order)do
db=db or j.Tabs[dc]~=dd end end
j.Tabs=Z.order
_.Entry.Parent,_.Entry.AnchorPoint=k,i.Shape=="up"and Vector2.zero or ab(.5,0)
_.Mover:Fresh()
_.Mover:Go(_.SlotY,0)
_.Mover:Render()
ac(_.EntryScale,h.Move,{Scale=1})
ac(_.LiftShadow,h.Move,{ImageTransparency=1})
ac(_.Button,h.Move,{BackgroundTransparency=1}).Completed:Connect(function()
if not(p and p.tab==_)then
_.Button.BackgroundColor3=g.LensTint end end)
ac(_.LiftRim,h.Move,{Transparency=1})
R(false)
k.ScrollingEnabled=true
if Z.wasOpen and j.ActiveTab==_ and#_.Sections>0 then
_.Open=true
K(_)end
H(not W)
J()
if not db then
return end
local dc=j:GetTabOrder()
if j.OnTabOrderChanged then
return task.spawn(j.OnTabOrderChanged,dc)end
ay.TabOrder[i.Info.Title]=dc
bc()end
if W then
return da()end
if Z.releasing then
return end
Z.releasing=da
X=X/n.Scale
T.vx,T.vy=ae(X.X,-900,900),ae(X.Y,-900,900)
ar"ToggleOff"
ak.Wake(T)end
i.EndTabDrag=function()
V(true)end
local W=false
local function X()
local Y=ay.TabOrder[i.Info.Title]
if W or typeof(Y)~="table"then
return end
W=true
task.defer(function()
W=false
if not e.Unloaded and not j.OnTabOrderChanged and not j.Ordered then
j:_order(Y)end end)end
function j:AddTab(Y,Z,_)
if typeof(Y)=="table"then
Z,_,Y=Y.Icon,Y.Description,Y.Name end
local da=cj(i)
da.Name=Y
local db=setmetatable({Name=Y,Description=_,Sections={},Open=false,EffectToken=0,SlotY=0,CardOrder=0},da.Meta)
db.Host=da
local function dc()
return j.ActiveTab==db end
local dd=a("Frame",{Name="Tab_"..Y,AnchorPoint=ab(.5,0),BackgroundTransparency=1,Size=d(1,0,0,aa.TabHeight),ZIndex=10},k)
local de=f(a("TextButton",{Name="Button",Text="",AutoButtonColor=false,BackgroundTransparency=1,BorderSizePixel=0,Size=d(1,0,0,aa.TabHeight),ZIndex=10},dd),{BackgroundColor3="LensTint"})
al(de,aa.TabRadius)
local df=de
local function dg()
return dc()and aD()or g.Glyph end
db.IconImage=aF(de,Z,Y,aa.IconSize+2,11)
if db.IconImage then
db.IconImage.Position=d(0,aa.RailX,.5,0)
f(db.IconImage,{ImageColor3=dg})
db.Mark,db.MarkColor=db.IconImage,"ImageColor3"else
db.MarkTile=f(a("Frame",{Name="Icon",AnchorPoint=ab(.5,.5),Position=d(0,aa.RailX,.5,0),Size=c(22,22),BorderSizePixel=0,ZIndex=11},de),{BackgroundColor3="LensTint",BackgroundTransparency=function()
return dc()and 1 or.9 end})
al(db.MarkTile,7)
db.Mark,db.MarkColor=f(aq(db.MarkTile,{Text=b.Initial(Y),TextSize=12,TextXAlignment=ao.Center,TextTruncate=Enum.TextTruncate.None,Size=ag(1,1),ZIndex=12},true),{TextColor3=dg}),"TextColor3"end
db.Label=f(aq(de,{Name="Label",Text=Y,TextSize=14,Position=c(aa.IconX+aa.IconSize+12,0),Size=d(1,-(aa.IconX+aa.IconSize+12+28),1,0),ZIndex=11}),{TextColor3=function()
return dc()and g.TextPrimary or g.TextSecondary end,FontFace=function()
return dc()and aw.Bold or aw.Medium end})
db.Fold,db.Chevron,db.ChevronParts,db.ChevronColor=b_(de,11,function()
return dc()and g.TextSecondary or g.TextMuted end)
db.Chevron.Visible=false
local dh=a("Frame",{Name="Drawer",BackgroundTransparency=1,ClipsDescendants=true,Position=c(0,aa.TabHeight),Size=d(1,0,0,0),ZIndex=10},dd)
db.Entry,db.Button,db.Hover,db.Drawer=dd,de,df,dh
local di,dj,dk,dl
local dm=0
if i.Phone then
_=nil end
da:Mount(function()
di=a("Frame",{Name="Page_"..Y,BackgroundTransparency=1,Size=ag(1,1),Visible=j.ActiveTab==db,ZIndex=5})
local dn=a("Frame",{Name="Header",BackgroundTransparency=1,Active=true,Size=d(1,0,0,aa.PageHeaderHeight),ZIndex=5},di)
i:BindDrag(dn)
db.PageTitle=f(aq(dn,{Name="Title",Text=Y,TextSize=20,Position=c(aa.PagePadding+4,_ and 12 or 0),Size=d(1,-(aa.PagePadding+aa.HeaderReserve),0,_ and 24 or aa.PageHeaderHeight),ZIndex=6}),{TextColor3="TextPrimary"})
if i.Phone then
i.PlaceTitle(db)end
if _ then
f(aq(dn,{Text=_,FontFace=av,TextSize=12,Position=c(aa.PagePadding+4,36),Size=d(1,-(aa.PagePadding+aa.HeaderReserve),0,16),ZIndex=6}),{TextColor3="TextMuted"})end
dj=a("ScrollingFrame",{Name="Scroller",BackgroundTransparency=1,BorderSizePixel=0,Position=c(0,aa.PageHeaderHeight),Size=d(1,-4,1,-aa.PageHeaderHeight),CanvasSize=d(),AutomaticCanvasSize=Enum.AutomaticSize.Y,ScrollBarThickness=3,ScrollBarImageTransparency=.6,ScrollingDirection=Enum.ScrollingDirection.Y,ZIndex=5},di)
f(dj,{ScrollBarImageColor3="Glyph"})
a("UIPadding",{PaddingTop=ap(0,2),PaddingBottom=ap(0,aa.PagePadding),PaddingLeft=ap(0,aa.PagePadding),PaddingRight=ap(0,aa.PagePadding-4)},dj)
a("UIListLayout",{Padding=ap(0,aa.ColumnGap),SortOrder=Enum.SortOrder.LayoutOrder},dj)
local dp=a("Frame",{Name="Columns",BackgroundTransparency=1,Size=d(1,0,0,0),AutomaticSize=Enum.AutomaticSize.Y,LayoutOrder=2},dj)
local function dq(dr)
local ds=a("Frame",{Name=dr,BackgroundTransparency=1,Position=d(dr=="Left"and 0 or.5,dr=="Left"and 0 or aa.ColumnGap/2,0,0),Size=d(.5,-aa.ColumnGap/2,0,0),AutomaticSize=Enum.AutomaticSize.Y},dp)
a("UIListLayout",{Padding=ap(0,aa.ColumnGap),SortOrder=Enum.SortOrder.LayoutOrder},ds)
return ds end
dk,dl=dq"Left",dq"Right"
db.Columns,db.Left,db.Right=dp,dk,dl
if i.Phone then
i.ArrangeColumns(db)end
db.Page,db.Scroller=di,dj
dj:GetPropertyChangedSignal"CanvasPosition":Connect(function()
if os.clock()<dm or#db.Sections==0 then
return end
local dr,ds=dj.AbsolutePosition.Y,n.Scale
local dt=db.Sections[1]
local du=dt.Box.Card.AbsolutePosition.Y
for dv,dw in ipairs(db.Sections)do
local dx=if dw==db.Sections[1]then du else dw.Box.Card.AbsolutePosition.Y
if(dx-dr)/ds<=48 and dx>=du then
dt,du=dw,dx end end
O(db,dt,false)end)end)
da.Attach=function()
di.Parent=l end
local function dn(dp)
local dq=dp.Box.Card.AbsolutePosition.Y-dj.AbsolutePosition.Y+dj.CanvasPosition.Y-2*n.Scale
local dr=ad(0,dj.AbsoluteCanvasSize.Y-dj.AbsoluteSize.Y)
dm=os.clock()+h.Move.Time+.05
ac(dj,h.Move,{CanvasPosition=ab(0,ae(dq,0,dr))})end
function db:_reveal(dp,dq)
if not dp or not dj then
return end
local dr,ds=dp.AbsolutePosition.Y-dj.AbsolutePosition.Y,dj.AbsoluteSize.Y
local dt=ad(0,dj.AbsoluteCanvasSize.Y-ds)
if dr<0 or dr+dp.AbsoluteSize.Y>ds then
ac(dj,h.Move,{CanvasPosition=ab(0,ae(dj.CanvasPosition.Y+dr-ds*.3,0,dt))})end
if not dq then
return end
local du=a("Frame",{Name="Mark",BackgroundTransparency=1,Position=c(-6,-3),Size=d(1,12,1,6),ZIndex=9},dp)
al(du,8)
local dv=f(a("UIStroke",{Thickness=1.5,Transparency=1},du),{Color="Accent"})
ac(dv,h.Enter,{Transparency=.1})
as(1.2,function()
ac(dv,h.Move,{Transparency=1})end)
as(1.2+h.Move.Time,function()
du:Destroy()end)end
function db:Show()
if p then
return end
i:ClosePopup()
i:HideTooltip()
if j.ActiveTab==db then
if#db.Sections>0 and not i.Phone then
db.Open=not db.Open
if db.Open then
K(db)else
L(db)end
H(true)end
return end
local dp=j.ActiveTab
aA.Release()
if dp and dp.Host.Built then
dp.Tall=aa.PageHeaderHeight+dp.Scroller.AbsoluteCanvasSize.Y/n.Scale+10 end
da.Scope.hidden=false
da:Build()
cV(da.Scope)
da:CatchUp()
j.ActiveTab=db
ar"Tab"
for dq,dr in ipairs(j.Tabs)do
if dr~=db and dr.Open then
dr.Open=false
L(dr)end end
if dp then
dp.Host.Scope.hidden=true end
di.Visible=true
N(dp and dp.Host.Built and dp or nil,db,dp and table.find(j.Tabs,db)<table.find(j.Tabs,dp)and-1 or 1)
if#db.Sections>0 and not i.Phone then
db.Open=true
K(db)end
H(true)
if dp then
I(dp)end
I(db)end
de.MouseEnter:Connect(function()
if j.ActiveTab~=db and not p then
ac(df,h.Hover,{BackgroundTransparency=.94})
ac(db.Label,h.Hover,{TextColor3=g.TextPrimary})end end)
de.MouseLeave:Connect(function()
if p and p.tab==db then
return end
ac(df,h.Leave,{BackgroundTransparency=1})
if j.ActiveTab~=db then
ac(db.Label,h.Leave,{TextColor3=g.TextSecondary})end
v:SetPressed(false)end)
de.MouseButton1Down:Connect(function()
if j.ActiveTab==db and not p then
v:SetPressed(true)end
da:Build()end)
de.MouseButton1Up:Connect(function()
v:SetPressed(false)end)
de.MouseButton1Click:Connect(function()
if db.SuppressClick then
db.SuppressClick=false
return end
db:Show()end)
de.InputBegan:Connect(function(dp)
if not aK(dp)or p then
return end
db.SuppressClick=false
local dq,dr=dp.UserInputType==Enum.UserInputType.Touch,dp.Position
local ds,dt,du=false,false,nil
local function dv()
if p or dt or e.Unloaded or#j.Tabs<2 then
return end
ds,db.SuppressClick=true,true
U(db)end
if dq then
du=as(aa.DragHold,dv)end
aO(dp,function(dw)
local dx=dw-dr
if not ds and not dt and dx.Magnitude>=aa.DragSlop then
if dq then
dt=true else
dv()end end
if not ds or not p or p.releasing then
return end
p.dx,p.dy=dx.X/n.Scale,dx.Y/n.Scale
ak.Wake(T)end,function(dw,dx)
if du then
pcall(task.cancel,du)end
if not ds or not p then
return end
local dy=p.slot==p.slot0 and os.clock()-p.began<.25
V(dy,dw,dx)
if dy and not dx then
db:Show()end end)end)
local function dp(dq)
local dr=a("TextButton",{Name="Sub_"..dq.Name,Text="",AutoButtonColor=false,BackgroundTransparency=1,Position=c(0,aa.DrawerPadTop+(dq.Index-1)*aa.SubHeight),Size=d(1,0,0,aa.SubHeight),ZIndex=11},dh)
dq.Label=f(aq(dr,{Name="Label",Text=dq.Title,FontFace=av,TextSize=13,TextTransparency=db.Open and 0 or 1,Position=c(aa.SubLabelX,0),Size=d(1,-(aa.SubLabelX+8),1,0),ZIndex=12}),{TextColor3=function()
return db.ActiveSection==dq and g.TextPrimary or g.TextMuted end})
dr.MouseEnter:Connect(function()
if db.ActiveSection~=dq then
ac(dq.Label,h.Hover,{TextColor3=g.TextSecondary})end end)
dr.MouseLeave:Connect(function()
if db.ActiveSection~=dq then
ac(dq.Label,h.Leave,{TextColor3=g.TextMuted})end end)
dr.MouseButton1Click:Connect(function()
O(db,dq,false)
dn(dq)end)end
local function dq()
local dr=a("Frame",{Name="Bead",BackgroundTransparency=1,Position=c(aa.SubLabelX-12,0),Size=d(1,12-aa.SubLabelX,0,aa.BeadHeight),ZIndex=11},dh)
local ds=bb(dr,8,11)
f(ds,{BackgroundTransparency=function()
return db.Open and r()or 1 end})
return dr,ds end
function db.BuildDrawer()
if db.Bead then
return end
local dr,ds=dq()
db.BeadBody=ds
db.Bead=bn(dr,db.BeadBody,bO.Bead)
for dt,du in ipairs(db.Sections)do
dp(du)end
if db.ActiveSection then
db.Bead:SetTarget(B(db.ActiveSection.Index))
db.Bead:Snap()end end
local function dr(ds,dt)
local du=#db.Sections+1
local dv={Name=ds,Title=ds,Index=du,Box=dt}
aj(db.Sections,dv)
if du==1 then
db.Chevron.Visible=not i.Phone end
if not db.ActiveSection then
db.ActiveSection=dv end
if db.Bead then
dp(dv)end
if j.ActiveTab==db and not db.Open and not i.Phone then
db.Open=true
db.BuildDrawer()
db.Fold(true)
db.BeadBody.BackgroundTransparency=r()
for dw,dx in ipairs(db.Sections)do
dx.Label.TextTransparency=0 end end
if i.Shape~="up"then
H(false)end
return dv end
local function ds()
db.CardOrder+=1
return db.CardOrder end
function db:AddLeftGroupbox(dt,du,dv)
local dw=cn(i,da,function()
return dk end,dt,du,ds(),dv)
dr(dt,dw)
return dw end
function db:AddRightGroupbox(dt,du,dv)
local dw=cn(i,da,function()
return dl end,dt,du,ds(),dv)
dr(dt,dw)
return dw end
local function dt(du,dv)
local dw=cL(i,da,du,ds())
local dx=dr(dv or"Tabbox",dw)
local dy=dw.AddTab
function dw:AddTab(dz)
local dA=dy(dw,dz)
if not dv then
local dB={}
for dC,dD in ipairs(dw.Tabs)do
aj(dB,dD.Name)end
dx.Title=table.concat(dB," / ")
if dx.Label then
dx.Label.Text=dx.Title end end
return dA end
return dw end
function db:AddLeftTabbox(du)
return dt(function()
return dk end,du)end
function db:AddRightTabbox(du)
return dt(function()
return dl end,du)end
local du,dv
local function dw(dx)
local function dy()
return if du.IsNormal then a8()else g.Warning end
if not dv then
if dx.Visible==false then
return end
local dz=a("Frame",{Name="WarningBox",Size=d(1,0,0,0),AutomaticSize=Enum.AutomaticSize.Y,LayoutOrder=1,Visible=false},dj)
f(bX(dz,aa.CardRadius),{Color=dy,Transparency=function()
return.6 end})
local dA=a("Frame",{BackgroundTransparency=1,Size=d(1,0,0,0),AutomaticSize=Enum.AutomaticSize.Y},dz)
a("UIPadding",{PaddingTop=ap(0,11),PaddingBottom=ap(0,12),PaddingLeft=ap(0,52),PaddingRight=ap(0,14)},dA)
a3(dA,2)
local dB=f(a("Frame",{Name="Tile",BackgroundTransparency=.8,BorderSizePixel=0,Position=c(12,12),Size=c(28,28),ZIndex=3},dz),{BackgroundColor3=dy})
al(dB,8)
dv={Box=dz,Tile=dB}
dv.Title=f(aq(dA,{TextSize=14,Size=d(1,0,0,18),LayoutOrder=1}),{TextColor3="TextPrimary"})
dv.Text=f(aq(dA,{FontFace=av,TextSize=13,RichText=true,TextWrapped=true,TextTruncate=Enum.TextTruncate.None,TextYAlignment=Enum.TextYAlignment.Top,Size=d(1,0,0,0),AutomaticSize=Enum.AutomaticSize.Y,LayoutOrder=2}),{TextColor3="TextSecondary"})end
local dz=if dx.IsNormal then"info"else"triangle-alert"
if dv.Name~=dz then
dv.Name=dz
if dv.Sign then
dv.Sign:Destroy()end
dv.Sign=aF(dv.Tile,dz,nil,17,4)
if dv.Sign then
dv.Sign.Position=ag(.5,.5)
f(dv.Sign,{ImageColor3=dy})else
dv.Sign=f(aq(dv.Tile,{Text=dx.IsNormal and"i"or"!",TextSize=15,TextXAlignment=ao.Center,Size=ag(1,1),ZIndex=4}),{TextColor3=dy})end
dv.Tile.BackgroundColor3=dy()
dv.Box:FindFirstChildOfClass"UIStroke".Color=dy()end
dv.Box.Visible=dx.Visible~=false
dv.Title.Text=dx.Title or"Notice"
dv.Text.Text=dx.Text or""end
function db:UpdateWarningBox(dx)
local dy=du~=nil
du=bR(du or{},dx)
du.Visible=(dx or{}).Visible
if da.Built then
dw(du)elseif not dy then
da:Mount(function()
dw(du)end)end end
function db:SelectSection(dx)
for dy,dz in ipairs(db.Sections)do
if dz.Name==dx then
da:Build()
O(db,dz,false)
dn(dz)
return end end end
db.Mover=C(db)
aj(j.Tabs,db)
X()
if not j.ActiveTab then
j.ActiveTab=db
da.Scope.hidden=false
da:Schedule()
s.Visible=i.Shape~="up"end
if i.Shape=="up"then
i.DressTab(db)end
H(false)
I(db,true)
return db end
function i.DressTab(Y)
local Z=i.Shape=="up"
local _,da=Y.Button:FindFirstChild"Icon",Y.Label
Y.Button.Size=Z and ag(1,1)or d(1,0,0,aa.TabHeight)
if _ then
_.Position=Z and d(.5,0,0,18)or d(0,aa.RailX,.5,0)end
a7[da],da.TextSize=nil,Z and 11 or 14
if not Z then
aR(da)end
da.TextXAlignment=Z and ao.Center or ao.Left
da.Position=Z and c(1,34)or c(aa.IconX+aa.IconSize+12,0)
da.Size=Z and d(1,-2,0,15)or d(1,-(aa.IconX+aa.IconSize+12+20),1,0)
if not Z then
Y.Entry.AnchorPoint=ab(.5,0)end end
function i.ArrangeColumns(Y)
local Z=Y.Columns
if not Z then
return end
local _,da=i.Shape=="up",Z:FindFirstChildOfClass"UIListLayout"
if _ and not da then
a("UIListLayout",{Padding=ap(0,aa.ColumnGap),SortOrder=Enum.SortOrder.LayoutOrder},Z)elseif da and not _ then
da:Destroy()end
for db,dc in ipairs{"Left","Right"}do
local dd=Z[dc]
dd.LayoutOrder=db
dd.Size=_ and ag(1,0)or d(.5,-aa.ColumnGap/2,0,0)
dd.Position=_ and d()or d(db==1 and 0 or.5,db==1 and 0 or aa.ColumnGap/2,0,0)end end
function i.PlaceTitle(Y)
local Z=aa.PagePadding+4+(i.TitleIndent or 0)
Y.PageTitle.Position=c(Z,0)
Y.PageTitle.Size=d(1,-(Z+aa.HeaderReserve),0,aa.PageHeaderHeight)end
function i.ArrangeTabs()
if p then
i.EndTabDrag()end
local Y=i.Shape=="up"
s.Visible=not Y and j.ActiveTab~=nil
if E then
E.Visible=Y end
for Z,_ in ipairs(j.Tabs)do
i.DressTab(_)
_.Mover:Fresh()
if rawget(_,"Columns")then
i.ArrangeColumns(_)end
if rawget(_,"PageTitle")then
i.PlaceTitle(_)end end
H(false)end
function j:GetTabOrder()
local Y={}
for Z,_ in ipairs(j.Tabs)do
Y[Z]=_.Name end
return Y end
function j:SetTabOrder(Y)
j.Ordered=true
j:_order(Y)end
function j:_order(Y)
if p then
return end
local Z,_,da={},{},{}
for db,dc in ipairs(j.Tabs)do
Z[dc.Name]=dc end
for db,dc in ipairs(Y)do
local dd=Z[dc]
if dd and not da[dd]then
aj(_,dd)
da[dd]=true end end
for db,dc in ipairs(j.Tabs)do
if not da[dc]then
aj(_,dc)end end
j.Tabs=_
H(true)end end
do
local i={Tuck={Length=62,Depth=9,Radius=5,Join=9},Rest={Length=104,Depth=40,Radius=15,Join=13},ListWidth=188,ListHead=44,ListFoot=42,ListRow=34,ListRadius=18,ListJoin=16,FloatHeight=42,Magnet=72,Catch=30,Pull=74,TuckAfter=4}
local j={Tuck={Length=66,Depth=11,Radius=6,Join=10},Rest={Length=110,Depth=44,Radius=16,Join=14},ListWidth=196,ListHead=46,ListFoot=38,ListRow=44,ListRadius=18,ListJoin=16,FloatHeight=46,Magnet=72,Catch=34,Pull=84,TuckAfter=4}
local k,l,m,n=a1,aX,bm,aL
local o={"Top","Right","Bottom","Left"}
local p=aq
local q=.35
local r=.15
cP=function(s)
local function t(u,v)
return p(u,v,true)end
local u,v,w,x=s.Window,s.Holder,s.Scale,s.Info
local y=x.BubbleText or((x.Title~=""and x.Title)or"Menu")
local z=if e.IsMobile then j else i
local A=false
local B=0
local C
local function D()
local E={mode="Hidden",docked=true,s=0,sGoal=0,sSpeed=0}
local F=a("ScreenGui",{Name="FishyUIPill",ResetOnSpawn=false,IgnoreGuiInset=true,ScreenInsets=Enum.ScreenInsets.None,ClipToDeviceSafeArea=false,ZIndexBehavior=Enum.ZIndexBehavior.Sibling,DisplayOrder=s.ScreenGui.DisplayOrder+1},nil)
local G=a("Frame",{Name="Bubble",BackgroundTransparency=1,Visible=false},F)
local H=bk(G,17,"ShadowTransparency",1)
local I=a("Frame",{Name="Body",BackgroundColor3=an(1,1,1),BorderSizePixel=0,Size=ag(1,1),ZIndex=2},G)
local J=aE()
local K=al(I,z.Rest.Radius)
f(a("UIGradient",{Rotation=90},I),{Color=bW})
local L=bw(I,z.Rest.Radius,.8,3)
local M=f(a("UIStroke",{Transparency=a9()},I),{Color="Rim"})
local N={}
for O=1,2 do
N[O]=bz(G,3)
N[O].size=0 end
local O=a("Frame",{Name="Clip",BackgroundTransparency=1,ClipsDescendants=true,Size=ag(1,1),ZIndex=4},G)
local P=a("Frame",{Name="Inner",BackgroundTransparency=1,Size=ag(1,1)},O)
local function Q(R)
local S=a("Frame",{Name="Signal",BackgroundTransparency=1,AnchorPoint=ab(.5,.5),Size=c(11,11),ZIndex=5},R)
local T={}
for U=0,2 do
for V=0,U do
T[#T+1]={Column=U,Frame=a("Frame",{BorderSizePixel=0,Position=c(U*4,8-V*4),Size=c(3,3),ZIndex=5},S)}end end
local U
local function V(W)
for X,Y in ipairs(T)do
local Z=Y.Column<(U or 0)
local _,da=if Z then au.StrengthColor(U)else g.Glyph,Z and 0 or.65
if W then
ac(Y.Frame,h.Leave,{BackgroundColor3=_,BackgroundTransparency=da})else
Y.Frame.BackgroundColor3,Y.Frame.BackgroundTransparency=_,da end end end
return S,function(W,X)
if W==U and not X then
return end
local Y=U~=nil and not X
U=W
V(Y)end end
local R=a("Frame",{Name="Face",BackgroundTransparency=1,AnchorPoint=ab(.5,.5),Position=ag(.5,.5),Size=ag(1,1),ZIndex=5},P)
local S=bA(R,5,28,28)
local T=f(a("ImageLabel",{Name="Icon",BackgroundTransparency=1,AnchorPoint=ab(.5,.5),Size=c(18,18),ScaleType=Enum.ScaleType.Fit,ZIndex=6},R),{ImageColor3=aD})
local U=f(t(R,{Name="Letter",Text="",TextSize=14,AnchorPoint=ab(.5,.5),Size=c(24,20),TextXAlignment=ao.Center,ZIndex=6}),{TextColor3=aD})
local V=a("Frame",{Name="Stats",BackgroundTransparency=1,AnchorPoint=ab(.5,.5),Position=ag(.5,.5),Size=ag(1,1),ZIndex=5},R)
local W,X=Q(V)
local Y=f(t(V,{Name="Ping",Text="--",TextSize=13,AnchorPoint=ab(.5,.5),Size=c(36,16),TextXAlignment=ao.Center,TextTruncate=Enum.TextTruncate.None,ZIndex=5}),{TextColor3="TextPrimary"})
local Z=f(t(R,{Name="Label",Text=y,TextSize=14,AnchorPoint=ab(0,.5),Position=d(0,45,.5,0),Size=d(1,-116,0,20),Visible=false,ZIndex=5}),{TextColor3="TextPrimary"})
local _,da
local function db()
_=ai(180,math.ceil(az(y,14,Enum.Font.GothamBold)/aN()*1.06)+4)
da=45+_+14+11+8+34+8 end
db()
local dc=a("Frame",{Name="Sliver",BackgroundTransparency=1,Position=ag(.5,.5),Visible=false,ZIndex=5},P)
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
ac(dj.Scale,h.Now,{Scale=dh and 1 or dj.Small})
dj.Frame.Visible=dh elseif not dh then
ac(dj.Scale,h.Press,{Scale=dj.Small})
as(h.Press.Time,function()
if dk==dj.Token then
dj.Frame.Visible=false end end)else
as(di and h.Press.Time or 0,function()
if dk~=dj.Token then
return end
dj.Frame.Visible=true
ac(dj.Scale,h.Enter,{Scale=1})end)end end
local dg={}
for dh=1,3 do
dg[dh]=a("Frame",{AnchorPoint=ab(.5,.5),BorderSizePixel=0,Size=c(3,3),ZIndex=5},dc)
al(dg[dh],1)end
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
local dm=au.Strength(au.Ping)
local dn=au.Ping and tostring(af(au.Ping+.5))or"--"
if E.mode=="Tuck"then
if dm~=E.sliverShown or dl then
E.sliverShown=dm
for dp,dq in ipairs(dg)do
dq.BackgroundColor3=if dp<=ad(1,dm)then au.StrengthColor(dm)else g.Glyph
dq.BackgroundTransparency=dp<=ad(1,dm)and 0 or.6 end end
return end
X(dm,dl)
if Y.Text~=dn then
Y.Text=dn end
if dj and E.mode=="List"then
dj.Refresh(dm,dn,dl)end end
f(dc,{BackgroundColor3=function()
task.defer(function()
if not e.Unloaded and G.Visible then
dk(true)end end)
return a8()end})
local dl,dm=ab(1,1),{0,0,0,0}
local function dn()
dl=F.AbsoluteSize
local dp,dq=s.ScreenGui.AbsolutePosition,F.AbsolutePosition
local dr=dq+dl-(dp+s.ScreenGui.AbsoluteSize)
dm={dp.Y-dq.Y-10,dr.X-10,dr.Y-10,dp.X-dq.X-10}
for ds,dt in ipairs(dm)do
dm[ds]=ad(0,dt)end end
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
local dv,dw=ae(du.X,0,dl.X),ae(du.Y,0,dl.Y)
local dx={dw,dl.X-dv,dl.Y-dw,dv}
local dy=k
for dz=2,4 do
if dx[dz]<dx[dy]then
dy=dz end end
local dz=({dv,dw,dl.X-dv,dl.Y-dw})[dy]
return dq(dy)+dz,dx[dy],dy end
local function du(dv,dw)
local dx=dr()
return dv+af((dw-dv)/dx+.5)*dx end
local function dv(dw)
local dx,dy=ds(dw)
local dz=dp(dx)
local dA=z.Rest.Length/2+z.Rest.Join+12
local dB,dC=dA,dz-dA
if e.IsMobile then
if dx==l then
dC=ai(dC,dz*.56)end
if dx==n then
dB=ad(dB,dz*.44)end
if dx==m then
dB,dC=ad(dB,dz*.36),ai(dC,dz*.64)end end
if dB>dC then
dB,dC=dz/2,dz/2 end
return dw+ae(dy,dB,dC)-dy end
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
local dF=ae(dE/dz,0,1)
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
local dz=ad(1,#u.Tabs)*z.ListRow
return ai(z.ListHead+dz+z.ListFoot,dl.Y-2*z.ListJoin-16)end
local dz={0,0,0,0}
local dA,dB={0,0,0,0},{0,0,0,0}
local dC,dD,dE=0,0,0
local function dF()
local dG=E.mode
if dG=="Window"then
local dH
dB[1],dB[2],dB[3],dB[4],dH=s.PillWindowRect(F)
dD,dE=e.CornerRadius*dH,0
return end
if not E.docked then
local dH,dI=da,z.FloatHeight
if dG=="List"then
dH,dI=z.ListWidth,dy()end
local dJ=ae(E.at.X,dH/2+6,ad(dH/2+6,dl.X-dH/2-6))
local dK=ae(E.at.Y,dI/2+6,ad(dI/2+6,dl.Y-dI/2-6))
dB[1],dB[2],dB[3],dB[4]=dJ-dH/2,dK-dI/2,dJ+dH/2,dK+dI/2
dD,dE=dG=="List"and z.ListRadius or z.Rest.Radius,0
return end
local dH,dI=ds(E.s)
if dG=="List"then
local dJ=dH%2==1
local dK,dL=dJ and z.ListWidth or dy(),dJ and dy()or z.ListWidth
local dM=dK/2
local dN=dp(dH)
dI=ae(dI,dM+z.ListJoin+4,ad(dM+z.ListJoin+4,dN-dM-z.ListJoin-4))
dB[1],dB[2],dB[3],dB[4]=dw(dH,dI-dM,dI+dM,dL+dm[dH])
dD,dE=z.ListRadius,z.ListJoin
return end
local dJ=dG=="Tuck"and z.Tuck or z.Rest
local dK,dL=dJ.Depth,dJ.Length
if dG=="Drag"then
dK+=ae((E.pull or 0)*.42,0,26)elseif dG=="Rest"then
dK+=(E.near and 4 or 0)-(E.press and 3 or 0)end
dB[1],dB[2],dB[3],dB[4]=dx(E.s,dL,dK)
local dM=ai(dI,dp(dH)-dI)
local dN=dG=="Drag"and ae(1-dM/(dL*.55),0,1)or 0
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
local dM,dN=self.s-self.sGoal,dG and at.Quick or self.glide or at.Glide
if ah(dM)>.3 or ah(self.sSpeed)>4 then
dI(function()
self.s,self.sSpeed=ak.Solve(self.s,self.sSpeed,self.sGoal,dN,1,dK)end)
dL=true else
self.s,self.sSpeed=self.sGoal,0
dF()end
if self.corner~=dJ then
dJ=self.corner
self.Layout()end
local dO=self.mode=="Window"
for dP=1,4 do
local dQ=dB[dP]-dz[dP]
if ah(dQ)>.15 or ah(dA[dP])>3 then
local dR=if dP<=2 then dQ<0 else dQ>0
dz[dP],dA[dP]=ak.Solve(dz[dP],dA[dP],dB[dP],dR and not dO and at.Quick or at.Move,1,dK)
dL=true else
dz[dP],dA[dP]=dB[dP],0 end end
if ah(dD-dC)>.1 then
dC+=(dD-dC)*(1-math.exp(-18*dK))
dL=true else
dC=dD end
for dP,dQ in ipairs(N)do
local dR=dQ.want or 0
if ah(dR-dQ.size)>.2 then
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
dL.want=ae(ai(dE+ae(dY*.03,-5,16),dZ-dS,dX),0,40)
if dE==0 then
dL.want=0 end
local d_=af(ai(dL.size,ad(0,dX))+.5)
dL.Place(J,dM,dN,d_,ad(dO,0)-dT,ad(dP,0)-dU,ai(dQ,dl.X)-dT,ai(dR,dl.Y)-dU,dV)end
function E:Render()
local dL,dM,dN,dO=af(dz[1]+.5),af(dz[2]+.5),af(dz[3]+.5),af(dz[4]+.5)
dN,dO=ad(dN,dL+4),ad(dO,dM+4)
local dP=self.docked and self.mode~="Window"
local dQ={dP and dM<=1,dP and dN>=dl.X-1,dP and dO>=dl.Y-1,dP and dL<=1}
local dR=af(ai(dC,(dN-dL)/2,(dO-dM)/2)+.5)
local dS=dR+1
local dT,dU=dQ[n]and-dS or dL,dQ[k]and-dS or dM
local dV,dW=dQ[l]and dl.X+dS or dN,dQ[m]and dl.Y+dS or dO
J(G,"Position",c(dT,dU))
J(G,"Size",c(dV-dT,dW-dU))
J(K,"CornerRadius",ap(0,dR))
J(L,"SliceScale",ad(dR,1)/aa.SliceBaseRadius)
local dX=ae(dR*1.3,12,28)
J(H,"SliceScale",dX/aa.GlowRingInset)
J(H,"Size",d(1,dX*2,1,dX*2))
local dY,dZ=(dQ[n]and dS+dm[n]or 0),(dQ[k]and dS+dm[k]or 0)
local d_,d0=(dQ[l]and dS+dm[l]or 0),(dQ[m]and dS+dm[m]or 0)
J(P,"Position",c(dY,dZ))
J(P,"Size",d(1,-dY-d_,1,-dZ-d0))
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
local d2=dH and self.mode~="Window"and ah(self.s-self.sGoal)<3 and ah(self.sSpeed)<40
for d3=1,4 do
d2=d2 and ah(dz[d3]-dB[d3])<2 end
if d2 then
local d3=dH
dH=nil
task.defer(d3)end end
local function dL()
ak.Wake(E)end
local dM,dN
local function dO(dP)
if dP then
pcall(task.cancel,dP)end end
local function dP(dQ,dR,dS)
if dQ.Position==dR then
return end
if dS and G.Visible then
ac(dQ,h.Hover,{Position=dR})else
ac(dQ,h.Now,{Position=dR})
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
J(d2,"Position",d(.5,dW and(d1-2)*7 or 0,.5,dW and 0 or(d1-2)*7))end elseif dY then
J(Z,"Visible",dU)
di()
local d1,d2,d3
local d4=(z.Rest.Depth-z.Rest.Length)/2
if dX then
d1=ag(.5,.5)elseif dU then
d1,d2,d3=d(0,z.FloatHeight/2,.5,0),d(1,-56,.5,0),d(1,-26,.5,0)elseif dW then
d1,d2,d3=d(.5,d4,.5,0),d(.5,1,.5,0),d(.5,29,.5,0)else
d1,d2,d3=d(.5,0,.5,d4),d(.5,0,.5,5),d(.5,0,.5,29)end
for d5,d6 in ipairs{S,T,U}do
dP(d6,d1,dZ)end
if d2 then
dP(W,d2,dZ and d_)
dP(Y,d3,dZ and d_)end
df("Stats",not dX)end
df("Full",dY,d0)
df("Tuck",dT,d0)
df("List",dS,d0)
local d1=dT and(e.IsMobile and 34 or 6)or 0
J(dh,"Position",c(-d1,-d1))
J(dh,"Size",d(1,d1*2,1,d1*2))
J(dh,"Visible",not dS and dR~="Window")
au.CountFrames("pill",dS)end
E.Layout=dQ
local dR
local function dS()
dO(dM)
dM=as(z.TuckAfter,function()
if not e.Unloaded and E.mode=="Rest"and E.docked and not E.press and not E.near then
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
return ab(dV.X,dV.Y)-F.AbsolutePosition end
local function dV()
local dW=a("Frame",{Name="List",BackgroundTransparency=1,Visible=false,ZIndex=6},P)
local dX=a("TextButton",{Name="Head",Text="",AutoButtonColor=false,BackgroundTransparency=1,Size=d(1,0,0,z.ListHead),ZIndex=6},dW)
local dY=f(t(dX,{Text=y,TextSize=14,Position=c(18,2),Size=d(1,-52,1,0),ZIndex=7}),{TextColor3="TextPrimary"})
local dZ,d_=cE(dX,7)
dZ.Position=d(1,-22,.5,1)
for d0,d1 in ipairs(d_)do
f(d1,{BackgroundColor3="TextMuted"})end
local d0=a("ScrollingFrame",{Name="Rows",BackgroundTransparency=1,BorderSizePixel=0,ScrollBarThickness=0,ScrollingDirection=Enum.ScrollingDirection.Y,Position=c(0,z.ListHead),Size=d(1,0,1,-z.ListHead-z.ListFoot),CanvasSize=d(),ZIndex=6},dW)
local d1=a("Frame",{Name="Foot",BackgroundTransparency=1,AnchorPoint=ab(0,1),Position=d(0,0,1,-4),Size=d(1,0,0,26),ZIndex=6},dW)
f(a("Frame",{Name="Line",Position=c(18,-5),Size=d(1,-36,0,1),BackgroundTransparency=.86,BorderSizePixel=0,ZIndex=6},d1),{BackgroundColor3="Rim"})
local d2,d3=Q(d1)
d2.Position=d(0,23,.5,0)
local function d4(d5,d6,d7,d8,d9)
return f(t(d1,{TextSize=12,FontFace=d9,AnchorPoint=ab(d6,0),Position=d5,Size=d(0,56,1,0),TextXAlignment=d7,TextTruncate=Enum.TextTruncate.None,ZIndex=7}),{TextColor3=d8})end
local d5=d4(c(35,0),0,ao.Left,"TextPrimary",br)
local d6=d4(d(.5,14,0,0),.5,ao.Center,"TextSecondary",av)
local d7=d4(d(1,-18,0,0),1,ao.Right,"TextSecondary",av)
local d8={Frame=dW,Title=dY}
function d8.Refresh(d9,ea,eb)
d3(d9,eb)
local ec=au.Clock(os.clock()-au.SessionStart):gsub("^00:","")
for ed,ee in pairs{[d5]=ea.." ms",[d6]=(au.Fps>0 and au.Fps or"--").." fps",[d7]=ec}do
if ed.Text~=ee then
ed.Text=ee end end end
local d9={}
function d8.Fill()
for ea,eb in ipairs(u.Tabs)do
local ec=d9[eb]
if not ec then
ec={}
ec.Button=a("TextButton",{Name="Tab_"..eb.Name,Text="",AutoButtonColor=false,BackgroundTransparency=1,Size=d(1,0,0,z.ListRow),ZIndex=6},d0)
ec.Plate=f(a("Frame",{Position=c(9,1),Size=d(1,-18,1,-3),BorderSizePixel=0,BackgroundTransparency=1,ZIndex=6},ec.Button),{BackgroundColor3="LensTint"})
al(ec.Plate,9)
ec.Tile=bA(ec.Button,6,24,24,7)
ec.Tile.Position=d(0,27,.5,0)
ec.Open=bb(ec.Plate,9,6,true)
local ed=function()
return u.ActiveTab==eb and aD()or g.TextSecondary end
if eb.IconImage then
ec.Glyph=f(a("ImageLabel",{AnchorPoint=ab(.5,.5),Position=d(0,27,.5,0),Size=c(17,17),BackgroundTransparency=1,Image=eb.IconImage.Image,ImageRectOffset=eb.IconImage.ImageRectOffset,ImageRectSize=eb.IconImage.ImageRectSize,ScaleType=Enum.ScaleType.Fit,ZIndex=7},ec.Button),{ImageColor3=ed})else
ec.Mark=f(a("Frame",{AnchorPoint=ab(.5,.5),Position=d(0,27,.5,0),Size=c(22,22),BackgroundTransparency=.9,BorderSizePixel=0,ZIndex=6},ec.Button),{BackgroundColor3="LensTint"})
al(ec.Mark,7)
ec.Glyph=f(t(ec.Button,{Text=b.Initial(eb.Name),TextSize=12,AnchorPoint=ab(.5,.5),Position=d(0,27,.5,0),Size=c(20,20),TextXAlignment=ao.Center,ZIndex=7}),{TextColor3=ed})end
ec.Label=f(t(ec.Button,{Text=eb.Name,FontFace=av,TextSize=e.IsMobile and 15 or 13,Position=c(47,0),Size=d(1,-63,1,0),ZIndex=7}),{FontFace=function()
return u.ActiveTab==eb and aw.Bold or aw.Medium end,TextColor3=function()
return u.ActiveTab==eb and g.TextPrimary or g.TextSecondary end})
function ec.Light(ee)
if ee then
ar"Hover"end
if u.ActiveTab==eb then
return end
ac(ec.Plate,ee and h.Hover or h.Leave,{BackgroundTransparency=ee and.92 or 1})end
ec.Button.MouseEnter:Connect(function()
if not dG then
ec.Light(true)end end)
ec.Button.MouseLeave:Connect(function()
if not dG then
ec.Light(false)end end)
function ec.Pick()
eb:Show()
e:Toggle(true)end
ec.Button.MouseButton1Click:Connect(ec.Pick)
d9[eb]=ec end
local ed=u.ActiveTab==eb
ec.Button.Position=c(0,(ea-1)*z.ListRow)
ec.Plate.BackgroundTransparency=1
ec.Open.Visible,ec.Tile.Visible=ed,ed
if ec.Mark then
ec.Mark.Visible=not ed end
ec.Label.FontFace=ed and aw.Bold or aw.Medium
ec.Label.TextColor3=ed and g.TextPrimary or g.TextSecondary
ec.Glyph[eb.IconImage and"ImageColor3"or"TextColor3"]=ed and aD()or g.TextSecondary end
d0.CanvasSize=c(0,#u.Tabs*z.ListRow)end
dX.InputBegan:Connect(function(ea)
dT(ea)end)
d1.InputBegan:Connect(function(ea)
dT(ea)end)
dX.MouseButton1Click:Connect(function()
if not E.carried then
e:Toggle(true)end end)
local ea
function d8.Point(eb)
local ec=eb+F.AbsolutePosition-d0.AbsolutePosition
local ed=ec.X>0 and ec.Y>0 and ec.X<d0.AbsoluteSize.X and ec.Y<d0.AbsoluteSize.Y
local ee=ed and u.Tabs[af((ec.Y+d0.CanvasPosition.Y)/z.ListRow)+1]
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
eb=ec and aG.InputBegan:Connect(function(ed)
if not aK(ed)and ed.UserInputType~=Enum.UserInputType.MouseButton2 or dG or E.mode~="List"then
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
dX.Size=c(z.ListWidth,dy())
local dY=not E.docked or dW%2==1
dX.AnchorPoint=ab(if dW==n and E.docked then 1 elseif dY then.5 else 0,if dW==k and E.docked then 1 elseif dY and E.docked then 0 else.5)
dX.Position=ag(dX.AnchorPoint.X,dX.AnchorPoint.Y)
dO(dM)
E.near,dH=false,nil
ar"Open"
dR"List"
task.defer(function()
if E.mode=="List"then
dj.Watch(true)end end)end
local function dW()
return ab((dz[1]+dz[3])/2,(dz[2]+dz[4])/2)end
local function dX()
local dY,dZ=ds(E.sGoal)
ay.Pill=if E.docked then string.format("%s:%.4f",o[dY],dZ/dp(dY))else string.format("Float:%.4f:%.4f",E.at.X/dl.X,E.at.Y/dl.Y)
bc()end
local dY={ab(1,0),ab(0,1),ab(-1,0),ab(0,-1)}
local function dZ(d_,d0)
E.docked,E.pull,E.sSpeed=d_,0,0
if d_ then
E.s,E.sGoal=d0,d0 end
ar"Tick"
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
E.pull=ad(0,d2-z.Rest.Depth/2)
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
local d3=dv(E.s+ae(d2*r,-520,520))
local d4=d3-E.s
E.glide=at.Glide
E.sSpeed,E.sGoal=0,d3
if d4*d2>0 then
local d5=ae(ah(d2/d4),1/r,math.sqrt(at.Move))
E.glide,E.sSpeed=d5*d5,ae(d2,-ah(d5*d4),ah(d5*d4))end
ar"ToggleOff"else
local d2=d1*r
if d2.Magnitude>260 then
d2=d2.Unit*260 end
E.at+=d2
dF()
E.at=ab((dB[1]+dB[3])/2,(dB[2]+dB[4])/2)
for d3=1,4 do
dA[d3]=d3%2==1 and d1.X or d1.Y end
local d3={dB[2],dl.X-dB[3],dl.Y-dB[4],dB[1]}
local d4=k
for d5=2,4 do
if d3[d5]<d3[d4]then
d4=d5 end end
if d3[d4]<z.Magnet then
local d5=({E.at.X,E.at.Y,dl.X-E.at.X,dl.Y-E.at.Y})[d4]
dZ(true,dv(dq(d4)+ae(d5,1,dp(d4)-1)))end end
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
if not aK(d1)then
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
dN=as(q,function()
if dG~=d5 or d5.moved or e.Unloaded then
return end
E.OpenList()
d5.list=E.mode=="List"end)end
aO(d1,function(d6)
if dG~=d5 or E.mode=="Window"or E.mode=="Hidden"then
return end
local d7=dU(d6)
if d5.list then
d5.moved=d5.moved or(d7-d4).Magnitude>10
if d5.moved then
dj.Point(d7)end
return end
if not d5.moved then
if(d7-d4).Magnitude<(d3 and 10 or aa.TapSlop)then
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
if e.Unloaded or E.mode=="Window"or E.mode=="Hidden"then
return end
if d5.list then
if not d7 then
dj.LetGo()end elseif d5.moved then
d0(d6)else
dL()
if d7 and E.mode=="Drag"then
d0(Vector2.zero)elseif not d2 and not d7 then
e:Toggle(true)end end end)end
dh.InputBegan:Connect(dT)
dh.MouseEnter:Connect(function()
if aG:GetLastInputType()==Enum.UserInputType.Touch then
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
au.OnTick(function()
if G.Visible and E.mode~="Window"and E.mode~="Drag"then
dk()end end)
local d1={}
local function d2(d3,d4)
for d5,d6 in ipairs(d1)do
d6:Cancel()end
table.clear(d1)
for d5,d6 in ipairs{{I,"BackgroundTransparency",0},{M,"Transparency",a9()},{L,"ImageTransparency",.8},{H,"ImageTransparency",g.ShadowTransparency}}do
local d7=1-(1-d6[3])*d3
if d4 then
aj(d1,ac(d6[1],d4,{[d6[2]]=d7}))else
d6[1][d6[2]]=d7 end end end
local function d3()
dF()
for d4=1,4 do
dz[d4],dA[d4]=dB[d4],0 end
dC=dD
E:Render()end
local function d4()
dn()
local d5,d6,d7=tostring(ay.Pill):match"^(%a+):([%d%.]+):?([%d%.]*)$"
d6,d7=tonumber(d6),tonumber(d7)
if d5=="Float"and d6 and d7 then
E.docked,E.at=false,ab(ae(d6,0,1)*dl.X,ae(d7,0,1)*dl.Y)
E.s=dq(l)+dl.Y/2 else
local d8=table.find(o,d5)or l
local d9=table.find(o,d5)and d6 or(e.IsMobile and.38 or.46)
E.docked=true
E.s=dv(dq(d8)+ae(d9,.01,.99)*dp(d8))end
E.sGoal,E.sSpeed=E.s,0 end
function E:Cling(d5,d6)
dn()
local d7=d5==l and d6 or dl.Y-d6
self.docked=true
self.s=dv(dq(d5)+ae(d7,1,dl.Y-1))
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
d2(1,h.Press)
as(h.Press.Time,d5)end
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
d2(0,h.Hover)
local ea=B
as(h.Hover.Time,function()
if ea~=B or self.mode~="Window"then
return end
self:Hide()end)end end
function E:Hide()
dO(dM)
dO(dN)
if dj then
dj.Watch(false)end
au.CountFrames("pill",false)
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
local d7=d6/ad(1,dp(d5))
local d8,d9=self.at and self.at.X/dl.X,self.at and self.at.Y/dl.Y
dn()
self.s=dv(dq(d5)+d7*dp(d5))
self.sGoal,self.sSpeed=self.s,0
if self.at then
self.at=ab(d8*dl.X,d9*dl.Y)end
if self.mode=="List"then
dR"Rest"end
if self.mode~="Hidden"then
d3()end end
e:OnUnload(function()
dO(dM)
dO(dN)
if dj then
dj.Watch(false)end
F:Destroy()end)
s.ScreenGui:GetPropertyChangedSignal"DisplayOrder":Connect(function()
F.DisplayOrder=s.ScreenGui.DisplayOrder+1 end)
bV(F)
d4()
E.Shape,E.Gui=G,F
return E end
local function E()
if not C and not e.Unloaded then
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
local H,I,J=v.Position,v.Size,bq.CurrentCamera and bq.CurrentCamera.ViewportSize
if not F or F.At~=H or F.Extent~=I or F.Screen~=J or F.DPI~=e.DPIScale then
local K=v.AbsolutePosition+v.AbsoluteSize/2-G.AbsolutePosition
local L=s:FitScale()
F={At=H,Extent=I,Screen=J,DPI=e.DPIScale,Middle=K,Scale=L}end
local K,L=F.Middle,ab(I.X.Offset,I.Y.Offset)*F.Scale/2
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
ar"Open"
K:Grow(function()
if I~=B then
return end
local L=s:FitScale()
w.Scale=L*.96
v.Visible=true
ac(w,h.Hover,{Scale=L})end)elseif v.Visible or not J then
if s.BeforePour then
s.BeforePour(K)end
s.BeforePour=nil
ar"Close"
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
e.Toggled=false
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
local i,j,k,l,m=290,44,40,7,40
cQ=function(n,o)
local p=n.Window
local function q(r)
while r.Within do
if r.Hidden then
return nil end
r=r.Within end
return r end
local function r(s)
for t,u in ipairs(p.Tabs)do
if u.Host==s.Host then
return u end end
return nil end
local function s(t,u,v)
if p.ActiveTab~=t then
t:Show()end
if u and u.Tabbox then
u:Show()end
if u and u.SetCollapsed then
u:SetCollapsed(false,true)end
if u then
task.defer(function()
if not e.Unloaded then
t:_reveal(v and v()or(u.Tabbox or u).Card,v~=nil)end end)end end
local function t(u)
local v,w=u:lower():match"^%s*(.-)%s*$",{}
if v==""then
return w end
local function x(y,z,A,B)
local C=tostring(y):gsub("<.->","")
local D,E=C:lower(),(C.." "..z):lower()
for F in v:gmatch"%S+"do
if not E:find(F,1,true)then
return end end
local F=D:find(v,1,true)
local G=if F==1 then 0 elseif F and D:sub(F-1,F-1):find"%W"then 1 elseif F then 2 else 3
aj(w,{Name=C,Path=z,Rank=G*10+A,Index=#w,Go=B})end
for y,z in ipairs(p.Tabs)do
x(z.Name,"Tab",0,function()
s(z)end)
for A,B in ipairs(z.Sections)do
if not B.Box.Tabs then
x(B.Title,z.Name,1,function()
s(z,B.Box)end)end end end
for y,z in ipairs(n.Found)do
local A,B=z[1],q(z[2])
local C=B and r(B)
if C and A.Text and A.Text~=""and A.Visible~=false then
x(A.Text,C.Name..(B.Name and"  /  "..B.Name or""),2,function()
s(C,B,function()
return A.Holder end)end)end end
table.sort(w,function(y,z)
return if y.Rank==z.Rank then y.Index<z.Index else y.Rank<z.Rank end)
return w end
local u=false
function n:OpenSearch()
if u or not n.Holder.Visible or n.Customizing then
return end
u=true
local v=j+l*k+8
local w=a("Frame",{Name="SearchPanel",Size=c(i,0),ClipsDescendants=true})
bl(w,12,40)
n:PlacePopup(w,o,8,v)
local x=aF(w,"search",nil,15,3)
if x then
x.Position=c(22,j/2)
f(x,{ImageColor3="TextMuted"})end
f(a("Frame",{Position=c(10,j),Size=d(1,-20,0,1),BackgroundTransparency=.82,BorderSizePixel=0,ZIndex=3},w),{BackgroundColor3="Rim"})
local y=f(a("TextBox",{Name="Search",BackgroundTransparency=1,Position=c(38,0),Size=d(1,-50,0,j),Text="",PlaceholderText="Search the menu",TextSize=14,TextXAlignment=ao.Left,ClearTextOnFocus=false,ZIndex=3},w),{TextColor3="TextPrimary",PlaceholderColor3="TextMuted",FontFace=aV.Medium.FontFace})
aR(y)
local z=a("ScrollingFrame",{Name="Results",BackgroundTransparency=1,BorderSizePixel=0,Position=c(0,j+5),Size=d(1,0,1,-j-9),CanvasSize=d(),ScrollBarThickness=2,ScrollingDirection=Enum.ScrollingDirection.Y,ZIndex=2},w)
f(z,{ScrollBarImageColor3="Accent"})
local A=f(aq(z,{FontFace=av,TextSize=13,TextXAlignment=ao.Center,Size=d(1,0,0,k),ZIndex=3}),{TextColor3="TextMuted"})
local B,C={},{}
local function D(E)
local F=C[E]
if not F then
return end
n:ClosePopup()
F.Go()end
local function E(F)
local G=B[F]
if G then
return G end
G={Button=a("TextButton",{Name="Result",Text="",AutoButtonColor=false,BackgroundTransparency=1,Position=c(6,(F-1)*k),Size=d(1,-12,0,k),ZIndex=3},z)}
local H=f(a("Frame",{Size=d(1,0,1,-2),BackgroundTransparency=1,BorderSizePixel=0,ZIndex=2},G.Button),{BackgroundColor3="LensTint"})
al(H,8)
G.Name=f(aq(G.Button,{FontFace=av,TextSize=13,Position=c(10,4),Size=c(i-34,16),ZIndex=4}),{TextColor3="TextPrimary"})
G.Path=f(aq(G.Button,{FontFace=av,TextSize=11,Position=c(10,20),Size=c(i-34,14),ZIndex=4}),{TextColor3="TextMuted"})
function G.Light(I)
ac(H,I and h.Hover or h.Leave,{BackgroundTransparency=I and.9 or 1})end
G.Button.MouseEnter:Connect(function()
G.Light(true)end)
G.Button.MouseLeave:Connect(function()
G.Light(F==1)end)
G.Button.MouseButton1Click:Connect(function()
D(F)end)
B[F]=G
return G end
local function F()
C=t(y.Text)
local G=ai(#C,m)
for H=1,ad(G,#B)do
local I=E(H)
I.Button.Visible=H<=G
if H<=G then
I.Name.Text,I.Path.Text=C[H].Name,C[H].Path end end
if B[1]then
B[1].Light(true)end
z.CanvasPosition,z.CanvasSize=Vector2.zero,c(0,G*k)
A.Visible,A.Text=G==0,y.Text==""and"A tab, a card or a control"or"Nothing found"end
y:GetPropertyChangedSignal"Text":Connect(F)
y.FocusLost:Connect(function(G)
if G and u then
D(1)end end)
F()
local G=h.Pour(n,w,o,i,v,true)
n:OpenPopup(G.Shell,function()
u=false
y:ReleaseFocus()
G.Close()end)
y:CaptureFocus()end
o.MouseButton1Click:Connect(function()
n:OpenSearch()end)end end
do
local i,j=292,16
cR=function(k)
local l=k.Window
function k:Ask(m,n)
local o=tostring(m.Description or m.Text or"")
local p=bK:GetTextSize(o,13*aN(),Enum.Font.GothamMedium,ab((i-j*2)/aw.Room/1.05,2000))
local q=o~=""and math.ceil(p.Y*1.04)+4 or 0
local r=j+20+(q>0 and q+6 or 0)+16+32+j
local s=a("Frame",{Name="Dialog",Size=c(i,0),ClipsDescendants=true})
bl(s,14,40)
f(aq(s,{Name="Title",Text=tostring(m.Title or"Are you sure?"),TextSize=15,Position=c(j,j),Size=c(i-j*2,20),ZIndex=3}),{TextColor3="TextPrimary"})
f(aq(s,{Name="Description",Text=o,FontFace=av,TextSize=13,RichText=true,TextWrapped=true,TextTruncate=Enum.TextTruncate.None,TextYAlignment=Enum.TextYAlignment.Top,Position=c(j,j+26),Size=c(i-j*2,q),ZIndex=3}),{TextColor3="TextSecondary"})
local t=n
if t then
k:PlacePopup(s,t,8,r)else
local u=k.Holder.Size
s.Position=c(af((u.X.Offset-i)/2),af(ad(8,(u.Y.Offset-r)/2)))
t=a("Frame",{Name="Middle",BackgroundTransparency=1,AnchorPoint=ab(.5,.5),Position=d(.5,0,0,s.Position.Y.Offset+r/2),Size=c(80,2)},k.Holder)end
local u={}
local v=m.Buttons or{{Text="Cancel"},{Text="OK",Func=m.Func,Primary=true}}
local w=(i-j*2-8*(#v-1))/ad(1,#v)
for x,y in ipairs(v)do
if typeof(y)=="string"then
y={Text=y}end
local z=y.Risky and"Danger"or y.Primary and"Accent"or"LensTint"
local A=(y.Risky or y.Primary)and.1 or.84
local B=f(a("TextButton",{Name="Answer",Text=tostring(y.Text or y[1]or"OK"),AutoButtonColor=false,BorderSizePixel=0,BackgroundTransparency=A,TextSize=13,TextTruncate=Enum.TextTruncate.AtEnd,Position=c(j+(x-1)*(w+8),r-j-32),Size=c(w,32),ZIndex=3},s),{BackgroundColor3=z,FontFace=aV.Bold.FontFace,TextColor3=function()
return if z=="Accent"then aD()elseif z=="Danger"then(b.Luminance(g.Danger)>.45 and g.Ink or an(1,1,1))else g.TextPrimary end})
al(B,9)
aR(B)
B.MouseEnter:Connect(function()
ac(B,h.Hover,{BackgroundTransparency=A-.08})end)
B.MouseLeave:Connect(function()
ac(B,h.Leave,{BackgroundTransparency=A})end)
B.MouseButton1Click:Connect(function()
ar"Press"
u:Dismiss()
e:SafeCallback(y.Func or y.Callback)end)end
local x=h.Pour(k,s,t,i,r,true)
local y=a("TextButton",{Name="Shade",Text="",AutoButtonColor=false,BackgroundColor3=an(),BackgroundTransparency=1,BorderSizePixel=0,Size=ag(1,1),ZIndex=0},x.Shell)
al(y,e.CornerRadius)
ac(y,h.Enter,{BackgroundTransparency=.55})
y.MouseButton1Click:Connect(function()
if m.Dismissable~=false then
u:Dismiss()end end)
local z=true
function u:Dismiss()
if z then
k:ClosePopup()end end
ar"Open"
k:OpenPopup(x.Shell,function()
z=false
if t~=n then
as(h.Move.Time,function()
t:Destroy()end)end
ac(y,h.Exit,{BackgroundTransparency=1})
x.Close()end,m.Dismissable==false)
return u end
function l:AddDialog(m,n)
if not e.Toggled then
e:Toggle(true)end
return k:Ask(typeof(m)=="table"and m or n or{})end end end
do
local i,j,k,l
do
for m in("Scales Corners SpecificCorners DraggableElements ContextMenus TabButtons Notifications Animations"):gmatch"%a+"do
e[m]=e[m]or{}end
e.MinSize=ab(480,360)
e.IsRobloxFocused,e.SearchText=true,""
local m
function i()
if not m then
m=a("ScreenGui",{Name="FishyUIFloats",ResetOnSpawn=false,ZIndexBehavior=Enum.ZIndexBehavior.Sibling,DisplayOrder=1001})
if not e.Unloaded then
bV(m)end
e:GiveSignal{Disconnect=function()
m:Destroy()end}end
return m end
local function n()
return true end
setmetatable(e,{__index=function(o,p)
local q=rawget(e,"Window")
if p=="Floats"or p=="Overlay"then
return i()end
if p=="ActiveTab"then
return q and q.ActiveTab end
if p=="IsLightTheme"then
return bx()>.5 end
if p=="Tabs"then
local r={}
for s,t in ipairs(q and q.Tabs or r)do
r[t.Name]=t end
return r end
if p:find"%l+Info$"then
return h.Move end
return(p:find"Cursor"or p:find"^Update")and n or nil end})
e.Cursor=setmetatable({},{__index=function()
return n end})
function e:AddToRegistry(o,p)
bQ(o)
self.Registry[o]=p end
function e:RemoveFromRegistry(o)
bQ(o)end
function e:UpdateColorsUsingRegistry()
local o,p=self.Scheme,{}
for q,r in pairs(o)do
if(b.Synced[q]or r)~=r then
p[q]=r end end
if p.Font then
self:SetFont(p.Font)end
if not next(p)then
return bi()end
local q,r=p.AccentColor,p.BackgroundColor
p.Accent=q and q:Lerp(an(1,1,1),.2)
if r then
p.DarkColor=p.DarkColor or r:Lerp(an(),.2)end
self:ApplyScheme(p,true)
bj()end
function e:SetFont(o)
if typeof(o)=="EnumItem"then
o=Font.fromEnum(o)end
local p=o.Family
for q,r in pairs(b.Fonts)do
if r.Family==p then
p=q
break end end
b.Fonts[p]=b.Fonts[p]or{Name=p,Family=p,Weights={400,700},Room=1.12}
self:SetFontFamily(p)end
function e:SetBackgroundImage(o)
self.Scheme.BackgroundImage=o
local p=self.Window
self:SafeCallback(p and p.SetBackgroundImage,p,o)end
function e:GetBetterColor(o,p)
p*=(self.IsLightTheme and-4 or 2)/255
return an(ae(o.R+p,0,1),ae(o.G+p,0,1),ae(o.B+p,0,1))end
function e:GetLighterColor(o)
local p,q,r=o:ToHSV()
return Color3.fromHSV(p,ad(0,q-.1),ai(1,r+.1))end
function e:GetDarkerColor(o)
return o:Lerp(an(),.5)end
function e:GetKeyString(o)
return o.EnumType==Enum.KeyCode and o.Value>33 and o.Value<127 and string.char(o.Value)or o.Name end
function e:GetTextBounds(o,p,q,r)
local s=self.DPIScale
local t=bK:GetTextBoundsAsync(a("GetTextBoundsParams",{Text=o,RichText=true,Font=p,Size=q*s,Width=r and r*s or bu().X-32}))
return math.ceil(t.X/s),math.ceil(t.Y/s)end
function e:MouseIsOverFrame(o,p)
local q,r=o.AbsolutePosition,o.AbsoluteSize
return p.X>=q.X and p.X<=q.X+r.X and p.Y>=q.Y and p.Y<=q.Y+r.Y end
function e:Validate(o,p)
if typeof(o)~="table"then
return p end
for q,r in pairs(p)do
if typeof(q)~="number"and(o[q]==nil or typeof(r)=="table")then
o[q]=self:Validate(o[q],r)end end
return o end
function e:GetIcon(o)
return ci(o)end
e.GetCustomIcon=e.GetIcon
e.ApplyLucideIcon=e.ApplyIcon
function e:MakeLine(o,p)
return f(a("Frame",bR({BorderSizePixel=0,BackgroundTransparency=.8,ZIndex=o.ZIndex},p),o),{BackgroundColor3="Rim"})end
function e:AddOutline(o)
local p=f(am.Border(o),{Color="Rim",Transparency=a9})
return p,p end
function e:MakeOutline(o,p,q)
local r=a("Frame",{BackgroundTransparency=1,Size=ag(1,1),ZIndex=q or 1},o)
al(r,p or 0)
self:AddOutline(r)
return r,r end
function j(o)
local p,q=o:FindFirstAncestorWhichIsA"LayerCollector",o.Position
local r=p.AbsolutePosition-o.AbsolutePosition
local s=r+(p.AbsoluteSize.X>0 and p.AbsoluteSize or bu())-o.AbsoluteSize
return function(t)
o.Position=q+c(ad(r.X,ai(t.X,s.X)),ad(r.Y,ai(t.Y,s.Y)))end end
function k(o,p)
e:GiveSignal(o.InputBegan:Connect(function(q)
local r=aK(q)and p()
if not r then
return end
local s,t=q.Position,false
aO(q,function(u)
local v=u-s
t=t or v.Magnitude>aa.TapSlop
if t then
r(v)end end)end))end
function e:MakeDraggable(o,p,q,r)
k(p,function()
return(q or self.Toggled)and not(r and self.CantDragForced)and j(o)end)end
function e:MakeResizable(o,p,q)
k(p,function()
local r=o.Size
return function(s)
o.Size=d(r.X.Scale,ad(self.MinSize.X,r.X.Offset+s.X),r.Y.Scale,ad(self.MinSize.Y,r.Y.Offset+s.Y))
self:SafeCallback(q)end end)end
function e:AddTooltip(o,p,q)
local r={Disabled=false}
local s,t=b0(nil,q,function()
return r.Disabled and p or not r.Disabled and o end)
r.Signals={self:GiveSignal(s),self:GiveSignal(t)}
function r:Destroy()
s:Disconnect()
t:Disconnect()
if e.Window then
e.Window._W:HideTooltip(q)end end
return r end
function l(o)
o.BorderSizePixel=0
al(o,10)
return e:AddOutline(f(o,{BackgroundColor3=function()
return a0(.5)end})),bw(o,10,.8,1)end end
do
local m=14
local n=e.DraggableElements
local function o(p,q)
p.Active=true
p.Parent=i()
if not q then
e.Scales[p]=a("UIScale",{Scale=e.DPIScale},p)end
local function r(s)
return ad(s.AbsoluteSize.Y,s.Size.Y.Offset)end
local s,t=6,nil
repeat
t=false
for u,v in ipairs(n)do
local w=v.Position
local x=w.Y.Offset+r(v)
if w.X.Offset<6+ad(p.AbsoluteSize.X,p.Size.X.Offset)and w.Y.Offset<s+r(p)and x>s then
s,t=x+6,true end end until not t
p.Position=c(6,s)
j(p)(Vector2.zero)
aj(n,p)end
local p={}
p.__index=p
function p:_fit()
local q,r,s=self._ui,self.IconImage,self._size
local t,u=q.Text:gsub("<.->",""):gsub("\n","\n")
local v=t==""and r
local w,x=r and not v and s+6 or 0,if v then.5 elseif tostring(self._side):lower()=="right"then 1 else 0
local y=v and c(s+12,s+12)or c(ai(az(t,14,Enum.Font.GothamBold)+m*2+w,bu().X-12),math.ceil(18+(14+u*17)*aN()))
q.TextXAlignment=ao[w==0 and"Center"or x==0 and"Right"or"Left"]
if r then
r.Size,r.Position=c(s,s),d(x,(.5-x)*s,.5,0)end
if y==q.Size then
return end
q.Size=y
if q.Parent then
j(q)(Vector2.zero)end end
function p:SetText(q)
self._ui.Text=tostring(q)end
function p:SetVisible(q)
self._ui.Visible=q end
function p:SetIcon(q)
if self.IconImage then
self.IconImage:Destroy()end
self.IconImage=aF(self._ui,q,nil,16,2)
if self.IconImage then
f(self.IconImage,{ImageColor3="TextPrimary"})end
self:_fit()end
function p:SetIconPosition(q)
self._side=q
self:_fit()end
function p:SetIconSize(q)
self._size=q
self:_fit()end
function p:Destroy()
self.Destroyed=true
for q,r in pairs(self.Connections)do
r:Disconnect()end
table.remove(n,table.find(n,self._ui)or#n+1)
self._ui:Destroy()end
local function q(r,s,t)
local u=a(r,{Name="Float",TextSize=14,RichText=true,TextTruncate=Enum.TextTruncate.AtEnd,Text=tostring(s.Text or"")})
local v,w=l(aR(f(u,{FontFace=aV.Bold.FontFace,TextColor3="TextPrimary"})))
a("UIPadding",{PaddingLeft=ap(0,m),PaddingRight=ap(0,m)},u)
w.Position,w.Size=c(-m,0),d(1,m*2,1,0)
local x=setmetatable({Connections={},Destroyed=false,_ui=u,_side=s.IconPosition,_size=s.IconSize or t},p)
x[r:sub(5)]=u
x:SetIcon(s.Icon)
local function y()
x:_fit()end
am.Bind(u,y)
u:GetPropertyChangedSignal"Text":Connect(y)
local z
k(u,function()
z=false
local A=j(u)
return not s.ExcludeDragging and function(B)
z=true
A(B)end end)
if r=="TextButton"then
u.AutoButtonColor=false
u.MouseEnter:Connect(function()
ac(v,h.Hover,{Transparency=0})
ar"Hover"end)
u.MouseLeave:Connect(function()
ac(v,h.Leave,{Transparency=a9()})end)
u.MouseButton1Click:Connect(function()
if z then
return end
ar"Press"
e:SafeCallback(s.Callback or s.Func,x)end)end
o(u,s.ExcludeScaling)
return x end
function e:AddDraggableLabel(r,s,t)
return q("TextLabel",typeof(r)=="table"and r or{Text=r,Icon=s,IconPosition=t},16)end
function e:AddDraggableButton(r,s,t,u)
return q("TextButton",typeof(r)=="table"and r or{Text=r,Func=s,ExcludeScaling=t,ExcludeDragging=u},16)end
function e:AddDraggableImageButton(r,s,t,u,v)
return q("TextButton",typeof(r)=="table"and r or{Icon=r,IconSize=s,Func=t,ExcludeScaling=u,ExcludeDragging=v},24)end
function e:AddDraggableMenu(r)
local s=a("Frame",{Name="Float",AutomaticSize=Enum.AutomaticSize.XY,Size=c(az(r,14,Enum.Font.GothamBold)+m*2,35)})
l(s)
local t=f(aq(s,{Text=r,Size=d(1,0,0,34),Active=true}),{TextColor3="TextPrimary"})
local u=a("Frame",{Name="Container",BackgroundTransparency=1,AutomaticSize=Enum.AutomaticSize.XY,Position=c(0,35),Size=ag(1,0)},s)
a3(u,7)
local v=ap(0,7)
a("UIPadding",{PaddingTop=v,PaddingBottom=v,PaddingLeft=v,PaddingRight=v},u)
self:MakeDraggable(s,t,true)
o(s)
return s,u,t,self:MakeLine(s,{Position=c(0,34),Size=d(1,0,0,1)}),a("UIPadding",{PaddingLeft=ap(0,m)},t)end
local r
function e:SetWatermarkVisibility(s)
r=r or self:AddDraggableLabel""
r:SetVisible(s)end
function e:SetWatermark(s)
if not r then
self:SetWatermarkVisibility(false)end
r:SetText(s)end end end
do
function e:Toggle(i)
if self.Unloaded or not self.Window then
return end
if i==nil then
i=not self.Toggled end
local j=self.Window._W
if j and j.Customizing and not i then
j.Customizing.Close(true)end
self.Toggled=i
if not i then
aA.Release()end
self.Window:_setVisible(i)end
function e:_showLook(i,j,k)
if self.Unloaded then
return end
local l=false
for m in pairs(b.Settings)do
l=l or i.set[m]~=b.Current.set[m]end
b.Current=i
local m,n=b.Resolve(i)
if self.ThemeMorph then
self.ThemeMorph:Disconnect()
self.ThemeMorph=nil end
self.Theme=i.name or b.DEFAULT_NAME
local function o()
b.Painted=n
for p,q in pairs(m)do
g[p]=q end
bi(k)
bj()
self:UpdateKeybindFrame()
local p=self.Window and self.Window._W
if p and p.Customizing then
p.Customizing.Refresh()end end
if bY()then
l=true end
local p=self.Window
local q=p and p._W
if l then
am.Apply()end
if q and l then
p:SetCornerRadius(i.set.WindowCorner or q.Info.OwnCornerRadius)end
if j and j>0 then
local r,s,t={},0,0
for u in pairs(m)do
r[u]=g[u]end
local u={}
for v in pairs(b.Painted)do
u[v]=true end
for v in pairs(n)do
u[v]=true end
local v={}
for w in pairs(u)do
local x,y=b.Painted[w],n[w]
if x and y then
v[w]={a=x,b=y}end end
b.Painted=table.clone(n)
local w=q and q.Holder.Visible and cy(p)
self.ThemeMorph=a5.Heartbeat:Connect(function(x)
s+=x
if s>=j then
self.ThemeMorph:Disconnect()
self.ThemeMorph=nil
return o()end
if s-t<1/61 then
return end
t=s
local y=cr:GetValue(s/j,Enum.EasingStyle.Quint,Enum.EasingDirection.Out)
for z,A in pairs(m)do
local B=r[z]
if typeof(B)=="number"then
g[z]=B+(A-B)*y elseif B then
g[z]=B:Lerp(A,y)end end
for z,A in pairs(v)do
local B={}
for C=0,4 do
local D=C/4
B[C+1]=ColorSequenceKeypoint.new(D,b.Sample(A.a.Stops,D):Lerp(b.Sample(A.b.Stops,D),y))end
b.Painted[z]={Sequence=ColorSequence.new(B),Color=A.b.Color,Stops=A.b.Stops,Angle=A.a.Angle+(A.b.Angle-A.a.Angle)*y}end
bi(true,not(q and q.Holder.Visible),w and w())end)else
o()end
if q then
q:OnThemeChanged()
if p.OnThemeChanged then
task.spawn(p.OnThemeChanged,self.Theme)end end end
function e:_mayRestyle()
return not b.Current.mine or self.PlayerActed==true end
function e:SetTheme(i)
if self.Unloaded then
return false end
local j=b.Find(i)
if not j and not rawget(aI,i)then
return i==b.DEFAULT_NAME end
if not self:_mayRestyle()then
return true end
local k=j and b.Copy(j.look)or{base=i,paint={},set={}}
k.name,k.mine=i,j~=nil
self.AccentGradient=nil
self:_showLook(k,cs)
b.Save()
return true end
function e:SetAccentGradient(i)
self.AccentGradient=i
if not self:_mayRestyle()then
return end
local j
if i then
j={}
for k,l in ipairs(i.Keypoints)do
aj(j,{color=l.Value,position=l.Time})end end
b.Current.paint.Accent=j and{stops=j,angle=0}or nil
local k,l=b.Resolve(b.Current)
b.Painted=l
g.Accent,g.AccentDeep=k.Accent,k.AccentDeep
bi(true)
bj()
local m=self.Window and self.Window._W
if m and m.Customizing then
m.Customizing.Refresh()end end
function e:FactoryReset()
c6()
ch()
self.AccentGradient=nil
self:_showLook({base=b.START,paint={},set={}},cs)
b.Save()
return true end
function e:ApplyScheme(i,j)
if typeof(i)~="table"then
return false end
if not self:_mayRestyle()then
return true end
local k=b.Copy(b.Current)
k.tokens=k.tokens or{}
for l,m in pairs(i)do
local n=l=="OutlineColor"and"Rim"or b.Scheme[l]or l
local o=g[n]
if o~=nil and typeof(m)==typeof(o)then
k.tokens[n]=m end end
if i.PaneMid or i.MainColor or i.BackgroundColor then
k.paint={}
for l,m in ipairs{"Clear","Cards","Edge","Shine","Shadow","Popups"}do
k.set[m]=nil end elseif i.Accent or i.AccentColor then
k.paint.Accent,k.paint.Toggles,k.paint.Sliders=nil,nil,nil end
local l=k.tokens
if l.PaneMid and not i.Deep then
local m=l.PaneMid.G<.5
l.Deep=m and l.PaneMid:Lerp(an(),.62)or an(1,1,1)
l.CardFill=i.CardFill or(m and.5 or.64)
l.Ink=(l.PaneBottom or g.PaneBottom):Lerp(an(),m and.3 or.8)end
if i.PaneTransparency and not i.WindowClear then
l.WindowClear,l.PopupClear=ai(i.PaneTransparency*.5,.16),0 end
self:_showLook(k,nil,j)
if self.PlayerActed and not j then
b.Save()end
return true end
function e:GetScheme()
local i={}
for j,k in pairs(g)do
i[j]=k end
return i end
function e:SetDPIScale(i)
self.DPIScale=(tonumber(tostring(i):match"[%d.]+")or 100)/100
for j,k in pairs(self.Scales)do
k.Scale=self.DPIScale end
if self.Window then
self.Window:_rescale()end end
function e:OnUnload(i)
aj(self.UnloadSignals,i)end
function e:Unload()
if self.Unloaded then
return end
if self.Window and self.Window._W.Customizing then
self.Window._W.Customizing.Close(true)end
self.Unloaded=true
if self.ThemeMorph then
self.ThemeMorph:Disconnect()end
ak.Stop()
au.Stop()
aA.Stop()
for i in pairs(table.clone(bT))do
i()end
for i,j in ipairs(self.Signals)do
pcall(function()
j:Disconnect()end)end
for i,j in ipairs(self.UnloadSignals)do
task.spawn(j)end
if self.ScreenGui then
pcall(function()
self.ScreenGui:Destroy()end)end
table.clear(a4)
table.clear(aY)
if aQ then
pcall(function()
aQ:Destroy()end)end
if bo then
pcall(function()
bo:Destroy()end)end
for i,j in pairs(bG)do
pcall(function()
j:Destroy()end)
bG[i]=nil end
table.clear(self.Registry)
table.clear(bg)
table.clear(bP)
table.clear(b4)
table.clear(bh.Members)
table.clear(am.Bound)
table.clear(a7)
table.clear(ax.New)
table.clear(ax.Lists)end
((typeof(getgenv)=="function"and getgenv())or _G).Library=e
return e end
