-- Generated from src/ by tools/build.sh: edit src/, not this. To write a script with it, read API.md instead.
--[[
    FishyUI — liquid glass UI library by Fishy Studios
    Drop-in API replacement for deividcomsono/Obsidian

    Target : Roblox client, Luau, any executor. Also previews in Studio edit mode.
    Load   : loadstring(game:HttpGet("https://raw.githubusercontent.com/centvindisc-byte/FishyUI/main/Library.lua"))()
]]
local d,c,ag,am,ab,aq,ad,ah,ae,af,aj,ai,an,at=UDim2.new,UDim2.fromOffset,UDim2.fromScale,UDim.new,Vector2.new,Color3.new,math.max,math.min,math.clamp,math.floor,math.abs,table.insert,Enum.TextXAlignment,task.delay
local function aJ(i)
local j=game:GetService(i)
return typeof(cloneref)=="function"and cloneref(j)or j end
local bq=aJ"GuiService"
local bV=aJ"HttpService"
local aX=aJ"Players"
local bb=aJ"RunService"
local bW=aJ"TextService"
local cx=aJ"TweenService"
local aH=aJ"UserInputService"
local bC=aJ"Workspace"
local function aO(...)
local i,j={},{...}
for k=1,#j,2 do
ai(i,NumberSequenceKeypoint.new(j[k],j[k+1]))end
return NumberSequence.new(i)end
local bc=Font.fromEnum(Enum.Font.GothamBold)
local au=Font.new(bc.Family,Enum.FontWeight.Medium)
local bX=Font.fromEnum(Enum.Font.RobotoMono)
local ax={Bold=bc,Medium=au,Mono=bX,Room=1}
local aK={Dusk={"323337 292A2E 232427 B2B5C0 AAADB8 8C8F9A D6D9E4 0E0E11 9DB3E0 7B93C8 F4F5F9 A8ABB6 060609 F1F2F6 BABDC7 9497A2","0.04 0.88 0.72 0.97 0.94 0.62 0.62",Deep="191A1D",CardFill=.66,Calm=.6},Slate={"242933 1A1E26 14171E 96A4BC 92A0B8 74829C C8D6EE 06080C 86AAD2 6A8FBB F2F6FB 98A4B8 020408 EEF2F8 B0BACA 8893A6","0.04 0.88 0.72 0.97 0.94 0.62 0.62",Deep="0F1218",CardFill=.66,Calm=.6},Sand={"353332 2A2827 222120 BEB8B0 B6B0A8 98928A E6DFD6 100F0E D6BA96 BFA079 FAF7F3 B4AEA6 080706 F5F3F0 C5C0B9 A09A92","0.04 0.88 0.72 0.97 0.94 0.62 0.62",Deep="1B1A19",CardFill=.66,Calm=.6},Amethyst={"261642 0F091B 07030F E2D2FF E8E0FF C0A6F8 DECEFF 000000 CD91FF 9D5BFF FFFFFF B2A0CD 030108 F8F6FD C0B7D8 968BB4","0.3 0.66 0.5 0.9 0.94 0.72 0.55"},Glacier={"183250 0A1526 040712 CEEAFF DEF0FF 94C6F4 C8E6FF 000814 7CD0FF 3E96EE FFFFFF 9AB8D2 01040A F4FAFF B4CCE2 809AB4","0.44 0.46 0.34 0.82 0.93 0.66 0.62",Clear=.09},Sakura={"4E1E38 1C0A18 0B040C FFD8EA FFE4F0 F6A2CC FFD2E6 0A0006 FF8EC2 E85298 FFFFFF D6AAC0 080206 FFF7FB E6C0D2 B28A9E","0.3 0.62 0.48 0.9 0.94 0.72 0.55"},Aurora={"10423E 091822 0D0618 C6FFEC D6FFF2 96CEEE BEFAE4 000808 62F2C2 26C696 FFFFFF 9ACEC0 010606 F2FFFA B0DED0 7CAA9E","0.3 0.6 0.45 0.88 0.94 0.72 0.55",Clear=.09},Onyx={"24221F 131211 0A0A09 96886E D2C4AA 968468 ECD4A4 000000 EAC278 C69646 FCF6EA ACA292 000000 F6F1E8 C0B7A8 8A8276","0.04 0.9 0.7 1 0.95 0.6 0.35"},Frost={"FCFDFF EAEFF8 D6DEEE A0AECC FFFFFF CED8EC 2E4074 2E4074 4070F0 2852D6 FFFFFF 606A84 1E2848 161A28 465068 7A8498","0.16 0.3 0.42 0.78 0.95 0.93 0.72"},Neon={"240836 0D0419 04020C FF54CC FF8CDE 5CDEFF FF7ADE 000000 48ECFF FF48C0 FFFFFF CC98E0 961496 FFF4FC DEB6E8 A27AB2","0.2 0.42 0.08 1 0.95 0.58 0.62"},Ember={"522610 1F0E08 0C0604 FFD6B2 FFE4CC F0A064 FFD0A2 080200 FF9E4A E86A28 FFFAF4 D6B092 0A0402 FFF8F0 E8C4A8 B08A6E","0.28 0.62 0.5 0.88 0.94 0.72 0.55"},Midnight={"08080A 030304 000000 484854 787882 50505A FFFFFF FFFFFF 8EA2FF 6270F2 F2F2F8 8E8E98 000000 EEEEF4 A2A2AC 666670","0.02 1 0.25 1 0.965 0.95 0.3"},Smoke={"303036 151518 08080A ECECF2 F0F0F6 B2B2BE F0F0F8 000000 EEEEF6 AAAAB8 1C1C20 AAAAB2 000000 F8F8FA C0C0C6 8C8C94","0.34 0.6 0.55 0.88 0.94 0.72 0.55",Clear=.1}}
for i,j in pairs(aK)do
local k={"PaneTop PaneMid PaneBottom Rim EdgeMid EdgeLow LensTint Field Accent AccentDeep Knob Glyph Shadow TextPrimary TextSecondary TextMuted","PaneTransparency EdgeTransparency BorderTransparency SheenTransparency CardTransparency FieldTransparency ShadowTransparency"}
local l={Deep=j.Deep and Color3.fromHex(j.Deep),CardFill=j.CardFill,Calm=j.Calm,Clear=j.Clear}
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
j.Deep=j.Deep or k and j.PaneMid:Lerp(aq(),.62)or aq(1,1,1)
j.Ink=j.PaneBottom:Lerp(aq(),k and.3 or.8)
j.WindowClear=j.Clear or ah(j.PaneTransparency*.5,.16)
j.Clear=nil
j.CardFill=j.CardFill or(k and.5 or.64)
j.Calm=j.Calm or 0
j.PopupClear=0 end
local h=table.clone(aK.Dusk)
local aM="FishyUI"
local bY=aM.."/theme.txt"
local cy=.45
local b={MAX_STOPS=8,FILE=aM.."/looks.json",DEFAULT_NAME="My look",START="Dusk",READABLE=3.4,Parts={{Key="Window",Fill=true},{Key="Sidebar",Fill=true},{Key="Cards",Fill=true},{Key="Toggles",Fill=true},{Key="Sliders",Fill=true},{Key="Accent",Fill=true},{Key="Buttons",Fill=true},{Key="Fields",Fill=true},{Key="Tabs",Fill=true},{Key="Popups",Fill=true},{Key="Titles"},{Key="Text"},{Key="Small",Name="Small text"},{Key="Icons"},{Key="Knobs"},{Key="Borders"},{Key="Edge",Name="Edge light"},{Key="Shadow"}},PartNamed={},Settings={Clear={0,60,"a"},Cards={0,100,"b"},Edge={0,100,"c"},Shine={0,60,"d"},Shadow={0,100,"e"},Popups={0,40,"f"},WindowCorner={0,28,"g"},CardCorner={0,20,"h"},ButtonCorner={0,16,"i"},SwitchCorner={0,12,"j"},SliderHeight={12,28,"k"},Border={0,3,"l"},Weight={100,900,"m"},TextSize={85,120,"n"}},Current={base="Dusk",paint={},set={}},Saved={},Fonts={},Painted={}}
for i,j in ipairs(b.Parts)do
j.Index,j.Name=i,j.Name or j.Key
b.PartNamed[j.Key]=j end
function b.Luminance(i)
local function j(k)
return k<=.04045 and k/12.92 or((k+.055)/1.055)^2.4 end
return.2126*j(i.R)+.7152*j(i.G)+.0722*j(i.B)end
function b.Contrast(i,j)
local k,l=b.Luminance(i),b.Luminance(j)
return(ad(k,l)+.05)/(ah(k,l)+.05)end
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
ai(j,ColorSequenceKeypoint.new(n,m.color))
k=n end end
ai(j,ColorSequenceKeypoint.new(1,i[#i].color))
return ColorSequence.new(j)end
function b.Readable(i,j,k,l)
local m=b.Luminance(j)>.4 and aq()or aq(1,1,1)
for n=1,40 do
if b.Contrast(k:Lerp(i,l),j)>=b.READABLE then
break end
i=i:Lerp(m,.06)end
return i end
function b.Resolve(i)
local j=table.clone(aK[i.base]or aK.Amethyst)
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
local u=ah(1,t*2)
local function v(w,x)
return Color3.fromHSV(s,w*u,x)end
local w=.3*r.R+.59*r.G+.11*r.B<.6
if w then
local x,y=1,0
for z=0,4 do
local A=b.Sample(q,z/4)
local B=.3*A.R+.59*A.G+.11*A.B
x,y=ah(x,B),y+B/5 end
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
local v=m.Clear and not q and ah(m.Clear/100,.15)or 0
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
if ah(b.Contrast(j[A],y),b.Contrast(j[A],C))>=b.READABLE then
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
ai(j,n)end end
local k={}
for l,m in pairs(i.set)do
ai(k,"s"..b.Settings[l][3]..string.format("%d",af(m+.5)))end
for l,m in pairs(i.tokens or{})do
if typeof(m)=="Color3"then
ai(k,"t"..l.."_"..m:ToHex():upper())else
ai(k,"n"..l.."_"..string.format("%d",af(m*1000+.5)))end end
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
if m=="b"and rawget(aK,n)then
j.base=n elseif m=="p"then
local o,p,q=n:match"^(%d%d?)_(%d%d?%d?)_(%x+)$"
local r=o and b.Parts[tonumber(o)]
if r and#q%8==0 then
local s={}
for t=1,ah(#q/8,r.Fill and b.MAX_STOPS or 1)do
local u=(t-1)*8
ai(s,{color=k(q:sub(u+1,u+6)),position=ae(tonumber(q:sub(u+7,u+8),16)/100,0,1)})end
table.sort(s,function(t,u)
return t.position<u.position end)
j.paint[r.Key]={stops=s,angle=tonumber(p)%360}end elseif m=="s"then
local o,p=n:match"^(%l)(%d%d?%d?)$"
for q,r in pairs(b.Settings)do
if r[3]==o then
j.set[q]=ae(tonumber(p),r[1],r[2])end end elseif m=="t"or m=="n"then
local o,p=n:match"^(%a+)_(%x+)$"
local q=o and h[o]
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
while j==b.DEFAULT_NAME or rawget(aK,j)or b.Find(j)do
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
if typeof(isfolder)=="function"and typeof(makefolder)=="function"and not isfolder(aM)then
makefolder(aM)end
writefile(b.FILE,bV:JSONEncode{version=2,current=b.Encode(b.Current),mine=b.Current.mine==true,saved=i})end)end
function b.Load()
if typeof(readfile)~="function"or typeof(isfile)~="function"then
return nil end
local i
pcall(function()
if isfile(b.FILE)then
local j=bV:JSONDecode(readfile(b.FILE))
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
ai(b.Saved,{name=n,look=m})end end elseif isfile(bY)then
local j=readfile(bY)
if j~="Amethyst"and rawget(aK,j)then
i={base=j,paint={},set={}}end end end)
return i end
local bZ={b.DEFAULT_NAME}
function b.Find(i)
for j,k in ipairs(b.Saved)do
if k.name==i then
return k,j end end
return nil end
function b.Relist()
table.clear(bZ)
ai(bZ,b.DEFAULT_NAME)
for i,j in ipairs(b.Saved)do
ai(bZ,j.name)end end
setmetatable(aK,{__index=function(i,j)
if j==b.DEFAULT_NAME then
return h end
local k=b.Find(j)
return k and(b.Resolve(k.look))or nil end})
local function aD()
local i=h.Accent
local j=.3*i.R+.59*i.G+.11*i.B>.55
return j and h.Ink or aq(1,1,1)end
local function b_()
if b.Painted.Window then
return b.Painted.Window.Sequence end
local i=h.LensTint
local j=aq(i.R*.6,i.G*.6,i.B*.6)
local k=if h.PaneMid.G<.5 then ah(h.PaneTransparency,.3)*.9 else 0
return ColorSequence.new{ColorSequenceKeypoint.new(.0,h.PaneTop:Lerp(j,k)),ColorSequenceKeypoint.new(.5,h.PaneMid:Lerp(j,k)),ColorSequenceKeypoint.new(1.0,h.PaneBottom:Lerp(j,k))}end
local function c_()
return ColorSequence.new{ColorSequenceKeypoint.new(.00,b.Current.paint.Edge and h.EdgeMid or aq(1,1,1)),ColorSequenceKeypoint.new(.40,h.EdgeMid),ColorSequenceKeypoint.new(1.00,h.EdgeLow)}end
local function cz()
local i=h.SheenTransparency
return aO(0,i,.55,i+(1-i)*.65,1,1)end
local cA={GlassEdge="rbxassetid://108437916503362",GlassGlow="rbxassetid://99623734860368",Spark="rbxassetid://86707188750389"}
local function bd(i,j)
return TweenInfo.new(i,Enum.EasingStyle[j],Enum.EasingDirection.Out)end
local aa={Now=bd(0,"Quad"),Press=bd(.1,"Quad"),Hover=bd(.18,"Quart"),Leave=bd(.32,"Quart"),Enter=bd(.26,"Quint"),Exit=bd(.16,"Quad"),Move=bd(.4,"Quint")}
local g={ViewportFill=.94,MinWindow=ab(600,400),FooterHeight=28,ResizeGrip=18,HeaderButton=32,HeaderButtons=3,SliceBaseRadius=18,GlowRingInset=28,SidebarWidth=208,SidebarInset=12,SidebarPad=4,BrandHeight=56,TabHeight=38,TabGap=4,TabRadius=10,IconX=12,IconSize=16,SubHeight=28,DrawerPadTop=2,DrawerPadBottom=6,BeadHeight=24,DragHold=.22,DragSlop=8,LiftScale=1.03,PageHeaderHeight=60,PagePadding=14,ColumnGap=12,CardPadding=12,CardRadius=12,ElementGap=8,RowHeight=30,Grip=72,TapSlop=6,PingGood=100,PingFair=200}
g.RailX=g.IconX+g.IconSize/2
g.LabelX=g.IconX+g.IconSize+12
g.HeaderReserve=14+g.HeaderButtons*g.HeaderButton+14
local as={Grip=1400,Quick=900,Move=520,Glide=150,Give=.9}
local b0={TabLens={Height=g.TabHeight,MaxStretch=22,StretchPerSpeed=.045,Squash=5,PressX=4,PressY=2,FlareRest=.62,FlarePeak=.24},Bead={Height=g.BeadHeight,MaxStretch=9,StretchPerSpeed=.035,Squash=1,PressX=0,PressY=0},Slot={Height=g.TabHeight,MaxStretch=12,StretchPerSpeed=.04,Squash=3,PressX=0,PressY=0},ListLens={Height=28,MaxStretch=10,StretchPerSpeed=.03,Squash=3,PressX=0,PressY=0}}
local e={LocalPlayer=aX.LocalPlayer,IsMobile=aH.TouchEnabled and not aH.KeyboardEnabled,ScreenGui=nil,Window=nil,KeybindFrame=nil,Toggled=false,Unloaded=false,Options={},Toggles={},Labels={},Buttons={},DependencyBoxes={},Signals={},UnloadSignals={},Icons={},Themes=aK,ThemeOrder=bZ,Theme=b.DEFAULT_NAME,StartTheme=b.START,Language="en",FontFamily="Gotham",AccentGradient=nil,Registry={},ActivityLog={},ActivityListeners={},CornerRadius=14,DPIScale=1,NotifySide="Right",ShowCustomCursor=true,CursorStyles={"Default"},ForceCheckbox=false,ShowToggleFrameInKeybinds=true,ToggleKeybind=Enum.KeyCode.RightControl,Scheme={BackgroundImage=""}}
b.Scheme={BackgroundColor="PaneMid",MainColor="PaneTop",AccentColor="AccentDeep",FontColor="TextPrimary",RedColor="Danger",DarkColor="PaneBottom",OutlineColor=function()
return h.PaneTop:Lerp(h.AccentDeep,.35)end,DestructiveColor=function()
return h.Danger end,WhiteColor=function()
return aq(1,1,1)end,Red="Danger",Dark="PaneBottom",Font=function()
return ax.Bold end}
b.Synced={}
local bD={TextButton={Text="",AutoButtonColor=false},TextLabel={BackgroundTransparency=1,TextSize=14,TextXAlignment=an.Left,TextTruncate=Enum.TextTruncate.AtEnd}}
for i,j in ipairs{"Frame","TextButton","ImageLabel","TextLabel","TextBox","ScrollingFrame"}do
local k=Instance.new(j)
k.BorderSizePixel=0
for l,m in pairs(bD[j]or{})do
k[l]=m end
bD[j]=k end
local function a(i,j,k)
local l=bD[i]and bD[i]:Clone()or Instance.new(i)
for m,n in pairs(j)do
l[m]=n end
if k then
l.Parent=k end
return l end
local function ac(i,j,k)
local l=cx:Create(i,j,k)
l:Play()
return l end
local function al(i,j)
return a("UICorner",{CornerRadius=am(0,j)},i)end
local ao={Bound={},Corners={}}
function ao.Get(i,j)
return b.Current.set[i]or j end
function ao.Bind(i,j)
ao.Bound[i]=j
j(i)
return i end
function ao.Corner(i,j,k,l)
local m=k..j
local n=ao.Corners[m]
if not n then
n=function(o)
o.CornerRadius=am(0,af(j*ao.Get(k,l)/l+.5))end
ao.Corners[m]=n end
return ao.Bind(a("UICorner",{},i),n)end
local function cB(i)
i.Thickness=ao.Get("Border",1)end
function ao.Border(i,j)
local k=a("UIStroke",{ApplyStrokeMode=Enum.ApplyStrokeMode.Border,Transparency=j},i)
ao.Bound[k]=cB
if ao.Get("Border",1)~=1 then
cB(k)end
return k end
local be={}
local function aS()
return ao.Get("TextSize",100)/100 end
local function aY(i)
local j=i.TextSize
be[i]=j
if aS()~=1 then
i.TextSize=j*aS()end
return i end
function ao.Apply()
local i=aS()
for j,k in pairs(be)do
if j.Parent==nil then
be[j]=nil else
j.TextSize=k*i end end
for j,k in pairs(ao.Bound)do
if j.Parent==nil then
ao.Bound[j]=nil else
k(j)end end end
local ar
local function br(i)
if typeof(i)=="function"then
return i()end
local j=h[i]
if j==nil and b.Scheme[i]then
return br(b.Scheme[i])end
return j end
local function cC(i)
for j,k in ipairs(i)do
local l=e.Registry[k[1]]
k[3]=k[3]or l and l[k[2]]or k[1][k[2]]end
return function(j,k)
for l,m in ipairs(i)do
local n=m[3]
if typeof(n)~="number"then
n=br(n)end
local o=1-(1-n)*j
if m[4]then
m[4]:Cancel()end
m[4]=k and ac(m[1],k,{[m[2]]=o})
if not k then
m[1][m[2]]=o end end end end
local bs={}
local a5=nil
local b1={}
local bt={Members={}}
local bf={bt}
local function c0(i)
local j={hidden=i,stale=false,Members={}}
ai(bf,j)
return j end
local function bE(i)
local j=b1[i]or bt
j.Members[i],b1[i],bs[i],e.Registry[i]=nil,nil,nil,nil end
setmetatable(e.Registry,{__newindex=function(i,j,k)
rawset(i,j,k)
bt.Members[j]=k end})
local cb,cc=0,false
local function cD()
local i=e.Registry
for j in pairs(i)do
if j.Parent==nil then
bE(j)end end
for j in pairs(ao.Bound)do
if j.Parent==nil then
ao.Bound[j]=nil end end
for j in pairs(be)do
if j.Parent==nil then
be[j]=nil end end end
local function f(i,j)
local k=e.Registry[i]
local l=bs[i]
if not k then
k={}
rawset(e.Registry,i,k)
b1[i]=a5
local m=a5 or bt
m.Members[i]=k
cb+=1
if cb>=1000 and not cc then
cc=true
task.defer(function()
cc,cb=false,0
if not e.Unloaded then
cD()end end)end end
if not l then
l={}
bs[i]=l end
for m,n in pairs(j)do
local o=br(n)
k[m]=n
l[m]=o
i[m]=o end
return i end
local function cE(i,j,k)
if not k and i.Parent==nil then
return bE(i)end
local l=bs[i]
if not l then
l={}
bs[i]=l end
for m,n in pairs(j)do
local o=br(n)
if o~=nil and(l[m]~=o or not(k or m=="Rotation"))then
l[m]=o
i[m]=o end end end
local function bg(i,j,k)
for l,m in ipairs(bf)do
if m.hidden or(j and m~=bt)then
m.stale=true else
for n,o in pairs(m.Members)do
if not(k and k[n])then
cE(n,o,i)end end end end end
local function cF(i)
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
local function cd(i)
if not i.stale then
return end
i.stale=false
for j,k in pairs(i.Members)do
cE(j,k,false)end end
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
local function aZ()
local i=b.Painted.Accent
return i and i.Sequence or ColorSequence.new(h.AccentDeep,h.Accent)end
local function cG()
local i=b.Painted.Toggles
return i and i.Sequence or aZ()end
local function c1()
local i=b.Painted.Sliders
return i and i.Sequence or aZ()end
local ce=ColorSequence.new(aq(1,1,1))
local function aW(i,j,k)
return{Color=function()
local l=b.Painted[i]
if l then
return l.Sequence end
return k and k()or ce end,Rotation=function()
local l=b.Painted[i]
return l and l.Angle or j end}end
function e:Log(i)
ai(self.ActivityLog,1,{time=os.date"%H:%M:%S",title=tostring(i)})
while#self.ActivityLog>20 do
table.remove(self.ActivityLog)end
for j,k in ipairs(self.ActivityListeners)do
self:SafeCallback(k)end end
local function bu()
for i,j in pairs(b.Scheme)do
local k=br(j)
e.Scheme[i],b.Synced[i]=k,k end end
bu()
local a_={Bold={FontFace=function()
return ax.Bold end},Medium={FontFace=function()
return ax.Medium end},Mono={FontFace=function()
return ax.Mono end}}
local function ap(i,j,k)
local l=bD.TextLabel:Clone()
for m,n in pairs(j)do
if m~="FontFace"then
l[m]=n end end
local m=j.FontFace
f(l,a_[if m==bX then"Mono"elseif m==au then"Medium"else"Bold"])
if not k then
aY(l)end
l.Parent=i
return l end
local function az(i,j,k)
local l=bW:GetTextSize(i,j,k,ab(4000,200)).X
return math.ceil(l*aS()*ax.Room)end
local function cf(i,j,k)
return math.ceil(bW:GetTextSize(i,j*aS(),Enum.Font.GothamMedium,ab(k/ax.Room,4000)).Y)end
local function aP(i,j)
local k={}
for l,m in pairs(i)do
k[l]=m end
for l,m in pairs(j or{})do
k[l]=m end
return k end
local bF,bG
local function aT()
if bF then
return bF end
local i=e.ScreenGui
local j=i and i.Parent and i.AbsoluteSize
if j and j.X>0 then
bF=j
return j end
local k=bC.CurrentCamera
return k and k.ViewportSize or ab(1280,720)end
function b.ScaleFor(i,j)
local k=aT()
return ah(e.DPIScale,e.IsMobile and 1 or ad(1,ah(k.X/i,k.Y/j)))end
local function cH()
local i=e.ScreenGui
if not(i and i.Parent)then
return bq:GetGuiInset().Y end
bG=bG or ad(0,-i.AbsolutePosition.Y)
return bG end
local function bh()
local i=bC.CurrentCamera
return i and i.ViewportSize or ab(1280,720)end
local function b2(i)
if typeof(i)=="number"then
return"rbxassetid://"..i end
if typeof(i)=="string"then
if i:match"^%w+://"then
return i end
if tonumber(i)then
return"rbxassetid://"..i end
return e.Icons[i]end
return nil end
local function c2(i)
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
local cg
do
local i={LeftShift="LShift",RightShift="RShift",LeftControl="LCtrl",RightControl="RCtrl",LeftAlt="LAlt",RightAlt="RAlt",LeftSuper="LCmd",RightSuper="RCmd",Return="Enter",Backspace="Back",CapsLock="Caps",Escape="Esc",PageUp="PgUp",PageDown="PgDn",MB1="MB1",MB2="MB2",MB3="MB3",Zero="0",One="1",Two="2",Three="3",Four="4",Five="5",Six="6",Seven="7",Eight="8",Nine="9"}
function cg(j)
if not j or j==""or j=="None"then
return"None"end
return i[j]or j end end
local function aI(i)
return i.UserInputType==Enum.UserInputType.MouseButton1 or i.UserInputType==Enum.UserInputType.Touch end
local b3={}
local function aL(i,j,k)
local l=i.UserInputType==Enum.UserInputType.Touch
local m,n={os.clock()},{i.Position}
local o,p
local function q()
o:Disconnect()
p:Disconnect()
b3[q]=nil end
b3[q]=true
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
local function ch(i,j,k,l,m)
m=m or 0
i.InputBegan:Connect(function(n)
if not aI(n)then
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
if aj(w)<14 and aj(x)<14 then
o,p=w,x else
k(r,s)end end
aL(n,function(v)
k(q(v))end,l)end)end
local function c3()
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
local function bH(i)
local j={}
if bb:IsStudio()and not bb:IsRunning()then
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
i.Again=true
ai(ak.pending,i)elseif not i.Awake then
i.Awake=true
ai(ak.active,i)end
if ak.connection then
return end
ak.connection=bb.RenderStepped:Connect(function(j)
j=ah(j,.25)
local k=ah(j,1/20)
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
ai(n,p)end end
for o,p in ipairs(ak.pending)do
if p.Again and not p.Awake then
p.Awake=true
ai(n,p)end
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
local function bI(i,j,k,l,m)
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
local function cI(i,j,k)
if typeof(k)=="number"then
i[j]=k else
f(i,{[j]=k})end end
local function bJ(i,j,k,l)
local m=f(a("ImageLabel",{Name="GlassEdge",Size=ag(1,1),BackgroundTransparency=1,Image=cA.GlassEdge,ScaleType=Enum.ScaleType.Slice,SliceCenter=Rect.new(50,50,78,78),SliceScale=ad(j,1)/g.SliceBaseRadius,ZIndex=l or 1},i),{ImageColor3=function()
return b.Current.paint.Edge and aq(1,1,1)or h.Rim end})
cI(m,"ImageTransparency",k)
f(a("UIGradient",{Rotation=104,Transparency=aO(0,0,.50,.30,1,.08)},m),{Color=c_})
return m end
local function bv(i,j,k,l)
local m=f(a("ImageLabel",{Name="Shadow",AnchorPoint=ab(.5,.5),Position=ag(.5,.5),Size=d(1,j*2,1,j*2),BackgroundTransparency=1,Image=cA.GlassGlow,ScaleType=Enum.ScaleType.Slice,SliceCenter=Rect.new(50,50,78,78),SliceScale=j/g.GlowRingInset,ZIndex=l or 0},i),{ImageColor3="Shadow"})
cI(m,"ImageTransparency",k)
return m end
local function c4(i,j,k,l)
local m=f(a("Frame",{Name="Specular",AnchorPoint=ab(.5,0),Position=d(.5,0,0,1),Size=d(1,-j,0,1),BackgroundColor3=aq(1,1,1),ZIndex=l or 1},i),{BackgroundTransparency=function()
return 1-(1-k)*(1-h.Calm)end})
a("UIGradient",{Transparency=aO(0,1,.5,0,1,1)},m)
return m end
local function bw()
local i=h.PaneMid
return ae((i.R*.3+i.G*.6+i.B*.1-.35)/.3,0,1)end
local function a6(i)
local j,k=b.Painted.Popups,b.Painted.Window
if j then
return b.Sample(j.Stops,i)end
local l=if k and#k.Stops>1 then.3 else 1
local m=h.LensTint
local n=(1-bw())*(.2+.8*ae((ad(h.Rim.R,h.Rim.G,h.Rim.B)-.58)/.42,0,1))*(1-.7*h.Calm)
local o=aq(m.R*.54,m.G*.56,m.B*(.76-.2*h.Calm))
local p,q=h.PaneMid:Lerp(h.PaneTop,l):Lerp(o,.42*n),h.PaneMid:Lerp(o,.3*n)
local r=h.PaneMid:Lerp(h.PaneBottom,l):Lerp(o,.2*n):Lerp(h.AccentDeep,.08)
if i<.5 then
return p:Lerp(q,i*2)end
return q:Lerp(r,i*2-1)end
local function b4()
return ColorSequence.new{ColorSequenceKeypoint.new(0,a6(0)),ColorSequenceKeypoint.new(.5,a6(.5)),ColorSequenceKeypoint.new(1,a6(1))}end
local function bi()
local i,j=a6(.5),h.Accent
for k=1,20 do
if b.Contrast(j,i)>=b.READABLE then
break end
j=j:Lerp(h.TextPrimary,.1)end
return j end
local function bj()
return ad(0,h.BorderTransparency-.12)end
local function ci(i,j,k,l)
i.BackgroundColor3=aq(1,1,1)
f(i,{BackgroundTransparency=l and"WindowClear"or"PaneTransparency"})
local m=al(i,j)
local n=f(a("UIGradient",{Rotation=115},i),l and aW("Window",115,b_)or aW("Popups",90,b4))
if l then
f(n,{Transparency=function()
return aO(0,.05*(1-h.Calm),1,.08*(1-h.Calm))end})end
local o=f(ao.Border(i),{Color="Rim",Transparency="BorderTransparency"})
a("UIGradient",{Rotation=110,Transparency=aO(0,0,.45,.72,1,.4)},o)
local p=c4(i,j*4,.35,k-1)
local q=bJ(i,j,"EdgeTransparency",k)
return{Corner=m,Border=o,Specular=p,Edge=q}end
local function c5()
return 1-h.CardFill end
local function c6()
return b.Current.paint.Borders and.4 or.68+h.BorderTransparency*.3 end
local function cJ(i)
return function()
return b.Painted[i]and aq(1,1,1)or h.Deep end end
local function cK()
return.5+.28*ad(bw(),h.Field.G)end
local function c7()
local i=not b.Painted.Window and ad(bw(),ae(h.Field.G*2-1,0,1))or 0
return h.Glyph:Lerp(h.Deep,.4*(1-i))end
local function bK()
return if b.Current.paint.Borders then h.Rim else h.Rim:Lerp(h.LensTint,ad(bw(),.85))end
local function bk(i,j,k)
local l=ci(i,j,k)
f(i,{BackgroundTransparency="PopupClear"})
return l end
local a7,a0,bx,aQ=1,2,3,4
local function bL(i,j)
local k={t=-1}
k.Clip=a("Frame",{Name="Join",BackgroundTransparency=1,ClipsDescendants=true,Visible=false,ZIndex=j},i)
k.Ring=a("Frame",{BackgroundTransparency=1,AnchorPoint=ab(.5,.5)},k.Clip)
local function l(m,n)
local o=a("Frame",{BackgroundTransparency=1,Position=c(n,n),Size=d(1,-n*2,1,-n*2),ZIndex=m},k.Ring)
a("UICorner",{CornerRadius=am(.5,0)},o)
return a("UIStroke",{},o)end
k.GlassStroke,k.RimStroke=l(1,0),l(2,1)
f(k.RimStroke,{Color="Rim",Transparency=bj})
f(k.GlassStroke,{Color=function()
return a6(ad(0,k.t))end})
function k.Place(m,n,o,p,q,r,s,t,u)
m(k.Clip,"Visible",p>=1)
if p<1 then
return end
local v=3
local w=if n<=a0 then not o else o
local x,y,z,A
if n%2==1 then
x,y=w and q-p or s-v,n==a7 and r or t-p
z,A=w and 0 or p+v,n==a7 and p or 0
m(k.Clip,"Size",c(p+v,p))else
x,y=n==aQ and q or s-p,w and r-p or t-v
z,A=n==aQ and p or 0,w and 0 or p+v
m(k.Clip,"Size",c(p,p+v))end
m(k.Clip,"Position",c(x,y))
m(k.Ring,"Position",c(z,A))
m(k.Ring,"Size",c(p*2,p*2))
m(k.GlassStroke,"Thickness",math.ceil(p*.45)+v+2)
local B=af(ae((y+p/2)/ad(1,u),0,1)*20+.5)/20
if B~=k.t then
k.t=B
k.GlassStroke.Color=a6(B)end end
return k end
local function bM(i,j)
f(i,{BackgroundColor3=cJ"Cards",BackgroundTransparency=c5})
ao.Corner(i,j,"CardCorner",12)
f(a("UIGradient",{},i),aW("Cards",90))
return f(ao.Border(i),{Color="Rim",Transparency=c6})end
local function a1(i,j,k)
local function l()
return not k and b.Painted.Fields end
f(i,{BackgroundColor3=function()
return l()and aq(1,1,1)or h.Field end,BackgroundTransparency=function()
if l()then
return.12 end
return ah(h.FieldTransparency,.5+.4*ad(bw(),h.Field.G))end})
ao.Corner(i,j,"ButtonCorner",9)
local m=a("UIGradient",{Transparency=aO(0,0,1,.35),Rotation=90},i)
if not k then
f(m,aW("Fields",90))end
return f(ao.Border(i,.78),{Color=bK})end
local function cL(i,j,k,l)
local m=e.Registry[i].BackgroundTransparency
local function n()
local o=m()
return k.Disabled and o+(1-o)*.5 or o end
f(i,{BackgroundTransparency=n})
return function()
l.TextTransparency=k.Disabled and.5 or 0
i.BackgroundTransparency,j.Transparency=n(),k.Disabled and.9 or.78 end end
local function cj(i,j,k,l)
local m=a("Frame",{Name="Fill",BackgroundColor3=aq(1,1,1),ZIndex=j},i)
f(a("UIGradient",{},m),{Color=k,Rotation=function()
local n=b.Painted[l]or b.Painted.Accent
return n and n.Angle or 0 end})
return m end
local function b5(i,j,k,l)
local m=f(a("Frame",{Name="Knob",AnchorPoint=ab(.5,.5),Size=c(j,j),ZIndex=l},i),{BackgroundColor3=function()
return(b.Current.paint.Knobs or h.Knob.G>.5)and h.Knob or aq(1,1,1)end})
if k then
al(m,k)end
f(a("UIStroke",{Transparency=.65},m),{Color=function()
return b.Current.paint.Knobs and b.Luminance(h.Knob)<.2 and aq(1,1,1)or h.Ink end})
return m end
local function ck()
if b.Painted.Tabs then
return.25 end
return if b.Painted.Accent or b.Painted.Window then.62 else.62+.04*math.ceil(ad(0,b.Luminance(h.Accent)-.5)*12.5)end
local function a2(i,j,k,l,m)
local n=f(a("Frame",{Name="Lens",AnchorPoint=ab(.5,.5),Position=ag(.5,.5),Size=ag(1,1),BackgroundColor3=aq(1,1,1),ZIndex=k},i),{BackgroundTransparency=ck})
al(n,j)
f(a("UIGradient",{Transparency=NumberSequence.new(0,m and 0 or.63)},n),aW("Tabs",0,aZ))
if l then
f(a("UIStroke",{ApplyStrokeMode=Enum.ApplyStrokeMode.Border,Transparency=.6},n),{Color="Accent"})end
return n end
local function by(i,j,k,l,m)
local n=a("Frame",{Name="Tile",AnchorPoint=ab(.5,.5),Size=c(k,l),BackgroundColor3=aq(1,1,1),ZIndex=j},i)
al(n,m or 8)
f(a("UIGradient",{Rotation=45},n),{Color=aZ})
return n end
local function c8(i,j)
local k=ad(i.AbsoluteSize.X,i.AbsoluteSize.Y)
local l=f(a("Frame",{Name="Pulse",AnchorPoint=ab(.5,.5),Position=ag(.5,.5),Size=c(0,0),BackgroundTransparency=.72,ZIndex=j or 5},i),{BackgroundColor3="Accent"})
al(l,999)
ac(l,aa.Move,{Size=c(k*1.3,k*1.3),BackgroundTransparency=1})
at(aa.Move.Time,function()
l:Destroy()end)end
local function cl(i,j,k)
local l=a("TextButton",{Name=j,BackgroundTransparency=1,AnchorPoint=ab(1,0),Position=d(1,-g.PagePadding-k*g.HeaderButton,0,14),Size=c(g.HeaderButton,g.HeaderButton),ZIndex=20},i)
local m
local function n(o)
if not m then
m=f(a("Frame",{Name="Plate",AnchorPoint=ab(.5,.5),Position=ag(.5,.5),Size=d(1,-6,0,24),BackgroundTransparency=1,ZIndex=20},l),{BackgroundColor3="LensTint"})
al(m,7)end
ac(m,o and aa.Hover or aa.Leave,{BackgroundTransparency=o and.8 or 1})end
local o=a("UIScale",{Scale=1},l)
l.MouseEnter:Connect(function()
n(true)
ac(o,aa.Enter,{Scale=1.08})
ar"Hover"end)
l.MouseLeave:Connect(function()
n(false)
ac(o,aa.Leave,{Scale=1})end)
l.MouseButton1Down:Connect(function()
ac(o,aa.Press,{Scale=.9})end)
l.MouseButton1Up:Connect(function()
ac(o,aa.Enter,{Scale=1.08})end)
l.MouseButton1Click:Connect(function()
ar"Press"end)
return l end
local function c9(i,j)
local k=a("TextButton",{Name="Close",BackgroundTransparency=1,AnchorPoint=ab(1,0),Position=d(1,-12,0,10),Size=c(18,18),ZIndex=30},i)
local l=f(a("Frame",{Size=ag(1,1),BackgroundTransparency=.9,ZIndex=30},k),{BackgroundColor3="LensTint"})
al(l,6)
local m=f(a("Frame",{AnchorPoint=ab(.5,.5),Position=ag(.5,.5),Size=c(9,2),ZIndex=31},k),{BackgroundColor3="TextSecondary"})
al(m,1)
k.MouseEnter:Connect(function()
ac(l,aa.Hover,{BackgroundTransparency=.76})
ac(m,aa.Hover,{Size=c(11,2),BackgroundColor3=h.TextPrimary})
ar"Hover"end)
k.MouseLeave:Connect(function()
ac(l,aa.Leave,{BackgroundTransparency=.9})
ac(m,aa.Leave,{Size=c(9,2),BackgroundColor3=h.TextSecondary})end)
k.MouseButton1Click:Connect(function()
j:ClosePopup()end)
return k end
local function bz(i,j,k,l)
local m=k.Axis~="X"
local n,o=m and i.Position.X or i.Position.Y,m and i.Size.X or i.Size.Y
local p={Whole=true,Late=true,value=0,velocity=0,target=0,targetFn=nil,length=k.Height or k.Width,press=0,pressVelocity=0,pressTarget=0,holdUntil=0}
local function q()
if p.targetFn then
return p.targetFn()end
return p.target end
local r=aE()
local function s()
local t=aj(p.velocity)
local u=ah(k.MaxStretch,t*k.StretchPerSpeed)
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
local y=ah(1,t/700)
l.ImageTransparency=k.FlareRest-(k.FlareRest-k.FlarePeak)*y end end
local t,u=-1,0
function p:Step(v)
if t~=ak.frame then
t,u=ak.frame,q()end
local w=u
self.value,self.velocity=ak.Solve(self.value,self.velocity,w,as.Move,as.Give,v)
self.press,self.pressVelocity=ak.Solve(self.press,self.pressVelocity,self.pressTarget,as.Quick,as.Give,v)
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
local function cM(i,j)
local k=a("Frame",{Name="Chevron",AnchorPoint=ab(.5,.5),BackgroundTransparency=1,Size=c(10,10),ZIndex=j},i)
local l={}
for m,n in ipairs{45,-45}do
l[m]=a("Frame",{AnchorPoint=ab(.5,.5),Position=d(.5,0,.5,m==1 and-2 or 2),Size=c(6,1.5),Rotation=n,ZIndex=j},k)
ay.Add(l[m])end
return k,l end
local function da(i,j)
local k=a("Frame",{Name="Check",AnchorPoint=ab(.5,.5),Position=ag(.5,.5),BackgroundTransparency=1,Size=c(12,12),ZIndex=j},i)
local l=f(a("Frame",{AnchorPoint=ab(.5,.5),Position=c(2.9,7.3),Size=c(0,2),Rotation=45,ZIndex=j},k),{BackgroundColor3=aD})
local m=f(a("Frame",{AnchorPoint=ab(.5,.5),Position=c(7.3,5.6),Size=c(0,2),Rotation=-50,ZIndex=j},k),{BackgroundColor3=aD})
al(l,1)
al(m,1)
ay.Add(l)
ay.Add(m)
local n=0
local function o(p,q)
n+=1
local r=n
if q then
l.Size=c(p and 4.5 or 0,2)
m.Size=c(p and 9 or 0,2)
return end
if p then
ac(l,aa.Press,{Size=c(4.5,2)})
at(.08,function()
if r==n then
ac(m,aa.Exit,{Size=c(9,2)})end end)else
ac(m,aa.Exit,{Size=c(0,2)})
ac(l,aa.Exit,{Size=c(0,2)})end end
return k,o end
local av={SessionStart=os.clock(),Fps=0,Ping=nil,Region="--",Listeners={},Running=false}
function av.Strength(i)
if not i or i<=0 then
return 0 end
if i<=g.PingGood then
return 3 end
if i<=g.PingFair then
return 2 end
return 1 end
function av.StrengthColor(i)
if i>=3 then
return h.Accent end
if i==2 then
return h.Warning end
return h.Danger end
function av.Clock(i)
i=ad(0,af(i))
return string.format("%02d:%02d:%02d",af(i/3600),af(i%3600/60),i%60)end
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
av.Ping=c3()
av.Tell()end
local function j()
if e.Unloaded then
return end
i()
av.Timer=at(1,j)end
task.defer(j)end
local cm,a8={},nil
function av.CountFrames(i,j)
cm[i]=j or nil
if next(cm)==nil then
if a8 then
a8:Disconnect()end
a8=nil elseif not a8 then
local k,l,m=0,0,.25
a8=bb.Heartbeat:Connect(function(n)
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
if a8 then
a8:Disconnect()end
a8=nil
if av.Timer then
task.cancel(av.Timer)end
av.Timer=nil end
local bN=aM.."/setup.json"
local aA={TabOrder={},Folds={},FontFamily="Gotham",Pill=""}
local function bl()
if typeof(writefile)~="function"then
return end
pcall(function()
if typeof(isfolder)=="function"and typeof(makefolder)=="function"and not isfolder(aM)then
makefolder(aM)end
writefile(bN,bV:JSONEncode(aA))end)end
local function db()
if typeof(readfile)~="function"or typeof(isfile)~="function"then
return end
pcall(function()
if not isfile(bN)then
return end
local i=bV:JSONDecode(readfile(bN))
if typeof(i)~="table"then
return end
for j,k in pairs(i)do
if typeof(k)==typeof(aA[j])then
aA[j]=k end end end)end
local function dc()
aA.FontFamily,aA.Pill,aA.SoundEnabled,aA.SoundVolume,aA.TabOrder,aA.Folds="Gotham","",true,.6,{},{}
if typeof(delfile)=="function"and typeof(isfile)=="function"then
pcall(function()
if isfile(bN)then
delfile(bN)end
if isfile(bY)then
delfile(bY)end end)else
bl()end end
function e:SetLanguage()
return true end
function e:T(i)
return i=="factory_reset"and"Factory Reset"or i end
local bO={{Name="Gotham",Font=Enum.Font.Gotham,Weights={400,500,700,900}},{Name="Builder",Font=Enum.Font.BuilderSans},{Name="Roboto",Font=Enum.Font.Roboto},{Name="Nunito",Font=Enum.Font.Nunito,Label=11},{Name="Ubuntu",Font=Enum.Font.Ubuntu},{Name="Source",Font=Enum.Font.SourceSans,Label=12},{Name="Titillium",Font=Enum.Font.TitilliumWeb,Label=12},{Name="Josefin",Font=Enum.Font.JosefinSans,Label=11},{Name="Oswald",Font=Enum.Font.Oswald,Label=12},{Name="Merriweather",Font=Enum.Font.Merriweather,Room=1.08},{Name="Fredoka",Font=Enum.Font.FredokaOne,Weights={400}},{Name="Mono",Font=Enum.Font.RobotoMono,Room=1.12}}
for i,j in ipairs(bO)do
j.Family=Font.fromEnum(j.Font).Family
j.Weights=j.Weights or{400,700}
b.Fonts[j.Name]=j end
local cn={[100]="Thin",[200]="ExtraLight",[300]="Light",[400]="Regular",[500]="Medium",[600]="SemiBold",[700]="Bold",[800]="ExtraBold",[900]="Heavy"}
local function bP(i,j)
return Font.new(i.Family,Enum.FontWeight[cn[ae(af(j/100+.5),1,9)*100]])end
local function dd(i)
if i.Learned then
return true end
local j,k=pcall(function()
return bW:GetFamilyInfoAsync(i.Family)end)
if not j or typeof(k)~="table"or typeof(k.Faces)~="table"then
return false end
local l,m={},{}
for n,o in pairs(k.Faces)do
local p=typeof(o.Weight)=="EnumItem"and o.Weight.Value or tonumber(o.Weight)
if p and cn[p]and not l[p]then
l[p]=true
ai(m,p)end end
if#m==0 then
return false end
table.sort(m)
i.Weights,i.Learned=m,true
return true end
local function b6()
local i=b.Current
local j=b.Fonts[i.font or aA.FontFamily]or bO[1]
local k=i.set.Weight or 500
local l=ah(900,k+200)
local m=j.Name..k
e.FontFamily=j.Name
if ax.Id==m then
return false end
ax.Id=m
ax.Bold,ax.Medium=bP(j,l),bP(j,k)
ax.Mono=if j.Name=="Mono"then ax.Bold else bX
ax.Room=(j.Room or 1)*(1+ad(0,l-700)/200*.08)
e.Scheme.Font,b.Synced.Font=ax.Bold,ax.Bold
return true end
function e:SetFontFamily(i)
local j=b.Current
if j.font and not self:_mayRestyle()then
return true end
aA.FontFamily=(b.Fonts[i]or bO[1]).Name
bl()
if j.font then
j.font=nil
b.Save()end
if b6()then
ao.Apply()end
bg()
return true end
do
local i,j,k=12,124,15
function aa.Pour(l,m,n,o,p,q)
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
local E=ae(C/2,ah(C,i),j)
local F=l:ToLocal(aH:GetMouseLocation()).X
if F<x.X or F>y.X then
F=(x.X+y.X)/2 end
local G=E/2+ah(k*.8,(C-E)/2)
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
local M=bv(I,20,"ShadowTransparency",0)
M.AnchorPoint=Vector2.zero
local N=z and{bL(I,3),bL(I,3)}or{}
local O=aE()
local P,Q=t and 2 or 4,t and 4 or 2
local R,S=ad(1,aj(w[P]-A)),p
local T={F-E/2,A,F+E/2,A}
local U,V={0,0,0,0},{T[1],A,T[3],A}
local W=true
local X={Shell=H}
function X:Step(Y)
local Z=aj(T[P]-A)/R
V[P],V[Q]=W and w[P]or A,W and Z>.86 and w[Q]or A
local _=ae(if not W then Z*1.1-.25 elseif D then Z*1.1 else Z*1.25-.12,0,1)
if W then
_=D and _^.6 or _*_*(3-2*_)end
V[1]=F-E/2+(w[1]-F+E/2)*_
V[3]=F+E/2+(w[3]-F-E/2)*_
local aw=false
for aB=1,4 do
local aC=V[aB]-T[aB]
if aj(aC)>.12 or aj(U[aB])>3 then
T[aB],U[aB]=ak.Solve(T[aB],U[aB],V[aB],W and aB%2==0 and as.Move or as.Quick,1,Y)
aw=true else
T[aB],U[aB]=V[aB],0 end end
return aw and(W or aj(T[P]-A)>3)end
function X:Render()
local Y,Z=af(T[1]+.5),af(T[2]+.5)
local _,aw=ad(Y+2,af(T[3]+.5)),ad(Z+1,af(T[4]+.5))
local aB,aC=_-Y,aw-Z
local aF=aj((t and aw or Z)-A)
local aG=W and ah(28,aB*.34)*ae(1.3-2*aC/p,0,1)or 0
local aN=af(ah(ad(s,aG),aB/2,ad(aC,4))+.5)
local aR=z and af(aN*ae(1-aF/6,0,1)+.5)or 0
local aU=t and Z or Z-aR
O(m,"Position",c(Y+J,aU+K))
O(m,"Size",c(aB,aC+aR))
O(r,"CornerRadius",am(0,aN))
local aV=af(ae(1-aj(T[P]-A)/R,0,1)*18+.5)
O(L,"Position",c(0,w[2]-aU-B*aV))
O(L,"Size",c(q and o or aB,S))
O(L,"Visible",aC>26)
O(M,"Position",c(Y-20+J,aU-20+K))
O(M,"Size",c(aB+40,aC+aR+40))
for a3,a4 in ipairs(N)do
local a9=if a3==2 then y.X-_ else Y-x.X
local ba=af(ae(ah(a9,aC*.5,k*(1-aF/4)),0,k)+.5)
a4.Place(O,t and bx or a7,(a3==2)~=t,ba,Y+J,Z+K,_+J,aw+K,t and 4000 or aC+aR)end
if not W and not X.gone and aj(T[P]-A)<=3 then
X.gone=true
task.defer(function()
if X.Gone then
X.Gone()end
H:Destroy()
if e.Unloaded or not n.Parent or n:FindFirstChildOfClass"UIScale"then
return end
local a3=a("UIScale",{Scale=1.025},n)
ac(a3,aa.Move,{Scale=1})
at(aa.Move.Time,function()
a3:Destroy()end)end)end end
function X.Fit(Y,Z)
if not Z then
Y=ah(Y,t and w[4]-8 or l.Holder.Size.Y.Offset-w[2]-8)end
if Y==S and(not Z or Z==w[2])then
return end
S=Y
if t and not Z then
w[2]=w[4]-S else
w[4]=(Z or w[2])+S end
if Z then
w[2]=Z end
R=ae(aj(w[P]-A),1,R)
ak.Wake(X)end
function X.Close()
W,m.Interactable=false,false
ak.Wake(X)end
X:Render()
ak.Wake(X)
return X end end
local bm,bQ,bR,cN,cO,cP,aF,co
do
local i="iVBORw0KGgoAAAANSUhEUgAABAAAAAEYBAMAAAAwjpnhAAAAG1BMVEX///////////////////////////////////8HBRbfAAAACXRSTlMAKFB9r+taqv8mVsscAAAcaUlEQVR42u1dPXPcRrY9AKmmI7vJQHa0DzMBxdA/wT/B8UbQBEOFJAPtWAHXYiDPMpCYPWqCITbZ2OvV5rIk59RXFTnBEPrYKlvBqCnZr5awDbygu9EXPRiSkvbVC3BPlaTRDNBfuH37nntvNwBGoxEEEsXbz/H7PoD5L/DbvQh5CiCQKI693x6YP3fNzaG51n5+HiF/acp4Zu59KFH88iV+vfMFfrv/OX5/RO4JJIo35NonpGz7+1tzz8sv8NsPX+LXb73flfl84Uv8+h1puzL//vIlfv27+f+8KeM7rw1N7n/Ic6DZYAFgAWCwADBYABgMBoPROD9AaDgm5biWAysAc4YHX/gSv/7jc/z+2PDSZ4bDWj45T+6134cR8n8Z7urz1GPz502E/IXhwPcNbz4m/DbwOOy3hHc/83iw/xvl8bb9T0g7Kcduav/ZBmAjkMECwGABYLAAMBgMBqNZfgDLH20s/LkXr6Yc9M4X+O17wmGPSRzbj5Nbnmzj2P809dgybfz8GanD5+AWlovD49m0jSBlpuTeecOv92mnSRv+1fD+sw3ARiCDBYDBAsBgAWAwGAxGs/wAln9Sf8D3hIsGJGa973HcZybv3HLcOZL37ue873u89iHh0Y89nqu8+9+QmL3ltD7/fenl9Nsyfib9+47EyZVpx5OG959tADYCGSwADBYABgsAg8FgMJrlB5gzPPQxyXn3Y+J2f/sPJrf8occzHxgO+oJwWspT52ti5ZRn+zw59PgsCMd+WbOHXnl10DJsLH3uc/z+lPD1fVJ3k/vPNgAbgQwWAAYLAIMFgMFgMBjN8gP4nPGxt0fd/mb3lz8l+e3HHk99bH6/4+W4/0zy6v14NuWxDzwui5oyvvX4scUFUi/No/c/0/bVceam9Z9tADYCGSwADBYABgsAg8FgMJrlB6Dn5f3Ly2/3c8gpz/X3nM8TDkrPvafxaHpGneXYNu/9ufkzK6ZOc9x9/k7rp5z8kbf//h7pI+XYTe4/2wBsBDJYABgsAAwWAAaDwWA0yw8wR/a9v/Ti1cfeeXr0vPwXJG7+xsulpzFoe6/dQ1+X8055bN25dqFXdt1+evrbQ+8sP//cvbCmrU3tP9sAbAQyWAAYLAAMFgAGg8FgNMsPQPPev4U7T+4F2QdPuaOfv055aUjO05vzeHJaw3mDmt9D8s69Z179LwjP9cu84J3JX/fePxvHf1Lzjr+m9p9tADYCGSwADBYABgsAg8FgMJrlBwi899/d9+LNlOs+IWfl7cOdcffkjHPyAu899995HHauJsf+Xg0Pfu7ltVfWMu9sv5+9c//pOXkXPL7c5P6zDcBGIIMFgMECwGABYDAYDEYz/QAK1fPzH3k81L5Pz+5RD2fw1JeGK//dy5m3efVPyD76hzX1Uj4czHh3H83lT0n7fiDv/rvr8XyF6vn+d0kdTe4/2wBsBDJYABgsAAwWAAaDwWA00w9wbN6P9y3c2fiPPa76xvDZO4TrWh7s55/freGyPxMO/Ii88/4ZaQPlqXM19aek3J+99/GlpC1PvDZa3v625rz+JvefbQA2AhksAAwWAAYLAIPBYDCa5wewPPMXkvNuuWpKeOYzwlN/IPnt/jv0Qo/bnhbLDma8n2+fNtKLy9+r2U8P0uYX5t/nXswepIy7mM4FaGL/2QZgI5DBAsBgAWCwADAYDAajmX4Aeg6ePUvugbfH3HJImvdel3d+l3DN0NsLb/mqPevumVe+5cnzpO7jGk79xIu5/+zlxd/zyg69WP63mH4nQBP7zzYAG4EMFgAGCwCDBYDBYDAYzfMDHHt72Z97+ef0d8slvyc8lvLZN+S8e1qG5bk23v2IxMPf1Jyb99iLx9PzDPdpBwgHp1z6qRdXD0m/7Dl5c9479prYf7YB2AhksAAwWAAYLAAMBoPBaJYfYK7mXfUvyBn4Kfk+RTWP/WXNeXtvzPf3yRn7d+Fy5S3nnSO5689r4uKUu77w9rTPezF3W/9bL/d+znvHXh2Xbnr/2QZgI5DBAsBgAWCwADAYDAajWX6AeRLbfl6TG3/f46D0jLv7hE9SjnqPxMSfeWfi75tr7B77O2SvuiJ1759SluXvT2e8Q8/W9fSUvfa0H03uP9sAbAQyWAAYLAAMFgAGg8FgNMsPQOPbL0gu+hyJZdPceMsv75D98288jhp4OfbPZuzDv1cT6647J4+CnqEPTMfE7Zn792e8/4/eQ7l1U/vPNgAbgQwWAAYLAIMFgMFgMBjN9ANQf4DNRX9qzsSn587TveePavLZQ8KjHxpO+v2MfHcbU39Yc/884bL++/vou/UsN35E8vRnvffvrfnuqXc+QJP7zzYAG4EMFgAGCwCDBYDBYDAYzfIDhF5M+njGO/AoB73v5dQfe7FwhWqcuu7d9ve9vezweLJ/Jj688uGV7b9b7wGJ1ytU3w0wT/jydw3vP9sAbAQyWAAYLAAMFgAGg8FgNMsPMF/DFe25+HXn2lNO/EvN/vSAvNvu6Zf49Z/kHXsK1f3pj8mf/RqOO0fi17QM+m69u6Revw4aU98nnN5/D2CT+882ABuBDBYABgsAgwWAwWAwGM3yA9iY+EvCh/3c+G9RjTtTruzz4NDLofc5qOWnD8hZeX83OesPPa5N75/3zu+/QM7YA6oxd8uL35L2+7F+G5f/oeH9ZxuAjUAGCwCDBYDBAsBgMBiMZvkBaGz5ey8f/iV5Px09D+9nw0lfkn/ve/ntc+S9efe8OLqC28P+xDsvP6w51y6oybu3mK/JnZ/33tt3z+PIdA//44b3n20ANgIZLAAMFgAGCwCDwWAwmuUH8PeX07ixf+68ve4t2eP+qGZ/vS2H5tfvexX78fjU47mhudeey3+ftIGeaQDC048Jx/7OO/+f5sS/8c7sb3L/2QZgI5DBAsBgAWCwADAYDAajWX6AeZKbrmoumPPOxT/28uK/q4l1W25613y+QPLn6f75fUzH4cu1ycu7rzvDz7ZvH9Xz9uYIP39EOLbv87C59U3uP9sAbAQyWAAYLAAMFgAGg8FgNMsPQHPj7bvujsk75uj+9pc1e9R9nmpz52ks3M+N9/nwI3JP6nHhlyQeTtuS1nDfhzUc+SmJx8/XtKPp/WcbgI1ABgsAgwWAwQLAYDAYjGb5Aea98+oUqjny9kz8CyT2TfPm7xLOmqKaGz9Hzqmb987he0HevXffe5ceCFd+a77zz8Xz4+j+2fl++22M/DnJk39Zc15f0/rPNgAbgQwWAAYLAIMFgMFgMBjN8gNcIDzXf7+dz0EfGK5p95q/Je+1u+PxUPruPHqvhT0nz49xBzNy5FOPH6ua32hM/rlp4y81+/ODGp7e1P6zDcBGIIMFgMECwGABYDAYDEaz/AD+u+hDbz+5fX/eY+8sPHpm/g/eu/Us6Jn5dz0eSnly3Tl6ATmnz56n9w+St3/s5fY/IvnuIcmz98/8V4QHz5MYfFP7zzYAG4EMFgAGCwCDBYDBYDAYzfIDXPgSv/7T5Lw/J3nvinDhl2R/+kMvt93msz8ke+OVx4ln7aNPCYdNPQ6sUN3/Tjn5vse1KY+ndRyTmD59D6CfD9Dk/rMNwEYggwWAwQLAYAFgMBgMBoPBYDQEQfmpmyXvXYr449S94vInr85V4AfUO6OOuhKrl4rYfKBX6ttEPPBKw+Bc3QC8C/WgTA3N9NfdwTnHVNdT7Z2I8QEPjgjAwnUcvG9Bqy3/XrEhARSHyXvce+7HP6OOup4sXAfw4469c6v8wV3ZkzhIILaQX6s2D+dpoNiauu7KH66VfxP0cZBUv+7n12oLrKlWbMia9tXdf17M25LXgZU4Oe0JifXF8svJNh3dln+vfjYILlVLXG1VbwSAFnCp0u2yN39aPHXkZ9QBrAPSv/Y6AHxmr+y4X5bLTkjgErABhGs71fGdMTBnU+zu4idplHtNmWqdqL15g7SNfCuB0LXGjEH4zeF7KwHrB+jIIq2rEVdatiUd9/yxtFYZ3SLFSuy1Uz8d7/lj6arf+yINYtqc8IapeBGITmn5hkShCuXVASzIAhe9azvA5MiNaFSMDZwf5DImKlgTspiQu0ULxeQI1c4BotuNvRqy8Xg8rj6FIdqLYRujqQGXQFcGXaeEg5phl4WyI0G/xaTSL4licqQQLH+oI0hEOBwijKfnmXsGladBBmkDxeFuRQIWJCYKqjhCQAWlBQBLsbcEHQ69KaFbIaLTG74gMflKFf1qHQDWcZhOd+Jg+/am7Z/AycAgRXlzvn0TFzs43E4DIjjF4fbtXnVqiNWtdnul69UxGAy8pTxLASD35mZcKAHRlkE7ni0A3V6Ew5sIb3Sn+rEDJOT/k6+2b/fHmJaVdxSADvIkq1MBHUx6qRm2/M846Gm4QRIbsjhMMFTk5nVMdmSugpMjfEqLKg42lVdHgCSrTFg72h3kvcqo976pTLt1s5rcrtQBLMg8iaY6+WMCZH82MtxB6maprTvKkKVhlCdIXN8ibWHspnRqdFoA0D51yIX+dbypJy5teOFfGwOegum1JSZJliL0a5kkHeRkmdBjMNh0c1f0+gbfxOcXABEVI2CoplWAzN2iPXJtd4O0IXGYANlNJ4ULMt8OMRpC3k7J9JTFYZLdVETcV7vdtRxQQXe1SzRnGAMiqujO7lZLBu2KkrENq9QBrGMkkFU7sYYddGOcYMF0VnQN4nLklAD2gFdAXLjBMWvrkIjtlQjFeKz8SSdWr5LBCwMAyAdZGgCIKipOBcjGqqALhqcCpTaydsdAuFaZjdsiwsiSGKHHQMRwc1dslWUFK/G5BWADPyVAdguXpgQgO/3+K9JYatlmOSTrGCHWM3vopqeQRQJkyq34V1rttgSggnbLiHqBWHcmRJ4462i1rf91XVp38jGkKmBB5gmQ+lIM0V4GrN4K2iXc4AcxCkBByFIAYqu/MxVQtXs4GPTH1QVzdau1tOLsmyKIgSirsfJ0dQNVlAuGbyYixuuxntnjo4p2jHI9LhvGKNNj0FkBdm0DO7Sg5fMKwKrMdwDgJA1u+DZa6jpSp+oiTOwgWT0kZJ4gyoE0QOYsvACvAGDPiXsEACNg6FZ+YNmoAIycqhYtFOODzbEzNIR0a2tGrch1jKYCXAKZXmYTxJgR/1qVwUp/C1jpb8nwqlsWIHrfxIAT2w4m2wmAQWXB1GzBt3A/6vejAAAUnVFJMNU6z2jN/2KkY3C7KsoZYozQkXqwojwRV2NEcA0UUWFX6d5mjUKvFwDRstOJ2oHdbtlC0/6LlwFoxYkaQpgd6Wcb4BUEMiAJYvK8A11MUX4hkI9fjxMgG7+emI6eINQqIJ8kIkLibLFBkg2G5aAbaRqOPJlakHmCGD4pUjhRZPkdE+h7tYFacpzYSf+GDC6RKkRklx5qGCy0tDVekqMCy7iiP96ozEoBFIhtyzVSdU7HBxRknljzWOAVwiUJhQQY6ukUwBHC7NYUHZ7hB+iUpmqWRstOpvsHibbyTQOXlgDRrtgxIQiv39syhEoBSPVllJLppYLYfyNT7cCtXWm0jOFWGCfbKM0da4shG25ITYJ1HcYHRurQK0PuO7sUoD52wjeo+GWqDlGip0MkWJBAsLZTim2HLD1by67a/BqAK5FdjDIlu+Y5hatRhQmkUy5IqE/OabIrKBl/hCLQzVOIITHJAWTqY2NTu6tPziMAIYCIrqdGrBda0B6alS2jbbN0tiFrFZTUxl5iL5N09Zx2QiawKtbei6FVAaRZHfyU6Ouym0YFlHVUV2htAUTZezhENbnJe71er2cHrgAu42ATF5GpchkmS0/oXA/XAGBXlfaoQhuTXq/XO0JLaysyerL6BBIE52ymRILlCEeGUCZIkGKwbUxLAHEOLJSKSYlzCYAol3GnxnEZr8cwFoF5DrvjI+PwGJ3eykL3Ss8kIgBx1SIqEMOqWK1utZgZK0BYvSSifMdelxm9KwvPriYKQOB/qqtUOeJBuRhrO1qcvkbGAGSeaEteGLU7ciXsWfp2GT/pD7dKXbSbQq8VtxUK51nsbiABLnYrjgFX0NnIESL/aznO/9ZcQsSEl11etlGD8ywtoa/Gy1H7y2ATQQcoSn/sYM84PM7wO2bmWWdKEK9FYS0ERdZJo2KJ9epUQDGyTRy566zXqDLJk4oCAJbajjGKXgwnACWhWnZ/z0ahWRCx2kJaQmF9Y9I+4hMn7kPbxB0cOl9GW+bI0rBNfRoFcB5drbVklgIjrTtlVq5mnRUznajF0I7Po1nCejVuzeuoOPjqHd3M2mbMq/PcrdSXSwHI0jC2KlZEzgwxKiCzFcdISlVsLGZRFW5bh7YAMkqtxYaUmVU7xDoM/Efd7/f7/Sjs9/v9vi09oKtvlRiKyAg4ACFPrPdnhxCSVGvjgjBFaVkP8WlEM5fU6ZEVwO7RQRLn3hhEdpAl0IveyS04XyqnqnGUfB0nGG5hKsrQ9S2YmoZ2YVzdQdcNYqY+iRPjDbBWlITME6T/5dYZaBPQGaOGJ5fXpVGc6DoGZYuCKjfcjIGli6W3XEFJYPhHICrqbL0aq8YNrfpYe4akx9k7GJXGW2CWr06AvDqXL/+BFN0C8Pp1AmSbnQhYsW1/ZXlgF6dHnjvIANyGKFshjJZR0jhNZC5MuChOxsmVdwgGrbbbbep3zLEMZGqKUIl2u92+dLo9tdRuy6Dd1n+3yiFRwaVYbJDVO4O0KjYEsa2cL8CyHaKK98o64rJFpo7QSFE2GAyU854n2MEasgQLOHGezBgQzsuVVTSKmeZJAKgwFlHhHGJZyQYTU0ppeouoqCjQqflbTA40wc92N8cKsWm7MgK32i77NMvnYgTNWJUKW+aJTSZ2EmRZChQJxCUMkLzDEhB4Ki/TXoR81tr4HhgiWNmSGJ19nbYCxLsGOOKchEky061JAuT4LAbEdechzLFciQlA5Y4FpGRl2cPKFl5ZfVuqXc0Gi9KMc0pBz8Re36UcYKV/w1csZKgnibZiq66IWgWQJ9Be8h0rU6aYwbYjgLtp/hUQFO+4BER5ipAGUZRc6S7KKQHIxr4FNi0dE4WlT44ALH1yhKClXJEACH8TSK2KLWCD3CLLjC9gIyCRR6uKcRmJqSMpW2TrCLp2ebLP9jK2tXtj5epxi0TmMiWvBovFWeaNxImS2opX9BmKKE+mJyiRP08PhHGCDEEbN0YJgO7iojZds7HR+gEQkD7NUAAjXImuBot2Wko6FeOKgOJEC+jZiQylEZh5xv2uQnuxxow8DwsYDBQGg8FAFfRak8Bxg4h0qWKL0q/auWFVgFksNN22qtiuwpkLvpZ17AXtdnul8jBkjtUbwBBYaoEqn9dYWsTrs0jAReCmKg6nbGXjDioc77XfaRqQecGIIgGwCSBciQHRXgR0YN/EkPcQ4zK2bZ+CWQpARFhaLOkRMudDdHYBhq8oM3pXFuBws6qzzo2s6uwvVdOqxORgk4SuRZQnVsVmpV9VGhY4LJ/XHmLY67SP2V9qTR1FORWsv07ITLTCGNmfAeBHMii3UyDfPqMnKgCy/lcJWV1kxUpAjeWgp09v0/3noPeVDpaMFfTSg2JysO3bo3m9DqIKoAOUSXAZJHa3PZGEArKdd3lcswUg643HlNW8CxG05lFGQt0tTLaTjIauMQJOFFDsOH4PVZqAeUL8BfY6q9uF77HRIzw+8rSx0oN4snk0OagMzO54fGYmnQsBRZ6ZMqIzVc96/R2xcaecD9mgP07DGFEx/mo78Y0qJ9LUdivtVKMADsZjS49LP5/odnsRmfLCxmuKDxIAYDB4L2tPBaZqgdSNyIKZcFlqu6otf61i3Zy2JqBzumvtoK9bMI+26mC2dWSDwV+RVBz2KhvjIoDs9nbi9+7MnpQhoAXPdC15cFLz3ZQAkB8Ge4DA4WBKa14kgXfi0xGeAsgT12w7BmKr3aapYmKj3W63L8UfqgFq3NYAsNrv9/v9r9GPvbZW5k15Yxldv+wijhdpP7WKdeaLZYERpQWXYn2dsGkAiqomEsFHnPsm2iB97/2PZZTpsnmIU0vP7BkL532KTx9RragETWKQfuzIKgAqh0bL6nXBLmcS6Ghba/k/IQA1KMnKJWeiW9nQrdXzRuqyAxsJIa6+oFTtq3+KAaD7p26H2BthnKUg6QxZGizHxq1nSjFzUxge/grU7CAKABLYwxrE1fcRAGuZOAurGl4x/K8yY203Nqx4RGVHTIA9nKE1p+UO6CCpKoAaWZLFmC5nIsJkPB4jjKl35T0FYNqv4QYg0KuMS/Jcbbn2Z0poz6v1/JI0rb1y9oatRWMVt8s1TESAxBA5CbcPES53Y9HdKL0IZoy0M995lyGQVRWAoUrh0nupgD29+IelRNUuPYUzEULblI+kSVZdKPOcF9rtNT2iNY8lCD3jE5bFmHKnFEApJ/KkzEfN1MW4g3x7MBikWBZr/xcawOaFblqFXSbpWJ6dqTCGCoEoh4gM1w6dhrOSq7nSstVhxp3ewRgKHYyGWL5SWncI2ytbbenSj0i2S1mHUZlEAWRKaLIUv98acKIWAGCtfGRJdenJTC0L9qu1ogxgjK33aWx0wTrwKaBEXNRJGs1iKaPKC3ZFiacVQKmfqFZS4YoRkyHCLZl/qACIM4lgmQ9OtnTcwjL2EAtk6NhAKRH7Uq3sjidjFQAoxuPJNTMRonywmegobFgmU2aGVI1L2nPLrRCkDoSeBaDCGNhNpvPuzm3QrgELMp/hA02nHlhRUtxBihUZbiEf6JQ1IQtjudSa1rSFQ3ymx3Tdcp5oWgGUqaoqpF/BTJIsBc72ugKhZ8j5j9wTANmhXhwAGKa4FOvdAaNy3oRXCyx3kK5GNlBKxb4U2cH2QAVAdDIYbJcDPEIGKB00K2vPNseqmBwMyNy0mXuuDgAxEmoBWFthFWfmiAR0ESUD+mklAfXkiNr99j97Ni113VkjIwz1AjQqKe5Pt6YWkXrBskm+HZf5OK0AgEyPAc0myDaVzdHbPSrG5/AGzQMFVvrAR33o/Cgz6Fci48cmW88yfKa/IVM6G24Fy3Z3gJ2e15fW1CdRsdByk3MGo9y7Hv+NSFmW6mp3fddK5jOnW9eXrm5ry+Mn6o2pUoACn8UJRIua2LUO0uRr3a0+Kq7uLI3W/pskoOI2vel2KY3yxjUAV8rEgABAtrlVuz1S1hpbFREdboU3rokNEjiR0woAuLm1dHW7OrJZv76ppwlApqTvtaw208lsSiZHXgrdVnjjjaSB4xMllwAELZoMQzTAx/RpLG9QNTMkee2narATJZe+OQ56slpHsFG5K0ujlavBojd5lrukb2mlN1Sz6/Z8un62Jr11Pfzm9fGiJLKYANmm3rlrB/jTdQDJ1/LfdWMiqa61Y+pStS5u1HgfszRa+ub1h53yEwK4SeouDqd1vxOxoRua187S2kQoq/s4bYllacZBPf05U6GsuFOce7vIT9VgNxUCGUhSB4C9QFbvGqLiPdfdCd2+gBYNcpnfJ5X2+CXWSuMRgqWWxGSnbDuNr6hU2/aySFBM7Voww628RSCULuM6S8PaMOpuimBJFskHCECA/wC6bX/X7/m3h4ut6R3D5/Q419QxvalaTOvhK9Sxe9bW6vpt2lNYbQFndGThOn7cgdhCr+bHK1HvtDGdOUqrLbLt/f9NAD7ogIipExneodrpOmpK6055aWlO5uA9+nbOtkw3ZDCzvOl2V7+ZOUoixgAMBoPBYLw7/hdvjxLdpBWLygAAAABJRU5ErkJggg=="
local j=aM.."/sheet1.png"
local k,l,m
k,l,m,bm=1024,6,40,40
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
function bQ(r,s)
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
function b.Cells(u,v,w,x,y)
if t==nil then
t=bQ(r,s)end
if not t then
return end
local z=f(a("ImageLabel",{Name="Cells",BackgroundTransparency=1,Image=t,ScaleType=Enum.ScaleType.Tile,TileSize=ag(1/v,1/w),Size=ag(1,1),ZIndex=x},u),{ImageColor3=function()
return h.PaneMid:Lerp(h.Deep,.72)end})
if y then
al(z,y)end end
function bR()
if p==nil then
p=bQ(j,i)end
return p end
function cN(u,v)
if not bR()then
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
return ab((w-1)*bm,l*m)end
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
local x=w and w.Stops[#w.Stops].color or h.Accent
if.2126*x.R+.7152*x.G+.0722*x.B>.85 then
return h.Ink:Lerp(h.AccentDeep,.25)end
return aq(1,1,1):Lerp(x,h.Calm)end
function cO()
return u"Toggles"end
function cP()
return u"Sliders"end
aF={live={},connection=nil}
local v=12
local w=.42
function aF.Stop()
if aF.connection then
aF.connection:Disconnect()end
aF.connection=nil
table.clear(aF.live)end
function aF.Release()
for x in pairs(aF.live)do
x.hovered,x.held=false,false end end
function b.Grain(x,y,z,A,B,C,D)
local E=bR()
if not E then
return nil end
local F=f(a("ImageLabel",{Name="Pixels",BackgroundTransparency=1,Image=E,ImageRectOffset=ab(B,0),ImageRectSize=ab(z*m/A,m),Size=c(z,A),ZIndex=y},x),D)
a("UIGradient",{Transparency=C},F)
return F end
b.ENDS=aO(0,0,.28,1,.72,1,1,0)
function b.Faint(x)
return x+(1-x)*.4*(h.Calm or 0)end
function b.Lit(x,y)
return function()
if x.Disabled then
return ColorSequence.new(h.Glyph:Lerp(h.Deep,.35))end
if x.Risky then
return ColorSequence.new(h.Danger:Lerp(aq(),.28),h.Danger)end
return y()end end
function b.RiskyText()
return h.Danger:Lerp(h.TextPrimary,.3)end
local x=aO(0,.75,.5,.3,1,0)
function co(y,z,A,B)
local C=bR()
local D=f(a(C and"ImageLabel"or"Frame",{Name="Pixels",AnchorPoint=ab(0,.5),Position=d(0,3,.5,0),Size=d(1,-6,0,m/2),BackgroundTransparency=C and 1 or 0,ZIndex=z},y),{[C and"ImageColor3"or"BackgroundColor3"]=A})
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
H(L,"ImageTransparency",1-af(ah(1,J)*N*40+.5)/40)end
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
if aF.live[G]then
return end
aF.live[G]=true
if aF.connection then
return end
aF.connection=bb.Heartbeat:Connect(function(J)
J=ah(J,.1)
local K=os.clock()
for L in pairs(aF.live)do
if not L:Step(J,K)then
aF.live[L]=nil end
L:Draw()end
if next(aF.live)==nil then
aF.Stop()end end)end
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
if J and aH:GetLastInputType()==Enum.UserInputType.Touch then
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
local cp,bS,cq
do
cp=aJ"SoundService"
local i="rbxasset://sounds/electronicpingshort.wav"
local j=22050
aA.SoundEnabled=true
aA.SoundVolume=.6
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
buffer.writei16(v,42+w*2,af(x/q*23000*ah(1,(o-w)/100)))end
return buffer.tostring(v)end
local m,n
bS,m,n={},{},{}
local function o(p)
local q=bS[p]
if q and q.Parent then
return q end
local r=k[p]
local s=bQ(aM.."/s1_"..p..".wav",function()
return l(r)end)
local t=a("Sound",{Name="FishyUI_"..p,SoundId=s or i,RollOffMaxDistance=0},cp)
t:SetAttribute("Speed",s and 1 or r[4])
bS[p]=t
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
aA.SoundEnabled=self.SoundEnabled
bl()end
function e:SetSoundVolume(p)
self.SoundVolume=ae(tonumber(p)or.6,0,1)
aA.SoundVolume=self.SoundVolume
bl()end
function e:PlaySound(p)
ar(p)end
function cq()
e.SoundEnabled=aA.SoundEnabled~=false
e.SoundVolume=tonumber(aA.SoundVolume)or.6 end end
local aU,a3,bT,aB,b7,cQ,cR
do
local i="iVBORw0KGgoAAAANSUhEUgAAAhwAAAAwAgMAAAAnYUuLAAAADFBMVEX////////////////1pQ5zAAAABHRSTlMAWqr/q1J2EgAABHBJREFUeNrtmLFv20YUxn9HMaJkDWYBB1DaoNKgpV3UApmtC9A/oEMSoJ08ZCjQRf+AIyZTt6p7Bi0BAmXJkG4xdDCQAt1YFOhSDQLaIiqQgYNS0Qql63BHi6I9KJabGKgfIPL4ESS/e+97794JLu3SNrKrt9LRlS9PYu/Milp3zUgMFjKP4f7Hn69N7GCg9cKMKlqP8tiWPjqnDzr9fr/f7wc5uDM3Z08/+lqHBvr723kOE4NjzxS7xe5GE9daa60nOVhrezuGprmppVjkME+/SZ9sTmrxBt6gbgalHH70mfHQ3nfwa9lASn8erGLV2ZXrW+YJH38jrdwzp4P0uiIBCtG2AjAeGEigEMG2WsU6IWJgxNuaNJNNeBys0IFmAFAJvRFAIQZoKsALzS+LLYBmeC5xyVtXAexEyQ5AaQwwrANEkKxizgIY+gAMH74cb8SjEjz72BkdA7sKoB4sXAB3BBD7aaXwDVZQxD6IGIh3AHjdntU34uHe/OKDm34KlKcm2oedFwB15UgR6FKWR13h+ugSlF4Bi5w8ixKETWFHrq+Potwri26qDxvtuRd2AFpGKQmwHYATAS1wAkigosAGa2nbIXiRFf1ofX/MVG+q28fyaAM4b+BpALRIGtUIlX2mBYsAVFrU1eorkwZULY9G9Yw6tfIQMYyMT2flvTbChiS7nIiUglitp9My7PXsrIpvwWNHSCM1eSyP0giSOqDRD+4pFOAr0C6gQcgTbvjk7rVvAFgcStEJ7KzuB+vz+LTYfQzgPIPGEJO2Ng8k9KZmyr4CbekWuwbLyHBZT9vd4iwVfW/vDHEpp/KgHpzMAwlw5ZR3tHLXw0bVVpLGcFxdn8dPs/Yt61ArD1oK9AsjgL2y8cMuwP2lLjUk/vJNEZFNnGn5WB7tWfEMdb0ZVuziOccJ6AD7iHlHsg8iAWhJ2Df1fd+mpTDlfKtb7KUti21OnDl0grfnUZnY6uHE6UqzizephTwHbwJQC2HX8HgOhQn2sGJNu9BUJlBbr4K4QB+4Yxxq5WGmOJIgcIdjHwnuK4BXfpqnSNAlbFFdFYiVhzuEsb8uD3E7FeHi0MqjFIFJ3Egetmc9JwH39W3A8SGSCnASWDhAI8q/dGoDNG3DrLduXITWWst7Zu22TZjCCylMoKZIWw/Tt0VQUxQUhcj0HwwCzsOy/UcltJko8UJEki4QlRF4hkeYxajFeLZ5rnS90dlZrNaIf+wy03rArI0WEFcBGiM4ugPAkyzG2OtfTUyJuHH3++om/sj3hZmL/ZUecLmwLDEx0PoHk6WteLO+sGX8nZzC4wCT/848t6dYYlv6yJaITfvT0/YNHbOnSVb3Ddy9dmIvgWtqyqb9qcsfTwD4LYs+NSnwGhh7j3589IuBv/rwAeSwBMZ1gN8fvnx83pvKZW5k95DH9TqLASLa/IvidPh2mhvw0Z/8dd3W65/tbiuDAUj1bv93EPI9/u9waf9r62g9uQAHtNbJBTg4FyQslzwuKI8AYt7/4aLYv/Gcw74ZhNS5AAAAAElFTkSuQmCC"
local j=aM.."/symbols2.png"
local k={"keyboard","check","triangle-alert","circle-x","bell","info","search","grip","chevron-down","chevron-up"}
aU,a3=27,10
local l
local function m()
if l==nil then
l=bQ(j,i)end
return l end
local n
function bT(o,p)
local q,r,s=b2(o),Vector2.zero,Vector2.zero
if q then
return{Url=q,ImageRectOffset=r,ImageRectSize=s}end
if n and o then
local t,u=pcall(n.GetAsset,o)
if t and u and u.Url then
return u end end
local t=table.find(k,o)
if t then
q,r=m(),ab((t-1)*bm,0)else
q,r=bR(),cN(o,p or"")end
return q and r and{Url=q,IconName=o,ImageRectOffset=r,ImageRectSize=ab(bm,bm)}or nil end
function e:SetIconModule(o)
n=o end
function e:ApplyIcon(o,p)
p=p or{Url="",ImageRectOffset=Vector2.zero,ImageRectSize=Vector2.zero}
o.Image,o.ImageRectOffset,o.ImageRectSize=p.Url,p.ImageRectOffset,p.ImageRectSize
return o end
function e:CreateIcon(o,p,q,r)
local s=self:ApplyIcon(a(q and"ImageButton"or"ImageLabel",{BackgroundTransparency=1,ScaleType=Enum.ScaleType.Fit}),o)
for t,u in pairs(p or{})do
if typeof(u)=="function"or typeof(u)=="string"and t~="Name"and br(u)then
f(s,{[t]=u})else
s[t]=u end end
s.Parent=r or s.Parent
return s end
function aB(o,p,q,r,s)
local t=bT(p,q)
return t and e:CreateIcon(t,{Name="Icon",AnchorPoint=ab(.5,.5),Size=c(r,r),ZIndex=s},false,o)end
function b7(o,p,q)
local r=aB(o,"chevron-down",nil,15,p)
if not r then
local s,t=cM(o,p)
s.Position,s.Rotation=d(1,-16,.5,0),90
for u,v in ipairs(t)do
f(v,{BackgroundColor3=q or"TextSecondary"})end
return function(u,v)
ac(s,v and aa.Now or aa.Move,{Rotation=u and-90 or 90})end,s,t,"BackgroundColor3"end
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
r.ImageRectOffset=ab((table.find(k,s and"chevron-up"or"chevron-down")-1)*bm,0)end
if v or not e.Toggled then
return x()end
ac(r,aa.Press,{Size=c(15,1)})
at(aa.Press.Time,function()
x()
if w~=t then
return end
ac(r,aa.Move,{Size=c(15,15)})end)end,r,{r},"ImageColor3"end
function cQ(o,p)
local q=aB(o,"check",nil,14,p)
if not q then
local r,s=da(o,p)
return s end
q.Position,q.ImageTransparency=ag(.5,.5),1
f(q,{ImageColor3=aD})
return function(r,s)
if s then
q.ImageTransparency=r and 0 or 1 else
ac(q,aa.Hover,{ImageTransparency=r and 0 or 1})end end end
b.BAR_CELLS=aU
function b.Bar(o,p,q,r)
local s=m()
local t=a(s and"ImageLabel"or"Frame",{Name="Bar",BackgroundTransparency=1,ZIndex=p},o)
if s then
t.Image,t.ImageRectOffset=s,ab(0,bm)end
f(t,{[s and"ImageColor3"or"BackgroundColor3"]=q})
return function(u,v,w,x,y)
r(t,"Visible",v>0)
r(t,"Position",c(0,u))
r(t,"Size",c(v*(x+2)/w-2,4))
if s then
r(t,"ImageRectSize",ab((v*a3-2)*2,8))end
r(t,s and"ImageTransparency"or"BackgroundTransparency",y)end end
function cR(o,p,q)
local r,s=aU*a3,aE()
local t=a("Frame",{Name="Fuse",BackgroundTransparency=1,Size=c(r,4),ZIndex=q},o)
local u,v=b.Bar(t,q,"TextMuted",s),b.Bar(t,q,function()
return p end,s)
u(0,aU,aU,r-2,.78)
return t,function(w)
v(0,w,aU,r-2,0)end end end
local bn,aN,bA,cr,aw,a4,aV,bU,cs,cS,b8,bo,aC
do
bn={}
function aC(i,j)
local k=i and table.find(i,j)
if k then
table.remove(i,k)end end
aN={}
aN.__index=aN
local i={Frame=true,Card=true,Container=true,Instance=true,Holder=true,Page=true,Scroller=true,Sides=true,Button=true,Label=true,TextLabel=true,ImageLabel=true,TextLabel=true,VideoFrame=true,ViewportFrame=true}
local j={}
function bA(k)
local l=setmetatable({W=k,Built=false,Queue={},Tracks={},Scope=c0(true)},aN)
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
local l=a5
a5=self.Scope
local m,n=pcall(k)
a5=l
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
local k,l=self.Queue,a5
self.Queue,self.Building=nil,true
a5=self.Scope
for m,n in ipairs(k)do
local o,p=xpcall(n,debug.traceback)
if not o then
warn("[FishyUI] could not build a control: "..tostring(p))end end
self.Attach()
a5,self.Building=l,false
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
cd(self.Scope)
self:CatchUp()end
function aN:Drop()
self.Built,self.Scope.hidden=true,true
aC(bf,self.Scope)
for o in pairs(table.clone(self.Scope.Members))do
bE(o)end end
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
function a4(o,p)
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
local q=f(a("ScrollingFrame",{BackgroundTransparency=1,LayoutOrder=3,CanvasSize=d(),AutomaticCanvasSize=Enum.AutomaticSize.Y,ScrollBarThickness=3,ScrollingDirection=Enum.ScrollingDirection.Y},p.Parent),{ScrollBarImageColor3="Glyph"})
a("UIPadding",{PaddingLeft=am(0,5),PaddingRight=am(0,5),PaddingTop=am(0,1)},q)
p.Parent=q
function self.Fit()
q.Visible=p.Visible
q.Size=d(1,10,0,math.ceil(ah(p.AbsoluteSize.Y/self.W.Scale.Scale+2,ad(40,(self.MaxHeight or 9999)-(self.Tabbox and 65 or 55)))))end
for r,s in ipairs{"AbsoluteSize","Visible"}do
p:GetPropertyChangedSignal(s):Connect(self.Fit)end
self.Fit()end)end
function bo(o)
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
bo(self)end end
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
bn.KeyPicker(self._box,self,o,p)
return self end
function j:AddColorPicker(o,p)
bn.ColorPicker(self._box,self,o,p)
return self end
function j:AddSettings(o)
return self.Settings or bn.Settings(self._box,self,o or{})end
local function o(p,q,r,s,t)
local u=a("Frame",{Name="Accessories",BackgroundTransparency=1,AnchorPoint=ab(1,.5),Position=d(1,0,.5,0),Size=ag(0,1),AutomaticSize=Enum.AutomaticSize.X,ZIndex=3})
a("UIListLayout",{FillDirection=Enum.FillDirection.Horizontal,HorizontalAlignment=Enum.HorizontalAlignment.Right,VerticalAlignment=Enum.VerticalAlignment.Center,SortOrder=Enum.SortOrder.LayoutOrder,Padding=am(0,5)},u)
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
function aV(p,q)
return a("UIListLayout",{Padding=am(0,q),SortOrder=Enum.SortOrder.LayoutOrder,HorizontalAlignment=Enum.HorizontalAlignment.Center},p)end
function bU(p,q,r)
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
bU(self.Button,function()
return self.Tooltip or self.W.Slim and self.Name end,self.W)end
if rawget(self,"Button")then
q()else
self:Mount(q)end end
function cr(p,q,r,s,t)
local u,v=0,aE()
local function w()
if u==0 then
return end
local x,y=az(r.Text,13,Enum.Font.GothamMedium)*1.04+12,u
local z=t()
local A=x+z<=y
local B=af(A and ah(y-x,ad(z,y*.52,104))or y)
v(q,"Size",d(1,0,0,A and g.RowHeight or g.RowHeight+22))
v(r,"Size",A and d(1,-B-8,1,0)or d(1,0,0,18))
v(s,"AnchorPoint",ab(1,1))
v(s,"Position",ag(1,1))
v(s,"Size",d(0,B,0,g.RowHeight))
return B end
p.Host:Track(q,function(x)
u=x
return w end)
return w end
function cs(p,q,r)
local s=a("Frame",{Name="Row",BackgroundTransparency=1,Size=d(1,0,0,r and ad(22,r+9)or g.RowHeight),LayoutOrder=q})
local t=f(ap(s,{Name="Label",FontFace=au,TextSize=r or 13,RichText=true,Size=d(1,-10,1,0),ZIndex=2}),{TextColor3="TextSecondary"})
local u={Row=s,Label=t}
local v,w
function u.SetControl(x,y)
v=x
x.AnchorPoint,x.Position=ab(1,.5),ag(1,.5)
x.Parent=s
t.Size=d(1,-y-10,1,0)end
function u.Strip()
if w then
return w end
if r then
s.Size=d(1,0,0,g.RowHeight)end
w=o(p,s,v,function(x)
t.Size=d(1,-x-6,1,0)end)
return w end
return u end
local function p(q,r,s)
local t=a("Frame",{Name="Header",BackgroundTransparency=1,Size=d(1,0,0,20),LayoutOrder=1},q)
local u,v=aB(t,s,r,16,3),13
if u then
u.Position,v=d(0,8,.5,0),24
f(u,{ImageColor3="Accent"})else
local w=f(a("Frame",{AnchorPoint=ab(0,.5),Position=ag(0,.5),Size=c(4,13),ZIndex=3},t),{BackgroundColor3="Accent"})
al(w,2)end
local w=f(ap(t,{Text=r,TextSize=14,Position=c(v,0),Size=d(1,-v,1,0),ZIndex=3}),{TextColor3="TextPrimary"})
return t,w end
local function q(r,s,t,u)
local v=a("Frame",{Name=s,Size=d(1,0,0,0),AutomaticSize=Enum.AutomaticSize.Y,LayoutOrder=t},r)
if u then
v.BackgroundTransparency=1 else
bM(v,g.CardRadius)
a("UIPadding",{PaddingTop=am(0,g.CardPadding),PaddingBottom=am(0,g.CardPadding),PaddingLeft=am(0,g.CardPadding),PaddingRight=am(0,g.CardPadding)},v)end
aV(v,9)
return v,v end
aw.NewCard=q
function cS(r,s,t,u,v)
local w,x,y=a4(r,s),v.Name or"Groupbox",v.Collapsed==true
w.Name,w.Type,w.Place=x,"Groupbox",u
local z,A=string.format("%s/%s/%s",r.Info.Title,tostring(s.Name),x),nil
local B=v.DisableCollapsing~=true
w.Collapsed=y
if B and aA.Folds[z]~=nil then
w.Collapsed=aA.Folds[z]end
function w:SetCollapsed(C,D)
if self.Collapsed==(C==true)then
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
C=C or f(ap(self.Frame,{FontFace=au,TextSize=12,TextWrapped=true,TextTruncate=Enum.TextTruncate.None,Size=ag(1,0),AutomaticSize=Enum.AutomaticSize.Y,LayoutOrder=0}),{TextColor3="TextMuted"})
C.Text,C.Visible=self.Description or"",self.Description~=nil end)end
w:Mount(function()
local D,E=q(nil,"Groupbox_"..x,u)
local F,G=p(E,x,v.IconName or v.Icon)
local H
if B then
G.Size-=c(22,0)
local I
H,I=b7(F,3,"TextMuted")
I.Position=d(1,-7,.5,0)end
local I=a("Frame",{Name="Content",BackgroundTransparency=1,Size=d(1,0,0,0),AutomaticSize=Enum.AutomaticSize.Y,LayoutOrder=3},E)
aV(I,g.ElementGap)
w:View(D,I)
local J,K=I:FindFirstChildOfClass"UIListLayout",E:FindFirstChildOfClass"UIListLayout"
local L,M=0,nil
function A(N)
local O=w.Collapsed and 0 or 1
if H then
H(O==1,N)end
if not M then
K.Padding=am()
a("UIPadding",{PaddingTop=am(0,9)},I)
M=bI(as.Move,1,1-O,function(P)
I.Visible=P>0
I.ClipsDescendants=P<1
I.AutomaticSize=P<1 and Enum.AutomaticSize.None or Enum.AutomaticSize.Y
I.Size=d(1,0,0,P<1 and af(P*L+.5)or 0)end,.002)end
if N then
return M:Snap(O)end
I.Visible=true
L=J.AbsoluteContentSize.Y/r.Scale.Scale+9
M:Set(O)end
if w.Collapsed then
I.Visible=false end
if H then
H(not w.Collapsed,true)
local N=a("TextButton",{Name="Fold",BackgroundTransparency=1,Position=c(-g.CardPadding,-g.CardPadding),Size=d(1,g.CardPadding*2,1,g.CardPadding+6),ZIndex=4},F)
N.MouseButton1Click:Connect(function()
w:SetCollapsed(not w.Collapsed)
aA.Folds[z]=if w.Collapsed==y then nil else w.Collapsed
bl()
ar(w.Collapsed and"ToggleOff"or"ToggleOn")end)end
D.Parent=t()end)
if v.Description then
w:SetDescription(v.Description)end
if v.MaxHeight then
w:SetMaxHeight(v.MaxHeight)end
if v.Visible==false then
w:Hide()end
return w end
function b8(r,s,t,u,v,w)
local x=a4(r,s)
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
K.Position=c(L,0)
K.Size=d(0,G,1,0)
if J.Sign then
local M=J.Label.Text
local N=M==""and-5 or ah(az(M,12,Enum.Font.GothamBold)+2,G-24)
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
y=a("Frame",{Name="Segments",Size=d(1,0,0,g.RowHeight),LayoutOrder=1},z)
a1(y,9)
A=a("Frame",{Name="Lens",BackgroundTransparency=1,Position=d(0,0,0,3),Size=d(0,0,1,-6),ZIndex=3},y)
B=bz(A,a2(A,7,3,false,true),{Axis="X",Width=0,MaxStretch=16,StretchPerSpeed=.04,Squash=2,PressX=0,PressY=0})
x:View(F)
x.Track=y
F.Parent=t()
s:Track(y,function(G)
C=G
return E end)
ao.Bind(y,E)end)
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
local K=J==G and h.TextPrimary or h.TextMuted
ac(J.Label,aa.Hover,{TextColor3=K})
if J.Sign then
ac(J.Sign,aa.Hover,{ImageColor3=K})end end end
if not(G and H)then
A.Visible=G~=nil end
D(not H)end
function x:SetMaxHeight(G)
v.MaxHeight=G
for H,I in ipairs(x.Tabs)do
I:SetMaxHeight(G)end end
function x:AddTab(G,H,I)
G=tostring(G or"")
local J,K=a4(r,s),G:match"%S"and G or tostring(#x.Tabs+1)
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
aV(L,g.ElementGap)
J:View(L,L)
J.Button=a("TextButton",{Name=K,BackgroundTransparency=1,ZIndex=4},y)
if not J.Visible then
J.Button.Visible=false end
local function M()
return x.ActiveTab==J and h.TextPrimary or h.TextMuted end
J.Label=f(ap(J.Button,{Text=G,TextSize=12,TextXAlignment=an.Center,Position=c(4,0),Size=d(1,-8,1,0),ZIndex=5}),{TextColor3=M})
J.Sign=H and aB(J.Button,H,nil,14,5)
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
local s=b8(self.W,self.Host,function()
return self.Frame end,self:NextOrder(),typeof(r)=="table"and r or{},true)
s.Within=self
self:Hold(s)
return s end
local function r(s,t,u)
local v=a4(s.W,s.Host)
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
aV(t,g.ElementGap)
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
y=f(ap(nil,{Name="Label",Text=v.Text,FontFace=au,TextSize=x,RichText=true,TextWrapped=true,TextTruncate=Enum.TextTruncate.None,TextYAlignment=Enum.TextYAlignment.Top,Size=d(1,0,0,0),AutomaticSize=Enum.AutomaticSize.Y,LineHeight=1.15,LayoutOrder=w}),{TextColor3="TextSecondary"})
v.Instance=y else
local z=cs(self,w,x)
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
local G=aE()
local H,I
local function J(K)
local L=C[K]
if L then
return L end
L={Name=f(ap(H,{Name="Name",FontFace=au,TextSize=13}),{TextColor3="TextSecondary"}),Value=f(ap(H,{Name="Value",TextSize=13,TextXAlignment=an.Right,TextTruncate=Enum.TextTruncate.None}),{TextColor3="TextPrimary"})}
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
I=I or f(ap(H,{Name="Title",FontFace=au,TextSize=12,Size=d(1,0,0,16)}),{TextColor3="TextMuted"})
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
local O=ae(af(F/10),1,b.BAR_CELLS)
for P,Q in ipairs(A)do
local R=J(P)
local S,T=Q.Shown:match"^([%d%.,%-]+)([^%d<>&]+)$"
local U=az(Q.Shown,13,Enum.Font.GothamBold)+6
G(R.Name,"Text",Q.Name)
G(R.Name,"Position",c(0,M))
G(R.Name,"Size",d(1,-U-8,0,17))
G(R.Value,"RichText",S~=nil)
G(R.Value,"Text",if S then S..'<font transparency="0.35">'..T.."</font>"else Q.Shown)
G(R.Value,"Position",d(1,-U,0,M))
G(R.Value,"Size",c(U,17))
local V=Q.Amount and w.Bars~=false
if V then
local W=N>0 and Q.Amount>0 and ae(af(O*Q.Amount/N+.5),1,O)or 0
if w.Max then
R.Rest=R.Rest or b.Bar(H,2,"TextMuted",G)
R.Rest(M+21,O,O,F,.78)end
R.Bar=R.Bar or b.Bar(H,3,bi,G)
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
ao.Bind(H,M)end,z)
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
P=tostring(P or(R and af(R*100+.5)/100 ..(w.Suffix or""))or O)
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
function b.Divider(t,u,v)
local w,x=a("Frame",{Name="Divider",BackgroundTransparency=1,Size=d(1,0,0,u and 16 or 10)}),9
for y,z in pairs(v)do
w[y]=z end
w.Parent=t
if u then
x=az(u,12,Enum.Font.GothamMedium)/2+9
f(ap(w,{Text=u,FontFace=au,TextSize=12,TextXAlignment=an.Center,Size=ag(1,1),ZIndex=3}),{TextColor3="TextMuted"})end
for y=0,1 do
local z=f(a("Frame",{AnchorPoint=ab(y,.5),Position=d(y,0,.5,0),Size=d(.5,-x,0,1),BackgroundTransparency=.55},w),{BackgroundColor3="Rim"})
a("UIGradient",{Rotation=y==0 and 0 or 180,Transparency=aO(0,1,1,.3)},z)end
if u then
return w end
local y=f(a("Frame",{AnchorPoint=ab(.5,.5),Position=ag(.5,.5),Size=c(4,4),BackgroundTransparency=.15},w),{BackgroundColor3="Accent"})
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
local A=b.Divider(z,u.Text,{LayoutOrder=x,Position=v>0 and c(0,v)or nil})
y.Holder=z==self.Frame and A or z
if not y.Visible then
y.Holder.Visible=false end end,y)
return y end
local t=1.6
local u={}
b.Button=u
function u.Color(v)
if b.Painted.Buttons then
return aq(1,1,1)end
return v.Risky and not v.Disabled and h.Danger or h.LensTint end
function u.Clear(v)
if v.Disabled then
return.95 end
return b.Painted.Buttons and.15 or v.Risky and.82 or.83 end
function u.Rim(v)
return v.Disabled and.9 or v.Risky and.55 or.76 end
function u.Light(v)
return v.Risky and h.Danger or h.Accent end
function u.Text(v)
return v.Risky and b.RiskyText()or h.TextPrimary end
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
I=aB(D.Holder,D.Icon,nil,15,4)
if I then
I.Position=d(0,18,.5,0)
f(I,{ImageColor3=function()
return u.Text(D)end,ImageTransparency=function()
return D.Disabled and.55 or 0 end})end
F.Position=c(I and 30 or 6,0)
D._fit()end
local function K()
if not x then
x=a("Frame",{Name="Buttons",BackgroundTransparency=1,Size=d(1,0,0,g.RowHeight),LayoutOrder=w},self.Frame)
a("UIListLayout",{FillDirection=Enum.FillDirection.Horizontal,SortOrder=Enum.SortOrder.LayoutOrder,Padding=am(0,8)},x)end
local L=f(a("TextButton",{Name="Button",LayoutOrder=E,ClipsDescendants=true,Visible=D.Visible}),{BackgroundColor3=function()
return u.Color(D)end,BackgroundTransparency=function()
return u.Clear(D)end})
ao.Corner(L,9,"ButtonCorner",9)
f(a("UIGradient",{Transparency=aO(0,0,1,.2)},L),aW("Buttons",90))
G=f(ao.Border(L),{Color=D.Risky and"Danger"or"Rim"})
F=f(ap(L,{Text=D.Text,TextSize=13,TextXAlignment=an.Center,Size=d(1,-12,1,0),Position=c(6,0),ZIndex=4}),{TextColor3=function()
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
N=b.Grain(L,3,L.AbsoluteSize.X/v.Scale.Scale-8,25,328,b.ENDS,{ImageColor3=function()
return u.Light(D)end})
if not N then
return end
N.AnchorPoint,N.Position,N.Size=ab(.5,.5),ag(.5,.5),d(1,-8,0,25)
N.ImageTransparency=1 end
if N then
ac(N,P and aa.Hover or aa.Leave,{ImageTransparency=P and b.Faint(.1)or 1})end end
local P,Q=false,false
local function R(S)
if S==Q or(S and b.Painted.Buttons)then
return end
Q=S
ac(L,aa.Hover,{BackgroundColor3=S and u.Light(D)or u.Color(D),BackgroundTransparency=S and 0 or u.Clear(D)-(P and.1 or 0)})
ac(F,aa.Hover,{TextColor3=S and aD()or u.Text(D)})
if I then
ac(I,aa.Hover,{ImageColor3=S and aD()or u.Text(D)})end
if N then
N.ImageColor3=S and aD()or u.Light(D)end end
local S,T
local function U(V)
if not T then
if V==0 then
return end
local W=a("UIScale",{},L)
T=bI(as.Quick,as.Give,0,function(X)
W.Scale=1-X*.035 end,.004)end
T:Set(V)
if V==1 then
T.velocity+=20 end end
local function V()
H=nil
F.Text=D.Text
ac(F,aa.Hover,{TextColor3=u.Text(D)})
ac(S,aa.Exit,{Size=d(0,0,0,2)})end
L.MouseEnter:Connect(function()
if not D.Disabled then
P=true
ac(L,aa.Hover,{BackgroundTransparency=u.Clear(D)-.1})
ac(G,aa.Hover,{Transparency=.15,Color=u.Light(D)})
O(true)
ar"Hover"end
D:_tip(L)end)
L.MouseLeave:Connect(function()
P=false
R(false)
ac(L,aa.Leave,{BackgroundTransparency=u.Clear(D)})
ac(G,aa.Leave,{Transparency=u.Rim(D),Color=D.Risky and h.Danger or h.Rim})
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
c8(L,3)
ar(D.Risky and"Close"or"Press")
if D.DoubleClick and not B.Confirm and not H then
local W={}
H=W
F.Text="Click again to confirm"
ac(F,aa.Hover,{TextColor3=h.Warning})
S=S or f(a("Frame",{Name="Fuse",AnchorPoint=ab(.5,1),Position=d(.5,0,1,0),ZIndex=4},L),{BackgroundColor3="Warning"})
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
bn.Settings=function(i,j,k)
local l=i.W
local m=(l.Level or 1)+1
local n=setmetatable({Level=m,OpenPopup=function(n,o,p,q,r)
l:OpenPopup(o,p,q,r or m)end,ClosePopup=function(n,o)
l:ClosePopup(o or m)end},{__index=l,__newindex=l})
local o=bA(n)
local p=a4(n,o)
p.Type,p.Parent,p.Within,p.Width="Settings",j,i,k.Width
local q,r,s,t,u
local function v(w)
s.Parent,s.Visible,s.Position,s.Size=n.Overlay,w,c(-4000,0),c(ah(p.Width or 250,n.Holder.Size.X.Offset-16),40)end
function o.Attach()
v(not o.Scope.hidden)end
local function w()
return math.ceil(t.AbsoluteContentSize.Y/n.Scale.Scale)+24 end
i:Mount(function()
q=f(a("TextButton",{Name="Gear",BackgroundTransparency=.84,TextSize=12,Size=c(24,24),LayoutOrder=700,ZIndex=5},j:_strip()),{BackgroundColor3="LensTint",TextColor3="TextSecondary",FontFace=a_.Bold.FontFace})
al(q,7)
f(a("UIStroke",{ApplyStrokeMode=Enum.ApplyStrokeMode.Border,Transparency=.55},q),{Color="Rim"})
r=aB(q,"settings",nil,15,5)
if r then
r.Position=ag(.5,.5)
f(r,{ImageColor3="TextSecondary"})else
q.Text="..."end
q.MouseEnter:Connect(function()
if not j.Disabled then
ac(q,aa.Hover,{BackgroundTransparency=.7})end end)
q.MouseLeave:Connect(function()
ac(q,aa.Leave,{BackgroundTransparency=.84})end)
q.MouseButton1Click:Connect(function()
p:Toggle()end)
p.Gear=q
p:Update()end,p)
o:Mount(function()
s=a("ScrollingFrame",{Name="Content",BackgroundTransparency=1,CanvasSize=d(),ScrollBarThickness=2,ScrollingDirection=Enum.ScrollingDirection.Y,ZIndex=2},n.Overlay)
f(s,{ScrollBarImageColor3="Accent"})
a("UIPadding",{PaddingTop=am(0,12),PaddingLeft=am(0,12),PaddingRight=am(0,12)},s)
t=aV(s,g.ElementGap)
p.Frame,p.Holder,p.Container=s,s,s
t:GetPropertyChangedSignal"AbsoluteContentSize":Connect(function()
if not u then
return end
s.CanvasSize=c(0,w())
u.Fit(w())end)end)
function p:Open()
i.Host:Build()
if u or not q or j.Disabled then
return end
o.Scope.hidden=false
o:Build()
v(true)
cd(o.Scope)
o:CatchUp()
local x,y=s.Size.X.Offset,ah(w(),n.Holder.Size.Y.Offset-40)
s.CanvasSize=c(0,w())
local z=a("Frame",{Name="SettingsCard",Size=c(x,0),ClipsDescendants=true})
bk(z,12,30)
n:PlacePopup(z,q,8,y)
s.Parent,s.Position,s.Size=z,d(),ag(1,1)
local A=aa.Pour(n,z,q,x,y,true)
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
aC(bf,o.Scope)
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
local r=f(a("Frame",{Name="Switch",Size=c(i,j),LayoutOrder=1000,ZIndex=3}),{BackgroundColor3="Field",BackgroundTransparency=cK})
ao.Corner(r,m,"SwitchCorner",m)
local s=f(a("UIStroke",{},r),{Color=bK})
local t=b5(r,k,nil,6)
ao.Corner(t,n,"SwitchCorner",m)
local u,v,w
local x=b.Lit(q,cG)
local function y()
u=cj(r,4,x,"Toggles")
v=u:FindFirstChildOfClass"UIGradient"
ao.Corner(u,m,"SwitchCorner",m)
u.Size=ag(1,1)
u.BackgroundTransparency=1
w=co(u,5,cO,.1)
w.from=64
w.Label.Size=c(20,20)
w:Fit(26)
w:Draw()end
local z,A,B=q.Value and 1 or 0,0,0
local C=aE()
local function D()
local E=ah(6,aj(A)*1.2)+B*5
local F=l+(k-l)*z
local G=F-2*z+E
local H=F-ah(3,E*.3)
local I=j/2
local J=I+(i-j)*z+(.5-ae(z,0,1))*B*5
C(t,"Position",c(J,j/2))
C(t,"Size",c(G,H))end
local E=bI(as.Move,as.Give,z,function(E,F)
z,A=E,F
D()end,.002)
local F
local function G()
local H,I=q.Value,h.Knob
if not H then
I=c7()elseif not b.Current.paint.Knobs and h.Knob.G<=.5 then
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
ac(u,aa.Hover,{BackgroundTransparency=H()})end
ac(t,aa.Hover,{BackgroundColor3=M})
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
F=bI(as.Quick,as.Give,0,function(L)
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
M(if aj(U)>12 then U>0 else z>.5)end end)end
function I.hover(K)
J=K
if u then
w:Hover(K and q.Value)end end
p.SetControl(r,i)
return I end
local function p(q,r)
local s=a("Frame",{Name="Checkbox",Size=c(20,20),LayoutOrder=1000,ZIndex=3})
a1(s,7,true)
local t=b.Lit(r,cG)
local u=cj(s,4,t,"Toggles")
u.AnchorPoint,u.Position=ab(.5,.5),ag(.5,.5)
ao.Corner(u,7,"ButtonCorner",9)
local v=u:FindFirstChildOfClass"UIGradient"
local function w()
return r.Value and(r.Disabled and.6 or 0)or 1 end
local function x()
return ag(r.Value and 1 or.6,r.Value and 1 or.6)end
local y=cQ(s,5)
local z={}
function z.render(A)
local B=r.Value
if A then
u.BackgroundTransparency,u.Size=w(),x()else
ac(u,aa.Hover,{BackgroundTransparency=w()})
ac(u,B and aa.Enter or aa.Exit,{Size=x()})end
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
return b.RiskyText()end
return u.Value and h.TextPrimary or h.TextSecondary end
local function A()
x.Label.TextTransparency=u.Disabled and.5 or 0
y.dim()end
self:Mount(function()
x=cs(self,w)
x.Label.Text=u.Text
f(x.Label,{TextColor3=z})
y=if v then p(x,u)else o(x,u)
local B=f(a("TextButton",{Name="Hitbox",AnchorPoint=ab(.5,.5),Position=ag(.5,.5),Size=d(1,8,1,6),BackgroundTransparency=1,ZIndex=1},x.Row),{BackgroundColor3="LensTint"})
al(B,11)
B.MouseEnter:Connect(function()
if not u.Disabled then
ac(B,aa.Hover,{BackgroundTransparency=.94})
if y.hover then
y.hover(true)end
ar"Hover"end
u:_tip(B)end)
B.MouseLeave:Connect(function()
ac(B,aa.Leave,{BackgroundTransparency=1})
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
ac(x.Label,aa.Hover,{TextColor3=z()})else
x.Label.TextColor3=z()end end
for C,D in ipairs(u.Addons)do
if D.SyncToggleState then
D.Toggled=u.Value end end
bo(u)
if u._synced then
e:UpdateKeybindFrame()end end
function u:SetText(B)
u.Text=B
if x then
x.Label.Text=B end end
return u end
function aw:AddCheckbox(q,r)
return self:AddToggle(q,aP(r or{},{Checkbox=true}))end end
local b9
do
local function i()
return ao.Get("SliderHeight",20)end
local function j()
return af(i()/2)end
function b9(k)
k.CornerRadius=am(0,af(i()*.35+.5))end
local function k(l)
l.CornerRadius=am(0,af(i()*.2+.5))end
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
local B=f(ap(u,{Name="Label",Text=n.Text,FontFace=au,TextSize=13,Size=t and d(0,x,1,0)or d(1,-z,0,18),ZIndex=2}),{TextColor3="TextSecondary"})
local C=f(ap(u,{Name="Value",TextSize=12,FontFace=bc,TextTruncate=Enum.TextTruncate.None,TextXAlignment=an.Right,AnchorPoint=ab(1,t and.5 or 0),Position=t and d(1,0,.5,0)or d(1,0,0,0),ZIndex=2}),{TextColor3="TextPrimary"})
local D=f(a("Frame",{Name="Tube",AnchorPoint=ab(0,t and.5 or 1),Position=t and d(0,x,.5,0)or d(0,0,1,0),Size=d(1,-x-y,0,v),ZIndex=2},u),{BackgroundColor3="Field",BackgroundTransparency=cK})
ao.Bind(a("UICorner",{},D),b9)
f(a("UIStroke",{Transparency=.78},D),{Color=bK})
local E=b.Lit(n,c1)
local F=cj(D,3,E,"Sliders")
ao.Bind(a("UICorner",{},F),b9)
local G=co(F,4,cP,.1)
local H=b5(D,v-4,nil,6)
ao.Bind(a("UICorner",{},H),k)
local I,J
local K=aE()
local L={}
local function M()
local N=n.Max-n.Min
local O=n.Rounding==0 and N>=2 and N<=12 and af(N-1)or 0
for P=1,ad(O,#L)do
local Q=L[P]
if not Q then
Q={Frame=a("Frame",{AnchorPoint=ab(.5,.5),Size=c(2,6),ZIndex=5},D)}
al(Q.Frame,1)
f(Q.Frame,{BackgroundColor3=function()
return Q.Lit and h.Knob or h.Glyph end})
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
I=f(ap(D,{Name="Bubble",Text=N,TextSize=11,TextTruncate=Enum.TextTruncate.None,TextXAlignment=an.Center,AnchorPoint=ab(.5,1),Size=c(O+12,20),BackgroundTransparency=0,ZIndex=8}),{BackgroundColor3="Accent",TextColor3=aD})
al(I,6)
J=a("UIScale",{Scale=0},I)end
ac(J,R and aa.Enter or aa.Exit,{Scale=R and 1 or 0})end
local R=a("TextButton",{Name="Hitbox",BackgroundTransparency=1,Position=c(0,-4),Size=d(1,0,1,8),ZIndex=10},D)
local S=aE()
local T,U=false,false
local V,W
local X,Y=0,0
local Z=0
local _,aG=0,0
local aR,a9=0,0
local ba,bp=0,0
local bB=0
local function ca()
local ct=w+4
local cu=af(ct*(1-X)+.5)
K(F,"Size",d(X,cu,1,0))
G:Fit(X*bB+cu,v)
local cv=ah(4,aj(Y)/160)
local cw=(X>.5 and 1 or-1)*ba-math.sign(Y)*cv/2
K(H,"Position",d(X,cu-ct/2+cw,.5,0))
K(H,"Size",c(w+aR*3+cv-ba*2,v-4+aR*2-cv*.3+ba))
if I then
K(I,"Position",d(X,cu-ct/2,0,-5))end
for cT,cU in ipairs(L)do
local cV=cU.Pct<=X+.001
cU.Lit=cV
S(cU.Frame,"BackgroundColor3",cV and h.Knob or h.Glyph)
S(cU.Frame,"BackgroundTransparency",cV and 1 or.6)end end
s:Track(D,function(ct)
bB=ct
return ca end)
local ct
if t then
s:Track(u,function(cu)
ct=function()
local cv=af(ae(cu-y-52,0,x))
K(B,"Size",d(0,ad(0,cv-8),1,0))
K(D,"Position",d(0,cv,.5,0))
D.Size=d(1,-cv-y,0,v)end
return ct end,true)end
local function cu()
A()
if ct then
ct()elseif not t then
K(B,"Size",d(1,-z,0,18))end end
local cv=v
local cw=ax.Room*aS()
ao.Bind(u,function()
v,w=i(),j()
u.Size=d(1,0,0,t and ad(g.RowHeight,v)or 22+v)
if cw~=ax.Room*aS()then
cw=ax.Room*aS()
cu()
local cT=N
if cT then
N=nil
P(cT)end end
if v==cv then
return end
cv=v
D.Size=d(1,D.Size.X.Offset,0,v)
M()
ca()end)
local function cT(cU)
if n.Max==n.Min then
return 0 end
return ae((cU-n.Min)/(n.Max-n.Min),0,1)end
X=cT(n.Value)
local function cU(cV)
if not W then
return cV end
local cW=cV*W
local cX=af(cW+.5)
local cY=(cW-cX)*2
return(cX+math.sign(cY)*aj(cY)^2.2/2)/W end
local cV={Whole=true}
function cV:Step(cW)
local cX=ad(1,bB-w-4)
local cY,cZ=cT(n.Value),0
if V then
cY=cU(ae(V,0,1))
Z+=((cY-X+_)*cX/cW-Z)*(1-math.exp(-cW/.04))
_,aG=ak.Solve(_,aG,0,as.Grip,1,cW)
X,Y=cY+_,Z+aG*cX
cZ=ah(1,ad(-V,V-1,0)*cX/40)else
local de
X,de=ak.Solve(X,Y/cX,cY,as.Move,as.Give,cW)
Y=de*cX
if X<0 or X>1 then
X,bp,Y=ae(X,0,1),bp+ah(8,aj(Y)/40),0 end end
local de=U and 1 or T and.4 or 0
aR,a9=ak.Solve(aR,a9,de,U and as.Quick or as.Move,as.Give,cW)
ba,bp=ak.Solve(ba,bp,cZ,as.Quick,as.Give,cW)
if aj(X-cY)*cX>.15 or aj(Y)>3 or aj(aG)*cX>3 or aj(aR-de)+aj(ba-cZ)>.02 or aj(a9)+aj(bp)>.4 then
return true end
X,Y,_,aG,aR,a9,ba,bp=cY,0,0,0,de,0,cZ,0
return false end
function cV:Render()
G.drive=U and 3+ah(15,aj(Y)/40)or nil
ca()end
local cW=0
local function cX(cY)
local cZ,de=D.AbsolutePosition.X,D.AbsoluteSize.X
if de<=0 then
return end
local df=(w+4)/2*r.Scale.Scale
local dg=V
V=(cY-cW-cZ-df)/ad(1,de-df*2)
if dg and(V>=1 and dg<1 or V<=0 and dg>0)then
bp+=ah(8,aj(Y)/40)
ar"End"end
n:SetValue(n.Min+(n.Max-n.Min)*ae(V,0,1))
ak.Wake(cV)end
local function cY(cZ,de)
local df=af((n.Max-n.Min)*10^n.Rounding+.5)
W=df>=1 and bB/df>=10 and df or nil
local dg=X
V,Z=X,0
cW=cZ-D.AbsolutePosition.X-((w+4)/2+X*(bB-w-4))*r.Scale.Scale
if not de then
cW=0
cX(cZ)end
_,aG=dg-cU(ae(V,0,1)),de and 0 or Y/ad(1,bB-w-4)end
local function cZ(de)
U=de
ar(de and"Press"or"ToggleOff")
G:Hold(de)
Q(de)
ak.Wake(cV)end
R.MouseEnter:Connect(function()
T=true
if not n.Disabled then
G:Hover(true)end
ar"Hover"
ak.Wake(cV)
n:_tip(R)end)
R.MouseLeave:Connect(function()
T=false
G:Hover(false)
ak.Wake(cV)
r:HideTooltip(R)end)
R.InputBegan:Connect(function(de)
if not aI(de)or n.Disabled or U then
return end
local df=de.UserInputType==Enum.UserInputType.Touch
local dg,dh=de.Position,nil
local di=D.AbsolutePosition.X+((w+4)/2+X*(bB-w-4))*r.Scale.Scale
local dj=aj(dg.X-di)<=(w/2+(df and 14 or 3))*r.Scale.Scale
local function dk(dl)
dh=df and R:FindFirstAncestorWhichIsA"ScrollingFrame"
if dh then
dh.ScrollingEnabled=false end
cZ(true)
cY(dl,dj)end
if dj or not df then
dk(dg.X)end
local dl=false
aL(de,function(dm)
if n.Disabled then
return end
if not U and not dl then
local dn,dp=aj(dm.X-dg.X),aj(dm.Y-dg.Y)
if ad(dn,dp)<8 then
return end
dl=dp>dn
if not dl then
dk(dm.X)end end
if U then
cX(dm.X)end end,function(dm,dn)
if not U then
if dl or dn or n.Disabled then
return end
dk(dg.X)end
if dh then
dh.ScrollingEnabled=true end
V=nil
Y=ae(dm.X/r.Scale.Scale*.3,-160,160)
cZ(false)end)end)
local de
local df=a("TextButton",{Name="Type",BackgroundTransparency=1,AnchorPoint=ab(1,1),Position=d(1,4,1,0),Size=d(1,12,1,3),ZIndex=11},C)
df.MouseButton1Click:Connect(function()
if n.Disabled or de or o.AllowRightClickInput==false then
return end
de=a("TextBox",{Name="Number",BackgroundTransparency=1,TextXAlignment=an.Right,TextSize=12*aS(),FontFace=ax.Bold,TextColor3=bi(),Text=string.format("%."..n.Rounding.."f",n.Value),ClearTextOnFocus=false,AnchorPoint=C.AnchorPoint,Position=C.Position,Size=c(ad(t and y-10 or 64,O),18),ZIndex=12},u)
a("Frame",{BackgroundColor3=bi(),AnchorPoint=ab(1,1),Position=ag(1,1),Size=c(ad(28,O),1),ZIndex=12},de)
C.Visible=false
de.FocusLost:Connect(function()
local dg=tonumber((de.Text:gsub("[^%d%.%-]","")))
de:Destroy()
de,C.Visible=nil,true
if dg then
n:SetValue(dg)end end)
de:CaptureFocus()
de.CursorPosition,de.SelectionStart=#de.Text+1,1 end)
local dg={Holder=u,Label=B,Refit=cu}
function dg.range()
cu()
M()
ca()end
function dg.show(dh)
P(q(n.Value))
if V then
return end
if dh then
if X~=cT(n.Value)then
ak.Wake(cV)end else
X,Y=cT(n.Value),0
ca()end end
function dg.changed(dh)
if dh then
G:Wake(1.2)end
if U then
ar("Tick",.9+.25*cT(n.Value))end end
function dg.disable(dh)
B.TextTransparency=dh and.5 or 0
C.TextTransparency=dh and.5 or 0
F:FindFirstChildOfClass"UIGradient".Color=E()
F.BackgroundTransparency=dh and.6 or 0
G:Show(not dh,true)
H.BackgroundTransparency=dh and.3 or 0 end
return dg end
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
local v=p.Rounding>0 and string.format("%."..p.Rounding.."f",t)or tostring(af(t+.5))
v=p.Prefix..v..p.Suffix
return if p.HideMax==false then v.."/"..p.Prefix..p.Max..p.Suffix else v end
local function t(u)
local v,w,x=p.Min,ad(p.Min,p.Max),10^p.Rounding
u=af(ae(u,v,w)*x+.5)/x
if u>w then
u=af(w*x)/x elseif u<v then
u=math.ceil(v*x)/x end
return ae(u,v,w)end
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
bo(p)end end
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
r.Refit()
r.show(false)end end
function p:SetSuffix(u)
p.Suffix=tostring(u or"")
if r then
r.Refit()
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
local k,l=7,4
local m=8
function aw:AddDropdown(n,o)
o=o or{}
local p=self.W
local q=self:Control({Type="Dropdown",Values=o.Values or{},Multi=o.Multi==true,AllowNull=o.AllowNull==true,SpecialType=o.SpecialType,Text=o.Text,DragSelect=o.DragSelect==true,ValueImages=o.ValueImages or{},FormatValue=o.FormatValue,FormatListValue=o.FormatListValue,FormatDisplayValue=o.FormatDisplayValue,DefaultValues=o.Values},n,o,e.Options)
local r,s=self:NextOrder(),o.Text~=nil
local function t()
local u,v={},q.FormatListValue or q.FormatValue
local function w(x,y,z,A)
z=tostring(if v then v(y)else z)
local B=if v then z:gsub("<.->","")else z
ai(u,{Key=x,Raw=y,Label=z,Plain=B,Image=q.ValueImages[x]or q.ValueImages[y]or A or nil})end
if q.SpecialType=="Player"then
for x,y in ipairs(aX:GetPlayers())do
if y~=aX.LocalPlayer or o.ExcludeLocalPlayer==false then
w(y.Name,y,y.DisplayName,o.EnablePlayerImages and"rbxthumb://type=AvatarHeadShot&id="..y.UserId.."&w=48&h=48")end end elseif q.SpecialType=="Team"then
for x,y in ipairs(aJ"Teams":GetTeams())do
w(y.Name,y,y.Name)end elseif#q.Values>0 then
for x,y in ipairs(q.Values)do
if typeof(y)=="table"and y.DropdownDivider then
ai(u,{Divider=true,Title=y.Title and tostring(y.Title),Plain=""})else
w(y,y,y)end end else
local x={}
for y in pairs(q.Values)do
ai(x,y)end
table.sort(x,function(y,z)
return tostring(y)<tostring(z)end)
for y,z in ipairs(x)do
w(z,q.Values[z],q.Values[z])end end
return u end
local function u(v)
if q.Multi then
return q.Value[v]==true end
return q.Value==v end
local function v()
local w=q.FormatDisplayValue or q.FormatValue
if w or q.Multi or q.SpecialType or#q.Values==0 or next(q.ValueImages)then
local x,y={},nil
for z,A in ipairs(t())do
if not A.Divider and u(A.Key)then
ai(x,w and tostring(w(if q.Multi then A.Raw else tostring(A.Raw)))or A.Label)
y=y or A.Image end end
return x,y end
local x=q.Value
if x==nil or not table.find(q.Values,x)then
return{}end
return{tostring(x)}end
local function w(x,y,z)
local A=aB(x,y,nil,18,4)
if not A then
return nil end
A.Position=d(0,z,.5,0)
if A.ImageRectSize.X>0 then
A.ImageColor3=h.TextSecondary else
al(A,5)end
return A end
local x,y,z,A,B,C,D,E
local F,G,H=0,nil,nil
local function I(J,K)
if B.Text~=J then
B.Text=J end
if B.TextColor3~=K then
B.TextColor3=K end end
local function J()
if not B then
return end
local K,L=v()
if L~=G then
if H then
H:Destroy()end
G,H=L,w(z,L,20)
B.Position=c(H and 36 or 12,0)
q._fit()end
if#K==0 then
I(o.Placeholder or"Select...",h.TextMuted)else
local M=table.concat(K,", ")
if#K>1 and az(M,13,Enum.Font.GothamMedium)>F+B.Size.X.Offset-4 then
M=#K.." picked"end
I(M,h.TextPrimary)end end
local K
local function L()
J()
if K then
K()end
bo(q)end
local M=false
local function N()
if M or q.Disabled then
return end
M=true
local O=t()
local P=o.Searchable==true or#O>m
local Q=P and 38 or 0
local R=0
local S=0
for T,U in ipairs(O)do
R=ad(R,#U.Plain)
if U.Image then
S=26 end end
local T=z.AbsoluteSize.X/p.Scale.Scale
for U,V in ipairs(O)do
if#V.Plain>R-3 then
T=ad(T,ah(320,az(V.Plain,13,Enum.Font.GothamMedium)*1.05+62+S))end end
local U,V,W=p:ToLocal(z.AbsolutePosition),z.AbsoluteSize/p.Scale.Scale,p.Holder.Size
local X=U.X+V.X
local Y=U.X+T>W.X.Offset-g.PagePadding
if Y and X-T<g.PagePadding then
T=x.AbsoluteSize.X/p.Scale.Scale end
T=af(T+.5)
local Z=q.Multi and#O>1 and j or 0
local _=12+Q+Z
local aG=(ad(W.Y.Offset-U.Y-V.Y,U.Y)-15-_)//i
if aG<l then
aG=(W.Y.Offset-16-_)//i end
aG=ae(aG,1,o.MaxVisibleDropdownItems or k)
local function aR(a9)
return _+ae(a9,1,aG)*i end
local a9=aR(#O)
local ba=a("Frame",{Name="DropdownDrawer",Size=c(T,0),ClipsDescendants=true,ZIndex=1},nil)
bk(ba,12,40)
p:PlacePopup(ba,z,6,a9)
if Y then
ba.Position=c(X-T,ba.Position.Y.Offset)end
local bp
local bB
if P then
local ca=aB(ba,"search",nil,15,3)
if ca then
ca.Position=c(21,22)
f(ca,{ImageColor3="TextMuted"})end
f(a("Frame",{Position=c(10,Q+1),Size=d(1,-20,0,1),BackgroundTransparency=.82,ZIndex=3},ba),{BackgroundColor3="Rim"})
bB=f(a("TextBox",{BackgroundTransparency=1,Position=c(36,4),Size=d(1,-46,0,Q-2),Text="",PlaceholderText="Search",FontFace=au,TextSize=13,TextXAlignment=an.Left,ClearTextOnFocus=false,ZIndex=3},ba),{TextColor3="TextPrimary",PlaceholderColor3="TextMuted",FontFace=a_.Medium.FontFace})
aY(bB)end
local ca=a("ScrollingFrame",{BackgroundTransparency=1,Position=c(0,6+Q),Size=d(1,0,1,-_),CanvasSize=d(),ScrollBarThickness=2,ScrollingDirection=Enum.ScrollingDirection.Y,ZIndex=2},ba)
f(ca,{ScrollBarImageColor3="Accent"})
local ct=a("Frame",{BackgroundTransparency=1,Position=c(6,0),Size=d(1,-12,0,i),Visible=false,ZIndex=2},ca)
local cu=f(a("Frame",{AnchorPoint=ab(.5,.5),Position=ag(.5,.5),Size=ag(1,1),BackgroundTransparency=.92,ZIndex=2},ct),{BackgroundColor3="LensTint"})
al(cu,8)
local cv=bz(ct,cu,b0.ListLens)
local cw=cC{{cu,"BackgroundTransparency"}}
cw(0)
local cT
local cU=a9-_
local cV,cW,cX,cY={},{},{},{}
K=function()
for cZ,de in pairs(cY)do
de()end end
local cZ=q.Multi and q.DragSelect and not e.IsMobile
local function de(df,dg)
local dh=q.Value
local function di(dj)
local dk=ae((dj.Y-ca.AbsolutePosition.Y+ca.CanvasPosition.Y)//(i*p.Scale.Scale)+1,1,#cW)
q.Value=table.clone(dh)
for dl=ah(df,dk),ad(df,dk)do
local dm=cW[dl].Key
if dm~=nil and not q.DisabledValues[dm]then
q.Value[dm]=not dh[dm]or nil end end
J()
if K then
K()end end
di(dg.Position)
aL(dg,di,L)end
local function df(dg)
local dh=cW[dg]
local di=(dg-1)*i
if dh.Divider then
return ai(cV,(b.Divider(ca,dh.Title,{Position=c(12,di),Size=d(1,-24,0,i),ZIndex=3})))end
local dj=a("TextButton",{Name=dh.Label,BackgroundTransparency=1,Position=c(6,di),Size=d(1,-12,0,i),ZIndex=3},ca)
ai(cV,dj)
local dk=q.DisabledValues[dh.Key]
local dl=dh.Image and w(dj,dh.Image,19)
if dl and dk then
dl.ImageTransparency=.55 end
local dm=ap(dj,{Text=dh.Label,FontFace=au,TextSize=13,RichText=dh.Label~=dh.Plain or nil,Position=c(10+S,0),Size=d(0,T-52-S,1,0),TextColor3=u(dh.Key)and h.TextPrimary or h.TextSecondary,TextTransparency=dk and.55 or 0,ZIndex=4})
local dn,dp
local function dq()
dn=a2(dj,8,2)
dn.Size,dn.BackgroundTransparency=d(1,0,1,-2),1
dp=by(dj,4,20,20,6)
dp.Position=d(0,T-30,.5,0)
local dr=aB(dp,"check",nil,14,5)
if dr then
dr.Position,dr.ImageColor3=ag(.5,.5),aD()end end
local dr
local function ds(dt)
local du=u(dh.Key)
if du==dr then
return end
dr=du
local dv=du and h.TextPrimary or h.TextSecondary
if du and not dn then
dq()end
if dn then
dp.Visible=du
local dw=du and ck()or 1
if dt then
dn.BackgroundTransparency=dw else
ac(dn,aa.Hover,{BackgroundTransparency=dw})end end
if dt then
dm.TextColor3=dv else
ac(dm,aa.Hover,{TextColor3=dv})end end
ds(true)
cY[dg]=ds
dj.MouseEnter:Connect(function()
cv:SetTarget(di)
if not ct.Visible then
cv:Snap()end
ct.Visible=true
if not cT then
cw(1,aa.Hover)end
cT=dg
if not u(dh.Key)then
ac(dm,aa.Hover,{TextColor3=h.TextPrimary})end end)
dj.MouseLeave:Connect(function()
task.defer(function()
if cT~=dg or not dj.Parent then
return end
cT=nil
cw(0,aa.Leave)end)
if not u(dh.Key)then
ac(dm,aa.Leave,{TextColor3=h.TextSecondary})end end)
if cZ then
return dj.InputBegan:Connect(function(dt)
if not dk and dt.UserInputType==Enum.UserInputType.MouseButton1 then
de(dg,dt)end end)end
dj.MouseButton1Click:Connect(function()
if dk then
return end
if q.Multi then
q.Value[dh.Key]=(not q.Value[dh.Key])or nil
L()else
if q.Value==dh.Key and q.AllowNull then
q.Value=nil else
q.Value=dh.Key end
L()
p:ClosePopup()end end)end
local function dg()
local dh=ad(0,#cW*i-cU)
local di=ae(ca.CanvasPosition.Y/p.Scale.Scale,0,dh)
local dj=ad(1,af(di/i)-1)
local dk=ah(#cW,math.ceil((di+cU)/i)+2)
for dl=dj,dk do
if not cX[dl]then
cX[dl]=true
df(dl)end end end
local dh
local function di(dj)
for dk,dl in ipairs(cV)do
dl:Destroy()end
table.clear(cV)
table.clear(cW)
table.clear(cX)
table.clear(cY)
local dk=dj and dj~=""and dj:lower()or nil
local dl
for dm,dn in ipairs(O)do
if dk and dn.Divider then
dl=dn elseif not dk or dn.Plain:lower():find(dk,1,true)then
if dl then
ai(cW,dl)end
dl=nil
ai(cW,dn)end end
ca.CanvasSize=c(0,#cW*i)
dg()
if#cW==0 and not dh then
dh=f(ap(ca,{FontFace=au,TextSize=13,TextXAlignment=an.Center,Size=d(1,0,0,i),ZIndex=4}),{TextColor3="TextMuted"})end
if dh then
dh.Visible,dh.Text=#cW==0,dk and"Nothing found"or"Nothing here yet"end
if bp then
bp.Fit(aR(#cW))end end
ca:GetPropertyChangedSignal"CanvasPosition":Connect(dg)
di(nil)
if bB then
bB:GetPropertyChangedSignal"Text":Connect(function()
ct.Visible,cT=false,nil
cw(0)
di(bB.Text)end)end
if Z>0 then
local function dj(dk,dl,dm)
local dn=f(a("TextButton",{Name=dk,Text=dk,BackgroundTransparency=.88,TextSize=12,AnchorPoint=ab(dl,1),Position=d(dl,6-12*dl,1,-6),Size=d(.5,-9,0,Z-8),ZIndex=4},ba),{TextColor3="TextPrimary",BackgroundColor3="LensTint",FontFace=a_.Bold.FontFace})
al(dn,8)
f(a("UIStroke",{ApplyStrokeMode=Enum.ApplyStrokeMode.Border,Transparency=.6},dn),{Color="Rim"})
dn.MouseEnter:Connect(function()
ac(dn,aa.Hover,{BackgroundTransparency=.78})end)
dn.MouseLeave:Connect(function()
ac(dn,aa.Leave,{BackgroundTransparency=.88})end)
aY(dn)
dn.MouseButton1Click:Connect(dm)end
local function dk(dl)
local dm=false
for dn,dp in ipairs(cW)do
if not dp.Divider and u(dp.Key)~=dl and not q.DisabledValues[dp.Key]then
q.Value[dp.Key],dm=dl or nil,true end end
if dm then
L()end end
dj("Pick all",0,function()
dk(true)end)
dj("Clear",1,function()
dk(false)end)end
ac(A,aa.Hover,{Transparency=.35})
C(true)
bp=aa.Pour(p,ba,z,T,a9)
p:OpenPopup(bp.Shell,function()
M,K=false,nil
ac(A,aa.Leave,{Transparency=q.Disabled and.9 or.78})
C(false)
bp.Close()end)end
local function O(P)
local Q={}
if P==""then
return Q end
for R,S in pairs(typeof(P)=="table"and P or{P})do
if typeof(R)=="number"and typeof(S)~="boolean"then
Q[S]=true elseif S then
Q[R]=true end end
return Q end
function q:SetValue(P)
q.Value=if q.Multi then O(P)else P
L()end
function q:SetValues(P)
q.Values=P or{}
local Q={}
for R,S in ipairs(t())do
if not S.Divider then
Q[S.Key]=true end end
if q.Multi then
for R in pairs(q.Value)do
if not Q[R]then
q.Value[R]=nil end end elseif q.Value~=nil and not Q[q.Value]then
q.Value=nil end
if M then
p:ClosePopup()end
if D then
D()end
J()end
function q:AddValues(P)
local Q=table.clone(q.Values)
for R,S in pairs(typeof(P)=="table"and P or{P})do
if typeof(R)~="number"then
Q[R]=S elseif#Q==0 and next(Q)then
Q[S]=S else
ai(Q,S)end end
q:SetValues(Q)end
function q:SetDisabledValues(P)
q.DisabledValues=O(P)
if M then
p:ClosePopup()end end
function q:AddDisabledValues(P)
q:SetDisabledValues(aP(q.DisabledValues,O(P)))end
function q:SetValueImages(P)
q.ValueImages=P or{}
if M then
p:ClosePopup()end
J()end
function q:AddValueImages(P)
q:SetValueImages(aP(q.ValueImages,P))end
function q:SetDragSelect(P)
q.DragSelect=P==true
if M then
p:ClosePopup()end end
function q:GetActiveValues(P)
if not q.Multi then
return q.Value~=nil and 1 or 0 end
local Q={}
for R in pairs(q.Value)do
ai(Q,R)end
return if P==true then#Q else Q end
function q:SetText(P)
q.Text=P
if y then
y.Text=P end
if D then
D()end end
local P=o.Default
if typeof(P)=="number"and#q.Values>0 and q.Values[P]~=nil then
P=q.Values[P]end
q.Value=if q.Multi then O(P)else P
q.DisabledValues,q.Default=O(o.DisabledValues or{}),P
local Q={}
if q.SpecialType then
for R,S in ipairs{aX.PlayerAdded,aX.PlayerRemoving}do
Q[R]=e:GiveSignal(S:Connect(J))end end
function q._gone()
if M then
p:ClosePopup()end
for R,S in ipairs(Q)do
S:Disconnect()
aC(e.Signals,S)end end
local R=self
self:Mount(function()
x=a("Frame",{Name="Dropdown",BackgroundTransparency=1,Size=d(1,0,0,s and g.RowHeight+22 or g.RowHeight),LayoutOrder=r,Visible=q.Visible})
if s then
y=f(ap(x,{Text=q.Text,FontFace=au,TextSize=13,Size=d(1,0,0,18)}),{TextColor3="TextSecondary"})end
z=a("TextButton",{Name="Field",AnchorPoint=ab(0,1),Position=d(0,0,1,0),Size=d(1,0,0,g.RowHeight),ZIndex=2},x)
A=a1(z,9)
B=ap(z,{FontFace=au,TextSize=13,Position=c(12,0),Size=d(1,-40,1,0),ZIndex=3})
local S
C,S=b7(z,3)
q._field,q._words,q._inset,q._taken=z,B,28,28
function q._fit()
B.Size=d(1,-B.Position.X.Offset-q._taken,1,0)end
z.MouseButton1Click:Connect(function()
if M then
p:ClosePopup()else
N()end end)
z.MouseEnter:Connect(function()
if not M and not q.Disabled then
ac(A,aa.Hover,{Transparency=.6})end
q:_tip(z)end)
z.MouseLeave:Connect(function()
if not M and not q.Disabled then
ac(A,aa.Leave,{Transparency=.78})end
p:HideTooltip(z)end)
local function T()
local U,V=0,o.Placeholder or"Select..."
for W,X in ipairs(t())do
if#X.Plain>U then
U,V=#X.Plain,X.Plain end end
if q.Multi then
V="10 picked"end
return az(V,13,Enum.Font.GothamMedium)*1.06+6-B.Size.X.Offset end
if s then
local U=cr(R,x,y,z,T)
D=function()
F=U()or F
J()end end
if q.Multi then
R.Host:Track(z,function(U)
if z:FindFirstChildOfClass"UIScale"then
return function()end end
F=U
return J end)end
ao.Bind(B,D or J)
f(B,{TextColor3=function()
return B.Text==(o.Placeholder or"Select...")and h.TextMuted or h.TextPrimary end})
local U=cL(z,A,q,B)
function E()
U()
if S:IsA"ImageLabel"then
S.ImageTransparency=q.Disabled and.5 or 0 end end
if q.Disabled then
E()end
x.Parent,q.Holder=R.Frame,x
function q._paint()
E()
J()
if K then
K()end end end,q)
return q end end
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
bo(k)end
self:Mount(function()
p=a("Frame",{Name="Input",BackgroundTransparency=1,Size=d(1,0,0,m and g.RowHeight+22 or g.RowHeight),LayoutOrder=l,Visible=k.Visible})
if m then
q=f(ap(p,{Text=k.Text,FontFace=au,TextSize=13,Size=d(1,0,0,18)}),{TextColor3="TextSecondary"})end
s=a("Frame",{Name="Field",AnchorPoint=ab(0,1),Position=d(0,0,1,0),Size=d(1,0,0,g.RowHeight),ClipsDescendants=true,ZIndex=2},p)
local z=a1(s,9)
t=f(a("TextBox",{BackgroundTransparency=1,Position=c(12,0),Size=d(1,-24,1,0),Text=o,PlaceholderText=k.Placeholder,TextSize=13,FontFace=au,TextXAlignment=an.Left,TextTruncate=Enum.TextTruncate.AtEnd,ClearTextOnFocus=k.ClearTextOnFocus,ZIndex=3},s),{TextColor3="TextPrimary",PlaceholderColor3="TextMuted",FontFace=a_.Medium.FontFace})
aY(t)
if k.MaxLength then
r=f(ap(s,{TextSize=11,FontFace=au,TextXAlignment=an.Right,AnchorPoint=ab(1,0),Position=d(1,-12,0,0),ZIndex=3}),{TextColor3="TextMuted"})end
local A=cL(s,z,k,t)
function w()
t.TextEditable=not k.Disabled
A()end
k._paint,k._field,k._words,k._inset=w,s,t,5
local B
local function C()
B=B or bI(as.Quick,.35,0,function(D)
s.Position=d(s.AnchorPoint.X,af(D+.5),1,0)end,.4)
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
ac(z,aa.Hover,{Transparency=.1,Color=h.Accent})end)
t.FocusLost:Connect(function(D)
ac(z,aa.Leave,{Transparency=.78,Color=bK()})
if not k.Finished or t.Text==k.Value then
return end
if D then
k:SetValue(t.Text)elseif k.ClearTextOnBlur then
t.Text=k.Value end end)
bU(s,function()
return k:_says()end,self.W)
x()
if k.Disabled then
w()end
local D=0
local E=m and cr(self,p,q,s,function()
local E=k.MaxLength and az(("n"):rep(ah(k.MaxLength,60)),13,Enum.Font.GothamMedium)or 0
return ad(110,E+D+28,az(k.Placeholder,13,Enum.Font.GothamMedium)+D+28)end)
function u()
if r then
D=az(("0"):rep(#tostring(k.MaxLength)*2).."/",11,Enum.Font.GothamMedium)+8
r.Size,t.Size=d(0,D,1,0),d(1,-24-D,1,0)
k._inset=D+16 end
if E then
E()end end
ao.Bind(p,u)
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
local cT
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
local p={Width=238,MaxWidth=330,Head=40,Row=34,Foot=9,Radius=16,Join=14,Pad=14}
local q={}
local r,s=false,false
local t
local function u(v,w)
local x=q[w]
if x and x.Row.Parent==v then
return x end
local y=a("Frame",{BackgroundTransparency=1,Size=d(1,-4,0,p.Row),ZIndex=3},v)
local z=a("Frame",{Name="Cap",AnchorPoint=ab(0,.5),Position=d(0,0,.5,0),ZIndex=3},y)
al(z,6)
local A=a("UIStroke",{},z)
local B=ap(z,{TextSize=12,TextXAlignment=an.Center,TextTruncate=Enum.TextTruncate.None,Size=ag(1,1),ZIndex=4})
local C=ap(y,{FontFace=au,TextSize=13,ZIndex=3})
local D=ap(y,{FontFace=au,TextSize=12,TextXAlignment=an.Right,TextTruncate=Enum.TextTruncate.None,AnchorPoint=ab(1,0),Position=ag(1,0),Size=d(0,50,1,0),ZIndex=3})
local E={Row=y,Cap=z,Rim=A,Key=B,Label=C,Mode=D,Paint=aE()}
local F={}
function E.Glide(G,H,I)
local J=F[G]or{}
if J[H]==I then
return end
if J[H]==nil then
G[H]=I else
ac(G,aa.Hover,{[H]=I})end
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
y[E]=o(E.Modifiers,cg(E.Value))
B=ad(B,az(y[E],12,Enum.Font.GothamBold)+14)
C=ad(C,az(E.Text,13,Enum.Font.GothamMedium)*1.06)end end
for D,E in ipairs(i)do
if y[E]then
z+=1
local F=E:GetState()
if F then
A+=1 end
local G=u(x,E)
local H,I=G.Paint,G.Glide
H(G.Row,"Position",c(2,(z-1)*p.Row))
H(G.Cap,"Size",c(B,24))
I(G.Cap,"BackgroundColor3",F and h.Accent or h.LensTint)
I(G.Cap,"BackgroundTransparency",F and 0 or.88)
H(G.Rim,"Color",h.Rim)
I(G.Rim,"Transparency",F and.4 or.7)
H(G.Key,"Text",y[E])
I(G.Key,"TextColor3",F and aD()or h.TextSecondary)
H(G.Label,"Position",c(B+10,0))
H(G.Label,"Size",d(1,-B-62,1,0))
H(G.Label,"Text",E.Text)
I(G.Label,"TextColor3",F and h.TextPrimary or h.TextSecondary)
H(G.Mode,"Text",if F then"On"elseif E.Mode=="Toggle"then"Off"else E.Mode)
I(G.Mode,"TextColor3",F and bi()or h.TextMuted)end end
for D,E in pairs(q)do
if not y[D]then
E.Row:Destroy()
q[D]=nil end end
t.Paint(t.Count,"Text",A>0 and A.." on"or"")
local D=e.KeybindMenu and e.KeybindMenu.Collapsed
t.Paint(x,"Visible",not D)
t.Resize(ae(math.ceil(p.Pad*2+B+C+64),p.Width,p.MaxWidth),D and 0 or z*p.Row)end
function e:UpdateKeybindFrame()
if s then
return end
s=true
task.defer(v)end
function cT(w)
local x=aE()
local y=1
local z=a("Frame",{Name="Keybinds",BackgroundTransparency=1,Position=d(0,0,.4,0),Size=c(p.Width,p.Head),Visible=false,ZIndex=150},w)
local A=a("UIScale",{},z)
local B=a("TextButton",{Name="Body",BackgroundColor3=aq(1,1,1)},z)
al(B,p.Radius)
f(a("UIGradient",{Rotation=90},B),{Color=b4})
f(a("UIStroke",{ApplyStrokeMode=Enum.ApplyStrokeMode.Border},B),{Color="Rim",Transparency=bj})
bJ(B,p.Radius,.8,2)
local C=bv(B,21,"ShadowTransparency",0)
C.Parent=z
local D={bL(z,2),bL(z,2)}
local E=aB(z,"keyboard",nil,17,3)
if E then
E.Position=c(p.Pad+8,20)
f(E,{ImageColor3="TextMuted"})end
f(ap(z,{Text="Keybinds",TextSize=14,Position=c(E and 39 or p.Pad,10),Size=d(1,-110,0,20),ZIndex=3}),{TextColor3="TextPrimary"})
local F=f(ap(z,{FontFace=au,TextSize=12,Text="",TextXAlignment=an.Right,AnchorPoint=ab(1,0),Position=d(1,-p.Pad,0,10),Size=c(60,20),ZIndex=3}),{TextColor3="TextMuted"})
local G=a("ScrollingFrame",{Name="Rows",BackgroundTransparency=1,Active=false,ScrollingEnabled=false,ScrollingDirection=Enum.ScrollingDirection.Y,ScrollBarThickness=0,CanvasSize=d(),Position=c(p.Pad-2,p.Head),Size=d(1,-p.Pad*2+4,1,-p.Head-p.Foot),ZIndex=3},z)
local H,I=Vector2.zero,ab(p.Width,p.Head)
local J={x=0,y=0,vx=0,vy=0,toX=0,toY=0,Whole=true,join=p.Join,side=aQ}
local K={0,0,0,0}
local L
local function M()
H=w.AbsoluteSize
local N=J.side
J.toX,J.toY=ae(J.toX,0,ad(0,H.X-I.X)),ae(J.toY,0,ad(0,H.Y-I.Y))
local O=(p.Join+4)*y
if N==aQ or N==a0 then
J.toX=N==aQ and 0 or H.X-I.X
J.toY=ae(J.toY,O,ad(O,H.Y-I.Y-O))elseif N then
J.toY=N==a7 and 0 or H.Y-I.Y
J.toX=ae(J.toX,O,ad(O,H.X-I.X-O))end end
function J:Step(N)
local O=aj(self.toX-self.x)+aj(self.toY-self.y)>.3 or aj(self.vx)+aj(self.vy)>6
local P=self.held and as.Grip or as.Glide
if O then
self.x,self.vx=ak.Solve(self.x,self.vx,self.toX,P,1,N)
self.y,self.vy=ak.Solve(self.y,self.vy,self.toY,P,1,N)else
self.x,self.y,self.vx,self.vy=self.toX,self.toY,0,0 end
local Q=self.side and p.Join or 0
if aj(Q-self.join)>.3 then
self.join+=(Q-self.join)*(1-math.exp(-22*N))
O=true else
self.join=Q end
return O end
function J:Render()
local N,O,P=af(self.x+.5),af(self.y+.5),self.side
L=c(N,O)
x(z,"Position",L)
local Q=(K[P]or 0)/y
N,O=N/y,O/y
local R,S=H.X/y-N,H.Y/y-O
local T,U=I.X/y,I.Y/y
local V=p.Radius+1+Q
local W=P==aQ and N+V or 0
local X=P==a7 and O+V or 0
local Y=P==a0 and R-T+V or 0
local Z=P==bx and S-U+V or 0
x(B,"Position",c(-W,-X))
x(B,"Size",d(1,W+Y,1,X+Z))
x(C,"Position",d(.5,(Y-W)/2,.5,(Z-X)/2))
x(C,"Size",d(1,W+Y+42,1,X+Z+42))
local _=af(self.join+.5)
if P then
for aG,aR in ipairs(D)do
aR.Place(x,P,aG==2,_,P==aQ and-N-Q or 0,P==a7 and-O-Q or 0,P==a0 and R+Q or T,P==bx and S+Q or U,U)end else
for aG,aR in ipairs(D)do
x(aR.Clip,"Visible",false)end end end
local function N()
M()
local O,P=w.AbsolutePosition,bh()
local Q=O.Y+bq:GetGuiInset().Y
K={Q,P.X-O.X-H.X,P.Y-Q-H.Y,O.X}
J.x,J.y,J.vx,J.vy=J.toX,J.toY,0,0
J.join=J.side and p.Join or 0
J:Render()end
t={Paint=x,Count=F,Resize=function(O,P)
y=b.ScaleFor(O+16,200)
A.Scale=y
local Q,R=p.Head+P+(P>0 and p.Foot or 0),w.AbsoluteSize.Y/y-p.Join*2-8
local S=Q>R
Q=ah(Q,R)
x(G,"CanvasSize",c(0,P))
x(G,"ScrollingEnabled",S)
x(G,"Active",S)
local T,U=I,ab(O,Q)*y
if U==T then
return end
I=U
x(z,"Size",c(O,Q))
if J.side==a0 then
J.toX-=U.X-T.X elseif J.side==bx then
J.toY-=U.Y-T.Y end
N()end}
local function O(P,Q,R)
local S={Q,H.X-P-I.X,H.Y-Q-I.Y,P}
local T=aQ
for U,V in ipairs(S)do
if V<S[T]then
T=U end end
return S[T]<R and T or nil end
z:GetPropertyChangedSignal"Visible":Connect(function()
if not z.Visible then
return end
N()
if r then
v()end end)
z:GetPropertyChangedSignal"Position":Connect(function()
if z.Position==L then
return end
local P=z.AbsolutePosition-w.AbsolutePosition
H=w.AbsoluteSize
J.toX,J.toY,J.side=P.X,P.Y,O(P.X,P.Y,6)
x=aE()
N()end)
w:GetPropertyChangedSignal"AbsoluteSize":Connect(function()
if not z.Visible then
return end
local P=H
if J.side==aQ or J.side==a0 then
J.toY*=w.AbsoluteSize.Y/ad(1,P.Y)end
v()
N()end)
B.InputBegan:Connect(function(P)
if not aI(P)then
return end
local Q,R,S=P.Position,J.x,J.y
local T=false
J.toX,J.toY,J.vx,J.vy=R,S,0,0
aL(P,function(U)
local V=U-Q
if not T and ab(V.X,V.Y).Magnitude<g.TapSlop then
return end
T,J.held=true,true
local W,X,Y=J.side,J.toX,J.toY
local Z=O(R+V.X,S+V.Y,J.side and 44 or 22)
if Z~=J.side then
if Z==nil or J.side==nil then
ar(Z and"Drop"or"Lift")end
J.side,J.join=Z,0 end
J.toX,J.toY=R+V.X,S+V.Y
M()
if Z==W then
J.x,J.y=J.x+J.toX-X,J.y+J.toY-Y end
ak.Wake(J)end,function(U)
J.held=false
if not T then
return end
local V=J.side
J.vx,J.vy=V~=aQ and V~=a0 and U.X or 0,V~=a7 and V~=bx and U.Y or 0
local W=1/math.sqrt(as.Glide)
J.toX,J.toY=J.toX+J.vx*W,J.toY+J.vy*W
J.side=V or O(J.toX,J.toY,22)
if J.side~=V then
J.join=0 end
M()
ak.Wake(J)end)end)
M()
J.toY=H.Y*.4
N()
local P={Frame=z,Container=G,Collapsed=false,VisibilityControl=false}
function P:SetCollapsed(Q)
P.Collapsed=Q==true
e:UpdateKeybindFrame()end
function P:ToggleCollapsed()
P:SetCollapsed(not P.Collapsed)end
function P:SetVisibilityControl(Q)
P.VisibilityControl=Q==true end
for Q,R in ipairs{"SetSettingsOpen","ToggleSettings","RefreshSettings","Destroy"}do
P[R]=function()end end
e.KeybindFrame,e.KeybindContainer,e.KeybindMenu=z,G,P end
bn.KeyPicker=function(w,x,y,z)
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
local O=aE()
local function P()
return L and o(N,"...")or o(G.Modifiers,cg(G.Value))end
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
O(H,"Size",c(ad(32,az(S..T,11,Enum.Font.GothamBold)+16),24))
I.Color,I.Transparency=L and h.Accent or h.Rim,L and.05 or.55
if J then
K()end end
local function S()
if not H or not B:Seen()then
return end
ac(H,aa.Press,{BackgroundTransparency=.5})
at(.1,function()
ac(H,aa.Enter,{BackgroundTransparency=.84})end)end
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
local Z,_=236,Y and 196 or 150
local aG=a("Frame",{Name="KeyCard",Size=c(Z,0),ClipsDescendants=true})
bk(aG,12,30)
local function aR(a9,ba,bp,bB)
return f(ap(aG,{FontFace=not bB and au or nil,TextSize=ba,TextXAlignment=bB or an.Center,Position=c(12,a9),Size=d(1,-24,0,16),ZIndex=3}),{TextColor3=bp})end
local function a9(ba,bp,bB,ca,ct)
local cu=a(bp,{Name=ba,Position=c(12,bB),Size=d(1,-24,0,ca),ZIndex=2},aG)
return cu,a1(cu,ct)end
aR(11,13,"TextPrimary",an.Left).Text=G.Text
local ba,bp=a9("Well","TextButton",40,56,10)
ba.Text,ba.AutoButtonColor="",false
local bB=b.Grain(ba,3,198,45,328,b.ENDS,{ImageColor3="Accent"})
if bB then
bB.AnchorPoint,bB.Position=ab(.5,.5),ag(.5,.5)end
local ca=f(ap(ba,{Name="Key",TextSize=16,TextXAlignment=an.Center,AnchorPoint=ab(.5,.5),Position=ag(.5,.5),ZIndex=4}),{BackgroundColor3="Accent"})
al(ca,9)
ba.MouseButton1Click:Connect(function()
T(not L)end)
local ct=aR(102,11,"TextMuted")
local cu,cv=nil,{}
if Y then
local cw=a9("Modes","Frame",130,32,9)
cu=a2(cw,7,3,false,true)
cu.AnchorPoint,cu.Size=Vector2.zero,d(1/#X,-6,1,-6)
for cU,cV in ipairs(X)do
local cW=f(a("TextButton",{Text=tostring(cV),BackgroundTransparency=1,TextSize=12,TextTruncate=Enum.TextTruncate.AtEnd,Position=ag((cU-1)/#X,0),Size=ag(1/#X,1),ZIndex=4},cw),a_.Bold)
aY(cW)
cv[cV]=cW
cW.MouseButton1Click:Connect(function()
G.Mode,G.Toggled=cV,false
R()
e:UpdateKeybindFrame()end)end end
local cw=aR(Y and 168 or 122,11,"TextMuted")
J=aG
function K()
local cU=L and#N==0 and"Press a key"or P()
O(ca,"Text",cU)
ca.TextColor3=L and h.TextPrimary or aD()
ca.BackgroundTransparency=L and 1 or 0
O(ca,"Size",c(ae(az(cU,16,Enum.Font.GothamBold)+22,38,Z-40),36))
bp.Color,bp.Transparency=L and h.Accent or bK(),L and.1 or.78
if bB then
bB.ImageTransparency=L and b.Faint(.1)or.75 end
ct.Text=if not L then(e.IsMobile and"Tap"or"Click").." the key to change it"elseif e.IsMobile then"Needs a keyboard"else"Esc cancels, Backspace clears it"
local cV=table.find(X,G.Mode)
if cu then
local cW=d(((cV or 1)-1)/#X,3,0,3)
if cu.Visible and cu.Parent.AbsoluteSize.Y>0 and cV then
ac(cu,aa.Move,{Position=cW})else
cu.Position=cW end
cu.Visible=cV~=nil end
for cW,cX in pairs(cv)do
cX.TextColor3=cW==G.Mode and h.TextPrimary or h.TextMuted end
cw.Text=U[G.Mode]or cu and""or tostring(G.Mode)end
T(W)
A:PlacePopup(aG,H,8,_,true)
local cU=aa.Pour(A,aG,H,Z,_)
A:OpenPopup(cU.Shell,function()
J=nil
T(false)
cU.Close()end)end
local function W()
H=f(a("TextButton",{Name="Keycap",RichText=true,BackgroundTransparency=.84,TextSize=11,Visible=not(e.IsMobile and(C or D)),LayoutOrder=500,ZIndex=4},x:_strip()),{BackgroundColor3="LensTint",TextColor3="TextPrimary",FontFace=a_.Bold.FontFace})
aY(H)
al(H,7)
I=f(a("UIStroke",{ApplyStrokeMode=Enum.ApplyStrokeMode.Border,Transparency=.55},H),{Color="Rim"})
ao.Bind(H,function()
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
local aG,aR=pcall(Z,_)
X-=1
if X==0 and G.Mode=="Press"then
G.Toggled=false
e:UpdateKeybindFrame()end
if not aG then
error(aR,0)end end)end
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
local aG,aR,a9=_,nil,nil
if typeof(_)=="table"then
aG,aR,a9=_[1],_[2],_[3]end
if typeof(aG)=="EnumItem"then
aG=aG.Name end
G._ended()
G.Value=aG or"None"
Q(a9 or G.Modifiers)
if aR and table.find(G.Modes,aR)then
G.Mode=aR end
R()
G:RunChanged()
if e._changed then
e._changed()end
e:UpdateKeybindFrame()end
function G:RunChanged()
local _={}
for aG,aR in ipairs(G.Modifiers)do
_[aG]=Enum.KeyCode[m[aR]]end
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
for _,aG in ipairs(G.Modifiers)do
if not aH:IsKeyDown(Enum.KeyCode[m[aG]])then
return false end end
return true end
local function _(aG,aR,a9)
return(#aR==0 or table.find(aR,aG)~=nil)and not table.find(a9,aG)end
local function aG(aR)
local a9=N
T(false)
G:SetValue{aR,G.Mode,a9}end
function G._began(aR,a9)
if L then
if aR=="MB1"then
local ba,bp,bB=a9.Position,J.AbsolutePosition,J.AbsoluteSize
if ba.X<bp.X or ba.Y<bp.Y or ba.X>bp.X+bB.X or ba.Y>bp.Y+bB.Y then
A:ClosePopup()end elseif aR=="Escape"then
A:ClosePopup()elseif aR=="Backspace"then
N={}
aG"None"else
local ba=n(aR)
if ba and not table.find(N,ba)and _(ba,G.WhitelistedModifiers,G.BlacklistedModifiers)then
ai(N,ba)
R()elseif not ba and _(aR,G.Whitelisted,G.Blacklisted)then
aG(aR)end end
return end
if aH:GetFocusedTextBox()or not G._held()then
return end
if G.Mode=="Toggle"then
Z(not G:GetState())elseif G.Mode=="Hold"then
M=true
Z(true)elseif G.Mode=="Press"then
Z(true)end end
function G._ended(aR)
local a9=aR and n(aR)
if L and a9 and a9==N[#N]then
table.remove(N)
return aG(aR)end
if not M then
return end
M=false
Z(false)end
function G._listening()
return L end
if not j then
j=true
e:GiveSignal(aH.InputBegan:Connect(function(aR)
local a9=l(aR)
if not a9 then
return end
for ba,bp in ipairs(table.clone(i))do
if bp.Value==a9 or bp._listening()then
task.spawn(bp._began,a9,aR)end end end))
e:GiveSignal(aH.InputEnded:Connect(function(aR)
local a9=l(aR)
if not a9 then
return end
for ba,bp in ipairs(table.clone(i))do
if bp.Value==a9 or bp._listening()or table.find(bp.Modifiers,n(a9)or"")then
task.spawn(bp._ended,a9)end end end))end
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
local ct
do
local i=232
local j=i-24
local k=143
local l=16
local m=13
function ct()
local n={}
for o=0,6 do
ai(n,ColorSequenceKeypoint.new(o/6,Color3.fromHSV(o/6,1,1)))end
return ColorSequence.new(n)end
local function n(o)
local p=b5(o,14,4,6)
p.Size,p.Position=c(8,14),ag(0,.5)
return p end
local function o(p,q,r,s,t)
local u=a("UIScale",{Scale=1},q)
ch(p,function(v,w)
ac(u,aa.Enter,{Scale=1.2})
return r()end,s,function()
ac(u,aa.Leave,{Scale=1})end,t)end
bn.ColorPicker=function(p,q,r,s)
s=s or{}
local t=p.W
local u=p:Control({Type="ColorPicker",Value=s.Default or aq(1,1,1),Transparency=s.Transparency or 0,Title=s.Title or q.Text or tostring(r)},r,s,e.Options,q)
local v=s.Transparency~=nil
function u:SetHSVFromRGB(w)
self.Hue,self.Sat,self.Vib=w:ToHSV()end
u:SetHSVFromRGB(u.Value)
local w,x,y
p:Mount(function()
w=a("TextButton",{Name="ColorOrb",BackgroundTransparency=1,Size=c(22,22),LayoutOrder=600,ZIndex=4},q:_strip())
x=a("Frame",{AnchorPoint=ab(.5,.5),Position=ag(.5,.5),Size=c(20,20),BackgroundColor3=u.Value,ZIndex=4},w)
al(x,6)
f(a("UIStroke",{Thickness=1.5,Transparency=.35},x),{Color="Rim"})
a("UIGradient",{Rotation=90,Color=ColorSequence.new(aq(1,1,1),Color3.fromRGB(214,214,222))},x)
local z=a("UIScale",{Scale=1},x)
w.MouseEnter:Connect(function()
ac(z,aa.Enter,{Scale=1.12})end)
w.MouseLeave:Connect(function()
ac(z,aa.Leave,{Scale=1})end)
x.BackgroundTransparency=u.Transparency
w.MouseButton1Click:Connect(function()
y()end)
u.Holder=w end,u)
local z
local function A()
if not x then
return end
local B,C=u.Hue,u.Transparency
x.BackgroundColor3=u.Value
x.BackgroundTransparency=C
if not z then
return end
z.Field.BackgroundColor3=Color3.fromHSV(B,1,1)
z.Cursor.Color.BackgroundColor3=u.Value
z.Cursor.Position=d(u.Sat,m-m*2*u.Sat,1-u.Vib,m*2*u.Vib-m)
z.HueThumb.Position=d(B,7-14*B,.5,0)
z.Preview.BackgroundColor3=u.Value
if z.AlphaThumb then
z.AlphaThumb.Position=d(C,7-14*C,.5,0)
z.AlphaGradient.Color=ColorSequence.new(u.Value)end
if not z.Hex:IsFocused()then
z.Hex.Text="#"..u.Value:ToHex():upper()end end
function u:Display()
u.Value=Color3.fromHSV(u.Hue,u.Sat,u.Vib)
A()end
function u:Update()
u:Display()
bo(u)end
function y()
p.Host:Build()
local B=12+18+8+k+12+l+(v and l+8 or 0)+12+30+12
local C=a("Frame",{Name="ColorPanel",Size=c(i,0),ClipsDescendants=true},nil)
bk(C,12,30)
t:PlacePopup(C,w,8,B)
f(ap(C,{Text=u.Title,TextSize=13,Position=c(12,10),Size=d(1,-42,0,18),ZIndex=2}),{TextColor3="TextPrimary"})
c9(C,t)
local D=38
local E=a("Frame",{Position=c(12,D),Size=c(j,k),ZIndex=2},C)
al(E,8)
local F=a("Frame",{Size=ag(1,1),BackgroundColor3=aq(1,1,1),ZIndex=3},E)
al(F,8)
a("UIGradient",{Transparency=NumberSequence.new(0,1)},F)
local G=a("Frame",{Size=ag(1,1),BackgroundColor3=aq(0,0,0),ZIndex=4},E)
al(G,8)
a("UIGradient",{Rotation=90,Transparency=NumberSequence.new(1,0)},G)
b.Cells(E,16,11,5,8)
local H=b5(E,m*2,9,6)
al(a("Frame",{Name="Color",Position=c(3,3),Size=d(1,-6,1,-6),ZIndex=6},H),6)
D+=k+12
local I=a("Frame",{Position=c(12,D),Size=c(j,l),BackgroundColor3=aq(1,1,1),ZIndex=2},C)
al(I,7)
a("UIGradient",{Color=ct()},I)
b.Cells(I,26,2,3,7)
local J=n(I)
D+=l+8
local K,L
if v then
local M=a("Frame",{Position=c(12,D),Size=c(j,l),ZIndex=2},C)
a1(M,7)
local N=a("Frame",{Size=ag(1,1),BackgroundColor3=aq(1,1,1),ZIndex=3},M)
al(N,7)
L=a("UIGradient",{Color=ColorSequence.new(u.Value),Transparency=NumberSequence.new(0,1)},N)
b.Cells(N,26,2,4,7)
K=n(M)
o(M,K,function()
return u.Transparency end,function(O)
u.Transparency=O
u:Update()end,7)
D+=l+8 end
D+=4
local M=a("Frame",{Position=c(12,D),Size=c(30,30),BackgroundColor3=u.Value,ZIndex=2},C)
al(M,8)
f(a("UIStroke",{Transparency=.4},M),{Color="Rim"})
local N=a("Frame",{Position=c(50,D),Size=c(j-38,30),ZIndex=2},C)
a1(N,8)
local O=f(a("TextBox",{BackgroundTransparency=1,Position=c(10,0),Size=d(1,-20,1,0),FontFace=bX,TextSize=13,TextXAlignment=an.Left,ClearTextOnFocus=false,ZIndex=3},N),{TextColor3="TextPrimary"})
O.FocusLost:Connect(function()
local P,Q=pcall(Color3.fromHex,(O.Text:gsub("#","")))
if P and Q then
u:SetValueRGB(Q)else
A()end end)
z={Field=E,Cursor=H,HueThumb=J,Preview=M,AlphaThumb=K,AlphaGradient=L,Hex=O}
o(E,H,function()
return u.Sat,1-u.Vib end,function(P,Q)
u.Sat,u.Vib=P,1-Q
u:Update()end,m)
o(I,J,function()
return u.Hue end,function(P)
u.Hue=P
u:Update()end,7)
A()
local P=aa.Pour(t,C,w,i,B,true)
t:OpenPopup(P.Shell,function()
z=nil
P.Close()end)end
u.Open=y
local function B(C)
if C then
u.Transparency=C
v=v or C>0 end
u:Update()end
function u:SetValueRGB(C,D)
u:SetHSVFromRGB(C)
B(D)end
function u:SetValue(C,D)
if typeof(C)=="Color3"then
return u:SetValueRGB(C,D)end
u.Hue,u.Sat,u.Vib=C[1],C[2],C[3]
B(D)end
function u._gone()
if z then
t:ClosePopup()end end
return u end end
local aR,bB,a9,ba
do
local i=aU*a3+26
local j=4
local k=1.2
local l={success={"check","Accent","Success"},warning={"triangle-alert","Warning","Warning"},error={"circle-x","Danger","Error"},info={"info","Accent"}}
a9,ba={},{}
local function m()
if aR and aR.Parent then
return aR end
local n=e.ScreenGui
if not n then
if bB and bB.Parent then
n=bB else
n=a("ScreenGui",{Name="FishyUINotifications",ResetOnSpawn=false,IgnoreGuiInset=true,DisplayOrder=1001},nil)
bH(n)
bB=n end end
aR=a("Frame",{Name="Notifications",BackgroundTransparency=1,ZIndex=300},n)
a("UIListLayout",{Padding=am(0,8),SortOrder=Enum.SortOrder.LayoutOrder},aR)
a("UIScale",{},aR)
return aR end
local function n()
local o=e.IsMobile and e.Window and e.Window._W
if not(o and o.Shape=="side"and o.Holder.Visible and not o.Customizing)then
return nil end
local p,q=o.Holder.AbsolutePosition.X+o.Holder.AbsoluteSize.X,o.Holder.AbsolutePosition.Y-e.ScreenGui.AbsolutePosition.Y
return p>i*b.ScaleFor(i+32,200)+120 and p<e.ScreenGui.AbsolutePosition.X+aT().X+40 and q<aT().Y/2 and o or nil end
local function o()
local p=e.IsMobile and e.Window and e.Window._W
if p and p.Shape=="side"and p.Holder.Visible and not p.Customizing then
return 1 end
return p and p.Shape=="up"and p.Holder.Visible and 2 or j end
local function p(q)
local r=b.ScaleFor(i+32,200)
q.UIScale.Scale=r
local s=n()
if s then
local t=s.Holder.AbsolutePosition-e.ScreenGui.AbsolutePosition
q.AnchorPoint,q.Size=ab(1,0),d(0,i,1/r,-8)
q.Position=c(t.X+s.Holder.AbsoluteSize.X-g.HeaderReserve*s.Scale.Scale-4,t.Y+5*r)
q.UIListLayout.VerticalAlignment=Enum.VerticalAlignment.Top
return.5,true end
local t=tostring(e.NotifySide):lower()
local u=if e.IsMobile then.5 elseif t:find"left"then 0 else 1
local v=not e.IsMobile and not t:find"top"
local w=e.Window and e.Window._W
local x=r*if v and w and w.PillBeside(u==0 and aQ or a0,330)then 60 else 16
q.AnchorPoint=ab(u,v and 1 or 0)
q.Size=d(0,i,1/r,v and-32 or-(bq:GetGuiInset().Y/r+20))
q.Position=d(u,x*(1-2*u),v and 1 or 0,v and-16*r or bq:GetGuiInset().Y+4*r)
q.UIListLayout.VerticalAlignment=v and Enum.VerticalAlignment.Bottom or Enum.VerticalAlignment.Top
return u end
local function q()
local r=a9[1]
for s,t in ipairs(a9)do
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
local z=x==.5 and c(0,-160)or c((x*2-1)*(i+40),0)
local A=l[tostring(t.Type):lower()]
local B=if A and A[2]~="Accent"then h[A[2]]else bi()
if t.IconColor then
B=e.Scheme[t.IconColor]or t.IconColor end
r+=1
local C=a("Frame",{Name="Toast",BackgroundTransparency=1,Size=d(1,0,0,0),LayoutOrder=r},w)
local D=a("TextButton",{Size=d(1,0,0,0),AutomaticSize=Enum.AutomaticSize.Y,Position=z,BackgroundColor3=aq(1,1,1),ZIndex=2},C)
al(D,14)
a("UIGradient",{Rotation=90,Color=b4()},D)
a("UIStroke",{ApplyStrokeMode=Enum.ApplyStrokeMode.Border,Color=h.Rim,Transparency=bj()},D)
bJ(D,14,.8,3)
local E=aB(D,t.BigIcon or t.Icon,nil,19,5)or aB(D,A and A[1],not A and tostring((t.Title or"")~=""and t.Title or t.Description)or nil,19,5)or aB(D,"bell",nil,19,5)
if E then
local F=a("Frame",{Name="Plate",Position=c(13,y and 6 or 13),Size=c(y and 28 or 36,y and 28 or 36),BackgroundColor3=B,BackgroundTransparency=.82,ZIndex=4},D)
al(F,y and 8 or 10)
E.Position,E.ImageColor3,E.Parent=ag(.5,.5),B,F end
local F=a("Frame",{Name="Body",BackgroundTransparency=1,Size=d(1,0,0,y and 44 or 67),AutomaticSize=Enum.AutomaticSize.Y,ZIndex=3},D)
a("UIPadding",{PaddingLeft=am(0,if not E then 13 elseif y then 50 else 59),PaddingRight=am(0,13),PaddingTop=am(0,y and 6 or 15),PaddingBottom=am(0,y and 10 or 20)},F)
a("UIListLayout",{Padding=am(0,1),SortOrder=Enum.SortOrder.LayoutOrder,VerticalAlignment=Enum.VerticalAlignment.Center},F)
local G,H
local function I()
local J,K=t.Title and t.Title~="",t.Description and t.Description~=""
if J then
G=G or ap(F,{TextSize=y and 13 or 14,Size=d(1,0,0,y and 15 or 18),TextColor3=t.TitleColor or h.TextPrimary,LayoutOrder=1,ZIndex=3})
G.Text=tostring(t.Title)end
if K then
H=H or ap(F,{FontFace=au,TextSize=y and 12 or 13,RichText=true,TextColor3=t.DescriptionColor or h.TextSecondary,TextWrapped=true,TextTruncate=Enum.TextTruncate.None,TextYAlignment=Enum.TextYAlignment.Top,Size=d(1,0,0,0),AutomaticSize=Enum.AutomaticSize.Y,LayoutOrder=2,ZIndex=3})
H.Text=tostring(t.Description)end
if G then
G.Visible=J end
if H then
H.Visible=K end end
I()
local J,K=cR(D,B,4)
J.AnchorPoint,J.Position=ab(0,1),d(0,13,1,y and-4 or-9)
local L=false
local M,N=os.clock(),false
local O,P,Q=aU,ae(u/aU,0,86400),nil
local R,S=tonumber(t.Steps),nil
local T=R or u==math.huge
if u<math.huge then
ai(a9,v)elseif not R then
J.Visible=false end
v._lifetime=R and math.huge or u
local function U()
if not L then
ac(C,aa.Move,{Size=d(1,0,0,D.AbsoluteSize.Y/w.UIScale.Scale)})end end
v._changed=function()
if L then
return end
I()
task.defer(U)
if R then
local V=ae((tonumber(t.Step)or 0)/ad(1,R),0,1)
K(af(aU*V+.5))
if V==1 and u<math.huge and not v._done then
v._done=true
Q=at(ah(u,4),function()
v:Destroy"timer"end)end end end
function v._close()
L=true
local V=table.find(a9,v)
if V then
table.remove(a9,V)end
if Q then
pcall(task.cancel,Q)end
ac(D,aa.Leave,{Position=z})
at(aa.Exit.Time,function()
ac(C,aa.Move,{Size=d(1,0,0,0)})
local W=table.remove(ba,1)
if W then
W()end
if#ba>0 then
q()end
at(aa.Move.Time,function()
C:Destroy()end)end)end
task.defer(function()
if L then
return end
ar(A and A[3]or"Notify")
U()
S=ac(D,aa.Move,{Position=d()})
local function V()
if T then
return end
Q=at(P,function()
O-=1
K(ad(0,O))
if O<=0 then
Q=nil
v:Destroy"timer"else
V()end end)end
if R then
v._changed()elseif not N then
V()end
D.MouseEnter:Connect(function()
N=true
if Q and not R then
pcall(task.cancel,Q)end end)
D.MouseLeave:Connect(function()
if N and not L then
V()end
N=false end)
v._hurry=function()
if L or N or T then
return end
if Q then
pcall(task.cancel,Q)end
P=ah(P,ad(.05,k-(os.clock()-M))/O)
V()end
if#ba>0 then
q()end end)
D.InputBegan:Connect(function(V)
if not aI(V)or L then
return end
local W,X=V.Position,ab(math.sign(z.X.Offset),math.sign(z.Y.Offset))
local Y,Z=0,false
aL(V,function(_)
if L then
return end
local aG=(_-W)/w.UIScale.Scale
Z=Z or ab(aG.X,aG.Y).Magnitude>g.TapSlop
if not Z then
return end
Y=aG.X*X.X+aG.Y*X.Y
if Y<0 then
Y=Y/(1-Y/24)end
if S then
S:Cancel()end
D.Position=c(af(Y*X.X+.5),af(Y*X.Y+.5))end,function(_,aG)
if L or aG and not Z then
return end
if not Z or not aG and(Y>90 or Y>8 and _:Dot(X)>500)then
return v:Destroy"user"end
S=ac(D,aa.Move,{Position=d()})end)end)end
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
aC(ba,C)end
e:SafeCallback(t.Callback,D or"script",x)end
if y then
z=self:GiveSignal(y.Destroying:Connect(function()
x:Destroy"timer"end))end
if t.SoundId and self.SoundEnabled then
a("Sound",{SoundId=b2(t.SoundId),Volume=tonumber(t.Volume)or 3,PlayOnRemove=true},cp):Destroy()end
if#a9<o()and#ba==0 then
C()else
ai(ba,C)
q()end
return x end
function e:SetNotifySide(t)
self.NotifySide=t
if aR and aR.Parent then
p(aR)end end end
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
local m=a("Frame",{Name="Field",Size=ag(1,1),ZIndex=2},k)
a1(m,9)
return a(l,{BackgroundTransparency=1,Position=c(6,6),Size=d(1,-12,1,-12),ZIndex=3},m),m end
function b.Setters(k,l,m)
for n,o in ipairs(l)do
k["Set"..o]=function(p,q)
k[o]=q
m(o)end end end
local k=aq(1,1,1)
function aw:AddImage(l,m)
local n=aP({Type="Image",Color=k,ScaleType=Enum.ScaleType.Fit,Transparency=0,BackgroundTransparency=0,Height=200},m)
local o,p,q
local function r()
if not o then
return end
o.Image,o.ScaleType,o.ImageTransparency=p or"",n.ScaleType,n.Transparency
o.ImageRectOffset,o.ImageRectSize=n.RectOffset,n.RectSize
f(o,{ImageColor3=function()
return q and n.Color==k and h.TextPrimary or n.Color end})end
local function s(t,u,v)
local w=bT(t)or{}
p,q=w.Url,w.IconName
n.RectOffset,n.RectSize=u or w.ImageRectOffset or Vector2.zero,v or w.ImageRectSize or Vector2.zero end
s(n.Image,n.RectOffset,n.RectSize)
function n:SetImage(t)
s(t)
n.Image=p or t
r()end
b.Setters(n,{"Color","RectOffset","RectSize","ScaleType","Transparency"},r)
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
p[r]=r=="Video"and b2(o.Video)or o[r]end end
b.Setters(o,l,q)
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
local ca,cu,aG=420,16,14
local bp=24
local cU,cv
do
local i,j=aq(1,1,1),aq()
local k,l,m=.88,.85,(bp-1)/bp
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
return m+.5/bp,1-s end
local t=if s>.97 then(1-(1-r)/k)/2 else.5+(1-s)/l/2
return q*m,ae(t,0,1)end
local p=12
local function q(r,s,t)
local u,v=p/r.Size.X.Offset,p/r.Size.Y.Offset
return ag(ae(s,u,1-u),ae(t,v,1-v))end
function cv(r,s,t,u,v,w,x,y,z)
local A=u/bp
local B=a("Frame",{Name="ColorField",Position=c(s,t),Size=c(u,af(A*v+.5)),BackgroundColor3=i,ZIndex=w},r)
a("UIGradient",{Color=ct()},B)
local function C(D,E,F,G,H,I,J)
local K=a("Frame",{Name=D,BackgroundColor3=E,Position=F,Size=G,ZIndex=H},B)
a("UIGradient",{Rotation=90,Transparency=I,Color=J},K)
return K end
C("Tint",i,d(),ag(1,.5),w+1,NumberSequence.new(1-k,1),ce)
C("Shade",j,ag(0,.5),ag(1,.5),w+1,NumberSequence.new(1,1-l),ce)
C("Greys",i,ag(m,0),ag(1-m,1),w+2,NumberSequence.new(0),ColorSequence.new(i,j))
b.Cells(B,bp,v,w+3)
B.Active=true
ch(B,function(D,E)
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
C,D=ah(C,F.X+G.X),ah(D,F.Y+G.Y)end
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
local A=b_().Keypoints
return z(A[1].Value,A[#A].Value)elseif x=="Popups"then
return z(h.PaneTop,h.PaneBottom)elseif x=="Accent"or x=="Toggles"or x=="Sliders"then
local A=aZ().Keypoints
return z(A[1].Value,A[#A].Value)end
return y(h[({Sidebar="Deep",Cards="Deep",Buttons="LensTint",Fields="Field",Tabs="LensTint",Titles="TextPrimary",Text="TextSecondary",Small="TextMuted",Icons="Glyph",Knobs="Knob",Borders="Rim",Edge="EdgeMid",Shadow="Shadow"})[x]])end
local x={[0]="Right",[45]="Down right",[90]="Down",[135]="Down left",[180]="Left",[225]="Up left",[270]="Up",[315]="Up right"}
local y={{Name="Paint",Icon="palette"},{Name="Glass",Icon="sparkles"},{Name="Shape",Icon="hexagon"},{Name="Fonts"},{Name="Looks",Icon="user"}}
local function z()
local A,B,C=h.Accent,b.Luminance(h.TextPrimary)>.4,b_().Keypoints
local D=C[B and 1 or#C].Value:Lerp(B and i or j,h.WindowClear)
for E=1,20 do
if b.Contrast(A,D)>=4 then
break end
A=A:Lerp(h.TextPrimary,.12)end
return A end
function b.Hairline(A)
return f(a("UIStroke",{Transparency=.72,ApplyStrokeMode=Enum.ApplyStrokeMode.Border},A),{Color="Glyph"})end
function b.RingColor(A)
return b.Luminance(A)>.8 and Color3.fromRGB(52,52,60)or i end
local function A(B,C,D,E,F)
local G=aB(B,C,nil,D,E)
if G then
G.ScaleType=Enum.ScaleType.Stretch end
return G and f(G,{ImageColor3=F})end
function cU(B)
local C,D,E,F=B.ScreenGui,B.Holder,B.Scale,B.Window
local G,H=1,"Window"
function B.OpenCustomize(I,J)
if B.Customizing then
if I then
B.Customizing.Show(I,J)end
return end
if not D.Visible or e.Unloaded then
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
local _,cw=b.Resolve(b.Current)
b.Painted=cw
for cV,cW in pairs(_)do
h[cV]=cW end
bg(true,false,Z)
if N then
N()end end
local Z
local function _()
if P then
return end
P=bb.Heartbeat:Connect(function()
P:Disconnect()
P=nil
if T then
return end
Z=Z or cF(F)
Y(Z())end)end
local function cw(cV)
if cV and cV==R and Q then
return end
R=cV
ai(L,b.Copy(b.Current))
if#L>40 then
table.remove(L,1)end end
local function cV()
if P then
P:Disconnect()
P=nil end
if b6()then
ao.Apply()end
Z=nil
Y()
local cW=L[#L]
if cW and b.Encode(cW)==b.Encode(b.Current)then
table.remove(L)
R=nil
return end
b.Current.mine,b.Current.name=true,nil
e.Theme=b.DEFAULT_NAME
bu()
e:UpdateKeybindFrame()
Q={}
local cX=Q
at(.5,function()
if Q~=cX then
return end
Q=nil
b.Save()end)end
local function cW(cX)
R=nil
e:_showLook(cX,.3)
if N then
N(true)end
b.Save()end
local cX=a("Frame",{Name="Customize",AnchorPoint=ab(.5,.5),BackgroundTransparency=1,ZIndex=1},C)
local cY=a("UIScale",{Scale=1},cX)
bv(cX,22,"ShadowTransparency",0)
local cZ=a("Frame",{Name="Body",Size=ag(1,1),Active=true,ClipsDescendants=true,ZIndex=1},cX)
local de=ci(cZ,e.CornerRadius,50,true)
local df=a("Frame",{Name="Sheen",Size=d(1,0,.55,0),BackgroundColor3=i,ZIndex=2},cZ)
local dg=al(df,e.CornerRadius)
f(a("UIGradient",{Rotation=90},df),{Transparency=cz})
local dh=setmetatable({Scale=cY,Holder=cX,PinControl=false,Found=false},{__index=B})
function dh:ShowTooltip()end
function dh:HideTooltip()end
local function di(dj,dk,dl,dm,dn,dp,dq,dr)
dr=dr or{}
return f(ap(dj,{Text=dk,TextSize=dl,FontFace=dr.Bold and bc or au,TextXAlignment=dr.Align or an.Left,Position=c(dm,dn),Size=c(dp,dr.Height or 18),ZIndex=dr.Z or 8},true),{TextColor3=dq})end
local function dj(dk,dl,dm,dn,dp,dq,dr,ds,dt)
dt=dt or{}
local du=dt.Medium and"Medium"or"Bold"
local dv=f(a("TextButton",{Name="Link",Text=dl,TextSize=dm,BackgroundTransparency=1,TextXAlignment=dt.Align or an.Left,TextTransparency=.08,Position=c(dn,dp),Size=c(dq,dt.Height or 28),ZIndex=9},dk),{TextColor3=dr,FontFace=function()
return ax[du]end})
dv.MouseEnter:Connect(function()
ac(dv,aa.Hover,{TextTransparency=0})end)
dv.MouseLeave:Connect(function()
ac(dv,aa.Leave,{TextTransparency=.08})end)
dv.MouseButton1Click:Connect(function()
ar"Press"
ds()end)
return dv end
local function dk(dl,dm,dn,dp,dq,dr,ds)
local dt=f(a("TextButton",{Name=dm,Position=c(dn,dp),Size=c(dq,dr),ZIndex=8},dl),{BackgroundColor3=function()
return b.Button.Color{}end,BackgroundTransparency=function()
return b.Button.Clear{}end})
ao.Corner(dt,10,"ButtonCorner",9)
f(a("UIGradient",{},dt),aW("Buttons",90))
local du=f(ao.Border(dt,b.Button.Rim{}),{Color="Rim"})
dt.MouseEnter:Connect(function()
ac(dt,aa.Hover,{BackgroundTransparency=b.Button.Clear{}-.08})
ac(du,aa.Hover,{Transparency=.5})
ar"Hover"end)
dt.MouseLeave:Connect(function()
ac(dt,aa.Leave,{BackgroundTransparency=b.Button.Clear{}})
ac(du,aa.Leave,{Transparency=b.Button.Rim{}})end)
dt.MouseButton1Click:Connect(function()
ar"Press"
ds()end)
return dt end
local function dl(dm,dn,dp)
local dq=a("Frame",{Name="Card",Position=c(aG,dn),Size=c(X.width-aG*2,dp),ZIndex=3},dm)
bM(dq,g.CardRadius)
return dq end
local function dm(dn,dp,dq,dr)
dq,dr=dq or 14,dr or 12
local ds=f(a("Frame",{Name="Mark",AnchorPoint=ab(0,.5),Position=c(dq,dr+11),Size=c(4,13),ZIndex=8},dn),{BackgroundColor3="Accent"})
al(ds,2)
return di(dn,dp,15,dq+12,dr,150,"TextPrimary",{Bold=true,Height=22})end
local dn=a("Frame",{Name="Head",BackgroundTransparency=1,Size=d(1,0,0,0),ZIndex=5},cZ)
local dp=a("Frame",{Name="Foot",BackgroundTransparency=1,AnchorPoint=ab(0,1),Position=ag(0,1),Size=d(1,0,0,56),ZIndex=5},cZ)
local dq=a("TextButton",{Name="PaintCover",BackgroundTransparency=1,Size=ag(1,1),Visible=false,ZIndex=4},B.Overlay)
local dr=a("Frame",{Name="PaintRing",BackgroundTransparency=1,Visible=false,ZIndex=6},B.Overlay)
local ds=al(dr,12)
local dt=f(a("UIStroke",{Thickness=2,Transparency=1},dr),{Color="TextPrimary"})
local du,dv=false,0
local function dw()
du=false
dv+=1
local dx=dv
ac(dt,aa.Exit,{Transparency=1})
at(aa.Exit.Time,function()
if dx==dv then
dr.Visible=false end end)end
local function dx(dy)
S=dy
if not dy or O~=1 then
return dw()end
local dz=dy==D
local dA,dB,dC=4,Vector2.zero,D.AbsoluteSize/E.Scale
if not dz then
local dD,dE,dF,dG=v(dy,B.Main)
if dF<=dD or dG<=dE then
return dw()end
dA=ah(dF-dD,dG-dE)>60*E.Scale and 2 or 5
dB,dC=B:ToLocal(ab(dD,dE)),ab(dF-dD,dG-dE)/E.Scale end
local dD={Position=c(dB.X-dA,dB.Y-dA),Size=c(dC.X+dA*2,dC.Y+dA*2)}
local dE=dy:FindFirstChildOfClass"UICorner"
ds.CornerRadius=am(0,(dz and e.CornerRadius or dE and dE.CornerRadius.Offset or 6)+dA)
if du then
return ac(dr,aa.Move,dD)end
du=true
dv+=1
dr.Position,dr.Size,dr.Visible=dD.Position,dD.Size,true
ac(dt,aa.Hover,{Transparency=0})end
local function dy(dz)
if dz=="Window"or dz=="Edge"or dz=="Shadow"or dz=="Borders"then
return D end
local dA,dB
t(B.Main,function(dC,dD)
if dD~=dz or ah(dC.AbsoluteSize.X,dC.AbsoluteSize.Y)<3*E.Scale then
return end
local dE,dF,dG,dH=v(dC,B.Main)
local dI=ad(0,dG-dE)*ad(0,dH-dF)
if dI>0 and(not dA or dI>dB)then
dA,dB=dC,dI end end)
return dA end
local dz={}
local function dA(dB,dC,dD,dE,dF,dG,dH,dI)
local dJ=a("Frame",{Name="Segments",Position=c(dC,dD),Size=c(dE,dF),ZIndex=4},dB)
a1(dJ,8)
local dK=(dE-6)/#dG
local dL=a("Frame",{Name="Choice",BackgroundTransparency=1,Position=c(3,3),Size=c(dK,dF-6),ZIndex=5},dJ)
a2(dL,6,5,false,true)
local dM,dN={},1
for dO,dP in ipairs(dG)do
local dQ=a("TextButton",{Name="Segment",BackgroundTransparency=1,Position=c(3+(dO-1)*dK,0),Size=d(0,dK,1,0),ZIndex=8},dJ)
dM[dO]=di(dQ,dP,12,0,0,dK,function()
return dN==dO and h.TextPrimary or h.TextMuted end,{Align=an.Center,Height=dF})
if dH then
f(dM[dO],{FontFace=function()
return dH(dO)end})end
dQ.MouseButton1Click:Connect(function()
ar"Tab"
dI(dO)end)end
return dJ,function(dO,dP)
dL.Visible=dO~=nil
dN=dO
for dQ,dR in ipairs(dM)do
dR.TextColor3=dN==dQ and h.TextPrimary or h.TextMuted end
if not dO then
return end
local dQ={Position=c(3+(dO-1)*dK,3)}
if dP then
dL.Position=dQ.Position else
ac(dL,aa.Move,dQ)end end end
dz[1]=function(dB,dC)
local dD=X.width-aG*2
local dE=dD-28
local dF=dC<330
local dG=dF and 34 or 42
local dH=dG+(dF and 30 or 38)
local dI=dE/bp
local dJ,dK,dL=dF and 42 or 46,dF and 8 or 12,dF and 28 or 36
local dM=dJ+dK+dL+(dF and 28 or 36)
local dN=ae(af((dC-dH-8-dM)/dI),4,14)
local dO=dl(dB,0,af(dM+dN*dI+.5))
dO.Active=true
local dP=dm(dO,"")
local dQ={}
local dR=1
local dS=b.PartNamed[H]
local dT=aE()
local function dU()
local dV=b.Current.paint[dS.Key]
return dV and dV.stops or w(dS.Key),dV end
local function dV()
local dW,dX=dU()
if not dX then
dX={stops=dW,angle=dS.Key=="Window"and 90 or(dS.Key=="Accent"or dS.Key=="Toggles"or dS.Key=="Sliders")and 0 or 90}
b.Current.paint[dS.Key]=dX end
return dX.stops,dX end
local function dW(dX)
local dY=#dU()
if dX==(dY>1)then
return end
cw()
local dZ,d_=dV()
if dX then
local d0=d_.stops[1].color
local d1,d2,d3=d0:ToHSV()
d_.stops=dQ[dS.Key]or{{color=d0,position=0},{color=d2<.06 and d0:Lerp(d3>.5 and j or i,.4)or Color3.fromHSV((d1+.11)%1,d2,d3),position=1}}
d_.stops[1].color=d0 else
dQ[dS.Key]=d_.stops
d_.stops={{color=d_.stops[dR].color,position=0}}end
dR=1
cV()end
local dX,dY=dA(dO,14+dE-142,9,142,28,{"Solid","Gradient"},nil,function(dX)
dW(dX==2)end)
local dZ
local d_,d0={},{}
local d1
local function d2(d3,d4,d5)
local d6=dV()
d6[dR].color=d3
d1={d4,d5}
_()end
dZ=cv(dO,14,dJ,dE,dN,4,function(d3,d4,d5)
cw()
local d6=dZ.AbsoluteSize
for d7,d8 in ipairs(d_)do
local d9,ea=(d8.Position.X.Scale-d4)*d6.X,(d8.Position.Y.Scale-d5)*d6.Y
if d7~=dR and d9*d9+ea*ea<(13*cY.Scale)^2 then
dR=d7
N()
return end end
ar"Press"
d2(d3,d4,d5)end,d2,function()
d1=nil
cV()end)
local d3=dJ+af(dN*dI+.5)+dK
local d4=a("Frame",{Name="Ramp",Position=c(14,d3+(dL-26)/2),Size=c(dE-dL-14,26),BackgroundColor3=i,Active=true,ZIndex=4},dO)
al(d4,9)
local d5=a("UIGradient",{},d4)
b.Hairline(d4)
local d6=a("TextButton",{Name="Direction",Position=c(14+dE-dL,d3),Size=c(dL,dL),BackgroundColor3=i,ZIndex=4},dO)
al(d6,11)
local d7=a("UIGradient",{},d6)
b.Hairline(d6)
local d8=a("Frame",{Name="Arrow",BackgroundTransparency=1,AnchorPoint=ab(.5,.5),Position=ag(.5,.5),Size=c(18,18),ZIndex=5},d6)
local d9={}
for ea,eb in ipairs{{9,9,16,0},{13.6,6.2,8,45},{13.6,11.8,8,-45}}do
d9[ea]=a("Frame",{AnchorPoint=ab(.5,.5),Position=d(eb[1]/18,0,eb[2]/18,0),Size=c(eb[3],2),Rotation=eb[4],ZIndex=6},d8)end
d6.MouseButton1Click:Connect(function()
cw()
local ea,eb=dV()
eb.angle=(af(eb.angle/45+.5)*45+45)%360
ar"Tick"
cV()end)
ch(d4,function(ea)
local eb=dU()
if#eb<2 then
return false end
local ec,ed=1,math.huge
for ee,ef in ipairs(eb)do
if aj(ef.position-ea)<ed then
ec,ed=ee,aj(ef.position-ea)end end
cw()
dR=ec
N()
return ed*d4.AbsoluteSize.X<14 and eb[ec].position or nil end,function(ea)
local eb=dV()
local ec=eb[dR]
if aj(ec.position-ea)<.002 then
return end
ec.position=ae(ea,0,1)
table.sort(eb,function(ed,ee)
return ed.position<ee.position end)
dR=table.find(eb,ec)
_()end,cV)
local ea,eb,ec,ed,ee,ef
local eg=d3+dL+(dF and 1 or 4)
ea=f(a("TextBox",{Name="Hex",BackgroundTransparency=1,ClearTextOnFocus=false,Text="",TextSize=13,TextXAlignment=an.Left,Position=c(14,eg),Size=c(74,26),ZIndex=9},dO),{TextColor3="TextPrimary",FontFace=function()
return ax.Bold end})
ea.FocusLost:Connect(function()
if T or not ea.Parent or O~=1 then
return end
local eh=ea.Text:gsub("[#%s]","")
if#eh==3 then
eh=eh:gsub("%x","%0%0")end
if#eh==6 and not eh:find"%X"then
cw()
dV()[dR].color=Color3.fromHex(eh)
cV()end
N()end)
eb=dj(dO,"Add",13,98,eg,34,z,function()
local eh=#dU()
if eh>=b.MAX_STOPS then
return end
cw()
local ei=dV()
if eh==1 then
table.remove(L)
return dW(true)end
local ej,ek=.5,-1
for el=1,#ei-1 do
local em=ei[el+1].position-ei[el].position
if em>ek then
ej,ek=(ei[el+1].position+ei[el].position)/2,em end end
local el={color=b.Sample(ei,ej),position=ej}
ai(ei,el)
table.sort(ei,function(em,en)
return em.position<en.position end)
dR=table.find(ei,el)
cV()end,{Height=26})
ec=dj(dO,"Flip",13,140,eg,34,z,function()
cw()
local eh=dV()
for ei,ej in ipairs(eh)do
ej.position=1-ej.position end
table.sort(eh,function(ei,ej)
return ei.position<ej.position end)
dR=#eh-dR+1
cV()end,{Height=26})
ed=dj(dO,"Remove",13,180,eg,56,z,function()
cw()
table.remove(dV(),dR)
dR=1
cV()end,{Height=26})
ee=dj(dO,"Reset",13,dE-138,eg,44,"TextMuted",function()
cw()
b.Current.paint[dS.Key],dQ[dS.Key]=nil,nil
dR=1
cV()end,{Height=26,Align=an.Right})
ef=di(dO,"",12,dE-84,eg,98,"TextMuted",{Align=an.Right,Height=26})
local eh=dl(dB,dO.Size.Y.Offset+8,dH)
local ei=dD-14-dG/2
local ej=ei//(ei//56)
local ek=14-(ej-dG)//2
local el=a("ScrollingFrame",{Name="Parts",BackgroundTransparency=1,Size=ag(1,1),CanvasSize=c(#b.Parts*ej+ek*2,0),ScrollBarThickness=0,ScrollingDirection=Enum.ScrollingDirection.X,ZIndex=4},eh)
local em=f(a("UIStroke",{Thickness=2.5,ApplyStrokeMode=Enum.ApplyStrokeMode.Border}),{Color="Accent"})
local en,eo={},{}
local ep,eq
local function er(es,et)
dS,H,dR=b.PartNamed[es],es,1
dx(et or dy(es))
N()
local eu=(dS.Index-1)*ej
local ev,ew=el.CanvasPosition.X,dD-80
if eu<ev or eu>ev+ew then
ac(el,aa.Move,{CanvasPosition=ab(ad(0,eu-ew/2),0)})end end
for es,et in ipairs(b.Parts)do
local eu=ek+(es-1)*ej
local ev=a("TextButton",{Name=et.Key,BackgroundTransparency=1,Position=c(eu,0),Size=d(0,ej,1,0),ZIndex=5},el)
local ew=f(a("Frame",{Name="Dab",AnchorPoint=ab(.5,0),Position=d(.5,0,0,dF and 7 or 10),Size=c(dG,dG),ZIndex=6},ev),{BackgroundColor3=function()
if et.Fill then
return i end
local ew=b.Painted[et.Key]
return ew and ew.Color or w(et.Key)[1].color end})
if et.Fill then
f(a("UIGradient",{},ew),{Color=function()
local ex=b.Painted[et.Key]
return ex and ex.Sequence or b.Sequence(w(et.Key))end,Rotation=function()
local ex=b.Painted[et.Key]
return ex and ex.Angle or 0 end})end
al(ew,dG*.3)
local ex=di(ev,et.Name,11,0,(dF and 9 or 13)+dG,ej,function()
return dS==et and h.TextPrimary or h.TextMuted end,{Align=an.Center,Height=16})
ev.MouseButton1Click:Connect(function()
ar"Press"
er(et.Key)end)
en[et]={Dab=ew,Name=ex,Line=b.Hairline(ew)}end
N=function()
local es,et=dU()
dR=ae(dR,1,#es)
local eu=#es>1
local ev=dS.Fill==true
dT(dP,"Text",dS.Name)
dT(dX,"Visible",ev)
if ev and ep~=eu then
dY(eu and 2 or 1,ep==nil)
ep=eu end
local ew=b.Sequence(es)
d5.Color,d7.Color=ew,ew
local ex=et and et.angle or 90
if not et and(dS.Key=="Accent"or dS.Key=="Toggles"or dS.Key=="Sliders")then
ex=0 end
dT(d7,"Rotation",ex)
dT(d8,"Rotation",ex)
dT(d6,"Visible",eu)
dT(d4,"Size",c(eu and dE-dL-14 or dE,26))
local ey=b.Luminance(b.Sample(es,.5))>.45 and j or i
for ez,eA in ipairs(d9)do
dT(eA,"BackgroundColor3",ey)end
for ez=#d_,#es+1,-1 do
d_[ez]:Destroy()
d0[ez]:Destroy()
d_[ez],d0[ez],eo[ez]=nil,nil,nil end
for ez,eA in ipairs(es)do
if not d_[ez]then
d_[ez]=a("Frame",{Name="Knob",AnchorPoint=ab(.5,.5),ZIndex=9},dZ)
al(d_[ez],9)
a("UIStroke",{Thickness=3},d_[ez])
d0[ez]=a("Frame",{Name="Stop",AnchorPoint=ab(.5,.5),Size=c(18,18),ZIndex=6},d4)
al(d0[ez],6)
eo[ez]=a("UIStroke",{},d0[ez])end
local eB=ez==dR
local eC,eD=o(eA.color)
if eB and d1 then
eC,eD=d1[1],d1[2]end
local eE,eF=d_[ez],d0[ez]
dT(eE,"BackgroundColor3",eA.color)
dT(eF,"BackgroundColor3",eA.color)
dT(eo[ez],"Color",b.RingColor(eA.color))
dT(eE:FindFirstChildOfClass"UIStroke","Color",b.RingColor(eA.color))
dT(eE,"Position",q(dZ,eC,eD))
dT(eE,"Size",eB and c(30,30)or c(22,22))
dT(eE,"ZIndex",eB and 10 or 9)
dT(eF,"Position",d(eA.position,13*(1-2*eA.position),.5,0))
dT(eF,"ZIndex",eB and 7 or 6)
dT(eo[ez],"Thickness",eB and 3 or 1.5)
dT(eF,"Visible",eu)end
if not ea:IsFocused()then
ea.Text="#"..es[dR].color:ToHex():upper()end
dT(eb,"Visible",ev and#es<b.MAX_STOPS)
dT(ec,"Visible",eu)
dT(ed,"Visible",#es>2)
dT(ee,"Visible",et~=nil)
dT(ee,"Position",c(eu and dE-138 or dE-30,ee.Position.Y.Offset))
dT(ef,"Text",x[af(ex+.5)]or"")
dT(ef,"Visible",eu)
if eq~=dS then
eq=dS
em.Parent=en[dS].Dab
for ez,eA in pairs(en)do
eA.Line.Enabled=dS~=ez
eA.Name.TextColor3=dS==ez and h.TextPrimary or h.TextMuted end end end
local function es(et)
if u(B.MinimizeButton,et)then
return e:Toggle(false)end
if u(B.CustomizeButton,et)then
return B.Customizing.Close()end
for eu,ev in ipairs(F.Tabs)do
if ev~=F.ActiveTab and u(ev.Button,et)and u(B.Sidebar,et)then
ev:Show()
at(aa.Move.Time,function()
if not T and O==1 then
dx(dy(dS.Key))end end)
return end end
local eu,ev,ew
t(B.Main,function(ex,ey)
if ey=="Knobs"then
return end
local ez,eA,eB,eC=v(ex,B.Main)
if et.X<ez or et.Y<eA or et.X>eB or et.Y>eC then
return end
local eD=ex.AbsoluteSize
local eE=eD.X*eD.Y
if not eu or eE<=ew then
eu,ev,ew=ex,ey,eE end end)
ar"Press"
er(ev or"Window",eu or D)end
local et=dq.InputBegan:Connect(function(et)
if aI(et)then
es(et.Position)end end)
ai(U,et)
dq.Visible=true
N()
task.defer(function()
if not T and O==1 then
dx(dy(dS.Key))end end)
return function()
et:Disconnect()
dq.Visible=false end end
local function dB(dC)
local dD=bA(dh)
dD.Scope.hidden,dD.Attach,dD.Schedule=false,function()end,function()end
local dE=a4(dh,dD)
dE.Frame=dC
return dE end
local function dC(dD,dE,dF)
local dG=a("Frame",{Name="Card",Position=c(aG,0),Size=c(X.width-aG*2,0),AutomaticSize=Enum.AutomaticSize.Y,ZIndex=3},dD)
bM(dG,g.CardRadius)
a("UIPadding",{PaddingTop=am(0,12),PaddingBottom=am(0,14),PaddingLeft=am(0,14),PaddingRight=am(0,14)},dG)
aV(dG,dF)
local dH=dB(dG)
local dI=a("Frame",{Name="Title",BackgroundTransparency=1,Size=d(1,0,0,22),LayoutOrder=dH:NextOrder()},dG)
dm(dI,dE,0,0)
return dH end
local function dD(dE,dF,dG,dH,dI)
local dJ=ae(af((dG-28-22-#dH*46-(dI and 30 or 0))/(#dH+(dI and 1 or 0))),9,16)
local dK=dC(dE,dF,dJ)
local dL,dM={},false
for dN,dO in ipairs(dH)do
local dP,dQ=dO[1],b.Settings[dO[1]]
local dR=b.Setting(dP)or e.CornerRadius
dL[dP]=dK:AddSlider(nil,{Text=dO[2],Min=dQ[1],Max=dQ[2],Default=dR,Suffix=dO[3],Callback=function(dS)
if dM or b.Current.set[dP]==dS then
return end
cw(dP)
b.Current.set[dP]=dS
if dO[4]then
if dP=="WindowCorner"then
F:SetCornerRadius(dS)end
ao.Apply()end
cV()end})end
local dN=dI and dI(dK)
dK.Host:Build()
N=function(dO)
if not dO then
return end
dM=true
for dP,dQ in pairs(dL)do
dQ:SetValue(b.Setting(dP)or e.CornerRadius)end
dM=false
if dN then
dN()end end end
local function dE(dF,dG,dH)
local dI=false
local dJ=dF:AddToggle(nil,{Text=dG,Default=not b.Current[dH],Callback=function(dJ)
if dI then
return end
cw()
b.Current[dH]=not dJ or nil
cV()end})
return function()
dI=true
dJ:SetValue(not b.Current[dH])
dI=false end end
dz[2]=function(dF,dG)
dD(dF,"Glass",dG,{{"Clear","See-through","%"},{"Cards","Card strength","%"},{"Edge","Edge light","%"},{"Shine","Shine","%"},{"Shadow","Shadow","%"},{"Popups","See-through popups","%"}})end
dz[3]=function(dF,dG)
dD(dF,"Shape",dG,{{"WindowCorner","Window corners"," px",true},{"CardCorner","Card corners"," px",true},{"ButtonCorner","Button corners"," px",true},{"SwitchCorner","Switch corners"," px",true},{"SliderHeight","Slider height"," px",true},{"Border","Border width"," px",true}},function(dH)
return dE(dH,"Moving pixels","still")end)end
local dF={"Titles","Text","Small"}
dz[4]=function(dG,dH)
local dI=X.width-aG*2
local dJ=dI-28
local dK=true
local dL,dM=4,6
local dN=42
local dO=math.ceil(#bO/dL)
local dP=dl(dG,0,40+dO*(dN+dM)+8)
dm(dP,"Font")
local dQ,dR={},{}
for dS,dT in ipairs(bO)do
local dU=(dS-1)%dL
local dV=dU*(dJ+dM)//dL
local dW=(dU+1)*(dJ+dM)//dL-dM-dV
local dX=f(a("TextButton",{Name="Face",BackgroundTransparency=.92,Position=c(14+dV,40+(dS-1)//dL*(dN+dM)),Size=c(dW,dN),ZIndex=4},dP),{BackgroundColor3="LensTint"})
ao.Corner(dX,9,"ButtonCorner",9)
dQ[dT.Name]=f(a("UIStroke",{ApplyStrokeMode=Enum.ApplyStrokeMode.Border},dX),{Color=function()
return e.FontFamily==dT.Name and h.Accent or h.Rim end})
dR[dS]=di(dX,"Aa",18,0,3,dW,"TextPrimary",{Align=an.Center,Height=22})
f(dR[dS],{FontFace=function()
return bP(dT,ah(900,b.Setting"Weight"+200))end})
local dY=di(dX,dT.Name,dT.Label or 10,0,25,dW,"TextMuted",{Align=an.Center,Height=13})
f(dY,{FontFace=function()
return bP(dT,500)end})
dX.MouseEnter:Connect(function()
ac(dX,aa.Hover,{BackgroundTransparency=.84})end)
dX.MouseLeave:Connect(function()
ac(dX,aa.Leave,{BackgroundTransparency=.92})end)
dX.MouseButton1Click:Connect(function()
ar"Press"
cw()
b.Current.font=dT.Name
cV()
N(true)end)end
local dS=dl(dG,dP.Size.Y.Offset+8,82)
di(dS,"Boldness",13,14,12,74,"TextSecondary",{Height=28})
local dT,dU,dV
local function dW()
return b.Fonts[e.FontFamily]end
local function dX()
local dY=dW()
if dV~=dY.Weights then
dV=dY.Weights
if dT then
dT:Destroy()end
local dZ={}
for d_,d0 in ipairs(dY.Weights)do
dZ[d_]=#dY.Weights<=4 and cn[d0]or"Aa"end
dT,dU=dA(dS,90,11,dJ-76,30,dZ,function(d_)
return bP(dY,dY.Weights[d_])end,function(d_)
cw()
b.Current.set.Weight=dY.Weights[d_]
cV()
N(true)end)end
local dZ,d_=b.Setting"Weight",1
for d0,d1 in ipairs(dY.Weights)do
if aj(d1-dZ)<aj(dY.Weights[d_]-dZ)then
d_=d0 end end
dU(d_)end
local function dY()
local dZ=dW()
if dZ.Learned then
return end
task.spawn(function()
if dd(dZ)and dK and not T and dW()==dZ then
dX()end end)end
di(dS,"Size",13,14,44,74,"TextSecondary",{Height=28})
local dZ,d_=false,b.Settings.TextSize
local d0=dB(a("Frame",{Name="Size",BackgroundTransparency=1,Position=c(28,45),Size=c(dJ-14,28),ZIndex=4},dS))
local d1=d0:AddSlider(nil,{Text="",Min=d_[1],Max=d_[2],Default=b.Setting"TextSize",Suffix="%",Compact=true,Callback=function(d1)
if dZ or b.Setting"TextSize"==d1 then
return end
cw"TextSize"
b.Current.set.TextSize=d1
ao.Apply()
cV()end})
d0.Host:Build()
local d2=dJ/bp
local d3=dP.Size.Y.Offset+82+16
local d4=ae(af((dH-d3-46-38)/d2),3,8)
local d5=dl(dG,d3,af(46+d4*d2+.5)+38)
dm(d5,"Text color")
local d6=1
local d7={"All","Titles","Text","Small"}
local d8=ah(206,dJ-116)
local d9,ea=dA(d5,14+dJ-d8,9,d8,28,d7,nil,function(d9)
d6=d9
N(true)end)
local eb,ec,ed
local function ee(ef,eg,eh)
ed={eg,eh}
for ei,ej in ipairs(dF)do
if d6==1 or d6==ei+1 then
b.Current.paint[ej]={stops={{color=ef,position=0}},angle=90}end end
_()end
eb=cv(d5,14,46,dJ,d4,4,function(ef,eg,eh)
dG.ScrollingEnabled=false
cw()
ar"Press"
ee(ef,eg,eh)end,ee,function()
dG.ScrollingEnabled=true
ed=nil
cV()end)
ec=a("Frame",{Name="Knob",AnchorPoint=ab(.5,.5),Size=c(24,24),ZIndex=9},eb)
al(ec,8)
local ef=a("UIStroke",{Thickness=3},ec)
local eg=46+af(d4*d2+.5)+4
local eh=dj(d5,"Reset",13,14+dJ-102,eg,44,"TextMuted",function()
cw()
for eh,ei in ipairs(dF)do
if d6==1 or d6==eh+1 then
b.Current.paint[ei]=nil end end
cV()end,{Height=30,Align=an.Right})
local ei=dB(a("Frame",{Name="Readable",BackgroundTransparency=1,Position=c(14,eg),Size=c(dJ,30),ZIndex=8},d5))
local ej=dE(ei,"Keep text readable","raw")
ei.Host:Build()
N=function(ek)
if ek then
dX()
dY()
for el,em in pairs(dQ)do
local en=e.FontFamily==el
em.Thickness,em.Transparency=en and 2 or 1,en and 0 or.75
em.Color=en and h.Accent or h.Rim end
ea(d6)
dZ=true
d1:SetValue(b.Setting"TextSize")
dZ=false
ej()end
local el=dF[d6==1 and 2 or d6-1]
local em=b.Current.paint[el]
local en=em and em.stops[1].color or w(el)[1].color
local eo,ep=o(en)
if ed then
eo,ep=ed[1],ed[2]end
ec.Position,ec.BackgroundColor3=q(eb,eo,ep),en
ef.Color=b.RingColor(en)
local eq=false
for er,es in ipairs(dF)do
if(d6==1 or d6==er+1)and b.Current.paint[es]then
eq=true end end
eh.Visible=eq end
N(true)
return function()
dK=false end end
dz[5]=function(dG)
local dH=X.width-aG*2
local dI=af((dH-12)/2)
local dJ=af(dI*.52)
local dK={}
local function dL(dM,dN,dO)
local dP,dQ=b.Resolve(dM.look)
local dR=dN==0
local dS=dQ.Accent and dQ.Accent.Sequence or ColorSequence.new(dP.AccentDeep,dP.Accent)
local dT=c(aG+dN%2*(dI+12),dO+dN//2*(dJ+34))
local dU=a("TextButton",{Name="Look",BackgroundColor3=i,Position=dT,Size=c(dI,dJ),ZIndex=4},dG)
ao.Corner(dU,12,"CardCorner",12)
local dV=a("UIGradient",{Rotation=dQ.Window and dQ.Window.Angle or 115,Color=dQ.Window and dQ.Window.Sequence or ColorSequence.new{ColorSequenceKeypoint.new(0,dP.PaneTop),ColorSequenceKeypoint.new(.5,dP.PaneMid),ColorSequenceKeypoint.new(1,dP.PaneBottom)}},dU)
if dR then
f(dV,{Color=b_,Rotation=aW("Window",115).Rotation})
f(a("UIStroke",{Thickness=2,ApplyStrokeMode=Enum.ApplyStrokeMode.Border},dU),{Color="Accent"})else
a("UIStroke",{Color=dP.Rim,Transparency=.6,ApplyStrokeMode=Enum.ApplyStrokeMode.Border},dU)end
local function dW(dX,dY,dZ,d_,d0,d1,d2)
local d3=a("Frame",{Position=ag(dX,dY),Size=ag(dZ,d_),BackgroundColor3=dP[d0]or i,BackgroundTransparency=d1,ZIndex=5},dU)
if dR and dP[d0]then
f(d3,{BackgroundColor3=d0})end
if d2 then
al(d3,d2)end
return d3 end
for dX=0,2 do
dW(.06,.14+dX*.17,.17,.08,dX==0 and"LensTint"or"Glyph",dX==0 and.4 or.7,3)end
local dX=dW(.29,.1,.65,.8,"Deep",.5,8)
if dR then
f(dX,{BackgroundColor3=function()
return b.Painted.Cards and b.Painted.Cards.Color or h.Deep end})elseif dQ.Cards then
dX.BackgroundColor3=dQ.Cards.Color end
for dY,dZ in ipairs{{.34,.4},{.8,.1}}do
local d_=a("UIGradient",{Color=dS},dW(dZ[1],.24,dZ[2],.13,nil,0,4))
if dR then
f(d_,{Color=aZ})end end
for dY=0,1 do
dW(.34,.5+dY*.16,.34-dY*.1,.06,"TextPrimary",.35,2)end
local dY=di(dG,dM.name,13,dT.X.Offset+2,dT.Y.Offset+dJ+6,dI-62,"TextPrimary",{Bold=true})
ai(dK,dU)
ai(dK,dY)
if dR then
ai(dK,di(dG,"In use",12,dT.X.Offset+dI-62,dT.Y.Offset+dJ+6,60,z,{Align=an.Right}))else
dU.MouseButton1Click:Connect(function()
cw()
ar"Open"
local dZ=b.Copy(dM.look)
dZ.name,dZ.mine=dM.name,true
cW(dZ)end)
ai(dK,dj(dG,"Delete",12,dT.X.Offset+dI-62,dT.Y.Offset+dJ+2,60,"TextMuted",function()
local dZ,d_=b.Find(dM.name)
if d_ then
table.remove(b.Saved,d_)end
b.Relist()
b.Save()
N(true)end,{Medium=true,Align=an.Right,Height=26}))end end
local dM=dl(dG,0,136)
local dN=dH-28
local function dO(dP,dQ,dR,dS,dT)
local dU=f(a("TextBox",{Name=dQ,BackgroundTransparency=1,ClearTextOnFocus=false,Text="",PlaceholderText=dR,TextSize=13,TextXAlignment=an.Left,ClipsDescendants=true,Position=c(14,dP),Size=c(dN-112,36),ZIndex=8},dM),{TextColor3="TextPrimary",PlaceholderColor3="TextMuted",FontFace=function()
return ax.Medium end})
local dV
dV=dj(dM,dS,13,14+dN-108,dP,108,z,function()
dT(dU,dV)end,{Align=an.Right,Height=36})
f(a("Frame",{Position=c(14,dP+37),Size=d(1,-28,0,1),BackgroundTransparency=.85,Visible=dP<80,ZIndex=5},dM),{BackgroundColor3="Rim"})
return dU,dV end
local dP,dQ={},{}
local function dR(dS,dT)
dP[dS]=dP[dS]or dS.Text
local dU={}
dQ[dS],dS.Text=dU,dT
at(1.6,function()
if dQ[dS]==dU and dS.Parent then
dS.Text=dP[dS]end end)end
dO(10,"NewName","Name this look","Save",function(dS,dT)
local dU=b.Current.paint.Window
local dV=b.CleanName(dS.Text)
if dV==""then
dV=b.FreeName(dU and b.Describe(dU.stops)or"Look")elseif dV==b.DEFAULT_NAME or rawget(aK,dV)then
dV=b.FreeName(dV)end
local dW=b.Find(dV)
if dW then
dW.look=b.Copy(b.Current)elseif#b.Saved>=24 then
return dR(dT,"Full, delete one")else
ai(b.Saved,1,{name=dV,look=b.Copy(b.Current)})end
dS.Text=""
b.Relist()
b.Save()
N(true)
dR(dT,"Saved")end)
dO(50,"MyCode","Share this look with a code","Copy my code",function(dS,dT)
local dU=b.Encode(b.Current)
local dV=typeof(setclipboard)=="function"and setclipboard or typeof(toclipboard)=="function"and toclipboard
if dV and pcall(dV,dU)then
dR(dT,"Copied")else
dS.Text=dU end end)
dO(90,"Paste","Paste a friend's code here","Use it",function(dS,dT)
local dU=b.Decode(dS.Text)
if not dU then
return dR(dT,"Not a code")end
cw()
dS.Text=""
dU.mine=true
cW(dU)
dR(dT,"Done")end)
N=function(dS)
if not dS then
return end
for dT,dU in ipairs(dK)do
dU:Destroy()end
table.clear(dK)
dL({name="Now",look=b.Current},0,148)
for dT,dU in ipairs(b.Saved)do
dL(dU,dT,148)end
dG.CanvasSize=c(0,148+math.ceil((#b.Saved+1)/2)*(dJ+34)+6)end
N(true)end
local dG,dH,dI=nil,{},nil
local function dJ(dK,dL,dM)
local dN=dK:FindFirstChild("Arrow",true)
for dO,dP in ipairs(dN and dN:GetChildren()or{})do
if dM then
ac(dP,dM,{BackgroundTransparency=dL})else
dP.BackgroundTransparency=dL end end end
local function dK(dL,dM,dN)
local dO=dL[dM]
f(dL,{[dM]=dN})
local dP=dL[dM]
if dO==dP then
return end
dL[dM]=dO
ac(dL,aa.Hover,{[dM]=dP})end
function W(dL,dM,dN)
if typeof(dL)=="string"then
for dO,dP in ipairs(y)do
if dP.Name==dL then
dL=dO end end end
if not y[dL]then
dL=1 end
if dM and b.PartNamed[dM]then
H=dM end
if dL==1 then
B:ClosePopup()end
if dI then
dI()end
dI,N=nil,nil
local dO=O and dL<O and-1 or 1
local dP=0
if M then
local dQ=M
if dN then
dQ:Destroy()else
dQ.Interactable,dQ.ScrollingEnabled=false,false
dP=dQ.Position.X.Scale
dJ(dQ,1,aa.Press)
ac(dQ,aa.Move,{Position=d(-dO,0,0,dQ.Position.Y.Offset)})
at(aa.Move.Time,function()
dQ:Destroy()end)end end
O,G=dL,dL
dx(nil)
local dQ=X.header+X.tabs+8
local dR=X.height-dQ-58
M=a("ScrollingFrame",{Name="Page",BackgroundTransparency=1,Position=c(0,dQ),Size=d(1,-4,0,dR),CanvasSize=d(),AutomaticCanvasSize=dL~=5 and Enum.AutomaticSize.Y or Enum.AutomaticSize.None,ScrollingDirection=Enum.ScrollingDirection.Y,ScrollingEnabled=dL~=1,ScrollBarThickness=dL~=1 and 3 or 0,ScrollBarImageTransparency=.5,ZIndex=5},cZ)
f(M,{ScrollBarImageColor3="Glyph"})
dI=dz[dL](M,dR)
if not dN then
M.Position=d(dP+dO,0,0,dQ)
local dS=M
dJ(dS,1)
at(aa.Move.Time*.7,function()
if dS.Parent then
dJ(dS,0,aa.Hover)end end)
ac(M,aa.Move,{Position=c(0,dQ)})end
for dS,dT in ipairs(dH)do
local dU=dS==dL
local dV=dU and"TextPrimary"or"TextMuted"
if dT.Icon then
dK(dT.Icon,dT.Icon:IsA"TextLabel"and"TextColor3"or"ImageColor3",dV)end
if dT.Label then
dK(dT.Label,"TextColor3",dV)end end
dG:SetTarget(aG+(dL-1)*dG.length)
if dN then
dG:Snap()end end
local function dL()
dn:ClearAllChildren()
dp:ClearAllChildren()
table.clear(dH)
local dM=X.kind=="side"
local function dN(dO,dP)
local dQ=dk(dn,"Close",dO-15,dP-15,30,30,function()
B.Customizing.Close()end)
for dR,dS in ipairs{45,-45}do
local dT=f(a("Frame",{AnchorPoint=ab(.5,.5),Position=ag(.5,.5),Size=c(13,2),Rotation=dS,ZIndex=9},dQ),{BackgroundColor3="TextPrimary"})
al(dT,1)end end
if X.header>0 then
di(dn,"Customize",20,aG+4,9,240,"TextPrimary",{Bold=true,Height=24})
di(dn,"Tap any part of your menu to paint it",12,aG+4,33,320,"TextMuted",{Height=16})
dN(X.width-aG-15,30)elseif dM then
dN(X.width-aG-15,27)end
local dO=X.width-aG*2-(dM and 40 or 0)
local dP=dO/#y
local dQ,dR=X.header+(X.header>0 and 0 or 8),X.tabs-(X.header>0 and 0 or 8)
local dS=a("Frame",{Name="Lens",BackgroundTransparency=1,Position=c(aG,dQ),Size=c(dP,dR),ZIndex=5},dn)
local dT=a2(dS,g.TabRadius,5,true,true)
dG=bz(dS,dT,{Axis="X",Width=dP,MaxStretch=26,StretchPerSpeed=.04,Squash=3,PressX=4,PressY=2})
for dU,dV in ipairs(y)do
local dW=a("TextButton",{Name=dV.Name,BackgroundTransparency=1,Position=c(aG+(dU-1)*dP,dQ),Size=c(dP,dR),ZIndex=8},dn)
local dX={Icon=dV.Icon and A(dW,dV.Icon,19,9,"TextMuted")}
if not dV.Icon then
dX.Icon=di(dW,"Aa",16,0,0,40,"TextMuted",{Align=an.Center,Bold=true,Height=20,Z=9})
dX.Icon.AnchorPoint=ab(.5,.5)end
if dX.Icon then
dX.Icon.Position=d(.5,0,dM and.5 or 0,dM and 0 or 17)end
if not(dM and dX.Icon)then
dX.Label=di(dW,dV.Name,12,0,0,dP,"TextMuted",{Align=an.Center,Bold=true,Z=9})
dX.Label.Position=dX.Icon and c(0,dR-21)or d(0,0,.5,-9)end
dH[dU]=dX
dW.MouseButton1Down:Connect(function()
dG:SetPressed(true)end)
dW.MouseButton1Up:Connect(function()
dG:SetPressed(false)end)
dW.MouseLeave:Connect(function()
dG:SetPressed(false)end)
dW.MouseButton1Click:Connect(function()
if O==dU then
return end
ar"Tab"
W(dU)end)end
local function dU(dV,dW,dX,dY)
di(dk(dp,dV,aG+dW,6,dX,38,dY),dV,13,0,0,dX,"TextPrimary",{Bold=true,Align=an.Center,Height=38,Z=9})end
dU("Undo",0,62,function()
local dV=table.remove(L)
if dV then
cW(dV)end end)
dU("Surprise me",70,110,function()
cw()
local dV=b.Copy(b.Current)
dV.name,dV.mine=nil,true
local dW,dX=math.random(),(math.random()<.5 and-1 or 1)*(.06+math.random()*.14)
local dY=math.random()<.2
local dZ,d_=dY and.12+math.random()*.2 or.55+math.random()*.4,dY and.97 or.4+math.random()*.6
local d0=(dW+.42+math.random()*.2)%1
dV.paint={Window={angle=45*math.random(0,7),stops={{color=Color3.fromHSV(dW,dZ,d_),position=0},{color=Color3.fromHSV((dW+dX)%1,dZ,d_*.92),position=1}}},Accent={angle=0,stops={{color=Color3.fromHSV(d0,dY and.85 or.62,dY and.8 or 1),position=0},{color=Color3.fromHSV((d0+.07)%1,dY and.75 or.5,dY and.92 or 1),position=1}}}}
cW(dV)end)
local dV=ah(124,X.width-aG*2-188)
local dW=f(a("TextButton",{Name="Done",Text="Done",TextSize=14,BackgroundColor3=i,AnchorPoint=ab(1,0),Position=d(1,-aG,0,6),Size=c(dV,38),ZIndex=8},dp),{FontFace=function()
return ax.Bold end})
dW.Text=""
ao.Corner(dW,10,"ButtonCorner",9)
b.Hairline(dW)
f(a("UIGradient",{},dW),{Color=aZ})
di(dW,"Done",13,0,0,dV,aD,{Bold=true,Align=an.Center,Height=38,Z=9})
dW.MouseButton1Click:Connect(function()
ar"Close"
B.Customizing.Close()end)end
function V(dM)
local dN,dO=aT(),cH()
local dP,dQ=D.Size.X.Offset,D.Size.Y.Offset
local dR=ae(dQ,560,640)
local dS=ah(e.DPIScale,dN.X*.96/(dP+cu+ca),dN.Y*g.ViewportFill/ad(dQ,dR))
local dT=aH.TouchEnabled and not aH.KeyboardEnabled
local dU,dV,dW
if dS>=(dT and.78 or.6)then
local dX=(dN.X-(dP+cu+ca)*dS)/2
dU={kind="wide",width=ca,height=dR,header=60,tabs=50,scale=dS,at=ab(dX+(dP+cu+ca/2)*dS,dN.Y/2)}
dV,dW=ab(dX+dP*dS/2,dN.Y/2),dS elseif dN.X>dN.Y then
local dX,dY=ae(af(dN.X*.45),300,400),ah(dN.Y-24,560)
local dZ,d_=dN.X-dX-36,dN.Y-dO-12
dU={kind="side",width=dX,height=dY,header=0,tabs=46,scale=1,at=ab(dN.X-12-dX/2,dN.Y/2)}
dW=ah(dZ/dP,d_/dQ)
dV=ab(12+dZ/2,dO+d_/2)else
local dX,dY=ah(dN.X-16,460),ae(af(dN.Y*.56),380,520)
local dZ=dN.Y-dO-dY-24
dU={kind="tall",width=dX,height=dY,header=0,tabs=58,scale=1,at=ab(dN.X/2,dN.Y-8-dY/2)}
dW=ah((dN.X-20)/dP,dZ/dQ)
dV=ab(dN.X/2,dO+4+dZ/2)end
local dX=not X or X.kind~=dU.kind or X.width~=dU.width or X.height~=dU.height
X=dU
cX.Size=c(dU.width,dU.height)
local dY={Position=c(dV.X,dV.Y)}
if dM then
D.Position,E.Scale=dY.Position,dW
cX.Position,cY.Scale=c(dU.at.X,dU.at.Y),dU.scale else
ac(D,aa.Move,dY)
ac(E,aa.Move,{Scale=dW})
local dZ=dU.kind=="tall"and ab(0,60)or ab(60,0)
cX.Position,cY.Scale=c(dU.at.X+dZ.X,dU.at.Y+dZ.Y),dU.scale*.94
ac(cX,aa.Move,{Position=c(dU.at.X,dU.at.Y)})
ac(cY,aa.Move,{Scale=dU.scale})end
if dX then
dL()
W(O or G,nil,true)end end
B.Customizing={Place=function(dM)
V(dM)
if S then
task.defer(function()
if not T then
dx(S)end end)end end,Show=W,Refresh=function()
if N then
N(true)end end,Corner=function(dM)
de.Corner.CornerRadius,dg.CornerRadius=am(0,dM),am(0,dM)
de.Specular.Size=d(1,-dM*4,0,1)
de.Edge.SliceScale=ad(dM,1)/g.SliceBaseRadius end,Close=function(dM)
if T then
return end
T=true
B.Customizing,N=nil,nil
if P then
P:Disconnect()
P=nil
Y()end
if dI then
dI()end
for dN,dO in ipairs(U)do
dO:Disconnect()end
if Q then
Q=nil
b.Save()end
dq:Destroy()
dr:Destroy()
local dN=B:FitScale()
local dO=B.Phone and B.RestAt or B.KeepInReach(K,dN)
if dM then
B.CustomizeHome=nil
ac(D,aa.Now,{Position=dO})
ac(E,aa.Now,{Scale=dN})
D.Position,E.Scale=dO,dN
cX:Destroy()
return end
at(aa.Move.Time,function()
if not B.Customizing then
B.CustomizeHome=nil end end)
B.GoingHome=ac(D,aa.Move,{Position=dO})
ac(E,aa.Move,{Scale=dN})
ac(cY,aa.Exit,{Scale=cY.Scale*.9})
ac(cX,aa.Exit,{Position=cX.Position+(X.kind=="tall"and c(0,X.height+40)or c(X.width+60,0))})
at(aa.Exit.Time,function()
cX:Destroy()end)end}
O=y[I]and I or nil
if typeof(I)=="string"then
for dM,dN in ipairs(y)do
if dN.Name==I then
O=dM end end end
if J and b.PartNamed[J]then
H=J end
ar"Open"
V(false)
dr.Visible=false
at(aa.Move.Time,function()
if not T and O==1 then
dx(dy(H))end end)end end end
local function de(i,j)
local k=aB(i,"palette",nil,17,j)
if k then
k.Position,k.ScaleType=ag(.5,.5),Enum.ScaleType.Stretch
return f(k,{ImageColor3="TextPrimary"})end
for l=-1,1 do
al(f(a("Frame",{AnchorPoint=ab(.5,.5),Position=d(.5,l*6,.5,l==0 and-3 or 2),Size=c(5,5),ZIndex=j},i),{BackgroundColor3=l==0 and"TextPrimary"or"Accent"}),3)end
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
local m=a("Frame",{Name="Palette",BackgroundTransparency=1,Size=d(1,0,0,42),LayoutOrder=k,Visible=l.Visible})
f(ap(m,{Name="Label",Text=l.Text,FontFace=au,TextSize=13,Size=d(1,0,0,18)}),{TextColor3="TextSecondary"})
local n=a("TextButton",{Name="Ramp",AnchorPoint=ab(0,1),Position=d(0,0,1,0),Size=d(1,0,0,20),BackgroundColor3=aq(1,1,1),ZIndex=2},m)
ao.Bind(a("UICorner",{},n),b9)
f(a("UIGradient",{},n),{Color=aZ})
local o=f(ao.Border(n,.6),{Color="Rim"})
n.MouseEnter:Connect(function()
ac(o,aa.Hover,{Transparency=.25})
ar"Hover"end)
n.MouseLeave:Connect(function()
ac(o,aa.Leave,{Transparency=.6})end)
n.MouseButton1Click:Connect(function()
l:Open()end)
bU(n,function()
return l:_says()end,self.W)
m.Parent,l.Holder=self.Frame,m end,l)
function l:Open()
e:OpenCustomize("Paint","Accent")end
return l end
local cV,cW,cX,cw
local df={Title="",Footer="",Icon=nil,Position=c(6,6),Size=c(760,600),AutoShow=true,Center=true,AlwaysOnTop=false,CornerRadius=14,NotifySide="Right",ShowCustomCursor=true,ToggleKeybind=Enum.KeyCode.RightControl,Brand="Fishy Studios",Theme=nil,ThemeSelect=nil,Blur=false,Bubble=true,Satellites=false,BubbleText=nil}
local function cY(i,j)
db()
cq()
local k=b.Load()
b.Relist()
if j and rawget(aK,j)and not(k and k.mine)then
k={base=j,paint={},set={},name=j}
i.Theme=j end
if k then
b.Current=k
local l,m=b.Resolve(k)
b.Painted=m
for n,o in pairs(l)do
h[n]=o end end
b6()
bu()
if i.ActiveLoading then
bg()end end
local function cZ(i,j,k,l)
local m=a("ScreenGui",{Name="FishyUI",ResetOnSpawn=false,IgnoreGuiInset=true,ClipToDeviceSafeArea=false,ZIndexBehavior=Enum.ZIndexBehavior.Sibling,DisplayOrder=l and 1000 or 100})
local n=a("Frame",{Name=j,BackgroundTransparency=1,AnchorPoint=ab(.5,.5),Visible=false,ZIndex=1},m)
local o=a("UIScale",{Scale=1},n)
bv(n,22,"ShadowTransparency",0)
local p=a("Frame",{Name="Main",Size=ag(1,1),ClipsDescendants=true,ZIndex=1},n)
local q=ci(p,k,50,true)
local r=a("Frame",{Name="Sheen",Size=d(1,0,.55,0),BackgroundColor3=aq(1,1,1),ZIndex=2},p)
local s=al(r,k)
f(a("UIGradient",{Rotation=90},r),{Transparency=cz})
i.ScreenGui,i.Holder,i.Scale,i.Main=m,n,o,p
local t=a("Frame",{Name="Overlay",BackgroundTransparency=1,Size=ag(1,1),ZIndex=150},n)
local u=a("TextButton",{Name="Scrim",BackgroundTransparency=1,Position=c(-4000,-4000),Size=d(1,8000,1,8000),Visible=false,ZIndex=1},t)
i.Overlay=t
local v={}
function i:OpenPopup(w,x,y,z)
z=z or 1
i:ClosePopup(z)
w.ZIndex=9+z
i:HideTooltip()
w.Parent=t
if not w:FindFirstChild"PopupCatcher"then
a("TextButton",{Name="PopupCatcher",BackgroundTransparency=1,Size=ag(1,1),ZIndex=0},w)end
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
local A=z+aT()/o.Scale
if y then
return z.X,z.Y,A.X,A.Y end
return ad(0,z.X),ad(0,z.Y),ah(n.Size.X.Offset,A.X),ah(n.Size.Y.Offset,A.Y)end
function i:PlacePopup(y,z,A,B,C)
local D=i:ToLocal(z.AbsolutePosition)
local E=z.AbsoluteSize/o.Scale
local F=y.Size.X.Offset
local G,H,I,J=x()
if C and J-ad(H,g.PageHeaderHeight)>=B+16 then
H=ad(H,g.PageHeaderHeight)end
local K=F>=E.X-1 and D.X or(D.X+E.X-F)
local L=g.PagePadding
K=ah(ae(K,G+L,ad(G+L,I-F-L)),ad(I-F-L,L))
local M=D.Y+E.Y+A
if M+B>J-8 and D.Y-A-B>H+8 then
y.AnchorPoint=ab(0,1)
y.Position=c(K,ad(H+B+8,ah(D.Y-A,J-8)))else
y.AnchorPoint=ab(0,0)
y.Position=c(K,ah(ae(M,H+8,ad(H+8,J-B-8)),ad(J,B+16)-B-8))end
return J-8-M end
local y,z,A,B
local function C()
y=a("Frame",{Name="Tooltip",Size=c(0,0),AutomaticSize=Enum.AutomaticSize.XY,Visible=false,ZIndex=50},t)
local D=bk(y,8,20)
D.Edge.Position,D.Edge.Size=c(-9,-6),d(1,18,1,12)
D.Specular.Position=d(.5,0,0,-5)
a("UIPadding",{PaddingTop=am(0,6),PaddingBottom=am(0,6),PaddingLeft=am(0,9),PaddingRight=am(0,9)},y)
z=f(ap(y,{FontFace=au,TextSize=12,TextWrapped=true,TextTruncate=Enum.TextTruncate.None,AutomaticSize=Enum.AutomaticSize.Y,ZIndex=51}),{TextColor3="TextSecondary"})
A=a("UIScale",{Scale=1},y)
B=cC{{y,"BackgroundTransparency","PopupClear"},{D.Border,"Transparency","BorderTransparency"},{D.Specular,"BackgroundTransparency"},{D.Edge,"ImageTransparency","EdgeTransparency"},{z,"TextTransparency"}}end
local D,E,F=nil,0,0
function i:ShowTooltip(G,H)
D=G
E+=1
local I=E
at(os.clock()-F<.3 and.05 or.35,function()
if I~=E or D~=G or not G.Parent or next(b3)then
return end
if v[1]and not G:IsDescendantOf(v[#v].Frame)then
return end
if not y then
C()end
z.Text=H
local J=ah(240,az(H,12,Enum.Font.GothamMedium)*1.05+2)
z.Size=c(J,0)
local K=i:ToLocal(G.AbsolutePosition)
local L=G.AbsoluteSize/o.Scale
local M,N,O=x(not G:IsDescendantOf(n))
local P=K.Y+L.Y+6
local Q=P+12+cf(H,12,J)+8>i:ToLocal(m.AbsolutePosition+aT()).Y
y.AnchorPoint=ab(0,Q and 1 or 0)
y.Position=c(ae(K.X,M+8,ad(M+8,O-J-26)),Q and K.Y-6 or P)
if not y.Visible then
A.Scale=.92
B(0)end
y.Visible=true
B(1,aa.Hover)
ac(A,aa.Enter,{Scale=1})end)end
function i:HideTooltip(G)
if G and G~=D then
return end
D=nil
E+=1
if not y or not y.Visible then
return end
local H=E
F=os.clock()
B(0,aa.Exit)
ac(A,aa.Exit,{Scale=.95})
at(aa.Exit.Time,function()
if H==E then
y.Visible=false end end)end
return m,n,o,p,q,s end
function e:CreateWindow(i)
i=aP(df,i)
self.CornerRadius=i.CornerRadius
self.NotifySide=i.NotifySide
self.ShowCustomCursor=i.ShowCustomCursor
self.ToggleKeybind=i.ToggleKeybind
cY(self,i.Theme)
i.OwnCornerRadius=i.CornerRadius
i.CornerRadius=b.Current.set.WindowCorner or i.CornerRadius
self.CornerRadius=i.CornerRadius
local j={AlwaysOnTop=i.AlwaysOnTop,Tabs={},ActiveTab=nil,OnTabOrderChanged=nil,OnThemeChanged=nil}
local k={Info=i,Window=j,Found={}}
self.Window=j
local l=bh()
local m=e.IsMobile and ah(l.X,l.Y)<600
k.Phone,k.Flat=m,m
k.Shape=m and(l.X>l.Y and"side"or"up")or"desk"
if i.DisableSearch then
g.HeaderButtons-=1
g.HeaderReserve-=g.HeaderButton end
if m then
g.SidebarWidth,g.HeaderButton,g.PageHeaderHeight,g.FooterHeight,g.PagePadding=172,36,48,0,10
g.HeaderReserve=g.PagePadding+g.HeaderButtons*g.HeaderButton+8 end
local n=bh()
local o=ab(i.Size.X.Scale*n.X+i.Size.X.Offset,i.Size.Y.Scale*n.Y+i.Size.Y.Offset)
o=ab(ad(o.X,g.MinWindow.X),ad(o.Y,g.MinWindow.Y))
local p,q,r,s,t,u=cZ(k,"Window",i.CornerRadius,i.AlwaysOnTop)
self.ScreenGui=p
q.Position=i.Center and ag(.5,.5)or(i.Position+c(o.X/2,o.Y/2))
q.Size=c(o.X,o.Y)
local v=a("Frame",{Name="BrandHeader",BackgroundTransparency=1,Position=c(g.SidebarInset+6,10),Size=d(0,g.SidebarWidth-g.SidebarInset*2,0,g.BrandHeight-14),ZIndex=6},s)
local w,x=i.Brand~="",i.Title~=""and i.Title or"FishyUI"
local y=i.Icon and aB(v,i.Icon,nil,28,6)
local z=y and 37 or 0
if y then
y.Position=d(0,12,.5,0)
if y.ImageRectSize.X>0 then
f(y,{ImageColor3="Accent"})end end
local A=f(ap(v,{Name="Title",Text=x,TextSize=16,AnchorPoint=ab(0,.5),Position=d(0,z,.5,w and-9 or 0),Size=d(1,-z,0,20),ZIndex=6}),{TextColor3="TextPrimary"})
local B
if w then
B=f(ap(v,{Name="Brand",Text=i.Brand,FontFace=au,TextSize=11,AnchorPoint=ab(0,.5),Position=d(0,z,.5,10),Size=d(1,-z,0,14),ZIndex=6}),{TextColor3="TextMuted"})end
local C=g.PageHeaderHeight+2-g.SidebarPad
local D=a("ScrollingFrame",{Name="Sidebar",BackgroundTransparency=1,Position=c(g.SidebarInset-g.SidebarPad,C),CanvasSize=d(),ScrollBarThickness=0,ScrollingDirection=Enum.ScrollingDirection.Y,ZIndex=5},s)
local E=am(0,g.SidebarPad)
a("UIPadding",{PaddingTop=E,PaddingBottom=E,PaddingLeft=E,PaddingRight=E},D)
local F=f(a("Frame",{Name="SidePlate",Position=c(8,8),Size=d(0,g.SidebarWidth-8,1,-16),ZIndex=1},s),{BackgroundColor3=cJ"Sidebar",BackgroundTransparency=function()
return b.Painted.Sidebar and.2 or 1-h.CardFill*.84 end})
ao.Corner(F,10,"CardCorner",12)
f(a("UIGradient",{},F),aW("Sidebar",90))
local G=a("Frame",{Name="Content",BackgroundTransparency=1,Position=c(g.SidebarWidth,0),Size=d(1,-g.SidebarWidth,1,-g.FooterHeight),ClipsDescendants=true,ZIndex=5},s)
local H=a("Frame",{Name="DragLayer",BackgroundTransparency=1,Size=ag(1,1),ZIndex=100},q)
k.Sidebar,k.Content,k.DragLayer=D,G,H
local I=f(ap(s,{Name="Footer",Text=i.Footer,FontFace=au,TextSize=11,AnchorPoint=ab(0,1),Visible=not m,ZIndex=15}),{TextColor3="TextMuted"})
local function J()
if m then
return end
local K=g.SidebarWidth-g.SidebarInset*2-12
local L=az(I.Text,11,Enum.Font.GothamMedium)<=K
I.TextXAlignment=L and an.Left or an.Center
I.Position=L and d(0,g.SidebarInset+6,1,-14)or d(0,g.SidebarWidth,1,0)
I.Size=L and c(K,18)or d(1,-g.SidebarWidth-30,0,g.FooterHeight)
G.Size=d(1,-g.SidebarWidth,1,L and-15 or-g.FooterHeight)
D.Size=d(0,g.SidebarWidth-8,1,-C-(L and I.Text~=""and g.FooterHeight+6 or 8))end
J()
local K=a("TextButton",{Name="ResizeGrip",BackgroundTransparency=1,AnchorPoint=ab(1,1),Position=d(1,-2,1,-2),Size=c(g.ResizeGrip,g.ResizeGrip),Visible=not m and i.Resizable~=false,ZIndex=25},s)
local L={}
for M,N in ipairs{{center=ab(9.5,9.5),size=ab(9,1.5),rotation=45},{center=ab(10.75,13),size=ab(5,1.5),rotation=0},{center=ab(13,10.75),size=ab(1.5,5),rotation=0}}do
ai(L,f(a("Frame",{AnchorPoint=ab(.5,.5),Position=c(N.center.X,N.center.Y),Size=c(N.size.X,N.size.Y),Rotation=N.rotation,BackgroundTransparency=.35,ZIndex=26},K),{BackgroundColor3="Glyph"}))end
local M
local function N(O)
for P,Q in ipairs(L)do
ac(Q,aa.Hover,{BackgroundColor3=O and h.Accent or h.Glyph,BackgroundTransparency=O and 0 or.35})end end
K.MouseEnter:Connect(function()
N(true)end)
K.MouseLeave:Connect(function()
if not M then
N(false)end end)
K.InputBegan:Connect(function(O)
if not aI(O)or k.Customizing then
return end
M=true
N(true)
local P,Q,R,S=O.Position,q.Position,q.Size.X.Offset,q.Size.Y.Offset
aL(O,function(T)
local U=r.Scale
local V=aT()
local W=T-P
local X=ae(R+W.X/U,g.MinWindow.X,ad(g.MinWindow.X,V.X*g.ViewportFill/U))
local Y=ae(S+W.Y/U,g.MinWindow.Y,ad(g.MinWindow.Y,V.Y*g.ViewportFill/U))
q.Size=c(X,Y)
q.Position=k.KeepInReach(d(Q.X.Scale,Q.X.Offset+(X-R)*U/2,Q.Y.Scale,Q.Y.Offset+(Y-S)*U/2),U)end,function()
M=false
N(false)end)end)
local function O(P)
local Q,R=aT(),q.Size
return(g.HeaderReserve+g.Grip-R.X.Offset)*P,Q.X-(g.SidebarInset+8+g.Grip)*P,m and 6 or ae(Q.Y-R.Y.Offset*P,0,cH()),Q.Y-(v.Position.Y.Offset+30)*P end
local function P(Q,R)
local S=aT()
return Q.X.Scale*S.X+Q.X.Offset-q.Size.X.Offset*R/2,Q.Y.Scale*S.Y+Q.Y.Offset-q.Size.Y.Offset*R/2 end
function k.KeepInReach(Q,R)
local S,T=P(Q,R)
local U,V,W,X=O(R)
return Q+c(ad(U,ah(S,V))-S,ad(W,ah(T,X))-T)end
local Q={Whole=true,x=0,y=0,vx=0,vy=0}
local function R(S,T,U)
Q.x,Q.y,Q.vx,Q.vy=q.Position.X.Offset,q.Position.Y.Offset,T.X,T.Y
Q.to,Q.stiffness,Q.seen=S,U,q.Position
ak.Wake(Q)end
function Q:Step(S)
if q.Position~=self.seen then
return false end
local T=self.to
self.x,self.vx=ak.Solve(self.x,self.vx,T.X.Offset,self.stiffness,1,S)
self.y,self.vy=ak.Solve(self.y,self.vy,T.Y.Offset,self.stiffness,1,S)
local U=aj(self.x-T.X.Offset)+aj(self.y-T.Y.Offset)>.4 or aj(self.vx)+aj(self.vy)>6
self.seen=U and d(T.X.Scale,af(self.x+.5),T.Y.Scale,af(self.y+.5))or T
q.Position=self.seen
return U end
local function S(T,U)
return U*(1-math.exp(-T/(U*2.5)))end
local T
local function U(V,W)
local X=P(q.Position,r.Scale)
local Y,Z=O(r.Scale)
if X<Y-12 or X>Z+12 then
if j.ActiveTab then
return k.EnterPill(X<Y and"Left"or"Right",V)end end
W=ab(ae(W.X,-750,750),ae(W.Y,-750,750))
local _=k.KeepInReach(q.Position+c(W.X*.08,W.Y*.08),r.Scale)
_=d(_.X.Scale,af(_.X.Offset+.5),_.Y.Scale,af(_.Y.Offset+.5))
T,k.RestAt=_,_
R(_,W,as.Glide)end
function k:BindDrag(V)
V.InputBegan:Connect(function(W)
if not aI(W)or k.Customizing or e.CantDragForced then
return end
if k.Shape=="up"then
return k.PullSheet(W)end
if k.GoingHome then
k.GoingHome:Cancel()end
Q.seen=nil
local X,Y=W.Position,q.Position
local Z,_=P(Y,r.Scale)
local dg,dh,di,dj=O(r.Scale)
di,dj=ah(di,_)-_,ad(dj,_)-_
local dk=false
aL(W,function(dl)
local dm=dl-X
dk=dk or dm.Magnitude>2
local dn=ae(dm.Y,di,dj)
dn+=math.sign(dm.Y-dn)*S(aj(dm.Y-dn),24)
q.Position=Y+c(dm.X,dn)end,function(dl)
if dk then
U(Y,dl)end end)end)end
v.Active=true
k:BindDrag(v)
local V,W=1,nil
function k.PullSheet(X)
Q.seen=nil
local Y=k.RestAt or q.Position
local Z,_=X.Position.Y-q.Position.Y.Offset+Y.Y.Offset,0
aL(X,function(dg)
_=dg.Y-Z
q.Position=Y+c(0,_>0 and _ or-S(-_,10))end,function(dg)
if dg.Y>-200 and(_>90 or _>12 and dg.Y>700)then
k.AfterPour=function()
q.Position=Y end
e:Toggle(false)elseif _~=0 then
R(Y,dg,as.Move)end end)end
function k.Arrange()
if not m then
return end
local X=aT()
local Y=X.Y>X.X
local Z=Y and"up"or"side"
if Y then
V=ae((X.X-12)/322,1,1.25)
local _=ah(X.Y*.72,640)
q.Size=c(af((X.X-12)/V),af(_/V))
q.Position=d(.5,0,1,-af(_/2)-4)else
V=ae((X.X-16)/636,1,1.25)
local _,dg=ah(X.X-16,820),X.Y-12
q.Size=c(af(_/V),af(dg/V))
q.Position=T and k.KeepInReach(T,k:FitScale())or ag(.5,.5)end
k.RestAt=q.Position
r.Scale=k:FitScale()
k.Shape=Z
v.Visible=not Y
local _=0
if Y then
local dg=60
D.Position,D.Size=d(0,6,1,-dg-8),d(1,-12,0,dg+4)
D.ScrollingDirection=Enum.ScrollingDirection.X
F.Position,F.Size=d(0,6,1,-dg-6),d(1,-12,0,dg)
G.Position,G.Size=c(0,8),d(1,0,1,-dg-18)
if not W then
W=f(a("Frame",{Name="Grabber",AnchorPoint=ab(.5,0),Position=d(.5,0,0,6),Size=c(34,4),BackgroundTransparency=.5,ZIndex=22},s),{BackgroundColor3="Rim"})
al(W,2)end else
local dg=bq.TopbarInset
local dh,di=(X.X-q.Size.X.Offset*V)/2,6
local dj=if dg.Min.X>dh+20 then ad(0,(dg.Max.Y-di)/V-8)else 0
local dk=g.BrandHeight+2+dj
v.Position=c(g.SidebarInset+6,12+dj)
D.Position,D.Size=c(8,dk-g.SidebarPad),d(0,g.SidebarWidth-8,1,-dk-8+g.SidebarPad)
D.ScrollingDirection=Enum.ScrollingDirection.Y
F.Position,F.Size=c(8,8),d(0,g.SidebarWidth-8,1,-16)
G.Position,G.Size=c(g.SidebarWidth,0),d(1,-g.SidebarWidth,1,0)
_=ad(0,math.ceil((dg.Min.X-dh)/V)-g.SidebarWidth-g.PagePadding)end
k.TitleIndent=_
if W then
W.Visible=Y end
for dg,dh in ipairs{k.MinimizeButton,k.CustomizeButton,k.SearchButton or nil}do
dh.Position=d(1,dh.Position.X.Offset,0,Y and 14 or 6)end
k.HeaderKey.Position=d(1,-10,0,Y and 17 or 9)
if k.ArrangeTabs then
k.ArrangeTabs()end end
local X=f(a("Frame",{Name="HeaderKey",AnchorPoint=ab(1,0),Position=d(1,-g.PagePadding,0,15),Size=c(g.HeaderButtons*g.HeaderButton,30),BackgroundTransparency=.88,ZIndex=19},s),{BackgroundColor3="LensTint"})
al(X,10)
f(a("UIStroke",{Transparency=.7},X),{Color="Rim"})
for Y=1,g.HeaderButtons-1 do
f(a("Frame",{Name="Split",Position=d(Y/g.HeaderButtons,0,0,8),Size=d(0,1,1,-16),BackgroundTransparency=.8,ZIndex=20},X),{BackgroundColor3="Rim"})end
k.HeaderKey=X
local Y=cl(s,"Minimize",0)
local Z=f(a("Frame",{Name="Bar",AnchorPoint=ab(.5,.5),Position=ag(.5,.5),Size=c(11,2),ZIndex=21},Y),{BackgroundColor3="TextPrimary"})
al(Z,1)
Y.MouseEnter:Connect(function()
ac(Z,aa.Hover,{Size=c(13,2)})end)
Y.MouseLeave:Connect(function()
ac(Z,aa.Leave,{Size=c(11,2)})end)
Y.MouseButton1Click:Connect(function()
e:Toggle(false)end)
local _=cl(s,"Customize",1)
de(_,21)
_.MouseButton1Click:Connect(function()
e:OpenCustomize()end)
local dg=not i.DisableSearch and cl(s,"Search",2)
local dh=dg and aB(dg,"search",nil,15,21)
if dh then
dh.Position=ag(.5,.5)
f(dh,{ImageColor3="TextPrimary"})end
k.MinimizeButton,k.CustomizeButton,k.SearchButton=Y,_,dg
if i.UnlockMouseWhileOpen then
Y.Modal=true end
function k:OnThemeChanged()end
self.Tabs,self.Dialogues={},{}
local di=getmetatable(self).__index
setmetatable(self,{__index=function(dj,dk)
if dk~="KeybindFrame"and dk~="KeybindMenu"and dk~="KeybindContainer"or dj.Unloaded then
return di(dj,dk)end
cT(p)
return rawget(dj,dk)end})
function k:FitScale()
if m then
return V*ah(1,e.DPIScale)end
local dj=aT()
local dk=q.Size
local dl=ah(1,dj.X*g.ViewportFill/dk.X.Offset,dj.Y*g.ViewportFill/dk.Y.Offset)
return ad(.4,dl)*e.DPIScale end
function j:_rescale()
k.Arrange()
if k.Customizing then
return k.Customizing.Place(true)end
ac(r,aa.Now,{Scale=k:FitScale()})
r.Scale=k:FitScale()
if not m then
q.Position=k.KeepInReach(q.Position,r.Scale)end end
av.Start()
cV(k)
cW(k)
if dg then
cX(k,dg)end
cw(k)
k.Pods={}
k.OpenAttachments=function()end
k.PinControl=function()end
cU(k)
k.OpenCursors=function()end
bF,bG=nil,nil
bH(p)
k.Arrange()
local function dj()
bF,bG=nil,nil
j:_rescale()end
local dk=bC.CurrentCamera
if dk then
e:GiveSignal(dk:GetPropertyChangedSignal"ViewportSize":Connect(function()
dj()
k.OnViewportChanged()end))end
e:GiveSignal(p:GetPropertyChangedSignal"AbsoluteSize":Connect(dj))
if m then
e:GiveSignal(bq:GetPropertyChangedSignal"TopbarInset":Connect(dj))end
e:GiveSignal(aH.InputBegan:Connect(function(dl)
if not e.PlayerActed and q.Visible and aI(dl)then
local dm,dn,dp=dl.Position,q.AbsolutePosition,q.AbsoluteSize
e.PlayerActed=dm.X>=dn.X and dm.Y>=dn.Y and dm.X<=dn.X+dp.X and dm.Y<=dn.Y+dp.Y end
if aH:GetFocusedTextBox()then
return end
if dl.KeyCode==Enum.KeyCode.F and k.OpenSearch and aH:IsKeyDown(Enum.KeyCode.LeftControl)then
k:OpenSearch()end
local dm=c2(e.ToggleKeybind)
if dm and dl.KeyCode==dm and not k.Listening then
e:Toggle()end end))
local dl
function j:SetCornerRadius(dm)
e.CornerRadius=dm
t.Corner.CornerRadius=am(0,dm)
t.Specular.Size=d(1,-dm*4,0,1)
t.Edge.SliceScale=ad(dm,1)/g.SliceBaseRadius
u.CornerRadius=am(0,dm)
if dl then
dl.UICorner.CornerRadius=u.CornerRadius end
if k.Customizing then
k.Customizing.Corner(dm)end end
function j:SetFooter(dm)
I.Text=dm
J()end
function j:SetTitle(dm)
x=dm
if not k.Slim then
A.Text=dm end
k.RetitlePill(dm)end
j.ChangeTitle=j.SetTitle
function j:Toggle(dm)
e:Toggle(dm)end
local dm=g.SidebarWidth
function j:GetSidebarWidth()
return g.SidebarWidth end
function j:IsSidebarCompacted()
return k.Slim==true end
function j:SetCompact(dn)
j:SetSidebarWidth(dn and 0 or dm)end
function j:SetSidebarWidth(dn)
if m then
return end
local dp=dn<104
if dp then
dn=56 else
dn=af(ae(dn,148,ad(148,q.Size.X.Offset-392)))
dm=dn end
g.SidebarWidth=dn
v.Size=c(dn-g.SidebarInset*2,g.BrandHeight-14)
F.Size,G.Position=d(0,dn-8,1,-16),c(dn,0)
J()
k.Slim,k.Flat=dp,dp
A.Text=dp and(y and""or b.Initial(x))or x
A.Position=d(0,dp and 8 or z,.5,w and not dp and-9 or 0)
if y then
y.Position=d(0,dp and 14 or 12,.5,0)end
if B then
B.Visible=not dp end
k.SlimTabs()end
function j:SetBackgroundImage(dn)
if not dl then
dl=a("ImageLabel",{Name="Picture",BackgroundTransparency=1,Size=ag(1,1),ScaleType=Enum.ScaleType.Crop,ImageTransparency=.7,ZIndex=1},s)
al(dl,e.CornerRadius)end
dl.Image=b2(dn)or""end
if(i.BackgroundImage or"")~=""then
j:SetBackgroundImage(i.BackgroundImage)end
function j:SetAnimations()end
function j:SetSnapping()end
function j:SetAlwaysOnTop(dn)
j.AlwaysOnTop=dn
p.DisplayOrder=dn and 1000 or 100 end
j._W=k
j.Holder=q
j.Main,j.MainFrame=s,q
function j:ShowSetup(dn)
if dn then
dn()else
e:Toggle(true)end end
if i.Compact or i.SidebarCompacted then
j:SetCompact(true)end
if i.Font and e.SetFont then
e:SetFont(i.Font)end
if i.AutoShow then
e:Toggle(true)end
return j end
cV=function(i)
local j,k,l,m,n=i.Window,i.Sidebar,i.Content,i.DragLayer,i.Scale
local o=g.SidebarPad
local p
local q={}
local function r()
local s={}
for t,u in ipairs(q)do
if u.Visible then
ai(s,u)end end
return s end
local function s(t,u,v)
aC(t,u)
u.Rank=v
local w=#t+1
for x=#t,1,-1 do
if t[x].Rank>v then
w=x end end
ai(t,w,u)end
local function t()
return 1-(1-ck())*.6 end
local u=a("Frame",{Name="Indicator",BackgroundTransparency=1,Size=d(1,0,0,g.TabHeight),Visible=false,ZIndex=6},k)
local v=a2(u,g.TabRadius,6,true)
by(v,7,28,28).Position=d(0,g.RailX,.5,0)
local w=b.Grain(v,7,78,30,424,aO(0,1,.3,.9,1,.3),{ImageColor3="Accent",ImageTransparency=function()
return b.Faint(.25)end})
if w then
w.AnchorPoint=ab(1,.5)
w.Position=d(1,i.Phone and-6 or-30,.5,0)end
local x=bz(u,v,b0.TabLens)
x:SetTarget(function()
local y=j.ActiveTab
if not y then
return 0 end
return if p and p.tab==y then y.SlotY else y.Entry.Position.Y.Offset end)
local y,z,A
local function B()
if A then
return end
local C=a("Frame",{Name="DropSlot",BackgroundTransparency=1,Size=d(1,0,0,g.TabHeight),ZIndex=5},k)
y=f(a("Frame",{AnchorPoint=ab(.5,.5),Position=ag(.5,.5),Size=ag(1,1),BackgroundTransparency=1,ZIndex=5},C),{BackgroundColor3="LensTint"})
al(y,g.TabRadius)
z=f(a("UIStroke",{Transparency=1},y),{Color="Rim"})
A=bz(C,y,b0.Slot)
A:SetTarget(function()
return p and p.tab.SlotY or 0 end)end
local function C(D)
if not D.Open or#D.Sections==0 then
return 0 end
return g.DrawerPadTop+#D.Sections*g.SubHeight+g.DrawerPadBottom end
local function D(E)
return g.DrawerPadTop+(E-1)*g.SubHeight+(g.SubHeight-g.BeadHeight)/2 end
local function E(F)
local G={Whole=true,at=0,speed=0,to=0,drawer=0,pace=0,drawerTo=0}
function G:Step(H)
if p and p.tab==F then
return false end
self.at,self.speed=ak.Solve(self.at,self.speed,self.to,as.Move,1,H)
self.drawer,self.pace=ak.Solve(self.drawer,self.pace,self.drawerTo,as.Move,1,H)
if aj(self.at-self.to)+aj(self.drawer-self.drawerTo)>.3 or aj(self.speed)+aj(self.pace)>6 then
return true end
self.at,self.speed,self.drawer,self.pace=self.to,0,self.drawerTo,0
return false end
local H=aE()
function G:Render()
if p and p.tab==F then
return end
local I=af(self.at+.5)
if i.Shape=="up"then
return H(F.Entry,"Position",c(I,0))end
H(F.Entry,"Position",d(.5,0,0,I))
local J=af(self.drawer+.5)
H(F.Drawer,"Size",d(1,0,0,J))
H(F.Entry,"Size",d(1,0,0,g.TabHeight+J))end
function G:Go(I,J,K)
self.to,self.drawerTo=I,J
if K and(self.at~=I or self.drawer~=J)then
return ak.Wake(self)end
self.at,self.speed,self.drawer,self.pace=I,0,J,0 end
function G:Fresh()
H=aE()end
return G end
local F=nil
local G
local H=0
local function I(J,K)
local L=i.Holder.Size.X.Offset+k.Size.X.Offset-o*2
local M=#j.Tabs
H=af(M<=5 and L/ad(1,M)or ad(56,L/5.5))
for N,O in ipairs(K or j.Tabs)do
O.SlotY=(N-1)*H
O.Entry.AnchorPoint,O.Entry.Size=Vector2.zero,d(0,H,1,0)
O.Mover:Go(O.SlotY,0,J)
if not J then
O.Mover:Render()end end
k.CanvasSize=c(M*H+o*2,0)
F=M*H
local N=table.find(K or j.Tabs,j.ActiveTab)
if not N then
if G then
G.Visible=false end
return end
if not G then
G=by(k,5,44,27)end
G.Visible=true
local O={Position=c(af((N-.5)*H),19)}
if J then
ac(G,aa.Move,O)else
G.Position=O.Position end
if p then
return end
local P={CanvasPosition=ab(ae((N-.5)*H-L/2,0,ad(0,M*H-L))*n.Scale,0)}
if J then
ac(k,aa.Move,P)else
k.CanvasPosition=P.CanvasPosition end end
local function J(K,L)
if i.Shape=="up"then
return I(K,L)end
local M=0
for N,O in ipairs(L or j.Tabs)do
local P,Q=O.Mover,C(O)
O.SlotY=M
if P.to~=M or P.drawerTo~=Q or not K then
P:Go(M,Q,K)
if not K then
P:Render()end end
M+=g.TabHeight+Q+g.TabGap end
local N=ad(0,M-g.TabGap)
if N~=F then
F=N
k.CanvasSize=c(0,N+o*2)end
if K then
x:Wake(.7)else
x:Snap()end end
local function K(L,M)
local N=L==j.ActiveTab
local function O(P,Q,R)
if not M or P[Q]~=R then
ac(P,aa.Hover,{[Q]=R})end end
O(L.Label,"TextColor3",N and h.TextPrimary or h.TextSecondary)
L.Label.FontFace=N and ax.Bold or ax.Medium
O(L.Mark,L.MarkColor,N and aD()or h.Glyph)
if L.MarkTile then
O(L.MarkTile,"BackgroundTransparency",N and 1 or.9)end
for P,Q in ipairs(L.ChevronParts)do
O(Q,L.ChevronColor,N and h.TextSecondary or h.TextMuted)end
O(L.Button,"BackgroundTransparency",1)end
local function L(M)
M.Open=true
M.EffectToken+=1
local N=M.EffectToken
M.Fold(true)
M.BuildDrawer()
for O,P in ipairs(M.Sections)do
local Q=P.Label
Q.TextTransparency=1
Q.Position=c(g.LabelX+8,0)
at(.06+O*.035,function()
if M.EffectToken~=N then
return end
ac(Q,aa.Enter,{TextTransparency=0,Position=c(g.LabelX,0)})end)end
M.BeadBody.BackgroundTransparency=1
at(.14,function()
if M.EffectToken~=N then
return end
ac(M.BeadBody,aa.Enter,{BackgroundTransparency=t()})end)end
local function M(N)
N.Open=false
N.EffectToken+=1
N.Fold(false)
if not N.Bead then
return end
ac(N.BeadBody,aa.Exit,{BackgroundTransparency=1})
for O,P in ipairs(N.Sections)do
ac(P.Label,aa.Exit,{TextTransparency=1,Position=c(g.LabelX,0)})end end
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
V=R*(S and N.full or ah(T,X and X.Tall or T))end
for X,Y in ipairs(U)do
Y.At-=V end
if P then
ai(U,{Tab=P,At=-V})end
N.new,N.way,N.at=Q,R,N.at+V
N.lag,N.lagSpeed=W and 0 or 1,0
N:Render()
ak.Wake(N)end
function N:Step(P)
self.at,self.speed=ak.Solve(self.at,self.speed,0,as.Move,1,P)
self.lag,self.lagSpeed=ak.Solve(self.lag,self.lagSpeed,0,as.Glide,1,P)
if aj(self.at)>.4 or self.lag>.01 or aj(self.speed)>8 then
return true end
self.at,self.speed,self.lag,self.lagSpeed=0,0,0,0
return false end
function N:Place(P,Q,R,S)
P.Page.Position=self.flat and c(Q,0)or c(0,Q)
if self.flat or i.Phone or not P.Left or not R then
return end
P.Left.Position,P.Right.Position=c(0,R),d(.5,g.ColumnGap/2,0,S)end
function N:Render()
if not self.new then
return end
local P,Q=af(self.at+.5),self.way*self.lag
self:Place(self.new,P,af(Q*14+.5),af(Q*40+.5))
for R=#self.strip,1,-1 do
local S=self.strip[R]
if aj(P+S.At)>=self.full-1 or self.at==0 then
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
ac(T.Label,aa.Hover,{TextColor3=h.TextMuted})end
Q.Bead:SetTarget(D(R.Index))
if S then
R.Label.TextColor3=h.TextPrimary
Q.Bead:Snap()else
ac(R.Label,aa.Hover,{TextColor3=h.TextPrimary})end end
local function Q()
local R=k.CanvasPosition
return(i.Shape=="up"and R.X or R.Y)/n.Scale end
local function R(S)
local T=k.Position
if i.Shape=="up"then
return ab(T.X.Offset+o+S-Q(),i.Holder.Size.Y.Offset+T.Y.Offset+o)end
return ab(T.X.Offset+o,T.Y.Offset+o+S-Q())end
local function S(T)
if not A then
return end
if T then
A:Snap()end
ac(y,T and aa.Enter or aa.Exit,{BackgroundTransparency=T and.94 or 1})
ac(z,T and aa.Enter or aa.Exit,{Transparency=T and.55 or 1})end
local function T(U,V)
local W=0
for X,Y in ipairs(V)do
local Z=if i.Shape=="up"then H else g.TabHeight+g.TabGap+C(Y)
if U<W+Z/2 then
return X end
W+=Z end
return#V+1 end
local U={Whole=true,x=0,y=0,vx=0,vy=0}
function U:Step(V)
local W=p
if not W then
return false end
local X,Y=W.tab,i.Shape=="up"
if W.releasing then
local Z=R(X.SlotY)
self.x,self.vx=ak.Solve(self.x,self.vx,Z.X,as.Move,1,V)
self.y,self.vy=ak.Solve(self.y,self.vy,Z.Y,as.Move,1,V)
if aj(Z.X-self.x)+aj(Z.Y-self.y)>.4 or aj(self.vx)+aj(self.vy)>8 then
return true end
W.releasing()
return false end
self.x,self.y=W.start.X+W.dx,W.start.Y+W.dy
local Z=k.Position
local _=Y and i.Holder.Size.X.Offset+k.Size.X.Offset or i.Holder.Size.Y.Offset+k.Size.Y.Offset
_-=o*2
local dg=(Y and self.x-Z.X.Offset or self.y-Z.Y.Offset)-o
local dh,di=Y and H or g.TabHeight,ad(0,(F or 0)-_)
local dj=if dg<16 then dg-16 elseif dg+dh>_-16 then dg+dh-_+16 else 0
local dk=Q()
local dl=ae(dk+ae(dj*12,-520,520)*V,0,di)
local dm=dj~=0 and aj(dl-dk)>.01
if dm then
k.CanvasPosition=(Y and ab(dl,0)or ab(0,dl))*n.Scale end
local dn=Y and aj(W.dy)>90 or not Y and self.x-Z.X.Offset>144
local dp=table.clone(W.first)
aC(dp,X)
local dq=dn and W.slot0 or T(dg+dl,dp)
if dq~=W.slot then
W.slot=dq
ai(dp,dq,X)
W.order=dp
J(true,dp)
ar"Tick"end
return dm end
function U:Render()
if not p then
return end
p.tab.Entry.Position=c(af(self.x+p.width/2+.5),af(self.y+.5))
x:Wake(.1)
if A then
A:Wake(.1)end end
local function V(W)
if p then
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
local _=X and H or k.Size.X.Offset-o*2
p={tab=W,width=_,wasOpen=Y,start=Z,dx=0,dy=0,first=table.clone(j.Tabs),order=j.Tabs,began=os.clock()}
p.slot0=table.find(j.Tabs,W)
p.slot=p.slot0
U.x,U.y,U.vx,U.vy=Z.X,Z.Y,0,0
W.Entry.Parent,W.Entry.AnchorPoint=m,ab(.5,0)
W.Entry.Size=c(_,X and k.Size.Y.Offset-o*2 or g.TabHeight)
W.Drawer.Size=d(1,0,0,0)
W.Entry.Position=c(Z.X+_/2,Z.Y)
W.EntryScale=W.EntryScale or a("UIScale",{Scale=1},W.Entry)
W.LiftShadow=W.LiftShadow or bv(W.Entry,14,1,8)
ac(W.EntryScale,aa.Enter,{Scale=g.LiftScale})
ac(W.LiftShadow,aa.Enter,{ImageTransparency=.35})
W.LiftRim=W.LiftRim or f(a("UIStroke",{ApplyStrokeMode=Enum.ApplyStrokeMode.Border,Transparency=1},W.Button),{Color="Rim"})
ac(W.LiftRim,aa.Enter,{Transparency=.35})
ac(W.Label,aa.Hover,{TextColor3=h.TextPrimary})
ac(W.Mark,aa.Hover,{[W.MarkColor]=h.Accent})
W.Button.BackgroundColor3=a6(.3)
ac(W.Button,aa.Press,{BackgroundTransparency=.04})
x:SetPressed(false)
k.ScrollingEnabled=false
if not X then
B()
if j.ActiveTab~=W then
S(true)end end
ar"Lift"
J(true)
ak.Wake(U)end
local function W(X,Y,Z)
local _=p
if not _ then
return end
local dg=_.tab
if Z then
_.order=_.first
J(true,_.order)end
local function dh()
if p~=_ then
return end
p=nil
local di=false
for dj,dk in ipairs(_.order)do
di=di or j.Tabs[dj]~=dk end
j.Tabs=_.order
local dj=0
for dk,dl in ipairs(q)do
if dl.Visible then
dj+=1
q[dk]=_.order[dj]end end
dg.Entry.Parent,dg.Entry.AnchorPoint=k,i.Shape=="up"and Vector2.zero or ab(.5,0)
dg.Mover:Fresh()
dg.Mover:Go(dg.SlotY,0)
dg.Mover:Render()
ac(dg.EntryScale,aa.Move,{Scale=1})
ac(dg.LiftShadow,aa.Move,{ImageTransparency=1})
ac(dg.Button,aa.Move,{BackgroundTransparency=1}).Completed:Connect(function()
if not(p and p.tab==dg)then
dg.Button.BackgroundColor3=h.LensTint end end)
ac(dg.LiftRim,aa.Move,{Transparency=1})
S(false)
k.ScrollingEnabled=true
if _.wasOpen and j.ActiveTab==dg and#dg.Sections>0 then
L(dg)end
J(not X)
for dk,dl in ipairs(j.Tabs)do
K(dl)end
if not di then
return end
local dk=j:GetTabOrder()
if j.OnTabOrderChanged then
return task.spawn(j.OnTabOrderChanged,dk)end
aA.TabOrder[i.Info.Title]=dk
bl()end
if X then
return dh()end
if _.releasing then
return end
_.releasing=dh
Y=Y/n.Scale
U.vx,U.vy=ae(Y.X,-900,900),ae(Y.Y,-900,900)
ar"Drop"
ak.Wake(U)end
i.EndTabDrag=function()
W(true)end
local X=false
local function Y()
local Z=aA.TabOrder[i.Info.Title]
if X or typeof(Z)~="table"then
return end
X=true
task.defer(function()
X=false
if not e.Unloaded and not j.OnTabOrderChanged and not j.Ordered then
j:_order(Z)end end)end
local function Z(_,dg,dh,di)
if typeof(_)=="table"then
return _ end
return{Name=_,Icon=dg,Description=dh,Order=di}end
local function _(dg)
dg.Own.Scope.hidden=true
if dg.ActiveSubTab then
dg.ActiveSubTab.Own.Scope.hidden=true end end
local function dg()
task.defer(function()
local dh=j.Tabs[1]
if dh and not j.ActiveTab and not e.Unloaded then
dh:Show()end end)end
local function dh()
j.Tabs=r()
J(true)end
local function di(dj,dk)
local dl,dm,dn=dj.Own,nil,nil
dl:Mount(function()
local dp=a("Frame",{Name="Columns",BackgroundTransparency=1,Size=d(1,0,0,0),AutomaticSize=Enum.AutomaticSize.Y,LayoutOrder=2},not dj.ParentTab and dj.Frame or nil)
local function dq(dr)
local ds=a("Frame",{Name=dr,BackgroundTransparency=1,AutomaticSize=Enum.AutomaticSize.Y},dp)
a("UIListLayout",{Padding=am(0,g.ColumnGap),SortOrder=Enum.SortOrder.LayoutOrder},ds)
return ds end
dm,dn=dq"Left",dq"Right"
dj.Columns,dj.Left,dj.Right,dj.Sides=dp,dm,dn,{dm,dn}
i.ArrangeColumns(dj)end)
dj.Groupboxes={}
local function dp(dq)
local dr=dq==2 or typeof(dq)=="string"and dq:lower()=="right"
return function()
return dr and dn or dm end end
local function dq(dr,ds,dt,du,dv,dw)
return{Side=dr,Name=ds,IconName=dt,Visible=du,Collapsed=dv,DisableCollapsing=dw}end
function dj:AddGroupbox(dr)
local ds=cS(i,dl,dp(dr.Side),dj:NextOrder(),dr)
dj.Groupboxes[ds.Name]=ds
dk(ds.Name,ds)
return ds end
function dj:AddLeftGroupbox(...)
return dj:AddGroupbox(dq(1,...))end
function dj:AddRightGroupbox(...)
return dj:AddGroupbox(dq(2,...))end
function dj:AddTabbox(dr)
dr=dr or{}
local ds=b8(i,dl,dp(dr.Side),dj:NextOrder(),dr)
local dt=dk(dr.Name or"Tabbox",ds)
if dr.Name then
return ds end
local du,dv=ds.AddTab,ds.Relist
local function dw()
local dx={}
for dy,dz in ipairs(ds.Tabs)do
if dz.Visible then
ai(dx,dz.Name)end end
dt.Title=table.concat(dx," / ")
if dt.Label then
dt.Label.Text=dt.Title end end
function ds.Relist()
dw()
dv()end
function ds:AddTab(...)
local dx,dy=du(ds,...)
dw()
return dx,dy end
return ds end
function dj:AddLeftTabbox(dr)
return dj:AddTabbox{Side=1,Name=dr}end
function dj:AddRightTabbox(dr)
return dj:AddTabbox{Side=2,Name=dr}end
local dr,ds
local function dt(du)
local function dv()
return if dr.IsNormal then bi()else h.Warning end
if not ds then
if du.Visible==false then
return end
local dw=a("Frame",{Name="WarningBox",Size=d(1,0,0,0),AutomaticSize=Enum.AutomaticSize.Y,LayoutOrder=1,Visible=false},dj.Frame)
f(bM(dw,g.CardRadius),{Color=dv,Transparency=function()
return.6 end})
local dx=a("Frame",{BackgroundTransparency=1,Size=d(1,0,0,0),AutomaticSize=Enum.AutomaticSize.Y},dw)
a("UIPadding",{PaddingTop=am(0,11),PaddingBottom=am(0,12),PaddingLeft=am(0,52),PaddingRight=am(0,14)},dx)
aV(dx,2)
local dy=f(a("Frame",{Name="Tile",BackgroundTransparency=.8,Position=c(12,12),Size=c(28,28),ZIndex=3},dw),{BackgroundColor3=dv})
al(dy,8)
ds={Box=dw,Tile=dy}
ds.Title=f(ap(dx,{TextSize=14,Size=d(1,0,0,18),LayoutOrder=1}),{TextColor3="TextPrimary"})
ds.Text=f(ap(dx,{FontFace=au,TextSize=13,RichText=true,TextWrapped=true,TextTruncate=Enum.TextTruncate.None,TextYAlignment=Enum.TextYAlignment.Top,Size=d(1,0,0,0),AutomaticSize=Enum.AutomaticSize.Y,LayoutOrder=2}),{TextColor3="TextSecondary"})end
local dw=if du.IsNormal then"info"else"triangle-alert"
if ds.Name~=dw then
ds.Name=dw
if ds.Sign then
ds.Sign:Destroy()end
ds.Sign=aB(ds.Tile,dw,nil,17,4)
if ds.Sign then
ds.Sign.Position=ag(.5,.5)
f(ds.Sign,{ImageColor3=dv})else
ds.Sign=f(ap(ds.Tile,{Text=du.IsNormal and"i"or"!",TextSize=15,TextXAlignment=an.Center,Size=ag(1,1),ZIndex=4}),{TextColor3=dv})end
ds.Tile.BackgroundColor3=dv()
ds.Box:FindFirstChildOfClass"UIStroke".Color=dv()end
ds.Box.Visible=du.Visible~=false
ds.Title.Text=du.Title or"Notice"
ds.Text.Text=du.Text or""end
function dj:UpdateWarningBox(du)
local dv=dr~=nil
dr=aP(dr or{},du)
dr.Visible=(du or{}).Visible
if dl.Built then
dt(dr)elseif not dv then
dl:Mount(function()
dt(dr)end)end end
function dj:SelectSection(du)
for dv,dw in ipairs(dj.Sections)do
if dw.Name==du then
dl:Build()
return dj:_select(dw)end end end end
local function dj(dk,...)
local dl=Z(...)
local dm,dn,dp=tostring(dl.Name or"Tab"),dl.Icon,dl.Description
i.EndTabDrag()
local dq=bA(i)
dq.Name=dm
local dr=a4(i,dq)
dq.Owner,dr.Own=dr,dq
dr.Name,dr.Description=dm,dp
dr.Sections,dr.Open,dr.EffectToken,dr.SlotY={},false,0,0
local ds=not dk and dl.SubTabs==true
local function dt()
return j.ActiveTab==dr end
local du=a("Frame",{Name="Tab_"..dm,AnchorPoint=ab(.5,0),BackgroundTransparency=1,Size=d(1,0,0,g.TabHeight),ZIndex=10},k)
local dv=f(a("TextButton",{Name="Button",BackgroundTransparency=1,Size=d(1,0,0,g.TabHeight),ZIndex=10},du),{BackgroundColor3="LensTint"})
al(dv,g.TabRadius)
local function dw()
return dt()and aD()or h.Glyph end
dr.IconImage=aB(dv,dn,dm,g.IconSize+2,11)
if dr.IconImage then
dr.IconImage.Position=d(0,g.RailX,.5,0)
f(dr.IconImage,{ImageColor3=dw})
dr.Mark,dr.MarkColor=dr.IconImage,"ImageColor3"else
dr.MarkTile=f(a("Frame",{Name="Icon",AnchorPoint=ab(.5,.5),Position=d(0,g.RailX,.5,0),Size=c(22,22),ZIndex=11},dv),{BackgroundColor3="LensTint",BackgroundTransparency=function()
return dt()and 1 or.9 end})
al(dr.MarkTile,7)
dr.Mark,dr.MarkColor=f(ap(dr.MarkTile,{Text=b.Initial(dm),TextSize=12,TextXAlignment=an.Center,TextTruncate=Enum.TextTruncate.None,Size=ag(1,1),ZIndex=12},true),{TextColor3=dw}),"TextColor3"end
dr.Label=f(ap(dv,{Name="Label",Text=dm,TextSize=14,Position=c(g.LabelX,0),Size=d(1,-(g.LabelX+28),1,0),ZIndex=11}),{TextColor3=function()
return dt()and h.TextPrimary or h.TextSecondary end,FontFace=function()
return dt()and ax.Bold or ax.Medium end})
dr.Fold,dr.Chevron,dr.ChevronParts,dr.ChevronColor=b7(dv,11,function()
return dt()and h.TextSecondary or h.TextMuted end)
dr.Chevron.Visible=false
local dx=a("Frame",{Name="Drawer",BackgroundTransparency=1,ClipsDescendants=true,Position=c(0,g.TabHeight),Size=d(1,0,0,0),ZIndex=10},du)
dr.Entry,dr.Button,dr.Drawer=du,dv,dx
local dy,dz
local dA,dB=0,nil
function dr:_info(dC,dD)
dq:Build()
local dE=dr.PageTitle
local dF=dD and dD~=""
dE.Text=dC
if i.Phone then
return i.PlaceTitle(dr)end
dE.Position=c(g.PagePadding+4,dF and 9 or 0)
dE.Size=d(1,-(g.PagePadding+g.HeaderReserve),0,dF and 24 or g.PageHeaderHeight)
if dF and not dB then
dB=f(ap(dE.Parent,{FontFace=au,TextSize=12,Position=c(g.PagePadding+4,33),Size=d(1,-(g.PagePadding+g.HeaderReserve),0,16),ZIndex=6}),{TextColor3="TextMuted"})end
if dB then
dB.Text=dF and dD or""end end
dq:Mount(function()
dy=a("Frame",{Name="Page_"..dm,BackgroundTransparency=1,Size=ag(1,1),Visible=j.ActiveTab==dr,ZIndex=5})
local dC=a("Frame",{Name="Header",BackgroundTransparency=1,Active=true,Size=d(1,0,0,g.PageHeaderHeight),ZIndex=5},dy)
i:BindDrag(dC)
dr.PageTitle=f(ap(dC,{Name="Title",TextSize=20,ZIndex=6}),{TextColor3="TextPrimary"})
dr:_info(dm,dp)
dr.Page=dy
if dk=="Custom"then
dr.Container=a("Frame",{BackgroundTransparency=1,Position=c(0,g.PageHeaderHeight),Size=d(1,0,1,-g.PageHeaderHeight),ZIndex=5},dy)
return end
dz=a("ScrollingFrame",{Name="Scroller",BackgroundTransparency=1,Position=c(0,g.PageHeaderHeight),Size=d(1,-4,1,-g.PageHeaderHeight),CanvasSize=d(),AutomaticCanvasSize=Enum.AutomaticSize.Y,ScrollBarThickness=3,ScrollBarImageTransparency=.6,ScrollingDirection=Enum.ScrollingDirection.Y,ZIndex=5},dy)
f(dz,{ScrollBarImageColor3="Glyph"})
a("UIPadding",{PaddingTop=am(0,2),PaddingBottom=am(0,i.Phone and g.PagePadding or 2),PaddingLeft=am(0,g.PagePadding),PaddingRight=am(0,g.PagePadding-4)},dz)
a("UIListLayout",{Padding=am(0,g.ColumnGap),SortOrder=Enum.SortOrder.LayoutOrder},dz)
dr.Scroller,dr.Frame,dr.Container=dz,dz,dy
if dk then
local dD=aw.NewCard(dz,"KeyCard",2)
dr.Frame,dr.Container=dD,dD end
if dk or ds then
return end
dz:GetPropertyChangedSignal"CanvasPosition":Connect(function()
if os.clock()<dA or#dr.Sections==0 then
return end
local dD,dE=dz.AbsolutePosition.Y,n.Scale
local dF=dr.Sections[1]
local dG=dF.Box.Card.AbsolutePosition.Y
for dH,dI in ipairs(dr.Sections)do
local dJ=if dI==dr.Sections[1]then dG else dI.Box.Card.AbsolutePosition.Y
if(dJ-dD)/dE<=48 and dJ>=dG then
dF,dG=dI,dJ end end
P(dr,dF,false)end)end)
dq.Attach=function()
dy.Parent=l end
local function dC(dD)
ac(dz,aa.Move,{CanvasPosition=ab(0,ae(dz.CanvasPosition.Y+dD,0,ad(0,dz.AbsoluteCanvasSize.Y-dz.AbsoluteSize.Y)))})end
local function dD(dE)
dA=os.clock()+aa.Move.Time+.05
dC(dE.Box.Card.AbsolutePosition.Y-dz.AbsolutePosition.Y-2*n.Scale)end
function dr:_reveal(dE,dF)
if not dE or not dz then
return end
local dG,dH=dE.AbsolutePosition.Y-dz.AbsolutePosition.Y,dz.AbsoluteSize.Y
if dG<0 or dG+dE.AbsoluteSize.Y>dH then
dC(dG-dH*.3)end
if not dF then
return end
local dI=a("Frame",{Name="Mark",BackgroundTransparency=1,Position=c(-6,-3),Size=d(1,12,1,6),ZIndex=9},dE)
al(dI,8)
local dJ=f(a("UIStroke",{Thickness=1.5,Transparency=1},dI),{Color="Accent"})
ac(dJ,aa.Enter,{Transparency=.1})
at(1.2,function()
ac(dJ,aa.Move,{Transparency=1})end)
at(1.2+aa.Move.Time,function()
dI:Destroy()end)end
function dr:Show()
if p then
return end
i:ClosePopup()
i:HideTooltip()
if j.ActiveTab==dr then
if#dr.Sections>0 and not i.Flat then
if dr.Open then
M(dr)else
L(dr)end
J(true)end
return end
local dE=j.ActiveTab
aF.Release()
if dE and rawget(dE,"Scroller")then
dE.Tall=g.PageHeaderHeight+dE.Scroller.AbsoluteCanvasSize.Y/n.Scale+10 end
dq:Open()
if dr.ActiveSubTab then
dr.ActiveSubTab.Own:Open()end
j.ActiveTab=dr
ar"Tab"
for dF,dG in ipairs(j.Tabs)do
if dG~=dr and dG.Open then
M(dG)end end
if dE then
_(dE)end
local dF=dr.Visible and i.Shape~="up"
if u.Visible~=dF then
u.Visible=dF end
dy.Visible=true
O(dE and dE.Host.Built and dE or nil,dr,dE and table.find(q,dr)<table.find(q,dE)and-1 or 1)
if#dr.Sections>0 and not i.Flat then
L(dr)end
J(true)
if dE then
K(dE)end
K(dr)end
function dr:Hide()
if not dt()then
return end
i:ClosePopup()
_(dr)
j.ActiveTab=nil
u.Visible=false
if dy then
dy.Visible=false end
if dr.Open then
M(dr)end
dh()
K(dr)
dg()end
function dr:Update()
local dE=not dr.Off
if dE==dr.Visible and dE then
return end
i.EndTabDrag()
dr.Visible,du.Visible=dE,dE
if not dE then
dr:Hide()
N:Finish()end
if dr.Destroyed then
aC(q,dr)
e.Tabs[dm]=nil end
dh()
dg()end
function dr:SetOrder(dE)
i.EndTabDrag()
s(q,dr,dE)
dh()end
dr:SetTooltip(dl.Tooltip)
dv.MouseEnter:Connect(function()
if j.ActiveTab~=dr and not p then
ac(dv,aa.Hover,{BackgroundTransparency=.94})
ac(dr.Label,aa.Hover,{TextColor3=h.TextPrimary})end end)
dv.MouseLeave:Connect(function()
if p and p.tab==dr then
return end
ac(dv,aa.Leave,{BackgroundTransparency=1})
if j.ActiveTab~=dr then
ac(dr.Label,aa.Leave,{TextColor3=h.TextSecondary})end
x:SetPressed(false)end)
dv.MouseButton1Down:Connect(function()
if j.ActiveTab==dr and not p then
x:SetPressed(true)end
dq:Build()end)
dv.MouseButton1Up:Connect(function()
x:SetPressed(false)end)
dv.MouseButton1Click:Connect(function()
if dr.SuppressClick then
dr.SuppressClick=false
return end
dr:Show()end)
dv.InputBegan:Connect(function(dE)
if not aI(dE)or p then
return end
dr.SuppressClick=false
local dF,dG=dE.UserInputType==Enum.UserInputType.Touch,dE.Position
local dH,dI,dJ=false,false,nil
local function dK()
if p or dI or e.Unloaded or#j.Tabs<2 then
return end
dH,dr.SuppressClick=true,true
V(dr)end
if dF then
dJ=at(g.DragHold,dK)end
aL(dE,function(dL)
local dM=dL-dG
if not dH and not dI and dM.Magnitude>=g.DragSlop then
if dF then
dI=true else
dK()end end
if not dH or not p or p.releasing then
return end
p.dx,p.dy=dM.X/n.Scale,dM.Y/n.Scale
ak.Wake(U)end,function(dL,dM)
if dJ then
pcall(task.cancel,dJ)end
if not dH or not p then
return end
local dN=p.slot==p.slot0 and os.clock()-p.began<.25
W(dN,dL,dM)
if dN and not dM then
dr:Show()end end)end)
local function dE(dF)
local dG=a("TextButton",{Name="Sub_"..dF.Name,BackgroundTransparency=1,Position=c(0,g.DrawerPadTop+(dF.Index-1)*g.SubHeight),Size=d(1,0,0,g.SubHeight),ZIndex=11},dx)
dF.Label=f(ap(dG,{Name="Label",Text=dF.Title,FontFace=au,TextSize=13,TextTransparency=dr.Open and 0 or 1,Position=c(g.LabelX,0),Size=d(1,-(g.LabelX+8),1,0),ZIndex=12}),{TextColor3=function()
return dr.ActiveSection==dF and h.TextPrimary or h.TextMuted end})
dG.MouseEnter:Connect(function()
if dr.ActiveSection~=dF then
ac(dF.Label,aa.Hover,{TextColor3=h.TextSecondary})end end)
dG.MouseLeave:Connect(function()
if dr.ActiveSection~=dF then
ac(dF.Label,aa.Leave,{TextColor3=h.TextMuted})end end)
dG.MouseButton1Click:Connect(function()
P(dr,dF,false)
dD(dF)end)end
local function dF()
local dG=a("Frame",{Name="Bead",BackgroundTransparency=1,Position=c(g.LabelX-12,0),Size=d(1,12-g.LabelX,0,g.BeadHeight),ZIndex=11},dx)
local dH=a2(dG,8,11)
f(dH,{BackgroundTransparency=function()
return dr.Open and t()or 1 end})
return dG,dH end
function dr.BuildDrawer()
if dr.Bead then
return end
local dG,dH=dF()
dr.BeadBody=dH
dr.Bead=bz(dG,dr.BeadBody,b0.Bead)
for dI,dJ in ipairs(dr.Sections)do
dE(dJ)end
if dr.ActiveSection then
dr.Bead:SetTarget(D(dr.ActiveSection.Index))
dr.Bead:Snap()end end
local dG={}
local function dH()
if dr.Destroyed then
return end
local dI={}
for dJ,dK in ipairs(dG)do
if dK.Box.Visible then
ai(dI,dK)
dK.Index=#dI end end
dr.Sections=dI
if not table.find(dI,dr.ActiveSection)then
dr.ActiveSection=dI[1]end
dr.Chevron.Visible=#dI>0 and not i.Flat
if dr.Bead then
dx:ClearAllChildren()
dr.Bead=nil
if dr.Open then
dr.BuildDrawer()end end
if i.Shape~="up"then
J(true)end end
local function dI(dJ,dK)
local dL=#dr.Sections+1
local dM={Name=dJ,Title=dJ,Index=dL,Box=dK}
ai(dG,dM)
dr:Hold(dK)
function dK.Relist()
if dK.Destroyed then
aC(dG,dM)end
dH()end
if not dK.Visible then
return dM end
ai(dr.Sections,dM)
if dL==1 then
dr.Chevron.Visible=not i.Flat end
if not dr.ActiveSection then
dr.ActiveSection=dM end
if dr.Bead then
dE(dM)end
if j.ActiveTab==dr and not dr.Open and not i.Flat then
dr.Open=true
dr.BuildDrawer()
dr.Fold(true)
dr.BeadBody.BackgroundTransparency=t()
for dN,dO in ipairs(dr.Sections)do
dO.Label.TextTransparency=0 end end
if i.Shape~="up"then
J(false)end
return dM end
function dr:_select(dJ)
P(dr,dJ,false)
dD(dJ)end
if dk=="Key"then
function dr:AddKeyBox(dJ)
local dK={}
local dL=dr:AddInput(dK,{Placeholder="Key"})
e.Options[dK]=nil
dr:AddButton("Execute",function()
dJ(dL.Value)end)end elseif ds then
local dJ=b8(i,dq,function()
return dz end,2,{},true)
dq:Mount(function()
dJ.Track.Position,dJ.Track.Size=c(g.PagePadding,g.PageHeaderHeight),d(1,-g.PagePadding*2,0,30)
dJ.Track.Parent=dy
dz.Position,dz.Size=c(0,g.PageHeaderHeight+40),d(1,-4,1,-g.PageHeaderHeight-40)end)
dr:Hold(dJ)
dr.SubTabs=dJ.Tabs
local function dK()
dr:_info(dm,dr.ActiveSubTab.Description or dp)end
function dJ.Opened(dL,dM)
if dM then
dM.Own.Scope.hidden=true end
dr.ActiveSubTab=dL
if not dL or dq.Scope.hidden then
return end
dz.CanvasPosition=Vector2.zero
dL.Own:Open()
dK()end
function dr:AddSubTab(...)
local dL,dM=Z(...),bA(i)
local dN=dJ:AddTab(dL.Name or"Tab",dL.Icon)
dM.Name,dM.Owner=dm.."/"..dN.Name,dr
dN.Own,dN.ParentTab,dN.Sections,dN.Description=dM,dr,{},dL.Description
function dM.Attach()
dN.Columns.Parent,dN.Scroller=dN.Frame,dz
dN.Frame.UIListLayout.Padding=am(0,g.ColumnGap)end
di(dN,function(dO,dP)
local dQ={Name=dO,Title=dO,Box=dP}
dP.Within=dN
dN:Hold(dP)
ai(dN.Sections,dQ)
function dP.Relist()
if dP.Destroyed then
aC(dN.Sections,dQ)end end
return dQ end)
function dN:_select(dO)
dN:Show()
dD(dO)end
local dO=dN.Show
function dN:Show()
dO()
if not dt()then
dr:Show()end end
function dN:SetOrder(dP)
s(dJ.Tabs,dN,dP)
dJ.Arrange()end
dN:SetOrder(tonumber(dL.Order)or#dJ.Tabs)
dN:SetTooltip(dL.Tooltip)
if dJ.ActiveTab==dN then
dr.ActiveSubTab,dM.Scope.hidden=dN,dq.Scope.hidden
if not dM.Scope.hidden then
dM:Schedule()end
if dL.Description then
dr:Mount(dK)end end
return dN end elseif not dk then
di(dr,dI)end
dr.Mover=E(dr)
s(q,dr,tonumber(dl.Order)or#q+1)
j.Tabs=r()
e.Tabs[dm]=dr
Y()
if not j.ActiveTab then
j.ActiveTab=dr
dq.Scope.hidden=false
dq:Schedule()
u.Visible=i.Shape~="up"end
if i.Shape=="up"then
i.DressTab(dr)end
if i.Slim then
i.SlimTabs()end
J(false)
K(dr,true)
return dr end
function j:AddTab(...)
return dj(nil,...)end
function j:AddKeyTab(...)
return dj("Key",...)end
function j:AddCustomTab(...)
local dk=dj("Custom",...)
return dk.Container,dk end
function j:ShowTabInfo(dk,dl)
if j.ActiveTab then
j.ActiveTab:_info(tostring(dk),dl)end end
function j:HideTabInfo()
local dk=j.ActiveTab
if dk then
dk:_info(dk.Name,dk.Description)end end
function i.SlimTabs()
i.EndTabDrag()
if w then
w.Visible=not i.Slim end
for dk,dl in ipairs(q)do
if dl.Open==i.Slim then
if dl.Open then
M(dl)elseif dl==j.ActiveTab and#dl.Sections>0 then
L(dl)end end
dl.Label.Visible=not i.Slim
dl.Chevron.Visible=not i.Flat and#dl.Sections>0
dl:SetTooltip(dl.Tooltip)end
J(false)end
function i.DressTab(dk)
local dl=i.Shape=="up"
local dm,dn=dk.Button:FindFirstChild"Icon",dk.Label
dk.Button.Size=dl and ag(1,1)or d(1,0,0,g.TabHeight)
if dm then
dm.Position=dl and d(.5,0,0,19)or d(0,g.RailX,.5,0)end
be[dn],dn.TextSize=nil,dl and 11 or 14
if not dl then
aY(dn)end
dn.TextXAlignment=dl and an.Center or an.Left
dn.Position=dl and c(1,35)or c(g.LabelX,0)
dn.Size=dl and d(1,-2,0,15)or d(1,-(g.LabelX+20),1,0)
if not dl then
dk.Entry.AnchorPoint=ab(.5,0)end end
function i.ArrangeColumns(dk)
local dl=dk.Columns
if not dl then
return end
local dm,dn=i.Shape=="up",dl:FindFirstChildOfClass"UIListLayout"
if dm and not dn then
a("UIListLayout",{Padding=am(0,g.ColumnGap),SortOrder=Enum.SortOrder.LayoutOrder},dl)elseif dn and not dm then
dn:Destroy()end
for dp,dq in ipairs{"Left","Right"}do
local dr=dl[dq]
if dm then
dr.LayoutOrder=dp end
dr.Size=dm and ag(1,0)or d(.5,-g.ColumnGap/2,0,0)
dr.Position=dm and d()or d(dp==1 and 0 or.5,dp==1 and 0 or g.ColumnGap/2,0,0)end end
function i.PlaceTitle(dk)
local dl=g.PagePadding+4+(i.TitleIndent or 0)
dk.PageTitle.Position=c(dl,0)
dk.PageTitle.Size=d(1,-(dl+g.HeaderReserve),0,g.PageHeaderHeight)end
function i.ArrangeTabs()
if p then
i.EndTabDrag()end
local dk=i.Shape=="up"
u.Visible=not dk and j.ActiveTab~=nil
if G then
G.Visible=dk end
for dl,dm in ipairs(q)do
i.DressTab(dm)
dm.Mover:Fresh()
if rawget(dm,"Columns")then
i.ArrangeColumns(dm)end
for dn,dp in ipairs(dm.SubTabs or{})do
if rawget(dp,"Columns")then
i.ArrangeColumns(dp)end end
if rawget(dm,"PageTitle")then
i.PlaceTitle(dm)end end
J(false)end
function j:GetTabOrder()
local dk={}
for dl,dm in ipairs(q)do
dk[dl]=dm.Name end
return dk end
function j:SetTabOrder(dk)
j.Ordered=true
j:_order(dk)end
function j:_order(dk)
if p then
return end
for dl=#dk,1,-1 do
for dm,dn in ipairs(q)do
if dn.Name==dk[dl]then
aC(q,dn)
ai(q,1,dn)
break end end end
dh()end end
do
local i={Tuck={Length=62,Depth=9,Radius=5,Join=9},Rest={Length=104,Depth=40,Radius=15,Join=13},ListWidth=188,ListHead=44,ListFoot=42,ListRow=34,ListRadius=18,ListJoin=16,FloatHeight=42,Magnet=72,Catch=30,Pull=74,TuckAfter=4}
local j={Tuck={Length=66,Depth=11,Radius=6,Join=10},Rest={Length=110,Depth=44,Radius=16,Join=14},ListWidth=196,ListHead=46,ListFoot=38,ListRow=44,ListRadius=18,ListJoin=16,FloatHeight=46,Magnet=72,Catch=34,Pull=84,TuckAfter=4}
local k,l,m,n=a7,a0,bx,aQ
local o={"Top","Right","Bottom","Left"}
local p=ap
local q=.35
local r=.15
cW=function(s)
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
local G=1
local H=a("UIScale",{},a("Frame",{Name="Scaled",BackgroundTransparency=1},F))
local I=a("Frame",{Name="Bubble",BackgroundTransparency=1,Visible=false},H.Parent)
local J=bv(I,17,"ShadowTransparency",1)
local K=a("Frame",{Name="Body",BackgroundColor3=aq(1,1,1),Size=ag(1,1),ZIndex=2},I)
local L=aE()
local M=al(K,z.Rest.Radius)
f(a("UIGradient",{Rotation=90},K),{Color=b4})
local N=bJ(K,z.Rest.Radius,.8,3)
local O=f(a("UIStroke",{Transparency=bj()},K),{Color="Rim"})
local P={}
for Q=1,2 do
P[Q]=bL(I,3)
P[Q].size=0 end
local Q=a("Frame",{Name="Clip",BackgroundTransparency=1,ClipsDescendants=true,Size=ag(1,1),ZIndex=4},I)
local R=a("Frame",{Name="Inner",BackgroundTransparency=1,Size=ag(1,1)},Q)
local function S(T)
local U=a("Frame",{Name="Signal",BackgroundTransparency=1,AnchorPoint=ab(.5,.5),Size=c(11,11),ZIndex=5},T)
local V={}
for W=0,2 do
for X=0,W do
V[#V+1]={Column=W,Frame=a("Frame",{Position=c(W*4,8-X*4),Size=c(3,3),ZIndex=5},U)}end end
local W
local function X(Y)
for Z,_ in ipairs(V)do
local dg=_.Column<(W or 0)
local dh,di=if dg then av.StrengthColor(W)else h.Glyph,dg and 0 or.65
if Y then
ac(_.Frame,aa.Leave,{BackgroundColor3=dh,BackgroundTransparency=di})else
_.Frame.BackgroundColor3,_.Frame.BackgroundTransparency=dh,di end end end
return U,function(Y,Z)
if Y==W and not Z then
return end
local _=W~=nil and not Z
W=Y
X(_)end end
local T=a("Frame",{Name="Face",BackgroundTransparency=1,AnchorPoint=ab(.5,.5),Position=ag(.5,.5),Size=ag(1,1),ZIndex=5},R)
local U=by(T,5,28,28)
local V=f(a("ImageLabel",{Name="Icon",BackgroundTransparency=1,AnchorPoint=ab(.5,.5),Position=ag(.5,.5),Size=c(18,18),ScaleType=Enum.ScaleType.Fit,ZIndex=6},U),{ImageColor3=aD})
local W=f(t(U,{Name="Letter",TextSize=14,Size=ag(1,1),TextXAlignment=an.Center,ZIndex=6}),{TextColor3=aD})
local X=a("Frame",{Name="Stats",BackgroundTransparency=1,AnchorPoint=ab(.5,.5),Position=ag(.5,.5),Size=ag(1,1),ZIndex=5},T)
local Y,Z=S(X)
local _=f(t(X,{Name="Ping",Text="--",TextSize=13,AnchorPoint=ab(.5,.5),Size=c(36,16),TextXAlignment=an.Center,TextTruncate=Enum.TextTruncate.None,ZIndex=5}),{TextColor3="TextPrimary"})
local dg=f(t(T,{Name="Label",Text=y,TextSize=14,AnchorPoint=ab(0,.5),Position=d(0,45,.5,0),Size=d(1,-116,0,20),Visible=false,ZIndex=5}),{TextColor3="TextPrimary"})
local dh,di
local function dj()
dh=ah(180,math.ceil(az(y,14,Enum.Font.GothamBold)/aS()*1.06)+4)
di=45+dh+14+11+8+34+8 end
dj()
local dk=a("Frame",{Name="Sliver",BackgroundTransparency=1,Position=ag(.5,.5),Visible=false,ZIndex=5},R)
local dl={}
local function dm(dn,dp,dq)
dl[dn]={Frame=dp,Scale=a("UIScale",{Scale=dq},dp),Small=dq,On=false,Token=0}end
dm("Full",T,0)
dm("Stats",X,0)
dm("Tuck",dk,0)
local function dn(dp,dq,dr,ds)
local dt=dl[dp]
if not dt or dq==dt.On then
return end
dt.On=dq
dt.Token+=1
local du=dt.Token
if ds or not I.Visible then
if dt.Tween then
dt.Tween:Cancel()end
dt.Scale.Scale,dt.Frame.Visible=dq and 1 or dt.Small,dq elseif not dq then
dt.Tween=ac(dt.Scale,aa.Press,{Scale=dt.Small})
at(aa.Press.Time,function()
if du==dt.Token then
dt.Frame.Visible=false end end)else
at(dr and aa.Press.Time or 0,function()
if du~=dt.Token then
return end
dt.Frame.Visible=true
dt.Tween=ac(dt.Scale,aa.Enter,{Scale=1})end)end end
local dp={}
for dq=1,3 do
dp[dq]=a("Frame",{AnchorPoint=ab(.5,.5),Size=c(3,3),ZIndex=5},dk)
al(dp[dq],1)end
local dq=a("TextButton",{Name="Hitbox",BackgroundTransparency=1,ZIndex=6},I)
local dr
local function ds(dt)
local du=av.Strength(av.Ping)
local dv=av.Ping and tostring(af(av.Ping+.5))or"--"
if E.mode=="Tuck"then
if du~=E.sliverShown or dt then
E.sliverShown=du
for dw,dx in ipairs(dp)do
dx.BackgroundColor3=if dw<=ad(1,du)then av.StrengthColor(du)else h.Glyph
dx.BackgroundTransparency=dw<=ad(1,du)and 0 or.6 end end
return end
Z(du,dt)
if _.Text~=dv then
_.Text=dv end
if dr and E.mode=="List"then
dr.Refresh(du,dv,dt)end end
f(dk,{BackgroundColor3=function()
task.defer(function()
if not e.Unloaded and I.Visible then
ds(true)end end)
return bi()end})
local dt,du=ab(1,1),{0,0,0,0}
local function dv()
G=b.ScaleFor(z.ListWidth+24,260)
H.Scale=G
dt=F.AbsoluteSize
local dw,dx=s.ScreenGui.AbsolutePosition,F.AbsolutePosition
local dy=dx+dt-(dw+s.ScreenGui.AbsoluteSize)
du={dw.Y-dx.Y-10,dy.X-10,dy.Y-10,dw.X-dx.X-10}
for dz,dA in ipairs(du)do
du[dz]=ad(0,dA/G)end
dt/=G end
local function dw(dx)
return if dx%2==1 then dt.X else dt.Y end
local function dx(dy)
if dy==k then
return 0 end
if dy==l then
return dt.X end
if dy==m then
return dt.X+dt.Y end
return dt.X*2+dt.Y end
local function dy()
return(dt.X+dt.Y)*2 end
local function dz(dA)
dA=dA%dy()
for dB=n,l,-1 do
if dA>=dx(dB)then
return dB,dA-dx(dB)end end
return k,dA end
local function dA(dB)
local dC,dD=ae(dB.X,0,dt.X),ae(dB.Y,0,dt.Y)
local dE={dD,dt.X-dC,dt.Y-dD,dC}
local dF=k
for dG=2,4 do
if dE[dG]<dE[dF]then
dF=dG end end
local dG=({dC,dD,dt.X-dC,dt.Y-dD})[dF]
return dx(dF)+dG,dE[dF],dF end
local function dB(dC,dD)
local dE=dy()
return dC+af((dD-dC)/dE+.5)*dE end
local function dC(dD)
local dE,dF=dz(dD)
local dG=dw(dE)
local dH=z.Rest.Length/2+z.Rest.Join+12
local dI,dJ=dH,dG-dH
if e.IsMobile then
if dE==l then
dJ=ah(dJ,dG*.56)end
if dE==n then
dI=ad(dI,dG*.44)end
if dE==m then
dI,dJ=ad(dI,dG*.36),ah(dJ,dG*.64)end end
if dI>dJ then
dI,dJ=dG/2,dG/2 end
return dD+ae(dF,dI,dJ)-dF end
local function dD(dE,dF,dG,dH)
if dE==k then
return dF,0,dG,dH end
if dE==l then
return dt.X-dH,dF,dt.X,dG end
if dE==m then
return dt.X-dG,dt.Y-dH,dt.X-dF,dt.Y end
return 0,dt.Y-dG,dH,dt.Y-dF end
local function dE(dF,dG,dH)
local dI,dJ=dz(dF)
local dK=dw(dI)
local dL=dJ+dG/2-dK
if dL<=0 then
dL=dJ+dG/2
if dL>=dG then
return dD(dI,dJ-dG/2,dJ+dG/2,dH+du[dI])end
dI=(dI-2)%4+1 end
local dM=ae(dL/dG,0,1)
local dN,dO=dH+(dG-dH)*(1-dM)^1.45,dH+(dG-dH)*dM^1.45
local dP=dI%4+1
local dQ,dR=dN+du[dP],dO+du[dI]
if dI==k then
return dt.X-dQ,0,dt.X,dR end
if dI==l then
return dt.X-dR,dt.Y-dQ,dt.X,dt.Y end
if dI==m then
return 0,dt.Y-dR,dQ,dt.Y end
return 0,0,dR,dQ end
local function dF()
local dG=ad(1,#u.Tabs)*z.ListRow
return ah(z.ListHead+dG+z.ListFoot,dt.Y-2*z.ListJoin-16)end
local dG={0,0,0,0}
local dH,dI={0,0,0,0},{0,0,0,0}
local dJ,dK,dL=0,0,0
local function dM()
local dN=E.mode
if dN=="Window"then
local dO
dI[1],dI[2],dI[3],dI[4],dO=s.PillWindowRect(F,G)
dK,dL=e.CornerRadius*dO,0
return end
if not E.docked then
local dO,dP=di,z.FloatHeight
if dN=="List"then
dO,dP=z.ListWidth,dF()end
local dQ=ae(E.at.X,dO/2+6,ad(dO/2+6,dt.X-dO/2-6))
local dR=ae(E.at.Y,dP/2+6,ad(dP/2+6,dt.Y-dP/2-6))
dI[1],dI[2],dI[3],dI[4]=dQ-dO/2,dR-dP/2,dQ+dO/2,dR+dP/2
dK,dL=dN=="List"and z.ListRadius or z.Rest.Radius,0
return end
local dO,dP=dz(E.s)
if dN=="List"then
local dQ=dO%2==1
local dR,dS=dQ and z.ListWidth or dF(),dQ and dF()or z.ListWidth
local dT=dR/2
local dU=dw(dO)
dP=ae(dP,dT+z.ListJoin+4,ad(dT+z.ListJoin+4,dU-dT-z.ListJoin-4))
dI[1],dI[2],dI[3],dI[4]=dD(dO,dP-dT,dP+dT,dS+du[dO])
dK,dL=z.ListRadius,z.ListJoin
return end
local dQ=dN=="Tuck"and z.Tuck or z.Rest
local dR,dS=dQ.Depth,dQ.Length
if dN=="Drag"then
dR+=ae((E.pull or 0)*.42,0,26)elseif dN=="Rest"then
dR+=(E.near and 4 or 0)-(E.press and 3 or 0)end
dI[1],dI[2],dI[3],dI[4]=dE(E.s,dS,dR)
local dT=ah(dP,dw(dO)-dP)
local dU=dN=="Drag"and ae(1-dT/(dS*.55),0,1)or 0
E.corner=dU>0
dK,dL=dQ.Radius+(dR*.8-dQ.Radius)*dU,dQ.Join+9*dU end
local dN
local dO
local function dP(dQ)
dM()
local dR,dS,dT,dU=dI[1],dI[2],dI[3],dI[4]
dQ()
dM()
dG[1]+=dI[1]-dR
dG[2]+=dI[2]-dS
dG[3]+=dI[3]-dT
dG[4]+=dI[4]-dU end
local dQ=false
E.Whole=true
function E:Step(dR)
local dS=false
local dT,dU=self.s-self.sGoal,dN and as.Grip or self.glide or as.Glide
if aj(dT)>.3 or aj(self.sSpeed)>4 then
dP(function()
self.s,self.sSpeed=ak.Solve(self.s,self.sSpeed,self.sGoal,dU,1,dR)end)
dS=true else
self.s,self.sSpeed=self.sGoal,0
dM()end
if self.corner~=dQ then
dQ=self.corner
self.Layout()end
local dV=self.mode=="Window"
for dW=1,4 do
local dX=dI[dW]-dG[dW]
if aj(dX)>.15 or aj(dH[dW])>3 then
local dY=if dW<=2 then dX<0 else dX>0
dG[dW],dH[dW]=ak.Solve(dG[dW],dH[dW],dI[dW],dY and not dV and as.Quick or as.Move,1,dR)
dS=true else
dG[dW],dH[dW]=dI[dW],0 end end
if aj(dK-dJ)>.1 then
dJ+=(dK-dJ)*(1-math.exp(-18*dR))
dS=true else
dJ=dK end
for dW,dX in ipairs(P)do
local dY=dX.want or 0
if aj(dY-dX.size)>.2 then
dX.size+=(dY-dX.size)*(1-math.exp(-26*dR))
dS=true else
dX.size=dY end end
return dS end
local function dR(dS,dT,dU,dV,dW,dX,dY,dZ,d_,d0,d1)
local d2=dT*2+(dU and 1 or 0)
if dS.key~=d2 then
dS.key,dS.size=d2,0 end
local d3,d4,d5
if dT==k then
d3,d4,d5=dU and dt.X-dX or dV,dU and-dH[3]or dH[1],dY elseif dT==l then
d3,d4,d5=dU and dt.Y-dY or dW,dU and-dH[4]or dH[2],dt.X-dV elseif dT==m then
d3,d4,d5=dU and dV or dt.X-dX,dU and dH[1]or-dH[3],dt.Y-dW else
d3,d4,d5=dU and dW or dt.Y-dY,dU and dH[2]or-dH[4],dX end
dS.want=ae(ah(dL+ae(d4*.03,-5,16),d5-dZ,d3),0,40)
if dL==0 then
dS.want=0 end
local d6=af(ah(dS.size,ad(0,d3))+.5)
dS.Place(L,dT,dU,d6,ad(dV,0)-d_,ad(dW,0)-d0,ah(dX,dt.X)-d_,ah(dY,dt.Y)-d0,d1)end
function E:Render()
local dS,dT,dU,dV=af(dG[1]+.5),af(dG[2]+.5),af(dG[3]+.5),af(dG[4]+.5)
dU,dV=ad(dU,dS+4),ad(dV,dT+4)
local dW=self.docked and self.mode~="Window"
local dX={dW and dT<=1,dW and dU>=dt.X-1,dW and dV>=dt.Y-1,dW and dS<=1}
local dY=af(ah(dJ,(dU-dS)/2,(dV-dT)/2)+.5)
local dZ=dY+1
local d_,d0=dX[n]and-dZ or dS,dX[k]and-dZ or dT
local d1,d2=dX[l]and dt.X+dZ or dU,dX[m]and dt.Y+dZ or dV
L(I,"Position",c(d_,d0))
L(I,"Size",c(d1-d_,d2-d0))
L(M,"CornerRadius",am(0,dY))
L(N,"SliceScale",ad(dY,1)/g.SliceBaseRadius)
local d3=ae(dY*1.3,12,28)
L(J,"SliceScale",d3/g.GlowRingInset)
L(J,"Size",d(1,d3*2,1,d3*2))
local d4,d5=(dX[n]and dZ+du[n]or 0),(dX[k]and dZ+du[k]or 0)
local d6,d7=(dX[l]and dZ+du[l]or 0),(dX[m]and dZ+du[m]or 0)
L(R,"Position",c(d4,d5))
L(R,"Size",d(1,-d4-d6,1,-d5-d7))
local d8={}
for d9=1,4 do
if dX[d9]then
d8[#d8+1]=d9 end end
if#d8==0 or#d8>2 then
for d9,ea in ipairs(P)do
ea.want=0
L(ea.Clip,"Visible",false)
ea.key=nil end else
local d9,ea=d8[1],d8[2]or d8[1]
if d9==k and ea==n then
d9,ea=ea,d9 end
dR(P[1],d9,false,dS,dT,dU,dV,dY,d_,d0,d2-d0)
dR(P[2],ea,true,dS,dT,dU,dV,dY,d_,d0,d2-d0)end
if self.opening then
self.opening(dS,dT,dU,dV)end
local d9=dO and self.mode~="Window"and aj(self.s-self.sGoal)<3 and aj(self.sSpeed)<40
for ea=1,4 do
d9=d9 and aj(dG[ea]-dI[ea])<2 end
if d9 then
local ea=dO
dO=nil
task.defer(ea)end end
local function dS()
ak.Wake(E)end
local dT,dU
local function dV(dW)
if dW then
pcall(task.cancel,dW)end end
local dW={}
local function dX(dY,dZ,d_)
if dY.Position==dZ then
return end
if d_ and I.Visible then
dW[dY]=ac(dY,aa.Hover,{Position=dZ})else
if dW[dY]then
dW[dY]:Cancel()end
dY.Position=dZ end end
local function dY()
local dZ=E.mode
local d_,d0,d1=dZ=="List",dZ=="Tuck",not E.docked
local d2=dz(E.s)
local d3=d1 or d2%2==1
local d4=dZ=="Drag"and not d1 and E.corner
local d5=not d_ and not d0 and dZ~="Window"
local d6,d7=dl.Full.On,dl.Stats.On
local d8=d6 or dl.Tuck.On or dl.List~=nil and dl.List.On
if d0 then
for d9,ea in ipairs(dp)do
L(ea,"Position",d(.5,d3 and(d9-2)*7 or 0,.5,d3 and 0 or(d9-2)*7))end elseif d5 then
L(dg,"Visible",d1)
b.ShowTab(L,V,W,u.ActiveTab,y)
local d9,ea,eb
local ec=(z.Rest.Depth-z.Rest.Length)/2
if d4 then
d9=ag(.5,.5)elseif d1 then
d9,ea,eb=d(0,z.FloatHeight/2,.5,0),d(1,-56,.5,0),d(1,-26,.5,0)elseif d3 then
d9,ea,eb=d(.5,ec,.5,0),d(.5,1,.5,0),d(.5,29,.5,0)else
d9,ea,eb=d(.5,0,.5,ec),d(.5,0,.5,5),d(.5,0,.5,29)end
dX(U,d9,d6)
if ea then
dX(Y,ea,d6 and d7)
dX(_,eb,d6 and d7)end
dn("Stats",not d4,false,not d6)end
dn("Full",d5,d8)
dn("Tuck",d0,d8)
dn("List",d_,d8)
local d9=d0 and(e.IsMobile and 34 or 6)or 0
L(dq,"Position",c(-d9,-d9))
L(dq,"Size",d(1,d9*2,1,d9*2))
L(dq,"Visible",not d_ and dZ~="Window")
av.CountFrames("pill",d_)end
E.Layout=dY
local dZ
local function d_()
dV(dT)
dT=at(z.TuckAfter,function()
if not e.Unloaded and E.mode=="Rest"and E.docked and not E.press and not E.near then
dZ"Tuck"end end)end
dZ=function(d0)
E.mode=d0
dY()
ds(true)
if d0=="Rest"then
d_()end
if dr and d0~="List"then
dr.Watch(false)end
dS()end
E.SetMode=dZ
local d0
local function d1(d2)
return(ab(d2.X,d2.Y)-F.AbsolutePosition)/G end
local function d2()
local d3=a("Frame",{Name="List",BackgroundTransparency=1,Visible=false,ZIndex=6},R)
local d4=a("TextButton",{Name="Head",BackgroundTransparency=1,Size=d(1,0,0,z.ListHead),ZIndex=6},d3)
local d5=f(t(d4,{Text=y,TextSize=14,Position=c(18,2),Size=d(1,-52,1,0),ZIndex=7}),{TextColor3="TextPrimary"})
local d6,d7=cM(d4,7)
d6.Position=d(1,-22,.5,2)
for d8,d9 in ipairs(d7)do
f(d9,{BackgroundColor3="TextMuted"})end
local d8=a("ScrollingFrame",{Name="Rows",BackgroundTransparency=1,ScrollBarThickness=0,ScrollingDirection=Enum.ScrollingDirection.Y,Position=c(0,z.ListHead),Size=d(1,0,1,-z.ListHead-z.ListFoot),CanvasSize=d(),ZIndex=6},d3)
local d9=a("Frame",{Name="Foot",BackgroundTransparency=1,AnchorPoint=ab(0,1),Position=d(0,0,1,-4),Size=d(1,0,0,26),ZIndex=6},d3)
f(a("Frame",{Name="Line",Position=c(18,-5),Size=d(1,-36,0,1),BackgroundTransparency=.86,ZIndex=6},d9),{BackgroundColor3="Rim"})
local ea,eb=S(d9)
ea.Position=d(0,23,.5,0)
local function ec(ed,ee,ef,eg,eh)
return f(t(d9,{TextSize=12,FontFace=eh,AnchorPoint=ab(ee,0),Position=ed,Size=d(0,56,1,0),TextXAlignment=ef,TextTruncate=Enum.TextTruncate.None,ZIndex=7}),{TextColor3=eg})end
local ed=ec(c(35,0),0,an.Left,"TextPrimary",bc)
local ee=ec(d(.5,14,0,0),.5,an.Center,"TextSecondary",au)
local ef=ec(d(1,-18,0,0),1,an.Right,"TextSecondary",au)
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
ek.Button=a("TextButton",{Name="Tab_"..ej.Name,BackgroundTransparency=1,Size=d(1,0,0,z.ListRow),ZIndex=6},d8)
ek.Plate=f(a("Frame",{Position=c(9,1),Size=d(1,-18,1,-2),BackgroundTransparency=1,ZIndex=6},ek.Button),{BackgroundColor3="LensTint"})
al(ek.Plate,9)
ek.Tile=by(ek.Button,6,24,24,7)
ek.Tile.Position=d(0,27,.5,0)
ek.Open=a2(ek.Plate,9,6,true)
local el=function()
return u.ActiveTab==ej and aD()or h.TextSecondary end
if ej.IconImage then
ek.Glyph=f(a("ImageLabel",{AnchorPoint=ab(.5,.5),Position=d(0,27,.5,0),Size=c(17,17),BackgroundTransparency=1,Image=ej.IconImage.Image,ImageRectOffset=ej.IconImage.ImageRectOffset,ImageRectSize=ej.IconImage.ImageRectSize,ScaleType=Enum.ScaleType.Fit,ZIndex=7},ek.Button),{ImageColor3=el})else
ek.Mark=f(a("Frame",{AnchorPoint=ab(.5,.5),Position=d(0,27,.5,0),Size=c(22,22),BackgroundTransparency=.9,ZIndex=6},ek.Button),{BackgroundColor3="LensTint"})
al(ek.Mark,7)
ek.Glyph=f(t(ek.Button,{Text=b.Initial(ej.Name),TextSize=12,AnchorPoint=ab(.5,.5),Position=d(0,27,.5,0),Size=c(20,20),TextXAlignment=an.Center,ZIndex=7}),{TextColor3=el})end
ek.Label=f(t(ek.Button,{Text=ej.Name,FontFace=au,TextSize=e.IsMobile and 15 or 13,Position=c(47,0),Size=d(1,-63,1,0),ZIndex=7}),{FontFace=function()
return u.ActiveTab==ej and ax.Bold or ax.Medium end,TextColor3=function()
return u.ActiveTab==ej and h.TextPrimary or h.TextSecondary end})
function ek.Light(em)
if em then
ar"Hover"end
if u.ActiveTab==ej then
return end
ac(ek.Plate,em and aa.Hover or aa.Leave,{BackgroundTransparency=em and.92 or 1})end
ek.Button.MouseEnter:Connect(function()
if not dN then
ek.Light(true)end end)
ek.Button.MouseLeave:Connect(function()
if not dN then
ek.Light(false)end end)
function ek.Pick()
ej:Show()
e:Toggle(true)end
ek.Button.MouseButton1Click:Connect(ek.Pick)
eh[ej]=ek end
local el=u.ActiveTab==ej
ek.Button.Position=c(0,(ei-1)*z.ListRow)
ek.Plate.BackgroundTransparency=1
ek.Open.Visible,ek.Tile.Visible=el,el
if ek.Mark then
ek.Mark.Visible=not el end
ek.Label.FontFace=el and ax.Bold or ax.Medium
ek.Label.TextColor3=el and h.TextPrimary or h.TextSecondary
ek.Glyph[ej.IconImage and"ImageColor3"or"TextColor3"]=el and aD()or h.TextSecondary end
for ei,ej in pairs(eh)do
if not table.find(u.Tabs,ei)then
ej.Button:Destroy()
eh[ei]=nil end end
d8.CanvasSize=c(0,#u.Tabs*z.ListRow)
d8.CanvasPosition=ab(0,ad(0,(table.find(u.Tabs,u.ActiveTab)or 1)-3)*z.ListRow*G)end
d4.InputBegan:Connect(function(ei)
d0(ei)end)
d9.InputBegan:Connect(function(ei)
d0(ei)end)
d4.MouseButton1Click:Connect(function()
if not E.carried then
e:Toggle(true)end end)
local ei
function eg.Point(ej)
local ek=ej*G+F.AbsolutePosition-d8.AbsolutePosition
local el=ek.X>0 and ek.Y>0 and ek.X<d8.AbsoluteSize.X and ek.Y<d8.AbsoluteSize.Y
local em=el and u.Tabs[af((ek.Y+d8.CanvasPosition.Y)/(z.ListRow*G))+1]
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
ej=ek and aH.InputBegan:Connect(function(el)
if not aI(el)and el.UserInputType~=Enum.UserInputType.MouseButton2 or dN or E.mode~="List"then
return end
local em=d1(el.Position)
if em.X<dI[1]or em.X>dI[3]or em.Y<dI[2]or em.Y>dI[4]then
dZ"Rest"end end)or nil end
return eg end
function E.OpenList()
if E.mode=="List"or E.mode=="Window"or E.mode=="Hidden"then
return end
if not dr then
dr=d2()
dm("List",dr.Frame,.94)end
dr.Fill()
local d3=dz(E.s)
local d4=dr.Frame
d4.Size=c(z.ListWidth,dF())
local d5=not E.docked or d3%2==1
d4.AnchorPoint=ab(if d3==n and E.docked then 1 elseif d5 then.5 else 0,if d3==k and E.docked then 1 elseif d5 and E.docked then 0 else.5)
d4.Position=ag(d4.AnchorPoint.X,d4.AnchorPoint.Y)
dV(dT)
E.near,dO=false,nil
ar"Open"
dZ"List"
task.defer(function()
if E.mode=="List"then
dr.Watch(true)end end)end
local function d3()
return ab((dG[1]+dG[3])/2,(dG[2]+dG[4])/2)end
local function d4()
local d5,d6=dz(E.sGoal)
aA.Pill=if E.docked then string.format("%s:%.4f",o[d5],d6/dw(d5))else string.format("Float:%.4f:%.4f",E.at.X/dt.X,E.at.Y/dt.Y)
bl()end
local d5={ab(1,0),ab(0,1),ab(-1,0),ab(0,-1)}
local function d6(d7,d8)
E.docked,E.pull,E.sSpeed=d7,0,0
if d7 then
E.s,E.sGoal=d8,d8 end
ar(d7 and"Drop"or"Lift")
dZ"Drag"end
local function d7(d8)
if E.docked then
local d9,ea,eb=dA(d8)
if ea-z.Rest.Depth/2>z.Pull then
E.at=d8-dN.grab
d6(false)
return end
local ec=dB(d9-dN.lead,E.s)
local ed=dN.side~=eb
dN.side=eb
dP(function()
E.pull=ad(0,ea-z.Rest.Depth/2)
if not ed then
E.s+=ec-E.sGoal end
E.sGoal=ec end)else
if dN.side then
dP(function()
E.at=d8-dN.grab end)else
E.at=d8-dN.grab end
dN.side=dN.side or k
local d9,ea,eb=dA(d8)
if ea<z.Catch then
dN.lead,dN.side=0,eb
d6(true,d9)
return end end
dS()end
local function d8(d9)
d9/=G
if E.docked then
dP(function()
E.pull=0 end)
local ea=d5[dz(E.s)]:Dot(d9)
local eb=dC(E.s+ae(ea*r,-520,520))
local ec=eb-E.s
E.glide=as.Glide
E.sSpeed,E.sGoal=0,eb
if ec*ea>0 then
local ed=ae(aj(ea/ec),1/r,math.sqrt(as.Move))
E.glide,E.sSpeed=ed*ed,ae(ea,-aj(ed*ec),aj(ed*ec))end
ar"Drop"else
local ea=d9*r
if ea.Magnitude>260 then
ea=ea.Unit*260 end
E.at+=ea
dM()
E.at=ab((dI[1]+dI[3])/2,(dI[2]+dI[4])/2)
for eb=1,4 do
dH[eb]=eb%2==1 and d9.X or d9.Y end
local eb={dI[2],dt.X-dI[3],dt.Y-dI[4],dI[1]}
local ec=k
for ed=2,4 do
if eb[ed]<eb[ec]then
ec=ed end end
if eb[ec]<z.Magnet then
local ed=({E.at.X,E.at.Y,dt.X-E.at.X,dt.Y-E.at.Y})[ec]
d6(true,dC(dx(ec)+ae(ed,1,dw(ec)-1)))end end
d4()
dY()
dO=function()
if E.mode=="Drag"and not dN then
dZ"Rest"end end
dS()end
d0=function(d9)
if dN or E.mode=="Window"or E.mode=="Hidden"then
return end
local ea=E.mode=="List"
if d9.UserInputType==Enum.UserInputType.MouseButton2 and not ea then
return E.OpenList()end
if not aI(d9)then
return end
local eb=d9.UserInputType==Enum.UserInputType.Touch
local ec=d1(d9.Position)
dN={moved=false}
local ed=dN
E.press,E.carried=dN,false
E.sGoal,E.sSpeed=E.s,0
dS()
dV(dU)
if not ea then
dU=at(q,function()
if dN~=ed or ed.moved or e.Unloaded then
return end
E.OpenList()
ed.list=E.mode=="List"end)end
aL(d9,function(ee)
if dN~=ed or E.mode=="Window"or E.mode=="Hidden"then
return end
local ef=d1(ee)
if ed.list then
ed.moved=ed.moved or(ef-ec).Magnitude>10
if ed.moved then
dr.Point(ef)end
return end
if not ed.moved then
if(ef-ec).Magnitude<(eb and 10 or g.TapSlop)then
return end
ed.moved,E.carried=true,true
ed.grab,ed.lead=ec-d3(),dB((dA(ec)),E.s)-E.s
if ea then
ed.grab,ed.lead=Vector2.zero,0 end
dZ"Drag"end
d7(ef)end,function(ee,ef)
if dN~=ed then
return end
dN,E.press=nil,nil
if e.Unloaded or E.mode=="Window"or E.mode=="Hidden"then
return end
if ed.list then
if not ef then
dr.LetGo()end elseif ed.moved then
d8(ee)else
dS()
if ef and E.mode=="Drag"then
d8(Vector2.zero)elseif not ea and not ef then
e:Toggle(true)end end end)end
dq.InputBegan:Connect(d0)
dq.MouseEnter:Connect(function()
if aH:GetLastInputType()==Enum.UserInputType.Touch then
return end
E.near=true
if E.mode=="Tuck"then
dZ"Rest"else
dS()end end)
dq.MouseLeave:Connect(function()
if not E.near then
return end
E.near=false
dS()
if E.mode=="Rest"then
d_()end end)
av.OnTick(function()
if I.Visible and E.mode~="Window"and E.mode~="Drag"then
ds()end end)
local d9={}
local function ea(eb,ec)
for ed,ee in ipairs(d9)do
ee:Cancel()end
table.clear(d9)
for ed,ee in ipairs{{K,"BackgroundTransparency",0},{O,"Transparency",bj()},{N,"ImageTransparency",.8},{J,"ImageTransparency",h.ShadowTransparency}}do
local ef=1-(1-ee[3])*eb
if ec then
ai(d9,ac(ee[1],ec,{[ee[2]]=ef}))else
ee[1][ee[2]]=ef end end end
local function eb()
dM()
for ec=1,4 do
dG[ec],dH[ec]=dI[ec],0 end
dJ=dK
E:Render()end
local function ec()
dv()
local ed,ee,ef=tostring(aA.Pill):match"^(%a+):([%d%.]+):?([%d%.]*)$"
ee,ef=tonumber(ee),tonumber(ef)
if ed=="Float"and ee and ef then
E.docked,E.at=false,ab(ae(ee,0,1)*dt.X,ae(ef,0,1)*dt.Y)
E.s=dx(l)+dt.Y/2 else
local eg=table.find(o,ed)or(e.IsMobile and x.MobileButtonsSide=="Left"and n or l)
local eh=table.find(o,ed)and ee or(e.IsMobile and.38 or.46)
E.docked=true
E.s=dC(dx(eg)+ae(eh,.01,.99)*dw(eg))end
E.sGoal,E.sSpeed=E.s,0 end
function E:Cling(ed,ee)
dv()
ee/=G
local ef=ed==l and ee or dt.Y-ee
self.docked=true
self.s=dC(dx(ed)+ae(ef,1,dt.Y-1))
self.sGoal,self.sSpeed=self.s,0
d4()end
function E:Pour(ed)
dv()
dj()
self.opening=nil
if self.mode=="Hidden"then
self.mode="Window"
dY()
eb()
ea(0)
I.Visible=true end
ea(1,aa.Press)
at(aa.Press.Time,ed)end
function E:Shrink()
ea(1)
dZ"Drag"
dO=function()
if self.mode=="Drag"and not dN then
dZ"Rest"end end end
function E:Grow(ed)
dv()
dZ"Window"
dM()
local ee=dI[3]-dI[1]
self.opening=function(ef,eg,eh)
if eh-ef<ee*.8 then
return end
self.opening=nil
ed()
ea(0,aa.Hover)
local ei=B
at(aa.Hover.Time,function()
if ei~=B or self.mode~="Window"then
return end
self:Hide()end)end end
function E:Hide()
dV(dT)
dV(dU)
if dr then
dr.Watch(false)end
av.CountFrames("pill",false)
I.Visible=false
self.mode,self.opening,dO,self.near="Hidden",nil,nil,false end
function E:Beside(ed,ee)
return dz(self.sGoal)==ed and dI[4]>dt.Y-ee end
function E:Retitle()
dg.Text=y
if dr then
dr.Title.Text=y end
dj()
if self.mode~="Hidden"then
dY()
dS()end end
function E:Refit()
local ed,ee=dz(self.sGoal)
local ef=ee/ad(1,dw(ed))
local eg,eh=self.at and self.at.X/dt.X,self.at and self.at.Y/dt.Y
dv()
self.s=dC(dx(ed)+ef*dw(ed))
self.sGoal,self.sSpeed=self.s,0
if self.at then
self.at=ab(eg*dt.X,eh*dt.Y)end
if self.mode=="List"then
dZ"Rest"end
if self.mode~="Hidden"then
eb()end end
e:OnUnload(function()
dV(dT)
dV(dU)
if dr then
dr.Watch(false)end
F:Destroy()end)
s.ScreenGui:GetPropertyChangedSignal"DisplayOrder":Connect(function()
F.DisplayOrder=s.ScreenGui.DisplayOrder+1 end)
bH(F)
ec()
E.Shape,E.Gui=I,F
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
function s.PillWindowRect(G,H)
local I,J,K=v.Position,v.Size,bC.CurrentCamera and bC.CurrentCamera.ViewportSize
if not F or F.At~=I or F.Extent~=J or F.Screen~=K or F.DPI~=e.DPIScale then
local L=v.AbsolutePosition+v.AbsoluteSize/2-G.AbsolutePosition
local M=s:FitScale()
F={At=I,Extent=J,Screen=K,DPI=e.DPIScale,Middle=L,Scale=M}end
local L=F.Scale/H
local M,N=F.Middle/H,ab(J.X.Offset,J.Y.Offset)*L/2
return M.X-N.X,M.Y-N.Y,M.X+N.X,M.Y+N.Y,L end
local function G(H)
local I=s:FitScale()
w.Scale=I*H
if H<1 then
ac(w,aa.Enter,{Scale=I})end end
function u:_setVisible(H,I)
B+=1
local J=B
if not H then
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
e.Toggled=false
u:_setVisible(false,true)end
s.OnViewportChanged=function()
if C then
C:Refit()end end
setmetatable(u,{__index=function(H,I)
if I~="Bubble"or not x.Bubble then
return nil end
local J=E()
return J and J.Shape end})end end
do
local i,j,k,l,m=290,44,40,7,40
local n=j+7
cX=function(o,p)
local q=o.Window
local function r(s)
local t
while true do
if not s.Visible or s.Tabbox and not s.Tabbox.Visible then
return nil end
if s.Type=="Settings"then
t=s.Parent end
if not s.Within then
return s,t end
s=s.Within end end
local function s(t)
local u=t.Host.Owner
return table.find(q.Tabs,u)and u end
local function t(u,v,w)
if q.ActiveTab~=u then
u:Show()end
local x=v
while x do
if x.Tabbox then
x:Show()end
if x.SetCollapsed then
x:SetCollapsed(false,true)end
x=x.Within end
if v then
task.defer(function()
if not e.Unloaded then
u:_reveal(w and w()or(v.Tabbox or v).Card,w~=nil)end end)end end
local function u(v)
local w,x=v:lower():match"^%s*(.-)%s*$",{}
if w==""then
return x end
local function y(z,A,B,C,D)
local E=tostring(z):gsub("<.->","")
local F,G=E:lower(),(E.." "..A):lower()
for H in w:gmatch"%S+"do
if not G:find(H,1,true)then
return end end
local H=F:find(w,1,true)
local I=if H==1 then 0 elseif H and F:sub(H-1,H-1):find"%W"then 1 elseif H then 2 else 3
ai(x,{Name=E,Path=A,Rank=I*10+B,Index=#x,Tab=C,Go=D})end
for z,A in ipairs(q.Tabs)do
y(A.Name,"Tab",0,A,function()
t(A)end)
local function B(C,D)
for E,F in ipairs(C.Sections)do
if not F.Box.Tabs and F.Box.Visible then
y(F.Title,D,1,A,function()
t(A,F.Box)end)end end end
B(A,A.Name)
for C,D in ipairs(A.SubTabs or{})do
if D.Visible then
y(D.Name,A.Name,0,A,function()
D:Show()end)
B(D,A.Name.."  /  "..D.Name)end end end
local z
for A,B in ipairs(o.Found)do
local C,D,E=B[1],r(B[2])
local F,G=D and s(D),B[2]
local H=C.Type=="KeyPicker"and C.Text==z
z=C.Text or z
if F and not H and C.Text and C.Text~=""and C.Visible~=false then
y(C.Text,F.Name..(D.Name and D~=F and"  /  "..D.Name or""),2,F,function()
t(F,G,function()
return(E or C).Holder end)end)end end
table.sort(x,function(A,B)
return if A.Rank==B.Rank then A.Index<B.Index else A.Rank<B.Rank end)
return x end
local v=false
function o:OpenSearch()
if v or not o.Holder.Visible or o.Customizing then
return end
v=true
local w=n+k+4
local x=a("Frame",{Name="SearchPanel",Size=c(i,0),ClipsDescendants=true})
bk(x,12,40)
local y=ae(af((o:PlacePopup(x,p,8,w)-n-4)/k),1,l)
local z=aB(x,"search",nil,15,3)
if z then
z.Position=c(25,j/2)
f(z,{ImageColor3="TextMuted"})end
f(a("Frame",{Position=c(12,j),Size=d(1,-24,0,1),BackgroundTransparency=.82,ZIndex=3},x),{BackgroundColor3="Rim"})
local A=f(a("TextBox",{Name="Search",BackgroundTransparency=1,Position=c(47,0),Size=d(1,-59,0,j),Text="",PlaceholderText="Search the menu",TextSize=14,TextXAlignment=an.Left,ClearTextOnFocus=false,ZIndex=3},x),{TextColor3="TextPrimary",PlaceholderColor3="TextMuted",FontFace=a_.Medium.FontFace})
aY(A)
local B=a("ScrollingFrame",{Name="Results",BackgroundTransparency=1,Position=c(0,n),Size=d(1,0,0,k),CanvasSize=d(),ScrollBarThickness=2,ScrollingDirection=Enum.ScrollingDirection.Y,ZIndex=2},x)
f(B,{ScrollBarImageColor3="Accent"})
local C=f(ap(B,{FontFace=au,TextSize=13,TextXAlignment=an.Center,Size=d(1,0,0,k-2),ZIndex=3}),{TextColor3="TextMuted"})
local D,E,F={},{},aE()
local function G(H)
local I=E[H]
if not I then
return end
o:ClosePopup()
I.Go()end
local function H(I)
local J=D[I]
if J then
return J end
local K,L,M=I==1,i-60,d(0,19,.5,-1)
local N=a("TextButton",{Name="Result",BackgroundTransparency=1,Position=c(6,(I-1)*k),Size=d(1,-12,0,k),ZIndex=3},B)
if K then
local O=a2(N,8,2)
O.Position,O.Size=d(.5,0,.5,-1),d(1,0,1,-2)
by(N,3,26,26).Position=M
if not e.IsMobile then
local P=az("Enter",11,Enum.Font.GothamBold)+14
L-=P+6
local Q=f(ap(N,{Name="Enter",Text="Enter",TextSize=11,TextXAlignment=an.Center,BackgroundTransparency=.84,AnchorPoint=ab(1,.5),Position=d(1,-9,.5,-1),Size=c(P,20),ZIndex=4}),{BackgroundColor3="LensTint",TextColor3="TextSecondary"})
al(Q,6)end else
local O=f(a("Frame",{Size=d(1,0,1,-2),BackgroundTransparency=1,ZIndex=2},N),{BackgroundColor3="LensTint"})
al(O,8)
N.MouseEnter:Connect(function()
ac(O,aa.Hover,{BackgroundTransparency=.92})end)
N.MouseLeave:Connect(function()
ac(O,aa.Leave,{BackgroundTransparency=1})end)end
local O=K and aD or"TextSecondary"
local function P(Q,R,S,T)
return f(ap(N,{FontFace=au,TextSize=Q,Position=c(41,R),Size=c(L,S),ZIndex=4}),{TextColor3=T})end
J={Button=N,Name=P(13,4,16,"TextPrimary"),Path=P(11,20,14,"TextMuted")}
J.Letter=f(ap(N,{TextSize=12,TextXAlignment=an.Center,Position=c(9,9),Size=c(20,20),ZIndex=4}),{TextColor3=O})
J.Icon=f(a("ImageLabel",{Name="Icon",BackgroundTransparency=1,AnchorPoint=ab(.5,.5),Position=M,Size=c(17,17),ScaleType=Enum.ScaleType.Fit,ZIndex=4},N),{ImageColor3=O})
N.MouseButton1Click:Connect(function()
G(I)end)
D[I]=J
return J end
local I=aa.Pour(o,x,p,i,w,true)
local function J()
E=u(A.Text)
local K=ah(#E,m)
for L=1,ad(K,#D)do
local M,N=H(L),E[L]
M.Button.Visible=L<=K
if L<=K then
M.Name.Text,M.Path.Text=N.Name,N.Path
b.ShowTab(F,M.Icon,M.Letter,N.Tab)end end
B.CanvasPosition,B.CanvasSize=Vector2.zero,c(0,K*k)
C.Visible,C.Text=K==0,A.Text==""and"A tab, a card or a control"or"Nothing found"
local L=ae(K,1,y)*k
B.Size=d(1,0,0,L)
I.Fit(n+L+4)end
A:GetPropertyChangedSignal"Text":Connect(J)
A.FocusLost:Connect(function(K)
if K and v then
G(1)end end)
J()
o:OpenPopup(I.Shell,function()
v=false
A:ReleaseFocus()
I.Close()end)
A:CaptureFocus()end
p.MouseButton1Click:Connect(function()
o:OpenSearch()end)end end
do
local i,j,k=292,16,32
local l=i-j*2
function b.Answer(m,n,o)
local p=o.Main
local function q()
return if p then 0 elseif o.Bare then 1 else b.Button.Clear(o)end
local r=if p then.6 elseif o.Bare then 1 else b.Button.Rim(o)
local s=f(a("TextButton",{Name="Answer",ZIndex=3},m),{BackgroundColor3=function()
return p and aq(1,1,1)or b.Button.Color(o)end,BackgroundTransparency=q})
ao.Corner(s,9,"ButtonCorner",9)
f(a("UIGradient",{},s),p and{Color=aZ}or aW("Buttons",90))
local t=f(ao.Border(s,r),{Color=o.Risky and"Danger"or p and"Accent"or"Rim"})
f(ap(s,{Text=tostring(n),TextSize=13,TextXAlignment=an.Center,Position=c(6,0),Size=d(1,-12,1,0),ZIndex=4}),{TextColor3=function()
return p and aD()or b.Button.Text(o)end,TextTransparency=function()
return o.Off and.55 or 0 end})
s.MouseEnter:Connect(function()
if o.Off then
return end
ac(s,aa.Hover,{BackgroundTransparency=ad(0,q()-.1)})
ac(t,aa.Hover,{Transparency=.15})
ar"Hover"end)
s.MouseLeave:Connect(function()
ac(s,aa.Leave,{BackgroundTransparency=q()})
ac(t,aa.Leave,{Transparency=r})end)
return s end
function b.Variant(m)
return{Risky=m=="Destructive",Main=(m or"Primary")=="Primary",Bare=m=="Ghost"}end
cw=function(m)
local n=m.Window
function m:Ask(o,p,q)
local r,s,t={},true,nil
local u=self.Level
local v=a("Frame",{Name="Dialog",Size=c(i,0),ClipsDescendants=true})
bk(v,12,40)
local function w()
return o.TitleColor or h.TextPrimary end
local x=o.Icon and aB(v,o.Icon,nil,18,3)
local y=x and 26 or 0
if x then
x.Position=c(j+9,j+10)
f(x,{ImageColor3=w})end
local function z(A,B,C,D,E)
return f(ap(v,{Name=A,Text=tostring(B),FontFace=D,TextSize=C,RichText=A=="Description",TextWrapped=true,TextTruncate=Enum.TextTruncate.None,TextYAlignment=Enum.TextYAlignment.Top,AutomaticSize=Enum.AutomaticSize.Y,ZIndex=3}),{TextColor3=E})end
local A=z("Title",o.Title or"Are you sure?",15,nil,w)
A.Position,A.Size=c(j+y,j),c(l-y,0)
local B=z("Description",o.Description or o.Text or"",13,au,function()
return o.DescriptionColor or h.TextSecondary end)
B.Size=c(l,0)
local function C(D,E)
local F=#r>0 and 16+k or 0
B.Visible=B.Text~=""
if B.Visible then
local G=m.Holder.Size.Y.Offset-16-j*2-D-8-F
if E>G then
E,B.AutomaticSize,B.TextTruncate,B.Size=G,Enum.AutomaticSize.None,Enum.TextTruncate.AtEnd,c(l,G)end
B.Position=c(j,j+D+8)
D+=8+E end
return j+D+F+j end
local function D(E)
return af(ad(8,(m.Holder.Size.Y.Offset-E)/2))end
local function E()
if not t then
return end
local F=m.Scale.Scale
local G=af(C(A.AbsoluteSize.Y/F,B.AbsoluteSize.Y/F)+.5)
t.Fit(G,not p and D(G)or nil)end
local function F()
table.sort(r,function(G,H)
return if G.Order==H.Order then tostring(G.Key)<tostring(H.Key)else G.Order<H.Order end)
for G,H in ipairs(r)do
local I,J=af((G-1)*(l+8)/#r),af(G*(l+8)/#r)-8
H.Button.AnchorPoint,H.Button.Position,H.Button.Size=ab(0,1),d(0,j+I,1,-j),c(J-I,k)end
E()end
local G={}
local function H(I,J)
for K,L in ipairs(r)do
if L.Key==I then
return J(L)end end end
function G:Dismiss()
if s then
m:ClosePopup(u)end end
function G:SetTitle(I)
A.Text=tostring(I)end
function G:SetDescription(I)
B.Text,B.AutomaticSize,B.TextTruncate,B.Size=tostring(I or""),Enum.AutomaticSize.Y,Enum.TextTruncate.None,c(l,0)
E()end
function G:RemoveFooterButton(I)
H(I,function(J)
J.Button:Destroy()
aC(r,J)
F()end)end
function G:SetButtonDisabled(I,J)
H(I,function(K)
K.Look.Off=J
ac(K.Button:FindFirstChildOfClass"TextLabel",aa.Hover,{TextTransparency=J and.55 or 0})end)end
function G:SetButtonOrder(I,J)
H(I,function(K)
K.Order=J
F()end)end
local function I(J,K,L,M,N,O)
G:RemoveFooterButton(J)
local P=b.Answer(t and v.Inner or v,L,M)
ai(r,{Key=J,Order=K,Button=P,Look=M})
P.MouseButton1Click:Connect(function()
if M.Off then
return end
ar"Press"
if o.AutoDismiss~=false then
G:Dismiss()end
e:SafeCallback(N,G)end)
if O and O>0 then
G:SetButtonDisabled(J,true)
at(O,function()
if s then
G:SetButtonDisabled(J,false)end end)end
F()end
function G:AddFooterButton(J,K)
I(J,K.Order or 0,K.Title or J,b.Variant(K.Variant),K.Callback,K.WaitTime)end
if o.FooterButtons then
for J,K in pairs(o.FooterButtons)do
G:AddFooterButton(K.Id or J,K)end else
for J,K in ipairs(o.Buttons or q and not o.Func and{}or{"Cancel",{Text="OK",Func=o.Func,Primary=true}})do
if typeof(K)=="string"then
K={Text=K}end
I(J,J,K.Text or K[1]or"OK",{Risky=K.Risky,Main=K.Primary and not K.Risky},K.Func or K.Callback)end end
local J=C(cf(A.Text,15,l-y),cf(B.Text,13,l))
local K=p
if K then
m:PlacePopup(v,K,8,J)else
v.Position=c(af((m.Holder.Size.X.Offset-i)/2),D(J))
K=a("Frame",{Name="Middle",BackgroundTransparency=1,AnchorPoint=ab(.5,.5),Position=d(.5,0,0,v.Position.Y.Offset+J/2),Size=c(80,2)},m.Holder)end
t=aa.Pour(m,v,K,i,J,true)
for L,M in ipairs{A,B}do
M:GetPropertyChangedSignal"AbsoluteSize":Connect(E)end
local L=a("TextButton",{Name="Shade",BackgroundColor3=aq(),BackgroundTransparency=1,Size=ag(1,1),ZIndex=0},t.Shell)
al(L,e.CornerRadius)
ac(L,aa.Enter,{BackgroundTransparency=.55})
local M=o.Dismissable==false or o.OutsideClickDismiss==false
L.MouseButton1Click:Connect(function()
if not M then
G:Dismiss()end end)
ar(o.Risky and"Warning"or"Ask")
m:OpenPopup(t.Shell,function()
s,G.Destroyed=false,true
e.ActiveDialog=nil
if q then
e.Dialogues[q]=nil end
if K~=p then
at(aa.Move.Time,function()
K:Destroy()end)end
ac(L,aa.Exit,{BackgroundTransparency=1})
t.Close()end,M,u)
e.ActiveDialog=G
if q then
e.Dialogues[q]=G end
return G end
function n:AddDialog(o,p)
if not e.Toggled then
e:Toggle(true)end
if typeof(o)=="table"then
return m:Ask(o)end
return m:Ask(p or{},nil,o)end end end
do
local i,j,k=48,16,220
local l={FontFace=au,TextWrapped=true,TextTruncate=Enum.TextTruncate.None,AutomaticSize=Enum.AutomaticSize.Y,Size=ag(1,0)}
local m={Title="FishyUI",IconSize=c(30,30),LoadingIconTweenTime=1,CurrentStep=0,TotalSteps=10,ShowSidebar=false,AutoResizeHeight=false,AlwaysOnTop=true,WindowWidth=450,WindowHeight=275,ContentWidth=450,SidebarWidth=250,IsError=false,Destroyed=false}
function e:CreateLoading(n)
if self.ActiveLoading then
warn"[FishyUI] there is a loading screen already"
return self.ActiveLoading end
cY(self)
local o=aP(m,n)
o.BaseWindowHeight,o.WindowErrorHeight=o.WindowHeight,o.WindowHeight
local p={Info=o,Window={}}
local q,r,s,t=cZ(p,"Loading",b.Current.set.WindowCorner or self.CornerRadius,o.AlwaysOnTop)
o.ScreenGui=q
r.Position,r.Visible,t.Active,s.Scale=ag(.5,.5),true,true,.9
cw(p)
local function u(v,w,x)
return a("Frame",{Name=v,BackgroundTransparency=1,LayoutOrder=x,ZIndex=3},w)end
local function v(w,x,y,z)
local A=bT(x)
return A and e:CreateIcon(A,{AnchorPoint=ab(.5,.5),Position=ag(.5,.5),Size=y,ImageColor3=function()
return z or A.IconName and h.Accent or aq(1,1,1)end},false,w)end
local w,x=u("TopBar",t),j
w.Active=true
w.InputBegan:Connect(function(y)
if not aI(y)then
return end
local z,A=y.Position,r.Position
aL(y,function(B)
r.Position=A+c(B.X-z.X,B.Y-z.Y)end)end)
local y=v(w,o.Icon,o.IconSize)
if y then
local z=o.IconSize.X.Offset
y.Position,x=d(0,j+z/2,.5,0),j+z+10 end
f(ap(w,{Text=o.Title,TextSize=16,Position=c(x,0),Size=d(1,-x-j,1,0)}),{TextColor3="TextPrimary"})
f(a("Frame",{Position=d(0,j,1,0),Size=d(1,-j*2,0,1),BackgroundTransparency=.82},w),{BackgroundColor3="Rim"})
local function z(A,B,C)
local D=u("Page",t)
D.Position=c(j,A)
return D,aV(D,B),function(E,F,G,H)
return f(ap(D,aP(l,{LayoutOrder=E,TextSize=F,TextXAlignment=C,FontFace=H or au})),{TextColor3=G})end end
local A,B,C=z(i,12,an.Center)
B.VerticalAlignment=Enum.VerticalAlignment.Center
local D=u("IconHolder",A,1)
D.Size=c(64,64)
local E,F=C(2,16,"TextPrimary",bc),C(3,13,"TextSecondary")
E.Visible,F.Visible=false,false
local G,H=u("Steps",A,4),aE()
local I,J=b.Bar(G,1,"TextMuted",H),b.Bar(G,2,"Accent",H)
local K=C(5,12,"TextMuted")
local L,M,N=z(i+j,8,an.Left)
L.Visible=false
N(1,16,"Danger",bc).Text="Error"
local O,P=N(2,13,"TextSecondary"),u("Buttons",L,3)
P.Size,P.AutomaticSize=ag(1,0),Enum.AutomaticSize.Y
local Q
local function R()
if Q then
Q:Cancel()end
D:ClearAllChildren()
local S=o.LoadingIconColor
local T=v(D,o.LoadingIcon,ag(1,1),S)
if not T then
local U=a("Frame",{BackgroundTransparency=1,Position=c(10,10),Size=c(44,44)},D)
a("UICorner",{CornerRadius=am(.5,0)},U)
T=a("UIGradient",{Transparency=aO(0,0,.35,.1,.8,.85,1,.9)},f(a("UIStroke",{Thickness=4},U),{Color=function()
return S or h.Accent end}))end
local U=o.LoadingIconTweenTime
Q=U>0 and ac(T,TweenInfo.new(U,Enum.EasingStyle.Linear,Enum.EasingDirection.Out,-1),{Rotation=360})end
b.Setters(o,{"LoadingIcon","LoadingIconColor","LoadingIconTweenTime"},R)
R()
local S=u("SideBar",t)
S.Visible=false
local T=a("Frame",{Position=c(0,8),Size=d(1,-8,1,-16)},S)
bM(T,10)
local U=f(a("ScrollingFrame",{BackgroundTransparency=1,Size=ag(1,1),CanvasSize=d(),AutomaticCanvasSize=Enum.AutomaticSize.Y,ScrollBarThickness=2},T),{ScrollBarImageColor3="Rim"})
local V=am(0,12)
a("UIPadding",{PaddingTop=V,PaddingBottom=V,PaddingLeft=V,PaddingRight=V},U)
aV(U,g.ElementGap)
local W=bA(p)
local X,Y=W.Scope,a4(p,W)
function W.Attach()end
Y.Frame,Y.Container,Y.BoxHolder,Y.Tab,o.Sidebar=U,U,U,Y,Y
Y.Elements,Y.DependencyBoxes,Y.DependencyGroupboxes,Y.Tabboxes={},{},{},{}
function Y:Resize()end
local function Z()
o.CurrentStep=ae(o.CurrentStep,0,o.TotalSteps)
local _=G.Size.X.Offset//a3
I(0,_,_,_*a3,.78)
J(0,af(_*o.CurrentStep/ad(1,o.TotalSteps)+.5),_,_*a3,0)
K.Text=string.format("%d/%d",o.CurrentStep,o.TotalSteps)end
b.Setters(o,{"CurrentStep","TotalSteps"},Z)
local function _(dg)
return dg.AbsoluteContentSize.Y/s.Scale end
function o:UpdateLayout()
if o.Destroyed then
return end
local dg=o.ShowSidebar
local dh=dg and o.ContentWidth or o.WindowWidth
local di=dh-j*2
w.Size,L.Size=c(dh,i),c(di,0)
if o.IsError then
o:RecalculateErrorHeight()end
local dj=o.IsError and o.WindowErrorHeight or o.WindowHeight
A.Size=c(di,dj-i)
G.Size=c(ae(di*.7//a3,1,aU)*a3,4)
Z()
local dk,dl=bh(),ab(dh,dj)
if e.IsMobile and dk.X<dk.Y then
S.Position,S.Size=c(8,dj),c(dh-8,k)
if dg then
dl+=ab(0,k)end else
S.Position,S.Size=c(dh,0),c(o.SidebarWidth,dj)
if dg then
dl+=ab(o.SidebarWidth,0)end end
ac(s,aa.Move,{Scale=ah(e.IsMobile and.8 or 1,dk.X*g.ViewportFill/dl.X,dk.Y*g.ViewportFill/dl.Y)*b.ScaleFor(dl.X,dl.Y)})
ac(r,r.Size.X.Offset>0 and aa.Move or aa.Now,{Size=c(dl.X,dl.Y)})
if dg==not X.hidden then
return end
X.hidden=not dg
if dg then
S.Visible=true
W:Schedule()
cd(X)
W:CatchUp()else
at(aa.Move.Time,function()
S.Visible=not X.hidden end)end end
b.Setters(o,{"WindowHeight","WindowWidth","ContentWidth","SidebarWidth"},o.UpdateLayout)
function o:RecalculateLoadingHeight()
if o.AutoResizeHeight then
o.WindowHeight=ad(o.BaseWindowHeight,i+j*3+_(B))end end
function o:RecalculateErrorHeight()
o.WindowErrorHeight=i+j*2+_(M)end
local function dg(dh,di)
dh.Text,dh.Visible=di,di~=""
o:RecalculateLoadingHeight()
o:UpdateLayout()end
function o:SetMessage(dh)
dg(E,dh)end
function o:SetDescription(dh)
dg(F,dh)end
function o:ShowSidebarPage(dh)
o.ShowSidebar=dh
o:UpdateLayout()end
function o:SetErrorMessage(dh)
dg(O,dh)end
function o:ShowErrorPage(dh)
o.IsError,A.Visible,L.Visible=dh,not dh,dh
o:ShowSidebarPage(o.ShowSidebar and not dh)end
function o:SetErrorButtons(dh)
P:ClearAllChildren()
a("UIListLayout",{FillDirection=Enum.FillDirection.Horizontal,HorizontalAlignment=Enum.HorizontalAlignment.Right,Padding=am(0,8),Wraps=true},P)
for di,dj in pairs(dh)do
local dk=tostring(dj.Title or di)
local dl=b.Answer(P,dk,b.Variant(dj.Variant))
dl.Size=c(az(dk,13,Enum.Font.GothamBold)+30,30)
dl.MouseButton1Click:Connect(function()
ar"Press"
e:SafeCallback(dj.Callback,o)end)end
o:UpdateLayout()end
function o:Destroy()
if o.Destroyed then
return end
o.Destroyed,e.ActiveLoading=true,nil
p:ClosePopup()
if Q then
Q:Cancel()end
q:Destroy()
table.remove(bf,table.find(bf,X))
task.defer(cD)
if not e.Toggled then
e:Toggle(true)end end
function o:Continue()
o:Destroy()end
if self.Toggled then
self:Toggle(false)end
self.ActiveLoading=o
bH(q)
o:UpdateLayout()
q:GetPropertyChangedSignal"AbsoluteSize":Connect(o.UpdateLayout)
return o end end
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
bH(m)end
e:GiveSignal{Disconnect=function()
m:Destroy()end}end
return m end
local function n()
return true end
setmetatable(e,{__index=function(o,p)
if typeof(p)~="string"then
return end
local q=rawget(e,"Window")
if p=="Floats"or p=="Overlay"then
return i()end
if p=="ActiveTab"then
return q and q.ActiveTab end
if p=="IsLightTheme"then
return bw()>.5 end
if p:find"%l+Info$"then
return aa.Move end
return(p:find"Cursor"or p:find"^Update")and n or nil end})
e.Cursor=setmetatable({},{__index=function()
return n end})
e.Tabs={}
function e:AddToRegistry(o,p)
bE(o)
self.Registry[o]=p end
function e:RemoveFromRegistry(o)
bE(o)end
function e:UpdateColorsUsingRegistry()
local o,p=self.Scheme,{}
for q,r in pairs(o)do
if(b.Synced[q]or r)~=r then
p[q]=r end end
if p.Font then
self:SetFont(p.Font)end
if not next(p)then
return bg()end
local q,r=p.AccentColor,p.BackgroundColor
p.Accent=q and q:Lerp(aq(1,1,1),.2)
if r then
p.DarkColor=p.DarkColor or r:Lerp(aq(),.2)end
self:ApplyScheme(p,true)
bu()end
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
return aq(ae(o.R+p,0,1),ae(o.G+p,0,1),ae(o.B+p,0,1))end
function e:GetLighterColor(o)
local p,q,r=o:ToHSV()
return Color3.fromHSV(p,ad(0,q-.1),ah(1,r+.1))end
function e:GetDarkerColor(o)
return o:Lerp(aq(),.5)end
function e:GetKeyString(o)
return o.EnumType==Enum.KeyCode and o.Value>33 and o.Value<127 and string.char(o.Value)or o.Name end
function e:GetTextBounds(o,p,q,r)
local s=self.DPIScale
local t=bW:GetTextBoundsAsync(a("GetTextBoundsParams",{Text=o,RichText=true,Font=p,Size=q*s,Width=r and r*s or bh().X-32}))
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
return bT(o)end
e.GetCustomIcon=e.GetIcon
e.ApplyLucideIcon=e.ApplyIcon
function e:MakeLine(o,p)
return f(a("Frame",aP({BackgroundTransparency=.8,ZIndex=o.ZIndex},p),o),{BackgroundColor3="Rim"})end
function e:AddOutline(o)
local p=f(ao.Border(o),{Color="Rim",Transparency=bj})
return p,p end
function e:MakeOutline(o,p,q)
local r=a("Frame",{BackgroundTransparency=1,Size=ag(1,1),ZIndex=q or 1},o)
al(r,p or 0)
self:AddOutline(r)
return r,r end
function j(o)
local p,q=o:FindFirstAncestorWhichIsA"LayerCollector",o.Position
local r=p.AbsolutePosition-o.AbsolutePosition
local s=r+(p.AbsoluteSize.X>0 and p.AbsoluteSize or bh())-o.AbsoluteSize
return function(t)
o.Position=q+c(ad(r.X,ah(t.X,s.X)),ad(r.Y,ah(t.Y,s.Y)))end end
function k(o,p)
e:GiveSignal(o.InputBegan:Connect(function(q)
local r=aI(q)and p()
if not r then
return end
local s,t=q.Position,false
aL(q,function(u)
local v=u-s
t=t or v.Magnitude>g.TapSlop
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
local s,t=bU(q,function()
return r.Disabled and p or not r.Disabled and o end)
r.Signals={self:GiveSignal(s),self:GiveSignal(t)}
function r:Destroy()
s:Disconnect()
t:Disconnect()
if e.Window then
e.Window._W:HideTooltip(q)end end
return r end
function l(o)
al(o,10)
return e:AddOutline(f(o,{BackgroundColor3=function()
return a6(.5)end})),bJ(o,10,.8,1)end end
do
local m=14
local n=e.DraggableElements
local function o(p,q)
p.Active=true
p.Parent=i()
if not q then
e.Scales[p]=a("UIScale",{Scale=b.ScaleFor(200,40)},p)end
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
ai(n,p)end
local p={}
p.__index=p
function p:_fit()
local q,r,s=self._ui,self.IconImage,self._size
local t,u=q.Text:gsub("<.->",""):gsub("\n","\n")
local v=t==""and r
local w,x=r and not v and s+6 or 0,if v then.5 elseif tostring(self._side):lower()=="right"then 1 else 0
local y=v and c(s+12,s+12)or c(ah(az(t,14,Enum.Font.GothamBold)+m*2+w,bh().X-12),math.ceil(18+(14+u*17)*aS()))
q.TextXAlignment=an[w==0 and"Center"or x==0 and"Right"or"Left"]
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
self.IconImage=aB(self._ui,q,nil,16,2)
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
local v,w=l(aY(f(u,{FontFace=a_.Bold.FontFace,TextColor3="TextPrimary"})))
a("UIPadding",{PaddingLeft=am(0,m),PaddingRight=am(0,m)},u)
w.Position,w.Size=c(-m,0),d(1,m*2,1,0)
local x=setmetatable({Connections={},Destroyed=false,_ui=u,_side=s.IconPosition,_size=s.IconSize or t},p)
x[r:sub(5)]=u
x:SetIcon(s.Icon)
local function y()
x:_fit()end
ao.Bind(u,y)
u:GetPropertyChangedSignal"Text":Connect(y)
local z
k(u,function()
z=false
local A=j(u)
return not s.ExcludeDragging and function(B)
z=true
A(B)end end)
if r=="TextButton"then
u.MouseEnter:Connect(function()
ac(v,aa.Hover,{Transparency=0})
ar"Hover"end)
u.MouseLeave:Connect(function()
ac(v,aa.Leave,{Transparency=bj()})end)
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
local t=f(ap(s,{Text=r,Size=d(1,0,0,34),Active=true}),{TextColor3="TextPrimary"})
local u=a("Frame",{Name="Container",BackgroundTransparency=1,AutomaticSize=Enum.AutomaticSize.XY,Position=c(0,35),Size=ag(1,0)},s)
aV(u,7)
local v=am(0,7)
a("UIPadding",{PaddingTop=v,PaddingBottom=v,PaddingLeft=v,PaddingRight=v},u)
self:MakeDraggable(s,t,true)
o(s)
return s,u,t,self:MakeLine(s,{Position=c(0,34),Size=d(1,0,0,1)}),a("UIPadding",{PaddingLeft=am(0,m)},t)end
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
aF.Release()end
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
h[p]=q end
bg(k)
bu()
self:UpdateKeybindFrame()
local p=self.Window and self.Window._W
if p and p.Customizing then
p.Customizing.Refresh()end end
if b6()then
l=true end
local p=self.Window
local q=p and p._W
if l then
ao.Apply()end
if q and l then
p:SetCornerRadius(i.set.WindowCorner or q.Info.OwnCornerRadius)end
if j and j>0 then
local r,s,t={},0,0
for u in pairs(m)do
r[u]=h[u]end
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
local w=q and q.Holder.Visible and cF(p)
self.ThemeMorph=bb.Heartbeat:Connect(function(x)
s+=x
if s>=j then
self.ThemeMorph:Disconnect()
self.ThemeMorph=nil
return o()end
if s-t<1/61 then
return end
t=s
local y=cx:GetValue(s/j,Enum.EasingStyle.Quint,Enum.EasingDirection.Out)
for z,A in pairs(m)do
local B=r[z]
if typeof(B)=="number"then
h[z]=B+(A-B)*y elseif B then
h[z]=B:Lerp(A,y)end end
for z,A in pairs(v)do
local B={}
for C=0,4 do
local D=C/4
B[C+1]=ColorSequenceKeypoint.new(D,b.Sample(A.a.Stops,D):Lerp(b.Sample(A.b.Stops,D),y))end
b.Painted[z]={Sequence=ColorSequence.new(B),Color=A.b.Color,Stops=A.b.Stops,Angle=A.a.Angle+(A.b.Angle-A.a.Angle)*y}end
bg(true,not(q and q.Holder.Visible),w and w())end)else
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
if not j and not rawget(aK,i)then
return i==b.DEFAULT_NAME end
if not self:_mayRestyle()then
return true end
local k=j and b.Copy(j.look)or{base=i,paint={},set={}}
k.name,k.mine=i,j~=nil
self.AccentGradient=nil
self:_showLook(k,cy)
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
ai(j,{color=l.Value,position=l.Time})end end
b.Current.paint.Accent=j and{stops=j,angle=0}or nil
local k,l=b.Resolve(b.Current)
b.Painted=l
h.Accent,h.AccentDeep=k.Accent,k.AccentDeep
bg(true)
bu()
local m=self.Window and self.Window._W
if m and m.Customizing then
m.Customizing.Refresh()end end
function e:FactoryReset()
dc()
cq()
self.AccentGradient=nil
self:_showLook({base=b.START,paint={},set={}},cy)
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
local o=h[n]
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
l.Deep=m and l.PaneMid:Lerp(aq(),.62)or aq(1,1,1)
l.CardFill=i.CardFill or(m and.5 or.64)
l.Ink=(l.PaneBottom or h.PaneBottom):Lerp(aq(),m and.3 or.8)end
if i.PaneTransparency and not i.WindowClear then
l.WindowClear,l.PopupClear=ah(i.PaneTransparency*.5,.16),0 end
self:_showLook(k,nil,j)
if self.PlayerActed and not j then
b.Save()end
return true end
function e:GetScheme()
local i={}
for j,k in pairs(h)do
i[j]=k end
return i end
function e:SetDPIScale(i)
self.DPIScale=(tonumber(tostring(i):match"[%d.]+")or 100)/100
for j,k in pairs(self.Scales)do
k.Scale=b.ScaleFor(200,40)end
if self.Window then
self.Window:_rescale()
self.Window._W.OnViewportChanged()end
if self.ActiveLoading then
self.ActiveLoading:UpdateLayout()end
self:SetNotifySide(self.NotifySide)
self:UpdateKeybindFrame()end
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
aF.Stop()
for i in pairs(table.clone(b3))do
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
table.clear(a9)
table.clear(ba)
if aR then
pcall(function()
aR:Destroy()end)end
if bB then
pcall(function()
bB:Destroy()end)end
for i,j in pairs(bS)do
pcall(function()
j:Destroy()end)
bS[i]=nil end
table.clear(self.Registry)
table.clear(bs)
table.clear(b1)
table.clear(bf)
table.clear(bt.Members)
table.clear(ao.Bound)
table.clear(be)
table.clear(ay.New)
table.clear(ay.Lists)end
((typeof(getgenv)=="function"and getgenv())or _G).Library=e
return e end
