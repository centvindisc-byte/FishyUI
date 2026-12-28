-- Generated from src/ by tools/build.sh: edit src/, not this. To write a script with it, read API.md instead.
--[[
    FishyUI — liquid glass UI library by Fishy Studios
    Drop-in API replacement for deividcomsono/Obsidian

    Target : Roblox client, Luau, any executor. Also previews in Studio edit mode.
    Load   : loadstring(game:HttpGet("https://raw.githubusercontent.com/centvindisc-byte/FishyUI/main/Library.lua"))()
]]
local d,b,ae,am,ab,ao,ad,ah,af,ag,aj,ai,an,at=UDim2.new,UDim2.fromOffset,UDim2.fromScale,UDim.new,Vector2.new,Color3.new,math.max,math.min,math.clamp,math.floor,math.abs,table.insert,Enum.TextXAlignment,task.delay
local function aJ(i)
local j=game:GetService(i)
return typeof(cloneref)=="function"and cloneref(j)or j end
local bz=aJ"GuiService"
local bU=aJ"HttpService"
local aX=aJ"Players"
local ba=aJ"RunService"
local bV=aJ"TextService"
local cw=aJ"TweenService"
local aH=aJ"UserInputService"
local bA=aJ"Workspace"
local function aO(...)
local i,j={},{...}
for k=1,#j,2 do
ai(i,NumberSequenceKeypoint.new(j[k],j[k+1]))end
return NumberSequence.new(i)end
local bb=Font.fromEnum(Enum.Font.GothamBold)
local as=Font.new(bb.Family,Enum.FontWeight.Medium)
local bW=Font.fromEnum(Enum.Font.RobotoMono)
local ax={Bold=bb,Medium=as,Mono=bW,Room=1}
local aK={Dusk={"323337 292A2E 232427 B2B5C0 AAADB8 8C8F9A D6D9E4 0E0E11 9DB3E0 7B93C8 F4F5F9 A8ABB6 060609 F1F2F6 BABDC7 9497A2","0.04 0.88 0.72 0.97 0.94 0.62 0.62",Deep="191A1D",CardFill=.66,Calm=.6},Slate={"242933 1A1E26 14171E 96A4BC 92A0B8 74829C C8D6EE 06080C 86AAD2 6A8FBB F2F6FB 98A4B8 020408 EEF2F8 B0BACA 8893A6","0.04 0.88 0.72 0.97 0.94 0.62 0.62",Deep="0F1218",CardFill=.66,Calm=.6},Sand={"353332 2A2827 222120 BEB8B0 B6B0A8 98928A E6DFD6 100F0E D6BA96 BFA079 FAF7F3 B4AEA6 080706 F5F3F0 C5C0B9 A09A92","0.04 0.88 0.72 0.97 0.94 0.62 0.62",Deep="1B1A19",CardFill=.66,Calm=.6},Amethyst={"261642 0F091B 07030F E2D2FF E8E0FF C0A6F8 DECEFF 000000 CD91FF 9D5BFF FFFFFF B2A0CD 030108 F8F6FD C0B7D8 968BB4","0.3 0.66 0.5 0.9 0.94 0.72 0.55"},Glacier={"183250 0A1526 040712 CEEAFF DEF0FF 94C6F4 C8E6FF 000814 7CD0FF 3E96EE FFFFFF 9AB8D2 01040A F4FAFF B4CCE2 809AB4","0.44 0.46 0.34 0.82 0.93 0.66 0.62"},Sakura={"4E1E38 1C0A18 0B040C FFD8EA FFE4F0 F6A2CC FFD2E6 0A0006 FF8EC2 E85298 FFFFFF D6AAC0 080206 FFF7FB E6C0D2 B28A9E","0.3 0.62 0.48 0.9 0.94 0.72 0.55"},Aurora={"10423E 091822 0D0618 C6FFEC D6FFF2 96CEEE BEFAE4 000808 62F2C2 26C696 FFFFFF 9ACEC0 010606 F2FFFA B0DED0 7CAA9E","0.3 0.6 0.45 0.88 0.94 0.72 0.55"},Onyx={"24221F 131211 0A0A09 96886E D2C4AA 968468 ECD4A4 000000 EAC278 C69646 FCF6EA ACA292 000000 F6F1E8 C0B7A8 8A8276","0.04 0.9 0.7 1 0.95 0.6 0.35"},Frost={"FCFDFF EAEFF8 D6DEEE A0AECC FFFFFF CED8EC 2E4074 2E4074 4070F0 2852D6 FFFFFF 606A84 1E2848 161A28 465068 7A8498","0.16 0.3 0.42 0.78 0.95 0.93 0.72"},Neon={"240836 0D0419 04020C FF54CC FF8CDE 5CDEFF FF7ADE 000000 48ECFF FF48C0 FFFFFF CC98E0 961496 FFF4FC DEB6E8 A27AB2","0.2 0.42 0.08 1 0.95 0.58 0.62"},Ember={"522610 1F0E08 0C0604 FFD6B2 FFE4CC F0A064 FFD0A2 080200 FF9E4A E86A28 FFFAF4 D6B092 0A0402 FFF8F0 E8C4A8 B08A6E","0.28 0.62 0.5 0.88 0.94 0.72 0.55"},Midnight={"08080A 030304 000000 484854 787882 50505A FFFFFF FFFFFF 8EA2FF 6270F2 F2F2F8 8E8E98 000000 EEEEF4 A2A2AC 666670","0.02 1 0.25 1 0.965 0.95 0.3"},Smoke={"303036 151518 08080A ECECF2 F0F0F6 B2B2BE F0F0F8 000000 EEEEF6 AAAAB8 1C1C20 AAAAB2 000000 F8F8FA C0C0C6 8C8C94","0.34 0.6 0.55 0.88 0.94 0.72 0.55"}}
for i,j in pairs(aK)do
local k={"PaneTop PaneMid PaneBottom Rim EdgeMid EdgeLow LensTint Field Accent AccentDeep Knob Glyph Shadow TextPrimary TextSecondary TextMuted","PaneTransparency EdgeTransparency BorderTransparency SheenTransparency CardTransparency FieldTransparency ShadowTransparency"}
local l={Deep=j.Deep and Color3.fromHex(j.Deep),CardFill=j.CardFill,Calm=j.Calm}
for m,n in ipairs(k)do
local o=j[m]:gmatch"%S+"
for p in n:gmatch"%S+"do
l[p]=if m==1 then Color3.fromHex(o())else tonumber(o())end end
aK[i]=l end
for i,j in pairs(aK)do
local k=j.PaneMid.G<.5
local l,m=j.TextSecondary,j.TextMuted
j.TextSecondary=l:Lerp(j.TextPrimary,j.Calm and.3 or k and.6 or.25)
j.TextMuted=if j.Calm then m:Lerp(l,.4)elseif k then l:Lerp(j.TextPrimary,.42)else m:Lerp(j.TextPrimary,.5)
j.Warning,j.Danger,j.Success=Color3.fromRGB(255,198,112),Color3.fromRGB(255,112,132),Color3.fromRGB(110,232,160)
j.Deep=j.Deep or k and j.PaneMid:Lerp(ao(),.62)or ao(1,1,1)
j.Ink=j.PaneBottom:Lerp(ao(),k and.3 or.8)
j.WindowClear=ah(j.PaneTransparency*.5,.16)
j.CardFill=j.CardFill or(k and.5 or.64)
j.Calm=j.Calm or 0
j.PopupClear=0 end
local g=table.clone(aK.Dusk)
local aM="FishyUI"
local bX=aM.."/theme.txt"
local cx=.45
local c={MAX_STOPS=8,FILE=aM.."/looks.json",DEFAULT_NAME="My look",START="Dusk",READABLE=3.4,Parts={{Key="Window",Fill=true},{Key="Sidebar",Fill=true},{Key="Cards",Fill=true},{Key="Toggles",Fill=true},{Key="Sliders",Fill=true},{Key="Accent",Fill=true},{Key="Buttons",Fill=true},{Key="Fields",Fill=true},{Key="Tabs",Fill=true},{Key="Popups",Fill=true},{Key="Titles"},{Key="Text"},{Key="Small",Name="Small text"},{Key="Icons"},{Key="Knobs"},{Key="Borders"},{Key="Edge",Name="Edge light"},{Key="Shadow"}},PartNamed={},Settings={Clear={0,60,"a"},Cards={0,100,"b"},Edge={0,100,"c"},Shine={0,60,"d"},Shadow={0,100,"e"},Popups={0,40,"f"},WindowCorner={0,28,"g"},CardCorner={0,20,"h"},ButtonCorner={0,16,"i"},SwitchCorner={0,12,"j"},SliderHeight={12,28,"k"},Border={0,3,"l"},Weight={100,900,"m"},TextSize={85,120,"n"}},Current={base="Dusk",paint={},set={}},Saved={},Fonts={},Painted={}}
for i,j in ipairs(c.Parts)do
j.Index,j.Name=i,j.Name or j.Key
c.PartNamed[j.Key]=j end
function c.Luminance(i)
local function j(k)
return k<=.04045 and k/12.92 or((k+.055)/1.055)^2.4 end
return.2126*j(i.R)+.7152*j(i.G)+.0722*j(i.B)end
function c.Contrast(i,j)
local k,l=c.Luminance(i),c.Luminance(j)
return(ad(k,l)+.05)/(ah(k,l)+.05)end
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
local n=af(m.position,0,1)
if n>k+.001 and n<.998 then
ai(j,ColorSequenceKeypoint.new(n,m.color))
k=n end end
ai(j,ColorSequenceKeypoint.new(1,i[#i].color))
return ColorSequence.new(j)end
function c.Readable(i,j,k,l)
local m=c.Luminance(j)>.4 and ao()or ao(1,1,1)
for n=1,40 do
if c.Contrast(k:Lerp(i,l),j)>=c.READABLE then
break end
i=i:Lerp(m,.06)end
return i end
function c.Resolve(i)
local j=table.clone(aK[i.base]or aK.Amethyst)
local k={}
local l,m=i.paint,i.set
local n=not i.raw
local o,p=ao(1,1,1),ao()
for q,r in pairs(i.tokens or{})do
j[q]=r end
local q=l.Window and l.Window.stops
if q then
local r=c.Sample(q,0):Lerp(c.Sample(q,1),.5):Lerp(c.Sample(q,.5),.34)
local s,t=r:ToHSV()
local u=ah(1,t*2)
local function v(w,x)
return Color3.fromHSV(s,w*u,x)end
local w=.3*r.R+.59*r.G+.11*r.B<.6
if w then
local x,y=1,0
for z=0,4 do
local A=c.Sample(q,z/4)
local B=.3*A.R+.59*A.G+.11*A.B
x,y=ah(x,B),y+B/5 end
local z=af((x+y)/2/.38,0,1)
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
local v=m.Clear and not q and ah(m.Clear/100,.15)or 0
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
if ah(c.Contrast(j[A],y),c.Contrast(j[A],C))>=c.READABLE then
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
return ag(l[i]*100+.5)end
return({CardCorner=12,ButtonCorner=9,SwitchCorner=8,SliderHeight=20,Border=1,Weight=500,TextSize=100})[i]end
function c.Encode(i)
local j={"FISHY1","b"..i.base}
for k,l in ipairs(c.Parts)do
local m=i.paint[l.Key]
if m then
local n=string.format("p%d_%d_",l.Index,(m.angle or 90)%360)
for o,p in ipairs(m.stops)do
n..=p.color:ToHex():upper()..string.format("%02X",ag(p.position*100+.5))end
ai(j,n)end end
local k={}
for l,m in pairs(i.set)do
ai(k,"s"..c.Settings[l][3]..string.format("%d",ag(m+.5)))end
for l,m in pairs(i.tokens or{})do
if typeof(m)=="Color3"then
ai(k,"t"..l.."_"..m:ToHex():upper())else
ai(k,"n"..l.."_"..string.format("%d",ag(m*1000+.5)))end end
table.sort(k)
for l,m in ipairs(k)do
ai(j,m)end
if i.font then
ai(j,"f"..i.font)end
if i.still then
ai(j,"x")end
if i.raw then
ai(j,"r")end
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
if m=="b"and rawget(aK,n)then
j.base=n elseif m=="p"then
local o,p,q=n:match"^(%d%d?)_(%d%d?%d?)_(%x+)$"
local r=o and c.Parts[tonumber(o)]
if r and#q%8==0 then
local s={}
for t=1,ah(#q/8,r.Fill and c.MAX_STOPS or 1)do
local u=(t-1)*8
ai(s,{color=k(q:sub(u+1,u+6)),position=af(tonumber(q:sub(u+7,u+8),16)/100,0,1)})end
table.sort(s,function(t,u)
return t.position<u.position end)
j.paint[r.Key]={stops=s,angle=tonumber(p)%360}end elseif m=="s"then
local o,p=n:match"^(%l)(%d%d?%d?)$"
for q,r in pairs(c.Settings)do
if r[3]==o then
j.set[q]=af(tonumber(p),r[1],r[2])end end elseif m=="t"or m=="n"then
local o,p=n:match"^(%a+)_(%x+)$"
local q=o and g[o]
if m=="t"and typeof(q)=="Color3"and#p==6 then
j.tokens=j.tokens or{}
j.tokens[o]=k(p)elseif m=="n"and typeof(q)=="number"and tonumber(p)then
j.tokens=j.tokens or{}
j.tokens[o]=af(tonumber(p)/1000,0,1)end elseif m=="f"and c.Fonts[n]then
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
while j==c.DEFAULT_NAME or rawget(aK,j)or c.Find(j)do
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
if typeof(isfolder)=="function"and typeof(makefolder)=="function"and not isfolder(aM)then
makefolder(aM)end
writefile(c.FILE,bU:JSONEncode{version=2,current=c.Encode(c.Current),mine=c.Current.mine==true,saved=i})end)end
function c.Load()
if typeof(readfile)~="function"or typeof(isfile)~="function"then
return nil end
local i
pcall(function()
if isfile(c.FILE)then
local j=bU:JSONDecode(readfile(c.FILE))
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
ai(c.Saved,{name=n,look=m})end end elseif isfile(bX)then
local j=readfile(bX)
if j~="Amethyst"and rawget(aK,j)then
i={base=j,paint={},set={}}end end end)
return i end
local bY={c.DEFAULT_NAME}
function c.Find(i)
for j,k in ipairs(c.Saved)do
if k.name==i then
return k,j end end
return nil end
function c.Relist()
table.clear(bY)
ai(bY,c.DEFAULT_NAME)
for i,j in ipairs(c.Saved)do
ai(bY,j.name)end end
setmetatable(aK,{__index=function(i,j)
if j==c.DEFAULT_NAME then
return g end
local k=c.Find(j)
return k and(c.Resolve(k.look))or nil end})
local function aF()
local i=g.Accent
local j=.3*i.R+.59*i.G+.11*i.B>.55
return j and g.Ink or ao(1,1,1)end
local function b9()
if c.Painted.Window then
return c.Painted.Window.Sequence end
local i=g.LensTint
local j=ao(i.R*.6,i.G*.6,i.B*.6)
local k=if g.PaneMid.G<.5 then ah(g.PaneTransparency,.3)*.9 else 0
return ColorSequence.new{ColorSequenceKeypoint.new(.0,g.PaneTop:Lerp(j,k)),ColorSequenceKeypoint.new(.5,g.PaneMid:Lerp(j,k)),ColorSequenceKeypoint.new(1.0,g.PaneBottom:Lerp(j,k))}end
local function cY()
return ColorSequence.new{ColorSequenceKeypoint.new(.00,c.Current.paint.Edge and g.EdgeMid or ao(1,1,1)),ColorSequenceKeypoint.new(.40,g.EdgeMid),ColorSequenceKeypoint.new(1.00,g.EdgeLow)}end
local function cy()
local i=g.SheenTransparency
return aO(0,i,.55,i+(1-i)*.65,1,1)end
local cz={GlassEdge="rbxassetid://108437916503362",GlassGlow="rbxassetid://99623734860368",Spark="rbxassetid://86707188750389"}
local function bc(i,j)
return TweenInfo.new(i,Enum.EasingStyle[j],Enum.EasingDirection.Out)end
local h={Now=bc(0,"Quad"),Press=bc(.1,"Quad"),Hover=bc(.18,"Quart"),Leave=bc(.32,"Quart"),Enter=bc(.26,"Quint"),Exit=bc(.16,"Quad"),Move=bc(.4,"Quint")}
local aa={ViewportFill=.94,MinWindow=ab(600,400),FooterHeight=28,ResizeGrip=18,HeaderButton=32,HeaderButtons=3,SliceBaseRadius=18,GlowRingInset=28,SidebarWidth=208,SidebarInset=12,BrandHeight=56,TabHeight=38,TabGap=4,TabRadius=10,IconX=12,IconSize=16,SubHeight=28,DrawerPadTop=2,DrawerPadBottom=6,BeadHeight=24,DragHold=.22,DragSlop=8,LiftScale=1.03,PageHeaderHeight=60,PagePadding=14,ColumnGap=12,CardPadding=12,CardRadius=12,ElementGap=8,Grip=72,TapSlop=6,PingGood=100,PingFair=200}
aa.RailX=aa.IconX+aa.IconSize/2
aa.SubLabelX=aa.RailX+14
aa.HeaderReserve=14+aa.HeaderButtons*aa.HeaderButton+14
local au={Quick=900,Move=420,Glide=150,Give=.9}
local bZ={TabLens={Height=aa.TabHeight,MaxStretch=22,StretchPerSpeed=.045,Squash=5,PressX=4,PressY=2,FlareRest=.62,FlarePeak=.24},Bead={Height=aa.BeadHeight,MaxStretch=9,StretchPerSpeed=.035,Squash=1,PressX=0,PressY=0},Slot={Height=aa.TabHeight,MaxStretch=12,StretchPerSpeed=.04,Squash=3,PressX=0,PressY=0},ListLens={Height=28,MaxStretch=10,StretchPerSpeed=.03,Squash=3,PressX=0,PressY=0}}
local e={LocalPlayer=aX.LocalPlayer,IsMobile=aH.TouchEnabled and not aH.KeyboardEnabled,ScreenGui=nil,Window=nil,KeybindFrame=nil,Toggled=false,Unloaded=false,Options={},Toggles={},Labels={},Buttons={},DependencyBoxes={},Signals={},UnloadSignals={},Icons={},Themes=aK,ThemeOrder=bY,Theme=c.DEFAULT_NAME,StartTheme=c.START,Language="en",FontFamily="Gotham",AccentGradient=nil,Registry={},ActivityLog={},ActivityListeners={},CornerRadius=14,DPIScale=1,NotifySide="Right",ShowCustomCursor=true,CursorStyles={"Default"},ForceCheckbox=false,ShowToggleFrameInKeybinds=true,ToggleKeybind=Enum.KeyCode.RightControl,Scheme={BackgroundImage=""}}
c.Scheme={BackgroundColor="PaneMid",MainColor="PaneTop",AccentColor="AccentDeep",FontColor="TextPrimary",RedColor="Danger",DarkColor="PaneBottom",OutlineColor=function()
return g.PaneTop:Lerp(g.AccentDeep,.35)end,DestructiveColor=function()
return g.Danger end,WhiteColor=function()
return ao(1,1,1)end,Red="Danger",Dark="PaneBottom",Font=function()
return ax.Bold end}
c.Synced={}
local function a(i,j,k)
local l=Instance.new(i)
for m,n in pairs(j)do
l[m]=n end
if k then
l.Parent=k end
return l end
local function ac(i,j,k)
local l=cw:Create(i,j,k)
l:Play()
return l end
local function al(i,j)
return a("UICorner",{CornerRadius=am(0,j)},i)end
local ap={Bound={},Corners={}}
function ap.Get(i,j)
return c.Current.set[i]or j end
function ap.Bind(i,j)
ap.Bound[i]=j
j(i)
return i end
function ap.Corner(i,j,k,l)
local m=k..j
local n=ap.Corners[m]
if not n then
n=function(o)
o.CornerRadius=am(0,ag(j*ap.Get(k,l)/l+.5))end
ap.Corners[m]=n end
return ap.Bind(a("UICorner",{},i),n)end
local function cA(i)
i.Thickness=ap.Get("Border",1)end
function ap.Border(i,j)
local k=a("UIStroke",{ApplyStrokeMode=Enum.ApplyStrokeMode.Border,Transparency=j},i)
ap.Bound[k]=cA
if ap.Get("Border",1)~=1 then
cA(k)end
return k end
local bd={}
local function aR()
return ap.Get("TextSize",100)/100 end
local function aV(i)
local j=i.TextSize
bd[i]=j
if aR()~=1 then
i.TextSize=j*aR()end
return i end
function ap.Apply()
local i=aR()
for j,k in pairs(bd)do
if j.Parent==nil then
bd[j]=nil else
j.TextSize=k*i end end
for j,k in pairs(ap.Bound)do
if j.Parent==nil then
ap.Bound[j]=nil else
k(j)end end end
local ar
local function bp(i)
if typeof(i)=="function"then
return i()end
local j=g[i]
if j==nil and c.Scheme[i]then
return bp(c.Scheme[i])end
return j end
local function cB(i)
for j,k in ipairs(i)do
local l=e.Registry[k[1]]
k[3]=k[3]or l and l[k[2]]or k[1][k[2]]end
return function(j,k)
for l,m in ipairs(i)do
local n=m[3]
if typeof(n)~="number"then
n=bp(n)end
local o=1-(1-n)*j
if m[4]then
m[4]:Cancel()end
m[4]=k and ac(m[1],k,{[m[2]]=o})
if not k then
m[1][m[2]]=o end end end end
local bq={}
local a2=nil
local b_={}
local br={Members={}}
local be={br}
local function cZ(i)
local j={hidden=i,stale=false,Members={}}
ai(be,j)
return j end
local function bB(i)
local j=b_[i]or br
j.Members[i],b_[i],bq[i],e.Registry[i]=nil,nil,nil,nil end
setmetatable(e.Registry,{__newindex=function(i,j,k)
rawset(i,j,k)
br.Members[j]=k end})
local ca,cb=0,false
local function cC()
local i=e.Registry
for j in pairs(i)do
if j.Parent==nil then
bB(j)end end
for j in pairs(ap.Bound)do
if j.Parent==nil then
ap.Bound[j]=nil end end
for j in pairs(bd)do
if j.Parent==nil then
bd[j]=nil end end end
local function f(i,j)
local k=e.Registry[i]
local l=bq[i]
if not k then
k={}
rawset(e.Registry,i,k)
b_[i]=a2
local m=a2 or br
m.Members[i]=k
ca+=1
if ca>=1000 and not cb then
cb=true
task.defer(function()
cb,ca=false,0
if not e.Unloaded then
cC()end end)end end
if not l then
l={}
bq[i]=l end
for m,n in pairs(j)do
local o=bp(n)
k[m]=n
l[m]=o
i[m]=o end
return i end
local function cD(i,j,k)
if not k and i.Parent==nil then
return bB(i)end
local l=bq[i]
if not l then
l={}
bq[i]=l end
for m,n in pairs(j)do
local o=bp(n)
if o~=nil and(l[m]~=o or not(k or m=="Rotation"))then
l[m]=o
i[m]=o end end end
local function bf(i,j,k)
for l,m in ipairs(be)do
if m.hidden or(j and m~=br)then
m.stale=true else
for n,o in pairs(m.Members)do
if not(k and k[n])then
cD(n,o,i)end end end end end
local function cE(i)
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
if l and(i.ActiveTab~=j or aj(k.CanvasPosition.Y-m)>n/4)then
l=nil end
return l end end
local function cc(i)
if not i.stale then
return end
i.stale=false
for j,k in pairs(i.Members)do
cD(j,k,false)end end
local function aG()
local i={}
return function(j,k,l)
local m=i[j]
if not m then
m={}
i[j]=m elseif m[k]==l then
return end
m[k]=l
j[k]=l end end
local function a3()
local i=c.Painted.Accent
return i and i.Sequence or ColorSequence.new(g.AccentDeep,g.Accent)end
local function cF()
local i=c.Painted.Toggles
return i and i.Sequence or a3()end
local function c_()
local i=c.Painted.Sliders
return i and i.Sequence or a3()end
local cd=ColorSequence.new(ao(1,1,1))
local function aY(i,j,k)
return{Color=function()
local l=c.Painted[i]
if l then
return l.Sequence end
return k and k()or cd end,Rotation=function()
local l=c.Painted[i]
return l and l.Angle or j end}end
function e:Log(i)
ai(self.ActivityLog,1,{time=os.date"%H:%M:%S",title=tostring(i)})
while#self.ActivityLog>20 do
table.remove(self.ActivityLog)end
for j,k in ipairs(self.ActivityListeners)do
self:SafeCallback(k)end end
local function bs()
for i,j in pairs(c.Scheme)do
local k=bp(j)
e.Scheme[i],c.Synced[i]=k,k end end
bs()
local aW={Bold={FontFace=function()
return ax.Bold end},Medium={FontFace=function()
return ax.Medium end},Mono={FontFace=function()
return ax.Mono end}}
local aq
do
local i={BackgroundTransparency=1,TextSize=14,TextXAlignment=an.Left,TextTruncate=Enum.TextTruncate.AtEnd}
function aq(j,k,l)
local m=Instance.new"TextLabel"
for n,o in pairs(i)do
if k[n]==nil then
m[n]=o end end
for n,o in pairs(k)do
if n~="FontFace"then
m[n]=o end end
local n=k.FontFace
f(m,aW[if n==bW then"Mono"elseif n==as then"Medium"else"Bold"])
if not l then
aV(m)end
m.Parent=j
return m end end
local function aB(i,j,k)
local l=bV:GetTextSize(i,j,k,ab(4000,200)).X
return math.ceil(l*aR()*ax.Room)end
local function aP(i,j)
local k={}
for l,m in pairs(i)do
k[l]=m end
for l,m in pairs(j or{})do
k[l]=m end
return k end
local bC,bD
local function aZ()
if bC then
return bC end
local i=e.ScreenGui
local j=i and i.Parent and i.AbsoluteSize
if j and j.X>0 then
bC=j
return j end
local k=bA.CurrentCamera
return k and k.ViewportSize or ab(1280,720)end
local function cG()
local i=e.ScreenGui
if not(i and i.Parent)then
return bz:GetGuiInset().Y end
bD=bD or ad(0,-i.AbsolutePosition.Y)
return bD end
local function bt()
local i=bA.CurrentCamera
return i and i.ViewportSize or ab(1280,720)end
local function b0(i)
if typeof(i)=="number"then
return"rbxassetid://"..i end
if typeof(i)=="string"then
if i:match"^%w+://"then
return i end
if tonumber(i)then
return"rbxassetid://"..i end
return e.Icons[i]end
return nil end
local function c0(i)
if typeof(i)=="EnumItem"then
return i end
local j=i
if typeof(i)=="table"then
j=(not i._held or i._held())and i.Value end
if typeof(j)=="string"then
local k,l=pcall(function()
return Enum.KeyCode[j]end)
if k then
return l end end
return nil end
local ce
do
local i={LeftShift="LShift",RightShift="RShift",LeftControl="LCtrl",RightControl="RCtrl",LeftAlt="LAlt",RightAlt="RAlt",LeftSuper="LCmd",RightSuper="RCmd",Return="Enter",Backspace="Back",CapsLock="Caps",Escape="Esc",PageUp="PgUp",PageDown="PgDn",MB1="MB1",MB2="MB2",MB3="MB3",Zero="0",One="1",Two="2",Three="3",Four="4",Five="5",Six="6",Seven="7",Eight="8",Nine="9"}
function ce(j)
if not j or j==""or j=="None"then
return"None"end
return i[j]or j end end
local function aI(i)
return i.UserInputType==Enum.UserInputType.MouseButton1 or i.UserInputType==Enum.UserInputType.Touch end
local b1={}
local function aL(i,j,k)
local l=i.UserInputType==Enum.UserInputType.Touch
local m,n={os.clock()},{i.Position}
local o,p
local function q()
o:Disconnect()
p:Disconnect()
b1[q]=nil end
b1[q]=true
o=aH.InputChanged:Connect(function(r)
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
local function b2(i,j,k,l,m)
m=m or 0
i.InputBegan:Connect(function(n)
if not aI(n)then
return end
local o,p=0,0
local function q(r)
local s,t=i.AbsolutePosition,i.AbsoluteSize
local u=m*t.Y/ad(1,i.Size.Y.Offset)
return af((r.X-o-s.X-u)/ad(1,t.X-u*2),0,1),af((r.Y-p-s.Y)/ad(1,t.Y),0,1)end
local r,s=q(n.Position)
local t,u=j(r,s)
if t==false then
return end
if t then
local v=i.AbsoluteSize
local w,x=(r-t)*v.X,u and(s-u)*v.Y or 0
if aj(w)<14 and aj(x)<14 then
o,p=w,x else
k(r,s)end end
aL(n,function(v)
k(q(v))end,l)end)end
local function c1()
local i,j=pcall(function()
return aJ"Stats".Network.ServerStatsItem["Data Ping"]:GetValue()end)
if i and typeof(j)=="number"and j>0 then
return j end
local k=aX.LocalPlayer
if k then
local l,m=pcall(k.GetNetworkPing,k)
if l and typeof(m)=="number"and m>0 then
return m*1000 end end
return nil end
local function bE(i)
local j={}
if ba:IsStudio()and not ba:IsRunning()then
ai(j,aJ"StarterGui")else
if typeof(gethui)=="function"then
local k,l=pcall(gethui)
if k and typeof(l)=="Instance"then
ai(j,l)end end
ai(j,aJ"CoreGui")
if aX.LocalPlayer then
ai(j,aX.LocalPlayer:WaitForChild"PlayerGui")end end
for k,l in ipairs(j)do
if pcall(function()
i.Parent=l end)and i.Parent==l then
return end end end
function e:GiveSignal(i)
ai(self.Signals,i)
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
ak.connection=ba.RenderStepped:Connect(function(j)
j=ah(j,.25)
local k=ah(j,1/20)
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
local function bF(i,j,k,l,m)
m=m or.01
local n={value=k,velocity=0,target=k,Whole=true}
function n:Step(o)
self.value,self.velocity=ak.Solve(self.value,self.velocity,self.target,i,j,o)
if aj(self.target-self.value)<m and aj(self.velocity)<m*10 then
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
local function cH(i,j,k)
if typeof(k)=="number"then
i[j]=k else
f(i,{[j]=k})end end
local function bG(i,j,k,l)
local m=f(a("ImageLabel",{Name="GlassEdge",Size=ae(1,1),BackgroundTransparency=1,BorderSizePixel=0,Image=cz.GlassEdge,ScaleType=Enum.ScaleType.Slice,SliceCenter=Rect.new(50,50,78,78),SliceScale=ad(j,1)/aa.SliceBaseRadius,ZIndex=l or 1},i),{ImageColor3=function()
return c.Current.paint.Edge and ao(1,1,1)or g.Rim end})
cH(m,"ImageTransparency",k)
f(a("UIGradient",{Rotation=104,Transparency=aO(0,0,.50,.30,1,.08)},m),{Color=cY})
return m end
local function bu(i,j,k,l)
local m=f(a("ImageLabel",{Name="Shadow",AnchorPoint=ab(.5,.5),Position=ae(.5,.5),Size=d(1,j*2,1,j*2),BackgroundTransparency=1,Image=cz.GlassGlow,ScaleType=Enum.ScaleType.Slice,SliceCenter=Rect.new(50,50,78,78),SliceScale=j/aa.GlowRingInset,ZIndex=l or 0},i),{ImageColor3="Shadow"})
cH(m,"ImageTransparency",k)
return m end
local function c2(i,j,k,l)
local m=f(a("Frame",{Name="Specular",AnchorPoint=ab(.5,0),Position=d(.5,0,0,1),Size=d(1,-j,0,1),BackgroundColor3=ao(1,1,1),BorderSizePixel=0,ZIndex=l or 1},i),{BackgroundTransparency=function()
return 1-(1-k)*(1-g.Calm)end})
a("UIGradient",{Transparency=aO(0,1,.5,0,1,1)},m)
return m end
local function bH()
local i=g.PaneMid
return af((i.R*.3+i.G*.6+i.B*.1-.35)/.3,0,1)end
local function a4(i)
local j,k=c.Painted.Popups,c.Painted.Window
if j then
return c.Sample(j.Stops,i)end
local l=if k and#k.Stops>1 then.3 else 1
local m=g.LensTint
local n=(1-bH())*(.2+.8*af((ad(g.Rim.R,g.Rim.G,g.Rim.B)-.58)/.42,0,1))*(1-.7*g.Calm)
local o=ao(m.R*.54,m.G*.56,m.B*(.76-.2*g.Calm))
local p,q=g.PaneMid:Lerp(g.PaneTop,l):Lerp(o,.42*n),g.PaneMid:Lerp(o,.3*n)
local r=g.PaneMid:Lerp(g.PaneBottom,l):Lerp(o,.2*n):Lerp(g.AccentDeep,.08)
if i<.5 then
return p:Lerp(q,i*2)end
return q:Lerp(r,i*2-1)end
local function b3()
return ColorSequence.new{ColorSequenceKeypoint.new(0,a4(0)),ColorSequenceKeypoint.new(.5,a4(.5)),ColorSequenceKeypoint.new(1,a4(1))}end
local function bg()
local i,j=a4(.5),g.Accent
for k=1,20 do
if c.Contrast(j,i)>=c.READABLE then
break end
j=j:Lerp(g.TextPrimary,.1)end
return j end
local function bh()
return ad(0,g.BorderTransparency-.12)end
local function cf(i,j,k,l)
i.BackgroundColor3=ao(1,1,1)
i.BorderSizePixel=0
f(i,{BackgroundTransparency=l and"WindowClear"or"PaneTransparency"})
local m=al(i,j)
local n=f(a("UIGradient",{Rotation=115},i),l and aY("Window",115,b9)or aY("Popups",90,b3))
if l then
f(n,{Transparency=function()
return aO(0,.05*(1-g.Calm),1,.08*(1-g.Calm))end})end
local o=f(ap.Border(i),{Color="Rim",Transparency="BorderTransparency"})
a("UIGradient",{Rotation=110,Transparency=aO(0,0,.45,.72,1,.4)},o)
local p=c2(i,j*4,.35,k-1)
local q=bG(i,j,"EdgeTransparency",k)
return{Corner=m,Border=o,Specular=p,Edge=q}end
local function c3()
return 1-g.CardFill end
local function c4()
return c.Current.paint.Borders and.4 or.68+g.BorderTransparency*.3 end
local function cI(i)
return function()
return c.Painted[i]and ao(1,1,1)or g.Deep end end
local function cg()
return.5+.28*ad(bH(),g.Field.G)end
local function bI()
return if c.Current.paint.Borders then g.Rim else g.Rim:Lerp(g.LensTint,ad(bH(),.85))end
local function bi(i,j,k)
local l=cf(i,j,k)
f(i,{BackgroundTransparency="PopupClear"})
return l end
local a5,a_,bv,aQ=1,2,3,4
local function bJ(i,j)
local k={t=-1}
k.Clip=a("Frame",{Name="Join",BackgroundTransparency=1,ClipsDescendants=true,Visible=false,ZIndex=j},i)
k.Ring=a("Frame",{BackgroundTransparency=1,AnchorPoint=ab(.5,.5)},k.Clip)
local function l(m,n)
local o=a("Frame",{BackgroundTransparency=1,Position=b(n,n),Size=d(1,-n*2,1,-n*2),ZIndex=m},k.Ring)
a("UICorner",{CornerRadius=am(.5,0)},o)
return a("UIStroke",{},o)end
k.GlassStroke,k.RimStroke=l(1,0),l(2,1)
f(k.RimStroke,{Color="Rim",Transparency=bh})
f(k.GlassStroke,{Color=function()
return a4(ad(0,k.t))end})
function k.Place(m,n,o,p,q,r,s,t,u)
m(k.Clip,"Visible",p>=1)
if p<1 then
return end
local v=3
local w=if n<=a_ then not o else o
local x,y,z,A
if n%2==1 then
x,y=w and q-p or s-v,n==a5 and r or t-p
z,A=w and 0 or p+v,n==a5 and p or 0
m(k.Clip,"Size",b(p+v,p))else
x,y=n==aQ and q or s-p,w and r-p or t-v
z,A=n==aQ and p or 0,w and 0 or p+v
m(k.Clip,"Size",b(p,p+v))end
m(k.Clip,"Position",b(x,y))
m(k.Ring,"Position",b(z,A))
m(k.Ring,"Size",b(p*2,p*2))
m(k.GlassStroke,"Thickness",math.ceil(p*.45)+v+2)
local B=ag(af((y+p/2)/ad(1,u),0,1)*20+.5)/20
if B~=k.t then
k.t=B
k.GlassStroke.Color=a4(B)end end
return k end
local function bK(i,j)
i.BorderSizePixel=0
f(i,{BackgroundColor3=cI"Cards",BackgroundTransparency=c3})
ap.Corner(i,j,"CardCorner",12)
f(a("UIGradient",{},i),aY("Cards",90))
return f(ap.Border(i),{Color="Rim",Transparency=c4})end
local function a6(i,j,k)
local function l()
return not k and c.Painted.Fields end
i.BorderSizePixel=0
f(i,{BackgroundColor3=function()
return l()and ao(1,1,1)or g.Field end,BackgroundTransparency=function()
if l()then
return.12 end
return ah(g.FieldTransparency,.5+.4*ad(bH(),g.Field.G))end})
ap.Corner(i,j,"ButtonCorner",9)
local m=a("UIGradient",{Transparency=aO(0,0,1,.35),Rotation=90},i)
if not k then
f(m,aY("Fields",90))end
return f(ap.Border(i,.78),{Color=bI})end
local function cJ(i,j,k,l)
local m=e.Registry[i].BackgroundTransparency
local function n()
local o=m()
return k.Disabled and o+(1-o)*.5 or o end
f(i,{BackgroundTransparency=n})
return function()
l.TextTransparency=k.Disabled and.5 or 0
i.BackgroundTransparency,j.Transparency=n(),k.Disabled and.9 or.78 end end
local function ch(i,j,k,l)
local m=a("Frame",{Name="Fill",BackgroundColor3=ao(1,1,1),BorderSizePixel=0,ZIndex=j},i)
f(a("UIGradient",{},m),{Color=k,Rotation=function()
local n=c.Painted[l]or c.Painted.Accent
return n and n.Angle or 0 end})
return m end
local function ci(i,j,k,l)
local m=f(a("Frame",{Name="Knob",AnchorPoint=ab(.5,.5),Size=b(j,j),BorderSizePixel=0,ZIndex=l},i),{BackgroundColor3=function()
return(c.Current.paint.Knobs or g.Knob.G>.5)and g.Knob or ao(1,1,1)end})
if k then
al(m,k)end
f(a("UIStroke",{Transparency=.65},m),{Color=function()
return c.Current.paint.Knobs and c.Luminance(g.Knob)<.2 and ao(1,1,1)or g.Ink end})
return m end
local function cj()
return c.Painted.Tabs and.25 or.62 end
local function bj(i,j,k,l,m)
local n=f(a("Frame",{Name="Lens",AnchorPoint=ab(.5,.5),Position=ae(.5,.5),Size=ae(1,1),BackgroundColor3=ao(1,1,1),BorderSizePixel=0,ZIndex=k},i),{BackgroundTransparency=cj})
al(n,j)
f(a("UIGradient",{Transparency=NumberSequence.new(0,m and 0 or.63)},n),aY("Tabs",0,a3))
if l then
f(a("UIStroke",{ApplyStrokeMode=Enum.ApplyStrokeMode.Border,Transparency=.6},n),{Color="Accent"})end
return n end
local function bL(i,j,k,l,m)
local n=a("Frame",{Name="Tile",AnchorPoint=ab(.5,.5),Size=b(k,l),BackgroundColor3=ao(1,1,1),BorderSizePixel=0,ZIndex=j},i)
al(n,m or 8)
f(a("UIGradient",{Rotation=45},n),{Color=a3})
return n end
local function c5(i,j)
local k=ad(i.AbsoluteSize.X,i.AbsoluteSize.Y)
local l=f(a("Frame",{Name="Pulse",AnchorPoint=ab(.5,.5),Position=ae(.5,.5),Size=b(0,0),BackgroundTransparency=.72,BorderSizePixel=0,ZIndex=j or 5},i),{BackgroundColor3="Accent"})
al(l,999)
ac(l,h.Move,{Size=b(k*1.3,k*1.3),BackgroundTransparency=1})
at(h.Move.Time,function()
l:Destroy()end)end
local function ck(i,j,k)
local l=a("TextButton",{Name=j,Text="",AutoButtonColor=false,BackgroundTransparency=1,AnchorPoint=ab(1,0),Position=d(1,k,0,13),Size=b(aa.HeaderButton,aa.HeaderButton),ZIndex=20},i)
local m
local function n(o)
if not m then
m=f(a("Frame",{Name="Plate",AnchorPoint=ab(.5,.5),Position=ae(.5,.5),Size=d(1,-6,0,24),BackgroundTransparency=1,BorderSizePixel=0,ZIndex=20},l),{BackgroundColor3="LensTint"})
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
local function c6(i,j)
local k=a("TextButton",{Name="Close",Text="",AutoButtonColor=false,BackgroundTransparency=1,AnchorPoint=ab(1,0),Position=d(1,-10,0,10),Size=b(18,18),ZIndex=30},i)
local l=f(a("Frame",{Size=ae(1,1),BackgroundTransparency=.9,BorderSizePixel=0,ZIndex=30},k),{BackgroundColor3="LensTint"})
al(l,6)
local m=f(a("Frame",{AnchorPoint=ab(.5,.5),Position=ae(.5,.5),Size=b(9,2),BorderSizePixel=0,ZIndex=31},k),{BackgroundColor3="TextSecondary"})
al(m,1)
k.MouseEnter:Connect(function()
ac(l,h.Hover,{BackgroundTransparency=.76})
ac(m,h.Hover,{Size=b(11,2),BackgroundColor3=g.TextPrimary})
ar"Hover"end)
k.MouseLeave:Connect(function()
ac(l,h.Leave,{BackgroundTransparency=.9})
ac(m,h.Leave,{Size=b(9,2),BackgroundColor3=g.TextSecondary})end)
k.MouseButton1Click:Connect(function()
j:ClosePopup()end)
return k end
local function bw(i,j,k,l)
local m=k.Axis~="X"
local n,o=m and i.Position.X or i.Position.Y,m and i.Size.X or i.Size.Y
local p={Whole=true,value=0,velocity=0,target=0,targetFn=nil,length=k.Height or k.Width,press=0,pressVelocity=0,pressTarget=0,holdUntil=0}
local function q()
if p.targetFn then
return p.targetFn()end
return p.target end
local r=aG()
local function s()
local t=aj(p.velocity)
local u=ah(k.MaxStretch,t*k.StretchPerSpeed)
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
local y=ah(1,t/700)
l.ImageTransparency=k.FlareRest-(k.FlareRest-k.FlarePeak)*y end end
local t,u=-1,0
function p:Step(v)
if t~=ak.frame then
t,u=ak.frame,q()end
local w=u
self.value,self.velocity=ak.Solve(self.value,self.velocity,w,au.Move,au.Give,v)
self.press,self.pressVelocity=ak.Solve(self.press,self.pressVelocity,self.pressTarget,au.Quick,au.Give,v)
if os.clock()>=self.holdUntil and aj(w-self.value)<.05 and aj(self.velocity)<.5 and aj(self.pressTarget-self.press)<.002 and aj(self.pressVelocity)<.02 then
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
ai(n,l)
i[m]=true elseif l.Parent and not l:FindFirstAncestorWhichIsA"ScreenGui"then
ai(j,l)end end
ay.New=j
ay.Look(i)end
function ay.Add(i)
ai(ay.New,i)
if ay.Due then
return end
ay.Due=true
at(0,ay.Sort)end
local function cK(i,j)
local k=a("Frame",{Name="Chevron",AnchorPoint=ab(.5,.5),BackgroundTransparency=1,Size=b(10,10),ZIndex=j},i)
local l={}
for m,n in ipairs{45,-45}do
l[m]=a("Frame",{AnchorPoint=ab(.5,.5),Position=d(.5,0,.5,m==1 and-2 or 2),Size=b(6,1.5),Rotation=n,BorderSizePixel=0,ZIndex=j},k)
ay.Add(l[m])end
return k,l end
local function c7(i,j)
local k=a("Frame",{Name="Check",AnchorPoint=ab(.5,.5),Position=ae(.5,.5),BackgroundTransparency=1,Size=b(12,12),ZIndex=j},i)
local l=f(a("Frame",{AnchorPoint=ab(.5,.5),Position=b(2.9,7.3),Size=b(0,2),Rotation=45,BorderSizePixel=0,ZIndex=j},k),{BackgroundColor3=aF})
local m=f(a("Frame",{AnchorPoint=ab(.5,.5),Position=b(7.3,5.6),Size=b(0,2),Rotation=-50,BorderSizePixel=0,ZIndex=j},k),{BackgroundColor3=aF})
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
at(.08,function()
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
return g.Accent end
if i==2 then
return g.Warning end
return g.Danger end
function av.Clock(i)
i=ad(0,ag(i))
return string.format("%02d:%02d:%02d",ag(i/3600),ag(i%3600/60),i%60)end
function av.OnTick(i)
ai(av.Listeners,i)end
function av.Tell()
for i,j in ipairs(av.Listeners)do
e:SafeCallback(j)end end
function av.Start()
if av.Running then
return end
av.Running=true
task.spawn(function()
local i=aX.LocalPlayer
if not i then
return end
local j,k=pcall(function()
return aJ"LocalizationService":GetCountryRegionForPlayerAsync(i)end)
if j and typeof(k)=="string"and k~=""then
av.Region=k end end)
local function i()
av.Ping=c1()
av.Tell()end
local function j()
if e.Unloaded then
return end
i()
av.Timer=at(1,j)end
task.defer(j)end
local cl,a7={},nil
function av.CountFrames(i,j)
cl[i]=j or nil
if next(cl)==nil then
if a7 then
a7:Disconnect()end
a7=nil elseif not a7 then
local k,l,m=0,0,.25
a7=ba.Heartbeat:Connect(function(n)
k+=1
l+=n
if l<m then
return end
av.Fps=ag(k/l+.5)
k,l=0,0
if m<1 then
m=1
av.Tell()end end)end end
function av.Stop()
table.clear(cl)
if a7 then
a7:Disconnect()end
a7=nil
if av.Timer then
task.cancel(av.Timer)end
av.Timer=nil end
local bM=aM.."/setup.json"
local az={TabOrder={},Folds={},FontFamily="Gotham",Pill=""}
local function bk()
if typeof(writefile)~="function"then
return end
pcall(function()
if typeof(isfolder)=="function"and typeof(makefolder)=="function"and not isfolder(aM)then
makefolder(aM)end
writefile(bM,bU:JSONEncode(az))end)end
local function c8()
if typeof(readfile)~="function"or typeof(isfile)~="function"then
return end
pcall(function()
if not isfile(bM)then
return end
local i=bU:JSONDecode(readfile(bM))
if typeof(i)~="table"then
return end
for j,k in pairs(i)do
if typeof(k)==typeof(az[j])then
az[j]=k end end end)end
local function c9()
az.FontFamily,az.Pill,az.SoundEnabled,az.SoundVolume,az.TabOrder,az.Folds="Gotham","",true,.6,{},{}
if typeof(delfile)=="function"and typeof(isfile)=="function"then
pcall(function()
if isfile(bM)then
delfile(bM)end
if isfile(bX)then
delfile(bX)end end)else
bk()end end
function e:SetLanguage()
return true end
function e:T(i)
return i=="factory_reset"and"Factory Reset"or i end
local bN={{Name="Gotham",Font=Enum.Font.Gotham,Weights={400,500,700,900}},{Name="Builder",Font=Enum.Font.BuilderSans},{Name="Roboto",Font=Enum.Font.Roboto},{Name="Nunito",Font=Enum.Font.Nunito,Label=11},{Name="Ubuntu",Font=Enum.Font.Ubuntu},{Name="Source",Font=Enum.Font.SourceSans,Label=12},{Name="Titillium",Font=Enum.Font.TitilliumWeb,Label=12},{Name="Josefin",Font=Enum.Font.JosefinSans,Label=11},{Name="Oswald",Font=Enum.Font.Oswald,Label=12},{Name="Merriweather",Font=Enum.Font.Merriweather,Room=1.08},{Name="Fredoka",Font=Enum.Font.FredokaOne,Weights={400}},{Name="Mono",Font=Enum.Font.RobotoMono,Room=1.12}}
for i,j in ipairs(bN)do
j.Family=Font.fromEnum(j.Font).Family
j.Weights=j.Weights or{400,700}
c.Fonts[j.Name]=j end
local cm={[100]="Thin",[200]="ExtraLight",[300]="Light",[400]="Regular",[500]="Medium",[600]="SemiBold",[700]="Bold",[800]="ExtraBold",[900]="Heavy"}
local function bO(i,j)
return Font.new(i.Family,Enum.FontWeight[cm[af(ag(j/100+.5),1,9)*100]])end
local function da(i)
if i.Learned then
return true end
local j,k=pcall(function()
return bV:GetFamilyInfoAsync(i.Family)end)
if not j or typeof(k)~="table"or typeof(k.Faces)~="table"then
return false end
local l,m={},{}
for n,o in pairs(k.Faces)do
local p=typeof(o.Weight)=="EnumItem"and o.Weight.Value or tonumber(o.Weight)
if p and cm[p]and not l[p]then
l[p]=true
ai(m,p)end end
if#m==0 then
return false end
table.sort(m)
i.Weights,i.Learned=m,true
return true end
local function b4()
local i=c.Current
local j=c.Fonts[i.font or az.FontFamily]or bN[1]
local k=i.set.Weight or 500
local l=ah(900,k+200)
local m=j.Name..k
e.FontFamily=j.Name
if ax.Id==m then
return false end
ax.Id=m
ax.Bold,ax.Medium=bO(j,l),bO(j,k)
ax.Mono=if j.Name=="Mono"then ax.Bold else bW
ax.Room=(j.Room or 1)*(1+ad(0,l-700)/200*.08)
e.Scheme.Font,c.Synced.Font=ax.Bold,ax.Bold
return true end
function e:SetFontFamily(i)
local j=c.Current
if j.font and not self:_mayRestyle()then
return true end
az.FontFamily=(c.Fonts[i]or bN[1]).Name
bk()
if j.font then
j.font=nil
c.Save()end
if b4()then
ap.Apply()end
bf()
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
local E=af(C/2,ah(C,i),j)
local F=l:ToLocal(aH:GetMouseLocation()).X
if F<x.X or F>y.X then
F=(x.X+y.X)/2 end
local G=E/2+ah(k*.8,(C-E)/2)
F=af(F,x.X+G,ad(x.X+G,y.X-G))
local H=a("Frame",{Name="Pour",BackgroundTransparency=1,Size=ae(1,1)})
local I=a("Frame",{Name="Cut",BackgroundTransparency=1,ClipsDescendants=z,ZIndex=2,Position=z and b(-4000,t and A-4000 or A)or nil,Size=b(9000,4000)},H)
local J,K=z and 4000 or 0,if not z then 0 elseif t then 4000-A else-A
local L=a("Frame",{Name="Inner",BackgroundTransparency=1,Size=b(o,p),ZIndex=2})
for M,N in ipairs(m:GetChildren())do
if N:IsA"GuiObject"and N.Name~="Specular"and N.Name~="GlassEdge"then
N.Parent=L end end
L.Parent=m
a("TextButton",{Name="Catcher",Text="",AutoButtonColor=false,BackgroundTransparency=1,Size=ae(1,1),ZIndex=0},m)
a("Folder",{Name="PopupCatcher"},H)
m.AnchorPoint,m.ZIndex,m.ClipsDescendants=Vector2.zero,2,true
m.Parent=I
local M=bu(I,20,"ShadowTransparency",0)
M.AnchorPoint=Vector2.zero
local N=z and{bJ(I,3),bJ(I,3)}or{}
local O=aG()
local P,Q=t and 2 or 4,t and 4 or 2
local R={F-E/2,A,F+E/2,A}
local S,T={0,0,0,0},{R[1],A,R[3],A}
local U=true
local V={Shell=H}
function V:Step(W)
local X=(R[P]-A)/(w[P]-A)
T[P],T[Q]=U and w[P]or A,U and X>.86 and w[Q]or A
local Y=af(if not U then X*1.1-.25 elseif D then X*1.1 else X*1.25-.12,0,1)
if U then
Y=D and Y^.6 or Y*Y*(3-2*Y)end
T[1]=F-E/2+(w[1]-F+E/2)*Y
T[3]=F+E/2+(w[3]-F-E/2)*Y
local Z=false
for _=1,4 do
local aw=T[_]-R[_]
if aj(aw)>.12 or aj(S[_])>3 then
R[_],S[_]=ak.Solve(R[_],S[_],T[_],U and _%2==0 and au.Move or au.Quick,1,W)
Z=true else
R[_],S[_]=T[_],0 end end
return Z and(U or aj(R[P]-A)>3)end
function V:Render()
local W,X=ag(R[1]+.5),ag(R[2]+.5)
local Y,Z=ad(W+2,ag(R[3]+.5)),ad(X+1,ag(R[4]+.5))
local _,aw=Y-W,Z-X
local aA=aj((t and Z or X)-A)
local aC=U and ah(28,_*.34)*af(1.3-2*aw/p,0,1)or 0
local aD=ag(ah(ad(s,aC),_/2,ad(aw,4))+.5)
local aE=z and ag(aD*af(1-aA/6,0,1)+.5)or 0
local aN=t and X or X-aE
O(m,"Position",b(W+J,aN+K))
O(m,"Size",b(_,aw+aE))
O(r,"CornerRadius",am(0,aD))
local aS=ag(af(1-aj(R[P]-A)/(z and p or aj(w[P]-A)),0,1)*18+.5)
O(L,"Position",b(0,w[2]-aN-B*aS))
O(L,"Size",b(q and o or _,p))
O(L,"Visible",aw>26)
O(M,"Position",b(W-20+J,aN-20+K))
O(M,"Size",b(_+40,aw+aE+40))
for aT,aU in ipairs(N)do
local a0=if aT==2 then y.X-Y else W-x.X
local a1=ag(af(ah(a0,aw*.5,k*(1-aA/4)),0,k)+.5)
aU.Place(O,t and bv or a5,(aT==2)~=t,a1,W+J,X+K,Y+J,Z+K,t and 4000 or aw+aE)end
if not U and not V.gone and aj(R[P]-A)<=3 then
V.gone=true
task.defer(function()
if V.Gone then
V.Gone()end
H:Destroy()
if e.Unloaded or not n.Parent or n:FindFirstChildOfClass"UIScale"then
return end
local aT=a("UIScale",{Scale=1.025},n)
ac(aT,h.Move,{Scale=1})
at(h.Move.Time,function()
aT:Destroy()end)end)end end
function V.Fit(W,X)
if X then
w[2]=X elseif not t then
W=ah(W,l.Holder.Size.Y.Offset-w[2]-8)else
W=ah(W,w[4]-8)
w[2]=w[4]-W end
w[4],p=w[2]+W,W
ak.Wake(V)end
function V.Close()
U,m.Interactable=false,false
ak.Wake(V)end
V:Render()
ak.Wake(V)
return V end end
local bl,bP,bQ,cL,cM,cN,aD,cn
do
local i="iVBORw0KGgoAAAANSUhEUgAABAAAAAEYBAMAAAAwjpnhAAAAG1BMVEX///////////////////////////////////8HBRbfAAAACXRSTlMAKFB9r+taqv8mVsscAAAcaUlEQVR42u1dPXPcRrY9AKmmI7vJQHa0DzMBxdA/wT/B8UbQBEOFJAPtWAHXYiDPMpCYPWqCITbZ2OvV5rIk59RXFTnBEPrYKlvBqCnZr5awDbygu9EXPRiSkvbVC3BPlaTRDNBfuH37nntvNwBGoxEEEsXbz/H7PoD5L/DbvQh5CiCQKI693x6YP3fNzaG51n5+HiF/acp4Zu59KFH88iV+vfMFfrv/OX5/RO4JJIo35NonpGz7+1tzz8sv8NsPX+LXb73flfl84Uv8+h1puzL//vIlfv27+f+8KeM7rw1N7n/Ic6DZYAFgAWCwADBYABgMBoPROD9AaDgm5biWAysAc4YHX/gSv/7jc/z+2PDSZ4bDWj45T+6134cR8n8Z7urz1GPz502E/IXhwPcNbz4m/DbwOOy3hHc/83iw/xvl8bb9T0g7Kcduav/ZBmAjkMECwGABYLAAMBgMBqNZfgDLH20s/LkXr6Yc9M4X+O17wmGPSRzbj5Nbnmzj2P809dgybfz8GanD5+AWlovD49m0jSBlpuTeecOv92mnSRv+1fD+sw3ARiCDBYDBAsBgAWAwGAxGs/wAln9Sf8D3hIsGJGa973HcZybv3HLcOZL37ue873u89iHh0Y89nqu8+9+QmL3ltD7/fenl9Nsyfib9+47EyZVpx5OG959tADYCGSwADBYABgsAg8FgMJrlB5gzPPQxyXn3Y+J2f/sPJrf8occzHxgO+oJwWspT52ti5ZRn+zw59PgsCMd+WbOHXnl10DJsLH3uc/z+lPD1fVJ3k/vPNgAbgQwWAAYLAIMFgMFgMBjN8gP4nPGxt0fd/mb3lz8l+e3HHk99bH6/4+W4/0zy6v14NuWxDzwui5oyvvX4scUFUi/No/c/0/bVceam9Z9tADYCGSwADBYABgsAg8FgMJrlB6Dn5f3Ly2/3c8gpz/X3nM8TDkrPvafxaHpGneXYNu/9ufkzK6ZOc9x9/k7rp5z8kbf//h7pI+XYTe4/2wBsBDJYABgsAAwWAAaDwWA0yw8wR/a9v/Ti1cfeeXr0vPwXJG7+xsulpzFoe6/dQ1+X8055bN25dqFXdt1+evrbQ+8sP//cvbCmrU3tP9sAbAQyWAAYLAAMFgAGg8FgNMsPQPPev4U7T+4F2QdPuaOfv055aUjO05vzeHJaw3mDmt9D8s69Z179LwjP9cu84J3JX/fePxvHf1Lzjr+m9p9tADYCGSwADBYABgsAg8FgMJrlBwi899/d9+LNlOs+IWfl7cOdcffkjHPyAu899995HHauJsf+Xg0Pfu7ltVfWMu9sv5+9c//pOXkXPL7c5P6zDcBGIIMFgMECwGABYDAYDEYz/QAK1fPzH3k81L5Pz+5RD2fw1JeGK//dy5m3efVPyD76hzX1Uj4czHh3H83lT0n7fiDv/rvr8XyF6vn+d0kdTe4/2wBsBDJYABgsAAwWAAaDwWA00w9wbN6P9y3c2fiPPa76xvDZO4TrWh7s55/freGyPxMO/Ii88/4ZaQPlqXM19aek3J+99/GlpC1PvDZa3v625rz+JvefbQA2AhksAAwWAAYLAIPBYDCa5wewPPMXkvNuuWpKeOYzwlN/IPnt/jv0Qo/bnhbLDma8n2+fNtKLy9+r2U8P0uYX5t/nXswepIy7mM4FaGL/2QZgI5DBAsBgAWCwADAYDAajmX4Aeg6ePUvugbfH3HJImvdel3d+l3DN0NsLb/mqPevumVe+5cnzpO7jGk79xIu5/+zlxd/zyg69WP63mH4nQBP7zzYAG4EMFgAGCwCDBYDBYDAYzfMDHHt72Z97+ef0d8slvyc8lvLZN+S8e1qG5bk23v2IxMPf1Jyb99iLx9PzDPdpBwgHp1z6qRdXD0m/7Dl5c9479prYf7YB2AhksAAwWAAYLAAMBoPBaJYfYK7mXfUvyBn4Kfk+RTWP/WXNeXtvzPf3yRn7d+Fy5S3nnSO5689r4uKUu77w9rTPezF3W/9bL/d+znvHXh2Xbnr/2QZgI5DBAsBgAWCwADAYDAajWX6AeRLbfl6TG3/f46D0jLv7hE9SjnqPxMSfeWfi75tr7B77O2SvuiJ1759SluXvT2e8Q8/W9fSUvfa0H03uP9sAbAQyWAAYLAAMFgAGg8FgNMsPQOPbL0gu+hyJZdPceMsv75D98288jhp4OfbPZuzDv1cT6647J4+CnqEPTMfE7Zn792e8/4/eQ7l1U/vPNgAbgQwWAAYLAIMFgMFgMBjN9ANQf4DNRX9qzsSn587TveePavLZQ8KjHxpO+v2MfHcbU39Yc/884bL++/vou/UsN35E8vRnvffvrfnuqXc+QJP7zzYAG4EMFgAGCwCDBYDBYDAYzfIDhF5M+njGO/AoB73v5dQfe7FwhWqcuu7d9ve9vezweLJ/Jj688uGV7b9b7wGJ1ytU3w0wT/jydw3vP9sAbAQyWAAYLAAMFgAGg8FgNMsPMF/DFe25+HXn2lNO/EvN/vSAvNvu6Zf49Z/kHXsK1f3pj8mf/RqOO0fi17QM+m69u6Revw4aU98nnN5/D2CT+882ABuBDBYABgsAgwWAwWAwGM3yA9iY+EvCh/3c+G9RjTtTruzz4NDLofc5qOWnD8hZeX83OesPPa5N75/3zu+/QM7YA6oxd8uL35L2+7F+G5f/oeH9ZxuAjUAGCwCDBYDBAsBgMBiMZvkBaGz5ey8f/iV5Px09D+9nw0lfkn/ve/ntc+S9efe8OLqC28P+xDsvP6w51y6oybu3mK/JnZ/33tt3z+PIdA//44b3n20ANgIZLAAMFgAGCwCDwWAwmuUH8PeX07ixf+68ve4t2eP+qGZ/vS2H5tfvexX78fjU47mhudeey3+ftIGeaQDC048Jx/7OO/+f5sS/8c7sb3L/2QZgI5DBAsBgAWCwADAYDAajWX6AeZKbrmoumPPOxT/28uK/q4l1W25613y+QPLn6f75fUzH4cu1ycu7rzvDz7ZvH9Xz9uYIP39EOLbv87C59U3uP9sAbAQyWAAYLAAMFgAGg8FgNMsPQHPj7bvujsk75uj+9pc1e9R9nmpz52ks3M+N9/nwI3JP6nHhlyQeTtuS1nDfhzUc+SmJx8/XtKPp/WcbgI1ABgsAgwWAwQLAYDAYjGb5Aea98+oUqjny9kz8CyT2TfPm7xLOmqKaGz9Hzqmb987he0HevXffe5ceCFd+a77zz8Xz4+j+2fl++22M/DnJk39Zc15f0/rPNgAbgQwWAAYLAIMFgMFgMBjN8gNcIDzXf7+dz0EfGK5p95q/Je+1u+PxUPruPHqvhT0nz49xBzNy5FOPH6ua32hM/rlp4y81+/ODGp7e1P6zDcBGIIMFgMECwGABYDAYDEaz/AD+u+hDbz+5fX/eY+8sPHpm/g/eu/Us6Jn5dz0eSnly3Tl6ATmnz56n9w+St3/s5fY/IvnuIcmz98/8V4QHz5MYfFP7zzYAG4EMFgAGCwCDBYDBYDAYzfIDXPgSv/7T5Lw/J3nvinDhl2R/+kMvt93msz8ke+OVx4ln7aNPCYdNPQ6sUN3/Tjn5vse1KY+ndRyTmD59D6CfD9Dk/rMNwEYggwWAwQLAYAFgMBgMBoPBYDQEQfmpmyXvXYr449S94vInr85V4AfUO6OOuhKrl4rYfKBX6ttEPPBKw+Bc3QC8C/WgTA3N9NfdwTnHVNdT7Z2I8QEPjgjAwnUcvG9Bqy3/XrEhARSHyXvce+7HP6OOup4sXAfw4469c6v8wV3ZkzhIILaQX6s2D+dpoNiauu7KH66VfxP0cZBUv+7n12oLrKlWbMia9tXdf17M25LXgZU4Oe0JifXF8svJNh3dln+vfjYILlVLXG1VbwSAFnCp0u2yN39aPHXkZ9QBrAPSv/Y6AHxmr+y4X5bLTkjgErABhGs71fGdMTBnU+zu4idplHtNmWqdqL15g7SNfCuB0LXGjEH4zeF7KwHrB+jIIq2rEVdatiUd9/yxtFYZ3SLFSuy1Uz8d7/lj6arf+yINYtqc8IapeBGITmn5hkShCuXVASzIAhe9azvA5MiNaFSMDZwf5DImKlgTspiQu0ULxeQI1c4BotuNvRqy8Xg8rj6FIdqLYRujqQGXQFcGXaeEg5phl4WyI0G/xaTSL4licqQQLH+oI0hEOBwijKfnmXsGladBBmkDxeFuRQIWJCYKqjhCQAWlBQBLsbcEHQ69KaFbIaLTG74gMflKFf1qHQDWcZhOd+Jg+/am7Z/AycAgRXlzvn0TFzs43E4DIjjF4fbtXnVqiNWtdnul69UxGAy8pTxLASD35mZcKAHRlkE7ni0A3V6Ew5sIb3Sn+rEDJOT/k6+2b/fHmJaVdxSADvIkq1MBHUx6qRm2/M846Gm4QRIbsjhMMFTk5nVMdmSugpMjfEqLKg42lVdHgCSrTFg72h3kvcqo976pTLt1s5rcrtQBLMg8iaY6+WMCZH82MtxB6maprTvKkKVhlCdIXN8ibWHspnRqdFoA0D51yIX+dbypJy5teOFfGwOegum1JSZJliL0a5kkHeRkmdBjMNh0c1f0+gbfxOcXABEVI2CoplWAzN2iPXJtd4O0IXGYANlNJ4ULMt8OMRpC3k7J9JTFYZLdVETcV7vdtRxQQXe1SzRnGAMiqujO7lZLBu2KkrENq9QBrGMkkFU7sYYddGOcYMF0VnQN4nLklAD2gFdAXLjBMWvrkIjtlQjFeKz8SSdWr5LBCwMAyAdZGgCIKipOBcjGqqALhqcCpTaydsdAuFaZjdsiwsiSGKHHQMRwc1dslWUFK/G5BWADPyVAdguXpgQgO/3+K9JYatlmOSTrGCHWM3vopqeQRQJkyq34V1rttgSggnbLiHqBWHcmRJ4462i1rf91XVp38jGkKmBB5gmQ+lIM0V4GrN4K2iXc4AcxCkBByFIAYqu/MxVQtXs4GPTH1QVzdau1tOLsmyKIgSirsfJ0dQNVlAuGbyYixuuxntnjo4p2jHI9LhvGKNNj0FkBdm0DO7Sg5fMKwKrMdwDgJA1u+DZa6jpSp+oiTOwgWT0kZJ4gyoE0QOYsvACvAGDPiXsEACNg6FZ+YNmoAIycqhYtFOODzbEzNIR0a2tGrch1jKYCXAKZXmYTxJgR/1qVwUp/C1jpb8nwqlsWIHrfxIAT2w4m2wmAQWXB1GzBt3A/6vejAAAUnVFJMNU6z2jN/2KkY3C7KsoZYozQkXqwojwRV2NEcA0UUWFX6d5mjUKvFwDRstOJ2oHdbtlC0/6LlwFoxYkaQpgd6Wcb4BUEMiAJYvK8A11MUX4hkI9fjxMgG7+emI6eINQqIJ8kIkLibLFBkg2G5aAbaRqOPJlakHmCGD4pUjhRZPkdE+h7tYFacpzYSf+GDC6RKkRklx5qGCy0tDVekqMCy7iiP96ozEoBFIhtyzVSdU7HBxRknljzWOAVwiUJhQQY6ukUwBHC7NYUHZ7hB+iUpmqWRstOpvsHibbyTQOXlgDRrtgxIQiv39syhEoBSPVllJLppYLYfyNT7cCtXWm0jOFWGCfbKM0da4shG25ITYJ1HcYHRurQK0PuO7sUoD52wjeo+GWqDlGip0MkWJBAsLZTim2HLD1by67a/BqAK5FdjDIlu+Y5hatRhQmkUy5IqE/OabIrKBl/hCLQzVOIITHJAWTqY2NTu6tPziMAIYCIrqdGrBda0B6alS2jbbN0tiFrFZTUxl5iL5N09Zx2QiawKtbei6FVAaRZHfyU6Ouym0YFlHVUV2htAUTZezhENbnJe71er2cHrgAu42ATF5GpchkmS0/oXA/XAGBXlfaoQhuTXq/XO0JLaysyerL6BBIE52ymRILlCEeGUCZIkGKwbUxLAHEOLJSKSYlzCYAol3GnxnEZr8cwFoF5DrvjI+PwGJ3eykL3Ss8kIgBx1SIqEMOqWK1utZgZK0BYvSSifMdelxm9KwvPriYKQOB/qqtUOeJBuRhrO1qcvkbGAGSeaEteGLU7ciXsWfp2GT/pD7dKXbSbQq8VtxUK51nsbiABLnYrjgFX0NnIESL/aznO/9ZcQsSEl11etlGD8ywtoa/Gy1H7y2ATQQcoSn/sYM84PM7wO2bmWWdKEK9FYS0ERdZJo2KJ9epUQDGyTRy566zXqDLJk4oCAJbajjGKXgwnACWhWnZ/z0ahWRCx2kJaQmF9Y9I+4hMn7kPbxB0cOl9GW+bI0rBNfRoFcB5drbVklgIjrTtlVq5mnRUznajF0I7Po1nCejVuzeuoOPjqHd3M2mbMq/PcrdSXSwHI0jC2KlZEzgwxKiCzFcdISlVsLGZRFW5bh7YAMkqtxYaUmVU7xDoM/Efd7/f7/Sjs9/v9vi09oKtvlRiKyAg4ACFPrPdnhxCSVGvjgjBFaVkP8WlEM5fU6ZEVwO7RQRLn3hhEdpAl0IveyS04XyqnqnGUfB0nGG5hKsrQ9S2YmoZ2YVzdQdcNYqY+iRPjDbBWlITME6T/5dYZaBPQGaOGJ5fXpVGc6DoGZYuCKjfcjIGli6W3XEFJYPhHICrqbL0aq8YNrfpYe4akx9k7GJXGW2CWr06AvDqXL/+BFN0C8Pp1AmSbnQhYsW1/ZXlgF6dHnjvIANyGKFshjJZR0jhNZC5MuChOxsmVdwgGrbbbbep3zLEMZGqKUIl2u92+dLo9tdRuy6Dd1n+3yiFRwaVYbJDVO4O0KjYEsa2cL8CyHaKK98o64rJFpo7QSFE2GAyU854n2MEasgQLOHGezBgQzsuVVTSKmeZJAKgwFlHhHGJZyQYTU0ppeouoqCjQqflbTA40wc92N8cKsWm7MgK32i77NMvnYgTNWJUKW+aJTSZ2EmRZChQJxCUMkLzDEhB4Ki/TXoR81tr4HhgiWNmSGJ19nbYCxLsGOOKchEky061JAuT4LAbEdechzLFciQlA5Y4FpGRl2cPKFl5ZfVuqXc0Gi9KMc0pBz8Re36UcYKV/w1csZKgnibZiq66IWgWQJ9Be8h0rU6aYwbYjgLtp/hUQFO+4BER5ipAGUZRc6S7KKQHIxr4FNi0dE4WlT44ALH1yhKClXJEACH8TSK2KLWCD3CLLjC9gIyCRR6uKcRmJqSMpW2TrCLp2ebLP9jK2tXtj5epxi0TmMiWvBovFWeaNxImS2opX9BmKKE+mJyiRP08PhHGCDEEbN0YJgO7iojZds7HR+gEQkD7NUAAjXImuBot2Wko6FeOKgOJEC+jZiQylEZh5xv2uQnuxxow8DwsYDBQGg8FAFfRak8Bxg4h0qWKL0q/auWFVgFksNN22qtiuwpkLvpZ17AXtdnul8jBkjtUbwBBYaoEqn9dYWsTrs0jAReCmKg6nbGXjDioc77XfaRqQecGIIgGwCSBciQHRXgR0YN/EkPcQ4zK2bZ+CWQpARFhaLOkRMudDdHYBhq8oM3pXFuBws6qzzo2s6uwvVdOqxORgk4SuRZQnVsVmpV9VGhY4LJ/XHmLY67SP2V9qTR1FORWsv07ITLTCGNmfAeBHMii3UyDfPqMnKgCy/lcJWV1kxUpAjeWgp09v0/3noPeVDpaMFfTSg2JysO3bo3m9DqIKoAOUSXAZJHa3PZGEArKdd3lcswUg643HlNW8CxG05lFGQt0tTLaTjIauMQJOFFDsOH4PVZqAeUL8BfY6q9uF77HRIzw+8rSx0oN4snk0OagMzO54fGYmnQsBRZ6ZMqIzVc96/R2xcaecD9mgP07DGFEx/mo78Y0qJ9LUdivtVKMADsZjS49LP5/odnsRmfLCxmuKDxIAYDB4L2tPBaZqgdSNyIKZcFlqu6otf61i3Zy2JqBzumvtoK9bMI+26mC2dWSDwV+RVBz2KhvjIoDs9nbi9+7MnpQhoAXPdC15cFLz3ZQAkB8Ge4DA4WBKa14kgXfi0xGeAsgT12w7BmKr3aapYmKj3W63L8UfqgFq3NYAsNrv9/v9r9GPvbZW5k15Yxldv+wijhdpP7WKdeaLZYERpQWXYn2dsGkAiqomEsFHnPsm2iB97/2PZZTpsnmIU0vP7BkL532KTx9RragETWKQfuzIKgAqh0bL6nXBLmcS6Ghba/k/IQA1KMnKJWeiW9nQrdXzRuqyAxsJIa6+oFTtq3+KAaD7p26H2BthnKUg6QxZGizHxq1nSjFzUxge/grU7CAKABLYwxrE1fcRAGuZOAurGl4x/K8yY203Nqx4RGVHTIA9nKE1p+UO6CCpKoAaWZLFmC5nIsJkPB4jjKl35T0FYNqv4QYg0KuMS/Jcbbn2Z0poz6v1/JI0rb1y9oatRWMVt8s1TESAxBA5CbcPES53Y9HdKL0IZoy0M995lyGQVRWAoUrh0nupgD29+IelRNUuPYUzEULblI+kSVZdKPOcF9rtNT2iNY8lCD3jE5bFmHKnFEApJ/KkzEfN1MW4g3x7MBikWBZr/xcawOaFblqFXSbpWJ6dqTCGCoEoh4gM1w6dhrOSq7nSstVhxp3ewRgKHYyGWL5SWncI2ytbbenSj0i2S1mHUZlEAWRKaLIUv98acKIWAGCtfGRJdenJTC0L9qu1ogxgjK33aWx0wTrwKaBEXNRJGs1iKaPKC3ZFiacVQKmfqFZS4YoRkyHCLZl/qACIM4lgmQ9OtnTcwjL2EAtk6NhAKRH7Uq3sjidjFQAoxuPJNTMRonywmegobFgmU2aGVI1L2nPLrRCkDoSeBaDCGNhNpvPuzm3QrgELMp/hA02nHlhRUtxBihUZbiEf6JQ1IQtjudSa1rSFQ3ymx3Tdcp5oWgGUqaoqpF/BTJIsBc72ugKhZ8j5j9wTANmhXhwAGKa4FOvdAaNy3oRXCyx3kK5GNlBKxb4U2cH2QAVAdDIYbJcDPEIGKB00K2vPNseqmBwMyNy0mXuuDgAxEmoBWFthFWfmiAR0ESUD+mklAfXkiNr99j97Ni113VkjIwz1AjQqKe5Pt6YWkXrBskm+HZf5OK0AgEyPAc0myDaVzdHbPSrG5/AGzQMFVvrAR33o/Cgz6Fci48cmW88yfKa/IVM6G24Fy3Z3gJ2e15fW1CdRsdByk3MGo9y7Hv+NSFmW6mp3fddK5jOnW9eXrm5ry+Mn6o2pUoACn8UJRIua2LUO0uRr3a0+Kq7uLI3W/pskoOI2vel2KY3yxjUAV8rEgABAtrlVuz1S1hpbFREdboU3rokNEjiR0woAuLm1dHW7OrJZv76ppwlApqTvtaw208lsSiZHXgrdVnjjjaSB4xMllwAELZoMQzTAx/RpLG9QNTMkee2narATJZe+OQ56slpHsFG5K0ujlavBojd5lrukb2mlN1Sz6/Z8un62Jr11Pfzm9fGiJLKYANmm3rlrB/jTdQDJ1/LfdWMiqa61Y+pStS5u1HgfszRa+ub1h53yEwK4SeouDqd1vxOxoRua187S2kQoq/s4bYllacZBPf05U6GsuFOce7vIT9VgNxUCGUhSB4C9QFbvGqLiPdfdCd2+gBYNcpnfJ5X2+CXWSuMRgqWWxGSnbDuNr6hU2/aySFBM7Voww628RSCULuM6S8PaMOpuimBJFskHCECA/wC6bX/X7/m3h4ut6R3D5/Q419QxvalaTOvhK9Sxe9bW6vpt2lNYbQFndGThOn7cgdhCr+bHK1HvtDGdOUqrLbLt/f9NAD7ogIipExneodrpOmpK6055aWlO5uA9+nbOtkw3ZDCzvOl2V7+ZOUoixgAMBoPBYLw7/hdvjxLdpBWLygAAAABJRU5ErkJggg=="
local j=aM.."/sheet1.png"
local k,l,m
k,l,m,bl=1024,6,40,40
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
function bP(r,s)
local t=false
if typeof(getcustomasset)=="function"and typeof(writefile)=="function"and typeof(isfile)=="function"then
pcall(function()
if not isfile(r)then
if typeof(isfolder)=="function"and typeof(makefolder)=="function"and not isfolder(aM)then
makefolder(aM)end
writefile(r,typeof(s)=="function"and s()or q(s))end
local u=getcustomasset(r)
if typeof(u)=="string"and u~=""then
t=u end end)end
return t end
local r=aM.."/cell1.png"
local s="iVBORw0KGgoAAAANSUhEUgAAACAAAAAgBAMAAACBVGfHAAAAMFBMVEX///////////////////////////////////////////////////////////////9Or7hAAAAAEHRSTlMAESIzRFVmd4iZqrvM3e7/dpUBFQAAAGlJREFUeNrdkbENgDAQA50oJUNkFAZCsBKjUDEKLR0FBUeDlE8eiR6XZ+nltwOqFdUKWPNjDoBgK+4I4uoLSDvisAcmxGJBR9RswSmRqxSoCYYL9i9Qv6+o3oIkV+FLyW4GN1QzZfhc/wZ2pjY3TCUjrwAAAABJRU5ErkJggg=="
local t
function c.Cells(u,v,w,x,y)
if t==nil then
t=bP(r,s)end
if not t then
return end
local z=f(a("ImageLabel",{Name="Cells",BackgroundTransparency=1,Image=t,ScaleType=Enum.ScaleType.Tile,TileSize=ae(1/v,1/w),Size=ae(1,1),ZIndex=x},u),{ImageColor3=function()
return g.PaneMid:Lerp(g.Deep,.72)end})
if y then
al(z,y)end end
function bQ()
if p==nil then
p=bP(j,i)end
return p end
function cL(u,v)
if not bQ()then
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
return ab((w-1)*bl,l*m)end
function c.Initial(u)
return(u:match"^%s*([%z\1-\127\194-\244][\128-\191]*)"or"?"):upper()end
local function u(v)
local w=c.Painted[v]or c.Painted.Accent
local x=w and w.Stops[#w.Stops].color or g.Accent
if.2126*x.R+.7152*x.G+.0722*x.B>.85 then
return g.Ink:Lerp(g.AccentDeep,.25)end
return ao(1,1,1):Lerp(x,g.Calm)end
function cM()
return u"Toggles"end
function cN()
return u"Sliders"end
aD={live={},connection=nil}
local v=12
local w=.42
function aD.Stop()
if aD.connection then
aD.connection:Disconnect()end
aD.connection=nil
table.clear(aD.live)end
function aD.Release()
for x in pairs(aD.live)do
x.hovered,x.held=false,false end end
function c.Grain(x,y,z,A,B,C,D)
local E=bQ()
if not E then
return nil end
local F=f(a("ImageLabel",{Name="Pixels",BackgroundTransparency=1,Image=E,ImageRectOffset=ab(B,0),ImageRectSize=ab(z*m/A,m),Size=b(z,A),ZIndex=y},x),D)
a("UIGradient",{Transparency=C},F)
return F end
c.ENDS=aO(0,0,.28,1,.72,1,1,0)
function c.Faint(x)
return x+(1-x)*.4*(g.Calm or 0)end
function c.Lit(x,y)
return function()
if x.Disabled then
return ColorSequence.new(g.Glyph:Lerp(g.Deep,.35))end
if x.Risky then
return ColorSequence.new(g.Danger:Lerp(ao(),.28),g.Danger)end
return y()end end
function c.RiskyText()
return g.Danger:Lerp(g.TextPrimary,.3)end
local x=aO(0,.75,.5,.3,1,0)
function cn(y,z,A,B)
local C=bQ()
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
local H=aG()
function G:Draw()
if not C then
H(E,"Offset",ab(self.phase%l/l*.25,0))
return end
local I=ag(self.phase)
local J=(1-B+.2*self.glow)*self.shown
local function K(L,M,N)
H(L,"ImageRectOffset",ab(self.from,M%l*m))
H(L,"ImageTransparency",1-ag(ah(1,J)*N*40+.5)/40)end
local L=0
if self.soft and self.stop and self.pace<v*.7 then
L=af((self.phase-I-.5)*(1+self.pace/3)+.5,0,1)
if not F then
F=D:Clone()
F.Parent=y end
K(F,I+1,math.sin(L*math.pi/2))elseif F then
F:Destroy()
F=nil end
K(D,I,math.cos(L*math.pi/2))end
function G:Fit(I,J)
I=ad(0,ag(I-5.5))
J=J or m/2
if I==self.width and J==self.height then
return end
if J~=self.height then
D.Size=d(1,-6,0,J)end
self.width,self.height=I,J
if C then
D.ImageRectSize=ab(ah(I*m/J,k),m)end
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
if aj(K-self.shown)<.02 then
self.shown=K end
if not self.showing and self.shown==0 or self.pace==0 and self.stop and self.glow<.02 and self.shown==K then
self.glow,self.pace,self.soft=0,0,false
self.phase=(self.stop or math.ceil(self.phase))%l
self.stop=nil
D.Visible=self.showing
return false end
return true end
local function I()
if aD.live[G]then
return end
aD.live[G]=true
if aD.connection then
return end
aD.connection=ba.Heartbeat:Connect(function(J)
J=ah(J,.1)
local K=os.clock()
for L in pairs(aD.live)do
if not L:Step(J,K)then
aD.live[L]=nil end
L:Draw()end
if next(aD.live)==nil then
aD.Stop()end end)end
function G:Wake(J)
if e.Unloaded or c.Current.still or not self.showing then
return end
self.restAt=ad(self.restAt,os.clock()+J)
I()end
function G:Hold(J)
self.held=J and not c.Current.still
self.soft=true
if J then
self:Wake(0)end end
function G:Hover(J)
if J and aH:GetLastInputType()==Enum.UserInputType.Touch then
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
local co,bR,cp
do
co=aJ"SoundService"
local i="rbxasset://sounds/electronicpingshort.wav"
local j=22050
az.SoundEnabled=true
az.SoundVolume=.6
local k={Hover={.11,.05,.05,2.6,{0,1175,1175,2,7,1,.5}},Tick={.17,.03,.035,2.3,{0,880,840,1,8,1,.35}},End={.22,.02,.08,.8,{0,220,165,2,22,1,.3}},Press={.42,.02,0,1.9,{0,587,540,1,18,1,.45},{0,294,280,2,24,.5,0}},ToggleOn={.29,.01,0,1.65,{0,587,587,2,26,.7,.3},{60,880,880,2,48,1,.1}},ToggleOff={.29,.01,0,1.12,{0,880,880,2,24,.7,.3},{60,587,580,2,44,1,.1}},Tab={.3,.02,0,.72,{0,700,1500,45,40,0,.9},{20,440,440,3,42,1,.1}},Open={.31,0,0,.95,{0,294,294,6,70,.7,.15},{45,440,440,6,80,.8,0},{95,587,587,6,110,1,0}},Close={.3,0,0,.66,{0,587,587,5,50,.8,.15},{45,440,440,5,60,.8,0},{95,294,290,5,90,1,0}},Lift={.22,.02,0,1.4,{0,440,587,4,24,1,.3}},Drop={.36,.02,0,1.0,{0,294,235,1,34,1,.5},{0,587,560,1,14,.4,.2}},Deploy={.28,0,0,1.35,{0,587,587,3,60,1,.2},{70,740,740,3,90,1,0}},Ask={.33,0,0,1.2,{0,587,587,5,110,1,.1},{0,880,880,5,90,.6,0}},Notify={.27,0,0,1.2,{0,880,880,4,100,.8,.1},{90,1175,1175,4,160,1,0}},Success={.29,0,0,1.3,{0,587,587,4,80,.7,.1},{80,880,880,4,90,.8,0},{160,1175,1175,4,170,1,0}},Warning={.26,0,0,.9,{0,740,740,4,70,1,.1},{130,740,740,4,130,1,.1}},Error={.28,0,0,.75,{0,440,440,4,80,.9,.2},{110,311,306,4,150,1,.1}}}
local function l(m)
local n=0
for o=5,#m do
n=ad(n,m[o][1]+m[o][4]+m[o][5]*6)end
local o,p,q,r=math.ceil(n/1000*j),7,0,0
local s,t,u=table.create(o,0),math.sin,math.pi*2/j
for v=5,#m do
local w=m[v]
local x,y,z=ag(w[1]/1000*j),w[4]/1000*j,w[5]/1000*j
local A,B,C,D,E=w[3],w[2]-w[3],w[6],w[7],w[4]>30
local F,G,H,I=0,0,0,1
local J,K=math.exp(-1/z),math.exp(-1/(y+z))
for L=1,ah(o-x,math.ceil(y+z*6))do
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
q=ad(q,aj(P))
r+=1
if r%2500==0 then
task.wait()end end end
local v=buffer.create(44+o*2)
buffer.writestring(v,0,"RIFF    WAVEfmt                     data")
for w,x in pairs{[4]=36+o*2,[16]=16,[20]=65537,[24]=j,[28]=j*2,[32]=1048578,[40]=o*2}do
buffer.writeu32(v,w,x)end
for w,x in ipairs(s)do
buffer.writei16(v,42+w*2,ag(x/q*23000*ah(1,(o-w)/100)))end
return buffer.tostring(v)end
local m,n
bR,m,n={},{},{}
local function o(p)
local q=bR[p]
if q and q.Parent then
return q end
local r=k[p]
local s=bP(aM.."/s1_"..p..".wav",function()
return l(r)end)
local t=a("Sound",{Name="FishyUI_"..p,SoundId=s or i,RollOffMaxDistance=0},co)
t:SetAttribute("Speed",s and 1 or r[4])
bR[p]=t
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
az.SoundEnabled=self.SoundEnabled
bk()end
function e:SetSoundVolume(p)
self.SoundVolume=af(tonumber(p)or.6,0,1)
az.SoundVolume=self.SoundVolume
bk()end
function e:PlaySound(p)
ar(p)end
function cp()
e.SoundEnabled=az.SoundEnabled~=false
e.SoundVolume=tonumber(az.SoundVolume)or.6 end end
local aS,a0,bS,aA,b5,cO,cP
do
local i="iVBORw0KGgoAAAANSUhEUgAAAhwAAAAwAgMAAAAnYUuLAAAADFBMVEX////////////////1pQ5zAAAABHRSTlMAWqr/q1J2EgAABHBJREFUeNrtmLFv20YUxn9HMaJkDWYBB1DaoNKgpV3UApmtC9A/oEMSoJ08ZCjQRf+AIyZTt6p7Bi0BAmXJkG4xdDCQAt1YFOhSDQLaIiqQgYNS0Qql63BHi6I9KJabGKgfIPL4ESS/e+97794JLu3SNrKrt9LRlS9PYu/Milp3zUgMFjKP4f7Hn69N7GCg9cKMKlqP8tiWPjqnDzr9fr/f7wc5uDM3Z08/+lqHBvr723kOE4NjzxS7xe5GE9daa60nOVhrezuGprmppVjkME+/SZ9sTmrxBt6gbgalHH70mfHQ3nfwa9lASn8erGLV2ZXrW+YJH38jrdwzp4P0uiIBCtG2AjAeGEigEMG2WsU6IWJgxNuaNJNNeBys0IFmAFAJvRFAIQZoKsALzS+LLYBmeC5xyVtXAexEyQ5AaQwwrANEkKxizgIY+gAMH74cb8SjEjz72BkdA7sKoB4sXAB3BBD7aaXwDVZQxD6IGIh3AHjdntU34uHe/OKDm34KlKcm2oedFwB15UgR6FKWR13h+ugSlF4Bi5w8ixKETWFHrq+Potwri26qDxvtuRd2AFpGKQmwHYATAS1wAkigosAGa2nbIXiRFf1ofX/MVG+q28fyaAM4b+BpALRIGtUIlX2mBYsAVFrU1eorkwZULY9G9Yw6tfIQMYyMT2flvTbChiS7nIiUglitp9My7PXsrIpvwWNHSCM1eSyP0giSOqDRD+4pFOAr0C6gQcgTbvjk7rVvAFgcStEJ7KzuB+vz+LTYfQzgPIPGEJO2Ng8k9KZmyr4CbekWuwbLyHBZT9vd4iwVfW/vDHEpp/KgHpzMAwlw5ZR3tHLXw0bVVpLGcFxdn8dPs/Yt61ArD1oK9AsjgL2y8cMuwP2lLjUk/vJNEZFNnGn5WB7tWfEMdb0ZVuziOccJ6AD7iHlHsg8iAWhJ2Df1fd+mpTDlfKtb7KUti21OnDl0grfnUZnY6uHE6UqzizephTwHbwJQC2HX8HgOhQn2sGJNu9BUJlBbr4K4QB+4Yxxq5WGmOJIgcIdjHwnuK4BXfpqnSNAlbFFdFYiVhzuEsb8uD3E7FeHi0MqjFIFJ3Egetmc9JwH39W3A8SGSCnASWDhAI8q/dGoDNG3DrLduXITWWst7Zu22TZjCCylMoKZIWw/Tt0VQUxQUhcj0HwwCzsOy/UcltJko8UJEki4QlRF4hkeYxajFeLZ5rnS90dlZrNaIf+wy03rArI0WEFcBGiM4ugPAkyzG2OtfTUyJuHH3++om/sj3hZmL/ZUecLmwLDEx0PoHk6WteLO+sGX8nZzC4wCT/848t6dYYlv6yJaITfvT0/YNHbOnSVb3Ddy9dmIvgWtqyqb9qcsfTwD4LYs+NSnwGhh7j3589IuBv/rwAeSwBMZ1gN8fvnx83pvKZW5k95DH9TqLASLa/IvidPh2mhvw0Z/8dd3W65/tbiuDAUj1bv93EPI9/u9waf9r62g9uQAHtNbJBTg4FyQslzwuKI8AYt7/4aLYv/Gcw74ZhNS5AAAAAElFTkSuQmCC"
local j=aM.."/symbols2.png"
local k={"keyboard","check","triangle-alert","circle-x","bell","info","search","grip","chevron-down","chevron-up"}
aS,a0=27,10
local l
local function m()
if l==nil then
l=bP(j,i)end
return l end
local n
function bS(o,p)
local q,r,s=b0(o),Vector2.zero,Vector2.zero
if q then
return{Url=q,ImageRectOffset=r,ImageRectSize=s}end
if n and o then
local t,u=pcall(n.GetAsset,o)
if t and u and u.Url then
return u end end
local t=table.find(k,o)
if t then
q,r=m(),ab((t-1)*bl,0)else
q,r=bQ(),cL(o,p or"")end
return q and r and{Url=q,IconName=o,ImageRectOffset=r,ImageRectSize=ab(bl,bl)}or nil end
function e:SetIconModule(o)
n=o end
function e:ApplyIcon(o,p)
p=p or{Url="",ImageRectOffset=Vector2.zero,ImageRectSize=Vector2.zero}
o.Image,o.ImageRectOffset,o.ImageRectSize=p.Url,p.ImageRectOffset,p.ImageRectSize
return o end
function e:CreateIcon(o,p,q,r)
local s=self:ApplyIcon(a(q and"ImageButton"or"ImageLabel",{BackgroundTransparency=1,ScaleType=Enum.ScaleType.Fit}),o)
for t,u in pairs(p or{})do
if typeof(u)=="function"or typeof(u)=="string"and t~="Name"and bp(u)then
f(s,{[t]=u})else
s[t]=u end end
s.Parent=r or s.Parent
return s end
function aA(o,p,q,r,s)
local t=bS(p,q)
return t and e:CreateIcon(t,{Name="Icon",AnchorPoint=ab(.5,.5),Size=b(r,r),ZIndex=s},false,o)end
function b5(o,p,q)
local r=aA(o,"chevron-down",nil,15,p)
if not r then
local s,t=cK(o,p)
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
r.ImageRectOffset=ab((table.find(k,s and"chevron-up"or"chevron-down")-1)*bl,0)end
if v or not e.Toggled then
return x()end
ac(r,h.Press,{Size=b(15,1)})
at(h.Press.Time,function()
x()
if w~=t then
return end
ac(r,h.Move,{Size=b(15,15)})end)end,r,{r},"ImageColor3"end
function cO(o,p)
local q=aA(o,"check",nil,14,p)
if not q then
local r,s=c7(o,p)
return s end
q.Position,q.ImageTransparency=ae(.5,.5),1
f(q,{ImageColor3=aF})
return function(r,s)
if s then
q.ImageTransparency=r and 0 or 1 else
ac(q,h.Hover,{ImageTransparency=r and 0 or 1})end end end
c.BAR_CELLS=aS
function c.Bar(o,p,q,r)
local s=m()
local t=a(s and"ImageLabel"or"Frame",{Name="Bar",BackgroundTransparency=1,BorderSizePixel=0,ZIndex=p},o)
if s then
t.Image,t.ImageRectOffset=s,ab(0,bl)end
f(t,{[s and"ImageColor3"or"BackgroundColor3"]=q})
return function(u,v,w,x,y)
r(t,"Visible",v>0)
r(t,"Position",b(0,u))
r(t,"Size",b(v*x/w,4))
if s then
r(t,"ImageRectSize",ab(v*a0*2,8))end
r(t,s and"ImageTransparency"or"BackgroundTransparency",y)end end
function cP(o,p,q)
local r,s=aS*a0,aG()
local t=a("Frame",{Name="Fuse",BackgroundTransparency=1,Size=b(r,4),ZIndex=q},o)
local u,v=c.Bar(t,q,"TextMuted",s),c.Bar(t,q,function()
return p end,s)
u(0,aS,aS,r,.78)
return t,function(w)
v(0,w,aS,r,0)end end end
local bm,aN,bx,cq,aw,a1,aT,bT,cr,cQ,b6,bn,aC
do
bm={}
function aC(i,j)
local k=i and table.find(i,j)
if k then
table.remove(i,k)end end
aN={}
aN.__index=aN
local i={Frame=true,Card=true,Container=true,Instance=true,Holder=true,Page=true,Scroller=true,Sides=true,Button=true,Label=true,TextLabel=true,ImageLabel=true,TextLabel=true,VideoFrame=true,ViewportFrame=true}
local j={}
function bx(k)
local l=setmetatable({W=k,Built=false,Queue={},Tracks={},Scope=cZ(true)},aN)
l.Meta={__index=function(m,n)
if not i[n]or l.Built then
return nil end
l:Build()
return rawget(m,n)end}
l.Shared={__index=function(m,n)
return j[n]or l.Meta.__index(m,n)end}
return l end
function aN:Mount(k)
if self.Built then
local l=a2
a2=self.Scope
local m,n=pcall(k)
a2=l
if not m then
error(n,0)end
return end
ai(self.Queue,k)
if not self.Scope.hidden then
self:Schedule()end end
function aN:Schedule()
if self.Built or self.Scheduled then
return end
self.Scheduled=true
task.defer(function()
self.Scheduled=false
if not self.Scope.hidden and not e.Unloaded then
self:Build()end end)end
function aN:Build()
if self.Built or e.Unloaded then
return end
self.Built=true
local k,l=self.Queue,a2
self.Queue,self.Building=nil,true
a2=self.Scope
for m,n in ipairs(k)do
local o,p=xpcall(n,debug.traceback)
if not o then
warn("[FishyUI] could not build a control: "..tostring(p))end end
self.Attach()
a2,self.Building=l,false
local m=self.Tracks
self.Tracks=nil
for n,o in ipairs{true,false}do
local p={}
for q,r in ipairs(m)do
if r.Early==o then
r:Measure()
ai(p,r.Read(r.Width))end end
for q,r in ipairs(p)do
r()end end end
local k={}
k.__index=k
function k:Measure()
self.Scale=self.W.Scale.Scale
self.Width=self.Inst.AbsoluteSize.X/self.Scale end
local l,m={},{}
local function n(o)
local p=l
l={}
if e.Unloaded then
return end
for q,r in ipairs{true,false}do
local s={}
for t in pairs(p)do
if t.Early==r then
local u,v=t.Width,t.Scale
t:Measure()
local w=aj(t.Width-u)
if w<1 and t.Scale~=v and not o then
t.Width=u
if next(m)==nil then
at(.12,function()
for x in pairs(m)do
l[x]=true end
m={}
n()end)end
m[t]=true elseif w>.01 then
ai(s,t.Read(t.Width))else
t.Width=u end end end
for t,u in ipairs(s)do
u()end end end
function aN:Track(o,p,q)
local r=setmetatable({Inst=o,Read=p,Early=q==true,W=self.W},k)
o:GetPropertyChangedSignal"AbsoluteSize":Connect(function()
if m[r]or not r.Width then
return end
if self.Scope.hidden then
self.Late=self.Late or{}
self.Late[r]=true
return end
if next(l)==nil then
task.defer(n,false)end
l[r]=true end)
if self.Building then
ai(self.Tracks,r)else
r:Measure()
p(r.Width)()end end
function aN:CatchUp()
local o,p=self.Waiting,self.Late
self.Waiting=nil
for q,r in ipairs(o or{})do
r()end
if not p then
return end
self.Late=nil
for q=1,2 do
for r in pairs(p)do
l[r]=true end
n(true)end end
function aN:Shown(o)
if self.Scope.hidden then
self.Waiting=self.Waiting or{}
ai(self.Waiting,o)else
task.defer(o)end end
function aN:Open()
self.Scope.hidden=false
self:Build()
cc(self.Scope)
self:CatchUp()end
function aN:Drop()
self.Built,self.Scope.hidden=true,true
aC(be,self.Scope)
for o in pairs(table.clone(self.Scope.Members))do
bB(o)end end
function aN:Seen()
return self.Built and not self.Scope.hidden and self.W.Holder.Visible end
aw={}
aw.__index=function(o,p)
local q=aw[p]
if q~=nil then
return q end
local r=rawget(o,"Host")
if not i[p]or not r or r.Built then
return nil end
r:Build()
return rawget(o,p)end
function a1(o,p)
return setmetatable({W=o,Host=p,Order=0,Visible=true,Elements={}},aw)end
function aw:Mount(o,p)
self.Host:Mount(function()
if not self.Destroyed and not(p and p.Destroyed)then
o()end end)end
function aw:Hold(o)
o.List=self.Elements
ai(self.Elements,o)end
function aw:View(o,p)
self.Card,self.Holder,self.Frame,self.Container=o,o,p,p
if not self.Visible then
o.Visible=false end end
function aw:SetVisible(o)
self.Off=not o
self:Update()end
function aw:Show()
self:SetVisible(true)end
function aw:Hide()
self:SetVisible(false)end
function aw:Update()
local o=not self.Off and(not self.Allows or self.Allows())
if o==self.Visible and not self.Destroyed then
return end
self.Visible=o
local p=rawget(self,"Card")
if p then
p.Visible=o end
if self.Relist then
self.Relist()end
for q,r in ipairs(self.Elements)do
if r.Allows then
r:Update()end end end
function aw:Destroy()
if self.Destroyed then
return end
self.Destroyed,self.Off=true,true
for o,p in ipairs(table.clone(self.Elements))do
if p.Destroy then
p:Destroy()end end
local o=self.W.Found
for p=#o,1,-1 do
if o[p][2]==self then
table.remove(o,p)end end
aC(self.List,self)
aC(e.DependencyBoxes,self)
self:Update()
if self.Own then
self.Own:Drop()end
for p,q in ipairs{"Card","Button","Page","Entry"}do
local r=rawget(self,q)
if r then
r:Destroy()end end end
for o in("Resize RefreshSides Hover UpdateTabInfo UpdateCorners SetPoppedOut TogglePoppedOut SetMaxPopOutHeight SetPopOutWidth"):gmatch"%a+"do
aw[o]=function()end end
function aw:SetMaxHeight(o)
self.MaxHeight=o
self:Mount(function()
if self.Fit then
return self.Fit()end
local p=self.Frame
local q=f(a("ScrollingFrame",{BackgroundTransparency=1,BorderSizePixel=0,LayoutOrder=3,CanvasSize=d(),AutomaticCanvasSize=Enum.AutomaticSize.Y,ScrollBarThickness=3},p.Parent),{ScrollBarImageColor3="Glyph"})
a("UIPadding",{PaddingLeft=am(0,5),PaddingRight=am(0,5),PaddingTop=am(0,1)},q)
p.Parent=q
function self.Fit()
q.Visible=p.Visible
q.Size=d(1,10,0,math.ceil(ah(p.AbsoluteSize.Y/self.W.Scale.Scale+2,ad(40,(self.MaxHeight or 9999)-(self.Tabbox and 65 or 55)))))end
for r,s in ipairs{"AbsoluteSize","Visible"}do
p:GetPropertyChangedSignal(s):Connect(self.Fit)end
self.Fit()end)end
function bn(o)
e:SafeCallback(o.Callback,o.Value)
e:SafeCallback(o.Changed,o.Value)
e:UpdateDependencyBoxes()end
function aw:Control(o,p,q,r,s)
q=q or{}
if p==nil then
p=q.Idx end
o.Idx,o.Parent,o.Addons,o.Disabled,o.Visible=p,s or self,{},q.Disabled==true,q.Visible~=false
o.Callback,o.Changed,o.Tooltip,o.DisabledTooltip=q.Callback,q.Changed,q.Tooltip,q.DisabledTooltip
o._box,o._list=self,r
ai(s and s.Addons or self.Elements,o)
if p~=nil and r then
r[p]=o elseif r==e.Labels or r==e.Buttons then
ai(r,o)end
if self.W.Found and o.Type~="Label"and o.Type~="Stats"and o.Type~="Divider"then
ai(self.W.Found,{o,self})end
return setmetatable(o,self.Host.Shared)end
function j:OnChanged(o)
self.Changed=o end
function j:RunChanged()
if not self.Disabled then
bn(self)end end
function j:Display()
if self._paint then
self._paint()end end
for o in("UpdateColors Update RefreshPool BuildDropdownList RecalculateListSize"):gmatch"%a+"do
j[o]=j.Display end
function j:SetDisabled(o)
self.Disabled=o
j.Display(self)
if self.Settings then
self.Settings:Update()end end
function j:SetVisible(o)
self.Visible=o
local p=rawget(self,"Holder")
if p then
p.Visible=o end end
function j:Destroy()
if self.Destroyed then
return end
self.Destroyed=true
local o,p,q,r=self._list,self.Idx,self._box.W,rawget(self,"Holder")
if self._gone then
self._gone()end
for s,t in ipairs(table.clone(self.Addons))do
t:Destroy()end
if r then
q:HideTooltip()
r:Destroy()end
aC(self.Parent.Addons or self.Parent.Elements,self)
if o and p==nil then
aC(o,self)elseif o and o[p]==self then
o[p]=nil end
for s,t in ipairs(q.Found or{})do
if t[1]==self then
table.remove(q.Found,s)
break end end
for s,t in ipairs(e.DependencyBoxes)do
for u=#t.Dependencies,1,-1 do
if t.Dependencies[u][1]==self then
table.remove(t.Dependencies,u)end end
t:Update()end end
function j:_says()
return self.Disabled and self.DisabledTooltip or self.Tooltip end
function j:_tip(o)
local p=self:_says()
if p and p~=""then
self._box.W:ShowTooltip(o,p)end end
function j:AddKeyPicker(o,p)
bm.KeyPicker(self._box,self,o,p)
return self end
function j:AddColorPicker(o,p)
bm.ColorPicker(self._box,self,o,p)
return self end
function j:AddSettings(o)
return self.Settings or bm.Settings(self._box,self,o or{})end
local function o(p,q,r,s,t)
local u=a("Frame",{Name="Accessories",BackgroundTransparency=1,AnchorPoint=ab(1,.5),Position=d(1,0,.5,0),Size=ae(0,1),AutomaticSize=Enum.AutomaticSize.X,ZIndex=3})
a("UIListLayout",{FillDirection=Enum.FillDirection.Horizontal,HorizontalAlignment=Enum.HorizontalAlignment.Right,VerticalAlignment=Enum.VerticalAlignment.Center,SortOrder=Enum.SortOrder.LayoutOrder,Padding=am(0,6)},u)
if r then
r.AnchorPoint,r.Position=Vector2.zero,d()
r.Parent=u end
u.Parent=q
p.Host:Track(u,function(v)
return function()
s(v)end end,t)
return u end
function j:_strip()
local p,q=self._words,self._inset
assert(p,"nothing can be added to a "..self.Type.." like this one")
local r=o(self._box,self._field,nil,function(r)
self._taken=q+r+4
self._fit()end,true)
r.Position,r.ZIndex=d(1,-q,.5,0),5
function self._fit()
p.Size=d(1,-p.Position.X.Offset-self._taken,1,0)end
self._strip=function()
return r end
return r end
function aw:NextOrder()
self.Order+=1
return self.Order end
function aT(p,q)
return a("UIListLayout",{Padding=am(0,q),SortOrder=Enum.SortOrder.LayoutOrder,HorizontalAlignment=Enum.HorizontalAlignment.Center},p)end
function bT(p,q,r)
return p.MouseEnter:Connect(function()
local s=q()
r=r or e.Window and e.Window._W
if r and s and s~=""then
r:ShowTooltip(p,s)end end),p.MouseLeave:Connect(function()
if r then
r:HideTooltip(p)end end)end
function aw:SetTooltip(p)
self.Tooltip=p
if self.Tipped or not(p or self.W.Slim)then
return end
self.Tipped=true
local function q()
bT(self.Button,function()
return self.Tooltip or self.W.Slim and self.Name end,self.W)end
if rawget(self,"Button")then
q()else
self:Mount(q)end end
function cq(p,q,r,s,t,u)
local v,w=0,aG()
local function x()
if v==0 then
return end
local y,z=aB(r.Text,13,Enum.Font.GothamMedium)*1.04+12,v
local A=u()
local B=y+A<=z
local C=ag(B and ah(z-y,ad(A,z*.52))or z)
w(q,"Size",d(1,0,0,B and t or t+22))
w(r,"Size",B and d(1,-C-8,1,0)or d(1,0,0,18))
w(s,"AnchorPoint",ab(1,1))
w(s,"Position",ae(1,1))
w(s,"Size",d(0,C,0,t))
return C end
p.Host:Track(q,function(y)
v=y
return x end)
return x end
function cr(p,q,r,s)
local t=a("Frame",{Name="Row",BackgroundTransparency=1,Size=d(1,0,0,q),LayoutOrder=r})
local u=f(aq(t,{Name="Label",FontFace=as,TextSize=s or 13,RichText=true,Size=d(1,-10,1,0),ZIndex=2}),{TextColor3="TextSecondary"})
local v={Row=t,Label=u}
local w,x
function v.SetControl(y,z)
w=y
y.AnchorPoint,y.Position=ab(1,.5),ae(1,.5)
y.Parent=t
u.Size=d(1,-z-10,1,0)end
function v.Strip()
if x then
return x end
x=o(p,t,w,function(y)
u.Size=d(1,-y-10,1,0)end)
return x end
return v end
local function p(q,r,s)
local t=a("Frame",{Name="Header",BackgroundTransparency=1,Size=d(1,0,0,20),LayoutOrder=1},q)
local u,v=aA(t,s,r,16,3),13
if u then
u.Position,v=d(0,8,.5,0),24
f(u,{ImageColor3="Accent"})else
local w=f(a("Frame",{AnchorPoint=ab(0,.5),Position=ae(0,.5),Size=b(4,13),BorderSizePixel=0,ZIndex=3},t),{BackgroundColor3="Accent"})
al(w,2)end
local w=f(aq(t,{Text=r,TextSize=14,Position=b(v,0),Size=d(1,-v,1,0),ZIndex=3}),{TextColor3="TextPrimary"})
return t,w end
local function q(r,s,t,u)
local v=a("Frame",{Name=s,Size=d(1,0,0,0),AutomaticSize=Enum.AutomaticSize.Y,LayoutOrder=t},r)
if u then
v.BackgroundTransparency=1 else
bK(v,aa.CardRadius)
a("UIPadding",{PaddingTop=am(0,aa.CardPadding),PaddingBottom=am(0,aa.CardPadding+2),PaddingLeft=am(0,aa.CardPadding),PaddingRight=am(0,aa.CardPadding)},v)end
aT(v,9)
return v,v end
aw.NewCard=q
function cQ(r,s,t,u,v)
local w,x,y=a1(r,s),v.Name or"Groupbox",v.Collapsed==true
w.Name,w.Type,w.Place=x,"Groupbox",u
local z,A=string.format("%s/%s/%s",r.Info.Title,tostring(s.Name),x),nil
local B=v.DisableCollapsing~=true
w.Collapsed=B and y
if B and az.Folds[z]~=nil then
w.Collapsed=az.Folds[z]end
function w:SetCollapsed(C,D)
if not B or self.Collapsed==(C==true)then
return end
self.Collapsed=C==true
if A then
A(D==true or not s:Seen())end end
function w:ToggleCollapsed()
self:SetCollapsed(not self.Collapsed)end
local C
function w:SetDescription(D)
self.Description=D
self:Mount(function()
C=C or f(aq(self.Frame,{FontFace=as,TextSize=12,TextWrapped=true,TextTruncate=Enum.TextTruncate.None,Size=ae(1,0),AutomaticSize=Enum.AutomaticSize.Y,LayoutOrder=0}),{TextColor3="TextMuted"})
C.Text,C.Visible=self.Description or"",self.Description~=nil end)end
w:Mount(function()
local D,E=q(nil,"Groupbox_"..x,u)
local F,G=p(E,x,v.IconName or v.Icon)
G.Size-=b(B and 22 or 0,0)
local H=a("TextButton",{Name="Fold",Text="",AutoButtonColor=false,BackgroundTransparency=1,Position=b(0,-10),Size=d(1,0,1,18),ZIndex=4},F)
local I,J=b5(F,3,"TextMuted")
J.Position=d(1,-7,.5,0)
local K=a("Frame",{Name="Content",BackgroundTransparency=1,Size=d(1,0,0,0),AutomaticSize=Enum.AutomaticSize.Y,LayoutOrder=3},E)
aT(K,aa.ElementGap)
w:View(D,K)
local L,M=K:FindFirstChildOfClass"UIListLayout",E:FindFirstChildOfClass"UIListLayout"
local N,O=0,nil
function A(P)
local Q=w.Collapsed and 0 or 1
I(Q==1,P)
if not O then
M.Padding=am()
a("UIPadding",{PaddingTop=am(0,9)},K)
O=bF(au.Move,1,1-Q,function(R)
K.Visible=R>0
K.ClipsDescendants=R<1
K.AutomaticSize=R<1 and Enum.AutomaticSize.None or Enum.AutomaticSize.Y
K.Size=d(1,0,0,R<1 and ag(R*N+.5)or 0)end,.002)end
if P then
return O:Snap(Q)end
K.Visible=true
N=L.AbsoluteContentSize.Y/r.Scale.Scale+9
O:Set(Q)end
I(not w.Collapsed,true)
if w.Collapsed then
K.Visible=false end
if not B then
H.Visible,J.Visible=false,false end
H.MouseButton1Click:Connect(function()
w:SetCollapsed(not w.Collapsed)
az.Folds[z]=if w.Collapsed==y then nil else w.Collapsed
bk()
ar(w.Collapsed and"ToggleOff"or"ToggleOn")end)
D.Parent=t()end)
if v.Description then
w:SetDescription(v.Description)end
if v.MaxHeight then
w:SetMaxHeight(v.MaxHeight)end
if v.Visible==false then
w:Hide()end
return w end
function b6(r,s,t,u,v,w)
local x=a1(r,s)
x.Name,x.Type="Tabbox","Tabbox"
x.Tabs=x.Elements
local y,z,A,B
local C=0
local function D(E)
if not y then
return end
local F={}
for G,H in ipairs(x.Tabs)do
if H.Visible then
ai(F,H)end end
local G,H=(C-6)/ad(1,#F),nil
for I,J in ipairs(F)do
local K,L=rawget(J,"Button"),3+(I-1)*G
if K then
K.Position=b(L,0)
K.Size=d(0,G,1,0)
if J.Sign then
local M=J.Label.Text
local N=M==""and-5 or ah(aB(M,12,Enum.Font.GothamBold)+2,G-30)
J.Sign.Position=d(.5,-(N+5)/2,.5,0)
J.Label.Position,J.Label.Size=d(.5,(19-N)/2,0,0),d(0,ad(0,N),1,0)end end
if J==x.ActiveTab then
H=L end end
if not H then
return end
B.length=G
B:SetTarget(H)
if E then
B:Snap()end end
local function E()
D(true)end
x.Arrange=E
x:Mount(function()
local F
F,z=q(nil,"Tabbox",u,w)
y=a("Frame",{Name="Segments",Size=d(1,0,0,30),LayoutOrder=1},z)
a6(y,9)
A=a("Frame",{Name="Lens",BackgroundTransparency=1,Position=d(0,0,0,3),Size=d(0,0,1,-6),ZIndex=3},y)
B=bw(A,bj(A,7,3,false,true),{Axis="X",Width=0,MaxStretch=16,StretchPerSpeed=.04,Squash=2,PressX=0,PressY=0})
x:View(F)
x.Track=y
F.Parent=t()
s:Track(y,function(G)
C=G
return E end)end)
local function F(G)
local H=x.ActiveTab
x.ActiveTab=G
if x.Opened then
x.Opened(G,H)end
if not y then
return end
for I,J in ipairs(x.Tabs)do
if rawget(J,"Frame")then
J.Frame.Visible=J==G
local K=J==G and g.TextPrimary or g.TextMuted
ac(J.Label,h.Hover,{TextColor3=K})
if J.Sign then
ac(J.Sign,h.Hover,{ImageColor3=K})end end end
if not(G and H)then
A.Visible=G~=nil end
D(not H)end
function x:SetMaxHeight(G)
v.MaxHeight=G
for H,I in ipairs(x.Tabs)do
I:SetMaxHeight(G)end end
function x:AddTab(G,H,I)
G=tostring(G or"")
local J,K=a1(r,s),G:match"%S"and G or tostring(#x.Tabs+1)
J.Name,J.Type,J.Tabbox,J.Within=K,"SubTab",x,x.Within
if K~=G then
G=""end
function J:Show()
if x.ActiveTab==J then
return end
ar"Tab"
F(J)end
function J:Hide()
if x.ActiveTab==J then
F()end end
function J:Update()
local L=not self.Off
if L==self.Visible then
return end
self.Visible=L
if rawget(self,"Button")then
self.Button.Visible=L end
if L and not x.ActiveTab then
F(self)elseif not L and x.ActiveTab==self then
local M
for N,O in ipairs(x.Tabs)do
if not M and O.Visible then
M=O end end
F(M)end
E()
if x.Relist then
x.Relist()end end
x:Hold(J)
if not x.ActiveTab then
x.ActiveTab=J end
J:Mount(function()
local L=a("Frame",{Name="Tab_"..K,BackgroundTransparency=1,Size=d(1,0,0,0),AutomaticSize=Enum.AutomaticSize.Y,LayoutOrder=3,Visible=x.ActiveTab==J},z)
aT(L,aa.ElementGap)
J:View(L,L)
J.Button=a("TextButton",{Name=K,Text="",AutoButtonColor=false,BackgroundTransparency=1,ZIndex=4},y)
if not J.Visible then
J.Button.Visible=false end
local function M()
return x.ActiveTab==J and g.TextPrimary or g.TextMuted end
J.Label=f(aq(J.Button,{Text=G,TextSize=12,TextXAlignment=an.Center,Size=ae(1,1),ZIndex=5}),{TextColor3=M})
J.Sign=H and aA(J.Button,H,nil,14,5)
if J.Sign then
f(J.Sign,{ImageColor3=M})end
J.Button.MouseButton1Click:Connect(function()
J:Show()end)
if not s.Building then
D(true)end end)
I=I or v.MaxHeight
if I then
J:SetMaxHeight(I)end
return J,K end
return x end
function aw:AddTabbox(r)
local s=b6(self.W,self.Host,function()
return self.Frame end,self:NextOrder(),typeof(r)=="table"and r or{},true)
s.Within=self
self:Hold(s)
return s end
local function r(s,t,u)
local v=a1(s.W,s.Host)
v.Dependencies,v.Within={},s
function v.Allows()
if u and not s.Visible then
return false end
for w,x in pairs(v.Dependencies)do
local y,z=x[1],x[2]
local A=y and y.Value
if typeof(A)=="table"then
A=A[z]and z end
if y and A~=z then
return false end end
return true end
function v:SetupDependencies(w)
v.Dependencies=w or{}
v:Update()end
v:Mount(function()
v:View(t())end)
s:Hold(v)
ai(e.DependencyBoxes,v)
return v end
function aw:AddDependencyBox()
local s=self:NextOrder()
return r(self,function()
local t=a("Frame",{Name="DependencyBox",BackgroundTransparency=1,Size=d(1,0,0,0),AutomaticSize=Enum.AutomaticSize.Y,LayoutOrder=s},self.Frame)
aT(t,aa.ElementGap)
return t,t end)end
function aw:AddDependencyGroupbox()
if not self.Place then
return self:AddDependencyBox()end
return r(self,function()
return q(self.Card.Parent,"DependencyGroupbox",self.Place)end,true)end
function e:UpdateDependencyBoxes()
if self._changed then
self._changed()end
for s,t in ipairs(self.DependencyBoxes)do
t:Update()end end
local function s(t,u,v,w)
if typeof(u)=="table"then
return u elseif typeof(v)=="table"then
return v,u end
return{Text=u,[t]=v},w end
function aw:AddLabel(...)
local t,u=s("DoesWrap",...)
local v=self:Control({Type="Label",Text=t.Text or"",DoesWrap=t.DoesWrap==true},u,t,e.Labels)
local w,x=self:NextOrder(),t.Size or 13
local y
self:Mount(function()
if t.DoesWrap then
y=f(aq(nil,{Name="Label",Text=v.Text,FontFace=as,TextSize=x,RichText=true,TextWrapped=true,TextTruncate=Enum.TextTruncate.None,TextYAlignment=Enum.TextYAlignment.Top,Size=d(1,0,0,0),AutomaticSize=Enum.AutomaticSize.Y,LineHeight=1.15,LayoutOrder=w}),{TextColor3="TextSecondary"})
v.Instance=y else
local z=cr(self,ad(22,x+9),w,x)
y,v._strip=z.Label,z.Strip
y.Text=v.Text
v.Instance=z.Row end
if not v.Visible then
v.Instance.Visible=false end
v.Instance.Parent=self.Frame
v.Holder,v.TextLabel=v.Instance,y end,v)
function v:SetText(z)
v.Text=z
if y then
y.Text=z end end
return v end
function aw:AddStats(t,u)
local v,w=nil,t
if typeof(t)~="table"then
v,w=t,u end
w=w or{}
local x,y=self.Host,self.W
local z=self:Control({Type="Stats",Text=w.Text,Values={}},v,nil,v and e.Labels)
local A,B,C={},0,{}
local D,E,F=self:NextOrder(),false,0
local G=aG()
local H,I
local function J(K)
local L=C[K]
if L then
return L end
L={Name=f(aq(H,{Name="Name",FontFace=as,TextSize=13}),{TextColor3="TextSecondary"}),Value=f(aq(H,{Name="Value",TextSize=13,TextXAlignment=an.Right,TextTruncate=Enum.TextTruncate.None}),{TextColor3="TextPrimary"})}
C[K]=L
return L end
local function K(L)
if L.Rest then
L.Rest(0,0,1,0,0)end
if L.Bar then
L.Bar(0,0,1,0,0)end end
local function L()
E=false
if not H or not H.Parent or e.Unloaded then
return end
local M,N=0,w.Max or 0
if z.Text then
I=I or f(aq(H,{Name="Title",FontFace=as,TextSize=12,Size=d(1,0,0,16)}),{TextColor3="TextMuted"})
M=24 end
if I then
G(I,"Text",z.Text or"")
G(I,"Visible",z.Text~=nil)end
for O,P in ipairs(A)do
N=ad(N,P.Amount or 0)end
if w.Sort~=false and not w.Max then
table.sort(A,function(O,P)
local Q,R=O.Amount or-math.huge,P.Amount or-math.huge
if Q==R then
return O.Added<P.Added end
return Q>R end)end
local O=af(ag(F/10),1,c.BAR_CELLS)
for P,Q in ipairs(A)do
local R=J(P)
local S,T=Q.Shown:match"^([%d%.,%-]+)([^%d<>&]+)$"
local U=aB(Q.Shown,13,Enum.Font.GothamBold)+6
G(R.Name,"Text",Q.Name)
G(R.Name,"Position",b(0,M))
G(R.Name,"Size",d(1,-U-8,0,17))
G(R.Value,"RichText",S~=nil)
G(R.Value,"Text",if S then S..'<font transparency="0.35">'..T.."</font>"else Q.Shown)
G(R.Value,"Position",d(1,-U,0,M))
G(R.Value,"Size",b(U,17))
local V=Q.Amount and w.Bars~=false
if V then
local W=N>0 and Q.Amount>0 and af(ag(O*Q.Amount/N+.5),1,O)or 0
if w.Max then
R.Rest=R.Rest or c.Bar(H,2,"TextMuted",G)
R.Rest(M+21,O,O,F,.78)end
R.Bar=R.Bar or c.Bar(H,3,bg,G)
R.Bar(M+21,W,O,F,w.Max and 0 or ah(.6,(P-1)*.2))else
K(R)end
M+=V and 33 or 25 end
for P,Q in ipairs(C)do
G(Q.Name,"Visible",P<=#A)
G(Q.Value,"Visible",P<=#A)
if P>#A then
K(Q)end end
G(H,"Size",d(1,0,0,ad(0,M-8)))
G(H,"Visible",z.Visible and M>0)end
local function M()
if E or not H then
return end
E=true
x:Shown(L)end
self:Mount(function()
H=a("Frame",{Name="Stats",BackgroundTransparency=1,Size=d(1,0,0,0),LayoutOrder=D},self.Frame)
z.Instance,z.Holder=H,H
x:Track(H,function(N)
F=N
return L end)
ap.Bind(H,M)end,z)
function z:Set(N,O,P)
N=tostring(N)
local Q
for R,S in ipairs(A)do
if S.Name==N then
Q=R end end
z.Values[N]=O
if O==nil then
if Q then
table.remove(A,Q)end
return M()end
local R=typeof(O)=="number"and O==O and aj(O)<math.huge and O or nil
P=tostring(P or(R and ag(R*100+.5)/100 ..(w.Suffix or""))or O)
local S=A[Q]
if not S then
B+=1
S={Name=N,Added=B}
ai(A,S)elseif S.Amount==R and S.Shown==P then
return end
S.Amount,S.Shown=R,P
M()end
function z:Remove(N)
z:Set(N)end
function z:Clear()
A={}
table.clear(z.Values)
M()end
function z:SetText(N)
z.Text=N
M()end
function z:SetVisible(N)
z.Visible=N
M()end
return z end
function c.Divider(t,u,v)
local w,x=a("Frame",{Name="Divider",BackgroundTransparency=1,Size=d(1,0,0,u and 16 or 10)}),9
for y,z in pairs(v)do
w[y]=z end
w.Parent=t
if u then
x=aB(u,12,Enum.Font.GothamMedium)/2+9
f(aq(w,{Text=u,FontFace=as,TextSize=12,TextXAlignment=an.Center,Size=ae(1,1),ZIndex=3}),{TextColor3="TextMuted"})end
for y=0,1 do
local z=f(a("Frame",{AnchorPoint=ab(y,.5),Position=d(y,0,.5,0),Size=d(.5,-x,0,1),BackgroundTransparency=.55,BorderSizePixel=0},w),{BackgroundColor3="Rim"})
a("UIGradient",{Rotation=y==0 and 0 or 180,Transparency=aO(0,1,1,.3)},z)end
if u then
return w end
local y=f(a("Frame",{AnchorPoint=ab(.5,.5),Position=ae(.5,.5),Size=b(4,4),BackgroundTransparency=.15,BorderSizePixel=0},w),{BackgroundColor3="Accent"})
al(y,1)
return w end
function aw:AddDivider(t)
local u=typeof(t)=="table"and t or{Text=t}
local v,w,x=u.MarginTop or u.Margin or 0,u.MarginBottom or u.Margin or 0,self:NextOrder()
local y=self:Control({Type="Divider",Text=u.Text,MarginTop=v,MarginBottom=w},nil,u)
self:Mount(function()
local z=self.Frame
if v+w>0 then
z=a("Frame",{Name="Margins",BackgroundTransparency=1,Size=d(1,0,0,(u.Text and 16 or 10)+v+w),LayoutOrder=x},z)end
local A=c.Divider(z,u.Text,{LayoutOrder=x,Position=v>0 and b(0,v)or nil})
y.Holder=z==self.Frame and A or z
if not y.Visible then
y.Holder.Visible=false end end,y)
return y end
local t=1.6
local u={}
c.Button=u
function u.Color(v)
if c.Painted.Buttons then
return ao(1,1,1)end
return v.Risky and not v.Disabled and g.Danger or g.LensTint end
function u.Clear(v)
if v.Disabled then
return.95 end
return c.Painted.Buttons and.15 or v.Risky and.82 or.83 end
function u.Rim(v)
return v.Disabled and.9 or v.Risky and.55 or.76 end
function u.Light(v)
return v.Risky and g.Danger or g.Accent end
function u.Text(v)
return v.Risky and c.RiskyText()or g.TextPrimary end
function aw:AddButton(...)
local v,w=self.W,self:NextOrder()
local x
local y={}
local function z()
local A=0
for B,C in ipairs(y)do
if C.Visible then
A+=1 end end
for B,C in ipairs(y)do
local D=C.Visible and rawget(C,"Holder")
if D then
D.Size=d(1/A,-(8*(A-1))/A,1,0)end end
x.Visible=A>0 end
local function A(B,C)
local D=self:Control({Type=y[1]and"SubButton"or"Button",Text=B.Text or"Button",Func=B.Func or B.Callback,Risky=B.Risky==true,DoubleClick=B.DoubleClick==true,Icon=B.Icon or B.IconName},C,B,e.Buttons)
local E=#y+1
local F,G,H,I
local function J()
if I then
I:Destroy()end
I=aA(D.Holder,D.Icon,nil,15,4)
if I then
I.Position=d(0,18,.5,0)
f(I,{ImageColor3=function()
return u.Text(D)end,ImageTransparency=function()
return D.Disabled and.55 or 0 end})end
F.Position=b(I and 30 or 6,0)
D._fit()end
local function K()
if not x then
x=a("Frame",{Name="Buttons",BackgroundTransparency=1,Size=d(1,0,0,32),LayoutOrder=w},self.Frame)
a("UIListLayout",{FillDirection=Enum.FillDirection.Horizontal,SortOrder=Enum.SortOrder.LayoutOrder,Padding=am(0,8)},x)end
local L=f(a("TextButton",{Name="Button",Text="",AutoButtonColor=false,BorderSizePixel=0,LayoutOrder=E,ClipsDescendants=true,Visible=D.Visible}),{BackgroundColor3=function()
return u.Color(D)end,BackgroundTransparency=function()
return u.Clear(D)end})
ap.Corner(L,9,"ButtonCorner",9)
f(a("UIGradient",{Transparency=aO(0,0,1,.2)},L),aY("Buttons",90))
G=f(ap.Border(L),{Color=D.Risky and"Danger"or"Rim"})
F=f(aq(L,{Text=D.Text,TextSize=13,TextXAlignment=an.Center,Size=d(1,-12,1,0),Position=b(6,0),ZIndex=4}),{TextColor3=function()
return u.Text(D)end})
local function M()
F.TextTransparency=D.Disabled and.55 or 0
if I then
I.ImageTransparency=F.TextTransparency end
G.Transparency=u.Rim(D)
L.BackgroundColor3,L.BackgroundTransparency=u.Color(D),u.Clear(D)end
M()
D._paint=M
local N
local function O(P)
if not N and P then
N=c.Grain(L,3,L.AbsoluteSize.X/v.Scale.Scale-8,25,328,c.ENDS,{ImageColor3=function()
return u.Light(D)end})
if not N then
return end
N.AnchorPoint,N.Position,N.Size=ab(.5,.5),ae(.5,.5),d(1,-8,0,25)
N.ImageTransparency=1 end
if N then
ac(N,P and h.Hover or h.Leave,{ImageTransparency=P and c.Faint(.1)or 1})end end
local P,Q=false,false
local function R(S)
if S==Q or(S and c.Painted.Buttons)then
return end
Q=S
ac(L,h.Hover,{BackgroundColor3=S and u.Light(D)or u.Color(D),BackgroundTransparency=S and 0 or u.Clear(D)-(P and.1 or 0)})
ac(F,h.Hover,{TextColor3=S and aF()or u.Text(D)})
if I then
ac(I,h.Hover,{ImageColor3=S and aF()or u.Text(D)})end
if N then
N.ImageColor3=S and aF()or u.Light(D)end end
local S,T
local function U(V)
if not T then
if V==0 then
return end
local W=a("UIScale",{},L)
T=bF(au.Quick,au.Give,0,function(X)
W.Scale=1-X*.035 end,.004)end
T:Set(V)
if V==1 then
T.velocity+=20 end end
local function V()
H=nil
F.Text=D.Text
ac(F,h.Hover,{TextColor3=u.Text(D)})
ac(S,h.Exit,{Size=d(0,0,0,2)})end
L.MouseEnter:Connect(function()
if not D.Disabled then
P=true
ac(L,h.Hover,{BackgroundTransparency=u.Clear(D)-.1})
ac(G,h.Hover,{Transparency=.15,Color=u.Light(D)})
O(true)
ar"Hover"end
D:_tip(L)end)
L.MouseLeave:Connect(function()
P=false
R(false)
ac(L,h.Leave,{BackgroundTransparency=u.Clear(D)})
ac(G,h.Leave,{Transparency=u.Rim(D),Color=D.Risky and g.Danger or g.Rim})
O(false)
U(0)
v:HideTooltip(L)end)
L.MouseButton1Down:Connect(function()
if D.Disabled then
return end
U(1)
R(true)end)
L.MouseButton1Up:Connect(function()
U(0)
R(false)end)
L.MouseButton1Click:Connect(function()
if D.Disabled then
return end
c5(L,3)
ar(D.Risky and"Close"or"Press")
if D.DoubleClick and not H then
local W={}
H=W
F.Text="Click again to confirm"
ac(F,h.Hover,{TextColor3=g.Warning})
S=S or f(a("Frame",{Name="Fuse",AnchorPoint=ab(.5,1),Position=d(.5,0,1,0),BorderSizePixel=0,ZIndex=4},L),{BackgroundColor3="Warning"})
S.Size=d(1,0,0,2)
ac(S,TweenInfo.new(t,Enum.EasingStyle.Linear),{Size=d(0,0,0,2)})
at(t,function()
if H==W then
V()end end)
return end
if H then
V()end
if B.Confirm then
return v:Ask({Title=D.Text,Text=B.Confirm,Buttons={"Cancel",{Text=D.Text,Risky=D.Risky,Primary=true,Func=D.Func}}},L)end
e:SafeCallback(D.Func)end)
D.Holder,D._field,D._words,D._inset,D._taken=L,L,F,4,6
function D._fit()
F.Size=d(1,-F.Position.X.Offset-D._taken,1,0)end
if D.Icon then
J()end
L.Parent=x
z()end
function D:SetText(L)
D.Text=L
if F and not H then
F.Text=L end end
function D:SetIcon(L)
D.Icon=L
if F then
J()end end
function D:SetVisible(L)
j.SetVisible(D,L)
if F then
z()end end
function D:AddButton(...)
D.SubButton=A(s("Func",...))
return D.SubButton end
function D._gone()
aC(y,D)
if D.Type=="Button"then
for L,M in ipairs(table.clone(y))do
M:Destroy()end end
if x and y[1]then
z()elseif x then
x:Destroy()end end
ai(y,D)
self:Mount(K,D)
return D end
return A(s("Func",...))end end
bm.Settings=function(i,j,k)
local l=i.W
local m=(l.Level or 1)+1
local n=setmetatable({Level=m,OpenPopup=function(n,o,p,q,r)
l:OpenPopup(o,p,q,r or m)end,ClosePopup=function(n,o)
l:ClosePopup(o or m)end},{__index=l,__newindex=l})
local o=bx(n)
local p=a1(n,o)
p.Type,p.Parent,p.Within,p.Width="Settings",j,i,k.Width
local q,r,s,t,u
local function v(w)
s.Parent,s.Visible,s.Position,s.Size=n.Overlay,w,b(-4000,0),b(ah(p.Width or 250,n.Holder.Size.X.Offset-16),40)end
function o.Attach()
v(not o.Scope.hidden)end
local function w()
return math.ceil(t.AbsoluteContentSize.Y/n.Scale.Scale)+24 end
i:Mount(function()
q=f(a("TextButton",{Name="Gear",Text="",AutoButtonColor=false,BackgroundTransparency=.84,BorderSizePixel=0,TextSize=12,Size=b(24,24),LayoutOrder=700,ZIndex=5},j:_strip()),{BackgroundColor3="LensTint",TextColor3="TextSecondary",FontFace=aW.Bold.FontFace})
al(q,7)
f(a("UIStroke",{ApplyStrokeMode=Enum.ApplyStrokeMode.Border,Transparency=.55},q),{Color="Rim"})
r=aA(q,"settings",nil,15,5)
if r then
r.Position=ae(.5,.5)
f(r,{ImageColor3="TextSecondary"})else
q.Text="..."end
q.MouseEnter:Connect(function()
if not j.Disabled then
ac(q,h.Hover,{BackgroundTransparency=.7})end end)
q.MouseLeave:Connect(function()
ac(q,h.Leave,{BackgroundTransparency=.84})end)
q.MouseButton1Click:Connect(function()
p:Toggle()end)
p.Gear=q
p:Update()end,p)
o:Mount(function()
s=a("ScrollingFrame",{Name="Content",BackgroundTransparency=1,BorderSizePixel=0,CanvasSize=d(),ScrollBarThickness=2,ScrollingDirection=Enum.ScrollingDirection.Y,ZIndex=2},n.Overlay)
f(s,{ScrollBarImageColor3="Accent"})
a("UIPadding",{PaddingTop=am(0,12),PaddingLeft=am(0,12),PaddingRight=am(0,12)},s)
t=aT(s,aa.ElementGap)
p.Frame,p.Holder,p.Container=s,s,s
t:GetPropertyChangedSignal"AbsoluteContentSize":Connect(function()
if not u then
return end
s.CanvasSize=b(0,w())
u.Fit(w())end)end)
function p:Open()
i.Host:Build()
if u or not q or j.Disabled then
return end
o.Scope.hidden=false
o:Build()
v(true)
cc(o.Scope)
o:CatchUp()
local x,y=s.Size.X.Offset,ah(w(),n.Holder.Size.Y.Offset-40)
s.CanvasSize=b(0,w())
local z=a("Frame",{Name="SettingsCard",Size=b(x,0),ClipsDescendants=true})
bi(z,12,30)
n:PlacePopup(z,q,8,y)
s.Parent,s.Position,s.Size=z,d(),ae(1,1)
local A=h.Pour(n,z,q,x,y,true)
z.Catcher.MouseButton1Click:Connect(function()
l:ClosePopup(m)end)
function A.Gone()
if not u and s.Parent then
v(false)end end
ar"Open"
l:OpenPopup(A.Shell,function()
u,o.Scope.hidden=nil,true
A.Close()end)
u=A end
function p:Close()
if u then
l:ClosePopup(m-1)end end
function p:Toggle()
if u then
p:Close()else
p:Open()end end
function p:SetWidth(x)
p.Width=x end
function p:Resize()end
function p:Update()
if j.Disabled then
p:Close()end
if r then
r.ImageTransparency=j.Disabled and.6 or 0 end end
function p:Destroy()
if p.Destroyed then
return end
p.Destroyed,j.Settings=true,nil
p:Close()
for x,y in ipairs(table.clone(p.Elements))do
y:Destroy()end
aC(j.Addons,p)
aC(be,o.Scope)
if q then
q:Destroy()end
if s then
s:Destroy()end end
ai(j.Addons,p)
j.Settings=p
return p end
do
local i,j,k=44,24,18
local l=14
local m,n=8,5
local function o(p,q)
local r=f(a("Frame",{Name="Switch",Size=b(i,j),BorderSizePixel=0,LayoutOrder=1000,ZIndex=3}),{BackgroundColor3="Field",BackgroundTransparency=cg})
ap.Corner(r,m,"SwitchCorner",m)
local s=f(a("UIStroke",{},r),{Color=bI})
local t=ci(r,k,nil,6)
ap.Corner(t,n,"SwitchCorner",m)
local u,v,w
local x=c.Lit(q,cF)
local function y()
u=ch(r,4,x,"Toggles")
v=u:FindFirstChildOfClass"UIGradient"
ap.Corner(u,m,"SwitchCorner",m)
u.Size=ae(1,1)
u.BackgroundTransparency=1
w=cn(u,5,cM,.1)
w.from=64
w.Label.Size=b(20,20)
w:Fit(26)
w:Draw()end
local z,A,B=q.Value and 1 or 0,0,0
local C=aG()
local function D()
local E=ah(6,aj(A)*1.2)+B*5
local F=l+(k-l)*z
local G=F-2*z+E
local H=F-ah(3,E*.3)
local I=j/2
local J=I+(i-j)*z+(.5-af(z,0,1))*B*5
C(t,"Position",b(J,j/2))
C(t,"Size",b(G,H))end
local E=bF(520,au.Give,z,function(E,F)
z,A=E,F
D()end,.002)
local F
local function G()
local H,I=q.Value,g.Knob
if not H then
I=g.Glyph:Lerp(g.Deep,.4)elseif not c.Current.paint.Knobs and g.Knob.G<=.5 then
I=ao(1,1,1)end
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
F=bF(au.Quick,au.Give,0,function(L)
if L==B then
return end
B=L
D()end,.002)end
F:Set(K)end
function I.hold(K,L,M)
local N=(K.Position.X-r.AbsolutePosition.X)/L
local O,P,Q,R=K.Position,nil,i-j,nil
I.press(1)
aL(K,function(S)
local T=S-O
if N<-8 or N>i+8 then
return end
if not P then
if aj(T.X)<5 or aj(T.Y)>aj(T.X)then
return end
P,I.sliding=z-T.X/L/Q,true
R=K.UserInputType==Enum.UserInputType.Touch and r:FindFirstAncestorWhichIsA"ScrollingFrame"
if R then
R.ScrollingEnabled=false end end
E:Snap(af(P+T.X/L/Q,0,1))end,function(S,T)
I.press(0)
if not P then
return end
I.sliding=false
if R then
R.ScrollingEnabled=true end
local U=S.X/L/Q
E.velocity=af(U,-8,8)
if T then
M(q.Value)else
M(if aj(U)>12 then U>0 else z>.5)end end)end
function I.hover(K)
J=K
if u then
w:Hover(K and q.Value)end end
p.SetControl(r,i)
return I end
local function p(q,r)
local s=a("Frame",{Name="Checkbox",Size=b(20,20),LayoutOrder=1000,ZIndex=3})
a6(s,7,true)
local t=c.Lit(r,cF)
local u=ch(s,4,t,"Toggles")
u.AnchorPoint,u.Position=ab(.5,.5),ae(.5,.5)
ap.Corner(u,7,"ButtonCorner",9)
local v=u:FindFirstChildOfClass"UIGradient"
local function w()
return r.Value and(r.Disabled and.6 or 0)or 1 end
local function x()
return ae(r.Value and 1 or.6,r.Value and 1 or.6)end
local y=cO(s,5)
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
function aw:AddToggle(q,r)
r=r or{}
local s,t=self.W,self.Host
local u=self:Control({Type="Toggle",Value=r.Default==true,Text=r.Text or tostring(q),Risky=r.Risky==true},q,r,e.Toggles)
local v=r.Checkbox==true or e.ForceCheckbox
local w=self:NextOrder()
local x,y
local function z()
if u.Risky then
return c.RiskyText()end
return u.Value and g.TextPrimary or g.TextSecondary end
local function A()
x.Label.TextTransparency=u.Disabled and.5 or 0
y.dim()end
self:Mount(function()
x=cr(self,30,w)
x.Label.Text=u.Text
f(x.Label,{TextColor3=z})
y=if v then p(x,u)else o(x,u)
local B=f(a("TextButton",{Name="Hitbox",Text="",AutoButtonColor=false,AnchorPoint=ab(.5,.5),Position=ae(.5,.5),Size=d(1,8,1,6),BackgroundTransparency=1,BorderSizePixel=0,ZIndex=1},x.Row),{BackgroundColor3="LensTint"})
al(B,11)
B.MouseEnter:Connect(function()
if not u.Disabled then
ac(B,h.Hover,{BackgroundTransparency=.94})
if y.hover then
y.hover(true)end
ar"Hover"end
u:_tip(B)end)
B.MouseLeave:Connect(function()
ac(B,h.Leave,{BackgroundTransparency=1})
if y.press then
y.press(0)
y.hover(false)end
s:HideTooltip(B)end)
local C=0
if y.hold then
B.InputBegan:Connect(function(D)
if u.Disabled or not aI(D)then
return end
y.hold(D,s.Scale.Scale,function(E)
C=os.clock()
if E==u.Value then
return y.render(false)end
u:SetValue(E)
ar(E and"ToggleOn"or"ToggleOff")end)end)end
B.MouseButton1Click:Connect(function()
if u.Disabled or y.sliding or os.clock()-C<.05 then
return end
u:SetValue(not u.Value)
ar(u.Value and"ToggleOn"or"ToggleOff")end)
A()
if not u.Visible then
x.Row.Visible=false end
u.Container,u.TextLabel,u._strip=x.Row,x.Label,x.Strip
x.Row.Parent,u.Holder=self.Frame,x.Row
function u._paint()
x.Label.TextColor3=z()
A()end end,u)
function u:SetValue(B)
u.Value=B==true
if x then
local C=t:Seen()
y.render(not C)
if C then
ac(x.Label,h.Hover,{TextColor3=z()})else
x.Label.TextColor3=z()end end
for C,D in ipairs(u.Addons)do
if D.SyncToggleState then
D.Toggled=u.Value end end
bn(u)
if u._synced then
e:UpdateKeybindFrame()end end
function u:SetText(B)
u.Text=B
if x then
x.Label.Text=B end end
return u end
function aw:AddCheckbox(q,r)
return self:AddToggle(q,aP(r or{},{Checkbox=true}))end end
local b7
do
local function i()
return ap.Get("SliderHeight",20)end
local function j()
return ag(i()/2)end
function b7(k)
k.CornerRadius=am(0,ag(i()*.35+.5))end
local function k(l)
l.CornerRadius=am(0,ag(i()*.2+.5))end
local function l(m,n,o,p,q)
local r,s=m.W,m.Host
local t=n.Compact
local u=a("Frame",{Name="Slider",BackgroundTransparency=1,LayoutOrder=p})
local v,w=i(),j()
local x,y=0,0
local function z()
if not t then
return end
local A=ad(aB(q(n.Min),12,Enum.Font.GothamBold),aB(q(n.Max),12,Enum.Font.GothamBold))
x=ad(62,aB(n.Text,13,Enum.Font.GothamMedium)+10)
y=A+16+8 end
z()
local A=f(aq(u,{Name="Label",Text=n.Text,FontFace=as,TextSize=13,Size=t and d(0,x,1,0)or d(1,-90,0,18),ZIndex=2}),{TextColor3="TextSecondary"})
local B=f(aq(u,{Name="Value",TextSize=12,FontFace=bb,TextTruncate=Enum.TextTruncate.None,TextXAlignment=an.Right,AnchorPoint=ab(1,t and.5 or 0),Position=t and d(1,0,.5,0)or d(1,0,0,0),ZIndex=2}),{TextColor3="TextPrimary"})
local C=f(a("Frame",{Name="Tube",AnchorPoint=ab(0,t and.5 or 1),Position=t and d(0,x,.5,0)or d(0,0,1,0),Size=d(1,-x-y,0,v),BorderSizePixel=0,ZIndex=2},u),{BackgroundColor3="Field",BackgroundTransparency=cg})
ap.Bind(a("UICorner",{},C),b7)
f(a("UIStroke",{Transparency=.78},C),{Color=bI})
local D=c.Lit(n,c_)
local E=ch(C,3,D,"Sliders")
ap.Bind(a("UICorner",{},E),b7)
local F=cn(E,4,cN,.1)
local G=ci(C,v-4,nil,6)
ap.Bind(a("UICorner",{},G),k)
local H,I
local J=aG()
local K={}
local function L()
local M=n.Max-n.Min
local N=n.Rounding==0 and M>=2 and M<=12 and ag(M-1)or 0
for O=1,ad(N,#K)do
local P=K[O]
if not P then
P={Frame=a("Frame",{AnchorPoint=ab(.5,.5),Size=b(2,6),BorderSizePixel=0,ZIndex=5},C)}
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
N=aB(P,12,Enum.Font.GothamBold)+4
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
H=f(aq(C,{Name="Bubble",Text=M,TextSize=11,TextTruncate=Enum.TextTruncate.None,TextXAlignment=an.Center,AnchorPoint=ab(.5,1),Size=b(N+12,20),BackgroundTransparency=0,BorderSizePixel=0,ZIndex=8}),{BackgroundColor3="Accent",TextColor3=aF})
al(H,6)
I=a("UIScale",{Scale=0},H)end
ac(I,Q and h.Enter or h.Exit,{Scale=Q and 1 or 0})end
local Q=a("TextButton",{Name="Hitbox",Text="",AutoButtonColor=false,BackgroundTransparency=1,Position=b(0,-4),Size=d(1,0,1,8),ZIndex=10},C)
local R=aG()
local S,T=false,false
local U,V
local W,X=0,0
local Y=0
local Z,_=0,0
local aE,aU=0,0
local a8,a9=0,0
local bo=0
local function by()
local b8=w+4
local cs=ag(b8*(1-W)+.5)
J(E,"Size",d(W,cs,1,0))
F:Fit(W*bo+cs,v)
local ct=ah(4,aj(X)/160)
local cu=(W>.5 and 1 or-1)*a8-math.sign(X)*ct/2
J(G,"Position",d(W,cs-b8/2+cu,.5,0))
J(G,"Size",b(w+aE*3+ct-a8*2,v-4+aE*2-ct*.3+a8))
if H then
J(H,"Position",d(W,cs-b8/2,0,-5))end
for cv,cR in ipairs(K)do
local cS=cR.Pct<=W+.001
cR.Lit=cS
R(cR.Frame,"BackgroundColor3",cS and g.Knob or g.Rim)
R(cR.Frame,"BackgroundTransparency",cS and 1 or.6)end end
s:Track(C,function(b8)
bo=b8
return by end)
local b8
if t then
s:Track(u,function(cs)
b8=function()
local ct=ag(af(cs-y-56,0,x))
J(A,"Size",d(0,ad(0,ct-8),1,0))
J(C,"Position",d(0,ct,.5,0))
C.Size=d(1,-ct-y,0,v)end
return b8 end,true)end
local function cs()
z()
if b8 then
b8()end end
local ct=v
local cu=ax.Room*aR()
ap.Bind(u,function()
v,w=i(),j()
u.Size=d(1,0,0,t and ad(26,v)or 26+v)
if cu~=ax.Room*aR()then
cu=ax.Room*aR()
cs()
local cv=M
if cv then
M=nil
O(cv)end end
if v==ct then
return end
ct=v
C.Size=d(1,C.Size.X.Offset,0,v)
L()
by()end)
local function cv(cR)
if n.Max==n.Min then
return 0 end
return af((cR-n.Min)/(n.Max-n.Min),0,1)end
W=cv(n.Value)
local function cR(cS)
if not V then
return cS end
local cT=cS*V
local cU=ag(cT+.5)
local cV=(cT-cU)*2
return(cU+math.sign(cV)*aj(cV)^2.2/2)/V end
local cS={Whole=true}
function cS:Step(cT)
local cU=ad(1,bo-w-4)
local cV,cW=cv(n.Value),0
if U then
cV=cR(af(U,0,1))
Y+=((cV-W+Z)*cU/cT-Y)*(1-math.exp(-cT/.04))
Z,_=ak.Solve(Z,_,0,1400,1,cT)
W,X=cV+Z,Y+_*cU
cW=ah(1,ad(-U,U-1,0)*cU/40)else
local cX
W,cX=ak.Solve(W,X/cU,cV,au.Move,au.Give,cT)
X=cX*cU
if W<0 or W>1 then
W,a9,X=af(W,0,1),a9+ah(8,aj(X)/40),0 end end
local cX=T and 1 or S and.4 or 0
aE,aU=ak.Solve(aE,aU,cX,T and au.Quick or au.Move,au.Give,cT)
a8,a9=ak.Solve(a8,a9,cW,au.Quick,au.Give,cT)
if aj(W-cV)*cU>.15 or aj(X)>3 or aj(_)*cU>3 or aj(aE-cX)+aj(a8-cW)>.02 or aj(aU)+aj(a9)>.4 then
return true end
W,X,Z,_,aE,aU,a8,a9=cV,0,0,0,cX,0,cW,0
return false end
function cS:Render()
F.drive=T and 3+ah(15,aj(X)/40)or nil
by()end
local cT=0
local function cU(cV)
local cW,cX=C.AbsolutePosition.X,C.AbsoluteSize.X
if cX<=0 then
return end
local db=(w+4)/2*r.Scale.Scale
local dc=U
U=(cV-cT-cW-db)/ad(1,cX-db*2)
if dc and(U>=1 and dc<1 or U<=0 and dc>0)then
a9+=ah(8,aj(X)/40)
ar"End"end
n:SetValue(n.Min+(n.Max-n.Min)*af(U,0,1))
ak.Wake(cS)end
local function cV(cW,cX)
local db=ag((n.Max-n.Min)*10^n.Rounding+.5)
V=db>=1 and bo/db>=10 and db or nil
local dc=W
U,Y=W,0
cT=cW-C.AbsolutePosition.X-((w+4)/2+W*(bo-w-4))*r.Scale.Scale
if not cX then
cT=0
cU(cW)end
Z,_=dc-cR(af(U,0,1)),cX and 0 or X/ad(1,bo-w-4)end
local function cW(cX)
T=cX
ar(cX and"Press"or"ToggleOff")
F:Hold(cX)
P(cX)
ak.Wake(cS)end
Q.MouseEnter:Connect(function()
S=true
if not n.Disabled then
F:Hover(true)end
ar"Hover"
ak.Wake(cS)
n:_tip(Q)end)
Q.MouseLeave:Connect(function()
S=false
F:Hover(false)
ak.Wake(cS)
r:HideTooltip(Q)end)
Q.InputBegan:Connect(function(cX)
if not aI(cX)or n.Disabled or T then
return end
local db=cX.UserInputType==Enum.UserInputType.Touch
local dc,dd=cX.Position,nil
local de=C.AbsolutePosition.X+((w+4)/2+W*(bo-w-4))*r.Scale.Scale
local df=aj(dc.X-de)<=(w/2+(db and 14 or 3))*r.Scale.Scale
local function dg(dh)
dd=db and Q:FindFirstAncestorWhichIsA"ScrollingFrame"
if dd then
dd.ScrollingEnabled=false end
cW(true)
cV(dh,df)end
if df or not db then
dg(dc.X)end
local dh=false
aL(cX,function(di)
if n.Disabled then
return end
if not T and not dh then
local dj,dk=aj(di.X-dc.X),aj(di.Y-dc.Y)
if ad(dj,dk)<8 then
return end
dh=dk>dj
if not dh then
dg(di.X)end end
if T then
cU(di.X)end end,function(di,dj)
if not T then
if dh or dj or n.Disabled then
return end
dg(dc.X)end
if dd then
dd.ScrollingEnabled=true end
U=nil
X=af(di.X/r.Scale.Scale*.3,-160,160)
cW(false)end)end)
local cX
local db=a("TextButton",{Name="Type",Text="",AutoButtonColor=false,BackgroundTransparency=1,AnchorPoint=ab(1,.5),Position=d(1,4,.5,0),Size=d(1,12,1,6),ZIndex=11},B)
db.MouseButton1Click:Connect(function()
if n.Disabled or cX or o.AllowRightClickInput==false then
return end
cX=a("TextBox",{Name="Number",BackgroundTransparency=1,TextXAlignment=an.Right,TextSize=12*aR(),FontFace=ax.Bold,TextColor3=bg(),Text=string.format("%."..n.Rounding.."f",n.Value),ClearTextOnFocus=false,AnchorPoint=B.AnchorPoint,Position=B.Position,Size=b(ad(64,N),18),ZIndex=12},u)
a("Frame",{BackgroundColor3=bg(),BorderSizePixel=0,AnchorPoint=ab(1,1),Position=ae(1,1),Size=b(ad(28,N),1),ZIndex=12},cX)
B.Visible=false
cX.FocusLost:Connect(function()
local dc=tonumber((cX.Text:gsub("[^%d%.%-]","")))
cX:Destroy()
cX,B.Visible=nil,true
if dc then
n:SetValue(dc)end end)
cX:CaptureFocus()
cX.CursorPosition,cX.SelectionStart=#cX.Text+1,1 end)
local dc={Holder=u,Label=A,Refit=cs}
function dc.range()
cs()
L()
by()end
function dc.show(dd)
O(q(n.Value))
if U then
return end
if dd then
if W~=cv(n.Value)then
ak.Wake(cS)end else
W,X=cv(n.Value),0
by()end end
function dc.changed(dd)
if dd then
F:Wake(1.2)end
if T then
ar("Tick",.9+.25*cv(n.Value))end end
function dc.disable(dd)
A.TextTransparency=dd and.5 or 0
B.TextTransparency=dd and.5 or 0
E:FindFirstChildOfClass"UIGradient".Color=D()
E.BackgroundTransparency=dd and.6 or 0
F:Show(not dd,true)
G.BackgroundTransparency=dd and.3 or 0 end
return dc end
function aw:AddSlider(m,n)
n=n or{}
local o=self.Host
local p=self:Control({Type="Slider",Min=n.Min or 0,Max=n.Max or 100,Rounding=n.Rounding or 0,Suffix=n.Suffix or"",Prefix=n.Prefix or"",Text=n.Text or tostring(m),Compact=n.Compact==true,HideMax=n.HideMax},m,n,e.Options)
local q=self:NextOrder()
local r
local function s(t)
local u=n.FormatDisplayValue and n.FormatDisplayValue(p,t)
if u~=nil then
return tostring(u)end
local v=p.Rounding>0 and string.format("%."..p.Rounding.."f",t)or tostring(ag(t+.5))
v=p.Prefix..v..p.Suffix
return if p.HideMax==false then v.."/"..p.Prefix..p.Max..p.Suffix else v end
local function t(u)
local v,w,x=p.Min,ad(p.Min,p.Max),10^p.Rounding
u=ag(af(u,v,w)*x+.5)/x
if u>w then
u=ag(w*x)/x elseif u<v then
u=math.ceil(v*x)/x end
return af(u,v,w)end
function p:SetValue(u)
u=tonumber(u)
if not u or u~=u then
return end
u=t(u)
local v=u~=p.Value
p.Value=u
local w=r and o:Seen()
if r then
r.show(w)end
if v then
if r then
r.changed(w)end
bn(p)end end
function p:SetMin(u)
p.Min=u
if r then
r.range()end
p:SetValue(p.Value)end
function p:SetMax(u)
p.Max=u
if r then
r.range()end
p:SetValue(p.Value)end
function p:SetPrefix(u)
p.Prefix=tostring(u or"")
if r then
r.show(false)end end
function p:SetSuffix(u)
p.Suffix=tostring(u or"")
if r then
r.show(false)end end
function p:SetText(u)
p.Text=u
if r then
r.Label.Text=u
r.Refit()end end
p.Value=t(tonumber(n.Default)or p.Min)
self:Mount(function()
r=l(self,p,n,q,s)
r.show(false)
if p.Disabled then
r.disable(true)end
if not p.Visible then
r.Holder.Visible=false end
r.Holder.Parent,p.Holder=self.Frame,r.Holder
function p._paint()
r.disable(p.Disabled)
r.show(false)end end,p)
return p end end
function e:DropdownDivider(i)
return{DropdownDivider=true,Title=i}end
do
local i=e.IsMobile and 37 or 32
local j=38
local k=7
local l=8
function aw:AddDropdown(m,n)
n=n or{}
local o=self.W
local p=self:Control({Type="Dropdown",Values=n.Values or{},Multi=n.Multi==true,AllowNull=n.AllowNull==true,SpecialType=n.SpecialType,Text=n.Text,DragSelect=n.DragSelect==true,ValueImages=n.ValueImages or{},FormatValue=n.FormatValue,FormatListValue=n.FormatListValue,FormatDisplayValue=n.FormatDisplayValue,DefaultValues=n.Values},m,n,e.Options)
local q,r=self:NextOrder(),n.Text~=nil
local function s()
local t,u={},p.FormatListValue or p.FormatValue
local function v(w,x,y,z)
y=tostring(if u then u(x)else y)
local A=if u then y:gsub("<.->","")else y
ai(t,{Key=w,Raw=x,Label=y,Plain=A,Image=p.ValueImages[w]or p.ValueImages[x]or z or nil})end
if p.SpecialType=="Player"then
for w,x in ipairs(aX:GetPlayers())do
if x~=aX.LocalPlayer or n.ExcludeLocalPlayer==false then
v(x.Name,x,x.DisplayName,n.EnablePlayerImages and"rbxthumb://type=AvatarHeadShot&id="..x.UserId.."&w=48&h=48")end end elseif p.SpecialType=="Team"then
for w,x in ipairs(aJ"Teams":GetTeams())do
v(x.Name,x,x.Name)end elseif#p.Values>0 then
for w,x in ipairs(p.Values)do
if typeof(x)=="table"and x.DropdownDivider then
ai(t,{Divider=true,Title=x.Title and tostring(x.Title),Plain=""})else
v(x,x,x)end end else
local w={}
for x in pairs(p.Values)do
ai(w,x)end
table.sort(w,function(x,y)
return tostring(x)<tostring(y)end)
for x,y in ipairs(w)do
v(y,p.Values[y],p.Values[y])end end
return t end
local function t(u)
if p.Multi then
return p.Value[u]==true end
return p.Value==u end
local function u()
local v=p.FormatDisplayValue or p.FormatValue
if v or p.Multi or p.SpecialType or#p.Values==0 or next(p.ValueImages)then
local w,x={},nil
for y,z in ipairs(s())do
if not z.Divider and t(z.Key)then
ai(w,v and tostring(v(if p.Multi then z.Raw else tostring(z.Raw)))or z.Label)
x=x or z.Image end end
return w,x end
local w=p.Value
if w==nil or not table.find(p.Values,w)then
return{}end
return{tostring(w)}end
local function v(w,x,y)
local z=aA(w,x,nil,18,4)
if not z then
return nil end
z.Position=d(0,y,.5,0)
if z.ImageRectSize.X>0 then
z.ImageColor3=g.TextSecondary else
al(z,5)end
return z end
local w,x,y,z,A,B,C,D
local E,F,G=0,nil,nil
local function H(I,J)
if A.Text~=I then
A.Text=I end
if A.TextColor3~=J then
A.TextColor3=J end end
local function I()
if not A then
return end
local J,K=u()
if K~=F then
if G then
G:Destroy()end
F,G=K,v(y,K,20)
A.Position=b(G and 36 or 12,0)
p._fit()end
if#J==0 then
H(n.Placeholder or"Select...",g.TextMuted)else
local L=table.concat(J,", ")
if#J>1 and aB(L,13,Enum.Font.GothamMedium)>E+A.Size.X.Offset-4 then
L=#J.." picked"end
H(L,g.TextPrimary)end end
local J
local function K()
I()
if J then
J()end
bn(p)end
local L=false
local function M()
if L or p.Disabled then
return end
L=true
local N=s()
local O=n.Searchable==true or#N>l
local P=O and 38 or 0
local Q=0
local R=0
for S,T in ipairs(N)do
Q=ad(Q,#T.Plain)
if T.Image then
R=26 end end
local S=y.AbsoluteSize.X/o.Scale.Scale
for T,U in ipairs(N)do
if#U.Plain>Q-3 then
S=ad(S,ah(320,aB(U.Plain,13,Enum.Font.GothamMedium)*1.05+62+R))end end
S=math.ceil(S)
local T=p.Multi and#N>1 and j or 0
local U=n.MaxVisibleDropdownItems
U=if U then af(U,1,ad(3,(o.Holder.Size.Y.Offset-120)//i))else k
local V=ah(#N,U)*i
local W=12+P+ad(V,i)+T
local X=a("Frame",{Name="DropdownDrawer",Size=b(S,0),ClipsDescendants=true,ZIndex=1},nil)
bi(X,12,40)
o:PlacePopup(X,y,6,W)
local Y
if O then
local Z=aA(X,"search",nil,15,3)
if Z then
Z.Position=b(21,22)
f(Z,{ImageColor3="TextMuted"})end
f(a("Frame",{Position=b(10,P+1),Size=d(1,-20,0,1),BackgroundTransparency=.82,BorderSizePixel=0,ZIndex=3},X),{BackgroundColor3="Rim"})
Y=f(a("TextBox",{BackgroundTransparency=1,Position=b(36,4),Size=d(1,-46,0,P-2),Text="",PlaceholderText="Search",FontFace=as,TextSize=13,TextXAlignment=an.Left,ClearTextOnFocus=false,ZIndex=3},X),{TextColor3="TextPrimary",PlaceholderColor3="TextMuted",FontFace=aW.Medium.FontFace})
aV(Y)end
local Z=a("ScrollingFrame",{BackgroundTransparency=1,BorderSizePixel=0,Position=b(0,6+P),Size=d(1,0,1,-(12+P+T)),CanvasSize=d(),ScrollBarThickness=2,ScrollingDirection=Enum.ScrollingDirection.Y,ZIndex=2},X)
f(Z,{ScrollBarImageColor3="Accent"})
local _=a("Frame",{BackgroundTransparency=1,Position=b(6,0),Size=d(1,-12,0,i),Visible=false,ZIndex=2},Z)
local aE=f(a("Frame",{AnchorPoint=ab(.5,.5),Position=ae(.5,.5),Size=ae(1,1),BackgroundTransparency=.92,BorderSizePixel=0,ZIndex=2},_),{BackgroundColor3="LensTint"})
al(aE,8)
local aU=bw(_,aE,bZ.ListLens)
local a8=cB{{aE,"BackgroundTransparency"}}
a8(0)
local a9
local bo=W-(12+P+T)
local by,b8,cs,ct={},{},{},{}
J=function()
for cu,cv in pairs(ct)do
cv()end end
local cu=p.Multi and p.DragSelect and not e.IsMobile
local function cv(cR,cS)
local cT=p.Value
local function cU(cV)
local cW=af((cV.Y-Z.AbsolutePosition.Y+Z.CanvasPosition.Y)//(i*o.Scale.Scale)+1,1,#b8)
p.Value=table.clone(cT)
for cX=ah(cR,cW),ad(cR,cW)do
local db=b8[cX].Key
if db~=nil and not p.DisabledValues[db]then
p.Value[db]=not cT[db]or nil end end
I()
if J then
J()end end
cU(cS.Position)
aL(cS,cU,K)end
local function cR(cS)
local cT=b8[cS]
local cU=(cS-1)*i
if cT.Divider then
return ai(by,(c.Divider(Z,cT.Title,{Position=b(12,cU),Size=d(1,-24,0,i),ZIndex=3})))end
local cV=a("TextButton",{Name=cT.Label,Text="",AutoButtonColor=false,BackgroundTransparency=1,Position=b(6,cU),Size=d(1,-12,0,i),ZIndex=3},Z)
ai(by,cV)
local cW=p.DisabledValues[cT.Key]
local cX=cT.Image and v(cV,cT.Image,19)
if cX and cW then
cX.ImageTransparency=.55 end
local db=aq(cV,{Text=cT.Label,FontFace=as,TextSize=13,RichText=cT.Label~=cT.Plain or nil,Position=b(10+R,0),Size=d(0,S-52-R,1,0),TextColor3=t(cT.Key)and g.TextPrimary or g.TextSecondary,TextTransparency=cW and.55 or 0,ZIndex=4})
local dc,dd
local function de()
dc=bj(cV,8,2)
dc.Size,dc.BackgroundTransparency=d(1,0,1,-2),1
dd=bL(cV,4,20,20,6)
dd.Position=d(0,S-30,.5,0)
local df=aA(dd,"check",nil,14,5)
if df then
df.Position,df.ImageColor3=ae(.5,.5),aF()end end
local df
local function dg(dh)
local di=t(cT.Key)
if di==df then
return end
df=di
local dj=di and g.TextPrimary or g.TextSecondary
if di and not dc then
de()end
if dc then
dd.Visible=di
local dk=di and cj()or 1
if dh then
dc.BackgroundTransparency=dk else
ac(dc,h.Hover,{BackgroundTransparency=dk})end end
if dh then
db.TextColor3=dj else
ac(db,h.Hover,{TextColor3=dj})end end
dg(true)
ct[cS]=dg
cV.MouseEnter:Connect(function()
aU:SetTarget(cU)
if not _.Visible then
aU:Snap()end
_.Visible=true
if not a9 then
a8(1,h.Hover)end
a9=cS
if not t(cT.Key)then
ac(db,h.Hover,{TextColor3=g.TextPrimary})end end)
cV.MouseLeave:Connect(function()
task.defer(function()
if a9~=cS or not cV.Parent then
return end
a9=nil
a8(0,h.Leave)end)
if not t(cT.Key)then
ac(db,h.Leave,{TextColor3=g.TextSecondary})end end)
if cu then
return cV.InputBegan:Connect(function(dh)
if not cW and dh.UserInputType==Enum.UserInputType.MouseButton1 then
cv(cS,dh)end end)end
cV.MouseButton1Click:Connect(function()
if cW then
return end
if p.Multi then
p.Value[cT.Key]=(not p.Value[cT.Key])or nil
K()else
if p.Value==cT.Key and p.AllowNull then
p.Value=nil else
p.Value=cT.Key end
K()
o:ClosePopup()end end)end
local function cS()
local cT=ad(0,#b8*i-bo)
local cU=af(Z.CanvasPosition.Y/o.Scale.Scale,0,cT)
local cV=ad(1,ag(cU/i)-1)
local cW=ah(#b8,math.ceil((cU+bo)/i)+2)
for cX=cV,cW do
if not cs[cX]then
cs[cX]=true
cR(cX)end end end
local cT
local function cU(cV)
for cW,cX in ipairs(by)do
cX:Destroy()end
table.clear(by)
table.clear(b8)
table.clear(cs)
table.clear(ct)
local cW=cV and cV~=""and cV:lower()or nil
local cX
for db,dc in ipairs(N)do
if cW and dc.Divider then
cX=dc elseif not cW or dc.Plain:lower():find(cW,1,true)then
if cX then
ai(b8,cX)end
cX=nil
ai(b8,dc)end end
Z.CanvasSize=b(0,#b8*i)
cS()
if#b8==0 and not cT then
cT=f(aq(Z,{FontFace=as,TextSize=13,TextXAlignment=an.Center,Size=d(1,0,0,i),ZIndex=4}),{TextColor3="TextMuted"})end
if cT then
cT.Visible,cT.Text=#b8==0,cW and"Nothing found"or"Nothing here yet"end end
Z:GetPropertyChangedSignal"CanvasPosition":Connect(cS)
cU(nil)
if Y then
Y:GetPropertyChangedSignal"Text":Connect(function()
_.Visible,a9=false,nil
a8(0)
cU(Y.Text)end)end
if T>0 then
local function cV(cW,cX,db)
local dc=f(a("TextButton",{Name=cW,Text=cW,AutoButtonColor=false,BackgroundTransparency=.88,BorderSizePixel=0,TextSize=12,AnchorPoint=ab(cX,1),Position=d(cX,6-12*cX,1,-6),Size=d(.5,-9,0,T-8),ZIndex=4},X),{TextColor3="TextPrimary",BackgroundColor3="LensTint",FontFace=aW.Bold.FontFace})
al(dc,8)
f(a("UIStroke",{ApplyStrokeMode=Enum.ApplyStrokeMode.Border,Transparency=.6},dc),{Color="Rim"})
dc.MouseEnter:Connect(function()
ac(dc,h.Hover,{BackgroundTransparency=.78})end)
dc.MouseLeave:Connect(function()
ac(dc,h.Leave,{BackgroundTransparency=.88})end)
aV(dc)
dc.MouseButton1Click:Connect(db)end
local function cW(cX)
local db=false
for dc,dd in ipairs(b8)do
if not dd.Divider and t(dd.Key)~=cX and not p.DisabledValues[dd.Key]then
p.Value[dd.Key],db=cX or nil,true end end
if db then
K()end end
cV("Pick all",0,function()
cW(true)end)
cV("Clear",1,function()
cW(false)end)end
ac(z,h.Hover,{Transparency=.35})
B(true)
local cV=h.Pour(o,X,y,S,W)
o:OpenPopup(cV.Shell,function()
L,J=false,nil
ac(z,h.Leave,{Transparency=p.Disabled and.9 or.78})
B(false)
cV.Close()end)end
local function N(O)
local P={}
if O==""then
return P end
for Q,R in pairs(typeof(O)=="table"and O or{O})do
if typeof(Q)=="number"and typeof(R)~="boolean"then
P[R]=true elseif R then
P[Q]=true end end
return P end
function p:SetValue(O)
p.Value=if p.Multi then N(O)else O
K()end
function p:SetValues(O)
p.Values=O or{}
local P={}
for Q,R in ipairs(s())do
if not R.Divider then
P[R.Key]=true end end
if p.Multi then
for Q in pairs(p.Value)do
if not P[Q]then
p.Value[Q]=nil end end elseif p.Value~=nil and not P[p.Value]then
p.Value=nil end
if L then
o:ClosePopup()end
if C then
C()end
I()end
function p:AddValues(O)
local P=table.clone(p.Values)
for Q,R in pairs(typeof(O)=="table"and O or{O})do
if typeof(Q)~="number"then
P[Q]=R elseif#P==0 and next(P)then
P[R]=R else
ai(P,R)end end
p:SetValues(P)end
function p:SetDisabledValues(O)
p.DisabledValues=N(O)
if L then
o:ClosePopup()end end
function p:AddDisabledValues(O)
p:SetDisabledValues(aP(p.DisabledValues,N(O)))end
function p:SetValueImages(O)
p.ValueImages=O or{}
if L then
o:ClosePopup()end
I()end
function p:AddValueImages(O)
p:SetValueImages(aP(p.ValueImages,O))end
function p:SetDragSelect(O)
p.DragSelect=O==true
if L then
o:ClosePopup()end end
function p:GetActiveValues(O)
if not p.Multi then
return p.Value~=nil and 1 or 0 end
local P={}
for Q in pairs(p.Value)do
ai(P,Q)end
return if O==true then#P else P end
function p:SetText(O)
p.Text=O
if x then
x.Text=O end
if C then
C()end end
local O=n.Default
if typeof(O)=="number"and#p.Values>0 and p.Values[O]~=nil then
O=p.Values[O]end
p.Value=if p.Multi then N(O)else O
p.DisabledValues,p.Default=N(n.DisabledValues or{}),O
local P={}
if p.SpecialType then
for Q,R in ipairs{aX.PlayerAdded,aX.PlayerRemoving}do
P[Q]=e:GiveSignal(R:Connect(I))end end
function p._gone()
if L then
o:ClosePopup()end
for Q,R in ipairs(P)do
R:Disconnect()
aC(e.Signals,R)end end
local Q=self
self:Mount(function()
w=a("Frame",{Name="Dropdown",BackgroundTransparency=1,Size=d(1,0,0,r and 54 or 32),LayoutOrder=q,Visible=p.Visible})
if r then
x=f(aq(w,{Text=p.Text,FontFace=as,TextSize=13,Size=d(1,0,0,18)}),{TextColor3="TextSecondary"})end
y=a("TextButton",{Name="Field",Text="",AutoButtonColor=false,AnchorPoint=ab(0,1),Position=d(0,0,1,0),Size=d(1,0,0,32),ZIndex=2},w)
z=a6(y,9)
A=aq(y,{FontFace=as,TextSize=13,Position=b(12,0),Size=d(1,-40,1,0),ZIndex=3})
local R
B,R=b5(y,3)
p._field,p._words,p._inset,p._taken=y,A,28,28
function p._fit()
A.Size=d(1,-A.Position.X.Offset-p._taken,1,0)end
y.MouseButton1Click:Connect(function()
if L then
o:ClosePopup()else
M()end end)
y.MouseEnter:Connect(function()
if not L and not p.Disabled then
ac(z,h.Hover,{Transparency=.6})end
p:_tip(y)end)
y.MouseLeave:Connect(function()
if not L and not p.Disabled then
ac(z,h.Leave,{Transparency=.78})end
o:HideTooltip(y)end)
local function S()
local T,U=0,"Nothing yet"
for V,W in ipairs(s())do
if#W.Plain>T then
T,U=#W.Plain,W.Plain end end
if p.Multi then
U="10 picked"end
return aB(U,13,Enum.Font.GothamMedium)*1.06+6-A.Size.X.Offset end
if r then
local T=cq(Q,w,x,y,32,S)
C=function()
E=T()or E
I()end end
if p.Multi then
Q.Host:Track(y,function(T)
if y:FindFirstChildOfClass"UIScale"then
return function()end end
E=T
return I end)
ap.Bind(A,function()
if E>0 then
I()end end)end
I()
f(A,{TextColor3=function()
return A.Text==(n.Placeholder or"Select...")and g.TextMuted or g.TextPrimary end})
local T=cJ(y,z,p,A)
function D()
T()
if R:IsA"ImageLabel"then
R.ImageTransparency=p.Disabled and.5 or 0 end end
if p.Disabled then
D()end
w.Parent,p.Holder=Q.Frame,w
function p._paint()
D()
I()
if J then
J()end end end,p)
return p end end
do
function aw:AddInput(i,j)
j=j or{}
local k=self:Control({Type="Input",Value=tostring(j.Default or""),Numeric=j.Numeric==true,Finished=j.Finished==true or j.VerifyValue~=nil,MaxLength=j.MaxLength,Text=j.Text,Placeholder=j.Placeholder or"",ClearTextOnFocus=j.ClearTextOnFocus==true,ClearTextOnBlur=j.ClearTextOnBlur==true,AllowEmpty=j.AllowEmpty~=false,EmptyReset=j.EmptyReset or"---",VerifyValue=j.VerifyValue},i,j,e.Options)
local l,m=self:NextOrder(),j.Text~=nil
local function n(o)
local p=k.EmptyReset
if not k.AllowEmpty and not o:find"%S"or k.VerifyValue and o~=p and k.VerifyValue(o)~=true then
return p end
return o end
if k.VerifyValue then
k.Value=n(k.Value)end
local o=k.Value
local p,q,r,s,t,u
local v=false
local w
local function x()
if r then
r.Text=string.format("%d/%d",utf8.len(t.Text)or#t.Text,k.MaxLength)end end
local function y(z)
k.Value=z
bn(k)end
self:Mount(function()
p=a("Frame",{Name="Input",BackgroundTransparency=1,Size=d(1,0,0,m and 56 or 34),LayoutOrder=l,Visible=k.Visible})
if m then
q=f(aq(p,{Text=k.Text,FontFace=as,TextSize=13,Size=d(1,-50,0,18)}),{TextColor3="TextSecondary"})end
if k.MaxLength then
r=f(aq(p,{TextSize=11,FontFace=as,TextXAlignment=an.Right,AnchorPoint=ab(1,0),Position=d(1,0,0,0),Size=b(50,18)}),{TextColor3="TextMuted"})end
s=a("Frame",{Name="Field",AnchorPoint=ab(0,1),Position=d(0,0,1,0),Size=d(1,0,0,34),ClipsDescendants=true,ZIndex=2},p)
local z=a6(s,9)
t=f(a("TextBox",{BackgroundTransparency=1,Position=b(12,0),Size=d(1,-24,1,0),Text=o,PlaceholderText=k.Placeholder,TextSize=13,FontFace=as,TextXAlignment=an.Left,TextTruncate=Enum.TextTruncate.AtEnd,ClearTextOnFocus=k.ClearTextOnFocus,ZIndex=3},s),{TextColor3="TextPrimary",PlaceholderColor3="TextMuted",FontFace=aW.Medium.FontFace})
aV(t)
local A=cJ(s,z,k,t)
function w()
t.TextEditable=not k.Disabled
A()end
k._paint,k._field,k._words,k._inset=w,s,t,5
local B
local function C()
B=B or bF(au.Quick,.35,0,function(D)
s.Position=d(s.AnchorPoint.X,ag(D+.5),1,0)end,.4)
B.velocity=-200
ak.Wake(B)end
t:GetPropertyChangedSignal"Text":Connect(function()
if v then
return end
local D=t.Text
local E=D
if k.Numeric then
E=E:gsub("[^%d%.%-]","")end
local F=k.MaxLength and utf8.offset(E,k.MaxLength+1)
if F then
E=E:sub(1,F-1)end
if E~=D then
v=true
t.Text=E
v=false
if k.Numeric then
C()end end
x()
if not k.Finished and E~=k.Value then
if n(E)==E then
y(E)else
k:SetValue(E)end end end)
t.Focused:Connect(function()
ac(z,h.Hover,{Transparency=.1,Color=g.Accent})end)
t.FocusLost:Connect(function(D)
ac(z,h.Leave,{Transparency=.78,Color=bI()})
if not k.Finished or t.Text==k.Value then
return end
if D then
k:SetValue(t.Text)elseif k.ClearTextOnBlur then
t.Text=k.Value end end)
bT(s,function()
return k:_says()end,self.W)
x()
if k.Disabled then
w()end
if m and not k.MaxLength then
u=cq(self,p,q,s,32,function()
return ad(110,aB(k.Placeholder,13,Enum.Font.GothamMedium)+28)end)end
p.Parent,k.Holder=self.Frame,p end,k)
function k:SetValue(z)
z=n(tostring(z or""))
o=z
if t then
v=true
t.Text=z
v=false
x()end
y(z)end
function k:SetText(z)
k.Text=z
if q then
q.Text=z end
if u then
u()end end
return k end end
local cR
do
local i={}
local j=false
local k={[Enum.UserInputType.MouseButton1]="MB1",[Enum.UserInputType.MouseButton2]="MB2",[Enum.UserInputType.MouseButton3]="MB3"}
local function l(m)
if m.UserInputType==Enum.UserInputType.Keyboard then
return m.KeyCode.Name end
return k[m.UserInputType]end
local m={LAlt="LeftAlt",RAlt="RightAlt",LCtrl="LeftControl",RCtrl="RightControl",LShift="LeftShift",RShift="RightShift",Tab="Tab",CapsLock="CapsLock"}
local function n(o)
for p,q in pairs(m)do
if q==o then
return p end end
return nil end
local function o(p,q)
return table.concat(p," + ")..(#p>0 and" + "or"")..q end
local p={Width=238,MaxWidth=330,Head=40,Row=34,Foot=10,Radius=16,Join=14,Pad=14}
local q={}
local r,s=false,false
local t
local function u(v,w)
local x=q[w]
if x and x.Row.Parent==v then
return x end
local y=a("Frame",{BackgroundTransparency=1,Size=d(1,0,0,p.Row),ZIndex=3},v)
local z=a("Frame",{Name="Cap",AnchorPoint=ab(0,.5),Position=d(0,0,.5,0),BorderSizePixel=0,ZIndex=3},y)
al(z,6)
local A=a("UIStroke",{},z)
local B=aq(z,{TextSize=12,TextXAlignment=an.Center,TextTruncate=Enum.TextTruncate.None,Size=ae(1,1),ZIndex=4})
local C=aq(y,{FontFace=as,TextSize=13,ZIndex=3})
local D=aq(y,{FontFace=as,TextSize=12,TextXAlignment=an.Right,TextTruncate=Enum.TextTruncate.None,AnchorPoint=ab(1,0),Position=ae(1,0),Size=d(0,50,1,0),ZIndex=3})
local E={Row=y,Cap=z,Rim=A,Key=B,Label=C,Mode=D,Paint=aG()}
local F={}
function E.Glide(G,H,I)
local J=F[G]or{}
if J[H]==I then
return end
if J[H]==nil then
G[H]=I else
ac(G,h.Hover,{[H]=I})end
J[H],F[G]=I,J end
q[w]=E
return E end
local function v()
s=false
local w=rawget(e,"KeybindFrame")
if not w then
r=true end
if e.Unloaded or not w or not w:FindFirstChild"Rows"then
return end
if not w.Visible then
r=true
return end
r=false
local x=w.Rows
local y,z,A,B,C={},0,0,27,0
for D,E in ipairs(i)do
if not E.NoUI and E.MenuVisible and E.Value~="None"then
y[E]=o(E.Modifiers,ce(E.Value))
B=ad(B,aB(y[E],12,Enum.Font.GothamBold)+14)
C=ad(C,aB(E.Text,13,Enum.Font.GothamMedium)*1.06)end end
for D,E in ipairs(i)do
if y[E]then
z+=1
local F=E:GetState()
if F then
A+=1 end
local G=u(x,E)
local H,I=G.Paint,G.Glide
H(G.Row,"Position",b(0,(z-1)*p.Row))
H(G.Cap,"Size",b(B,24))
I(G.Cap,"BackgroundColor3",F and g.Accent or g.LensTint)
I(G.Cap,"BackgroundTransparency",F and 0 or.88)
H(G.Rim,"Color",g.Rim)
I(G.Rim,"Transparency",F and.4 or.7)
H(G.Key,"Text",y[E])
I(G.Key,"TextColor3",F and aF()or g.TextSecondary)
H(G.Label,"Position",b(B+10,0))
H(G.Label,"Size",d(1,-B-62,1,0))
H(G.Label,"Text",E.Text)
I(G.Label,"TextColor3",F and g.TextPrimary or g.TextSecondary)
H(G.Mode,"Text",if F then"On"elseif E.Mode=="Toggle"then"Off"else E.Mode)
I(G.Mode,"TextColor3",F and bg()or g.TextMuted)end end
for D,E in pairs(q)do
if not y[D]then
E.Row:Destroy()
q[D]=nil end end
t.Paint(t.Count,"Text",A>0 and A.." on"or"")
local D=e.KeybindMenu and e.KeybindMenu.Collapsed
t.Paint(x,"Visible",not D)
t.Resize(af(math.ceil(p.Pad*2+B+C+64),p.Width,p.MaxWidth),D and p.Head or p.Head+z*p.Row+(z>0 and p.Foot or 0))end
function e:UpdateKeybindFrame()
if s then
return end
s=true
task.defer(v)end
function cR(w)
local x=aG()
local y=a("Frame",{Name="Keybinds",BackgroundTransparency=1,Position=d(0,0,.4,0),Size=b(p.Width,p.Head),Visible=false,ZIndex=150},w)
local z=a("TextButton",{Name="Body",Text="",AutoButtonColor=false,BackgroundColor3=ao(1,1,1),BorderSizePixel=0},y)
al(z,p.Radius)
f(a("UIGradient",{Rotation=90},z),{Color=b3})
f(a("UIStroke",{ApplyStrokeMode=Enum.ApplyStrokeMode.Border},z),{Color="Rim",Transparency=bh})
bG(z,p.Radius,.8,2)
local A=bu(z,21,"ShadowTransparency",0)
A.Parent=y
local B={bJ(y,2),bJ(y,2)}
local C=aA(y,"keyboard",nil,17,3)
if C then
C.Position=b(25,22)
f(C,{ImageColor3="TextMuted"})end
f(aq(y,{Text="Keybinds",TextSize=14,Position=b(C and 42 or p.Pad,12),Size=d(1,-110,0,20),ZIndex=3}),{TextColor3="TextPrimary"})
local D=f(aq(y,{FontFace=as,TextSize=12,Text="",TextXAlignment=an.Right,AnchorPoint=ab(1,0),Position=d(1,-p.Pad,0,12),Size=b(60,20),ZIndex=3}),{TextColor3="TextMuted"})
local E=a("Frame",{Name="Rows",BackgroundTransparency=1,Position=b(p.Pad,p.Head),Size=d(1,-p.Pad*2,1,-p.Head),ZIndex=3},y)
local F,G=Vector2.zero,ab(p.Width,p.Head)
local H={x=0,y=0,vx=0,vy=0,toX=0,toY=0,Whole=true,join=p.Join,side=aQ}
local I
local function J()
F=w.AbsoluteSize
local K=H.side
H.toX,H.toY=af(H.toX,0,ad(0,F.X-G.X)),af(H.toY,0,ad(0,F.Y-G.Y))
local L=p.Join+4
if K==aQ or K==a_ then
H.toX=K==aQ and 0 or F.X-G.X
H.toY=af(H.toY,L,ad(L,F.Y-G.Y-L))elseif K then
H.toY=K==a5 and 0 or F.Y-G.Y
H.toX=af(H.toX,L,ad(L,F.X-G.X-L))end end
function H:Step(K)
local L=aj(self.toX-self.x)+aj(self.toY-self.y)>.3 or aj(self.vx)+aj(self.vy)>6
local M=self.held and au.Quick or au.Glide
if L then
self.x,self.vx=ak.Solve(self.x,self.vx,self.toX,M,1,K)
self.y,self.vy=ak.Solve(self.y,self.vy,self.toY,M,1,K)else
self.x,self.y,self.vx,self.vy=self.toX,self.toY,0,0 end
local N=self.side and p.Join or 0
if aj(N-self.join)>.3 then
self.join+=(N-self.join)*(1-math.exp(-22*K))
L=true else
self.join=N end
return L end
function H:Render()
local K,L,M=ag(self.x+.5),ag(self.y+.5),self.side
I=b(K,L)
x(y,"Position",I)
local N=p.Radius+1
local O=M==aQ and K+N or 0
local P=M==a5 and L+N or 0
local Q=M==a_ and F.X-K-G.X+N or 0
local R=M==bv and F.Y-L-G.Y+N or 0
x(z,"Position",b(-O,-P))
x(z,"Size",d(1,O+Q,1,P+R))
x(A,"Position",d(.5,(Q-O)/2,.5,(R-P)/2))
x(A,"Size",d(1,O+Q+42,1,P+R+42))
local S=ag(self.join+.5)
if M then
for T,U in ipairs(B)do
U.Place(x,M,T==2,S,M==aQ and-K or 0,M==a5 and-L or 0,M==a_ and F.X-K or G.X,M==bv and F.Y-L or G.Y,G.Y)end else
for T,U in ipairs(B)do
x(U.Clip,"Visible",false)end end end
local function K()
J()
H.x,H.y,H.vx,H.vy=H.toX,H.toY,0,0
H.join=H.side and p.Join or 0
H:Render()end
t={Paint=x,Count=D,Resize=function(L,M)
if L==G.X and M==G.Y then
return end
local N=G
G=ab(L,M)
x(y,"Size",b(L,M))
if H.side==a_ then
H.toX-=L-N.X elseif H.side==bv then
H.toY-=M-N.Y end
K()end}
local function L(M,N,O)
local P={N,F.X-M-G.X,F.Y-N-G.Y,M}
local Q=aQ
for R,S in ipairs(P)do
if S<P[Q]then
Q=R end end
return P[Q]<O and Q or nil end
y:GetPropertyChangedSignal"Visible":Connect(function()
if not y.Visible then
return end
K()
if r then
v()end end)
y:GetPropertyChangedSignal"Position":Connect(function()
if y.Position==I then
return end
local M=y.AbsolutePosition-w.AbsolutePosition
F=w.AbsoluteSize
H.toX,H.toY,H.side=M.X,M.Y,L(M.X,M.Y,6)
x=aG()
K()end)
w:GetPropertyChangedSignal"AbsoluteSize":Connect(function()
if not y.Visible then
return end
local M=F
if H.side==aQ or H.side==a_ then
H.toY*=w.AbsoluteSize.Y/ad(1,M.Y)end
K()end)
z.InputBegan:Connect(function(M)
if not aI(M)then
return end
local N,O,P=M.Position,H.x,H.y
local Q=false
H.toX,H.toY,H.vx,H.vy=O,P,0,0
aL(M,function(R)
local S=R-N
if not Q and ab(S.X,S.Y).Magnitude<aa.TapSlop then
return end
Q,H.held=true,true
local T,U,V=H.side,H.toX,H.toY
local W=L(O+S.X,P+S.Y,H.side and 44 or 22)
if W~=H.side then
if W==nil or H.side==nil then
ar"Tick"end
H.side,H.join=W,0 end
H.toX,H.toY=O+S.X,P+S.Y
J()
if W==T then
H.x,H.y=H.x+H.toX-U,H.y+H.toY-V end
ak.Wake(H)end,function(R)
H.held=false
if not Q then
return end
local S=H.side
H.vx,H.vy=S~=aQ and S~=a_ and R.X or 0,S~=a5 and S~=bv and R.Y or 0
local T=1/math.sqrt(au.Glide)
H.toX,H.toY=H.toX+H.vx*T,H.toY+H.vy*T
H.side=S or L(H.toX,H.toY,22)
if H.side~=S then
H.join=0 end
J()
ak.Wake(H)end)end)
J()
H.toY=F.Y*.4
K()
local M={Frame=y,Container=E,Collapsed=false,VisibilityControl=false}
function M:SetCollapsed(N)
M.Collapsed=N==true
e:UpdateKeybindFrame()end
function M:ToggleCollapsed()
M:SetCollapsed(not M.Collapsed)end
function M:SetVisibilityControl(N)
M.VisibilityControl=N==true end
for N,O in ipairs{"SetSettingsOpen","ToggleSettings","RefreshSettings","Destroy"}do
M[O]=function()end end
e.KeybindFrame,e.KeybindContainer,e.KeybindMenu=y,E,M end
bm.KeyPicker=function(w,x,y,z)
z=z or{}
local A,B=w.W,w.Host
local C,D=x.Type=="Toggle",x.Type:find"Button"~=nil
local E=D or z.Mode=="Press"
local F=z.Default
if typeof(F)=="EnumItem"then
F=F.Name end
local G=w:Control({Type="KeyPicker",Value=F or"None",Mode=E and"Press"or z.Mode or"Toggle",Modes=E and{"Press"}or z.Modes or{"Always","Toggle","Hold"},Text=z.Text or x.Text or tostring(y),NoUI=z.NoUI==true,MenuVisible=not z.NoUI,SyncToggleState=z.SyncToggleState==true and not E,Blacklisted=z.Blacklisted or{},BlacklistedModifiers=z.BlacklistedModifiers or{},Whitelisted=z.Whitelisted or{},WhitelistedModifiers=z.WhitelistedModifiers or{},ChangedCallback=z.ChangedCallback,Clicked=z.Clicked,Toggled=z.SyncToggleState==true and C and x.Value},y,z,e.Options,x)
local H,I
local J,K
local L,M=false,false
local N={}
local O=aG()
local function P()
return L and o(N,"...")or o(G.Modifiers,ce(G.Value))end
local function Q(R)
G.Modifiers={}
for S,T in ipairs(R or{})do
if m[T]then
ai(G.Modifiers,T)end end
G.DisplayValue=o(G.Modifiers,G.Value)end
Q(z.DefaultModifiers)
local function R(S)
if not H then
return end
S=S or P()
local T=not L and G.Value~="None"and G.Mode~="Toggle"and G.Mode~="Press"and" "..tostring(G.Mode):lower()or""
O(H,"Text",(S:gsub("[<>&]",{["<"]="&lt;",[">"]="&gt;",["&"]="&amp;"}))..(T~=""and'<font transparency="0.4">'..T.."</font>"or""))
O(H,"Size",b(ad(32,aB(S..T,11,Enum.Font.GothamBold)+16),24))
I.Color,I.Transparency=L and g.Accent or g.Rim,L and.05 or.55
if J then
K()end end
local function S()
if not H or not B:Seen()then
return end
ac(H,h.Press,{BackgroundTransparency=.5})
at(.1,function()
ac(H,h.Enter,{BackgroundTransparency=.84})end)end
local function T(U)
L,N=U,{}
if U then
A.Listening=true elseif A.Listening then
task.defer(function()
A.Listening=L end)end
R()end
local U={Toggle="Each press turns it on or off",Hold="On only while you hold the key",Always="Always on, no key needed",Press="Each press runs it"}
local function V(W)
A:ClosePopup()
local X={}
for Y,Z in ipairs{"Toggle","Hold","Always"}do
if table.find(G.Modes,Z)then
ai(X,Z)end end
for Y,Z in ipairs(G.Modes)do
if not table.find(X,Z)then
ai(X,Z)end end
local Y=#X>1
local Z,_=236,Y and 206 or 164
local aE=a("Frame",{Name="KeyCard",Size=b(Z,0),ClipsDescendants=true})
bi(aE,12,30)
local function aU(a8,a9,bo,by)
return f(aq(aE,{FontFace=as,TextSize=a9,TextXAlignment=by or an.Center,Position=b(14,a8),Size=d(1,-28,0,16),ZIndex=3}),{TextColor3=bo})end
local function a8(a9,bo,by,b8,cs)
local ct=f(a(bo,{Name=a9,BorderSizePixel=0,Position=b(12,by),Size=d(1,-24,0,b8),ZIndex=2},aE),{BackgroundColor3="Field",BackgroundTransparency=cg})
al(ct,cs)
return ct end
aU(13,13,"TextPrimary",an.Left).Text=G.Text
local a9=a8("Well","TextButton",40,56,10)
a9.Text,a9.AutoButtonColor="",false
local bo=a("UIStroke",{ApplyStrokeMode=Enum.ApplyStrokeMode.Border},a9)
local by=c.Grain(a9,3,198,45,328,c.ENDS,{ImageColor3="Accent"})
if by then
by.AnchorPoint,by.Position=ab(.5,.5),ae(.5,.5)end
local b8=f(aq(a9,{Name="Key",TextSize=16,TextXAlignment=an.Center,AnchorPoint=ab(.5,.5),Position=ae(.5,.5),BorderSizePixel=0,ZIndex=4}),{BackgroundColor3="Accent"})
al(b8,9)
a9.MouseButton1Click:Connect(function()
T(not L)end)
local cs=aU(102,11,"TextMuted")
local ct,cu=nil,{}
if Y then
local cv=a8("Modes","Frame",130,32,9)
ct=f(a("Frame",{Name="Lens",BorderSizePixel=0,BackgroundTransparency=.72,Size=d(1/#X,-6,1,-6),ZIndex=3},cv),{BackgroundColor3="Accent"})
al(ct,7)
for cS,cT in ipairs(X)do
local cU=f(a("TextButton",{Text=tostring(cT),AutoButtonColor=false,BackgroundTransparency=1,TextSize=12,TextTruncate=Enum.TextTruncate.AtEnd,Position=ae((cS-1)/#X,0),Size=ae(1/#X,1),ZIndex=4},cv),aW.Bold)
aV(cU)
cu[cT]=cU
cU.MouseButton1Click:Connect(function()
G.Mode,G.Toggled=cT,false
R()
e:UpdateKeybindFrame()end)end end
local cv=aU(Y and 172 or 130,11,"TextMuted")
J=aE
function K()
local cS=L and#N==0 and"Press a key"or P()
O(b8,"Text",cS)
b8.TextColor3=L and g.TextPrimary or aF()
b8.BackgroundTransparency=L and 1 or 0
O(b8,"Size",b(af(aB(cS,16,Enum.Font.GothamBold)+22,38,Z-40),36))
bo.Color,bo.Transparency=L and g.Accent or bI(),L and.1 or.78
if by then
by.ImageTransparency=L and c.Faint(.1)or.75 end
cs.Text=if not L then(e.IsMobile and"Tap"or"Click").." the key to change it"elseif e.IsMobile then"Needs a keyboard"else"Esc cancels, Backspace clears it"
local cT=table.find(X,G.Mode)
if ct then
local cU=d(((cT or 1)-1)/#X,3,0,3)
if ct.Visible and ct.Parent.AbsoluteSize.Y>0 and cT then
ac(ct,h.Move,{Position=cU})else
ct.Position=cU end
ct.Visible=cT~=nil end
for cU,cV in pairs(cu)do
cV.TextColor3=cU==G.Mode and g.TextPrimary or g.TextMuted end
cv.Text=U[G.Mode]or ct and""or tostring(G.Mode)end
T(W)
A:PlacePopup(aE,H,8,_,true)
local cS=h.Pour(A,aE,H,Z,_)
A:OpenPopup(cS.Shell,function()
J=nil
T(false)
cS.Close()end)end
local function W()
H=f(a("TextButton",{Name="Keycap",Text="",RichText=true,AutoButtonColor=false,BackgroundTransparency=.84,BorderSizePixel=0,TextSize=11,Visible=not(e.IsMobile and(C or D)),LayoutOrder=500,ZIndex=4},x:_strip()),{BackgroundColor3="LensTint",TextColor3="TextPrimary",FontFace=aW.Bold.FontFace})
aV(H)
al(H,7)
I=f(a("UIStroke",{ApplyStrokeMode=Enum.ApplyStrokeMode.Border,Transparency=.55},H),{Color="Rim"})
ap.Bind(H,function()
R()end)
H.MouseButton1Click:Connect(function()
V(true)end)
H.MouseButton2Click:Connect(function()
V(false)end)
G.Holder=H
R()end
function G:GetState()
if G.Mode=="Always"then
return true end
if G.SyncToggleState and C then
return x.Value end
return G.Toggled end
local X=0
local function Y(Z,_)
if typeof(Z)~="function"then
return end
X+=1
e:SafeCallback(function()
local aE,aU=pcall(Z,_)
X-=1
if X==0 and G.Mode=="Press"then
G.Toggled=false
e:UpdateKeybindFrame()end
if not aE then
error(aU,0)end end)end
local function Z(_)
if G.Mode=="Press"and(z.WaitForCallback and X>0 or D and x.Disabled)then
return end
G.Toggled=_
if G.SyncToggleState and C and x.Value~=_ then
x:SetValue(_)end
S()
Y(G.Callback,_)
Y(G.Clicked,_)
if D then
Y(x.Func,_)end
if X==0 and G.Mode=="Press"then
G.Toggled=false end
e:UpdateKeybindFrame()end
function G:SetValue(_)
local aE,aU,a8=_,nil,nil
if typeof(_)=="table"then
aE,aU,a8=_[1],_[2],_[3]end
if typeof(aE)=="EnumItem"then
aE=aE.Name end
G._ended()
G.Value=aE or"None"
Q(a8 or G.Modifiers)
if aU and table.find(G.Modes,aU)then
G.Mode=aU end
R()
G:RunChanged()
if e._changed then
e._changed()end
e:UpdateKeybindFrame()end
function G:RunChanged()
local _={}
for aE,aU in ipairs(G.Modifiers)do
_[aE]=Enum.KeyCode[m[aU]]end
e:SafeCallback(G.ChangedCallback,G.Value,_)
e:SafeCallback(G.Changed,G.Value,_)end
function G:OnClick(_)
G.Clicked=_ end
function G:DoClick()
if not L and not x.Disabled then
Z(G.Mode=="Press"or G:GetState())end
if e.ToggleKeybind==G then
e:Toggle()end end
function G:Display(_)
R(_)end
function G:Update()
if G.SyncToggleState and C and G.Mode~="Always"and x.Value~=G.Toggled then
x:SetValue(G.Toggled)end
R()
e:UpdateKeybindFrame()end
function G:SetText(_)
G.Text=_
e:UpdateKeybindFrame()end
function G:SetMenuVisibility(_)
G.MenuVisible=_
e:UpdateKeybindFrame()end
function G._held()
for _,aE in ipairs(G.Modifiers)do
if not aH:IsKeyDown(Enum.KeyCode[m[aE]])then
return false end end
return true end
local function _(aE,aU,a8)
return(#aU==0 or table.find(aU,aE)~=nil)and not table.find(a8,aE)end
local function aE(aU)
local a8=N
T(false)
G:SetValue{aU,G.Mode,a8}end
function G._began(aU,a8)
if L then
if aU=="MB1"then
local a9,bo,by=a8.Position,J.AbsolutePosition,J.AbsoluteSize
if a9.X<bo.X or a9.Y<bo.Y or a9.X>bo.X+by.X or a9.Y>bo.Y+by.Y then
A:ClosePopup()end elseif aU=="Escape"then
A:ClosePopup()elseif aU=="Backspace"then
N={}
aE"None"else
local a9=n(aU)
if a9 and not table.find(N,a9)and _(a9,G.WhitelistedModifiers,G.BlacklistedModifiers)then
ai(N,a9)
R()elseif not a9 and _(aU,G.Whitelisted,G.Blacklisted)then
aE(aU)end end
return end
if aH:GetFocusedTextBox()or not G._held()then
return end
if G.Mode=="Toggle"then
Z(not G:GetState())elseif G.Mode=="Hold"then
M=true
Z(true)elseif G.Mode=="Press"then
Z(true)end end
function G._ended(aU)
local a8=aU and n(aU)
if L and a8 and a8==N[#N]then
table.remove(N)
return aE(aU)end
if not M then
return end
M=false
Z(false)end
function G._listening()
return L end
if not j then
j=true
e:GiveSignal(aH.InputBegan:Connect(function(aU)
local a8=l(aU)
if not a8 then
return end
for a9,bo in ipairs(table.clone(i))do
if bo.Value==a8 or bo._listening()then
task.spawn(bo._began,a8,aU)end end end))
e:GiveSignal(aH.InputEnded:Connect(function(aU)
local a8=l(aU)
if not a8 then
return end
for a9,bo in ipairs(table.clone(i))do
if bo.Value==a8 or bo._listening()or table.find(bo.Modifiers,n(a8)or"")then
task.spawn(bo._ended,a8)end end end))end
function G._gone()
G._ended()
if J then
A:ClosePopup()end
aC(i,G)
e:UpdateKeybindFrame()end
w:Mount(W,G)
if G.SyncToggleState then
x._synced=true end
ai(i,G)
e:UpdateKeybindFrame()
return G end end
local cs
do
local i=232
local j=i-24
local k=143
local l=16
function cs()
local m={}
for n=0,6 do
ai(m,ColorSequenceKeypoint.new(n/6,Color3.fromHSV(n/6,1,1)))end
return ColorSequence.new(m)end
local function m(n)
local o=ci(n,14,4,6)
o.Size,o.Position=b(8,14),ae(0,.5)
return o end
local function n(o,p,q,r,s)
local t=a("UIScale",{Scale=1},p)
b2(o,function(u,v)
ac(t,h.Enter,{Scale=1.2})
return q()end,r,function()
ac(t,h.Leave,{Scale=1})end,s)end
bm.ColorPicker=function(o,p,q,r)
r=r or{}
local s=o.W
local t=o:Control({Type="ColorPicker",Value=r.Default or ao(1,1,1),Transparency=r.Transparency or 0,Title=r.Title or p.Text or tostring(q)},q,r,e.Options,p)
local u=r.Transparency~=nil
function t:SetHSVFromRGB(v)
self.Hue,self.Sat,self.Vib=v:ToHSV()end
t:SetHSVFromRGB(t.Value)
local v,w,x
o:Mount(function()
v=a("TextButton",{Name="ColorOrb",Text="",AutoButtonColor=false,BackgroundTransparency=1,Size=b(22,22),LayoutOrder=600,ZIndex=4},p:_strip())
w=a("Frame",{AnchorPoint=ab(.5,.5),Position=ae(.5,.5),Size=b(18,18),BackgroundColor3=t.Value,BorderSizePixel=0,ZIndex=4},v)
al(w,6)
f(a("UIStroke",{Thickness=1.5,Transparency=.35},w),{Color="Rim"})
a("UIGradient",{Rotation=90,Color=ColorSequence.new(ao(1,1,1),Color3.fromRGB(214,214,222))},w)
local y=a("UIScale",{Scale=1},w)
v.MouseEnter:Connect(function()
ac(y,h.Enter,{Scale=1.12})end)
v.MouseLeave:Connect(function()
ac(y,h.Leave,{Scale=1})end)
w.BackgroundTransparency=t.Transparency
v.MouseButton1Click:Connect(function()
x()end)
t.Holder=v end,t)
local y
local function z()
if not w then
return end
local A,B=t.Hue,t.Transparency
w.BackgroundColor3=t.Value
w.BackgroundTransparency=B
if not y then
return end
y.Field.BackgroundColor3=Color3.fromHSV(A,1,1)
y.Cursor.BackgroundColor3=t.Value
y.Cursor.Position=ae(t.Sat,1-t.Vib)
y.HueThumb.Position=d(A,7-14*A,.5,0)
y.Preview.BackgroundColor3=t.Value
if y.AlphaThumb then
y.AlphaThumb.Position=d(B,7-14*B,.5,0)
y.AlphaGradient.Color=ColorSequence.new(t.Value)end
if not y.Hex:IsFocused()then
y.Hex.Text="#"..t.Value:ToHex():upper()end end
function t:Display()
t.Value=Color3.fromHSV(t.Hue,t.Sat,t.Vib)
z()end
function t:Update()
t:Display()
bn(t)end
function x()
o.Host:Build()
local A=12+18+8+k+12+l+(u and l+8 or 0)+12+30+12
local B=a("Frame",{Name="ColorPanel",Size=b(i,0),ClipsDescendants=true},nil)
bi(B,12,30)
s:PlacePopup(B,v,8,A)
f(aq(B,{Text=t.Title,TextSize=12,Position=b(12,12),Size=d(1,-42,0,18),ZIndex=2}),{TextColor3="TextPrimary"})
c6(B,s)
local C=38
local D=a("Frame",{Position=b(12,C),Size=b(j,k),BorderSizePixel=0,ZIndex=2},B)
al(D,8)
local E=a("Frame",{Size=ae(1,1),BackgroundColor3=ao(1,1,1),BorderSizePixel=0,ZIndex=3},D)
al(E,8)
a("UIGradient",{Transparency=NumberSequence.new(0,1)},E)
local F=a("Frame",{Size=ae(1,1),BackgroundColor3=ao(0,0,0),BorderSizePixel=0,ZIndex=4},D)
al(F,8)
a("UIGradient",{Rotation=90,Transparency=NumberSequence.new(1,0)},F)
c.Cells(D,16,11,5,8)
local G=a("Frame",{AnchorPoint=ab(.5,.5),Size=b(20,20),BorderSizePixel=0,ZIndex=6},D)
al(G,7)
a("UIStroke",{Color=ao(1,1,1),Thickness=3},G)
C+=k+12
local H=a("Frame",{Position=b(12,C),Size=b(j,l),BackgroundColor3=ao(1,1,1),BorderSizePixel=0,ZIndex=2},B)
al(H,7)
a("UIGradient",{Color=cs()},H)
c.Cells(H,26,2,3,7)
local I=m(H)
C+=l+8
local J,K
if u then
local L=a("Frame",{Position=b(12,C),Size=b(j,l),ZIndex=2},B)
a6(L,7)
local M=a("Frame",{Size=ae(1,1),BackgroundColor3=ao(1,1,1),BorderSizePixel=0,ZIndex=3},L)
al(M,7)
K=a("UIGradient",{Color=ColorSequence.new(t.Value),Transparency=NumberSequence.new(0,1)},M)
c.Cells(M,26,2,4,7)
J=m(L)
n(L,J,function()
return t.Transparency end,function(N)
t.Transparency=N
t:Update()end,7)
C+=l+8 end
C+=4
local L=a("Frame",{Position=b(12,C+2),Size=b(26,26),BackgroundColor3=t.Value,BorderSizePixel=0,ZIndex=2},B)
al(L,8)
f(a("UIStroke",{Transparency=.4},L),{Color="Rim"})
local M=a("Frame",{Position=b(46,C),Size=b(j-34,30),ZIndex=2},B)
a6(M,8)
local N=f(a("TextBox",{BackgroundTransparency=1,Position=b(10,0),Size=d(1,-20,1,0),FontFace=bW,TextSize=13,TextXAlignment=an.Left,ClearTextOnFocus=false,ZIndex=3},M),{TextColor3="TextPrimary"})
N.FocusLost:Connect(function()
local O,P=pcall(Color3.fromHex,(N.Text:gsub("#","")))
if O and P then
t:SetValueRGB(P)else
z()end end)
y={Field=D,Cursor=G,HueThumb=I,Preview=L,AlphaThumb=J,AlphaGradient=K,Hex=N}
n(D,G,function()
return t.Sat,1-t.Vib end,function(O,P)
t.Sat,t.Vib=O,1-P
t:Update()end)
n(H,I,function()
return t.Hue end,function(O)
t.Hue=O
t:Update()end,7)
z()
local O=h.Pour(s,B,v,i,A,true)
s:OpenPopup(O.Shell,function()
y=nil
O.Close()end)end
t.Open=x
local function A(B)
if B then
t.Transparency=B
u=u or B>0 end
t:Update()end
function t:SetValueRGB(B,C)
t:SetHSVFromRGB(B)
A(C)end
function t:SetValue(B,C)
if typeof(B)=="Color3"then
return t:SetValueRGB(B,C)end
t.Hue,t.Sat,t.Vib=B[1],B[2],B[3]
A(C)end
function t._gone()
if y then
s:ClosePopup()end end
return t end end
local aU,by,a8,a9
do
local i=aS*a0+26
local j=4
local k=1.2
local l={success={"check","Accent"},warning={"triangle-alert","Warning"},error={"circle-x","Danger"},info={"info","Accent"}}
a8,a9={},{}
local function m()
if aU and aU.Parent then
return aU end
local n=e.ScreenGui
if not n then
if by and by.Parent then
n=by else
n=a("ScreenGui",{Name="FishyUINotifications",ResetOnSpawn=false,IgnoreGuiInset=true,DisplayOrder=1001},nil)
bE(n)
by=n end end
aU=a("Frame",{Name="Notifications",BackgroundTransparency=1,ZIndex=300},n)
a("UIListLayout",{Padding=am(0,8),SortOrder=Enum.SortOrder.LayoutOrder},aU)
return aU end
local function n()
local o=e.IsMobile and e.Window and e.Window._W
if not(o and o.Shape=="side"and o.Holder.Visible and not o.Customizing)then
return nil end
local p,q=o.Holder.AbsolutePosition.X+o.Holder.AbsoluteSize.X,o.Holder.AbsolutePosition.Y-e.ScreenGui.AbsolutePosition.Y
return p>i+120 and p<e.ScreenGui.AbsolutePosition.X+aZ().X+40 and q<aZ().Y/2 and o or nil end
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
q.Position=b(s.X+r.Holder.AbsoluteSize.X-aa.HeaderReserve*r.Scale.Scale-4,s.Y+5)
q.UIListLayout.VerticalAlignment=Enum.VerticalAlignment.Top
return.5,true end
local s=tostring(e.NotifySide):lower()
local t=if e.IsMobile then.5 elseif s:find"left"then 0 else 1
local u=not e.IsMobile and not s:find"top"
local v=e.Window and e.Window._W
local w=if u and v and v.PillBeside(t==0 and aQ or a_,330)then 60 else 16
q.AnchorPoint=ab(t,u and 1 or 0)
q.Size=d(0,i,1,u and-32 or-(bz:GetGuiInset().Y+20))
q.Position=d(t,w*(1-2*t),u and 1 or 0,u and-16 or bz:GetGuiInset().Y+4)
q.UIListLayout.VerticalAlignment=u and Enum.VerticalAlignment.Bottom or Enum.VerticalAlignment.Top
return t end
local function q()
local r=a8[1]
for s,t in ipairs(a8)do
if t._lifetime<=60 then
r=t
break end end
if r and r._hurry then
r._hurry()end end
local r=0
local function s(t,u)
local v=t
local w=m()
local x,y=p(w)
local z=x==.5 and b(0,-160)or b((x*2-1)*(i+40),0)
local A=l[tostring(t.Type):lower()]
local B=if A and A[2]~="Accent"then g[A[2]]else bg()
if t.IconColor then
B=e.Scheme[t.IconColor]or t.IconColor end
r+=1
local C=a("Frame",{Name="Toast",BackgroundTransparency=1,Size=d(1,0,0,0),LayoutOrder=r},w)
local D=a("TextButton",{Text="",AutoButtonColor=false,Size=d(1,0,0,0),AutomaticSize=Enum.AutomaticSize.Y,Position=z,BackgroundColor3=ao(1,1,1),BorderSizePixel=0,ZIndex=2},C)
al(D,14)
a("UIGradient",{Rotation=90,Color=b3()},D)
a("UIStroke",{ApplyStrokeMode=Enum.ApplyStrokeMode.Border,Color=g.Rim,Transparency=bh()},D)
bG(D,14,.8,3)
local E=aA(D,t.BigIcon or t.Icon,nil,19,5)or aA(D,A and A[1],not A and tostring((t.Title or"")~=""and t.Title or t.Description)or nil,19,5)or aA(D,"bell",nil,19,5)
if E then
local F=a("Frame",{Name="Plate",Position=b(y and 8 or 13,y and 6 or 13),Size=b(y and 28 or 36,y and 28 or 36),BackgroundColor3=B,BackgroundTransparency=.82,BorderSizePixel=0,ZIndex=4},D)
al(F,y and 8 or 10)
E.Position,E.ImageColor3,E.Parent=ae(.5,.5),B,F end
local F=a("Frame",{Name="Body",BackgroundTransparency=1,Size=d(1,0,0,0),AutomaticSize=Enum.AutomaticSize.Y,ZIndex=3},D)
local G=a("UIPadding",{PaddingLeft=am(0,if not E then 14 elseif y then 46 else 60),PaddingRight=am(0,14)},F)
a("UIListLayout",{Padding=am(0,1),SortOrder=Enum.SortOrder.LayoutOrder},F)
local H,I
local function J()
local K,L=t.Title and t.Title~="",t.Description and t.Description~=""
G.PaddingTop=am(0,if y then(K and 4 or 12)elseif K then 13 else 22)
G.PaddingBottom=am(0,if y then(K and 11 or 18)elseif K then 22 else 32)
if K then
H=H or aq(F,{TextSize=y and 13 or 14,TextColor3=t.TitleColor or g.TextPrimary,LayoutOrder=1,ZIndex=3})
H.Text,H.Size=tostring(t.Title),d(1,0,0,if L then(y and 16 or 18)elseif y then 32 else 36)end
if L then
I=I or aq(F,{FontFace=as,TextSize=y and 12 or 13,RichText=true,TextColor3=t.DescriptionColor or g.TextSecondary,TextWrapped=true,TextTruncate=Enum.TextTruncate.None,TextYAlignment=Enum.TextYAlignment.Top,Size=d(1,0,0,0),AutomaticSize=Enum.AutomaticSize.Y,LayoutOrder=2,ZIndex=3})
I.Text=tostring(t.Description)end
if H then
H.Visible=K end
if I then
I.Visible=L end end
J()
local K,L=cP(D,B,4)
K.AnchorPoint,K.Position=ab(0,1),d(0,13,1,y and-4 or-9)
local M=false
local N,O=os.clock(),false
local P,Q,R=aS,af(u/aS,0,86400),nil
local S,T=tonumber(t.Steps),nil
local U=S or u==math.huge
if u<math.huge then
ai(a8,v)elseif not S then
K.Visible=false end
v._lifetime=S and math.huge or u
local function V()
if not M then
ac(C,h.Move,{Size=d(1,0,0,D.AbsoluteSize.Y)})end end
v._changed=function()
if M then
return end
J()
task.defer(V)
if S then
local W=af((tonumber(t.Step)or 0)/ad(1,S),0,1)
L(ag(aS*W+.5))
if W==1 and u<math.huge and not v._done then
v._done=true
R=at(ah(u,4),function()
v:Destroy"timer"end)end end end
function v._close()
M=true
local W=table.find(a8,v)
if W then
table.remove(a8,W)end
if R then
pcall(task.cancel,R)end
ac(D,h.Leave,{Position=z})
at(h.Exit.Time,function()
ac(C,h.Move,{Size=d(1,0,0,0)})
local X=table.remove(a9,1)
if X then
X()end
if#a9>0 then
q()end
at(h.Move.Time,function()
C:Destroy()end)end)end
task.defer(function()
if M then
return end
V()
T=ac(D,h.Move,{Position=d()})
local function W()
if U then
return end
R=at(Q,function()
P-=1
L(ad(0,P))
if P<=0 then
R=nil
v:Destroy"timer"else
W()end end)end
if S then
v._changed()elseif not O then
W()end
D.MouseEnter:Connect(function()
O=true
if R and not S then
pcall(task.cancel,R)end end)
D.MouseLeave:Connect(function()
if O and not M then
W()end
O=false end)
v._hurry=function()
if M or O or U then
return end
if R then
pcall(task.cancel,R)end
Q=ah(Q,ad(.05,k-(os.clock()-N))/P)
W()end
if#a9>0 then
q()end end)
D.InputBegan:Connect(function(W)
if not aI(W)or M then
return end
local X,Y=W.Position,ab(math.sign(z.X.Offset),math.sign(z.Y.Offset))
local Z,_=0,false
aL(W,function(aE)
if M then
return end
local bo=aE-X
_=_ or ab(bo.X,bo.Y).Magnitude>aa.TapSlop
if not _ then
return end
Z=bo.X*Y.X+bo.Y*Y.Y
if Z<0 then
Z=Z/(1-Z/24)end
if T then
T:Cancel()end
D.Position=b(ag(Z*Y.X+.5),ag(Z*Y.Y+.5))end,function(aE,bo)
if M or bo and not _ then
return end
if not _ or not bo and(Z>90 or Z>8 and aE:Dot(Y)>500)then
return v:Destroy"user"end
T=ac(D,h.Move,{Position=d()})end)end)end
function e:Notify(t,u,v,w)
if typeof(t)~="table"then
t={Title="",Description=tostring(t),Time=u,SoundId=v,Volume=w}end
local x=table.clone(t)
t=x
local y,z=typeof(t.Time)=="Instance"and t.Time,nil
local A=if y or t.Persist then math.huge else tonumber(t.Time or u)or 4
self:Log(t.Title~=nil and t.Title~=""and t.Title or t.Description)
x.Destroyed=false
local function B(C,D)
if C then
t[C]=D end
if x._changed then
x._changed()end end
function x:ChangeTitle(C)
B("Title",C)end
function x:ChangeDescription(C)
B("Description",C)end
function x:ChangeStep(C)
B("Step",C)end
function x:Resize()
B()end
local function C()
s(t,A)end
function x:Destroy(D)
if x.Destroyed then
return end
x.Destroyed=true
if z then
z:Disconnect()
aC(e.Signals,z)end
if x._close then
x._close()else
aC(a9,C)end
e:SafeCallback(t.Callback,D or"script",x)end
if y then
z=self:GiveSignal(y.Destroying:Connect(function()
x:Destroy"timer"end))end
if t.SoundId and self.SoundEnabled then
a("Sound",{SoundId=b0(t.SoundId),Volume=tonumber(t.Volume)or 3,PlayOnRemove=true},co):Destroy()end
if#a8<o()and#a9==0 then
C()else
ai(a9,C)
q()end
return x end
function e:SetNotifySide(t)
self.NotifySide=t
if aU and aU.Parent then
p(aU)end end end
do
local function i(j,k,l,m,n)
l.Connections,l.Destroyed={},false
j:Control(l,k,l,e.Options)
local o,p=j:NextOrder(),nil
j:Mount(function()
local q=a("Frame",{Name=l.Type,BackgroundTransparency=1,Size=d(1,0,0,l.Height),LayoutOrder=o,Visible=l.Visible})
p=m(q)
q.Parent,l.Holder=j.Frame,q end,l)
function l:SetHeight(q)
l.Height=q
local r=rawget(l,"Holder")
if r then
r.Size=d(1,0,0,q)end end
local q=l.SetVisible
function l:SetVisible(r)
if p then
p()end
q(l,r)end
function l._gone()
if p then
p()end
if n then
l[n]:Destroy()end end
return l end
local function j(k,l)
local m=a("Frame",{Name="Field",Size=ae(1,1),ZIndex=2},k)
a6(m,9)
return a(l,{BackgroundTransparency=1,Position=b(6,6),Size=d(1,-12,1,-12),ZIndex=3},m),m end
function c.Setters(k,l,m)
for n,o in ipairs(l)do
k["Set"..o]=function(p,q)
k[o]=q
m(o)end end end
local k=ao(1,1,1)
function aw:AddImage(l,m)
local n=aP({Type="Image",Color=k,ScaleType=Enum.ScaleType.Fit,Transparency=0,BackgroundTransparency=0,Height=200},m)
local o,p,q
local function r()
if not o then
return end
o.Image,o.ScaleType,o.ImageTransparency=p or"",n.ScaleType,n.Transparency
o.ImageRectOffset,o.ImageRectSize=n.RectOffset,n.RectSize
f(o,{ImageColor3=function()
return q and n.Color==k and g.TextPrimary or n.Color end})end
local function s(t,u,v)
local w=bS(t)or{}
p,q=w.Url,w.IconName
n.RectOffset,n.RectSize=u or w.ImageRectOffset or Vector2.zero,v or w.ImageRectSize or Vector2.zero end
s(n.Image,n.RectOffset,n.RectSize)
function n:SetImage(t)
s(t)
n.Image=p or t
r()end
c.Setters(n,{"Color","RectOffset","RectSize","ScaleType","Transparency"},r)
return i(self,l,n,function(t)
local u
o,u=j(t,"ImageLabel")
local v=e.Registry[u].BackgroundTransparency
f(u,{BackgroundTransparency=function()
return 1-(1-v())*(1-n.BackgroundTransparency)end})
n.ImageLabel=o
r()end)end
local l={"Video","Looped","Volume","Playing"}
function aw:AddVideo(m,n)
local o=aP({Type="Video",Video="",Looped=false,Volume=1,Playing=false,Height=200},n)
local p
local function q(r)
if p then
p[r]=r=="Video"and b0(o.Video)or o[r]end end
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
function aw:AddUIPassthrough(m,n)
local o,p=aP({Type="UIPassthrough",Height=24},n),nil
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
function aw:AddViewport(n,o)
local p=aP({Type="Viewport",Interactive=false,AutoFocus=true,Clone=true,Height=200},o)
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
p.Camera.FieldOfView=af(w,1,120)end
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
if p.Interactive and aH:GetLastInputType()~=Enum.UserInputType.Touch then
v(true)end end)
q.MouseLeave:Connect(function()
v(false)end)
q.InputBegan:Connect(function(y)
if not p.Interactive or not aI(y)and y.UserInputType~=Enum.UserInputType.MouseButton2 then
return end
local z,A=y.Position,y.UserInputType==Enum.UserInputType.Touch
if A then
v(true)end
aL(y,function(B)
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
local b8,ct,aE=420,16,14
local bo=24
local cS,cu
do
local i,j=ao(1,1,1),ao()
local k,l,m=.88,.85,(bo-1)/bo
local function n(o,p)
if o>=m then
return ao(1-p,1-p,1-p)end
local q=af(o/m,0,.9999)
if p<.5 then
return Color3.fromHSV(q,1-k*(1-2*p),1)end
return Color3.fromHSV(q,1,1-l*(2*p-1))end
local function o(p)
local q,r,s=p:ToHSV()
if r<.06 then
return m+.5/bo,1-s end
local t=if s>.97 then(1-(1-r)/k)/2 else.5+(1-s)/l/2
return q*m,af(t,0,1)end
function cu(p,q,r,s,t,u,v,w,x)
local y=s/bo
local z=a("Frame",{Name="ColorField",Position=b(q,r),Size=b(s,ag(y*t+.5)),BackgroundColor3=i,BorderSizePixel=0,ZIndex=u},p)
a("UIGradient",{Color=cs()},z)
local function A(B,C,D,E,F,G,H)
local I=a("Frame",{Name=B,BackgroundColor3=C,Position=D,Size=E,BorderSizePixel=0,ZIndex=F},z)
a("UIGradient",{Rotation=90,Transparency=G,Color=H},I)
return I end
A("Tint",i,d(),ae(1,.5),u+1,NumberSequence.new(1-k,1),cd)
A("Shade",j,ae(0,.5),ae(1,.5),u+1,NumberSequence.new(1,1-l),cd)
A("Greys",i,ae(m,0),ae(1-m,1),u+2,NumberSequence.new(0),ColorSequence.new(i,j))
c.Cells(z,bo,t,u+3)
z.Active=true
b2(z,function(B,C)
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
A,B=ah(A,D.X+E.X),ah(B,D.Y+E.Y)end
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
return x(g.PaneTop,g.PaneBottom)elseif v=="Accent"or v=="Toggles"or v=="Sliders"then
local y=a3().Keypoints
return x(y[1].Value,y[#y].Value)end
return w(g[({Sidebar="Deep",Cards="Deep",Buttons="LensTint",Fields="Field",Tabs="LensTint",Titles="TextPrimary",Text="TextSecondary",Small="TextMuted",Icons="Glyph",Knobs="Knob",Borders="Rim",Edge="EdgeMid",Shadow="Shadow"})[v]])end
local v={[0]="Right",[45]="Down right",[90]="Down",[135]="Down left",[180]="Left",[225]="Up left",[270]="Up",[315]="Up right"}
local w={{Name="Paint",Icon="palette"},{Name="Glass",Icon="sparkles"},{Name="Shape",Icon="hexagon"},{Name="Fonts"},{Name="Looks",Icon="user"}}
local function x()
local y,z=g.PaneMid:Lerp(g.Deep,g.CardFill),g.Accent
for A=1,20 do
if c.Contrast(z,y)>=4 then
break end
z=z:Lerp(g.TextPrimary,.12)end
return z end
function c.Hairline(y)
return f(a("UIStroke",{Transparency=.72,ApplyStrokeMode=Enum.ApplyStrokeMode.Border},y),{Color="Glyph"})end
function c.RingColor(y)
return c.Luminance(y)>.8 and Color3.fromRGB(52,52,60)or i end
local function y(z,A,B,C,D)
local E=aA(z,A,nil,B,C)
if E then
E.ScaleType=Enum.ScaleType.Stretch end
return E and f(E,{ImageColor3=D})end
function cS(z)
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
local X,Y=c.Resolve(c.Current)
c.Painted=Y
for Z,_ in pairs(X)do
g[Z]=_ end
bf(true,false,W)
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
W=W or cE(D)
V(W())end)end
local function Y(Z)
if Z and Z==P and O then
return end
P=Z
ai(J,c.Copy(c.Current))
if#J>40 then
table.remove(J,1)end end
local function Z()
if N then
N:Disconnect()
N=nil end
if b4()then
ap.Apply()end
W=nil
V()
local _=J[#J]
if _ and c.Encode(_)==c.Encode(c.Current)then
table.remove(J)
P=nil
return end
c.Current.mine,c.Current.name=true,nil
e.Theme=c.DEFAULT_NAME
bs()
e:UpdateKeybindFrame()
O={}
local cv=O
at(.5,function()
if O~=cv then
return end
O=nil
c.Save()end)end
local function _(cv)
P=nil
e:_showLook(cv,.3)
if L then
L(true)end
c.Save()end
local cv=a("Frame",{Name="Customize",AnchorPoint=ab(.5,.5),BackgroundTransparency=1,ZIndex=1},A)
local cT=a("UIScale",{Scale=1},cv)
bu(cv,22,"ShadowTransparency",0)
local cU=a("Frame",{Name="Body",Size=ae(1,1),Active=true,ClipsDescendants=true,ZIndex=1},cv)
local cV=cf(cU,e.CornerRadius,50,true)
local cW=a("Frame",{Name="Sheen",Size=d(1,0,.55,0),BackgroundColor3=i,BorderSizePixel=0,ZIndex=2},cU)
local cX=al(cW,e.CornerRadius)
f(a("UIGradient",{Rotation=90},cW),{Transparency=cy})
local db=setmetatable({Scale=cT,Holder=cv,PinControl=false,Found=false},{__index=z})
function db:ShowTooltip()end
function db:HideTooltip()end
local function dc(dd,de,df,dg,dh,di,dj,dk)
dk=dk or{}
return f(aq(dd,{Text=de,TextSize=df,FontFace=dk.Bold and bb or as,TextXAlignment=dk.Align or an.Left,Position=b(dg,dh),Size=b(di,dk.Height or 18),ZIndex=dk.Z or 8},true),{TextColor3=dj})end
local function dd(de,df,dg,dh,di,dj,dk,dl,dm)
dm=dm or{}
local dn=dm.Medium and"Medium"or"Bold"
local dp=f(a("TextButton",{Name="Link",Text=df,TextSize=dg,AutoButtonColor=false,BackgroundTransparency=1,TextXAlignment=dm.Align or an.Left,TextTransparency=.08,Position=b(dh,di),Size=b(dj,dm.Height or 28),ZIndex=9},de),{TextColor3=dk,FontFace=function()
return ax[dn]end})
dp.MouseEnter:Connect(function()
ac(dp,h.Hover,{TextTransparency=0})end)
dp.MouseLeave:Connect(function()
ac(dp,h.Leave,{TextTransparency=.08})end)
dp.MouseButton1Click:Connect(function()
ar"Press"
dl()end)
return dp end
local function de(df,dg,dh,di,dj,dk,dl)
local dm=f(a("TextButton",{Name=dg,Text="",AutoButtonColor=false,BorderSizePixel=0,Position=b(dh,di),Size=b(dj,dk),ZIndex=8},df),{BackgroundColor3=function()
return c.Button.Color{}end,BackgroundTransparency=function()
return c.Button.Clear{}end})
ap.Corner(dm,10,"ButtonCorner",9)
f(a("UIGradient",{},dm),aY("Buttons",90))
local dn=f(ap.Border(dm,c.Button.Rim{}),{Color="Rim"})
dm.MouseEnter:Connect(function()
ac(dm,h.Hover,{BackgroundTransparency=c.Button.Clear{}-.08})
ac(dn,h.Hover,{Transparency=.5})
ar"Hover"end)
dm.MouseLeave:Connect(function()
ac(dm,h.Leave,{BackgroundTransparency=c.Button.Clear{}})
ac(dn,h.Leave,{Transparency=c.Button.Rim{}})end)
dm.MouseButton1Click:Connect(function()
ar"Press"
dl()end)
return dm end
local function df(dg,dh,di)
local dj=a("Frame",{Name="Card",Position=b(aE,dh),Size=d(1,-aE*2,0,di),ZIndex=3},dg)
bK(dj,aa.CardRadius)
return dj end
local function dg(dh,di,dj,dk)
dj,dk=dj or 14,dk or 12
local dl=f(a("Frame",{Name="Mark",AnchorPoint=ab(0,.5),Position=b(dj,dk+11),Size=b(4,13),BorderSizePixel=0,ZIndex=8},dh),{BackgroundColor3="Accent"})
al(dl,2)
return dc(dh,di,15,dj+12,dk,150,"TextPrimary",{Bold=true,Height=22})end
local dh=a("Frame",{Name="Head",BackgroundTransparency=1,Size=d(1,0,0,0),ZIndex=5},cU)
local di=a("Frame",{Name="Foot",BackgroundTransparency=1,AnchorPoint=ab(0,1),Position=ae(0,1),Size=d(1,0,0,56),ZIndex=5},cU)
local dj
local dk=a("TextButton",{Name="PaintCover",Text="",AutoButtonColor=false,BackgroundTransparency=1,Size=ae(1,1),Visible=false,ZIndex=4},z.Overlay)
local dl=a("Frame",{Name="PaintRing",BackgroundTransparency=1,Visible=false,ZIndex=6},z.Overlay)
local dm=al(dl,12)
local dn=f(a("UIStroke",{Thickness=2,Transparency=1},dl),{Color="TextPrimary"})
local dp,dq=false,0
local function dr()
dp=false
dq+=1
local ds=dq
ac(dn,h.Exit,{Transparency=1})
at(h.Exit.Time,function()
if ds==dq then
dl.Visible=false end end)end
local function ds(dt)
Q=dt
if not dt or M~=1 then
return dr()end
local du=dt==B
local dv,dw,dx=4,Vector2.zero,B.AbsoluteSize/C.Scale
if not du then
local dy,dz,dA,dB=t(dt,z.Main)
if dA<=dy or dB<=dz then
return dr()end
dv=ah(dA-dy,dB-dz)>60*C.Scale and 2 or 5
dw,dx=z:ToLocal(ab(dy,dz)),ab(dA-dy,dB-dz)/C.Scale end
local dy={Position=b(dw.X-dv,dw.Y-dv),Size=b(dx.X+dv*2,dx.Y+dv*2)}
local dz=dt:FindFirstChildOfClass"UICorner"
dm.CornerRadius=am(0,(du and e.CornerRadius or dz and dz.CornerRadius.Offset or 6)+dv)
if dp then
return ac(dl,h.Move,dy)end
dp=true
dq+=1
dl.Position,dl.Size,dl.Visible=dy.Position,dy.Size,true
ac(dn,h.Hover,{Transparency=0})end
local function dt(du)
if du=="Window"or du=="Edge"or du=="Shadow"or du=="Borders"then
return B end
local dv,dw
r(z.Main,function(dx,dy)
if dy~=du or ah(dx.AbsoluteSize.X,dx.AbsoluteSize.Y)<3*C.Scale then
return end
local dz,dA,dB,dC=t(dx,z.Main)
local dD=ad(0,dB-dz)*ad(0,dC-dA)
if dD>0 and(not dv or dD>dw)then
dv,dw=dx,dD end end)
return dv end
local du={}
local function dv(dw,dx,dy,dz)
local dA
b2(dw,function(dB,dC)
dA=K
dA.ScrollingEnabled=false
return dx(dB,dC)end,dy,function()
dA.ScrollingEnabled=true
dz()end)end
local function dw(dx,dy,dz,dA,dB,dC,dD,dE)
local dF=a("Frame",{Name="Segments",Position=b(dy,dz),Size=b(dA,dB),ZIndex=4},dx)
a6(dF,8)
local dG=(dA-6)/#dC
local dH=a("Frame",{Name="Choice",BackgroundTransparency=1,Position=b(3,3),Size=b(dG,dB-6),ZIndex=5},dF)
bj(dH,6,5,false,true)
local dI,dJ={},1
for dK,dL in ipairs(dC)do
local dM=a("TextButton",{Name="Segment",Text="",AutoButtonColor=false,BackgroundTransparency=1,Position=b(3+(dK-1)*dG,0),Size=d(0,dG,1,0),ZIndex=8},dF)
dI[dK]=dc(dM,dL,12,0,0,dG,function()
return dJ==dK and g.TextPrimary or g.TextMuted end,{Align=an.Center,Height=dB})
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
dN.TextColor3=dJ==dM and g.TextPrimary or g.TextMuted end
if not dK then
return end
local dM={Position=b(3+(dK-1)*dG,3)}
if dL then
dH.Position=dM.Position else
ac(dH,h.Move,dM)end end end
du[1]=function(dx,dy)
local dz=dj.width-aE*2
local dA=dz-28
local dB=dy<330
local dC=dB and 34 or 42
local dD=dC+(dB and 30 or 38)
local dE=dA/bo
local dF,dG,dH=dB and 38 or 46,dB and 8 or 12,dB and 28 or 36
local dI=dF+dG+dH+(dB and 30 or 36)
local dJ=af(ag((dy-dD-8-dI)/dE),4,14)
local dK=df(dx,0,ag(dI+dJ*dE+.5))
dK.Active=true
local dL=dg(dK,"")
local dM={}
local dN=1
local dO=c.PartNamed[F]
local dP=aG()
local function dQ()
local dR=c.Current.paint[dO.Key]
return dR and dR.stops or u(dO.Key),dR end
local function dR()
local dS,dT=dQ()
if not dT then
dT={stops=dS,angle=dO.Key=="Window"and 90 or(dO.Key=="Accent"or dO.Key=="Toggles"or dO.Key=="Sliders")and 0 or 90}
c.Current.paint[dO.Key]=dT end
return dT.stops,dT end
local function dS(dT)
local dU=#dQ()
if dT==(dU>1)then
return end
Y()
local dV,dW=dR()
if dT then
local dX=dW.stops[1].color
local dY,dZ,d_=dX:ToHSV()
dW.stops=dM[dO.Key]or{{color=dX,position=0},{color=dZ<.06 and dX:Lerp(d_>.5 and j or i,.4)or Color3.fromHSV((dY+.11)%1,dZ,d_),position=1}}
dW.stops[1].color=dX else
dM[dO.Key]=dW.stops
dW.stops={{color=dW.stops[dN].color,position=0}}end
dN=1
Z()end
local dT,dU=dw(dK,14+dA-142,9,142,28,{"Solid","Gradient"},nil,function(dT)
dS(dT==2)end)
local dV
local dW,dX={},{}
local dY
local function dZ(d_,d0,d1)
local d2=dR()
d2[dN].color=d_
dY={d0,d1}
X()end
dV=cu(dK,14,dF,dA,dJ,4,function(d_,d0,d1)
Y()
local d2=dV.AbsoluteSize
for d3,d4 in ipairs(dW)do
local d5,d6=(d4.Position.X.Scale-d0)*d2.X,(d4.Position.Y.Scale-d1)*d2.Y
if d3~=dN and d5*d5+d6*d6<(13*cT.Scale)^2 then
dN=d3
L()
return end end
ar"Press"
dZ(d_,d0,d1)end,dZ,function()
dY=nil
Z()end)
local d_=dF+ag(dJ*dE+.5)+dG
local d0=a("Frame",{Name="Ramp",Position=b(14,d_+(dH-26)/2),Size=b(dA-dH-14,26),BackgroundColor3=i,BorderSizePixel=0,Active=true,ZIndex=4},dK)
al(d0,9)
local d1=a("UIGradient",{},d0)
c.Hairline(d0)
local d2=a("TextButton",{Name="Direction",Text="",AutoButtonColor=false,Position=b(14+dA-dH,d_),Size=b(dH,dH),BackgroundColor3=i,BorderSizePixel=0,ZIndex=4},dK)
al(d2,11)
local d3=a("UIGradient",{},d2)
c.Hairline(d2)
local d4=a("Frame",{Name="Arrow",BackgroundTransparency=1,AnchorPoint=ab(.5,.5),Position=ae(.5,.5),Size=b(18,18),ZIndex=5},d2)
local d5={}
for d6,d7 in ipairs{{9,9,16,0},{13.6,6.2,8,45},{13.6,11.8,8,-45}}do
d5[d6]=a("Frame",{AnchorPoint=ab(.5,.5),Position=d(d7[1]/18,0,d7[2]/18,0),Size=b(d7[3],2),Rotation=d7[4],BorderSizePixel=0,ZIndex=6},d4)end
d2.MouseButton1Click:Connect(function()
Y()
local d6,d7=dR()
d7.angle=(ag(d7.angle/45+.5)*45+45)%360
ar"Tick"
Z()end)
b2(d0,function(d6)
local d7=dQ()
if#d7<2 then
return false end
local d8,d9=1,math.huge
for ea,eb in ipairs(d7)do
if aj(eb.position-d6)<d9 then
d8,d9=ea,aj(eb.position-d6)end end
Y()
dN=d8
L()
return d9*d0.AbsoluteSize.X<14 and d7[d8].position or nil end,function(d6)
local d7=dR()
local d8=d7[dN]
if aj(d8.position-d6)<.002 then
return end
d8.position=af(d6,0,1)
table.sort(d7,function(d9,ea)
return d9.position<ea.position end)
dN=table.find(d7,d8)
X()end,Z)
local d6,d7,d8,d9,ea,eb
local ec=d_+dH+(dB and 1 or 4)
d6=f(a("TextBox",{Name="Hex",BackgroundTransparency=1,ClearTextOnFocus=false,Text="",TextSize=13,TextXAlignment=an.Left,Position=b(14,ec),Size=b(74,26),ZIndex=9},dK),{TextColor3="TextPrimary",FontFace=function()
return ax.Bold end})
d6.FocusLost:Connect(function()
if R or not d6.Parent or M~=1 then
return end
local ed=d6.Text:gsub("[#%s]","")
if#ed==3 then
ed=ed:gsub("%x","%0%0")end
if#ed==6 and not ed:find"%X"then
Y()
dR()[dN].color=Color3.fromHex(ed)
Z()end
L()end)
d7=dd(dK,"Add",13,98,ec,34,x,function()
local ed=#dQ()
if ed>=c.MAX_STOPS then
return end
Y()
local ee=dR()
if ed==1 then
table.remove(J)
return dS(true)end
local ef,eg=.5,-1
for eh=1,#ee-1 do
local ei=ee[eh+1].position-ee[eh].position
if ei>eg then
ef,eg=(ee[eh+1].position+ee[eh].position)/2,ei end end
local eh={color=c.Sample(ee,ef),position=ef}
ai(ee,eh)
table.sort(ee,function(ei,ej)
return ei.position<ej.position end)
dN=table.find(ee,eh)
Z()end,{Height=26})
d8=dd(dK,"Flip",13,140,ec,34,x,function()
Y()
local ed=dR()
for ee,ef in ipairs(ed)do
ef.position=1-ef.position end
table.sort(ed,function(ee,ef)
return ee.position<ef.position end)
dN=#ed-dN+1
Z()end,{Height=26})
d9=dd(dK,"Remove",13,180,ec,56,x,function()
Y()
table.remove(dR(),dN)
dN=1
Z()end,{Height=26})
ea=dd(dK,"Reset",13,dA-138,ec,44,"TextMuted",function()
Y()
c.Current.paint[dO.Key],dM[dO.Key]=nil,nil
dN=1
Z()end,{Height=26,Align=an.Right})
eb=dc(dK,"",12,dA-84,ec,98,"TextMuted",{Align=an.Right,Height=26})
local ed=df(dx,dK.Size.Y.Offset+8,dD)
local ee=a("ScrollingFrame",{Name="Parts",BackgroundTransparency=1,BorderSizePixel=0,Size=ae(1,1),CanvasSize=b(#c.Parts*62+12,0),ScrollBarThickness=0,ScrollingDirection=Enum.ScrollingDirection.X,ZIndex=4},ed)
local ef=f(a("UIStroke",{Thickness=2.5,ApplyStrokeMode=Enum.ApplyStrokeMode.Border}),{Color="Accent"})
local eg,eh={},{}
local ei,ej
local function ek(el,em)
dO,F,dN=c.PartNamed[el],el,1
ds(em or dt(el))
L()
local en=(dO.Index-1)*62
local eo,ep=ee.CanvasPosition.X,dz-80
if en<eo or en>eo+ep then
ac(ee,h.Move,{CanvasPosition=ab(ad(0,en-ep/2),0)})end end
for el,em in ipairs(c.Parts)do
local en=10+(el-1)*62
local eo=a("TextButton",{Name=em.Key,Text="",AutoButtonColor=false,BackgroundTransparency=1,Position=b(en,0),Size=d(0,62,1,0),ZIndex=5},ee)
local ep=f(a("Frame",{Name="Dab",AnchorPoint=ab(.5,0),Position=d(.5,0,0,dB and 7 or 10),Size=b(dC,dC),BorderSizePixel=0,ZIndex=6},eo),{BackgroundColor3=function()
if em.Fill then
return i end
local ep=c.Painted[em.Key]
return ep and ep.Color or u(em.Key)[1].color end})
if em.Fill then
f(a("UIGradient",{},ep),{Color=function()
local eq=c.Painted[em.Key]
return eq and eq.Sequence or c.Sequence(u(em.Key))end,Rotation=function()
local eq=c.Painted[em.Key]
return eq and eq.Angle or 0 end})end
al(ep,dC*.3)
local eq=dc(eo,em.Name,11,0,(dB and 9 or 13)+dC,62,function()
return dO==em and g.TextPrimary or g.TextMuted end,{Align=an.Center,Height=16})
eo.MouseButton1Click:Connect(function()
ar"Press"
ek(em.Key)end)
eg[em]={Dab=ep,Name=eq,Line=c.Hairline(ep)}end
L=function()
local el,em=dQ()
dN=af(dN,1,#el)
local en=#el>1
local eo=dO.Fill==true
dP(dL,"Text",dO.Name)
dP(dT,"Visible",eo)
if eo and ei~=en then
dU(en and 2 or 1,ei==nil)
ei=en end
local ep=c.Sequence(el)
d1.Color,d3.Color=ep,ep
local eq=em and em.angle or 90
if not em and(dO.Key=="Accent"or dO.Key=="Toggles"or dO.Key=="Sliders")then
eq=0 end
dP(d3,"Rotation",eq)
dP(d4,"Rotation",eq)
dP(d2,"Visible",en)
dP(d0,"Size",b(en and dA-dH-14 or dA,26))
local er=c.Luminance(c.Sample(el,.5))>.45 and j or i
for es,et in ipairs(d5)do
dP(et,"BackgroundColor3",er)end
for es=#dW,#el+1,-1 do
dW[es]:Destroy()
dX[es]:Destroy()
dW[es],dX[es],eh[es]=nil,nil,nil end
for es,et in ipairs(el)do
if not dW[es]then
dW[es]=a("Frame",{Name="Knob",AnchorPoint=ab(.5,.5),BorderSizePixel=0,ZIndex=9},dV)
al(dW[es],9)
a("UIStroke",{Thickness=3},dW[es])
dX[es]=a("Frame",{Name="Stop",AnchorPoint=ab(.5,.5),Size=b(18,18),BorderSizePixel=0,ZIndex=6},d0)
al(dX[es],6)
eh[es]=a("UIStroke",{},dX[es])end
local eu=es==dN
local ev,ew=o(et.color)
if eu and dY then
ev,ew=dY[1],dY[2]end
local ex,ey=dW[es],dX[es]
dP(ex,"BackgroundColor3",et.color)
dP(ey,"BackgroundColor3",et.color)
dP(eh[es],"Color",c.RingColor(et.color))
dP(ex:FindFirstChildOfClass"UIStroke","Color",c.RingColor(et.color))
dP(ex,"Position",ae(ev,ew))
dP(ex,"Size",eu and b(30,30)or b(22,22))
dP(ex,"ZIndex",eu and 10 or 9)
dP(ey,"Position",d(et.position,13*(1-2*et.position),.5,0))
dP(ey,"ZIndex",eu and 7 or 6)
dP(eh[es],"Thickness",eu and 3 or 1.5)
dP(ey,"Visible",en)end
if not d6:IsFocused()then
d6.Text="#"..el[dN].color:ToHex():upper()end
dP(d7,"Visible",eo and#el<c.MAX_STOPS)
dP(d8,"Visible",en)
dP(d9,"Visible",#el>2)
dP(ea,"Visible",em~=nil)
dP(eb,"Text",v[ag(eq+.5)]or"")
dP(eb,"Visible",en)
if ej~=dO then
ej=dO
ef.Parent=eg[dO].Dab
for es,et in pairs(eg)do
et.Line.Enabled=dO~=es
et.Name.TextColor3=dO==es and g.TextPrimary or g.TextMuted end end end
local function el(em)
if s(z.MinimizeButton,em)then
return e:Toggle(false)end
if s(z.CustomizeButton,em)then
return z.Customizing.Close()end
for en,eo in ipairs(D.Tabs)do
if eo~=D.ActiveTab and s(eo.Button,em)and s(z.Sidebar,em)then
eo:Show()
at(h.Move.Time,function()
if not R and M==1 then
ds(dt(dO.Key))end end)
return end end
local en,eo,ep
r(z.Main,function(eq,er)
if er=="Knobs"then
return end
local es,et,eu,ev=t(eq,z.Main)
if em.X<es or em.Y<et or em.X>eu or em.Y>ev then
return end
local ew=eq.AbsoluteSize
local ex=ew.X*ew.Y
if not en or ex<=ep then
en,eo,ep=eq,er,ex end end)
ar"Press"
ek(eo or"Window",en or B)end
local em=dk.InputBegan:Connect(function(em)
if aI(em)then
el(em.Position)end end)
ai(S,em)
dk.Visible=true
L()
task.defer(function()
if not R and M==1 then
ds(dt(dO.Key))end end)
return function()
em:Disconnect()
dk.Visible=false end end
local function dx(dy)
local dz=bx(db)
dz.Scope.hidden,dz.Attach,dz.Schedule=false,function()end,function()end
local dA=a1(db,dz)
dA.Frame=dy
return dA end
local function dy(dz,dA,dB)
local dC=a("Frame",{Name="Card",Position=b(aE,0),Size=d(1,-aE*2,0,0),AutomaticSize=Enum.AutomaticSize.Y,ZIndex=3},dz)
bK(dC,aa.CardRadius)
a("UIPadding",{PaddingTop=am(0,12),PaddingBottom=am(0,14),PaddingLeft=am(0,14),PaddingRight=am(0,14)},dC)
aT(dC,dB)
local dD=dx(dC)
local dE=a("Frame",{Name="Title",BackgroundTransparency=1,Size=d(1,0,0,22),LayoutOrder=dD:NextOrder()},dC)
dg(dE,dA,0,0)
return dD end
local function dz(dA,dB,dC,dD,dE)
local dF=af(ag((dC-26-22-#dD*44-(dE and 30 or 0))/(#dD+(dE and 1 or 0))),10,16)
local dG=dy(dA,dB,dF)
local dH,dI={},false
for dJ,dK in ipairs(dD)do
local dL,dM=dK[1],c.Settings[dK[1]]
local dN=c.Setting(dL)or e.CornerRadius
dH[dL]=dG:AddSlider(nil,{Text=dK[2],Min=dM[1],Max=dM[2],Default=dN,Suffix=dK[3],Callback=function(dO)
if dI or c.Current.set[dL]==dO then
return end
Y(dL)
c.Current.set[dL]=dO
if dK[4]then
if dL=="WindowCorner"then
D:SetCornerRadius(dO)end
ap.Apply()end
Z()end})end
local dJ=dE and dE(dG)
dG.Host:Build()
L=function(dK)
if not dK then
return end
dI=true
for dL,dM in pairs(dH)do
dM:SetValue(c.Setting(dL)or e.CornerRadius)end
dI=false
if dJ then
dJ()end end end
local function dA(dB,dC,dD)
local dE=false
local dF=dB:AddToggle(nil,{Text=dC,Default=not c.Current[dD],Callback=function(dF)
if dE then
return end
Y()
c.Current[dD]=not dF or nil
Z()end})
return function()
dE=true
dF:SetValue(not c.Current[dD])
dE=false end end
du[2]=function(dB,dC)
dz(dB,"Glass",dC,{{"Clear","See-through","%"},{"Cards","Card strength","%"},{"Edge","Edge light","%"},{"Shine","Shine","%"},{"Shadow","Shadow","%"},{"Popups","See-through popups","%"}})end
du[3]=function(dB,dC)
dz(dB,"Shape",dC,{{"WindowCorner","Window corners"," px",true},{"CardCorner","Card corners"," px",true},{"ButtonCorner","Button corners"," px",true},{"SwitchCorner","Switch corners"," px",true},{"SliderHeight","Slider height"," px",true},{"Border","Border width"," px",true}},function(dD)
return dA(dD,"Moving pixels","still")end)end
local dB={"Titles","Text","Small"}
du[4]=function(dC,dD)
local dE=dj.width-aE*2
local dF=dE-28
local dG=true
local dH,dI=4,6
local dJ=ag((dF-(dH-1)*dI)/dH)
local dK=42
local dL=math.ceil(#bN/dH)
local dM=df(dC,0,40+dL*(dK+dI)+6)
dg(dM,"Font")
local dN,dO={},{}
for dP,dQ in ipairs(bN)do
local dR=f(a("TextButton",{Name="Face",Text="",AutoButtonColor=false,BackgroundTransparency=.92,BorderSizePixel=0,Position=b(14+(dP-1)%dH*(dJ+dI),40+(dP-1)//dH*(dK+dI)),Size=b(dJ,dK),ZIndex=4},dM),{BackgroundColor3="LensTint"})
ap.Corner(dR,9,"ButtonCorner",9)
dN[dQ.Name]=f(a("UIStroke",{ApplyStrokeMode=Enum.ApplyStrokeMode.Border},dR),{Color=function()
return e.FontFamily==dQ.Name and g.Accent or g.Rim end})
dO[dP]=dc(dR,"Aa",18,0,3,dJ,"TextPrimary",{Align=an.Center,Height=22})
f(dO[dP],{FontFace=function()
return bO(dQ,ah(900,c.Setting"Weight"+200))end})
local dS=dc(dR,dQ.Name,dQ.Label or 10,0,25,dJ,"TextMuted",{Align=an.Center,Height=13})
f(dS,{FontFace=function()
return bO(dQ,500)end})
dR.MouseEnter:Connect(function()
ac(dR,h.Hover,{BackgroundTransparency=.84})end)
dR.MouseLeave:Connect(function()
ac(dR,h.Leave,{BackgroundTransparency=.92})end)
dR.MouseButton1Click:Connect(function()
ar"Press"
Y()
c.Current.font=dQ.Name
Z()
L(true)end)end
local dP=df(dC,dM.Size.Y.Offset+8,82)
dc(dP,"Boldness",13,14,12,74,"TextSecondary",{Height=28})
local dQ,dR,dS
local function dT()
return c.Fonts[e.FontFamily]end
local function dU()
local dV=dT()
if dS~=dV.Weights then
dS=dV.Weights
if dQ then
dQ:Destroy()end
local dW={}
for dX,dY in ipairs(dV.Weights)do
dW[dX]=#dV.Weights<=4 and cm[dY]or"Aa"end
dQ,dR=dw(dP,90,11,dF-76,30,dW,function(dX)
return bO(dV,dV.Weights[dX])end,function(dX)
Y()
c.Current.set.Weight=dV.Weights[dX]
Z()
L(true)end)end
local dW,dX=c.Setting"Weight",1
for dY,dZ in ipairs(dV.Weights)do
if aj(dZ-dW)<aj(dV.Weights[dX]-dW)then
dX=dY end end
dR(dX)end
local function dV()
local dW=dT()
if dW.Learned then
return end
task.spawn(function()
if da(dW)and dG and not R and dT()==dW then
dU()end end)end
dc(dP,"Size",13,14,44,74,"TextSecondary",{Height=28})
local dW,dX=false,c.Settings.TextSize
local dY=dx(a("Frame",{Name="Size",BackgroundTransparency=1,Position=b(28,45),Size=b(dF-14,28),ZIndex=4},dP))
local dZ=dY:AddSlider(nil,{Text="",Min=dX[1],Max=dX[2],Default=c.Setting"TextSize",Suffix="%",Compact=true,Callback=function(dZ)
if dW or c.Setting"TextSize"==dZ then
return end
Y"TextSize"
c.Current.set.TextSize=dZ
ap.Apply()
Z()end})
dY.Host:Build()
local d_=dF/bo
local d0=dM.Size.Y.Offset+82+16
local d1=af(ag((dD-d0-46-38)/d_),3,8)
local d2=df(dC,d0,ag(46+d1*d_+.5)+38)
dg(d2,"Text color")
local d3=1
local d4={"All","Titles","Text","Small"}
local d5,d6=dw(d2,14+dF-206,9,206,28,d4,nil,function(d5)
d3=d5
L(true)end)
local d7,d8,d9
local function ea(eb,ec,ed)
d9={ec,ed}
for ee,ef in ipairs(dB)do
if d3==1 or d3==ee+1 then
c.Current.paint[ef]={stops={{color=eb,position=0}},angle=90}end end
X()end
d7=cu(d2,14,46,dF,d1,4,function(eb,ec,ed)
dC.ScrollingEnabled=false
Y()
ar"Press"
ea(eb,ec,ed)end,ea,function()
dC.ScrollingEnabled=true
d9=nil
Z()end)
d8=a("Frame",{Name="Knob",AnchorPoint=ab(.5,.5),Size=b(24,24),BorderSizePixel=0,ZIndex=9},d7)
al(d8,8)
local eb=a("UIStroke",{Thickness=3},d8)
local ec=46+ag(d1*d_+.5)+4
local ed=dd(d2,"Reset",13,14+dF-44,ec,44,"TextMuted",function()
Y()
for ed,ee in ipairs(dB)do
if d3==1 or d3==ed+1 then
c.Current.paint[ee]=nil end end
Z()end,{Height=30,Align=an.Right})
local ee=dx(a("Frame",{Name="Readable",BackgroundTransparency=1,Position=b(14,ec),Size=b(206,30),ZIndex=9},d2))
local ef=dA(ee,"Keep text readable","raw")
ee.Host:Build()
L=function(eg)
if eg then
dU()
dV()
for eh,ei in pairs(dN)do
local ej=e.FontFamily==eh
ei.Thickness,ei.Transparency=ej and 2 or 1,ej and 0 or.75
ei.Color=ej and g.Accent or g.Rim end
d6(d3)
dW=true
dZ:SetValue(c.Setting"TextSize")
dW=false
ef()end
local eh=dB[d3==1 and 2 or d3-1]
local ei=c.Current.paint[eh]
local ej=ei and ei.stops[1].color or u(eh)[1].color
local ek,el=o(ej)
if d9 then
ek,el=d9[1],d9[2]end
d8.Position,d8.BackgroundColor3=ae(ek,el),ej
eb.Color=c.RingColor(ej)
local em=false
for en,eo in ipairs(dB)do
if(d3==1 or d3==en+1)and c.Current.paint[eo]then
em=true end end
ed.Visible=em end
L(true)
return function()
dG=false end end
du[5]=function(dC)
local dD=dj.width-aE*2
local dE=ag((dD-12)/2)
local dF=ag(dE*.52)
local dG={}
local function dH(dI,dJ,dK)
local dL,dM=c.Resolve(dI.look)
local dN=dJ==0
local dO=dM.Accent and dM.Accent.Sequence or ColorSequence.new(dL.AccentDeep,dL.Accent)
local dP=b(aE+dJ%2*(dE+12),dK+dJ//2*(dF+34))
local dQ=a("TextButton",{Name="Look",Text="",AutoButtonColor=false,BackgroundColor3=i,BorderSizePixel=0,Position=dP,Size=b(dE,dF),ZIndex=4},dC)
ap.Corner(dQ,12,"CardCorner",12)
local dR=a("UIGradient",{Rotation=dM.Window and dM.Window.Angle or 115,Color=dM.Window and dM.Window.Sequence or ColorSequence.new{ColorSequenceKeypoint.new(0,dL.PaneTop),ColorSequenceKeypoint.new(.5,dL.PaneMid),ColorSequenceKeypoint.new(1,dL.PaneBottom)}},dQ)
if dN then
f(dR,{Color=b9,Rotation=aY("Window",115).Rotation})
f(a("UIStroke",{Thickness=2,ApplyStrokeMode=Enum.ApplyStrokeMode.Border},dQ),{Color="Accent"})else
a("UIStroke",{Color=dL.Rim,Transparency=.6,ApplyStrokeMode=Enum.ApplyStrokeMode.Border},dQ)end
local function dS(dT,dU,dV,dW,dX,dY,dZ)
local d_=a("Frame",{Position=ae(dT,dU),Size=ae(dV,dW),BackgroundColor3=dL[dX]or i,BackgroundTransparency=dY,BorderSizePixel=0,ZIndex=5},dQ)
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
return c.Painted.Cards and c.Painted.Cards.Color or g.Deep end})elseif dM.Cards then
dT.BackgroundColor3=dM.Cards.Color end
for dU,dV in ipairs{{.34,.4},{.8,.1}}do
local dW=a("UIGradient",{Color=dO},dS(dV[1],.24,dV[2],.13,nil,0,4))
if dN then
f(dW,{Color=a3})end end
for dU=0,1 do
dS(.34,.5+dU*.16,.34-dU*.1,.06,"TextPrimary",.35,2)end
local dU=dc(dC,dI.name,13,dP.X.Offset+2,dP.Y.Offset+dF+6,dE-62,"TextPrimary",{Bold=true})
ai(dG,dQ)
ai(dG,dU)
if dN then
ai(dG,dc(dC,"In use",12,dP.X.Offset+dE-62,dP.Y.Offset+dF+6,60,x,{Align=an.Right}))else
dQ.MouseButton1Click:Connect(function()
Y()
ar"Open"
local dV=c.Copy(dI.look)
dV.name,dV.mine=dI.name,true
_(dV)end)
ai(dG,dd(dC,"Delete",12,dP.X.Offset+dE-62,dP.Y.Offset+dF+2,60,"TextMuted",function()
local dV,dW=c.Find(dI.name)
if dW then
table.remove(c.Saved,dW)end
c.Relist()
c.Save()
L(true)end,{Medium=true,Align=an.Right,Height=26}))end end
local dI=df(dC,0,136)
local dJ=dD-28
local function dK(dL,dM,dN,dO,dP)
local dQ=f(a("TextBox",{Name=dM,BackgroundTransparency=1,ClearTextOnFocus=false,Text="",PlaceholderText=dN,TextSize=13,TextXAlignment=an.Left,ClipsDescendants=true,Position=b(14,dL),Size=b(dJ-112,36),ZIndex=8},dI),{TextColor3="TextPrimary",PlaceholderColor3="TextMuted",FontFace=function()
return ax.Medium end})
local dR
dR=dd(dI,dO,13,14+dJ-108,dL,108,x,function()
dP(dQ,dR)end,{Align=an.Right,Height=36})
f(a("Frame",{Position=b(14,dL+37),Size=d(1,-28,0,1),BackgroundTransparency=.85,BorderSizePixel=0,Visible=dL<80,ZIndex=5},dI),{BackgroundColor3="Rim"})
return dQ,dR end
local dL,dM={},{}
local function dN(dO,dP)
dL[dO]=dL[dO]or dO.Text
local dQ={}
dM[dO],dO.Text=dQ,dP
at(1.6,function()
if dM[dO]==dQ and dO.Parent then
dO.Text=dL[dO]end end)end
dK(10,"NewName","Name this look","Save",function(dO,dP)
local dQ=c.Current.paint.Window
local dR=c.CleanName(dO.Text)
if dR==""then
dR=c.FreeName(dQ and c.Describe(dQ.stops)or"Look")elseif dR==c.DEFAULT_NAME or rawget(aK,dR)then
dR=c.FreeName(dR)end
local dS=c.Find(dR)
if dS then
dS.look=c.Copy(c.Current)elseif#c.Saved>=24 then
return dN(dP,"Full, delete one")else
ai(c.Saved,1,{name=dR,look=c.Copy(c.Current)})end
dO.Text=""
c.Relist()
c.Save()
L(true)
dN(dP,"Saved")end)
dK(50,"MyCode","Share this look with a code","Copy my code",function(dO,dP)
local dQ=c.Encode(c.Current)
local dR=typeof(setclipboard)=="function"and setclipboard or typeof(toclipboard)=="function"and toclipboard
if dR and pcall(dR,dQ)then
dN(dP,"Copied")else
dO.Text=dQ end end)
dK(90,"Paste","Paste a friend's code here","Use it",function(dO,dP)
local dQ=c.Decode(dO.Text)
if not dQ then
return dN(dP,"Not a code")end
Y()
dO.Text=""
dQ.mine=true
_(dQ)
dN(dP,"Done")end)
L=function(dO)
if not dO then
return end
for dP,dQ in ipairs(dG)do
dQ:Destroy()end
table.clear(dG)
dH({name="Now",look=c.Current},0,146)
for dP,dQ in ipairs(c.Saved)do
dH(dQ,dP,146)end
dC.CanvasSize=b(0,146+math.ceil((#c.Saved+1)/2)*(dF+34)+6)end
L(true)end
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
ac(dH,h.Hover,{[dI]=dL})end
function U(dH,dI,dJ)
if typeof(dH)=="string"then
for dK,dL in ipairs(w)do
if dL.Name==dH then
dH=dK end end end
if not w[dH]then
dH=1 end
if dI and c.PartNamed[dI]then
F=dI end
if dH==1 then
z:ClosePopup()end
if dE then
dE()end
dE,L=nil,nil
local dK=M and dH<M and-1 or 1
local dL=0
if K then
local dM=K
if dJ then
dM:Destroy()else
dM.Interactable,dM.ScrollingEnabled=false,false
dL=dM.Position.X.Scale
dF(dM,1,h.Press)
ac(dM,h.Move,{Position=d(-dK,0,0,dM.Position.Y.Offset)})
at(h.Move.Time,function()
dM:Destroy()end)end end
M,E=dH,dH
ds(nil)
local dM=dj.header+dj.tabs+8
local dN=dj.height-dM-58
K=a("ScrollingFrame",{Name="Page",BackgroundTransparency=1,BorderSizePixel=0,Position=b(0,dM),Size=d(1,0,0,dN),CanvasSize=d(),AutomaticCanvasSize=dH~=5 and Enum.AutomaticSize.Y or Enum.AutomaticSize.None,ScrollingDirection=Enum.ScrollingDirection.Y,ScrollingEnabled=dH~=1,ScrollBarThickness=dH~=1 and 3 or 0,ScrollBarImageTransparency=.5,ZIndex=5},cU)
f(K,{ScrollBarImageColor3="Glyph"})
dE=du[dH](K,dN)
if not dJ then
K.Position=d(dL+dK,0,0,dM)
local dO=K
dF(dO,1)
at(h.Move.Time*.7,function()
if dO.Parent then
dF(dO,0,h.Hover)end end)
ac(K,h.Move,{Position=b(0,dM)})end
for dO,dP in ipairs(dD)do
local dQ=dO==dH
if dP.Icon then
dG(dP.Icon,dP.Icon:IsA"TextLabel"and"TextColor3"or"ImageColor3",dQ and"Accent"or"Glyph")end
if dP.Label then
dG(dP.Label,"TextColor3",dQ and"TextPrimary"or"TextMuted")end end
dC:SetTarget(aE+(dH-1)*dC.length)
if dJ then
dC:Snap()end end
local function dH()
dh:ClearAllChildren()
di:ClearAllChildren()
table.clear(dD)
local dI=dj.kind=="side"
local function dJ(dK,dL)
local dM=de(dh,"Close",dK-15,dL-15,30,30,function()
z.Customizing.Close()end)
for dN,dO in ipairs{45,-45}do
local dP=f(a("Frame",{AnchorPoint=ab(.5,.5),Position=ae(.5,.5),Size=b(13,2),Rotation=dO,BorderSizePixel=0,ZIndex=9},dM),{BackgroundColor3="TextPrimary"})
al(dP,1)end end
if dj.header>0 then
dc(dh,"Customize",20,aE+4,12,240,"TextPrimary",{Bold=true,Height=24})
dc(dh,"Tap any part of your menu to paint it",12,aE+4,36,320,"TextMuted",{Height=16})
dJ(dj.width-aE-15,29)elseif dI then
dJ(dj.width-aE-15,27)end
local dK=dj.width-aE*2-(dI and 40 or 0)
local dL=dK/#w
local dM,dN=dj.header+(dj.header>0 and 0 or 8),dj.tabs-(dj.header>0 and 0 or 8)
local dO=a("Frame",{Name="Lens",BackgroundTransparency=1,Position=b(aE,dM),Size=b(dL,dN),ZIndex=5},dh)
local dP=bj(dO,aa.TabRadius,5,true,true)
dC=bw(dO,dP,{Axis="X",Width=dL,MaxStretch=26,StretchPerSpeed=.04,Squash=3,PressX=4,PressY=2})
for dQ,dR in ipairs(w)do
local dS=a("TextButton",{Name=dR.Name,Text="",AutoButtonColor=false,BackgroundTransparency=1,Position=b(aE+(dQ-1)*dL,dM),Size=b(dL,dN),ZIndex=8},dh)
local dT={Icon=dR.Icon and y(dS,dR.Icon,19,9,"Glyph")}
if not dR.Icon then
dT.Icon=dc(dS,"Aa",16,0,0,40,"Glyph",{Align=an.Center,Bold=true,Height=20,Z=9})
dT.Icon.AnchorPoint=ab(.5,.5)end
if dT.Icon then
dT.Icon.Position=d(.5,0,dI and.5 or 0,dI and 0 or 17)end
if not(dI and dT.Icon)then
dT.Label=dc(dS,dR.Name,12,0,0,dL,"TextMuted",{Align=an.Center,Bold=true,Z=9})
dT.Label.Position=dT.Icon and b(0,dN-21)or d(0,0,.5,-9)end
dD[dQ]=dT
dS.MouseButton1Down:Connect(function()
dC:SetPressed(true)end)
dS.MouseButton1Up:Connect(function()
dC:SetPressed(false)end)
dS.MouseLeave:Connect(function()
dC:SetPressed(false)end)
dS.MouseButton1Click:Connect(function()
if M==dQ then
return end
ar"Tab"
U(dQ)end)end
local function dQ(dR,dS,dT,dU)
dc(de(di,dR,aE+dS,6,dT,38,dU),dR,13,0,0,dT,"TextPrimary",{Bold=true,Align=an.Center,Height=38,Z=9})end
dQ("Undo",0,62,function()
local dR=table.remove(J)
if dR then
_(dR)end end)
dQ("Surprise me",70,110,function()
Y()
local dR=c.Copy(c.Current)
dR.name,dR.mine=nil,true
local dS,dT=math.random(),(math.random()<.5 and-1 or 1)*(.06+math.random()*.14)
local dU=math.random()<.2
local dV,dW=dU and.12+math.random()*.2 or.55+math.random()*.4,dU and.97 or.4+math.random()*.6
local dX=(dS+.42+math.random()*.2)%1
dR.paint={Window={angle=45*math.random(0,7),stops={{color=Color3.fromHSV(dS,dV,dW),position=0},{color=Color3.fromHSV((dS+dT)%1,dV,dW*.92),position=1}}},Accent={angle=0,stops={{color=Color3.fromHSV(dX,dU and.85 or.62,dU and.8 or 1),position=0},{color=Color3.fromHSV((dX+.07)%1,dU and.75 or.5,dU and.92 or 1),position=1}}}}
_(dR)end)
local dR=ah(124,dj.width-aE*2-188)
local dS=f(a("TextButton",{Name="Done",Text="Done",TextSize=14,AutoButtonColor=false,BorderSizePixel=0,BackgroundColor3=i,AnchorPoint=ab(1,0),Position=d(1,-aE,0,6),Size=b(dR,38),ZIndex=8},di),{FontFace=function()
return ax.Bold end})
dS.Text=""
ap.Corner(dS,10,"ButtonCorner",9)
c.Hairline(dS)
f(a("UIGradient",{},dS),{Color=a3})
dc(dS,"Done",13,0,0,dR,aF,{Bold=true,Align=an.Center,Height=38,Z=9})
dS.MouseButton1Click:Connect(function()
ar"Close"
z.Customizing.Close()end)end
function T(dI)
local dJ,dK=aZ(),cG()
local dL,dM=B.Size.X.Offset,B.Size.Y.Offset
local dN=af(dM,560,640)
local dO=ah(1,dJ.X*.96/(dL+ct+b8),dJ.Y*aa.ViewportFill/ad(dM,dN))*e.DPIScale
local dP=aH.TouchEnabled and not aH.KeyboardEnabled
local dQ,dR,dS
if dO>=(dP and.78 or.6)then
local dT=(dJ.X-(dL+ct+b8)*dO)/2
dQ={kind="wide",width=b8,height=dN,header=60,tabs=50,scale=dO,at=ab(dT+(dL+ct+b8/2)*dO,dJ.Y/2)}
dR,dS=ab(dT+dL*dO/2,dJ.Y/2),dO elseif dJ.X>dJ.Y then
local dT,dU=af(ag(dJ.X*.45),300,400),ah(dJ.Y-24,560)
local dV,dW=dJ.X-dT-36,dJ.Y-dK-12
dQ={kind="side",width=dT,height=dU,header=0,tabs=46,scale=1,at=ab(dJ.X-12-dT/2,dJ.Y/2)}
dS=ah(dV/dL,dW/dM)
dR=ab(12+dV/2,dK+dW/2)else
local dT,dU=ah(dJ.X-16,460),af(ag(dJ.Y*.56),380,520)
local dV=dJ.Y-dK-dU-24
dQ={kind="tall",width=dT,height=dU,header=0,tabs=58,scale=1,at=ab(dJ.X/2,dJ.Y-8-dU/2)}
dS=ah((dJ.X-20)/dL,dV/dM)
dR=ab(dJ.X/2,dK+4+dV/2)end
local dT=not dj or dj.kind~=dQ.kind or dj.width~=dQ.width or dj.height~=dQ.height
dj=dQ
cv.Size=b(dQ.width,dQ.height)
local dU={Position=b(dR.X,dR.Y)}
if dI then
B.Position,C.Scale=dU.Position,dS
cv.Position,cT.Scale=b(dQ.at.X,dQ.at.Y),dQ.scale else
ac(B,h.Move,dU)
ac(C,h.Move,{Scale=dS})
local dV=dQ.kind=="tall"and ab(0,60)or ab(60,0)
cv.Position,cT.Scale=b(dQ.at.X+dV.X,dQ.at.Y+dV.Y),dQ.scale*.94
ac(cv,h.Move,{Position=b(dQ.at.X,dQ.at.Y)})
ac(cT,h.Move,{Scale=dQ.scale})end
if dT then
dH()
U(M or E,nil,true)end end
z.Customizing={Place=function(dI)
T(dI)
if Q then
task.defer(function()
if not R then
ds(Q)end end)end end,Show=U,Refresh=function()
if L then
L(true)end end,Corner=function(dI)
cV.Corner.CornerRadius,cX.CornerRadius=am(0,dI),am(0,dI)
cV.Specular.Size=d(1,-dI*4,0,1)
cV.Edge.SliceScale=ad(dI,1)/aa.SliceBaseRadius end,Close=function(dI)
if R then
return end
R=true
z.Customizing,L=nil,nil
if N then
N:Disconnect()
N=nil
V()end
if dE then
dE()end
for dJ,dK in ipairs(S)do
dK:Disconnect()end
if O then
O=nil
c.Save()end
dk:Destroy()
dl:Destroy()
local dJ=z:FitScale()
local dK=z.Phone and z.RestAt or z.KeepInReach(I,dJ)
if dI then
z.CustomizeHome=nil
ac(B,h.Now,{Position=dK})
ac(C,h.Now,{Scale=dJ})
B.Position,C.Scale=dK,dJ
cv:Destroy()
return end
at(h.Move.Time,function()
if not z.Customizing then
z.CustomizeHome=nil end end)
z.GoingHome=ac(B,h.Move,{Position=dK})
ac(C,h.Move,{Scale=dJ})
ac(cT,h.Exit,{Scale=cT.Scale*.9})
ac(cv,h.Exit,{Position=cv.Position+(dj.kind=="tall"and b(0,dj.height+40)or b(dj.width+60,0))})
at(h.Exit.Time,function()
cv:Destroy()end)end}
M=w[G]and G or nil
if typeof(G)=="string"then
for dI,dJ in ipairs(w)do
if dJ.Name==G then
M=dI end end end
if H and c.PartNamed[H]then
F=H end
ar"Open"
T(false)
dl.Visible=false
at(h.Move.Time,function()
if not R and M==1 then
ds(dt(F))end end)end end end
local function db(i,j)
local k=aA(i,"palette",nil,17,j)
if k then
k.Position,k.ScaleType=ae(.5,.5),Enum.ScaleType.Stretch
return f(k,{ImageColor3="TextPrimary"})end
for l=-1,1 do
al(f(a("Frame",{AnchorPoint=ab(.5,.5),Position=d(.5,l*6,.5,l==0 and-3 or 2),Size=b(5,5),BorderSizePixel=0,ZIndex=j},i),{BackgroundColor3=l==0 and"TextPrimary"or"Accent"}),3)end
return nil end
function e:OpenCustomize(i,j)
local k=self.Window and self.Window._W
if k and k.OpenCustomize then
k.OpenCustomize(i,j)end end
function e:CloseCustomize()
local i=self.Window and self.Window._W
if i and i.Customizing then
i.Customizing.Close()end end
function aw:AddPalette(i,j)
j=j or{}
local k=self:NextOrder()
local l=self:Control({Type="Palette",Text=j.Text or"Accent Gradient"},i,j,e.Options)
l.Tooltip=j.Tooltip or"Change the accent"
self:Mount(function()
local m=a("Frame",{Name="Palette",BackgroundTransparency=1,Size=d(1,0,0,46),LayoutOrder=k,Visible=l.Visible})
f(aq(m,{Name="Label",Text=l.Text,FontFace=as,TextSize=13,Size=d(1,0,0,18)}),{TextColor3="TextSecondary"})
local n=a("TextButton",{Name="Ramp",Text="",AutoButtonColor=false,AnchorPoint=ab(0,1),Position=d(0,0,1,0),Size=d(1,0,0,20),BackgroundColor3=ao(1,1,1),BorderSizePixel=0,ZIndex=2},m)
ap.Bind(a("UICorner",{},n),b7)
f(a("UIGradient",{},n),{Color=a3})
local o=f(ap.Border(n,.6),{Color="Rim"})
n.MouseEnter:Connect(function()
ac(o,h.Hover,{Transparency=.25})
ar"Hover"end)
n.MouseLeave:Connect(function()
ac(o,h.Leave,{Transparency=.6})end)
n.MouseButton1Click:Connect(function()
l:Open()end)
bT(n,function()
return l:_says()end,self.W)
m.Parent,l.Holder=self.Frame,m end,l)
function l:Open()
e:OpenCustomize("Paint","Accent")end
return l end
local cT,cU,cV,cv
local dc={Title="",Footer="",Icon=nil,Position=b(6,6),Size=b(760,600),AutoShow=true,Center=true,AlwaysOnTop=false,CornerRadius=14,NotifySide="Right",ShowCustomCursor=true,ToggleKeybind=Enum.KeyCode.RightControl,Brand="Fishy Studios",Theme=nil,ThemeSelect=nil,Blur=false,Bubble=true,Satellites=false,BubbleText=nil}
local function cW(i,j)
c8()
cp()
local k=c.Load()
c.Relist()
if j and rawget(aK,j)and not(k and k.mine)then
k={base=j,paint={},set={},name=j}
i.Theme=j end
if k then
c.Current=k
local l,m=c.Resolve(k)
c.Painted=m
for n,o in pairs(l)do
g[n]=o end end
b4()
bs()
if i.ActiveLoading then
bf()end end
local function cX(i,j,k,l)
local m=a("ScreenGui",{Name="FishyUI",ResetOnSpawn=false,IgnoreGuiInset=true,ClipToDeviceSafeArea=false,ZIndexBehavior=Enum.ZIndexBehavior.Sibling,DisplayOrder=l and 1000 or 100})
local n=a("Frame",{Name=j,BackgroundTransparency=1,AnchorPoint=ab(.5,.5),Visible=false,ZIndex=1},m)
local o=a("UIScale",{Scale=1},n)
bu(n,22,"ShadowTransparency",0)
local p=a("Frame",{Name="Main",Size=ae(1,1),ClipsDescendants=true,ZIndex=1},n)
local q=cf(p,k,50,true)
local r=a("Frame",{Name="Sheen",Size=d(1,0,.55,0),BackgroundColor3=ao(1,1,1),BorderSizePixel=0,ZIndex=2},p)
local s=al(r,k)
f(a("UIGradient",{Rotation=90},r),{Transparency=cy})
i.ScreenGui,i.Holder,i.Scale,i.Main=m,n,o,p
local t=a("Frame",{Name="Overlay",BackgroundTransparency=1,Size=ae(1,1),ZIndex=150},n)
local u=a("TextButton",{Name="Scrim",Text="",AutoButtonColor=false,BackgroundTransparency=1,Position=b(-4000,-4000),Size=d(1,8000,1,8000),Visible=false,ZIndex=1},t)
i.Overlay=t
local v={}
function i:OpenPopup(w,x,y,z)
z=z or 1
i:ClosePopup(z)
w.ZIndex=9+z
w.Parent=t
if not w:FindFirstChild"PopupCatcher"then
a("TextButton",{Name="PopupCatcher",Text="",AutoButtonColor=false,BackgroundTransparency=1,Size=ae(1,1),ZIndex=0},w)end
u.Visible=true
ai(v,{Frame=w,OnClose=x,Stays=y})end
function i:ClosePopup(w)
while#v>=(w or 1)do
local x=table.remove(v)
u.Visible=#v>0
if x.OnClose then
x.OnClose()else
x.Frame:Destroy()end end end
local function w()
if v[1]and not v[#v].Stays then
i:ClosePopup(#v)end end
u.MouseButton1Click:Connect(w)
u.MouseButton2Click:Connect(w)
function i:ToLocal(x)
return(x-n.AbsolutePosition)/o.Scale end
local function x(y)
local z=i:ToLocal(m.AbsolutePosition)
local A=z+aZ()/o.Scale
if y then
return z.X,z.Y,A.X,A.Y end
return ad(0,z.X),ad(0,z.Y),ah(n.Size.X.Offset,A.X),ah(n.Size.Y.Offset,A.Y)end
function i:PlacePopup(y,z,A,B,C)
local D=i:ToLocal(z.AbsolutePosition)
local E=z.AbsoluteSize/o.Scale
local F=y.Size.X.Offset
local G,H,I,J=x()
if C and J-ad(H,aa.PageHeaderHeight)>=B+16 then
H=ad(H,aa.PageHeaderHeight)end
local K=F>=E.X-1 and D.X or(D.X+E.X-F)
K=ah(af(K,G+8,ad(G+8,I-F-8)),ad(I,F+16)-F-8)
local L=D.Y+E.Y+A
if L+B>J-8 and D.Y-A-B>H+8 then
y.AnchorPoint=ab(0,1)
y.Position=b(K,ad(H+B+8,ah(D.Y-A,J-8)))else
y.AnchorPoint=ab(0,0)
y.Position=b(K,ah(af(L,H+8,ad(H+8,J-B-8)),ad(J,B+16)-B-8))end end
local y,z,A,B
local function C()
y=a("Frame",{Name="Tooltip",Size=b(0,0),AutomaticSize=Enum.AutomaticSize.XY,Visible=false,ZIndex=50},t)
local D=bi(y,8,20)
D.Edge.Position,D.Edge.Size=b(-9,-6),d(1,18,1,12)
D.Specular.Position=d(.5,0,0,-5)
a("UIPadding",{PaddingTop=am(0,6),PaddingBottom=am(0,6),PaddingLeft=am(0,9),PaddingRight=am(0,9)},y)
z=f(aq(y,{FontFace=as,TextSize=12,TextWrapped=true,TextTruncate=Enum.TextTruncate.None,AutomaticSize=Enum.AutomaticSize.Y,ZIndex=51}),{TextColor3="TextSecondary"})
A=a("UIScale",{Scale=1},y)
B=cB{{y,"BackgroundTransparency","PopupClear"},{D.Border,"Transparency","BorderTransparency"},{D.Specular,"BackgroundTransparency"},{D.Edge,"ImageTransparency","EdgeTransparency"},{z,"TextTransparency"}}end
local D,E,F=nil,0,0
function i:ShowTooltip(G,H)
D=G
E+=1
local I=E
at(os.clock()-F<.3 and.05 or.35,function()
if I~=E or D~=G or not G.Parent or next(b1)then
return end
if v[1]and not G:IsDescendantOf(v[#v].Frame)then
return end
if not y then
C()end
z.Text=H
z.Size=b(ah(240,aB(H,12,Enum.Font.GothamMedium)*1.05+2),0)
local J=i:ToLocal(G.AbsolutePosition)
local K=G.AbsoluteSize/o.Scale
local L,M,N,O=x(not G:IsDescendantOf(n))
local P=J.Y+K.Y+6
local Q=P+44>O+60
y.AnchorPoint=ab(0,Q and 1 or 0)
y.Position=b(af(J.X,L+8,ad(L+8,N-260)),Q and J.Y-6 or P)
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
at(h.Exit.Time,function()
if H==E then
y.Visible=false end end)end
return m,n,o,p,q,s end
function e:CreateWindow(i)
i=aP(dc,i)
self.CornerRadius=i.CornerRadius
self.NotifySide=i.NotifySide
self.ShowCustomCursor=i.ShowCustomCursor
self.ToggleKeybind=i.ToggleKeybind
cW(self,i.Theme)
i.OwnCornerRadius=i.CornerRadius
i.CornerRadius=c.Current.set.WindowCorner or i.CornerRadius
self.CornerRadius=i.CornerRadius
local j={AlwaysOnTop=i.AlwaysOnTop,Tabs={},ActiveTab=nil,OnTabOrderChanged=nil,OnThemeChanged=nil}
local k={Info=i,Window=j,Found={}}
self.Window=j
local l=bt()
local m=e.IsMobile and ah(l.X,l.Y)<600
k.Phone,k.Flat=m,m
k.Shape=m and(l.X>l.Y and"side"or"up")or"desk"
if i.DisableSearch then
aa.HeaderButtons-=1
aa.HeaderReserve-=aa.HeaderButton end
if m then
aa.SidebarWidth,aa.HeaderButton,aa.PageHeaderHeight,aa.FooterHeight,aa.PagePadding=172,36,48,0,10
aa.HeaderReserve=8+aa.HeaderButtons*aa.HeaderButton+8 end
local n=bt()
local o=ab(i.Size.X.Scale*n.X+i.Size.X.Offset,i.Size.Y.Scale*n.Y+i.Size.Y.Offset)
o=ab(ad(o.X,aa.MinWindow.X),ad(o.Y,aa.MinWindow.Y))
local p,q,r,s,t,u=cX(k,"Window",i.CornerRadius,i.AlwaysOnTop)
self.ScreenGui=p
q.Position=i.Center and ae(.5,.5)or(i.Position+b(o.X/2,o.Y/2))
q.Size=b(o.X,o.Y)
local v=a("Frame",{Name="BrandHeader",BackgroundTransparency=1,Position=b(aa.SidebarInset+8,14),Size=d(0,aa.SidebarWidth-aa.SidebarInset*2-8,0,aa.BrandHeight-14),ZIndex=6},s)
local w,x=i.Brand~="",i.Title~=""and i.Title or"FishyUI"
local y=i.Icon and aA(v,i.Icon,nil,28,6)
local z=y and 37 or 0
if y then
y.Position=d(0,12,.5,0)
if y.ImageRectSize.X>0 then
f(y,{ImageColor3="Accent"})end end
local A=f(aq(v,{Name="Title",Text=x,TextSize=16,AnchorPoint=ab(0,.5),Position=d(0,z,.5,w and-8 or 0),Size=d(1,-z,0,20),ZIndex=6}),{TextColor3="TextPrimary"})
local B
if w then
B=f(aq(v,{Name="Brand",Text=i.Brand,FontFace=as,TextSize=11,AnchorPoint=ab(0,.5),Position=d(0,z,.5,10),Size=d(1,-z,0,14),ZIndex=6}),{TextColor3="TextMuted"})end
local C=aa.BrandHeight+12
local D=a("ScrollingFrame",{Name="Sidebar",BackgroundTransparency=1,BorderSizePixel=0,Position=b(aa.SidebarInset,C),Size=d(0,aa.SidebarWidth-aa.SidebarInset*2,1,-(C+aa.FooterHeight+6)),CanvasSize=d(),ScrollBarThickness=0,ScrollingDirection=Enum.ScrollingDirection.Y,ZIndex=5},s)
local E=f(a("Frame",{Name="SidePlate",Position=b(8,8),Size=d(0,aa.SidebarWidth-12,1,-16),BorderSizePixel=0,ZIndex=1},s),{BackgroundColor3=cI"Sidebar",BackgroundTransparency=function()
return c.Painted.Sidebar and.2 or 1-g.CardFill*.84 end})
ap.Corner(E,10,"CardCorner",12)
f(a("UIGradient",{},E),aY("Sidebar",90))
local F=a("Frame",{Name="Content",BackgroundTransparency=1,Position=b(aa.SidebarWidth,0),Size=d(1,-aa.SidebarWidth,1,-aa.FooterHeight),ClipsDescendants=true,ZIndex=5},s)
local G=a("Frame",{Name="DragLayer",BackgroundTransparency=1,Size=ae(1,1),ZIndex=100},q)
k.Sidebar,k.Content,k.DragLayer=D,F,G
local H=f(aq(s,{Name="Footer",Text=i.Footer,FontFace=as,TextSize=11,AnchorPoint=ab(0,1),Visible=not m,ZIndex=15}),{TextColor3="TextMuted"})
local function I()
if m then
return end
local J=aa.SidebarWidth-aa.SidebarInset*2-12
local K=aB(H.Text,11,Enum.Font.GothamMedium)<=J
H.TextXAlignment=K and an.Left or an.Center
H.Position=K and d(0,aa.SidebarInset+8,1,-14)or d(0,aa.SidebarWidth,1,0)
H.Size=K and b(J,18)or d(1,-aa.SidebarWidth-30,0,aa.FooterHeight)
F.Size=d(1,-aa.SidebarWidth,1,K and-8 or-aa.FooterHeight)end
I()
local J=a("TextButton",{Name="ResizeGrip",Text="",AutoButtonColor=false,BackgroundTransparency=1,AnchorPoint=ab(1,1),Position=d(1,-5,1,-5),Size=b(aa.ResizeGrip,aa.ResizeGrip),Visible=not m and i.Resizable~=false,ZIndex=25},s)
local K={}
for L,M in ipairs{{center=ab(9.5,9.5),size=ab(9,1.5),rotation=45},{center=ab(10.75,13),size=ab(5,1.5),rotation=0},{center=ab(13,10.75),size=ab(1.5,5),rotation=0}}do
ai(K,f(a("Frame",{AnchorPoint=ab(.5,.5),Position=b(M.center.X,M.center.Y),Size=b(M.size.X,M.size.Y),Rotation=M.rotation,BackgroundTransparency=.35,BorderSizePixel=0,ZIndex=26},J),{BackgroundColor3="Glyph"}))end
local L
local function M(N)
for O,P in ipairs(K)do
ac(P,h.Hover,{BackgroundColor3=N and g.Accent or g.Glyph,BackgroundTransparency=N and 0 or.35})end end
J.MouseEnter:Connect(function()
M(true)end)
J.MouseLeave:Connect(function()
if not L then
M(false)end end)
J.InputBegan:Connect(function(N)
if not aI(N)or k.Customizing then
return end
L=true
M(true)
local O,P,Q,R=N.Position,q.Position,q.Size.X.Offset,q.Size.Y.Offset
aL(N,function(S)
local T=r.Scale
local U=aZ()
local V=S-O
local W=af(Q+V.X/T,aa.MinWindow.X,ad(aa.MinWindow.X,U.X*aa.ViewportFill/T))
local X=af(R+V.Y/T,aa.MinWindow.Y,ad(aa.MinWindow.Y,U.Y*aa.ViewportFill/T))
q.Size=b(W,X)
q.Position=k.KeepInReach(d(P.X.Scale,P.X.Offset+(W-Q)*T/2,P.Y.Scale,P.Y.Offset+(X-R)*T/2),T)end,function()
L=false
M(false)end)end)
local function N(O)
local P,Q=aZ(),q.Size
return(aa.HeaderReserve+aa.Grip-Q.X.Offset)*O,P.X-(aa.SidebarInset+8+aa.Grip)*O,m and 6 or af(P.Y-Q.Y.Offset*O,0,cG()),P.Y-(v.Position.Y.Offset+30)*O end
local function O(P,Q)
local R=aZ()
return P.X.Scale*R.X+P.X.Offset-q.Size.X.Offset*Q/2,P.Y.Scale*R.Y+P.Y.Offset-q.Size.Y.Offset*Q/2 end
function k.KeepInReach(P,Q)
local R,S=O(P,Q)
local T,U,V,W=N(Q)
return P+b(ad(T,ah(R,U))-R,ad(V,ah(S,W))-S)end
local P={Whole=true,x=0,y=0,vx=0,vy=0}
local function Q(R,S,T)
P.x,P.y,P.vx,P.vy=q.Position.X.Offset,q.Position.Y.Offset,S.X,S.Y
P.to,P.stiffness,P.seen=R,T,q.Position
ak.Wake(P)end
function P:Step(R)
if q.Position~=self.seen then
return false end
local S=self.to
self.x,self.vx=ak.Solve(self.x,self.vx,S.X.Offset,self.stiffness,1,R)
self.y,self.vy=ak.Solve(self.y,self.vy,S.Y.Offset,self.stiffness,1,R)
local T=aj(self.x-S.X.Offset)+aj(self.y-S.Y.Offset)>.4 or aj(self.vx)+aj(self.vy)>6
self.seen=T and d(S.X.Scale,ag(self.x+.5),S.Y.Scale,ag(self.y+.5))or S
q.Position=self.seen
return T end
local function R(S,T)
return T*(1-math.exp(-S/(T*2.5)))end
local S
local function T(U,V)
local W=O(q.Position,r.Scale)
local X,Y=N(r.Scale)
if W<X-12 or W>Y+12 then
if j.ActiveTab then
return k.EnterPill(W<X and"Left"or"Right",U)end end
V=ab(af(V.X,-750,750),af(V.Y,-750,750))
local Z=k.KeepInReach(q.Position+b(V.X*.08,V.Y*.08),r.Scale)
Z=d(Z.X.Scale,ag(Z.X.Offset+.5),Z.Y.Scale,ag(Z.Y.Offset+.5))
S,k.RestAt=Z,Z
Q(Z,V,au.Glide)end
function k:BindDrag(U)
U.InputBegan:Connect(function(V)
if not aI(V)or k.Customizing or e.CantDragForced then
return end
if k.Shape=="up"then
return k.PullSheet(V)end
if k.GoingHome then
k.GoingHome:Cancel()end
P.seen=nil
local W,X=V.Position,q.Position
local Y,Z=O(X,r.Scale)
local _,dd,de,df=N(r.Scale)
de,df=ah(de,Z)-Z,ad(df,Z)-Z
local dg=false
aL(V,function(dh)
local di=dh-W
dg=dg or di.Magnitude>2
local dj=af(di.Y,de,df)
dj+=math.sign(di.Y-dj)*R(aj(di.Y-dj),24)
q.Position=X+b(di.X,dj)end,function(dh)
if dg then
T(X,dh)end end)end)end
v.Active=true
k:BindDrag(v)
local U,V=1,nil
function k.PullSheet(W)
P.seen=nil
local X=k.RestAt or q.Position
local Y,Z=W.Position.Y-q.Position.Y.Offset+X.Y.Offset,0
aL(W,function(_)
Z=_.Y-Y
q.Position=X+b(0,Z>0 and Z or-R(-Z,10))end,function(_)
if _.Y>-200 and(Z>90 or Z>12 and _.Y>700)then
k.AfterPour=function()
q.Position=X end
e:Toggle(false)elseif Z~=0 then
Q(X,_,au.Move)end end)end
function k.Arrange()
if not m then
return end
local W=aZ()
local X=W.Y>W.X
local Y=X and"up"or"side"
if X then
U=af((W.X-12)/322,1,1.25)
local Z=ah(W.Y*.72,640)
q.Size=b(ag((W.X-12)/U),ag(Z/U))
q.Position=d(.5,0,1,-ag(Z/2)-4)else
U=af((W.X-16)/636,1,1.25)
local Z,_=ah(W.X-16,820),W.Y-12
q.Size=b(ag(Z/U),ag(_/U))
q.Position=S and k.KeepInReach(S,k:FitScale())or ae(.5,.5)end
k.RestAt=q.Position
r.Scale=k:FitScale()
k.Shape=Y
v.Visible=not X
local Z=0
if X then
local _=60
D.Position,D.Size=d(0,10,1,-_-4),d(1,-20,0,_-4)
D.ScrollingDirection=Enum.ScrollingDirection.X
E.Position,E.Size=d(0,6,1,-_-6),d(1,-12,0,_)
F.Position,F.Size=b(0,8),d(1,0,1,-_-18)
if not V then
V=f(a("Frame",{Name="Grabber",AnchorPoint=ab(.5,0),Position=d(.5,0,0,6),Size=b(34,4),BackgroundTransparency=.5,BorderSizePixel=0,ZIndex=22},s),{BackgroundColor3="Rim"})
al(V,2)end else
local _=bz.TopbarInset
local dd,de=(W.X-q.Size.X.Offset*U)/2,6
local df=if _.Min.X>dd+20 then ad(0,(_.Max.Y-de)/U-8)else 0
local dg=aa.BrandHeight+2+df
v.Position=b(aa.SidebarInset+8,10+df)
D.Position,D.Size=b(aa.SidebarInset,dg),d(0,aa.SidebarWidth-aa.SidebarInset*2,1,-dg-14)
D.ScrollingDirection=Enum.ScrollingDirection.Y
E.Position,E.Size=b(8,8),d(0,aa.SidebarWidth-12,1,-16)
F.Position,F.Size=b(aa.SidebarWidth,0),d(1,-aa.SidebarWidth,1,0)
Z=ad(0,math.ceil((_.Min.X-dd)/U)-aa.SidebarWidth-aa.PagePadding)end
k.TitleIndent=Z
if V then
V.Visible=X end
for _,dd in ipairs{k.MinimizeButton,k.CustomizeButton,k.SearchButton or nil}do
dd.Position=d(1,dd.Position.X.Offset,0,X and 14 or 6)end
k.HeaderKey.Position=d(1,-10,0,X and 17 or 9)
if k.ArrangeTabs then
k.ArrangeTabs()end end
local W=f(a("Frame",{Name="HeaderKey",AnchorPoint=ab(1,0),Position=d(1,m and-10 or-14,0,14),Size=b(aa.HeaderButtons*aa.HeaderButton-(m and 4 or 0),30),BackgroundTransparency=.88,BorderSizePixel=0,ZIndex=19},s),{BackgroundColor3="LensTint"})
al(W,10)
f(a("UIStroke",{Transparency=.7},W),{Color="Rim"})
for X=1,aa.HeaderButtons-1 do
f(a("Frame",{Name="Split",Position=d(X/aa.HeaderButtons,0,0,8),Size=d(0,1,1,-16),BackgroundTransparency=.8,BorderSizePixel=0,ZIndex=20},W),{BackgroundColor3="Rim"})end
k.HeaderKey=W
local X=m and-8 or-14
local Y=ck(s,"Minimize",X)
local Z=f(a("Frame",{Name="Bar",AnchorPoint=ab(.5,.5),Position=ae(.5,.5),Size=b(11,2),BorderSizePixel=0,ZIndex=21},Y),{BackgroundColor3="TextPrimary"})
al(Z,1)
Y.MouseEnter:Connect(function()
ac(Z,h.Hover,{Size=b(13,2)})end)
Y.MouseLeave:Connect(function()
ac(Z,h.Leave,{Size=b(11,2)})end)
Y.MouseButton1Click:Connect(function()
e:Toggle(false)end)
local _=ck(s,"Customize",X-aa.HeaderButton)
db(_,21)
_.MouseButton1Click:Connect(function()
e:OpenCustomize()end)
local dd=not i.DisableSearch and ck(s,"Search",X-aa.HeaderButton*2)
local de=dd and aA(dd,"search",nil,15,21)
if de then
de.Position=ae(.5,.5)
f(de,{ImageColor3="TextPrimary"})end
k.MinimizeButton,k.CustomizeButton,k.SearchButton=Y,_,dd
if i.UnlockMouseWhileOpen then
Y.Modal=true end
function k:OnThemeChanged()end
self.Tabs,self.Dialogues={},{}
local df=getmetatable(self).__index
setmetatable(self,{__index=function(dg,dh)
if dh~="KeybindFrame"and dh~="KeybindMenu"and dh~="KeybindContainer"or dg.Unloaded then
return df(dg,dh)end
cR(p)
return rawget(dg,dh)end})
function k:FitScale()
if m then
return U*e.DPIScale end
local dg=aZ()
local dh=q.Size
local di=ah(1,dg.X*aa.ViewportFill/dh.X.Offset,dg.Y*aa.ViewportFill/dh.Y.Offset)
return ad(.4,di)*e.DPIScale end
function j:_rescale()
k.Arrange()
if k.Customizing then
return k.Customizing.Place(true)end
r.Scale=k:FitScale()
if not m then
q.Position=k.KeepInReach(q.Position,r.Scale)end end
av.Start()
cT(k)
cU(k)
if dd then
cV(k,dd)end
cv(k)
k.Pods={}
k.OpenAttachments=function()end
k.PinControl=function()end
cS(k)
k.OpenCursors=function()end
bC,bD=nil,nil
bE(p)
k.Arrange()
local function dg()
bC,bD=nil,nil
j:_rescale()end
local dh=bA.CurrentCamera
if dh then
e:GiveSignal(dh:GetPropertyChangedSignal"ViewportSize":Connect(function()
dg()
if k.OnViewportChanged then
k.OnViewportChanged()end end))end
e:GiveSignal(p:GetPropertyChangedSignal"AbsoluteSize":Connect(dg))
if m then
e:GiveSignal(bz:GetPropertyChangedSignal"TopbarInset":Connect(dg))end
e:GiveSignal(aH.InputBegan:Connect(function(di)
if not e.PlayerActed and q.Visible and aI(di)then
local dj,dk,dl=di.Position,q.AbsolutePosition,q.AbsoluteSize
e.PlayerActed=dj.X>=dk.X and dj.Y>=dk.Y and dj.X<=dk.X+dl.X and dj.Y<=dk.Y+dl.Y end
if aH:GetFocusedTextBox()then
return end
if di.KeyCode==Enum.KeyCode.F and k.OpenSearch and aH:IsKeyDown(Enum.KeyCode.LeftControl)then
k:OpenSearch()end
local dj=c0(e.ToggleKeybind)
if dj and di.KeyCode==dj and not k.Listening then
e:Toggle()end end))
local di
function j:SetCornerRadius(dj)
e.CornerRadius=dj
t.Corner.CornerRadius=am(0,dj)
t.Specular.Size=d(1,-dj*4,0,1)
t.Edge.SliceScale=ad(dj,1)/aa.SliceBaseRadius
u.CornerRadius=am(0,dj)
if di then
di.UICorner.CornerRadius=u.CornerRadius end
if k.Customizing then
k.Customizing.Corner(dj)end end
function j:SetFooter(dj)
H.Text=dj
I()end
function j:SetTitle(dj)
x=dj
if not k.Slim then
A.Text=dj end
k.RetitlePill(dj)end
j.ChangeTitle=j.SetTitle
function j:Toggle(dj)
e:Toggle(dj)end
local dj=aa.SidebarWidth
function j:GetSidebarWidth()
return aa.SidebarWidth end
function j:IsSidebarCompacted()
return k.Slim==true end
function j:SetCompact(dk)
j:SetSidebarWidth(dk and 0 or dj)end
function j:SetSidebarWidth(dk)
if m then
return end
local dl=dk<104
if dl then
dk=60 else
dk=ag(af(dk,148,ad(148,q.Size.X.Offset-392)))
dj=dk end
aa.SidebarWidth=dk
local dm=dk-(dl and 20 or 24)
v.Size=b(dm-8,aa.BrandHeight-14)
D.Size=d(am(0,dm),D.Size.Y)
E.Size,F.Position=d(0,dk-12,1,-16),b(dk,0)
I()
k.Slim,k.Flat=dl,dl
A.Text=dl and(y and""or c.Initial(x))or x
A.Position=d(0,dl and 7 or z,.5,w and not dl and-8 or 0)
if B then
B.Visible=not dl end
k.SlimTabs()end
function j:SetBackgroundImage(dk)
if not di then
di=a("ImageLabel",{Name="Picture",BackgroundTransparency=1,Size=ae(1,1),ScaleType=Enum.ScaleType.Crop,ImageTransparency=.7,ZIndex=1},s)
al(di,e.CornerRadius)end
di.Image=b0(dk)or""end
if(i.BackgroundImage or"")~=""then
j:SetBackgroundImage(i.BackgroundImage)end
function j:SetAnimations()end
function j:SetSnapping()end
function j:SetAlwaysOnTop(dk)
j.AlwaysOnTop=dk
p.DisplayOrder=dk and 1000 or 100 end
j._W=k
j.Holder=q
j.Main,j.MainFrame=s,q
function j:ShowSetup(dk)
if dk then
dk()else
e:Toggle(true)end end
if i.Compact or i.SidebarCompacted then
j:SetCompact(true)end
if i.Font and e.SetFont then
e:SetFont(i.Font)end
if i.AutoShow then
e:Toggle(true)end
return j end
cT=function(i)
local j,k,l,m,n=i.Window,i.Sidebar,i.Content,i.DragLayer,i.Scale
local o
local p={}
local function q()
local r={}
for s,t in ipairs(p)do
if t.Visible then
ai(r,t)end end
return r end
local function r(s,t,u)
aC(s,t)
t.Rank=u
local v=#s+1
for w=#s,1,-1 do
if s[w].Rank>u then
v=w end end
ai(s,v,t)end
local function s()
return 1-(1-cj())*.6 end
local t=a("Frame",{Name="Indicator",BackgroundTransparency=1,Position=b(1,0),Size=d(1,-2,0,aa.TabHeight-2),Visible=false,ZIndex=6},k)
local u=bj(t,11,6,true)
bL(u,7,28,28).Position=d(0,aa.RailX-1,.5,0)
local v=c.Grain(u,7,78,30,424,aO(0,1,.3,.9,1,.3),{ImageColor3="Accent",ImageTransparency=function()
return c.Faint(.25)end})
if v then
v.AnchorPoint=ab(1,.5)
v.Position=d(1,i.Phone and-6 or-30,.5,0)end
local w=bw(t,u,bZ.TabLens)
w.length=aa.TabHeight-2
w:SetTarget(function()
local x=j.ActiveTab
if not x then
return 0 end
return(if o and o.tab==x then x.SlotY else x.Entry.Position.Y.Offset)+1 end)
local x,y,z
local function A()
if z then
return end
local B=a("Frame",{Name="DropSlot",BackgroundTransparency=1,Size=d(1,0,0,aa.TabHeight),ZIndex=5},k)
x=f(a("Frame",{AnchorPoint=ab(.5,.5),Position=ae(.5,.5),Size=ae(1,1),BackgroundTransparency=1,BorderSizePixel=0,ZIndex=5},B),{BackgroundColor3="LensTint"})
al(x,aa.TabRadius)
y=f(a("UIStroke",{Transparency=1},x),{Color="Rim"})
z=bw(B,x,bZ.Slot)
z:SetTarget(function()
return o and o.tab.SlotY or 0 end)end
local function B(C)
if not C.Open or#C.Sections==0 then
return 0 end
return aa.DrawerPadTop+#C.Sections*aa.SubHeight+aa.DrawerPadBottom end
local function C(D)
return aa.DrawerPadTop+(D-1)*aa.SubHeight+(aa.SubHeight-aa.BeadHeight)/2 end
local function D(E)
local F={Whole=true,at=0,speed=0,to=0,drawer=0,pace=0,drawerTo=0}
function F:Step(G)
if o and o.tab==E then
return false end
self.at,self.speed=ak.Solve(self.at,self.speed,self.to,au.Move,1,G)
self.drawer,self.pace=ak.Solve(self.drawer,self.pace,self.drawerTo,260,1,G)
if aj(self.at-self.to)+aj(self.drawer-self.drawerTo)>.3 or aj(self.speed)+aj(self.pace)>6 then
return true end
self.at,self.speed,self.drawer,self.pace=self.to,0,self.drawerTo,0
return false end
local G=aG()
function F:Render()
if o and o.tab==E then
return end
local H=ag(self.at+.5)
if i.Shape=="up"then
return G(E.Entry,"Position",b(H,0))end
G(E.Entry,"Position",d(.5,0,0,H))
local I=ag(self.drawer+.5)
G(E.Drawer,"Size",d(1,0,0,I))
G(E.Entry,"Size",d(1,0,0,aa.TabHeight+I))end
function F:Go(H,I,J)
self.to,self.drawerTo=H,I
if J and(self.at~=H or self.drawer~=I)then
return ak.Wake(self)end
self.at,self.speed,self.drawer,self.pace=H,0,I,0 end
function F:Fresh()
G=aG()end
return F end
local E=nil
local F
local G=0
local function H(I,J)
local K=i.Holder.Size.X.Offset+k.Size.X.Offset
local L=#j.Tabs
G=ag(L<=5 and K/ad(1,L)or ad(58,K/5.35))
for M,N in ipairs(J or j.Tabs)do
N.SlotY=(M-1)*G
N.Entry.AnchorPoint,N.Entry.Size=Vector2.zero,d(0,G,1,0)
N.Mover:Go(N.SlotY,0,I)
if not I then
N.Mover:Render()end end
k.CanvasSize=b(L*G,0)
E=L*G
local M=table.find(J or j.Tabs,j.ActiveTab)
if not M then
if F then
F.Visible=false end
return end
if not F then
F=bL(k,5,44,27)end
F.Visible=true
local N={Position=b(ag((M-.5)*G),18)}
if I then
ac(F,h.Move,N)else
F.Position=N.Position end
if o then
return end
local O={CanvasPosition=ab(af((M-.5)*G-K/2,0,ad(0,L*G-K))*n.Scale,0)}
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
L+=aa.TabHeight+P+aa.TabGap end
local M=ad(0,L-aa.TabGap)
if M~=E then
E=M
k.CanvasSize=b(0,M)end
if J then
w:Wake(.7)else
w:Snap()end end
local function J(K,L)
local M=K==j.ActiveTab
local function N(O,P,Q)
if not L or O[P]~=Q then
ac(O,h.Hover,{[P]=Q})end end
N(K.Label,"TextColor3",M and g.TextPrimary or g.TextSecondary)
K.Label.FontFace=M and ax.Bold or ax.Medium
N(K.Mark,K.MarkColor,M and aF()or g.Glyph)
if K.MarkTile then
N(K.MarkTile,"BackgroundTransparency",M and 1 or.9)end
for O,P in ipairs(K.ChevronParts)do
N(P,K.ChevronColor,M and g.TextSecondary or g.TextMuted)end
N(K.Button,"BackgroundTransparency",1)end
local function K(L)
L.Open=true
L.EffectToken+=1
local M=L.EffectToken
L.Fold(true)
L.BuildDrawer()
for N,O in ipairs(L.Sections)do
local P=O.Label
P.TextTransparency=1
P.Position=b(aa.SubLabelX+8,0)
at(.06+N*.035,function()
if L.EffectToken~=M then
return end
ac(P,h.Enter,{TextTransparency=0,Position=b(aa.SubLabelX,0)})end)end
L.BeadBody.BackgroundTransparency=1
at(.14,function()
if L.EffectToken~=M then
return end
ac(L.BeadBody,h.Enter,{BackgroundTransparency=s()})end)end
local function L(M)
M.Open=false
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
U=Q*(R and M.full or ah(S,W and W.Tall or S))end
for W,X in ipairs(T)do
X.At-=U end
if O then
ai(T,{Tab=O,At=-U})end
M.new,M.way,M.at=P,Q,M.at+U
M.lag,M.lagSpeed=V and 0 or 1,0
M:Render()
ak.Wake(M)end
function M:Step(O)
self.at,self.speed=ak.Solve(self.at,self.speed,0,au.Move,1,O)
self.lag,self.lagSpeed=ak.Solve(self.lag,self.lagSpeed,0,au.Glide,1,O)
if aj(self.at)>.4 or self.lag>.01 or aj(self.speed)>8 then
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
local O,P=ag(self.at+.5),self.way*self.lag
self:Place(self.new,O,ag(P*14+.5),ag(P*40+.5))
for Q=#self.strip,1,-1 do
local R=self.strip[Q]
if aj(O+R.At)>=self.full-1 or self.at==0 then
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
P.Bead:SetTarget(C(Q.Index))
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
if not z then
return end
if S then
z:Snap()end
ac(x,S and h.Enter or h.Exit,{BackgroundTransparency=S and.94 or 1})
ac(y,S and h.Enter or h.Exit,{Transparency=S and.55 or 1})end
local function S(T,U)
local V=0
for W,X in ipairs(U)do
local Y=if i.Shape=="up"then G else aa.TabHeight+aa.TabGap+B(X)
if T<V+Y/2 then
return W end
V+=Y end
return#U+1 end
local T={Whole=true,x=0,y=0,vx=0,vy=0}
function T:Step(U)
local V=o
if not V then
return false end
local W,X=V.tab,i.Shape=="up"
if V.releasing then
local Y=Q(W.SlotY)
self.x,self.vx=ak.Solve(self.x,self.vx,Y.X,au.Move,1,U)
self.y,self.vy=ak.Solve(self.y,self.vy,Y.Y,au.Move,1,U)
if aj(Y.X-self.x)+aj(Y.Y-self.y)>.4 or aj(self.vx)+aj(self.vy)>8 then
return true end
V.releasing()
return false end
self.x,self.y=V.start.X+V.dx,V.start.Y+V.dy
local Y=k.Position
local Z=X and i.Holder.Size.X.Offset+k.Size.X.Offset or i.Holder.Size.Y.Offset+k.Size.Y.Offset
local _=X and self.x-Y.X.Offset or self.y-Y.Y.Offset
local dd,de=X and G or aa.TabHeight,ad(0,(E or 0)-Z)
local df=if _<16 then _-16 elseif _+dd>Z-16 then _+dd-Z+16 else 0
local dg=P()
local dh=af(dg+af(df*12,-520,520)*U,0,de)
local di=df~=0 and aj(dh-dg)>.01
if di then
k.CanvasPosition=(X and ab(dh,0)or ab(0,dh))*n.Scale end
local dj=X and aj(V.dy)>90 or not X and self.x-Y.X.Offset>138
local dk=table.clone(V.first)
aC(dk,W)
local dl=dj and V.slot0 or S(_+dh,dk)
if dl~=V.slot then
V.slot=dl
ai(dk,dl,W)
V.order=dk
I(true,dk)
ar"Tick"end
return di end
function T:Render()
if not o then
return end
o.tab.Entry.Position=b(ag(self.x+o.width/2+.5),ag(self.y+.5))
w:Wake(.1)
if z then
z:Wake(.1)end end
local function U(V)
if o then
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
local Z=W and G or k.Size.X.Offset
o={tab=V,width=Z,wasOpen=X,start=Y,dx=0,dy=0,first=table.clone(j.Tabs),order=j.Tabs,began=os.clock()}
o.slot0=table.find(j.Tabs,V)
o.slot=o.slot0
T.x,T.y,T.vx,T.vy=Y.X,Y.Y,0,0
V.Entry.Parent,V.Entry.AnchorPoint=m,ab(.5,0)
V.Entry.Size=b(Z,W and i.Holder.Size.Y.Offset*k.Size.Y.Scale+k.Size.Y.Offset or aa.TabHeight)
V.Drawer.Size=d(1,0,0,0)
V.Entry.Position=b(Y.X+Z/2,Y.Y)
V.EntryScale=V.EntryScale or a("UIScale",{Scale=1},V.Entry)
V.LiftShadow=V.LiftShadow or bu(V.Entry,14,1,8)
ac(V.EntryScale,h.Enter,{Scale=aa.LiftScale})
ac(V.LiftShadow,h.Enter,{ImageTransparency=.35})
V.LiftRim=V.LiftRim or f(a("UIStroke",{ApplyStrokeMode=Enum.ApplyStrokeMode.Border,Transparency=1},V.Button),{Color="Rim"})
ac(V.LiftRim,h.Enter,{Transparency=.35})
ac(V.Label,h.Hover,{TextColor3=g.TextPrimary})
ac(V.Mark,h.Hover,{[V.MarkColor]=g.Accent})
V.Button.BackgroundColor3=a4(.3)
ac(V.Button,h.Press,{BackgroundTransparency=.04})
w:SetPressed(false)
k.ScrollingEnabled=false
if not W then
A()
if j.ActiveTab~=V then
R(true)end end
ar"Press"
I(true)
ak.Wake(T)end
local function V(W,X,Y)
local Z=o
if not Z then
return end
local _=Z.tab
if Y then
Z.order=Z.first
I(true,Z.order)end
local function dd()
if o~=Z then
return end
o=nil
local de=false
for df,dg in ipairs(Z.order)do
de=de or j.Tabs[df]~=dg end
j.Tabs=Z.order
local df=0
for dg,dh in ipairs(p)do
if dh.Visible then
df+=1
p[dg]=Z.order[df]end end
_.Entry.Parent,_.Entry.AnchorPoint=k,i.Shape=="up"and Vector2.zero or ab(.5,0)
_.Mover:Fresh()
_.Mover:Go(_.SlotY,0)
_.Mover:Render()
ac(_.EntryScale,h.Move,{Scale=1})
ac(_.LiftShadow,h.Move,{ImageTransparency=1})
ac(_.Button,h.Move,{BackgroundTransparency=1}).Completed:Connect(function()
if not(o and o.tab==_)then
_.Button.BackgroundColor3=g.LensTint end end)
ac(_.LiftRim,h.Move,{Transparency=1})
R(false)
k.ScrollingEnabled=true
if Z.wasOpen and j.ActiveTab==_ and#_.Sections>0 then
K(_)end
I(not W)
for dg,dh in ipairs(j.Tabs)do
J(dh)end
if not de then
return end
local dg=j:GetTabOrder()
if j.OnTabOrderChanged then
return task.spawn(j.OnTabOrderChanged,dg)end
az.TabOrder[i.Info.Title]=dg
bk()end
if W then
return dd()end
if Z.releasing then
return end
Z.releasing=dd
X=X/n.Scale
T.vx,T.vy=af(X.X,-900,900),af(X.Y,-900,900)
ar"ToggleOff"
ak.Wake(T)end
i.EndTabDrag=function()
V(true)end
local W=false
local function X()
local Y=az.TabOrder[i.Info.Title]
if W or typeof(Y)~="table"then
return end
W=true
task.defer(function()
W=false
if not e.Unloaded and not j.OnTabOrderChanged and not j.Ordered then
j:_order(Y)end end)end
local function Y(Z,_,dd,de)
if typeof(Z)=="table"then
return Z end
return{Name=Z,Icon=_,Description=dd,Order=de}end
local function Z(_)
_.Own.Scope.hidden=true
if _.ActiveSubTab then
_.ActiveSubTab.Own.Scope.hidden=true end end
local function _()
task.defer(function()
local dd=j.Tabs[1]
if dd and not j.ActiveTab and not e.Unloaded then
dd:Show()end end)end
local function dd()
j.Tabs=q()
I(true)end
local function de(df,dg)
local dh,di,dj=df.Own,nil,nil
dh:Mount(function()
local dk=a("Frame",{Name="Columns",BackgroundTransparency=1,Size=d(1,0,0,0),AutomaticSize=Enum.AutomaticSize.Y,LayoutOrder=2},not df.ParentTab and df.Frame or nil)
local function dl(dm)
local dn=a("Frame",{Name=dm,BackgroundTransparency=1,AutomaticSize=Enum.AutomaticSize.Y},dk)
a("UIListLayout",{Padding=am(0,aa.ColumnGap),SortOrder=Enum.SortOrder.LayoutOrder},dn)
return dn end
di,dj=dl"Left",dl"Right"
df.Columns,df.Left,df.Right,df.Sides=dk,di,dj,{di,dj}
i.ArrangeColumns(df)end)
df.Groupboxes={}
local function dk(dl)
local dm=dl==2 or typeof(dl)=="string"and dl:lower()=="right"
return function()
return dm and dj or di end end
local function dl(dm,dn,dp,dq,dr,ds)
local dt=dr~=nil or ds~=nil
return{Side=dm,Name=dn,IconName=dp,DisableCollapsing=ds,Visible=not dt or dq~=false,Collapsed=if dt then dr else dq}end
function df:AddGroupbox(dm)
local dn=cQ(i,dh,dk(dm.Side),df:NextOrder(),dm)
df.Groupboxes[dn.Name]=dn
dg(dn.Name,dn)
return dn end
function df:AddLeftGroupbox(...)
return df:AddGroupbox(dl(1,...))end
function df:AddRightGroupbox(...)
return df:AddGroupbox(dl(2,...))end
function df:AddTabbox(dm)
dm=dm or{}
local dn=b6(i,dh,dk(dm.Side),df:NextOrder(),dm)
local dp=dg(dm.Name or"Tabbox",dn)
if dm.Name then
return dn end
local dq,dr=dn.AddTab,dn.Relist
local function ds()
local dt={}
for du,dv in ipairs(dn.Tabs)do
if dv.Visible then
ai(dt,dv.Name)end end
dp.Title=table.concat(dt," / ")
if dp.Label then
dp.Label.Text=dp.Title end end
function dn.Relist()
ds()
dr()end
function dn:AddTab(...)
local dt,du=dq(dn,...)
ds()
return dt,du end
return dn end
function df:AddLeftTabbox(dm)
return df:AddTabbox{Side=1,Name=dm}end
function df:AddRightTabbox(dm)
return df:AddTabbox{Side=2,Name=dm}end
local dm,dn
local function dp(dq)
local function dr()
return if dm.IsNormal then bg()else g.Warning end
if not dn then
if dq.Visible==false then
return end
local ds=a("Frame",{Name="WarningBox",Size=d(1,0,0,0),AutomaticSize=Enum.AutomaticSize.Y,LayoutOrder=1,Visible=false},df.Frame)
f(bK(ds,aa.CardRadius),{Color=dr,Transparency=function()
return.6 end})
local dt=a("Frame",{BackgroundTransparency=1,Size=d(1,0,0,0),AutomaticSize=Enum.AutomaticSize.Y},ds)
a("UIPadding",{PaddingTop=am(0,11),PaddingBottom=am(0,12),PaddingLeft=am(0,52),PaddingRight=am(0,14)},dt)
aT(dt,2)
local du=f(a("Frame",{Name="Tile",BackgroundTransparency=.8,BorderSizePixel=0,Position=b(12,12),Size=b(28,28),ZIndex=3},ds),{BackgroundColor3=dr})
al(du,8)
dn={Box=ds,Tile=du}
dn.Title=f(aq(dt,{TextSize=14,Size=d(1,0,0,18),LayoutOrder=1}),{TextColor3="TextPrimary"})
dn.Text=f(aq(dt,{FontFace=as,TextSize=13,RichText=true,TextWrapped=true,TextTruncate=Enum.TextTruncate.None,TextYAlignment=Enum.TextYAlignment.Top,Size=d(1,0,0,0),AutomaticSize=Enum.AutomaticSize.Y,LayoutOrder=2}),{TextColor3="TextSecondary"})end
local ds=if dq.IsNormal then"info"else"triangle-alert"
if dn.Name~=ds then
dn.Name=ds
if dn.Sign then
dn.Sign:Destroy()end
dn.Sign=aA(dn.Tile,ds,nil,17,4)
if dn.Sign then
dn.Sign.Position=ae(.5,.5)
f(dn.Sign,{ImageColor3=dr})else
dn.Sign=f(aq(dn.Tile,{Text=dq.IsNormal and"i"or"!",TextSize=15,TextXAlignment=an.Center,Size=ae(1,1),ZIndex=4}),{TextColor3=dr})end
dn.Tile.BackgroundColor3=dr()
dn.Box:FindFirstChildOfClass"UIStroke".Color=dr()end
dn.Box.Visible=dq.Visible~=false
dn.Title.Text=dq.Title or"Notice"
dn.Text.Text=dq.Text or""end
function df:UpdateWarningBox(dq)
local dr=dm~=nil
dm=aP(dm or{},dq)
dm.Visible=(dq or{}).Visible
if dh.Built then
dp(dm)elseif not dr then
dh:Mount(function()
dp(dm)end)end end
function df:SelectSection(dq)
for dr,ds in ipairs(df.Sections)do
if ds.Name==dq then
dh:Build()
return df:_select(ds)end end end end
local function df(dg,...)
local dh=Y(...)
local di,dj,dk=tostring(dh.Name or"Tab"),dh.Icon,dh.Description
i.EndTabDrag()
local dl=bx(i)
dl.Name=di
local dm=a1(i,dl)
dl.Owner,dm.Own=dm,dl
dm.Name,dm.Description=di,dk
dm.Sections,dm.Open,dm.EffectToken,dm.SlotY={},false,0,0
local dn=not dg and dh.SubTabs==true
local function dp()
return j.ActiveTab==dm end
local dq=a("Frame",{Name="Tab_"..di,AnchorPoint=ab(.5,0),BackgroundTransparency=1,Size=d(1,0,0,aa.TabHeight),ZIndex=10},k)
local dr=f(a("TextButton",{Name="Button",Text="",AutoButtonColor=false,BackgroundTransparency=1,BorderSizePixel=0,Size=d(1,0,0,aa.TabHeight),ZIndex=10},dq),{BackgroundColor3="LensTint"})
al(dr,aa.TabRadius)
local function ds()
return dp()and aF()or g.Glyph end
dm.IconImage=aA(dr,dj,di,aa.IconSize+2,11)
if dm.IconImage then
dm.IconImage.Position=d(0,aa.RailX,.5,0)
f(dm.IconImage,{ImageColor3=ds})
dm.Mark,dm.MarkColor=dm.IconImage,"ImageColor3"else
dm.MarkTile=f(a("Frame",{Name="Icon",AnchorPoint=ab(.5,.5),Position=d(0,aa.RailX,.5,0),Size=b(22,22),BorderSizePixel=0,ZIndex=11},dr),{BackgroundColor3="LensTint",BackgroundTransparency=function()
return dp()and 1 or.9 end})
al(dm.MarkTile,7)
dm.Mark,dm.MarkColor=f(aq(dm.MarkTile,{Text=c.Initial(di),TextSize=12,TextXAlignment=an.Center,TextTruncate=Enum.TextTruncate.None,Size=ae(1,1),ZIndex=12},true),{TextColor3=ds}),"TextColor3"end
dm.Label=f(aq(dr,{Name="Label",Text=di,TextSize=14,Position=b(aa.IconX+aa.IconSize+12,0),Size=d(1,-(aa.IconX+aa.IconSize+12+28),1,0),ZIndex=11}),{TextColor3=function()
return dp()and g.TextPrimary or g.TextSecondary end,FontFace=function()
return dp()and ax.Bold or ax.Medium end})
dm.Fold,dm.Chevron,dm.ChevronParts,dm.ChevronColor=b5(dr,11,function()
return dp()and g.TextSecondary or g.TextMuted end)
dm.Chevron.Visible=false
local dt=a("Frame",{Name="Drawer",BackgroundTransparency=1,ClipsDescendants=true,Position=b(0,aa.TabHeight),Size=d(1,0,0,0),ZIndex=10},dq)
dm.Entry,dm.Button,dm.Drawer=dq,dr,dt
local du,dv
local dw,dx=0,nil
function dm:_info(dy,dz)
dl:Build()
local dA=dm.PageTitle
local dB=dz and dz~=""
dA.Text=dy
if i.Phone then
return i.PlaceTitle(dm)end
dA.Position=b(aa.PagePadding+4,dB and 12 or 0)
dA.Size=d(1,-(aa.PagePadding+aa.HeaderReserve),0,dB and 24 or aa.PageHeaderHeight)
if dB and not dx then
dx=f(aq(dA.Parent,{FontFace=as,TextSize=12,Position=b(aa.PagePadding+4,36),Size=d(1,-(aa.PagePadding+aa.HeaderReserve),0,16),ZIndex=6}),{TextColor3="TextMuted"})end
if dx then
dx.Text=dB and dz or""end end
dl:Mount(function()
du=a("Frame",{Name="Page_"..di,BackgroundTransparency=1,Size=ae(1,1),Visible=j.ActiveTab==dm,ZIndex=5})
local dy=a("Frame",{Name="Header",BackgroundTransparency=1,Active=true,Size=d(1,0,0,aa.PageHeaderHeight),ZIndex=5},du)
i:BindDrag(dy)
dm.PageTitle=f(aq(dy,{Name="Title",TextSize=20,ZIndex=6}),{TextColor3="TextPrimary"})
dm:_info(di,dk)
dm.Page=du
if dg=="Custom"then
dm.Container=a("Frame",{BackgroundTransparency=1,Position=b(0,aa.PageHeaderHeight),Size=d(1,0,1,-aa.PageHeaderHeight),ZIndex=5},du)
return end
dv=a("ScrollingFrame",{Name="Scroller",BackgroundTransparency=1,BorderSizePixel=0,Position=b(0,aa.PageHeaderHeight),Size=d(1,-4,1,-aa.PageHeaderHeight),CanvasSize=d(),AutomaticCanvasSize=Enum.AutomaticSize.Y,ScrollBarThickness=3,ScrollBarImageTransparency=.6,ScrollingDirection=Enum.ScrollingDirection.Y,ZIndex=5},du)
f(dv,{ScrollBarImageColor3="Glyph"})
a("UIPadding",{PaddingTop=am(0,2),PaddingBottom=am(0,aa.PagePadding),PaddingLeft=am(0,aa.PagePadding),PaddingRight=am(0,aa.PagePadding-4)},dv)
a("UIListLayout",{Padding=am(0,aa.ColumnGap),SortOrder=Enum.SortOrder.LayoutOrder},dv)
dm.Scroller,dm.Frame,dm.Container=dv,dv,du
if dg then
local dz=aw.NewCard(dv,"KeyCard",2)
dm.Frame,dm.Container=dz,dz end
if dg or dn then
return end
dv:GetPropertyChangedSignal"CanvasPosition":Connect(function()
if os.clock()<dw or#dm.Sections==0 then
return end
local dz,dA=dv.AbsolutePosition.Y,n.Scale
local dB=dm.Sections[1]
local dC=dB.Box.Card.AbsolutePosition.Y
for dD,dE in ipairs(dm.Sections)do
local dF=if dE==dm.Sections[1]then dC else dE.Box.Card.AbsolutePosition.Y
if(dF-dz)/dA<=48 and dF>=dC then
dB,dC=dE,dF end end
O(dm,dB,false)end)end)
dl.Attach=function()
du.Parent=l end
local function dy(dz)
ac(dv,h.Move,{CanvasPosition=ab(0,af(dv.CanvasPosition.Y+dz,0,ad(0,dv.AbsoluteCanvasSize.Y-dv.AbsoluteSize.Y)))})end
local function dz(dA)
dw=os.clock()+h.Move.Time+.05
dy(dA.Box.Card.AbsolutePosition.Y-dv.AbsolutePosition.Y-2*n.Scale)end
function dm:_reveal(dA,dB)
if not dA or not dv then
return end
local dC,dD=dA.AbsolutePosition.Y-dv.AbsolutePosition.Y,dv.AbsoluteSize.Y
if dC<0 or dC+dA.AbsoluteSize.Y>dD then
dy(dC-dD*.3)end
if not dB then
return end
local dE=a("Frame",{Name="Mark",BackgroundTransparency=1,Position=b(-6,-3),Size=d(1,12,1,6),ZIndex=9},dA)
al(dE,8)
local dF=f(a("UIStroke",{Thickness=1.5,Transparency=1},dE),{Color="Accent"})
ac(dF,h.Enter,{Transparency=.1})
at(1.2,function()
ac(dF,h.Move,{Transparency=1})end)
at(1.2+h.Move.Time,function()
dE:Destroy()end)end
function dm:Show()
if o then
return end
i:ClosePopup()
i:HideTooltip()
if j.ActiveTab==dm then
if#dm.Sections>0 and not i.Flat then
if dm.Open then
L(dm)else
K(dm)end
I(true)end
return end
local dA=j.ActiveTab
aD.Release()
if dA and rawget(dA,"Scroller")then
dA.Tall=aa.PageHeaderHeight+dA.Scroller.AbsoluteCanvasSize.Y/n.Scale+10 end
dl:Open()
if dm.ActiveSubTab then
dm.ActiveSubTab.Own:Open()end
j.ActiveTab=dm
ar"Tab"
for dB,dC in ipairs(j.Tabs)do
if dC~=dm and dC.Open then
L(dC)end end
if dA then
Z(dA)end
local dB=dm.Visible and i.Shape~="up"
if t.Visible~=dB then
t.Visible=dB end
du.Visible=true
N(dA and dA.Host.Built and dA or nil,dm,dA and table.find(p,dm)<table.find(p,dA)and-1 or 1)
if#dm.Sections>0 and not i.Flat then
K(dm)end
I(true)
if dA then
J(dA)end
J(dm)end
function dm:Hide()
if not dp()then
return end
i:ClosePopup()
Z(dm)
j.ActiveTab=nil
t.Visible=false
if du then
du.Visible=false end
if dm.Open then
L(dm)end
dd()
J(dm)
_()end
function dm:Update()
local dA=not dm.Off
if dA==dm.Visible and dA then
return end
i.EndTabDrag()
dm.Visible,dq.Visible=dA,dA
if not dA then
dm:Hide()
M:Finish()end
if dm.Destroyed then
aC(p,dm)
e.Tabs[di]=nil end
dd()
_()end
function dm:SetOrder(dA)
i.EndTabDrag()
r(p,dm,dA)
dd()end
dm:SetTooltip(dh.Tooltip)
dr.MouseEnter:Connect(function()
if j.ActiveTab~=dm and not o then
ac(dr,h.Hover,{BackgroundTransparency=.94})
ac(dm.Label,h.Hover,{TextColor3=g.TextPrimary})end end)
dr.MouseLeave:Connect(function()
if o and o.tab==dm then
return end
ac(dr,h.Leave,{BackgroundTransparency=1})
if j.ActiveTab~=dm then
ac(dm.Label,h.Leave,{TextColor3=g.TextSecondary})end
w:SetPressed(false)end)
dr.MouseButton1Down:Connect(function()
if j.ActiveTab==dm and not o then
w:SetPressed(true)end
dl:Build()end)
dr.MouseButton1Up:Connect(function()
w:SetPressed(false)end)
dr.MouseButton1Click:Connect(function()
if dm.SuppressClick then
dm.SuppressClick=false
return end
dm:Show()end)
dr.InputBegan:Connect(function(dA)
if not aI(dA)or o then
return end
dm.SuppressClick=false
local dB,dC=dA.UserInputType==Enum.UserInputType.Touch,dA.Position
local dD,dE,dF=false,false,nil
local function dG()
if o or dE or e.Unloaded or#j.Tabs<2 then
return end
dD,dm.SuppressClick=true,true
U(dm)end
if dB then
dF=at(aa.DragHold,dG)end
aL(dA,function(dH)
local dI=dH-dC
if not dD and not dE and dI.Magnitude>=aa.DragSlop then
if dB then
dE=true else
dG()end end
if not dD or not o or o.releasing then
return end
o.dx,o.dy=dI.X/n.Scale,dI.Y/n.Scale
ak.Wake(T)end,function(dH,dI)
if dF then
pcall(task.cancel,dF)end
if not dD or not o then
return end
local dJ=o.slot==o.slot0 and os.clock()-o.began<.25
V(dJ,dH,dI)
if dJ and not dI then
dm:Show()end end)end)
local function dA(dB)
local dC=a("TextButton",{Name="Sub_"..dB.Name,Text="",AutoButtonColor=false,BackgroundTransparency=1,Position=b(0,aa.DrawerPadTop+(dB.Index-1)*aa.SubHeight),Size=d(1,0,0,aa.SubHeight),ZIndex=11},dt)
dB.Label=f(aq(dC,{Name="Label",Text=dB.Title,FontFace=as,TextSize=13,TextTransparency=dm.Open and 0 or 1,Position=b(aa.SubLabelX,0),Size=d(1,-(aa.SubLabelX+8),1,0),ZIndex=12}),{TextColor3=function()
return dm.ActiveSection==dB and g.TextPrimary or g.TextMuted end})
dC.MouseEnter:Connect(function()
if dm.ActiveSection~=dB then
ac(dB.Label,h.Hover,{TextColor3=g.TextSecondary})end end)
dC.MouseLeave:Connect(function()
if dm.ActiveSection~=dB then
ac(dB.Label,h.Leave,{TextColor3=g.TextMuted})end end)
dC.MouseButton1Click:Connect(function()
O(dm,dB,false)
dz(dB)end)end
local function dB()
local dC=a("Frame",{Name="Bead",BackgroundTransparency=1,Position=b(aa.SubLabelX-12,0),Size=d(1,12-aa.SubLabelX,0,aa.BeadHeight),ZIndex=11},dt)
local dD=bj(dC,8,11)
f(dD,{BackgroundTransparency=function()
return dm.Open and s()or 1 end})
return dC,dD end
function dm.BuildDrawer()
if dm.Bead then
return end
local dC,dD=dB()
dm.BeadBody=dD
dm.Bead=bw(dC,dm.BeadBody,bZ.Bead)
for dE,dF in ipairs(dm.Sections)do
dA(dF)end
if dm.ActiveSection then
dm.Bead:SetTarget(C(dm.ActiveSection.Index))
dm.Bead:Snap()end end
local dC={}
local function dD()
if dm.Destroyed then
return end
local dE={}
for dF,dG in ipairs(dC)do
if dG.Box.Visible then
ai(dE,dG)
dG.Index=#dE end end
dm.Sections=dE
if not table.find(dE,dm.ActiveSection)then
dm.ActiveSection=dE[1]end
dm.Chevron.Visible=#dE>0 and not i.Flat
if dm.Bead then
dt:ClearAllChildren()
dm.Bead=nil
if dm.Open then
dm.BuildDrawer()end end
if i.Shape~="up"then
I(true)end end
local function dE(dF,dG)
local dH=#dm.Sections+1
local dI={Name=dF,Title=dF,Index=dH,Box=dG}
ai(dC,dI)
dm:Hold(dG)
function dG.Relist()
if dG.Destroyed then
aC(dC,dI)end
dD()end
if not dG.Visible then
return dI end
ai(dm.Sections,dI)
if dH==1 then
dm.Chevron.Visible=not i.Flat end
if not dm.ActiveSection then
dm.ActiveSection=dI end
if dm.Bead then
dA(dI)end
if j.ActiveTab==dm and not dm.Open and not i.Flat then
dm.Open=true
dm.BuildDrawer()
dm.Fold(true)
dm.BeadBody.BackgroundTransparency=s()
for dJ,dK in ipairs(dm.Sections)do
dK.Label.TextTransparency=0 end end
if i.Shape~="up"then
I(false)end
return dI end
function dm:_select(dF)
O(dm,dF,false)
dz(dF)end
if dg=="Key"then
function dm:AddKeyBox(dF)
local dG={}
local dH=dm:AddInput(dG,{Placeholder="Key"})
e.Options[dG]=nil
dm:AddButton("Execute",function()
dF(dH.Value)end)end elseif dn then
local dF=b6(i,dl,function()
return dv end,2,{},true)
dl:Mount(function()
dF.Track.Position,dF.Track.Size=b(aa.PagePadding,aa.PageHeaderHeight),d(1,-aa.PagePadding*2,0,30)
dF.Track.Parent=du
dv.Position,dv.Size=b(0,aa.PageHeaderHeight+40),d(1,-4,1,-aa.PageHeaderHeight-40)end)
dm:Hold(dF)
dm.SubTabs=dF.Tabs
local function dG()
dm:_info(di,dm.ActiveSubTab.Description or dk)end
function dF.Opened(dH,dI)
if dI then
dI.Own.Scope.hidden=true end
dm.ActiveSubTab=dH
if not dH or dl.Scope.hidden then
return end
dv.CanvasPosition=Vector2.zero
dH.Own:Open()
dG()end
function dm:AddSubTab(...)
local dH,dI=Y(...),bx(i)
local dJ=dF:AddTab(dH.Name or"Tab",dH.Icon)
dI.Name,dI.Owner=di.."/"..dJ.Name,dm
dJ.Own,dJ.ParentTab,dJ.Sections,dJ.Description=dI,dm,{},dH.Description
function dI.Attach()
dJ.Columns.Parent,dJ.Scroller=dJ.Frame,dv
dJ.Frame.UIListLayout.Padding=am(0,aa.ColumnGap)end
de(dJ,function(dK,dL)
local dM={Name=dK,Title=dK,Box=dL}
dL.Within=dJ
dJ:Hold(dL)
ai(dJ.Sections,dM)
function dL.Relist()
if dL.Destroyed then
aC(dJ.Sections,dM)end end
return dM end)
function dJ:_select(dK)
dJ:Show()
dz(dK)end
local dK=dJ.Show
function dJ:Show()
dK()
if not dp()then
dm:Show()end end
function dJ:SetOrder(dL)
r(dF.Tabs,dJ,dL)
dF.Arrange()end
dJ:SetOrder(tonumber(dH.Order)or#dF.Tabs)
dJ:SetTooltip(dH.Tooltip)
if dF.ActiveTab==dJ then
dm.ActiveSubTab,dI.Scope.hidden=dJ,dl.Scope.hidden
if not dI.Scope.hidden then
dI:Schedule()end
if dH.Description then
dm:Mount(dG)end end
return dJ end elseif not dg then
de(dm,dE)end
dm.Mover=D(dm)
r(p,dm,tonumber(dh.Order)or#p+1)
j.Tabs=q()
e.Tabs[di]=dm
X()
if not j.ActiveTab then
j.ActiveTab=dm
dl.Scope.hidden=false
dl:Schedule()
t.Visible=i.Shape~="up"end
if i.Shape=="up"then
i.DressTab(dm)end
if i.Slim then
i.SlimTabs()end
I(false)
J(dm,true)
return dm end
function j:AddTab(...)
return df(nil,...)end
function j:AddKeyTab(...)
return df("Key",...)end
function j:AddCustomTab(...)
local dg=df("Custom",...)
return dg.Container,dg end
function j:ShowTabInfo(dg,dh)
if j.ActiveTab then
j.ActiveTab:_info(tostring(dg),dh)end end
function j:HideTabInfo()
local dg=j.ActiveTab
if dg then
dg:_info(dg.Name,dg.Description)end end
function i.SlimTabs()
i.EndTabDrag()
if v then
v.Visible=not i.Slim end
for dg,dh in ipairs(p)do
if dh.Open==i.Slim then
if dh.Open then
L(dh)elseif dh==j.ActiveTab and#dh.Sections>0 then
K(dh)end end
dh.Label.Visible=not i.Slim
dh.Chevron.Visible=not i.Flat and#dh.Sections>0
dh:SetTooltip(dh.Tooltip)end
I(false)end
function i.DressTab(dg)
local dh=i.Shape=="up"
local di,dj=dg.Button:FindFirstChild"Icon",dg.Label
dg.Button.Size=dh and ae(1,1)or d(1,0,0,aa.TabHeight)
if di then
di.Position=dh and d(.5,0,0,18)or d(0,aa.RailX,.5,0)end
bd[dj],dj.TextSize=nil,dh and 11 or 14
if not dh then
aV(dj)end
dj.TextXAlignment=dh and an.Center or an.Left
dj.Position=dh and b(1,34)or b(aa.IconX+aa.IconSize+12,0)
dj.Size=dh and d(1,-2,0,15)or d(1,-(aa.IconX+aa.IconSize+12+20),1,0)
if not dh then
dg.Entry.AnchorPoint=ab(.5,0)end end
function i.ArrangeColumns(dg)
local dh=dg.Columns
if not dh then
return end
local di,dj=i.Shape=="up",dh:FindFirstChildOfClass"UIListLayout"
if di and not dj then
a("UIListLayout",{Padding=am(0,aa.ColumnGap),SortOrder=Enum.SortOrder.LayoutOrder},dh)elseif dj and not di then
dj:Destroy()end
for dk,dl in ipairs{"Left","Right"}do
local dm=dh[dl]
if di then
dm.LayoutOrder=dk end
dm.Size=di and ae(1,0)or d(.5,-aa.ColumnGap/2,0,0)
dm.Position=di and d()or d(dk==1 and 0 or.5,dk==1 and 0 or aa.ColumnGap/2,0,0)end end
function i.PlaceTitle(dg)
local dh=aa.PagePadding+4+(i.TitleIndent or 0)
dg.PageTitle.Position=b(dh,0)
dg.PageTitle.Size=d(1,-(dh+aa.HeaderReserve),0,aa.PageHeaderHeight)end
function i.ArrangeTabs()
if o then
i.EndTabDrag()end
local dg=i.Shape=="up"
t.Visible=not dg and j.ActiveTab~=nil
if F then
F.Visible=dg end
for dh,di in ipairs(p)do
i.DressTab(di)
di.Mover:Fresh()
if rawget(di,"Columns")then
i.ArrangeColumns(di)end
for dj,dk in ipairs(di.SubTabs or{})do
if rawget(dk,"Columns")then
i.ArrangeColumns(dk)end end
if rawget(di,"PageTitle")then
i.PlaceTitle(di)end end
I(false)end
function j:GetTabOrder()
local dg={}
for dh,di in ipairs(p)do
dg[dh]=di.Name end
return dg end
function j:SetTabOrder(dg)
j.Ordered=true
j:_order(dg)end
function j:_order(dg)
if o then
return end
for dh=#dg,1,-1 do
for di,dj in ipairs(p)do
if dj.Name==dg[dh]then
aC(p,dj)
ai(p,1,dj)
break end end end
dd()end end
do
local i={Tuck={Length=62,Depth=9,Radius=5,Join=9},Rest={Length=104,Depth=40,Radius=15,Join=13},ListWidth=188,ListHead=44,ListFoot=42,ListRow=34,ListRadius=18,ListJoin=16,FloatHeight=42,Magnet=72,Catch=30,Pull=74,TuckAfter=4}
local j={Tuck={Length=66,Depth=11,Radius=6,Join=10},Rest={Length=110,Depth=44,Radius=16,Join=14},ListWidth=196,ListHead=46,ListFoot=38,ListRow=44,ListRadius=18,ListJoin=16,FloatHeight=46,Magnet=72,Catch=34,Pull=84,TuckAfter=4}
local k,l,m,n=a5,a_,bv,aQ
local o={"Top","Right","Bottom","Left"}
local p=aq
local q=.35
local r=.15
cU=function(s)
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
local H=bu(G,17,"ShadowTransparency",1)
local I=a("Frame",{Name="Body",BackgroundColor3=ao(1,1,1),BorderSizePixel=0,Size=ae(1,1),ZIndex=2},G)
local J=aG()
local K=al(I,z.Rest.Radius)
f(a("UIGradient",{Rotation=90},I),{Color=b3})
local L=bG(I,z.Rest.Radius,.8,3)
local M=f(a("UIStroke",{Transparency=bh()},I),{Color="Rim"})
local N={}
for O=1,2 do
N[O]=bJ(G,3)
N[O].size=0 end
local O=a("Frame",{Name="Clip",BackgroundTransparency=1,ClipsDescendants=true,Size=ae(1,1),ZIndex=4},G)
local P=a("Frame",{Name="Inner",BackgroundTransparency=1,Size=ae(1,1)},O)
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
local _,dd=if Z then av.StrengthColor(U)else g.Glyph,Z and 0 or.65
if W then
ac(Y.Frame,h.Leave,{BackgroundColor3=_,BackgroundTransparency=dd})else
Y.Frame.BackgroundColor3,Y.Frame.BackgroundTransparency=_,dd end end end
return S,function(W,X)
if W==U and not X then
return end
local Y=U~=nil and not X
U=W
V(Y)end end
local R=a("Frame",{Name="Face",BackgroundTransparency=1,AnchorPoint=ab(.5,.5),Position=ae(.5,.5),Size=ae(1,1),ZIndex=5},P)
local S=bL(R,5,28,28)
local T=f(a("ImageLabel",{Name="Icon",BackgroundTransparency=1,AnchorPoint=ab(.5,.5),Size=b(18,18),ScaleType=Enum.ScaleType.Fit,ZIndex=6},R),{ImageColor3=aF})
local U=f(t(R,{Name="Letter",Text="",TextSize=14,AnchorPoint=ab(.5,.5),Size=b(24,20),TextXAlignment=an.Center,ZIndex=6}),{TextColor3=aF})
local V=a("Frame",{Name="Stats",BackgroundTransparency=1,AnchorPoint=ab(.5,.5),Position=ae(.5,.5),Size=ae(1,1),ZIndex=5},R)
local W,X=Q(V)
local Y=f(t(V,{Name="Ping",Text="--",TextSize=13,AnchorPoint=ab(.5,.5),Size=b(36,16),TextXAlignment=an.Center,TextTruncate=Enum.TextTruncate.None,ZIndex=5}),{TextColor3="TextPrimary"})
local Z=f(t(R,{Name="Label",Text=y,TextSize=14,AnchorPoint=ab(0,.5),Position=d(0,45,.5,0),Size=d(1,-116,0,20),Visible=false,ZIndex=5}),{TextColor3="TextPrimary"})
local _,dd
local function de()
_=ah(180,math.ceil(aB(y,14,Enum.Font.GothamBold)/aR()*1.06)+4)
dd=45+_+14+11+8+34+8 end
de()
local df=a("Frame",{Name="Sliver",BackgroundTransparency=1,Position=ae(.5,.5),Visible=false,ZIndex=5},P)
local dg={}
local function dh(di,dj,dk)
dg[di]={Frame=dj,Scale=a("UIScale",{Scale=dk},dj),Small=dk,On=false,Token=0}end
dh("Full",R,0)
dh("Stats",V,0)
dh("Tuck",df,0)
local function di(dj,dk,dl)
local dm=dg[dj]
if not dm or dk==dm.On then
return end
dm.On=dk
dm.Token+=1
local dn=dm.Token
if not G.Visible then
ac(dm.Scale,h.Now,{Scale=dk and 1 or dm.Small})
dm.Frame.Visible=dk elseif not dk then
ac(dm.Scale,h.Press,{Scale=dm.Small})
at(h.Press.Time,function()
if dn==dm.Token then
dm.Frame.Visible=false end end)else
at(dl and h.Press.Time or 0,function()
if dn~=dm.Token then
return end
dm.Frame.Visible=true
ac(dm.Scale,h.Enter,{Scale=1})end)end end
local dj={}
for dk=1,3 do
dj[dk]=a("Frame",{AnchorPoint=ab(.5,.5),BorderSizePixel=0,Size=b(3,3),ZIndex=5},df)
al(dj[dk],1)end
local dk=a("TextButton",{Name="Hitbox",Text="",AutoButtonColor=false,BackgroundTransparency=1,ZIndex=6},G)
local function dl()
local dm=u.ActiveTab
local dn=dm and dm.IconImage
J(T,"Visible",dn~=nil)
J(U,"Visible",dn==nil)
if dn then
J(T,"Image",dn.Image)
J(T,"ImageRectOffset",dn.ImageRectOffset)
J(T,"ImageRectSize",dn.ImageRectSize)else
J(U,"Text",c.Initial(dm and dm.Name or y))end end
local dm
local function dn(dp)
local dq=av.Strength(av.Ping)
local dr=av.Ping and tostring(ag(av.Ping+.5))or"--"
if E.mode=="Tuck"then
if dq~=E.sliverShown or dp then
E.sliverShown=dq
for ds,dt in ipairs(dj)do
dt.BackgroundColor3=if ds<=ad(1,dq)then av.StrengthColor(dq)else g.Glyph
dt.BackgroundTransparency=ds<=ad(1,dq)and 0 or.6 end end
return end
X(dq,dp)
if Y.Text~=dr then
Y.Text=dr end
if dm and E.mode=="List"then
dm.Refresh(dq,dr,dp)end end
f(df,{BackgroundColor3=function()
task.defer(function()
if not e.Unloaded and G.Visible then
dn(true)end end)
return bg()end})
local dp,dq=ab(1,1),{0,0,0,0}
local function dr()
dp=F.AbsoluteSize
local ds,dt=s.ScreenGui.AbsolutePosition,F.AbsolutePosition
local du=dt+dp-(ds+s.ScreenGui.AbsoluteSize)
dq={ds.Y-dt.Y-10,du.X-10,du.Y-10,ds.X-dt.X-10}
for dv,dw in ipairs(dq)do
dq[dv]=ad(0,dw)end end
local function ds(dt)
return if dt%2==1 then dp.X else dp.Y end
local function dt(du)
if du==k then
return 0 end
if du==l then
return dp.X end
if du==m then
return dp.X+dp.Y end
return dp.X*2+dp.Y end
local function du()
return(dp.X+dp.Y)*2 end
local function dv(dw)
dw=dw%du()
for dx=n,l,-1 do
if dw>=dt(dx)then
return dx,dw-dt(dx)end end
return k,dw end
local function dw(dx)
local dy,dz=af(dx.X,0,dp.X),af(dx.Y,0,dp.Y)
local dA={dz,dp.X-dy,dp.Y-dz,dy}
local dB=k
for dC=2,4 do
if dA[dC]<dA[dB]then
dB=dC end end
local dC=({dy,dz,dp.X-dy,dp.Y-dz})[dB]
return dt(dB)+dC,dA[dB],dB end
local function dx(dy,dz)
local dA=du()
return dy+ag((dz-dy)/dA+.5)*dA end
local function dy(dz)
local dA,dB=dv(dz)
local dC=ds(dA)
local dD=z.Rest.Length/2+z.Rest.Join+12
local dE,dF=dD,dC-dD
if e.IsMobile then
if dA==l then
dF=ah(dF,dC*.56)end
if dA==n then
dE=ad(dE,dC*.44)end
if dA==m then
dE,dF=ad(dE,dC*.36),ah(dF,dC*.64)end end
if dE>dF then
dE,dF=dC/2,dC/2 end
return dz+af(dB,dE,dF)-dB end
local function dz(dA,dB,dC,dD)
if dA==k then
return dB,0,dC,dD end
if dA==l then
return dp.X-dD,dB,dp.X,dC end
if dA==m then
return dp.X-dC,dp.Y-dD,dp.X-dB,dp.Y end
return 0,dp.Y-dC,dD,dp.Y-dB end
local function dA(dB,dC,dD)
local dE,dF=dv(dB)
local dG=ds(dE)
local dH=dF+dC/2-dG
if dH<=0 then
dH=dF+dC/2
if dH>=dC then
return dz(dE,dF-dC/2,dF+dC/2,dD+dq[dE])end
dE=(dE-2)%4+1 end
local dI=af(dH/dC,0,1)
local dJ,dK=dD+(dC-dD)*(1-dI)^1.45,dD+(dC-dD)*dI^1.45
local dL=dE%4+1
local dM,dN=dJ+dq[dL],dK+dq[dE]
if dE==k then
return dp.X-dM,0,dp.X,dN end
if dE==l then
return dp.X-dN,dp.Y-dM,dp.X,dp.Y end
if dE==m then
return 0,dp.Y-dN,dM,dp.Y end
return 0,0,dN,dM end
local function dB()
local dC=ad(1,#u.Tabs)*z.ListRow
return ah(z.ListHead+dC+z.ListFoot,dp.Y-2*z.ListJoin-16)end
local dC={0,0,0,0}
local dD,dE={0,0,0,0},{0,0,0,0}
local dF,dG,dH=0,0,0
local function dI()
local dJ=E.mode
if dJ=="Window"then
local dK
dE[1],dE[2],dE[3],dE[4],dK=s.PillWindowRect(F)
dG,dH=e.CornerRadius*dK,0
return end
if not E.docked then
local dK,dL=dd,z.FloatHeight
if dJ=="List"then
dK,dL=z.ListWidth,dB()end
local dM=af(E.at.X,dK/2+6,ad(dK/2+6,dp.X-dK/2-6))
local dN=af(E.at.Y,dL/2+6,ad(dL/2+6,dp.Y-dL/2-6))
dE[1],dE[2],dE[3],dE[4]=dM-dK/2,dN-dL/2,dM+dK/2,dN+dL/2
dG,dH=dJ=="List"and z.ListRadius or z.Rest.Radius,0
return end
local dK,dL=dv(E.s)
if dJ=="List"then
local dM=dK%2==1
local dN,dO=dM and z.ListWidth or dB(),dM and dB()or z.ListWidth
local dP=dN/2
local dQ=ds(dK)
dL=af(dL,dP+z.ListJoin+4,ad(dP+z.ListJoin+4,dQ-dP-z.ListJoin-4))
dE[1],dE[2],dE[3],dE[4]=dz(dK,dL-dP,dL+dP,dO+dq[dK])
dG,dH=z.ListRadius,z.ListJoin
return end
local dM=dJ=="Tuck"and z.Tuck or z.Rest
local dN,dO=dM.Depth,dM.Length
if dJ=="Drag"then
dN+=af((E.pull or 0)*.42,0,26)elseif dJ=="Rest"then
dN+=(E.near and 4 or 0)-(E.press and 3 or 0)end
dE[1],dE[2],dE[3],dE[4]=dA(E.s,dO,dN)
local dP=ah(dL,ds(dK)-dL)
local dQ=dJ=="Drag"and af(1-dP/(dO*.55),0,1)or 0
E.corner=dQ>0
dG,dH=dM.Radius+(dN*.8-dM.Radius)*dQ,dM.Join+9*dQ end
local dJ
local dK
local function dL(dM)
dI()
local dN,dO,dP,dQ=dE[1],dE[2],dE[3],dE[4]
dM()
dI()
dC[1]+=dE[1]-dN
dC[2]+=dE[2]-dO
dC[3]+=dE[3]-dP
dC[4]+=dE[4]-dQ end
local dM=false
E.Whole=true
function E:Step(dN)
local dO=false
local dP,dQ=self.s-self.sGoal,dJ and au.Quick or self.glide or au.Glide
if aj(dP)>.3 or aj(self.sSpeed)>4 then
dL(function()
self.s,self.sSpeed=ak.Solve(self.s,self.sSpeed,self.sGoal,dQ,1,dN)end)
dO=true else
self.s,self.sSpeed=self.sGoal,0
dI()end
if self.corner~=dM then
dM=self.corner
self.Layout()end
local dR=self.mode=="Window"
for dS=1,4 do
local dT=dE[dS]-dC[dS]
if aj(dT)>.15 or aj(dD[dS])>3 then
local dU=if dS<=2 then dT<0 else dT>0
dC[dS],dD[dS]=ak.Solve(dC[dS],dD[dS],dE[dS],dU and not dR and au.Quick or au.Move,1,dN)
dO=true else
dC[dS],dD[dS]=dE[dS],0 end end
if aj(dG-dF)>.1 then
dF+=(dG-dF)*(1-math.exp(-18*dN))
dO=true else
dF=dG end
for dS,dT in ipairs(N)do
local dU=dT.want or 0
if aj(dU-dT.size)>.2 then
dT.size+=(dU-dT.size)*(1-math.exp(-26*dN))
dO=true else
dT.size=dU end end
return dO end
local function dN(dO,dP,dQ,dR,dS,dT,dU,dV,dW,dX,dY)
local dZ=dP*2+(dQ and 1 or 0)
if dO.key~=dZ then
dO.key,dO.size=dZ,0 end
local d_,d0,d1
if dP==k then
d_,d0,d1=dQ and dp.X-dT or dR,dQ and-dD[3]or dD[1],dU elseif dP==l then
d_,d0,d1=dQ and dp.Y-dU or dS,dQ and-dD[4]or dD[2],dp.X-dR elseif dP==m then
d_,d0,d1=dQ and dR or dp.X-dT,dQ and dD[1]or-dD[3],dp.Y-dS else
d_,d0,d1=dQ and dS or dp.Y-dU,dQ and dD[2]or-dD[4],dT end
dO.want=af(ah(dH+af(d0*.03,-5,16),d1-dV,d_),0,40)
if dH==0 then
dO.want=0 end
local d2=ag(ah(dO.size,ad(0,d_))+.5)
dO.Place(J,dP,dQ,d2,ad(dR,0)-dW,ad(dS,0)-dX,ah(dT,dp.X)-dW,ah(dU,dp.Y)-dX,dY)end
function E:Render()
local dO,dP,dQ,dR=ag(dC[1]+.5),ag(dC[2]+.5),ag(dC[3]+.5),ag(dC[4]+.5)
dQ,dR=ad(dQ,dO+4),ad(dR,dP+4)
local dS=self.docked and self.mode~="Window"
local dT={dS and dP<=1,dS and dQ>=dp.X-1,dS and dR>=dp.Y-1,dS and dO<=1}
local dU=ag(ah(dF,(dQ-dO)/2,(dR-dP)/2)+.5)
local dV=dU+1
local dW,dX=dT[n]and-dV or dO,dT[k]and-dV or dP
local dY,dZ=dT[l]and dp.X+dV or dQ,dT[m]and dp.Y+dV or dR
J(G,"Position",b(dW,dX))
J(G,"Size",b(dY-dW,dZ-dX))
J(K,"CornerRadius",am(0,dU))
J(L,"SliceScale",ad(dU,1)/aa.SliceBaseRadius)
local d_=af(dU*1.3,12,28)
J(H,"SliceScale",d_/aa.GlowRingInset)
J(H,"Size",d(1,d_*2,1,d_*2))
local d0,d1=(dT[n]and dV+dq[n]or 0),(dT[k]and dV+dq[k]or 0)
local d2,d3=(dT[l]and dV+dq[l]or 0),(dT[m]and dV+dq[m]or 0)
J(P,"Position",b(d0,d1))
J(P,"Size",d(1,-d0-d2,1,-d1-d3))
local d4={}
for d5=1,4 do
if dT[d5]then
d4[#d4+1]=d5 end end
if#d4==0 or#d4>2 then
for d5,d6 in ipairs(N)do
d6.want=0
J(d6.Clip,"Visible",false)
d6.key=nil end else
local d5,d6=d4[1],d4[2]or d4[1]
if d5==k and d6==n then
d5,d6=d6,d5 end
dN(N[1],d5,false,dO,dP,dQ,dR,dU,dW,dX,dZ-dX)
dN(N[2],d6,true,dO,dP,dQ,dR,dU,dW,dX,dZ-dX)end
if self.opening then
self.opening(dO,dP,dQ,dR)end
local d5=dK and self.mode~="Window"and aj(self.s-self.sGoal)<3 and aj(self.sSpeed)<40
for d6=1,4 do
d5=d5 and aj(dC[d6]-dE[d6])<2 end
if d5 then
local d6=dK
dK=nil
task.defer(d6)end end
local function dO()
ak.Wake(E)end
local dP,dQ
local function dR(dS)
if dS then
pcall(task.cancel,dS)end end
local function dS(dT,dU,dV)
if dT.Position==dU then
return end
if dV and G.Visible then
ac(dT,h.Hover,{Position=dU})else
ac(dT,h.Now,{Position=dU})
dT.Position=dU end end
local function dT()
local dU=E.mode
local dV,dW,dX=dU=="List",dU=="Tuck",not E.docked
local dY=dv(E.s)
local dZ=dX or dY%2==1
local d_=dU=="Drag"and not dX and E.corner
local d0=not dV and not dW and dU~="Window"
local d1,d2=dg.Full.On,dg.Stats.On
local d3=d1 or dg.Tuck.On or dg.List~=nil and dg.List.On
if dW then
for d4,d5 in ipairs(dj)do
J(d5,"Position",d(.5,dZ and(d4-2)*7 or 0,.5,dZ and 0 or(d4-2)*7))end elseif d0 then
J(Z,"Visible",dX)
dl()
local d4,d5,d6
local d7=(z.Rest.Depth-z.Rest.Length)/2
if d_ then
d4=ae(.5,.5)elseif dX then
d4,d5,d6=d(0,z.FloatHeight/2,.5,0),d(1,-56,.5,0),d(1,-26,.5,0)elseif dZ then
d4,d5,d6=d(.5,d7,.5,0),d(.5,1,.5,0),d(.5,29,.5,0)else
d4,d5,d6=d(.5,0,.5,d7),d(.5,0,.5,5),d(.5,0,.5,29)end
for d8,d9 in ipairs{S,T,U}do
dS(d9,d4,d1)end
if d5 then
dS(W,d5,d1 and d2)
dS(Y,d6,d1 and d2)end
di("Stats",not d_)end
di("Full",d0,d3)
di("Tuck",dW,d3)
di("List",dV,d3)
local d4=dW and(e.IsMobile and 34 or 6)or 0
J(dk,"Position",b(-d4,-d4))
J(dk,"Size",d(1,d4*2,1,d4*2))
J(dk,"Visible",not dV and dU~="Window")
av.CountFrames("pill",dV)end
E.Layout=dT
local dU
local function dV()
dR(dP)
dP=at(z.TuckAfter,function()
if not e.Unloaded and E.mode=="Rest"and E.docked and not E.press and not E.near then
dU"Tuck"end end)end
dU=function(dW)
E.mode=dW
dT()
dn(true)
if dW=="Rest"then
dV()end
if dm and dW~="List"then
dm.Watch(false)end
dO()end
E.SetMode=dU
local dW
local function dX(dY)
return ab(dY.X,dY.Y)-F.AbsolutePosition end
local function dY()
local dZ=a("Frame",{Name="List",BackgroundTransparency=1,Visible=false,ZIndex=6},P)
local d_=a("TextButton",{Name="Head",Text="",AutoButtonColor=false,BackgroundTransparency=1,Size=d(1,0,0,z.ListHead),ZIndex=6},dZ)
local d0=f(t(d_,{Text=y,TextSize=14,Position=b(18,2),Size=d(1,-52,1,0),ZIndex=7}),{TextColor3="TextPrimary"})
local d1,d2=cK(d_,7)
d1.Position=d(1,-22,.5,1)
for d3,d4 in ipairs(d2)do
f(d4,{BackgroundColor3="TextMuted"})end
local d3=a("ScrollingFrame",{Name="Rows",BackgroundTransparency=1,BorderSizePixel=0,ScrollBarThickness=0,ScrollingDirection=Enum.ScrollingDirection.Y,Position=b(0,z.ListHead),Size=d(1,0,1,-z.ListHead-z.ListFoot),CanvasSize=d(),ZIndex=6},dZ)
local d4=a("Frame",{Name="Foot",BackgroundTransparency=1,AnchorPoint=ab(0,1),Position=d(0,0,1,-4),Size=d(1,0,0,26),ZIndex=6},dZ)
f(a("Frame",{Name="Line",Position=b(18,-5),Size=d(1,-36,0,1),BackgroundTransparency=.86,BorderSizePixel=0,ZIndex=6},d4),{BackgroundColor3="Rim"})
local d5,d6=Q(d4)
d5.Position=d(0,23,.5,0)
local function d7(d8,d9,ea,eb,ec)
return f(t(d4,{TextSize=12,FontFace=ec,AnchorPoint=ab(d9,0),Position=d8,Size=d(0,56,1,0),TextXAlignment=ea,TextTruncate=Enum.TextTruncate.None,ZIndex=7}),{TextColor3=eb})end
local d8=d7(b(35,0),0,an.Left,"TextPrimary",bb)
local d9=d7(d(.5,14,0,0),.5,an.Center,"TextSecondary",as)
local ea=d7(d(1,-18,0,0),1,an.Right,"TextSecondary",as)
local eb={Frame=dZ,Title=d0}
function eb.Refresh(ec,ed,ee)
d6(ec,ee)
local ef=av.Clock(os.clock()-av.SessionStart):gsub("^00:","")
for eg,eh in pairs{[d8]=ed.." ms",[d9]=(av.Fps>0 and av.Fps or"--").." fps",[ea]=ef}do
if eg.Text~=eh then
eg.Text=eh end end end
local ec={}
function eb.Fill()
for ed,ee in ipairs(u.Tabs)do
local ef=ec[ee]
if not ef then
ef={}
ef.Button=a("TextButton",{Name="Tab_"..ee.Name,Text="",AutoButtonColor=false,BackgroundTransparency=1,Size=d(1,0,0,z.ListRow),ZIndex=6},d3)
ef.Plate=f(a("Frame",{Position=b(9,1),Size=d(1,-18,1,-3),BorderSizePixel=0,BackgroundTransparency=1,ZIndex=6},ef.Button),{BackgroundColor3="LensTint"})
al(ef.Plate,9)
ef.Tile=bL(ef.Button,6,24,24,7)
ef.Tile.Position=d(0,27,.5,0)
ef.Open=bj(ef.Plate,9,6,true)
local eg=function()
return u.ActiveTab==ee and aF()or g.TextSecondary end
if ee.IconImage then
ef.Glyph=f(a("ImageLabel",{AnchorPoint=ab(.5,.5),Position=d(0,27,.5,0),Size=b(17,17),BackgroundTransparency=1,Image=ee.IconImage.Image,ImageRectOffset=ee.IconImage.ImageRectOffset,ImageRectSize=ee.IconImage.ImageRectSize,ScaleType=Enum.ScaleType.Fit,ZIndex=7},ef.Button),{ImageColor3=eg})else
ef.Mark=f(a("Frame",{AnchorPoint=ab(.5,.5),Position=d(0,27,.5,0),Size=b(22,22),BackgroundTransparency=.9,BorderSizePixel=0,ZIndex=6},ef.Button),{BackgroundColor3="LensTint"})
al(ef.Mark,7)
ef.Glyph=f(t(ef.Button,{Text=c.Initial(ee.Name),TextSize=12,AnchorPoint=ab(.5,.5),Position=d(0,27,.5,0),Size=b(20,20),TextXAlignment=an.Center,ZIndex=7}),{TextColor3=eg})end
ef.Label=f(t(ef.Button,{Text=ee.Name,FontFace=as,TextSize=e.IsMobile and 15 or 13,Position=b(47,0),Size=d(1,-63,1,0),ZIndex=7}),{FontFace=function()
return u.ActiveTab==ee and ax.Bold or ax.Medium end,TextColor3=function()
return u.ActiveTab==ee and g.TextPrimary or g.TextSecondary end})
function ef.Light(eh)
if eh then
ar"Hover"end
if u.ActiveTab==ee then
return end
ac(ef.Plate,eh and h.Hover or h.Leave,{BackgroundTransparency=eh and.92 or 1})end
ef.Button.MouseEnter:Connect(function()
if not dJ then
ef.Light(true)end end)
ef.Button.MouseLeave:Connect(function()
if not dJ then
ef.Light(false)end end)
function ef.Pick()
ee:Show()
e:Toggle(true)end
ef.Button.MouseButton1Click:Connect(ef.Pick)
ec[ee]=ef end
local eg=u.ActiveTab==ee
ef.Button.Position=b(0,(ed-1)*z.ListRow)
ef.Plate.BackgroundTransparency=1
ef.Open.Visible,ef.Tile.Visible=eg,eg
if ef.Mark then
ef.Mark.Visible=not eg end
ef.Label.FontFace=eg and ax.Bold or ax.Medium
ef.Label.TextColor3=eg and g.TextPrimary or g.TextSecondary
ef.Glyph[ee.IconImage and"ImageColor3"or"TextColor3"]=eg and aF()or g.TextSecondary end
for ed,ee in pairs(ec)do
if not table.find(u.Tabs,ed)then
ee.Button:Destroy()
ec[ed]=nil end end
d3.CanvasSize=b(0,#u.Tabs*z.ListRow)end
d_.InputBegan:Connect(function(ed)
dW(ed)end)
d4.InputBegan:Connect(function(ed)
dW(ed)end)
d_.MouseButton1Click:Connect(function()
if not E.carried then
e:Toggle(true)end end)
local ed
function eb.Point(ee)
local ef=ee+F.AbsolutePosition-d3.AbsolutePosition
local eg=ef.X>0 and ef.Y>0 and ef.X<d3.AbsoluteSize.X and ef.Y<d3.AbsoluteSize.Y
local eh=eg and u.Tabs[ag((ef.Y+d3.CanvasPosition.Y)/z.ListRow)+1]
local ei=eh and ec[eh]or nil
if ei==ed then
return end
if ed then
ed.Light(false)end
if ei then
ei.Light(true)end
ed=ei end
function eb.LetGo()
local ee=ed
if ee then
ee.Light(false)
ed=nil
ee.Pick()end end
local ee
function eb.Watch(ef)
if ee then
ee:Disconnect()end
ee=ef and aH.InputBegan:Connect(function(eg)
if not aI(eg)and eg.UserInputType~=Enum.UserInputType.MouseButton2 or dJ or E.mode~="List"then
return end
local eh=dX(eg.Position)
if eh.X<dE[1]or eh.X>dE[3]or eh.Y<dE[2]or eh.Y>dE[4]then
dU"Rest"end end)or nil end
return eb end
function E.OpenList()
if E.mode=="List"or E.mode=="Window"or E.mode=="Hidden"then
return end
if not dm then
dm=dY()
dh("List",dm.Frame,.94)end
dm.Fill()
local dZ=dv(E.s)
local d_=dm.Frame
d_.Size=b(z.ListWidth,dB())
local d0=not E.docked or dZ%2==1
d_.AnchorPoint=ab(if dZ==n and E.docked then 1 elseif d0 then.5 else 0,if dZ==k and E.docked then 1 elseif d0 and E.docked then 0 else.5)
d_.Position=ae(d_.AnchorPoint.X,d_.AnchorPoint.Y)
dR(dP)
E.near,dK=false,nil
ar"Open"
dU"List"
task.defer(function()
if E.mode=="List"then
dm.Watch(true)end end)end
local function dZ()
return ab((dC[1]+dC[3])/2,(dC[2]+dC[4])/2)end
local function d_()
local d0,d1=dv(E.sGoal)
az.Pill=if E.docked then string.format("%s:%.4f",o[d0],d1/ds(d0))else string.format("Float:%.4f:%.4f",E.at.X/dp.X,E.at.Y/dp.Y)
bk()end
local d0={ab(1,0),ab(0,1),ab(-1,0),ab(0,-1)}
local function d1(d2,d3)
E.docked,E.pull,E.sSpeed=d2,0,0
if d2 then
E.s,E.sGoal=d3,d3 end
ar"Tick"
dU"Drag"end
local function d2(d3)
if E.docked then
local d4,d5,d6=dw(d3)
if d5-z.Rest.Depth/2>z.Pull then
E.at=d3-dJ.grab
d1(false)
return end
local d7=dx(d4-dJ.lead,E.s)
local d8=dJ.side~=d6
dJ.side=d6
dL(function()
E.pull=ad(0,d5-z.Rest.Depth/2)
if not d8 then
E.s+=d7-E.sGoal end
E.sGoal=d7 end)else
if dJ.side then
dL(function()
E.at=d3-dJ.grab end)else
E.at=d3-dJ.grab end
dJ.side=dJ.side or k
local d4,d5,d6=dw(d3)
if d5<z.Catch then
dJ.lead,dJ.side=0,d6
d1(true,d4)
return end end
dO()end
local function d3(d4)
if E.docked then
dL(function()
E.pull=0 end)
local d5=d0[dv(E.s)]:Dot(d4)
local d6=dy(E.s+af(d5*r,-520,520))
local d7=d6-E.s
E.glide=au.Glide
E.sSpeed,E.sGoal=0,d6
if d7*d5>0 then
local d8=af(aj(d5/d7),1/r,math.sqrt(au.Move))
E.glide,E.sSpeed=d8*d8,af(d5,-aj(d8*d7),aj(d8*d7))end
ar"ToggleOff"else
local d5=d4*r
if d5.Magnitude>260 then
d5=d5.Unit*260 end
E.at+=d5
dI()
E.at=ab((dE[1]+dE[3])/2,(dE[2]+dE[4])/2)
for d6=1,4 do
dD[d6]=d6%2==1 and d4.X or d4.Y end
local d6={dE[2],dp.X-dE[3],dp.Y-dE[4],dE[1]}
local d7=k
for d8=2,4 do
if d6[d8]<d6[d7]then
d7=d8 end end
if d6[d7]<z.Magnet then
local d8=({E.at.X,E.at.Y,dp.X-E.at.X,dp.Y-E.at.Y})[d7]
d1(true,dy(dt(d7)+af(d8,1,ds(d7)-1)))end end
d_()
dT()
dK=function()
if E.mode=="Drag"and not dJ then
dU"Rest"end end
dO()end
dW=function(d4)
if dJ or E.mode=="Window"or E.mode=="Hidden"then
return end
local d5=E.mode=="List"
if d4.UserInputType==Enum.UserInputType.MouseButton2 and not d5 then
return E.OpenList()end
if not aI(d4)then
return end
local d6=d4.UserInputType==Enum.UserInputType.Touch
local d7=dX(d4.Position)
dJ={moved=false}
local d8=dJ
E.press,E.carried=dJ,false
E.sGoal,E.sSpeed=E.s,0
dO()
dR(dQ)
if not d5 then
dQ=at(q,function()
if dJ~=d8 or d8.moved or e.Unloaded then
return end
E.OpenList()
d8.list=E.mode=="List"end)end
aL(d4,function(d9)
if dJ~=d8 or E.mode=="Window"or E.mode=="Hidden"then
return end
local ea=dX(d9)
if d8.list then
d8.moved=d8.moved or(ea-d7).Magnitude>10
if d8.moved then
dm.Point(ea)end
return end
if not d8.moved then
if(ea-d7).Magnitude<(d6 and 10 or aa.TapSlop)then
return end
d8.moved,E.carried=true,true
d8.grab,d8.lead=d7-dZ(),dx((dw(d7)),E.s)-E.s
if d5 then
d8.grab,d8.lead=Vector2.zero,0 end
dU"Drag"end
d2(ea)end,function(d9,ea)
if dJ~=d8 then
return end
dJ,E.press=nil,nil
if e.Unloaded or E.mode=="Window"or E.mode=="Hidden"then
return end
if d8.list then
if not ea then
dm.LetGo()end elseif d8.moved then
d3(d9)else
dO()
if ea and E.mode=="Drag"then
d3(Vector2.zero)elseif not d5 and not ea then
e:Toggle(true)end end end)end
dk.InputBegan:Connect(dW)
dk.MouseEnter:Connect(function()
if aH:GetLastInputType()==Enum.UserInputType.Touch then
return end
E.near=true
if E.mode=="Tuck"then
dU"Rest"else
dO()end end)
dk.MouseLeave:Connect(function()
if not E.near then
return end
E.near=false
dO()
if E.mode=="Rest"then
dV()end end)
av.OnTick(function()
if G.Visible and E.mode~="Window"and E.mode~="Drag"then
dn()end end)
local d4={}
local function d5(d6,d7)
for d8,d9 in ipairs(d4)do
d9:Cancel()end
table.clear(d4)
for d8,d9 in ipairs{{I,"BackgroundTransparency",0},{M,"Transparency",bh()},{L,"ImageTransparency",.8},{H,"ImageTransparency",g.ShadowTransparency}}do
local ea=1-(1-d9[3])*d6
if d7 then
ai(d4,ac(d9[1],d7,{[d9[2]]=ea}))else
d9[1][d9[2]]=ea end end end
local function d6()
dI()
for d7=1,4 do
dC[d7],dD[d7]=dE[d7],0 end
dF=dG
E:Render()end
local function d7()
dr()
local d8,d9,ea=tostring(az.Pill):match"^(%a+):([%d%.]+):?([%d%.]*)$"
d9,ea=tonumber(d9),tonumber(ea)
if d8=="Float"and d9 and ea then
E.docked,E.at=false,ab(af(d9,0,1)*dp.X,af(ea,0,1)*dp.Y)
E.s=dt(l)+dp.Y/2 else
local eb=table.find(o,d8)or(e.IsMobile and x.MobileButtonsSide=="Left"and n or l)
local ec=table.find(o,d8)and d9 or(e.IsMobile and.38 or.46)
E.docked=true
E.s=dy(dt(eb)+af(ec,.01,.99)*ds(eb))end
E.sGoal,E.sSpeed=E.s,0 end
function E:Cling(d8,d9)
dr()
local ea=d8==l and d9 or dp.Y-d9
self.docked=true
self.s=dy(dt(d8)+af(ea,1,dp.Y-1))
self.sGoal,self.sSpeed=self.s,0
d_()end
function E:Pour(d8)
dr()
de()
self.opening=nil
if self.mode=="Hidden"then
self.mode="Window"
dT()
d6()
d5(0)
G.Visible=true end
d5(1,h.Press)
at(h.Press.Time,d8)end
function E:Shrink()
d5(1)
dU"Drag"
dK=function()
if self.mode=="Drag"and not dJ then
dU"Rest"end end end
function E:Grow(d8)
dr()
dU"Window"
dI()
local d9=dE[3]-dE[1]
self.opening=function(ea,eb,ec)
if ec-ea<d9*.8 then
return end
self.opening=nil
d8()
d5(0,h.Hover)
local ed=B
at(h.Hover.Time,function()
if ed~=B or self.mode~="Window"then
return end
self:Hide()end)end end
function E:Hide()
dR(dP)
dR(dQ)
if dm then
dm.Watch(false)end
av.CountFrames("pill",false)
G.Visible=false
self.mode,self.opening,dK,self.near="Hidden",nil,nil,false end
function E:Beside(d8,d9)
return dv(self.sGoal)==d8 and dE[4]>dp.Y-d9 end
function E:Retitle()
Z.Text=y
if dm then
dm.Title.Text=y end
de()
if self.mode~="Hidden"then
dT()
dO()end end
function E:Refit()
local d8,d9=dv(self.sGoal)
local ea=d9/ad(1,ds(d8))
local eb,ec=self.at and self.at.X/dp.X,self.at and self.at.Y/dp.Y
dr()
self.s=dy(dt(d8)+ea*ds(d8))
self.sGoal,self.sSpeed=self.s,0
if self.at then
self.at=ab(eb*dp.X,ec*dp.Y)end
if self.mode=="List"then
dU"Rest"end
if self.mode~="Hidden"then
d6()end end
e:OnUnload(function()
dR(dP)
dR(dQ)
if dm then
dm.Watch(false)end
F:Destroy()end)
s.ScreenGui:GetPropertyChangedSignal"DisplayOrder":Connect(function()
F.DisplayOrder=s.ScreenGui.DisplayOrder+1 end)
bE(F)
d7()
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
local H,I,J=v.Position,v.Size,bA.CurrentCamera and bA.CurrentCamera.ViewportSize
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
cV=function(n,o)
local p=n.Window
local function q(r)
local s
while true do
if not r.Visible or r.Tabbox and not r.Tabbox.Visible then
return nil end
if r.Type=="Settings"then
s=r.Parent end
if not r.Within then
return r,s end
r=r.Within end end
local function r(s)
local t=s.Host.Owner
return table.find(p.Tabs,t)and t end
local function s(t,u,v)
if p.ActiveTab~=t then
t:Show()end
local w=u
while w do
if w.Tabbox then
w:Show()end
if w.SetCollapsed then
w:SetCollapsed(false,true)end
w=w.Within end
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
ai(w,{Name=C,Path=z,Rank=G*10+A,Index=#w,Go=B})end
for y,z in ipairs(p.Tabs)do
x(z.Name,"Tab",0,function()
s(z)end)
local function A(B,C)
for D,E in ipairs(B.Sections)do
if not E.Box.Tabs and E.Box.Visible then
x(E.Title,C,1,function()
s(z,E.Box)end)end end end
A(z,z.Name)
for B,C in ipairs(z.SubTabs or{})do
if C.Visible then
x(C.Name,z.Name,0,function()
C:Show()end)
A(C,z.Name.."  /  "..C.Name)end end end
for y,z in ipairs(n.Found)do
local A,B,C=z[1],q(z[2])
local D,E=B and r(B),z[2]
if D and A.Text and A.Text~=""and A.Visible~=false then
x(A.Text,D.Name..(B.Name and B~=D and"  /  "..B.Name or""),2,function()
s(D,E,function()
return(C or A).Holder end)end)end end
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
bi(w,12,40)
n:PlacePopup(w,o,8,v)
local x=aA(w,"search",nil,15,3)
if x then
x.Position=b(22,j/2)
f(x,{ImageColor3="TextMuted"})end
f(a("Frame",{Position=b(10,j),Size=d(1,-20,0,1),BackgroundTransparency=.82,BorderSizePixel=0,ZIndex=3},w),{BackgroundColor3="Rim"})
local y=f(a("TextBox",{Name="Search",BackgroundTransparency=1,Position=b(38,0),Size=d(1,-50,0,j),Text="",PlaceholderText="Search the menu",TextSize=14,TextXAlignment=an.Left,ClearTextOnFocus=false,ZIndex=3},w),{TextColor3="TextPrimary",PlaceholderColor3="TextMuted",FontFace=aW.Medium.FontFace})
aV(y)
local z=a("ScrollingFrame",{Name="Results",BackgroundTransparency=1,BorderSizePixel=0,Position=b(0,j+5),Size=d(1,0,1,-j-9),CanvasSize=d(),ScrollBarThickness=2,ScrollingDirection=Enum.ScrollingDirection.Y,ZIndex=2},w)
f(z,{ScrollBarImageColor3="Accent"})
local A=f(aq(z,{FontFace=as,TextSize=13,TextXAlignment=an.Center,Size=d(1,0,0,k),ZIndex=3}),{TextColor3="TextMuted"})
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
G.Name=f(aq(G.Button,{FontFace=as,TextSize=13,Position=b(10,4),Size=b(i-34,16),ZIndex=4}),{TextColor3="TextPrimary"})
G.Path=f(aq(G.Button,{FontFace=as,TextSize=11,Position=b(10,20),Size=b(i-34,14),ZIndex=4}),{TextColor3="TextMuted"})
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
local G=ah(#C,m)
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
local k=i-j*2
function c.Answer(l,m,n,o,p)
local q=o and 1 or n=="LensTint"and.84 or.1
local r=f(a("TextButton",{Name="Answer",Text=tostring(m),AutoButtonColor=false,BorderSizePixel=0,BackgroundTransparency=q,TextSize=13,TextTruncate=Enum.TextTruncate.AtEnd,ZIndex=3},l),{BackgroundColor3=n,FontFace=aW.Bold.FontFace,TextColor3=function()
return if n=="Accent"then aF()elseif n=="Danger"then(c.Luminance(g.Danger)>.45 and g.Ink or ao(1,1,1))else g.TextPrimary end})
al(r,9)
aV(r)
r.MouseEnter:Connect(function()
ac(r,h.Hover,{BackgroundTransparency=q-(p and p.Off and 0 or.08)})end)
r.MouseLeave:Connect(function()
ac(r,h.Leave,{BackgroundTransparency=q})end)
return r end
cv=function(l)
local m=l.Window
function l:Ask(n,o,p)
local q,r,s,t={},true,0,nil
local u=self.Level
local v=a("Frame",{Name="Dialog",Size=b(i,0),ClipsDescendants=true})
bi(v,14,40)
local function w()
return n.TitleColor or g.TextPrimary end
local x=n.Icon and aA(v,n.Icon,nil,18,3)
local y=x and 26 or 0
if x then
x.Position=b(j+9,j+10)
f(x,{ImageColor3=w})end
local z=f(aq(v,{Name="Title",Text=tostring(n.Title or"Are you sure?"),TextSize=15,Position=b(j+y,j),Size=b(k-y,20),ZIndex=3}),{TextColor3=w})
local A=f(aq(v,{Name="Description",Text=tostring(n.Description or n.Text or""),FontFace=as,TextSize=13,RichText=true,TextWrapped=true,TextTruncate=Enum.TextTruncate.None,TextYAlignment=Enum.TextYAlignment.Top,Position=b(j,j+26),ZIndex=3}),{TextColor3=function()
return n.DescriptionColor or g.TextSecondary end})
local function B()
local C=0
if A.Text~=""then
C=math.ceil(bV:GetTextSize(A.Text,13*aR(),Enum.Font.GothamMedium,ab(k/ax.Room/1.05,2000)).Y*1.04)+4 end
A.Size=b(k,C)
table.sort(q,function(D,E)
return D.Order<E.Order end)
local D,E=(k-8*(#q-1))/ad(1,#q),j+20+(C>0 and C+6 or 0)
for F,G in ipairs(q)do
G.Button.Position,G.Button.Size=b(j+(F-1)*(D+8),E+16),b(D,32)end
s=E+(#q>0 and 48 or 0)+j
if t then
t.Fit(s,ag(ad(8,(l.Holder.Size.Y.Offset-s)/2)))end end
local C={}
local function D(E,F)
for G,H in ipairs(q)do
if H.Key==E then
return F(H)end end end
function C:Dismiss()
if r then
l:ClosePopup(u)end end
function C:SetTitle(E)
z.Text=E end
function C:SetDescription(E)
A.Text=E
B()end
function C:RemoveFooterButton(E)
D(E,function(F)
F.Button:Destroy()
aC(q,F)
B()end)end
function C:SetButtonDisabled(E,F)
D(E,function(G)
G.Off=F
ac(G.Button,h.Hover,{TextTransparency=F and.55 or 0})end)end
function C:SetButtonOrder(E,F)
D(E,function(G)
G.Order=F
B()end)end
function C:AddFooterButton(E,F)
C:RemoveFooterButton(E)
local G,H=F.Variant,F.WaitTime or 0
local I=if G=="Destructive"then"Danger"elseif G=="Ghost"or G=="Secondary"then"LensTint"else"Accent"
local J={Key=E,Order=F.Order or 0}
local K=c.Answer(t and v.Inner or v,F.Title or E,I,G=="Ghost",J)
J.Button=K
ai(q,J)
K.MouseButton1Click:Connect(function()
if J.Off then
return end
ar"Press"
e:SafeCallback(F.Callback,C)
if n.AutoDismiss~=false then
C:Dismiss()end end)
if H>0 then
C:SetButtonDisabled(E,true)
at(H,function()
if r then
C:SetButtonDisabled(E,false)end end)end
B()end
if n.FooterButtons then
for E,F in pairs(n.FooterButtons)do
C:AddFooterButton(F.Id or E,F)end else
for E,F in ipairs(n.Buttons or p and not n.Func and{}or{"Cancel",{Text="OK",Func=n.Func,Primary=true}})do
if typeof(F)=="string"then
F={Text=F}end
C:AddFooterButton(E,{Title=F.Text or F[1]or"OK",Variant=F.Risky and"Destructive"or F.Primary and"Primary"or"Secondary",Order=E,Callback=function()
C:Dismiss()
e:SafeCallback(F.Func or F.Callback)end})end end
B()
local E=o
if E then
l:PlacePopup(v,E,8,s)else
local F=l.Holder.Size
v.Position=b(ag((F.X.Offset-i)/2),ag(ad(8,(F.Y.Offset-s)/2)))
E=a("Frame",{Name="Middle",BackgroundTransparency=1,AnchorPoint=ab(.5,.5),Position=d(.5,0,0,v.Position.Y.Offset+s/2),Size=b(80,2)},l.Holder)end
t=h.Pour(l,v,E,i,s,true)
local F=a("TextButton",{Name="Shade",Text="",AutoButtonColor=false,BackgroundColor3=ao(),BackgroundTransparency=1,BorderSizePixel=0,Size=ae(1,1),ZIndex=0},t.Shell)
al(F,e.CornerRadius)
ac(F,h.Enter,{BackgroundTransparency=.55})
local G=n.Dismissable==false or n.OutsideClickDismiss==false
F.MouseButton1Click:Connect(function()
if not G then
C:Dismiss()end end)
ar"Open"
l:OpenPopup(t.Shell,function()
r,C.Destroyed=false,true
e.ActiveDialog=nil
if p then
e.Dialogues[p]=nil end
if E~=o then
at(h.Move.Time,function()
E:Destroy()end)end
ac(F,h.Exit,{BackgroundTransparency=1})
t.Close()end,G,u)
e.ActiveDialog=C
if p then
e.Dialogues[p]=C end
return C end
function m:AddDialog(n,o)
if not e.Toggled then
e:Toggle(true)end
if typeof(n)=="table"then
return l:Ask(n)end
return l:Ask(o or{},nil,n)end end end
do
local i,j,k=48,16,220
local l={FontFace=as,TextWrapped=true,TextTruncate=Enum.TextTruncate.None,AutomaticSize=Enum.AutomaticSize.Y,Size=ae(1,0)}
local m={Primary="Accent",Destructive="Danger"}
local n={Title="FishyUI",IconSize=b(30,30),LoadingIconTweenTime=1,CurrentStep=0,TotalSteps=10,ShowSidebar=false,AutoResizeHeight=false,AlwaysOnTop=true,WindowWidth=450,WindowHeight=275,ContentWidth=450,SidebarWidth=250,IsError=false,Destroyed=false}
function e:CreateLoading(o)
if self.ActiveLoading then
warn"[FishyUI] there is a loading screen already"
return self.ActiveLoading end
cW(self)
local p=aP(n,o)
p.BaseWindowHeight,p.WindowErrorHeight=p.WindowHeight,p.WindowHeight
local q={Info=p,Window={}}
local r,s,t,u=cX(q,"Loading",c.Current.set.WindowCorner or self.CornerRadius,p.AlwaysOnTop)
p.ScreenGui=r
s.Position,s.Visible,u.Active,t.Scale=ae(.5,.5),true,true,.9
cv(q)
local function v(w,x,y)
return a("Frame",{Name=w,BackgroundTransparency=1,LayoutOrder=y,ZIndex=3},x)end
local function w(x,y,z,A)
local B=bS(y)
return B and e:CreateIcon(B,{AnchorPoint=ab(.5,.5),Position=ae(.5,.5),Size=z,ImageColor3=function()
return A or B.IconName and g.Accent or ao(1,1,1)end},false,x)end
local x,y=v("TopBar",u),j
x.Active=true
x.InputBegan:Connect(function(z)
if not aI(z)then
return end
local A,B=z.Position,s.Position
aL(z,function(C)
s.Position=B+b(C.X-A.X,C.Y-A.Y)end)end)
local z=w(x,p.Icon,p.IconSize)
if z then
local A=p.IconSize.X.Offset
z.Position,y=d(0,j+A/2,.5,0),j+A+10 end
f(aq(x,{Text=p.Title,TextSize=16,Position=b(y,0),Size=d(1,-y-j,1,0)}),{TextColor3="TextPrimary"})
f(a("Frame",{Position=d(0,j,1,0),Size=d(1,-j*2,0,1),BackgroundTransparency=.82,BorderSizePixel=0},x),{BackgroundColor3="Rim"})
local function A(B,C,D)
local E=v("Page",u)
E.Position=b(j,B)
return E,aT(E,C),function(F,G,H,I)
return f(aq(E,aP(l,{LayoutOrder=F,TextSize=G,TextXAlignment=D,FontFace=I or as})),{TextColor3=H})end end
local B,C,D=A(i,12,an.Center)
C.VerticalAlignment=Enum.VerticalAlignment.Center
local E=v("IconHolder",B,1)
E.Size=b(64,64)
local F,G=D(2,16,"TextPrimary",bb),D(3,13,"TextSecondary")
F.Visible,G.Visible=false,false
local H,I=v("Steps",B,4),aG()
local J,K=c.Bar(H,1,"TextMuted",I),c.Bar(H,2,"Accent",I)
local L=D(5,12,"TextMuted")
local M,N,O=A(i+j,8,an.Left)
M.Visible=false
O(1,16,"Danger",bb).Text="Error"
local P,Q=O(2,13,"TextSecondary"),v("Buttons",M,3)
Q.Size,Q.AutomaticSize=ae(1,0),Enum.AutomaticSize.Y
local R
local function S()
if R then
R:Cancel()end
E:ClearAllChildren()
local T=p.LoadingIconColor
local U=w(E,p.LoadingIcon,ae(1,1),T)
if not U then
local V=a("Frame",{BackgroundTransparency=1,Position=b(10,10),Size=b(44,44)},E)
a("UICorner",{CornerRadius=am(.5,0)},V)
U=a("UIGradient",{Transparency=aO(0,0,.35,.1,.8,.85,1,.9)},f(a("UIStroke",{Thickness=4},V),{Color=function()
return T or g.Accent end}))end
local V=p.LoadingIconTweenTime
R=V>0 and ac(U,TweenInfo.new(V,Enum.EasingStyle.Linear,Enum.EasingDirection.Out,-1),{Rotation=360})end
c.Setters(p,{"LoadingIcon","LoadingIconColor","LoadingIconTweenTime"},S)
S()
local T=v("SideBar",u)
T.Visible=false
local U=a("Frame",{Position=b(0,8),Size=d(1,-8,1,-16)},T)
bK(U,10)
local V=f(a("ScrollingFrame",{BackgroundTransparency=1,BorderSizePixel=0,Size=ae(1,1),CanvasSize=d(),AutomaticCanvasSize=Enum.AutomaticSize.Y,ScrollBarThickness=2},U),{ScrollBarImageColor3="Rim"})
local W=am(0,12)
a("UIPadding",{PaddingTop=W,PaddingBottom=W,PaddingLeft=W,PaddingRight=W},V)
aT(V,aa.ElementGap)
local X=bx(q)
local Y,Z=X.Scope,a1(q,X)
function X.Attach()end
Z.Frame,Z.Container,Z.BoxHolder,Z.Tab,p.Sidebar=V,V,V,Z,Z
Z.Elements,Z.DependencyBoxes,Z.DependencyGroupboxes,Z.Tabboxes={},{},{},{}
function Z:Resize()end
local function _()
p.CurrentStep=af(p.CurrentStep,0,p.TotalSteps)
local dd=H.Size.X.Offset//a0
J(0,dd,dd,dd*a0,.78)
K(0,ag(dd*p.CurrentStep/ad(1,p.TotalSteps)+.5),dd,dd*a0,0)
L.Text=string.format("%d/%d",p.CurrentStep,p.TotalSteps)end
c.Setters(p,{"CurrentStep","TotalSteps"},_)
local function dd(de)
return de.AbsoluteContentSize.Y/t.Scale end
function p:UpdateLayout()
if p.Destroyed then
return end
local de=p.ShowSidebar
local df=de and p.ContentWidth or p.WindowWidth
local dg=df-j*2
x.Size,M.Size=b(df,i),b(dg,0)
if p.IsError then
p:RecalculateErrorHeight()end
local dh=p.IsError and p.WindowErrorHeight or p.WindowHeight
B.Size=b(dg,dh-i)
H.Size=b(af(dg*.7//a0,1,aS)*a0,4)
_()
local di,dj=bt(),ab(df,dh)
if e.IsMobile and di.X<di.Y then
T.Position,T.Size=b(8,dh),b(df-8,k)
if de then
dj+=ab(0,k)end else
T.Position,T.Size=b(df,0),b(p.SidebarWidth,dh)
if de then
dj+=ab(p.SidebarWidth,0)end end
ac(t,h.Move,{Scale=ah(e.IsMobile and.8 or 1,di.X*aa.ViewportFill/dj.X,di.Y*aa.ViewportFill/dj.Y)*e.DPIScale})
ac(s,s.Size.X.Offset>0 and h.Move or h.Now,{Size=b(dj.X,dj.Y)})
if de==not Y.hidden then
return end
Y.hidden=not de
if de then
T.Visible=true
X:Schedule()
cc(Y)
X:CatchUp()else
at(h.Move.Time,function()
T.Visible=not Y.hidden end)end end
c.Setters(p,{"WindowHeight","WindowWidth","ContentWidth","SidebarWidth"},p.UpdateLayout)
function p:RecalculateLoadingHeight()
if p.AutoResizeHeight then
p.WindowHeight=ad(p.BaseWindowHeight,i+j*3+dd(C))end end
function p:RecalculateErrorHeight()
p.WindowErrorHeight=i+j*2+dd(N)end
local function de(df,dg)
df.Text,df.Visible=dg,dg~=""
p:RecalculateLoadingHeight()
p:UpdateLayout()end
function p:SetMessage(df)
de(F,df)end
function p:SetDescription(df)
de(G,df)end
function p:ShowSidebarPage(df)
p.ShowSidebar=df
p:UpdateLayout()end
function p:SetErrorMessage(df)
de(P,df)end
function p:ShowErrorPage(df)
p.IsError,B.Visible,M.Visible=df,not df,df
p:ShowSidebarPage(p.ShowSidebar and not df)end
function p:SetErrorButtons(df)
Q:ClearAllChildren()
a("UIListLayout",{FillDirection=Enum.FillDirection.Horizontal,HorizontalAlignment=Enum.HorizontalAlignment.Right,Padding=am(0,8),Wraps=true},Q)
for dg,dh in pairs(df)do
local di=dh.Variant or"Primary"
local dj=c.Answer(Q,dh.Title or dg,m[di]or"LensTint",di=="Ghost")
dj.Size=b(aB(dj.Text,13,Enum.Font.GothamBold)+30,30)
dj.MouseButton1Click:Connect(function()
ar"Press"
e:SafeCallback(dh.Callback,p)end)end
p:UpdateLayout()end
function p:Destroy()
if p.Destroyed then
return end
p.Destroyed,e.ActiveLoading=true,nil
q:ClosePopup()
if R then
R:Cancel()end
r:Destroy()
table.remove(be,table.find(be,Y))
task.defer(cC)
if not e.Toggled then
e:Toggle(true)end end
function p:Continue()
p:Destroy()end
if self.Toggled then
self:Toggle(false)end
self.ActiveLoading=p
bE(r)
p:UpdateLayout()
r:GetPropertyChangedSignal"AbsoluteSize":Connect(p.UpdateLayout)
return p end end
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
bE(m)end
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
return bH()>.5 end
if p:find"%l+Info$"then
return h.Move end
return(p:find"Cursor"or p:find"^Update")and n or nil end})
e.Cursor=setmetatable({},{__index=function()
return n end})
e.Tabs={}
function e:AddToRegistry(o,p)
bB(o)
self.Registry[o]=p end
function e:RemoveFromRegistry(o)
bB(o)end
function e:UpdateColorsUsingRegistry()
local o,p=self.Scheme,{}
for q,r in pairs(o)do
if(c.Synced[q]or r)~=r then
p[q]=r end end
if p.Font then
self:SetFont(p.Font)end
if not next(p)then
return bf()end
local q,r=p.AccentColor,p.BackgroundColor
p.Accent=q and q:Lerp(ao(1,1,1),.2)
if r then
p.DarkColor=p.DarkColor or r:Lerp(ao(),.2)end
self:ApplyScheme(p,true)
bs()end
function e:SetFont(o)
if typeof(o)=="EnumItem"then
o=Font.fromEnum(o)end
local p=o.Family
for q,r in pairs(c.Fonts)do
if r.Family==p then
p=q
break end end
c.Fonts[p]=c.Fonts[p]or{Name=p,Family=p,Weights={400,700},Room=1.12}
self:SetFontFamily(p)end
function e:SetBackgroundImage(o)
self.Scheme.BackgroundImage=o
local p=self.Window
self:SafeCallback(p and p.SetBackgroundImage,p,o)end
function e:GetBetterColor(o,p)
p*=(self.IsLightTheme and-4 or 2)/255
return ao(af(o.R+p,0,1),af(o.G+p,0,1),af(o.B+p,0,1))end
function e:GetLighterColor(o)
local p,q,r=o:ToHSV()
return Color3.fromHSV(p,ad(0,q-.1),ah(1,r+.1))end
function e:GetDarkerColor(o)
return o:Lerp(ao(),.5)end
function e:GetKeyString(o)
return o.EnumType==Enum.KeyCode and o.Value>33 and o.Value<127 and string.char(o.Value)or o.Name end
function e:GetTextBounds(o,p,q,r)
local s=self.DPIScale
local t=bV:GetTextBoundsAsync(a("GetTextBoundsParams",{Text=o,RichText=true,Font=p,Size=q*s,Width=r and r*s or bt().X-32}))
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
return bS(o)end
e.GetCustomIcon=e.GetIcon
e.ApplyLucideIcon=e.ApplyIcon
function e:MakeLine(o,p)
return f(a("Frame",aP({BorderSizePixel=0,BackgroundTransparency=.8,ZIndex=o.ZIndex},p),o),{BackgroundColor3="Rim"})end
function e:AddOutline(o)
local p=f(ap.Border(o),{Color="Rim",Transparency=bh})
return p,p end
function e:MakeOutline(o,p,q)
local r=a("Frame",{BackgroundTransparency=1,Size=ae(1,1),ZIndex=q or 1},o)
al(r,p or 0)
self:AddOutline(r)
return r,r end
function j(o)
local p,q=o:FindFirstAncestorWhichIsA"LayerCollector",o.Position
local r=p.AbsolutePosition-o.AbsolutePosition
local s=r+(p.AbsoluteSize.X>0 and p.AbsoluteSize or bt())-o.AbsoluteSize
return function(t)
o.Position=q+b(ad(r.X,ah(t.X,s.X)),ad(r.Y,ah(t.Y,s.Y)))end end
function k(o,p)
e:GiveSignal(o.InputBegan:Connect(function(q)
local r=aI(q)and p()
if not r then
return end
local s,t=q.Position,false
aL(q,function(u)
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
local s,t=bT(q,function()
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
return a4(.5)end})),bG(o,10,.8,1)end end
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
p.Position=b(6,s)
j(p)(Vector2.zero)
ai(n,p)end
local p={}
p.__index=p
function p:_fit()
local q,r,s=self._ui,self.IconImage,self._size
local t,u=q.Text:gsub("<.->",""):gsub("\n","\n")
local v=t==""and r
local w,x=r and not v and s+6 or 0,if v then.5 elseif tostring(self._side):lower()=="right"then 1 else 0
local y=v and b(s+12,s+12)or b(ah(aB(t,14,Enum.Font.GothamBold)+m*2+w,bt().X-12),math.ceil(18+(14+u*17)*aR()))
q.TextXAlignment=an[w==0 and"Center"or x==0 and"Right"or"Left"]
if r then
r.Size,r.Position=b(s,s),d(x,(.5-x)*s,.5,0)end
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
self.IconImage=aA(self._ui,q,nil,16,2)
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
local v,w=l(aV(f(u,{FontFace=aW.Bold.FontFace,TextColor3="TextPrimary"})))
a("UIPadding",{PaddingLeft=am(0,m),PaddingRight=am(0,m)},u)
w.Position,w.Size=b(-m,0),d(1,m*2,1,0)
local x=setmetatable({Connections={},Destroyed=false,_ui=u,_side=s.IconPosition,_size=s.IconSize or t},p)
x[r:sub(5)]=u
x:SetIcon(s.Icon)
local function y()
x:_fit()end
ap.Bind(u,y)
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
ac(v,h.Leave,{Transparency=bh()})end)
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
local s=a("Frame",{Name="Float",AutomaticSize=Enum.AutomaticSize.XY,Size=b(aB(r,14,Enum.Font.GothamBold)+m*2,35)})
l(s)
local t=f(aq(s,{Text=r,Size=d(1,0,0,34),Active=true}),{TextColor3="TextPrimary"})
local u=a("Frame",{Name="Container",BackgroundTransparency=1,AutomaticSize=Enum.AutomaticSize.XY,Position=b(0,35),Size=ae(1,0)},s)
aT(u,7)
local v=am(0,7)
a("UIPadding",{PaddingTop=v,PaddingBottom=v,PaddingLeft=v,PaddingRight=v},u)
self:MakeDraggable(s,t,true)
o(s)
return s,u,t,self:MakeLine(s,{Position=b(0,34),Size=d(1,0,0,1)}),a("UIPadding",{PaddingLeft=am(0,m)},t)end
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
if i and self.ActiveLoading then
return end
local j=self.Window._W
if j and j.Customizing and not i then
j.Customizing.Close(true)end
self.Toggled=i
if not i then
aD.Release()end
self.Window:_setVisible(i)end
function e:_showLook(i,j,k)
if self.Unloaded then
return end
local l=false
for m in pairs(c.Settings)do
l=l or i.set[m]~=c.Current.set[m]end
c.Current=i
local m,n=c.Resolve(i)
if self.ThemeMorph then
self.ThemeMorph:Disconnect()
self.ThemeMorph=nil end
self.Theme=i.name or c.DEFAULT_NAME
local function o()
c.Painted=n
for p,q in pairs(m)do
g[p]=q end
bf(k)
bs()
self:UpdateKeybindFrame()
local p=self.Window and self.Window._W
if p and p.Customizing then
p.Customizing.Refresh()end end
if b4()then
l=true end
local p=self.Window
local q=p and p._W
if l then
ap.Apply()end
if q and l then
p:SetCornerRadius(i.set.WindowCorner or q.Info.OwnCornerRadius)end
if j and j>0 then
local r,s,t={},0,0
for u in pairs(m)do
r[u]=g[u]end
local u={}
for v in pairs(c.Painted)do
u[v]=true end
for v in pairs(n)do
u[v]=true end
local v={}
for w in pairs(u)do
local x,y=c.Painted[w],n[w]
if x and y then
v[w]={a=x,b=y}end end
c.Painted=table.clone(n)
local w=q and q.Holder.Visible and cE(p)
self.ThemeMorph=ba.Heartbeat:Connect(function(x)
s+=x
if s>=j then
self.ThemeMorph:Disconnect()
self.ThemeMorph=nil
return o()end
if s-t<1/61 then
return end
t=s
local y=cw:GetValue(s/j,Enum.EasingStyle.Quint,Enum.EasingDirection.Out)
for z,A in pairs(m)do
local B=r[z]
if typeof(B)=="number"then
g[z]=B+(A-B)*y elseif B then
g[z]=B:Lerp(A,y)end end
for z,A in pairs(v)do
local B={}
for C=0,4 do
local D=C/4
B[C+1]=ColorSequenceKeypoint.new(D,c.Sample(A.a.Stops,D):Lerp(c.Sample(A.b.Stops,D),y))end
c.Painted[z]={Sequence=ColorSequence.new(B),Color=A.b.Color,Stops=A.b.Stops,Angle=A.a.Angle+(A.b.Angle-A.a.Angle)*y}end
bf(true,not(q and q.Holder.Visible),w and w())end)else
o()end
if q then
q:OnThemeChanged()
if p.OnThemeChanged then
task.spawn(p.OnThemeChanged,self.Theme)end end end
function e:_mayRestyle()
return not c.Current.mine or self.PlayerActed==true end
function e:SetTheme(i)
if self.Unloaded then
return false end
local j=c.Find(i)
if not j and not rawget(aK,i)then
return i==c.DEFAULT_NAME end
if not self:_mayRestyle()then
return true end
local k=j and c.Copy(j.look)or{base=i,paint={},set={}}
k.name,k.mine=i,j~=nil
self.AccentGradient=nil
self:_showLook(k,cx)
c.Save()
return true end
function e:SetAccentGradient(i)
self.AccentGradient=i
if not self:_mayRestyle()then
return end
local j
if i then
j={}
for k,l in ipairs(i.Keypoints)do
ai(j,{color=l.Value,position=l.Time})end end
c.Current.paint.Accent=j and{stops=j,angle=0}or nil
local k,l=c.Resolve(c.Current)
c.Painted=l
g.Accent,g.AccentDeep=k.Accent,k.AccentDeep
bf(true)
bs()
local m=self.Window and self.Window._W
if m and m.Customizing then
m.Customizing.Refresh()end end
function e:FactoryReset()
c9()
cp()
self.AccentGradient=nil
self:_showLook({base=c.START,paint={},set={}},cx)
c.Save()
return true end
function e:ApplyScheme(i,j)
if typeof(i)~="table"then
return false end
if not self:_mayRestyle()then
return true end
local k=c.Copy(c.Current)
k.tokens=k.tokens or{}
for l,m in pairs(i)do
local n=l=="OutlineColor"and"Rim"or c.Scheme[l]or l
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
l.Deep=m and l.PaneMid:Lerp(ao(),.62)or ao(1,1,1)
l.CardFill=i.CardFill or(m and.5 or.64)
l.Ink=(l.PaneBottom or g.PaneBottom):Lerp(ao(),m and.3 or.8)end
if i.PaneTransparency and not i.WindowClear then
l.WindowClear,l.PopupClear=ah(i.PaneTransparency*.5,.16),0 end
self:_showLook(k,nil,j)
if self.PlayerActed and not j then
c.Save()end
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
self.Window:_rescale()end
if self.ActiveLoading then
self.ActiveLoading:UpdateLayout()end end
function e:OnUnload(i)
ai(self.UnloadSignals,i)end
function e:Unload()
if self.Unloaded then
return end
if self.Window and self.Window._W.Customizing then
self.Window._W.Customizing.Close(true)end
self.Unloaded=true
if self.ThemeMorph then
self.ThemeMorph:Disconnect()end
ak.Stop()
av.Stop()
aD.Stop()
for i in pairs(table.clone(b1))do
i()end
for i,j in ipairs(self.Signals)do
pcall(function()
j:Disconnect()end)end
for i,j in ipairs(self.UnloadSignals)do
task.spawn(j)end
if self.ActiveLoading then
self.ActiveLoading:Destroy()end
if self.ScreenGui then
pcall(function()
self.ScreenGui:Destroy()end)end
table.clear(a8)
table.clear(a9)
if aU then
pcall(function()
aU:Destroy()end)end
if by then
pcall(function()
by:Destroy()end)end
for i,j in pairs(bR)do
pcall(function()
j:Destroy()end)
bR[i]=nil end
table.clear(self.Registry)
table.clear(bq)
table.clear(b_)
table.clear(be)
table.clear(br.Members)
table.clear(ap.Bound)
table.clear(bd)
table.clear(ay.New)
table.clear(ay.Lists)end
((typeof(getgenv)=="function"and getgenv())or _G).Library=e
return e end
