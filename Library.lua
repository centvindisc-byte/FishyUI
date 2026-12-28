-- Generated from src/ by tools/build.sh: edit src/, not this. To write a script with it, read API.md instead.
--[[
    FishyUI — liquid glass UI library by Fishy Studios
    Drop-in API replacement for deividcomsono/Obsidian

    Target : Roblox client, Luau, any executor. Also previews in Studio edit mode.
    Load   : loadstring(game:HttpGet("https://raw.githubusercontent.com/centvindisc-byte/FishyUI/main/Library.lua"))()
]]
local d,b,ag,ao,ab,aq,ad,aj,ae,af,ah,ai,am,as=UDim2.new,UDim2.fromOffset,UDim2.fromScale,UDim.new,Vector2.new,Color3.new,math.max,math.min,math.clamp,math.floor,math.abs,table.insert,Enum.TextXAlignment,task.delay
local function aI(i)
local j=game:GetService(i)
return typeof(cloneref)=="function"and cloneref(j)or j end
local bs=aI"GuiService"
local bI=aI"HttpService"
local aU=aI"Players"
local a7=aI"RunService"
local b1=aI"TextService"
local cs=aI"TweenService"
local aF=aI"UserInputService"
local bt=aI"Workspace"
local function aN(...)
local i,j={},{...}
for k=1,#j,2 do
ai(i,NumberSequenceKeypoint.new(j[k],j[k+1]))end
return NumberSequence.new(i)end
local bj=Font.fromEnum(Enum.Font.GothamBold)
local at=Font.new(bj.Family,Enum.FontWeight.Medium)
local bJ=Font.fromEnum(Enum.Font.RobotoMono)
local aw={Bold=bj,Medium=at,Mono=bJ,Room=1}
local aJ={Dusk={"323337 292A2E 232427 B2B5C0 AAADB8 8C8F9A D6D9E4 0E0E11 9DB3E0 7B93C8 F4F5F9 A8ABB6 060609 F1F2F6 BABDC7 9497A2","0.04 0.88 0.72 0.97 0.94 0.62 0.62",Deep="191A1D",CardFill=.66,Calm=.6},Slate={"242933 1A1E26 14171E 96A4BC 92A0B8 74829C C8D6EE 06080C 86AAD2 6A8FBB F2F6FB 98A4B8 020408 EEF2F8 B0BACA 8893A6","0.04 0.88 0.72 0.97 0.94 0.62 0.62",Deep="0F1218",CardFill=.66,Calm=.6},Sand={"353332 2A2827 222120 BEB8B0 B6B0A8 98928A E6DFD6 100F0E D6BA96 BFA079 FAF7F3 B4AEA6 080706 F5F3F0 C5C0B9 A09A92","0.04 0.88 0.72 0.97 0.94 0.62 0.62",Deep="1B1A19",CardFill=.66,Calm=.6},Amethyst={"261642 0F091B 07030F E2D2FF E8E0FF C0A6F8 DECEFF 000000 CD91FF 9D5BFF FFFFFF B2A0CD 030108 F8F6FD C0B7D8 968BB4","0.3 0.66 0.5 0.9 0.94 0.72 0.55"},Glacier={"183250 0A1526 040712 CEEAFF DEF0FF 94C6F4 C8E6FF 000814 7CD0FF 3E96EE FFFFFF 9AB8D2 01040A F4FAFF B4CCE2 809AB4","0.44 0.46 0.34 0.82 0.93 0.66 0.62"},Sakura={"4E1E38 1C0A18 0B040C FFD8EA FFE4F0 F6A2CC FFD2E6 0A0006 FF8EC2 E85298 FFFFFF D6AAC0 080206 FFF7FB E6C0D2 B28A9E","0.3 0.62 0.48 0.9 0.94 0.72 0.55"},Aurora={"10423E 091822 0D0618 C6FFEC D6FFF2 96CEEE BEFAE4 000808 62F2C2 26C696 FFFFFF 9ACEC0 010606 F2FFFA B0DED0 7CAA9E","0.3 0.6 0.45 0.88 0.94 0.72 0.55"},Onyx={"24221F 131211 0A0A09 96886E D2C4AA 968468 ECD4A4 000000 EAC278 C69646 FCF6EA ACA292 000000 F6F1E8 C0B7A8 8A8276","0.04 0.9 0.7 1 0.95 0.6 0.35"},Frost={"FCFDFF EAEFF8 D6DEEE A0AECC FFFFFF CED8EC 2E4074 2E4074 4070F0 2852D6 FFFFFF 606A84 1E2848 161A28 465068 7A8498","0.16 0.3 0.42 0.78 0.95 0.93 0.72"},Neon={"240836 0D0419 04020C FF54CC FF8CDE 5CDEFF FF7ADE 000000 48ECFF FF48C0 FFFFFF CC98E0 961496 FFF4FC DEB6E8 A27AB2","0.2 0.42 0.08 1 0.95 0.58 0.62"},Ember={"522610 1F0E08 0C0604 FFD6B2 FFE4CC F0A064 FFD0A2 080200 FF9E4A E86A28 FFFAF4 D6B092 0A0402 FFF8F0 E8C4A8 B08A6E","0.28 0.62 0.5 0.88 0.94 0.72 0.55"},Midnight={"08080A 030304 000000 484854 787882 50505A FFFFFF FFFFFF 8EA2FF 6270F2 F2F2F8 8E8E98 000000 EEEEF4 A2A2AC 666670","0.02 1 0.25 1 0.965 0.95 0.3"},Smoke={"303036 151518 08080A ECECF2 F0F0F6 B2B2BE F0F0F8 000000 EEEEF6 AAAAB8 1C1C20 AAAAB2 000000 F8F8FA C0C0C6 8C8C94","0.34 0.6 0.55 0.88 0.94 0.72 0.55"}}
for i,j in pairs(aJ)do
local k={"PaneTop PaneMid PaneBottom Rim EdgeMid EdgeLow LensTint Field Accent AccentDeep Knob Glyph Shadow TextPrimary TextSecondary TextMuted","PaneTransparency EdgeTransparency BorderTransparency SheenTransparency CardTransparency FieldTransparency ShadowTransparency"}
local l={Deep=j.Deep and Color3.fromHex(j.Deep),CardFill=j.CardFill,Calm=j.Calm}
for m,n in ipairs(k)do
local o=j[m]:gmatch"%S+"
for p in n:gmatch"%S+"do
l[p]=if m==1 then Color3.fromHex(o())else tonumber(o())end end
aJ[i]=l end
for i,j in pairs(aJ)do
local k=j.PaneMid.G<.5
local l,m=j.TextSecondary,j.TextMuted
j.TextSecondary=l:Lerp(j.TextPrimary,j.Calm and.3 or k and.6 or.25)
j.TextMuted=if j.Calm then m:Lerp(l,.4)elseif k then l:Lerp(j.TextPrimary,.42)else m:Lerp(j.TextPrimary,.5)
j.Warning,j.Danger,j.Success=Color3.fromRGB(255,198,112),Color3.fromRGB(255,112,132),Color3.fromRGB(110,232,160)
j.Deep=j.Deep or k and j.PaneMid:Lerp(aq(),.62)or aq(1,1,1)
j.Ink=j.PaneBottom:Lerp(aq(),k and.3 or.8)
j.WindowClear=aj(j.PaneTransparency*.5,.16)
j.CardFill=j.CardFill or(k and.5 or.64)
j.Calm=j.Calm or 0
j.PopupClear=0 end
local e=table.clone(aJ.Dusk)
local aK="FishyUI"
local bK=aK.."/theme.txt"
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
return(ad(k,l)+.05)/(aj(k,l)+.05)end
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
ai(j,ColorSequenceKeypoint.new(n,m.color))
k=n end end
ai(j,ColorSequenceKeypoint.new(1,i[#i].color))
return ColorSequence.new(j)end
function c.Readable(i,j,k,l)
local m=c.Luminance(j)>.4 and aq()or aq(1,1,1)
for n=1,40 do
if c.Contrast(k:Lerp(i,l),j)>=c.READABLE then
break end
i=i:Lerp(m,.06)end
return i end
function c.Resolve(i)
local j=table.clone(aJ[i.base]or aJ.Amethyst)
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
local u=aj(1,t*2)
local function v(w,x)
return Color3.fromHSV(s,w*u,x)end
local w=.3*r.R+.59*r.G+.11*r.B<.6
if w then
local x,y=1,0
for z=0,4 do
local A=c.Sample(q,z/4)
local B=.3*A.R+.59*A.G+.11*A.B
x,y=aj(x,B),y+B/5 end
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
local v=m.Clear and not q and aj(m.Clear/100,.15)or 0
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
if aj(c.Contrast(j[A],y),c.Contrast(j[A],C))>=c.READABLE then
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
ai(j,n)end end
local k={}
for l,m in pairs(i.set)do
ai(k,"s"..c.Settings[l][3]..string.format("%d",af(m+.5)))end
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
if m=="b"and rawget(aJ,n)then
j.base=n elseif m=="p"then
local o,p,q=n:match"^(%d%d?)_(%d%d?%d?)_(%x+)$"
local r=o and c.Parts[tonumber(o)]
if r and#q%8==0 then
local s={}
for t=1,aj(#q/8,r.Fill and c.MAX_STOPS or 1)do
local u=(t-1)*8
ai(s,{color=k(q:sub(u+1,u+6)),position=ae(tonumber(q:sub(u+7,u+8),16)/100,0,1)})end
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
while j==c.DEFAULT_NAME or rawget(aJ,j)or c.Find(j)do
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
writefile(c.FILE,bI:JSONEncode{version=2,current=c.Encode(c.Current),mine=c.Current.mine==true,saved=i})end)end
function c.Load()
if typeof(readfile)~="function"or typeof(isfile)~="function"then
return nil end
local i
pcall(function()
if isfile(c.FILE)then
local j=bI:JSONDecode(readfile(c.FILE))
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
ai(c.Saved,{name=n,look=m})end end elseif isfile(bK)then
local j=readfile(bK)
if j~="Amethyst"and rawget(aJ,j)then
i={base=j,paint={},set={}}end end end)
return i end
local bL={c.DEFAULT_NAME}
function c.Find(i)
for j,k in ipairs(c.Saved)do
if k.name==i then
return k,j end end
return nil end
function c.Relist()
table.clear(bL)
ai(bL,c.DEFAULT_NAME)
for i,j in ipairs(c.Saved)do
ai(bL,j.name)end end
setmetatable(aJ,{__index=function(i,j)
if j==c.DEFAULT_NAME then
return e end
local k=c.Find(j)
return k and(c.Resolve(k.look))or nil end})
local function aB()
local i=e.Accent
local j=.3*i.R+.59*i.G+.11*i.B>.55
return j and e.Ink or aq(1,1,1)end
local function b2()
if c.Painted.Window then
return c.Painted.Window.Sequence end
local i=e.LensTint
local j=aq(i.R*.6,i.G*.6,i.B*.6)
local k=if e.PaneMid.G<.5 then aj(e.PaneTransparency,.3)*.9 else 0
return ColorSequence.new{ColorSequenceKeypoint.new(.0,e.PaneTop:Lerp(j,k)),ColorSequenceKeypoint.new(.5,e.PaneMid:Lerp(j,k)),ColorSequenceKeypoint.new(1.0,e.PaneBottom:Lerp(j,k))}end
local function cU()
return ColorSequence.new{ColorSequenceKeypoint.new(.00,c.Current.paint.Edge and e.EdgeMid or aq(1,1,1)),ColorSequenceKeypoint.new(.40,e.EdgeMid),ColorSequenceKeypoint.new(1.00,e.EdgeLow)}end
local function cu()
local i=e.SheenTransparency
return aN(0,i,.55,i+(1-i)*.65,1,1)end
local cv={GlassEdge="rbxassetid://108437916503362",GlassGlow="rbxassetid://99623734860368",Spark="rbxassetid://86707188750389"}
local function a8(i,j)
return TweenInfo.new(i,Enum.EasingStyle[j],Enum.EasingDirection.Out)end
local h={Now=a8(0,"Quad"),Press=a8(.1,"Quad"),Hover=a8(.18,"Quart"),Leave=a8(.32,"Quart"),Enter=a8(.26,"Quint"),Exit=a8(.16,"Quad"),Move=a8(.4,"Quint")}
local aa={ViewportFill=.94,MinWindow=ab(600,400),FooterHeight=28,ResizeGrip=18,HeaderButton=32,HeaderButtons=3,SliceBaseRadius=18,GlowRingInset=28,SidebarWidth=208,SidebarInset=12,BrandHeight=56,TabHeight=38,TabGap=4,TabRadius=10,IconX=12,IconSize=16,SubHeight=28,DrawerPadTop=2,DrawerPadBottom=6,BeadHeight=24,DragHold=.22,DragSlop=8,LiftScale=1.03,PageHeaderHeight=60,PagePadding=14,ColumnGap=12,CardPadding=12,CardRadius=12,ElementGap=8,Grip=72,TapSlop=6,PingGood=100,PingFair=200}
aa.RailX=aa.IconX+aa.IconSize/2
aa.SubLabelX=aa.RailX+14
aa.HeaderReserve=14+aa.HeaderButtons*aa.HeaderButton+14
local au={Quick=900,Move=420,Glide=150,Give=.9}
local bM={TabLens={Height=aa.TabHeight,MaxStretch=22,StretchPerSpeed=.045,Squash=5,PressX=4,PressY=2,FlareRest=.62,FlarePeak=.24},Bead={Height=aa.BeadHeight,MaxStretch=9,StretchPerSpeed=.035,Squash=1,PressX=0,PressY=0},Slot={Height=aa.TabHeight,MaxStretch=12,StretchPerSpeed=.04,Squash=3,PressX=0,PressY=0},ListLens={Height=28,MaxStretch=10,StretchPerSpeed=.03,Squash=3,PressX=0,PressY=0}}
local g={LocalPlayer=aU.LocalPlayer,IsMobile=aF.TouchEnabled and not aF.KeyboardEnabled,ScreenGui=nil,Window=nil,KeybindFrame=nil,Toggled=false,Unloaded=false,Options={},Toggles={},Labels={},Buttons={},DependencyBoxes={},Signals={},UnloadSignals={},Icons={},Themes=aJ,ThemeOrder=bL,Theme=c.DEFAULT_NAME,StartTheme=c.START,Language="en",FontFamily="Gotham",AccentGradient=nil,Registry={},ActivityLog={},ActivityListeners={},CornerRadius=14,DPIScale=1,NotifySide="Right",ShowCustomCursor=true,Cursor="Default",CursorStyles={"Default"},ForceCheckbox=false,ShowToggleFrameInKeybinds=true,ToggleKeybind=Enum.KeyCode.RightControl,Scheme={BackgroundColor=e.PaneMid,MainColor=e.PaneTop,AccentColor=e.AccentDeep,OutlineColor=e.PaneTop,FontColor=e.TextPrimary,RedColor=e.Danger,DarkColor=e.PaneBottom,WhiteColor=aq(1,1,1),Font=bj}}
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
return a("UICorner",{CornerRadius=ao(0,j)},i)end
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
o.CornerRadius=ao(0,af(j*an.Get(k,l)/l+.5))end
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
local a9={}
local function aS()
return an.Get("TextSize",100)/100 end
local function aV(i)
local j=i.TextSize
a9[i]=j
if aS()~=1 then
i.TextSize=j*aS()end
return i end
function an.Apply()
local i=aS()
for j,k in pairs(a9)do
if j.Parent==nil then
a9[j]=nil else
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
local bk={}
local a0=nil
local bN={}
local bl={Members={}}
local bO={bl}
local function cV(i)
local j={hidden=i,stale=false,Members={}}
ai(bO,j)
return j end
local function cy(i)
local j=bN[i]or bl
j.Members[i],bN[i],bk[i],g.Registry[i]=nil,nil,nil,nil end
setmetatable(g.Registry,{__newindex=function(i,j,k)
rawset(i,j,k)
bl.Members[j]=k end})
local b4,b5=0,false
local function cW()
local i=g.Registry
for j in pairs(i)do
if j.Parent==nil then
cy(j)end end
for j in pairs(an.Bound)do
if j.Parent==nil then
an.Bound[j]=nil end end
for j in pairs(a9)do
if j.Parent==nil then
a9[j]=nil end end end
local function f(i,j)
local k=g.Registry[i]
local l=bk[i]
if not k then
k={}
rawset(g.Registry,i,k)
bN[i]=a0
local m=a0 or bl
m.Members[i]=k
b4+=1
if b4>=1000 and not b5 then
b5=true
task.defer(function()
b5,b4=false,0
if not g.Unloaded then
cW()end end)end end
if not l then
l={}
bk[i]=l end
for m,n in pairs(j)do
local o=b3(n)
k[m]=n
l[m]=o
i[m]=o end
return i end
local function cz(i,j,k)
if not k and i.Parent==nil then
return cy(i)end
local l=bk[i]
if not l then
l={}
bk[i]=l end
for m,n in pairs(j)do
local o=b3(n)
if l[m]~=o or not(k or m=="Rotation")then
l[m]=o
i[m]=o end end end
local function bu(i,j,k)
for l,m in ipairs(bO)do
if m.hidden or(j and m~=bl)then
m.stale=true else
for n,o in pairs(m.Members)do
if not(k and k[n])then
cz(n,o,i)end end end end end
local function cA(i)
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
local function cB(i)
if not i.stale then
return end
i.stale=false
for j,k in pairs(i.Members)do
cz(j,k,false)end end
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
local function a1()
local i=c.Painted.Accent
return i and i.Sequence or ColorSequence.new(e.AccentDeep,e.Accent)end
local function cC()
local i=c.Painted.Toggles
return i and i.Sequence or a1()end
local function cX()
local i=c.Painted.Sliders
return i and i.Sequence or a1()end
local b6=ColorSequence.new(aq(1,1,1))
local function aW(i,j,k)
return{Color=function()
local l=c.Painted[i]
if l then
return l.Sequence end
return k and k()or b6 end,Rotation=function()
local l=c.Painted[i]
return l and l.Angle or j end}end
function g:Log(i)
ai(self.ActivityLog,1,{time=os.date"%H:%M:%S",title=tostring(i)})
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
local aX={Bold={FontFace=function()
return aw.Bold end},Medium={FontFace=function()
return aw.Medium end},Mono={FontFace=function()
return aw.Mono end}}
local ap
do
local i={BackgroundTransparency=1,TextSize=14,TextXAlignment=am.Left,TextTruncate=Enum.TextTruncate.AtEnd}
function ap(j,k,l)
local m=Instance.new"TextLabel"
for n,o in pairs(i)do
if k[n]==nil then
m[n]=o end end
for n,o in pairs(k)do
if n~="FontFace"then
m[n]=o end end
local n=k.FontFace
f(m,aX[if n==bJ then"Mono"elseif n==at then"Medium"else"Bold"])
if not l then
aV(m)end
m.Parent=j
return m end end
local function aC(i,j,k)
local l=b1:GetTextSize(i,j,k,ab(4000,200)).X
return math.ceil(l*aS()*aw.Room)end
local function bv(i,j)
local k={}
for l,m in pairs(i)do
k[l]=m end
for l,m in pairs(j or{})do
k[l]=m end
return k end
local bw,bx
local function aY()
if bw then
return bw end
local i=g.ScreenGui
local j=i and i.Parent and i.AbsoluteSize
if j and j.X>0 then
bw=j
return j end
local k=bt.CurrentCamera
return k and k.ViewportSize or ab(1280,720)end
local function cD()
local i=g.ScreenGui
if not(i and i.Parent)then
return bs:GetGuiInset().Y end
bx=bx or ad(0,-i.AbsolutePosition.Y)
return bx end
local function cE()
local i=bt.CurrentCamera
return i and i.ViewportSize or ab(1280,720)end
local function bP(i)
if typeof(i)=="number"then
return"rbxassetid://"..i end
if typeof(i)=="string"then
if i:match"^rbx"or i:match"^https?://"then
return i end
if tonumber(i)then
return"rbxassetid://"..i end
return g.Icons[i]end
return nil end
local function cY(i)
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
local b8
do
local i={LeftShift="LShift",RightShift="RShift",LeftControl="LCtrl",RightControl="RCtrl",LeftAlt="LAlt",RightAlt="RAlt",LeftSuper="LCmd",RightSuper="RCmd",Return="Enter",Backspace="Back",CapsLock="Caps",Escape="Esc",PageUp="PgUp",PageDown="PgDn",MB1="MB1",MB2="MB2",MB3="MB3",Zero="0",One="1",Two="2",Three="3",Four="4",Five="5",Six="6",Seven="7",Eight="8",Nine="9"}
function b8(j)
if not j or j==""or j=="None"then
return"None"end
return i[j]or j end end
local function aL(i)
return i.UserInputType==Enum.UserInputType.MouseButton1 or i.UserInputType==Enum.UserInputType.Touch end
local bQ={}
local function aO(i,j,k)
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
local function bR(i,j,k,l,m)
m=m or 0
i.InputBegan:Connect(function(n)
if not aL(n)then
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
return aI"Stats".Network.ServerStatsItem["Data Ping"]:GetValue()end)
if i and typeof(j)=="number"and j>0 then
return j end
local k=aU.LocalPlayer
if k then
local l,m=pcall(k.GetNetworkPing,k)
if l and typeof(m)=="number"and m>0 then
return m*1000 end end
return nil end
local function b9(i)
local j={}
if a7:IsStudio()and not a7:IsRunning()then
ai(j,aI"StarterGui")else
if typeof(gethui)=="function"then
local k,l=pcall(gethui)
if k and typeof(l)=="Instance"then
ai(j,l)end end
ai(j,aI"CoreGui")
if aU.LocalPlayer then
ai(j,aU.LocalPlayer:WaitForChild"PlayerGui")end end
for k,l in ipairs(j)do
if pcall(function()
i.Parent=l end)and i.Parent==l then
return end end end
function g:GiveSignal(i)
ai(self.Signals,i)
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
ak.connection=a7.RenderStepped:Connect(function(j)
j=aj(j,.25)
local k=aj(j,1/20)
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
local function by(i,j,k,l,m)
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
local function bS(i,j,k,l)
local m=f(a("ImageLabel",{Name="GlassEdge",Size=ag(1,1),BackgroundTransparency=1,BorderSizePixel=0,Image=cv.GlassEdge,ScaleType=Enum.ScaleType.Slice,SliceCenter=Rect.new(50,50,78,78),SliceScale=ad(j,1)/aa.SliceBaseRadius,ZIndex=l or 1},i),{ImageColor3=function()
return c.Current.paint.Edge and aq(1,1,1)or e.Rim end})
cF(m,"ImageTransparency",k)
f(a("UIGradient",{Rotation=104,Transparency=aN(0,0,.50,.30,1,.08)},m),{Color=cU})
return m end
local function bm(i,j,k,l)
local m=f(a("ImageLabel",{Name="Shadow",AnchorPoint=ab(.5,.5),Position=ag(.5,.5),Size=d(1,j*2,1,j*2),BackgroundTransparency=1,Image=cv.GlassGlow,ScaleType=Enum.ScaleType.Slice,SliceCenter=Rect.new(50,50,78,78),SliceScale=j/aa.GlowRingInset,ZIndex=l or 0},i),{ImageColor3="Shadow"})
cF(m,"ImageTransparency",k)
return m end
local function c_(i,j,k,l)
local m=f(a("Frame",{Name="Specular",AnchorPoint=ab(.5,0),Position=d(.5,0,0,1),Size=d(1,-j,0,1),BackgroundColor3=aq(1,1,1),BorderSizePixel=0,ZIndex=l or 1},i),{BackgroundTransparency=function()
return 1-(1-k)*(1-e.Calm)end})
a("UIGradient",{Transparency=aN(0,1,.5,0,1,1)},m)
return m end
local function bT()
local i=e.PaneMid
return ae((i.R*.3+i.G*.6+i.B*.1-.35)/.3,0,1)end
local function ba(i)
local j,k=c.Painted.Popups,c.Painted.Window
if j then
return c.Sample(j.Stops,i)end
local l=if k and#k.Stops>1 then.3 else 1
local m=e.LensTint
local n=(1-bT())*(.2+.8*ae((ad(e.Rim.R,e.Rim.G,e.Rim.B)-.58)/.42,0,1))*(1-.7*e.Calm)
local o=aq(m.R*.54,m.G*.56,m.B*(.76-.2*e.Calm))
local p,q=e.PaneMid:Lerp(e.PaneTop,l):Lerp(o,.42*n),e.PaneMid:Lerp(o,.3*n)
local r=e.PaneMid:Lerp(e.PaneBottom,l):Lerp(o,.2*n):Lerp(e.AccentDeep,.08)
if i<.5 then
return p:Lerp(q,i*2)end
return q:Lerp(r,i*2-1)end
local function bU()
return ColorSequence.new{ColorSequenceKeypoint.new(0,ba(0)),ColorSequenceKeypoint.new(.5,ba(.5)),ColorSequenceKeypoint.new(1,ba(1))}end
local function bb()
local i,j=ba(.5),e.Accent
for k=1,20 do
if c.Contrast(j,i)>=c.READABLE then
break end
j=j:Lerp(e.TextPrimary,.1)end
return j end
local function bz()
return ad(0,e.BorderTransparency-.12)end
local function ca(i,j,k,l)
i.BackgroundColor3=aq(1,1,1)
i.BorderSizePixel=0
f(i,{BackgroundTransparency=l and"WindowClear"or"PaneTransparency"})
local m=al(i,j)
local n=f(a("UIGradient",{Rotation=115},i),l and aW("Window",115,b2)or aW("Popups",90,bU))
if l then
f(n,{Transparency=function()
return aN(0,.05*(1-e.Calm),1,.08*(1-e.Calm))end})end
local o=f(an.Border(i),{Color="Rim",Transparency="BorderTransparency"})
a("UIGradient",{Rotation=110,Transparency=aN(0,0,.45,.72,1,.4)},o)
local p=c_(i,j*4,.35,k-1)
local q=bS(i,j,"EdgeTransparency",k)
return{Corner=m,Border=o,Specular=p,Edge=q}end
local function c0()
return 1-e.CardFill end
local function c1()
return c.Current.paint.Borders and.4 or.68+e.BorderTransparency*.3 end
local function cG(i)
return function()
return c.Painted[i]and aq(1,1,1)or e.Deep end end
local function cb()
return.5+.28*ad(bT(),e.Field.G)end
local function bA()
return if c.Current.paint.Borders then e.Rim else e.Rim:Lerp(e.LensTint,ad(bT(),.85))end
local function bc(i,j,k)
local l=ca(i,j,k)
f(i,{BackgroundTransparency="PopupClear"})
return l end
local a2,aZ,bn,aM=1,2,3,4
local function bB(i,j)
local k={t=-1}
k.Clip=a("Frame",{Name="Join",BackgroundTransparency=1,ClipsDescendants=true,Visible=false,ZIndex=j},i)
k.Ring=a("Frame",{BackgroundTransparency=1,AnchorPoint=ab(.5,.5)},k.Clip)
local function l(m,n)
local o=a("Frame",{BackgroundTransparency=1,Position=b(n,n),Size=d(1,-n*2,1,-n*2),ZIndex=m},k.Ring)
a("UICorner",{CornerRadius=ao(.5,0)},o)
return a("UIStroke",{},o)end
k.GlassStroke,k.RimStroke=l(1,0),l(2,1)
f(k.RimStroke,{Color="Rim",Transparency=bz})
f(k.GlassStroke,{Color=function()
return ba(ad(0,k.t))end})
function k.Place(m,n,o,p,q,r,s,t,u)
m(k.Clip,"Visible",p>=1)
if p<1 then
return end
local v=3
local w=if n<=aZ then not o else o
local x,y,z,A
if n%2==1 then
x,y=w and q-p or s-v,n==a2 and r or t-p
z,A=w and 0 or p+v,n==a2 and p or 0
m(k.Clip,"Size",b(p+v,p))else
x,y=n==aM and q or s-p,w and r-p or t-v
z,A=n==aM and p or 0,w and 0 or p+v
m(k.Clip,"Size",b(p,p+v))end
m(k.Clip,"Position",b(x,y))
m(k.Ring,"Position",b(z,A))
m(k.Ring,"Size",b(p*2,p*2))
m(k.GlassStroke,"Thickness",math.ceil(p*.45)+v+2)
local B=af(ae((y+p/2)/ad(1,u),0,1)*20+.5)/20
if B~=k.t then
k.t=B
k.GlassStroke.Color=ba(B)end end
return k end
local function bV(i,j)
i.BorderSizePixel=0
f(i,{BackgroundColor3=cG"Cards",BackgroundTransparency=c0})
an.Corner(i,j,"CardCorner",12)
f(a("UIGradient",{},i),aW("Cards",90))
return f(an.Border(i),{Color="Rim",Transparency=c1})end
local function bd(i,j,k)
local function l()
return not k and c.Painted.Fields end
i.BorderSizePixel=0
f(i,{BackgroundColor3=function()
return l()and aq(1,1,1)or e.Field end,BackgroundTransparency=function()
if l()then
return.12 end
return aj(e.FieldTransparency,.5+.4*ad(bT(),e.Field.G))end})
an.Corner(i,j,"ButtonCorner",9)
local m=a("UIGradient",{Transparency=aN(0,0,1,.35),Rotation=90},i)
if not k then
f(m,aW("Fields",90))end
return f(an.Border(i,.78),{Color=bA})end
local function cH(i,j,k,l)
local m=g.Registry[i].BackgroundTransparency
local function n()
local o=m()
return k.Disabled and o+(1-o)*.5 or o end
f(i,{BackgroundTransparency=n})
return function()
l.TextTransparency=k.Disabled and.5 or 0
i.BackgroundTransparency,j.Transparency=n(),k.Disabled and.9 or.78 end end
local function cc(i,j,k,l)
local m=a("Frame",{Name="Fill",BackgroundColor3=aq(1,1,1),BorderSizePixel=0,ZIndex=j},i)
f(a("UIGradient",{},m),{Color=k,Rotation=function()
local n=c.Painted[l]or c.Painted.Accent
return n and n.Angle or 0 end})
return m end
local function cd(i,j,k,l)
local m=f(a("Frame",{Name="Knob",AnchorPoint=ab(.5,.5),Size=b(j,j),BorderSizePixel=0,ZIndex=l},i),{BackgroundColor3=function()
return(c.Current.paint.Knobs or e.Knob.G>.5)and e.Knob or aq(1,1,1)end})
if k then
al(m,k)end
f(a("UIStroke",{Transparency=.65},m),{Color=function()
return c.Current.paint.Knobs and c.Luminance(e.Knob)<.2 and aq(1,1,1)or e.Ink end})
return m end
local function ce()
return c.Painted.Tabs and.25 or.62 end
local function be(i,j,k,l,m)
local n=f(a("Frame",{Name="Lens",AnchorPoint=ab(.5,.5),Position=ag(.5,.5),Size=ag(1,1),BackgroundColor3=aq(1,1,1),BorderSizePixel=0,ZIndex=k},i),{BackgroundTransparency=ce})
al(n,j)
f(a("UIGradient",{Transparency=NumberSequence.new(0,m and 0 or.63)},n),aW("Tabs",0,a1))
if l then
f(a("UIStroke",{ApplyStrokeMode=Enum.ApplyStrokeMode.Border,Transparency=.6},n),{Color="Accent"})end
return n end
local function bC(i,j,k,l,m)
local n=a("Frame",{Name="Tile",AnchorPoint=ab(.5,.5),Size=b(k,l),BackgroundColor3=aq(1,1,1),BorderSizePixel=0,ZIndex=j},i)
al(n,m or 8)
f(a("UIGradient",{Rotation=45},n),{Color=a1})
return n end
local function c2(i,j)
local k=ad(i.AbsoluteSize.X,i.AbsoluteSize.Y)
local l=f(a("Frame",{Name="Pulse",AnchorPoint=ab(.5,.5),Position=ag(.5,.5),Size=b(0,0),BackgroundTransparency=.72,BorderSizePixel=0,ZIndex=j or 5},i),{BackgroundColor3="Accent"})
al(l,999)
ac(l,h.Move,{Size=b(k*1.3,k*1.3),BackgroundTransparency=1})
as(h.Move.Time,function()
l:Destroy()end)end
local function cf(i,j,k)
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
local function c3(i,j)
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
local r=aE()
local function s()
local t=ah(p.velocity)
local u=aj(k.MaxStretch,t*k.StretchPerSpeed)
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
local y=aj(1,t/700)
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
ai(n,l)
i[m]=true elseif l.Parent and not l:FindFirstAncestorWhichIsA"ScreenGui"then
ai(j,l)end end
ax.New=j
ax.Look(i)end
function ax.Add(i)
ai(ax.New,i)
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
local function c4(i,j)
local k=a("Frame",{Name="Check",AnchorPoint=ab(.5,.5),Position=ag(.5,.5),BackgroundTransparency=1,Size=b(12,12),ZIndex=j},i)
local l=f(a("Frame",{AnchorPoint=ab(.5,.5),Position=b(2.9,7.3),Size=b(0,2),Rotation=45,BorderSizePixel=0,ZIndex=j},k),{BackgroundColor3=aB})
local m=f(a("Frame",{AnchorPoint=ab(.5,.5),Position=b(7.3,5.6),Size=b(0,2),Rotation=-50,BorderSizePixel=0,ZIndex=j},k),{BackgroundColor3=aB})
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
ai(av.Listeners,i)end
function av.Tell()
for i,j in ipairs(av.Listeners)do
g:SafeCallback(j)end end
function av.Start()
if av.Running then
return end
av.Running=true
task.spawn(function()
local i=aU.LocalPlayer
if not i then
return end
local j,k=pcall(function()
return aI"LocalizationService":GetCountryRegionForPlayerAsync(i)end)
if j and typeof(k)=="string"and k~=""then
av.Region=k end end)
local function i()
av.Ping=cZ()
av.Tell()end
local function j()
if g.Unloaded then
return end
i()
av.Timer=as(1,j)end
task.defer(j)end
local cg,a3={},nil
function av.CountFrames(i,j)
cg[i]=j or nil
if next(cg)==nil then
if a3 then
a3:Disconnect()end
a3=nil elseif not a3 then
local k,l,m=0,0,.25
a3=a7.Heartbeat:Connect(function(n)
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
table.clear(cg)
if a3 then
a3:Disconnect()end
a3=nil
if av.Timer then
task.cancel(av.Timer)end
av.Timer=nil end
local bD=aK.."/setup.json"
local ay={TabOrder={},Folds={},FontFamily="Gotham",Pill=""}
local function bf()
if typeof(writefile)~="function"then
return end
pcall(function()
if typeof(isfolder)=="function"and typeof(makefolder)=="function"and not isfolder(aK)then
makefolder(aK)end
writefile(bD,bI:JSONEncode(ay))end)end
local function c5()
if typeof(readfile)~="function"or typeof(isfile)~="function"then
return end
pcall(function()
if not isfile(bD)then
return end
local i=bI:JSONDecode(readfile(bD))
if typeof(i)~="table"then
return end
for j,k in pairs(i)do
if typeof(k)==typeof(ay[j])then
ay[j]=k end end end)end
local function c6()
ay.FontFamily,ay.Pill,ay.SoundEnabled,ay.SoundVolume,ay.TabOrder,ay.Folds="Gotham","",true,.6,{},{}
if typeof(delfile)=="function"and typeof(isfile)=="function"then
pcall(function()
if isfile(bD)then
delfile(bD)end
if isfile(bK)then
delfile(bK)end end)else
bf()end end
function g:SetLanguage()
return true end
function g:T(i)
return i=="factory_reset"and"Factory Reset"or i end
local bE={{Name="Gotham",Font=Enum.Font.Gotham,Weights={400,500,700,900}},{Name="Builder",Font=Enum.Font.BuilderSans},{Name="Roboto",Font=Enum.Font.Roboto},{Name="Nunito",Font=Enum.Font.Nunito,Label=11},{Name="Ubuntu",Font=Enum.Font.Ubuntu},{Name="Source",Font=Enum.Font.SourceSans,Label=12},{Name="Titillium",Font=Enum.Font.TitilliumWeb,Label=12},{Name="Josefin",Font=Enum.Font.JosefinSans,Label=11},{Name="Oswald",Font=Enum.Font.Oswald,Label=12},{Name="Merriweather",Font=Enum.Font.Merriweather,Room=1.08},{Name="Fredoka",Font=Enum.Font.FredokaOne,Weights={400}},{Name="Mono",Font=Enum.Font.RobotoMono,Room=1.12}}
for i,j in ipairs(bE)do
j.Family=Font.fromEnum(j.Font).Family
j.Weights=j.Weights or{400,700}
c.Fonts[j.Name]=j end
local ch={[100]="Thin",[200]="ExtraLight",[300]="Light",[400]="Regular",[500]="Medium",[600]="SemiBold",[700]="Bold",[800]="ExtraBold",[900]="Heavy"}
local function bF(i,j)
return Font.new(i.Family,Enum.FontWeight[ch[ae(af(j/100+.5),1,9)*100]])end
local function c7(i)
if i.Learned then
return true end
local j,k=pcall(function()
return b1:GetFamilyInfoAsync(i.Family)end)
if not j or typeof(k)~="table"or typeof(k.Faces)~="table"then
return false end
local l,m={},{}
for n,o in pairs(k.Faces)do
local p=typeof(o.Weight)=="EnumItem"and o.Weight.Value or tonumber(o.Weight)
if p and ch[p]and not l[p]then
l[p]=true
ai(m,p)end end
if#m==0 then
return false end
table.sort(m)
i.Weights,i.Learned=m,true
return true end
local function bW()
local i=c.Current
local j=c.Fonts[i.font or ay.FontFamily]or bE[1]
local k=i.set.Weight or 500
local l=aj(900,k+200)
local m=j.Name..k
g.FontFamily=j.Name
if aw.Id==m then
return false end
aw.Id=m
aw.Bold,aw.Medium=bF(j,l),bF(j,k)
aw.Mono=if j.Name=="Mono"then aw.Bold else bJ
aw.Room=(j.Room or 1)*(1+ad(0,l-700)/200*.08)
g.Scheme.Font=aw.Bold
return true end
function g:SetFontFamily(i)
local j=c.Current
if j.font and not self:_mayRestyle()then
return true end
ay.FontFamily=(c.Fonts[i]or bE[1]).Name
bf()
if j.font then
j.font=nil
c.Save()end
if bW()then
an.Apply()end
bu()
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
local E=ae(C/2,aj(C,i),j)
local F=l:ToLocal(aF:GetMouseLocation()).X
if F<x.X or F>y.X then
F=(x.X+y.X)/2 end
local G=E/2+aj(k*.8,(C-E)/2)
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
local M=bm(I,20,"ShadowTransparency",0)
M.AnchorPoint=Vector2.zero
local N=z and{bB(I,3),bB(I,3)}or{}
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
local aD=U and aj(28,_*.34)*ae(1.3-2*az/p,0,1)or 0
local aG=af(aj(ad(s,aD),_/2,ad(az,4))+.5)
local aH=z and af(aG*ae(1-aA/6,0,1)+.5)or 0
local aP=t and X or X-aH
O(m,"Position",b(W+J,aP+K))
O(m,"Size",b(_,az+aH))
O(r,"CornerRadius",ao(0,aG))
local aQ=af(ae(1-ah(R[P]-A)/(z and p or ah(w[P]-A)),0,1)*18+.5)
O(L,"Position",b(0,w[2]-aP-B*aQ))
O(L,"Size",b(q and o or _,p))
O(L,"Visible",az>26)
O(M,"Position",b(W-20+J,aP-20+K))
O(M,"Size",b(_+40,az+aH+40))
for aR,aT in ipairs(N)do
local a_=if aR==2 then y.X-Y else W-x.X
local a4=af(ae(aj(a_,az*.5,k*(1-aA/4)),0,k)+.5)
aT.Place(O,t and bn or a2,(aR==2)~=t,a4,W+J,X+K,Y+J,Z+K,t and 4000 or az+aH)end
if not U and not V.gone and ah(R[P]-A)<=3 then
V.gone=true
task.defer(function()
if V.Gone then
V.Gone()end
H:Destroy()
if g.Unloaded or not n.Parent or n:FindFirstChildOfClass"UIScale"then
return end
local aR=a("UIScale",{Scale=1.025},n)
ac(aR,h.Move,{Scale=1})
as(h.Move.Time,function()
aR:Destroy()end)end)end end
function V.Resize(W)
p=aj(W,if t then w[4]-8 else l.Holder.Size.Y.Offset-w[2]-8)
if t then
w[2]=w[4]-p else
w[4]=w[2]+p end
ak.Wake(V)end
function V.Close()
U,m.Interactable=false,false
ak.Wake(V)end
V:Render()
ak.Wake(V)
return V end end
local aG,bG,a_,bp,cJ,cK,az,ci
do
local i="iVBORw0KGgoAAAANSUhEUgAABAAAAAEYBAMAAAAwjpnhAAAAG1BMVEX///////////////////////////////////8HBRbfAAAACXRSTlMAKFB9r+taqv8mVsscAAAcaUlEQVR42u1dPXPcRrY9AKmmI7vJQHa0DzMBxdA/wT/B8UbQBEOFJAPtWAHXYiDPMpCYPWqCITbZ2OvV5rIk59RXFTnBEPrYKlvBqCnZr5awDbygu9EXPRiSkvbVC3BPlaTRDNBfuH37nntvNwBGoxEEEsXbz/H7PoD5L/DbvQh5CiCQKI693x6YP3fNzaG51n5+HiF/acp4Zu59KFH88iV+vfMFfrv/OX5/RO4JJIo35NonpGz7+1tzz8sv8NsPX+LXb73flfl84Uv8+h1puzL//vIlfv27+f+8KeM7rw1N7n/Ic6DZYAFgAWCwADBYABgMBoPROD9AaDgm5biWAysAc4YHX/gSv/7jc/z+2PDSZ4bDWj45T+6134cR8n8Z7urz1GPz502E/IXhwPcNbz4m/DbwOOy3hHc/83iw/xvl8bb9T0g7Kcduav/ZBmAjkMECwGABYLAAMBgMBqNZfgDLH20s/LkXr6Yc9M4X+O17wmGPSRzbj5Nbnmzj2P809dgybfz8GanD5+AWlovD49m0jSBlpuTeecOv92mnSRv+1fD+sw3ARiCDBYDBAsBgAWAwGAxGs/wAln9Sf8D3hIsGJGa973HcZybv3HLcOZL37ue873u89iHh0Y89nqu8+9+QmL3ltD7/fenl9Nsyfib9+47EyZVpx5OG959tADYCGSwADBYABgsAg8FgMJrlB5gzPPQxyXn3Y+J2f/sPJrf8occzHxgO+oJwWspT52ti5ZRn+zw59PgsCMd+WbOHXnl10DJsLH3uc/z+lPD1fVJ3k/vPNgAbgQwWAAYLAIMFgMFgMBjN8gP4nPGxt0fd/mb3lz8l+e3HHk99bH6/4+W4/0zy6v14NuWxDzwui5oyvvX4scUFUi/No/c/0/bVceam9Z9tADYCGSwADBYABgsAg8FgMJrlB6Dn5f3Ly2/3c8gpz/X3nM8TDkrPvafxaHpGneXYNu/9ufkzK6ZOc9x9/k7rp5z8kbf//h7pI+XYTe4/2wBsBDJYABgsAAwWAAaDwWA0yw8wR/a9v/Ti1cfeeXr0vPwXJG7+xsulpzFoe6/dQ1+X8055bN25dqFXdt1+evrbQ+8sP//cvbCmrU3tP9sAbAQyWAAYLAAMFgAGg8FgNMsPQPPev4U7T+4F2QdPuaOfv055aUjO05vzeHJaw3mDmt9D8s69Z179LwjP9cu84J3JX/fePxvHf1Lzjr+m9p9tADYCGSwADBYABgsAg8FgMJrlBwi899/d9+LNlOs+IWfl7cOdcffkjHPyAu899995HHauJsf+Xg0Pfu7ltVfWMu9sv5+9c//pOXkXPL7c5P6zDcBGIIMFgMECwGABYDAYDEYz/QAK1fPzH3k81L5Pz+5RD2fw1JeGK//dy5m3efVPyD76hzX1Uj4czHh3H83lT0n7fiDv/rvr8XyF6vn+d0kdTe4/2wBsBDJYABgsAAwWAAaDwWA00w9wbN6P9y3c2fiPPa76xvDZO4TrWh7s55/freGyPxMO/Ii88/4ZaQPlqXM19aek3J+99/GlpC1PvDZa3v625rz+JvefbQA2AhksAAwWAAYLAIPBYDCa5wewPPMXkvNuuWpKeOYzwlN/IPnt/jv0Qo/bnhbLDma8n2+fNtKLy9+r2U8P0uYX5t/nXswepIy7mM4FaGL/2QZgI5DBAsBgAWCwADAYDAajmX4Aeg6ePUvugbfH3HJImvdel3d+l3DN0NsLb/mqPevumVe+5cnzpO7jGk79xIu5/+zlxd/zyg69WP63mH4nQBP7zzYAG4EMFgAGCwCDBYDBYDAYzfMDHHt72Z97+ef0d8slvyc8lvLZN+S8e1qG5bk23v2IxMPf1Jyb99iLx9PzDPdpBwgHp1z6qRdXD0m/7Dl5c9479prYf7YB2AhksAAwWAAYLAAMBoPBaJYfYK7mXfUvyBn4Kfk+RTWP/WXNeXtvzPf3yRn7d+Fy5S3nnSO5689r4uKUu77w9rTPezF3W/9bL/d+znvHXh2Xbnr/2QZgI5DBAsBgAWCwADAYDAajWX6AeRLbfl6TG3/f46D0jLv7hE9SjnqPxMSfeWfi75tr7B77O2SvuiJ1759SluXvT2e8Q8/W9fSUvfa0H03uP9sAbAQyWAAYLAAMFgAGg8FgNMsPQOPbL0gu+hyJZdPceMsv75D98288jhp4OfbPZuzDv1cT6647J4+CnqEPTMfE7Zn792e8/4/eQ7l1U/vPNgAbgQwWAAYLAIMFgMFgMBjN9ANQf4DNRX9qzsSn587TveePavLZQ8KjHxpO+v2MfHcbU39Yc/884bL++/vou/UsN35E8vRnvffvrfnuqXc+QJP7zzYAG4EMFgAGCwCDBYDBYDAYzfIDhF5M+njGO/AoB73v5dQfe7FwhWqcuu7d9ve9vezweLJ/Jj688uGV7b9b7wGJ1ytU3w0wT/jydw3vP9sAbAQyWAAYLAAMFgAGg8FgNMsPMF/DFe25+HXn2lNO/EvN/vSAvNvu6Zf49Z/kHXsK1f3pj8mf/RqOO0fi17QM+m69u6Revw4aU98nnN5/D2CT+882ABuBDBYABgsAgwWAwWAwGM3yA9iY+EvCh/3c+G9RjTtTruzz4NDLofc5qOWnD8hZeX83OesPPa5N75/3zu+/QM7YA6oxd8uL35L2+7F+G5f/oeH9ZxuAjUAGCwCDBYDBAsBgMBiMZvkBaGz5ey8f/iV5Px09D+9nw0lfkn/ve/ntc+S9efe8OLqC28P+xDsvP6w51y6oybu3mK/JnZ/33tt3z+PIdA//44b3n20ANgIZLAAMFgAGCwCDwWAwmuUH8PeX07ixf+68ve4t2eP+qGZ/vS2H5tfvexX78fjU47mhudeey3+ftIGeaQDC048Jx/7OO/+f5sS/8c7sb3L/2QZgI5DBAsBgAWCwADAYDAajWX6AeZKbrmoumPPOxT/28uK/q4l1W25613y+QPLn6f75fUzH4cu1ycu7rzvDz7ZvH9Xz9uYIP39EOLbv87C59U3uP9sAbAQyWAAYLAAMFgAGg8FgNMsPQHPj7bvujsk75uj+9pc1e9R9nmpz52ks3M+N9/nwI3JP6nHhlyQeTtuS1nDfhzUc+SmJx8/XtKPp/WcbgI1ABgsAgwWAwQLAYDAYjGb5Aea98+oUqjny9kz8CyT2TfPm7xLOmqKaGz9Hzqmb987he0HevXffe5ceCFd+a77zz8Xz4+j+2fl++22M/DnJk39Zc15f0/rPNgAbgQwWAAYLAIMFgMFgMBjN8gNcIDzXf7+dz0EfGK5p95q/Je+1u+PxUPruPHqvhT0nz49xBzNy5FOPH6ua32hM/rlp4y81+/ODGp7e1P6zDcBGIIMFgMECwGABYDAYDEaz/AD+u+hDbz+5fX/eY+8sPHpm/g/eu/Us6Jn5dz0eSnly3Tl6ATmnz56n9w+St3/s5fY/IvnuIcmz98/8V4QHz5MYfFP7zzYAG4EMFgAGCwCDBYDBYDAYzfIDXPgSv/7T5Lw/J3nvinDhl2R/+kMvt93msz8ke+OVx4ln7aNPCYdNPQ6sUN3/Tjn5vse1KY+ndRyTmD59D6CfD9Dk/rMNwEYggwWAwQLAYAFgMBgMBoPBYDQEQfmpmyXvXYr449S94vInr85V4AfUO6OOuhKrl4rYfKBX6ttEPPBKw+Bc3QC8C/WgTA3N9NfdwTnHVNdT7Z2I8QEPjgjAwnUcvG9Bqy3/XrEhARSHyXvce+7HP6OOup4sXAfw4469c6v8wV3ZkzhIILaQX6s2D+dpoNiauu7KH66VfxP0cZBUv+7n12oLrKlWbMia9tXdf17M25LXgZU4Oe0JifXF8svJNh3dln+vfjYILlVLXG1VbwSAFnCp0u2yN39aPHXkZ9QBrAPSv/Y6AHxmr+y4X5bLTkjgErABhGs71fGdMTBnU+zu4idplHtNmWqdqL15g7SNfCuB0LXGjEH4zeF7KwHrB+jIIq2rEVdatiUd9/yxtFYZ3SLFSuy1Uz8d7/lj6arf+yINYtqc8IapeBGITmn5hkShCuXVASzIAhe9azvA5MiNaFSMDZwf5DImKlgTspiQu0ULxeQI1c4BotuNvRqy8Xg8rj6FIdqLYRujqQGXQFcGXaeEg5phl4WyI0G/xaTSL4licqQQLH+oI0hEOBwijKfnmXsGladBBmkDxeFuRQIWJCYKqjhCQAWlBQBLsbcEHQ69KaFbIaLTG74gMflKFf1qHQDWcZhOd+Jg+/am7Z/AycAgRXlzvn0TFzs43E4DIjjF4fbtXnVqiNWtdnul69UxGAy8pTxLASD35mZcKAHRlkE7ni0A3V6Ew5sIb3Sn+rEDJOT/k6+2b/fHmJaVdxSADvIkq1MBHUx6qRm2/M846Gm4QRIbsjhMMFTk5nVMdmSugpMjfEqLKg42lVdHgCSrTFg72h3kvcqo976pTLt1s5rcrtQBLMg8iaY6+WMCZH82MtxB6maprTvKkKVhlCdIXN8ibWHspnRqdFoA0D51yIX+dbypJy5teOFfGwOegum1JSZJliL0a5kkHeRkmdBjMNh0c1f0+gbfxOcXABEVI2CoplWAzN2iPXJtd4O0IXGYANlNJ4ULMt8OMRpC3k7J9JTFYZLdVETcV7vdtRxQQXe1SzRnGAMiqujO7lZLBu2KkrENq9QBrGMkkFU7sYYddGOcYMF0VnQN4nLklAD2gFdAXLjBMWvrkIjtlQjFeKz8SSdWr5LBCwMAyAdZGgCIKipOBcjGqqALhqcCpTaydsdAuFaZjdsiwsiSGKHHQMRwc1dslWUFK/G5BWADPyVAdguXpgQgO/3+K9JYatlmOSTrGCHWM3vopqeQRQJkyq34V1rttgSggnbLiHqBWHcmRJ4462i1rf91XVp38jGkKmBB5gmQ+lIM0V4GrN4K2iXc4AcxCkBByFIAYqu/MxVQtXs4GPTH1QVzdau1tOLsmyKIgSirsfJ0dQNVlAuGbyYixuuxntnjo4p2jHI9LhvGKNNj0FkBdm0DO7Sg5fMKwKrMdwDgJA1u+DZa6jpSp+oiTOwgWT0kZJ4gyoE0QOYsvACvAGDPiXsEACNg6FZ+YNmoAIycqhYtFOODzbEzNIR0a2tGrch1jKYCXAKZXmYTxJgR/1qVwUp/C1jpb8nwqlsWIHrfxIAT2w4m2wmAQWXB1GzBt3A/6vejAAAUnVFJMNU6z2jN/2KkY3C7KsoZYozQkXqwojwRV2NEcA0UUWFX6d5mjUKvFwDRstOJ2oHdbtlC0/6LlwFoxYkaQpgd6Wcb4BUEMiAJYvK8A11MUX4hkI9fjxMgG7+emI6eINQqIJ8kIkLibLFBkg2G5aAbaRqOPJlakHmCGD4pUjhRZPkdE+h7tYFacpzYSf+GDC6RKkRklx5qGCy0tDVekqMCy7iiP96ozEoBFIhtyzVSdU7HBxRknljzWOAVwiUJhQQY6ukUwBHC7NYUHZ7hB+iUpmqWRstOpvsHibbyTQOXlgDRrtgxIQiv39syhEoBSPVllJLppYLYfyNT7cCtXWm0jOFWGCfbKM0da4shG25ITYJ1HcYHRurQK0PuO7sUoD52wjeo+GWqDlGip0MkWJBAsLZTim2HLD1by67a/BqAK5FdjDIlu+Y5hatRhQmkUy5IqE/OabIrKBl/hCLQzVOIITHJAWTqY2NTu6tPziMAIYCIrqdGrBda0B6alS2jbbN0tiFrFZTUxl5iL5N09Zx2QiawKtbei6FVAaRZHfyU6Ouym0YFlHVUV2htAUTZezhENbnJe71er2cHrgAu42ATF5GpchkmS0/oXA/XAGBXlfaoQhuTXq/XO0JLaysyerL6BBIE52ymRILlCEeGUCZIkGKwbUxLAHEOLJSKSYlzCYAol3GnxnEZr8cwFoF5DrvjI+PwGJ3eykL3Ss8kIgBx1SIqEMOqWK1utZgZK0BYvSSifMdelxm9KwvPriYKQOB/qqtUOeJBuRhrO1qcvkbGAGSeaEteGLU7ciXsWfp2GT/pD7dKXbSbQq8VtxUK51nsbiABLnYrjgFX0NnIESL/aznO/9ZcQsSEl11etlGD8ywtoa/Gy1H7y2ATQQcoSn/sYM84PM7wO2bmWWdKEK9FYS0ERdZJo2KJ9epUQDGyTRy566zXqDLJk4oCAJbajjGKXgwnACWhWnZ/z0ahWRCx2kJaQmF9Y9I+4hMn7kPbxB0cOl9GW+bI0rBNfRoFcB5drbVklgIjrTtlVq5mnRUznajF0I7Po1nCejVuzeuoOPjqHd3M2mbMq/PcrdSXSwHI0jC2KlZEzgwxKiCzFcdISlVsLGZRFW5bh7YAMkqtxYaUmVU7xDoM/Efd7/f7/Sjs9/v9vi09oKtvlRiKyAg4ACFPrPdnhxCSVGvjgjBFaVkP8WlEM5fU6ZEVwO7RQRLn3hhEdpAl0IveyS04XyqnqnGUfB0nGG5hKsrQ9S2YmoZ2YVzdQdcNYqY+iRPjDbBWlITME6T/5dYZaBPQGaOGJ5fXpVGc6DoGZYuCKjfcjIGli6W3XEFJYPhHICrqbL0aq8YNrfpYe4akx9k7GJXGW2CWr06AvDqXL/+BFN0C8Pp1AmSbnQhYsW1/ZXlgF6dHnjvIANyGKFshjJZR0jhNZC5MuChOxsmVdwgGrbbbbep3zLEMZGqKUIl2u92+dLo9tdRuy6Dd1n+3yiFRwaVYbJDVO4O0KjYEsa2cL8CyHaKK98o64rJFpo7QSFE2GAyU854n2MEasgQLOHGezBgQzsuVVTSKmeZJAKgwFlHhHGJZyQYTU0ppeouoqCjQqflbTA40wc92N8cKsWm7MgK32i77NMvnYgTNWJUKW+aJTSZ2EmRZChQJxCUMkLzDEhB4Ki/TXoR81tr4HhgiWNmSGJ19nbYCxLsGOOKchEky061JAuT4LAbEdechzLFciQlA5Y4FpGRl2cPKFl5ZfVuqXc0Gi9KMc0pBz8Re36UcYKV/w1csZKgnibZiq66IWgWQJ9Be8h0rU6aYwbYjgLtp/hUQFO+4BER5ipAGUZRc6S7KKQHIxr4FNi0dE4WlT44ALH1yhKClXJEACH8TSK2KLWCD3CLLjC9gIyCRR6uKcRmJqSMpW2TrCLp2ebLP9jK2tXtj5epxi0TmMiWvBovFWeaNxImS2opX9BmKKE+mJyiRP08PhHGCDEEbN0YJgO7iojZds7HR+gEQkD7NUAAjXImuBot2Wko6FeOKgOJEC+jZiQylEZh5xv2uQnuxxow8DwsYDBQGg8FAFfRak8Bxg4h0qWKL0q/auWFVgFksNN22qtiuwpkLvpZ17AXtdnul8jBkjtUbwBBYaoEqn9dYWsTrs0jAReCmKg6nbGXjDioc77XfaRqQecGIIgGwCSBciQHRXgR0YN/EkPcQ4zK2bZ+CWQpARFhaLOkRMudDdHYBhq8oM3pXFuBws6qzzo2s6uwvVdOqxORgk4SuRZQnVsVmpV9VGhY4LJ/XHmLY67SP2V9qTR1FORWsv07ITLTCGNmfAeBHMii3UyDfPqMnKgCy/lcJWV1kxUpAjeWgp09v0/3noPeVDpaMFfTSg2JysO3bo3m9DqIKoAOUSXAZJHa3PZGEArKdd3lcswUg643HlNW8CxG05lFGQt0tTLaTjIauMQJOFFDsOH4PVZqAeUL8BfY6q9uF77HRIzw+8rSx0oN4snk0OagMzO54fGYmnQsBRZ6ZMqIzVc96/R2xcaecD9mgP07DGFEx/mo78Y0qJ9LUdivtVKMADsZjS49LP5/odnsRmfLCxmuKDxIAYDB4L2tPBaZqgdSNyIKZcFlqu6otf61i3Zy2JqBzumvtoK9bMI+26mC2dWSDwV+RVBz2KhvjIoDs9nbi9+7MnpQhoAXPdC15cFLz3ZQAkB8Ge4DA4WBKa14kgXfi0xGeAsgT12w7BmKr3aapYmKj3W63L8UfqgFq3NYAsNrv9/v9r9GPvbZW5k15Yxldv+wijhdpP7WKdeaLZYERpQWXYn2dsGkAiqomEsFHnPsm2iB97/2PZZTpsnmIU0vP7BkL532KTx9RragETWKQfuzIKgAqh0bL6nXBLmcS6Ghba/k/IQA1KMnKJWeiW9nQrdXzRuqyAxsJIa6+oFTtq3+KAaD7p26H2BthnKUg6QxZGizHxq1nSjFzUxge/grU7CAKABLYwxrE1fcRAGuZOAurGl4x/K8yY203Nqx4RGVHTIA9nKE1p+UO6CCpKoAaWZLFmC5nIsJkPB4jjKl35T0FYNqv4QYg0KuMS/Jcbbn2Z0poz6v1/JI0rb1y9oatRWMVt8s1TESAxBA5CbcPES53Y9HdKL0IZoy0M995lyGQVRWAoUrh0nupgD29+IelRNUuPYUzEULblI+kSVZdKPOcF9rtNT2iNY8lCD3jE5bFmHKnFEApJ/KkzEfN1MW4g3x7MBikWBZr/xcawOaFblqFXSbpWJ6dqTCGCoEoh4gM1w6dhrOSq7nSstVhxp3ewRgKHYyGWL5SWncI2ytbbenSj0i2S1mHUZlEAWRKaLIUv98acKIWAGCtfGRJdenJTC0L9qu1ogxgjK33aWx0wTrwKaBEXNRJGs1iKaPKC3ZFiacVQKmfqFZS4YoRkyHCLZl/qACIM4lgmQ9OtnTcwjL2EAtk6NhAKRH7Uq3sjidjFQAoxuPJNTMRonywmegobFgmU2aGVI1L2nPLrRCkDoSeBaDCGNhNpvPuzm3QrgELMp/hA02nHlhRUtxBihUZbiEf6JQ1IQtjudSa1rSFQ3ymx3Tdcp5oWgGUqaoqpF/BTJIsBc72ugKhZ8j5j9wTANmhXhwAGKa4FOvdAaNy3oRXCyx3kK5GNlBKxb4U2cH2QAVAdDIYbJcDPEIGKB00K2vPNseqmBwMyNy0mXuuDgAxEmoBWFthFWfmiAR0ESUD+mklAfXkiNr99j97Ni113VkjIwz1AjQqKe5Pt6YWkXrBskm+HZf5OK0AgEyPAc0myDaVzdHbPSrG5/AGzQMFVvrAR33o/Cgz6Fci48cmW88yfKa/IVM6G24Fy3Z3gJ2e15fW1CdRsdByk3MGo9y7Hv+NSFmW6mp3fddK5jOnW9eXrm5ry+Mn6o2pUoACn8UJRIua2LUO0uRr3a0+Kq7uLI3W/pskoOI2vel2KY3yxjUAV8rEgABAtrlVuz1S1hpbFREdboU3rokNEjiR0woAuLm1dHW7OrJZv76ppwlApqTvtaw208lsSiZHXgrdVnjjjaSB4xMllwAELZoMQzTAx/RpLG9QNTMkee2narATJZe+OQ56slpHsFG5K0ujlavBojd5lrukb2mlN1Sz6/Z8un62Jr11Pfzm9fGiJLKYANmm3rlrB/jTdQDJ1/LfdWMiqa61Y+pStS5u1HgfszRa+ub1h53yEwK4SeouDqd1vxOxoRua187S2kQoq/s4bYllacZBPf05U6GsuFOce7vIT9VgNxUCGUhSB4C9QFbvGqLiPdfdCd2+gBYNcpnfJ5X2+CXWSuMRgqWWxGSnbDuNr6hU2/aySFBM7Voww628RSCULuM6S8PaMOpuimBJFskHCECA/wC6bX/X7/m3h4ut6R3D5/Q419QxvalaTOvhK9Sxe9bW6vpt2lNYbQFndGThOn7cgdhCr+bHK1HvtDGdOUqrLbLt/f9NAD7ogIipExneodrpOmpK6055aWlO5uA9+nbOtkw3ZDCzvOl2V7+ZOUoixgAMBoPBYLw7/hdvjxLdpBWLygAAAABJRU5ErkJggg=="
local j=aK.."/sheet1.png"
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
function a_()
if p==nil then
p=bG(j,i)end
return p end
function bp(u,v)
if not a_()then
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
function c.Grain(x,y,z,A,B,C,D)
local E=a_()
if not E then
return nil end
local F=f(a("ImageLabel",{Name="Pixels",BackgroundTransparency=1,Image=E,ImageRectOffset=ab(B,0),ImageRectSize=ab(z*m/A,m),Size=b(z,A),ZIndex=y},x),D)
a("UIGradient",{Transparency=C},F)
return F end
c.ENDS=aN(0,0,.28,1,.72,1,1,0)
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
local x=aN(0,.75,.5,.3,1,0)
function ci(y,z,A,B)
local C=a_()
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
H(L,"ImageTransparency",1-af(aj(1,J)*N*40+.5)/40)end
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
D.ImageRectSize=ab(aj(I*m/J,k),m)end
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
az.connection=a7.Heartbeat:Connect(function(J)
J=aj(J,.1)
local K=os.clock()
for L in pairs(az.live)do
if not L:Step(J,K)then
az.live[L]=nil end
L:Draw()end
if next(az.live)==nil then
az.Stop()end end)end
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
if J and aF:GetLastInputType()==Enum.UserInputType.Touch then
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
local cj,bH,ck
do
cj=aI"SoundService"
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
for L=1,aj(o-x,math.ceil(y+z*6))do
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
buffer.writei16(v,42+w*2,af(x/q*23000*aj(1,(o-w)/100)))end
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
local t=a("Sound",{Name="FishyUI_"..p,SoundId=s or i,RollOffMaxDistance=0},cj)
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
bf()end
function g:SetSoundVolume(p)
self.SoundVolume=ae(tonumber(p)or.6,0,1)
ay.SoundVolume=self.SoundVolume
bf()end
function g:PlaySound(p)
ar(p)end
function ck()
g.SoundEnabled=ay.SoundEnabled~=false
g.SoundVolume=tonumber(ay.SoundVolume)or.6 end end
local aT,bX,aH,bY,cL,cM
do
local i="iVBORw0KGgoAAAANSUhEUgAAAhwAAAAwAgMAAAAnYUuLAAAADFBMVEX////////////////1pQ5zAAAABHRSTlMAWqr/q1J2EgAABHBJREFUeNrtmLFv20YUxn9HMaJkDWYBB1DaoNKgpV3UApmtC9A/oEMSoJ08ZCjQRf+AIyZTt6p7Bi0BAmXJkG4xdDCQAt1YFOhSDQLaIiqQgYNS0Qql63BHi6I9KJabGKgfIPL4ESS/e+97794JLu3SNrKrt9LRlS9PYu/Milp3zUgMFjKP4f7Hn69N7GCg9cKMKlqP8tiWPjqnDzr9fr/f7wc5uDM3Z08/+lqHBvr723kOE4NjzxS7xe5GE9daa60nOVhrezuGprmppVjkME+/SZ9sTmrxBt6gbgalHH70mfHQ3nfwa9lASn8erGLV2ZXrW+YJH38jrdwzp4P0uiIBCtG2AjAeGEigEMG2WsU6IWJgxNuaNJNNeBys0IFmAFAJvRFAIQZoKsALzS+LLYBmeC5xyVtXAexEyQ5AaQwwrANEkKxizgIY+gAMH74cb8SjEjz72BkdA7sKoB4sXAB3BBD7aaXwDVZQxD6IGIh3AHjdntU34uHe/OKDm34KlKcm2oedFwB15UgR6FKWR13h+ugSlF4Bi5w8ixKETWFHrq+Potwri26qDxvtuRd2AFpGKQmwHYATAS1wAkigosAGa2nbIXiRFf1ofX/MVG+q28fyaAM4b+BpALRIGtUIlX2mBYsAVFrU1eorkwZULY9G9Yw6tfIQMYyMT2flvTbChiS7nIiUglitp9My7PXsrIpvwWNHSCM1eSyP0giSOqDRD+4pFOAr0C6gQcgTbvjk7rVvAFgcStEJ7KzuB+vz+LTYfQzgPIPGEJO2Ng8k9KZmyr4CbekWuwbLyHBZT9vd4iwVfW/vDHEpp/KgHpzMAwlw5ZR3tHLXw0bVVpLGcFxdn8dPs/Yt61ArD1oK9AsjgL2y8cMuwP2lLjUk/vJNEZFNnGn5WB7tWfEMdb0ZVuziOccJ6AD7iHlHsg8iAWhJ2Df1fd+mpTDlfKtb7KUti21OnDl0grfnUZnY6uHE6UqzizephTwHbwJQC2HX8HgOhQn2sGJNu9BUJlBbr4K4QB+4Yxxq5WGmOJIgcIdjHwnuK4BXfpqnSNAlbFFdFYiVhzuEsb8uD3E7FeHi0MqjFIFJ3Egetmc9JwH39W3A8SGSCnASWDhAI8q/dGoDNG3DrLduXITWWst7Zu22TZjCCylMoKZIWw/Tt0VQUxQUhcj0HwwCzsOy/UcltJko8UJEki4QlRF4hkeYxajFeLZ5rnS90dlZrNaIf+wy03rArI0WEFcBGiM4ugPAkyzG2OtfTUyJuHH3++om/sj3hZmL/ZUecLmwLDEx0PoHk6WteLO+sGX8nZzC4wCT/848t6dYYlv6yJaITfvT0/YNHbOnSVb3Ddy9dmIvgWtqyqb9qcsfTwD4LYs+NSnwGhh7j3589IuBv/rwAeSwBMZ1gN8fvnx83pvKZW5k95DH9TqLASLa/IvidPh2mhvw0Z/8dd3W65/tbiuDAUj1bv93EPI9/u9waf9r62g9uQAHtNbJBTg4FyQslzwuKI8AYt7/4aLYv/Gcw74ZhNS5AAAAAElFTkSuQmCC"
local j=aK.."/symbols2.png"
local k={"keyboard","check","triangle-alert","circle-x","bell","info","search","grip","chevron-down","chevron-up"}
aT,bX=27,10
local l
local function m()
if l==nil then
l=bG(j,i)end
return l end
function aH(n,o,p,q,r)
local s,t,u=bP(o),table.find(k,o),nil
if t then
s,u=m(),ab((t-1)*aG,0)elseif not s then
u=bp(o,p or"")
s=u and a_()end
if not s then
return nil end
return a("ImageLabel",{Name="Icon",BackgroundTransparency=1,Image=s,ImageRectOffset=u,ImageRectSize=u and ab(aG,aG),ScaleType=Enum.ScaleType.Fit,AnchorPoint=ab(.5,.5),Size=b(q,q),ZIndex=r},n)end
function bY(n,o,p)
local q=aH(n,"chevron-down",nil,15,o)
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
q.ImageRectOffset=ab((table.find(k,r and"chevron-up"or"chevron-down")-1)*aG,0)end
if u or not g.Toggled then
return w()end
ac(q,h.Press,{Size=b(15,1)})
as(h.Press.Time,function()
w()
if v~=s then
return end
ac(q,h.Move,{Size=b(15,15)})end)end,q,{q},"ImageColor3"end
function cL(n,o)
local p=aH(n,"check",nil,14,o)
if not p then
local q,r=c4(n,o)
return r end
p.Position,p.ImageTransparency=ag(.5,.5),1
f(p,{ImageColor3=aB})
return function(q,r)
if r then
p.ImageTransparency=q and 0 or 1 else
ac(p,h.Hover,{ImageTransparency=q and 0 or 1})end end end
c.BAR_CELLS=aT
function c.Bar(n,o,p,q)
local r=m()
local s=a(r and"ImageLabel"or"Frame",{Name="Bar",BackgroundTransparency=1,BorderSizePixel=0,ZIndex=o},n)
if r then
s.Image,s.ImageRectOffset=r,ab(0,aG)end
f(s,{[r and"ImageColor3"or"BackgroundColor3"]=p})
return function(t,u,v,w,x)
q(s,"Visible",u>0)
q(s,"Position",b(0,t))
q(s,"Size",b(u*w/v,4))
if r then
q(s,"ImageRectSize",ab(u*bX*2,8))end
q(s,r and"ImageTransparency"or"BackgroundTransparency",x)end end
function cM(n,o,p)
local q,r=aT*bX,aE()
local s=a("Frame",{Name="Fuse",BackgroundTransparency=1,Size=b(q,4),ZIndex=p},n)
local t,u=c.Bar(s,p,"TextMuted",r),c.Bar(s,p,function()
return o end,r)
t(0,aT,aT,q,.78)
return s,function(v)
u(0,v,aT,q,0)end end end
local bg,aP,bZ,cl,aD,bq,a4,cm,cn,co,cN,bh,aQ
do
bg={}
aP={}
aP.__index=aP
local i={Frame=true,Card=true,Container=true,Instance=true,Holder=true,Page=true,Scroller=true,Button=true,Label=true,TextLabel=true}
local j={}
function bZ(k)
local l=setmetatable({W=k,Built=false,Queue={},Tracks={},Scope=cV(true)},aP)
l.Meta={__index=function(m,n)
if not i[n]or l.Built then
return nil end
l:Build()
return rawget(m,n)end}
l.Shared={__index=function(m,n)
return j[n]or l.Meta.__index(m,n)end}
return l end
function aP:Mount(k)
if self.Built then
local l=a0
a0=self.Scope
local m,n=pcall(k)
a0=l
if not m then
error(n,0)end
return end
ai(self.Queue,k)
if not self.Scope.hidden then
self:Schedule()end end
function aP:Schedule()
if self.Built or self.Scheduled then
return end
self.Scheduled=true
task.defer(function()
self.Scheduled=false
if not self.Scope.hidden and not g.Unloaded then
self:Build()end end)end
function aP:Build()
if self.Built or g.Unloaded then
return end
self.Built=true
local k,l=self.Queue,a0
self.Queue,self.Building=nil,true
a0=self.Scope
for m,n in ipairs(k)do
local o,p=xpcall(n,debug.traceback)
if not o then
warn("[FishyUI] could not build a control: "..tostring(p))end end
self.Attach()
a0,self.Building=l,false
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
if g.Unloaded then
return end
for q,r in ipairs{true,false}do
local s={}
for t in pairs(p)do
if t.Early==r then
local u,v=t.Width,t.Scale
t:Measure()
local w=ah(t.Width-u)
if w<1 and t.Scale~=v and not o then
t.Width=u
if next(m)==nil then
as(.12,function()
for x in pairs(m)do
l[x]=true end
m={}
n()end)end
m[t]=true elseif w>.01 then
ai(s,t.Read(t.Width))else
t.Width=u end end end
for t,u in ipairs(s)do
u()end end end
function aP:Track(o,p,q)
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
function aP:CatchUp()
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
function aP:Shown(o)
if self.Scope.hidden then
self.Waiting=self.Waiting or{}
ai(self.Waiting,o)else
task.defer(o)end end
function aP:Seen()
return self.Built and not self.Scope.hidden and self.W.Holder.Visible end
aD={}
aD.__index=function(o,p)
local q=aD[p]
if q~=nil then
return q end
local r=rawget(o,"Host")
if not i[p]or not r or r.Built then
return nil end
r:Build()
return rawget(o,p)end
function bq(o,p)
return setmetatable({W=o,Host=p,Order=0,Elements={}},aD)end
function aD:Mount(o,p)
self.Host:Mount(p and function()
if not p.Destroyed then
o()end end or o)end
function aQ(o,p)
local q=table.find(o,p)
if q then
table.remove(o,q)end end
function bh(o)
g:SafeCallback(o.Callback,o.Value)
g:SafeCallback(o.Changed,o.Value)
g:UpdateDependencyBoxes()end
function aD:Control(o,p,q,r,s)
q=q or{}
if p==nil then
p=q.Idx end
o.Idx,o.Parent,o.Addons,o.Disabled,o.Visible=p,s or self,{},q.Disabled==true,q.Visible~=false
o.Callback,o.Changed,o.Tooltip,o.DisabledTooltip=q.Callback,q.Changed,q.Tooltip,q.DisabledTooltip
o._box,o._list=self,r
ai(s and s.Addons or self.Elements,o)
if p~=nil and r then
r[p]=o elseif r==g.Labels or r==g.Buttons then
ai(r,o)end
if self.W.Found and o.Type~="Label"and o.Type~="Stats"and o.Type~="Divider"then
ai(self.W.Found,{o,self})end
return setmetatable(o,self.Host.Shared)end
function j:OnChanged(o)
self.Changed=o end
function j:RunChanged()
if not self.Disabled then
bh(self)end end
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
aQ(self.Parent.Addons or self.Parent.Elements,self)
if o and p==nil then
aQ(o,self)elseif o and o[p]==self then
o[p]=nil end
for s,t in ipairs(q.Found or{})do
if t[1]==self then
table.remove(q.Found,s)
break end end
for s,t in ipairs(g.DependencyBoxes)do
for u=#t.Dependencies,1,-1 do
if t.Dependencies[u][1]==self then
table.remove(t.Dependencies,u)end end
t:Update()end end
function j:_tip(o)
local p=self.Disabled and self.DisabledTooltip or self.Tooltip
if p and p~=""then
self._box.W:ShowTooltip(o,p)end end
function j:AddKeyPicker(o,p)
bg.KeyPicker(self._box,self,o,p)
return self end
function j:AddColorPicker(o,p)
bg.ColorPicker(self._box,self,o,p)
return self end
function j:AddSettings(o)
return self.Settings or bg.Settings(self._box,self,o or{})end
local function o(p,q,r,s,t)
local u=a("Frame",{Name="Accessories",BackgroundTransparency=1,AnchorPoint=ab(1,.5),Position=d(1,0,.5,0),Size=ag(0,1),AutomaticSize=Enum.AutomaticSize.X,ZIndex=3})
a("UIListLayout",{FillDirection=Enum.FillDirection.Horizontal,HorizontalAlignment=Enum.HorizontalAlignment.Right,VerticalAlignment=Enum.VerticalAlignment.Center,SortOrder=Enum.SortOrder.LayoutOrder,Padding=ao(0,6)},u)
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
function aD:NextOrder()
self.Order+=1
return self.Order end
function a4(p,q)
return a("UIListLayout",{Padding=ao(0,q),SortOrder=Enum.SortOrder.LayoutOrder,HorizontalAlignment=Enum.HorizontalAlignment.Center},p)end
function cm(p,q)
q.MouseEnter:Connect(function()
p:_tip(q)end)
q.MouseLeave:Connect(function()
p._box.W:HideTooltip(q)end)end
function cl(p,q,r,s,t,u)
local v,w=0,aE()
local function x()
if v==0 then
return end
local y,z=aC(r.Text,13,Enum.Font.GothamMedium)*1.04+12,v
local A=u()
local B=y+A<=z
local C=af(B and aj(z-y,ad(A,z*.52))or z)
w(q,"Size",d(1,0,0,B and t or t+22))
w(r,"Size",B and d(1,-C-8,1,0)or d(1,0,0,18))
w(s,"AnchorPoint",ab(1,1))
w(s,"Position",ag(1,1))
w(s,"Size",d(0,C,0,t))
return C end
p.Host:Track(q,function(y)
v=y
return x end)
return x end
function cn(p,q,r,s)
local t=a("Frame",{Name="Row",BackgroundTransparency=1,Size=d(1,0,0,q),LayoutOrder=r})
local u=f(ap(t,{Name="Label",FontFace=at,TextSize=s or 13,RichText=true,Size=d(1,-10,1,0),ZIndex=2}),{TextColor3="TextSecondary"})
local v={Row=t,Label=u}
local w,x
function v.SetControl(y,z)
w=y
y.AnchorPoint,y.Position=ab(1,.5),ag(1,.5)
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
local u=bP(s)
local v=not u and bp(s,r)
local w=13
if u or v then
local x=f(a("ImageLabel",{AnchorPoint=ab(0,.5),Position=d(0,0,.5,0),Size=b(16,16),BackgroundTransparency=1,Image=u or a_(),ScaleType=Enum.ScaleType.Fit,ZIndex=3},t),{ImageColor3="Accent"})
if v then
x.ImageRectOffset,x.ImageRectSize=v,ab(aG,aG)end
w=24 else
local x=f(a("Frame",{AnchorPoint=ab(0,.5),Position=ag(0,.5),Size=b(4,13),BorderSizePixel=0,ZIndex=3},t),{BackgroundColor3="Accent"})
al(x,2)end
local x=f(ap(t,{Text=r,TextSize=14,Position=b(w,0),Size=d(1,-w,1,0),ZIndex=3}),{TextColor3="TextPrimary"})
return t,x end
local function q(r,s,t)
local u=a("Frame",{Name=s,Size=d(1,0,0,0),AutomaticSize=Enum.AutomaticSize.Y,LayoutOrder=t},r)
bV(u,aa.CardRadius)
a("UIPadding",{PaddingTop=ao(0,aa.CardPadding),PaddingBottom=ao(0,aa.CardPadding+2),PaddingLeft=ao(0,aa.CardPadding),PaddingRight=ao(0,aa.CardPadding)},u)
a4(u,9)
return u,u end
function co(r,s,t,u,v,w,x)
local y=bq(r,s)
y.Name=u
local z,A=string.format("%s/%s/%s",r.Info.Title,tostring(s.Name),u),nil
y.Collapsed=x==true
if ay.Folds[z]~=nil then
y.Collapsed=ay.Folds[z]end
function y:SetCollapsed(B,C)
if self.Collapsed==(B==true)then
return end
self.Collapsed=B==true
if A then
A(C==true or not s:Seen())end end
s:Mount(function()
local B,C=q(nil,"Groupbox_"..u,w)
local D,E=p(C,u,v)
E.Size-=b(22,0)
local F=a("TextButton",{Name="Fold",Text="",AutoButtonColor=false,BackgroundTransparency=1,Position=b(0,-10),Size=d(1,0,1,18),ZIndex=4},D)
local G,H=bY(D,3,"TextMuted")
H.Position=d(1,-7,.5,0)
local I=a("Frame",{Name="Content",BackgroundTransparency=1,Size=d(1,0,0,0),AutomaticSize=Enum.AutomaticSize.Y,LayoutOrder=3},C)
a4(I,aa.ElementGap)
y.Card,y.Frame=B,I
local J,K=I:FindFirstChildOfClass"UIListLayout",C:FindFirstChildOfClass"UIListLayout"
local L,M=0,nil
function A(N)
local O=y.Collapsed and 0 or 1
G(O==1,N)
if not M then
K.Padding=ao()
a("UIPadding",{PaddingTop=ao(0,9)},I)
M=by(au.Move,1,1-O,function(P)
I.Visible=P>0
I.ClipsDescendants=P<1
I.AutomaticSize=P<1 and Enum.AutomaticSize.None or Enum.AutomaticSize.Y
I.Size=d(1,0,0,P<1 and af(P*L+.5)or 0)end,.002)end
if N then
return M:Snap(O)end
I.Visible=true
L=J.AbsoluteContentSize.Y/r.Scale.Scale+9
M:Set(O)end
G(not y.Collapsed,true)
if y.Collapsed then
I.Visible=false end
F.MouseButton1Click:Connect(function()
y:SetCollapsed(not y.Collapsed)
ay.Folds[z]=if y.Collapsed==(x==true)then nil else y.Collapsed
bf()
ar(y.Collapsed and"ToggleOff"or"ToggleOn")end)
B.Parent=t()end)
return y end
function cN(r,s,t,u)
local v=setmetatable({Tabs={},ActiveTab=nil,Name="Tabbox"},s.Meta)
local w,x,y,z
local A=0
local function B(C)
local D=A-6
local E=D/ad(1,#v.Tabs)
return 3+(C-1)*E,E end
local function C(D)
for E,F in ipairs(v.Tabs)do
local G=rawget(F,"Button")
if G then
local H,I=B(E)
G.Position=b(H,0)
G.Size=d(0,I,1,0)end end
local E=v.ActiveTab
if E then
local F,G=B(table.find(v.Tabs,E))
z.length=G
z:SetTarget(F)
if D then
z:Snap()end end end
local function D()
C(true)end
s:Mount(function()
local E
E,x=q(nil,"Tabbox",u)
w=a("Frame",{Name="Segments",Size=d(1,0,0,30),LayoutOrder=1},x)
bd(w,9)
y=a("Frame",{Name="Lens",BackgroundTransparency=1,Position=d(0,0,0,3),Size=d(0,0,1,-6),ZIndex=3},w)
z=bo(y,be(y,7,3,false,true),{Axis="X",Width=0,MaxStretch=16,StretchPerSpeed=.04,Squash=2,PressX=0,PressY=0})
v.Card=E
E.Parent=t()
s:Track(w,function(F)
A=F
return D end)end)
function v:AddTab(E)
local F=bq(r,s)
F.Name,F.Tabbox=E,v
function F:Show()
if v.ActiveTab==F then
return end
v.ActiveTab=F
ar"Tab"
if not w then
return end
for G,H in ipairs(v.Tabs)do
if rawget(H,"Frame")then
H.Frame.Visible=H==F
ac(H.Label,h.Hover,{TextColor3=H==F and e.TextPrimary or e.TextMuted})end end
C(false)end
ai(v.Tabs,F)
if not v.ActiveTab then
v.ActiveTab=F end
s:Mount(function()
local G=a("Frame",{Name="Tab_"..E,BackgroundTransparency=1,Size=d(1,0,0,0),AutomaticSize=Enum.AutomaticSize.Y,LayoutOrder=3,Visible=v.ActiveTab==F},x)
a4(G,aa.ElementGap)
F.Frame=G
F.Button=a("TextButton",{Name=E,Text="",AutoButtonColor=false,BackgroundTransparency=1,ZIndex=4},w)
F.Label=f(ap(F.Button,{Text=E,TextSize=12,TextXAlignment=am.Center,Size=ag(1,1),ZIndex=5}),{TextColor3=function()
return v.ActiveTab==F and e.TextPrimary or e.TextMuted end})
F.Button.MouseButton1Click:Connect(function()
F:Show()end)
if not s.Building then
C(true)end end)
return F end
return v end
function aD:AddDependencyBox()
local r,s=self,self:NextOrder()
local t=bq(self.W,self.Host)
t.Dependencies,t.Within={},self
local u=nil
local v
self:Mount(function()
v=a("Frame",{Name="DependencyBox",BackgroundTransparency=1,Size=d(1,0,0,0),AutomaticSize=Enum.AutomaticSize.Y,LayoutOrder=s,Visible=u~=false},r.Frame)
a4(v,aa.ElementGap)
t.Frame=v end)
function t:SetupDependencies(w)
t.Dependencies=w
t:Update()end
function t:Update()
local w=true
for x,y in ipairs(t.Dependencies)do
local z,A=y[1],y[2]
local B=z and z.Value
if typeof(B)=="table"then
B=B[A]and A end
if z and B~=A then
w=false
break end end
if w~=u then
u,t.Hidden=w,not w
if v then
v.Visible=w end end end
ai(g.DependencyBoxes,t)
return t end
function g:UpdateDependencyBoxes()
if self._changed then
self._changed()end
for r,s in ipairs(self.DependencyBoxes)do
s:Update()end end
local function r(s,t,u,v)
if typeof(t)=="table"then
return t elseif typeof(u)=="table"then
return u,t end
return{Text=t,[s]=u},v end
function aD:AddLabel(...)
local s,t=r("DoesWrap",...)
local u=self:Control({Type="Label",Text=s.Text or"",DoesWrap=s.DoesWrap==true},t,s,g.Labels)
local v,w=self:NextOrder(),s.Size or 13
local x
self:Mount(function()
if s.DoesWrap then
x=f(ap(nil,{Name="Label",Text=u.Text,FontFace=at,TextSize=w,RichText=true,TextWrapped=true,TextTruncate=Enum.TextTruncate.None,TextYAlignment=Enum.TextYAlignment.Top,Size=d(1,0,0,0),AutomaticSize=Enum.AutomaticSize.Y,LineHeight=1.15,LayoutOrder=v}),{TextColor3="TextSecondary"})
u.Instance=x else
local y=cn(self,ad(22,w+9),v,w)
x,u._strip=y.Label,y.Strip
x.Text=u.Text
u.Instance=y.Row end
if not u.Visible then
u.Instance.Visible=false end
u.Instance.Parent=self.Frame
u.Holder,u.TextLabel=u.Instance,x end,u)
function u:SetText(y)
u.Text=y
if x then
x.Text=y end end
return u end
function aD:AddStats(s,t)
local u,v=nil,s
if typeof(s)~="table"then
u,v=s,t end
v=v or{}
local w,x=self.Host,self.W
local y=self:Control({Type="Stats",Text=v.Text,Values={}},u,nil,u and g.Labels)
local z,A,B={},0,{}
local C,D,E=self:NextOrder(),false,0
local F=aE()
local G,H
local function I(J)
local K=B[J]
if K then
return K end
K={Name=f(ap(G,{Name="Name",FontFace=at,TextSize=13}),{TextColor3="TextSecondary"}),Value=f(ap(G,{Name="Value",TextSize=13,TextXAlignment=am.Right,TextTruncate=Enum.TextTruncate.None}),{TextColor3="TextPrimary"})}
B[J]=K
return K end
local function J(K)
if K.Rest then
K.Rest(0,0,1,0,0)end
if K.Bar then
K.Bar(0,0,1,0,0)end end
local function K()
D=false
if not G or not G.Parent or g.Unloaded then
return end
local L,M=0,v.Max or 0
if y.Text then
H=H or f(ap(G,{Name="Title",FontFace=at,TextSize=12,Size=d(1,0,0,16)}),{TextColor3="TextMuted"})
L=24 end
if H then
F(H,"Text",y.Text or"")
F(H,"Visible",y.Text~=nil)end
for N,O in ipairs(z)do
M=ad(M,O.Amount or 0)end
if v.Sort~=false and not v.Max then
table.sort(z,function(N,O)
local P,Q=N.Amount or-math.huge,O.Amount or-math.huge
if P==Q then
return N.Added<O.Added end
return P>Q end)end
local N=ae(af(E/10),1,c.BAR_CELLS)
for O,P in ipairs(z)do
local Q=I(O)
local R,S=P.Shown:match"^([%d%.,%-]+)([^%d<>&]+)$"
local T=aC(P.Shown,13,Enum.Font.GothamBold)+6
F(Q.Name,"Text",P.Name)
F(Q.Name,"Position",b(0,L))
F(Q.Name,"Size",d(1,-T-8,0,17))
F(Q.Value,"RichText",R~=nil)
F(Q.Value,"Text",if R then R..'<font transparency="0.35">'..S.."</font>"else P.Shown)
F(Q.Value,"Position",d(1,-T,0,L))
F(Q.Value,"Size",b(T,17))
local U=P.Amount and v.Bars~=false
if U then
local V=M>0 and P.Amount>0 and ae(af(N*P.Amount/M+.5),1,N)or 0
if v.Max then
Q.Rest=Q.Rest or c.Bar(G,2,"TextMuted",F)
Q.Rest(L+21,N,N,E,.78)end
Q.Bar=Q.Bar or c.Bar(G,3,bb,F)
Q.Bar(L+21,V,N,E,v.Max and 0 or aj(.6,(O-1)*.2))else
J(Q)end
L+=U and 33 or 25 end
for O,P in ipairs(B)do
F(P.Name,"Visible",O<=#z)
F(P.Value,"Visible",O<=#z)
if O>#z then
J(P)end end
F(G,"Size",d(1,0,0,ad(0,L-8)))
F(G,"Visible",y.Visible and L>0)end
local function L()
if D or not G then
return end
D=true
w:Shown(K)end
self:Mount(function()
G=a("Frame",{Name="Stats",BackgroundTransparency=1,Size=d(1,0,0,0),LayoutOrder=C},self.Frame)
y.Instance,y.Holder=G,G
w:Track(G,function(M)
E=M
return K end)
an.Bind(G,L)end,y)
function y:Set(M,N,O)
M=tostring(M)
local P
for Q,R in ipairs(z)do
if R.Name==M then
P=Q end end
y.Values[M]=N
if N==nil then
if P then
table.remove(z,P)end
return L()end
local Q=typeof(N)=="number"and N==N and ah(N)<math.huge and N or nil
O=tostring(O or(Q and af(Q*100+.5)/100 ..(v.Suffix or""))or N)
local R=z[P]
if not R then
A+=1
R={Name=M,Added=A}
ai(z,R)elseif R.Amount==Q and R.Shown==O then
return end
R.Amount,R.Shown=Q,O
L()end
function y:Remove(M)
y:Set(M)end
function y:Clear()
z={}
table.clear(y.Values)
L()end
function y:SetText(M)
y.Text=M
L()end
function y:SetVisible(M)
y.Visible=M
L()end
return y end
function c.Divider(s,t,u)
local v,w=a("Frame",{Name="Divider",BackgroundTransparency=1,Size=d(1,0,0,t and 16 or 10)}),9
for x,y in pairs(u)do
v[x]=y end
v.Parent=s
if t then
w=aC(t,12,Enum.Font.GothamMedium)/2+9
f(ap(v,{Text=t,FontFace=at,TextSize=12,TextXAlignment=am.Center,Size=ag(1,1),ZIndex=3}),{TextColor3="TextMuted"})end
for x=0,1 do
local y=f(a("Frame",{AnchorPoint=ab(x,.5),Position=d(x,0,.5,0),Size=d(.5,-w,0,1),BackgroundTransparency=.55,BorderSizePixel=0},v),{BackgroundColor3="Rim"})
a("UIGradient",{Rotation=x==0 and 0 or 180,Transparency=aN(0,1,1,.3)},y)end
if t then
return v end
local x=f(a("Frame",{AnchorPoint=ab(.5,.5),Position=ag(.5,.5),Size=b(4,4),BackgroundTransparency=.15,BorderSizePixel=0},v),{BackgroundColor3="Accent"})
al(x,1)
return v end
function aD:AddDivider(s)
local t=typeof(s)=="table"and s or{Text=s}
local u,v,w=t.MarginTop or t.Margin or 0,t.MarginBottom or t.Margin or 0,self:NextOrder()
local x=self:Control({Type="Divider",Text=t.Text,MarginTop=u,MarginBottom=v},nil,t)
self:Mount(function()
local y=self.Frame
if u+v>0 then
y=a("Frame",{Name="Margins",BackgroundTransparency=1,Size=d(1,0,0,(t.Text and 16 or 10)+u+v),LayoutOrder=w},y)end
local z=c.Divider(y,t.Text,{LayoutOrder=w,Position=u>0 and b(0,u)or nil})
x.Holder=y==self.Frame and z or y
if not x.Visible then
x.Holder.Visible=false end end,x)
return x end
local s=1.6
local t={}
c.Button=t
function t.Color(u)
if c.Painted.Buttons then
return aq(1,1,1)end
return u.Risky and not u.Disabled and e.Danger or e.LensTint end
function t.Clear(u)
if u.Disabled then
return.95 end
return c.Painted.Buttons and.15 or u.Risky and.82 or.83 end
function t.Rim(u)
return u.Disabled and.9 or u.Risky and.55 or.76 end
function t.Light(u)
return u.Risky and e.Danger or e.Accent end
function t.Text(u)
return u.Risky and c.RiskyText()or e.TextPrimary end
function aD:AddButton(...)
local u,v=self.W,self:NextOrder()
local w
local x={}
local function y()
local z=0
for A,B in ipairs(x)do
if B.Visible then
z+=1 end end
for A,B in ipairs(x)do
local C=B.Visible and rawget(B,"Holder")
if C then
C.Size=d(1/z,-(8*(z-1))/z,1,0)end end
w.Visible=z>0 end
local function z(A,B)
local C=self:Control({Type=x[1]and"SubButton"or"Button",Text=A.Text or"Button",Func=A.Func or A.Callback,Risky=A.Risky==true,DoubleClick=A.DoubleClick==true,Icon=A.Icon or A.IconName},B,A,g.Buttons)
local D=#x+1
local E,F,G,H
local function I()
if H then
H:Destroy()end
H=aH(C.Holder,C.Icon,nil,15,4)
if H then
H.Position=d(0,18,.5,0)
f(H,{ImageColor3=function()
return t.Text(C)end,ImageTransparency=function()
return C.Disabled and.55 or 0 end})end
E.Position=b(H and 30 or 6,0)
C._fit()end
local function J()
if not w then
w=a("Frame",{Name="Buttons",BackgroundTransparency=1,Size=d(1,0,0,32),LayoutOrder=v},self.Frame)
a("UIListLayout",{FillDirection=Enum.FillDirection.Horizontal,SortOrder=Enum.SortOrder.LayoutOrder,Padding=ao(0,8)},w)end
local K=f(a("TextButton",{Name="Button",Text="",AutoButtonColor=false,BorderSizePixel=0,LayoutOrder=D,ClipsDescendants=true,Visible=C.Visible}),{BackgroundColor3=function()
return t.Color(C)end,BackgroundTransparency=function()
return t.Clear(C)end})
an.Corner(K,9,"ButtonCorner",9)
f(a("UIGradient",{Transparency=aN(0,0,1,.2)},K),aW("Buttons",90))
F=f(an.Border(K),{Color=C.Risky and"Danger"or"Rim"})
E=f(ap(K,{Text=C.Text,TextSize=13,TextXAlignment=am.Center,Size=d(1,-12,1,0),Position=b(6,0),ZIndex=4}),{TextColor3=function()
return t.Text(C)end})
local function L()
E.TextTransparency=C.Disabled and.55 or 0
if H then
H.ImageTransparency=E.TextTransparency end
F.Transparency=t.Rim(C)
K.BackgroundColor3,K.BackgroundTransparency=t.Color(C),t.Clear(C)end
L()
C._paint=L
local M
local function N(O)
if not M and O then
M=c.Grain(K,3,K.AbsoluteSize.X/u.Scale.Scale-8,25,328,c.ENDS,{ImageColor3=function()
return t.Light(C)end})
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
ac(K,h.Hover,{BackgroundColor3=R and t.Light(C)or t.Color(C),BackgroundTransparency=R and 0 or t.Clear(C)-(O and.1 or 0)})
ac(E,h.Hover,{TextColor3=R and aB()or t.Text(C)})
if H then
ac(H,h.Hover,{ImageColor3=R and aB()or t.Text(C)})end
if M then
M.ImageColor3=R and aB()or t.Light(C)end end
local R,S
local function T(U)
if not S then
if U==0 then
return end
local V=a("UIScale",{},K)
S=by(au.Quick,au.Give,0,function(W)
V.Scale=1-W*.035 end,.004)end
S:Set(U)
if U==1 then
S.velocity+=20 end end
local function U()
G=nil
E.Text=C.Text
ac(E,h.Hover,{TextColor3=t.Text(C)})
ac(R,h.Exit,{Size=d(0,0,0,2)})end
K.MouseEnter:Connect(function()
if not C.Disabled then
O=true
ac(K,h.Hover,{BackgroundTransparency=t.Clear(C)-.1})
ac(F,h.Hover,{Transparency=.15,Color=t.Light(C)})
N(true)
ar"Hover"end
C:_tip(K)end)
K.MouseLeave:Connect(function()
O=false
Q(false)
ac(K,h.Leave,{BackgroundTransparency=t.Clear(C)})
ac(F,h.Leave,{Transparency=t.Rim(C),Color=C.Risky and e.Danger or e.Rim})
N(false)
T(0)
u:HideTooltip(K)end)
K.MouseButton1Down:Connect(function()
if C.Disabled then
return end
T(1)
Q(true)end)
K.MouseButton1Up:Connect(function()
T(0)
Q(false)end)
K.MouseButton1Click:Connect(function()
if C.Disabled then
return end
c2(K,3)
ar(C.Risky and"Close"or"Press")
if C.DoubleClick and not G then
local V={}
G=V
E.Text="Click again to confirm"
ac(E,h.Hover,{TextColor3=e.Warning})
R=R or f(a("Frame",{Name="Fuse",AnchorPoint=ab(.5,1),Position=d(.5,0,1,0),BorderSizePixel=0,ZIndex=4},K),{BackgroundColor3="Warning"})
R.Size=d(1,0,0,2)
ac(R,TweenInfo.new(s,Enum.EasingStyle.Linear),{Size=d(0,0,0,2)})
as(s,function()
if G==V then
U()end end)
return end
if G then
U()end
if A.Confirm then
return u:Ask({Title=C.Text,Text=A.Confirm,Buttons={"Cancel",{Text=C.Text,Risky=C.Risky,Primary=true,Func=C.Func}}},K)end
g:SafeCallback(C.Func)end)
C.Holder,C._field,C._words,C._inset,C._taken=K,K,E,4,6
function C._fit()
E.Size=d(1,-E.Position.X.Offset-C._taken,1,0)end
if C.Icon then
I()end
K.Parent=w
y()end
function C:SetText(K)
C.Text=K
if E and not G then
E.Text=K end end
function C:SetIcon(K)
C.Icon=K
if E then
I()end end
function C:SetVisible(K)
j.SetVisible(C,K)
if E then
y()end end
function C:AddButton(...)
C.SubButton=z(r("Func",...))
return C.SubButton end
function C._gone()
aQ(x,C)
if C.Type=="Button"then
for K,L in ipairs(table.clone(x))do
L:Destroy()end end
if w and x[1]then
y()elseif w then
w:Destroy()end end
ai(x,C)
self:Mount(J,C)
return C end
return z(r("Func",...))end end
bg.Settings=function(i,j,k)
local l=i.W
local m=(l.Level or 1)+1
local n=setmetatable({Level=m,OpenPopup=function(n,o,p,q,r)
l:OpenPopup(o,p,q,r or m)end,ClosePopup=function(n,o)
l:ClosePopup(o or m)end},{__index=l,__newindex=l})
local o=bZ(n)
local p=bq(n,o)
p.Type,p.Parent,p.Within,p.Width="Settings",j,i,k.Width
local q,r,s,t,u
local function v(w)
s.Parent,s.Visible,s.Position,s.Size=n.Overlay,w,b(-4000,0),b(aj(p.Width or 250,n.Holder.Size.X.Offset-16),40)end
function o.Attach()
v(not o.Scope.hidden)end
local function w()
return math.ceil(t.AbsoluteContentSize.Y/n.Scale.Scale)+24 end
i:Mount(function()
q=f(a("TextButton",{Name="Gear",Text="",AutoButtonColor=false,BackgroundTransparency=.84,BorderSizePixel=0,TextSize=12,Size=b(24,24),LayoutOrder=700,ZIndex=5},j:_strip()),{BackgroundColor3="LensTint",TextColor3="TextSecondary",FontFace=aX.Bold.FontFace})
al(q,7)
f(a("UIStroke",{ApplyStrokeMode=Enum.ApplyStrokeMode.Border,Transparency=.55},q),{Color="Rim"})
r=aH(q,"settings",nil,15,5)
if r then
r.Position=ag(.5,.5)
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
a("UIPadding",{PaddingTop=ao(0,12),PaddingLeft=ao(0,12),PaddingRight=ao(0,12)},s)
t=a4(s,aa.ElementGap)
p.Frame,p.Holder,p.Container=s,s,s
t:GetPropertyChangedSignal"AbsoluteContentSize":Connect(function()
if not u then
return end
s.CanvasSize=b(0,w())
u.Resize(w())end)end)
function p:Open()
i.Host:Build()
if u or not q or j.Disabled then
return end
o.Scope.hidden=false
o:Build()
v(true)
cB(o.Scope)
o:CatchUp()
local x,y=s.Size.X.Offset,aj(w(),n.Holder.Size.Y.Offset-40)
s.CanvasSize=b(0,w())
local z=a("Frame",{Name="SettingsCard",Size=b(x,0),ClipsDescendants=true})
bc(z,12,30)
n:PlacePopup(z,q,8,y)
s.Parent,s.Position,s.Size=z,d(),ag(1,1)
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
for x,y in ipairs{g.Toggles,g.Options,g.Labels,g.Buttons}do
for z,A in pairs(table.clone(y))do
if A._box and A._box.Host==o then
A:Destroy()end end end
for x,y in ipairs(table.clone(g.DependencyBoxes))do
if y.Host==o then
aQ(g.DependencyBoxes,y)end end
aQ(j.Addons,p)
aQ(bO,o.Scope)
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
local r=f(a("Frame",{Name="Switch",Size=b(i,j),BorderSizePixel=0,LayoutOrder=1000,ZIndex=3}),{BackgroundColor3="Field",BackgroundTransparency=cb})
an.Corner(r,m,"SwitchCorner",m)
local s=f(a("UIStroke",{},r),{Color=bA})
local t=cd(r,k,nil,6)
an.Corner(t,n,"SwitchCorner",m)
local u,v,w
local x=c.Lit(q,cC)
local function y()
u=cc(r,4,x,"Toggles")
v=u:FindFirstChildOfClass"UIGradient"
an.Corner(u,m,"SwitchCorner",m)
u.Size=ag(1,1)
u.BackgroundTransparency=1
w=ci(u,5,cJ,.1)
w.from=64
w.Label.Size=b(20,20)
w:Fit(26)
w:Draw()end
local z,A,B=q.Value and 1 or 0,0,0
local C=aE()
local function D()
local E=aj(6,ah(A)*1.2)+B*5
local F=l+(k-l)*z
local G=F-2*z+E
local H=F-aj(3,E*.3)
local I=j/2
local J=I+(i-j)*z+(.5-ae(z,0,1))*B*5
C(t,"Position",b(J,j/2))
C(t,"Size",b(G,H))end
local E=by(520,au.Give,z,function(E,F)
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
F=by(au.Quick,au.Give,0,function(L)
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
local s=a("Frame",{Name="Checkbox",Size=b(20,20),LayoutOrder=1000,ZIndex=3})
bd(s,7,true)
local t=c.Lit(r,cC)
local u=cc(s,4,t,"Toggles")
u.AnchorPoint,u.Position=ab(.5,.5),ag(.5,.5)
an.Corner(u,7,"ButtonCorner",9)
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
z.render(true)end
q.SetControl(s,20)
return z end
function aD:AddToggle(q,r)
r=r or{}
local s,t=self.W,self.Host
local u=self:Control({Type="Toggle",Value=r.Default==true,Text=r.Text or tostring(q),Risky=r.Risky==true},q,r,g.Toggles)
local v=r.Checkbox==true or g.ForceCheckbox
local w=self:NextOrder()
local x,y
local function z()
if u.Risky then
return c.RiskyText()end
return u.Value and e.TextPrimary or e.TextSecondary end
local function A()
x.Label.TextTransparency=u.Disabled and.5 or 0
y.dim()end
self:Mount(function()
x=cn(self,30,w)
x.Label.Text=u.Text
f(x.Label,{TextColor3=z})
y=if v then p(x,u)else o(x,u)
local B=f(a("TextButton",{Name="Hitbox",Text="",AutoButtonColor=false,AnchorPoint=ab(.5,.5),Position=ag(.5,.5),Size=d(1,8,1,6),BackgroundTransparency=1,BorderSizePixel=0,ZIndex=1},x.Row),{BackgroundColor3="LensTint"})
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
if u.Disabled or not aL(D)then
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
bh(u)
if u._synced then
g:UpdateKeybindFrame()end end
function u:SetText(B)
u.Text=B
if x then
x.Label.Text=B end end
return u end
function aD:AddCheckbox(q,r)
return self:AddToggle(q,bv(r or{},{Checkbox=true}))end end
local b_
do
local function i()
return an.Get("SliderHeight",20)end
local function j()
return af(i()/2)end
function b_(k)
k.CornerRadius=ao(0,af(i()*.35+.5))end
local function k(l)
l.CornerRadius=ao(0,af(i()*.2+.5))end
local function l(m,n,o,p,q)
local r,s=m.W,m.Host
local t=n.Compact
local u=a("Frame",{Name="Slider",BackgroundTransparency=1,LayoutOrder=p})
local v,w=i(),j()
local x,y=0,0
local function z()
if not t then
return end
local A=ad(aC(q(n.Min),12,Enum.Font.GothamBold),aC(q(n.Max),12,Enum.Font.GothamBold))
x=ad(62,aC(n.Text,13,Enum.Font.GothamMedium)+10)
y=A+16+8 end
z()
local A=f(ap(u,{Name="Label",Text=n.Text,FontFace=at,TextSize=13,Size=t and d(0,x,1,0)or d(1,-90,0,18),ZIndex=2}),{TextColor3="TextSecondary"})
local B=f(ap(u,{Name="Value",TextSize=12,FontFace=bj,TextTruncate=Enum.TextTruncate.None,TextXAlignment=am.Right,AnchorPoint=ab(1,t and.5 or 0),Position=t and d(1,0,.5,0)or d(1,0,0,0),ZIndex=2}),{TextColor3="TextPrimary"})
local C=f(a("Frame",{Name="Tube",AnchorPoint=ab(0,t and.5 or 1),Position=t and d(0,x,.5,0)or d(0,0,1,0),Size=d(1,-x-y,0,v),BorderSizePixel=0,ZIndex=2},u),{BackgroundColor3="Field",BackgroundTransparency=cb})
an.Bind(a("UICorner",{},C),b_)
f(a("UIStroke",{Transparency=.78},C),{Color=bA})
local D=c.Lit(n,cX)
local E=cc(C,3,D,"Sliders")
an.Bind(a("UICorner",{},E),b_)
local F=ci(E,4,cK,.1)
local G=cd(C,v-4,nil,6)
an.Bind(a("UICorner",{},G),k)
local H,I
local J=aE()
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
N=aC(P,12,Enum.Font.GothamBold)+4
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
H=f(ap(C,{Name="Bubble",Text=M,TextSize=11,TextTruncate=Enum.TextTruncate.None,TextXAlignment=am.Center,AnchorPoint=ab(.5,1),Size=b(N+12,20),BackgroundTransparency=0,BorderSizePixel=0,ZIndex=8}),{BackgroundColor3="Accent",TextColor3=aB})
al(H,6)
I=a("UIScale",{Scale=0},H)end
ac(I,Q and h.Enter or h.Exit,{Scale=Q and 1 or 0})end
local Q=a("TextButton",{Name="Hitbox",Text="",AutoButtonColor=false,BackgroundTransparency=1,Position=b(0,-4),Size=d(1,0,1,8),ZIndex=10},C)
local R=aE()
local S,T=false,false
local U,V
local W,X=0,0
local Y=0
local Z,_=0,0
local aA,aR=0,0
local a5,a6=0,0
local bi=0
local function br()
local b0=w+4
local cp=af(b0*(1-W)+.5)
J(E,"Size",d(W,cp,1,0))
F:Fit(W*bi+cp,v)
local cq=aj(4,ah(X)/160)
local cr=(W>.5 and 1 or-1)*a5-math.sign(X)*cq/2
J(G,"Position",d(W,cp-b0/2+cr,.5,0))
J(G,"Size",b(w+aA*3+cq-a5*2,v-4+aA*2-cq*.3+a5))
if H then
J(H,"Position",d(W,cp-b0/2,0,-5))end
for cO,cP in ipairs(K)do
local cQ=cP.Pct<=W+.001
cP.Lit=cQ
R(cP.Frame,"BackgroundColor3",cQ and e.Knob or e.Rim)
R(cP.Frame,"BackgroundTransparency",cQ and 1 or.6)end end
s:Track(C,function(b0)
bi=b0
return br end)
local b0
if t then
s:Track(u,function(cp)
b0=function()
local cq=af(ae(cp-y-56,0,x))
J(A,"Size",d(0,ad(0,cq-8),1,0))
J(C,"Position",d(0,cq,.5,0))
C.Size=d(1,-cq-y,0,v)end
return b0 end,true)end
local function cp()
z()
if b0 then
b0()end end
local cq=v
local cr=aw.Room*aS()
an.Bind(u,function()
v,w=i(),j()
u.Size=d(1,0,0,t and ad(26,v)or 26+v)
if cr~=aw.Room*aS()then
cr=aw.Room*aS()
cp()
local cO=M
if cO then
M=nil
O(cO)end end
if v==cq then
return end
cq=v
C.Size=d(1,C.Size.X.Offset,0,v)
L()
br()end)
local function cO(cP)
if n.Max==n.Min then
return 0 end
return ae((cP-n.Min)/(n.Max-n.Min),0,1)end
W=cO(n.Value)
local function cP(cQ)
if not V then
return cQ end
local cR=cQ*V
local cS=af(cR+.5)
local cT=(cR-cS)*2
return(cS+math.sign(cT)*ah(cT)^2.2/2)/V end
local cQ={Whole=true}
function cQ:Step(cR)
local cS=ad(1,bi-w-4)
local cT,c8=cO(n.Value),0
if U then
cT=cP(ae(U,0,1))
Y+=((cT-W+Z)*cS/cR-Y)*(1-math.exp(-cR/.04))
Z,_=ak.Solve(Z,_,0,1400,1,cR)
W,X=cT+Z,Y+_*cS
c8=aj(1,ad(-U,U-1,0)*cS/40)else
local c9
W,c9=ak.Solve(W,X/cS,cT,au.Move,au.Give,cR)
X=c9*cS
if W<0 or W>1 then
W,a6,X=ae(W,0,1),a6+aj(8,ah(X)/40),0 end end
local c9=T and 1 or S and.4 or 0
aA,aR=ak.Solve(aA,aR,c9,T and au.Quick or au.Move,au.Give,cR)
a5,a6=ak.Solve(a5,a6,c8,au.Quick,au.Give,cR)
if ah(W-cT)*cS>.15 or ah(X)>3 or ah(_)*cS>3 or ah(aA-c9)+ah(a5-c8)>.02 or ah(aR)+ah(a6)>.4 then
return true end
W,X,Z,_,aA,aR,a5,a6=cT,0,0,0,c9,0,c8,0
return false end
function cQ:Render()
F.drive=T and 3+aj(15,ah(X)/40)or nil
br()end
local cR=0
local function cS(cT)
local c8,c9=C.AbsolutePosition.X,C.AbsoluteSize.X
if c9<=0 then
return end
local da=(w+4)/2*r.Scale.Scale
local db=U
U=(cT-cR-c8-da)/ad(1,c9-da*2)
if db and(U>=1 and db<1 or U<=0 and db>0)then
a6+=aj(8,ah(X)/40)
ar"End"end
n:SetValue(n.Min+(n.Max-n.Min)*ae(U,0,1))
ak.Wake(cQ)end
local function cT(c8,c9)
local da=af((n.Max-n.Min)*10^n.Rounding+.5)
V=da>=1 and bi/da>=10 and da or nil
local db=W
U,Y=W,0
cR=c8-C.AbsolutePosition.X-((w+4)/2+W*(bi-w-4))*r.Scale.Scale
if not c9 then
cR=0
cS(c8)end
Z,_=db-cP(ae(U,0,1)),c9 and 0 or X/ad(1,bi-w-4)end
local function c8(c9)
T=c9
ar(c9 and"Press"or"ToggleOff")
F:Hold(c9)
P(c9)
ak.Wake(cQ)end
Q.MouseEnter:Connect(function()
S=true
if not n.Disabled then
F:Hover(true)end
ar"Hover"
ak.Wake(cQ)
n:_tip(Q)end)
Q.MouseLeave:Connect(function()
S=false
F:Hover(false)
ak.Wake(cQ)
r:HideTooltip(Q)end)
Q.InputBegan:Connect(function(c9)
if not aL(c9)or n.Disabled or T then
return end
local da=c9.UserInputType==Enum.UserInputType.Touch
local db,dc=c9.Position,nil
local dd=C.AbsolutePosition.X+((w+4)/2+W*(bi-w-4))*r.Scale.Scale
local de=ah(db.X-dd)<=(w/2+(da and 14 or 3))*r.Scale.Scale
local function df(dg)
dc=da and Q:FindFirstAncestorWhichIsA"ScrollingFrame"
if dc then
dc.ScrollingEnabled=false end
c8(true)
cT(dg,de)end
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
cS(dh.X)end end,function(dh,di)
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
if n.Disabled or c9 or o.AllowRightClickInput==false then
return end
c9=a("TextBox",{Name="Number",BackgroundTransparency=1,TextXAlignment=am.Right,TextSize=12*aS(),FontFace=aw.Bold,TextColor3=bb(),Text=string.format("%."..n.Rounding.."f",n.Value),ClearTextOnFocus=false,AnchorPoint=B.AnchorPoint,Position=B.Position,Size=b(ad(64,N),18),ZIndex=12},u)
a("Frame",{BackgroundColor3=bb(),BorderSizePixel=0,AnchorPoint=ab(1,1),Position=ag(1,1),Size=b(ad(28,N),1),ZIndex=12},c9)
B.Visible=false
c9.FocusLost:Connect(function()
local db=tonumber((c9.Text:gsub("[^%d%.%-]","")))
c9:Destroy()
c9,B.Visible=nil,true
if db then
n:SetValue(db)end end)
c9:CaptureFocus()
c9.CursorPosition,c9.SelectionStart=#c9.Text+1,1 end)
local db={Holder=u,Label=A,Refit=cp}
function db.range()
cp()
L()
br()end
function db.show(dc)
O(q(n.Value))
if U then
return end
if dc then
if W~=cO(n.Value)then
ak.Wake(cQ)end else
W,X=cO(n.Value),0
br()end end
function db.changed(dc)
if dc then
F:Wake(1.2)end
if T then
ar("Tick",.9+.25*cO(n.Value))end end
function db.disable(dc)
A.TextTransparency=dc and.5 or 0
B.TextTransparency=dc and.5 or 0
E:FindFirstChildOfClass"UIGradient".Color=D()
E.BackgroundTransparency=dc and.6 or 0
F:Show(not dc,true)
G.BackgroundTransparency=dc and.3 or 0 end
return db end
function aD:AddSlider(m,n)
n=n or{}
local o=self.Host
local p=self:Control({Type="Slider",Min=n.Min or 0,Max=n.Max or 100,Rounding=n.Rounding or 0,Suffix=n.Suffix or"",Prefix=n.Prefix or"",Text=n.Text or tostring(m),Compact=n.Compact==true,HideMax=n.HideMax},m,n,g.Options)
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
bh(p)end end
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
function g:DropdownDivider(i)
return{DropdownDivider=true,Title=i}end
do
local i=g.IsMobile and 37 or 32
local j=38
local k=7
local l=8
function aD:AddDropdown(m,n)
n=n or{}
local o=self.W
local p=self:Control({Type="Dropdown",Values=n.Values or{},Multi=n.Multi==true,AllowNull=n.AllowNull==true,SpecialType=n.SpecialType,Text=n.Text,DragSelect=n.DragSelect==true,ValueImages=n.ValueImages or{},FormatValue=n.FormatValue,FormatListValue=n.FormatListValue,FormatDisplayValue=n.FormatDisplayValue,DefaultValues=n.Values},m,n,g.Options)
local q,r=self:NextOrder(),n.Text~=nil
local function s()
local t,u={},p.FormatListValue or p.FormatValue
local function v(w,x,y,z)
y=tostring(if u then u(x)else y)
local A=if u then y:gsub("<.->","")else y
ai(t,{Key=w,Raw=x,Label=y,Plain=A,Image=p.ValueImages[w]or p.ValueImages[x]or z or nil})end
if p.SpecialType=="Player"then
for w,x in ipairs(aU:GetPlayers())do
if x~=aU.LocalPlayer or n.ExcludeLocalPlayer==false then
v(x.Name,x,x.DisplayName,n.EnablePlayerImages and"rbxthumb://type=AvatarHeadShot&id="..x.UserId.."&w=48&h=48")end end elseif p.SpecialType=="Team"then
for w,x in ipairs(aI"Teams":GetTeams())do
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
local z=aH(w,x,nil,18,4)
if not z then
return nil end
z.Position=d(0,y,.5,0)
if z.ImageRectSize.X>0 then
z.ImageColor3=e.TextSecondary else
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
H(n.Placeholder or"Select...",e.TextMuted)else
local L=table.concat(J,", ")
if#J>1 and aC(L,13,Enum.Font.GothamMedium)>E+A.Size.X.Offset-4 then
L=#J.." picked"end
H(L,e.TextPrimary)end end
local J
local function K()
I()
if J then
J()end
bh(p)end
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
S=ad(S,aj(320,aC(U.Plain,13,Enum.Font.GothamMedium)*1.05+62+R))end end
S=math.ceil(S)
local T=p.Multi and#N>1 and j or 0
local U=n.MaxVisibleDropdownItems
U=if U then ae(U,1,ad(3,(o.Holder.Size.Y.Offset-120)//i))else k
local V=aj(#N,U)*i
local W=12+P+ad(V,i)+T
local X=a("Frame",{Name="DropdownDrawer",Size=b(S,0),ClipsDescendants=true,ZIndex=1},nil)
bc(X,12,40)
o:PlacePopup(X,y,6,W)
local Y
if O then
local Z=aH(X,"search",nil,15,3)
if Z then
Z.Position=b(21,22)
f(Z,{ImageColor3="TextMuted"})end
f(a("Frame",{Position=b(10,P+1),Size=d(1,-20,0,1),BackgroundTransparency=.82,BorderSizePixel=0,ZIndex=3},X),{BackgroundColor3="Rim"})
Y=f(a("TextBox",{BackgroundTransparency=1,Position=b(36,4),Size=d(1,-46,0,P-2),Text="",PlaceholderText="Search",FontFace=at,TextSize=13,TextXAlignment=am.Left,ClearTextOnFocus=false,ZIndex=3},X),{TextColor3="TextPrimary",PlaceholderColor3="TextMuted",FontFace=aX.Medium.FontFace})
aV(Y)end
local Z=a("ScrollingFrame",{BackgroundTransparency=1,BorderSizePixel=0,Position=b(0,6+P),Size=d(1,0,1,-(12+P+T)),CanvasSize=d(),ScrollBarThickness=2,ScrollingDirection=Enum.ScrollingDirection.Y,ZIndex=2},X)
f(Z,{ScrollBarImageColor3="Accent"})
local _=a("Frame",{BackgroundTransparency=1,Position=b(6,0),Size=d(1,-12,0,i),Visible=false,ZIndex=2},Z)
local aA=f(a("Frame",{AnchorPoint=ab(.5,.5),Position=ag(.5,.5),Size=ag(1,1),BackgroundTransparency=.92,BorderSizePixel=0,ZIndex=2},_),{BackgroundColor3="LensTint"})
al(aA,8)
local aR=bo(_,aA,bM.ListLens)
local a5=cx{{aA,"BackgroundTransparency"}}
a5(0)
local a6
local bi=W-(12+P+T)
local br,b0,cp,cq={},{},{},{}
J=function()
for cr,cO in pairs(cq)do
cO()end end
local cr=p.Multi and p.DragSelect and not g.IsMobile
local function cO(cP,cQ)
local cR=p.Value
local function cS(cT)
local c8=ae((cT.Y-Z.AbsolutePosition.Y+Z.CanvasPosition.Y)//(i*o.Scale.Scale)+1,1,#b0)
p.Value=table.clone(cR)
for c9=aj(cP,c8),ad(cP,c8)do
local da=b0[c9].Key
if da~=nil and not p.DisabledValues[da]then
p.Value[da]=not cR[da]or nil end end
I()
if J then
J()end end
cS(cQ.Position)
aO(cQ,cS,K)end
local function cP(cQ)
local cR=b0[cQ]
local cS=(cQ-1)*i
if cR.Divider then
return ai(br,(c.Divider(Z,cR.Title,{Position=b(12,cS),Size=d(1,-24,0,i),ZIndex=3})))end
local cT=a("TextButton",{Name=cR.Label,Text="",AutoButtonColor=false,BackgroundTransparency=1,Position=b(6,cS),Size=d(1,-12,0,i),ZIndex=3},Z)
ai(br,cT)
local c8=p.DisabledValues[cR.Key]
local c9=cR.Image and v(cT,cR.Image,19)
if c9 and c8 then
c9.ImageTransparency=.55 end
local da=ap(cT,{Text=cR.Label,FontFace=at,TextSize=13,RichText=cR.Label~=cR.Plain or nil,Position=b(10+R,0),Size=d(0,S-52-R,1,0),TextColor3=t(cR.Key)and e.TextPrimary or e.TextSecondary,TextTransparency=c8 and.55 or 0,ZIndex=4})
local db,dc
local function dd()
db=be(cT,8,2)
db.Size,db.BackgroundTransparency=d(1,0,1,-2),1
dc=bC(cT,4,20,20,6)
dc.Position=d(0,S-30,.5,0)
local de=aH(dc,"check",nil,14,5)
if de then
de.Position,de.ImageColor3=ag(.5,.5),aB()end end
local de
local function df(dg)
local dh=t(cR.Key)
if dh==de then
return end
de=dh
local di=dh and e.TextPrimary or e.TextSecondary
if dh and not db then
dd()end
if db then
dc.Visible=dh
local dj=dh and ce()or 1
if dg then
db.BackgroundTransparency=dj else
ac(db,h.Hover,{BackgroundTransparency=dj})end end
if dg then
da.TextColor3=di else
ac(da,h.Hover,{TextColor3=di})end end
df(true)
cq[cQ]=df
cT.MouseEnter:Connect(function()
aR:SetTarget(cS)
if not _.Visible then
aR:Snap()end
_.Visible=true
if not a6 then
a5(1,h.Hover)end
a6=cQ
if not t(cR.Key)then
ac(da,h.Hover,{TextColor3=e.TextPrimary})end end)
cT.MouseLeave:Connect(function()
task.defer(function()
if a6~=cQ or not cT.Parent then
return end
a6=nil
a5(0,h.Leave)end)
if not t(cR.Key)then
ac(da,h.Leave,{TextColor3=e.TextSecondary})end end)
if cr then
return cT.InputBegan:Connect(function(dg)
if not c8 and dg.UserInputType==Enum.UserInputType.MouseButton1 then
cO(cQ,dg)end end)end
cT.MouseButton1Click:Connect(function()
if c8 then
return end
if p.Multi then
p.Value[cR.Key]=(not p.Value[cR.Key])or nil
K()else
if p.Value==cR.Key and p.AllowNull then
p.Value=nil else
p.Value=cR.Key end
K()
o:ClosePopup()end end)end
local function cQ()
local cR=ad(0,#b0*i-bi)
local cS=ae(Z.CanvasPosition.Y/o.Scale.Scale,0,cR)
local cT=ad(1,af(cS/i)-1)
local c8=aj(#b0,math.ceil((cS+bi)/i)+2)
for c9=cT,c8 do
if not cp[c9]then
cp[c9]=true
cP(c9)end end end
local cR
local function cS(cT)
for c8,c9 in ipairs(br)do
c9:Destroy()end
table.clear(br)
table.clear(b0)
table.clear(cp)
table.clear(cq)
local c8=cT and cT~=""and cT:lower()or nil
local c9
for da,db in ipairs(N)do
if c8 and db.Divider then
c9=db elseif not c8 or db.Plain:lower():find(c8,1,true)then
if c9 then
ai(b0,c9)end
c9=nil
ai(b0,db)end end
Z.CanvasSize=b(0,#b0*i)
cQ()
if#b0==0 and not cR then
cR=f(ap(Z,{FontFace=at,TextSize=13,TextXAlignment=am.Center,Size=d(1,0,0,i),ZIndex=4}),{TextColor3="TextMuted"})end
if cR then
cR.Visible,cR.Text=#b0==0,c8 and"Nothing found"or"Nothing here yet"end end
Z:GetPropertyChangedSignal"CanvasPosition":Connect(cQ)
cS(nil)
if Y then
Y:GetPropertyChangedSignal"Text":Connect(function()
_.Visible,a6=false,nil
a5(0)
cS(Y.Text)end)end
if T>0 then
local function cT(c8,c9,da)
local db=f(a("TextButton",{Name=c8,Text=c8,AutoButtonColor=false,BackgroundTransparency=.88,BorderSizePixel=0,TextSize=12,AnchorPoint=ab(c9,1),Position=d(c9,6-12*c9,1,-6),Size=d(.5,-9,0,T-8),ZIndex=4},X),{TextColor3="TextPrimary",BackgroundColor3="LensTint",FontFace=aX.Bold.FontFace})
al(db,8)
f(a("UIStroke",{ApplyStrokeMode=Enum.ApplyStrokeMode.Border,Transparency=.6},db),{Color="Rim"})
db.MouseEnter:Connect(function()
ac(db,h.Hover,{BackgroundTransparency=.78})end)
db.MouseLeave:Connect(function()
ac(db,h.Leave,{BackgroundTransparency=.88})end)
aV(db)
db.MouseButton1Click:Connect(da)end
local function c8(c9)
local da=false
for db,dc in ipairs(b0)do
if not dc.Divider and t(dc.Key)~=c9 and not p.DisabledValues[dc.Key]then
p.Value[dc.Key],da=c9 or nil,true end end
if da then
K()end end
cT("Pick all",0,function()
c8(true)end)
cT("Clear",1,function()
c8(false)end)end
ac(z,h.Hover,{Transparency=.35})
B(true)
local cT=h.Pour(o,X,y,S,W)
o:OpenPopup(cT.Shell,function()
L,J=false,nil
ac(z,h.Leave,{Transparency=p.Disabled and.9 or.78})
B(false)
cT.Close()end)end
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
p:SetDisabledValues(bv(p.DisabledValues,N(O)))end
function p:SetValueImages(O)
p.ValueImages=O or{}
if L then
o:ClosePopup()end
I()end
function p:AddValueImages(O)
p:SetValueImages(bv(p.ValueImages,O))end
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
for Q,R in ipairs{aU.PlayerAdded,aU.PlayerRemoving}do
P[Q]=g:GiveSignal(R:Connect(I))end end
function p._gone()
if L then
o:ClosePopup()end
for Q,R in ipairs(P)do
R:Disconnect()
aQ(g.Signals,R)end end
local Q=self
self:Mount(function()
w=a("Frame",{Name="Dropdown",BackgroundTransparency=1,Size=d(1,0,0,r and 54 or 32),LayoutOrder=q,Visible=p.Visible})
if r then
x=f(ap(w,{Text=p.Text,FontFace=at,TextSize=13,Size=d(1,0,0,18)}),{TextColor3="TextSecondary"})end
y=a("TextButton",{Name="Field",Text="",AutoButtonColor=false,AnchorPoint=ab(0,1),Position=d(0,0,1,0),Size=d(1,0,0,32),ZIndex=2},w)
z=bd(y,9)
A=ap(y,{FontFace=at,TextSize=13,Position=b(12,0),Size=d(1,-40,1,0),ZIndex=3})
local R
B,R=bY(y,3)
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
return aC(U,13,Enum.Font.GothamMedium)*1.06+6-A.Size.X.Offset end
if r then
local T=cl(Q,w,x,y,32,S)
C=function()
E=T()or E
I()end end
if p.Multi then
Q.Host:Track(y,function(T)
if y:FindFirstChildOfClass"UIScale"then
return function()end end
E=T
return I end)
an.Bind(A,function()
if E>0 then
I()end end)end
I()
f(A,{TextColor3=function()
return A.Text==(n.Placeholder or"Select...")and e.TextMuted or e.TextPrimary end})
local T=cH(y,z,p,A)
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
function aD:AddInput(i,j)
j=j or{}
local k=self:Control({Type="Input",Value=tostring(j.Default or""),Numeric=j.Numeric==true,Finished=j.Finished==true or j.VerifyValue~=nil,MaxLength=j.MaxLength,Text=j.Text,Placeholder=j.Placeholder or"",ClearTextOnFocus=j.ClearTextOnFocus==true,ClearTextOnBlur=j.ClearTextOnBlur==true,AllowEmpty=j.AllowEmpty~=false,EmptyReset=j.EmptyReset or"---",VerifyValue=j.VerifyValue},i,j,g.Options)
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
bh(k)end
self:Mount(function()
p=a("Frame",{Name="Input",BackgroundTransparency=1,Size=d(1,0,0,m and 56 or 34),LayoutOrder=l,Visible=k.Visible})
if m then
q=f(ap(p,{Text=k.Text,FontFace=at,TextSize=13,Size=d(1,-50,0,18)}),{TextColor3="TextSecondary"})end
if k.MaxLength then
r=f(ap(p,{TextSize=11,FontFace=at,TextXAlignment=am.Right,AnchorPoint=ab(1,0),Position=d(1,0,0,0),Size=b(50,18)}),{TextColor3="TextMuted"})end
s=a("Frame",{Name="Field",AnchorPoint=ab(0,1),Position=d(0,0,1,0),Size=d(1,0,0,34),ClipsDescendants=true,ZIndex=2},p)
local z=bd(s,9)
t=f(a("TextBox",{BackgroundTransparency=1,Position=b(12,0),Size=d(1,-24,1,0),Text=o,PlaceholderText=k.Placeholder,TextSize=13,FontFace=at,TextXAlignment=am.Left,TextTruncate=Enum.TextTruncate.AtEnd,ClearTextOnFocus=k.ClearTextOnFocus,ZIndex=3},s),{TextColor3="TextPrimary",PlaceholderColor3="TextMuted",FontFace=aX.Medium.FontFace})
aV(t)
local A=cH(s,z,k,t)
function w()
t.TextEditable=not k.Disabled
A()end
k._paint,k._field,k._words,k._inset=w,s,t,5
local B
local function C()
B=B or by(au.Quick,.35,0,function(D)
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
ac(z,h.Hover,{Transparency=.1,Color=e.Accent})end)
t.FocusLost:Connect(function(D)
ac(z,h.Leave,{Transparency=.78,Color=bA()})
if not k.Finished or t.Text==k.Value then
return end
if D then
k:SetValue(t.Text)elseif k.ClearTextOnBlur then
t.Text=k.Value end end)
cm(k,s)
x()
if k.Disabled then
w()end
if m and not k.MaxLength then
u=cl(self,p,q,s,32,function()
return ad(110,aC(k.Placeholder,13,Enum.Font.GothamMedium)+28)end)end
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
local cO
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
local B=ap(z,{TextSize=12,TextXAlignment=am.Center,TextTruncate=Enum.TextTruncate.None,Size=ag(1,1),ZIndex=4})
local C=ap(y,{FontFace=at,TextSize=13,ZIndex=3})
local D=ap(y,{FontFace=at,TextSize=12,TextXAlignment=am.Right,TextTruncate=Enum.TextTruncate.None,AnchorPoint=ab(1,0),Position=ag(1,0),Size=d(0,50,1,0),ZIndex=3})
local E={Row=y,Cap=z,Rim=A,Key=B,Label=C,Mode=D,Paint=aE()}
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
local w=rawget(g,"KeybindFrame")
if not w then
r=true end
if g.Unloaded or not w or not w:FindFirstChild"Rows"then
return end
if not w.Visible then
r=true
return end
r=false
local x=w.Rows
local y,z,A,B,C={},0,0,27,0
for D,E in ipairs(i)do
if not E.NoUI and E.MenuVisible and E.Value~="None"then
y[E]=o(E.Modifiers,b8(E.Value))
B=ad(B,aC(y[E],12,Enum.Font.GothamBold)+14)
C=ad(C,aC(E.Text,13,Enum.Font.GothamMedium)*1.06)end end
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
I(G.Cap,"BackgroundColor3",F and e.Accent or e.LensTint)
I(G.Cap,"BackgroundTransparency",F and 0 or.88)
H(G.Rim,"Color",e.Rim)
I(G.Rim,"Transparency",F and.4 or.7)
H(G.Key,"Text",y[E])
I(G.Key,"TextColor3",F and aB()or e.TextSecondary)
H(G.Label,"Position",b(B+10,0))
H(G.Label,"Size",d(1,-B-62,1,0))
H(G.Label,"Text",E.Text)
I(G.Label,"TextColor3",F and e.TextPrimary or e.TextSecondary)
H(G.Mode,"Text",if F then"On"elseif E.Mode=="Toggle"then"Off"else E.Mode)
I(G.Mode,"TextColor3",F and bb()or e.TextMuted)end end
for D,E in pairs(q)do
if not y[D]then
E.Row:Destroy()
q[D]=nil end end
t.Paint(t.Count,"Text",A>0 and A.." on"or"")
t.Resize(ae(math.ceil(p.Pad*2+B+C+64),p.Width,p.MaxWidth),p.Head+z*p.Row+(z>0 and p.Foot or 0))end
function g:UpdateKeybindFrame()
if s then
return end
s=true
task.defer(v)end
function cO(w)
local x=aE()
local y=a("Frame",{Name="Keybinds",BackgroundTransparency=1,Position=d(0,0,.4,0),Size=b(p.Width,p.Head),Visible=false,ZIndex=150},w)
local z=a("TextButton",{Name="Body",Text="",AutoButtonColor=false,BackgroundColor3=aq(1,1,1),BorderSizePixel=0},y)
al(z,p.Radius)
f(a("UIGradient",{Rotation=90},z),{Color=bU})
f(a("UIStroke",{ApplyStrokeMode=Enum.ApplyStrokeMode.Border},z),{Color="Rim",Transparency=bz})
bS(z,p.Radius,.8,2)
local A=bm(z,21,"ShadowTransparency",0)
A.Parent=y
local B={bB(y,2),bB(y,2)}
local C=aH(y,"keyboard",nil,17,3)
if C then
C.Position=b(25,22)
f(C,{ImageColor3="TextMuted"})end
f(ap(y,{Text="Keybinds",TextSize=14,Position=b(C and 42 or p.Pad,12),Size=d(1,-110,0,20),ZIndex=3}),{TextColor3="TextPrimary"})
local D=f(ap(y,{FontFace=at,TextSize=12,Text="",TextXAlignment=am.Right,AnchorPoint=ab(1,0),Position=d(1,-p.Pad,0,12),Size=b(60,20),ZIndex=3}),{TextColor3="TextMuted"})
a("Frame",{Name="Rows",BackgroundTransparency=1,Position=b(p.Pad,p.Head),Size=d(1,-p.Pad*2,1,-p.Head),ZIndex=3},y)
local E,F=Vector2.zero,ab(p.Width,p.Head)
local G={x=0,y=0,vx=0,vy=0,toX=0,toY=0,Whole=true,join=p.Join,side=aM}
local H
local function I()
E=w.AbsoluteSize
local J=G.side
G.toX,G.toY=ae(G.toX,0,ad(0,E.X-F.X)),ae(G.toY,0,ad(0,E.Y-F.Y))
local K=p.Join+4
if J==aM or J==aZ then
G.toX=J==aM and 0 or E.X-F.X
G.toY=ae(G.toY,K,ad(K,E.Y-F.Y-K))elseif J then
G.toY=J==a2 and 0 or E.Y-F.Y
G.toX=ae(G.toX,K,ad(K,E.X-F.X-K))end end
function G:Step(J)
local K=ah(self.toX-self.x)+ah(self.toY-self.y)>.3 or ah(self.vx)+ah(self.vy)>6
local L=self.held and au.Quick or au.Glide
if K then
self.x,self.vx=ak.Solve(self.x,self.vx,self.toX,L,1,J)
self.y,self.vy=ak.Solve(self.y,self.vy,self.toY,L,1,J)else
self.x,self.y,self.vx,self.vy=self.toX,self.toY,0,0 end
local M=self.side and p.Join or 0
if ah(M-self.join)>.3 then
self.join+=(M-self.join)*(1-math.exp(-22*J))
K=true else
self.join=M end
return K end
function G:Render()
local J,K,L=af(self.x+.5),af(self.y+.5),self.side
H=b(J,K)
x(y,"Position",H)
local M=p.Radius+1
local N=L==aM and J+M or 0
local O=L==a2 and K+M or 0
local P=L==aZ and E.X-J-F.X+M or 0
local Q=L==bn and E.Y-K-F.Y+M or 0
x(z,"Position",b(-N,-O))
x(z,"Size",d(1,N+P,1,O+Q))
x(A,"Position",d(.5,(P-N)/2,.5,(Q-O)/2))
x(A,"Size",d(1,N+P+42,1,O+Q+42))
local R=af(self.join+.5)
if L then
for S,T in ipairs(B)do
T.Place(x,L,S==2,R,L==aM and-J or 0,L==a2 and-K or 0,L==aZ and E.X-J or F.X,L==bn and E.Y-K or F.Y,F.Y)end else
for S,T in ipairs(B)do
x(T.Clip,"Visible",false)end end end
local function J()
I()
G.x,G.y,G.vx,G.vy=G.toX,G.toY,0,0
G.join=G.side and p.Join or 0
G:Render()end
t={Paint=x,Count=D,Resize=function(K,L)
if K==F.X and L==F.Y then
return end
local M=F
F=ab(K,L)
x(y,"Size",b(K,L))
if G.side==aZ then
G.toX-=K-M.X elseif G.side==bn then
G.toY-=L-M.Y end
J()end}
local function K(L,M,N)
local O={M,E.X-L-F.X,E.Y-M-F.Y,L}
local P=aM
for Q,R in ipairs(O)do
if R<O[P]then
P=Q end end
return O[P]<N and P or nil end
y:GetPropertyChangedSignal"Visible":Connect(function()
if not y.Visible then
return end
J()
if r then
v()end end)
y:GetPropertyChangedSignal"Position":Connect(function()
if y.Position==H then
return end
local L=y.AbsolutePosition-w.AbsolutePosition
E=w.AbsoluteSize
G.toX,G.toY,G.side=L.X,L.Y,K(L.X,L.Y,6)
x=aE()
J()end)
w:GetPropertyChangedSignal"AbsoluteSize":Connect(function()
if not y.Visible then
return end
local L=E
if G.side==aM or G.side==aZ then
G.toY*=w.AbsoluteSize.Y/ad(1,L.Y)end
J()end)
z.InputBegan:Connect(function(L)
if not aL(L)then
return end
local M,N,O=L.Position,G.x,G.y
local P=false
G.toX,G.toY,G.vx,G.vy=N,O,0,0
aO(L,function(Q)
local R=Q-M
if not P and ab(R.X,R.Y).Magnitude<aa.TapSlop then
return end
P,G.held=true,true
local S,T,U=G.side,G.toX,G.toY
local V=K(N+R.X,O+R.Y,G.side and 44 or 22)
if V~=G.side then
if V==nil or G.side==nil then
ar"Tick"end
G.side,G.join=V,0 end
G.toX,G.toY=N+R.X,O+R.Y
I()
if V==S then
G.x,G.y=G.x+G.toX-T,G.y+G.toY-U end
ak.Wake(G)end,function(Q)
G.held=false
if not P then
return end
local R=G.side
G.vx,G.vy=R~=aM and R~=aZ and Q.X or 0,R~=a2 and R~=bn and Q.Y or 0
local S=1/math.sqrt(au.Glide)
G.toX,G.toY=G.toX+G.vx*S,G.toY+G.vy*S
G.side=R or K(G.toX,G.toY,22)
if G.side~=R then
G.join=0 end
I()
ak.Wake(G)end)end)
I()
G.toY=E.Y*.4
J()
return y end
bg.KeyPicker=function(w,x,y,z)
z=z or{}
local A,B=w.W,w.Host
local C,D=x.Type=="Toggle",x.Type:find"Button"~=nil
local E=D or z.Mode=="Press"
local F=z.Default
if typeof(F)=="EnumItem"then
F=F.Name end
local G=w:Control({Type="KeyPicker",Value=F or"None",Mode=E and"Press"or z.Mode or"Toggle",Modes=E and{"Press"}or z.Modes or{"Always","Toggle","Hold"},Text=z.Text or x.Text or tostring(y),NoUI=z.NoUI==true,MenuVisible=not z.NoUI,SyncToggleState=z.SyncToggleState==true and not E,Blacklisted=z.Blacklisted or{},BlacklistedModifiers=z.BlacklistedModifiers or{},Whitelisted=z.Whitelisted or{},WhitelistedModifiers=z.WhitelistedModifiers or{},ChangedCallback=z.ChangedCallback,Clicked=z.Clicked,Toggled=z.SyncToggleState==true and C and x.Value},y,z,g.Options,x)
local H,I
local J,K
local L,M=false,false
local N={}
local O=aE()
local function P()
return L and o(N,"...")or o(G.Modifiers,b8(G.Value))end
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
O(H,"Size",b(ad(32,aC(S..T,11,Enum.Font.GothamBold)+16),24))
I.Color,I.Transparency=L and e.Accent or e.Rim,L and.05 or.55
if J then
K()end end
local function S()
if not H or not B:Seen()then
return end
ac(H,h.Press,{BackgroundTransparency=.5})
as(.1,function()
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
local aA=a("Frame",{Name="KeyCard",Size=b(Z,0),ClipsDescendants=true})
bc(aA,12,30)
local function aR(a5,a6,bi,br)
return f(ap(aA,{FontFace=at,TextSize=a6,TextXAlignment=br or am.Center,Position=b(14,a5),Size=d(1,-28,0,16),ZIndex=3}),{TextColor3=bi})end
local function a5(a6,bi,br,b0,cp)
local cq=f(a(bi,{Name=a6,BorderSizePixel=0,Position=b(12,br),Size=d(1,-24,0,b0),ZIndex=2},aA),{BackgroundColor3="Field",BackgroundTransparency=cb})
al(cq,cp)
return cq end
aR(13,13,"TextPrimary",am.Left).Text=G.Text
local a6=a5("Well","TextButton",40,56,10)
a6.Text,a6.AutoButtonColor="",false
local bi=a("UIStroke",{ApplyStrokeMode=Enum.ApplyStrokeMode.Border},a6)
local br=c.Grain(a6,3,198,45,328,c.ENDS,{ImageColor3="Accent"})
if br then
br.AnchorPoint,br.Position=ab(.5,.5),ag(.5,.5)end
local b0=f(ap(a6,{Name="Key",TextSize=16,TextXAlignment=am.Center,AnchorPoint=ab(.5,.5),Position=ag(.5,.5),BorderSizePixel=0,ZIndex=4}),{BackgroundColor3="Accent"})
al(b0,9)
a6.MouseButton1Click:Connect(function()
T(not L)end)
local cp=aR(102,11,"TextMuted")
local cq,cr=nil,{}
if Y then
local cP=a5("Modes","Frame",130,32,9)
cq=f(a("Frame",{Name="Lens",BorderSizePixel=0,BackgroundTransparency=.72,Size=d(1/#X,-6,1,-6),ZIndex=3},cP),{BackgroundColor3="Accent"})
al(cq,7)
for cQ,cR in ipairs(X)do
local cS=f(a("TextButton",{Text=tostring(cR),AutoButtonColor=false,BackgroundTransparency=1,TextSize=12,TextTruncate=Enum.TextTruncate.AtEnd,Position=ag((cQ-1)/#X,0),Size=ag(1/#X,1),ZIndex=4},cP),aX.Bold)
aV(cS)
cr[cR]=cS
cS.MouseButton1Click:Connect(function()
G.Mode,G.Toggled=cR,false
R()
g:UpdateKeybindFrame()end)end end
local cP=aR(Y and 172 or 130,11,"TextMuted")
J=aA
function K()
local cQ=L and#N==0 and"Press a key"or P()
O(b0,"Text",cQ)
b0.TextColor3=L and e.TextPrimary or aB()
b0.BackgroundTransparency=L and 1 or 0
O(b0,"Size",b(ae(aC(cQ,16,Enum.Font.GothamBold)+22,38,Z-40),36))
bi.Color,bi.Transparency=L and e.Accent or bA(),L and.1 or.78
if br then
br.ImageTransparency=L and c.Faint(.1)or.75 end
cp.Text=if not L then(g.IsMobile and"Tap"or"Click").." the key to change it"elseif g.IsMobile then"Needs a keyboard"else"Esc cancels, Backspace clears it"
local cR=table.find(X,G.Mode)
if cq then
local cS=d(((cR or 1)-1)/#X,3,0,3)
if cq.Visible and cq.Parent.AbsoluteSize.Y>0 and cR then
ac(cq,h.Move,{Position=cS})else
cq.Position=cS end
cq.Visible=cR~=nil end
for cS,cT in pairs(cr)do
cT.TextColor3=cS==G.Mode and e.TextPrimary or e.TextMuted end
cP.Text=U[G.Mode]or cq and""or tostring(G.Mode)end
T(W)
A:PlacePopup(aA,H,8,_,true)
local cQ=h.Pour(A,aA,H,Z,_)
A:OpenPopup(cQ.Shell,function()
J=nil
T(false)
cQ.Close()end)end
local function W()
H=f(a("TextButton",{Name="Keycap",Text="",RichText=true,AutoButtonColor=false,BackgroundTransparency=.84,BorderSizePixel=0,TextSize=11,Visible=not(g.IsMobile and(C or D)),LayoutOrder=500,ZIndex=4},x:_strip()),{BackgroundColor3="LensTint",TextColor3="TextPrimary",FontFace=aX.Bold.FontFace})
aV(H)
al(H,7)
I=f(a("UIStroke",{ApplyStrokeMode=Enum.ApplyStrokeMode.Border,Transparency=.55},H),{Color="Rim"})
an.Bind(H,function()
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
g:SafeCallback(function()
local aA,aR=pcall(Z,_)
X-=1
if X==0 and G.Mode=="Press"then
G.Toggled=false
g:UpdateKeybindFrame()end
if not aA then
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
g:UpdateKeybindFrame()end
function G:SetValue(_)
local aA,aR,a5=_,nil,nil
if typeof(_)=="table"then
aA,aR,a5=_[1],_[2],_[3]end
if typeof(aA)=="EnumItem"then
aA=aA.Name end
G._ended()
G.Value=aA or"None"
Q(a5 or G.Modifiers)
if aR and table.find(G.Modes,aR)then
G.Mode=aR end
R()
G:RunChanged()
if g._changed then
g._changed()end
g:UpdateKeybindFrame()end
function G:RunChanged()
local _={}
for aA,aR in ipairs(G.Modifiers)do
_[aA]=Enum.KeyCode[m[aR]]end
g:SafeCallback(G.ChangedCallback,G.Value,_)
g:SafeCallback(G.Changed,G.Value,_)end
function G:OnClick(_)
G.Clicked=_ end
function G:DoClick()
if not L and not x.Disabled then
Z(G.Mode=="Press"or G:GetState())end
if g.ToggleKeybind==G then
g:Toggle()end end
function G:Display(_)
R(_)end
function G:Update()
if G.SyncToggleState and C and G.Mode~="Always"and x.Value~=G.Toggled then
x:SetValue(G.Toggled)end
R()
g:UpdateKeybindFrame()end
function G:SetText(_)
G.Text=_
g:UpdateKeybindFrame()end
function G:SetMenuVisibility(_)
G.MenuVisible=_
g:UpdateKeybindFrame()end
function G._held()
for _,aA in ipairs(G.Modifiers)do
if not aF:IsKeyDown(Enum.KeyCode[m[aA]])then
return false end end
return true end
local function _(aA,aR,a5)
return(#aR==0 or table.find(aR,aA)~=nil)and not table.find(a5,aA)end
local function aA(aR)
local a5=N
T(false)
G:SetValue{aR,G.Mode,a5}end
function G._began(aR,a5)
if L then
if aR=="MB1"then
local a6,bi,br=a5.Position,J.AbsolutePosition,J.AbsoluteSize
if a6.X<bi.X or a6.Y<bi.Y or a6.X>bi.X+br.X or a6.Y>bi.Y+br.Y then
A:ClosePopup()end elseif aR=="Escape"then
A:ClosePopup()elseif aR=="Backspace"then
N={}
aA"None"else
local a6=n(aR)
if a6 and not table.find(N,a6)and _(a6,G.WhitelistedModifiers,G.BlacklistedModifiers)then
ai(N,a6)
R()elseif not a6 and _(aR,G.Whitelisted,G.Blacklisted)then
aA(aR)end end
return end
if aF:GetFocusedTextBox()or not G._held()then
return end
if G.Mode=="Toggle"then
Z(not G:GetState())elseif G.Mode=="Hold"then
M=true
Z(true)elseif G.Mode=="Press"then
Z(true)end end
function G._ended(aR)
local a5=aR and n(aR)
if L and a5 and a5==N[#N]then
table.remove(N)
return aA(aR)end
if not M then
return end
M=false
Z(false)end
function G._listening()
return L end
if not j then
j=true
g:GiveSignal(aF.InputBegan:Connect(function(aR)
local a5=l(aR)
if not a5 then
return end
for a6,bi in ipairs(table.clone(i))do
if bi.Value==a5 or bi._listening()then
task.spawn(bi._began,a5,aR)end end end))
g:GiveSignal(aF.InputEnded:Connect(function(aR)
local a5=l(aR)
if not a5 then
return end
for a6,bi in ipairs(table.clone(i))do
if bi.Value==a5 or bi._listening()or table.find(bi.Modifiers,n(a5)or"")then
task.spawn(bi._ended,a5)end end end))end
function G._gone()
G._ended()
if J then
A:ClosePopup()end
aQ(i,G)
g:UpdateKeybindFrame()end
w:Mount(W,G)
if G.SyncToggleState then
x._synced=true end
ai(i,G)
g:UpdateKeybindFrame()
return G end end
local cp
do
local i=232
local j=i-24
local k=143
local l=16
function cp()
local m={}
for n=0,6 do
ai(m,ColorSequenceKeypoint.new(n/6,Color3.fromHSV(n/6,1,1)))end
return ColorSequence.new(m)end
local function m(n)
local o=cd(n,14,4,6)
o.Size,o.Position=b(8,14),ag(0,.5)
return o end
local function n(o,p,q,r,s)
local t=a("UIScale",{Scale=1},p)
bR(o,function(u,v)
ac(t,h.Enter,{Scale=1.2})
return q()end,r,function()
ac(t,h.Leave,{Scale=1})end,s)end
bg.ColorPicker=function(o,p,q,r)
r=r or{}
local s=o.W
local t=o:Control({Type="ColorPicker",Value=r.Default or aq(1,1,1),Transparency=r.Transparency or 0,Title=r.Title or p.Text or tostring(q)},q,r,g.Options,p)
local u=r.Transparency~=nil
function t:SetHSVFromRGB(v)
self.Hue,self.Sat,self.Vib=v:ToHSV()end
t:SetHSVFromRGB(t.Value)
local v,w,x
o:Mount(function()
v=a("TextButton",{Name="ColorOrb",Text="",AutoButtonColor=false,BackgroundTransparency=1,Size=b(22,22),LayoutOrder=600,ZIndex=4},p:_strip())
w=a("Frame",{AnchorPoint=ab(.5,.5),Position=ag(.5,.5),Size=b(18,18),BackgroundColor3=t.Value,BorderSizePixel=0,ZIndex=4},v)
al(w,6)
f(a("UIStroke",{Thickness=1.5,Transparency=.35},w),{Color="Rim"})
a("UIGradient",{Rotation=90,Color=ColorSequence.new(aq(1,1,1),Color3.fromRGB(214,214,222))},w)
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
y.Cursor.Position=ag(t.Sat,1-t.Vib)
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
bh(t)end
function x()
o.Host:Build()
local A=12+18+8+k+12+l+(u and l+8 or 0)+12+30+12
local B=a("Frame",{Name="ColorPanel",Size=b(i,0),ClipsDescendants=true},nil)
bc(B,12,30)
s:PlacePopup(B,v,8,A)
f(ap(B,{Text=t.Title,TextSize=12,Position=b(12,12),Size=d(1,-42,0,18),ZIndex=2}),{TextColor3="TextPrimary"})
c3(B,s)
local C=38
local D=a("Frame",{Position=b(12,C),Size=b(j,k),BorderSizePixel=0,ZIndex=2},B)
al(D,8)
local E=a("Frame",{Size=ag(1,1),BackgroundColor3=aq(1,1,1),BorderSizePixel=0,ZIndex=3},D)
al(E,8)
a("UIGradient",{Transparency=NumberSequence.new(0,1)},E)
local F=a("Frame",{Size=ag(1,1),BackgroundColor3=aq(0,0,0),BorderSizePixel=0,ZIndex=4},D)
al(F,8)
a("UIGradient",{Rotation=90,Transparency=NumberSequence.new(1,0)},F)
c.Cells(D,16,11,5,8)
local G=a("Frame",{AnchorPoint=ab(.5,.5),Size=b(20,20),BorderSizePixel=0,ZIndex=6},D)
al(G,7)
a("UIStroke",{Color=aq(1,1,1),Thickness=3},G)
C+=k+12
local H=a("Frame",{Position=b(12,C),Size=b(j,l),BackgroundColor3=aq(1,1,1),BorderSizePixel=0,ZIndex=2},B)
al(H,7)
a("UIGradient",{Color=cp()},H)
c.Cells(H,26,2,3,7)
local I=m(H)
C+=l+8
local J,K
if u then
local L=a("Frame",{Position=b(12,C),Size=b(j,l),ZIndex=2},B)
bd(L,7)
local M=a("Frame",{Size=ag(1,1),BackgroundColor3=aq(1,1,1),BorderSizePixel=0,ZIndex=3},L)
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
bd(M,8)
local N=f(a("TextBox",{BackgroundTransparency=1,Position=b(10,0),Size=d(1,-20,1,0),FontFace=bJ,TextSize=13,TextXAlignment=am.Left,ClearTextOnFocus=false,ZIndex=3},M),{TextColor3="TextPrimary"})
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
local aR,br,a5,a6
do
local i=aT*bX+26
local j=4
local k=1.2
local l={success={"check","Accent"},warning={"triangle-alert","Warning"},error={"circle-x","Danger"},info={"info","Accent"}}
a5,a6={},{}
local function m()
if aR and aR.Parent then
return aR end
local n=g.ScreenGui
if not n then
if br and br.Parent then
n=br else
n=a("ScreenGui",{Name="FishyUINotifications",ResetOnSpawn=false,IgnoreGuiInset=true,DisplayOrder=1001},nil)
b9(n)
br=n end end
aR=a("Frame",{Name="Notifications",BackgroundTransparency=1,ZIndex=300},n)
a("UIListLayout",{Padding=ao(0,8),SortOrder=Enum.SortOrder.LayoutOrder},aR)
return aR end
local function n()
local o=g.IsMobile and g.Window and g.Window._W
if not(o and o.Shape=="side"and o.Holder.Visible and not o.Customizing)then
return nil end
local p,q=o.Holder.AbsolutePosition.X+o.Holder.AbsoluteSize.X,o.Holder.AbsolutePosition.Y-g.ScreenGui.AbsolutePosition.Y
return p>i+120 and p<g.ScreenGui.AbsolutePosition.X+aY().X+40 and q<aY().Y/2 and o or nil end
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
local s=tostring(g.NotifySide):lower()
local t=if g.IsMobile then.5 elseif s:find"left"then 0 else 1
local u=not g.IsMobile and not s:find"top"
local v=g.Window and g.Window._W
local w=if u and v and v.PillBeside(t==0 and aM or aZ,330)then 60 else 16
q.AnchorPoint=ab(t,u and 1 or 0)
q.Size=d(0,i,1,u and-32 or-(bs:GetGuiInset().Y+20))
q.Position=d(t,w*(1-2*t),u and 1 or 0,u and-16 or bs:GetGuiInset().Y+4)
q.UIListLayout.VerticalAlignment=u and Enum.VerticalAlignment.Bottom or Enum.VerticalAlignment.Top
return t end
local function q()
local r=a5[1]
for s,t in ipairs(a5)do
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
local B=if A and A[2]~="Accent"then e[A[2]]else bb()
if t.IconColor then
B=g.Scheme[t.IconColor]or t.IconColor end
r+=1
local C=a("Frame",{Name="Toast",BackgroundTransparency=1,Size=d(1,0,0,0),LayoutOrder=r},w)
local D=a("TextButton",{Text="",AutoButtonColor=false,Size=d(1,0,0,0),AutomaticSize=Enum.AutomaticSize.Y,Position=z,BackgroundColor3=aq(1,1,1),BorderSizePixel=0,ZIndex=2},C)
al(D,14)
a("UIGradient",{Rotation=90,Color=bU()},D)
a("UIStroke",{ApplyStrokeMode=Enum.ApplyStrokeMode.Border,Color=e.Rim,Transparency=bz()},D)
bS(D,14,.8,3)
local E=aH(D,t.BigIcon or t.Icon,nil,19,5)or aH(D,A and A[1],not A and tostring((t.Title or"")~=""and t.Title or t.Description)or nil,19,5)or aH(D,"bell",nil,19,5)
if E then
local F=a("Frame",{Name="Plate",Position=b(y and 8 or 13,y and 6 or 13),Size=b(y and 28 or 36,y and 28 or 36),BackgroundColor3=B,BackgroundTransparency=.82,BorderSizePixel=0,ZIndex=4},D)
al(F,y and 8 or 10)
E.Position,E.ImageColor3,E.Parent=ag(.5,.5),B,F end
local F=a("Frame",{Name="Body",BackgroundTransparency=1,Size=d(1,0,0,0),AutomaticSize=Enum.AutomaticSize.Y,ZIndex=3},D)
local G=a("UIPadding",{PaddingLeft=ao(0,if not E then 14 elseif y then 46 else 60),PaddingRight=ao(0,14)},F)
a("UIListLayout",{Padding=ao(0,1),SortOrder=Enum.SortOrder.LayoutOrder},F)
local H,I
local function J()
local K,L=t.Title and t.Title~="",t.Description and t.Description~=""
G.PaddingTop=ao(0,if y then(K and 4 or 12)elseif K then 13 else 22)
G.PaddingBottom=ao(0,if y then(K and 11 or 18)elseif K then 22 else 32)
if K then
H=H or ap(F,{TextSize=y and 13 or 14,TextColor3=t.TitleColor or e.TextPrimary,LayoutOrder=1,ZIndex=3})
H.Text,H.Size=tostring(t.Title),d(1,0,0,if L then(y and 16 or 18)elseif y then 32 else 36)end
if L then
I=I or ap(F,{FontFace=at,TextSize=y and 12 or 13,RichText=true,TextColor3=t.DescriptionColor or e.TextSecondary,TextWrapped=true,TextTruncate=Enum.TextTruncate.None,TextYAlignment=Enum.TextYAlignment.Top,Size=d(1,0,0,0),AutomaticSize=Enum.AutomaticSize.Y,LayoutOrder=2,ZIndex=3})
I.Text=tostring(t.Description)end
if H then
H.Visible=K end
if I then
I.Visible=L end end
J()
local K,L=cM(D,B,4)
K.AnchorPoint,K.Position=ab(0,1),d(0,13,1,y and-4 or-9)
local M=false
local N,O=os.clock(),false
local P,Q,R=aT,ae(u/aT,0,86400),nil
local S,T=tonumber(t.Steps),nil
local U=S or u==math.huge
if u<math.huge then
ai(a5,v)elseif not S then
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
local W=ae((tonumber(t.Step)or 0)/ad(1,S),0,1)
L(af(aT*W+.5))
if W==1 and u<math.huge and not v._done then
v._done=true
R=as(aj(u,4),function()
v:Destroy"timer"end)end end end
function v._close()
M=true
local W=table.find(a5,v)
if W then
table.remove(a5,W)end
if R then
pcall(task.cancel,R)end
ac(D,h.Leave,{Position=z})
as(h.Exit.Time,function()
ac(C,h.Move,{Size=d(1,0,0,0)})
local X=table.remove(a6,1)
if X then
X()end
if#a6>0 then
q()end
as(h.Move.Time,function()
C:Destroy()end)end)end
task.defer(function()
if M then
return end
V()
T=ac(D,h.Move,{Position=d()})
local function W()
if U then
return end
R=as(Q,function()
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
Q=aj(Q,ad(.05,k-(os.clock()-N))/P)
W()end
if#a6>0 then
q()end end)
D.InputBegan:Connect(function(W)
if not aL(W)or M then
return end
local X,Y=W.Position,ab(math.sign(z.X.Offset),math.sign(z.Y.Offset))
local Z,_=0,false
aO(W,function(aA)
if M then
return end
local bi=aA-X
_=_ or ab(bi.X,bi.Y).Magnitude>aa.TapSlop
if not _ then
return end
Z=bi.X*Y.X+bi.Y*Y.Y
if Z<0 then
Z=Z/(1-Z/24)end
if T then
T:Cancel()end
D.Position=b(af(Z*Y.X+.5),af(Z*Y.Y+.5))end,function(aA,bi)
if M or bi and not _ then
return end
if not _ or not bi and(Z>90 or Z>8 and aA:Dot(Y)>500)then
return v:Destroy"user"end
T=ac(D,h.Move,{Position=d()})end)end)end
function g:Notify(t,u,v,w)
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
aQ(g.Signals,z)end
if x._close then
x._close()else
aQ(a6,C)end
g:SafeCallback(t.Callback,D or"script",x)end
if y then
z=self:GiveSignal(y.Destroying:Connect(function()
x:Destroy"timer"end))end
if t.SoundId and self.SoundEnabled then
a("Sound",{SoundId=bP(t.SoundId),Volume=tonumber(t.Volume)or 3,PlayOnRemove=true},cj):Destroy()end
if#a5<o()and#a6==0 then
C()else
ai(a6,C)
q()end
return x end
function g:SetNotifySide(t)
self.NotifySide=t
if aR and aR.Parent then
p(aR)end end end
local b0,cq,aA=420,16,14
local bi=24
local cP,cr
do
local i,j=aq(1,1,1),aq()
local k,l,m=.88,.85,(bi-1)/bi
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
return m+.5/bi,1-s end
local t=if s>.97 then(1-(1-r)/k)/2 else.5+(1-s)/l/2
return q*m,ae(t,0,1)end
function cr(p,q,r,s,t,u,v,w,x)
local y=s/bi
local z=a("Frame",{Name="ColorField",Position=b(q,r),Size=b(s,af(y*t+.5)),BackgroundColor3=i,BorderSizePixel=0,ZIndex=u},p)
a("UIGradient",{Color=cp()},z)
local function A(B,C,D,E,F,G,H)
local I=a("Frame",{Name=B,BackgroundColor3=C,Position=D,Size=E,BorderSizePixel=0,ZIndex=F},z)
a("UIGradient",{Rotation=90,Transparency=G,Color=H},I)
return I end
A("Tint",i,d(),ag(1,.5),u+1,NumberSequence.new(1-k,1),b6)
A("Shade",j,ag(0,.5),ag(1,.5),u+1,NumberSequence.new(1,1-l),b6)
A("Greys",i,ag(m,0),ag(1-m,1),u+2,NumberSequence.new(0),ColorSequence.new(i,j))
c.Cells(z,bi,t,u+3)
z.Active=true
bR(z,function(B,C)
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
A,B=aj(A,D.X+E.X),aj(B,D.Y+E.Y)end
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
local y=a1().Keypoints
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
return f(a("ImageLabel",{Name="Glyph",AnchorPoint=ab(.5,.5),BackgroundTransparency=1,Image=a_(),ImageRectOffset=E,ImageRectSize=ab(aG,aG),Size=b(B,B),ZIndex=C},z),{ImageColor3=D})end
function cP(z)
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
bu(true,false,W)
if L then
L()end end
local W
local function X()
if N then
return end
N=a7.Heartbeat:Connect(function()
N:Disconnect()
N=nil
if R then
return end
W=W or cA(D)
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
if bW()then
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
local cQ=O
as(.5,function()
if O~=cQ then
return end
O=nil
c.Save()end)end
local function _(cQ)
P=nil
g:_showLook(cQ,.3)
if L then
L(true)end
c.Save()end
local cQ=a("Frame",{Name="Customize",AnchorPoint=ab(.5,.5),BackgroundTransparency=1,ZIndex=1},A)
local cR=a("UIScale",{Scale=1},cQ)
bm(cQ,22,"ShadowTransparency",0)
local cS=a("Frame",{Name="Body",Size=ag(1,1),Active=true,ClipsDescendants=true,ZIndex=1},cQ)
local cT=ca(cS,g.CornerRadius,50,true)
local c8=a("Frame",{Name="Sheen",Size=d(1,0,.55,0),BackgroundColor3=i,BorderSizePixel=0,ZIndex=2},cS)
local c9=al(c8,g.CornerRadius)
f(a("UIGradient",{Rotation=90},c8),{Transparency=cu})
local da=setmetatable({Scale=cR,Holder=cQ,PinControl=false,Found=false},{__index=z})
function da:ShowTooltip()end
function da:HideTooltip()end
local function db(dc,dd,de,df,dg,dh,di,dj)
dj=dj or{}
return f(ap(dc,{Text=dd,TextSize=de,FontFace=dj.Bold and bj or at,TextXAlignment=dj.Align or am.Left,Position=b(df,dg),Size=b(dh,dj.Height or 18),ZIndex=dj.Z or 8},true),{TextColor3=di})end
local function dc(dd,de,df,dg,dh,di,dj,dk,dl)
dl=dl or{}
local dm=dl.Medium and"Medium"or"Bold"
local dn=f(a("TextButton",{Name="Link",Text=de,TextSize=df,AutoButtonColor=false,BackgroundTransparency=1,TextXAlignment=dl.Align or am.Left,TextTransparency=.08,Position=b(dg,dh),Size=b(di,dl.Height or 28),ZIndex=9},dd),{TextColor3=dj,FontFace=function()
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
local dl=f(a("TextButton",{Name=df,Text="",AutoButtonColor=false,BorderSizePixel=0,Position=b(dg,dh),Size=b(di,dj),ZIndex=8},de),{BackgroundColor3=function()
return c.Button.Color{}end,BackgroundTransparency=function()
return c.Button.Clear{}end})
an.Corner(dl,10,"ButtonCorner",9)
f(a("UIGradient",{},dl),aW("Buttons",90))
local dm=f(an.Border(dl,c.Button.Rim{}),{Color="Rim"})
dl.MouseEnter:Connect(function()
ac(dl,h.Hover,{BackgroundTransparency=c.Button.Clear{}-.08})
ac(dm,h.Hover,{Transparency=.5})
ar"Hover"end)
dl.MouseLeave:Connect(function()
ac(dl,h.Leave,{BackgroundTransparency=c.Button.Clear{}})
ac(dm,h.Leave,{Transparency=c.Button.Rim{}})end)
dl.MouseButton1Click:Connect(function()
ar"Press"
dk()end)
return dl end
local function de(df,dg,dh)
local di=a("Frame",{Name="Card",Position=b(aA,dg),Size=d(1,-aA*2,0,dh),ZIndex=3},df)
bV(di,aa.CardRadius)
return di end
local function df(dg,dh,di,dj)
di,dj=di or 14,dj or 12
local dk=f(a("Frame",{Name="Mark",AnchorPoint=ab(0,.5),Position=b(di,dj+11),Size=b(4,13),BorderSizePixel=0,ZIndex=8},dg),{BackgroundColor3="Accent"})
al(dk,2)
return db(dg,dh,15,di+12,dj,150,"TextPrimary",{Bold=true,Height=22})end
local dg=a("Frame",{Name="Head",BackgroundTransparency=1,Size=d(1,0,0,0),ZIndex=5},cS)
local dh=a("Frame",{Name="Foot",BackgroundTransparency=1,AnchorPoint=ab(0,1),Position=ag(0,1),Size=d(1,0,0,56),ZIndex=5},cS)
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
du=aj(dz-dx,dA-dy)>60*C.Scale and 2 or 5
dv,dw=z:ToLocal(ab(dx,dy)),ab(dz-dx,dA-dy)/C.Scale end
local dx={Position=b(dv.X-du,dv.Y-du),Size=b(dw.X+du*2,dw.Y+du*2)}
local dy=ds:FindFirstChildOfClass"UICorner"
dl.CornerRadius=ao(0,(dt and g.CornerRadius or dy and dy.CornerRadius.Offset or 6)+du)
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
if dx~=dt or aj(dw.AbsoluteSize.X,dw.AbsoluteSize.Y)<3*C.Scale then
return end
local dy,dz,dA,dB=t(dw,z.Main)
local dC=ad(0,dA-dy)*ad(0,dB-dz)
if dC>0 and(not du or dC>dv)then
du,dv=dw,dC end end)
return du end
local dt={}
local function du(dv,dw,dx,dy)
local dz
bR(dv,function(dA,dB)
dz=K
dz.ScrollingEnabled=false
return dw(dA,dB)end,dx,function()
dz.ScrollingEnabled=true
dy()end)end
local function dv(dw,dx,dy,dz,dA,dB,dC,dD)
local dE=a("Frame",{Name="Segments",Position=b(dx,dy),Size=b(dz,dA),ZIndex=4},dw)
bd(dE,8)
local dF=(dz-6)/#dB
local dG=a("Frame",{Name="Choice",BackgroundTransparency=1,Position=b(3,3),Size=b(dF,dA-6),ZIndex=5},dE)
be(dG,6,5,false,true)
local dH,dI={},1
for dJ,dK in ipairs(dB)do
local dL=a("TextButton",{Name="Segment",Text="",AutoButtonColor=false,BackgroundTransparency=1,Position=b(3+(dJ-1)*dF,0),Size=d(0,dF,1,0),ZIndex=8},dE)
dH[dJ]=db(dL,dK,12,0,0,dF,function()
return dI==dJ and e.TextPrimary or e.TextMuted end,{Align=am.Center,Height=dA})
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
dM.TextColor3=dI==dL and e.TextPrimary or e.TextMuted end
if not dJ then
return end
local dL={Position=b(3+(dJ-1)*dF,3)}
if dK then
dG.Position=dL.Position else
ac(dG,h.Move,dL)end end end
dt[1]=function(dw,dx)
local dy=di.width-aA*2
local dz=dy-28
local dA=dx<330
local dB=dA and 34 or 42
local dC=dB+(dA and 30 or 38)
local dD=dz/bi
local dE,dF,dG=dA and 38 or 46,dA and 8 or 12,dA and 28 or 36
local dH=dE+dF+dG+(dA and 30 or 36)
local dI=ae(af((dx-dC-8-dH)/dD),4,14)
local dJ=de(dw,0,af(dH+dI*dD+.5))
dJ.Active=true
local dK=df(dJ,"")
local dL={}
local dM=1
local dN=c.PartNamed[F]
local dO=aE()
local function dP()
local dQ=c.Current.paint[dN.Key]
return dQ and dQ.stops or u(dN.Key),dQ end
local function dQ()
local dR,dS=dP()
if not dS then
dS={stops=dR,angle=dN.Key=="Window"and 90 or(dN.Key=="Accent"or dN.Key=="Toggles"or dN.Key=="Sliders")and 0 or 90}
c.Current.paint[dN.Key]=dS end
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
dU=cr(dJ,14,dE,dz,dI,4,function(dZ,d_,d0)
Y()
local d1=dU.AbsoluteSize
for d2,d3 in ipairs(dV)do
local d4,d5=(d3.Position.X.Scale-d_)*d1.X,(d3.Position.Y.Scale-d0)*d1.Y
if d2~=dM and d4*d4+d5*d5<(13*cR.Scale)^2 then
dM=d2
L()
return end end
ar"Press"
dY(dZ,d_,d0)end,dY,function()
dX=nil
Z()end)
local dZ=dE+af(dI*dD+.5)+dF
local d_=a("Frame",{Name="Ramp",Position=b(14,dZ+(dG-26)/2),Size=b(dz-dG-14,26),BackgroundColor3=i,BorderSizePixel=0,Active=true,ZIndex=4},dJ)
al(d_,9)
local d0=a("UIGradient",{},d_)
c.Hairline(d_)
local d1=a("TextButton",{Name="Direction",Text="",AutoButtonColor=false,Position=b(14+dz-dG,dZ),Size=b(dG,dG),BackgroundColor3=i,BorderSizePixel=0,ZIndex=4},dJ)
al(d1,11)
local d2=a("UIGradient",{},d1)
c.Hairline(d1)
local d3=a("Frame",{Name="Arrow",BackgroundTransparency=1,AnchorPoint=ab(.5,.5),Position=ag(.5,.5),Size=b(18,18),ZIndex=5},d1)
local d4={}
for d5,d6 in ipairs{{9,9,16,0},{13.6,6.2,8,45},{13.6,11.8,8,-45}}do
d4[d5]=a("Frame",{AnchorPoint=ab(.5,.5),Position=d(d6[1]/18,0,d6[2]/18,0),Size=b(d6[3],2),Rotation=d6[4],BorderSizePixel=0,ZIndex=6},d3)end
d1.MouseButton1Click:Connect(function()
Y()
local d5,d6=dQ()
d6.angle=(af(d6.angle/45+.5)*45+45)%360
ar"Tick"
Z()end)
bR(d_,function(d5)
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
d5=f(a("TextBox",{Name="Hex",BackgroundTransparency=1,ClearTextOnFocus=false,Text="",TextSize=13,TextXAlignment=am.Left,Position=b(14,eb),Size=b(74,26),ZIndex=9},dJ),{TextColor3="TextPrimary",FontFace=function()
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
if ec>=c.MAX_STOPS then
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
local eg={color=c.Sample(ed,ee),position=ee}
ai(ed,eg)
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
c.Current.paint[dN.Key],dL[dN.Key]=nil,nil
dM=1
Z()end,{Height=26,Align=am.Right})
ea=db(dJ,"",12,dz-84,eb,98,"TextMuted",{Align=am.Right,Height=26})
local ec=de(dw,dJ.Size.Y.Offset+8,dC)
local ed=a("ScrollingFrame",{Name="Parts",BackgroundTransparency=1,BorderSizePixel=0,Size=ag(1,1),CanvasSize=b(#c.Parts*62+12,0),ScrollBarThickness=0,ScrollingDirection=Enum.ScrollingDirection.X,ZIndex=4},ec)
local ee=f(a("UIStroke",{Thickness=2.5,ApplyStrokeMode=Enum.ApplyStrokeMode.Border}),{Color="Accent"})
local ef,eg={},{}
local eh,ei
local function ej(ek,el)
dN,F,dM=c.PartNamed[ek],ek,1
dr(el or ds(ek))
L()
local em=(dN.Index-1)*62
local en,eo=ed.CanvasPosition.X,dy-80
if em<en or em>en+eo then
ac(ed,h.Move,{CanvasPosition=ab(ad(0,em-eo/2),0)})end end
for ek,el in ipairs(c.Parts)do
local em=10+(ek-1)*62
local en=a("TextButton",{Name=el.Key,Text="",AutoButtonColor=false,BackgroundTransparency=1,Position=b(em,0),Size=d(0,62,1,0),ZIndex=5},ed)
local eo=f(a("Frame",{Name="Dab",AnchorPoint=ab(.5,0),Position=d(.5,0,0,dA and 7 or 10),Size=b(dB,dB),BorderSizePixel=0,ZIndex=6},en),{BackgroundColor3=function()
if el.Fill then
return i end
local eo=c.Painted[el.Key]
return eo and eo.Color or u(el.Key)[1].color end})
if el.Fill then
f(a("UIGradient",{},eo),{Color=function()
local ep=c.Painted[el.Key]
return ep and ep.Sequence or c.Sequence(u(el.Key))end,Rotation=function()
local ep=c.Painted[el.Key]
return ep and ep.Angle or 0 end})end
al(eo,dB*.3)
local ep=db(en,el.Name,11,0,(dA and 9 or 13)+dB,62,function()
return dN==el and e.TextPrimary or e.TextMuted end,{Align=am.Center,Height=16})
en.MouseButton1Click:Connect(function()
ar"Press"
ej(el.Key)end)
ef[el]={Dab=eo,Name=ep,Line=c.Hairline(eo)}end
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
local eo=c.Sequence(ek)
d0.Color,d2.Color=eo,eo
local ep=el and el.angle or 90
if not el and(dN.Key=="Accent"or dN.Key=="Toggles"or dN.Key=="Sliders")then
ep=0 end
dO(d2,"Rotation",ep)
dO(d3,"Rotation",ep)
dO(d1,"Visible",em)
dO(d_,"Size",b(em and dz-dG-14 or dz,26))
local eq=c.Luminance(c.Sample(ek,.5))>.45 and j or i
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
dW[er]=a("Frame",{Name="Stop",AnchorPoint=ab(.5,.5),Size=b(18,18),BorderSizePixel=0,ZIndex=6},d_)
al(dW[er],6)
eg[er]=a("UIStroke",{},dW[er])end
local et=er==dM
local eu,ev=o(es.color)
if et and dX then
eu,ev=dX[1],dX[2]end
local ew,ex=dV[er],dW[er]
dO(ew,"BackgroundColor3",es.color)
dO(ex,"BackgroundColor3",es.color)
dO(eg[er],"Color",c.RingColor(es.color))
dO(ew:FindFirstChildOfClass"UIStroke","Color",c.RingColor(es.color))
dO(ew,"Position",ag(eu,ev))
dO(ew,"Size",et and b(30,30)or b(22,22))
dO(ew,"ZIndex",et and 10 or 9)
dO(ex,"Position",d(es.position,13*(1-2*es.position),.5,0))
dO(ex,"ZIndex",et and 7 or 6)
dO(eg[er],"Thickness",et and 3 or 1.5)
dO(ex,"Visible",em)end
if not d5:IsFocused()then
d5.Text="#"..ek[dM].color:ToHex():upper()end
dO(d6,"Visible",en and#ek<c.MAX_STOPS)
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
es.Name.TextColor3=dN==er and e.TextPrimary or e.TextMuted end end end
local function ek(el)
if s(z.MinimizeButton,el)then
return g:Toggle(false)end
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
if aL(el)then
ek(el.Position)end end)
ai(S,el)
dj.Visible=true
L()
task.defer(function()
if not R and M==1 then
dr(ds(dN.Key))end end)
return function()
el:Disconnect()
dj.Visible=false end end
local function dw(dx)
local dy=bZ(da)
dy.Scope.hidden,dy.Attach,dy.Schedule=false,function()end,function()end
local dz=bq(da,dy)
dz.Frame=dx
return dz end
local function dx(dy,dz,dA)
local dB=a("Frame",{Name="Card",Position=b(aA,0),Size=d(1,-aA*2,0,0),AutomaticSize=Enum.AutomaticSize.Y,ZIndex=3},dy)
bV(dB,aa.CardRadius)
a("UIPadding",{PaddingTop=ao(0,12),PaddingBottom=ao(0,14),PaddingLeft=ao(0,14),PaddingRight=ao(0,14)},dB)
a4(dB,dA)
local dC=dw(dB)
local dD=a("Frame",{Name="Title",BackgroundTransparency=1,Size=d(1,0,0,22),LayoutOrder=dC:NextOrder()},dB)
df(dD,dz,0,0)
return dC end
local function dy(dz,dA,dB,dC,dD)
local dE=ae(af((dB-26-22-#dC*44-(dD and 30 or 0))/(#dC+(dD and 1 or 0))),10,16)
local dF=dx(dz,dA,dE)
local dG,dH={},false
for dI,dJ in ipairs(dC)do
local dK,dL=dJ[1],c.Settings[dJ[1]]
local dM=c.Setting(dK)or g.CornerRadius
dG[dK]=dF:AddSlider(nil,{Text=dJ[2],Min=dL[1],Max=dL[2],Default=dM,Suffix=dJ[3],Callback=function(dN)
if dH or c.Current.set[dK]==dN then
return end
Y(dK)
c.Current.set[dK]=dN
if dJ[4]then
if dK=="WindowCorner"then
D:SetCornerRadius(dN)end
an.Apply()end
Z()end})end
local dI=dD and dD(dF)
dF.Host:Build()
L=function(dJ)
if not dJ then
return end
dH=true
for dK,dL in pairs(dG)do
dL:SetValue(c.Setting(dK)or g.CornerRadius)end
dH=false
if dI then
dI()end end end
local function dz(dA,dB,dC)
local dD=false
local dE=dA:AddToggle(nil,{Text=dB,Default=not c.Current[dC],Callback=function(dE)
if dD then
return end
Y()
c.Current[dC]=not dE or nil
Z()end})
return function()
dD=true
dE:SetValue(not c.Current[dC])
dD=false end end
dt[2]=function(dA,dB)
dy(dA,"Glass",dB,{{"Clear","See-through","%"},{"Cards","Card strength","%"},{"Edge","Edge light","%"},{"Shine","Shine","%"},{"Shadow","Shadow","%"},{"Popups","See-through popups","%"}})end
dt[3]=function(dA,dB)
dy(dA,"Shape",dB,{{"WindowCorner","Window corners"," px",true},{"CardCorner","Card corners"," px",true},{"ButtonCorner","Button corners"," px",true},{"SwitchCorner","Switch corners"," px",true},{"SliderHeight","Slider height"," px",true},{"Border","Border width"," px",true}},function(dC)
return dz(dC,"Moving pixels","still")end)end
local dA={"Titles","Text","Small"}
dt[4]=function(dB,dC)
local dD=di.width-aA*2
local dE=dD-28
local dF=true
local dG,dH=4,6
local dI=af((dE-(dG-1)*dH)/dG)
local dJ=42
local dK=math.ceil(#bE/dG)
local dL=de(dB,0,40+dK*(dJ+dH)+6)
df(dL,"Font")
local dM,dN={},{}
for dO,dP in ipairs(bE)do
local dQ=f(a("TextButton",{Name="Face",Text="",AutoButtonColor=false,BackgroundTransparency=.92,BorderSizePixel=0,Position=b(14+(dO-1)%dG*(dI+dH),40+(dO-1)//dG*(dJ+dH)),Size=b(dI,dJ),ZIndex=4},dL),{BackgroundColor3="LensTint"})
an.Corner(dQ,9,"ButtonCorner",9)
dM[dP.Name]=f(a("UIStroke",{ApplyStrokeMode=Enum.ApplyStrokeMode.Border},dQ),{Color=function()
return g.FontFamily==dP.Name and e.Accent or e.Rim end})
dN[dO]=db(dQ,"Aa",18,0,3,dI,"TextPrimary",{Align=am.Center,Height=22})
f(dN[dO],{FontFace=function()
return bF(dP,aj(900,c.Setting"Weight"+200))end})
local dR=db(dQ,dP.Name,dP.Label or 10,0,25,dI,"TextMuted",{Align=am.Center,Height=13})
f(dR,{FontFace=function()
return bF(dP,500)end})
dQ.MouseEnter:Connect(function()
ac(dQ,h.Hover,{BackgroundTransparency=.84})end)
dQ.MouseLeave:Connect(function()
ac(dQ,h.Leave,{BackgroundTransparency=.92})end)
dQ.MouseButton1Click:Connect(function()
ar"Press"
Y()
c.Current.font=dP.Name
Z()
L(true)end)end
local dO=de(dB,dL.Size.Y.Offset+8,82)
db(dO,"Boldness",13,14,12,74,"TextSecondary",{Height=28})
local dP,dQ,dR
local function dS()
return c.Fonts[g.FontFamily]end
local function dT()
local dU=dS()
if dR~=dU.Weights then
dR=dU.Weights
if dP then
dP:Destroy()end
local dV={}
for dW,dX in ipairs(dU.Weights)do
dV[dW]=#dU.Weights<=4 and ch[dX]or"Aa"end
dP,dQ=dv(dO,90,11,dE-76,30,dV,function(dW)
return bF(dU,dU.Weights[dW])end,function(dW)
Y()
c.Current.set.Weight=dU.Weights[dW]
Z()
L(true)end)end
local dV,dW=c.Setting"Weight",1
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
local dV,dW=false,c.Settings.TextSize
local dX=dw(a("Frame",{Name="Size",BackgroundTransparency=1,Position=b(28,45),Size=b(dE-14,28),ZIndex=4},dO))
local dY=dX:AddSlider(nil,{Text="",Min=dW[1],Max=dW[2],Default=c.Setting"TextSize",Suffix="%",Compact=true,Callback=function(dY)
if dV or c.Setting"TextSize"==dY then
return end
Y"TextSize"
c.Current.set.TextSize=dY
an.Apply()
Z()end})
dX.Host:Build()
local dZ=dE/bi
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
c.Current.paint[ee]={stops={{color=ea,position=0}},angle=90}end end
X()end
d6=cr(d1,14,46,dE,d0,4,function(ea,eb,ec)
dB.ScrollingEnabled=false
Y()
ar"Press"
d9(ea,eb,ec)end,d9,function()
dB.ScrollingEnabled=true
d8=nil
Z()end)
d7=a("Frame",{Name="Knob",AnchorPoint=ab(.5,.5),Size=b(24,24),BorderSizePixel=0,ZIndex=9},d6)
al(d7,8)
local ea=a("UIStroke",{Thickness=3},d7)
local eb=46+af(d0*dZ+.5)+4
local ec=dc(d1,"Reset",13,14+dE-44,eb,44,"TextMuted",function()
Y()
for ec,ed in ipairs(dA)do
if d2==1 or d2==ec+1 then
c.Current.paint[ed]=nil end end
Z()end,{Height=30,Align=am.Right})
local ed=dw(a("Frame",{Name="Readable",BackgroundTransparency=1,Position=b(14,eb),Size=b(206,30),ZIndex=9},d1))
local ee=dz(ed,"Keep text readable","raw")
ed.Host:Build()
L=function(ef)
if ef then
dT()
dU()
for eg,eh in pairs(dM)do
local ei=g.FontFamily==eg
eh.Thickness,eh.Transparency=ei and 2 or 1,ei and 0 or.75
eh.Color=ei and e.Accent or e.Rim end
d5(d2)
dV=true
dY:SetValue(c.Setting"TextSize")
dV=false
ee()end
local eg=dA[d2==1 and 2 or d2-1]
local eh=c.Current.paint[eg]
local ei=eh and eh.stops[1].color or u(eg)[1].color
local ej,ek=o(ei)
if d8 then
ej,ek=d8[1],d8[2]end
d7.Position,d7.BackgroundColor3=ag(ej,ek),ei
ea.Color=c.RingColor(ei)
local el=false
for em,en in ipairs(dA)do
if(d2==1 or d2==em+1)and c.Current.paint[en]then
el=true end end
ec.Visible=el end
L(true)
return function()
dF=false end end
dt[5]=function(dB)
local dC=di.width-aA*2
local dD=af((dC-12)/2)
local dE=af(dD*.52)
local dF={}
local function dG(dH,dI,dJ)
local dK,dL=c.Resolve(dH.look)
local dM=dI==0
local dN=dL.Accent and dL.Accent.Sequence or ColorSequence.new(dK.AccentDeep,dK.Accent)
local dO=b(aA+dI%2*(dD+12),dJ+dI//2*(dE+34))
local dP=a("TextButton",{Name="Look",Text="",AutoButtonColor=false,BackgroundColor3=i,BorderSizePixel=0,Position=dO,Size=b(dD,dE),ZIndex=4},dB)
an.Corner(dP,12,"CardCorner",12)
local dQ=a("UIGradient",{Rotation=dL.Window and dL.Window.Angle or 115,Color=dL.Window and dL.Window.Sequence or ColorSequence.new{ColorSequenceKeypoint.new(0,dK.PaneTop),ColorSequenceKeypoint.new(.5,dK.PaneMid),ColorSequenceKeypoint.new(1,dK.PaneBottom)}},dP)
if dM then
f(dQ,{Color=b2,Rotation=aW("Window",115).Rotation})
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
return c.Painted.Cards and c.Painted.Cards.Color or e.Deep end})elseif dL.Cards then
dS.BackgroundColor3=dL.Cards.Color end
for dT,dU in ipairs{{.34,.4},{.8,.1}}do
local dV=a("UIGradient",{Color=dN},dR(dU[1],.24,dU[2],.13,nil,0,4))
if dM then
f(dV,{Color=a1})end end
for dT=0,1 do
dR(.34,.5+dT*.16,.34-dT*.1,.06,"TextPrimary",.35,2)end
local dT=db(dB,dH.name,13,dO.X.Offset+2,dO.Y.Offset+dE+6,dD-62,"TextPrimary",{Bold=true})
ai(dF,dP)
ai(dF,dT)
if dM then
ai(dF,db(dB,"In use",12,dO.X.Offset+dD-62,dO.Y.Offset+dE+6,60,x,{Align=am.Right}))else
dP.MouseButton1Click:Connect(function()
Y()
ar"Open"
local dU=c.Copy(dH.look)
dU.name,dU.mine=dH.name,true
_(dU)end)
ai(dF,dc(dB,"Delete",12,dO.X.Offset+dD-62,dO.Y.Offset+dE+2,60,"TextMuted",function()
local dU,dV=c.Find(dH.name)
if dV then
table.remove(c.Saved,dV)end
c.Relist()
c.Save()
L(true)end,{Medium=true,Align=am.Right,Height=26}))end end
local dH=de(dB,0,136)
local dI=dC-28
local function dJ(dK,dL,dM,dN,dO)
local dP=f(a("TextBox",{Name=dL,BackgroundTransparency=1,ClearTextOnFocus=false,Text="",PlaceholderText=dM,TextSize=13,TextXAlignment=am.Left,ClipsDescendants=true,Position=b(14,dK),Size=b(dI-112,36),ZIndex=8},dH),{TextColor3="TextPrimary",PlaceholderColor3="TextMuted",FontFace=function()
return aw.Medium end})
local dQ
dQ=dc(dH,dN,13,14+dI-108,dK,108,x,function()
dO(dP,dQ)end,{Align=am.Right,Height=36})
f(a("Frame",{Position=b(14,dK+37),Size=d(1,-28,0,1),BackgroundTransparency=.85,BorderSizePixel=0,Visible=dK<80,ZIndex=5},dH),{BackgroundColor3="Rim"})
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
local dP=c.Current.paint.Window
local dQ=c.CleanName(dN.Text)
if dQ==""then
dQ=c.FreeName(dP and c.Describe(dP.stops)or"Look")elseif dQ==c.DEFAULT_NAME or rawget(aJ,dQ)then
dQ=c.FreeName(dQ)end
local dR=c.Find(dQ)
if dR then
dR.look=c.Copy(c.Current)elseif#c.Saved>=24 then
return dM(dO,"Full, delete one")else
ai(c.Saved,1,{name=dQ,look=c.Copy(c.Current)})end
dN.Text=""
c.Relist()
c.Save()
L(true)
dM(dO,"Saved")end)
dJ(50,"MyCode","Share this look with a code","Copy my code",function(dN,dO)
local dP=c.Encode(c.Current)
local dQ=typeof(setclipboard)=="function"and setclipboard or typeof(toclipboard)=="function"and toclipboard
if dQ and pcall(dQ,dP)then
dM(dO,"Copied")else
dN.Text=dP end end)
dJ(90,"Paste","Paste a friend's code here","Use it",function(dN,dO)
local dP=c.Decode(dN.Text)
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
dG({name="Now",look=c.Current},0,146)
for dO,dP in ipairs(c.Saved)do
dG(dP,dO,146)end
dB.CanvasSize=b(0,146+math.ceil((#c.Saved+1)/2)*(dE+34)+6)end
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
if dH and c.PartNamed[dH]then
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
K=a("ScrollingFrame",{Name="Page",BackgroundTransparency=1,BorderSizePixel=0,Position=b(0,dL),Size=d(1,0,0,dM),CanvasSize=d(),AutomaticCanvasSize=dG~=5 and Enum.AutomaticSize.Y or Enum.AutomaticSize.None,ScrollingDirection=Enum.ScrollingDirection.Y,ScrollingEnabled=dG~=1,ScrollBarThickness=dG~=1 and 3 or 0,ScrollBarImageTransparency=.5,ZIndex=5},cS)
f(K,{ScrollBarImageColor3="Glyph"})
dD=dt[dG](K,dM)
if not dI then
K.Position=d(dK+dJ,0,0,dL)
local dN=K
dE(dN,1)
as(h.Move.Time*.7,function()
if dN.Parent then
dE(dN,0,h.Hover)end end)
ac(K,h.Move,{Position=b(0,dL)})end
for dN,dO in ipairs(dC)do
local dP=dN==dG
if dO.Icon then
dF(dO.Icon,dO.Icon:IsA"TextLabel"and"TextColor3"or"ImageColor3",dP and"Accent"or"Glyph")end
if dO.Label then
dF(dO.Label,"TextColor3",dP and"TextPrimary"or"TextMuted")end end
dB:SetTarget(aA+(dG-1)*dB.length)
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
local dO=f(a("Frame",{AnchorPoint=ab(.5,.5),Position=ag(.5,.5),Size=b(13,2),Rotation=dN,BorderSizePixel=0,ZIndex=9},dL),{BackgroundColor3="TextPrimary"})
al(dO,1)end end
if di.header>0 then
db(dg,"Customize",20,aA+4,12,240,"TextPrimary",{Bold=true,Height=24})
db(dg,"Tap any part of your menu to paint it",12,aA+4,36,320,"TextMuted",{Height=16})
dI(di.width-aA-15,29)elseif dH then
dI(di.width-aA-15,27)end
local dJ=di.width-aA*2-(dH and 40 or 0)
local dK=dJ/#w
local dL,dM=di.header+(di.header>0 and 0 or 8),di.tabs-(di.header>0 and 0 or 8)
local dN=a("Frame",{Name="Lens",BackgroundTransparency=1,Position=b(aA,dL),Size=b(dK,dM),ZIndex=5},dg)
local dO=be(dN,aa.TabRadius,5,true,true)
dB=bo(dN,dO,{Axis="X",Width=dK,MaxStretch=26,StretchPerSpeed=.04,Squash=3,PressX=4,PressY=2})
for dP,dQ in ipairs(w)do
local dR=a("TextButton",{Name=dQ.Name,Text="",AutoButtonColor=false,BackgroundTransparency=1,Position=b(aA+(dP-1)*dK,dL),Size=b(dK,dM),ZIndex=8},dg)
local dS={Icon=dQ.Icon and y(dR,dQ.Icon,19,9,"Glyph")}
if not dQ.Icon then
dS.Icon=db(dR,"Aa",16,0,0,40,"Glyph",{Align=am.Center,Bold=true,Height=20,Z=9})
dS.Icon.AnchorPoint=ab(.5,.5)end
if dS.Icon then
dS.Icon.Position=d(.5,0,dH and.5 or 0,dH and 0 or 17)end
if not(dH and dS.Icon)then
dS.Label=db(dR,dQ.Name,12,0,0,dK,"TextMuted",{Align=am.Center,Bold=true,Z=9})
dS.Label.Position=dS.Icon and b(0,dM-21)or d(0,0,.5,-9)end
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
db(dd(dh,dQ,aA+dR,6,dS,38,dT),dQ,13,0,0,dS,"TextPrimary",{Bold=true,Align=am.Center,Height=38,Z=9})end
dP("Undo",0,62,function()
local dQ=table.remove(J)
if dQ then
_(dQ)end end)
dP("Surprise me",70,110,function()
Y()
local dQ=c.Copy(c.Current)
dQ.name,dQ.mine=nil,true
local dR,dS=math.random(),(math.random()<.5 and-1 or 1)*(.06+math.random()*.14)
local dT=math.random()<.2
local dU,dV=dT and.12+math.random()*.2 or.55+math.random()*.4,dT and.97 or.4+math.random()*.6
local dW=(dR+.42+math.random()*.2)%1
dQ.paint={Window={angle=45*math.random(0,7),stops={{color=Color3.fromHSV(dR,dU,dV),position=0},{color=Color3.fromHSV((dR+dS)%1,dU,dV*.92),position=1}}},Accent={angle=0,stops={{color=Color3.fromHSV(dW,dT and.85 or.62,dT and.8 or 1),position=0},{color=Color3.fromHSV((dW+.07)%1,dT and.75 or.5,dT and.92 or 1),position=1}}}}
_(dQ)end)
local dQ=aj(124,di.width-aA*2-188)
local dR=f(a("TextButton",{Name="Done",Text="Done",TextSize=14,AutoButtonColor=false,BorderSizePixel=0,BackgroundColor3=i,AnchorPoint=ab(1,0),Position=d(1,-aA,0,6),Size=b(dQ,38),ZIndex=8},dh),{FontFace=function()
return aw.Bold end})
dR.Text=""
an.Corner(dR,10,"ButtonCorner",9)
c.Hairline(dR)
f(a("UIGradient",{},dR),{Color=a1})
db(dR,"Done",13,0,0,dQ,aB,{Bold=true,Align=am.Center,Height=38,Z=9})
dR.MouseButton1Click:Connect(function()
ar"Close"
z.Customizing.Close()end)end
function T(dH)
local dI,dJ=aY(),cD()
local dK,dL=B.Size.X.Offset,B.Size.Y.Offset
local dM=ae(dL,560,640)
local dN=aj(1,dI.X*.96/(dK+cq+b0),dI.Y*aa.ViewportFill/ad(dL,dM))*g.DPIScale
local dO=aF.TouchEnabled and not aF.KeyboardEnabled
local dP,dQ,dR
if dN>=(dO and.78 or.6)then
local dS=(dI.X-(dK+cq+b0)*dN)/2
dP={kind="wide",width=b0,height=dM,header=60,tabs=50,scale=dN,at=ab(dS+(dK+cq+b0/2)*dN,dI.Y/2)}
dQ,dR=ab(dS+dK*dN/2,dI.Y/2),dN elseif dI.X>dI.Y then
local dS,dT=ae(af(dI.X*.45),300,400),aj(dI.Y-24,560)
local dU,dV=dI.X-dS-36,dI.Y-dJ-12
dP={kind="side",width=dS,height=dT,header=0,tabs=46,scale=1,at=ab(dI.X-12-dS/2,dI.Y/2)}
dR=aj(dU/dK,dV/dL)
dQ=ab(12+dU/2,dJ+dV/2)else
local dS,dT=aj(dI.X-16,460),ae(af(dI.Y*.56),380,520)
local dU=dI.Y-dJ-dT-24
dP={kind="tall",width=dS,height=dT,header=0,tabs=58,scale=1,at=ab(dI.X/2,dI.Y-8-dT/2)}
dR=aj((dI.X-20)/dK,dU/dL)
dQ=ab(dI.X/2,dJ+4+dU/2)end
local dS=not di or di.kind~=dP.kind or di.width~=dP.width or di.height~=dP.height
di=dP
cQ.Size=b(dP.width,dP.height)
local dT={Position=b(dQ.X,dQ.Y)}
if dH then
B.Position,C.Scale=dT.Position,dR
cQ.Position,cR.Scale=b(dP.at.X,dP.at.Y),dP.scale else
ac(B,h.Move,dT)
ac(C,h.Move,{Scale=dR})
local dU=dP.kind=="tall"and ab(0,60)or ab(60,0)
cQ.Position,cR.Scale=b(dP.at.X+dU.X,dP.at.Y+dU.Y),dP.scale*.94
ac(cQ,h.Move,{Position=b(dP.at.X,dP.at.Y)})
ac(cR,h.Move,{Scale=dP.scale})end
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
cT.Corner.CornerRadius,c9.CornerRadius=ao(0,dH),ao(0,dH)
cT.Specular.Size=d(1,-dH*4,0,1)
cT.Edge.SliceScale=ad(dH,1)/aa.SliceBaseRadius end,Close=function(dH)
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
c.Save()end
dj:Destroy()
dk:Destroy()
local dI=z:FitScale()
local dJ=z.Phone and z.RestAt or z.KeepInReach(I,dI)
if dH then
z.CustomizeHome=nil
ac(B,h.Now,{Position=dJ})
ac(C,h.Now,{Scale=dI})
B.Position,C.Scale=dJ,dI
cQ:Destroy()
return end
as(h.Move.Time,function()
if not z.Customizing then
z.CustomizeHome=nil end end)
z.GoingHome=ac(B,h.Move,{Position=dJ})
ac(C,h.Move,{Scale=dI})
ac(cR,h.Exit,{Scale=cR.Scale*.9})
ac(cQ,h.Exit,{Position=cQ.Position+(di.kind=="tall"and b(0,di.height+40)or b(di.width+60,0))})
as(h.Exit.Time,function()
cQ:Destroy()end)end}
M=w[G]and G or nil
if typeof(G)=="string"then
for dH,dI in ipairs(w)do
if dI.Name==G then
M=dH end end end
if H and c.PartNamed[H]then
F=H end
ar"Open"
T(false)
dk.Visible=false
as(h.Move.Time,function()
if not R and M==1 then
dr(ds(F))end end)end end end
local function c8(i,j)
local k=bp("palette","")
if k then
return f(a("ImageLabel",{Name="Glyph",AnchorPoint=ab(.5,.5),Position=ag(.5,.5),Size=b(17,17),BackgroundTransparency=1,Image=a_(),ImageRectOffset=k,ImageRectSize=ab(aG,aG),ZIndex=j},i),{ImageColor3="TextPrimary"})end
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
function aD:AddPalette(i,j)
j=j or{}
local k=self:NextOrder()
local l=self:Control({Type="Palette",Text=j.Text or"Accent Gradient"},i,j,g.Options)
l.Tooltip=j.Tooltip or"Change the accent"
self:Mount(function()
local m=a("Frame",{Name="Palette",BackgroundTransparency=1,Size=d(1,0,0,46),LayoutOrder=k,Visible=l.Visible})
f(ap(m,{Name="Label",Text=l.Text,FontFace=at,TextSize=13,Size=d(1,0,0,18)}),{TextColor3="TextSecondary"})
local n=a("TextButton",{Name="Ramp",Text="",AutoButtonColor=false,AnchorPoint=ab(0,1),Position=d(0,0,1,0),Size=d(1,0,0,20),BackgroundColor3=aq(1,1,1),BorderSizePixel=0,ZIndex=2},m)
an.Bind(a("UICorner",{},n),b_)
f(a("UIGradient",{},n),{Color=a1})
local o=f(an.Border(n,.6),{Color="Rim"})
n.MouseEnter:Connect(function()
ac(o,h.Hover,{Transparency=.25})
ar"Hover"end)
n.MouseLeave:Connect(function()
ac(o,h.Leave,{Transparency=.6})end)
n.MouseButton1Click:Connect(function()
l:Open()end)
cm(l,n)
m.Parent,l.Holder=self.Frame,m end,l)
function l:Open()
g:OpenCustomize("Paint","Accent")end
return l end
local cQ,cR,cS,cT
local c9={Title="",Footer="",Icon=nil,Position=b(6,6),Size=b(760,600),AutoShow=true,Center=true,AlwaysOnTop=false,CornerRadius=14,NotifySide="Right",ShowCustomCursor=true,ToggleKeybind=Enum.KeyCode.RightControl,Brand="Fishy Studios",Theme=nil,ThemeSelect=nil,Blur=false,Bubble=true,Satellites=false,BubbleText=nil}
function g:CreateWindow(i)
i=bv(c9,i)
self.CornerRadius=i.CornerRadius
self.NotifySide=i.NotifySide
self.ShowCustomCursor=i.ShowCustomCursor
self.ToggleKeybind=i.ToggleKeybind
c5()
ck()
local j=c.Load()
c.Relist()
if i.Theme and rawget(aJ,i.Theme)and not(j and j.mine)then
j={base=i.Theme,paint={},set={},name=i.Theme}
self.Theme=i.Theme end
if j then
c.Current=j
local k,l=c.Resolve(j)
c.Painted=l
for m,n in pairs(k)do
e[m]=n end end
bW()
i.OwnCornerRadius=i.CornerRadius
i.CornerRadius=c.Current.set.WindowCorner or i.CornerRadius
self.CornerRadius=i.CornerRadius
b7()
local k={AlwaysOnTop=i.AlwaysOnTop,Tabs={},ActiveTab=nil,OnTabOrderChanged=nil,OnThemeChanged=nil}
local l={Info=i,Window=k,Found={}}
self.Window=k
local m=cE()
local n=g.IsMobile and aj(m.X,m.Y)<600
l.Phone,l.Shape=n,n and(m.X>m.Y and"side"or"up")or"desk"
if n then
aa.SidebarWidth,aa.HeaderButton,aa.PageHeaderHeight,aa.FooterHeight,aa.PagePadding=172,36,48,0,10
aa.HeaderReserve=8+aa.HeaderButtons*aa.HeaderButton+8 end
local o=cE()
local p=ab(i.Size.X.Scale*o.X+i.Size.X.Offset,i.Size.Y.Scale*o.Y+i.Size.Y.Offset)
p=ab(ad(p.X,aa.MinWindow.X),ad(p.Y,aa.MinWindow.Y))
local q=a("ScreenGui",{Name="FishyUI",ResetOnSpawn=false,IgnoreGuiInset=true,ClipToDeviceSafeArea=false,ZIndexBehavior=Enum.ZIndexBehavior.Sibling,DisplayOrder=i.AlwaysOnTop and 1000 or 100},nil)
self.ScreenGui=q
local r=a("Frame",{Name="Window",BackgroundTransparency=1,AnchorPoint=ab(.5,.5),Position=i.Center and ag(.5,.5)or(i.Position+b(p.X/2,p.Y/2)),Size=b(p.X,p.Y),Visible=false,ZIndex=1},q)
local s=a("UIScale",{Scale=1},r)
bm(r,22,"ShadowTransparency",0)
local t=a("Frame",{Name="Main",Size=ag(1,1),ClipsDescendants=true,ZIndex=1},r)
local u=ca(t,i.CornerRadius,50,true)
local v=a("Frame",{Name="Sheen",Size=d(1,0,.55,0),BackgroundColor3=aq(1,1,1),BorderSizePixel=0,ZIndex=2},t)
local w=al(v,i.CornerRadius)
f(a("UIGradient",{Rotation=90},v),{Transparency=cu})
l.ScreenGui,l.Holder,l.Scale,l.Main=q,r,s,t
local x=a("Frame",{Name="Overlay",BackgroundTransparency=1,Size=ag(1,1),ZIndex=150},r)
local y=a("TextButton",{Name="Scrim",Text="",AutoButtonColor=false,BackgroundTransparency=1,Position=b(-4000,-4000),Size=d(1,8000,1,8000),Visible=false,ZIndex=1},x)
l.Overlay=x
local z={}
function l:OpenPopup(A,B,C,D)
D=D or 1
l:ClosePopup(D)
A.ZIndex=9+D
A.Parent=x
if not A:FindFirstChild"PopupCatcher"then
a("TextButton",{Name="PopupCatcher",Text="",AutoButtonColor=false,BackgroundTransparency=1,Size=ag(1,1),ZIndex=0},A)end
y.Visible=true
ai(z,{Frame=A,OnClose=B,Stays=C})end
function l:ClosePopup(A)
while#z>=(A or 1)do
local B=table.remove(z)
y.Visible=#z>0
if B.OnClose then
B.OnClose()else
B.Frame:Destroy()end end end
local function A()
if z[1]and not z[#z].Stays then
l:ClosePopup(#z)end end
y.MouseButton1Click:Connect(A)
y.MouseButton2Click:Connect(A)
function l:ToLocal(B)
return(B-r.AbsolutePosition)/s.Scale end
local function B()
local C=l:ToLocal(q.AbsolutePosition)
local D=C+aY()/s.Scale
return ad(0,C.X),ad(0,C.Y),aj(r.Size.X.Offset,D.X),aj(r.Size.Y.Offset,D.Y)end
function l:PlacePopup(C,D,E,F,G)
local H=l:ToLocal(D.AbsolutePosition)
local I=D.AbsoluteSize/s.Scale
local J=C.Size.X.Offset
local K,L,M,N=B()
if G and N-ad(L,aa.PageHeaderHeight)>=F+16 then
L=ad(L,aa.PageHeaderHeight)end
local O=J>=I.X-1 and H.X or(H.X+I.X-J)
O=aj(ae(O,K+8,ad(K+8,M-J-8)),ad(M,J+16)-J-8)
local P=H.Y+I.Y+E
if P+F>N-8 and H.Y-E-F>L+8 then
C.AnchorPoint=ab(0,1)
C.Position=b(O,ad(L+F+8,aj(H.Y-E,N-8)))else
C.AnchorPoint=ab(0,0)
C.Position=b(O,aj(ae(P,L+8,ad(L+8,N-F-8)),ad(N,F+16)-F-8))end end
local C,D,E,F
local function G()
C=a("Frame",{Name="Tooltip",Size=b(0,0),AutomaticSize=Enum.AutomaticSize.XY,Visible=false,ZIndex=50},x)
local H=bc(C,8,20)
H.Edge.Position,H.Edge.Size=b(-9,-6),d(1,18,1,12)
H.Specular.Position=d(.5,0,0,-5)
a("UIPadding",{PaddingTop=ao(0,6),PaddingBottom=ao(0,6),PaddingLeft=ao(0,9),PaddingRight=ao(0,9)},C)
D=f(ap(C,{FontFace=at,TextSize=12,TextWrapped=true,TextTruncate=Enum.TextTruncate.None,AutomaticSize=Enum.AutomaticSize.Y,ZIndex=51}),{TextColor3="TextSecondary"})
E=a("UIScale",{Scale=1},C)
F=cx{{C,"BackgroundTransparency","PopupClear"},{H.Border,"Transparency","BorderTransparency"},{H.Specular,"BackgroundTransparency"},{H.Edge,"ImageTransparency","EdgeTransparency"},{D,"TextTransparency"}}end
local H,I,J=nil,0,0
function l:ShowTooltip(K,L)
H=K
I+=1
local M=I
as(os.clock()-J<.3 and.05 or.35,function()
if M~=I or H~=K or not K.Parent or next(bQ)then
return end
if z[1]and not K:IsDescendantOf(z[#z].Frame)then
return end
if not C then
G()end
D.Text=L
D.Size=b(aj(240,aC(L,12,Enum.Font.GothamMedium)*1.05+2),0)
local N=l:ToLocal(K.AbsolutePosition)
local O=K.AbsoluteSize/s.Scale
local P,Q,R,S=B()
local T=N.Y+O.Y+6
local U=T+44>S+60
C.AnchorPoint=ab(0,U and 1 or 0)
C.Position=b(ae(N.X,P+8,ad(P+8,R-260)),U and N.Y-6 or T)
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
local K=a("Frame",{Name="BrandHeader",BackgroundTransparency=1,Position=b(aa.SidebarInset+8,14),Size=d(0,aa.SidebarWidth-aa.SidebarInset*2-8,0,aa.BrandHeight-14),ZIndex=6},t)
local L=i.Brand~=""
local M=f(ap(K,{Name="Title",Text=i.Title~=""and i.Title or"FishyUI",TextSize=16,AnchorPoint=ab(0,.5),Position=d(0,0,.5,L and-8 or 0),Size=d(1,0,0,20),ZIndex=6}),{TextColor3="TextPrimary"})
if L then
f(ap(K,{Name="Brand",Text=i.Brand,FontFace=at,TextSize=11,AnchorPoint=ab(0,.5),Position=d(0,0,.5,10),Size=d(1,0,0,14),ZIndex=6}),{TextColor3="TextMuted"})end
local N=aa.BrandHeight+12
local O=a("ScrollingFrame",{Name="Sidebar",BackgroundTransparency=1,BorderSizePixel=0,Position=b(aa.SidebarInset,N),Size=d(0,aa.SidebarWidth-aa.SidebarInset*2,1,-(N+aa.FooterHeight+6)),CanvasSize=d(),ScrollBarThickness=0,ScrollingDirection=Enum.ScrollingDirection.Y,ZIndex=5},t)
local P=f(a("Frame",{Name="SidePlate",Position=b(8,8),Size=d(0,aa.SidebarWidth-12,1,-16),BorderSizePixel=0,ZIndex=1},t),{BackgroundColor3=cG"Sidebar",BackgroundTransparency=function()
return c.Painted.Sidebar and.2 or 1-e.CardFill*.84 end})
an.Corner(P,10,"CardCorner",12)
f(a("UIGradient",{},P),aW("Sidebar",90))
local Q=a("Frame",{Name="Content",BackgroundTransparency=1,Position=b(aa.SidebarWidth,0),Size=d(1,-aa.SidebarWidth,1,-aa.FooterHeight),ClipsDescendants=true,ZIndex=5},t)
local R=a("Frame",{Name="DragLayer",BackgroundTransparency=1,Size=ag(1,1),ZIndex=100},r)
l.Sidebar,l.Content,l.DragLayer=O,Q,R
local S=f(ap(t,{Name="Footer",Text=i.Footer,FontFace=at,TextSize=11,AnchorPoint=ab(0,1),Visible=not n,ZIndex=15}),{TextColor3="TextMuted"})
local function T()
if n then
return end
local U=aa.SidebarWidth-aa.SidebarInset*2-12
local V=aC(S.Text,11,Enum.Font.GothamMedium)<=U
S.TextXAlignment=V and am.Left or am.Center
S.Position=V and d(0,aa.SidebarInset+8,1,-14)or d(0,aa.SidebarWidth,1,0)
S.Size=V and b(U,18)or d(1,-aa.SidebarWidth-30,0,aa.FooterHeight)
Q.Size=d(1,-aa.SidebarWidth,1,V and-8 or-aa.FooterHeight)end
T()
local U=a("TextButton",{Name="ResizeGrip",Text="",AutoButtonColor=false,BackgroundTransparency=1,AnchorPoint=ab(1,1),Position=d(1,-5,1,-5),Size=b(aa.ResizeGrip,aa.ResizeGrip),Visible=not n,ZIndex=25},t)
local V={}
for W,X in ipairs{{center=ab(9.5,9.5),size=ab(9,1.5),rotation=45},{center=ab(10.75,13),size=ab(5,1.5),rotation=0},{center=ab(13,10.75),size=ab(1.5,5),rotation=0}}do
ai(V,f(a("Frame",{AnchorPoint=ab(.5,.5),Position=b(X.center.X,X.center.Y),Size=b(X.size.X,X.size.Y),Rotation=X.rotation,BackgroundTransparency=.35,BorderSizePixel=0,ZIndex=26},U),{BackgroundColor3="Glyph"}))end
local W
local function X(Y)
for Z,_ in ipairs(V)do
ac(_,h.Hover,{BackgroundColor3=Y and e.Accent or e.Glyph,BackgroundTransparency=Y and 0 or.35})end end
U.MouseEnter:Connect(function()
X(true)end)
U.MouseLeave:Connect(function()
if not W then
X(false)end end)
U.InputBegan:Connect(function(Y)
if not aL(Y)or l.Customizing then
return end
W=true
X(true)
local Z,_,da,db=Y.Position,r.Position,r.Size.X.Offset,r.Size.Y.Offset
aO(Y,function(dc)
local dd=s.Scale
local de=aY()
local df=dc-Z
local dg=ae(da+df.X/dd,aa.MinWindow.X,ad(aa.MinWindow.X,de.X*aa.ViewportFill/dd))
local dh=ae(db+df.Y/dd,aa.MinWindow.Y,ad(aa.MinWindow.Y,de.Y*aa.ViewportFill/dd))
r.Size=b(dg,dh)
r.Position=l.KeepInReach(d(_.X.Scale,_.X.Offset+(dg-da)*dd/2,_.Y.Scale,_.Y.Offset+(dh-db)*dd/2),dd)end,function()
W=false
X(false)end)end)
local function Y(Z)
local _,da=aY(),r.Size
return(aa.HeaderReserve+aa.Grip-da.X.Offset)*Z,_.X-(aa.SidebarInset+8+aa.Grip)*Z,n and 6 or ae(_.Y-da.Y.Offset*Z,0,cD()),_.Y-(K.Position.Y.Offset+30)*Z end
local function Z(_,da)
local db=aY()
return _.X.Scale*db.X+_.X.Offset-r.Size.X.Offset*da/2,_.Y.Scale*db.Y+_.Y.Offset-r.Size.Y.Offset*da/2 end
function l.KeepInReach(_,da)
local db,dc=Z(_,da)
local dd,de,df,dg=Y(da)
return _+b(ad(dd,aj(db,de))-db,ad(df,aj(dc,dg))-dc)end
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
local dj=l.KeepInReach(r.Position+b(df.X*.08,df.Y*.08),s.Scale)
dj=d(dj.X.Scale,af(dj.X.Offset+.5),dj.Y.Scale,af(dj.Y.Offset+.5))
dc,l.RestAt=dj,dj
da(dj,df,au.Glide)end
function l:BindDrag(de)
de.InputBegan:Connect(function(df)
if not aL(df)or l.Customizing then
return end
if l.Shape=="up"then
return l.PullSheet(df)end
if l.GoingHome then
l.GoingHome:Cancel()end
_.seen=nil
local dg,dh=df.Position,r.Position
local di,dj=Z(dh,s.Scale)
local dk,dl,dm,dn=Y(s.Scale)
dm,dn=aj(dm,dj)-dj,ad(dn,dj)-dj
local dp=false
aO(df,function(dq)
local dr=dq-dg
dp=dp or dr.Magnitude>2
local ds=ae(dr.Y,dm,dn)
ds+=math.sign(dr.Y-ds)*db(ah(dr.Y-ds),24)
r.Position=dh+b(dr.X,ds)end,function(dq)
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
r.Position=dh+b(0,dj>0 and dj or-db(-dj,10))end,function(dk)
if dk.Y>-200 and(dj>90 or dj>12 and dk.Y>700)then
l.AfterPour=function()
r.Position=dh end
g:Toggle(false)elseif dj~=0 then
da(dh,dk,au.Move)end end)end
function l.Arrange()
if not n then
return end
local dg=aY()
local dh=dg.Y>dg.X
local di=dh and"up"or"side"
if dh then
de=ae((dg.X-12)/322,1,1.25)
local dj=aj(dg.Y*.72,640)
r.Size=b(af((dg.X-12)/de),af(dj/de))
r.Position=d(.5,0,1,-af(dj/2)-4)else
de=ae((dg.X-16)/636,1,1.25)
local dj,dk=aj(dg.X-16,820),dg.Y-12
r.Size=b(af(dj/de),af(dk/de))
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
Q.Position,Q.Size=b(0,8),d(1,0,1,-dk-18)
if not df then
df=f(a("Frame",{Name="Grabber",AnchorPoint=ab(.5,0),Position=d(.5,0,0,6),Size=b(34,4),BackgroundTransparency=.5,BorderSizePixel=0,ZIndex=22},t),{BackgroundColor3="Rim"})
al(df,2)end else
local dk=bs.TopbarInset
local dl,dm=(dg.X-r.Size.X.Offset*de)/2,6
local dn=if dk.Min.X>dl+20 then ad(0,(dk.Max.Y-dm)/de-8)else 0
local dp=aa.BrandHeight+2+dn
K.Position=b(aa.SidebarInset+8,10+dn)
O.Position,O.Size=b(aa.SidebarInset,dp),d(0,aa.SidebarWidth-aa.SidebarInset*2,1,-dp-14)
O.ScrollingDirection=Enum.ScrollingDirection.Y
P.Position,P.Size=b(8,8),d(0,aa.SidebarWidth-12,1,-16)
Q.Position,Q.Size=b(aa.SidebarWidth,0),d(1,-aa.SidebarWidth,1,0)
dj=ad(0,math.ceil((dk.Min.X-dl)/de)-aa.SidebarWidth-aa.PagePadding)end
l.TitleIndent=dj
if df then
df.Visible=dh end
for dk,dl in ipairs{l.MinimizeButton,l.CustomizeButton,l.SearchButton}do
dl.Position=d(1,dl.Position.X.Offset,0,dh and 14 or 6)end
l.HeaderKey.Position=d(1,-10,0,dh and 17 or 9)
if l.ArrangeTabs then
l.ArrangeTabs()end end
local dg=f(a("Frame",{Name="HeaderKey",AnchorPoint=ab(1,0),Position=d(1,n and-10 or-14,0,14),Size=b(aa.HeaderButtons*aa.HeaderButton-(n and 4 or 0),30),BackgroundTransparency=.88,BorderSizePixel=0,ZIndex=19},t),{BackgroundColor3="LensTint"})
al(dg,10)
f(a("UIStroke",{Transparency=.7},dg),{Color="Rim"})
for dh=1,aa.HeaderButtons-1 do
f(a("Frame",{Name="Split",Position=d(dh/aa.HeaderButtons,0,0,8),Size=d(0,1,1,-16),BackgroundTransparency=.8,BorderSizePixel=0,ZIndex=20},dg),{BackgroundColor3="Rim"})end
l.HeaderKey=dg
local dh=cf(t,"Minimize",n and-8 or-14)
local di=f(a("Frame",{Name="Bar",AnchorPoint=ab(.5,.5),Position=ag(.5,.5),Size=b(11,2),BorderSizePixel=0,ZIndex=21},dh),{BackgroundColor3="TextPrimary"})
al(di,1)
dh.MouseEnter:Connect(function()
ac(di,h.Hover,{Size=b(13,2)})end)
dh.MouseLeave:Connect(function()
ac(di,h.Leave,{Size=b(11,2)})end)
dh.MouseButton1Click:Connect(function()
g:Toggle(false)end)
local dj=cf(t,"Customize",(n and-8 or-14)-aa.HeaderButton)
c8(dj,21)
dj.MouseButton1Click:Connect(function()
g:OpenCustomize()end)
local dk=cf(t,"Search",(n and-8 or-14)-aa.HeaderButton*2)
local dl=aH(dk,"search",nil,15,21)
if dl then
dl.Position=ag(.5,.5)
f(dl,{ImageColor3="TextPrimary"})end
l.MinimizeButton,l.CustomizeButton,l.SearchButton=dh,dj,dk
function l:OnThemeChanged()end
setmetatable(self,{__index=function(dm,dn)
if dn~="KeybindFrame"or dm.Unloaded then
return nil end
dm.KeybindFrame=cO(q)
return rawget(dm,"KeybindFrame")end})
function l:FitScale()
if n then
return de*g.DPIScale end
local dm=aY()
local dn=r.Size
local dp=aj(1,dm.X*aa.ViewportFill/dn.X.Offset,dm.Y*aa.ViewportFill/dn.Y.Offset)
return ad(.4,dp)*g.DPIScale end
function k:_rescale()
l.Arrange()
if l.Customizing then
return l.Customizing.Place(true)end
s.Scale=l:FitScale()
if not n then
r.Position=l.KeepInReach(r.Position,s.Scale)end end
av.Start()
cQ(l)
cR(l)
cS(l,dk)
cT(l)
l.Pods={}
l.OpenAttachments=function()end
l.PinControl=function()end
cP(l)
l.OpenCursors=function()end
bw,bx=nil,nil
b9(q)
l.Arrange()
local function dm()
bw,bx=nil,nil
k:_rescale()end
local dn=bt.CurrentCamera
if dn then
g:GiveSignal(dn:GetPropertyChangedSignal"ViewportSize":Connect(function()
dm()
if l.OnViewportChanged then
l.OnViewportChanged()end end))end
g:GiveSignal(q:GetPropertyChangedSignal"AbsoluteSize":Connect(dm))
if n then
g:GiveSignal(bs:GetPropertyChangedSignal"TopbarInset":Connect(dm))end
g:GiveSignal(aF.InputBegan:Connect(function(dp)
if not g.PlayerActed and r.Visible and aL(dp)then
local dq,dr,ds=dp.Position,r.AbsolutePosition,r.AbsoluteSize
g.PlayerActed=dq.X>=dr.X and dq.Y>=dr.Y and dq.X<=dr.X+ds.X and dq.Y<=dr.Y+ds.Y end
if aF:GetFocusedTextBox()then
return end
if dp.KeyCode==Enum.KeyCode.F and aF:IsKeyDown(Enum.KeyCode.LeftControl)then
l:OpenSearch()end
local dq=cY(g.ToggleKeybind)
if dq and dp.KeyCode==dq and not l.Listening then
g:Toggle()end end))
function k:SetCornerRadius(dp)
g.CornerRadius=dp
u.Corner.CornerRadius=ao(0,dp)
u.Specular.Size=d(1,-dp*4,0,1)
u.Edge.SliceScale=ad(dp,1)/aa.SliceBaseRadius
w.CornerRadius=ao(0,dp)
if l.Customizing then
l.Customizing.Corner(dp)end end
function k:SetFooter(dp)
S.Text=dp
T()end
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
g:Toggle(true)end end
if i.AutoShow then
g:Toggle(true)end
return k end
cQ=function(i)
local j,k,l,m,n=i.Window,i.Sidebar,i.Content,i.DragLayer,i.Scale
local o=aa.SidebarWidth-aa.SidebarInset*2
local p
local function q(r,s)
local t={}
for u,v in ipairs(r)do
if v~=s then
ai(t,v)end end
return t end
local function r()
return 1-(1-ce())*.6 end
local s=a("Frame",{Name="Indicator",BackgroundTransparency=1,Position=b(1,0),Size=d(1,-2,0,aa.TabHeight-2),Visible=false,ZIndex=6},k)
local t=be(s,11,6,true)
bC(t,7,28,28).Position=d(0,aa.RailX-1,.5,0)
local u=c.Grain(t,7,78,30,424,aN(0,1,.3,.9,1,.3),{ImageColor3="Accent",ImageTransparency=function()
return c.Faint(.25)end})
if u then
u.AnchorPoint=ab(1,.5)
u.Position=d(1,i.Phone and-6 or-30,.5,0)end
local v=bo(s,t,bM.TabLens)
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
y=bo(A,w,bM.Slot)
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
local F=aE()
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
M(J.Mark,J.MarkColor,L and aB()or e.Glyph)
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
U=Q*(R and M.full or aj(S,W and W.Tall or S))end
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
ai(dh,di,W)
V.order=dh
H(true,dh)
ar"Tick"end
return df end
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
V.LiftShadow=V.LiftShadow or bm(V.Entry,14,1,8)
ac(V.EntryScale,h.Enter,{Scale=aa.LiftScale})
ac(V.LiftShadow,h.Enter,{ImageTransparency=.35})
V.LiftRim=V.LiftRim or f(a("UIStroke",{ApplyStrokeMode=Enum.ApplyStrokeMode.Border,Transparency=1},V.Button),{Color="Rim"})
ac(V.LiftRim,h.Enter,{Transparency=.35})
ac(V.Label,h.Hover,{TextColor3=e.TextPrimary})
ac(V.Mark,h.Hover,{[V.MarkColor]=e.Accent})
V.Button.BackgroundColor3=ba(.3)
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
_.Button.BackgroundColor3=e.LensTint end end)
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
bf()end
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
if not g.Unloaded and not j.OnTabOrderChanged and not j.Ordered then
j:_order(Y)end end)end
function j:AddTab(Y,Z,_)
if typeof(Y)=="table"then
Z,_,Y=Y.Icon,Y.Description,Y.Name end
local da=bZ(i)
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
return dc()and aB()or e.Glyph end
local dh,di=bP(Z),nil
if not dh then
di=bp(Z,Y)
dh=di and a_()end
if dh then
db.IconImage=f(a("ImageLabel",{Name="Icon",AnchorPoint=ab(.5,.5),Position=d(0,aa.RailX,.5,0),Size=b(aa.IconSize+2,aa.IconSize+2),BackgroundTransparency=1,Image=dh,ImageRectOffset=di or Vector2.zero,ImageRectSize=di and ab(aG,aG)or Vector2.zero,ScaleType=Enum.ScaleType.Fit,ZIndex=11},de),{ImageColor3=dg})
db.Mark,db.MarkColor=db.IconImage,"ImageColor3"else
db.MarkTile=f(a("Frame",{Name="Icon",AnchorPoint=ab(.5,.5),Position=d(0,aa.RailX,.5,0),Size=b(22,22),BorderSizePixel=0,ZIndex=11},de),{BackgroundColor3="LensTint",BackgroundTransparency=function()
return dc()and 1 or.9 end})
al(db.MarkTile,7)
db.Mark,db.MarkColor=f(ap(db.MarkTile,{Text=c.Initial(Y),TextSize=12,TextXAlignment=am.Center,TextTruncate=Enum.TextTruncate.None,Size=ag(1,1),ZIndex=12},true),{TextColor3=dg}),"TextColor3"end
db.Label=f(ap(de,{Name="Label",Text=Y,TextSize=14,Position=b(aa.IconX+aa.IconSize+12,0),Size=d(1,-(aa.IconX+aa.IconSize+12+28),1,0),ZIndex=11}),{TextColor3=function()
return dc()and e.TextPrimary or e.TextSecondary end,FontFace=function()
return dc()and aw.Bold or aw.Medium end})
db.Fold,db.Chevron,db.ChevronParts,db.ChevronColor=bY(de,11,function()
return dc()and e.TextSecondary or e.TextMuted end)
db.Chevron.Visible=false
local dj=a("Frame",{Name="Drawer",BackgroundTransparency=1,ClipsDescendants=true,Position=b(0,aa.TabHeight),Size=d(1,0,0,0),ZIndex=10},dd)
db.Entry,db.Button,db.Hover,db.Drawer=dd,de,df,dj
local dk,dl,dm,dn
local dp=0
if i.Phone then
_=nil end
da:Mount(function()
dk=a("Frame",{Name="Page_"..Y,BackgroundTransparency=1,Size=ag(1,1),Visible=j.ActiveTab==db,ZIndex=5})
local dq=a("Frame",{Name="Header",BackgroundTransparency=1,Active=true,Size=d(1,0,0,aa.PageHeaderHeight),ZIndex=5},dk)
i:BindDrag(dq)
db.PageTitle=f(ap(dq,{Name="Title",Text=Y,TextSize=20,Position=b(aa.PagePadding+4,_ and 12 or 0),Size=d(1,-(aa.PagePadding+aa.HeaderReserve),0,_ and 24 or aa.PageHeaderHeight),ZIndex=6}),{TextColor3="TextPrimary"})
if i.Phone then
i.PlaceTitle(db)end
if _ then
f(ap(dq,{Text=_,FontFace=at,TextSize=12,Position=b(aa.PagePadding+4,36),Size=d(1,-(aa.PagePadding+aa.HeaderReserve),0,16),ZIndex=6}),{TextColor3="TextMuted"})end
dl=a("ScrollingFrame",{Name="Scroller",BackgroundTransparency=1,BorderSizePixel=0,Position=b(0,aa.PageHeaderHeight),Size=d(1,-4,1,-aa.PageHeaderHeight),CanvasSize=d(),AutomaticCanvasSize=Enum.AutomaticSize.Y,ScrollBarThickness=3,ScrollBarImageTransparency=.6,ScrollingDirection=Enum.ScrollingDirection.Y,ZIndex=5},dk)
f(dl,{ScrollBarImageColor3="Glyph"})
a("UIPadding",{PaddingTop=ao(0,2),PaddingBottom=ao(0,aa.PagePadding),PaddingLeft=ao(0,aa.PagePadding),PaddingRight=ao(0,aa.PagePadding-4)},dl)
a("UIListLayout",{Padding=ao(0,aa.ColumnGap),SortOrder=Enum.SortOrder.LayoutOrder},dl)
local dr=a("Frame",{Name="Columns",BackgroundTransparency=1,Size=d(1,0,0,0),AutomaticSize=Enum.AutomaticSize.Y,LayoutOrder=2},dl)
local function ds(dt)
local du=a("Frame",{Name=dt,BackgroundTransparency=1,Position=d(dt=="Left"and 0 or.5,dt=="Left"and 0 or aa.ColumnGap/2,0,0),Size=d(.5,-aa.ColumnGap/2,0,0),AutomaticSize=Enum.AutomaticSize.Y},dr)
a("UIListLayout",{Padding=ao(0,aa.ColumnGap),SortOrder=Enum.SortOrder.LayoutOrder},du)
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
O(db,dv,false)end)end)
da.Attach=function()
dk.Parent=l end
local function dq(dr)
local ds=dr.Box.Card.AbsolutePosition.Y-dl.AbsolutePosition.Y+dl.CanvasPosition.Y-2*n.Scale
local dt=ad(0,dl.AbsoluteCanvasSize.Y-dl.AbsoluteSize.Y)
dp=os.clock()+h.Move.Time+.05
ac(dl,h.Move,{CanvasPosition=ab(0,ae(ds,0,dt))})end
function db:_reveal(dr,ds)
if not dr or not dl then
return end
local dt,du=dr.AbsolutePosition.Y-dl.AbsolutePosition.Y,dl.AbsoluteSize.Y
local dv=ad(0,dl.AbsoluteCanvasSize.Y-du)
if dt<0 or dt+dr.AbsoluteSize.Y>du then
ac(dl,h.Move,{CanvasPosition=ab(0,ae(dl.CanvasPosition.Y+dt-du*.3,0,dv))})end
if not ds then
return end
local dw=a("Frame",{Name="Mark",BackgroundTransparency=1,Position=b(-6,-3),Size=d(1,12,1,6),ZIndex=9},dr)
al(dw,8)
local dx=f(a("UIStroke",{Thickness=1.5,Transparency=1},dw),{Color="Accent"})
ac(dx,h.Enter,{Transparency=.1})
as(1.2,function()
ac(dx,h.Move,{Transparency=1})end)
as(1.2+h.Move.Time,function()
dw:Destroy()end)end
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
local dr=j.ActiveTab
az.Release()
if dr and dr.Host.Built then
dr.Tall=aa.PageHeaderHeight+dr.Scroller.AbsoluteCanvasSize.Y/n.Scale+10 end
da.Scope.hidden=false
da:Build()
cB(da.Scope)
da:CatchUp()
j.ActiveTab=db
ar"Tab"
for ds,dt in ipairs(j.Tabs)do
if dt~=db and dt.Open then
dt.Open=false
L(dt)end end
if dr then
dr.Host.Scope.hidden=true end
dk.Visible=true
N(dr and dr.Host.Built and dr or nil,db,dr and table.find(j.Tabs,db)<table.find(j.Tabs,dr)and-1 or 1)
if#db.Sections>0 and not i.Phone then
db.Open=true
K(db)end
H(true)
if dr then
I(dr)end
I(db)end
de.MouseEnter:Connect(function()
if j.ActiveTab~=db and not p then
ac(df,h.Hover,{BackgroundTransparency=.94})
ac(db.Label,h.Hover,{TextColor3=e.TextPrimary})end end)
de.MouseLeave:Connect(function()
if p and p.tab==db then
return end
ac(df,h.Leave,{BackgroundTransparency=1})
if j.ActiveTab~=db then
ac(db.Label,h.Leave,{TextColor3=e.TextSecondary})end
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
de.InputBegan:Connect(function(dr)
if not aL(dr)or p then
return end
db.SuppressClick=false
local ds,dt=dr.UserInputType==Enum.UserInputType.Touch,dr.Position
local du,dv,dw=false,false,nil
local function dx()
if p or dv or g.Unloaded or#j.Tabs<2 then
return end
du,db.SuppressClick=true,true
U(db)end
if ds then
dw=as(aa.DragHold,dx)end
aO(dr,function(dy)
local dz=dy-dt
if not du and not dv and dz.Magnitude>=aa.DragSlop then
if ds then
dv=true else
dx()end end
if not du or not p or p.releasing then
return end
p.dx,p.dy=dz.X/n.Scale,dz.Y/n.Scale
ak.Wake(T)end,function(dy,dz)
if dw then
pcall(task.cancel,dw)end
if not du or not p then
return end
local dA=p.slot==p.slot0 and os.clock()-p.began<.25
V(dA,dy,dz)
if dA and not dz then
db:Show()end end)end)
local function dr(ds)
local dt=a("TextButton",{Name="Sub_"..ds.Name,Text="",AutoButtonColor=false,BackgroundTransparency=1,Position=b(0,aa.DrawerPadTop+(ds.Index-1)*aa.SubHeight),Size=d(1,0,0,aa.SubHeight),ZIndex=11},dj)
ds.Label=f(ap(dt,{Name="Label",Text=ds.Title,FontFace=at,TextSize=13,TextTransparency=db.Open and 0 or 1,Position=b(aa.SubLabelX,0),Size=d(1,-(aa.SubLabelX+8),1,0),ZIndex=12}),{TextColor3=function()
return db.ActiveSection==ds and e.TextPrimary or e.TextMuted end})
dt.MouseEnter:Connect(function()
if db.ActiveSection~=ds then
ac(ds.Label,h.Hover,{TextColor3=e.TextSecondary})end end)
dt.MouseLeave:Connect(function()
if db.ActiveSection~=ds then
ac(ds.Label,h.Leave,{TextColor3=e.TextMuted})end end)
dt.MouseButton1Click:Connect(function()
O(db,ds,false)
dq(ds)end)end
local function ds()
local dt=a("Frame",{Name="Bead",BackgroundTransparency=1,Position=b(aa.SubLabelX-12,0),Size=d(1,12-aa.SubLabelX,0,aa.BeadHeight),ZIndex=11},dj)
local du=be(dt,8,11)
f(du,{BackgroundTransparency=function()
return db.Open and r()or 1 end})
return dt,du end
function db.BuildDrawer()
if db.Bead then
return end
local dt,du=ds()
db.BeadBody=du
db.Bead=bo(dt,db.BeadBody,bM.Bead)
for dv,dw in ipairs(db.Sections)do
dr(dw)end
if db.ActiveSection then
db.Bead:SetTarget(B(db.ActiveSection.Index))
db.Bead:Snap()end end
local function dt(du,dv)
local dw=#db.Sections+1
local dx={Name=du,Title=du,Index=dw,Box=dv}
ai(db.Sections,dx)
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
db.BeadBody.BackgroundTransparency=r()
for dy,dz in ipairs(db.Sections)do
dz.Label.TextTransparency=0 end end
if i.Shape~="up"then
H(false)end
return dx end
local function du()
db.CardOrder+=1
return db.CardOrder end
function db:AddLeftGroupbox(dv,dw,dx)
local dy=co(i,da,function()
return dm end,dv,dw,du(),dx)
dt(dv,dy)
return dy end
function db:AddRightGroupbox(dv,dw,dx)
local dy=co(i,da,function()
return dn end,dv,dw,du(),dx)
dt(dv,dy)
return dy end
local function dv(dw,dx)
local dy=cN(i,da,dw,du())
local dz=dt(dx or"Tabbox",dy)
local dA=dy.AddTab
function dy:AddTab(dB)
local dC=dA(dy,dB)
if not dx then
local dD={}
for dE,dF in ipairs(dy.Tabs)do
ai(dD,dF.Name)end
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
return if dw.IsNormal then bb()else e.Warning end
if not dx then
if dz.Visible==false then
return end
local dB=a("Frame",{Name="WarningBox",Size=d(1,0,0,0),AutomaticSize=Enum.AutomaticSize.Y,LayoutOrder=1,Visible=false},dl)
f(bV(dB,aa.CardRadius),{Color=dA,Transparency=function()
return.6 end})
local dC=a("Frame",{BackgroundTransparency=1,Size=d(1,0,0,0),AutomaticSize=Enum.AutomaticSize.Y},dB)
a("UIPadding",{PaddingTop=ao(0,11),PaddingBottom=ao(0,12),PaddingLeft=ao(0,52),PaddingRight=ao(0,14)},dC)
a4(dC,2)
local dD=f(a("Frame",{Name="Tile",BackgroundTransparency=.8,BorderSizePixel=0,Position=b(12,12),Size=b(28,28),ZIndex=3},dB),{BackgroundColor3=dA})
al(dD,8)
dx={Box=dB,Tile=dD}
dx.Title=f(ap(dC,{TextSize=14,Size=d(1,0,0,18),LayoutOrder=1}),{TextColor3="TextPrimary"})
dx.Text=f(ap(dC,{FontFace=at,TextSize=13,RichText=true,TextWrapped=true,TextTruncate=Enum.TextTruncate.None,TextYAlignment=Enum.TextYAlignment.Top,Size=d(1,0,0,0),AutomaticSize=Enum.AutomaticSize.Y,LayoutOrder=2}),{TextColor3="TextSecondary"})end
local dB=if dz.IsNormal then"info"else"triangle-alert"
if dx.Name~=dB then
dx.Name=dB
if dx.Sign then
dx.Sign:Destroy()end
dx.Sign=aH(dx.Tile,dB,nil,17,4)
if dx.Sign then
dx.Sign.Position=ag(.5,.5)
f(dx.Sign,{ImageColor3=dA})else
dx.Sign=f(ap(dx.Tile,{Text=dz.IsNormal and"i"or"!",TextSize=15,TextXAlignment=am.Center,Size=ag(1,1),ZIndex=4}),{TextColor3=dA})end
dx.Tile.BackgroundColor3=dA()
dx.Box:FindFirstChildOfClass"UIStroke".Color=dA()end
dx.Box.Visible=dz.Visible~=false
dx.Title.Text=dz.Title or"Notice"
dx.Text.Text=dz.Text or""end
function db:UpdateWarningBox(dz)
local dA=dw~=nil
dw=bv(dw or{},dz)
dw.Visible=(dz or{}).Visible
if da.Built then
dy(dw)elseif not dA then
da:Mount(function()
dy(dw)end)end end
function db:SelectSection(dz)
for dA,dB in ipairs(db.Sections)do
if dB.Name==dz then
da:Build()
O(db,dB,false)
dq(dB)
return end end end
db.Mover=C(db)
ai(j.Tabs,db)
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
a9[da],da.TextSize=nil,Z and 11 or 14
if not Z then
aV(da)end
da.TextXAlignment=Z and am.Center or am.Left
da.Position=Z and b(1,34)or b(aa.IconX+aa.IconSize+12,0)
da.Size=Z and d(1,-2,0,15)or d(1,-(aa.IconX+aa.IconSize+12+20),1,0)
if not Z then
Y.Entry.AnchorPoint=ab(.5,0)end end
function i.ArrangeColumns(Y)
local Z=Y.Columns
if not Z then
return end
local _,da=i.Shape=="up",Z:FindFirstChildOfClass"UIListLayout"
if _ and not da then
a("UIListLayout",{Padding=ao(0,aa.ColumnGap),SortOrder=Enum.SortOrder.LayoutOrder},Z)elseif da and not _ then
da:Destroy()end
for db,dc in ipairs{"Left","Right"}do
local dd=Z[dc]
dd.LayoutOrder=db
dd.Size=_ and ag(1,0)or d(.5,-aa.ColumnGap/2,0,0)
dd.Position=_ and d()or d(db==1 and 0 or.5,db==1 and 0 or aa.ColumnGap/2,0,0)end end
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
local Z,_,da={},{},{}
for db,dc in ipairs(j.Tabs)do
Z[dc.Name]=dc end
for db,dc in ipairs(Y)do
local dd=Z[dc]
if dd and not da[dd]then
ai(_,dd)
da[dd]=true end end
for db,dc in ipairs(j.Tabs)do
if not da[dc]then
ai(_,dc)end end
j.Tabs=_
H(true)end end
do
local i={Tuck={Length=62,Depth=9,Radius=5,Join=9},Rest={Length=104,Depth=40,Radius=15,Join=13},ListWidth=188,ListHead=44,ListFoot=42,ListRow=34,ListRadius=18,ListJoin=16,FloatHeight=42,Magnet=72,Catch=30,Pull=74,TuckAfter=4}
local j={Tuck={Length=66,Depth=11,Radius=6,Join=10},Rest={Length=110,Depth=44,Radius=16,Join=14},ListWidth=196,ListHead=46,ListFoot=38,ListRow=44,ListRadius=18,ListJoin=16,FloatHeight=46,Magnet=72,Catch=34,Pull=84,TuckAfter=4}
local k,l,m,n=a2,aZ,bn,aM
local o={"Top","Right","Bottom","Left"}
local p=ap
local q=.35
local r=.15
cR=function(s)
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
local H=bm(G,17,"ShadowTransparency",1)
local I=a("Frame",{Name="Body",BackgroundColor3=aq(1,1,1),BorderSizePixel=0,Size=ag(1,1),ZIndex=2},G)
local J=aE()
local K=al(I,z.Rest.Radius)
f(a("UIGradient",{Rotation=90},I),{Color=bU})
local L=bS(I,z.Rest.Radius,.8,3)
local M=f(a("UIStroke",{Transparency=bz()},I),{Color="Rim"})
local N={}
for O=1,2 do
N[O]=bB(G,3)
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
local _,da=if Z then av.StrengthColor(U)else e.Glyph,Z and 0 or.65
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
local S=bC(R,5,28,28)
local T=f(a("ImageLabel",{Name="Icon",BackgroundTransparency=1,AnchorPoint=ab(.5,.5),Size=b(18,18),ScaleType=Enum.ScaleType.Fit,ZIndex=6},R),{ImageColor3=aB})
local U=f(t(R,{Name="Letter",Text="",TextSize=14,AnchorPoint=ab(.5,.5),Size=b(24,20),TextXAlignment=am.Center,ZIndex=6}),{TextColor3=aB})
local V=a("Frame",{Name="Stats",BackgroundTransparency=1,AnchorPoint=ab(.5,.5),Position=ag(.5,.5),Size=ag(1,1),ZIndex=5},R)
local W,X=Q(V)
local Y=f(t(V,{Name="Ping",Text="--",TextSize=13,AnchorPoint=ab(.5,.5),Size=b(36,16),TextXAlignment=am.Center,TextTruncate=Enum.TextTruncate.None,ZIndex=5}),{TextColor3="TextPrimary"})
local Z=f(t(R,{Name="Label",Text=y,TextSize=14,AnchorPoint=ab(0,.5),Position=d(0,45,.5,0),Size=d(1,-116,0,20),Visible=false,ZIndex=5}),{TextColor3="TextPrimary"})
local _,da
local function db()
_=aj(180,math.ceil(aC(y,14,Enum.Font.GothamBold)/aS()*1.06)+4)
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
dg[dh]=a("Frame",{AnchorPoint=ab(.5,.5),BorderSizePixel=0,Size=b(3,3),ZIndex=5},dc)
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
J(U,"Text",c.Initial(dj and dj.Name or y))end end
local dj
local function dk(dl)
local dm=av.Strength(av.Ping)
local dn=av.Ping and tostring(af(av.Ping+.5))or"--"
if E.mode=="Tuck"then
if dm~=E.sliverShown or dl then
E.sliverShown=dm
for dp,dq in ipairs(dg)do
dq.BackgroundColor3=if dp<=ad(1,dm)then av.StrengthColor(dm)else e.Glyph
dq.BackgroundTransparency=dp<=ad(1,dm)and 0 or.6 end end
return end
X(dm,dl)
if Y.Text~=dn then
Y.Text=dn end
if dj and E.mode=="List"then
dj.Refresh(dm,dn,dl)end end
f(dc,{BackgroundColor3=function()
task.defer(function()
if not g.Unloaded and G.Visible then
dk(true)end end)
return bb()end})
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
if g.IsMobile then
if dx==l then
dC=aj(dC,dz*.56)end
if dx==n then
dB=ad(dB,dz*.44)end
if dx==m then
dB,dC=ad(dB,dz*.36),aj(dC,dz*.64)end end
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
return aj(z.ListHead+dz+z.ListFoot,dl.Y-2*z.ListJoin-16)end
local dz={0,0,0,0}
local dA,dB={0,0,0,0},{0,0,0,0}
local dC,dD,dE=0,0,0
local function dF()
local dG=E.mode
if dG=="Window"then
local dH
dB[1],dB[2],dB[3],dB[4],dH=s.PillWindowRect(F)
dD,dE=g.CornerRadius*dH,0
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
local dM=aj(dI,dp(dH)-dI)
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
local dM,dN=self.s-self.sGoal,dG and au.Quick or self.glide or au.Glide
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
dz[dP],dA[dP]=ak.Solve(dz[dP],dA[dP],dB[dP],dR and not dO and au.Quick or au.Move,1,dK)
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
dL.want=ae(aj(dE+ae(dY*.03,-5,16),dZ-dS,dX),0,40)
if dE==0 then
dL.want=0 end
local d_=af(aj(dL.size,ad(0,dX))+.5)
dL.Place(J,dM,dN,d_,ad(dO,0)-dT,ad(dP,0)-dU,aj(dQ,dl.X)-dT,aj(dR,dl.Y)-dU,dV)end
function E:Render()
local dL,dM,dN,dO=af(dz[1]+.5),af(dz[2]+.5),af(dz[3]+.5),af(dz[4]+.5)
dN,dO=ad(dN,dL+4),ad(dO,dM+4)
local dP=self.docked and self.mode~="Window"
local dQ={dP and dM<=1,dP and dN>=dl.X-1,dP and dO>=dl.Y-1,dP and dL<=1}
local dR=af(aj(dC,(dN-dL)/2,(dO-dM)/2)+.5)
local dS=dR+1
local dT,dU=dQ[n]and-dS or dL,dQ[k]and-dS or dM
local dV,dW=dQ[l]and dl.X+dS or dN,dQ[m]and dl.Y+dS or dO
J(G,"Position",b(dT,dU))
J(G,"Size",b(dV-dT,dW-dU))
J(K,"CornerRadius",ao(0,dR))
J(L,"SliceScale",ad(dR,1)/aa.SliceBaseRadius)
local dX=ae(dR*1.3,12,28)
J(H,"SliceScale",dX/aa.GlowRingInset)
J(H,"Size",d(1,dX*2,1,dX*2))
local dY,dZ=(dQ[n]and dS+dm[n]or 0),(dQ[k]and dS+dm[k]or 0)
local d_,d0=(dQ[l]and dS+dm[l]or 0),(dQ[m]and dS+dm[m]or 0)
J(P,"Position",b(dY,dZ))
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
local d1=dT and(g.IsMobile and 34 or 6)or 0
J(dh,"Position",b(-d1,-d1))
J(dh,"Size",d(1,d1*2,1,d1*2))
J(dh,"Visible",not dS and dR~="Window")
av.CountFrames("pill",dS)end
E.Layout=dQ
local dR
local function dS()
dO(dM)
dM=as(z.TuckAfter,function()
if not g.Unloaded and E.mode=="Rest"and E.docked and not E.press and not E.near then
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
local dY=f(t(dX,{Text=y,TextSize=14,Position=b(18,2),Size=d(1,-52,1,0),ZIndex=7}),{TextColor3="TextPrimary"})
local dZ,d_=cI(dX,7)
dZ.Position=d(1,-22,.5,1)
for d0,d1 in ipairs(d_)do
f(d1,{BackgroundColor3="TextMuted"})end
local d0=a("ScrollingFrame",{Name="Rows",BackgroundTransparency=1,BorderSizePixel=0,ScrollBarThickness=0,ScrollingDirection=Enum.ScrollingDirection.Y,Position=b(0,z.ListHead),Size=d(1,0,1,-z.ListHead-z.ListFoot),CanvasSize=d(),ZIndex=6},dW)
local d1=a("Frame",{Name="Foot",BackgroundTransparency=1,AnchorPoint=ab(0,1),Position=d(0,0,1,-4),Size=d(1,0,0,26),ZIndex=6},dW)
f(a("Frame",{Name="Line",Position=b(18,-5),Size=d(1,-36,0,1),BackgroundTransparency=.86,BorderSizePixel=0,ZIndex=6},d1),{BackgroundColor3="Rim"})
local d2,d3=Q(d1)
d2.Position=d(0,23,.5,0)
local function d4(d5,d6,d7,d8,d9)
return f(t(d1,{TextSize=12,FontFace=d9,AnchorPoint=ab(d6,0),Position=d5,Size=d(0,56,1,0),TextXAlignment=d7,TextTruncate=Enum.TextTruncate.None,ZIndex=7}),{TextColor3=d8})end
local d5=d4(b(35,0),0,am.Left,"TextPrimary",bj)
local d6=d4(d(.5,14,0,0),.5,am.Center,"TextSecondary",at)
local d7=d4(d(1,-18,0,0),1,am.Right,"TextSecondary",at)
local d8={Frame=dW,Title=dY}
function d8.Refresh(d9,ea,eb)
d3(d9,eb)
local ec=av.Clock(os.clock()-av.SessionStart):gsub("^00:","")
for ed,ee in pairs{[d5]=ea.." ms",[d6]=(av.Fps>0 and av.Fps or"--").." fps",[d7]=ec}do
if ed.Text~=ee then
ed.Text=ee end end end
local d9={}
function d8.Fill()
for ea,eb in ipairs(u.Tabs)do
local ec=d9[eb]
if not ec then
ec={}
ec.Button=a("TextButton",{Name="Tab_"..eb.Name,Text="",AutoButtonColor=false,BackgroundTransparency=1,Size=d(1,0,0,z.ListRow),ZIndex=6},d0)
ec.Plate=f(a("Frame",{Position=b(9,1),Size=d(1,-18,1,-3),BorderSizePixel=0,BackgroundTransparency=1,ZIndex=6},ec.Button),{BackgroundColor3="LensTint"})
al(ec.Plate,9)
ec.Tile=bC(ec.Button,6,24,24,7)
ec.Tile.Position=d(0,27,.5,0)
ec.Open=be(ec.Plate,9,6,true)
local ed=function()
return u.ActiveTab==eb and aB()or e.TextSecondary end
if eb.IconImage then
ec.Glyph=f(a("ImageLabel",{AnchorPoint=ab(.5,.5),Position=d(0,27,.5,0),Size=b(17,17),BackgroundTransparency=1,Image=eb.IconImage.Image,ImageRectOffset=eb.IconImage.ImageRectOffset,ImageRectSize=eb.IconImage.ImageRectSize,ScaleType=Enum.ScaleType.Fit,ZIndex=7},ec.Button),{ImageColor3=ed})else
ec.Mark=f(a("Frame",{AnchorPoint=ab(.5,.5),Position=d(0,27,.5,0),Size=b(22,22),BackgroundTransparency=.9,BorderSizePixel=0,ZIndex=6},ec.Button),{BackgroundColor3="LensTint"})
al(ec.Mark,7)
ec.Glyph=f(t(ec.Button,{Text=c.Initial(eb.Name),TextSize=12,AnchorPoint=ab(.5,.5),Position=d(0,27,.5,0),Size=b(20,20),TextXAlignment=am.Center,ZIndex=7}),{TextColor3=ed})end
ec.Label=f(t(ec.Button,{Text=eb.Name,FontFace=at,TextSize=g.IsMobile and 15 or 13,Position=b(47,0),Size=d(1,-63,1,0),ZIndex=7}),{FontFace=function()
return u.ActiveTab==eb and aw.Bold or aw.Medium end,TextColor3=function()
return u.ActiveTab==eb and e.TextPrimary or e.TextSecondary end})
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
g:Toggle(true)end
ec.Button.MouseButton1Click:Connect(ec.Pick)
d9[eb]=ec end
local ed=u.ActiveTab==eb
ec.Button.Position=b(0,(ea-1)*z.ListRow)
ec.Plate.BackgroundTransparency=1
ec.Open.Visible,ec.Tile.Visible=ed,ed
if ec.Mark then
ec.Mark.Visible=not ed end
ec.Label.FontFace=ed and aw.Bold or aw.Medium
ec.Label.TextColor3=ed and e.TextPrimary or e.TextSecondary
ec.Glyph[eb.IconImage and"ImageColor3"or"TextColor3"]=ed and aB()or e.TextSecondary end
d0.CanvasSize=b(0,#u.Tabs*z.ListRow)end
dX.InputBegan:Connect(function(ea)
dT(ea)end)
d1.InputBegan:Connect(function(ea)
dT(ea)end)
dX.MouseButton1Click:Connect(function()
if not E.carried then
g:Toggle(true)end end)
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
eb=ec and aF.InputBegan:Connect(function(ed)
if not aL(ed)and ed.UserInputType~=Enum.UserInputType.MouseButton2 or dG or E.mode~="List"then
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
dX.Size=b(z.ListWidth,dy())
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
bf()end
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
E.glide=au.Glide
E.sSpeed,E.sGoal=0,d3
if d4*d2>0 then
local d5=ae(ah(d2/d4),1/r,math.sqrt(au.Move))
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
if not aL(d1)then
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
if dG~=d5 or d5.moved or g.Unloaded then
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
if g.Unloaded or E.mode=="Window"or E.mode=="Hidden"then
return end
if d5.list then
if not d7 then
dj.LetGo()end elseif d5.moved then
d0(d6)else
dL()
if d7 and E.mode=="Drag"then
d0(Vector2.zero)elseif not d2 and not d7 then
g:Toggle(true)end end end)end
dh.InputBegan:Connect(dT)
dh.MouseEnter:Connect(function()
if aF:GetLastInputType()==Enum.UserInputType.Touch then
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
av.OnTick(function()
if G.Visible and E.mode~="Window"and E.mode~="Drag"then
dk()end end)
local d1={}
local function d2(d3,d4)
for d5,d6 in ipairs(d1)do
d6:Cancel()end
table.clear(d1)
for d5,d6 in ipairs{{I,"BackgroundTransparency",0},{M,"Transparency",bz()},{L,"ImageTransparency",.8},{H,"ImageTransparency",e.ShadowTransparency}}do
local d7=1-(1-d6[3])*d3
if d4 then
ai(d1,ac(d6[1],d4,{[d6[2]]=d7}))else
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
local d9=table.find(o,d5)and d6 or(g.IsMobile and.38 or.46)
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
av.CountFrames("pill",false)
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
g:OnUnload(function()
dO(dM)
dO(dN)
if dj then
dj.Watch(false)end
F:Destroy()end)
s.ScreenGui:GetPropertyChangedSignal"DisplayOrder":Connect(function()
F.DisplayOrder=s.ScreenGui.DisplayOrder+1 end)
b9(F)
d4()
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
cS=function(n,o)
local p=n.Window
local function q(r)
local s
while r.Within do
if r.Hidden then
return nil end
if r.Type=="Settings"then
s=r.Parent end
r=r.Within end
return r,s end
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
ai(w,{Name=C,Path=z,Rank=G*10+A,Index=#w,Go=B})end
for y,z in ipairs(p.Tabs)do
x(z.Name,"Tab",0,function()
s(z)end)
for A,B in ipairs(z.Sections)do
if not B.Box.Tabs then
x(B.Title,z.Name,1,function()
s(z,B.Box)end)end end end
for y,z in ipairs(n.Found)do
local A,B,C=z[1],q(z[2])
local D=B and r(B)
if D and A.Text and A.Text~=""and A.Visible~=false then
x(A.Text,D.Name..(B.Name and"  /  "..B.Name or""),2,function()
s(D,B,function()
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
bc(w,12,40)
n:PlacePopup(w,o,8,v)
local x=aH(w,"search",nil,15,3)
if x then
x.Position=b(22,j/2)
f(x,{ImageColor3="TextMuted"})end
f(a("Frame",{Position=b(10,j),Size=d(1,-20,0,1),BackgroundTransparency=.82,BorderSizePixel=0,ZIndex=3},w),{BackgroundColor3="Rim"})
local y=f(a("TextBox",{Name="Search",BackgroundTransparency=1,Position=b(38,0),Size=d(1,-50,0,j),Text="",PlaceholderText="Search the menu",TextSize=14,TextXAlignment=am.Left,ClearTextOnFocus=false,ZIndex=3},w),{TextColor3="TextPrimary",PlaceholderColor3="TextMuted",FontFace=aX.Medium.FontFace})
aV(y)
local z=a("ScrollingFrame",{Name="Results",BackgroundTransparency=1,BorderSizePixel=0,Position=b(0,j+5),Size=d(1,0,1,-j-9),CanvasSize=d(),ScrollBarThickness=2,ScrollingDirection=Enum.ScrollingDirection.Y,ZIndex=2},w)
f(z,{ScrollBarImageColor3="Accent"})
local A=f(ap(z,{FontFace=at,TextSize=13,TextXAlignment=am.Center,Size=d(1,0,0,k),ZIndex=3}),{TextColor3="TextMuted"})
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
G.Name=f(ap(G.Button,{FontFace=at,TextSize=13,Position=b(10,4),Size=b(i-34,16),ZIndex=4}),{TextColor3="TextPrimary"})
G.Path=f(ap(G.Button,{FontFace=at,TextSize=11,Position=b(10,20),Size=b(i-34,14),ZIndex=4}),{TextColor3="TextMuted"})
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
local G=aj(#C,m)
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
cT=function(k)
local l=k.Window
function k:Ask(m,n)
local o=tostring(m.Description or m.Text or"")
local p=b1:GetTextSize(o,13*aS(),Enum.Font.GothamMedium,ab((i-j*2)/aw.Room/1.05,2000))
local q=o~=""and math.ceil(p.Y*1.04)+4 or 0
local r=j+20+(q>0 and q+6 or 0)+16+32+j
local s=a("Frame",{Name="Dialog",Size=b(i,0),ClipsDescendants=true})
bc(s,14,40)
f(ap(s,{Name="Title",Text=tostring(m.Title or"Are you sure?"),TextSize=15,Position=b(j,j),Size=b(i-j*2,20),ZIndex=3}),{TextColor3="TextPrimary"})
f(ap(s,{Name="Description",Text=o,FontFace=at,TextSize=13,RichText=true,TextWrapped=true,TextTruncate=Enum.TextTruncate.None,TextYAlignment=Enum.TextYAlignment.Top,Position=b(j,j+26),Size=b(i-j*2,q),ZIndex=3}),{TextColor3="TextSecondary"})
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
local z=y.Risky and"Danger"or y.Primary and"Accent"or"LensTint"
local A=(y.Risky or y.Primary)and.1 or.84
local B=f(a("TextButton",{Name="Answer",Text=tostring(y.Text or y[1]or"OK"),AutoButtonColor=false,BorderSizePixel=0,BackgroundTransparency=A,TextSize=13,TextTruncate=Enum.TextTruncate.AtEnd,Position=b(j+(x-1)*(w+8),r-j-32),Size=b(w,32),ZIndex=3},s),{BackgroundColor3=z,FontFace=aX.Bold.FontFace,TextColor3=function()
return if z=="Accent"then aB()elseif z=="Danger"then(c.Luminance(e.Danger)>.45 and e.Ink or aq(1,1,1))else e.TextPrimary end})
al(B,9)
aV(B)
B.MouseEnter:Connect(function()
ac(B,h.Hover,{BackgroundTransparency=A-.08})end)
B.MouseLeave:Connect(function()
ac(B,h.Leave,{BackgroundTransparency=A})end)
B.MouseButton1Click:Connect(function()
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
local A=self.Level
function u:Dismiss()
if z then
k:ClosePopup(A)end end
ar"Open"
k:OpenPopup(x.Shell,function()
z=false
if t~=n then
as(h.Move.Time,function()
t:Destroy()end)end
ac(y,h.Exit,{BackgroundTransparency=1})
x.Close()end,m.Dismissable==false,A)
return u end
function l:AddDialog(m,n)
if not g.Toggled then
g:Toggle(true)end
return k:Ask(typeof(m)=="table"and m or n or{})end end end
do
function g:Toggle(i)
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
bu()
b7()
self:UpdateKeybindFrame()
local o=self.Window and self.Window._W
if o and o.Customizing then
o.Customizing.Refresh()end end
if bW()then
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
local v=p and p.Holder.Visible and cA(o)
self.ThemeMorph=a7.Heartbeat:Connect(function(w)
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
bu(true,not(p and p.Holder.Visible),v and v())end)else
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
if not j and not rawget(aJ,i)then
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
ai(j,{color=l.Value,position=l.Time})end end
c.Current.paint.Accent=j and{stops=j,angle=0}or nil
local k,l=c.Resolve(c.Current)
c.Painted=l
e.Accent,e.AccentDeep=k.Accent,k.AccentDeep
bu(true)
local m=self.Window and self.Window._W
if m and m.Customizing then
m.Customizing.Refresh()end end
function g:FactoryReset()
c6()
ck()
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
l.WindowClear,l.PopupClear=aj(j.PaneTransparency*.5,.16),0 end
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
self.Window:_rescale()end end
function g:OnUnload(j)
ai(self.UnloadSignals,j)end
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
az.Stop()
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
table.clear(a5)
table.clear(a6)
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
table.clear(bk)
table.clear(bN)
table.clear(bO)
table.clear(bl.Members)
table.clear(an.Bound)
table.clear(a9)
table.clear(ax.New)
table.clear(ax.Lists)end
((typeof(getgenv)=="function"and getgenv())or _G).Library=g
return g end
