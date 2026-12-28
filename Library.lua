-- Generated from src/ by tools/build.sh: edit src/, not this. To write a script with it, read API.md instead.
--[[
    FishyUI — liquid glass UI library by Fishy Studios
    Drop-in API replacement for deividcomsono/Obsidian

    Target : Roblox client, Luau, any executor. Also previews in Studio edit mode.
    Load   : loadstring(game:HttpGet("https://raw.githubusercontent.com/centvindisc-byte/FishyUI/main/Library.lua"))()
]]
local d,c,ag,ap,ab,aq,ad,ai,af,ae,ah,aj,an,as=UDim2.new,UDim2.fromOffset,UDim2.fromScale,UDim.new,Vector2.new,Color3.new,math.max,math.min,math.clamp,math.floor,math.abs,table.insert,Enum.TextXAlignment,task.delay
local function aH(i)
local j=game:GetService(i)
return typeof(cloneref)=="function"and cloneref(j)or j end
local bf=aH"GuiService"
local bF=aH"HttpService"
local aV=aH"Players"
local a6=aH"RunService"
local bY=aH"TextService"
local cq=aH"TweenService"
local aF=aH"UserInputService"
local bq=aH"Workspace"
local function aN(...)
local i,j={},{...}
for k=1,#j,2 do
aj(i,NumberSequenceKeypoint.new(j[k],j[k+1]))end
return NumberSequence.new(i)end
local bg=Font.fromEnum(Enum.Font.GothamBold)
local av=Font.new(bg.Family,Enum.FontWeight.Medium)
local bG=Font.fromEnum(Enum.Font.RobotoMono)
local aw={Bold=bg,Medium=av,Mono=bG,Room=1}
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
local aJ="FishyUI"
local bH=aJ.."/theme.txt"
local cr=.45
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
local n=af(m.position,0,1)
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
return ae(l[i]*100+.5)end
return({CardCorner=12,ButtonCorner=9,SwitchCorner=8,SliderHeight=20,Border=1,Weight=500,TextSize=100})[i]end
function b.Encode(i)
local j={"FISHY1","b"..i.base}
for k,l in ipairs(b.Parts)do
local m=i.paint[l.Key]
if m then
local n=string.format("p%d_%d_",l.Index,(m.angle or 90)%360)
for o,p in ipairs(m.stops)do
n..=p.color:ToHex():upper()..string.format("%02X",ae(p.position*100+.5))end
aj(j,n)end end
local k={}
for l,m in pairs(i.set)do
aj(k,"s"..b.Settings[l][3]..string.format("%d",ae(m+.5)))end
for l,m in pairs(i.tokens or{})do
if typeof(m)=="Color3"then
aj(k,"t"..l.."_"..m:ToHex():upper())else
aj(k,"n"..l.."_"..string.format("%d",ae(m*1000+.5)))end end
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
aj(s,{color=k(q:sub(u+1,u+6)),position=af(tonumber(q:sub(u+7,u+8),16)/100,0,1)})end
table.sort(s,function(t,u)
return t.position<u.position end)
j.paint[r.Key]={stops=s,angle=tonumber(p)%360}end elseif m=="s"then
local o,p=n:match"^(%l)(%d%d?%d?)$"
for q,r in pairs(b.Settings)do
if r[3]==o then
j.set[q]=af(tonumber(p),r[1],r[2])end end elseif m=="t"or m=="n"then
local o,p=n:match"^(%a+)_(%x+)$"
local q=o and e[o]
if m=="t"and typeof(q)=="Color3"and#p==6 then
j.tokens=j.tokens or{}
j.tokens[o]=k(p)elseif m=="n"and typeof(q)=="number"and tonumber(p)then
j.tokens=j.tokens or{}
j.tokens[o]=af(tonumber(p)/1000,0,1)end elseif m=="f"and b.Fonts[n]then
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
local function bZ()
if b.Painted.Window then
return b.Painted.Window.Sequence end
local i=e.LensTint
local j=aq(i.R*.6,i.G*.6,i.B*.6)
local k=if e.PaneMid.G<.5 then ai(e.PaneTransparency,.3)*.9 else 0
return ColorSequence.new{ColorSequenceKeypoint.new(.0,e.PaneTop:Lerp(j,k)),ColorSequenceKeypoint.new(.5,e.PaneMid:Lerp(j,k)),ColorSequenceKeypoint.new(1.0,e.PaneBottom:Lerp(j,k))}end
local function cT()
return ColorSequence.new{ColorSequenceKeypoint.new(.00,b.Current.paint.Edge and e.EdgeMid or aq(1,1,1)),ColorSequenceKeypoint.new(.40,e.EdgeMid),ColorSequenceKeypoint.new(1.00,e.EdgeLow)}end
local function cs()
local i=e.SheenTransparency
return aN(0,i,.55,i+(1-i)*.65,1,1)end
local ct={GlassEdge="rbxassetid://108437916503362",GlassGlow="rbxassetid://99623734860368",Spark="rbxassetid://86707188750389"}
local function a7(i,j)
return TweenInfo.new(i,Enum.EasingStyle[j],Enum.EasingDirection.Out)end
local h={Now=a7(0,"Quad"),Press=a7(.1,"Quad"),Hover=a7(.18,"Quart"),Leave=a7(.32,"Quart"),Enter=a7(.26,"Quint"),Exit=a7(.16,"Quad"),Move=a7(.4,"Quint")}
local f={ViewportFill=.94,MinWindow=ab(600,400),FooterHeight=28,ResizeGrip=18,HeaderButton=32,HeaderButtons=3,SliceBaseRadius=18,GlowRingInset=28,SidebarWidth=208,SidebarInset=12,BrandHeight=56,TabHeight=38,TabGap=4,TabRadius=10,IconX=12,IconSize=16,SubHeight=28,DrawerPadTop=2,DrawerPadBottom=6,BeadHeight=24,DragHold=.22,DragSlop=8,LiftScale=1.03,PageHeaderHeight=60,PagePadding=14,ColumnGap=12,CardPadding=12,CardRadius=12,ElementGap=8,RowHeight=30,Grip=72,TapSlop=6,PingGood=100,PingFair=200}
f.RailX=f.IconX+f.IconSize/2
f.SubLabelX=f.RailX+14
f.HeaderReserve=14+f.HeaderButtons*f.HeaderButton+14
local at={Quick=900,Move=420,Glide=150,Give=.9}
local bJ={TabLens={Height=f.TabHeight,MaxStretch=22,StretchPerSpeed=.045,Squash=5,PressX=4,PressY=2,FlareRest=.62,FlarePeak=.24},Bead={Height=f.BeadHeight,MaxStretch=9,StretchPerSpeed=.035,Squash=1,PressX=0,PressY=0},Slot={Height=f.TabHeight,MaxStretch=12,StretchPerSpeed=.04,Squash=3,PressX=0,PressY=0},ListLens={Height=28,MaxStretch=10,StretchPerSpeed=.03,Squash=3,PressX=0,PressY=0}}
local aa={LocalPlayer=aV.LocalPlayer,IsMobile=aF.TouchEnabled and not aF.KeyboardEnabled,ScreenGui=nil,Window=nil,KeybindFrame=nil,Toggled=false,Unloaded=false,Options={},Toggles={},Labels={},Buttons={},DependencyBoxes={},Signals={},UnloadSignals={},Icons={},Themes=aI,ThemeOrder=bI,Theme=b.DEFAULT_NAME,StartTheme=b.START,Language="en",FontFamily="Gotham",AccentGradient=nil,Registry={},ActivityLog={},ActivityListeners={},CornerRadius=14,DPIScale=1,NotifySide="Right",ShowCustomCursor=true,Cursor="Default",CursorStyles={"Default"},ForceCheckbox=false,ShowToggleFrameInKeybinds=true,ToggleKeybind=Enum.KeyCode.RightControl,Scheme={BackgroundColor=e.PaneMid,MainColor=e.PaneTop,AccentColor=e.AccentDeep,OutlineColor=e.PaneTop,FontColor=e.TextPrimary,RedColor=e.Danger,DarkColor=e.PaneBottom,WhiteColor=aq(1,1,1),Font=bg}}
local function a(i,j,k)
local l=Instance.new(i)
for m,n in pairs(j)do
l[m]=n end
if k then
l.Parent=k end
return l end
local function ac(i,j,k)
local l=cq:Create(i,j,k)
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
o.CornerRadius=ap(0,ae(j*am.Get(k,l)/l+.5))end
am.Corners[m]=n end
return am.Bind(a("UICorner",{},i),n)end
local function cu(i)
i.Thickness=am.Get("Border",1)end
function am.Border(i,j)
local k=a("UIStroke",{ApplyStrokeMode=Enum.ApplyStrokeMode.Border,Transparency=j},i)
am.Bound[k]=cu
if am.Get("Border",1)~=1 then
cu(k)end
return k end
local a8={}
local function aQ()
return am.Get("TextSize",100)/100 end
local function a0(i)
local j=i.TextSize
a8[i]=j
if aQ()~=1 then
i.TextSize=j*aQ()end
return i end
function am.Apply()
local i=aQ()
for j,k in pairs(a8)do
if j.Parent==nil then
a8[j]=nil else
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
local function cv(i)
for j,k in ipairs(i)do
local l=aa.Registry[k[1]]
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
local bh={}
local a1=nil
local bK={}
local bi={Members={}}
local b0={bi}
local function cU(i)
local j={hidden=i,stale=false,Members={}}
aj(b0,j)
return j end
local function cw(i)
local j=bK[i]or bi
j.Members[i],bK[i],bh[i],aa.Registry[i]=nil,nil,nil,nil end
setmetatable(aa.Registry,{__newindex=function(i,j,k)
rawset(i,j,k)
bi.Members[j]=k end})
local b1,b2=0,false
local function cV()
local i=aa.Registry
for j in pairs(i)do
if j.Parent==nil then
cw(j)end end
for j in pairs(am.Bound)do
if j.Parent==nil then
am.Bound[j]=nil end end
for j in pairs(a8)do
if j.Parent==nil then
a8[j]=nil end end end
local function g(i,j)
local k=aa.Registry[i]
local l=bh[i]
if not k then
k={}
rawset(aa.Registry,i,k)
bK[i]=a1
local m=a1 or bi
m.Members[i]=k
b1+=1
if b1>=1000 and not b2 then
b2=true
task.defer(function()
b2,b1=false,0
if not aa.Unloaded then
cV()end end)end end
if not l then
l={}
bh[i]=l end
for m,n in pairs(j)do
local o=b_(n)
k[m]=n
l[m]=o
i[m]=o end
return i end
local function cx(i,j,k)
if not k and i.Parent==nil then
return cw(i)end
local l=bh[i]
if not l then
l={}
bh[i]=l end
for m,n in pairs(j)do
local o=b_(n)
if l[m]~=o or not(k or m=="Rotation")then
l[m]=o
i[m]=o end end end
local function br(i,j,k)
for l,m in ipairs(b0)do
if m.hidden or(j and m~=bi)then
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
local function cW(i)
if not i.stale then
return end
i.stale=false
for j,k in pairs(i.Members)do
cx(j,k,false)end end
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
local function aW()
local i=b.Painted.Accent
return i and i.Sequence or ColorSequence.new(e.AccentDeep,e.Accent)end
local function cz()
local i=b.Painted.Toggles
return i and i.Sequence or aW()end
local function cX()
local i=b.Painted.Sliders
return i and i.Sequence or aW()end
local b3=ColorSequence.new(aq(1,1,1))
local function aR(i,j,k)
return{Color=function()
local l=b.Painted[i]
if l then
return l.Sequence end
return k and k()or b3 end,Rotation=function()
local l=b.Painted[i]
return l and l.Angle or j end}end
function aa:Log(i)
aj(self.ActivityLog,1,{time=os.date"%H:%M:%S",title=tostring(i)})
while#self.ActivityLog>20 do
table.remove(self.ActivityLog)end
for j,k in ipairs(self.ActivityListeners)do
self:SafeCallback(k)end end
local function b4()
local i=aa.Scheme
i.BackgroundColor=e.PaneMid
i.MainColor=e.PaneTop
i.AccentColor=e.AccentDeep
i.OutlineColor=e.PaneTop:Lerp(e.AccentDeep,.35)
i.FontColor=e.TextPrimary
i.DarkColor=e.PaneBottom end
local a9={Bold={FontFace=function()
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
g(m,a9[if n==bG then"Mono"elseif n==av then"Medium"else"Bold"])
if not l then
a0(m)end
m.Parent=j
return m end end
local function az(i,j,k)
local l=bY:GetTextSize(i,j,k,ab(4000,200)).X
return math.ceil(l*aQ()*aw.Room)end
local function b5(i,j,k)
return math.ceil(bY:GetTextSize(i,j*aQ(),Enum.Font.GothamMedium,ab(k/aw.Room,4000)).Y)end
local function b6(i,j)
local k={}
for l,m in pairs(i)do
k[l]=m end
for l,m in pairs(j or{})do
k[l]=m end
return k end
local bs,bt
local function aS()
if bs then
return bs end
local i=aa.ScreenGui
local j=i and i.Parent and i.AbsoluteSize
if j and j.X>0 then
bs=j
return j end
local k=bq.CurrentCamera
return k and k.ViewportSize or ab(1280,720)end
local function cA()
local i=aa.ScreenGui
if not(i and i.Parent)then
return bf:GetGuiInset().Y end
bt=bt or ad(0,-i.AbsolutePosition.Y)
return bt end
local function b7()
local i=bq.CurrentCamera
return i and i.ViewportSize or ab(1280,720)end
local function cB(i)
if typeof(i)=="number"then
return"rbxassetid://"..i end
if typeof(i)=="string"then
if i:match"^rbxasset"or i:match"^https?://"then
return i end
if tonumber(i)then
return"rbxassetid://"..i end
return aa.Icons[i]end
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
local bL
do
local i={LeftShift="LShift",RightShift="RShift",LeftControl="LCtrl",RightControl="RCtrl",LeftAlt="LAlt",RightAlt="RAlt",LeftSuper="LCmd",RightSuper="RCmd",Return="Enter",Backspace="Back",CapsLock="Caps",Escape="Esc",PageUp="PgUp",PageDown="PgDn",MB1="MB1",MB2="MB2",MB3="MB3",Zero="0",One="1",Two="2",Three="3",Four="4",Five="5",Six="6",Seven="7",Eight="8",Nine="9"}
function bL(j)
if not j or j==""or j=="None"then
return"None"end
return i[j]or j end end
local function aK(i)
return i.UserInputType==Enum.UserInputType.MouseButton1 or i.UserInputType==Enum.UserInputType.Touch end
local bM={}
local function aT(i,j,k)
local l=i.UserInputType==Enum.UserInputType.Touch
local m,n={os.clock()},{i.Position}
local o,p
local function q()
o:Disconnect()
p:Disconnect()
bM[q]=nil end
bM[q]=true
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
local function bN(i,j,k,l,m)
m=m or 0
i.InputBegan:Connect(function(n)
if not aK(n)then
return end
local o,p=0,0
local function q(r)
local s,t=i.AbsolutePosition,i.AbsoluteSize
local u=m*t.Y/ad(1,i.Size.Y.Offset)
return af((r.X-o-s.X-u)/ad(1,t.X-u*2),0,1),af((r.Y-p-s.Y-u)/ad(1,t.Y-u*2),0,1)end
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
local function cZ()
local i,j=pcall(function()
return aH"Stats".Network.ServerStatsItem["Data Ping"]:GetValue()end)
if i and typeof(j)=="number"and j>0 then
return j end
local k=aV.LocalPlayer
if k then
local l,m=pcall(k.GetNetworkPing,k)
if l and typeof(m)=="number"and m>0 then
return m*1000 end end
return nil end
local function b8(i)
local j={}
if a6:IsStudio()and not a6:IsRunning()then
aj(j,aH"StarterGui")else
if typeof(gethui)=="function"then
local k,l=pcall(gethui)
if k and typeof(l)=="Instance"then
aj(j,l)end end
aj(j,aH"CoreGui")
if aV.LocalPlayer then
aj(j,aV.LocalPlayer:WaitForChild"PlayerGui")end end
for k,l in ipairs(j)do
if pcall(function()
i.Parent=l end)and i.Parent==l then
return end end end
function aa:GiveSignal(i)
aj(self.Signals,i)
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
ak.pending[i]=true else
ak.active[i]=true end
if ak.connection then
return end
ak.connection=a6.RenderStepped:Connect(function(j)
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
local function bu(i,j,k,l,m)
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
g(i,{[j]=k})end end
local function bO(i,j,k,l)
local m=g(a("ImageLabel",{Name="GlassEdge",Size=ag(1,1),BackgroundTransparency=1,BorderSizePixel=0,Image=ct.GlassEdge,ScaleType=Enum.ScaleType.Slice,SliceCenter=Rect.new(50,50,78,78),SliceScale=ad(j,1)/f.SliceBaseRadius,ZIndex=l or 1},i),{ImageColor3=function()
return b.Current.paint.Edge and aq(1,1,1)or e.Rim end})
cC(m,"ImageTransparency",k)
g(a("UIGradient",{Rotation=104,Transparency=aN(0,0,.50,.30,1,.08)},m),{Color=cT})
return m end
local function bj(i,j,k,l)
local m=g(a("ImageLabel",{Name="Shadow",AnchorPoint=ab(.5,.5),Position=ag(.5,.5),Size=d(1,j*2,1,j*2),BackgroundTransparency=1,Image=ct.GlassGlow,ScaleType=Enum.ScaleType.Slice,SliceCenter=Rect.new(50,50,78,78),SliceScale=j/f.GlowRingInset,ZIndex=l or 0},i),{ImageColor3="Shadow"})
cC(m,"ImageTransparency",k)
return m end
local function c_(i,j,k,l)
local m=g(a("Frame",{Name="Specular",AnchorPoint=ab(.5,0),Position=d(.5,0,0,1),Size=d(1,-j,0,1),BackgroundColor3=aq(1,1,1),BorderSizePixel=0,ZIndex=l or 1},i),{BackgroundTransparency=function()
return 1-(1-k)*(1-e.Calm)end})
a("UIGradient",{Transparency=aN(0,1,.5,0,1,1)},m)
return m end
local function bP()
local i=e.PaneMid
return af((i.R*.3+i.G*.6+i.B*.1-.35)/.3,0,1)end
local function ba(i)
local j,k=b.Painted.Popups,b.Painted.Window
if j then
return b.Sample(j.Stops,i)end
local l=if k and#k.Stops>1 then.3 else 1
local m=e.LensTint
local n=(1-bP())*(.2+.8*af((ad(e.Rim.R,e.Rim.G,e.Rim.B)-.58)/.42,0,1))*(1-.7*e.Calm)
local o=aq(m.R*.54,m.G*.56,m.B*(.76-.2*e.Calm))
local p,q=e.PaneMid:Lerp(e.PaneTop,l):Lerp(o,.42*n),e.PaneMid:Lerp(o,.3*n)
local r=e.PaneMid:Lerp(e.PaneBottom,l):Lerp(o,.2*n):Lerp(e.AccentDeep,.08)
if i<.5 then
return p:Lerp(q,i*2)end
return q:Lerp(r,i*2-1)end
local function bQ()
return ColorSequence.new{ColorSequenceKeypoint.new(0,ba(0)),ColorSequenceKeypoint.new(.5,ba(.5)),ColorSequenceKeypoint.new(1,ba(1))}end
local function bb()
local i,j=ba(.5),e.Accent
for k=1,20 do
if b.Contrast(j,i)>=b.READABLE then
break end
j=j:Lerp(e.TextPrimary,.1)end
return j end
local function bv()
return ad(0,e.BorderTransparency-.12)end
local function b9(i,j,k,l)
i.BackgroundColor3=aq(1,1,1)
i.BorderSizePixel=0
g(i,{BackgroundTransparency=l and"WindowClear"or"PaneTransparency"})
local m=al(i,j)
local n=g(a("UIGradient",{Rotation=115},i),l and aR("Window",115,bZ)or aR("Popups",90,bQ))
if l then
g(n,{Transparency=function()
return aN(0,.05*(1-e.Calm),1,.08*(1-e.Calm))end})end
local o=g(am.Border(i),{Color="Rim",Transparency="BorderTransparency"})
a("UIGradient",{Rotation=110,Transparency=aN(0,0,.45,.72,1,.4)},o)
local p=c_(i,j*4,.35,k-1)
local q=bO(i,j,"EdgeTransparency",k)
return{Corner=m,Border=o,Specular=p,Edge=q}end
local function c0()
return 1-e.CardFill end
local function c1()
return b.Current.paint.Borders and.4 or.68+e.BorderTransparency*.3 end
local function cD(i)
return function()
return b.Painted[i]and aq(1,1,1)or e.Deep end end
local function cE()
return.5+.28*ad(bP(),e.Field.G)end
local function bw()
return if b.Current.paint.Borders then e.Rim else e.Rim:Lerp(e.LensTint,ad(bP(),.85))end
local function bk(i,j,k)
local l=b9(i,j,k)
g(i,{BackgroundTransparency="PopupClear"})
return l end
local a2,aX,bl,aL=1,2,3,4
local function bx(i,j)
local k={t=-1}
k.Clip=a("Frame",{Name="Join",BackgroundTransparency=1,ClipsDescendants=true,Visible=false,ZIndex=j},i)
k.Ring=a("Frame",{BackgroundTransparency=1,AnchorPoint=ab(.5,.5)},k.Clip)
local function l(m,n)
local o=a("Frame",{BackgroundTransparency=1,Position=c(n,n),Size=d(1,-n*2,1,-n*2),ZIndex=m},k.Ring)
a("UICorner",{CornerRadius=ap(.5,0)},o)
return a("UIStroke",{},o)end
k.GlassStroke,k.RimStroke=l(1,0),l(2,1)
g(k.RimStroke,{Color="Rim",Transparency=bv})
g(k.GlassStroke,{Color=function()
return ba(ad(0,k.t))end})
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
local B=ae(af((y+p/2)/ad(1,u),0,1)*20+.5)/20
if B~=k.t then
k.t=B
k.GlassStroke.Color=ba(B)end end
return k end
local function bR(i,j)
i.BorderSizePixel=0
g(i,{BackgroundColor3=cD"Cards",BackgroundTransparency=c0})
am.Corner(i,j,"CardCorner",12)
g(a("UIGradient",{},i),aR("Cards",90))
return g(am.Border(i),{Color="Rim",Transparency=c1})end
local function a3(i,j,k)
local function l()
return not k and b.Painted.Fields end
i.BorderSizePixel=0
g(i,{BackgroundColor3=function()
return l()and aq(1,1,1)or e.Field end,BackgroundTransparency=function()
if l()then
return.12 end
return ai(e.FieldTransparency,.5+.4*ad(bP(),e.Field.G))end})
am.Corner(i,j,"ButtonCorner",9)
local m=a("UIGradient",{Transparency=aN(0,0,1,.35),Rotation=90},i)
if not k then
g(m,aR("Fields",90))end
return g(am.Border(i,.78),{Color=bw})end
local function cF(i,j,k,l)
local m=aa.Registry[i].BackgroundTransparency
local function n()
local o=m()
return k.Disabled and o+(1-o)*.5 or o end
g(i,{BackgroundTransparency=n})
return function()
l.TextTransparency=k.Disabled and.5 or 0
i.BackgroundTransparency,j.Transparency=n(),k.Disabled and.9 or.78 end end
local function ca(i,j,k,l)
local m=a("Frame",{Name="Fill",BackgroundColor3=aq(1,1,1),BorderSizePixel=0,ZIndex=j},i)
g(a("UIGradient",{},m),{Color=k,Rotation=function()
local n=b.Painted[l]or b.Painted.Accent
return n and n.Angle or 0 end})
return m end
local function bS(i,j,k,l)
local m=g(a("Frame",{Name="Knob",AnchorPoint=ab(.5,.5),Size=c(j,j),BorderSizePixel=0,ZIndex=l},i),{BackgroundColor3=function()
return(b.Current.paint.Knobs or e.Knob.G>.5)and e.Knob or aq(1,1,1)end})
if k then
al(m,k)end
g(a("UIStroke",{Transparency=.65},m),{Color=function()
return b.Current.paint.Knobs and b.Luminance(e.Knob)<.2 and aq(1,1,1)or e.Ink end})
return m end
local function cb()
return b.Painted.Tabs and.25 or.62 end
local function aY(i,j,k,l,m)
local n=g(a("Frame",{Name="Lens",AnchorPoint=ab(.5,.5),Position=ag(.5,.5),Size=ag(1,1),BackgroundColor3=aq(1,1,1),BorderSizePixel=0,ZIndex=k},i),{BackgroundTransparency=cb})
al(n,j)
g(a("UIGradient",{Transparency=NumberSequence.new(0,m and 0 or.63)},n),aR("Tabs",0,aW))
if l then
g(a("UIStroke",{ApplyStrokeMode=Enum.ApplyStrokeMode.Border,Transparency=.6},n),{Color="Accent"})end
return n end
local function bm(i,j,k,l,m)
local n=a("Frame",{Name="Tile",AnchorPoint=ab(.5,.5),Size=c(k,l),BackgroundColor3=aq(1,1,1),BorderSizePixel=0,ZIndex=j},i)
al(n,m or 8)
g(a("UIGradient",{Rotation=45},n),{Color=aW})
return n end
local function c2(i,j)
local k=ad(i.AbsoluteSize.X,i.AbsoluteSize.Y)
local l=g(a("Frame",{Name="Pulse",AnchorPoint=ab(.5,.5),Position=ag(.5,.5),Size=c(0,0),BackgroundTransparency=.72,BorderSizePixel=0,ZIndex=j or 5},i),{BackgroundColor3="Accent"})
al(l,999)
ac(l,h.Move,{Size=c(k*1.3,k*1.3),BackgroundTransparency=1})
as(h.Move.Time,function()
l:Destroy()end)end
local function cc(i,j,k)
local l=a("TextButton",{Name=j,Text="",AutoButtonColor=false,BackgroundTransparency=1,AnchorPoint=ab(1,0),Position=d(1,k,0,13),Size=c(f.HeaderButton,f.HeaderButton),ZIndex=20},i)
local m
local function n(o)
if not m then
m=g(a("Frame",{Name="Plate",AnchorPoint=ab(.5,.5),Position=ag(.5,.5),Size=d(1,-6,0,24),BackgroundTransparency=1,BorderSizePixel=0,ZIndex=20},l),{BackgroundColor3="LensTint"})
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
local k=a("TextButton",{Name="Close",Text="",AutoButtonColor=false,BackgroundTransparency=1,AnchorPoint=ab(1,0),Position=d(1,-12,0,10),Size=c(18,18),ZIndex=30},i)
local l=g(a("Frame",{Size=ag(1,1),BackgroundTransparency=.9,BorderSizePixel=0,ZIndex=30},k),{BackgroundColor3="LensTint"})
al(l,6)
local m=g(a("Frame",{AnchorPoint=ab(.5,.5),Position=ag(.5,.5),Size=c(9,2),BorderSizePixel=0,ZIndex=31},k),{BackgroundColor3="TextSecondary"})
al(m,1)
k.MouseEnter:Connect(function()
ac(l,h.Hover,{BackgroundTransparency=.76})
ac(m,h.Hover,{Size=c(11,2),BackgroundColor3=e.TextPrimary})
ar"Hover"end)
k.MouseLeave:Connect(function()
ac(l,h.Leave,{BackgroundTransparency=.9})
ac(m,h.Leave,{Size=c(9,2),BackgroundColor3=e.TextSecondary})end)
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
local function cG(i,j)
local k=a("Frame",{Name="Chevron",AnchorPoint=ab(.5,.5),BackgroundTransparency=1,Size=c(10,10),ZIndex=j},i)
local l={}
for m,n in ipairs{45,-45}do
l[m]=a("Frame",{AnchorPoint=ab(.5,.5),Position=d(.5,0,.5,m==1 and-2 or 2),Size=c(6,1.5),Rotation=n,BorderSizePixel=0,ZIndex=j},k)
ax.Add(l[m])end
return k,l end
local function c4(i,j)
local k=a("Frame",{Name="Check",AnchorPoint=ab(.5,.5),Position=ag(.5,.5),BackgroundTransparency=1,Size=c(12,12),ZIndex=j},i)
local l=g(a("Frame",{AnchorPoint=ab(.5,.5),Position=c(2.9,7.3),Size=c(0,2),Rotation=45,BorderSizePixel=0,ZIndex=j},k),{BackgroundColor3=aC})
local m=g(a("Frame",{AnchorPoint=ab(.5,.5),Position=c(7.3,5.6),Size=c(0,2),Rotation=-50,BorderSizePixel=0,ZIndex=j},k),{BackgroundColor3=aC})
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
if i<=f.PingGood then
return 3 end
if i<=f.PingFair then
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
aj(au.Listeners,i)end
function au.Tell()
for i,j in ipairs(au.Listeners)do
aa:SafeCallback(j)end end
function au.Start()
if au.Running then
return end
au.Running=true
task.spawn(function()
local i=aV.LocalPlayer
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
if aa.Unloaded then
return end
i()
au.Timer=as(1,j)end
task.defer(j)end
local cd,a4={},nil
function au.CountFrames(i,j)
cd[i]=j or nil
if next(cd)==nil then
if a4 then
a4:Disconnect()end
a4=nil elseif not a4 then
local k,l,m=0,0,.25
a4=a6.Heartbeat:Connect(function(n)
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
table.clear(cd)
if a4 then
a4:Disconnect()end
a4=nil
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
local function c5()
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
local function c6()
ay.FontFamily,ay.Pill,ay.SoundEnabled,ay.SoundVolume,ay.TabOrder,ay.Folds="Gotham","",true,.6,{},{}
if typeof(delfile)=="function"and typeof(isfile)=="function"then
pcall(function()
if isfile(by)then
delfile(by)end
if isfile(bH)then
delfile(bH)end end)else
bc()end end
function aa:SetLanguage()
return true end
function aa:T(i)
return i=="factory_reset"and"Factory Reset"or i end
local bz={{Name="Gotham",Font=Enum.Font.Gotham,Weights={400,500,700,900}},{Name="Builder",Font=Enum.Font.BuilderSans},{Name="Roboto",Font=Enum.Font.Roboto},{Name="Nunito",Font=Enum.Font.Nunito,Label=11},{Name="Ubuntu",Font=Enum.Font.Ubuntu},{Name="Source",Font=Enum.Font.SourceSans,Label=12},{Name="Titillium",Font=Enum.Font.TitilliumWeb,Label=12},{Name="Josefin",Font=Enum.Font.JosefinSans,Label=11},{Name="Oswald",Font=Enum.Font.Oswald,Label=12},{Name="Merriweather",Font=Enum.Font.Merriweather,Room=1.08},{Name="Fredoka",Font=Enum.Font.FredokaOne,Weights={400}},{Name="Mono",Font=Enum.Font.RobotoMono,Room=1.12}}
for i,j in ipairs(bz)do
j.Family=Font.fromEnum(j.Font).Family
j.Weights=j.Weights or{400,700}
b.Fonts[j.Name]=j end
local ce={[100]="Thin",[200]="ExtraLight",[300]="Light",[400]="Regular",[500]="Medium",[600]="SemiBold",[700]="Bold",[800]="ExtraBold",[900]="Heavy"}
local function bA(i,j)
return Font.new(i.Family,Enum.FontWeight[ce[af(ae(j/100+.5),1,9)*100]])end
local function c7(i)
if i.Learned then
return true end
local j,k=pcall(function()
return bY:GetFamilyInfoAsync(i.Family)end)
if not j or typeof(k)~="table"or typeof(k.Faces)~="table"then
return false end
local l,m={},{}
for n,o in pairs(k.Faces)do
local p=typeof(o.Weight)=="EnumItem"and o.Weight.Value or tonumber(o.Weight)
if p and ce[p]and not l[p]then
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
aa.FontFamily=j.Name
if aw.Id==m then
return false end
aw.Id=m
aw.Bold,aw.Medium=bA(j,l),bA(j,k)
aw.Mono=if j.Name=="Mono"then aw.Bold else bG
aw.Room=(j.Room or 1)*(1+ad(0,l-700)/200*.08)
aa.Scheme.Font=aw.Bold
return true end
function aa:SetFontFamily(i)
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
local E=af(C/2,ai(C,i),j)
local F=l:ToLocal(aF:GetMouseLocation()).X
if F<x.X or F>y.X then
F=(x.X+y.X)/2 end
local G=E/2+ai(k*.8,(C-E)/2)
F=af(F,x.X+G,ad(x.X+G,y.X-G))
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
local M=bj(I,20,"ShadowTransparency",0)
M.AnchorPoint=Vector2.zero
local N=z and{bx(I,3),bx(I,3)}or{}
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
local _=af(if not W then Z*1.1-.25 elseif D then Z*1.1 else Z*1.25-.12,0,1)
if W then
_=D and _^.6 or _*_*(3-2*_)end
V[1]=F-E/2+(w[1]-F+E/2)*_
V[3]=F+E/2+(w[3]-F-E/2)*_
local aA=false
for aB=1,4 do
local aE=V[aB]-T[aB]
if ah(aE)>.12 or ah(U[aB])>3 then
T[aB],U[aB]=ak.Solve(T[aB],U[aB],V[aB],W and aB%2==0 and at.Move or at.Quick,1,Y)
aA=true else
T[aB],U[aB]=V[aB],0 end end
return aA and(W or ah(T[P]-A)>3)end
function X:Render()
local Y,Z=ae(T[1]+.5),ae(T[2]+.5)
local _,aA=ad(Y+2,ae(T[3]+.5)),ad(Z+1,ae(T[4]+.5))
local aB,aE=_-Y,aA-Z
local aG=ah((t and aA or Z)-A)
local aM=W and ai(28,aB*.34)*af(1.3-2*aE/p,0,1)or 0
local aO=ae(ai(ad(s,aM),aB/2,ad(aE,4))+.5)
local aP=z and ae(aO*af(1-aG/6,0,1)+.5)or 0
local aU=t and Z or Z-aP
O(m,"Position",c(Y+J,aU+K))
O(m,"Size",c(aB,aE+aP))
O(r,"CornerRadius",ap(0,aO))
local aZ=ae(af(1-ah(T[P]-A)/R,0,1)*18+.5)
O(L,"Position",c(0,w[2]-aU-B*aZ))
O(L,"Size",c(q and o or aB,S))
O(L,"Visible",aE>26)
O(M,"Position",c(Y-20+J,aU-20+K))
O(M,"Size",c(aB+40,aE+aP+40))
for a_,a5 in ipairs(N)do
local bd=if a_==2 then y.X-_ else Y-x.X
local be=ae(af(ai(bd,aE*.5,k*(1-aG/4)),0,k)+.5)
a5.Place(O,t and bl or a2,(a_==2)~=t,be,Y+J,Z+K,_+J,aA+K,t and 4000 or aE+aP)end
if not W and not X.gone and ah(T[P]-A)<=3 then
X.gone=true
task.defer(function()
H:Destroy()
if aa.Unloaded or not n.Parent or n:FindFirstChildOfClass"UIScale"then
return end
local a_=a("UIScale",{Scale=1.025},n)
ac(a_,h.Move,{Scale=1})
as(h.Move.Time,function()
a_:Destroy()end)end)end end
function X.Fit(Y)
if Y==S then
return end
S=Y
if t then
w[2]=w[4]-S else
w[4]=w[2]+S end
R=af(ah(w[P]-A),1,R)
ak.Wake(X)end
function X.Close()
W,m.Interactable=false,false
ak.Wake(X)end
X:Render()
ak.Wake(X)
return X end end
local aG,bB,aZ,bo,cH,cI,aA,cf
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
local z=g(a("ImageLabel",{Name="Cells",BackgroundTransparency=1,Image=t,ScaleType=Enum.ScaleType.Tile,TileSize=ag(1/v,1/w),Size=ag(1,1),ZIndex=x},u),{ImageColor3=function()
return e.PaneMid:Lerp(e.Deep,.72)end})
if y then
al(z,y)end end
function aZ()
if p==nil then
p=bB(j,i)end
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
local x=w and w.Stops[#w.Stops].color or e.Accent
if.2126*x.R+.7152*x.G+.0722*x.B>.85 then
return e.Ink:Lerp(e.AccentDeep,.25)end
return aq(1,1,1):Lerp(x,e.Calm)end
function cH()
return u"Toggles"end
function cI()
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
function cf(y,z,A,B)
local C=aZ()
local D=g(a(C and"ImageLabel"or"Frame",{Name="Pixels",AnchorPoint=ab(0,.5),Position=d(0,3,.5,0),Size=d(1,-6,0,m/2),BackgroundTransparency=C and 1 or 0,BorderSizePixel=0,ZIndex=z},y),{[C and"ImageColor3"or"BackgroundColor3"]=A})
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
H(L,"ImageTransparency",1-ae(ai(1,J)*N*40+.5)/40)end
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
aA.connection=a6.Heartbeat:Connect(function(J)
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
local cJ,bC,cg
do
cJ=aH"SoundService"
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
local x,y,z=ae(w[1]/1000*j),w[4]/1000*j,w[5]/1000*j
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
buffer.writei16(v,42+w*2,ae(x/q*23000*ai(1,(o-w)/100)))end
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
local t=a("Sound",{Name="FishyUI_"..p,SoundId=s or i,RollOffMaxDistance=0},cJ)
t:SetAttribute("Speed",s and 1 or r[4])
bC[p]=t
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
bc()end
function aa:SetSoundVolume(p)
self.SoundVolume=af(tonumber(p)or.6,0,1)
ay.SoundVolume=self.SoundVolume
bc()end
function aa:PlaySound(p)
ar(p)end
function cg()
aa.SoundEnabled=ay.SoundEnabled~=false
aa.SoundVolume=tonumber(ay.SoundVolume)or.6 end end
local aU,bU,aM,bV,cK,cL
do
local i="iVBORw0KGgoAAAANSUhEUgAAAhwAAAAwAgMAAAAnYUuLAAAADFBMVEX////////////////1pQ5zAAAABHRSTlMAWqr/q1J2EgAABHBJREFUeNrtmLFv20YUxn9HMaJkDWYBB1DaoNKgpV3UApmtC9A/oEMSoJ08ZCjQRf+AIyZTt6p7Bi0BAmXJkG4xdDCQAt1YFOhSDQLaIiqQgYNS0Qql63BHi6I9KJabGKgfIPL4ESS/e+97794JLu3SNrKrt9LRlS9PYu/Milp3zUgMFjKP4f7Hn69N7GCg9cKMKlqP8tiWPjqnDzr9fr/f7wc5uDM3Z08/+lqHBvr723kOE4NjzxS7xe5GE9daa60nOVhrezuGprmppVjkME+/SZ9sTmrxBt6gbgalHH70mfHQ3nfwa9lASn8erGLV2ZXrW+YJH38jrdwzp4P0uiIBCtG2AjAeGEigEMG2WsU6IWJgxNuaNJNNeBys0IFmAFAJvRFAIQZoKsALzS+LLYBmeC5xyVtXAexEyQ5AaQwwrANEkKxizgIY+gAMH74cb8SjEjz72BkdA7sKoB4sXAB3BBD7aaXwDVZQxD6IGIh3AHjdntU34uHe/OKDm34KlKcm2oedFwB15UgR6FKWR13h+ugSlF4Bi5w8ixKETWFHrq+Potwri26qDxvtuRd2AFpGKQmwHYATAS1wAkigosAGa2nbIXiRFf1ofX/MVG+q28fyaAM4b+BpALRIGtUIlX2mBYsAVFrU1eorkwZULY9G9Yw6tfIQMYyMT2flvTbChiS7nIiUglitp9My7PXsrIpvwWNHSCM1eSyP0giSOqDRD+4pFOAr0C6gQcgTbvjk7rVvAFgcStEJ7KzuB+vz+LTYfQzgPIPGEJO2Ng8k9KZmyr4CbekWuwbLyHBZT9vd4iwVfW/vDHEpp/KgHpzMAwlw5ZR3tHLXw0bVVpLGcFxdn8dPs/Yt61ArD1oK9AsjgL2y8cMuwP2lLjUk/vJNEZFNnGn5WB7tWfEMdb0ZVuziOccJ6AD7iHlHsg8iAWhJ2Df1fd+mpTDlfKtb7KUti21OnDl0grfnUZnY6uHE6UqzizephTwHbwJQC2HX8HgOhQn2sGJNu9BUJlBbr4K4QB+4Yxxq5WGmOJIgcIdjHwnuK4BXfpqnSNAlbFFdFYiVhzuEsb8uD3E7FeHi0MqjFIFJ3Egetmc9JwH39W3A8SGSCnASWDhAI8q/dGoDNG3DrLduXITWWst7Zu22TZjCCylMoKZIWw/Tt0VQUxQUhcj0HwwCzsOy/UcltJko8UJEki4QlRF4hkeYxajFeLZ5rnS90dlZrNaIf+wy03rArI0WEFcBGiM4ugPAkyzG2OtfTUyJuHH3++om/sj3hZmL/ZUecLmwLDEx0PoHk6WteLO+sGX8nZzC4wCT/848t6dYYlv6yJaITfvT0/YNHbOnSVb3Ddy9dmIvgWtqyqb9qcsfTwD4LYs+NSnwGhh7j3589IuBv/rwAeSwBMZ1gN8fvnx83pvKZW5k95DH9TqLASLa/IvidPh2mhvw0Z/8dd3W65/tbiuDAUj1bv93EPI9/u9waf9r62g9uQAHtNbJBTg4FyQslzwuKI8AYt7/4aLYv/Gcw74ZhNS5AAAAAElFTkSuQmCC"
local j=aJ.."/symbols2.png"
local k={"keyboard","check","triangle-alert","circle-x","bell","info","search","grip","chevron-down","chevron-up"}
aU,bU=27,10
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
t=bo(o,p or"")
s=t and aZ()end
if not s then
return nil end
return a("ImageLabel",{Name="Icon",BackgroundTransparency=1,Image=s,ImageRectOffset=t,ImageRectSize=ab(aG,aG),ScaleType=Enum.ScaleType.Fit,AnchorPoint=ab(.5,.5),Size=c(q,q),ZIndex=r},n)end
function bV(n,o,p)
local q=aM(n,"chevron-down",nil,15,o)
if not q then
local r,s=cG(n,o)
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
as(h.Press.Time,function()
w()
if v~=s then
return end
ac(q,h.Move,{Size=c(15,15)})end)end,q,{q},"ImageColor3"end
function cK(n,o)
local p=aM(n,"check",nil,14,o)
if not p then
local q,r=c4(n,o)
return r end
p.Position,p.ImageTransparency=ag(.5,.5),1
g(p,{ImageColor3=aC})
return function(q,r)
if r then
p.ImageTransparency=q and 0 or 1 else
ac(p,h.Hover,{ImageTransparency=q and 0 or 1})end end end
b.BAR_CELLS=aU
function b.Bar(n,o,p,q)
local r=m()
local s=a(r and"ImageLabel"or"Frame",{Name="Bar",BackgroundTransparency=1,BorderSizePixel=0,ZIndex=o},n)
if r then
s.Image,s.ImageRectOffset=r,ab(0,aG)end
g(s,{[r and"ImageColor3"or"BackgroundColor3"]=p})
return function(t,u,v,w,x)
q(s,"Visible",u>0)
q(s,"Position",c(0,t))
q(s,"Size",c(u*(w+2)/v-2,4))
if r then
q(s,"ImageRectSize",ab((u*bU-2)*2,8))end
q(s,r and"ImageTransparency"or"BackgroundTransparency",x)end end
function cL(n,o,p)
local q,r=aU*bU,aD()
local s=a("Frame",{Name="Fuse",BackgroundTransparency=1,Size=c(q,4),ZIndex=p},n)
local t,u=b.Bar(s,p,"TextMuted",r),b.Bar(s,p,function()
return o end,r)
t(0,aU,aU,q-2,.78)
return s,function(v)
u(0,v,aU,q-2,0)end end end
local bD,aO,ch,ci,aE,bE,bd,cj,ck,cl,cm,cM
do
bD={}
aO={}
aO.__index=aO
local i={Frame=true,Card=true,Container=true,Instance=true,Holder=true,Page=true,Scroller=true,Button=true,Label=true}
function ch(j)
local k=setmetatable({W=j,Built=false,Queue={},Tracks={},Scope=cU(true)},aO)
k.Meta={__index=function(l,m)
if not i[m]or k.Built then
return nil end
k:Build()
return rawget(l,m)end}
return k end
function aO:Mount(j)
if self.Built then
local k=a1
a1=self.Scope
local l,m=pcall(j)
a1=k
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
local j,k=self.Queue,a1
self.Queue,self.Building=nil,true
a1=self.Scope
for l,m in ipairs(j)do
local n,o=xpcall(m,debug.traceback)
if not n then
warn("[FishyUI] could not build a control: "..tostring(o))end end
self.Attach()
a1,self.Building=k,false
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
function bE(n,o)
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
function bd(n,o)
return a("UIListLayout",{Padding=ap(0,o),SortOrder=Enum.SortOrder.LayoutOrder,HorizontalAlignment=Enum.HorizontalAlignment.Center},n)end
function cj(n,o,p)
o.MouseEnter:Connect(function()
local q=p()
if q and q~=""then
n:ShowTooltip(o,q)end end)
o.MouseLeave:Connect(function()
n:HideTooltip(o)end)end
function ci(n,o,p,q,r)
local s,t=0,aD()
local function u()
if s==0 then
return end
local v,w=az(p.Text,13,Enum.Font.GothamMedium)*1.04+12,s
local x=r()
local y=v+x<=w
local z=ae(y and ai(w-v,ad(x,w*.52,104))or w)
t(o,"Size",d(1,0,0,y and f.RowHeight or f.RowHeight+22))
t(p,"Size",y and d(1,-z-8,1,0)or d(1,0,0,18))
t(q,"AnchorPoint",ab(1,1))
t(q,"Position",ag(1,1))
t(q,"Size",d(0,z,0,f.RowHeight))
return z end
n.Host:Track(o,function(v)
s=v
return u end)
return u end
function ck(n,o)
local p=a("Frame",{Name="Row",BackgroundTransparency=1,Size=d(1,0,0,f.RowHeight),LayoutOrder=o})
local q=g(ao(p,{Name="Label",FontFace=av,TextSize=13,RichText=true,Size=d(1,-10,1,0),ZIndex=2}),{TextColor3="TextSecondary"})
local r={Row=p,Label=q}
local s,t
function r.SetControl(u,v)
s=u
u.AnchorPoint,u.Position=ab(1,.5),ag(1,.5)
u.Parent=p
q.Size=d(1,-v-10,1,0)end
function r.Strip()
if t then
return t end
t=a("Frame",{Name="Accessories",BackgroundTransparency=1,AnchorPoint=ab(1,.5),Position=d(1,0,.5,0),Size=ag(0,1),AutomaticSize=Enum.AutomaticSize.X,ZIndex=3})
a("UIListLayout",{FillDirection=Enum.FillDirection.Horizontal,HorizontalAlignment=Enum.HorizontalAlignment.Right,VerticalAlignment=Enum.VerticalAlignment.Center,SortOrder=Enum.SortOrder.LayoutOrder,Padding=ap(0,5)},t)
if s then
s.AnchorPoint,s.Position=Vector2.zero,d()
s.Parent=t end
t.Parent=p
n.Host:Track(t,function(u)
return function()
q.Size=d(1,-u-6,1,0)end end)
return t end
return r end
function cl(n,o,p)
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
local t=not s and bo(q,p)
local u=13
if s or t then
local v=g(a("ImageLabel",{AnchorPoint=ab(0,.5),Position=d(0,0,.5,0),Size=c(16,16),BackgroundTransparency=1,Image=s or aZ(),ScaleType=Enum.ScaleType.Fit,ZIndex=3},r),{ImageColor3="Accent"})
if t then
v.ImageRectOffset,v.ImageRectSize=t,ab(aG,aG)end
u=24 else
local v=g(a("Frame",{AnchorPoint=ab(0,.5),Position=ag(0,.5),Size=c(4,13),BorderSizePixel=0,ZIndex=3},r),{BackgroundColor3="Accent"})
al(v,2)end
local v=g(ao(r,{Text=p,TextSize=14,Position=c(u,0),Size=d(1,-u,1,0),ZIndex=3}),{TextColor3="TextPrimary"})
return r,v end
local function o(p,q,r)
local s=a("Frame",{Name=q,Size=d(1,0,0,0),AutomaticSize=Enum.AutomaticSize.Y,LayoutOrder=r},p)
bR(s,f.CardRadius)
a("UIPadding",{PaddingTop=ap(0,f.CardPadding),PaddingBottom=ap(0,f.CardPadding),PaddingLeft=ap(0,f.CardPadding),PaddingRight=ap(0,f.CardPadding)},s)
bd(s,9)
return s,s end
function cm(p,q,r,s,t,u,v)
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
local D=a("TextButton",{Name="Fold",Text="",AutoButtonColor=false,BackgroundTransparency=1,Position=c(-f.CardPadding,-f.CardPadding),Size=d(1,f.CardPadding*2,1,f.CardPadding+6),ZIndex=4},B)
local E,F=bV(B,3,"TextMuted")
F.Position=d(1,-7,.5,0)
local G=a("Frame",{Name="Content",BackgroundTransparency=1,Size=d(1,0,0,0),AutomaticSize=Enum.AutomaticSize.Y,LayoutOrder=3},A)
bd(G,f.ElementGap)
w.Card,w.Frame=z,G
local H,I=G:FindFirstChildOfClass"UIListLayout",A:FindFirstChildOfClass"UIListLayout"
local J,K=0,nil
function y(L)
local M=w.Collapsed and 0 or 1
E(M==1,L)
if not K then
I.Padding=ap()
a("UIPadding",{PaddingTop=ap(0,9)},G)
K=bu(at.Move,1,1-M,function(N)
G.Visible=N>0
G.ClipsDescendants=N<1
G.AutomaticSize=N<1 and Enum.AutomaticSize.None or Enum.AutomaticSize.Y
G.Size=d(1,0,0,N<1 and ae(N*J+.5)or 0)end,.002)end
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
function cM(p,q,r,s)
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
u=a("Frame",{Name="Segments",Size=d(1,0,0,f.RowHeight),LayoutOrder=1},v)
a3(u,9)
w=a("Frame",{Name="Lens",BackgroundTransparency=1,Position=d(0,0,0,3),Size=d(0,0,1,-6),ZIndex=3},u)
x=bn(w,aY(w,7,3,false,true),{Axis="X",Width=0,MaxStretch=16,StretchPerSpeed=.04,Squash=2,PressX=0,PressY=0})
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
ac(F.Label,h.Hover,{TextColor3=F==D and e.TextPrimary or e.TextMuted})end end
A(false)end
aj(t.Tabs,D)
if not t.ActiveTab then
t.ActiveTab=D end
q:Mount(function()
local E=a("Frame",{Name="Tab_"..C,BackgroundTransparency=1,Size=d(1,0,0,0),AutomaticSize=Enum.AutomaticSize.Y,LayoutOrder=3,Visible=t.ActiveTab==D},v)
bd(E,f.ElementGap)
D.Frame=E
D.Button=a("TextButton",{Name=C,Text="",AutoButtonColor=false,BackgroundTransparency=1,ZIndex=4},u)
D.Label=g(ao(D.Button,{Text=C,TextSize=12,TextXAlignment=an.Center,Position=c(4,0),Size=d(1,-8,1,0),ZIndex=5}),{TextColor3=function()
return t.ActiveTab==D and e.TextPrimary or e.TextMuted end})
D.Button.MouseButton1Click:Connect(function()
D:Show()end)
if not q.Building then
A(true)end end)
return D end
return t end
function aE:AddDependencyBox()
local p,q=self,self:NextOrder()
local r=bE(self.W,self.Host)
r.Dependencies,r.Within={},self
local s=nil
local t
self:Mount(function()
t=a("Frame",{Name="DependencyBox",BackgroundTransparency=1,Size=d(1,0,0,0),AutomaticSize=Enum.AutomaticSize.Y,LayoutOrder=q,Visible=s~=false},p.Frame)
bd(t,f.ElementGap)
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
x=ck(self,u)
w=x.Label
w.Text=t.Text
t.Instance=x.Row end
if not v then
t.Instance.Visible=false end
t.Instance.Parent=self.Frame end)
if not s.DoesWrap then
cl(t,self,function()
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
local L=af(ae(C/10),1,b.BAR_CELLS)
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
local T=K>0 and N.Amount>0 and af(ae(L*N.Amount/K+.5),1,L)or 0
if s.Max then
O.Rest=O.Rest or b.Bar(E,2,"TextMuted",D)
O.Rest(J+21,L,L,C,.78)end
O.Bar=O.Bar or b.Bar(E,3,bb,D)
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
M=tostring(M or(O and ae(O*100+.5)/100 ..(s.Suffix or""))or L)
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
local u=g(a("Frame",{AnchorPoint=ab(t,.5),Position=d(t,0,.5,0),Size=d(.5,-9,0,1),BackgroundTransparency=.55,BorderSizePixel=0},s),{BackgroundColor3="Rim"})
a("UIGradient",{Rotation=t==0 and 0 or 180,Transparency=aN(0,1,1,.3)},u)end
local t=g(a("Frame",{AnchorPoint=ab(.5,.5),Position=ag(.5,.5),Size=c(4,4),BackgroundTransparency=.15,BorderSizePixel=0},s),{BackgroundColor3="Accent"})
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
y=a("Frame",{Name="Buttons",BackgroundTransparency=1,Size=d(1,0,0,f.RowHeight),LayoutOrder=x},self.Frame)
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
local L=g(a("TextButton",{Name="Button",Text="",AutoButtonColor=false,BorderSizePixel=0,LayoutOrder=F,ClipsDescendants=true,Visible=not A[E]}),{BackgroundColor3=function()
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
ac(G,h.Hover,{TextColor3=R and aC()or r.Text(E)})
if M then
M.ImageColor3=R and aC()or r.Light(E)end end
local R,S
local function T(U)
if not S then
if U==0 then
return end
local V=a("UIScale",{},L)
S=bu(at.Quick,at.Give,0,function(W)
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
c2(L,3)
ar(E.Risky and"Close"or"Press")
if E.DoubleClick and not I then
local V={}
I=V
G.Text="Click again to confirm"
ac(G,h.Hover,{TextColor3=e.Warning})
R=R or g(a("Frame",{Name="Fuse",AnchorPoint=ab(.5,1),Position=d(.5,0,1,0),BorderSizePixel=0,ZIndex=4},L),{BackgroundColor3="Warning"})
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
local r=g(a("Frame",{Name="Switch",Size=c(i,j),BorderSizePixel=0,LayoutOrder=1000,ZIndex=3}),{BackgroundColor3="Field",BackgroundTransparency=cE})
am.Corner(r,m,"SwitchCorner",m)
local s=g(a("UIStroke",{},r),{Color=bw})
local t=bS(r,k,nil,6)
am.Corner(t,n,"SwitchCorner",m)
local u,v,w
local x=b.Lit(q,cz)
local function y()
u=ca(r,4,x,"Toggles")
v=u:FindFirstChildOfClass"UIGradient"
am.Corner(u,m,"SwitchCorner",m)
u.Size=ag(1,1)
u.BackgroundTransparency=1
w=cf(u,5,cH,.1)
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
local J=I+(i-j)*z+(.5-af(z,0,1))*B*5
C(t,"Position",c(J,j/2))
C(t,"Size",c(G,H))end
local E=bu(520,at.Give,z,function(E,F)
z,A=E,F
D()end,.002)
local F
local function G()
local H,I=q.Value,e.Knob
if not H then
I=e.Glyph:Lerp(e.Deep,.4)elseif not b.Current.paint.Knobs and e.Knob.G<=.5 then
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
F=bu(at.Quick,at.Give,0,function(L)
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
local s=a("Frame",{Name="Checkbox",Size=c(20,20),LayoutOrder=1000,ZIndex=3})
a3(s,7,true)
local t=b.Lit(r,cz)
local u=ca(s,4,t,"Toggles")
u.AnchorPoint,u.Position=ab(.5,.5),ag(.5,.5)
am.Corner(u,7,"ButtonCorner",9)
local v=u:FindFirstChildOfClass"UIGradient"
local function w()
return r.Value and(r.Disabled and.6 or 0)or 1 end
local function x()
return ag(r.Value and 1 or.6,r.Value and 1 or.6)end
local y=cK(s,5)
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
return u.Value and e.TextPrimary or e.TextSecondary end
local function B()
y.Label.TextTransparency=u.Disabled and.5 or 0
z.dim()end
self:Mount(function()
y=ck(self,w)
y.Label.Text=u.Text
g(y.Label,{TextColor3=A})
z=if v then p(y,u)else o(y,u)
local C=g(a("TextButton",{Name="Hitbox",Text="",AutoButtonColor=false,AnchorPoint=ab(.5,.5),Position=ag(.5,.5),Size=d(1,8,1,6),BackgroundTransparency=1,BorderSizePixel=0,ZIndex=1},y.Row),{BackgroundColor3="LensTint"})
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
cl(u,self,function()
return y end)
if q then
aa.Toggles[q]=u end
return u end
function aE:AddCheckbox(q,r)
return self:AddToggle(q,b6(r or{},{Checkbox=true}))end end
local bW
do
local function i()
return am.Get("SliderHeight",20)end
local function j()
return ae(i()/2)end
function bW(k)
k.CornerRadius=ap(0,ae(i()*.35+.5))end
local function k(l)
l.CornerRadius=ap(0,ae(i()*.2+.5))end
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
local D=g(a("Frame",{Name="Tube",AnchorPoint=ab(0,t and.5 or 1),Position=t and d(0,x,.5,0)or d(0,0,1,0),Size=d(1,-x-y,0,v),BorderSizePixel=0,ZIndex=2},u),{BackgroundColor3="Field",BackgroundTransparency=cE})
am.Bind(a("UICorner",{},D),bW)
g(a("UIStroke",{Transparency=.78},D),{Color=bw})
local E=b.Lit(n,cX)
local F=ca(D,3,E,"Sliders")
am.Bind(a("UICorner",{},F),bW)
local G=cf(F,4,cI,.1)
local H=bS(D,v-4,nil,6)
am.Bind(a("UICorner",{},H),k)
local I,J
local K=aD()
local L={}
local function M()
local N=n.Max-n.Min
local O=n.Rounding==0 and N>=2 and N<=12 and ae(N-1)or 0
for P=1,ad(O,#L)do
local Q=L[P]
if not Q then
Q={Frame=a("Frame",{AnchorPoint=ab(.5,.5),Size=c(2,6),BorderSizePixel=0,ZIndex=5},D)}
al(Q.Frame,1)
g(Q.Frame,{BackgroundColor3=function()
return Q.Lit and e.Knob or e.Rim end})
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
I=g(ao(D,{Name="Bubble",Text=N,TextSize=11,TextTruncate=Enum.TextTruncate.None,TextXAlignment=an.Center,AnchorPoint=ab(.5,1),Size=c(O+12,20),BackgroundTransparency=0,BorderSizePixel=0,ZIndex=8}),{BackgroundColor3="Accent",TextColor3=aC})
al(I,6)
J=a("UIScale",{Scale=0},I)end
ac(J,R and h.Enter or h.Exit,{Scale=R and 1 or 0})end
local R=a("TextButton",{Name="Hitbox",Text="",AutoButtonColor=false,BackgroundTransparency=1,Position=c(0,-4),Size=d(1,0,1,8),ZIndex=10},D)
local S=aD()
local T,U=false,false
local V,W
local X,Y=0,0
local Z=0
local _,aB=0,0
local aP,a_=0,0
local a5,be=0,0
local bp=0
local function bX()
local cn=w+4
local co=ae(cn*(1-X)+.5)
K(F,"Size",d(X,co,1,0))
G:Fit(X*bp+co,v)
local cp=ai(4,ah(Y)/160)
local cN=(X>.5 and 1 or-1)*a5-math.sign(Y)*cp/2
K(H,"Position",d(X,co-cn/2+cN,.5,0))
K(H,"Size",c(w+aP*3+cp-a5*2,v-4+aP*2-cp*.3+a5))
if I then
K(I,"Position",d(X,co-cn/2,0,-5))end
for cO,cP in ipairs(L)do
local cQ=cP.Pct<=X+.001
cP.Lit=cQ
S(cP.Frame,"BackgroundColor3",cQ and e.Knob or e.Rim)
S(cP.Frame,"BackgroundTransparency",cQ and 1 or.6)end end
s:Track(D,function(cn)
bp=cn
return bX end)
local cn
if t then
s:Track(u,function(co)
cn=function()
local cp=ae(af(co-y-52,0,x))
K(B,"Size",d(0,ad(0,cp-8),1,0))
K(D,"Position",d(0,cp,.5,0))
D.Size=d(1,-cp-y,0,v)end
return cn end,true)end
local function co()
A()
if cn then
cn()elseif not t then
K(B,"Size",d(1,-z,0,18))end end
local cp=v
local cN=aw.Room*aQ()
am.Bind(u,function()
v,w=i(),j()
u.Size=d(1,0,0,t and ad(f.RowHeight,v)or 22+v)
if cN~=aw.Room*aQ()then
cN=aw.Room*aQ()
co()
local cO=N
if cO then
N=nil
P(cO)end end
if v==cp then
return end
cp=v
D.Size=d(1,D.Size.X.Offset,0,v)
M()
bX()end)
local function cO(cP)
if n.Max==n.Min then
return 0 end
return af((cP-n.Min)/(n.Max-n.Min),0,1)end
X=cO(n.Value)
local function cP(cQ)
if not W then
return cQ end
local cR=cQ*W
local cS=ae(cR+.5)
local c8=(cR-cS)*2
return(cS+math.sign(c8)*ah(c8)^2.2/2)/W end
local cQ={Whole=true}
function cQ:Step(cR)
local cS=ad(1,bp-w-4)
local c8,c9=cO(n.Value),0
if V then
c8=cP(af(V,0,1))
Z+=((c8-X+_)*cS/cR-Z)*(1-math.exp(-cR/.04))
_,aB=ak.Solve(_,aB,0,1400,1,cR)
X,Y=c8+_,Z+aB*cS
c9=ai(1,ad(-V,V-1,0)*cS/40)else
local da
X,da=ak.Solve(X,Y/cS,c8,at.Move,at.Give,cR)
Y=da*cS
if X<0 or X>1 then
X,be,Y=af(X,0,1),be+ai(8,ah(Y)/40),0 end end
local da=U and 1 or T and.4 or 0
aP,a_=ak.Solve(aP,a_,da,U and at.Quick or at.Move,at.Give,cR)
a5,be=ak.Solve(a5,be,c9,at.Quick,at.Give,cR)
if ah(X-c8)*cS>.15 or ah(Y)>3 or ah(aB)*cS>3 or ah(aP-da)+ah(a5-c9)>.02 or ah(a_)+ah(be)>.4 then
return true end
X,Y,_,aB,aP,a_,a5,be=c8,0,0,0,da,0,c9,0
return false end
function cQ:Render()
G.drive=U and 3+ai(15,ah(Y)/40)or nil
bX()end
local cR=0
local function cS(c8)
local c9,da=D.AbsolutePosition.X,D.AbsoluteSize.X
if da<=0 then
return end
local db=(w+4)/2*r.Scale.Scale
local dc=V
V=(c8-cR-c9-db)/ad(1,da-db*2)
if dc and(V>=1 and dc<1 or V<=0 and dc>0)then
be+=ai(8,ah(Y)/40)
ar"End"end
n:SetValue(n.Min+(n.Max-n.Min)*af(V,0,1))
ak.Wake(cQ)end
local function c8(c9,da)
local db=ae((n.Max-n.Min)*10^n.Rounding+.5)
W=db>=1 and bp/db>=10 and db or nil
local dc=X
V,Z=X,0
cR=c9-D.AbsolutePosition.X-((w+4)/2+X*(bp-w-4))*r.Scale.Scale
if not da then
cR=0
cS(c9)end
_,aB=dc-cP(af(V,0,1)),da and 0 or Y/ad(1,bp-w-4)end
local function c9(da)
U=da
ar(da and"Press"or"ToggleOff")
G:Hold(da)
Q(da)
ak.Wake(cQ)end
R.MouseEnter:Connect(function()
T=true
if not n.Disabled then
G:Hover(true)end
ar"Hover"
ak.Wake(cQ)
local da=n.Disabled and o.DisabledTooltip or n.Tooltip
if da and da~=""then
r:ShowTooltip(R,da)end end)
R.MouseLeave:Connect(function()
T=false
G:Hover(false)
ak.Wake(cQ)
r:HideTooltip(R)end)
R.InputBegan:Connect(function(da)
if not aK(da)or n.Disabled or U then
return end
local db=da.UserInputType==Enum.UserInputType.Touch
local dc,dd=da.Position,nil
local de=D.AbsolutePosition.X+((w+4)/2+X*(bp-w-4))*r.Scale.Scale
local df=ah(dc.X-de)<=(w/2+(db and 14 or 3))*r.Scale.Scale
local function dg(dh)
dd=db and R:FindFirstAncestorWhichIsA"ScrollingFrame"
if dd then
dd.ScrollingEnabled=false end
c9(true)
c8(dh,df)end
if df or not db then
dg(dc.X)end
local dh=false
aT(da,function(di)
if n.Disabled then
return end
if not U and not dh then
local dj,dk=ah(di.X-dc.X),ah(di.Y-dc.Y)
if ad(dj,dk)<8 then
return end
dh=dk>dj
if not dh then
dg(di.X)end end
if U then
cS(di.X)end end,function(di,dj)
if not U then
if dh or dj or n.Disabled then
return end
dg(dc.X)end
if dd then
dd.ScrollingEnabled=true end
V=nil
Y=af(di.X/r.Scale.Scale*.3,-160,160)
c9(false)end)end)
local da
local db=a("TextButton",{Name="Type",Text="",AutoButtonColor=false,BackgroundTransparency=1,AnchorPoint=ab(1,1),Position=d(1,4,1,0),Size=d(1,12,1,3),ZIndex=11},C)
db.MouseButton1Click:Connect(function()
if n.Disabled or da then
return end
da=a("TextBox",{Name="Number",BackgroundTransparency=1,TextXAlignment=an.Right,TextSize=12*aQ(),FontFace=aw.Bold,TextColor3=bb(),Text=string.format("%."..n.Rounding.."f",n.Value),ClearTextOnFocus=false,AnchorPoint=C.AnchorPoint,Position=C.Position,Size=c(ad(64,O),18),ZIndex=12},u)
a("Frame",{BackgroundColor3=bb(),BorderSizePixel=0,AnchorPoint=ab(1,1),Position=ag(1,1),Size=c(ad(28,O),1),ZIndex=12},da)
C.Visible=false
da.FocusLost:Connect(function()
local dc=tonumber((da.Text:gsub("[^%d%.%-]","")))
da:Destroy()
da,C.Visible=nil,true
if dc then
n:SetValue(dc)end end)
da:CaptureFocus()
da.CursorPosition,da.SelectionStart=#da.Text+1,1 end)
local dc={Holder=u,Label=B,Refit=co}
function dc.range()
co()
M()
bX()end
function dc.show(dd)
P(q(n.Value))
if V then
return end
if dd then
if X~=cO(n.Value)then
ak.Wake(cQ)end else
X,Y=cO(n.Value),0
bX()end end
function dc.changed(dd)
if dd then
G:Wake(1.2)end
if U then
ar("Tick",.9+.25*cO(n.Value))end end
function dc.disable(dd)
B.TextTransparency=dd and.5 or 0
C.TextTransparency=dd and.5 or 0
F:FindFirstChildOfClass"UIGradient".Color=E()
F.BackgroundTransparency=dd and.6 or 0
G:Show(not dd,true)
H.BackgroundTransparency=dd and.3 or 0 end
return dc end
function aE:AddSlider(m,n)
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
s.Refit()
s.show(false)end end
function p:SetSuffix(v)
p.Suffix=tostring(v or"")
if s then
s.Refit()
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
for w,x in ipairs(aV:GetPlayers())do
if x~=aV.LocalPlayer or o.ExcludeLocalPlayer==false then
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
G(o.Placeholder or"Select...",e.TextMuted)else
local J=table.concat(I,", ")
if#I>1 and az(J,13,Enum.Font.GothamMedium)>F-44 then
J=#I.." picked"end
G(J,e.TextPrimary)end end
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
local V=R.X+Q>T.X.Offset-f.PagePadding
if V and U-Q<f.PagePadding then
Q=x.AbsoluteSize.X/p.Scale.Scale end
Q=ae(Q+.5)
local W=q.Multi and#M>1 and j or 0
local X=12+O+W
local Y=(ad(T.Y.Offset-R.Y-S.Y,R.Y)-15-X)//i
if Y<l then
Y=(T.Y.Offset-16-X)//i end
Y=af(Y,1,k)
local function Z(_)
return X+af(_,1,Y)*i end
local _=Z(#M)
local aB=a("Frame",{Name="DropdownDrawer",Size=c(Q,0),ClipsDescendants=true,ZIndex=1},nil)
bk(aB,12,40)
p:PlacePopup(aB,z,6,_)
if V then
aB.Position=c(U-Q,aB.Position.Y.Offset)end
local aP
local a_
if N then
local a5=aM(aB,"search",nil,15,3)
if a5 then
a5.Position=c(21,22)
g(a5,{ImageColor3="TextMuted"})end
g(a("Frame",{Position=c(10,O+1),Size=d(1,-20,0,1),BackgroundTransparency=.82,BorderSizePixel=0,ZIndex=3},aB),{BackgroundColor3="Rim"})
a_=g(a("TextBox",{BackgroundTransparency=1,Position=c(36,4),Size=d(1,-46,0,O-2),Text="",PlaceholderText="Search",FontFace=av,TextSize=13,TextXAlignment=an.Left,ClearTextOnFocus=false,ZIndex=3},aB),{TextColor3="TextPrimary",PlaceholderColor3="TextMuted",FontFace=a9.Medium.FontFace})
a0(a_)end
local a5=a("ScrollingFrame",{BackgroundTransparency=1,BorderSizePixel=0,Position=c(0,6+O),Size=d(1,0,1,-X),CanvasSize=d(),ScrollBarThickness=2,ScrollingDirection=Enum.ScrollingDirection.Y,ZIndex=2},aB)
g(a5,{ScrollBarImageColor3="Accent"})
local be=a("Frame",{BackgroundTransparency=1,Position=c(6,0),Size=d(1,-12,0,i),Visible=false,ZIndex=2},a5)
local bp=g(a("Frame",{AnchorPoint=ab(.5,.5),Position=ag(.5,.5),Size=ag(1,1),BackgroundTransparency=.92,BorderSizePixel=0,ZIndex=2},be),{BackgroundColor3="LensTint"})
al(bp,8)
local bX=bn(be,bp,bJ.ListLens)
local cn=cv{{bp,"BackgroundTransparency"}}
cn(0)
local co
local cp=_-X
local cN,cO,cP,cQ={},{},{},{}
I=function()
for cR,cS in pairs(cQ)do
cS()end end
local function cR(cS)
local c8=cO[cS]
local c9=(cS-1)*i
local da=a("TextButton",{Name=c8.Label,Text="",AutoButtonColor=false,BackgroundTransparency=1,Position=c(6,c9),Size=d(1,-12,0,i),ZIndex=3},a5)
aj(cN,da)
local db=q.DisabledValues[c8.Key]
local dc=ao(da,{Text=c8.Label,FontFace=av,TextSize=13,Position=c(10,0),Size=d(0,Q-52,1,0),TextColor3=v(c8.Key)and e.TextPrimary or e.TextSecondary,TextTransparency=db and.55 or 0,ZIndex=4})
local dd,de
local function df()
dd=aY(da,8,2)
dd.Size,dd.BackgroundTransparency=d(1,0,1,-2),1
de=bm(da,4,20,20,6)
de.Position=d(0,Q-30,.5,0)
local dg=aM(de,"check",nil,14,5)
if dg then
dg.Position,dg.ImageColor3=ag(.5,.5),aC()end end
local dg
local function dh(di)
local dj=v(c8.Key)
if dj==dg then
return end
dg=dj
local dk=dj and e.TextPrimary or e.TextSecondary
if dj and not dd then
df()end
if dd then
de.Visible=dj
local dl=dj and cb()or 1
if di then
dd.BackgroundTransparency=dl else
ac(dd,h.Hover,{BackgroundTransparency=dl})end end
if di then
dc.TextColor3=dk else
ac(dc,h.Hover,{TextColor3=dk})end end
dh(true)
cQ[cS]=dh
da.MouseEnter:Connect(function()
bX:SetTarget(c9)
if not be.Visible then
bX:Snap()end
be.Visible=true
if not co then
cn(1,h.Hover)end
co=cS
if not v(c8.Key)then
ac(dc,h.Hover,{TextColor3=e.TextPrimary})end end)
da.MouseLeave:Connect(function()
task.defer(function()
if co~=cS or not da.Parent then
return end
co=nil
cn(0,h.Leave)end)
if not v(c8.Key)then
ac(dc,h.Leave,{TextColor3=e.TextSecondary})end end)
da.MouseButton1Click:Connect(function()
if db then
return end
if q.Multi then
q.Value[c8.Key]=(not q.Value[c8.Key])or nil
J()else
if q.Value==c8.Key and q.AllowNull then
q.Value=nil else
q.Value=c8.Key end
J()
p:ClosePopup()end end)end
local function cS()
local c8=ad(0,#cO*i-cp)
local c9=af(a5.CanvasPosition.Y/p.Scale.Scale,0,c8)
local da=ad(1,ae(c9/i)-1)
local db=ai(#cO,math.ceil((c9+cp)/i)+2)
for dc=da,db do
if not cP[dc]then
cP[dc]=true
cR(dc)end end end
local c8
local function c9(da)
for db,dc in ipairs(cN)do
dc:Destroy()end
table.clear(cN)
table.clear(cO)
table.clear(cP)
table.clear(cQ)
local db=da and da~=""and da:lower()or nil
for dc,dd in ipairs(M)do
if not db or dd.Label:lower():find(db,1,true)then
aj(cO,dd)end end
a5.CanvasSize=c(0,#cO*i)
cS()
if#cO==0 and not c8 then
c8=g(ao(a5,{FontFace=av,TextSize=13,TextXAlignment=an.Center,Size=d(1,0,0,i),ZIndex=4}),{TextColor3="TextMuted"})end
if c8 then
c8.Visible,c8.Text=#cO==0,db and"Nothing found"or"Nothing here yet"end
if aP then
aP.Fit(Z(#cO))end end
a5:GetPropertyChangedSignal"CanvasPosition":Connect(cS)
c9(nil)
if a_ then
a_:GetPropertyChangedSignal"Text":Connect(function()
be.Visible,co=false,nil
cn(0)
c9(a_.Text)end)end
if W>0 then
local function da(db,dc,dd)
local de=g(a("TextButton",{Name=db,Text=db,AutoButtonColor=false,BackgroundTransparency=.88,BorderSizePixel=0,TextSize=12,AnchorPoint=ab(dc,1),Position=d(dc,6-12*dc,1,-6),Size=d(.5,-9,0,W-8),ZIndex=4},aB),{TextColor3="TextPrimary",BackgroundColor3="LensTint",FontFace=a9.Bold.FontFace})
al(de,8)
g(a("UIStroke",{ApplyStrokeMode=Enum.ApplyStrokeMode.Border,Transparency=.6},de),{Color="Rim"})
de.MouseEnter:Connect(function()
ac(de,h.Hover,{BackgroundTransparency=.78})end)
de.MouseLeave:Connect(function()
ac(de,h.Leave,{BackgroundTransparency=.88})end)
a0(de)
de.MouseButton1Click:Connect(dd)end
local function db(dc)
local dd=false
for de,df in ipairs(cO)do
if v(df.Key)~=dc and not q.DisabledValues[df.Key]then
q.Value[df.Key],dd=dc or nil,true end end
if dd then
J()end end
da("Pick all",0,function()
db(true)end)
da("Clear",1,function()
db(false)end)end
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
H()end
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
E()end end
function q:SetVisible(N)
s,q.Visible=N,N
if x then
x.Visible=N end end
local N=o.Default
if typeof(N)=="number"and#q.Values>0 and q.Values[N]~=nil then
N=q.Values[N]end
q.Value=if q.Multi then M(N)else N
q.DisabledValues=M(o.DisabledValues or{})
if q.SpecialType then
aa:GiveSignal(aV.PlayerAdded:Connect(H))
aa:GiveSignal(aV.PlayerRemoving:Connect(H))end
local O=self
self:Mount(function()
x=a("Frame",{Name="Dropdown",BackgroundTransparency=1,Size=d(1,0,0,t and f.RowHeight+22 or f.RowHeight),LayoutOrder=r,Visible=s})
if t then
y=g(ao(x,{Text=q.Text,FontFace=av,TextSize=13,Size=d(1,0,0,18)}),{TextColor3="TextSecondary"})end
z=a("TextButton",{Name="Field",Text="",AutoButtonColor=false,AnchorPoint=ab(0,1),Position=d(0,0,1,0),Size=d(1,0,0,f.RowHeight),ZIndex=2},x)
A=a3(z,9)
B=ao(z,{FontFace=av,TextSize=13,Position=c(12,0),Size=d(1,-40,1,0),ZIndex=3})
local P
C,P=bV(z,3)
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
local R=ci(O,x,y,z,Q)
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
return B.Text==(o.Placeholder or"Select...")and e.TextMuted or e.TextPrimary end})
local R=cF(z,A,q,B)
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
aa:SafeCallback(l.Callback,A)
aa:SafeCallback(l.Changed,A)
aa:UpdateDependencyBoxes()end
self:Mount(function()
q=a("Frame",{Name="Input",BackgroundTransparency=1,Size=d(1,0,0,o and f.RowHeight+22 or f.RowHeight),LayoutOrder=m,Visible=n})
if o then
r=g(ao(q,{Text=l.Text,FontFace=av,TextSize=13,Size=d(1,0,0,18)}),{TextColor3="TextSecondary"})end
t=a("Frame",{Name="Field",AnchorPoint=ab(0,1),Position=d(0,0,1,0),Size=d(1,0,0,f.RowHeight),ClipsDescendants=true,ZIndex=2},q)
local A=a3(t,9)
u=g(a("TextBox",{BackgroundTransparency=1,Position=c(12,0),Size=d(1,-24,1,0),Text=p,PlaceholderText=j.Placeholder or"",TextSize=13,FontFace=av,TextXAlignment=an.Left,TextTruncate=Enum.TextTruncate.AtEnd,ClearTextOnFocus=j.ClearTextOnFocus==true,ZIndex=3},t),{TextColor3="TextPrimary",PlaceholderColor3="TextMuted",FontFace=a9.Medium.FontFace})
a0(u)
if l.MaxLength then
s=g(ao(t,{TextSize=11,FontFace=av,TextXAlignment=an.Right,AnchorPoint=ab(1,0),Position=d(1,-12,0,0),ZIndex=3}),{TextColor3="TextMuted"})end
local B=cF(t,A,l,u)
function x()
u.TextEditable=not l.Disabled
B()end
local C
local function D()
C=C or bu(at.Quick,.35,0,function(E)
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
ac(A,h.Hover,{Transparency=.1,Color=e.Accent})end)
u.FocusLost:Connect(function(E)
ac(A,h.Leave,{Transparency=.78,Color=bw()})
if l.Finished and E and u.Text~=l.Value then
z(u.Text)end end)
cj(k,t,function()
if l.Disabled and j.DisabledTooltip then
return j.DisabledTooltip end
return l.Tooltip end)
y()
if l.Disabled then
x()end
local E=0
local F=o and ci(self,q,r,t,function()
local F=l.MaxLength and az(("n"):rep(ai(l.MaxLength,60)),13,Enum.Font.GothamMedium)or 0
return ad(110,F+E+28,az(j.Placeholder or"",13,Enum.Font.GothamMedium)+E+28)end)
function v()
if s then
E=az(("0"):rep(#tostring(l.MaxLength)*2).."/",11,Enum.Font.GothamMedium)+8
s.Size,u.Size=d(0,E,1,0),d(1,-24-E,1,0)end
if F then
F()end end
am.Bind(q,v)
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
aa.Options[i]=l end
return l end end
local cN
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
v[B]=bL(B.Value)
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
F(D.Mode,"TextColor3",C and bb()or e.TextMuted)end end
for A,B in pairs(n)do
if not v[A]then
B.Row:Destroy()
n[A]=nil end end
q.Paint(q.Count,"Text",x>0 and x.." on"or"")
q.Resize(af(math.ceil(m.Pad*2+y+z+64),m.Width,m.MaxWidth),w*m.Row)end
function aa:UpdateKeybindFrame()
if p then
return end
p=true
task.defer(s)end
function cN(t)
local u=aD()
local v=a("Frame",{Name="Keybinds",BackgroundTransparency=1,Position=d(0,0,.4,0),Size=c(m.Width,m.Head),Visible=false,ZIndex=150},t)
local w=a("TextButton",{Name="Body",Text="",AutoButtonColor=false,BackgroundColor3=aq(1,1,1),BorderSizePixel=0},v)
al(w,m.Radius)
g(a("UIGradient",{Rotation=90},w),{Color=bQ})
g(a("UIStroke",{ApplyStrokeMode=Enum.ApplyStrokeMode.Border},w),{Color="Rim",Transparency=bv})
bO(w,m.Radius,.8,2)
local x=bj(w,21,"ShadowTransparency",0)
x.Parent=v
local y={bx(v,2),bx(v,2)}
local z=aM(v,"keyboard",nil,17,3)
if z then
z.Position=c(m.Pad+8,20)
g(z,{ImageColor3="TextMuted"})end
g(ao(v,{Text="Keybinds",TextSize=14,Position=c(z and 39 or m.Pad,10),Size=d(1,-110,0,20),ZIndex=3}),{TextColor3="TextPrimary"})
local A=g(ao(v,{FontFace=av,TextSize=12,Text="",TextXAlignment=an.Right,AnchorPoint=ab(1,0),Position=d(1,-m.Pad,0,10),Size=c(60,20),ZIndex=3}),{TextColor3="TextMuted"})
local B=a("ScrollingFrame",{Name="Rows",BackgroundTransparency=1,BorderSizePixel=0,Active=false,ScrollingEnabled=false,ScrollingDirection=Enum.ScrollingDirection.Y,ScrollBarThickness=0,CanvasSize=d(),Position=c(m.Pad-1,m.Head),Size=d(1,-m.Pad*2+2,1,-m.Head-m.Foot),ZIndex=3},v)
local C,D=Vector2.zero,ab(m.Width,m.Head)
local E={x=0,y=0,vx=0,vy=0,toX=0,toY=0,Whole=true,join=m.Join,side=aL}
local F={0,0,0,0}
local G
local function H()
C=t.AbsoluteSize
local I=E.side
E.toX,E.toY=af(E.toX,0,ad(0,C.X-D.X)),af(E.toY,0,ad(0,C.Y-D.Y))
local J=m.Join+4
if I==aL or I==aX then
E.toX=I==aL and 0 or C.X-D.X
E.toY=af(E.toY,J,ad(J,C.Y-D.Y-J))elseif I then
E.toY=I==a2 and 0 or C.Y-D.Y
E.toX=af(E.toX,J,ad(J,C.X-D.X-J))end end
function E:Step(I)
local J=ah(self.toX-self.x)+ah(self.toY-self.y)>.3 or ah(self.vx)+ah(self.vy)>6
local K=self.held and at.Quick or at.Glide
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
local I,J,K=ae(self.x+.5),ae(self.y+.5),self.side
G=c(I,J)
u(v,"Position",G)
local L=F[K]or 0
local M=m.Radius+1+L
local N=K==aL and I+M or 0
local O=K==a2 and J+M or 0
local P=K==aX and C.X-I-D.X+M or 0
local Q=K==bl and C.Y-J-D.Y+M or 0
u(w,"Position",c(-N,-O))
u(w,"Size",d(1,N+P,1,O+Q))
u(x,"Position",d(.5,(P-N)/2,.5,(Q-O)/2))
u(x,"Size",d(1,N+P+42,1,O+Q+42))
local R=ae(self.join+.5)
if K then
for S,T in ipairs(y)do
T.Place(u,K,S==2,R,K==aL and-I-L or 0,K==a2 and-J-L or 0,K==aX and C.X-I+L or D.X,K==bl and C.Y-J+L or D.Y,D.Y)end else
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
aT(K,function(P)
local Q=P-L
if not O and ab(Q.X,Q.Y).Magnitude<f.TapSlop then
return end
O,E.held=true,true
local R,S,T=E.side,E.toX,E.toY
local U=J(M+Q.X,N+Q.Y,E.side and 44 or 22)
if U~=E.side then
if U==nil or E.side==nil then
ar"Tick"end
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
E.vx,E.vy=Q~=aL and Q~=aX and P.X or 0,Q~=a2 and Q~=bl and P.Y or 0
local R=1/math.sqrt(at.Glide)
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
local K=G and"..."or bL(B.Value)
local L=not G and B.Value~="None"and B.Mode~="Toggle"and" "..tostring(B.Mode):lower()or""
I(C,"Text",(K:gsub("[<>&]",{["<"]="&lt;",[">"]="&gt;",["&"]="&amp;"}))..(L~=""and'<font transparency="0.4">'..L.."</font>"or""))
I(C,"Size",c(ad(32,az(K..L,11,Enum.Font.GothamBold)+16),24))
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
local R,S=236,Q and 196 or 150
local T=a("Frame",{Name="KeyCard",Size=c(R,0),ClipsDescendants=true})
bk(T,12,30)
local function U(V,W,X,Y)
return g(ao(T,{FontFace=not Y and av or nil,TextSize=W,TextXAlignment=Y or an.Center,Position=c(12,V),Size=d(1,-24,0,16),ZIndex=3}),{TextColor3=X})end
local function V(W,X,Y,Z,_)
local aB=a(X,{Name=W,Position=c(12,Y),Size=d(1,-24,0,Z),ZIndex=2},T)
return aB,a3(aB,_)end
U(11,13,"TextPrimary",an.Left).Text=B.Text
local W,X=V("Well","TextButton",40,56,10)
W.Text,W.AutoButtonColor="",false
local Y=b.Grain(W,3,198,45,328,b.ENDS,{ImageColor3="Accent"})
if Y then
Y.AnchorPoint,Y.Position=ab(.5,.5),ag(.5,.5)end
local Z=g(ao(W,{Name="Key",TextSize=16,TextXAlignment=an.Center,AnchorPoint=ab(.5,.5),Position=ag(.5,.5),BorderSizePixel=0,ZIndex=4}),{BackgroundColor3="Accent"})
al(Z,9)
W.MouseButton1Click:Connect(function()
L(not G)end)
local _=U(102,11,"TextMuted")
local aB,aP=nil,{}
if Q then
local a_=V("Modes","Frame",130,32,9)
aB=aY(a_,7,3,false,true)
aB.AnchorPoint,aB.Size=Vector2.zero,d(1/#P,-6,1,-6)
for a5,be in ipairs(P)do
local bp=g(a("TextButton",{Text=tostring(be),AutoButtonColor=false,BackgroundTransparency=1,TextSize=12,TextTruncate=Enum.TextTruncate.AtEnd,Position=ag((a5-1)/#P,0),Size=ag(1/#P,1),ZIndex=4},a_),a9.Bold)
a0(bp)
aP[be]=bp
bp.MouseButton1Click:Connect(function()
B.Mode,B.Toggled=be,false
J()
aa:UpdateKeybindFrame()end)end end
local a_=U(Q and 168 or 122,11,"TextMuted")
E=T
function F()
local a5=G and"Press a key"or bL(B.Value)
I(Z,"Text",a5)
Z.TextColor3=G and e.TextPrimary or aC()
Z.BackgroundTransparency=G and 1 or 0
I(Z,"Size",c(af(az(a5,16,Enum.Font.GothamBold)+22,38,R-40),36))
X.Color,X.Transparency=G and e.Accent or bw(),G and.1 or.78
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
for bp,bX in pairs(aP)do
bX.TextColor3=bp==B.Mode and e.TextPrimary or e.TextMuted end
a_.Text=M[B.Mode]or aB and""or tostring(B.Mode)end
L(O)
y:PlacePopup(T,C,8,S,true)
local a5=h.Pour(y,T,C,R,S)
y:OpenPopup(a5.Shell,function()
E=nil
L(false)
a5.Close()end)end
local function O(P)
C=g(a("TextButton",{Name="Keycap",Text="",RichText=true,AutoButtonColor=false,BackgroundTransparency=.84,BorderSizePixel=0,TextSize=11,Visible=not(aa.IsMobile and v and v.Type=="Toggle"),LayoutOrder=500,ZIndex=4},P),{BackgroundColor3="LensTint",TextColor3="TextPrimary",FontFace=a9.Bold.FontFace})
a0(C)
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
aa:SafeCallback(B.ChangedCallback,B.Value)
aa:SafeCallback(B.Changed,B.Value)
if aa._changed then
aa._changed()end
aa:UpdateKeybindFrame()end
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
task.spawn(T._ended)end end end))end
z:Mount(function()
O(u())end)
if v and B.SyncToggleState then
v._synced=true end
aj(i,B)
aa:UpdateKeybindFrame()
if w then
aa.Options[w]=B end
return B end end
local cn
do
local i=232
local j=i-24
local k=143
local l=16
local m=13
function cn()
local n={}
for o=0,6 do
aj(n,ColorSequenceKeypoint.new(o/6,Color3.fromHSV(o/6,1,1)))end
return ColorSequence.new(n)end
local function n(o)
local p=bS(o,14,4,6)
p.Size,p.Position=c(8,14),ag(0,.5)
return p end
local function o(p,q,r,s,t)
local u=a("UIScale",{Scale=1},q)
bN(p,function(v,w)
ac(u,h.Enter,{Scale=1.2})
return r()end,s,function()
ac(u,h.Leave,{Scale=1})end,t)end
bD.ColorPicker=function(p,q,r,s,t)
t=t or{}
local u=p.W
local v=p:Control{Type="ColorPicker",Value=t.Default or aq(1,1,1),Transparency=t.Transparency,Title=t.Title or(r and r.Text)or tostring(s),Callback=t.Callback,Changed=nil}
local w,x,y=v.Value:ToHSV()
local z,A,B
p:Mount(function()
z=a("TextButton",{Name="ColorOrb",Text="",AutoButtonColor=false,BackgroundTransparency=1,Size=c(22,22),LayoutOrder=600,ZIndex=4},q())
A=a("Frame",{AnchorPoint=ab(.5,.5),Position=ag(.5,.5),Size=c(20,20),BackgroundColor3=v.Value,BorderSizePixel=0,ZIndex=4},z)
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
local F=v.Transparency~=nil
local G=12+18+8+k+12+l+(F and l+8 or 0)+12+30+12
local H=a("Frame",{Name="ColorPanel",Size=c(i,0),ClipsDescendants=true},nil)
bk(H,12,30)
u:PlacePopup(H,z,8,G)
g(ao(H,{Text=v.Title,TextSize=13,Position=c(12,10),Size=d(1,-42,0,18),ZIndex=2}),{TextColor3="TextPrimary"})
c3(H,u)
local I=38
local J=a("Frame",{Position=c(12,I),Size=c(j,k),BorderSizePixel=0,ZIndex=2},H)
al(J,8)
local K=a("Frame",{Size=ag(1,1),BackgroundColor3=aq(1,1,1),BorderSizePixel=0,ZIndex=3},J)
al(K,8)
a("UIGradient",{Transparency=NumberSequence.new(0,1)},K)
local L=a("Frame",{Size=ag(1,1),BackgroundColor3=aq(0,0,0),BorderSizePixel=0,ZIndex=4},J)
al(L,8)
a("UIGradient",{Rotation=90,Transparency=NumberSequence.new(1,0)},L)
b.Cells(J,16,11,5,8)
local M=bS(J,m*2,9,6)
al(a("Frame",{Name="Color",Position=c(3,3),Size=d(1,-6,1,-6),BorderSizePixel=0,ZIndex=6},M),6)
I+=k+12
local N=a("Frame",{Position=c(12,I),Size=c(j,l),BackgroundColor3=aq(1,1,1),BorderSizePixel=0,ZIndex=2},H)
al(N,7)
a("UIGradient",{Color=cn()},N)
b.Cells(N,26,2,3,7)
local O=n(N)
I+=l+8
local P,Q
if F then
local R=a("Frame",{Position=c(12,I),Size=c(j,l),ZIndex=2},H)
a3(R,7)
local S=a("Frame",{Size=ag(1,1),BackgroundColor3=aq(1,1,1),BorderSizePixel=0,ZIndex=3},R)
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
local R=a("Frame",{Position=c(12,I),Size=c(30,30),BackgroundColor3=v.Value,BorderSizePixel=0,ZIndex=2},H)
al(R,8)
g(a("UIStroke",{Transparency=.4},R),{Color="Rim"})
local S=a("Frame",{Position=c(50,I),Size=c(j-38,30),ZIndex=2},H)
a3(S,8)
local T=g(a("TextBox",{BackgroundTransparency=1,Position=c(10,0),Size=d(1,-20,1,0),FontFace=bG,TextSize=13,TextXAlignment=an.Left,ClearTextOnFocus=false,ZIndex=3},S),{TextColor3="TextPrimary"})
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
local aP,bp,a5,a_
do
local i=aU*bU+26
local j=4
local k=1.2
local l={success={"check","Accent"},warning={"triangle-alert","Warning"},error={"circle-x","Danger"},info={"info","Accent"}}
a5,a_={},{}
local function m()
if aP and aP.Parent then
return aP end
local n=aa.ScreenGui
if not n then
if bp and bp.Parent then
n=bp else
n=a("ScreenGui",{Name="FishyUINotifications",ResetOnSpawn=false,IgnoreGuiInset=true,DisplayOrder=1001},nil)
b8(n)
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
q.Position=c(s.X+r.Holder.AbsoluteSize.X-f.HeaderReserve*r.Scale.Scale-4,s.Y+5)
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
local r=a5[1]
for s,t in ipairs(a5)do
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
local C=if B and B[2]~="Accent"then e[B[2]]else bb()
r+=1
local D=a("Frame",{Name="Toast",BackgroundTransparency=1,Size=d(1,0,0,0),LayoutOrder=r},x)
local E=a("TextButton",{Text="",AutoButtonColor=false,Size=d(1,0,0,0),AutomaticSize=Enum.AutomaticSize.Y,Position=A,BackgroundColor3=aq(1,1,1),BorderSizePixel=0,ZIndex=2},D)
al(E,14)
a("UIGradient",{Rotation=90,Color=bQ()},E)
a("UIStroke",{ApplyStrokeMode=Enum.ApplyStrokeMode.Border,Color=e.Rim,Transparency=bv()},E)
bO(E,14,.8,3)
local F=aM(E,u.Icon,nil,19,5)or aM(E,B and B[1],not B and tostring((u.Title or"")~=""and u.Title or u.Description)or nil,19,5)or aM(E,"bell",nil,19,5)
if F then
local G=a("Frame",{Name="Plate",Position=c(13,z and 6 or 13),Size=c(z and 28 or 36,z and 28 or 36),BackgroundColor3=C,BackgroundTransparency=.82,BorderSizePixel=0,ZIndex=4},E)
al(G,z and 8 or 10)
F.Position,F.ImageColor3,F.Parent=ag(.5,.5),C,G end
local G=a("Frame",{Name="Body",BackgroundTransparency=1,Size=d(1,0,0,z and 44 or 67),AutomaticSize=Enum.AutomaticSize.Y,ZIndex=3},E)
a("UIPadding",{PaddingLeft=ap(0,if not F then 13 elseif z then 50 else 59),PaddingRight=ap(0,13),PaddingTop=ap(0,z and 6 or 15),PaddingBottom=ap(0,z and 10 or 20)},G)
a("UIListLayout",{Padding=ap(0,1),SortOrder=Enum.SortOrder.LayoutOrder,VerticalAlignment=Enum.VerticalAlignment.Center},G)
local H,I
local function J()
local K,L=u.Title and u.Title~="",u.Description and u.Description~=""
if K then
H=H or ao(G,{TextSize=z and 13 or 14,Size=d(1,0,0,z and 15 or 18),TextColor3=e.TextPrimary,LayoutOrder=1,ZIndex=3})
H.Text=tostring(u.Title)end
if L then
I=I or ao(G,{FontFace=av,TextSize=z and 12 or 13,RichText=true,TextColor3=e.TextSecondary,TextWrapped=true,TextTruncate=Enum.TextTruncate.None,TextYAlignment=Enum.TextYAlignment.Top,Size=d(1,0,0,0),AutomaticSize=Enum.AutomaticSize.Y,LayoutOrder=2,ZIndex=3})
I.Text=tostring(u.Description)end
if H then
H.Visible=K end
if I then
I.Visible=L end end
J()
local K,L=cL(E,C,4)
K.AnchorPoint,K.Position=ab(0,1),d(0,13,1,z and-4 or-9)
local M=false
local N,O=os.clock(),false
local P,Q,R=aU,af(v/aU,0,86400),nil
aj(a5,w)
local S,T=tonumber(u.Steps),nil
w._lifetime=S and math.huge or v
local function U()
if not M then
ac(D,h.Move,{Size=d(1,0,0,E.AbsoluteSize.Y)})end end
w._changed=function()
if M then
return end
J()
task.defer(U)
if S then
local V=af((tonumber(u.Step)or 0)/ad(1,S),0,1)
L(ae(aU*V+.5))
if V==1 and not w._done then
w._done=true
R=as(ai(v,4),function()
w:Destroy()end)end end end
function w:Destroy()
if M then
return end
M=true
local V=table.find(a5,w)
if V then
table.remove(a5,V)end
if R then
pcall(task.cancel,R)end
ac(E,h.Leave,{Position=A})
as(h.Exit.Time,function()
ac(D,h.Move,{Size=d(1,0,0,0)})
local W=table.remove(a_,1)
if W then
W()end
if#a_>0 then
q()end
as(h.Move.Time,function()
D:Destroy()end)end)end
task.defer(function()
if M then
return end
U()
T=ac(E,h.Move,{Position=d()})
local function V()
if S then
return end
R=as(Q,function()
P-=1
L(ad(0,P))
if P<=0 then
R=nil
w:Destroy()else
V()end end)end
if S then
w._changed()elseif not O then
V()end
E.MouseEnter:Connect(function()
O=true
if R and not S then
pcall(task.cancel,R)end end)
E.MouseLeave:Connect(function()
if O and not M then
V()end
O=false end)
w._hurry=function()
if M or O or S then
return end
if R then
pcall(task.cancel,R)end
Q=ai(Q,ad(.05,k-(os.clock()-N))/P)
V()end
if#a_>0 then
q()end end)
E.InputBegan:Connect(function(V)
if not aK(V)or M then
return end
local W,X=V.Position,ab(math.sign(A.X.Offset),math.sign(A.Y.Offset))
local Y,Z=0,false
aT(V,function(_)
if M then
return end
local aB=_-W
Z=Z or ab(aB.X,aB.Y).Magnitude>f.TapSlop
if not Z then
return end
Y=aB.X*X.X+aB.Y*X.Y
if Y<0 then
Y=Y/(1-Y/24)end
if T then
T:Cancel()end
E.Position=c(ae(Y*X.X+.5),ae(Y*X.Y+.5))end,function(_,aB)
if M or aB and not Z then
return end
if not Z or not aB and(Y>90 or Y>8 and _:Dot(X)>500)then
return w:Destroy()end
T=ac(E,h.Move,{Position=d()})end)end)end
function aa:Notify(t,u)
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
if#a5<o()and#a_==0 then
s(self,t,v,w)
return w end
local function y()
s(self,t,v,w)end
aj(a_,y)
function w:Destroy()
local z=table.find(a_,y)
if z then
table.remove(a_,z)end end
q()
return w end
function aa:SetNotifySide(t)
self.NotifySide=t
if aP and aP.Parent then
p(aP)end end end
local bX,co,aB=420,16,14
local be=24
local cO,cp
do
local i,j=aq(1,1,1),aq()
local k,l,m=.88,.85,(be-1)/be
local function n(o,p)
if o>=m then
return aq(1-p,1-p,1-p)end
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
function cp(p,q,r,s,t,u,v,w,x)
local y=s/be
local z=a("Frame",{Name="ColorField",Position=c(q,r),Size=c(s,ae(y*t+.5)),BackgroundColor3=i,BorderSizePixel=0,ZIndex=u},p)
a("UIGradient",{Color=cn()},z)
local function A(B,C,D,E,F,G,H)
local I=a("Frame",{Name=B,BackgroundColor3=C,Position=D,Size=E,BorderSizePixel=0,ZIndex=F},z)
a("UIGradient",{Rotation=90,Transparency=G,Color=H},I)
return I end
A("Tint",i,d(),ag(1,.5),u+1,NumberSequence.new(1-k,1),b3)
A("Shade",j,ag(0,.5),ag(1,.5),u+1,NumberSequence.new(1,1-l),b3)
A("Greys",i,ag(m,0),ag(1-m,1),u+2,NumberSequence.new(0),ColorSequence.new(i,j))
b.Cells(z,be,t,u+3)
z.Active=true
bN(z,function(B,C)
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
local y=bZ().Keypoints
return x(y[1].Value,y[#y].Value)elseif v=="Popups"then
return x(e.PaneTop,e.PaneBottom)elseif v=="Accent"or v=="Toggles"or v=="Sliders"then
local y=aW().Keypoints
return x(y[1].Value,y[#y].Value)end
return w(e[({Sidebar="Deep",Cards="Deep",Buttons="LensTint",Fields="Field",Tabs="LensTint",Titles="TextPrimary",Text="TextSecondary",Small="TextMuted",Icons="Glyph",Knobs="Knob",Borders="Rim",Edge="EdgeMid",Shadow="Shadow"})[v]])end
local v={[0]="Right",[45]="Down right",[90]="Down",[135]="Down left",[180]="Left",[225]="Up left",[270]="Up",[315]="Up right"}
local w={{Name="Paint",Icon="palette"},{Name="Glass",Icon="sparkles"},{Name="Shape",Icon="hexagon"},{Name="Fonts"},{Name="Looks",Icon="user"}}
local function x()
local y,z=e.PaneMid:Lerp(e.Deep,e.CardFill),e.Accent
for A=1,20 do
if b.Contrast(z,y)>=4 then
break end
z=z:Lerp(e.TextPrimary,.12)end
return z end
function b.Hairline(y)
return g(a("UIStroke",{Transparency=.72,ApplyStrokeMode=Enum.ApplyStrokeMode.Border},y),{Color="Glyph"})end
function b.RingColor(y)
return b.Luminance(y)>.8 and Color3.fromRGB(52,52,60)or i end
local function y(z,A,B,C,D)
local E=bo(A,"")
if not E then
return nil end
return g(a("ImageLabel",{Name="Glyph",AnchorPoint=ab(.5,.5),BackgroundTransparency=1,Image=aZ(),ImageRectOffset=E,ImageRectSize=ab(aG,aG),Size=c(B,B),ZIndex=C},z),{ImageColor3=D})end
function cO(z)
local A,B,C,D=z.ScreenGui,z.Holder,z.Scale,z.Window
local E,F=1,"Window"
function z.OpenCustomize(G,H)
if z.Customizing then
if G then
z.Customizing.Show(G,H)end
return end
if not B.Visible or aa.Unloaded then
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
e[Z]=_ end
br(true,false,W)
if L then
L()end end
local W
local function X()
if N then
return end
N=a6.Heartbeat:Connect(function()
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
if bT()then
am.Apply()end
W=nil
V()
local _=J[#J]
if _ and b.Encode(_)==b.Encode(b.Current)then
table.remove(J)
P=nil
return end
b.Current.mine,b.Current.name=true,nil
aa.Theme=b.DEFAULT_NAME
b4()
aa:UpdateKeybindFrame()
O={}
local cP=O
as(.5,function()
if O~=cP then
return end
O=nil
b.Save()end)end
local function _(cP)
P=nil
aa:_showLook(cP,.3)
if L then
L(true)end
b.Save()end
local cP=a("Frame",{Name="Customize",AnchorPoint=ab(.5,.5),BackgroundTransparency=1,ZIndex=1},A)
local cQ=a("UIScale",{Scale=1},cP)
bj(cP,22,"ShadowTransparency",0)
local cR=a("Frame",{Name="Body",Size=ag(1,1),Active=true,ClipsDescendants=true,ZIndex=1},cP)
local cS=b9(cR,aa.CornerRadius,50,true)
local c8=a("Frame",{Name="Sheen",Size=d(1,0,.55,0),BackgroundColor3=i,BorderSizePixel=0,ZIndex=2},cR)
local c9=al(c8,aa.CornerRadius)
g(a("UIGradient",{Rotation=90},c8),{Transparency=cs})
local da=setmetatable({Scale=cQ,Holder=cP,PinControl=false},{__index=z})
function da:ShowTooltip()end
function da:HideTooltip()end
local function db(dc,dd,de,df,dg,dh,di,dj)
dj=dj or{}
return g(ao(dc,{Text=dd,TextSize=de,FontFace=dj.Bold and bg or av,TextXAlignment=dj.Align or an.Left,Position=c(df,dg),Size=c(dh,dj.Height or 18),ZIndex=dj.Z or 8},true),{TextColor3=di})end
local function dc(dd,de,df,dg,dh,di,dj,dk,dl)
dl=dl or{}
local dm=dl.Medium and"Medium"or"Bold"
local dn=g(a("TextButton",{Name="Link",Text=de,TextSize=df,AutoButtonColor=false,BackgroundTransparency=1,TextXAlignment=dl.Align or an.Left,TextTransparency=.08,Position=c(dg,dh),Size=c(di,dl.Height or 28),ZIndex=9},dd),{TextColor3=dj,FontFace=function()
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
local dl=g(a("TextButton",{Name=df,Text="",AutoButtonColor=false,BorderSizePixel=0,Position=c(dg,dh),Size=c(di,dj),ZIndex=8},de),{BackgroundColor3=function()
return b.Button.Color{}end,BackgroundTransparency=function()
return b.Button.Clear{}end})
am.Corner(dl,10,"ButtonCorner",9)
g(a("UIGradient",{},dl),aR("Buttons",90))
local dm=g(am.Border(dl,b.Button.Rim{}),{Color="Rim"})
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
bR(di,f.CardRadius)
return di end
local function df(dg,dh,di,dj)
di,dj=di or 14,dj or 12
local dk=g(a("Frame",{Name="Mark",AnchorPoint=ab(0,.5),Position=c(di,dj+11),Size=c(4,13),BorderSizePixel=0,ZIndex=8},dg),{BackgroundColor3="Accent"})
al(dk,2)
return db(dg,dh,15,di+12,dj,150,"TextPrimary",{Bold=true,Height=22})end
local dg=a("Frame",{Name="Head",BackgroundTransparency=1,Size=d(1,0,0,0),ZIndex=5},cR)
local dh=a("Frame",{Name="Foot",BackgroundTransparency=1,AnchorPoint=ab(0,1),Position=ag(0,1),Size=d(1,0,0,56),ZIndex=5},cR)
local di
local dj=a("TextButton",{Name="PaintCover",Text="",AutoButtonColor=false,BackgroundTransparency=1,Size=ag(1,1),Visible=false,ZIndex=4},z.Overlay)
local dk=a("Frame",{Name="PaintRing",BackgroundTransparency=1,Visible=false,ZIndex=6},z.Overlay)
local dl=al(dk,12)
local dm=g(a("UIStroke",{Thickness=2,Transparency=1},dk),{Color="TextPrimary"})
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
dl.CornerRadius=ap(0,(dt and aa.CornerRadius or dy and dy.CornerRadius.Offset or 6)+du)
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
bN(dv,function(dA,dB)
dz=K
dz.ScrollingEnabled=false
return dw(dA,dB)end,dx,function()
dz.ScrollingEnabled=true
dy()end)end
local function dv(dw,dx,dy,dz,dA,dB,dC,dD)
local dE=a("Frame",{Name="Segments",Position=c(dx,dy),Size=c(dz,dA),ZIndex=4},dw)
a3(dE,8)
local dF=(dz-6)/#dB
local dG=a("Frame",{Name="Choice",BackgroundTransparency=1,Position=c(3,3),Size=c(dF,dA-6),ZIndex=5},dE)
aY(dG,6,5,false,true)
local dH,dI={},1
for dJ,dK in ipairs(dB)do
local dL=a("TextButton",{Name="Segment",Text="",AutoButtonColor=false,BackgroundTransparency=1,Position=c(3+(dJ-1)*dF,0),Size=d(0,dF,1,0),ZIndex=8},dE)
dH[dJ]=db(dL,dK,12,0,0,dF,function()
return dI==dJ and e.TextPrimary or e.TextMuted end,{Align=an.Center,Height=dA})
if dC then
g(dH[dJ],{FontFace=function()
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
local dI=af(ae((dx-dC-8-dH)/dD),4,14)
local dJ=de(dw,0,ae(dH+dI*dD+.5))
dJ.Active=true
local dK=df(dJ,"")
local dL={}
local dM=1
local dN=b.PartNamed[F]
local dO=aD()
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
dU=cp(dJ,14,dE,dz,dI,4,function(dZ,d_,d0)
Y()
local d1=dU.AbsoluteSize
for d2,d3 in ipairs(dV)do
local d4,d5=(d3.Position.X.Scale-d_)*d1.X,(d3.Position.Y.Scale-d0)*d1.Y
if d2~=dM and d4*d4+d5*d5<(13*cQ.Scale)^2 then
dM=d2
L()
return end end
ar"Press"
dY(dZ,d_,d0)end,dY,function()
dX=nil
Z()end)
local dZ=dE+ae(dI*dD+.5)+dF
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
d6.angle=(ae(d6.angle/45+.5)*45+45)%360
ar"Tick"
Z()end)
bN(d_,function(d5)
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
d7.position=af(d5,0,1)
table.sort(d6,function(d8,d9)
return d8.position<d9.position end)
dM=table.find(d6,d7)
X()end,Z)
local d5,d6,d7,d8,d9,ea
local eb=dZ+dG+(dA and 1 or 4)
d5=g(a("TextBox",{Name="Hex",BackgroundTransparency=1,ClearTextOnFocus=false,Text="",TextSize=13,TextXAlignment=an.Left,Position=c(14,eb),Size=c(74,26),ZIndex=9},dJ),{TextColor3="TextPrimary",FontFace=function()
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
Z()end,{Height=26,Align=an.Right})
ea=db(dJ,"",12,dz-84,eb,98,"TextMuted",{Align=an.Right,Height=26})
local ec=de(dw,dJ.Size.Y.Offset+8,dC)
local ed=a("ScrollingFrame",{Name="Parts",BackgroundTransparency=1,BorderSizePixel=0,Size=ag(1,1),CanvasSize=c(#b.Parts*62+12,0),ScrollBarThickness=0,ScrollingDirection=Enum.ScrollingDirection.X,ZIndex=4},ec)
local ee=g(a("UIStroke",{Thickness=2.5,ApplyStrokeMode=Enum.ApplyStrokeMode.Border}),{Color="Accent"})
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
local eo=g(a("Frame",{Name="Dab",AnchorPoint=ab(.5,0),Position=d(.5,0,0,dA and 7 or 10),Size=c(dB,dB),BorderSizePixel=0,ZIndex=6},en),{BackgroundColor3=function()
if el.Fill then
return i end
local eo=b.Painted[el.Key]
return eo and eo.Color or u(el.Key)[1].color end})
if el.Fill then
g(a("UIGradient",{},eo),{Color=function()
local ep=b.Painted[el.Key]
return ep and ep.Sequence or b.Sequence(u(el.Key))end,Rotation=function()
local ep=b.Painted[el.Key]
return ep and ep.Angle or 0 end})end
al(eo,dB*.3)
local ep=db(en,el.Name,11,0,(dA and 9 or 13)+dB,62,function()
return dN==el and e.TextPrimary or e.TextMuted end,{Align=an.Center,Height=16})
en.MouseButton1Click:Connect(function()
ar"Press"
ej(el.Key)end)
ef[el]={Dab=eo,Name=ep,Line=b.Hairline(eo)}end
L=function()
local ek,el=dP()
dM=af(dM,1,#ek)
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
dO(ea,"Text",v[ae(ep+.5)]or"")
dO(ea,"Visible",em)
if ei~=dN then
ei=dN
ee.Parent=ef[dN].Dab
for er,es in pairs(ef)do
es.Line.Enabled=dN~=er
es.Name.TextColor3=dN==er and e.TextPrimary or e.TextMuted end end end
local function ek(el)
if s(z.MinimizeButton,el)then
return aa:Toggle(false)end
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
local dy=ch(da)
dy.Scope.hidden,dy.Attach,dy.Schedule=false,function()end,function()end
local dz=bE(da,dy)
dz.Frame=dx
return dz end
local function dx(dy,dz,dA)
local dB=a("Frame",{Name="Card",Position=c(aB,0),Size=d(1,-aB*2,0,0),AutomaticSize=Enum.AutomaticSize.Y,ZIndex=3},dy)
bR(dB,f.CardRadius)
a("UIPadding",{PaddingTop=ap(0,12),PaddingBottom=ap(0,14),PaddingLeft=ap(0,14),PaddingRight=ap(0,14)},dB)
bd(dB,dA)
local dC=dw(dB)
local dD=a("Frame",{Name="Title",BackgroundTransparency=1,Size=d(1,0,0,22),LayoutOrder=dC:NextOrder()},dB)
df(dD,dz,0,0)
return dC end
local function dy(dz,dA,dB,dC,dD)
local dE=af(ae((dB-26-22-#dC*44-(dD and 30 or 0))/(#dC+(dD and 1 or 0))),10,16)
local dF=dx(dz,dA,dE)
local dG,dH={},false
for dI,dJ in ipairs(dC)do
local dK,dL=dJ[1],b.Settings[dJ[1]]
local dM=b.Setting(dK)or aa.CornerRadius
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
dL:SetValue(b.Setting(dK)or aa.CornerRadius)end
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
local dI=ae((dE-(dG-1)*dH)/dG)
local dJ=42
local dK=math.ceil(#bz/dG)
local dL=de(dB,0,40+dK*(dJ+dH)+6)
df(dL,"Font")
local dM,dN={},{}
for dO,dP in ipairs(bz)do
local dQ=g(a("TextButton",{Name="Face",Text="",AutoButtonColor=false,BackgroundTransparency=.92,BorderSizePixel=0,Position=c(14+(dO-1)%dG*(dI+dH),40+(dO-1)//dG*(dJ+dH)),Size=c(dI,dJ),ZIndex=4},dL),{BackgroundColor3="LensTint"})
am.Corner(dQ,9,"ButtonCorner",9)
dM[dP.Name]=g(a("UIStroke",{ApplyStrokeMode=Enum.ApplyStrokeMode.Border},dQ),{Color=function()
return aa.FontFamily==dP.Name and e.Accent or e.Rim end})
dN[dO]=db(dQ,"Aa",18,0,3,dI,"TextPrimary",{Align=an.Center,Height=22})
g(dN[dO],{FontFace=function()
return bA(dP,ai(900,b.Setting"Weight"+200))end})
local dR=db(dQ,dP.Name,dP.Label or 10,0,25,dI,"TextMuted",{Align=an.Center,Height=13})
g(dR,{FontFace=function()
return bA(dP,500)end})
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
return b.Fonts[aa.FontFamily]end
local function dT()
local dU=dS()
if dR~=dU.Weights then
dR=dU.Weights
if dP then
dP:Destroy()end
local dV={}
for dW,dX in ipairs(dU.Weights)do
dV[dW]=#dU.Weights<=4 and ce[dX]or"Aa"end
dP,dQ=dv(dO,90,11,dE-76,30,dV,function(dW)
return bA(dU,dU.Weights[dW])end,function(dW)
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
local d0=af(ae((dC-d_-46-38)/dZ),3,8)
local d1=de(dB,d_,ae(46+d0*dZ+.5)+38)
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
d6=cp(d1,14,46,dE,d0,4,function(ea,eb,ec)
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
local eb=46+ae(d0*dZ+.5)+4
local ec=dc(d1,"Reset",13,14+dE-44,eb,44,"TextMuted",function()
Y()
for ec,ed in ipairs(dA)do
if d2==1 or d2==ec+1 then
b.Current.paint[ed]=nil end end
Z()end,{Height=30,Align=an.Right})
local ed=dw(a("Frame",{Name="Readable",BackgroundTransparency=1,Position=c(14,eb),Size=c(206,30),ZIndex=9},d1))
local ee=dz(ed,"Keep text readable","raw")
ed.Host:Build()
L=function(ef)
if ef then
dT()
dU()
for eg,eh in pairs(dM)do
local ei=aa.FontFamily==eg
eh.Thickness,eh.Transparency=ei and 2 or 1,ei and 0 or.75
eh.Color=ei and e.Accent or e.Rim end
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
local dD=ae((dC-12)/2)
local dE=ae(dD*.52)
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
g(dQ,{Color=bZ,Rotation=aR("Window",115).Rotation})
g(a("UIStroke",{Thickness=2,ApplyStrokeMode=Enum.ApplyStrokeMode.Border},dP),{Color="Accent"})else
a("UIStroke",{Color=dK.Rim,Transparency=.6,ApplyStrokeMode=Enum.ApplyStrokeMode.Border},dP)end
local function dR(dS,dT,dU,dV,dW,dX,dY)
local dZ=a("Frame",{Position=ag(dS,dT),Size=ag(dU,dV),BackgroundColor3=dK[dW]or i,BackgroundTransparency=dX,BorderSizePixel=0,ZIndex=5},dP)
if dM and dK[dW]then
g(dZ,{BackgroundColor3=dW})end
if dY then
al(dZ,dY)end
return dZ end
for dS=0,2 do
dR(.06,.14+dS*.17,.17,.08,dS==0 and"LensTint"or"Glyph",dS==0 and.4 or.7,3)end
local dS=dR(.29,.1,.65,.8,"Deep",.5,8)
if dM then
g(dS,{BackgroundColor3=function()
return b.Painted.Cards and b.Painted.Cards.Color or e.Deep end})elseif dL.Cards then
dS.BackgroundColor3=dL.Cards.Color end
for dT,dU in ipairs{{.34,.4},{.8,.1}}do
local dV=a("UIGradient",{Color=dN},dR(dU[1],.24,dU[2],.13,nil,0,4))
if dM then
g(dV,{Color=aW})end end
for dT=0,1 do
dR(.34,.5+dT*.16,.34-dT*.1,.06,"TextPrimary",.35,2)end
local dT=db(dB,dH.name,13,dO.X.Offset+2,dO.Y.Offset+dE+6,dD-62,"TextPrimary",{Bold=true})
aj(dF,dP)
aj(dF,dT)
if dM then
aj(dF,db(dB,"In use",12,dO.X.Offset+dD-62,dO.Y.Offset+dE+6,60,x,{Align=an.Right}))else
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
L(true)end,{Medium=true,Align=an.Right,Height=26}))end end
local dH=de(dB,0,136)
local dI=dC-28
local function dJ(dK,dL,dM,dN,dO)
local dP=g(a("TextBox",{Name=dL,BackgroundTransparency=1,ClearTextOnFocus=false,Text="",PlaceholderText=dM,TextSize=13,TextXAlignment=an.Left,ClipsDescendants=true,Position=c(14,dK),Size=c(dI-112,36),ZIndex=8},dH),{TextColor3="TextPrimary",PlaceholderColor3="TextMuted",FontFace=function()
return aw.Medium end})
local dQ
dQ=dc(dH,dN,13,14+dI-108,dK,108,x,function()
dO(dP,dQ)end,{Align=an.Right,Height=36})
g(a("Frame",{Position=c(14,dK+37),Size=d(1,-28,0,1),BackgroundTransparency=.85,BorderSizePixel=0,Visible=dK<80,ZIndex=5},dH),{BackgroundColor3="Rim"})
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
g(dG,{[dH]=dI})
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
K=a("ScrollingFrame",{Name="Page",BackgroundTransparency=1,BorderSizePixel=0,Position=c(0,dL),Size=d(1,0,0,dM),CanvasSize=d(),AutomaticCanvasSize=dG~=5 and Enum.AutomaticSize.Y or Enum.AutomaticSize.None,ScrollingDirection=Enum.ScrollingDirection.Y,ScrollingEnabled=dG~=1,ScrollBarThickness=dG~=1 and 3 or 0,ScrollBarImageTransparency=.5,ZIndex=5},cR)
g(K,{ScrollBarImageColor3="Glyph"})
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
local dO=g(a("Frame",{AnchorPoint=ab(.5,.5),Position=ag(.5,.5),Size=c(13,2),Rotation=dN,BorderSizePixel=0,ZIndex=9},dL),{BackgroundColor3="TextPrimary"})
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
local dO=aY(dN,f.TabRadius,5,true,true)
dB=bn(dN,dO,{Axis="X",Width=dK,MaxStretch=26,StretchPerSpeed=.04,Squash=3,PressX=4,PressY=2})
for dP,dQ in ipairs(w)do
local dR=a("TextButton",{Name=dQ.Name,Text="",AutoButtonColor=false,BackgroundTransparency=1,Position=c(aB+(dP-1)*dK,dL),Size=c(dK,dM),ZIndex=8},dg)
local dS={Icon=dQ.Icon and y(dR,dQ.Icon,19,9,"Glyph")}
if not dQ.Icon then
dS.Icon=db(dR,"Aa",16,0,0,40,"Glyph",{Align=an.Center,Bold=true,Height=20,Z=9})
dS.Icon.AnchorPoint=ab(.5,.5)end
if dS.Icon then
dS.Icon.Position=d(.5,0,dH and.5 or 0,dH and 0 or 17)end
if not(dH and dS.Icon)then
dS.Label=db(dR,dQ.Name,12,0,0,dK,"TextMuted",{Align=an.Center,Bold=true,Z=9})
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
db(dd(dh,dQ,aB+dR,6,dS,38,dT),dQ,13,0,0,dS,"TextPrimary",{Bold=true,Align=an.Center,Height=38,Z=9})end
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
local dR=g(a("TextButton",{Name="Done",Text="Done",TextSize=14,AutoButtonColor=false,BorderSizePixel=0,BackgroundColor3=i,AnchorPoint=ab(1,0),Position=d(1,-aB,0,6),Size=c(dQ,38),ZIndex=8},dh),{FontFace=function()
return aw.Bold end})
dR.Text=""
am.Corner(dR,10,"ButtonCorner",9)
b.Hairline(dR)
g(a("UIGradient",{},dR),{Color=aW})
db(dR,"Done",13,0,0,dQ,aC,{Bold=true,Align=an.Center,Height=38,Z=9})
dR.MouseButton1Click:Connect(function()
ar"Close"
z.Customizing.Close()end)end
function T(dH)
local dI,dJ=aS(),cA()
local dK,dL=B.Size.X.Offset,B.Size.Y.Offset
local dM=af(dL,560,640)
local dN=ai(1,dI.X*.96/(dK+co+bX),dI.Y*f.ViewportFill/ad(dL,dM))*aa.DPIScale
local dO=aF.TouchEnabled and not aF.KeyboardEnabled
local dP,dQ,dR
if dN>=(dO and.78 or.6)then
local dS=(dI.X-(dK+co+bX)*dN)/2
dP={kind="wide",width=bX,height=dM,header=60,tabs=50,scale=dN,at=ab(dS+(dK+co+bX/2)*dN,dI.Y/2)}
dQ,dR=ab(dS+dK*dN/2,dI.Y/2),dN elseif dI.X>dI.Y then
local dS,dT=af(ae(dI.X*.45),300,400),ai(dI.Y-24,560)
local dU,dV=dI.X-dS-36,dI.Y-dJ-12
dP={kind="side",width=dS,height=dT,header=0,tabs=46,scale=1,at=ab(dI.X-12-dS/2,dI.Y/2)}
dR=ai(dU/dK,dV/dL)
dQ=ab(12+dU/2,dJ+dV/2)else
local dS,dT=ai(dI.X-16,460),af(ae(dI.Y*.56),380,520)
local dU=dI.Y-dJ-dT-24
dP={kind="tall",width=dS,height=dT,header=0,tabs=58,scale=1,at=ab(dI.X/2,dI.Y-8-dT/2)}
dR=ai((dI.X-20)/dK,dU/dL)
dQ=ab(dI.X/2,dJ+4+dU/2)end
local dS=not di or di.kind~=dP.kind or di.width~=dP.width or di.height~=dP.height
di=dP
cP.Size=c(dP.width,dP.height)
local dT={Position=c(dQ.X,dQ.Y)}
if dH then
B.Position,C.Scale=dT.Position,dR
cP.Position,cQ.Scale=c(dP.at.X,dP.at.Y),dP.scale else
ac(B,h.Move,dT)
ac(C,h.Move,{Scale=dR})
local dU=dP.kind=="tall"and ab(0,60)or ab(60,0)
cP.Position,cQ.Scale=c(dP.at.X+dU.X,dP.at.Y+dU.Y),dP.scale*.94
ac(cP,h.Move,{Position=c(dP.at.X,dP.at.Y)})
ac(cQ,h.Move,{Scale=dP.scale})end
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
cS.Corner.CornerRadius,c9.CornerRadius=ap(0,dH),ap(0,dH)
cS.Specular.Size=d(1,-dH*4,0,1)
cS.Edge.SliceScale=ad(dH,1)/f.SliceBaseRadius end,Close=function(dH)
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
cP:Destroy()
return end
as(h.Move.Time,function()
if not z.Customizing then
z.CustomizeHome=nil end end)
z.GoingHome=ac(B,h.Move,{Position=dJ})
ac(C,h.Move,{Scale=dI})
ac(cQ,h.Exit,{Scale=cQ.Scale*.9})
ac(cP,h.Exit,{Position=cP.Position+(di.kind=="tall"and c(0,di.height+40)or c(di.width+60,0))})
as(h.Exit.Time,function()
cP:Destroy()end)end}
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
local k=bo("palette","")
if k then
return g(a("ImageLabel",{Name="Glyph",AnchorPoint=ab(.5,.5),Position=ag(.5,.5),Size=c(17,17),BackgroundTransparency=1,Image=aZ(),ImageRectOffset=k,ImageRectSize=ab(aG,aG),ZIndex=j},i),{ImageColor3="TextPrimary"})end
for l=-1,1 do
al(g(a("Frame",{AnchorPoint=ab(.5,.5),Position=d(.5,l*6,.5,l==0 and-3 or 2),Size=c(5,5),BorderSizePixel=0,ZIndex=j},i),{BackgroundColor3=l==0 and"TextPrimary"or"Accent"}),3)end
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
local p=a("TextButton",{Name="Ramp",Text="",AutoButtonColor=false,AnchorPoint=ab(0,1),Position=d(0,0,1,0),Size=d(1,0,0,20),BackgroundColor3=aq(1,1,1),BorderSizePixel=0,ZIndex=2},n)
am.Bind(a("UICorner",{},p),bW)
g(a("UIGradient",{},p),{Color=aW})
local q=g(am.Border(p,.6),{Color="Rim"})
p.MouseEnter:Connect(function()
ac(q,h.Hover,{Transparency=.25})
ar"Hover"end)
p.MouseLeave:Connect(function()
ac(q,h.Leave,{Transparency=.6})end)
p.MouseButton1Click:Connect(function()
o:Open()end)
cj(k,p,function()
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
local cP,cQ,cR,cS
local c9={Title="",Footer="",Icon=nil,Position=c(6,6),Size=c(760,600),AutoShow=true,Center=true,AlwaysOnTop=false,CornerRadius=14,NotifySide="Right",ShowCustomCursor=true,ToggleKeybind=Enum.KeyCode.RightControl,Brand="Fishy Studios",Theme=nil,ThemeSelect=nil,Blur=false,Bubble=true,Satellites=false,BubbleText=nil}
function aa:CreateWindow(i)
i=b6(c9,i)
self.CornerRadius=i.CornerRadius
self.NotifySide=i.NotifySide
self.ShowCustomCursor=i.ShowCustomCursor
self.ToggleKeybind=i.ToggleKeybind
c5()
cg()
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
b4()
local k={AlwaysOnTop=i.AlwaysOnTop,Tabs={},ActiveTab=nil,OnTabOrderChanged=nil,OnThemeChanged=nil}
local l={Info=i,Window=k,Found={}}
self.Window=k
local m=b7()
local n=aa.IsMobile and ai(m.X,m.Y)<600
l.Phone,l.Shape=n,n and(m.X>m.Y and"side"or"up")or"desk"
if n then
f.SidebarWidth,f.HeaderButton,f.PageHeaderHeight,f.FooterHeight,f.PagePadding=172,36,48,0,10
f.HeaderReserve=8+f.HeaderButtons*f.HeaderButton+8 end
local o=b7()
local p=ab(i.Size.X.Scale*o.X+i.Size.X.Offset,i.Size.Y.Scale*o.Y+i.Size.Y.Offset)
p=ab(ad(p.X,f.MinWindow.X),ad(p.Y,f.MinWindow.Y))
local q=a("ScreenGui",{Name="FishyUI",ResetOnSpawn=false,IgnoreGuiInset=true,ClipToDeviceSafeArea=false,ZIndexBehavior=Enum.ZIndexBehavior.Sibling,DisplayOrder=i.AlwaysOnTop and 1000 or 100},nil)
self.ScreenGui=q
local r=a("Frame",{Name="Window",BackgroundTransparency=1,AnchorPoint=ab(.5,.5),Position=i.Center and ag(.5,.5)or(i.Position+c(p.X/2,p.Y/2)),Size=c(p.X,p.Y),Visible=false,ZIndex=1},q)
local s=a("UIScale",{Scale=1},r)
bj(r,22,"ShadowTransparency",0)
local t=a("Frame",{Name="Main",Size=ag(1,1),ClipsDescendants=true,ZIndex=1},r)
local u=b9(t,i.CornerRadius,50,true)
local v=a("Frame",{Name="Sheen",Size=d(1,0,.55,0),BackgroundColor3=aq(1,1,1),BorderSizePixel=0,ZIndex=2},t)
local w=al(v,i.CornerRadius)
g(a("UIGradient",{Rotation=90},v),{Transparency=cs})
l.ScreenGui,l.Holder,l.Scale,l.Main=q,r,s,t
local x=a("Frame",{Name="Overlay",BackgroundTransparency=1,Size=ag(1,1),ZIndex=150},r)
local y=a("TextButton",{Name="Scrim",Text="",AutoButtonColor=false,BackgroundTransparency=1,Position=c(-4000,-4000),Size=d(1,8000,1,8000),Visible=false,ZIndex=1},x)
l.Overlay=x
local z
function l:OpenPopup(A,B,C)
if z then
l:ClosePopup()end
l:HideTooltip()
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
local D=C+aS()/s.Scale
return ad(0,C.X),ad(0,C.Y),ai(r.Size.X.Offset,D.X),ai(r.Size.Y.Offset,D.Y)end
function l:PlacePopup(C,D,E,F,G)
local H=l:ToLocal(D.AbsolutePosition)
local I=D.AbsoluteSize/s.Scale
local J=C.Size.X.Offset
local K,L,M,N=B()
if G and N-ad(L,f.PageHeaderHeight)>=F+16 then
L=ad(L,f.PageHeaderHeight)end
local O=J>=I.X-1 and H.X or(H.X+I.X-J)
local P=f.PagePadding
O=ai(af(O,K+P,ad(K+P,M-J-P)),ad(M-J-P,P))
local Q=H.Y+I.Y+E
if Q+F>N-8 and H.Y-E-F>L+8 then
C.AnchorPoint=ab(0,1)
C.Position=c(O,ad(L+F+8,ai(H.Y-E,N-8)))else
C.AnchorPoint=ab(0,0)
C.Position=c(O,ai(af(Q,L+8,ad(L+8,N-F-8)),ad(N,F+16)-F-8))end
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
F=cv{{C,"BackgroundTransparency","PopupClear"},{H.Border,"Transparency","BorderTransparency"},{H.Specular,"BackgroundTransparency"},{H.Edge,"ImageTransparency","EdgeTransparency"},{D,"TextTransparency"}}end
local H,I,J=nil,0,0
function l:ShowTooltip(K,L)
H=K
I+=1
local M=I
as(os.clock()-J<.3 and.05 or.35,function()
if M~=I or H~=K or not K.Parent or next(bM)then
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
local U=T+12+b5(L,12,N)+8>l:ToLocal(q.AbsolutePosition+aS()).Y
C.AnchorPoint=ab(0,U and 1 or 0)
C.Position=c(af(O.X,Q+8,ad(Q+8,S-N-26)),U and O.Y-6 or T)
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
local K=a("Frame",{Name="BrandHeader",BackgroundTransparency=1,Position=c(f.SidebarInset+8,14),Size=d(0,f.SidebarWidth-f.SidebarInset*2-8,0,f.BrandHeight-14),ZIndex=6},t)
local L=i.Brand~=""
local M=g(ao(K,{Name="Title",Text=i.Title~=""and i.Title or"FishyUI",TextSize=16,AnchorPoint=ab(0,.5),Position=d(0,0,.5,L and-8 or 0),Size=d(1,0,0,20),ZIndex=6}),{TextColor3="TextPrimary"})
if L then
g(ao(K,{Name="Brand",Text=i.Brand,FontFace=av,TextSize=11,AnchorPoint=ab(0,.5),Position=d(0,0,.5,10),Size=d(1,0,0,14),ZIndex=6}),{TextColor3="TextMuted"})end
local N=f.BrandHeight+12
local O=a("ScrollingFrame",{Name="Sidebar",BackgroundTransparency=1,BorderSizePixel=0,Position=c(f.SidebarInset,N),Size=d(0,f.SidebarWidth-f.SidebarInset*2,1,-(N+f.FooterHeight+6)),CanvasSize=d(),ScrollBarThickness=0,ScrollingDirection=Enum.ScrollingDirection.Y,ZIndex=5},t)
local P=g(a("Frame",{Name="SidePlate",Position=c(8,8),Size=d(0,f.SidebarWidth-12,1,-16),BorderSizePixel=0,ZIndex=1},t),{BackgroundColor3=cD"Sidebar",BackgroundTransparency=function()
return b.Painted.Sidebar and.2 or 1-e.CardFill*.84 end})
am.Corner(P,10,"CardCorner",12)
g(a("UIGradient",{},P),aR("Sidebar",90))
local Q=a("Frame",{Name="Content",BackgroundTransparency=1,Position=c(f.SidebarWidth,0),Size=d(1,-f.SidebarWidth,1,-f.FooterHeight),ClipsDescendants=true,ZIndex=5},t)
local R=a("Frame",{Name="DragLayer",BackgroundTransparency=1,Size=ag(1,1),ZIndex=100},r)
l.Sidebar,l.Content,l.DragLayer=O,Q,R
local S=g(ao(t,{Name="Footer",Text=i.Footer,FontFace=av,TextSize=11,AnchorPoint=ab(0,1),Visible=not n,ZIndex=15}),{TextColor3="TextMuted"})
local function T()
if n then
return end
local U=f.SidebarWidth-f.SidebarInset*2-12
local V=az(S.Text,11,Enum.Font.GothamMedium)<=U
S.TextXAlignment=V and an.Left or an.Center
S.Position=V and d(0,f.SidebarInset+8,1,-14)or d(0,f.SidebarWidth,1,0)
S.Size=V and c(U,18)or d(1,-f.SidebarWidth-30,0,f.FooterHeight)
Q.Size=d(1,-f.SidebarWidth,1,V and-8 or-f.FooterHeight)end
T()
local U=a("TextButton",{Name="ResizeGrip",Text="",AutoButtonColor=false,BackgroundTransparency=1,AnchorPoint=ab(1,1),Position=d(1,-5,1,-5),Size=c(f.ResizeGrip,f.ResizeGrip),Visible=not n,ZIndex=25},t)
local V={}
for W,X in ipairs{{center=ab(9.5,9.5),size=ab(9,1.5),rotation=45},{center=ab(10.75,13),size=ab(5,1.5),rotation=0},{center=ab(13,10.75),size=ab(1.5,5),rotation=0}}do
aj(V,g(a("Frame",{AnchorPoint=ab(.5,.5),Position=c(X.center.X,X.center.Y),Size=c(X.size.X,X.size.Y),Rotation=X.rotation,BackgroundTransparency=.35,BorderSizePixel=0,ZIndex=26},U),{BackgroundColor3="Glyph"}))end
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
if not aK(Y)or l.Customizing then
return end
W=true
X(true)
local Z,_,da,db=Y.Position,r.Position,r.Size.X.Offset,r.Size.Y.Offset
aT(Y,function(dc)
local dd=s.Scale
local de=aS()
local df=dc-Z
local dg=af(da+df.X/dd,f.MinWindow.X,ad(f.MinWindow.X,de.X*f.ViewportFill/dd))
local dh=af(db+df.Y/dd,f.MinWindow.Y,ad(f.MinWindow.Y,de.Y*f.ViewportFill/dd))
r.Size=c(dg,dh)
r.Position=l.KeepInReach(d(_.X.Scale,_.X.Offset+(dg-da)*dd/2,_.Y.Scale,_.Y.Offset+(dh-db)*dd/2),dd)end,function()
W=false
X(false)end)end)
local function Y(Z)
local _,da=aS(),r.Size
return(f.HeaderReserve+f.Grip-da.X.Offset)*Z,_.X-(f.SidebarInset+8+f.Grip)*Z,n and 6 or af(_.Y-da.Y.Offset*Z,0,cA()),_.Y-(K.Position.Y.Offset+30)*Z end
local function Z(_,da)
local db=aS()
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
self.seen=dd and d(dc.X.Scale,ae(self.x+.5),dc.Y.Scale,ae(self.y+.5))or dc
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
df=ab(af(df.X,-750,750),af(df.Y,-750,750))
local dj=l.KeepInReach(r.Position+c(df.X*.08,df.Y*.08),s.Scale)
dj=d(dj.X.Scale,ae(dj.X.Offset+.5),dj.Y.Scale,ae(dj.Y.Offset+.5))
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
_.seen=nil
local dg,dh=df.Position,r.Position
local di,dj=Z(dh,s.Scale)
local dk,dl,dm,dn=Y(s.Scale)
dm,dn=ai(dm,dj)-dj,ad(dn,dj)-dj
local dp=false
aT(df,function(dq)
local dr=dq-dg
dp=dp or dr.Magnitude>2
local ds=af(dr.Y,dm,dn)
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
aT(dg,function(dk)
dj=dk.Y-di
r.Position=dh+c(0,dj>0 and dj or-db(-dj,10))end,function(dk)
if dk.Y>-200 and(dj>90 or dj>12 and dk.Y>700)then
l.AfterPour=function()
r.Position=dh end
aa:Toggle(false)elseif dj~=0 then
da(dh,dk,at.Move)end end)end
function l.Arrange()
if not n then
return end
local dg=aS()
local dh=dg.Y>dg.X
local di=dh and"up"or"side"
if dh then
de=af((dg.X-12)/322,1,1.25)
local dj=ai(dg.Y*.72,640)
r.Size=c(ae((dg.X-12)/de),ae(dj/de))
r.Position=d(.5,0,1,-ae(dj/2)-4)else
de=af((dg.X-16)/636,1,1.25)
local dj,dk=ai(dg.X-16,820),dg.Y-12
r.Size=c(ae(dj/de),ae(dk/de))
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
df=g(a("Frame",{Name="Grabber",AnchorPoint=ab(.5,0),Position=d(.5,0,0,6),Size=c(34,4),BackgroundTransparency=.5,BorderSizePixel=0,ZIndex=22},t),{BackgroundColor3="Rim"})
al(df,2)end else
local dk=bf.TopbarInset
local dl,dm=(dg.X-r.Size.X.Offset*de)/2,6
local dn=if dk.Min.X>dl+20 then ad(0,(dk.Max.Y-dm)/de-8)else 0
local dp=f.BrandHeight+2+dn
K.Position=c(f.SidebarInset+8,10+dn)
O.Position,O.Size=c(f.SidebarInset,dp),d(0,f.SidebarWidth-f.SidebarInset*2,1,-dp-14)
O.ScrollingDirection=Enum.ScrollingDirection.Y
P.Position,P.Size=c(8,8),d(0,f.SidebarWidth-12,1,-16)
Q.Position,Q.Size=c(f.SidebarWidth,0),d(1,-f.SidebarWidth,1,0)
dj=ad(0,math.ceil((dk.Min.X-dl)/de)-f.SidebarWidth-f.PagePadding)end
l.TitleIndent=dj
if df then
df.Visible=dh end
for dk,dl in ipairs{l.MinimizeButton,l.CustomizeButton,l.SearchButton}do
dl.Position=d(1,dl.Position.X.Offset,0,dh and 14 or 6)end
l.HeaderKey.Position=d(1,-10,0,dh and 17 or 9)
if l.ArrangeTabs then
l.ArrangeTabs()end end
local dg=g(a("Frame",{Name="HeaderKey",AnchorPoint=ab(1,0),Position=d(1,n and-10 or-14,0,14),Size=c(f.HeaderButtons*f.HeaderButton-(n and 4 or 0),30),BackgroundTransparency=.88,BorderSizePixel=0,ZIndex=19},t),{BackgroundColor3="LensTint"})
al(dg,10)
g(a("UIStroke",{Transparency=.7},dg),{Color="Rim"})
for dh=1,f.HeaderButtons-1 do
g(a("Frame",{Name="Split",Position=d(dh/f.HeaderButtons,0,0,8),Size=d(0,1,1,-16),BackgroundTransparency=.8,BorderSizePixel=0,ZIndex=20},dg),{BackgroundColor3="Rim"})end
l.HeaderKey=dg
local dh=cc(t,"Minimize",n and-8 or-14)
local di=g(a("Frame",{Name="Bar",AnchorPoint=ab(.5,.5),Position=ag(.5,.5),Size=c(11,2),BorderSizePixel=0,ZIndex=21},dh),{BackgroundColor3="TextPrimary"})
al(di,1)
dh.MouseEnter:Connect(function()
ac(di,h.Hover,{Size=c(13,2)})end)
dh.MouseLeave:Connect(function()
ac(di,h.Leave,{Size=c(11,2)})end)
dh.MouseButton1Click:Connect(function()
aa:Toggle(false)end)
local dj=cc(t,"Customize",(n and-8 or-14)-f.HeaderButton)
c8(dj,21)
dj.MouseButton1Click:Connect(function()
aa:OpenCustomize()end)
local dk=cc(t,"Search",(n and-8 or-14)-f.HeaderButton*2)
local dl=aM(dk,"search",nil,15,21)
if dl then
dl.Position=ag(.5,.5)
g(dl,{ImageColor3="TextPrimary"})end
l.MinimizeButton,l.CustomizeButton,l.SearchButton=dh,dj,dk
function l:OnThemeChanged()end
setmetatable(self,{__index=function(dm,dn)
if dn~="KeybindFrame"or dm.Unloaded then
return nil end
dm.KeybindFrame=cN(q)
return rawget(dm,"KeybindFrame")end})
function l:FitScale()
if n then
return de*aa.DPIScale end
local dm=aS()
local dn=r.Size
local dp=ai(1,dm.X*f.ViewportFill/dn.X.Offset,dm.Y*f.ViewportFill/dn.Y.Offset)
return ad(.4,dp)*aa.DPIScale end
function k:_rescale()
l.Arrange()
if l.Customizing then
return l.Customizing.Place(true)end
s.Scale=l:FitScale()
if not n then
r.Position=l.KeepInReach(r.Position,s.Scale)end end
au.Start()
cP(l)
cQ(l)
cR(l,dk)
cS(l)
l.Pods={}
l.OpenAttachments=function()end
l.PinControl=function()end
cO(l)
l.OpenCursors=function()end
bs,bt=nil,nil
b8(q)
l.Arrange()
local function dm()
bs,bt=nil,nil
k:_rescale()end
local dn=bq.CurrentCamera
if dn then
aa:GiveSignal(dn:GetPropertyChangedSignal"ViewportSize":Connect(function()
dm()
if l.OnViewportChanged then
l.OnViewportChanged()end end))end
aa:GiveSignal(q:GetPropertyChangedSignal"AbsoluteSize":Connect(dm))
if n then
aa:GiveSignal(bf:GetPropertyChangedSignal"TopbarInset":Connect(dm))end
aa:GiveSignal(aF.InputBegan:Connect(function(dp)
if not aa.PlayerActed and r.Visible and aK(dp)then
local dq,dr,ds=dp.Position,r.AbsolutePosition,r.AbsoluteSize
aa.PlayerActed=dq.X>=dr.X and dq.Y>=dr.Y and dq.X<=dr.X+ds.X and dq.Y<=dr.Y+ds.Y end
if aF:GetFocusedTextBox()then
return end
if dp.KeyCode==Enum.KeyCode.F and aF:IsKeyDown(Enum.KeyCode.LeftControl)then
l:OpenSearch()end
local dq=cY(aa.ToggleKeybind)
if dq and dp.KeyCode==dq and not l.Listening then
aa:Toggle()end end))
function k:SetCornerRadius(dp)
aa.CornerRadius=dp
u.Corner.CornerRadius=ap(0,dp)
u.Specular.Size=d(1,-dp*4,0,1)
u.Edge.SliceScale=ad(dp,1)/f.SliceBaseRadius
w.CornerRadius=ap(0,dp)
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
aa:Toggle(true)end end
if i.AutoShow then
aa:Toggle(true)end
return k end
cP=function(i)
local j,k,l,m,n=i.Window,i.Sidebar,i.Content,i.DragLayer,i.Scale
local o=f.SidebarWidth-f.SidebarInset*2
local p
local function q(r,s)
local t={}
for u,v in ipairs(r)do
if v~=s then
aj(t,v)end end
return t end
local function r()
return 1-(1-cb())*.6 end
local s=a("Frame",{Name="Indicator",BackgroundTransparency=1,Position=c(1,0),Size=d(1,-2,0,f.TabHeight-2),Visible=false,ZIndex=6},k)
local t=aY(s,11,6,true)
bm(t,7,28,28).Position=d(0,f.RailX-1,.5,0)
local u=b.Grain(t,7,78,30,424,aN(0,1,.3,.9,1,.3),{ImageColor3="Accent",ImageTransparency=function()
return b.Faint(.25)end})
if u then
u.AnchorPoint=ab(1,.5)
u.Position=d(1,i.Phone and-6 or-30,.5,0)end
local v=bn(s,t,bJ.TabLens)
v.length=f.TabHeight-2
v:SetTarget(function()
local w=j.ActiveTab
if not w then
return 0 end
return(if p and p.tab==w then w.SlotY else w.Entry.Position.Y.Offset)+1 end)
local w,x,y
local function z()
if y then
return end
local A=a("Frame",{Name="DropSlot",BackgroundTransparency=1,Size=d(1,0,0,f.TabHeight),ZIndex=5},k)
w=g(a("Frame",{AnchorPoint=ab(.5,.5),Position=ag(.5,.5),Size=ag(1,1),BackgroundTransparency=1,BorderSizePixel=0,ZIndex=5},A),{BackgroundColor3="LensTint"})
al(w,f.TabRadius)
x=g(a("UIStroke",{Transparency=1},w),{Color="Rim"})
y=bn(A,w,bJ.Slot)
y:SetTarget(function()
return p and p.tab.SlotY or 0 end)end
local function A(B)
if not B.Open or#B.Sections==0 then
return 0 end
return f.DrawerPadTop+#B.Sections*f.SubHeight+f.DrawerPadBottom end
local function B(C)
return f.DrawerPadTop+(C-1)*f.SubHeight+(f.SubHeight-f.BeadHeight)/2 end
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
local F=aD()
function E:Render()
if p and p.tab==D then
return end
local G=ae(self.at+.5)
if i.Shape=="up"then
return F(D.Entry,"Position",c(G,0))end
F(D.Entry,"Position",d(.5,0,0,G))
local H=ae(self.drawer+.5)
F(D.Drawer,"Size",d(1,0,0,H))
F(D.Entry,"Size",d(1,0,0,f.TabHeight+H))end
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
k.CanvasSize=c(K*F,0)
D=K*F
local L=table.find(I or j.Tabs,j.ActiveTab)
if not L then
return end
if not E then
E=bm(k,5,44,27)end
E.Visible=true
local M={Position=c(ae((L-.5)*F),18)}
if H then
ac(E,h.Move,M)else
E.Position=M.Position end
if p then
return end
local N={CanvasPosition=ab(af((L-.5)*F-J/2,0,ad(0,K*F-J))*n.Scale,0)}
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
K+=f.TabHeight+O+f.TabGap end
local L=ad(0,K-f.TabGap)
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
P.Position=c(f.SubLabelX+8,0)
as(.06+N*.035,function()
if L.EffectToken~=M then
return end
ac(P,h.Enter,{TextTransparency=0,Position=c(f.SubLabelX,0)})end)end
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
ac(O.Label,h.Exit,{TextTransparency=1,Position=c(f.SubLabelX,0)})end end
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
O.Left.Position,O.Right.Position=c(0,Q),d(.5,f.ColumnGap/2,0,R)end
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
local Y=if i.Shape=="up"then F else f.TabHeight+f.TabGap+A(X)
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
local da,db=X and F or f.TabHeight,ad(0,(D or 0)-Z)
local dc=if _<16 then _-16 elseif _+da>Z-16 then _+da-Z+16 else 0
local dd=P()
local de=af(dd+af(dc*12,-520,520)*U,0,db)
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
p.tab.Entry.Position=c(ae(self.x+p.width/2+.5),ae(self.y+.5))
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
V.Entry.Size=c(Z,W and i.Holder.Size.Y.Offset*k.Size.Y.Scale+k.Size.Y.Offset or f.TabHeight)
V.Drawer.Size=d(1,0,0,0)
V.Entry.Position=c(Y.X+Z/2,Y.Y)
V.EntryScale=V.EntryScale or a("UIScale",{Scale=1},V.Entry)
V.LiftShadow=V.LiftShadow or bj(V.Entry,14,1,8)
ac(V.EntryScale,h.Enter,{Scale=f.LiftScale})
ac(V.LiftShadow,h.Enter,{ImageTransparency=.35})
V.LiftRim=V.LiftRim or g(a("UIStroke",{ApplyStrokeMode=Enum.ApplyStrokeMode.Border,Transparency=1},V.Button),{Color="Rim"})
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
bc()end
if W then
return da()end
if Z.releasing then
return end
Z.releasing=da
X=X/n.Scale
T.vx,T.vy=af(X.X,-900,900),af(X.Y,-900,900)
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
if not aa.Unloaded and not j.OnTabOrderChanged and not j.Ordered then
j:_order(Y)end end)end
function j:AddTab(Y,Z,_)
if typeof(Y)=="table"then
Z,_,Y=Y.Icon,Y.Description,Y.Name end
local da=ch(i)
da.Name=Y
local db=setmetatable({Name=Y,Description=_,Sections={},Open=false,EffectToken=0,SlotY=0,CardOrder=0},da.Meta)
db.Host=da
local function dc()
return j.ActiveTab==db end
local dd=a("Frame",{Name="Tab_"..Y,AnchorPoint=ab(.5,0),BackgroundTransparency=1,Size=d(1,0,0,f.TabHeight),ZIndex=10},k)
local de=g(a("TextButton",{Name="Button",Text="",AutoButtonColor=false,BackgroundTransparency=1,BorderSizePixel=0,Size=d(1,0,0,f.TabHeight),ZIndex=10},dd),{BackgroundColor3="LensTint"})
al(de,f.TabRadius)
local df=de
local function dg()
return dc()and aC()or e.Glyph end
local dh,di=cB(Z),nil
if not dh then
di=bo(Z,Y)
dh=di and aZ()end
if dh then
db.IconImage=g(a("ImageLabel",{Name="Icon",AnchorPoint=ab(.5,.5),Position=d(0,f.RailX,.5,0),Size=c(f.IconSize+2,f.IconSize+2),BackgroundTransparency=1,Image=dh,ImageRectOffset=di or Vector2.zero,ImageRectSize=di and ab(aG,aG)or Vector2.zero,ScaleType=Enum.ScaleType.Fit,ZIndex=11},de),{ImageColor3=dg})
db.Mark,db.MarkColor=db.IconImage,"ImageColor3"else
db.MarkTile=g(a("Frame",{Name="Icon",AnchorPoint=ab(.5,.5),Position=d(0,f.RailX,.5,0),Size=c(22,22),BorderSizePixel=0,ZIndex=11},de),{BackgroundColor3="LensTint",BackgroundTransparency=function()
return dc()and 1 or.9 end})
al(db.MarkTile,7)
db.Mark,db.MarkColor=g(ao(db.MarkTile,{Text=b.Initial(Y),TextSize=12,TextXAlignment=an.Center,TextTruncate=Enum.TextTruncate.None,Size=ag(1,1),ZIndex=12},true),{TextColor3=dg}),"TextColor3"end
db.Label=g(ao(de,{Name="Label",Text=Y,TextSize=14,Position=c(f.IconX+f.IconSize+12,0),Size=d(1,-(f.IconX+f.IconSize+12+28),1,0),ZIndex=11}),{TextColor3=function()
return dc()and e.TextPrimary or e.TextSecondary end,FontFace=function()
return dc()and aw.Bold or aw.Medium end})
db.Fold,db.Chevron,db.ChevronParts,db.ChevronColor=bV(de,11,function()
return dc()and e.TextSecondary or e.TextMuted end)
db.Chevron.Visible=false
local dj=a("Frame",{Name="Drawer",BackgroundTransparency=1,ClipsDescendants=true,Position=c(0,f.TabHeight),Size=d(1,0,0,0),ZIndex=10},dd)
db.Entry,db.Button,db.Hover,db.Drawer=dd,de,df,dj
local dk,dl,dm,dn
local dp=0
if i.Phone then
_=nil end
da:Mount(function()
dk=a("Frame",{Name="Page_"..Y,BackgroundTransparency=1,Size=ag(1,1),Visible=j.ActiveTab==db,ZIndex=5})
local dq=a("Frame",{Name="Header",BackgroundTransparency=1,Active=true,Size=d(1,0,0,f.PageHeaderHeight),ZIndex=5},dk)
i:BindDrag(dq)
db.PageTitle=g(ao(dq,{Name="Title",Text=Y,TextSize=20,Position=c(f.PagePadding+4,_ and 12 or 0),Size=d(1,-(f.PagePadding+f.HeaderReserve),0,_ and 24 or f.PageHeaderHeight),ZIndex=6}),{TextColor3="TextPrimary"})
if i.Phone then
i.PlaceTitle(db)end
if _ then
g(ao(dq,{Text=_,FontFace=av,TextSize=12,Position=c(f.PagePadding+4,36),Size=d(1,-(f.PagePadding+f.HeaderReserve),0,16),ZIndex=6}),{TextColor3="TextMuted"})end
dl=a("ScrollingFrame",{Name="Scroller",BackgroundTransparency=1,BorderSizePixel=0,Position=c(0,f.PageHeaderHeight),Size=d(1,-4,1,-f.PageHeaderHeight),CanvasSize=d(),AutomaticCanvasSize=Enum.AutomaticSize.Y,ScrollBarThickness=3,ScrollBarImageTransparency=.6,ScrollingDirection=Enum.ScrollingDirection.Y,ZIndex=5},dk)
g(dl,{ScrollBarImageColor3="Glyph"})
a("UIPadding",{PaddingTop=ap(0,2),PaddingBottom=ap(0,f.PagePadding),PaddingLeft=ap(0,f.PagePadding),PaddingRight=ap(0,f.PagePadding-4)},dl)
a("UIListLayout",{Padding=ap(0,f.ColumnGap),SortOrder=Enum.SortOrder.LayoutOrder},dl)
local dr=a("Frame",{Name="Columns",BackgroundTransparency=1,Size=d(1,0,0,0),AutomaticSize=Enum.AutomaticSize.Y,LayoutOrder=2},dl)
local function ds(dt)
local du=a("Frame",{Name=dt,BackgroundTransparency=1,Position=d(dt=="Left"and 0 or.5,dt=="Left"and 0 or f.ColumnGap/2,0,0),Size=d(.5,-f.ColumnGap/2,0,0),AutomaticSize=Enum.AutomaticSize.Y},dr)
a("UIListLayout",{Padding=ap(0,f.ColumnGap),SortOrder=Enum.SortOrder.LayoutOrder},du)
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
ac(dl,h.Move,{CanvasPosition=ab(0,af(ds,0,dt))})end
function db:_reveal(dr,ds)
if not dr or not dl then
return end
local dt,du=dr.AbsolutePosition.Y-dl.AbsolutePosition.Y,dl.AbsoluteSize.Y
local dv=ad(0,dl.AbsoluteCanvasSize.Y-du)
if dt<0 or dt+dr.AbsoluteSize.Y>du then
ac(dl,h.Move,{CanvasPosition=ab(0,af(dl.CanvasPosition.Y+dt-du*.3,0,dv))})end
if not ds then
return end
local dw=a("Frame",{Name="Mark",BackgroundTransparency=1,Position=c(-6,-3),Size=d(1,12,1,6),ZIndex=9},dr)
al(dw,8)
local dx=g(a("UIStroke",{Thickness=1.5,Transparency=1},dw),{Color="Accent"})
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
aA.Release()
if dr and dr.Host.Built then
dr.Tall=f.PageHeaderHeight+dr.Scroller.AbsoluteCanvasSize.Y/n.Scale+10 end
da.Scope.hidden=false
da:Build()
cW(da.Scope)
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
if not aK(dr)or p then
return end
db.SuppressClick=false
local ds,dt=dr.UserInputType==Enum.UserInputType.Touch,dr.Position
local du,dv,dw=false,false,nil
local function dx()
if p or dv or aa.Unloaded or#j.Tabs<2 then
return end
du,db.SuppressClick=true,true
U(db)end
if ds then
dw=as(f.DragHold,dx)end
aT(dr,function(dy)
local dz=dy-dt
if not du and not dv and dz.Magnitude>=f.DragSlop then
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
local dt=a("TextButton",{Name="Sub_"..ds.Name,Text="",AutoButtonColor=false,BackgroundTransparency=1,Position=c(0,f.DrawerPadTop+(ds.Index-1)*f.SubHeight),Size=d(1,0,0,f.SubHeight),ZIndex=11},dj)
ds.Label=g(ao(dt,{Name="Label",Text=ds.Title,FontFace=av,TextSize=13,TextTransparency=db.Open and 0 or 1,Position=c(f.SubLabelX,0),Size=d(1,-(f.SubLabelX+8),1,0),ZIndex=12}),{TextColor3=function()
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
local dt=a("Frame",{Name="Bead",BackgroundTransparency=1,Position=c(f.SubLabelX-12,0),Size=d(1,12-f.SubLabelX,0,f.BeadHeight),ZIndex=11},dj)
local du=aY(dt,8,11)
g(du,{BackgroundTransparency=function()
return db.Open and r()or 1 end})
return dt,du end
function db.BuildDrawer()
if db.Bead then
return end
local dt,du=ds()
db.BeadBody=du
db.Bead=bn(dt,db.BeadBody,bJ.Bead)
for dv,dw in ipairs(db.Sections)do
dr(dw)end
if db.ActiveSection then
db.Bead:SetTarget(B(db.ActiveSection.Index))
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
local dy=cm(i,da,function()
return dm end,dv,dw,du(),dx)
dt(dv,dy)
return dy end
function db:AddRightGroupbox(dv,dw,dx)
local dy=cm(i,da,function()
return dn end,dv,dw,du(),dx)
dt(dv,dy)
return dy end
local function dv(dw,dx)
local dy=cM(i,da,dw,du())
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
return if dw.IsNormal then bb()else e.Warning end
if not dx then
if dz.Visible==false then
return end
local dB=a("Frame",{Name="WarningBox",Size=d(1,0,0,0),AutomaticSize=Enum.AutomaticSize.Y,LayoutOrder=1,Visible=false},dl)
g(bR(dB,f.CardRadius),{Color=dA,Transparency=function()
return.6 end})
local dC=a("Frame",{BackgroundTransparency=1,Size=d(1,0,0,0),AutomaticSize=Enum.AutomaticSize.Y},dB)
a("UIPadding",{PaddingTop=ap(0,11),PaddingBottom=ap(0,12),PaddingLeft=ap(0,52),PaddingRight=ap(0,14)},dC)
bd(dC,2)
local dD=g(a("Frame",{Name="Tile",BackgroundTransparency=.8,BorderSizePixel=0,Position=c(12,12),Size=c(28,28),ZIndex=3},dB),{BackgroundColor3=dA})
al(dD,8)
dx={Box=dB,Tile=dD}
dx.Title=g(ao(dC,{TextSize=14,Size=d(1,0,0,18),LayoutOrder=1}),{TextColor3="TextPrimary"})
dx.Text=g(ao(dC,{FontFace=av,TextSize=13,RichText=true,TextWrapped=true,TextTruncate=Enum.TextTruncate.None,TextYAlignment=Enum.TextYAlignment.Top,Size=d(1,0,0,0),AutomaticSize=Enum.AutomaticSize.Y,LayoutOrder=2}),{TextColor3="TextSecondary"})end
local dB=if dz.IsNormal then"info"else"triangle-alert"
if dx.Name~=dB then
dx.Name=dB
if dx.Sign then
dx.Sign:Destroy()end
dx.Sign=aM(dx.Tile,dB,nil,17,4)
if dx.Sign then
dx.Sign.Position=ag(.5,.5)
g(dx.Sign,{ImageColor3=dA})else
dx.Sign=g(ao(dx.Tile,{Text=dz.IsNormal and"i"or"!",TextSize=15,TextXAlignment=an.Center,Size=ag(1,1),ZIndex=4}),{TextColor3=dA})end
dx.Tile.BackgroundColor3=dA()
dx.Box:FindFirstChildOfClass"UIStroke".Color=dA()end
dx.Box.Visible=dz.Visible~=false
dx.Title.Text=dz.Title or"Notice"
dx.Text.Text=dz.Text or""end
function db:UpdateWarningBox(dz)
local dA=dw~=nil
dw=b6(dw or{},dz)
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
Y.Button.Size=Z and ag(1,1)or d(1,0,0,f.TabHeight)
if _ then
_.Position=Z and d(.5,0,0,18)or d(0,f.RailX,.5,0)end
a8[da],da.TextSize=nil,Z and 11 or 14
if not Z then
a0(da)end
da.TextXAlignment=Z and an.Center or an.Left
da.Position=Z and c(1,34)or c(f.IconX+f.IconSize+12,0)
da.Size=Z and d(1,-2,0,15)or d(1,-(f.IconX+f.IconSize+12+20),1,0)
if not Z then
Y.Entry.AnchorPoint=ab(.5,0)end end
function i.ArrangeColumns(Y)
local Z=Y.Columns
if not Z then
return end
local _,da=i.Shape=="up",Z:FindFirstChildOfClass"UIListLayout"
if _ and not da then
a("UIListLayout",{Padding=ap(0,f.ColumnGap),SortOrder=Enum.SortOrder.LayoutOrder},Z)elseif da and not _ then
da:Destroy()end
for db,dc in ipairs{"Left","Right"}do
local dd=Z[dc]
dd.LayoutOrder=db
dd.Size=_ and ag(1,0)or d(.5,-f.ColumnGap/2,0,0)
dd.Position=_ and d()or d(db==1 and 0 or.5,db==1 and 0 or f.ColumnGap/2,0,0)end end
function i.PlaceTitle(Y)
local Z=f.PagePadding+4+(i.TitleIndent or 0)
Y.PageTitle.Position=c(Z,0)
Y.PageTitle.Size=d(1,-(Z+f.HeaderReserve),0,f.PageHeaderHeight)end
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
local k,l,m,n=a2,aX,bl,aL
local o={"Top","Right","Bottom","Left"}
local p=ao
local q=.35
local r=.15
cQ=function(s)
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
local I=a("Frame",{Name="Body",BackgroundColor3=aq(1,1,1),BorderSizePixel=0,Size=ag(1,1),ZIndex=2},G)
local J=aD()
local K=al(I,z.Rest.Radius)
g(a("UIGradient",{Rotation=90},I),{Color=bQ})
local L=bO(I,z.Rest.Radius,.8,3)
local M=g(a("UIStroke",{Transparency=bv()},I),{Color="Rim"})
local N={}
for O=1,2 do
N[O]=bx(G,3)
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
local _,da=if Z then au.StrengthColor(U)else e.Glyph,Z and 0 or.65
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
local S=bm(R,5,28,28)
local T=g(a("ImageLabel",{Name="Icon",BackgroundTransparency=1,AnchorPoint=ab(.5,.5),Position=ag(.5,.5),Size=c(18,18),ScaleType=Enum.ScaleType.Fit,ZIndex=6},S),{ImageColor3=aC})
local U=g(t(S,{Name="Letter",TextSize=14,Size=ag(1,1),TextXAlignment=an.Center,ZIndex=6}),{TextColor3=aC})
local V=a("Frame",{Name="Stats",BackgroundTransparency=1,AnchorPoint=ab(.5,.5),Position=ag(.5,.5),Size=ag(1,1),ZIndex=5},R)
local W,X=Q(V)
local Y=g(t(V,{Name="Ping",Text="--",TextSize=13,AnchorPoint=ab(.5,.5),Size=c(36,16),TextXAlignment=an.Center,TextTruncate=Enum.TextTruncate.None,ZIndex=5}),{TextColor3="TextPrimary"})
local Z=g(t(R,{Name="Label",Text=y,TextSize=14,AnchorPoint=ab(0,.5),Position=d(0,45,.5,0),Size=d(1,-116,0,20),Visible=false,ZIndex=5}),{TextColor3="TextPrimary"})
local _,da
local function db()
_=ai(180,math.ceil(az(y,14,Enum.Font.GothamBold)/aQ()*1.06)+4)
da=45+_+14+11+8+34+8 end
db()
local dc=a("Frame",{Name="Sliver",BackgroundTransparency=1,Position=ag(.5,.5),Visible=false,ZIndex=5},P)
local dd={}
local function de(df,dg,dh)
dd[df]={Frame=dg,Scale=a("UIScale",{Scale=dh},dg),Small=dh,On=false,Token=0}end
de("Full",R,0)
de("Stats",V,0)
de("Tuck",dc,0)
local function df(dg,dh,di,dj)
local dk=dd[dg]
if not dk or dh==dk.On then
return end
dk.On=dh
dk.Token+=1
local dl=dk.Token
if dj or not G.Visible then
ac(dk.Scale,h.Now,{Scale=dh and 1 or dk.Small})
dk.Frame.Visible=dh elseif not dh then
ac(dk.Scale,h.Press,{Scale=dk.Small})
as(h.Press.Time,function()
if dl==dk.Token then
dk.Frame.Visible=false end end)else
as(di and h.Press.Time or 0,function()
if dl~=dk.Token then
return end
dk.Frame.Visible=true
ac(dk.Scale,h.Enter,{Scale=1})end)end end
local dg={}
for dh=1,3 do
dg[dh]=a("Frame",{AnchorPoint=ab(.5,.5),BorderSizePixel=0,Size=c(3,3),ZIndex=5},dc)
al(dg[dh],1)end
local dh=a("TextButton",{Name="Hitbox",Text="",AutoButtonColor=false,BackgroundTransparency=1,ZIndex=6},G)
local di
local function dj(dk)
local dl=au.Strength(au.Ping)
local dm=au.Ping and tostring(ae(au.Ping+.5))or"--"
if E.mode=="Tuck"then
if dl~=E.sliverShown or dk then
E.sliverShown=dl
for dn,dp in ipairs(dg)do
dp.BackgroundColor3=if dn<=ad(1,dl)then au.StrengthColor(dl)else e.Glyph
dp.BackgroundTransparency=dn<=ad(1,dl)and 0 or.6 end end
return end
X(dl,dk)
if Y.Text~=dm then
Y.Text=dm end
if di and E.mode=="List"then
di.Refresh(dl,dm,dk)end end
g(dc,{BackgroundColor3=function()
task.defer(function()
if not aa.Unloaded and G.Visible then
dj(true)end end)
return bb()end})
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
if aa.IsMobile then
if dw==l then
dB=ai(dB,dy*.56)end
if dw==n then
dA=ad(dA,dy*.44)end
if dw==m then
dA,dB=ad(dA,dy*.36),ai(dB,dy*.64)end end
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
return ai(z.ListHead+dy+z.ListFoot,dk.Y-2*z.ListJoin-16)end
local dy={0,0,0,0}
local dz,dA={0,0,0,0},{0,0,0,0}
local dB,dC,dD=0,0,0
local function dE()
local dF=E.mode
if dF=="Window"then
local dG
dA[1],dA[2],dA[3],dA[4],dG=s.PillWindowRect(F)
dC,dD=aa.CornerRadius*dG,0
return end
if not E.docked then
local dG,dH=da,z.FloatHeight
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
local dL=ai(dH,dn(dG)-dH)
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
dK.want=af(ai(dD+af(dX*.03,-5,16),dY-dR,dW),0,40)
if dD==0 then
dK.want=0 end
local dZ=ae(ai(dK.size,ad(0,dW))+.5)
dK.Place(J,dL,dM,dZ,ad(dN,0)-dS,ad(dO,0)-dT,ai(dP,dk.X)-dS,ai(dQ,dk.Y)-dT,dU)end
function E:Render()
local dK,dL,dM,dN=ae(dy[1]+.5),ae(dy[2]+.5),ae(dy[3]+.5),ae(dy[4]+.5)
dM,dN=ad(dM,dK+4),ad(dN,dL+4)
local dO=self.docked and self.mode~="Window"
local dP={dO and dL<=1,dO and dM>=dk.X-1,dO and dN>=dk.Y-1,dO and dK<=1}
local dQ=ae(ai(dB,(dM-dK)/2,(dN-dL)/2)+.5)
local dR=dQ+1
local dS,dT=dP[n]and-dR or dK,dP[k]and-dR or dL
local dU,dV=dP[l]and dk.X+dR or dM,dP[m]and dk.Y+dR or dN
J(G,"Position",c(dS,dT))
J(G,"Size",c(dU-dS,dV-dT))
J(K,"CornerRadius",ap(0,dQ))
J(L,"SliceScale",ad(dQ,1)/f.SliceBaseRadius)
local dW=af(dQ*1.3,12,28)
J(H,"SliceScale",dW/f.GlowRingInset)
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
ac(dP,h.Hover,{Position=dQ})else
ac(dP,h.Now,{Position=dQ})
dP.Position=dQ end end
local function dP()
local dQ=E.mode
local dR,dS,dT=dQ=="List",dQ=="Tuck",not E.docked
local dU=dr(E.s)
local dV=dT or dU%2==1
local dW=dQ=="Drag"and not dT and E.corner
local dX=not dR and not dS and dQ~="Window"
local dY,dZ=dd.Full.On,dd.Stats.On
local d_=dY or dd.Tuck.On or dd.List~=nil and dd.List.On
if dS then
for d0,d1 in ipairs(dg)do
J(d1,"Position",d(.5,dV and(d0-2)*7 or 0,.5,dV and 0 or(d0-2)*7))end elseif dX then
J(Z,"Visible",dT)
b.ShowTab(J,T,U,u.ActiveTab,y)
local d0,d1,d2
local d3=(z.Rest.Depth-z.Rest.Length)/2
if dW then
d0=ag(.5,.5)elseif dT then
d0,d1,d2=d(0,z.FloatHeight/2,.5,0),d(1,-56,.5,0),d(1,-26,.5,0)elseif dV then
d0,d1,d2=d(.5,d3,.5,0),d(.5,1,.5,0),d(.5,29,.5,0)else
d0,d1,d2=d(.5,0,.5,d3),d(.5,0,.5,5),d(.5,0,.5,29)end
dO(S,d0,dY)
if d1 then
dO(W,d1,dY and dZ)
dO(Y,d2,dY and dZ)end
df("Stats",not dW,false,not dY)end
df("Full",dX,d_)
df("Tuck",dS,d_)
df("List",dR,d_)
local d0=dS and(aa.IsMobile and 34 or 6)or 0
J(dh,"Position",c(-d0,-d0))
J(dh,"Size",d(1,d0*2,1,d0*2))
J(dh,"Visible",not dR and dQ~="Window")
au.CountFrames("pill",dR)end
E.Layout=dP
local dQ
local function dR()
dN(dL)
dL=as(z.TuckAfter,function()
if not aa.Unloaded and E.mode=="Rest"and E.docked and not E.press and not E.near then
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
local dX=g(t(dW,{Text=y,TextSize=14,Position=c(18,2),Size=d(1,-52,1,0),ZIndex=7}),{TextColor3="TextPrimary"})
local dY,dZ=cG(dW,7)
dY.Position=d(1,-22,.5,2)
for d_,d0 in ipairs(dZ)do
g(d0,{BackgroundColor3="TextMuted"})end
local d_=a("ScrollingFrame",{Name="Rows",BackgroundTransparency=1,BorderSizePixel=0,ScrollBarThickness=0,ScrollingDirection=Enum.ScrollingDirection.Y,Position=c(0,z.ListHead),Size=d(1,0,1,-z.ListHead-z.ListFoot),CanvasSize=d(),ZIndex=6},dV)
local d0=a("Frame",{Name="Foot",BackgroundTransparency=1,AnchorPoint=ab(0,1),Position=d(0,0,1,-4),Size=d(1,0,0,26),ZIndex=6},dV)
g(a("Frame",{Name="Line",Position=c(18,-5),Size=d(1,-36,0,1),BackgroundTransparency=.86,BorderSizePixel=0,ZIndex=6},d0),{BackgroundColor3="Rim"})
local d1,d2=Q(d0)
d1.Position=d(0,23,.5,0)
local function d3(d4,d5,d6,d7,d8)
return g(t(d0,{TextSize=12,FontFace=d8,AnchorPoint=ab(d5,0),Position=d4,Size=d(0,56,1,0),TextXAlignment=d6,TextTruncate=Enum.TextTruncate.None,ZIndex=7}),{TextColor3=d7})end
local d4=d3(c(35,0),0,an.Left,"TextPrimary",bg)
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
eb.Plate=g(a("Frame",{Position=c(9,1),Size=d(1,-18,1,-2),BorderSizePixel=0,BackgroundTransparency=1,ZIndex=6},eb.Button),{BackgroundColor3="LensTint"})
al(eb.Plate,9)
eb.Tile=bm(eb.Button,6,24,24,7)
eb.Tile.Position=d(0,27,.5,0)
eb.Open=aY(eb.Plate,9,6,true)
local ec=function()
return u.ActiveTab==ea and aC()or e.TextSecondary end
if ea.IconImage then
eb.Glyph=g(a("ImageLabel",{AnchorPoint=ab(.5,.5),Position=d(0,27,.5,0),Size=c(17,17),BackgroundTransparency=1,Image=ea.IconImage.Image,ImageRectOffset=ea.IconImage.ImageRectOffset,ImageRectSize=ea.IconImage.ImageRectSize,ScaleType=Enum.ScaleType.Fit,ZIndex=7},eb.Button),{ImageColor3=ec})else
eb.Mark=g(a("Frame",{AnchorPoint=ab(.5,.5),Position=d(0,27,.5,0),Size=c(22,22),BackgroundTransparency=.9,BorderSizePixel=0,ZIndex=6},eb.Button),{BackgroundColor3="LensTint"})
al(eb.Mark,7)
eb.Glyph=g(t(eb.Button,{Text=b.Initial(ea.Name),TextSize=12,AnchorPoint=ab(.5,.5),Position=d(0,27,.5,0),Size=c(20,20),TextXAlignment=an.Center,ZIndex=7}),{TextColor3=ec})end
eb.Label=g(t(eb.Button,{Text=ea.Name,FontFace=av,TextSize=aa.IsMobile and 15 or 13,Position=c(47,0),Size=d(1,-63,1,0),ZIndex=7}),{FontFace=function()
return u.ActiveTab==ea and aw.Bold or aw.Medium end,TextColor3=function()
return u.ActiveTab==ea and e.TextPrimary or e.TextSecondary end})
function eb.Light(ed)
if ed then
ar"Hover"end
if u.ActiveTab==ea then
return end
ac(eb.Plate,ed and h.Hover or h.Leave,{BackgroundTransparency=ed and.92 or 1})end
eb.Button.MouseEnter:Connect(function()
if not dF then
eb.Light(true)end end)
eb.Button.MouseLeave:Connect(function()
if not dF then
eb.Light(false)end end)
function eb.Pick()
ea:Show()
aa:Toggle(true)end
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
d_.CanvasSize=c(0,#u.Tabs*z.ListRow)
d_.CanvasPosition=ab(0,ad(0,(table.find(u.Tabs,u.ActiveTab)or 1)-3)*z.ListRow)end
dW.InputBegan:Connect(function(d9)
dS(d9)end)
d0.InputBegan:Connect(function(d9)
dS(d9)end)
dW.MouseButton1Click:Connect(function()
if not E.carried then
aa:Toggle(true)end end)
local d9
function d7.Point(ea)
local eb=ea+F.AbsolutePosition-d_.AbsolutePosition
local ec=eb.X>0 and eb.Y>0 and eb.X<d_.AbsoluteSize.X and eb.Y<d_.AbsoluteSize.Y
local ed=ec and u.Tabs[ae((eb.Y+d_.CanvasPosition.Y)/z.ListRow)+1]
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
de("List",di.Frame,.94)end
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
local d2=du(E.s+af(d1*r,-520,520))
local d3=d2-E.s
E.glide=at.Glide
E.sSpeed,E.sGoal=0,d2
if d3*d1>0 then
local d4=af(ah(d1/d3),1/r,math.sqrt(at.Move))
E.glide,E.sSpeed=d4*d4,af(d1,-ah(d4*d3),ah(d4*d3))end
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
dY(true,du(dp(d3)+af(d4,1,dn(d3)-1)))end end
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
if dF~=d4 or d4.moved or aa.Unloaded then
return end
E.OpenList()
d4.list=E.mode=="List"end)end
aT(d0,function(d5)
if dF~=d4 or E.mode=="Window"or E.mode=="Hidden"then
return end
local d6=dT(d5)
if d4.list then
d4.moved=d4.moved or(d6-d3).Magnitude>10
if d4.moved then
di.Point(d6)end
return end
if not d4.moved then
if(d6-d3).Magnitude<(d2 and 10 or f.TapSlop)then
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
if aa.Unloaded or E.mode=="Window"or E.mode=="Hidden"then
return end
if d4.list then
if not d6 then
di.LetGo()end elseif d4.moved then
d_(d5)else
dK()
if d6 and E.mode=="Drag"then
d_(Vector2.zero)elseif not d1 and not d6 then
aa:Toggle(true)end end end)end
dh.InputBegan:Connect(dS)
dh.MouseEnter:Connect(function()
if aF:GetLastInputType()==Enum.UserInputType.Touch then
return end
E.near=true
if E.mode=="Tuck"then
dQ"Rest"else
dK()end end)
dh.MouseLeave:Connect(function()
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
for d4,d5 in ipairs{{I,"BackgroundTransparency",0},{M,"Transparency",bv()},{L,"ImageTransparency",.8},{H,"ImageTransparency",e.ShadowTransparency}}do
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
E.docked,E.at=false,ab(af(d5,0,1)*dk.X,af(d6,0,1)*dk.Y)
E.s=dp(l)+dk.Y/2 else
local d7=table.find(o,d4)or l
local d8=table.find(o,d4)and d5 or(aa.IsMobile and.38 or.46)
E.docked=true
E.s=du(dp(d7)+af(d8,.01,.99)*dn(d7))end
E.sGoal,E.sSpeed=E.s,0 end
function E:Cling(d4,d5)
dm()
local d6=d4==l and d5 or dk.Y-d5
self.docked=true
self.s=du(dp(d4)+af(d6,1,dk.Y-1))
self.sGoal,self.sSpeed=self.s,0
dW()end
function E:Pour(d4)
dm()
db()
self.opening=nil
if self.mode=="Hidden"then
self.mode="Window"
dP()
d2()
d1(0)
G.Visible=true end
d1(1,h.Press)
as(h.Press.Time,d4)end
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
d1(0,h.Hover)
local d9=B
as(h.Hover.Time,function()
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
db()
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
aa:OnUnload(function()
dN(dL)
dN(dM)
if di then
di.Watch(false)end
F:Destroy()end)
s.ScreenGui:GetPropertyChangedSignal"DisplayOrder":Connect(function()
F.DisplayOrder=s.ScreenGui.DisplayOrder+1 end)
b8(F)
d3()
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
aa.Toggled=false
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
local n=j+7
cR=function(o,p)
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
aj(x,{Name=E,Path=A,Rank=I*10+B,Index=#x,Tab=C,Go=D})end
for z,A in ipairs(q.Tabs)do
y(A.Name,"Tab",0,A,function()
t(A)end)
for B,C in ipairs(A.Sections)do
if not C.Box.Tabs then
y(C.Title,A.Name,1,A,function()
t(A,C.Box)end)end end end
local z
for A,B in ipairs(o.Found)do
local C,D=B[1],r(B[2])
local E=D and s(D)
local F=C.Type=="KeyPicker"and C.Text==z
z=C.Text or z
if E and not F and C.Text and C.Text~=""and C.Visible~=false then
y(C.Text,E.Name..(D.Name and"  /  "..D.Name or""),2,E,function()
t(E,D,function()
return C.Holder end)end)end end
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
local y=af(ae((o:PlacePopup(x,p,8,w)-n-4)/k),1,l)
local z=aM(x,"search",nil,15,3)
if z then
z.Position=c(25,j/2)
g(z,{ImageColor3="TextMuted"})end
g(a("Frame",{Position=c(12,j),Size=d(1,-24,0,1),BackgroundTransparency=.82,BorderSizePixel=0,ZIndex=3},x),{BackgroundColor3="Rim"})
local A=g(a("TextBox",{Name="Search",BackgroundTransparency=1,Position=c(47,0),Size=d(1,-59,0,j),Text="",PlaceholderText="Search the menu",TextSize=14,TextXAlignment=an.Left,ClearTextOnFocus=false,ZIndex=3},x),{TextColor3="TextPrimary",PlaceholderColor3="TextMuted",FontFace=a9.Medium.FontFace})
a0(A)
local B=a("ScrollingFrame",{Name="Results",BackgroundTransparency=1,BorderSizePixel=0,Position=c(0,n),Size=d(1,0,0,k),CanvasSize=d(),ScrollBarThickness=2,ScrollingDirection=Enum.ScrollingDirection.Y,ZIndex=2},x)
g(B,{ScrollBarImageColor3="Accent"})
local C=g(ao(B,{FontFace=av,TextSize=13,TextXAlignment=an.Center,Size=d(1,0,0,k-2),ZIndex=3}),{TextColor3="TextMuted"})
local D,E,F={},{},aD()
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
local N=a("TextButton",{Name="Result",Text="",AutoButtonColor=false,BackgroundTransparency=1,Position=c(6,(I-1)*k),Size=d(1,-12,0,k),ZIndex=3},B)
if K then
local O=aY(N,8,2)
O.Position,O.Size=d(.5,0,.5,-1),d(1,0,1,-2)
bm(N,3,26,26).Position=M
if not aa.IsMobile then
local P=az("Enter",11,Enum.Font.GothamBold)+14
L-=P+6
local Q=g(ao(N,{Name="Enter",Text="Enter",TextSize=11,TextXAlignment=an.Center,BackgroundTransparency=.84,AnchorPoint=ab(1,.5),Position=d(1,-9,.5,-1),Size=c(P,20),ZIndex=4}),{BackgroundColor3="LensTint",TextColor3="TextSecondary"})
al(Q,6)end else
local O=g(a("Frame",{Size=d(1,0,1,-2),BackgroundTransparency=1,BorderSizePixel=0,ZIndex=2},N),{BackgroundColor3="LensTint"})
al(O,8)
N.MouseEnter:Connect(function()
ac(O,h.Hover,{BackgroundTransparency=.92})end)
N.MouseLeave:Connect(function()
ac(O,h.Leave,{BackgroundTransparency=1})end)end
local O=K and aC or"TextSecondary"
local function P(Q,R,S,T)
return g(ao(N,{FontFace=av,TextSize=Q,Position=c(41,R),Size=c(L,S),ZIndex=4}),{TextColor3=T})end
J={Button=N,Name=P(13,4,16,"TextPrimary"),Path=P(11,20,14,"TextMuted")}
J.Letter=g(ao(N,{TextSize=12,TextXAlignment=an.Center,Position=c(9,9),Size=c(20,20),ZIndex=4}),{TextColor3=O})
J.Icon=g(a("ImageLabel",{Name="Icon",BackgroundTransparency=1,AnchorPoint=ab(.5,.5),Position=M,Size=c(17,17),ScaleType=Enum.ScaleType.Fit,ZIndex=4},N),{ImageColor3=O})
N.MouseButton1Click:Connect(function()
G(I)end)
D[I]=J
return J end
local I=h.Pour(o,x,p,i,w,true)
local function J()
E=u(A.Text)
local K=ai(#E,m)
for L=1,ad(K,#D)do
local M,N=H(L),E[L]
M.Button.Visible=L<=K
if L<=K then
M.Name.Text,M.Path.Text=N.Name,N.Path
b.ShowTab(F,M.Icon,M.Letter,N.Tab)end end
B.CanvasPosition,B.CanvasSize=Vector2.zero,c(0,K*k)
C.Visible,C.Text=K==0,A.Text==""and"A tab, a card or a control"or"Nothing found"
local L=af(K,1,y)*k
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
cS=function(l)
local m=l.Window
function l:Ask(n,o)
local p=i-j*2
local q=a("Frame",{Name="Dialog",Size=c(i,0),ClipsDescendants=true})
bk(q,12,40)
local function r(s,t,u,v,w)
return g(ao(q,{Name=s,Text=t,FontFace=v,TextSize=u,RichText=s=="Description",TextWrapped=true,TextTruncate=Enum.TextTruncate.None,TextYAlignment=Enum.TextYAlignment.Top,AutomaticSize=Enum.AutomaticSize.Y,Position=c(j,j),Size=c(p,0),ZIndex=3}),{TextColor3=w})end
local s=r("Title",tostring(n.Title or"Are you sure?"),15,nil,"TextPrimary")
local t=tostring(n.Description or n.Text or"")
local u=t~=""and r("Description",t,13,av,"TextSecondary")
local function v(w,x)
if u then
local y=l.Holder.Size.Y.Offset-16-j*2-w-8-16-k
if x>y then
x,u.AutomaticSize,u.TextTruncate,u.Size=y,Enum.AutomaticSize.None,Enum.TextTruncate.AtEnd,c(p,y)end
u.Position=c(j,j+w+8)
w+=8+x end
return j+w+16+k+j end
local w=v(b5(s.Text,15,p),b5(t,13,p))
local x=o
if x then
l:PlacePopup(q,x,8,w)else
local y=l.Holder.Size
q.Position=c(ae((y.X.Offset-i)/2),ae(ad(8,(y.Y.Offset-w)/2)))
x=a("Frame",{Name="Middle",BackgroundTransparency=1,AnchorPoint=ab(.5,.5),Position=d(.5,0,0,q.Position.Y.Offset+w/2),Size=c(80,2)},l.Holder)end
local y={}
local z=n.Buttons or{{Text="Cancel"},{Text="OK",Func=n.Func,Primary=true}}
for A,B in ipairs(z)do
if typeof(B)=="string"then
B={Text=B}end
local C,D={Risky=B.Risky},B.Primary and not B.Risky
local function E()
return D and 0 or b.Button.Clear(C)end
local F=D and.6 or b.Button.Rim(C)
local G,H=ae((A-1)*(p+8)/#z),ae(A*(p+8)/#z)-8
local I=g(a("TextButton",{Name="Answer",Text="",AutoButtonColor=false,BorderSizePixel=0,AnchorPoint=ab(0,1),Position=d(0,j+G,1,-j),Size=c(H-G,k),ZIndex=3},q),{BackgroundColor3=function()
return D and aq(1,1,1)or b.Button.Color(C)end,BackgroundTransparency=E})
am.Corner(I,9,"ButtonCorner",9)
g(a("UIGradient",{},I),D and{Color=aW}or aR("Buttons",90))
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
y:Dismiss()
aa:SafeCallback(B.Func or B.Callback)end)end
local A=h.Pour(l,q,x,i,w,true)
local function B()
local C=l.Scale.Scale
A.Fit(ae(v(s.AbsoluteSize.Y/C,u and u.AbsoluteSize.Y/C or 0)+.5))end
for C,D in ipairs{s,u or nil}do
D:GetPropertyChangedSignal"AbsoluteSize":Connect(B)end
local C=a("TextButton",{Name="Shade",Text="",AutoButtonColor=false,BackgroundColor3=aq(),BackgroundTransparency=1,BorderSizePixel=0,Size=ag(1,1),ZIndex=0},A.Shell)
al(C,aa.CornerRadius)
ac(C,h.Enter,{BackgroundTransparency=.55})
C.MouseButton1Click:Connect(function()
if n.Dismissable~=false then
y:Dismiss()end end)
local D=true
function y:Dismiss()
if D then
l:ClosePopup()end end
ar"Open"
l:OpenPopup(A.Shell,function()
D=false
if x~=o then
as(h.Move.Time,function()
x:Destroy()end)end
ac(C,h.Exit,{BackgroundTransparency=1})
A.Close()end,n.Dismissable==false)
return y end
function m:AddDialog(n,o)
if not aa.Toggled then
aa:Toggle(true)end
return l:Ask(typeof(n)=="table"and n or o or{})end end end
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
self.Window:_setVisible(i)end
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
e[o]=p end
br()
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
local v=p and p.Holder.Visible and cy(o)
self.ThemeMorph=a6.Heartbeat:Connect(function(w)
r+=w
if r>=j then
self.ThemeMorph:Disconnect()
self.ThemeMorph=nil
return n()end
if r-s<1/61 then
return end
s=r
local x=cq:GetValue(r/j,Enum.EasingStyle.Quint,Enum.EasingDirection.Out)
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
br(true,not(p and p.Holder.Visible),v and v())end)else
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
self:_showLook(k,cr)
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
e.Accent,e.AccentDeep=k.Accent,k.AccentDeep
br(true)
local m=self.Window and self.Window._W
if m and m.Customizing then
m.Customizing.Refresh()end end
function aa:FactoryReset()
c6()
cg()
self.AccentGradient=nil
self:_showLook({base=b.START,paint={},set={}},cr)
b.Save()
return true end
local i={BackgroundColor="PaneMid",MainColor="PaneTop",AccentColor="AccentDeep",OutlineColor="Rim",FontColor="TextPrimary",RedColor="Danger",DarkColor="PaneBottom"}
function aa:ApplyScheme(j)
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
function aa:GetScheme()
local j={}
for k,l in pairs(e)do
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
table.clear(a5)
table.clear(a_)
if aP then
pcall(function()
aP:Destroy()end)end
if bp then
pcall(function()
bp:Destroy()end)end
for j,k in pairs(bC)do
pcall(function()
k:Destroy()end)
bC[j]=nil end
table.clear(self.Registry)
table.clear(bh)
table.clear(bK)
table.clear(b0)
table.clear(bi.Members)
table.clear(am.Bound)
table.clear(a8)
table.clear(ax.New)
table.clear(ax.Lists)end
((typeof(getgenv)=="function"and getgenv())or _G).Library=aa
return aa end
