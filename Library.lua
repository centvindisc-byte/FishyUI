-- Generated from src/ by tools/build.sh: edit src/, not this. To write a script with it, read API.md instead.
--[[
    FishyUI — liquid glass UI library by Fishy Studios
    Drop-in API replacement for deividcomsono/Obsidian

    Target : Roblox client, Luau, any executor. Also previews in Studio edit mode.
    Load   : loadstring(game:HttpGet("https://raw.githubusercontent.com/centvindisc-byte/FishyUI/main/Library.lua"))()
]]
local d,b,ag,aq,ab,ap,ad,aj,af,ae,ah,ai,an,at=UDim2.new,UDim2.fromOffset,UDim2.fromScale,UDim.new,Vector2.new,Color3.new,math.max,math.min,math.clamp,math.floor,math.abs,table.insert,Enum.TextXAlignment,task.delay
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
ai(i,NumberSequenceKeypoint.new(j[k],j[k+1]))end
return NumberSequence.new(i)end
local bf=Font.fromEnum(Enum.Font.GothamBold)
local av=Font.new(bf.Family,Enum.FontWeight.Medium)
local bG=Font.fromEnum(Enum.Font.RobotoMono)
local aw={Bold=bf,Medium=av,Mono=bG,Room=1}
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
j.Deep=j.Deep or k and j.PaneMid:Lerp(ap(),.62)or ap(1,1,1)
j.Ink=j.PaneBottom:Lerp(ap(),k and.3 or.8)
j.WindowClear=aj(j.PaneTransparency*.5,.16)
j.CardFill=j.CardFill or(k and.5 or.64)
j.Calm=j.Calm or 0
j.PopupClear=0 end
local e=table.clone(aI.Dusk)
local aJ="FishyUI"
local bH=aJ.."/theme.txt"
local cq=.45
local c={MAX_STOPS=8,FILE=aJ.."/looks.json",DEFAULT_NAME="My look",START="Dusk",READABLE=3.4,Parts={{Key="Window",Fill=true},{Key="Sidebar",Fill=true},{Key="Cards",Fill=true},{Key="Toggles",Fill=true},{Key="Sliders",Fill=true},{Key="Accent",Fill=true},{Key="Buttons",Fill=true},{Key="Fields",Fill=true},{Key="Tabs",Fill=true},{Key="Popups",Fill=true},{Key="Titles"},{Key="Text"},{Key="Small",Name="Small text"},{Key="Icons"},{Key="Knobs"},{Key="Borders"},{Key="Edge",Name="Edge light"},{Key="Shadow"}},PartNamed={},Settings={Clear={0,60,"a"},Cards={0,100,"b"},Edge={0,100,"c"},Shine={0,60,"d"},Shadow={0,100,"e"},Popups={0,40,"f"},WindowCorner={0,28,"g"},CardCorner={0,20,"h"},ButtonCorner={0,16,"i"},SwitchCorner={0,12,"j"},SliderHeight={12,28,"k"},Border={0,3,"l"},Weight={100,900,"m"},TextSize={85,120,"n"}},Current={base="Dusk",paint={},set={}},Saved={},Fonts={},Painted={}}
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
local n=af(m.position,0,1)
if n>k+.001 and n<.998 then
ai(j,ColorSequenceKeypoint.new(n,m.color))
k=n end end
ai(j,ColorSequenceKeypoint.new(1,i[#i].color))
return ColorSequence.new(j)end
function c.Readable(i,j,k,l)
local m=c.Luminance(j)>.4 and ap()or ap(1,1,1)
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
local o,p=ap(1,1,1),ap()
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
return ae(l[i]*100+.5)end
return({CardCorner=12,ButtonCorner=9,SwitchCorner=8,SliderHeight=20,Border=1,Weight=500,TextSize=100})[i]end
function c.Encode(i)
local j={"FISHY1","b"..i.base}
for k,l in ipairs(c.Parts)do
local m=i.paint[l.Key]
if m then
local n=string.format("p%d_%d_",l.Index,(m.angle or 90)%360)
for o,p in ipairs(m.stops)do
n..=p.color:ToHex():upper()..string.format("%02X",ae(p.position*100+.5))end
ai(j,n)end end
local k={}
for l,m in pairs(i.set)do
ai(k,"s"..c.Settings[l][3]..string.format("%d",ae(m+.5)))end
for l,m in pairs(i.tokens or{})do
if typeof(m)=="Color3"then
ai(k,"t"..l.."_"..m:ToHex():upper())else
ai(k,"n"..l.."_"..string.format("%d",ae(m*1000+.5)))end end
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
if m=="b"and rawget(aI,n)then
j.base=n elseif m=="p"then
local o,p,q=n:match"^(%d%d?)_(%d%d?%d?)_(%x+)$"
local r=o and c.Parts[tonumber(o)]
if r and#q%8==0 then
local s={}
for t=1,aj(#q/8,r.Fill and c.MAX_STOPS or 1)do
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
local q=o and e[o]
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
if typeof(isfolder)=="function"and typeof(makefolder)=="function"and not isfolder(aJ)then
makefolder(aJ)end
writefile(c.FILE,bF:JSONEncode{version=2,current=c.Encode(c.Current),mine=c.Current.mine==true,saved=i})end)end
function c.Load()
if typeof(readfile)~="function"or typeof(isfile)~="function"then
return nil end
local i
pcall(function()
if isfile(c.FILE)then
local j=bF:JSONDecode(readfile(c.FILE))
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
ai(c.Saved,{name=n,look=m})end end elseif isfile(bH)then
local j=readfile(bH)
if j~="Amethyst"and rawget(aI,j)then
i={base=j,paint={},set={}}end end end)
return i end
local bI={c.DEFAULT_NAME}
function c.Find(i)
for j,k in ipairs(c.Saved)do
if k.name==i then
return k,j end end
return nil end
function c.Relist()
table.clear(bI)
ai(bI,c.DEFAULT_NAME)
for i,j in ipairs(c.Saved)do
ai(bI,j.name)end end
setmetatable(aI,{__index=function(i,j)
if j==c.DEFAULT_NAME then
return e end
local k=c.Find(j)
return k and(c.Resolve(k.look))or nil end})
local function aC()
local i=e.Accent
local j=.3*i.R+.59*i.G+.11*i.B>.55
return j and e.Ink or ap(1,1,1)end
local function bZ()
if c.Painted.Window then
return c.Painted.Window.Sequence end
local i=e.LensTint
local j=ap(i.R*.6,i.G*.6,i.B*.6)
local k=if e.PaneMid.G<.5 then aj(e.PaneTransparency,.3)*.9 else 0
return ColorSequence.new{ColorSequenceKeypoint.new(.0,e.PaneTop:Lerp(j,k)),ColorSequenceKeypoint.new(.5,e.PaneMid:Lerp(j,k)),ColorSequenceKeypoint.new(1.0,e.PaneBottom:Lerp(j,k))}end
local function cS()
return ColorSequence.new{ColorSequenceKeypoint.new(.00,c.Current.paint.Edge and e.EdgeMid or ap(1,1,1)),ColorSequenceKeypoint.new(.40,e.EdgeMid),ColorSequenceKeypoint.new(1.00,e.EdgeLow)}end
local function cr()
local i=e.SheenTransparency
return aN(0,i,.55,i+(1-i)*.65,1,1)end
local cs={GlassEdge="rbxassetid://108437916503362",GlassGlow="rbxassetid://99623734860368",Spark="rbxassetid://86707188750389"}
local function a6(i,j)
return TweenInfo.new(i,Enum.EasingStyle[j],Enum.EasingDirection.Out)end
local g={Now=a6(0,"Quad"),Press=a6(.1,"Quad"),Hover=a6(.18,"Quart"),Leave=a6(.32,"Quart"),Enter=a6(.26,"Quint"),Exit=a6(.16,"Quad"),Move=a6(.4,"Quint")}
local aa={ViewportFill=.94,MinWindow=ab(600,400),FooterHeight=28,ResizeGrip=18,HeaderButton=32,HeaderButtons=3,SliceBaseRadius=18,GlowRingInset=28,SidebarWidth=208,SidebarInset=12,BrandHeight=56,TabHeight=38,TabGap=4,TabRadius=10,IconX=12,IconSize=16,SubHeight=28,DrawerPadTop=2,DrawerPadBottom=6,BeadHeight=24,DragHold=.22,DragSlop=8,LiftScale=1.03,PageHeaderHeight=60,PagePadding=14,ColumnGap=12,CardPadding=12,CardRadius=12,ElementGap=8,Grip=72,TapSlop=6,PingGood=100,PingFair=200}
aa.RailX=aa.IconX+aa.IconSize/2
aa.SubLabelX=aa.RailX+14
aa.HeaderReserve=14+aa.HeaderButtons*aa.HeaderButton+14
local as={Grip=1400,Quick=900,Move=520,Glide=150,Give=.9}
local bJ={TabLens={Height=aa.TabHeight,MaxStretch=22,StretchPerSpeed=.045,Squash=5,PressX=4,PressY=2,FlareRest=.62,FlarePeak=.24},Bead={Height=aa.BeadHeight,MaxStretch=9,StretchPerSpeed=.035,Squash=1,PressX=0,PressY=0},Slot={Height=aa.TabHeight,MaxStretch=12,StretchPerSpeed=.04,Squash=3,PressX=0,PressY=0},ListLens={Height=28,MaxStretch=10,StretchPerSpeed=.03,Squash=3,PressX=0,PressY=0}}
local h={LocalPlayer=aT.LocalPlayer,IsMobile=aF.TouchEnabled and not aF.KeyboardEnabled,ScreenGui=nil,Window=nil,KeybindFrame=nil,Toggled=false,Unloaded=false,Options={},Toggles={},Labels={},Buttons={},DependencyBoxes={},Signals={},UnloadSignals={},Icons={},Themes=aI,ThemeOrder=bI,Theme=c.DEFAULT_NAME,StartTheme=c.START,Language="en",FontFamily="Gotham",AccentGradient=nil,Registry={},ActivityLog={},ActivityListeners={},CornerRadius=14,DPIScale=1,NotifySide="Right",ShowCustomCursor=true,Cursor="Default",CursorStyles={"Default"},ForceCheckbox=false,ShowToggleFrameInKeybinds=true,ToggleKeybind=Enum.KeyCode.RightControl,Scheme={BackgroundColor=e.PaneMid,MainColor=e.PaneTop,AccentColor=e.AccentDeep,OutlineColor=e.PaneTop,FontColor=e.TextPrimary,RedColor=e.Danger,DarkColor=e.PaneBottom,WhiteColor=ap(1,1,1),Font=bf}}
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
return a("UICorner",{CornerRadius=aq(0,j)},i)end
local am={Bound={},Corners={}}
function am.Get(i,j)
return c.Current.set[i]or j end
function am.Bind(i,j)
am.Bound[i]=j
j(i)
return i end
function am.Corner(i,j,k,l)
local m=k..j
local n=am.Corners[m]
if not n then
n=function(o)
o.CornerRadius=aq(0,ae(j*am.Get(k,l)/l+.5))end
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
local function b_(i)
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
n=b_(n)end
local o=1-(1-n)*j
if m[4]then
m[4]:Cancel()end
m[4]=k and ac(m[1],k,{[m[2]]=o})
if not k then
m[1][m[2]]=o end end end end
local bg={}
local a_=nil
local bK={}
local bh={Members={}}
local b0={bh}
local function cT(i)
local j={hidden=i,stale=false,Members={}}
ai(b0,j)
return j end
local function cv(i)
local j=bK[i]or bh
j.Members[i],bK[i],bg[i],h.Registry[i]=nil,nil,nil,nil end
setmetatable(h.Registry,{__newindex=function(i,j,k)
rawset(i,j,k)
bh.Members[j]=k end})
local b1,b2=0,false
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
bK[i]=a_
local m=a_ or bh
m.Members[i]=k
b1+=1
if b1>=1000 and not b2 then
b2=true
task.defer(function()
b2,b1=false,0
if not h.Unloaded then
cU()end end)end end
if not l then
l={}
bg[i]=l end
for m,n in pairs(j)do
local o=b_(n)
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
local o=b_(n)
if l[m]~=o or not(k or m=="Rotation")then
l[m]=o
i[m]=o end end end
local function bq(i,j,k)
for l,m in ipairs(b0)do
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
local i=c.Painted.Accent
return i and i.Sequence or ColorSequence.new(e.AccentDeep,e.Accent)end
local function cy()
local i=c.Painted.Toggles
return i and i.Sequence or a0()end
local function cW()
local i=c.Painted.Sliders
return i and i.Sequence or a0()end
local b3=ColorSequence.new(ap(1,1,1))
local function aV(i,j,k)
return{Color=function()
local l=c.Painted[i]
if l then
return l.Sequence end
return k and k()or b3 end,Rotation=function()
local l=c.Painted[i]
return l and l.Angle or j end}end
function h:Log(i)
ai(self.ActivityLog,1,{time=os.date"%H:%M:%S",title=tostring(i)})
while#self.ActivityLog>20 do
table.remove(self.ActivityLog)end
for j,k in ipairs(self.ActivityListeners)do
self:SafeCallback(k)end end
local function b4()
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
local function bL(i,j)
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
return af((r.X-o-s.X-u)/ad(1,t.X-u*2),0,1),af((r.Y-p-s.Y)/ad(1,t.Y),0,1)end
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
ai(j,aH"StarterGui")else
if typeof(gethui)=="function"then
local k,l=pcall(gethui)
if k and typeof(l)=="Instance"then
ai(j,l)end end
ai(j,aH"CoreGui")
if aT.LocalPlayer then
ai(j,aT.LocalPlayer:WaitForChild"PlayerGui")end end
for k,l in ipairs(j)do
if pcall(function()
i.Parent=l end)and i.Parent==l then
return end end end
function h:GiveSignal(i)
ai(self.Signals,i)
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
i.Again=true
ai(ak.pending,i)elseif not i.Awake then
i.Awake=true
ai(ak.active,i)end
if ak.connection then
return end
ak.connection=a5.RenderStepped:Connect(function(j)
j=aj(j,.25)
local k=aj(j,1/20)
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
return c.Current.paint.Edge and ap(1,1,1)or e.Rim end})
cC(m,"ImageTransparency",k)
f(a("UIGradient",{Rotation=104,Transparency=aN(0,0,.50,.30,1,.08)},m),{Color=cS})
return m end
local function bi(i,j,k,l)
local m=f(a("ImageLabel",{Name="Shadow",AnchorPoint=ab(.5,.5),Position=ag(.5,.5),Size=d(1,j*2,1,j*2),BackgroundTransparency=1,Image=cs.GlassGlow,ScaleType=Enum.ScaleType.Slice,SliceCenter=Rect.new(50,50,78,78),SliceScale=j/aa.GlowRingInset,ZIndex=l or 0},i),{ImageColor3="Shadow"})
cC(m,"ImageTransparency",k)
return m end
local function cZ(i,j,k,l)
local m=f(a("Frame",{Name="Specular",AnchorPoint=ab(.5,0),Position=d(.5,0,0,1),Size=d(1,-j,0,1),BackgroundColor3=ap(1,1,1),BorderSizePixel=0,ZIndex=l or 1},i),{BackgroundTransparency=function()
return 1-(1-k)*(1-e.Calm)end})
a("UIGradient",{Transparency=aN(0,1,.5,0,1,1)},m)
return m end
local function bQ()
local i=e.PaneMid
return af((i.R*.3+i.G*.6+i.B*.1-.35)/.3,0,1)end
local function a8(i)
local j,k=c.Painted.Popups,c.Painted.Window
if j then
return c.Sample(j.Stops,i)end
local l=if k and#k.Stops>1 then.3 else 1
local m=e.LensTint
local n=(1-bQ())*(.2+.8*af((ad(e.Rim.R,e.Rim.G,e.Rim.B)-.58)/.42,0,1))*(1-.7*e.Calm)
local o=ap(m.R*.54,m.G*.56,m.B*(.76-.2*e.Calm))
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
if c.Contrast(j,i)>=c.READABLE then
break end
j=j:Lerp(e.TextPrimary,.1)end
return j end
local function bu()
return ad(0,e.BorderTransparency-.12)end
local function b6(i,j,k,l)
i.BackgroundColor3=ap(1,1,1)
i.BorderSizePixel=0
f(i,{BackgroundTransparency=l and"WindowClear"or"PaneTransparency"})
local m=al(i,j)
local n=f(a("UIGradient",{Rotation=115},i),l and aV("Window",115,bZ)or aV("Popups",90,bR))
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
return c.Current.paint.Borders and.4 or.68+e.BorderTransparency*.3 end
local function cD(i)
return function()
return c.Painted[i]and ap(1,1,1)or e.Deep end end
local function b7()
return.5+.28*ad(bQ(),e.Field.G)end
local function bv()
return if c.Current.paint.Borders then e.Rim else e.Rim:Lerp(e.LensTint,ad(bQ(),.85))end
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
local o=a("Frame",{BackgroundTransparency=1,Position=b(n,n),Size=d(1,-n*2,1,-n*2),ZIndex=m},k.Ring)
a("UICorner",{CornerRadius=aq(.5,0)},o)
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
m(k.Clip,"Size",b(p+v,p))else
x,y=n==aL and q or s-p,w and r-p or t-v
z,A=n==aL and p or 0,w and 0 or p+v
m(k.Clip,"Size",b(p,p+v))end
m(k.Clip,"Position",b(x,y))
m(k.Ring,"Position",b(z,A))
m(k.Ring,"Size",b(p*2,p*2))
m(k.GlassStroke,"Thickness",math.ceil(p*.45)+v+2)
local B=ae(af((y+p/2)/ad(1,u),0,1)*20+.5)/20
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
return not k and c.Painted.Fields end
i.BorderSizePixel=0
f(i,{BackgroundColor3=function()
return l()and ap(1,1,1)or e.Field end,BackgroundTransparency=function()
if l()then
return.12 end
return aj(e.FieldTransparency,.5+.4*ad(bQ(),e.Field.G))end})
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
local m=a("Frame",{Name="Fill",BackgroundColor3=ap(1,1,1),BorderSizePixel=0,ZIndex=j},i)
f(a("UIGradient",{},m),{Color=k,Rotation=function()
local n=c.Painted[l]or c.Painted.Accent
return n and n.Angle or 0 end})
return m end
local function b9(i,j,k,l)
local m=f(a("Frame",{Name="Knob",AnchorPoint=ab(.5,.5),Size=b(j,j),BorderSizePixel=0,ZIndex=l},i),{BackgroundColor3=function()
return(c.Current.paint.Knobs or e.Knob.G>.5)and e.Knob or ap(1,1,1)end})
if k then
al(m,k)end
f(a("UIStroke",{Transparency=.65},m),{Color=function()
return c.Current.paint.Knobs and c.Luminance(e.Knob)<.2 and ap(1,1,1)or e.Ink end})
return m end
local function ca()
return c.Painted.Tabs and.25 or.62 end
local function bb(i,j,k,l,m)
local n=f(a("Frame",{Name="Lens",AnchorPoint=ab(.5,.5),Position=ag(.5,.5),Size=ag(1,1),BackgroundColor3=ap(1,1,1),BorderSizePixel=0,ZIndex=k},i),{BackgroundTransparency=ca})
al(n,j)
f(a("UIGradient",{Transparency=NumberSequence.new(0,m and 0 or.63)},n),aV("Tabs",0,a0))
if l then
f(a("UIStroke",{ApplyStrokeMode=Enum.ApplyStrokeMode.Border,Transparency=.6},n),{Color="Accent"})end
return n end
local function bx(i,j,k,l,m)
local n=a("Frame",{Name="Tile",AnchorPoint=ab(.5,.5),Size=b(k,l),BackgroundColor3=ap(1,1,1),BorderSizePixel=0,ZIndex=j},i)
al(n,m or 8)
f(a("UIGradient",{Rotation=45},n),{Color=a0})
return n end
local function c1(i,j)
local k=ad(i.AbsoluteSize.X,i.AbsoluteSize.Y)
local l=f(a("Frame",{Name="Pulse",AnchorPoint=ab(.5,.5),Position=ag(.5,.5),Size=b(0,0),BackgroundTransparency=.72,BorderSizePixel=0,ZIndex=j or 5},i),{BackgroundColor3="Accent"})
al(l,999)
ac(l,g.Move,{Size=b(k*1.3,k*1.3),BackgroundTransparency=1})
at(g.Move.Time,function()
l:Destroy()end)end
local function cb(i,j,k)
local l=a("TextButton",{Name=j,Text="",AutoButtonColor=false,BackgroundTransparency=1,AnchorPoint=ab(1,0),Position=d(1,k,0,13),Size=b(aa.HeaderButton,aa.HeaderButton),ZIndex=20},i)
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
local k=a("TextButton",{Name="Close",Text="",AutoButtonColor=false,BackgroundTransparency=1,AnchorPoint=ab(1,0),Position=d(1,-10,0,10),Size=b(18,18),ZIndex=30},i)
local l=f(a("Frame",{Size=ag(1,1),BackgroundTransparency=.9,BorderSizePixel=0,ZIndex=30},k),{BackgroundColor3="LensTint"})
al(l,6)
local m=f(a("Frame",{AnchorPoint=ab(.5,.5),Position=ag(.5,.5),Size=b(9,2),BorderSizePixel=0,ZIndex=31},k),{BackgroundColor3="TextSecondary"})
al(m,1)
k.MouseEnter:Connect(function()
ac(l,g.Hover,{BackgroundTransparency=.76})
ac(m,g.Hover,{Size=b(11,2),BackgroundColor3=e.TextPrimary})
ar"Hover"end)
k.MouseLeave:Connect(function()
ac(l,g.Leave,{BackgroundTransparency=.9})
ac(m,g.Leave,{Size=b(9,2),BackgroundColor3=e.TextSecondary})end)
k.MouseButton1Click:Connect(function()
j:ClosePopup()end)
return k end
local function bl(i,j,k,l)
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
local u=aj(k.MaxStretch,t*k.StretchPerSpeed)
local v=ae(p.value-u*(p.velocity>=0 and.65 or.35)+.5)
u=ae(u+.5)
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
at(0,ax.Sort)end
local function cF(i,j)
local k=a("Frame",{Name="Chevron",AnchorPoint=ab(.5,.5),BackgroundTransparency=1,Size=b(10,10),ZIndex=j},i)
local l={}
for m,n in ipairs{45,-45}do
l[m]=a("Frame",{AnchorPoint=ab(.5,.5),Position=d(.5,0,.5,m==1 and-2 or 2),Size=b(6,1.5),Rotation=n,BorderSizePixel=0,ZIndex=j},k)
ax.Add(l[m])end
return k,l end
local function c3(i,j)
local k=a("Frame",{Name="Check",AnchorPoint=ab(.5,.5),Position=ag(.5,.5),BackgroundTransparency=1,Size=b(12,12),ZIndex=j},i)
local l=f(a("Frame",{AnchorPoint=ab(.5,.5),Position=b(2.9,7.3),Size=b(0,2),Rotation=45,BorderSizePixel=0,ZIndex=j},k),{BackgroundColor3=aC})
local m=f(a("Frame",{AnchorPoint=ab(.5,.5),Position=b(7.3,5.6),Size=b(0,2),Rotation=-50,BorderSizePixel=0,ZIndex=j},k),{BackgroundColor3=aC})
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
ac(l,g.Press,{Size=b(4.5,2)})
at(.08,function()
if r==n then
ac(m,g.Exit,{Size=b(9,2)})end end)else
ac(m,g.Exit,{Size=b(0,2)})
ac(l,g.Exit,{Size=b(0,2)})end end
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
i=ad(0,ae(i))
return string.format("%02d:%02d:%02d",ae(i/3600),ae(i%3600/60),i%60)end
function au.OnTick(i)
ai(au.Listeners,i)end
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
au.Timer=at(1,j)end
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
au.Fps=ae(k/l+.5)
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
c.Fonts[j.Name]=j end
local cd={[100]="Thin",[200]="ExtraLight",[300]="Light",[400]="Regular",[500]="Medium",[600]="SemiBold",[700]="Bold",[800]="ExtraBold",[900]="Heavy"}
local function bA(i,j)
return Font.new(i.Family,Enum.FontWeight[cd[af(ae(j/100+.5),1,9)*100]])end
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
ai(m,p)end end
if#m==0 then
return false end
table.sort(m)
i.Weights,i.Learned=m,true
return true end
local function bT()
local i=c.Current
local j=c.Fonts[i.font or ay.FontFamily]or bz[1]
local k=i.set.Weight or 500
local l=aj(900,k+200)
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
local j=c.Current
if j.font and not self:_mayRestyle()then
return true end
ay.FontFamily=(c.Fonts[i]or bz[1]).Name
bc()
if j.font then
j.font=nil
c.Save()end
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
local E=af(C/2,aj(C,i),j)
local F=l:ToLocal(aF:GetMouseLocation()).X
if F<x.X or F>y.X then
F=(x.X+y.X)/2 end
local G=E/2+aj(k*.8,(C-E)/2)
F=af(F,x.X+G,ad(x.X+G,y.X-G))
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
local Y=af(if not U then X*1.1-.25 elseif D then X*1.1 else X*1.25-.12,0,1)
if U then
Y=D and Y^.6 or Y*Y*(3-2*Y)end
T[1]=F-E/2+(w[1]-F+E/2)*Y
T[3]=F+E/2+(w[3]-F-E/2)*Y
local Z=false
for _=1,4 do
local az=T[_]-R[_]
if ah(az)>.12 or ah(S[_])>3 then
R[_],S[_]=ak.Solve(R[_],S[_],T[_],U and _%2==0 and as.Move or as.Quick,1,W)
Z=true else
R[_],S[_]=T[_],0 end end
return Z and(U or ah(R[P]-A)>3)end
function V:Render()
local W,X=ae(R[1]+.5),ae(R[2]+.5)
local Y,Z=ad(W+2,ae(R[3]+.5)),ad(X+1,ae(R[4]+.5))
local _,az=Y-W,Z-X
local aA=ah((t and Z or X)-A)
local aB=U and aj(28,_*.34)*af(1.3-2*az/p,0,1)or 0
local aG=ae(aj(ad(s,aB),_/2,ad(az,4))+.5)
local aM=z and ae(aG*af(1-aA/6,0,1)+.5)or 0
local aO=t and X or X-aM
O(m,"Position",b(W+J,aO+K))
O(m,"Size",b(_,az+aM))
O(r,"CornerRadius",aq(0,aG))
local aP=ae(af(1-ah(R[P]-A)/p,0,1)*18+.5)
O(L,"Position",b(0,w[2]-aO-B*aP))
O(L,"Size",b(q and o or _,p))
O(L,"Visible",az>26)
O(M,"Position",b(W-20+J,aO-20+K))
O(M,"Size",b(_+40,az+aM+40))
for aS,aY in ipairs(N)do
local aZ=if aS==2 then y.X-Y else W-x.X
local a4=ae(af(aj(aZ,az*.5,k*(1-aA/4)),0,k)+.5)
aY.Place(O,t and bk or a2,(aS==2)~=t,a4,W+J,X+K,Y+J,Z+K,t and 4000 or az+aM)end
if not U and not V.gone and ah(R[P]-A)<=3 then
V.gone=true
task.defer(function()
H:Destroy()
if h.Unloaded or not n.Parent or n:FindFirstChildOfClass"UIScale"then
return end
local aS=a("UIScale",{Scale=1.025},n)
ac(aS,g.Move,{Scale=1})
at(g.Move.Time,function()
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
function c.Cells(u,v,w,x,y)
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
function c.Initial(u)
return(u:match"^%s*([%z\1-\127\194-\244][\128-\191]*)"or"?"):upper()end
local function u(v)
local w=c.Painted[v]or c.Painted.Accent
local x=w and w.Stops[#w.Stops].color or e.Accent
if.2126*x.R+.7152*x.G+.0722*x.B>.85 then
return e.Ink:Lerp(e.AccentDeep,.25)end
return ap(1,1,1):Lerp(x,e.Calm)end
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
function c.Grain(x,y,z,A,B,C,D)
local E=aY()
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
return ColorSequence.new(e.Danger:Lerp(ap(),.28),e.Danger)end
return y()end end
function c.RiskyText()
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
local I=ae(self.phase)
local J=(1-B+.2*self.glow)*self.shown
local function K(L,M,N)
H(L,"ImageRectOffset",ab(self.from,M%l*m))
H(L,"ImageTransparency",1-ae(aj(1,J)*N*40+.5)/40)end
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
I=ad(0,ae(I-5.5))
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
az.connection=a5.Heartbeat:Connect(function(J)
J=aj(J,.1)
local K=os.clock()
for L in pairs(az.live)do
if not L:Step(J,K)then
az.live[L]=nil end
L:Draw()end
if next(az.live)==nil then
az.Stop()end end)end
function G:Wake(J)
if h.Unloaded or c.Current.still or not self.showing then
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
local cI,bC,cf
do
cI=aH"SoundService"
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
local x,y,z=ae(w[1]/1000*j),w[4]/1000*j,w[5]/1000*j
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
buffer.writei16(v,42+w*2,ae(x/q*23000*aj(1,(o-w)/100)))end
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
self.SoundVolume=af(tonumber(p)or.6,0,1)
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
return a("ImageLabel",{Name="Icon",BackgroundTransparency=1,Image=s,ImageRectOffset=t,ImageRectSize=ab(aG,aG),ScaleType=Enum.ScaleType.Fit,AnchorPoint=ab(.5,.5),Size=b(q,q),ZIndex=r},n)end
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
ac(q,g.Press,{Size=b(15,1)})
at(g.Press.Time,function()
w()
if v~=s then
return end
ac(q,g.Move,{Size=b(15,15)})end)end,q,{q},"ImageColor3"end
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
c.BAR_CELLS=aS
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
q(s,"ImageRectSize",ab(u*bU*2,8))end
q(s,r and"ImageTransparency"or"BackgroundTransparency",x)end end
function cK(n,o,p)
local q,r=aS*bU,aD()
local s=a("Frame",{Name="Fuse",BackgroundTransparency=1,Size=b(q,4),ZIndex=p},n)
local t,u=c.Bar(s,p,"TextMuted",r),c.Bar(s,p,function()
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
ai(self.Queue,j)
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
ai(o,q.Read(q.Width))end end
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
at(.12,function()
for w in pairs(l)do
k[w]=true end
l={}
m()end)end
l[s]=true elseif v>.01 then
ai(r,s.Read(s.Width))else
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
ai(self.Tracks,q)else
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
ai(self.Waiting,n)else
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
ai(self.W.Found,{n,self})end
return setmetatable(n,self.Host.Meta)end
function aB:NextOrder()
self.Order+=1
return self.Order end
function bd(n,o)
return a("UIListLayout",{Padding=aq(0,o),SortOrder=Enum.SortOrder.LayoutOrder,HorizontalAlignment=Enum.HorizontalAlignment.Center},n)end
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
local A=ae(z and aj(x-w,ad(y,x*.52))or x)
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
a("UIListLayout",{FillDirection=Enum.FillDirection.Horizontal,HorizontalAlignment=Enum.HorizontalAlignment.Right,VerticalAlignment=Enum.VerticalAlignment.Center,SortOrder=Enum.SortOrder.LayoutOrder,Padding=aq(0,6)},u)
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
local v=f(a("ImageLabel",{AnchorPoint=ab(0,.5),Position=d(0,0,.5,0),Size=b(16,16),BackgroundTransparency=1,Image=s or aY(),ScaleType=Enum.ScaleType.Fit,ZIndex=3},r),{ImageColor3="Accent"})
if t then
v.ImageRectOffset,v.ImageRectSize=t,ab(aG,aG)end
u=24 else
local v=f(a("Frame",{AnchorPoint=ab(0,.5),Position=ag(0,.5),Size=b(4,13),BorderSizePixel=0,ZIndex=3},r),{BackgroundColor3="Accent"})
al(v,2)end
local v=f(ao(r,{Text=p,TextSize=14,Position=b(u,0),Size=d(1,-u,1,0),ZIndex=3}),{TextColor3="TextPrimary"})
return r,v end
local function o(p,q,r)
local s=a("Frame",{Name=q,Size=d(1,0,0,0),AutomaticSize=Enum.AutomaticSize.Y,LayoutOrder=r},p)
bS(s,aa.CardRadius)
a("UIPadding",{PaddingTop=aq(0,aa.CardPadding),PaddingBottom=aq(0,aa.CardPadding+2),PaddingLeft=aq(0,aa.CardPadding),PaddingRight=aq(0,aa.CardPadding)},s)
bd(s,9)
return s,s end
function cl(p,q,r,s,t,u,v,w,x)
local y=bE(p,q)
y.Name=s
local z,A,B=string.format("%s/%s/%s",p.Info.Title,tostring(q.Name),s),nil,nil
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
E.Size-=b(22,0)
local G
F,G=bV(D,3,"TextMuted")
G.Position=d(1,-7,.5,0)end
local G=a("Frame",{Name="Content",BackgroundTransparency=1,Size=d(1,0,0,0),AutomaticSize=Enum.AutomaticSize.Y,LayoutOrder=3},C)
bd(G,aa.ElementGap)
y.Card,y.Frame=A,G
local H,I=G:FindFirstChildOfClass"UIListLayout",C:FindFirstChildOfClass"UIListLayout"
local J,K=0,nil
function B(L)
local M=y.Collapsed and 0 or 1
if F then
F(M==1,L)end
if not K then
I.Padding=aq()
a("UIPadding",{PaddingTop=aq(0,9)},G)
K=bt(as.Move,1,1-M,function(N)
G.Visible=N>0
G.ClipsDescendants=N<1
G.AutomaticSize=N<1 and Enum.AutomaticSize.None or Enum.AutomaticSize.Y
G.Size=d(1,0,0,N<1 and ae(N*J+.5)or 0)end,.002)end
if L then
return K:Snap(M)end
G.Visible=true
J=H.AbsoluteContentSize.Y/p.Scale.Scale+9
K:Set(M)end
if y.Collapsed then
G.Visible=false end
if F then
F(not y.Collapsed,true)
local L=a("TextButton",{Name="Fold",Text="",AutoButtonColor=false,BackgroundTransparency=1,Position=b(0,-10),Size=d(1,0,1,18),ZIndex=4},D)
L.MouseButton1Click:Connect(function()
y:SetCollapsed(not y.Collapsed)
ay.Folds[z]=if y.Collapsed==(w==true)then nil else y.Collapsed
bc()
ar(y.Collapsed and"ToggleOff"or"ToggleOn")end)end
A.Parent=r()end)
return y end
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
ai(t.Tabs,D)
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
ai(h.DependencyBoxes,r)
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
local L=af(ae(C/10),1,c.BAR_CELLS)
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
local T=K>0 and N.Amount>0 and af(ae(L*N.Amount/K+.5),1,L)or 0
if s.Max then
O.Rest=O.Rest or c.Bar(E,2,"TextMuted",D)
O.Rest(J+21,L,L,C,.78)end
O.Bar=O.Bar or c.Bar(E,3,a9,D)
O.Bar(J+21,T,L,C,s.Max and 0 or aj(.6,(M-1)*.2))else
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
M=tostring(M or(O and ae(O*100+.5)/100 ..(s.Suffix or""))or L)
local P=w[N]
if not P then
x+=1
P={Name=K,Added=x}
ai(w,P)elseif P.Amount==O and P.Shown==M then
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
return ap(1,1,1)end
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
a("UIListLayout",{FillDirection=Enum.FillDirection.Horizontal,SortOrder=Enum.SortOrder.LayoutOrder,Padding=aq(0,8)},y)end)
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
G=f(ao(L,{Text=E.Text,TextSize=13,TextXAlignment=an.Center,Size=d(1,-12,1,0),Position=b(6,0),ZIndex=4}),{TextColor3=function()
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
ac(M,O and g.Hover or g.Leave,{ImageTransparency=O and c.Faint(.1)or 1})end end
local O,P=false,false
local function Q(R)
if R==P or(R and c.Painted.Buttons)then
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
S=bt(as.Quick,as.Give,0,function(W)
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
if E.DoubleClick and not D.Confirm and not I then
local V={}
I=V
G.Text="Click again to confirm"
ac(G,g.Hover,{TextColor3=e.Warning})
R=R or f(a("Frame",{Name="Fuse",AnchorPoint=ab(.5,1),Position=d(.5,0,1,0),BorderSizePixel=0,ZIndex=4},L),{BackgroundColor3="Warning"})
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
ai(z,E)
w:Mount(K)
return E end
return C(u)end end
do
local i,j,k=44,24,18
local l=14
local m,n=8,5
local function o(p,q)
local r=f(a("Frame",{Name="Switch",Size=b(i,j),BorderSizePixel=0,LayoutOrder=1000,ZIndex=3}),{BackgroundColor3="Field",BackgroundTransparency=b7})
am.Corner(r,m,"SwitchCorner",m)
local s=f(a("UIStroke",{},r),{Color=bv})
local t=b9(r,k,nil,6)
am.Corner(t,n,"SwitchCorner",m)
local u,v,w
local x=c.Lit(q,cy)
local function y()
u=b8(r,4,x,"Toggles")
v=u:FindFirstChildOfClass"UIGradient"
am.Corner(u,m,"SwitchCorner",m)
u.Size=ag(1,1)
u.BackgroundTransparency=1
w=ce(u,5,cG,.1)
w.from=64
w.Label.Size=b(20,20)
w:Fit(26)
w:Draw()end
local z,A,B=q.Value and 1 or 0,0,0
local C=aD()
local function D()
local E=aj(6,ah(A)*1.2)+B*5
local F=l+(k-l)*z
local G=F-2*z+E
local H=F-aj(3,E*.3)
local I=j/2
local J=I+(i-j)*z+(.5-af(z,0,1))*B*5
C(t,"Position",b(J,j/2))
C(t,"Size",b(G,H))end
local E=bt(as.Move,as.Give,z,function(E,F)
z,A=E,F
D()end,.002)
local F
local function G()
local H,I=q.Value,e.Knob
if not H then
I=e.Glyph:Lerp(e.Deep,.4)elseif not c.Current.paint.Knobs and e.Knob.G<=.5 then
I=ap(1,1,1)end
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
F=bt(as.Quick,as.Give,0,function(L)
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
M(if ah(U)>12 then U>0 else z>.5)end end)end
function I.hover(K)
J=K
if u then
w:Hover(K and q.Value)end end
p.SetControl(r,i)
return I end
local function p(q,r)
local s=a("Frame",{Name="Checkbox",Size=b(20,20),LayoutOrder=1000,ZIndex=3})
ba(s,7,true)
local t=c.Lit(r,cy)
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
return c.RiskyText()end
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
return self:AddToggle(q,bL(r or{},{Checkbox=true}))end end
local bW
do
local function i()
return am.Get("SliderHeight",20)end
local function j()
return ae(i()/2)end
function bW(k)
k.CornerRadius=aq(0,ae(i()*.35+.5))end
local function k(l)
l.CornerRadius=aq(0,ae(i()*.2+.5))end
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
local D=c.Lit(n,cW)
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
local N=n.Rounding==0 and M>=2 and M<=12 and ae(M-1)or 0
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
H=f(ao(C,{Name="Bubble",Text=M,TextSize=11,TextTruncate=Enum.TextTruncate.None,TextXAlignment=an.Center,AnchorPoint=ab(.5,1),Size=b(N+12,20),BackgroundTransparency=0,BorderSizePixel=0,ZIndex=8}),{BackgroundColor3="Accent",TextColor3=aC})
al(H,6)
I=a("UIScale",{Scale=0},H)end
ac(I,Q and g.Enter or g.Exit,{Scale=Q and 1 or 0})end
local Q=a("TextButton",{Name="Hitbox",Text="",AutoButtonColor=false,BackgroundTransparency=1,Position=b(0,-4),Size=d(1,0,1,8),ZIndex=10},C)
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
local cm=ae(bX*(1-W)+.5)
J(E,"Size",d(W,cm,1,0))
F:Fit(W*be+cm,v)
local cn=aj(4,ah(X)/160)
local co=(W>.5 and 1 or-1)*aZ-math.sign(X)*cn/2
J(G,"Position",d(W,cm-bX/2+co,.5,0))
J(G,"Size",b(w+aA*3+cn-aZ*2,v-4+aA*2-cn*.3+aZ))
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
local cn=ae(af(cm-y-56,0,x))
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
return af((cN-n.Min)/(n.Max-n.Min),0,1)end
W=cM(n.Value)
local function cN(cO)
if not V then
return cO end
local cP=cO*V
local cQ=ae(cP+.5)
local cR=(cP-cQ)*2
return(cQ+math.sign(cR)*ah(cR)^2.2/2)/V end
local cO={Whole=true}
function cO:Step(cP)
local cQ=ad(1,be-w-4)
local cR,c7=cM(n.Value),0
if U then
cR=cN(af(U,0,1))
Y+=((cR-W+Z)*cQ/cP-Y)*(1-math.exp(-cP/.04))
Z,_=ak.Solve(Z,_,0,as.Grip,1,cP)
W,X=cR+Z,Y+_*cQ
c7=aj(1,ad(-U,U-1,0)*cQ/40)else
local c8
W,c8=ak.Solve(W,X/cQ,cR,as.Move,as.Give,cP)
X=c8*cQ
if W<0 or W>1 then
W,a4,X=af(W,0,1),a4+aj(8,ah(X)/40),0 end end
local c8=T and 1 or S and.4 or 0
aA,aP=ak.Solve(aA,aP,c8,T and as.Quick or as.Move,as.Give,cP)
aZ,a4=ak.Solve(aZ,a4,c7,as.Quick,as.Give,cP)
if ah(W-cR)*cQ>.15 or ah(X)>3 or ah(_)*cQ>3 or ah(aA-c8)+ah(aZ-c7)>.02 or ah(aP)+ah(a4)>.4 then
return true end
W,X,Z,_,aA,aP,aZ,a4=cR,0,0,0,c8,0,c7,0
return false end
function cO:Render()
F.drive=T and 3+aj(15,ah(X)/40)or nil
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
a4+=aj(8,ah(X)/40)
ar"End"end
n:SetValue(n.Min+(n.Max-n.Min)*af(U,0,1))
ak.Wake(cO)end
local function cR(c7,c8)
local c9=ae((n.Max-n.Min)*10^n.Rounding+.5)
V=c9>=1 and be/c9>=10 and c9 or nil
local da=W
U,Y=W,0
cP=c7-C.AbsolutePosition.X-((w+4)/2+W*(be-w-4))*r.Scale.Scale
if not c8 then
cP=0
cQ(c7)end
Z,_=da-cN(af(U,0,1)),c8 and 0 or X/ad(1,be-w-4)end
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
X=af(dg.X/r.Scale.Scale*.3,-160,160)
c7(false)end)end)
local c8
local c9=a("TextButton",{Name="Type",Text="",AutoButtonColor=false,BackgroundTransparency=1,AnchorPoint=ab(1,.5),Position=d(1,4,.5,0),Size=d(1,12,1,6),ZIndex=11},B)
c9.MouseButton1Click:Connect(function()
if n.Disabled or c8 then
return end
c8=a("TextBox",{Name="Number",BackgroundTransparency=1,TextXAlignment=an.Right,TextSize=12*aQ(),FontFace=aw.Bold,TextColor3=a9(),Text=string.format("%."..n.Rounding.."f",n.Value),ClearTextOnFocus=false,AnchorPoint=B.AnchorPoint,Position=B.Position,Size=b(ad(64,N),18),ZIndex=12},u)
a("Frame",{BackgroundColor3=a9(),BorderSizePixel=0,AnchorPoint=ab(1,1),Position=ag(1,1),Size=b(ad(28,N),1),ZIndex=12},c8)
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
local v=p.Rounding>0 and string.format("%."..p.Rounding.."f",u)or tostring(ae(u+.5))
return p.Prefix..v..p.Suffix end
local function u(v)
local w,x,y=p.Min,ad(p.Min,p.Max),10^p.Rounding
v=ae(af(v,w,x)*y+.5)/y
if v>x then
v=ae(x*y)/y elseif v<w then
v=math.ceil(w*y)/y end
return af(v,w,x)end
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
ai(u,{Key=w.Name,Label=w.DisplayName})end end elseif p.SpecialType=="Team"then
for v,w in ipairs(aH"Teams":GetTeams())do
ai(u,{Key=w.Name,Label=w.Name})end elseif#p.Values>0 then
for v,w in ipairs(p.Values)do
ai(u,{Key=w,Label=tostring(w)})end else
local v={}
for w in pairs(p.Values)do
ai(v,w)end
table.sort(v,function(w,x)
return tostring(w)<tostring(x)end)
for w,x in ipairs(v)do
ai(u,{Key=x,Label=tostring(p.Values[x])})end end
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
ai(w,y.Label)end end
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
P=ad(P,aj(320,aE(R.Label,13,Enum.Font.GothamMedium)*1.05+62))end end
P=math.ceil(P)
local Q=p.Multi and#L>1 and j or 0
local R=aj(#L,k)*i
local S=12+N+ad(R,i)+Q
local T=a("Frame",{Name="DropdownDrawer",Size=b(P,0),ClipsDescendants=true,ZIndex=1},nil)
bj(T,12,40)
o:PlacePopup(T,y,6,S)
local U
if M then
local V=aM(T,"search",nil,15,3)
if V then
V.Position=b(21,22)
f(V,{ImageColor3="TextMuted"})end
f(a("Frame",{Position=b(10,N+1),Size=d(1,-20,0,1),BackgroundTransparency=.82,BorderSizePixel=0,ZIndex=3},T),{BackgroundColor3="Rim"})
U=f(a("TextBox",{BackgroundTransparency=1,Position=b(36,4),Size=d(1,-46,0,N-2),Text="",PlaceholderText="Search",FontFace=av,TextSize=13,TextXAlignment=an.Left,ClearTextOnFocus=false,ZIndex=3},T),{TextColor3="TextPrimary",PlaceholderColor3="TextMuted",FontFace=a1.Medium.FontFace})
aU(U)end
local V=a("ScrollingFrame",{BackgroundTransparency=1,BorderSizePixel=0,Position=b(0,6+N),Size=d(1,0,1,-(12+N+Q)),CanvasSize=d(),ScrollBarThickness=2,ScrollingDirection=Enum.ScrollingDirection.Y,ZIndex=2},T)
f(V,{ScrollBarImageColor3="Accent"})
local W=a("Frame",{BackgroundTransparency=1,Position=b(6,0),Size=d(1,-12,0,i),Visible=false,ZIndex=2},V)
local X=f(a("Frame",{AnchorPoint=ab(.5,.5),Position=ag(.5,.5),Size=ag(1,1),BackgroundTransparency=.92,BorderSizePixel=0,ZIndex=2},W),{BackgroundColor3="LensTint"})
al(X,8)
local Y=bl(W,X,bJ.ListLens)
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
local co=a("TextButton",{Name=cm.Label,Text="",AutoButtonColor=false,BackgroundTransparency=1,Position=b(6,cn),Size=d(1,-12,0,i),ZIndex=3},V)
ai(aP,co)
local cM=p.DisabledValues[cm.Key]
local cN=ao(co,{Text=cm.Label,FontFace=av,TextSize=13,Position=b(10,0),Size=d(0,P-52,1,0),TextColor3=u(cm.Key)and e.TextPrimary or e.TextSecondary,TextTransparency=cM and.55 or 0,ZIndex=4})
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
local cn=af(V.CanvasPosition.Y/o.Scale.Scale,0,cm)
local co=ad(1,ae(cn/i)-1)
local cM=aj(#aZ,math.ceil((cn+aA)/i)+2)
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
ai(aZ,cO)end end
V.CanvasSize=b(0,#aZ*i)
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
ai(N,P)else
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
ai(M,N)end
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
A=ao(y,{FontFace=av,TextSize=13,Position=b(12,0),Size=d(1,-40,1,0),ZIndex=3})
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
s=f(ao(q,{TextSize=11,FontFace=av,TextXAlignment=an.Right,AnchorPoint=ab(1,0),Position=d(1,0,0,0),Size=b(50,18)}),{TextColor3="TextMuted"})end
t=a("Frame",{Name="Field",AnchorPoint=ab(0,1),Position=d(0,0,1,0),Size=d(1,0,0,34),ClipsDescendants=true,ZIndex=2},q)
local A=ba(t,9)
u=f(a("TextBox",{BackgroundTransparency=1,Position=b(12,0),Size=d(1,-24,1,0),Text=p,PlaceholderText=j.Placeholder or"",TextSize=13,FontFace=av,TextXAlignment=an.Left,TextTruncate=Enum.TextTruncate.AtEnd,ClearTextOnFocus=j.ClearTextOnFocus==true,ZIndex=3},t),{TextColor3="TextPrimary",PlaceholderColor3="TextMuted",FontFace=a1.Medium.FontFace})
aU(u)
local B=cE(t,A,l,u)
function x()
u.TextEditable=not l.Disabled
B()end
local C
local function D()
C=C or bt(as.Quick,.35,0,function(E)
t.Position=d(t.AnchorPoint.X,ae(E+.5),1,0)end,.4)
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
E(D.Row,"Position",b(0,(w-1)*m.Row))
E(D.Cap,"Size",b(y,24))
F(D.Cap,"BackgroundColor3",C and e.Accent or e.LensTint)
F(D.Cap,"BackgroundTransparency",C and 0 or.88)
E(D.Rim,"Color",e.Rim)
F(D.Rim,"Transparency",C and.4 or.7)
E(D.Key,"Text",v[B])
F(D.Key,"TextColor3",C and aC()or e.TextSecondary)
E(D.Label,"Position",b(y+10,0))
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
q.Resize(af(math.ceil(m.Pad*2+y+z+64),m.Width,m.MaxWidth),m.Head+w*m.Row+(w>0 and m.Foot or 0))end
function h:UpdateKeybindFrame()
if p then
return end
p=true
task.defer(s)end
function cM(t)
local u=aD()
local v=a("Frame",{Name="Keybinds",BackgroundTransparency=1,Position=d(0,0,.4,0),Size=b(m.Width,m.Head),Visible=false,ZIndex=150},t)
local w=a("TextButton",{Name="Body",Text="",AutoButtonColor=false,BackgroundColor3=ap(1,1,1),BorderSizePixel=0},v)
al(w,m.Radius)
f(a("UIGradient",{Rotation=90},w),{Color=bR})
f(a("UIStroke",{ApplyStrokeMode=Enum.ApplyStrokeMode.Border},w),{Color="Rim",Transparency=bu})
bP(w,m.Radius,.8,2)
local x=bi(w,21,"ShadowTransparency",0)
x.Parent=v
local y={bw(v,2),bw(v,2)}
local z=aM(v,"keyboard",nil,17,3)
if z then
z.Position=b(25,22)
f(z,{ImageColor3="TextMuted"})end
f(ao(v,{Text="Keybinds",TextSize=14,Position=b(z and 42 or m.Pad,12),Size=d(1,-110,0,20),ZIndex=3}),{TextColor3="TextPrimary"})
local A=f(ao(v,{FontFace=av,TextSize=12,Text="",TextXAlignment=an.Right,AnchorPoint=ab(1,0),Position=d(1,-m.Pad,0,12),Size=b(60,20),ZIndex=3}),{TextColor3="TextMuted"})
a("Frame",{Name="Rows",BackgroundTransparency=1,Position=b(m.Pad,m.Head),Size=d(1,-m.Pad*2,1,-m.Head),ZIndex=3},v)
local B,C=Vector2.zero,ab(m.Width,m.Head)
local D={x=0,y=0,vx=0,vy=0,toX=0,toY=0,Whole=true,join=m.Join,side=aL}
local E
local function F()
B=t.AbsoluteSize
local G=D.side
D.toX,D.toY=af(D.toX,0,ad(0,B.X-C.X)),af(D.toY,0,ad(0,B.Y-C.Y))
local H=m.Join+4
if G==aL or G==aX then
D.toX=G==aL and 0 or B.X-C.X
D.toY=af(D.toY,H,ad(H,B.Y-C.Y-H))elseif G then
D.toY=G==a2 and 0 or B.Y-C.Y
D.toX=af(D.toX,H,ad(H,B.X-C.X-H))end end
function D:Step(G)
local H=ah(self.toX-self.x)+ah(self.toY-self.y)>.3 or ah(self.vx)+ah(self.vy)>6
local I=self.held and as.Grip or as.Glide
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
local G,H,I=ae(self.x+.5),ae(self.y+.5),self.side
E=b(G,H)
u(v,"Position",E)
local J=m.Radius+1
local K=I==aL and G+J or 0
local L=I==a2 and H+J or 0
local M=I==aX and B.X-G-C.X+J or 0
local N=I==bk and B.Y-H-C.Y+J or 0
u(w,"Position",b(-K,-L))
u(w,"Size",d(1,K+M,1,L+N))
u(x,"Position",d(.5,(M-K)/2,.5,(N-L)/2))
u(x,"Size",d(1,K+M+42,1,L+N+42))
local O=ae(self.join+.5)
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
u(v,"Size",b(H,I))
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
ar(S and"Drop"or"Lift")end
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
local P=1/math.sqrt(as.Glide)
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
I(C,"Size",b(ad(32,aE(K..L,11,Enum.Font.GothamBold)+16),24))
D.Color,D.Transparency=G and e.Accent or e.Rim,G and.05 or.55
if E then
F()end end
local function K()
if not C or not z:Seen()then
return end
ac(C,g.Press,{BackgroundTransparency=.5})
at(.1,function()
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
ai(P,R)end end
for Q,R in ipairs(B.Modes)do
if not table.find(P,R)then
ai(P,R)end end
local Q=#P>1
local R,S=236,Q and 206 or 164
local T=a("Frame",{Name="KeyCard",Size=b(R,0),ClipsDescendants=true})
bj(T,12,30)
local function U(V,W,X,Y)
return f(ao(T,{FontFace=av,TextSize=W,TextXAlignment=Y or an.Center,Position=b(14,V),Size=d(1,-28,0,16),ZIndex=3}),{TextColor3=X})end
local function V(W,X,Y,Z,_)
local aA=f(a(X,{Name=W,BorderSizePixel=0,Position=b(12,Y),Size=d(1,-24,0,Z),ZIndex=2},T),{BackgroundColor3="Field",BackgroundTransparency=b7})
al(aA,_)
return aA end
U(13,13,"TextPrimary",an.Left).Text=B.Text
local W=V("Well","TextButton",40,56,10)
W.Text,W.AutoButtonColor="",false
local X=a("UIStroke",{ApplyStrokeMode=Enum.ApplyStrokeMode.Border},W)
local Y=c.Grain(W,3,198,45,328,c.ENDS,{ImageColor3="Accent"})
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
I(Z,"Size",b(af(aE(a4,16,Enum.Font.GothamBold)+22,38,R-40),36))
X.Color,X.Transparency=G and e.Accent or bv(),G and.1 or.78
if Y then
Y.ImageTransparency=G and c.Faint(.1)or.75 end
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
ai(i,B)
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
ai(m,ColorSequenceKeypoint.new(n/6,Color3.fromHSV(n/6,1,1)))end
return ColorSequence.new(m)end
local function m(n)
local o=b9(n,14,4,6)
o.Size,o.Position=b(8,14),ag(0,.5)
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
local u=o:Control{Type="ColorPicker",Value=s.Default or ap(1,1,1),Transparency=s.Transparency,Title=s.Title or(q and q.Text)or tostring(r),Callback=s.Callback,Changed=nil}
local v,w,x=u.Value:ToHSV()
local y,z,A
o:Mount(function()
y=a("TextButton",{Name="ColorOrb",Text="",AutoButtonColor=false,BackgroundTransparency=1,Size=b(22,22),LayoutOrder=600,ZIndex=4},p())
z=a("Frame",{AnchorPoint=ab(.5,.5),Position=ag(.5,.5),Size=b(18,18),BackgroundColor3=u.Value,BorderSizePixel=0,ZIndex=4},y)
al(z,6)
f(a("UIStroke",{Thickness=1.5,Transparency=.35},z),{Color="Rim"})
a("UIGradient",{Rotation=90,Color=ColorSequence.new(ap(1,1,1),Color3.fromRGB(214,214,222))},z)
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
local G=a("Frame",{Name="ColorPanel",Size=b(i,0),ClipsDescendants=true},nil)
bj(G,12,30)
t:PlacePopup(G,y,8,F)
f(ao(G,{Text=u.Title,TextSize=12,Position=b(12,12),Size=d(1,-42,0,18),ZIndex=2}),{TextColor3="TextPrimary"})
c2(G,t)
local H=38
local I=a("Frame",{Position=b(12,H),Size=b(j,k),BorderSizePixel=0,ZIndex=2},G)
al(I,8)
local J=a("Frame",{Size=ag(1,1),BackgroundColor3=ap(1,1,1),BorderSizePixel=0,ZIndex=3},I)
al(J,8)
a("UIGradient",{Transparency=NumberSequence.new(0,1)},J)
local K=a("Frame",{Size=ag(1,1),BackgroundColor3=ap(0,0,0),BorderSizePixel=0,ZIndex=4},I)
al(K,8)
a("UIGradient",{Rotation=90,Transparency=NumberSequence.new(1,0)},K)
c.Cells(I,16,11,5,8)
local L=a("Frame",{AnchorPoint=ab(.5,.5),Size=b(20,20),BorderSizePixel=0,ZIndex=6},I)
al(L,7)
a("UIStroke",{Color=ap(1,1,1),Thickness=3},L)
H+=k+12
local M=a("Frame",{Position=b(12,H),Size=b(j,l),BackgroundColor3=ap(1,1,1),BorderSizePixel=0,ZIndex=2},G)
al(M,7)
a("UIGradient",{Color=cm()},M)
c.Cells(M,26,2,3,7)
local N=m(M)
H+=l+8
local O,P
if E then
local Q=a("Frame",{Position=b(12,H),Size=b(j,l),ZIndex=2},G)
ba(Q,7)
local R=a("Frame",{Size=ag(1,1),BackgroundColor3=ap(1,1,1),BorderSizePixel=0,ZIndex=3},Q)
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
ba(R,8)
local S=f(a("TextBox",{BackgroundTransparency=1,Position=b(10,0),Size=d(1,-20,1,0),FontFace=bG,TextSize=13,TextXAlignment=an.Left,ClearTextOnFocus=false,ZIndex=3},R),{TextColor3="TextPrimary"})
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
local l={success={"check","Accent","Success"},warning={"triangle-alert","Warning","Warning"},error={"circle-x","Danger","Error"},info={"info","Accent"}}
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
a("UIListLayout",{Padding=aq(0,8),SortOrder=Enum.SortOrder.LayoutOrder},aP)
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
q.Position=b(s.X+r.Holder.AbsoluteSize.X-aa.HeaderReserve*r.Scale.Scale-4,s.Y+5)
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
local A=y==.5 and b(0,-160)or b((y*2-1)*(i+40),0)
local B=l[tostring(u.Type):lower()]
local C=if B and B[2]~="Accent"then e[B[2]]else a9()
r+=1
local D=a("Frame",{Name="Toast",BackgroundTransparency=1,Size=d(1,0,0,0),LayoutOrder=r},x)
local E=a("TextButton",{Text="",AutoButtonColor=false,Size=d(1,0,0,0),AutomaticSize=Enum.AutomaticSize.Y,Position=A,BackgroundColor3=ap(1,1,1),BorderSizePixel=0,ZIndex=2},D)
al(E,14)
a("UIGradient",{Rotation=90,Color=bR()},E)
a("UIStroke",{ApplyStrokeMode=Enum.ApplyStrokeMode.Border,Color=e.Rim,Transparency=bu()},E)
bP(E,14,.8,3)
local F=aM(E,u.Icon,nil,19,5)or aM(E,B and B[1],not B and tostring((u.Title or"")~=""and u.Title or u.Description)or nil,19,5)or aM(E,"bell",nil,19,5)
if F then
local G=a("Frame",{Name="Plate",Position=b(z and 8 or 13,z and 6 or 13),Size=b(z and 28 or 36,z and 28 or 36),BackgroundColor3=C,BackgroundTransparency=.82,BorderSizePixel=0,ZIndex=4},E)
al(G,z and 8 or 10)
F.Position,F.ImageColor3,F.Parent=ag(.5,.5),C,G end
local G=a("Frame",{Name="Body",BackgroundTransparency=1,Size=d(1,0,0,0),AutomaticSize=Enum.AutomaticSize.Y,ZIndex=3},E)
local H=a("UIPadding",{PaddingLeft=aq(0,if not F then 14 elseif z then 46 else 60),PaddingRight=aq(0,14)},G)
a("UIListLayout",{Padding=aq(0,1),SortOrder=Enum.SortOrder.LayoutOrder},G)
local I,J
local function K()
local L,M=u.Title and u.Title~="",u.Description and u.Description~=""
H.PaddingTop=aq(0,if z then(L and 4 or 12)elseif L then 13 else 22)
H.PaddingBottom=aq(0,if z then(L and 11 or 18)elseif L then 22 else 32)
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
local Q,R,S=aS,af(v/aS,0,86400),nil
ai(a4,w)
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
local W=af((tonumber(u.Step)or 0)/ad(1,T),0,1)
M(ae(aS*W+.5))
if W==1 and not w._done then
w._done=true
S=at(aj(v,4),function()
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
at(g.Exit.Time,function()
ac(D,g.Move,{Size=d(1,0,0,0)})
local X=table.remove(aZ,1)
if X then
X()end
if#aZ>0 then
q()end
at(g.Move.Time,function()
D:Destroy()end)end)end
task.defer(function()
if N then
return end
ar(B and B[3]or"Notify")
V()
U=ac(E,g.Move,{Position=d()})
local function W()
if T then
return end
S=at(R,function()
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
R=aj(R,ad(.05,k-(os.clock()-O))/Q)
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
E.Position=b(ae(Z*Y.X+.5),ae(Z*Y.Y+.5))end,function(aA,be)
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
ai(aZ,y)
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
local i,j=ap(1,1,1),ap()
local k,l,m=.88,.85,(be-1)/be
local function n(o,p)
if o>=m then
return ap(1-p,1-p,1-p)end
local q=af(o/m,0,.9999)
if p<.5 then
return Color3.fromHSV(q,1-k*(1-2*p),1)end
return Color3.fromHSV(q,1,1-l*(2*p-1))end
local function o(p)
local q,r,s=p:ToHSV()
if r<.06 then
return m+.5/be,1-s end
local t=if s>.97 then(1-(1-r)/k)/2 else.5+(1-s)/l/2
return q*m,af(t,0,1)end
function co(p,q,r,s,t,u,v,w,x)
local y=s/be
local z=a("Frame",{Name="ColorField",Position=b(q,r),Size=b(s,ae(y*t+.5)),BackgroundColor3=i,BorderSizePixel=0,ZIndex=u},p)
a("UIGradient",{Color=cm()},z)
local function A(B,C,D,E,F,G,H)
local I=a("Frame",{Name=B,BackgroundColor3=C,Position=D,Size=E,BorderSizePixel=0,ZIndex=F},z)
a("UIGradient",{Rotation=90,Transparency=G,Color=H},I)
return I end
A("Tint",i,d(),ag(1,.5),u+1,NumberSequence.new(1-k,1),b3)
A("Shade",j,ag(0,.5),ag(1,.5),u+1,NumberSequence.new(1,1-l),b3)
A("Greys",i,ag(m,0),ag(1-m,1),u+2,NumberSequence.new(0),ColorSequence.new(i,j))
c.Cells(z,be,t,u+3)
z.Active=true
bO(z,function(B,C)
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
local y=bZ().Keypoints
return x(y[1].Value,y[#y].Value)elseif v=="Popups"then
return x(e.PaneTop,e.PaneBottom)elseif v=="Accent"or v=="Toggles"or v=="Sliders"then
local y=a0().Keypoints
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
local E=bm(A,"")
if not E then
return nil end
return f(a("ImageLabel",{Name="Glyph",AnchorPoint=ab(.5,.5),BackgroundTransparency=1,Image=aY(),ImageRectOffset=E,ImageRectSize=ab(aG,aG),Size=b(B,B),ZIndex=C},z),{ImageColor3=D})end
function cN(z)
local A,B,C,D=z.ScreenGui,z.Holder,z.Scale,z.Window
local E,F=1,"Window"
function z.OpenCustomize(G,H)
if z.Customizing then
if G then
z.Customizing.Show(G,H)end
return end
if not B.Visible or h.Unloaded then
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
bq(true,false,W)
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
W=W or cx(D)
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
if bT()then
am.Apply()end
W=nil
V()
local _=J[#J]
if _ and c.Encode(_)==c.Encode(c.Current)then
table.remove(J)
P=nil
return end
c.Current.mine,c.Current.name=true,nil
h.Theme=c.DEFAULT_NAME
b4()
h:UpdateKeybindFrame()
O={}
local cO=O
at(.5,function()
if O~=cO then
return end
O=nil
c.Save()end)end
local function _(cO)
P=nil
h:_showLook(cO,.3)
if L then
L(true)end
c.Save()end
local cO=a("Frame",{Name="Customize",AnchorPoint=ab(.5,.5),BackgroundTransparency=1,ZIndex=1},A)
local cP=a("UIScale",{Scale=1},cO)
bi(cO,22,"ShadowTransparency",0)
local cQ=a("Frame",{Name="Body",Size=ag(1,1),Active=true,ClipsDescendants=true,ZIndex=1},cO)
local cR=b6(cQ,h.CornerRadius,50,true)
local c7=a("Frame",{Name="Sheen",Size=d(1,0,.55,0),BackgroundColor3=i,BorderSizePixel=0,ZIndex=2},cQ)
local c8=al(c7,h.CornerRadius)
f(a("UIGradient",{Rotation=90},c7),{Transparency=cr})
local c9=setmetatable({Scale=cP,Holder=cO,PinControl=false},{__index=z})
function c9:ShowTooltip()end
function c9:HideTooltip()end
local function da(db,dc,dd,de,df,dg,dh,di)
di=di or{}
return f(ao(db,{Text=dc,TextSize=dd,FontFace=di.Bold and bf or av,TextXAlignment=di.Align or an.Left,Position=b(de,df),Size=b(dg,di.Height or 18),ZIndex=di.Z or 8},true),{TextColor3=dh})end
local function db(dc,dd,de,df,dg,dh,di,dj,dk)
dk=dk or{}
local dl=dk.Medium and"Medium"or"Bold"
local dm=f(a("TextButton",{Name="Link",Text=dd,TextSize=de,AutoButtonColor=false,BackgroundTransparency=1,TextXAlignment=dk.Align or an.Left,TextTransparency=.08,Position=b(df,dg),Size=b(dh,dk.Height or 28),ZIndex=9},dc),{TextColor3=di,FontFace=function()
return aw[dl]end})
dm.MouseEnter:Connect(function()
ac(dm,g.Hover,{TextTransparency=0})end)
dm.MouseLeave:Connect(function()
ac(dm,g.Leave,{TextTransparency=.08})end)
dm.MouseButton1Click:Connect(function()
ar"Press"
dj()end)
return dm end
local function dc(dd,de,df,dg,dh,di,dj)
local dk=f(a("TextButton",{Name=de,Text="",AutoButtonColor=false,BorderSizePixel=0,Position=b(df,dg),Size=b(dh,di),ZIndex=8},dd),{BackgroundColor3=function()
return c.Button.Color{}end,BackgroundTransparency=function()
return c.Button.Clear{}end})
am.Corner(dk,10,"ButtonCorner",9)
f(a("UIGradient",{},dk),aV("Buttons",90))
local dl=f(am.Border(dk,c.Button.Rim{}),{Color="Rim"})
dk.MouseEnter:Connect(function()
ac(dk,g.Hover,{BackgroundTransparency=c.Button.Clear{}-.08})
ac(dl,g.Hover,{Transparency=.5})
ar"Hover"end)
dk.MouseLeave:Connect(function()
ac(dk,g.Leave,{BackgroundTransparency=c.Button.Clear{}})
ac(dl,g.Leave,{Transparency=c.Button.Rim{}})end)
dk.MouseButton1Click:Connect(function()
ar"Press"
dj()end)
return dk end
local function dd(de,df,dg)
local dh=a("Frame",{Name="Card",Position=b(aA,df),Size=d(1,-aA*2,0,dg),ZIndex=3},de)
bS(dh,aa.CardRadius)
return dh end
local function de(df,dg,dh,di)
dh,di=dh or 14,di or 12
local dj=f(a("Frame",{Name="Mark",AnchorPoint=ab(0,.5),Position=b(dh,di+11),Size=b(4,13),BorderSizePixel=0,ZIndex=8},df),{BackgroundColor3="Accent"})
al(dj,2)
return da(df,dg,15,dh+12,di,150,"TextPrimary",{Bold=true,Height=22})end
local df=a("Frame",{Name="Head",BackgroundTransparency=1,Size=d(1,0,0,0),ZIndex=5},cQ)
local dg=a("Frame",{Name="Foot",BackgroundTransparency=1,AnchorPoint=ab(0,1),Position=ag(0,1),Size=d(1,0,0,56),ZIndex=5},cQ)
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
ac(dl,g.Exit,{Transparency=1})
at(g.Exit.Time,function()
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
dt=aj(dy-dw,dz-dx)>60*C.Scale and 2 or 5
du,dv=z:ToLocal(ab(dw,dx)),ab(dy-dw,dz-dx)/C.Scale end
local dw={Position=b(du.X-dt,du.Y-dt),Size=b(dv.X+dt*2,dv.Y+dt*2)}
local dx=dr:FindFirstChildOfClass"UICorner"
dk.CornerRadius=aq(0,(ds and h.CornerRadius or dx and dx.CornerRadius.Offset or 6)+dt)
if dm then
return ac(dj,g.Move,dw)end
dm=true
dn+=1
dj.Position,dj.Size,dj.Visible=dw.Position,dw.Size,true
ac(dl,g.Hover,{Transparency=0})end
local function dr(ds)
if ds=="Window"or ds=="Edge"or ds=="Shadow"or ds=="Borders"then
return B end
local dt,du
r(z.Main,function(dv,dw)
if dw~=ds or aj(dv.AbsoluteSize.X,dv.AbsoluteSize.Y)<3*C.Scale then
return end
local dx,dy,dz,dA=t(dv,z.Main)
local dB=ad(0,dz-dx)*ad(0,dA-dy)
if dB>0 and(not dt or dB>du)then
dt,du=dv,dB end end)
return dt end
local ds={}
local function dt(du,dv,dw,dx)
local dy
bO(du,function(dz,dA)
dy=K
dy.ScrollingEnabled=false
return dv(dz,dA)end,dw,function()
dy.ScrollingEnabled=true
dx()end)end
local function du(dv,dw,dx,dy,dz,dA,dB,dC)
local dD=a("Frame",{Name="Segments",Position=b(dw,dx),Size=b(dy,dz),ZIndex=4},dv)
ba(dD,8)
local dE=(dy-6)/#dA
local dF=a("Frame",{Name="Choice",BackgroundTransparency=1,Position=b(3,3),Size=b(dE,dz-6),ZIndex=5},dD)
bb(dF,6,5,false,true)
local dG,dH={},1
for dI,dJ in ipairs(dA)do
local dK=a("TextButton",{Name="Segment",Text="",AutoButtonColor=false,BackgroundTransparency=1,Position=b(3+(dI-1)*dE,0),Size=d(0,dE,1,0),ZIndex=8},dD)
dG[dI]=da(dK,dJ,12,0,0,dE,function()
return dH==dI and e.TextPrimary or e.TextMuted end,{Align=an.Center,Height=dz})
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
ac(dF,g.Move,dK)end end end
ds[1]=function(dv,dw)
local dx=dh.width-aA*2
local dy=dx-28
local dz=dw<330
local dA=dz and 34 or 42
local dB=dA+(dz and 30 or 38)
local dC=dy/be
local dD,dE,dF=dz and 38 or 46,dz and 8 or 12,dz and 28 or 36
local dG=dD+dE+dF+(dz and 30 or 36)
local dH=af(ae((dw-dB-8-dG)/dC),4,14)
local dI=dd(dv,0,ae(dG+dH*dC+.5))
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
dT=co(dI,14,dD,dy,dH,4,function(dY,dZ,d_)
Y()
local d0=dT.AbsoluteSize
for d1,d2 in ipairs(dU)do
local d3,d4=(d2.Position.X.Scale-dZ)*d0.X,(d2.Position.Y.Scale-d_)*d0.Y
if d1~=dL and d3*d3+d4*d4<(13*cP.Scale)^2 then
dL=d1
L()
return end end
ar"Press"
dX(dY,dZ,d_)end,dX,function()
dW=nil
Z()end)
local dY=dD+ae(dH*dC+.5)+dE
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
d5.angle=(ae(d5.angle/45+.5)*45+45)%360
ar"Tick"
Z()end)
bO(dZ,function(d4)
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
d6.position=af(d4,0,1)
table.sort(d5,function(d7,d8)
return d7.position<d8.position end)
dL=table.find(d5,d6)
X()end,Z)
local d4,d5,d6,d7,d8,d9
local ea=dY+dF+(dz and 1 or 4)
d4=f(a("TextBox",{Name="Hex",BackgroundTransparency=1,ClearTextOnFocus=false,Text="",TextSize=13,TextXAlignment=an.Left,Position=b(14,ea),Size=b(74,26),ZIndex=9},dI),{TextColor3="TextPrimary",FontFace=function()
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
ai(ec,ef)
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
Z()end,{Height=26,Align=an.Right})
d9=da(dI,"",12,dy-84,ea,98,"TextMuted",{Align=an.Right,Height=26})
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
ac(ec,g.Move,{CanvasPosition=ab(ad(0,el-en/2),0)})end end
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
return dM==ek and e.TextPrimary or e.TextMuted end,{Align=an.Center,Height=16})
em.MouseButton1Click:Connect(function()
ar"Press"
ei(ek.Key)end)
ee[ek]={Dab=en,Name=eo,Line=c.Hairline(en)}end
L=function()
local ej,ek=dO()
dL=af(dL,1,#ej)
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
dN(d9,"Text",v[ae(eo+.5)]or"")
dN(d9,"Visible",el)
if eh~=dM then
eh=dM
ed.Parent=ee[dM].Dab
for eq,er in pairs(ee)do
er.Line.Enabled=dM~=eq
er.Name.TextColor3=dM==eq and e.TextPrimary or e.TextMuted end end end
local function ej(ek)
if s(z.MinimizeButton,ek)then
return h:Toggle(false)end
if s(z.CustomizeButton,ek)then
return z.Customizing.Close()end
for el,em in ipairs(D.Tabs)do
if em~=D.ActiveTab and s(em.Button,ek)and s(z.Sidebar,ek)then
em:Show()
at(g.Move.Time,function()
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
if aK(ek)then
ej(ek.Position)end end)
ai(S,ek)
di.Visible=true
L()
task.defer(function()
if not R and M==1 then
dq(dr(dM.Key))end end)
return function()
ek:Disconnect()
di.Visible=false end end
local function dv(dw)
local dx=cg(c9)
dx.Scope.hidden,dx.Attach,dx.Schedule=false,function()end,function()end
local dy=bE(c9,dx)
dy.Frame=dw
return dy end
local function dw(dx,dy,dz)
local dA=a("Frame",{Name="Card",Position=b(aA,0),Size=d(1,-aA*2,0,0),AutomaticSize=Enum.AutomaticSize.Y,ZIndex=3},dx)
bS(dA,aa.CardRadius)
a("UIPadding",{PaddingTop=aq(0,12),PaddingBottom=aq(0,14),PaddingLeft=aq(0,14),PaddingRight=aq(0,14)},dA)
bd(dA,dz)
local dB=dv(dA)
local dC=a("Frame",{Name="Title",BackgroundTransparency=1,Size=d(1,0,0,22),LayoutOrder=dB:NextOrder()},dA)
de(dC,dy,0,0)
return dB end
local function dx(dy,dz,dA,dB,dC)
local dD=af(ae((dA-26-22-#dB*44-(dC and 30 or 0))/(#dB+(dC and 1 or 0))),10,16)
local dE=dw(dy,dz,dD)
local dF,dG={},false
for dH,dI in ipairs(dB)do
local dJ,dK=dI[1],c.Settings[dI[1]]
local dL=c.Setting(dJ)or h.CornerRadius
dF[dJ]=dE:AddSlider(nil,{Text=dI[2],Min=dK[1],Max=dK[2],Default=dL,Suffix=dI[3],Callback=function(dM)
if dG or c.Current.set[dJ]==dM then
return end
Y(dJ)
c.Current.set[dJ]=dM
if dI[4]then
if dJ=="WindowCorner"then
D:SetCornerRadius(dM)end
am.Apply()end
Z()end})end
local dH=dC and dC(dE)
dE.Host:Build()
L=function(dI)
if not dI then
return end
dG=true
for dJ,dK in pairs(dF)do
dK:SetValue(c.Setting(dJ)or h.CornerRadius)end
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
local dC=dh.width-aA*2
local dD=dC-28
local dE=true
local dF,dG=4,6
local dH=ae((dD-(dF-1)*dG)/dF)
local dI=42
local dJ=math.ceil(#bz/dF)
local dK=dd(dA,0,40+dJ*(dI+dG)+6)
de(dK,"Font")
local dL,dM={},{}
for dN,dO in ipairs(bz)do
local dP=f(a("TextButton",{Name="Face",Text="",AutoButtonColor=false,BackgroundTransparency=.92,BorderSizePixel=0,Position=b(14+(dN-1)%dF*(dH+dG),40+(dN-1)//dF*(dI+dG)),Size=b(dH,dI),ZIndex=4},dK),{BackgroundColor3="LensTint"})
am.Corner(dP,9,"ButtonCorner",9)
dL[dO.Name]=f(a("UIStroke",{ApplyStrokeMode=Enum.ApplyStrokeMode.Border},dP),{Color=function()
return h.FontFamily==dO.Name and e.Accent or e.Rim end})
dM[dN]=da(dP,"Aa",18,0,3,dH,"TextPrimary",{Align=an.Center,Height=22})
f(dM[dN],{FontFace=function()
return bA(dO,aj(900,c.Setting"Weight"+200))end})
local dQ=da(dP,dO.Name,dO.Label or 10,0,25,dH,"TextMuted",{Align=an.Center,Height=13})
f(dQ,{FontFace=function()
return bA(dO,500)end})
dP.MouseEnter:Connect(function()
ac(dP,g.Hover,{BackgroundTransparency=.84})end)
dP.MouseLeave:Connect(function()
ac(dP,g.Leave,{BackgroundTransparency=.92})end)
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
return c.Fonts[h.FontFamily]end
local function dS()
local dT=dR()
if dQ~=dT.Weights then
dQ=dT.Weights
if dO then
dO:Destroy()end
local dU={}
for dV,dW in ipairs(dT.Weights)do
dU[dV]=#dT.Weights<=4 and cd[dW]or"Aa"end
dO,dP=du(dN,90,11,dD-76,30,dU,function(dV)
return bA(dT,dT.Weights[dV])end,function(dV)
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
if c6(dU)and dE and not R and dR()==dU then
dS()end end)end
da(dN,"Size",13,14,44,74,"TextSecondary",{Height=28})
local dU,dV=false,c.Settings.TextSize
local dW=dv(a("Frame",{Name="Size",BackgroundTransparency=1,Position=b(28,45),Size=b(dD-14,28),ZIndex=4},dN))
local dX=dW:AddSlider(nil,{Text="",Min=dV[1],Max=dV[2],Default=c.Setting"TextSize",Suffix="%",Compact=true,Callback=function(dX)
if dU or c.Setting"TextSize"==dX then
return end
Y"TextSize"
c.Current.set.TextSize=dX
am.Apply()
Z()end})
dW.Host:Build()
local dY=dD/be
local dZ=dK.Size.Y.Offset+82+16
local d_=af(ae((dB-dZ-46-38)/dY),3,8)
local d0=dd(dA,dZ,ae(46+d_*dY+.5)+38)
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
d5=co(d0,14,46,dD,d_,4,function(d9,ea,eb)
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
local ea=46+ae(d_*dY+.5)+4
local eb=db(d0,"Reset",13,14+dD-44,ea,44,"TextMuted",function()
Y()
for eb,ec in ipairs(dz)do
if d1==1 or d1==eb+1 then
c.Current.paint[ec]=nil end end
Z()end,{Height=30,Align=an.Right})
local ec=dv(a("Frame",{Name="Readable",BackgroundTransparency=1,Position=b(14,ea),Size=b(206,30),ZIndex=9},d0))
local ed=dy(ec,"Keep text readable","raw")
ec.Host:Build()
L=function(ee)
if ee then
dS()
dT()
for ef,eg in pairs(dL)do
local eh=h.FontFamily==ef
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
local dB=dh.width-aA*2
local dC=ae((dB-12)/2)
local dD=ae(dC*.52)
local dE={}
local function dF(dG,dH,dI)
local dJ,dK=c.Resolve(dG.look)
local dL=dH==0
local dM=dK.Accent and dK.Accent.Sequence or ColorSequence.new(dJ.AccentDeep,dJ.Accent)
local dN=b(aA+dH%2*(dC+12),dI+dH//2*(dD+34))
local dO=a("TextButton",{Name="Look",Text="",AutoButtonColor=false,BackgroundColor3=i,BorderSizePixel=0,Position=dN,Size=b(dC,dD),ZIndex=4},dA)
am.Corner(dO,12,"CardCorner",12)
local dP=a("UIGradient",{Rotation=dK.Window and dK.Window.Angle or 115,Color=dK.Window and dK.Window.Sequence or ColorSequence.new{ColorSequenceKeypoint.new(0,dJ.PaneTop),ColorSequenceKeypoint.new(.5,dJ.PaneMid),ColorSequenceKeypoint.new(1,dJ.PaneBottom)}},dO)
if dL then
f(dP,{Color=bZ,Rotation=aV("Window",115).Rotation})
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
f(dU,{Color=a0})end end
for dS=0,1 do
dQ(.34,.5+dS*.16,.34-dS*.1,.06,"TextPrimary",.35,2)end
local dS=da(dA,dG.name,13,dN.X.Offset+2,dN.Y.Offset+dD+6,dC-62,"TextPrimary",{Bold=true})
ai(dE,dO)
ai(dE,dS)
if dL then
ai(dE,da(dA,"In use",12,dN.X.Offset+dC-62,dN.Y.Offset+dD+6,60,x,{Align=an.Right}))else
dO.MouseButton1Click:Connect(function()
Y()
ar"Open"
local dT=c.Copy(dG.look)
dT.name,dT.mine=dG.name,true
_(dT)end)
ai(dE,db(dA,"Delete",12,dN.X.Offset+dC-62,dN.Y.Offset+dD+2,60,"TextMuted",function()
local dT,dU=c.Find(dG.name)
if dU then
table.remove(c.Saved,dU)end
c.Relist()
c.Save()
L(true)end,{Medium=true,Align=an.Right,Height=26}))end end
local dG=dd(dA,0,136)
local dH=dB-28
local function dI(dJ,dK,dL,dM,dN)
local dO=f(a("TextBox",{Name=dK,BackgroundTransparency=1,ClearTextOnFocus=false,Text="",PlaceholderText=dL,TextSize=13,TextXAlignment=an.Left,ClipsDescendants=true,Position=b(14,dJ),Size=b(dH-112,36),ZIndex=8},dG),{TextColor3="TextPrimary",PlaceholderColor3="TextMuted",FontFace=function()
return aw.Medium end})
local dP
dP=db(dG,dM,13,14+dH-108,dJ,108,x,function()
dN(dO,dP)end,{Align=an.Right,Height=36})
f(a("Frame",{Position=b(14,dJ+37),Size=d(1,-28,0,1),BackgroundTransparency=.85,BorderSizePixel=0,Visible=dJ<80,ZIndex=5},dG),{BackgroundColor3="Rim"})
return dO,dP end
local dJ,dK={},{}
local function dL(dM,dN)
dJ[dM]=dJ[dM]or dM.Text
local dO={}
dK[dM],dM.Text=dO,dN
at(1.6,function()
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
ai(c.Saved,1,{name=dP,look=c.Copy(c.Current)})end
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
ac(dF,g.Hover,{[dG]=dJ})end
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
dD(dK,1,g.Press)
ac(dK,g.Move,{Position=d(-dI,0,0,dK.Position.Y.Offset)})
at(g.Move.Time,function()
dK:Destroy()end)end end
M,E=dF,dF
dq(nil)
local dK=dh.header+dh.tabs+8
local dL=dh.height-dK-58
K=a("ScrollingFrame",{Name="Page",BackgroundTransparency=1,BorderSizePixel=0,Position=b(0,dK),Size=d(1,0,0,dL),CanvasSize=d(),AutomaticCanvasSize=dF~=5 and Enum.AutomaticSize.Y or Enum.AutomaticSize.None,ScrollingDirection=Enum.ScrollingDirection.Y,ScrollingEnabled=dF~=1,ScrollBarThickness=dF~=1 and 3 or 0,ScrollBarImageTransparency=.5,ZIndex=5},cQ)
f(K,{ScrollBarImageColor3="Glyph"})
dC=ds[dF](K,dL)
if not dH then
K.Position=d(dJ+dI,0,0,dK)
local dM=K
dD(dM,1)
at(g.Move.Time*.7,function()
if dM.Parent then
dD(dM,0,g.Hover)end end)
ac(K,g.Move,{Position=b(0,dK)})end
for dM,dN in ipairs(dB)do
local dO=dM==dF
if dN.Icon then
dE(dN.Icon,dN.Icon:IsA"TextLabel"and"TextColor3"or"ImageColor3",dO and"Accent"or"Glyph")end
if dN.Label then
dE(dN.Label,"TextColor3",dO and"TextPrimary"or"TextMuted")end end
dA:SetTarget(aA+(dF-1)*dA.length)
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
da(df,"Customize",20,aA+4,12,240,"TextPrimary",{Bold=true,Height=24})
da(df,"Tap any part of your menu to paint it",12,aA+4,36,320,"TextMuted",{Height=16})
dH(dh.width-aA-15,29)elseif dG then
dH(dh.width-aA-15,27)end
local dI=dh.width-aA*2-(dG and 40 or 0)
local dJ=dI/#w
local dK,dL=dh.header+(dh.header>0 and 0 or 8),dh.tabs-(dh.header>0 and 0 or 8)
local dM=a("Frame",{Name="Lens",BackgroundTransparency=1,Position=b(aA,dK),Size=b(dJ,dL),ZIndex=5},df)
local dN=bb(dM,aa.TabRadius,5,true,true)
dA=bl(dM,dN,{Axis="X",Width=dJ,MaxStretch=26,StretchPerSpeed=.04,Squash=3,PressX=4,PressY=2})
for dO,dP in ipairs(w)do
local dQ=a("TextButton",{Name=dP.Name,Text="",AutoButtonColor=false,BackgroundTransparency=1,Position=b(aA+(dO-1)*dJ,dK),Size=b(dJ,dL),ZIndex=8},df)
local dR={Icon=dP.Icon and y(dQ,dP.Icon,19,9,"Glyph")}
if not dP.Icon then
dR.Icon=da(dQ,"Aa",16,0,0,40,"Glyph",{Align=an.Center,Bold=true,Height=20,Z=9})
dR.Icon.AnchorPoint=ab(.5,.5)end
if dR.Icon then
dR.Icon.Position=d(.5,0,dG and.5 or 0,dG and 0 or 17)end
if not(dG and dR.Icon)then
dR.Label=da(dQ,dP.Name,12,0,0,dJ,"TextMuted",{Align=an.Center,Bold=true,Z=9})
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
da(dc(dg,dP,aA+dQ,6,dR,38,dS),dP,13,0,0,dR,"TextPrimary",{Bold=true,Align=an.Center,Height=38,Z=9})end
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
local dP=aj(124,dh.width-aA*2-188)
local dQ=f(a("TextButton",{Name="Done",Text="Done",TextSize=14,AutoButtonColor=false,BorderSizePixel=0,BackgroundColor3=i,AnchorPoint=ab(1,0),Position=d(1,-aA,0,6),Size=b(dP,38),ZIndex=8},dg),{FontFace=function()
return aw.Bold end})
dQ.Text=""
am.Corner(dQ,10,"ButtonCorner",9)
c.Hairline(dQ)
f(a("UIGradient",{},dQ),{Color=a0})
da(dQ,"Done",13,0,0,dP,aC,{Bold=true,Align=an.Center,Height=38,Z=9})
dQ.MouseButton1Click:Connect(function()
ar"Close"
z.Customizing.Close()end)end
function T(dG)
local dH,dI=aW(),cz()
local dJ,dK=B.Size.X.Offset,B.Size.Y.Offset
local dL=af(dK,560,640)
local dM=aj(1,dH.X*.96/(dJ+cn+bX),dH.Y*aa.ViewportFill/ad(dK,dL))*h.DPIScale
local dN=aF.TouchEnabled and not aF.KeyboardEnabled
local dO,dP,dQ
if dM>=(dN and.78 or.6)then
local dR=(dH.X-(dJ+cn+bX)*dM)/2
dO={kind="wide",width=bX,height=dL,header=60,tabs=50,scale=dM,at=ab(dR+(dJ+cn+bX/2)*dM,dH.Y/2)}
dP,dQ=ab(dR+dJ*dM/2,dH.Y/2),dM elseif dH.X>dH.Y then
local dR,dS=af(ae(dH.X*.45),300,400),aj(dH.Y-24,560)
local dT,dU=dH.X-dR-36,dH.Y-dI-12
dO={kind="side",width=dR,height=dS,header=0,tabs=46,scale=1,at=ab(dH.X-12-dR/2,dH.Y/2)}
dQ=aj(dT/dJ,dU/dK)
dP=ab(12+dT/2,dI+dU/2)else
local dR,dS=aj(dH.X-16,460),af(ae(dH.Y*.56),380,520)
local dT=dH.Y-dI-dS-24
dO={kind="tall",width=dR,height=dS,header=0,tabs=58,scale=1,at=ab(dH.X/2,dH.Y-8-dS/2)}
dQ=aj((dH.X-20)/dJ,dT/dK)
dP=ab(dH.X/2,dI+4+dT/2)end
local dR=not dh or dh.kind~=dO.kind or dh.width~=dO.width or dh.height~=dO.height
dh=dO
cO.Size=b(dO.width,dO.height)
local dS={Position=b(dP.X,dP.Y)}
if dG then
B.Position,C.Scale=dS.Position,dQ
cO.Position,cP.Scale=b(dO.at.X,dO.at.Y),dO.scale else
ac(B,g.Move,dS)
ac(C,g.Move,{Scale=dQ})
local dT=dO.kind=="tall"and ab(0,60)or ab(60,0)
cO.Position,cP.Scale=b(dO.at.X+dT.X,dO.at.Y+dT.Y),dO.scale*.94
ac(cO,g.Move,{Position=b(dO.at.X,dO.at.Y)})
ac(cP,g.Move,{Scale=dO.scale})end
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
cR.Corner.CornerRadius,c8.CornerRadius=aq(0,dG),aq(0,dG)
cR.Specular.Size=d(1,-dG*4,0,1)
cR.Edge.SliceScale=ad(dG,1)/aa.SliceBaseRadius end,Close=function(dG)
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
ac(B,g.Now,{Position=dI})
ac(C,g.Now,{Scale=dH})
B.Position,C.Scale=dI,dH
cO:Destroy()
return end
at(g.Move.Time,function()
if not z.Customizing then
z.CustomizeHome=nil end end)
z.GoingHome=ac(B,g.Move,{Position=dI})
ac(C,g.Move,{Scale=dH})
ac(cP,g.Exit,{Scale=cP.Scale*.9})
ac(cO,g.Exit,{Position=cO.Position+(dh.kind=="tall"and b(0,dh.height+40)or b(dh.width+60,0))})
at(g.Exit.Time,function()
cO:Destroy()end)end}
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
at(g.Move.Time,function()
if not R and M==1 then
dq(dr(F))end end)end end end
local function c7(i,j)
local k=bm("palette","")
if k then
return f(a("ImageLabel",{Name="Glyph",AnchorPoint=ab(.5,.5),Position=ag(.5,.5),Size=b(17,17),BackgroundTransparency=1,Image=aY(),ImageRectOffset=k,ImageRectSize=ab(aG,aG),ZIndex=j},i),{ImageColor3="TextPrimary"})end
for l=-1,1 do
al(f(a("Frame",{AnchorPoint=ab(.5,.5),Position=d(.5,l*6,.5,l==0 and-3 or 2),Size=b(5,5),BorderSizePixel=0,ZIndex=j},i),{BackgroundColor3=l==0 and"TextPrimary"or"Accent"}),3)end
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
local p=a("TextButton",{Name="Ramp",Text="",AutoButtonColor=false,AnchorPoint=ab(0,1),Position=d(0,0,1,0),Size=d(1,0,0,20),BackgroundColor3=ap(1,1,1),BorderSizePixel=0,ZIndex=2},n)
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
local c8={Title="",Footer="",Icon=nil,Position=b(6,6),Size=b(760,600),AutoShow=true,Center=true,AlwaysOnTop=false,CornerRadius=14,NotifySide="Right",ShowCustomCursor=true,ToggleKeybind=Enum.KeyCode.RightControl,Brand="Fishy Studios",Theme=nil,ThemeSelect=nil,Blur=false,Bubble=true,Satellites=false,BubbleText=nil}
function h:CreateWindow(i)
i=bL(c8,i)
self.CornerRadius=i.CornerRadius
self.NotifySide=i.NotifySide
self.ShowCustomCursor=i.ShowCustomCursor
self.ToggleKeybind=i.ToggleKeybind
c4()
cf()
local j=c.Load()
c.Relist()
if i.Theme and rawget(aI,i.Theme)and not(j and j.mine)then
j={base=i.Theme,paint={},set={},name=i.Theme}
self.Theme=i.Theme end
if j then
c.Current=j
local k,l=c.Resolve(j)
c.Painted=l
for m,n in pairs(k)do
e[m]=n end end
bT()
i.OwnCornerRadius=i.CornerRadius
i.CornerRadius=c.Current.set.WindowCorner or i.CornerRadius
self.CornerRadius=i.CornerRadius
b4()
local k={AlwaysOnTop=i.AlwaysOnTop,Tabs={},ActiveTab=nil,OnTabOrderChanged=nil,OnThemeChanged=nil}
local l={Info=i,Window=k,Found={}}
self.Window=k
local m=cA()
local n=h.IsMobile and aj(m.X,m.Y)<600
l.Phone,l.Shape=n,n and(m.X>m.Y and"side"or"up")or"desk"
if n then
aa.SidebarWidth,aa.HeaderButton,aa.PageHeaderHeight,aa.FooterHeight,aa.PagePadding=172,36,48,0,10
aa.HeaderReserve=8+aa.HeaderButtons*aa.HeaderButton+8 end
local o=cA()
local p=ab(i.Size.X.Scale*o.X+i.Size.X.Offset,i.Size.Y.Scale*o.Y+i.Size.Y.Offset)
p=ab(ad(p.X,aa.MinWindow.X),ad(p.Y,aa.MinWindow.Y))
local q=a("ScreenGui",{Name="FishyUI",ResetOnSpawn=false,IgnoreGuiInset=true,ClipToDeviceSafeArea=false,ZIndexBehavior=Enum.ZIndexBehavior.Sibling,DisplayOrder=i.AlwaysOnTop and 1000 or 100},nil)
self.ScreenGui=q
local r=a("Frame",{Name="Window",BackgroundTransparency=1,AnchorPoint=ab(.5,.5),Position=i.Center and ag(.5,.5)or(i.Position+b(p.X/2,p.Y/2)),Size=b(p.X,p.Y),Visible=false,ZIndex=1},q)
local s=a("UIScale",{Scale=1},r)
bi(r,22,"ShadowTransparency",0)
local t=a("Frame",{Name="Main",Size=ag(1,1),ClipsDescendants=true,ZIndex=1},r)
local u=b6(t,i.CornerRadius,50,true)
local v=a("Frame",{Name="Sheen",Size=d(1,0,.55,0),BackgroundColor3=ap(1,1,1),BorderSizePixel=0,ZIndex=2},t)
local w=al(v,i.CornerRadius)
f(a("UIGradient",{Rotation=90},v),{Transparency=cr})
l.ScreenGui,l.Holder,l.Scale,l.Main=q,r,s,t
local x=a("Frame",{Name="Overlay",BackgroundTransparency=1,Size=ag(1,1),ZIndex=150},r)
local y=a("TextButton",{Name="Scrim",Text="",AutoButtonColor=false,BackgroundTransparency=1,Position=b(-4000,-4000),Size=d(1,8000,1,8000),Visible=false,ZIndex=1},x)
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
return ad(0,C.X),ad(0,C.Y),aj(r.Size.X.Offset,D.X),aj(r.Size.Y.Offset,D.Y)end
function l:PlacePopup(C,D,E,F,G)
local H=l:ToLocal(D.AbsolutePosition)
local I=D.AbsoluteSize/s.Scale
local J=C.Size.X.Offset
local K,L,M,N=B()
if G and N-ad(L,aa.PageHeaderHeight)>=F+16 then
L=ad(L,aa.PageHeaderHeight)end
local O=J>=I.X-1 and H.X or(H.X+I.X-J)
O=aj(af(O,K+8,ad(K+8,M-J-8)),ad(M,J+16)-J-8)
local P=H.Y+I.Y+E
if P+F>N-8 and H.Y-E-F>L+8 then
C.AnchorPoint=ab(0,1)
C.Position=b(O,ad(L+F+8,aj(H.Y-E,N-8)))else
C.AnchorPoint=ab(0,0)
C.Position=b(O,aj(af(P,L+8,ad(L+8,N-F-8)),ad(N,F+16)-F-8))end end
local C,D,E,F
local function G()
C=a("Frame",{Name="Tooltip",Size=b(0,0),AutomaticSize=Enum.AutomaticSize.XY,Visible=false,ZIndex=50},x)
local H=bj(C,8,20)
H.Edge.Position,H.Edge.Size=b(-9,-6),d(1,18,1,12)
H.Specular.Position=d(.5,0,0,-5)
a("UIPadding",{PaddingTop=aq(0,6),PaddingBottom=aq(0,6),PaddingLeft=aq(0,9),PaddingRight=aq(0,9)},C)
D=f(ao(C,{FontFace=av,TextSize=12,TextWrapped=true,TextTruncate=Enum.TextTruncate.None,AutomaticSize=Enum.AutomaticSize.Y,ZIndex=51}),{TextColor3="TextSecondary"})
E=a("UIScale",{Scale=1},C)
F=cu{{C,"BackgroundTransparency","PopupClear"},{H.Border,"Transparency","BorderTransparency"},{H.Specular,"BackgroundTransparency"},{H.Edge,"ImageTransparency","EdgeTransparency"},{D,"TextTransparency"}}end
local H,I,J=nil,0,0
function l:ShowTooltip(K,L)
H=K
I+=1
local M=I
at(os.clock()-J<.3 and.05 or.35,function()
if M~=I or H~=K or not K.Parent or next(bN)then
return end
if z and not K:IsDescendantOf(z.Frame)then
return end
if not C then
G()end
D.Text=L
D.Size=b(aj(240,aE(L,12,Enum.Font.GothamMedium)*1.05+2),0)
local N=l:ToLocal(K.AbsolutePosition)
local O=K.AbsoluteSize/s.Scale
local P,Q,R,S=B()
local T=N.Y+O.Y+6
local U=T+44>S+60
C.AnchorPoint=ab(0,U and 1 or 0)
C.Position=b(af(N.X,P+8,ad(P+8,R-260)),U and N.Y-6 or T)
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
at(g.Exit.Time,function()
if L==I then
C.Visible=false end end)end
local K=a("Frame",{Name="BrandHeader",BackgroundTransparency=1,Position=b(aa.SidebarInset+8,14),Size=d(0,aa.SidebarWidth-aa.SidebarInset*2-8,0,aa.BrandHeight-14),ZIndex=6},t)
local L=i.Brand~=""
local M=f(ao(K,{Name="Title",Text=i.Title~=""and i.Title or"FishyUI",TextSize=16,AnchorPoint=ab(0,.5),Position=d(0,0,.5,L and-8 or 0),Size=d(1,0,0,20),ZIndex=6}),{TextColor3="TextPrimary"})
if L then
f(ao(K,{Name="Brand",Text=i.Brand,FontFace=av,TextSize=11,AnchorPoint=ab(0,.5),Position=d(0,0,.5,10),Size=d(1,0,0,14),ZIndex=6}),{TextColor3="TextMuted"})end
local N=aa.BrandHeight+12
local O=a("ScrollingFrame",{Name="Sidebar",BackgroundTransparency=1,BorderSizePixel=0,Position=b(aa.SidebarInset,N),Size=d(0,aa.SidebarWidth-aa.SidebarInset*2,1,-(N+aa.FooterHeight+6)),CanvasSize=d(),ScrollBarThickness=0,ScrollingDirection=Enum.ScrollingDirection.Y,ZIndex=5},t)
local P=f(a("Frame",{Name="SidePlate",Position=b(8,8),Size=d(0,aa.SidebarWidth-12,1,-16),BorderSizePixel=0,ZIndex=1},t),{BackgroundColor3=cD"Sidebar",BackgroundTransparency=function()
return c.Painted.Sidebar and.2 or 1-e.CardFill*.84 end})
am.Corner(P,10,"CardCorner",12)
f(a("UIGradient",{},P),aV("Sidebar",90))
local Q=a("Frame",{Name="Content",BackgroundTransparency=1,Position=b(aa.SidebarWidth,0),Size=d(1,-aa.SidebarWidth,1,-aa.FooterHeight),ClipsDescendants=true,ZIndex=5},t)
local R=a("Frame",{Name="DragLayer",BackgroundTransparency=1,Size=ag(1,1),ZIndex=100},r)
l.Sidebar,l.Content,l.DragLayer=O,Q,R
local S=f(ao(t,{Name="Footer",Text=i.Footer,FontFace=av,TextSize=11,AnchorPoint=ab(0,1),Visible=not n,ZIndex=15}),{TextColor3="TextMuted"})
local function T()
if n then
return end
local U=aa.SidebarWidth-aa.SidebarInset*2-12
local V=aE(S.Text,11,Enum.Font.GothamMedium)<=U
S.TextXAlignment=V and an.Left or an.Center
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
ac(_,g.Hover,{BackgroundColor3=Y and e.Accent or e.Glyph,BackgroundTransparency=Y and 0 or.35})end end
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
local Z,_,c9,da=Y.Position,r.Position,r.Size.X.Offset,r.Size.Y.Offset
aR(Y,function(db)
local dc=s.Scale
local dd=aW()
local de=db-Z
local df=af(c9+de.X/dc,aa.MinWindow.X,ad(aa.MinWindow.X,dd.X*aa.ViewportFill/dc))
local dg=af(da+de.Y/dc,aa.MinWindow.Y,ad(aa.MinWindow.Y,dd.Y*aa.ViewportFill/dc))
r.Size=b(df,dg)
r.Position=l.KeepInReach(d(_.X.Scale,_.X.Offset+(df-c9)*dc/2,_.Y.Scale,_.Y.Offset+(dg-da)*dc/2),dc)end,function()
W=false
X(false)end)end)
local function Y(Z)
local _,c9=aW(),r.Size
return(aa.HeaderReserve+aa.Grip-c9.X.Offset)*Z,_.X-(aa.SidebarInset+8+aa.Grip)*Z,n and 6 or af(_.Y-c9.Y.Offset*Z,0,cz()),_.Y-(K.Position.Y.Offset+30)*Z end
local function Z(_,c9)
local da=aW()
return _.X.Scale*da.X+_.X.Offset-r.Size.X.Offset*c9/2,_.Y.Scale*da.Y+_.Y.Offset-r.Size.Y.Offset*c9/2 end
function l.KeepInReach(_,c9)
local da,db=Z(_,c9)
local dc,dd,de,df=Y(c9)
return _+b(ad(dc,aj(da,dd))-da,ad(de,aj(db,df))-db)end
local _={Whole=true,x=0,y=0,vx=0,vy=0}
local function c9(da,db,dc)
_.x,_.y,_.vx,_.vy=r.Position.X.Offset,r.Position.Y.Offset,db.X,db.Y
_.to,_.stiffness,_.seen=da,dc,r.Position
ak.Wake(_)end
function _:Step(da)
if r.Position~=self.seen then
return false end
local db=self.to
self.x,self.vx=ak.Solve(self.x,self.vx,db.X.Offset,self.stiffness,1,da)
self.y,self.vy=ak.Solve(self.y,self.vy,db.Y.Offset,self.stiffness,1,da)
local dc=ah(self.x-db.X.Offset)+ah(self.y-db.Y.Offset)>.4 or ah(self.vx)+ah(self.vy)>6
self.seen=dc and d(db.X.Scale,ae(self.x+.5),db.Y.Scale,ae(self.y+.5))or db
r.Position=self.seen
return dc end
local function da(db,dc)
return dc*(1-math.exp(-db/(dc*2.5)))end
local db
local function dc(dd,de)
local df=Z(r.Position,s.Scale)
local dg,dh=Y(s.Scale)
if df<dg-12 or df>dh+12 then
if k.ActiveTab then
return l.EnterPill(df<dg and"Left"or"Right",dd)end end
de=ab(af(de.X,-750,750),af(de.Y,-750,750))
local di=l.KeepInReach(r.Position+b(de.X*.08,de.Y*.08),s.Scale)
di=d(di.X.Scale,ae(di.X.Offset+.5),di.Y.Scale,ae(di.Y.Offset+.5))
db,l.RestAt=di,di
c9(di,de,as.Glide)end
function l:BindDrag(dd)
dd.InputBegan:Connect(function(de)
if not aK(de)or l.Customizing then
return end
if l.Shape=="up"then
return l.PullSheet(de)end
if l.GoingHome then
l.GoingHome:Cancel()end
_.seen=nil
local df,dg=de.Position,r.Position
local dh,di=Z(dg,s.Scale)
local dj,dk,dl,dm=Y(s.Scale)
dl,dm=aj(dl,di)-di,ad(dm,di)-di
local dn=false
aR(de,function(dp)
local dq=dp-df
dn=dn or dq.Magnitude>2
local dr=af(dq.Y,dl,dm)
dr+=math.sign(dq.Y-dr)*da(ah(dq.Y-dr),24)
r.Position=dg+b(dq.X,dr)end,function(dp)
if dn then
dc(dg,dp)end end)end)end
K.Active=true
l:BindDrag(K)
local dd,de=1,nil
function l.PullSheet(df)
_.seen=nil
local dg=l.RestAt or r.Position
local dh,di=df.Position.Y-r.Position.Y.Offset+dg.Y.Offset,0
aR(df,function(dj)
di=dj.Y-dh
r.Position=dg+b(0,di>0 and di or-da(-di,10))end,function(dj)
if dj.Y>-200 and(di>90 or di>12 and dj.Y>700)then
l.AfterPour=function()
r.Position=dg end
h:Toggle(false)elseif di~=0 then
c9(dg,dj,as.Move)end end)end
function l.Arrange()
if not n then
return end
local df=aW()
local dg=df.Y>df.X
local dh=dg and"up"or"side"
if dg then
dd=af((df.X-12)/322,1,1.25)
local di=aj(df.Y*.72,640)
r.Size=b(ae((df.X-12)/dd),ae(di/dd))
r.Position=d(.5,0,1,-ae(di/2)-4)else
dd=af((df.X-16)/636,1,1.25)
local di,dj=aj(df.X-16,820),df.Y-12
r.Size=b(ae(di/dd),ae(dj/dd))
r.Position=db and l.KeepInReach(db,l:FitScale())or ag(.5,.5)end
l.RestAt=r.Position
s.Scale=l:FitScale()
l.Shape=dh
K.Visible=not dg
local di=0
if dg then
local dj=60
O.Position,O.Size=d(0,10,1,-dj-4),d(1,-20,0,dj-4)
O.ScrollingDirection=Enum.ScrollingDirection.X
P.Position,P.Size=d(0,6,1,-dj-6),d(1,-12,0,dj)
Q.Position,Q.Size=b(0,8),d(1,0,1,-dj-18)
if not de then
de=f(a("Frame",{Name="Grabber",AnchorPoint=ab(.5,0),Position=d(.5,0,0,6),Size=b(34,4),BackgroundTransparency=.5,BorderSizePixel=0,ZIndex=22},t),{BackgroundColor3="Rim"})
al(de,2)end else
local dj=bo.TopbarInset
local dk,dl=(df.X-r.Size.X.Offset*dd)/2,6
local dm=if dj.Min.X>dk+20 then ad(0,(dj.Max.Y-dl)/dd-8)else 0
local dn=aa.BrandHeight+2+dm
K.Position=b(aa.SidebarInset+8,10+dm)
O.Position,O.Size=b(aa.SidebarInset,dn),d(0,aa.SidebarWidth-aa.SidebarInset*2,1,-dn-14)
O.ScrollingDirection=Enum.ScrollingDirection.Y
P.Position,P.Size=b(8,8),d(0,aa.SidebarWidth-12,1,-16)
Q.Position,Q.Size=b(aa.SidebarWidth,0),d(1,-aa.SidebarWidth,1,0)
di=ad(0,math.ceil((dj.Min.X-dk)/dd)-aa.SidebarWidth-aa.PagePadding)end
l.TitleIndent=di
if de then
de.Visible=dg end
for dj,dk in ipairs{l.MinimizeButton,l.CustomizeButton,l.SearchButton}do
dk.Position=d(1,dk.Position.X.Offset,0,dg and 14 or 6)end
l.HeaderKey.Position=d(1,-10,0,dg and 17 or 9)
if l.ArrangeTabs then
l.ArrangeTabs()end end
local df=f(a("Frame",{Name="HeaderKey",AnchorPoint=ab(1,0),Position=d(1,n and-10 or-14,0,14),Size=b(aa.HeaderButtons*aa.HeaderButton-(n and 4 or 0),30),BackgroundTransparency=.88,BorderSizePixel=0,ZIndex=19},t),{BackgroundColor3="LensTint"})
al(df,10)
f(a("UIStroke",{Transparency=.7},df),{Color="Rim"})
for dg=1,aa.HeaderButtons-1 do
f(a("Frame",{Name="Split",Position=d(dg/aa.HeaderButtons,0,0,8),Size=d(0,1,1,-16),BackgroundTransparency=.8,BorderSizePixel=0,ZIndex=20},df),{BackgroundColor3="Rim"})end
l.HeaderKey=df
local dg=cb(t,"Minimize",n and-8 or-14)
local dh=f(a("Frame",{Name="Bar",AnchorPoint=ab(.5,.5),Position=ag(.5,.5),Size=b(11,2),BorderSizePixel=0,ZIndex=21},dg),{BackgroundColor3="TextPrimary"})
al(dh,1)
dg.MouseEnter:Connect(function()
ac(dh,g.Hover,{Size=b(13,2)})end)
dg.MouseLeave:Connect(function()
ac(dh,g.Leave,{Size=b(11,2)})end)
dg.MouseButton1Click:Connect(function()
h:Toggle(false)end)
local di=cb(t,"Customize",(n and-8 or-14)-aa.HeaderButton)
c7(di,21)
di.MouseButton1Click:Connect(function()
h:OpenCustomize()end)
local dj=cb(t,"Search",(n and-8 or-14)-aa.HeaderButton*2)
local dk=aM(dj,"search",nil,15,21)
if dk then
dk.Position=ag(.5,.5)
f(dk,{ImageColor3="TextPrimary"})end
l.MinimizeButton,l.CustomizeButton,l.SearchButton=dg,di,dj
function l:OnThemeChanged()end
setmetatable(self,{__index=function(dl,dm)
if dm~="KeybindFrame"or dl.Unloaded then
return nil end
dl.KeybindFrame=cM(q)
return rawget(dl,"KeybindFrame")end})
function l:FitScale()
if n then
return dd*h.DPIScale end
local dl=aW()
local dm=r.Size
local dn=aj(1,dl.X*aa.ViewportFill/dm.X.Offset,dl.Y*aa.ViewportFill/dm.Y.Offset)
return ad(.4,dn)*h.DPIScale end
function k:_rescale()
l.Arrange()
if l.Customizing then
return l.Customizing.Place(true)end
ac(s,g.Now,{Scale=l:FitScale()})
s.Scale=l:FitScale()
if not n then
r.Position=l.KeepInReach(r.Position,s.Scale)end end
au.Start()
cO(l)
cP(l)
cQ(l,dj)
cR(l)
l.Pods={}
l.OpenAttachments=function()end
l.PinControl=function()end
cN(l)
l.OpenCursors=function()end
br,bs=nil,nil
b5(q)
l.Arrange()
local function dl()
br,bs=nil,nil
k:_rescale()end
local dm=bp.CurrentCamera
if dm then
h:GiveSignal(dm:GetPropertyChangedSignal"ViewportSize":Connect(function()
dl()
if l.OnViewportChanged then
l.OnViewportChanged()end end))end
h:GiveSignal(q:GetPropertyChangedSignal"AbsoluteSize":Connect(dl))
if n then
h:GiveSignal(bo:GetPropertyChangedSignal"TopbarInset":Connect(dl))end
h:GiveSignal(aF.InputBegan:Connect(function(dn)
if not h.PlayerActed and r.Visible and aK(dn)then
local dp,dq,dr=dn.Position,r.AbsolutePosition,r.AbsoluteSize
h.PlayerActed=dp.X>=dq.X and dp.Y>=dq.Y and dp.X<=dq.X+dr.X and dp.Y<=dq.Y+dr.Y end
if aF:GetFocusedTextBox()then
return end
if dn.KeyCode==Enum.KeyCode.F and aF:IsKeyDown(Enum.KeyCode.LeftControl)then
l:OpenSearch()end
local dp=cX(h.ToggleKeybind)
if dp and dn.KeyCode==dp and not l.Listening then
h:Toggle()end end))
function k:SetCornerRadius(dn)
h.CornerRadius=dn
u.Corner.CornerRadius=aq(0,dn)
u.Specular.Size=d(1,-dn*4,0,1)
u.Edge.SliceScale=ad(dn,1)/aa.SliceBaseRadius
w.CornerRadius=aq(0,dn)
if l.Customizing then
l.Customizing.Corner(dn)end end
function k:SetFooter(dn)
S.Text=dn
T()end
function k:SetTitle(dn)
M.Text=dn
l.RetitlePill(dn)end
function k:SetAlwaysOnTop(dn)
k.AlwaysOnTop=dn
q.DisplayOrder=dn and 1000 or 100 end
k._W=l
k.Holder=r
k.Main=t
function k:ShowSetup(dn)
if dn then
dn()else
h:Toggle(true)end end
if i.AutoShow then
h:Toggle(true)end
return k end
cO=function(i)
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
return 1-(1-ca())*.6 end
local s=a("Frame",{Name="Indicator",BackgroundTransparency=1,Position=b(1,0),Size=d(1,-2,0,aa.TabHeight-2),Visible=false,ZIndex=6},k)
local t=bb(s,11,6,true)
bx(t,7,28,28).Position=d(0,aa.RailX-1,.5,0)
local u=c.Grain(t,7,78,30,424,aN(0,1,.3,.9,1,.3),{ImageColor3="Accent",ImageTransparency=function()
return c.Faint(.25)end})
if u then
u.AnchorPoint=ab(1,.5)
u.Position=d(1,i.Phone and-6 or-30,.5,0)end
local v=bl(s,t,bJ.TabLens)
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
y=bl(A,w,bJ.Slot)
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
self.at,self.speed=ak.Solve(self.at,self.speed,self.to,as.Move,1,F)
self.drawer,self.pace=ak.Solve(self.drawer,self.pace,self.drawerTo,as.Move,1,F)
if ah(self.at-self.to)+ah(self.drawer-self.drawerTo)>.3 or ah(self.speed)+ah(self.pace)>6 then
return true end
self.at,self.speed,self.drawer,self.pace=self.to,0,self.drawerTo,0
return false end
local F=aD()
function E:Render()
if p and p.tab==D then
return end
local G=ae(self.at+.5)
if i.Shape=="up"then
return F(D.Entry,"Position",b(G,0))end
F(D.Entry,"Position",d(.5,0,0,G))
local H=ae(self.drawer+.5)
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
F=ae(K<=5 and J/ad(1,K)or ad(58,J/5.35))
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
E=bx(k,5,44,27)end
E.Visible=true
local M={Position=b(ae((L-.5)*F),18)}
if H then
ac(E,g.Move,M)else
E.Position=M.Position end
if p then
return end
local N={CanvasPosition=ab(af((L-.5)*F-J/2,0,ad(0,K*F-J))*n.Scale,0)}
if H then
ac(k,g.Move,N)else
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
ac(N,g.Hover,{[O]=P})end end
M(J.Label,"TextColor3",L and e.TextPrimary or e.TextSecondary)
J.Label.FontFace=L and aw.Bold or aw.Medium
M(J.Mark,J.MarkColor,L and aC()or e.Glyph)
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
at(.06+N*.035,function()
if L.EffectToken~=M then
return end
ac(P,g.Enter,{TextTransparency=0,Position=b(aa.SubLabelX,0)})end)end
L.BeadBody.BackgroundTransparency=1
at(.14,function()
if L.EffectToken~=M then
return end
ac(L.BeadBody,g.Enter,{BackgroundTransparency=r()})end)end
local function L(M)
M.EffectToken+=1
M.Fold(false)
if not M.Bead then
return end
ac(M.BeadBody,g.Exit,{BackgroundTransparency=1})
for N,O in ipairs(M.Sections)do
ac(O.Label,g.Exit,{TextTransparency=1,Position=b(aa.SubLabelX,0)})end end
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
self.at,self.speed=ak.Solve(self.at,self.speed,0,as.Move,1,O)
self.lag,self.lagSpeed=ak.Solve(self.lag,self.lagSpeed,0,as.Glide,1,O)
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
local O,P=ae(self.at+.5),self.way*self.lag
self:Place(self.new,O,ae(P*14+.5),ae(P*40+.5))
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
ac(S.Label,g.Hover,{TextColor3=e.TextMuted})end
P.Bead:SetTarget(B(Q.Index))
if R then
Q.Label.TextColor3=e.TextPrimary
P.Bead:Snap()else
ac(Q.Label,g.Hover,{TextColor3=e.TextPrimary})end end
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
ac(w,S and g.Enter or g.Exit,{BackgroundTransparency=S and.94 or 1})
ac(x,S and g.Enter or g.Exit,{Transparency=S and.55 or 1})end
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
self.x,self.vx=ak.Solve(self.x,self.vx,Y.X,as.Move,1,U)
self.y,self.vy=ak.Solve(self.y,self.vy,Y.Y,as.Move,1,U)
if ah(Y.X-self.x)+ah(Y.Y-self.y)>.4 or ah(self.vx)+ah(self.vy)>8 then
return true end
V.releasing()
return false end
self.x,self.y=V.start.X+V.dx,V.start.Y+V.dy
local Y=k.Position
local Z=X and i.Holder.Size.X.Offset+k.Size.X.Offset or i.Holder.Size.Y.Offset+k.Size.Y.Offset
local _=X and self.x-Y.X.Offset or self.y-Y.Y.Offset
local c9,da=X and F or aa.TabHeight,ad(0,(D or 0)-Z)
local db=if _<16 then _-16 elseif _+c9>Z-16 then _+c9-Z+16 else 0
local dc=P()
local dd=af(dc+af(db*12,-520,520)*U,0,da)
local de=db~=0 and ah(dd-dc)>.01
if de then
k.CanvasPosition=(X and ab(dd,0)or ab(0,dd))*n.Scale end
local df=X and ah(V.dy)>90 or not X and self.x-Y.X.Offset>o*.75
local dg=q(V.first,W)
local dh=df and V.slot0 or S(_+dd,dg)
if dh~=V.slot then
V.slot=dh
ai(dg,dh,W)
V.order=dg
H(true,dg)
ar"Tick"end
return de end
function T:Render()
if not p then
return end
p.tab.Entry.Position=b(ae(self.x+p.width/2+.5),ae(self.y+.5))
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
V.LiftShadow=V.LiftShadow or bi(V.Entry,14,1,8)
ac(V.EntryScale,g.Enter,{Scale=aa.LiftScale})
ac(V.LiftShadow,g.Enter,{ImageTransparency=.35})
V.LiftRim=V.LiftRim or f(a("UIStroke",{ApplyStrokeMode=Enum.ApplyStrokeMode.Border,Transparency=1},V.Button),{Color="Rim"})
ac(V.LiftRim,g.Enter,{Transparency=.35})
ac(V.Label,g.Hover,{TextColor3=e.TextPrimary})
ac(V.Mark,g.Hover,{[V.MarkColor]=e.Accent})
V.Button.BackgroundColor3=a8(.3)
ac(V.Button,g.Press,{BackgroundTransparency=.04})
v:SetPressed(false)
k.ScrollingEnabled=false
if not W then
z()
if j.ActiveTab~=V then
R(true)end end
ar"Lift"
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
local function c9()
if p~=Z then
return end
p=nil
local da=Z.order~=j.Tabs
if da then
da=false
for db,dc in ipairs(Z.order)do
da=da or j.Tabs[db]~=dc end end
j.Tabs=Z.order
_.Entry.Parent,_.Entry.AnchorPoint=k,i.Shape=="up"and Vector2.zero or ab(.5,0)
_.Mover:Fresh()
_.Mover:Go(_.SlotY,0)
_.Mover:Render()
ac(_.EntryScale,g.Move,{Scale=1})
ac(_.LiftShadow,g.Move,{ImageTransparency=1})
ac(_.Button,g.Move,{BackgroundTransparency=1}).Completed:Connect(function()
if not(p and p.tab==_)then
_.Button.BackgroundColor3=e.LensTint end end)
ac(_.LiftRim,g.Move,{Transparency=1})
R(false)
k.ScrollingEnabled=true
if Z.wasOpen and j.ActiveTab==_ and#_.Sections>0 then
_.Open=true
K(_)end
H(not W)
J()
if not da then
return end
local db=j:GetTabOrder()
if j.OnTabOrderChanged then
return task.spawn(j.OnTabOrderChanged,db)end
ay.TabOrder[i.Info.Title]=db
bc()end
if W then
return c9()end
if Z.releasing then
return end
Z.releasing=c9
X=X/n.Scale
T.vx,T.vy=af(X.X,-900,900),af(X.Y,-900,900)
ar"Drop"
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
if not h.Unloaded and not j.OnTabOrderChanged and not j.Ordered then
j:_order(Y)end end)end
function j:AddTab(Y,Z,_)
if typeof(Y)=="table"then
Z,_,Y=Y.Icon,Y.Description,Y.Name end
local c9=cg(i)
c9.Name=Y
local da=setmetatable({Name=Y,Description=_,Sections={},Open=false,EffectToken=0,SlotY=0,CardOrder=0},c9.Meta)
da.Host=c9
local function db()
return j.ActiveTab==da end
local dc=a("Frame",{Name="Tab_"..Y,AnchorPoint=ab(.5,0),BackgroundTransparency=1,Size=d(1,0,0,aa.TabHeight),ZIndex=10},k)
local dd=f(a("TextButton",{Name="Button",Text="",AutoButtonColor=false,BackgroundTransparency=1,BorderSizePixel=0,Size=d(1,0,0,aa.TabHeight),ZIndex=10},dc),{BackgroundColor3="LensTint"})
al(dd,aa.TabRadius)
local de=dd
local function df()
return db()and aC()or e.Glyph end
local dg,dh=cB(Z),nil
if not dg then
dh=bm(Z,Y)
dg=dh and aY()end
if dg then
da.IconImage=f(a("ImageLabel",{Name="Icon",AnchorPoint=ab(.5,.5),Position=d(0,aa.RailX,.5,0),Size=b(aa.IconSize+2,aa.IconSize+2),BackgroundTransparency=1,Image=dg,ImageRectOffset=dh or Vector2.zero,ImageRectSize=dh and ab(aG,aG)or Vector2.zero,ScaleType=Enum.ScaleType.Fit,ZIndex=11},dd),{ImageColor3=df})
da.Mark,da.MarkColor=da.IconImage,"ImageColor3"else
da.MarkTile=f(a("Frame",{Name="Icon",AnchorPoint=ab(.5,.5),Position=d(0,aa.RailX,.5,0),Size=b(22,22),BorderSizePixel=0,ZIndex=11},dd),{BackgroundColor3="LensTint",BackgroundTransparency=function()
return db()and 1 or.9 end})
al(da.MarkTile,7)
da.Mark,da.MarkColor=f(ao(da.MarkTile,{Text=c.Initial(Y),TextSize=12,TextXAlignment=an.Center,TextTruncate=Enum.TextTruncate.None,Size=ag(1,1),ZIndex=12},true),{TextColor3=df}),"TextColor3"end
da.Label=f(ao(dd,{Name="Label",Text=Y,TextSize=14,Position=b(aa.IconX+aa.IconSize+12,0),Size=d(1,-(aa.IconX+aa.IconSize+12+28),1,0),ZIndex=11}),{TextColor3=function()
return db()and e.TextPrimary or e.TextSecondary end,FontFace=function()
return db()and aw.Bold or aw.Medium end})
da.Fold,da.Chevron,da.ChevronParts,da.ChevronColor=bV(dd,11,function()
return db()and e.TextSecondary or e.TextMuted end)
da.Chevron.Visible=false
local di=a("Frame",{Name="Drawer",BackgroundTransparency=1,ClipsDescendants=true,Position=b(0,aa.TabHeight),Size=d(1,0,0,0),ZIndex=10},dc)
da.Entry,da.Button,da.Hover,da.Drawer=dc,dd,de,di
local dj,dk,dl,dm
local dn=0
if i.Phone then
_=nil end
c9:Mount(function()
dj=a("Frame",{Name="Page_"..Y,BackgroundTransparency=1,Size=ag(1,1),Visible=j.ActiveTab==da,ZIndex=5})
local dp=a("Frame",{Name="Header",BackgroundTransparency=1,Active=true,Size=d(1,0,0,aa.PageHeaderHeight),ZIndex=5},dj)
i:BindDrag(dp)
da.PageTitle=f(ao(dp,{Name="Title",Text=Y,TextSize=20,Position=b(aa.PagePadding+4,_ and 12 or 0),Size=d(1,-(aa.PagePadding+aa.HeaderReserve),0,_ and 24 or aa.PageHeaderHeight),ZIndex=6}),{TextColor3="TextPrimary"})
if i.Phone then
i.PlaceTitle(da)end
if _ then
f(ao(dp,{Text=_,FontFace=av,TextSize=12,Position=b(aa.PagePadding+4,36),Size=d(1,-(aa.PagePadding+aa.HeaderReserve),0,16),ZIndex=6}),{TextColor3="TextMuted"})end
dk=a("ScrollingFrame",{Name="Scroller",BackgroundTransparency=1,BorderSizePixel=0,Position=b(0,aa.PageHeaderHeight),Size=d(1,-4,1,-aa.PageHeaderHeight),CanvasSize=d(),AutomaticCanvasSize=Enum.AutomaticSize.Y,ScrollBarThickness=3,ScrollBarImageTransparency=.6,ScrollingDirection=Enum.ScrollingDirection.Y,ZIndex=5},dj)
f(dk,{ScrollBarImageColor3="Glyph"})
a("UIPadding",{PaddingTop=aq(0,2),PaddingBottom=aq(0,aa.PagePadding),PaddingLeft=aq(0,aa.PagePadding),PaddingRight=aq(0,aa.PagePadding-4)},dk)
a("UIListLayout",{Padding=aq(0,aa.ColumnGap),SortOrder=Enum.SortOrder.LayoutOrder},dk)
local dq=a("Frame",{Name="Columns",BackgroundTransparency=1,Size=d(1,0,0,0),AutomaticSize=Enum.AutomaticSize.Y,LayoutOrder=2},dk)
local function dr(ds)
local dt=a("Frame",{Name=ds,BackgroundTransparency=1,Position=d(ds=="Left"and 0 or.5,ds=="Left"and 0 or aa.ColumnGap/2,0,0),Size=d(.5,-aa.ColumnGap/2,0,0),AutomaticSize=Enum.AutomaticSize.Y},dq)
a("UIListLayout",{Padding=aq(0,aa.ColumnGap),SortOrder=Enum.SortOrder.LayoutOrder},dt)
return dt end
dl,dm=dr"Left",dr"Right"
da.Columns,da.Left,da.Right=dq,dl,dm
if i.Phone then
i.ArrangeColumns(da)end
da.Page,da.Scroller=dj,dk
dk:GetPropertyChangedSignal"CanvasPosition":Connect(function()
if os.clock()<dn or#da.Sections==0 then
return end
local ds,dt=dk.AbsolutePosition.Y,n.Scale
local du=da.Sections[1]
local dv=du.Box.Card.AbsolutePosition.Y
for dw,dx in ipairs(da.Sections)do
local dy=if dx==da.Sections[1]then dv else dx.Box.Card.AbsolutePosition.Y
if(dy-ds)/dt<=48 and dy>=dv then
du,dv=dx,dy end end
O(da,du,false)end)end)
c9.Attach=function()
dj.Parent=l end
local function dp(dq)
local dr=dq.Box.Card.AbsolutePosition.Y-dk.AbsolutePosition.Y+dk.CanvasPosition.Y-2*n.Scale
local ds=ad(0,dk.AbsoluteCanvasSize.Y-dk.AbsoluteSize.Y)
dn=os.clock()+g.Move.Time+.05
ac(dk,g.Move,{CanvasPosition=ab(0,af(dr,0,ds))})end
function da:_reveal(dq,dr)
if not dq or not dk then
return end
local ds,dt=dq.AbsolutePosition.Y-dk.AbsolutePosition.Y,dk.AbsoluteSize.Y
local du=ad(0,dk.AbsoluteCanvasSize.Y-dt)
if ds<0 or ds+dq.AbsoluteSize.Y>dt then
ac(dk,g.Move,{CanvasPosition=ab(0,af(dk.CanvasPosition.Y+ds-dt*.3,0,du))})end
if not dr then
return end
local dv=a("Frame",{Name="Mark",BackgroundTransparency=1,Position=b(-6,-3),Size=d(1,12,1,6),ZIndex=9},dq)
al(dv,8)
local dw=f(a("UIStroke",{Thickness=1.5,Transparency=1},dv),{Color="Accent"})
ac(dw,g.Enter,{Transparency=.1})
at(1.2,function()
ac(dw,g.Move,{Transparency=1})end)
at(1.2+g.Move.Time,function()
dv:Destroy()end)end
function da:Show()
if p then
return end
i:ClosePopup()
i:HideTooltip()
if j.ActiveTab==da then
if#da.Sections>0 and not i.Phone then
da.Open=not da.Open
if da.Open then
K(da)else
L(da)end
H(true)end
return end
local dq=j.ActiveTab
az.Release()
if dq and dq.Host.Built then
dq.Tall=aa.PageHeaderHeight+dq.Scroller.AbsoluteCanvasSize.Y/n.Scale+10 end
c9.Scope.hidden=false
c9:Build()
cV(c9.Scope)
c9:CatchUp()
j.ActiveTab=da
ar"Tab"
for dr,ds in ipairs(j.Tabs)do
if ds~=da and ds.Open then
ds.Open=false
L(ds)end end
if dq then
dq.Host.Scope.hidden=true end
dj.Visible=true
N(dq and dq.Host.Built and dq or nil,da,dq and table.find(j.Tabs,da)<table.find(j.Tabs,dq)and-1 or 1)
if#da.Sections>0 and not i.Phone then
da.Open=true
K(da)end
H(true)
if dq then
I(dq)end
I(da)end
dd.MouseEnter:Connect(function()
if j.ActiveTab~=da and not p then
ac(de,g.Hover,{BackgroundTransparency=.94})
ac(da.Label,g.Hover,{TextColor3=e.TextPrimary})end end)
dd.MouseLeave:Connect(function()
if p and p.tab==da then
return end
ac(de,g.Leave,{BackgroundTransparency=1})
if j.ActiveTab~=da then
ac(da.Label,g.Leave,{TextColor3=e.TextSecondary})end
v:SetPressed(false)end)
dd.MouseButton1Down:Connect(function()
if j.ActiveTab==da and not p then
v:SetPressed(true)end
c9:Build()end)
dd.MouseButton1Up:Connect(function()
v:SetPressed(false)end)
dd.MouseButton1Click:Connect(function()
if da.SuppressClick then
da.SuppressClick=false
return end
da:Show()end)
dd.InputBegan:Connect(function(dq)
if not aK(dq)or p then
return end
da.SuppressClick=false
local dr,ds=dq.UserInputType==Enum.UserInputType.Touch,dq.Position
local dt,du,dv=false,false,nil
local function dw()
if p or du or h.Unloaded or#j.Tabs<2 then
return end
dt,da.SuppressClick=true,true
U(da)end
if dr then
dv=at(aa.DragHold,dw)end
aR(dq,function(dx)
local dy=dx-ds
if not dt and not du and dy.Magnitude>=aa.DragSlop then
if dr then
du=true else
dw()end end
if not dt or not p or p.releasing then
return end
p.dx,p.dy=dy.X/n.Scale,dy.Y/n.Scale
ak.Wake(T)end,function(dx,dy)
if dv then
pcall(task.cancel,dv)end
if not dt or not p then
return end
local dz=p.slot==p.slot0 and os.clock()-p.began<.25
V(dz,dx,dy)
if dz and not dy then
da:Show()end end)end)
local function dq(dr)
local ds=a("TextButton",{Name="Sub_"..dr.Name,Text="",AutoButtonColor=false,BackgroundTransparency=1,Position=b(0,aa.DrawerPadTop+(dr.Index-1)*aa.SubHeight),Size=d(1,0,0,aa.SubHeight),ZIndex=11},di)
dr.Label=f(ao(ds,{Name="Label",Text=dr.Title,FontFace=av,TextSize=13,TextTransparency=da.Open and 0 or 1,Position=b(aa.SubLabelX,0),Size=d(1,-(aa.SubLabelX+8),1,0),ZIndex=12}),{TextColor3=function()
return da.ActiveSection==dr and e.TextPrimary or e.TextMuted end})
ds.MouseEnter:Connect(function()
if da.ActiveSection~=dr then
ac(dr.Label,g.Hover,{TextColor3=e.TextSecondary})end end)
ds.MouseLeave:Connect(function()
if da.ActiveSection~=dr then
ac(dr.Label,g.Leave,{TextColor3=e.TextMuted})end end)
ds.MouseButton1Click:Connect(function()
O(da,dr,false)
dp(dr)end)end
local function dr()
local ds=a("Frame",{Name="Bead",BackgroundTransparency=1,Position=b(aa.SubLabelX-12,0),Size=d(1,12-aa.SubLabelX,0,aa.BeadHeight),ZIndex=11},di)
local dt=bb(ds,8,11)
f(dt,{BackgroundTransparency=function()
return da.Open and r()or 1 end})
return ds,dt end
function da.BuildDrawer()
if da.Bead then
return end
local ds,dt=dr()
da.BeadBody=dt
da.Bead=bl(ds,da.BeadBody,bJ.Bead)
for du,dv in ipairs(da.Sections)do
dq(dv)end
if da.ActiveSection then
da.Bead:SetTarget(B(da.ActiveSection.Index))
da.Bead:Snap()end end
local function ds(dt,du)
local dv=#da.Sections+1
local dw={Name=dt,Title=dt,Index=dv,Box=du}
ai(da.Sections,dw)
if dv==1 then
da.Chevron.Visible=not i.Phone end
if not da.ActiveSection then
da.ActiveSection=dw end
if da.Bead then
dq(dw)end
if j.ActiveTab==da and not da.Open and not i.Phone then
da.Open=true
da.BuildDrawer()
da.Fold(true)
da.BeadBody.BackgroundTransparency=r()
for dx,dy in ipairs(da.Sections)do
dy.Label.TextTransparency=0 end end
if i.Shape~="up"then
H(false)end
return dw end
local function dt()
da.CardOrder+=1
return da.CardOrder end
function da:AddLeftGroupbox(du,dv,dw,dx,dy)
local dz=cl(i,c9,function()
return dl end,du,dv,dt(),dw,dx,dy)
ds(du,dz)
return dz end
function da:AddRightGroupbox(du,dv,dw,dx,dy)
local dz=cl(i,c9,function()
return dm end,du,dv,dt(),dw,dx,dy)
ds(du,dz)
return dz end
local function du(dv,dw)
local dx=cL(i,c9,dv,dt())
local dy=ds(dw or"Tabbox",dx)
local dz=dx.AddTab
function dx:AddTab(dA)
local dB=dz(dx,dA)
if not dw then
local dC={}
for dD,dE in ipairs(dx.Tabs)do
ai(dC,dE.Name)end
dy.Title=table.concat(dC," / ")
if dy.Label then
dy.Label.Text=dy.Title end end
return dB end
return dx end
function da:AddLeftTabbox(dv)
return du(function()
return dl end,dv)end
function da:AddRightTabbox(dv)
return du(function()
return dm end,dv)end
local dv,dw
local function dx(dy)
local function dz()
return if dv.IsNormal then a9()else e.Warning end
if not dw then
if dy.Visible==false then
return end
local dA=a("Frame",{Name="WarningBox",Size=d(1,0,0,0),AutomaticSize=Enum.AutomaticSize.Y,LayoutOrder=1,Visible=false},dk)
f(bS(dA,aa.CardRadius),{Color=dz,Transparency=function()
return.6 end})
local dB=a("Frame",{BackgroundTransparency=1,Size=d(1,0,0,0),AutomaticSize=Enum.AutomaticSize.Y},dA)
a("UIPadding",{PaddingTop=aq(0,11),PaddingBottom=aq(0,12),PaddingLeft=aq(0,52),PaddingRight=aq(0,14)},dB)
bd(dB,2)
local dC=f(a("Frame",{Name="Tile",BackgroundTransparency=.8,BorderSizePixel=0,Position=b(12,12),Size=b(28,28),ZIndex=3},dA),{BackgroundColor3=dz})
al(dC,8)
dw={Box=dA,Tile=dC}
dw.Title=f(ao(dB,{TextSize=14,Size=d(1,0,0,18),LayoutOrder=1}),{TextColor3="TextPrimary"})
dw.Text=f(ao(dB,{FontFace=av,TextSize=13,RichText=true,TextWrapped=true,TextTruncate=Enum.TextTruncate.None,TextYAlignment=Enum.TextYAlignment.Top,Size=d(1,0,0,0),AutomaticSize=Enum.AutomaticSize.Y,LayoutOrder=2}),{TextColor3="TextSecondary"})end
local dA=if dy.IsNormal then"info"else"triangle-alert"
if dw.Name~=dA then
dw.Name=dA
if dw.Sign then
dw.Sign:Destroy()end
dw.Sign=aM(dw.Tile,dA,nil,17,4)
if dw.Sign then
dw.Sign.Position=ag(.5,.5)
f(dw.Sign,{ImageColor3=dz})else
dw.Sign=f(ao(dw.Tile,{Text=dy.IsNormal and"i"or"!",TextSize=15,TextXAlignment=an.Center,Size=ag(1,1),ZIndex=4}),{TextColor3=dz})end
dw.Tile.BackgroundColor3=dz()
dw.Box:FindFirstChildOfClass"UIStroke".Color=dz()end
dw.Box.Visible=dy.Visible~=false
dw.Title.Text=dy.Title or"Notice"
dw.Text.Text=dy.Text or""end
function da:UpdateWarningBox(dy)
local dz=dv~=nil
dv=bL(dv or{},dy)
dv.Visible=(dy or{}).Visible
if c9.Built then
dx(dv)elseif not dz then
c9:Mount(function()
dx(dv)end)end end
function da:SelectSection(dy)
for dz,dA in ipairs(da.Sections)do
if dA.Name==dy then
c9:Build()
O(da,dA,false)
dp(dA)
return end end end
da.Mover=C(da)
ai(j.Tabs,da)
X()
if not j.ActiveTab then
j.ActiveTab=da
c9.Scope.hidden=false
c9:Schedule()
s.Visible=i.Shape~="up"end
if i.Shape=="up"then
i.DressTab(da)end
H(false)
I(da,true)
return da end
function i.DressTab(Y)
local Z=i.Shape=="up"
local _,c9=Y.Button:FindFirstChild"Icon",Y.Label
Y.Button.Size=Z and ag(1,1)or d(1,0,0,aa.TabHeight)
if _ then
_.Position=Z and d(.5,0,0,18)or d(0,aa.RailX,.5,0)end
a7[c9],c9.TextSize=nil,Z and 11 or 14
if not Z then
aU(c9)end
c9.TextXAlignment=Z and an.Center or an.Left
c9.Position=Z and b(1,34)or b(aa.IconX+aa.IconSize+12,0)
c9.Size=Z and d(1,-2,0,15)or d(1,-(aa.IconX+aa.IconSize+12+20),1,0)
if not Z then
Y.Entry.AnchorPoint=ab(.5,0)end end
function i.ArrangeColumns(Y)
local Z=Y.Columns
if not Z then
return end
local _,c9=i.Shape=="up",Z:FindFirstChildOfClass"UIListLayout"
if _ and not c9 then
a("UIListLayout",{Padding=aq(0,aa.ColumnGap),SortOrder=Enum.SortOrder.LayoutOrder},Z)elseif c9 and not _ then
c9:Destroy()end
for da,db in ipairs{"Left","Right"}do
local dc=Z[db]
dc.LayoutOrder=da
dc.Size=_ and ag(1,0)or d(.5,-aa.ColumnGap/2,0,0)
dc.Position=_ and d()or d(da==1 and 0 or.5,da==1 and 0 or aa.ColumnGap/2,0,0)end end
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
local Z,_,c9={},{},{}
for da,db in ipairs(j.Tabs)do
Z[db.Name]=db end
for da,db in ipairs(Y)do
local dc=Z[db]
if dc and not c9[dc]then
ai(_,dc)
c9[dc]=true end end
for da,db in ipairs(j.Tabs)do
if not c9[db]then
ai(_,db)end end
j.Tabs=_
H(true)end end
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
local I=a("Frame",{Name="Body",BackgroundColor3=ap(1,1,1),BorderSizePixel=0,Size=ag(1,1),ZIndex=2},G)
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
local S=a("Frame",{Name="Signal",BackgroundTransparency=1,AnchorPoint=ab(.5,.5),Size=b(11,11),ZIndex=5},R)
local T={}
for U=0,2 do
for V=0,U do
T[#T+1]={Column=U,Frame=a("Frame",{BorderSizePixel=0,Position=b(U*4,8-V*4),Size=b(3,3),ZIndex=5},S)}end end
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
local T=f(a("ImageLabel",{Name="Icon",BackgroundTransparency=1,AnchorPoint=ab(.5,.5),Size=b(18,18),ScaleType=Enum.ScaleType.Fit,ZIndex=6},R),{ImageColor3=aC})
local U=f(t(R,{Name="Letter",Text="",TextSize=14,AnchorPoint=ab(.5,.5),Size=b(24,20),TextXAlignment=an.Center,ZIndex=6}),{TextColor3=aC})
local V=a("Frame",{Name="Stats",BackgroundTransparency=1,AnchorPoint=ab(.5,.5),Position=ag(.5,.5),Size=ag(1,1),ZIndex=5},R)
local W,X=Q(V)
local Y=f(t(V,{Name="Ping",Text="--",TextSize=13,AnchorPoint=ab(.5,.5),Size=b(36,16),TextXAlignment=an.Center,TextTruncate=Enum.TextTruncate.None,ZIndex=5}),{TextColor3="TextPrimary"})
local Z=f(t(R,{Name="Label",Text=y,TextSize=14,AnchorPoint=ab(0,.5),Position=d(0,45,.5,0),Size=d(1,-116,0,20),Visible=false,ZIndex=5}),{TextColor3="TextPrimary"})
local _,c9
local function da()
_=aj(180,math.ceil(aE(y,14,Enum.Font.GothamBold)/aQ()*1.06)+4)
c9=45+_+14+11+8+34+8 end
da()
local db=a("Frame",{Name="Sliver",BackgroundTransparency=1,Position=ag(.5,.5),Visible=false,ZIndex=5},P)
local dc={}
local function dd(de,df,dg)
dc[de]={Frame=df,Scale=a("UIScale",{Scale=dg},df),Small=dg,On=false,Token=0}end
dd("Full",R,0)
dd("Stats",V,0)
dd("Tuck",db,0)
local function de(df,dg,dh,di)
local dj=dc[df]
if not dj or dg==dj.On then
return end
dj.On=dg
dj.Token+=1
local dk=dj.Token
if di or not G.Visible then
if dj.Tween then
dj.Tween:Cancel()end
dj.Scale.Scale,dj.Frame.Visible=dg and 1 or dj.Small,dg elseif not dg then
dj.Tween=ac(dj.Scale,g.Press,{Scale=dj.Small})
at(g.Press.Time,function()
if dk==dj.Token then
dj.Frame.Visible=false end end)else
at(dh and g.Press.Time or 0,function()
if dk~=dj.Token then
return end
dj.Frame.Visible=true
dj.Tween=ac(dj.Scale,g.Enter,{Scale=1})end)end end
local df={}
for dg=1,3 do
df[dg]=a("Frame",{AnchorPoint=ab(.5,.5),BorderSizePixel=0,Size=b(3,3),ZIndex=5},db)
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
J(U,"Text",c.Initial(di and di.Name or y))end end
local di
local function dj(dk)
local dl=au.Strength(au.Ping)
local dm=au.Ping and tostring(ae(au.Ping+.5))or"--"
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
local du,dv=af(dt.X,0,dk.X),af(dt.Y,0,dk.Y)
local dw={dv,dk.X-du,dk.Y-dv,du}
local dx=k
for dy=2,4 do
if dw[dy]<dw[dx]then
dx=dy end end
local dy=({du,dv,dk.X-du,dk.Y-dv})[dx]
return dp(dx)+dy,dw[dx],dx end
local function dt(du,dv)
local dw=dq()
return du+ae((dv-du)/dw+.5)*dw end
local function du(dv)
local dw,dx=dr(dv)
local dy=dn(dw)
local dz=z.Rest.Length/2+z.Rest.Join+12
local dA,dB=dz,dy-dz
if h.IsMobile then
if dw==l then
dB=aj(dB,dy*.56)end
if dw==n then
dA=ad(dA,dy*.44)end
if dw==m then
dA,dB=ad(dA,dy*.36),aj(dB,dy*.64)end end
if dA>dB then
dA,dB=dy/2,dy/2 end
return dv+af(dx,dA,dB)-dx end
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
local dE=af(dD/dy,0,1)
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
return aj(z.ListHead+dy+z.ListFoot,dk.Y-2*z.ListJoin-16)end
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
local dI=af(E.at.X,dG/2+6,ad(dG/2+6,dk.X-dG/2-6))
local dJ=af(E.at.Y,dH/2+6,ad(dH/2+6,dk.Y-dH/2-6))
dA[1],dA[2],dA[3],dA[4]=dI-dG/2,dJ-dH/2,dI+dG/2,dJ+dH/2
dC,dD=dF=="List"and z.ListRadius or z.Rest.Radius,0
return end
local dG,dH=dr(E.s)
if dF=="List"then
local dI=dG%2==1
local dJ,dK=dI and z.ListWidth or dx(),dI and dx()or z.ListWidth
local dL=dJ/2
local dM=dn(dG)
dH=af(dH,dL+z.ListJoin+4,ad(dL+z.ListJoin+4,dM-dL-z.ListJoin-4))
dA[1],dA[2],dA[3],dA[4]=dv(dG,dH-dL,dH+dL,dK+dl[dG])
dC,dD=z.ListRadius,z.ListJoin
return end
local dI=dF=="Tuck"and z.Tuck or z.Rest
local dJ,dK=dI.Depth,dI.Length
if dF=="Drag"then
dJ+=af((E.pull or 0)*.42,0,26)elseif dF=="Rest"then
dJ+=(E.near and 4 or 0)-(E.press and 3 or 0)end
dA[1],dA[2],dA[3],dA[4]=dw(E.s,dK,dJ)
local dL=aj(dH,dn(dG)-dH)
local dM=dF=="Drag"and af(1-dL/(dK*.55),0,1)or 0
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
local dL,dM=self.s-self.sGoal,dF and as.Grip or self.glide or as.Glide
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
dy[dO],dz[dO]=ak.Solve(dy[dO],dz[dO],dA[dO],dQ and not dN and as.Quick or as.Move,1,dJ)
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
dK.want=af(aj(dD+af(dX*.03,-5,16),dY-dR,dW),0,40)
if dD==0 then
dK.want=0 end
local dZ=ae(aj(dK.size,ad(0,dW))+.5)
dK.Place(J,dL,dM,dZ,ad(dN,0)-dS,ad(dO,0)-dT,aj(dP,dk.X)-dS,aj(dQ,dk.Y)-dT,dU)end
function E:Render()
local dK,dL,dM,dN=ae(dy[1]+.5),ae(dy[2]+.5),ae(dy[3]+.5),ae(dy[4]+.5)
dM,dN=ad(dM,dK+4),ad(dN,dL+4)
local dO=self.docked and self.mode~="Window"
local dP={dO and dL<=1,dO and dM>=dk.X-1,dO and dN>=dk.Y-1,dO and dK<=1}
local dQ=ae(aj(dB,(dM-dK)/2,(dN-dL)/2)+.5)
local dR=dQ+1
local dS,dT=dP[n]and-dR or dK,dP[k]and-dR or dL
local dU,dV=dP[l]and dk.X+dR or dM,dP[m]and dk.Y+dR or dN
J(G,"Position",b(dS,dT))
J(G,"Size",b(dU-dS,dV-dT))
J(K,"CornerRadius",aq(0,dQ))
J(L,"SliceScale",ad(dQ,1)/aa.SliceBaseRadius)
local dW=af(dQ*1.3,12,28)
J(H,"SliceScale",dW/aa.GlowRingInset)
J(H,"Size",d(1,dW*2,1,dW*2))
local dX,dY=(dP[n]and dR+dl[n]or 0),(dP[k]and dR+dl[k]or 0)
local dZ,d_=(dP[l]and dR+dl[l]or 0),(dP[m]and dR+dl[m]or 0)
J(P,"Position",b(dX,dY))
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
local dO={}
local function dP(dQ,dR,dS)
if dQ.Position==dR then
return end
if dS and G.Visible then
dO[dQ]=ac(dQ,g.Hover,{Position=dR})else
if dO[dQ]then
dO[dQ]:Cancel()end
dQ.Position=dR end end
local function dQ()
local dR=E.mode
local dS,dT,dU=dR=="List",dR=="Tuck",not E.docked
local dV=dr(E.s)
local dW=dU or dV%2==1
local dX=dR=="Drag"and not dU and E.corner
local dY=not dS and not dT and dR~="Window"
local dZ,d_=dc.Full.On,dc.Stats.On
local d0=dZ or dc.Tuck.On or dc.List~=nil and dc.List.On
if dT then
for d1,d2 in ipairs(df)do
J(d2,"Position",d(.5,dW and(d1-2)*7 or 0,.5,dW and 0 or(d1-2)*7))end elseif dY then
J(Z,"Visible",dU)
dh()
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
de("Stats",not dX,false,not dZ)end
de("Full",dY,d0)
de("Tuck",dT,d0)
de("List",dS,d0)
local d1=dT and(h.IsMobile and 34 or 6)or 0
J(dg,"Position",b(-d1,-d1))
J(dg,"Size",d(1,d1*2,1,d1*2))
J(dg,"Visible",not dS and dR~="Window")
au.CountFrames("pill",dS)end
E.Layout=dQ
local dR
local function dS()
dN(dL)
dL=at(z.TuckAfter,function()
if not h.Unloaded and E.mode=="Rest"and E.docked and not E.press and not E.near then
dR"Tuck"end end)end
dR=function(dT)
E.mode=dT
dQ()
dj(true)
if dT=="Rest"then
dS()end
if di and dT~="List"then
di.Watch(false)end
dK()end
E.SetMode=dR
local dT
local function dU(dV)
return ab(dV.X,dV.Y)-F.AbsolutePosition end
local function dV()
local dW=a("Frame",{Name="List",BackgroundTransparency=1,Visible=false,ZIndex=6},P)
local dX=a("TextButton",{Name="Head",Text="",AutoButtonColor=false,BackgroundTransparency=1,Size=d(1,0,0,z.ListHead),ZIndex=6},dW)
local dY=f(t(dX,{Text=y,TextSize=14,Position=b(18,2),Size=d(1,-52,1,0),ZIndex=7}),{TextColor3="TextPrimary"})
local dZ,d_=cF(dX,7)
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
local d5=d4(b(35,0),0,an.Left,"TextPrimary",bf)
local d6=d4(d(.5,14,0,0),.5,an.Center,"TextSecondary",av)
local d7=d4(d(1,-18,0,0),1,an.Right,"TextSecondary",av)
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
ec.Plate=f(a("Frame",{Position=b(9,1),Size=d(1,-18,1,-3),BorderSizePixel=0,BackgroundTransparency=1,ZIndex=6},ec.Button),{BackgroundColor3="LensTint"})
al(ec.Plate,9)
ec.Tile=bx(ec.Button,6,24,24,7)
ec.Tile.Position=d(0,27,.5,0)
ec.Open=bb(ec.Plate,9,6,true)
local ed=function()
return u.ActiveTab==eb and aC()or e.TextSecondary end
if eb.IconImage then
ec.Glyph=f(a("ImageLabel",{AnchorPoint=ab(.5,.5),Position=d(0,27,.5,0),Size=b(17,17),BackgroundTransparency=1,Image=eb.IconImage.Image,ImageRectOffset=eb.IconImage.ImageRectOffset,ImageRectSize=eb.IconImage.ImageRectSize,ScaleType=Enum.ScaleType.Fit,ZIndex=7},ec.Button),{ImageColor3=ed})else
ec.Mark=f(a("Frame",{AnchorPoint=ab(.5,.5),Position=d(0,27,.5,0),Size=b(22,22),BackgroundTransparency=.9,BorderSizePixel=0,ZIndex=6},ec.Button),{BackgroundColor3="LensTint"})
al(ec.Mark,7)
ec.Glyph=f(t(ec.Button,{Text=c.Initial(eb.Name),TextSize=12,AnchorPoint=ab(.5,.5),Position=d(0,27,.5,0),Size=b(20,20),TextXAlignment=an.Center,ZIndex=7}),{TextColor3=ed})end
ec.Label=f(t(ec.Button,{Text=eb.Name,FontFace=av,TextSize=h.IsMobile and 15 or 13,Position=b(47,0),Size=d(1,-63,1,0),ZIndex=7}),{FontFace=function()
return u.ActiveTab==eb and aw.Bold or aw.Medium end,TextColor3=function()
return u.ActiveTab==eb and e.TextPrimary or e.TextSecondary end})
function ec.Light(ee)
if ee then
ar"Hover"end
if u.ActiveTab==eb then
return end
ac(ec.Plate,ee and g.Hover or g.Leave,{BackgroundTransparency=ee and.92 or 1})end
ec.Button.MouseEnter:Connect(function()
if not dF then
ec.Light(true)end end)
ec.Button.MouseLeave:Connect(function()
if not dF then
ec.Light(false)end end)
function ec.Pick()
eb:Show()
h:Toggle(true)end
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
ec.Glyph[eb.IconImage and"ImageColor3"or"TextColor3"]=ed and aC()or e.TextSecondary end
d0.CanvasSize=b(0,#u.Tabs*z.ListRow)end
dX.InputBegan:Connect(function(ea)
dT(ea)end)
d1.InputBegan:Connect(function(ea)
dT(ea)end)
dX.MouseButton1Click:Connect(function()
if not E.carried then
h:Toggle(true)end end)
local ea
function d8.Point(eb)
local ec=eb+F.AbsolutePosition-d0.AbsolutePosition
local ed=ec.X>0 and ec.Y>0 and ec.X<d0.AbsoluteSize.X and ec.Y<d0.AbsoluteSize.Y
local ee=ed and u.Tabs[ae((ec.Y+d0.CanvasPosition.Y)/z.ListRow)+1]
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
if not aK(ed)and ed.UserInputType~=Enum.UserInputType.MouseButton2 or dF or E.mode~="List"then
return end
local ee=dU(ed.Position)
if ee.X<dA[1]or ee.X>dA[3]or ee.Y<dA[2]or ee.Y>dA[4]then
dR"Rest"end end)or nil end
return d8 end
function E.OpenList()
if E.mode=="List"or E.mode=="Window"or E.mode=="Hidden"then
return end
if not di then
di=dV()
dd("List",di.Frame,.94)end
di.Fill()
local dW=dr(E.s)
local dX=di.Frame
dX.Size=b(z.ListWidth,dx())
local dY=not E.docked or dW%2==1
dX.AnchorPoint=ab(if dW==n and E.docked then 1 elseif dY then.5 else 0,if dW==k and E.docked then 1 elseif dY and E.docked then 0 else.5)
dX.Position=ag(dX.AnchorPoint.X,dX.AnchorPoint.Y)
dN(dL)
E.near,dG=false,nil
ar"Open"
dR"List"
task.defer(function()
if E.mode=="List"then
di.Watch(true)end end)end
local function dW()
return ab((dy[1]+dy[3])/2,(dy[2]+dy[4])/2)end
local function dX()
local dY,dZ=dr(E.sGoal)
ay.Pill=if E.docked then string.format("%s:%.4f",o[dY],dZ/dn(dY))else string.format("Float:%.4f:%.4f",E.at.X/dk.X,E.at.Y/dk.Y)
bc()end
local dY={ab(1,0),ab(0,1),ab(-1,0),ab(0,-1)}
local function dZ(d_,d0)
E.docked,E.pull,E.sSpeed=d_,0,0
if d_ then
E.s,E.sGoal=d0,d0 end
ar(d_ and"Drop"or"Lift")
dR"Drag"end
local function d_(d0)
if E.docked then
local d1,d2,d3=ds(d0)
if d2-z.Rest.Depth/2>z.Pull then
E.at=d0-dF.grab
dZ(false)
return end
local d4=dt(d1-dF.lead,E.s)
local d5=dF.side~=d3
dF.side=d3
dH(function()
E.pull=ad(0,d2-z.Rest.Depth/2)
if not d5 then
E.s+=d4-E.sGoal end
E.sGoal=d4 end)else
if dF.side then
dH(function()
E.at=d0-dF.grab end)else
E.at=d0-dF.grab end
dF.side=dF.side or k
local d1,d2,d3=ds(d0)
if d2<z.Catch then
dF.lead,dF.side=0,d3
dZ(true,d1)
return end end
dK()end
local function d0(d1)
if E.docked then
dH(function()
E.pull=0 end)
local d2=dY[dr(E.s)]:Dot(d1)
local d3=du(E.s+af(d2*r,-520,520))
local d4=d3-E.s
E.glide=as.Glide
E.sSpeed,E.sGoal=0,d3
if d4*d2>0 then
local d5=af(ah(d2/d4),1/r,math.sqrt(as.Move))
E.glide,E.sSpeed=d5*d5,af(d2,-ah(d5*d4),ah(d5*d4))end
ar"Drop"else
local d2=d1*r
if d2.Magnitude>260 then
d2=d2.Unit*260 end
E.at+=d2
dE()
E.at=ab((dA[1]+dA[3])/2,(dA[2]+dA[4])/2)
for d3=1,4 do
dz[d3]=d3%2==1 and d1.X or d1.Y end
local d3={dA[2],dk.X-dA[3],dk.Y-dA[4],dA[1]}
local d4=k
for d5=2,4 do
if d3[d5]<d3[d4]then
d4=d5 end end
if d3[d4]<z.Magnet then
local d5=({E.at.X,E.at.Y,dk.X-E.at.X,dk.Y-E.at.Y})[d4]
dZ(true,du(dp(d4)+af(d5,1,dn(d4)-1)))end end
dX()
dQ()
dG=function()
if E.mode=="Drag"and not dF then
dR"Rest"end end
dK()end
dT=function(d1)
if dF or E.mode=="Window"or E.mode=="Hidden"then
return end
local d2=E.mode=="List"
if d1.UserInputType==Enum.UserInputType.MouseButton2 and not d2 then
return E.OpenList()end
if not aK(d1)then
return end
local d3=d1.UserInputType==Enum.UserInputType.Touch
local d4=dU(d1.Position)
dF={moved=false}
local d5=dF
E.press,E.carried=dF,false
E.sGoal,E.sSpeed=E.s,0
dK()
dN(dM)
if not d2 then
dM=at(q,function()
if dF~=d5 or d5.moved or h.Unloaded then
return end
E.OpenList()
d5.list=E.mode=="List"end)end
aR(d1,function(d6)
if dF~=d5 or E.mode=="Window"or E.mode=="Hidden"then
return end
local d7=dU(d6)
if d5.list then
d5.moved=d5.moved or(d7-d4).Magnitude>10
if d5.moved then
di.Point(d7)end
return end
if not d5.moved then
if(d7-d4).Magnitude<(d3 and 10 or aa.TapSlop)then
return end
d5.moved,E.carried=true,true
d5.grab,d5.lead=d4-dW(),dt((ds(d4)),E.s)-E.s
if d2 then
d5.grab,d5.lead=Vector2.zero,0 end
dR"Drag"end
d_(d7)end,function(d6,d7)
if dF~=d5 then
return end
dF,E.press=nil,nil
if h.Unloaded or E.mode=="Window"or E.mode=="Hidden"then
return end
if d5.list then
if not d7 then
di.LetGo()end elseif d5.moved then
d0(d6)else
dK()
if d7 and E.mode=="Drag"then
d0(Vector2.zero)elseif not d2 and not d7 then
h:Toggle(true)end end end)end
dg.InputBegan:Connect(dT)
dg.MouseEnter:Connect(function()
if aF:GetLastInputType()==Enum.UserInputType.Touch then
return end
E.near=true
if E.mode=="Tuck"then
dR"Rest"else
dK()end end)
dg.MouseLeave:Connect(function()
if not E.near then
return end
E.near=false
dK()
if E.mode=="Rest"then
dS()end end)
au.OnTick(function()
if G.Visible and E.mode~="Window"and E.mode~="Drag"then
dj()end end)
local d1={}
local function d2(d3,d4)
for d5,d6 in ipairs(d1)do
d6:Cancel()end
table.clear(d1)
for d5,d6 in ipairs{{I,"BackgroundTransparency",0},{M,"Transparency",bu()},{L,"ImageTransparency",.8},{H,"ImageTransparency",e.ShadowTransparency}}do
local d7=1-(1-d6[3])*d3
if d4 then
ai(d1,ac(d6[1],d4,{[d6[2]]=d7}))else
d6[1][d6[2]]=d7 end end end
local function d3()
dE()
for d4=1,4 do
dy[d4],dz[d4]=dA[d4],0 end
dB=dC
E:Render()end
local function d4()
dm()
local d5,d6,d7=tostring(ay.Pill):match"^(%a+):([%d%.]+):?([%d%.]*)$"
d6,d7=tonumber(d6),tonumber(d7)
if d5=="Float"and d6 and d7 then
E.docked,E.at=false,ab(af(d6,0,1)*dk.X,af(d7,0,1)*dk.Y)
E.s=dp(l)+dk.Y/2 else
local d8=table.find(o,d5)or l
local d9=table.find(o,d5)and d6 or(h.IsMobile and.38 or.46)
E.docked=true
E.s=du(dp(d8)+af(d9,.01,.99)*dn(d8))end
E.sGoal,E.sSpeed=E.s,0 end
function E:Cling(d5,d6)
dm()
local d7=d5==l and d6 or dk.Y-d6
self.docked=true
self.s=du(dp(d5)+af(d7,1,dk.Y-1))
self.sGoal,self.sSpeed=self.s,0
dX()end
function E:Pour(d5)
dm()
da()
self.opening=nil
if self.mode=="Hidden"then
self.mode="Window"
dQ()
d3()
d2(0)
G.Visible=true end
d2(1,g.Press)
at(g.Press.Time,d5)end
function E:Shrink()
d2(1)
dR"Drag"
dG=function()
if self.mode=="Drag"and not dF then
dR"Rest"end end end
function E:Grow(d5)
dm()
dR"Window"
dE()
local d6=dA[3]-dA[1]
self.opening=function(d7,d8,d9)
if d9-d7<d6*.8 then
return end
self.opening=nil
d5()
d2(0,g.Hover)
local ea=B
at(g.Hover.Time,function()
if ea~=B or self.mode~="Window"then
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
function E:Beside(d5,d6)
return dr(self.sGoal)==d5 and dA[4]>dk.Y-d6 end
function E:Retitle()
Z.Text=y
if di then
di.Title.Text=y end
da()
if self.mode~="Hidden"then
dQ()
dK()end end
function E:Refit()
local d5,d6=dr(self.sGoal)
local d7=d6/ad(1,dn(d5))
local d8,d9=self.at and self.at.X/dk.X,self.at and self.at.Y/dk.Y
dm()
self.s=du(dp(d5)+d7*dn(d5))
self.sGoal,self.sSpeed=self.s,0
if self.at then
self.at=ab(d8*dk.X,d9*dk.Y)end
if self.mode=="List"then
dR"Rest"end
if self.mode~="Hidden"then
d3()end end
h:OnUnload(function()
dN(dL)
dN(dM)
if di then
di.Watch(false)end
F:Destroy()end)
s.ScreenGui:GetPropertyChangedSignal"DisplayOrder":Connect(function()
F.DisplayOrder=s.ScreenGui.DisplayOrder+1 end)
b5(F)
d4()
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
local function G(H)
local I=s:FitScale()
w.Scale=I*H
if H<1 then
ac(w,g.Enter,{Scale=I})end end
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
h.Toggled=false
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
ai(w,{Name=C,Path=z,Rank=G*10+A,Index=#w,Go=B})end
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
bj(w,12,40)
n:PlacePopup(w,o,8,v)
local x=aM(w,"search",nil,15,3)
if x then
x.Position=b(22,j/2)
f(x,{ImageColor3="TextMuted"})end
f(a("Frame",{Position=b(10,j),Size=d(1,-20,0,1),BackgroundTransparency=.82,BorderSizePixel=0,ZIndex=3},w),{BackgroundColor3="Rim"})
local y=f(a("TextBox",{Name="Search",BackgroundTransparency=1,Position=b(38,0),Size=d(1,-50,0,j),Text="",PlaceholderText="Search the menu",TextSize=14,TextXAlignment=an.Left,ClearTextOnFocus=false,ZIndex=3},w),{TextColor3="TextPrimary",PlaceholderColor3="TextMuted",FontFace=a1.Medium.FontFace})
aU(y)
local z=a("ScrollingFrame",{Name="Results",BackgroundTransparency=1,BorderSizePixel=0,Position=b(0,j+5),Size=d(1,0,1,-j-9),CanvasSize=d(),ScrollBarThickness=2,ScrollingDirection=Enum.ScrollingDirection.Y,ZIndex=2},w)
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
G={Button=a("TextButton",{Name="Result",Text="",AutoButtonColor=false,BackgroundTransparency=1,Position=b(6,(F-1)*k),Size=d(1,-12,0,k),ZIndex=3},z)}
local H=f(a("Frame",{Size=d(1,0,1,-2),BackgroundTransparency=1,BorderSizePixel=0,ZIndex=2},G.Button),{BackgroundColor3="LensTint"})
al(H,8)
G.Name=f(ao(G.Button,{FontFace=av,TextSize=13,Position=b(10,4),Size=b(i-34,16),ZIndex=4}),{TextColor3="TextPrimary"})
G.Path=f(ao(G.Button,{FontFace=av,TextSize=11,Position=b(10,20),Size=b(i-34,14),ZIndex=4}),{TextColor3="TextMuted"})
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
local s=a("Frame",{Name="Dialog",Size=b(i,0),ClipsDescendants=true})
bj(s,14,40)
f(ao(s,{Name="Title",Text=tostring(m.Title or"Are you sure?"),TextSize=15,Position=b(j,j),Size=b(i-j*2,20),ZIndex=3}),{TextColor3="TextPrimary"})
f(ao(s,{Name="Description",Text=o,FontFace=av,TextSize=13,RichText=true,TextWrapped=true,TextTruncate=Enum.TextTruncate.None,TextYAlignment=Enum.TextYAlignment.Top,Position=b(j,j+26),Size=b(i-j*2,q),ZIndex=3}),{TextColor3="TextSecondary"})
local t=n
if t then
k:PlacePopup(s,t,8,r)else
local u=k.Holder.Size
s.Position=b(ae((u.X.Offset-i)/2),ae(ad(8,(u.Y.Offset-r)/2)))
t=a("Frame",{Name="Middle",BackgroundTransparency=1,AnchorPoint=ab(.5,.5),Position=d(.5,0,0,s.Position.Y.Offset+r/2),Size=b(80,2)},k.Holder)end
local u={}
local v=m.Buttons or{{Text="Cancel"},{Text="OK",Func=m.Func,Primary=true}}
local w=(i-j*2-8*(#v-1))/ad(1,#v)
for x,y in ipairs(v)do
if typeof(y)=="string"then
y={Text=y}end
local z=y.Risky and"Danger"or y.Primary and"Accent"or"LensTint"
local A=(y.Risky or y.Primary)and.1 or.84
local B=f(a("TextButton",{Name="Answer",Text=tostring(y.Text or y[1]or"OK"),AutoButtonColor=false,BorderSizePixel=0,BackgroundTransparency=A,TextSize=13,TextTruncate=Enum.TextTruncate.AtEnd,Position=b(j+(x-1)*(w+8),r-j-32),Size=b(w,32),ZIndex=3},s),{BackgroundColor3=z,FontFace=a1.Bold.FontFace,TextColor3=function()
return if z=="Accent"then aC()elseif z=="Danger"then(c.Luminance(e.Danger)>.45 and e.Ink or ap(1,1,1))else e.TextPrimary end})
al(B,9)
aU(B)
B.MouseEnter:Connect(function()
ac(B,g.Hover,{BackgroundTransparency=A-.08})end)
B.MouseLeave:Connect(function()
ac(B,g.Leave,{BackgroundTransparency=A})end)
B.MouseButton1Click:Connect(function()
ar"Press"
if m.AutoDismiss~=false then
u:Dismiss()end
h:SafeCallback(y.Func or y.Callback,u)end)end
local x=g.Pour(k,s,t,i,r,true)
local y=a("TextButton",{Name="Shade",Text="",AutoButtonColor=false,BackgroundColor3=ap(),BackgroundTransparency=1,BorderSizePixel=0,Size=ag(1,1),ZIndex=0},x.Shell)
al(y,h.CornerRadius)
ac(y,g.Enter,{BackgroundTransparency=.55})
y.MouseButton1Click:Connect(function()
if m.Dismissable~=false then
u:Dismiss()end end)
local z=true
function u:Dismiss()
if z then
k:ClosePopup()end end
ar(m.Risky and"Warning"or"Ask")
k:OpenPopup(x.Shell,function()
z=false
if t~=n then
at(g.Move.Time,function()
t:Destroy()end)end
ac(y,g.Exit,{BackgroundTransparency=1})
x.Close()end,m.Dismissable==false)
return u end
function l:AddDialog(m,n)
local o=typeof(m)=="table"and m or n or{}
if o.FooterButtons then
local p={}
for q,r in pairs(o.FooterButtons)do
ai(p,{Text=r.Title or q,Order=r.Order or 0,Risky=r.Variant=="Destructive",Primary=(r.Variant or"Primary")=="Primary",Func=r.Callback})end
table.sort(p,function(q,r)
return if q.Order==r.Order then tostring(q.Text)<tostring(r.Text)else q.Order<r.Order end)
o=bL(o,{Buttons=p,Dismissable=o.OutsideClickDismiss})end
if not h.Toggled then
h:Toggle(true)end
return k:Ask(o)end end end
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
bq()
b4()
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
A[B+1]=ColorSequenceKeypoint.new(C,c.Sample(z.a.Stops,C):Lerp(c.Sample(z.b.Stops,C),x))end
c.Painted[y]={Sequence=ColorSequence.new(A),Color=z.b.Color,Stops=z.b.Stops,Angle=z.a.Angle+(z.b.Angle-z.a.Angle)*x}end
bq(true,not(p and p.Holder.Visible),v and v())end)else
n()end
if p then
p:OnThemeChanged()
if o.OnThemeChanged then
task.spawn(o.OnThemeChanged,self.Theme)end end end
function h:_mayRestyle()
return not c.Current.mine or self.PlayerActed==true end
function h:SetTheme(i)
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
self:_showLook(k,cq)
c.Save()
return true end
function h:SetAccentGradient(i)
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
bq(true)
local m=self.Window and self.Window._W
if m and m.Customizing then
m.Customizing.Refresh()end end
function h:FactoryReset()
c5()
cf()
self.AccentGradient=nil
self:_showLook({base=c.START,paint={},set={}},cq)
c.Save()
return true end
local i={BackgroundColor="PaneMid",MainColor="PaneTop",AccentColor="AccentDeep",OutlineColor="Rim",FontColor="TextPrimary",RedColor="Danger",DarkColor="PaneBottom"}
function h:ApplyScheme(j)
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
l.Deep=m and l.PaneMid:Lerp(ap(),.62)or ap(1,1,1)
l.CardFill=j.CardFill or(m and.5 or.64)
l.Ink=(l.PaneBottom or e.PaneBottom):Lerp(ap(),m and.3 or.8)end
if j.PaneTransparency and not j.WindowClear then
l.WindowClear,l.PopupClear=aj(j.PaneTransparency*.5,.16),0 end
self:_showLook(k)
if self.PlayerActed then
c.Save()end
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
ai(self.UnloadSignals,j)end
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
table.clear(bK)
table.clear(b0)
table.clear(bh.Members)
table.clear(am.Bound)
table.clear(a7)
table.clear(ax.New)
table.clear(ax.Lists)end
((typeof(getgenv)=="function"and getgenv())or _G).Library=h
return h end
