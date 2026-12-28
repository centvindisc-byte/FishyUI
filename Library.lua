-- Generated from src/ by tools/build.sh: edit src/, not this. To write a script with it, read API.md instead.
--[[
    FishyUI — liquid glass UI library by Fishy Studios
    Drop-in API replacement for deividcomsono/Obsidian

    Target : Roblox client, Luau, any executor. Also previews in Studio edit mode.
    Load   : loadstring(game:HttpGet("https://raw.githubusercontent.com/centvindisc-byte/FishyUI/main/Library.lua"))()
]]
local d,b,ag,ap,ab,aq,ad,ai,ae,af,ah,aj,am,as=UDim2.new,UDim2.fromOffset,UDim2.fromScale,UDim.new,Vector2.new,Color3.new,math.max,math.min,math.clamp,math.floor,math.abs,table.insert,Enum.TextXAlignment,task.delay
local function aH(i)
local j=game:GetService(i)
return typeof(cloneref)=="function"and cloneref(j)or j end
local bs=aH"GuiService"
local bJ=aH"HttpService"
local aT=aH"Players"
local ba=aH"RunService"
local b1=aH"TextService"
local cs=aH"TweenService"
local aG=aH"UserInputService"
local bt=aH"Workspace"
local function aL(...)
local i,j={},{...}
for k=1,#j,2 do
aj(i,NumberSequenceKeypoint.new(j[k],j[k+1]))end
return NumberSequence.new(i)end
local a2=Font.fromEnum(Enum.Font.GothamBold)
local at=Font.new(a2.Family,Enum.FontWeight.Medium)
local bK=Font.fromEnum(Enum.Font.RobotoMono)
local aw={Bold=a2,Medium=at,Mono=bK,Room=1}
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
j.Deep=j.Deep or k and j.PaneMid:Lerp(aq(),.62)or aq(1,1,1)
j.Ink=j.PaneBottom:Lerp(aq(),k and.3 or.8)
j.WindowClear=ai(j.PaneTransparency*.5,.16)
j.CardFill=j.CardFill or(k and.5 or.64)
j.Calm=j.Calm or 0
j.PopupClear=0 end
local e=table.clone(aI.Dusk)
local aK="FishyUI"
local bL=aK.."/theme.txt"
local ct=.45
local c={MAX_STOPS=8,FILE=aK.."/looks.json",DEFAULT_NAME="My look",START="Dusk",READABLE=3.4,Parts={{Key="Window",Fill=true},{Key="Sidebar",Fill=true},{Key="Cards",Fill=true},{Key="Toggles",Fill=true},{Key="Sliders",Fill=true},{Key="Accent",Fill=true},{Key="Buttons",Fill=true},{Key="Fields",Fill=true},{Key="Tabs",Fill=true},{Key="Popups",Fill=true},{Key="Titles"},{Key="Text"},{Key="Small",Name="Small text"},{Key="Icons"},{Key="Knobs"},{Key="Borders"},{Key="Edge",Name="Edge light"},{Key="Shadow"}},PartNamed={},Settings={Clear={0,60,"a"},Cards={0,100,"b"},Edge={0,100,"c"},Shine={0,60,"d"},Shadow={0,100,"e"},Popups={0,40,"f"},WindowCorner={0,28,"g"},CardCorner={0,20,"h"},ButtonCorner={0,16,"i"},SwitchCorner={0,12,"j"},SliderHeight={12,28,"k"},Border={0,3,"l"},Weight={100,900,"m"},TextSize={85,120,"n"}},Current={base="Dusk",paint={},set={}},Saved={},Fonts={},Painted={}}
for i,j in ipairs(c.Parts)do
j.Index,j.Name=i,j.Name or j.Key
c.PartNamed[j.Key]=j end
function c.Luminance(i)
local function j(k)
return k<=.04045 and k/12.92 or((k+.055)/1.055)^2.4 end
return.2126*j(i.R)+.7152*j(i.G)+.0722*j(i.B)end
function c.Contrast(i,j)
local k,l=c.Luminance(i),c.Luminance(j)
return(ad(k,l)+.05)/(ai(k,l)+.05)end
function c.Copy(i)
local j={base=i.base,paint={},set=table.clone(i.set),font=i.font,still=i.still,raw=i.raw,mine=i.mine,name=i.name}
j.tokens=i.tokens and table.clone(i.tokens)
for k,l in pairs(i.paint)do
local m={}
for n,o in ipairs(l.stops)do
m[n]={color=o.color,position=o.position}end
j.paint[k]={stops=m,angle=l.angle}end
return j end
function c.Sample(i,j)
if j<=i[1].position then
return i[1].color end
for k=2,#i do
local l,m=i[k-1],i[k]
if j<=m.position then
local n=m.position-l.position
return n>0 and l.color:Lerp(m.color,(j-l.position)/n)or m.color end end
return i[#i].color end
function c.Sequence(i)
local j={ColorSequenceKeypoint.new(0,i[1].color)}
local k=0
for l,m in ipairs(i)do
local n=ae(m.position,0,1)
if n>k+.001 and n<.998 then
aj(j,ColorSequenceKeypoint.new(n,m.color))
k=n end end
aj(j,ColorSequenceKeypoint.new(1,i[#i].color))
return ColorSequence.new(j)end
function c.Readable(i,j,k,l)
local m=c.Luminance(j)>.4 and aq()or aq(1,1,1)
for n=1,40 do
if c.Contrast(k:Lerp(i,l),j)>=c.READABLE then
break end
i=i:Lerp(m,.06)end
return i end
function c.Resolve(i)
local j=table.clone(aI[i.base]or aI.Amethyst)
local k={}
local l,m=i.paint,i.set
local n=not i.raw
local o,p=aq(1,1,1),aq()
for q,r in pairs(i.tokens or{})do
j[q]=r end
local q=l.Window and l.Window.stops
if q then
local r=c.Sample(q,0):Lerp(c.Sample(q,1),.5):Lerp(c.Sample(q,.5),.34)
local s,t=r:ToHSV()
local u=ai(1,t*2)
local function v(w,x)
return Color3.fromHSV(s,w*u,x)end
local w=.3*r.R+.59*r.G+.11*r.B<.6
if w then
local x,y=1,0
for z=0,4 do
local A=c.Sample(q,z/4)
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
local s=c.Luminance(j.TextSecondary)>.4
local t=s and o or p
local function u()
return 1-(1-j.WindowClear)*.93 end
if n and(q or m.Clear)then
local v=m.Clear and not q and ai(m.Clear/100,.15)or 0
local w=q and c.Sample(q,.5)or j.PaneMid
while j.WindowClear>v do
local x=w:Lerp(s and p or o,.75)
if c.Contrast(x:Lerp(t,u()),j.TextMuted)>=c.READABLE then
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
E=c.Readable(E,x,y,z)end
B[C]={color=E,position=D.position}end
k[w]={Sequence=c.Sequence(B),Angle=A.angle or 90,Color=B[1].color,Stops=B}
return B end
local w=v("Window",j.TextMuted,t,1-u())
if w then
if#w==1 then
local x=w[1].color
w={{color=x,position=0},{color=x:Lerp(s and p or o,.2),position=1}}
k.Window.Sequence,k.Window.Angle=c.Sequence(w),115 end
j.PaneTop,j.PaneMid,j.PaneBottom=c.Sample(w,0),c.Sample(w,.5),c.Sample(w,1)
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
local A=c.Luminance(x)<.18 and o or p
for B=1,40 do
if c.Contrast(j[z],x)>=c.READABLE then
break end
j[z]=j[z]:Lerp(A,.08)end end end end
if n then
local y=k.Cards and k.Cards.Color or j.PaneMid:Lerp(j.Deep,j.CardFill)
for z,A in ipairs{"Danger","Warning","Success"}do
for B=1,30 do
local C=k.Buttons and k.Buttons.Color or y
if ai(c.Contrast(j[A],y),c.Contrast(j[A],C))>=c.READABLE then
break end
j[A]=j[A]:Lerp(s and o or p,.08)end end
for z=1,30 do
if c.Contrast(j.Accent,y)>=(s and 3 or 2)and c.Contrast(j.Accent,j.PaneMid)>=1.8 then
break end
j.Accent=j.Accent:Lerp(s and o or p,.08)end end
return j,k end
function c.Setting(i)
local j=c.Current.set[i]
if j then
return j end
local k=c.Resolve(c.Current)
local l={Clear=k.WindowClear,Cards=k.CardFill,Edge=1-k.EdgeTransparency,Shine=1-k.SheenTransparency,Shadow=1-k.ShadowTransparency,Popups=k.PopupClear}
if l[i]then
return af(l[i]*100+.5)end
return({CardCorner=12,ButtonCorner=9,SwitchCorner=8,SliderHeight=20,Border=1,Weight=500,TextSize=100})[i]end
function c.Encode(i)
local j={"FISHY1","b"..i.base}
for k,l in ipairs(c.Parts)do
local m=i.paint[l.Key]
if m then
local n=string.format("p%d_%d_",l.Index,(m.angle or 90)%360)
for o,p in ipairs(m.stops)do
n..=p.color:ToHex():upper()..string.format("%02X",af(p.position*100+.5))end
aj(j,n)end end
local k={}
for l,m in pairs(i.set)do
aj(k,"s"..c.Settings[l][3]..string.format("%d",af(m+.5)))end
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
function c.Decode(i)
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
local r=o and c.Parts[tonumber(o)]
if r and#q%8==0 then
local s={}
for t=1,ai(#q/8,r.Fill and c.MAX_STOPS or 1)do
local u=(t-1)*8
aj(s,{color=k(q:sub(u+1,u+6)),position=ae(tonumber(q:sub(u+7,u+8),16)/100,0,1)})end
table.sort(s,function(t,u)
return t.position<u.position end)
j.paint[r.Key]={stops=s,angle=tonumber(p)%360}end elseif m=="s"then
local o,p=n:match"^(%l)(%d%d?%d?)$"
for q,r in pairs(c.Settings)do
if r[3]==o then
j.set[q]=ae(tonumber(p),r[1],r[2])end end elseif m=="t"or m=="n"then
local o,p=n:match"^(%a+)_(%x+)$"
local q=o and e[o]
if m=="t"and typeof(q)=="Color3"and#p==6 then
j.tokens=j.tokens or{}
j.tokens[o]=k(p)elseif m=="n"and typeof(q)=="number"and tonumber(p)then
j.tokens=j.tokens or{}
j.tokens[o]=ae(tonumber(p)/1000,0,1)end elseif m=="f"and c.Fonts[n]then
j.font=n elseif l=="x"then
j.still=true elseif l=="r"then
j.raw=true end end
return j end
function c.CleanName(i)
i=tostring(i or""):gsub("%c",""):gsub("^%s+",""):gsub("%s+$","")
local j,k=pcall(function()
return utf8.offset(i,25)end)
return if j and k then i:sub(1,k-1)else i:sub(1,96)end
function c.FreeName(i)
local j,k=i,1
while j==c.DEFAULT_NAME or rawget(aI,j)or c.Find(j)do
k+=1
j=i.." "..k end
return j end
function c.Describe(i)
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
function c.Save()
if typeof(writefile)~="function"then
return end
local i={}
for j,k in ipairs(c.Saved)do
i[j]={name=k.name,code=c.Encode(k.look)}end
pcall(function()
if typeof(isfolder)=="function"and typeof(makefolder)=="function"and not isfolder(aK)then
makefolder(aK)end
writefile(c.FILE,bJ:JSONEncode{version=2,current=c.Encode(c.Current),mine=c.Current.mine==true,saved=i})end)end
function c.Load()
if typeof(readfile)~="function"or typeof(isfile)~="function"then
return nil end
local i
pcall(function()
if isfile(c.FILE)then
local j=bJ:JSONDecode(readfile(c.FILE))
i=c.Decode(j.current)
if i then
i.mine=j.mine==true end
if not j.version and j.current=="FISHY1.bAmethyst"and not i.mine then
i=nil end
table.clear(c.Saved)
for k,l in ipairs(typeof(j.saved)=="table"and j.saved or{})do
local m=typeof(l)=="table"and c.Decode(l.code)
local n=m and c.FreeName(c.CleanName(l.name))
if m and n~=""and#c.Saved<24 then
aj(c.Saved,{name=n,look=m})end end elseif isfile(bL)then
local j=readfile(bL)
if j~="Amethyst"and rawget(aI,j)then
i={base=j,paint={},set={}}end end end)
return i end
local bM={c.DEFAULT_NAME}
function c.Find(i)
for j,k in ipairs(c.Saved)do
if k.name==i then
return k,j end end
return nil end
function c.Relist()
table.clear(bM)
aj(bM,c.DEFAULT_NAME)
for i,j in ipairs(c.Saved)do
aj(bM,j.name)end end
setmetatable(aI,{__index=function(i,j)
if j==c.DEFAULT_NAME then
return e end
local k=c.Find(j)
return k and(c.Resolve(k.look))or nil end})
local function aF()
local i=e.Accent
local j=.3*i.R+.59*i.G+.11*i.B>.55
return j and e.Ink or aq(1,1,1)end
local function b2()
if c.Painted.Window then
return c.Painted.Window.Sequence end
local i=e.LensTint
local j=aq(i.R*.6,i.G*.6,i.B*.6)
local k=if e.PaneMid.G<.5 then ai(e.PaneTransparency,.3)*.9 else 0
return ColorSequence.new{ColorSequenceKeypoint.new(.0,e.PaneTop:Lerp(j,k)),ColorSequenceKeypoint.new(.5,e.PaneMid:Lerp(j,k)),ColorSequenceKeypoint.new(1.0,e.PaneBottom:Lerp(j,k))}end
local function cW()
return ColorSequence.new{ColorSequenceKeypoint.new(.00,c.Current.paint.Edge and e.EdgeMid or aq(1,1,1)),ColorSequenceKeypoint.new(.40,e.EdgeMid),ColorSequenceKeypoint.new(1.00,e.EdgeLow)}end
local function cu()
local i=e.SheenTransparency
return aL(0,i,.55,i+(1-i)*.65,1,1)end
local cv={GlassEdge="rbxassetid://108437916503362",GlassGlow="rbxassetid://99623734860368",Spark="rbxassetid://86707188750389"}
local function bb(i,j)
return TweenInfo.new(i,Enum.EasingStyle[j],Enum.EasingDirection.Out)end
local h={Now=bb(0,"Quad"),Press=bb(.1,"Quad"),Hover=bb(.18,"Quart"),Leave=bb(.32,"Quart"),Enter=bb(.26,"Quint"),Exit=bb(.16,"Quad"),Move=bb(.4,"Quint")}
local aa={ViewportFill=.94,MinWindow=ab(600,400),FooterHeight=28,ResizeGrip=18,HeaderButton=32,HeaderButtons=3,SliceBaseRadius=18,GlowRingInset=28,SidebarWidth=208,SidebarInset=12,BrandHeight=56,TabHeight=38,TabGap=4,TabRadius=10,IconX=12,IconSize=16,SubHeight=28,DrawerPadTop=2,DrawerPadBottom=6,BeadHeight=24,DragHold=.22,DragSlop=8,LiftScale=1.03,PageHeaderHeight=60,PagePadding=14,ColumnGap=12,CardPadding=12,CardRadius=12,ElementGap=8,Grip=72,TapSlop=6,PingGood=100,PingFair=200}
aa.RailX=aa.IconX+aa.IconSize/2
aa.SubLabelX=aa.RailX+14
aa.HeaderReserve=14+aa.HeaderButtons*aa.HeaderButton+14
local au={Quick=900,Move=420,Glide=150,Give=.9}
local bN={TabLens={Height=aa.TabHeight,MaxStretch=22,StretchPerSpeed=.045,Squash=5,PressX=4,PressY=2,FlareRest=.62,FlarePeak=.24},Bead={Height=aa.BeadHeight,MaxStretch=9,StretchPerSpeed=.035,Squash=1,PressX=0,PressY=0},Slot={Height=aa.TabHeight,MaxStretch=12,StretchPerSpeed=.04,Squash=3,PressX=0,PressY=0},ListLens={Height=28,MaxStretch=10,StretchPerSpeed=.03,Squash=3,PressX=0,PressY=0}}
local g={LocalPlayer=aT.LocalPlayer,IsMobile=aG.TouchEnabled and not aG.KeyboardEnabled,ScreenGui=nil,Window=nil,KeybindFrame=nil,Toggled=false,Unloaded=false,Options={},Toggles={},Labels={},Buttons={},DependencyBoxes={},Signals={},UnloadSignals={},Icons={},Themes=aI,ThemeOrder=bM,Theme=c.DEFAULT_NAME,StartTheme=c.START,Language="en",FontFamily="Gotham",AccentGradient=nil,Registry={},ActivityLog={},ActivityListeners={},CornerRadius=14,DPIScale=1,NotifySide="Right",ShowCustomCursor=true,Cursor="Default",CursorStyles={"Default"},ForceCheckbox=false,ShowToggleFrameInKeybinds=true,ToggleKeybind=Enum.KeyCode.RightControl,Scheme={BackgroundColor=e.PaneMid,MainColor=e.PaneTop,AccentColor=e.AccentDeep,OutlineColor=e.PaneTop,FontColor=e.TextPrimary,RedColor=e.Danger,DarkColor=e.PaneBottom,WhiteColor=aq(1,1,1),Font=a2}}
local function a(i,j,k)
local l=Instance.new(i)
for m,n in pairs(j)do
l[m]=n end
if k then
l.Parent=k end
return l end
local function ac(i,j,k)
local l=cs:Create(i,j,k)
l:Play()
return l end
local function al(i,j)
return a("UICorner",{CornerRadius=ap(0,j)},i)end
local an={Bound={},Corners={}}
function an.Get(i,j)
return c.Current.set[i]or j end
function an.Bind(i,j)
an.Bound[i]=j
j(i)
return i end
function an.Corner(i,j,k,l)
local m=k..j
local n=an.Corners[m]
if not n then
n=function(o)
o.CornerRadius=ap(0,af(j*an.Get(k,l)/l+.5))end
an.Corners[m]=n end
return an.Bind(a("UICorner",{},i),n)end
local function cw(i)
i.Thickness=an.Get("Border",1)end
function an.Border(i,j)
local k=a("UIStroke",{ApplyStrokeMode=Enum.ApplyStrokeMode.Border,Transparency=j},i)
an.Bound[k]=cw
if an.Get("Border",1)~=1 then
cw(k)end
return k end
local bc={}
local function aS()
return an.Get("TextSize",100)/100 end
local function aU(i)
local j=i.TextSize
bc[i]=j
if aS()~=1 then
i.TextSize=j*aS()end
return i end
function an.Apply()
local i=aS()
for j,k in pairs(bc)do
if j.Parent==nil then
bc[j]=nil else
j.TextSize=k*i end end
for j,k in pairs(an.Bound)do
if j.Parent==nil then
an.Bound[j]=nil else
k(j)end end end
local ar
local function b3(i)
if typeof(i)=="function"then
return i()end
return e[i]end
local function cx(i)
for j,k in ipairs(i)do
local l=g.Registry[k[1]]
k[3]=k[3]or l and l[k[2]]or k[1][k[2]]end
return function(j,k)
for l,m in ipairs(i)do
local n=m[3]
if typeof(n)~="number"then
n=b3(n)end
local o=1-(1-n)*j
if m[4]then
m[4]:Cancel()end
m[4]=k and ac(m[1],k,{[m[2]]=o})
if not k then
m[1][m[2]]=o end end end end
local bi={}
local a3=nil
local bO={}
local bj={Members={}}
local bu={bj}
local function cX(i)
local j={hidden=i,stale=false,Members={}}
aj(bu,j)
return j end
local function cy(i)
local j=bO[i]or bj
j.Members[i],bO[i],bi[i],g.Registry[i]=nil,nil,nil,nil end
setmetatable(g.Registry,{__newindex=function(i,j,k)
rawset(i,j,k)
bj.Members[j]=k end})
local b4,b5=0,false
local function cz()
local i=g.Registry
for j in pairs(i)do
if j.Parent==nil then
cy(j)end end
for j in pairs(an.Bound)do
if j.Parent==nil then
an.Bound[j]=nil end end
for j in pairs(bc)do
if j.Parent==nil then
bc[j]=nil end end end
local function f(i,j)
local k=g.Registry[i]
local l=bi[i]
if not k then
k={}
rawset(g.Registry,i,k)
bO[i]=a3
local m=a3 or bj
m.Members[i]=k
b4+=1
if b4>=1000 and not b5 then
b5=true
task.defer(function()
b5,b4=false,0
if not g.Unloaded then
cz()end end)end end
if not l then
l={}
bi[i]=l end
for m,n in pairs(j)do
local o=b3(n)
k[m]=n
l[m]=o
i[m]=o end
return i end
local function cA(i,j,k)
if not k and i.Parent==nil then
return cy(i)end
local l=bi[i]
if not l then
l={}
bi[i]=l end
for m,n in pairs(j)do
local o=b3(n)
if l[m]~=o or not(k or m=="Rotation")then
l[m]=o
i[m]=o end end end
local function bk(i,j,k)
for l,m in ipairs(bu)do
if m.hidden or(j and m~=bj)then
m.stale=true else
for n,o in pairs(m.Members)do
if not(k and k[n])then
cA(n,o,i)end end end end end
local function cB(i)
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
local function cC(i)
if not i.stale then
return end
i.stale=false
for j,k in pairs(i.Members)do
cA(j,k,false)end end
local function aD()
local i={}
return function(j,k,l)
local m=i[j]
if not m then
m={}
i[j]=m elseif m[k]==l then
return end
m[k]=l
j[k]=l end end
local function a4()
local i=c.Painted.Accent
return i and i.Sequence or ColorSequence.new(e.AccentDeep,e.Accent)end
local function cD()
local i=c.Painted.Toggles
return i and i.Sequence or a4()end
local function cY()
local i=c.Painted.Sliders
return i and i.Sequence or a4()end
local b6=ColorSequence.new(aq(1,1,1))
local function aV(i,j,k)
return{Color=function()
local l=c.Painted[i]
if l then
return l.Sequence end
return k and k()or b6 end,Rotation=function()
local l=c.Painted[i]
return l and l.Angle or j end}end
function g:Log(i)
aj(self.ActivityLog,1,{time=os.date"%H:%M:%S",title=tostring(i)})
while#self.ActivityLog>20 do
table.remove(self.ActivityLog)end
for j,k in ipairs(self.ActivityListeners)do
self:SafeCallback(k)end end
local function b7()
local i=g.Scheme
i.BackgroundColor=e.PaneMid
i.MainColor=e.PaneTop
i.AccentColor=e.AccentDeep
i.OutlineColor=e.PaneTop:Lerp(e.AccentDeep,.35)
i.FontColor=e.TextPrimary
i.DarkColor=e.PaneBottom end
local a5={Bold={FontFace=function()
return aw.Bold end},Medium={FontFace=function()
return aw.Medium end},Mono={FontFace=function()
return aw.Mono end}}
local ao
do
local i={BackgroundTransparency=1,TextSize=14,TextXAlignment=am.Left,TextTruncate=Enum.TextTruncate.AtEnd}
function ao(j,k,l)
local m=Instance.new"TextLabel"
for n,o in pairs(i)do
if k[n]==nil then
m[n]=o end end
for n,o in pairs(k)do
if n~="FontFace"then
m[n]=o end end
local n=k.FontFace
f(m,a5[if n==bK then"Mono"elseif n==at then"Medium"else"Bold"])
if not l then
aU(m)end
m.Parent=j
return m end end
local function aE(i,j,k)
local l=b1:GetTextSize(i,j,k,ab(4000,200)).X
return math.ceil(l*aS()*aw.Room)end
local function aW(i,j)
local k={}
for l,m in pairs(i)do
k[l]=m end
for l,m in pairs(j or{})do
k[l]=m end
return k end
local bv,bw
local function aX()
if bv then
return bv end
local i=g.ScreenGui
local j=i and i.Parent and i.AbsoluteSize
if j and j.X>0 then
bv=j
return j end
local k=bt.CurrentCamera
return k and k.ViewportSize or ab(1280,720)end
local function cE()
local i=g.ScreenGui
if not(i and i.Parent)then
return bs:GetGuiInset().Y end
bw=bw or ad(0,-i.AbsolutePosition.Y)
return bw end
local function b8()
local i=bt.CurrentCamera
return i and i.ViewportSize or ab(1280,720)end
local function bP(i)
if typeof(i)=="number"then
return"rbxassetid://"..i end
if typeof(i)=="string"then
if i:match"^%w+://"then
return i end
if tonumber(i)then
return"rbxassetid://"..i end
return g.Icons[i]end
return nil end
local function cZ(i)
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
local bQ
do
local i={LeftShift="LShift",RightShift="RShift",LeftControl="LCtrl",RightControl="RCtrl",LeftAlt="LAlt",RightAlt="RAlt",LeftSuper="LCmd",RightSuper="RCmd",Return="Enter",Backspace="Back",CapsLock="Caps",Escape="Esc",PageUp="PgUp",PageDown="PgDn",MB1="MB1",MB2="MB2",MB3="MB3",Zero="0",One="1",Two="2",Three="3",Four="4",Five="5",Six="6",Seven="7",Eight="8",Nine="9"}
function bQ(j)
if not j or j==""or j=="None"then
return"None"end
return i[j]or j end end
local function aJ(i)
return i.UserInputType==Enum.UserInputType.MouseButton1 or i.UserInputType==Enum.UserInputType.Touch end
local bR={}
local function aM(i,j,k)
local l=i.UserInputType==Enum.UserInputType.Touch
local m,n={os.clock()},{i.Position}
local o,p
local function q()
o:Disconnect()
p:Disconnect()
bR[q]=nil end
bR[q]=true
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
local function bS(i,j,k,l,m)
m=m or 0
i.InputBegan:Connect(function(n)
if not aJ(n)then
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
aM(n,function(v)
k(q(v))end,l)end)end
local function c_()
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
local function bT(i)
local j={}
if ba:IsStudio()and not ba:IsRunning()then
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
function g:GiveSignal(i)
aj(self.Signals,i)
return i end
function g:SafeCallback(i,...)
if typeof(i)~="function"then
return end
task.spawn(function(...)
local j,k=pcall(i,...)
if not j then
warn("[FishyUI] callback error: "..tostring(k))end end,...)end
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
if g.Unloaded then
return end
if ak.stepping then
ak.pending[i]=true else
ak.active[i]=true end
if ak.connection then
return end
ak.connection=ba.RenderStepped:Connect(function(j)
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
local function bx(i,j,k,l,m)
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
local function cF(i,j,k)
if typeof(k)=="number"then
i[j]=k else
f(i,{[j]=k})end end
local function bU(i,j,k,l)
local m=f(a("ImageLabel",{Name="GlassEdge",Size=ag(1,1),BackgroundTransparency=1,BorderSizePixel=0,Image=cv.GlassEdge,ScaleType=Enum.ScaleType.Slice,SliceCenter=Rect.new(50,50,78,78),SliceScale=ad(j,1)/aa.SliceBaseRadius,ZIndex=l or 1},i),{ImageColor3=function()
return c.Current.paint.Edge and aq(1,1,1)or e.Rim end})
cF(m,"ImageTransparency",k)
f(a("UIGradient",{Rotation=104,Transparency=aL(0,0,.50,.30,1,.08)},m),{Color=cW})
return m end
local function bl(i,j,k,l)
local m=f(a("ImageLabel",{Name="Shadow",AnchorPoint=ab(.5,.5),Position=ag(.5,.5),Size=d(1,j*2,1,j*2),BackgroundTransparency=1,Image=cv.GlassGlow,ScaleType=Enum.ScaleType.Slice,SliceCenter=Rect.new(50,50,78,78),SliceScale=j/aa.GlowRingInset,ZIndex=l or 0},i),{ImageColor3="Shadow"})
cF(m,"ImageTransparency",k)
return m end
local function c0(i,j,k,l)
local m=f(a("Frame",{Name="Specular",AnchorPoint=ab(.5,0),Position=d(.5,0,0,1),Size=d(1,-j,0,1),BackgroundColor3=aq(1,1,1),BorderSizePixel=0,ZIndex=l or 1},i),{BackgroundTransparency=function()
return 1-(1-k)*(1-e.Calm)end})
a("UIGradient",{Transparency=aL(0,1,.5,0,1,1)},m)
return m end
local function bV()
local i=e.PaneMid
return ae((i.R*.3+i.G*.6+i.B*.1-.35)/.3,0,1)end
local function bd(i)
local j,k=c.Painted.Popups,c.Painted.Window
if j then
return c.Sample(j.Stops,i)end
local l=if k and#k.Stops>1 then.3 else 1
local m=e.LensTint
local n=(1-bV())*(.2+.8*ae((ad(e.Rim.R,e.Rim.G,e.Rim.B)-.58)/.42,0,1))*(1-.7*e.Calm)
local o=aq(m.R*.54,m.G*.56,m.B*(.76-.2*e.Calm))
local p,q=e.PaneMid:Lerp(e.PaneTop,l):Lerp(o,.42*n),e.PaneMid:Lerp(o,.3*n)
local r=e.PaneMid:Lerp(e.PaneBottom,l):Lerp(o,.2*n):Lerp(e.AccentDeep,.08)
if i<.5 then
return p:Lerp(q,i*2)end
return q:Lerp(r,i*2-1)end
local function bW()
return ColorSequence.new{ColorSequenceKeypoint.new(0,bd(0)),ColorSequenceKeypoint.new(.5,bd(.5)),ColorSequenceKeypoint.new(1,bd(1))}end
local function be()
local i,j=bd(.5),e.Accent
for k=1,20 do
if c.Contrast(j,i)>=c.READABLE then
break end
j=j:Lerp(e.TextPrimary,.1)end
return j end
local function by()
return ad(0,e.BorderTransparency-.12)end
local function b9(i,j,k,l)
i.BackgroundColor3=aq(1,1,1)
i.BorderSizePixel=0
f(i,{BackgroundTransparency=l and"WindowClear"or"PaneTransparency"})
local m=al(i,j)
local n=f(a("UIGradient",{Rotation=115},i),l and aV("Window",115,b2)or aV("Popups",90,bW))
if l then
f(n,{Transparency=function()
return aL(0,.05*(1-e.Calm),1,.08*(1-e.Calm))end})end
local o=f(an.Border(i),{Color="Rim",Transparency="BorderTransparency"})
a("UIGradient",{Rotation=110,Transparency=aL(0,0,.45,.72,1,.4)},o)
local p=c0(i,j*4,.35,k-1)
local q=bU(i,j,"EdgeTransparency",k)
return{Corner=m,Border=o,Specular=p,Edge=q}end
local function c1()
return 1-e.CardFill end
local function c2()
return c.Current.paint.Borders and.4 or.68+e.BorderTransparency*.3 end
local function cG(i)
return function()
return c.Painted[i]and aq(1,1,1)or e.Deep end end
local function ca()
return.5+.28*ad(bV(),e.Field.G)end
local function bz()
return if c.Current.paint.Borders then e.Rim else e.Rim:Lerp(e.LensTint,ad(bV(),.85))end
local function bm(i,j,k)
local l=b9(i,j,k)
f(i,{BackgroundTransparency="PopupClear"})
return l end
local a6,aY,bn,aN=1,2,3,4
local function bA(i,j)
local k={t=-1}
k.Clip=a("Frame",{Name="Join",BackgroundTransparency=1,ClipsDescendants=true,Visible=false,ZIndex=j},i)
k.Ring=a("Frame",{BackgroundTransparency=1,AnchorPoint=ab(.5,.5)},k.Clip)
local function l(m,n)
local o=a("Frame",{BackgroundTransparency=1,Position=b(n,n),Size=d(1,-n*2,1,-n*2),ZIndex=m},k.Ring)
a("UICorner",{CornerRadius=ap(.5,0)},o)
return a("UIStroke",{},o)end
k.GlassStroke,k.RimStroke=l(1,0),l(2,1)
f(k.RimStroke,{Color="Rim",Transparency=by})
f(k.GlassStroke,{Color=function()
return bd(ad(0,k.t))end})
function k.Place(m,n,o,p,q,r,s,t,u)
m(k.Clip,"Visible",p>=1)
if p<1 then
return end
local v=3
local w=if n<=aY then not o else o
local x,y,z,A
if n%2==1 then
x,y=w and q-p or s-v,n==a6 and r or t-p
z,A=w and 0 or p+v,n==a6 and p or 0
m(k.Clip,"Size",b(p+v,p))else
x,y=n==aN and q or s-p,w and r-p or t-v
z,A=n==aN and p or 0,w and 0 or p+v
m(k.Clip,"Size",b(p,p+v))end
m(k.Clip,"Position",b(x,y))
m(k.Ring,"Position",b(z,A))
m(k.Ring,"Size",b(p*2,p*2))
m(k.GlassStroke,"Thickness",math.ceil(p*.45)+v+2)
local B=af(ae((y+p/2)/ad(1,u),0,1)*20+.5)/20
if B~=k.t then
k.t=B
k.GlassStroke.Color=bd(B)end end
return k end
local function bB(i,j)
i.BorderSizePixel=0
f(i,{BackgroundColor3=cG"Cards",BackgroundTransparency=c1})
an.Corner(i,j,"CardCorner",12)
f(a("UIGradient",{},i),aV("Cards",90))
return f(an.Border(i),{Color="Rim",Transparency=c2})end
local function a7(i,j,k)
local function l()
return not k and c.Painted.Fields end
i.BorderSizePixel=0
f(i,{BackgroundColor3=function()
return l()and aq(1,1,1)or e.Field end,BackgroundTransparency=function()
if l()then
return.12 end
return ai(e.FieldTransparency,.5+.4*ad(bV(),e.Field.G))end})
an.Corner(i,j,"ButtonCorner",9)
local m=a("UIGradient",{Transparency=aL(0,0,1,.35),Rotation=90},i)
if not k then
f(m,aV("Fields",90))end
return f(an.Border(i,.78),{Color=bz})end
local function cH(i,j,k,l)
local m=g.Registry[i].BackgroundTransparency
local function n()
local o=m()
return k.Disabled and o+(1-o)*.5 or o end
f(i,{BackgroundTransparency=n})
return function()
l.TextTransparency=k.Disabled and.5 or 0
i.BackgroundTransparency,j.Transparency=n(),k.Disabled and.9 or.78 end end
local function cb(i,j,k,l)
local m=a("Frame",{Name="Fill",BackgroundColor3=aq(1,1,1),BorderSizePixel=0,ZIndex=j},i)
f(a("UIGradient",{},m),{Color=k,Rotation=function()
local n=c.Painted[l]or c.Painted.Accent
return n and n.Angle or 0 end})
return m end
local function cc(i,j,k,l)
local m=f(a("Frame",{Name="Knob",AnchorPoint=ab(.5,.5),Size=b(j,j),BorderSizePixel=0,ZIndex=l},i),{BackgroundColor3=function()
return(c.Current.paint.Knobs or e.Knob.G>.5)and e.Knob or aq(1,1,1)end})
if k then
al(m,k)end
f(a("UIStroke",{Transparency=.65},m),{Color=function()
return c.Current.paint.Knobs and c.Luminance(e.Knob)<.2 and aq(1,1,1)or e.Ink end})
return m end
local function cd()
return c.Painted.Tabs and.25 or.62 end
local function bf(i,j,k,l,m)
local n=f(a("Frame",{Name="Lens",AnchorPoint=ab(.5,.5),Position=ag(.5,.5),Size=ag(1,1),BackgroundColor3=aq(1,1,1),BorderSizePixel=0,ZIndex=k},i),{BackgroundTransparency=cd})
al(n,j)
f(a("UIGradient",{Transparency=NumberSequence.new(0,m and 0 or.63)},n),aV("Tabs",0,a4))
if l then
f(a("UIStroke",{ApplyStrokeMode=Enum.ApplyStrokeMode.Border,Transparency=.6},n),{Color="Accent"})end
return n end
local function bC(i,j,k,l,m)
local n=a("Frame",{Name="Tile",AnchorPoint=ab(.5,.5),Size=b(k,l),BackgroundColor3=aq(1,1,1),BorderSizePixel=0,ZIndex=j},i)
al(n,m or 8)
f(a("UIGradient",{Rotation=45},n),{Color=a4})
return n end
local function c3(i,j)
local k=ad(i.AbsoluteSize.X,i.AbsoluteSize.Y)
local l=f(a("Frame",{Name="Pulse",AnchorPoint=ab(.5,.5),Position=ag(.5,.5),Size=b(0,0),BackgroundTransparency=.72,BorderSizePixel=0,ZIndex=j or 5},i),{BackgroundColor3="Accent"})
al(l,999)
ac(l,h.Move,{Size=b(k*1.3,k*1.3),BackgroundTransparency=1})
as(h.Move.Time,function()
l:Destroy()end)end
local function ce(i,j,k)
local l=a("TextButton",{Name=j,Text="",AutoButtonColor=false,BackgroundTransparency=1,AnchorPoint=ab(1,0),Position=d(1,k,0,13),Size=b(aa.HeaderButton,aa.HeaderButton),ZIndex=20},i)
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
local function c4(i,j)
local k=a("TextButton",{Name="Close",Text="",AutoButtonColor=false,BackgroundTransparency=1,AnchorPoint=ab(1,0),Position=d(1,-10,0,10),Size=b(18,18),ZIndex=30},i)
local l=f(a("Frame",{Size=ag(1,1),BackgroundTransparency=.9,BorderSizePixel=0,ZIndex=30},k),{BackgroundColor3="LensTint"})
al(l,6)
local m=f(a("Frame",{AnchorPoint=ab(.5,.5),Position=ag(.5,.5),Size=b(9,2),BorderSizePixel=0,ZIndex=31},k),{BackgroundColor3="TextSecondary"})
al(m,1)
k.MouseEnter:Connect(function()
ac(l,h.Hover,{BackgroundTransparency=.76})
ac(m,h.Hover,{Size=b(11,2),BackgroundColor3=e.TextPrimary})
ar"Hover"end)
k.MouseLeave:Connect(function()
ac(l,h.Leave,{BackgroundTransparency=.9})
ac(m,h.Leave,{Size=b(9,2),BackgroundColor3=e.TextSecondary})end)
k.MouseButton1Click:Connect(function()
j:ClosePopup()end)
return k end
local function bo(i,j,k,l)
local m=k.Axis~="X"
local n,o=m and i.Position.X or i.Position.Y,m and i.Size.X or i.Size.Y
local p={Whole=true,value=0,velocity=0,target=0,targetFn=nil,length=k.Height or k.Width,press=0,pressVelocity=0,pressTarget=0,holdUntil=0}
local function q()
if p.targetFn then
return p.targetFn()end
return p.target end
local r=aD()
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
self.value,self.velocity=ak.Solve(self.value,self.velocity,w,au.Move,au.Give,v)
self.press,self.pressVelocity=ak.Solve(self.press,self.pressVelocity,self.pressTarget,au.Quick,au.Give,v)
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
local function cI(i,j)
local k=a("Frame",{Name="Chevron",AnchorPoint=ab(.5,.5),BackgroundTransparency=1,Size=b(10,10),ZIndex=j},i)
local l={}
for m,n in ipairs{45,-45}do
l[m]=a("Frame",{AnchorPoint=ab(.5,.5),Position=d(.5,0,.5,m==1 and-2 or 2),Size=b(6,1.5),Rotation=n,BorderSizePixel=0,ZIndex=j},k)
ax.Add(l[m])end
return k,l end
local function c5(i,j)
local k=a("Frame",{Name="Check",AnchorPoint=ab(.5,.5),Position=ag(.5,.5),BackgroundTransparency=1,Size=b(12,12),ZIndex=j},i)
local l=f(a("Frame",{AnchorPoint=ab(.5,.5),Position=b(2.9,7.3),Size=b(0,2),Rotation=45,BorderSizePixel=0,ZIndex=j},k),{BackgroundColor3=aF})
local m=f(a("Frame",{AnchorPoint=ab(.5,.5),Position=b(7.3,5.6),Size=b(0,2),Rotation=-50,BorderSizePixel=0,ZIndex=j},k),{BackgroundColor3=aF})
al(l,1)
al(m,1)
ax.Add(l)
ax.Add(m)
local n=0
local function o(p,q)
n+=1
local r=n
if q then
l.Size=b(p and 4.5 or 0,2)
m.Size=b(p and 9 or 0,2)
return end
if p then
ac(l,h.Press,{Size=b(4.5,2)})
as(.08,function()
if r==n then
ac(m,h.Exit,{Size=b(9,2)})end end)else
ac(m,h.Exit,{Size=b(0,2)})
ac(l,h.Exit,{Size=b(0,2)})end end
return k,o end
local av={SessionStart=os.clock(),Fps=0,Ping=nil,Region="--",Listeners={},Running=false}
function av.Strength(i)
if not i or i<=0 then
return 0 end
if i<=aa.PingGood then
return 3 end
if i<=aa.PingFair then
return 2 end
return 1 end
function av.StrengthColor(i)
if i>=3 then
return e.Accent end
if i==2 then
return e.Warning end
return e.Danger end
function av.Clock(i)
i=ad(0,af(i))
return string.format("%02d:%02d:%02d",af(i/3600),af(i%3600/60),i%60)end
function av.OnTick(i)
aj(av.Listeners,i)end
function av.Tell()
for i,j in ipairs(av.Listeners)do
g:SafeCallback(j)end end
function av.Start()
if av.Running then
return end
av.Running=true
task.spawn(function()
local i=aT.LocalPlayer
if not i then
return end
local j,k=pcall(function()
return aH"LocalizationService":GetCountryRegionForPlayerAsync(i)end)
if j and typeof(k)=="string"and k~=""then
av.Region=k end end)
local function i()
av.Ping=c_()
av.Tell()end
local function j()
if g.Unloaded then
return end
i()
av.Timer=as(1,j)end
task.defer(j)end
local cf,a8={},nil
function av.CountFrames(i,j)
cf[i]=j or nil
if next(cf)==nil then
if a8 then
a8:Disconnect()end
a8=nil elseif not a8 then
local k,l,m=0,0,.25
a8=ba.Heartbeat:Connect(function(n)
k+=1
l+=n
if l<m then
return end
av.Fps=af(k/l+.5)
k,l=0,0
if m<1 then
m=1
av.Tell()end end)end end
function av.Stop()
table.clear(cf)
if a8 then
a8:Disconnect()end
a8=nil
if av.Timer then
task.cancel(av.Timer)end
av.Timer=nil end
local bD=aK.."/setup.json"
local ay={TabOrder={},Folds={},FontFamily="Gotham",Pill=""}
local function bg()
if typeof(writefile)~="function"then
return end
pcall(function()
if typeof(isfolder)=="function"and typeof(makefolder)=="function"and not isfolder(aK)then
makefolder(aK)end
writefile(bD,bJ:JSONEncode(ay))end)end
local function c6()
if typeof(readfile)~="function"or typeof(isfile)~="function"then
return end
pcall(function()
if not isfile(bD)then
return end
local i=bJ:JSONDecode(readfile(bD))
if typeof(i)~="table"then
return end
for j,k in pairs(i)do
if typeof(k)==typeof(ay[j])then
ay[j]=k end end end)end
local function c7()
ay.FontFamily,ay.Pill,ay.SoundEnabled,ay.SoundVolume,ay.TabOrder,ay.Folds="Gotham","",true,.6,{},{}
if typeof(delfile)=="function"and typeof(isfile)=="function"then
pcall(function()
if isfile(bD)then
delfile(bD)end
if isfile(bL)then
delfile(bL)end end)else
bg()end end
function g:SetLanguage()
return true end
function g:T(i)
return i=="factory_reset"and"Factory Reset"or i end
local bE={{Name="Gotham",Font=Enum.Font.Gotham,Weights={400,500,700,900}},{Name="Builder",Font=Enum.Font.BuilderSans},{Name="Roboto",Font=Enum.Font.Roboto},{Name="Nunito",Font=Enum.Font.Nunito,Label=11},{Name="Ubuntu",Font=Enum.Font.Ubuntu},{Name="Source",Font=Enum.Font.SourceSans,Label=12},{Name="Titillium",Font=Enum.Font.TitilliumWeb,Label=12},{Name="Josefin",Font=Enum.Font.JosefinSans,Label=11},{Name="Oswald",Font=Enum.Font.Oswald,Label=12},{Name="Merriweather",Font=Enum.Font.Merriweather,Room=1.08},{Name="Fredoka",Font=Enum.Font.FredokaOne,Weights={400}},{Name="Mono",Font=Enum.Font.RobotoMono,Room=1.12}}
for i,j in ipairs(bE)do
j.Family=Font.fromEnum(j.Font).Family
j.Weights=j.Weights or{400,700}
c.Fonts[j.Name]=j end
local cg={[100]="Thin",[200]="ExtraLight",[300]="Light",[400]="Regular",[500]="Medium",[600]="SemiBold",[700]="Bold",[800]="ExtraBold",[900]="Heavy"}
local function bF(i,j)
return Font.new(i.Family,Enum.FontWeight[cg[ae(af(j/100+.5),1,9)*100]])end
local function c8(i)
if i.Learned then
return true end
local j,k=pcall(function()
return b1:GetFamilyInfoAsync(i.Family)end)
if not j or typeof(k)~="table"or typeof(k.Faces)~="table"then
return false end
local l,m={},{}
for n,o in pairs(k.Faces)do
local p=typeof(o.Weight)=="EnumItem"and o.Weight.Value or tonumber(o.Weight)
if p and cg[p]and not l[p]then
l[p]=true
aj(m,p)end end
if#m==0 then
return false end
table.sort(m)
i.Weights,i.Learned=m,true
return true end
local function bX()
local i=c.Current
local j=c.Fonts[i.font or ay.FontFamily]or bE[1]
local k=i.set.Weight or 500
local l=ai(900,k+200)
local m=j.Name..k
g.FontFamily=j.Name
if aw.Id==m then
return false end
aw.Id=m
aw.Bold,aw.Medium=bF(j,l),bF(j,k)
aw.Mono=if j.Name=="Mono"then aw.Bold else bK
aw.Room=(j.Room or 1)*(1+ad(0,l-700)/200*.08)
g.Scheme.Font=aw.Bold
return true end
function g:SetFontFamily(i)
local j=c.Current
if j.font and not self:_mayRestyle()then
return true end
ay.FontFamily=(c.Fonts[i]or bE[1]).Name
bg()
if j.font then
j.font=nil
c.Save()end
if bX()then
an.Apply()end
bk()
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
local I=a("Frame",{Name="Cut",BackgroundTransparency=1,ClipsDescendants=z,ZIndex=2,Position=z and b(-4000,t and A-4000 or A)or nil,Size=b(9000,4000)},H)
local J,K=z and 4000 or 0,if not z then 0 elseif t then 4000-A else-A
local L=a("Frame",{Name="Inner",BackgroundTransparency=1,Size=b(o,p),ZIndex=2})
for M,N in ipairs(m:GetChildren())do
if N:IsA"GuiObject"and N.Name~="Specular"and N.Name~="GlassEdge"then
N.Parent=L end end
L.Parent=m
a("TextButton",{Name="Catcher",Text="",AutoButtonColor=false,BackgroundTransparency=1,Size=ag(1,1),ZIndex=0},m)
a("Folder",{Name="PopupCatcher"},H)
m.AnchorPoint,m.ZIndex,m.ClipsDescendants=Vector2.zero,2,true
m.Parent=I
local M=bl(I,20,"ShadowTransparency",0)
M.AnchorPoint=Vector2.zero
local N=z and{bA(I,3),bA(I,3)}or{}
local O=aD()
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
local az=T[_]-R[_]
if ah(az)>.12 or ah(S[_])>3 then
R[_],S[_]=ak.Solve(R[_],S[_],T[_],U and _%2==0 and au.Move or au.Quick,1,W)
Z=true else
R[_],S[_]=T[_],0 end end
return Z and(U or ah(R[P]-A)>3)end
function V:Render()
local W,X=af(R[1]+.5),af(R[2]+.5)
local Y,Z=ad(W+2,af(R[3]+.5)),ad(X+1,af(R[4]+.5))
local _,az=Y-W,Z-X
local aA=ah((t and Z or X)-A)
local aB=U and ai(28,_*.34)*ae(1.3-2*az/p,0,1)or 0
local aC=af(ai(ad(s,aB),_/2,ad(az,4))+.5)
local aO=z and af(aC*ae(1-aA/6,0,1)+.5)or 0
local aP=t and X or X-aO
O(m,"Position",b(W+J,aP+K))
O(m,"Size",b(_,az+aO))
O(r,"CornerRadius",ap(0,aC))
local aQ=af(ae(1-ah(R[P]-A)/p,0,1)*18+.5)
O(L,"Position",b(0,w[2]-aP-B*aQ))
O(L,"Size",b(q and o or _,p))
O(L,"Visible",az>26)
O(M,"Position",b(W-20+J,aP-20+K))
O(M,"Size",b(_+40,az+aO+40))
for aR,aZ in ipairs(N)do
local a_=if aR==2 then y.X-Y else W-x.X
local a0=af(ae(ai(a_,az*.5,k*(1-aA/4)),0,k)+.5)
aZ.Place(O,t and bn or a6,(aR==2)~=t,a0,W+J,X+K,Y+J,Z+K,t and 4000 or az+aO)end
if not U and not V.gone and ah(R[P]-A)<=3 then
V.gone=true
task.defer(function()
H:Destroy()
if g.Unloaded or not n.Parent or n:FindFirstChildOfClass"UIScale"then
return end
local aR=a("UIScale",{Scale=1.025},n)
ac(aR,h.Move,{Scale=1})
as(h.Move.Time,function()
aR:Destroy()end)end)end end
function V.Close()
U,m.Interactable=false,false
ak.Wake(V)end
V:Render()
ak.Wake(V)
return V end end
local aA,bG,aZ,bp,cJ,cK,aB,ch
do
local i="iVBORw0KGgoAAAANSUhEUgAABAAAAAEYBAMAAAAwjpnhAAAAG1BMVEX///////////////////////////////////8HBRbfAAAACXRSTlMAKFB9r+taqv8mVsscAAAcaUlEQVR42u1dPXPcRrY9AKmmI7vJQHa0DzMBxdA/wT/B8UbQBEOFJAPtWAHXYiDPMpCYPWqCITbZ2OvV5rIk59RXFTnBEPrYKlvBqCnZr5awDbygu9EXPRiSkvbVC3BPlaTRDNBfuH37nntvNwBGoxEEEsXbz/H7PoD5L/DbvQh5CiCQKI693x6YP3fNzaG51n5+HiF/acp4Zu59KFH88iV+vfMFfrv/OX5/RO4JJIo35NonpGz7+1tzz8sv8NsPX+LXb73flfl84Uv8+h1puzL//vIlfv27+f+8KeM7rw1N7n/Ic6DZYAFgAWCwADBYABgMBoPROD9AaDgm5biWAysAc4YHX/gSv/7jc/z+2PDSZ4bDWj45T+6134cR8n8Z7urz1GPz502E/IXhwPcNbz4m/DbwOOy3hHc/83iw/xvl8bb9T0g7Kcduav/ZBmAjkMECwGABYLAAMBgMBqNZfgDLH20s/LkXr6Yc9M4X+O17wmGPSRzbj5Nbnmzj2P809dgybfz8GanD5+AWlovD49m0jSBlpuTeecOv92mnSRv+1fD+sw3ARiCDBYDBAsBgAWAwGAxGs/wAln9Sf8D3hIsGJGa973HcZybv3HLcOZL37ue873u89iHh0Y89nqu8+9+QmL3ltD7/fenl9Nsyfib9+47EyZVpx5OG959tADYCGSwADBYABgsAg8FgMJrlB5gzPPQxyXn3Y+J2f/sPJrf8occzHxgO+oJwWspT52ti5ZRn+zw59PgsCMd+WbOHXnl10DJsLH3uc/z+lPD1fVJ3k/vPNgAbgQwWAAYLAIMFgMFgMBjN8gP4nPGxt0fd/mb3lz8l+e3HHk99bH6/4+W4/0zy6v14NuWxDzwui5oyvvX4scUFUi/No/c/0/bVceam9Z9tADYCGSwADBYABgsAg8FgMJrlB6Dn5f3Ly2/3c8gpz/X3nM8TDkrPvafxaHpGneXYNu/9ufkzK6ZOc9x9/k7rp5z8kbf//h7pI+XYTe4/2wBsBDJYABgsAAwWAAaDwWA0yw8wR/a9v/Ti1cfeeXr0vPwXJG7+xsulpzFoe6/dQ1+X8055bN25dqFXdt1+evrbQ+8sP//cvbCmrU3tP9sAbAQyWAAYLAAMFgAGg8FgNMsPQPPev4U7T+4F2QdPuaOfv055aUjO05vzeHJaw3mDmt9D8s69Z179LwjP9cu84J3JX/fePxvHf1Lzjr+m9p9tADYCGSwADBYABgsAg8FgMJrlBwi899/d9+LNlOs+IWfl7cOdcffkjHPyAu899995HHauJsf+Xg0Pfu7ltVfWMu9sv5+9c//pOXkXPL7c5P6zDcBGIIMFgMECwGABYDAYDEYz/QAK1fPzH3k81L5Pz+5RD2fw1JeGK//dy5m3efVPyD76hzX1Uj4czHh3H83lT0n7fiDv/rvr8XyF6vn+d0kdTe4/2wBsBDJYABgsAAwWAAaDwWA00w9wbN6P9y3c2fiPPa76xvDZO4TrWh7s55/freGyPxMO/Ii88/4ZaQPlqXM19aek3J+99/GlpC1PvDZa3v625rz+JvefbQA2AhksAAwWAAYLAIPBYDCa5wewPPMXkvNuuWpKeOYzwlN/IPnt/jv0Qo/bnhbLDma8n2+fNtKLy9+r2U8P0uYX5t/nXswepIy7mM4FaGL/2QZgI5DBAsBgAWCwADAYDAajmX4Aeg6ePUvugbfH3HJImvdel3d+l3DN0NsLb/mqPevumVe+5cnzpO7jGk79xIu5/+zlxd/zyg69WP63mH4nQBP7zzYAG4EMFgAGCwCDBYDBYDAYzfMDHHt72Z97+ef0d8slvyc8lvLZN+S8e1qG5bk23v2IxMPf1Jyb99iLx9PzDPdpBwgHp1z6qRdXD0m/7Dl5c9479prYf7YB2AhksAAwWAAYLAAMBoPBaJYfYK7mXfUvyBn4Kfk+RTWP/WXNeXtvzPf3yRn7d+Fy5S3nnSO5689r4uKUu77w9rTPezF3W/9bL/d+znvHXh2Xbnr/2QZgI5DBAsBgAWCwADAYDAajWX6AeRLbfl6TG3/f46D0jLv7hE9SjnqPxMSfeWfi75tr7B77O2SvuiJ1759SluXvT2e8Q8/W9fSUvfa0H03uP9sAbAQyWAAYLAAMFgAGg8FgNMsPQOPbL0gu+hyJZdPceMsv75D98288jhp4OfbPZuzDv1cT6647J4+CnqEPTMfE7Zn792e8/4/eQ7l1U/vPNgAbgQwWAAYLAIMFgMFgMBjN9ANQf4DNRX9qzsSn587TveePavLZQ8KjHxpO+v2MfHcbU39Yc/884bL++/vou/UsN35E8vRnvffvrfnuqXc+QJP7zzYAG4EMFgAGCwCDBYDBYDAYzfIDhF5M+njGO/AoB73v5dQfe7FwhWqcuu7d9ve9vezweLJ/Jj688uGV7b9b7wGJ1ytU3w0wT/jydw3vP9sAbAQyWAAYLAAMFgAGg8FgNMsPMF/DFe25+HXn2lNO/EvN/vSAvNvu6Zf49Z/kHXsK1f3pj8mf/RqOO0fi17QM+m69u6Revw4aU98nnN5/D2CT+882ABuBDBYABgsAgwWAwWAwGM3yA9iY+EvCh/3c+G9RjTtTruzz4NDLofc5qOWnD8hZeX83OesPPa5N75/3zu+/QM7YA6oxd8uL35L2+7F+G5f/oeH9ZxuAjUAGCwCDBYDBAsBgMBiMZvkBaGz5ey8f/iV5Px09D+9nw0lfkn/ve/ntc+S9efe8OLqC28P+xDsvP6w51y6oybu3mK/JnZ/33tt3z+PIdA//44b3n20ANgIZLAAMFgAGCwCDwWAwmuUH8PeX07ixf+68ve4t2eP+qGZ/vS2H5tfvexX78fjU47mhudeey3+ftIGeaQDC048Jx/7OO/+f5sS/8c7sb3L/2QZgI5DBAsBgAWCwADAYDAajWX6AeZKbrmoumPPOxT/28uK/q4l1W25613y+QPLn6f75fUzH4cu1ycu7rzvDz7ZvH9Xz9uYIP39EOLbv87C59U3uP9sAbAQyWAAYLAAMFgAGg8FgNMsPQHPj7bvujsk75uj+9pc1e9R9nmpz52ks3M+N9/nwI3JP6nHhlyQeTtuS1nDfhzUc+SmJx8/XtKPp/WcbgI1ABgsAgwWAwQLAYDAYjGb5Aea98+oUqjny9kz8CyT2TfPm7xLOmqKaGz9Hzqmb987he0HevXffe5ceCFd+a77zz8Xz4+j+2fl++22M/DnJk39Zc15f0/rPNgAbgQwWAAYLAIMFgMFgMBjN8gNcIDzXf7+dz0EfGK5p95q/Je+1u+PxUPruPHqvhT0nz49xBzNy5FOPH6ua32hM/rlp4y81+/ODGp7e1P6zDcBGIIMFgMECwGABYDAYDEaz/AD+u+hDbz+5fX/eY+8sPHpm/g/eu/Us6Jn5dz0eSnly3Tl6ATmnz56n9w+St3/s5fY/IvnuIcmz98/8V4QHz5MYfFP7zzYAG4EMFgAGCwCDBYDBYDAYzfIDXPgSv/7T5Lw/J3nvinDhl2R/+kMvt93msz8ke+OVx4ln7aNPCYdNPQ6sUN3/Tjn5vse1KY+ndRyTmD59D6CfD9Dk/rMNwEYggwWAwQLAYAFgMBgMBoPBYDQEQfmpmyXvXYr449S94vInr85V4AfUO6OOuhKrl4rYfKBX6ttEPPBKw+Bc3QC8C/WgTA3N9NfdwTnHVNdT7Z2I8QEPjgjAwnUcvG9Bqy3/XrEhARSHyXvce+7HP6OOup4sXAfw4469c6v8wV3ZkzhIILaQX6s2D+dpoNiauu7KH66VfxP0cZBUv+7n12oLrKlWbMia9tXdf17M25LXgZU4Oe0JifXF8svJNh3dln+vfjYILlVLXG1VbwSAFnCp0u2yN39aPHXkZ9QBrAPSv/Y6AHxmr+y4X5bLTkjgErABhGs71fGdMTBnU+zu4idplHtNmWqdqL15g7SNfCuB0LXGjEH4zeF7KwHrB+jIIq2rEVdatiUd9/yxtFYZ3SLFSuy1Uz8d7/lj6arf+yINYtqc8IapeBGITmn5hkShCuXVASzIAhe9azvA5MiNaFSMDZwf5DImKlgTspiQu0ULxeQI1c4BotuNvRqy8Xg8rj6FIdqLYRujqQGXQFcGXaeEg5phl4WyI0G/xaTSL4licqQQLH+oI0hEOBwijKfnmXsGladBBmkDxeFuRQIWJCYKqjhCQAWlBQBLsbcEHQ69KaFbIaLTG74gMflKFf1qHQDWcZhOd+Jg+/am7Z/AycAgRXlzvn0TFzs43E4DIjjF4fbtXnVqiNWtdnul69UxGAy8pTxLASD35mZcKAHRlkE7ni0A3V6Ew5sIb3Sn+rEDJOT/k6+2b/fHmJaVdxSADvIkq1MBHUx6qRm2/M846Gm4QRIbsjhMMFTk5nVMdmSugpMjfEqLKg42lVdHgCSrTFg72h3kvcqo976pTLt1s5rcrtQBLMg8iaY6+WMCZH82MtxB6maprTvKkKVhlCdIXN8ibWHspnRqdFoA0D51yIX+dbypJy5teOFfGwOegum1JSZJliL0a5kkHeRkmdBjMNh0c1f0+gbfxOcXABEVI2CoplWAzN2iPXJtd4O0IXGYANlNJ4ULMt8OMRpC3k7J9JTFYZLdVETcV7vdtRxQQXe1SzRnGAMiqujO7lZLBu2KkrENq9QBrGMkkFU7sYYddGOcYMF0VnQN4nLklAD2gFdAXLjBMWvrkIjtlQjFeKz8SSdWr5LBCwMAyAdZGgCIKipOBcjGqqALhqcCpTaydsdAuFaZjdsiwsiSGKHHQMRwc1dslWUFK/G5BWADPyVAdguXpgQgO/3+K9JYatlmOSTrGCHWM3vopqeQRQJkyq34V1rttgSggnbLiHqBWHcmRJ4462i1rf91XVp38jGkKmBB5gmQ+lIM0V4GrN4K2iXc4AcxCkBByFIAYqu/MxVQtXs4GPTH1QVzdau1tOLsmyKIgSirsfJ0dQNVlAuGbyYixuuxntnjo4p2jHI9LhvGKNNj0FkBdm0DO7Sg5fMKwKrMdwDgJA1u+DZa6jpSp+oiTOwgWT0kZJ4gyoE0QOYsvACvAGDPiXsEACNg6FZ+YNmoAIycqhYtFOODzbEzNIR0a2tGrch1jKYCXAKZXmYTxJgR/1qVwUp/C1jpb8nwqlsWIHrfxIAT2w4m2wmAQWXB1GzBt3A/6vejAAAUnVFJMNU6z2jN/2KkY3C7KsoZYozQkXqwojwRV2NEcA0UUWFX6d5mjUKvFwDRstOJ2oHdbtlC0/6LlwFoxYkaQpgd6Wcb4BUEMiAJYvK8A11MUX4hkI9fjxMgG7+emI6eINQqIJ8kIkLibLFBkg2G5aAbaRqOPJlakHmCGD4pUjhRZPkdE+h7tYFacpzYSf+GDC6RKkRklx5qGCy0tDVekqMCy7iiP96ozEoBFIhtyzVSdU7HBxRknljzWOAVwiUJhQQY6ukUwBHC7NYUHZ7hB+iUpmqWRstOpvsHibbyTQOXlgDRrtgxIQiv39syhEoBSPVllJLppYLYfyNT7cCtXWm0jOFWGCfbKM0da4shG25ITYJ1HcYHRurQK0PuO7sUoD52wjeo+GWqDlGip0MkWJBAsLZTim2HLD1by67a/BqAK5FdjDIlu+Y5hatRhQmkUy5IqE/OabIrKBl/hCLQzVOIITHJAWTqY2NTu6tPziMAIYCIrqdGrBda0B6alS2jbbN0tiFrFZTUxl5iL5N09Zx2QiawKtbei6FVAaRZHfyU6Ouym0YFlHVUV2htAUTZezhENbnJe71er2cHrgAu42ATF5GpchkmS0/oXA/XAGBXlfaoQhuTXq/XO0JLaysyerL6BBIE52ymRILlCEeGUCZIkGKwbUxLAHEOLJSKSYlzCYAol3GnxnEZr8cwFoF5DrvjI+PwGJ3eykL3Ss8kIgBx1SIqEMOqWK1utZgZK0BYvSSifMdelxm9KwvPriYKQOB/qqtUOeJBuRhrO1qcvkbGAGSeaEteGLU7ciXsWfp2GT/pD7dKXbSbQq8VtxUK51nsbiABLnYrjgFX0NnIESL/aznO/9ZcQsSEl11etlGD8ywtoa/Gy1H7y2ATQQcoSn/sYM84PM7wO2bmWWdKEK9FYS0ERdZJo2KJ9epUQDGyTRy566zXqDLJk4oCAJbajjGKXgwnACWhWnZ/z0ahWRCx2kJaQmF9Y9I+4hMn7kPbxB0cOl9GW+bI0rBNfRoFcB5drbVklgIjrTtlVq5mnRUznajF0I7Po1nCejVuzeuoOPjqHd3M2mbMq/PcrdSXSwHI0jC2KlZEzgwxKiCzFcdISlVsLGZRFW5bh7YAMkqtxYaUmVU7xDoM/Efd7/f7/Sjs9/v9vi09oKtvlRiKyAg4ACFPrPdnhxCSVGvjgjBFaVkP8WlEM5fU6ZEVwO7RQRLn3hhEdpAl0IveyS04XyqnqnGUfB0nGG5hKsrQ9S2YmoZ2YVzdQdcNYqY+iRPjDbBWlITME6T/5dYZaBPQGaOGJ5fXpVGc6DoGZYuCKjfcjIGli6W3XEFJYPhHICrqbL0aq8YNrfpYe4akx9k7GJXGW2CWr06AvDqXL/+BFN0C8Pp1AmSbnQhYsW1/ZXlgF6dHnjvIANyGKFshjJZR0jhNZC5MuChOxsmVdwgGrbbbbep3zLEMZGqKUIl2u92+dLo9tdRuy6Dd1n+3yiFRwaVYbJDVO4O0KjYEsa2cL8CyHaKK98o64rJFpo7QSFE2GAyU854n2MEasgQLOHGezBgQzsuVVTSKmeZJAKgwFlHhHGJZyQYTU0ppeouoqCjQqflbTA40wc92N8cKsWm7MgK32i77NMvnYgTNWJUKW+aJTSZ2EmRZChQJxCUMkLzDEhB4Ki/TXoR81tr4HhgiWNmSGJ19nbYCxLsGOOKchEky061JAuT4LAbEdechzLFciQlA5Y4FpGRl2cPKFl5ZfVuqXc0Gi9KMc0pBz8Re36UcYKV/w1csZKgnibZiq66IWgWQJ9Be8h0rU6aYwbYjgLtp/hUQFO+4BER5ipAGUZRc6S7KKQHIxr4FNi0dE4WlT44ALH1yhKClXJEACH8TSK2KLWCD3CLLjC9gIyCRR6uKcRmJqSMpW2TrCLp2ebLP9jK2tXtj5epxi0TmMiWvBovFWeaNxImS2opX9BmKKE+mJyiRP08PhHGCDEEbN0YJgO7iojZds7HR+gEQkD7NUAAjXImuBot2Wko6FeOKgOJEC+jZiQylEZh5xv2uQnuxxow8DwsYDBQGg8FAFfRak8Bxg4h0qWKL0q/auWFVgFksNN22qtiuwpkLvpZ17AXtdnul8jBkjtUbwBBYaoEqn9dYWsTrs0jAReCmKg6nbGXjDioc77XfaRqQecGIIgGwCSBciQHRXgR0YN/EkPcQ4zK2bZ+CWQpARFhaLOkRMudDdHYBhq8oM3pXFuBws6qzzo2s6uwvVdOqxORgk4SuRZQnVsVmpV9VGhY4LJ/XHmLY67SP2V9qTR1FORWsv07ITLTCGNmfAeBHMii3UyDfPqMnKgCy/lcJWV1kxUpAjeWgp09v0/3noPeVDpaMFfTSg2JysO3bo3m9DqIKoAOUSXAZJHa3PZGEArKdd3lcswUg643HlNW8CxG05lFGQt0tTLaTjIauMQJOFFDsOH4PVZqAeUL8BfY6q9uF77HRIzw+8rSx0oN4snk0OagMzO54fGYmnQsBRZ6ZMqIzVc96/R2xcaecD9mgP07DGFEx/mo78Y0qJ9LUdivtVKMADsZjS49LP5/odnsRmfLCxmuKDxIAYDB4L2tPBaZqgdSNyIKZcFlqu6otf61i3Zy2JqBzumvtoK9bMI+26mC2dWSDwV+RVBz2KhvjIoDs9nbi9+7MnpQhoAXPdC15cFLz3ZQAkB8Ge4DA4WBKa14kgXfi0xGeAsgT12w7BmKr3aapYmKj3W63L8UfqgFq3NYAsNrv9/v9r9GPvbZW5k15Yxldv+wijhdpP7WKdeaLZYERpQWXYn2dsGkAiqomEsFHnPsm2iB97/2PZZTpsnmIU0vP7BkL532KTx9RragETWKQfuzIKgAqh0bL6nXBLmcS6Ghba/k/IQA1KMnKJWeiW9nQrdXzRuqyAxsJIa6+oFTtq3+KAaD7p26H2BthnKUg6QxZGizHxq1nSjFzUxge/grU7CAKABLYwxrE1fcRAGuZOAurGl4x/K8yY203Nqx4RGVHTIA9nKE1p+UO6CCpKoAaWZLFmC5nIsJkPB4jjKl35T0FYNqv4QYg0KuMS/Jcbbn2Z0poz6v1/JI0rb1y9oatRWMVt8s1TESAxBA5CbcPES53Y9HdKL0IZoy0M995lyGQVRWAoUrh0nupgD29+IelRNUuPYUzEULblI+kSVZdKPOcF9rtNT2iNY8lCD3jE5bFmHKnFEApJ/KkzEfN1MW4g3x7MBikWBZr/xcawOaFblqFXSbpWJ6dqTCGCoEoh4gM1w6dhrOSq7nSstVhxp3ewRgKHYyGWL5SWncI2ytbbenSj0i2S1mHUZlEAWRKaLIUv98acKIWAGCtfGRJdenJTC0L9qu1ogxgjK33aWx0wTrwKaBEXNRJGs1iKaPKC3ZFiacVQKmfqFZS4YoRkyHCLZl/qACIM4lgmQ9OtnTcwjL2EAtk6NhAKRH7Uq3sjidjFQAoxuPJNTMRonywmegobFgmU2aGVI1L2nPLrRCkDoSeBaDCGNhNpvPuzm3QrgELMp/hA02nHlhRUtxBihUZbiEf6JQ1IQtjudSa1rSFQ3ymx3Tdcp5oWgGUqaoqpF/BTJIsBc72ugKhZ8j5j9wTANmhXhwAGKa4FOvdAaNy3oRXCyx3kK5GNlBKxb4U2cH2QAVAdDIYbJcDPEIGKB00K2vPNseqmBwMyNy0mXuuDgAxEmoBWFthFWfmiAR0ESUD+mklAfXkiNr99j97Ni113VkjIwz1AjQqKe5Pt6YWkXrBskm+HZf5OK0AgEyPAc0myDaVzdHbPSrG5/AGzQMFVvrAR33o/Cgz6Fci48cmW88yfKa/IVM6G24Fy3Z3gJ2e15fW1CdRsdByk3MGo9y7Hv+NSFmW6mp3fddK5jOnW9eXrm5ry+Mn6o2pUoACn8UJRIua2LUO0uRr3a0+Kq7uLI3W/pskoOI2vel2KY3yxjUAV8rEgABAtrlVuz1S1hpbFREdboU3rokNEjiR0woAuLm1dHW7OrJZv76ppwlApqTvtaw208lsSiZHXgrdVnjjjaSB4xMllwAELZoMQzTAx/RpLG9QNTMkee2narATJZe+OQ56slpHsFG5K0ujlavBojd5lrukb2mlN1Sz6/Z8un62Jr11Pfzm9fGiJLKYANmm3rlrB/jTdQDJ1/LfdWMiqa61Y+pStS5u1HgfszRa+ub1h53yEwK4SeouDqd1vxOxoRua187S2kQoq/s4bYllacZBPf05U6GsuFOce7vIT9VgNxUCGUhSB4C9QFbvGqLiPdfdCd2+gBYNcpnfJ5X2+CXWSuMRgqWWxGSnbDuNr6hU2/aySFBM7Voww628RSCULuM6S8PaMOpuimBJFskHCECA/wC6bX/X7/m3h4ut6R3D5/Q419QxvalaTOvhK9Sxe9bW6vpt2lNYbQFndGThOn7cgdhCr+bHK1HvtDGdOUqrLbLt/f9NAD7ogIipExneodrpOmpK6055aWlO5uA9+nbOtkw3ZDCzvOl2V7+ZOUoixgAMBoPBYLw7/hdvjxLdpBWLygAAAABJRU5ErkJggg=="
local j=aK.."/sheet1.png"
local k,l,m
k,l,m,aA=1024,6,40,40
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
function bG(r,s)
local t=false
if typeof(getcustomasset)=="function"and typeof(writefile)=="function"and typeof(isfile)=="function"then
pcall(function()
if not isfile(r)then
if typeof(isfolder)=="function"and typeof(makefolder)=="function"and not isfolder(aK)then
makefolder(aK)end
writefile(r,typeof(s)=="function"and s()or q(s))end
local u=getcustomasset(r)
if typeof(u)=="string"and u~=""then
t=u end end)end
return t end
local r=aK.."/cell1.png"
local s="iVBORw0KGgoAAAANSUhEUgAAACAAAAAgBAMAAACBVGfHAAAAMFBMVEX///////////////////////////////////////////////////////////////9Or7hAAAAAEHRSTlMAESIzRFVmd4iZqrvM3e7/dpUBFQAAAGlJREFUeNrdkbENgDAQA50oJUNkFAZCsBKjUDEKLR0FBUeDlE8eiR6XZ+nltwOqFdUKWPNjDoBgK+4I4uoLSDvisAcmxGJBR9RswSmRqxSoCYYL9i9Qv6+o3oIkV+FLyW4GN1QzZfhc/wZ2pjY3TCUjrwAAAABJRU5ErkJggg=="
local t
function c.Cells(u,v,w,x,y)
if t==nil then
t=bG(r,s)end
if not t then
return end
local z=f(a("ImageLabel",{Name="Cells",BackgroundTransparency=1,Image=t,ScaleType=Enum.ScaleType.Tile,TileSize=ag(1/v,1/w),Size=ag(1,1),ZIndex=x},u),{ImageColor3=function()
return e.PaneMid:Lerp(e.Deep,.72)end})
if y then
al(z,y)end end
function aZ()
if p==nil then
p=bG(j,i)end
return p end
function bp(u,v)
if not aZ()then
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
return ab((w-1)*aA,l*m)end
function c.Initial(u)
return(u:match"^%s*([%z\1-\127\194-\244][\128-\191]*)"or"?"):upper()end
local function u(v)
local w=c.Painted[v]or c.Painted.Accent
local x=w and w.Stops[#w.Stops].color or e.Accent
if.2126*x.R+.7152*x.G+.0722*x.B>.85 then
return e.Ink:Lerp(e.AccentDeep,.25)end
return aq(1,1,1):Lerp(x,e.Calm)end
function cJ()
return u"Toggles"end
function cK()
return u"Sliders"end
aB={live={},connection=nil}
local v=12
local w=.42
function aB.Stop()
if aB.connection then
aB.connection:Disconnect()end
aB.connection=nil
table.clear(aB.live)end
function aB.Release()
for x in pairs(aB.live)do
x.hovered,x.held=false,false end end
function c.Grain(x,y,z,A,B,C,D)
local E=aZ()
if not E then
return nil end
local F=f(a("ImageLabel",{Name="Pixels",BackgroundTransparency=1,Image=E,ImageRectOffset=ab(B,0),ImageRectSize=ab(z*m/A,m),Size=b(z,A),ZIndex=y},x),D)
a("UIGradient",{Transparency=C},F)
return F end
c.ENDS=aL(0,0,.28,1,.72,1,1,0)
function c.Faint(x)
return x+(1-x)*.4*(e.Calm or 0)end
function c.Lit(x,y)
return function()
if x.Disabled then
return ColorSequence.new(e.Glyph:Lerp(e.Deep,.35))end
if x.Risky then
return ColorSequence.new(e.Danger:Lerp(aq(),.28),e.Danger)end
return y()end end
function c.RiskyText()
return e.Danger:Lerp(e.TextPrimary,.3)end
local x=aL(0,.75,.5,.3,1,0)
function ch(y,z,A,B)
local C=aZ()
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
local H=aD()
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
if aB.live[G]then
return end
aB.live[G]=true
if aB.connection then
return end
aB.connection=ba.Heartbeat:Connect(function(J)
J=ai(J,.1)
local K=os.clock()
for L in pairs(aB.live)do
if not L:Step(J,K)then
aB.live[L]=nil end
L:Draw()end
if next(aB.live)==nil then
aB.Stop()end end)end
function G:Wake(J)
if g.Unloaded or c.Current.still or not self.showing then
return end
self.restAt=ad(self.restAt,os.clock()+J)
I()end
function G:Hold(J)
self.held=J and not c.Current.still
self.soft=true
if J then
self:Wake(0)end end
function G:Hover(J)
if J and aG:GetLastInputType()==Enum.UserInputType.Touch then
self.soft=true
return self:Wake(.9)end
self.hovered=J and not c.Current.still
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
local cL,bH,ci
do
cL=aH"SoundService"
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
bH,m,n={},{},{}
local function o(p)
local q=bH[p]
if q and q.Parent then
return q end
local r=k[p]
local s=bG(aK.."/s1_"..p..".wav",function()
return l(r)end)
local t=a("Sound",{Name="FishyUI_"..p,SoundId=s or i,RollOffMaxDistance=0},cL)
t:SetAttribute("Speed",s and 1 or r[4])
bH[p]=t
return t end
function ar(p,q)
if not g.SoundEnabled or g.Unloaded or g.SoundVolume==0 then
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
t.Volume=r[1]*g.SoundVolume*(1-r[2]*4*math.random())
t.PlaybackSpeed=t:GetAttribute"Speed"*(q or 1)*(1+r[2]*(math.random()*2-1))
t.TimePosition=0
t:Play()end)end
g.SoundEnabled=true
g.SoundVolume=.6
function g:SetSoundEnabled(p)
self.SoundEnabled=p==true
ay.SoundEnabled=self.SoundEnabled
bg()end
function g:SetSoundVolume(p)
self.SoundVolume=ae(tonumber(p)or.6,0,1)
ay.SoundVolume=self.SoundVolume
bg()end
function g:PlaySound(p)
ar(p)end
function ci()
g.SoundEnabled=ay.SoundEnabled~=false
g.SoundVolume=tonumber(ay.SoundVolume)or.6 end end
local aP,a_,aO,bY,cM,cN
do
local i="iVBORw0KGgoAAAANSUhEUgAAAhwAAAAwAgMAAAAnYUuLAAAADFBMVEX////////////////1pQ5zAAAABHRSTlMAWqr/q1J2EgAABHBJREFUeNrtmLFv20YUxn9HMaJkDWYBB1DaoNKgpV3UApmtC9A/oEMSoJ08ZCjQRf+AIyZTt6p7Bi0BAmXJkG4xdDCQAt1YFOhSDQLaIiqQgYNS0Qql63BHi6I9KJabGKgfIPL4ESS/e+97794JLu3SNrKrt9LRlS9PYu/Milp3zUgMFjKP4f7Hn69N7GCg9cKMKlqP8tiWPjqnDzr9fr/f7wc5uDM3Z08/+lqHBvr723kOE4NjzxS7xe5GE9daa60nOVhrezuGprmppVjkME+/SZ9sTmrxBt6gbgalHH70mfHQ3nfwa9lASn8erGLV2ZXrW+YJH38jrdwzp4P0uiIBCtG2AjAeGEigEMG2WsU6IWJgxNuaNJNNeBys0IFmAFAJvRFAIQZoKsALzS+LLYBmeC5xyVtXAexEyQ5AaQwwrANEkKxizgIY+gAMH74cb8SjEjz72BkdA7sKoB4sXAB3BBD7aaXwDVZQxD6IGIh3AHjdntU34uHe/OKDm34KlKcm2oedFwB15UgR6FKWR13h+ugSlF4Bi5w8ixKETWFHrq+Potwri26qDxvtuRd2AFpGKQmwHYATAS1wAkigosAGa2nbIXiRFf1ofX/MVG+q28fyaAM4b+BpALRIGtUIlX2mBYsAVFrU1eorkwZULY9G9Yw6tfIQMYyMT2flvTbChiS7nIiUglitp9My7PXsrIpvwWNHSCM1eSyP0giSOqDRD+4pFOAr0C6gQcgTbvjk7rVvAFgcStEJ7KzuB+vz+LTYfQzgPIPGEJO2Ng8k9KZmyr4CbekWuwbLyHBZT9vd4iwVfW/vDHEpp/KgHpzMAwlw5ZR3tHLXw0bVVpLGcFxdn8dPs/Yt61ArD1oK9AsjgL2y8cMuwP2lLjUk/vJNEZFNnGn5WB7tWfEMdb0ZVuziOccJ6AD7iHlHsg8iAWhJ2Df1fd+mpTDlfKtb7KUti21OnDl0grfnUZnY6uHE6UqzizephTwHbwJQC2HX8HgOhQn2sGJNu9BUJlBbr4K4QB+4Yxxq5WGmOJIgcIdjHwnuK4BXfpqnSNAlbFFdFYiVhzuEsb8uD3E7FeHi0MqjFIFJ3Egetmc9JwH39W3A8SGSCnASWDhAI8q/dGoDNG3DrLduXITWWst7Zu22TZjCCylMoKZIWw/Tt0VQUxQUhcj0HwwCzsOy/UcltJko8UJEki4QlRF4hkeYxajFeLZ5rnS90dlZrNaIf+wy03rArI0WEFcBGiM4ugPAkyzG2OtfTUyJuHH3++om/sj3hZmL/ZUecLmwLDEx0PoHk6WteLO+sGX8nZzC4wCT/848t6dYYlv6yJaITfvT0/YNHbOnSVb3Ddy9dmIvgWtqyqb9qcsfTwD4LYs+NSnwGhh7j3589IuBv/rwAeSwBMZ1gN8fvnx83pvKZW5k95DH9TqLASLa/IvidPh2mhvw0Z/8dd3W65/tbiuDAUj1bv93EPI9/u9waf9r62g9uQAHtNbJBTg4FyQslzwuKI8AYt7/4aLYv/Gcw74ZhNS5AAAAAElFTkSuQmCC"
local j=aK.."/symbols2.png"
local k={"keyboard","check","triangle-alert","circle-x","bell","info","search","grip","chevron-down","chevron-up"}
aP,a_=27,10
local l
local function m()
if l==nil then
l=bG(j,i)end
return l end
function c.Icon(n,o)
local p=table.find(k,n)
if p then
return m(),ab((p-1)*aA,0)end
local q=bp(n,o or"")
return q and aZ(),q end
function c.Picture(n)
local o=bP(n)
if o then
return o end
return c.Icon(n)end
function aO(n,o,p,q,r)
local s,t=c.Icon(o,p)
if not s then
return nil end
return a("ImageLabel",{Name="Icon",BackgroundTransparency=1,Image=s,ImageRectOffset=t,ImageRectSize=ab(aA,aA),ScaleType=Enum.ScaleType.Fit,AnchorPoint=ab(.5,.5),Size=b(q,q),ZIndex=r},n)end
function bY(n,o,p)
local q=aO(n,"chevron-down",nil,15,o)
if not q then
local r,s=cI(n,o)
r.Position,r.Rotation=d(1,-16,.5,0),90
for t,u in ipairs(s)do
f(u,{BackgroundColor3=p or"TextSecondary"})end
return function(t,u)
ac(r,u and h.Now or h.Move,{Rotation=t and-90 or 90})end,r,s,"BackgroundColor3"end
q.Position=d(1,-16,.5,0)
f(q,{ImageColor3=p or"TextSecondary"})
q.ScaleType=Enum.ScaleType.Stretch
local r,s=false,0
return function(t,u)
if t==r then
return end
r=t
s+=1
local v=s
local function w()
q.ImageRectOffset=ab((table.find(k,r and"chevron-up"or"chevron-down")-1)*aA,0)end
if u or not g.Toggled then
return w()end
ac(q,h.Press,{Size=b(15,1)})
as(h.Press.Time,function()
w()
if v~=s then
return end
ac(q,h.Move,{Size=b(15,15)})end)end,q,{q},"ImageColor3"end
function cM(n,o)
local p=aO(n,"check",nil,14,o)
if not p then
local q,r=c5(n,o)
return r end
p.Position,p.ImageTransparency=ag(.5,.5),1
f(p,{ImageColor3=aF})
return function(q,r)
if r then
p.ImageTransparency=q and 0 or 1 else
ac(p,h.Hover,{ImageTransparency=q and 0 or 1})end end end
c.BAR_CELLS=aP
function c.Bar(n,o,p,q)
local r=m()
local s=a(r and"ImageLabel"or"Frame",{Name="Bar",BackgroundTransparency=1,BorderSizePixel=0,ZIndex=o},n)
if r then
s.Image,s.ImageRectOffset=r,ab(0,aA)end
f(s,{[r and"ImageColor3"or"BackgroundColor3"]=p})
return function(t,u,v,w,x)
q(s,"Visible",u>0)
q(s,"Position",b(0,t))
q(s,"Size",b(u*w/v,4))
if r then
q(s,"ImageRectSize",ab(u*a_*2,8))end
q(s,r and"ImageTransparency"or"BackgroundTransparency",x)end end
function cN(n,o,p)
local q,r=aP*a_,aD()
local s=a("Frame",{Name="Fuse",BackgroundTransparency=1,Size=b(q,4),ZIndex=p},n)
local t,u=c.Bar(s,p,"TextMuted",r),c.Bar(s,p,function()
return o end,r)
t(0,aP,aP,q,.78)
return s,function(v)
u(0,v,aP,q,0)end end end
local bI,aQ,bZ,cj,az,bq,a0,ck,cl,cm,cn,cO
do
bI={}
aQ={}
aQ.__index=aQ
local i={Frame=true,Card=true,Container=true,Instance=true,Holder=true,Page=true,Scroller=true,Button=true,Label=true,ImageLabel=true,VideoFrame=true,ViewportFrame=true}
function bZ(j)
local k=setmetatable({W=j,Built=false,Queue={},Tracks={},Scope=cX(true)},aQ)
k.Meta={__index=function(l,m)
if not i[m]or k.Built then
return nil end
k:Build()
return rawget(l,m)end}
return k end
function aQ:Mount(j)
if self.Built then
local k=a3
a3=self.Scope
local l,m=pcall(j)
a3=k
if not l then
error(m,0)end
return end
aj(self.Queue,j)
if not self.Scope.hidden then
self:Schedule()end end
function aQ:Schedule()
if self.Built or self.Scheduled then
return end
self.Scheduled=true
task.defer(function()
self.Scheduled=false
if not self.Scope.hidden and not g.Unloaded then
self:Build()end end)end
function aQ:Build()
if self.Built or g.Unloaded then
return end
self.Built=true
local j,k=self.Queue,a3
self.Queue,self.Building=nil,true
a3=self.Scope
for l,m in ipairs(j)do
local n,o=xpcall(m,debug.traceback)
if not n then
warn("[FishyUI] could not build a control: "..tostring(o))end end
self.Attach()
a3,self.Building=k,false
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
if g.Unloaded then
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
function aQ:Track(n,o,p)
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
function aQ:CatchUp()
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
function aQ:Shown(n)
if self.Scope.hidden then
self.Waiting=self.Waiting or{}
aj(self.Waiting,n)else
task.defer(n)end end
function aQ:Seen()
return self.Built and not self.Scope.hidden and self.W.Holder.Visible end
az={}
az.__index=function(n,o)
local p=az[o]
if p~=nil then
return p end
local q=rawget(n,"Host")
if not i[o]or not q or q.Built then
return nil end
q:Build()
return rawget(n,o)end
function bq(n,o)
return setmetatable({W=n,Host=o,Order=0},az)end
function az:Mount(n)
self.Host:Mount(n)end
function az:Control(n)
if self.W.Found and n.Type~="Label"and n.Type~="Stats"then
aj(self.W.Found,{n,self})end
return setmetatable(n,self.Host.Meta)end
function az:NextOrder()
self.Order+=1
return self.Order end
function a0(n,o)
return a("UIListLayout",{Padding=ap(0,o),SortOrder=Enum.SortOrder.LayoutOrder,HorizontalAlignment=Enum.HorizontalAlignment.Center},n)end
function ck(n,o,p)
o.MouseEnter:Connect(function()
local q=p()
if q and q~=""then
n:ShowTooltip(o,q)end end)
o.MouseLeave:Connect(function()
n:HideTooltip(o)end)end
function cj(n,o,p,q,r,s)
local t,u=0,aD()
local function v()
if t==0 then
return end
local w,x=aE(p.Text,13,Enum.Font.GothamMedium)*1.04+12,t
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
local r=f(ao(q,{Name="Label",FontFace=at,TextSize=13,RichText=true,Size=d(1,-10,1,0),ZIndex=2}),{TextColor3="TextSecondary"})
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
bI.KeyPicker(o,q,n,r,s)
return n end
function n:AddColorPicker(r,s)
bI.ColorPicker(o,q,n,r,s)
return n end end
local function n(o,p,q)
local r=a("Frame",{Name="Header",BackgroundTransparency=1,Size=d(1,0,0,20),LayoutOrder=1},o)
local s=bP(q)
local t=not s and bp(q,p)
local u=13
if s or t then
local v=f(a("ImageLabel",{AnchorPoint=ab(0,.5),Position=d(0,0,.5,0),Size=b(16,16),BackgroundTransparency=1,Image=s or aZ(),ScaleType=Enum.ScaleType.Fit,ZIndex=3},r),{ImageColor3="Accent"})
if t then
v.ImageRectOffset,v.ImageRectSize=t,ab(aA,aA)end
u=24 else
local v=f(a("Frame",{AnchorPoint=ab(0,.5),Position=ag(0,.5),Size=b(4,13),BorderSizePixel=0,ZIndex=3},r),{BackgroundColor3="Accent"})
al(v,2)end
local v=f(ao(r,{Text=p,TextSize=14,Position=b(u,0),Size=d(1,-u,1,0),ZIndex=3}),{TextColor3="TextPrimary"})
return r,v end
local function o(p,q,r)
local s=a("Frame",{Name=q,Size=d(1,0,0,0),AutomaticSize=Enum.AutomaticSize.Y,LayoutOrder=r},p)
bB(s,aa.CardRadius)
a("UIPadding",{PaddingTop=ap(0,aa.CardPadding),PaddingBottom=ap(0,aa.CardPadding+2),PaddingLeft=ap(0,aa.CardPadding),PaddingRight=ap(0,aa.CardPadding)},s)
a0(s,9)
return s,s end
function cn(p,q,r,s,t,u,v)
local w=bq(p,q)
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
C.Size-=b(22,0)
local D=a("TextButton",{Name="Fold",Text="",AutoButtonColor=false,BackgroundTransparency=1,Position=b(0,-10),Size=d(1,0,1,18),ZIndex=4},B)
local E,F=bY(B,3,"TextMuted")
F.Position=d(1,-7,.5,0)
local G=a("Frame",{Name="Content",BackgroundTransparency=1,Size=d(1,0,0,0),AutomaticSize=Enum.AutomaticSize.Y,LayoutOrder=3},A)
a0(G,aa.ElementGap)
w.Card,w.Frame=z,G
local H,I=G:FindFirstChildOfClass"UIListLayout",A:FindFirstChildOfClass"UIListLayout"
local J,K=0,nil
function y(L)
local M=w.Collapsed and 0 or 1
E(M==1,L)
if not K then
I.Padding=ap()
a("UIPadding",{PaddingTop=ap(0,9)},G)
K=bx(au.Move,1,1-M,function(N)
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
bg()
ar(w.Collapsed and"ToggleOff"or"ToggleOn")end)
z.Parent=r()end)
return w end
function cO(p,q,r,s)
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
E.Position=b(F,0)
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
a7(u,9)
w=a("Frame",{Name="Lens",BackgroundTransparency=1,Position=d(0,0,0,3),Size=d(0,0,1,-6),ZIndex=3},u)
x=bo(w,bf(w,7,3,false,true),{Axis="X",Width=0,MaxStretch=16,StretchPerSpeed=.04,Squash=2,PressX=0,PressY=0})
t.Card=C
C.Parent=r()
q:Track(u,function(D)
y=D
return B end)end)
function t:AddTab(C)
local D=bq(p,q)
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
ac(F.Label,h.Hover,{TextColor3=F==D and e.TextPrimary or e.TextMuted})end end
A(false)end
aj(t.Tabs,D)
if not t.ActiveTab then
t.ActiveTab=D end
q:Mount(function()
local E=a("Frame",{Name="Tab_"..C,BackgroundTransparency=1,Size=d(1,0,0,0),AutomaticSize=Enum.AutomaticSize.Y,LayoutOrder=3,Visible=t.ActiveTab==D},v)
a0(E,aa.ElementGap)
D.Frame=E
D.Button=a("TextButton",{Name=C,Text="",AutoButtonColor=false,BackgroundTransparency=1,ZIndex=4},u)
D.Label=f(ao(D.Button,{Text=C,TextSize=12,TextXAlignment=am.Center,Size=ag(1,1),ZIndex=5}),{TextColor3=function()
return t.ActiveTab==D and e.TextPrimary or e.TextMuted end})
D.Button.MouseButton1Click:Connect(function()
D:Show()end)
if not q.Building then
A(true)end end)
return D end
return t end
function az:AddDependencyBox()
local p,q=self,self:NextOrder()
local r=bq(self.W,self.Host)
r.Dependencies,r.Within={},self
local s=nil
local t
self:Mount(function()
t=a("Frame",{Name="DependencyBox",BackgroundTransparency=1,Size=d(1,0,0,0),AutomaticSize=Enum.AutomaticSize.Y,LayoutOrder=q,Visible=s~=false},p.Frame)
a0(t,aa.ElementGap)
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
aj(g.DependencyBoxes,r)
return r end
function g:UpdateDependencyBoxes()
if self._changed then
self._changed()end
for p,q in ipairs(self.DependencyBoxes)do
q:Update()end end
function az:AddLabel(p,q)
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
w=f(ao(nil,{Name="Label",Text=t.Text,FontFace=at,TextSize=13,RichText=true,TextWrapped=true,TextTruncate=Enum.TextTruncate.None,TextYAlignment=Enum.TextYAlignment.Top,Size=d(1,0,0,0),AutomaticSize=Enum.AutomaticSize.Y,LineHeight=1.15,LayoutOrder=u}),{TextColor3="TextSecondary"})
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
g.Labels[r]=t end
return t end
function az:AddStats(p,q)
local r,s=nil,p
if typeof(p)~="table"then
r,s=p,q end
s=s or{}
local t,u=self.Host,self.W
local v=self:Control{Type="Stats",Text=s.Text,Values={}}
local w,x,y={},0,{}
local z,A,B,C=self:NextOrder(),true,false,0
local D=aD()
local E,F
local function G(H)
local I=y[H]
if I then
return I end
I={Name=f(ao(E,{Name="Name",FontFace=at,TextSize=13}),{TextColor3="TextSecondary"}),Value=f(ao(E,{Name="Value",TextSize=13,TextXAlignment=am.Right,TextTruncate=Enum.TextTruncate.None}),{TextColor3="TextPrimary"})}
y[H]=I
return I end
local function H(I)
if I.Rest then
I.Rest(0,0,1,0,0)end
if I.Bar then
I.Bar(0,0,1,0,0)end end
local function I()
B=false
if not E or not E.Parent or g.Unloaded then
return end
local J,K=0,s.Max or 0
if v.Text then
F=F or f(ao(E,{Name="Title",FontFace=at,TextSize=12,Size=d(1,0,0,16)}),{TextColor3="TextMuted"})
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
local L=ae(af(C/10),1,c.BAR_CELLS)
for M,N in ipairs(w)do
local O=G(M)
local P,Q=N.Shown:match"^([%d%.,%-]+)([^%d<>&]+)$"
local R=aE(N.Shown,13,Enum.Font.GothamBold)+6
D(O.Name,"Text",N.Name)
D(O.Name,"Position",b(0,J))
D(O.Name,"Size",d(1,-R-8,0,17))
D(O.Value,"RichText",P~=nil)
D(O.Value,"Text",if P then P..'<font transparency="0.35">'..Q.."</font>"else N.Shown)
D(O.Value,"Position",d(1,-R,0,J))
D(O.Value,"Size",b(R,17))
local S=N.Amount and s.Bars~=false
if S then
local T=K>0 and N.Amount>0 and ae(af(L*N.Amount/K+.5),1,L)or 0
if s.Max then
O.Rest=O.Rest or c.Bar(E,2,"TextMuted",D)
O.Rest(J+21,L,L,C,.78)end
O.Bar=O.Bar or c.Bar(E,3,be,D)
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
an.Bind(E,J)end)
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
g.Labels[r]=v end
return v end
local function p(q,r)
local s=a("Frame",{Name="Divider",BackgroundTransparency=1,Size=d(1,0,0,10),LayoutOrder=r},q)
for t=0,1 do
local u=f(a("Frame",{AnchorPoint=ab(t,.5),Position=d(t,0,.5,0),Size=d(.5,-9,0,1),BackgroundTransparency=.55,BorderSizePixel=0},s),{BackgroundColor3="Rim"})
a("UIGradient",{Rotation=t==0 and 0 or 180,Transparency=aL(0,1,1,.3)},u)end
local t=f(a("Frame",{AnchorPoint=ab(.5,.5),Position=ag(.5,.5),Size=b(4,4),BackgroundTransparency=.15,BorderSizePixel=0},s),{BackgroundColor3="Accent"})
al(t,1)end
function az:AddDivider()
local q=self:NextOrder()
self:Mount(function()
p(self.Frame,q)end)end
local q=1.6
local r={}
c.Button=r
function r.Color(s)
if c.Painted.Buttons then
return aq(1,1,1)end
return s.Risky and not s.Disabled and e.Danger or e.LensTint end
function r.Clear(s)
if s.Disabled then
return.95 end
return c.Painted.Buttons and.15 or s.Risky and.82 or.83 end
function r.Rim(s)
return s.Disabled and.9 or s.Risky and.55 or.76 end
function r.Light(s)
return s.Risky and e.Danger or e.Accent end
function r.Text(s)
return s.Risky and c.RiskyText()or e.TextPrimary end
function az:AddButton(s,t)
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
an.Corner(L,9,"ButtonCorner",9)
f(a("UIGradient",{Transparency=aL(0,0,1,.2)},L),aV("Buttons",90))
H=f(an.Border(L),{Color=E.Risky and"Danger"or"Rim"})
G=f(ao(L,{Text=E.Text,TextSize=13,TextXAlignment=am.Center,Size=d(1,-12,1,0),Position=b(6,0),ZIndex=4}),{TextColor3=function()
return r.Text(E)end})
function J()
G.TextTransparency=E.Disabled and.55 or 0
H.Transparency=r.Rim(E)
L.BackgroundColor3,L.BackgroundTransparency=r.Color(E),r.Clear(E)end
J()
local M
local function N(O)
if not M and O then
M=c.Grain(L,3,L.AbsoluteSize.X/v.Scale.Scale-8,25,328,c.ENDS,{ImageColor3=function()
return r.Light(E)end})
if not M then
return end
M.AnchorPoint,M.Position,M.Size=ab(.5,.5),ag(.5,.5),d(1,-8,0,25)
M.ImageTransparency=1 end
if M then
ac(M,O and h.Hover or h.Leave,{ImageTransparency=O and c.Faint(.1)or 1})end end
local O,P=false,false
local function Q(R)
if R==P or(R and c.Painted.Buttons)then
return end
P=R
ac(L,h.Hover,{BackgroundColor3=R and r.Light(E)or r.Color(E),BackgroundTransparency=R and 0 or r.Clear(E)-(O and.1 or 0)})
ac(G,h.Hover,{TextColor3=R and aF()or r.Text(E)})
if M then
M.ImageColor3=R and aF()or r.Light(E)end end
local R,S
local function T(U)
if not S then
if U==0 then
return end
local V=a("UIScale",{},L)
S=bx(au.Quick,au.Give,0,function(W)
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
ac(H,h.Leave,{Transparency=r.Rim(E),Color=E.Risky and e.Danger or e.Rim})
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
c3(L,3)
ar(E.Risky and"Close"or"Press")
if E.DoubleClick and not I then
local V={}
I=V
G.Text="Click again to confirm"
ac(G,h.Hover,{TextColor3=e.Warning})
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
g:SafeCallback(E.Func)end)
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
local r=f(a("Frame",{Name="Switch",Size=b(i,j),BorderSizePixel=0,LayoutOrder=1000,ZIndex=3}),{BackgroundColor3="Field",BackgroundTransparency=ca})
an.Corner(r,m,"SwitchCorner",m)
local s=f(a("UIStroke",{},r),{Color=bz})
local t=cc(r,k,nil,6)
an.Corner(t,n,"SwitchCorner",m)
local u,v,w
local x=c.Lit(q,cD)
local function y()
u=cb(r,4,x,"Toggles")
v=u:FindFirstChildOfClass"UIGradient"
an.Corner(u,m,"SwitchCorner",m)
u.Size=ag(1,1)
u.BackgroundTransparency=1
w=ch(u,5,cJ,.1)
w.from=64
w.Label.Size=b(20,20)
w:Fit(26)
w:Draw()end
local z,A,B=q.Value and 1 or 0,0,0
local C=aD()
local function D()
local E=ai(6,ah(A)*1.2)+B*5
local F=l+(k-l)*z
local G=F-2*z+E
local H=F-ai(3,E*.3)
local I=j/2
local J=I+(i-j)*z+(.5-ae(z,0,1))*B*5
C(t,"Position",b(J,j/2))
C(t,"Size",b(G,H))end
local E=bx(520,au.Give,z,function(E,F)
z,A=E,F
D()end,.002)
local F
local function G()
local H,I=q.Value,e.Knob
if not H then
I=e.Glyph:Lerp(e.Deep,.4)elseif not c.Current.paint.Knobs and e.Knob.G<=.5 then
I=aq(1,1,1)end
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
F=bx(au.Quick,au.Give,0,function(L)
if L==B then
return end
B=L
D()end,.002)end
F:Set(K)end
function I.hold(K,L,M)
local N=(K.Position.X-r.AbsolutePosition.X)/L
local O,P,Q,R=K.Position,nil,i-j,nil
I.press(1)
aM(K,function(S)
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
local s=a("Frame",{Name="Checkbox",Size=b(20,20),LayoutOrder=1000,ZIndex=3})
a7(s,7,true)
local t=c.Lit(r,cD)
local u=cb(s,4,t,"Toggles")
u.AnchorPoint,u.Position=ab(.5,.5),ag(.5,.5)
an.Corner(u,7,"ButtonCorner",9)
local v=u:FindFirstChildOfClass"UIGradient"
local function w()
return r.Value and(r.Disabled and.6 or 0)or 1 end
local function x()
return ag(r.Value and 1 or.6,r.Value and 1 or.6)end
local y=cM(s,5)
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
function az:AddToggle(q,r)
r=r or{}
local s,t=self.W,self.Host
local u=self:Control{Type="Toggle",Value=r.Default==true,Text=r.Text or tostring(q),Risky=r.Risky==true,Disabled=r.Disabled==true,Tooltip=r.Tooltip,Callback=r.Callback,Changed=nil}
local v=r.Checkbox==true or g.ForceCheckbox
local w,x=self:NextOrder(),r.Visible~=false
u.Visible=x
local y,z
local function A()
if u.Risky then
return c.RiskyText()end
return u.Value and e.TextPrimary or e.TextSecondary end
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
if u.Disabled or not aJ(E)then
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
g:SafeCallback(u.Callback,u.Value)
g:SafeCallback(u.Changed,u.Value)
g:UpdateDependencyBoxes()
if u._synced then
g:UpdateKeybindFrame()end end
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
g.Toggles[q]=u end
return u end
function az:AddCheckbox(q,r)
return self:AddToggle(q,aW(r or{},{Checkbox=true}))end end
local b_
do
local function i()
return an.Get("SliderHeight",20)end
local function j()
return af(i()/2)end
function b_(k)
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
local A=ad(aE(q(n.Min),12,Enum.Font.GothamBold),aE(q(n.Max),12,Enum.Font.GothamBold))
x=ad(62,aE(n.Text,13,Enum.Font.GothamMedium)+10)
y=A+16+8 end
z()
local A=f(ao(u,{Name="Label",Text=n.Text,FontFace=at,TextSize=13,Size=t and d(0,x,1,0)or d(1,-90,0,18),ZIndex=2}),{TextColor3="TextSecondary"})
local B=f(ao(u,{Name="Value",TextSize=12,FontFace=a2,TextTruncate=Enum.TextTruncate.None,TextXAlignment=am.Right,AnchorPoint=ab(1,t and.5 or 0),Position=t and d(1,0,.5,0)or d(1,0,0,0),ZIndex=2}),{TextColor3="TextPrimary"})
local C=f(a("Frame",{Name="Tube",AnchorPoint=ab(0,t and.5 or 1),Position=t and d(0,x,.5,0)or d(0,0,1,0),Size=d(1,-x-y,0,v),BorderSizePixel=0,ZIndex=2},u),{BackgroundColor3="Field",BackgroundTransparency=ca})
an.Bind(a("UICorner",{},C),b_)
f(a("UIStroke",{Transparency=.78},C),{Color=bz})
local D=c.Lit(n,cY)
local E=cb(C,3,D,"Sliders")
an.Bind(a("UICorner",{},E),b_)
local F=ch(E,4,cK,.1)
local G=cc(C,v-4,nil,6)
an.Bind(a("UICorner",{},G),k)
local H,I
local J=aD()
local K={}
local function L()
local M=n.Max-n.Min
local N=n.Rounding==0 and M>=2 and M<=12 and af(M-1)or 0
for O=1,ad(N,#K)do
local P=K[O]
if not P then
P={Frame=a("Frame",{AnchorPoint=ab(.5,.5),Size=b(2,6),BorderSizePixel=0,ZIndex=5},C)}
al(P.Frame,1)
f(P.Frame,{BackgroundColor3=function()
return P.Lit and e.Knob or e.Rim end})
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
N=aE(P,12,Enum.Font.GothamBold)+4
local Q,R=P:match"^([%d%.,%-]+)([^%d<>&]+)$"
J(B,"RichText",Q~=nil)
B.Text=if Q then Q..'<font transparency="0.35">'..R.."</font>"else P
J(B,"Size",b(N,18))
if H then
H.Text=P
J(H,"Size",b(N+12,20))end end
local function P(Q)
if not H then
if not Q then
return end
H=f(ao(C,{Name="Bubble",Text=M,TextSize=11,TextTruncate=Enum.TextTruncate.None,TextXAlignment=am.Center,AnchorPoint=ab(.5,1),Size=b(N+12,20),BackgroundTransparency=0,BorderSizePixel=0,ZIndex=8}),{BackgroundColor3="Accent",TextColor3=aF})
al(H,6)
I=a("UIScale",{Scale=0},H)end
ac(I,Q and h.Enter or h.Exit,{Scale=Q and 1 or 0})end
local Q=a("TextButton",{Name="Hitbox",Text="",AutoButtonColor=false,BackgroundTransparency=1,Position=b(0,-4),Size=d(1,0,1,8),ZIndex=10},C)
local R=aD()
local S,T=false,false
local U,V
local W,X=0,0
local Y=0
local Z,_=0,0
local aC,aR=0,0
local a1,a9=0,0
local bh=0
local function br()
local b0=w+4
local co=af(b0*(1-W)+.5)
J(E,"Size",d(W,co,1,0))
F:Fit(W*bh+co,v)
local cp=ai(4,ah(X)/160)
local cq=(W>.5 and 1 or-1)*a1-math.sign(X)*cp/2
J(G,"Position",d(W,co-b0/2+cq,.5,0))
J(G,"Size",b(w+aC*3+cp-a1*2,v-4+aC*2-cp*.3+a1))
if H then
J(H,"Position",d(W,co-b0/2,0,-5))end
for cr,cP in ipairs(K)do
local cQ=cP.Pct<=W+.001
cP.Lit=cQ
R(cP.Frame,"BackgroundColor3",cQ and e.Knob or e.Rim)
R(cP.Frame,"BackgroundTransparency",cQ and 1 or.6)end end
s:Track(C,function(b0)
bh=b0
return br end)
local b0
if t then
s:Track(u,function(co)
b0=function()
local cp=af(ae(co-y-56,0,x))
J(A,"Size",d(0,ad(0,cp-8),1,0))
J(C,"Position",d(0,cp,.5,0))
C.Size=d(1,-cp-y,0,v)end
return b0 end,true)end
local function co()
z()
if b0 then
b0()end end
local cp=v
local cq=aw.Room*aS()
an.Bind(u,function()
v,w=i(),j()
u.Size=d(1,0,0,t and ad(26,v)or 26+v)
if cq~=aw.Room*aS()then
cq=aw.Room*aS()
co()
local cr=M
if cr then
M=nil
O(cr)end end
if v==cp then
return end
cp=v
C.Size=d(1,C.Size.X.Offset,0,v)
L()
br()end)
local function cr(cP)
if n.Max==n.Min then
return 0 end
return ae((cP-n.Min)/(n.Max-n.Min),0,1)end
W=cr(n.Value)
local function cP(cQ)
if not V then
return cQ end
local cR=cQ*V
local cS=af(cR+.5)
local cT=(cR-cS)*2
return(cS+math.sign(cT)*ah(cT)^2.2/2)/V end
local cQ={Whole=true}
function cQ:Step(cR)
local cS=ad(1,bh-w-4)
local cT,cU=cr(n.Value),0
if U then
cT=cP(ae(U,0,1))
Y+=((cT-W+Z)*cS/cR-Y)*(1-math.exp(-cR/.04))
Z,_=ak.Solve(Z,_,0,1400,1,cR)
W,X=cT+Z,Y+_*cS
cU=ai(1,ad(-U,U-1,0)*cS/40)else
local cV
W,cV=ak.Solve(W,X/cS,cT,au.Move,au.Give,cR)
X=cV*cS
if W<0 or W>1 then
W,a9,X=ae(W,0,1),a9+ai(8,ah(X)/40),0 end end
local cV=T and 1 or S and.4 or 0
aC,aR=ak.Solve(aC,aR,cV,T and au.Quick or au.Move,au.Give,cR)
a1,a9=ak.Solve(a1,a9,cU,au.Quick,au.Give,cR)
if ah(W-cT)*cS>.15 or ah(X)>3 or ah(_)*cS>3 or ah(aC-cV)+ah(a1-cU)>.02 or ah(aR)+ah(a9)>.4 then
return true end
W,X,Z,_,aC,aR,a1,a9=cT,0,0,0,cV,0,cU,0
return false end
function cQ:Render()
F.drive=T and 3+ai(15,ah(X)/40)or nil
br()end
local cR=0
local function cS(cT)
local cU,cV=C.AbsolutePosition.X,C.AbsoluteSize.X
if cV<=0 then
return end
local c9=(w+4)/2*r.Scale.Scale
local da=U
U=(cT-cR-cU-c9)/ad(1,cV-c9*2)
if da and(U>=1 and da<1 or U<=0 and da>0)then
a9+=ai(8,ah(X)/40)
ar"End"end
n:SetValue(n.Min+(n.Max-n.Min)*ae(U,0,1))
ak.Wake(cQ)end
local function cT(cU,cV)
local c9=af((n.Max-n.Min)*10^n.Rounding+.5)
V=c9>=1 and bh/c9>=10 and c9 or nil
local da=W
U,Y=W,0
cR=cU-C.AbsolutePosition.X-((w+4)/2+W*(bh-w-4))*r.Scale.Scale
if not cV then
cR=0
cS(cU)end
Z,_=da-cP(ae(U,0,1)),cV and 0 or X/ad(1,bh-w-4)end
local function cU(cV)
T=cV
ar(cV and"Press"or"ToggleOff")
F:Hold(cV)
P(cV)
ak.Wake(cQ)end
Q.MouseEnter:Connect(function()
S=true
if not n.Disabled then
F:Hover(true)end
ar"Hover"
ak.Wake(cQ)
local cV=n.Disabled and o.DisabledTooltip or n.Tooltip
if cV and cV~=""then
r:ShowTooltip(Q,cV)end end)
Q.MouseLeave:Connect(function()
S=false
F:Hover(false)
ak.Wake(cQ)
r:HideTooltip(Q)end)
Q.InputBegan:Connect(function(cV)
if not aJ(cV)or n.Disabled or T then
return end
local c9=cV.UserInputType==Enum.UserInputType.Touch
local da,db=cV.Position,nil
local dc=C.AbsolutePosition.X+((w+4)/2+W*(bh-w-4))*r.Scale.Scale
local dd=ah(da.X-dc)<=(w/2+(c9 and 14 or 3))*r.Scale.Scale
local function de(df)
db=c9 and Q:FindFirstAncestorWhichIsA"ScrollingFrame"
if db then
db.ScrollingEnabled=false end
cU(true)
cT(df,dd)end
if dd or not c9 then
de(da.X)end
local df=false
aM(cV,function(dg)
if n.Disabled then
return end
if not T and not df then
local dh,di=ah(dg.X-da.X),ah(dg.Y-da.Y)
if ad(dh,di)<8 then
return end
df=di>dh
if not df then
de(dg.X)end end
if T then
cS(dg.X)end end,function(dg,dh)
if not T then
if df or dh or n.Disabled then
return end
de(da.X)end
if db then
db.ScrollingEnabled=true end
U=nil
X=ae(dg.X/r.Scale.Scale*.3,-160,160)
cU(false)end)end)
local cV
local c9=a("TextButton",{Name="Type",Text="",AutoButtonColor=false,BackgroundTransparency=1,AnchorPoint=ab(1,.5),Position=d(1,4,.5,0),Size=d(1,12,1,6),ZIndex=11},B)
c9.MouseButton1Click:Connect(function()
if n.Disabled or cV then
return end
cV=a("TextBox",{Name="Number",BackgroundTransparency=1,TextXAlignment=am.Right,TextSize=12*aS(),FontFace=aw.Bold,TextColor3=be(),Text=string.format("%."..n.Rounding.."f",n.Value),ClearTextOnFocus=false,AnchorPoint=B.AnchorPoint,Position=B.Position,Size=b(ad(64,N),18),ZIndex=12},u)
a("Frame",{BackgroundColor3=be(),BorderSizePixel=0,AnchorPoint=ab(1,1),Position=ag(1,1),Size=b(ad(28,N),1),ZIndex=12},cV)
B.Visible=false
cV.FocusLost:Connect(function()
local da=tonumber((cV.Text:gsub("[^%d%.%-]","")))
cV:Destroy()
cV,B.Visible=nil,true
if da then
n:SetValue(da)end end)
cV:CaptureFocus()
cV.CursorPosition,cV.SelectionStart=#cV.Text+1,1 end)
local da={Holder=u,Label=A,Refit=co}
function da.range()
co()
L()
br()end
function da.show(db)
O(q(n.Value))
if U then
return end
if db then
if W~=cr(n.Value)then
ak.Wake(cQ)end else
W,X=cr(n.Value),0
br()end end
function da.changed(db)
if db then
F:Wake(1.2)end
if T then
ar("Tick",.9+.25*cr(n.Value))end end
function da.disable(db)
A.TextTransparency=db and.5 or 0
B.TextTransparency=db and.5 or 0
E:FindFirstChildOfClass"UIGradient".Color=D()
E.BackgroundTransparency=db and.6 or 0
F:Show(not db,true)
G.BackgroundTransparency=db and.3 or 0 end
return da end
function az:AddSlider(m,n)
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
g:SafeCallback(p.Callback,v)
g:SafeCallback(p.Changed,v)
g:UpdateDependencyBoxes()end end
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
g.Options[m]=p end
return p end end
do
local i=g.IsMobile and 37 or 32
local j=38
local k=7
local l=8
function az:AddDropdown(m,n)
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
F(n.Placeholder or"Select...",e.TextMuted)else
local I=table.concat(H,", ")
if#H>1 and aE(I,13,Enum.Font.GothamMedium)>E-44 then
I=#H.." picked"end
F(I,e.TextPrimary)end end
local H
local function I()
G()
if H then
H()end
g:SafeCallback(p.Callback,p.Value)
g:SafeCallback(p.Changed,p.Value)
g:UpdateDependencyBoxes()end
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
P=ad(P,ai(320,aE(R.Label,13,Enum.Font.GothamMedium)*1.05+62))end end
P=math.ceil(P)
local Q=p.Multi and#L>1 and j or 0
local R=ai(#L,k)*i
local S=12+N+ad(R,i)+Q
local T=a("Frame",{Name="DropdownDrawer",Size=b(P,0),ClipsDescendants=true,ZIndex=1},nil)
bm(T,12,40)
o:PlacePopup(T,y,6,S)
local U
if M then
local V=aO(T,"search",nil,15,3)
if V then
V.Position=b(21,22)
f(V,{ImageColor3="TextMuted"})end
f(a("Frame",{Position=b(10,N+1),Size=d(1,-20,0,1),BackgroundTransparency=.82,BorderSizePixel=0,ZIndex=3},T),{BackgroundColor3="Rim"})
U=f(a("TextBox",{BackgroundTransparency=1,Position=b(36,4),Size=d(1,-46,0,N-2),Text="",PlaceholderText="Search",FontFace=at,TextSize=13,TextXAlignment=am.Left,ClearTextOnFocus=false,ZIndex=3},T),{TextColor3="TextPrimary",PlaceholderColor3="TextMuted",FontFace=a5.Medium.FontFace})
aU(U)end
local V=a("ScrollingFrame",{BackgroundTransparency=1,BorderSizePixel=0,Position=b(0,6+N),Size=d(1,0,1,-(12+N+Q)),CanvasSize=d(),ScrollBarThickness=2,ScrollingDirection=Enum.ScrollingDirection.Y,ZIndex=2},T)
f(V,{ScrollBarImageColor3="Accent"})
local W=a("Frame",{BackgroundTransparency=1,Position=b(6,0),Size=d(1,-12,0,i),Visible=false,ZIndex=2},V)
local X=f(a("Frame",{AnchorPoint=ab(.5,.5),Position=ag(.5,.5),Size=ag(1,1),BackgroundTransparency=.92,BorderSizePixel=0,ZIndex=2},W),{BackgroundColor3="LensTint"})
al(X,8)
local Y=bo(W,X,bN.ListLens)
local Z=cx{{X,"BackgroundTransparency"}}
Z(0)
local _
local aC=S-(12+N+Q)
local aR,a1,a9,bh={},{},{},{}
H=function()
for br,b0 in pairs(bh)do
b0()end end
local function br(b0)
local co=a1[b0]
local cp=(b0-1)*i
local cq=a("TextButton",{Name=co.Label,Text="",AutoButtonColor=false,BackgroundTransparency=1,Position=b(6,cp),Size=d(1,-12,0,i),ZIndex=3},V)
aj(aR,cq)
local cr=p.DisabledValues[co.Key]
local cP=ao(cq,{Text=co.Label,FontFace=at,TextSize=13,Position=b(10,0),Size=d(0,P-52,1,0),TextColor3=u(co.Key)and e.TextPrimary or e.TextSecondary,TextTransparency=cr and.55 or 0,ZIndex=4})
local cQ,cR
local function cS()
cQ=bf(cq,8,2)
cQ.Size,cQ.BackgroundTransparency=d(1,0,1,-2),1
cR=bC(cq,4,20,20,6)
cR.Position=d(0,P-30,.5,0)
local cT=aO(cR,"check",nil,14,5)
if cT then
cT.Position,cT.ImageColor3=ag(.5,.5),aF()end end
local cT
local function cU(cV)
local c9=u(co.Key)
if c9==cT then
return end
cT=c9
local da=c9 and e.TextPrimary or e.TextSecondary
if c9 and not cQ then
cS()end
if cQ then
cR.Visible=c9
local db=c9 and cd()or 1
if cV then
cQ.BackgroundTransparency=db else
ac(cQ,h.Hover,{BackgroundTransparency=db})end end
if cV then
cP.TextColor3=da else
ac(cP,h.Hover,{TextColor3=da})end end
cU(true)
bh[b0]=cU
cq.MouseEnter:Connect(function()
Y:SetTarget(cp)
if not W.Visible then
Y:Snap()end
W.Visible=true
if not _ then
Z(1,h.Hover)end
_=b0
if not u(co.Key)then
ac(cP,h.Hover,{TextColor3=e.TextPrimary})end end)
cq.MouseLeave:Connect(function()
task.defer(function()
if _~=b0 or not cq.Parent then
return end
_=nil
Z(0,h.Leave)end)
if not u(co.Key)then
ac(cP,h.Leave,{TextColor3=e.TextSecondary})end end)
cq.MouseButton1Click:Connect(function()
if cr then
return end
if p.Multi then
p.Value[co.Key]=(not p.Value[co.Key])or nil
I()else
if p.Value==co.Key and p.AllowNull then
p.Value=nil else
p.Value=co.Key end
I()
o:ClosePopup()end end)end
local function b0()
local co=ad(0,#a1*i-aC)
local cp=ae(V.CanvasPosition.Y/o.Scale.Scale,0,co)
local cq=ad(1,af(cp/i)-1)
local cr=ai(#a1,math.ceil((cp+aC)/i)+2)
for cP=cq,cr do
if not a9[cP]then
a9[cP]=true
br(cP)end end end
local co
local function cp(cq)
for cr,cP in ipairs(aR)do
cP:Destroy()end
table.clear(aR)
table.clear(a1)
table.clear(a9)
table.clear(bh)
local cr=cq and cq~=""and cq:lower()or nil
for cP,cQ in ipairs(L)do
if not cr or cQ.Label:lower():find(cr,1,true)then
aj(a1,cQ)end end
V.CanvasSize=b(0,#a1*i)
b0()
if#a1==0 and not co then
co=f(ao(V,{FontFace=at,TextSize=13,TextXAlignment=am.Center,Size=d(1,0,0,i),ZIndex=4}),{TextColor3="TextMuted"})end
if co then
co.Visible,co.Text=#a1==0,cr and"Nothing found"or"Nothing here yet"end end
V:GetPropertyChangedSignal"CanvasPosition":Connect(b0)
cp(nil)
if U then
U:GetPropertyChangedSignal"Text":Connect(function()
W.Visible,_=false,nil
Z(0)
cp(U.Text)end)end
if Q>0 then
local function cq(cr,cP,cQ)
local cR=f(a("TextButton",{Name=cr,Text=cr,AutoButtonColor=false,BackgroundTransparency=.88,BorderSizePixel=0,TextSize=12,AnchorPoint=ab(cP,1),Position=d(cP,6-12*cP,1,-6),Size=d(.5,-9,0,Q-8),ZIndex=4},T),{TextColor3="TextPrimary",BackgroundColor3="LensTint",FontFace=a5.Bold.FontFace})
al(cR,8)
f(a("UIStroke",{ApplyStrokeMode=Enum.ApplyStrokeMode.Border,Transparency=.6},cR),{Color="Rim"})
cR.MouseEnter:Connect(function()
ac(cR,h.Hover,{BackgroundTransparency=.78})end)
cR.MouseLeave:Connect(function()
ac(cR,h.Leave,{BackgroundTransparency=.88})end)
aU(cR)
cR.MouseButton1Click:Connect(cQ)end
local function cr(cP)
local cQ=false
for cR,cS in ipairs(a1)do
if u(cS.Key)~=cP and not p.DisabledValues[cS.Key]then
p.Value[cS.Key],cQ=cP or nil,true end end
if cQ then
I()end end
cq("Pick all",0,function()
cr(true)end)
cq("Clear",1,function()
cr(false)end)end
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
g:GiveSignal(aT.PlayerAdded:Connect(G))
g:GiveSignal(aT.PlayerRemoving:Connect(G))end
local N=self
self:Mount(function()
w=a("Frame",{Name="Dropdown",BackgroundTransparency=1,Size=d(1,0,0,s and 54 or 32),LayoutOrder=q,Visible=r})
if s then
x=f(ao(w,{Text=p.Text,FontFace=at,TextSize=13,Size=d(1,0,0,18)}),{TextColor3="TextSecondary"})end
y=a("TextButton",{Name="Field",Text="",AutoButtonColor=false,AnchorPoint=ab(0,1),Position=d(0,0,1,0),Size=d(1,0,0,32),ZIndex=2},w)
z=a7(y,9)
A=ao(y,{FontFace=at,TextSize=13,Position=b(12,0),Size=d(1,-40,1,0),ZIndex=3})
local O
B,O=bY(y,3)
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
return aE(R,13,Enum.Font.GothamMedium)*1.06+46 end
if s then
local Q=cj(N,w,x,y,32,P)
C=function()
E=Q()or E
G()end end
if p.Multi then
N.Host:Track(y,function(Q)
if y:FindFirstChildOfClass"UIScale"then
return function()end end
E=Q
return G end)
an.Bind(A,function()
if E>0 then
G()end end)end
G()
f(A,{TextColor3=function()
return A.Text==(n.Placeholder or"Select...")and e.TextMuted or e.TextPrimary end})
local Q=cH(y,z,p,A)
function D()
Q()
if O:IsA"ImageLabel"then
O.ImageTransparency=p.Disabled and.5 or 0 end end
if p.Disabled then
D()end
w.Parent,p.Holder=N.Frame,w end)
if m then
g.Options[m]=p end
return p end end
do
function az:AddInput(i,j)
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
g:SafeCallback(l.Callback,A)
g:SafeCallback(l.Changed,A)
g:UpdateDependencyBoxes()end
self:Mount(function()
q=a("Frame",{Name="Input",BackgroundTransparency=1,Size=d(1,0,0,o and 56 or 34),LayoutOrder=m,Visible=n})
if o then
r=f(ao(q,{Text=l.Text,FontFace=at,TextSize=13,Size=d(1,-50,0,18)}),{TextColor3="TextSecondary"})end
if l.MaxLength then
s=f(ao(q,{TextSize=11,FontFace=at,TextXAlignment=am.Right,AnchorPoint=ab(1,0),Position=d(1,0,0,0),Size=b(50,18)}),{TextColor3="TextMuted"})end
t=a("Frame",{Name="Field",AnchorPoint=ab(0,1),Position=d(0,0,1,0),Size=d(1,0,0,34),ClipsDescendants=true,ZIndex=2},q)
local A=a7(t,9)
u=f(a("TextBox",{BackgroundTransparency=1,Position=b(12,0),Size=d(1,-24,1,0),Text=p,PlaceholderText=j.Placeholder or"",TextSize=13,FontFace=at,TextXAlignment=am.Left,TextTruncate=Enum.TextTruncate.AtEnd,ClearTextOnFocus=j.ClearTextOnFocus==true,ZIndex=3},t),{TextColor3="TextPrimary",PlaceholderColor3="TextMuted",FontFace=a5.Medium.FontFace})
aU(u)
local B=cH(t,A,l,u)
function x()
u.TextEditable=not l.Disabled
B()end
local C
local function D()
C=C or bx(au.Quick,.35,0,function(E)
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
ac(A,h.Hover,{Transparency=.1,Color=e.Accent})end)
u.FocusLost:Connect(function(E)
ac(A,h.Leave,{Transparency=.78,Color=bz()})
if l.Finished and E and u.Text~=l.Value then
z(u.Text)end end)
ck(k,t,function()
if l.Disabled and j.DisabledTooltip then
return j.DisabledTooltip end
return l.Tooltip end)
y()
if l.Disabled then
x()end
if o and not l.MaxLength then
v=cj(self,q,r,t,32,function()
return ad(110,aE(j.Placeholder or"",13,Enum.Font.GothamMedium)+28)end)end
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
g.Options[i]=l end
return l end end
local cP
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
local y=ao(w,{TextSize=12,TextXAlignment=am.Center,TextTruncate=Enum.TextTruncate.None,Size=ag(1,1),ZIndex=4})
local z=ao(v,{FontFace=at,TextSize=13,ZIndex=3})
local A=ao(v,{FontFace=at,TextSize=12,TextXAlignment=am.Right,TextTruncate=Enum.TextTruncate.None,AnchorPoint=ab(1,0),Position=ag(1,0),Size=d(0,50,1,0),ZIndex=3})
local B={Row=v,Cap=w,Rim=x,Key=y,Label=z,Mode=A,Paint=aD()}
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
local t=rawget(g,"KeybindFrame")
if not t then
o=true end
if g.Unloaded or not t or not t:FindFirstChild"Rows"then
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
y=ad(y,aE(v[B],12,Enum.Font.GothamBold)+14)
z=ad(z,aE(B.Text,13,Enum.Font.GothamMedium)*1.06)end end
for A,B in ipairs(i)do
if v[B]then
w+=1
local C=B:GetState()
if C then
x+=1 end
local D=r(u,B)
local E,F=D.Paint,D.Glide
E(D.Row,"Position",b(0,(w-1)*m.Row))
E(D.Cap,"Size",b(y,24))
F(D.Cap,"BackgroundColor3",C and e.Accent or e.LensTint)
F(D.Cap,"BackgroundTransparency",C and 0 or.88)
E(D.Rim,"Color",e.Rim)
F(D.Rim,"Transparency",C and.4 or.7)
E(D.Key,"Text",v[B])
F(D.Key,"TextColor3",C and aF()or e.TextSecondary)
E(D.Label,"Position",b(y+10,0))
E(D.Label,"Size",d(1,-y-62,1,0))
E(D.Label,"Text",B.Text)
F(D.Label,"TextColor3",C and e.TextPrimary or e.TextSecondary)
E(D.Mode,"Text",if C then"On"elseif B.Mode=="Toggle"then"Off"else B.Mode)
F(D.Mode,"TextColor3",C and be()or e.TextMuted)end end
for A,B in pairs(n)do
if not v[A]then
B.Row:Destroy()
n[A]=nil end end
q.Paint(q.Count,"Text",x>0 and x.." on"or"")
q.Resize(ae(math.ceil(m.Pad*2+y+z+64),m.Width,m.MaxWidth),m.Head+w*m.Row+(w>0 and m.Foot or 0))end
function g:UpdateKeybindFrame()
if p then
return end
p=true
task.defer(s)end
function cP(t)
local u=aD()
local v=a("Frame",{Name="Keybinds",BackgroundTransparency=1,Position=d(0,0,.4,0),Size=b(m.Width,m.Head),Visible=false,ZIndex=150},t)
local w=a("TextButton",{Name="Body",Text="",AutoButtonColor=false,BackgroundColor3=aq(1,1,1),BorderSizePixel=0},v)
al(w,m.Radius)
f(a("UIGradient",{Rotation=90},w),{Color=bW})
f(a("UIStroke",{ApplyStrokeMode=Enum.ApplyStrokeMode.Border},w),{Color="Rim",Transparency=by})
bU(w,m.Radius,.8,2)
local x=bl(w,21,"ShadowTransparency",0)
x.Parent=v
local y={bA(v,2),bA(v,2)}
local z=aO(v,"keyboard",nil,17,3)
if z then
z.Position=b(25,22)
f(z,{ImageColor3="TextMuted"})end
f(ao(v,{Text="Keybinds",TextSize=14,Position=b(z and 42 or m.Pad,12),Size=d(1,-110,0,20),ZIndex=3}),{TextColor3="TextPrimary"})
local A=f(ao(v,{FontFace=at,TextSize=12,Text="",TextXAlignment=am.Right,AnchorPoint=ab(1,0),Position=d(1,-m.Pad,0,12),Size=b(60,20),ZIndex=3}),{TextColor3="TextMuted"})
a("Frame",{Name="Rows",BackgroundTransparency=1,Position=b(m.Pad,m.Head),Size=d(1,-m.Pad*2,1,-m.Head),ZIndex=3},v)
local B,C=Vector2.zero,ab(m.Width,m.Head)
local D={x=0,y=0,vx=0,vy=0,toX=0,toY=0,Whole=true,join=m.Join,side=aN}
local E
local function F()
B=t.AbsoluteSize
local G=D.side
D.toX,D.toY=ae(D.toX,0,ad(0,B.X-C.X)),ae(D.toY,0,ad(0,B.Y-C.Y))
local H=m.Join+4
if G==aN or G==aY then
D.toX=G==aN and 0 or B.X-C.X
D.toY=ae(D.toY,H,ad(H,B.Y-C.Y-H))elseif G then
D.toY=G==a6 and 0 or B.Y-C.Y
D.toX=ae(D.toX,H,ad(H,B.X-C.X-H))end end
function D:Step(G)
local H=ah(self.toX-self.x)+ah(self.toY-self.y)>.3 or ah(self.vx)+ah(self.vy)>6
local I=self.held and au.Quick or au.Glide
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
E=b(G,H)
u(v,"Position",E)
local J=m.Radius+1
local K=I==aN and G+J or 0
local L=I==a6 and H+J or 0
local M=I==aY and B.X-G-C.X+J or 0
local N=I==bn and B.Y-H-C.Y+J or 0
u(w,"Position",b(-K,-L))
u(w,"Size",d(1,K+M,1,L+N))
u(x,"Position",d(.5,(M-K)/2,.5,(N-L)/2))
u(x,"Size",d(1,K+M+42,1,L+N+42))
local O=af(self.join+.5)
if I then
for P,Q in ipairs(y)do
Q.Place(u,I,P==2,O,I==aN and-G or 0,I==a6 and-H or 0,I==aY and B.X-G or C.X,I==bn and B.Y-H or C.Y,C.Y)end else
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
u(v,"Size",b(H,I))
if D.side==aY then
D.toX-=H-J.X elseif D.side==bn then
D.toY-=I-J.Y end
G()end}
local function H(I,J,K)
local L={J,B.X-I-C.X,B.Y-J-C.Y,I}
local M=aN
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
u=aD()
G()end)
t:GetPropertyChangedSignal"AbsoluteSize":Connect(function()
if not v.Visible then
return end
local I=B
if D.side==aN or D.side==aY then
D.toY*=t.AbsoluteSize.Y/ad(1,I.Y)end
G()end)
w.InputBegan:Connect(function(I)
if not aJ(I)then
return end
local J,K,L=I.Position,D.x,D.y
local M=false
D.toX,D.toY,D.vx,D.vy=K,L,0,0
aM(I,function(N)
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
D.vx,D.vy=O~=aN and O~=aY and N.X or 0,O~=a6 and O~=bn and N.Y or 0
local P=1/math.sqrt(au.Glide)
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
bI.KeyPicker=function(t,u,v,w,x)
x=x or{}
local y,z=t.W,t.Host
local A=x.Default
if typeof(A)=="EnumItem"then
A=A.Name end
local B=t:Control{Type="KeyPicker",Value=A or"None",Mode=x.Mode or"Toggle",Modes=x.Modes or{"Always","Toggle","Hold"},Text=x.Text or(v and v.Text)or tostring(w),NoUI=x.NoUI==true,SyncToggleState=x.SyncToggleState==true,Callback=x.Callback,ChangedCallback=x.ChangedCallback,Toggled=false,Changed=nil,Clicked=nil}
local C,D
local E,F
local G,H=false,false
local I=aD()
local function J()
if not C then
return end
local K=G and"..."or bQ(B.Value)
local L=not G and B.Value~="None"and B.Mode~="Toggle"and" "..tostring(B.Mode):lower()or""
I(C,"Text",(K:gsub("[<>&]",{["<"]="&lt;",[">"]="&gt;",["&"]="&amp;"}))..(L~=""and'<font transparency="0.4">'..L.."</font>"or""))
I(C,"Size",b(ad(32,aE(K..L,11,Enum.Font.GothamBold)+16),24))
D.Color,D.Transparency=G and e.Accent or e.Rim,G and.05 or.55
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
local T=a("Frame",{Name="KeyCard",Size=b(R,0),ClipsDescendants=true})
bm(T,12,30)
local function U(V,W,X,Y)
return f(ao(T,{FontFace=at,TextSize=W,TextXAlignment=Y or am.Center,Position=b(14,V),Size=d(1,-28,0,16),ZIndex=3}),{TextColor3=X})end
local function V(W,X,Y,Z,_)
local aC=f(a(X,{Name=W,BorderSizePixel=0,Position=b(12,Y),Size=d(1,-24,0,Z),ZIndex=2},T),{BackgroundColor3="Field",BackgroundTransparency=ca})
al(aC,_)
return aC end
U(13,13,"TextPrimary",am.Left).Text=B.Text
local W=V("Well","TextButton",40,56,10)
W.Text,W.AutoButtonColor="",false
local X=a("UIStroke",{ApplyStrokeMode=Enum.ApplyStrokeMode.Border},W)
local Y=c.Grain(W,3,198,45,328,c.ENDS,{ImageColor3="Accent"})
if Y then
Y.AnchorPoint,Y.Position=ab(.5,.5),ag(.5,.5)end
local Z=f(ao(W,{Name="Key",TextSize=16,TextXAlignment=am.Center,AnchorPoint=ab(.5,.5),Position=ag(.5,.5),BorderSizePixel=0,ZIndex=4}),{BackgroundColor3="Accent"})
al(Z,9)
W.MouseButton1Click:Connect(function()
L(not G)end)
local _=U(102,11,"TextMuted")
local aC,aR=nil,{}
if Q then
local a1=V("Modes","Frame",130,32,9)
aC=f(a("Frame",{Name="Lens",BorderSizePixel=0,BackgroundTransparency=.72,Size=d(1/#P,-6,1,-6),ZIndex=3},a1),{BackgroundColor3="Accent"})
al(aC,7)
for a9,bh in ipairs(P)do
local br=f(a("TextButton",{Text=tostring(bh),AutoButtonColor=false,BackgroundTransparency=1,TextSize=12,TextTruncate=Enum.TextTruncate.AtEnd,Position=ag((a9-1)/#P,0),Size=ag(1/#P,1),ZIndex=4},a1),a5.Bold)
aU(br)
aR[bh]=br
br.MouseButton1Click:Connect(function()
B.Mode,B.Toggled=bh,false
J()
g:UpdateKeybindFrame()end)end end
local a1=U(Q and 172 or 130,11,"TextMuted")
E=T
function F()
local a9=G and"Press a key"or bQ(B.Value)
I(Z,"Text",a9)
Z.TextColor3=G and e.TextPrimary or aF()
Z.BackgroundTransparency=G and 1 or 0
I(Z,"Size",b(ae(aE(a9,16,Enum.Font.GothamBold)+22,38,R-40),36))
X.Color,X.Transparency=G and e.Accent or bz(),G and.1 or.78
if Y then
Y.ImageTransparency=G and c.Faint(.1)or.75 end
_.Text=if not G then(g.IsMobile and"Tap"or"Click").." the key to change it"elseif g.IsMobile then"Needs a keyboard"else"Esc cancels, Backspace clears it"
local bh=table.find(P,B.Mode)
if aC then
local br=d(((bh or 1)-1)/#P,3,0,3)
if aC.Visible and aC.Parent.AbsoluteSize.Y>0 and bh then
ac(aC,h.Move,{Position=br})else
aC.Position=br end
aC.Visible=bh~=nil end
for br,b0 in pairs(aR)do
b0.TextColor3=br==B.Mode and e.TextPrimary or e.TextMuted end
a1.Text=M[B.Mode]or aC and""or tostring(B.Mode)end
L(O)
y:PlacePopup(T,C,8,S,true)
local a9=h.Pour(y,T,C,R,S)
y:OpenPopup(a9.Shell,function()
E=nil
L(false)
a9.Close()end)end
local function O(P)
C=f(a("TextButton",{Name="Keycap",Text="",RichText=true,AutoButtonColor=false,BackgroundTransparency=.84,BorderSizePixel=0,TextSize=11,Visible=not(g.IsMobile and v and v.Type=="Toggle"),LayoutOrder=500,ZIndex=4},P),{BackgroundColor3="LensTint",TextColor3="TextPrimary",FontFace=a5.Bold.FontFace})
aU(C)
al(C,7)
D=f(a("UIStroke",{ApplyStrokeMode=Enum.ApplyStrokeMode.Border,Transparency=.55},C),{Color="Rim"})
an.Bind(C,J)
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
g:SafeCallback(B.Callback,Q)
g:SafeCallback(B.Clicked,Q)
g:UpdateKeybindFrame()end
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
g:SafeCallback(B.ChangedCallback,B.Value)
g:SafeCallback(B.Changed,B.Value)
if g._changed then
g._changed()end
g:UpdateKeybindFrame()end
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
g:GiveSignal(aG.InputBegan:Connect(function(Q)
local R=l(Q)
if not R then
return end
for S,T in ipairs(table.clone(i))do
if T.Value==R or T._listening()then
task.spawn(T._began,R,Q)end end end))
g:GiveSignal(aG.InputEnded:Connect(function(Q)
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
g:UpdateKeybindFrame()
if w then
g.Options[w]=B end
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
local o=cc(n,14,4,6)
o.Size,o.Position=b(8,14),ag(0,.5)
return o end
local function n(o,p,q,r,s)
local t=a("UIScale",{Scale=1},p)
bS(o,function(u,v)
ac(t,h.Enter,{Scale=1.2})
return q()end,r,function()
ac(t,h.Leave,{Scale=1})end,s)end
bI.ColorPicker=function(o,p,q,r,s)
s=s or{}
local t=o.W
local u=o:Control{Type="ColorPicker",Value=s.Default or aq(1,1,1),Transparency=s.Transparency,Title=s.Title or(q and q.Text)or tostring(r),Callback=s.Callback,Changed=nil}
local v,w,x=u.Value:ToHSV()
local y,z,A
o:Mount(function()
y=a("TextButton",{Name="ColorOrb",Text="",AutoButtonColor=false,BackgroundTransparency=1,Size=b(22,22),LayoutOrder=600,ZIndex=4},p())
z=a("Frame",{AnchorPoint=ab(.5,.5),Position=ag(.5,.5),Size=b(18,18),BackgroundColor3=u.Value,BorderSizePixel=0,ZIndex=4},y)
al(z,6)
f(a("UIStroke",{Thickness=1.5,Transparency=.35},z),{Color="Rim"})
a("UIGradient",{Rotation=90,Color=ColorSequence.new(aq(1,1,1),Color3.fromRGB(214,214,222))},z)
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
g:SafeCallback(u.Callback,u.Value)
g:SafeCallback(u.Changed,u.Value)
if g._changed then
g._changed()end end
function A()
o.Host:Build()
local E=u.Transparency~=nil
local F=12+18+8+k+12+l+(E and l+8 or 0)+12+30+12
local G=a("Frame",{Name="ColorPanel",Size=b(i,0),ClipsDescendants=true},nil)
bm(G,12,30)
t:PlacePopup(G,y,8,F)
f(ao(G,{Text=u.Title,TextSize=12,Position=b(12,12),Size=d(1,-42,0,18),ZIndex=2}),{TextColor3="TextPrimary"})
c4(G,t)
local H=38
local I=a("Frame",{Position=b(12,H),Size=b(j,k),BorderSizePixel=0,ZIndex=2},G)
al(I,8)
local J=a("Frame",{Size=ag(1,1),BackgroundColor3=aq(1,1,1),BorderSizePixel=0,ZIndex=3},I)
al(J,8)
a("UIGradient",{Transparency=NumberSequence.new(0,1)},J)
local K=a("Frame",{Size=ag(1,1),BackgroundColor3=aq(0,0,0),BorderSizePixel=0,ZIndex=4},I)
al(K,8)
a("UIGradient",{Rotation=90,Transparency=NumberSequence.new(1,0)},K)
c.Cells(I,16,11,5,8)
local L=a("Frame",{AnchorPoint=ab(.5,.5),Size=b(20,20),BorderSizePixel=0,ZIndex=6},I)
al(L,7)
a("UIStroke",{Color=aq(1,1,1),Thickness=3},L)
H+=k+12
local M=a("Frame",{Position=b(12,H),Size=b(j,l),BackgroundColor3=aq(1,1,1),BorderSizePixel=0,ZIndex=2},G)
al(M,7)
a("UIGradient",{Color=co()},M)
c.Cells(M,26,2,3,7)
local N=m(M)
H+=l+8
local O,P
if E then
local Q=a("Frame",{Position=b(12,H),Size=b(j,l),ZIndex=2},G)
a7(Q,7)
local R=a("Frame",{Size=ag(1,1),BackgroundColor3=aq(1,1,1),BorderSizePixel=0,ZIndex=3},Q)
al(R,7)
P=a("UIGradient",{Color=ColorSequence.new(u.Value),Transparency=NumberSequence.new(0,1)},R)
c.Cells(R,26,2,4,7)
O=m(Q)
n(Q,O,function()
return u.Transparency end,function(S)
u.Transparency=S
D()end,7)
H+=l+8 end
H+=4
local Q=a("Frame",{Position=b(12,H+2),Size=b(26,26),BackgroundColor3=u.Value,BorderSizePixel=0,ZIndex=2},G)
al(Q,8)
f(a("UIStroke",{Transparency=.4},Q),{Color="Rim"})
local R=a("Frame",{Position=b(46,H),Size=b(j-34,30),ZIndex=2},G)
a7(R,8)
local S=f(a("TextBox",{BackgroundTransparency=1,Position=b(10,0),Size=d(1,-20,1,0),FontFace=bK,TextSize=13,TextXAlignment=am.Left,ClearTextOnFocus=false,ZIndex=3},R),{TextColor3="TextPrimary"})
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
g.Options[r]=u end
return u end end
local aR,br,a9,a1
do
local i=aP*a_+26
local j=4
local k=1.2
local l={success={"check","Accent"},warning={"triangle-alert","Warning"},error={"circle-x","Danger"},info={"info","Accent"}}
a9,a1={},{}
local function m()
if aR and aR.Parent then
return aR end
local n=g.ScreenGui
if not n then
if br and br.Parent then
n=br else
n=a("ScreenGui",{Name="FishyUINotifications",ResetOnSpawn=false,IgnoreGuiInset=true,DisplayOrder=1001},nil)
bT(n)
br=n end end
aR=a("Frame",{Name="Notifications",BackgroundTransparency=1,ZIndex=300},n)
a("UIListLayout",{Padding=ap(0,8),SortOrder=Enum.SortOrder.LayoutOrder},aR)
return aR end
local function n()
local o=g.IsMobile and g.Window and g.Window._W
if not(o and o.Shape=="side"and o.Holder.Visible and not o.Customizing)then
return nil end
local p,q=o.Holder.AbsolutePosition.X+o.Holder.AbsoluteSize.X,o.Holder.AbsolutePosition.Y-g.ScreenGui.AbsolutePosition.Y
return p>i+120 and p<g.ScreenGui.AbsolutePosition.X+aX().X+40 and q<aX().Y/2 and o or nil end
local function o()
local p=g.IsMobile and g.Window and g.Window._W
if p and p.Shape=="side"and p.Holder.Visible and not p.Customizing then
return 1 end
return p and p.Shape=="up"and p.Holder.Visible and 2 or j end
local function p(q)
local r=n()
if r then
local s=r.Holder.AbsolutePosition-g.ScreenGui.AbsolutePosition
q.AnchorPoint,q.Size=ab(1,0),d(0,i,1,-8)
q.Position=b(s.X+r.Holder.AbsoluteSize.X-aa.HeaderReserve*r.Scale.Scale-4,s.Y+5)
q.UIListLayout.VerticalAlignment=Enum.VerticalAlignment.Top
return.5,true end
local s=if g.NotifySide=="Left"then 0 else 1
local t=not g.IsMobile
if not t then
s=.5 end
local u=g.Window and g.Window._W
local v=if t and u and u.PillBeside(s==0 and aN or aY,330)then 60 else 16
q.AnchorPoint=ab(s,t and 1 or 0)
q.Size=d(0,i,1,t and-32 or-(bs:GetGuiInset().Y+20))
q.Position=d(s,v*(1-2*s),t and 1 or 0,t and-16 or bs:GetGuiInset().Y+4)
q.UIListLayout.VerticalAlignment=t and Enum.VerticalAlignment.Bottom or Enum.VerticalAlignment.Top
return s end
local function q()
local r=a9[1]
for s,t in ipairs(a9)do
if t._lifetime<=60 then
r=t
break end end
if r and r._hurry then
r._hurry()end end
local r=0
local function s(t,u,v,w)
local x=m()
local y,z=p(x)
local A=y==.5 and b(0,-160)or b((y*2-1)*(i+40),0)
local B=l[tostring(u.Type):lower()]
local C=if B and B[2]~="Accent"then e[B[2]]else be()
r+=1
local D=a("Frame",{Name="Toast",BackgroundTransparency=1,Size=d(1,0,0,0),LayoutOrder=r},x)
local E=a("TextButton",{Text="",AutoButtonColor=false,Size=d(1,0,0,0),AutomaticSize=Enum.AutomaticSize.Y,Position=A,BackgroundColor3=aq(1,1,1),BorderSizePixel=0,ZIndex=2},D)
al(E,14)
a("UIGradient",{Rotation=90,Color=bW()},E)
a("UIStroke",{ApplyStrokeMode=Enum.ApplyStrokeMode.Border,Color=e.Rim,Transparency=by()},E)
bU(E,14,.8,3)
local F=aO(E,u.Icon,nil,19,5)or aO(E,B and B[1],not B and tostring((u.Title or"")~=""and u.Title or u.Description)or nil,19,5)or aO(E,"bell",nil,19,5)
if F then
local G=a("Frame",{Name="Plate",Position=b(z and 8 or 13,z and 6 or 13),Size=b(z and 28 or 36,z and 28 or 36),BackgroundColor3=C,BackgroundTransparency=.82,BorderSizePixel=0,ZIndex=4},E)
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
I=I or ao(G,{TextSize=z and 13 or 14,TextColor3=e.TextPrimary,LayoutOrder=1,ZIndex=3})
I.Text,I.Size=tostring(u.Title),d(1,0,0,if M then(z and 16 or 18)elseif z then 32 else 36)end
if M then
J=J or ao(G,{FontFace=at,TextSize=z and 12 or 13,RichText=true,TextColor3=e.TextSecondary,TextWrapped=true,TextTruncate=Enum.TextTruncate.None,TextYAlignment=Enum.TextYAlignment.Top,Size=d(1,0,0,0),AutomaticSize=Enum.AutomaticSize.Y,LayoutOrder=2,ZIndex=3})
J.Text=tostring(u.Description)end
if I then
I.Visible=L end
if J then
J.Visible=M end end
K()
local L,M=cN(E,C,4)
L.AnchorPoint,L.Position=ab(0,1),d(0,13,1,z and-4 or-9)
local N=false
local O,P=os.clock(),false
local Q,R,S=aP,ae(v/aP,0,86400),nil
aj(a9,w)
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
M(af(aP*W+.5))
if W==1 and not w._done then
w._done=true
S=as(ai(v,4),function()
w:Destroy()end)end end end
function w:Destroy()
if N then
return end
N=true
local W=table.find(a9,w)
if W then
table.remove(a9,W)end
if S then
pcall(task.cancel,S)end
ac(E,h.Leave,{Position=A})
as(h.Exit.Time,function()
ac(D,h.Move,{Size=d(1,0,0,0)})
local X=table.remove(a1,1)
if X then
X()end
if#a1>0 then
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
if#a1>0 then
q()end end)
E.InputBegan:Connect(function(W)
if not aJ(W)or N then
return end
local X,Y=W.Position,ab(math.sign(A.X.Offset),math.sign(A.Y.Offset))
local Z,_=0,false
aM(W,function(aC)
if N then
return end
local bh=aC-X
_=_ or ab(bh.X,bh.Y).Magnitude>aa.TapSlop
if not _ then
return end
Z=bh.X*Y.X+bh.Y*Y.Y
if Z<0 then
Z=Z/(1-Z/24)end
if U then
U:Cancel()end
E.Position=b(af(Z*Y.X+.5),af(Z*Y.Y+.5))end,function(aC,bh)
if N or bh and not _ then
return end
if not _ or not bh and(Z>90 or Z>8 and aC:Dot(Y)>500)then
return w:Destroy()end
U=ac(E,h.Move,{Position=d()})end)end)end
function g:Notify(t,u)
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
if#a9<o()and#a1==0 then
s(self,t,v,w)
return w end
local function y()
s(self,t,v,w)end
aj(a1,y)
function w:Destroy()
local z=table.find(a1,y)
if z then
table.remove(a1,z)end end
q()
return w end
function g:SetNotifySide(t)
self.NotifySide=t
if aR and aR.Parent then
p(aR)end end end
do
local function i(j,k,l,m,n)
l.Connections,l.Destroyed,l.Visible={},false,l.Visible~=false
local o=j:NextOrder()
local p,q
j:Control(l)
j:Mount(function()
if l.Destroyed then
return end
p=a("Frame",{Name=l.Type,BackgroundTransparency=1,Size=d(1,0,0,l.Height),LayoutOrder=o,Visible=l.Visible})
q=m(p)
p.Parent,l.Holder=j.Frame,p end)
function l:SetHeight(r)
l.Height=r
if p then
p.Size=d(1,0,0,r)end end
function l:SetVisible(r)
l.Visible=r
if q then
q()end
if p then
p.Visible=r end end
function l:Destroy()
if l.Destroyed then
return end
l.Destroyed=true
if q then
q()end
if n then
l[n]:Destroy()end
if p then
p:Destroy()end
if g.Options[k]==l then
g.Options[k]=nil end end
if k then
g.Options[k]=l end
return l end
local function j(k,l)
local m=a("Frame",{Name="Field",Size=ag(1,1),ZIndex=2},k)
a7(m,9)
return a(l,{BackgroundTransparency=1,Position=b(6,6),Size=d(1,-12,1,-12),ZIndex=3},m),m end
function c.Setters(k,l,m)
for n,o in ipairs(l)do
k["Set"..o]=function(p,q)
k[o]=q
m(o)end end end
local k=aq(1,1,1)
function az:AddImage(l,m)
local n=aW({Type="Image",Color=k,ScaleType=Enum.ScaleType.Fit,Transparency=0,BackgroundTransparency=0,Height=200},m)
local o,p,q
local function r()
if not o then
return end
o.Image,o.ScaleType,o.ImageTransparency=p or"",n.ScaleType,n.Transparency
o.ImageRectOffset,o.ImageRectSize=n.RectOffset,n.RectSize
f(o,{ImageColor3=function()
return q and n.Color==k and e.TextPrimary or n.Color end})end
local function s(t,u,v)
p,q=c.Picture(t)
n.RectOffset=u or q or Vector2.zero
n.RectSize=v or q and ab(aA,aA)or Vector2.zero end
s(n.Image,n.RectOffset,n.RectSize)
function n:SetImage(t)
s(t)
n.Image=p or t
r()end
c.Setters(n,{"Color","RectOffset","RectSize","ScaleType","Transparency"},r)
return i(self,l,n,function(t)
local u
o,u=j(t,"ImageLabel")
local v=g.Registry[u].BackgroundTransparency
f(u,{BackgroundTransparency=function()
return 1-(1-v())*(1-n.BackgroundTransparency)end})
n.ImageLabel=o
r()end)end
local l={"Video","Looped","Volume","Playing"}
function az:AddVideo(m,n)
local o=aW({Type="Video",Video="",Looped=false,Volume=1,Playing=false,Height=200},n)
local p
local function q(r)
if p then
p[r]=r=="Video"and bP(o.Video)or o[r]end end
c.Setters(o,l,q)
function o:Play()
o:SetPlaying(true)end
function o:Pause()
o:SetPlaying(false)end
return i(self,m,o,function(r)
p=j(r,"VideoFrame")
o.VideoFrame=p
for s,t in ipairs(l)do
q(t)end end)end
function az:AddUIPassthrough(m,n)
local o,p=aW({Type="UIPassthrough",Height=24},n),nil
o.Instance.Parent=nil
function o:SetInstance(q)
o.Instance.Parent=nil
o.Instance,q.Parent=q,p end
return i(self,m,o,function(q)
p,o.Instance.Parent=q,q end,"Instance")end
local function m(n)
local o=n.Archivable
n.Archivable=true
local p=n:Clone()
n.Archivable=o
return p end
function az:AddViewport(n,o)
local p=aW({Type="Viewport",Interactive=false,AutoFocus=true,Clone=true,Height=200},o)
local q,r
if p.Clone then
p.Object=m(p.Object)end
p.Object.Parent=nil
p.Camera=p.Camera or Instance.new"Camera"
local function s()
return p.Object:GetPivot().Position end
local function t(u)
if u then
p.Camera.CFrame=u end
return p.Camera.CFrame end
local function u(v,w)
local x=CFrame.new(s())
local y=x*CFrame.fromAxisAngle(Vector3.new(0,1,0),v)*x:Inverse()*t()
local z=x*CFrame.fromAxisAngle(y.RightVector,w)*x:Inverse()*y
t(if z.UpVector.Y>.1 then z else y)end
local function v(w)
r=r or q:FindFirstAncestorWhichIsA"ScrollingFrame"
if r and r.ScrollingEnabled==w then
r.ScrollingEnabled=not w end end
function p:Focus()
local w,x=p.Object,s()
local y=if w:IsA"Model"then w:GetExtentsSize()else w.Size
local z=ad(y.X,y.Y,y.Z)
t(CFrame.lookAt(x+Vector3.new(0,z/2,z*2),x))end
function p:SetObject(w,x)
if x then
w=m(w)end
if w~=p.Object then
p.Object:Destroy()end
p.Object,w.Parent=w,q end
function p:SetCamera(w)
p.Camera=w
if q then
q.CurrentCamera=w end end
function p:SetCameraCFrame(w)
t(w)end
function p:GetCameraCFrame()
return t()end
function p:Rotate(w,x)
u(math.rad(w or 0),math.rad(x or 0))end
function p:Zoom(w)
t(t()+t().LookVector*w)end
function p:LookAt(w)
t(CFrame.lookAt(t().Position,w or s()))end
function p:GetDistance()
return(t().Position-s()).Magnitude end
function p:SetDistance(w)
local x=s()
local y=t().Position-x
t(CFrame.lookAt(x+(y.Magnitude>0 and y.Unit or-t().LookVector)*w,x))end
function p:SetFieldOfView(w)
p.Camera.FieldOfView=ae(w,1,120)end
function p:SetInteractive(w)
p.Interactive=w
if not q then
return end
q.Active=w
v(false)end
if p.AutoFocus then
p:Focus()end
return i(self,n,p,function(w)
q=j(w,"ViewportFrame")
q.CurrentCamera,q.Active,p.ViewportFrame,p.Object.Parent=p.Camera,p.Interactive,q,q
local x
q.MouseEnter:Connect(function()
if p.Interactive and aG:GetLastInputType()~=Enum.UserInputType.Touch then
v(true)end end)
q.MouseLeave:Connect(function()
v(false)end)
q.InputBegan:Connect(function(y)
if not p.Interactive or not aJ(y)and y.UserInputType~=Enum.UserInputType.MouseButton2 then
return end
local z,A=y.Position,y.UserInputType==Enum.UserInputType.Touch
if A then
v(true)end
aM(y,function(B)
if not x then
u((z.X-B.X)*.01,(z.Y-B.Y)*.01)end
z=B end,function()
if A then
v(false)end end)end)
q.InputChanged:Connect(function(y)
if p.Interactive and y.UserInputType==Enum.UserInputType.MouseWheel then
p:Zoom(y.Position.Z*p:GetDistance()*.12)end end)
q.TouchPinch:Connect(function(y,z,A,B)
local C=p:GetDistance()
x=p.Interactive and B==Enum.UserInputState.Change and(x or C)
if x then
p:Zoom(C-x/ad(z,.05))end end)
return function()
v(false)end end,"Object")end end
local b0,cp,aC=420,16,14
local bh=24
local cQ,cq
do
local i,j=aq(1,1,1),aq()
local k,l,m=.88,.85,(bh-1)/bh
local function n(o,p)
if o>=m then
return aq(1-p,1-p,1-p)end
local q=ae(o/m,0,.9999)
if p<.5 then
return Color3.fromHSV(q,1-k*(1-2*p),1)end
return Color3.fromHSV(q,1,1-l*(2*p-1))end
local function o(p)
local q,r,s=p:ToHSV()
if r<.06 then
return m+.5/bh,1-s end
local t=if s>.97 then(1-(1-r)/k)/2 else.5+(1-s)/l/2
return q*m,ae(t,0,1)end
function cq(p,q,r,s,t,u,v,w,x)
local y=s/bh
local z=a("Frame",{Name="ColorField",Position=b(q,r),Size=b(s,af(y*t+.5)),BackgroundColor3=i,BorderSizePixel=0,ZIndex=u},p)
a("UIGradient",{Color=co()},z)
local function A(B,C,D,E,F,G,H)
local I=a("Frame",{Name=B,BackgroundColor3=C,Position=D,Size=E,BorderSizePixel=0,ZIndex=F},z)
a("UIGradient",{Rotation=90,Transparency=G,Color=H},I)
return I end
A("Tint",i,d(),ag(1,.5),u+1,NumberSequence.new(1-k,1),b6)
A("Shade",j,ag(0,.5),ag(1,.5),u+1,NumberSequence.new(1,1-l),b6)
A("Greys",i,ag(m,0),ag(1-m,1),u+2,NumberSequence.new(0),ColorSequence.new(i,j))
c.Cells(z,bh,t,u+3)
z.Active=true
bS(z,function(B,C)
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
local y=b2().Keypoints
return x(y[1].Value,y[#y].Value)elseif v=="Popups"then
return x(e.PaneTop,e.PaneBottom)elseif v=="Accent"or v=="Toggles"or v=="Sliders"then
local y=a4().Keypoints
return x(y[1].Value,y[#y].Value)end
return w(e[({Sidebar="Deep",Cards="Deep",Buttons="LensTint",Fields="Field",Tabs="LensTint",Titles="TextPrimary",Text="TextSecondary",Small="TextMuted",Icons="Glyph",Knobs="Knob",Borders="Rim",Edge="EdgeMid",Shadow="Shadow"})[v]])end
local v={[0]="Right",[45]="Down right",[90]="Down",[135]="Down left",[180]="Left",[225]="Up left",[270]="Up",[315]="Up right"}
local w={{Name="Paint",Icon="palette"},{Name="Glass",Icon="sparkles"},{Name="Shape",Icon="hexagon"},{Name="Fonts"},{Name="Looks",Icon="user"}}
local function x()
local y,z=e.PaneMid:Lerp(e.Deep,e.CardFill),e.Accent
for A=1,20 do
if c.Contrast(z,y)>=4 then
break end
z=z:Lerp(e.TextPrimary,.12)end
return z end
function c.Hairline(y)
return f(a("UIStroke",{Transparency=.72,ApplyStrokeMode=Enum.ApplyStrokeMode.Border},y),{Color="Glyph"})end
function c.RingColor(y)
return c.Luminance(y)>.8 and Color3.fromRGB(52,52,60)or i end
local function y(z,A,B,C,D)
local E=bp(A,"")
if not E then
return nil end
return f(a("ImageLabel",{Name="Glyph",AnchorPoint=ab(.5,.5),BackgroundTransparency=1,Image=aZ(),ImageRectOffset=E,ImageRectSize=ab(aA,aA),Size=b(B,B),ZIndex=C},z),{ImageColor3=D})end
function cQ(z)
local A,B,C,D=z.ScreenGui,z.Holder,z.Scale,z.Window
local E,F=1,"Window"
function z.OpenCustomize(G,H)
if z.Customizing then
if G then
z.Customizing.Show(G,H)end
return end
if not B.Visible or g.Unloaded then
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
local X,Y=c.Resolve(c.Current)
c.Painted=Y
for Z,_ in pairs(X)do
e[Z]=_ end
bk(true,false,W)
if L then
L()end end
local W
local function X()
if N then
return end
N=ba.Heartbeat:Connect(function()
N:Disconnect()
N=nil
if R then
return end
W=W or cB(D)
V(W())end)end
local function Y(Z)
if Z and Z==P and O then
return end
P=Z
aj(J,c.Copy(c.Current))
if#J>40 then
table.remove(J,1)end end
local function Z()
if N then
N:Disconnect()
N=nil end
if bX()then
an.Apply()end
W=nil
V()
local _=J[#J]
if _ and c.Encode(_)==c.Encode(c.Current)then
table.remove(J)
P=nil
return end
c.Current.mine,c.Current.name=true,nil
g.Theme=c.DEFAULT_NAME
b7()
g:UpdateKeybindFrame()
O={}
local cr=O
as(.5,function()
if O~=cr then
return end
O=nil
c.Save()end)end
local function _(cr)
P=nil
g:_showLook(cr,.3)
if L then
L(true)end
c.Save()end
local cr=a("Frame",{Name="Customize",AnchorPoint=ab(.5,.5),BackgroundTransparency=1,ZIndex=1},A)
local cR=a("UIScale",{Scale=1},cr)
bl(cr,22,"ShadowTransparency",0)
local cS=a("Frame",{Name="Body",Size=ag(1,1),Active=true,ClipsDescendants=true,ZIndex=1},cr)
local cT=b9(cS,g.CornerRadius,50,true)
local cU=a("Frame",{Name="Sheen",Size=d(1,0,.55,0),BackgroundColor3=i,BorderSizePixel=0,ZIndex=2},cS)
local cV=al(cU,g.CornerRadius)
f(a("UIGradient",{Rotation=90},cU),{Transparency=cu})
local c9=setmetatable({Scale=cR,Holder=cr,PinControl=false},{__index=z})
function c9:ShowTooltip()end
function c9:HideTooltip()end
local function da(db,dc,dd,de,df,dg,dh,di)
di=di or{}
return f(ao(db,{Text=dc,TextSize=dd,FontFace=di.Bold and a2 or at,TextXAlignment=di.Align or am.Left,Position=b(de,df),Size=b(dg,di.Height or 18),ZIndex=di.Z or 8},true),{TextColor3=dh})end
local function db(dc,dd,de,df,dg,dh,di,dj,dk)
dk=dk or{}
local dl=dk.Medium and"Medium"or"Bold"
local dm=f(a("TextButton",{Name="Link",Text=dd,TextSize=de,AutoButtonColor=false,BackgroundTransparency=1,TextXAlignment=dk.Align or am.Left,TextTransparency=.08,Position=b(df,dg),Size=b(dh,dk.Height or 28),ZIndex=9},dc),{TextColor3=di,FontFace=function()
return aw[dl]end})
dm.MouseEnter:Connect(function()
ac(dm,h.Hover,{TextTransparency=0})end)
dm.MouseLeave:Connect(function()
ac(dm,h.Leave,{TextTransparency=.08})end)
dm.MouseButton1Click:Connect(function()
ar"Press"
dj()end)
return dm end
local function dc(dd,de,df,dg,dh,di,dj)
local dk=f(a("TextButton",{Name=de,Text="",AutoButtonColor=false,BorderSizePixel=0,Position=b(df,dg),Size=b(dh,di),ZIndex=8},dd),{BackgroundColor3=function()
return c.Button.Color{}end,BackgroundTransparency=function()
return c.Button.Clear{}end})
an.Corner(dk,10,"ButtonCorner",9)
f(a("UIGradient",{},dk),aV("Buttons",90))
local dl=f(an.Border(dk,c.Button.Rim{}),{Color="Rim"})
dk.MouseEnter:Connect(function()
ac(dk,h.Hover,{BackgroundTransparency=c.Button.Clear{}-.08})
ac(dl,h.Hover,{Transparency=.5})
ar"Hover"end)
dk.MouseLeave:Connect(function()
ac(dk,h.Leave,{BackgroundTransparency=c.Button.Clear{}})
ac(dl,h.Leave,{Transparency=c.Button.Rim{}})end)
dk.MouseButton1Click:Connect(function()
ar"Press"
dj()end)
return dk end
local function dd(de,df,dg)
local dh=a("Frame",{Name="Card",Position=b(aC,df),Size=d(1,-aC*2,0,dg),ZIndex=3},de)
bB(dh,aa.CardRadius)
return dh end
local function de(df,dg,dh,di)
dh,di=dh or 14,di or 12
local dj=f(a("Frame",{Name="Mark",AnchorPoint=ab(0,.5),Position=b(dh,di+11),Size=b(4,13),BorderSizePixel=0,ZIndex=8},df),{BackgroundColor3="Accent"})
al(dj,2)
return da(df,dg,15,dh+12,di,150,"TextPrimary",{Bold=true,Height=22})end
local df=a("Frame",{Name="Head",BackgroundTransparency=1,Size=d(1,0,0,0),ZIndex=5},cS)
local dg=a("Frame",{Name="Foot",BackgroundTransparency=1,AnchorPoint=ab(0,1),Position=ag(0,1),Size=d(1,0,0,56),ZIndex=5},cS)
local dh
local di=a("TextButton",{Name="PaintCover",Text="",AutoButtonColor=false,BackgroundTransparency=1,Size=ag(1,1),Visible=false,ZIndex=4},z.Overlay)
local dj=a("Frame",{Name="PaintRing",BackgroundTransparency=1,Visible=false,ZIndex=6},z.Overlay)
local dk=al(dj,12)
local dl=f(a("UIStroke",{Thickness=2,Transparency=1},dj),{Color="TextPrimary"})
local dm,dn=false,0
local function dp()
dm=false
dn+=1
local dq=dn
ac(dl,h.Exit,{Transparency=1})
as(h.Exit.Time,function()
if dq==dn then
dj.Visible=false end end)end
local function dq(dr)
Q=dr
if not dr or M~=1 then
return dp()end
local ds=dr==B
local dt,du,dv=4,Vector2.zero,B.AbsoluteSize/C.Scale
if not ds then
local dw,dx,dy,dz=t(dr,z.Main)
if dy<=dw or dz<=dx then
return dp()end
dt=ai(dy-dw,dz-dx)>60*C.Scale and 2 or 5
du,dv=z:ToLocal(ab(dw,dx)),ab(dy-dw,dz-dx)/C.Scale end
local dw={Position=b(du.X-dt,du.Y-dt),Size=b(dv.X+dt*2,dv.Y+dt*2)}
local dx=dr:FindFirstChildOfClass"UICorner"
dk.CornerRadius=ap(0,(ds and g.CornerRadius or dx and dx.CornerRadius.Offset or 6)+dt)
if dm then
return ac(dj,h.Move,dw)end
dm=true
dn+=1
dj.Position,dj.Size,dj.Visible=dw.Position,dw.Size,true
ac(dl,h.Hover,{Transparency=0})end
local function dr(ds)
if ds=="Window"or ds=="Edge"or ds=="Shadow"or ds=="Borders"then
return B end
local dt,du
r(z.Main,function(dv,dw)
if dw~=ds or ai(dv.AbsoluteSize.X,dv.AbsoluteSize.Y)<3*C.Scale then
return end
local dx,dy,dz,dA=t(dv,z.Main)
local dB=ad(0,dz-dx)*ad(0,dA-dy)
if dB>0 and(not dt or dB>du)then
dt,du=dv,dB end end)
return dt end
local ds={}
local function dt(du,dv,dw,dx)
local dy
bS(du,function(dz,dA)
dy=K
dy.ScrollingEnabled=false
return dv(dz,dA)end,dw,function()
dy.ScrollingEnabled=true
dx()end)end
local function du(dv,dw,dx,dy,dz,dA,dB,dC)
local dD=a("Frame",{Name="Segments",Position=b(dw,dx),Size=b(dy,dz),ZIndex=4},dv)
a7(dD,8)
local dE=(dy-6)/#dA
local dF=a("Frame",{Name="Choice",BackgroundTransparency=1,Position=b(3,3),Size=b(dE,dz-6),ZIndex=5},dD)
bf(dF,6,5,false,true)
local dG,dH={},1
for dI,dJ in ipairs(dA)do
local dK=a("TextButton",{Name="Segment",Text="",AutoButtonColor=false,BackgroundTransparency=1,Position=b(3+(dI-1)*dE,0),Size=d(0,dE,1,0),ZIndex=8},dD)
dG[dI]=da(dK,dJ,12,0,0,dE,function()
return dH==dI and e.TextPrimary or e.TextMuted end,{Align=am.Center,Height=dz})
if dB then
f(dG[dI],{FontFace=function()
return dB(dI)end})end
dK.MouseButton1Click:Connect(function()
ar"Tab"
dC(dI)end)end
return dD,function(dI,dJ)
dF.Visible=dI~=nil
dH=dI
for dK,dL in ipairs(dG)do
dL.TextColor3=dH==dK and e.TextPrimary or e.TextMuted end
if not dI then
return end
local dK={Position=b(3+(dI-1)*dE,3)}
if dJ then
dF.Position=dK.Position else
ac(dF,h.Move,dK)end end end
ds[1]=function(dv,dw)
local dx=dh.width-aC*2
local dy=dx-28
local dz=dw<330
local dA=dz and 34 or 42
local dB=dA+(dz and 30 or 38)
local dC=dy/bh
local dD,dE,dF=dz and 38 or 46,dz and 8 or 12,dz and 28 or 36
local dG=dD+dE+dF+(dz and 30 or 36)
local dH=ae(af((dw-dB-8-dG)/dC),4,14)
local dI=dd(dv,0,af(dG+dH*dC+.5))
dI.Active=true
local dJ=de(dI,"")
local dK={}
local dL=1
local dM=c.PartNamed[F]
local dN=aD()
local function dO()
local dP=c.Current.paint[dM.Key]
return dP and dP.stops or u(dM.Key),dP end
local function dP()
local dQ,dR=dO()
if not dR then
dR={stops=dQ,angle=dM.Key=="Window"and 90 or(dM.Key=="Accent"or dM.Key=="Toggles"or dM.Key=="Sliders")and 0 or 90}
c.Current.paint[dM.Key]=dR end
return dR.stops,dR end
local function dQ(dR)
local dS=#dO()
if dR==(dS>1)then
return end
Y()
local dT,dU=dP()
if dR then
local dV=dU.stops[1].color
local dW,dX,dY=dV:ToHSV()
dU.stops=dK[dM.Key]or{{color=dV,position=0},{color=dX<.06 and dV:Lerp(dY>.5 and j or i,.4)or Color3.fromHSV((dW+.11)%1,dX,dY),position=1}}
dU.stops[1].color=dV else
dK[dM.Key]=dU.stops
dU.stops={{color=dU.stops[dL].color,position=0}}end
dL=1
Z()end
local dR,dS=du(dI,14+dy-142,9,142,28,{"Solid","Gradient"},nil,function(dR)
dQ(dR==2)end)
local dT
local dU,dV={},{}
local dW
local function dX(dY,dZ,d_)
local d0=dP()
d0[dL].color=dY
dW={dZ,d_}
X()end
dT=cq(dI,14,dD,dy,dH,4,function(dY,dZ,d_)
Y()
local d0=dT.AbsoluteSize
for d1,d2 in ipairs(dU)do
local d3,d4=(d2.Position.X.Scale-dZ)*d0.X,(d2.Position.Y.Scale-d_)*d0.Y
if d1~=dL and d3*d3+d4*d4<(13*cR.Scale)^2 then
dL=d1
L()
return end end
ar"Press"
dX(dY,dZ,d_)end,dX,function()
dW=nil
Z()end)
local dY=dD+af(dH*dC+.5)+dE
local dZ=a("Frame",{Name="Ramp",Position=b(14,dY+(dF-26)/2),Size=b(dy-dF-14,26),BackgroundColor3=i,BorderSizePixel=0,Active=true,ZIndex=4},dI)
al(dZ,9)
local d_=a("UIGradient",{},dZ)
c.Hairline(dZ)
local d0=a("TextButton",{Name="Direction",Text="",AutoButtonColor=false,Position=b(14+dy-dF,dY),Size=b(dF,dF),BackgroundColor3=i,BorderSizePixel=0,ZIndex=4},dI)
al(d0,11)
local d1=a("UIGradient",{},d0)
c.Hairline(d0)
local d2=a("Frame",{Name="Arrow",BackgroundTransparency=1,AnchorPoint=ab(.5,.5),Position=ag(.5,.5),Size=b(18,18),ZIndex=5},d0)
local d3={}
for d4,d5 in ipairs{{9,9,16,0},{13.6,6.2,8,45},{13.6,11.8,8,-45}}do
d3[d4]=a("Frame",{AnchorPoint=ab(.5,.5),Position=d(d5[1]/18,0,d5[2]/18,0),Size=b(d5[3],2),Rotation=d5[4],BorderSizePixel=0,ZIndex=6},d2)end
d0.MouseButton1Click:Connect(function()
Y()
local d4,d5=dP()
d5.angle=(af(d5.angle/45+.5)*45+45)%360
ar"Tick"
Z()end)
bS(dZ,function(d4)
local d5=dO()
if#d5<2 then
return false end
local d6,d7=1,math.huge
for d8,d9 in ipairs(d5)do
if ah(d9.position-d4)<d7 then
d6,d7=d8,ah(d9.position-d4)end end
Y()
dL=d6
L()
return d7*dZ.AbsoluteSize.X<14 and d5[d6].position or nil end,function(d4)
local d5=dP()
local d6=d5[dL]
if ah(d6.position-d4)<.002 then
return end
d6.position=ae(d4,0,1)
table.sort(d5,function(d7,d8)
return d7.position<d8.position end)
dL=table.find(d5,d6)
X()end,Z)
local d4,d5,d6,d7,d8,d9
local ea=dY+dF+(dz and 1 or 4)
d4=f(a("TextBox",{Name="Hex",BackgroundTransparency=1,ClearTextOnFocus=false,Text="",TextSize=13,TextXAlignment=am.Left,Position=b(14,ea),Size=b(74,26),ZIndex=9},dI),{TextColor3="TextPrimary",FontFace=function()
return aw.Bold end})
d4.FocusLost:Connect(function()
if R or not d4.Parent or M~=1 then
return end
local eb=d4.Text:gsub("[#%s]","")
if#eb==3 then
eb=eb:gsub("%x","%0%0")end
if#eb==6 and not eb:find"%X"then
Y()
dP()[dL].color=Color3.fromHex(eb)
Z()end
L()end)
d5=db(dI,"Add",13,98,ea,34,x,function()
local eb=#dO()
if eb>=c.MAX_STOPS then
return end
Y()
local ec=dP()
if eb==1 then
table.remove(J)
return dQ(true)end
local ed,ee=.5,-1
for ef=1,#ec-1 do
local eg=ec[ef+1].position-ec[ef].position
if eg>ee then
ed,ee=(ec[ef+1].position+ec[ef].position)/2,eg end end
local ef={color=c.Sample(ec,ed),position=ed}
aj(ec,ef)
table.sort(ec,function(eg,eh)
return eg.position<eh.position end)
dL=table.find(ec,ef)
Z()end,{Height=26})
d6=db(dI,"Flip",13,140,ea,34,x,function()
Y()
local eb=dP()
for ec,ed in ipairs(eb)do
ed.position=1-ed.position end
table.sort(eb,function(ec,ed)
return ec.position<ed.position end)
dL=#eb-dL+1
Z()end,{Height=26})
d7=db(dI,"Remove",13,180,ea,56,x,function()
Y()
table.remove(dP(),dL)
dL=1
Z()end,{Height=26})
d8=db(dI,"Reset",13,dy-138,ea,44,"TextMuted",function()
Y()
c.Current.paint[dM.Key],dK[dM.Key]=nil,nil
dL=1
Z()end,{Height=26,Align=am.Right})
d9=da(dI,"",12,dy-84,ea,98,"TextMuted",{Align=am.Right,Height=26})
local eb=dd(dv,dI.Size.Y.Offset+8,dB)
local ec=a("ScrollingFrame",{Name="Parts",BackgroundTransparency=1,BorderSizePixel=0,Size=ag(1,1),CanvasSize=b(#c.Parts*62+12,0),ScrollBarThickness=0,ScrollingDirection=Enum.ScrollingDirection.X,ZIndex=4},eb)
local ed=f(a("UIStroke",{Thickness=2.5,ApplyStrokeMode=Enum.ApplyStrokeMode.Border}),{Color="Accent"})
local ee,ef={},{}
local eg,eh
local function ei(ej,ek)
dM,F,dL=c.PartNamed[ej],ej,1
dq(ek or dr(ej))
L()
local el=(dM.Index-1)*62
local em,en=ec.CanvasPosition.X,dx-80
if el<em or el>em+en then
ac(ec,h.Move,{CanvasPosition=ab(ad(0,el-en/2),0)})end end
for ej,ek in ipairs(c.Parts)do
local el=10+(ej-1)*62
local em=a("TextButton",{Name=ek.Key,Text="",AutoButtonColor=false,BackgroundTransparency=1,Position=b(el,0),Size=d(0,62,1,0),ZIndex=5},ec)
local en=f(a("Frame",{Name="Dab",AnchorPoint=ab(.5,0),Position=d(.5,0,0,dz and 7 or 10),Size=b(dA,dA),BorderSizePixel=0,ZIndex=6},em),{BackgroundColor3=function()
if ek.Fill then
return i end
local en=c.Painted[ek.Key]
return en and en.Color or u(ek.Key)[1].color end})
if ek.Fill then
f(a("UIGradient",{},en),{Color=function()
local eo=c.Painted[ek.Key]
return eo and eo.Sequence or c.Sequence(u(ek.Key))end,Rotation=function()
local eo=c.Painted[ek.Key]
return eo and eo.Angle or 0 end})end
al(en,dA*.3)
local eo=da(em,ek.Name,11,0,(dz and 9 or 13)+dA,62,function()
return dM==ek and e.TextPrimary or e.TextMuted end,{Align=am.Center,Height=16})
em.MouseButton1Click:Connect(function()
ar"Press"
ei(ek.Key)end)
ee[ek]={Dab=en,Name=eo,Line=c.Hairline(en)}end
L=function()
local ej,ek=dO()
dL=ae(dL,1,#ej)
local el=#ej>1
local em=dM.Fill==true
dN(dJ,"Text",dM.Name)
dN(dR,"Visible",em)
if em and eg~=el then
dS(el and 2 or 1,eg==nil)
eg=el end
local en=c.Sequence(ej)
d_.Color,d1.Color=en,en
local eo=ek and ek.angle or 90
if not ek and(dM.Key=="Accent"or dM.Key=="Toggles"or dM.Key=="Sliders")then
eo=0 end
dN(d1,"Rotation",eo)
dN(d2,"Rotation",eo)
dN(d0,"Visible",el)
dN(dZ,"Size",b(el and dy-dF-14 or dy,26))
local ep=c.Luminance(c.Sample(ej,.5))>.45 and j or i
for eq,er in ipairs(d3)do
dN(er,"BackgroundColor3",ep)end
for eq=#dU,#ej+1,-1 do
dU[eq]:Destroy()
dV[eq]:Destroy()
dU[eq],dV[eq],ef[eq]=nil,nil,nil end
for eq,er in ipairs(ej)do
if not dU[eq]then
dU[eq]=a("Frame",{Name="Knob",AnchorPoint=ab(.5,.5),BorderSizePixel=0,ZIndex=9},dT)
al(dU[eq],9)
a("UIStroke",{Thickness=3},dU[eq])
dV[eq]=a("Frame",{Name="Stop",AnchorPoint=ab(.5,.5),Size=b(18,18),BorderSizePixel=0,ZIndex=6},dZ)
al(dV[eq],6)
ef[eq]=a("UIStroke",{},dV[eq])end
local es=eq==dL
local et,eu=o(er.color)
if es and dW then
et,eu=dW[1],dW[2]end
local ev,ew=dU[eq],dV[eq]
dN(ev,"BackgroundColor3",er.color)
dN(ew,"BackgroundColor3",er.color)
dN(ef[eq],"Color",c.RingColor(er.color))
dN(ev:FindFirstChildOfClass"UIStroke","Color",c.RingColor(er.color))
dN(ev,"Position",ag(et,eu))
dN(ev,"Size",es and b(30,30)or b(22,22))
dN(ev,"ZIndex",es and 10 or 9)
dN(ew,"Position",d(er.position,13*(1-2*er.position),.5,0))
dN(ew,"ZIndex",es and 7 or 6)
dN(ef[eq],"Thickness",es and 3 or 1.5)
dN(ew,"Visible",el)end
if not d4:IsFocused()then
d4.Text="#"..ej[dL].color:ToHex():upper()end
dN(d5,"Visible",em and#ej<c.MAX_STOPS)
dN(d6,"Visible",el)
dN(d7,"Visible",#ej>2)
dN(d8,"Visible",ek~=nil)
dN(d9,"Text",v[af(eo+.5)]or"")
dN(d9,"Visible",el)
if eh~=dM then
eh=dM
ed.Parent=ee[dM].Dab
for eq,er in pairs(ee)do
er.Line.Enabled=dM~=eq
er.Name.TextColor3=dM==eq and e.TextPrimary or e.TextMuted end end end
local function ej(ek)
if s(z.MinimizeButton,ek)then
return g:Toggle(false)end
if s(z.CustomizeButton,ek)then
return z.Customizing.Close()end
for el,em in ipairs(D.Tabs)do
if em~=D.ActiveTab and s(em.Button,ek)and s(z.Sidebar,ek)then
em:Show()
as(h.Move.Time,function()
if not R and M==1 then
dq(dr(dM.Key))end end)
return end end
local el,em,en
r(z.Main,function(eo,ep)
if ep=="Knobs"then
return end
local eq,er,es,et=t(eo,z.Main)
if ek.X<eq or ek.Y<er or ek.X>es or ek.Y>et then
return end
local eu=eo.AbsoluteSize
local ev=eu.X*eu.Y
if not el or ev<=en then
el,em,en=eo,ep,ev end end)
ar"Press"
ei(em or"Window",el or B)end
local ek=di.InputBegan:Connect(function(ek)
if aJ(ek)then
ej(ek.Position)end end)
aj(S,ek)
di.Visible=true
L()
task.defer(function()
if not R and M==1 then
dq(dr(dM.Key))end end)
return function()
ek:Disconnect()
di.Visible=false end end
local function dv(dw)
local dx=bZ(c9)
dx.Scope.hidden,dx.Attach,dx.Schedule=false,function()end,function()end
local dy=bq(c9,dx)
dy.Frame=dw
return dy end
local function dw(dx,dy,dz)
local dA=a("Frame",{Name="Card",Position=b(aC,0),Size=d(1,-aC*2,0,0),AutomaticSize=Enum.AutomaticSize.Y,ZIndex=3},dx)
bB(dA,aa.CardRadius)
a("UIPadding",{PaddingTop=ap(0,12),PaddingBottom=ap(0,14),PaddingLeft=ap(0,14),PaddingRight=ap(0,14)},dA)
a0(dA,dz)
local dB=dv(dA)
local dC=a("Frame",{Name="Title",BackgroundTransparency=1,Size=d(1,0,0,22),LayoutOrder=dB:NextOrder()},dA)
de(dC,dy,0,0)
return dB end
local function dx(dy,dz,dA,dB,dC)
local dD=ae(af((dA-26-22-#dB*44-(dC and 30 or 0))/(#dB+(dC and 1 or 0))),10,16)
local dE=dw(dy,dz,dD)
local dF,dG={},false
for dH,dI in ipairs(dB)do
local dJ,dK=dI[1],c.Settings[dI[1]]
local dL=c.Setting(dJ)or g.CornerRadius
dF[dJ]=dE:AddSlider(nil,{Text=dI[2],Min=dK[1],Max=dK[2],Default=dL,Suffix=dI[3],Callback=function(dM)
if dG or c.Current.set[dJ]==dM then
return end
Y(dJ)
c.Current.set[dJ]=dM
if dI[4]then
if dJ=="WindowCorner"then
D:SetCornerRadius(dM)end
an.Apply()end
Z()end})end
local dH=dC and dC(dE)
dE.Host:Build()
L=function(dI)
if not dI then
return end
dG=true
for dJ,dK in pairs(dF)do
dK:SetValue(c.Setting(dJ)or g.CornerRadius)end
dG=false
if dH then
dH()end end end
local function dy(dz,dA,dB)
local dC=false
local dD=dz:AddToggle(nil,{Text=dA,Default=not c.Current[dB],Callback=function(dD)
if dC then
return end
Y()
c.Current[dB]=not dD or nil
Z()end})
return function()
dC=true
dD:SetValue(not c.Current[dB])
dC=false end end
ds[2]=function(dz,dA)
dx(dz,"Glass",dA,{{"Clear","See-through","%"},{"Cards","Card strength","%"},{"Edge","Edge light","%"},{"Shine","Shine","%"},{"Shadow","Shadow","%"},{"Popups","See-through popups","%"}})end
ds[3]=function(dz,dA)
dx(dz,"Shape",dA,{{"WindowCorner","Window corners"," px",true},{"CardCorner","Card corners"," px",true},{"ButtonCorner","Button corners"," px",true},{"SwitchCorner","Switch corners"," px",true},{"SliderHeight","Slider height"," px",true},{"Border","Border width"," px",true}},function(dB)
return dy(dB,"Moving pixels","still")end)end
local dz={"Titles","Text","Small"}
ds[4]=function(dA,dB)
local dC=dh.width-aC*2
local dD=dC-28
local dE=true
local dF,dG=4,6
local dH=af((dD-(dF-1)*dG)/dF)
local dI=42
local dJ=math.ceil(#bE/dF)
local dK=dd(dA,0,40+dJ*(dI+dG)+6)
de(dK,"Font")
local dL,dM={},{}
for dN,dO in ipairs(bE)do
local dP=f(a("TextButton",{Name="Face",Text="",AutoButtonColor=false,BackgroundTransparency=.92,BorderSizePixel=0,Position=b(14+(dN-1)%dF*(dH+dG),40+(dN-1)//dF*(dI+dG)),Size=b(dH,dI),ZIndex=4},dK),{BackgroundColor3="LensTint"})
an.Corner(dP,9,"ButtonCorner",9)
dL[dO.Name]=f(a("UIStroke",{ApplyStrokeMode=Enum.ApplyStrokeMode.Border},dP),{Color=function()
return g.FontFamily==dO.Name and e.Accent or e.Rim end})
dM[dN]=da(dP,"Aa",18,0,3,dH,"TextPrimary",{Align=am.Center,Height=22})
f(dM[dN],{FontFace=function()
return bF(dO,ai(900,c.Setting"Weight"+200))end})
local dQ=da(dP,dO.Name,dO.Label or 10,0,25,dH,"TextMuted",{Align=am.Center,Height=13})
f(dQ,{FontFace=function()
return bF(dO,500)end})
dP.MouseEnter:Connect(function()
ac(dP,h.Hover,{BackgroundTransparency=.84})end)
dP.MouseLeave:Connect(function()
ac(dP,h.Leave,{BackgroundTransparency=.92})end)
dP.MouseButton1Click:Connect(function()
ar"Press"
Y()
c.Current.font=dO.Name
Z()
L(true)end)end
local dN=dd(dA,dK.Size.Y.Offset+8,82)
da(dN,"Boldness",13,14,12,74,"TextSecondary",{Height=28})
local dO,dP,dQ
local function dR()
return c.Fonts[g.FontFamily]end
local function dS()
local dT=dR()
if dQ~=dT.Weights then
dQ=dT.Weights
if dO then
dO:Destroy()end
local dU={}
for dV,dW in ipairs(dT.Weights)do
dU[dV]=#dT.Weights<=4 and cg[dW]or"Aa"end
dO,dP=du(dN,90,11,dD-76,30,dU,function(dV)
return bF(dT,dT.Weights[dV])end,function(dV)
Y()
c.Current.set.Weight=dT.Weights[dV]
Z()
L(true)end)end
local dU,dV=c.Setting"Weight",1
for dW,dX in ipairs(dT.Weights)do
if ah(dX-dU)<ah(dT.Weights[dV]-dU)then
dV=dW end end
dP(dV)end
local function dT()
local dU=dR()
if dU.Learned then
return end
task.spawn(function()
if c8(dU)and dE and not R and dR()==dU then
dS()end end)end
da(dN,"Size",13,14,44,74,"TextSecondary",{Height=28})
local dU,dV=false,c.Settings.TextSize
local dW=dv(a("Frame",{Name="Size",BackgroundTransparency=1,Position=b(28,45),Size=b(dD-14,28),ZIndex=4},dN))
local dX=dW:AddSlider(nil,{Text="",Min=dV[1],Max=dV[2],Default=c.Setting"TextSize",Suffix="%",Compact=true,Callback=function(dX)
if dU or c.Setting"TextSize"==dX then
return end
Y"TextSize"
c.Current.set.TextSize=dX
an.Apply()
Z()end})
dW.Host:Build()
local dY=dD/bh
local dZ=dK.Size.Y.Offset+82+16
local d_=ae(af((dB-dZ-46-38)/dY),3,8)
local d0=dd(dA,dZ,af(46+d_*dY+.5)+38)
de(d0,"Text color")
local d1=1
local d2={"All","Titles","Text","Small"}
local d3,d4=du(d0,14+dD-206,9,206,28,d2,nil,function(d3)
d1=d3
L(true)end)
local d5,d6,d7
local function d8(d9,ea,eb)
d7={ea,eb}
for ec,ed in ipairs(dz)do
if d1==1 or d1==ec+1 then
c.Current.paint[ed]={stops={{color=d9,position=0}},angle=90}end end
X()end
d5=cq(d0,14,46,dD,d_,4,function(d9,ea,eb)
dA.ScrollingEnabled=false
Y()
ar"Press"
d8(d9,ea,eb)end,d8,function()
dA.ScrollingEnabled=true
d7=nil
Z()end)
d6=a("Frame",{Name="Knob",AnchorPoint=ab(.5,.5),Size=b(24,24),BorderSizePixel=0,ZIndex=9},d5)
al(d6,8)
local d9=a("UIStroke",{Thickness=3},d6)
local ea=46+af(d_*dY+.5)+4
local eb=db(d0,"Reset",13,14+dD-44,ea,44,"TextMuted",function()
Y()
for eb,ec in ipairs(dz)do
if d1==1 or d1==eb+1 then
c.Current.paint[ec]=nil end end
Z()end,{Height=30,Align=am.Right})
local ec=dv(a("Frame",{Name="Readable",BackgroundTransparency=1,Position=b(14,ea),Size=b(206,30),ZIndex=9},d0))
local ed=dy(ec,"Keep text readable","raw")
ec.Host:Build()
L=function(ee)
if ee then
dS()
dT()
for ef,eg in pairs(dL)do
local eh=g.FontFamily==ef
eg.Thickness,eg.Transparency=eh and 2 or 1,eh and 0 or.75
eg.Color=eh and e.Accent or e.Rim end
d4(d1)
dU=true
dX:SetValue(c.Setting"TextSize")
dU=false
ed()end
local ef=dz[d1==1 and 2 or d1-1]
local eg=c.Current.paint[ef]
local eh=eg and eg.stops[1].color or u(ef)[1].color
local ei,ej=o(eh)
if d7 then
ei,ej=d7[1],d7[2]end
d6.Position,d6.BackgroundColor3=ag(ei,ej),eh
d9.Color=c.RingColor(eh)
local ek=false
for el,em in ipairs(dz)do
if(d1==1 or d1==el+1)and c.Current.paint[em]then
ek=true end end
eb.Visible=ek end
L(true)
return function()
dE=false end end
ds[5]=function(dA)
local dB=dh.width-aC*2
local dC=af((dB-12)/2)
local dD=af(dC*.52)
local dE={}
local function dF(dG,dH,dI)
local dJ,dK=c.Resolve(dG.look)
local dL=dH==0
local dM=dK.Accent and dK.Accent.Sequence or ColorSequence.new(dJ.AccentDeep,dJ.Accent)
local dN=b(aC+dH%2*(dC+12),dI+dH//2*(dD+34))
local dO=a("TextButton",{Name="Look",Text="",AutoButtonColor=false,BackgroundColor3=i,BorderSizePixel=0,Position=dN,Size=b(dC,dD),ZIndex=4},dA)
an.Corner(dO,12,"CardCorner",12)
local dP=a("UIGradient",{Rotation=dK.Window and dK.Window.Angle or 115,Color=dK.Window and dK.Window.Sequence or ColorSequence.new{ColorSequenceKeypoint.new(0,dJ.PaneTop),ColorSequenceKeypoint.new(.5,dJ.PaneMid),ColorSequenceKeypoint.new(1,dJ.PaneBottom)}},dO)
if dL then
f(dP,{Color=b2,Rotation=aV("Window",115).Rotation})
f(a("UIStroke",{Thickness=2,ApplyStrokeMode=Enum.ApplyStrokeMode.Border},dO),{Color="Accent"})else
a("UIStroke",{Color=dJ.Rim,Transparency=.6,ApplyStrokeMode=Enum.ApplyStrokeMode.Border},dO)end
local function dQ(dR,dS,dT,dU,dV,dW,dX)
local dY=a("Frame",{Position=ag(dR,dS),Size=ag(dT,dU),BackgroundColor3=dJ[dV]or i,BackgroundTransparency=dW,BorderSizePixel=0,ZIndex=5},dO)
if dL and dJ[dV]then
f(dY,{BackgroundColor3=dV})end
if dX then
al(dY,dX)end
return dY end
for dR=0,2 do
dQ(.06,.14+dR*.17,.17,.08,dR==0 and"LensTint"or"Glyph",dR==0 and.4 or.7,3)end
local dR=dQ(.29,.1,.65,.8,"Deep",.5,8)
if dL then
f(dR,{BackgroundColor3=function()
return c.Painted.Cards and c.Painted.Cards.Color or e.Deep end})elseif dK.Cards then
dR.BackgroundColor3=dK.Cards.Color end
for dS,dT in ipairs{{.34,.4},{.8,.1}}do
local dU=a("UIGradient",{Color=dM},dQ(dT[1],.24,dT[2],.13,nil,0,4))
if dL then
f(dU,{Color=a4})end end
for dS=0,1 do
dQ(.34,.5+dS*.16,.34-dS*.1,.06,"TextPrimary",.35,2)end
local dS=da(dA,dG.name,13,dN.X.Offset+2,dN.Y.Offset+dD+6,dC-62,"TextPrimary",{Bold=true})
aj(dE,dO)
aj(dE,dS)
if dL then
aj(dE,da(dA,"In use",12,dN.X.Offset+dC-62,dN.Y.Offset+dD+6,60,x,{Align=am.Right}))else
dO.MouseButton1Click:Connect(function()
Y()
ar"Open"
local dT=c.Copy(dG.look)
dT.name,dT.mine=dG.name,true
_(dT)end)
aj(dE,db(dA,"Delete",12,dN.X.Offset+dC-62,dN.Y.Offset+dD+2,60,"TextMuted",function()
local dT,dU=c.Find(dG.name)
if dU then
table.remove(c.Saved,dU)end
c.Relist()
c.Save()
L(true)end,{Medium=true,Align=am.Right,Height=26}))end end
local dG=dd(dA,0,136)
local dH=dB-28
local function dI(dJ,dK,dL,dM,dN)
local dO=f(a("TextBox",{Name=dK,BackgroundTransparency=1,ClearTextOnFocus=false,Text="",PlaceholderText=dL,TextSize=13,TextXAlignment=am.Left,ClipsDescendants=true,Position=b(14,dJ),Size=b(dH-112,36),ZIndex=8},dG),{TextColor3="TextPrimary",PlaceholderColor3="TextMuted",FontFace=function()
return aw.Medium end})
local dP
dP=db(dG,dM,13,14+dH-108,dJ,108,x,function()
dN(dO,dP)end,{Align=am.Right,Height=36})
f(a("Frame",{Position=b(14,dJ+37),Size=d(1,-28,0,1),BackgroundTransparency=.85,BorderSizePixel=0,Visible=dJ<80,ZIndex=5},dG),{BackgroundColor3="Rim"})
return dO,dP end
local dJ,dK={},{}
local function dL(dM,dN)
dJ[dM]=dJ[dM]or dM.Text
local dO={}
dK[dM],dM.Text=dO,dN
as(1.6,function()
if dK[dM]==dO and dM.Parent then
dM.Text=dJ[dM]end end)end
dI(10,"NewName","Name this look","Save",function(dM,dN)
local dO=c.Current.paint.Window
local dP=c.CleanName(dM.Text)
if dP==""then
dP=c.FreeName(dO and c.Describe(dO.stops)or"Look")elseif dP==c.DEFAULT_NAME or rawget(aI,dP)then
dP=c.FreeName(dP)end
local dQ=c.Find(dP)
if dQ then
dQ.look=c.Copy(c.Current)elseif#c.Saved>=24 then
return dL(dN,"Full, delete one")else
aj(c.Saved,1,{name=dP,look=c.Copy(c.Current)})end
dM.Text=""
c.Relist()
c.Save()
L(true)
dL(dN,"Saved")end)
dI(50,"MyCode","Share this look with a code","Copy my code",function(dM,dN)
local dO=c.Encode(c.Current)
local dP=typeof(setclipboard)=="function"and setclipboard or typeof(toclipboard)=="function"and toclipboard
if dP and pcall(dP,dO)then
dL(dN,"Copied")else
dM.Text=dO end end)
dI(90,"Paste","Paste a friend's code here","Use it",function(dM,dN)
local dO=c.Decode(dM.Text)
if not dO then
return dL(dN,"Not a code")end
Y()
dM.Text=""
dO.mine=true
_(dO)
dL(dN,"Done")end)
L=function(dM)
if not dM then
return end
for dN,dO in ipairs(dE)do
dO:Destroy()end
table.clear(dE)
dF({name="Now",look=c.Current},0,146)
for dN,dO in ipairs(c.Saved)do
dF(dO,dN,146)end
dA.CanvasSize=b(0,146+math.ceil((#c.Saved+1)/2)*(dD+34)+6)end
L(true)end
local dA,dB,dC=nil,{},nil
local function dD(dE,dF,dG)
local dH=dE:FindFirstChild("Arrow",true)
for dI,dJ in ipairs(dH and dH:GetChildren()or{})do
if dG then
ac(dJ,dG,{BackgroundTransparency=dF})else
dJ.BackgroundTransparency=dF end end end
local function dE(dF,dG,dH)
local dI=dF[dG]
f(dF,{[dG]=dH})
local dJ=dF[dG]
if dI==dJ then
return end
dF[dG]=dI
ac(dF,h.Hover,{[dG]=dJ})end
function U(dF,dG,dH)
if typeof(dF)=="string"then
for dI,dJ in ipairs(w)do
if dJ.Name==dF then
dF=dI end end end
if not w[dF]then
dF=1 end
if dG and c.PartNamed[dG]then
F=dG end
if dF==1 then
z:ClosePopup()end
if dC then
dC()end
dC,L=nil,nil
local dI=M and dF<M and-1 or 1
local dJ=0
if K then
local dK=K
if dH then
dK:Destroy()else
dK.Interactable,dK.ScrollingEnabled=false,false
dJ=dK.Position.X.Scale
dD(dK,1,h.Press)
ac(dK,h.Move,{Position=d(-dI,0,0,dK.Position.Y.Offset)})
as(h.Move.Time,function()
dK:Destroy()end)end end
M,E=dF,dF
dq(nil)
local dK=dh.header+dh.tabs+8
local dL=dh.height-dK-58
K=a("ScrollingFrame",{Name="Page",BackgroundTransparency=1,BorderSizePixel=0,Position=b(0,dK),Size=d(1,0,0,dL),CanvasSize=d(),AutomaticCanvasSize=dF~=5 and Enum.AutomaticSize.Y or Enum.AutomaticSize.None,ScrollingDirection=Enum.ScrollingDirection.Y,ScrollingEnabled=dF~=1,ScrollBarThickness=dF~=1 and 3 or 0,ScrollBarImageTransparency=.5,ZIndex=5},cS)
f(K,{ScrollBarImageColor3="Glyph"})
dC=ds[dF](K,dL)
if not dH then
K.Position=d(dJ+dI,0,0,dK)
local dM=K
dD(dM,1)
as(h.Move.Time*.7,function()
if dM.Parent then
dD(dM,0,h.Hover)end end)
ac(K,h.Move,{Position=b(0,dK)})end
for dM,dN in ipairs(dB)do
local dO=dM==dF
if dN.Icon then
dE(dN.Icon,dN.Icon:IsA"TextLabel"and"TextColor3"or"ImageColor3",dO and"Accent"or"Glyph")end
if dN.Label then
dE(dN.Label,"TextColor3",dO and"TextPrimary"or"TextMuted")end end
dA:SetTarget(aC+(dF-1)*dA.length)
if dH then
dA:Snap()end end
local function dF()
df:ClearAllChildren()
dg:ClearAllChildren()
table.clear(dB)
local dG=dh.kind=="side"
local function dH(dI,dJ)
local dK=dc(df,"Close",dI-15,dJ-15,30,30,function()
z.Customizing.Close()end)
for dL,dM in ipairs{45,-45}do
local dN=f(a("Frame",{AnchorPoint=ab(.5,.5),Position=ag(.5,.5),Size=b(13,2),Rotation=dM,BorderSizePixel=0,ZIndex=9},dK),{BackgroundColor3="TextPrimary"})
al(dN,1)end end
if dh.header>0 then
da(df,"Customize",20,aC+4,12,240,"TextPrimary",{Bold=true,Height=24})
da(df,"Tap any part of your menu to paint it",12,aC+4,36,320,"TextMuted",{Height=16})
dH(dh.width-aC-15,29)elseif dG then
dH(dh.width-aC-15,27)end
local dI=dh.width-aC*2-(dG and 40 or 0)
local dJ=dI/#w
local dK,dL=dh.header+(dh.header>0 and 0 or 8),dh.tabs-(dh.header>0 and 0 or 8)
local dM=a("Frame",{Name="Lens",BackgroundTransparency=1,Position=b(aC,dK),Size=b(dJ,dL),ZIndex=5},df)
local dN=bf(dM,aa.TabRadius,5,true,true)
dA=bo(dM,dN,{Axis="X",Width=dJ,MaxStretch=26,StretchPerSpeed=.04,Squash=3,PressX=4,PressY=2})
for dO,dP in ipairs(w)do
local dQ=a("TextButton",{Name=dP.Name,Text="",AutoButtonColor=false,BackgroundTransparency=1,Position=b(aC+(dO-1)*dJ,dK),Size=b(dJ,dL),ZIndex=8},df)
local dR={Icon=dP.Icon and y(dQ,dP.Icon,19,9,"Glyph")}
if not dP.Icon then
dR.Icon=da(dQ,"Aa",16,0,0,40,"Glyph",{Align=am.Center,Bold=true,Height=20,Z=9})
dR.Icon.AnchorPoint=ab(.5,.5)end
if dR.Icon then
dR.Icon.Position=d(.5,0,dG and.5 or 0,dG and 0 or 17)end
if not(dG and dR.Icon)then
dR.Label=da(dQ,dP.Name,12,0,0,dJ,"TextMuted",{Align=am.Center,Bold=true,Z=9})
dR.Label.Position=dR.Icon and b(0,dL-21)or d(0,0,.5,-9)end
dB[dO]=dR
dQ.MouseButton1Down:Connect(function()
dA:SetPressed(true)end)
dQ.MouseButton1Up:Connect(function()
dA:SetPressed(false)end)
dQ.MouseLeave:Connect(function()
dA:SetPressed(false)end)
dQ.MouseButton1Click:Connect(function()
if M==dO then
return end
ar"Tab"
U(dO)end)end
local function dO(dP,dQ,dR,dS)
da(dc(dg,dP,aC+dQ,6,dR,38,dS),dP,13,0,0,dR,"TextPrimary",{Bold=true,Align=am.Center,Height=38,Z=9})end
dO("Undo",0,62,function()
local dP=table.remove(J)
if dP then
_(dP)end end)
dO("Surprise me",70,110,function()
Y()
local dP=c.Copy(c.Current)
dP.name,dP.mine=nil,true
local dQ,dR=math.random(),(math.random()<.5 and-1 or 1)*(.06+math.random()*.14)
local dS=math.random()<.2
local dT,dU=dS and.12+math.random()*.2 or.55+math.random()*.4,dS and.97 or.4+math.random()*.6
local dV=(dQ+.42+math.random()*.2)%1
dP.paint={Window={angle=45*math.random(0,7),stops={{color=Color3.fromHSV(dQ,dT,dU),position=0},{color=Color3.fromHSV((dQ+dR)%1,dT,dU*.92),position=1}}},Accent={angle=0,stops={{color=Color3.fromHSV(dV,dS and.85 or.62,dS and.8 or 1),position=0},{color=Color3.fromHSV((dV+.07)%1,dS and.75 or.5,dS and.92 or 1),position=1}}}}
_(dP)end)
local dP=ai(124,dh.width-aC*2-188)
local dQ=f(a("TextButton",{Name="Done",Text="Done",TextSize=14,AutoButtonColor=false,BorderSizePixel=0,BackgroundColor3=i,AnchorPoint=ab(1,0),Position=d(1,-aC,0,6),Size=b(dP,38),ZIndex=8},dg),{FontFace=function()
return aw.Bold end})
dQ.Text=""
an.Corner(dQ,10,"ButtonCorner",9)
c.Hairline(dQ)
f(a("UIGradient",{},dQ),{Color=a4})
da(dQ,"Done",13,0,0,dP,aF,{Bold=true,Align=am.Center,Height=38,Z=9})
dQ.MouseButton1Click:Connect(function()
ar"Close"
z.Customizing.Close()end)end
function T(dG)
local dH,dI=aX(),cE()
local dJ,dK=B.Size.X.Offset,B.Size.Y.Offset
local dL=ae(dK,560,640)
local dM=ai(1,dH.X*.96/(dJ+cp+b0),dH.Y*aa.ViewportFill/ad(dK,dL))*g.DPIScale
local dN=aG.TouchEnabled and not aG.KeyboardEnabled
local dO,dP,dQ
if dM>=(dN and.78 or.6)then
local dR=(dH.X-(dJ+cp+b0)*dM)/2
dO={kind="wide",width=b0,height=dL,header=60,tabs=50,scale=dM,at=ab(dR+(dJ+cp+b0/2)*dM,dH.Y/2)}
dP,dQ=ab(dR+dJ*dM/2,dH.Y/2),dM elseif dH.X>dH.Y then
local dR,dS=ae(af(dH.X*.45),300,400),ai(dH.Y-24,560)
local dT,dU=dH.X-dR-36,dH.Y-dI-12
dO={kind="side",width=dR,height=dS,header=0,tabs=46,scale=1,at=ab(dH.X-12-dR/2,dH.Y/2)}
dQ=ai(dT/dJ,dU/dK)
dP=ab(12+dT/2,dI+dU/2)else
local dR,dS=ai(dH.X-16,460),ae(af(dH.Y*.56),380,520)
local dT=dH.Y-dI-dS-24
dO={kind="tall",width=dR,height=dS,header=0,tabs=58,scale=1,at=ab(dH.X/2,dH.Y-8-dS/2)}
dQ=ai((dH.X-20)/dJ,dT/dK)
dP=ab(dH.X/2,dI+4+dT/2)end
local dR=not dh or dh.kind~=dO.kind or dh.width~=dO.width or dh.height~=dO.height
dh=dO
cr.Size=b(dO.width,dO.height)
local dS={Position=b(dP.X,dP.Y)}
if dG then
B.Position,C.Scale=dS.Position,dQ
cr.Position,cR.Scale=b(dO.at.X,dO.at.Y),dO.scale else
ac(B,h.Move,dS)
ac(C,h.Move,{Scale=dQ})
local dT=dO.kind=="tall"and ab(0,60)or ab(60,0)
cr.Position,cR.Scale=b(dO.at.X+dT.X,dO.at.Y+dT.Y),dO.scale*.94
ac(cr,h.Move,{Position=b(dO.at.X,dO.at.Y)})
ac(cR,h.Move,{Scale=dO.scale})end
if dR then
dF()
U(M or E,nil,true)end end
z.Customizing={Place=function(dG)
T(dG)
if Q then
task.defer(function()
if not R then
dq(Q)end end)end end,Show=U,Refresh=function()
if L then
L(true)end end,Corner=function(dG)
cT.Corner.CornerRadius,cV.CornerRadius=ap(0,dG),ap(0,dG)
cT.Specular.Size=d(1,-dG*4,0,1)
cT.Edge.SliceScale=ad(dG,1)/aa.SliceBaseRadius end,Close=function(dG)
if R then
return end
R=true
z.Customizing,L=nil,nil
if N then
N:Disconnect()
N=nil
V()end
if dC then
dC()end
for dH,dI in ipairs(S)do
dI:Disconnect()end
if O then
O=nil
c.Save()end
di:Destroy()
dj:Destroy()
local dH=z:FitScale()
local dI=z.Phone and z.RestAt or z.KeepInReach(I,dH)
if dG then
z.CustomizeHome=nil
ac(B,h.Now,{Position=dI})
ac(C,h.Now,{Scale=dH})
B.Position,C.Scale=dI,dH
cr:Destroy()
return end
as(h.Move.Time,function()
if not z.Customizing then
z.CustomizeHome=nil end end)
z.GoingHome=ac(B,h.Move,{Position=dI})
ac(C,h.Move,{Scale=dH})
ac(cR,h.Exit,{Scale=cR.Scale*.9})
ac(cr,h.Exit,{Position=cr.Position+(dh.kind=="tall"and b(0,dh.height+40)or b(dh.width+60,0))})
as(h.Exit.Time,function()
cr:Destroy()end)end}
M=w[G]and G or nil
if typeof(G)=="string"then
for dG,dH in ipairs(w)do
if dH.Name==G then
M=dG end end end
if H and c.PartNamed[H]then
F=H end
ar"Open"
T(false)
dj.Visible=false
as(h.Move.Time,function()
if not R and M==1 then
dq(dr(F))end end)end end end
local function c9(i,j)
local k=bp("palette","")
if k then
return f(a("ImageLabel",{Name="Glyph",AnchorPoint=ab(.5,.5),Position=ag(.5,.5),Size=b(17,17),BackgroundTransparency=1,Image=aZ(),ImageRectOffset=k,ImageRectSize=ab(aA,aA),ZIndex=j},i),{ImageColor3="TextPrimary"})end
for l=-1,1 do
al(f(a("Frame",{AnchorPoint=ab(.5,.5),Position=d(.5,l*6,.5,l==0 and-3 or 2),Size=b(5,5),BorderSizePixel=0,ZIndex=j},i),{BackgroundColor3=l==0 and"TextPrimary"or"Accent"}),3)end
return nil end
function g:OpenCustomize(i,j)
local k=self.Window and self.Window._W
if k and k.OpenCustomize then
k.OpenCustomize(i,j)end end
function g:CloseCustomize()
local i=self.Window and self.Window._W
if i and i.Customizing then
i.Customizing.Close()end end
function az:AddPalette(i,j)
j=j or{}
local k,l,m,n=self.W,self:NextOrder(),true,nil
local o=self:Control{Type="Palette",Text=j.Text or"Accent Gradient"}
self:Mount(function()
n=a("Frame",{Name="Palette",BackgroundTransparency=1,Size=d(1,0,0,46),LayoutOrder=l,Visible=m})
f(ao(n,{Name="Label",Text=o.Text,FontFace=at,TextSize=13,Size=d(1,0,0,18)}),{TextColor3="TextSecondary"})
local p=a("TextButton",{Name="Ramp",Text="",AutoButtonColor=false,AnchorPoint=ab(0,1),Position=d(0,0,1,0),Size=d(1,0,0,20),BackgroundColor3=aq(1,1,1),BorderSizePixel=0,ZIndex=2},n)
an.Bind(a("UICorner",{},p),b_)
f(a("UIGradient",{},p),{Color=a4})
local q=f(an.Border(p,.6),{Color="Rim"})
p.MouseEnter:Connect(function()
ac(q,h.Hover,{Transparency=.25})
ar"Hover"end)
p.MouseLeave:Connect(function()
ac(q,h.Leave,{Transparency=.6})end)
p.MouseButton1Click:Connect(function()
o:Open()end)
ck(k,p,function()
return j.Tooltip or"Change the accent"end)
n.Parent=self.Frame end)
function o:Open()
g:OpenCustomize("Paint","Accent")end
function o:SetVisible(p)
m=p
if n then
n.Visible=p end end
if i then
g.Options[i]=o end
return o end
local cR,cS,cT,cr
local da={Title="",Footer="",Icon=nil,Position=b(6,6),Size=b(760,600),AutoShow=true,Center=true,AlwaysOnTop=false,CornerRadius=14,NotifySide="Right",ShowCustomCursor=true,ToggleKeybind=Enum.KeyCode.RightControl,Brand="Fishy Studios",Theme=nil,ThemeSelect=nil,Blur=false,Bubble=true,Satellites=false,BubbleText=nil}
local function cU(i,j)
c6()
ci()
local k=c.Load()
c.Relist()
if j and rawget(aI,j)and not(k and k.mine)then
k={base=j,paint={},set={},name=j}
i.Theme=j end
if k then
c.Current=k
local l,m=c.Resolve(k)
c.Painted=m
for n,o in pairs(l)do
e[n]=o end end
bX()
b7()
if i.ActiveLoading then
bk()end end
local function cV(i,j,k,l)
local m=a("ScreenGui",{Name="FishyUI",ResetOnSpawn=false,IgnoreGuiInset=true,ClipToDeviceSafeArea=false,ZIndexBehavior=Enum.ZIndexBehavior.Sibling,DisplayOrder=l and 1000 or 100})
local n=a("Frame",{Name=j,BackgroundTransparency=1,AnchorPoint=ab(.5,.5),Visible=false,ZIndex=1},m)
local o=a("UIScale",{Scale=1},n)
bl(n,22,"ShadowTransparency",0)
local p=a("Frame",{Name="Main",Size=ag(1,1),ClipsDescendants=true,ZIndex=1},n)
local q=b9(p,k,50,true)
local r=a("Frame",{Name="Sheen",Size=d(1,0,.55,0),BackgroundColor3=aq(1,1,1),BorderSizePixel=0,ZIndex=2},p)
local s=al(r,k)
f(a("UIGradient",{Rotation=90},r),{Transparency=cu})
i.ScreenGui,i.Holder,i.Scale,i.Main=m,n,o,p
local t=a("Frame",{Name="Overlay",BackgroundTransparency=1,Size=ag(1,1),ZIndex=150},n)
local u=a("TextButton",{Name="Scrim",Text="",AutoButtonColor=false,BackgroundTransparency=1,Position=b(-4000,-4000),Size=d(1,8000,1,8000),Visible=false,ZIndex=1},t)
i.Overlay=t
local v
function i:OpenPopup(w,x,y)
if v then
i:ClosePopup()end
w.ZIndex=10
w.Parent=t
if not w:FindFirstChild"PopupCatcher"then
a("TextButton",{Name="PopupCatcher",Text="",AutoButtonColor=false,BackgroundTransparency=1,Size=ag(1,1),ZIndex=0},w)end
u.Visible=true
v={Frame=w,OnClose=x,Stays=y}end
function i:ClosePopup()
local w=v
if not w then
return end
v=nil
u.Visible=false
if w.OnClose then
w.OnClose()else
w.Frame:Destroy()end end
local function w()
if v and not v.Stays then
i:ClosePopup()end end
u.MouseButton1Click:Connect(w)
u.MouseButton2Click:Connect(w)
function i:ToLocal(x)
return(x-n.AbsolutePosition)/o.Scale end
local function x()
local y=i:ToLocal(m.AbsolutePosition)
local z=y+aX()/o.Scale
return ad(0,y.X),ad(0,y.Y),ai(n.Size.X.Offset,z.X),ai(n.Size.Y.Offset,z.Y)end
function i:PlacePopup(y,z,A,B,C)
local D=i:ToLocal(z.AbsolutePosition)
local E=z.AbsoluteSize/o.Scale
local F=y.Size.X.Offset
local G,H,I,J=x()
if C and J-ad(H,aa.PageHeaderHeight)>=B+16 then
H=ad(H,aa.PageHeaderHeight)end
local K=F>=E.X-1 and D.X or(D.X+E.X-F)
K=ai(ae(K,G+8,ad(G+8,I-F-8)),ad(I,F+16)-F-8)
local L=D.Y+E.Y+A
if L+B>J-8 and D.Y-A-B>H+8 then
y.AnchorPoint=ab(0,1)
y.Position=b(K,ad(H+B+8,ai(D.Y-A,J-8)))else
y.AnchorPoint=ab(0,0)
y.Position=b(K,ai(ae(L,H+8,ad(H+8,J-B-8)),ad(J,B+16)-B-8))end end
local y,z,A,B
local function C()
y=a("Frame",{Name="Tooltip",Size=b(0,0),AutomaticSize=Enum.AutomaticSize.XY,Visible=false,ZIndex=50},t)
local D=bm(y,8,20)
D.Edge.Position,D.Edge.Size=b(-9,-6),d(1,18,1,12)
D.Specular.Position=d(.5,0,0,-5)
a("UIPadding",{PaddingTop=ap(0,6),PaddingBottom=ap(0,6),PaddingLeft=ap(0,9),PaddingRight=ap(0,9)},y)
z=f(ao(y,{FontFace=at,TextSize=12,TextWrapped=true,TextTruncate=Enum.TextTruncate.None,AutomaticSize=Enum.AutomaticSize.Y,ZIndex=51}),{TextColor3="TextSecondary"})
A=a("UIScale",{Scale=1},y)
B=cx{{y,"BackgroundTransparency","PopupClear"},{D.Border,"Transparency","BorderTransparency"},{D.Specular,"BackgroundTransparency"},{D.Edge,"ImageTransparency","EdgeTransparency"},{z,"TextTransparency"}}end
local D,E,F=nil,0,0
function i:ShowTooltip(G,H)
D=G
E+=1
local I=E
as(os.clock()-F<.3 and.05 or.35,function()
if I~=E or D~=G or not G.Parent or next(bR)then
return end
if v and not G:IsDescendantOf(v.Frame)then
return end
if not y then
C()end
z.Text=H
z.Size=b(ai(240,aE(H,12,Enum.Font.GothamMedium)*1.05+2),0)
local J=i:ToLocal(G.AbsolutePosition)
local K=G.AbsoluteSize/o.Scale
local L,M,N,O=x()
local P=J.Y+K.Y+6
local Q=P+44>O+60
y.AnchorPoint=ab(0,Q and 1 or 0)
y.Position=b(ae(J.X,L+8,ad(L+8,N-260)),Q and J.Y-6 or P)
if not y.Visible then
A.Scale=.92
B(0)end
y.Visible=true
B(1,h.Hover)
ac(A,h.Enter,{Scale=1})end)end
function i:HideTooltip(G)
if G and G~=D then
return end
D=nil
E+=1
if not y or not y.Visible then
return end
local H=E
F=os.clock()
B(0,h.Exit)
ac(A,h.Exit,{Scale=.95})
as(h.Exit.Time,function()
if H==E then
y.Visible=false end end)end
return m,n,o,p,q,s end
function g:CreateWindow(i)
i=aW(da,i)
self.CornerRadius=i.CornerRadius
self.NotifySide=i.NotifySide
self.ShowCustomCursor=i.ShowCustomCursor
self.ToggleKeybind=i.ToggleKeybind
cU(self,i.Theme)
i.OwnCornerRadius=i.CornerRadius
i.CornerRadius=c.Current.set.WindowCorner or i.CornerRadius
self.CornerRadius=i.CornerRadius
local j={AlwaysOnTop=i.AlwaysOnTop,Tabs={},ActiveTab=nil,OnTabOrderChanged=nil,OnThemeChanged=nil}
local k={Info=i,Window=j,Found={}}
self.Window=j
local l=b8()
local m=g.IsMobile and ai(l.X,l.Y)<600
k.Phone,k.Shape=m,m and(l.X>l.Y and"side"or"up")or"desk"
if m then
aa.SidebarWidth,aa.HeaderButton,aa.PageHeaderHeight,aa.FooterHeight,aa.PagePadding=172,36,48,0,10
aa.HeaderReserve=8+aa.HeaderButtons*aa.HeaderButton+8 end
local n=b8()
local o=ab(i.Size.X.Scale*n.X+i.Size.X.Offset,i.Size.Y.Scale*n.Y+i.Size.Y.Offset)
o=ab(ad(o.X,aa.MinWindow.X),ad(o.Y,aa.MinWindow.Y))
local p,q,r,s,t,u=cV(k,"Window",i.CornerRadius,i.AlwaysOnTop)
self.ScreenGui=p
q.Position=i.Center and ag(.5,.5)or(i.Position+b(o.X/2,o.Y/2))
q.Size=b(o.X,o.Y)
local v=a("Frame",{Name="BrandHeader",BackgroundTransparency=1,Position=b(aa.SidebarInset+8,14),Size=d(0,aa.SidebarWidth-aa.SidebarInset*2-8,0,aa.BrandHeight-14),ZIndex=6},s)
local w=i.Brand~=""
local x=f(ao(v,{Name="Title",Text=i.Title~=""and i.Title or"FishyUI",TextSize=16,AnchorPoint=ab(0,.5),Position=d(0,0,.5,w and-8 or 0),Size=d(1,0,0,20),ZIndex=6}),{TextColor3="TextPrimary"})
if w then
f(ao(v,{Name="Brand",Text=i.Brand,FontFace=at,TextSize=11,AnchorPoint=ab(0,.5),Position=d(0,0,.5,10),Size=d(1,0,0,14),ZIndex=6}),{TextColor3="TextMuted"})end
local y=aa.BrandHeight+12
local z=a("ScrollingFrame",{Name="Sidebar",BackgroundTransparency=1,BorderSizePixel=0,Position=b(aa.SidebarInset,y),Size=d(0,aa.SidebarWidth-aa.SidebarInset*2,1,-(y+aa.FooterHeight+6)),CanvasSize=d(),ScrollBarThickness=0,ScrollingDirection=Enum.ScrollingDirection.Y,ZIndex=5},s)
local A=f(a("Frame",{Name="SidePlate",Position=b(8,8),Size=d(0,aa.SidebarWidth-12,1,-16),BorderSizePixel=0,ZIndex=1},s),{BackgroundColor3=cG"Sidebar",BackgroundTransparency=function()
return c.Painted.Sidebar and.2 or 1-e.CardFill*.84 end})
an.Corner(A,10,"CardCorner",12)
f(a("UIGradient",{},A),aV("Sidebar",90))
local B=a("Frame",{Name="Content",BackgroundTransparency=1,Position=b(aa.SidebarWidth,0),Size=d(1,-aa.SidebarWidth,1,-aa.FooterHeight),ClipsDescendants=true,ZIndex=5},s)
local C=a("Frame",{Name="DragLayer",BackgroundTransparency=1,Size=ag(1,1),ZIndex=100},q)
k.Sidebar,k.Content,k.DragLayer=z,B,C
local D=f(ao(s,{Name="Footer",Text=i.Footer,FontFace=at,TextSize=11,AnchorPoint=ab(0,1),Visible=not m,ZIndex=15}),{TextColor3="TextMuted"})
local function E()
if m then
return end
local F=aa.SidebarWidth-aa.SidebarInset*2-12
local G=aE(D.Text,11,Enum.Font.GothamMedium)<=F
D.TextXAlignment=G and am.Left or am.Center
D.Position=G and d(0,aa.SidebarInset+8,1,-14)or d(0,aa.SidebarWidth,1,0)
D.Size=G and b(F,18)or d(1,-aa.SidebarWidth-30,0,aa.FooterHeight)
B.Size=d(1,-aa.SidebarWidth,1,G and-8 or-aa.FooterHeight)end
E()
local F=a("TextButton",{Name="ResizeGrip",Text="",AutoButtonColor=false,BackgroundTransparency=1,AnchorPoint=ab(1,1),Position=d(1,-5,1,-5),Size=b(aa.ResizeGrip,aa.ResizeGrip),Visible=not m,ZIndex=25},s)
local G={}
for H,I in ipairs{{center=ab(9.5,9.5),size=ab(9,1.5),rotation=45},{center=ab(10.75,13),size=ab(5,1.5),rotation=0},{center=ab(13,10.75),size=ab(1.5,5),rotation=0}}do
aj(G,f(a("Frame",{AnchorPoint=ab(.5,.5),Position=b(I.center.X,I.center.Y),Size=b(I.size.X,I.size.Y),Rotation=I.rotation,BackgroundTransparency=.35,BorderSizePixel=0,ZIndex=26},F),{BackgroundColor3="Glyph"}))end
local H
local function I(J)
for K,L in ipairs(G)do
ac(L,h.Hover,{BackgroundColor3=J and e.Accent or e.Glyph,BackgroundTransparency=J and 0 or.35})end end
F.MouseEnter:Connect(function()
I(true)end)
F.MouseLeave:Connect(function()
if not H then
I(false)end end)
F.InputBegan:Connect(function(J)
if not aJ(J)or k.Customizing then
return end
H=true
I(true)
local K,L,M,N=J.Position,q.Position,q.Size.X.Offset,q.Size.Y.Offset
aM(J,function(O)
local P=r.Scale
local Q=aX()
local R=O-K
local S=ae(M+R.X/P,aa.MinWindow.X,ad(aa.MinWindow.X,Q.X*aa.ViewportFill/P))
local T=ae(N+R.Y/P,aa.MinWindow.Y,ad(aa.MinWindow.Y,Q.Y*aa.ViewportFill/P))
q.Size=b(S,T)
q.Position=k.KeepInReach(d(L.X.Scale,L.X.Offset+(S-M)*P/2,L.Y.Scale,L.Y.Offset+(T-N)*P/2),P)end,function()
H=false
I(false)end)end)
local function J(K)
local L,M=aX(),q.Size
return(aa.HeaderReserve+aa.Grip-M.X.Offset)*K,L.X-(aa.SidebarInset+8+aa.Grip)*K,m and 6 or ae(L.Y-M.Y.Offset*K,0,cE()),L.Y-(v.Position.Y.Offset+30)*K end
local function K(L,M)
local N=aX()
return L.X.Scale*N.X+L.X.Offset-q.Size.X.Offset*M/2,L.Y.Scale*N.Y+L.Y.Offset-q.Size.Y.Offset*M/2 end
function k.KeepInReach(L,M)
local N,O=K(L,M)
local P,Q,R,S=J(M)
return L+b(ad(P,ai(N,Q))-N,ad(R,ai(O,S))-O)end
local L={Whole=true,x=0,y=0,vx=0,vy=0}
local function M(N,O,P)
L.x,L.y,L.vx,L.vy=q.Position.X.Offset,q.Position.Y.Offset,O.X,O.Y
L.to,L.stiffness,L.seen=N,P,q.Position
ak.Wake(L)end
function L:Step(N)
if q.Position~=self.seen then
return false end
local O=self.to
self.x,self.vx=ak.Solve(self.x,self.vx,O.X.Offset,self.stiffness,1,N)
self.y,self.vy=ak.Solve(self.y,self.vy,O.Y.Offset,self.stiffness,1,N)
local P=ah(self.x-O.X.Offset)+ah(self.y-O.Y.Offset)>.4 or ah(self.vx)+ah(self.vy)>6
self.seen=P and d(O.X.Scale,af(self.x+.5),O.Y.Scale,af(self.y+.5))or O
q.Position=self.seen
return P end
local function N(O,P)
return P*(1-math.exp(-O/(P*2.5)))end
local O
local function P(Q,R)
local S=K(q.Position,r.Scale)
local T,U=J(r.Scale)
if S<T-12 or S>U+12 then
if j.ActiveTab then
return k.EnterPill(S<T and"Left"or"Right",Q)end end
R=ab(ae(R.X,-750,750),ae(R.Y,-750,750))
local V=k.KeepInReach(q.Position+b(R.X*.08,R.Y*.08),r.Scale)
V=d(V.X.Scale,af(V.X.Offset+.5),V.Y.Scale,af(V.Y.Offset+.5))
O,k.RestAt=V,V
M(V,R,au.Glide)end
function k:BindDrag(Q)
Q.InputBegan:Connect(function(R)
if not aJ(R)or k.Customizing then
return end
if k.Shape=="up"then
return k.PullSheet(R)end
if k.GoingHome then
k.GoingHome:Cancel()end
L.seen=nil
local S,T=R.Position,q.Position
local U,V=K(T,r.Scale)
local W,X,Y,Z=J(r.Scale)
Y,Z=ai(Y,V)-V,ad(Z,V)-V
local _=false
aM(R,function(db)
local dc=db-S
_=_ or dc.Magnitude>2
local dd=ae(dc.Y,Y,Z)
dd+=math.sign(dc.Y-dd)*N(ah(dc.Y-dd),24)
q.Position=T+b(dc.X,dd)end,function(db)
if _ then
P(T,db)end end)end)end
v.Active=true
k:BindDrag(v)
local Q,R=1,nil
function k.PullSheet(S)
L.seen=nil
local T=k.RestAt or q.Position
local U,V=S.Position.Y-q.Position.Y.Offset+T.Y.Offset,0
aM(S,function(W)
V=W.Y-U
q.Position=T+b(0,V>0 and V or-N(-V,10))end,function(W)
if W.Y>-200 and(V>90 or V>12 and W.Y>700)then
k.AfterPour=function()
q.Position=T end
g:Toggle(false)elseif V~=0 then
M(T,W,au.Move)end end)end
function k.Arrange()
if not m then
return end
local S=aX()
local T=S.Y>S.X
local U=T and"up"or"side"
if T then
Q=ae((S.X-12)/322,1,1.25)
local V=ai(S.Y*.72,640)
q.Size=b(af((S.X-12)/Q),af(V/Q))
q.Position=d(.5,0,1,-af(V/2)-4)else
Q=ae((S.X-16)/636,1,1.25)
local V,W=ai(S.X-16,820),S.Y-12
q.Size=b(af(V/Q),af(W/Q))
q.Position=O and k.KeepInReach(O,k:FitScale())or ag(.5,.5)end
k.RestAt=q.Position
r.Scale=k:FitScale()
k.Shape=U
v.Visible=not T
local V=0
if T then
local W=60
z.Position,z.Size=d(0,10,1,-W-4),d(1,-20,0,W-4)
z.ScrollingDirection=Enum.ScrollingDirection.X
A.Position,A.Size=d(0,6,1,-W-6),d(1,-12,0,W)
B.Position,B.Size=b(0,8),d(1,0,1,-W-18)
if not R then
R=f(a("Frame",{Name="Grabber",AnchorPoint=ab(.5,0),Position=d(.5,0,0,6),Size=b(34,4),BackgroundTransparency=.5,BorderSizePixel=0,ZIndex=22},s),{BackgroundColor3="Rim"})
al(R,2)end else
local W=bs.TopbarInset
local X,Y=(S.X-q.Size.X.Offset*Q)/2,6
local Z=if W.Min.X>X+20 then ad(0,(W.Max.Y-Y)/Q-8)else 0
local _=aa.BrandHeight+2+Z
v.Position=b(aa.SidebarInset+8,10+Z)
z.Position,z.Size=b(aa.SidebarInset,_),d(0,aa.SidebarWidth-aa.SidebarInset*2,1,-_-14)
z.ScrollingDirection=Enum.ScrollingDirection.Y
A.Position,A.Size=b(8,8),d(0,aa.SidebarWidth-12,1,-16)
B.Position,B.Size=b(aa.SidebarWidth,0),d(1,-aa.SidebarWidth,1,0)
V=ad(0,math.ceil((W.Min.X-X)/Q)-aa.SidebarWidth-aa.PagePadding)end
k.TitleIndent=V
if R then
R.Visible=T end
for W,X in ipairs{k.MinimizeButton,k.CustomizeButton,k.SearchButton}do
X.Position=d(1,X.Position.X.Offset,0,T and 14 or 6)end
k.HeaderKey.Position=d(1,-10,0,T and 17 or 9)
if k.ArrangeTabs then
k.ArrangeTabs()end end
local S=f(a("Frame",{Name="HeaderKey",AnchorPoint=ab(1,0),Position=d(1,m and-10 or-14,0,14),Size=b(aa.HeaderButtons*aa.HeaderButton-(m and 4 or 0),30),BackgroundTransparency=.88,BorderSizePixel=0,ZIndex=19},s),{BackgroundColor3="LensTint"})
al(S,10)
f(a("UIStroke",{Transparency=.7},S),{Color="Rim"})
for T=1,aa.HeaderButtons-1 do
f(a("Frame",{Name="Split",Position=d(T/aa.HeaderButtons,0,0,8),Size=d(0,1,1,-16),BackgroundTransparency=.8,BorderSizePixel=0,ZIndex=20},S),{BackgroundColor3="Rim"})end
k.HeaderKey=S
local T=ce(s,"Minimize",m and-8 or-14)
local U=f(a("Frame",{Name="Bar",AnchorPoint=ab(.5,.5),Position=ag(.5,.5),Size=b(11,2),BorderSizePixel=0,ZIndex=21},T),{BackgroundColor3="TextPrimary"})
al(U,1)
T.MouseEnter:Connect(function()
ac(U,h.Hover,{Size=b(13,2)})end)
T.MouseLeave:Connect(function()
ac(U,h.Leave,{Size=b(11,2)})end)
T.MouseButton1Click:Connect(function()
g:Toggle(false)end)
local V=ce(s,"Customize",(m and-8 or-14)-aa.HeaderButton)
c9(V,21)
V.MouseButton1Click:Connect(function()
g:OpenCustomize()end)
local W=ce(s,"Search",(m and-8 or-14)-aa.HeaderButton*2)
local X=aO(W,"search",nil,15,21)
if X then
X.Position=ag(.5,.5)
f(X,{ImageColor3="TextPrimary"})end
k.MinimizeButton,k.CustomizeButton,k.SearchButton=T,V,W
function k:OnThemeChanged()end
setmetatable(self,{__index=function(Y,Z)
if Z~="KeybindFrame"or Y.Unloaded then
return nil end
Y.KeybindFrame=cP(p)
return rawget(Y,"KeybindFrame")end})
function k:FitScale()
if m then
return Q*g.DPIScale end
local Y=aX()
local Z=q.Size
local _=ai(1,Y.X*aa.ViewportFill/Z.X.Offset,Y.Y*aa.ViewportFill/Z.Y.Offset)
return ad(.4,_)*g.DPIScale end
function j:_rescale()
k.Arrange()
if k.Customizing then
return k.Customizing.Place(true)end
r.Scale=k:FitScale()
if not m then
q.Position=k.KeepInReach(q.Position,r.Scale)end end
av.Start()
cR(k)
cS(k)
cT(k,W)
cr(k)
k.Pods={}
k.OpenAttachments=function()end
k.PinControl=function()end
cQ(k)
k.OpenCursors=function()end
bv,bw=nil,nil
bT(p)
k.Arrange()
local function Y()
bv,bw=nil,nil
j:_rescale()end
local Z=bt.CurrentCamera
if Z then
g:GiveSignal(Z:GetPropertyChangedSignal"ViewportSize":Connect(function()
Y()
if k.OnViewportChanged then
k.OnViewportChanged()end end))end
g:GiveSignal(p:GetPropertyChangedSignal"AbsoluteSize":Connect(Y))
if m then
g:GiveSignal(bs:GetPropertyChangedSignal"TopbarInset":Connect(Y))end
g:GiveSignal(aG.InputBegan:Connect(function(_)
if not g.PlayerActed and q.Visible and aJ(_)then
local db,dc,dd=_.Position,q.AbsolutePosition,q.AbsoluteSize
g.PlayerActed=db.X>=dc.X and db.Y>=dc.Y and db.X<=dc.X+dd.X and db.Y<=dc.Y+dd.Y end
if aG:GetFocusedTextBox()then
return end
if _.KeyCode==Enum.KeyCode.F and aG:IsKeyDown(Enum.KeyCode.LeftControl)then
k:OpenSearch()end
local db=cZ(g.ToggleKeybind)
if db and _.KeyCode==db and not k.Listening then
g:Toggle()end end))
function j:SetCornerRadius(_)
g.CornerRadius=_
t.Corner.CornerRadius=ap(0,_)
t.Specular.Size=d(1,-_*4,0,1)
t.Edge.SliceScale=ad(_,1)/aa.SliceBaseRadius
u.CornerRadius=ap(0,_)
if k.Customizing then
k.Customizing.Corner(_)end end
function j:SetFooter(_)
D.Text=_
E()end
function j:SetTitle(_)
x.Text=_
k.RetitlePill(_)end
function j:SetAlwaysOnTop(_)
j.AlwaysOnTop=_
p.DisplayOrder=_ and 1000 or 100 end
j._W=k
j.Holder=q
j.Main=s
function j:ShowSetup(_)
if _ then
_()else
g:Toggle(true)end end
if i.AutoShow then
g:Toggle(true)end
return j end
cR=function(i)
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
return 1-(1-cd())*.6 end
local s=a("Frame",{Name="Indicator",BackgroundTransparency=1,Position=b(1,0),Size=d(1,-2,0,aa.TabHeight-2),Visible=false,ZIndex=6},k)
local t=bf(s,11,6,true)
bC(t,7,28,28).Position=d(0,aa.RailX-1,.5,0)
local u=c.Grain(t,7,78,30,424,aL(0,1,.3,.9,1,.3),{ImageColor3="Accent",ImageTransparency=function()
return c.Faint(.25)end})
if u then
u.AnchorPoint=ab(1,.5)
u.Position=d(1,i.Phone and-6 or-30,.5,0)end
local v=bo(s,t,bN.TabLens)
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
y=bo(A,w,bN.Slot)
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
self.at,self.speed=ak.Solve(self.at,self.speed,self.to,au.Move,1,F)
self.drawer,self.pace=ak.Solve(self.drawer,self.pace,self.drawerTo,260,1,F)
if ah(self.at-self.to)+ah(self.drawer-self.drawerTo)>.3 or ah(self.speed)+ah(self.pace)>6 then
return true end
self.at,self.speed,self.drawer,self.pace=self.to,0,self.drawerTo,0
return false end
local F=aD()
function E:Render()
if p and p.tab==D then
return end
local G=af(self.at+.5)
if i.Shape=="up"then
return F(D.Entry,"Position",b(G,0))end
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
F=aD()end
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
k.CanvasSize=b(K*F,0)
D=K*F
local L=table.find(I or j.Tabs,j.ActiveTab)
if not L then
return end
if not E then
E=bC(k,5,44,27)end
E.Visible=true
local M={Position=b(af((L-.5)*F),18)}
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
k.CanvasSize=b(0,L)end
if I then
v:Wake(.7)else
v:Snap()end end
local function I(J,K)
local L=J==j.ActiveTab
local function M(N,O,P)
if not K or N[O]~=P then
ac(N,h.Hover,{[O]=P})end end
M(J.Label,"TextColor3",L and e.TextPrimary or e.TextSecondary)
J.Label.FontFace=L and aw.Bold or aw.Medium
M(J.Mark,J.MarkColor,L and aF()or e.Glyph)
if J.MarkTile then
M(J.MarkTile,"BackgroundTransparency",L and 1 or.9)end
for N,O in ipairs(J.ChevronParts)do
M(O,J.ChevronColor,L and e.TextSecondary or e.TextMuted)end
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
P.Position=b(aa.SubLabelX+8,0)
as(.06+N*.035,function()
if L.EffectToken~=M then
return end
ac(P,h.Enter,{TextTransparency=0,Position=b(aa.SubLabelX,0)})end)end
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
ac(O.Label,h.Exit,{TextTransparency=1,Position=b(aa.SubLabelX,0)})end end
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
self.at,self.speed=ak.Solve(self.at,self.speed,0,au.Move,1,O)
self.lag,self.lagSpeed=ak.Solve(self.lag,self.lagSpeed,0,au.Glide,1,O)
if ah(self.at)>.4 or self.lag>.01 or ah(self.speed)>8 then
return true end
self.at,self.speed,self.lag,self.lagSpeed=0,0,0,0
return false end
function M:Place(O,P,Q,R)
O.Page.Position=self.flat and b(P,0)or b(0,P)
if self.flat or i.Phone or not O.Left or not Q then
return end
O.Left.Position,O.Right.Position=b(0,Q),d(.5,aa.ColumnGap/2,0,R)end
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
ac(S.Label,h.Hover,{TextColor3=e.TextMuted})end
P.Bead:SetTarget(B(Q.Index))
if R then
Q.Label.TextColor3=e.TextPrimary
P.Bead:Snap()else
ac(Q.Label,h.Hover,{TextColor3=e.TextPrimary})end end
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
self.x,self.vx=ak.Solve(self.x,self.vx,Y.X,au.Move,1,U)
self.y,self.vy=ak.Solve(self.y,self.vy,Y.Y,au.Move,1,U)
if ah(Y.X-self.x)+ah(Y.Y-self.y)>.4 or ah(self.vx)+ah(self.vy)>8 then
return true end
V.releasing()
return false end
self.x,self.y=V.start.X+V.dx,V.start.Y+V.dy
local Y=k.Position
local Z=X and i.Holder.Size.X.Offset+k.Size.X.Offset or i.Holder.Size.Y.Offset+k.Size.Y.Offset
local _=X and self.x-Y.X.Offset or self.y-Y.Y.Offset
local db,dc=X and F or aa.TabHeight,ad(0,(D or 0)-Z)
local dd=if _<16 then _-16 elseif _+db>Z-16 then _+db-Z+16 else 0
local de=P()
local df=ae(de+ae(dd*12,-520,520)*U,0,dc)
local dg=dd~=0 and ah(df-de)>.01
if dg then
k.CanvasPosition=(X and ab(df,0)or ab(0,df))*n.Scale end
local dh=X and ah(V.dy)>90 or not X and self.x-Y.X.Offset>o*.75
local di=q(V.first,W)
local dj=dh and V.slot0 or S(_+df,di)
if dj~=V.slot then
V.slot=dj
aj(di,dj,W)
V.order=di
H(true,di)
ar"Tick"end
return dg end
function T:Render()
if not p then
return end
p.tab.Entry.Position=b(af(self.x+p.width/2+.5),af(self.y+.5))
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
V.Entry.Size=b(Z,W and i.Holder.Size.Y.Offset*k.Size.Y.Scale+k.Size.Y.Offset or aa.TabHeight)
V.Drawer.Size=d(1,0,0,0)
V.Entry.Position=b(Y.X+Z/2,Y.Y)
V.EntryScale=V.EntryScale or a("UIScale",{Scale=1},V.Entry)
V.LiftShadow=V.LiftShadow or bl(V.Entry,14,1,8)
ac(V.EntryScale,h.Enter,{Scale=aa.LiftScale})
ac(V.LiftShadow,h.Enter,{ImageTransparency=.35})
V.LiftRim=V.LiftRim or f(a("UIStroke",{ApplyStrokeMode=Enum.ApplyStrokeMode.Border,Transparency=1},V.Button),{Color="Rim"})
ac(V.LiftRim,h.Enter,{Transparency=.35})
ac(V.Label,h.Hover,{TextColor3=e.TextPrimary})
ac(V.Mark,h.Hover,{[V.MarkColor]=e.Accent})
V.Button.BackgroundColor3=bd(.3)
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
local function db()
if p~=Z then
return end
p=nil
local dc=Z.order~=j.Tabs
if dc then
dc=false
for dd,de in ipairs(Z.order)do
dc=dc or j.Tabs[dd]~=de end end
j.Tabs=Z.order
_.Entry.Parent,_.Entry.AnchorPoint=k,i.Shape=="up"and Vector2.zero or ab(.5,0)
_.Mover:Fresh()
_.Mover:Go(_.SlotY,0)
_.Mover:Render()
ac(_.EntryScale,h.Move,{Scale=1})
ac(_.LiftShadow,h.Move,{ImageTransparency=1})
ac(_.Button,h.Move,{BackgroundTransparency=1}).Completed:Connect(function()
if not(p and p.tab==_)then
_.Button.BackgroundColor3=e.LensTint end end)
ac(_.LiftRim,h.Move,{Transparency=1})
R(false)
k.ScrollingEnabled=true
if Z.wasOpen and j.ActiveTab==_ and#_.Sections>0 then
_.Open=true
K(_)end
H(not W)
J()
if not dc then
return end
local dd=j:GetTabOrder()
if j.OnTabOrderChanged then
return task.spawn(j.OnTabOrderChanged,dd)end
ay.TabOrder[i.Info.Title]=dd
bg()end
if W then
return db()end
if Z.releasing then
return end
Z.releasing=db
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
if not g.Unloaded and not j.OnTabOrderChanged and not j.Ordered then
j:_order(Y)end end)end
function j:AddTab(Y,Z,_)
if typeof(Y)=="table"then
Z,_,Y=Y.Icon,Y.Description,Y.Name end
local db=bZ(i)
db.Name=Y
local dc=setmetatable({Name=Y,Description=_,Sections={},Open=false,EffectToken=0,SlotY=0,CardOrder=0},db.Meta)
dc.Host=db
local function dd()
return j.ActiveTab==dc end
local de=a("Frame",{Name="Tab_"..Y,AnchorPoint=ab(.5,0),BackgroundTransparency=1,Size=d(1,0,0,aa.TabHeight),ZIndex=10},k)
local df=f(a("TextButton",{Name="Button",Text="",AutoButtonColor=false,BackgroundTransparency=1,BorderSizePixel=0,Size=d(1,0,0,aa.TabHeight),ZIndex=10},de),{BackgroundColor3="LensTint"})
al(df,aa.TabRadius)
local dg=df
local function dh()
return dd()and aF()or e.Glyph end
local di,dj=bP(Z),nil
if not di then
dj=bp(Z,Y)
di=dj and aZ()end
if di then
dc.IconImage=f(a("ImageLabel",{Name="Icon",AnchorPoint=ab(.5,.5),Position=d(0,aa.RailX,.5,0),Size=b(aa.IconSize+2,aa.IconSize+2),BackgroundTransparency=1,Image=di,ImageRectOffset=dj or Vector2.zero,ImageRectSize=dj and ab(aA,aA)or Vector2.zero,ScaleType=Enum.ScaleType.Fit,ZIndex=11},df),{ImageColor3=dh})
dc.Mark,dc.MarkColor=dc.IconImage,"ImageColor3"else
dc.MarkTile=f(a("Frame",{Name="Icon",AnchorPoint=ab(.5,.5),Position=d(0,aa.RailX,.5,0),Size=b(22,22),BorderSizePixel=0,ZIndex=11},df),{BackgroundColor3="LensTint",BackgroundTransparency=function()
return dd()and 1 or.9 end})
al(dc.MarkTile,7)
dc.Mark,dc.MarkColor=f(ao(dc.MarkTile,{Text=c.Initial(Y),TextSize=12,TextXAlignment=am.Center,TextTruncate=Enum.TextTruncate.None,Size=ag(1,1),ZIndex=12},true),{TextColor3=dh}),"TextColor3"end
dc.Label=f(ao(df,{Name="Label",Text=Y,TextSize=14,Position=b(aa.IconX+aa.IconSize+12,0),Size=d(1,-(aa.IconX+aa.IconSize+12+28),1,0),ZIndex=11}),{TextColor3=function()
return dd()and e.TextPrimary or e.TextSecondary end,FontFace=function()
return dd()and aw.Bold or aw.Medium end})
dc.Fold,dc.Chevron,dc.ChevronParts,dc.ChevronColor=bY(df,11,function()
return dd()and e.TextSecondary or e.TextMuted end)
dc.Chevron.Visible=false
local dk=a("Frame",{Name="Drawer",BackgroundTransparency=1,ClipsDescendants=true,Position=b(0,aa.TabHeight),Size=d(1,0,0,0),ZIndex=10},de)
dc.Entry,dc.Button,dc.Hover,dc.Drawer=de,df,dg,dk
local dl,dm,dn,dp
local dq=0
if i.Phone then
_=nil end
db:Mount(function()
dl=a("Frame",{Name="Page_"..Y,BackgroundTransparency=1,Size=ag(1,1),Visible=j.ActiveTab==dc,ZIndex=5})
local dr=a("Frame",{Name="Header",BackgroundTransparency=1,Active=true,Size=d(1,0,0,aa.PageHeaderHeight),ZIndex=5},dl)
i:BindDrag(dr)
dc.PageTitle=f(ao(dr,{Name="Title",Text=Y,TextSize=20,Position=b(aa.PagePadding+4,_ and 12 or 0),Size=d(1,-(aa.PagePadding+aa.HeaderReserve),0,_ and 24 or aa.PageHeaderHeight),ZIndex=6}),{TextColor3="TextPrimary"})
if i.Phone then
i.PlaceTitle(dc)end
if _ then
f(ao(dr,{Text=_,FontFace=at,TextSize=12,Position=b(aa.PagePadding+4,36),Size=d(1,-(aa.PagePadding+aa.HeaderReserve),0,16),ZIndex=6}),{TextColor3="TextMuted"})end
dm=a("ScrollingFrame",{Name="Scroller",BackgroundTransparency=1,BorderSizePixel=0,Position=b(0,aa.PageHeaderHeight),Size=d(1,-4,1,-aa.PageHeaderHeight),CanvasSize=d(),AutomaticCanvasSize=Enum.AutomaticSize.Y,ScrollBarThickness=3,ScrollBarImageTransparency=.6,ScrollingDirection=Enum.ScrollingDirection.Y,ZIndex=5},dl)
f(dm,{ScrollBarImageColor3="Glyph"})
a("UIPadding",{PaddingTop=ap(0,2),PaddingBottom=ap(0,aa.PagePadding),PaddingLeft=ap(0,aa.PagePadding),PaddingRight=ap(0,aa.PagePadding-4)},dm)
a("UIListLayout",{Padding=ap(0,aa.ColumnGap),SortOrder=Enum.SortOrder.LayoutOrder},dm)
local ds=a("Frame",{Name="Columns",BackgroundTransparency=1,Size=d(1,0,0,0),AutomaticSize=Enum.AutomaticSize.Y,LayoutOrder=2},dm)
local function dt(du)
local dv=a("Frame",{Name=du,BackgroundTransparency=1,Position=d(du=="Left"and 0 or.5,du=="Left"and 0 or aa.ColumnGap/2,0,0),Size=d(.5,-aa.ColumnGap/2,0,0),AutomaticSize=Enum.AutomaticSize.Y},ds)
a("UIListLayout",{Padding=ap(0,aa.ColumnGap),SortOrder=Enum.SortOrder.LayoutOrder},dv)
return dv end
dn,dp=dt"Left",dt"Right"
dc.Columns,dc.Left,dc.Right=ds,dn,dp
if i.Phone then
i.ArrangeColumns(dc)end
dc.Page,dc.Scroller=dl,dm
dm:GetPropertyChangedSignal"CanvasPosition":Connect(function()
if os.clock()<dq or#dc.Sections==0 then
return end
local du,dv=dm.AbsolutePosition.Y,n.Scale
local dw=dc.Sections[1]
local dx=dw.Box.Card.AbsolutePosition.Y
for dy,dz in ipairs(dc.Sections)do
local dA=if dz==dc.Sections[1]then dx else dz.Box.Card.AbsolutePosition.Y
if(dA-du)/dv<=48 and dA>=dx then
dw,dx=dz,dA end end
O(dc,dw,false)end)end)
db.Attach=function()
dl.Parent=l end
local function dr(ds)
local dt=ds.Box.Card.AbsolutePosition.Y-dm.AbsolutePosition.Y+dm.CanvasPosition.Y-2*n.Scale
local du=ad(0,dm.AbsoluteCanvasSize.Y-dm.AbsoluteSize.Y)
dq=os.clock()+h.Move.Time+.05
ac(dm,h.Move,{CanvasPosition=ab(0,ae(dt,0,du))})end
function dc:_reveal(ds,dt)
if not ds or not dm then
return end
local du,dv=ds.AbsolutePosition.Y-dm.AbsolutePosition.Y,dm.AbsoluteSize.Y
local dw=ad(0,dm.AbsoluteCanvasSize.Y-dv)
if du<0 or du+ds.AbsoluteSize.Y>dv then
ac(dm,h.Move,{CanvasPosition=ab(0,ae(dm.CanvasPosition.Y+du-dv*.3,0,dw))})end
if not dt then
return end
local dx=a("Frame",{Name="Mark",BackgroundTransparency=1,Position=b(-6,-3),Size=d(1,12,1,6),ZIndex=9},ds)
al(dx,8)
local dy=f(a("UIStroke",{Thickness=1.5,Transparency=1},dx),{Color="Accent"})
ac(dy,h.Enter,{Transparency=.1})
as(1.2,function()
ac(dy,h.Move,{Transparency=1})end)
as(1.2+h.Move.Time,function()
dx:Destroy()end)end
function dc:Show()
if p then
return end
i:ClosePopup()
i:HideTooltip()
if j.ActiveTab==dc then
if#dc.Sections>0 and not i.Phone then
dc.Open=not dc.Open
if dc.Open then
K(dc)else
L(dc)end
H(true)end
return end
local ds=j.ActiveTab
aB.Release()
if ds and ds.Host.Built then
ds.Tall=aa.PageHeaderHeight+ds.Scroller.AbsoluteCanvasSize.Y/n.Scale+10 end
db.Scope.hidden=false
db:Build()
cC(db.Scope)
db:CatchUp()
j.ActiveTab=dc
ar"Tab"
for dt,du in ipairs(j.Tabs)do
if du~=dc and du.Open then
du.Open=false
L(du)end end
if ds then
ds.Host.Scope.hidden=true end
dl.Visible=true
N(ds and ds.Host.Built and ds or nil,dc,ds and table.find(j.Tabs,dc)<table.find(j.Tabs,ds)and-1 or 1)
if#dc.Sections>0 and not i.Phone then
dc.Open=true
K(dc)end
H(true)
if ds then
I(ds)end
I(dc)end
df.MouseEnter:Connect(function()
if j.ActiveTab~=dc and not p then
ac(dg,h.Hover,{BackgroundTransparency=.94})
ac(dc.Label,h.Hover,{TextColor3=e.TextPrimary})end end)
df.MouseLeave:Connect(function()
if p and p.tab==dc then
return end
ac(dg,h.Leave,{BackgroundTransparency=1})
if j.ActiveTab~=dc then
ac(dc.Label,h.Leave,{TextColor3=e.TextSecondary})end
v:SetPressed(false)end)
df.MouseButton1Down:Connect(function()
if j.ActiveTab==dc and not p then
v:SetPressed(true)end
db:Build()end)
df.MouseButton1Up:Connect(function()
v:SetPressed(false)end)
df.MouseButton1Click:Connect(function()
if dc.SuppressClick then
dc.SuppressClick=false
return end
dc:Show()end)
df.InputBegan:Connect(function(ds)
if not aJ(ds)or p then
return end
dc.SuppressClick=false
local dt,du=ds.UserInputType==Enum.UserInputType.Touch,ds.Position
local dv,dw,dx=false,false,nil
local function dy()
if p or dw or g.Unloaded or#j.Tabs<2 then
return end
dv,dc.SuppressClick=true,true
U(dc)end
if dt then
dx=as(aa.DragHold,dy)end
aM(ds,function(dz)
local dA=dz-du
if not dv and not dw and dA.Magnitude>=aa.DragSlop then
if dt then
dw=true else
dy()end end
if not dv or not p or p.releasing then
return end
p.dx,p.dy=dA.X/n.Scale,dA.Y/n.Scale
ak.Wake(T)end,function(dz,dA)
if dx then
pcall(task.cancel,dx)end
if not dv or not p then
return end
local dB=p.slot==p.slot0 and os.clock()-p.began<.25
V(dB,dz,dA)
if dB and not dA then
dc:Show()end end)end)
local function ds(dt)
local du=a("TextButton",{Name="Sub_"..dt.Name,Text="",AutoButtonColor=false,BackgroundTransparency=1,Position=b(0,aa.DrawerPadTop+(dt.Index-1)*aa.SubHeight),Size=d(1,0,0,aa.SubHeight),ZIndex=11},dk)
dt.Label=f(ao(du,{Name="Label",Text=dt.Title,FontFace=at,TextSize=13,TextTransparency=dc.Open and 0 or 1,Position=b(aa.SubLabelX,0),Size=d(1,-(aa.SubLabelX+8),1,0),ZIndex=12}),{TextColor3=function()
return dc.ActiveSection==dt and e.TextPrimary or e.TextMuted end})
du.MouseEnter:Connect(function()
if dc.ActiveSection~=dt then
ac(dt.Label,h.Hover,{TextColor3=e.TextSecondary})end end)
du.MouseLeave:Connect(function()
if dc.ActiveSection~=dt then
ac(dt.Label,h.Leave,{TextColor3=e.TextMuted})end end)
du.MouseButton1Click:Connect(function()
O(dc,dt,false)
dr(dt)end)end
local function dt()
local du=a("Frame",{Name="Bead",BackgroundTransparency=1,Position=b(aa.SubLabelX-12,0),Size=d(1,12-aa.SubLabelX,0,aa.BeadHeight),ZIndex=11},dk)
local dv=bf(du,8,11)
f(dv,{BackgroundTransparency=function()
return dc.Open and r()or 1 end})
return du,dv end
function dc.BuildDrawer()
if dc.Bead then
return end
local du,dv=dt()
dc.BeadBody=dv
dc.Bead=bo(du,dc.BeadBody,bN.Bead)
for dw,dx in ipairs(dc.Sections)do
ds(dx)end
if dc.ActiveSection then
dc.Bead:SetTarget(B(dc.ActiveSection.Index))
dc.Bead:Snap()end end
local function du(dv,dw)
local dx=#dc.Sections+1
local dy={Name=dv,Title=dv,Index=dx,Box=dw}
aj(dc.Sections,dy)
if dx==1 then
dc.Chevron.Visible=not i.Phone end
if not dc.ActiveSection then
dc.ActiveSection=dy end
if dc.Bead then
ds(dy)end
if j.ActiveTab==dc and not dc.Open and not i.Phone then
dc.Open=true
dc.BuildDrawer()
dc.Fold(true)
dc.BeadBody.BackgroundTransparency=r()
for dz,dA in ipairs(dc.Sections)do
dA.Label.TextTransparency=0 end end
if i.Shape~="up"then
H(false)end
return dy end
local function dv()
dc.CardOrder+=1
return dc.CardOrder end
function dc:AddLeftGroupbox(dw,dx,dy)
local dz=cn(i,db,function()
return dn end,dw,dx,dv(),dy)
du(dw,dz)
return dz end
function dc:AddRightGroupbox(dw,dx,dy)
local dz=cn(i,db,function()
return dp end,dw,dx,dv(),dy)
du(dw,dz)
return dz end
local function dw(dx,dy)
local dz=cO(i,db,dx,dv())
local dA=du(dy or"Tabbox",dz)
local dB=dz.AddTab
function dz:AddTab(dC)
local dD=dB(dz,dC)
if not dy then
local dE={}
for dF,dG in ipairs(dz.Tabs)do
aj(dE,dG.Name)end
dA.Title=table.concat(dE," / ")
if dA.Label then
dA.Label.Text=dA.Title end end
return dD end
return dz end
function dc:AddLeftTabbox(dx)
return dw(function()
return dn end,dx)end
function dc:AddRightTabbox(dx)
return dw(function()
return dp end,dx)end
local dx,dy
local function dz(dA)
local function dB()
return if dx.IsNormal then be()else e.Warning end
if not dy then
if dA.Visible==false then
return end
local dC=a("Frame",{Name="WarningBox",Size=d(1,0,0,0),AutomaticSize=Enum.AutomaticSize.Y,LayoutOrder=1,Visible=false},dm)
f(bB(dC,aa.CardRadius),{Color=dB,Transparency=function()
return.6 end})
local dD=a("Frame",{BackgroundTransparency=1,Size=d(1,0,0,0),AutomaticSize=Enum.AutomaticSize.Y},dC)
a("UIPadding",{PaddingTop=ap(0,11),PaddingBottom=ap(0,12),PaddingLeft=ap(0,52),PaddingRight=ap(0,14)},dD)
a0(dD,2)
local dE=f(a("Frame",{Name="Tile",BackgroundTransparency=.8,BorderSizePixel=0,Position=b(12,12),Size=b(28,28),ZIndex=3},dC),{BackgroundColor3=dB})
al(dE,8)
dy={Box=dC,Tile=dE}
dy.Title=f(ao(dD,{TextSize=14,Size=d(1,0,0,18),LayoutOrder=1}),{TextColor3="TextPrimary"})
dy.Text=f(ao(dD,{FontFace=at,TextSize=13,RichText=true,TextWrapped=true,TextTruncate=Enum.TextTruncate.None,TextYAlignment=Enum.TextYAlignment.Top,Size=d(1,0,0,0),AutomaticSize=Enum.AutomaticSize.Y,LayoutOrder=2}),{TextColor3="TextSecondary"})end
local dC=if dA.IsNormal then"info"else"triangle-alert"
if dy.Name~=dC then
dy.Name=dC
if dy.Sign then
dy.Sign:Destroy()end
dy.Sign=aO(dy.Tile,dC,nil,17,4)
if dy.Sign then
dy.Sign.Position=ag(.5,.5)
f(dy.Sign,{ImageColor3=dB})else
dy.Sign=f(ao(dy.Tile,{Text=dA.IsNormal and"i"or"!",TextSize=15,TextXAlignment=am.Center,Size=ag(1,1),ZIndex=4}),{TextColor3=dB})end
dy.Tile.BackgroundColor3=dB()
dy.Box:FindFirstChildOfClass"UIStroke".Color=dB()end
dy.Box.Visible=dA.Visible~=false
dy.Title.Text=dA.Title or"Notice"
dy.Text.Text=dA.Text or""end
function dc:UpdateWarningBox(dA)
local dB=dx~=nil
dx=aW(dx or{},dA)
dx.Visible=(dA or{}).Visible
if db.Built then
dz(dx)elseif not dB then
db:Mount(function()
dz(dx)end)end end
function dc:SelectSection(dA)
for dB,dC in ipairs(dc.Sections)do
if dC.Name==dA then
db:Build()
O(dc,dC,false)
dr(dC)
return end end end
dc.Mover=C(dc)
aj(j.Tabs,dc)
X()
if not j.ActiveTab then
j.ActiveTab=dc
db.Scope.hidden=false
db:Schedule()
s.Visible=i.Shape~="up"end
if i.Shape=="up"then
i.DressTab(dc)end
H(false)
I(dc,true)
return dc end
function i.DressTab(Y)
local Z=i.Shape=="up"
local _,db=Y.Button:FindFirstChild"Icon",Y.Label
Y.Button.Size=Z and ag(1,1)or d(1,0,0,aa.TabHeight)
if _ then
_.Position=Z and d(.5,0,0,18)or d(0,aa.RailX,.5,0)end
bc[db],db.TextSize=nil,Z and 11 or 14
if not Z then
aU(db)end
db.TextXAlignment=Z and am.Center or am.Left
db.Position=Z and b(1,34)or b(aa.IconX+aa.IconSize+12,0)
db.Size=Z and d(1,-2,0,15)or d(1,-(aa.IconX+aa.IconSize+12+20),1,0)
if not Z then
Y.Entry.AnchorPoint=ab(.5,0)end end
function i.ArrangeColumns(Y)
local Z=Y.Columns
if not Z then
return end
local _,db=i.Shape=="up",Z:FindFirstChildOfClass"UIListLayout"
if _ and not db then
a("UIListLayout",{Padding=ap(0,aa.ColumnGap),SortOrder=Enum.SortOrder.LayoutOrder},Z)elseif db and not _ then
db:Destroy()end
for dc,dd in ipairs{"Left","Right"}do
local de=Z[dd]
de.LayoutOrder=dc
de.Size=_ and ag(1,0)or d(.5,-aa.ColumnGap/2,0,0)
de.Position=_ and d()or d(dc==1 and 0 or.5,dc==1 and 0 or aa.ColumnGap/2,0,0)end end
function i.PlaceTitle(Y)
local Z=aa.PagePadding+4+(i.TitleIndent or 0)
Y.PageTitle.Position=b(Z,0)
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
local Z,_,db={},{},{}
for dc,dd in ipairs(j.Tabs)do
Z[dd.Name]=dd end
for dc,dd in ipairs(Y)do
local de=Z[dd]
if de and not db[de]then
aj(_,de)
db[de]=true end end
for dc,dd in ipairs(j.Tabs)do
if not db[dd]then
aj(_,dd)end end
j.Tabs=_
H(true)end end
do
local i={Tuck={Length=62,Depth=9,Radius=5,Join=9},Rest={Length=104,Depth=40,Radius=15,Join=13},ListWidth=188,ListHead=44,ListFoot=42,ListRow=34,ListRadius=18,ListJoin=16,FloatHeight=42,Magnet=72,Catch=30,Pull=74,TuckAfter=4}
local j={Tuck={Length=66,Depth=11,Radius=6,Join=10},Rest={Length=110,Depth=44,Radius=16,Join=14},ListWidth=196,ListHead=46,ListFoot=38,ListRow=44,ListRadius=18,ListJoin=16,FloatHeight=46,Magnet=72,Catch=34,Pull=84,TuckAfter=4}
local k,l,m,n=a6,aY,bn,aN
local o={"Top","Right","Bottom","Left"}
local p=ao
local q=.35
local r=.15
cS=function(s)
local function t(u,v)
return p(u,v,true)end
local u,v,w,x=s.Window,s.Holder,s.Scale,s.Info
local y=x.BubbleText or((x.Title~=""and x.Title)or"Menu")
local z=if g.IsMobile then j else i
local A=false
local B=0
local C
local function D()
local E={mode="Hidden",docked=true,s=0,sGoal=0,sSpeed=0}
local F=a("ScreenGui",{Name="FishyUIPill",ResetOnSpawn=false,IgnoreGuiInset=true,ScreenInsets=Enum.ScreenInsets.None,ClipToDeviceSafeArea=false,ZIndexBehavior=Enum.ZIndexBehavior.Sibling,DisplayOrder=s.ScreenGui.DisplayOrder+1},nil)
local G=a("Frame",{Name="Bubble",BackgroundTransparency=1,Visible=false},F)
local H=bl(G,17,"ShadowTransparency",1)
local I=a("Frame",{Name="Body",BackgroundColor3=aq(1,1,1),BorderSizePixel=0,Size=ag(1,1),ZIndex=2},G)
local J=aD()
local K=al(I,z.Rest.Radius)
f(a("UIGradient",{Rotation=90},I),{Color=bW})
local L=bU(I,z.Rest.Radius,.8,3)
local M=f(a("UIStroke",{Transparency=by()},I),{Color="Rim"})
local N={}
for O=1,2 do
N[O]=bA(G,3)
N[O].size=0 end
local O=a("Frame",{Name="Clip",BackgroundTransparency=1,ClipsDescendants=true,Size=ag(1,1),ZIndex=4},G)
local P=a("Frame",{Name="Inner",BackgroundTransparency=1,Size=ag(1,1)},O)
local function Q(R)
local S=a("Frame",{Name="Signal",BackgroundTransparency=1,AnchorPoint=ab(.5,.5),Size=b(11,11),ZIndex=5},R)
local T={}
for U=0,2 do
for V=0,U do
T[#T+1]={Column=U,Frame=a("Frame",{BorderSizePixel=0,Position=b(U*4,8-V*4),Size=b(3,3),ZIndex=5},S)}end end
local U
local function V(W)
for X,Y in ipairs(T)do
local Z=Y.Column<(U or 0)
local _,db=if Z then av.StrengthColor(U)else e.Glyph,Z and 0 or.65
if W then
ac(Y.Frame,h.Leave,{BackgroundColor3=_,BackgroundTransparency=db})else
Y.Frame.BackgroundColor3,Y.Frame.BackgroundTransparency=_,db end end end
return S,function(W,X)
if W==U and not X then
return end
local Y=U~=nil and not X
U=W
V(Y)end end
local R=a("Frame",{Name="Face",BackgroundTransparency=1,AnchorPoint=ab(.5,.5),Position=ag(.5,.5),Size=ag(1,1),ZIndex=5},P)
local S=bC(R,5,28,28)
local T=f(a("ImageLabel",{Name="Icon",BackgroundTransparency=1,AnchorPoint=ab(.5,.5),Size=b(18,18),ScaleType=Enum.ScaleType.Fit,ZIndex=6},R),{ImageColor3=aF})
local U=f(t(R,{Name="Letter",Text="",TextSize=14,AnchorPoint=ab(.5,.5),Size=b(24,20),TextXAlignment=am.Center,ZIndex=6}),{TextColor3=aF})
local V=a("Frame",{Name="Stats",BackgroundTransparency=1,AnchorPoint=ab(.5,.5),Position=ag(.5,.5),Size=ag(1,1),ZIndex=5},R)
local W,X=Q(V)
local Y=f(t(V,{Name="Ping",Text="--",TextSize=13,AnchorPoint=ab(.5,.5),Size=b(36,16),TextXAlignment=am.Center,TextTruncate=Enum.TextTruncate.None,ZIndex=5}),{TextColor3="TextPrimary"})
local Z=f(t(R,{Name="Label",Text=y,TextSize=14,AnchorPoint=ab(0,.5),Position=d(0,45,.5,0),Size=d(1,-116,0,20),Visible=false,ZIndex=5}),{TextColor3="TextPrimary"})
local _,db
local function dc()
_=ai(180,math.ceil(aE(y,14,Enum.Font.GothamBold)/aS()*1.06)+4)
db=45+_+14+11+8+34+8 end
dc()
local dd=a("Frame",{Name="Sliver",BackgroundTransparency=1,Position=ag(.5,.5),Visible=false,ZIndex=5},P)
local de={}
local function df(dg,dh,di)
de[dg]={Frame=dh,Scale=a("UIScale",{Scale=di},dh),Small=di,On=false,Token=0}end
df("Full",R,0)
df("Stats",V,0)
df("Tuck",dd,0)
local function dg(dh,di,dj)
local dk=de[dh]
if not dk or di==dk.On then
return end
dk.On=di
dk.Token+=1
local dl=dk.Token
if not G.Visible then
ac(dk.Scale,h.Now,{Scale=di and 1 or dk.Small})
dk.Frame.Visible=di elseif not di then
ac(dk.Scale,h.Press,{Scale=dk.Small})
as(h.Press.Time,function()
if dl==dk.Token then
dk.Frame.Visible=false end end)else
as(dj and h.Press.Time or 0,function()
if dl~=dk.Token then
return end
dk.Frame.Visible=true
ac(dk.Scale,h.Enter,{Scale=1})end)end end
local dh={}
for di=1,3 do
dh[di]=a("Frame",{AnchorPoint=ab(.5,.5),BorderSizePixel=0,Size=b(3,3),ZIndex=5},dd)
al(dh[di],1)end
local di=a("TextButton",{Name="Hitbox",Text="",AutoButtonColor=false,BackgroundTransparency=1,ZIndex=6},G)
local function dj()
local dk=u.ActiveTab
local dl=dk and dk.IconImage
J(T,"Visible",dl~=nil)
J(U,"Visible",dl==nil)
if dl then
J(T,"Image",dl.Image)
J(T,"ImageRectOffset",dl.ImageRectOffset)
J(T,"ImageRectSize",dl.ImageRectSize)else
J(U,"Text",c.Initial(dk and dk.Name or y))end end
local dk
local function dl(dm)
local dn=av.Strength(av.Ping)
local dp=av.Ping and tostring(af(av.Ping+.5))or"--"
if E.mode=="Tuck"then
if dn~=E.sliverShown or dm then
E.sliverShown=dn
for dq,dr in ipairs(dh)do
dr.BackgroundColor3=if dq<=ad(1,dn)then av.StrengthColor(dn)else e.Glyph
dr.BackgroundTransparency=dq<=ad(1,dn)and 0 or.6 end end
return end
X(dn,dm)
if Y.Text~=dp then
Y.Text=dp end
if dk and E.mode=="List"then
dk.Refresh(dn,dp,dm)end end
f(dd,{BackgroundColor3=function()
task.defer(function()
if not g.Unloaded and G.Visible then
dl(true)end end)
return be()end})
local dm,dn=ab(1,1),{0,0,0,0}
local function dp()
dm=F.AbsoluteSize
local dq,dr=s.ScreenGui.AbsolutePosition,F.AbsolutePosition
local ds=dr+dm-(dq+s.ScreenGui.AbsoluteSize)
dn={dq.Y-dr.Y-10,ds.X-10,ds.Y-10,dq.X-dr.X-10}
for dt,du in ipairs(dn)do
dn[dt]=ad(0,du)end end
local function dq(dr)
return if dr%2==1 then dm.X else dm.Y end
local function dr(ds)
if ds==k then
return 0 end
if ds==l then
return dm.X end
if ds==m then
return dm.X+dm.Y end
return dm.X*2+dm.Y end
local function ds()
return(dm.X+dm.Y)*2 end
local function dt(du)
du=du%ds()
for dv=n,l,-1 do
if du>=dr(dv)then
return dv,du-dr(dv)end end
return k,du end
local function du(dv)
local dw,dx=ae(dv.X,0,dm.X),ae(dv.Y,0,dm.Y)
local dy={dx,dm.X-dw,dm.Y-dx,dw}
local dz=k
for dA=2,4 do
if dy[dA]<dy[dz]then
dz=dA end end
local dA=({dw,dx,dm.X-dw,dm.Y-dx})[dz]
return dr(dz)+dA,dy[dz],dz end
local function dv(dw,dx)
local dy=ds()
return dw+af((dx-dw)/dy+.5)*dy end
local function dw(dx)
local dy,dz=dt(dx)
local dA=dq(dy)
local dB=z.Rest.Length/2+z.Rest.Join+12
local dC,dD=dB,dA-dB
if g.IsMobile then
if dy==l then
dD=ai(dD,dA*.56)end
if dy==n then
dC=ad(dC,dA*.44)end
if dy==m then
dC,dD=ad(dC,dA*.36),ai(dD,dA*.64)end end
if dC>dD then
dC,dD=dA/2,dA/2 end
return dx+ae(dz,dC,dD)-dz end
local function dx(dy,dz,dA,dB)
if dy==k then
return dz,0,dA,dB end
if dy==l then
return dm.X-dB,dz,dm.X,dA end
if dy==m then
return dm.X-dA,dm.Y-dB,dm.X-dz,dm.Y end
return 0,dm.Y-dA,dB,dm.Y-dz end
local function dy(dz,dA,dB)
local dC,dD=dt(dz)
local dE=dq(dC)
local dF=dD+dA/2-dE
if dF<=0 then
dF=dD+dA/2
if dF>=dA then
return dx(dC,dD-dA/2,dD+dA/2,dB+dn[dC])end
dC=(dC-2)%4+1 end
local dG=ae(dF/dA,0,1)
local dH,dI=dB+(dA-dB)*(1-dG)^1.45,dB+(dA-dB)*dG^1.45
local dJ=dC%4+1
local dK,dL=dH+dn[dJ],dI+dn[dC]
if dC==k then
return dm.X-dK,0,dm.X,dL end
if dC==l then
return dm.X-dL,dm.Y-dK,dm.X,dm.Y end
if dC==m then
return 0,dm.Y-dL,dK,dm.Y end
return 0,0,dL,dK end
local function dz()
local dA=ad(1,#u.Tabs)*z.ListRow
return ai(z.ListHead+dA+z.ListFoot,dm.Y-2*z.ListJoin-16)end
local dA={0,0,0,0}
local dB,dC={0,0,0,0},{0,0,0,0}
local dD,dE,dF=0,0,0
local function dG()
local dH=E.mode
if dH=="Window"then
local dI
dC[1],dC[2],dC[3],dC[4],dI=s.PillWindowRect(F)
dE,dF=g.CornerRadius*dI,0
return end
if not E.docked then
local dI,dJ=db,z.FloatHeight
if dH=="List"then
dI,dJ=z.ListWidth,dz()end
local dK=ae(E.at.X,dI/2+6,ad(dI/2+6,dm.X-dI/2-6))
local dL=ae(E.at.Y,dJ/2+6,ad(dJ/2+6,dm.Y-dJ/2-6))
dC[1],dC[2],dC[3],dC[4]=dK-dI/2,dL-dJ/2,dK+dI/2,dL+dJ/2
dE,dF=dH=="List"and z.ListRadius or z.Rest.Radius,0
return end
local dI,dJ=dt(E.s)
if dH=="List"then
local dK=dI%2==1
local dL,dM=dK and z.ListWidth or dz(),dK and dz()or z.ListWidth
local dN=dL/2
local dO=dq(dI)
dJ=ae(dJ,dN+z.ListJoin+4,ad(dN+z.ListJoin+4,dO-dN-z.ListJoin-4))
dC[1],dC[2],dC[3],dC[4]=dx(dI,dJ-dN,dJ+dN,dM+dn[dI])
dE,dF=z.ListRadius,z.ListJoin
return end
local dK=dH=="Tuck"and z.Tuck or z.Rest
local dL,dM=dK.Depth,dK.Length
if dH=="Drag"then
dL+=ae((E.pull or 0)*.42,0,26)elseif dH=="Rest"then
dL+=(E.near and 4 or 0)-(E.press and 3 or 0)end
dC[1],dC[2],dC[3],dC[4]=dy(E.s,dM,dL)
local dN=ai(dJ,dq(dI)-dJ)
local dO=dH=="Drag"and ae(1-dN/(dM*.55),0,1)or 0
E.corner=dO>0
dE,dF=dK.Radius+(dL*.8-dK.Radius)*dO,dK.Join+9*dO end
local dH
local dI
local function dJ(dK)
dG()
local dL,dM,dN,dO=dC[1],dC[2],dC[3],dC[4]
dK()
dG()
dA[1]+=dC[1]-dL
dA[2]+=dC[2]-dM
dA[3]+=dC[3]-dN
dA[4]+=dC[4]-dO end
local dK=false
E.Whole=true
function E:Step(dL)
local dM=false
local dN,dO=self.s-self.sGoal,dH and au.Quick or self.glide or au.Glide
if ah(dN)>.3 or ah(self.sSpeed)>4 then
dJ(function()
self.s,self.sSpeed=ak.Solve(self.s,self.sSpeed,self.sGoal,dO,1,dL)end)
dM=true else
self.s,self.sSpeed=self.sGoal,0
dG()end
if self.corner~=dK then
dK=self.corner
self.Layout()end
local dP=self.mode=="Window"
for dQ=1,4 do
local dR=dC[dQ]-dA[dQ]
if ah(dR)>.15 or ah(dB[dQ])>3 then
local dS=if dQ<=2 then dR<0 else dR>0
dA[dQ],dB[dQ]=ak.Solve(dA[dQ],dB[dQ],dC[dQ],dS and not dP and au.Quick or au.Move,1,dL)
dM=true else
dA[dQ],dB[dQ]=dC[dQ],0 end end
if ah(dE-dD)>.1 then
dD+=(dE-dD)*(1-math.exp(-18*dL))
dM=true else
dD=dE end
for dQ,dR in ipairs(N)do
local dS=dR.want or 0
if ah(dS-dR.size)>.2 then
dR.size+=(dS-dR.size)*(1-math.exp(-26*dL))
dM=true else
dR.size=dS end end
return dM end
local function dL(dM,dN,dO,dP,dQ,dR,dS,dT,dU,dV,dW)
local dX=dN*2+(dO and 1 or 0)
if dM.key~=dX then
dM.key,dM.size=dX,0 end
local dY,dZ,d_
if dN==k then
dY,dZ,d_=dO and dm.X-dR or dP,dO and-dB[3]or dB[1],dS elseif dN==l then
dY,dZ,d_=dO and dm.Y-dS or dQ,dO and-dB[4]or dB[2],dm.X-dP elseif dN==m then
dY,dZ,d_=dO and dP or dm.X-dR,dO and dB[1]or-dB[3],dm.Y-dQ else
dY,dZ,d_=dO and dQ or dm.Y-dS,dO and dB[2]or-dB[4],dR end
dM.want=ae(ai(dF+ae(dZ*.03,-5,16),d_-dT,dY),0,40)
if dF==0 then
dM.want=0 end
local d0=af(ai(dM.size,ad(0,dY))+.5)
dM.Place(J,dN,dO,d0,ad(dP,0)-dU,ad(dQ,0)-dV,ai(dR,dm.X)-dU,ai(dS,dm.Y)-dV,dW)end
function E:Render()
local dM,dN,dO,dP=af(dA[1]+.5),af(dA[2]+.5),af(dA[3]+.5),af(dA[4]+.5)
dO,dP=ad(dO,dM+4),ad(dP,dN+4)
local dQ=self.docked and self.mode~="Window"
local dR={dQ and dN<=1,dQ and dO>=dm.X-1,dQ and dP>=dm.Y-1,dQ and dM<=1}
local dS=af(ai(dD,(dO-dM)/2,(dP-dN)/2)+.5)
local dT=dS+1
local dU,dV=dR[n]and-dT or dM,dR[k]and-dT or dN
local dW,dX=dR[l]and dm.X+dT or dO,dR[m]and dm.Y+dT or dP
J(G,"Position",b(dU,dV))
J(G,"Size",b(dW-dU,dX-dV))
J(K,"CornerRadius",ap(0,dS))
J(L,"SliceScale",ad(dS,1)/aa.SliceBaseRadius)
local dY=ae(dS*1.3,12,28)
J(H,"SliceScale",dY/aa.GlowRingInset)
J(H,"Size",d(1,dY*2,1,dY*2))
local dZ,d_=(dR[n]and dT+dn[n]or 0),(dR[k]and dT+dn[k]or 0)
local d0,d1=(dR[l]and dT+dn[l]or 0),(dR[m]and dT+dn[m]or 0)
J(P,"Position",b(dZ,d_))
J(P,"Size",d(1,-dZ-d0,1,-d_-d1))
local d2={}
for d3=1,4 do
if dR[d3]then
d2[#d2+1]=d3 end end
if#d2==0 or#d2>2 then
for d3,d4 in ipairs(N)do
d4.want=0
J(d4.Clip,"Visible",false)
d4.key=nil end else
local d3,d4=d2[1],d2[2]or d2[1]
if d3==k and d4==n then
d3,d4=d4,d3 end
dL(N[1],d3,false,dM,dN,dO,dP,dS,dU,dV,dX-dV)
dL(N[2],d4,true,dM,dN,dO,dP,dS,dU,dV,dX-dV)end
if self.opening then
self.opening(dM,dN,dO,dP)end
local d3=dI and self.mode~="Window"and ah(self.s-self.sGoal)<3 and ah(self.sSpeed)<40
for d4=1,4 do
d3=d3 and ah(dA[d4]-dC[d4])<2 end
if d3 then
local d4=dI
dI=nil
task.defer(d4)end end
local function dM()
ak.Wake(E)end
local dN,dO
local function dP(dQ)
if dQ then
pcall(task.cancel,dQ)end end
local function dQ(dR,dS,dT)
if dR.Position==dS then
return end
if dT and G.Visible then
ac(dR,h.Hover,{Position=dS})else
ac(dR,h.Now,{Position=dS})
dR.Position=dS end end
local function dR()
local dS=E.mode
local dT,dU,dV=dS=="List",dS=="Tuck",not E.docked
local dW=dt(E.s)
local dX=dV or dW%2==1
local dY=dS=="Drag"and not dV and E.corner
local dZ=not dT and not dU and dS~="Window"
local d_,d0=de.Full.On,de.Stats.On
local d1=d_ or de.Tuck.On or de.List~=nil and de.List.On
if dU then
for d2,d3 in ipairs(dh)do
J(d3,"Position",d(.5,dX and(d2-2)*7 or 0,.5,dX and 0 or(d2-2)*7))end elseif dZ then
J(Z,"Visible",dV)
dj()
local d2,d3,d4
local d5=(z.Rest.Depth-z.Rest.Length)/2
if dY then
d2=ag(.5,.5)elseif dV then
d2,d3,d4=d(0,z.FloatHeight/2,.5,0),d(1,-56,.5,0),d(1,-26,.5,0)elseif dX then
d2,d3,d4=d(.5,d5,.5,0),d(.5,1,.5,0),d(.5,29,.5,0)else
d2,d3,d4=d(.5,0,.5,d5),d(.5,0,.5,5),d(.5,0,.5,29)end
for d6,d7 in ipairs{S,T,U}do
dQ(d7,d2,d_)end
if d3 then
dQ(W,d3,d_ and d0)
dQ(Y,d4,d_ and d0)end
dg("Stats",not dY)end
dg("Full",dZ,d1)
dg("Tuck",dU,d1)
dg("List",dT,d1)
local d2=dU and(g.IsMobile and 34 or 6)or 0
J(di,"Position",b(-d2,-d2))
J(di,"Size",d(1,d2*2,1,d2*2))
J(di,"Visible",not dT and dS~="Window")
av.CountFrames("pill",dT)end
E.Layout=dR
local dS
local function dT()
dP(dN)
dN=as(z.TuckAfter,function()
if not g.Unloaded and E.mode=="Rest"and E.docked and not E.press and not E.near then
dS"Tuck"end end)end
dS=function(dU)
E.mode=dU
dR()
dl(true)
if dU=="Rest"then
dT()end
if dk and dU~="List"then
dk.Watch(false)end
dM()end
E.SetMode=dS
local dU
local function dV(dW)
return ab(dW.X,dW.Y)-F.AbsolutePosition end
local function dW()
local dX=a("Frame",{Name="List",BackgroundTransparency=1,Visible=false,ZIndex=6},P)
local dY=a("TextButton",{Name="Head",Text="",AutoButtonColor=false,BackgroundTransparency=1,Size=d(1,0,0,z.ListHead),ZIndex=6},dX)
local dZ=f(t(dY,{Text=y,TextSize=14,Position=b(18,2),Size=d(1,-52,1,0),ZIndex=7}),{TextColor3="TextPrimary"})
local d_,d0=cI(dY,7)
d_.Position=d(1,-22,.5,1)
for d1,d2 in ipairs(d0)do
f(d2,{BackgroundColor3="TextMuted"})end
local d1=a("ScrollingFrame",{Name="Rows",BackgroundTransparency=1,BorderSizePixel=0,ScrollBarThickness=0,ScrollingDirection=Enum.ScrollingDirection.Y,Position=b(0,z.ListHead),Size=d(1,0,1,-z.ListHead-z.ListFoot),CanvasSize=d(),ZIndex=6},dX)
local d2=a("Frame",{Name="Foot",BackgroundTransparency=1,AnchorPoint=ab(0,1),Position=d(0,0,1,-4),Size=d(1,0,0,26),ZIndex=6},dX)
f(a("Frame",{Name="Line",Position=b(18,-5),Size=d(1,-36,0,1),BackgroundTransparency=.86,BorderSizePixel=0,ZIndex=6},d2),{BackgroundColor3="Rim"})
local d3,d4=Q(d2)
d3.Position=d(0,23,.5,0)
local function d5(d6,d7,d8,d9,ea)
return f(t(d2,{TextSize=12,FontFace=ea,AnchorPoint=ab(d7,0),Position=d6,Size=d(0,56,1,0),TextXAlignment=d8,TextTruncate=Enum.TextTruncate.None,ZIndex=7}),{TextColor3=d9})end
local d6=d5(b(35,0),0,am.Left,"TextPrimary",a2)
local d7=d5(d(.5,14,0,0),.5,am.Center,"TextSecondary",at)
local d8=d5(d(1,-18,0,0),1,am.Right,"TextSecondary",at)
local d9={Frame=dX,Title=dZ}
function d9.Refresh(ea,eb,ec)
d4(ea,ec)
local ed=av.Clock(os.clock()-av.SessionStart):gsub("^00:","")
for ee,ef in pairs{[d6]=eb.." ms",[d7]=(av.Fps>0 and av.Fps or"--").." fps",[d8]=ed}do
if ee.Text~=ef then
ee.Text=ef end end end
local ea={}
function d9.Fill()
for eb,ec in ipairs(u.Tabs)do
local ed=ea[ec]
if not ed then
ed={}
ed.Button=a("TextButton",{Name="Tab_"..ec.Name,Text="",AutoButtonColor=false,BackgroundTransparency=1,Size=d(1,0,0,z.ListRow),ZIndex=6},d1)
ed.Plate=f(a("Frame",{Position=b(9,1),Size=d(1,-18,1,-3),BorderSizePixel=0,BackgroundTransparency=1,ZIndex=6},ed.Button),{BackgroundColor3="LensTint"})
al(ed.Plate,9)
ed.Tile=bC(ed.Button,6,24,24,7)
ed.Tile.Position=d(0,27,.5,0)
ed.Open=bf(ed.Plate,9,6,true)
local ee=function()
return u.ActiveTab==ec and aF()or e.TextSecondary end
if ec.IconImage then
ed.Glyph=f(a("ImageLabel",{AnchorPoint=ab(.5,.5),Position=d(0,27,.5,0),Size=b(17,17),BackgroundTransparency=1,Image=ec.IconImage.Image,ImageRectOffset=ec.IconImage.ImageRectOffset,ImageRectSize=ec.IconImage.ImageRectSize,ScaleType=Enum.ScaleType.Fit,ZIndex=7},ed.Button),{ImageColor3=ee})else
ed.Mark=f(a("Frame",{AnchorPoint=ab(.5,.5),Position=d(0,27,.5,0),Size=b(22,22),BackgroundTransparency=.9,BorderSizePixel=0,ZIndex=6},ed.Button),{BackgroundColor3="LensTint"})
al(ed.Mark,7)
ed.Glyph=f(t(ed.Button,{Text=c.Initial(ec.Name),TextSize=12,AnchorPoint=ab(.5,.5),Position=d(0,27,.5,0),Size=b(20,20),TextXAlignment=am.Center,ZIndex=7}),{TextColor3=ee})end
ed.Label=f(t(ed.Button,{Text=ec.Name,FontFace=at,TextSize=g.IsMobile and 15 or 13,Position=b(47,0),Size=d(1,-63,1,0),ZIndex=7}),{FontFace=function()
return u.ActiveTab==ec and aw.Bold or aw.Medium end,TextColor3=function()
return u.ActiveTab==ec and e.TextPrimary or e.TextSecondary end})
function ed.Light(ef)
if ef then
ar"Hover"end
if u.ActiveTab==ec then
return end
ac(ed.Plate,ef and h.Hover or h.Leave,{BackgroundTransparency=ef and.92 or 1})end
ed.Button.MouseEnter:Connect(function()
if not dH then
ed.Light(true)end end)
ed.Button.MouseLeave:Connect(function()
if not dH then
ed.Light(false)end end)
function ed.Pick()
ec:Show()
g:Toggle(true)end
ed.Button.MouseButton1Click:Connect(ed.Pick)
ea[ec]=ed end
local ee=u.ActiveTab==ec
ed.Button.Position=b(0,(eb-1)*z.ListRow)
ed.Plate.BackgroundTransparency=1
ed.Open.Visible,ed.Tile.Visible=ee,ee
if ed.Mark then
ed.Mark.Visible=not ee end
ed.Label.FontFace=ee and aw.Bold or aw.Medium
ed.Label.TextColor3=ee and e.TextPrimary or e.TextSecondary
ed.Glyph[ec.IconImage and"ImageColor3"or"TextColor3"]=ee and aF()or e.TextSecondary end
d1.CanvasSize=b(0,#u.Tabs*z.ListRow)end
dY.InputBegan:Connect(function(eb)
dU(eb)end)
d2.InputBegan:Connect(function(eb)
dU(eb)end)
dY.MouseButton1Click:Connect(function()
if not E.carried then
g:Toggle(true)end end)
local eb
function d9.Point(ec)
local ed=ec+F.AbsolutePosition-d1.AbsolutePosition
local ee=ed.X>0 and ed.Y>0 and ed.X<d1.AbsoluteSize.X and ed.Y<d1.AbsoluteSize.Y
local ef=ee and u.Tabs[af((ed.Y+d1.CanvasPosition.Y)/z.ListRow)+1]
local eg=ef and ea[ef]or nil
if eg==eb then
return end
if eb then
eb.Light(false)end
if eg then
eg.Light(true)end
eb=eg end
function d9.LetGo()
local ec=eb
if ec then
ec.Light(false)
eb=nil
ec.Pick()end end
local ec
function d9.Watch(ed)
if ec then
ec:Disconnect()end
ec=ed and aG.InputBegan:Connect(function(ee)
if not aJ(ee)and ee.UserInputType~=Enum.UserInputType.MouseButton2 or dH or E.mode~="List"then
return end
local ef=dV(ee.Position)
if ef.X<dC[1]or ef.X>dC[3]or ef.Y<dC[2]or ef.Y>dC[4]then
dS"Rest"end end)or nil end
return d9 end
function E.OpenList()
if E.mode=="List"or E.mode=="Window"or E.mode=="Hidden"then
return end
if not dk then
dk=dW()
df("List",dk.Frame,.94)end
dk.Fill()
local dX=dt(E.s)
local dY=dk.Frame
dY.Size=b(z.ListWidth,dz())
local dZ=not E.docked or dX%2==1
dY.AnchorPoint=ab(if dX==n and E.docked then 1 elseif dZ then.5 else 0,if dX==k and E.docked then 1 elseif dZ and E.docked then 0 else.5)
dY.Position=ag(dY.AnchorPoint.X,dY.AnchorPoint.Y)
dP(dN)
E.near,dI=false,nil
ar"Open"
dS"List"
task.defer(function()
if E.mode=="List"then
dk.Watch(true)end end)end
local function dX()
return ab((dA[1]+dA[3])/2,(dA[2]+dA[4])/2)end
local function dY()
local dZ,d_=dt(E.sGoal)
ay.Pill=if E.docked then string.format("%s:%.4f",o[dZ],d_/dq(dZ))else string.format("Float:%.4f:%.4f",E.at.X/dm.X,E.at.Y/dm.Y)
bg()end
local dZ={ab(1,0),ab(0,1),ab(-1,0),ab(0,-1)}
local function d_(d0,d1)
E.docked,E.pull,E.sSpeed=d0,0,0
if d0 then
E.s,E.sGoal=d1,d1 end
ar"Tick"
dS"Drag"end
local function d0(d1)
if E.docked then
local d2,d3,d4=du(d1)
if d3-z.Rest.Depth/2>z.Pull then
E.at=d1-dH.grab
d_(false)
return end
local d5=dv(d2-dH.lead,E.s)
local d6=dH.side~=d4
dH.side=d4
dJ(function()
E.pull=ad(0,d3-z.Rest.Depth/2)
if not d6 then
E.s+=d5-E.sGoal end
E.sGoal=d5 end)else
if dH.side then
dJ(function()
E.at=d1-dH.grab end)else
E.at=d1-dH.grab end
dH.side=dH.side or k
local d2,d3,d4=du(d1)
if d3<z.Catch then
dH.lead,dH.side=0,d4
d_(true,d2)
return end end
dM()end
local function d1(d2)
if E.docked then
dJ(function()
E.pull=0 end)
local d3=dZ[dt(E.s)]:Dot(d2)
local d4=dw(E.s+ae(d3*r,-520,520))
local d5=d4-E.s
E.glide=au.Glide
E.sSpeed,E.sGoal=0,d4
if d5*d3>0 then
local d6=ae(ah(d3/d5),1/r,math.sqrt(au.Move))
E.glide,E.sSpeed=d6*d6,ae(d3,-ah(d6*d5),ah(d6*d5))end
ar"ToggleOff"else
local d3=d2*r
if d3.Magnitude>260 then
d3=d3.Unit*260 end
E.at+=d3
dG()
E.at=ab((dC[1]+dC[3])/2,(dC[2]+dC[4])/2)
for d4=1,4 do
dB[d4]=d4%2==1 and d2.X or d2.Y end
local d4={dC[2],dm.X-dC[3],dm.Y-dC[4],dC[1]}
local d5=k
for d6=2,4 do
if d4[d6]<d4[d5]then
d5=d6 end end
if d4[d5]<z.Magnet then
local d6=({E.at.X,E.at.Y,dm.X-E.at.X,dm.Y-E.at.Y})[d5]
d_(true,dw(dr(d5)+ae(d6,1,dq(d5)-1)))end end
dY()
dR()
dI=function()
if E.mode=="Drag"and not dH then
dS"Rest"end end
dM()end
dU=function(d2)
if dH or E.mode=="Window"or E.mode=="Hidden"then
return end
local d3=E.mode=="List"
if d2.UserInputType==Enum.UserInputType.MouseButton2 and not d3 then
return E.OpenList()end
if not aJ(d2)then
return end
local d4=d2.UserInputType==Enum.UserInputType.Touch
local d5=dV(d2.Position)
dH={moved=false}
local d6=dH
E.press,E.carried=dH,false
E.sGoal,E.sSpeed=E.s,0
dM()
dP(dO)
if not d3 then
dO=as(q,function()
if dH~=d6 or d6.moved or g.Unloaded then
return end
E.OpenList()
d6.list=E.mode=="List"end)end
aM(d2,function(d7)
if dH~=d6 or E.mode=="Window"or E.mode=="Hidden"then
return end
local d8=dV(d7)
if d6.list then
d6.moved=d6.moved or(d8-d5).Magnitude>10
if d6.moved then
dk.Point(d8)end
return end
if not d6.moved then
if(d8-d5).Magnitude<(d4 and 10 or aa.TapSlop)then
return end
d6.moved,E.carried=true,true
d6.grab,d6.lead=d5-dX(),dv((du(d5)),E.s)-E.s
if d3 then
d6.grab,d6.lead=Vector2.zero,0 end
dS"Drag"end
d0(d8)end,function(d7,d8)
if dH~=d6 then
return end
dH,E.press=nil,nil
if g.Unloaded or E.mode=="Window"or E.mode=="Hidden"then
return end
if d6.list then
if not d8 then
dk.LetGo()end elseif d6.moved then
d1(d7)else
dM()
if d8 and E.mode=="Drag"then
d1(Vector2.zero)elseif not d3 and not d8 then
g:Toggle(true)end end end)end
di.InputBegan:Connect(dU)
di.MouseEnter:Connect(function()
if aG:GetLastInputType()==Enum.UserInputType.Touch then
return end
E.near=true
if E.mode=="Tuck"then
dS"Rest"else
dM()end end)
di.MouseLeave:Connect(function()
if not E.near then
return end
E.near=false
dM()
if E.mode=="Rest"then
dT()end end)
av.OnTick(function()
if G.Visible and E.mode~="Window"and E.mode~="Drag"then
dl()end end)
local d2={}
local function d3(d4,d5)
for d6,d7 in ipairs(d2)do
d7:Cancel()end
table.clear(d2)
for d6,d7 in ipairs{{I,"BackgroundTransparency",0},{M,"Transparency",by()},{L,"ImageTransparency",.8},{H,"ImageTransparency",e.ShadowTransparency}}do
local d8=1-(1-d7[3])*d4
if d5 then
aj(d2,ac(d7[1],d5,{[d7[2]]=d8}))else
d7[1][d7[2]]=d8 end end end
local function d4()
dG()
for d5=1,4 do
dA[d5],dB[d5]=dC[d5],0 end
dD=dE
E:Render()end
local function d5()
dp()
local d6,d7,d8=tostring(ay.Pill):match"^(%a+):([%d%.]+):?([%d%.]*)$"
d7,d8=tonumber(d7),tonumber(d8)
if d6=="Float"and d7 and d8 then
E.docked,E.at=false,ab(ae(d7,0,1)*dm.X,ae(d8,0,1)*dm.Y)
E.s=dr(l)+dm.Y/2 else
local d9=table.find(o,d6)or l
local ea=table.find(o,d6)and d7 or(g.IsMobile and.38 or.46)
E.docked=true
E.s=dw(dr(d9)+ae(ea,.01,.99)*dq(d9))end
E.sGoal,E.sSpeed=E.s,0 end
function E:Cling(d6,d7)
dp()
local d8=d6==l and d7 or dm.Y-d7
self.docked=true
self.s=dw(dr(d6)+ae(d8,1,dm.Y-1))
self.sGoal,self.sSpeed=self.s,0
dY()end
function E:Pour(d6)
dp()
dc()
self.opening=nil
if self.mode=="Hidden"then
self.mode="Window"
dR()
d4()
d3(0)
G.Visible=true end
d3(1,h.Press)
as(h.Press.Time,d6)end
function E:Shrink()
d3(1)
dS"Drag"
dI=function()
if self.mode=="Drag"and not dH then
dS"Rest"end end end
function E:Grow(d6)
dp()
dS"Window"
dG()
local d7=dC[3]-dC[1]
self.opening=function(d8,d9,ea)
if ea-d8<d7*.8 then
return end
self.opening=nil
d6()
d3(0,h.Hover)
local eb=B
as(h.Hover.Time,function()
if eb~=B or self.mode~="Window"then
return end
self:Hide()end)end end
function E:Hide()
dP(dN)
dP(dO)
if dk then
dk.Watch(false)end
av.CountFrames("pill",false)
G.Visible=false
self.mode,self.opening,dI,self.near="Hidden",nil,nil,false end
function E:Beside(d6,d7)
return dt(self.sGoal)==d6 and dC[4]>dm.Y-d7 end
function E:Retitle()
Z.Text=y
if dk then
dk.Title.Text=y end
dc()
if self.mode~="Hidden"then
dR()
dM()end end
function E:Refit()
local d6,d7=dt(self.sGoal)
local d8=d7/ad(1,dq(d6))
local d9,ea=self.at and self.at.X/dm.X,self.at and self.at.Y/dm.Y
dp()
self.s=dw(dr(d6)+d8*dq(d6))
self.sGoal,self.sSpeed=self.s,0
if self.at then
self.at=ab(d9*dm.X,ea*dm.Y)end
if self.mode=="List"then
dS"Rest"end
if self.mode~="Hidden"then
d4()end end
g:OnUnload(function()
dP(dN)
dP(dO)
if dk then
dk.Watch(false)end
F:Destroy()end)
s.ScreenGui:GetPropertyChangedSignal"DisplayOrder":Connect(function()
F.DisplayOrder=s.ScreenGui.DisplayOrder+1 end)
bT(F)
d5()
E.Shape,E.Gui=G,F
return E end
local function E()
if not C and not g.Unloaded then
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
local H,I,J=v.Position,v.Size,bt.CurrentCamera and bt.CurrentCamera.ViewportSize
if not F or F.At~=H or F.Extent~=I or F.Screen~=J or F.DPI~=g.DPIScale then
local K=v.AbsolutePosition+v.AbsoluteSize/2-G.AbsolutePosition
local L=s:FitScale()
F={At=H,Extent=I,Screen=J,DPI=g.DPIScale,Middle=K,Scale=L}end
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
g.Toggled=false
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
cT=function(n,o)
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
if not g.Unloaded then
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
local w=a("Frame",{Name="SearchPanel",Size=b(i,0),ClipsDescendants=true})
bm(w,12,40)
n:PlacePopup(w,o,8,v)
local x=aO(w,"search",nil,15,3)
if x then
x.Position=b(22,j/2)
f(x,{ImageColor3="TextMuted"})end
f(a("Frame",{Position=b(10,j),Size=d(1,-20,0,1),BackgroundTransparency=.82,BorderSizePixel=0,ZIndex=3},w),{BackgroundColor3="Rim"})
local y=f(a("TextBox",{Name="Search",BackgroundTransparency=1,Position=b(38,0),Size=d(1,-50,0,j),Text="",PlaceholderText="Search the menu",TextSize=14,TextXAlignment=am.Left,ClearTextOnFocus=false,ZIndex=3},w),{TextColor3="TextPrimary",PlaceholderColor3="TextMuted",FontFace=a5.Medium.FontFace})
aU(y)
local z=a("ScrollingFrame",{Name="Results",BackgroundTransparency=1,BorderSizePixel=0,Position=b(0,j+5),Size=d(1,0,1,-j-9),CanvasSize=d(),ScrollBarThickness=2,ScrollingDirection=Enum.ScrollingDirection.Y,ZIndex=2},w)
f(z,{ScrollBarImageColor3="Accent"})
local A=f(ao(z,{FontFace=at,TextSize=13,TextXAlignment=am.Center,Size=d(1,0,0,k),ZIndex=3}),{TextColor3="TextMuted"})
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
G={Button=a("TextButton",{Name="Result",Text="",AutoButtonColor=false,BackgroundTransparency=1,Position=b(6,(F-1)*k),Size=d(1,-12,0,k),ZIndex=3},z)}
local H=f(a("Frame",{Size=d(1,0,1,-2),BackgroundTransparency=1,BorderSizePixel=0,ZIndex=2},G.Button),{BackgroundColor3="LensTint"})
al(H,8)
G.Name=f(ao(G.Button,{FontFace=at,TextSize=13,Position=b(10,4),Size=b(i-34,16),ZIndex=4}),{TextColor3="TextPrimary"})
G.Path=f(ao(G.Button,{FontFace=at,TextSize=11,Position=b(10,20),Size=b(i-34,14),ZIndex=4}),{TextColor3="TextMuted"})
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
z.CanvasPosition,z.CanvasSize=Vector2.zero,b(0,G*k)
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
function c.Answer(k,l,m,n)
local o=n and 1 or m=="LensTint"and.84 or.1
local p=f(a("TextButton",{Name="Answer",Text=tostring(l),AutoButtonColor=false,BorderSizePixel=0,BackgroundTransparency=o,TextSize=13,TextTruncate=Enum.TextTruncate.AtEnd,ZIndex=3},k),{BackgroundColor3=m,FontFace=a5.Bold.FontFace,TextColor3=function()
return if m=="Accent"then aF()elseif m=="Danger"then(c.Luminance(e.Danger)>.45 and e.Ink or aq(1,1,1))else e.TextPrimary end})
al(p,9)
aU(p)
p.MouseEnter:Connect(function()
ac(p,h.Hover,{BackgroundTransparency=o-.08})end)
p.MouseLeave:Connect(function()
ac(p,h.Leave,{BackgroundTransparency=o})end)
return p end
cr=function(k)
local l=k.Window
function k:Ask(m,n)
local o=tostring(m.Description or m.Text or"")
local p=b1:GetTextSize(o,13*aS(),Enum.Font.GothamMedium,ab((i-j*2)/aw.Room/1.05,2000))
local q=o~=""and math.ceil(p.Y*1.04)+4 or 0
local r=j+20+(q>0 and q+6 or 0)+16+32+j
local s=a("Frame",{Name="Dialog",Size=b(i,0),ClipsDescendants=true})
bm(s,14,40)
f(ao(s,{Name="Title",Text=tostring(m.Title or"Are you sure?"),TextSize=15,Position=b(j,j),Size=b(i-j*2,20),ZIndex=3}),{TextColor3="TextPrimary"})
f(ao(s,{Name="Description",Text=o,FontFace=at,TextSize=13,RichText=true,TextWrapped=true,TextTruncate=Enum.TextTruncate.None,TextYAlignment=Enum.TextYAlignment.Top,Position=b(j,j+26),Size=b(i-j*2,q),ZIndex=3}),{TextColor3="TextSecondary"})
local t=n
if t then
k:PlacePopup(s,t,8,r)else
local u=k.Holder.Size
s.Position=b(af((u.X.Offset-i)/2),af(ad(8,(u.Y.Offset-r)/2)))
t=a("Frame",{Name="Middle",BackgroundTransparency=1,AnchorPoint=ab(.5,.5),Position=d(.5,0,0,s.Position.Y.Offset+r/2),Size=b(80,2)},k.Holder)end
local u={}
local v=m.Buttons or{{Text="Cancel"},{Text="OK",Func=m.Func,Primary=true}}
local w=(i-j*2-8*(#v-1))/ad(1,#v)
for x,y in ipairs(v)do
if typeof(y)=="string"then
y={Text=y}end
local z=c.Answer(s,y.Text or y[1]or"OK",y.Risky and"Danger"or y.Primary and"Accent"or"LensTint")
z.Position,z.Size=b(j+(x-1)*(w+8),r-j-32),b(w,32)
z.MouseButton1Click:Connect(function()
ar"Press"
u:Dismiss()
g:SafeCallback(y.Func or y.Callback)end)end
local x=h.Pour(k,s,t,i,r,true)
local y=a("TextButton",{Name="Shade",Text="",AutoButtonColor=false,BackgroundColor3=aq(),BackgroundTransparency=1,BorderSizePixel=0,Size=ag(1,1),ZIndex=0},x.Shell)
al(y,g.CornerRadius)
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
if not g.Toggled then
g:Toggle(true)end
return k:Ask(typeof(m)=="table"and m or n or{})end end end
do
local i,j,k=48,16,220
local l={FontFace=at,TextWrapped=true,TextTruncate=Enum.TextTruncate.None,AutomaticSize=Enum.AutomaticSize.Y,Size=ag(1,0)}
local m={Primary="Accent",Destructive="Danger"}
local n={Title="FishyUI",IconSize=b(30,30),LoadingIconTweenTime=1,CurrentStep=0,TotalSteps=10,ShowSidebar=false,AutoResizeHeight=false,AlwaysOnTop=true,WindowWidth=450,WindowHeight=275,ContentWidth=450,SidebarWidth=250,IsError=false,Destroyed=false}
function g:CreateLoading(o)
if self.ActiveLoading then
warn"[FishyUI] there is a loading screen already"
return self.ActiveLoading end
cU(self)
local p=aW(n,o)
p.BaseWindowHeight,p.WindowErrorHeight=p.WindowHeight,p.WindowHeight
local q={Info=p,Window={}}
local r,s,t,u=cV(q,"Loading",c.Current.set.WindowCorner or self.CornerRadius,p.AlwaysOnTop)
p.ScreenGui=r
s.Position,s.Visible,u.Active,t.Scale=ag(.5,.5),true,true,.9
cr(q)
local function v(w,x,y)
return a("Frame",{Name=w,BackgroundTransparency=1,LayoutOrder=y,ZIndex=3},x)end
local function w(x,y,z,A)
local B,C=c.Picture(y)
return B and f(a("ImageLabel",{BackgroundTransparency=1,Image=B,ImageRectOffset=C,ImageRectSize=C and ab(aA,aA),ScaleType=Enum.ScaleType.Fit,AnchorPoint=ab(.5,.5),Position=ag(.5,.5),Size=z},x),{ImageColor3=function()
return A or C and e.Accent or aq(1,1,1)end})end
local x,y=v("TopBar",u),j
x.Active=true
x.InputBegan:Connect(function(z)
if not aJ(z)then
return end
local A,B=z.Position,s.Position
aM(z,function(C)
s.Position=B+b(C.X-A.X,C.Y-A.Y)end)end)
local z=w(x,p.Icon,p.IconSize)
if z then
local A=p.IconSize.X.Offset
z.Position,y=d(0,j+A/2,.5,0),j+A+10 end
f(ao(x,{Text=p.Title,TextSize=16,Position=b(y,0),Size=d(1,-y-j,1,0)}),{TextColor3="TextPrimary"})
f(a("Frame",{Position=d(0,j,1,0),Size=d(1,-j*2,0,1),BackgroundTransparency=.82,BorderSizePixel=0},x),{BackgroundColor3="Rim"})
local function A(B,C,D)
local E=v("Page",u)
E.Position=b(j,B)
return E,a0(E,C),function(F,G,H,I)
return f(ao(E,aW(l,{LayoutOrder=F,TextSize=G,TextXAlignment=D,FontFace=I or at})),{TextColor3=H})end end
local B,C,D=A(i,12,am.Center)
C.VerticalAlignment=Enum.VerticalAlignment.Center
local E=v("IconHolder",B,1)
E.Size=b(64,64)
local F,G=D(2,16,"TextPrimary",a2),D(3,13,"TextSecondary")
F.Visible,G.Visible=false,false
local H,I=v("Steps",B,4),aD()
local J,K=c.Bar(H,1,"TextMuted",I),c.Bar(H,2,"Accent",I)
local L=D(5,12,"TextMuted")
local M,N,O=A(i+j,8,am.Left)
M.Visible=false
O(1,16,"Danger",a2).Text="Error"
local P,Q=O(2,13,"TextSecondary"),v("Buttons",M,3)
Q.Size,Q.AutomaticSize=ag(1,0),Enum.AutomaticSize.Y
local R
local function S()
if R then
R:Cancel()end
E:ClearAllChildren()
local T=p.LoadingIconColor
local U=w(E,p.LoadingIcon,ag(1,1),T)
if not U then
local V=a("Frame",{BackgroundTransparency=1,Position=b(10,10),Size=b(44,44)},E)
a("UICorner",{CornerRadius=ap(.5,0)},V)
U=a("UIGradient",{Transparency=aL(0,0,.35,.1,.8,.85,1,.9)},f(a("UIStroke",{Thickness=4},V),{Color=function()
return T or e.Accent end}))end
local V=p.LoadingIconTweenTime
R=V>0 and ac(U,TweenInfo.new(V,Enum.EasingStyle.Linear,Enum.EasingDirection.Out,-1),{Rotation=360})end
c.Setters(p,{"LoadingIcon","LoadingIconColor","LoadingIconTweenTime"},S)
S()
local T=v("SideBar",u)
T.Visible=false
local U=a("Frame",{Position=b(0,8),Size=d(1,-8,1,-16)},T)
bB(U,10)
local V=f(a("ScrollingFrame",{BackgroundTransparency=1,BorderSizePixel=0,Size=ag(1,1),CanvasSize=d(),AutomaticCanvasSize=Enum.AutomaticSize.Y,ScrollBarThickness=2},U),{ScrollBarImageColor3="Rim"})
local W=ap(0,12)
a("UIPadding",{PaddingTop=W,PaddingBottom=W,PaddingLeft=W,PaddingRight=W},V)
a0(V,aa.ElementGap)
local X=bZ(q)
local Y,Z=X.Scope,bq(q,X)
function X.Attach()end
Z.Frame,Z.Container,Z.BoxHolder,Z.Tab,p.Sidebar=V,V,V,Z,Z
Z.Elements,Z.DependencyBoxes,Z.DependencyGroupboxes,Z.Tabboxes={},{},{},{}
function Z:Resize()end
local function _()
p.CurrentStep=ae(p.CurrentStep,0,p.TotalSteps)
local db=H.Size.X.Offset//a_
J(0,db,db,db*a_,.78)
K(0,af(db*p.CurrentStep/ad(1,p.TotalSteps)+.5),db,db*a_,0)
L.Text=string.format("%d/%d",p.CurrentStep,p.TotalSteps)end
c.Setters(p,{"CurrentStep","TotalSteps"},_)
local function db(dc)
return dc.AbsoluteContentSize.Y/t.Scale end
function p:UpdateLayout()
if p.Destroyed then
return end
local dc=p.ShowSidebar
local dd=dc and p.ContentWidth or p.WindowWidth
local de=dd-j*2
x.Size,M.Size=b(dd,i),b(de,0)
if p.IsError then
p:RecalculateErrorHeight()end
local df=p.IsError and p.WindowErrorHeight or p.WindowHeight
B.Size=b(de,df-i)
H.Size=b(ae(de*.7//a_,1,aP)*a_,4)
_()
local dg,dh=b8(),ab(dd,df)
if g.IsMobile and dg.X<dg.Y then
T.Position,T.Size=b(8,df),b(dd-8,k)
if dc then
dh+=ab(0,k)end else
T.Position,T.Size=b(dd,0),b(p.SidebarWidth,df)
if dc then
dh+=ab(p.SidebarWidth,0)end end
ac(t,h.Move,{Scale=ai(g.IsMobile and.8 or 1,dg.X*aa.ViewportFill/dh.X,dg.Y*aa.ViewportFill/dh.Y)*g.DPIScale})
ac(s,s.Size.X.Offset>0 and h.Move or h.Now,{Size=b(dh.X,dh.Y)})
if dc==not Y.hidden then
return end
Y.hidden=not dc
if dc then
T.Visible=true
X:Schedule()
cC(Y)
X:CatchUp()else
as(h.Move.Time,function()
T.Visible=not Y.hidden end)end end
c.Setters(p,{"WindowHeight","WindowWidth","ContentWidth","SidebarWidth"},p.UpdateLayout)
function p:RecalculateLoadingHeight()
if p.AutoResizeHeight then
p.WindowHeight=ad(p.BaseWindowHeight,i+j*3+db(C))end end
function p:RecalculateErrorHeight()
p.WindowErrorHeight=i+j*2+db(N)end
local function dc(dd,de)
dd.Text,dd.Visible=de,de~=""
p:RecalculateLoadingHeight()
p:UpdateLayout()end
function p:SetMessage(dd)
dc(F,dd)end
function p:SetDescription(dd)
dc(G,dd)end
function p:ShowSidebarPage(dd)
p.ShowSidebar=dd
p:UpdateLayout()end
function p:SetErrorMessage(dd)
dc(P,dd)end
function p:ShowErrorPage(dd)
p.IsError,B.Visible,M.Visible=dd,not dd,dd
p:ShowSidebarPage(p.ShowSidebar and not dd)end
function p:SetErrorButtons(dd)
Q:ClearAllChildren()
a("UIListLayout",{FillDirection=Enum.FillDirection.Horizontal,HorizontalAlignment=Enum.HorizontalAlignment.Right,Padding=ap(0,8),Wraps=true},Q)
for de,df in pairs(dd)do
local dg=df.Variant or"Primary"
local dh=c.Answer(Q,df.Title or de,m[dg]or"LensTint",dg=="Ghost")
dh.Size=b(aE(dh.Text,13,Enum.Font.GothamBold)+30,30)
dh.MouseButton1Click:Connect(function()
ar"Press"
g:SafeCallback(df.Callback,p)end)end
p:UpdateLayout()end
function p:Destroy()
if p.Destroyed then
return end
p.Destroyed,g.ActiveLoading=true,nil
q:ClosePopup()
if R then
R:Cancel()end
r:Destroy()
table.remove(bu,table.find(bu,Y))
task.defer(cz)
if not g.Toggled then
g:Toggle(true)end end
function p:Continue()
p:Destroy()end
if self.Toggled then
self:Toggle(false)end
self.ActiveLoading=p
bT(r)
p:UpdateLayout()
r:GetPropertyChangedSignal"AbsoluteSize":Connect(p.UpdateLayout)
return p end end
do
function g:Toggle(i)
if self.Unloaded or not self.Window then
return end
if i==nil then
i=not self.Toggled end
if i and self.ActiveLoading then
return end
local j=self.Window._W
if j and j.Customizing and not i then
j.Customizing.Close(true)end
self.Toggled=i
if not i then
aB.Release()end
self.Window:_setVisible(i)end
function g:_showLook(i,j)
if self.Unloaded then
return end
local k=false
for l in pairs(c.Settings)do
k=k or i.set[l]~=c.Current.set[l]end
c.Current=i
local l,m=c.Resolve(i)
if self.ThemeMorph then
self.ThemeMorph:Disconnect()
self.ThemeMorph=nil end
self.Theme=i.name or c.DEFAULT_NAME
local function n()
c.Painted=m
for o,p in pairs(l)do
e[o]=p end
bk()
b7()
self:UpdateKeybindFrame()
local o=self.Window and self.Window._W
if o and o.Customizing then
o.Customizing.Refresh()end end
if bX()then
k=true end
local o=self.Window
local p=o and o._W
if k then
an.Apply()end
if p and k then
o:SetCornerRadius(i.set.WindowCorner or p.Info.OwnCornerRadius)end
if j and j>0 then
local q,r,s={},0,0
for t in pairs(l)do
q[t]=e[t]end
local t={}
for u in pairs(c.Painted)do
t[u]=true end
for u in pairs(m)do
t[u]=true end
local u={}
for v in pairs(t)do
local w,x=c.Painted[v],m[v]
if w and x then
u[v]={a=w,b=x}end end
c.Painted=table.clone(m)
local v=p and p.Holder.Visible and cB(o)
self.ThemeMorph=ba.Heartbeat:Connect(function(w)
r+=w
if r>=j then
self.ThemeMorph:Disconnect()
self.ThemeMorph=nil
return n()end
if r-s<1/61 then
return end
s=r
local x=cs:GetValue(r/j,Enum.EasingStyle.Quint,Enum.EasingDirection.Out)
for y,z in pairs(l)do
local A=q[y]
if typeof(A)=="number"then
e[y]=A+(z-A)*x elseif A then
e[y]=A:Lerp(z,x)end end
for y,z in pairs(u)do
local A={}
for B=0,4 do
local C=B/4
A[B+1]=ColorSequenceKeypoint.new(C,c.Sample(z.a.Stops,C):Lerp(c.Sample(z.b.Stops,C),x))end
c.Painted[y]={Sequence=ColorSequence.new(A),Color=z.b.Color,Stops=z.b.Stops,Angle=z.a.Angle+(z.b.Angle-z.a.Angle)*x}end
bk(true,not(p and p.Holder.Visible),v and v())end)else
n()end
if p then
p:OnThemeChanged()
if o.OnThemeChanged then
task.spawn(o.OnThemeChanged,self.Theme)end end end
function g:_mayRestyle()
return not c.Current.mine or self.PlayerActed==true end
function g:SetTheme(i)
if self.Unloaded then
return false end
local j=c.Find(i)
if not j and not rawget(aI,i)then
return i==c.DEFAULT_NAME end
if not self:_mayRestyle()then
return true end
local k=j and c.Copy(j.look)or{base=i,paint={},set={}}
k.name,k.mine=i,j~=nil
self.AccentGradient=nil
self:_showLook(k,ct)
c.Save()
return true end
function g:SetAccentGradient(i)
self.AccentGradient=i
if not self:_mayRestyle()then
return end
local j
if i then
j={}
for k,l in ipairs(i.Keypoints)do
aj(j,{color=l.Value,position=l.Time})end end
c.Current.paint.Accent=j and{stops=j,angle=0}or nil
local k,l=c.Resolve(c.Current)
c.Painted=l
e.Accent,e.AccentDeep=k.Accent,k.AccentDeep
bk(true)
local m=self.Window and self.Window._W
if m and m.Customizing then
m.Customizing.Refresh()end end
function g:FactoryReset()
c7()
ci()
self.AccentGradient=nil
self:_showLook({base=c.START,paint={},set={}},ct)
c.Save()
return true end
local i={BackgroundColor="PaneMid",MainColor="PaneTop",AccentColor="AccentDeep",OutlineColor="Rim",FontColor="TextPrimary",RedColor="Danger",DarkColor="PaneBottom"}
function g:ApplyScheme(j)
if typeof(j)~="table"then
return false end
if not self:_mayRestyle()then
return true end
local k=c.Copy(c.Current)
k.tokens=k.tokens or{}
for l,m in pairs(j)do
local n=i[l]or l
local o=e[n]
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
l.Deep=m and l.PaneMid:Lerp(aq(),.62)or aq(1,1,1)
l.CardFill=j.CardFill or(m and.5 or.64)
l.Ink=(l.PaneBottom or e.PaneBottom):Lerp(aq(),m and.3 or.8)end
if j.PaneTransparency and not j.WindowClear then
l.WindowClear,l.PopupClear=ai(j.PaneTransparency*.5,.16),0 end
self:_showLook(k)
if self.PlayerActed then
c.Save()end
return true end
function g:GetScheme()
local j={}
for k,l in pairs(e)do
j[k]=l end
return j end
function g:SetCursor()
return true end
function g:SetDPIScale(j)
self.DPIScale=j/100
if self.Window then
self.Window:_rescale()end
if self.ActiveLoading then
self.ActiveLoading:UpdateLayout()end end
function g:OnUnload(j)
aj(self.UnloadSignals,j)end
function g:Unload()
if self.Unloaded then
return end
if self.Window and self.Window._W.Customizing then
self.Window._W.Customizing.Close(true)end
self.Unloaded=true
if self.ThemeMorph then
self.ThemeMorph:Disconnect()end
ak.Stop()
av.Stop()
aB.Stop()
for j in pairs(table.clone(bR))do
j()end
for j,k in ipairs(self.Signals)do
pcall(function()
k:Disconnect()end)end
for j,k in ipairs(self.UnloadSignals)do
task.spawn(k)end
if self.ActiveLoading then
self.ActiveLoading:Destroy()end
if self.ScreenGui then
pcall(function()
self.ScreenGui:Destroy()end)end
table.clear(a9)
table.clear(a1)
if aR then
pcall(function()
aR:Destroy()end)end
if br then
pcall(function()
br:Destroy()end)end
for j,k in pairs(bH)do
pcall(function()
k:Destroy()end)
bH[j]=nil end
table.clear(self.Registry)
table.clear(bi)
table.clear(bO)
table.clear(bu)
table.clear(bj.Members)
table.clear(an.Bound)
table.clear(bc)
table.clear(ax.New)
table.clear(ax.Lists)end
((typeof(getgenv)=="function"and getgenv())or _G).Library=g
return g end
