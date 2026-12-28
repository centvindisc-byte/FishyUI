-- Generated from src/ by tools/build.sh: edit src/, not this. To write a script with it, read API.md instead.
--[[
    FishyUI — liquid glass UI library by Fishy Studios
    Drop-in API replacement for deividcomsono/Obsidian

    Target : Roblox client, Luau, any executor. Also previews in Studio edit mode.
    Load   : loadstring(game:HttpGet("https://raw.githubusercontent.com/centvindisc-byte/FishyUI/main/Library.lua"))()
]]
local d,c,ag,ap,ab,aq,ad,ai,ae,af,ah,aj,an,as=UDim2.new,UDim2.fromOffset,UDim2.fromScale,UDim.new,Vector2.new,Color3.new,math.max,math.min,math.clamp,math.floor,math.abs,table.insert,Enum.TextXAlignment,task.delay
local function aH(i)
local j=game:GetService(i)
return typeof(cloneref)=="function"and cloneref(j)or j end
local bo=aH"GuiService"
local bF=aH"HttpService"
local aT=aH"Players"
local a5=aH"RunService"
local bY=aH"TextService"
local cp=aH"TweenService"
local aF=aH"UserInputService"
local bp=aH"Workspace"
local function aN(...)
local i,j={},{...}
for k=1,#j,2 do
aj(i,NumberSequenceKeypoint.new(j[k],j[k+1]))end
return NumberSequence.new(i)end
local bf=Font.fromEnum(Enum.Font.GothamBold)
local av=Font.new(bf.Family,Enum.FontWeight.Medium)
local bG=Font.fromEnum(Enum.Font.RobotoMono)
local aw={Bold=bf,Medium=av,Mono=bG,Room=1}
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
local e=table.clone(aI.Dusk)
local aJ="FishyUI"
local bH=aJ.."/theme.txt"
local cq=.45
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
local q=o and e[o]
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
writefile(b.FILE,bF:JSONEncode{version=2,current=b.Encode(b.Current),mine=b.Current.mine==true,saved=i})end)end
function b.Load()
if typeof(readfile)~="function"or typeof(isfile)~="function"then
return nil end
local i
pcall(function()
if isfile(b.FILE)then
local j=bF:JSONDecode(readfile(b.FILE))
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
aj(b.Saved,{name=n,look=m})end end elseif isfile(bH)then
local j=readfile(bH)
if j~="Amethyst"and rawget(aI,j)then
i={base=j,paint={},set={}}end end end)
return i end
local bI={b.DEFAULT_NAME}
function b.Find(i)
for j,k in ipairs(b.Saved)do
if k.name==i then
return k,j end end
return nil end
function b.Relist()
table.clear(bI)
aj(bI,b.DEFAULT_NAME)
for i,j in ipairs(b.Saved)do
aj(bI,j.name)end end
setmetatable(aI,{__index=function(i,j)
if j==b.DEFAULT_NAME then
return e end
local k=b.Find(j)
return k and(b.Resolve(k.look))or nil end})
local function aC()
local i=e.Accent
local j=.3*i.R+.59*i.G+.11*i.B>.55
return j and e.Ink or aq(1,1,1)end
local function bJ()
if b.Painted.Window then
return b.Painted.Window.Sequence end
local i=e.LensTint
local j=aq(i.R*.6,i.G*.6,i.B*.6)
local k=if e.PaneMid.G<.5 then ai(e.PaneTransparency,.3)*.9 else 0
return ColorSequence.new{ColorSequenceKeypoint.new(.0,e.PaneTop:Lerp(j,k)),ColorSequenceKeypoint.new(.5,e.PaneMid:Lerp(j,k)),ColorSequenceKeypoint.new(1.0,e.PaneBottom:Lerp(j,k))}end
local function cS()
return ColorSequence.new{ColorSequenceKeypoint.new(.00,b.Current.paint.Edge and e.EdgeMid or aq(1,1,1)),ColorSequenceKeypoint.new(.40,e.EdgeMid),ColorSequenceKeypoint.new(1.00,e.EdgeLow)}end
local function cr()
local i=e.SheenTransparency
return aN(0,i,.55,i+(1-i)*.65,1,1)end
local cs={GlassEdge="rbxassetid://108437916503362",GlassGlow="rbxassetid://99623734860368",Spark="rbxassetid://86707188750389"}
local function a6(i,j)
return TweenInfo.new(i,Enum.EasingStyle[j],Enum.EasingDirection.Out)end
local g={Now=a6(0,"Quad"),Press=a6(.1,"Quad"),Hover=a6(.18,"Quart"),Leave=a6(.32,"Quart"),Enter=a6(.26,"Quint"),Exit=a6(.16,"Quad"),Move=a6(.4,"Quint")}
local aa={ViewportFill=.94,MinWindow=ab(600,400),FooterHeight=28,ResizeGrip=18,HeaderButton=32,HeaderButtons=3,SliceBaseRadius=18,GlowRingInset=28,SidebarWidth=208,SidebarInset=12,SidebarPad=4,BrandHeight=56,TabHeight=38,TabGap=4,TabRadius=10,IconX=12,IconSize=16,SubHeight=28,DrawerPadTop=2,DrawerPadBottom=6,BeadHeight=24,DragHold=.22,DragSlop=8,LiftScale=1.03,PageHeaderHeight=60,PagePadding=14,ColumnGap=12,CardPadding=12,CardRadius=12,ElementGap=8,Grip=72,TapSlop=6,PingGood=100,PingFair=200}
aa.RailX=aa.IconX+aa.IconSize/2
aa.LabelX=aa.IconX+aa.IconSize+12
aa.HeaderReserve=14+aa.HeaderButtons*aa.HeaderButton+14
local at={Quick=900,Move=420,Glide=150,Give=.9}
local bK={TabLens={Height=aa.TabHeight,MaxStretch=22,StretchPerSpeed=.045,Squash=5,PressX=4,PressY=2,FlareRest=.62,FlarePeak=.24},Bead={Height=aa.BeadHeight,MaxStretch=9,StretchPerSpeed=.035,Squash=1,PressX=0,PressY=0},Slot={Height=aa.TabHeight,MaxStretch=12,StretchPerSpeed=.04,Squash=3,PressX=0,PressY=0},ListLens={Height=28,MaxStretch=10,StretchPerSpeed=.03,Squash=3,PressX=0,PressY=0}}
local h={LocalPlayer=aT.LocalPlayer,IsMobile=aF.TouchEnabled and not aF.KeyboardEnabled,ScreenGui=nil,Window=nil,KeybindFrame=nil,Toggled=false,Unloaded=false,Options={},Toggles={},Labels={},Buttons={},DependencyBoxes={},Signals={},UnloadSignals={},Icons={},Themes=aI,ThemeOrder=bI,Theme=b.DEFAULT_NAME,StartTheme=b.START,Language="en",FontFamily="Gotham",AccentGradient=nil,Registry={},ActivityLog={},ActivityListeners={},CornerRadius=14,DPIScale=1,NotifySide="Right",ShowCustomCursor=true,Cursor="Default",CursorStyles={"Default"},ForceCheckbox=false,ShowToggleFrameInKeybinds=true,ToggleKeybind=Enum.KeyCode.RightControl,Scheme={BackgroundColor=e.PaneMid,MainColor=e.PaneTop,AccentColor=e.AccentDeep,OutlineColor=e.PaneTop,FontColor=e.TextPrimary,RedColor=e.Danger,DarkColor=e.PaneBottom,WhiteColor=aq(1,1,1),Font=bf}}
local function a(i,j,k)
local l=Instance.new(i)
for m,n in pairs(j)do
l[m]=n end
if k then
l.Parent=k end
return l end
local function ac(i,j,k)
local l=cp:Create(i,j,k)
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
local function ct(i)
i.Thickness=am.Get("Border",1)end
function am.Border(i,j)
local k=a("UIStroke",{ApplyStrokeMode=Enum.ApplyStrokeMode.Border,Transparency=j},i)
am.Bound[k]=ct
if am.Get("Border",1)~=1 then
ct(k)end
return k end
local a7={}
local function aQ()
return am.Get("TextSize",100)/100 end
local function aU(i)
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
local function bZ(i)
if typeof(i)=="function"then
return i()end
return e[i]end
local function cu(i)
for j,k in ipairs(i)do
local l=h.Registry[k[1]]
k[3]=k[3]or l and l[k[2]]or k[1][k[2]]end
return function(j,k)
for l,m in ipairs(i)do
local n=m[3]
if typeof(n)~="number"then
n=bZ(n)end
local o=1-(1-n)*j
if m[4]then
m[4]:Cancel()end
m[4]=k and ac(m[1],k,{[m[2]]=o})
if not k then
m[1][m[2]]=o end end end end
local bg={}
local a_=nil
local bL={}
local bh={Members={}}
local b_={bh}
local function cT(i)
local j={hidden=i,stale=false,Members={}}
aj(b_,j)
return j end
local function cv(i)
local j=bL[i]or bh
j.Members[i],bL[i],bg[i],h.Registry[i]=nil,nil,nil,nil end
setmetatable(h.Registry,{__newindex=function(i,j,k)
rawset(i,j,k)
bh.Members[j]=k end})
local b0,b1=0,false
local function cU()
local i=h.Registry
for j in pairs(i)do
if j.Parent==nil then
cv(j)end end
for j in pairs(am.Bound)do
if j.Parent==nil then
am.Bound[j]=nil end end
for j in pairs(a7)do
if j.Parent==nil then
a7[j]=nil end end end
local function f(i,j)
local k=h.Registry[i]
local l=bg[i]
if not k then
k={}
rawset(h.Registry,i,k)
bL[i]=a_
local m=a_ or bh
m.Members[i]=k
b0+=1
if b0>=1000 and not b1 then
b1=true
task.defer(function()
b1,b0=false,0
if not h.Unloaded then
cU()end end)end end
if not l then
l={}
bg[i]=l end
for m,n in pairs(j)do
local o=bZ(n)
k[m]=n
l[m]=o
i[m]=o end
return i end
local function cw(i,j,k)
if not k and i.Parent==nil then
return cv(i)end
local l=bg[i]
if not l then
l={}
bg[i]=l end
for m,n in pairs(j)do
local o=bZ(n)
if l[m]~=o or not(k or m=="Rotation")then
l[m]=o
i[m]=o end end end
local function bq(i,j,k)
for l,m in ipairs(b_)do
if m.hidden or(j and m~=bh)then
m.stale=true else
for n,o in pairs(m.Members)do
if not(k and k[n])then
cw(n,o,i)end end end end end
local function cx(i)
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
cw(j,k,false)end end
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
local function a0()
local i=b.Painted.Accent
return i and i.Sequence or ColorSequence.new(e.AccentDeep,e.Accent)end
local function cy()
local i=b.Painted.Toggles
return i and i.Sequence or a0()end
local function cW()
local i=b.Painted.Sliders
return i and i.Sequence or a0()end
local b2=ColorSequence.new(aq(1,1,1))
local function aV(i,j,k)
return{Color=function()
local l=b.Painted[i]
if l then
return l.Sequence end
return k and k()or b2 end,Rotation=function()
local l=b.Painted[i]
return l and l.Angle or j end}end
function h:Log(i)
aj(self.ActivityLog,1,{time=os.date"%H:%M:%S",title=tostring(i)})
while#self.ActivityLog>20 do
table.remove(self.ActivityLog)end
for j,k in ipairs(self.ActivityListeners)do
self:SafeCallback(k)end end
local function b3()
local i=h.Scheme
i.BackgroundColor=e.PaneMid
i.MainColor=e.PaneTop
i.AccentColor=e.AccentDeep
i.OutlineColor=e.PaneTop:Lerp(e.AccentDeep,.35)
i.FontColor=e.TextPrimary
i.DarkColor=e.PaneBottom end
local a1={Bold={FontFace=function()
return aw.Bold end},Medium={FontFace=function()
return aw.Medium end},Mono={FontFace=function()
return aw.Mono end}}
local ao
do
local i={BackgroundTransparency=1,TextSize=14,TextXAlignment=an.Left,TextTruncate=Enum.TextTruncate.AtEnd}
function ao(j,k,l)
local m=Instance.new"TextLabel"
for n,o in pairs(i)do
if k[n]==nil then
m[n]=o end end
for n,o in pairs(k)do
if n~="FontFace"then
m[n]=o end end
local n=k.FontFace
f(m,a1[if n==bG then"Mono"elseif n==av then"Medium"else"Bold"])
if not l then
aU(m)end
m.Parent=j
return m end end
local function aE(i,j,k)
local l=bY:GetTextSize(i,j,k,ab(4000,200)).X
return math.ceil(l*aQ()*aw.Room)end
local function b4(i,j)
local k={}
for l,m in pairs(i)do
k[l]=m end
for l,m in pairs(j or{})do
k[l]=m end
return k end
local br,bs
local function aW()
if br then
return br end
local i=h.ScreenGui
local j=i and i.Parent and i.AbsoluteSize
if j and j.X>0 then
br=j
return j end
local k=bp.CurrentCamera
return k and k.ViewportSize or ab(1280,720)end
local function cz()
local i=h.ScreenGui
if not(i and i.Parent)then
return bo:GetGuiInset().Y end
bs=bs or ad(0,-i.AbsolutePosition.Y)
return bs end
local function cA()
local i=bp.CurrentCamera
return i and i.ViewportSize or ab(1280,720)end
local function cB(i)
if typeof(i)=="number"then
return"rbxassetid://"..i end
if typeof(i)=="string"then
if i:match"^rbxasset"or i:match"^https?://"then
return i end
if tonumber(i)then
return"rbxassetid://"..i end
return h.Icons[i]end
return nil end
local function cX(i)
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
local bM
do
local i={LeftShift="LShift",RightShift="RShift",LeftControl="LCtrl",RightControl="RCtrl",LeftAlt="LAlt",RightAlt="RAlt",LeftSuper="LCmd",RightSuper="RCmd",Return="Enter",Backspace="Back",CapsLock="Caps",Escape="Esc",PageUp="PgUp",PageDown="PgDn",MB1="MB1",MB2="MB2",MB3="MB3",Zero="0",One="1",Two="2",Three="3",Four="4",Five="5",Six="6",Seven="7",Eight="8",Nine="9"}
function bM(j)
if not j or j==""or j=="None"then
return"None"end
return i[j]or j end end
local function aK(i)
return i.UserInputType==Enum.UserInputType.MouseButton1 or i.UserInputType==Enum.UserInputType.Touch end
local bN={}
local function aR(i,j,k)
local l=i.UserInputType==Enum.UserInputType.Touch
local m,n={os.clock()},{i.Position}
local o,p
local function q()
o:Disconnect()
p:Disconnect()
bN[q]=nil end
bN[q]=true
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
local function bO(i,j,k,l,m)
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
aR(n,function(v)
k(q(v))end,l)end)end
local function cY()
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
local function b5(i)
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
function h:GiveSignal(i)
aj(self.Signals,i)
return i end
function h:SafeCallback(i,...)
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
if h.Unloaded then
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
local function bt(i,j,k,l,m)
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
local function cC(i,j,k)
if typeof(k)=="number"then
i[j]=k else
f(i,{[j]=k})end end
local function bP(i,j,k,l)
local m=f(a("ImageLabel",{Name="GlassEdge",Size=ag(1,1),BackgroundTransparency=1,BorderSizePixel=0,Image=cs.GlassEdge,ScaleType=Enum.ScaleType.Slice,SliceCenter=Rect.new(50,50,78,78),SliceScale=ad(j,1)/aa.SliceBaseRadius,ZIndex=l or 1},i),{ImageColor3=function()
return b.Current.paint.Edge and aq(1,1,1)or e.Rim end})
cC(m,"ImageTransparency",k)
f(a("UIGradient",{Rotation=104,Transparency=aN(0,0,.50,.30,1,.08)},m),{Color=cS})
return m end
local function bi(i,j,k,l)
local m=f(a("ImageLabel",{Name="Shadow",AnchorPoint=ab(.5,.5),Position=ag(.5,.5),Size=d(1,j*2,1,j*2),BackgroundTransparency=1,Image=cs.GlassGlow,ScaleType=Enum.ScaleType.Slice,SliceCenter=Rect.new(50,50,78,78),SliceScale=j/aa.GlowRingInset,ZIndex=l or 0},i),{ImageColor3="Shadow"})
cC(m,"ImageTransparency",k)
return m end
local function cZ(i,j,k,l)
local m=f(a("Frame",{Name="Specular",AnchorPoint=ab(.5,0),Position=d(.5,0,0,1),Size=d(1,-j,0,1),BackgroundColor3=aq(1,1,1),BorderSizePixel=0,ZIndex=l or 1},i),{BackgroundTransparency=function()
return 1-(1-k)*(1-e.Calm)end})
a("UIGradient",{Transparency=aN(0,1,.5,0,1,1)},m)
return m end
local function bQ()
local i=e.PaneMid
return ae((i.R*.3+i.G*.6+i.B*.1-.35)/.3,0,1)end
local function a8(i)
local j,k=b.Painted.Popups,b.Painted.Window
if j then
return b.Sample(j.Stops,i)end
local l=if k and#k.Stops>1 then.3 else 1
local m=e.LensTint
local n=(1-bQ())*(.2+.8*ae((ad(e.Rim.R,e.Rim.G,e.Rim.B)-.58)/.42,0,1))*(1-.7*e.Calm)
local o=aq(m.R*.54,m.G*.56,m.B*(.76-.2*e.Calm))
local p,q=e.PaneMid:Lerp(e.PaneTop,l):Lerp(o,.42*n),e.PaneMid:Lerp(o,.3*n)
local r=e.PaneMid:Lerp(e.PaneBottom,l):Lerp(o,.2*n):Lerp(e.AccentDeep,.08)
if i<.5 then
return p:Lerp(q,i*2)end
return q:Lerp(r,i*2-1)end
local function bR()
return ColorSequence.new{ColorSequenceKeypoint.new(0,a8(0)),ColorSequenceKeypoint.new(.5,a8(.5)),ColorSequenceKeypoint.new(1,a8(1))}end
local function a9()
local i,j=a8(.5),e.Accent
for k=1,20 do
if b.Contrast(j,i)>=b.READABLE then
break end
j=j:Lerp(e.TextPrimary,.1)end
return j end
local function bu()
return ad(0,e.BorderTransparency-.12)end
local function b6(i,j,k,l)
i.BackgroundColor3=aq(1,1,1)
i.BorderSizePixel=0
f(i,{BackgroundTransparency=l and"WindowClear"or"PaneTransparency"})
local m=al(i,j)
local n=f(a("UIGradient",{Rotation=115},i),l and aV("Window",115,bJ)or aV("Popups",90,bR))
if l then
f(n,{Transparency=function()
return aN(0,.05*(1-e.Calm),1,.08*(1-e.Calm))end})end
local o=f(am.Border(i),{Color="Rim",Transparency="BorderTransparency"})
a("UIGradient",{Rotation=110,Transparency=aN(0,0,.45,.72,1,.4)},o)
local p=cZ(i,j*4,.35,k-1)
local q=bP(i,j,"EdgeTransparency",k)
return{Corner=m,Border=o,Specular=p,Edge=q}end
local function c_()
return 1-e.CardFill end
local function c0()
return b.Current.paint.Borders and.4 or.68+e.BorderTransparency*.3 end
local function cD(i)
return function()
return b.Painted[i]and aq(1,1,1)or e.Deep end end
local function b7()
return.5+.28*ad(bQ(),e.Field.G)end
local function bv()
return if b.Current.paint.Borders then e.Rim else e.Rim:Lerp(e.LensTint,ad(bQ(),.85))end
local function bj(i,j,k)
local l=b6(i,j,k)
f(i,{BackgroundTransparency="PopupClear"})
return l end
local a2,aX,bk,aL=1,2,3,4
local function bw(i,j)
local k={t=-1}
k.Clip=a("Frame",{Name="Join",BackgroundTransparency=1,ClipsDescendants=true,Visible=false,ZIndex=j},i)
k.Ring=a("Frame",{BackgroundTransparency=1,AnchorPoint=ab(.5,.5)},k.Clip)
local function l(m,n)
local o=a("Frame",{BackgroundTransparency=1,Position=c(n,n),Size=d(1,-n*2,1,-n*2),ZIndex=m},k.Ring)
a("UICorner",{CornerRadius=ap(.5,0)},o)
return a("UIStroke",{},o)end
k.GlassStroke,k.RimStroke=l(1,0),l(2,1)
f(k.RimStroke,{Color="Rim",Transparency=bu})
f(k.GlassStroke,{Color=function()
return a8(ad(0,k.t))end})
function k.Place(m,n,o,p,q,r,s,t,u)
m(k.Clip,"Visible",p>=1)
if p<1 then
return end
local v=3
local w=if n<=aX then not o else o
local x,y,z,A
if n%2==1 then
x,y=w and q-p or s-v,n==a2 and r or t-p
z,A=w and 0 or p+v,n==a2 and p or 0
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
k.GlassStroke.Color=a8(B)end end
return k end
local function bS(i,j)
i.BorderSizePixel=0
f(i,{BackgroundColor3=cD"Cards",BackgroundTransparency=c_})
am.Corner(i,j,"CardCorner",12)
f(a("UIGradient",{},i),aV("Cards",90))
return f(am.Border(i),{Color="Rim",Transparency=c0})end
local function ba(i,j,k)
local function l()
return not k and b.Painted.Fields end
i.BorderSizePixel=0
f(i,{BackgroundColor3=function()
return l()and aq(1,1,1)or e.Field end,BackgroundTransparency=function()
if l()then
return.12 end
return ai(e.FieldTransparency,.5+.4*ad(bQ(),e.Field.G))end})
am.Corner(i,j,"ButtonCorner",9)
local m=a("UIGradient",{Transparency=aN(0,0,1,.35),Rotation=90},i)
if not k then
f(m,aV("Fields",90))end
return f(am.Border(i,.78),{Color=bv})end
local function cE(i,j,k,l)
local m=h.Registry[i].BackgroundTransparency
local function n()
local o=m()
return k.Disabled and o+(1-o)*.5 or o end
f(i,{BackgroundTransparency=n})
return function()
l.TextTransparency=k.Disabled and.5 or 0
i.BackgroundTransparency,j.Transparency=n(),k.Disabled and.9 or.78 end end
local function b8(i,j,k,l)
local m=a("Frame",{Name="Fill",BackgroundColor3=aq(1,1,1),BorderSizePixel=0,ZIndex=j},i)
f(a("UIGradient",{},m),{Color=k,Rotation=function()
local n=b.Painted[l]or b.Painted.Accent
return n and n.Angle or 0 end})
return m end
local function b9(i,j,k,l)
local m=f(a("Frame",{Name="Knob",AnchorPoint=ab(.5,.5),Size=c(j,j),BorderSizePixel=0,ZIndex=l},i),{BackgroundColor3=function()
return(b.Current.paint.Knobs or e.Knob.G>.5)and e.Knob or aq(1,1,1)end})
if k then
al(m,k)end
f(a("UIStroke",{Transparency=.65},m),{Color=function()
return b.Current.paint.Knobs and b.Luminance(e.Knob)<.2 and aq(1,1,1)or e.Ink end})
return m end
local function ca()
if b.Painted.Tabs then
return.25 end
return if b.Painted.Accent or b.Painted.Window then.62 else.62+.04*math.ceil(ad(0,b.Luminance(e.Accent)-.5)*12.5)end
local function bb(i,j,k,l,m)
local n=f(a("Frame",{Name="Lens",AnchorPoint=ab(.5,.5),Position=ag(.5,.5),Size=ag(1,1),BackgroundColor3=aq(1,1,1),BorderSizePixel=0,ZIndex=k},i),{BackgroundTransparency=ca})
al(n,j)
f(a("UIGradient",{Transparency=NumberSequence.new(0,m and 0 or.63)},n),aV("Tabs",0,a0))
if l then
f(a("UIStroke",{ApplyStrokeMode=Enum.ApplyStrokeMode.Border,Transparency=.6},n),{Color="Accent"})end
return n end
local function bx(i,j,k,l,m)
local n=a("Frame",{Name="Tile",AnchorPoint=ab(.5,.5),Size=c(k,l),BackgroundColor3=aq(1,1,1),BorderSizePixel=0,ZIndex=j},i)
al(n,m or 8)
f(a("UIGradient",{Rotation=45},n),{Color=a0})
return n end
local function c1(i,j)
local k=ad(i.AbsoluteSize.X,i.AbsoluteSize.Y)
local l=f(a("Frame",{Name="Pulse",AnchorPoint=ab(.5,.5),Position=ag(.5,.5),Size=c(0,0),BackgroundTransparency=.72,BorderSizePixel=0,ZIndex=j or 5},i),{BackgroundColor3="Accent"})
al(l,999)
ac(l,g.Move,{Size=c(k*1.3,k*1.3),BackgroundTransparency=1})
as(g.Move.Time,function()
l:Destroy()end)end
local function cb(i,j,k)
local l=a("TextButton",{Name=j,Text="",AutoButtonColor=false,BackgroundTransparency=1,AnchorPoint=ab(1,0),Position=d(1,-aa.PagePadding-k*aa.HeaderButton,0,14),Size=c(aa.HeaderButton,aa.HeaderButton),ZIndex=20},i)
local m
local function n(o)
if not m then
m=f(a("Frame",{Name="Plate",AnchorPoint=ab(.5,.5),Position=ag(.5,.5),Size=d(1,-6,0,24),BackgroundTransparency=1,BorderSizePixel=0,ZIndex=20},l),{BackgroundColor3="LensTint"})
al(m,7)end
ac(m,o and g.Hover or g.Leave,{BackgroundTransparency=o and.8 or 1})end
local o=a("UIScale",{Scale=1},l)
l.MouseEnter:Connect(function()
n(true)
ac(o,g.Enter,{Scale=1.08})
ar"Hover"end)
l.MouseLeave:Connect(function()
n(false)
ac(o,g.Leave,{Scale=1})end)
l.MouseButton1Down:Connect(function()
ac(o,g.Press,{Scale=.9})end)
l.MouseButton1Up:Connect(function()
ac(o,g.Enter,{Scale=1.08})end)
l.MouseButton1Click:Connect(function()
ar"Press"end)
return l end
local function c2(i,j)
local k=a("TextButton",{Name="Close",Text="",AutoButtonColor=false,BackgroundTransparency=1,AnchorPoint=ab(1,0),Position=d(1,-10,0,10),Size=c(18,18),ZIndex=30},i)
local l=f(a("Frame",{Size=ag(1,1),BackgroundTransparency=.9,BorderSizePixel=0,ZIndex=30},k),{BackgroundColor3="LensTint"})
al(l,6)
local m=f(a("Frame",{AnchorPoint=ab(.5,.5),Position=ag(.5,.5),Size=c(9,2),BorderSizePixel=0,ZIndex=31},k),{BackgroundColor3="TextSecondary"})
al(m,1)
k.MouseEnter:Connect(function()
ac(l,g.Hover,{BackgroundTransparency=.76})
ac(m,g.Hover,{Size=c(11,2),BackgroundColor3=e.TextPrimary})
ar"Hover"end)
k.MouseLeave:Connect(function()
ac(l,g.Leave,{BackgroundTransparency=.9})
ac(m,g.Leave,{Size=c(9,2),BackgroundColor3=e.TextSecondary})end)
k.MouseButton1Click:Connect(function()
j:ClosePopup()end)
return k end
local function bl(i,j,k,l)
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
local function cF(i,j)
local k=a("Frame",{Name="Chevron",AnchorPoint=ab(.5,.5),BackgroundTransparency=1,Size=c(10,10),ZIndex=j},i)
local l={}
for m,n in ipairs{45,-45}do
l[m]=a("Frame",{AnchorPoint=ab(.5,.5),Position=d(.5,0,.5,m==1 and-2 or 2),Size=c(6,1.5),Rotation=n,BorderSizePixel=0,ZIndex=j},k)
ax.Add(l[m])end
return k,l end
local function c3(i,j)
local k=a("Frame",{Name="Check",AnchorPoint=ab(.5,.5),Position=ag(.5,.5),BackgroundTransparency=1,Size=c(12,12),ZIndex=j},i)
local l=f(a("Frame",{AnchorPoint=ab(.5,.5),Position=c(2.9,7.3),Size=c(0,2),Rotation=45,BorderSizePixel=0,ZIndex=j},k),{BackgroundColor3=aC})
local m=f(a("Frame",{AnchorPoint=ab(.5,.5),Position=c(7.3,5.6),Size=c(0,2),Rotation=-50,BorderSizePixel=0,ZIndex=j},k),{BackgroundColor3=aC})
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
ac(l,g.Press,{Size=c(4.5,2)})
as(.08,function()
if r==n then
ac(m,g.Exit,{Size=c(9,2)})end end)else
ac(m,g.Exit,{Size=c(0,2)})
ac(l,g.Exit,{Size=c(0,2)})end end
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
return e.Accent end
if i==2 then
return e.Warning end
return e.Danger end
function au.Clock(i)
i=ad(0,af(i))
return string.format("%02d:%02d:%02d",af(i/3600),af(i%3600/60),i%60)end
function au.OnTick(i)
aj(au.Listeners,i)end
function au.Tell()
for i,j in ipairs(au.Listeners)do
h:SafeCallback(j)end end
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
au.Ping=cY()
au.Tell()end
local function j()
if h.Unloaded then
return end
i()
au.Timer=as(1,j)end
task.defer(j)end
local cc,a3={},nil
function au.CountFrames(i,j)
cc[i]=j or nil
if next(cc)==nil then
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
table.clear(cc)
if a3 then
a3:Disconnect()end
a3=nil
if au.Timer then
task.cancel(au.Timer)end
au.Timer=nil end
local by=aJ.."/setup.json"
local ay={TabOrder={},Folds={},FontFamily="Gotham",Pill=""}
local function bc()
if typeof(writefile)~="function"then
return end
pcall(function()
if typeof(isfolder)=="function"and typeof(makefolder)=="function"and not isfolder(aJ)then
makefolder(aJ)end
writefile(by,bF:JSONEncode(ay))end)end
local function c4()
if typeof(readfile)~="function"or typeof(isfile)~="function"then
return end
pcall(function()
if not isfile(by)then
return end
local i=bF:JSONDecode(readfile(by))
if typeof(i)~="table"then
return end
for j,k in pairs(i)do
if typeof(k)==typeof(ay[j])then
ay[j]=k end end end)end
local function c5()
ay.FontFamily,ay.Pill,ay.SoundEnabled,ay.SoundVolume,ay.TabOrder,ay.Folds="Gotham","",true,.6,{},{}
if typeof(delfile)=="function"and typeof(isfile)=="function"then
pcall(function()
if isfile(by)then
delfile(by)end
if isfile(bH)then
delfile(bH)end end)else
bc()end end
function h:SetLanguage()
return true end
function h:T(i)
return i=="factory_reset"and"Factory Reset"or i end
local bz={{Name="Gotham",Font=Enum.Font.Gotham,Weights={400,500,700,900}},{Name="Builder",Font=Enum.Font.BuilderSans},{Name="Roboto",Font=Enum.Font.Roboto},{Name="Nunito",Font=Enum.Font.Nunito,Label=11},{Name="Ubuntu",Font=Enum.Font.Ubuntu},{Name="Source",Font=Enum.Font.SourceSans,Label=12},{Name="Titillium",Font=Enum.Font.TitilliumWeb,Label=12},{Name="Josefin",Font=Enum.Font.JosefinSans,Label=11},{Name="Oswald",Font=Enum.Font.Oswald,Label=12},{Name="Merriweather",Font=Enum.Font.Merriweather,Room=1.08},{Name="Fredoka",Font=Enum.Font.FredokaOne,Weights={400}},{Name="Mono",Font=Enum.Font.RobotoMono,Room=1.12}}
for i,j in ipairs(bz)do
j.Family=Font.fromEnum(j.Font).Family
j.Weights=j.Weights or{400,700}
b.Fonts[j.Name]=j end
local cd={[100]="Thin",[200]="ExtraLight",[300]="Light",[400]="Regular",[500]="Medium",[600]="SemiBold",[700]="Bold",[800]="ExtraBold",[900]="Heavy"}
local function bA(i,j)
return Font.new(i.Family,Enum.FontWeight[cd[ae(af(j/100+.5),1,9)*100]])end
local function c6(i)
if i.Learned then
return true end
local j,k=pcall(function()
return bY:GetFamilyInfoAsync(i.Family)end)
if not j or typeof(k)~="table"or typeof(k.Faces)~="table"then
return false end
local l,m={},{}
for n,o in pairs(k.Faces)do
local p=typeof(o.Weight)=="EnumItem"and o.Weight.Value or tonumber(o.Weight)
if p and cd[p]and not l[p]then
l[p]=true
aj(m,p)end end
if#m==0 then
return false end
table.sort(m)
i.Weights,i.Learned=m,true
return true end
local function bT()
local i=b.Current
local j=b.Fonts[i.font or ay.FontFamily]or bz[1]
local k=i.set.Weight or 500
local l=ai(900,k+200)
local m=j.Name..k
h.FontFamily=j.Name
if aw.Id==m then
return false end
aw.Id=m
aw.Bold,aw.Medium=bA(j,l),bA(j,k)
aw.Mono=if j.Name=="Mono"then aw.Bold else bG
aw.Room=(j.Room or 1)*(1+ad(0,l-700)/200*.08)
h.Scheme.Font=aw.Bold
return true end
function h:SetFontFamily(i)
local j=b.Current
if j.font and not self:_mayRestyle()then
return true end
ay.FontFamily=(b.Fonts[i]or bz[1]).Name
bc()
if j.font then
j.font=nil
b.Save()end
if bT()then
am.Apply()end
bq()
return true end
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
a("TextButton",{Name="Catcher",Text="",AutoButtonColor=false,BackgroundTransparency=1,Size=ag(1,1),ZIndex=0},m)
a("Folder",{Name="PopupCatcher"},H)
m.AnchorPoint,m.ZIndex,m.ClipsDescendants=Vector2.zero,2,true
m.Parent=I
local M=bi(I,20,"ShadowTransparency",0)
M.AnchorPoint=Vector2.zero
local N=z and{bw(I,3),bw(I,3)}or{}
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
R[_],S[_]=ak.Solve(R[_],S[_],T[_],U and _%2==0 and at.Move or at.Quick,1,W)
Z=true else
R[_],S[_]=T[_],0 end end
return Z and(U or ah(R[P]-A)>3)end
function V:Render()
local W,X=af(R[1]+.5),af(R[2]+.5)
local Y,Z=ad(W+2,af(R[3]+.5)),ad(X+1,af(R[4]+.5))
local _,az=Y-W,Z-X
local aA=ah((t and Z or X)-A)
local aB=U and ai(28,_*.34)*ae(1.3-2*az/p,0,1)or 0
local aG=af(ai(ad(s,aB),_/2,ad(az,4))+.5)
local aM=z and af(aG*ae(1-aA/6,0,1)+.5)or 0
local aO=t and X or X-aM
O(m,"Position",c(W+J,aO+K))
O(m,"Size",c(_,az+aM))
O(r,"CornerRadius",ap(0,aG))
local aP=af(ae(1-ah(R[P]-A)/p,0,1)*18+.5)
O(L,"Position",c(0,w[2]-aO-B*aP))
O(L,"Size",c(q and o or _,p))
O(L,"Visible",az>26)
O(M,"Position",c(W-20+J,aO-20+K))
O(M,"Size",c(_+40,az+aM+40))
for aS,aY in ipairs(N)do
local aZ=if aS==2 then y.X-Y else W-x.X
local a4=af(ae(ai(aZ,az*.5,k*(1-aA/4)),0,k)+.5)
aY.Place(O,t and bk or a2,(aS==2)~=t,a4,W+J,X+K,Y+J,Z+K,t and 4000 or az+aM)end
if not U and not V.gone and ah(R[P]-A)<=3 then
V.gone=true
task.defer(function()
H:Destroy()
if h.Unloaded or not n.Parent or n:FindFirstChildOfClass"UIScale"then
return end
local aS=a("UIScale",{Scale=1.025},n)
ac(aS,g.Move,{Scale=1})
as(g.Move.Time,function()
aS:Destroy()end)end)end end
function V.Close()
U,m.Interactable=false,false
ak.Wake(V)end
V:Render()
ak.Wake(V)
return V end end
local aG,bB,aY,bm,cG,cH,az,ce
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
function bB(r,s)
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
t=bB(r,s)end
if not t then
return end
local z=f(a("ImageLabel",{Name="Cells",BackgroundTransparency=1,Image=t,ScaleType=Enum.ScaleType.Tile,TileSize=ag(1/v,1/w),Size=ag(1,1),ZIndex=x},u),{ImageColor3=function()
return e.PaneMid:Lerp(e.Deep,.72)end})
if y then
al(z,y)end end
function aY()
if p==nil then
p=bB(j,i)end
return p end
function bm(u,v)
if not aY()then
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
local function u(v)
local w=b.Painted[v]or b.Painted.Accent
local x=w and w.Stops[#w.Stops].color or e.Accent
if.2126*x.R+.7152*x.G+.0722*x.B>.85 then
return e.Ink:Lerp(e.AccentDeep,.25)end
return aq(1,1,1):Lerp(x,e.Calm)end
function cG()
return u"Toggles"end
function cH()
return u"Sliders"end
az={live={},connection=nil}
local v=12
local w=.42
function az.Stop()
if az.connection then
az.connection:Disconnect()end
az.connection=nil
table.clear(az.live)end
function az.Release()
for x in pairs(az.live)do
x.hovered,x.held=false,false end end
function b.Grain(x,y,z,A,B,C,D)
local E=aY()
if not E then
return nil end
local F=f(a("ImageLabel",{Name="Pixels",BackgroundTransparency=1,Image=E,ImageRectOffset=ab(B,0),ImageRectSize=ab(z*m/A,m),Size=c(z,A),ZIndex=y},x),D)
a("UIGradient",{Transparency=C},F)
return F end
b.ENDS=aN(0,0,.28,1,.72,1,1,0)
function b.Faint(x)
return x+(1-x)*.4*(e.Calm or 0)end
function b.Lit(x,y)
return function()
if x.Disabled then
return ColorSequence.new(e.Glyph:Lerp(e.Deep,.35))end
if x.Risky then
return ColorSequence.new(e.Danger:Lerp(aq(),.28),e.Danger)end
return y()end end
function b.RiskyText()
return e.Danger:Lerp(e.TextPrimary,.3)end
local x=aN(0,.75,.5,.3,1,0)
function ce(y,z,A,B)
local C=aY()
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
if az.live[G]then
return end
az.live[G]=true
if az.connection then
return end
az.connection=a5.Heartbeat:Connect(function(J)
J=ai(J,.1)
local K=os.clock()
for L in pairs(az.live)do
if not L:Step(J,K)then
az.live[L]=nil end
L:Draw()end
if next(az.live)==nil then
az.Stop()end end)end
function G:Wake(J)
if h.Unloaded or b.Current.still or not self.showing then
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
local cI,bC,cf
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
bC,m,n={},{},{}
local function o(p)
local q=bC[p]
if q and q.Parent then
return q end
local r=k[p]
local s=bB(aJ.."/s1_"..p..".wav",function()
return l(r)end)
local t=a("Sound",{Name="FishyUI_"..p,SoundId=s or i,RollOffMaxDistance=0},cI)
t:SetAttribute("Speed",s and 1 or r[4])
bC[p]=t
return t end
function ar(p,q)
if not h.SoundEnabled or h.Unloaded or h.SoundVolume==0 then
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
t.Volume=r[1]*h.SoundVolume*(1-r[2]*4*math.random())
t.PlaybackSpeed=t:GetAttribute"Speed"*(q or 1)*(1+r[2]*(math.random()*2-1))
t.TimePosition=0
t:Play()end)end
h.SoundEnabled=true
h.SoundVolume=.6
function h:SetSoundEnabled(p)
self.SoundEnabled=p==true
ay.SoundEnabled=self.SoundEnabled
bc()end
function h:SetSoundVolume(p)
self.SoundVolume=ae(tonumber(p)or.6,0,1)
ay.SoundVolume=self.SoundVolume
bc()end
function h:PlaySound(p)
ar(p)end
function cf()
h.SoundEnabled=ay.SoundEnabled~=false
h.SoundVolume=tonumber(ay.SoundVolume)or.6 end end
local aS,bU,aM,bV,cJ,cK
do
local i="iVBORw0KGgoAAAANSUhEUgAAAhwAAAAwAgMAAAAnYUuLAAAADFBMVEX////////////////1pQ5zAAAABHRSTlMAWqr/q1J2EgAABHBJREFUeNrtmLFv20YUxn9HMaJkDWYBB1DaoNKgpV3UApmtC9A/oEMSoJ08ZCjQRf+AIyZTt6p7Bi0BAmXJkG4xdDCQAt1YFOhSDQLaIiqQgYNS0Qql63BHi6I9KJabGKgfIPL4ESS/e+97794JLu3SNrKrt9LRlS9PYu/Milp3zUgMFjKP4f7Hn69N7GCg9cKMKlqP8tiWPjqnDzr9fr/f7wc5uDM3Z08/+lqHBvr723kOE4NjzxS7xe5GE9daa60nOVhrezuGprmppVjkME+/SZ9sTmrxBt6gbgalHH70mfHQ3nfwa9lASn8erGLV2ZXrW+YJH38jrdwzp4P0uiIBCtG2AjAeGEigEMG2WsU6IWJgxNuaNJNNeBys0IFmAFAJvRFAIQZoKsALzS+LLYBmeC5xyVtXAexEyQ5AaQwwrANEkKxizgIY+gAMH74cb8SjEjz72BkdA7sKoB4sXAB3BBD7aaXwDVZQxD6IGIh3AHjdntU34uHe/OKDm34KlKcm2oedFwB15UgR6FKWR13h+ugSlF4Bi5w8ixKETWFHrq+Potwri26qDxvtuRd2AFpGKQmwHYATAS1wAkigosAGa2nbIXiRFf1ofX/MVG+q28fyaAM4b+BpALRIGtUIlX2mBYsAVFrU1eorkwZULY9G9Yw6tfIQMYyMT2flvTbChiS7nIiUglitp9My7PXsrIpvwWNHSCM1eSyP0giSOqDRD+4pFOAr0C6gQcgTbvjk7rVvAFgcStEJ7KzuB+vz+LTYfQzgPIPGEJO2Ng8k9KZmyr4CbekWuwbLyHBZT9vd4iwVfW/vDHEpp/KgHpzMAwlw5ZR3tHLXw0bVVpLGcFxdn8dPs/Yt61ArD1oK9AsjgL2y8cMuwP2lLjUk/vJNEZFNnGn5WB7tWfEMdb0ZVuziOccJ6AD7iHlHsg8iAWhJ2Df1fd+mpTDlfKtb7KUti21OnDl0grfnUZnY6uHE6UqzizephTwHbwJQC2HX8HgOhQn2sGJNu9BUJlBbr4K4QB+4Yxxq5WGmOJIgcIdjHwnuK4BXfpqnSNAlbFFdFYiVhzuEsb8uD3E7FeHi0MqjFIFJ3Egetmc9JwH39W3A8SGSCnASWDhAI8q/dGoDNG3DrLduXITWWst7Zu22TZjCCylMoKZIWw/Tt0VQUxQUhcj0HwwCzsOy/UcltJko8UJEki4QlRF4hkeYxajFeLZ5rnS90dlZrNaIf+wy03rArI0WEFcBGiM4ugPAkyzG2OtfTUyJuHH3++om/sj3hZmL/ZUecLmwLDEx0PoHk6WteLO+sGX8nZzC4wCT/848t6dYYlv6yJaITfvT0/YNHbOnSVb3Ddy9dmIvgWtqyqb9qcsfTwD4LYs+NSnwGhh7j3589IuBv/rwAeSwBMZ1gN8fvnx83pvKZW5k95DH9TqLASLa/IvidPh2mhvw0Z/8dd3W65/tbiuDAUj1bv93EPI9/u9waf9r62g9uQAHtNbJBTg4FyQslzwuKI8AYt7/4aLYv/Gcw74ZhNS5AAAAAElFTkSuQmCC"
local j=aJ.."/symbols2.png"
local k={"keyboard","check","triangle-alert","circle-x","bell","info","search","grip","chevron-down","chevron-up"}
aS,bU=27,10
local l
local function m()
if l==nil then
l=bB(j,i)end
return l end
function aM(n,o,p,q,r)
local s,t
local u=table.find(k,o)
if u then
s,t=m(),ab((u-1)*aG,0)else
t=bm(o,p or"")
s=t and aY()end
if not s then
return nil end
return a("ImageLabel",{Name="Icon",BackgroundTransparency=1,Image=s,ImageRectOffset=t,ImageRectSize=ab(aG,aG),ScaleType=Enum.ScaleType.Fit,AnchorPoint=ab(.5,.5),Size=c(q,q),ZIndex=r},n)end
function bV(n,o,p)
local q=aM(n,"chevron-down",nil,15,o)
if not q then
local r,s=cF(n,o)
r.Position,r.Rotation=d(1,-16,.5,0),90
for t,u in ipairs(s)do
f(u,{BackgroundColor3=p or"TextSecondary"})end
return function(t,u)
ac(r,u and g.Now or g.Move,{Rotation=t and-90 or 90})end,r,s,"BackgroundColor3"end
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
q.ImageRectOffset=ab((table.find(k,r and"chevron-up"or"chevron-down")-1)*aG,0)end
if u or not h.Toggled then
return w()end
ac(q,g.Press,{Size=c(15,1)})
as(g.Press.Time,function()
w()
if v~=s then
return end
ac(q,g.Move,{Size=c(15,15)})end)end,q,{q},"ImageColor3"end
function cJ(n,o)
local p=aM(n,"check",nil,14,o)
if not p then
local q,r=c3(n,o)
return r end
p.Position,p.ImageTransparency=ag(.5,.5),1
f(p,{ImageColor3=aC})
return function(q,r)
if r then
p.ImageTransparency=q and 0 or 1 else
ac(p,g.Hover,{ImageTransparency=q and 0 or 1})end end end
b.BAR_CELLS=aS
function b.Bar(n,o,p,q)
local r=m()
local s=a(r and"ImageLabel"or"Frame",{Name="Bar",BackgroundTransparency=1,BorderSizePixel=0,ZIndex=o},n)
if r then
s.Image,s.ImageRectOffset=r,ab(0,aG)end
f(s,{[r and"ImageColor3"or"BackgroundColor3"]=p})
return function(t,u,v,w,x)
q(s,"Visible",u>0)
q(s,"Position",c(0,t))
q(s,"Size",c(u*w/v,4))
if r then
q(s,"ImageRectSize",ab(u*bU*2,8))end
q(s,r and"ImageTransparency"or"BackgroundTransparency",x)end end
function cK(n,o,p)
local q,r=aS*bU,aD()
local s=a("Frame",{Name="Fuse",BackgroundTransparency=1,Size=c(q,4),ZIndex=p},n)
local t,u=b.Bar(s,p,"TextMuted",r),b.Bar(s,p,function()
return o end,r)
t(0,aS,aS,q,.78)
return s,function(v)
u(0,v,aS,q,0)end end end
local bD,aO,cg,ch,aB,bE,bd,ci,cj,ck,cl,cL
do
bD={}
aO={}
aO.__index=aO
local i={Frame=true,Card=true,Container=true,Instance=true,Holder=true,Page=true,Scroller=true,Button=true,Label=true}
function cg(j)
local k=setmetatable({W=j,Built=false,Queue={},Tracks={},Scope=cT(true)},aO)
k.Meta={__index=function(l,m)
if not i[m]or k.Built then
return nil end
k:Build()
return rawget(l,m)end}
return k end
function aO:Mount(j)
if self.Built then
local k=a_
a_=self.Scope
local l,m=pcall(j)
a_=k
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
if not self.Scope.hidden and not h.Unloaded then
self:Build()end end)end
function aO:Build()
if self.Built or h.Unloaded then
return end
self.Built=true
local j,k=self.Queue,a_
self.Queue,self.Building=nil,true
a_=self.Scope
for l,m in ipairs(j)do
local n,o=xpcall(m,debug.traceback)
if not n then
warn("[FishyUI] could not build a control: "..tostring(o))end end
self.Attach()
a_,self.Building=k,false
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
if h.Unloaded then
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
function bE(n,o)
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
function bd(n,o)
return a("UIListLayout",{Padding=ap(0,o),SortOrder=Enum.SortOrder.LayoutOrder,HorizontalAlignment=Enum.HorizontalAlignment.Center},n)end
function ci(n,o,p)
o.MouseEnter:Connect(function()
local q=p()
if q and q~=""then
n:ShowTooltip(o,q)end end)
o.MouseLeave:Connect(function()
n:HideTooltip(o)end)end
function ch(n,o,p,q,r,s)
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
function cj(n,o,p)
local q=a("Frame",{Name="Row",BackgroundTransparency=1,Size=d(1,0,0,o),LayoutOrder=p})
local r=f(ao(q,{Name="Label",FontFace=av,TextSize=13,RichText=true,Size=d(1,-10,1,0),ZIndex=2}),{TextColor3="TextSecondary"})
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
function ck(n,o,p)
local function q()
return p().Strip()end
function n:AddKeyPicker(r,s)
bD.KeyPicker(o,q,n,r,s)
return n end
function n:AddColorPicker(r,s)
bD.ColorPicker(o,q,n,r,s)
return n end end
local function n(o,p,q)
local r=a("Frame",{Name="Header",BackgroundTransparency=1,Size=d(1,0,0,20),LayoutOrder=1},o)
local s=cB(q)
local t=not s and bm(q,p)
local u=13
if s or t then
local v=f(a("ImageLabel",{AnchorPoint=ab(0,.5),Position=d(0,0,.5,0),Size=c(16,16),BackgroundTransparency=1,Image=s or aY(),ScaleType=Enum.ScaleType.Fit,ZIndex=3},r),{ImageColor3="Accent"})
if t then
v.ImageRectOffset,v.ImageRectSize=t,ab(aG,aG)end
u=24 else
local v=f(a("Frame",{AnchorPoint=ab(0,.5),Position=ag(0,.5),Size=c(4,13),BorderSizePixel=0,ZIndex=3},r),{BackgroundColor3="Accent"})
al(v,2)end
local v=f(ao(r,{Text=p,TextSize=14,Position=c(u,0),Size=d(1,-u,1,0),ZIndex=3}),{TextColor3="TextPrimary"})
return r,v end
local function o(p,q,r)
local s=a("Frame",{Name=q,Size=d(1,0,0,0),AutomaticSize=Enum.AutomaticSize.Y,LayoutOrder=r},p)
bS(s,aa.CardRadius)
a("UIPadding",{PaddingTop=ap(0,aa.CardPadding),PaddingBottom=ap(0,aa.CardPadding+2),PaddingLeft=ap(0,aa.CardPadding),PaddingRight=ap(0,aa.CardPadding)},s)
bd(s,9)
return s,s end
function cl(p,q,r,s,t,u,v)
local w=bE(p,q)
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
local E,F=bV(B,3,"TextMuted")
F.Position=d(1,-7,.5,0)
local G=a("Frame",{Name="Content",BackgroundTransparency=1,Size=d(1,0,0,0),AutomaticSize=Enum.AutomaticSize.Y,LayoutOrder=3},A)
bd(G,aa.ElementGap)
w.Card,w.Frame=z,G
local H,I=G:FindFirstChildOfClass"UIListLayout",A:FindFirstChildOfClass"UIListLayout"
local J,K=0,nil
function y(L)
local M=w.Collapsed and 0 or 1
E(M==1,L)
if not K then
I.Padding=ap()
a("UIPadding",{PaddingTop=ap(0,9)},G)
K=bt(at.Move,1,1-M,function(N)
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
x=bl(w,bb(w,7,3,false,true),{Axis="X",Width=0,MaxStretch=16,StretchPerSpeed=.04,Squash=2,PressX=0,PressY=0})
t.Card=C
C.Parent=r()
q:Track(u,function(D)
y=D
return B end)end)
function t:AddTab(C)
local D=bE(p,q)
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
ac(F.Label,g.Hover,{TextColor3=F==D and e.TextPrimary or e.TextMuted})end end
A(false)end
aj(t.Tabs,D)
if not t.ActiveTab then
t.ActiveTab=D end
q:Mount(function()
local E=a("Frame",{Name="Tab_"..C,BackgroundTransparency=1,Size=d(1,0,0,0),AutomaticSize=Enum.AutomaticSize.Y,LayoutOrder=3,Visible=t.ActiveTab==D},v)
bd(E,aa.ElementGap)
D.Frame=E
D.Button=a("TextButton",{Name=C,Text="",AutoButtonColor=false,BackgroundTransparency=1,ZIndex=4},u)
D.Label=f(ao(D.Button,{Text=C,TextSize=12,TextXAlignment=an.Center,Size=ag(1,1),ZIndex=5}),{TextColor3=function()
return t.ActiveTab==D and e.TextPrimary or e.TextMuted end})
D.Button.MouseButton1Click:Connect(function()
D:Show()end)
if not q.Building then
A(true)end end)
return D end
return t end
function aB:AddDependencyBox()
local p,q=self,self:NextOrder()
local r=bE(self.W,self.Host)
r.Dependencies,r.Within={},self
local s=nil
local t
self:Mount(function()
t=a("Frame",{Name="DependencyBox",BackgroundTransparency=1,Size=d(1,0,0,0),AutomaticSize=Enum.AutomaticSize.Y,LayoutOrder=q,Visible=s~=false},p.Frame)
bd(t,aa.ElementGap)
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
aj(h.DependencyBoxes,r)
return r end
function h:UpdateDependencyBoxes()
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
w=f(ao(nil,{Name="Label",Text=t.Text,FontFace=av,TextSize=13,RichText=true,TextWrapped=true,TextTruncate=Enum.TextTruncate.None,TextYAlignment=Enum.TextYAlignment.Top,Size=d(1,0,0,0),AutomaticSize=Enum.AutomaticSize.Y,LineHeight=1.15,LayoutOrder=u}),{TextColor3="TextSecondary"})
t.Instance=w else
x=cj(self,22,u)
w=x.Label
w.Text=t.Text
t.Instance=x.Row end
if not v then
t.Instance.Visible=false end
t.Instance.Parent=self.Frame end)
if not s.DoesWrap then
ck(t,self,function()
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
h.Labels[r]=t end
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
local D=aD()
local E,F
local function G(H)
local I=y[H]
if I then
return I end
I={Name=f(ao(E,{Name="Name",FontFace=av,TextSize=13}),{TextColor3="TextSecondary"}),Value=f(ao(E,{Name="Value",TextSize=13,TextXAlignment=an.Right,TextTruncate=Enum.TextTruncate.None}),{TextColor3="TextPrimary"})}
y[H]=I
return I end
local function H(I)
if I.Rest then
I.Rest(0,0,1,0,0)end
if I.Bar then
I.Bar(0,0,1,0,0)end end
local function I()
B=false
if not E or not E.Parent or h.Unloaded then
return end
local J,K=0,s.Max or 0
if v.Text then
F=F or f(ao(E,{Name="Title",FontFace=av,TextSize=12,Size=d(1,0,0,16)}),{TextColor3="TextMuted"})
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
local R=aE(N.Shown,13,Enum.Font.GothamBold)+6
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
O.Bar=O.Bar or b.Bar(E,3,a9,D)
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
h.Labels[r]=v end
return v end
local function p(q,r)
local s=a("Frame",{Name="Divider",BackgroundTransparency=1,Size=d(1,0,0,10),LayoutOrder=r},q)
for t=0,1 do
local u=f(a("Frame",{AnchorPoint=ab(t,.5),Position=d(t,0,.5,0),Size=d(.5,-9,0,1),BackgroundTransparency=.55,BorderSizePixel=0},s),{BackgroundColor3="Rim"})
a("UIGradient",{Rotation=t==0 and 0 or 180,Transparency=aN(0,1,1,.3)},u)end
local t=f(a("Frame",{AnchorPoint=ab(.5,.5),Position=ag(.5,.5),Size=c(4,4),BackgroundTransparency=.15,BorderSizePixel=0},s),{BackgroundColor3="Accent"})
al(t,1)end
function aB:AddDivider()
local q=self:NextOrder()
self:Mount(function()
p(self.Frame,q)end)end
local q=1.6
local r={}
b.Button=r
function r.Color(s)
if b.Painted.Buttons then
return aq(1,1,1)end
return s.Risky and not s.Disabled and e.Danger or e.LensTint end
function r.Clear(s)
if s.Disabled then
return.95 end
return b.Painted.Buttons and.15 or s.Risky and.82 or.83 end
function r.Rim(s)
return s.Disabled and.9 or s.Risky and.55 or.76 end
function r.Light(s)
return s.Risky and e.Danger or e.Accent end
function r.Text(s)
return s.Risky and b.RiskyText()or e.TextPrimary end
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
am.Corner(L,9,"ButtonCorner",9)
f(a("UIGradient",{Transparency=aN(0,0,1,.2)},L),aV("Buttons",90))
H=f(am.Border(L),{Color=E.Risky and"Danger"or"Rim"})
G=f(ao(L,{Text=E.Text,TextSize=13,TextXAlignment=an.Center,Size=d(1,-12,1,0),Position=c(6,0),ZIndex=4}),{TextColor3=function()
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
ac(M,O and g.Hover or g.Leave,{ImageTransparency=O and b.Faint(.1)or 1})end end
local O,P=false,false
local function Q(R)
if R==P or(R and b.Painted.Buttons)then
return end
P=R
ac(L,g.Hover,{BackgroundColor3=R and r.Light(E)or r.Color(E),BackgroundTransparency=R and 0 or r.Clear(E)-(O and.1 or 0)})
ac(G,g.Hover,{TextColor3=R and aC()or r.Text(E)})
if M then
M.ImageColor3=R and aC()or r.Light(E)end end
local R,S
local function T(U)
if not S then
if U==0 then
return end
local V=a("UIScale",{},L)
S=bt(at.Quick,at.Give,0,function(W)
V.Scale=1-W*.035 end,.004)end
S:Set(U)
if U==1 then
S.velocity+=20 end end
local function U()
I=nil
G.Text=E.Text
ac(G,g.Hover,{TextColor3=r.Text(E)})
ac(R,g.Exit,{Size=d(0,0,0,2)})end
L.MouseEnter:Connect(function()
local V=E.Disabled and D.DisabledTooltip or E.Tooltip
if not E.Disabled then
O=true
ac(L,g.Hover,{BackgroundTransparency=r.Clear(E)-.1})
ac(H,g.Hover,{Transparency=.15,Color=r.Light(E)})
N(true)
ar"Hover"end
if V and V~=""then
v:ShowTooltip(L,V)end end)
L.MouseLeave:Connect(function()
O=false
Q(false)
ac(L,g.Leave,{BackgroundTransparency=r.Clear(E)})
ac(H,g.Leave,{Transparency=r.Rim(E),Color=E.Risky and e.Danger or e.Rim})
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
c1(L,3)
ar(E.Risky and"Close"or"Press")
if E.DoubleClick and not I then
local V={}
I=V
G.Text="Click again to confirm"
ac(G,g.Hover,{TextColor3=e.Warning})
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
h:SafeCallback(E.Func)end)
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
local r=f(a("Frame",{Name="Switch",Size=c(i,j),BorderSizePixel=0,LayoutOrder=1000,ZIndex=3}),{BackgroundColor3="Field",BackgroundTransparency=b7})
am.Corner(r,m,"SwitchCorner",m)
local s=f(a("UIStroke",{},r),{Color=bv})
local t=b9(r,k,nil,6)
am.Corner(t,n,"SwitchCorner",m)
local u,v,w
local x=b.Lit(q,cy)
local function y()
u=b8(r,4,x,"Toggles")
v=u:FindFirstChildOfClass"UIGradient"
am.Corner(u,m,"SwitchCorner",m)
u.Size=ag(1,1)
u.BackgroundTransparency=1
w=ce(u,5,cG,.1)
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
local E=bt(520,at.Give,z,function(E,F)
z,A=E,F
D()end,.002)
local F
local function G()
local H,I=q.Value,e.Knob
if not H then
I=e.Glyph:Lerp(e.Deep,.4)elseif not b.Current.paint.Knobs and e.Knob.G<=.5 then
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
ac(u,g.Hover,{BackgroundTransparency=H()})end
ac(t,g.Hover,{BackgroundColor3=M})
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
F=bt(at.Quick,at.Give,0,function(L)
if L==B then
return end
B=L
D()end,.002)end
F:Set(K)end
function I.hold(K,L,M)
local N=(K.Position.X-r.AbsolutePosition.X)/L
local O,P,Q,R=K.Position,nil,i-j,nil
I.press(1)
aR(K,function(S)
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
local t=b.Lit(r,cy)
local u=b8(s,4,t,"Toggles")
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
ac(u,g.Hover,{BackgroundTransparency=w()})
ac(u,B and g.Enter or g.Exit,{Size=x()})end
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
local v=r.Checkbox==true or h.ForceCheckbox
local w,x=self:NextOrder(),r.Visible~=false
u.Visible=x
local y,z
local function A()
if u.Risky then
return b.RiskyText()end
return u.Value and e.TextPrimary or e.TextSecondary end
local function B()
y.Label.TextTransparency=u.Disabled and.5 or 0
z.dim()end
self:Mount(function()
y=cj(self,30,w)
y.Label.Text=u.Text
f(y.Label,{TextColor3=A})
z=if v then p(y,u)else o(y,u)
local C=f(a("TextButton",{Name="Hitbox",Text="",AutoButtonColor=false,AnchorPoint=ab(.5,.5),Position=ag(.5,.5),Size=d(1,8,1,6),BackgroundTransparency=1,BorderSizePixel=0,ZIndex=1},y.Row),{BackgroundColor3="LensTint"})
al(C,11)
C.MouseEnter:Connect(function()
if not u.Disabled then
ac(C,g.Hover,{BackgroundTransparency=.94})
if z.hover then
z.hover(true)end
ar"Hover"end
local D=u.Disabled and r.DisabledTooltip or u.Tooltip
if D and D~=""then
s:ShowTooltip(C,D)end end)
C.MouseLeave:Connect(function()
ac(C,g.Leave,{BackgroundTransparency=1})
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
ac(y.Label,g.Hover,{TextColor3=A()})else
y.Label.TextColor3=A()end end
h:SafeCallback(u.Callback,u.Value)
h:SafeCallback(u.Changed,u.Value)
h:UpdateDependencyBoxes()
if u._synced then
h:UpdateKeybindFrame()end end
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
ck(u,self,function()
return y end)
if q then
h.Toggles[q]=u end
return u end
function aB:AddCheckbox(q,r)
return self:AddToggle(q,b4(r or{},{Checkbox=true}))end end
local bW
do
local function i()
return am.Get("SliderHeight",20)end
local function j()
return af(i()/2)end
function bW(k)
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
local A=f(ao(u,{Name="Label",Text=n.Text,FontFace=av,TextSize=13,Size=t and d(0,x,1,0)or d(1,-90,0,18),ZIndex=2}),{TextColor3="TextSecondary"})
local B=f(ao(u,{Name="Value",TextSize=12,FontFace=bf,TextTruncate=Enum.TextTruncate.None,TextXAlignment=an.Right,AnchorPoint=ab(1,t and.5 or 0),Position=t and d(1,0,.5,0)or d(1,0,0,0),ZIndex=2}),{TextColor3="TextPrimary"})
local C=f(a("Frame",{Name="Tube",AnchorPoint=ab(0,t and.5 or 1),Position=t and d(0,x,.5,0)or d(0,0,1,0),Size=d(1,-x-y,0,v),BorderSizePixel=0,ZIndex=2},u),{BackgroundColor3="Field",BackgroundTransparency=b7})
am.Bind(a("UICorner",{},C),bW)
f(a("UIStroke",{Transparency=.78},C),{Color=bv})
local D=b.Lit(n,cW)
local E=b8(C,3,D,"Sliders")
am.Bind(a("UICorner",{},E),bW)
local F=ce(E,4,cH,.1)
local G=b9(C,v-4,nil,6)
am.Bind(a("UICorner",{},G),k)
local H,I
local J=aD()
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
J(B,"Size",c(N,18))
if H then
H.Text=P
J(H,"Size",c(N+12,20))end end
local function P(Q)
if not H then
if not Q then
return end
H=f(ao(C,{Name="Bubble",Text=M,TextSize=11,TextTruncate=Enum.TextTruncate.None,TextXAlignment=an.Center,AnchorPoint=ab(.5,1),Size=c(N+12,20),BackgroundTransparency=0,BorderSizePixel=0,ZIndex=8}),{BackgroundColor3="Accent",TextColor3=aC})
al(H,6)
I=a("UIScale",{Scale=0},H)end
ac(I,Q and g.Enter or g.Exit,{Scale=Q and 1 or 0})end
local Q=a("TextButton",{Name="Hitbox",Text="",AutoButtonColor=false,BackgroundTransparency=1,Position=c(0,-4),Size=d(1,0,1,8),ZIndex=10},C)
local R=aD()
local S,T=false,false
local U,V
local W,X=0,0
local Y=0
local Z,_=0,0
local aA,aP=0,0
local aZ,a4=0,0
local be=0
local function bn()
local bX=w+4
local cm=af(bX*(1-W)+.5)
J(E,"Size",d(W,cm,1,0))
F:Fit(W*be+cm,v)
local cn=ai(4,ah(X)/160)
local co=(W>.5 and 1 or-1)*aZ-math.sign(X)*cn/2
J(G,"Position",d(W,cm-bX/2+co,.5,0))
J(G,"Size",c(w+aA*3+cn-aZ*2,v-4+aA*2-cn*.3+aZ))
if H then
J(H,"Position",d(W,cm-bX/2,0,-5))end
for cM,cN in ipairs(K)do
local cO=cN.Pct<=W+.001
cN.Lit=cO
R(cN.Frame,"BackgroundColor3",cO and e.Knob or e.Rim)
R(cN.Frame,"BackgroundTransparency",cO and 1 or.6)end end
s:Track(C,function(bX)
be=bX
return bn end)
local bX
if t then
s:Track(u,function(cm)
bX=function()
local cn=af(ae(cm-y-56,0,x))
J(A,"Size",d(0,ad(0,cn-8),1,0))
J(C,"Position",d(0,cn,.5,0))
C.Size=d(1,-cn-y,0,v)end
return bX end,true)end
local function cm()
z()
if bX then
bX()end end
local cn=v
local co=aw.Room*aQ()
am.Bind(u,function()
v,w=i(),j()
u.Size=d(1,0,0,t and ad(26,v)or 26+v)
if co~=aw.Room*aQ()then
co=aw.Room*aQ()
cm()
local cM=M
if cM then
M=nil
O(cM)end end
if v==cn then
return end
cn=v
C.Size=d(1,C.Size.X.Offset,0,v)
L()
bn()end)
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
local cR,c7=cM(n.Value),0
if U then
cR=cN(ae(U,0,1))
Y+=((cR-W+Z)*cQ/cP-Y)*(1-math.exp(-cP/.04))
Z,_=ak.Solve(Z,_,0,1400,1,cP)
W,X=cR+Z,Y+_*cQ
c7=ai(1,ad(-U,U-1,0)*cQ/40)else
local c8
W,c8=ak.Solve(W,X/cQ,cR,at.Move,at.Give,cP)
X=c8*cQ
if W<0 or W>1 then
W,a4,X=ae(W,0,1),a4+ai(8,ah(X)/40),0 end end
local c8=T and 1 or S and.4 or 0
aA,aP=ak.Solve(aA,aP,c8,T and at.Quick or at.Move,at.Give,cP)
aZ,a4=ak.Solve(aZ,a4,c7,at.Quick,at.Give,cP)
if ah(W-cR)*cQ>.15 or ah(X)>3 or ah(_)*cQ>3 or ah(aA-c8)+ah(aZ-c7)>.02 or ah(aP)+ah(a4)>.4 then
return true end
W,X,Z,_,aA,aP,aZ,a4=cR,0,0,0,c8,0,c7,0
return false end
function cO:Render()
F.drive=T and 3+ai(15,ah(X)/40)or nil
bn()end
local cP=0
local function cQ(cR)
local c7,c8=C.AbsolutePosition.X,C.AbsoluteSize.X
if c8<=0 then
return end
local c9=(w+4)/2*r.Scale.Scale
local da=U
U=(cR-cP-c7-c9)/ad(1,c8-c9*2)
if da and(U>=1 and da<1 or U<=0 and da>0)then
a4+=ai(8,ah(X)/40)
ar"End"end
n:SetValue(n.Min+(n.Max-n.Min)*ae(U,0,1))
ak.Wake(cO)end
local function cR(c7,c8)
local c9=af((n.Max-n.Min)*10^n.Rounding+.5)
V=c9>=1 and be/c9>=10 and c9 or nil
local da=W
U,Y=W,0
cP=c7-C.AbsolutePosition.X-((w+4)/2+W*(be-w-4))*r.Scale.Scale
if not c8 then
cP=0
cQ(c7)end
Z,_=da-cN(ae(U,0,1)),c8 and 0 or X/ad(1,be-w-4)end
local function c7(c8)
T=c8
ar(c8 and"Press"or"ToggleOff")
F:Hold(c8)
P(c8)
ak.Wake(cO)end
Q.MouseEnter:Connect(function()
S=true
if not n.Disabled then
F:Hover(true)end
ar"Hover"
ak.Wake(cO)
local c8=n.Disabled and o.DisabledTooltip or n.Tooltip
if c8 and c8~=""then
r:ShowTooltip(Q,c8)end end)
Q.MouseLeave:Connect(function()
S=false
F:Hover(false)
ak.Wake(cO)
r:HideTooltip(Q)end)
Q.InputBegan:Connect(function(c8)
if not aK(c8)or n.Disabled or T then
return end
local c9=c8.UserInputType==Enum.UserInputType.Touch
local da,db=c8.Position,nil
local dc=C.AbsolutePosition.X+((w+4)/2+W*(be-w-4))*r.Scale.Scale
local dd=ah(da.X-dc)<=(w/2+(c9 and 14 or 3))*r.Scale.Scale
local function de(df)
db=c9 and Q:FindFirstAncestorWhichIsA"ScrollingFrame"
if db then
db.ScrollingEnabled=false end
c7(true)
cR(df,dd)end
if dd or not c9 then
de(da.X)end
local df=false
aR(c8,function(dg)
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
cQ(dg.X)end end,function(dg,dh)
if not T then
if df or dh or n.Disabled then
return end
de(da.X)end
if db then
db.ScrollingEnabled=true end
U=nil
X=ae(dg.X/r.Scale.Scale*.3,-160,160)
c7(false)end)end)
local c8
local c9=a("TextButton",{Name="Type",Text="",AutoButtonColor=false,BackgroundTransparency=1,AnchorPoint=ab(1,.5),Position=d(1,4,.5,0),Size=d(1,12,1,6),ZIndex=11},B)
c9.MouseButton1Click:Connect(function()
if n.Disabled or c8 then
return end
c8=a("TextBox",{Name="Number",BackgroundTransparency=1,TextXAlignment=an.Right,TextSize=12*aQ(),FontFace=aw.Bold,TextColor3=a9(),Text=string.format("%."..n.Rounding.."f",n.Value),ClearTextOnFocus=false,AnchorPoint=B.AnchorPoint,Position=B.Position,Size=c(ad(64,N),18),ZIndex=12},u)
a("Frame",{BackgroundColor3=a9(),BorderSizePixel=0,AnchorPoint=ab(1,1),Position=ag(1,1),Size=c(ad(28,N),1),ZIndex=12},c8)
B.Visible=false
c8.FocusLost:Connect(function()
local da=tonumber((c8.Text:gsub("[^%d%.%-]","")))
c8:Destroy()
c8,B.Visible=nil,true
if da then
n:SetValue(da)end end)
c8:CaptureFocus()
c8.CursorPosition,c8.SelectionStart=#c8.Text+1,1 end)
local da={Holder=u,Label=A,Refit=cm}
function da.range()
cm()
L()
bn()end
function da.show(db)
O(q(n.Value))
if U then
return end
if db then
if W~=cM(n.Value)then
ak.Wake(cO)end else
W,X=cM(n.Value),0
bn()end end
function da.changed(db)
if db then
F:Wake(1.2)end
if T then
ar("Tick",.9+.25*cM(n.Value))end end
function da.disable(db)
A.TextTransparency=db and.5 or 0
B.TextTransparency=db and.5 or 0
E:FindFirstChildOfClass"UIGradient".Color=D()
E.BackgroundTransparency=db and.6 or 0
F:Show(not db,true)
G.BackgroundTransparency=db and.3 or 0 end
return da end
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
h:SafeCallback(p.Callback,v)
h:SafeCallback(p.Changed,v)
h:UpdateDependencyBoxes()end end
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
h.Options[m]=p end
return p end end
do
local i=h.IsMobile and 37 or 32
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
h:SafeCallback(p.Callback,p.Value)
h:SafeCallback(p.Changed,p.Value)
h:UpdateDependencyBoxes()end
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
local T=a("Frame",{Name="DropdownDrawer",Size=c(P,0),ClipsDescendants=true,ZIndex=1},nil)
bj(T,12,40)
o:PlacePopup(T,y,6,S)
local U
if M then
local V=aM(T,"search",nil,15,3)
if V then
V.Position=c(21,22)
f(V,{ImageColor3="TextMuted"})end
f(a("Frame",{Position=c(10,N+1),Size=d(1,-20,0,1),BackgroundTransparency=.82,BorderSizePixel=0,ZIndex=3},T),{BackgroundColor3="Rim"})
U=f(a("TextBox",{BackgroundTransparency=1,Position=c(36,4),Size=d(1,-46,0,N-2),Text="",PlaceholderText="Search",FontFace=av,TextSize=13,TextXAlignment=an.Left,ClearTextOnFocus=false,ZIndex=3},T),{TextColor3="TextPrimary",PlaceholderColor3="TextMuted",FontFace=a1.Medium.FontFace})
aU(U)end
local V=a("ScrollingFrame",{BackgroundTransparency=1,BorderSizePixel=0,Position=c(0,6+N),Size=d(1,0,1,-(12+N+Q)),CanvasSize=d(),ScrollBarThickness=2,ScrollingDirection=Enum.ScrollingDirection.Y,ZIndex=2},T)
f(V,{ScrollBarImageColor3="Accent"})
local W=a("Frame",{BackgroundTransparency=1,Position=c(6,0),Size=d(1,-12,0,i),Visible=false,ZIndex=2},V)
local X=f(a("Frame",{AnchorPoint=ab(.5,.5),Position=ag(.5,.5),Size=ag(1,1),BackgroundTransparency=.92,BorderSizePixel=0,ZIndex=2},W),{BackgroundColor3="LensTint"})
al(X,8)
local Y=bl(W,X,bK.ListLens)
local Z=cu{{X,"BackgroundTransparency"}}
Z(0)
local _
local aA=S-(12+N+Q)
local aP,aZ,a4,be={},{},{},{}
H=function()
for bn,bX in pairs(be)do
bX()end end
local function bn(bX)
local cm=aZ[bX]
local cn=(bX-1)*i
local co=a("TextButton",{Name=cm.Label,Text="",AutoButtonColor=false,BackgroundTransparency=1,Position=c(6,cn),Size=d(1,-12,0,i),ZIndex=3},V)
aj(aP,co)
local cM=p.DisabledValues[cm.Key]
local cN=ao(co,{Text=cm.Label,FontFace=av,TextSize=13,Position=c(10,0),Size=d(0,P-52,1,0),TextColor3=u(cm.Key)and e.TextPrimary or e.TextSecondary,TextTransparency=cM and.55 or 0,ZIndex=4})
local cO,cP
local function cQ()
cO=bb(co,8,2)
cO.Size,cO.BackgroundTransparency=d(1,0,1,-2),1
cP=bx(co,4,20,20,6)
cP.Position=d(0,P-30,.5,0)
local cR=aM(cP,"check",nil,14,5)
if cR then
cR.Position,cR.ImageColor3=ag(.5,.5),aC()end end
local cR
local function c7(c8)
local c9=u(cm.Key)
if c9==cR then
return end
cR=c9
local da=c9 and e.TextPrimary or e.TextSecondary
if c9 and not cO then
cQ()end
if cO then
cP.Visible=c9
local db=c9 and ca()or 1
if c8 then
cO.BackgroundTransparency=db else
ac(cO,g.Hover,{BackgroundTransparency=db})end end
if c8 then
cN.TextColor3=da else
ac(cN,g.Hover,{TextColor3=da})end end
c7(true)
be[bX]=c7
co.MouseEnter:Connect(function()
Y:SetTarget(cn)
if not W.Visible then
Y:Snap()end
W.Visible=true
if not _ then
Z(1,g.Hover)end
_=bX
if not u(cm.Key)then
ac(cN,g.Hover,{TextColor3=e.TextPrimary})end end)
co.MouseLeave:Connect(function()
task.defer(function()
if _~=bX or not co.Parent then
return end
_=nil
Z(0,g.Leave)end)
if not u(cm.Key)then
ac(cN,g.Leave,{TextColor3=e.TextSecondary})end end)
co.MouseButton1Click:Connect(function()
if cM then
return end
if p.Multi then
p.Value[cm.Key]=(not p.Value[cm.Key])or nil
I()else
if p.Value==cm.Key and p.AllowNull then
p.Value=nil else
p.Value=cm.Key end
I()
o:ClosePopup()end end)end
local function bX()
local cm=ad(0,#aZ*i-aA)
local cn=ae(V.CanvasPosition.Y/o.Scale.Scale,0,cm)
local co=ad(1,af(cn/i)-1)
local cM=ai(#aZ,math.ceil((cn+aA)/i)+2)
for cN=co,cM do
if not a4[cN]then
a4[cN]=true
bn(cN)end end end
local cm
local function cn(co)
for cM,cN in ipairs(aP)do
cN:Destroy()end
table.clear(aP)
table.clear(aZ)
table.clear(a4)
table.clear(be)
local cM=co and co~=""and co:lower()or nil
for cN,cO in ipairs(L)do
if not cM or cO.Label:lower():find(cM,1,true)then
aj(aZ,cO)end end
V.CanvasSize=c(0,#aZ*i)
bX()
if#aZ==0 and not cm then
cm=f(ao(V,{FontFace=av,TextSize=13,TextXAlignment=an.Center,Size=d(1,0,0,i),ZIndex=4}),{TextColor3="TextMuted"})end
if cm then
cm.Visible,cm.Text=#aZ==0,cM and"Nothing found"or"Nothing here yet"end end
V:GetPropertyChangedSignal"CanvasPosition":Connect(bX)
cn(nil)
if U then
U:GetPropertyChangedSignal"Text":Connect(function()
W.Visible,_=false,nil
Z(0)
cn(U.Text)end)end
if Q>0 then
local function co(cM,cN,cO)
local cP=f(a("TextButton",{Name=cM,Text=cM,AutoButtonColor=false,BackgroundTransparency=.88,BorderSizePixel=0,TextSize=12,AnchorPoint=ab(cN,1),Position=d(cN,6-12*cN,1,-6),Size=d(.5,-9,0,Q-8),ZIndex=4},T),{TextColor3="TextPrimary",BackgroundColor3="LensTint",FontFace=a1.Bold.FontFace})
al(cP,8)
f(a("UIStroke",{ApplyStrokeMode=Enum.ApplyStrokeMode.Border,Transparency=.6},cP),{Color="Rim"})
cP.MouseEnter:Connect(function()
ac(cP,g.Hover,{BackgroundTransparency=.78})end)
cP.MouseLeave:Connect(function()
ac(cP,g.Leave,{BackgroundTransparency=.88})end)
aU(cP)
cP.MouseButton1Click:Connect(cO)end
local function cM(cN)
local cO=false
for cP,cQ in ipairs(aZ)do
if u(cQ.Key)~=cN and not p.DisabledValues[cQ.Key]then
p.Value[cQ.Key],cO=cN or nil,true end end
if cO then
I()end end
co("Pick all",0,function()
cM(true)end)
co("Clear",1,function()
cM(false)end)end
ac(z,g.Hover,{Transparency=.35})
B(true)
local co=g.Pour(o,T,y,P,S)
o:OpenPopup(co.Shell,function()
J,H=false,nil
ac(z,g.Leave,{Transparency=p.Disabled and.9 or.78})
B(false)
co.Close()end)end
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
h:GiveSignal(aT.PlayerAdded:Connect(G))
h:GiveSignal(aT.PlayerRemoving:Connect(G))end
local N=self
self:Mount(function()
w=a("Frame",{Name="Dropdown",BackgroundTransparency=1,Size=d(1,0,0,s and 54 or 32),LayoutOrder=q,Visible=r})
if s then
x=f(ao(w,{Text=p.Text,FontFace=av,TextSize=13,Size=d(1,0,0,18)}),{TextColor3="TextSecondary"})end
y=a("TextButton",{Name="Field",Text="",AutoButtonColor=false,AnchorPoint=ab(0,1),Position=d(0,0,1,0),Size=d(1,0,0,32),ZIndex=2},w)
z=ba(y,9)
A=ao(y,{FontFace=av,TextSize=13,Position=c(12,0),Size=d(1,-40,1,0),ZIndex=3})
local O
B,O=bV(y,3)
y.MouseButton1Click:Connect(function()
if J then
o:ClosePopup()else
K()end end)
y.MouseEnter:Connect(function()
if not J and not p.Disabled then
ac(z,g.Hover,{Transparency=.6})end
local P=p.Disabled and n.DisabledTooltip or p.Tooltip
if P and P~=""then
o:ShowTooltip(y,P)end end)
y.MouseLeave:Connect(function()
if not J and not p.Disabled then
ac(z,g.Leave,{Transparency=.78})end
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
local Q=ch(N,w,x,y,32,P)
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
return A.Text==(n.Placeholder or"Select...")and e.TextMuted or e.TextPrimary end})
local Q=cE(y,z,p,A)
function D()
Q()
if O:IsA"ImageLabel"then
O.ImageTransparency=p.Disabled and.5 or 0 end end
if p.Disabled then
D()end
w.Parent,p.Holder=N.Frame,w end)
if m then
h.Options[m]=p end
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
h:SafeCallback(l.Callback,A)
h:SafeCallback(l.Changed,A)
h:UpdateDependencyBoxes()end
self:Mount(function()
q=a("Frame",{Name="Input",BackgroundTransparency=1,Size=d(1,0,0,o and 56 or 34),LayoutOrder=m,Visible=n})
if o then
r=f(ao(q,{Text=l.Text,FontFace=av,TextSize=13,Size=d(1,-50,0,18)}),{TextColor3="TextSecondary"})end
if l.MaxLength then
s=f(ao(q,{TextSize=11,FontFace=av,TextXAlignment=an.Right,AnchorPoint=ab(1,0),Position=d(1,0,0,0),Size=c(50,18)}),{TextColor3="TextMuted"})end
t=a("Frame",{Name="Field",AnchorPoint=ab(0,1),Position=d(0,0,1,0),Size=d(1,0,0,34),ClipsDescendants=true,ZIndex=2},q)
local A=ba(t,9)
u=f(a("TextBox",{BackgroundTransparency=1,Position=c(12,0),Size=d(1,-24,1,0),Text=p,PlaceholderText=j.Placeholder or"",TextSize=13,FontFace=av,TextXAlignment=an.Left,TextTruncate=Enum.TextTruncate.AtEnd,ClearTextOnFocus=j.ClearTextOnFocus==true,ZIndex=3},t),{TextColor3="TextPrimary",PlaceholderColor3="TextMuted",FontFace=a1.Medium.FontFace})
aU(u)
local B=cE(t,A,l,u)
function x()
u.TextEditable=not l.Disabled
B()end
local C
local function D()
C=C or bt(at.Quick,.35,0,function(E)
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
ac(A,g.Hover,{Transparency=.1,Color=e.Accent})end)
u.FocusLost:Connect(function(E)
ac(A,g.Leave,{Transparency=.78,Color=bv()})
if l.Finished and E and u.Text~=l.Value then
z(u.Text)end end)
ci(k,t,function()
if l.Disabled and j.DisabledTooltip then
return j.DisabledTooltip end
return l.Tooltip end)
y()
if l.Disabled then
x()end
if o and not l.MaxLength then
v=ch(self,q,r,t,32,function()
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
h.Options[i]=l end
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
ac(D,g.Hover,{[E]=F})end
G[E],C[D]=F,G end
n[t]=B
return B end
local function s()
p=false
local t=rawget(h,"KeybindFrame")
if not t then
o=true end
if h.Unloaded or not t or not t:FindFirstChild"Rows"then
return end
if not t.Visible then
o=true
return end
o=false
local u=t.Rows
local v,w,x,y,z={},0,0,27,0
for A,B in ipairs(i)do
if not B.NoUI and B.Value~="None"then
v[B]=bM(B.Value)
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
E(D.Row,"Position",c(0,(w-1)*m.Row))
E(D.Cap,"Size",c(y,24))
F(D.Cap,"BackgroundColor3",C and e.Accent or e.LensTint)
F(D.Cap,"BackgroundTransparency",C and 0 or.88)
E(D.Rim,"Color",e.Rim)
F(D.Rim,"Transparency",C and.4 or.7)
E(D.Key,"Text",v[B])
F(D.Key,"TextColor3",C and aC()or e.TextSecondary)
E(D.Label,"Position",c(y+10,0))
E(D.Label,"Size",d(1,-y-62,1,0))
E(D.Label,"Text",B.Text)
F(D.Label,"TextColor3",C and e.TextPrimary or e.TextSecondary)
E(D.Mode,"Text",if C then"On"elseif B.Mode=="Toggle"then"Off"else B.Mode)
F(D.Mode,"TextColor3",C and a9()or e.TextMuted)end end
for A,B in pairs(n)do
if not v[A]then
B.Row:Destroy()
n[A]=nil end end
q.Paint(q.Count,"Text",x>0 and x.." on"or"")
q.Resize(ae(math.ceil(m.Pad*2+y+z+64),m.Width,m.MaxWidth),m.Head+w*m.Row+(w>0 and m.Foot or 0))end
function h:UpdateKeybindFrame()
if p then
return end
p=true
task.defer(s)end
function cM(t)
local u=aD()
local v=a("Frame",{Name="Keybinds",BackgroundTransparency=1,Position=d(0,0,.4,0),Size=c(m.Width,m.Head),Visible=false,ZIndex=150},t)
local w=a("TextButton",{Name="Body",Text="",AutoButtonColor=false,BackgroundColor3=aq(1,1,1),BorderSizePixel=0},v)
al(w,m.Radius)
f(a("UIGradient",{Rotation=90},w),{Color=bR})
f(a("UIStroke",{ApplyStrokeMode=Enum.ApplyStrokeMode.Border},w),{Color="Rim",Transparency=bu})
bP(w,m.Radius,.8,2)
local x=bi(w,21,"ShadowTransparency",0)
x.Parent=v
local y={bw(v,2),bw(v,2)}
local z=aM(v,"keyboard",nil,17,3)
if z then
z.Position=c(25,22)
f(z,{ImageColor3="TextMuted"})end
f(ao(v,{Text="Keybinds",TextSize=14,Position=c(z and 42 or m.Pad,12),Size=d(1,-110,0,20),ZIndex=3}),{TextColor3="TextPrimary"})
local A=f(ao(v,{FontFace=av,TextSize=12,Text="",TextXAlignment=an.Right,AnchorPoint=ab(1,0),Position=d(1,-m.Pad,0,12),Size=c(60,20),ZIndex=3}),{TextColor3="TextMuted"})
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
D.toY=G==a2 and 0 or B.Y-C.Y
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
local L=I==a2 and H+J or 0
local M=I==aX and B.X-G-C.X+J or 0
local N=I==bk and B.Y-H-C.Y+J or 0
u(w,"Position",c(-K,-L))
u(w,"Size",d(1,K+M,1,L+N))
u(x,"Position",d(.5,(M-K)/2,.5,(N-L)/2))
u(x,"Size",d(1,K+M+42,1,L+N+42))
local O=af(self.join+.5)
if I then
for P,Q in ipairs(y)do
Q.Place(u,I,P==2,O,I==aL and-G or 0,I==a2 and-H or 0,I==aX and B.X-G or C.X,I==bk and B.Y-H or C.Y,C.Y)end else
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
D.toX-=H-J.X elseif D.side==bk then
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
u=aD()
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
aR(I,function(N)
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
D.vx,D.vy=O~=aL and O~=aX and N.X or 0,O~=a2 and O~=bk and N.Y or 0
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
bD.KeyPicker=function(t,u,v,w,x)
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
local K=G and"..."or bM(B.Value)
local L=not G and B.Value~="None"and B.Mode~="Toggle"and" "..tostring(B.Mode):lower()or""
I(C,"Text",(K:gsub("[<>&]",{["<"]="&lt;",[">"]="&gt;",["&"]="&amp;"}))..(L~=""and'<font transparency="0.4">'..L.."</font>"or""))
I(C,"Size",c(ad(32,aE(K..L,11,Enum.Font.GothamBold)+16),24))
D.Color,D.Transparency=G and e.Accent or e.Rim,G and.05 or.55
if E then
F()end end
local function K()
if not C or not z:Seen()then
return end
ac(C,g.Press,{BackgroundTransparency=.5})
as(.1,function()
ac(C,g.Enter,{BackgroundTransparency=.84})end)end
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
bj(T,12,30)
local function U(V,W,X,Y)
return f(ao(T,{FontFace=av,TextSize=W,TextXAlignment=Y or an.Center,Position=c(14,V),Size=d(1,-28,0,16),ZIndex=3}),{TextColor3=X})end
local function V(W,X,Y,Z,_)
local aA=f(a(X,{Name=W,BorderSizePixel=0,Position=c(12,Y),Size=d(1,-24,0,Z),ZIndex=2},T),{BackgroundColor3="Field",BackgroundTransparency=b7})
al(aA,_)
return aA end
U(13,13,"TextPrimary",an.Left).Text=B.Text
local W=V("Well","TextButton",40,56,10)
W.Text,W.AutoButtonColor="",false
local X=a("UIStroke",{ApplyStrokeMode=Enum.ApplyStrokeMode.Border},W)
local Y=b.Grain(W,3,198,45,328,b.ENDS,{ImageColor3="Accent"})
if Y then
Y.AnchorPoint,Y.Position=ab(.5,.5),ag(.5,.5)end
local Z=f(ao(W,{Name="Key",TextSize=16,TextXAlignment=an.Center,AnchorPoint=ab(.5,.5),Position=ag(.5,.5),BorderSizePixel=0,ZIndex=4}),{BackgroundColor3="Accent"})
al(Z,9)
W.MouseButton1Click:Connect(function()
L(not G)end)
local _=U(102,11,"TextMuted")
local aA,aP=nil,{}
if Q then
local aZ=V("Modes","Frame",130,32,9)
aA=f(a("Frame",{Name="Lens",BorderSizePixel=0,BackgroundTransparency=.72,Size=d(1/#P,-6,1,-6),ZIndex=3},aZ),{BackgroundColor3="Accent"})
al(aA,7)
for a4,be in ipairs(P)do
local bn=f(a("TextButton",{Text=tostring(be),AutoButtonColor=false,BackgroundTransparency=1,TextSize=12,TextTruncate=Enum.TextTruncate.AtEnd,Position=ag((a4-1)/#P,0),Size=ag(1/#P,1),ZIndex=4},aZ),a1.Bold)
aU(bn)
aP[be]=bn
bn.MouseButton1Click:Connect(function()
B.Mode,B.Toggled=be,false
J()
h:UpdateKeybindFrame()end)end end
local aZ=U(Q and 172 or 130,11,"TextMuted")
E=T
function F()
local a4=G and"Press a key"or bM(B.Value)
I(Z,"Text",a4)
Z.TextColor3=G and e.TextPrimary or aC()
Z.BackgroundTransparency=G and 1 or 0
I(Z,"Size",c(ae(aE(a4,16,Enum.Font.GothamBold)+22,38,R-40),36))
X.Color,X.Transparency=G and e.Accent or bv(),G and.1 or.78
if Y then
Y.ImageTransparency=G and b.Faint(.1)or.75 end
_.Text=if not G then(h.IsMobile and"Tap"or"Click").." the key to change it"elseif h.IsMobile then"Needs a keyboard"else"Esc cancels, Backspace clears it"
local be=table.find(P,B.Mode)
if aA then
local bn=d(((be or 1)-1)/#P,3,0,3)
if aA.Visible and aA.Parent.AbsoluteSize.Y>0 and be then
ac(aA,g.Move,{Position=bn})else
aA.Position=bn end
aA.Visible=be~=nil end
for bn,bX in pairs(aP)do
bX.TextColor3=bn==B.Mode and e.TextPrimary or e.TextMuted end
aZ.Text=M[B.Mode]or aA and""or tostring(B.Mode)end
L(O)
y:PlacePopup(T,C,8,S,true)
local a4=g.Pour(y,T,C,R,S)
y:OpenPopup(a4.Shell,function()
E=nil
L(false)
a4.Close()end)end
local function O(P)
C=f(a("TextButton",{Name="Keycap",Text="",RichText=true,AutoButtonColor=false,BackgroundTransparency=.84,BorderSizePixel=0,TextSize=11,Visible=not(h.IsMobile and v and v.Type=="Toggle"),LayoutOrder=500,ZIndex=4},P),{BackgroundColor3="LensTint",TextColor3="TextPrimary",FontFace=a1.Bold.FontFace})
aU(C)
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
h:SafeCallback(B.Callback,Q)
h:SafeCallback(B.Clicked,Q)
h:UpdateKeybindFrame()end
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
h:SafeCallback(B.ChangedCallback,B.Value)
h:SafeCallback(B.Changed,B.Value)
if h._changed then
h._changed()end
h:UpdateKeybindFrame()end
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
if aF:GetFocusedTextBox()then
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
h:GiveSignal(aF.InputBegan:Connect(function(Q)
local R=l(Q)
if not R then
return end
for S,T in ipairs(table.clone(i))do
if T.Value==R or T._listening()then
task.spawn(T._began,R,Q)end end end))
h:GiveSignal(aF.InputEnded:Connect(function(Q)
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
h:UpdateKeybindFrame()
if w then
h.Options[w]=B end
return B end end
local cm
do
local i=232
local j=i-24
local k=143
local l=16
function cm()
local m={}
for n=0,6 do
aj(m,ColorSequenceKeypoint.new(n/6,Color3.fromHSV(n/6,1,1)))end
return ColorSequence.new(m)end
local function m(n)
local o=b9(n,14,4,6)
o.Size,o.Position=c(8,14),ag(0,.5)
return o end
local function n(o,p,q,r,s)
local t=a("UIScale",{Scale=1},p)
bO(o,function(u,v)
ac(t,g.Enter,{Scale=1.2})
return q()end,r,function()
ac(t,g.Leave,{Scale=1})end,s)end
bD.ColorPicker=function(o,p,q,r,s)
s=s or{}
local t=o.W
local u=o:Control{Type="ColorPicker",Value=s.Default or aq(1,1,1),Transparency=s.Transparency,Title=s.Title or(q and q.Text)or tostring(r),Callback=s.Callback,Changed=nil}
local v,w,x=u.Value:ToHSV()
local y,z,A
o:Mount(function()
y=a("TextButton",{Name="ColorOrb",Text="",AutoButtonColor=false,BackgroundTransparency=1,Size=c(22,22),LayoutOrder=600,ZIndex=4},p())
z=a("Frame",{AnchorPoint=ab(.5,.5),Position=ag(.5,.5),Size=c(18,18),BackgroundColor3=u.Value,BorderSizePixel=0,ZIndex=4},y)
al(z,6)
f(a("UIStroke",{Thickness=1.5,Transparency=.35},z),{Color="Rim"})
a("UIGradient",{Rotation=90,Color=ColorSequence.new(aq(1,1,1),Color3.fromRGB(214,214,222))},z)
local B=a("UIScale",{Scale=1},z)
y.MouseEnter:Connect(function()
ac(B,g.Enter,{Scale=1.12})end)
y.MouseLeave:Connect(function()
ac(B,g.Leave,{Scale=1})end)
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
h:SafeCallback(u.Callback,u.Value)
h:SafeCallback(u.Changed,u.Value)
if h._changed then
h._changed()end end
function A()
o.Host:Build()
local E=u.Transparency~=nil
local F=12+18+8+k+12+l+(E and l+8 or 0)+12+30+12
local G=a("Frame",{Name="ColorPanel",Size=c(i,0),ClipsDescendants=true},nil)
bj(G,12,30)
t:PlacePopup(G,y,8,F)
f(ao(G,{Text=u.Title,TextSize=12,Position=c(12,12),Size=d(1,-42,0,18),ZIndex=2}),{TextColor3="TextPrimary"})
c2(G,t)
local H=38
local I=a("Frame",{Position=c(12,H),Size=c(j,k),BorderSizePixel=0,ZIndex=2},G)
al(I,8)
local J=a("Frame",{Size=ag(1,1),BackgroundColor3=aq(1,1,1),BorderSizePixel=0,ZIndex=3},I)
al(J,8)
a("UIGradient",{Transparency=NumberSequence.new(0,1)},J)
local K=a("Frame",{Size=ag(1,1),BackgroundColor3=aq(0,0,0),BorderSizePixel=0,ZIndex=4},I)
al(K,8)
a("UIGradient",{Rotation=90,Transparency=NumberSequence.new(1,0)},K)
b.Cells(I,16,11,5,8)
local L=a("Frame",{AnchorPoint=ab(.5,.5),Size=c(20,20),BorderSizePixel=0,ZIndex=6},I)
al(L,7)
a("UIStroke",{Color=aq(1,1,1),Thickness=3},L)
H+=k+12
local M=a("Frame",{Position=c(12,H),Size=c(j,l),BackgroundColor3=aq(1,1,1),BorderSizePixel=0,ZIndex=2},G)
al(M,7)
a("UIGradient",{Color=cm()},M)
b.Cells(M,26,2,3,7)
local N=m(M)
H+=l+8
local O,P
if E then
local Q=a("Frame",{Position=c(12,H),Size=c(j,l),ZIndex=2},G)
ba(Q,7)
local R=a("Frame",{Size=ag(1,1),BackgroundColor3=aq(1,1,1),BorderSizePixel=0,ZIndex=3},Q)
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
local S=f(a("TextBox",{BackgroundTransparency=1,Position=c(10,0),Size=d(1,-20,1,0),FontFace=bG,TextSize=13,TextXAlignment=an.Left,ClearTextOnFocus=false,ZIndex=3},R),{TextColor3="TextPrimary"})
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
h.Options[r]=u end
return u end end
local aP,bn,a4,aZ
do
local i=aS*bU+26
local j=4
local k=1.2
local l={success={"check","Accent"},warning={"triangle-alert","Warning"},error={"circle-x","Danger"},info={"info","Accent"}}
a4,aZ={},{}
local function m()
if aP and aP.Parent then
return aP end
local n=h.ScreenGui
if not n then
if bn and bn.Parent then
n=bn else
n=a("ScreenGui",{Name="FishyUINotifications",ResetOnSpawn=false,IgnoreGuiInset=true,DisplayOrder=1001},nil)
b5(n)
bn=n end end
aP=a("Frame",{Name="Notifications",BackgroundTransparency=1,ZIndex=300},n)
a("UIListLayout",{Padding=ap(0,8),SortOrder=Enum.SortOrder.LayoutOrder},aP)
return aP end
local function n()
local o=h.IsMobile and h.Window and h.Window._W
if not(o and o.Shape=="side"and o.Holder.Visible and not o.Customizing)then
return nil end
local p,q=o.Holder.AbsolutePosition.X+o.Holder.AbsoluteSize.X,o.Holder.AbsolutePosition.Y-h.ScreenGui.AbsolutePosition.Y
return p>i+120 and p<h.ScreenGui.AbsolutePosition.X+aW().X+40 and q<aW().Y/2 and o or nil end
local function o()
local p=h.IsMobile and h.Window and h.Window._W
if p and p.Shape=="side"and p.Holder.Visible and not p.Customizing then
return 1 end
return p and p.Shape=="up"and p.Holder.Visible and 2 or j end
local function p(q)
local r=n()
if r then
local s=r.Holder.AbsolutePosition-h.ScreenGui.AbsolutePosition
q.AnchorPoint,q.Size=ab(1,0),d(0,i,1,-8)
q.Position=c(s.X+r.Holder.AbsoluteSize.X-aa.HeaderReserve*r.Scale.Scale-4,s.Y+5)
q.UIListLayout.VerticalAlignment=Enum.VerticalAlignment.Top
return.5,true end
local s=if h.NotifySide=="Left"then 0 else 1
local t=not h.IsMobile
if not t then
s=.5 end
local u=h.Window and h.Window._W
local v=if t and u and u.PillBeside(s==0 and aL or aX,330)then 60 else 16
q.AnchorPoint=ab(s,t and 1 or 0)
q.Size=d(0,i,1,t and-32 or-(bo:GetGuiInset().Y+20))
q.Position=d(s,v*(1-2*s),t and 1 or 0,t and-16 or bo:GetGuiInset().Y+4)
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
local C=if B and B[2]~="Accent"then e[B[2]]else a9()
r+=1
local D=a("Frame",{Name="Toast",BackgroundTransparency=1,Size=d(1,0,0,0),LayoutOrder=r},x)
local E=a("TextButton",{Text="",AutoButtonColor=false,Size=d(1,0,0,0),AutomaticSize=Enum.AutomaticSize.Y,Position=A,BackgroundColor3=aq(1,1,1),BorderSizePixel=0,ZIndex=2},D)
al(E,14)
a("UIGradient",{Rotation=90,Color=bR()},E)
a("UIStroke",{ApplyStrokeMode=Enum.ApplyStrokeMode.Border,Color=e.Rim,Transparency=bu()},E)
bP(E,14,.8,3)
local F=aM(E,u.Icon,nil,19,5)or aM(E,B and B[1],not B and tostring((u.Title or"")~=""and u.Title or u.Description)or nil,19,5)or aM(E,"bell",nil,19,5)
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
I=I or ao(G,{TextSize=z and 13 or 14,TextColor3=e.TextPrimary,LayoutOrder=1,ZIndex=3})
I.Text,I.Size=tostring(u.Title),d(1,0,0,if M then(z and 16 or 18)elseif z then 32 else 36)end
if M then
J=J or ao(G,{FontFace=av,TextSize=z and 12 or 13,RichText=true,TextColor3=e.TextSecondary,TextWrapped=true,TextTruncate=Enum.TextTruncate.None,TextYAlignment=Enum.TextYAlignment.Top,Size=d(1,0,0,0),AutomaticSize=Enum.AutomaticSize.Y,LayoutOrder=2,ZIndex=3})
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
ac(D,g.Move,{Size=d(1,0,0,E.AbsoluteSize.Y)})end end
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
ac(E,g.Leave,{Position=A})
as(g.Exit.Time,function()
ac(D,g.Move,{Size=d(1,0,0,0)})
local X=table.remove(aZ,1)
if X then
X()end
if#aZ>0 then
q()end
as(g.Move.Time,function()
D:Destroy()end)end)end
task.defer(function()
if N then
return end
V()
U=ac(E,g.Move,{Position=d()})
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
if#aZ>0 then
q()end end)
E.InputBegan:Connect(function(W)
if not aK(W)or N then
return end
local X,Y=W.Position,ab(math.sign(A.X.Offset),math.sign(A.Y.Offset))
local Z,_=0,false
aR(W,function(aA)
if N then
return end
local be=aA-X
_=_ or ab(be.X,be.Y).Magnitude>aa.TapSlop
if not _ then
return end
Z=be.X*Y.X+be.Y*Y.Y
if Z<0 then
Z=Z/(1-Z/24)end
if U then
U:Cancel()end
E.Position=c(af(Z*Y.X+.5),af(Z*Y.Y+.5))end,function(aA,be)
if N or be and not _ then
return end
if not _ or not be and(Z>90 or Z>8 and aA:Dot(Y)>500)then
return w:Destroy()end
U=ac(E,g.Move,{Position=d()})end)end)end
function h:Notify(t,u)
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
if#a4<o()and#aZ==0 then
s(self,t,v,w)
return w end
local function y()
s(self,t,v,w)end
aj(aZ,y)
function w:Destroy()
local z=table.find(aZ,y)
if z then
table.remove(aZ,z)end end
q()
return w end
function h:SetNotifySide(t)
self.NotifySide=t
if aP and aP.Parent then
p(aP)end end end
local bX,cn,aA=420,16,14
local be=24
local cN,co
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
function co(r,s,t,u,v,w,x,y,z)
local A=u/be
local B=a("Frame",{Name="ColorField",Position=c(s,t),Size=c(u,af(A*v+.5)),BackgroundColor3=i,BorderSizePixel=0,ZIndex=w},r)
a("UIGradient",{Color=cm()},B)
local function C(D,E,F,G,H,I,J)
local K=a("Frame",{Name=D,BackgroundColor3=E,Position=F,Size=G,BorderSizePixel=0,ZIndex=H},B)
a("UIGradient",{Rotation=90,Transparency=I,Color=J},K)
return K end
C("Tint",i,d(),ag(1,.5),w+1,NumberSequence.new(1-k,1),b2)
C("Shade",j,ag(0,.5),ag(1,.5),w+1,NumberSequence.new(1,1-l),b2)
C("Greys",i,ag(m,0),ag(1-m,1),w+2,NumberSequence.new(0),ColorSequence.new(i,j))
b.Cells(B,be,v,w+3)
B.Active=true
bO(B,function(D,E)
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
local A=bJ().Keypoints
return z(A[1].Value,A[#A].Value)elseif x=="Popups"then
return z(e.PaneTop,e.PaneBottom)elseif x=="Accent"or x=="Toggles"or x=="Sliders"then
local A=a0().Keypoints
return z(A[1].Value,A[#A].Value)end
return y(e[({Sidebar="Deep",Cards="Deep",Buttons="LensTint",Fields="Field",Tabs="LensTint",Titles="TextPrimary",Text="TextSecondary",Small="TextMuted",Icons="Glyph",Knobs="Knob",Borders="Rim",Edge="EdgeMid",Shadow="Shadow"})[x]])end
local x={[0]="Right",[45]="Down right",[90]="Down",[135]="Down left",[180]="Left",[225]="Up left",[270]="Up",[315]="Up right"}
local y={{Name="Paint",Icon="palette"},{Name="Glass",Icon="sparkles"},{Name="Shape",Icon="hexagon"},{Name="Fonts"},{Name="Looks",Icon="user"}}
local function z()
local A,B,C=e.Accent,b.Luminance(e.TextPrimary)>.4,bJ().Keypoints
local D=C[B and 1 or#C].Value:Lerp(B and i or j,e.WindowClear)
for E=1,20 do
if b.Contrast(A,D)>=4 then
break end
A=A:Lerp(e.TextPrimary,.12)end
return A end
function b.Hairline(A)
return f(a("UIStroke",{Transparency=.72,ApplyStrokeMode=Enum.ApplyStrokeMode.Border},A),{Color="Glyph"})end
function b.RingColor(A)
return b.Luminance(A)>.8 and Color3.fromRGB(52,52,60)or i end
local function A(B,C,D,E,F)
local G=bm(C,"")
if not G then
return nil end
return f(a("ImageLabel",{Name="Glyph",AnchorPoint=ab(.5,.5),BackgroundTransparency=1,Image=aY(),ImageRectOffset=G,ImageRectSize=ab(aG,aG),Size=c(D,D),ZIndex=E},B),{ImageColor3=F})end
function cN(B)
local C,D,E,F=B.ScreenGui,B.Holder,B.Scale,B.Window
local G,H=1,"Window"
function B.OpenCustomize(I,J)
if B.Customizing then
if I then
B.Customizing.Show(I,J)end
return end
if not D.Visible or h.Unloaded then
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
local _,cO=b.Resolve(b.Current)
b.Painted=cO
for cP,cQ in pairs(_)do
e[cP]=cQ end
bq(true,false,Z)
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
Z=Z or cx(F)
Y(Z())end)end
local function cO(cP)
if cP and cP==R and Q then
return end
R=cP
aj(L,b.Copy(b.Current))
if#L>40 then
table.remove(L,1)end end
local function cP()
if P then
P:Disconnect()
P=nil end
if bT()then
am.Apply()end
Z=nil
Y()
local cQ=L[#L]
if cQ and b.Encode(cQ)==b.Encode(b.Current)then
table.remove(L)
R=nil
return end
b.Current.mine,b.Current.name=true,nil
h.Theme=b.DEFAULT_NAME
b3()
h:UpdateKeybindFrame()
Q={}
local cR=Q
as(.5,function()
if Q~=cR then
return end
Q=nil
b.Save()end)end
local function cQ(cR)
R=nil
h:_showLook(cR,.3)
if N then
N(true)end
b.Save()end
local cR=a("Frame",{Name="Customize",AnchorPoint=ab(.5,.5),BackgroundTransparency=1,ZIndex=1},C)
local c7=a("UIScale",{Scale=1},cR)
bi(cR,22,"ShadowTransparency",0)
local c8=a("Frame",{Name="Body",Size=ag(1,1),Active=true,ClipsDescendants=true,ZIndex=1},cR)
local c9=b6(c8,h.CornerRadius,50,true)
local da=a("Frame",{Name="Sheen",Size=d(1,0,.55,0),BackgroundColor3=i,BorderSizePixel=0,ZIndex=2},c8)
local db=al(da,h.CornerRadius)
f(a("UIGradient",{Rotation=90},da),{Transparency=cr})
local dc=setmetatable({Scale=c7,Holder=cR,PinControl=false},{__index=B})
function dc:ShowTooltip()end
function dc:HideTooltip()end
local function dd(de,df,dg,dh,di,dj,dk,dl)
dl=dl or{}
return f(ao(de,{Text=df,TextSize=dg,FontFace=dl.Bold and bf or av,TextXAlignment=dl.Align or an.Left,Position=c(dh,di),Size=c(dj,dl.Height or 18),ZIndex=dl.Z or 8},true),{TextColor3=dk})end
local function de(df,dg,dh,di,dj,dk,dl,dm,dn)
dn=dn or{}
local dp=dn.Medium and"Medium"or"Bold"
local dq=f(a("TextButton",{Name="Link",Text=dg,TextSize=dh,AutoButtonColor=false,BackgroundTransparency=1,TextXAlignment=dn.Align or an.Left,TextTransparency=.08,Position=c(di,dj),Size=c(dk,dn.Height or 28),ZIndex=9},df),{TextColor3=dl,FontFace=function()
return aw[dp]end})
dq.MouseEnter:Connect(function()
ac(dq,g.Hover,{TextTransparency=0})end)
dq.MouseLeave:Connect(function()
ac(dq,g.Leave,{TextTransparency=.08})end)
dq.MouseButton1Click:Connect(function()
ar"Press"
dm()end)
return dq end
local function df(dg,dh,di,dj,dk,dl,dm)
local dn=f(a("TextButton",{Name=dh,Text="",AutoButtonColor=false,BorderSizePixel=0,Position=c(di,dj),Size=c(dk,dl),ZIndex=8},dg),{BackgroundColor3=function()
return b.Button.Color{}end,BackgroundTransparency=function()
return b.Button.Clear{}end})
am.Corner(dn,10,"ButtonCorner",9)
f(a("UIGradient",{},dn),aV("Buttons",90))
local dp=f(am.Border(dn,b.Button.Rim{}),{Color="Rim"})
dn.MouseEnter:Connect(function()
ac(dn,g.Hover,{BackgroundTransparency=b.Button.Clear{}-.08})
ac(dp,g.Hover,{Transparency=.5})
ar"Hover"end)
dn.MouseLeave:Connect(function()
ac(dn,g.Leave,{BackgroundTransparency=b.Button.Clear{}})
ac(dp,g.Leave,{Transparency=b.Button.Rim{}})end)
dn.MouseButton1Click:Connect(function()
ar"Press"
dm()end)
return dn end
local function dg(dh,di,dj)
local dk=a("Frame",{Name="Card",Position=c(aA,di),Size=c(X.width-aA*2,dj),ZIndex=3},dh)
bS(dk,aa.CardRadius)
return dk end
local function dh(di,dj,dk,dl)
dk,dl=dk or 14,dl or 12
local dm=f(a("Frame",{Name="Mark",AnchorPoint=ab(0,.5),Position=c(dk,dl+11),Size=c(4,13),BorderSizePixel=0,ZIndex=8},di),{BackgroundColor3="Accent"})
al(dm,2)
return dd(di,dj,15,dk+12,dl,150,"TextPrimary",{Bold=true,Height=22})end
local di=a("Frame",{Name="Head",BackgroundTransparency=1,Size=d(1,0,0,0),ZIndex=5},c8)
local dj=a("Frame",{Name="Foot",BackgroundTransparency=1,AnchorPoint=ab(0,1),Position=ag(0,1),Size=d(1,0,0,56),ZIndex=5},c8)
local dk=a("TextButton",{Name="PaintCover",Text="",AutoButtonColor=false,BackgroundTransparency=1,Size=ag(1,1),Visible=false,ZIndex=4},B.Overlay)
local dl=a("Frame",{Name="PaintRing",BackgroundTransparency=1,Visible=false,ZIndex=6},B.Overlay)
local dm=al(dl,12)
local dn=f(a("UIStroke",{Thickness=2,Transparency=1},dl),{Color="TextPrimary"})
local dp,dq=false,0
local function dr()
dp=false
dq+=1
local ds=dq
ac(dn,g.Exit,{Transparency=1})
as(g.Exit.Time,function()
if ds==dq then
dl.Visible=false end end)end
local function ds(dt)
S=dt
if not dt or O~=1 then
return dr()end
local du=dt==D
local dv,dw,dx=4,Vector2.zero,D.AbsoluteSize/E.Scale
if not du then
local dy,dz,dA,dB=v(dt,B.Main)
if dA<=dy or dB<=dz then
return dr()end
dv=ai(dA-dy,dB-dz)>60*E.Scale and 2 or 5
dw,dx=B:ToLocal(ab(dy,dz)),ab(dA-dy,dB-dz)/E.Scale end
local dy={Position=c(dw.X-dv,dw.Y-dv),Size=c(dx.X+dv*2,dx.Y+dv*2)}
local dz=dt:FindFirstChildOfClass"UICorner"
dm.CornerRadius=ap(0,(du and h.CornerRadius or dz and dz.CornerRadius.Offset or 6)+dv)
if dp then
return ac(dl,g.Move,dy)end
dp=true
dq+=1
dl.Position,dl.Size,dl.Visible=dy.Position,dy.Size,true
ac(dn,g.Hover,{Transparency=0})end
local function dt(du)
if du=="Window"or du=="Edge"or du=="Shadow"or du=="Borders"then
return D end
local dv,dw
t(B.Main,function(dx,dy)
if dy~=du or ai(dx.AbsoluteSize.X,dx.AbsoluteSize.Y)<3*E.Scale then
return end
local dz,dA,dB,dC=v(dx,B.Main)
local dD=ad(0,dB-dz)*ad(0,dC-dA)
if dD>0 and(not dv or dD>dw)then
dv,dw=dx,dD end end)
return dv end
local du={}
local function dv(dw,dx,dy,dz)
local dA
bO(dw,function(dB,dC)
dA=M
dA.ScrollingEnabled=false
return dx(dB,dC)end,dy,function()
dA.ScrollingEnabled=true
dz()end)end
local function dw(dx,dy,dz,dA,dB,dC,dD,dE)
local dF=a("Frame",{Name="Segments",Position=c(dy,dz),Size=c(dA,dB),ZIndex=4},dx)
ba(dF,8)
local dG=(dA-6)/#dC
local dH=a("Frame",{Name="Choice",BackgroundTransparency=1,Position=c(3,3),Size=c(dG,dB-6),ZIndex=5},dF)
bb(dH,6,5,false,true)
local dI,dJ={},1
for dK,dL in ipairs(dC)do
local dM=a("TextButton",{Name="Segment",Text="",AutoButtonColor=false,BackgroundTransparency=1,Position=c(3+(dK-1)*dG,0),Size=d(0,dG,1,0),ZIndex=8},dF)
dI[dK]=dd(dM,dL,12,0,0,dG,function()
return dJ==dK and e.TextPrimary or e.TextMuted end,{Align=an.Center,Height=dB})
if dD then
f(dI[dK],{FontFace=function()
return dD(dK)end})end
dM.MouseButton1Click:Connect(function()
ar"Tab"
dE(dK)end)end
return dF,function(dK,dL)
dH.Visible=dK~=nil
dJ=dK
for dM,dN in ipairs(dI)do
dN.TextColor3=dJ==dM and e.TextPrimary or e.TextMuted end
if not dK then
return end
local dM={Position=c(3+(dK-1)*dG,3)}
if dL then
dH.Position=dM.Position else
ac(dH,g.Move,dM)end end end
du[1]=function(dx,dy)
local dz=X.width-aA*2
local dA=dz-28
local dB=dy<330
local dC=dB and 34 or 42
local dD=dC+(dB and 30 or 38)
local dE=dA/be
local dF,dG,dH=dB and 42 or 46,dB and 8 or 12,dB and 28 or 36
local dI=dF+dG+dH+(dB and 28 or 36)
local dJ=ae(af((dy-dD-8-dI)/dE),4,14)
local dK=dg(dx,0,af(dI+dJ*dE+.5))
dK.Active=true
local dL=dh(dK,"")
local dM={}
local dN=1
local dO=b.PartNamed[H]
local dP=aD()
local function dQ()
local dR=b.Current.paint[dO.Key]
return dR and dR.stops or w(dO.Key),dR end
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
cO()
local dV,dW=dR()
if dT then
local dX=dW.stops[1].color
local dY,dZ,d_=dX:ToHSV()
dW.stops=dM[dO.Key]or{{color=dX,position=0},{color=dZ<.06 and dX:Lerp(d_>.5 and j or i,.4)or Color3.fromHSV((dY+.11)%1,dZ,d_),position=1}}
dW.stops[1].color=dX else
dM[dO.Key]=dW.stops
dW.stops={{color=dW.stops[dN].color,position=0}}end
dN=1
cP()end
local dT,dU=dw(dK,14+dA-142,9,142,28,{"Solid","Gradient"},nil,function(dT)
dS(dT==2)end)
local dV
local dW,dX={},{}
local dY
local function dZ(d_,d0,d1)
local d2=dR()
d2[dN].color=d_
dY={d0,d1}
_()end
dV=co(dK,14,dF,dA,dJ,4,function(d_,d0,d1)
cO()
local d2=dV.AbsoluteSize
for d3,d4 in ipairs(dW)do
local d5,d6=(d4.Position.X.Scale-d0)*d2.X,(d4.Position.Y.Scale-d1)*d2.Y
if d3~=dN and d5*d5+d6*d6<(13*c7.Scale)^2 then
dN=d3
N()
return end end
ar"Press"
dZ(d_,d0,d1)end,dZ,function()
dY=nil
cP()end)
local d_=dF+af(dJ*dE+.5)+dG
local d0=a("Frame",{Name="Ramp",Position=c(14,d_+(dH-26)/2),Size=c(dA-dH-14,26),BackgroundColor3=i,BorderSizePixel=0,Active=true,ZIndex=4},dK)
al(d0,9)
local d1=a("UIGradient",{},d0)
b.Hairline(d0)
local d2=a("TextButton",{Name="Direction",Text="",AutoButtonColor=false,Position=c(14+dA-dH,d_),Size=c(dH,dH),BackgroundColor3=i,BorderSizePixel=0,ZIndex=4},dK)
al(d2,11)
local d3=a("UIGradient",{},d2)
b.Hairline(d2)
local d4=a("Frame",{Name="Arrow",BackgroundTransparency=1,AnchorPoint=ab(.5,.5),Position=ag(.5,.5),Size=c(18,18),ZIndex=5},d2)
local d5={}
for d6,d7 in ipairs{{9,9,16,0},{13.6,6.2,8,45},{13.6,11.8,8,-45}}do
d5[d6]=a("Frame",{AnchorPoint=ab(.5,.5),Position=d(d7[1]/18,0,d7[2]/18,0),Size=c(d7[3],2),Rotation=d7[4],BorderSizePixel=0,ZIndex=6},d4)end
d2.MouseButton1Click:Connect(function()
cO()
local d6,d7=dR()
d7.angle=(af(d7.angle/45+.5)*45+45)%360
ar"Tick"
cP()end)
bO(d0,function(d6)
local d7=dQ()
if#d7<2 then
return false end
local d8,d9=1,math.huge
for ea,eb in ipairs(d7)do
if ah(eb.position-d6)<d9 then
d8,d9=ea,ah(eb.position-d6)end end
cO()
dN=d8
N()
return d9*d0.AbsoluteSize.X<14 and d7[d8].position or nil end,function(d6)
local d7=dR()
local d8=d7[dN]
if ah(d8.position-d6)<.002 then
return end
d8.position=ae(d6,0,1)
table.sort(d7,function(d9,ea)
return d9.position<ea.position end)
dN=table.find(d7,d8)
_()end,cP)
local d6,d7,d8,d9,ea,eb
local ec=d_+dH+(dB and 1 or 4)
d6=f(a("TextBox",{Name="Hex",BackgroundTransparency=1,ClearTextOnFocus=false,Text="",TextSize=13,TextXAlignment=an.Left,Position=c(14,ec),Size=c(74,26),ZIndex=9},dK),{TextColor3="TextPrimary",FontFace=function()
return aw.Bold end})
d6.FocusLost:Connect(function()
if T or not d6.Parent or O~=1 then
return end
local ed=d6.Text:gsub("[#%s]","")
if#ed==3 then
ed=ed:gsub("%x","%0%0")end
if#ed==6 and not ed:find"%X"then
cO()
dR()[dN].color=Color3.fromHex(ed)
cP()end
N()end)
d7=de(dK,"Add",13,98,ec,34,z,function()
local ed=#dQ()
if ed>=b.MAX_STOPS then
return end
cO()
local ee=dR()
if ed==1 then
table.remove(L)
return dS(true)end
local ef,eg=.5,-1
for eh=1,#ee-1 do
local ei=ee[eh+1].position-ee[eh].position
if ei>eg then
ef,eg=(ee[eh+1].position+ee[eh].position)/2,ei end end
local eh={color=b.Sample(ee,ef),position=ef}
aj(ee,eh)
table.sort(ee,function(ei,ej)
return ei.position<ej.position end)
dN=table.find(ee,eh)
cP()end,{Height=26})
d8=de(dK,"Flip",13,140,ec,34,z,function()
cO()
local ed=dR()
for ee,ef in ipairs(ed)do
ef.position=1-ef.position end
table.sort(ed,function(ee,ef)
return ee.position<ef.position end)
dN=#ed-dN+1
cP()end,{Height=26})
d9=de(dK,"Remove",13,180,ec,56,z,function()
cO()
table.remove(dR(),dN)
dN=1
cP()end,{Height=26})
ea=de(dK,"Reset",13,dA-138,ec,44,"TextMuted",function()
cO()
b.Current.paint[dO.Key],dM[dO.Key]=nil,nil
dN=1
cP()end,{Height=26,Align=an.Right})
eb=dd(dK,"",12,dA-84,ec,98,"TextMuted",{Align=an.Right,Height=26})
local ed=dg(dx,dK.Size.Y.Offset+8,dD)
local ee=dz-14-dC/2
local ef=ee//(ee//56)
local eg=14-(ef-dC)//2
local eh=a("ScrollingFrame",{Name="Parts",BackgroundTransparency=1,BorderSizePixel=0,Size=ag(1,1),CanvasSize=c(#b.Parts*ef+eg*2,0),ScrollBarThickness=0,ScrollingDirection=Enum.ScrollingDirection.X,ZIndex=4},ed)
local ei=f(a("UIStroke",{Thickness=2.5,ApplyStrokeMode=Enum.ApplyStrokeMode.Border}),{Color="Accent"})
local ej,ek={},{}
local el,em
local function en(eo,ep)
dO,H,dN=b.PartNamed[eo],eo,1
ds(ep or dt(eo))
N()
local eq=(dO.Index-1)*ef
local er,es=eh.CanvasPosition.X,dz-80
if eq<er or eq>er+es then
ac(eh,g.Move,{CanvasPosition=ab(ad(0,eq-es/2),0)})end end
for eo,ep in ipairs(b.Parts)do
local eq=eg+(eo-1)*ef
local er=a("TextButton",{Name=ep.Key,Text="",AutoButtonColor=false,BackgroundTransparency=1,Position=c(eq,0),Size=d(0,ef,1,0),ZIndex=5},eh)
local es=f(a("Frame",{Name="Dab",AnchorPoint=ab(.5,0),Position=d(.5,0,0,dB and 7 or 10),Size=c(dC,dC),BorderSizePixel=0,ZIndex=6},er),{BackgroundColor3=function()
if ep.Fill then
return i end
local es=b.Painted[ep.Key]
return es and es.Color or w(ep.Key)[1].color end})
if ep.Fill then
f(a("UIGradient",{},es),{Color=function()
local et=b.Painted[ep.Key]
return et and et.Sequence or b.Sequence(w(ep.Key))end,Rotation=function()
local et=b.Painted[ep.Key]
return et and et.Angle or 0 end})end
al(es,dC*.3)
local et=dd(er,ep.Name,11,0,(dB and 9 or 13)+dC,ef,function()
return dO==ep and e.TextPrimary or e.TextMuted end,{Align=an.Center,Height=16})
er.MouseButton1Click:Connect(function()
ar"Press"
en(ep.Key)end)
ej[ep]={Dab=es,Name=et,Line=b.Hairline(es)}end
N=function()
local eo,ep=dQ()
dN=ae(dN,1,#eo)
local eq=#eo>1
local er=dO.Fill==true
dP(dL,"Text",dO.Name)
dP(dT,"Visible",er)
if er and el~=eq then
dU(eq and 2 or 1,el==nil)
el=eq end
local es=b.Sequence(eo)
d1.Color,d3.Color=es,es
local et=ep and ep.angle or 90
if not ep and(dO.Key=="Accent"or dO.Key=="Toggles"or dO.Key=="Sliders")then
et=0 end
dP(d3,"Rotation",et)
dP(d4,"Rotation",et)
dP(d2,"Visible",eq)
dP(d0,"Size",c(eq and dA-dH-14 or dA,26))
local eu=b.Luminance(b.Sample(eo,.5))>.45 and j or i
for ev,ew in ipairs(d5)do
dP(ew,"BackgroundColor3",eu)end
for ev=#dW,#eo+1,-1 do
dW[ev]:Destroy()
dX[ev]:Destroy()
dW[ev],dX[ev],ek[ev]=nil,nil,nil end
for ev,ew in ipairs(eo)do
if not dW[ev]then
dW[ev]=a("Frame",{Name="Knob",AnchorPoint=ab(.5,.5),BorderSizePixel=0,ZIndex=9},dV)
al(dW[ev],9)
a("UIStroke",{Thickness=3},dW[ev])
dX[ev]=a("Frame",{Name="Stop",AnchorPoint=ab(.5,.5),Size=c(18,18),BorderSizePixel=0,ZIndex=6},d0)
al(dX[ev],6)
ek[ev]=a("UIStroke",{},dX[ev])end
local ex=ev==dN
local ey,ez=o(ew.color)
if ex and dY then
ey,ez=dY[1],dY[2]end
local eA,eB=dW[ev],dX[ev]
dP(eA,"BackgroundColor3",ew.color)
dP(eB,"BackgroundColor3",ew.color)
dP(ek[ev],"Color",b.RingColor(ew.color))
dP(eA:FindFirstChildOfClass"UIStroke","Color",b.RingColor(ew.color))
dP(eA,"Position",q(dV,ey,ez))
dP(eA,"Size",ex and c(30,30)or c(22,22))
dP(eA,"ZIndex",ex and 10 or 9)
dP(eB,"Position",d(ew.position,13*(1-2*ew.position),.5,0))
dP(eB,"ZIndex",ex and 7 or 6)
dP(ek[ev],"Thickness",ex and 3 or 1.5)
dP(eB,"Visible",eq)end
if not d6:IsFocused()then
d6.Text="#"..eo[dN].color:ToHex():upper()end
dP(d7,"Visible",er and#eo<b.MAX_STOPS)
dP(d8,"Visible",eq)
dP(d9,"Visible",#eo>2)
dP(ea,"Visible",ep~=nil)
dP(ea,"Position",c(eq and dA-138 or dA-30,ea.Position.Y.Offset))
dP(eb,"Text",x[af(et+.5)]or"")
dP(eb,"Visible",eq)
if em~=dO then
em=dO
ei.Parent=ej[dO].Dab
for ev,ew in pairs(ej)do
ew.Line.Enabled=dO~=ev
ew.Name.TextColor3=dO==ev and e.TextPrimary or e.TextMuted end end end
local function eo(ep)
if u(B.MinimizeButton,ep)then
return h:Toggle(false)end
if u(B.CustomizeButton,ep)then
return B.Customizing.Close()end
for eq,er in ipairs(F.Tabs)do
if er~=F.ActiveTab and u(er.Button,ep)and u(B.Sidebar,ep)then
er:Show()
as(g.Move.Time,function()
if not T and O==1 then
ds(dt(dO.Key))end end)
return end end
local eq,er,es
t(B.Main,function(et,eu)
if eu=="Knobs"then
return end
local ev,ew,ex,ey=v(et,B.Main)
if ep.X<ev or ep.Y<ew or ep.X>ex or ep.Y>ey then
return end
local ez=et.AbsoluteSize
local eA=ez.X*ez.Y
if not eq or eA<=es then
eq,er,es=et,eu,eA end end)
ar"Press"
en(er or"Window",eq or D)end
local ep=dk.InputBegan:Connect(function(ep)
if aK(ep)then
eo(ep.Position)end end)
aj(U,ep)
dk.Visible=true
N()
task.defer(function()
if not T and O==1 then
ds(dt(dO.Key))end end)
return function()
ep:Disconnect()
dk.Visible=false end end
local function dx(dy)
local dz=cg(dc)
dz.Scope.hidden,dz.Attach,dz.Schedule=false,function()end,function()end
local dA=bE(dc,dz)
dA.Frame=dy
return dA end
local function dy(dz,dA,dB)
local dC=a("Frame",{Name="Card",Position=c(aA,0),Size=c(X.width-aA*2,0),AutomaticSize=Enum.AutomaticSize.Y,ZIndex=3},dz)
bS(dC,aa.CardRadius)
a("UIPadding",{PaddingTop=ap(0,12),PaddingBottom=ap(0,14),PaddingLeft=ap(0,14),PaddingRight=ap(0,14)},dC)
bd(dC,dB)
local dD=dx(dC)
local dE=a("Frame",{Name="Title",BackgroundTransparency=1,Size=d(1,0,0,22),LayoutOrder=dD:NextOrder()},dC)
dh(dE,dA,0,0)
return dD end
local function dz(dA,dB,dC,dD,dE)
local dF=ae(af((dC-28-22-#dD*46-(dE and 30 or 0))/(#dD+(dE and 1 or 0))),9,16)
local dG=dy(dA,dB,dF)
local dH,dI={},false
for dJ,dK in ipairs(dD)do
local dL,dM=dK[1],b.Settings[dK[1]]
local dN=b.Setting(dL)or h.CornerRadius
dH[dL]=dG:AddSlider(nil,{Text=dK[2],Min=dM[1],Max=dM[2],Default=dN,Suffix=dK[3],Callback=function(dO)
if dI or b.Current.set[dL]==dO then
return end
cO(dL)
b.Current.set[dL]=dO
if dK[4]then
if dL=="WindowCorner"then
F:SetCornerRadius(dO)end
am.Apply()end
cP()end})end
local dJ=dE and dE(dG)
dG.Host:Build()
N=function(dK)
if not dK then
return end
dI=true
for dL,dM in pairs(dH)do
dM:SetValue(b.Setting(dL)or h.CornerRadius)end
dI=false
if dJ then
dJ()end end end
local function dA(dB,dC,dD)
local dE=false
local dF=dB:AddToggle(nil,{Text=dC,Default=not b.Current[dD],Callback=function(dF)
if dE then
return end
cO()
b.Current[dD]=not dF or nil
cP()end})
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
local dE=X.width-aA*2
local dF=dE-28
local dG=true
local dH,dI=4,6
local dJ=42
local dK=math.ceil(#bz/dH)
local dL=dg(dC,0,40+dK*(dJ+dI)+8)
dh(dL,"Font")
local dM,dN={},{}
for dO,dP in ipairs(bz)do
local dQ=(dO-1)%dH
local dR=dQ*(dF+dI)//dH
local dS=(dQ+1)*(dF+dI)//dH-dI-dR
local dT=f(a("TextButton",{Name="Face",Text="",AutoButtonColor=false,BackgroundTransparency=.92,BorderSizePixel=0,Position=c(14+dR,40+(dO-1)//dH*(dJ+dI)),Size=c(dS,dJ),ZIndex=4},dL),{BackgroundColor3="LensTint"})
am.Corner(dT,9,"ButtonCorner",9)
dM[dP.Name]=f(a("UIStroke",{ApplyStrokeMode=Enum.ApplyStrokeMode.Border},dT),{Color=function()
return h.FontFamily==dP.Name and e.Accent or e.Rim end})
dN[dO]=dd(dT,"Aa",18,0,3,dS,"TextPrimary",{Align=an.Center,Height=22})
f(dN[dO],{FontFace=function()
return bA(dP,ai(900,b.Setting"Weight"+200))end})
local dU=dd(dT,dP.Name,dP.Label or 10,0,25,dS,"TextMuted",{Align=an.Center,Height=13})
f(dU,{FontFace=function()
return bA(dP,500)end})
dT.MouseEnter:Connect(function()
ac(dT,g.Hover,{BackgroundTransparency=.84})end)
dT.MouseLeave:Connect(function()
ac(dT,g.Leave,{BackgroundTransparency=.92})end)
dT.MouseButton1Click:Connect(function()
ar"Press"
cO()
b.Current.font=dP.Name
cP()
N(true)end)end
local dO=dg(dC,dL.Size.Y.Offset+8,82)
dd(dO,"Boldness",13,14,12,74,"TextSecondary",{Height=28})
local dP,dQ,dR
local function dS()
return b.Fonts[h.FontFamily]end
local function dT()
local dU=dS()
if dR~=dU.Weights then
dR=dU.Weights
if dP then
dP:Destroy()end
local dV={}
for dW,dX in ipairs(dU.Weights)do
dV[dW]=#dU.Weights<=4 and cd[dX]or"Aa"end
dP,dQ=dw(dO,90,11,dF-76,30,dV,function(dW)
return bA(dU,dU.Weights[dW])end,function(dW)
cO()
b.Current.set.Weight=dU.Weights[dW]
cP()
N(true)end)end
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
if c6(dV)and dG and not T and dS()==dV then
dT()end end)end
dd(dO,"Size",13,14,44,74,"TextSecondary",{Height=28})
local dV,dW=false,b.Settings.TextSize
local dX=dx(a("Frame",{Name="Size",BackgroundTransparency=1,Position=c(28,45),Size=c(dF-14,28),ZIndex=4},dO))
local dY=dX:AddSlider(nil,{Text="",Min=dW[1],Max=dW[2],Default=b.Setting"TextSize",Suffix="%",Compact=true,Callback=function(dY)
if dV or b.Setting"TextSize"==dY then
return end
cO"TextSize"
b.Current.set.TextSize=dY
am.Apply()
cP()end})
dX.Host:Build()
local dZ=dF/be
local d_=dL.Size.Y.Offset+82+16
local d0=ae(af((dD-d_-46-38)/dZ),3,8)
local d1=dg(dC,d_,af(46+d0*dZ+.5)+38)
dh(d1,"Text color")
local d2=1
local d3={"All","Titles","Text","Small"}
local d4=ai(206,dF-116)
local d5,d6=dw(d1,14+dF-d4,9,d4,28,d3,nil,function(d5)
d2=d5
N(true)end)
local d7,d8,d9
local function ea(eb,ec,ed)
d9={ec,ed}
for ee,ef in ipairs(dB)do
if d2==1 or d2==ee+1 then
b.Current.paint[ef]={stops={{color=eb,position=0}},angle=90}end end
_()end
d7=co(d1,14,46,dF,d0,4,function(eb,ec,ed)
dC.ScrollingEnabled=false
cO()
ar"Press"
ea(eb,ec,ed)end,ea,function()
dC.ScrollingEnabled=true
d9=nil
cP()end)
d8=a("Frame",{Name="Knob",AnchorPoint=ab(.5,.5),Size=c(24,24),BorderSizePixel=0,ZIndex=9},d7)
al(d8,8)
local eb=a("UIStroke",{Thickness=3},d8)
local ec=46+af(d0*dZ+.5)+4
local ed=de(d1,"Reset",13,14+dF-102,ec,44,"TextMuted",function()
cO()
for ed,ee in ipairs(dB)do
if d2==1 or d2==ed+1 then
b.Current.paint[ee]=nil end end
cP()end,{Height=30,Align=an.Right})
local ee=dx(a("Frame",{Name="Readable",BackgroundTransparency=1,Position=c(14,ec),Size=c(dF,30),ZIndex=8},d1))
local ef=dA(ee,"Keep text readable","raw")
ee.Host:Build()
N=function(eg)
if eg then
dT()
dU()
for eh,ei in pairs(dM)do
local ej=h.FontFamily==eh
ei.Thickness,ei.Transparency=ej and 2 or 1,ej and 0 or.75
ei.Color=ej and e.Accent or e.Rim end
d6(d2)
dV=true
dY:SetValue(b.Setting"TextSize")
dV=false
ef()end
local eh=dB[d2==1 and 2 or d2-1]
local ei=b.Current.paint[eh]
local ej=ei and ei.stops[1].color or w(eh)[1].color
local ek,el=o(ej)
if d9 then
ek,el=d9[1],d9[2]end
d8.Position,d8.BackgroundColor3=q(d7,ek,el),ej
eb.Color=b.RingColor(ej)
local em=false
for en,eo in ipairs(dB)do
if(d2==1 or d2==en+1)and b.Current.paint[eo]then
em=true end end
ed.Visible=em end
N(true)
return function()
dG=false end end
du[5]=function(dC)
local dD=X.width-aA*2
local dE=af((dD-12)/2)
local dF=af(dE*.52)
local dG={}
local function dH(dI,dJ,dK)
local dL,dM=b.Resolve(dI.look)
local dN=dJ==0
local dO=dM.Accent and dM.Accent.Sequence or ColorSequence.new(dL.AccentDeep,dL.Accent)
local dP=c(aA+dJ%2*(dE+12),dK+dJ//2*(dF+34))
local dQ=a("TextButton",{Name="Look",Text="",AutoButtonColor=false,BackgroundColor3=i,BorderSizePixel=0,Position=dP,Size=c(dE,dF),ZIndex=4},dC)
am.Corner(dQ,12,"CardCorner",12)
local dR=a("UIGradient",{Rotation=dM.Window and dM.Window.Angle or 115,Color=dM.Window and dM.Window.Sequence or ColorSequence.new{ColorSequenceKeypoint.new(0,dL.PaneTop),ColorSequenceKeypoint.new(.5,dL.PaneMid),ColorSequenceKeypoint.new(1,dL.PaneBottom)}},dQ)
if dN then
f(dR,{Color=bJ,Rotation=aV("Window",115).Rotation})
f(a("UIStroke",{Thickness=2,ApplyStrokeMode=Enum.ApplyStrokeMode.Border},dQ),{Color="Accent"})else
a("UIStroke",{Color=dL.Rim,Transparency=.6,ApplyStrokeMode=Enum.ApplyStrokeMode.Border},dQ)end
local function dS(dT,dU,dV,dW,dX,dY,dZ)
local d_=a("Frame",{Position=ag(dT,dU),Size=ag(dV,dW),BackgroundColor3=dL[dX]or i,BackgroundTransparency=dY,BorderSizePixel=0,ZIndex=5},dQ)
if dN and dL[dX]then
f(d_,{BackgroundColor3=dX})end
if dZ then
al(d_,dZ)end
return d_ end
for dT=0,2 do
dS(.06,.14+dT*.17,.17,.08,dT==0 and"LensTint"or"Glyph",dT==0 and.4 or.7,3)end
local dT=dS(.29,.1,.65,.8,"Deep",.5,8)
if dN then
f(dT,{BackgroundColor3=function()
return b.Painted.Cards and b.Painted.Cards.Color or e.Deep end})elseif dM.Cards then
dT.BackgroundColor3=dM.Cards.Color end
for dU,dV in ipairs{{.34,.4},{.8,.1}}do
local dW=a("UIGradient",{Color=dO},dS(dV[1],.24,dV[2],.13,nil,0,4))
if dN then
f(dW,{Color=a0})end end
for dU=0,1 do
dS(.34,.5+dU*.16,.34-dU*.1,.06,"TextPrimary",.35,2)end
local dU=dd(dC,dI.name,13,dP.X.Offset+2,dP.Y.Offset+dF+6,dE-62,"TextPrimary",{Bold=true})
aj(dG,dQ)
aj(dG,dU)
if dN then
aj(dG,dd(dC,"In use",12,dP.X.Offset+dE-62,dP.Y.Offset+dF+6,60,z,{Align=an.Right}))else
dQ.MouseButton1Click:Connect(function()
cO()
ar"Open"
local dV=b.Copy(dI.look)
dV.name,dV.mine=dI.name,true
cQ(dV)end)
aj(dG,de(dC,"Delete",12,dP.X.Offset+dE-62,dP.Y.Offset+dF+2,60,"TextMuted",function()
local dV,dW=b.Find(dI.name)
if dW then
table.remove(b.Saved,dW)end
b.Relist()
b.Save()
N(true)end,{Medium=true,Align=an.Right,Height=26}))end end
local dI=dg(dC,0,136)
local dJ=dD-28
local function dK(dL,dM,dN,dO,dP)
local dQ=f(a("TextBox",{Name=dM,BackgroundTransparency=1,ClearTextOnFocus=false,Text="",PlaceholderText=dN,TextSize=13,TextXAlignment=an.Left,ClipsDescendants=true,Position=c(14,dL),Size=c(dJ-112,36),ZIndex=8},dI),{TextColor3="TextPrimary",PlaceholderColor3="TextMuted",FontFace=function()
return aw.Medium end})
local dR
dR=de(dI,dO,13,14+dJ-108,dL,108,z,function()
dP(dQ,dR)end,{Align=an.Right,Height=36})
f(a("Frame",{Position=c(14,dL+37),Size=d(1,-28,0,1),BackgroundTransparency=.85,BorderSizePixel=0,Visible=dL<80,ZIndex=5},dI),{BackgroundColor3="Rim"})
return dQ,dR end
local dL,dM={},{}
local function dN(dO,dP)
dL[dO]=dL[dO]or dO.Text
local dQ={}
dM[dO],dO.Text=dQ,dP
as(1.6,function()
if dM[dO]==dQ and dO.Parent then
dO.Text=dL[dO]end end)end
dK(10,"NewName","Name this look","Save",function(dO,dP)
local dQ=b.Current.paint.Window
local dR=b.CleanName(dO.Text)
if dR==""then
dR=b.FreeName(dQ and b.Describe(dQ.stops)or"Look")elseif dR==b.DEFAULT_NAME or rawget(aI,dR)then
dR=b.FreeName(dR)end
local dS=b.Find(dR)
if dS then
dS.look=b.Copy(b.Current)elseif#b.Saved>=24 then
return dN(dP,"Full, delete one")else
aj(b.Saved,1,{name=dR,look=b.Copy(b.Current)})end
dO.Text=""
b.Relist()
b.Save()
N(true)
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
cO()
dO.Text=""
dQ.mine=true
cQ(dQ)
dN(dP,"Done")end)
N=function(dO)
if not dO then
return end
for dP,dQ in ipairs(dG)do
dQ:Destroy()end
table.clear(dG)
dH({name="Now",look=b.Current},0,148)
for dP,dQ in ipairs(b.Saved)do
dH(dQ,dP,148)end
dC.CanvasSize=c(0,148+math.ceil((#b.Saved+1)/2)*(dF+34)+6)end
N(true)end
local dC,dD,dE=nil,{},nil
local function dF(dG,dH,dI)
local dJ=dG:FindFirstChild("Arrow",true)
for dK,dL in ipairs(dJ and dJ:GetChildren()or{})do
if dI then
ac(dL,dI,{BackgroundTransparency=dH})else
dL.BackgroundTransparency=dH end end end
local function dG(dH,dI,dJ)
local dK=dH[dI]
f(dH,{[dI]=dJ})
local dL=dH[dI]
if dK==dL then
return end
dH[dI]=dK
ac(dH,g.Hover,{[dI]=dL})end
function W(dH,dI,dJ)
if typeof(dH)=="string"then
for dK,dL in ipairs(y)do
if dL.Name==dH then
dH=dK end end end
if not y[dH]then
dH=1 end
if dI and b.PartNamed[dI]then
H=dI end
if dH==1 then
B:ClosePopup()end
if dE then
dE()end
dE,N=nil,nil
local dK=O and dH<O and-1 or 1
local dL=0
if M then
local dM=M
if dJ then
dM:Destroy()else
dM.Interactable,dM.ScrollingEnabled=false,false
dL=dM.Position.X.Scale
dF(dM,1,g.Press)
ac(dM,g.Move,{Position=d(-dK,0,0,dM.Position.Y.Offset)})
as(g.Move.Time,function()
dM:Destroy()end)end end
O,G=dH,dH
ds(nil)
local dM=X.header+X.tabs+8
local dN=X.height-dM-58
M=a("ScrollingFrame",{Name="Page",BackgroundTransparency=1,BorderSizePixel=0,Position=c(0,dM),Size=d(1,-4,0,dN),CanvasSize=d(),AutomaticCanvasSize=dH~=5 and Enum.AutomaticSize.Y or Enum.AutomaticSize.None,ScrollingDirection=Enum.ScrollingDirection.Y,ScrollingEnabled=dH~=1,ScrollBarThickness=dH~=1 and 3 or 0,ScrollBarImageTransparency=.5,ZIndex=5},c8)
f(M,{ScrollBarImageColor3="Glyph"})
dE=du[dH](M,dN)
if not dJ then
M.Position=d(dL+dK,0,0,dM)
local dO=M
dF(dO,1)
as(g.Move.Time*.7,function()
if dO.Parent then
dF(dO,0,g.Hover)end end)
ac(M,g.Move,{Position=c(0,dM)})end
for dO,dP in ipairs(dD)do
local dQ=dO==dH
local dR=dQ and"TextPrimary"or"TextMuted"
if dP.Icon then
dG(dP.Icon,dP.Icon:IsA"TextLabel"and"TextColor3"or"ImageColor3",dR)end
if dP.Label then
dG(dP.Label,"TextColor3",dR)end end
dC:SetTarget(aA+(dH-1)*dC.length)
if dJ then
dC:Snap()end end
local function dH()
di:ClearAllChildren()
dj:ClearAllChildren()
table.clear(dD)
local dI=X.kind=="side"
local function dJ(dK,dL)
local dM=df(di,"Close",dK-15,dL-15,30,30,function()
B.Customizing.Close()end)
for dN,dO in ipairs{45,-45}do
local dP=f(a("Frame",{AnchorPoint=ab(.5,.5),Position=ag(.5,.5),Size=c(13,2),Rotation=dO,BorderSizePixel=0,ZIndex=9},dM),{BackgroundColor3="TextPrimary"})
al(dP,1)end end
if X.header>0 then
dd(di,"Customize",20,aA+4,9,240,"TextPrimary",{Bold=true,Height=24})
dd(di,"Tap any part of your menu to paint it",12,aA+4,33,320,"TextMuted",{Height=16})
dJ(X.width-aA-15,30)elseif dI then
dJ(X.width-aA-15,27)end
local dK=X.width-aA*2-(dI and 40 or 0)
local dL=dK/#y
local dM,dN=X.header+(X.header>0 and 0 or 8),X.tabs-(X.header>0 and 0 or 8)
local dO=a("Frame",{Name="Lens",BackgroundTransparency=1,Position=c(aA,dM),Size=c(dL,dN),ZIndex=5},di)
local dP=bb(dO,aa.TabRadius,5,true,true)
dC=bl(dO,dP,{Axis="X",Width=dL,MaxStretch=26,StretchPerSpeed=.04,Squash=3,PressX=4,PressY=2})
for dQ,dR in ipairs(y)do
local dS=a("TextButton",{Name=dR.Name,Text="",AutoButtonColor=false,BackgroundTransparency=1,Position=c(aA+(dQ-1)*dL,dM),Size=c(dL,dN),ZIndex=8},di)
local dT={Icon=dR.Icon and A(dS,dR.Icon,19,9,"TextMuted")}
if not dR.Icon then
dT.Icon=dd(dS,"Aa",16,0,0,40,"TextMuted",{Align=an.Center,Bold=true,Height=20,Z=9})
dT.Icon.AnchorPoint=ab(.5,.5)end
if dT.Icon then
dT.Icon.Position=d(.5,0,dI and.5 or 0,dI and 0 or 17)end
if not(dI and dT.Icon)then
dT.Label=dd(dS,dR.Name,12,0,0,dL,"TextMuted",{Align=an.Center,Bold=true,Z=9})
dT.Label.Position=dT.Icon and c(0,dN-21)or d(0,0,.5,-9)end
dD[dQ]=dT
dS.MouseButton1Down:Connect(function()
dC:SetPressed(true)end)
dS.MouseButton1Up:Connect(function()
dC:SetPressed(false)end)
dS.MouseLeave:Connect(function()
dC:SetPressed(false)end)
dS.MouseButton1Click:Connect(function()
if O==dQ then
return end
ar"Tab"
W(dQ)end)end
local function dQ(dR,dS,dT,dU)
dd(df(dj,dR,aA+dS,6,dT,38,dU),dR,13,0,0,dT,"TextPrimary",{Bold=true,Align=an.Center,Height=38,Z=9})end
dQ("Undo",0,62,function()
local dR=table.remove(L)
if dR then
cQ(dR)end end)
dQ("Surprise me",70,110,function()
cO()
local dR=b.Copy(b.Current)
dR.name,dR.mine=nil,true
local dS,dT=math.random(),(math.random()<.5 and-1 or 1)*(.06+math.random()*.14)
local dU=math.random()<.2
local dV,dW=dU and.12+math.random()*.2 or.55+math.random()*.4,dU and.97 or.4+math.random()*.6
local dX=(dS+.42+math.random()*.2)%1
dR.paint={Window={angle=45*math.random(0,7),stops={{color=Color3.fromHSV(dS,dV,dW),position=0},{color=Color3.fromHSV((dS+dT)%1,dV,dW*.92),position=1}}},Accent={angle=0,stops={{color=Color3.fromHSV(dX,dU and.85 or.62,dU and.8 or 1),position=0},{color=Color3.fromHSV((dX+.07)%1,dU and.75 or.5,dU and.92 or 1),position=1}}}}
cQ(dR)end)
local dR=ai(124,X.width-aA*2-188)
local dS=f(a("TextButton",{Name="Done",Text="Done",TextSize=14,AutoButtonColor=false,BorderSizePixel=0,BackgroundColor3=i,AnchorPoint=ab(1,0),Position=d(1,-aA,0,6),Size=c(dR,38),ZIndex=8},dj),{FontFace=function()
return aw.Bold end})
dS.Text=""
am.Corner(dS,10,"ButtonCorner",9)
b.Hairline(dS)
f(a("UIGradient",{},dS),{Color=a0})
dd(dS,"Done",13,0,0,dR,aC,{Bold=true,Align=an.Center,Height=38,Z=9})
dS.MouseButton1Click:Connect(function()
ar"Close"
B.Customizing.Close()end)end
function V(dI)
local dJ,dK=aW(),cz()
local dL,dM=D.Size.X.Offset,D.Size.Y.Offset
local dN=ae(dM,560,640)
local dO=ai(1,dJ.X*.96/(dL+cn+bX),dJ.Y*aa.ViewportFill/ad(dM,dN))*h.DPIScale
local dP=aF.TouchEnabled and not aF.KeyboardEnabled
local dQ,dR,dS
if dO>=(dP and.78 or.6)then
local dT=(dJ.X-(dL+cn+bX)*dO)/2
dQ={kind="wide",width=bX,height=dN,header=60,tabs=50,scale=dO,at=ab(dT+(dL+cn+bX/2)*dO,dJ.Y/2)}
dR,dS=ab(dT+dL*dO/2,dJ.Y/2),dO elseif dJ.X>dJ.Y then
local dT,dU=ae(af(dJ.X*.45),300,400),ai(dJ.Y-24,560)
local dV,dW=dJ.X-dT-36,dJ.Y-dK-12
dQ={kind="side",width=dT,height=dU,header=0,tabs=46,scale=1,at=ab(dJ.X-12-dT/2,dJ.Y/2)}
dS=ai(dV/dL,dW/dM)
dR=ab(12+dV/2,dK+dW/2)else
local dT,dU=ai(dJ.X-16,460),ae(af(dJ.Y*.56),380,520)
local dV=dJ.Y-dK-dU-24
dQ={kind="tall",width=dT,height=dU,header=0,tabs=58,scale=1,at=ab(dJ.X/2,dJ.Y-8-dU/2)}
dS=ai((dJ.X-20)/dL,dV/dM)
dR=ab(dJ.X/2,dK+4+dV/2)end
local dT=not X or X.kind~=dQ.kind or X.width~=dQ.width or X.height~=dQ.height
X=dQ
cR.Size=c(dQ.width,dQ.height)
local dU={Position=c(dR.X,dR.Y)}
if dI then
D.Position,E.Scale=dU.Position,dS
cR.Position,c7.Scale=c(dQ.at.X,dQ.at.Y),dQ.scale else
ac(D,g.Move,dU)
ac(E,g.Move,{Scale=dS})
local dV=dQ.kind=="tall"and ab(0,60)or ab(60,0)
cR.Position,c7.Scale=c(dQ.at.X+dV.X,dQ.at.Y+dV.Y),dQ.scale*.94
ac(cR,g.Move,{Position=c(dQ.at.X,dQ.at.Y)})
ac(c7,g.Move,{Scale=dQ.scale})end
if dT then
dH()
W(O or G,nil,true)end end
B.Customizing={Place=function(dI)
V(dI)
if S then
task.defer(function()
if not T then
ds(S)end end)end end,Show=W,Refresh=function()
if N then
N(true)end end,Corner=function(dI)
c9.Corner.CornerRadius,db.CornerRadius=ap(0,dI),ap(0,dI)
c9.Specular.Size=d(1,-dI*4,0,1)
c9.Edge.SliceScale=ad(dI,1)/aa.SliceBaseRadius end,Close=function(dI)
if T then
return end
T=true
B.Customizing,N=nil,nil
if P then
P:Disconnect()
P=nil
Y()end
if dE then
dE()end
for dJ,dK in ipairs(U)do
dK:Disconnect()end
if Q then
Q=nil
b.Save()end
dk:Destroy()
dl:Destroy()
local dJ=B:FitScale()
local dK=B.Phone and B.RestAt or B.KeepInReach(K,dJ)
if dI then
B.CustomizeHome=nil
ac(D,g.Now,{Position=dK})
ac(E,g.Now,{Scale=dJ})
D.Position,E.Scale=dK,dJ
cR:Destroy()
return end
as(g.Move.Time,function()
if not B.Customizing then
B.CustomizeHome=nil end end)
B.GoingHome=ac(D,g.Move,{Position=dK})
ac(E,g.Move,{Scale=dJ})
ac(c7,g.Exit,{Scale=c7.Scale*.9})
ac(cR,g.Exit,{Position=cR.Position+(X.kind=="tall"and c(0,X.height+40)or c(X.width+60,0))})
as(g.Exit.Time,function()
cR:Destroy()end)end}
O=y[I]and I or nil
if typeof(I)=="string"then
for dI,dJ in ipairs(y)do
if dJ.Name==I then
O=dI end end end
if J and b.PartNamed[J]then
H=J end
ar"Open"
V(false)
dl.Visible=false
as(g.Move.Time,function()
if not T and O==1 then
ds(dt(H))end end)end end end
local function c7(i,j)
local k=bm("palette","")
if k then
return f(a("ImageLabel",{Name="Glyph",AnchorPoint=ab(.5,.5),Position=ag(.5,.5),Size=c(17,17),BackgroundTransparency=1,Image=aY(),ImageRectOffset=k,ImageRectSize=ab(aG,aG),ZIndex=j},i),{ImageColor3="TextPrimary"})end
for l=-1,1 do
al(f(a("Frame",{AnchorPoint=ab(.5,.5),Position=d(.5,l*6,.5,l==0 and-3 or 2),Size=c(5,5),BorderSizePixel=0,ZIndex=j},i),{BackgroundColor3=l==0 and"TextPrimary"or"Accent"}),3)end
return nil end
function h:OpenCustomize(i,j)
local k=self.Window and self.Window._W
if k and k.OpenCustomize then
k.OpenCustomize(i,j)end end
function h:CloseCustomize()
local i=self.Window and self.Window._W
if i and i.Customizing then
i.Customizing.Close()end end
function aB:AddPalette(i,j)
j=j or{}
local k,l,m,n=self.W,self:NextOrder(),true,nil
local o=self:Control{Type="Palette",Text=j.Text or"Accent Gradient"}
self:Mount(function()
n=a("Frame",{Name="Palette",BackgroundTransparency=1,Size=d(1,0,0,46),LayoutOrder=l,Visible=m})
f(ao(n,{Name="Label",Text=o.Text,FontFace=av,TextSize=13,Size=d(1,0,0,18)}),{TextColor3="TextSecondary"})
local p=a("TextButton",{Name="Ramp",Text="",AutoButtonColor=false,AnchorPoint=ab(0,1),Position=d(0,0,1,0),Size=d(1,0,0,20),BackgroundColor3=aq(1,1,1),BorderSizePixel=0,ZIndex=2},n)
am.Bind(a("UICorner",{},p),bW)
f(a("UIGradient",{},p),{Color=a0})
local q=f(am.Border(p,.6),{Color="Rim"})
p.MouseEnter:Connect(function()
ac(q,g.Hover,{Transparency=.25})
ar"Hover"end)
p.MouseLeave:Connect(function()
ac(q,g.Leave,{Transparency=.6})end)
p.MouseButton1Click:Connect(function()
o:Open()end)
ci(k,p,function()
return j.Tooltip or"Change the accent"end)
n.Parent=self.Frame end)
function o:Open()
h:OpenCustomize("Paint","Accent")end
function o:SetVisible(p)
m=p
if n then
n.Visible=p end end
if i then
h.Options[i]=o end
return o end
local cO,cP,cQ,cR
local c8={Title="",Footer="",Icon=nil,Position=c(6,6),Size=c(760,600),AutoShow=true,Center=true,AlwaysOnTop=false,CornerRadius=14,NotifySide="Right",ShowCustomCursor=true,ToggleKeybind=Enum.KeyCode.RightControl,Brand="Fishy Studios",Theme=nil,ThemeSelect=nil,Blur=false,Bubble=true,Satellites=false,BubbleText=nil}
function h:CreateWindow(i)
i=b4(c8,i)
self.CornerRadius=i.CornerRadius
self.NotifySide=i.NotifySide
self.ShowCustomCursor=i.ShowCustomCursor
self.ToggleKeybind=i.ToggleKeybind
c4()
cf()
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
e[m]=n end end
bT()
i.OwnCornerRadius=i.CornerRadius
i.CornerRadius=b.Current.set.WindowCorner or i.CornerRadius
self.CornerRadius=i.CornerRadius
b3()
local k={AlwaysOnTop=i.AlwaysOnTop,Tabs={},ActiveTab=nil,OnTabOrderChanged=nil,OnThemeChanged=nil}
local l={Info=i,Window=k,Found={}}
self.Window=k
local m=cA()
local n=h.IsMobile and ai(m.X,m.Y)<600
l.Phone,l.Shape=n,n and(m.X>m.Y and"side"or"up")or"desk"
if n then
aa.SidebarWidth,aa.HeaderButton,aa.PageHeaderHeight,aa.FooterHeight,aa.PagePadding=172,36,48,0,10
aa.HeaderReserve=aa.PagePadding+aa.HeaderButtons*aa.HeaderButton+8 end
local o=cA()
local p=ab(i.Size.X.Scale*o.X+i.Size.X.Offset,i.Size.Y.Scale*o.Y+i.Size.Y.Offset)
p=ab(ad(p.X,aa.MinWindow.X),ad(p.Y,aa.MinWindow.Y))
local q=a("ScreenGui",{Name="FishyUI",ResetOnSpawn=false,IgnoreGuiInset=true,ClipToDeviceSafeArea=false,ZIndexBehavior=Enum.ZIndexBehavior.Sibling,DisplayOrder=i.AlwaysOnTop and 1000 or 100},nil)
self.ScreenGui=q
local r=a("Frame",{Name="Window",BackgroundTransparency=1,AnchorPoint=ab(.5,.5),Position=i.Center and ag(.5,.5)or(i.Position+c(p.X/2,p.Y/2)),Size=c(p.X,p.Y),Visible=false,ZIndex=1},q)
local s=a("UIScale",{Scale=1},r)
bi(r,22,"ShadowTransparency",0)
local t=a("Frame",{Name="Main",Size=ag(1,1),ClipsDescendants=true,ZIndex=1},r)
local u=b6(t,i.CornerRadius,50,true)
local v=a("Frame",{Name="Sheen",Size=d(1,0,.55,0),BackgroundColor3=aq(1,1,1),BorderSizePixel=0,ZIndex=2},t)
local w=al(v,i.CornerRadius)
f(a("UIGradient",{Rotation=90},v),{Transparency=cr})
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
local function B()
local C=l:ToLocal(q.AbsolutePosition)
local D=C+aW()/s.Scale
return ad(0,C.X),ad(0,C.Y),ai(r.Size.X.Offset,D.X),ai(r.Size.Y.Offset,D.Y)end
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
local H=bj(C,8,20)
H.Edge.Position,H.Edge.Size=c(-9,-6),d(1,18,1,12)
H.Specular.Position=d(.5,0,0,-5)
a("UIPadding",{PaddingTop=ap(0,6),PaddingBottom=ap(0,6),PaddingLeft=ap(0,9),PaddingRight=ap(0,9)},C)
D=f(ao(C,{FontFace=av,TextSize=12,TextWrapped=true,TextTruncate=Enum.TextTruncate.None,AutomaticSize=Enum.AutomaticSize.Y,ZIndex=51}),{TextColor3="TextSecondary"})
E=a("UIScale",{Scale=1},C)
F=cu{{C,"BackgroundTransparency","PopupClear"},{H.Border,"Transparency","BorderTransparency"},{H.Specular,"BackgroundTransparency"},{H.Edge,"ImageTransparency","EdgeTransparency"},{D,"TextTransparency"}}end
local H,I,J=nil,0,0
function l:ShowTooltip(K,L)
H=K
I+=1
local M=I
as(os.clock()-J<.3 and.05 or.35,function()
if M~=I or H~=K or not K.Parent or next(bN)then
return end
if z and not K:IsDescendantOf(z.Frame)then
return end
if not C then
G()end
D.Text=L
D.Size=c(ai(240,aE(L,12,Enum.Font.GothamMedium)*1.05+2),0)
local N=l:ToLocal(K.AbsolutePosition)
local O=K.AbsoluteSize/s.Scale
local P,Q,R,S=B()
local T=N.Y+O.Y+6
local U=T+44>S+60
C.AnchorPoint=ab(0,U and 1 or 0)
C.Position=c(ae(N.X,P+8,ad(P+8,R-260)),U and N.Y-6 or T)
if not C.Visible then
E.Scale=.92
F(0)end
C.Visible=true
F(1,g.Hover)
ac(E,g.Enter,{Scale=1})end)end
function l:HideTooltip(K)
if K and K~=H then
return end
H=nil
I+=1
if not C or not C.Visible then
return end
local L=I
J=os.clock()
F(0,g.Exit)
ac(E,g.Exit,{Scale=.95})
as(g.Exit.Time,function()
if L==I then
C.Visible=false end end)end
local K=a("Frame",{Name="BrandHeader",BackgroundTransparency=1,Position=c(aa.SidebarInset+6,10),Size=d(0,aa.SidebarWidth-aa.SidebarInset*2,0,aa.BrandHeight-14),ZIndex=6},t)
local L=i.Brand~=""
local M=f(ao(K,{Name="Title",Text=i.Title~=""and i.Title or"FishyUI",TextSize=16,AnchorPoint=ab(0,.5),Position=d(0,0,.5,L and-9 or 0),Size=d(1,0,0,20),ZIndex=6}),{TextColor3="TextPrimary"})
if L then
f(ao(K,{Name="Brand",Text=i.Brand,FontFace=av,TextSize=11,AnchorPoint=ab(0,.5),Position=d(0,0,.5,10),Size=d(1,0,0,14),ZIndex=6}),{TextColor3="TextMuted"})end
local N=aa.PageHeaderHeight+2-aa.SidebarPad
local O=a("ScrollingFrame",{Name="Sidebar",BackgroundTransparency=1,BorderSizePixel=0,Position=c(aa.SidebarInset-aa.SidebarPad,N),CanvasSize=d(),ScrollBarThickness=0,ScrollingDirection=Enum.ScrollingDirection.Y,ZIndex=5},t)
local P=ap(0,aa.SidebarPad)
a("UIPadding",{PaddingTop=P,PaddingBottom=P,PaddingLeft=P,PaddingRight=P},O)
local Q=f(a("Frame",{Name="SidePlate",Position=c(8,8),Size=d(0,aa.SidebarWidth-8,1,-16),BorderSizePixel=0,ZIndex=1},t),{BackgroundColor3=cD"Sidebar",BackgroundTransparency=function()
return b.Painted.Sidebar and.2 or 1-e.CardFill*.84 end})
am.Corner(Q,10,"CardCorner",12)
f(a("UIGradient",{},Q),aV("Sidebar",90))
local R=a("Frame",{Name="Content",BackgroundTransparency=1,Position=c(aa.SidebarWidth,0),Size=d(1,-aa.SidebarWidth,1,-aa.FooterHeight),ClipsDescendants=true,ZIndex=5},t)
local S=a("Frame",{Name="DragLayer",BackgroundTransparency=1,Size=ag(1,1),ZIndex=100},r)
l.Sidebar,l.Content,l.DragLayer=O,R,S
local T=f(ao(t,{Name="Footer",Text=i.Footer,FontFace=av,TextSize=11,AnchorPoint=ab(0,1),Visible=not n,ZIndex=15}),{TextColor3="TextMuted"})
local function U()
if n then
return end
local V=aa.SidebarWidth-aa.SidebarInset*2-12
local W=aE(T.Text,11,Enum.Font.GothamMedium)<=V
T.TextXAlignment=W and an.Left or an.Center
T.Position=W and d(0,aa.SidebarInset+6,1,-14)or d(0,aa.SidebarWidth,1,0)
T.Size=W and c(V,18)or d(1,-aa.SidebarWidth-30,0,aa.FooterHeight)
R.Size=d(1,-aa.SidebarWidth,1,W and-15 or-aa.FooterHeight)
O.Size=d(0,aa.SidebarWidth-8,1,-N-(W and T.Text~=""and aa.FooterHeight+6 or 8))end
U()
local V=a("TextButton",{Name="ResizeGrip",Text="",AutoButtonColor=false,BackgroundTransparency=1,AnchorPoint=ab(1,1),Position=d(1,-2,1,-2),Size=c(aa.ResizeGrip,aa.ResizeGrip),Visible=not n,ZIndex=25},t)
local W={}
for X,Y in ipairs{{center=ab(9.5,9.5),size=ab(9,1.5),rotation=45},{center=ab(10.75,13),size=ab(5,1.5),rotation=0},{center=ab(13,10.75),size=ab(1.5,5),rotation=0}}do
aj(W,f(a("Frame",{AnchorPoint=ab(.5,.5),Position=c(Y.center.X,Y.center.Y),Size=c(Y.size.X,Y.size.Y),Rotation=Y.rotation,BackgroundTransparency=.35,BorderSizePixel=0,ZIndex=26},V),{BackgroundColor3="Glyph"}))end
local X
local function Y(Z)
for _,c9 in ipairs(W)do
ac(c9,g.Hover,{BackgroundColor3=Z and e.Accent or e.Glyph,BackgroundTransparency=Z and 0 or.35})end end
V.MouseEnter:Connect(function()
Y(true)end)
V.MouseLeave:Connect(function()
if not X then
Y(false)end end)
V.InputBegan:Connect(function(Z)
if not aK(Z)or l.Customizing then
return end
X=true
Y(true)
local _,c9,da,db=Z.Position,r.Position,r.Size.X.Offset,r.Size.Y.Offset
aR(Z,function(dc)
local dd=s.Scale
local de=aW()
local df=dc-_
local dg=ae(da+df.X/dd,aa.MinWindow.X,ad(aa.MinWindow.X,de.X*aa.ViewportFill/dd))
local dh=ae(db+df.Y/dd,aa.MinWindow.Y,ad(aa.MinWindow.Y,de.Y*aa.ViewportFill/dd))
r.Size=c(dg,dh)
r.Position=l.KeepInReach(d(c9.X.Scale,c9.X.Offset+(dg-da)*dd/2,c9.Y.Scale,c9.Y.Offset+(dh-db)*dd/2),dd)end,function()
X=false
Y(false)end)end)
local function Z(_)
local c9,da=aW(),r.Size
return(aa.HeaderReserve+aa.Grip-da.X.Offset)*_,c9.X-(aa.SidebarInset+8+aa.Grip)*_,n and 6 or ae(c9.Y-da.Y.Offset*_,0,cz()),c9.Y-(K.Position.Y.Offset+30)*_ end
local function _(c9,da)
local db=aW()
return c9.X.Scale*db.X+c9.X.Offset-r.Size.X.Offset*da/2,c9.Y.Scale*db.Y+c9.Y.Offset-r.Size.Y.Offset*da/2 end
function l.KeepInReach(c9,da)
local db,dc=_(c9,da)
local dd,de,df,dg=Z(da)
return c9+c(ad(dd,ai(db,de))-db,ad(df,ai(dc,dg))-dc)end
local c9={Whole=true,x=0,y=0,vx=0,vy=0}
local function da(db,dc,dd)
c9.x,c9.y,c9.vx,c9.vy=r.Position.X.Offset,r.Position.Y.Offset,dc.X,dc.Y
c9.to,c9.stiffness,c9.seen=db,dd,r.Position
ak.Wake(c9)end
function c9:Step(db)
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
local dg=_(r.Position,s.Scale)
local dh,di=Z(s.Scale)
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
if not aK(df)or l.Customizing then
return end
if l.Shape=="up"then
return l.PullSheet(df)end
if l.GoingHome then
l.GoingHome:Cancel()end
c9.seen=nil
local dg,dh=df.Position,r.Position
local di,dj=_(dh,s.Scale)
local dk,dl,dm,dn=Z(s.Scale)
dm,dn=ai(dm,dj)-dj,ad(dn,dj)-dj
local dp=false
aR(df,function(dq)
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
c9.seen=nil
local dh=l.RestAt or r.Position
local di,dj=dg.Position.Y-r.Position.Y.Offset+dh.Y.Offset,0
aR(dg,function(dk)
dj=dk.Y-di
r.Position=dh+c(0,dj>0 and dj or-db(-dj,10))end,function(dk)
if dk.Y>-200 and(dj>90 or dj>12 and dk.Y>700)then
l.AfterPour=function()
r.Position=dh end
h:Toggle(false)elseif dj~=0 then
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
O.Position,O.Size=d(0,6,1,-dk-8),d(1,-12,0,dk+4)
O.ScrollingDirection=Enum.ScrollingDirection.X
Q.Position,Q.Size=d(0,6,1,-dk-6),d(1,-12,0,dk)
R.Position,R.Size=c(0,8),d(1,0,1,-dk-18)
if not df then
df=f(a("Frame",{Name="Grabber",AnchorPoint=ab(.5,0),Position=d(.5,0,0,6),Size=c(34,4),BackgroundTransparency=.5,BorderSizePixel=0,ZIndex=22},t),{BackgroundColor3="Rim"})
al(df,2)end else
local dk=bo.TopbarInset
local dl,dm=(dg.X-r.Size.X.Offset*de)/2,6
local dn=if dk.Min.X>dl+20 then ad(0,(dk.Max.Y-dm)/de-8)else 0
local dp=aa.BrandHeight+2+dn
K.Position=c(aa.SidebarInset+6,12+dn)
O.Position,O.Size=c(8,dp-aa.SidebarPad),d(0,aa.SidebarWidth-8,1,-dp-8+aa.SidebarPad)
O.ScrollingDirection=Enum.ScrollingDirection.Y
Q.Position,Q.Size=c(8,8),d(0,aa.SidebarWidth-8,1,-16)
R.Position,R.Size=c(aa.SidebarWidth,0),d(1,-aa.SidebarWidth,1,0)
dj=ad(0,math.ceil((dk.Min.X-dl)/de)-aa.SidebarWidth-aa.PagePadding)end
l.TitleIndent=dj
if df then
df.Visible=dh end
for dk,dl in ipairs{l.MinimizeButton,l.CustomizeButton,l.SearchButton}do
dl.Position=d(1,dl.Position.X.Offset,0,dh and 14 or 6)end
l.HeaderKey.Position=d(1,-10,0,dh and 17 or 9)
if l.ArrangeTabs then
l.ArrangeTabs()end end
local dg=f(a("Frame",{Name="HeaderKey",AnchorPoint=ab(1,0),Position=d(1,-aa.PagePadding,0,15),Size=c(aa.HeaderButtons*aa.HeaderButton,30),BackgroundTransparency=.88,BorderSizePixel=0,ZIndex=19},t),{BackgroundColor3="LensTint"})
al(dg,10)
f(a("UIStroke",{Transparency=.7},dg),{Color="Rim"})
for dh=1,aa.HeaderButtons-1 do
f(a("Frame",{Name="Split",Position=d(dh/aa.HeaderButtons,0,0,8),Size=d(0,1,1,-16),BackgroundTransparency=.8,BorderSizePixel=0,ZIndex=20},dg),{BackgroundColor3="Rim"})end
l.HeaderKey=dg
local dh=cb(t,"Minimize",0)
local di=f(a("Frame",{Name="Bar",AnchorPoint=ab(.5,.5),Position=ag(.5,.5),Size=c(11,2),BorderSizePixel=0,ZIndex=21},dh),{BackgroundColor3="TextPrimary"})
al(di,1)
dh.MouseEnter:Connect(function()
ac(di,g.Hover,{Size=c(13,2)})end)
dh.MouseLeave:Connect(function()
ac(di,g.Leave,{Size=c(11,2)})end)
dh.MouseButton1Click:Connect(function()
h:Toggle(false)end)
local dj=cb(t,"Customize",1)
c7(dj,21)
dj.MouseButton1Click:Connect(function()
h:OpenCustomize()end)
local dk=cb(t,"Search",2)
local dl=aM(dk,"search",nil,15,21)
if dl then
dl.Position=ag(.5,.5)
f(dl,{ImageColor3="TextPrimary"})end
l.MinimizeButton,l.CustomizeButton,l.SearchButton=dh,dj,dk
function l:OnThemeChanged()end
setmetatable(self,{__index=function(dm,dn)
if dn~="KeybindFrame"or dm.Unloaded then
return nil end
dm.KeybindFrame=cM(q)
return rawget(dm,"KeybindFrame")end})
function l:FitScale()
if n then
return de*h.DPIScale end
local dm=aW()
local dn=r.Size
local dp=ai(1,dm.X*aa.ViewportFill/dn.X.Offset,dm.Y*aa.ViewportFill/dn.Y.Offset)
return ad(.4,dp)*h.DPIScale end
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
br,bs=nil,nil
b5(q)
l.Arrange()
local function dm()
br,bs=nil,nil
k:_rescale()end
local dn=bp.CurrentCamera
if dn then
h:GiveSignal(dn:GetPropertyChangedSignal"ViewportSize":Connect(function()
dm()
if l.OnViewportChanged then
l.OnViewportChanged()end end))end
h:GiveSignal(q:GetPropertyChangedSignal"AbsoluteSize":Connect(dm))
if n then
h:GiveSignal(bo:GetPropertyChangedSignal"TopbarInset":Connect(dm))end
h:GiveSignal(aF.InputBegan:Connect(function(dp)
if not h.PlayerActed and r.Visible and aK(dp)then
local dq,dr,ds=dp.Position,r.AbsolutePosition,r.AbsoluteSize
h.PlayerActed=dq.X>=dr.X and dq.Y>=dr.Y and dq.X<=dr.X+ds.X and dq.Y<=dr.Y+ds.Y end
if aF:GetFocusedTextBox()then
return end
if dp.KeyCode==Enum.KeyCode.F and aF:IsKeyDown(Enum.KeyCode.LeftControl)then
l:OpenSearch()end
local dq=cX(h.ToggleKeybind)
if dq and dp.KeyCode==dq and not l.Listening then
h:Toggle()end end))
function k:SetCornerRadius(dp)
h.CornerRadius=dp
u.Corner.CornerRadius=ap(0,dp)
u.Specular.Size=d(1,-dp*4,0,1)
u.Edge.SliceScale=ad(dp,1)/aa.SliceBaseRadius
w.CornerRadius=ap(0,dp)
if l.Customizing then
l.Customizing.Corner(dp)end end
function k:SetFooter(dp)
T.Text=dp
U()end
function k:SetTitle(dp)
M.Text=dp
l.RetitlePill(dp)end
function k:SetAlwaysOnTop(dp)
k.AlwaysOnTop=dp
q.DisplayOrder=dp and 1000 or 100 end
k._W=l
k.Holder=r
k.Main=t
function k:ShowSetup(dp)
if dp then
dp()else
h:Toggle(true)end end
if i.AutoShow then
h:Toggle(true)end
return k end
cO=function(i)
local j,k,l,m,n=i.Window,i.Sidebar,i.Content,i.DragLayer,i.Scale
local o=aa.SidebarPad
local p=aa.SidebarWidth-8-o*2
local q
local function r(s,t)
local u={}
for v,w in ipairs(s)do
if w~=t then
aj(u,w)end end
return u end
local function s()
return 1-(1-ca())*.6 end
local t=a("Frame",{Name="Indicator",BackgroundTransparency=1,Size=d(1,0,0,aa.TabHeight),Visible=false,ZIndex=6},k)
local u=bb(t,aa.TabRadius,6,true)
bx(u,7,28,28).Position=d(0,aa.RailX,.5,0)
local v=b.Grain(u,7,78,30,424,aN(0,1,.3,.9,1,.3),{ImageColor3="Accent",ImageTransparency=function()
return b.Faint(.25)end})
if v then
v.AnchorPoint=ab(1,.5)
v.Position=d(1,i.Phone and-6 or-30,.5,0)end
local w=bl(t,u,bK.TabLens)
w:SetTarget(function()
local x=j.ActiveTab
if not x then
return 0 end
return if q and q.tab==x then x.SlotY else x.Entry.Position.Y.Offset end)
local x,y,z
local function A()
if z then
return end
local B=a("Frame",{Name="DropSlot",BackgroundTransparency=1,Size=d(1,0,0,aa.TabHeight),ZIndex=5},k)
x=f(a("Frame",{AnchorPoint=ab(.5,.5),Position=ag(.5,.5),Size=ag(1,1),BackgroundTransparency=1,BorderSizePixel=0,ZIndex=5},B),{BackgroundColor3="LensTint"})
al(x,aa.TabRadius)
y=f(a("UIStroke",{Transparency=1},x),{Color="Rim"})
z=bl(B,x,bK.Slot)
z:SetTarget(function()
return q and q.tab.SlotY or 0 end)end
local function B(C)
if not C.Open or#C.Sections==0 then
return 0 end
return aa.DrawerPadTop+#C.Sections*aa.SubHeight+aa.DrawerPadBottom end
local function C(D)
return aa.DrawerPadTop+(D-1)*aa.SubHeight+(aa.SubHeight-aa.BeadHeight)/2 end
local function D(E)
local F={Whole=true,at=0,speed=0,to=0,drawer=0,pace=0,drawerTo=0}
function F:Step(G)
if q and q.tab==E then
return false end
self.at,self.speed=ak.Solve(self.at,self.speed,self.to,at.Move,1,G)
self.drawer,self.pace=ak.Solve(self.drawer,self.pace,self.drawerTo,260,1,G)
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
G(E.Entry,"Size",d(1,0,0,aa.TabHeight+I))end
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
F=bx(k,5,44,27)end
F.Visible=true
local N={Position=c(af((M-.5)*G),19)}
if I then
ac(F,g.Move,N)else
F.Position=N.Position end
if q then
return end
local O={CanvasPosition=ab(ae((M-.5)*G-K/2,0,ad(0,L*G-K))*n.Scale,0)}
if I then
ac(k,g.Move,O)else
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
L+=aa.TabHeight+P+aa.TabGap end
local M=ad(0,L-aa.TabGap)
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
ac(O,g.Hover,{[P]=Q})end end
N(K.Label,"TextColor3",M and e.TextPrimary or e.TextSecondary)
K.Label.FontFace=M and aw.Bold or aw.Medium
N(K.Mark,K.MarkColor,M and aC()or e.Glyph)
if K.MarkTile then
N(K.MarkTile,"BackgroundTransparency",M and 1 or.9)end
for O,P in ipairs(K.ChevronParts)do
N(P,K.ChevronColor,M and e.TextSecondary or e.TextMuted)end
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
Q.Position=c(aa.LabelX+8,0)
as(.06+O*.035,function()
if M.EffectToken~=N then
return end
ac(Q,g.Enter,{TextTransparency=0,Position=c(aa.LabelX,0)})end)end
M.BeadBody.BackgroundTransparency=1
as(.14,function()
if M.EffectToken~=N then
return end
ac(M.BeadBody,g.Enter,{BackgroundTransparency=s()})end)end
local function M(N)
N.EffectToken+=1
N.Fold(false)
if not N.Bead then
return end
ac(N.BeadBody,g.Exit,{BackgroundTransparency=1})
for O,P in ipairs(N.Sections)do
ac(P.Label,g.Exit,{TextTransparency=1,Position=c(aa.LabelX,0)})end end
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
self.at,self.speed=ak.Solve(self.at,self.speed,0,at.Move,1,P)
self.lag,self.lagSpeed=ak.Solve(self.lag,self.lagSpeed,0,at.Glide,1,P)
if ah(self.at)>.4 or self.lag>.01 or ah(self.speed)>8 then
return true end
self.at,self.speed,self.lag,self.lagSpeed=0,0,0,0
return false end
function N:Place(P,Q,R,S)
P.Page.Position=self.flat and c(Q,0)or c(0,Q)
if self.flat or i.Phone or not P.Left or not R then
return end
P.Left.Position,P.Right.Position=c(0,R),d(.5,aa.ColumnGap/2,0,S)end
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
ac(T.Label,g.Hover,{TextColor3=e.TextMuted})end
Q.Bead:SetTarget(C(R.Index))
if S then
R.Label.TextColor3=e.TextPrimary
Q.Bead:Snap()else
ac(R.Label,g.Hover,{TextColor3=e.TextPrimary})end end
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
ac(x,T and g.Enter or g.Exit,{BackgroundTransparency=T and.94 or 1})
ac(y,T and g.Enter or g.Exit,{Transparency=T and.55 or 1})end
local function T(U,V)
local W=0
for X,Y in ipairs(V)do
local Z=if i.Shape=="up"then G else aa.TabHeight+aa.TabGap+B(Y)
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
self.x,self.vx=ak.Solve(self.x,self.vx,Z.X,at.Move,1,V)
self.y,self.vy=ak.Solve(self.y,self.vy,Z.Y,at.Move,1,V)
if ah(Z.X-self.x)+ah(Z.Y-self.y)>.4 or ah(self.vx)+ah(self.vy)>8 then
return true end
W.releasing()
return false end
self.x,self.y=W.start.X+W.dx,W.start.Y+W.dy
local Z=k.Position
local _=Y and i.Holder.Size.X.Offset+k.Size.X.Offset or i.Holder.Size.Y.Offset+k.Size.Y.Offset
_-=o*2
local c9=(Y and self.x-Z.X.Offset or self.y-Z.Y.Offset)-o
local da,db=Y and G or aa.TabHeight,ad(0,(E or 0)-_)
local dc=if c9<16 then c9-16 elseif c9+da>_-16 then c9+da-_+16 else 0
local dd=Q()
local de=ae(dd+ae(dc*12,-520,520)*V,0,db)
local df=dc~=0 and ah(de-dd)>.01
if df then
k.CanvasPosition=(Y and ab(de,0)or ab(0,de))*n.Scale end
local dg=Y and ah(W.dy)>90 or not Y and self.x-Z.X.Offset>p*.75
local dh=r(W.first,X)
local di=dg and W.slot0 or T(c9+de,dh)
if di~=W.slot then
W.slot=di
aj(dh,di,X)
W.order=dh
I(true,dh)
ar"Tick"end
return df end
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
W.Entry.Size=c(_,X and k.Size.Y.Offset-o*2 or aa.TabHeight)
W.Drawer.Size=d(1,0,0,0)
W.Entry.Position=c(Z.X+_/2,Z.Y)
W.EntryScale=W.EntryScale or a("UIScale",{Scale=1},W.Entry)
W.LiftShadow=W.LiftShadow or bi(W.Entry,14,1,8)
ac(W.EntryScale,g.Enter,{Scale=aa.LiftScale})
ac(W.LiftShadow,g.Enter,{ImageTransparency=.35})
W.LiftRim=W.LiftRim or f(a("UIStroke",{ApplyStrokeMode=Enum.ApplyStrokeMode.Border,Transparency=1},W.Button),{Color="Rim"})
ac(W.LiftRim,g.Enter,{Transparency=.35})
ac(W.Label,g.Hover,{TextColor3=e.TextPrimary})
ac(W.Mark,g.Hover,{[W.MarkColor]=e.Accent})
W.Button.BackgroundColor3=a8(.3)
ac(W.Button,g.Press,{BackgroundTransparency=.04})
w:SetPressed(false)
k.ScrollingEnabled=false
if not X then
A()
if j.ActiveTab~=W then
S(true)end end
ar"Press"
I(true)
ak.Wake(U)end
local function W(X,Y,Z)
local _=q
if not _ then
return end
local c9=_.tab
if Z then
_.order=_.first
I(true,_.order)end
local function da()
if q~=_ then
return end
q=nil
local db=_.order~=j.Tabs
if db then
db=false
for dc,dd in ipairs(_.order)do
db=db or j.Tabs[dc]~=dd end end
j.Tabs=_.order
c9.Entry.Parent,c9.Entry.AnchorPoint=k,i.Shape=="up"and Vector2.zero or ab(.5,0)
c9.Mover:Fresh()
c9.Mover:Go(c9.SlotY,0)
c9.Mover:Render()
ac(c9.EntryScale,g.Move,{Scale=1})
ac(c9.LiftShadow,g.Move,{ImageTransparency=1})
ac(c9.Button,g.Move,{BackgroundTransparency=1}).Completed:Connect(function()
if not(q and q.tab==c9)then
c9.Button.BackgroundColor3=e.LensTint end end)
ac(c9.LiftRim,g.Move,{Transparency=1})
S(false)
k.ScrollingEnabled=true
if _.wasOpen and j.ActiveTab==c9 and#c9.Sections>0 then
c9.Open=true
L(c9)end
I(not X)
K()
if not db then
return end
local dc=j:GetTabOrder()
if j.OnTabOrderChanged then
return task.spawn(j.OnTabOrderChanged,dc)end
ay.TabOrder[i.Info.Title]=dc
bc()end
if X then
return da()end
if _.releasing then
return end
_.releasing=da
Y=Y/n.Scale
U.vx,U.vy=ae(Y.X,-900,900),ae(Y.Y,-900,900)
ar"ToggleOff"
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
if not h.Unloaded and not j.OnTabOrderChanged and not j.Ordered then
j:_order(Z)end end)end
function j:AddTab(Z,_,c9)
if typeof(Z)=="table"then
_,c9,Z=Z.Icon,Z.Description,Z.Name end
local da=cg(i)
da.Name=Z
local db=setmetatable({Name=Z,Description=c9,Sections={},Open=false,EffectToken=0,SlotY=0,CardOrder=0},da.Meta)
db.Host=da
local function dc()
return j.ActiveTab==db end
local dd=a("Frame",{Name="Tab_"..Z,AnchorPoint=ab(.5,0),BackgroundTransparency=1,Size=d(1,0,0,aa.TabHeight),ZIndex=10},k)
local de=f(a("TextButton",{Name="Button",Text="",AutoButtonColor=false,BackgroundTransparency=1,BorderSizePixel=0,Size=d(1,0,0,aa.TabHeight),ZIndex=10},dd),{BackgroundColor3="LensTint"})
al(de,aa.TabRadius)
local df=de
local function dg()
return dc()and aC()or e.Glyph end
local dh,di=cB(_),nil
if not dh then
di=bm(_,Z)
dh=di and aY()end
if dh then
db.IconImage=f(a("ImageLabel",{Name="Icon",AnchorPoint=ab(.5,.5),Position=d(0,aa.RailX,.5,0),Size=c(aa.IconSize+2,aa.IconSize+2),BackgroundTransparency=1,Image=dh,ImageRectOffset=di or Vector2.zero,ImageRectSize=di and ab(aG,aG)or Vector2.zero,ScaleType=Enum.ScaleType.Fit,ZIndex=11},de),{ImageColor3=dg})
db.Mark,db.MarkColor=db.IconImage,"ImageColor3"else
db.MarkTile=f(a("Frame",{Name="Icon",AnchorPoint=ab(.5,.5),Position=d(0,aa.RailX,.5,0),Size=c(22,22),BorderSizePixel=0,ZIndex=11},de),{BackgroundColor3="LensTint",BackgroundTransparency=function()
return dc()and 1 or.9 end})
al(db.MarkTile,7)
db.Mark,db.MarkColor=f(ao(db.MarkTile,{Text=b.Initial(Z),TextSize=12,TextXAlignment=an.Center,TextTruncate=Enum.TextTruncate.None,Size=ag(1,1),ZIndex=12},true),{TextColor3=dg}),"TextColor3"end
db.Label=f(ao(de,{Name="Label",Text=Z,TextSize=14,Position=c(aa.LabelX,0),Size=d(1,-(aa.LabelX+28),1,0),ZIndex=11}),{TextColor3=function()
return dc()and e.TextPrimary or e.TextSecondary end,FontFace=function()
return dc()and aw.Bold or aw.Medium end})
db.Fold,db.Chevron,db.ChevronParts,db.ChevronColor=bV(de,11,function()
return dc()and e.TextSecondary or e.TextMuted end)
db.Chevron.Visible=false
local dj=a("Frame",{Name="Drawer",BackgroundTransparency=1,ClipsDescendants=true,Position=c(0,aa.TabHeight),Size=d(1,0,0,0),ZIndex=10},dd)
db.Entry,db.Button,db.Hover,db.Drawer=dd,de,df,dj
local dk,dl,dm,dn
local dp=0
if i.Phone then
c9=nil end
da:Mount(function()
dk=a("Frame",{Name="Page_"..Z,BackgroundTransparency=1,Size=ag(1,1),Visible=j.ActiveTab==db,ZIndex=5})
local dq=a("Frame",{Name="Header",BackgroundTransparency=1,Active=true,Size=d(1,0,0,aa.PageHeaderHeight),ZIndex=5},dk)
i:BindDrag(dq)
db.PageTitle=f(ao(dq,{Name="Title",Text=Z,TextSize=20,Position=c(aa.PagePadding+4,c9 and 9 or 0),Size=d(1,-(aa.PagePadding+aa.HeaderReserve),0,c9 and 24 or aa.PageHeaderHeight),ZIndex=6}),{TextColor3="TextPrimary"})
if i.Phone then
i.PlaceTitle(db)end
if c9 then
f(ao(dq,{Text=c9,FontFace=av,TextSize=12,Position=c(aa.PagePadding+4,33),Size=d(1,-(aa.PagePadding+aa.HeaderReserve),0,16),ZIndex=6}),{TextColor3="TextMuted"})end
dl=a("ScrollingFrame",{Name="Scroller",BackgroundTransparency=1,BorderSizePixel=0,Position=c(0,aa.PageHeaderHeight),Size=d(1,-4,1,-aa.PageHeaderHeight),CanvasSize=d(),AutomaticCanvasSize=Enum.AutomaticSize.Y,ScrollBarThickness=3,ScrollBarImageTransparency=.6,ScrollingDirection=Enum.ScrollingDirection.Y,ZIndex=5},dk)
f(dl,{ScrollBarImageColor3="Glyph"})
a("UIPadding",{PaddingTop=ap(0,2),PaddingBottom=ap(0,i.Phone and aa.PagePadding or 2),PaddingLeft=ap(0,aa.PagePadding),PaddingRight=ap(0,aa.PagePadding-4)},dl)
a("UIListLayout",{Padding=ap(0,aa.ColumnGap),SortOrder=Enum.SortOrder.LayoutOrder},dl)
local dr=a("Frame",{Name="Columns",BackgroundTransparency=1,Size=d(1,0,0,0),AutomaticSize=Enum.AutomaticSize.Y,LayoutOrder=2},dl)
local function ds(dt)
local du=a("Frame",{Name=dt,BackgroundTransparency=1,Position=d(dt=="Left"and 0 or.5,dt=="Left"and 0 or aa.ColumnGap/2,0,0),Size=d(.5,-aa.ColumnGap/2,0,0),AutomaticSize=Enum.AutomaticSize.Y},dr)
a("UIListLayout",{Padding=ap(0,aa.ColumnGap),SortOrder=Enum.SortOrder.LayoutOrder},du)
return du end
dm,dn=ds"Left",ds"Right"
db.Columns,db.Left,db.Right=dr,dm,dn
if i.Phone then
i.ArrangeColumns(db)end
db.Page,db.Scroller=dk,dl
dl:GetPropertyChangedSignal"CanvasPosition":Connect(function()
if os.clock()<dp or#db.Sections==0 then
return end
local dt,du=dl.AbsolutePosition.Y,n.Scale
local dv=db.Sections[1]
local dw=dv.Box.Card.AbsolutePosition.Y
for dx,dy in ipairs(db.Sections)do
local dz=if dy==db.Sections[1]then dw else dy.Box.Card.AbsolutePosition.Y
if(dz-dt)/du<=48 and dz>=dw then
dv,dw=dy,dz end end
P(db,dv,false)end)end)
da.Attach=function()
dk.Parent=l end
local function dq(dr)
local ds=dr.Box.Card.AbsolutePosition.Y-dl.AbsolutePosition.Y+dl.CanvasPosition.Y-2*n.Scale
local dt=ad(0,dl.AbsoluteCanvasSize.Y-dl.AbsoluteSize.Y)
dp=os.clock()+g.Move.Time+.05
ac(dl,g.Move,{CanvasPosition=ab(0,ae(ds,0,dt))})end
function db:_reveal(dr,ds)
if not dr or not dl then
return end
local dt,du=dr.AbsolutePosition.Y-dl.AbsolutePosition.Y,dl.AbsoluteSize.Y
local dv=ad(0,dl.AbsoluteCanvasSize.Y-du)
if dt<0 or dt+dr.AbsoluteSize.Y>du then
ac(dl,g.Move,{CanvasPosition=ab(0,ae(dl.CanvasPosition.Y+dt-du*.3,0,dv))})end
if not ds then
return end
local dw=a("Frame",{Name="Mark",BackgroundTransparency=1,Position=c(-6,-3),Size=d(1,12,1,6),ZIndex=9},dr)
al(dw,8)
local dx=f(a("UIStroke",{Thickness=1.5,Transparency=1},dw),{Color="Accent"})
ac(dx,g.Enter,{Transparency=.1})
as(1.2,function()
ac(dx,g.Move,{Transparency=1})end)
as(1.2+g.Move.Time,function()
dw:Destroy()end)end
function db:Show()
if q then
return end
i:ClosePopup()
i:HideTooltip()
if j.ActiveTab==db then
if#db.Sections>0 and not i.Phone then
db.Open=not db.Open
if db.Open then
L(db)else
M(db)end
I(true)end
return end
local dr=j.ActiveTab
az.Release()
if dr and dr.Host.Built then
dr.Tall=aa.PageHeaderHeight+dr.Scroller.AbsoluteCanvasSize.Y/n.Scale+10 end
da.Scope.hidden=false
da:Build()
cV(da.Scope)
da:CatchUp()
j.ActiveTab=db
ar"Tab"
for ds,dt in ipairs(j.Tabs)do
if dt~=db and dt.Open then
dt.Open=false
M(dt)end end
if dr then
dr.Host.Scope.hidden=true end
dk.Visible=true
O(dr and dr.Host.Built and dr or nil,db,dr and table.find(j.Tabs,db)<table.find(j.Tabs,dr)and-1 or 1)
if#db.Sections>0 and not i.Phone then
db.Open=true
L(db)end
I(true)
if dr then
J(dr)end
J(db)end
de.MouseEnter:Connect(function()
if j.ActiveTab~=db and not q then
ac(df,g.Hover,{BackgroundTransparency=.94})
ac(db.Label,g.Hover,{TextColor3=e.TextPrimary})end end)
de.MouseLeave:Connect(function()
if q and q.tab==db then
return end
ac(df,g.Leave,{BackgroundTransparency=1})
if j.ActiveTab~=db then
ac(db.Label,g.Leave,{TextColor3=e.TextSecondary})end
w:SetPressed(false)end)
de.MouseButton1Down:Connect(function()
if j.ActiveTab==db and not q then
w:SetPressed(true)end
da:Build()end)
de.MouseButton1Up:Connect(function()
w:SetPressed(false)end)
de.MouseButton1Click:Connect(function()
if db.SuppressClick then
db.SuppressClick=false
return end
db:Show()end)
de.InputBegan:Connect(function(dr)
if not aK(dr)or q then
return end
db.SuppressClick=false
local ds,dt=dr.UserInputType==Enum.UserInputType.Touch,dr.Position
local du,dv,dw=false,false,nil
local function dx()
if q or dv or h.Unloaded or#j.Tabs<2 then
return end
du,db.SuppressClick=true,true
V(db)end
if ds then
dw=as(aa.DragHold,dx)end
aR(dr,function(dy)
local dz=dy-dt
if not du and not dv and dz.Magnitude>=aa.DragSlop then
if ds then
dv=true else
dx()end end
if not du or not q or q.releasing then
return end
q.dx,q.dy=dz.X/n.Scale,dz.Y/n.Scale
ak.Wake(U)end,function(dy,dz)
if dw then
pcall(task.cancel,dw)end
if not du or not q then
return end
local dA=q.slot==q.slot0 and os.clock()-q.began<.25
W(dA,dy,dz)
if dA and not dz then
db:Show()end end)end)
local function dr(ds)
local dt=a("TextButton",{Name="Sub_"..ds.Name,Text="",AutoButtonColor=false,BackgroundTransparency=1,Position=c(0,aa.DrawerPadTop+(ds.Index-1)*aa.SubHeight),Size=d(1,0,0,aa.SubHeight),ZIndex=11},dj)
ds.Label=f(ao(dt,{Name="Label",Text=ds.Title,FontFace=av,TextSize=13,TextTransparency=db.Open and 0 or 1,Position=c(aa.LabelX,0),Size=d(1,-(aa.LabelX+8),1,0),ZIndex=12}),{TextColor3=function()
return db.ActiveSection==ds and e.TextPrimary or e.TextMuted end})
dt.MouseEnter:Connect(function()
if db.ActiveSection~=ds then
ac(ds.Label,g.Hover,{TextColor3=e.TextSecondary})end end)
dt.MouseLeave:Connect(function()
if db.ActiveSection~=ds then
ac(ds.Label,g.Leave,{TextColor3=e.TextMuted})end end)
dt.MouseButton1Click:Connect(function()
P(db,ds,false)
dq(ds)end)end
local function ds()
local dt=a("Frame",{Name="Bead",BackgroundTransparency=1,Position=c(aa.LabelX-12,0),Size=d(1,12-aa.LabelX,0,aa.BeadHeight),ZIndex=11},dj)
local du=bb(dt,8,11)
f(du,{BackgroundTransparency=function()
return db.Open and s()or 1 end})
return dt,du end
function db.BuildDrawer()
if db.Bead then
return end
local dt,du=ds()
db.BeadBody=du
db.Bead=bl(dt,db.BeadBody,bK.Bead)
for dv,dw in ipairs(db.Sections)do
dr(dw)end
if db.ActiveSection then
db.Bead:SetTarget(C(db.ActiveSection.Index))
db.Bead:Snap()end end
local function dt(du,dv)
local dw=#db.Sections+1
local dx={Name=du,Title=du,Index=dw,Box=dv}
aj(db.Sections,dx)
if dw==1 then
db.Chevron.Visible=not i.Phone end
if not db.ActiveSection then
db.ActiveSection=dx end
if db.Bead then
dr(dx)end
if j.ActiveTab==db and not db.Open and not i.Phone then
db.Open=true
db.BuildDrawer()
db.Fold(true)
db.BeadBody.BackgroundTransparency=s()
for dy,dz in ipairs(db.Sections)do
dz.Label.TextTransparency=0 end end
if i.Shape~="up"then
I(false)end
return dx end
local function du()
db.CardOrder+=1
return db.CardOrder end
function db:AddLeftGroupbox(dv,dw,dx)
local dy=cl(i,da,function()
return dm end,dv,dw,du(),dx)
dt(dv,dy)
return dy end
function db:AddRightGroupbox(dv,dw,dx)
local dy=cl(i,da,function()
return dn end,dv,dw,du(),dx)
dt(dv,dy)
return dy end
local function dv(dw,dx)
local dy=cL(i,da,dw,du())
local dz=dt(dx or"Tabbox",dy)
local dA=dy.AddTab
function dy:AddTab(dB)
local dC=dA(dy,dB)
if not dx then
local dD={}
for dE,dF in ipairs(dy.Tabs)do
aj(dD,dF.Name)end
dz.Title=table.concat(dD," / ")
if dz.Label then
dz.Label.Text=dz.Title end end
return dC end
return dy end
function db:AddLeftTabbox(dw)
return dv(function()
return dm end,dw)end
function db:AddRightTabbox(dw)
return dv(function()
return dn end,dw)end
local dw,dx
local function dy(dz)
local function dA()
return if dw.IsNormal then a9()else e.Warning end
if not dx then
if dz.Visible==false then
return end
local dB=a("Frame",{Name="WarningBox",Size=d(1,0,0,0),AutomaticSize=Enum.AutomaticSize.Y,LayoutOrder=1,Visible=false},dl)
f(bS(dB,aa.CardRadius),{Color=dA,Transparency=function()
return.6 end})
local dC=a("Frame",{BackgroundTransparency=1,Size=d(1,0,0,0),AutomaticSize=Enum.AutomaticSize.Y},dB)
a("UIPadding",{PaddingTop=ap(0,11),PaddingBottom=ap(0,12),PaddingLeft=ap(0,52),PaddingRight=ap(0,14)},dC)
bd(dC,2)
local dD=f(a("Frame",{Name="Tile",BackgroundTransparency=.8,BorderSizePixel=0,Position=c(12,12),Size=c(28,28),ZIndex=3},dB),{BackgroundColor3=dA})
al(dD,8)
dx={Box=dB,Tile=dD}
dx.Title=f(ao(dC,{TextSize=14,Size=d(1,0,0,18),LayoutOrder=1}),{TextColor3="TextPrimary"})
dx.Text=f(ao(dC,{FontFace=av,TextSize=13,RichText=true,TextWrapped=true,TextTruncate=Enum.TextTruncate.None,TextYAlignment=Enum.TextYAlignment.Top,Size=d(1,0,0,0),AutomaticSize=Enum.AutomaticSize.Y,LayoutOrder=2}),{TextColor3="TextSecondary"})end
local dB=if dz.IsNormal then"info"else"triangle-alert"
if dx.Name~=dB then
dx.Name=dB
if dx.Sign then
dx.Sign:Destroy()end
dx.Sign=aM(dx.Tile,dB,nil,17,4)
if dx.Sign then
dx.Sign.Position=ag(.5,.5)
f(dx.Sign,{ImageColor3=dA})else
dx.Sign=f(ao(dx.Tile,{Text=dz.IsNormal and"i"or"!",TextSize=15,TextXAlignment=an.Center,Size=ag(1,1),ZIndex=4}),{TextColor3=dA})end
dx.Tile.BackgroundColor3=dA()
dx.Box:FindFirstChildOfClass"UIStroke".Color=dA()end
dx.Box.Visible=dz.Visible~=false
dx.Title.Text=dz.Title or"Notice"
dx.Text.Text=dz.Text or""end
function db:UpdateWarningBox(dz)
local dA=dw~=nil
dw=b4(dw or{},dz)
dw.Visible=(dz or{}).Visible
if da.Built then
dy(dw)elseif not dA then
da:Mount(function()
dy(dw)end)end end
function db:SelectSection(dz)
for dA,dB in ipairs(db.Sections)do
if dB.Name==dz then
da:Build()
P(db,dB,false)
dq(dB)
return end end end
db.Mover=D(db)
aj(j.Tabs,db)
Y()
if not j.ActiveTab then
j.ActiveTab=db
da.Scope.hidden=false
da:Schedule()
t.Visible=i.Shape~="up"end
if i.Shape=="up"then
i.DressTab(db)end
I(false)
J(db,true)
return db end
function i.DressTab(Z)
local _=i.Shape=="up"
local c9,da=Z.Button:FindFirstChild"Icon",Z.Label
Z.Button.Size=_ and ag(1,1)or d(1,0,0,aa.TabHeight)
if c9 then
c9.Position=_ and d(.5,0,0,19)or d(0,aa.RailX,.5,0)end
a7[da],da.TextSize=nil,_ and 11 or 14
if not _ then
aU(da)end
da.TextXAlignment=_ and an.Center or an.Left
da.Position=_ and c(1,35)or c(aa.LabelX,0)
da.Size=_ and d(1,-2,0,15)or d(1,-(aa.LabelX+20),1,0)
if not _ then
Z.Entry.AnchorPoint=ab(.5,0)end end
function i.ArrangeColumns(Z)
local _=Z.Columns
if not _ then
return end
local c9,da=i.Shape=="up",_:FindFirstChildOfClass"UIListLayout"
if c9 and not da then
a("UIListLayout",{Padding=ap(0,aa.ColumnGap),SortOrder=Enum.SortOrder.LayoutOrder},_)elseif da and not c9 then
da:Destroy()end
for db,dc in ipairs{"Left","Right"}do
local dd=_[dc]
dd.LayoutOrder=db
dd.Size=c9 and ag(1,0)or d(.5,-aa.ColumnGap/2,0,0)
dd.Position=c9 and d()or d(db==1 and 0 or.5,db==1 and 0 or aa.ColumnGap/2,0,0)end end
function i.PlaceTitle(Z)
local _=aa.PagePadding+4+(i.TitleIndent or 0)
Z.PageTitle.Position=c(_,0)
Z.PageTitle.Size=d(1,-(_+aa.HeaderReserve),0,aa.PageHeaderHeight)end
function i.ArrangeTabs()
if q then
i.EndTabDrag()end
local Z=i.Shape=="up"
t.Visible=not Z and j.ActiveTab~=nil
if F then
F.Visible=Z end
for _,c9 in ipairs(j.Tabs)do
i.DressTab(c9)
c9.Mover:Fresh()
if rawget(c9,"Columns")then
i.ArrangeColumns(c9)end
if rawget(c9,"PageTitle")then
i.PlaceTitle(c9)end end
I(false)end
function j:GetTabOrder()
local Z={}
for _,c9 in ipairs(j.Tabs)do
Z[_]=c9.Name end
return Z end
function j:SetTabOrder(Z)
j.Ordered=true
j:_order(Z)end
function j:_order(Z)
if q then
return end
local _,c9,da={},{},{}
for db,dc in ipairs(j.Tabs)do
_[dc.Name]=dc end
for db,dc in ipairs(Z)do
local dd=_[dc]
if dd and not da[dd]then
aj(c9,dd)
da[dd]=true end end
for db,dc in ipairs(j.Tabs)do
if not da[dc]then
aj(c9,dc)end end
j.Tabs=c9
I(true)end end
do
local i={Tuck={Length=62,Depth=9,Radius=5,Join=9},Rest={Length=104,Depth=40,Radius=15,Join=13},ListWidth=188,ListHead=44,ListFoot=42,ListRow=34,ListRadius=18,ListJoin=16,FloatHeight=42,Magnet=72,Catch=30,Pull=74,TuckAfter=4}
local j={Tuck={Length=66,Depth=11,Radius=6,Join=10},Rest={Length=110,Depth=44,Radius=16,Join=14},ListWidth=196,ListHead=46,ListFoot=38,ListRow=44,ListRadius=18,ListJoin=16,FloatHeight=46,Magnet=72,Catch=34,Pull=84,TuckAfter=4}
local k,l,m,n=a2,aX,bk,aL
local o={"Top","Right","Bottom","Left"}
local p=ao
local q=.35
local r=.15
cP=function(s)
local function t(u,v)
return p(u,v,true)end
local u,v,w,x=s.Window,s.Holder,s.Scale,s.Info
local y=x.BubbleText or((x.Title~=""and x.Title)or"Menu")
local z=if h.IsMobile then j else i
local A=false
local B=0
local C
local function D()
local E={mode="Hidden",docked=true,s=0,sGoal=0,sSpeed=0}
local F=a("ScreenGui",{Name="FishyUIPill",ResetOnSpawn=false,IgnoreGuiInset=true,ScreenInsets=Enum.ScreenInsets.None,ClipToDeviceSafeArea=false,ZIndexBehavior=Enum.ZIndexBehavior.Sibling,DisplayOrder=s.ScreenGui.DisplayOrder+1},nil)
local G=a("Frame",{Name="Bubble",BackgroundTransparency=1,Visible=false},F)
local H=bi(G,17,"ShadowTransparency",1)
local I=a("Frame",{Name="Body",BackgroundColor3=aq(1,1,1),BorderSizePixel=0,Size=ag(1,1),ZIndex=2},G)
local J=aD()
local K=al(I,z.Rest.Radius)
f(a("UIGradient",{Rotation=90},I),{Color=bR})
local L=bP(I,z.Rest.Radius,.8,3)
local M=f(a("UIStroke",{Transparency=bu()},I),{Color="Rim"})
local N={}
for O=1,2 do
N[O]=bw(G,3)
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
local _,c9=if Z then au.StrengthColor(U)else e.Glyph,Z and 0 or.65
if W then
ac(Y.Frame,g.Leave,{BackgroundColor3=_,BackgroundTransparency=c9})else
Y.Frame.BackgroundColor3,Y.Frame.BackgroundTransparency=_,c9 end end end
return S,function(W,X)
if W==U and not X then
return end
local Y=U~=nil and not X
U=W
V(Y)end end
local R=a("Frame",{Name="Face",BackgroundTransparency=1,AnchorPoint=ab(.5,.5),Position=ag(.5,.5),Size=ag(1,1),ZIndex=5},P)
local S=bx(R,5,28,28)
local T=f(a("ImageLabel",{Name="Icon",BackgroundTransparency=1,AnchorPoint=ab(.5,.5),Size=c(18,18),ScaleType=Enum.ScaleType.Fit,ZIndex=6},R),{ImageColor3=aC})
local U=f(t(R,{Name="Letter",Text="",TextSize=14,AnchorPoint=ab(.5,.5),Size=c(24,20),TextXAlignment=an.Center,ZIndex=6}),{TextColor3=aC})
local V=a("Frame",{Name="Stats",BackgroundTransparency=1,AnchorPoint=ab(.5,.5),Position=ag(.5,.5),Size=ag(1,1),ZIndex=5},R)
local W,X=Q(V)
local Y=f(t(V,{Name="Ping",Text="--",TextSize=13,AnchorPoint=ab(.5,.5),Size=c(36,16),TextXAlignment=an.Center,TextTruncate=Enum.TextTruncate.None,ZIndex=5}),{TextColor3="TextPrimary"})
local Z=f(t(R,{Name="Label",Text=y,TextSize=14,AnchorPoint=ab(0,.5),Position=d(0,45,.5,0),Size=d(1,-116,0,20),Visible=false,ZIndex=5}),{TextColor3="TextPrimary"})
local _,c9
local function da()
_=ai(180,math.ceil(aE(y,14,Enum.Font.GothamBold)/aQ()*1.06)+4)
c9=45+_+14+11+8+34+8 end
da()
local db=a("Frame",{Name="Sliver",BackgroundTransparency=1,Position=ag(.5,.5),Visible=false,ZIndex=5},P)
local dc={}
local function dd(de,df,dg)
dc[de]={Frame=df,Scale=a("UIScale",{Scale=dg},df),Small=dg,On=false,Token=0}end
dd("Full",R,0)
dd("Stats",V,0)
dd("Tuck",db,0)
local function de(df,dg,dh)
local di=dc[df]
if not di or dg==di.On then
return end
di.On=dg
di.Token+=1
local dj=di.Token
if not G.Visible then
ac(di.Scale,g.Now,{Scale=dg and 1 or di.Small})
di.Frame.Visible=dg elseif not dg then
ac(di.Scale,g.Press,{Scale=di.Small})
as(g.Press.Time,function()
if dj==di.Token then
di.Frame.Visible=false end end)else
as(dh and g.Press.Time or 0,function()
if dj~=di.Token then
return end
di.Frame.Visible=true
ac(di.Scale,g.Enter,{Scale=1})end)end end
local df={}
for dg=1,3 do
df[dg]=a("Frame",{AnchorPoint=ab(.5,.5),BorderSizePixel=0,Size=c(3,3),ZIndex=5},db)
al(df[dg],1)end
local dg=a("TextButton",{Name="Hitbox",Text="",AutoButtonColor=false,BackgroundTransparency=1,ZIndex=6},G)
local function dh()
local di=u.ActiveTab
local dj=di and di.IconImage
J(T,"Visible",dj~=nil)
J(U,"Visible",dj==nil)
if dj then
J(T,"Image",dj.Image)
J(T,"ImageRectOffset",dj.ImageRectOffset)
J(T,"ImageRectSize",dj.ImageRectSize)else
J(U,"Text",b.Initial(di and di.Name or y))end end
local di
local function dj(dk)
local dl=au.Strength(au.Ping)
local dm=au.Ping and tostring(af(au.Ping+.5))or"--"
if E.mode=="Tuck"then
if dl~=E.sliverShown or dk then
E.sliverShown=dl
for dn,dp in ipairs(df)do
dp.BackgroundColor3=if dn<=ad(1,dl)then au.StrengthColor(dl)else e.Glyph
dp.BackgroundTransparency=dn<=ad(1,dl)and 0 or.6 end end
return end
X(dl,dk)
if Y.Text~=dm then
Y.Text=dm end
if di and E.mode=="List"then
di.Refresh(dl,dm,dk)end end
f(db,{BackgroundColor3=function()
task.defer(function()
if not h.Unloaded and G.Visible then
dj(true)end end)
return a9()end})
local dk,dl=ab(1,1),{0,0,0,0}
local function dm()
dk=F.AbsoluteSize
local dn,dp=s.ScreenGui.AbsolutePosition,F.AbsolutePosition
local dq=dp+dk-(dn+s.ScreenGui.AbsoluteSize)
dl={dn.Y-dp.Y-10,dq.X-10,dq.Y-10,dn.X-dp.X-10}
for dr,ds in ipairs(dl)do
dl[dr]=ad(0,ds)end end
local function dn(dp)
return if dp%2==1 then dk.X else dk.Y end
local function dp(dq)
if dq==k then
return 0 end
if dq==l then
return dk.X end
if dq==m then
return dk.X+dk.Y end
return dk.X*2+dk.Y end
local function dq()
return(dk.X+dk.Y)*2 end
local function dr(ds)
ds=ds%dq()
for dt=n,l,-1 do
if ds>=dp(dt)then
return dt,ds-dp(dt)end end
return k,ds end
local function ds(dt)
local du,dv=ae(dt.X,0,dk.X),ae(dt.Y,0,dk.Y)
local dw={dv,dk.X-du,dk.Y-dv,du}
local dx=k
for dy=2,4 do
if dw[dy]<dw[dx]then
dx=dy end end
local dy=({du,dv,dk.X-du,dk.Y-dv})[dx]
return dp(dx)+dy,dw[dx],dx end
local function dt(du,dv)
local dw=dq()
return du+af((dv-du)/dw+.5)*dw end
local function du(dv)
local dw,dx=dr(dv)
local dy=dn(dw)
local dz=z.Rest.Length/2+z.Rest.Join+12
local dA,dB=dz,dy-dz
if h.IsMobile then
if dw==l then
dB=ai(dB,dy*.56)end
if dw==n then
dA=ad(dA,dy*.44)end
if dw==m then
dA,dB=ad(dA,dy*.36),ai(dB,dy*.64)end end
if dA>dB then
dA,dB=dy/2,dy/2 end
return dv+ae(dx,dA,dB)-dx end
local function dv(dw,dx,dy,dz)
if dw==k then
return dx,0,dy,dz end
if dw==l then
return dk.X-dz,dx,dk.X,dy end
if dw==m then
return dk.X-dy,dk.Y-dz,dk.X-dx,dk.Y end
return 0,dk.Y-dy,dz,dk.Y-dx end
local function dw(dx,dy,dz)
local dA,dB=dr(dx)
local dC=dn(dA)
local dD=dB+dy/2-dC
if dD<=0 then
dD=dB+dy/2
if dD>=dy then
return dv(dA,dB-dy/2,dB+dy/2,dz+dl[dA])end
dA=(dA-2)%4+1 end
local dE=ae(dD/dy,0,1)
local dF,dG=dz+(dy-dz)*(1-dE)^1.45,dz+(dy-dz)*dE^1.45
local dH=dA%4+1
local dI,dJ=dF+dl[dH],dG+dl[dA]
if dA==k then
return dk.X-dI,0,dk.X,dJ end
if dA==l then
return dk.X-dJ,dk.Y-dI,dk.X,dk.Y end
if dA==m then
return 0,dk.Y-dJ,dI,dk.Y end
return 0,0,dJ,dI end
local function dx()
local dy=ad(1,#u.Tabs)*z.ListRow
return ai(z.ListHead+dy+z.ListFoot,dk.Y-2*z.ListJoin-16)end
local dy={0,0,0,0}
local dz,dA={0,0,0,0},{0,0,0,0}
local dB,dC,dD=0,0,0
local function dE()
local dF=E.mode
if dF=="Window"then
local dG
dA[1],dA[2],dA[3],dA[4],dG=s.PillWindowRect(F)
dC,dD=h.CornerRadius*dG,0
return end
if not E.docked then
local dG,dH=c9,z.FloatHeight
if dF=="List"then
dG,dH=z.ListWidth,dx()end
local dI=ae(E.at.X,dG/2+6,ad(dG/2+6,dk.X-dG/2-6))
local dJ=ae(E.at.Y,dH/2+6,ad(dH/2+6,dk.Y-dH/2-6))
dA[1],dA[2],dA[3],dA[4]=dI-dG/2,dJ-dH/2,dI+dG/2,dJ+dH/2
dC,dD=dF=="List"and z.ListRadius or z.Rest.Radius,0
return end
local dG,dH=dr(E.s)
if dF=="List"then
local dI=dG%2==1
local dJ,dK=dI and z.ListWidth or dx(),dI and dx()or z.ListWidth
local dL=dJ/2
local dM=dn(dG)
dH=ae(dH,dL+z.ListJoin+4,ad(dL+z.ListJoin+4,dM-dL-z.ListJoin-4))
dA[1],dA[2],dA[3],dA[4]=dv(dG,dH-dL,dH+dL,dK+dl[dG])
dC,dD=z.ListRadius,z.ListJoin
return end
local dI=dF=="Tuck"and z.Tuck or z.Rest
local dJ,dK=dI.Depth,dI.Length
if dF=="Drag"then
dJ+=ae((E.pull or 0)*.42,0,26)elseif dF=="Rest"then
dJ+=(E.near and 4 or 0)-(E.press and 3 or 0)end
dA[1],dA[2],dA[3],dA[4]=dw(E.s,dK,dJ)
local dL=ai(dH,dn(dG)-dH)
local dM=dF=="Drag"and ae(1-dL/(dK*.55),0,1)or 0
E.corner=dM>0
dC,dD=dI.Radius+(dJ*.8-dI.Radius)*dM,dI.Join+9*dM end
local dF
local dG
local function dH(dI)
dE()
local dJ,dK,dL,dM=dA[1],dA[2],dA[3],dA[4]
dI()
dE()
dy[1]+=dA[1]-dJ
dy[2]+=dA[2]-dK
dy[3]+=dA[3]-dL
dy[4]+=dA[4]-dM end
local dI=false
E.Whole=true
function E:Step(dJ)
local dK=false
local dL,dM=self.s-self.sGoal,dF and at.Quick or self.glide or at.Glide
if ah(dL)>.3 or ah(self.sSpeed)>4 then
dH(function()
self.s,self.sSpeed=ak.Solve(self.s,self.sSpeed,self.sGoal,dM,1,dJ)end)
dK=true else
self.s,self.sSpeed=self.sGoal,0
dE()end
if self.corner~=dI then
dI=self.corner
self.Layout()end
local dN=self.mode=="Window"
for dO=1,4 do
local dP=dA[dO]-dy[dO]
if ah(dP)>.15 or ah(dz[dO])>3 then
local dQ=if dO<=2 then dP<0 else dP>0
dy[dO],dz[dO]=ak.Solve(dy[dO],dz[dO],dA[dO],dQ and not dN and at.Quick or at.Move,1,dJ)
dK=true else
dy[dO],dz[dO]=dA[dO],0 end end
if ah(dC-dB)>.1 then
dB+=(dC-dB)*(1-math.exp(-18*dJ))
dK=true else
dB=dC end
for dO,dP in ipairs(N)do
local dQ=dP.want or 0
if ah(dQ-dP.size)>.2 then
dP.size+=(dQ-dP.size)*(1-math.exp(-26*dJ))
dK=true else
dP.size=dQ end end
return dK end
local function dJ(dK,dL,dM,dN,dO,dP,dQ,dR,dS,dT,dU)
local dV=dL*2+(dM and 1 or 0)
if dK.key~=dV then
dK.key,dK.size=dV,0 end
local dW,dX,dY
if dL==k then
dW,dX,dY=dM and dk.X-dP or dN,dM and-dz[3]or dz[1],dQ elseif dL==l then
dW,dX,dY=dM and dk.Y-dQ or dO,dM and-dz[4]or dz[2],dk.X-dN elseif dL==m then
dW,dX,dY=dM and dN or dk.X-dP,dM and dz[1]or-dz[3],dk.Y-dO else
dW,dX,dY=dM and dO or dk.Y-dQ,dM and dz[2]or-dz[4],dP end
dK.want=ae(ai(dD+ae(dX*.03,-5,16),dY-dR,dW),0,40)
if dD==0 then
dK.want=0 end
local dZ=af(ai(dK.size,ad(0,dW))+.5)
dK.Place(J,dL,dM,dZ,ad(dN,0)-dS,ad(dO,0)-dT,ai(dP,dk.X)-dS,ai(dQ,dk.Y)-dT,dU)end
function E:Render()
local dK,dL,dM,dN=af(dy[1]+.5),af(dy[2]+.5),af(dy[3]+.5),af(dy[4]+.5)
dM,dN=ad(dM,dK+4),ad(dN,dL+4)
local dO=self.docked and self.mode~="Window"
local dP={dO and dL<=1,dO and dM>=dk.X-1,dO and dN>=dk.Y-1,dO and dK<=1}
local dQ=af(ai(dB,(dM-dK)/2,(dN-dL)/2)+.5)
local dR=dQ+1
local dS,dT=dP[n]and-dR or dK,dP[k]and-dR or dL
local dU,dV=dP[l]and dk.X+dR or dM,dP[m]and dk.Y+dR or dN
J(G,"Position",c(dS,dT))
J(G,"Size",c(dU-dS,dV-dT))
J(K,"CornerRadius",ap(0,dQ))
J(L,"SliceScale",ad(dQ,1)/aa.SliceBaseRadius)
local dW=ae(dQ*1.3,12,28)
J(H,"SliceScale",dW/aa.GlowRingInset)
J(H,"Size",d(1,dW*2,1,dW*2))
local dX,dY=(dP[n]and dR+dl[n]or 0),(dP[k]and dR+dl[k]or 0)
local dZ,d_=(dP[l]and dR+dl[l]or 0),(dP[m]and dR+dl[m]or 0)
J(P,"Position",c(dX,dY))
J(P,"Size",d(1,-dX-dZ,1,-dY-d_))
local d0={}
for d1=1,4 do
if dP[d1]then
d0[#d0+1]=d1 end end
if#d0==0 or#d0>2 then
for d1,d2 in ipairs(N)do
d2.want=0
J(d2.Clip,"Visible",false)
d2.key=nil end else
local d1,d2=d0[1],d0[2]or d0[1]
if d1==k and d2==n then
d1,d2=d2,d1 end
dJ(N[1],d1,false,dK,dL,dM,dN,dQ,dS,dT,dV-dT)
dJ(N[2],d2,true,dK,dL,dM,dN,dQ,dS,dT,dV-dT)end
if self.opening then
self.opening(dK,dL,dM,dN)end
local d1=dG and self.mode~="Window"and ah(self.s-self.sGoal)<3 and ah(self.sSpeed)<40
for d2=1,4 do
d1=d1 and ah(dy[d2]-dA[d2])<2 end
if d1 then
local d2=dG
dG=nil
task.defer(d2)end end
local function dK()
ak.Wake(E)end
local dL,dM
local function dN(dO)
if dO then
pcall(task.cancel,dO)end end
local function dO(dP,dQ,dR)
if dP.Position==dQ then
return end
if dR and G.Visible then
ac(dP,g.Hover,{Position=dQ})else
ac(dP,g.Now,{Position=dQ})
dP.Position=dQ end end
local function dP()
local dQ=E.mode
local dR,dS,dT=dQ=="List",dQ=="Tuck",not E.docked
local dU=dr(E.s)
local dV=dT or dU%2==1
local dW=dQ=="Drag"and not dT and E.corner
local dX=not dR and not dS and dQ~="Window"
local dY,dZ=dc.Full.On,dc.Stats.On
local d_=dY or dc.Tuck.On or dc.List~=nil and dc.List.On
if dS then
for d0,d1 in ipairs(df)do
J(d1,"Position",d(.5,dV and(d0-2)*7 or 0,.5,dV and 0 or(d0-2)*7))end elseif dX then
J(Z,"Visible",dT)
dh()
local d0,d1,d2
local d3=(z.Rest.Depth-z.Rest.Length)/2
if dW then
d0=ag(.5,.5)elseif dT then
d0,d1,d2=d(0,z.FloatHeight/2,.5,0),d(1,-56,.5,0),d(1,-26,.5,0)elseif dV then
d0,d1,d2=d(.5,d3,.5,0),d(.5,1,.5,0),d(.5,29,.5,0)else
d0,d1,d2=d(.5,0,.5,d3),d(.5,0,.5,5),d(.5,0,.5,29)end
for d4,d5 in ipairs{S,T,U}do
dO(d5,d0,dY)end
if d1 then
dO(W,d1,dY and dZ)
dO(Y,d2,dY and dZ)end
de("Stats",not dW)end
de("Full",dX,d_)
de("Tuck",dS,d_)
de("List",dR,d_)
local d0=dS and(h.IsMobile and 34 or 6)or 0
J(dg,"Position",c(-d0,-d0))
J(dg,"Size",d(1,d0*2,1,d0*2))
J(dg,"Visible",not dR and dQ~="Window")
au.CountFrames("pill",dR)end
E.Layout=dP
local dQ
local function dR()
dN(dL)
dL=as(z.TuckAfter,function()
if not h.Unloaded and E.mode=="Rest"and E.docked and not E.press and not E.near then
dQ"Tuck"end end)end
dQ=function(dS)
E.mode=dS
dP()
dj(true)
if dS=="Rest"then
dR()end
if di and dS~="List"then
di.Watch(false)end
dK()end
E.SetMode=dQ
local dS
local function dT(dU)
return ab(dU.X,dU.Y)-F.AbsolutePosition end
local function dU()
local dV=a("Frame",{Name="List",BackgroundTransparency=1,Visible=false,ZIndex=6},P)
local dW=a("TextButton",{Name="Head",Text="",AutoButtonColor=false,BackgroundTransparency=1,Size=d(1,0,0,z.ListHead),ZIndex=6},dV)
local dX=f(t(dW,{Text=y,TextSize=14,Position=c(18,2),Size=d(1,-52,1,0),ZIndex=7}),{TextColor3="TextPrimary"})
local dY,dZ=cF(dW,7)
dY.Position=d(1,-22,.5,1)
for d_,d0 in ipairs(dZ)do
f(d0,{BackgroundColor3="TextMuted"})end
local d_=a("ScrollingFrame",{Name="Rows",BackgroundTransparency=1,BorderSizePixel=0,ScrollBarThickness=0,ScrollingDirection=Enum.ScrollingDirection.Y,Position=c(0,z.ListHead),Size=d(1,0,1,-z.ListHead-z.ListFoot),CanvasSize=d(),ZIndex=6},dV)
local d0=a("Frame",{Name="Foot",BackgroundTransparency=1,AnchorPoint=ab(0,1),Position=d(0,0,1,-4),Size=d(1,0,0,26),ZIndex=6},dV)
f(a("Frame",{Name="Line",Position=c(18,-5),Size=d(1,-36,0,1),BackgroundTransparency=.86,BorderSizePixel=0,ZIndex=6},d0),{BackgroundColor3="Rim"})
local d1,d2=Q(d0)
d1.Position=d(0,23,.5,0)
local function d3(d4,d5,d6,d7,d8)
return f(t(d0,{TextSize=12,FontFace=d8,AnchorPoint=ab(d5,0),Position=d4,Size=d(0,56,1,0),TextXAlignment=d6,TextTruncate=Enum.TextTruncate.None,ZIndex=7}),{TextColor3=d7})end
local d4=d3(c(35,0),0,an.Left,"TextPrimary",bf)
local d5=d3(d(.5,14,0,0),.5,an.Center,"TextSecondary",av)
local d6=d3(d(1,-18,0,0),1,an.Right,"TextSecondary",av)
local d7={Frame=dV,Title=dX}
function d7.Refresh(d8,d9,ea)
d2(d8,ea)
local eb=au.Clock(os.clock()-au.SessionStart):gsub("^00:","")
for ec,ed in pairs{[d4]=d9.." ms",[d5]=(au.Fps>0 and au.Fps or"--").." fps",[d6]=eb}do
if ec.Text~=ed then
ec.Text=ed end end end
local d8={}
function d7.Fill()
for d9,ea in ipairs(u.Tabs)do
local eb=d8[ea]
if not eb then
eb={}
eb.Button=a("TextButton",{Name="Tab_"..ea.Name,Text="",AutoButtonColor=false,BackgroundTransparency=1,Size=d(1,0,0,z.ListRow),ZIndex=6},d_)
eb.Plate=f(a("Frame",{Position=c(9,1),Size=d(1,-18,1,-3),BorderSizePixel=0,BackgroundTransparency=1,ZIndex=6},eb.Button),{BackgroundColor3="LensTint"})
al(eb.Plate,9)
eb.Tile=bx(eb.Button,6,24,24,7)
eb.Tile.Position=d(0,27,.5,0)
eb.Open=bb(eb.Plate,9,6,true)
local ec=function()
return u.ActiveTab==ea and aC()or e.TextSecondary end
if ea.IconImage then
eb.Glyph=f(a("ImageLabel",{AnchorPoint=ab(.5,.5),Position=d(0,27,.5,0),Size=c(17,17),BackgroundTransparency=1,Image=ea.IconImage.Image,ImageRectOffset=ea.IconImage.ImageRectOffset,ImageRectSize=ea.IconImage.ImageRectSize,ScaleType=Enum.ScaleType.Fit,ZIndex=7},eb.Button),{ImageColor3=ec})else
eb.Mark=f(a("Frame",{AnchorPoint=ab(.5,.5),Position=d(0,27,.5,0),Size=c(22,22),BackgroundTransparency=.9,BorderSizePixel=0,ZIndex=6},eb.Button),{BackgroundColor3="LensTint"})
al(eb.Mark,7)
eb.Glyph=f(t(eb.Button,{Text=b.Initial(ea.Name),TextSize=12,AnchorPoint=ab(.5,.5),Position=d(0,27,.5,0),Size=c(20,20),TextXAlignment=an.Center,ZIndex=7}),{TextColor3=ec})end
eb.Label=f(t(eb.Button,{Text=ea.Name,FontFace=av,TextSize=h.IsMobile and 15 or 13,Position=c(47,0),Size=d(1,-63,1,0),ZIndex=7}),{FontFace=function()
return u.ActiveTab==ea and aw.Bold or aw.Medium end,TextColor3=function()
return u.ActiveTab==ea and e.TextPrimary or e.TextSecondary end})
function eb.Light(ed)
if ed then
ar"Hover"end
if u.ActiveTab==ea then
return end
ac(eb.Plate,ed and g.Hover or g.Leave,{BackgroundTransparency=ed and.92 or 1})end
eb.Button.MouseEnter:Connect(function()
if not dF then
eb.Light(true)end end)
eb.Button.MouseLeave:Connect(function()
if not dF then
eb.Light(false)end end)
function eb.Pick()
ea:Show()
h:Toggle(true)end
eb.Button.MouseButton1Click:Connect(eb.Pick)
d8[ea]=eb end
local ec=u.ActiveTab==ea
eb.Button.Position=c(0,(d9-1)*z.ListRow)
eb.Plate.BackgroundTransparency=1
eb.Open.Visible,eb.Tile.Visible=ec,ec
if eb.Mark then
eb.Mark.Visible=not ec end
eb.Label.FontFace=ec and aw.Bold or aw.Medium
eb.Label.TextColor3=ec and e.TextPrimary or e.TextSecondary
eb.Glyph[ea.IconImage and"ImageColor3"or"TextColor3"]=ec and aC()or e.TextSecondary end
d_.CanvasSize=c(0,#u.Tabs*z.ListRow)end
dW.InputBegan:Connect(function(d9)
dS(d9)end)
d0.InputBegan:Connect(function(d9)
dS(d9)end)
dW.MouseButton1Click:Connect(function()
if not E.carried then
h:Toggle(true)end end)
local d9
function d7.Point(ea)
local eb=ea+F.AbsolutePosition-d_.AbsolutePosition
local ec=eb.X>0 and eb.Y>0 and eb.X<d_.AbsoluteSize.X and eb.Y<d_.AbsoluteSize.Y
local ed=ec and u.Tabs[af((eb.Y+d_.CanvasPosition.Y)/z.ListRow)+1]
local ee=ed and d8[ed]or nil
if ee==d9 then
return end
if d9 then
d9.Light(false)end
if ee then
ee.Light(true)end
d9=ee end
function d7.LetGo()
local ea=d9
if ea then
ea.Light(false)
d9=nil
ea.Pick()end end
local ea
function d7.Watch(eb)
if ea then
ea:Disconnect()end
ea=eb and aF.InputBegan:Connect(function(ec)
if not aK(ec)and ec.UserInputType~=Enum.UserInputType.MouseButton2 or dF or E.mode~="List"then
return end
local ed=dT(ec.Position)
if ed.X<dA[1]or ed.X>dA[3]or ed.Y<dA[2]or ed.Y>dA[4]then
dQ"Rest"end end)or nil end
return d7 end
function E.OpenList()
if E.mode=="List"or E.mode=="Window"or E.mode=="Hidden"then
return end
if not di then
di=dU()
dd("List",di.Frame,.94)end
di.Fill()
local dV=dr(E.s)
local dW=di.Frame
dW.Size=c(z.ListWidth,dx())
local dX=not E.docked or dV%2==1
dW.AnchorPoint=ab(if dV==n and E.docked then 1 elseif dX then.5 else 0,if dV==k and E.docked then 1 elseif dX and E.docked then 0 else.5)
dW.Position=ag(dW.AnchorPoint.X,dW.AnchorPoint.Y)
dN(dL)
E.near,dG=false,nil
ar"Open"
dQ"List"
task.defer(function()
if E.mode=="List"then
di.Watch(true)end end)end
local function dV()
return ab((dy[1]+dy[3])/2,(dy[2]+dy[4])/2)end
local function dW()
local dX,dY=dr(E.sGoal)
ay.Pill=if E.docked then string.format("%s:%.4f",o[dX],dY/dn(dX))else string.format("Float:%.4f:%.4f",E.at.X/dk.X,E.at.Y/dk.Y)
bc()end
local dX={ab(1,0),ab(0,1),ab(-1,0),ab(0,-1)}
local function dY(dZ,d_)
E.docked,E.pull,E.sSpeed=dZ,0,0
if dZ then
E.s,E.sGoal=d_,d_ end
ar"Tick"
dQ"Drag"end
local function dZ(d_)
if E.docked then
local d0,d1,d2=ds(d_)
if d1-z.Rest.Depth/2>z.Pull then
E.at=d_-dF.grab
dY(false)
return end
local d3=dt(d0-dF.lead,E.s)
local d4=dF.side~=d2
dF.side=d2
dH(function()
E.pull=ad(0,d1-z.Rest.Depth/2)
if not d4 then
E.s+=d3-E.sGoal end
E.sGoal=d3 end)else
if dF.side then
dH(function()
E.at=d_-dF.grab end)else
E.at=d_-dF.grab end
dF.side=dF.side or k
local d0,d1,d2=ds(d_)
if d1<z.Catch then
dF.lead,dF.side=0,d2
dY(true,d0)
return end end
dK()end
local function d_(d0)
if E.docked then
dH(function()
E.pull=0 end)
local d1=dX[dr(E.s)]:Dot(d0)
local d2=du(E.s+ae(d1*r,-520,520))
local d3=d2-E.s
E.glide=at.Glide
E.sSpeed,E.sGoal=0,d2
if d3*d1>0 then
local d4=ae(ah(d1/d3),1/r,math.sqrt(at.Move))
E.glide,E.sSpeed=d4*d4,ae(d1,-ah(d4*d3),ah(d4*d3))end
ar"ToggleOff"else
local d1=d0*r
if d1.Magnitude>260 then
d1=d1.Unit*260 end
E.at+=d1
dE()
E.at=ab((dA[1]+dA[3])/2,(dA[2]+dA[4])/2)
for d2=1,4 do
dz[d2]=d2%2==1 and d0.X or d0.Y end
local d2={dA[2],dk.X-dA[3],dk.Y-dA[4],dA[1]}
local d3=k
for d4=2,4 do
if d2[d4]<d2[d3]then
d3=d4 end end
if d2[d3]<z.Magnet then
local d4=({E.at.X,E.at.Y,dk.X-E.at.X,dk.Y-E.at.Y})[d3]
dY(true,du(dp(d3)+ae(d4,1,dn(d3)-1)))end end
dW()
dP()
dG=function()
if E.mode=="Drag"and not dF then
dQ"Rest"end end
dK()end
dS=function(d0)
if dF or E.mode=="Window"or E.mode=="Hidden"then
return end
local d1=E.mode=="List"
if d0.UserInputType==Enum.UserInputType.MouseButton2 and not d1 then
return E.OpenList()end
if not aK(d0)then
return end
local d2=d0.UserInputType==Enum.UserInputType.Touch
local d3=dT(d0.Position)
dF={moved=false}
local d4=dF
E.press,E.carried=dF,false
E.sGoal,E.sSpeed=E.s,0
dK()
dN(dM)
if not d1 then
dM=as(q,function()
if dF~=d4 or d4.moved or h.Unloaded then
return end
E.OpenList()
d4.list=E.mode=="List"end)end
aR(d0,function(d5)
if dF~=d4 or E.mode=="Window"or E.mode=="Hidden"then
return end
local d6=dT(d5)
if d4.list then
d4.moved=d4.moved or(d6-d3).Magnitude>10
if d4.moved then
di.Point(d6)end
return end
if not d4.moved then
if(d6-d3).Magnitude<(d2 and 10 or aa.TapSlop)then
return end
d4.moved,E.carried=true,true
d4.grab,d4.lead=d3-dV(),dt((ds(d3)),E.s)-E.s
if d1 then
d4.grab,d4.lead=Vector2.zero,0 end
dQ"Drag"end
dZ(d6)end,function(d5,d6)
if dF~=d4 then
return end
dF,E.press=nil,nil
if h.Unloaded or E.mode=="Window"or E.mode=="Hidden"then
return end
if d4.list then
if not d6 then
di.LetGo()end elseif d4.moved then
d_(d5)else
dK()
if d6 and E.mode=="Drag"then
d_(Vector2.zero)elseif not d1 and not d6 then
h:Toggle(true)end end end)end
dg.InputBegan:Connect(dS)
dg.MouseEnter:Connect(function()
if aF:GetLastInputType()==Enum.UserInputType.Touch then
return end
E.near=true
if E.mode=="Tuck"then
dQ"Rest"else
dK()end end)
dg.MouseLeave:Connect(function()
if not E.near then
return end
E.near=false
dK()
if E.mode=="Rest"then
dR()end end)
au.OnTick(function()
if G.Visible and E.mode~="Window"and E.mode~="Drag"then
dj()end end)
local d0={}
local function d1(d2,d3)
for d4,d5 in ipairs(d0)do
d5:Cancel()end
table.clear(d0)
for d4,d5 in ipairs{{I,"BackgroundTransparency",0},{M,"Transparency",bu()},{L,"ImageTransparency",.8},{H,"ImageTransparency",e.ShadowTransparency}}do
local d6=1-(1-d5[3])*d2
if d3 then
aj(d0,ac(d5[1],d3,{[d5[2]]=d6}))else
d5[1][d5[2]]=d6 end end end
local function d2()
dE()
for d3=1,4 do
dy[d3],dz[d3]=dA[d3],0 end
dB=dC
E:Render()end
local function d3()
dm()
local d4,d5,d6=tostring(ay.Pill):match"^(%a+):([%d%.]+):?([%d%.]*)$"
d5,d6=tonumber(d5),tonumber(d6)
if d4=="Float"and d5 and d6 then
E.docked,E.at=false,ab(ae(d5,0,1)*dk.X,ae(d6,0,1)*dk.Y)
E.s=dp(l)+dk.Y/2 else
local d7=table.find(o,d4)or l
local d8=table.find(o,d4)and d5 or(h.IsMobile and.38 or.46)
E.docked=true
E.s=du(dp(d7)+ae(d8,.01,.99)*dn(d7))end
E.sGoal,E.sSpeed=E.s,0 end
function E:Cling(d4,d5)
dm()
local d6=d4==l and d5 or dk.Y-d5
self.docked=true
self.s=du(dp(d4)+ae(d6,1,dk.Y-1))
self.sGoal,self.sSpeed=self.s,0
dW()end
function E:Pour(d4)
dm()
da()
self.opening=nil
if self.mode=="Hidden"then
self.mode="Window"
dP()
d2()
d1(0)
G.Visible=true end
d1(1,g.Press)
as(g.Press.Time,d4)end
function E:Shrink()
d1(1)
dQ"Drag"
dG=function()
if self.mode=="Drag"and not dF then
dQ"Rest"end end end
function E:Grow(d4)
dm()
dQ"Window"
dE()
local d5=dA[3]-dA[1]
self.opening=function(d6,d7,d8)
if d8-d6<d5*.8 then
return end
self.opening=nil
d4()
d1(0,g.Hover)
local d9=B
as(g.Hover.Time,function()
if d9~=B or self.mode~="Window"then
return end
self:Hide()end)end end
function E:Hide()
dN(dL)
dN(dM)
if di then
di.Watch(false)end
au.CountFrames("pill",false)
G.Visible=false
self.mode,self.opening,dG,self.near="Hidden",nil,nil,false end
function E:Beside(d4,d5)
return dr(self.sGoal)==d4 and dA[4]>dk.Y-d5 end
function E:Retitle()
Z.Text=y
if di then
di.Title.Text=y end
da()
if self.mode~="Hidden"then
dP()
dK()end end
function E:Refit()
local d4,d5=dr(self.sGoal)
local d6=d5/ad(1,dn(d4))
local d7,d8=self.at and self.at.X/dk.X,self.at and self.at.Y/dk.Y
dm()
self.s=du(dp(d4)+d6*dn(d4))
self.sGoal,self.sSpeed=self.s,0
if self.at then
self.at=ab(d7*dk.X,d8*dk.Y)end
if self.mode=="List"then
dQ"Rest"end
if self.mode~="Hidden"then
d2()end end
h:OnUnload(function()
dN(dL)
dN(dM)
if di then
di.Watch(false)end
F:Destroy()end)
s.ScreenGui:GetPropertyChangedSignal"DisplayOrder":Connect(function()
F.DisplayOrder=s.ScreenGui.DisplayOrder+1 end)
b5(F)
d3()
E.Shape,E.Gui=G,F
return E end
local function E()
if not C and not h.Unloaded then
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
local H,I,J=v.Position,v.Size,bp.CurrentCamera and bp.CurrentCamera.ViewportSize
if not F or F.At~=H or F.Extent~=I or F.Screen~=J or F.DPI~=h.DPIScale then
local K=v.AbsolutePosition+v.AbsoluteSize/2-G.AbsolutePosition
local L=s:FitScale()
F={At=H,Extent=I,Screen=J,DPI=h.DPIScale,Middle=K,Scale=L}end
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
ac(w,g.Hover,{Scale=L})end)elseif v.Visible or not J then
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
h.Toggled=false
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
if not h.Unloaded then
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
bj(w,12,40)
n:PlacePopup(w,o,8,v)
local x=aM(w,"search",nil,15,3)
if x then
x.Position=c(22,j/2)
f(x,{ImageColor3="TextMuted"})end
f(a("Frame",{Position=c(10,j),Size=d(1,-20,0,1),BackgroundTransparency=.82,BorderSizePixel=0,ZIndex=3},w),{BackgroundColor3="Rim"})
local y=f(a("TextBox",{Name="Search",BackgroundTransparency=1,Position=c(38,0),Size=d(1,-50,0,j),Text="",PlaceholderText="Search the menu",TextSize=14,TextXAlignment=an.Left,ClearTextOnFocus=false,ZIndex=3},w),{TextColor3="TextPrimary",PlaceholderColor3="TextMuted",FontFace=a1.Medium.FontFace})
aU(y)
local z=a("ScrollingFrame",{Name="Results",BackgroundTransparency=1,BorderSizePixel=0,Position=c(0,j+5),Size=d(1,0,1,-j-9),CanvasSize=d(),ScrollBarThickness=2,ScrollingDirection=Enum.ScrollingDirection.Y,ZIndex=2},w)
f(z,{ScrollBarImageColor3="Accent"})
local A=f(ao(z,{FontFace=av,TextSize=13,TextXAlignment=an.Center,Size=d(1,0,0,k),ZIndex=3}),{TextColor3="TextMuted"})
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
G.Name=f(ao(G.Button,{FontFace=av,TextSize=13,Position=c(10,4),Size=c(i-34,16),ZIndex=4}),{TextColor3="TextPrimary"})
G.Path=f(ao(G.Button,{FontFace=av,TextSize=11,Position=c(10,20),Size=c(i-34,14),ZIndex=4}),{TextColor3="TextMuted"})
function G.Light(I)
ac(H,I and g.Hover or g.Leave,{BackgroundTransparency=I and.9 or 1})end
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
local G=g.Pour(n,w,o,i,v,true)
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
local p=bY:GetTextSize(o,13*aQ(),Enum.Font.GothamMedium,ab((i-j*2)/aw.Room/1.05,2000))
local q=o~=""and math.ceil(p.Y*1.04)+4 or 0
local r=j+20+(q>0 and q+6 or 0)+16+32+j
local s=a("Frame",{Name="Dialog",Size=c(i,0),ClipsDescendants=true})
bj(s,14,40)
f(ao(s,{Name="Title",Text=tostring(m.Title or"Are you sure?"),TextSize=15,Position=c(j,j),Size=c(i-j*2,20),ZIndex=3}),{TextColor3="TextPrimary"})
f(ao(s,{Name="Description",Text=o,FontFace=av,TextSize=13,RichText=true,TextWrapped=true,TextTruncate=Enum.TextTruncate.None,TextYAlignment=Enum.TextYAlignment.Top,Position=c(j,j+26),Size=c(i-j*2,q),ZIndex=3}),{TextColor3="TextSecondary"})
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
local B=f(a("TextButton",{Name="Answer",Text=tostring(y.Text or y[1]or"OK"),AutoButtonColor=false,BorderSizePixel=0,BackgroundTransparency=A,TextSize=13,TextTruncate=Enum.TextTruncate.AtEnd,Position=c(j+(x-1)*(w+8),r-j-32),Size=c(w,32),ZIndex=3},s),{BackgroundColor3=z,FontFace=a1.Bold.FontFace,TextColor3=function()
return if z=="Accent"then aC()elseif z=="Danger"then(b.Luminance(e.Danger)>.45 and e.Ink or aq(1,1,1))else e.TextPrimary end})
al(B,9)
aU(B)
B.MouseEnter:Connect(function()
ac(B,g.Hover,{BackgroundTransparency=A-.08})end)
B.MouseLeave:Connect(function()
ac(B,g.Leave,{BackgroundTransparency=A})end)
B.MouseButton1Click:Connect(function()
ar"Press"
u:Dismiss()
h:SafeCallback(y.Func or y.Callback)end)end
local x=g.Pour(k,s,t,i,r,true)
local y=a("TextButton",{Name="Shade",Text="",AutoButtonColor=false,BackgroundColor3=aq(),BackgroundTransparency=1,BorderSizePixel=0,Size=ag(1,1),ZIndex=0},x.Shell)
al(y,h.CornerRadius)
ac(y,g.Enter,{BackgroundTransparency=.55})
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
as(g.Move.Time,function()
t:Destroy()end)end
ac(y,g.Exit,{BackgroundTransparency=1})
x.Close()end,m.Dismissable==false)
return u end
function l:AddDialog(m,n)
if not h.Toggled then
h:Toggle(true)end
return k:Ask(typeof(m)=="table"and m or n or{})end end end
do
function h:Toggle(i)
if self.Unloaded or not self.Window then
return end
if i==nil then
i=not self.Toggled end
local j=self.Window._W
if j and j.Customizing and not i then
j.Customizing.Close(true)end
self.Toggled=i
if not i then
az.Release()end
self.Window:_setVisible(i)end
function h:_showLook(i,j)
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
e[o]=p end
bq()
b3()
self:UpdateKeybindFrame()
local o=self.Window and self.Window._W
if o and o.Customizing then
o.Customizing.Refresh()end end
if bT()then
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
q[t]=e[t]end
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
local v=p and p.Holder.Visible and cx(o)
self.ThemeMorph=a5.Heartbeat:Connect(function(w)
r+=w
if r>=j then
self.ThemeMorph:Disconnect()
self.ThemeMorph=nil
return n()end
if r-s<1/61 then
return end
s=r
local x=cp:GetValue(r/j,Enum.EasingStyle.Quint,Enum.EasingDirection.Out)
for y,z in pairs(l)do
local A=q[y]
if typeof(A)=="number"then
e[y]=A+(z-A)*x elseif A then
e[y]=A:Lerp(z,x)end end
for y,z in pairs(u)do
local A={}
for B=0,4 do
local C=B/4
A[B+1]=ColorSequenceKeypoint.new(C,b.Sample(z.a.Stops,C):Lerp(b.Sample(z.b.Stops,C),x))end
b.Painted[y]={Sequence=ColorSequence.new(A),Color=z.b.Color,Stops=z.b.Stops,Angle=z.a.Angle+(z.b.Angle-z.a.Angle)*x}end
bq(true,not(p and p.Holder.Visible),v and v())end)else
n()end
if p then
p:OnThemeChanged()
if o.OnThemeChanged then
task.spawn(o.OnThemeChanged,self.Theme)end end end
function h:_mayRestyle()
return not b.Current.mine or self.PlayerActed==true end
function h:SetTheme(i)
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
self:_showLook(k,cq)
b.Save()
return true end
function h:SetAccentGradient(i)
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
e.Accent,e.AccentDeep=k.Accent,k.AccentDeep
bq(true)
local m=self.Window and self.Window._W
if m and m.Customizing then
m.Customizing.Refresh()end end
function h:FactoryReset()
c5()
cf()
self.AccentGradient=nil
self:_showLook({base=b.START,paint={},set={}},cq)
b.Save()
return true end
local i={BackgroundColor="PaneMid",MainColor="PaneTop",AccentColor="AccentDeep",OutlineColor="Rim",FontColor="TextPrimary",RedColor="Danger",DarkColor="PaneBottom"}
function h:ApplyScheme(j)
if typeof(j)~="table"then
return false end
if not self:_mayRestyle()then
return true end
local k=b.Copy(b.Current)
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
b.Save()end
return true end
function h:GetScheme()
local j={}
for k,l in pairs(e)do
j[k]=l end
return j end
function h:SetCursor()
return true end
function h:SetDPIScale(j)
self.DPIScale=j/100
if self.Window then
self.Window:_rescale()end end
function h:OnUnload(j)
aj(self.UnloadSignals,j)end
function h:Unload()
if self.Unloaded then
return end
if self.Window and self.Window._W.Customizing then
self.Window._W.Customizing.Close(true)end
self.Unloaded=true
if self.ThemeMorph then
self.ThemeMorph:Disconnect()end
ak.Stop()
au.Stop()
az.Stop()
for j in pairs(table.clone(bN))do
j()end
for j,k in ipairs(self.Signals)do
pcall(function()
k:Disconnect()end)end
for j,k in ipairs(self.UnloadSignals)do
task.spawn(k)end
if self.ScreenGui then
pcall(function()
self.ScreenGui:Destroy()end)end
table.clear(a4)
table.clear(aZ)
if aP then
pcall(function()
aP:Destroy()end)end
if bn then
pcall(function()
bn:Destroy()end)end
for j,k in pairs(bC)do
pcall(function()
k:Destroy()end)
bC[j]=nil end
table.clear(self.Registry)
table.clear(bg)
table.clear(bL)
table.clear(b_)
table.clear(bh.Members)
table.clear(am.Bound)
table.clear(a7)
table.clear(ax.New)
table.clear(ax.Lists)end
((typeof(getgenv)=="function"and getgenv())or _G).Library=h
return h end
