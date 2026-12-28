-- Generated from src/ by tools/build.sh: edit src/, not this. To write a script with it, read API.md instead.
--[[
    FishyUI — liquid glass UI library by Fishy Studios
    Drop-in API replacement for deividcomsono/Obsidian

    Target : Roblox client, Luau, any executor. Also previews in Studio edit mode.
    Load   : loadstring(game:HttpGet("https://raw.githubusercontent.com/centvindisc-byte/FishyUI/main/Library.lua"))()
]]
local d,b,ag,ap,ab,aq,ad,ai,ae,af,ah,aj,am,as,aJ,aL,az,aC,aG,aQ,aw=UDim2.new,UDim2.fromOffset,UDim2.fromScale,UDim.new,Vector2.new,Color3.new,math.max,math.min,math.clamp,math.floor,math.abs,table.insert,Enum.TextXAlignment,task.delay,ColorSequenceKeypoint.new,ColorSequence.new,Enum.AutomaticSize,Enum.UserInputType,Enum.TextTruncate,Enum.ApplyStrokeMode,Enum.Font
local function aN(i)
local j=game:GetService(i)
return typeof(cloneref)=="function"and cloneref(j)or j end
local bz=aN"GuiService"
local bQ=aN"HttpService"
local a_=aN"Players"
local bh=aN"RunService"
local b8=aN"TextService"
local cz=aN"TweenService"
local aM=aN"UserInputService"
local bA=aN"Workspace"
local function aS(...)
local i,j={},{...}
for k=1,#j,2 do
aj(i,NumberSequenceKeypoint.new(j[k],j[k+1]))end
return NumberSequence.new(i)end
local a9=Font.fromEnum(aw.GothamBold)
local at=Font.new(a9.Family,Enum.FontWeight.Medium)
local bR=Font.fromEnum(aw.RobotoMono)
local ax={Bold=a9,Medium=at,Mono=bR,Room=1}
local aO={Dusk={"323337 292A2E 232427 B2B5C0 AAADB8 8C8F9A D6D9E4 0E0E11 9DB3E0 7B93C8 F4F5F9 A8ABB6 060609 F1F2F6 BABDC7 9497A2","0.04 0.88 0.72 0.97 0.94 0.62 0.62",Deep="191A1D",CardFill=.66,Calm=.6},Slate={"242933 1A1E26 14171E 96A4BC 92A0B8 74829C C8D6EE 06080C 86AAD2 6A8FBB F2F6FB 98A4B8 020408 EEF2F8 B0BACA 8893A6","0.04 0.88 0.72 0.97 0.94 0.62 0.62",Deep="0F1218",CardFill=.66,Calm=.6},Sand={"353332 2A2827 222120 BEB8B0 B6B0A8 98928A E6DFD6 100F0E D6BA96 BFA079 FAF7F3 B4AEA6 080706 F5F3F0 C5C0B9 A09A92","0.04 0.88 0.72 0.97 0.94 0.62 0.62",Deep="1B1A19",CardFill=.66,Calm=.6},Amethyst={"261642 0F091B 07030F E2D2FF E8E0FF C0A6F8 DECEFF 000000 CD91FF 9D5BFF FFFFFF B2A0CD 030108 F8F6FD C0B7D8 968BB4","0.3 0.66 0.5 0.9 0.94 0.72 0.55"},Glacier={"183250 0A1526 040712 CEEAFF DEF0FF 94C6F4 C8E6FF 000814 7CD0FF 3E96EE FFFFFF 9AB8D2 01040A F4FAFF B4CCE2 809AB4","0.44 0.46 0.34 0.82 0.93 0.66 0.62"},Sakura={"4E1E38 1C0A18 0B040C FFD8EA FFE4F0 F6A2CC FFD2E6 0A0006 FF8EC2 E85298 FFFFFF D6AAC0 080206 FFF7FB E6C0D2 B28A9E","0.3 0.62 0.48 0.9 0.94 0.72 0.55"},Aurora={"10423E 091822 0D0618 C6FFEC D6FFF2 96CEEE BEFAE4 000808 62F2C2 26C696 FFFFFF 9ACEC0 010606 F2FFFA B0DED0 7CAA9E","0.3 0.6 0.45 0.88 0.94 0.72 0.55"},Onyx={"24221F 131211 0A0A09 96886E D2C4AA 968468 ECD4A4 000000 EAC278 C69646 FCF6EA ACA292 000000 F6F1E8 C0B7A8 8A8276","0.04 0.9 0.7 1 0.95 0.6 0.35"},Frost={"FCFDFF EAEFF8 D6DEEE A0AECC FFFFFF CED8EC 2E4074 2E4074 4070F0 2852D6 FFFFFF 606A84 1E2848 161A28 465068 7A8498","0.16 0.3 0.42 0.78 0.95 0.93 0.72"},Neon={"240836 0D0419 04020C FF54CC FF8CDE 5CDEFF FF7ADE 000000 48ECFF FF48C0 FFFFFF CC98E0 961496 FFF4FC DEB6E8 A27AB2","0.2 0.42 0.08 1 0.95 0.58 0.62"},Ember={"522610 1F0E08 0C0604 FFD6B2 FFE4CC F0A064 FFD0A2 080200 FF9E4A E86A28 FFFAF4 D6B092 0A0402 FFF8F0 E8C4A8 B08A6E","0.28 0.62 0.5 0.88 0.94 0.72 0.55"},Midnight={"08080A 030304 000000 484854 787882 50505A FFFFFF FFFFFF 8EA2FF 6270F2 F2F2F8 8E8E98 000000 EEEEF4 A2A2AC 666670","0.02 1 0.25 1 0.965 0.95 0.3"},Smoke={"303036 151518 08080A ECECF2 F0F0F6 B2B2BE F0F0F8 000000 EEEEF6 AAAAB8 1C1C20 AAAAB2 000000 F8F8FA C0C0C6 8C8C94","0.34 0.6 0.55 0.88 0.94 0.72 0.55"}}
for i,j in pairs(aO)do
local k={"PaneTop PaneMid PaneBottom Rim EdgeMid EdgeLow LensTint Field Accent AccentDeep Knob Glyph Shadow TextPrimary TextSecondary TextMuted","PaneTransparency EdgeTransparency BorderTransparency SheenTransparency CardTransparency FieldTransparency ShadowTransparency"}
local l={Deep=j.Deep and Color3.fromHex(j.Deep),CardFill=j.CardFill,Calm=j.Calm}
for m,n in ipairs(k)do
local o=j[m]:gmatch"%S+"
for p in n:gmatch"%S+"do
l[p]=if m==1 then Color3.fromHex(o())else tonumber(o())end end
aO[i]=l end
for i,j in pairs(aO)do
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
local e=table.clone(aO.Dusk)
local aR="FishyUI"
local bS=aR.."/theme.txt"
local cA=.45
local c={MAX_STOPS=8,FILE=aR.."/looks.json",DEFAULT_NAME="My look",START="Dusk",READABLE=3.4,Parts={{Key="Window",Fill=true},{Key="Sidebar",Fill=true},{Key="Cards",Fill=true},{Key="Toggles",Fill=true},{Key="Sliders",Fill=true},{Key="Accent",Fill=true},{Key="Buttons",Fill=true},{Key="Fields",Fill=true},{Key="Tabs",Fill=true},{Key="Popups",Fill=true},{Key="Titles"},{Key="Text"},{Key="Small",Name="Small text"},{Key="Icons"},{Key="Knobs"},{Key="Borders"},{Key="Edge",Name="Edge light"},{Key="Shadow"}},PartNamed={},Settings={Clear={0,60,"a"},Cards={0,100,"b"},Edge={0,100,"c"},Shine={0,60,"d"},Shadow={0,100,"e"},Popups={0,40,"f"},WindowCorner={0,28,"g"},CardCorner={0,20,"h"},ButtonCorner={0,16,"i"},SwitchCorner={0,12,"j"},SliderHeight={12,28,"k"},Border={0,3,"l"},Weight={100,900,"m"},TextSize={85,120,"n"}},Current={base="Dusk",paint={},set={}},Saved={},Fonts={},Painted={}}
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
local j={aJ(0,i[1].color)}
local k=0
for l,m in ipairs(i)do
local n=ae(m.position,0,1)
if n>k+.001 and n<.998 then
aj(j,aJ(n,m.color))
k=n end end
aj(j,aJ(1,i[#i].color))
return aL(j)end
function c.Readable(i,j,k,l)
local m=c.Luminance(j)>.4 and aq()or aq(1,1,1)
for n=1,40 do
if c.Contrast(k:Lerp(i,l),j)>=c.READABLE then
break end
i=i:Lerp(m,.06)end
return i end
function c.Resolve(i)
local j=table.clone(aO[i.base]or aO.Amethyst)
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
if m=="b"and rawget(aO,n)then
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
while j==c.DEFAULT_NAME or rawget(aO,j)or c.Find(j)do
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
if typeof(isfolder)=="function"and typeof(makefolder)=="function"and not isfolder(aR)then
makefolder(aR)end
writefile(c.FILE,bQ:JSONEncode{version=2,current=c.Encode(c.Current),mine=c.Current.mine==true,saved=i})end)end
function c.Load()
if typeof(readfile)~="function"or typeof(isfile)~="function"then
return nil end
local i
pcall(function()
if isfile(c.FILE)then
local j=bQ:JSONDecode(readfile(c.FILE))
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
aj(c.Saved,{name=n,look=m})end end elseif isfile(bS)then
local j=readfile(bS)
if j~="Amethyst"and rawget(aO,j)then
i={base=j,paint={},set={}}end end end)
return i end
local bT={c.DEFAULT_NAME}
function c.Find(i)
for j,k in ipairs(c.Saved)do
if k.name==i then
return k,j end end
return nil end
function c.Relist()
table.clear(bT)
aj(bT,c.DEFAULT_NAME)
for i,j in ipairs(c.Saved)do
aj(bT,j.name)end end
setmetatable(aO,{__index=function(i,j)
if j==c.DEFAULT_NAME then
return e end
local k=c.Find(j)
return k and(c.Resolve(k.look))or nil end})
local function aK()
local i=e.Accent
local j=.3*i.R+.59*i.G+.11*i.B>.55
return j and e.Ink or aq(1,1,1)end
local function b9()
if c.Painted.Window then
return c.Painted.Window.Sequence end
local i=e.LensTint
local j=aq(i.R*.6,i.G*.6,i.B*.6)
local k=if e.PaneMid.G<.5 then ai(e.PaneTransparency,.3)*.9 else 0
return aL{aJ(.0,e.PaneTop:Lerp(j,k)),aJ(.5,e.PaneMid:Lerp(j,k)),aJ(1.0,e.PaneBottom:Lerp(j,k))}end
local function c2()
return aL{aJ(.00,c.Current.paint.Edge and e.EdgeMid or aq(1,1,1)),aJ(.40,e.EdgeMid),aJ(1.00,e.EdgeLow)}end
local function cB()
local i=e.SheenTransparency
return aS(0,i,.55,i+(1-i)*.65,1,1)end
local cC={GlassEdge="rbxassetid://108437916503362",GlassGlow="rbxassetid://99623734860368",Spark="rbxassetid://86707188750389"}
local function bi(i,j)
return TweenInfo.new(i,Enum.EasingStyle[j],Enum.EasingDirection.Out)end
local h={Now=bi(0,"Quad"),Press=bi(.1,"Quad"),Hover=bi(.18,"Quart"),Leave=bi(.32,"Quart"),Enter=bi(.26,"Quint"),Exit=bi(.16,"Quad"),Move=bi(.4,"Quint")}
local aa={ViewportFill=.94,MinWindow=ab(600,400),FooterHeight=28,ResizeGrip=18,HeaderButton=32,HeaderButtons=3,SliceBaseRadius=18,GlowRingInset=28,SidebarWidth=208,SidebarInset=12,BrandHeight=56,TabHeight=38,TabGap=4,TabRadius=10,IconX=12,IconSize=16,SubHeight=28,DrawerPadTop=2,DrawerPadBottom=6,BeadHeight=24,DragHold=.22,DragSlop=8,LiftScale=1.03,PageHeaderHeight=60,PagePadding=14,ColumnGap=12,CardPadding=12,CardRadius=12,ElementGap=8,Grip=72,TapSlop=6,PingGood=100,PingFair=200}
aa.RailX=aa.IconX+aa.IconSize/2
aa.SubLabelX=aa.RailX+14
aa.HeaderReserve=14+aa.HeaderButtons*aa.HeaderButton+14
local au={Quick=900,Move=420,Glide=150,Give=.9}
local bU={TabLens={Height=aa.TabHeight,MaxStretch=22,StretchPerSpeed=.045,Squash=5,PressX=4,PressY=2,FlareRest=.62,FlarePeak=.24},Bead={Height=aa.BeadHeight,MaxStretch=9,StretchPerSpeed=.035,Squash=1,PressX=0,PressY=0},Slot={Height=aa.TabHeight,MaxStretch=12,StretchPerSpeed=.04,Squash=3,PressX=0,PressY=0},ListLens={Height=28,MaxStretch=10,StretchPerSpeed=.03,Squash=3,PressX=0,PressY=0}}
local g={LocalPlayer=a_.LocalPlayer,IsMobile=aM.TouchEnabled and not aM.KeyboardEnabled,ScreenGui=nil,Window=nil,KeybindFrame=nil,Toggled=false,Unloaded=false,Options={},Toggles={},Labels={},Buttons={},DependencyBoxes={},Signals={},UnloadSignals={},Icons={},Themes=aO,ThemeOrder=bT,Theme=c.DEFAULT_NAME,StartTheme=c.START,Language="en",FontFamily="Gotham",AccentGradient=nil,Registry={},ActivityLog={},ActivityListeners={},CornerRadius=14,DPIScale=1,NotifySide="Right",ShowCustomCursor=true,Cursor="Default",CursorStyles={"Default"},ForceCheckbox=false,ShowToggleFrameInKeybinds=true,ToggleKeybind=Enum.KeyCode.RightControl,Scheme={BackgroundColor=e.PaneMid,MainColor=e.PaneTop,AccentColor=e.AccentDeep,OutlineColor=e.PaneTop,FontColor=e.TextPrimary,RedColor=e.Danger,DarkColor=e.PaneBottom,WhiteColor=aq(1,1,1),Font=a9}}
local function a(i,j,k)
local l=Instance.new(i)
for m,n in pairs(j)do
l[m]=n end
if k then
l.Parent=k end
return l end
local function ac(i,j,k)
local l=cz:Create(i,j,k)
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
local function cD(i)
i.Thickness=an.Get("Border",1)end
function an.Border(i,j)
local k=a("UIStroke",{ApplyStrokeMode=aQ.Border,Transparency=j},i)
an.Bound[k]=cD
if an.Get("Border",1)~=1 then
cD(k)end
return k end
local bj={}
local function aZ()
return an.Get("TextSize",100)/100 end
local function a0(i)
local j=i.TextSize
bj[i]=j
if aZ()~=1 then
i.TextSize=j*aZ()end
return i end
function an.Apply()
local i=aZ()
for j,k in pairs(bj)do
if j.Parent==nil then
bj[j]=nil else
j.TextSize=k*i end end
for j,k in pairs(an.Bound)do
if j.Parent==nil then
an.Bound[j]=nil else
k(j)end end end
local ar
local function ca(i)
if typeof(i)=="function"then
return i()end
return e[i]end
local function cE(i)
for j,k in ipairs(i)do
local l=g.Registry[k[1]]
k[3]=k[3]or l and l[k[2]]or k[1][k[2]]end
return function(j,k)
for l,m in ipairs(i)do
local n=m[3]
if typeof(n)~="number"then
n=ca(n)end
local o=1-(1-n)*j
if m[4]then
m[4]:Cancel()end
m[4]=k and ac(m[1],k,{[m[2]]=o})
if not k then
m[1][m[2]]=o end end end end
local bp={}
local ba=nil
local bV={}
local bq={Members={}}
local bB={bq}
local function c3(i)
local j={hidden=i,stale=false,Members={}}
aj(bB,j)
return j end
local function cF(i)
local j=bV[i]or bq
j.Members[i],bV[i],bp[i],g.Registry[i]=nil,nil,nil,nil end
setmetatable(g.Registry,{__newindex=function(i,j,k)
rawset(i,j,k)
bq.Members[j]=k end})
local cb,cc=0,false
local function cG()
local i=g.Registry
for j in pairs(i)do
if j.Parent==nil then
cF(j)end end
for j in pairs(an.Bound)do
if j.Parent==nil then
an.Bound[j]=nil end end
for j in pairs(bj)do
if j.Parent==nil then
bj[j]=nil end end end
local function f(i,j)
local k=g.Registry[i]
local l=bp[i]
if not k then
k={}
rawset(g.Registry,i,k)
bV[i]=ba
local m=ba or bq
m.Members[i]=k
cb+=1
if cb>=1000 and not cc then
cc=true
task.defer(function()
cc,cb=false,0
if not g.Unloaded then
cG()end end)end end
if not l then
l={}
bp[i]=l end
for m,n in pairs(j)do
local o=ca(n)
k[m]=n
l[m]=o
i[m]=o end
return i end
local function cH(i,j,k)
if not k and i.Parent==nil then
return cF(i)end
local l=bp[i]
if not l then
l={}
bp[i]=l end
for m,n in pairs(j)do
local o=ca(n)
if l[m]~=o or not(k or m=="Rotation")then
l[m]=o
i[m]=o end end end
local function br(i,j,k)
for l,m in ipairs(bB)do
if m.hidden or(j and m~=bq)then
m.stale=true else
for n,o in pairs(m.Members)do
if not(k and k[n])then
cH(n,o,i)end end end end end
local function cI(i)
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
local function cJ(i)
if not i.stale then
return end
i.stale=false
for j,k in pairs(i.Members)do
cH(j,k,false)end end
local function aH()
local i={}
return function(j,k,l)
local m=i[j]
if not m then
m={}
i[j]=m elseif m[k]==l then
return end
m[k]=l
j[k]=l end end
local function bb()
local i=c.Painted.Accent
return i and i.Sequence or aL(e.AccentDeep,e.Accent)end
local function cK()
local i=c.Painted.Toggles
return i and i.Sequence or bb()end
local function c4()
local i=c.Painted.Sliders
return i and i.Sequence or bb()end
local cd=aL(aq(1,1,1))
local function a1(i,j,k)
return{Color=function()
local l=c.Painted[i]
if l then
return l.Sequence end
return k and k()or cd end,Rotation=function()
local l=c.Painted[i]
return l and l.Angle or j end}end
function g:Log(i)
aj(self.ActivityLog,1,{time=os.date"%H:%M:%S",title=tostring(i)})
while#self.ActivityLog>20 do
table.remove(self.ActivityLog)end
for j,k in ipairs(self.ActivityListeners)do
self:SafeCallback(k)end end
local function ce()
local i=g.Scheme
i.BackgroundColor=e.PaneMid
i.MainColor=e.PaneTop
i.AccentColor=e.AccentDeep
i.OutlineColor=e.PaneTop:Lerp(e.AccentDeep,.35)
i.FontColor=e.TextPrimary
i.DarkColor=e.PaneBottom end
local bc={Bold={FontFace=function()
return ax.Bold end},Medium={FontFace=function()
return ax.Medium end},Mono={FontFace=function()
return ax.Mono end}}
local ao
do
local i={BackgroundTransparency=1,TextSize=14,TextXAlignment=am.Left,TextTruncate=aG.AtEnd}
function ao(j,k,l)
local m=Instance.new"TextLabel"
for n,o in pairs(i)do
if k[n]==nil then
m[n]=o end end
for n,o in pairs(k)do
if n~="FontFace"then
m[n]=o end end
local n=k.FontFace
f(m,bc[if n==bR then"Mono"elseif n==at then"Medium"else"Bold"])
if not l then
a0(m)end
m.Parent=j
return m end end
local function aI(i,j,k)
local l=b8:GetTextSize(i,j,k,ab(4000,200)).X
return math.ceil(l*aZ()*ax.Room)end
local function a2(i,j)
local k={}
for l,m in pairs(i)do
k[l]=m end
for l,m in pairs(j or{})do
k[l]=m end
return k end
local bC,bD
local function a3()
if bC then
return bC end
local i=g.ScreenGui
local j=i and i.Parent and i.AbsoluteSize
if j and j.X>0 then
bC=j
return j end
local k=bA.CurrentCamera
return k and k.ViewportSize or ab(1280,720)end
local function cL()
local i=g.ScreenGui
if not(i and i.Parent)then
return bz:GetGuiInset().Y end
bD=bD or ad(0,-i.AbsolutePosition.Y)
return bD end
local function cf()
local i=bA.CurrentCamera
return i and i.ViewportSize or ab(1280,720)end
local function bW(i)
if typeof(i)=="number"then
return"rbxassetid://"..i end
if typeof(i)=="string"then
if i:match"^%w+://"then
return i end
if tonumber(i)then
return"rbxassetid://"..i end
return g.Icons[i]end
return nil end
local function c5(i)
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
local bX
do
local i={LeftShift="LShift",RightShift="RShift",LeftControl="LCtrl",RightControl="RCtrl",LeftAlt="LAlt",RightAlt="RAlt",LeftSuper="LCmd",RightSuper="RCmd",Return="Enter",Backspace="Back",CapsLock="Caps",Escape="Esc",PageUp="PgUp",PageDown="PgDn",MB1="MB1",MB2="MB2",MB3="MB3",Zero="0",One="1",Two="2",Three="3",Four="4",Five="5",Six="6",Seven="7",Eight="8",Nine="9"}
function bX(j)
if not j or j==""or j=="None"then
return"None"end
return i[j]or j end end
local function aP(i)
return i.UserInputType==aC.MouseButton1 or i.UserInputType==aC.Touch end
local bY={}
local function aT(i,j,k)
local l=i.UserInputType==aC.Touch
local m,n={os.clock()},{i.Position}
local o,p
local function q()
o:Disconnect()
p:Disconnect()
bY[q]=nil end
bY[q]=true
o=aM.InputChanged:Connect(function(r)
local s=r.UserInputType
if s~=aC.MouseMovement and s~=aC.Touch or l and r~=i then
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
local function bZ(i,j,k,l,m)
m=m or 0
i.InputBegan:Connect(function(n)
if not aP(n)then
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
aT(n,function(v)
k(q(v))end,l)end)end
local function c6()
local i,j=pcall(function()
return aN"Stats".Network.ServerStatsItem["Data Ping"]:GetValue()end)
if i and typeof(j)=="number"and j>0 then
return j end
local k=a_.LocalPlayer
if k then
local l,m=pcall(k.GetNetworkPing,k)
if l and typeof(m)=="number"and m>0 then
return m*1000 end end
return nil end
local function b_(i)
local j={}
if bh:IsStudio()and not bh:IsRunning()then
aj(j,aN"StarterGui")else
if typeof(gethui)=="function"then
local k,l=pcall(gethui)
if k and typeof(l)=="Instance"then
aj(j,l)end end
aj(j,aN"CoreGui")
if a_.LocalPlayer then
aj(j,a_.LocalPlayer:WaitForChild"PlayerGui")end end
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
ak.connection=bh.RenderStepped:Connect(function(j)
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
local function bE(i,j,k,l,m)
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
local function cM(i,j,k)
if typeof(k)=="number"then
i[j]=k else
f(i,{[j]=k})end end
local function b0(i,j,k,l)
local m=f(a("ImageLabel",{Name="GlassEdge",Size=ag(1,1),BackgroundTransparency=1,BorderSizePixel=0,Image=cC.GlassEdge,ScaleType=Enum.ScaleType.Slice,SliceCenter=Rect.new(50,50,78,78),SliceScale=ad(j,1)/aa.SliceBaseRadius,ZIndex=l or 1},i),{ImageColor3=function()
return c.Current.paint.Edge and aq(1,1,1)or e.Rim end})
cM(m,"ImageTransparency",k)
f(a("UIGradient",{Rotation=104,Transparency=aS(0,0,.50,.30,1,.08)},m),{Color=c2})
return m end
local function bs(i,j,k,l)
local m=f(a("ImageLabel",{Name="Shadow",AnchorPoint=ab(.5,.5),Position=ag(.5,.5),Size=d(1,j*2,1,j*2),BackgroundTransparency=1,Image=cC.GlassGlow,ScaleType=Enum.ScaleType.Slice,SliceCenter=Rect.new(50,50,78,78),SliceScale=j/aa.GlowRingInset,ZIndex=l or 0},i),{ImageColor3="Shadow"})
cM(m,"ImageTransparency",k)
return m end
local function c7(i,j,k,l)
local m=f(a("Frame",{Name="Specular",AnchorPoint=ab(.5,0),Position=d(.5,0,0,1),Size=d(1,-j,0,1),BackgroundColor3=aq(1,1,1),BorderSizePixel=0,ZIndex=l or 1},i),{BackgroundTransparency=function()
return 1-(1-k)*(1-e.Calm)end})
a("UIGradient",{Transparency=aS(0,1,.5,0,1,1)},m)
return m end
local function b1()
local i=e.PaneMid
return ae((i.R*.3+i.G*.6+i.B*.1-.35)/.3,0,1)end
local function bk(i)
local j,k=c.Painted.Popups,c.Painted.Window
if j then
return c.Sample(j.Stops,i)end
local l=if k and#k.Stops>1 then.3 else 1
local m=e.LensTint
local n=(1-b1())*(.2+.8*ae((ad(e.Rim.R,e.Rim.G,e.Rim.B)-.58)/.42,0,1))*(1-.7*e.Calm)
local o=aq(m.R*.54,m.G*.56,m.B*(.76-.2*e.Calm))
local p,q=e.PaneMid:Lerp(e.PaneTop,l):Lerp(o,.42*n),e.PaneMid:Lerp(o,.3*n)
local r=e.PaneMid:Lerp(e.PaneBottom,l):Lerp(o,.2*n):Lerp(e.AccentDeep,.08)
if i<.5 then
return p:Lerp(q,i*2)end
return q:Lerp(r,i*2-1)end
local function b2()
return aL{aJ(0,bk(0)),aJ(.5,bk(.5)),aJ(1,bk(1))}end
local function bl()
local i,j=bk(.5),e.Accent
for k=1,20 do
if c.Contrast(j,i)>=c.READABLE then
break end
j=j:Lerp(e.TextPrimary,.1)end
return j end
local function bF()
return ad(0,e.BorderTransparency-.12)end
local function cg(i,j,k,l)
i.BackgroundColor3=aq(1,1,1)
i.BorderSizePixel=0
f(i,{BackgroundTransparency=l and"WindowClear"or"PaneTransparency"})
local m=al(i,j)
local n=f(a("UIGradient",{Rotation=115},i),l and a1("Window",115,b9)or a1("Popups",90,b2))
if l then
f(n,{Transparency=function()
return aS(0,.05*(1-e.Calm),1,.08*(1-e.Calm))end})end
local o=f(an.Border(i),{Color="Rim",Transparency="BorderTransparency"})
a("UIGradient",{Rotation=110,Transparency=aS(0,0,.45,.72,1,.4)},o)
local p=c7(i,j*4,.35,k-1)
local q=b0(i,j,"EdgeTransparency",k)
return{Corner=m,Border=o,Specular=p,Edge=q}end
local function c8()
return 1-e.CardFill end
local function c9()
return c.Current.paint.Borders and.4 or.68+e.BorderTransparency*.3 end
local function cN(i)
return function()
return c.Painted[i]and aq(1,1,1)or e.Deep end end
local function ch()
return.5+.28*ad(b1(),e.Field.G)end
local function bG()
return if c.Current.paint.Borders then e.Rim else e.Rim:Lerp(e.LensTint,ad(b1(),.85))end
local function bt(i,j,k)
local l=cg(i,j,k)
f(i,{BackgroundTransparency="PopupClear"})
return l end
local bd,a4,bu,aU=1,2,3,4
local function bH(i,j)
local k={t=-1}
k.Clip=a("Frame",{Name="Join",BackgroundTransparency=1,ClipsDescendants=true,Visible=false,ZIndex=j},i)
k.Ring=a("Frame",{BackgroundTransparency=1,AnchorPoint=ab(.5,.5)},k.Clip)
local function l(m,n)
local o=a("Frame",{BackgroundTransparency=1,Position=b(n,n),Size=d(1,-n*2,1,-n*2),ZIndex=m},k.Ring)
a("UICorner",{CornerRadius=ap(.5,0)},o)
return a("UIStroke",{},o)end
k.GlassStroke,k.RimStroke=l(1,0),l(2,1)
f(k.RimStroke,{Color="Rim",Transparency=bF})
f(k.GlassStroke,{Color=function()
return bk(ad(0,k.t))end})
function k.Place(m,n,o,p,q,r,s,t,u)
m(k.Clip,"Visible",p>=1)
if p<1 then
return end
local v=3
local w=if n<=a4 then not o else o
local x,y,z,A
if n%2==1 then
x,y=w and q-p or s-v,n==bd and r or t-p
z,A=w and 0 or p+v,n==bd and p or 0
m(k.Clip,"Size",b(p+v,p))else
x,y=n==aU and q or s-p,w and r-p or t-v
z,A=n==aU and p or 0,w and 0 or p+v
m(k.Clip,"Size",b(p,p+v))end
m(k.Clip,"Position",b(x,y))
m(k.Ring,"Position",b(z,A))
m(k.Ring,"Size",b(p*2,p*2))
m(k.GlassStroke,"Thickness",math.ceil(p*.45)+v+2)
local B=af(ae((y+p/2)/ad(1,u),0,1)*20+.5)/20
if B~=k.t then
k.t=B
k.GlassStroke.Color=bk(B)end end
return k end
local function bI(i,j)
i.BorderSizePixel=0
f(i,{BackgroundColor3=cN"Cards",BackgroundTransparency=c8})
an.Corner(i,j,"CardCorner",12)
f(a("UIGradient",{},i),a1("Cards",90))
return f(an.Border(i),{Color="Rim",Transparency=c9})end
local function be(i,j,k)
local function l()
return not k and c.Painted.Fields end
i.BorderSizePixel=0
f(i,{BackgroundColor3=function()
return l()and aq(1,1,1)or e.Field end,BackgroundTransparency=function()
if l()then
return.12 end
return ai(e.FieldTransparency,.5+.4*ad(b1(),e.Field.G))end})
an.Corner(i,j,"ButtonCorner",9)
local m=a("UIGradient",{Transparency=aS(0,0,1,.35),Rotation=90},i)
if not k then
f(m,a1("Fields",90))end
return f(an.Border(i,.78),{Color=bG})end
local function cO(i,j,k,l)
local m=g.Registry[i].BackgroundTransparency
local function n()
local o=m()
return k.Disabled and o+(1-o)*.5 or o end
f(i,{BackgroundTransparency=n})
return function()
l.TextTransparency=k.Disabled and.5 or 0
i.BackgroundTransparency,j.Transparency=n(),k.Disabled and.9 or.78 end end
local function ci(i,j,k,l)
local m=a("Frame",{Name="Fill",BackgroundColor3=aq(1,1,1),BorderSizePixel=0,ZIndex=j},i)
f(a("UIGradient",{},m),{Color=k,Rotation=function()
local n=c.Painted[l]or c.Painted.Accent
return n and n.Angle or 0 end})
return m end
local function cj(i,j,k,l)
local m=f(a("Frame",{Name="Knob",AnchorPoint=ab(.5,.5),Size=b(j,j),BorderSizePixel=0,ZIndex=l},i),{BackgroundColor3=function()
return(c.Current.paint.Knobs or e.Knob.G>.5)and e.Knob or aq(1,1,1)end})
if k then
al(m,k)end
f(a("UIStroke",{Transparency=.65},m),{Color=function()
return c.Current.paint.Knobs and c.Luminance(e.Knob)<.2 and aq(1,1,1)or e.Ink end})
return m end
local function ck()
return c.Painted.Tabs and.25 or.62 end
local function bm(i,j,k,l,m)
local n=f(a("Frame",{Name="Lens",AnchorPoint=ab(.5,.5),Position=ag(.5,.5),Size=ag(1,1),BackgroundColor3=aq(1,1,1),BorderSizePixel=0,ZIndex=k},i),{BackgroundTransparency=ck})
al(n,j)
f(a("UIGradient",{Transparency=NumberSequence.new(0,m and 0 or.63)},n),a1("Tabs",0,bb))
if l then
f(a("UIStroke",{ApplyStrokeMode=aQ.Border,Transparency=.6},n),{Color="Accent"})end
return n end
local function bJ(i,j,k,l,m)
local n=a("Frame",{Name="Tile",AnchorPoint=ab(.5,.5),Size=b(k,l),BackgroundColor3=aq(1,1,1),BorderSizePixel=0,ZIndex=j},i)
al(n,m or 8)
f(a("UIGradient",{Rotation=45},n),{Color=bb})
return n end
local function da(i,j)
local k=ad(i.AbsoluteSize.X,i.AbsoluteSize.Y)
local l=f(a("Frame",{Name="Pulse",AnchorPoint=ab(.5,.5),Position=ag(.5,.5),Size=b(0,0),BackgroundTransparency=.72,BorderSizePixel=0,ZIndex=j or 5},i),{BackgroundColor3="Accent"})
al(l,999)
ac(l,h.Move,{Size=b(k*1.3,k*1.3),BackgroundTransparency=1})
as(h.Move.Time,function()
l:Destroy()end)end
local function cl(i,j,k)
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
local function db(i,j)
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
local function bv(i,j,k,l)
local m=k.Axis~="X"
local n,o=m and i.Position.X or i.Position.Y,m and i.Size.X or i.Size.Y
local p={Whole=true,value=0,velocity=0,target=0,targetFn=nil,length=k.Height or k.Width,press=0,pressVelocity=0,pressTarget=0,holdUntil=0}
local function q()
if p.targetFn then
return p.targetFn()end
return p.target end
local r=aH()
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
local ay={New={},Lists={}}
function ay.Clip(i,j)
local k=ay.Lists[i]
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
function ay.Look(i)
local j={}
for k in pairs(i)do
if ay.Lists[k]then
ay.Clip(k,j)end end
for k,l in pairs(j)do
k.Visible=l end end
function ay.Sort()
ay.Due=false
local i,j={},{}
for k,l in ipairs(ay.New)do
local m=l:FindFirstAncestorWhichIsA"ScrollingFrame"
if m then
local n=ay.Lists[m]
if not n then
n={}
ay.Lists[m]=n
local function o()
if#ay.New>0 then
ay.Sort()end
ay.Look{[m]=true}end
for p,q in ipairs{"CanvasPosition","AbsoluteSize","AbsoluteCanvasSize"}do
m:GetPropertyChangedSignal(q):Connect(o)end
m.Destroying:Connect(function()
ay.Lists[m]=nil end)end
aj(n,l)
i[m]=true elseif l.Parent and not l:FindFirstAncestorWhichIsA"ScreenGui"then
aj(j,l)end end
ay.New=j
ay.Look(i)end
function ay.Add(i)
aj(ay.New,i)
if ay.Due then
return end
ay.Due=true
as(0,ay.Sort)end
local function cP(i,j)
local k=a("Frame",{Name="Chevron",AnchorPoint=ab(.5,.5),BackgroundTransparency=1,Size=b(10,10),ZIndex=j},i)
local l={}
for m,n in ipairs{45,-45}do
l[m]=a("Frame",{AnchorPoint=ab(.5,.5),Position=d(.5,0,.5,m==1 and-2 or 2),Size=b(6,1.5),Rotation=n,BorderSizePixel=0,ZIndex=j},k)
ay.Add(l[m])end
return k,l end
local function dc(i,j)
local k=a("Frame",{Name="Check",AnchorPoint=ab(.5,.5),Position=ag(.5,.5),BackgroundTransparency=1,Size=b(12,12),ZIndex=j},i)
local l=f(a("Frame",{AnchorPoint=ab(.5,.5),Position=b(2.9,7.3),Size=b(0,2),Rotation=45,BorderSizePixel=0,ZIndex=j},k),{BackgroundColor3=aK})
local m=f(a("Frame",{AnchorPoint=ab(.5,.5),Position=b(7.3,5.6),Size=b(0,2),Rotation=-50,BorderSizePixel=0,ZIndex=j},k),{BackgroundColor3=aK})
al(l,1)
al(m,1)
ay.Add(l)
ay.Add(m)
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
local i=a_.LocalPlayer
if not i then
return end
local j,k=pcall(function()
return aN"LocalizationService":GetCountryRegionForPlayerAsync(i)end)
if j and typeof(k)=="string"and k~=""then
av.Region=k end end)
local function i()
av.Ping=c6()
av.Tell()end
local function j()
if g.Unloaded then
return end
i()
av.Timer=as(1,j)end
task.defer(j)end
local cm,bf={},nil
function av.CountFrames(i,j)
cm[i]=j or nil
if next(cm)==nil then
if bf then
bf:Disconnect()end
bf=nil elseif not bf then
local k,l,m=0,0,.25
bf=bh.Heartbeat:Connect(function(n)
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
table.clear(cm)
if bf then
bf:Disconnect()end
bf=nil
if av.Timer then
task.cancel(av.Timer)end
av.Timer=nil end
local bK=aR.."/setup.json"
local aA={TabOrder={},Folds={},FontFamily="Gotham",Pill=""}
local function bn()
if typeof(writefile)~="function"then
return end
pcall(function()
if typeof(isfolder)=="function"and typeof(makefolder)=="function"and not isfolder(aR)then
makefolder(aR)end
writefile(bK,bQ:JSONEncode(aA))end)end
local function dd()
if typeof(readfile)~="function"or typeof(isfile)~="function"then
return end
pcall(function()
if not isfile(bK)then
return end
local i=bQ:JSONDecode(readfile(bK))
if typeof(i)~="table"then
return end
for j,k in pairs(i)do
if typeof(k)==typeof(aA[j])then
aA[j]=k end end end)end
local function de()
aA.FontFamily,aA.Pill,aA.SoundEnabled,aA.SoundVolume,aA.TabOrder,aA.Folds="Gotham","",true,.6,{},{}
if typeof(delfile)=="function"and typeof(isfile)=="function"then
pcall(function()
if isfile(bK)then
delfile(bK)end
if isfile(bS)then
delfile(bS)end end)else
bn()end end
function g:SetLanguage()
return true end
function g:T(i)
return i=="factory_reset"and"Factory Reset"or i end
local bL={{Name="Gotham",Font=aw.Gotham,Weights={400,500,700,900}},{Name="Builder",Font=aw.BuilderSans},{Name="Roboto",Font=aw.Roboto},{Name="Nunito",Font=aw.Nunito,Label=11},{Name="Ubuntu",Font=aw.Ubuntu},{Name="Source",Font=aw.SourceSans,Label=12},{Name="Titillium",Font=aw.TitilliumWeb,Label=12},{Name="Josefin",Font=aw.JosefinSans,Label=11},{Name="Oswald",Font=aw.Oswald,Label=12},{Name="Merriweather",Font=aw.Merriweather,Room=1.08},{Name="Fredoka",Font=aw.FredokaOne,Weights={400}},{Name="Mono",Font=aw.RobotoMono,Room=1.12}}
for i,j in ipairs(bL)do
j.Family=Font.fromEnum(j.Font).Family
j.Weights=j.Weights or{400,700}
c.Fonts[j.Name]=j end
local cn={[100]="Thin",[200]="ExtraLight",[300]="Light",[400]="Regular",[500]="Medium",[600]="SemiBold",[700]="Bold",[800]="ExtraBold",[900]="Heavy"}
local function bM(i,j)
return Font.new(i.Family,Enum.FontWeight[cn[ae(af(j/100+.5),1,9)*100]])end
local function df(i)
if i.Learned then
return true end
local j,k=pcall(function()
return b8:GetFamilyInfoAsync(i.Family)end)
if not j or typeof(k)~="table"or typeof(k.Faces)~="table"then
return false end
local l,m={},{}
for n,o in pairs(k.Faces)do
local p=typeof(o.Weight)=="EnumItem"and o.Weight.Value or tonumber(o.Weight)
if p and cn[p]and not l[p]then
l[p]=true
aj(m,p)end end
if#m==0 then
return false end
table.sort(m)
i.Weights,i.Learned=m,true
return true end
local function b3()
local i=c.Current
local j=c.Fonts[i.font or aA.FontFamily]or bL[1]
local k=i.set.Weight or 500
local l=ai(900,k+200)
local m=j.Name..k
g.FontFamily=j.Name
if ax.Id==m then
return false end
ax.Id=m
ax.Bold,ax.Medium=bM(j,l),bM(j,k)
ax.Mono=if j.Name=="Mono"then ax.Bold else bR
ax.Room=(j.Room or 1)*(1+ad(0,l-700)/200*.08)
g.Scheme.Font=ax.Bold
return true end
function g:SetFontFamily(i)
local j=c.Current
if j.font and not self:_mayRestyle()then
return true end
aA.FontFamily=(c.Fonts[i]or bL[1]).Name
bn()
if j.font then
j.font=nil
c.Save()end
if b3()then
an.Apply()end
br()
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
local F=l:ToLocal(aM:GetMouseLocation()).X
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
local M=bs(I,20,"ShadowTransparency",0)
M.AnchorPoint=Vector2.zero
local N=z and{bH(I,3),bH(I,3)}or{}
local O=aH()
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
local aB=T[_]-R[_]
if ah(aB)>.12 or ah(S[_])>3 then
R[_],S[_]=ak.Solve(R[_],S[_],T[_],U and _%2==0 and au.Move or au.Quick,1,W)
Z=true else
R[_],S[_]=T[_],0 end end
return Z and(U or ah(R[P]-A)>3)end
function V:Render()
local W,X=af(R[1]+.5),af(R[2]+.5)
local Y,Z=ad(W+2,af(R[3]+.5)),ad(X+1,af(R[4]+.5))
local _,aB=Y-W,Z-X
local aD=ah((t and Z or X)-A)
local aE=U and ai(28,_*.34)*ae(1.3-2*aB/p,0,1)or 0
local aF=af(ai(ad(s,aE),_/2,ad(aB,4))+.5)
local aV=z and af(aF*ae(1-aD/6,0,1)+.5)or 0
local aW=t and X or X-aV
O(m,"Position",b(W+J,aW+K))
O(m,"Size",b(_,aB+aV))
O(r,"CornerRadius",ap(0,aF))
local aX=af(ae(1-ah(R[P]-A)/p,0,1)*18+.5)
O(L,"Position",b(0,w[2]-aW-B*aX))
O(L,"Size",b(q and o or _,p))
O(L,"Visible",aB>26)
O(M,"Position",b(W-20+J,aW-20+K))
O(M,"Size",b(_+40,aB+aV+40))
for aY,a5 in ipairs(N)do
local a6=if aY==2 then y.X-Y else W-x.X
local a7=af(ae(ai(a6,aB*.5,k*(1-aD/4)),0,k)+.5)
a5.Place(O,t and bu or bd,(aY==2)~=t,a7,W+J,X+K,Y+J,Z+K,t and 4000 or aB+aV)end
if not U and not V.gone and ah(R[P]-A)<=3 then
V.gone=true
task.defer(function()
H:Destroy()
if g.Unloaded or not n.Parent or n:FindFirstChildOfClass"UIScale"then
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
local aD,bN,a5,bw,cQ,cR,aE,co
do
local i="iVBORw0KGgoAAAANSUhEUgAABAAAAAEYBAMAAAAwjpnhAAAAG1BMVEX///////////////////////////////////8HBRbfAAAACXRSTlMAKFB9r+taqv8mVsscAAAcaUlEQVR42u1dPXPcRrY9AKmmI7vJQHa0DzMBxdA/wT/B8UbQBEOFJAPtWAHXYiDPMpCYPWqCITbZ2OvV5rIk59RXFTnBEPrYKlvBqCnZr5awDbygu9EXPRiSkvbVC3BPlaTRDNBfuH37nntvNwBGoxEEEsXbz/H7PoD5L/DbvQh5CiCQKI693x6YP3fNzaG51n5+HiF/acp4Zu59KFH88iV+vfMFfrv/OX5/RO4JJIo35NonpGz7+1tzz8sv8NsPX+LXb73flfl84Uv8+h1puzL//vIlfv27+f+8KeM7rw1N7n/Ic6DZYAFgAWCwADBYABgMBoPROD9AaDgm5biWAysAc4YHX/gSv/7jc/z+2PDSZ4bDWj45T+6134cR8n8Z7urz1GPz502E/IXhwPcNbz4m/DbwOOy3hHc/83iw/xvl8bb9T0g7Kcduav/ZBmAjkMECwGABYLAAMBgMBqNZfgDLH20s/LkXr6Yc9M4X+O17wmGPSRzbj5Nbnmzj2P809dgybfz8GanD5+AWlovD49m0jSBlpuTeecOv92mnSRv+1fD+sw3ARiCDBYDBAsBgAWAwGAxGs/wAln9Sf8D3hIsGJGa973HcZybv3HLcOZL37ue873u89iHh0Y89nqu8+9+QmL3ltD7/fenl9Nsyfib9+47EyZVpx5OG959tADYCGSwADBYABgsAg8FgMJrlB5gzPPQxyXn3Y+J2f/sPJrf8occzHxgO+oJwWspT52ti5ZRn+zw59PgsCMd+WbOHXnl10DJsLH3uc/z+lPD1fVJ3k/vPNgAbgQwWAAYLAIMFgMFgMBjN8gP4nPGxt0fd/mb3lz8l+e3HHk99bH6/4+W4/0zy6v14NuWxDzwui5oyvvX4scUFUi/No/c/0/bVceam9Z9tADYCGSwADBYABgsAg8FgMJrlB6Dn5f3Ly2/3c8gpz/X3nM8TDkrPvafxaHpGneXYNu/9ufkzK6ZOc9x9/k7rp5z8kbf//h7pI+XYTe4/2wBsBDJYABgsAAwWAAaDwWA0yw8wR/a9v/Ti1cfeeXr0vPwXJG7+xsulpzFoe6/dQ1+X8055bN25dqFXdt1+evrbQ+8sP//cvbCmrU3tP9sAbAQyWAAYLAAMFgAGg8FgNMsPQPPev4U7T+4F2QdPuaOfv055aUjO05vzeHJaw3mDmt9D8s69Z179LwjP9cu84J3JX/fePxvHf1Lzjr+m9p9tADYCGSwADBYABgsAg8FgMJrlBwi899/d9+LNlOs+IWfl7cOdcffkjHPyAu899995HHauJsf+Xg0Pfu7ltVfWMu9sv5+9c//pOXkXPL7c5P6zDcBGIIMFgMECwGABYDAYDEYz/QAK1fPzH3k81L5Pz+5RD2fw1JeGK//dy5m3efVPyD76hzX1Uj4czHh3H83lT0n7fiDv/rvr8XyF6vn+d0kdTe4/2wBsBDJYABgsAAwWAAaDwWA00w9wbN6P9y3c2fiPPa76xvDZO4TrWh7s55/freGyPxMO/Ii88/4ZaQPlqXM19aek3J+99/GlpC1PvDZa3v625rz+JvefbQA2AhksAAwWAAYLAIPBYDCa5wewPPMXkvNuuWpKeOYzwlN/IPnt/jv0Qo/bnhbLDma8n2+fNtKLy9+r2U8P0uYX5t/nXswepIy7mM4FaGL/2QZgI5DBAsBgAWCwADAYDAajmX4Aeg6ePUvugbfH3HJImvdel3d+l3DN0NsLb/mqPevumVe+5cnzpO7jGk79xIu5/+zlxd/zyg69WP63mH4nQBP7zzYAG4EMFgAGCwCDBYDBYDAYzfMDHHt72Z97+ef0d8slvyc8lvLZN+S8e1qG5bk23v2IxMPf1Jyb99iLx9PzDPdpBwgHp1z6qRdXD0m/7Dl5c9479prYf7YB2AhksAAwWAAYLAAMBoPBaJYfYK7mXfUvyBn4Kfk+RTWP/WXNeXtvzPf3yRn7d+Fy5S3nnSO5689r4uKUu77w9rTPezF3W/9bL/d+znvHXh2Xbnr/2QZgI5DBAsBgAWCwADAYDAajWX6AeRLbfl6TG3/f46D0jLv7hE9SjnqPxMSfeWfi75tr7B77O2SvuiJ1759SluXvT2e8Q8/W9fSUvfa0H03uP9sAbAQyWAAYLAAMFgAGg8FgNMsPQOPbL0gu+hyJZdPceMsv75D98288jhp4OfbPZuzDv1cT6647J4+CnqEPTMfE7Zn792e8/4/eQ7l1U/vPNgAbgQwWAAYLAIMFgMFgMBjN9ANQf4DNRX9qzsSn587TveePavLZQ8KjHxpO+v2MfHcbU39Yc/884bL++/vou/UsN35E8vRnvffvrfnuqXc+QJP7zzYAG4EMFgAGCwCDBYDBYDAYzfIDhF5M+njGO/AoB73v5dQfe7FwhWqcuu7d9ve9vezweLJ/Jj688uGV7b9b7wGJ1ytU3w0wT/jydw3vP9sAbAQyWAAYLAAMFgAGg8FgNMsPMF/DFe25+HXn2lNO/EvN/vSAvNvu6Zf49Z/kHXsK1f3pj8mf/RqOO0fi17QM+m69u6Revw4aU98nnN5/D2CT+882ABuBDBYABgsAgwWAwWAwGM3yA9iY+EvCh/3c+G9RjTtTruzz4NDLofc5qOWnD8hZeX83OesPPa5N75/3zu+/QM7YA6oxd8uL35L2+7F+G5f/oeH9ZxuAjUAGCwCDBYDBAsBgMBiMZvkBaGz5ey8f/iV5Px09D+9nw0lfkn/ve/ntc+S9efe8OLqC28P+xDsvP6w51y6oybu3mK/JnZ/33tt3z+PIdA//44b3n20ANgIZLAAMFgAGCwCDwWAwmuUH8PeX07ixf+68ve4t2eP+qGZ/vS2H5tfvexX78fjU47mhudeey3+ftIGeaQDC048Jx/7OO/+f5sS/8c7sb3L/2QZgI5DBAsBgAWCwADAYDAajWX6AeZKbrmoumPPOxT/28uK/q4l1W25613y+QPLn6f75fUzH4cu1ycu7rzvDz7ZvH9Xz9uYIP39EOLbv87C59U3uP9sAbAQyWAAYLAAMFgAGg8FgNMsPQHPj7bvujsk75uj+9pc1e9R9nmpz52ks3M+N9/nwI3JP6nHhlyQeTtuS1nDfhzUc+SmJx8/XtKPp/WcbgI1ABgsAgwWAwQLAYDAYjGb5Aea98+oUqjny9kz8CyT2TfPm7xLOmqKaGz9Hzqmb987he0HevXffe5ceCFd+a77zz8Xz4+j+2fl++22M/DnJk39Zc15f0/rPNgAbgQwWAAYLAIMFgMFgMBjN8gNcIDzXf7+dz0EfGK5p95q/Je+1u+PxUPruPHqvhT0nz49xBzNy5FOPH6ua32hM/rlp4y81+/ODGp7e1P6zDcBGIIMFgMECwGABYDAYDEaz/AD+u+hDbz+5fX/eY+8sPHpm/g/eu/Us6Jn5dz0eSnly3Tl6ATmnz56n9w+St3/s5fY/IvnuIcmz98/8V4QHz5MYfFP7zzYAG4EMFgAGCwCDBYDBYDAYzfIDXPgSv/7T5Lw/J3nvinDhl2R/+kMvt93msz8ke+OVx4ln7aNPCYdNPQ6sUN3/Tjn5vse1KY+ndRyTmD59D6CfD9Dk/rMNwEYggwWAwQLAYAFgMBgMBoPBYDQEQfmpmyXvXYr449S94vInr85V4AfUO6OOuhKrl4rYfKBX6ttEPPBKw+Bc3QC8C/WgTA3N9NfdwTnHVNdT7Z2I8QEPjgjAwnUcvG9Bqy3/XrEhARSHyXvce+7HP6OOup4sXAfw4469c6v8wV3ZkzhIILaQX6s2D+dpoNiauu7KH66VfxP0cZBUv+7n12oLrKlWbMia9tXdf17M25LXgZU4Oe0JifXF8svJNh3dln+vfjYILlVLXG1VbwSAFnCp0u2yN39aPHXkZ9QBrAPSv/Y6AHxmr+y4X5bLTkjgErABhGs71fGdMTBnU+zu4idplHtNmWqdqL15g7SNfCuB0LXGjEH4zeF7KwHrB+jIIq2rEVdatiUd9/yxtFYZ3SLFSuy1Uz8d7/lj6arf+yINYtqc8IapeBGITmn5hkShCuXVASzIAhe9azvA5MiNaFSMDZwf5DImKlgTspiQu0ULxeQI1c4BotuNvRqy8Xg8rj6FIdqLYRujqQGXQFcGXaeEg5phl4WyI0G/xaTSL4licqQQLH+oI0hEOBwijKfnmXsGladBBmkDxeFuRQIWJCYKqjhCQAWlBQBLsbcEHQ69KaFbIaLTG74gMflKFf1qHQDWcZhOd+Jg+/am7Z/AycAgRXlzvn0TFzs43E4DIjjF4fbtXnVqiNWtdnul69UxGAy8pTxLASD35mZcKAHRlkE7ni0A3V6Ew5sIb3Sn+rEDJOT/k6+2b/fHmJaVdxSADvIkq1MBHUx6qRm2/M846Gm4QRIbsjhMMFTk5nVMdmSugpMjfEqLKg42lVdHgCSrTFg72h3kvcqo976pTLt1s5rcrtQBLMg8iaY6+WMCZH82MtxB6maprTvKkKVhlCdIXN8ibWHspnRqdFoA0D51yIX+dbypJy5teOFfGwOegum1JSZJliL0a5kkHeRkmdBjMNh0c1f0+gbfxOcXABEVI2CoplWAzN2iPXJtd4O0IXGYANlNJ4ULMt8OMRpC3k7J9JTFYZLdVETcV7vdtRxQQXe1SzRnGAMiqujO7lZLBu2KkrENq9QBrGMkkFU7sYYddGOcYMF0VnQN4nLklAD2gFdAXLjBMWvrkIjtlQjFeKz8SSdWr5LBCwMAyAdZGgCIKipOBcjGqqALhqcCpTaydsdAuFaZjdsiwsiSGKHHQMRwc1dslWUFK/G5BWADPyVAdguXpgQgO/3+K9JYatlmOSTrGCHWM3vopqeQRQJkyq34V1rttgSggnbLiHqBWHcmRJ4462i1rf91XVp38jGkKmBB5gmQ+lIM0V4GrN4K2iXc4AcxCkBByFIAYqu/MxVQtXs4GPTH1QVzdau1tOLsmyKIgSirsfJ0dQNVlAuGbyYixuuxntnjo4p2jHI9LhvGKNNj0FkBdm0DO7Sg5fMKwKrMdwDgJA1u+DZa6jpSp+oiTOwgWT0kZJ4gyoE0QOYsvACvAGDPiXsEACNg6FZ+YNmoAIycqhYtFOODzbEzNIR0a2tGrch1jKYCXAKZXmYTxJgR/1qVwUp/C1jpb8nwqlsWIHrfxIAT2w4m2wmAQWXB1GzBt3A/6vejAAAUnVFJMNU6z2jN/2KkY3C7KsoZYozQkXqwojwRV2NEcA0UUWFX6d5mjUKvFwDRstOJ2oHdbtlC0/6LlwFoxYkaQpgd6Wcb4BUEMiAJYvK8A11MUX4hkI9fjxMgG7+emI6eINQqIJ8kIkLibLFBkg2G5aAbaRqOPJlakHmCGD4pUjhRZPkdE+h7tYFacpzYSf+GDC6RKkRklx5qGCy0tDVekqMCy7iiP96ozEoBFIhtyzVSdU7HBxRknljzWOAVwiUJhQQY6ukUwBHC7NYUHZ7hB+iUpmqWRstOpvsHibbyTQOXlgDRrtgxIQiv39syhEoBSPVllJLppYLYfyNT7cCtXWm0jOFWGCfbKM0da4shG25ITYJ1HcYHRurQK0PuO7sUoD52wjeo+GWqDlGip0MkWJBAsLZTim2HLD1by67a/BqAK5FdjDIlu+Y5hatRhQmkUy5IqE/OabIrKBl/hCLQzVOIITHJAWTqY2NTu6tPziMAIYCIrqdGrBda0B6alS2jbbN0tiFrFZTUxl5iL5N09Zx2QiawKtbei6FVAaRZHfyU6Ouym0YFlHVUV2htAUTZezhENbnJe71er2cHrgAu42ATF5GpchkmS0/oXA/XAGBXlfaoQhuTXq/XO0JLaysyerL6BBIE52ymRILlCEeGUCZIkGKwbUxLAHEOLJSKSYlzCYAol3GnxnEZr8cwFoF5DrvjI+PwGJ3eykL3Ss8kIgBx1SIqEMOqWK1utZgZK0BYvSSifMdelxm9KwvPriYKQOB/qqtUOeJBuRhrO1qcvkbGAGSeaEteGLU7ciXsWfp2GT/pD7dKXbSbQq8VtxUK51nsbiABLnYrjgFX0NnIESL/aznO/9ZcQsSEl11etlGD8ywtoa/Gy1H7y2ATQQcoSn/sYM84PM7wO2bmWWdKEK9FYS0ERdZJo2KJ9epUQDGyTRy566zXqDLJk4oCAJbajjGKXgwnACWhWnZ/z0ahWRCx2kJaQmF9Y9I+4hMn7kPbxB0cOl9GW+bI0rBNfRoFcB5drbVklgIjrTtlVq5mnRUznajF0I7Po1nCejVuzeuoOPjqHd3M2mbMq/PcrdSXSwHI0jC2KlZEzgwxKiCzFcdISlVsLGZRFW5bh7YAMkqtxYaUmVU7xDoM/Efd7/f7/Sjs9/v9vi09oKtvlRiKyAg4ACFPrPdnhxCSVGvjgjBFaVkP8WlEM5fU6ZEVwO7RQRLn3hhEdpAl0IveyS04XyqnqnGUfB0nGG5hKsrQ9S2YmoZ2YVzdQdcNYqY+iRPjDbBWlITME6T/5dYZaBPQGaOGJ5fXpVGc6DoGZYuCKjfcjIGli6W3XEFJYPhHICrqbL0aq8YNrfpYe4akx9k7GJXGW2CWr06AvDqXL/+BFN0C8Pp1AmSbnQhYsW1/ZXlgF6dHnjvIANyGKFshjJZR0jhNZC5MuChOxsmVdwgGrbbbbep3zLEMZGqKUIl2u92+dLo9tdRuy6Dd1n+3yiFRwaVYbJDVO4O0KjYEsa2cL8CyHaKK98o64rJFpo7QSFE2GAyU854n2MEasgQLOHGezBgQzsuVVTSKmeZJAKgwFlHhHGJZyQYTU0ppeouoqCjQqflbTA40wc92N8cKsWm7MgK32i77NMvnYgTNWJUKW+aJTSZ2EmRZChQJxCUMkLzDEhB4Ki/TXoR81tr4HhgiWNmSGJ19nbYCxLsGOOKchEky061JAuT4LAbEdechzLFciQlA5Y4FpGRl2cPKFl5ZfVuqXc0Gi9KMc0pBz8Re36UcYKV/w1csZKgnibZiq66IWgWQJ9Be8h0rU6aYwbYjgLtp/hUQFO+4BER5ipAGUZRc6S7KKQHIxr4FNi0dE4WlT44ALH1yhKClXJEACH8TSK2KLWCD3CLLjC9gIyCRR6uKcRmJqSMpW2TrCLp2ebLP9jK2tXtj5epxi0TmMiWvBovFWeaNxImS2opX9BmKKE+mJyiRP08PhHGCDEEbN0YJgO7iojZds7HR+gEQkD7NUAAjXImuBot2Wko6FeOKgOJEC+jZiQylEZh5xv2uQnuxxow8DwsYDBQGg8FAFfRak8Bxg4h0qWKL0q/auWFVgFksNN22qtiuwpkLvpZ17AXtdnul8jBkjtUbwBBYaoEqn9dYWsTrs0jAReCmKg6nbGXjDioc77XfaRqQecGIIgGwCSBciQHRXgR0YN/EkPcQ4zK2bZ+CWQpARFhaLOkRMudDdHYBhq8oM3pXFuBws6qzzo2s6uwvVdOqxORgk4SuRZQnVsVmpV9VGhY4LJ/XHmLY67SP2V9qTR1FORWsv07ITLTCGNmfAeBHMii3UyDfPqMnKgCy/lcJWV1kxUpAjeWgp09v0/3noPeVDpaMFfTSg2JysO3bo3m9DqIKoAOUSXAZJHa3PZGEArKdd3lcswUg643HlNW8CxG05lFGQt0tTLaTjIauMQJOFFDsOH4PVZqAeUL8BfY6q9uF77HRIzw+8rSx0oN4snk0OagMzO54fGYmnQsBRZ6ZMqIzVc96/R2xcaecD9mgP07DGFEx/mo78Y0qJ9LUdivtVKMADsZjS49LP5/odnsRmfLCxmuKDxIAYDB4L2tPBaZqgdSNyIKZcFlqu6otf61i3Zy2JqBzumvtoK9bMI+26mC2dWSDwV+RVBz2KhvjIoDs9nbi9+7MnpQhoAXPdC15cFLz3ZQAkB8Ge4DA4WBKa14kgXfi0xGeAsgT12w7BmKr3aapYmKj3W63L8UfqgFq3NYAsNrv9/v9r9GPvbZW5k15Yxldv+wijhdpP7WKdeaLZYERpQWXYn2dsGkAiqomEsFHnPsm2iB97/2PZZTpsnmIU0vP7BkL532KTx9RragETWKQfuzIKgAqh0bL6nXBLmcS6Ghba/k/IQA1KMnKJWeiW9nQrdXzRuqyAxsJIa6+oFTtq3+KAaD7p26H2BthnKUg6QxZGizHxq1nSjFzUxge/grU7CAKABLYwxrE1fcRAGuZOAurGl4x/K8yY203Nqx4RGVHTIA9nKE1p+UO6CCpKoAaWZLFmC5nIsJkPB4jjKl35T0FYNqv4QYg0KuMS/Jcbbn2Z0poz6v1/JI0rb1y9oatRWMVt8s1TESAxBA5CbcPES53Y9HdKL0IZoy0M995lyGQVRWAoUrh0nupgD29+IelRNUuPYUzEULblI+kSVZdKPOcF9rtNT2iNY8lCD3jE5bFmHKnFEApJ/KkzEfN1MW4g3x7MBikWBZr/xcawOaFblqFXSbpWJ6dqTCGCoEoh4gM1w6dhrOSq7nSstVhxp3ewRgKHYyGWL5SWncI2ytbbenSj0i2S1mHUZlEAWRKaLIUv98acKIWAGCtfGRJdenJTC0L9qu1ogxgjK33aWx0wTrwKaBEXNRJGs1iKaPKC3ZFiacVQKmfqFZS4YoRkyHCLZl/qACIM4lgmQ9OtnTcwjL2EAtk6NhAKRH7Uq3sjidjFQAoxuPJNTMRonywmegobFgmU2aGVI1L2nPLrRCkDoSeBaDCGNhNpvPuzm3QrgELMp/hA02nHlhRUtxBihUZbiEf6JQ1IQtjudSa1rSFQ3ymx3Tdcp5oWgGUqaoqpF/BTJIsBc72ugKhZ8j5j9wTANmhXhwAGKa4FOvdAaNy3oRXCyx3kK5GNlBKxb4U2cH2QAVAdDIYbJcDPEIGKB00K2vPNseqmBwMyNy0mXuuDgAxEmoBWFthFWfmiAR0ESUD+mklAfXkiNr99j97Ni113VkjIwz1AjQqKe5Pt6YWkXrBskm+HZf5OK0AgEyPAc0myDaVzdHbPSrG5/AGzQMFVvrAR33o/Cgz6Fci48cmW88yfKa/IVM6G24Fy3Z3gJ2e15fW1CdRsdByk3MGo9y7Hv+NSFmW6mp3fddK5jOnW9eXrm5ry+Mn6o2pUoACn8UJRIua2LUO0uRr3a0+Kq7uLI3W/pskoOI2vel2KY3yxjUAV8rEgABAtrlVuz1S1hpbFREdboU3rokNEjiR0woAuLm1dHW7OrJZv76ppwlApqTvtaw208lsSiZHXgrdVnjjjaSB4xMllwAELZoMQzTAx/RpLG9QNTMkee2narATJZe+OQ56slpHsFG5K0ujlavBojd5lrukb2mlN1Sz6/Z8un62Jr11Pfzm9fGiJLKYANmm3rlrB/jTdQDJ1/LfdWMiqa61Y+pStS5u1HgfszRa+ub1h53yEwK4SeouDqd1vxOxoRua187S2kQoq/s4bYllacZBPf05U6GsuFOce7vIT9VgNxUCGUhSB4C9QFbvGqLiPdfdCd2+gBYNcpnfJ5X2+CXWSuMRgqWWxGSnbDuNr6hU2/aySFBM7Voww628RSCULuM6S8PaMOpuimBJFskHCECA/wC6bX/X7/m3h4ut6R3D5/Q419QxvalaTOvhK9Sxe9bW6vpt2lNYbQFndGThOn7cgdhCr+bHK1HvtDGdOUqrLbLt/f9NAD7ogIipExneodrpOmpK6055aWlO5uA9+nbOtkw3ZDCzvOl2V7+ZOUoixgAMBoPBYLw7/hdvjxLdpBWLygAAAABJRU5ErkJggg=="
local j=aR.."/sheet1.png"
local k,l,m
k,l,m,aD=1024,6,40,40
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
function bN(r,s)
local t=false
if typeof(getcustomasset)=="function"and typeof(writefile)=="function"and typeof(isfile)=="function"then
pcall(function()
if not isfile(r)then
if typeof(isfolder)=="function"and typeof(makefolder)=="function"and not isfolder(aR)then
makefolder(aR)end
writefile(r,typeof(s)=="function"and s()or q(s))end
local u=getcustomasset(r)
if typeof(u)=="string"and u~=""then
t=u end end)end
return t end
local r=aR.."/cell1.png"
local s="iVBORw0KGgoAAAANSUhEUgAAACAAAAAgBAMAAACBVGfHAAAAMFBMVEX///////////////////////////////////////////////////////////////9Or7hAAAAAEHRSTlMAESIzRFVmd4iZqrvM3e7/dpUBFQAAAGlJREFUeNrdkbENgDAQA50oJUNkFAZCsBKjUDEKLR0FBUeDlE8eiR6XZ+nltwOqFdUKWPNjDoBgK+4I4uoLSDvisAcmxGJBR9RswSmRqxSoCYYL9i9Qv6+o3oIkV+FLyW4GN1QzZfhc/wZ2pjY3TCUjrwAAAABJRU5ErkJggg=="
local t
function c.Cells(u,v,w,x,y)
if t==nil then
t=bN(r,s)end
if not t then
return end
local z=f(a("ImageLabel",{Name="Cells",BackgroundTransparency=1,Image=t,ScaleType=Enum.ScaleType.Tile,TileSize=ag(1/v,1/w),Size=ag(1,1),ZIndex=x},u),{ImageColor3=function()
return e.PaneMid:Lerp(e.Deep,.72)end})
if y then
al(z,y)end end
function a5()
if p==nil then
p=bN(j,i)end
return p end
function bw(u,v)
if not a5()then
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
return ab((w-1)*aD,l*m)end
function c.Initial(u)
return(u:match"^%s*([%z\1-\127\194-\244][\128-\191]*)"or"?"):upper()end
local function u(v)
local w=c.Painted[v]or c.Painted.Accent
local x=w and w.Stops[#w.Stops].color or e.Accent
if.2126*x.R+.7152*x.G+.0722*x.B>.85 then
return e.Ink:Lerp(e.AccentDeep,.25)end
return aq(1,1,1):Lerp(x,e.Calm)end
function cQ()
return u"Toggles"end
function cR()
return u"Sliders"end
aE={live={},connection=nil}
local v=12
local w=.42
function aE.Stop()
if aE.connection then
aE.connection:Disconnect()end
aE.connection=nil
table.clear(aE.live)end
function aE.Release()
for x in pairs(aE.live)do
x.hovered,x.held=false,false end end
function c.Grain(x,y,z,A,B,C,D)
local E=a5()
if not E then
return nil end
local F=f(a("ImageLabel",{Name="Pixels",BackgroundTransparency=1,Image=E,ImageRectOffset=ab(B,0),ImageRectSize=ab(z*m/A,m),Size=b(z,A),ZIndex=y},x),D)
a("UIGradient",{Transparency=C},F)
return F end
c.ENDS=aS(0,0,.28,1,.72,1,1,0)
function c.Faint(x)
return x+(1-x)*.4*(e.Calm or 0)end
function c.Lit(x,y)
return function()
if x.Disabled then
return aL(e.Glyph:Lerp(e.Deep,.35))end
if x.Risky then
return aL(e.Danger:Lerp(aq(),.28),e.Danger)end
return y()end end
function c.RiskyText()
return e.Danger:Lerp(e.TextPrimary,.3)end
local x=aS(0,.75,.5,.3,1,0)
function co(y,z,A,B)
local C=a5()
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
local H=aH()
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
if aE.live[G]then
return end
aE.live[G]=true
if aE.connection then
return end
aE.connection=bh.Heartbeat:Connect(function(J)
J=ai(J,.1)
local K=os.clock()
for L in pairs(aE.live)do
if not L:Step(J,K)then
aE.live[L]=nil end
L:Draw()end
if next(aE.live)==nil then
aE.Stop()end end)end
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
if J and aM:GetLastInputType()==aC.Touch then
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
local cS,bO,cp
do
cS=aN"SoundService"
local i="rbxasset://sounds/electronicpingshort.wav"
local j=22050
aA.SoundEnabled=true
aA.SoundVolume=.6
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
bO,m,n={},{},{}
local function o(p)
local q=bO[p]
if q and q.Parent then
return q end
local r=k[p]
local s=bN(aR.."/s1_"..p..".wav",function()
return l(r)end)
local t=a("Sound",{Name="FishyUI_"..p,SoundId=s or i,RollOffMaxDistance=0},cS)
t:SetAttribute("Speed",s and 1 or r[4])
bO[p]=t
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
aA.SoundEnabled=self.SoundEnabled
bn()end
function g:SetSoundVolume(p)
self.SoundVolume=ae(tonumber(p)or.6,0,1)
aA.SoundVolume=self.SoundVolume
bn()end
function g:PlaySound(p)
ar(p)end
function cp()
g.SoundEnabled=aA.SoundEnabled~=false
g.SoundVolume=tonumber(aA.SoundVolume)or.6 end end
local aW,a6,aV,b4,cT,cU
do
local i="iVBORw0KGgoAAAANSUhEUgAAAhwAAAAwAgMAAAAnYUuLAAAADFBMVEX////////////////1pQ5zAAAABHRSTlMAWqr/q1J2EgAABHBJREFUeNrtmLFv20YUxn9HMaJkDWYBB1DaoNKgpV3UApmtC9A/oEMSoJ08ZCjQRf+AIyZTt6p7Bi0BAmXJkG4xdDCQAt1YFOhSDQLaIiqQgYNS0Qql63BHi6I9KJabGKgfIPL4ESS/e+97794JLu3SNrKrt9LRlS9PYu/Milp3zUgMFjKP4f7Hn69N7GCg9cKMKlqP8tiWPjqnDzr9fr/f7wc5uDM3Z08/+lqHBvr723kOE4NjzxS7xe5GE9daa60nOVhrezuGprmppVjkME+/SZ9sTmrxBt6gbgalHH70mfHQ3nfwa9lASn8erGLV2ZXrW+YJH38jrdwzp4P0uiIBCtG2AjAeGEigEMG2WsU6IWJgxNuaNJNNeBys0IFmAFAJvRFAIQZoKsALzS+LLYBmeC5xyVtXAexEyQ5AaQwwrANEkKxizgIY+gAMH74cb8SjEjz72BkdA7sKoB4sXAB3BBD7aaXwDVZQxD6IGIh3AHjdntU34uHe/OKDm34KlKcm2oedFwB15UgR6FKWR13h+ugSlF4Bi5w8ixKETWFHrq+Potwri26qDxvtuRd2AFpGKQmwHYATAS1wAkigosAGa2nbIXiRFf1ofX/MVG+q28fyaAM4b+BpALRIGtUIlX2mBYsAVFrU1eorkwZULY9G9Yw6tfIQMYyMT2flvTbChiS7nIiUglitp9My7PXsrIpvwWNHSCM1eSyP0giSOqDRD+4pFOAr0C6gQcgTbvjk7rVvAFgcStEJ7KzuB+vz+LTYfQzgPIPGEJO2Ng8k9KZmyr4CbekWuwbLyHBZT9vd4iwVfW/vDHEpp/KgHpzMAwlw5ZR3tHLXw0bVVpLGcFxdn8dPs/Yt61ArD1oK9AsjgL2y8cMuwP2lLjUk/vJNEZFNnGn5WB7tWfEMdb0ZVuziOccJ6AD7iHlHsg8iAWhJ2Df1fd+mpTDlfKtb7KUti21OnDl0grfnUZnY6uHE6UqzizephTwHbwJQC2HX8HgOhQn2sGJNu9BUJlBbr4K4QB+4Yxxq5WGmOJIgcIdjHwnuK4BXfpqnSNAlbFFdFYiVhzuEsb8uD3E7FeHi0MqjFIFJ3Egetmc9JwH39W3A8SGSCnASWDhAI8q/dGoDNG3DrLduXITWWst7Zu22TZjCCylMoKZIWw/Tt0VQUxQUhcj0HwwCzsOy/UcltJko8UJEki4QlRF4hkeYxajFeLZ5rnS90dlZrNaIf+wy03rArI0WEFcBGiM4ugPAkyzG2OtfTUyJuHH3++om/sj3hZmL/ZUecLmwLDEx0PoHk6WteLO+sGX8nZzC4wCT/848t6dYYlv6yJaITfvT0/YNHbOnSVb3Ddy9dmIvgWtqyqb9qcsfTwD4LYs+NSnwGhh7j3589IuBv/rwAeSwBMZ1gN8fvnx83pvKZW5k95DH9TqLASLa/IvidPh2mhvw0Z/8dd3W65/tbiuDAUj1bv93EPI9/u9waf9r62g9uQAHtNbJBTg4FyQslzwuKI8AYt7/4aLYv/Gcw74ZhNS5AAAAAElFTkSuQmCC"
local j=aR.."/symbols2.png"
local k={"keyboard","check","triangle-alert","circle-x","bell","info","search","grip","chevron-down","chevron-up"}
aW,a6=27,10
local l
local function m()
if l==nil then
l=bN(j,i)end
return l end
function c.Icon(n,o)
local p=table.find(k,n)
if p then
return m(),ab((p-1)*aD,0)end
local q=bw(n,o or"")
return q and a5(),q end
function c.Picture(n)
local o=bW(n)
if o then
return o end
return c.Icon(n)end
function aV(n,o,p,q,r)
local s,t=c.Icon(o,p)
if not s then
return nil end
return a("ImageLabel",{Name="Icon",BackgroundTransparency=1,Image=s,ImageRectOffset=t,ImageRectSize=ab(aD,aD),ScaleType=Enum.ScaleType.Fit,AnchorPoint=ab(.5,.5),Size=b(q,q),ZIndex=r},n)end
function b4(n,o,p)
local q=aV(n,"chevron-down",nil,15,o)
if not q then
local r,s=cP(n,o)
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
q.ImageRectOffset=ab((table.find(k,r and"chevron-up"or"chevron-down")-1)*aD,0)end
if u or not g.Toggled then
return w()end
ac(q,h.Press,{Size=b(15,1)})
as(h.Press.Time,function()
w()
if v~=s then
return end
ac(q,h.Move,{Size=b(15,15)})end)end,q,{q},"ImageColor3"end
function cT(n,o)
local p=aV(n,"check",nil,14,o)
if not p then
local q,r=dc(n,o)
return r end
p.Position,p.ImageTransparency=ag(.5,.5),1
f(p,{ImageColor3=aK})
return function(q,r)
if r then
p.ImageTransparency=q and 0 or 1 else
ac(p,h.Hover,{ImageTransparency=q and 0 or 1})end end end
c.BAR_CELLS=aW
function c.Bar(n,o,p,q)
local r=m()
local s=a(r and"ImageLabel"or"Frame",{Name="Bar",BackgroundTransparency=1,BorderSizePixel=0,ZIndex=o},n)
if r then
s.Image,s.ImageRectOffset=r,ab(0,aD)end
f(s,{[r and"ImageColor3"or"BackgroundColor3"]=p})
return function(t,u,v,w,x)
q(s,"Visible",u>0)
q(s,"Position",b(0,t))
q(s,"Size",b(u*w/v,4))
if r then
q(s,"ImageRectSize",ab(u*a6*2,8))end
q(s,r and"ImageTransparency"or"BackgroundTransparency",x)end end
function cU(n,o,p)
local q,r=aW*a6,aH()
local s=a("Frame",{Name="Fuse",BackgroundTransparency=1,Size=b(q,4),ZIndex=p},n)
local t,u=c.Bar(s,p,"TextMuted",r),c.Bar(s,p,function()
return o end,r)
t(0,aW,aW,q,.78)
return s,function(v)
u(0,v,aW,q,0)end end end
local bP,aX,b5,cq,aB,bx,a7,cr,cs,ct,cu,cV
do
bP={}
aX={}
aX.__index=aX
local i={Frame=true,Card=true,Container=true,Instance=true,Holder=true,Page=true,Scroller=true,Button=true,Label=true,ImageLabel=true,VideoFrame=true,ViewportFrame=true}
function b5(j)
local k=setmetatable({W=j,Built=false,Queue={},Tracks={},Scope=c3(true)},aX)
k.Meta={__index=function(l,m)
if not i[m]or k.Built then
return nil end
k:Build()
return rawget(l,m)end}
return k end
function aX:Mount(j)
if self.Built then
local k=ba
ba=self.Scope
local l,m=pcall(j)
ba=k
if not l then
error(m,0)end
return end
aj(self.Queue,j)
if not self.Scope.hidden then
self:Schedule()end end
function aX:Schedule()
if self.Built or self.Scheduled then
return end
self.Scheduled=true
task.defer(function()
self.Scheduled=false
if not self.Scope.hidden and not g.Unloaded then
self:Build()end end)end
function aX:Build()
if self.Built or g.Unloaded then
return end
self.Built=true
local j,k=self.Queue,ba
self.Queue,self.Building=nil,true
ba=self.Scope
for l,m in ipairs(j)do
local n,o=xpcall(m,debug.traceback)
if not n then
warn("[FishyUI] could not build a control: "..tostring(o))end end
self.Attach()
ba,self.Building=k,false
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
function aX:Track(n,o,p)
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
function aX:CatchUp()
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
function aX:Shown(n)
if self.Scope.hidden then
self.Waiting=self.Waiting or{}
aj(self.Waiting,n)else
task.defer(n)end end
function aX:Seen()
return self.Built and not self.Scope.hidden and self.W.Holder.Visible end
aB={}
aB.__index=function(n,o)
local p=aB[o]
if p~=nil then
return p end
local q=rawget(n,"Host")
if not i[o]or not q or q.Built then
return nil end
q:Build()
return rawget(n,o)end
function bx(n,o)
return setmetatable({W=n,Host=o,Order=0},aB)end
function aB:Mount(n)
self.Host:Mount(n)end
function aB:Control(n)
if self.W.Found and n.Type~="Label"and n.Type~="Stats"then
aj(self.W.Found,{n,self})end
return setmetatable(n,self.Host.Meta)end
function aB:NextOrder()
self.Order+=1
return self.Order end
function a7(n,o)
return a("UIListLayout",{Padding=ap(0,o),SortOrder=Enum.SortOrder.LayoutOrder,HorizontalAlignment=Enum.HorizontalAlignment.Center},n)end
function cr(n,o,p)
o.MouseEnter:Connect(function()
local q=p()
if q and q~=""then
n:ShowTooltip(o,q)end end)
o.MouseLeave:Connect(function()
n:HideTooltip(o)end)end
function cq(n,o,p,q,r,s)
local t,u=0,aH()
local function v()
if t==0 then
return end
local w,x=aI(p.Text,13,aw.GothamMedium)*1.04+12,t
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
function cs(n,o,p)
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
u=a("Frame",{Name="Accessories",BackgroundTransparency=1,AnchorPoint=ab(1,.5),Position=d(1,0,.5,0),Size=ag(0,1),AutomaticSize=az.X,ZIndex=3})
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
function ct(n,o,p)
local function q()
return p().Strip()end
function n:AddKeyPicker(r,s)
bP.KeyPicker(o,q,n,r,s)
return n end
function n:AddColorPicker(r,s)
bP.ColorPicker(o,q,n,r,s)
return n end end
local function n(o,p,q)
local r=a("Frame",{Name="Header",BackgroundTransparency=1,Size=d(1,0,0,20),LayoutOrder=1},o)
local s=bW(q)
local t=not s and bw(q,p)
local u=13
if s or t then
local v=f(a("ImageLabel",{AnchorPoint=ab(0,.5),Position=d(0,0,.5,0),Size=b(16,16),BackgroundTransparency=1,Image=s or a5(),ScaleType=Enum.ScaleType.Fit,ZIndex=3},r),{ImageColor3="Accent"})
if t then
v.ImageRectOffset,v.ImageRectSize=t,ab(aD,aD)end
u=24 else
local v=f(a("Frame",{AnchorPoint=ab(0,.5),Position=ag(0,.5),Size=b(4,13),BorderSizePixel=0,ZIndex=3},r),{BackgroundColor3="Accent"})
al(v,2)end
local v=f(ao(r,{Text=p,TextSize=14,Position=b(u,0),Size=d(1,-u,1,0),ZIndex=3}),{TextColor3="TextPrimary"})
return r,v end
local function o(p,q,r)
local s=a("Frame",{Name=q,Size=d(1,0,0,0),AutomaticSize=az.Y,LayoutOrder=r},p)
bI(s,aa.CardRadius)
a("UIPadding",{PaddingTop=ap(0,aa.CardPadding),PaddingBottom=ap(0,aa.CardPadding+2),PaddingLeft=ap(0,aa.CardPadding),PaddingRight=ap(0,aa.CardPadding)},s)
a7(s,9)
return s,s end
function cu(p,q,r,s,t,u,v)
local w=bx(p,q)
w.Name=s
local x,y=string.format("%s/%s/%s",p.Info.Title,tostring(q.Name),s),nil
w.Collapsed=v==true
if aA.Folds[x]~=nil then
w.Collapsed=aA.Folds[x]end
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
local E,F=b4(B,3,"TextMuted")
F.Position=d(1,-7,.5,0)
local G=a("Frame",{Name="Content",BackgroundTransparency=1,Size=d(1,0,0,0),AutomaticSize=az.Y,LayoutOrder=3},A)
a7(G,aa.ElementGap)
w.Card,w.Frame=z,G
local H,I=G:FindFirstChildOfClass"UIListLayout",A:FindFirstChildOfClass"UIListLayout"
local J,K=0,nil
function y(L)
local M=w.Collapsed and 0 or 1
E(M==1,L)
if not K then
I.Padding=ap()
a("UIPadding",{PaddingTop=ap(0,9)},G)
K=bE(au.Move,1,1-M,function(N)
G.Visible=N>0
G.ClipsDescendants=N<1
G.AutomaticSize=N<1 and az.None or az.Y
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
aA.Folds[x]=if w.Collapsed==(v==true)then nil else w.Collapsed
bn()
ar(w.Collapsed and"ToggleOff"or"ToggleOn")end)
z.Parent=r()end)
return w end
function cV(p,q,r,s)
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
be(u,9)
w=a("Frame",{Name="Lens",BackgroundTransparency=1,Position=d(0,0,0,3),Size=d(0,0,1,-6),ZIndex=3},u)
x=bv(w,bm(w,7,3,false,true),{Axis="X",Width=0,MaxStretch=16,StretchPerSpeed=.04,Squash=2,PressX=0,PressY=0})
t.Card=C
C.Parent=r()
q:Track(u,function(D)
y=D
return B end)end)
function t:AddTab(C)
local D=bx(p,q)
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
local E=a("Frame",{Name="Tab_"..C,BackgroundTransparency=1,Size=d(1,0,0,0),AutomaticSize=az.Y,LayoutOrder=3,Visible=t.ActiveTab==D},v)
a7(E,aa.ElementGap)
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
function aB:AddDependencyBox()
local p,q=self,self:NextOrder()
local r=bx(self.W,self.Host)
r.Dependencies,r.Within={},self
local s=nil
local t
self:Mount(function()
t=a("Frame",{Name="DependencyBox",BackgroundTransparency=1,Size=d(1,0,0,0),AutomaticSize=az.Y,LayoutOrder=q,Visible=s~=false},p.Frame)
a7(t,aa.ElementGap)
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
function aB:AddLabel(p,q)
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
w=f(ao(nil,{Name="Label",Text=t.Text,FontFace=at,TextSize=13,RichText=true,TextWrapped=true,TextTruncate=aG.None,TextYAlignment=Enum.TextYAlignment.Top,Size=d(1,0,0,0),AutomaticSize=az.Y,LineHeight=1.15,LayoutOrder=u}),{TextColor3="TextSecondary"})
t.Instance=w else
x=cs(self,22,u)
w=x.Label
w.Text=t.Text
t.Instance=x.Row end
if not v then
t.Instance.Visible=false end
t.Instance.Parent=self.Frame end)
if not s.DoesWrap then
ct(t,self,function()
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
function aB:AddStats(p,q)
local r,s=nil,p
if typeof(p)~="table"then
r,s=p,q end
s=s or{}
local t,u=self.Host,self.W
local v=self:Control{Type="Stats",Text=s.Text,Values={}}
local w,x,y={},0,{}
local z,A,B,C=self:NextOrder(),true,false,0
local D=aH()
local E,F
local function G(H)
local I=y[H]
if I then
return I end
I={Name=f(ao(E,{Name="Name",FontFace=at,TextSize=13}),{TextColor3="TextSecondary"}),Value=f(ao(E,{Name="Value",TextSize=13,TextXAlignment=am.Right,TextTruncate=aG.None}),{TextColor3="TextPrimary"})}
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
local R=aI(N.Shown,13,aw.GothamBold)+6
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
O.Bar=O.Bar or c.Bar(E,3,bl,D)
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
a("UIGradient",{Rotation=t==0 and 0 or 180,Transparency=aS(0,1,1,.3)},u)end
local t=f(a("Frame",{AnchorPoint=ab(.5,.5),Position=ag(.5,.5),Size=b(4,4),BackgroundTransparency=.15,BorderSizePixel=0},s),{BackgroundColor3="Accent"})
al(t,1)end
function aB:AddDivider()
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
function aB:AddButton(s,t)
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
f(a("UIGradient",{Transparency=aS(0,0,1,.2)},L),a1("Buttons",90))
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
ac(G,h.Hover,{TextColor3=R and aK()or r.Text(E)})
if M then
M.ImageColor3=R and aK()or r.Light(E)end end
local R,S
local function T(U)
if not S then
if U==0 then
return end
local V=a("UIScale",{},L)
S=bE(au.Quick,au.Give,0,function(W)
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
da(L,3)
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
local r=f(a("Frame",{Name="Switch",Size=b(i,j),BorderSizePixel=0,LayoutOrder=1000,ZIndex=3}),{BackgroundColor3="Field",BackgroundTransparency=ch})
an.Corner(r,m,"SwitchCorner",m)
local s=f(a("UIStroke",{},r),{Color=bG})
local t=cj(r,k,nil,6)
an.Corner(t,n,"SwitchCorner",m)
local u,v,w
local x=c.Lit(q,cK)
local function y()
u=ci(r,4,x,"Toggles")
v=u:FindFirstChildOfClass"UIGradient"
an.Corner(u,m,"SwitchCorner",m)
u.Size=ag(1,1)
u.BackgroundTransparency=1
w=co(u,5,cQ,.1)
w.from=64
w.Label.Size=b(20,20)
w:Fit(26)
w:Draw()end
local z,A,B=q.Value and 1 or 0,0,0
local C=aH()
local function D()
local E=ai(6,ah(A)*1.2)+B*5
local F=l+(k-l)*z
local G=F-2*z+E
local H=F-ai(3,E*.3)
local I=j/2
local J=I+(i-j)*z+(.5-ae(z,0,1))*B*5
C(t,"Position",b(J,j/2))
C(t,"Size",b(G,H))end
local E=bE(520,au.Give,z,function(E,F)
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
F=bE(au.Quick,au.Give,0,function(L)
if L==B then
return end
B=L
D()end,.002)end
F:Set(K)end
function I.hold(K,L,M)
local N=(K.Position.X-r.AbsolutePosition.X)/L
local O,P,Q,R=K.Position,nil,i-j,nil
I.press(1)
aT(K,function(S)
local T=S-O
if N<-8 or N>i+8 then
return end
if not P then
if ah(T.X)<5 or ah(T.Y)>ah(T.X)then
return end
P,I.sliding=z-T.X/L/Q,true
R=K.UserInputType==aC.Touch and r:FindFirstAncestorWhichIsA"ScrollingFrame"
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
be(s,7,true)
local t=c.Lit(r,cK)
local u=ci(s,4,t,"Toggles")
u.AnchorPoint,u.Position=ab(.5,.5),ag(.5,.5)
an.Corner(u,7,"ButtonCorner",9)
local v=u:FindFirstChildOfClass"UIGradient"
local function w()
return r.Value and(r.Disabled and.6 or 0)or 1 end
local function x()
return ag(r.Value and 1 or.6,r.Value and 1 or.6)end
local y=cT(s,5)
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
function aB:AddToggle(q,r)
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
y=cs(self,30,w)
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
if u.Disabled or not aP(E)then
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
ct(u,self,function()
return y end)
if q then
g.Toggles[q]=u end
return u end
function aB:AddCheckbox(q,r)
return self:AddToggle(q,a2(r or{},{Checkbox=true}))end end
local b6
do
local function i()
return an.Get("SliderHeight",20)end
local function j()
return af(i()/2)end
function b6(k)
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
local A=ad(aI(q(n.Min),12,aw.GothamBold),aI(q(n.Max),12,aw.GothamBold))
x=ad(62,aI(n.Text,13,aw.GothamMedium)+10)
y=A+16+8 end
z()
local A=f(ao(u,{Name="Label",Text=n.Text,FontFace=at,TextSize=13,Size=t and d(0,x,1,0)or d(1,-90,0,18),ZIndex=2}),{TextColor3="TextSecondary"})
local B=f(ao(u,{Name="Value",TextSize=12,FontFace=a9,TextTruncate=aG.None,TextXAlignment=am.Right,AnchorPoint=ab(1,t and.5 or 0),Position=t and d(1,0,.5,0)or d(1,0,0,0),ZIndex=2}),{TextColor3="TextPrimary"})
local C=f(a("Frame",{Name="Tube",AnchorPoint=ab(0,t and.5 or 1),Position=t and d(0,x,.5,0)or d(0,0,1,0),Size=d(1,-x-y,0,v),BorderSizePixel=0,ZIndex=2},u),{BackgroundColor3="Field",BackgroundTransparency=ch})
an.Bind(a("UICorner",{},C),b6)
f(a("UIStroke",{Transparency=.78},C),{Color=bG})
local D=c.Lit(n,c4)
local E=ci(C,3,D,"Sliders")
an.Bind(a("UICorner",{},E),b6)
local F=co(E,4,cR,.1)
local G=cj(C,v-4,nil,6)
an.Bind(a("UICorner",{},G),k)
local H,I
local J=aH()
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
N=aI(P,12,aw.GothamBold)+4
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
H=f(ao(C,{Name="Bubble",Text=M,TextSize=11,TextTruncate=aG.None,TextXAlignment=am.Center,AnchorPoint=ab(.5,1),Size=b(N+12,20),BackgroundTransparency=0,BorderSizePixel=0,ZIndex=8}),{BackgroundColor3="Accent",TextColor3=aK})
al(H,6)
I=a("UIScale",{Scale=0},H)end
ac(I,Q and h.Enter or h.Exit,{Scale=Q and 1 or 0})end
local Q=a("TextButton",{Name="Hitbox",Text="",AutoButtonColor=false,BackgroundTransparency=1,Position=b(0,-4),Size=d(1,0,1,8),ZIndex=10},C)
local R=aH()
local S,T=false,false
local U,V
local W,X=0,0
local Y=0
local Z,_=0,0
local aF,aY=0,0
local a8,bg=0,0
local bo=0
local function by()
local b7=w+4
local cv=af(b7*(1-W)+.5)
J(E,"Size",d(W,cv,1,0))
F:Fit(W*bo+cv,v)
local cw=ai(4,ah(X)/160)
local cx=(W>.5 and 1 or-1)*a8-math.sign(X)*cw/2
J(G,"Position",d(W,cv-b7/2+cx,.5,0))
J(G,"Size",b(w+aF*3+cw-a8*2,v-4+aF*2-cw*.3+a8))
if H then
J(H,"Position",d(W,cv-b7/2,0,-5))end
for cy,cW in ipairs(K)do
local cX=cW.Pct<=W+.001
cW.Lit=cX
R(cW.Frame,"BackgroundColor3",cX and e.Knob or e.Rim)
R(cW.Frame,"BackgroundTransparency",cX and 1 or.6)end end
s:Track(C,function(b7)
bo=b7
return by end)
local b7
if t then
s:Track(u,function(cv)
b7=function()
local cw=af(ae(cv-y-56,0,x))
J(A,"Size",d(0,ad(0,cw-8),1,0))
J(C,"Position",d(0,cw,.5,0))
C.Size=d(1,-cw-y,0,v)end
return b7 end,true)end
local function cv()
z()
if b7 then
b7()end end
local cw=v
local cx=ax.Room*aZ()
an.Bind(u,function()
v,w=i(),j()
u.Size=d(1,0,0,t and ad(26,v)or 26+v)
if cx~=ax.Room*aZ()then
cx=ax.Room*aZ()
cv()
local cy=M
if cy then
M=nil
O(cy)end end
if v==cw then
return end
cw=v
C.Size=d(1,C.Size.X.Offset,0,v)
L()
by()end)
local function cy(cW)
if n.Max==n.Min then
return 0 end
return ae((cW-n.Min)/(n.Max-n.Min),0,1)end
W=cy(n.Value)
local function cW(cX)
if not V then
return cX end
local cY=cX*V
local cZ=af(cY+.5)
local c_=(cY-cZ)*2
return(cZ+math.sign(c_)*ah(c_)^2.2/2)/V end
local cX={Whole=true}
function cX:Step(cY)
local cZ=ad(1,bo-w-4)
local c_,c0=cy(n.Value),0
if U then
c_=cW(ae(U,0,1))
Y+=((c_-W+Z)*cZ/cY-Y)*(1-math.exp(-cY/.04))
Z,_=ak.Solve(Z,_,0,1400,1,cY)
W,X=c_+Z,Y+_*cZ
c0=ai(1,ad(-U,U-1,0)*cZ/40)else
local c1
W,c1=ak.Solve(W,X/cZ,c_,au.Move,au.Give,cY)
X=c1*cZ
if W<0 or W>1 then
W,bg,X=ae(W,0,1),bg+ai(8,ah(X)/40),0 end end
local c1=T and 1 or S and.4 or 0
aF,aY=ak.Solve(aF,aY,c1,T and au.Quick or au.Move,au.Give,cY)
a8,bg=ak.Solve(a8,bg,c0,au.Quick,au.Give,cY)
if ah(W-c_)*cZ>.15 or ah(X)>3 or ah(_)*cZ>3 or ah(aF-c1)+ah(a8-c0)>.02 or ah(aY)+ah(bg)>.4 then
return true end
W,X,Z,_,aF,aY,a8,bg=c_,0,0,0,c1,0,c0,0
return false end
function cX:Render()
F.drive=T and 3+ai(15,ah(X)/40)or nil
by()end
local cY=0
local function cZ(c_)
local c0,c1=C.AbsolutePosition.X,C.AbsoluteSize.X
if c1<=0 then
return end
local dg=(w+4)/2*r.Scale.Scale
local dh=U
U=(c_-cY-c0-dg)/ad(1,c1-dg*2)
if dh and(U>=1 and dh<1 or U<=0 and dh>0)then
bg+=ai(8,ah(X)/40)
ar"End"end
n:SetValue(n.Min+(n.Max-n.Min)*ae(U,0,1))
ak.Wake(cX)end
local function c_(c0,c1)
local dg=af((n.Max-n.Min)*10^n.Rounding+.5)
V=dg>=1 and bo/dg>=10 and dg or nil
local dh=W
U,Y=W,0
cY=c0-C.AbsolutePosition.X-((w+4)/2+W*(bo-w-4))*r.Scale.Scale
if not c1 then
cY=0
cZ(c0)end
Z,_=dh-cW(ae(U,0,1)),c1 and 0 or X/ad(1,bo-w-4)end
local function c0(c1)
T=c1
ar(c1 and"Press"or"ToggleOff")
F:Hold(c1)
P(c1)
ak.Wake(cX)end
Q.MouseEnter:Connect(function()
S=true
if not n.Disabled then
F:Hover(true)end
ar"Hover"
ak.Wake(cX)
local c1=n.Disabled and o.DisabledTooltip or n.Tooltip
if c1 and c1~=""then
r:ShowTooltip(Q,c1)end end)
Q.MouseLeave:Connect(function()
S=false
F:Hover(false)
ak.Wake(cX)
r:HideTooltip(Q)end)
Q.InputBegan:Connect(function(c1)
if not aP(c1)or n.Disabled or T then
return end
local dg=c1.UserInputType==aC.Touch
local dh,di=c1.Position,nil
local dj=C.AbsolutePosition.X+((w+4)/2+W*(bo-w-4))*r.Scale.Scale
local dk=ah(dh.X-dj)<=(w/2+(dg and 14 or 3))*r.Scale.Scale
local function dl(dm)
di=dg and Q:FindFirstAncestorWhichIsA"ScrollingFrame"
if di then
di.ScrollingEnabled=false end
c0(true)
c_(dm,dk)end
if dk or not dg then
dl(dh.X)end
local dm=false
aT(c1,function(dn)
if n.Disabled then
return end
if not T and not dm then
local dp,dq=ah(dn.X-dh.X),ah(dn.Y-dh.Y)
if ad(dp,dq)<8 then
return end
dm=dq>dp
if not dm then
dl(dn.X)end end
if T then
cZ(dn.X)end end,function(dn,dp)
if not T then
if dm or dp or n.Disabled then
return end
dl(dh.X)end
if di then
di.ScrollingEnabled=true end
U=nil
X=ae(dn.X/r.Scale.Scale*.3,-160,160)
c0(false)end)end)
local c1
local dg=a("TextButton",{Name="Type",Text="",AutoButtonColor=false,BackgroundTransparency=1,AnchorPoint=ab(1,.5),Position=d(1,4,.5,0),Size=d(1,12,1,6),ZIndex=11},B)
dg.MouseButton1Click:Connect(function()
if n.Disabled or c1 then
return end
c1=a("TextBox",{Name="Number",BackgroundTransparency=1,TextXAlignment=am.Right,TextSize=12*aZ(),FontFace=ax.Bold,TextColor3=bl(),Text=string.format("%."..n.Rounding.."f",n.Value),ClearTextOnFocus=false,AnchorPoint=B.AnchorPoint,Position=B.Position,Size=b(ad(64,N),18),ZIndex=12},u)
a("Frame",{BackgroundColor3=bl(),BorderSizePixel=0,AnchorPoint=ab(1,1),Position=ag(1,1),Size=b(ad(28,N),1),ZIndex=12},c1)
B.Visible=false
c1.FocusLost:Connect(function()
local dh=tonumber((c1.Text:gsub("[^%d%.%-]","")))
c1:Destroy()
c1,B.Visible=nil,true
if dh then
n:SetValue(dh)end end)
c1:CaptureFocus()
c1.CursorPosition,c1.SelectionStart=#c1.Text+1,1 end)
local dh={Holder=u,Label=A,Refit=cv}
function dh.range()
cv()
L()
by()end
function dh.show(di)
O(q(n.Value))
if U then
return end
if di then
if W~=cy(n.Value)then
ak.Wake(cX)end else
W,X=cy(n.Value),0
by()end end
function dh.changed(di)
if di then
F:Wake(1.2)end
if T then
ar("Tick",.9+.25*cy(n.Value))end end
function dh.disable(di)
A.TextTransparency=di and.5 or 0
B.TextTransparency=di and.5 or 0
E:FindFirstChildOfClass"UIGradient".Color=D()
E.BackgroundTransparency=di and.6 or 0
F:Show(not di,true)
G.BackgroundTransparency=di and.3 or 0 end
return dh end
function aB:AddSlider(m,n)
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
function aB:AddDropdown(m,n)
n=n or{}
local o=self.W
local p=self:Control{Type="Dropdown",Values=n.Values or{},Multi=n.Multi==true,AllowNull=n.AllowNull==true,SpecialType=n.SpecialType,Text=n.Text,Disabled=n.Disabled==true,Tooltip=n.Tooltip,Callback=n.Callback,Changed=nil}
local q,r,s=self:NextOrder(),n.Visible~=false,n.Text~=nil
p.Visible=r
local function t()
local u={}
if p.SpecialType=="Player"then
for v,w in ipairs(a_:GetPlayers())do
if w~=a_.LocalPlayer or n.ExcludeLocalPlayer==false then
aj(u,{Key=w.Name,Label=w.DisplayName})end end elseif p.SpecialType=="Team"then
for v,w in ipairs(aN"Teams":GetTeams())do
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
if#H>1 and aI(I,13,aw.GothamMedium)>E-44 then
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
P=ad(P,ai(320,aI(R.Label,13,aw.GothamMedium)*1.05+62))end end
P=math.ceil(P)
local Q=p.Multi and#L>1 and j or 0
local R=ai(#L,k)*i
local S=12+N+ad(R,i)+Q
local T=a("Frame",{Name="DropdownDrawer",Size=b(P,0),ClipsDescendants=true,ZIndex=1},nil)
bt(T,12,40)
o:PlacePopup(T,y,6,S)
local U
if M then
local V=aV(T,"search",nil,15,3)
if V then
V.Position=b(21,22)
f(V,{ImageColor3="TextMuted"})end
f(a("Frame",{Position=b(10,N+1),Size=d(1,-20,0,1),BackgroundTransparency=.82,BorderSizePixel=0,ZIndex=3},T),{BackgroundColor3="Rim"})
U=f(a("TextBox",{BackgroundTransparency=1,Position=b(36,4),Size=d(1,-46,0,N-2),Text="",PlaceholderText="Search",FontFace=at,TextSize=13,TextXAlignment=am.Left,ClearTextOnFocus=false,ZIndex=3},T),{TextColor3="TextPrimary",PlaceholderColor3="TextMuted",FontFace=bc.Medium.FontFace})
a0(U)end
local V=a("ScrollingFrame",{BackgroundTransparency=1,BorderSizePixel=0,Position=b(0,6+N),Size=d(1,0,1,-(12+N+Q)),CanvasSize=d(),ScrollBarThickness=2,ScrollingDirection=Enum.ScrollingDirection.Y,ZIndex=2},T)
f(V,{ScrollBarImageColor3="Accent"})
local W=a("Frame",{BackgroundTransparency=1,Position=b(6,0),Size=d(1,-12,0,i),Visible=false,ZIndex=2},V)
local X=f(a("Frame",{AnchorPoint=ab(.5,.5),Position=ag(.5,.5),Size=ag(1,1),BackgroundTransparency=.92,BorderSizePixel=0,ZIndex=2},W),{BackgroundColor3="LensTint"})
al(X,8)
local Y=bv(W,X,bU.ListLens)
local Z=cE{{X,"BackgroundTransparency"}}
Z(0)
local _
local aF=S-(12+N+Q)
local aY,a8,bg,bo={},{},{},{}
H=function()
for by,b7 in pairs(bo)do
b7()end end
local function by(b7)
local cv=a8[b7]
local cw=(b7-1)*i
local cx=a("TextButton",{Name=cv.Label,Text="",AutoButtonColor=false,BackgroundTransparency=1,Position=b(6,cw),Size=d(1,-12,0,i),ZIndex=3},V)
aj(aY,cx)
local cy=p.DisabledValues[cv.Key]
local cW=ao(cx,{Text=cv.Label,FontFace=at,TextSize=13,Position=b(10,0),Size=d(0,P-52,1,0),TextColor3=u(cv.Key)and e.TextPrimary or e.TextSecondary,TextTransparency=cy and.55 or 0,ZIndex=4})
local cX,cY
local function cZ()
cX=bm(cx,8,2)
cX.Size,cX.BackgroundTransparency=d(1,0,1,-2),1
cY=bJ(cx,4,20,20,6)
cY.Position=d(0,P-30,.5,0)
local c_=aV(cY,"check",nil,14,5)
if c_ then
c_.Position,c_.ImageColor3=ag(.5,.5),aK()end end
local c_
local function c0(c1)
local dg=u(cv.Key)
if dg==c_ then
return end
c_=dg
local dh=dg and e.TextPrimary or e.TextSecondary
if dg and not cX then
cZ()end
if cX then
cY.Visible=dg
local di=dg and ck()or 1
if c1 then
cX.BackgroundTransparency=di else
ac(cX,h.Hover,{BackgroundTransparency=di})end end
if c1 then
cW.TextColor3=dh else
ac(cW,h.Hover,{TextColor3=dh})end end
c0(true)
bo[b7]=c0
cx.MouseEnter:Connect(function()
Y:SetTarget(cw)
if not W.Visible then
Y:Snap()end
W.Visible=true
if not _ then
Z(1,h.Hover)end
_=b7
if not u(cv.Key)then
ac(cW,h.Hover,{TextColor3=e.TextPrimary})end end)
cx.MouseLeave:Connect(function()
task.defer(function()
if _~=b7 or not cx.Parent then
return end
_=nil
Z(0,h.Leave)end)
if not u(cv.Key)then
ac(cW,h.Leave,{TextColor3=e.TextSecondary})end end)
cx.MouseButton1Click:Connect(function()
if cy then
return end
if p.Multi then
p.Value[cv.Key]=(not p.Value[cv.Key])or nil
I()else
if p.Value==cv.Key and p.AllowNull then
p.Value=nil else
p.Value=cv.Key end
I()
o:ClosePopup()end end)end
local function b7()
local cv=ad(0,#a8*i-aF)
local cw=ae(V.CanvasPosition.Y/o.Scale.Scale,0,cv)
local cx=ad(1,af(cw/i)-1)
local cy=ai(#a8,math.ceil((cw+aF)/i)+2)
for cW=cx,cy do
if not bg[cW]then
bg[cW]=true
by(cW)end end end
local cv
local function cw(cx)
for cy,cW in ipairs(aY)do
cW:Destroy()end
table.clear(aY)
table.clear(a8)
table.clear(bg)
table.clear(bo)
local cy=cx and cx~=""and cx:lower()or nil
for cW,cX in ipairs(L)do
if not cy or cX.Label:lower():find(cy,1,true)then
aj(a8,cX)end end
V.CanvasSize=b(0,#a8*i)
b7()
if#a8==0 and not cv then
cv=f(ao(V,{FontFace=at,TextSize=13,TextXAlignment=am.Center,Size=d(1,0,0,i),ZIndex=4}),{TextColor3="TextMuted"})end
if cv then
cv.Visible,cv.Text=#a8==0,cy and"Nothing found"or"Nothing here yet"end end
V:GetPropertyChangedSignal"CanvasPosition":Connect(b7)
cw(nil)
if U then
U:GetPropertyChangedSignal"Text":Connect(function()
W.Visible,_=false,nil
Z(0)
cw(U.Text)end)end
if Q>0 then
local function cx(cy,cW,cX)
local cY=f(a("TextButton",{Name=cy,Text=cy,AutoButtonColor=false,BackgroundTransparency=.88,BorderSizePixel=0,TextSize=12,AnchorPoint=ab(cW,1),Position=d(cW,6-12*cW,1,-6),Size=d(.5,-9,0,Q-8),ZIndex=4},T),{TextColor3="TextPrimary",BackgroundColor3="LensTint",FontFace=bc.Bold.FontFace})
al(cY,8)
f(a("UIStroke",{ApplyStrokeMode=aQ.Border,Transparency=.6},cY),{Color="Rim"})
cY.MouseEnter:Connect(function()
ac(cY,h.Hover,{BackgroundTransparency=.78})end)
cY.MouseLeave:Connect(function()
ac(cY,h.Leave,{BackgroundTransparency=.88})end)
a0(cY)
cY.MouseButton1Click:Connect(cX)end
local function cy(cW)
local cX=false
for cY,cZ in ipairs(a8)do
if u(cZ.Key)~=cW and not p.DisabledValues[cZ.Key]then
p.Value[cZ.Key],cX=cW or nil,true end end
if cX then
I()end end
cx("Pick all",0,function()
cy(true)end)
cx("Clear",1,function()
cy(false)end)end
ac(z,h.Hover,{Transparency=.35})
B(true)
local cx=h.Pour(o,T,y,P,S)
o:OpenPopup(cx.Shell,function()
J,H=false,nil
ac(z,h.Leave,{Transparency=p.Disabled and.9 or.78})
B(false)
cx.Close()end)end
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
g:GiveSignal(a_.PlayerAdded:Connect(G))
g:GiveSignal(a_.PlayerRemoving:Connect(G))end
local N=self
self:Mount(function()
w=a("Frame",{Name="Dropdown",BackgroundTransparency=1,Size=d(1,0,0,s and 54 or 32),LayoutOrder=q,Visible=r})
if s then
x=f(ao(w,{Text=p.Text,FontFace=at,TextSize=13,Size=d(1,0,0,18)}),{TextColor3="TextSecondary"})end
y=a("TextButton",{Name="Field",Text="",AutoButtonColor=false,AnchorPoint=ab(0,1),Position=d(0,0,1,0),Size=d(1,0,0,32),ZIndex=2},w)
z=be(y,9)
A=ao(y,{FontFace=at,TextSize=13,Position=b(12,0),Size=d(1,-40,1,0),ZIndex=3})
local O
B,O=b4(y,3)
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
return aI(R,13,aw.GothamMedium)*1.06+46 end
if s then
local Q=cq(N,w,x,y,32,P)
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
local Q=cO(y,z,p,A)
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
function aB:AddInput(i,j)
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
local A=be(t,9)
u=f(a("TextBox",{BackgroundTransparency=1,Position=b(12,0),Size=d(1,-24,1,0),Text=p,PlaceholderText=j.Placeholder or"",TextSize=13,FontFace=at,TextXAlignment=am.Left,TextTruncate=aG.AtEnd,ClearTextOnFocus=j.ClearTextOnFocus==true,ZIndex=3},t),{TextColor3="TextPrimary",PlaceholderColor3="TextMuted",FontFace=bc.Medium.FontFace})
a0(u)
local B=cO(t,A,l,u)
function x()
u.TextEditable=not l.Disabled
B()end
local C
local function D()
C=C or bE(au.Quick,.35,0,function(E)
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
ac(A,h.Leave,{Transparency=.78,Color=bG()})
if l.Finished and E and u.Text~=l.Value then
z(u.Text)end end)
cr(k,t,function()
if l.Disabled and j.DisabledTooltip then
return j.DisabledTooltip end
return l.Tooltip end)
y()
if l.Disabled then
x()end
if o and not l.MaxLength then
v=cq(self,q,r,t,32,function()
return ad(110,aI(j.Placeholder or"",13,aw.GothamMedium)+28)end)end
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
local cW
do
local i={}
local j=false
local k={[aC.MouseButton1]="MB1",[aC.MouseButton2]="MB2",[aC.MouseButton3]="MB3"}
local function l(m)
if m.UserInputType==aC.Keyboard then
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
local y=ao(w,{TextSize=12,TextXAlignment=am.Center,TextTruncate=aG.None,Size=ag(1,1),ZIndex=4})
local z=ao(v,{FontFace=at,TextSize=13,ZIndex=3})
local A=ao(v,{FontFace=at,TextSize=12,TextXAlignment=am.Right,TextTruncate=aG.None,AnchorPoint=ab(1,0),Position=ag(1,0),Size=d(0,50,1,0),ZIndex=3})
local B={Row=v,Cap=w,Rim=x,Key=y,Label=z,Mode=A,Paint=aH()}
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
v[B]=bX(B.Value)
y=ad(y,aI(v[B],12,aw.GothamBold)+14)
z=ad(z,aI(B.Text,13,aw.GothamMedium)*1.06)end end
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
F(D.Key,"TextColor3",C and aK()or e.TextSecondary)
E(D.Label,"Position",b(y+10,0))
E(D.Label,"Size",d(1,-y-62,1,0))
E(D.Label,"Text",B.Text)
F(D.Label,"TextColor3",C and e.TextPrimary or e.TextSecondary)
E(D.Mode,"Text",if C then"On"elseif B.Mode=="Toggle"then"Off"else B.Mode)
F(D.Mode,"TextColor3",C and bl()or e.TextMuted)end end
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
function cW(t)
local u=aH()
local v=a("Frame",{Name="Keybinds",BackgroundTransparency=1,Position=d(0,0,.4,0),Size=b(m.Width,m.Head),Visible=false,ZIndex=150},t)
local w=a("TextButton",{Name="Body",Text="",AutoButtonColor=false,BackgroundColor3=aq(1,1,1),BorderSizePixel=0},v)
al(w,m.Radius)
f(a("UIGradient",{Rotation=90},w),{Color=b2})
f(a("UIStroke",{ApplyStrokeMode=aQ.Border},w),{Color="Rim",Transparency=bF})
b0(w,m.Radius,.8,2)
local x=bs(w,21,"ShadowTransparency",0)
x.Parent=v
local y={bH(v,2),bH(v,2)}
local z=aV(v,"keyboard",nil,17,3)
if z then
z.Position=b(25,22)
f(z,{ImageColor3="TextMuted"})end
f(ao(v,{Text="Keybinds",TextSize=14,Position=b(z and 42 or m.Pad,12),Size=d(1,-110,0,20),ZIndex=3}),{TextColor3="TextPrimary"})
local A=f(ao(v,{FontFace=at,TextSize=12,Text="",TextXAlignment=am.Right,AnchorPoint=ab(1,0),Position=d(1,-m.Pad,0,12),Size=b(60,20),ZIndex=3}),{TextColor3="TextMuted"})
a("Frame",{Name="Rows",BackgroundTransparency=1,Position=b(m.Pad,m.Head),Size=d(1,-m.Pad*2,1,-m.Head),ZIndex=3},v)
local B,C=Vector2.zero,ab(m.Width,m.Head)
local D={x=0,y=0,vx=0,vy=0,toX=0,toY=0,Whole=true,join=m.Join,side=aU}
local E
local function F()
B=t.AbsoluteSize
local G=D.side
D.toX,D.toY=ae(D.toX,0,ad(0,B.X-C.X)),ae(D.toY,0,ad(0,B.Y-C.Y))
local H=m.Join+4
if G==aU or G==a4 then
D.toX=G==aU and 0 or B.X-C.X
D.toY=ae(D.toY,H,ad(H,B.Y-C.Y-H))elseif G then
D.toY=G==bd and 0 or B.Y-C.Y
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
local K=I==aU and G+J or 0
local L=I==bd and H+J or 0
local M=I==a4 and B.X-G-C.X+J or 0
local N=I==bu and B.Y-H-C.Y+J or 0
u(w,"Position",b(-K,-L))
u(w,"Size",d(1,K+M,1,L+N))
u(x,"Position",d(.5,(M-K)/2,.5,(N-L)/2))
u(x,"Size",d(1,K+M+42,1,L+N+42))
local O=af(self.join+.5)
if I then
for P,Q in ipairs(y)do
Q.Place(u,I,P==2,O,I==aU and-G or 0,I==bd and-H or 0,I==a4 and B.X-G or C.X,I==bu and B.Y-H or C.Y,C.Y)end else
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
if D.side==a4 then
D.toX-=H-J.X elseif D.side==bu then
D.toY-=I-J.Y end
G()end}
local function H(I,J,K)
local L={J,B.X-I-C.X,B.Y-J-C.Y,I}
local M=aU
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
u=aH()
G()end)
t:GetPropertyChangedSignal"AbsoluteSize":Connect(function()
if not v.Visible then
return end
local I=B
if D.side==aU or D.side==a4 then
D.toY*=t.AbsoluteSize.Y/ad(1,I.Y)end
G()end)
w.InputBegan:Connect(function(I)
if not aP(I)then
return end
local J,K,L=I.Position,D.x,D.y
local M=false
D.toX,D.toY,D.vx,D.vy=K,L,0,0
aT(I,function(N)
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
D.vx,D.vy=O~=aU and O~=a4 and N.X or 0,O~=bd and O~=bu and N.Y or 0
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
bP.KeyPicker=function(t,u,v,w,x)
x=x or{}
local y,z=t.W,t.Host
local A=x.Default
if typeof(A)=="EnumItem"then
A=A.Name end
local B=t:Control{Type="KeyPicker",Value=A or"None",Mode=x.Mode or"Toggle",Modes=x.Modes or{"Always","Toggle","Hold"},Text=x.Text or(v and v.Text)or tostring(w),NoUI=x.NoUI==true,SyncToggleState=x.SyncToggleState==true,Callback=x.Callback,ChangedCallback=x.ChangedCallback,Toggled=false,Changed=nil,Clicked=nil}
local C,D
local E,F
local G,H=false,false
local I=aH()
local function J()
if not C then
return end
local K=G and"..."or bX(B.Value)
local L=not G and B.Value~="None"and B.Mode~="Toggle"and" "..tostring(B.Mode):lower()or""
I(C,"Text",(K:gsub("[<>&]",{["<"]="&lt;",[">"]="&gt;",["&"]="&amp;"}))..(L~=""and'<font transparency="0.4">'..L.."</font>"or""))
I(C,"Size",b(ad(32,aI(K..L,11,aw.GothamBold)+16),24))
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
bt(T,12,30)
local function U(V,W,X,Y)
return f(ao(T,{FontFace=at,TextSize=W,TextXAlignment=Y or am.Center,Position=b(14,V),Size=d(1,-28,0,16),ZIndex=3}),{TextColor3=X})end
local function V(W,X,Y,Z,_)
local aF=f(a(X,{Name=W,BorderSizePixel=0,Position=b(12,Y),Size=d(1,-24,0,Z),ZIndex=2},T),{BackgroundColor3="Field",BackgroundTransparency=ch})
al(aF,_)
return aF end
U(13,13,"TextPrimary",am.Left).Text=B.Text
local W=V("Well","TextButton",40,56,10)
W.Text,W.AutoButtonColor="",false
local X=a("UIStroke",{ApplyStrokeMode=aQ.Border},W)
local Y=c.Grain(W,3,198,45,328,c.ENDS,{ImageColor3="Accent"})
if Y then
Y.AnchorPoint,Y.Position=ab(.5,.5),ag(.5,.5)end
local Z=f(ao(W,{Name="Key",TextSize=16,TextXAlignment=am.Center,AnchorPoint=ab(.5,.5),Position=ag(.5,.5),BorderSizePixel=0,ZIndex=4}),{BackgroundColor3="Accent"})
al(Z,9)
W.MouseButton1Click:Connect(function()
L(not G)end)
local _=U(102,11,"TextMuted")
local aF,aY=nil,{}
if Q then
local a8=V("Modes","Frame",130,32,9)
aF=f(a("Frame",{Name="Lens",BorderSizePixel=0,BackgroundTransparency=.72,Size=d(1/#P,-6,1,-6),ZIndex=3},a8),{BackgroundColor3="Accent"})
al(aF,7)
for bg,bo in ipairs(P)do
local by=f(a("TextButton",{Text=tostring(bo),AutoButtonColor=false,BackgroundTransparency=1,TextSize=12,TextTruncate=aG.AtEnd,Position=ag((bg-1)/#P,0),Size=ag(1/#P,1),ZIndex=4},a8),bc.Bold)
a0(by)
aY[bo]=by
by.MouseButton1Click:Connect(function()
B.Mode,B.Toggled=bo,false
J()
g:UpdateKeybindFrame()end)end end
local a8=U(Q and 172 or 130,11,"TextMuted")
E=T
function F()
local bg=G and"Press a key"or bX(B.Value)
I(Z,"Text",bg)
Z.TextColor3=G and e.TextPrimary or aK()
Z.BackgroundTransparency=G and 1 or 0
I(Z,"Size",b(ae(aI(bg,16,aw.GothamBold)+22,38,R-40),36))
X.Color,X.Transparency=G and e.Accent or bG(),G and.1 or.78
if Y then
Y.ImageTransparency=G and c.Faint(.1)or.75 end
_.Text=if not G then(g.IsMobile and"Tap"or"Click").." the key to change it"elseif g.IsMobile then"Needs a keyboard"else"Esc cancels, Backspace clears it"
local bo=table.find(P,B.Mode)
if aF then
local by=d(((bo or 1)-1)/#P,3,0,3)
if aF.Visible and aF.Parent.AbsoluteSize.Y>0 and bo then
ac(aF,h.Move,{Position=by})else
aF.Position=by end
aF.Visible=bo~=nil end
for by,b7 in pairs(aY)do
b7.TextColor3=by==B.Mode and e.TextPrimary or e.TextMuted end
a8.Text=M[B.Mode]or aF and""or tostring(B.Mode)end
L(O)
y:PlacePopup(T,C,8,S,true)
local bg=h.Pour(y,T,C,R,S)
y:OpenPopup(bg.Shell,function()
E=nil
L(false)
bg.Close()end)end
local function O(P)
C=f(a("TextButton",{Name="Keycap",Text="",RichText=true,AutoButtonColor=false,BackgroundTransparency=.84,BorderSizePixel=0,TextSize=11,Visible=not(g.IsMobile and v and v.Type=="Toggle"),LayoutOrder=500,ZIndex=4},P),{BackgroundColor3="LensTint",TextColor3="TextPrimary",FontFace=bc.Bold.FontFace})
a0(C)
al(C,7)
D=f(a("UIStroke",{ApplyStrokeMode=aQ.Border,Transparency=.55},C),{Color="Rim"})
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
if aM:GetFocusedTextBox()then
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
g:GiveSignal(aM.InputBegan:Connect(function(Q)
local R=l(Q)
if not R then
return end
for S,T in ipairs(table.clone(i))do
if T.Value==R or T._listening()then
task.spawn(T._began,R,Q)end end end))
g:GiveSignal(aM.InputEnded:Connect(function(Q)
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
local cv
do
local i=232
local j=i-24
local k=143
local l=16
function cv()
local m={}
for n=0,6 do
aj(m,aJ(n/6,Color3.fromHSV(n/6,1,1)))end
return aL(m)end
local function m(n)
local o=cj(n,14,4,6)
o.Size,o.Position=b(8,14),ag(0,.5)
return o end
local function n(o,p,q,r,s)
local t=a("UIScale",{Scale=1},p)
bZ(o,function(u,v)
ac(t,h.Enter,{Scale=1.2})
return q()end,r,function()
ac(t,h.Leave,{Scale=1})end,s)end
bP.ColorPicker=function(o,p,q,r,s)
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
a("UIGradient",{Rotation=90,Color=aL(aq(1,1,1),Color3.fromRGB(214,214,222))},z)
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
B.AlphaGradient.Color=aL(u.Value)end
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
bt(G,12,30)
t:PlacePopup(G,y,8,F)
f(ao(G,{Text=u.Title,TextSize=12,Position=b(12,12),Size=d(1,-42,0,18),ZIndex=2}),{TextColor3="TextPrimary"})
db(G,t)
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
a("UIGradient",{Color=cv()},M)
c.Cells(M,26,2,3,7)
local N=m(M)
H+=l+8
local O,P
if E then
local Q=a("Frame",{Position=b(12,H),Size=b(j,l),ZIndex=2},G)
be(Q,7)
local R=a("Frame",{Size=ag(1,1),BackgroundColor3=aq(1,1,1),BorderSizePixel=0,ZIndex=3},Q)
al(R,7)
P=a("UIGradient",{Color=aL(u.Value),Transparency=NumberSequence.new(0,1)},R)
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
be(R,8)
local S=f(a("TextBox",{BackgroundTransparency=1,Position=b(10,0),Size=d(1,-20,1,0),FontFace=bR,TextSize=13,TextXAlignment=am.Left,ClearTextOnFocus=false,ZIndex=3},R),{TextColor3="TextPrimary"})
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
local aY,by,bg,a8
do
local i=aW*a6+26
local j=4
local k=1.2
local l={success={"check","Accent"},warning={"triangle-alert","Warning"},error={"circle-x","Danger"},info={"info","Accent"}}
bg,a8={},{}
local function m()
if aY and aY.Parent then
return aY end
local n=g.ScreenGui
if not n then
if by and by.Parent then
n=by else
n=a("ScreenGui",{Name="FishyUINotifications",ResetOnSpawn=false,IgnoreGuiInset=true,DisplayOrder=1001},nil)
b_(n)
by=n end end
aY=a("Frame",{Name="Notifications",BackgroundTransparency=1,ZIndex=300},n)
a("UIListLayout",{Padding=ap(0,8),SortOrder=Enum.SortOrder.LayoutOrder},aY)
return aY end
local function n()
local o=g.IsMobile and g.Window and g.Window._W
if not(o and o.Shape=="side"and o.Holder.Visible and not o.Customizing)then
return nil end
local p,q=o.Holder.AbsolutePosition.X+o.Holder.AbsoluteSize.X,o.Holder.AbsolutePosition.Y-g.ScreenGui.AbsolutePosition.Y
return p>i+120 and p<g.ScreenGui.AbsolutePosition.X+a3().X+40 and q<a3().Y/2 and o or nil end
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
local v=if t and u and u.PillBeside(s==0 and aU or a4,330)then 60 else 16
q.AnchorPoint=ab(s,t and 1 or 0)
q.Size=d(0,i,1,t and-32 or-(bz:GetGuiInset().Y+20))
q.Position=d(s,v*(1-2*s),t and 1 or 0,t and-16 or bz:GetGuiInset().Y+4)
q.UIListLayout.VerticalAlignment=t and Enum.VerticalAlignment.Bottom or Enum.VerticalAlignment.Top
return s end
local function q()
local r=bg[1]
for s,t in ipairs(bg)do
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
local C=if B and B[2]~="Accent"then e[B[2]]else bl()
r+=1
local D=a("Frame",{Name="Toast",BackgroundTransparency=1,Size=d(1,0,0,0),LayoutOrder=r},x)
local E=a("TextButton",{Text="",AutoButtonColor=false,Size=d(1,0,0,0),AutomaticSize=az.Y,Position=A,BackgroundColor3=aq(1,1,1),BorderSizePixel=0,ZIndex=2},D)
al(E,14)
a("UIGradient",{Rotation=90,Color=b2()},E)
a("UIStroke",{ApplyStrokeMode=aQ.Border,Color=e.Rim,Transparency=bF()},E)
b0(E,14,.8,3)
local F=aV(E,u.Icon,nil,19,5)or aV(E,B and B[1],not B and tostring((u.Title or"")~=""and u.Title or u.Description)or nil,19,5)or aV(E,"bell",nil,19,5)
if F then
local G=a("Frame",{Name="Plate",Position=b(z and 8 or 13,z and 6 or 13),Size=b(z and 28 or 36,z and 28 or 36),BackgroundColor3=C,BackgroundTransparency=.82,BorderSizePixel=0,ZIndex=4},E)
al(G,z and 8 or 10)
F.Position,F.ImageColor3,F.Parent=ag(.5,.5),C,G end
local G=a("Frame",{Name="Body",BackgroundTransparency=1,Size=d(1,0,0,0),AutomaticSize=az.Y,ZIndex=3},E)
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
J=J or ao(G,{FontFace=at,TextSize=z and 12 or 13,RichText=true,TextColor3=e.TextSecondary,TextWrapped=true,TextTruncate=aG.None,TextYAlignment=Enum.TextYAlignment.Top,Size=d(1,0,0,0),AutomaticSize=az.Y,LayoutOrder=2,ZIndex=3})
J.Text=tostring(u.Description)end
if I then
I.Visible=L end
if J then
J.Visible=M end end
K()
local L,M=cU(E,C,4)
L.AnchorPoint,L.Position=ab(0,1),d(0,13,1,z and-4 or-9)
local N=false
local O,P=os.clock(),false
local Q,R,S=aW,ae(v/aW,0,86400),nil
aj(bg,w)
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
M(af(aW*W+.5))
if W==1 and not w._done then
w._done=true
S=as(ai(v,4),function()
w:Destroy()end)end end end
function w:Destroy()
if N then
return end
N=true
local W=table.find(bg,w)
if W then
table.remove(bg,W)end
if S then
pcall(task.cancel,S)end
ac(E,h.Leave,{Position=A})
as(h.Exit.Time,function()
ac(D,h.Move,{Size=d(1,0,0,0)})
local X=table.remove(a8,1)
if X then
X()end
if#a8>0 then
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
if#a8>0 then
q()end end)
E.InputBegan:Connect(function(W)
if not aP(W)or N then
return end
local X,Y=W.Position,ab(math.sign(A.X.Offset),math.sign(A.Y.Offset))
local Z,_=0,false
aT(W,function(aF)
if N then
return end
local bo=aF-X
_=_ or ab(bo.X,bo.Y).Magnitude>aa.TapSlop
if not _ then
return end
Z=bo.X*Y.X+bo.Y*Y.Y
if Z<0 then
Z=Z/(1-Z/24)end
if U then
U:Cancel()end
E.Position=b(af(Z*Y.X+.5),af(Z*Y.Y+.5))end,function(aF,bo)
if N or bo and not _ then
return end
if not _ or not bo and(Z>90 or Z>8 and aF:Dot(Y)>500)then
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
if#bg<o()and#a8==0 then
s(self,t,v,w)
return w end
local function y()
s(self,t,v,w)end
aj(a8,y)
function w:Destroy()
local z=table.find(a8,y)
if z then
table.remove(a8,z)end end
q()
return w end
function g:SetNotifySide(t)
self.NotifySide=t
if aY and aY.Parent then
p(aY)end end end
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
be(m,9)
return a(l,{BackgroundTransparency=1,Position=b(6,6),Size=d(1,-12,1,-12),ZIndex=3},m),m end
function c.Setters(k,l,m)
for n,o in ipairs(l)do
k["Set"..o]=function(p,q)
k[o]=q
m(o)end end end
local k=aq(1,1,1)
function aB:AddImage(l,m)
local n=a2({Type="Image",Color=k,ScaleType=Enum.ScaleType.Fit,Transparency=0,BackgroundTransparency=0,Height=200},m)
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
n.RectSize=v or q and ab(aD,aD)or Vector2.zero end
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
function aB:AddVideo(m,n)
local o=a2({Type="Video",Video="",Looped=false,Volume=1,Playing=false,Height=200},n)
local p
local function q(r)
if p then
p[r]=r=="Video"and bW(o.Video)or o[r]end end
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
function aB:AddUIPassthrough(m,n)
local o,p=a2({Type="UIPassthrough",Height=24},n),nil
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
function aB:AddViewport(n,o)
local p=a2({Type="Viewport",Interactive=false,AutoFocus=true,Clone=true,Height=200},o)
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
if p.Interactive and aM:GetLastInputType()~=aC.Touch then
v(true)end end)
q.MouseLeave:Connect(function()
v(false)end)
q.InputBegan:Connect(function(y)
if not p.Interactive or not aP(y)and y.UserInputType~=aC.MouseButton2 then
return end
local z,A=y.Position,y.UserInputType==aC.Touch
if A then
v(true)end
aT(y,function(B)
if not x then
u((z.X-B.X)*.01,(z.Y-B.Y)*.01)end
z=B end,function()
if A then
v(false)end end)end)
q.InputChanged:Connect(function(y)
if p.Interactive and y.UserInputType==aC.MouseWheel then
p:Zoom(y.Position.Z*p:GetDistance()*.12)end end)
q.TouchPinch:Connect(function(y,z,A,B)
local C=p:GetDistance()
x=p.Interactive and B==Enum.UserInputState.Change and(x or C)
if x then
p:Zoom(C-x/ad(z,.05))end end)
return function()
v(false)end end,"Object")end end
local b7,cw,aF=420,16,14
local bo=24
local cX,cx
do
local i,j=aq(1,1,1),aq()
local k,l,m=.88,.85,(bo-1)/bo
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
return m+.5/bo,1-s end
local t=if s>.97 then(1-(1-r)/k)/2 else.5+(1-s)/l/2
return q*m,ae(t,0,1)end
function cx(p,q,r,s,t,u,v,w,x)
local y=s/bo
local z=a("Frame",{Name="ColorField",Position=b(q,r),Size=b(s,af(y*t+.5)),BackgroundColor3=i,BorderSizePixel=0,ZIndex=u},p)
a("UIGradient",{Color=cv()},z)
local function A(B,C,D,E,F,G,H)
local I=a("Frame",{Name=B,BackgroundColor3=C,Position=D,Size=E,BorderSizePixel=0,ZIndex=F},z)
a("UIGradient",{Rotation=90,Transparency=G,Color=H},I)
return I end
A("Tint",i,d(),ag(1,.5),u+1,NumberSequence.new(1-k,1),cd)
A("Shade",j,ag(0,.5),ag(1,.5),u+1,NumberSequence.new(1,1-l),cd)
A("Greys",i,ag(m,0),ag(1-m,1),u+2,NumberSequence.new(0),aL(i,j))
c.Cells(z,bo,t,u+3)
z.Active=true
bZ(z,function(B,C)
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
local y=b9().Keypoints
return x(y[1].Value,y[#y].Value)elseif v=="Popups"then
return x(e.PaneTop,e.PaneBottom)elseif v=="Accent"or v=="Toggles"or v=="Sliders"then
local y=bb().Keypoints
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
return f(a("UIStroke",{Transparency=.72,ApplyStrokeMode=aQ.Border},y),{Color="Glyph"})end
function c.RingColor(y)
return c.Luminance(y)>.8 and Color3.fromRGB(52,52,60)or i end
local function y(z,A,B,C,D)
local E=bw(A,"")
if not E then
return nil end
return f(a("ImageLabel",{Name="Glyph",AnchorPoint=ab(.5,.5),BackgroundTransparency=1,Image=a5(),ImageRectOffset=E,ImageRectSize=ab(aD,aD),Size=b(B,B),ZIndex=C},z),{ImageColor3=D})end
function cX(z)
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
br(true,false,W)
if L then
L()end end
local W
local function X()
if N then
return end
N=bh.Heartbeat:Connect(function()
N:Disconnect()
N=nil
if R then
return end
W=W or cI(D)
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
if b3()then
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
ce()
g:UpdateKeybindFrame()
O={}
local cy=O
as(.5,function()
if O~=cy then
return end
O=nil
c.Save()end)end
local function _(cy)
P=nil
g:_showLook(cy,.3)
if L then
L(true)end
c.Save()end
local cy=a("Frame",{Name="Customize",AnchorPoint=ab(.5,.5),BackgroundTransparency=1,ZIndex=1},A)
local cY=a("UIScale",{Scale=1},cy)
bs(cy,22,"ShadowTransparency",0)
local cZ=a("Frame",{Name="Body",Size=ag(1,1),Active=true,ClipsDescendants=true,ZIndex=1},cy)
local c_=cg(cZ,g.CornerRadius,50,true)
local c0=a("Frame",{Name="Sheen",Size=d(1,0,.55,0),BackgroundColor3=i,BorderSizePixel=0,ZIndex=2},cZ)
local c1=al(c0,g.CornerRadius)
f(a("UIGradient",{Rotation=90},c0),{Transparency=cB})
local dg=setmetatable({Scale=cY,Holder=cy,PinControl=false},{__index=z})
function dg:ShowTooltip()end
function dg:HideTooltip()end
local function dh(di,dj,dk,dl,dm,dn,dp,dq)
dq=dq or{}
return f(ao(di,{Text=dj,TextSize=dk,FontFace=dq.Bold and a9 or at,TextXAlignment=dq.Align or am.Left,Position=b(dl,dm),Size=b(dn,dq.Height or 18),ZIndex=dq.Z or 8},true),{TextColor3=dp})end
local function di(dj,dk,dl,dm,dn,dp,dq,dr,ds)
ds=ds or{}
local dt=ds.Medium and"Medium"or"Bold"
local du=f(a("TextButton",{Name="Link",Text=dk,TextSize=dl,AutoButtonColor=false,BackgroundTransparency=1,TextXAlignment=ds.Align or am.Left,TextTransparency=.08,Position=b(dm,dn),Size=b(dp,ds.Height or 28),ZIndex=9},dj),{TextColor3=dq,FontFace=function()
return ax[dt]end})
du.MouseEnter:Connect(function()
ac(du,h.Hover,{TextTransparency=0})end)
du.MouseLeave:Connect(function()
ac(du,h.Leave,{TextTransparency=.08})end)
du.MouseButton1Click:Connect(function()
ar"Press"
dr()end)
return du end
local function dj(dk,dl,dm,dn,dp,dq,dr)
local ds=f(a("TextButton",{Name=dl,Text="",AutoButtonColor=false,BorderSizePixel=0,Position=b(dm,dn),Size=b(dp,dq),ZIndex=8},dk),{BackgroundColor3=function()
return c.Button.Color{}end,BackgroundTransparency=function()
return c.Button.Clear{}end})
an.Corner(ds,10,"ButtonCorner",9)
f(a("UIGradient",{},ds),a1("Buttons",90))
local dt=f(an.Border(ds,c.Button.Rim{}),{Color="Rim"})
ds.MouseEnter:Connect(function()
ac(ds,h.Hover,{BackgroundTransparency=c.Button.Clear{}-.08})
ac(dt,h.Hover,{Transparency=.5})
ar"Hover"end)
ds.MouseLeave:Connect(function()
ac(ds,h.Leave,{BackgroundTransparency=c.Button.Clear{}})
ac(dt,h.Leave,{Transparency=c.Button.Rim{}})end)
ds.MouseButton1Click:Connect(function()
ar"Press"
dr()end)
return ds end
local function dk(dl,dm,dn)
local dp=a("Frame",{Name="Card",Position=b(aF,dm),Size=d(1,-aF*2,0,dn),ZIndex=3},dl)
bI(dp,aa.CardRadius)
return dp end
local function dl(dm,dn,dp,dq)
dp,dq=dp or 14,dq or 12
local dr=f(a("Frame",{Name="Mark",AnchorPoint=ab(0,.5),Position=b(dp,dq+11),Size=b(4,13),BorderSizePixel=0,ZIndex=8},dm),{BackgroundColor3="Accent"})
al(dr,2)
return dh(dm,dn,15,dp+12,dq,150,"TextPrimary",{Bold=true,Height=22})end
local dm=a("Frame",{Name="Head",BackgroundTransparency=1,Size=d(1,0,0,0),ZIndex=5},cZ)
local dn=a("Frame",{Name="Foot",BackgroundTransparency=1,AnchorPoint=ab(0,1),Position=ag(0,1),Size=d(1,0,0,56),ZIndex=5},cZ)
local dp
local dq=a("TextButton",{Name="PaintCover",Text="",AutoButtonColor=false,BackgroundTransparency=1,Size=ag(1,1),Visible=false,ZIndex=4},z.Overlay)
local dr=a("Frame",{Name="PaintRing",BackgroundTransparency=1,Visible=false,ZIndex=6},z.Overlay)
local ds=al(dr,12)
local dt=f(a("UIStroke",{Thickness=2,Transparency=1},dr),{Color="TextPrimary"})
local du,dv=false,0
local function dw()
du=false
dv+=1
local dx=dv
ac(dt,h.Exit,{Transparency=1})
as(h.Exit.Time,function()
if dx==dv then
dr.Visible=false end end)end
local function dx(dy)
Q=dy
if not dy or M~=1 then
return dw()end
local dz=dy==B
local dA,dB,dC=4,Vector2.zero,B.AbsoluteSize/C.Scale
if not dz then
local dD,dE,dF,dG=t(dy,z.Main)
if dF<=dD or dG<=dE then
return dw()end
dA=ai(dF-dD,dG-dE)>60*C.Scale and 2 or 5
dB,dC=z:ToLocal(ab(dD,dE)),ab(dF-dD,dG-dE)/C.Scale end
local dD={Position=b(dB.X-dA,dB.Y-dA),Size=b(dC.X+dA*2,dC.Y+dA*2)}
local dE=dy:FindFirstChildOfClass"UICorner"
ds.CornerRadius=ap(0,(dz and g.CornerRadius or dE and dE.CornerRadius.Offset or 6)+dA)
if du then
return ac(dr,h.Move,dD)end
du=true
dv+=1
dr.Position,dr.Size,dr.Visible=dD.Position,dD.Size,true
ac(dt,h.Hover,{Transparency=0})end
local function dy(dz)
if dz=="Window"or dz=="Edge"or dz=="Shadow"or dz=="Borders"then
return B end
local dA,dB
r(z.Main,function(dC,dD)
if dD~=dz or ai(dC.AbsoluteSize.X,dC.AbsoluteSize.Y)<3*C.Scale then
return end
local dE,dF,dG,dH=t(dC,z.Main)
local dI=ad(0,dG-dE)*ad(0,dH-dF)
if dI>0 and(not dA or dI>dB)then
dA,dB=dC,dI end end)
return dA end
local dz={}
local function dA(dB,dC,dD,dE)
local dF
bZ(dB,function(dG,dH)
dF=K
dF.ScrollingEnabled=false
return dC(dG,dH)end,dD,function()
dF.ScrollingEnabled=true
dE()end)end
local function dB(dC,dD,dE,dF,dG,dH,dI,dJ)
local dK=a("Frame",{Name="Segments",Position=b(dD,dE),Size=b(dF,dG),ZIndex=4},dC)
be(dK,8)
local dL=(dF-6)/#dH
local dM=a("Frame",{Name="Choice",BackgroundTransparency=1,Position=b(3,3),Size=b(dL,dG-6),ZIndex=5},dK)
bm(dM,6,5,false,true)
local dN,dO={},1
for dP,dQ in ipairs(dH)do
local dR=a("TextButton",{Name="Segment",Text="",AutoButtonColor=false,BackgroundTransparency=1,Position=b(3+(dP-1)*dL,0),Size=d(0,dL,1,0),ZIndex=8},dK)
dN[dP]=dh(dR,dQ,12,0,0,dL,function()
return dO==dP and e.TextPrimary or e.TextMuted end,{Align=am.Center,Height=dG})
if dI then
f(dN[dP],{FontFace=function()
return dI(dP)end})end
dR.MouseButton1Click:Connect(function()
ar"Tab"
dJ(dP)end)end
return dK,function(dP,dQ)
dM.Visible=dP~=nil
dO=dP
for dR,dS in ipairs(dN)do
dS.TextColor3=dO==dR and e.TextPrimary or e.TextMuted end
if not dP then
return end
local dR={Position=b(3+(dP-1)*dL,3)}
if dQ then
dM.Position=dR.Position else
ac(dM,h.Move,dR)end end end
dz[1]=function(dC,dD)
local dE=dp.width-aF*2
local dF=dE-28
local dG=dD<330
local dH=dG and 34 or 42
local dI=dH+(dG and 30 or 38)
local dJ=dF/bo
local dK,dL,dM=dG and 38 or 46,dG and 8 or 12,dG and 28 or 36
local dN=dK+dL+dM+(dG and 30 or 36)
local dO=ae(af((dD-dI-8-dN)/dJ),4,14)
local dP=dk(dC,0,af(dN+dO*dJ+.5))
dP.Active=true
local dQ=dl(dP,"")
local dR={}
local dS=1
local dT=c.PartNamed[F]
local dU=aH()
local function dV()
local dW=c.Current.paint[dT.Key]
return dW and dW.stops or u(dT.Key),dW end
local function dW()
local dX,dY=dV()
if not dY then
dY={stops=dX,angle=dT.Key=="Window"and 90 or(dT.Key=="Accent"or dT.Key=="Toggles"or dT.Key=="Sliders")and 0 or 90}
c.Current.paint[dT.Key]=dY end
return dY.stops,dY end
local function dX(dY)
local dZ=#dV()
if dY==(dZ>1)then
return end
Y()
local d_,d0=dW()
if dY then
local d1=d0.stops[1].color
local d2,d3,d4=d1:ToHSV()
d0.stops=dR[dT.Key]or{{color=d1,position=0},{color=d3<.06 and d1:Lerp(d4>.5 and j or i,.4)or Color3.fromHSV((d2+.11)%1,d3,d4),position=1}}
d0.stops[1].color=d1 else
dR[dT.Key]=d0.stops
d0.stops={{color=d0.stops[dS].color,position=0}}end
dS=1
Z()end
local dY,dZ=dB(dP,14+dF-142,9,142,28,{"Solid","Gradient"},nil,function(dY)
dX(dY==2)end)
local d_
local d0,d1={},{}
local d2
local function d3(d4,d5,d6)
local d7=dW()
d7[dS].color=d4
d2={d5,d6}
X()end
d_=cx(dP,14,dK,dF,dO,4,function(d4,d5,d6)
Y()
local d7=d_.AbsoluteSize
for d8,d9 in ipairs(d0)do
local ea,eb=(d9.Position.X.Scale-d5)*d7.X,(d9.Position.Y.Scale-d6)*d7.Y
if d8~=dS and ea*ea+eb*eb<(13*cY.Scale)^2 then
dS=d8
L()
return end end
ar"Press"
d3(d4,d5,d6)end,d3,function()
d2=nil
Z()end)
local d4=dK+af(dO*dJ+.5)+dL
local d5=a("Frame",{Name="Ramp",Position=b(14,d4+(dM-26)/2),Size=b(dF-dM-14,26),BackgroundColor3=i,BorderSizePixel=0,Active=true,ZIndex=4},dP)
al(d5,9)
local d6=a("UIGradient",{},d5)
c.Hairline(d5)
local d7=a("TextButton",{Name="Direction",Text="",AutoButtonColor=false,Position=b(14+dF-dM,d4),Size=b(dM,dM),BackgroundColor3=i,BorderSizePixel=0,ZIndex=4},dP)
al(d7,11)
local d8=a("UIGradient",{},d7)
c.Hairline(d7)
local d9=a("Frame",{Name="Arrow",BackgroundTransparency=1,AnchorPoint=ab(.5,.5),Position=ag(.5,.5),Size=b(18,18),ZIndex=5},d7)
local ea={}
for eb,ec in ipairs{{9,9,16,0},{13.6,6.2,8,45},{13.6,11.8,8,-45}}do
ea[eb]=a("Frame",{AnchorPoint=ab(.5,.5),Position=d(ec[1]/18,0,ec[2]/18,0),Size=b(ec[3],2),Rotation=ec[4],BorderSizePixel=0,ZIndex=6},d9)end
d7.MouseButton1Click:Connect(function()
Y()
local eb,ec=dW()
ec.angle=(af(ec.angle/45+.5)*45+45)%360
ar"Tick"
Z()end)
bZ(d5,function(eb)
local ec=dV()
if#ec<2 then
return false end
local ed,ee=1,math.huge
for ef,eg in ipairs(ec)do
if ah(eg.position-eb)<ee then
ed,ee=ef,ah(eg.position-eb)end end
Y()
dS=ed
L()
return ee*d5.AbsoluteSize.X<14 and ec[ed].position or nil end,function(eb)
local ec=dW()
local ed=ec[dS]
if ah(ed.position-eb)<.002 then
return end
ed.position=ae(eb,0,1)
table.sort(ec,function(ee,ef)
return ee.position<ef.position end)
dS=table.find(ec,ed)
X()end,Z)
local eb,ec,ed,ee,ef,eg
local eh=d4+dM+(dG and 1 or 4)
eb=f(a("TextBox",{Name="Hex",BackgroundTransparency=1,ClearTextOnFocus=false,Text="",TextSize=13,TextXAlignment=am.Left,Position=b(14,eh),Size=b(74,26),ZIndex=9},dP),{TextColor3="TextPrimary",FontFace=function()
return ax.Bold end})
eb.FocusLost:Connect(function()
if R or not eb.Parent or M~=1 then
return end
local ei=eb.Text:gsub("[#%s]","")
if#ei==3 then
ei=ei:gsub("%x","%0%0")end
if#ei==6 and not ei:find"%X"then
Y()
dW()[dS].color=Color3.fromHex(ei)
Z()end
L()end)
ec=di(dP,"Add",13,98,eh,34,x,function()
local ei=#dV()
if ei>=c.MAX_STOPS then
return end
Y()
local ej=dW()
if ei==1 then
table.remove(J)
return dX(true)end
local ek,el=.5,-1
for em=1,#ej-1 do
local en=ej[em+1].position-ej[em].position
if en>el then
ek,el=(ej[em+1].position+ej[em].position)/2,en end end
local em={color=c.Sample(ej,ek),position=ek}
aj(ej,em)
table.sort(ej,function(en,eo)
return en.position<eo.position end)
dS=table.find(ej,em)
Z()end,{Height=26})
ed=di(dP,"Flip",13,140,eh,34,x,function()
Y()
local ei=dW()
for ej,ek in ipairs(ei)do
ek.position=1-ek.position end
table.sort(ei,function(ej,ek)
return ej.position<ek.position end)
dS=#ei-dS+1
Z()end,{Height=26})
ee=di(dP,"Remove",13,180,eh,56,x,function()
Y()
table.remove(dW(),dS)
dS=1
Z()end,{Height=26})
ef=di(dP,"Reset",13,dF-138,eh,44,"TextMuted",function()
Y()
c.Current.paint[dT.Key],dR[dT.Key]=nil,nil
dS=1
Z()end,{Height=26,Align=am.Right})
eg=dh(dP,"",12,dF-84,eh,98,"TextMuted",{Align=am.Right,Height=26})
local ei=dk(dC,dP.Size.Y.Offset+8,dI)
local ej=a("ScrollingFrame",{Name="Parts",BackgroundTransparency=1,BorderSizePixel=0,Size=ag(1,1),CanvasSize=b(#c.Parts*62+12,0),ScrollBarThickness=0,ScrollingDirection=Enum.ScrollingDirection.X,ZIndex=4},ei)
local ek=f(a("UIStroke",{Thickness=2.5,ApplyStrokeMode=aQ.Border}),{Color="Accent"})
local el,em={},{}
local en,eo
local function ep(eq,er)
dT,F,dS=c.PartNamed[eq],eq,1
dx(er or dy(eq))
L()
local es=(dT.Index-1)*62
local et,eu=ej.CanvasPosition.X,dE-80
if es<et or es>et+eu then
ac(ej,h.Move,{CanvasPosition=ab(ad(0,es-eu/2),0)})end end
for eq,er in ipairs(c.Parts)do
local es=10+(eq-1)*62
local et=a("TextButton",{Name=er.Key,Text="",AutoButtonColor=false,BackgroundTransparency=1,Position=b(es,0),Size=d(0,62,1,0),ZIndex=5},ej)
local eu=f(a("Frame",{Name="Dab",AnchorPoint=ab(.5,0),Position=d(.5,0,0,dG and 7 or 10),Size=b(dH,dH),BorderSizePixel=0,ZIndex=6},et),{BackgroundColor3=function()
if er.Fill then
return i end
local eu=c.Painted[er.Key]
return eu and eu.Color or u(er.Key)[1].color end})
if er.Fill then
f(a("UIGradient",{},eu),{Color=function()
local ev=c.Painted[er.Key]
return ev and ev.Sequence or c.Sequence(u(er.Key))end,Rotation=function()
local ev=c.Painted[er.Key]
return ev and ev.Angle or 0 end})end
al(eu,dH*.3)
local ev=dh(et,er.Name,11,0,(dG and 9 or 13)+dH,62,function()
return dT==er and e.TextPrimary or e.TextMuted end,{Align=am.Center,Height=16})
et.MouseButton1Click:Connect(function()
ar"Press"
ep(er.Key)end)
el[er]={Dab=eu,Name=ev,Line=c.Hairline(eu)}end
L=function()
local eq,er=dV()
dS=ae(dS,1,#eq)
local es=#eq>1
local et=dT.Fill==true
dU(dQ,"Text",dT.Name)
dU(dY,"Visible",et)
if et and en~=es then
dZ(es and 2 or 1,en==nil)
en=es end
local eu=c.Sequence(eq)
d6.Color,d8.Color=eu,eu
local ev=er and er.angle or 90
if not er and(dT.Key=="Accent"or dT.Key=="Toggles"or dT.Key=="Sliders")then
ev=0 end
dU(d8,"Rotation",ev)
dU(d9,"Rotation",ev)
dU(d7,"Visible",es)
dU(d5,"Size",b(es and dF-dM-14 or dF,26))
local ew=c.Luminance(c.Sample(eq,.5))>.45 and j or i
for ex,ey in ipairs(ea)do
dU(ey,"BackgroundColor3",ew)end
for ex=#d0,#eq+1,-1 do
d0[ex]:Destroy()
d1[ex]:Destroy()
d0[ex],d1[ex],em[ex]=nil,nil,nil end
for ex,ey in ipairs(eq)do
if not d0[ex]then
d0[ex]=a("Frame",{Name="Knob",AnchorPoint=ab(.5,.5),BorderSizePixel=0,ZIndex=9},d_)
al(d0[ex],9)
a("UIStroke",{Thickness=3},d0[ex])
d1[ex]=a("Frame",{Name="Stop",AnchorPoint=ab(.5,.5),Size=b(18,18),BorderSizePixel=0,ZIndex=6},d5)
al(d1[ex],6)
em[ex]=a("UIStroke",{},d1[ex])end
local ez=ex==dS
local eA,eB=o(ey.color)
if ez and d2 then
eA,eB=d2[1],d2[2]end
local eC,eD=d0[ex],d1[ex]
dU(eC,"BackgroundColor3",ey.color)
dU(eD,"BackgroundColor3",ey.color)
dU(em[ex],"Color",c.RingColor(ey.color))
dU(eC:FindFirstChildOfClass"UIStroke","Color",c.RingColor(ey.color))
dU(eC,"Position",ag(eA,eB))
dU(eC,"Size",ez and b(30,30)or b(22,22))
dU(eC,"ZIndex",ez and 10 or 9)
dU(eD,"Position",d(ey.position,13*(1-2*ey.position),.5,0))
dU(eD,"ZIndex",ez and 7 or 6)
dU(em[ex],"Thickness",ez and 3 or 1.5)
dU(eD,"Visible",es)end
if not eb:IsFocused()then
eb.Text="#"..eq[dS].color:ToHex():upper()end
dU(ec,"Visible",et and#eq<c.MAX_STOPS)
dU(ed,"Visible",es)
dU(ee,"Visible",#eq>2)
dU(ef,"Visible",er~=nil)
dU(eg,"Text",v[af(ev+.5)]or"")
dU(eg,"Visible",es)
if eo~=dT then
eo=dT
ek.Parent=el[dT].Dab
for ex,ey in pairs(el)do
ey.Line.Enabled=dT~=ex
ey.Name.TextColor3=dT==ex and e.TextPrimary or e.TextMuted end end end
local function eq(er)
if s(z.MinimizeButton,er)then
return g:Toggle(false)end
if s(z.CustomizeButton,er)then
return z.Customizing.Close()end
for es,et in ipairs(D.Tabs)do
if et~=D.ActiveTab and s(et.Button,er)and s(z.Sidebar,er)then
et:Show()
as(h.Move.Time,function()
if not R and M==1 then
dx(dy(dT.Key))end end)
return end end
local es,et,eu
r(z.Main,function(ev,ew)
if ew=="Knobs"then
return end
local ex,ey,ez,eA=t(ev,z.Main)
if er.X<ex or er.Y<ey or er.X>ez or er.Y>eA then
return end
local eB=ev.AbsoluteSize
local eC=eB.X*eB.Y
if not es or eC<=eu then
es,et,eu=ev,ew,eC end end)
ar"Press"
ep(et or"Window",es or B)end
local er=dq.InputBegan:Connect(function(er)
if aP(er)then
eq(er.Position)end end)
aj(S,er)
dq.Visible=true
L()
task.defer(function()
if not R and M==1 then
dx(dy(dT.Key))end end)
return function()
er:Disconnect()
dq.Visible=false end end
local function dC(dD)
local dE=b5(dg)
dE.Scope.hidden,dE.Attach,dE.Schedule=false,function()end,function()end
local dF=bx(dg,dE)
dF.Frame=dD
return dF end
local function dD(dE,dF,dG)
local dH=a("Frame",{Name="Card",Position=b(aF,0),Size=d(1,-aF*2,0,0),AutomaticSize=az.Y,ZIndex=3},dE)
bI(dH,aa.CardRadius)
a("UIPadding",{PaddingTop=ap(0,12),PaddingBottom=ap(0,14),PaddingLeft=ap(0,14),PaddingRight=ap(0,14)},dH)
a7(dH,dG)
local dI=dC(dH)
local dJ=a("Frame",{Name="Title",BackgroundTransparency=1,Size=d(1,0,0,22),LayoutOrder=dI:NextOrder()},dH)
dl(dJ,dF,0,0)
return dI end
local function dE(dF,dG,dH,dI,dJ)
local dK=ae(af((dH-26-22-#dI*44-(dJ and 30 or 0))/(#dI+(dJ and 1 or 0))),10,16)
local dL=dD(dF,dG,dK)
local dM,dN={},false
for dO,dP in ipairs(dI)do
local dQ,dR=dP[1],c.Settings[dP[1]]
local dS=c.Setting(dQ)or g.CornerRadius
dM[dQ]=dL:AddSlider(nil,{Text=dP[2],Min=dR[1],Max=dR[2],Default=dS,Suffix=dP[3],Callback=function(dT)
if dN or c.Current.set[dQ]==dT then
return end
Y(dQ)
c.Current.set[dQ]=dT
if dP[4]then
if dQ=="WindowCorner"then
D:SetCornerRadius(dT)end
an.Apply()end
Z()end})end
local dO=dJ and dJ(dL)
dL.Host:Build()
L=function(dP)
if not dP then
return end
dN=true
for dQ,dR in pairs(dM)do
dR:SetValue(c.Setting(dQ)or g.CornerRadius)end
dN=false
if dO then
dO()end end end
local function dF(dG,dH,dI)
local dJ=false
local dK=dG:AddToggle(nil,{Text=dH,Default=not c.Current[dI],Callback=function(dK)
if dJ then
return end
Y()
c.Current[dI]=not dK or nil
Z()end})
return function()
dJ=true
dK:SetValue(not c.Current[dI])
dJ=false end end
dz[2]=function(dG,dH)
dE(dG,"Glass",dH,{{"Clear","See-through","%"},{"Cards","Card strength","%"},{"Edge","Edge light","%"},{"Shine","Shine","%"},{"Shadow","Shadow","%"},{"Popups","See-through popups","%"}})end
dz[3]=function(dG,dH)
dE(dG,"Shape",dH,{{"WindowCorner","Window corners"," px",true},{"CardCorner","Card corners"," px",true},{"ButtonCorner","Button corners"," px",true},{"SwitchCorner","Switch corners"," px",true},{"SliderHeight","Slider height"," px",true},{"Border","Border width"," px",true}},function(dI)
return dF(dI,"Moving pixels","still")end)end
local dG={"Titles","Text","Small"}
dz[4]=function(dH,dI)
local dJ=dp.width-aF*2
local dK=dJ-28
local dL=true
local dM,dN=4,6
local dO=af((dK-(dM-1)*dN)/dM)
local dP=42
local dQ=math.ceil(#bL/dM)
local dR=dk(dH,0,40+dQ*(dP+dN)+6)
dl(dR,"Font")
local dS,dT={},{}
for dU,dV in ipairs(bL)do
local dW=f(a("TextButton",{Name="Face",Text="",AutoButtonColor=false,BackgroundTransparency=.92,BorderSizePixel=0,Position=b(14+(dU-1)%dM*(dO+dN),40+(dU-1)//dM*(dP+dN)),Size=b(dO,dP),ZIndex=4},dR),{BackgroundColor3="LensTint"})
an.Corner(dW,9,"ButtonCorner",9)
dS[dV.Name]=f(a("UIStroke",{ApplyStrokeMode=aQ.Border},dW),{Color=function()
return g.FontFamily==dV.Name and e.Accent or e.Rim end})
dT[dU]=dh(dW,"Aa",18,0,3,dO,"TextPrimary",{Align=am.Center,Height=22})
f(dT[dU],{FontFace=function()
return bM(dV,ai(900,c.Setting"Weight"+200))end})
local dX=dh(dW,dV.Name,dV.Label or 10,0,25,dO,"TextMuted",{Align=am.Center,Height=13})
f(dX,{FontFace=function()
return bM(dV,500)end})
dW.MouseEnter:Connect(function()
ac(dW,h.Hover,{BackgroundTransparency=.84})end)
dW.MouseLeave:Connect(function()
ac(dW,h.Leave,{BackgroundTransparency=.92})end)
dW.MouseButton1Click:Connect(function()
ar"Press"
Y()
c.Current.font=dV.Name
Z()
L(true)end)end
local dU=dk(dH,dR.Size.Y.Offset+8,82)
dh(dU,"Boldness",13,14,12,74,"TextSecondary",{Height=28})
local dV,dW,dX
local function dY()
return c.Fonts[g.FontFamily]end
local function dZ()
local d_=dY()
if dX~=d_.Weights then
dX=d_.Weights
if dV then
dV:Destroy()end
local d0={}
for d1,d2 in ipairs(d_.Weights)do
d0[d1]=#d_.Weights<=4 and cn[d2]or"Aa"end
dV,dW=dB(dU,90,11,dK-76,30,d0,function(d1)
return bM(d_,d_.Weights[d1])end,function(d1)
Y()
c.Current.set.Weight=d_.Weights[d1]
Z()
L(true)end)end
local d0,d1=c.Setting"Weight",1
for d2,d3 in ipairs(d_.Weights)do
if ah(d3-d0)<ah(d_.Weights[d1]-d0)then
d1=d2 end end
dW(d1)end
local function d_()
local d0=dY()
if d0.Learned then
return end
task.spawn(function()
if df(d0)and dL and not R and dY()==d0 then
dZ()end end)end
dh(dU,"Size",13,14,44,74,"TextSecondary",{Height=28})
local d0,d1=false,c.Settings.TextSize
local d2=dC(a("Frame",{Name="Size",BackgroundTransparency=1,Position=b(28,45),Size=b(dK-14,28),ZIndex=4},dU))
local d3=d2:AddSlider(nil,{Text="",Min=d1[1],Max=d1[2],Default=c.Setting"TextSize",Suffix="%",Compact=true,Callback=function(d3)
if d0 or c.Setting"TextSize"==d3 then
return end
Y"TextSize"
c.Current.set.TextSize=d3
an.Apply()
Z()end})
d2.Host:Build()
local d4=dK/bo
local d5=dR.Size.Y.Offset+82+16
local d6=ae(af((dI-d5-46-38)/d4),3,8)
local d7=dk(dH,d5,af(46+d6*d4+.5)+38)
dl(d7,"Text color")
local d8=1
local d9={"All","Titles","Text","Small"}
local ea,eb=dB(d7,14+dK-206,9,206,28,d9,nil,function(ea)
d8=ea
L(true)end)
local ec,ed,ee
local function ef(eg,eh,ei)
ee={eh,ei}
for ej,ek in ipairs(dG)do
if d8==1 or d8==ej+1 then
c.Current.paint[ek]={stops={{color=eg,position=0}},angle=90}end end
X()end
ec=cx(d7,14,46,dK,d6,4,function(eg,eh,ei)
dH.ScrollingEnabled=false
Y()
ar"Press"
ef(eg,eh,ei)end,ef,function()
dH.ScrollingEnabled=true
ee=nil
Z()end)
ed=a("Frame",{Name="Knob",AnchorPoint=ab(.5,.5),Size=b(24,24),BorderSizePixel=0,ZIndex=9},ec)
al(ed,8)
local eg=a("UIStroke",{Thickness=3},ed)
local eh=46+af(d6*d4+.5)+4
local ei=di(d7,"Reset",13,14+dK-44,eh,44,"TextMuted",function()
Y()
for ei,ej in ipairs(dG)do
if d8==1 or d8==ei+1 then
c.Current.paint[ej]=nil end end
Z()end,{Height=30,Align=am.Right})
local ej=dC(a("Frame",{Name="Readable",BackgroundTransparency=1,Position=b(14,eh),Size=b(206,30),ZIndex=9},d7))
local ek=dF(ej,"Keep text readable","raw")
ej.Host:Build()
L=function(el)
if el then
dZ()
d_()
for em,en in pairs(dS)do
local eo=g.FontFamily==em
en.Thickness,en.Transparency=eo and 2 or 1,eo and 0 or.75
en.Color=eo and e.Accent or e.Rim end
eb(d8)
d0=true
d3:SetValue(c.Setting"TextSize")
d0=false
ek()end
local em=dG[d8==1 and 2 or d8-1]
local en=c.Current.paint[em]
local eo=en and en.stops[1].color or u(em)[1].color
local ep,eq=o(eo)
if ee then
ep,eq=ee[1],ee[2]end
ed.Position,ed.BackgroundColor3=ag(ep,eq),eo
eg.Color=c.RingColor(eo)
local er=false
for es,et in ipairs(dG)do
if(d8==1 or d8==es+1)and c.Current.paint[et]then
er=true end end
ei.Visible=er end
L(true)
return function()
dL=false end end
dz[5]=function(dH)
local dI=dp.width-aF*2
local dJ=af((dI-12)/2)
local dK=af(dJ*.52)
local dL={}
local function dM(dN,dO,dP)
local dQ,dR=c.Resolve(dN.look)
local dS=dO==0
local dT=dR.Accent and dR.Accent.Sequence or aL(dQ.AccentDeep,dQ.Accent)
local dU=b(aF+dO%2*(dJ+12),dP+dO//2*(dK+34))
local dV=a("TextButton",{Name="Look",Text="",AutoButtonColor=false,BackgroundColor3=i,BorderSizePixel=0,Position=dU,Size=b(dJ,dK),ZIndex=4},dH)
an.Corner(dV,12,"CardCorner",12)
local dW=a("UIGradient",{Rotation=dR.Window and dR.Window.Angle or 115,Color=dR.Window and dR.Window.Sequence or aL{aJ(0,dQ.PaneTop),aJ(.5,dQ.PaneMid),aJ(1,dQ.PaneBottom)}},dV)
if dS then
f(dW,{Color=b9,Rotation=a1("Window",115).Rotation})
f(a("UIStroke",{Thickness=2,ApplyStrokeMode=aQ.Border},dV),{Color="Accent"})else
a("UIStroke",{Color=dQ.Rim,Transparency=.6,ApplyStrokeMode=aQ.Border},dV)end
local function dX(dY,dZ,d_,d0,d1,d2,d3)
local d4=a("Frame",{Position=ag(dY,dZ),Size=ag(d_,d0),BackgroundColor3=dQ[d1]or i,BackgroundTransparency=d2,BorderSizePixel=0,ZIndex=5},dV)
if dS and dQ[d1]then
f(d4,{BackgroundColor3=d1})end
if d3 then
al(d4,d3)end
return d4 end
for dY=0,2 do
dX(.06,.14+dY*.17,.17,.08,dY==0 and"LensTint"or"Glyph",dY==0 and.4 or.7,3)end
local dY=dX(.29,.1,.65,.8,"Deep",.5,8)
if dS then
f(dY,{BackgroundColor3=function()
return c.Painted.Cards and c.Painted.Cards.Color or e.Deep end})elseif dR.Cards then
dY.BackgroundColor3=dR.Cards.Color end
for dZ,d_ in ipairs{{.34,.4},{.8,.1}}do
local d0=a("UIGradient",{Color=dT},dX(d_[1],.24,d_[2],.13,nil,0,4))
if dS then
f(d0,{Color=bb})end end
for dZ=0,1 do
dX(.34,.5+dZ*.16,.34-dZ*.1,.06,"TextPrimary",.35,2)end
local dZ=dh(dH,dN.name,13,dU.X.Offset+2,dU.Y.Offset+dK+6,dJ-62,"TextPrimary",{Bold=true})
aj(dL,dV)
aj(dL,dZ)
if dS then
aj(dL,dh(dH,"In use",12,dU.X.Offset+dJ-62,dU.Y.Offset+dK+6,60,x,{Align=am.Right}))else
dV.MouseButton1Click:Connect(function()
Y()
ar"Open"
local d_=c.Copy(dN.look)
d_.name,d_.mine=dN.name,true
_(d_)end)
aj(dL,di(dH,"Delete",12,dU.X.Offset+dJ-62,dU.Y.Offset+dK+2,60,"TextMuted",function()
local d_,d0=c.Find(dN.name)
if d0 then
table.remove(c.Saved,d0)end
c.Relist()
c.Save()
L(true)end,{Medium=true,Align=am.Right,Height=26}))end end
local dN=dk(dH,0,136)
local dO=dI-28
local function dP(dQ,dR,dS,dT,dU)
local dV=f(a("TextBox",{Name=dR,BackgroundTransparency=1,ClearTextOnFocus=false,Text="",PlaceholderText=dS,TextSize=13,TextXAlignment=am.Left,ClipsDescendants=true,Position=b(14,dQ),Size=b(dO-112,36),ZIndex=8},dN),{TextColor3="TextPrimary",PlaceholderColor3="TextMuted",FontFace=function()
return ax.Medium end})
local dW
dW=di(dN,dT,13,14+dO-108,dQ,108,x,function()
dU(dV,dW)end,{Align=am.Right,Height=36})
f(a("Frame",{Position=b(14,dQ+37),Size=d(1,-28,0,1),BackgroundTransparency=.85,BorderSizePixel=0,Visible=dQ<80,ZIndex=5},dN),{BackgroundColor3="Rim"})
return dV,dW end
local dQ,dR={},{}
local function dS(dT,dU)
dQ[dT]=dQ[dT]or dT.Text
local dV={}
dR[dT],dT.Text=dV,dU
as(1.6,function()
if dR[dT]==dV and dT.Parent then
dT.Text=dQ[dT]end end)end
dP(10,"NewName","Name this look","Save",function(dT,dU)
local dV=c.Current.paint.Window
local dW=c.CleanName(dT.Text)
if dW==""then
dW=c.FreeName(dV and c.Describe(dV.stops)or"Look")elseif dW==c.DEFAULT_NAME or rawget(aO,dW)then
dW=c.FreeName(dW)end
local dX=c.Find(dW)
if dX then
dX.look=c.Copy(c.Current)elseif#c.Saved>=24 then
return dS(dU,"Full, delete one")else
aj(c.Saved,1,{name=dW,look=c.Copy(c.Current)})end
dT.Text=""
c.Relist()
c.Save()
L(true)
dS(dU,"Saved")end)
dP(50,"MyCode","Share this look with a code","Copy my code",function(dT,dU)
local dV=c.Encode(c.Current)
local dW=typeof(setclipboard)=="function"and setclipboard or typeof(toclipboard)=="function"and toclipboard
if dW and pcall(dW,dV)then
dS(dU,"Copied")else
dT.Text=dV end end)
dP(90,"Paste","Paste a friend's code here","Use it",function(dT,dU)
local dV=c.Decode(dT.Text)
if not dV then
return dS(dU,"Not a code")end
Y()
dT.Text=""
dV.mine=true
_(dV)
dS(dU,"Done")end)
L=function(dT)
if not dT then
return end
for dU,dV in ipairs(dL)do
dV:Destroy()end
table.clear(dL)
dM({name="Now",look=c.Current},0,146)
for dU,dV in ipairs(c.Saved)do
dM(dV,dU,146)end
dH.CanvasSize=b(0,146+math.ceil((#c.Saved+1)/2)*(dK+34)+6)end
L(true)end
local dH,dI,dJ=nil,{},nil
local function dK(dL,dM,dN)
local dO=dL:FindFirstChild("Arrow",true)
for dP,dQ in ipairs(dO and dO:GetChildren()or{})do
if dN then
ac(dQ,dN,{BackgroundTransparency=dM})else
dQ.BackgroundTransparency=dM end end end
local function dL(dM,dN,dO)
local dP=dM[dN]
f(dM,{[dN]=dO})
local dQ=dM[dN]
if dP==dQ then
return end
dM[dN]=dP
ac(dM,h.Hover,{[dN]=dQ})end
function U(dM,dN,dO)
if typeof(dM)=="string"then
for dP,dQ in ipairs(w)do
if dQ.Name==dM then
dM=dP end end end
if not w[dM]then
dM=1 end
if dN and c.PartNamed[dN]then
F=dN end
if dM==1 then
z:ClosePopup()end
if dJ then
dJ()end
dJ,L=nil,nil
local dP=M and dM<M and-1 or 1
local dQ=0
if K then
local dR=K
if dO then
dR:Destroy()else
dR.Interactable,dR.ScrollingEnabled=false,false
dQ=dR.Position.X.Scale
dK(dR,1,h.Press)
ac(dR,h.Move,{Position=d(-dP,0,0,dR.Position.Y.Offset)})
as(h.Move.Time,function()
dR:Destroy()end)end end
M,E=dM,dM
dx(nil)
local dR=dp.header+dp.tabs+8
local dS=dp.height-dR-58
K=a("ScrollingFrame",{Name="Page",BackgroundTransparency=1,BorderSizePixel=0,Position=b(0,dR),Size=d(1,0,0,dS),CanvasSize=d(),AutomaticCanvasSize=dM~=5 and az.Y or az.None,ScrollingDirection=Enum.ScrollingDirection.Y,ScrollingEnabled=dM~=1,ScrollBarThickness=dM~=1 and 3 or 0,ScrollBarImageTransparency=.5,ZIndex=5},cZ)
f(K,{ScrollBarImageColor3="Glyph"})
dJ=dz[dM](K,dS)
if not dO then
K.Position=d(dQ+dP,0,0,dR)
local dT=K
dK(dT,1)
as(h.Move.Time*.7,function()
if dT.Parent then
dK(dT,0,h.Hover)end end)
ac(K,h.Move,{Position=b(0,dR)})end
for dT,dU in ipairs(dI)do
local dV=dT==dM
if dU.Icon then
dL(dU.Icon,dU.Icon:IsA"TextLabel"and"TextColor3"or"ImageColor3",dV and"Accent"or"Glyph")end
if dU.Label then
dL(dU.Label,"TextColor3",dV and"TextPrimary"or"TextMuted")end end
dH:SetTarget(aF+(dM-1)*dH.length)
if dO then
dH:Snap()end end
local function dM()
dm:ClearAllChildren()
dn:ClearAllChildren()
table.clear(dI)
local dN=dp.kind=="side"
local function dO(dP,dQ)
local dR=dj(dm,"Close",dP-15,dQ-15,30,30,function()
z.Customizing.Close()end)
for dS,dT in ipairs{45,-45}do
local dU=f(a("Frame",{AnchorPoint=ab(.5,.5),Position=ag(.5,.5),Size=b(13,2),Rotation=dT,BorderSizePixel=0,ZIndex=9},dR),{BackgroundColor3="TextPrimary"})
al(dU,1)end end
if dp.header>0 then
dh(dm,"Customize",20,aF+4,12,240,"TextPrimary",{Bold=true,Height=24})
dh(dm,"Tap any part of your menu to paint it",12,aF+4,36,320,"TextMuted",{Height=16})
dO(dp.width-aF-15,29)elseif dN then
dO(dp.width-aF-15,27)end
local dP=dp.width-aF*2-(dN and 40 or 0)
local dQ=dP/#w
local dR,dS=dp.header+(dp.header>0 and 0 or 8),dp.tabs-(dp.header>0 and 0 or 8)
local dT=a("Frame",{Name="Lens",BackgroundTransparency=1,Position=b(aF,dR),Size=b(dQ,dS),ZIndex=5},dm)
local dU=bm(dT,aa.TabRadius,5,true,true)
dH=bv(dT,dU,{Axis="X",Width=dQ,MaxStretch=26,StretchPerSpeed=.04,Squash=3,PressX=4,PressY=2})
for dV,dW in ipairs(w)do
local dX=a("TextButton",{Name=dW.Name,Text="",AutoButtonColor=false,BackgroundTransparency=1,Position=b(aF+(dV-1)*dQ,dR),Size=b(dQ,dS),ZIndex=8},dm)
local dY={Icon=dW.Icon and y(dX,dW.Icon,19,9,"Glyph")}
if not dW.Icon then
dY.Icon=dh(dX,"Aa",16,0,0,40,"Glyph",{Align=am.Center,Bold=true,Height=20,Z=9})
dY.Icon.AnchorPoint=ab(.5,.5)end
if dY.Icon then
dY.Icon.Position=d(.5,0,dN and.5 or 0,dN and 0 or 17)end
if not(dN and dY.Icon)then
dY.Label=dh(dX,dW.Name,12,0,0,dQ,"TextMuted",{Align=am.Center,Bold=true,Z=9})
dY.Label.Position=dY.Icon and b(0,dS-21)or d(0,0,.5,-9)end
dI[dV]=dY
dX.MouseButton1Down:Connect(function()
dH:SetPressed(true)end)
dX.MouseButton1Up:Connect(function()
dH:SetPressed(false)end)
dX.MouseLeave:Connect(function()
dH:SetPressed(false)end)
dX.MouseButton1Click:Connect(function()
if M==dV then
return end
ar"Tab"
U(dV)end)end
local function dV(dW,dX,dY,dZ)
dh(dj(dn,dW,aF+dX,6,dY,38,dZ),dW,13,0,0,dY,"TextPrimary",{Bold=true,Align=am.Center,Height=38,Z=9})end
dV("Undo",0,62,function()
local dW=table.remove(J)
if dW then
_(dW)end end)
dV("Surprise me",70,110,function()
Y()
local dW=c.Copy(c.Current)
dW.name,dW.mine=nil,true
local dX,dY=math.random(),(math.random()<.5 and-1 or 1)*(.06+math.random()*.14)
local dZ=math.random()<.2
local d_,d0=dZ and.12+math.random()*.2 or.55+math.random()*.4,dZ and.97 or.4+math.random()*.6
local d1=(dX+.42+math.random()*.2)%1
dW.paint={Window={angle=45*math.random(0,7),stops={{color=Color3.fromHSV(dX,d_,d0),position=0},{color=Color3.fromHSV((dX+dY)%1,d_,d0*.92),position=1}}},Accent={angle=0,stops={{color=Color3.fromHSV(d1,dZ and.85 or.62,dZ and.8 or 1),position=0},{color=Color3.fromHSV((d1+.07)%1,dZ and.75 or.5,dZ and.92 or 1),position=1}}}}
_(dW)end)
local dW=ai(124,dp.width-aF*2-188)
local dX=f(a("TextButton",{Name="Done",Text="Done",TextSize=14,AutoButtonColor=false,BorderSizePixel=0,BackgroundColor3=i,AnchorPoint=ab(1,0),Position=d(1,-aF,0,6),Size=b(dW,38),ZIndex=8},dn),{FontFace=function()
return ax.Bold end})
dX.Text=""
an.Corner(dX,10,"ButtonCorner",9)
c.Hairline(dX)
f(a("UIGradient",{},dX),{Color=bb})
dh(dX,"Done",13,0,0,dW,aK,{Bold=true,Align=am.Center,Height=38,Z=9})
dX.MouseButton1Click:Connect(function()
ar"Close"
z.Customizing.Close()end)end
function T(dN)
local dO,dP=a3(),cL()
local dQ,dR=B.Size.X.Offset,B.Size.Y.Offset
local dS=ae(dR,560,640)
local dT=ai(1,dO.X*.96/(dQ+cw+b7),dO.Y*aa.ViewportFill/ad(dR,dS))*g.DPIScale
local dU=aM.TouchEnabled and not aM.KeyboardEnabled
local dV,dW,dX
if dT>=(dU and.78 or.6)then
local dY=(dO.X-(dQ+cw+b7)*dT)/2
dV={kind="wide",width=b7,height=dS,header=60,tabs=50,scale=dT,at=ab(dY+(dQ+cw+b7/2)*dT,dO.Y/2)}
dW,dX=ab(dY+dQ*dT/2,dO.Y/2),dT elseif dO.X>dO.Y then
local dY,dZ=ae(af(dO.X*.45),300,400),ai(dO.Y-24,560)
local d_,d0=dO.X-dY-36,dO.Y-dP-12
dV={kind="side",width=dY,height=dZ,header=0,tabs=46,scale=1,at=ab(dO.X-12-dY/2,dO.Y/2)}
dX=ai(d_/dQ,d0/dR)
dW=ab(12+d_/2,dP+d0/2)else
local dY,dZ=ai(dO.X-16,460),ae(af(dO.Y*.56),380,520)
local d_=dO.Y-dP-dZ-24
dV={kind="tall",width=dY,height=dZ,header=0,tabs=58,scale=1,at=ab(dO.X/2,dO.Y-8-dZ/2)}
dX=ai((dO.X-20)/dQ,d_/dR)
dW=ab(dO.X/2,dP+4+d_/2)end
local dY=not dp or dp.kind~=dV.kind or dp.width~=dV.width or dp.height~=dV.height
dp=dV
cy.Size=b(dV.width,dV.height)
local dZ={Position=b(dW.X,dW.Y)}
if dN then
B.Position,C.Scale=dZ.Position,dX
cy.Position,cY.Scale=b(dV.at.X,dV.at.Y),dV.scale else
ac(B,h.Move,dZ)
ac(C,h.Move,{Scale=dX})
local d_=dV.kind=="tall"and ab(0,60)or ab(60,0)
cy.Position,cY.Scale=b(dV.at.X+d_.X,dV.at.Y+d_.Y),dV.scale*.94
ac(cy,h.Move,{Position=b(dV.at.X,dV.at.Y)})
ac(cY,h.Move,{Scale=dV.scale})end
if dY then
dM()
U(M or E,nil,true)end end
z.Customizing={Place=function(dN)
T(dN)
if Q then
task.defer(function()
if not R then
dx(Q)end end)end end,Show=U,Refresh=function()
if L then
L(true)end end,Corner=function(dN)
c_.Corner.CornerRadius,c1.CornerRadius=ap(0,dN),ap(0,dN)
c_.Specular.Size=d(1,-dN*4,0,1)
c_.Edge.SliceScale=ad(dN,1)/aa.SliceBaseRadius end,Close=function(dN)
if R then
return end
R=true
z.Customizing,L=nil,nil
if N then
N:Disconnect()
N=nil
V()end
if dJ then
dJ()end
for dO,dP in ipairs(S)do
dP:Disconnect()end
if O then
O=nil
c.Save()end
dq:Destroy()
dr:Destroy()
local dO=z:FitScale()
local dP=z.Phone and z.RestAt or z.KeepInReach(I,dO)
if dN then
z.CustomizeHome=nil
ac(B,h.Now,{Position=dP})
ac(C,h.Now,{Scale=dO})
B.Position,C.Scale=dP,dO
cy:Destroy()
return end
as(h.Move.Time,function()
if not z.Customizing then
z.CustomizeHome=nil end end)
z.GoingHome=ac(B,h.Move,{Position=dP})
ac(C,h.Move,{Scale=dO})
ac(cY,h.Exit,{Scale=cY.Scale*.9})
ac(cy,h.Exit,{Position=cy.Position+(dp.kind=="tall"and b(0,dp.height+40)or b(dp.width+60,0))})
as(h.Exit.Time,function()
cy:Destroy()end)end}
M=w[G]and G or nil
if typeof(G)=="string"then
for dN,dO in ipairs(w)do
if dO.Name==G then
M=dN end end end
if H and c.PartNamed[H]then
F=H end
ar"Open"
T(false)
dr.Visible=false
as(h.Move.Time,function()
if not R and M==1 then
dx(dy(F))end end)end end end
local function dg(i,j)
local k=bw("palette","")
if k then
return f(a("ImageLabel",{Name="Glyph",AnchorPoint=ab(.5,.5),Position=ag(.5,.5),Size=b(17,17),BackgroundTransparency=1,Image=a5(),ImageRectOffset=k,ImageRectSize=ab(aD,aD),ZIndex=j},i),{ImageColor3="TextPrimary"})end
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
function aB:AddPalette(i,j)
j=j or{}
local k,l,m,n=self.W,self:NextOrder(),true,nil
local o=self:Control{Type="Palette",Text=j.Text or"Accent Gradient"}
self:Mount(function()
n=a("Frame",{Name="Palette",BackgroundTransparency=1,Size=d(1,0,0,46),LayoutOrder=l,Visible=m})
f(ao(n,{Name="Label",Text=o.Text,FontFace=at,TextSize=13,Size=d(1,0,0,18)}),{TextColor3="TextSecondary"})
local p=a("TextButton",{Name="Ramp",Text="",AutoButtonColor=false,AnchorPoint=ab(0,1),Position=d(0,0,1,0),Size=d(1,0,0,20),BackgroundColor3=aq(1,1,1),BorderSizePixel=0,ZIndex=2},n)
an.Bind(a("UICorner",{},p),b6)
f(a("UIGradient",{},p),{Color=bb})
local q=f(an.Border(p,.6),{Color="Rim"})
p.MouseEnter:Connect(function()
ac(q,h.Hover,{Transparency=.25})
ar"Hover"end)
p.MouseLeave:Connect(function()
ac(q,h.Leave,{Transparency=.6})end)
p.MouseButton1Click:Connect(function()
o:Open()end)
cr(k,p,function()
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
local cY,cZ,c_,cy
local dh={Title="",Footer="",Icon=nil,Position=b(6,6),Size=b(760,600),AutoShow=true,Center=true,AlwaysOnTop=false,CornerRadius=14,NotifySide="Right",ShowCustomCursor=true,ToggleKeybind=Enum.KeyCode.RightControl,Brand="Fishy Studios",Theme=nil,ThemeSelect=nil,Blur=false,Bubble=true,Satellites=false,BubbleText=nil}
local function c0(i,j)
dd()
cp()
local k=c.Load()
c.Relist()
if j and rawget(aO,j)and not(k and k.mine)then
k={base=j,paint={},set={},name=j}
i.Theme=j end
if k then
c.Current=k
local l,m=c.Resolve(k)
c.Painted=m
for n,o in pairs(l)do
e[n]=o end end
b3()
ce()
if i.ActiveLoading then
br()end end
local function c1(i,j,k,l)
local m=a("ScreenGui",{Name="FishyUI",ResetOnSpawn=false,IgnoreGuiInset=true,ClipToDeviceSafeArea=false,ZIndexBehavior=Enum.ZIndexBehavior.Sibling,DisplayOrder=l and 1000 or 100})
local n=a("Frame",{Name=j,BackgroundTransparency=1,AnchorPoint=ab(.5,.5),Visible=false,ZIndex=1},m)
local o=a("UIScale",{Scale=1},n)
bs(n,22,"ShadowTransparency",0)
local p=a("Frame",{Name="Main",Size=ag(1,1),ClipsDescendants=true,ZIndex=1},n)
local q=cg(p,k,50,true)
local r=a("Frame",{Name="Sheen",Size=d(1,0,.55,0),BackgroundColor3=aq(1,1,1),BorderSizePixel=0,ZIndex=2},p)
local s=al(r,k)
f(a("UIGradient",{Rotation=90},r),{Transparency=cB})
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
local z=y+a3()/o.Scale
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
y=a("Frame",{Name="Tooltip",Size=b(0,0),AutomaticSize=az.XY,Visible=false,ZIndex=50},t)
local D=bt(y,8,20)
D.Edge.Position,D.Edge.Size=b(-9,-6),d(1,18,1,12)
D.Specular.Position=d(.5,0,0,-5)
a("UIPadding",{PaddingTop=ap(0,6),PaddingBottom=ap(0,6),PaddingLeft=ap(0,9),PaddingRight=ap(0,9)},y)
z=f(ao(y,{FontFace=at,TextSize=12,TextWrapped=true,TextTruncate=aG.None,AutomaticSize=az.Y,ZIndex=51}),{TextColor3="TextSecondary"})
A=a("UIScale",{Scale=1},y)
B=cE{{y,"BackgroundTransparency","PopupClear"},{D.Border,"Transparency","BorderTransparency"},{D.Specular,"BackgroundTransparency"},{D.Edge,"ImageTransparency","EdgeTransparency"},{z,"TextTransparency"}}end
local D,E,F=nil,0,0
function i:ShowTooltip(G,H)
D=G
E+=1
local I=E
as(os.clock()-F<.3 and.05 or.35,function()
if I~=E or D~=G or not G.Parent or next(bY)then
return end
if v and not G:IsDescendantOf(v.Frame)then
return end
if not y then
C()end
z.Text=H
z.Size=b(ai(240,aI(H,12,aw.GothamMedium)*1.05+2),0)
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
i=a2(dh,i)
self.CornerRadius=i.CornerRadius
self.NotifySide=i.NotifySide
self.ShowCustomCursor=i.ShowCustomCursor
self.ToggleKeybind=i.ToggleKeybind
c0(self,i.Theme)
i.OwnCornerRadius=i.CornerRadius
i.CornerRadius=c.Current.set.WindowCorner or i.CornerRadius
self.CornerRadius=i.CornerRadius
local j={AlwaysOnTop=i.AlwaysOnTop,Tabs={},ActiveTab=nil,OnTabOrderChanged=nil,OnThemeChanged=nil}
local k={Info=i,Window=j,Found={}}
self.Window=j
local l=cf()
local m=g.IsMobile and ai(l.X,l.Y)<600
k.Phone,k.Shape=m,m and(l.X>l.Y and"side"or"up")or"desk"
if m then
aa.SidebarWidth,aa.HeaderButton,aa.PageHeaderHeight,aa.FooterHeight,aa.PagePadding=172,36,48,0,10
aa.HeaderReserve=8+aa.HeaderButtons*aa.HeaderButton+8 end
local n=cf()
local o=ab(i.Size.X.Scale*n.X+i.Size.X.Offset,i.Size.Y.Scale*n.Y+i.Size.Y.Offset)
o=ab(ad(o.X,aa.MinWindow.X),ad(o.Y,aa.MinWindow.Y))
local p,q,r,s,t,u=c1(k,"Window",i.CornerRadius,i.AlwaysOnTop)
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
local A=f(a("Frame",{Name="SidePlate",Position=b(8,8),Size=d(0,aa.SidebarWidth-12,1,-16),BorderSizePixel=0,ZIndex=1},s),{BackgroundColor3=cN"Sidebar",BackgroundTransparency=function()
return c.Painted.Sidebar and.2 or 1-e.CardFill*.84 end})
an.Corner(A,10,"CardCorner",12)
f(a("UIGradient",{},A),a1("Sidebar",90))
local B=a("Frame",{Name="Content",BackgroundTransparency=1,Position=b(aa.SidebarWidth,0),Size=d(1,-aa.SidebarWidth,1,-aa.FooterHeight),ClipsDescendants=true,ZIndex=5},s)
local C=a("Frame",{Name="DragLayer",BackgroundTransparency=1,Size=ag(1,1),ZIndex=100},q)
k.Sidebar,k.Content,k.DragLayer=z,B,C
local D=f(ao(s,{Name="Footer",Text=i.Footer,FontFace=at,TextSize=11,AnchorPoint=ab(0,1),Visible=not m,ZIndex=15}),{TextColor3="TextMuted"})
local function E()
if m then
return end
local F=aa.SidebarWidth-aa.SidebarInset*2-12
local G=aI(D.Text,11,aw.GothamMedium)<=F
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
if not aP(J)or k.Customizing then
return end
H=true
I(true)
local K,L,M,N=J.Position,q.Position,q.Size.X.Offset,q.Size.Y.Offset
aT(J,function(O)
local P=r.Scale
local Q=a3()
local R=O-K
local S=ae(M+R.X/P,aa.MinWindow.X,ad(aa.MinWindow.X,Q.X*aa.ViewportFill/P))
local T=ae(N+R.Y/P,aa.MinWindow.Y,ad(aa.MinWindow.Y,Q.Y*aa.ViewportFill/P))
q.Size=b(S,T)
q.Position=k.KeepInReach(d(L.X.Scale,L.X.Offset+(S-M)*P/2,L.Y.Scale,L.Y.Offset+(T-N)*P/2),P)end,function()
H=false
I(false)end)end)
local function J(K)
local L,M=a3(),q.Size
return(aa.HeaderReserve+aa.Grip-M.X.Offset)*K,L.X-(aa.SidebarInset+8+aa.Grip)*K,m and 6 or ae(L.Y-M.Y.Offset*K,0,cL()),L.Y-(v.Position.Y.Offset+30)*K end
local function K(L,M)
local N=a3()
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
if not aP(R)or k.Customizing then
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
aT(R,function(di)
local dj=di-S
_=_ or dj.Magnitude>2
local dk=ae(dj.Y,Y,Z)
dk+=math.sign(dj.Y-dk)*N(ah(dj.Y-dk),24)
q.Position=T+b(dj.X,dk)end,function(di)
if _ then
P(T,di)end end)end)end
v.Active=true
k:BindDrag(v)
local Q,R=1,nil
function k.PullSheet(S)
L.seen=nil
local T=k.RestAt or q.Position
local U,V=S.Position.Y-q.Position.Y.Offset+T.Y.Offset,0
aT(S,function(W)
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
local S=a3()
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
local W=bz.TopbarInset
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
local T=cl(s,"Minimize",m and-8 or-14)
local U=f(a("Frame",{Name="Bar",AnchorPoint=ab(.5,.5),Position=ag(.5,.5),Size=b(11,2),BorderSizePixel=0,ZIndex=21},T),{BackgroundColor3="TextPrimary"})
al(U,1)
T.MouseEnter:Connect(function()
ac(U,h.Hover,{Size=b(13,2)})end)
T.MouseLeave:Connect(function()
ac(U,h.Leave,{Size=b(11,2)})end)
T.MouseButton1Click:Connect(function()
g:Toggle(false)end)
local V=cl(s,"Customize",(m and-8 or-14)-aa.HeaderButton)
dg(V,21)
V.MouseButton1Click:Connect(function()
g:OpenCustomize()end)
local W=cl(s,"Search",(m and-8 or-14)-aa.HeaderButton*2)
local X=aV(W,"search",nil,15,21)
if X then
X.Position=ag(.5,.5)
f(X,{ImageColor3="TextPrimary"})end
k.MinimizeButton,k.CustomizeButton,k.SearchButton=T,V,W
function k:OnThemeChanged()end
setmetatable(self,{__index=function(Y,Z)
if Z~="KeybindFrame"or Y.Unloaded then
return nil end
Y.KeybindFrame=cW(p)
return rawget(Y,"KeybindFrame")end})
function k:FitScale()
if m then
return Q*g.DPIScale end
local Y=a3()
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
cY(k)
cZ(k)
c_(k,W)
cy(k)
k.Pods={}
k.OpenAttachments=function()end
k.PinControl=function()end
cX(k)
k.OpenCursors=function()end
bC,bD=nil,nil
b_(p)
k.Arrange()
local function Y()
bC,bD=nil,nil
j:_rescale()end
local Z=bA.CurrentCamera
if Z then
g:GiveSignal(Z:GetPropertyChangedSignal"ViewportSize":Connect(function()
Y()
if k.OnViewportChanged then
k.OnViewportChanged()end end))end
g:GiveSignal(p:GetPropertyChangedSignal"AbsoluteSize":Connect(Y))
if m then
g:GiveSignal(bz:GetPropertyChangedSignal"TopbarInset":Connect(Y))end
g:GiveSignal(aM.InputBegan:Connect(function(_)
if not g.PlayerActed and q.Visible and aP(_)then
local di,dj,dk=_.Position,q.AbsolutePosition,q.AbsoluteSize
g.PlayerActed=di.X>=dj.X and di.Y>=dj.Y and di.X<=dj.X+dk.X and di.Y<=dj.Y+dk.Y end
if aM:GetFocusedTextBox()then
return end
if _.KeyCode==Enum.KeyCode.F and aM:IsKeyDown(Enum.KeyCode.LeftControl)then
k:OpenSearch()end
local di=c5(g.ToggleKeybind)
if di and _.KeyCode==di and not k.Listening then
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
cY=function(i)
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
return 1-(1-ck())*.6 end
local s=a("Frame",{Name="Indicator",BackgroundTransparency=1,Position=b(1,0),Size=d(1,-2,0,aa.TabHeight-2),Visible=false,ZIndex=6},k)
local t=bm(s,11,6,true)
bJ(t,7,28,28).Position=d(0,aa.RailX-1,.5,0)
local u=c.Grain(t,7,78,30,424,aS(0,1,.3,.9,1,.3),{ImageColor3="Accent",ImageTransparency=function()
return c.Faint(.25)end})
if u then
u.AnchorPoint=ab(1,.5)
u.Position=d(1,i.Phone and-6 or-30,.5,0)end
local v=bv(s,t,bU.TabLens)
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
y=bv(A,w,bU.Slot)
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
local F=aH()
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
F=aH()end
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
E=bJ(k,5,44,27)end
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
J.Label.FontFace=L and ax.Bold or ax.Medium
M(J.Mark,J.MarkColor,L and aK()or e.Glyph)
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
local di,dj=X and F or aa.TabHeight,ad(0,(D or 0)-Z)
local dk=if _<16 then _-16 elseif _+di>Z-16 then _+di-Z+16 else 0
local dl=P()
local dm=ae(dl+ae(dk*12,-520,520)*U,0,dj)
local dn=dk~=0 and ah(dm-dl)>.01
if dn then
k.CanvasPosition=(X and ab(dm,0)or ab(0,dm))*n.Scale end
local dp=X and ah(V.dy)>90 or not X and self.x-Y.X.Offset>o*.75
local dq=q(V.first,W)
local dr=dp and V.slot0 or S(_+dm,dq)
if dr~=V.slot then
V.slot=dr
aj(dq,dr,W)
V.order=dq
H(true,dq)
ar"Tick"end
return dn end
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
V.LiftShadow=V.LiftShadow or bs(V.Entry,14,1,8)
ac(V.EntryScale,h.Enter,{Scale=aa.LiftScale})
ac(V.LiftShadow,h.Enter,{ImageTransparency=.35})
V.LiftRim=V.LiftRim or f(a("UIStroke",{ApplyStrokeMode=aQ.Border,Transparency=1},V.Button),{Color="Rim"})
ac(V.LiftRim,h.Enter,{Transparency=.35})
ac(V.Label,h.Hover,{TextColor3=e.TextPrimary})
ac(V.Mark,h.Hover,{[V.MarkColor]=e.Accent})
V.Button.BackgroundColor3=bk(.3)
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
local function di()
if p~=Z then
return end
p=nil
local dj=Z.order~=j.Tabs
if dj then
dj=false
for dk,dl in ipairs(Z.order)do
dj=dj or j.Tabs[dk]~=dl end end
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
if not dj then
return end
local dk=j:GetTabOrder()
if j.OnTabOrderChanged then
return task.spawn(j.OnTabOrderChanged,dk)end
aA.TabOrder[i.Info.Title]=dk
bn()end
if W then
return di()end
if Z.releasing then
return end
Z.releasing=di
X=X/n.Scale
T.vx,T.vy=ae(X.X,-900,900),ae(X.Y,-900,900)
ar"ToggleOff"
ak.Wake(T)end
i.EndTabDrag=function()
V(true)end
local W=false
local function X()
local Y=aA.TabOrder[i.Info.Title]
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
local di=b5(i)
di.Name=Y
local dj=setmetatable({Name=Y,Description=_,Sections={},Open=false,EffectToken=0,SlotY=0,CardOrder=0},di.Meta)
dj.Host=di
local function dk()
return j.ActiveTab==dj end
local dl=a("Frame",{Name="Tab_"..Y,AnchorPoint=ab(.5,0),BackgroundTransparency=1,Size=d(1,0,0,aa.TabHeight),ZIndex=10},k)
local dm=f(a("TextButton",{Name="Button",Text="",AutoButtonColor=false,BackgroundTransparency=1,BorderSizePixel=0,Size=d(1,0,0,aa.TabHeight),ZIndex=10},dl),{BackgroundColor3="LensTint"})
al(dm,aa.TabRadius)
local dn=dm
local function dp()
return dk()and aK()or e.Glyph end
local dq,dr=bW(Z),nil
if not dq then
dr=bw(Z,Y)
dq=dr and a5()end
if dq then
dj.IconImage=f(a("ImageLabel",{Name="Icon",AnchorPoint=ab(.5,.5),Position=d(0,aa.RailX,.5,0),Size=b(aa.IconSize+2,aa.IconSize+2),BackgroundTransparency=1,Image=dq,ImageRectOffset=dr or Vector2.zero,ImageRectSize=dr and ab(aD,aD)or Vector2.zero,ScaleType=Enum.ScaleType.Fit,ZIndex=11},dm),{ImageColor3=dp})
dj.Mark,dj.MarkColor=dj.IconImage,"ImageColor3"else
dj.MarkTile=f(a("Frame",{Name="Icon",AnchorPoint=ab(.5,.5),Position=d(0,aa.RailX,.5,0),Size=b(22,22),BorderSizePixel=0,ZIndex=11},dm),{BackgroundColor3="LensTint",BackgroundTransparency=function()
return dk()and 1 or.9 end})
al(dj.MarkTile,7)
dj.Mark,dj.MarkColor=f(ao(dj.MarkTile,{Text=c.Initial(Y),TextSize=12,TextXAlignment=am.Center,TextTruncate=aG.None,Size=ag(1,1),ZIndex=12},true),{TextColor3=dp}),"TextColor3"end
dj.Label=f(ao(dm,{Name="Label",Text=Y,TextSize=14,Position=b(aa.IconX+aa.IconSize+12,0),Size=d(1,-(aa.IconX+aa.IconSize+12+28),1,0),ZIndex=11}),{TextColor3=function()
return dk()and e.TextPrimary or e.TextSecondary end,FontFace=function()
return dk()and ax.Bold or ax.Medium end})
dj.Fold,dj.Chevron,dj.ChevronParts,dj.ChevronColor=b4(dm,11,function()
return dk()and e.TextSecondary or e.TextMuted end)
dj.Chevron.Visible=false
local ds=a("Frame",{Name="Drawer",BackgroundTransparency=1,ClipsDescendants=true,Position=b(0,aa.TabHeight),Size=d(1,0,0,0),ZIndex=10},dl)
dj.Entry,dj.Button,dj.Hover,dj.Drawer=dl,dm,dn,ds
local dt,du,dv,dw
local dx=0
if i.Phone then
_=nil end
di:Mount(function()
dt=a("Frame",{Name="Page_"..Y,BackgroundTransparency=1,Size=ag(1,1),Visible=j.ActiveTab==dj,ZIndex=5})
local dy=a("Frame",{Name="Header",BackgroundTransparency=1,Active=true,Size=d(1,0,0,aa.PageHeaderHeight),ZIndex=5},dt)
i:BindDrag(dy)
dj.PageTitle=f(ao(dy,{Name="Title",Text=Y,TextSize=20,Position=b(aa.PagePadding+4,_ and 12 or 0),Size=d(1,-(aa.PagePadding+aa.HeaderReserve),0,_ and 24 or aa.PageHeaderHeight),ZIndex=6}),{TextColor3="TextPrimary"})
if i.Phone then
i.PlaceTitle(dj)end
if _ then
f(ao(dy,{Text=_,FontFace=at,TextSize=12,Position=b(aa.PagePadding+4,36),Size=d(1,-(aa.PagePadding+aa.HeaderReserve),0,16),ZIndex=6}),{TextColor3="TextMuted"})end
du=a("ScrollingFrame",{Name="Scroller",BackgroundTransparency=1,BorderSizePixel=0,Position=b(0,aa.PageHeaderHeight),Size=d(1,-4,1,-aa.PageHeaderHeight),CanvasSize=d(),AutomaticCanvasSize=az.Y,ScrollBarThickness=3,ScrollBarImageTransparency=.6,ScrollingDirection=Enum.ScrollingDirection.Y,ZIndex=5},dt)
f(du,{ScrollBarImageColor3="Glyph"})
a("UIPadding",{PaddingTop=ap(0,2),PaddingBottom=ap(0,aa.PagePadding),PaddingLeft=ap(0,aa.PagePadding),PaddingRight=ap(0,aa.PagePadding-4)},du)
a("UIListLayout",{Padding=ap(0,aa.ColumnGap),SortOrder=Enum.SortOrder.LayoutOrder},du)
local dz=a("Frame",{Name="Columns",BackgroundTransparency=1,Size=d(1,0,0,0),AutomaticSize=az.Y,LayoutOrder=2},du)
local function dA(dB)
local dC=a("Frame",{Name=dB,BackgroundTransparency=1,Position=d(dB=="Left"and 0 or.5,dB=="Left"and 0 or aa.ColumnGap/2,0,0),Size=d(.5,-aa.ColumnGap/2,0,0),AutomaticSize=az.Y},dz)
a("UIListLayout",{Padding=ap(0,aa.ColumnGap),SortOrder=Enum.SortOrder.LayoutOrder},dC)
return dC end
dv,dw=dA"Left",dA"Right"
dj.Columns,dj.Left,dj.Right=dz,dv,dw
if i.Phone then
i.ArrangeColumns(dj)end
dj.Page,dj.Scroller=dt,du
du:GetPropertyChangedSignal"CanvasPosition":Connect(function()
if os.clock()<dx or#dj.Sections==0 then
return end
local dB,dC=du.AbsolutePosition.Y,n.Scale
local dD=dj.Sections[1]
local dE=dD.Box.Card.AbsolutePosition.Y
for dF,dG in ipairs(dj.Sections)do
local dH=if dG==dj.Sections[1]then dE else dG.Box.Card.AbsolutePosition.Y
if(dH-dB)/dC<=48 and dH>=dE then
dD,dE=dG,dH end end
O(dj,dD,false)end)end)
di.Attach=function()
dt.Parent=l end
local function dy(dz)
local dA=dz.Box.Card.AbsolutePosition.Y-du.AbsolutePosition.Y+du.CanvasPosition.Y-2*n.Scale
local dB=ad(0,du.AbsoluteCanvasSize.Y-du.AbsoluteSize.Y)
dx=os.clock()+h.Move.Time+.05
ac(du,h.Move,{CanvasPosition=ab(0,ae(dA,0,dB))})end
function dj:_reveal(dz,dA)
if not dz or not du then
return end
local dB,dC=dz.AbsolutePosition.Y-du.AbsolutePosition.Y,du.AbsoluteSize.Y
local dD=ad(0,du.AbsoluteCanvasSize.Y-dC)
if dB<0 or dB+dz.AbsoluteSize.Y>dC then
ac(du,h.Move,{CanvasPosition=ab(0,ae(du.CanvasPosition.Y+dB-dC*.3,0,dD))})end
if not dA then
return end
local dE=a("Frame",{Name="Mark",BackgroundTransparency=1,Position=b(-6,-3),Size=d(1,12,1,6),ZIndex=9},dz)
al(dE,8)
local dF=f(a("UIStroke",{Thickness=1.5,Transparency=1},dE),{Color="Accent"})
ac(dF,h.Enter,{Transparency=.1})
as(1.2,function()
ac(dF,h.Move,{Transparency=1})end)
as(1.2+h.Move.Time,function()
dE:Destroy()end)end
function dj:Show()
if p then
return end
i:ClosePopup()
i:HideTooltip()
if j.ActiveTab==dj then
if#dj.Sections>0 and not i.Phone then
dj.Open=not dj.Open
if dj.Open then
K(dj)else
L(dj)end
H(true)end
return end
local dz=j.ActiveTab
aE.Release()
if dz and dz.Host.Built then
dz.Tall=aa.PageHeaderHeight+dz.Scroller.AbsoluteCanvasSize.Y/n.Scale+10 end
di.Scope.hidden=false
di:Build()
cJ(di.Scope)
di:CatchUp()
j.ActiveTab=dj
ar"Tab"
for dA,dB in ipairs(j.Tabs)do
if dB~=dj and dB.Open then
dB.Open=false
L(dB)end end
if dz then
dz.Host.Scope.hidden=true end
dt.Visible=true
N(dz and dz.Host.Built and dz or nil,dj,dz and table.find(j.Tabs,dj)<table.find(j.Tabs,dz)and-1 or 1)
if#dj.Sections>0 and not i.Phone then
dj.Open=true
K(dj)end
H(true)
if dz then
I(dz)end
I(dj)end
dm.MouseEnter:Connect(function()
if j.ActiveTab~=dj and not p then
ac(dn,h.Hover,{BackgroundTransparency=.94})
ac(dj.Label,h.Hover,{TextColor3=e.TextPrimary})end end)
dm.MouseLeave:Connect(function()
if p and p.tab==dj then
return end
ac(dn,h.Leave,{BackgroundTransparency=1})
if j.ActiveTab~=dj then
ac(dj.Label,h.Leave,{TextColor3=e.TextSecondary})end
v:SetPressed(false)end)
dm.MouseButton1Down:Connect(function()
if j.ActiveTab==dj and not p then
v:SetPressed(true)end
di:Build()end)
dm.MouseButton1Up:Connect(function()
v:SetPressed(false)end)
dm.MouseButton1Click:Connect(function()
if dj.SuppressClick then
dj.SuppressClick=false
return end
dj:Show()end)
dm.InputBegan:Connect(function(dz)
if not aP(dz)or p then
return end
dj.SuppressClick=false
local dA,dB=dz.UserInputType==aC.Touch,dz.Position
local dC,dD,dE=false,false,nil
local function dF()
if p or dD or g.Unloaded or#j.Tabs<2 then
return end
dC,dj.SuppressClick=true,true
U(dj)end
if dA then
dE=as(aa.DragHold,dF)end
aT(dz,function(dG)
local dH=dG-dB
if not dC and not dD and dH.Magnitude>=aa.DragSlop then
if dA then
dD=true else
dF()end end
if not dC or not p or p.releasing then
return end
p.dx,p.dy=dH.X/n.Scale,dH.Y/n.Scale
ak.Wake(T)end,function(dG,dH)
if dE then
pcall(task.cancel,dE)end
if not dC or not p then
return end
local dI=p.slot==p.slot0 and os.clock()-p.began<.25
V(dI,dG,dH)
if dI and not dH then
dj:Show()end end)end)
local function dz(dA)
local dB=a("TextButton",{Name="Sub_"..dA.Name,Text="",AutoButtonColor=false,BackgroundTransparency=1,Position=b(0,aa.DrawerPadTop+(dA.Index-1)*aa.SubHeight),Size=d(1,0,0,aa.SubHeight),ZIndex=11},ds)
dA.Label=f(ao(dB,{Name="Label",Text=dA.Title,FontFace=at,TextSize=13,TextTransparency=dj.Open and 0 or 1,Position=b(aa.SubLabelX,0),Size=d(1,-(aa.SubLabelX+8),1,0),ZIndex=12}),{TextColor3=function()
return dj.ActiveSection==dA and e.TextPrimary or e.TextMuted end})
dB.MouseEnter:Connect(function()
if dj.ActiveSection~=dA then
ac(dA.Label,h.Hover,{TextColor3=e.TextSecondary})end end)
dB.MouseLeave:Connect(function()
if dj.ActiveSection~=dA then
ac(dA.Label,h.Leave,{TextColor3=e.TextMuted})end end)
dB.MouseButton1Click:Connect(function()
O(dj,dA,false)
dy(dA)end)end
local function dA()
local dB=a("Frame",{Name="Bead",BackgroundTransparency=1,Position=b(aa.SubLabelX-12,0),Size=d(1,12-aa.SubLabelX,0,aa.BeadHeight),ZIndex=11},ds)
local dC=bm(dB,8,11)
f(dC,{BackgroundTransparency=function()
return dj.Open and r()or 1 end})
return dB,dC end
function dj.BuildDrawer()
if dj.Bead then
return end
local dB,dC=dA()
dj.BeadBody=dC
dj.Bead=bv(dB,dj.BeadBody,bU.Bead)
for dD,dE in ipairs(dj.Sections)do
dz(dE)end
if dj.ActiveSection then
dj.Bead:SetTarget(B(dj.ActiveSection.Index))
dj.Bead:Snap()end end
local function dB(dC,dD)
local dE=#dj.Sections+1
local dF={Name=dC,Title=dC,Index=dE,Box=dD}
aj(dj.Sections,dF)
if dE==1 then
dj.Chevron.Visible=not i.Phone end
if not dj.ActiveSection then
dj.ActiveSection=dF end
if dj.Bead then
dz(dF)end
if j.ActiveTab==dj and not dj.Open and not i.Phone then
dj.Open=true
dj.BuildDrawer()
dj.Fold(true)
dj.BeadBody.BackgroundTransparency=r()
for dG,dH in ipairs(dj.Sections)do
dH.Label.TextTransparency=0 end end
if i.Shape~="up"then
H(false)end
return dF end
local function dC()
dj.CardOrder+=1
return dj.CardOrder end
function dj:AddLeftGroupbox(dD,dE,dF)
local dG=cu(i,di,function()
return dv end,dD,dE,dC(),dF)
dB(dD,dG)
return dG end
function dj:AddRightGroupbox(dD,dE,dF)
local dG=cu(i,di,function()
return dw end,dD,dE,dC(),dF)
dB(dD,dG)
return dG end
local function dD(dE,dF)
local dG=cV(i,di,dE,dC())
local dH=dB(dF or"Tabbox",dG)
local dI=dG.AddTab
function dG:AddTab(dJ)
local dK=dI(dG,dJ)
if not dF then
local dL={}
for dM,dN in ipairs(dG.Tabs)do
aj(dL,dN.Name)end
dH.Title=table.concat(dL," / ")
if dH.Label then
dH.Label.Text=dH.Title end end
return dK end
return dG end
function dj:AddLeftTabbox(dE)
return dD(function()
return dv end,dE)end
function dj:AddRightTabbox(dE)
return dD(function()
return dw end,dE)end
local dE,dF
local function dG(dH)
local function dI()
return if dE.IsNormal then bl()else e.Warning end
if not dF then
if dH.Visible==false then
return end
local dJ=a("Frame",{Name="WarningBox",Size=d(1,0,0,0),AutomaticSize=az.Y,LayoutOrder=1,Visible=false},du)
f(bI(dJ,aa.CardRadius),{Color=dI,Transparency=function()
return.6 end})
local dK=a("Frame",{BackgroundTransparency=1,Size=d(1,0,0,0),AutomaticSize=az.Y},dJ)
a("UIPadding",{PaddingTop=ap(0,11),PaddingBottom=ap(0,12),PaddingLeft=ap(0,52),PaddingRight=ap(0,14)},dK)
a7(dK,2)
local dL=f(a("Frame",{Name="Tile",BackgroundTransparency=.8,BorderSizePixel=0,Position=b(12,12),Size=b(28,28),ZIndex=3},dJ),{BackgroundColor3=dI})
al(dL,8)
dF={Box=dJ,Tile=dL}
dF.Title=f(ao(dK,{TextSize=14,Size=d(1,0,0,18),LayoutOrder=1}),{TextColor3="TextPrimary"})
dF.Text=f(ao(dK,{FontFace=at,TextSize=13,RichText=true,TextWrapped=true,TextTruncate=aG.None,TextYAlignment=Enum.TextYAlignment.Top,Size=d(1,0,0,0),AutomaticSize=az.Y,LayoutOrder=2}),{TextColor3="TextSecondary"})end
local dJ=if dH.IsNormal then"info"else"triangle-alert"
if dF.Name~=dJ then
dF.Name=dJ
if dF.Sign then
dF.Sign:Destroy()end
dF.Sign=aV(dF.Tile,dJ,nil,17,4)
if dF.Sign then
dF.Sign.Position=ag(.5,.5)
f(dF.Sign,{ImageColor3=dI})else
dF.Sign=f(ao(dF.Tile,{Text=dH.IsNormal and"i"or"!",TextSize=15,TextXAlignment=am.Center,Size=ag(1,1),ZIndex=4}),{TextColor3=dI})end
dF.Tile.BackgroundColor3=dI()
dF.Box:FindFirstChildOfClass"UIStroke".Color=dI()end
dF.Box.Visible=dH.Visible~=false
dF.Title.Text=dH.Title or"Notice"
dF.Text.Text=dH.Text or""end
function dj:UpdateWarningBox(dH)
local dI=dE~=nil
dE=a2(dE or{},dH)
dE.Visible=(dH or{}).Visible
if di.Built then
dG(dE)elseif not dI then
di:Mount(function()
dG(dE)end)end end
function dj:SelectSection(dH)
for dI,dJ in ipairs(dj.Sections)do
if dJ.Name==dH then
di:Build()
O(dj,dJ,false)
dy(dJ)
return end end end
dj.Mover=C(dj)
aj(j.Tabs,dj)
X()
if not j.ActiveTab then
j.ActiveTab=dj
di.Scope.hidden=false
di:Schedule()
s.Visible=i.Shape~="up"end
if i.Shape=="up"then
i.DressTab(dj)end
H(false)
I(dj,true)
return dj end
function i.DressTab(Y)
local Z=i.Shape=="up"
local _,di=Y.Button:FindFirstChild"Icon",Y.Label
Y.Button.Size=Z and ag(1,1)or d(1,0,0,aa.TabHeight)
if _ then
_.Position=Z and d(.5,0,0,18)or d(0,aa.RailX,.5,0)end
bj[di],di.TextSize=nil,Z and 11 or 14
if not Z then
a0(di)end
di.TextXAlignment=Z and am.Center or am.Left
di.Position=Z and b(1,34)or b(aa.IconX+aa.IconSize+12,0)
di.Size=Z and d(1,-2,0,15)or d(1,-(aa.IconX+aa.IconSize+12+20),1,0)
if not Z then
Y.Entry.AnchorPoint=ab(.5,0)end end
function i.ArrangeColumns(Y)
local Z=Y.Columns
if not Z then
return end
local _,di=i.Shape=="up",Z:FindFirstChildOfClass"UIListLayout"
if _ and not di then
a("UIListLayout",{Padding=ap(0,aa.ColumnGap),SortOrder=Enum.SortOrder.LayoutOrder},Z)elseif di and not _ then
di:Destroy()end
for dj,dk in ipairs{"Left","Right"}do
local dl=Z[dk]
dl.LayoutOrder=dj
dl.Size=_ and ag(1,0)or d(.5,-aa.ColumnGap/2,0,0)
dl.Position=_ and d()or d(dj==1 and 0 or.5,dj==1 and 0 or aa.ColumnGap/2,0,0)end end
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
local Z,_,di={},{},{}
for dj,dk in ipairs(j.Tabs)do
Z[dk.Name]=dk end
for dj,dk in ipairs(Y)do
local dl=Z[dk]
if dl and not di[dl]then
aj(_,dl)
di[dl]=true end end
for dj,dk in ipairs(j.Tabs)do
if not di[dk]then
aj(_,dk)end end
j.Tabs=_
H(true)end end
do
local i={Tuck={Length=62,Depth=9,Radius=5,Join=9},Rest={Length=104,Depth=40,Radius=15,Join=13},ListWidth=188,ListHead=44,ListFoot=42,ListRow=34,ListRadius=18,ListJoin=16,FloatHeight=42,Magnet=72,Catch=30,Pull=74,TuckAfter=4}
local j={Tuck={Length=66,Depth=11,Radius=6,Join=10},Rest={Length=110,Depth=44,Radius=16,Join=14},ListWidth=196,ListHead=46,ListFoot=38,ListRow=44,ListRadius=18,ListJoin=16,FloatHeight=46,Magnet=72,Catch=34,Pull=84,TuckAfter=4}
local k,l,m,n=bd,a4,bu,aU
local o={"Top","Right","Bottom","Left"}
local p=ao
local q=.35
local r=.15
cZ=function(s)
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
local H=bs(G,17,"ShadowTransparency",1)
local I=a("Frame",{Name="Body",BackgroundColor3=aq(1,1,1),BorderSizePixel=0,Size=ag(1,1),ZIndex=2},G)
local J=aH()
local K=al(I,z.Rest.Radius)
f(a("UIGradient",{Rotation=90},I),{Color=b2})
local L=b0(I,z.Rest.Radius,.8,3)
local M=f(a("UIStroke",{Transparency=bF()},I),{Color="Rim"})
local N={}
for O=1,2 do
N[O]=bH(G,3)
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
local _,di=if Z then av.StrengthColor(U)else e.Glyph,Z and 0 or.65
if W then
ac(Y.Frame,h.Leave,{BackgroundColor3=_,BackgroundTransparency=di})else
Y.Frame.BackgroundColor3,Y.Frame.BackgroundTransparency=_,di end end end
return S,function(W,X)
if W==U and not X then
return end
local Y=U~=nil and not X
U=W
V(Y)end end
local R=a("Frame",{Name="Face",BackgroundTransparency=1,AnchorPoint=ab(.5,.5),Position=ag(.5,.5),Size=ag(1,1),ZIndex=5},P)
local S=bJ(R,5,28,28)
local T=f(a("ImageLabel",{Name="Icon",BackgroundTransparency=1,AnchorPoint=ab(.5,.5),Size=b(18,18),ScaleType=Enum.ScaleType.Fit,ZIndex=6},R),{ImageColor3=aK})
local U=f(t(R,{Name="Letter",Text="",TextSize=14,AnchorPoint=ab(.5,.5),Size=b(24,20),TextXAlignment=am.Center,ZIndex=6}),{TextColor3=aK})
local V=a("Frame",{Name="Stats",BackgroundTransparency=1,AnchorPoint=ab(.5,.5),Position=ag(.5,.5),Size=ag(1,1),ZIndex=5},R)
local W,X=Q(V)
local Y=f(t(V,{Name="Ping",Text="--",TextSize=13,AnchorPoint=ab(.5,.5),Size=b(36,16),TextXAlignment=am.Center,TextTruncate=aG.None,ZIndex=5}),{TextColor3="TextPrimary"})
local Z=f(t(R,{Name="Label",Text=y,TextSize=14,AnchorPoint=ab(0,.5),Position=d(0,45,.5,0),Size=d(1,-116,0,20),Visible=false,ZIndex=5}),{TextColor3="TextPrimary"})
local _,di
local function dj()
_=ai(180,math.ceil(aI(y,14,aw.GothamBold)/aZ()*1.06)+4)
di=45+_+14+11+8+34+8 end
dj()
local dk=a("Frame",{Name="Sliver",BackgroundTransparency=1,Position=ag(.5,.5),Visible=false,ZIndex=5},P)
local dl={}
local function dm(dn,dp,dq)
dl[dn]={Frame=dp,Scale=a("UIScale",{Scale=dq},dp),Small=dq,On=false,Token=0}end
dm("Full",R,0)
dm("Stats",V,0)
dm("Tuck",dk,0)
local function dn(dp,dq,dr)
local ds=dl[dp]
if not ds or dq==ds.On then
return end
ds.On=dq
ds.Token+=1
local dt=ds.Token
if not G.Visible then
ac(ds.Scale,h.Now,{Scale=dq and 1 or ds.Small})
ds.Frame.Visible=dq elseif not dq then
ac(ds.Scale,h.Press,{Scale=ds.Small})
as(h.Press.Time,function()
if dt==ds.Token then
ds.Frame.Visible=false end end)else
as(dr and h.Press.Time or 0,function()
if dt~=ds.Token then
return end
ds.Frame.Visible=true
ac(ds.Scale,h.Enter,{Scale=1})end)end end
local dp={}
for dq=1,3 do
dp[dq]=a("Frame",{AnchorPoint=ab(.5,.5),BorderSizePixel=0,Size=b(3,3),ZIndex=5},dk)
al(dp[dq],1)end
local dq=a("TextButton",{Name="Hitbox",Text="",AutoButtonColor=false,BackgroundTransparency=1,ZIndex=6},G)
local function dr()
local ds=u.ActiveTab
local dt=ds and ds.IconImage
J(T,"Visible",dt~=nil)
J(U,"Visible",dt==nil)
if dt then
J(T,"Image",dt.Image)
J(T,"ImageRectOffset",dt.ImageRectOffset)
J(T,"ImageRectSize",dt.ImageRectSize)else
J(U,"Text",c.Initial(ds and ds.Name or y))end end
local ds
local function dt(du)
local dv=av.Strength(av.Ping)
local dw=av.Ping and tostring(af(av.Ping+.5))or"--"
if E.mode=="Tuck"then
if dv~=E.sliverShown or du then
E.sliverShown=dv
for dx,dy in ipairs(dp)do
dy.BackgroundColor3=if dx<=ad(1,dv)then av.StrengthColor(dv)else e.Glyph
dy.BackgroundTransparency=dx<=ad(1,dv)and 0 or.6 end end
return end
X(dv,du)
if Y.Text~=dw then
Y.Text=dw end
if ds and E.mode=="List"then
ds.Refresh(dv,dw,du)end end
f(dk,{BackgroundColor3=function()
task.defer(function()
if not g.Unloaded and G.Visible then
dt(true)end end)
return bl()end})
local du,dv=ab(1,1),{0,0,0,0}
local function dw()
du=F.AbsoluteSize
local dx,dy=s.ScreenGui.AbsolutePosition,F.AbsolutePosition
local dz=dy+du-(dx+s.ScreenGui.AbsoluteSize)
dv={dx.Y-dy.Y-10,dz.X-10,dz.Y-10,dx.X-dy.X-10}
for dA,dB in ipairs(dv)do
dv[dA]=ad(0,dB)end end
local function dx(dy)
return if dy%2==1 then du.X else du.Y end
local function dy(dz)
if dz==k then
return 0 end
if dz==l then
return du.X end
if dz==m then
return du.X+du.Y end
return du.X*2+du.Y end
local function dz()
return(du.X+du.Y)*2 end
local function dA(dB)
dB=dB%dz()
for dC=n,l,-1 do
if dB>=dy(dC)then
return dC,dB-dy(dC)end end
return k,dB end
local function dB(dC)
local dD,dE=ae(dC.X,0,du.X),ae(dC.Y,0,du.Y)
local dF={dE,du.X-dD,du.Y-dE,dD}
local dG=k
for dH=2,4 do
if dF[dH]<dF[dG]then
dG=dH end end
local dH=({dD,dE,du.X-dD,du.Y-dE})[dG]
return dy(dG)+dH,dF[dG],dG end
local function dC(dD,dE)
local dF=dz()
return dD+af((dE-dD)/dF+.5)*dF end
local function dD(dE)
local dF,dG=dA(dE)
local dH=dx(dF)
local dI=z.Rest.Length/2+z.Rest.Join+12
local dJ,dK=dI,dH-dI
if g.IsMobile then
if dF==l then
dK=ai(dK,dH*.56)end
if dF==n then
dJ=ad(dJ,dH*.44)end
if dF==m then
dJ,dK=ad(dJ,dH*.36),ai(dK,dH*.64)end end
if dJ>dK then
dJ,dK=dH/2,dH/2 end
return dE+ae(dG,dJ,dK)-dG end
local function dE(dF,dG,dH,dI)
if dF==k then
return dG,0,dH,dI end
if dF==l then
return du.X-dI,dG,du.X,dH end
if dF==m then
return du.X-dH,du.Y-dI,du.X-dG,du.Y end
return 0,du.Y-dH,dI,du.Y-dG end
local function dF(dG,dH,dI)
local dJ,dK=dA(dG)
local dL=dx(dJ)
local dM=dK+dH/2-dL
if dM<=0 then
dM=dK+dH/2
if dM>=dH then
return dE(dJ,dK-dH/2,dK+dH/2,dI+dv[dJ])end
dJ=(dJ-2)%4+1 end
local dN=ae(dM/dH,0,1)
local dO,dP=dI+(dH-dI)*(1-dN)^1.45,dI+(dH-dI)*dN^1.45
local dQ=dJ%4+1
local dR,dS=dO+dv[dQ],dP+dv[dJ]
if dJ==k then
return du.X-dR,0,du.X,dS end
if dJ==l then
return du.X-dS,du.Y-dR,du.X,du.Y end
if dJ==m then
return 0,du.Y-dS,dR,du.Y end
return 0,0,dS,dR end
local function dG()
local dH=ad(1,#u.Tabs)*z.ListRow
return ai(z.ListHead+dH+z.ListFoot,du.Y-2*z.ListJoin-16)end
local dH={0,0,0,0}
local dI,dJ={0,0,0,0},{0,0,0,0}
local dK,dL,dM=0,0,0
local function dN()
local dO=E.mode
if dO=="Window"then
local dP
dJ[1],dJ[2],dJ[3],dJ[4],dP=s.PillWindowRect(F)
dL,dM=g.CornerRadius*dP,0
return end
if not E.docked then
local dP,dQ=di,z.FloatHeight
if dO=="List"then
dP,dQ=z.ListWidth,dG()end
local dR=ae(E.at.X,dP/2+6,ad(dP/2+6,du.X-dP/2-6))
local dS=ae(E.at.Y,dQ/2+6,ad(dQ/2+6,du.Y-dQ/2-6))
dJ[1],dJ[2],dJ[3],dJ[4]=dR-dP/2,dS-dQ/2,dR+dP/2,dS+dQ/2
dL,dM=dO=="List"and z.ListRadius or z.Rest.Radius,0
return end
local dP,dQ=dA(E.s)
if dO=="List"then
local dR=dP%2==1
local dS,dT=dR and z.ListWidth or dG(),dR and dG()or z.ListWidth
local dU=dS/2
local dV=dx(dP)
dQ=ae(dQ,dU+z.ListJoin+4,ad(dU+z.ListJoin+4,dV-dU-z.ListJoin-4))
dJ[1],dJ[2],dJ[3],dJ[4]=dE(dP,dQ-dU,dQ+dU,dT+dv[dP])
dL,dM=z.ListRadius,z.ListJoin
return end
local dR=dO=="Tuck"and z.Tuck or z.Rest
local dS,dT=dR.Depth,dR.Length
if dO=="Drag"then
dS+=ae((E.pull or 0)*.42,0,26)elseif dO=="Rest"then
dS+=(E.near and 4 or 0)-(E.press and 3 or 0)end
dJ[1],dJ[2],dJ[3],dJ[4]=dF(E.s,dT,dS)
local dU=ai(dQ,dx(dP)-dQ)
local dV=dO=="Drag"and ae(1-dU/(dT*.55),0,1)or 0
E.corner=dV>0
dL,dM=dR.Radius+(dS*.8-dR.Radius)*dV,dR.Join+9*dV end
local dO
local dP
local function dQ(dR)
dN()
local dS,dT,dU,dV=dJ[1],dJ[2],dJ[3],dJ[4]
dR()
dN()
dH[1]+=dJ[1]-dS
dH[2]+=dJ[2]-dT
dH[3]+=dJ[3]-dU
dH[4]+=dJ[4]-dV end
local dR=false
E.Whole=true
function E:Step(dS)
local dT=false
local dU,dV=self.s-self.sGoal,dO and au.Quick or self.glide or au.Glide
if ah(dU)>.3 or ah(self.sSpeed)>4 then
dQ(function()
self.s,self.sSpeed=ak.Solve(self.s,self.sSpeed,self.sGoal,dV,1,dS)end)
dT=true else
self.s,self.sSpeed=self.sGoal,0
dN()end
if self.corner~=dR then
dR=self.corner
self.Layout()end
local dW=self.mode=="Window"
for dX=1,4 do
local dY=dJ[dX]-dH[dX]
if ah(dY)>.15 or ah(dI[dX])>3 then
local dZ=if dX<=2 then dY<0 else dY>0
dH[dX],dI[dX]=ak.Solve(dH[dX],dI[dX],dJ[dX],dZ and not dW and au.Quick or au.Move,1,dS)
dT=true else
dH[dX],dI[dX]=dJ[dX],0 end end
if ah(dL-dK)>.1 then
dK+=(dL-dK)*(1-math.exp(-18*dS))
dT=true else
dK=dL end
for dX,dY in ipairs(N)do
local dZ=dY.want or 0
if ah(dZ-dY.size)>.2 then
dY.size+=(dZ-dY.size)*(1-math.exp(-26*dS))
dT=true else
dY.size=dZ end end
return dT end
local function dS(dT,dU,dV,dW,dX,dY,dZ,d_,d0,d1,d2)
local d3=dU*2+(dV and 1 or 0)
if dT.key~=d3 then
dT.key,dT.size=d3,0 end
local d4,d5,d6
if dU==k then
d4,d5,d6=dV and du.X-dY or dW,dV and-dI[3]or dI[1],dZ elseif dU==l then
d4,d5,d6=dV and du.Y-dZ or dX,dV and-dI[4]or dI[2],du.X-dW elseif dU==m then
d4,d5,d6=dV and dW or du.X-dY,dV and dI[1]or-dI[3],du.Y-dX else
d4,d5,d6=dV and dX or du.Y-dZ,dV and dI[2]or-dI[4],dY end
dT.want=ae(ai(dM+ae(d5*.03,-5,16),d6-d_,d4),0,40)
if dM==0 then
dT.want=0 end
local d7=af(ai(dT.size,ad(0,d4))+.5)
dT.Place(J,dU,dV,d7,ad(dW,0)-d0,ad(dX,0)-d1,ai(dY,du.X)-d0,ai(dZ,du.Y)-d1,d2)end
function E:Render()
local dT,dU,dV,dW=af(dH[1]+.5),af(dH[2]+.5),af(dH[3]+.5),af(dH[4]+.5)
dV,dW=ad(dV,dT+4),ad(dW,dU+4)
local dX=self.docked and self.mode~="Window"
local dY={dX and dU<=1,dX and dV>=du.X-1,dX and dW>=du.Y-1,dX and dT<=1}
local dZ=af(ai(dK,(dV-dT)/2,(dW-dU)/2)+.5)
local d_=dZ+1
local d0,d1=dY[n]and-d_ or dT,dY[k]and-d_ or dU
local d2,d3=dY[l]and du.X+d_ or dV,dY[m]and du.Y+d_ or dW
J(G,"Position",b(d0,d1))
J(G,"Size",b(d2-d0,d3-d1))
J(K,"CornerRadius",ap(0,dZ))
J(L,"SliceScale",ad(dZ,1)/aa.SliceBaseRadius)
local d4=ae(dZ*1.3,12,28)
J(H,"SliceScale",d4/aa.GlowRingInset)
J(H,"Size",d(1,d4*2,1,d4*2))
local d5,d6=(dY[n]and d_+dv[n]or 0),(dY[k]and d_+dv[k]or 0)
local d7,d8=(dY[l]and d_+dv[l]or 0),(dY[m]and d_+dv[m]or 0)
J(P,"Position",b(d5,d6))
J(P,"Size",d(1,-d5-d7,1,-d6-d8))
local d9={}
for ea=1,4 do
if dY[ea]then
d9[#d9+1]=ea end end
if#d9==0 or#d9>2 then
for ea,eb in ipairs(N)do
eb.want=0
J(eb.Clip,"Visible",false)
eb.key=nil end else
local ea,eb=d9[1],d9[2]or d9[1]
if ea==k and eb==n then
ea,eb=eb,ea end
dS(N[1],ea,false,dT,dU,dV,dW,dZ,d0,d1,d3-d1)
dS(N[2],eb,true,dT,dU,dV,dW,dZ,d0,d1,d3-d1)end
if self.opening then
self.opening(dT,dU,dV,dW)end
local ea=dP and self.mode~="Window"and ah(self.s-self.sGoal)<3 and ah(self.sSpeed)<40
for eb=1,4 do
ea=ea and ah(dH[eb]-dJ[eb])<2 end
if ea then
local eb=dP
dP=nil
task.defer(eb)end end
local function dT()
ak.Wake(E)end
local dU,dV
local function dW(dX)
if dX then
pcall(task.cancel,dX)end end
local function dX(dY,dZ,d_)
if dY.Position==dZ then
return end
if d_ and G.Visible then
ac(dY,h.Hover,{Position=dZ})else
ac(dY,h.Now,{Position=dZ})
dY.Position=dZ end end
local function dY()
local dZ=E.mode
local d_,d0,d1=dZ=="List",dZ=="Tuck",not E.docked
local d2=dA(E.s)
local d3=d1 or d2%2==1
local d4=dZ=="Drag"and not d1 and E.corner
local d5=not d_ and not d0 and dZ~="Window"
local d6,d7=dl.Full.On,dl.Stats.On
local d8=d6 or dl.Tuck.On or dl.List~=nil and dl.List.On
if d0 then
for d9,ea in ipairs(dp)do
J(ea,"Position",d(.5,d3 and(d9-2)*7 or 0,.5,d3 and 0 or(d9-2)*7))end elseif d5 then
J(Z,"Visible",d1)
dr()
local d9,ea,eb
local ec=(z.Rest.Depth-z.Rest.Length)/2
if d4 then
d9=ag(.5,.5)elseif d1 then
d9,ea,eb=d(0,z.FloatHeight/2,.5,0),d(1,-56,.5,0),d(1,-26,.5,0)elseif d3 then
d9,ea,eb=d(.5,ec,.5,0),d(.5,1,.5,0),d(.5,29,.5,0)else
d9,ea,eb=d(.5,0,.5,ec),d(.5,0,.5,5),d(.5,0,.5,29)end
for ed,ee in ipairs{S,T,U}do
dX(ee,d9,d6)end
if ea then
dX(W,ea,d6 and d7)
dX(Y,eb,d6 and d7)end
dn("Stats",not d4)end
dn("Full",d5,d8)
dn("Tuck",d0,d8)
dn("List",d_,d8)
local d9=d0 and(g.IsMobile and 34 or 6)or 0
J(dq,"Position",b(-d9,-d9))
J(dq,"Size",d(1,d9*2,1,d9*2))
J(dq,"Visible",not d_ and dZ~="Window")
av.CountFrames("pill",d_)end
E.Layout=dY
local dZ
local function d_()
dW(dU)
dU=as(z.TuckAfter,function()
if not g.Unloaded and E.mode=="Rest"and E.docked and not E.press and not E.near then
dZ"Tuck"end end)end
dZ=function(d0)
E.mode=d0
dY()
dt(true)
if d0=="Rest"then
d_()end
if ds and d0~="List"then
ds.Watch(false)end
dT()end
E.SetMode=dZ
local d0
local function d1(d2)
return ab(d2.X,d2.Y)-F.AbsolutePosition end
local function d2()
local d3=a("Frame",{Name="List",BackgroundTransparency=1,Visible=false,ZIndex=6},P)
local d4=a("TextButton",{Name="Head",Text="",AutoButtonColor=false,BackgroundTransparency=1,Size=d(1,0,0,z.ListHead),ZIndex=6},d3)
local d5=f(t(d4,{Text=y,TextSize=14,Position=b(18,2),Size=d(1,-52,1,0),ZIndex=7}),{TextColor3="TextPrimary"})
local d6,d7=cP(d4,7)
d6.Position=d(1,-22,.5,1)
for d8,d9 in ipairs(d7)do
f(d9,{BackgroundColor3="TextMuted"})end
local d8=a("ScrollingFrame",{Name="Rows",BackgroundTransparency=1,BorderSizePixel=0,ScrollBarThickness=0,ScrollingDirection=Enum.ScrollingDirection.Y,Position=b(0,z.ListHead),Size=d(1,0,1,-z.ListHead-z.ListFoot),CanvasSize=d(),ZIndex=6},d3)
local d9=a("Frame",{Name="Foot",BackgroundTransparency=1,AnchorPoint=ab(0,1),Position=d(0,0,1,-4),Size=d(1,0,0,26),ZIndex=6},d3)
f(a("Frame",{Name="Line",Position=b(18,-5),Size=d(1,-36,0,1),BackgroundTransparency=.86,BorderSizePixel=0,ZIndex=6},d9),{BackgroundColor3="Rim"})
local ea,eb=Q(d9)
ea.Position=d(0,23,.5,0)
local function ec(ed,ee,ef,eg,eh)
return f(t(d9,{TextSize=12,FontFace=eh,AnchorPoint=ab(ee,0),Position=ed,Size=d(0,56,1,0),TextXAlignment=ef,TextTruncate=aG.None,ZIndex=7}),{TextColor3=eg})end
local ed=ec(b(35,0),0,am.Left,"TextPrimary",a9)
local ee=ec(d(.5,14,0,0),.5,am.Center,"TextSecondary",at)
local ef=ec(d(1,-18,0,0),1,am.Right,"TextSecondary",at)
local eg={Frame=d3,Title=d5}
function eg.Refresh(eh,ei,ej)
eb(eh,ej)
local ek=av.Clock(os.clock()-av.SessionStart):gsub("^00:","")
for el,em in pairs{[ed]=ei.." ms",[ee]=(av.Fps>0 and av.Fps or"--").." fps",[ef]=ek}do
if el.Text~=em then
el.Text=em end end end
local eh={}
function eg.Fill()
for ei,ej in ipairs(u.Tabs)do
local ek=eh[ej]
if not ek then
ek={}
ek.Button=a("TextButton",{Name="Tab_"..ej.Name,Text="",AutoButtonColor=false,BackgroundTransparency=1,Size=d(1,0,0,z.ListRow),ZIndex=6},d8)
ek.Plate=f(a("Frame",{Position=b(9,1),Size=d(1,-18,1,-3),BorderSizePixel=0,BackgroundTransparency=1,ZIndex=6},ek.Button),{BackgroundColor3="LensTint"})
al(ek.Plate,9)
ek.Tile=bJ(ek.Button,6,24,24,7)
ek.Tile.Position=d(0,27,.5,0)
ek.Open=bm(ek.Plate,9,6,true)
local el=function()
return u.ActiveTab==ej and aK()or e.TextSecondary end
if ej.IconImage then
ek.Glyph=f(a("ImageLabel",{AnchorPoint=ab(.5,.5),Position=d(0,27,.5,0),Size=b(17,17),BackgroundTransparency=1,Image=ej.IconImage.Image,ImageRectOffset=ej.IconImage.ImageRectOffset,ImageRectSize=ej.IconImage.ImageRectSize,ScaleType=Enum.ScaleType.Fit,ZIndex=7},ek.Button),{ImageColor3=el})else
ek.Mark=f(a("Frame",{AnchorPoint=ab(.5,.5),Position=d(0,27,.5,0),Size=b(22,22),BackgroundTransparency=.9,BorderSizePixel=0,ZIndex=6},ek.Button),{BackgroundColor3="LensTint"})
al(ek.Mark,7)
ek.Glyph=f(t(ek.Button,{Text=c.Initial(ej.Name),TextSize=12,AnchorPoint=ab(.5,.5),Position=d(0,27,.5,0),Size=b(20,20),TextXAlignment=am.Center,ZIndex=7}),{TextColor3=el})end
ek.Label=f(t(ek.Button,{Text=ej.Name,FontFace=at,TextSize=g.IsMobile and 15 or 13,Position=b(47,0),Size=d(1,-63,1,0),ZIndex=7}),{FontFace=function()
return u.ActiveTab==ej and ax.Bold or ax.Medium end,TextColor3=function()
return u.ActiveTab==ej and e.TextPrimary or e.TextSecondary end})
function ek.Light(em)
if em then
ar"Hover"end
if u.ActiveTab==ej then
return end
ac(ek.Plate,em and h.Hover or h.Leave,{BackgroundTransparency=em and.92 or 1})end
ek.Button.MouseEnter:Connect(function()
if not dO then
ek.Light(true)end end)
ek.Button.MouseLeave:Connect(function()
if not dO then
ek.Light(false)end end)
function ek.Pick()
ej:Show()
g:Toggle(true)end
ek.Button.MouseButton1Click:Connect(ek.Pick)
eh[ej]=ek end
local el=u.ActiveTab==ej
ek.Button.Position=b(0,(ei-1)*z.ListRow)
ek.Plate.BackgroundTransparency=1
ek.Open.Visible,ek.Tile.Visible=el,el
if ek.Mark then
ek.Mark.Visible=not el end
ek.Label.FontFace=el and ax.Bold or ax.Medium
ek.Label.TextColor3=el and e.TextPrimary or e.TextSecondary
ek.Glyph[ej.IconImage and"ImageColor3"or"TextColor3"]=el and aK()or e.TextSecondary end
d8.CanvasSize=b(0,#u.Tabs*z.ListRow)end
d4.InputBegan:Connect(function(ei)
d0(ei)end)
d9.InputBegan:Connect(function(ei)
d0(ei)end)
d4.MouseButton1Click:Connect(function()
if not E.carried then
g:Toggle(true)end end)
local ei
function eg.Point(ej)
local ek=ej+F.AbsolutePosition-d8.AbsolutePosition
local el=ek.X>0 and ek.Y>0 and ek.X<d8.AbsoluteSize.X and ek.Y<d8.AbsoluteSize.Y
local em=el and u.Tabs[af((ek.Y+d8.CanvasPosition.Y)/z.ListRow)+1]
local en=em and eh[em]or nil
if en==ei then
return end
if ei then
ei.Light(false)end
if en then
en.Light(true)end
ei=en end
function eg.LetGo()
local ej=ei
if ej then
ej.Light(false)
ei=nil
ej.Pick()end end
local ej
function eg.Watch(ek)
if ej then
ej:Disconnect()end
ej=ek and aM.InputBegan:Connect(function(el)
if not aP(el)and el.UserInputType~=aC.MouseButton2 or dO or E.mode~="List"then
return end
local em=d1(el.Position)
if em.X<dJ[1]or em.X>dJ[3]or em.Y<dJ[2]or em.Y>dJ[4]then
dZ"Rest"end end)or nil end
return eg end
function E.OpenList()
if E.mode=="List"or E.mode=="Window"or E.mode=="Hidden"then
return end
if not ds then
ds=d2()
dm("List",ds.Frame,.94)end
ds.Fill()
local d3=dA(E.s)
local d4=ds.Frame
d4.Size=b(z.ListWidth,dG())
local d5=not E.docked or d3%2==1
d4.AnchorPoint=ab(if d3==n and E.docked then 1 elseif d5 then.5 else 0,if d3==k and E.docked then 1 elseif d5 and E.docked then 0 else.5)
d4.Position=ag(d4.AnchorPoint.X,d4.AnchorPoint.Y)
dW(dU)
E.near,dP=false,nil
ar"Open"
dZ"List"
task.defer(function()
if E.mode=="List"then
ds.Watch(true)end end)end
local function d3()
return ab((dH[1]+dH[3])/2,(dH[2]+dH[4])/2)end
local function d4()
local d5,d6=dA(E.sGoal)
aA.Pill=if E.docked then string.format("%s:%.4f",o[d5],d6/dx(d5))else string.format("Float:%.4f:%.4f",E.at.X/du.X,E.at.Y/du.Y)
bn()end
local d5={ab(1,0),ab(0,1),ab(-1,0),ab(0,-1)}
local function d6(d7,d8)
E.docked,E.pull,E.sSpeed=d7,0,0
if d7 then
E.s,E.sGoal=d8,d8 end
ar"Tick"
dZ"Drag"end
local function d7(d8)
if E.docked then
local d9,ea,eb=dB(d8)
if ea-z.Rest.Depth/2>z.Pull then
E.at=d8-dO.grab
d6(false)
return end
local ec=dC(d9-dO.lead,E.s)
local ed=dO.side~=eb
dO.side=eb
dQ(function()
E.pull=ad(0,ea-z.Rest.Depth/2)
if not ed then
E.s+=ec-E.sGoal end
E.sGoal=ec end)else
if dO.side then
dQ(function()
E.at=d8-dO.grab end)else
E.at=d8-dO.grab end
dO.side=dO.side or k
local d9,ea,eb=dB(d8)
if ea<z.Catch then
dO.lead,dO.side=0,eb
d6(true,d9)
return end end
dT()end
local function d8(d9)
if E.docked then
dQ(function()
E.pull=0 end)
local ea=d5[dA(E.s)]:Dot(d9)
local eb=dD(E.s+ae(ea*r,-520,520))
local ec=eb-E.s
E.glide=au.Glide
E.sSpeed,E.sGoal=0,eb
if ec*ea>0 then
local ed=ae(ah(ea/ec),1/r,math.sqrt(au.Move))
E.glide,E.sSpeed=ed*ed,ae(ea,-ah(ed*ec),ah(ed*ec))end
ar"ToggleOff"else
local ea=d9*r
if ea.Magnitude>260 then
ea=ea.Unit*260 end
E.at+=ea
dN()
E.at=ab((dJ[1]+dJ[3])/2,(dJ[2]+dJ[4])/2)
for eb=1,4 do
dI[eb]=eb%2==1 and d9.X or d9.Y end
local eb={dJ[2],du.X-dJ[3],du.Y-dJ[4],dJ[1]}
local ec=k
for ed=2,4 do
if eb[ed]<eb[ec]then
ec=ed end end
if eb[ec]<z.Magnet then
local ed=({E.at.X,E.at.Y,du.X-E.at.X,du.Y-E.at.Y})[ec]
d6(true,dD(dy(ec)+ae(ed,1,dx(ec)-1)))end end
d4()
dY()
dP=function()
if E.mode=="Drag"and not dO then
dZ"Rest"end end
dT()end
d0=function(d9)
if dO or E.mode=="Window"or E.mode=="Hidden"then
return end
local ea=E.mode=="List"
if d9.UserInputType==aC.MouseButton2 and not ea then
return E.OpenList()end
if not aP(d9)then
return end
local eb=d9.UserInputType==aC.Touch
local ec=d1(d9.Position)
dO={moved=false}
local ed=dO
E.press,E.carried=dO,false
E.sGoal,E.sSpeed=E.s,0
dT()
dW(dV)
if not ea then
dV=as(q,function()
if dO~=ed or ed.moved or g.Unloaded then
return end
E.OpenList()
ed.list=E.mode=="List"end)end
aT(d9,function(ee)
if dO~=ed or E.mode=="Window"or E.mode=="Hidden"then
return end
local ef=d1(ee)
if ed.list then
ed.moved=ed.moved or(ef-ec).Magnitude>10
if ed.moved then
ds.Point(ef)end
return end
if not ed.moved then
if(ef-ec).Magnitude<(eb and 10 or aa.TapSlop)then
return end
ed.moved,E.carried=true,true
ed.grab,ed.lead=ec-d3(),dC((dB(ec)),E.s)-E.s
if ea then
ed.grab,ed.lead=Vector2.zero,0 end
dZ"Drag"end
d7(ef)end,function(ee,ef)
if dO~=ed then
return end
dO,E.press=nil,nil
if g.Unloaded or E.mode=="Window"or E.mode=="Hidden"then
return end
if ed.list then
if not ef then
ds.LetGo()end elseif ed.moved then
d8(ee)else
dT()
if ef and E.mode=="Drag"then
d8(Vector2.zero)elseif not ea and not ef then
g:Toggle(true)end end end)end
dq.InputBegan:Connect(d0)
dq.MouseEnter:Connect(function()
if aM:GetLastInputType()==aC.Touch then
return end
E.near=true
if E.mode=="Tuck"then
dZ"Rest"else
dT()end end)
dq.MouseLeave:Connect(function()
if not E.near then
return end
E.near=false
dT()
if E.mode=="Rest"then
d_()end end)
av.OnTick(function()
if G.Visible and E.mode~="Window"and E.mode~="Drag"then
dt()end end)
local d9={}
local function ea(eb,ec)
for ed,ee in ipairs(d9)do
ee:Cancel()end
table.clear(d9)
for ed,ee in ipairs{{I,"BackgroundTransparency",0},{M,"Transparency",bF()},{L,"ImageTransparency",.8},{H,"ImageTransparency",e.ShadowTransparency}}do
local ef=1-(1-ee[3])*eb
if ec then
aj(d9,ac(ee[1],ec,{[ee[2]]=ef}))else
ee[1][ee[2]]=ef end end end
local function eb()
dN()
for ec=1,4 do
dH[ec],dI[ec]=dJ[ec],0 end
dK=dL
E:Render()end
local function ec()
dw()
local ed,ee,ef=tostring(aA.Pill):match"^(%a+):([%d%.]+):?([%d%.]*)$"
ee,ef=tonumber(ee),tonumber(ef)
if ed=="Float"and ee and ef then
E.docked,E.at=false,ab(ae(ee,0,1)*du.X,ae(ef,0,1)*du.Y)
E.s=dy(l)+du.Y/2 else
local eg=table.find(o,ed)or l
local eh=table.find(o,ed)and ee or(g.IsMobile and.38 or.46)
E.docked=true
E.s=dD(dy(eg)+ae(eh,.01,.99)*dx(eg))end
E.sGoal,E.sSpeed=E.s,0 end
function E:Cling(ed,ee)
dw()
local ef=ed==l and ee or du.Y-ee
self.docked=true
self.s=dD(dy(ed)+ae(ef,1,du.Y-1))
self.sGoal,self.sSpeed=self.s,0
d4()end
function E:Pour(ed)
dw()
dj()
self.opening=nil
if self.mode=="Hidden"then
self.mode="Window"
dY()
eb()
ea(0)
G.Visible=true end
ea(1,h.Press)
as(h.Press.Time,ed)end
function E:Shrink()
ea(1)
dZ"Drag"
dP=function()
if self.mode=="Drag"and not dO then
dZ"Rest"end end end
function E:Grow(ed)
dw()
dZ"Window"
dN()
local ee=dJ[3]-dJ[1]
self.opening=function(ef,eg,eh)
if eh-ef<ee*.8 then
return end
self.opening=nil
ed()
ea(0,h.Hover)
local ei=B
as(h.Hover.Time,function()
if ei~=B or self.mode~="Window"then
return end
self:Hide()end)end end
function E:Hide()
dW(dU)
dW(dV)
if ds then
ds.Watch(false)end
av.CountFrames("pill",false)
G.Visible=false
self.mode,self.opening,dP,self.near="Hidden",nil,nil,false end
function E:Beside(ed,ee)
return dA(self.sGoal)==ed and dJ[4]>du.Y-ee end
function E:Retitle()
Z.Text=y
if ds then
ds.Title.Text=y end
dj()
if self.mode~="Hidden"then
dY()
dT()end end
function E:Refit()
local ed,ee=dA(self.sGoal)
local ef=ee/ad(1,dx(ed))
local eg,eh=self.at and self.at.X/du.X,self.at and self.at.Y/du.Y
dw()
self.s=dD(dy(ed)+ef*dx(ed))
self.sGoal,self.sSpeed=self.s,0
if self.at then
self.at=ab(eg*du.X,eh*du.Y)end
if self.mode=="List"then
dZ"Rest"end
if self.mode~="Hidden"then
eb()end end
g:OnUnload(function()
dW(dU)
dW(dV)
if ds then
ds.Watch(false)end
F:Destroy()end)
s.ScreenGui:GetPropertyChangedSignal"DisplayOrder":Connect(function()
F.DisplayOrder=s.ScreenGui.DisplayOrder+1 end)
b_(F)
ec()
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
local H,I,J=v.Position,v.Size,bA.CurrentCamera and bA.CurrentCamera.ViewportSize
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
c_=function(n,o)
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
bt(w,12,40)
n:PlacePopup(w,o,8,v)
local x=aV(w,"search",nil,15,3)
if x then
x.Position=b(22,j/2)
f(x,{ImageColor3="TextMuted"})end
f(a("Frame",{Position=b(10,j),Size=d(1,-20,0,1),BackgroundTransparency=.82,BorderSizePixel=0,ZIndex=3},w),{BackgroundColor3="Rim"})
local y=f(a("TextBox",{Name="Search",BackgroundTransparency=1,Position=b(38,0),Size=d(1,-50,0,j),Text="",PlaceholderText="Search the menu",TextSize=14,TextXAlignment=am.Left,ClearTextOnFocus=false,ZIndex=3},w),{TextColor3="TextPrimary",PlaceholderColor3="TextMuted",FontFace=bc.Medium.FontFace})
a0(y)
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
local p=f(a("TextButton",{Name="Answer",Text=tostring(l),AutoButtonColor=false,BorderSizePixel=0,BackgroundTransparency=o,TextSize=13,TextTruncate=aG.AtEnd,ZIndex=3},k),{BackgroundColor3=m,FontFace=bc.Bold.FontFace,TextColor3=function()
return if m=="Accent"then aK()elseif m=="Danger"then(c.Luminance(e.Danger)>.45 and e.Ink or aq(1,1,1))else e.TextPrimary end})
al(p,9)
a0(p)
p.MouseEnter:Connect(function()
ac(p,h.Hover,{BackgroundTransparency=o-.08})end)
p.MouseLeave:Connect(function()
ac(p,h.Leave,{BackgroundTransparency=o})end)
return p end
cy=function(k)
local l=k.Window
function k:Ask(m,n)
local o=tostring(m.Description or m.Text or"")
local p=b8:GetTextSize(o,13*aZ(),aw.GothamMedium,ab((i-j*2)/ax.Room/1.05,2000))
local q=o~=""and math.ceil(p.Y*1.04)+4 or 0
local r=j+20+(q>0 and q+6 or 0)+16+32+j
local s=a("Frame",{Name="Dialog",Size=b(i,0),ClipsDescendants=true})
bt(s,14,40)
f(ao(s,{Name="Title",Text=tostring(m.Title or"Are you sure?"),TextSize=15,Position=b(j,j),Size=b(i-j*2,20),ZIndex=3}),{TextColor3="TextPrimary"})
f(ao(s,{Name="Description",Text=o,FontFace=at,TextSize=13,RichText=true,TextWrapped=true,TextTruncate=aG.None,TextYAlignment=Enum.TextYAlignment.Top,Position=b(j,j+26),Size=b(i-j*2,q),ZIndex=3}),{TextColor3="TextSecondary"})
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
local l={FontFace=at,TextWrapped=true,TextTruncate=aG.None,AutomaticSize=az.Y,Size=ag(1,0)}
local m={Primary="Accent",Destructive="Danger"}
local n={Title="FishyUI",IconSize=b(30,30),LoadingIconTweenTime=1,CurrentStep=0,TotalSteps=10,ShowSidebar=false,AutoResizeHeight=false,AlwaysOnTop=true,WindowWidth=450,WindowHeight=275,ContentWidth=450,SidebarWidth=250,IsError=false,Destroyed=false}
function g:CreateLoading(o)
if self.ActiveLoading then
warn"[FishyUI] there is a loading screen already"
return self.ActiveLoading end
c0(self)
local p=a2(n,o)
p.BaseWindowHeight,p.WindowErrorHeight=p.WindowHeight,p.WindowHeight
local q={Info=p,Window={}}
local r,s,t,u=c1(q,"Loading",c.Current.set.WindowCorner or self.CornerRadius,p.AlwaysOnTop)
p.ScreenGui=r
s.Position,s.Visible,u.Active,t.Scale=ag(.5,.5),true,true,.9
cy(q)
local function v(w,x,y)
return a("Frame",{Name=w,BackgroundTransparency=1,LayoutOrder=y,ZIndex=3},x)end
local function w(x,y,z,A)
local B,C=c.Picture(y)
return B and f(a("ImageLabel",{BackgroundTransparency=1,Image=B,ImageRectOffset=C,ImageRectSize=C and ab(aD,aD),ScaleType=Enum.ScaleType.Fit,AnchorPoint=ab(.5,.5),Position=ag(.5,.5),Size=z},x),{ImageColor3=function()
return A or C and e.Accent or aq(1,1,1)end})end
local x,y=v("TopBar",u),j
x.Active=true
x.InputBegan:Connect(function(z)
if not aP(z)then
return end
local A,B=z.Position,s.Position
aT(z,function(C)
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
return E,a7(E,C),function(F,G,H,I)
return f(ao(E,a2(l,{LayoutOrder=F,TextSize=G,TextXAlignment=D,FontFace=I or at})),{TextColor3=H})end end
local B,C,D=A(i,12,am.Center)
C.VerticalAlignment=Enum.VerticalAlignment.Center
local E=v("IconHolder",B,1)
E.Size=b(64,64)
local F,G=D(2,16,"TextPrimary",a9),D(3,13,"TextSecondary")
F.Visible,G.Visible=false,false
local H,I=v("Steps",B,4),aH()
local J,K=c.Bar(H,1,"TextMuted",I),c.Bar(H,2,"Accent",I)
local L=D(5,12,"TextMuted")
local M,N,O=A(i+j,8,am.Left)
M.Visible=false
O(1,16,"Danger",a9).Text="Error"
local P,Q=O(2,13,"TextSecondary"),v("Buttons",M,3)
Q.Size,Q.AutomaticSize=ag(1,0),az.Y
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
U=a("UIGradient",{Transparency=aS(0,0,.35,.1,.8,.85,1,.9)},f(a("UIStroke",{Thickness=4},V),{Color=function()
return T or e.Accent end}))end
local V=p.LoadingIconTweenTime
R=V>0 and ac(U,TweenInfo.new(V,Enum.EasingStyle.Linear,Enum.EasingDirection.Out,-1),{Rotation=360})end
c.Setters(p,{"LoadingIcon","LoadingIconColor","LoadingIconTweenTime"},S)
S()
local T=v("SideBar",u)
T.Visible=false
local U=a("Frame",{Position=b(0,8),Size=d(1,-8,1,-16)},T)
bI(U,10)
local V=f(a("ScrollingFrame",{BackgroundTransparency=1,BorderSizePixel=0,Size=ag(1,1),CanvasSize=d(),AutomaticCanvasSize=az.Y,ScrollBarThickness=2},U),{ScrollBarImageColor3="Rim"})
local W=ap(0,12)
a("UIPadding",{PaddingTop=W,PaddingBottom=W,PaddingLeft=W,PaddingRight=W},V)
a7(V,aa.ElementGap)
local X=b5(q)
local Y,Z=X.Scope,bx(q,X)
function X.Attach()end
Z.Frame,Z.Container,Z.BoxHolder,Z.Tab,p.Sidebar=V,V,V,Z,Z
Z.Elements,Z.DependencyBoxes,Z.DependencyGroupboxes,Z.Tabboxes={},{},{},{}
function Z:Resize()end
local function _()
p.CurrentStep=ae(p.CurrentStep,0,p.TotalSteps)
local di=H.Size.X.Offset//a6
J(0,di,di,di*a6,.78)
K(0,af(di*p.CurrentStep/ad(1,p.TotalSteps)+.5),di,di*a6,0)
L.Text=string.format("%d/%d",p.CurrentStep,p.TotalSteps)end
c.Setters(p,{"CurrentStep","TotalSteps"},_)
local function di(dj)
return dj.AbsoluteContentSize.Y/t.Scale end
function p:UpdateLayout()
if p.Destroyed then
return end
local dj=p.ShowSidebar
local dk=dj and p.ContentWidth or p.WindowWidth
local dl=dk-j*2
x.Size,M.Size=b(dk,i),b(dl,0)
if p.IsError then
p:RecalculateErrorHeight()end
local dm=p.IsError and p.WindowErrorHeight or p.WindowHeight
B.Size=b(dl,dm-i)
H.Size=b(ae(dl*.7//a6,1,aW)*a6,4)
_()
local dn,dp=cf(),ab(dk,dm)
if g.IsMobile and dn.X<dn.Y then
T.Position,T.Size=b(8,dm),b(dk-8,k)
if dj then
dp+=ab(0,k)end else
T.Position,T.Size=b(dk,0),b(p.SidebarWidth,dm)
if dj then
dp+=ab(p.SidebarWidth,0)end end
ac(t,h.Move,{Scale=ai(g.IsMobile and.8 or 1,dn.X*aa.ViewportFill/dp.X,dn.Y*aa.ViewportFill/dp.Y)*g.DPIScale})
ac(s,s.Size.X.Offset>0 and h.Move or h.Now,{Size=b(dp.X,dp.Y)})
if dj==not Y.hidden then
return end
Y.hidden=not dj
if dj then
T.Visible=true
X:Schedule()
cJ(Y)
X:CatchUp()else
as(h.Move.Time,function()
T.Visible=not Y.hidden end)end end
c.Setters(p,{"WindowHeight","WindowWidth","ContentWidth","SidebarWidth"},p.UpdateLayout)
function p:RecalculateLoadingHeight()
if p.AutoResizeHeight then
p.WindowHeight=ad(p.BaseWindowHeight,i+j*3+di(C))end end
function p:RecalculateErrorHeight()
p.WindowErrorHeight=i+j*2+di(N)end
local function dj(dk,dl)
dk.Text,dk.Visible=dl,dl~=""
p:RecalculateLoadingHeight()
p:UpdateLayout()end
function p:SetMessage(dk)
dj(F,dk)end
function p:SetDescription(dk)
dj(G,dk)end
function p:ShowSidebarPage(dk)
p.ShowSidebar=dk
p:UpdateLayout()end
function p:SetErrorMessage(dk)
dj(P,dk)end
function p:ShowErrorPage(dk)
p.IsError,B.Visible,M.Visible=dk,not dk,dk
p:ShowSidebarPage(p.ShowSidebar and not dk)end
function p:SetErrorButtons(dk)
Q:ClearAllChildren()
a("UIListLayout",{FillDirection=Enum.FillDirection.Horizontal,HorizontalAlignment=Enum.HorizontalAlignment.Right,Padding=ap(0,8),Wraps=true},Q)
for dl,dm in pairs(dk)do
local dn=dm.Variant or"Primary"
local dp=c.Answer(Q,dm.Title or dl,m[dn]or"LensTint",dn=="Ghost")
dp.Size=b(aI(dp.Text,13,aw.GothamBold)+30,30)
dp.MouseButton1Click:Connect(function()
ar"Press"
g:SafeCallback(dm.Callback,p)end)end
p:UpdateLayout()end
function p:Destroy()
if p.Destroyed then
return end
p.Destroyed,g.ActiveLoading=true,nil
q:ClosePopup()
if R then
R:Cancel()end
r:Destroy()
table.remove(bB,table.find(bB,Y))
task.defer(cG)
if not g.Toggled then
g:Toggle(true)end end
function p:Continue()
p:Destroy()end
if self.Toggled then
self:Toggle(false)end
self.ActiveLoading=p
b_(r)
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
aE.Release()end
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
br()
ce()
self:UpdateKeybindFrame()
local o=self.Window and self.Window._W
if o and o.Customizing then
o.Customizing.Refresh()end end
if b3()then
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
local v=p and p.Holder.Visible and cI(o)
self.ThemeMorph=bh.Heartbeat:Connect(function(w)
r+=w
if r>=j then
self.ThemeMorph:Disconnect()
self.ThemeMorph=nil
return n()end
if r-s<1/61 then
return end
s=r
local x=cz:GetValue(r/j,Enum.EasingStyle.Quint,Enum.EasingDirection.Out)
for y,z in pairs(l)do
local A=q[y]
if typeof(A)=="number"then
e[y]=A+(z-A)*x elseif A then
e[y]=A:Lerp(z,x)end end
for y,z in pairs(u)do
local A={}
for B=0,4 do
local C=B/4
A[B+1]=aJ(C,c.Sample(z.a.Stops,C):Lerp(c.Sample(z.b.Stops,C),x))end
c.Painted[y]={Sequence=aL(A),Color=z.b.Color,Stops=z.b.Stops,Angle=z.a.Angle+(z.b.Angle-z.a.Angle)*x}end
br(true,not(p and p.Holder.Visible),v and v())end)else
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
if not j and not rawget(aO,i)then
return i==c.DEFAULT_NAME end
if not self:_mayRestyle()then
return true end
local k=j and c.Copy(j.look)or{base=i,paint={},set={}}
k.name,k.mine=i,j~=nil
self.AccentGradient=nil
self:_showLook(k,cA)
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
br(true)
local m=self.Window and self.Window._W
if m and m.Customizing then
m.Customizing.Refresh()end end
function g:FactoryReset()
de()
cp()
self.AccentGradient=nil
self:_showLook({base=c.START,paint={},set={}},cA)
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
aE.Stop()
for j in pairs(table.clone(bY))do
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
table.clear(bg)
table.clear(a8)
if aY then
pcall(function()
aY:Destroy()end)end
if by then
pcall(function()
by:Destroy()end)end
for j,k in pairs(bO)do
pcall(function()
k:Destroy()end)
bO[j]=nil end
table.clear(self.Registry)
table.clear(bp)
table.clear(bV)
table.clear(bB)
table.clear(bq.Members)
table.clear(an.Bound)
table.clear(bj)
table.clear(ay.New)
table.clear(ay.Lists)end
((typeof(getgenv)=="function"and getgenv())or _G).Library=g
return g end
