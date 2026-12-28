-- Generated from src/ by tools/build.sh: edit src/, not this. To write a script with it, read API.md instead.
--[[
    FishyUI — liquid glass UI library by Fishy Studios
    Drop-in API replacement for deividcomsono/Obsidian

    Target : Roblox client, Luau, any executor. Also previews in Studio edit mode.
    Load   : loadstring(game:HttpGet("https://raw.githubusercontent.com/centvindisc-byte/FishyUI/main/Library.lua"))()
]]
local d,c,ag,ap,ab,aq,ad,ai,ae,af,ah,aj,an,at=UDim2.new,UDim2.fromOffset,UDim2.fromScale,UDim.new,Vector2.new,Color3.new,math.max,math.min,math.clamp,math.floor,math.abs,table.insert,Enum.TextXAlignment,task.delay
local function aH(i)
local j=game:GetService(i)
return typeof(cloneref)=="function"and cloneref(j)or j end
local bf=aH"GuiService"
local bH=aH"HttpService"
local aU=aH"Players"
local a5=aH"RunService"
local b_=aH"TextService"
local cr=aH"TweenService"
local aF=aH"UserInputService"
local bq=aH"Workspace"
local function aN(...)
local i,j={},{...}
for k=1,#j,2 do
aj(i,NumberSequenceKeypoint.new(j[k],j[k+1]))end
return NumberSequence.new(i)end
local bg=Font.fromEnum(Enum.Font.GothamBold)
local av=Font.new(bg.Family,Enum.FontWeight.Medium)
local bI=Font.fromEnum(Enum.Font.RobotoMono)
local aw={Bold=bg,Medium=av,Mono=bI,Room=1}
local aI={Dusk={"323337 292A2E 232427 B2B5C0 AAADB8 8C8F9A D6D9E4 0E0E11 9DB3E0 7B93C8 F4F5F9 A8ABB6 060609 F1F2F6 BABDC7 9497A2","0.04 0.88 0.72 0.97 0.94 0.62 0.62",Deep="191A1D",CardFill=.66,Calm=.6},Slate={"242933 1A1E26 14171E 96A4BC 92A0B8 74829C C8D6EE 06080C 86AAD2 6A8FBB F2F6FB 98A4B8 020408 EEF2F8 B0BACA 8893A6","0.04 0.88 0.72 0.97 0.94 0.62 0.62",Deep="0F1218",CardFill=.66,Calm=.6},Sand={"353332 2A2827 222120 BEB8B0 B6B0A8 98928A E6DFD6 100F0E D6BA96 BFA079 FAF7F3 B4AEA6 080706 F5F3F0 C5C0B9 A09A92","0.04 0.88 0.72 0.97 0.94 0.62 0.62",Deep="1B1A19",CardFill=.66,Calm=.6},Amethyst={"261642 0F091B 07030F E2D2FF E8E0FF C0A6F8 DECEFF 000000 CD91FF 9D5BFF FFFFFF B2A0CD 030108 F8F6FD C0B7D8 968BB4","0.3 0.66 0.5 0.9 0.94 0.72 0.55"},Glacier={"183250 0A1526 040712 CEEAFF DEF0FF 94C6F4 C8E6FF 000814 7CD0FF 3E96EE FFFFFF 9AB8D2 01040A F4FAFF B4CCE2 809AB4","0.44 0.46 0.34 0.82 0.93 0.66 0.62",Clear=.09},Sakura={"4E1E38 1C0A18 0B040C FFD8EA FFE4F0 F6A2CC FFD2E6 0A0006 FF8EC2 E85298 FFFFFF D6AAC0 080206 FFF7FB E6C0D2 B28A9E","0.3 0.62 0.48 0.9 0.94 0.72 0.55"},Aurora={"10423E 091822 0D0618 C6FFEC D6FFF2 96CEEE BEFAE4 000808 62F2C2 26C696 FFFFFF 9ACEC0 010606 F2FFFA B0DED0 7CAA9E","0.3 0.6 0.45 0.88 0.94 0.72 0.55",Clear=.09},Onyx={"24221F 131211 0A0A09 96886E D2C4AA 968468 ECD4A4 000000 EAC278 C69646 FCF6EA ACA292 000000 F6F1E8 C0B7A8 8A8276","0.04 0.9 0.7 1 0.95 0.6 0.35"},Frost={"FCFDFF EAEFF8 D6DEEE A0AECC FFFFFF CED8EC 2E4074 2E4074 4070F0 2852D6 FFFFFF 606A84 1E2848 161A28 465068 7A8498","0.16 0.3 0.42 0.78 0.95 0.93 0.72"},Neon={"240836 0D0419 04020C FF54CC FF8CDE 5CDEFF FF7ADE 000000 48ECFF FF48C0 FFFFFF CC98E0 961496 FFF4FC DEB6E8 A27AB2","0.2 0.42 0.08 1 0.95 0.58 0.62"},Ember={"522610 1F0E08 0C0604 FFD6B2 FFE4CC F0A064 FFD0A2 080200 FF9E4A E86A28 FFFAF4 D6B092 0A0402 FFF8F0 E8C4A8 B08A6E","0.28 0.62 0.5 0.88 0.94 0.72 0.55"},Midnight={"08080A 030304 000000 484854 787882 50505A FFFFFF FFFFFF 8EA2FF 6270F2 F2F2F8 8E8E98 000000 EEEEF4 A2A2AC 666670","0.02 1 0.25 1 0.965 0.95 0.3"},Smoke={"303036 151518 08080A ECECF2 F0F0F6 B2B2BE F0F0F8 000000 EEEEF6 AAAAB8 1C1C20 AAAAB2 000000 F8F8FA C0C0C6 8C8C94","0.34 0.6 0.55 0.88 0.94 0.72 0.55",Clear=.1}}
for i,j in pairs(aI)do
local k={"PaneTop PaneMid PaneBottom Rim EdgeMid EdgeLow LensTint Field Accent AccentDeep Knob Glyph Shadow TextPrimary TextSecondary TextMuted","PaneTransparency EdgeTransparency BorderTransparency SheenTransparency CardTransparency FieldTransparency ShadowTransparency"}
local l={Deep=j.Deep and Color3.fromHex(j.Deep),CardFill=j.CardFill,Calm=j.Calm,Clear=j.Clear}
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
j.WindowClear=j.Clear or ai(j.PaneTransparency*.5,.16)
j.Clear=nil
j.CardFill=j.CardFill or(k and.5 or.64)
j.Calm=j.Calm or 0
j.PopupClear=0 end
local f=table.clone(aI.Dusk)
local aJ="FishyUI"
local bJ=aJ.."/theme.txt"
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
local m=b.Luminance(j)>.4 and aq()or aq(1,1,1)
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
local o,p=aq(1,1,1),aq()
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
local q=o and f[o]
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
writefile(b.FILE,bH:JSONEncode{version=2,current=b.Encode(b.Current),mine=b.Current.mine==true,saved=i})end)end
function b.Load()
if typeof(readfile)~="function"or typeof(isfile)~="function"then
return nil end
local i
pcall(function()
if isfile(b.FILE)then
local j=bH:JSONDecode(readfile(b.FILE))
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
aj(b.Saved,{name=n,look=m})end end elseif isfile(bJ)then
local j=readfile(bJ)
if j~="Amethyst"and rawget(aI,j)then
i={base=j,paint={},set={}}end end end)
return i end
local bK={b.DEFAULT_NAME}
function b.Find(i)
for j,k in ipairs(b.Saved)do
if k.name==i then
return k,j end end
return nil end
function b.Relist()
table.clear(bK)
aj(bK,b.DEFAULT_NAME)
for i,j in ipairs(b.Saved)do
aj(bK,j.name)end end
setmetatable(aI,{__index=function(i,j)
if j==b.DEFAULT_NAME then
return f end
local k=b.Find(j)
return k and(b.Resolve(k.look))or nil end})
local function aC()
local i=f.Accent
local j=.3*i.R+.59*i.G+.11*i.B>.55
return j and f.Ink or aq(1,1,1)end
local function bL()
if b.Painted.Window then
return b.Painted.Window.Sequence end
local i=f.LensTint
local j=aq(i.R*.6,i.G*.6,i.B*.6)
local k=if f.PaneMid.G<.5 then ai(f.PaneTransparency,.3)*.9 else 0
return ColorSequence.new{ColorSequenceKeypoint.new(.0,f.PaneTop:Lerp(j,k)),ColorSequenceKeypoint.new(.5,f.PaneMid:Lerp(j,k)),ColorSequenceKeypoint.new(1.0,f.PaneBottom:Lerp(j,k))}end
local function cU()
return ColorSequence.new{ColorSequenceKeypoint.new(.00,b.Current.paint.Edge and f.EdgeMid or aq(1,1,1)),ColorSequenceKeypoint.new(.40,f.EdgeMid),ColorSequenceKeypoint.new(1.00,f.EdgeLow)}end
local function ct()
local i=f.SheenTransparency
return aN(0,i,.55,i+(1-i)*.65,1,1)end
local cu={GlassEdge="rbxassetid://108437916503362",GlassGlow="rbxassetid://99623734860368",Spark="rbxassetid://86707188750389"}
local function a6(i,j)
return TweenInfo.new(i,Enum.EasingStyle[j],Enum.EasingDirection.Out)end
local h={Now=a6(0,"Quad"),Press=a6(.1,"Quad"),Hover=a6(.18,"Quart"),Leave=a6(.32,"Quart"),Enter=a6(.26,"Quint"),Exit=a6(.16,"Quad"),Move=a6(.4,"Quint")}
local e={ViewportFill=.94,MinWindow=ab(600,400),FooterHeight=28,ResizeGrip=18,HeaderButton=32,HeaderButtons=3,SliceBaseRadius=18,GlowRingInset=28,SidebarWidth=208,SidebarInset=12,SidebarPad=4,BrandHeight=56,TabHeight=38,TabGap=4,TabRadius=10,IconX=12,IconSize=16,SubHeight=28,DrawerPadTop=2,DrawerPadBottom=6,BeadHeight=24,DragHold=.22,DragSlop=8,LiftScale=1.03,PageHeaderHeight=60,PagePadding=14,ColumnGap=12,CardPadding=12,CardRadius=12,ElementGap=8,RowHeight=30,Grip=72,TapSlop=6,PingGood=100,PingFair=200}
e.RailX=e.IconX+e.IconSize/2
e.LabelX=e.IconX+e.IconSize+12
e.HeaderReserve=14+e.HeaderButtons*e.HeaderButton+14
local as={Grip=1400,Quick=900,Move=520,Glide=150,Give=.9}
local bM={TabLens={Height=e.TabHeight,MaxStretch=22,StretchPerSpeed=.045,Squash=5,PressX=4,PressY=2,FlareRest=.62,FlarePeak=.24},Bead={Height=e.BeadHeight,MaxStretch=9,StretchPerSpeed=.035,Squash=1,PressX=0,PressY=0},Slot={Height=e.TabHeight,MaxStretch=12,StretchPerSpeed=.04,Squash=3,PressX=0,PressY=0},ListLens={Height=28,MaxStretch=10,StretchPerSpeed=.03,Squash=3,PressX=0,PressY=0}}
local aa={LocalPlayer=aU.LocalPlayer,IsMobile=aF.TouchEnabled and not aF.KeyboardEnabled,ScreenGui=nil,Window=nil,KeybindFrame=nil,Toggled=false,Unloaded=false,Options={},Toggles={},Labels={},Buttons={},DependencyBoxes={},Signals={},UnloadSignals={},Icons={},Themes=aI,ThemeOrder=bK,Theme=b.DEFAULT_NAME,StartTheme=b.START,Language="en",FontFamily="Gotham",AccentGradient=nil,Registry={},ActivityLog={},ActivityListeners={},CornerRadius=14,DPIScale=1,NotifySide="Right",ShowCustomCursor=true,Cursor="Default",CursorStyles={"Default"},ForceCheckbox=false,ShowToggleFrameInKeybinds=true,ToggleKeybind=Enum.KeyCode.RightControl,Scheme={BackgroundColor=f.PaneMid,MainColor=f.PaneTop,AccentColor=f.AccentDeep,OutlineColor=f.PaneTop,FontColor=f.TextPrimary,RedColor=f.Danger,DarkColor=f.PaneBottom,WhiteColor=aq(1,1,1),Font=bg}}
local br={TextButton={Text="",AutoButtonColor=false},TextLabel={BackgroundTransparency=1,TextSize=14,TextXAlignment=an.Left,TextTruncate=Enum.TextTruncate.AtEnd}}
for i,j in ipairs{"Frame","TextButton","ImageLabel","TextLabel","TextBox","ScrollingFrame"}do
local k=Instance.new(j)
k.BorderSizePixel=0
for l,m in pairs(br[j]or{})do
k[l]=m end
br[j]=k end
local function a(i,j,k)
local l=br[i]and br[i]:Clone()or Instance.new(i)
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
local function aQ()
return am.Get("TextSize",100)/100 end
local function a_(i)
local j=i.TextSize
a7[i]=j
if aQ()~=1 then
i.TextSize=j*aQ()end
return i end
function am.Apply()
local i=aQ()
for j,k in pairs(a7)do
if j.Parent==nil then
a7[j]=nil else
j.TextSize=k*i end end
for j,k in pairs(am.Bound)do
if j.Parent==nil then
am.Bound[j]=nil else
k(j)end end end
local ar
local function b0(i)
if typeof(i)=="function"then
return i()end
return f[i]end
local function cw(i)
for j,k in ipairs(i)do
local l=aa.Registry[k[1]]
k[3]=k[3]or l and l[k[2]]or k[1][k[2]]end
return function(j,k)
for l,m in ipairs(i)do
local n=m[3]
if typeof(n)~="number"then
n=b0(n)end
local o=1-(1-n)*j
if m[4]then
m[4]:Cancel()end
m[4]=k and ac(m[1],k,{[m[2]]=o})
if not k then
m[1][m[2]]=o end end end end
local bh={}
local a0=nil
local bN={}
local bi={Members={}}
local b1={bi}
local function cV(i)
local j={hidden=i,stale=false,Members={}}
aj(b1,j)
return j end
local function cx(i)
local j=bN[i]or bi
j.Members[i],bN[i],bh[i],aa.Registry[i]=nil,nil,nil,nil end
setmetatable(aa.Registry,{__newindex=function(i,j,k)
rawset(i,j,k)
bi.Members[j]=k end})
local b2,b3=0,false
local function cW()
local i=aa.Registry
for j in pairs(i)do
if j.Parent==nil then
cx(j)end end
for j in pairs(am.Bound)do
if j.Parent==nil then
am.Bound[j]=nil end end
for j in pairs(a7)do
if j.Parent==nil then
a7[j]=nil end end end
local function g(i,j)
local k=aa.Registry[i]
local l=bh[i]
if not k then
k={}
rawset(aa.Registry,i,k)
bN[i]=a0
local m=a0 or bi
m.Members[i]=k
b2+=1
if b2>=1000 and not b3 then
b3=true
task.defer(function()
b3,b2=false,0
if not aa.Unloaded then
cW()end end)end end
if not l then
l={}
bh[i]=l end
for m,n in pairs(j)do
local o=b0(n)
k[m]=n
l[m]=o
i[m]=o end
return i end
local function cy(i,j,k)
if not k and i.Parent==nil then
return cx(i)end
local l=bh[i]
if not l then
l={}
bh[i]=l end
for m,n in pairs(j)do
local o=b0(n)
if l[m]~=o or not(k or m=="Rotation")then
l[m]=o
i[m]=o end end end
local function bs(i,j,k)
for l,m in ipairs(b1)do
if m.hidden or(j and m~=bi)then
m.stale=true else
for n,o in pairs(m.Members)do
if not(k and k[n])then
cy(n,o,i)end end end end end
local function cz(i)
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
local function cX(i)
if not i.stale then
return end
i.stale=false
for j,k in pairs(i.Members)do
cy(j,k,false)end end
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
local function aV()
local i=b.Painted.Accent
return i and i.Sequence or ColorSequence.new(f.AccentDeep,f.Accent)end
local function cA()
local i=b.Painted.Toggles
return i and i.Sequence or aV()end
local function cY()
local i=b.Painted.Sliders
return i and i.Sequence or aV()end
local b4=ColorSequence.new(aq(1,1,1))
local function aR(i,j,k)
return{Color=function()
local l=b.Painted[i]
if l then
return l.Sequence end
return k and k()or b4 end,Rotation=function()
local l=b.Painted[i]
return l and l.Angle or j end}end
function aa:Log(i)
aj(self.ActivityLog,1,{time=os.date"%H:%M:%S",title=tostring(i)})
while#self.ActivityLog>20 do
table.remove(self.ActivityLog)end
for j,k in ipairs(self.ActivityListeners)do
self:SafeCallback(k)end end
local function b5()
local i=aa.Scheme
i.BackgroundColor=f.PaneMid
i.MainColor=f.PaneTop
i.AccentColor=f.AccentDeep
i.OutlineColor=f.PaneTop:Lerp(f.AccentDeep,.35)
i.FontColor=f.TextPrimary
i.DarkColor=f.PaneBottom end
local a8={Bold={FontFace=function()
return aw.Bold end},Medium={FontFace=function()
return aw.Medium end},Mono={FontFace=function()
return aw.Mono end}}
local function ao(i,j,k)
local l=br.TextLabel:Clone()
for m,n in pairs(j)do
if m~="FontFace"then
l[m]=n end end
local m=j.FontFace
g(l,a8[if m==bI then"Mono"elseif m==av then"Medium"else"Bold"])
if not k then
a_(l)end
l.Parent=i
return l end
local function az(i,j,k)
local l=b_:GetTextSize(i,j,k,ab(4000,200)).X
return math.ceil(l*aQ()*aw.Room)end
local function b6(i,j,k)
return math.ceil(b_:GetTextSize(i,j*aQ(),Enum.Font.GothamMedium,ab(k/aw.Room,4000)).Y)end
local function bO(i,j)
local k={}
for l,m in pairs(i)do
k[l]=m end
for l,m in pairs(j or{})do
k[l]=m end
return k end
local bt,bu
local function aS()
if bt then
return bt end
local i=aa.ScreenGui
local j=i and i.Parent and i.AbsoluteSize
if j and j.X>0 then
bt=j
return j end
local k=bq.CurrentCamera
return k and k.ViewportSize or ab(1280,720)end
local function cB()
local i=aa.ScreenGui
if not(i and i.Parent)then
return bf:GetGuiInset().Y end
bu=bu or ad(0,-i.AbsolutePosition.Y)
return bu end
local function b7()
local i=bq.CurrentCamera
return i and i.ViewportSize or ab(1280,720)end
local function cC(i)
if typeof(i)=="number"then
return"rbxassetid://"..i end
if typeof(i)=="string"then
if i:match"^rbxasset"or i:match"^https?://"then
return i end
if tonumber(i)then
return"rbxassetid://"..i end
return aa.Icons[i]end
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
local bP
do
local i={LeftShift="LShift",RightShift="RShift",LeftControl="LCtrl",RightControl="RCtrl",LeftAlt="LAlt",RightAlt="RAlt",LeftSuper="LCmd",RightSuper="RCmd",Return="Enter",Backspace="Back",CapsLock="Caps",Escape="Esc",PageUp="PgUp",PageDown="PgDn",MB1="MB1",MB2="MB2",MB3="MB3",Zero="0",One="1",Two="2",Three="3",Four="4",Five="5",Six="6",Seven="7",Eight="8",Nine="9"}
function bP(j)
if not j or j==""or j=="None"then
return"None"end
return i[j]or j end end
local function aK(i)
return i.UserInputType==Enum.UserInputType.MouseButton1 or i.UserInputType==Enum.UserInputType.Touch end
local bQ={}
local function aW(i,j,k)
local l=i.UserInputType==Enum.UserInputType.Touch
local m,n={os.clock()},{i.Position}
local o,p
local function q()
o:Disconnect()
p:Disconnect()
bQ[q]=nil end
bQ[q]=true
o=aF.InputChanged:Connect(function(r)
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
local function b8(i,j,k,l,m)
m=m or 0
i.InputBegan:Connect(function(n)
if not aK(n)then
return end
local o,p=0,0
local function q(r)
local s,t=i.AbsolutePosition,i.AbsoluteSize
local u=m*t.Y/ad(1,i.Size.Y.Offset)
return ae((r.X-o-s.X-u)/ad(1,t.X-u*2),0,1),ae((r.Y-p-s.Y-u)/ad(1,t.Y-u*2),0,1)end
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
aW(n,function(v)
k(q(v))end,l)end)end
local function c_()
local i,j=pcall(function()
return aH"Stats".Network.ServerStatsItem["Data Ping"]:GetValue()end)
if i and typeof(j)=="number"and j>0 then
return j end
local k=aU.LocalPlayer
if k then
local l,m=pcall(k.GetNetworkPing,k)
if l and typeof(m)=="number"and m>0 then
return m*1000 end end
return nil end
local function b9(i)
if aa.Unloaded then
return end
local j={}
if a5:IsStudio()and not a5:IsRunning()then
aj(j,aH"StarterGui")else
if typeof(gethui)=="function"then
local k,l=pcall(gethui)
if k and typeof(l)=="Instance"then
aj(j,l)end end
aj(j,aH"CoreGui")
if aU.LocalPlayer then
aj(j,aU.LocalPlayer:WaitForChild"PlayerGui")end end
for k,l in ipairs(j)do
if pcall(function()
i.Parent=l end)and i.Parent==l then
return end end end
function aa:GiveSignal(i)
if self.Unloaded then
i:Disconnect()else
aj(self.Signals,i)end
return i end
function aa:SafeCallback(i,...)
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
if aa.Unloaded then
return end
if ak.stepping then
i.Again=true
aj(ak.pending,i)elseif not i.Awake then
i.Awake=true
aj(ak.active,i)end
if ak.connection then
return end
ak.connection=a5.RenderStepped:Connect(function(j)
j=ai(j,.25)
local k=ai(j,1/20)
local l=ad(1,math.ceil(k*240))
local m=k/l
ak.frame+=1
ak.stepping=true
for n=1,2 do
for o,p in ipairs(ak.active)do
if(p.Late==true)==(n==2)then
local q=false
if p.Whole then
q=p:Step(j)else
for r=1,l do
q=p:Step(m)
if not q then
break end end end
if p.Render then
p:Render()end
p.Awake=q end end end
ak.stepping=false
local n={}
for o,p in ipairs(ak.active)do
if p.Awake then
aj(n,p)end end
for o,p in ipairs(ak.pending)do
if p.Again and not p.Awake then
p.Awake=true
aj(n,p)end
p.Again=nil end
ak.active=n
table.clear(ak.pending)
if#n==0 then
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
local function cD(i,j,k)
if typeof(k)=="number"then
i[j]=k else
g(i,{[j]=k})end end
local function bR(i,j,k,l)
local m=g(a("ImageLabel",{Name="GlassEdge",Size=ag(1,1),BackgroundTransparency=1,Image=cu.GlassEdge,ScaleType=Enum.ScaleType.Slice,SliceCenter=Rect.new(50,50,78,78),SliceScale=ad(j,1)/e.SliceBaseRadius,ZIndex=l or 1},i),{ImageColor3=function()
return b.Current.paint.Edge and aq(1,1,1)or f.Rim end})
cD(m,"ImageTransparency",k)
g(a("UIGradient",{Rotation=104,Transparency=aN(0,0,.50,.30,1,.08)},m),{Color=cU})
return m end
local function bj(i,j,k,l)
local m=g(a("ImageLabel",{Name="Shadow",AnchorPoint=ab(.5,.5),Position=ag(.5,.5),Size=d(1,j*2,1,j*2),BackgroundTransparency=1,Image=cu.GlassGlow,ScaleType=Enum.ScaleType.Slice,SliceCenter=Rect.new(50,50,78,78),SliceScale=j/e.GlowRingInset,ZIndex=l or 0},i),{ImageColor3="Shadow"})
cD(m,"ImageTransparency",k)
return m end
local function c0(i,j,k,l)
local m=g(a("Frame",{Name="Specular",AnchorPoint=ab(.5,0),Position=d(.5,0,0,1),Size=d(1,-j,0,1),BackgroundColor3=aq(1,1,1),ZIndex=l or 1},i),{BackgroundTransparency=function()
return 1-(1-k)*(1-f.Calm)end})
a("UIGradient",{Transparency=aN(0,1,.5,0,1,1)},m)
return m end
local function bw()
local i=f.PaneMid
return ae((i.R*.3+i.G*.6+i.B*.1-.35)/.3,0,1)end
local function a9(i)
local j,k=b.Painted.Popups,b.Painted.Window
if j then
return b.Sample(j.Stops,i)end
local l=if k and#k.Stops>1 then.3 else 1
local m=f.LensTint
local n=(1-bw())*(.2+.8*ae((ad(f.Rim.R,f.Rim.G,f.Rim.B)-.58)/.42,0,1))*(1-.7*f.Calm)
local o=aq(m.R*.54,m.G*.56,m.B*(.76-.2*f.Calm))
local p,q=f.PaneMid:Lerp(f.PaneTop,l):Lerp(o,.42*n),f.PaneMid:Lerp(o,.3*n)
local r=f.PaneMid:Lerp(f.PaneBottom,l):Lerp(o,.2*n):Lerp(f.AccentDeep,.08)
if i<.5 then
return p:Lerp(q,i*2)end
return q:Lerp(r,i*2-1)end
local function bS()
return ColorSequence.new{ColorSequenceKeypoint.new(0,a9(0)),ColorSequenceKeypoint.new(.5,a9(.5)),ColorSequenceKeypoint.new(1,a9(1))}end
local function ba()
local i,j=a9(.5),f.Accent
for k=1,20 do
if b.Contrast(j,i)>=b.READABLE then
break end
j=j:Lerp(f.TextPrimary,.1)end
return j end
local function bx()
return ad(0,f.BorderTransparency-.12)end
local function ca(i,j,k,l)
i.BackgroundColor3=aq(1,1,1)
g(i,{BackgroundTransparency=l and"WindowClear"or"PaneTransparency"})
local m=al(i,j)
local n=g(a("UIGradient",{Rotation=115},i),l and aR("Window",115,bL)or aR("Popups",90,bS))
if l then
g(n,{Transparency=function()
return aN(0,.05*(1-f.Calm),1,.08*(1-f.Calm))end})end
local o=g(am.Border(i),{Color="Rim",Transparency="BorderTransparency"})
a("UIGradient",{Rotation=110,Transparency=aN(0,0,.45,.72,1,.4)},o)
local p=c0(i,j*4,.35,k-1)
local q=bR(i,j,"EdgeTransparency",k)
return{Corner=m,Border=o,Specular=p,Edge=q}end
local function c1()
return 1-f.CardFill end
local function c2()
return b.Current.paint.Borders and.4 or.68+f.BorderTransparency*.3 end
local function cE(i)
return function()
return b.Painted[i]and aq(1,1,1)or f.Deep end end
local function cF()
return.5+.28*ad(bw(),f.Field.G)end
local function c3()
local i=not b.Painted.Window and ad(bw(),ae(f.Field.G*2-1,0,1))or 0
return f.Glyph:Lerp(f.Deep,.4*(1-i))end
local function by()
return if b.Current.paint.Borders then f.Rim else f.Rim:Lerp(f.LensTint,ad(bw(),.85))end
local function bk(i,j,k)
local l=ca(i,j,k)
g(i,{BackgroundTransparency="PopupClear"})
return l end
local a1,aX,bl,aL=1,2,3,4
local function bz(i,j)
local k={t=-1}
k.Clip=a("Frame",{Name="Join",BackgroundTransparency=1,ClipsDescendants=true,Visible=false,ZIndex=j},i)
k.Ring=a("Frame",{BackgroundTransparency=1,AnchorPoint=ab(.5,.5)},k.Clip)
local function l(m,n)
local o=a("Frame",{BackgroundTransparency=1,Position=c(n,n),Size=d(1,-n*2,1,-n*2),ZIndex=m},k.Ring)
a("UICorner",{CornerRadius=ap(.5,0)},o)
return a("UIStroke",{},o)end
k.GlassStroke,k.RimStroke=l(1,0),l(2,1)
g(k.RimStroke,{Color="Rim",Transparency=bx})
g(k.GlassStroke,{Color=function()
return a9(ad(0,k.t))end})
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
k.GlassStroke.Color=a9(B)end end
return k end
local function bT(i,j)
g(i,{BackgroundColor3=cE"Cards",BackgroundTransparency=c1})
am.Corner(i,j,"CardCorner",12)
g(a("UIGradient",{},i),aR("Cards",90))
return g(am.Border(i),{Color="Rim",Transparency=c2})end
local function a2(i,j,k)
local function l()
return not k and b.Painted.Fields end
g(i,{BackgroundColor3=function()
return l()and aq(1,1,1)or f.Field end,BackgroundTransparency=function()
if l()then
return.12 end
return ai(f.FieldTransparency,.5+.4*ad(bw(),f.Field.G))end})
am.Corner(i,j,"ButtonCorner",9)
local m=a("UIGradient",{Transparency=aN(0,0,1,.35),Rotation=90},i)
if not k then
g(m,aR("Fields",90))end
return g(am.Border(i,.78),{Color=by})end
local function cG(i,j,k,l)
local m=aa.Registry[i].BackgroundTransparency
local function n()
local o=m()
return k.Disabled and o+(1-o)*.5 or o end
g(i,{BackgroundTransparency=n})
return function()
l.TextTransparency=k.Disabled and.5 or 0
i.BackgroundTransparency,j.Transparency=n(),k.Disabled and.9 or.78 end end
local function cb(i,j,k,l)
local m=a("Frame",{Name="Fill",BackgroundColor3=aq(1,1,1),ZIndex=j},i)
g(a("UIGradient",{},m),{Color=k,Rotation=function()
local n=b.Painted[l]or b.Painted.Accent
return n and n.Angle or 0 end})
return m end
local function bU(i,j,k,l)
local m=g(a("Frame",{Name="Knob",AnchorPoint=ab(.5,.5),Size=c(j,j),ZIndex=l},i),{BackgroundColor3=function()
return(b.Current.paint.Knobs or f.Knob.G>.5)and f.Knob or aq(1,1,1)end})
if k then
al(m,k)end
g(a("UIStroke",{Transparency=.65},m),{Color=function()
return b.Current.paint.Knobs and b.Luminance(f.Knob)<.2 and aq(1,1,1)or f.Ink end})
return m end
local function cc()
if b.Painted.Tabs then
return.25 end
return if b.Painted.Accent or b.Painted.Window then.62 else.62+.04*math.ceil(ad(0,b.Luminance(f.Accent)-.5)*12.5)end
local function aY(i,j,k,l,m)
local n=g(a("Frame",{Name="Lens",AnchorPoint=ab(.5,.5),Position=ag(.5,.5),Size=ag(1,1),BackgroundColor3=aq(1,1,1),ZIndex=k},i),{BackgroundTransparency=cc})
al(n,j)
g(a("UIGradient",{Transparency=NumberSequence.new(0,m and 0 or.63)},n),aR("Tabs",0,aV))
if l then
g(a("UIStroke",{ApplyStrokeMode=Enum.ApplyStrokeMode.Border,Transparency=.6},n),{Color="Accent"})end
return n end
local function bm(i,j,k,l,m)
local n=a("Frame",{Name="Tile",AnchorPoint=ab(.5,.5),Size=c(k,l),BackgroundColor3=aq(1,1,1),ZIndex=j},i)
al(n,m or 8)
g(a("UIGradient",{Rotation=45},n),{Color=aV})
return n end
local function c4(i,j)
local k=ad(i.AbsoluteSize.X,i.AbsoluteSize.Y)
local l=g(a("Frame",{Name="Pulse",AnchorPoint=ab(.5,.5),Position=ag(.5,.5),Size=c(0,0),BackgroundTransparency=.72,ZIndex=j or 5},i),{BackgroundColor3="Accent"})
al(l,999)
ac(l,h.Move,{Size=c(k*1.3,k*1.3),BackgroundTransparency=1})
at(h.Move.Time,function()
l:Destroy()end)end
local function cd(i,j,k)
local l=a("TextButton",{Name=j,BackgroundTransparency=1,AnchorPoint=ab(1,0),Position=d(1,-e.PagePadding-k*e.HeaderButton,0,14),Size=c(e.HeaderButton,e.HeaderButton),ZIndex=20},i)
local m
local function n(o)
if not m then
m=g(a("Frame",{Name="Plate",AnchorPoint=ab(.5,.5),Position=ag(.5,.5),Size=d(1,-6,0,24),BackgroundTransparency=1,ZIndex=20},l),{BackgroundColor3="LensTint"})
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
local function c5(i,j)
local k=a("TextButton",{Name="Close",BackgroundTransparency=1,AnchorPoint=ab(1,0),Position=d(1,-12,0,10),Size=c(18,18),ZIndex=30},i)
local l=g(a("Frame",{Size=ag(1,1),BackgroundTransparency=.9,ZIndex=30},k),{BackgroundColor3="LensTint"})
al(l,6)
local m=g(a("Frame",{AnchorPoint=ab(.5,.5),Position=ag(.5,.5),Size=c(9,2),ZIndex=31},k),{BackgroundColor3="TextSecondary"})
al(m,1)
k.MouseEnter:Connect(function()
ac(l,h.Hover,{BackgroundTransparency=.76})
ac(m,h.Hover,{Size=c(11,2),BackgroundColor3=f.TextPrimary})
ar"Hover"end)
k.MouseLeave:Connect(function()
ac(l,h.Leave,{BackgroundTransparency=.9})
ac(m,h.Leave,{Size=c(9,2),BackgroundColor3=f.TextSecondary})end)
k.MouseButton1Click:Connect(function()
j:ClosePopup()end)
return k end
local function bn(i,j,k,l)
local m=k.Axis~="X"
local n,o=m and i.Position.X or i.Position.Y,m and i.Size.X or i.Size.Y
local p={Whole=true,Late=true,value=0,velocity=0,target=0,targetFn=nil,length=k.Height or k.Width,press=0,pressVelocity=0,pressTarget=0,holdUntil=0}
local function q()
if p.targetFn then
return p.targetFn()end
return p.target end
local r=aD()
local function s()
local t=ah(p.velocity)
local u=ai(k.MaxStretch,t*k.StretchPerSpeed)
local v=af(p.value-u*(p.velocity>=0 and.65 or.35)+.5)
u=af(u+.5)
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
self.value,self.velocity=ak.Solve(self.value,self.velocity,w,as.Move,as.Give,v)
self.press,self.pressVelocity=ak.Solve(self.press,self.pressVelocity,self.pressTarget,as.Quick,as.Give,v)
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
at(0,ax.Sort)end
local function cH(i,j)
local k=a("Frame",{Name="Chevron",AnchorPoint=ab(.5,.5),BackgroundTransparency=1,Size=c(10,10),ZIndex=j},i)
local l={}
for m,n in ipairs{45,-45}do
l[m]=a("Frame",{AnchorPoint=ab(.5,.5),Position=d(.5,0,.5,m==1 and-2 or 2),Size=c(6,1.5),Rotation=n,ZIndex=j},k)
ax.Add(l[m])end
return k,l end
local function c6(i,j)
local k=a("Frame",{Name="Check",AnchorPoint=ab(.5,.5),Position=ag(.5,.5),BackgroundTransparency=1,Size=c(12,12),ZIndex=j},i)
local l=g(a("Frame",{AnchorPoint=ab(.5,.5),Position=c(2.9,7.3),Size=c(0,2),Rotation=45,ZIndex=j},k),{BackgroundColor3=aC})
local m=g(a("Frame",{AnchorPoint=ab(.5,.5),Position=c(7.3,5.6),Size=c(0,2),Rotation=-50,ZIndex=j},k),{BackgroundColor3=aC})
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
at(.08,function()
if r==n then
ac(m,h.Exit,{Size=c(9,2)})end end)else
ac(m,h.Exit,{Size=c(0,2)})
ac(l,h.Exit,{Size=c(0,2)})end end
return k,o end
local au={SessionStart=os.clock(),Fps=0,Ping=nil,Region="--",Listeners={},Running=false}
function au.Strength(i)
if not i or i<=0 then
return 0 end
if i<=e.PingGood then
return 3 end
if i<=e.PingFair then
return 2 end
return 1 end
function au.StrengthColor(i)
if i>=3 then
return f.Accent end
if i==2 then
return f.Warning end
return f.Danger end
function au.Clock(i)
i=ad(0,af(i))
return string.format("%02d:%02d:%02d",af(i/3600),af(i%3600/60),i%60)end
function au.OnTick(i)
aj(au.Listeners,i)end
function au.Tell()
for i,j in ipairs(au.Listeners)do
aa:SafeCallback(j)end end
function au.Start()
if au.Running then
return end
au.Running=true
task.spawn(function()
local i=aU.LocalPlayer
if not i then
return end
local j,k=pcall(function()
return aH"LocalizationService":GetCountryRegionForPlayerAsync(i)end)
if j and typeof(k)=="string"and k~=""then
au.Region=k end end)
local function i()
au.Ping=c_()
au.Tell()end
local function j()
if aa.Unloaded then
return end
i()
au.Timer=at(1,j)end
task.defer(j)end
local ce,a3={},nil
function au.CountFrames(i,j)
ce[i]=j or nil
if next(ce)==nil then
if a3 then
a3:Disconnect()end
a3=nil elseif not a3 then
local k,l,m=0,0,.25
a3=a5.Heartbeat:Connect(function(n)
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
if a3 then
a3:Disconnect()end
a3=nil
if au.Timer then
task.cancel(au.Timer)end
au.Timer=nil end
local bA=aJ.."/setup.json"
local ay={TabOrder={},Folds={},FontFamily="Gotham",Pill=""}
local function bb()
if typeof(writefile)~="function"then
return end
pcall(function()
if typeof(isfolder)=="function"and typeof(makefolder)=="function"and not isfolder(aJ)then
makefolder(aJ)end
writefile(bA,bH:JSONEncode(ay))end)end
local function c7()
if typeof(readfile)~="function"or typeof(isfile)~="function"then
return end
pcall(function()
if not isfile(bA)then
return end
local i=bH:JSONDecode(readfile(bA))
if typeof(i)~="table"then
return end
for j,k in pairs(i)do
if typeof(k)==typeof(ay[j])then
ay[j]=k end end end)end
local function c8()
ay.FontFamily,ay.Pill,ay.SoundEnabled,ay.SoundVolume,ay.TabOrder,ay.Folds="Gotham","",true,.6,{},{}
if typeof(delfile)=="function"and typeof(isfile)=="function"then
pcall(function()
if isfile(bA)then
delfile(bA)end
if isfile(bJ)then
delfile(bJ)end end)else
bb()end end
function aa:SetLanguage()
return true end
function aa:T(i)
return i=="factory_reset"and"Factory Reset"or i end
local bB={{Name="Gotham",Font=Enum.Font.Gotham,Weights={400,500,700,900}},{Name="Builder",Font=Enum.Font.BuilderSans},{Name="Roboto",Font=Enum.Font.Roboto},{Name="Nunito",Font=Enum.Font.Nunito,Label=11},{Name="Ubuntu",Font=Enum.Font.Ubuntu},{Name="Source",Font=Enum.Font.SourceSans,Label=12},{Name="Titillium",Font=Enum.Font.TitilliumWeb,Label=12},{Name="Josefin",Font=Enum.Font.JosefinSans,Label=11},{Name="Oswald",Font=Enum.Font.Oswald,Label=12},{Name="Merriweather",Font=Enum.Font.Merriweather,Room=1.08},{Name="Fredoka",Font=Enum.Font.FredokaOne,Weights={400}},{Name="Mono",Font=Enum.Font.RobotoMono,Room=1.12}}
for i,j in ipairs(bB)do
j.Family=Font.fromEnum(j.Font).Family
j.Weights=j.Weights or{400,700}
b.Fonts[j.Name]=j end
local cf={[100]="Thin",[200]="ExtraLight",[300]="Light",[400]="Regular",[500]="Medium",[600]="SemiBold",[700]="Bold",[800]="ExtraBold",[900]="Heavy"}
local function bC(i,j)
return Font.new(i.Family,Enum.FontWeight[cf[ae(af(j/100+.5),1,9)*100]])end
local function c9(i)
if i.Learned then
return true end
local j,k=pcall(function()
return b_:GetFamilyInfoAsync(i.Family)end)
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
local function bV()
local i=b.Current
local j=b.Fonts[i.font or ay.FontFamily]or bB[1]
local k=i.set.Weight or 500
local l=ai(900,k+200)
local m=j.Name..k
aa.FontFamily=j.Name
if aw.Id==m then
return false end
aw.Id=m
aw.Bold,aw.Medium=bC(j,l),bC(j,k)
aw.Mono=if j.Name=="Mono"then aw.Bold else bI
aw.Room=(j.Room or 1)*(1+ad(0,l-700)/200*.08)
aa.Scheme.Font=aw.Bold
return true end
function aa:SetFontFamily(i)
local j=b.Current
if j.font and not self:_mayRestyle()then
return true end
ay.FontFamily=(b.Fonts[i]or bB[1]).Name
bb()
if j.font then
j.font=nil
b.Save()end
if bV()then
am.Apply()end
bs()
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
local F=l:ToLocal(aF:GetMouseLocation()).X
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
a("TextButton",{Name="Catcher",BackgroundTransparency=1,Size=ag(1,1),ZIndex=0},m)
a("Folder",{Name="PopupCatcher"},H)
m.AnchorPoint,m.ZIndex,m.ClipsDescendants=Vector2.zero,2,true
m.Parent=I
local M=bj(I,20,"ShadowTransparency",0)
M.AnchorPoint=Vector2.zero
local N=z and{bz(I,3),bz(I,3)}or{}
local O=aD()
local P,Q=t and 2 or 4,t and 4 or 2
local R,S=ad(1,ah(w[P]-A)),p
local T={F-E/2,A,F+E/2,A}
local U,V={0,0,0,0},{T[1],A,T[3],A}
local W=true
local X={Shell=H}
function X:Step(Y)
local Z=ah(T[P]-A)/R
V[P],V[Q]=W and w[P]or A,W and Z>.86 and w[Q]or A
local _=ae(if not W then Z*1.1-.25 elseif D then Z*1.1 else Z*1.25-.12,0,1)
if W then
_=D and _^.6 or _*_*(3-2*_)end
V[1]=F-E/2+(w[1]-F+E/2)*_
V[3]=F+E/2+(w[3]-F-E/2)*_
local aA=false
for aB=1,4 do
local aE=V[aB]-T[aB]
if ah(aE)>.12 or ah(U[aB])>3 then
T[aB],U[aB]=ak.Solve(T[aB],U[aB],V[aB],W and aB%2==0 and as.Move or as.Quick,1,Y)
aA=true else
T[aB],U[aB]=V[aB],0 end end
return aA and(W or ah(T[P]-A)>3)end
function X:Render()
local Y,Z=af(T[1]+.5),af(T[2]+.5)
local _,aA=ad(Y+2,af(T[3]+.5)),ad(Z+1,af(T[4]+.5))
local aB,aE=_-Y,aA-Z
local aG=ah((t and aA or Z)-A)
local aM=W and ai(28,aB*.34)*ae(1.3-2*aE/p,0,1)or 0
local aO=af(ai(ad(s,aM),aB/2,ad(aE,4))+.5)
local aP=z and af(aO*ae(1-aG/6,0,1)+.5)or 0
local aT=t and Z or Z-aP
O(m,"Position",c(Y+J,aT+K))
O(m,"Size",c(aB,aE+aP))
O(r,"CornerRadius",ap(0,aO))
local aZ=af(ae(1-ah(T[P]-A)/R,0,1)*18+.5)
O(L,"Position",c(0,w[2]-aT-B*aZ))
O(L,"Size",c(q and o or aB,S))
O(L,"Visible",aE>26)
O(M,"Position",c(Y-20+J,aT-20+K))
O(M,"Size",c(aB+40,aE+aP+40))
for a4,bc in ipairs(N)do
local bd=if a4==2 then y.X-_ else Y-x.X
local be=af(ae(ai(bd,aE*.5,k*(1-aG/4)),0,k)+.5)
bc.Place(O,t and bl or a1,(a4==2)~=t,be,Y+J,Z+K,_+J,aA+K,t and 4000 or aE+aP)end
if not W and not X.gone and ah(T[P]-A)<=3 then
X.gone=true
task.defer(function()
H:Destroy()
if aa.Unloaded or not n.Parent or n:FindFirstChildOfClass"UIScale"then
return end
local a4=a("UIScale",{Scale=1.025},n)
ac(a4,h.Move,{Scale=1})
at(h.Move.Time,function()
a4:Destroy()end)end)end end
function X.Fit(Y)
if Y==S then
return end
S=Y
if t then
w[2]=w[4]-S else
w[4]=w[2]+S end
R=ae(ah(w[P]-A),1,R)
ak.Wake(X)end
function X.Close()
W,m.Interactable=false,false
ak.Wake(X)end
X:Render()
ak.Wake(X)
return X end end
local aG,bD,aZ,bo,cI,cJ,aA,cg
do
local i="iVBORw0KGgoAAAANSUhEUgAABAAAAAEYBAMAAAAwjpnhAAAAG1BMVEX///////////////////////////////////8HBRbfAAAACXRSTlMAKFB9r+taqv8mVsscAAAcaUlEQVR42u1dPXPcRrY9AKmmI7vJQHa0DzMBxdA/wT/B8UbQBEOFJAPtWAHXYiDPMpCYPWqCITbZ2OvV5rIk59RXFTnBEPrYKlvBqCnZr5awDbygu9EXPRiSkvbVC3BPlaTRDNBfuH37nntvNwBGoxEEEsXbz/H7PoD5L/DbvQh5CiCQKI693x6YP3fNzaG51n5+HiF/acp4Zu59KFH88iV+vfMFfrv/OX5/RO4JJIo35NonpGz7+1tzz8sv8NsPX+LXb73flfl84Uv8+h1puzL//vIlfv27+f+8KeM7rw1N7n/Ic6DZYAFgAWCwADBYABgMBoPROD9AaDgm5biWAysAc4YHX/gSv/7jc/z+2PDSZ4bDWj45T+6134cR8n8Z7urz1GPz502E/IXhwPcNbz4m/DbwOOy3hHc/83iw/xvl8bb9T0g7Kcduav/ZBmAjkMECwGABYLAAMBgMBqNZfgDLH20s/LkXr6Yc9M4X+O17wmGPSRzbj5Nbnmzj2P809dgybfz8GanD5+AWlovD49m0jSBlpuTeecOv92mnSRv+1fD+sw3ARiCDBYDBAsBgAWAwGAxGs/wAln9Sf8D3hIsGJGa973HcZybv3HLcOZL37ue873u89iHh0Y89nqu8+9+QmL3ltD7/fenl9Nsyfib9+47EyZVpx5OG959tADYCGSwADBYABgsAg8FgMJrlB5gzPPQxyXn3Y+J2f/sPJrf8occzHxgO+oJwWspT52ti5ZRn+zw59PgsCMd+WbOHXnl10DJsLH3uc/z+lPD1fVJ3k/vPNgAbgQwWAAYLAIMFgMFgMBjN8gP4nPGxt0fd/mb3lz8l+e3HHk99bH6/4+W4/0zy6v14NuWxDzwui5oyvvX4scUFUi/No/c/0/bVceam9Z9tADYCGSwADBYABgsAg8FgMJrlB6Dn5f3Ly2/3c8gpz/X3nM8TDkrPvafxaHpGneXYNu/9ufkzK6ZOc9x9/k7rp5z8kbf//h7pI+XYTe4/2wBsBDJYABgsAAwWAAaDwWA0yw8wR/a9v/Ti1cfeeXr0vPwXJG7+xsulpzFoe6/dQ1+X8055bN25dqFXdt1+evrbQ+8sP//cvbCmrU3tP9sAbAQyWAAYLAAMFgAGg8FgNMsPQPPev4U7T+4F2QdPuaOfv055aUjO05vzeHJaw3mDmt9D8s69Z179LwjP9cu84J3JX/fePxvHf1Lzjr+m9p9tADYCGSwADBYABgsAg8FgMJrlBwi899/d9+LNlOs+IWfl7cOdcffkjHPyAu899995HHauJsf+Xg0Pfu7ltVfWMu9sv5+9c//pOXkXPL7c5P6zDcBGIIMFgMECwGABYDAYDEYz/QAK1fPzH3k81L5Pz+5RD2fw1JeGK//dy5m3efVPyD76hzX1Uj4czHh3H83lT0n7fiDv/rvr8XyF6vn+d0kdTe4/2wBsBDJYABgsAAwWAAaDwWA00w9wbN6P9y3c2fiPPa76xvDZO4TrWh7s55/freGyPxMO/Ii88/4ZaQPlqXM19aek3J+99/GlpC1PvDZa3v625rz+JvefbQA2AhksAAwWAAYLAIPBYDCa5wewPPMXkvNuuWpKeOYzwlN/IPnt/jv0Qo/bnhbLDma8n2+fNtKLy9+r2U8P0uYX5t/nXswepIy7mM4FaGL/2QZgI5DBAsBgAWCwADAYDAajmX4Aeg6ePUvugbfH3HJImvdel3d+l3DN0NsLb/mqPevumVe+5cnzpO7jGk79xIu5/+zlxd/zyg69WP63mH4nQBP7zzYAG4EMFgAGCwCDBYDBYDAYzfMDHHt72Z97+ef0d8slvyc8lvLZN+S8e1qG5bk23v2IxMPf1Jyb99iLx9PzDPdpBwgHp1z6qRdXD0m/7Dl5c9479prYf7YB2AhksAAwWAAYLAAMBoPBaJYfYK7mXfUvyBn4Kfk+RTWP/WXNeXtvzPf3yRn7d+Fy5S3nnSO5689r4uKUu77w9rTPezF3W/9bL/d+znvHXh2Xbnr/2QZgI5DBAsBgAWCwADAYDAajWX6AeRLbfl6TG3/f46D0jLv7hE9SjnqPxMSfeWfi75tr7B77O2SvuiJ1759SluXvT2e8Q8/W9fSUvfa0H03uP9sAbAQyWAAYLAAMFgAGg8FgNMsPQOPbL0gu+hyJZdPceMsv75D98288jhp4OfbPZuzDv1cT6647J4+CnqEPTMfE7Zn792e8/4/eQ7l1U/vPNgAbgQwWAAYLAIMFgMFgMBjN9ANQf4DNRX9qzsSn587TveePavLZQ8KjHxpO+v2MfHcbU39Yc/884bL++/vou/UsN35E8vRnvffvrfnuqXc+QJP7zzYAG4EMFgAGCwCDBYDBYDAYzfIDhF5M+njGO/AoB73v5dQfe7FwhWqcuu7d9ve9vezweLJ/Jj688uGV7b9b7wGJ1ytU3w0wT/jydw3vP9sAbAQyWAAYLAAMFgAGg8FgNMsPMF/DFe25+HXn2lNO/EvN/vSAvNvu6Zf49Z/kHXsK1f3pj8mf/RqOO0fi17QM+m69u6Revw4aU98nnN5/D2CT+882ABuBDBYABgsAgwWAwWAwGM3yA9iY+EvCh/3c+G9RjTtTruzz4NDLofc5qOWnD8hZeX83OesPPa5N75/3zu+/QM7YA6oxd8uL35L2+7F+G5f/oeH9ZxuAjUAGCwCDBYDBAsBgMBiMZvkBaGz5ey8f/iV5Px09D+9nw0lfkn/ve/ntc+S9efe8OLqC28P+xDsvP6w51y6oybu3mK/JnZ/33tt3z+PIdA//44b3n20ANgIZLAAMFgAGCwCDwWAwmuUH8PeX07ixf+68ve4t2eP+qGZ/vS2H5tfvexX78fjU47mhudeey3+ftIGeaQDC048Jx/7OO/+f5sS/8c7sb3L/2QZgI5DBAsBgAWCwADAYDAajWX6AeZKbrmoumPPOxT/28uK/q4l1W25613y+QPLn6f75fUzH4cu1ycu7rzvDz7ZvH9Xz9uYIP39EOLbv87C59U3uP9sAbAQyWAAYLAAMFgAGg8FgNMsPQHPj7bvujsk75uj+9pc1e9R9nmpz52ks3M+N9/nwI3JP6nHhlyQeTtuS1nDfhzUc+SmJx8/XtKPp/WcbgI1ABgsAgwWAwQLAYDAYjGb5Aea98+oUqjny9kz8CyT2TfPm7xLOmqKaGz9Hzqmb987he0HevXffe5ceCFd+a77zz8Xz4+j+2fl++22M/DnJk39Zc15f0/rPNgAbgQwWAAYLAIMFgMFgMBjN8gNcIDzXf7+dz0EfGK5p95q/Je+1u+PxUPruPHqvhT0nz49xBzNy5FOPH6ua32hM/rlp4y81+/ODGp7e1P6zDcBGIIMFgMECwGABYDAYDEaz/AD+u+hDbz+5fX/eY+8sPHpm/g/eu/Us6Jn5dz0eSnly3Tl6ATmnz56n9w+St3/s5fY/IvnuIcmz98/8V4QHz5MYfFP7zzYAG4EMFgAGCwCDBYDBYDAYzfIDXPgSv/7T5Lw/J3nvinDhl2R/+kMvt93msz8ke+OVx4ln7aNPCYdNPQ6sUN3/Tjn5vse1KY+ndRyTmD59D6CfD9Dk/rMNwEYggwWAwQLAYAFgMBgMBoPBYDQEQfmpmyXvXYr449S94vInr85V4AfUO6OOuhKrl4rYfKBX6ttEPPBKw+Bc3QC8C/WgTA3N9NfdwTnHVNdT7Z2I8QEPjgjAwnUcvG9Bqy3/XrEhARSHyXvce+7HP6OOup4sXAfw4469c6v8wV3ZkzhIILaQX6s2D+dpoNiauu7KH66VfxP0cZBUv+7n12oLrKlWbMia9tXdf17M25LXgZU4Oe0JifXF8svJNh3dln+vfjYILlVLXG1VbwSAFnCp0u2yN39aPHXkZ9QBrAPSv/Y6AHxmr+y4X5bLTkjgErABhGs71fGdMTBnU+zu4idplHtNmWqdqL15g7SNfCuB0LXGjEH4zeF7KwHrB+jIIq2rEVdatiUd9/yxtFYZ3SLFSuy1Uz8d7/lj6arf+yINYtqc8IapeBGITmn5hkShCuXVASzIAhe9azvA5MiNaFSMDZwf5DImKlgTspiQu0ULxeQI1c4BotuNvRqy8Xg8rj6FIdqLYRujqQGXQFcGXaeEg5phl4WyI0G/xaTSL4licqQQLH+oI0hEOBwijKfnmXsGladBBmkDxeFuRQIWJCYKqjhCQAWlBQBLsbcEHQ69KaFbIaLTG74gMflKFf1qHQDWcZhOd+Jg+/am7Z/AycAgRXlzvn0TFzs43E4DIjjF4fbtXnVqiNWtdnul69UxGAy8pTxLASD35mZcKAHRlkE7ni0A3V6Ew5sIb3Sn+rEDJOT/k6+2b/fHmJaVdxSADvIkq1MBHUx6qRm2/M846Gm4QRIbsjhMMFTk5nVMdmSugpMjfEqLKg42lVdHgCSrTFg72h3kvcqo976pTLt1s5rcrtQBLMg8iaY6+WMCZH82MtxB6maprTvKkKVhlCdIXN8ibWHspnRqdFoA0D51yIX+dbypJy5teOFfGwOegum1JSZJliL0a5kkHeRkmdBjMNh0c1f0+gbfxOcXABEVI2CoplWAzN2iPXJtd4O0IXGYANlNJ4ULMt8OMRpC3k7J9JTFYZLdVETcV7vdtRxQQXe1SzRnGAMiqujO7lZLBu2KkrENq9QBrGMkkFU7sYYddGOcYMF0VnQN4nLklAD2gFdAXLjBMWvrkIjtlQjFeKz8SSdWr5LBCwMAyAdZGgCIKipOBcjGqqALhqcCpTaydsdAuFaZjdsiwsiSGKHHQMRwc1dslWUFK/G5BWADPyVAdguXpgQgO/3+K9JYatlmOSTrGCHWM3vopqeQRQJkyq34V1rttgSggnbLiHqBWHcmRJ4462i1rf91XVp38jGkKmBB5gmQ+lIM0V4GrN4K2iXc4AcxCkBByFIAYqu/MxVQtXs4GPTH1QVzdau1tOLsmyKIgSirsfJ0dQNVlAuGbyYixuuxntnjo4p2jHI9LhvGKNNj0FkBdm0DO7Sg5fMKwKrMdwDgJA1u+DZa6jpSp+oiTOwgWT0kZJ4gyoE0QOYsvACvAGDPiXsEACNg6FZ+YNmoAIycqhYtFOODzbEzNIR0a2tGrch1jKYCXAKZXmYTxJgR/1qVwUp/C1jpb8nwqlsWIHrfxIAT2w4m2wmAQWXB1GzBt3A/6vejAAAUnVFJMNU6z2jN/2KkY3C7KsoZYozQkXqwojwRV2NEcA0UUWFX6d5mjUKvFwDRstOJ2oHdbtlC0/6LlwFoxYkaQpgd6Wcb4BUEMiAJYvK8A11MUX4hkI9fjxMgG7+emI6eINQqIJ8kIkLibLFBkg2G5aAbaRqOPJlakHmCGD4pUjhRZPkdE+h7tYFacpzYSf+GDC6RKkRklx5qGCy0tDVekqMCy7iiP96ozEoBFIhtyzVSdU7HBxRknljzWOAVwiUJhQQY6ukUwBHC7NYUHZ7hB+iUpmqWRstOpvsHibbyTQOXlgDRrtgxIQiv39syhEoBSPVllJLppYLYfyNT7cCtXWm0jOFWGCfbKM0da4shG25ITYJ1HcYHRurQK0PuO7sUoD52wjeo+GWqDlGip0MkWJBAsLZTim2HLD1by67a/BqAK5FdjDIlu+Y5hatRhQmkUy5IqE/OabIrKBl/hCLQzVOIITHJAWTqY2NTu6tPziMAIYCIrqdGrBda0B6alS2jbbN0tiFrFZTUxl5iL5N09Zx2QiawKtbei6FVAaRZHfyU6Ouym0YFlHVUV2htAUTZezhENbnJe71er2cHrgAu42ATF5GpchkmS0/oXA/XAGBXlfaoQhuTXq/XO0JLaysyerL6BBIE52ymRILlCEeGUCZIkGKwbUxLAHEOLJSKSYlzCYAol3GnxnEZr8cwFoF5DrvjI+PwGJ3eykL3Ss8kIgBx1SIqEMOqWK1utZgZK0BYvSSifMdelxm9KwvPriYKQOB/qqtUOeJBuRhrO1qcvkbGAGSeaEteGLU7ciXsWfp2GT/pD7dKXbSbQq8VtxUK51nsbiABLnYrjgFX0NnIESL/aznO/9ZcQsSEl11etlGD8ywtoa/Gy1H7y2ATQQcoSn/sYM84PM7wO2bmWWdKEK9FYS0ERdZJo2KJ9epUQDGyTRy566zXqDLJk4oCAJbajjGKXgwnACWhWnZ/z0ahWRCx2kJaQmF9Y9I+4hMn7kPbxB0cOl9GW+bI0rBNfRoFcB5drbVklgIjrTtlVq5mnRUznajF0I7Po1nCejVuzeuoOPjqHd3M2mbMq/PcrdSXSwHI0jC2KlZEzgwxKiCzFcdISlVsLGZRFW5bh7YAMkqtxYaUmVU7xDoM/Efd7/f7/Sjs9/v9vi09oKtvlRiKyAg4ACFPrPdnhxCSVGvjgjBFaVkP8WlEM5fU6ZEVwO7RQRLn3hhEdpAl0IveyS04XyqnqnGUfB0nGG5hKsrQ9S2YmoZ2YVzdQdcNYqY+iRPjDbBWlITME6T/5dYZaBPQGaOGJ5fXpVGc6DoGZYuCKjfcjIGli6W3XEFJYPhHICrqbL0aq8YNrfpYe4akx9k7GJXGW2CWr06AvDqXL/+BFN0C8Pp1AmSbnQhYsW1/ZXlgF6dHnjvIANyGKFshjJZR0jhNZC5MuChOxsmVdwgGrbbbbep3zLEMZGqKUIl2u92+dLo9tdRuy6Dd1n+3yiFRwaVYbJDVO4O0KjYEsa2cL8CyHaKK98o64rJFpo7QSFE2GAyU854n2MEasgQLOHGezBgQzsuVVTSKmeZJAKgwFlHhHGJZyQYTU0ppeouoqCjQqflbTA40wc92N8cKsWm7MgK32i77NMvnYgTNWJUKW+aJTSZ2EmRZChQJxCUMkLzDEhB4Ki/TXoR81tr4HhgiWNmSGJ19nbYCxLsGOOKchEky061JAuT4LAbEdechzLFciQlA5Y4FpGRl2cPKFl5ZfVuqXc0Gi9KMc0pBz8Re36UcYKV/w1csZKgnibZiq66IWgWQJ9Be8h0rU6aYwbYjgLtp/hUQFO+4BER5ipAGUZRc6S7KKQHIxr4FNi0dE4WlT44ALH1yhKClXJEACH8TSK2KLWCD3CLLjC9gIyCRR6uKcRmJqSMpW2TrCLp2ebLP9jK2tXtj5epxi0TmMiWvBovFWeaNxImS2opX9BmKKE+mJyiRP08PhHGCDEEbN0YJgO7iojZds7HR+gEQkD7NUAAjXImuBot2Wko6FeOKgOJEC+jZiQylEZh5xv2uQnuxxow8DwsYDBQGg8FAFfRak8Bxg4h0qWKL0q/auWFVgFksNN22qtiuwpkLvpZ17AXtdnul8jBkjtUbwBBYaoEqn9dYWsTrs0jAReCmKg6nbGXjDioc77XfaRqQecGIIgGwCSBciQHRXgR0YN/EkPcQ4zK2bZ+CWQpARFhaLOkRMudDdHYBhq8oM3pXFuBws6qzzo2s6uwvVdOqxORgk4SuRZQnVsVmpV9VGhY4LJ/XHmLY67SP2V9qTR1FORWsv07ITLTCGNmfAeBHMii3UyDfPqMnKgCy/lcJWV1kxUpAjeWgp09v0/3noPeVDpaMFfTSg2JysO3bo3m9DqIKoAOUSXAZJHa3PZGEArKdd3lcswUg643HlNW8CxG05lFGQt0tTLaTjIauMQJOFFDsOH4PVZqAeUL8BfY6q9uF77HRIzw+8rSx0oN4snk0OagMzO54fGYmnQsBRZ6ZMqIzVc96/R2xcaecD9mgP07DGFEx/mo78Y0qJ9LUdivtVKMADsZjS49LP5/odnsRmfLCxmuKDxIAYDB4L2tPBaZqgdSNyIKZcFlqu6otf61i3Zy2JqBzumvtoK9bMI+26mC2dWSDwV+RVBz2KhvjIoDs9nbi9+7MnpQhoAXPdC15cFLz3ZQAkB8Ge4DA4WBKa14kgXfi0xGeAsgT12w7BmKr3aapYmKj3W63L8UfqgFq3NYAsNrv9/v9r9GPvbZW5k15Yxldv+wijhdpP7WKdeaLZYERpQWXYn2dsGkAiqomEsFHnPsm2iB97/2PZZTpsnmIU0vP7BkL532KTx9RragETWKQfuzIKgAqh0bL6nXBLmcS6Ghba/k/IQA1KMnKJWeiW9nQrdXzRuqyAxsJIa6+oFTtq3+KAaD7p26H2BthnKUg6QxZGizHxq1nSjFzUxge/grU7CAKABLYwxrE1fcRAGuZOAurGl4x/K8yY203Nqx4RGVHTIA9nKE1p+UO6CCpKoAaWZLFmC5nIsJkPB4jjKl35T0FYNqv4QYg0KuMS/Jcbbn2Z0poz6v1/JI0rb1y9oatRWMVt8s1TESAxBA5CbcPES53Y9HdKL0IZoy0M995lyGQVRWAoUrh0nupgD29+IelRNUuPYUzEULblI+kSVZdKPOcF9rtNT2iNY8lCD3jE5bFmHKnFEApJ/KkzEfN1MW4g3x7MBikWBZr/xcawOaFblqFXSbpWJ6dqTCGCoEoh4gM1w6dhrOSq7nSstVhxp3ewRgKHYyGWL5SWncI2ytbbenSj0i2S1mHUZlEAWRKaLIUv98acKIWAGCtfGRJdenJTC0L9qu1ogxgjK33aWx0wTrwKaBEXNRJGs1iKaPKC3ZFiacVQKmfqFZS4YoRkyHCLZl/qACIM4lgmQ9OtnTcwjL2EAtk6NhAKRH7Uq3sjidjFQAoxuPJNTMRonywmegobFgmU2aGVI1L2nPLrRCkDoSeBaDCGNhNpvPuzm3QrgELMp/hA02nHlhRUtxBihUZbiEf6JQ1IQtjudSa1rSFQ3ymx3Tdcp5oWgGUqaoqpF/BTJIsBc72ugKhZ8j5j9wTANmhXhwAGKa4FOvdAaNy3oRXCyx3kK5GNlBKxb4U2cH2QAVAdDIYbJcDPEIGKB00K2vPNseqmBwMyNy0mXuuDgAxEmoBWFthFWfmiAR0ESUD+mklAfXkiNr99j97Ni113VkjIwz1AjQqKe5Pt6YWkXrBskm+HZf5OK0AgEyPAc0myDaVzdHbPSrG5/AGzQMFVvrAR33o/Cgz6Fci48cmW88yfKa/IVM6G24Fy3Z3gJ2e15fW1CdRsdByk3MGo9y7Hv+NSFmW6mp3fddK5jOnW9eXrm5ry+Mn6o2pUoACn8UJRIua2LUO0uRr3a0+Kq7uLI3W/pskoOI2vel2KY3yxjUAV8rEgABAtrlVuz1S1hpbFREdboU3rokNEjiR0woAuLm1dHW7OrJZv76ppwlApqTvtaw208lsSiZHXgrdVnjjjaSB4xMllwAELZoMQzTAx/RpLG9QNTMkee2narATJZe+OQ56slpHsFG5K0ujlavBojd5lrukb2mlN1Sz6/Z8un62Jr11Pfzm9fGiJLKYANmm3rlrB/jTdQDJ1/LfdWMiqa61Y+pStS5u1HgfszRa+ub1h53yEwK4SeouDqd1vxOxoRua187S2kQoq/s4bYllacZBPf05U6GsuFOce7vIT9VgNxUCGUhSB4C9QFbvGqLiPdfdCd2+gBYNcpnfJ5X2+CXWSuMRgqWWxGSnbDuNr6hU2/aySFBM7Voww628RSCULuM6S8PaMOpuimBJFskHCECA/wC6bX/X7/m3h4ut6R3D5/Q419QxvalaTOvhK9Sxe9bW6vpt2lNYbQFndGThOn7cgdhCr+bHK1HvtDGdOUqrLbLt/f9NAD7ogIipExneodrpOmpK6055aWlO5uA9+nbOtkw3ZDCzvOl2V7+ZOUoixgAMBoPBYLw7/hdvjxLdpBWLygAAAABJRU5ErkJggg=="
local j=aJ.."/sheet1.png"
local k,l,m
k,l,m,aG=1024,6,40,40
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
t=bD(r,s)end
if not t then
return end
local z=g(a("ImageLabel",{Name="Cells",BackgroundTransparency=1,Image=t,ScaleType=Enum.ScaleType.Tile,TileSize=ag(1/v,1/w),Size=ag(1,1),ZIndex=x},u),{ImageColor3=function()
return f.PaneMid:Lerp(f.Deep,.72)end})
if y then
al(z,y)end end
function aZ()
if p==nil then
p=bD(j,i)end
return p end
function bo(u,v)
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
return ab((w-1)*aG,l*m)end
function b.Initial(u)
return(u:match"^%s*([%z\1-\127\194-\244][\128-\191]*)"or"?"):upper()end
function b.ShowTab(u,v,w,x,y)
local z=x and x.IconImage
u(v,"Visible",z~=nil)
u(w,"Visible",z==nil)
if not z then
return u(w,"Text",b.Initial(x and x.Name or y))end
for A,B in ipairs{"Image","ImageRectOffset","ImageRectSize"}do
u(v,B,z[B])end end
local function u(v)
local w=b.Painted[v]or b.Painted.Accent
local x=w and w.Stops[#w.Stops].color or f.Accent
if.2126*x.R+.7152*x.G+.0722*x.B>.85 then
return f.Ink:Lerp(f.AccentDeep,.25)end
return aq(1,1,1):Lerp(x,f.Calm)end
function cI()
return u"Toggles"end
function cJ()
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
local E=aZ()
if not E then
return nil end
local F=g(a("ImageLabel",{Name="Pixels",BackgroundTransparency=1,Image=E,ImageRectOffset=ab(B,0),ImageRectSize=ab(z*m/A,m),Size=c(z,A),ZIndex=y},x),D)
a("UIGradient",{Transparency=C},F)
return F end
b.ENDS=aN(0,0,.28,1,.72,1,1,0)
function b.Faint(x)
return x+(1-x)*.4*(f.Calm or 0)end
function b.Lit(x,y)
return function()
if x.Disabled then
return ColorSequence.new(f.Glyph:Lerp(f.Deep,.35))end
if x.Risky then
return ColorSequence.new(f.Danger:Lerp(aq(),.28),f.Danger)end
return y()end end
function b.RiskyText()
return f.Danger:Lerp(f.TextPrimary,.3)end
local x=aN(0,.75,.5,.3,1,0)
function cg(y,z,A,B)
local C=aZ()
local D=g(a(C and"ImageLabel"or"Frame",{Name="Pixels",AnchorPoint=ab(0,.5),Position=d(0,3,.5,0),Size=d(1,-6,0,m/2),BackgroundTransparency=C and 1 or 0,ZIndex=z},y),{[C and"ImageColor3"or"BackgroundColor3"]=A})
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
if aa.Unloaded or b.Current.still or not self.showing then
return end
self.restAt=ad(self.restAt,os.clock()+J)
I()end
function G:Hold(J)
self.held=J and not b.Current.still
self.soft=true
if J then
self:Wake(0)end end
function G:Hover(J)
if J and aF:GetLastInputType()==Enum.UserInputType.Touch then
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
local cK,bE,ch
do
cK=aH"SoundService"
local i="rbxasset://sounds/electronicpingshort.wav"
local j=22050
ay.SoundEnabled=true
ay.SoundVolume=.6
local k={Hover={.11,.05,.05,2.6,{0,1175,1175,2,7,1,.5}},Tick={.17,.03,.035,2.3,{0,880,840,1,8,1,.35}},End={.22,.02,.08,.8,{0,220,165,2,22,1,.3}},Press={.42,.02,0,1.9,{0,587,540,1,18,1,.45},{0,294,280,2,24,.5,0}},ToggleOn={.29,.01,0,1.65,{0,587,587,2,26,.7,.3},{60,880,880,2,48,1,.1}},ToggleOff={.29,.01,0,1.12,{0,880,880,2,24,.7,.3},{60,587,580,2,44,1,.1}},Tab={.3,.02,0,.72,{0,700,1500,45,40,0,.9},{20,440,440,3,42,1,.1}},Open={.31,0,0,.95,{0,294,294,6,70,.7,.15},{45,440,440,6,80,.8,0},{95,587,587,6,110,1,0}},Close={.3,0,0,.66,{0,587,587,5,50,.8,.15},{45,440,440,5,60,.8,0},{95,294,290,5,90,1,0}},Lift={.22,.02,0,1.4,{0,440,587,4,24,1,.3}},Drop={.36,.02,0,1.0,{0,294,235,1,34,1,.5},{0,587,560,1,14,.4,.2}},Deploy={.28,0,0,1.35,{0,587,587,3,60,1,.2},{70,740,740,3,90,1,0}},Ask={.33,0,0,1.2,{0,587,587,5,110,1,.1},{0,880,880,5,90,.6,0}},Notify={.27,0,.15,1.2,{0,880,880,4,100,.8,.1},{90,1175,1175,4,160,1,0}},Success={.29,0,.15,1.3,{0,587,587,4,80,.7,.1},{80,880,880,4,90,.8,0},{160,1175,1175,4,170,1,0}},Warning={.26,0,.15,.9,{0,740,740,4,70,1,.1},{130,740,740,4,130,1,.1}},Error={.28,0,.15,.75,{0,440,440,4,80,.9,.2},{110,311,306,4,150,1,.1}}}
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
bE,m,n={},{},{}
local function o(p)
local q=bE[p]
if q and q.Parent then
return q end
local r=k[p]
local s=bD(aJ.."/s1_"..p..".wav",function()
return l(r)end)
local t=a("Sound",{Name="FishyUI_"..p,SoundId=s or i,RollOffMaxDistance=0},cK)
t:SetAttribute("Speed",s and 1 or r[4])
bE[p]=t
return t end
function ar(p,q)
if not aa.SoundEnabled or aa.Unloaded or aa.SoundVolume==0 then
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
t.Volume=r[1]*aa.SoundVolume*(1-r[2]*4*math.random())
t.PlaybackSpeed=t:GetAttribute"Speed"*(q or 1)*(1+r[2]*(math.random()*2-1))
t.TimePosition=0
t:Play()end)end
aa.SoundEnabled=true
aa.SoundVolume=.6
function aa:SetSoundEnabled(p)
self.SoundEnabled=p==true
ay.SoundEnabled=self.SoundEnabled
bb()end
function aa:SetSoundVolume(p)
self.SoundVolume=ae(tonumber(p)or.6,0,1)
ay.SoundVolume=self.SoundVolume
bb()end
function aa:PlaySound(p)
ar(p)end
function ch()
aa.SoundEnabled=ay.SoundEnabled~=false
aa.SoundVolume=tonumber(ay.SoundVolume)or.6 end end
local aT,bW,aM,bX,cL,cM
do
local i="iVBORw0KGgoAAAANSUhEUgAAAhwAAAAwAgMAAAAnYUuLAAAADFBMVEX////////////////1pQ5zAAAABHRSTlMAWqr/q1J2EgAABHBJREFUeNrtmLFv20YUxn9HMaJkDWYBB1DaoNKgpV3UApmtC9A/oEMSoJ08ZCjQRf+AIyZTt6p7Bi0BAmXJkG4xdDCQAt1YFOhSDQLaIiqQgYNS0Qql63BHi6I9KJabGKgfIPL4ESS/e+97794JLu3SNrKrt9LRlS9PYu/Milp3zUgMFjKP4f7Hn69N7GCg9cKMKlqP8tiWPjqnDzr9fr/f7wc5uDM3Z08/+lqHBvr723kOE4NjzxS7xe5GE9daa60nOVhrezuGprmppVjkME+/SZ9sTmrxBt6gbgalHH70mfHQ3nfwa9lASn8erGLV2ZXrW+YJH38jrdwzp4P0uiIBCtG2AjAeGEigEMG2WsU6IWJgxNuaNJNNeBys0IFmAFAJvRFAIQZoKsALzS+LLYBmeC5xyVtXAexEyQ5AaQwwrANEkKxizgIY+gAMH74cb8SjEjz72BkdA7sKoB4sXAB3BBD7aaXwDVZQxD6IGIh3AHjdntU34uHe/OKDm34KlKcm2oedFwB15UgR6FKWR13h+ugSlF4Bi5w8ixKETWFHrq+Potwri26qDxvtuRd2AFpGKQmwHYATAS1wAkigosAGa2nbIXiRFf1ofX/MVG+q28fyaAM4b+BpALRIGtUIlX2mBYsAVFrU1eorkwZULY9G9Yw6tfIQMYyMT2flvTbChiS7nIiUglitp9My7PXsrIpvwWNHSCM1eSyP0giSOqDRD+4pFOAr0C6gQcgTbvjk7rVvAFgcStEJ7KzuB+vz+LTYfQzgPIPGEJO2Ng8k9KZmyr4CbekWuwbLyHBZT9vd4iwVfW/vDHEpp/KgHpzMAwlw5ZR3tHLXw0bVVpLGcFxdn8dPs/Yt61ArD1oK9AsjgL2y8cMuwP2lLjUk/vJNEZFNnGn5WB7tWfEMdb0ZVuziOccJ6AD7iHlHsg8iAWhJ2Df1fd+mpTDlfKtb7KUti21OnDl0grfnUZnY6uHE6UqzizephTwHbwJQC2HX8HgOhQn2sGJNu9BUJlBbr4K4QB+4Yxxq5WGmOJIgcIdjHwnuK4BXfpqnSNAlbFFdFYiVhzuEsb8uD3E7FeHi0MqjFIFJ3Egetmc9JwH39W3A8SGSCnASWDhAI8q/dGoDNG3DrLduXITWWst7Zu22TZjCCylMoKZIWw/Tt0VQUxQUhcj0HwwCzsOy/UcltJko8UJEki4QlRF4hkeYxajFeLZ5rnS90dlZrNaIf+wy03rArI0WEFcBGiM4ugPAkyzG2OtfTUyJuHH3++om/sj3hZmL/ZUecLmwLDEx0PoHk6WteLO+sGX8nZzC4wCT/848t6dYYlv6yJaITfvT0/YNHbOnSVb3Ddy9dmIvgWtqyqb9qcsfTwD4LYs+NSnwGhh7j3589IuBv/rwAeSwBMZ1gN8fvnx83pvKZW5k95DH9TqLASLa/IvidPh2mhvw0Z/8dd3W65/tbiuDAUj1bv93EPI9/u9waf9r62g9uQAHtNbJBTg4FyQslzwuKI8AYt7/4aLYv/Gcw74ZhNS5AAAAAElFTkSuQmCC"
local j=aJ.."/symbols2.png"
local k={"keyboard","check","triangle-alert","circle-x","bell","info","search","grip","chevron-down","chevron-up"}
aT,bW=27,10
local l
local function m()
if l==nil then
l=bD(j,i)end
return l end
function aM(n,o,p,q,r)
local s,t
local u=table.find(k,o)
if u then
s,t=m(),ab((u-1)*aG,0)else
t=bo(o,p or"")
s=t and aZ()end
if not s then
return nil end
return a("ImageLabel",{Name="Icon",BackgroundTransparency=1,Image=s,ImageRectOffset=t,ImageRectSize=ab(aG,aG),ScaleType=Enum.ScaleType.Fit,AnchorPoint=ab(.5,.5),Size=c(q,q),ZIndex=r},n)end
function bX(n,o,p)
local q=aM(n,"chevron-down",nil,15,o)
if not q then
local r,s=cH(n,o)
r.Position,r.Rotation=d(1,-16,.5,0),90
for t,u in ipairs(s)do
g(u,{BackgroundColor3=p or"TextSecondary"})end
return function(t,u)
ac(r,u and h.Now or h.Move,{Rotation=t and-90 or 90})end,r,s,"BackgroundColor3"end
q.Position=d(1,-16,.5,0)
g(q,{ImageColor3=p or"TextSecondary"})
q.ScaleType=Enum.ScaleType.Stretch
local r,s=false,0
return function(t,u)
if t==r then
return end
r=t
s+=1
local v=s
local function w()
q.ImageRectOffset=ab((table.find(k,r and"chevron-up"or"chevron-down")-1)*aG,0)end
if u or not aa.Toggled then
return w()end
ac(q,h.Press,{Size=c(15,1)})
at(h.Press.Time,function()
w()
if v~=s then
return end
ac(q,h.Move,{Size=c(15,15)})end)end,q,{q},"ImageColor3"end
function cL(n,o)
local p=aM(n,"check",nil,14,o)
if not p then
local q,r=c6(n,o)
return r end
p.Position,p.ImageTransparency=ag(.5,.5),1
g(p,{ImageColor3=aC})
return function(q,r)
if r then
p.ImageTransparency=q and 0 or 1 else
ac(p,h.Hover,{ImageTransparency=q and 0 or 1})end end end
b.BAR_CELLS=aT
function b.Bar(n,o,p,q)
local r=m()
local s=a(r and"ImageLabel"or"Frame",{Name="Bar",BackgroundTransparency=1,ZIndex=o},n)
if r then
s.Image,s.ImageRectOffset=r,ab(0,aG)end
g(s,{[r and"ImageColor3"or"BackgroundColor3"]=p})
return function(t,u,v,w,x)
q(s,"Visible",u>0)
q(s,"Position",c(0,t))
q(s,"Size",c(u*(w+2)/v-2,4))
if r then
q(s,"ImageRectSize",ab((u*bW-2)*2,8))end
q(s,r and"ImageTransparency"or"BackgroundTransparency",x)end end
function cM(n,o,p)
local q,r=aT*bW,aD()
local s=a("Frame",{Name="Fuse",BackgroundTransparency=1,Size=c(q,4),ZIndex=p},n)
local t,u=b.Bar(s,p,"TextMuted",r),b.Bar(s,p,function()
return o end,r)
t(0,aT,aT,q-2,.78)
return s,function(v)
u(0,v,aT,q-2,0)end end end
local bF,aO,ci,cj,aE,bG,bc,ck,cl,cm,cn,cN
do
bF={}
aO={}
aO.__index=aO
local i={Frame=true,Card=true,Container=true,Instance=true,Holder=true,Page=true,Scroller=true,Button=true,Label=true}
function ci(j)
local k=setmetatable({W=j,Built=false,Queue={},Tracks={},Scope=cV(true)},aO)
k.Meta={__index=function(l,m)
if not i[m]or k.Built then
return nil end
k:Build()
return rawget(l,m)end}
return k end
function aO:Mount(j)
if self.Built then
local k=a0
a0=self.Scope
local l,m=pcall(j)
a0=k
if not l then
error(m,0)end
return end
aj(self.Queue,j)
if not self.Scope.hidden then
self:Schedule()end end
function aO:Schedule()
if self.Built or self.Scheduled then
return end
self.Scheduled=true
task.defer(function()
self.Scheduled=false
if not self.Scope.hidden and not aa.Unloaded then
self:Build()end end)end
function aO:Build()
if self.Built or aa.Unloaded then
return end
self.Built=true
local j,k=self.Queue,a0
self.Queue,self.Building=nil,true
a0=self.Scope
for l,m in ipairs(j)do
local n,o=xpcall(m,debug.traceback)
if not n then
warn("[FishyUI] could not build a control: "..tostring(o))end end
self.Attach()
a0,self.Building=k,false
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
if aa.Unloaded then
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
at(.12,function()
for w in pairs(l)do
k[w]=true end
l={}
m()end)end
l[s]=true elseif v>.01 then
aj(r,s.Read(s.Width))else
s.Width=t end end end
for s,t in ipairs(r)do
t()end end end
function aO:Track(n,o,p)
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
function aO:CatchUp()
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
function aO:Shown(n)
if self.Scope.hidden then
self.Waiting=self.Waiting or{}
aj(self.Waiting,n)else
task.defer(n)end end
function aO:Seen()
return self.Built and not self.Scope.hidden and self.W.Holder.Visible end
aE={}
aE.__index=function(n,o)
local p=aE[o]
if p~=nil then
return p end
local q=rawget(n,"Host")
if not i[o]or not q or q.Built then
return nil end
q:Build()
return rawget(n,o)end
function bG(n,o)
return setmetatable({W=n,Host=o,Order=0},aE)end
function aE:Mount(n)
self.Host:Mount(n)end
function aE:Control(n)
if self.W.Found and n.Type~="Label"and n.Type~="Stats"then
aj(self.W.Found,{n,self})end
return setmetatable(n,self.Host.Meta)end
function aE:NextOrder()
self.Order+=1
return self.Order end
function bc(n,o)
return a("UIListLayout",{Padding=ap(0,o),SortOrder=Enum.SortOrder.LayoutOrder,HorizontalAlignment=Enum.HorizontalAlignment.Center},n)end
function ck(n,o,p)
o.MouseEnter:Connect(function()
local q=p()
if q and q~=""then
n:ShowTooltip(o,q)end end)
o.MouseLeave:Connect(function()
n:HideTooltip(o)end)end
function cj(n,o,p,q,r)
local s,t=0,aD()
local function u()
if s==0 then
return end
local v,w=az(p.Text,13,Enum.Font.GothamMedium)*1.04+12,s
local x=r()
local y=v+x<=w
local z=af(y and ai(w-v,ad(x,w*.52,104))or w)
t(o,"Size",d(1,0,0,y and e.RowHeight or e.RowHeight+22))
t(p,"Size",y and d(1,-z-8,1,0)or d(1,0,0,18))
t(q,"AnchorPoint",ab(1,1))
t(q,"Position",ag(1,1))
t(q,"Size",d(0,z,0,e.RowHeight))
return z end
n.Host:Track(o,function(v)
s=v
return u end)
return u end
function cl(n,o,p)
local q=a("Frame",{Name="Row",BackgroundTransparency=1,Size=d(1,0,0,p and 22 or e.RowHeight),LayoutOrder=o})
local r=g(ao(q,{Name="Label",FontFace=av,TextSize=13,RichText=true,Size=d(1,-10,1,0),ZIndex=2}),{TextColor3="TextSecondary"})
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
if p then
q.Size=d(1,0,0,e.RowHeight)end
u=a("Frame",{Name="Accessories",BackgroundTransparency=1,AnchorPoint=ab(1,.5),Position=d(1,0,.5,0),Size=ag(0,1),AutomaticSize=Enum.AutomaticSize.X,ZIndex=3})
a("UIListLayout",{FillDirection=Enum.FillDirection.Horizontal,HorizontalAlignment=Enum.HorizontalAlignment.Right,VerticalAlignment=Enum.VerticalAlignment.Center,SortOrder=Enum.SortOrder.LayoutOrder,Padding=ap(0,5)},u)
if t then
t.AnchorPoint,t.Position=Vector2.zero,d()
t.Parent=u end
u.Parent=q
n.Host:Track(u,function(v)
return function()
r.Size=d(1,-v-6,1,0)end end)
return u end
return s end
function cm(n,o,p)
local function q()
return p().Strip()end
function n:AddKeyPicker(r,s)
bF.KeyPicker(o,q,n,r,s)
return n end
function n:AddColorPicker(r,s)
bF.ColorPicker(o,q,n,r,s)
return n end end
local function n(o,p,q)
local r=a("Frame",{Name="Header",BackgroundTransparency=1,Size=d(1,0,0,20),LayoutOrder=1},o)
local s=cC(q)
local t=not s and bo(q,p)
local u=13
if s or t then
local v=g(a("ImageLabel",{AnchorPoint=ab(0,.5),Position=d(0,0,.5,0),Size=c(16,16),BackgroundTransparency=1,Image=s or aZ(),ScaleType=Enum.ScaleType.Fit,ZIndex=3},r),{ImageColor3="Accent"})
if t then
v.ImageRectOffset,v.ImageRectSize=t,ab(aG,aG)end
u=24 else
local v=g(a("Frame",{AnchorPoint=ab(0,.5),Position=ag(0,.5),Size=c(4,13),ZIndex=3},r),{BackgroundColor3="Accent"})
al(v,2)end
local v=g(ao(r,{Text=p,TextSize=14,Position=c(u,0),Size=d(1,-u,1,0),ZIndex=3}),{TextColor3="TextPrimary"})
return r,v end
local function o(p,q,r)
local s=a("Frame",{Name=q,Size=d(1,0,0,0),AutomaticSize=Enum.AutomaticSize.Y,LayoutOrder=r},p)
bT(s,e.CardRadius)
a("UIPadding",{PaddingTop=ap(0,e.CardPadding),PaddingBottom=ap(0,e.CardPadding),PaddingLeft=ap(0,e.CardPadding),PaddingRight=ap(0,e.CardPadding)},s)
bc(s,9)
return s,s end
function cn(p,q,r,s,t,u,v,w,x)
local y=bG(p,q)
y.Name=s
local z,A,B=string.format("%s/%s/%s",p.Info.Title,tostring(q.Name),s),nil,nil
while q[z]do
z..="+"end
q[z]=true
y.Visible=v~=false
y.Collapsed=w==true
if ay.Folds[z]~=nil and not x then
y.Collapsed=ay.Folds[z]end
function y:SetCollapsed(C,D)
if self.Collapsed==(C==true)then
return end
self.Collapsed=C==true
if B then
B(D==true or not q:Seen())end end
function y:SetVisible(C)
self.Visible=C
if A then
A.Visible=C end end
q:Mount(function()
local C
A,C=o(nil,"Groupbox_"..s,u)
A.Visible=y.Visible
local D,E=n(C,s,t)
local F
if not x then
E.Size-=c(22,0)
local G
F,G=bX(D,3,"TextMuted")
G.Position=d(1,-7,.5,0)end
local G=a("Frame",{Name="Content",BackgroundTransparency=1,Size=d(1,0,0,0),AutomaticSize=Enum.AutomaticSize.Y,LayoutOrder=3},C)
bc(G,e.ElementGap)
y.Card,y.Frame=A,G
local H,I=G:FindFirstChildOfClass"UIListLayout",C:FindFirstChildOfClass"UIListLayout"
local J,K=0,nil
function B(L)
local M=y.Collapsed and 0 or 1
if F then
F(M==1,L)end
if not K then
I.Padding=ap()
a("UIPadding",{PaddingTop=ap(0,9)},G)
K=bv(as.Move,1,1-M,function(N)
G.Visible=N>0
G.ClipsDescendants=N<1
G.AutomaticSize=N<1 and Enum.AutomaticSize.None or Enum.AutomaticSize.Y
G.Size=d(1,0,0,N<1 and af(N*J+.5)or 0)end,.002)end
if L then
return K:Snap(M)end
G.Visible=true
J=H.AbsoluteContentSize.Y/p.Scale.Scale+9
K:Set(M)end
if y.Collapsed then
G.Visible=false end
if F then
F(not y.Collapsed,true)
local L=a("TextButton",{Name="Fold",BackgroundTransparency=1,Position=c(-e.CardPadding,-e.CardPadding),Size=d(1,e.CardPadding*2,1,e.CardPadding+6),ZIndex=4},D)
L.MouseButton1Click:Connect(function()
y:SetCollapsed(not y.Collapsed)
ay.Folds[z]=if y.Collapsed==(w==true)then nil else y.Collapsed
bb()
ar(y.Collapsed and"ToggleOff"or"ToggleOn")end)end
A.Parent=r()end)
return y end
function cN(p,q,r,s)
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
u=a("Frame",{Name="Segments",Size=d(1,0,0,e.RowHeight),LayoutOrder=1},v)
a2(u,9)
w=a("Frame",{Name="Lens",BackgroundTransparency=1,Position=d(0,0,0,3),Size=d(0,0,1,-6),ZIndex=3},u)
x=bn(w,aY(w,7,3,false,true),{Axis="X",Width=0,MaxStretch=16,StretchPerSpeed=.04,Squash=2,PressX=0,PressY=0})
t.Card=C
C.Parent=r()
q:Track(u,function(D)
y=D
return B end)end)
function t:AddTab(C)
local D=bG(p,q)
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
ac(F.Label,h.Hover,{TextColor3=F==D and f.TextPrimary or f.TextMuted})end end
A(false)end
aj(t.Tabs,D)
if not t.ActiveTab then
t.ActiveTab=D end
q:Mount(function()
local E=a("Frame",{Name="Tab_"..C,BackgroundTransparency=1,Size=d(1,0,0,0),AutomaticSize=Enum.AutomaticSize.Y,LayoutOrder=3,Visible=t.ActiveTab==D},v)
bc(E,e.ElementGap)
D.Frame=E
D.Button=a("TextButton",{Name=C,BackgroundTransparency=1,ZIndex=4},u)
D.Label=g(ao(D.Button,{Text=C,TextSize=12,TextXAlignment=an.Center,Position=c(4,0),Size=d(1,-8,1,0),ZIndex=5}),{TextColor3=function()
return t.ActiveTab==D and f.TextPrimary or f.TextMuted end})
D.Button.MouseButton1Click:Connect(function()
D:Show()end)
if not q.Building then
A(true)end end)
return D end
return t end
function aE:AddDependencyBox()
local p,q=self,self:NextOrder()
local r=bG(self.W,self.Host)
r.Dependencies,r.Within={},self
local s=nil
local t
self:Mount(function()
t=a("Frame",{Name="DependencyBox",BackgroundTransparency=1,Size=d(1,0,0,0),AutomaticSize=Enum.AutomaticSize.Y,LayoutOrder=q,Visible=s~=false},p.Frame)
bc(t,e.ElementGap)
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
aj(aa.DependencyBoxes,r)
return r end
function aa:UpdateDependencyBoxes()
if self._changed then
self._changed()end
for p,q in ipairs(self.DependencyBoxes)do
q:Update()end end
function aE:AddLabel(p,q)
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
w=g(ao(nil,{Name="Label",Text=t.Text,FontFace=av,TextSize=13,RichText=true,TextWrapped=true,TextTruncate=Enum.TextTruncate.None,TextYAlignment=Enum.TextYAlignment.Top,Size=d(1,0,0,0),AutomaticSize=Enum.AutomaticSize.Y,LineHeight=1.15,LayoutOrder=u}),{TextColor3="TextSecondary"})
t.Instance=w else
x=cl(self,u,true)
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
aa.Labels[r]=t end
return t end
function aE:AddStats(p,q)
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
I={Name=g(ao(E,{Name="Name",FontFace=av,TextSize=13}),{TextColor3="TextSecondary"}),Value=g(ao(E,{Name="Value",TextSize=13,TextXAlignment=an.Right,TextTruncate=Enum.TextTruncate.None}),{TextColor3="TextPrimary"})}
y[H]=I
return I end
local function H(I)
if I.Rest then
I.Rest(0,0,1,0,0)end
if I.Bar then
I.Bar(0,0,1,0,0)end end
local function I()
B=false
if not E or not E.Parent or aa.Unloaded then
return end
local J,K=0,s.Max or 0
if v.Text then
F=F or g(ao(E,{Name="Title",FontFace=av,TextSize=12,Size=d(1,0,0,16)}),{TextColor3="TextMuted"})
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
O.Bar=O.Bar or b.Bar(E,3,ba,D)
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
aa.Labels[r]=v end
return v end
local function p(q,r)
local s=a("Frame",{Name="Divider",BackgroundTransparency=1,Size=d(1,0,0,10),LayoutOrder=r},q)
for t=0,1 do
local u=g(a("Frame",{AnchorPoint=ab(t,.5),Position=d(t,0,.5,0),Size=d(.5,-9,0,1),BackgroundTransparency=.55},s),{BackgroundColor3="Rim"})
a("UIGradient",{Rotation=t==0 and 0 or 180,Transparency=aN(0,1,1,.3)},u)end
local t=g(a("Frame",{AnchorPoint=ab(.5,.5),Position=ag(.5,.5),Size=c(4,4),BackgroundTransparency=.15},s),{BackgroundColor3="Accent"})
al(t,1)end
function aE:AddDivider()
local q=self:NextOrder()
self:Mount(function()
p(self.Frame,q)end)end
local q=1.6
local r={}
b.Button=r
function r.Color(s)
if b.Painted.Buttons then
return aq(1,1,1)end
return s.Risky and not s.Disabled and f.Danger or f.LensTint end
function r.Clear(s)
if s.Disabled then
return.95 end
return b.Painted.Buttons and.15 or s.Risky and.82 or.83 end
function r.Rim(s)
return s.Disabled and.9 or s.Risky and.55 or.76 end
function r.Light(s)
return s.Risky and f.Danger or f.Accent end
function r.Text(s)
return s.Risky and b.RiskyText()or f.TextPrimary end
function aE:AddButton(s,t)
local u
if typeof(s)=="table"then
u=s elseif typeof(t)=="table"then
u=t else
u={Text=s,Func=t}end
local v,w=self.W,self.Host
local x=self:NextOrder()
local y
self:Mount(function()
y=a("Frame",{Name="Buttons",BackgroundTransparency=1,Size=d(1,0,0,e.RowHeight),LayoutOrder=x},self.Frame)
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
local L=g(a("TextButton",{Name="Button",LayoutOrder=F,ClipsDescendants=true,Visible=not A[E]}),{BackgroundColor3=function()
return r.Color(E)end,BackgroundTransparency=function()
return r.Clear(E)end})
am.Corner(L,9,"ButtonCorner",9)
g(a("UIGradient",{Transparency=aN(0,0,1,.2)},L),aR("Buttons",90))
H=g(am.Border(L),{Color=E.Risky and"Danger"or"Rim"})
G=g(ao(L,{Text=E.Text,TextSize=13,TextXAlignment=an.Center,Size=d(1,-12,1,0),Position=c(6,0),ZIndex=4}),{TextColor3=function()
return r.Text(E)end})
function J()
G.TextTransparency=E.Disabled and.55 or 0
H.Transparency=r.Rim(E)
ac(L,h.Now,{BackgroundColor3=r.Color(E),BackgroundTransparency=r.Clear(E)})end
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
ac(L,h.Hover,{BackgroundColor3=R and r.Light(E)or r.Color(E)})
ac(L,h.Hover,{BackgroundTransparency=R and 0 or r.Clear(E)-(O and.1 or 0)})
ac(G,h.Hover,{TextColor3=R and aC()or r.Text(E)})
if M then
M.ImageColor3=R and aC()or r.Light(E)end end
local R,S
local function T(U)
if not S then
if U==0 then
return end
local V=a("UIScale",{},L)
S=bv(as.Quick,as.Give,0,function(W)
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
ac(H,h.Leave,{Transparency=r.Rim(E),Color=E.Risky and f.Danger or f.Rim})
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
c4(L,3)
ar(E.Risky and"Close"or"Press")
if E.DoubleClick and not D.Confirm and not I then
local V={}
I=V
G.Text="Click again to confirm"
ac(G,h.Hover,{TextColor3=f.Warning})
R=R or g(a("Frame",{Name="Fuse",AnchorPoint=ab(.5,1),Position=d(.5,0,1,0),ZIndex=4},L),{BackgroundColor3="Warning"})
R.Size=d(1,0,0,2)
ac(R,TweenInfo.new(q,Enum.EasingStyle.Linear),{Size=d(0,0,0,2)})
at(q,function()
if I==V then
U()end end)
return end
if I then
U()end
if D.Confirm then
return v:Ask({Title=E.Text,Text=D.Confirm,Buttons={"Cancel",{Text=E.Text,Risky=E.Risky,Primary=true,Func=E.Func}}},L)end
aa:SafeCallback(E.Func)end)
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
local r=g(a("Frame",{Name="Switch",Size=c(i,j),LayoutOrder=1000,ZIndex=3}),{BackgroundColor3="Field",BackgroundTransparency=cF})
am.Corner(r,m,"SwitchCorner",m)
local s=g(a("UIStroke",{},r),{Color=by})
local t=bU(r,k,nil,6)
am.Corner(t,n,"SwitchCorner",m)
local u,v,w
local x=b.Lit(q,cA)
local function y()
u=cb(r,4,x,"Toggles")
v=u:FindFirstChildOfClass"UIGradient"
am.Corner(u,m,"SwitchCorner",m)
u.Size=ag(1,1)
u.BackgroundTransparency=1
w=cg(u,5,cI,.1)
w.from=64
w.Label.Size=c(20,20)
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
C(t,"Position",c(J,j/2))
C(t,"Size",c(G,H))end
local E=bv(as.Move,as.Give,z,function(E,F)
z,A=E,F
D()end,.002)
local F
local function G()
local H,I=q.Value,f.Knob
if not H then
I=c3()elseif not b.Current.paint.Knobs and f.Knob.G<=.5 then
I=aq(1,1,1)end
return I,q.Disabled and(H and.3 or.5)or 0 end
g(t,{BackgroundColor3=function()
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
t.BackgroundTransparency=N
if L then
w:Wake(1.2)end end end
function I.dim()
I.render(true)
if not u then
return end
v.Color=x()
ac(u,h.Now,{BackgroundTransparency=H()})end
function I.press(K)
if not F then
if K==0 then
return end
F=bv(as.Quick,as.Give,0,function(L)
if L==B then
return end
B=L
D()end,.002)end
F:Set(K)end
function I.hold(K,L,M)
local N=(K.Position.X-r.AbsolutePosition.X)/L
local O,P,Q,R=K.Position,nil,i-j,nil
I.press(1)
aW(K,function(S)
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
a2(s,7,true)
local t=b.Lit(r,cA)
local u=cb(s,4,t,"Toggles")
u.AnchorPoint,u.Position=ab(.5,.5),ag(.5,.5)
am.Corner(u,7,"ButtonCorner",9)
local v=u:FindFirstChildOfClass"UIGradient"
local function w()
return r.Value and(r.Disabled and.6 or 0)or 1 end
local function x()
return ag(r.Value and 1 or.6,r.Value and 1 or.6)end
local y=cL(s,5)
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
z.render(true)
ac(u,h.Now,{BackgroundTransparency=w()})end
q.SetControl(s,20)
return z end
function aE:AddToggle(q,r)
r=r or{}
local s,t=self.W,self.Host
local u=self:Control{Type="Toggle",Value=r.Default==true,Text=r.Text or tostring(q),Risky=r.Risky==true,Disabled=r.Disabled==true,Tooltip=r.Tooltip,Callback=r.Callback,Changed=nil}
local v=r.Checkbox==true or aa.ForceCheckbox
local w,x=self:NextOrder(),r.Visible~=false
u.Visible=x
local y,z
local function A()
if u.Risky then
return b.RiskyText()end
return u.Value and f.TextPrimary or f.TextSecondary end
local function B()
y.Label.TextTransparency=u.Disabled and.5 or 0
z.dim()end
self:Mount(function()
y=cl(self,w)
y.Label.Text=u.Text
g(y.Label,{TextColor3=A})
z=if v then p(y,u)else o(y,u)
local C=g(a("TextButton",{Name="Hitbox",AnchorPoint=ab(.5,.5),Position=ag(.5,.5),Size=d(1,8,1,6),BackgroundTransparency=1,ZIndex=1},y.Row),{BackgroundColor3="LensTint"})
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
if F==u.Value or u.Disabled then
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
aa:SafeCallback(u.Callback,u.Value)
aa:SafeCallback(u.Changed,u.Value)
aa:UpdateDependencyBoxes()
if u._synced then
aa:UpdateKeybindFrame()end end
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
aa.Toggles[q]=u end
return u end
function aE:AddCheckbox(q,r)
return self:AddToggle(q,bO(r or{},{Checkbox=true}))end end
local bY
do
local function i()
return am.Get("SliderHeight",20)end
local function j()
return af(i()/2)end
function bY(k)
k.CornerRadius=ap(0,af(i()*.35+.5))end
local function k(l)
l.CornerRadius=ap(0,af(i()*.2+.5))end
local function l(m,n,o,p,q)
local r,s=m.W,m.Host
local t=n.Compact
local u=a("Frame",{Name="Slider",BackgroundTransparency=1,LayoutOrder=p})
local v,w=i(),j()
local x,y,z=0,0,0
local function A()
z=ad(az(q(n.Min),12,Enum.Font.GothamBold),az(q(n.Max),12,Enum.Font.GothamBold))+14
if not t then
return end
x=ad(62,az(n.Text,13,Enum.Font.GothamMedium)+10)
y=ad(46,z)end
A()
local B=g(ao(u,{Name="Label",Text=n.Text,FontFace=av,TextSize=13,Size=t and d(0,x,1,0)or d(1,-z,0,18),ZIndex=2}),{TextColor3="TextSecondary"})
local C=g(ao(u,{Name="Value",TextSize=12,FontFace=bg,TextTruncate=Enum.TextTruncate.None,TextXAlignment=an.Right,AnchorPoint=ab(1,t and.5 or 0),Position=t and d(1,0,.5,0)or d(1,0,0,0),ZIndex=2}),{TextColor3="TextPrimary"})
local D=g(a("Frame",{Name="Tube",AnchorPoint=ab(0,t and.5 or 1),Position=t and d(0,x,.5,0)or d(0,0,1,0),Size=d(1,-x-y,0,v),ZIndex=2},u),{BackgroundColor3="Field",BackgroundTransparency=cF})
am.Bind(a("UICorner",{},D),bY)
g(a("UIStroke",{Transparency=.78},D),{Color=by})
local E=b.Lit(n,cY)
local F=cb(D,3,E,"Sliders")
am.Bind(a("UICorner",{},F),bY)
local G=cg(F,4,cJ,.1)
local H=bU(D,v-4,nil,6)
am.Bind(a("UICorner",{},H),k)
local I,J
local K=aD()
local L={}
local function M()
local N=n.Max-n.Min
local O=n.Rounding==0 and N>=2 and N<=12 and af(N-1)or 0
for P=1,ad(O,#L)do
local Q=L[P]
if not Q then
Q={Frame=a("Frame",{AnchorPoint=ab(.5,.5),Size=c(2,6),ZIndex=5},D)}
al(Q.Frame,1)
g(Q.Frame,{BackgroundColor3=function()
return Q.Lit and f.Knob or f.Glyph end})
L[P]=Q end
Q.Pct=P/N
if P<=O then
K(Q.Frame,"Position",d(Q.Pct,(w+4)*(.5-Q.Pct),.5,0))end
if O<#L then
K(Q.Frame,"Visible",P<=O)end end end
M()
local N,O
local function P(Q)
if Q==N then
return end
N=Q
O=az(Q,12,Enum.Font.GothamBold)+4
local R,S=Q:match"^([%d%.,%-]+)([^%d<>&]+)$"
K(C,"RichText",R~=nil)
C.Text=if R then R..'<font transparency="0.35">'..S.."</font>"else Q
K(C,"Size",c(O,18))
if I then
I.Text=Q
K(I,"Size",c(O+12,20))end end
local function Q(R)
if not I then
if not R then
return end
I=g(ao(D,{Name="Bubble",Text=N,TextSize=11,TextTruncate=Enum.TextTruncate.None,TextXAlignment=an.Center,AnchorPoint=ab(.5,1),Size=c(O+12,20),BackgroundTransparency=0,ZIndex=8}),{BackgroundColor3="Accent",TextColor3=aC})
al(I,6)
J=a("UIScale",{Scale=0},I)end
ac(J,R and h.Enter or h.Exit,{Scale=R and 1 or 0})end
local R=a("TextButton",{Name="Hitbox",BackgroundTransparency=1,Position=c(0,-4),Size=d(1,0,1,8),ZIndex=10},D)
local S=aD()
local T,U=false,false
local V,W
local X,Y=0,0
local Z=0
local _,aB=0,0
local aP,a4=0,0
local bd,be=0,0
local bp=0
local function bZ()
local co=w+4
local cp=af(co*(1-X)+.5)
K(F,"Size",d(X,cp,1,0))
G:Fit(X*bp+cp,v)
local cq=ai(4,ah(Y)/160)
local cO=(X>.5 and 1 or-1)*bd-math.sign(Y)*cq/2
K(H,"Position",d(X,cp-co/2+cO,.5,0))
K(H,"Size",c(w+aP*3+cq-bd*2,v-4+aP*2-cq*.3+bd))
if I then
K(I,"Position",d(X,cp-co/2,0,-5))end
for cP,cQ in ipairs(L)do
local cR=cQ.Pct<=X+.001
cQ.Lit=cR
S(cQ.Frame,"BackgroundColor3",cR and f.Knob or f.Glyph)
S(cQ.Frame,"BackgroundTransparency",cR and 1 or.6)end end
s:Track(D,function(co)
bp=co
return bZ end)
local co
if t then
s:Track(u,function(cp)
co=function()
local cq=af(ae(cp-y-52,0,x))
K(B,"Size",d(0,ad(0,cq-8),1,0))
K(D,"Position",d(0,cq,.5,0))
D.Size=d(1,-cq-y,0,v)end
return co end,true)end
local function cp()
A()
if co then
co()elseif not t then
K(B,"Size",d(1,-z,0,18))end end
local cq=v
local cO=aw.Room*aQ()
am.Bind(u,function()
v,w=i(),j()
u.Size=d(1,0,0,t and ad(e.RowHeight,v)or 22+v)
if cO~=aw.Room*aQ()then
cO=aw.Room*aQ()
cp()
local cP=N
if cP then
N=nil
P(cP)end end
if v==cq then
return end
cq=v
D.Size=d(1,D.Size.X.Offset,0,v)
M()
bZ()end)
local function cP(cQ)
if n.Max==n.Min then
return 0 end
return ae((cQ-n.Min)/(n.Max-n.Min),0,1)end
X=cP(n.Value)
local function cQ(cR)
if not W then
return cR end
local cS=cR*W
local cT=af(cS+.5)
local da=(cS-cT)*2
return(cT+math.sign(da)*ah(da)^2.2/2)/W end
local cR={Whole=true}
function cR:Step(cS)
local cT=ad(1,bp-w-4)
local da,db=cP(n.Value),0
if V then
da=cQ(ae(V,0,1))
Z+=((da-X+_)*cT/cS-Z)*(1-math.exp(-cS/.04))
_,aB=ak.Solve(_,aB,0,as.Grip,1,cS)
X,Y=da+_,Z+aB*cT
db=ai(1,ad(-V,V-1,0)*cT/40)else
local dc
X,dc=ak.Solve(X,Y/cT,da,as.Move,as.Give,cS)
Y=dc*cT
if X<0 or X>1 then
X,be,Y=ae(X,0,1),be+ai(8,ah(Y)/40),0 end end
local dc=U and 1 or T and.4 or 0
aP,a4=ak.Solve(aP,a4,dc,U and as.Quick or as.Move,as.Give,cS)
bd,be=ak.Solve(bd,be,db,as.Quick,as.Give,cS)
if ah(X-da)*cT>.15 or ah(Y)>3 or ah(aB)*cT>3 or ah(aP-dc)+ah(bd-db)>.02 or ah(a4)+ah(be)>.4 then
return true end
X,Y,_,aB,aP,a4,bd,be=da,0,0,0,dc,0,db,0
return false end
function cR:Render()
G.drive=U and 3+ai(15,ah(Y)/40)or nil
bZ()end
local cS=0
local function cT(da)
local db,dc=D.AbsolutePosition.X,D.AbsoluteSize.X
if dc<=0 then
return end
local dd=(w+4)/2*r.Scale.Scale
local de=V
V=(da-cS-db-dd)/ad(1,dc-dd*2)
if de and(V>=1 and de<1 or V<=0 and de>0)then
be+=ai(8,ah(Y)/40)
ar"End"end
n:SetValue(n.Min+(n.Max-n.Min)*ae(V,0,1))
ak.Wake(cR)end
local function da(db,dc)
local dd=af((n.Max-n.Min)*10^n.Rounding+.5)
W=dd>=1 and bp/dd>=10 and dd or nil
local de=X
V,Z=X,0
cS=db-D.AbsolutePosition.X-((w+4)/2+X*(bp-w-4))*r.Scale.Scale
if not dc then
cS=0
cT(db)end
_,aB=de-cQ(ae(V,0,1)),dc and 0 or Y/ad(1,bp-w-4)end
local function db(dc)
U=dc
ar(dc and"Press"or"ToggleOff")
G:Hold(dc)
Q(dc)
ak.Wake(cR)end
R.MouseEnter:Connect(function()
T=true
if not n.Disabled then
G:Hover(true)end
ar"Hover"
ak.Wake(cR)
local dc=n.Disabled and o.DisabledTooltip or n.Tooltip
if dc and dc~=""then
r:ShowTooltip(R,dc)end end)
R.MouseLeave:Connect(function()
T=false
G:Hover(false)
ak.Wake(cR)
r:HideTooltip(R)end)
R.InputBegan:Connect(function(dc)
if not aK(dc)or n.Disabled or U then
return end
local dd=dc.UserInputType==Enum.UserInputType.Touch
local de,df=dc.Position,nil
local dg=D.AbsolutePosition.X+((w+4)/2+X*(bp-w-4))*r.Scale.Scale
local dh=ah(de.X-dg)<=(w/2+(dd and 14 or 3))*r.Scale.Scale
local function di(dj)
df=dd and R:FindFirstAncestorWhichIsA"ScrollingFrame"
if df then
df.ScrollingEnabled=false end
db(true)
da(dj,dh)end
if dh or not dd then
di(de.X)end
local dj=false
aW(dc,function(dk)
if n.Disabled then
return end
if not U and not dj then
local dl,dm=ah(dk.X-de.X),ah(dk.Y-de.Y)
if ad(dl,dm)<8 then
return end
dj=dm>dl
if not dj then
di(dk.X)end end
if U then
cT(dk.X)end end,function(dk,dl)
if not U then
if dj or dl or n.Disabled then
return end
di(de.X)end
if df then
df.ScrollingEnabled=true end
V=nil
Y=ae(dk.X/r.Scale.Scale*.3,-160,160)
db(false)end)end)
local dc
local dd=a("TextButton",{Name="Type",BackgroundTransparency=1,AnchorPoint=ab(1,1),Position=d(1,4,1,0),Size=d(1,12,1,3),ZIndex=11},C)
dd.MouseButton1Click:Connect(function()
if n.Disabled or dc then
return end
dc=a("TextBox",{Name="Number",BackgroundTransparency=1,TextXAlignment=an.Right,TextSize=12*aQ(),FontFace=aw.Bold,TextColor3=ba(),Text=string.format("%."..n.Rounding.."f",n.Value),ClearTextOnFocus=false,AnchorPoint=C.AnchorPoint,Position=C.Position,Size=c(ad(t and y-10 or 64,O),18),ZIndex=12},u)
a("Frame",{BackgroundColor3=ba(),AnchorPoint=ab(1,1),Position=ag(1,1),Size=c(ad(28,O),1),ZIndex=12},dc)
C.Visible=false
dc.FocusLost:Connect(function()
local de=not n.Disabled and(tonumber(dc.Text)or tonumber((dc.Text:gsub("[^%d%.%-]",""))))
dc:Destroy()
dc,C.Visible=nil,true
if de then
n:SetValue(de)end end)
dc:CaptureFocus()
dc.CursorPosition,dc.SelectionStart=#dc.Text+1,1 end)
local de={Holder=u,Label=B,Refit=cp}
function de.range()
cp()
M()
bZ()end
function de.show(df)
P(q(n.Value))
if V then
return end
if df then
if X~=cP(n.Value)then
ak.Wake(cR)end else
X,Y=cP(n.Value),0
bZ()end end
function de.changed(df)
if df then
G:Wake(1.2)end
if U then
ar("Tick",.9+.25*cP(n.Value))end end
function de.disable(df)
B.TextTransparency=df and.5 or 0
C.TextTransparency=df and.5 or 0
F:FindFirstChildOfClass"UIGradient".Color=E()
F.BackgroundTransparency=df and.6 or 0
G:Show(not df,true)
H.BackgroundTransparency=df and.3 or 0 end
return de end
function aE:AddSlider(m,n)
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
aa:SafeCallback(p.Callback,v)
aa:SafeCallback(p.Changed,v)
aa:UpdateDependencyBoxes()end end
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
s.show(false)
s.Refit()end end
function p:SetSuffix(v)
p.Suffix=tostring(v or"")
if s then
s.show(false)
s.Refit()end end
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
aa.Options[m]=p end
return p end end
do
local i=aa.IsMobile and 37 or 32
local j=38
local k,l=7,4
local m=8
function aE:AddDropdown(n,o)
o=o or{}
local p=self.W
local q=self:Control{Type="Dropdown",Values=o.Values or{},Multi=o.Multi==true,AllowNull=o.AllowNull==true,SpecialType=o.SpecialType,Text=o.Text,Disabled=o.Disabled==true,Tooltip=o.Tooltip,Callback=o.Callback,Changed=nil}
local r,s,t=self:NextOrder(),o.Visible~=false,o.Text~=nil
q.Visible=s
local function u()
local v={}
if q.SpecialType=="Player"then
for w,x in ipairs(aU:GetPlayers())do
if x~=aU.LocalPlayer or o.ExcludeLocalPlayer==false then
aj(v,{Key=x.Name,Label=x.DisplayName})end end elseif q.SpecialType=="Team"then
for w,x in ipairs(aH"Teams":GetTeams())do
aj(v,{Key=x.Name,Label=x.Name})end elseif#q.Values>0 then
for w,x in ipairs(q.Values)do
aj(v,{Key=x,Label=tostring(x)})end else
local w={}
for x in pairs(q.Values)do
aj(w,x)end
table.sort(w,function(x,y)
return tostring(x)<tostring(y)end)
for x,y in ipairs(w)do
aj(v,{Key=y,Label=tostring(q.Values[y])})end end
return v end
local function v(w)
if q.Multi then
return q.Value[w]==true end
return q.Value==w end
local function w()
if q.Multi or q.SpecialType or#q.Values==0 then
local x={}
for y,z in ipairs(u())do
if v(z.Key)then
aj(x,z.Label)end end
return x end
local x=q.Value
if x==nil or not table.find(q.Values,x)then
return{}end
return{tostring(x)}end
local x,y,z,A,B,C,D,E
local F=0
local function G(H,I)
if B.Text~=H then
B.Text=H end
if B.TextColor3~=I then
B.TextColor3=I end end
local function H()
if not B then
return end
local I=w()
if#I==0 then
G(o.Placeholder or"Select...",f.TextMuted)else
local J=table.concat(I,", ")
if#I>1 and az(J,13,Enum.Font.GothamMedium)>F-44 then
J=#I.." picked"end
G(J,f.TextPrimary)end end
local I
local function J()
H()
if I then
I()end
aa:SafeCallback(q.Callback,q.Value)
aa:SafeCallback(q.Changed,q.Value)
aa:UpdateDependencyBoxes()end
local K=false
local function L()
if K or q.Disabled then
return end
K=true
local M=u()
local N=o.Searchable==true or#M>m
local O=N and 38 or 0
local P=0
for Q,R in ipairs(M)do
P=ad(P,#R.Label)end
local Q=z.AbsoluteSize.X/p.Scale.Scale
for R,S in ipairs(M)do
if#S.Label>P-3 then
Q=ad(Q,ai(320,az(S.Label,13,Enum.Font.GothamMedium)*1.05+62))end end
local R,S,T=p:ToLocal(z.AbsolutePosition),z.AbsoluteSize/p.Scale.Scale,p.Holder.Size
local U=R.X+S.X
local V=R.X+Q>T.X.Offset-e.PagePadding
if V and U-Q<e.PagePadding then
Q=x.AbsoluteSize.X/p.Scale.Scale end
Q=af(Q+.5)
local W=q.Multi and#M>1 and j or 0
local X=12+O+W
local Y=(ad(T.Y.Offset-R.Y-S.Y,R.Y)-15-X)//i
if Y<l then
Y=(T.Y.Offset-16-X)//i end
Y=ae(Y,1,k)
local function Z(_)
return X+ae(_,1,Y)*i end
local _=Z(#M)
local aB=a("Frame",{Name="DropdownDrawer",Size=c(Q,0),ClipsDescendants=true,ZIndex=1},nil)
bk(aB,12,40)
p:PlacePopup(aB,z,6,_)
if V then
aB.Position=c(U-Q,aB.Position.Y.Offset)end
local aP
local a4
if N then
local bd=aM(aB,"search",nil,15,3)
if bd then
bd.Position=c(21,22)
g(bd,{ImageColor3="TextMuted"})end
g(a("Frame",{Position=c(10,O+1),Size=d(1,-20,0,1),BackgroundTransparency=.82,ZIndex=3},aB),{BackgroundColor3="Rim"})
a4=g(a("TextBox",{BackgroundTransparency=1,Position=c(36,4),Size=d(1,-46,0,O-2),Text="",PlaceholderText="Search",FontFace=av,TextSize=13,TextXAlignment=an.Left,ClearTextOnFocus=false,ZIndex=3},aB),{TextColor3="TextPrimary",PlaceholderColor3="TextMuted",FontFace=a8.Medium.FontFace})
a_(a4)end
local bd=a("ScrollingFrame",{BackgroundTransparency=1,Position=c(0,6+O),Size=d(1,0,1,-X),CanvasSize=d(),ScrollBarThickness=2,ScrollingDirection=Enum.ScrollingDirection.Y,ZIndex=2},aB)
g(bd,{ScrollBarImageColor3="Accent"})
local be=a("Frame",{BackgroundTransparency=1,Position=c(6,0),Size=d(1,-12,0,i),Visible=false,ZIndex=2},bd)
local bp=g(a("Frame",{AnchorPoint=ab(.5,.5),Position=ag(.5,.5),Size=ag(1,1),BackgroundTransparency=.92,ZIndex=2},be),{BackgroundColor3="LensTint"})
al(bp,8)
local bZ=bn(be,bp,bM.ListLens)
local co=cw{{bp,"BackgroundTransparency"}}
co(0)
local cp
local cq=_-X
local cO,cP,cQ,cR={},{},{},{}
I=function()
for cS,cT in pairs(cR)do
cT()end end
local function cS(cT)
local da=cP[cT]
local db=(cT-1)*i
local dc=a("TextButton",{Name=da.Label,BackgroundTransparency=1,Position=c(6,db),Size=d(1,-12,0,i),ZIndex=3},bd)
aj(cO,dc)
local dd=q.DisabledValues[da.Key]
local de=ao(dc,{Text=da.Label,FontFace=av,TextSize=13,Position=c(10,0),Size=d(0,Q-52,1,0),TextColor3=v(da.Key)and f.TextPrimary or f.TextSecondary,TextTransparency=dd and.55 or 0,ZIndex=4})
local df,dg
local function dh()
df=aY(dc,8,2)
df.Size,df.BackgroundTransparency=d(1,0,1,-2),1
dg=bm(dc,4,20,20,6)
dg.Position=d(0,Q-30,.5,0)
local di=aM(dg,"check",nil,14,5)
if di then
di.Position,di.ImageColor3=ag(.5,.5),aC()end end
local di
local function dj(dk)
local dl=v(da.Key)
if dl==di then
return end
di=dl
local dm=dl and f.TextPrimary or f.TextSecondary
if dl and not df then
dh()end
if df then
dg.Visible=dl
local dn=dl and cc()or 1
if dk then
df.BackgroundTransparency=dn else
ac(df,h.Hover,{BackgroundTransparency=dn})end end
if dk then
de.TextColor3=dm else
ac(de,h.Hover,{TextColor3=dm})end end
dj(true)
cR[cT]=dj
dc.MouseEnter:Connect(function()
bZ:SetTarget(db)
if not be.Visible then
bZ:Snap()end
be.Visible=true
if not cp then
co(1,h.Hover)end
cp=cT
if not v(da.Key)then
ac(de,h.Hover,{TextColor3=f.TextPrimary})end end)
dc.MouseLeave:Connect(function()
task.defer(function()
if cp~=cT or not dc.Parent then
return end
cp=nil
co(0,h.Leave)end)
if not v(da.Key)then
ac(de,h.Leave,{TextColor3=f.TextSecondary})end end)
dc.MouseButton1Click:Connect(function()
if dd then
return end
if q.Multi then
q.Value[da.Key]=(not q.Value[da.Key])or nil
J()else
if q.Value==da.Key and q.AllowNull then
q.Value=nil else
q.Value=da.Key end
J()
if K then
p:ClosePopup()end end end)end
local function cT()
local da=ad(0,#cP*i-cq)
local db=ae(bd.CanvasPosition.Y/p.Scale.Scale,0,da)
local dc=ad(1,af(db/i)-1)
local dd=ai(#cP,math.ceil((db+cq)/i)+2)
for de=dc,dd do
if not cQ[de]then
cQ[de]=true
cS(de)end end end
local da
local function db(dc)
for dd,de in ipairs(cO)do
de:Destroy()end
table.clear(cO)
table.clear(cP)
table.clear(cQ)
table.clear(cR)
local dd=dc and dc~=""and dc:lower()or nil
for de,df in ipairs(M)do
if not dd or df.Label:lower():find(dd,1,true)then
aj(cP,df)end end
bd.CanvasSize=c(0,#cP*i)
cT()
if#cP==0 and not da then
da=g(ao(bd,{FontFace=av,TextSize=13,TextXAlignment=an.Center,Size=d(1,0,0,i),ZIndex=4}),{TextColor3="TextMuted"})end
if da then
da.Visible,da.Text=#cP==0,dd and"Nothing found"or"Nothing here yet"end
if aP then
aP.Fit(Z(#cP))end end
bd:GetPropertyChangedSignal"CanvasPosition":Connect(cT)
db(nil)
if a4 then
a4:GetPropertyChangedSignal"Text":Connect(function()
be.Visible,cp=false,nil
co(0)
db(a4.Text)end)end
if W>0 then
local function dc(dd,de,df)
local dg=g(a("TextButton",{Name=dd,Text=dd,BackgroundTransparency=.88,TextSize=12,AnchorPoint=ab(de,1),Position=d(de,6-12*de,1,-6),Size=d(.5,-9,0,W-8),ZIndex=4},aB),{TextColor3="TextPrimary",BackgroundColor3="LensTint",FontFace=a8.Bold.FontFace})
al(dg,8)
g(a("UIStroke",{ApplyStrokeMode=Enum.ApplyStrokeMode.Border,Transparency=.6},dg),{Color="Rim"})
dg.MouseEnter:Connect(function()
ac(dg,h.Hover,{BackgroundTransparency=.78})end)
dg.MouseLeave:Connect(function()
ac(dg,h.Leave,{BackgroundTransparency=.88})end)
a_(dg)
dg.MouseButton1Click:Connect(df)end
local function dd(de)
local df=false
for dg,dh in ipairs(cP)do
if v(dh.Key)~=de and not q.DisabledValues[dh.Key]then
q.Value[dh.Key],df=de or nil,true end end
if df then
J()end end
dc("Pick all",0,function()
dd(true)end)
dc("Clear",1,function()
dd(false)end)end
ac(A,h.Hover,{Transparency=.35})
C(true)
aP=h.Pour(p,aB,z,Q,_)
p:OpenPopup(aP.Shell,function()
K,I=false,nil
ac(A,h.Leave,{Transparency=q.Disabled and.9 or.78})
C(false)
aP.Close()end)end
local function M(N)
local O={}
for P,Q in pairs(typeof(N)=="table"and N or{N})do
if typeof(P)=="number"and typeof(Q)~="boolean"then
O[Q]=true elseif Q then
O[P]=true end end
return O end
function q:SetValue(N)
q.Value=if q.Multi then M(N)else N
J()end
function q:SetValues(N)
q.Values=N or{}
local O={}
for P,Q in ipairs(u())do
O[Q.Key]=true end
if q.Multi then
for P in pairs(q.Value)do
if not O[P]then
q.Value[P]=nil end end elseif q.Value~=nil and not O[q.Value]then
q.Value=nil end
if K then
p:ClosePopup()end
if D then
D()end
H()
for P,Q in ipairs(aa.DependencyBoxes)do
Q:Update()end end
function q:AddValues(N)
local O=table.clone(q.Values)
for P,Q in pairs(typeof(N)=="table"and N or{N})do
if typeof(P)=="number"then
aj(O,Q)else
O[P]=Q end end
q:SetValues(O)end
function q:SetDisabledValues(N)
q.DisabledValues=M(N)
if K then
p:ClosePopup()end end
function q:GetActiveValues()
if not q.Multi then
return q.Value~=nil and 1 or 0 end
local N={}
for O in pairs(q.Value)do
aj(N,O)end
return N end
function q:OnChanged(N)
q.Changed=N end
function q:SetText(N)
q.Text=N
if y then
y.Text=N end
if D then
D()end end
function q:SetDisabled(N)
q.Disabled=N
if E then
E()end
if K and N then
p:ClosePopup()end end
function q:SetVisible(N)
s,q.Visible=N,N
if x then
x.Visible=N end
if K and not N then
p:ClosePopup()end end
local N=o.Default
if typeof(N)=="number"and#q.Values>0 and(q.Values[N]~=nil or not table.find(q.Values,N))then
N=q.Values[N]end
q.Value=if q.Multi then M(N)else N
q.DisabledValues=M(o.DisabledValues or{})
if q.SpecialType then
aa:GiveSignal(aU.PlayerAdded:Connect(H))
aa:GiveSignal(aU.ChildRemoved:Connect(H))end
local O=self
self:Mount(function()
x=a("Frame",{Name="Dropdown",BackgroundTransparency=1,Size=d(1,0,0,t and e.RowHeight+22 or e.RowHeight),LayoutOrder=r,Visible=s})
if t then
y=g(ao(x,{Text=q.Text,FontFace=av,TextSize=13,Size=d(1,0,0,18)}),{TextColor3="TextSecondary"})end
z=a("TextButton",{Name="Field",AnchorPoint=ab(0,1),Position=d(0,0,1,0),Size=d(1,0,0,e.RowHeight),ZIndex=2},x)
A=a2(z,9)
B=ao(z,{FontFace=av,TextSize=13,Position=c(12,0),Size=d(1,-40,1,0),ZIndex=3})
local P
C,P=bX(z,3)
z.MouseButton1Click:Connect(function()
if K then
p:ClosePopup()else
L()end end)
z.MouseEnter:Connect(function()
if not K and not q.Disabled then
ac(A,h.Hover,{Transparency=.6})end
local Q=q.Disabled and o.DisabledTooltip or q.Tooltip
if Q and Q~=""then
p:ShowTooltip(z,Q)end end)
z.MouseLeave:Connect(function()
if not K and not q.Disabled then
ac(A,h.Leave,{Transparency=.78})end
p:HideTooltip(z)end)
local function Q()
local R,S=0,o.Placeholder or"Select..."
for T,U in ipairs(u())do
if#U.Label>R then
R,S=#U.Label,U.Label end end
if q.Multi then
S="10 picked"end
return az(S,13,Enum.Font.GothamMedium)*1.06+46 end
if t then
local R=cj(O,x,y,z,Q)
D=function()
F=R()or F
H()end end
if q.Multi then
O.Host:Track(z,function(R)
if z:FindFirstChildOfClass"UIScale"then
return function()end end
F=R
return H end)end
am.Bind(B,D or H)
g(B,{TextColor3=function()
return B.Text==(o.Placeholder or"Select...")and f.TextMuted or f.TextPrimary end})
local R=cG(z,A,q,B)
function E()
R()
if P:IsA"ImageLabel"then
P.ImageTransparency=q.Disabled and.5 or 0 end end
if q.Disabled then
E()end
x.Parent,q.Holder=O.Frame,x end)
if n then
aa.Options[n]=q end
return q end end
do
function aE:AddInput(i,j)
j=j or{}
local k=self.W
local l=self:Control{Type="Input",Value=tostring(j.Default or""),Numeric=j.Numeric==true,Finished=j.Finished==true,MaxLength=j.MaxLength,Text=j.Text,Disabled=j.Disabled==true,Tooltip=j.Tooltip,Callback=j.Callback,Changed=nil}
local m,n,o=self:NextOrder(),j.Visible~=false,j.Text~=nil or j.MaxLength~=nil
l.Visible=n
local function p(q)
local r=l.MaxLength and utf8.offset(q,l.MaxLength+1)
return r and q:sub(1,r-1)or q end
l.Value=p(l.Value)
local q=l.Value
local r,s,t,u,v,w
local x=false
local y
local function z()
if t then
t.Text=string.format("%d/%d",utf8.len(v.Text)or#v.Text,l.MaxLength)end end
local function A(B)
l.Value=B
aa:SafeCallback(l.Callback,B)
aa:SafeCallback(l.Changed,B)
aa:UpdateDependencyBoxes()end
self:Mount(function()
r=a("Frame",{Name="Input",BackgroundTransparency=1,Size=d(1,0,0,o and e.RowHeight+22 or e.RowHeight),LayoutOrder=m,Visible=n})
if o then
s=g(ao(r,{Text=l.Text or"",FontFace=av,TextSize=13,Size=d(1,0,0,18)}),{TextColor3="TextSecondary"})end
u=a("Frame",{Name="Field",AnchorPoint=ab(0,1),Position=d(0,0,1,0),Size=d(1,0,0,e.RowHeight),ClipsDescendants=true,ZIndex=2},r)
local B=a2(u,9)
v=g(a("TextBox",{BackgroundTransparency=1,Position=c(12,0),Size=d(1,-24,1,0),Text=q,PlaceholderText=j.Placeholder or"",TextSize=13,FontFace=av,TextXAlignment=an.Left,TextTruncate=Enum.TextTruncate.AtEnd,ClearTextOnFocus=j.ClearTextOnFocus==true,ZIndex=3},u),{TextColor3="TextPrimary",PlaceholderColor3="TextMuted",FontFace=a8.Medium.FontFace})
a_(v)
if l.MaxLength then
t=g(ao(u,{TextSize=11,FontFace=av,TextXAlignment=an.Right,AnchorPoint=ab(1,0),Position=d(1,-12,0,0),ZIndex=3}),{TextColor3="TextMuted"})end
local C=cG(u,B,l,v)
function y()
v.TextEditable=not l.Disabled
C()end
local D
local function E()
D=D or bv(as.Quick,.35,0,function(F)
u.Position=d(u.AnchorPoint.X,af(F+.5),1,0)end,.4)
D.velocity=-200
ak.Wake(D)end
v:GetPropertyChangedSignal"Text":Connect(function()
if x then
return end
local F=v.Text
local G=F
if l.Numeric then
G=G:gsub("[^%d%.%-]","")end
G=p(G)
if G~=F then
x=true
v.Text=G
x=false
if l.Numeric then
E()end end
z()
if not l.Finished and G~=l.Value then
A(G)end end)
v.Focused:Connect(function()
ac(B,h.Hover,{Transparency=.1,Color=f.Accent})end)
v.FocusLost:Connect(function(F)
ac(B,h.Leave,{Transparency=.78,Color=by()})
if l.Finished and F and v.Text~=l.Value then
A(v.Text)end end)
ck(k,u,function()
if l.Disabled and j.DisabledTooltip then
return j.DisabledTooltip end
return l.Tooltip end)
z()
if l.Disabled then
y()end
local F=0
local G=o and cj(self,r,s,u,function()
local G=l.MaxLength and az(("n"):rep(ai(l.MaxLength,60)),13,Enum.Font.GothamMedium)or 0
return ad(110,G+F+28,az(j.Placeholder or"",13,Enum.Font.GothamMedium)+F+28)end)
function w()
if t then
F=az(("0"):rep(#tostring(l.MaxLength)*2).."/",11,Enum.Font.GothamMedium)+8
t.Size,v.Size=d(0,F,1,0),d(1,-24-F,1,0)end
if G then
G()end end
am.Bind(r,w)
r.Parent,l.Holder=self.Frame,r end)
function l:SetValue(B)
B=p(tostring(B or""))
q=B
if v then
x=true
v.Text=B
x=false
z()end
A(B)end
function l:OnChanged(B)
l.Changed=B end
function l:SetText(B)
l.Text=B
if s then
s.Text=B end
if w then
w()end end
function l:SetDisabled(B)
l.Disabled=B
if v then
y()end end
function l:SetVisible(B)
n,l.Visible=B,B
if r then
r.Visible=B end end
if i then
aa.Options[i]=l end
return l end end
local cO
do
local i={}
local j=false
local k={[Enum.UserInputType.MouseButton1]="MB1",[Enum.UserInputType.MouseButton2]="MB2",[Enum.UserInputType.MouseButton3]="MB3"}
local function l(m)
if m.UserInputType==Enum.UserInputType.Keyboard then
return m.KeyCode.Name end
return k[m.UserInputType]end
local m={Width=238,MaxWidth=330,Head=40,Row=34,Foot=9,Radius=16,Join=14,Pad=14}
local n={}
local o,p=false,false
local q
local function r(s,t)
local u=n[t]
if u and u.Row.Parent==s then
return u end
local v=a("Frame",{BackgroundTransparency=1,Size=d(1,-2,0,m.Row),ZIndex=3},s)
local w=a("Frame",{Name="Cap",AnchorPoint=ab(0,.5),Position=d(0,0,.5,0),ZIndex=3},v)
al(w,6)
local x=a("UIStroke",{},w)
local y=ao(w,{TextSize=12,TextXAlignment=an.Center,TextTruncate=Enum.TextTruncate.None,Size=ag(1,1),ZIndex=4})
local z=ao(v,{FontFace=av,TextSize=13,ZIndex=3})
local A=ao(v,{FontFace=av,TextSize=12,TextXAlignment=an.Right,TextTruncate=Enum.TextTruncate.None,AnchorPoint=ab(1,0),Position=ag(1,0),Size=d(0,50,1,0),ZIndex=3})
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
local t=rawget(aa,"KeybindFrame")
if not t then
o=true end
if aa.Unloaded or not t or not t:FindFirstChild"Rows"then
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
E(D.Row,"Position",c(1,(w-1)*m.Row))
E(D.Cap,"Size",c(y,24))
F(D.Cap,"BackgroundColor3",C and f.Accent or f.LensTint)
F(D.Cap,"BackgroundTransparency",C and 0 or.88)
E(D.Rim,"Color",f.Rim)
F(D.Rim,"Transparency",C and.4 or.7)
E(D.Key,"Text",v[B])
F(D.Key,"TextColor3",C and aC()or f.TextSecondary)
E(D.Label,"Position",c(y+10,0))
E(D.Label,"Size",d(1,-y-62,1,0))
E(D.Label,"Text",B.Text)
F(D.Label,"TextColor3",C and f.TextPrimary or f.TextSecondary)
E(D.Mode,"Text",if C then"On"elseif B.Mode=="Toggle"then"Off"else B.Mode)
F(D.Mode,"TextColor3",C and ba()or f.TextMuted)end end
for A,B in pairs(n)do
if not v[A]then
B.Row:Destroy()
n[A]=nil end end
q.Paint(q.Count,"Text",x>0 and x.." on"or"")
q.Resize(ae(math.ceil(m.Pad*2+y+z+64),m.Width,m.MaxWidth),w*m.Row)end
function aa:UpdateKeybindFrame()
if p then
return end
p=true
task.defer(s)end
function cO(t)
local u=aD()
local v=a("Frame",{Name="Keybinds",BackgroundTransparency=1,Position=d(0,0,.4,0),Size=c(m.Width,m.Head),Visible=false,ZIndex=150},t)
local w=a("TextButton",{Name="Body",BackgroundColor3=aq(1,1,1)},v)
al(w,m.Radius)
g(a("UIGradient",{Rotation=90},w),{Color=bS})
g(a("UIStroke",{ApplyStrokeMode=Enum.ApplyStrokeMode.Border},w),{Color="Rim",Transparency=bx})
bR(w,m.Radius,.8,2)
local x=bj(w,21,"ShadowTransparency",0)
x.Parent=v
local y={bz(v,2),bz(v,2)}
local z=aM(v,"keyboard",nil,17,3)
if z then
z.Position=c(m.Pad+8,20)
g(z,{ImageColor3="TextMuted"})end
g(ao(v,{Text="Keybinds",TextSize=14,Position=c(z and 39 or m.Pad,10),Size=d(1,-110,0,20),ZIndex=3}),{TextColor3="TextPrimary"})
local A=g(ao(v,{FontFace=av,TextSize=12,Text="",TextXAlignment=an.Right,AnchorPoint=ab(1,0),Position=d(1,-m.Pad,0,10),Size=c(60,20),ZIndex=3}),{TextColor3="TextMuted"})
local B=a("ScrollingFrame",{Name="Rows",BackgroundTransparency=1,Active=false,ScrollingEnabled=false,ScrollingDirection=Enum.ScrollingDirection.Y,ScrollBarThickness=0,CanvasSize=d(),Position=c(m.Pad-1,m.Head),Size=d(1,-m.Pad*2+2,1,-m.Head-m.Foot),ZIndex=3},v)
local C,D=Vector2.zero,ab(m.Width,m.Head)
local E={x=0,y=0,vx=0,vy=0,toX=0,toY=0,Whole=true,join=m.Join,side=aL}
local F={0,0,0,0}
local G
local function H()
C=t.AbsoluteSize
local I=E.side
E.toX,E.toY=ae(E.toX,0,ad(0,C.X-D.X)),ae(E.toY,0,ad(0,C.Y-D.Y))
local J=m.Join+4
if I==aL or I==aX then
E.toX=I==aL and 0 or C.X-D.X
E.toY=ae(E.toY,J,ad(J,C.Y-D.Y-J))elseif I then
E.toY=I==a1 and 0 or C.Y-D.Y
E.toX=ae(E.toX,J,ad(J,C.X-D.X-J))end end
function E:Step(I)
local J=ah(self.toX-self.x)+ah(self.toY-self.y)>.3 or ah(self.vx)+ah(self.vy)>6
local K=self.held and as.Grip or as.Glide
if J then
self.x,self.vx=ak.Solve(self.x,self.vx,self.toX,K,1,I)
self.y,self.vy=ak.Solve(self.y,self.vy,self.toY,K,1,I)else
self.x,self.y,self.vx,self.vy=self.toX,self.toY,0,0 end
local L=self.side and m.Join or 0
if ah(L-self.join)>.3 then
self.join+=(L-self.join)*(1-math.exp(-22*I))
J=true else
self.join=L end
return J end
function E:Render()
local I,J,K=af(self.x+.5),af(self.y+.5),self.side
G=c(I,J)
u(v,"Position",G)
local L=F[K]or 0
local M=m.Radius+1+L
local N=K==aL and I+M or 0
local O=K==a1 and J+M or 0
local P=K==aX and C.X-I-D.X+M or 0
local Q=K==bl and C.Y-J-D.Y+M or 0
u(w,"Position",c(-N,-O))
u(w,"Size",d(1,N+P,1,O+Q))
u(x,"Position",d(.5,(P-N)/2,.5,(Q-O)/2))
u(x,"Size",d(1,N+P+42,1,O+Q+42))
local R=af(self.join+.5)
if K then
for S,T in ipairs(y)do
T.Place(u,K,S==2,R,K==aL and-I-L or 0,K==a1 and-J-L or 0,K==aX and C.X-I+L or D.X,K==bl and C.Y-J+L or D.Y,D.Y)end else
for S,T in ipairs(y)do
u(T.Clip,"Visible",false)end end end
local function I()
H()
local J,K=t.AbsolutePosition,b7()
local L=J.Y+bf:GetGuiInset().Y
F={L,K.X-J.X-C.X,K.Y-L-C.Y,J.X}
E.x,E.y,E.vx,E.vy=E.toX,E.toY,0,0
E.join=E.side and m.Join or 0
E:Render()end
q={Paint=u,Count=A,Resize=function(J,K)
local L,M=m.Head+K+(K>0 and m.Foot or 0),t.AbsoluteSize.Y-m.Join*2-8
local N=L>M
L=ai(L,M)
u(B,"CanvasSize",c(0,K))
u(B,"ScrollingEnabled",N)
u(B,"Active",N)
if J==D.X and L==D.Y then
return end
local O=D
D=ab(J,L)
u(v,"Size",c(J,L))
if E.side==aX then
E.toX-=J-O.X elseif E.side==bl then
E.toY-=L-O.Y end
I()end}
local function J(K,L,M)
local N={L,C.X-K-D.X,C.Y-L-D.Y,K}
local O=aL
for P,Q in ipairs(N)do
if Q<N[O]then
O=P end end
return N[O]<M and O or nil end
v:GetPropertyChangedSignal"Visible":Connect(function()
if not v.Visible then
return end
I()
if o then
s()end end)
v:GetPropertyChangedSignal"Position":Connect(function()
if v.Position==G then
return end
local K=v.AbsolutePosition-t.AbsolutePosition
C=t.AbsoluteSize
E.toX,E.toY,E.side=K.X,K.Y,J(K.X,K.Y,6)
u=aD()
I()end)
t:GetPropertyChangedSignal"AbsoluteSize":Connect(function()
if not v.Visible then
return end
local K=C
if E.side==aL or E.side==aX then
E.toY*=t.AbsoluteSize.Y/ad(1,K.Y)end
s()
I()end)
w.InputBegan:Connect(function(K)
if not aK(K)then
return end
local L,M,N=K.Position,E.x,E.y
local O=false
E.toX,E.toY,E.vx,E.vy=M,N,0,0
aW(K,function(P)
local Q=P-L
if not O and ab(Q.X,Q.Y).Magnitude<e.TapSlop then
return end
O,E.held=true,true
local R,S,T=E.side,E.toX,E.toY
local U=J(M+Q.X,N+Q.Y,E.side and 44 or 22)
if U~=E.side then
if U==nil or E.side==nil then
ar(U and"Drop"or"Lift")end
E.side,E.join=U,0 end
E.toX,E.toY=M+Q.X,N+Q.Y
H()
if U==R then
E.x,E.y=E.x+E.toX-S,E.y+E.toY-T end
ak.Wake(E)end,function(P)
E.held=false
if not O then
return end
local Q=E.side
E.vx,E.vy=Q~=aL and Q~=aX and P.X or 0,Q~=a1 and Q~=bl and P.Y or 0
local R=1/math.sqrt(as.Glide)
E.toX,E.toY=E.toX+E.vx*R,E.toY+E.vy*R
E.side=Q or J(E.toX,E.toY,22)
if E.side~=Q then
E.join=0 end
H()
ak.Wake(E)end)end)
H()
E.toY=C.Y*.4
I()
return v end
bF.KeyPicker=function(t,u,v,w,x)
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
local K=G and"..."or bP(B.Value)
local L=not G and B.Value~="None"and B.Mode~="Toggle"and" "..tostring(B.Mode):lower()or""
I(C,"Text",(K:gsub("[<>&]",{["<"]="&lt;",[">"]="&gt;",["&"]="&amp;"}))..(L~=""and'<font transparency="0.4">'..L.."</font>"or""))
I(C,"Size",c(ad(32,az(K..L,11,Enum.Font.GothamBold)+16),24))
D.Color,D.Transparency=G and f.Accent or f.Rim,G and.05 or.55
if E then
F()end end
local function K()
if not C or not z:Seen()then
return end
ac(C,h.Press,{BackgroundTransparency=.5})
at(.1,function()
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
local R,S=236,Q and 196 or 150
local T=a("Frame",{Name="KeyCard",Size=c(R,0),ClipsDescendants=true})
bk(T,12,30)
local function U(V,W,X,Y)
return g(ao(T,{FontFace=not Y and av or nil,TextSize=W,TextXAlignment=Y or an.Center,Position=c(12,V),Size=d(1,-24,0,16),ZIndex=3}),{TextColor3=X})end
local function V(W,X,Y,Z,_)
local aB=a(X,{Name=W,Position=c(12,Y),Size=d(1,-24,0,Z),ZIndex=2},T)
return aB,a2(aB,_)end
U(11,13,"TextPrimary",an.Left).Text=B.Text
local W,X=V("Well","TextButton",40,56,10)
W.Text,W.AutoButtonColor="",false
local Y=b.Grain(W,3,198,45,328,b.ENDS,{ImageColor3="Accent"})
if Y then
Y.AnchorPoint,Y.Position=ab(.5,.5),ag(.5,.5)end
local Z=g(ao(W,{Name="Key",TextSize=16,TextXAlignment=an.Center,AnchorPoint=ab(.5,.5),Position=ag(.5,.5),ZIndex=4}),{BackgroundColor3="Accent"})
al(Z,9)
W.MouseButton1Click:Connect(function()
L(not G)end)
local _=U(102,11,"TextMuted")
local aB,aP=nil,{}
if Q then
local a4=V("Modes","Frame",130,32,9)
aB=aY(a4,7,3,false,true)
aB.AnchorPoint,aB.Size=Vector2.zero,d(1/#P,-6,1,-6)
for bd,be in ipairs(P)do
local bp=g(a("TextButton",{Text=tostring(be),BackgroundTransparency=1,TextSize=12,TextTruncate=Enum.TextTruncate.AtEnd,Position=ag((bd-1)/#P,0),Size=ag(1/#P,1),ZIndex=4},a4),a8.Bold)
a_(bp)
aP[be]=bp
bp.MouseButton1Click:Connect(function()
B._mode(be)end)end end
local a4=U(Q and 168 or 122,11,"TextMuted")
E=T
function F()
local bd=G and"Press a key"or bP(B.Value)
I(Z,"Text",bd)
Z.TextColor3=G and f.TextPrimary or aC()
Z.BackgroundTransparency=G and 1 or 0
I(Z,"Size",c(ae(az(bd,16,Enum.Font.GothamBold)+22,38,R-40),36))
X.Color,X.Transparency=G and f.Accent or by(),G and.1 or.78
if Y then
Y.ImageTransparency=G and b.Faint(.1)or.75 end
_.Text=if not G then(aa.IsMobile and"Tap"or"Click").." the key to change it"elseif aa.IsMobile then"Needs a keyboard"else"Esc cancels, Backspace clears it"
local be=table.find(P,B.Mode)
if aB then
local bp=d(((be or 1)-1)/#P,3,0,3)
if aB.Visible and aB.Parent.AbsoluteSize.Y>0 and be then
ac(aB,h.Move,{Position=bp})else
aB.Position=bp end
aB.Visible=be~=nil end
for bp,bZ in pairs(aP)do
bZ.TextColor3=bp==B.Mode and f.TextPrimary or f.TextMuted end
a4.Text=M[B.Mode]or aB and""or tostring(B.Mode)end
L(O)
y:PlacePopup(T,C,8,S,true)
local bd=h.Pour(y,T,C,R,S)
y:OpenPopup(bd.Shell,function()
E=nil
L(false)
bd.Close()end)end
local function O(P)
C=g(a("TextButton",{Name="Keycap",RichText=true,BackgroundTransparency=.84,TextSize=11,Visible=not(aa.IsMobile and v and v.Type=="Toggle"),LayoutOrder=500,ZIndex=4},P),{BackgroundColor3="LensTint",TextColor3="TextPrimary",FontFace=a8.Bold.FontFace})
a_(C)
al(C,7)
D=g(a("UIStroke",{ApplyStrokeMode=Enum.ApplyStrokeMode.Border,Transparency=.55},C),{Color="Rim"})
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
aa:SafeCallback(B.Callback,Q)
aa:SafeCallback(B.Clicked,Q)
aa:UpdateKeybindFrame()end
function B._mode(Q)
B._ended()
if Q and table.find(B.Modes,Q)then
B.Mode=Q end
if B.Mode=="Hold"and B.Toggled and not B.SyncToggleState then
P(false)end
J()
if aa._changed then
aa._changed()end
aa:UpdateKeybindFrame()end
function B:SetValue(Q)
local R,S=Q,nil
if typeof(Q)=="table"then
R,S=Q[1],Q[2]end
if typeof(R)=="EnumItem"then
R=R.Name end
B.Value=tostring(R or"None")
B._mode(S)
aa:SafeCallback(B.ChangedCallback,B.Value)
aa:SafeCallback(B.Changed,B.Value)end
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
if y.Listening or aF:GetFocusedTextBox()or B.SyncToggleState and v and v.Disabled then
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
aa:GiveSignal(aF.InputBegan:Connect(function(Q)
local R=l(Q)
if not R then
return end
for S,T in ipairs(table.clone(i))do
if T.Value==R or T._listening()then
task.spawn(T._began,R,Q)end end end))
aa:GiveSignal(aF.InputEnded:Connect(function(Q)
local R=l(Q)
if not R then
return end
for S,T in ipairs(table.clone(i))do
if T.Value==R then
task.spawn(T._ended)end end end))
aa:GiveSignal(aF.WindowFocusReleased:Connect(function()
for Q,R in ipairs(table.clone(i))do
task.spawn(R._ended)end end))end
z:Mount(function()
O(u())end)
if v and B.SyncToggleState then
v._synced=true end
aj(i,B)
aa:UpdateKeybindFrame()
if w then
aa.Options[w]=B end
return B end end
local co
do
local i=232
local j=i-24
local k=143
local l=16
local m=13
function co()
local n={}
for o=0,6 do
aj(n,ColorSequenceKeypoint.new(o/6,Color3.fromHSV(o/6,1,1)))end
return ColorSequence.new(n)end
local function n(o)
local p=bU(o,14,4,6)
p.Size,p.Position=c(8,14),ag(0,.5)
return p end
local function o(p,q,r,s,t)
local u=a("UIScale",{Scale=1},q)
b8(p,function(v,w)
ac(u,h.Enter,{Scale=1.2})
return r()end,s,function()
ac(u,h.Leave,{Scale=1})end,t)end
bF.ColorPicker=function(p,q,r,s,t)
t=t or{}
local u=p.W
local v=p:Control{Type="ColorPicker",Value=t.Default or aq(1,1,1),Transparency=t.Transparency,Title=t.Title or(r and r.Text)or tostring(s),Callback=t.Callback,Changed=nil}
local w,x,y=v.Value:ToHSV()
local z,A,B
p:Mount(function()
z=a("TextButton",{Name="ColorOrb",BackgroundTransparency=1,Size=c(22,22),LayoutOrder=600,ZIndex=4},q())
A=a("Frame",{AnchorPoint=ab(.5,.5),Position=ag(.5,.5),Size=c(20,20),BackgroundColor3=v.Value,ZIndex=4},z)
al(A,6)
g(a("UIStroke",{Thickness=1.5,Transparency=.35},A),{Color="Rim"})
a("UIGradient",{Rotation=90,Color=ColorSequence.new(aq(1,1,1),Color3.fromRGB(214,214,222))},A)
local C=a("UIScale",{Scale=1},A)
z.MouseEnter:Connect(function()
ac(C,h.Enter,{Scale=1.12})end)
z.MouseLeave:Connect(function()
ac(C,h.Leave,{Scale=1})end)
A.BackgroundTransparency=v.Transparency or 0
z.MouseButton1Click:Connect(function()
B()end)end)
local C
local function D()
if not A then
return end
A.BackgroundColor3=v.Value
A.BackgroundTransparency=v.Transparency or 0
if not C then
return end
C.Field.BackgroundColor3=Color3.fromHSV(w,1,1)
C.Cursor.Color.BackgroundColor3=v.Value
C.Cursor.Position=d(x,m-m*2*x,1-y,m*2*y-m)
C.HueThumb.Position=d(w,7-14*w,.5,0)
C.Preview.BackgroundColor3=v.Value
if C.AlphaThumb then
C.AlphaThumb.Position=d(v.Transparency or 0,7-14*(v.Transparency or 0),.5,0)
C.AlphaGradient.Color=ColorSequence.new(v.Value)end
if not C.Hex:IsFocused()then
C.Hex.Text="#"..v.Value:ToHex():upper()end end
local function E()
v.Value=Color3.fromHSV(w,x,y)
D()
aa:SafeCallback(v.Callback,v.Value)
aa:SafeCallback(v.Changed,v.Value)
if aa._changed then
aa._changed()end end
function B()
p.Host:Build()
u:ClosePopup()
local F=v.Transparency~=nil
local G=12+18+8+k+12+l+(F and l+8 or 0)+12+30+12
local H=a("Frame",{Name="ColorPanel",Size=c(i,0),ClipsDescendants=true},nil)
bk(H,12,30)
u:PlacePopup(H,z,8,G)
g(ao(H,{Text=v.Title,TextSize=13,Position=c(12,10),Size=d(1,-42,0,18),ZIndex=2}),{TextColor3="TextPrimary"})
c5(H,u)
local I=38
local J=a("Frame",{Position=c(12,I),Size=c(j,k),ZIndex=2},H)
al(J,8)
local K=a("Frame",{Size=ag(1,1),BackgroundColor3=aq(1,1,1),ZIndex=3},J)
al(K,8)
a("UIGradient",{Transparency=NumberSequence.new(0,1)},K)
local L=a("Frame",{Size=ag(1,1),BackgroundColor3=aq(0,0,0),ZIndex=4},J)
al(L,8)
a("UIGradient",{Rotation=90,Transparency=NumberSequence.new(1,0)},L)
b.Cells(J,16,11,5,8)
local M=bU(J,m*2,9,6)
al(a("Frame",{Name="Color",Position=c(3,3),Size=d(1,-6,1,-6),ZIndex=6},M),6)
I+=k+12
local N=a("Frame",{Position=c(12,I),Size=c(j,l),BackgroundColor3=aq(1,1,1),ZIndex=2},H)
al(N,7)
a("UIGradient",{Color=co()},N)
b.Cells(N,26,2,3,7)
local O=n(N)
I+=l+8
local P,Q
if F then
local R=a("Frame",{Position=c(12,I),Size=c(j,l),ZIndex=2},H)
a2(R,7)
local S=a("Frame",{Size=ag(1,1),BackgroundColor3=aq(1,1,1),ZIndex=3},R)
al(S,7)
Q=a("UIGradient",{Color=ColorSequence.new(v.Value),Transparency=NumberSequence.new(0,1)},S)
b.Cells(S,26,2,4,7)
P=n(R)
o(R,P,function()
return v.Transparency end,function(T)
v.Transparency=T
E()end,7)
I+=l+8 end
I+=4
local R=a("Frame",{Position=c(12,I),Size=c(30,30),BackgroundColor3=v.Value,ZIndex=2},H)
al(R,8)
g(a("UIStroke",{Transparency=.4},R),{Color="Rim"})
local S=a("Frame",{Position=c(50,I),Size=c(j-38,30),ZIndex=2},H)
a2(S,8)
local T=g(a("TextBox",{BackgroundTransparency=1,Position=c(10,0),Size=d(1,-20,1,0),FontFace=bI,TextSize=13,TextXAlignment=an.Left,ClearTextOnFocus=false,ZIndex=3},S),{TextColor3="TextPrimary"})
T.FocusLost:Connect(function()
local U,V=pcall(Color3.fromHex,(T.Text:gsub("#","")))
if U and V then
w,x,y=V:ToHSV()
E()else
D()end end)
C={Field=J,Cursor=M,HueThumb=O,Preview=R,AlphaThumb=P,AlphaGradient=Q,Hex=T}
o(J,M,function()
return x,1-y end,function(U,V)
x,y=U,1-V
E()end,m)
o(N,O,function()
return w end,function(U)
w=U
E()end,7)
D()
local U=h.Pour(u,H,z,i,G,true)
u:OpenPopup(U.Shell,function()
C=nil
U.Close()end)end
v.Open=B
function v:SetValueRGB(F,G)
w,x,y=F:ToHSV()
if G~=nil then
v.Transparency=G end
E()end
function v:SetValue(F,G)
w,x,y=F[1],F[2],F[3]
if G~=nil then
v.Transparency=G end
E()end
function v:OnChanged(F)
v.Changed=F end
if s then
aa.Options[s]=v end
return v end end
local aP,bp,bd,a4
do
local i=aT*bW+26
local j=4
local k=1.2
local l={success={"check","Accent","Success"},warning={"triangle-alert","Warning","Warning"},error={"circle-x","Danger","Error"},info={"info","Accent"}}
bd,a4={},{}
local function m()
if aP and aP.Parent then
return aP end
local n=aa.ScreenGui
if not n then
if bp and bp.Parent then
n=bp else
n=a("ScreenGui",{Name="FishyUINotifications",ResetOnSpawn=false,IgnoreGuiInset=true,DisplayOrder=1001},nil)
b9(n)
bp=n end end
aP=a("Frame",{Name="Notifications",BackgroundTransparency=1,ZIndex=300},n)
a("UIListLayout",{Padding=ap(0,8),SortOrder=Enum.SortOrder.LayoutOrder},aP)
return aP end
local function n()
local o=aa.IsMobile and aa.Window and aa.Window._W
if not(o and o.Shape=="side"and o.Holder.Visible and not o.Customizing)then
return nil end
local p,q=o.Holder.AbsolutePosition.X+o.Holder.AbsoluteSize.X,o.Holder.AbsolutePosition.Y-aa.ScreenGui.AbsolutePosition.Y
return p>i+120 and p<aa.ScreenGui.AbsolutePosition.X+aS().X+40 and q<aS().Y/2 and o or nil end
local function o()
local p=aa.IsMobile and aa.Window and aa.Window._W
if p and p.Shape=="side"and p.Holder.Visible and not p.Customizing then
return 1 end
return p and p.Shape=="up"and p.Holder.Visible and 2 or j end
local function p(q)
local r=n()
if r then
local s=r.Holder.AbsolutePosition-aa.ScreenGui.AbsolutePosition
q.AnchorPoint,q.Size=ab(1,0),d(0,i,1,-8)
q.Position=c(s.X+r.Holder.AbsoluteSize.X-e.HeaderReserve*r.Scale.Scale-4,s.Y+5)
q.UIListLayout.VerticalAlignment=Enum.VerticalAlignment.Top
return.5,true end
local s=if aa.NotifySide=="Left"then 0 else 1
local t=not aa.IsMobile
if not t then
s=.5 end
local u=aa.Window and aa.Window._W
local v=if t and u and u.PillBeside(s==0 and aL or aX,330)then 60 else 16
q.AnchorPoint=ab(s,t and 1 or 0)
q.Size=d(0,i,1,t and-32 or-(bf:GetGuiInset().Y+20))
q.Position=d(s,v*(1-2*s),t and 1 or 0,t and-16 or bf:GetGuiInset().Y+4)
q.UIListLayout.VerticalAlignment=t and Enum.VerticalAlignment.Bottom or Enum.VerticalAlignment.Top
return s end
local function q()
local r
for s,t in ipairs(bd)do
if not t._steps then
r=r or t
if t._lifetime<=60 then
r=t
break end end end
if r and r._hurry then
r._hurry()end end
local function r()
while a4[1]do
local s=0
for t,u in ipairs(bd)do
if not u._steps then
s+=1 end end
if s>=o()then
return q()end
table.remove(a4,1)()end end
local s=0
local function t(u,v,w,x)
local y=m()
local z,A=p(y)
local B=z==.5 and c(0,-160)or c((z*2-1)*(i+40),0)
local C=l[tostring(v.Type):lower()]
local D=if C and C[2]~="Accent"then f[C[2]]else ba()
s+=1
local E=a("Frame",{Name="Toast",BackgroundTransparency=1,Size=d(1,0,0,0),LayoutOrder=s},y)
local F=a("TextButton",{Size=d(1,0,0,0),AutomaticSize=Enum.AutomaticSize.Y,Position=B,BackgroundColor3=aq(1,1,1),ZIndex=2},E)
al(F,14)
a("UIGradient",{Rotation=90,Color=bS()},F)
a("UIStroke",{ApplyStrokeMode=Enum.ApplyStrokeMode.Border,Color=f.Rim,Transparency=bx()},F)
bR(F,14,.8,3)
local G=aM(F,v.Icon,nil,19,5)or aM(F,C and C[1],not C and tostring((v.Title or"")~=""and v.Title or v.Description)or nil,19,5)or aM(F,"bell",nil,19,5)
if G then
local H=a("Frame",{Name="Plate",Position=c(13,A and 6 or 13),Size=c(A and 28 or 36,A and 28 or 36),BackgroundColor3=D,BackgroundTransparency=.82,ZIndex=4},F)
al(H,A and 8 or 10)
G.Position,G.ImageColor3,G.Parent=ag(.5,.5),D,H end
local H=a("Frame",{Name="Body",BackgroundTransparency=1,Size=d(1,0,0,A and 44 or 67),AutomaticSize=Enum.AutomaticSize.Y,ZIndex=3},F)
a("UIPadding",{PaddingLeft=ap(0,if not G then 13 elseif A then 50 else 59),PaddingRight=ap(0,13),PaddingTop=ap(0,A and 6 or 15),PaddingBottom=ap(0,A and 10 or 20)},H)
a("UIListLayout",{Padding=ap(0,1),SortOrder=Enum.SortOrder.LayoutOrder,VerticalAlignment=Enum.VerticalAlignment.Center},H)
local I,J
local function K()
local L,M=v.Title and v.Title~="",v.Description and v.Description~=""
if L then
I=I or ao(H,{TextSize=A and 13 or 14,Size=d(1,0,0,A and 15 or 18),TextColor3=f.TextPrimary,LayoutOrder=1,ZIndex=3})
I.Text=tostring(v.Title)end
if M then
J=J or ao(H,{FontFace=av,TextSize=A and 12 or 13,RichText=true,TextColor3=f.TextSecondary,TextWrapped=true,TextTruncate=Enum.TextTruncate.None,TextYAlignment=Enum.TextYAlignment.Top,Size=d(1,0,0,0),AutomaticSize=Enum.AutomaticSize.Y,LayoutOrder=2,ZIndex=3})
J.Text=tostring(v.Description)end
if I then
I.Visible=L end
if J then
J.Visible=M end end
K()
local L,M=cM(F,D,4)
L.AnchorPoint,L.Position=ab(0,1),d(0,13,1,A and-4 or-9)
local N=false
local O,P=os.clock(),false
local Q,R,S=aT,ae(w/aT,0,86400),nil
aj(bd,x)
local T,U=tonumber(v.Steps),nil
x._lifetime,x._steps=w,T
local function V()
if not N then
ac(E,h.Move,{Size=d(1,0,0,F.AbsoluteSize.Y)})end end
x._changed=function()
if N then
return end
K()
task.defer(V)
if T then
local W=if T>0 then ae((tonumber(v.Step)or 0)/T,0,1)else 1
M(af(aT*W+.5))
if W==1 and not x._done then
x._done=true
S=at(ai(w,4),function()
x:Destroy()end)end end end
function x:Destroy()
if N then
return end
N=true
local W=table.find(bd,x)
if W then
table.remove(bd,W)end
if S then
pcall(task.cancel,S)end
ac(F,h.Leave,{Position=B})
at(h.Exit.Time,function()
ac(E,h.Move,{Size=d(1,0,0,0)})
at(h.Move.Time,function()
E:Destroy()end)
r()end)end
task.defer(function()
if N then
return end
ar(C and C[3]or"Notify")
V()
U=ac(F,h.Move,{Position=d()})
local function W()
if T or aa.Unloaded then
return end
S=at(R,function()
Q-=1
M(ad(0,Q))
if Q<=0 then
S=nil
x:Destroy()else
W()end end)end
if T then
x._changed()elseif not P then
W()end
F.MouseEnter:Connect(function()
P=true
if S and not T then
pcall(task.cancel,S)end end)
F.MouseLeave:Connect(function()
if P and not N then
W()end
P=false end)
x._hurry=function()
if N or P or T then
return end
if S then
pcall(task.cancel,S)end
R=ai(R,ad(.05,k-(os.clock()-O))/Q)
W()end
if#a4>0 then
q()end end)
F.InputBegan:Connect(function(W)
if not aK(W)or N then
return end
local X,Y=W.Position,ab(math.sign(B.X.Offset),math.sign(B.Y.Offset))
local Z,_=0,false
aW(W,function(aB)
if N then
return end
local be=aB-X
_=_ or ab(be.X,be.Y).Magnitude>e.TapSlop
if not _ then
return end
Z=be.X*Y.X+be.Y*Y.Y
if Z<0 then
Z=Z/(1-Z/24)end
if U then
U:Cancel()end
F.Position=c(af(Z*Y.X+.5),af(Z*Y.Y+.5))end,function(aB,be)
if N or be and not _ then
return end
if not _ or not be and(Z>90 or Z>8 and aB:Dot(Y)>500)then
return x:Destroy()end
U=ac(F,h.Move,{Position=d()})end)end)end
function aa:Notify(u,v)
if typeof(u)~="table"then
u={Title="",Description=tostring(u),Time=v}end
local w=tonumber(u.Time or v)or 4
self:Log(u.Title~=nil and u.Title~=""and u.Title or u.Description)
u=table.clone(u)
local x={}
local function y(z,A)
u[z]=A
if x._changed then
x._changed()end end
function x:ChangeTitle(z)
y("Title",z)end
function x:ChangeDescription(z)
y("Description",z)end
function x:ChangeStep(z)
y("Step",z)end
local function z()
t(self,u,w,x)end
aj(a4,z)
function x:Destroy()
local A=table.find(a4,z)
if A then
table.remove(a4,A)end end
r()
return x end
function aa:SetNotifySide(u)
self.NotifySide=u
if aP and aP.Parent then
p(aP)end end end
local bZ,cp,aB=420,16,14
local be=24
local cP,cq
do
local i,j=aq(1,1,1),aq()
local k,l,m=.88,.85,(be-1)/be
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
return m+.5/be,1-s end
local t=if s>.97 then(1-(1-r)/k)/2 else.5+(1-s)/l/2
return q*m,ae(t,0,1)end
local p=12
local function q(r,s,t)
local u,v=p/r.Size.X.Offset,p/r.Size.Y.Offset
return ag(ae(s,u,1-u),ae(t,v,1-v))end
function cq(r,s,t,u,v,w,x,y,z)
local A=u/be
local B=a("Frame",{Name="ColorField",Position=c(s,t),Size=c(u,af(A*v+.5)),BackgroundColor3=i,ZIndex=w},r)
a("UIGradient",{Color=co()},B)
local function C(D,E,F,G,H,I,J)
local K=a("Frame",{Name=D,BackgroundColor3=E,Position=F,Size=G,ZIndex=H},B)
a("UIGradient",{Rotation=90,Transparency=I,Color=J},K)
return K end
C("Tint",i,d(),ag(1,.5),w+1,NumberSequence.new(1-k,1),b4)
C("Shade",j,ag(0,.5),ag(1,.5),w+1,NumberSequence.new(1,1-l),b4)
C("Greys",i,ag(m,0),ag(1-m,1),w+2,NumberSequence.new(0),ColorSequence.new(i,j))
b.Cells(B,be,v,w+3)
B.Active=true
b8(B,function(D,E)
return x(n(D,E),D,E)end,function(D,E)
y(n(D,E),D,E)end,z)
return B end
local r={Switch="Toggles",Checkbox="Toggles",Tube="Sliders",Field="Fields",Segments="Fields",Keycap="Fields",SidePlate="Sidebar",Indicator="Tabs",Lens="Tabs",LightLeak="Accent",Bead="Accent",Icon="Icons",Title="Titles",Label="Text",Value="Titles",Brand="Small",Footer="Small",Button="Buttons",Knob="Knobs"}
local function s(t)
local u=t.Name
if u=="Button"and t.Parent.Name~="Buttons"then
return nil end
if u=="Knob"and t.Parent.Name~="Switch"and t.Parent.Name~="Tube"then
return nil end
if u:sub(1,9)=="Groupbox_"or u=="Tabbox"then
return"Cards"end
return r[u]end
local function t(u,v)
for w,x in ipairs(u:GetChildren())do
if x:IsA"GuiObject"and x.Visible then
local y=s(x)
if y then
v(x,y)end
t(x,v)end end end
local function u(v,w)
local x,y=v.AbsolutePosition,v.AbsoluteSize
return w.X>=x.X and w.Y>=x.Y and w.X<=x.X+y.X and w.Y<=x.Y+y.Y end
local function v(w,x)
local y,z=w.AbsolutePosition,w.AbsoluteSize
local A,B,C,D=y.X,y.Y,y.X+z.X,y.Y+z.Y
local E=w.Parent
while E do
if E.ClipsDescendants then
local F,G=E.AbsolutePosition,E.AbsoluteSize
A,B=ad(A,F.X),ad(B,F.Y)
C,D=ai(C,F.X+G.X),ai(D,F.Y+G.Y)end
if E==x then
break end
E=E.Parent end
return A,B,C,D end
local function w(x)
local function y(z)
return{{color=z,position=0}}end
local function z(A,B)
return{{color=A,position=0},{color=B,position=1}}end
if x=="Window"then
local A=bL().Keypoints
return z(A[1].Value,A[#A].Value)elseif x=="Popups"then
return z(f.PaneTop,f.PaneBottom)elseif x=="Accent"or x=="Toggles"or x=="Sliders"then
local A=aV().Keypoints
return z(A[1].Value,A[#A].Value)end
return y(f[({Sidebar="Deep",Cards="Deep",Buttons="LensTint",Fields="Field",Tabs="LensTint",Titles="TextPrimary",Text="TextSecondary",Small="TextMuted",Icons="Glyph",Knobs="Knob",Borders="Rim",Edge="EdgeMid",Shadow="Shadow"})[x]])end
local x={[0]="Right",[45]="Down right",[90]="Down",[135]="Down left",[180]="Left",[225]="Up left",[270]="Up",[315]="Up right"}
local y={{Name="Paint",Icon="palette"},{Name="Glass",Icon="sparkles"},{Name="Shape",Icon="hexagon"},{Name="Fonts"},{Name="Looks",Icon="user"}}
local function z()
local A,B,C=f.Accent,b.Luminance(f.TextPrimary)>.4,bL().Keypoints
local D=C[B and 1 or#C].Value:Lerp(B and i or j,f.WindowClear)
for E=1,20 do
if b.Contrast(A,D)>=4 then
break end
A=A:Lerp(f.TextPrimary,.12)end
return A end
function b.Hairline(A)
return g(a("UIStroke",{Transparency=.72,ApplyStrokeMode=Enum.ApplyStrokeMode.Border},A),{Color="Glyph"})end
function b.RingColor(A)
return b.Luminance(A)>.8 and Color3.fromRGB(52,52,60)or i end
local function A(B,C,D,E,F)
local G=bo(C,"")
if not G then
return nil end
return g(a("ImageLabel",{Name="Glyph",AnchorPoint=ab(.5,.5),BackgroundTransparency=1,Image=aZ(),ImageRectOffset=G,ImageRectSize=ab(aG,aG),Size=c(D,D),ZIndex=E},B),{ImageColor3=F})end
function cP(B)
local C,D,E,F=B.ScreenGui,B.Holder,B.Scale,B.Window
local G,H=1,"Window"
function B.OpenCustomize(I,J)
if B.Customizing then
if I then
B.Customizing.Show(I,J)end
return end
if not D.Visible or aa.Unloaded then
return end
B:ClosePopup()
B:HideTooltip()
local K=B.CustomizeHome or D.Position
B.CustomizeHome=K
local L={}
local M,N,O,P,Q,R
local S
local T=false
local U={}
local V,W
local X
local function Y(Z)
local _,cQ=b.Resolve(b.Current)
b.Painted=cQ
for cR,cS in pairs(_)do
f[cR]=cS end
bs(true,false,Z)
if N then
N()end end
local Z
local function _()
if P then
return end
P=a5.Heartbeat:Connect(function()
P:Disconnect()
P=nil
if T then
return end
Z=Z or cz(F)
Y(Z())end)end
local function cQ(cR)
if cR and cR==R and Q then
return end
R=cR
aj(L,b.Copy(b.Current))
if#L>40 then
table.remove(L,1)end end
local function cR()
if P then
P:Disconnect()
P=nil end
if bV()then
am.Apply()end
Z=nil
Y()
local cS=L[#L]
if cS and b.Encode(cS)==b.Encode(b.Current)then
table.remove(L)
R=nil
return end
b.Current.mine,b.Current.name=true,nil
aa.Theme=b.DEFAULT_NAME
b5()
aa:UpdateKeybindFrame()
Q={}
local cT=Q
at(.5,function()
if Q~=cT then
return end
Q=nil
b.Save()end)end
local function cS(cT)
R=nil
aa:_showLook(cT,.3)
if N then
N(true)end
b.Save()end
local cT=a("Frame",{Name="Customize",AnchorPoint=ab(.5,.5),BackgroundTransparency=1,ZIndex=1},C)
local da=a("UIScale",{Scale=1},cT)
bj(cT,22,"ShadowTransparency",0)
local db=a("Frame",{Name="Body",Size=ag(1,1),Active=true,ClipsDescendants=true,ZIndex=1},cT)
local dc=ca(db,aa.CornerRadius,50,true)
local dd=a("Frame",{Name="Sheen",Size=d(1,0,.55,0),BackgroundColor3=i,ZIndex=2},db)
local de=al(dd,aa.CornerRadius)
g(a("UIGradient",{Rotation=90},dd),{Transparency=ct})
local df=setmetatable({Scale=da,Holder=cT,PinControl=false},{__index=B})
function df:ShowTooltip()end
function df:HideTooltip()end
local function dg(dh,di,dj,dk,dl,dm,dn,dp)
dp=dp or{}
return g(ao(dh,{Text=di,TextSize=dj,FontFace=dp.Bold and bg or av,TextXAlignment=dp.Align or an.Left,Position=c(dk,dl),Size=c(dm,dp.Height or 18),ZIndex=dp.Z or 8},true),{TextColor3=dn})end
local function dh(di,dj,dk,dl,dm,dn,dp,dq,dr)
dr=dr or{}
local ds=dr.Medium and"Medium"or"Bold"
local dt=g(a("TextButton",{Name="Link",Text=dj,TextSize=dk,BackgroundTransparency=1,TextXAlignment=dr.Align or an.Left,TextTransparency=.08,Position=c(dl,dm),Size=c(dn,dr.Height or 28),ZIndex=9},di),{TextColor3=dp,FontFace=function()
return aw[ds]end})
dt.MouseEnter:Connect(function()
ac(dt,h.Hover,{TextTransparency=0})end)
dt.MouseLeave:Connect(function()
ac(dt,h.Leave,{TextTransparency=.08})end)
dt.MouseButton1Click:Connect(function()
ar"Press"
dq()end)
return dt end
local function di(dj,dk,dl,dm,dn,dp,dq)
local dr=g(a("TextButton",{Name=dk,Position=c(dl,dm),Size=c(dn,dp),ZIndex=8},dj),{BackgroundColor3=function()
return b.Button.Color{}end,BackgroundTransparency=function()
return b.Button.Clear{}end})
am.Corner(dr,10,"ButtonCorner",9)
g(a("UIGradient",{},dr),aR("Buttons",90))
local ds=g(am.Border(dr,b.Button.Rim{}),{Color="Rim"})
dr.MouseEnter:Connect(function()
ac(dr,h.Hover,{BackgroundTransparency=b.Button.Clear{}-.08})
ac(ds,h.Hover,{Transparency=.5})
ar"Hover"end)
dr.MouseLeave:Connect(function()
ac(dr,h.Leave,{BackgroundTransparency=b.Button.Clear{}})
ac(ds,h.Leave,{Transparency=b.Button.Rim{}})end)
dr.MouseButton1Click:Connect(function()
ar"Press"
dq()end)
return dr end
local function dj(dk,dl,dm)
local dn=a("Frame",{Name="Card",Position=c(aB,dl),Size=c(X.width-aB*2,dm),ZIndex=3},dk)
bT(dn,e.CardRadius)
return dn end
local function dk(dl,dm,dn,dp)
dn,dp=dn or 14,dp or 12
local dq=g(a("Frame",{Name="Mark",AnchorPoint=ab(0,.5),Position=c(dn,dp+11),Size=c(4,13),ZIndex=8},dl),{BackgroundColor3="Accent"})
al(dq,2)
return dg(dl,dm,15,dn+12,dp,150,"TextPrimary",{Bold=true,Height=22})end
local dl=a("Frame",{Name="Head",BackgroundTransparency=1,Size=d(1,0,0,0),ZIndex=5},db)
local dm=a("Frame",{Name="Foot",BackgroundTransparency=1,AnchorPoint=ab(0,1),Position=ag(0,1),Size=d(1,0,0,56),ZIndex=5},db)
local dn=a("TextButton",{Name="PaintCover",BackgroundTransparency=1,Size=ag(1,1),Visible=false,ZIndex=4},B.Overlay)
local dp=a("Frame",{Name="PaintRing",BackgroundTransparency=1,Visible=false,ZIndex=6},B.Overlay)
local dq=al(dp,12)
local dr=g(a("UIStroke",{Thickness=2,Transparency=1},dp),{Color="TextPrimary"})
local ds,dt=false,0
local function du()
ds=false
dt+=1
local dv=dt
ac(dr,h.Exit,{Transparency=1})
at(h.Exit.Time,function()
if dv==dt then
dp.Visible=false end end)end
local function dv(dw)
S=dw
if not dw or O~=1 then
return du()end
local dx=dw==D
local dy,dz,dA=4,Vector2.zero,D.AbsoluteSize/E.Scale
if not dx then
local dB,dC,dD,dE=v(dw,B.Main)
if dD<=dB or dE<=dC then
return du()end
dy=ai(dD-dB,dE-dC)>60*E.Scale and 2 or 5
dz,dA=B:ToLocal(ab(dB,dC)),ab(dD-dB,dE-dC)/E.Scale end
local dB={Position=c(dz.X-dy,dz.Y-dy),Size=c(dA.X+dy*2,dA.Y+dy*2)}
local dC=dw:FindFirstChildOfClass"UICorner"
dq.CornerRadius=ap(0,(dx and aa.CornerRadius or dC and dC.CornerRadius.Offset or 6)+dy)
if ds then
return ac(dp,h.Move,dB)end
ds=true
dt+=1
dp.Position,dp.Size,dp.Visible=dB.Position,dB.Size,true
ac(dr,h.Hover,{Transparency=0})end
local function dw(dx)
if dx=="Window"or dx=="Edge"or dx=="Shadow"or dx=="Borders"then
return D end
local dy,dz
t(B.Main,function(dA,dB)
if dB~=dx or ai(dA.AbsoluteSize.X,dA.AbsoluteSize.Y)<3*E.Scale then
return end
local dC,dD,dE,dF=v(dA,B.Main)
local dG=ad(0,dE-dC)*ad(0,dF-dD)
if dG>0 and(not dy or dG>dz)then
dy,dz=dA,dG end end)
return dy end
local dx={}
local function dy(dz,dA,dB,dC,dD,dE,dF,dG)
local dH=a("Frame",{Name="Segments",Position=c(dA,dB),Size=c(dC,dD),ZIndex=4},dz)
a2(dH,8)
local dI=(dC-6)/#dE
local dJ=a("Frame",{Name="Choice",BackgroundTransparency=1,Position=c(3,3),Size=c(dI,dD-6),ZIndex=5},dH)
aY(dJ,6,5,false,true)
local dK,dL={},1
for dM,dN in ipairs(dE)do
local dO=a("TextButton",{Name="Segment",BackgroundTransparency=1,Position=c(3+(dM-1)*dI,0),Size=d(0,dI,1,0),ZIndex=8},dH)
dK[dM]=dg(dO,dN,12,0,0,dI,function()
return dL==dM and f.TextPrimary or f.TextMuted end,{Align=an.Center,Height=dD})
if dF then
g(dK[dM],{FontFace=function()
return dF(dM)end})end
dO.MouseButton1Click:Connect(function()
ar"Tab"
dG(dM)end)end
return dH,function(dM,dN)
dJ.Visible=dM~=nil
dL=dM
for dO,dP in ipairs(dK)do
dP.TextColor3=dL==dO and f.TextPrimary or f.TextMuted end
if not dM then
return end
local dO={Position=c(3+(dM-1)*dI,3)}
if dN then
dJ.Position=dO.Position else
ac(dJ,h.Move,dO)end end end
dx[1]=function(dz,dA)
local dB=X.width-aB*2
local dC=dB-28
local dD=dA<330
local dE=dD and 34 or 42
local dF=dE+(dD and 30 or 38)
local dG=dC/be
local dH,dI,dJ=dD and 42 or 46,dD and 8 or 12,dD and 28 or 36
local dK=dH+dI+dJ+(dD and 28 or 36)
local dL=ae(af((dA-dF-8-dK)/dG),4,14)
local dM=dj(dz,0,af(dK+dL*dG+.5))
dM.Active=true
local dN=dk(dM,"")
local dO={}
local dP=1
local dQ=b.PartNamed[H]
local dR=aD()
local function dS()
local dT=b.Current.paint[dQ.Key]
return dT and dT.stops or w(dQ.Key),dT end
local function dT()
local dU,dV=dS()
if not dV then
dV={stops=dU,angle=dQ.Key=="Window"and 90 or(dQ.Key=="Accent"or dQ.Key=="Toggles"or dQ.Key=="Sliders")and 0 or 90}
b.Current.paint[dQ.Key]=dV end
return dV.stops,dV end
local function dU(dV)
local dW=#dS()
if dV==(dW>1)then
return end
cQ()
local dX,dY=dT()
if dV then
local dZ=dY.stops[1].color
local d_,d0,d1=dZ:ToHSV()
dY.stops=dO[dQ.Key]or{{color=dZ,position=0},{color=d0<.06 and dZ:Lerp(d1>.5 and j or i,.4)or Color3.fromHSV((d_+.11)%1,d0,d1),position=1}}
dY.stops[1].color=dZ else
dO[dQ.Key]=dY.stops
dY.stops={{color=dY.stops[dP].color,position=0}}end
dP=1
cR()end
local dV,dW=dy(dM,14+dC-142,9,142,28,{"Solid","Gradient"},nil,function(dV)
dU(dV==2)end)
local dX
local dY,dZ={},{}
local d_
local function d0(d1,d2,d3)
local d4=dT()
d4[dP].color=d1
d_={d2,d3}
_()end
dX=cq(dM,14,dH,dC,dL,4,function(d1,d2,d3)
cQ()
local d4=dX.AbsoluteSize
for d5,d6 in ipairs(dY)do
local d7,d8=(d6.Position.X.Scale-d2)*d4.X,(d6.Position.Y.Scale-d3)*d4.Y
if d5~=dP and d7*d7+d8*d8<(13*da.Scale)^2 then
dP=d5
N()
return end end
ar"Press"
d0(d1,d2,d3)end,d0,function()
d_=nil
cR()end)
local d1=dH+af(dL*dG+.5)+dI
local d2=a("Frame",{Name="Ramp",Position=c(14,d1+(dJ-26)/2),Size=c(dC-dJ-14,26),BackgroundColor3=i,Active=true,ZIndex=4},dM)
al(d2,9)
local d3=a("UIGradient",{},d2)
b.Hairline(d2)
local d4=a("TextButton",{Name="Direction",Position=c(14+dC-dJ,d1),Size=c(dJ,dJ),BackgroundColor3=i,ZIndex=4},dM)
al(d4,11)
local d5=a("UIGradient",{},d4)
b.Hairline(d4)
local d6=a("Frame",{Name="Arrow",BackgroundTransparency=1,AnchorPoint=ab(.5,.5),Position=ag(.5,.5),Size=c(18,18),ZIndex=5},d4)
local d7={}
for d8,d9 in ipairs{{9,9,16,0},{13.6,6.2,8,45},{13.6,11.8,8,-45}}do
d7[d8]=a("Frame",{AnchorPoint=ab(.5,.5),Position=d(d9[1]/18,0,d9[2]/18,0),Size=c(d9[3],2),Rotation=d9[4],ZIndex=6},d6)end
d4.MouseButton1Click:Connect(function()
cQ()
local d8,d9=dT()
d9.angle=(af(d9.angle/45+.5)*45+45)%360
ar"Tick"
cR()end)
b8(d2,function(d8)
local d9=dS()
if#d9<2 then
return false end
local ea,eb=1,math.huge
for ec,ed in ipairs(d9)do
if ah(ed.position-d8)<eb then
ea,eb=ec,ah(ed.position-d8)end end
cQ()
dP=ea
N()
return eb*d2.AbsoluteSize.X<14 and d9[ea].position or nil end,function(d8)
local d9=dT()
local ea=d9[dP]
if ah(ea.position-d8)<.002 then
return end
ea.position=ae(d8,0,1)
table.sort(d9,function(eb,ec)
return eb.position<ec.position end)
dP=table.find(d9,ea)
_()end,cR)
local d8,d9,ea,eb,ec,ed
local ee=d1+dJ+(dD and 1 or 4)
d8=g(a("TextBox",{Name="Hex",BackgroundTransparency=1,ClearTextOnFocus=false,Text="",TextSize=13,TextXAlignment=an.Left,Position=c(14,ee),Size=c(74,26),ZIndex=9},dM),{TextColor3="TextPrimary",FontFace=function()
return aw.Bold end})
d8.FocusLost:Connect(function()
if T or not d8.Parent or O~=1 then
return end
local ef=d8.Text:gsub("[#%s]","")
if#ef==3 then
ef=ef:gsub("%x","%0%0")end
if#ef==6 and not ef:find"%X"then
cQ()
dT()[dP].color=Color3.fromHex(ef)
cR()end
N()end)
d9=dh(dM,"Add",13,98,ee,34,z,function()
local ef=#dS()
if ef>=b.MAX_STOPS then
return end
cQ()
local eg=dT()
if ef==1 then
table.remove(L)
return dU(true)end
local eh,ei=.5,-1
for ej=1,#eg-1 do
local ek=eg[ej+1].position-eg[ej].position
if ek>ei then
eh,ei=(eg[ej+1].position+eg[ej].position)/2,ek end end
local ej={color=b.Sample(eg,eh),position=eh}
aj(eg,ej)
table.sort(eg,function(ek,el)
return ek.position<el.position end)
dP=table.find(eg,ej)
cR()end,{Height=26})
ea=dh(dM,"Flip",13,140,ee,34,z,function()
cQ()
local ef=dT()
for eg,eh in ipairs(ef)do
eh.position=1-eh.position end
table.sort(ef,function(eg,eh)
return eg.position<eh.position end)
dP=#ef-dP+1
cR()end,{Height=26})
eb=dh(dM,"Remove",13,180,ee,56,z,function()
cQ()
table.remove(dT(),dP)
dP=1
cR()end,{Height=26})
ec=dh(dM,"Reset",13,dC-138,ee,44,"TextMuted",function()
cQ()
b.Current.paint[dQ.Key],dO[dQ.Key]=nil,nil
dP=1
cR()end,{Height=26,Align=an.Right})
ed=dg(dM,"",12,dC-84,ee,98,"TextMuted",{Align=an.Right,Height=26})
local ef=dj(dz,dM.Size.Y.Offset+8,dF)
local eg=dB-14-dE/2
local eh=eg//(eg//56)
local ei=14-(eh-dE)//2
local ej=a("ScrollingFrame",{Name="Parts",BackgroundTransparency=1,Size=ag(1,1),CanvasSize=c(#b.Parts*eh+ei*2,0),ScrollBarThickness=0,ScrollingDirection=Enum.ScrollingDirection.X,ZIndex=4},ef)
local ek=g(a("UIStroke",{Thickness=2.5,ApplyStrokeMode=Enum.ApplyStrokeMode.Border}),{Color="Accent"})
local el,em={},{}
local en,eo
local function ep(eq,er)
dQ,H,dP=b.PartNamed[eq],eq,1
dv(er or dw(eq))
N()
local es=(dQ.Index-1)*eh
local et,eu=ej.CanvasPosition.X,dB-80
if es<et or es>et+eu then
ac(ej,h.Move,{CanvasPosition=ab(ad(0,es-eu/2),0)})end end
for eq,er in ipairs(b.Parts)do
local es=ei+(eq-1)*eh
local et=a("TextButton",{Name=er.Key,BackgroundTransparency=1,Position=c(es,0),Size=d(0,eh,1,0),ZIndex=5},ej)
local eu=g(a("Frame",{Name="Dab",AnchorPoint=ab(.5,0),Position=d(.5,0,0,dD and 7 or 10),Size=c(dE,dE),ZIndex=6},et),{BackgroundColor3=function()
if er.Fill then
return i end
local eu=b.Painted[er.Key]
return eu and eu.Color or w(er.Key)[1].color end})
if er.Fill then
g(a("UIGradient",{},eu),{Color=function()
local ev=b.Painted[er.Key]
return ev and ev.Sequence or b.Sequence(w(er.Key))end,Rotation=function()
local ev=b.Painted[er.Key]
return ev and ev.Angle or 0 end})end
al(eu,dE*.3)
local ev=dg(et,er.Name,11,0,(dD and 9 or 13)+dE,eh,function()
return dQ==er and f.TextPrimary or f.TextMuted end,{Align=an.Center,Height=16})
et.MouseButton1Click:Connect(function()
ar"Press"
ep(er.Key)end)
el[er]={Dab=eu,Name=ev,Line=b.Hairline(eu)}end
N=function()
local eq,er=dS()
dP=ae(dP,1,#eq)
local es=#eq>1
local et=dQ.Fill==true
dR(dN,"Text",dQ.Name)
dR(dV,"Visible",et)
if et and en~=es then
dW(es and 2 or 1,en==nil)
en=es end
local eu=b.Sequence(eq)
d3.Color,d5.Color=eu,eu
local ev=er and er.angle or 90
if not er and(dQ.Key=="Accent"or dQ.Key=="Toggles"or dQ.Key=="Sliders")then
ev=0 end
dR(d5,"Rotation",ev)
dR(d6,"Rotation",ev)
dR(d4,"Visible",es)
dR(d2,"Size",c(es and dC-dJ-14 or dC,26))
local ew=b.Luminance(b.Sample(eq,.5))>.45 and j or i
for ex,ey in ipairs(d7)do
dR(ey,"BackgroundColor3",ew)end
for ex=#dY,#eq+1,-1 do
dY[ex]:Destroy()
dZ[ex]:Destroy()
dY[ex],dZ[ex],em[ex]=nil,nil,nil end
for ex,ey in ipairs(eq)do
if not dY[ex]then
dY[ex]=a("Frame",{Name="Knob",AnchorPoint=ab(.5,.5),ZIndex=9},dX)
al(dY[ex],9)
a("UIStroke",{Thickness=3},dY[ex])
dZ[ex]=a("Frame",{Name="Stop",AnchorPoint=ab(.5,.5),Size=c(18,18),ZIndex=6},d2)
al(dZ[ex],6)
em[ex]=a("UIStroke",{},dZ[ex])end
local ez=ex==dP
local eA,eB=o(ey.color)
if ez and d_ then
eA,eB=d_[1],d_[2]end
local eC,eD=dY[ex],dZ[ex]
dR(eC,"BackgroundColor3",ey.color)
dR(eD,"BackgroundColor3",ey.color)
dR(em[ex],"Color",b.RingColor(ey.color))
dR(eC:FindFirstChildOfClass"UIStroke","Color",b.RingColor(ey.color))
dR(eC,"Position",q(dX,eA,eB))
dR(eC,"Size",ez and c(30,30)or c(22,22))
dR(eC,"ZIndex",ez and 10 or 9)
dR(eD,"Position",d(ey.position,13*(1-2*ey.position),.5,0))
dR(eD,"ZIndex",ez and 7 or 6)
dR(em[ex],"Thickness",ez and 3 or 1.5)
dR(eD,"Visible",es)end
if not d8:IsFocused()then
d8.Text="#"..eq[dP].color:ToHex():upper()end
dR(d9,"Visible",et and#eq<b.MAX_STOPS)
dR(ea,"Visible",es)
dR(eb,"Visible",#eq>2)
dR(ec,"Visible",er~=nil)
dR(ec,"Position",c(es and dC-138 or dC-30,ec.Position.Y.Offset))
dR(ed,"Text",x[af(ev+.5)]or"")
dR(ed,"Visible",es)
if eo~=dQ then
eo=dQ
ek.Parent=el[dQ].Dab
for ex,ey in pairs(el)do
ey.Line.Enabled=dQ~=ex
ey.Name.TextColor3=dQ==ex and f.TextPrimary or f.TextMuted end end end
local function eq(er)
if u(B.MinimizeButton,er)then
return aa:Toggle(false)end
if u(B.CustomizeButton,er)then
return B.Customizing.Close()end
for es,et in ipairs(F.Tabs)do
if et~=F.ActiveTab and u(et.Button,er)and u(B.Sidebar,er)then
et:Show()
at(h.Move.Time,function()
if not T and O==1 then
dv(dw(dQ.Key))end end)
return end end
local es,et,eu
t(B.Main,function(ev,ew)
if ew=="Knobs"then
return end
local ex,ey,ez,eA=v(ev,B.Main)
if er.X<ex or er.Y<ey or er.X>ez or er.Y>eA then
return end
local eB=ev.AbsoluteSize
local eC=eB.X*eB.Y
if not es or eC<=eu then
es,et,eu=ev,ew,eC end end)
ar"Press"
ep(et or"Window",es or D)end
local er=dn.InputBegan:Connect(function(er)
if aK(er)then
eq(er.Position)end end)
aj(U,er)
dn.Visible=true
N()
task.defer(function()
if not T and O==1 then
dv(dw(dQ.Key))end end)
return function()
er:Disconnect()
dn.Visible=false end end
local function dz(dA)
local dB=ci(df)
dB.Scope.hidden,dB.Attach,dB.Schedule=false,function()end,function()end
local dC=bG(df,dB)
dC.Frame=dA
return dC end
local function dA(dB,dC,dD)
local dE=a("Frame",{Name="Card",Position=c(aB,0),Size=c(X.width-aB*2,0),AutomaticSize=Enum.AutomaticSize.Y,ZIndex=3},dB)
bT(dE,e.CardRadius)
a("UIPadding",{PaddingTop=ap(0,12),PaddingBottom=ap(0,14),PaddingLeft=ap(0,14),PaddingRight=ap(0,14)},dE)
bc(dE,dD)
local dF=dz(dE)
local dG=a("Frame",{Name="Title",BackgroundTransparency=1,Size=d(1,0,0,22),LayoutOrder=dF:NextOrder()},dE)
dk(dG,dC,0,0)
return dF end
local function dB(dC,dD,dE,dF,dG)
local dH=ae(af((dE-28-22-#dF*46-(dG and 30 or 0))/(#dF+(dG and 1 or 0))),9,16)
local dI=dA(dC,dD,dH)
local dJ,dK={},false
for dL,dM in ipairs(dF)do
local dN,dO=dM[1],b.Settings[dM[1]]
local dP=b.Setting(dN)or aa.CornerRadius
dJ[dN]=dI:AddSlider(nil,{Text=dM[2],Min=dO[1],Max=dO[2],Default=dP,Suffix=dM[3],Callback=function(dQ)
if dK or b.Current.set[dN]==dQ then
return end
cQ(dN)
b.Current.set[dN]=dQ
if dM[4]then
if dN=="WindowCorner"then
F:SetCornerRadius(dQ)end
am.Apply()end
cR()end})end
local dL=dG and dG(dI)
dI.Host:Build()
N=function(dM)
if not dM then
return end
dK=true
for dN,dO in pairs(dJ)do
dO:SetValue(b.Setting(dN)or aa.CornerRadius)end
dK=false
if dL then
dL()end end end
local function dC(dD,dE,dF)
local dG=false
local dH=dD:AddToggle(nil,{Text=dE,Default=not b.Current[dF],Callback=function(dH)
if dG then
return end
cQ()
b.Current[dF]=not dH or nil
cR()end})
return function()
dG=true
dH:SetValue(not b.Current[dF])
dG=false end end
dx[2]=function(dD,dE)
dB(dD,"Glass",dE,{{"Clear","See-through","%"},{"Cards","Card strength","%"},{"Edge","Edge light","%"},{"Shine","Shine","%"},{"Shadow","Shadow","%"},{"Popups","See-through popups","%"}})end
dx[3]=function(dD,dE)
dB(dD,"Shape",dE,{{"WindowCorner","Window corners"," px",true},{"CardCorner","Card corners"," px",true},{"ButtonCorner","Button corners"," px",true},{"SwitchCorner","Switch corners"," px",true},{"SliderHeight","Slider height"," px",true},{"Border","Border width"," px",true}},function(dF)
return dC(dF,"Moving pixels","still")end)end
local dD={"Titles","Text","Small"}
dx[4]=function(dE,dF)
local dG=X.width-aB*2
local dH=dG-28
local dI=true
local dJ,dK=4,6
local dL=42
local dM=math.ceil(#bB/dJ)
local dN=dj(dE,0,40+dM*(dL+dK)+8)
dk(dN,"Font")
local dO,dP={},{}
for dQ,dR in ipairs(bB)do
local dS=(dQ-1)%dJ
local dT=dS*(dH+dK)//dJ
local dU=(dS+1)*(dH+dK)//dJ-dK-dT
local dV=g(a("TextButton",{Name="Face",BackgroundTransparency=.92,Position=c(14+dT,40+(dQ-1)//dJ*(dL+dK)),Size=c(dU,dL),ZIndex=4},dN),{BackgroundColor3="LensTint"})
am.Corner(dV,9,"ButtonCorner",9)
dO[dR.Name]=g(a("UIStroke",{ApplyStrokeMode=Enum.ApplyStrokeMode.Border},dV),{Color=function()
return aa.FontFamily==dR.Name and f.Accent or f.Rim end})
dP[dQ]=dg(dV,"Aa",18,0,3,dU,"TextPrimary",{Align=an.Center,Height=22})
g(dP[dQ],{FontFace=function()
return bC(dR,ai(900,b.Setting"Weight"+200))end})
local dW=dg(dV,dR.Name,dR.Label or 10,0,25,dU,"TextMuted",{Align=an.Center,Height=13})
g(dW,{FontFace=function()
return bC(dR,500)end})
dV.MouseEnter:Connect(function()
ac(dV,h.Hover,{BackgroundTransparency=.84})end)
dV.MouseLeave:Connect(function()
ac(dV,h.Leave,{BackgroundTransparency=.92})end)
dV.MouseButton1Click:Connect(function()
ar"Press"
cQ()
b.Current.font=dR.Name
cR()
N(true)end)end
local dQ=dj(dE,dN.Size.Y.Offset+8,82)
dg(dQ,"Boldness",13,14,12,74,"TextSecondary",{Height=28})
local dR,dS,dT
local function dU()
return b.Fonts[aa.FontFamily]end
local function dV()
local dW=dU()
if dT~=dW.Weights then
dT=dW.Weights
if dR then
dR:Destroy()end
local dX={}
for dY,dZ in ipairs(dW.Weights)do
dX[dY]=#dW.Weights<=4 and cf[dZ]or"Aa"end
dR,dS=dy(dQ,90,11,dH-76,30,dX,function(dY)
return bC(dW,dW.Weights[dY])end,function(dY)
cQ()
b.Current.set.Weight=dW.Weights[dY]
cR()
N(true)end)end
local dX,dY=b.Setting"Weight",1
for dZ,d_ in ipairs(dW.Weights)do
if ah(d_-dX)<ah(dW.Weights[dY]-dX)then
dY=dZ end end
dS(dY)end
local function dW()
local dX=dU()
if dX.Learned then
return end
task.spawn(function()
if c9(dX)and dI and not T and dU()==dX then
dV()end end)end
dg(dQ,"Size",13,14,44,74,"TextSecondary",{Height=28})
local dX,dY=false,b.Settings.TextSize
local dZ=dz(a("Frame",{Name="Size",BackgroundTransparency=1,Position=c(28,45),Size=c(dH-14,28),ZIndex=4},dQ))
local d_=dZ:AddSlider(nil,{Text="",Min=dY[1],Max=dY[2],Default=b.Setting"TextSize",Suffix="%",Compact=true,Callback=function(d_)
if dX or b.Setting"TextSize"==d_ then
return end
cQ"TextSize"
b.Current.set.TextSize=d_
am.Apply()
cR()end})
dZ.Host:Build()
local d0=dH/be
local d1=dN.Size.Y.Offset+82+16
local d2=ae(af((dF-d1-46-38)/d0),3,8)
local d3=dj(dE,d1,af(46+d2*d0+.5)+38)
dk(d3,"Text color")
local d4=1
local d5={"All","Titles","Text","Small"}
local d6=ai(206,dH-116)
local d7,d8=dy(d3,14+dH-d6,9,d6,28,d5,nil,function(d7)
d4=d7
N(true)end)
local d9,ea,eb
local function ec(ed,ee,ef)
eb={ee,ef}
for eg,eh in ipairs(dD)do
if d4==1 or d4==eg+1 then
b.Current.paint[eh]={stops={{color=ed,position=0}},angle=90}end end
_()end
d9=cq(d3,14,46,dH,d2,4,function(ed,ee,ef)
dE.ScrollingEnabled=false
cQ()
ar"Press"
ec(ed,ee,ef)end,ec,function()
dE.ScrollingEnabled=true
eb=nil
cR()end)
ea=a("Frame",{Name="Knob",AnchorPoint=ab(.5,.5),Size=c(24,24),ZIndex=9},d9)
al(ea,8)
local ed=a("UIStroke",{Thickness=3},ea)
local ee=46+af(d2*d0+.5)+4
local ef=dh(d3,"Reset",13,14+dH-102,ee,44,"TextMuted",function()
cQ()
for ef,eg in ipairs(dD)do
if d4==1 or d4==ef+1 then
b.Current.paint[eg]=nil end end
cR()end,{Height=30,Align=an.Right})
local eg=dz(a("Frame",{Name="Readable",BackgroundTransparency=1,Position=c(14,ee),Size=c(dH,30),ZIndex=8},d3))
local eh=dC(eg,"Keep text readable","raw")
eg.Host:Build()
N=function(ei)
if ei then
dV()
dW()
for ej,ek in pairs(dO)do
local el=aa.FontFamily==ej
ek.Thickness,ek.Transparency=el and 2 or 1,el and 0 or.75
ek.Color=el and f.Accent or f.Rim end
d8(d4)
dX=true
d_:SetValue(b.Setting"TextSize")
dX=false
eh()end
local ej=dD[d4==1 and 2 or d4-1]
local ek=b.Current.paint[ej]
local el=ek and ek.stops[1].color or w(ej)[1].color
local em,en=o(el)
if eb then
em,en=eb[1],eb[2]end
ea.Position,ea.BackgroundColor3=q(d9,em,en),el
ed.Color=b.RingColor(el)
local eo=false
for ep,eq in ipairs(dD)do
if(d4==1 or d4==ep+1)and b.Current.paint[eq]then
eo=true end end
ef.Visible=eo end
N(true)
return function()
dI=false end end
dx[5]=function(dE)
local dF=X.width-aB*2
local dG=af((dF-12)/2)
local dH=af(dG*.52)
local dI={}
local function dJ(dK,dL,dM)
local dN,dO=b.Resolve(dK.look)
local dP=dL==0
local dQ=dO.Accent and dO.Accent.Sequence or ColorSequence.new(dN.AccentDeep,dN.Accent)
local dR=c(aB+dL%2*(dG+12),dM+dL//2*(dH+34))
local dS=a("TextButton",{Name="Look",BackgroundColor3=i,Position=dR,Size=c(dG,dH),ZIndex=4},dE)
am.Corner(dS,12,"CardCorner",12)
local dT=a("UIGradient",{Rotation=dO.Window and dO.Window.Angle or 115,Color=dO.Window and dO.Window.Sequence or ColorSequence.new{ColorSequenceKeypoint.new(0,dN.PaneTop),ColorSequenceKeypoint.new(.5,dN.PaneMid),ColorSequenceKeypoint.new(1,dN.PaneBottom)}},dS)
if dP then
g(dT,{Color=bL,Rotation=aR("Window",115).Rotation})
g(a("UIStroke",{Thickness=2,ApplyStrokeMode=Enum.ApplyStrokeMode.Border},dS),{Color="Accent"})else
a("UIStroke",{Color=dN.Rim,Transparency=.6,ApplyStrokeMode=Enum.ApplyStrokeMode.Border},dS)end
local function dU(dV,dW,dX,dY,dZ,d_,d0)
local d1=a("Frame",{Position=ag(dV,dW),Size=ag(dX,dY),BackgroundColor3=dN[dZ]or i,BackgroundTransparency=d_,ZIndex=5},dS)
if dP and dN[dZ]then
g(d1,{BackgroundColor3=dZ})end
if d0 then
al(d1,d0)end
return d1 end
for dV=0,2 do
dU(.06,.14+dV*.17,.17,.08,dV==0 and"LensTint"or"Glyph",dV==0 and.4 or.7,3)end
local dV=dU(.29,.1,.65,.8,"Deep",.5,8)
if dP then
g(dV,{BackgroundColor3=function()
return b.Painted.Cards and b.Painted.Cards.Color or f.Deep end})elseif dO.Cards then
dV.BackgroundColor3=dO.Cards.Color end
for dW,dX in ipairs{{.34,.4},{.8,.1}}do
local dY=a("UIGradient",{Color=dQ},dU(dX[1],.24,dX[2],.13,nil,0,4))
if dP then
g(dY,{Color=aV})end end
for dW=0,1 do
dU(.34,.5+dW*.16,.34-dW*.1,.06,"TextPrimary",.35,2)end
local dW=dg(dE,dK.name,13,dR.X.Offset+2,dR.Y.Offset+dH+6,dG-62,"TextPrimary",{Bold=true})
aj(dI,dS)
aj(dI,dW)
if dP then
aj(dI,dg(dE,"In use",12,dR.X.Offset+dG-62,dR.Y.Offset+dH+6,60,z,{Align=an.Right}))else
dS.MouseButton1Click:Connect(function()
cQ()
ar"Open"
local dX=b.Copy(dK.look)
dX.name,dX.mine=dK.name,true
cS(dX)end)
aj(dI,dh(dE,"Delete",12,dR.X.Offset+dG-62,dR.Y.Offset+dH+2,60,"TextMuted",function()
local dX,dY=b.Find(dK.name)
if dY then
table.remove(b.Saved,dY)end
b.Relist()
b.Save()
N(true)end,{Medium=true,Align=an.Right,Height=26}))end end
local dK=dj(dE,0,136)
local dL=dF-28
local function dM(dN,dO,dP,dQ,dR)
local dS=g(a("TextBox",{Name=dO,BackgroundTransparency=1,ClearTextOnFocus=false,Text="",PlaceholderText=dP,TextSize=13,TextXAlignment=an.Left,ClipsDescendants=true,Position=c(14,dN),Size=c(dL-112,36),ZIndex=8},dK),{TextColor3="TextPrimary",PlaceholderColor3="TextMuted",FontFace=function()
return aw.Medium end})
local dT
dT=dh(dK,dQ,13,14+dL-108,dN,108,z,function()
dR(dS,dT)end,{Align=an.Right,Height=36})
g(a("Frame",{Position=c(14,dN+37),Size=d(1,-28,0,1),BackgroundTransparency=.85,Visible=dN<80,ZIndex=5},dK),{BackgroundColor3="Rim"})
return dS,dT end
local dN,dO={},{}
local function dP(dQ,dR)
dN[dQ]=dN[dQ]or dQ.Text
local dS={}
dO[dQ],dQ.Text=dS,dR
at(1.6,function()
if dO[dQ]==dS and dQ.Parent then
dQ.Text=dN[dQ]end end)end
dM(10,"NewName","Name this look","Save",function(dQ,dR)
local dS=b.Current.paint.Window
local dT=b.CleanName(dQ.Text)
if dT==""then
dT=b.FreeName(dS and b.Describe(dS.stops)or"Look")elseif dT==b.DEFAULT_NAME or rawget(aI,dT)then
dT=b.FreeName(dT)end
local dU=b.Find(dT)
if dU then
dU.look=b.Copy(b.Current)elseif#b.Saved>=24 then
return dP(dR,"Full, delete one")else
aj(b.Saved,1,{name=dT,look=b.Copy(b.Current)})end
dQ.Text=""
b.Relist()
b.Save()
N(true)
dP(dR,"Saved")end)
dM(50,"MyCode","Share this look with a code","Copy my code",function(dQ,dR)
local dS=b.Encode(b.Current)
local dT=typeof(setclipboard)=="function"and setclipboard or typeof(toclipboard)=="function"and toclipboard
if dT and pcall(dT,dS)then
dP(dR,"Copied")else
dQ.Text=dS end end)
dM(90,"Paste","Paste a friend's code here","Use it",function(dQ,dR)
local dS=b.Decode(dQ.Text)
if not dS then
return dP(dR,"Not a code")end
cQ()
dQ.Text=""
dS.mine=true
cS(dS)
dP(dR,"Done")end)
N=function(dQ)
if not dQ then
return end
for dR,dS in ipairs(dI)do
dS:Destroy()end
table.clear(dI)
dJ({name="Now",look=b.Current},0,148)
for dR,dS in ipairs(b.Saved)do
dJ(dS,dR,148)end
dE.CanvasSize=c(0,148+math.ceil((#b.Saved+1)/2)*(dH+34)+6)end
N(true)end
local dE,dF,dG=nil,{},nil
local function dH(dI,dJ,dK)
local dL=dI:FindFirstChild("Arrow",true)
for dM,dN in ipairs(dL and dL:GetChildren()or{})do
if dK then
ac(dN,dK,{BackgroundTransparency=dJ})else
dN.BackgroundTransparency=dJ end end end
local function dI(dJ,dK,dL)
local dM=dJ[dK]
g(dJ,{[dK]=dL})
local dN=dJ[dK]
if dM==dN then
return end
dJ[dK]=dM
ac(dJ,h.Hover,{[dK]=dN})end
function W(dJ,dK,dL)
if typeof(dJ)=="string"then
for dM,dN in ipairs(y)do
if dN.Name==dJ then
dJ=dM end end end
if not y[dJ]then
dJ=1 end
if dK and b.PartNamed[dK]then
H=dK end
if dJ==1 then
B:ClosePopup()end
if dG then
dG()end
dG,N=nil,nil
local dM=O and dJ<O and-1 or 1
local dN=0
if M then
local dO=M
if dL then
dO:Destroy()else
dO.Interactable,dO.ScrollingEnabled=false,false
dN=dO.Position.X.Scale
dH(dO,1,h.Press)
ac(dO,h.Move,{Position=d(-dM,0,0,dO.Position.Y.Offset)})
at(h.Move.Time,function()
dO:Destroy()end)end end
O,G=dJ,dJ
dv(nil)
local dO=X.header+X.tabs+8
local dP=X.height-dO-58
M=a("ScrollingFrame",{Name="Page",BackgroundTransparency=1,Position=c(0,dO),Size=d(1,-4,0,dP),CanvasSize=d(),AutomaticCanvasSize=dJ~=5 and Enum.AutomaticSize.Y or Enum.AutomaticSize.None,ScrollingDirection=Enum.ScrollingDirection.Y,ScrollingEnabled=dJ~=1,ScrollBarThickness=dJ~=1 and 3 or 0,ScrollBarImageTransparency=.5,ZIndex=5},db)
g(M,{ScrollBarImageColor3="Glyph"})
dG=dx[dJ](M,dP)
if not dL then
M.Position=d(dN+dM,0,0,dO)
local dQ=M
dH(dQ,1)
at(h.Move.Time*.7,function()
if dQ.Parent then
dH(dQ,0,h.Hover)end end)
ac(M,h.Move,{Position=c(0,dO)})end
for dQ,dR in ipairs(dF)do
local dS=dQ==dJ
local dT=dS and"TextPrimary"or"TextMuted"
if dR.Icon then
dI(dR.Icon,dR.Icon:IsA"TextLabel"and"TextColor3"or"ImageColor3",dT)end
if dR.Label then
dI(dR.Label,"TextColor3",dT)end end
dE:SetTarget(aB+(dJ-1)*dE.length)
if dL then
dE:Snap()end end
local function dJ()
dl:ClearAllChildren()
dm:ClearAllChildren()
table.clear(dF)
local dK=X.kind=="side"
local function dL(dM,dN)
local dO=di(dl,"Close",dM-15,dN-15,30,30,function()
B.Customizing.Close()end)
for dP,dQ in ipairs{45,-45}do
local dR=g(a("Frame",{AnchorPoint=ab(.5,.5),Position=ag(.5,.5),Size=c(13,2),Rotation=dQ,ZIndex=9},dO),{BackgroundColor3="TextPrimary"})
al(dR,1)end end
if X.header>0 then
dg(dl,"Customize",20,aB+4,9,240,"TextPrimary",{Bold=true,Height=24})
dg(dl,"Tap any part of your menu to paint it",12,aB+4,33,320,"TextMuted",{Height=16})
dL(X.width-aB-15,30)elseif dK then
dL(X.width-aB-15,27)end
local dM=X.width-aB*2-(dK and 40 or 0)
local dN=dM/#y
local dO,dP=X.header+(X.header>0 and 0 or 8),X.tabs-(X.header>0 and 0 or 8)
local dQ=a("Frame",{Name="Lens",BackgroundTransparency=1,Position=c(aB,dO),Size=c(dN,dP),ZIndex=5},dl)
local dR=aY(dQ,e.TabRadius,5,true,true)
dE=bn(dQ,dR,{Axis="X",Width=dN,MaxStretch=26,StretchPerSpeed=.04,Squash=3,PressX=4,PressY=2})
for dS,dT in ipairs(y)do
local dU=a("TextButton",{Name=dT.Name,BackgroundTransparency=1,Position=c(aB+(dS-1)*dN,dO),Size=c(dN,dP),ZIndex=8},dl)
local dV={Icon=dT.Icon and A(dU,dT.Icon,19,9,"TextMuted")}
if not dT.Icon then
dV.Icon=dg(dU,"Aa",16,0,0,40,"TextMuted",{Align=an.Center,Bold=true,Height=20,Z=9})
dV.Icon.AnchorPoint=ab(.5,.5)end
if dV.Icon then
dV.Icon.Position=d(.5,0,dK and.5 or 0,dK and 0 or 17)end
if not(dK and dV.Icon)then
dV.Label=dg(dU,dT.Name,12,0,0,dN,"TextMuted",{Align=an.Center,Bold=true,Z=9})
dV.Label.Position=dV.Icon and c(0,dP-21)or d(0,0,.5,-9)end
dF[dS]=dV
dU.MouseButton1Down:Connect(function()
dE:SetPressed(true)end)
dU.MouseButton1Up:Connect(function()
dE:SetPressed(false)end)
dU.MouseLeave:Connect(function()
dE:SetPressed(false)end)
dU.MouseButton1Click:Connect(function()
if O==dS then
return end
ar"Tab"
W(dS)end)end
local function dS(dT,dU,dV,dW)
dg(di(dm,dT,aB+dU,6,dV,38,dW),dT,13,0,0,dV,"TextPrimary",{Bold=true,Align=an.Center,Height=38,Z=9})end
dS("Undo",0,62,function()
local dT=table.remove(L)
if dT then
cS(dT)end end)
dS("Surprise me",70,110,function()
cQ()
local dT=b.Copy(b.Current)
dT.name,dT.mine=nil,true
local dU,dV=math.random(),(math.random()<.5 and-1 or 1)*(.06+math.random()*.14)
local dW=math.random()<.2
local dX,dY=dW and.12+math.random()*.2 or.55+math.random()*.4,dW and.97 or.4+math.random()*.6
local dZ=(dU+.42+math.random()*.2)%1
dT.paint={Window={angle=45*math.random(0,7),stops={{color=Color3.fromHSV(dU,dX,dY),position=0},{color=Color3.fromHSV((dU+dV)%1,dX,dY*.92),position=1}}},Accent={angle=0,stops={{color=Color3.fromHSV(dZ,dW and.85 or.62,dW and.8 or 1),position=0},{color=Color3.fromHSV((dZ+.07)%1,dW and.75 or.5,dW and.92 or 1),position=1}}}}
cS(dT)end)
local dT=ai(124,X.width-aB*2-188)
local dU=g(a("TextButton",{Name="Done",Text="Done",TextSize=14,BackgroundColor3=i,AnchorPoint=ab(1,0),Position=d(1,-aB,0,6),Size=c(dT,38),ZIndex=8},dm),{FontFace=function()
return aw.Bold end})
dU.Text=""
am.Corner(dU,10,"ButtonCorner",9)
b.Hairline(dU)
g(a("UIGradient",{},dU),{Color=aV})
dg(dU,"Done",13,0,0,dT,aC,{Bold=true,Align=an.Center,Height=38,Z=9})
dU.MouseButton1Click:Connect(function()
ar"Close"
B.Customizing.Close()end)end
function V(dK)
local dL,dM=aS(),cB()
local dN,dO=D.Size.X.Offset,D.Size.Y.Offset
local dP=ae(dO,560,640)
local dQ=ai(aa.DPIScale,dL.X*.96/(dN+cp+bZ),dL.Y*e.ViewportFill/ad(dO,dP))
local dR=aF.TouchEnabled and not aF.KeyboardEnabled
local dS,dT,dU
if dQ>=(dR and.78 or.6)then
local dV=(dL.X-(dN+cp+bZ)*dQ)/2
dS={kind="wide",width=bZ,height=dP,header=60,tabs=50,scale=dQ,at=ab(dV+(dN+cp+bZ/2)*dQ,dL.Y/2)}
dT,dU=ab(dV+dN*dQ/2,dL.Y/2),dQ elseif dL.X>dL.Y then
local dV,dW=ae(af(dL.X*.45),300,400),ai(dL.Y-24,560)
local dX,dY=dL.X-dV-36,dL.Y-dM-12
dS={kind="side",width=dV,height=dW,header=0,tabs=46,scale=1,at=ab(dL.X-12-dV/2,dL.Y/2)}
dU=ai(dX/dN,dY/dO)
dT=ab(12+dX/2,dM+dY/2)else
local dV,dW=ai(dL.X-16,460),ae(af(dL.Y*.56),380,520)
local dX=dL.Y-dM-dW-24
dS={kind="tall",width=dV,height=dW,header=0,tabs=58,scale=1,at=ab(dL.X/2,dL.Y-8-dW/2)}
dU=ai((dL.X-20)/dN,dX/dO)
dT=ab(dL.X/2,dM+4+dX/2)end
local dV=not X or X.kind~=dS.kind or X.width~=dS.width or X.height~=dS.height
X=dS
cT.Size=c(dS.width,dS.height)
local dW={Position=c(dT.X,dT.Y)}
if dK then
D.Position,E.Scale=dW.Position,dU
cT.Position,da.Scale=c(dS.at.X,dS.at.Y),dS.scale else
ac(D,h.Move,dW)
ac(E,h.Move,{Scale=dU})
local dX=dS.kind=="tall"and ab(0,60)or ab(60,0)
cT.Position,da.Scale=c(dS.at.X+dX.X,dS.at.Y+dX.Y),dS.scale*.94
ac(cT,h.Move,{Position=c(dS.at.X,dS.at.Y)})
ac(da,h.Move,{Scale=dS.scale})end
if dV then
dJ()
W(O or G,nil,true)end end
B.Customizing={Place=function(dK)
V(dK)
if S then
task.defer(function()
if not T then
dv(S)end end)end end,Show=W,Refresh=function()
if N then
N(true)end end,Corner=function(dK)
dc.Corner.CornerRadius,de.CornerRadius=ap(0,dK),ap(0,dK)
dc.Specular.Size=d(1,-dK*4,0,1)
dc.Edge.SliceScale=ad(dK,1)/e.SliceBaseRadius end,Close=function(dK)
if T then
return end
T=true
B.Customizing,N=nil,nil
if P then
P:Disconnect()
P=nil
Y()end
if dG then
dG()end
for dL,dM in ipairs(U)do
dM:Disconnect()end
if Q then
Q=nil
b.Save()end
dn:Destroy()
dp:Destroy()
local dL=B:FitScale()
local dM=B.Phone and B.RestAt or B.KeepInReach(K,dL)
if dK then
B.CustomizeHome=nil
ac(D,h.Now,{Position=dM})
ac(E,h.Now,{Scale=dL})
D.Position,E.Scale=dM,dL
cT:Destroy()
return end
at(h.Move.Time,function()
if not B.Customizing then
B.CustomizeHome=nil end end)
B.GoingHome=ac(D,h.Move,{Position=dM})
ac(E,h.Move,{Scale=dL})
ac(da,h.Exit,{Scale=da.Scale*.9})
ac(cT,h.Exit,{Position=cT.Position+(X.kind=="tall"and c(0,X.height+40)or c(X.width+60,0))})
at(h.Exit.Time,function()
cT:Destroy()end)end}
O=y[I]and I or nil
if typeof(I)=="string"then
for dK,dL in ipairs(y)do
if dL.Name==I then
O=dK end end end
if J and b.PartNamed[J]then
H=J end
ar"Open"
V(false)
dp.Visible=false
at(h.Move.Time,function()
if not T and O==1 then
dv(dw(H))end end)end end end
local function da(i,j)
local k=bo("palette","")
if k then
return g(a("ImageLabel",{Name="Glyph",AnchorPoint=ab(.5,.5),Position=ag(.5,.5),Size=c(17,17),BackgroundTransparency=1,Image=aZ(),ImageRectOffset=k,ImageRectSize=ab(aG,aG),ZIndex=j},i),{ImageColor3="TextPrimary"})end
for l=-1,1 do
al(g(a("Frame",{AnchorPoint=ab(.5,.5),Position=d(.5,l*6,.5,l==0 and-3 or 2),Size=c(5,5),ZIndex=j},i),{BackgroundColor3=l==0 and"TextPrimary"or"Accent"}),3)end
return nil end
function aa:OpenCustomize(i,j)
local k=self.Window and self.Window._W
if k and k.OpenCustomize then
k.OpenCustomize(i,j)end end
function aa:CloseCustomize()
local i=self.Window and self.Window._W
if i and i.Customizing then
i.Customizing.Close()end end
function aE:AddPalette(i,j)
j=j or{}
local k,l,m,n=self.W,self:NextOrder(),true,nil
local o=self:Control{Type="Palette",Text=j.Text or"Accent Gradient"}
self:Mount(function()
n=a("Frame",{Name="Palette",BackgroundTransparency=1,Size=d(1,0,0,42),LayoutOrder=l,Visible=m})
g(ao(n,{Name="Label",Text=o.Text,FontFace=av,TextSize=13,Size=d(1,0,0,18)}),{TextColor3="TextSecondary"})
local p=a("TextButton",{Name="Ramp",AnchorPoint=ab(0,1),Position=d(0,0,1,0),Size=d(1,0,0,20),BackgroundColor3=aq(1,1,1),ZIndex=2},n)
am.Bind(a("UICorner",{},p),bY)
g(a("UIGradient",{},p),{Color=aV})
local q=g(am.Border(p,.6),{Color="Rim"})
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
aa:OpenCustomize("Paint","Accent")end
function o:SetVisible(p)
m=p
if n then
n.Visible=p end end
if i then
aa.Options[i]=o end
return o end
local cQ,cR,cS,cT
local db={Title="",Footer="",Icon=nil,Position=c(6,6),Size=c(760,600),AutoShow=true,Center=true,AlwaysOnTop=false,CornerRadius=14,NotifySide="Right",ShowCustomCursor=true,ToggleKeybind=Enum.KeyCode.RightControl,Brand="Fishy Studios",Theme=nil,ThemeSelect=nil,Blur=false,Bubble=true,Satellites=false,BubbleText=nil}
function aa:CreateWindow(i)
i=bO(db,i)
self.CornerRadius=i.CornerRadius
self.NotifySide=i.NotifySide
self.ShowCustomCursor=i.ShowCustomCursor
self.ToggleKeybind=i.ToggleKeybind
c7()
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
f[m]=n end end
bV()
i.OwnCornerRadius=i.CornerRadius
i.CornerRadius=b.Current.set.WindowCorner or i.CornerRadius
self.CornerRadius=i.CornerRadius
b5()
local k={AlwaysOnTop=i.AlwaysOnTop,Tabs={},ActiveTab=nil,OnTabOrderChanged=nil,OnThemeChanged=nil}
local l={Info=i,Window=k,Found={}}
self.Window=k
local m=b7()
local n=aa.IsMobile and ai(m.X,m.Y)<600
l.Phone,l.Shape=n,n and(m.X>m.Y and"side"or"up")or"desk"
if n then
e.SidebarWidth,e.HeaderButton,e.PageHeaderHeight,e.FooterHeight,e.PagePadding=172,36,48,0,10
e.HeaderReserve=e.PagePadding+e.HeaderButtons*e.HeaderButton+8 end
local o=b7()
local p=ab(i.Size.X.Scale*o.X+i.Size.X.Offset,i.Size.Y.Scale*o.Y+i.Size.Y.Offset)
p=ab(ad(p.X,e.MinWindow.X),ad(p.Y,e.MinWindow.Y))
local q=a("ScreenGui",{Name="FishyUI",ResetOnSpawn=false,IgnoreGuiInset=true,ClipToDeviceSafeArea=false,ZIndexBehavior=Enum.ZIndexBehavior.Sibling,DisplayOrder=i.AlwaysOnTop and 1000 or 100},nil)
self.ScreenGui=q
local r=a("Frame",{Name="Window",BackgroundTransparency=1,AnchorPoint=ab(.5,.5),Position=i.Center and ag(.5,.5)or(i.Position+c(p.X/2,p.Y/2)),Size=c(p.X,p.Y),Visible=false,ZIndex=1},q)
local s=a("UIScale",{Scale=1},r)
bj(r,22,"ShadowTransparency",0)
local t=a("Frame",{Name="Main",Size=ag(1,1),ClipsDescendants=true,ZIndex=1},r)
local u=ca(t,i.CornerRadius,50,true)
local v=a("Frame",{Name="Sheen",Size=d(1,0,.55,0),BackgroundColor3=aq(1,1,1),ZIndex=2},t)
local w=al(v,i.CornerRadius)
g(a("UIGradient",{Rotation=90},v),{Transparency=ct})
l.ScreenGui,l.Holder,l.Scale,l.Main=q,r,s,t
local x=a("Frame",{Name="Overlay",BackgroundTransparency=1,Size=ag(1,1),ZIndex=150},r)
local y=a("TextButton",{Name="Scrim",BackgroundTransparency=1,Position=c(-4000,-4000),Size=d(1,8000,1,8000),Visible=false,ZIndex=1},x)
l.Overlay=x
local z
function l:OpenPopup(A,B,C)
if z then
l:ClosePopup()end
l:HideTooltip()
A.ZIndex=10
A.Parent=x
if not A:FindFirstChild"PopupCatcher"then
a("TextButton",{Name="PopupCatcher",BackgroundTransparency=1,Size=ag(1,1),ZIndex=0},A)end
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
local function B()
local C=l:ToLocal(q.AbsolutePosition)
local D=C+aS()/s.Scale
return ad(0,C.X),ad(0,C.Y),ai(r.Size.X.Offset,D.X),ai(r.Size.Y.Offset,D.Y)end
function l:PlacePopup(C,D,E,F,G)
local H=l:ToLocal(D.AbsolutePosition)
local I=D.AbsoluteSize/s.Scale
local J=C.Size.X.Offset
local K,L,M,N=B()
if G and N-ad(L,e.PageHeaderHeight)>=F+16 then
L=ad(L,e.PageHeaderHeight)end
local O=J>=I.X-1 and H.X or(H.X+I.X-J)
local P=e.PagePadding
O=ai(ae(O,K+P,ad(K+P,M-J-P)),ad(M-J-P,P))
local Q=H.Y+I.Y+E
if Q+F>N-8 and H.Y-E-F>L+8 then
C.AnchorPoint=ab(0,1)
C.Position=c(O,ad(L+F+8,ai(H.Y-E,N-8)))else
C.AnchorPoint=ab(0,0)
C.Position=c(O,ai(ae(Q,L+8,ad(L+8,N-F-8)),ad(N,F+16)-F-8))end
return N-8-Q end
local C,D,E,F
local function G()
C=a("Frame",{Name="Tooltip",Size=c(0,0),AutomaticSize=Enum.AutomaticSize.XY,Visible=false,ZIndex=50},x)
local H=bk(C,8,20)
H.Edge.Position,H.Edge.Size=c(-9,-6),d(1,18,1,12)
H.Specular.Position=d(.5,0,0,-5)
a("UIPadding",{PaddingTop=ap(0,6),PaddingBottom=ap(0,6),PaddingLeft=ap(0,9),PaddingRight=ap(0,9)},C)
D=g(ao(C,{FontFace=av,TextSize=12,TextWrapped=true,TextTruncate=Enum.TextTruncate.None,AutomaticSize=Enum.AutomaticSize.Y,ZIndex=51}),{TextColor3="TextSecondary"})
E=a("UIScale",{Scale=1},C)
F=cw{{C,"BackgroundTransparency","PopupClear"},{H.Border,"Transparency","BorderTransparency"},{H.Specular,"BackgroundTransparency"},{H.Edge,"ImageTransparency","EdgeTransparency"},{D,"TextTransparency"}}end
local H,I,J=nil,0,0
function l:ShowTooltip(K,L)
H=K
I+=1
local M=I
at(os.clock()-J<.3 and.05 or.35,function()
if M~=I or H~=K or not K.Parent or next(bQ)then
return end
if z and not K:IsDescendantOf(z.Frame)then
return end
if not C then
G()end
D.Text=L
local N=ai(240,az(L,12,Enum.Font.GothamMedium)*1.05+2)
D.Size=c(N,0)
local O=l:ToLocal(K.AbsolutePosition)
local P=K.AbsoluteSize/s.Scale
local Q,R,S=B()
local T=O.Y+P.Y+6
local U=T+12+b6(L,12,N)+8>l:ToLocal(q.AbsolutePosition+aS()).Y
C.AnchorPoint=ab(0,U and 1 or 0)
C.Position=c(ae(O.X,Q+8,ad(Q+8,S-N-26)),U and O.Y-6 or T)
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
at(h.Exit.Time,function()
if L==I then
C.Visible=false end end)end
local K=a("Frame",{Name="BrandHeader",BackgroundTransparency=1,Position=c(e.SidebarInset+6,10),Size=d(0,e.SidebarWidth-e.SidebarInset*2,0,e.BrandHeight-14),ZIndex=6},t)
local L=i.Brand~=""
local M=g(ao(K,{Name="Title",Text=i.Title~=""and i.Title or"FishyUI",TextSize=16,AnchorPoint=ab(0,.5),Position=d(0,0,.5,L and-9 or 0),Size=d(1,0,0,20),ZIndex=6}),{TextColor3="TextPrimary"})
if L then
g(ao(K,{Name="Brand",Text=i.Brand,FontFace=av,TextSize=11,AnchorPoint=ab(0,.5),Position=d(0,0,.5,10),Size=d(1,0,0,14),ZIndex=6}),{TextColor3="TextMuted"})end
local N=e.PageHeaderHeight+2-e.SidebarPad
local O=a("ScrollingFrame",{Name="Sidebar",BackgroundTransparency=1,Position=c(e.SidebarInset-e.SidebarPad,N),CanvasSize=d(),ScrollBarThickness=0,ScrollingDirection=Enum.ScrollingDirection.Y,ZIndex=5},t)
local P=ap(0,e.SidebarPad)
a("UIPadding",{PaddingTop=P,PaddingBottom=P,PaddingLeft=P,PaddingRight=P},O)
local Q=g(a("Frame",{Name="SidePlate",Position=c(8,8),Size=d(0,e.SidebarWidth-8,1,-16),ZIndex=1},t),{BackgroundColor3=cE"Sidebar",BackgroundTransparency=function()
return b.Painted.Sidebar and.2 or 1-f.CardFill*.84 end})
am.Corner(Q,10,"CardCorner",12)
g(a("UIGradient",{},Q),aR("Sidebar",90))
local R=a("Frame",{Name="Content",BackgroundTransparency=1,Position=c(e.SidebarWidth,0),Size=d(1,-e.SidebarWidth,1,-e.FooterHeight),ClipsDescendants=true,ZIndex=5},t)
local S=a("Frame",{Name="DragLayer",BackgroundTransparency=1,Size=ag(1,1),ZIndex=100},r)
l.Sidebar,l.Content,l.DragLayer=O,R,S
local T=g(ao(t,{Name="Footer",Text=i.Footer,FontFace=av,TextSize=11,AnchorPoint=ab(0,1),Visible=not n,ZIndex=15}),{TextColor3="TextMuted"})
local function U()
if n then
return end
local V=e.SidebarWidth-e.SidebarInset*2-12
local W=az(T.Text,11,Enum.Font.GothamMedium)<=V
T.TextXAlignment=W and an.Left or an.Center
T.Position=W and d(0,e.SidebarInset+6,1,-14)or d(0,e.SidebarWidth,1,0)
T.Size=W and c(V,18)or d(1,-e.SidebarWidth-30,0,e.FooterHeight)
R.Size=d(1,-e.SidebarWidth,1,W and-15 or-e.FooterHeight)
O.Size=d(0,e.SidebarWidth-8,1,-N-(W and T.Text~=""and e.FooterHeight+6 or 8))end
U()
local V=a("TextButton",{Name="ResizeGrip",BackgroundTransparency=1,AnchorPoint=ab(1,1),Position=d(1,-2,1,-2),Size=c(e.ResizeGrip,e.ResizeGrip),Visible=not n,ZIndex=25},t)
local W={}
for X,Y in ipairs{{center=ab(9.5,9.5),size=ab(9,1.5),rotation=45},{center=ab(10.75,13),size=ab(5,1.5),rotation=0},{center=ab(13,10.75),size=ab(1.5,5),rotation=0}}do
aj(W,g(a("Frame",{AnchorPoint=ab(.5,.5),Position=c(Y.center.X,Y.center.Y),Size=c(Y.size.X,Y.size.Y),Rotation=Y.rotation,BackgroundTransparency=.35,ZIndex=26},V),{BackgroundColor3="Glyph"}))end
local X,Y
local function Z(_)
for dc,dd in ipairs(W)do
ac(dd,h.Hover,{BackgroundColor3=_ and f.Accent or f.Glyph,BackgroundTransparency=_ and 0 or.35})end end
V.MouseEnter:Connect(function()
Z(true)end)
V.MouseLeave:Connect(function()
if not X then
Z(false)end end)
V.InputBegan:Connect(function(_)
if not aK(_)or l.Customizing then
return end
X=true
Z(true)
local dc,dd,de,df=_.Position,r.Position,r.Size.X.Offset,r.Size.Y.Offset
aW(_,function(dg)
local dh=s.Scale
local di=aS()
local dj=dg-dc
local dk=ae(de+dj.X/dh,e.MinWindow.X,ad(e.MinWindow.X,di.X*e.ViewportFill/dh))
local dl=ae(df+dj.Y/dh,e.MinWindow.Y,ad(e.MinWindow.Y,di.Y*e.ViewportFill/dh))
r.Size=c(dk,dl)
r.Position=l.KeepInReach(d(dd.X.Scale,dd.X.Offset+(dk-de)*dh/2,dd.Y.Scale,dd.Y.Offset+(dl-df)*dh/2),dh)end,function()
X,Y=false,s.Scale
Z(false)end)end)
local function _(dc)
local dd,de=aS(),r.Size
return(e.HeaderReserve+e.Grip-de.X.Offset)*dc,dd.X-(e.SidebarInset+8+e.Grip)*dc,n and 6 or ae(dd.Y-de.Y.Offset*dc,0,cB()),dd.Y-(K.Position.Y.Offset+30)*dc end
local function dc(dd,de)
local df=aS()
return dd.X.Scale*df.X+dd.X.Offset-r.Size.X.Offset*de/2,dd.Y.Scale*df.Y+dd.Y.Offset-r.Size.Y.Offset*de/2 end
function l.KeepInReach(dd,de)
local df,dg=dc(dd,de)
local dh,di,dj,dk=_(de)
return dd+c(ad(dh,ai(df,di))-df,ad(dj,ai(dg,dk))-dg)end
local dd={Whole=true,x=0,y=0,vx=0,vy=0}
local function de(df,dg,dh)
dd.x,dd.y,dd.vx,dd.vy=r.Position.X.Offset,r.Position.Y.Offset,dg.X,dg.Y
dd.to,dd.stiffness,dd.seen=df,dh,r.Position
ak.Wake(dd)end
function dd:Step(df)
if r.Position~=self.seen then
return false end
local dg=self.to
self.x,self.vx=ak.Solve(self.x,self.vx,dg.X.Offset,self.stiffness,1,df)
self.y,self.vy=ak.Solve(self.y,self.vy,dg.Y.Offset,self.stiffness,1,df)
local dh=ah(self.x-dg.X.Offset)+ah(self.y-dg.Y.Offset)>.4 or ah(self.vx)+ah(self.vy)>6
self.seen=dh and d(dg.X.Scale,af(self.x+.5),dg.Y.Scale,af(self.y+.5))or dg
r.Position=self.seen
return dh end
local function df(dg,dh)
return dh*(1-math.exp(-dg/(dh*2.5)))end
local dg
local function dh(di,dj)
local dk=dc(r.Position,s.Scale)
local dl,dm=_(s.Scale)
if dk<dl-12 or dk>dm+12 then
if k.ActiveTab then
return l.EnterPill(dk<dl and"Left"or"Right",di)end end
dj=ab(ae(dj.X,-750,750),ae(dj.Y,-750,750))
local dn=l.KeepInReach(r.Position+c(dj.X*.08,dj.Y*.08),s.Scale)
dn=d(dn.X.Scale,af(dn.X.Offset+.5),dn.Y.Scale,af(dn.Y.Offset+.5))
dg,l.RestAt=dn,dn
de(dn,dj,as.Glide)end
local di
local function dj(dk,dl,dm)
di=dk
aW(dk,function(dn)
if di==dk then
dl(dn)end end,function(dn)
if di==dk then
dm(dn)end end)end
function l:BindDrag(dk)
dk.InputBegan:Connect(function(dl)
if not aK(dl)or l.Customizing then
return end
if l.GoingHome then
l.GoingHome:Cancel()end
if l.Shape=="up"then
return l.PullSheet(dl)end
dd.seen=nil
local dm,dn=dl.Position,r.Position
local dp,dq=dc(dn,s.Scale)
local dr,ds,dt,du=_(s.Scale)
dt,du=ai(dt,dq)-dq,ad(du,dq)-dq
local dv=false
dj(dl,function(dw)
local dx=dw-dm
dv=dv or dx.Magnitude>2
local dy=ae(dx.Y,dt,du)
dy+=math.sign(dx.Y-dy)*df(ah(dx.Y-dy),24)
r.Position=dn+c(dx.X,dy)end,function(dw)
if dv then
dh(dn,dw)end end)end)end
K.Active=true
l:BindDrag(K)
local dk,dl=1,nil
function l.PullSheet(dm)
dd.seen=nil
local dn=l.RestAt or r.Position
local dp,dq=dm.Position.Y-r.Position.Y.Offset+dn.Y.Offset,0
dj(dm,function(dr)
dq=dr.Y-dp
r.Position=dn+c(0,dq>0 and dq or-df(-dq,10))end,function(dr)
if dr.Y>-200 and(dq>90 or dq>12 and dr.Y>700)then
l.AfterPour=function()
r.Position=dn end
aa:Toggle(false)elseif dq~=0 then
de(dn,dr,as.Move)end end)end
function l.Arrange()
if not n then
return end
di,l.AfterPour=nil,nil
local dm=aS()
local dn=dm.Y>dm.X
local dp=dn and"up"or"side"
if l.Shape~=dp then
A()end
l.Shape=dp
if dn then
dk=ae((dm.X-12)/322,1,1.25)
local dq,dr=ai(dm.Y*.72,640),l:FitScale()
r.Size=c(af((dm.X-12)/dr),af(dq/dr))
r.Position=d(.5,0,1,-af(dq/2)-4)else
dk=ae((dm.X-16)/636,1,1.25)
local dq,dr=ai(dm.X-16,820),dm.Y-12
r.Size=c(af(dq/dk),af(dr/dk))
r.Position=l.KeepInReach(dg or ag(.5,.5),l:FitScale())end
l.RestAt=r.Position
s.Scale=l:FitScale()
K.Visible=not dn
local dq=0
if dn then
local dr=60
O.Position,O.Size=d(0,6,1,-dr-8),d(1,-12,0,dr+4)
O.ScrollingDirection=Enum.ScrollingDirection.X
Q.Position,Q.Size=d(0,6,1,-dr-6),d(1,-12,0,dr)
R.Position,R.Size=c(0,8),d(1,0,1,-dr-18)
if not dl then
dl=g(a("Frame",{Name="Grabber",AnchorPoint=ab(.5,0),Position=d(.5,0,0,6),Size=c(34,4),BackgroundTransparency=.5,ZIndex=22},t),{BackgroundColor3="Rim"})
al(dl,2)end else
local dr=bf.TopbarInset
local ds,dt=(dm.X-r.Size.X.Offset*dk)/2,6
local du=if dr.Min.X>ds+20 then ad(0,(dr.Max.Y-dt)/dk-8)else 0
local dv=e.BrandHeight+2+du
K.Position=c(e.SidebarInset+6,12+du)
O.Position,O.Size=c(8,dv-e.SidebarPad),d(0,e.SidebarWidth-8,1,-dv-8+e.SidebarPad)
O.ScrollingDirection=Enum.ScrollingDirection.Y
Q.Position,Q.Size=c(8,8),d(0,e.SidebarWidth-8,1,-16)
R.Position,R.Size=c(e.SidebarWidth,0),d(1,-e.SidebarWidth,1,0)
dq=ad(0,math.ceil((dr.Min.X-ds)/dk)-e.SidebarWidth-e.PagePadding)end
l.TitleIndent=dq
if dl then
dl.Visible=dn end
for dr,ds in ipairs{l.MinimizeButton,l.CustomizeButton,l.SearchButton}do
ds.Position=d(1,ds.Position.X.Offset,0,dn and 14 or 6)end
l.HeaderKey.Position=d(1,-10,0,dn and 17 or 9)
if l.ArrangeTabs then
l.ArrangeTabs()end end
local dm=g(a("Frame",{Name="HeaderKey",AnchorPoint=ab(1,0),Position=d(1,-e.PagePadding,0,15),Size=c(e.HeaderButtons*e.HeaderButton,30),BackgroundTransparency=.88,ZIndex=19},t),{BackgroundColor3="LensTint"})
al(dm,10)
g(a("UIStroke",{Transparency=.7},dm),{Color="Rim"})
for dn=1,e.HeaderButtons-1 do
g(a("Frame",{Name="Split",Position=d(dn/e.HeaderButtons,0,0,8),Size=d(0,1,1,-16),BackgroundTransparency=.8,ZIndex=20},dm),{BackgroundColor3="Rim"})end
l.HeaderKey=dm
local dn=cd(t,"Minimize",0)
local dp=g(a("Frame",{Name="Bar",AnchorPoint=ab(.5,.5),Position=ag(.5,.5),Size=c(11,2),ZIndex=21},dn),{BackgroundColor3="TextPrimary"})
al(dp,1)
dn.MouseEnter:Connect(function()
ac(dp,h.Hover,{Size=c(13,2)})end)
dn.MouseLeave:Connect(function()
ac(dp,h.Leave,{Size=c(11,2)})end)
dn.MouseButton1Click:Connect(function()
aa:Toggle(false)end)
local dq=cd(t,"Customize",1)
da(dq,21)
dq.MouseButton1Click:Connect(function()
aa:OpenCustomize()end)
local dr=cd(t,"Search",2)
local ds=aM(dr,"search",nil,15,21)
if ds then
ds.Position=ag(.5,.5)
g(ds,{ImageColor3="TextPrimary"})end
l.MinimizeButton,l.CustomizeButton,l.SearchButton=dn,dq,dr
function l:OnThemeChanged()end
setmetatable(self,{__index=function(dt,du)
if du~="KeybindFrame"or dt.Unloaded then
return nil end
dt.KeybindFrame=cO(q)
return rawget(dt,"KeybindFrame")end})
function l:FitScale()
if n then
return dk*ai(aa.DPIScale,l.Shape=="up"and 1.25 or 1)end
local dt=aS()
local du=r.Size
return ai(Y or aa.DPIScale,ad(.4,ai(dt.X*e.ViewportFill/du.X.Offset,dt.Y*e.ViewportFill/du.Y.Offset)))end
function k:_rescale()
Y=nil
l.Arrange()
if l.GoingHome then
l.GoingHome:Cancel()end
if l.Customizing then
return l.Customizing.Place(true)end
ac(s,h.Now,{Scale=l:FitScale()})
s.Scale=l:FitScale()
if not n then
r.Position=l.KeepInReach(r.Position,s.Scale)end end
au.Start()
cQ(l)
cR(l)
cS(l,dr)
cT(l)
l.Pods={}
l.OpenAttachments=function()end
l.PinControl=function()end
cP(l)
l.OpenCursors=function()end
bt,bu=nil,nil
b9(q)
k:_rescale()
local function dt()
bt,bu=nil,nil
k:_rescale()
l.OnViewportChanged()end
local du=bq.CurrentCamera
if du then
aa:GiveSignal(du:GetPropertyChangedSignal"ViewportSize":Connect(dt))end
aa:GiveSignal(q:GetPropertyChangedSignal"AbsoluteSize":Connect(dt))
if n then
aa:GiveSignal(bf:GetPropertyChangedSignal"TopbarInset":Connect(dt))end
aa:GiveSignal(aF.InputBegan:Connect(function(dv)
if not aa.PlayerActed and r.Visible and aK(dv)then
local dw,dx,dy=dv.Position,r.AbsolutePosition,r.AbsoluteSize
aa.PlayerActed=dw.X>=dx.X and dw.Y>=dx.Y and dw.X<=dx.X+dy.X and dw.Y<=dx.Y+dy.Y end
if aF:GetFocusedTextBox()then
return end
if dv.KeyCode==Enum.KeyCode.F and aF:IsKeyDown(Enum.KeyCode.LeftControl)then
l:OpenSearch()end
local dw=cZ(aa.ToggleKeybind)
if dw and dv.KeyCode==dw and not l.Listening then
aa:Toggle()end end))
function k:SetCornerRadius(dv)
aa.CornerRadius=dv
u.Corner.CornerRadius=ap(0,dv)
u.Specular.Size=d(1,-dv*4,0,1)
u.Edge.SliceScale=ad(dv,1)/e.SliceBaseRadius
w.CornerRadius=ap(0,dv)
if l.Customizing then
l.Customizing.Corner(dv)end end
function k:SetFooter(dv)
T.Text=dv
U()end
function k:SetTitle(dv)
M.Text=dv
l.RetitlePill(dv)end
function k:SetAlwaysOnTop(dv)
k.AlwaysOnTop=dv
q.DisplayOrder=dv and 1000 or 100 end
k._W=l
k.Holder=r
k.Main=t
function k:ShowSetup(dv)
if dv then
dv()else
aa:Toggle(true)end end
if i.AutoShow then
aa:Toggle(true)end
return k end
cQ=function(i)
local j,k,l,m,n=i.Window,i.Sidebar,i.Content,i.DragLayer,i.Scale
local o=e.SidebarPad
local p=e.SidebarWidth-8-o*2
local q
local function r(s,t)
local u={}
for v,w in ipairs(s)do
if w~=t then
aj(u,w)end end
return u end
local function s()
return 1-(1-cc())*.6 end
local t=a("Frame",{Name="Indicator",BackgroundTransparency=1,Size=d(1,0,0,e.TabHeight),Visible=false,ZIndex=6},k)
local u=aY(t,e.TabRadius,6,true)
bm(u,7,28,28).Position=d(0,e.RailX,.5,0)
local v=b.Grain(u,7,78,30,424,aN(0,1,.3,.9,1,.3),{ImageColor3="Accent",ImageTransparency=function()
return b.Faint(.25)end})
if v then
v.AnchorPoint=ab(1,.5)
v.Position=d(1,i.Phone and-6 or-30,.5,0)end
local w=bn(t,u,bM.TabLens)
w:SetTarget(function()
local x=j.ActiveTab
if not x then
return 0 end
return if q and q.tab==x then x.SlotY else x.Entry.Position.Y.Offset end)
local x,y,z
local function A()
if z then
return end
local B=a("Frame",{Name="DropSlot",BackgroundTransparency=1,Size=d(1,0,0,e.TabHeight),ZIndex=5},k)
x=g(a("Frame",{AnchorPoint=ab(.5,.5),Position=ag(.5,.5),Size=ag(1,1),BackgroundTransparency=1,ZIndex=5},B),{BackgroundColor3="LensTint"})
al(x,e.TabRadius)
y=g(a("UIStroke",{Transparency=1},x),{Color="Rim"})
z=bn(B,x,bM.Slot)
z:SetTarget(function()
return q and q.tab.SlotY or 0 end)end
local function B(C)
if not C.Open or#C.Sections==0 then
return 0 end
return e.DrawerPadTop+#C.Sections*e.SubHeight+e.DrawerPadBottom end
local function C(D)
return e.DrawerPadTop+(D-1)*e.SubHeight+(e.SubHeight-e.BeadHeight)/2 end
local function D(E)
local F={Whole=true,at=0,speed=0,to=0,drawer=0,pace=0,drawerTo=0}
function F:Step(G)
if q and q.tab==E then
return false end
self.at,self.speed=ak.Solve(self.at,self.speed,self.to,as.Move,1,G)
self.drawer,self.pace=ak.Solve(self.drawer,self.pace,self.drawerTo,as.Move,1,G)
if ah(self.at-self.to)+ah(self.drawer-self.drawerTo)>.3 or ah(self.speed)+ah(self.pace)>6 then
return true end
self.at,self.speed,self.drawer,self.pace=self.to,0,self.drawerTo,0
return false end
local G=aD()
function F:Render()
if q and q.tab==E then
return end
local H=af(self.at+.5)
if i.Shape=="up"then
return G(E.Entry,"Position",c(H,0))end
G(E.Entry,"Position",d(.5,0,0,H))
local I=af(self.drawer+.5)
G(E.Drawer,"Size",d(1,0,0,I))
G(E.Entry,"Size",d(1,0,0,e.TabHeight+I))end
function F:Go(H,I,J)
self.to,self.drawerTo=H,I
if J and(self.at~=H or self.drawer~=I)then
return ak.Wake(self)end
self.at,self.speed,self.drawer,self.pace=H,0,I,0 end
function F:Fresh()
G=aD()end
return F end
local E=nil
local F
local G=0
local function H(I,J)
local K=i.Holder.Size.X.Offset+k.Size.X.Offset-o*2
local L=#j.Tabs
G=af(L<=5 and K/ad(1,L)or ad(56,K/5.5))
for M,N in ipairs(J or j.Tabs)do
N.SlotY=(M-1)*G
N.Entry.AnchorPoint,N.Entry.Size=Vector2.zero,d(0,G,1,0)
N.Mover:Go(N.SlotY,0,I)
if not I then
N.Mover:Render()end end
k.CanvasSize=c(L*G+o*2,0)
E=L*G
local M=table.find(J or j.Tabs,j.ActiveTab)
if not M then
return end
if not F then
F=bm(k,5,44,27)end
F.Visible=true
local N={Position=c(af((M-.5)*G),19)}
if I then
ac(F,h.Move,N)else
F.Position=N.Position end
if q then
return end
local O={CanvasPosition=ab(ae((M-.5)*G-K/2,0,ad(0,L*G-K))*n.Scale,0)}
if I then
ac(k,h.Move,O)else
k.CanvasPosition=O.CanvasPosition end end
local function I(J,K)
if i.Shape=="up"then
return H(J,K)end
local L=0
for M,N in ipairs(K or j.Tabs)do
local O,P=N.Mover,B(N)
N.SlotY=L
if O.to~=L or O.drawerTo~=P or not J then
O:Go(L,P,J)
if not J then
O:Render()end end
L+=e.TabHeight+P+e.TabGap end
local M=ad(0,L-e.TabGap)
if M~=E then
E=M
k.CanvasSize=c(0,M+o*2)end
if J then
w:Wake(.7)else
w:Snap()end end
local function J(K,L)
local M=K==j.ActiveTab
local function N(O,P,Q)
if not L or O[P]~=Q then
ac(O,h.Hover,{[P]=Q})end end
N(K.Label,"TextColor3",M and f.TextPrimary or f.TextSecondary)
K.Label.FontFace=M and aw.Bold or aw.Medium
N(K.Mark,K.MarkColor,M and aC()or f.Glyph)
if K.MarkTile then
N(K.MarkTile,"BackgroundTransparency",M and 1 or.9)end
for O,P in ipairs(K.ChevronParts)do
N(P,K.ChevronColor,M and f.TextSecondary or f.TextMuted)end
N(K.Hover,"BackgroundTransparency",1)end
local function K()
for L,M in ipairs(j.Tabs)do
J(M)end end
local function L(M)
M.EffectToken+=1
local N=M.EffectToken
M.Fold(true)
M.BuildDrawer()
for O,P in ipairs(M.Sections)do
local Q=P.Label
Q.TextTransparency=1
Q.Position=c(e.LabelX+8,0)
at(.06+O*.035,function()
if M.EffectToken~=N then
return end
ac(Q,h.Enter,{TextTransparency=0,Position=c(e.LabelX,0)})end)end
M.BeadBody.BackgroundTransparency=1
at(.14,function()
if M.EffectToken~=N then
return end
ac(M.BeadBody,h.Enter,{BackgroundTransparency=s()})end)end
local function M(N)
N.EffectToken+=1
N.Fold(false)
if not N.Bead then
return end
ac(N.BeadBody,h.Exit,{BackgroundTransparency=1})
for O,P in ipairs(N.Sections)do
ac(P.Label,h.Exit,{TextTransparency=1,Position=c(e.LabelX,0)})end end
local N={Whole=true,at=0,speed=0,lag=0,lagSpeed=0,strip={}}
local function O(P,Q,R)
local S,T=i.Shape=="up",i.Holder.Size.Y.Offset+l.Size.Y.Offset
if S~=N.flat then
N:Finish()end
N.flat,N.full=S,S and i.Holder.Size.X.Offset or T
local U,V,W=N.strip,nil,false
for X,Y in ipairs(U)do
if Y.Tab==Q then
V,W=Y.At,true
table.remove(U,X)
break end end
if not V then
local X=R>0 and P or Q
V=R*(S and N.full or ai(T,X and X.Tall or T))end
for X,Y in ipairs(U)do
Y.At-=V end
if P then
aj(U,{Tab=P,At=-V})end
N.new,N.way,N.at=Q,R,N.at+V
N.lag,N.lagSpeed=W and 0 or 1,0
N:Render()
ak.Wake(N)end
function N:Step(P)
self.at,self.speed=ak.Solve(self.at,self.speed,0,as.Move,1,P)
self.lag,self.lagSpeed=ak.Solve(self.lag,self.lagSpeed,0,as.Glide,1,P)
if ah(self.at)>.4 or self.lag>.01 or ah(self.speed)>8 then
return true end
self.at,self.speed,self.lag,self.lagSpeed=0,0,0,0
return false end
function N:Place(P,Q,R,S)
P.Page.Position=self.flat and c(Q,0)or c(0,Q)
if self.flat or i.Phone or not P.Left or not R then
return end
P.Left.Position,P.Right.Position=c(0,R),d(.5,e.ColumnGap/2,0,S)end
function N:Render()
if not self.new then
return end
local P,Q=af(self.at+.5),self.way*self.lag
self:Place(self.new,P,af(Q*14+.5),af(Q*40+.5))
for R=#self.strip,1,-1 do
local S=self.strip[R]
if ah(P+S.At)>=self.full-1 or self.at==0 then
S.Tab.Page.Visible=false
self:Place(S.Tab,0,0,0)
table.remove(self.strip,R)else
self:Place(S.Tab,P+S.At)end end end
function N:Finish()
self.at,self.speed,self.lag,self.lagSpeed=0,0,0,0
self:Render()end
local function P(Q,R,S)
local T=Q.ActiveSection
if T==R then
return end
Q.ActiveSection=R
if not Q.Bead then
return end
if T then
ac(T.Label,h.Hover,{TextColor3=f.TextMuted})end
Q.Bead:SetTarget(C(R.Index))
if S then
R.Label.TextColor3=f.TextPrimary
Q.Bead:Snap()else
ac(R.Label,h.Hover,{TextColor3=f.TextPrimary})end end
local function Q()
local R=k.CanvasPosition
return(i.Shape=="up"and R.X or R.Y)/n.Scale end
local function R(S)
local T=k.Position
if i.Shape=="up"then
return ab(T.X.Offset+o+S-Q(),i.Holder.Size.Y.Offset+T.Y.Offset+o)end
return ab(T.X.Offset+o,T.Y.Offset+o+S-Q())end
local function S(T)
if not z then
return end
if T then
z:Snap()end
ac(x,T and h.Enter or h.Exit,{BackgroundTransparency=T and.94 or 1})
ac(y,T and h.Enter or h.Exit,{Transparency=T and.55 or 1})end
local function T(U,V)
local W=0
for X,Y in ipairs(V)do
local Z=if i.Shape=="up"then G else e.TabHeight+e.TabGap+B(Y)
if U<W+Z/2 then
return X end
W+=Z end
return#V+1 end
local U={Whole=true,x=0,y=0,vx=0,vy=0}
function U:Step(V)
local W=q
if not W then
return false end
local X,Y=W.tab,i.Shape=="up"
if W.releasing then
local Z=R(X.SlotY)
self.x,self.vx=ak.Solve(self.x,self.vx,Z.X,as.Move,1,V)
self.y,self.vy=ak.Solve(self.y,self.vy,Z.Y,as.Move,1,V)
if ah(Z.X-self.x)+ah(Z.Y-self.y)>.4 or ah(self.vx)+ah(self.vy)>8 then
return true end
W.releasing()
return false end
self.x,self.y=W.start.X+W.dx,W.start.Y+W.dy
local Z=k.Position
local _=Y and i.Holder.Size.X.Offset+k.Size.X.Offset or i.Holder.Size.Y.Offset+k.Size.Y.Offset
_-=o*2
local dc=(Y and self.x-Z.X.Offset or self.y-Z.Y.Offset)-o
local dd,de=Y and G or e.TabHeight,ad(0,(E or 0)-_)
local df=if dc<16 then dc-16 elseif dc+dd>_-16 then dc+dd-_+16 else 0
local dg=Q()
local dh=ae(dg+ae(df*12,-520,520)*V,0,de)
local di=df~=0 and ah(dh-dg)>.01
if di then
k.CanvasPosition=(Y and ab(dh,0)or ab(0,dh))*n.Scale end
local dj=Y and ah(W.dy)>90 or not Y and self.x-Z.X.Offset>p*.75
local dk=r(W.first,X)
local dl=dj and W.slot0 or T(dc+dh,dk)
if dl~=W.slot then
W.slot=dl
aj(dk,dl,X)
W.order=dk
I(true,dk)
ar"Tick"end
return di end
function U:Render()
if not q then
return end
q.tab.Entry.Position=c(af(self.x+q.width/2+.5),af(self.y+.5))
w:Wake(.1)
if z then
z:Wake(.1)end end
local function V(W)
if q then
return end
i:ClosePopup()
i:HideTooltip()
local X,Y=i.Shape=="up",W.Open
if Y then
W.Open=false
W.EffectToken+=1
W.Fold(false)end
if W.Bead then
W.BeadBody.BackgroundTransparency=1
for Z,_ in ipairs(W.Sections)do
_.Label.TextTransparency=1 end end
local Z=R(X and W.Entry.Position.X.Offset or W.Entry.Position.Y.Offset)
local _=X and G or p
q={tab=W,width=_,wasOpen=Y,start=Z,dx=0,dy=0,first=table.clone(j.Tabs),order=j.Tabs,began=os.clock()}
q.slot0=table.find(j.Tabs,W)
q.slot=q.slot0
U.x,U.y,U.vx,U.vy=Z.X,Z.Y,0,0
W.Entry.Parent,W.Entry.AnchorPoint=m,ab(.5,0)
W.Entry.Size=c(_,X and k.Size.Y.Offset-o*2 or e.TabHeight)
W.Drawer.Size=d(1,0,0,0)
W.Entry.Position=c(Z.X+_/2,Z.Y)
W.EntryScale=W.EntryScale or a("UIScale",{Scale=1},W.Entry)
W.LiftShadow=W.LiftShadow or bj(W.Entry,14,1,8)
ac(W.EntryScale,h.Enter,{Scale=e.LiftScale})
ac(W.LiftShadow,h.Enter,{ImageTransparency=.35})
W.LiftRim=W.LiftRim or g(a("UIStroke",{ApplyStrokeMode=Enum.ApplyStrokeMode.Border,Transparency=1},W.Button),{Color="Rim"})
ac(W.LiftRim,h.Enter,{Transparency=.35})
ac(W.Label,h.Hover,{TextColor3=f.TextPrimary})
ac(W.Mark,h.Hover,{[W.MarkColor]=f.Accent})
W.Button.BackgroundColor3=a9(.3)
ac(W.Button,h.Press,{BackgroundTransparency=.04})
w:SetPressed(false)
k.ScrollingEnabled=false
if not X then
A()
if j.ActiveTab~=W then
S(true)end end
ar"Lift"
I(true)
ak.Wake(U)end
local function W(X,Y,Z)
local _=q
if not _ then
return end
local dc=_.tab
if Z then
_.order=_.first
I(true,_.order)end
local function dd()
if q~=_ then
return end
q=nil
local de=_.order~=j.Tabs
if de then
de=false
for df,dg in ipairs(_.order)do
de=de or j.Tabs[df]~=dg end end
j.Tabs=_.order
dc.Entry.Parent,dc.Entry.AnchorPoint=k,i.Shape=="up"and Vector2.zero or ab(.5,0)
dc.Mover:Fresh()
dc.Mover:Go(dc.SlotY,0)
dc.Mover:Render()
ac(dc.EntryScale,h.Move,{Scale=1})
ac(dc.LiftShadow,h.Move,{ImageTransparency=1})
ac(dc.Button,h.Move,{BackgroundTransparency=1}).Completed:Connect(function()
if not(q and q.tab==dc)then
dc.Button.BackgroundColor3=f.LensTint end end)
ac(dc.LiftRim,h.Move,{Transparency=1})
S(false)
k.ScrollingEnabled=true
if _.wasOpen and j.ActiveTab==dc and#dc.Sections>0 then
dc.Open=true
L(dc)end
I(not X)
K()
if not de then
return end
local df=j:GetTabOrder()
if j.OnTabOrderChanged then
return task.spawn(j.OnTabOrderChanged,df)end
ay.TabOrder[i.Info.Title]=df
bb()end
if X then
return dd()end
if _.releasing then
return end
_.releasing=dd
Y=Y/n.Scale
U.vx,U.vy=ae(Y.X,-900,900),ae(Y.Y,-900,900)
ar"Drop"
ak.Wake(U)end
i.EndTabDrag=function()
W(true)end
local X=false
local function Y()
local Z=ay.TabOrder[i.Info.Title]
if X or typeof(Z)~="table"then
return end
X=true
task.defer(function()
X=false
if not aa.Unloaded and not j.OnTabOrderChanged and not j.Ordered then
j:_order(Z)end end)end
function j:AddTab(Z,_,dc)
if typeof(Z)=="table"then
_,dc,Z=Z.Icon,Z.Description,Z.Name end
local dd=ci(i)
dd.Name=Z
local de=setmetatable({Name=Z,Description=dc,Sections={},Open=false,EffectToken=0,SlotY=0,CardOrder=0},dd.Meta)
de.Host=dd
local function df()
return j.ActiveTab==de end
local dg=a("Frame",{Name="Tab_"..Z,AnchorPoint=ab(.5,0),BackgroundTransparency=1,Size=d(1,0,0,e.TabHeight),ZIndex=10},k)
local dh=g(a("TextButton",{Name="Button",BackgroundTransparency=1,Size=d(1,0,0,e.TabHeight),ZIndex=10},dg),{BackgroundColor3="LensTint"})
al(dh,e.TabRadius)
local di=dh
local function dj()
return df()and aC()or f.Glyph end
local dk,dl=cC(_),nil
if not dk then
dl=bo(_,Z)
dk=dl and aZ()end
if dk then
de.IconImage=g(a("ImageLabel",{Name="Icon",AnchorPoint=ab(.5,.5),Position=d(0,e.RailX,.5,0),Size=c(e.IconSize+2,e.IconSize+2),BackgroundTransparency=1,Image=dk,ImageRectOffset=dl or Vector2.zero,ImageRectSize=dl and ab(aG,aG)or Vector2.zero,ScaleType=Enum.ScaleType.Fit,ZIndex=11},dh),{ImageColor3=dj})
de.Mark,de.MarkColor=de.IconImage,"ImageColor3"else
de.MarkTile=g(a("Frame",{Name="Icon",AnchorPoint=ab(.5,.5),Position=d(0,e.RailX,.5,0),Size=c(22,22),ZIndex=11},dh),{BackgroundColor3="LensTint",BackgroundTransparency=function()
return df()and 1 or.9 end})
al(de.MarkTile,7)
de.Mark,de.MarkColor=g(ao(de.MarkTile,{Text=b.Initial(Z),TextSize=12,TextXAlignment=an.Center,TextTruncate=Enum.TextTruncate.None,Size=ag(1,1),ZIndex=12},true),{TextColor3=dj}),"TextColor3"end
de.Label=g(ao(dh,{Name="Label",Text=Z,TextSize=14,Position=c(e.LabelX,0),Size=d(1,-(e.LabelX+28),1,0),ZIndex=11}),{TextColor3=function()
return df()and f.TextPrimary or f.TextSecondary end,FontFace=function()
return df()and aw.Bold or aw.Medium end})
de.Fold,de.Chevron,de.ChevronParts,de.ChevronColor=bX(dh,11,function()
return df()and f.TextSecondary or f.TextMuted end)
de.Chevron.Visible=false
local dm=a("Frame",{Name="Drawer",BackgroundTransparency=1,ClipsDescendants=true,Position=c(0,e.TabHeight),Size=d(1,0,0,0),ZIndex=10},dg)
de.Entry,de.Button,de.Hover,de.Drawer=dg,dh,di,dm
local dn,dp,dq,dr
local ds=0
if i.Phone then
dc=nil end
dd:Mount(function()
dn=a("Frame",{Name="Page_"..Z,BackgroundTransparency=1,Size=ag(1,1),Visible=j.ActiveTab==de,ZIndex=5})
local dt=a("Frame",{Name="Header",BackgroundTransparency=1,Active=true,Size=d(1,0,0,e.PageHeaderHeight),ZIndex=5},dn)
i:BindDrag(dt)
de.PageTitle=g(ao(dt,{Name="Title",Text=Z,TextSize=20,Position=c(e.PagePadding+4,dc and 9 or 0),Size=d(1,-(e.PagePadding+e.HeaderReserve),0,dc and 24 or e.PageHeaderHeight),ZIndex=6}),{TextColor3="TextPrimary"})
if i.Phone then
i.PlaceTitle(de)end
if dc then
g(ao(dt,{Text=dc,FontFace=av,TextSize=12,Position=c(e.PagePadding+4,33),Size=d(1,-(e.PagePadding+e.HeaderReserve),0,16),ZIndex=6}),{TextColor3="TextMuted"})end
dp=a("ScrollingFrame",{Name="Scroller",BackgroundTransparency=1,Position=c(0,e.PageHeaderHeight),Size=d(1,-4,1,-e.PageHeaderHeight),CanvasSize=d(),AutomaticCanvasSize=Enum.AutomaticSize.Y,ScrollBarThickness=3,ScrollBarImageTransparency=.6,ScrollingDirection=Enum.ScrollingDirection.Y,ZIndex=5},dn)
g(dp,{ScrollBarImageColor3="Glyph"})
a("UIPadding",{PaddingTop=ap(0,2),PaddingBottom=ap(0,i.Phone and e.PagePadding or 2),PaddingLeft=ap(0,e.PagePadding),PaddingRight=ap(0,e.PagePadding-4)},dp)
a("UIListLayout",{Padding=ap(0,e.ColumnGap),SortOrder=Enum.SortOrder.LayoutOrder},dp)
local du=a("Frame",{Name="Columns",BackgroundTransparency=1,Size=d(1,0,0,0),AutomaticSize=Enum.AutomaticSize.Y,LayoutOrder=2},dp)
local function dv(dw)
local dx=a("Frame",{Name=dw,BackgroundTransparency=1,Position=d(dw=="Left"and 0 or.5,dw=="Left"and 0 or e.ColumnGap/2,0,0),Size=d(.5,-e.ColumnGap/2,0,0),AutomaticSize=Enum.AutomaticSize.Y},du)
a("UIListLayout",{Padding=ap(0,e.ColumnGap),SortOrder=Enum.SortOrder.LayoutOrder},dx)
return dx end
dq,dr=dv"Left",dv"Right"
de.Columns,de.Left,de.Right=du,dq,dr
if i.Phone then
i.ArrangeColumns(de)end
de.Page,de.Scroller=dn,dp
dp:GetPropertyChangedSignal"CanvasPosition":Connect(function()
if os.clock()<ds or#de.Sections==0 then
return end
local dw,dx=dp.AbsolutePosition.Y,n.Scale
local dy=de.Sections[1]
local dz=dy.Box.Card.AbsolutePosition.Y
for dA,dB in ipairs(de.Sections)do
local dC=if dB==de.Sections[1]then dz else dB.Box.Card.AbsolutePosition.Y
if(dC-dw)/dx<=48 and dC>=dz then
dy,dz=dB,dC end end
P(de,dy,false)end)end)
dd.Attach=function()
dn.Parent=l end
local function dt(du)
local dv=du.Box.Card.AbsolutePosition.Y-dp.AbsolutePosition.Y+dp.CanvasPosition.Y-2*n.Scale
local dw=ad(0,dp.AbsoluteCanvasSize.Y-dp.AbsoluteSize.Y)
ds=os.clock()+h.Move.Time+.05
ac(dp,h.Move,{CanvasPosition=ab(0,ae(dv,0,dw))})end
function de:_reveal(du,dv)
if not du or not dp then
return end
local dw,dx=du.AbsolutePosition.Y-dp.AbsolutePosition.Y,dp.AbsoluteSize.Y
local dy=ad(0,dp.AbsoluteCanvasSize.Y-dx)
if dw<0 or dw+du.AbsoluteSize.Y>dx then
ac(dp,h.Move,{CanvasPosition=ab(0,ae(dp.CanvasPosition.Y+dw-dx*.3,0,dy))})end
if not dv then
return end
local dz=a("Frame",{Name="Mark",BackgroundTransparency=1,Position=c(-6,-3),Size=d(1,12,1,6),ZIndex=9},du)
al(dz,8)
local dA=g(a("UIStroke",{Thickness=1.5,Transparency=1},dz),{Color="Accent"})
ac(dA,h.Enter,{Transparency=.1})
at(1.2,function()
ac(dA,h.Move,{Transparency=1})end)
at(1.2+h.Move.Time,function()
dz:Destroy()end)end
function de:Show()
if q then
return end
i:ClosePopup()
i:HideTooltip()
if j.ActiveTab==de then
if#de.Sections>0 and not i.Phone then
de.Open=not de.Open
if de.Open then
L(de)else
M(de)end
I(true)end
return end
local du=j.ActiveTab
aA.Release()
if du and du.Host.Built then
du.Tall=e.PageHeaderHeight+du.Scroller.AbsoluteCanvasSize.Y/n.Scale+10 end
dd.Scope.hidden=false
dd:Build()
cX(dd.Scope)
dd:CatchUp()
j.ActiveTab=de
ar"Tab"
for dv,dw in ipairs(j.Tabs)do
if dw~=de and dw.Open then
dw.Open=false
M(dw)end end
if du then
du.Host.Scope.hidden=true end
dn.Visible=true
O(du and du.Host.Built and du or nil,de,du and table.find(j.Tabs,de)<table.find(j.Tabs,du)and-1 or 1)
if#de.Sections>0 and not i.Phone then
de.Open=true
L(de)end
I(true)
if du then
J(du)end
J(de)end
dh.MouseEnter:Connect(function()
if j.ActiveTab~=de and not q then
ac(di,h.Hover,{BackgroundTransparency=.94})
ac(de.Label,h.Hover,{TextColor3=f.TextPrimary})end end)
dh.MouseLeave:Connect(function()
if q and q.tab==de then
return end
ac(di,h.Leave,{BackgroundTransparency=1})
if j.ActiveTab~=de then
ac(de.Label,h.Leave,{TextColor3=f.TextSecondary})end
w:SetPressed(false)end)
dh.MouseButton1Down:Connect(function()
if j.ActiveTab==de and not q then
w:SetPressed(true)end
dd:Build()end)
dh.MouseButton1Up:Connect(function()
w:SetPressed(false)end)
dh.MouseButton1Click:Connect(function()
if de.SuppressClick then
de.SuppressClick=false
return end
de:Show()end)
dh.InputBegan:Connect(function(du)
if not aK(du)or q then
return end
de.SuppressClick=false
local dv,dw=du.UserInputType==Enum.UserInputType.Touch,du.Position
local dx,dy,dz=false,false,nil
local function dA()
if q or dy or aa.Unloaded or#j.Tabs<2 then
return end
dx,de.SuppressClick=true,true
V(de)end
if dv then
dz=at(e.DragHold,dA)end
aW(du,function(dB)
local dC=dB-dw
if not dx and not dy and dC.Magnitude>=e.DragSlop then
if dv then
dy=true else
dA()end end
if not dx or not q or q.releasing then
return end
q.dx,q.dy=dC.X/n.Scale,dC.Y/n.Scale
ak.Wake(U)end,function(dB,dC)
if dz then
pcall(task.cancel,dz)end
if not dx or not q then
return end
local dD=q.slot==q.slot0 and os.clock()-q.began<.25
W(dD,dB,dC)
if dD and not dC then
de:Show()end end)end)
local function du(dv)
local dw=a("TextButton",{Name="Sub_"..dv.Name,BackgroundTransparency=1,Position=c(0,e.DrawerPadTop+(dv.Index-1)*e.SubHeight),Size=d(1,0,0,e.SubHeight),ZIndex=11},dm)
dv.Label=g(ao(dw,{Name="Label",Text=dv.Title,FontFace=av,TextSize=13,TextTransparency=de.Open and 0 or 1,Position=c(e.LabelX,0),Size=d(1,-(e.LabelX+8),1,0),ZIndex=12}),{TextColor3=function()
return de.ActiveSection==dv and f.TextPrimary or f.TextMuted end})
dw.MouseEnter:Connect(function()
if de.ActiveSection~=dv then
ac(dv.Label,h.Hover,{TextColor3=f.TextSecondary})end end)
dw.MouseLeave:Connect(function()
if de.ActiveSection~=dv then
ac(dv.Label,h.Leave,{TextColor3=f.TextMuted})end end)
dw.MouseButton1Click:Connect(function()
P(de,dv,false)
dt(dv)end)end
local function dv()
local dw=a("Frame",{Name="Bead",BackgroundTransparency=1,Position=c(e.LabelX-12,0),Size=d(1,12-e.LabelX,0,e.BeadHeight),ZIndex=11},dm)
local dx=aY(dw,8,11)
g(dx,{BackgroundTransparency=function()
return de.Open and s()or 1 end})
return dw,dx end
function de.BuildDrawer()
if de.Bead then
return end
local dw,dx=dv()
de.BeadBody=dx
de.Bead=bn(dw,de.BeadBody,bM.Bead)
for dy,dz in ipairs(de.Sections)do
du(dz)end
if de.ActiveSection then
de.Bead:SetTarget(C(de.ActiveSection.Index))
de.Bead:Snap()end end
local function dw(dx,dy)
local dz=#de.Sections+1
local dA={Name=dx,Title=dx,Index=dz,Box=dy}
aj(de.Sections,dA)
if dz==1 then
de.Chevron.Visible=not i.Phone end
if not de.ActiveSection then
de.ActiveSection=dA end
if de.Bead then
du(dA)end
if j.ActiveTab==de and not de.Open and not i.Phone then
de.Open=true
de.BuildDrawer()
de.Fold(true)
de.BeadBody.BackgroundTransparency=s()
for dB,dC in ipairs(de.Sections)do
dC.Label.TextTransparency=0 end end
if i.Shape~="up"then
I(false)end
return dA end
local function dx()
de.CardOrder+=1
return de.CardOrder end
function de:AddLeftGroupbox(dy,dz,dA,dB,dC)
local dD=cn(i,dd,function()
return dq end,dy,dz,dx(),dA,dB,dC)
dw(dy,dD)
return dD end
function de:AddRightGroupbox(dy,dz,dA,dB,dC)
local dD=cn(i,dd,function()
return dr end,dy,dz,dx(),dA,dB,dC)
dw(dy,dD)
return dD end
local function dy(dz,dA)
local dB=cN(i,dd,dz,dx())
local dC=dw(dA or"Tabbox",dB)
local dD=dB.AddTab
function dB:AddTab(dE)
local dF=dD(dB,dE)
if not dA then
local dG={}
for dH,dI in ipairs(dB.Tabs)do
aj(dG,dI.Name)end
dC.Title=table.concat(dG," / ")
if dC.Label then
dC.Label.Text=dC.Title end end
return dF end
return dB end
function de:AddLeftTabbox(dz)
return dy(function()
return dq end,dz)end
function de:AddRightTabbox(dz)
return dy(function()
return dr end,dz)end
local dz,dA
local function dB(dC)
local function dD()
return if dz.IsNormal then ba()else f.Warning end
if not dA then
if dC.Visible==false then
return end
local dE=a("Frame",{Name="WarningBox",Size=d(1,0,0,0),AutomaticSize=Enum.AutomaticSize.Y,LayoutOrder=1,Visible=false},dp)
g(bT(dE,e.CardRadius),{Color=dD,Transparency=function()
return.6 end})
local dF=a("Frame",{BackgroundTransparency=1,Size=d(1,0,0,0),AutomaticSize=Enum.AutomaticSize.Y},dE)
a("UIPadding",{PaddingTop=ap(0,11),PaddingBottom=ap(0,12),PaddingLeft=ap(0,52),PaddingRight=ap(0,14)},dF)
bc(dF,2)
local dG=g(a("Frame",{Name="Tile",BackgroundTransparency=.8,Position=c(12,12),Size=c(28,28),ZIndex=3},dE),{BackgroundColor3=dD})
al(dG,8)
dA={Box=dE,Tile=dG}
dA.Title=g(ao(dF,{TextSize=14,Size=d(1,0,0,18),LayoutOrder=1}),{TextColor3="TextPrimary"})
dA.Text=g(ao(dF,{FontFace=av,TextSize=13,RichText=true,TextWrapped=true,TextTruncate=Enum.TextTruncate.None,TextYAlignment=Enum.TextYAlignment.Top,Size=d(1,0,0,0),AutomaticSize=Enum.AutomaticSize.Y,LayoutOrder=2}),{TextColor3="TextSecondary"})end
local dE=if dC.IsNormal then"info"else"triangle-alert"
if dA.Name~=dE then
dA.Name=dE
if dA.Sign then
dA.Sign:Destroy()end
dA.Sign=aM(dA.Tile,dE,nil,17,4)
if dA.Sign then
dA.Sign.Position=ag(.5,.5)
g(dA.Sign,{ImageColor3=dD})else
dA.Sign=g(ao(dA.Tile,{Text=dC.IsNormal and"i"or"!",TextSize=15,TextXAlignment=an.Center,Size=ag(1,1),ZIndex=4}),{TextColor3=dD})end
dA.Tile.BackgroundColor3=dD()
dA.Box:FindFirstChildOfClass"UIStroke".Color=dD()end
dA.Box.Visible=dC.Visible~=false
dA.Title.Text=dC.Title or"Notice"
dA.Text.Text=dC.Text or""end
function de:UpdateWarningBox(dC)
local dD=dz~=nil
dz=bO(dz or{},dC)
dz.Visible=(dC or{}).Visible
if dd.Built then
dB(dz)elseif not dD then
dd:Mount(function()
dB(dz)end)end end
function de:SelectSection(dC)
for dD,dE in ipairs(de.Sections)do
if dE.Name==dC then
dd:Build()
P(de,dE,false)
dt(dE)
return end end end
de.Mover=D(de)
W(true)
aj(j.Tabs,de)
Y()
if not j.ActiveTab then
j.ActiveTab=de
dd.Scope.hidden=false
dd:Schedule()
t.Visible=i.Shape~="up"end
if i.Shape=="up"then
i.DressTab(de)end
I(false)
J(de,true)
return de end
function i.DressTab(Z)
local _=i.Shape=="up"
local dc,dd=Z.Button:FindFirstChild"Icon",Z.Label
Z.Button.Size=_ and ag(1,1)or d(1,0,0,e.TabHeight)
if dc then
dc.Position=_ and d(.5,0,0,19)or d(0,e.RailX,.5,0)end
a7[dd],dd.TextSize=nil,_ and 11 or 14
if not _ then
a_(dd)end
dd.TextXAlignment=_ and an.Center or an.Left
dd.Position=_ and c(1,35)or c(e.LabelX,0)
dd.Size=_ and d(1,-2,0,15)or d(1,-(e.LabelX+20),1,0)
if not _ then
Z.Entry.AnchorPoint=ab(.5,0)end end
function i.ArrangeColumns(Z)
local _=Z.Columns
if not _ then
return end
local dc,dd=i.Shape=="up",_:FindFirstChildOfClass"UIListLayout"
if dc and not dd then
a("UIListLayout",{Padding=ap(0,e.ColumnGap),SortOrder=Enum.SortOrder.LayoutOrder},_)elseif dd and not dc then
dd:Destroy()end
for de,df in ipairs{"Left","Right"}do
local dg=_[df]
dg.LayoutOrder=de
dg.Size=dc and ag(1,0)or d(.5,-e.ColumnGap/2,0,0)
dg.Position=dc and d()or d(de==1 and 0 or.5,de==1 and 0 or e.ColumnGap/2,0,0)end end
function i.PlaceTitle(Z)
local _=e.PagePadding+4+(i.TitleIndent or 0)
Z.PageTitle.Position=c(_,0)
Z.PageTitle.Size=d(1,-(_+e.HeaderReserve),0,e.PageHeaderHeight)end
function i.ArrangeTabs()
if q then
i.EndTabDrag()end
local Z=i.Shape=="up"
t.Visible=not Z and j.ActiveTab~=nil
if F then
F.Visible=Z end
for _,dc in ipairs(j.Tabs)do
i.DressTab(dc)
dc.Mover:Fresh()
if rawget(dc,"Columns")then
i.ArrangeColumns(dc)end
if rawget(dc,"PageTitle")then
i.PlaceTitle(dc)end end
I(false)end
function j:GetTabOrder()
local Z={}
for _,dc in ipairs(j.Tabs)do
Z[_]=dc.Name end
return Z end
function j:SetTabOrder(Z)
j.Ordered=true
j:_order(Z)end
function j:_order(Z)
W(true)
local _,dc={},{}
for dd,de in ipairs(Z)do
for df,dg in ipairs(j.Tabs)do
if dg.Name==de and not dc[dg]then
aj(_,dg)
dc[dg]=true
break end end end
for dd,de in ipairs(j.Tabs)do
if not dc[de]then
aj(_,de)end end
j.Tabs=_
I(true)end end
do
local i={Tuck={Length=62,Depth=9,Radius=5,Join=9},Rest={Length=104,Depth=40,Radius=15,Join=13},ListWidth=188,ListHead=44,ListFoot=42,ListRow=34,ListRadius=18,ListJoin=16,FloatHeight=42,Magnet=72,Catch=30,Pull=74,TuckAfter=4}
local j={Tuck={Length=66,Depth=11,Radius=6,Join=10},Rest={Length=110,Depth=44,Radius=16,Join=14},ListWidth=196,ListHead=46,ListFoot=38,ListRow=44,ListRadius=18,ListJoin=16,FloatHeight=46,Magnet=72,Catch=34,Pull=84,TuckAfter=4}
local k,l,m,n=a1,aX,bl,aL
local o={"Top","Right","Bottom","Left"}
local p=ao
local q=.35
local r=.15
cR=function(s)
local function t(u,v)
return p(u,v,true)end
local u,v,w,x=s.Window,s.Holder,s.Scale,s.Info
local y=x.BubbleText or((x.Title~=""and x.Title)or"Menu")
local z=if aa.IsMobile then j else i
local A=false
local B=0
local C
local function D()
local E={mode="Hidden",docked=true,s=0,sGoal=0,sSpeed=0}
local F=a("ScreenGui",{Name="FishyUIPill",ResetOnSpawn=false,IgnoreGuiInset=true,ScreenInsets=Enum.ScreenInsets.None,ClipToDeviceSafeArea=false,ZIndexBehavior=Enum.ZIndexBehavior.Sibling,DisplayOrder=s.ScreenGui.DisplayOrder+1},nil)
local G=a("Frame",{Name="Bubble",BackgroundTransparency=1,Visible=false},F)
local H=bj(G,17,"ShadowTransparency",1)
local I=a("Frame",{Name="Body",BackgroundColor3=aq(1,1,1),Size=ag(1,1),ZIndex=2},G)
local J=aD()
local K=al(I,z.Rest.Radius)
g(a("UIGradient",{Rotation=90},I),{Color=bS})
local L=bR(I,z.Rest.Radius,.8,3)
local M=g(a("UIStroke",{Transparency=bx()},I),{Color="Rim"})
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
T[#T+1]={Column=U,Frame=a("Frame",{Position=c(U*4,8-V*4),Size=c(3,3),ZIndex=5},S)}end end
local U
local function V(W)
for X,Y in ipairs(T)do
local Z=Y.Column<(U or 0)
local _,dc=if Z then au.StrengthColor(U)else f.Glyph,Z and 0 or.65
if W then
ac(Y.Frame,h.Leave,{BackgroundColor3=_,BackgroundTransparency=dc})else
Y.Frame.BackgroundColor3,Y.Frame.BackgroundTransparency=_,dc end end end
return S,function(W,X)
if W==U and not X then
return end
local Y=U~=nil and not X
U=W
V(Y)end end
local R=a("Frame",{Name="Face",BackgroundTransparency=1,AnchorPoint=ab(.5,.5),Position=ag(.5,.5),Size=ag(1,1),ZIndex=5},P)
local S=bm(R,5,28,28)
local T=g(a("ImageLabel",{Name="Icon",BackgroundTransparency=1,AnchorPoint=ab(.5,.5),Position=ag(.5,.5),Size=c(18,18),ScaleType=Enum.ScaleType.Fit,ZIndex=6},S),{ImageColor3=aC})
local U=g(t(S,{Name="Letter",TextSize=14,Size=ag(1,1),TextXAlignment=an.Center,ZIndex=6}),{TextColor3=aC})
local V=a("Frame",{Name="Stats",BackgroundTransparency=1,AnchorPoint=ab(.5,.5),Position=ag(.5,.5),Size=ag(1,1),ZIndex=5},R)
local W,X=Q(V)
local Y=g(t(V,{Name="Ping",Text="--",TextSize=13,AnchorPoint=ab(.5,.5),Size=c(36,16),TextXAlignment=an.Center,TextTruncate=Enum.TextTruncate.None,ZIndex=5}),{TextColor3="TextPrimary"})
local Z=g(t(R,{Name="Label",Text=y,TextSize=14,AnchorPoint=ab(0,.5),Position=d(0,45,.5,0),Size=d(1,-116,0,20),Visible=false,ZIndex=5}),{TextColor3="TextPrimary"})
local _,dc
local function dd()
_=ai(180,math.ceil(az(y,14,Enum.Font.GothamBold)/aQ()*1.06)+4)
dc=45+_+14+11+8+34+8 end
dd()
local de=a("Frame",{Name="Sliver",BackgroundTransparency=1,Position=ag(.5,.5),Visible=false,ZIndex=5},P)
local df={}
local function dg(dh,di,dj)
df[dh]={Frame=di,Scale=a("UIScale",{Scale=dj},di),Small=dj,On=false,Token=0}end
dg("Full",R,0)
dg("Stats",V,0)
dg("Tuck",de,0)
local function dh(di,dj,dk,dl)
local dm=df[di]
if not dm or dj==dm.On then
return end
dm.On=dj
dm.Token+=1
local dn=dm.Token
if dl or not G.Visible then
if dm.Tween then
dm.Tween:Cancel()end
dm.Scale.Scale,dm.Frame.Visible=dj and 1 or dm.Small,dj elseif not dj then
dm.Tween=ac(dm.Scale,h.Press,{Scale=dm.Small})
at(h.Press.Time,function()
if dn==dm.Token then
dm.Frame.Visible=false end end)else
at(dk and h.Press.Time or 0,function()
if dn~=dm.Token then
return end
dm.Frame.Visible=true
dm.Tween=ac(dm.Scale,h.Enter,{Scale=1})end)end end
local di={}
for dj=1,3 do
di[dj]=a("Frame",{AnchorPoint=ab(.5,.5),Size=c(3,3),ZIndex=5},de)
al(di[dj],1)end
local dj=a("TextButton",{Name="Hitbox",BackgroundTransparency=1,ZIndex=6},G)
local dk
local function dl(dm)
local dn=au.Strength(au.Ping)
local dp=au.Ping and tostring(af(au.Ping+.5))or"--"
if E.mode=="Tuck"then
if dn~=E.sliverShown or dm then
E.sliverShown=dn
for dq,dr in ipairs(di)do
dr.BackgroundColor3=if dq<=ad(1,dn)then au.StrengthColor(dn)else f.Glyph
dr.BackgroundTransparency=dq<=ad(1,dn)and 0 or.6 end end
return end
X(dn,dm)
if Y.Text~=dp then
Y.Text=dp end
if dk and E.mode=="List"then
dk.Refresh(dn,dp,dm)end end
g(de,{BackgroundColor3=function()
task.defer(function()
if not aa.Unloaded and G.Visible then
dl(true)end end)
return ba()end})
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
if aa.IsMobile then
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
dE,dF=aa.CornerRadius*dI,0
return end
if not E.docked then
local dI,dJ=dc,z.FloatHeight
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
local dN,dO=self.s-self.sGoal,dH and as.Grip or self.glide or as.Glide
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
dA[dQ],dB[dQ]=ak.Solve(dA[dQ],dB[dQ],dC[dQ],dS and not dP and as.Quick or as.Move,1,dL)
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
J(G,"Position",c(dU,dV))
J(G,"Size",c(dW-dU,dX-dV))
J(K,"CornerRadius",ap(0,dS))
J(L,"SliceScale",ad(dS,1)/e.SliceBaseRadius)
local dY=ae(dS*1.3,12,28)
J(H,"SliceScale",dY/e.GlowRingInset)
J(H,"Size",d(1,dY*2,1,dY*2))
local dZ,d_=(dR[n]and dT+dn[n]or 0),(dR[k]and dT+dn[k]or 0)
local d0,d1=(dR[l]and dT+dn[l]or 0),(dR[m]and dT+dn[m]or 0)
J(P,"Position",c(dZ,d_))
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
local dQ={}
local function dR(dS,dT,dU)
if dS.Position==dT then
return end
if dU and G.Visible then
dQ[dS]=ac(dS,h.Hover,{Position=dT})else
if dQ[dS]then
dQ[dS]:Cancel()end
dS.Position=dT end end
local function dS()
local dT=E.mode
local dU,dV,dW=dT=="List",dT=="Tuck",not E.docked
local dX=dt(E.s)
local dY=dW or dX%2==1
local dZ=dT=="Drag"and not dW and E.corner
local d_=not dU and not dV and dT~="Window"
local d0,d1=df.Full.On,df.Stats.On
local d2=d0 or df.Tuck.On or df.List~=nil and df.List.On
if dV then
for d3,d4 in ipairs(di)do
J(d4,"Position",d(.5,dY and(d3-2)*7 or 0,.5,dY and 0 or(d3-2)*7))end elseif d_ then
J(Z,"Visible",dW)
b.ShowTab(J,T,U,u.ActiveTab,y)
local d3,d4,d5
local d6=(z.Rest.Depth-z.Rest.Length)/2
if dZ then
d3=ag(.5,.5)elseif dW then
d3,d4,d5=d(0,z.FloatHeight/2,.5,0),d(1,-56,.5,0),d(1,-26,.5,0)elseif dY then
d3,d4,d5=d(.5,d6,.5,0),d(.5,1,.5,0),d(.5,29,.5,0)else
d3,d4,d5=d(.5,0,.5,d6),d(.5,0,.5,5),d(.5,0,.5,29)end
dR(S,d3,d0)
if d4 then
dR(W,d4,d0 and d1)
dR(Y,d5,d0 and d1)end
dh("Stats",not dZ,false,not d0)end
dh("Full",d_,d2)
dh("Tuck",dV,d2)
dh("List",dU,d2)
local d3=dV and(aa.IsMobile and 34 or 6)or 0
J(dj,"Position",c(-d3,-d3))
J(dj,"Size",d(1,d3*2,1,d3*2))
J(dj,"Visible",not dU and dT~="Window")
au.CountFrames("pill",dU)end
E.Layout=dS
local dT
local function dU()
dP(dN)
dN=at(z.TuckAfter,function()
if not aa.Unloaded and E.mode=="Rest"and E.docked and not E.press and not E.near then
dT"Tuck"end end)end
dT=function(dV)
E.mode=dV
dS()
dl(true)
if dV=="Rest"then
dU()end
if dk and dV~="List"then
dk.Watch(false)end
dM()end
E.SetMode=dT
local dV
local function dW(dX)
return ab(dX.X,dX.Y)-F.AbsolutePosition end
local function dX()
local dY=a("Frame",{Name="List",BackgroundTransparency=1,Visible=false,ZIndex=6},P)
local dZ=a("TextButton",{Name="Head",BackgroundTransparency=1,Size=d(1,0,0,z.ListHead),ZIndex=6},dY)
local d_=g(t(dZ,{Text=y,TextSize=14,Position=c(18,2),Size=d(1,-52,1,0),ZIndex=7}),{TextColor3="TextPrimary"})
local d0,d1=cH(dZ,7)
d0.Position=d(1,-22,.5,2)
for d2,d3 in ipairs(d1)do
g(d3,{BackgroundColor3="TextMuted"})end
local d2=a("ScrollingFrame",{Name="Rows",BackgroundTransparency=1,ScrollBarThickness=0,ScrollingDirection=Enum.ScrollingDirection.Y,Position=c(0,z.ListHead),Size=d(1,0,1,-z.ListHead-z.ListFoot),CanvasSize=d(),ZIndex=6},dY)
local d3=a("Frame",{Name="Foot",BackgroundTransparency=1,AnchorPoint=ab(0,1),Position=d(0,0,1,-4),Size=d(1,0,0,26),ZIndex=6},dY)
g(a("Frame",{Name="Line",Position=c(18,-5),Size=d(1,-36,0,1),BackgroundTransparency=.86,ZIndex=6},d3),{BackgroundColor3="Rim"})
local d4,d5=Q(d3)
d4.Position=d(0,23,.5,0)
local function d6(d7,d8,d9,ea,eb)
return g(t(d3,{TextSize=12,FontFace=eb,AnchorPoint=ab(d8,0),Position=d7,Size=d(0,56,1,0),TextXAlignment=d9,TextTruncate=Enum.TextTruncate.None,ZIndex=7}),{TextColor3=ea})end
local d7=d6(c(35,0),0,an.Left,"TextPrimary",bg)
local d8=d6(d(.5,14,0,0),.5,an.Center,"TextSecondary",av)
local d9=d6(d(1,-18,0,0),1,an.Right,"TextSecondary",av)
local ea={Frame=dY,Title=d_}
function ea.Refresh(eb,ec,ed)
d5(eb,ed)
local ee=au.Clock(os.clock()-au.SessionStart):gsub("^00:","")
for ef,eg in pairs{[d7]=ec.." ms",[d8]=(au.Fps>0 and au.Fps or"--").." fps",[d9]=ee}do
if ef.Text~=eg then
ef.Text=eg end end end
local eb={}
function ea.Fill()
for ec,ed in ipairs(u.Tabs)do
local ee=eb[ed]
if not ee then
ee={}
ee.Button=a("TextButton",{Name="Tab_"..ed.Name,BackgroundTransparency=1,Size=d(1,0,0,z.ListRow),ZIndex=6},d2)
ee.Plate=g(a("Frame",{Position=c(9,1),Size=d(1,-18,1,-2),BackgroundTransparency=1,ZIndex=6},ee.Button),{BackgroundColor3="LensTint"})
al(ee.Plate,9)
ee.Tile=bm(ee.Button,6,24,24,7)
ee.Tile.Position=d(0,27,.5,0)
ee.Open=aY(ee.Plate,9,6,true)
local ef=function()
return u.ActiveTab==ed and aC()or f.TextSecondary end
if ed.IconImage then
ee.Glyph=g(a("ImageLabel",{AnchorPoint=ab(.5,.5),Position=d(0,27,.5,0),Size=c(17,17),BackgroundTransparency=1,Image=ed.IconImage.Image,ImageRectOffset=ed.IconImage.ImageRectOffset,ImageRectSize=ed.IconImage.ImageRectSize,ScaleType=Enum.ScaleType.Fit,ZIndex=7},ee.Button),{ImageColor3=ef})else
ee.Mark=g(a("Frame",{AnchorPoint=ab(.5,.5),Position=d(0,27,.5,0),Size=c(22,22),BackgroundTransparency=.9,ZIndex=6},ee.Button),{BackgroundColor3="LensTint"})
al(ee.Mark,7)
ee.Glyph=g(t(ee.Button,{Text=b.Initial(ed.Name),TextSize=12,AnchorPoint=ab(.5,.5),Position=d(0,27,.5,0),Size=c(20,20),TextXAlignment=an.Center,ZIndex=7}),{TextColor3=ef})end
ee.Label=g(t(ee.Button,{Text=ed.Name,FontFace=av,TextSize=aa.IsMobile and 15 or 13,Position=c(47,0),Size=d(1,-63,1,0),ZIndex=7}),{FontFace=function()
return u.ActiveTab==ed and aw.Bold or aw.Medium end,TextColor3=function()
return u.ActiveTab==ed and f.TextPrimary or f.TextSecondary end})
function ee.Light(eg)
if eg then
ar"Hover"end
if u.ActiveTab==ed then
return end
ac(ee.Plate,eg and h.Hover or h.Leave,{BackgroundTransparency=eg and.92 or 1})end
ee.Button.MouseEnter:Connect(function()
if not dH then
ee.Light(true)end end)
ee.Button.MouseLeave:Connect(function()
if not dH then
ee.Light(false)end end)
function ee.Pick()
ed:Show()
aa:Toggle(true)end
ee.Button.MouseButton1Click:Connect(ee.Pick)
eb[ed]=ee end
local ef=u.ActiveTab==ed
ee.Button.Position=c(0,(ec-1)*z.ListRow)
ee.Plate.BackgroundTransparency=1
ee.Open.Visible,ee.Tile.Visible=ef,ef
if ee.Mark then
ee.Mark.Visible=not ef end
ee.Label.FontFace=ef and aw.Bold or aw.Medium
ee.Label.TextColor3=ef and f.TextPrimary or f.TextSecondary
ee.Glyph[ed.IconImage and"ImageColor3"or"TextColor3"]=ef and aC()or f.TextSecondary end
d2.CanvasSize=c(0,#u.Tabs*z.ListRow)
d2.CanvasPosition=ab(0,ad(0,(table.find(u.Tabs,u.ActiveTab)or 1)-3)*z.ListRow)end
dZ.InputBegan:Connect(function(ec)
dV(ec)end)
d3.InputBegan:Connect(function(ec)
dV(ec)end)
dZ.MouseButton1Click:Connect(function()
if not E.carried then
aa:Toggle(true)end end)
local ec
function ea.Point(ed)
local ee=ed+F.AbsolutePosition-d2.AbsolutePosition
local ef=ee.X>0 and ee.Y>0 and ee.X<d2.AbsoluteSize.X and ee.Y<d2.AbsoluteSize.Y
local eg=ef and u.Tabs[af((ee.Y+d2.CanvasPosition.Y)/z.ListRow)+1]
local eh=eg and eb[eg]or nil
if eh==ec then
return end
if ec then
ec.Light(false)end
if eh then
eh.Light(true)end
ec=eh end
function ea.LetGo()
local ed=ec
if ed then
ed.Light(false)
ec=nil
ed.Pick()end end
local ed
function ea.Watch(ee)
if ed then
ed:Disconnect()end
ed=ee and aF.InputBegan:Connect(function(ef)
if not aK(ef)and ef.UserInputType~=Enum.UserInputType.MouseButton2 or dH or E.mode~="List"then
return end
local eg=dW(ef.Position)
if eg.X<dC[1]or eg.X>dC[3]or eg.Y<dC[2]or eg.Y>dC[4]then
dT"Rest"end end)or nil end
return ea end
function E.OpenList()
if E.mode=="List"or E.mode=="Window"or E.mode=="Hidden"then
return end
if not dk then
dk=dX()
dg("List",dk.Frame,.94)end
dk.Fill()
local dY=dt(E.s)
local dZ=dk.Frame
dZ.Size=c(z.ListWidth,dz())
local d_=not E.docked or dY%2==1
dZ.AnchorPoint=ab(if dY==n and E.docked then 1 elseif d_ then.5 else 0,if dY==k and E.docked then 1 elseif d_ and E.docked then 0 else.5)
dZ.Position=ag(dZ.AnchorPoint.X,dZ.AnchorPoint.Y)
dP(dN)
E.near,dI=false,nil
ar"Open"
dT"List"
task.defer(function()
if E.mode=="List"then
dk.Watch(true)end end)end
local function dY()
return ab((dA[1]+dA[3])/2,(dA[2]+dA[4])/2)end
local function dZ()
local d_,d0=dt(E.sGoal)
ay.Pill=if E.docked then string.format("%s:%.4f",o[d_],d0/dq(d_))else string.format("Float:%.4f:%.4f",E.at.X/dm.X,E.at.Y/dm.Y)
bb()end
local d_={ab(1,0),ab(0,1),ab(-1,0),ab(0,-1)}
local function d0(d1,d2)
E.docked,E.pull,E.sSpeed=d1,0,0
if d1 then
E.s,E.sGoal=d2,d2 end
ar(d1 and"Drop"or"Lift")
dT"Drag"end
local function d1(d2)
if E.docked then
local d3,d4,d5=du(d2)
if d4-z.Rest.Depth/2>z.Pull then
E.at=d2-dH.grab
d0(false)
return end
local d6=dv(d3-dH.lead,E.s)
local d7=dH.side~=d5
dH.side=d5
dJ(function()
E.pull=ad(0,d4-z.Rest.Depth/2)
if not d7 then
E.s+=d6-E.sGoal end
E.sGoal=d6 end)else
if dH.side then
dJ(function()
E.at=d2-dH.grab end)else
E.at=d2-dH.grab end
dH.side=dH.side or k
local d3,d4,d5=du(d2)
if d4<z.Catch then
dH.lead,dH.side=0,d5
d0(true,d3)
return end end
dM()end
local function d2(d3)
if E.docked then
dJ(function()
E.pull=0 end)
local d4=d_[dt(E.s)]:Dot(d3)
local d5=dw(E.s+ae(d4*r,-520,520))
local d6=d5-E.s
E.glide=as.Glide
E.sSpeed,E.sGoal=0,d5
if d6*d4>0 then
local d7=ae(ah(d4/d6),1/r,math.sqrt(as.Move))
E.glide,E.sSpeed=d7*d7,ae(d4,-ah(d7*d6),ah(d7*d6))end
ar"Drop"else
local d4=d3*r
if d4.Magnitude>260 then
d4=d4.Unit*260 end
E.at+=d4
dG()
E.at=ab((dC[1]+dC[3])/2,(dC[2]+dC[4])/2)
for d5=1,4 do
dB[d5]=d5%2==1 and d3.X or d3.Y end
local d5={dC[2],dm.X-dC[3],dm.Y-dC[4],dC[1]}
local d6=k
for d7=2,4 do
if d5[d7]<d5[d6]then
d6=d7 end end
if d5[d6]<z.Magnet then
local d7=({E.at.X,E.at.Y,dm.X-E.at.X,dm.Y-E.at.Y})[d6]
d0(true,dw(dr(d6)+ae(d7,1,dq(d6)-1)))end end
dZ()
dS()
dI=function()
if E.mode=="Drag"and not dH then
dT"Rest"end end
dM()end
dV=function(d3)
if dH or E.mode=="Window"or E.mode=="Hidden"then
return end
local d4=E.mode=="List"
if d3.UserInputType==Enum.UserInputType.MouseButton2 and not d4 then
return E.OpenList()end
if not aK(d3)then
return end
local d5=d3.UserInputType==Enum.UserInputType.Touch
local d6=dW(d3.Position)
dH={moved=false}
local d7=dH
E.press,E.carried=dH,false
E.sGoal,E.sSpeed=E.s,0
dM()
dP(dO)
if not d4 then
dO=at(q,function()
if dH~=d7 or d7.moved or aa.Unloaded then
return end
E.OpenList()
d7.list=E.mode=="List"end)end
aW(d3,function(d8)
if dH~=d7 or E.mode=="Window"or E.mode=="Hidden"then
return end
local d9=dW(d8)
if d7.list then
d7.moved=d7.moved or(d9-d6).Magnitude>10
if d7.moved then
dk.Point(d9)end
return end
if not d7.moved then
if(d9-d6).Magnitude<(d5 and 10 or e.TapSlop)then
return end
d7.moved,E.carried=true,true
d7.grab,d7.lead=d6-dY(),dv((du(d6)),E.s)-E.s
if d4 then
d7.grab,d7.lead=Vector2.zero,0 end
dT"Drag"end
d1(d9)end,function(d8,d9)
if dH~=d7 then
return end
dH,E.press=nil,nil
if aa.Unloaded or E.mode=="Window"or E.mode=="Hidden"then
return end
dM()
if d7.list and not d9 then
dk.LetGo()end
if d7.moved and not d7.list then
d2(d8)elseif not(d9 or d4 or d7.list)then
aa:Toggle(true)elseif E.mode=="Drag"then
d2(Vector2.zero)end end)end
dj.InputBegan:Connect(dV)
dj.MouseEnter:Connect(function()
if aF:GetLastInputType()==Enum.UserInputType.Touch then
return end
E.near=true
if E.mode=="Tuck"then
dT"Rest"else
dM()end end)
dj.MouseLeave:Connect(function()
if not E.near then
return end
E.near=false
dM()
if E.mode=="Rest"then
dU()end end)
au.OnTick(function()
if G.Visible and E.mode~="Window"and E.mode~="Drag"then
dl()end end)
local d3={}
local function d4(d5,d6)
for d7,d8 in ipairs(d3)do
d8:Cancel()end
table.clear(d3)
for d7,d8 in ipairs{{I,"BackgroundTransparency",0},{M,"Transparency",bx()},{L,"ImageTransparency",.8},{H,"ImageTransparency",f.ShadowTransparency}}do
local d9=1-(1-d8[3])*d5
if d6 then
aj(d3,ac(d8[1],d6,{[d8[2]]=d9}))else
d8[1][d8[2]]=d9 end end end
local function d5()
dG()
for d6=1,4 do
dA[d6],dB[d6]=dC[d6],0 end
dD=dE
E:Render()end
local function d6()
dp()
local d7,d8,d9=tostring(ay.Pill):match"^(%a+):([%d%.]+):?([%d%.]*)$"
d8,d9=tonumber(d8),tonumber(d9)
if d7=="Float"and d8 and d9 then
E.docked,E.at=false,ab(ae(d8,0,1)*dm.X,ae(d9,0,1)*dm.Y)
E.s=dr(l)+dm.Y/2 else
local ea=table.find(o,d7)or l
local eb=table.find(o,d7)and d8 or(aa.IsMobile and.38 or.46)
E.docked=true
E.s=dw(dr(ea)+ae(eb,.01,.99)*dq(ea))end
E.sGoal,E.sSpeed=E.s,0 end
function E:Cling(d7,d8)
dp()
local d9=d7==l and d8 or dm.Y-d8
self.docked=true
self.s=dw(dr(d7)+ae(d9,1,dm.Y-1))
self.sGoal,self.sSpeed=self.s,0
dZ()end
function E:Pour(d7)
dp()
dd()
self.opening=nil
if self.mode=="Hidden"then
self.mode="Window"
dS()
d5()
d4(0)
G.Visible=true end
d4(1,h.Press)
at(h.Press.Time,d7)end
function E:Shrink()
self.opening=nil
d4(1)
dT"Drag"
dI=function()
if self.mode=="Drag"and not dH then
dT"Rest"end end end
function E:Grow(d7)
dp()
dT"Window"
self.opening=function(d8,d9,ea)
if ea-d8<(dC[3]-dC[1])*.8 then
return end
self.opening=nil
d7()
d4(0,h.Hover)
local eb=B
at(h.Hover.Time,function()
if eb~=B or self.mode~="Window"then
return end
self:Hide()end)end end
function E:Hide()
dP(dN)
dP(dO)
if dk then
dk.Watch(false)end
au.CountFrames("pill",false)
G.Visible=false
self.mode,self.opening,dI,self.near="Hidden",nil,nil,false end
function E:Beside(d7,d8)
return dt(self.sGoal)==d7 and dC[4]>dm.Y-d8 end
function E:Retitle()
Z.Text=y
if dk then
dk.Title.Text=y end
dd()
if self.mode~="Hidden"then
dS()
dM()end end
function E:Refit()
local d7,d8=dt(self.sGoal)
local d9=d8/ad(1,dq(d7))
local ea,eb=self.at and self.at.X/dm.X,self.at and self.at.Y/dm.Y
dp()
self.s=dw(dr(d7)+d9*dq(d7))
self.sGoal,self.sSpeed=self.s,0
if self.at then
self.at=ab(ea*dm.X,eb*dm.Y)end
if self.mode=="List"then
dT"Rest"end
if self.mode~="Hidden"then
d5()end end
aa:OnUnload(function()
dP(dN)
dP(dO)
if dk then
dk.Watch(false)end
F:Destroy()end)
s.ScreenGui:GetPropertyChangedSignal"DisplayOrder":Connect(function()
F.DisplayOrder=s.ScreenGui.DisplayOrder+1 end)
b9(F)
d6()
E.Shape,E.Gui=G,F
return E end
local function E()
if not C and not aa.Unloaded then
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
if not F or F.At~=H or F.Extent~=I or F.Screen~=J or F.DPI~=aa.DPIScale then
local K=v.AbsolutePosition+v.AbsoluteSize/2-G.AbsolutePosition
local L=s:FitScale()
F={At=H,Extent=I,Screen=J,DPI=aa.DPIScale,Middle=K,Scale=L}end
local K,L=F.Middle,ab(I.X.Offset,I.Y.Offset)*F.Scale/2
return K.X-L.X,K.Y-L.Y,K.X+L.X,K.Y+L.Y,F.Scale end
local function G(H)
local I=s:FitScale()
w.Scale=I*H
if H<1 then
ac(w,h.Enter,{Scale=I})end end
function u:_setVisible(H,I)
B+=1
local J=B
if H then
if s.AfterPour then
s.AfterPour()end
s.BeforePour,s.AfterPour=nil,nil else
s:ClosePopup()
s:HideTooltip()end
local K=C and C.mode~="Hidden"
if(not(x.Bubble or I)and not K)or not A then
if H and not v.Visible then
G(s.Phone and not A and 1 or.97)end
A=A or H
v.Visible=H
return end
s.EndTabDrag()
local L=E()
if H then
if not K then
G(.97)
v.Visible=true
return end
ar"Open"
L:Grow(function()
if J~=B then
return end
G(.96)
v.Visible=true end)elseif v.Visible or not K then
if s.BeforePour then
s.BeforePour(L)end
s.BeforePour=nil
ar"Close"
L:Pour(function()
if J~=B then
return end
v.Visible=false
if s.AfterPour then
s.AfterPour()end
s.AfterPour=nil
L:Shrink()end)elseif L.mode=="Window"then
L:Shrink()end end
function s.EnterPill(H,I)
local J=H=="Left"and n or l
s.BeforePour=function(K)
K:Cling(J,v.AbsolutePosition.Y+v.AbsoluteSize.Y/2-K.Gui.AbsolutePosition.Y)end
s.AfterPour=function()
v.Position=I end
aa.Toggled=false
u:_setVisible(false,true)end
local H=s.OnViewportChanged
s.OnViewportChanged=function()
if H then
H()end
if C then
C:Refit()end end
setmetatable(u,{__index=function(I,J)
if J~="Bubble"or not x.Bubble then
return nil end
local K=E()
return K and K.Shape end})end end
do
local i,j,k,l,m=290,44,40,7,40
local n=j+7
cS=function(o,p)
local q=o.Window
local function r(s)
while s.Within do
if s.Hidden then
return nil end
s=s.Within end
return s end
local function s(t)
for u,v in ipairs(q.Tabs)do
if v.Host==t.Host then
return v end end
return nil end
local function t(u,v,w)
if q.ActiveTab~=u then
u:Show()end
if v and v.Tabbox then
v:Show()end
if v and v.SetCollapsed then
v:SetCollapsed(false,true)end
if v then
task.defer(function()
if not aa.Unloaded then
u:_reveal(w and w()or(v.Tabbox or v).Card,w~=nil)end end)end end
local function u(v)
return(v:lower():gsub("([\195\208])([\128-\175])",function(w,x)
local y=x:byte()
if w=="\195"then
return y<159 and w..string.char(y+32)or nil end
return if y<144 then nil elseif y<160 then w..string.char(y+32)else"\209"..string.char(y-32)end))end
local function v(w)
local x,y=u(w):match"^%s*(.-)%s*$",{}
if x==""then
return y end
local function z(A,B,C,D,E)
local F=tostring(A):gsub("</?%a.->","")
local G,H=u(F),u(F.." "..B)
for I in x:gmatch"%S+"do
if not H:find(I,1,true)then
return end end
local I=G:find(x,1,true)
local J=if I==1 then 0 elseif I and G:sub(I-1,I-1):find"%W"then 1 elseif I then 2 else 3
aj(y,{Name=F,Path=B,Rank=J*10+C,Index=#y,Tab=D,Go=E})end
for A,B in ipairs(q.Tabs)do
z(B.Name,"Tab",0,B,function()
t(B)end)
for C,D in ipairs(B.Sections)do
if not D.Box.Tabs then
z(D.Title,B.Name,1,B,function()
t(B,D.Box)end)end end end
local A
for B,C in ipairs(o.Found)do
local D,E=C[1],r(C[2])
local F=E and s(E)
local G=D.Type=="KeyPicker"and D.Text==A
A=D.Text or A
if F and not G and D.Text and D.Text~=""and D.Visible~=false then
z(D.Text,F.Name..(E.Name and"  /  "..E.Name or""),2,F,function()
t(F,E,function()
return D.Holder end)end)end end
table.sort(y,function(B,C)
return if B.Rank==C.Rank then B.Index<C.Index else B.Rank<C.Rank end)
return y end
local w=false
function o:OpenSearch()
if w or o.MustAnswer or not o.Holder.Visible or o.Customizing then
return end
w=true
local x=n+k+4
local y=a("Frame",{Name="SearchPanel",Size=c(i,0),ClipsDescendants=true})
bk(y,12,40)
local z=ae(af((o:PlacePopup(y,p,8,x)-n-4)/k),1,l)
local A=aM(y,"search",nil,15,3)
if A then
A.Position=c(25,j/2)
g(A,{ImageColor3="TextMuted"})end
g(a("Frame",{Position=c(12,j),Size=d(1,-24,0,1),BackgroundTransparency=.82,ZIndex=3},y),{BackgroundColor3="Rim"})
local B=g(a("TextBox",{Name="Search",BackgroundTransparency=1,Position=c(47,0),Size=d(1,-59,0,j),Text="",PlaceholderText="Search the menu",TextSize=14,TextXAlignment=an.Left,ClearTextOnFocus=false,ZIndex=3},y),{TextColor3="TextPrimary",PlaceholderColor3="TextMuted",FontFace=a8.Medium.FontFace})
a_(B)
local C=a("ScrollingFrame",{Name="Results",BackgroundTransparency=1,Position=c(0,n),Size=d(1,0,0,k),CanvasSize=d(),ScrollBarThickness=2,ScrollingDirection=Enum.ScrollingDirection.Y,ZIndex=2},y)
g(C,{ScrollBarImageColor3="Accent"})
local D=g(ao(C,{FontFace=av,TextSize=13,TextXAlignment=an.Center,Size=d(1,0,0,k-2),ZIndex=3}),{TextColor3="TextMuted"})
local E,F,G={},{},aD()
local function H(I)
local J=F[I]
if not J then
return end
o:ClosePopup()
J.Go()end
local function I(J)
local K=E[J]
if K then
return K end
local L,M,N=J==1,i-60,d(0,19,.5,-1)
local O=a("TextButton",{Name="Result",BackgroundTransparency=1,Position=c(6,(J-1)*k),Size=d(1,-12,0,k),ZIndex=3},C)
if L then
local P=aY(O,8,2)
P.Position,P.Size=d(.5,0,.5,-1),d(1,0,1,-2)
bm(O,3,26,26).Position=N
if not aa.IsMobile then
local Q=az("Enter",11,Enum.Font.GothamBold)+14
M-=Q+6
local R=g(ao(O,{Name="Enter",Text="Enter",TextSize=11,TextXAlignment=an.Center,BackgroundTransparency=.84,AnchorPoint=ab(1,.5),Position=d(1,-9,.5,-1),Size=c(Q,20),ZIndex=4}),{BackgroundColor3="LensTint",TextColor3="TextSecondary"})
al(R,6)end else
local P=g(a("Frame",{Size=d(1,0,1,-2),BackgroundTransparency=1,ZIndex=2},O),{BackgroundColor3="LensTint"})
al(P,8)
O.MouseEnter:Connect(function()
ac(P,h.Hover,{BackgroundTransparency=.92})end)
O.MouseLeave:Connect(function()
ac(P,h.Leave,{BackgroundTransparency=1})end)end
local P=L and aC or"TextSecondary"
local function Q(R,S,T,U)
return g(ao(O,{FontFace=av,TextSize=R,Position=c(41,S),Size=c(M,T),ZIndex=4}),{TextColor3=U})end
K={Button=O,Name=Q(13,4,16,"TextPrimary"),Path=Q(11,20,14,"TextMuted")}
K.Letter=g(ao(O,{TextSize=12,TextXAlignment=an.Center,Position=c(9,9),Size=c(20,20),ZIndex=4}),{TextColor3=P})
K.Icon=g(a("ImageLabel",{Name="Icon",BackgroundTransparency=1,AnchorPoint=ab(.5,.5),Position=N,Size=c(17,17),ScaleType=Enum.ScaleType.Fit,ZIndex=4},O),{ImageColor3=P})
O.MouseButton1Click:Connect(function()
H(J)end)
E[J]=K
return K end
local J=h.Pour(o,y,p,i,x,true)
local function K()
F=v(B.Text)
local L=ai(#F,m)
for M=1,ad(L,#E)do
local N,O=I(M),F[M]
N.Button.Visible=M<=L
if M<=L then
N.Name.Text,N.Path.Text=O.Name,O.Path
b.ShowTab(G,N.Icon,N.Letter,O.Tab)end end
C.CanvasPosition,C.CanvasSize=Vector2.zero,c(0,L*k)
D.Visible,D.Text=L==0,B.Text==""and"A tab, a card or a control"or"Nothing found"
local M=ae(L,1,z)*k
C.Size=d(1,0,0,M)
J.Fit(n+M+4)end
B:GetPropertyChangedSignal"Text":Connect(K)
B.FocusLost:Connect(function(L)
if L and w then
H(1)end end)
K()
o:OpenPopup(J.Shell,function()
w=false
B:ReleaseFocus()
J.Close()end)
B:CaptureFocus()end
p.MouseButton1Click:Connect(function()
o:OpenSearch()end)end end
do
local i,j,k=292,16,32
cT=function(l)
local m=l.Window
function l:Ask(n,o,p)
local q=i-j*2
local r=a("Frame",{Name="Dialog",Size=c(i,0),ClipsDescendants=true})
bk(r,12,40)
local function s(t,u,v,w,x)
return g(ao(r,{Name=t,Text=u,FontFace=w,TextSize=v,RichText=t=="Description",TextWrapped=true,TextTruncate=Enum.TextTruncate.None,TextYAlignment=Enum.TextYAlignment.Top,AutomaticSize=Enum.AutomaticSize.Y,Position=c(j,j),Size=c(q,0),ZIndex=3}),{TextColor3=x})end
local t=s("Title",tostring(n.Title or"Are you sure?"),15,nil,"TextPrimary")
local u=tostring(n.Description or n.Text or"")
local v=u~=""and s("Description",u,13,av,"TextSecondary")
local function w(x,y)
if v then
local z=l.Holder.Size.Y.Offset-16-j*2-x-8-16-k
if y>z then
y,v.AutomaticSize,v.TextTruncate,v.Size=z,Enum.AutomaticSize.None,Enum.TextTruncate.AtEnd,c(q,z)end
v.Position=c(j,j+x+8)
x+=8+y end
return j+x+16+k+j end
local x=w(b6(t.Text,15,q),b6(u,13,q))
local y=o
if y then
l:PlacePopup(r,y,8,x)else
local z=l.Holder.Size
r.Position=c(af((z.X.Offset-i)/2),af(ad(8,(z.Y.Offset-x)/2)))
y=a("Frame",{Name="Middle",BackgroundTransparency=1,AnchorPoint=ab(.5,.5),Position=d(.5,0,0,r.Position.Y.Offset+x/2),Size=c(80,2)},l.Holder)end
p=p or{}
local z=n.Buttons or{{Text="Cancel"},{Text="OK",Func=n.Func,Primary=true}}
for A,B in ipairs(z)do
if typeof(B)=="string"then
B={Text=B}end
local C,D={Risky=B.Risky},B.Primary and not B.Risky
local function E()
return D and 0 or b.Button.Clear(C)end
local F=D and.6 or b.Button.Rim(C)
local G,H=af((A-1)*(q+8)/#z),af(A*(q+8)/#z)-8
local I=g(a("TextButton",{Name="Answer",AnchorPoint=ab(0,1),Position=d(0,j+G,1,-j),Size=c(H-G,k),ZIndex=3},r),{BackgroundColor3=function()
return D and aq(1,1,1)or b.Button.Color(C)end,BackgroundTransparency=E})
am.Corner(I,9,"ButtonCorner",9)
g(a("UIGradient",{},I),D and{Color=aV}or aR("Buttons",90))
local J=g(am.Border(I,F),{Color=B.Risky and"Danger"or D and"Accent"or"Rim"})
g(ao(I,{Text=tostring(B.Text or B[1]or"OK"),TextSize=13,TextXAlignment=an.Center,Position=c(6,0),Size=d(1,-12,1,0),ZIndex=4}),{TextColor3=function()
return D and aC()or b.Button.Text(C)end})
I.MouseEnter:Connect(function()
ac(I,h.Hover,{BackgroundTransparency=ad(0,E()-.1)})
ac(J,h.Hover,{Transparency=.15})
ar"Hover"end)
I.MouseLeave:Connect(function()
ac(I,h.Leave,{BackgroundTransparency=E()})
ac(J,h.Leave,{Transparency=F})end)
I.MouseButton1Click:Connect(function()
ar"Press"
if n.AutoDismiss~=false then
p:Dismiss()end
aa:SafeCallback(B.Func or B.Callback,p)end)end
local A=h.Pour(l,r,y,i,x,true)
local function B()
local C=l.Scale.Scale
A.Fit(af(w(t.AbsoluteSize.Y/C,v and v.AbsoluteSize.Y/C or 0)+.5))end
for C,D in ipairs{t,v or nil}do
D:GetPropertyChangedSignal"AbsoluteSize":Connect(B)end
local C=a("TextButton",{Name="Shade",BackgroundColor3=aq(),BackgroundTransparency=1,Size=ag(1,1),ZIndex=0},A.Shell)
al(C,aa.CornerRadius)
ac(C,h.Enter,{BackgroundTransparency=.55})
C.MouseButton1Click:Connect(function()
if n.Dismissable~=false then
p:Dismiss()end end)
local D=true
function p._again()
l:Ask(n,nil,p)end
function p:Dismiss()
if l.Unanswered==p then
l.Unanswered=nil end
if D then
D=false
l:ClosePopup()end end
ar(n.Risky and"Warning"or"Ask")
l:OpenPopup(A.Shell,function()
if D and l.MustAnswer then
l.Unanswered=p end
D,l.MustAnswer=false,false
if y~=o then
at(h.Move.Time,function()
y:Destroy()end)end
ac(C,h.Exit,{BackgroundTransparency=1})
A.Close()end,n.Dismissable==false)
l.MustAnswer=n.Dismissable==false
return p end
function m:AddDialog(n,o)
local p=typeof(n)=="table"and n or o or{}
if p.FooterButtons then
local q={}
for r,s in pairs(p.FooterButtons)do
aj(q,{Text=s.Title or r,Order=s.Order or 0,Risky=s.Variant=="Destructive",Primary=(s.Variant or"Primary")=="Primary",Func=s.Callback})end
table.sort(q,function(r,s)
return if r.Order==s.Order then tostring(r.Text)<tostring(s.Text)else r.Order<s.Order end)
p=bO(p,{Buttons=q,Dismissable=p.OutsideClickDismiss})end
if not aa.Toggled then
aa:Toggle(true)end
return l:Ask(p)end end end
do
function aa:Toggle(i)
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
self.Window:_setVisible(i)
local k=i and j.Unanswered
if k then
j.Unanswered=nil
k._again()end end
function aa:_showLook(i,j)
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
f[o]=p end
bs()
b5()
self:UpdateKeybindFrame()
local o=self.Window and self.Window._W
if o and o.Customizing then
o.Customizing.Refresh()end end
if bV()then
k=true end
local o=self.Window
local p=o and o._W
if k then
am.Apply()end
if p and k then
o:SetCornerRadius(i.set.WindowCorner or p.Info.OwnCornerRadius)end
if j and j>0 then
local q,r,s={},0,0
for t in pairs(l)do
q[t]=f[t]end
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
local v=p and p.Holder.Visible and cz(o)
self.ThemeMorph=a5.Heartbeat:Connect(function(w)
r+=w
if r>=j then
self.ThemeMorph:Disconnect()
self.ThemeMorph=nil
return n()end
if r-s<1/61 then
return end
s=r
local x=cr:GetValue(r/j,Enum.EasingStyle.Quint,Enum.EasingDirection.Out)
for y,z in pairs(l)do
local A=q[y]
if typeof(A)=="number"then
f[y]=A+(z-A)*x elseif A then
f[y]=A:Lerp(z,x)end end
for y,z in pairs(u)do
local A={}
for B=0,4 do
local C=B/4
A[B+1]=ColorSequenceKeypoint.new(C,b.Sample(z.a.Stops,C):Lerp(b.Sample(z.b.Stops,C),x))end
b.Painted[y]={Sequence=ColorSequence.new(A),Color=z.b.Color,Stops=z.b.Stops,Angle=z.a.Angle+(z.b.Angle-z.a.Angle)*x}end
bs(true,not(p and p.Holder.Visible),v and v())end)else
n()end
if p then
p:OnThemeChanged()
if o.OnThemeChanged then
task.spawn(o.OnThemeChanged,self.Theme)end end end
function aa:_mayRestyle()
return not b.Current.mine or self.PlayerActed==true end
function aa:SetTheme(i)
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
function aa:SetAccentGradient(i)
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
f.Accent,f.AccentDeep=k.Accent,k.AccentDeep
bs(true)
local m=self.Window and self.Window._W
if m and m.Customizing then
m.Customizing.Refresh()end end
function aa:FactoryReset()
c8()
ch()
self.AccentGradient=nil
self:_showLook({base=b.START,paint={},set={}},cs)
b.Save()
return true end
local i={BackgroundColor="PaneMid",MainColor="PaneTop",AccentColor="AccentDeep",OutlineColor="Rim",FontColor="TextPrimary",RedColor="Danger",DarkColor="PaneBottom"}
function aa:ApplyScheme(j)
if typeof(j)~="table"then
return false end
if not self:_mayRestyle()then
return true end
local k=b.Copy(b.Current)
k.tokens,j=k.tokens or{},table.clone(j)
for l,m in pairs(j)do
local n=i[l]or l
local o=f[n]
if o~=nil and typeof(m)==typeof(o)then
k.tokens[n]=m else
j[l]=nil end end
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
l.Ink=(l.PaneBottom or f.PaneBottom):Lerp(aq(),m and.3 or.8)end
if j.PaneTransparency and not j.WindowClear then
l.WindowClear,l.PopupClear=ai(j.PaneTransparency*.5,.16),0 end
self:_showLook(k)
if self.PlayerActed then
b.Save()end
return true end
function aa:GetScheme()
local j={}
for k,l in pairs(f)do
j[k]=l end
return j end
function aa:SetCursor()
return true end
function aa:SetDPIScale(j)
self.DPIScale=j/100
if self.Window then
self.Window:_rescale()end end
function aa:OnUnload(j)
aj(self.UnloadSignals,j)end
function aa:Unload()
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
table.clear(bd)
table.clear(a4)
if aP then
pcall(function()
aP:Destroy()end)end
if bp then
pcall(function()
bp:Destroy()end)end
for j,k in pairs(bE)do
pcall(function()
k:Destroy()end)
bE[j]=nil end
table.clear(self.Registry)
table.clear(bh)
table.clear(bN)
table.clear(b1)
table.clear(bi.Members)
table.clear(am.Bound)
table.clear(a7)
table.clear(ax.New)
table.clear(ax.Lists)end
local j,k=pcall(getgenv)
k=j and k or _G
k.Library=aa
return aa end
