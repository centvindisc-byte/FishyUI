-- Generated from src/ by tools/build.sh: edit src/, not this. To write a script with it, read API.md instead.
--[[
    FishyUI — liquid glass UI library by Fishy Studios
    Drop-in API replacement for deividcomsono/Obsidian

    Target : Roblox client, Luau, any executor. Also previews in Studio edit mode.
    Load   : loadstring(game:HttpGet("https://raw.githubusercontent.com/centvindisc-byte/FishyUI/main/Library.lua"))()
]]
local d,c,ah,ar,ab,as,ae,aj,af,ag,ai,ak,ap,av,ac,al,aA,aI,aJ=UDim2.new,UDim2.fromOffset,UDim2.fromScale,UDim.new,Vector2.new,Color3.new,math.max,math.min,math.clamp,math.floor,math.abs,table.insert,Enum.TextXAlignment,task.delay,ipairs,typeof,Enum.AutomaticSize,Enum.UserInputType,ColorSequenceKeypoint.new
local function aM(i)
local j=game:GetService(i)
return al(cloneref)=="function"and cloneref(j)or j end
local bm=aM"GuiService"
local bN=aM"HttpService"
local a_=aM"Players"
local bc=aM"RunService"
local b6=aM"TextService"
local cx=aM"TweenService"
local aK=aM"UserInputService"
local bw=aM"Workspace"
local function aT(...)
local i,j={},{...}
for k=1,#j,2 do
ak(i,NumberSequenceKeypoint.new(j[k],j[k+1]))end
return NumberSequence.new(i)end
local bn=Font.fromEnum(Enum.Font.GothamBold)
local ax=Font.new(bn.Family,Enum.FontWeight.Medium)
local bO=Font.fromEnum(Enum.Font.RobotoMono)
local ay={Bold=bn,Medium=ax,Mono=bO,Room=1}
local aN={Dusk={"323337 292A2E 232427 B2B5C0 AAADB8 8C8F9A D6D9E4 0E0E11 9DB3E0 7B93C8 F4F5F9 A8ABB6 060609 F1F2F6 BABDC7 9497A2","0.04 0.88 0.72 0.97 0.94 0.62 0.62",Deep="191A1D",CardFill=.66,Calm=.6},Slate={"242933 1A1E26 14171E 96A4BC 92A0B8 74829C C8D6EE 06080C 86AAD2 6A8FBB F2F6FB 98A4B8 020408 EEF2F8 B0BACA 8893A6","0.04 0.88 0.72 0.97 0.94 0.62 0.62",Deep="0F1218",CardFill=.66,Calm=.6},Sand={"353332 2A2827 222120 BEB8B0 B6B0A8 98928A E6DFD6 100F0E D6BA96 BFA079 FAF7F3 B4AEA6 080706 F5F3F0 C5C0B9 A09A92","0.04 0.88 0.72 0.97 0.94 0.62 0.62",Deep="1B1A19",CardFill=.66,Calm=.6},Amethyst={"261642 0F091B 07030F E2D2FF E8E0FF C0A6F8 DECEFF 000000 CD91FF 9D5BFF FFFFFF B2A0CD 030108 F8F6FD C0B7D8 968BB4","0.3 0.66 0.5 0.9 0.94 0.72 0.55"},Glacier={"183250 0A1526 040712 CEEAFF DEF0FF 94C6F4 C8E6FF 000814 7CD0FF 3E96EE FFFFFF 9AB8D2 01040A F4FAFF B4CCE2 809AB4","0.44 0.46 0.34 0.82 0.93 0.66 0.62",Clear=.09},Sakura={"4E1E38 1C0A18 0B040C FFD8EA FFE4F0 F6A2CC FFD2E6 0A0006 FF8EC2 E85298 FFFFFF D6AAC0 080206 FFF7FB E6C0D2 B28A9E","0.3 0.62 0.48 0.9 0.94 0.72 0.55"},Aurora={"10423E 091822 0D0618 C6FFEC D6FFF2 96CEEE BEFAE4 000808 62F2C2 26C696 FFFFFF 9ACEC0 010606 F2FFFA B0DED0 7CAA9E","0.3 0.6 0.45 0.88 0.94 0.72 0.55",Clear=.09},Onyx={"24221F 131211 0A0A09 96886E D2C4AA 968468 ECD4A4 000000 EAC278 C69646 FCF6EA ACA292 000000 F6F1E8 C0B7A8 8A8276","0.04 0.9 0.7 1 0.95 0.6 0.35"},Frost={"FCFDFF EAEFF8 D6DEEE A0AECC FFFFFF CED8EC 2E4074 2E4074 4070F0 2852D6 FFFFFF 606A84 1E2848 161A28 465068 7A8498","0.16 0.3 0.42 0.78 0.95 0.93 0.72"},Neon={"240836 0D0419 04020C FF54CC FF8CDE 5CDEFF FF7ADE 000000 48ECFF FF48C0 FFFFFF CC98E0 961496 FFF4FC DEB6E8 A27AB2","0.2 0.42 0.08 1 0.95 0.58 0.62"},Ember={"522610 1F0E08 0C0604 FFD6B2 FFE4CC F0A064 FFD0A2 080200 FF9E4A E86A28 FFFAF4 D6B092 0A0402 FFF8F0 E8C4A8 B08A6E","0.28 0.62 0.5 0.88 0.94 0.72 0.55"},Midnight={"08080A 030304 000000 484854 787882 50505A FFFFFF FFFFFF 8EA2FF 6270F2 F2F2F8 8E8E98 000000 EEEEF4 A2A2AC 666670","0.02 1 0.25 1 0.965 0.95 0.3"},Smoke={"303036 151518 08080A ECECF2 F0F0F6 B2B2BE F0F0F8 000000 EEEEF6 AAAAB8 1C1C20 AAAAB2 000000 F8F8FA C0C0C6 8C8C94","0.34 0.6 0.55 0.88 0.94 0.72 0.55",Clear=.1}}
for i,j in pairs(aN)do
local k={"PaneTop PaneMid PaneBottom Rim EdgeMid EdgeLow LensTint Field Accent AccentDeep Knob Glyph Shadow TextPrimary TextSecondary TextMuted","PaneTransparency EdgeTransparency BorderTransparency SheenTransparency CardTransparency FieldTransparency ShadowTransparency"}
local l={Deep=j.Deep and Color3.fromHex(j.Deep),CardFill=j.CardFill,Calm=j.Calm,Clear=j.Clear}
for m,n in ac(k)do
local o=j[m]:gmatch"%S+"
for p in n:gmatch"%S+"do
l[p]=if m==1 then Color3.fromHex(o())else tonumber(o())end end
aN[i]=l end
for i,j in pairs(aN)do
local k=j.PaneMid.G<.5
local l,m=j.TextSecondary,j.TextMuted
j.TextSecondary=l:Lerp(j.TextPrimary,j.Calm and.3 or k and.6 or.25)
j.TextMuted=if j.Calm then m:Lerp(l,.4)elseif k then l:Lerp(j.TextPrimary,.42)else m:Lerp(j.TextPrimary,.5)
j.Warning,j.Danger,j.Success=Color3.fromRGB(255,198,112),Color3.fromRGB(255,112,132),Color3.fromRGB(110,232,160)
j.Deep=j.Deep or k and j.PaneMid:Lerp(as(),.62)or as(1,1,1)
j.Ink=j.PaneBottom:Lerp(as(),k and.3 or.8)
j.WindowClear=j.Clear or aj(j.PaneTransparency*.5,.16)
j.Clear=nil
j.CardFill=j.CardFill or(k and.5 or.64)
j.Calm=j.Calm or 0
j.PopupClear=0 end
local f=table.clone(aN.Dusk)
local aO="FishyUI"
local bP=aO.."/theme.txt"
local cy=.45
local b={MAX_STOPS=8,FILE=aO.."/looks.json",DEFAULT_NAME="My look",START="Dusk",READABLE=3.4,Parts={{Key="Window",Fill=true},{Key="Sidebar",Fill=true},{Key="Cards",Fill=true},{Key="Toggles",Fill=true},{Key="Sliders",Fill=true},{Key="Accent",Fill=true},{Key="Buttons",Fill=true},{Key="Fields",Fill=true},{Key="Tabs",Fill=true},{Key="Popups",Fill=true},{Key="Titles"},{Key="Text"},{Key="Small",Name="Small text"},{Key="Icons"},{Key="Knobs"},{Key="Borders"},{Key="Edge",Name="Edge light"},{Key="Shadow"}},PartNamed={},Settings={Clear={0,60,"a"},Cards={0,100,"b"},Edge={0,100,"c"},Shine={0,60,"d"},Shadow={0,100,"e"},Popups={0,40,"f"},WindowCorner={0,28,"g"},CardCorner={0,20,"h"},ButtonCorner={0,16,"i"},SwitchCorner={0,12,"j"},SliderHeight={12,28,"k"},Border={0,3,"l"},Weight={100,900,"m"},TextSize={85,120,"n"}},Current={base="Dusk",paint={},set={}},Saved={},Fonts={},Painted={}}
for i,j in ac(b.Parts)do
j.Index,j.Name=i,j.Name or j.Key
b.PartNamed[j.Key]=j end
function b.Luminance(i)
local function j(k)
return k<=.04045 and k/12.92 or((k+.055)/1.055)^2.4 end
return.2126*j(i.R)+.7152*j(i.G)+.0722*j(i.B)end
function b.Contrast(i,j)
local k,l=b.Luminance(i),b.Luminance(j)
return(ae(k,l)+.05)/(aj(k,l)+.05)end
function b.Copy(i)
local j={base=i.base,paint={},set=table.clone(i.set),font=i.font,still=i.still,raw=i.raw,mine=i.mine,name=i.name}
j.tokens=i.tokens and table.clone(i.tokens)
for k,l in pairs(i.paint)do
local m={}
for n,o in ac(l.stops)do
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
local j={aJ(0,i[1].color)}
local k=0
for l,m in ac(i)do
local n=af(m.position,0,1)
if n>k+.001 and n<.998 then
ak(j,aJ(n,m.color))
k=n end end
ak(j,aJ(1,i[#i].color))
return ColorSequence.new(j)end
function b.Readable(i,j,k,l)
local m=b.Luminance(j)>.4 and as()or as(1,1,1)
for n=1,40 do
if b.Contrast(k:Lerp(i,l),j)>=b.READABLE then
break end
i=i:Lerp(m,.06)end
return i end
function b.Resolve(i)
local j=table.clone(aN[i.base]or aN.Amethyst)
local k={}
local l,m=i.paint,i.set
local n=not i.raw
local o,p=as(1,1,1),as()
for q,r in pairs(i.tokens or{})do
j[q]=r end
local q=l.Window and l.Window.stops
if q then
local r=b.Sample(q,0):Lerp(b.Sample(q,1),.5):Lerp(b.Sample(q,.5),.34)
local s,t=r:ToHSV()
local u=aj(1,t*2)
local function v(w,x)
return Color3.fromHSV(s,w*u,x)end
local w=.3*r.R+.59*r.G+.11*r.B<.6
if w then
local x,y=1,0
for z=0,4 do
local A=b.Sample(q,z/4)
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
local s=b.Luminance(j.TextSecondary)>.4
local t=s and o or p
local function u()
return 1-(1-j.WindowClear)*.93 end
if n and(q or m.Clear)then
local v=m.Clear and not q and aj(m.Clear/100,.15)or 0
local w=q and b.Sample(q,.5)or j.PaneMid
while j.WindowClear>v do
local x=w:Lerp(s and p or o,.75)
if b.Contrast(x:Lerp(t,u()),j.TextMuted)>=b.READABLE then
break end
j.WindowClear=ae(v,j.WindowClear-.02)end end
local function v(w,x,y,z)
local A=l[w]
if not A then
return end
local B={}
for C,D in ac(A.stops)do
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
v("Cards",j.TextSecondary,x,ae(.4,j.CardFill))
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
for z,A in ac{"Danger","Warning","Success"}do
for B=1,30 do
local C=k.Buttons and k.Buttons.Color or y
if aj(b.Contrast(j[A],y),b.Contrast(j[A],C))>=b.READABLE then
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
return ag(l[i]*100+.5)end
return({CardCorner=12,ButtonCorner=9,SwitchCorner=8,SliderHeight=20,Border=1,Weight=500,TextSize=100})[i]end
function b.Encode(i)
local j={"FISHY1","b"..i.base}
for k,l in ac(b.Parts)do
local m=i.paint[l.Key]
if m then
local n=string.format("p%d_%d_",l.Index,(m.angle or 90)%360)
for o,p in ac(m.stops)do
n..=p.color:ToHex():upper()..string.format("%02X",ag(p.position*100+.5))end
ak(j,n)end end
local k={}
for l,m in pairs(i.set)do
ak(k,"s"..b.Settings[l][3]..string.format("%d",ag(m+.5)))end
for l,m in pairs(i.tokens or{})do
if al(m)=="Color3"then
ak(k,"t"..l.."_"..m:ToHex():upper())else
ak(k,"n"..l.."_"..string.format("%d",ag(m*1000+.5)))end end
table.sort(k)
for l,m in ac(k)do
ak(j,m)end
if i.font then
ak(j,"f"..i.font)end
if i.still then
ak(j,"x")end
if i.raw then
ak(j,"r")end
return table.concat(j,".")end
function b.Decode(i)
if al(i)~="string"or#i>6000 then
return nil end
i=i:gsub("%s","")
if not i:match"^FISHY1%."then
return nil end
local j={base="Amethyst",paint={},set={}}
local function k(l)
return Color3.fromRGB(tonumber(l:sub(1,2),16),tonumber(l:sub(3,4),16),tonumber(l:sub(5,6),16))end
for l in i:gmatch"[^%.]+"do
local m,n=l:sub(1,1),l:sub(2)
if m=="b"and rawget(aN,n)then
j.base=n elseif m=="p"then
local o,p,q=n:match"^(%d%d?)_(%d%d?%d?)_(%x+)$"
local r=o and b.Parts[tonumber(o)]
if r and#q%8==0 then
local s={}
for t=1,aj(#q/8,r.Fill and b.MAX_STOPS or 1)do
local u=(t-1)*8
ak(s,{color=k(q:sub(u+1,u+6)),position=af(tonumber(q:sub(u+7,u+8),16)/100,0,1)})end
table.sort(s,function(t,u)
return t.position<u.position end)
j.paint[r.Key]={stops=s,angle=tonumber(p)%360}end elseif m=="s"then
local o,p=n:match"^(%l)(%d%d?%d?)$"
for q,r in pairs(b.Settings)do
if r[3]==o then
j.set[q]=af(tonumber(p),r[1],r[2])end end elseif m=="t"or m=="n"then
local o,p=n:match"^(%a+)_(%x+)$"
local q=o and f[o]
if m=="t"and al(q)=="Color3"and#p==6 then
j.tokens=j.tokens or{}
j.tokens[o]=k(p)elseif m=="n"and al(q)=="number"and tonumber(p)then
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
while j==b.DEFAULT_NAME or rawget(aN,j)or b.Find(j)do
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
for q,r in ac(p)do
if l<r then
return o[q]end end
return"Red"end
local k,l=j(i[1].color),j(i[#i].color)
return k==l and k or k.." to "..l:lower()end
function b.Save()
if al(writefile)~="function"then
return end
local i={}
for j,k in ac(b.Saved)do
i[j]={name=k.name,code=b.Encode(k.look)}end
pcall(function()
if al(isfolder)=="function"and al(makefolder)=="function"and not isfolder(aO)then
makefolder(aO)end
writefile(b.FILE,bN:JSONEncode{version=2,current=b.Encode(b.Current),mine=b.Current.mine==true,saved=i})end)end
function b.Load()
if al(readfile)~="function"or al(isfile)~="function"then
return nil end
local i
pcall(function()
if isfile(b.FILE)then
local j=bN:JSONDecode(readfile(b.FILE))
i=b.Decode(j.current)
if i then
i.mine=j.mine==true end
if not j.version and j.current=="FISHY1.bAmethyst"and not i.mine then
i=nil end
table.clear(b.Saved)
for k,l in ac(al(j.saved)=="table"and j.saved or{})do
local m=al(l)=="table"and b.Decode(l.code)
local n=m and b.FreeName(b.CleanName(l.name))
if m and n~=""and#b.Saved<24 then
ak(b.Saved,{name=n,look=m})end end elseif isfile(bP)then
local j=readfile(bP)
if j~="Amethyst"and rawget(aN,j)then
i={base=j,paint={},set={}}end end end)
return i end
local bQ={b.DEFAULT_NAME}
function b.Find(i)
for j,k in ac(b.Saved)do
if k.name==i then
return k,j end end
return nil end
function b.Relist()
table.clear(bQ)
ak(bQ,b.DEFAULT_NAME)
for i,j in ac(b.Saved)do
ak(bQ,j.name)end end
setmetatable(aN,{__index=function(i,j)
if j==b.DEFAULT_NAME or j==b.Current.name then
return f end
local k=b.Find(j)
return k and(b.Resolve(k.look))or nil end})
local function aF()
local i=f.Accent
local j=.3*i.R+.59*i.G+.11*i.B>.55
return j and f.Ink or as(1,1,1)end
local function bR()
if b.Painted.Window then
return b.Painted.Window.Sequence end
local i=f.LensTint
local j=as(i.R*.6,i.G*.6,i.B*.6)
local k=if f.PaneMid.G<.5 then aj(f.PaneTransparency,.3)*.9 else 0
return ColorSequence.new{aJ(.0,f.PaneTop:Lerp(j,k)),aJ(.5,f.PaneMid:Lerp(j,k)),aJ(1.0,f.PaneBottom:Lerp(j,k))}end
local function cV()
return ColorSequence.new{aJ(.00,b.Current.paint.Edge and f.EdgeMid or as(1,1,1)),aJ(.40,f.EdgeMid),aJ(1.00,f.EdgeLow)}end
local function cz()
local i=f.SheenTransparency
return aT(0,i,.55,i+(1-i)*.65,1,1)end
local cA={GlassEdge="rbxassetid://108437916503362",GlassGlow="rbxassetid://99623734860368",Spark="rbxassetid://86707188750389"}
local function bd(i,j)
return TweenInfo.new(i,Enum.EasingStyle[j],Enum.EasingDirection.Out)end
local aa={Now=bd(0,"Quad"),Press=bd(.1,"Quad"),Hover=bd(.18,"Quart"),Leave=bd(.32,"Quart"),Enter=bd(.26,"Quint"),Exit=bd(.16,"Quad"),Move=bd(.4,"Quint")}
local aP={}
local e={ViewportFill=.94,MinWindow=ab(600,400),FooterHeight=28,ResizeGrip=18,HeaderButton=32,HeaderButtons=3,SliceBaseRadius=18,GlowRingInset=28,SidebarWidth=208,SidebarInset=12,SidebarPad=4,BrandHeight=56,TabHeight=38,TabGap=4,TabRadius=10,IconX=12,IconSize=16,SubHeight=28,DrawerPadTop=2,DrawerPadBottom=6,BeadHeight=24,DragHold=.22,DragSlop=8,LiftScale=1.03,PageHeaderHeight=60,PagePadding=14,ColumnGap=12,CardPadding=12,CardRadius=12,ElementGap=8,RowHeight=30,Grip=72,TapSlop=6,PingGood=100,PingFair=200}
e.RailX=e.IconX+e.IconSize/2
e.LabelX=e.IconX+e.IconSize+12
e.HeaderReserve=14+e.HeaderButtons*e.HeaderButton+14
local au={Grip=1400,Quick=900,Move=520,Glide=150,Give=.9}
local bS={TabLens={Height=e.TabHeight,MaxStretch=22,StretchPerSpeed=.045,Squash=5,PressX=4,PressY=2,FlareRest=.62,FlarePeak=.24},Bead={Height=e.BeadHeight,MaxStretch=9,StretchPerSpeed=.035,Squash=1,PressX=0,PressY=0},Slot={Height=e.TabHeight,MaxStretch=12,StretchPerSpeed=.04,Squash=3,PressX=0,PressY=0},ListLens={Height=28,MaxStretch=10,StretchPerSpeed=.03,Squash=3,PressX=0,PressY=0}}
local h={LocalPlayer=a_.LocalPlayer,IsMobile=aK.TouchEnabled and not aK.KeyboardEnabled,ScreenGui=nil,Window=nil,KeybindFrame=nil,Toggled=false,Unloaded=false,Options={},Toggles={},Labels={},Buttons={},DependencyBoxes={},Signals={},UnloadSignals={},Icons={},Themes=aN,ThemeOrder=bQ,Theme=b.DEFAULT_NAME,StartTheme=b.START,Language="en",FontFamily="Gotham",AccentGradient=nil,Registry={},ActivityLog={},ActivityListeners={},CornerRadius=14,DPIScale=1,NotifySide="Right",ShowCustomCursor=true,Cursor="Default",CursorStyles={"Default"},ForceCheckbox=false,ShowToggleFrameInKeybinds=true,ToggleKeybind=Enum.KeyCode.RightControl,Scheme={BackgroundColor=f.PaneMid,MainColor=f.PaneTop,AccentColor=f.AccentDeep,OutlineColor=f.PaneTop,FontColor=f.TextPrimary,RedColor=f.Danger,DarkColor=f.PaneBottom,WhiteColor=as(1,1,1),Font=bn}}
local bx={TextButton={Text="",AutoButtonColor=false},TextLabel={BackgroundTransparency=1,TextSize=14,TextXAlignment=ap.Left,TextTruncate=Enum.TextTruncate.AtEnd}}
for i,j in ac{"Frame","TextButton","ImageLabel","TextLabel","TextBox","ScrollingFrame"}do
local k=Instance.new(j)
k.BorderSizePixel=0
for l,m in pairs(bx[j]or{})do
k[l]=m end
bx[j]=k end
local function a(i,j,k)
local l=bx[i]and bx[i]:Clone()or Instance.new(i)
for m,n in pairs(j)do
l[m]=n end
if k then
l.Parent=k end
return l end
local function ad(i,j,k)
local l=cx:Create(i,j,k)
l:Play()
return l end
local function an(i,j)
return a("UICorner",{CornerRadius=ar(0,j)},i)end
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
o.CornerRadius=ar(0,ag(j*ao.Get(k,l)/l+.5))end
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
local function aW()
return ao.Get("TextSize",100)/100 end
local function a5(i)
local j=i.TextSize
be[i]=j
if aW()~=1 then
i.TextSize=j*aW()end
return i end
function ao.Apply()
local i=aW()
for j,k in pairs(be)do
if j.Parent==nil then
be[j]=nil else
j.TextSize=k*i end end
for j,k in pairs(ao.Bound)do
if j.Parent==nil then
ao.Bound[j]=nil else
k(j)end end end
local at
local function b7(i)
if al(i)=="function"then
return i()end
return f[i]end
local function cC(i)
for j,k in ac(i)do
local l=h.Registry[k[1]]
k[3]=k[3]or l and l[k[2]]or k[1][k[2]]end
return function(j,k)
for l,m in ac(i)do
local n=m[3]
if al(n)~="number"then
n=b7(n)end
local o=1-(1-n)*j
if m[4]then
m[4]:Cancel()end
m[4]=k and ad(m[1],k,{[m[2]]=o})
if not k then
m[1][m[2]]=o end end end end
local bo={}
local a6=nil
local bT={}
local bf={Members={}}
local bU={bf}
local function cW(i)
local j={hidden=i,stale=false,Members={}}
ak(bU,j)
return j end
local function cD(i)
local j=bT[i]or bf
j.Members[i],bT[i],bo[i],h.Registry[i]=nil,nil,nil,nil end
setmetatable(h.Registry,{__newindex=function(i,j,k)
rawset(i,j,k)
bf.Members[j]=k end})
local b8,b9=0,false
local function cX()
local i=h.Registry
for j in pairs(i)do
if j.Parent==nil then
cD(j)end end
for j in pairs(ao.Bound)do
if j.Parent==nil then
ao.Bound[j]=nil end end
for j in pairs(be)do
if j.Parent==nil then
be[j]=nil end end end
local function g(i,j)
local k=h.Registry[i]
local l=bo[i]
if not k then
k={}
rawset(h.Registry,i,k)
bT[i]=a6
local m=a6 or bf
m.Members[i]=k
b8+=1
if b8>=1000 and not b9 then
b9=true
task.defer(function()
b9,b8=false,0
if not h.Unloaded then
cX()end end)end end
if not l then
l={}
bo[i]=l end
for m,n in pairs(j)do
local o=b7(n)
k[m]=n
l[m]=o
i[m]=o end
return i end
local function cE(i,j,k)
if not k and i.Parent==nil then
return cD(i)end
local l=bo[i]
if not l then
l={}
bo[i]=l end
for m,n in pairs(j)do
local o=b7(n)
if l[m]~=o or not(k or m=="Rotation")then
l[m]=o
i[m]=o end end end
local function by(i,j,k)
for l,m in ac(bU)do
if m.hidden or(j and m~=bf)then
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
for p,q in ac(i.Tabs)do
if q~=j and not q.Open and q.Drawer.Size.Y.Offset==0 then
for r,s in ac(q.Drawer:GetDescendants())do
l[s]=true end end end
return function()
if l and(i.ActiveTab~=j or ai(k.CanvasPosition.Y-m)>n/4)then
l=nil end
return l end end
local function cY(i)
if not i.stale then
return end
i.stale=false
for j,k in pairs(i.Members)do
cE(j,k,false)end end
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
local function a0()
local i=b.Painted.Accent
return i and i.Sequence or ColorSequence.new(f.AccentDeep,f.Accent)end
local function cG()
local i=b.Painted.Toggles
return i and i.Sequence or a0()end
local function cZ()
local i=b.Painted.Sliders
return i and i.Sequence or a0()end
local ca=ColorSequence.new(as(1,1,1))
local function aX(i,j,k)
return{Color=function()
local l=b.Painted[i]
if l then
return l.Sequence end
return k and k()or ca end,Rotation=function()
local l=b.Painted[i]
return l and l.Angle or j end}end
function h:Log(i)
ak(self.ActivityLog,1,{time=os.date"%H:%M:%S",title=tostring(i)})
while#self.ActivityLog>20 do
table.remove(self.ActivityLog)end
for j,k in ac(self.ActivityListeners)do
self:SafeCallback(k)end end
local function cb()
local i=h.Scheme
i.BackgroundColor=f.PaneMid
i.MainColor=f.PaneTop
i.AccentColor=f.AccentDeep
i.OutlineColor=f.PaneTop:Lerp(f.AccentDeep,.35)
i.FontColor=f.TextPrimary
i.DarkColor=f.PaneBottom end
local bg={Bold={FontFace=function()
return ay.Bold end},Medium={FontFace=function()
return ay.Medium end},Mono={FontFace=function()
return ay.Mono end}}
local function aq(i,j,k)
local l=bx.TextLabel:Clone()
for m,n in pairs(j)do
if m~="FontFace"then
l[m]=n end end
local m=j.FontFace
g(l,bg[if m==bO then"Mono"elseif m==ax then"Medium"else"Bold"])
if not k then
a5(l)end
l.Parent=i
return l end
local function aC(i,j,k)
local l=b6:GetTextSize(i,j,k,ab(4000,200)).X
return math.ceil(l*aW()*ay.Room)end
local function cc(i,j,k)
return math.ceil(b6:GetTextSize(i,j*aW(),Enum.Font.GothamMedium,ab(k/ay.Room,4000)).Y)end
local function bV(i,j)
local k={}
for l,m in pairs(i)do
k[l]=m end
for l,m in pairs(j or{})do
k[l]=m end
return k end
local bz,bA
local function aY()
if bz then
return bz end
local i=h.ScreenGui
local j=i and i.Parent and i.AbsoluteSize
if j and j.X>0 then
bz=j
return j end
local k=bw.CurrentCamera
return k and k.ViewportSize or ab(1280,720)end
local function cH()
local i=h.ScreenGui
if not(i and i.Parent)then
return bm:GetGuiInset().Y end
bA=bA or ae(0,-i.AbsolutePosition.Y)
return bA end
local function cd()
local i=bw.CurrentCamera
return i and i.ViewportSize or ab(1280,720)end
local function cI(i)
if al(i)=="number"then
return"rbxassetid://"..i end
if al(i)=="string"then
if i:match"^rbxasset"or i:match"^https?://"then
return i end
if tonumber(i)then
return"rbxassetid://"..i end
return h.Icons[i]end
return nil end
local function c_(i)
if al(i)=="EnumItem"then
return i end
local j=i
if al(i)=="table"then
j=i.Value end
if al(j)=="string"then
local k,l=pcall(function()
return Enum.KeyCode[j]end)
if k then
return l end end
return nil end
local bW
do
local i={LeftShift="LShift",RightShift="RShift",LeftControl="LCtrl",RightControl="RCtrl",LeftAlt="LAlt",RightAlt="RAlt",LeftSuper="LCmd",RightSuper="RCmd",Return="Enter",Backspace="Back",CapsLock="Caps",Escape="Esc",PageUp="PgUp",PageDown="PgDn",MB1="MB1",MB2="MB2",MB3="MB3",Zero="0",One="1",Two="2",Three="3",Four="4",Five="5",Six="6",Seven="7",Eight="8",Nine="9"}
function bW(j)
if not j or j==""or j=="None"then
return"None"end
return i[j]or j end end
local function aQ(i)
return i.UserInputType==aI.MouseButton1 or i.UserInputType==aI.Touch end
local bX={}
local function a1(i,j,k)
local l=i.UserInputType==aI.Touch
local m,n={os.clock()},{i.Position}
local o,p
local function q()
o:Disconnect()
p:Disconnect()
bX[q]=nil end
bX[q]=true
o=aK.InputChanged:Connect(function(r)
local s=r.UserInputType
if s~=aI.MouseMovement and s~=aI.Touch or l and r~=i then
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
local function ce(i,j,k,l,m)
m=m or 0
i.InputBegan:Connect(function(n)
if not aQ(n)then
return end
local o,p=0,0
local function q(r)
local s,t=i.AbsolutePosition,i.AbsoluteSize
local u=m*t.Y/ae(1,i.Size.Y.Offset)
return af((r.X-o-s.X-u)/ae(1,t.X-u*2),0,1),af((r.Y-p-s.Y-u)/ae(1,t.Y-u*2),0,1)end
local r,s=q(n.Position)
local t,u=j(r,s)
if t==false then
return end
if t then
local v=i.AbsoluteSize
local w,x=(r-t)*v.X,u and(s-u)*v.Y or 0
if ai(w)<14 and ai(x)<14 then
o,p=w,x else
k(r,s)end end
a1(n,function(v)
k(q(v))end,l)end)end
local function c0()
local i,j=pcall(function()
return aM"Stats".Network.ServerStatsItem["Data Ping"]:GetValue()end)
if i and al(j)=="number"and j>0 then
return j end
local k=a_.LocalPlayer
if k then
local l,m=pcall(k.GetNetworkPing,k)
if l and al(m)=="number"and m>0 then
return m*1000 end end
return nil end
local function cf(i)
if h.Unloaded then
return end
local j={}
if bc:IsStudio()and not bc:IsRunning()then
ak(j,aM"StarterGui")else
if al(gethui)=="function"then
local k,l=pcall(gethui)
if k and al(l)=="Instance"then
ak(j,l)end end
ak(j,aM"CoreGui")
if a_.LocalPlayer then
ak(j,a_.LocalPlayer:WaitForChild"PlayerGui")end end
for k,l in ac(j)do
if pcall(function()
i.Parent=l end)and i.Parent==l then
return end end end
function h:GiveSignal(i)
if self.Unloaded then
i:Disconnect()else
ak(self.Signals,i)end
return i end
function h:SafeCallback(i,...)
if al(i)~="function"then
return end
task.spawn(function(...)
local j,k=pcall(i,...)
if not j then
warn("[FishyUI] callback error: "..tostring(k))end end,...)end
local am={active={},pending={},stepping=false,connection=nil,frame=0}
function am.Solve(i,j,k,l,m,n)
local o,p=math.sqrt(l),i-k
local q=math.exp(-o*m*n)
if m>=1 then
local r=j+o*p
return k+(p+r*n)*q,(j-o*r*n)*q end
local r,s=o*math.sqrt(1-m*m),o*m
local t,u=math.sin(r*n),math.cos(r*n)
local v=(j+s*p)/r
return k+(p*u+v*t)*q,(j*u-(s*v+r*p)*t)*q end
function am.Wake(i)
if h.Unloaded then
return end
if am.stepping then
i.Again=true
ak(am.pending,i)elseif not i.Awake then
i.Awake=true
ak(am.active,i)end
if am.connection then
return end
am.connection=bc.RenderStepped:Connect(function(j)
j=aj(j,.25)
local k=aj(j,1/20)
local l=ae(1,math.ceil(k*240))
local m=k/l
am.frame+=1
am.stepping=true
for n=1,2 do
for o,p in ac(am.active)do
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
am.stepping=false
local n={}
for o,p in ac(am.active)do
if p.Awake then
ak(n,p)end end
for o,p in ac(am.pending)do
if p.Again and not p.Awake then
p.Awake=true
ak(n,p)end
p.Again=nil end
am.active=n
table.clear(am.pending)
if#n==0 then
am.Stop()end end)end
function am.Stop()
if am.connection then
am.connection:Disconnect()end
am.connection=nil
table.clear(am.active)
table.clear(am.pending)end
local function bB(i,j,k,l,m)
m=m or.01
local n={value=k,velocity=0,target=k,Whole=true}
function n:Step(o)
self.value,self.velocity=am.Solve(self.value,self.velocity,self.target,i,j,o)
if ai(self.target-self.value)<m and ai(self.velocity)<m*10 then
self.value,self.velocity=self.target,0
return false end
return true end
function n:Render()
l(self.value,self.velocity)end
function n:Set(o)
if o==self.target and self.value==o and self.velocity==0 then
return end
self.target=o
am.Wake(self)end
function n:Snap(o)
self.value,self.target,self.velocity=o,o,0
l(o,0)end
l(k,0)
return n end
local function cJ(i,j,k)
if al(k)=="number"then
i[j]=k else
g(i,{[j]=k})end end
local function bY(i,j,k,l)
local m=g(a("ImageLabel",{Name="GlassEdge",Size=ah(1,1),BackgroundTransparency=1,Image=cA.GlassEdge,ScaleType=Enum.ScaleType.Slice,SliceCenter=Rect.new(50,50,78,78),SliceScale=ae(j,1)/e.SliceBaseRadius,ZIndex=l or 1},i),{ImageColor3=function()
return b.Current.paint.Edge and as(1,1,1)or f.Rim end})
cJ(m,"ImageTransparency",k)
g(a("UIGradient",{Rotation=104,Transparency=aT(0,0,.50,.30,1,.08)},m),{Color=cV})
return m end
local function bp(i,j,k,l)
local m=g(a("ImageLabel",{Name="Shadow",AnchorPoint=ab(.5,.5),Position=ah(.5,.5),Size=d(1,j*2,1,j*2),BackgroundTransparency=1,Image=cA.GlassGlow,ScaleType=Enum.ScaleType.Slice,SliceCenter=Rect.new(50,50,78,78),SliceScale=j/e.GlowRingInset,ZIndex=l or 0},i),{ImageColor3="Shadow"})
cJ(m,"ImageTransparency",k)
return m end
local function c1(i,j,k,l)
local m=g(a("Frame",{Name="Specular",AnchorPoint=ab(.5,0),Position=d(.5,0,0,1),Size=d(1,-j,0,1),BackgroundColor3=as(1,1,1),ZIndex=l or 1},i),{BackgroundTransparency=function()
return 1-(1-k)*(1-f.Calm)end})
a("UIGradient",{Transparency=aT(0,1,.5,0,1,1)},m)
return m end
local function bC()
local i=f.PaneMid
return af((i.R*.3+i.G*.6+i.B*.1-.35)/.3,0,1)end
local function bh(i)
local j,k=b.Painted.Popups,b.Painted.Window
if j then
return b.Sample(j.Stops,i)end
local l=if k and#k.Stops>1 then.3 else 1
local m=f.LensTint
local n=(1-bC())*(.2+.8*af((ae(f.Rim.R,f.Rim.G,f.Rim.B)-.58)/.42,0,1))*(1-.7*f.Calm)
local o=as(m.R*.54,m.G*.56,m.B*(.76-.2*f.Calm))
local p,q=f.PaneMid:Lerp(f.PaneTop,l):Lerp(o,.42*n),f.PaneMid:Lerp(o,.3*n)
local r=f.PaneMid:Lerp(f.PaneBottom,l):Lerp(o,.2*n):Lerp(f.AccentDeep,.08)
if i<.5 then
return p:Lerp(q,i*2)end
return q:Lerp(r,i*2-1)end
local function bZ()
return ColorSequence.new{aJ(0,bh(0)),aJ(.5,bh(.5)),aJ(1,bh(1))}end
local function bi()
local i,j=bh(.5),f.Accent
for k=1,20 do
if b.Contrast(j,i)>=b.READABLE then
break end
j=j:Lerp(f.TextPrimary,.1)end
return j end
local function bD()
return ae(0,f.BorderTransparency-.12)end
local function cg(i,j,k,l)
i.BackgroundColor3=as(1,1,1)
g(i,{BackgroundTransparency=l and"WindowClear"or"PaneTransparency"})
local m=an(i,j)
local n=g(a("UIGradient",{Rotation=115},i),l and aX("Window",115,bR)or aX("Popups",90,bZ))
if l then
g(n,{Transparency=function()
return aT(0,.05*(1-f.Calm),1,.08*(1-f.Calm))end})end
local o=g(ao.Border(i),{Color="Rim",Transparency="BorderTransparency"})
a("UIGradient",{Rotation=110,Transparency=aT(0,0,.45,.72,1,.4)},o)
local p=c1(i,j*4,.35,k-1)
local q=bY(i,j,"EdgeTransparency",k)
return{Corner=m,Border=o,Specular=p,Edge=q}end
local function c2()
return 1-f.CardFill end
local function c3()
return b.Current.paint.Borders and.4 or.68+f.BorderTransparency*.3 end
local function cK(i)
return function()
return b.Painted[i]and as(1,1,1)or f.Deep end end
local function cL()
return.5+.28*ae(bC(),f.Field.G)end
local function c4()
local i=not b.Painted.Window and ae(bC(),af(f.Field.G*2-1,0,1))or 0
return f.Glyph:Lerp(f.Deep,.4*(1-i))end
local function bE()
return if b.Current.paint.Borders then f.Rim else f.Rim:Lerp(f.LensTint,ae(bC(),.85))end
local function bq(i,j,k)
local l=cg(i,j,k)
g(i,{BackgroundTransparency="PopupClear"})
return l end
local a7,a2,br,aR=1,2,3,4
local function bF(i,j)
local k={t=-1}
k.Clip=a("Frame",{Name="Join",BackgroundTransparency=1,ClipsDescendants=true,Visible=false,ZIndex=j},i)
k.Ring=a("Frame",{BackgroundTransparency=1,AnchorPoint=ab(.5,.5)},k.Clip)
local function l(m,n)
local o=a("Frame",{BackgroundTransparency=1,Position=c(n,n),Size=d(1,-n*2,1,-n*2),ZIndex=m},k.Ring)
a("UICorner",{CornerRadius=ar(.5,0)},o)
return a("UIStroke",{},o)end
k.GlassStroke,k.RimStroke=l(1,0),l(2,1)
g(k.RimStroke,{Color="Rim",Transparency=bD})
g(k.GlassStroke,{Color=function()
return bh(ae(0,k.t))end})
function k.Place(m,n,o,p,q,r,s,t,u)
m(k.Clip,"Visible",p>=1)
if p<1 then
return end
local v=3
local w=if n<=a2 then not o else o
local x,y,z,A
if n%2==1 then
x,y=w and q-p or s-v,n==a7 and r or t-p
z,A=w and 0 or p+v,n==a7 and p or 0
m(k.Clip,"Size",c(p+v,p))else
x,y=n==aR and q or s-p,w and r-p or t-v
z,A=n==aR and p or 0,w and 0 or p+v
m(k.Clip,"Size",c(p,p+v))end
m(k.Clip,"Position",c(x,y))
m(k.Ring,"Position",c(z,A))
m(k.Ring,"Size",c(p*2,p*2))
m(k.GlassStroke,"Thickness",math.ceil(p*.45)+v+2)
local B=ag(af((y+p/2)/ae(1,u),0,1)*20+.5)/20
if B~=k.t then
k.t=B
k.GlassStroke.Color=bh(B)end end
return k end
local function b_(i,j)
g(i,{BackgroundColor3=cK"Cards",BackgroundTransparency=c2})
ao.Corner(i,j,"CardCorner",12)
g(a("UIGradient",{},i),aX("Cards",90))
return g(ao.Border(i),{Color="Rim",Transparency=c3})end
local function a8(i,j,k)
local function l()
return not k and b.Painted.Fields end
g(i,{BackgroundColor3=function()
return l()and as(1,1,1)or f.Field end,BackgroundTransparency=function()
if l()then
return.12 end
return aj(f.FieldTransparency,.5+.4*ae(bC(),f.Field.G))end})
ao.Corner(i,j,"ButtonCorner",9)
local m=a("UIGradient",{Transparency=aT(0,0,1,.35),Rotation=90},i)
if not k then
g(m,aX("Fields",90))end
return g(ao.Border(i,.78),{Color=bE})end
local function cM(i,j,k,l)
local m=h.Registry[i].BackgroundTransparency
local function n()
local o=m()
return k.Disabled and o+(1-o)*.5 or o end
g(i,{BackgroundTransparency=n})
return function()
l.TextTransparency=k.Disabled and.5 or 0
i.BackgroundTransparency=n()
ad(j,aa.Now,{Transparency=k.Disabled and.9 or.78})end end
local function ch(i,j,k,l)
local m=a("Frame",{Name="Fill",BackgroundColor3=as(1,1,1),ZIndex=j},i)
g(a("UIGradient",{},m),{Color=k,Rotation=function()
local n=b.Painted[l]or b.Painted.Accent
return n and n.Angle or 0 end})
return m end
local function b0(i,j,k,l)
local m=g(a("Frame",{Name="Knob",AnchorPoint=ab(.5,.5),Size=c(j,j),ZIndex=l},i),{BackgroundColor3=function()
return(b.Current.paint.Knobs or f.Knob.G>.5)and f.Knob or as(1,1,1)end})
if k then
an(m,k)end
g(a("UIStroke",{Transparency=.65},m),{Color=function()
return b.Current.paint.Knobs and b.Luminance(f.Knob)<.2 and as(1,1,1)or f.Ink end})
return m end
local function ci()
if b.Painted.Tabs then
return.25 end
return if b.Painted.Accent or b.Painted.Window then.62 else.62+.04*math.ceil(ae(0,b.Luminance(f.Accent)-.5)*12.5)end
local function a3(i,j,k,l,m)
local n=g(a("Frame",{Name="Lens",AnchorPoint=ab(.5,.5),Position=ah(.5,.5),Size=ah(1,1),BackgroundColor3=as(1,1,1),ZIndex=k},i),{BackgroundTransparency=ci})
an(n,j)
g(a("UIGradient",{Transparency=NumberSequence.new(0,m and 0 or.63)},n),aX("Tabs",0,a0))
if l then
g(a("UIStroke",{ApplyStrokeMode=Enum.ApplyStrokeMode.Border,Transparency=.6},n),{Color="Accent"})end
return n end
local function bs(i,j,k,l,m)
local n=a("Frame",{Name="Tile",AnchorPoint=ab(.5,.5),Size=c(k,l),BackgroundColor3=as(1,1,1),ZIndex=j},i)
an(n,m or 8)
g(a("UIGradient",{Rotation=45},n),{Color=a0})
return n end
local function c5(i,j)
local k=ae(i.AbsoluteSize.X,i.AbsoluteSize.Y)
local l=g(a("Frame",{Name="Pulse",AnchorPoint=ab(.5,.5),Position=ah(.5,.5),Size=c(0,0),BackgroundTransparency=.72,ZIndex=j or 5},i),{BackgroundColor3="Accent"})
an(l,999)
ad(l,aa.Move,{Size=c(k*1.3,k*1.3),BackgroundTransparency=1})
av(aa.Move.Time,function()
l:Destroy()end)end
local function cj(i,j,k)
local l=a("TextButton",{Name=j,BackgroundTransparency=1,AnchorPoint=ab(1,0),Position=d(1,-e.PagePadding-k*e.HeaderButton,0,14),Size=c(e.HeaderButton,e.HeaderButton),ZIndex=20},i)
local m
local function n(o)
if not m then
m=g(a("Frame",{Name="Plate",AnchorPoint=ab(.5,.5),Position=ah(.5,.5),Size=d(1,-6,0,24),BackgroundTransparency=1,ZIndex=20},l),{BackgroundColor3="LensTint"})
an(m,7)end
ad(m,o and aa.Hover or aa.Leave,{BackgroundTransparency=o and.8 or 1})end
local o=a("UIScale",{Scale=1},l)
l.MouseEnter:Connect(function()
n(true)
ad(o,aa.Enter,{Scale=1.08})
at"Hover"end)
l.MouseLeave:Connect(function()
n(false)
ad(o,aa.Leave,{Scale=1})end)
l.MouseButton1Down:Connect(function()
ad(o,aa.Press,{Scale=.9})end)
l.MouseButton1Up:Connect(function()
ad(o,aa.Enter,{Scale=1.08})end)
l.MouseButton1Click:Connect(function()
at"Press"end)
return l end
local function c6(i,j)
local k=a("TextButton",{Name="Close",BackgroundTransparency=1,AnchorPoint=ab(1,0),Position=d(1,-12,0,10),Size=c(18,18),ZIndex=30},i)
local l=g(a("Frame",{Size=ah(1,1),BackgroundTransparency=.9,ZIndex=30},k),{BackgroundColor3="LensTint"})
an(l,6)
local m=g(a("Frame",{AnchorPoint=ab(.5,.5),Position=ah(.5,.5),Size=c(9,2),ZIndex=31},k),{BackgroundColor3="TextSecondary"})
an(m,1)
k.MouseEnter:Connect(function()
ad(l,aa.Hover,{BackgroundTransparency=.76})
ad(m,aa.Hover,{Size=c(11,2),BackgroundColor3=f.TextPrimary})
at"Hover"end)
k.MouseLeave:Connect(function()
ad(l,aa.Leave,{BackgroundTransparency=.9})
ad(m,aa.Leave,{Size=c(9,2),BackgroundColor3=f.TextSecondary})end)
k.MouseButton1Click:Connect(function()
j:ClosePopup()end)
return k end
local function bt(i,j,k,l)
local m=k.Axis~="X"
local n,o=m and i.Position.X or i.Position.Y,m and i.Size.X or i.Size.Y
local p={Whole=true,Late=true,value=0,velocity=0,target=0,targetFn=nil,length=k.Height or k.Width,press=0,pressVelocity=0,pressTarget=0,holdUntil=0}
local function q()
if p.targetFn then
return p.targetFn()end
return p.target end
local r=aG()
local function s()
local t=ai(p.velocity)
local u=aj(k.MaxStretch,t*k.StretchPerSpeed)
local v=ag(p.value-u*(p.velocity>=0 and.65 or.35)+.5)
u=ag(u+.5)
local w=(u/k.MaxStretch)*k.Squash
local x=ae(0,p.press)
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
if t~=am.frame then
t,u=am.frame,q()end
local w=u
self.value,self.velocity=am.Solve(self.value,self.velocity,w,au.Move,au.Give,v)
self.press,self.pressVelocity=am.Solve(self.press,self.pressVelocity,self.pressTarget,au.Quick,au.Give,v)
if os.clock()>=self.holdUntil and ai(w-self.value)<.05 and ai(self.velocity)<.5 and ai(self.pressTarget-self.press)<.002 and ai(self.pressVelocity)<.02 then
self.value,self.velocity=w,0
self.press,self.pressVelocity=self.pressTarget,0
return false end
return true end
p.Render=s
function p:SetTarget(v)
if al(v)=="function"then
self.targetFn=v else
self.targetFn,self.target=nil,v end
t=-1
am.Wake(self)end
function p:Wake(v)
if v then
self.holdUntil=ae(self.holdUntil,os.clock()+v)end
am.Wake(self)end
function p:Snap()
self.value,self.velocity=q(),0
s()end
function p:SetPressed(v)
self.pressTarget=v and 1 or 0
am.Wake(self)end
return p end
local az={New={},Lists={}}
function az.Clip(i,j)
local k=az.Lists[i]
local l=i.AbsolutePosition.Y
local m=l+i.AbsoluteWindowSize.Y
for n=#k,1,-1 do
local o=k[n]
if not o.Parent then
table.remove(k,n)else
local p=o.AbsoluteSize
local q,r=o.AbsolutePosition.Y+p.Y/2,ae(p.X,p.Y)/2
local s=q-r>=l-.5 and q+r<=m+.5
if o.Visible~=s then
j[o]=s end end end end
function az.Look(i)
local j={}
for k in pairs(i)do
if az.Lists[k]then
az.Clip(k,j)end end
for k,l in pairs(j)do
k.Visible=l end end
function az.Sort()
az.Due=false
local i,j={},{}
for k,l in ac(az.New)do
local m=l:FindFirstAncestorWhichIsA"ScrollingFrame"
if m then
local n=az.Lists[m]
if not n then
n={}
az.Lists[m]=n
local function o()
if#az.New>0 then
az.Sort()end
az.Look{[m]=true}end
for p,q in ac{"CanvasPosition","AbsoluteSize","AbsoluteCanvasSize"}do
m:GetPropertyChangedSignal(q):Connect(o)end
m.Destroying:Connect(function()
az.Lists[m]=nil end)end
ak(n,l)
i[m]=true elseif l.Parent and not l:FindFirstAncestorWhichIsA"ScreenGui"then
ak(j,l)end end
az.New=j
az.Look(i)end
function az.Add(i)
ak(az.New,i)
if az.Due then
return end
az.Due=true
av(0,az.Sort)end
local function cN(i,j)
local k=a("Frame",{Name="Chevron",AnchorPoint=ab(.5,.5),BackgroundTransparency=1,Size=c(10,10),ZIndex=j},i)
local l={}
for m,n in ac{45,-45}do
l[m]=a("Frame",{AnchorPoint=ab(.5,.5),Position=d(.5,0,.5,m==1 and-2 or 2),Size=c(6,1.5),Rotation=n,ZIndex=j},k)
az.Add(l[m])end
return k,l end
local function c7(i,j)
local k=a("Frame",{Name="Check",AnchorPoint=ab(.5,.5),Position=ah(.5,.5),BackgroundTransparency=1,Size=c(12,12),ZIndex=j},i)
local l=g(a("Frame",{AnchorPoint=ab(.5,.5),Position=c(2.9,7.3),Size=c(0,2),Rotation=45,ZIndex=j},k),{BackgroundColor3=aF})
local m=g(a("Frame",{AnchorPoint=ab(.5,.5),Position=c(7.3,5.6),Size=c(0,2),Rotation=-50,ZIndex=j},k),{BackgroundColor3=aF})
an(l,1)
an(m,1)
az.Add(l)
az.Add(m)
local n=0
local function o(p,q)
n+=1
local r=n
if q then
l.Size=c(p and 4.5 or 0,2)
m.Size=c(p and 9 or 0,2)
return end
if p then
ad(l,aa.Press,{Size=c(4.5,2)})
av(.08,function()
if r==n then
ad(m,aa.Exit,{Size=c(9,2)})end end)else
ad(m,aa.Exit,{Size=c(0,2)})
ad(l,aa.Exit,{Size=c(0,2)})end end
return k,o end
local aw={SessionStart=os.clock(),Fps=0,Ping=nil,Region="--",Listeners={},Running=false}
function aw.Strength(i)
if not i or i<=0 then
return 0 end
if i<=e.PingGood then
return 3 end
if i<=e.PingFair then
return 2 end
return 1 end
function aw.StrengthColor(i)
if i>=3 then
return f.Accent end
if i==2 then
return f.Warning end
return f.Danger end
function aw.Clock(i)
i=ae(0,ag(i))
return string.format("%02d:%02d:%02d",ag(i/3600),ag(i%3600/60),i%60)end
function aw.OnTick(i)
ak(aw.Listeners,i)end
function aw.Tell()
for i,j in ac(aw.Listeners)do
h:SafeCallback(j)end end
function aw.Start()
if aw.Running then
return end
aw.Running=true
task.spawn(function()
local i=a_.LocalPlayer
if not i then
return end
local j,k=pcall(function()
return aM"LocalizationService":GetCountryRegionForPlayerAsync(i)end)
if j and al(k)=="string"and k~=""then
aw.Region=k end end)
local function i()
aw.Ping=c0()
aw.Tell()end
local function j()
if h.Unloaded then
return end
i()
aw.Timer=av(1,j)end
task.defer(j)end
local ck,a9={},nil
function aw.CountFrames(i,j)
ck[i]=j or nil
if next(ck)==nil then
if a9 then
a9:Disconnect()end
a9=nil elseif not a9 then
local k,l,m=0,0,.25
a9=bc.Heartbeat:Connect(function(n)
k+=1
l+=n
if l<m then
return end
aw.Fps=ag(k/l+.5)
k,l=0,0
if m<1 then
m=1
aw.Tell()end end)end end
function aw.Stop()
table.clear(ck)
if a9 then
a9:Disconnect()end
a9=nil
if aw.Timer then
task.cancel(aw.Timer)end
aw.Timer=nil end
local bG=aO.."/setup.json"
local aB={TabOrder={},Folds={},FontFamily="Gotham",Pill=""}
local function bj()
if al(writefile)~="function"then
return end
pcall(function()
if al(isfolder)=="function"and al(makefolder)=="function"and not isfolder(aO)then
makefolder(aO)end
writefile(bG,bN:JSONEncode(aB))end)end
local function cO()
if al(readfile)~="function"or al(isfile)~="function"then
return end
pcall(function()
if not isfile(bG)then
return end
local i=bN:JSONDecode(readfile(bG))
if al(i)~="table"then
return end
for j,k in pairs(i)do
if al(k)==al(aB[j])then
aB[j]=k end end end)end
local function c8()
aB.FontFamily,aB.Pill,aB.SoundEnabled,aB.SoundVolume,aB.TabOrder,aB.Folds="Gotham","",true,.6,{},{}
if al(delfile)=="function"and al(isfile)=="function"then
pcall(function()
if isfile(bG)then
delfile(bG)end
if isfile(bP)then
delfile(bP)end end)else
bj()end end
function h:SetLanguage()
return true end
function h:T(i)
return i=="factory_reset"and"Factory Reset"or i end
local bH={{Name="Gotham",Font=Enum.Font.Gotham,Weights={400,500,700,900}},{Name="Builder",Font=Enum.Font.BuilderSans},{Name="Roboto",Font=Enum.Font.Roboto},{Name="Nunito",Font=Enum.Font.Nunito,Label=11},{Name="Ubuntu",Font=Enum.Font.Ubuntu},{Name="Source",Font=Enum.Font.SourceSans,Label=12},{Name="Titillium",Font=Enum.Font.TitilliumWeb,Label=12},{Name="Josefin",Font=Enum.Font.JosefinSans,Label=11},{Name="Oswald",Font=Enum.Font.Oswald,Label=12},{Name="Merriweather",Font=Enum.Font.Merriweather,Room=1.08},{Name="Fredoka",Font=Enum.Font.FredokaOne,Weights={400}},{Name="Mono",Font=Enum.Font.RobotoMono,Room=1.12}}
for i,j in ac(bH)do
j.Family=Font.fromEnum(j.Font).Family
j.Weights=j.Weights or{400,700}
b.Fonts[j.Name]=j end
local cl={[100]="Thin",[200]="ExtraLight",[300]="Light",[400]="Regular",[500]="Medium",[600]="SemiBold",[700]="Bold",[800]="ExtraBold",[900]="Heavy"}
local function bI(i,j)
return Font.new(i.Family,Enum.FontWeight[cl[af(ag(j/100+.5),1,9)*100]])end
local function c9(i)
if i.Learned then
return true end
local j,k=pcall(function()
return b6:GetFamilyInfoAsync(i.Family)end)
if not j or al(k)~="table"or al(k.Faces)~="table"then
return false end
local l,m={},{}
for n,o in pairs(k.Faces)do
local p=al(o.Weight)=="EnumItem"and o.Weight.Value or tonumber(o.Weight)
if p and cl[p]and not l[p]then
l[p]=true
ak(m,p)end end
if#m==0 then
return false end
table.sort(m)
i.Weights,i.Learned=m,true
return true end
local function b1()
local i=b.Current
local j=b.Fonts[i.font or aB.FontFamily]or bH[1]
local k=i.set.Weight or 500
local l=aj(900,k+200)
local m=j.Name..k
h.FontFamily=j.Name
if ay.Id==m then
return false end
ay.Id=m
ay.Bold,ay.Medium=bI(j,l),bI(j,k)
ay.Mono=if j.Name=="Mono"then ay.Bold else bO
ay.Room=(j.Room or 1)*(1+ae(0,l-700)/200*.08)
h.Scheme.Font=ay.Bold
return true end
function h:SetFontFamily(i)
local j=b.Current
if j.font and not self:_mayRestyle()then
return true end
aB.FontFamily=(b.Fonts[i]or bH[1]).Name
bj()
if j.font then
j.font=nil
b.Save()end
if b1()then
ao.Apply()end
by()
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
local E=af(C/2,aj(C,i),j)
local F=l:ToLocal(aK:GetMouseLocation()).X
if F<x.X or F>y.X then
F=(x.X+y.X)/2 end
local G=E/2+aj(k*.8,(C-E)/2)
F=af(F,x.X+G,ae(x.X+G,y.X-G))
local H=a("Frame",{Name="Pour",BackgroundTransparency=1,Size=ah(1,1)})
local I=a("Frame",{Name="Cut",BackgroundTransparency=1,ClipsDescendants=z,ZIndex=2,Position=z and c(-4000,t and A-4000 or A)or nil,Size=c(9000,4000)},H)
local J,K=z and 4000 or 0,if not z then 0 elseif t then 4000-A else-A
local L=a("Frame",{Name="Inner",BackgroundTransparency=1,Size=c(o,p),ZIndex=2})
for M,N in ac(m:GetChildren())do
if N:IsA"GuiObject"and N.Name~="Specular"and N.Name~="GlassEdge"then
N.Parent=L end end
L.Parent=m
a("TextButton",{Name="Catcher",BackgroundTransparency=1,Size=ah(1,1),ZIndex=0},m)
a("Folder",{Name="PopupCatcher"},H)
m.AnchorPoint,m.ZIndex,m.ClipsDescendants=Vector2.zero,2,true
m.Parent=I
local M=bp(I,20,"ShadowTransparency",0)
M.AnchorPoint=Vector2.zero
local N=z and{bF(I,3),bF(I,3)}or{}
local O=aG()
local P,Q=t and 2 or 4,t and 4 or 2
local R,S=ae(1,ai(w[P]-A)),p
local T={F-E/2,A,F+E/2,A}
local U,V={0,0,0,0},{T[1],A,T[3],A}
local W=true
local X={Shell=H}
function X:Step(Y)
local Z=ai(T[P]-A)/R
V[P],V[Q]=W and w[P]or A,W and Z>.86 and w[Q]or A
local _=af(if not W then Z*1.1-.25 elseif D then Z*1.1 else Z*1.25-.12,0,1)
if W then
_=D and _^.6 or _*_*(3-2*_)end
V[1]=F-E/2+(w[1]-F+E/2)*_
V[3]=F+E/2+(w[3]-F-E/2)*_
local aD=false
for aE=1,4 do
local aH=V[aE]-T[aE]
if ai(aH)>.12 or ai(U[aE])>3 then
T[aE],U[aE]=am.Solve(T[aE],U[aE],V[aE],W and aE%2==0 and au.Move or au.Quick,1,Y)
aD=true else
T[aE],U[aE]=V[aE],0 end end
return aD and(W or ai(T[P]-A)>3)end
function X:Render()
local Y,Z=ag(T[1]+.5),ag(T[2]+.5)
local _,aD=ae(Y+2,ag(T[3]+.5)),ae(Z+1,ag(T[4]+.5))
local aE,aH=_-Y,aD-Z
local aL=ai((t and aD or Z)-A)
local aS=W and aj(28,aE*.34)*af(1.3-2*aH/p,0,1)or 0
local aU=ag(aj(ae(s,aS),aE/2,ae(aH,4))+.5)
local aV=z and ag(aU*af(1-aL/6,0,1)+.5)or 0
local aZ=t and Z or Z-aV
O(m,"Position",c(Y+J,aZ+K))
O(m,"Size",c(aE,aH+aV))
O(r,"CornerRadius",ar(0,aU))
local a4=ag(af(1-ai(T[P]-A)/R,0,1)*18+.5)
O(L,"Position",c(0,w[2]-aZ-B*a4))
O(L,"Size",c(q and o or aE,S))
O(L,"Visible",aH>26)
O(M,"Position",c(Y-20+J,aZ-20+K))
O(M,"Size",c(aE+40,aH+aV+40))
for ba,bb in ac(N)do
local bk=if ba==2 then y.X-_ else Y-x.X
local bl=ag(af(aj(bk,aH*.5,k*(1-aL/4)),0,k)+.5)
bb.Place(O,t and br or a7,(ba==2)~=t,bl,Y+J,Z+K,_+J,aD+K,t and 4000 or aH+aV)end
if not W and not X.gone and ai(T[P]-A)<=3 then
X.gone=true
task.defer(function()
H:Destroy()
if h.Unloaded or not n.Parent or n:FindFirstChildOfClass"UIScale"then
return end
local ba=a("UIScale",{Scale=1.025},n)
ad(ba,aa.Move,{Scale=1})
av(aa.Move.Time,function()
ba:Destroy()end)end)end end
function X.Fit(Y)
if Y==S then
return end
S=Y
if t then
w[2]=w[4]-S else
w[4]=w[2]+S end
R=af(ai(w[P]-A),1,R)
am.Wake(X)end
function X.Close()
W,m.Interactable=false,false
am.Wake(X)end
X:Render()
am.Wake(X)
return X end end
local aL,bJ,a4,bu,cP,cQ,aD,cm
do
local i="iVBORw0KGgoAAAANSUhEUgAABAAAAAEYBAMAAAAwjpnhAAAAG1BMVEX///////////////////////////////////8HBRbfAAAACXRSTlMAKFB9r+taqv8mVsscAAAcaUlEQVR42u1dPXPcRrY9AKmmI7vJQHa0DzMBxdA/wT/B8UbQBEOFJAPtWAHXYiDPMpCYPWqCITbZ2OvV5rIk59RXFTnBEPrYKlvBqCnZr5awDbygu9EXPRiSkvbVC3BPlaTRDNBfuH37nntvNwBGoxEEEsXbz/H7PoD5L/DbvQh5CiCQKI693x6YP3fNzaG51n5+HiF/acp4Zu59KFH88iV+vfMFfrv/OX5/RO4JJIo35NonpGz7+1tzz8sv8NsPX+LXb73flfl84Uv8+h1puzL//vIlfv27+f+8KeM7rw1N7n/Ic6DZYAFgAWCwADBYABgMBoPROD9AaDgm5biWAysAc4YHX/gSv/7jc/z+2PDSZ4bDWj45T+6134cR8n8Z7urz1GPz502E/IXhwPcNbz4m/DbwOOy3hHc/83iw/xvl8bb9T0g7Kcduav/ZBmAjkMECwGABYLAAMBgMBqNZfgDLH20s/LkXr6Yc9M4X+O17wmGPSRzbj5Nbnmzj2P809dgybfz8GanD5+AWlovD49m0jSBlpuTeecOv92mnSRv+1fD+sw3ARiCDBYDBAsBgAWAwGAxGs/wAln9Sf8D3hIsGJGa973HcZybv3HLcOZL37ue873u89iHh0Y89nqu8+9+QmL3ltD7/fenl9Nsyfib9+47EyZVpx5OG959tADYCGSwADBYABgsAg8FgMJrlB5gzPPQxyXn3Y+J2f/sPJrf8occzHxgO+oJwWspT52ti5ZRn+zw59PgsCMd+WbOHXnl10DJsLH3uc/z+lPD1fVJ3k/vPNgAbgQwWAAYLAIMFgMFgMBjN8gP4nPGxt0fd/mb3lz8l+e3HHk99bH6/4+W4/0zy6v14NuWxDzwui5oyvvX4scUFUi/No/c/0/bVceam9Z9tADYCGSwADBYABgsAg8FgMJrlB6Dn5f3Ly2/3c8gpz/X3nM8TDkrPvafxaHpGneXYNu/9ufkzK6ZOc9x9/k7rp5z8kbf//h7pI+XYTe4/2wBsBDJYABgsAAwWAAaDwWA0yw8wR/a9v/Ti1cfeeXr0vPwXJG7+xsulpzFoe6/dQ1+X8055bN25dqFXdt1+evrbQ+8sP//cvbCmrU3tP9sAbAQyWAAYLAAMFgAGg8FgNMsPQPPev4U7T+4F2QdPuaOfv055aUjO05vzeHJaw3mDmt9D8s69Z179LwjP9cu84J3JX/fePxvHf1Lzjr+m9p9tADYCGSwADBYABgsAg8FgMJrlBwi899/d9+LNlOs+IWfl7cOdcffkjHPyAu899995HHauJsf+Xg0Pfu7ltVfWMu9sv5+9c//pOXkXPL7c5P6zDcBGIIMFgMECwGABYDAYDEYz/QAK1fPzH3k81L5Pz+5RD2fw1JeGK//dy5m3efVPyD76hzX1Uj4czHh3H83lT0n7fiDv/rvr8XyF6vn+d0kdTe4/2wBsBDJYABgsAAwWAAaDwWA00w9wbN6P9y3c2fiPPa76xvDZO4TrWh7s55/freGyPxMO/Ii88/4ZaQPlqXM19aek3J+99/GlpC1PvDZa3v625rz+JvefbQA2AhksAAwWAAYLAIPBYDCa5wewPPMXkvNuuWpKeOYzwlN/IPnt/jv0Qo/bnhbLDma8n2+fNtKLy9+r2U8P0uYX5t/nXswepIy7mM4FaGL/2QZgI5DBAsBgAWCwADAYDAajmX4Aeg6ePUvugbfH3HJImvdel3d+l3DN0NsLb/mqPevumVe+5cnzpO7jGk79xIu5/+zlxd/zyg69WP63mH4nQBP7zzYAG4EMFgAGCwCDBYDBYDAYzfMDHHt72Z97+ef0d8slvyc8lvLZN+S8e1qG5bk23v2IxMPf1Jyb99iLx9PzDPdpBwgHp1z6qRdXD0m/7Dl5c9479prYf7YB2AhksAAwWAAYLAAMBoPBaJYfYK7mXfUvyBn4Kfk+RTWP/WXNeXtvzPf3yRn7d+Fy5S3nnSO5689r4uKUu77w9rTPezF3W/9bL/d+znvHXh2Xbnr/2QZgI5DBAsBgAWCwADAYDAajWX6AeRLbfl6TG3/f46D0jLv7hE9SjnqPxMSfeWfi75tr7B77O2SvuiJ1759SluXvT2e8Q8/W9fSUvfa0H03uP9sAbAQyWAAYLAAMFgAGg8FgNMsPQOPbL0gu+hyJZdPceMsv75D98288jhp4OfbPZuzDv1cT6647J4+CnqEPTMfE7Zn792e8/4/eQ7l1U/vPNgAbgQwWAAYLAIMFgMFgMBjN9ANQf4DNRX9qzsSn587TveePavLZQ8KjHxpO+v2MfHcbU39Yc/884bL++/vou/UsN35E8vRnvffvrfnuqXc+QJP7zzYAG4EMFgAGCwCDBYDBYDAYzfIDhF5M+njGO/AoB73v5dQfe7FwhWqcuu7d9ve9vezweLJ/Jj688uGV7b9b7wGJ1ytU3w0wT/jydw3vP9sAbAQyWAAYLAAMFgAGg8FgNMsPMF/DFe25+HXn2lNO/EvN/vSAvNvu6Zf49Z/kHXsK1f3pj8mf/RqOO0fi17QM+m69u6Revw4aU98nnN5/D2CT+882ABuBDBYABgsAgwWAwWAwGM3yA9iY+EvCh/3c+G9RjTtTruzz4NDLofc5qOWnD8hZeX83OesPPa5N75/3zu+/QM7YA6oxd8uL35L2+7F+G5f/oeH9ZxuAjUAGCwCDBYDBAsBgMBiMZvkBaGz5ey8f/iV5Px09D+9nw0lfkn/ve/ntc+S9efe8OLqC28P+xDsvP6w51y6oybu3mK/JnZ/33tt3z+PIdA//44b3n20ANgIZLAAMFgAGCwCDwWAwmuUH8PeX07ixf+68ve4t2eP+qGZ/vS2H5tfvexX78fjU47mhudeey3+ftIGeaQDC048Jx/7OO/+f5sS/8c7sb3L/2QZgI5DBAsBgAWCwADAYDAajWX6AeZKbrmoumPPOxT/28uK/q4l1W25613y+QPLn6f75fUzH4cu1ycu7rzvDz7ZvH9Xz9uYIP39EOLbv87C59U3uP9sAbAQyWAAYLAAMFgAGg8FgNMsPQHPj7bvujsk75uj+9pc1e9R9nmpz52ks3M+N9/nwI3JP6nHhlyQeTtuS1nDfhzUc+SmJx8/XtKPp/WcbgI1ABgsAgwWAwQLAYDAYjGb5Aea98+oUqjny9kz8CyT2TfPm7xLOmqKaGz9Hzqmb987he0HevXffe5ceCFd+a77zz8Xz4+j+2fl++22M/DnJk39Zc15f0/rPNgAbgQwWAAYLAIMFgMFgMBjN8gNcIDzXf7+dz0EfGK5p95q/Je+1u+PxUPruPHqvhT0nz49xBzNy5FOPH6ua32hM/rlp4y81+/ODGp7e1P6zDcBGIIMFgMECwGABYDAYDEaz/AD+u+hDbz+5fX/eY+8sPHpm/g/eu/Us6Jn5dz0eSnly3Tl6ATmnz56n9w+St3/s5fY/IvnuIcmz98/8V4QHz5MYfFP7zzYAG4EMFgAGCwCDBYDBYDAYzfIDXPgSv/7T5Lw/J3nvinDhl2R/+kMvt93msz8ke+OVx4ln7aNPCYdNPQ6sUN3/Tjn5vse1KY+ndRyTmD59D6CfD9Dk/rMNwEYggwWAwQLAYAFgMBgMBoPBYDQEQfmpmyXvXYr449S94vInr85V4AfUO6OOuhKrl4rYfKBX6ttEPPBKw+Bc3QC8C/WgTA3N9NfdwTnHVNdT7Z2I8QEPjgjAwnUcvG9Bqy3/XrEhARSHyXvce+7HP6OOup4sXAfw4469c6v8wV3ZkzhIILaQX6s2D+dpoNiauu7KH66VfxP0cZBUv+7n12oLrKlWbMia9tXdf17M25LXgZU4Oe0JifXF8svJNh3dln+vfjYILlVLXG1VbwSAFnCp0u2yN39aPHXkZ9QBrAPSv/Y6AHxmr+y4X5bLTkjgErABhGs71fGdMTBnU+zu4idplHtNmWqdqL15g7SNfCuB0LXGjEH4zeF7KwHrB+jIIq2rEVdatiUd9/yxtFYZ3SLFSuy1Uz8d7/lj6arf+yINYtqc8IapeBGITmn5hkShCuXVASzIAhe9azvA5MiNaFSMDZwf5DImKlgTspiQu0ULxeQI1c4BotuNvRqy8Xg8rj6FIdqLYRujqQGXQFcGXaeEg5phl4WyI0G/xaTSL4licqQQLH+oI0hEOBwijKfnmXsGladBBmkDxeFuRQIWJCYKqjhCQAWlBQBLsbcEHQ69KaFbIaLTG74gMflKFf1qHQDWcZhOd+Jg+/am7Z/AycAgRXlzvn0TFzs43E4DIjjF4fbtXnVqiNWtdnul69UxGAy8pTxLASD35mZcKAHRlkE7ni0A3V6Ew5sIb3Sn+rEDJOT/k6+2b/fHmJaVdxSADvIkq1MBHUx6qRm2/M846Gm4QRIbsjhMMFTk5nVMdmSugpMjfEqLKg42lVdHgCSrTFg72h3kvcqo976pTLt1s5rcrtQBLMg8iaY6+WMCZH82MtxB6maprTvKkKVhlCdIXN8ibWHspnRqdFoA0D51yIX+dbypJy5teOFfGwOegum1JSZJliL0a5kkHeRkmdBjMNh0c1f0+gbfxOcXABEVI2CoplWAzN2iPXJtd4O0IXGYANlNJ4ULMt8OMRpC3k7J9JTFYZLdVETcV7vdtRxQQXe1SzRnGAMiqujO7lZLBu2KkrENq9QBrGMkkFU7sYYddGOcYMF0VnQN4nLklAD2gFdAXLjBMWvrkIjtlQjFeKz8SSdWr5LBCwMAyAdZGgCIKipOBcjGqqALhqcCpTaydsdAuFaZjdsiwsiSGKHHQMRwc1dslWUFK/G5BWADPyVAdguXpgQgO/3+K9JYatlmOSTrGCHWM3vopqeQRQJkyq34V1rttgSggnbLiHqBWHcmRJ4462i1rf91XVp38jGkKmBB5gmQ+lIM0V4GrN4K2iXc4AcxCkBByFIAYqu/MxVQtXs4GPTH1QVzdau1tOLsmyKIgSirsfJ0dQNVlAuGbyYixuuxntnjo4p2jHI9LhvGKNNj0FkBdm0DO7Sg5fMKwKrMdwDgJA1u+DZa6jpSp+oiTOwgWT0kZJ4gyoE0QOYsvACvAGDPiXsEACNg6FZ+YNmoAIycqhYtFOODzbEzNIR0a2tGrch1jKYCXAKZXmYTxJgR/1qVwUp/C1jpb8nwqlsWIHrfxIAT2w4m2wmAQWXB1GzBt3A/6vejAAAUnVFJMNU6z2jN/2KkY3C7KsoZYozQkXqwojwRV2NEcA0UUWFX6d5mjUKvFwDRstOJ2oHdbtlC0/6LlwFoxYkaQpgd6Wcb4BUEMiAJYvK8A11MUX4hkI9fjxMgG7+emI6eINQqIJ8kIkLibLFBkg2G5aAbaRqOPJlakHmCGD4pUjhRZPkdE+h7tYFacpzYSf+GDC6RKkRklx5qGCy0tDVekqMCy7iiP96ozEoBFIhtyzVSdU7HBxRknljzWOAVwiUJhQQY6ukUwBHC7NYUHZ7hB+iUpmqWRstOpvsHibbyTQOXlgDRrtgxIQiv39syhEoBSPVllJLppYLYfyNT7cCtXWm0jOFWGCfbKM0da4shG25ITYJ1HcYHRurQK0PuO7sUoD52wjeo+GWqDlGip0MkWJBAsLZTim2HLD1by67a/BqAK5FdjDIlu+Y5hatRhQmkUy5IqE/OabIrKBl/hCLQzVOIITHJAWTqY2NTu6tPziMAIYCIrqdGrBda0B6alS2jbbN0tiFrFZTUxl5iL5N09Zx2QiawKtbei6FVAaRZHfyU6Ouym0YFlHVUV2htAUTZezhENbnJe71er2cHrgAu42ATF5GpchkmS0/oXA/XAGBXlfaoQhuTXq/XO0JLaysyerL6BBIE52ymRILlCEeGUCZIkGKwbUxLAHEOLJSKSYlzCYAol3GnxnEZr8cwFoF5DrvjI+PwGJ3eykL3Ss8kIgBx1SIqEMOqWK1utZgZK0BYvSSifMdelxm9KwvPriYKQOB/qqtUOeJBuRhrO1qcvkbGAGSeaEteGLU7ciXsWfp2GT/pD7dKXbSbQq8VtxUK51nsbiABLnYrjgFX0NnIESL/aznO/9ZcQsSEl11etlGD8ywtoa/Gy1H7y2ATQQcoSn/sYM84PM7wO2bmWWdKEK9FYS0ERdZJo2KJ9epUQDGyTRy566zXqDLJk4oCAJbajjGKXgwnACWhWnZ/z0ahWRCx2kJaQmF9Y9I+4hMn7kPbxB0cOl9GW+bI0rBNfRoFcB5drbVklgIjrTtlVq5mnRUznajF0I7Po1nCejVuzeuoOPjqHd3M2mbMq/PcrdSXSwHI0jC2KlZEzgwxKiCzFcdISlVsLGZRFW5bh7YAMkqtxYaUmVU7xDoM/Efd7/f7/Sjs9/v9vi09oKtvlRiKyAg4ACFPrPdnhxCSVGvjgjBFaVkP8WlEM5fU6ZEVwO7RQRLn3hhEdpAl0IveyS04XyqnqnGUfB0nGG5hKsrQ9S2YmoZ2YVzdQdcNYqY+iRPjDbBWlITME6T/5dYZaBPQGaOGJ5fXpVGc6DoGZYuCKjfcjIGli6W3XEFJYPhHICrqbL0aq8YNrfpYe4akx9k7GJXGW2CWr06AvDqXL/+BFN0C8Pp1AmSbnQhYsW1/ZXlgF6dHnjvIANyGKFshjJZR0jhNZC5MuChOxsmVdwgGrbbbbep3zLEMZGqKUIl2u92+dLo9tdRuy6Dd1n+3yiFRwaVYbJDVO4O0KjYEsa2cL8CyHaKK98o64rJFpo7QSFE2GAyU854n2MEasgQLOHGezBgQzsuVVTSKmeZJAKgwFlHhHGJZyQYTU0ppeouoqCjQqflbTA40wc92N8cKsWm7MgK32i77NMvnYgTNWJUKW+aJTSZ2EmRZChQJxCUMkLzDEhB4Ki/TXoR81tr4HhgiWNmSGJ19nbYCxLsGOOKchEky061JAuT4LAbEdechzLFciQlA5Y4FpGRl2cPKFl5ZfVuqXc0Gi9KMc0pBz8Re36UcYKV/w1csZKgnibZiq66IWgWQJ9Be8h0rU6aYwbYjgLtp/hUQFO+4BER5ipAGUZRc6S7KKQHIxr4FNi0dE4WlT44ALH1yhKClXJEACH8TSK2KLWCD3CLLjC9gIyCRR6uKcRmJqSMpW2TrCLp2ebLP9jK2tXtj5epxi0TmMiWvBovFWeaNxImS2opX9BmKKE+mJyiRP08PhHGCDEEbN0YJgO7iojZds7HR+gEQkD7NUAAjXImuBot2Wko6FeOKgOJEC+jZiQylEZh5xv2uQnuxxow8DwsYDBQGg8FAFfRak8Bxg4h0qWKL0q/auWFVgFksNN22qtiuwpkLvpZ17AXtdnul8jBkjtUbwBBYaoEqn9dYWsTrs0jAReCmKg6nbGXjDioc77XfaRqQecGIIgGwCSBciQHRXgR0YN/EkPcQ4zK2bZ+CWQpARFhaLOkRMudDdHYBhq8oM3pXFuBws6qzzo2s6uwvVdOqxORgk4SuRZQnVsVmpV9VGhY4LJ/XHmLY67SP2V9qTR1FORWsv07ITLTCGNmfAeBHMii3UyDfPqMnKgCy/lcJWV1kxUpAjeWgp09v0/3noPeVDpaMFfTSg2JysO3bo3m9DqIKoAOUSXAZJHa3PZGEArKdd3lcswUg643HlNW8CxG05lFGQt0tTLaTjIauMQJOFFDsOH4PVZqAeUL8BfY6q9uF77HRIzw+8rSx0oN4snk0OagMzO54fGYmnQsBRZ6ZMqIzVc96/R2xcaecD9mgP07DGFEx/mo78Y0qJ9LUdivtVKMADsZjS49LP5/odnsRmfLCxmuKDxIAYDB4L2tPBaZqgdSNyIKZcFlqu6otf61i3Zy2JqBzumvtoK9bMI+26mC2dWSDwV+RVBz2KhvjIoDs9nbi9+7MnpQhoAXPdC15cFLz3ZQAkB8Ge4DA4WBKa14kgXfi0xGeAsgT12w7BmKr3aapYmKj3W63L8UfqgFq3NYAsNrv9/v9r9GPvbZW5k15Yxldv+wijhdpP7WKdeaLZYERpQWXYn2dsGkAiqomEsFHnPsm2iB97/2PZZTpsnmIU0vP7BkL532KTx9RragETWKQfuzIKgAqh0bL6nXBLmcS6Ghba/k/IQA1KMnKJWeiW9nQrdXzRuqyAxsJIa6+oFTtq3+KAaD7p26H2BthnKUg6QxZGizHxq1nSjFzUxge/grU7CAKABLYwxrE1fcRAGuZOAurGl4x/K8yY203Nqx4RGVHTIA9nKE1p+UO6CCpKoAaWZLFmC5nIsJkPB4jjKl35T0FYNqv4QYg0KuMS/Jcbbn2Z0poz6v1/JI0rb1y9oatRWMVt8s1TESAxBA5CbcPES53Y9HdKL0IZoy0M995lyGQVRWAoUrh0nupgD29+IelRNUuPYUzEULblI+kSVZdKPOcF9rtNT2iNY8lCD3jE5bFmHKnFEApJ/KkzEfN1MW4g3x7MBikWBZr/xcawOaFblqFXSbpWJ6dqTCGCoEoh4gM1w6dhrOSq7nSstVhxp3ewRgKHYyGWL5SWncI2ytbbenSj0i2S1mHUZlEAWRKaLIUv98acKIWAGCtfGRJdenJTC0L9qu1ogxgjK33aWx0wTrwKaBEXNRJGs1iKaPKC3ZFiacVQKmfqFZS4YoRkyHCLZl/qACIM4lgmQ9OtnTcwjL2EAtk6NhAKRH7Uq3sjidjFQAoxuPJNTMRonywmegobFgmU2aGVI1L2nPLrRCkDoSeBaDCGNhNpvPuzm3QrgELMp/hA02nHlhRUtxBihUZbiEf6JQ1IQtjudSa1rSFQ3ymx3Tdcp5oWgGUqaoqpF/BTJIsBc72ugKhZ8j5j9wTANmhXhwAGKa4FOvdAaNy3oRXCyx3kK5GNlBKxb4U2cH2QAVAdDIYbJcDPEIGKB00K2vPNseqmBwMyNy0mXuuDgAxEmoBWFthFWfmiAR0ESUD+mklAfXkiNr99j97Ni113VkjIwz1AjQqKe5Pt6YWkXrBskm+HZf5OK0AgEyPAc0myDaVzdHbPSrG5/AGzQMFVvrAR33o/Cgz6Fci48cmW88yfKa/IVM6G24Fy3Z3gJ2e15fW1CdRsdByk3MGo9y7Hv+NSFmW6mp3fddK5jOnW9eXrm5ry+Mn6o2pUoACn8UJRIua2LUO0uRr3a0+Kq7uLI3W/pskoOI2vel2KY3yxjUAV8rEgABAtrlVuz1S1hpbFREdboU3rokNEjiR0woAuLm1dHW7OrJZv76ppwlApqTvtaw208lsSiZHXgrdVnjjjaSB4xMllwAELZoMQzTAx/RpLG9QNTMkee2narATJZe+OQ56slpHsFG5K0ujlavBojd5lrukb2mlN1Sz6/Z8un62Jr11Pfzm9fGiJLKYANmm3rlrB/jTdQDJ1/LfdWMiqa61Y+pStS5u1HgfszRa+ub1h53yEwK4SeouDqd1vxOxoRua187S2kQoq/s4bYllacZBPf05U6GsuFOce7vIT9VgNxUCGUhSB4C9QFbvGqLiPdfdCd2+gBYNcpnfJ5X2+CXWSuMRgqWWxGSnbDuNr6hU2/aySFBM7Voww628RSCULuM6S8PaMOpuimBJFskHCECA/wC6bX/X7/m3h4ut6R3D5/Q419QxvalaTOvhK9Sxe9bW6vpt2lNYbQFndGThOn7cgdhCr+bHK1HvtDGdOUqrLbLt/f9NAD7ogIipExneodrpOmpK6055aWlO5uA9+nbOtkw3ZDCzvOl2V7+ZOUoixgAMBoPBYLw7/hdvjxLdpBWLygAAAABJRU5ErkJggg=="
local j=aO.."/sheet1.png"
local k,l,m
k,l,m,aL=1024,6,40,40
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
function bJ(r,s)
local t=false
if al(getcustomasset)=="function"and al(writefile)=="function"and al(isfile)=="function"then
pcall(function()
if not isfile(r)then
if al(isfolder)=="function"and al(makefolder)=="function"and not isfolder(aO)then
makefolder(aO)end
writefile(r,al(s)=="function"and s()or q(s))end
local u=getcustomasset(r)
if al(u)=="string"and u~=""then
t=u end end)end
return t end
local r=aO.."/cell1.png"
local s="iVBORw0KGgoAAAANSUhEUgAAACAAAAAgBAMAAACBVGfHAAAAMFBMVEX///////////////////////////////////////////////////////////////9Or7hAAAAAEHRSTlMAESIzRFVmd4iZqrvM3e7/dpUBFQAAAGlJREFUeNrdkbENgDAQA50oJUNkFAZCsBKjUDEKLR0FBUeDlE8eiR6XZ+nltwOqFdUKWPNjDoBgK+4I4uoLSDvisAcmxGJBR9RswSmRqxSoCYYL9i9Qv6+o3oIkV+FLyW4GN1QzZfhc/wZ2pjY3TCUjrwAAAABJRU5ErkJggg=="
local t
function b.Cells(u,v,w,x,y)
if t==nil then
t=bJ(r,s)end
if not t then
return end
local z=g(a("ImageLabel",{Name="Cells",BackgroundTransparency=1,Image=t,ScaleType=Enum.ScaleType.Tile,TileSize=ah(1/v,1/w),Size=ah(1,1),ZIndex=x},u),{ImageColor3=function()
return f.PaneMid:Lerp(f.Deep,.72)end})
if y then
an(z,y)end end
function a4()
if p==nil then
p=bJ(j,i)end
return p end
function bu(u,v)
if not a4()then
return nil end
local w
if al(u)=="string"and u~=""then
local x=u:lower()
for y,z in ac(n)do
if x=="home"or x:sub(1,#z)==z then
w=x=="home"and 1 or y
break end end end
if not w then
local x=" "..v:lower():gsub("[^%w]+"," ")
for y,z in ac(o)do
for A in z[2]:gmatch"%S+"do
if x:find(" "..A,1,true)then
w=table.find(n,z[1])
break end end
if w then
break end end end
if not w then
return nil end
return ab((w-1)*aL,l*m)end
function b.Initial(u)
return(u:match"^%s*([%z\1-\127\194-\244][\128-\191]*)"or"?"):upper()end
function b.ShowTab(u,v,w,x,y)
local z=x and x.IconImage
u(v,"Visible",z~=nil)
u(w,"Visible",z==nil)
if not z then
return u(w,"Text",b.Initial(x and x.Name or y))end
for A,B in ac{"Image","ImageRectOffset","ImageRectSize"}do
u(v,B,z[B])end end
local function u(v)
local w=b.Painted[v]or b.Painted.Accent
local x=w and w.Stops[#w.Stops].color or f.Accent
if.2126*x.R+.7152*x.G+.0722*x.B>.85 then
return f.Ink:Lerp(f.AccentDeep,.25)end
return as(1,1,1):Lerp(x,f.Calm)end
function cP()
return u"Toggles"end
function cQ()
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
function b.Grain(x,y,z,A,B,C,D)
local E=a4()
if not E then
return nil end
local F=g(a("ImageLabel",{Name="Pixels",BackgroundTransparency=1,Image=E,ImageRectOffset=ab(B,0),ImageRectSize=ab(z*m/A,m),Size=c(z,A),ZIndex=y},x),D)
a("UIGradient",{Transparency=C},F)
return F end
b.ENDS=aT(0,0,.28,1,.72,1,1,0)
function b.Faint(x)
return x+(1-x)*.4*(f.Calm or 0)end
function b.Lit(x,y)
return function()
if x.Disabled then
return ColorSequence.new(f.Glyph:Lerp(f.Deep,.35))end
if x.Risky then
return ColorSequence.new(f.Danger:Lerp(as(),.28),f.Danger)end
return y()end end
function b.RiskyText()
return f.Danger:Lerp(f.TextPrimary,.3)end
local x=aT(0,.75,.5,.3,1,0)
function cm(y,z,A,B)
local C=a4()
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
local H=aG()
function G:Draw()
if not C then
H(E,"Offset",ab(self.phase%l/l*.25,0))
return end
local I=ag(self.phase)
local J=(1-B+.2*self.glow)*self.shown
local function K(L,M,N)
H(L,"ImageRectOffset",ab(self.from,M%l*m))
H(L,"ImageTransparency",1-ag(aj(1,J)*N*40+.5)/40)end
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
I=ae(0,ag(I-5.5))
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
self.brake=(self.stop-self.phase)/ae(self.pace,1.5)end
local K=(self.stop-self.phase)*math.exp(-I/self.brake)
self.phase,self.pace=self.stop-K,K/self.brake
if K<.03 then
self.phase,self.pace=self.stop,0 end end
self.glow+=(self.pace/v-self.glow)*(1-math.exp(-I/.14))
local K=self.showing and 1 or 0
self.shown+=(K-self.shown)*(1-math.exp(-I/.09))
if ai(K-self.shown)<.02 then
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
aD.connection=bc.Heartbeat:Connect(function(J)
J=aj(J,.1)
local K=os.clock()
for L in pairs(aD.live)do
if not L:Step(J,K)then
aD.live[L]=nil end
L:Draw()end
if next(aD.live)==nil then
aD.Stop()end end)end
function G:Wake(J)
if h.Unloaded or b.Current.still or not self.showing then
return end
self.restAt=ae(self.restAt,os.clock()+J)
I()end
function G:Hold(J)
self.held=J and not b.Current.still
self.soft=true
if J then
self:Wake(0)end end
function G:Hover(J)
if J and aK:GetLastInputType()==aI.Touch then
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
local cR,bK,cn
do
cR=aM"SoundService"
local i="rbxasset://sounds/electronicpingshort.wav"
local j=22050
aB.SoundEnabled=true
aB.SoundVolume=.6
local k={Hover={.11,.05,.05,2.6,{0,1175,1175,2,7,1,.5}},Tick={.17,.03,.035,2.3,{0,880,840,1,8,1,.35}},End={.22,.02,.08,.8,{0,220,165,2,22,1,.3}},Press={.42,.02,0,1.9,{0,587,540,1,18,1,.45},{0,294,280,2,24,.5,0}},ToggleOn={.29,.01,0,1.65,{0,587,587,2,26,.7,.3},{60,880,880,2,48,1,.1}},ToggleOff={.29,.01,0,1.12,{0,880,880,2,24,.7,.3},{60,587,580,2,44,1,.1}},Tab={.3,.02,0,.72,{0,700,1500,45,40,0,.9},{20,440,440,3,42,1,.1}},Open={.31,0,0,.95,{0,294,294,6,70,.7,.15},{45,440,440,6,80,.8,0},{95,587,587,6,110,1,0}},Close={.3,0,0,.66,{0,587,587,5,50,.8,.15},{45,440,440,5,60,.8,0},{95,294,290,5,90,1,0}},Lift={.22,.02,0,1.4,{0,440,587,4,24,1,.3}},Drop={.36,.02,0,1.0,{0,294,235,1,34,1,.5},{0,587,560,1,14,.4,.2}},Deploy={.28,0,0,1.35,{0,587,587,3,60,1,.2},{70,740,740,3,90,1,0}},Ask={.33,0,0,1.2,{0,587,587,5,110,1,.1},{0,880,880,5,90,.6,0}},Notify={.27,0,.15,1.2,{0,880,880,4,100,.8,.1},{90,1175,1175,4,160,1,0}},Success={.29,0,.15,1.3,{0,587,587,4,80,.7,.1},{80,880,880,4,90,.8,0},{160,1175,1175,4,170,1,0}},Warning={.26,0,.15,.9,{0,740,740,4,70,1,.1},{130,740,740,4,130,1,.1}},Error={.28,0,.15,.75,{0,440,440,4,80,.9,.2},{110,311,306,4,150,1,.1}}}
local function l(m)
local n=0
for o=5,#m do
n=ae(n,m[o][1]+m[o][4]+m[o][5]*6)end
local o,p,q,r=math.ceil(n/1000*j),7,0,0
local s,t,u=table.create(o,0),math.sin,math.pi*2/j
for v=5,#m do
local w=m[v]
local x,y,z=ag(w[1]/1000*j),w[4]/1000*j,w[5]/1000*j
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
q=ae(q,ai(P))
r+=1
if r%2500==0 then
task.wait()end end end
local v=buffer.create(44+o*2)
buffer.writestring(v,0,"RIFF    WAVEfmt                     data")
for w,x in pairs{[4]=36+o*2,[16]=16,[20]=65537,[24]=j,[28]=j*2,[32]=1048578,[40]=o*2}do
buffer.writeu32(v,w,x)end
for w,x in ac(s)do
buffer.writei16(v,42+w*2,ag(x/q*23000*aj(1,(o-w)/100)))end
return buffer.tostring(v)end
local m,n
bK,m,n={},{},{}
local function o(p)
local q=bK[p]
if q and q.Parent then
return q end
local r=k[p]
local s=bJ(aO.."/s1_"..p..".wav",function()
return l(r)end)
if h.Unloaded then
return end
local t=a("Sound",{Name="FishyUI_"..p,SoundId=s or i,RollOffMaxDistance=0},cR)
t:SetAttribute("Speed",s and 1 or r[4])
bK[p]=t
return t end
function at(p,q)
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
aB.SoundEnabled=self.SoundEnabled
bj()end
function h:SetSoundVolume(p)
self.SoundVolume=af(tonumber(p)or.6,0,1)
aB.SoundVolume=self.SoundVolume
bj()end
function h:PlaySound(p)
at(p)end
function cn()
h.SoundEnabled=aB.SoundEnabled~=false
h.SoundVolume=tonumber(aB.SoundVolume)or.6 end end
local aZ,b2,aS,b3,cS,cT
do
local i="iVBORw0KGgoAAAANSUhEUgAAAhwAAAAwAgMAAAAnYUuLAAAADFBMVEX////////////////1pQ5zAAAABHRSTlMAWqr/q1J2EgAABHBJREFUeNrtmLFv20YUxn9HMaJkDWYBB1DaoNKgpV3UApmtC9A/oEMSoJ08ZCjQRf+AIyZTt6p7Bi0BAmXJkG4xdDCQAt1YFOhSDQLaIiqQgYNS0Qql63BHi6I9KJabGKgfIPL4ESS/e+97794JLu3SNrKrt9LRlS9PYu/Milp3zUgMFjKP4f7Hn69N7GCg9cKMKlqP8tiWPjqnDzr9fr/f7wc5uDM3Z08/+lqHBvr723kOE4NjzxS7xe5GE9daa60nOVhrezuGprmppVjkME+/SZ9sTmrxBt6gbgalHH70mfHQ3nfwa9lASn8erGLV2ZXrW+YJH38jrdwzp4P0uiIBCtG2AjAeGEigEMG2WsU6IWJgxNuaNJNNeBys0IFmAFAJvRFAIQZoKsALzS+LLYBmeC5xyVtXAexEyQ5AaQwwrANEkKxizgIY+gAMH74cb8SjEjz72BkdA7sKoB4sXAB3BBD7aaXwDVZQxD6IGIh3AHjdntU34uHe/OKDm34KlKcm2oedFwB15UgR6FKWR13h+ugSlF4Bi5w8ixKETWFHrq+Potwri26qDxvtuRd2AFpGKQmwHYATAS1wAkigosAGa2nbIXiRFf1ofX/MVG+q28fyaAM4b+BpALRIGtUIlX2mBYsAVFrU1eorkwZULY9G9Yw6tfIQMYyMT2flvTbChiS7nIiUglitp9My7PXsrIpvwWNHSCM1eSyP0giSOqDRD+4pFOAr0C6gQcgTbvjk7rVvAFgcStEJ7KzuB+vz+LTYfQzgPIPGEJO2Ng8k9KZmyr4CbekWuwbLyHBZT9vd4iwVfW/vDHEpp/KgHpzMAwlw5ZR3tHLXw0bVVpLGcFxdn8dPs/Yt61ArD1oK9AsjgL2y8cMuwP2lLjUk/vJNEZFNnGn5WB7tWfEMdb0ZVuziOccJ6AD7iHlHsg8iAWhJ2Df1fd+mpTDlfKtb7KUti21OnDl0grfnUZnY6uHE6UqzizephTwHbwJQC2HX8HgOhQn2sGJNu9BUJlBbr4K4QB+4Yxxq5WGmOJIgcIdjHwnuK4BXfpqnSNAlbFFdFYiVhzuEsb8uD3E7FeHi0MqjFIFJ3Egetmc9JwH39W3A8SGSCnASWDhAI8q/dGoDNG3DrLduXITWWst7Zu22TZjCCylMoKZIWw/Tt0VQUxQUhcj0HwwCzsOy/UcltJko8UJEki4QlRF4hkeYxajFeLZ5rnS90dlZrNaIf+wy03rArI0WEFcBGiM4ugPAkyzG2OtfTUyJuHH3++om/sj3hZmL/ZUecLmwLDEx0PoHk6WteLO+sGX8nZzC4wCT/848t6dYYlv6yJaITfvT0/YNHbOnSVb3Ddy9dmIvgWtqyqb9qcsfTwD4LYs+NSnwGhh7j3589IuBv/rwAeSwBMZ1gN8fvnx83pvKZW5k95DH9TqLASLa/IvidPh2mhvw0Z/8dd3W65/tbiuDAUj1bv93EPI9/u9waf9r62g9uQAHtNbJBTg4FyQslzwuKI8AYt7/4aLYv/Gcw74ZhNS5AAAAAElFTkSuQmCC"
local j=aO.."/symbols2.png"
local k={"keyboard","check","triangle-alert","circle-x","bell","info","search","grip","chevron-down","chevron-up"}
aZ,b2=27,10
local l
local function m()
if l==nil then
l=bJ(j,i)end
return l end
function aS(n,o,p,q,r)
local s,t
local u=table.find(k,o)
if u then
s,t=m(),ab((u-1)*aL,0)else
t=bu(o,p or"")
s=t and a4()end
if not s then
return nil end
return a("ImageLabel",{Name="Icon",BackgroundTransparency=1,Image=s,ImageRectOffset=t,ImageRectSize=ab(aL,aL),ScaleType=Enum.ScaleType.Fit,AnchorPoint=ab(.5,.5),Size=c(q,q),ZIndex=r},n)end
function b3(n,o,p)
local q=aS(n,"chevron-down",nil,15,o)
if not q then
local r,s=cN(n,o)
r.Position,r.Rotation=d(1,-16,.5,0),90
for t,u in ac(s)do
g(u,{BackgroundColor3=p or"TextSecondary"})end
return function(t,u)
ad(r,u and aa.Now or aa.Move,{Rotation=t and-90 or 90})end,r,s,"BackgroundColor3"end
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
q.ImageRectOffset=ab((table.find(k,r and"chevron-up"or"chevron-down")-1)*aL,0)end
if u or not h.Toggled then
ad(q,aa.Now,{Size=c(15,15)})
return w()end
ad(q,aa.Press,{Size=c(15,1)})
av(aa.Press.Time,function()
w()
if v~=s then
return end
ad(q,aa.Move,{Size=c(15,15)})end)end,q,{q},"ImageColor3"end
function cS(n,o)
local p=aS(n,"check",nil,14,o)
if not p then
local q,r=c7(n,o)
return r end
p.Position,p.ImageTransparency=ah(.5,.5),1
g(p,{ImageColor3=aF})
return function(q,r)
if r then
p.ImageTransparency=q and 0 or 1 else
ad(p,aa.Hover,{ImageTransparency=q and 0 or 1})end end end
b.BAR_CELLS=aZ
function b.Bar(n,o,p,q)
local r=m()
local s=a(r and"ImageLabel"or"Frame",{Name="Bar",BackgroundTransparency=1,ZIndex=o},n)
if r then
s.Image,s.ImageRectOffset=r,ab(0,aL)end
g(s,{[r and"ImageColor3"or"BackgroundColor3"]=p})
return function(t,u,v,w,x)
q(s,"Visible",u>0)
q(s,"Position",c(0,t))
q(s,"Size",c(u*(w+2)/v-2,4))
if r then
q(s,"ImageRectSize",ab((u*b2-2)*2,8))end
q(s,r and"ImageTransparency"or"BackgroundTransparency",x)end end
function cT(n,o,p)
local q,r=aZ*b2,aG()
local s=a("Frame",{Name="Fuse",BackgroundTransparency=1,Size=c(q,4),ZIndex=p},n)
local t,u=b.Bar(s,p,"TextMuted",r),b.Bar(s,p,function()
return o end,r)
t(0,aZ,aZ,q-2,.78)
return s,function(v)
u(0,v,aZ,q-2,0)end end end
local bL,aU,co,cp,aH,bM,bk,cq,cr,cs,ct,cU
do
bL={}
aU={}
aU.__index=aU
local i={Frame=true,Card=true,Container=true,Instance=true,Holder=true,Page=true,Scroller=true,Button=true,Label=true}
function co(j)
local k=setmetatable({W=j,Built=false,Queue={},Tracks={},Scope=cW(true)},aU)
k.Meta={__index=function(l,m)
if not i[m]or k.Built then
return nil end
k:Build()
return rawget(l,m)end}
return k end
function aU:Mount(j)
if self.Built then
local k=a6
a6=self.Scope
local l,m=pcall(j)
a6=k
if not l then
error(m,0)end
return end
ak(self.Queue,j)
if not self.Scope.hidden then
self:Schedule()end end
function aU:Schedule()
if self.Built or self.Scheduled then
return end
self.Scheduled=true
task.defer(function()
self.Scheduled=false
if not self.Scope.hidden and not h.Unloaded then
self:Build()end end)end
function aU:Build()
if self.Built or h.Unloaded then
return end
self.Built=true
local j,k=self.Queue,a6
self.Queue,self.Building=nil,true
a6=self.Scope
for l,m in ac(j)do
local n,o=xpcall(m,debug.traceback)
if not n then
warn("[FishyUI] could not build a control: "..tostring(o))end end
self.Attach()
a6,self.Building=k,false
local l=self.Tracks
self.Tracks=nil
for m,n in ac{true,false}do
local o={}
for p,q in ac(l)do
if q.Early==n then
q:Measure()
ak(o,q.Read(q.Width))end end
for p,q in ac(o)do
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
for p,q in ac{true,false}do
local r={}
for s in pairs(o)do
if s.Early==q then
local t,u=s.Width,s.Scale
s:Measure()
local v=ai(s.Width-t)
if v<1 and s.Scale~=u and not n then
s.Width=t
if next(l)==nil then
av(.12,function()
for w in pairs(l)do
k[w]=true end
l={}
m()end)end
l[s]=true elseif v>.01 then
ak(r,s.Read(s.Width))else
s.Width=t end end end
for s,t in ac(r)do
t()end end end
function aU:Track(n,o,p)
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
ak(self.Tracks,q)else
q:Measure()
o(q.Width)()end end
function aU:CatchUp()
local n,o=self.Waiting,self.Late
self.Waiting=nil
for p,q in ac(n or{})do
q()end
if not o then
return end
self.Late=nil
for p=1,2 do
for q in pairs(o)do
k[q]=true end
m(true)end end
function aU:Shown(n)
if self.Scope.hidden then
self.Waiting=self.Waiting or{}
ak(self.Waiting,n)else
task.defer(n)end end
function aU:Seen()
return self.Built and not self.Scope.hidden and self.W.Holder.Visible end
aH={}
aH.__index=function(n,o)
local p=aH[o]
if p~=nil then
return p end
local q=rawget(n,"Host")
if not i[o]or not q or q.Built then
return nil end
q:Build()
return rawget(n,o)end
function bM(n,o)
return setmetatable({W=n,Host=o,Order=0},aH)end
function aH:Mount(n)
self.Host:Mount(n)end
function aH:Control(n)
if self.W.Found and n.Type~="Label"and n.Type~="Stats"then
ak(self.W.Found,{n,self})end
return setmetatable(n,self.Host.Meta)end
function aH:NextOrder()
self.Order+=1
return self.Order end
function bk(n,o)
return a("UIListLayout",{Padding=ar(0,o),SortOrder=Enum.SortOrder.LayoutOrder,HorizontalAlignment=Enum.HorizontalAlignment.Center},n)end
function cq(n,o,p)
o.MouseEnter:Connect(function()
local q=p()
if q and q~=""then
n:ShowTooltip(o,q)end end)
o.MouseLeave:Connect(function()
n:HideTooltip(o)end)end
function cp(n,o,p,q,r)
local s,t=0,aG()
local function u()
if s==0 then
return end
local v,w=aC(p.Text,13,Enum.Font.GothamMedium)*1.04+12,s
local x=r()
local y=v+x<=w
local z=ag(y and aj(w-v,ae(x,w*.52,104))or w)
t(o,"Size",d(1,0,0,y and e.RowHeight or e.RowHeight+22))
t(p,"Size",y and d(1,-z-8,1,0)or d(1,0,0,18))
t(q,"AnchorPoint",ab(1,1))
t(q,"Position",ah(1,1))
t(q,"Size",d(0,z,0,e.RowHeight))
return z end
n.Host:Track(o,function(v)
s=v
return u end)
return u end
function cr(n,o,p)
local q=a("Frame",{Name="Row",BackgroundTransparency=1,Size=d(1,0,0,p and 22 or e.RowHeight),LayoutOrder=o})
local r=g(aq(q,{Name="Label",FontFace=ax,TextSize=13,RichText=true,Size=d(1,-10,1,0),ZIndex=2}),{TextColor3="TextSecondary"})
local s={Row=q,Label=r}
local t,u
function s.SetControl(v,w)
t=v
v.AnchorPoint,v.Position=ab(1,.5),ah(1,.5)
v.Parent=q
r.Size=d(1,-w-10,1,0)end
function s.Strip()
if u then
return u end
if p then
q.Size=d(1,0,0,e.RowHeight)end
u=a("Frame",{Name="Accessories",BackgroundTransparency=1,AnchorPoint=ab(1,.5),Position=d(1,0,.5,0),Size=ah(0,1),AutomaticSize=aA.X,ZIndex=3})
a("UIListLayout",{FillDirection=Enum.FillDirection.Horizontal,HorizontalAlignment=Enum.HorizontalAlignment.Right,VerticalAlignment=Enum.VerticalAlignment.Center,SortOrder=Enum.SortOrder.LayoutOrder,Padding=ar(0,5)},u)
if t then
t.AnchorPoint,t.Position=Vector2.zero,d()
t.Parent=u end
u.Parent=q
n.Host:Track(u,function(v)
return function()
r.Size=d(1,-v-6,1,0)end end)
return u end
return s end
function cs(n,o,p)
local function q()
return p().Strip()end
function n:AddKeyPicker(r,s)
bL.KeyPicker(o,q,n,r,s)
return n end
function n:AddColorPicker(r,s)
bL.ColorPicker(o,q,n,r,s)
return n end end
local function n(o,p,q)
local r=a("Frame",{Name="Header",BackgroundTransparency=1,Size=d(1,0,0,20),LayoutOrder=1},o)
local s=cI(q)
local t=not s and bu(q,p)
local u=13
if s or t then
local v=g(a("ImageLabel",{AnchorPoint=ab(0,.5),Position=d(0,0,.5,0),Size=c(16,16),BackgroundTransparency=1,Image=s or a4(),ScaleType=Enum.ScaleType.Fit,ZIndex=3},r),{ImageColor3="Accent"})
if t then
v.ImageRectOffset,v.ImageRectSize=t,ab(aL,aL)end
u=24 else
local v=g(a("Frame",{AnchorPoint=ab(0,.5),Position=ah(0,.5),Size=c(4,13),ZIndex=3},r),{BackgroundColor3="Accent"})
an(v,2)end
local v=g(aq(r,{Text=p,TextSize=14,Position=c(u,0),Size=d(1,-u,1,0),ZIndex=3}),{TextColor3="TextPrimary"})
return r,v end
local function o(p,q,r)
local s=a("Frame",{Name=q,Size=d(1,0,0,0),AutomaticSize=aA.Y,LayoutOrder=r},p)
b_(s,e.CardRadius)
a("UIPadding",{PaddingTop=ar(0,e.CardPadding),PaddingBottom=ar(0,e.CardPadding),PaddingLeft=ar(0,e.CardPadding),PaddingRight=ar(0,e.CardPadding)},s)
bk(s,9)
return s,s end
function ct(p,q,r,s,t,u,v,w,x)
local y=bM(p,q)
y.Name=s
local z,A,B=string.format("%s/%s/%s",p.Info.Title,tostring(q.Name),s),nil,nil
while q[z]do
z..="+"end
q[z]=true
y.Visible=v~=false
y.Collapsed=w==true
if aB.Folds[z]~=nil and not x then
y.Collapsed=aB.Folds[z]end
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
F,G=b3(D,3,"TextMuted")
G.Position=d(1,-7,.5,0)end
local G=a("Frame",{Name="Content",BackgroundTransparency=1,Size=d(1,0,0,0),AutomaticSize=aA.Y,LayoutOrder=3},C)
bk(G,e.ElementGap)
y.Card,y.Frame=A,G
local H,I=G:FindFirstChildOfClass"UIListLayout",C:FindFirstChildOfClass"UIListLayout"
local J,K=0,nil
function B(L)
local M=y.Collapsed and 0 or 1
if F then
F(M==1,L)end
if not K then
I.Padding=ar()
a("UIPadding",{PaddingTop=ar(0,9)},G)
K=bB(au.Move,1,1-M,function(N)
G.Visible=N>0
G.ClipsDescendants=N<1
G.AutomaticSize=N<1 and aA.None or aA.Y
G.Size=d(1,0,0,N<1 and ag(N*J+.5)or 0)end,.002)end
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
aB.Folds[z]=if y.Collapsed==(w==true)then nil else y.Collapsed
bj()
at(y.Collapsed and"ToggleOff"or"ToggleOn")end)end
A.Parent=r()end)
return y end
function cU(p,q,r,s)
local t=setmetatable({Tabs={},ActiveTab=nil,Name="Tabbox"},q.Meta)
local u,v,w,x
local y=0
local function z(A)
local B=y-6
local C=B/ae(1,#t.Tabs)
return 3+(A-1)*C,C end
local function A(B)
for C,D in ac(t.Tabs)do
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
a8(u,9)
w=a("Frame",{Name="Lens",BackgroundTransparency=1,Position=d(0,0,0,3),Size=d(0,0,1,-6),ZIndex=3},u)
x=bt(w,a3(w,7,3,false,true),{Axis="X",Width=0,MaxStretch=16,StretchPerSpeed=.04,Squash=2,PressX=0,PressY=0})
t.Card=C
C.Parent=r()
q:Track(u,function(D)
y=D
return B end)end)
function t:AddTab(C)
local D=bM(p,q)
D.Name,D.Tabbox=C,t
function D:Show()
if t.ActiveTab==D then
return end
t.ActiveTab=D
at"Tab"
if not u then
return end
for E,F in ac(t.Tabs)do
if rawget(F,"Frame")then
F.Frame.Visible=F==D
ad(F.Label,aa.Hover,{TextColor3=F==D and f.TextPrimary or f.TextMuted})end end
A(false)end
ak(t.Tabs,D)
if not t.ActiveTab then
t.ActiveTab=D end
q:Mount(function()
local E=a("Frame",{Name="Tab_"..C,BackgroundTransparency=1,Size=d(1,0,0,0),AutomaticSize=aA.Y,LayoutOrder=3,Visible=t.ActiveTab==D},v)
bk(E,e.ElementGap)
D.Frame=E
D.Button=a("TextButton",{Name=C,BackgroundTransparency=1,ZIndex=4},u)
D.Label=g(aq(D.Button,{Text=C,TextSize=12,TextXAlignment=ap.Center,Position=c(4,0),Size=d(1,-8,1,0),ZIndex=5}),{TextColor3=function()
return t.ActiveTab==D and f.TextPrimary or f.TextMuted end})
D.Button.MouseButton1Click:Connect(function()
D:Show()end)
if not q.Building then
A(true)end end)
return D end
return t end
function aH:AddDependencyBox()
local p,q=self,self:NextOrder()
local r=bM(self.W,self.Host)
r.Dependencies,r.Within={},self
local s=nil
local t
self:Mount(function()
t=a("Frame",{Name="DependencyBox",BackgroundTransparency=1,Size=d(1,0,0,0),AutomaticSize=aA.Y,LayoutOrder=q,Visible=s~=false},p.Frame)
bk(t,e.ElementGap)
r.Frame=t end)
function r:SetupDependencies(u)
r.Dependencies=u
r:Update()end
function r:Update()
local u=true
for v,w in ac(r.Dependencies)do
local x,y=w[1],w[2]
local z=x and x.Value
if al(z)=="table"then
z=z[y]and y end
if x and z~=y then
u=false
break end end
if u~=s then
s,r.Hidden=u,not u
if t then
t.Visible=u end end end
ak(h.DependencyBoxes,r)
return r end
function h:UpdateDependencyBoxes()
if self._changed then
self._changed()end
for p,q in ac(self.DependencyBoxes)do
q:Update()end end
function aH:AddLabel(p,q)
local r,s
if al(p)=="table"then
s=p elseif al(q)=="table"then
r,s=p,q else
s={Text=p,DoesWrap=q}end
local t=self:Control{Type="Label",Text=s.Text or""}
local u,v=self:NextOrder(),true
local w,x
self:Mount(function()
if s.DoesWrap then
w=g(aq(nil,{Name="Label",Text=t.Text,FontFace=ax,TextSize=13,RichText=true,TextWrapped=true,TextTruncate=Enum.TextTruncate.None,TextYAlignment=Enum.TextYAlignment.Top,Size=d(1,0,0,0),AutomaticSize=aA.Y,LineHeight=1.15,LayoutOrder=u}),{TextColor3="TextSecondary"})
t.Instance=w else
x=cr(self,u,true)
w=x.Label
w.Text=t.Text
t.Instance=x.Row end
if not v then
t.Instance.Visible=false end
t.Instance.Parent=self.Frame end)
if not s.DoesWrap then
cs(t,self,function()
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
function aH:AddStats(p,q)
local r,s=nil,p
if al(p)~="table"then
r,s=p,q end
s=s or{}
local t,u=self.Host,self.W
local v=self:Control{Type="Stats",Text=s.Text,Values={}}
local w,x,y={},0,{}
local z,A,B,C=self:NextOrder(),true,false,0
local D=aG()
local E,F
local function G(H)
local I=y[H]
if I then
return I end
I={Name=g(aq(E,{Name="Name",FontFace=ax,TextSize=13}),{TextColor3="TextSecondary"}),Value=g(aq(E,{Name="Value",TextSize=13,TextXAlignment=ap.Right,TextTruncate=Enum.TextTruncate.None}),{TextColor3="TextPrimary"})}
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
F=F or g(aq(E,{Name="Title",FontFace=ax,TextSize=12,Size=d(1,0,0,16)}),{TextColor3="TextMuted"})
J=24 end
if F then
D(F,"Text",v.Text or"")
D(F,"Visible",v.Text~=nil)end
for L,M in ac(w)do
K=ae(K,M.Amount or 0)end
if s.Sort~=false and not s.Max then
table.sort(w,function(L,M)
local N,O=L.Amount or-math.huge,M.Amount or-math.huge
if N==O then
return L.Added<M.Added end
return N>O end)end
local L=af(ag(C/10),1,b.BAR_CELLS)
for M,N in ac(w)do
local O=G(M)
local P,Q=N.Shown:match"^([%d%.,%-]+)([^%d<>&]+)$"
local R=aC(N.Shown,13,Enum.Font.GothamBold)+6
D(O.Name,"Text",N.Name)
D(O.Name,"Position",c(0,J))
D(O.Name,"Size",d(1,-R-8,0,17))
D(O.Value,"RichText",P~=nil)
D(O.Value,"Text",if P then P..'<font transparency="0.35">'..Q.."</font>"else N.Shown)
D(O.Value,"Position",d(1,-R,0,J))
D(O.Value,"Size",c(R,17))
local S=N.Amount and s.Bars~=false
if S then
local T=K>0 and N.Amount>0 and af(ag(L*N.Amount/K+.5),1,L)or 0
if s.Max then
O.Rest=O.Rest or b.Bar(E,2,"TextMuted",D)
O.Rest(J+21,L,L,C,.78)end
O.Bar=O.Bar or b.Bar(E,3,bi,D)
O.Bar(J+21,T,L,C,s.Max and 0 or aj(.6,(M-1)*.2))else
H(O)end
J+=S and 33 or 25 end
for M,N in ac(y)do
D(N.Name,"Visible",M<=#w)
D(N.Value,"Visible",M<=#w)
if M>#w then
H(N)end end
D(E,"Size",d(1,0,0,ae(0,J-8)))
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
ao.Bind(E,J)end)
function v:Set(K,L,M)
K=tostring(K)
local N
for O,P in ac(w)do
if P.Name==K then
N=O end end
v.Values[K]=L
if L==nil then
if N then
table.remove(w,N)end
return J()end
local O=al(L)=="number"and L==L and ai(L)<math.huge and L or nil
M=tostring(M or(O and ag(O*100+.5)/100 ..(s.Suffix or""))or L)
local P=w[N]
if not P then
x+=1
P={Name=K,Added=x}
ak(w,P)elseif P.Amount==O and P.Shown==M then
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
local u=g(a("Frame",{AnchorPoint=ab(t,.5),Position=d(t,0,.5,0),Size=d(.5,-9,0,1),BackgroundTransparency=.55},s),{BackgroundColor3="Rim"})
a("UIGradient",{Rotation=t==0 and 0 or 180,Transparency=aT(0,1,1,.3)},u)end
local t=g(a("Frame",{AnchorPoint=ab(.5,.5),Position=ah(.5,.5),Size=c(4,4),BackgroundTransparency=.15},s),{BackgroundColor3="Accent"})
an(t,1)end
function aH:AddDivider()
local q=self:NextOrder()
self:Mount(function()
p(self.Frame,q)end)end
local q=1.6
local r={}
b.Button=r
function r.Color(s)
if b.Painted.Buttons then
return as(1,1,1)end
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
function aH:AddButton(s,t)
local u
if al(s)=="table"then
u=s elseif al(t)=="table"then
u=t else
u={Text=s,Func=t}end
local v,w=self.W,self.Host
local x=self:NextOrder()
local y
self:Mount(function()
y=a("Frame",{Name="Buttons",BackgroundTransparency=1,Size=d(1,0,0,e.RowHeight),LayoutOrder=x},self.Frame)
a("UIListLayout",{FillDirection=Enum.FillDirection.Horizontal,SortOrder=Enum.SortOrder.LayoutOrder,Padding=ar(0,8)},y)end)
local z,A={},{}
local function B()
local C=0
for D,E in ac(z)do
if not A[E]then
C+=1 end end
for D,E in ac(z)do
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
ao.Corner(L,9,"ButtonCorner",9)
g(a("UIGradient",{Transparency=aT(0,0,1,.2)},L),aX("Buttons",90))
H=g(ao.Border(L),{Color=E.Risky and"Danger"or"Rim"})
G=g(aq(L,{Text=E.Text,TextSize=13,TextXAlignment=ap.Center,Size=d(1,-12,1,0),Position=c(6,0),ZIndex=4}),{TextColor3=function()
return r.Text(E)end})
function J()
G.TextTransparency=E.Disabled and.55 or 0
H.Transparency=r.Rim(E)
ad(L,aa.Now,{BackgroundColor3=r.Color(E),BackgroundTransparency=r.Clear(E)})end
J()
local M
local function N(O)
if not M and O then
M=b.Grain(L,3,L.AbsoluteSize.X/v.Scale.Scale-8,25,328,b.ENDS,{ImageColor3=function()
return r.Light(E)end})
if not M then
return end
M.AnchorPoint,M.Position,M.Size=ab(.5,.5),ah(.5,.5),d(1,-8,0,25)
M.ImageTransparency=1 end
if M then
ad(M,O and aa.Hover or aa.Leave,{ImageTransparency=O and b.Faint(.1)or 1})end end
local O,P=false,false
local function Q(R)
if R==P or(R and b.Painted.Buttons)then
return end
P=R
ad(L,aa.Hover,{BackgroundColor3=R and r.Light(E)or r.Color(E)})
ad(L,aa.Hover,{BackgroundTransparency=R and 0 or r.Clear(E)-(O and.1 or 0)})
ad(G,aa.Hover,{TextColor3=R and aF()or r.Text(E)})
if M then
M.ImageColor3=R and aF()or r.Light(E)end end
local R,S
local function T(U)
if not S then
if U==0 then
return end
local V=a("UIScale",{},L)
S=bB(au.Quick,au.Give,0,function(W)
V.Scale=1-W*.035 end,.004)end
S:Set(U)
if U==1 then
S.velocity+=20 end end
local function U()
I=nil
G.Text=E.Text
ad(G,aa.Hover,{TextColor3=r.Text(E)})
ad(R,aa.Exit,{Size=d(0,0,0,2)})end
L.MouseEnter:Connect(function()
local V=E.Disabled and D.DisabledTooltip or E.Tooltip
if not E.Disabled then
O=true
ad(L,aa.Hover,{BackgroundTransparency=r.Clear(E)-.1})
ad(H,aa.Hover,{Transparency=.15,Color=r.Light(E)})
N(true)
at"Hover"end
if V and V~=""then
v:ShowTooltip(L,V)end end)
L.MouseLeave:Connect(function()
O=false
Q(false)
ad(L,aa.Leave,{BackgroundTransparency=r.Clear(E)})
ad(H,aa.Leave,{Transparency=r.Rim(E),Color=E.Risky and f.Danger or f.Rim})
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
c5(L,3)
at(E.Risky and"Close"or"Press")
if E.DoubleClick and not D.Confirm and not I then
local V={}
I=V
G.Text="Click again to confirm"
ad(G,aa.Hover,{TextColor3=f.Warning})
R=R or g(a("Frame",{Name="Fuse",AnchorPoint=ab(.5,1),Position=d(.5,0,1,0),ZIndex=4},L),{BackgroundColor3="Warning"})
R.Size=d(1,0,0,2)
ad(R,TweenInfo.new(q,Enum.EasingStyle.Linear),{Size=d(0,0,0,2)})
av(q,function()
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
local N=al(L)=="table"and L or(al(M)=="table"and M or{Text=L,Func=M})
return C(N)end
ak(z,E)
w:Mount(K)
return E end
return C(u)end end
do
local i,j,k=44,24,18
local l=14
local m,n=8,5
local function o(p,q)
local r=g(a("Frame",{Name="Switch",Size=c(i,j),LayoutOrder=1000,ZIndex=3}),{BackgroundColor3="Field",BackgroundTransparency=cL})
ao.Corner(r,m,"SwitchCorner",m)
local s=g(a("UIStroke",{},r),{Color=bE})
local t=b0(r,k,nil,6)
ao.Corner(t,n,"SwitchCorner",m)
local u,v,w
local x=b.Lit(q,cG)
local function y()
u=ch(r,4,x,"Toggles")
v=u:FindFirstChildOfClass"UIGradient"
ao.Corner(u,m,"SwitchCorner",m)
u.Size=ah(1,1)
u.BackgroundTransparency=1
w=cm(u,5,cP,.1)
w.from=64
w.Label.Size=c(20,20)
w:Fit(26)
w:Draw()end
local z,A,B=q.Value and 1 or 0,0,0
local C=aG()
local function D()
local E=aj(6,ai(A)*1.2)+B*5
local F=l+(k-l)*z
local G=F-2*z+E
local H=F-aj(3,E*.3)
local I=j/2
local J=I+(i-j)*z+(.5-af(z,0,1))*B*5
C(t,"Position",c(J,j/2))
C(t,"Size",c(G,H))end
local E=bB(au.Move,au.Give,z,function(E,F)
z,A=E,F
D()end,.002)
local F
local function G()
local H,I=q.Value,f.Knob
if not H then
I=c4()elseif not b.Current.paint.Knobs and f.Knob.G<=.5 then
I=as(1,1,1)end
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
ad(u,aa.Hover,{BackgroundTransparency=H()})end
ad(t,aa.Hover,{BackgroundColor3=M})
t.BackgroundTransparency=N
if L then
w:Wake(1.2)end end end
function I.dim()
I.render(true)
if not u then
return end
v.Color=x()
ad(u,aa.Now,{BackgroundTransparency=H()})end
function I.press(K)
if not F then
if K==0 then
return end
F=bB(au.Quick,au.Give,0,function(L)
if L==B then
return end
B=L
D()end,.002)end
F:Set(K)end
function I.hold(K,L,M)
local N=(K.Position.X-r.AbsolutePosition.X)/L
local O,P,Q,R=K.Position,nil,i-j,nil
I.press(1)
a1(K,function(S)
local T=S-O
if N<-8 or N>i+8 then
return end
if not P then
if ai(T.X)<5 or ai(T.Y)>ai(T.X)then
return end
P,I.sliding=z-T.X/L/Q,true
R=K.UserInputType==aI.Touch and r:FindFirstAncestorWhichIsA"ScrollingFrame"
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
M(if ai(U)>12 then U>0 else z>.5)end end)end
function I.hover(K)
J=K
if u then
w:Hover(K and q.Value)end end
p.SetControl(r,i)
return I end
local function p(q,r)
local s=a("Frame",{Name="Checkbox",Size=c(20,20),LayoutOrder=1000,ZIndex=3})
a8(s,7,true)
local t=b.Lit(r,cG)
local u=ch(s,4,t,"Toggles")
u.AnchorPoint,u.Position=ab(.5,.5),ah(.5,.5)
ao.Corner(u,7,"ButtonCorner",9)
local v=u:FindFirstChildOfClass"UIGradient"
local function w()
return r.Value and(r.Disabled and.6 or 0)or 1 end
local function x()
return ah(r.Value and 1 or.6,r.Value and 1 or.6)end
local y=cS(s,5)
local z={}
function z.render(A)
local B=r.Value
if A then
u.BackgroundTransparency,u.Size=w(),x()else
ad(u,aa.Hover,{BackgroundTransparency=w()})
ad(u,B and aa.Enter or aa.Exit,{Size=x()})end
y(B,A)end
function z.dim()
v.Color=t()
z.render(true)
ad(u,aa.Now,{BackgroundTransparency=w()})end
q.SetControl(s,20)
return z end
function aH:AddToggle(q,r)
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
return u.Value and f.TextPrimary or f.TextSecondary end
local function B()
y.Label.TextTransparency=u.Disabled and.5 or 0
z.dim()end
self:Mount(function()
y=cr(self,w)
y.Label.Text=u.Text
g(y.Label,{TextColor3=A})
z=if v then p(y,u)else o(y,u)
local C=g(a("TextButton",{Name="Hitbox",AnchorPoint=ab(.5,.5),Position=ah(.5,.5),Size=d(1,8,1,6),BackgroundTransparency=1,ZIndex=1},y.Row),{BackgroundColor3="LensTint"})
an(C,11)
C.MouseEnter:Connect(function()
if not u.Disabled then
ad(C,aa.Hover,{BackgroundTransparency=.94})
if z.hover then
z.hover(true)end
at"Hover"end
local D=u.Disabled and r.DisabledTooltip or u.Tooltip
if D and D~=""then
s:ShowTooltip(C,D)end end)
C.MouseLeave:Connect(function()
ad(C,aa.Leave,{BackgroundTransparency=1})
if z.press then
z.press(0)
z.hover(false)end
s:HideTooltip(C)end)
local D=0
if z.hold then
C.InputBegan:Connect(function(E)
if u.Disabled or not aQ(E)then
return end
z.hold(E,s.Scale.Scale,function(F)
D=os.clock()
if F==u.Value or u.Disabled then
return z.render(false)end
u:SetValue(F)
at(F and"ToggleOn"or"ToggleOff")end)end)end
C.MouseButton1Click:Connect(function()
if u.Disabled or z.sliding or os.clock()-D<.05 then
return end
u:SetValue(not u.Value)
at(u.Value and"ToggleOn"or"ToggleOff")end)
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
ad(y.Label,aa.Hover,{TextColor3=A()})else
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
cs(u,self,function()
return y end)
if q then
h.Toggles[q]=u end
return u end
function aH:AddCheckbox(q,r)
return self:AddToggle(q,bV(r or{},{Checkbox=true}))end end
local b4
do
local function i()
return ao.Get("SliderHeight",20)end
local function j()
return ag(i()/2)end
function b4(k)
k.CornerRadius=ar(0,ag(i()*.35+.5))end
local function k(l)
l.CornerRadius=ar(0,ag(i()*.2+.5))end
local function l(m,n,o,p,q)
local r,s=m.W,m.Host
local t=n.Compact
local u=a("Frame",{Name="Slider",BackgroundTransparency=1,LayoutOrder=p})
local v,w=i(),j()
local x,y,z=0,0,0
local function A()
z=ae(aC(q(n.Min),12,Enum.Font.GothamBold),aC(q(n.Max),12,Enum.Font.GothamBold))+14
if not t then
return end
x=ae(62,aC(n.Text,13,Enum.Font.GothamMedium)+10)
y=ae(46,z)end
A()
local B=g(aq(u,{Name="Label",Text=n.Text,FontFace=ax,TextSize=13,Size=t and d(0,x,1,0)or d(1,-z,0,18),ZIndex=2}),{TextColor3="TextSecondary"})
local C=g(aq(u,{Name="Value",TextSize=12,FontFace=bn,TextTruncate=Enum.TextTruncate.None,TextXAlignment=ap.Right,AnchorPoint=ab(1,t and.5 or 0),Position=t and d(1,0,.5,0)or d(1,0,0,0),ZIndex=2}),{TextColor3="TextPrimary"})
local D=g(a("Frame",{Name="Tube",AnchorPoint=ab(0,t and.5 or 1),Position=t and d(0,x,.5,0)or d(0,0,1,0),Size=d(1,-x-y,0,v),ZIndex=2},u),{BackgroundColor3="Field",BackgroundTransparency=cL})
ao.Bind(a("UICorner",{},D),b4)
g(a("UIStroke",{Transparency=.78},D),{Color=bE})
local E=b.Lit(n,cZ)
local F=ch(D,3,E,"Sliders")
ao.Bind(a("UICorner",{},F),b4)
local G=cm(F,4,cQ,.1)
local H=b0(D,v-4,nil,6)
ao.Bind(a("UICorner",{},H),k)
local I,J
local K=aG()
local L={}
local function M()
local N=n.Max-n.Min
local O=n.Rounding==0 and N>=2 and N<=12 and ag(N-1)or 0
for P=1,ae(O,#L)do
local Q=L[P]
if not Q then
Q={Frame=a("Frame",{AnchorPoint=ab(.5,.5),Size=c(2,6),ZIndex=5},D)}
an(Q.Frame,1)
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
O=aC(Q,12,Enum.Font.GothamBold)+4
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
I=g(aq(D,{Name="Bubble",Text=N,TextSize=11,TextTruncate=Enum.TextTruncate.None,TextXAlignment=ap.Center,AnchorPoint=ab(.5,1),Size=c(O+12,20),BackgroundTransparency=0,ZIndex=8}),{BackgroundColor3="Accent",TextColor3=aF})
an(I,6)
J=a("UIScale",{Scale=0},I)end
ad(J,R and aa.Enter or aa.Exit,{Scale=R and 1 or 0})end
local R=a("TextButton",{Name="Hitbox",BackgroundTransparency=1,Position=c(0,-4),Size=d(1,0,1,8),ZIndex=10},D)
local S=aG()
local T,U=false,false
local V,W
local X,Y=0,0
local Z=0
local _,aE=0,0
local aV,ba=0,0
local bb,bl=0,0
local bv=0
local function b5()
local cu=w+4
local cv=ag(cu*(1-X)+.5)
K(F,"Size",d(X,cv,1,0))
G:Fit(X*bv+cv,v)
local cw=aj(4,ai(Y)/160)
local da=(X>.5 and 1 or-1)*bb-math.sign(Y)*cw/2
K(H,"Position",d(X,cv-cu/2+da,.5,0))
K(H,"Size",c(w+aV*3+cw-bb*2,v-4+aV*2-cw*.3+bb))
if I then
K(I,"Position",d(X,cv-cu/2,0,-5))end
for db,dc in ac(L)do
local dd=dc.Pct<=X+.001
dc.Lit=dd
S(dc.Frame,"BackgroundColor3",dd and f.Knob or f.Glyph)
S(dc.Frame,"BackgroundTransparency",dd and 1 or.6)end end
s:Track(D,function(cu)
bv=cu
return b5 end)
local cu
if t then
s:Track(u,function(cv)
cu=function()
local cw=ag(af(cv-y-52,0,x))
K(B,"Size",d(0,ae(0,cw-8),1,0))
K(D,"Position",d(0,cw,.5,0))
D.Size=d(1,-cw-y,0,v)end
return cu end,true)end
local function cv()
A()
if cu then
cu()elseif not t then
K(B,"Size",d(1,-z,0,18))end end
local cw=v
local da=ay.Room*aW()
ao.Bind(u,function()
v,w=i(),j()
u.Size=d(1,0,0,t and ae(e.RowHeight,v)or 22+v)
if da~=ay.Room*aW()then
da=ay.Room*aW()
cv()
local db=N
if db then
N=nil
P(db)end end
if v==cw then
return end
cw=v
D.Size=d(1,D.Size.X.Offset,0,v)
M()
b5()end)
local function db(dc)
if n.Max==n.Min then
return 0 end
return af((dc-n.Min)/(n.Max-n.Min),0,1)end
X=db(n.Value)
local function dc(dd)
if not W then
return dd end
local de=dd*W
local df=ag(de+.5)
local dg=(de-df)*2
return(df+math.sign(dg)*ai(dg)^2.2/2)/W end
local dd={Whole=true}
function dd:Step(de)
local df=ae(1,bv-w-4)
local dg,dh=db(n.Value),0
if V then
dg=dc(af(V,0,1))
Z+=((dg-X+_)*df/de-Z)*(1-math.exp(-de/.04))
_,aE=am.Solve(_,aE,0,au.Grip,1,de)
X,Y=dg+_,Z+aE*df
dh=aj(1,ae(-V,V-1,0)*df/40)else
local di
X,di=am.Solve(X,Y/df,dg,au.Move,au.Give,de)
Y=di*df
if X<0 or X>1 then
X,bl,Y=af(X,0,1),bl+aj(8,ai(Y)/40),0 end end
local di=U and 1 or T and.4 or 0
aV,ba=am.Solve(aV,ba,di,U and au.Quick or au.Move,au.Give,de)
bb,bl=am.Solve(bb,bl,dh,au.Quick,au.Give,de)
if ai(X-dg)*df>.15 or ai(Y)>3 or ai(aE)*df>3 or ai(aV-di)+ai(bb-dh)>.02 or ai(ba)+ai(bl)>.4 then
return true end
X,Y,_,aE,aV,ba,bb,bl=dg,0,0,0,di,0,dh,0
return false end
function dd:Render()
G.drive=U and 3+aj(15,ai(Y)/40)or nil
b5()end
local de=0
local function df(dg)
local dh,di=D.AbsolutePosition.X,D.AbsoluteSize.X
if di<=0 then
return end
local dj=(w+4)/2*r.Scale.Scale
local dk=V
V=(dg-de-dh-dj)/ae(1,di-dj*2)
if dk and(V>=1 and dk<1 or V<=0 and dk>0)then
bl+=aj(8,ai(Y)/40)
at"End"end
n:SetValue(n.Min+(n.Max-n.Min)*af(V,0,1))
am.Wake(dd)end
local function dg(dh,di)
local dj=ag((n.Max-n.Min)*10^n.Rounding+.5)
W=dj>=1 and bv/dj>=10 and dj or nil
local dk=X
V,Z=X,0
de=dh-D.AbsolutePosition.X-((w+4)/2+X*(bv-w-4))*r.Scale.Scale
if not di then
de=0
df(dh)end
_,aE=dk-dc(af(V,0,1)),di and 0 or Y/ae(1,bv-w-4)end
local function dh(di)
U=di
at(di and"Press"or"ToggleOff")
G:Hold(di)
Q(di)
am.Wake(dd)end
R.MouseEnter:Connect(function()
T=true
if not n.Disabled then
G:Hover(true)end
at"Hover"
am.Wake(dd)
local di=n.Disabled and o.DisabledTooltip or n.Tooltip
if di and di~=""then
r:ShowTooltip(R,di)end end)
R.MouseLeave:Connect(function()
T=false
G:Hover(false)
am.Wake(dd)
r:HideTooltip(R)end)
R.InputBegan:Connect(function(di)
if not aQ(di)or n.Disabled or U then
return end
local dj=di.UserInputType==aI.Touch
local dk,dl=di.Position,nil
local dm=D.AbsolutePosition.X+((w+4)/2+X*(bv-w-4))*r.Scale.Scale
local dn=ai(dk.X-dm)<=(w/2+(dj and 14 or 3))*r.Scale.Scale
local function dp(dq)
dl=dj and R:FindFirstAncestorWhichIsA"ScrollingFrame"
if dl then
dl.ScrollingEnabled=false end
dh(true)
dg(dq,dn)end
if dn or not dj then
dp(dk.X)end
local dq=false
a1(di,function(dr)
if n.Disabled then
return end
if not U and not dq then
local ds,dt=ai(dr.X-dk.X),ai(dr.Y-dk.Y)
if ae(ds,dt)<8 then
return end
dq=dt>ds
if not dq then
dp(dr.X)end end
if U then
df(dr.X)end end,function(dr,ds)
if not U then
if dq or ds or n.Disabled then
return end
dp(dk.X)end
if dl then
dl.ScrollingEnabled=true end
V,_,aE=nil,0,0
Y=af(dr.X/r.Scale.Scale*.3,-160,160)
dh(false)end)end)
local di
local dj=a("TextButton",{Name="Type",BackgroundTransparency=1,AnchorPoint=ab(1,1),Position=d(1,4,1,0),Size=d(1,12,1,3),ZIndex=11},C)
dj.MouseButton1Click:Connect(function()
if n.Disabled or di then
return end
di=a("TextBox",{Name="Number",BackgroundTransparency=1,TextXAlignment=ap.Right,TextSize=12*aW(),FontFace=ay.Bold,TextColor3=bi(),Text=string.format("%."..n.Rounding.."f",n.Value),ClearTextOnFocus=false,AnchorPoint=C.AnchorPoint,Position=C.Position,Size=c(ae(t and y-10 or 64,O),18),ZIndex=12},u)
a("Frame",{BackgroundColor3=bi(),AnchorPoint=ab(1,1),Position=ah(1,1),Size=c(ae(28,O),1),ZIndex=12},di)
C.Visible=false
di.FocusLost:Connect(function()
local dk=not n.Disabled and(tonumber(di.Text)or tonumber((di.Text:gsub("[^%d%.%-]",""))))
di:Destroy()
di,C.Visible=nil,true
if dk then
n:SetValue(dk)end end)
di:CaptureFocus()
di.CursorPosition,di.SelectionStart=#di.Text+1,1 end)
local dk={Holder=u,Label=B,Refit=cv}
function dk.range()
cv()
M()
b5()end
function dk.show(dl)
P(q(n.Value))
if V then
return end
if dl then
if X~=db(n.Value)then
am.Wake(dd)end else
X,Y=db(n.Value),0
b5()end end
function dk.changed(dl)
if dl then
G:Wake(1.2)end
if U then
at("Tick",.9+.25*db(n.Value))end end
function dk.disable(dl)
B.TextTransparency=dl and.5 or 0
C.TextTransparency=dl and.5 or 0
F:FindFirstChildOfClass"UIGradient".Color=E()
F.BackgroundTransparency=dl and.6 or 0
G:Show(not dl,true)
H.BackgroundTransparency=dl and.3 or 0 end
return dk end
function aH:AddSlider(m,n)
n=n or{}
local o=self.Host
local p=self:Control{Type="Slider",Min=n.Min or 0,Max=n.Max or 100,Rounding=n.Rounding or 0,Suffix=n.Suffix or"",Prefix=n.Prefix or"",Text=n.Text or tostring(m),Compact=n.Compact==true,Disabled=n.Disabled==true,Tooltip=n.Tooltip,Callback=n.Callback,Changed=nil}
local q,r=self:NextOrder(),n.Visible~=false
p.Visible=r
local s
local function t(u)
local v=p.Rounding>0 and string.format("%."..p.Rounding.."f",u)or tostring(ag(u+.5))
return p.Prefix..v..p.Suffix end
local function u(v)
local w,x,y=p.Min,ae(p.Min,p.Max),10^p.Rounding
v=ag(af(v,w,x)*y+.5)/y
if v>x then
v=ag(x*y)/y elseif v<w then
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
h.Options[m]=p end
return p end end
do
local i=h.IsMobile and 37 or 32
local j=38
local k,l=7,4
local m=8
function aH:AddDropdown(n,o)
o=o or{}
local p=self.W
local q=self:Control{Type="Dropdown",Values=o.Values or{},Multi=o.Multi==true,AllowNull=o.AllowNull==true,SpecialType=o.SpecialType,Text=o.Text,Disabled=o.Disabled==true,Tooltip=o.Tooltip,Callback=o.Callback,Changed=nil}
local r,s,t=self:NextOrder(),o.Visible~=false,o.Text~=nil
q.Visible=s
local function u()
local v={}
if q.SpecialType=="Player"then
for w,x in ac(a_:GetPlayers())do
if x~=a_.LocalPlayer or o.ExcludeLocalPlayer==false then
ak(v,{Key=x.Name,Label=x.DisplayName})end end elseif q.SpecialType=="Team"then
for w,x in ac(aM"Teams":GetTeams())do
ak(v,{Key=x.Name,Label=x.Name})end elseif#q.Values>0 then
for w,x in ac(q.Values)do
ak(v,{Key=x,Label=tostring(x)})end else
local w={}
for x in pairs(q.Values)do
ak(w,x)end
table.sort(w,function(x,y)
return tostring(x)<tostring(y)end)
for x,y in ac(w)do
ak(v,{Key=y,Label=tostring(q.Values[y])})end end
return v end
local function v(w)
if q.Multi then
return q.Value[w]==true end
return q.Value==w end
local function w()
if q.Multi or q.SpecialType or#q.Values==0 then
local x={}
for y,z in ac(u())do
if v(z.Key)then
ak(x,z.Label)end end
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
if#I>1 and aC(J,13,Enum.Font.GothamMedium)>F-44 then
J=#I.." picked"end
G(J,f.TextPrimary)end end
local I
local function J()
H()
if I then
I()end
h:SafeCallback(q.Callback,q.Value)
h:SafeCallback(q.Changed,q.Value)
h:UpdateDependencyBoxes()end
local K=false
local function L()
if K or q.Disabled then
return end
K=true
local M=u()
local N=o.Searchable==true or#M>m
local O=N and 38 or 0
local P=0
for Q,R in ac(M)do
P=ae(P,#R.Label)end
local Q=z.AbsoluteSize.X/p.Scale.Scale
for R,S in ac(M)do
if#S.Label>P-3 then
Q=ae(Q,aj(320,aC(S.Label,13,Enum.Font.GothamMedium)*1.05+62))end end
local R,S,T=p:ToLocal(z.AbsolutePosition),z.AbsoluteSize/p.Scale.Scale,p.Holder.Size
local U=R.X+S.X
local V=R.X+Q>T.X.Offset-e.PagePadding
if V and U-Q<e.PagePadding then
Q=x.AbsoluteSize.X/p.Scale.Scale end
Q=ag(Q+.5)
local W=q.Multi and#M>1 and j or 0
local X=12+O+W
local Y=(ae(T.Y.Offset-R.Y-S.Y,R.Y)-15-X)//i
if Y<l then
Y=(T.Y.Offset-16-X)//i end
Y=af(Y,1,k)
local function Z(_)
return X+af(_,1,Y)*i end
local _=Z(#M)
local aE=a("Frame",{Name="DropdownDrawer",Size=c(Q,0),ClipsDescendants=true,ZIndex=1},nil)
bq(aE,12,40)
p:PlacePopup(aE,z,6,_)
if V then
aE.Position=c(U-Q,aE.Position.Y.Offset)end
local aV
local ba
if N then
local bb=aS(aE,"search",nil,15,3)
if bb then
bb.Position=c(21,22)
g(bb,{ImageColor3="TextMuted"})end
g(a("Frame",{Position=c(10,O+1),Size=d(1,-20,0,1),BackgroundTransparency=.82,ZIndex=3},aE),{BackgroundColor3="Rim"})
ba=g(a("TextBox",{BackgroundTransparency=1,Position=c(36,4),Size=d(1,-46,0,O-2),Text="",PlaceholderText="Search",FontFace=ax,TextSize=13,TextXAlignment=ap.Left,ClearTextOnFocus=false,ZIndex=3},aE),{TextColor3="TextPrimary",PlaceholderColor3="TextMuted",FontFace=bg.Medium.FontFace})
a5(ba)end
local bb=a("ScrollingFrame",{BackgroundTransparency=1,Position=c(0,6+O),Size=d(1,0,1,-X),CanvasSize=d(),ScrollBarThickness=2,ScrollingDirection=Enum.ScrollingDirection.Y,ZIndex=2},aE)
g(bb,{ScrollBarImageColor3="Accent"})
local bl=a("Frame",{BackgroundTransparency=1,Position=c(6,0),Size=d(1,-12,0,i),Visible=false,ZIndex=2},bb)
local bv=g(a("Frame",{AnchorPoint=ab(.5,.5),Position=ah(.5,.5),Size=ah(1,1),BackgroundTransparency=.92,ZIndex=2},bl),{BackgroundColor3="LensTint"})
an(bv,8)
local b5=bt(bl,bv,bS.ListLens)
local cu=cC{{bv,"BackgroundTransparency"}}
cu(0)
local cv
local cw=_-X
local da,db,dc,dd={},{},{},{}
I=function()
for de,df in pairs(dd)do
df()end end
local function de(df)
local dg=db[df]
local dh=(df-1)*i
local di=a("TextButton",{Name=dg.Label,BackgroundTransparency=1,Position=c(6,dh),Size=d(1,-12,0,i),ZIndex=3},bb)
ak(da,di)
local dj=q.DisabledValues[dg.Key]
local dk=aq(di,{Text=dg.Label,FontFace=ax,TextSize=13,Position=c(10,0),Size=d(0,Q-52,1,0),TextColor3=v(dg.Key)and f.TextPrimary or f.TextSecondary,TextTransparency=dj and.55 or 0,ZIndex=4})
local dl,dm
local function dn()
dl=a3(di,8,2)
dl.Size,dl.BackgroundTransparency=d(1,0,1,-2),1
dm=bs(di,4,20,20,6)
dm.Position=d(0,Q-30,.5,0)
local dp=aS(dm,"check",nil,14,5)
if dp then
dp.Position,dp.ImageColor3=ah(.5,.5),aF()end end
local dp
local function dq(dr)
local ds=v(dg.Key)
if ds==dp then
return end
dp=ds
local dt=ds and f.TextPrimary or f.TextSecondary
if ds and not dl then
dn()end
if dl then
dm.Visible=ds
local du=ds and ci()or 1
if dr then
dl.BackgroundTransparency=du else
ad(dl,aa.Hover,{BackgroundTransparency=du})end end
if dr then
dk.TextColor3=dt else
ad(dk,aa.Hover,{TextColor3=dt})end end
dq(true)
dd[df]=dq
di.MouseEnter:Connect(function()
b5:SetTarget(dh)
if not bl.Visible then
b5:Snap()end
bl.Visible=true
if not cv then
cu(1,aa.Hover)end
cv=df
if not v(dg.Key)then
ad(dk,aa.Hover,{TextColor3=f.TextPrimary})end end)
di.MouseLeave:Connect(function()
task.defer(function()
if cv~=df or not di.Parent then
return end
cv=nil
cu(0,aa.Leave)end)
if not v(dg.Key)then
ad(dk,aa.Leave,{TextColor3=f.TextSecondary})end end)
di.MouseButton1Click:Connect(function()
if dj then
return end
if q.Multi then
q.Value[dg.Key]=(not q.Value[dg.Key])or nil
J()else
if q.Value==dg.Key and q.AllowNull then
q.Value=nil else
q.Value=dg.Key end
J()
if K then
p:ClosePopup()end end end)end
local function df()
local dg=ae(0,#db*i-cw)
local dh=af(bb.CanvasPosition.Y/p.Scale.Scale,0,dg)
local di=ae(1,ag(dh/i)-1)
local dj=aj(#db,math.ceil((dh+cw)/i)+2)
for dk=di,dj do
if not dc[dk]then
dc[dk]=true
de(dk)end end end
local dg
local function dh(di)
for dj,dk in ac(da)do
dk:Destroy()end
table.clear(da)
table.clear(db)
table.clear(dc)
table.clear(dd)
local dj=di and di~=""and di:lower()or nil
for dk,dl in ac(M)do
if not dj or dl.Label:lower():find(dj,1,true)then
ak(db,dl)end end
bb.CanvasSize=c(0,#db*i)
df()
if#db==0 and not dg then
dg=g(aq(bb,{FontFace=ax,TextSize=13,TextXAlignment=ap.Center,Size=d(1,0,0,i),ZIndex=4}),{TextColor3="TextMuted"})end
if dg then
dg.Visible,dg.Text=#db==0,dj and"Nothing found"or"Nothing here yet"end
if aV then
aV.Fit(Z(#db))end end
bb:GetPropertyChangedSignal"CanvasPosition":Connect(df)
dh(nil)
if ba then
ba:GetPropertyChangedSignal"Text":Connect(function()
bl.Visible,cv=false,nil
cu(0)
dh(ba.Text)end)end
if W>0 then
local function di(dj,dk,dl)
local dm=g(a("TextButton",{Name=dj,Text=dj,BackgroundTransparency=.88,TextSize=12,AnchorPoint=ab(dk,1),Position=d(dk,6-12*dk,1,-6),Size=d(.5,-9,0,W-8),ZIndex=4},aE),{TextColor3="TextPrimary",BackgroundColor3="LensTint",FontFace=bg.Bold.FontFace})
an(dm,8)
g(a("UIStroke",{ApplyStrokeMode=Enum.ApplyStrokeMode.Border,Transparency=.6},dm),{Color="Rim"})
dm.MouseEnter:Connect(function()
ad(dm,aa.Hover,{BackgroundTransparency=.78})end)
dm.MouseLeave:Connect(function()
ad(dm,aa.Leave,{BackgroundTransparency=.88})end)
a5(dm)
dm.MouseButton1Click:Connect(dl)end
local function dj(dk)
local dl=false
for dm,dn in ac(db)do
if v(dn.Key)~=dk and not q.DisabledValues[dn.Key]then
q.Value[dn.Key],dl=dk or nil,true end end
if dl then
J()end end
di("Pick all",0,function()
dj(true)end)
di("Clear",1,function()
dj(false)end)end
ad(A,aa.Hover,{Transparency=.35})
C(true)
aV=aa.Pour(p,aE,z,Q,_)
p:OpenPopup(aV.Shell,function()
K,I=false,nil
ad(A,aa.Leave,{Transparency=q.Disabled and.9 or.78})
C(false)
aV.Close()end)end
local function M(N)
local O={}
for P,Q in pairs(al(N)=="table"and N or{N})do
if al(P)=="number"and al(Q)~="boolean"then
O[Q]=true elseif Q then
O[P]=true end end
return O end
function q:SetValue(N)
q.Value=if q.Multi then M(N)else N
J()end
function q:SetValues(N)
q.Values=N or{}
local O={}
for P,Q in ac(u())do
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
for P,Q in ac(h.DependencyBoxes)do
Q:Update()end end
function q:AddValues(N)
local O=table.clone(q.Values)
for P,Q in pairs(al(N)=="table"and N or{N})do
if al(P)=="number"then
ak(O,Q)else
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
ak(N,O)end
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
if al(N)=="number"and#q.Values>0 and(q.Values[N]~=nil or not table.find(q.Values,N))then
N=q.Values[N]end
q.Value=if q.Multi then M(N)else N
q.DisabledValues=M(o.DisabledValues or{})
if q.SpecialType then
h:GiveSignal(a_.PlayerAdded:Connect(H))
h:GiveSignal(a_.ChildRemoved:Connect(H))end
local O=self
self:Mount(function()
x=a("Frame",{Name="Dropdown",BackgroundTransparency=1,Size=d(1,0,0,t and e.RowHeight+22 or e.RowHeight),LayoutOrder=r,Visible=s})
if t then
y=g(aq(x,{Text=q.Text,FontFace=ax,TextSize=13,Size=d(1,0,0,18)}),{TextColor3="TextSecondary"})end
z=a("TextButton",{Name="Field",AnchorPoint=ab(0,1),Position=d(0,0,1,0),Size=d(1,0,0,e.RowHeight),ZIndex=2},x)
A=a8(z,9)
B=aq(z,{FontFace=ax,TextSize=13,Position=c(12,0),Size=d(1,-40,1,0),ZIndex=3})
local P
C,P=b3(z,3)
z.MouseButton1Click:Connect(function()
if K then
p:ClosePopup()else
L()end end)
z.MouseEnter:Connect(function()
if not K and not q.Disabled then
ad(A,aa.Hover,{Transparency=.6})end
local Q=q.Disabled and o.DisabledTooltip or q.Tooltip
if Q and Q~=""then
p:ShowTooltip(z,Q)end end)
z.MouseLeave:Connect(function()
if not K and not q.Disabled then
ad(A,aa.Leave,{Transparency=.78})end
p:HideTooltip(z)end)
local function Q()
local R,S=0,o.Placeholder or"Select..."
for T,U in ac(u())do
if#U.Label>R then
R,S=#U.Label,U.Label end end
if q.Multi then
S="10 picked"end
return aC(S,13,Enum.Font.GothamMedium)*1.06+46 end
if t then
local R=cp(O,x,y,z,Q)
D=function()
F=R()or F
H()end end
if q.Multi then
O.Host:Track(z,function(R)
if z:FindFirstChildOfClass"UIScale"then
return function()end end
F=R
return H end)end
ao.Bind(B,D or H)
g(B,{TextColor3=function()
return B.Text==(o.Placeholder or"Select...")and f.TextMuted or f.TextPrimary end})
local R=cM(z,A,q,B)
function E()
R()
if P:IsA"ImageLabel"then
P.ImageTransparency=q.Disabled and.5 or 0 end end
if q.Disabled then
E()end
x.Parent,q.Holder=O.Frame,x end)
if n then
h.Options[n]=q end
return q end end
do
function aH:AddInput(i,j)
j=j or{}
local k=self.W
local l=self:Control{Type="Input",Value=tostring(j.Default or""),Numeric=j.Numeric==true,Finished=j.Finished==true,MaxLength=j.MaxLength,Text=j.Text,Disabled=j.Disabled==true,Tooltip=j.Tooltip,Callback=j.Callback,Changed=nil}
local m,n,o=self:NextOrder(),j.Visible~=false,j.Text~=nil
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
h:SafeCallback(l.Callback,B)
h:SafeCallback(l.Changed,B)
h:UpdateDependencyBoxes()end
self:Mount(function()
r=a("Frame",{Name="Input",BackgroundTransparency=1,Size=d(1,0,0,o and e.RowHeight+22 or e.RowHeight),LayoutOrder=m,Visible=n})
if o then
s=g(aq(r,{Text=l.Text,FontFace=ax,TextSize=13,Size=d(1,0,0,18)}),{TextColor3="TextSecondary"})end
u=a("Frame",{Name="Field",AnchorPoint=ab(0,1),Position=d(0,0,1,0),Size=d(1,0,0,e.RowHeight),ClipsDescendants=true,ZIndex=2},r)
local B=a8(u,9)
v=g(a("TextBox",{BackgroundTransparency=1,Position=c(12,0),Size=d(1,-24,1,0),Text=q,PlaceholderText=j.Placeholder or"",TextSize=13,FontFace=ax,TextXAlignment=ap.Left,TextTruncate=Enum.TextTruncate.AtEnd,ClearTextOnFocus=j.ClearTextOnFocus==true,ZIndex=3},u),{TextColor3="TextPrimary",PlaceholderColor3="TextMuted",FontFace=bg.Medium.FontFace})
a5(v)
if l.MaxLength then
t=g(aq(u,{TextSize=11,FontFace=ax,TextXAlignment=ap.Right,AnchorPoint=ab(1,0),Position=d(1,-12,0,0),ZIndex=3}),{TextColor3="TextMuted"})end
local C=cM(u,B,l,v)
function y()
v.TextEditable=not l.Disabled
C()end
local D
local function E()
D=D or bB(au.Quick,.35,0,function(F)
u.Position=d(u.AnchorPoint.X,ag(F+.5),1,0)end,.4)
D.velocity=-200
am.Wake(D)end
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
ad(B,aa.Hover,{Transparency=.1,Color=f.Accent})end)
v.FocusLost:Connect(function(F)
ad(B,aa.Leave,{Transparency=.78,Color=bE()})
if l.Finished and F and v.Text~=l.Value then
A(v.Text)end end)
cq(k,u,function()
if l.Disabled and j.DisabledTooltip then
return j.DisabledTooltip end
return l.Tooltip end)
z()
if l.Disabled then
y()end
local F=0
local G=o and cp(self,r,s,u,function()
local G=l.MaxLength and aC(("n"):rep(aj(l.MaxLength,60)),13,Enum.Font.GothamMedium)or 0
return ae(110,G+F+28,aC(j.Placeholder or"",13,Enum.Font.GothamMedium)+F+28)end)
function w()
if t then
F=aC(("0"):rep(#tostring(l.MaxLength)*2).."/",11,Enum.Font.GothamMedium)+8
t.Size,v.Size=d(0,F,1,0),d(1,-24-F,1,0)end
if G then
G()end end
ao.Bind(r,w)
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
h.Options[i]=l end
return l end end
do
local i={}
local j=false
local k={[aI.MouseButton1]="MB1",[aI.MouseButton2]="MB2",[aI.MouseButton3]="MB3"}
local function l(m)
if m.UserInputType==aI.Keyboard then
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
an(w,6)
local x=a("UIStroke",{},w)
local y=aq(w,{TextSize=12,TextXAlignment=ap.Center,TextTruncate=Enum.TextTruncate.None,Size=ah(1,1),ZIndex=4})
local z=aq(v,{FontFace=ax,TextSize=13,ZIndex=3})
local A=aq(v,{FontFace=ax,TextSize=12,TextXAlignment=ap.Right,TextTruncate=Enum.TextTruncate.None,AnchorPoint=ab(1,0),Position=ah(1,0),Size=d(0,50,1,0),ZIndex=3})
local B={Row=v,Cap=w,Rim=x,Key=y,Label=z,Mode=A,Paint=aG()}
local C={}
function B.Glide(D,E,F)
local G=C[D]or{}
if G[E]==F then
return end
if G[E]==nil then
D[E]=F else
ad(D,aa.Hover,{[E]=F})end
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
for A,B in ac(i)do
if not B.NoUI and B.Value~="None"then
v[B]=bW(B.Value)
y=ae(y,aC(v[B],12,Enum.Font.GothamBold)+14)
z=ae(z,aC(B.Text,13,Enum.Font.GothamMedium)*1.06)end end
for A,B in ac(i)do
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
F(D.Key,"TextColor3",C and aF()or f.TextSecondary)
E(D.Label,"Position",c(y+10,0))
E(D.Label,"Size",d(1,-y-62,1,0))
E(D.Label,"Text",B.Text)
F(D.Label,"TextColor3",C and f.TextPrimary or f.TextSecondary)
E(D.Mode,"Text",if C then"On"elseif B.Mode=="Toggle"then"Off"else B.Mode)
F(D.Mode,"TextColor3",C and bi()or f.TextMuted)end end
for A,B in pairs(n)do
if not v[A]then
B.Row:Destroy()
n[A]=nil end end
q.Paint(q.Count,"Text",x>0 and x.." on"or"")
q.Resize(af(math.ceil(m.Pad*2+y+z+64),m.Width,m.MaxWidth),w*m.Row)end
function h:UpdateKeybindFrame()
if p then
return end
p=true
task.defer(s)end
function aP.KeybindFrame(t)
local u=aG()
local v=a("Frame",{Name="Keybinds",BackgroundTransparency=1,Position=d(0,0,.4,0),Size=c(m.Width,m.Head),Visible=false,ZIndex=150},t)
local w=a("TextButton",{Name="Body",BackgroundColor3=as(1,1,1)},v)
an(w,m.Radius)
g(a("UIGradient",{Rotation=90},w),{Color=bZ})
g(a("UIStroke",{ApplyStrokeMode=Enum.ApplyStrokeMode.Border},w),{Color="Rim",Transparency=bD})
bY(w,m.Radius,.8,2)
local x=bp(w,21,"ShadowTransparency",0)
x.Parent=v
local y={bF(v,2),bF(v,2)}
local z=aS(v,"keyboard",nil,17,3)
if z then
z.Position=c(m.Pad+8,20)
g(z,{ImageColor3="TextMuted"})end
g(aq(v,{Text="Keybinds",TextSize=14,Position=c(z and 39 or m.Pad,10),Size=d(1,-110,0,20),ZIndex=3}),{TextColor3="TextPrimary"})
local A=g(aq(v,{FontFace=ax,TextSize=12,Text="",TextXAlignment=ap.Right,AnchorPoint=ab(1,0),Position=d(1,-m.Pad,0,10),Size=c(60,20),ZIndex=3}),{TextColor3="TextMuted"})
local B=a("ScrollingFrame",{Name="Rows",BackgroundTransparency=1,Active=false,ScrollingEnabled=false,ScrollingDirection=Enum.ScrollingDirection.Y,ScrollBarThickness=0,CanvasSize=d(),Position=c(m.Pad-1,m.Head),Size=d(1,-m.Pad*2+2,1,-m.Head-m.Foot),ZIndex=3},v)
local C,D=Vector2.zero,ab(m.Width,m.Head)
local E={x=0,y=0,vx=0,vy=0,toX=0,toY=0,Whole=true,join=m.Join,side=aR}
local F={0,0,0,0}
local G
local function H()
C=t.AbsoluteSize
local I=E.side
E.toX,E.toY=af(E.toX,0,ae(0,C.X-D.X)),af(E.toY,0,ae(0,C.Y-D.Y))
local J=m.Join+4
if I==aR or I==a2 then
E.toX=I==aR and 0 or C.X-D.X
E.toY=af(E.toY,J,ae(J,C.Y-D.Y-J))elseif I then
E.toY=I==a7 and 0 or C.Y-D.Y
E.toX=af(E.toX,J,ae(J,C.X-D.X-J))end end
function E:Step(I)
local J=ai(self.toX-self.x)+ai(self.toY-self.y)>.3 or ai(self.vx)+ai(self.vy)>6
local K=self.held and au.Grip or au.Glide
if J then
self.x,self.vx=am.Solve(self.x,self.vx,self.toX,K,1,I)
self.y,self.vy=am.Solve(self.y,self.vy,self.toY,K,1,I)else
self.x,self.y,self.vx,self.vy=self.toX,self.toY,0,0 end
local L=self.side and m.Join or 0
if ai(L-self.join)>.3 then
self.join+=(L-self.join)*(1-math.exp(-22*I))
J=true else
self.join=L end
return J end
function E:Render()
local I,J,K=ag(self.x+.5),ag(self.y+.5),self.side
G=c(I,J)
u(v,"Position",G)
local L=F[K]or 0
local M=m.Radius+1+L
local N=K==aR and I+M or 0
local O=K==a7 and J+M or 0
local P=K==a2 and C.X-I-D.X+M or 0
local Q=K==br and C.Y-J-D.Y+M or 0
u(w,"Position",c(-N,-O))
u(w,"Size",d(1,N+P,1,O+Q))
u(x,"Position",d(.5,(P-N)/2,.5,(Q-O)/2))
u(x,"Size",d(1,N+P+42,1,O+Q+42))
local R=ag(self.join+.5)
if K then
for S,T in ac(y)do
T.Place(u,K,S==2,R,K==aR and-I-L or 0,K==a7 and-J-L or 0,K==a2 and C.X-I+L or D.X,K==br and C.Y-J+L or D.Y,D.Y)end else
for S,T in ac(y)do
u(T.Clip,"Visible",false)end end end
local function I()
H()
local J,K=t.AbsolutePosition,cd()
local L=J.Y+bm:GetGuiInset().Y
F={L,K.X-J.X-C.X,K.Y-L-C.Y,J.X}
E.x,E.y,E.vx,E.vy=E.toX,E.toY,0,0
E.join=E.side and m.Join or 0
E:Render()end
q={Paint=u,Count=A,Resize=function(J,K)
local L,M=m.Head+K+(K>0 and m.Foot or 0),t.AbsoluteSize.Y-m.Join*2-8
local N=L>M
L=aj(L,M)
u(B,"CanvasSize",c(0,K))
u(B,"ScrollingEnabled",N)
u(B,"Active",N)
if J==D.X and L==D.Y then
return end
local O=D
D=ab(J,L)
u(v,"Size",c(J,L))
if E.side==a2 then
E.toX-=J-O.X elseif E.side==br then
E.toY-=L-O.Y end
I()end}
local function J(K,L,M)
local N={L,C.X-K-D.X,C.Y-L-D.Y,K}
local O=aR
for P,Q in ac(N)do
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
u=aG()
I()end)
t:GetPropertyChangedSignal"AbsoluteSize":Connect(function()
if not v.Visible then
return end
local K=C
if E.side==aR or E.side==a2 then
E.toY*=t.AbsoluteSize.Y/ae(1,K.Y)end
s()
I()end)
w.InputBegan:Connect(function(K)
if not aQ(K)then
return end
local L,M,N=K.Position,E.x,E.y
local O=false
E.toX,E.toY,E.vx,E.vy=M,N,0,0
a1(K,function(P)
local Q=P-L
if not O and ab(Q.X,Q.Y).Magnitude<e.TapSlop then
return end
O,E.held=true,true
local R,S,T=E.side,E.toX,E.toY
local U=J(M+Q.X,N+Q.Y,E.side and 44 or 22)
if U~=E.side then
if U==nil or E.side==nil then
at(U and"Drop"or"Lift")end
E.side,E.join=U,0 end
E.toX,E.toY=M+Q.X,N+Q.Y
H()
if U==R then
E.x,E.y=E.x+E.toX-S,E.y+E.toY-T end
am.Wake(E)end,function(P)
E.held=false
if not O then
return end
local Q=E.side
E.vx,E.vy=Q~=aR and Q~=a2 and P.X or 0,Q~=a7 and Q~=br and P.Y or 0
local R=1/math.sqrt(au.Glide)
E.toX,E.toY=E.toX+E.vx*R,E.toY+E.vy*R
E.side=Q or J(E.toX,E.toY,22)
if E.side~=Q then
E.join=0 end
H()
am.Wake(E)end)end)
H()
E.toY=C.Y*.4
I()
return v end
bL.KeyPicker=function(t,u,v,w,x)
x=x or{}
local y,z=t.W,t.Host
local A=x.Default
if al(A)=="EnumItem"then
A=A.Name end
local B=t:Control{Type="KeyPicker",Value=A or"None",Mode=x.Mode or"Toggle",Modes=x.Modes or{"Always","Toggle","Hold"},Text=x.Text or(v and v.Text)or tostring(w),NoUI=x.NoUI==true,SyncToggleState=x.SyncToggleState==true,Callback=x.Callback,ChangedCallback=x.ChangedCallback,Toggled=false,Changed=nil,Clicked=nil}
local C,D
local E,F
local G,H=false,false
local I=aG()
local function J()
if not C then
return end
local K=G and"..."or bW(B.Value)
local L=not G and B.Value~="None"and B.Mode~="Toggle"and" "..tostring(B.Mode):lower()or""
I(C,"Text",(K:gsub("[<>&]",{["<"]="&lt;",[">"]="&gt;",["&"]="&amp;"}))..(L~=""and'<font transparency="0.4">'..L.."</font>"or""))
I(C,"Size",c(ae(32,aC(K..L,11,Enum.Font.GothamBold)+16),24))
D.Color,D.Transparency=G and f.Accent or f.Rim,G and.05 or.55
if E then
F()end end
local function K()
if not C or not z:Seen()then
return end
ad(C,aa.Press,{BackgroundTransparency=.5})
av(.1,function()
ad(C,aa.Enter,{BackgroundTransparency=.84})end)end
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
for Q,R in ac{"Toggle","Hold","Always"}do
if table.find(B.Modes,R)then
ak(P,R)end end
for Q,R in ac(B.Modes)do
if not table.find(P,R)then
ak(P,R)end end
local Q=#P>1
local R,S=236,Q and 196 or 150
local T=a("Frame",{Name="KeyCard",Size=c(R,0),ClipsDescendants=true})
bq(T,12,30)
local function U(V,W,X,Y)
return g(aq(T,{FontFace=not Y and ax or nil,TextSize=W,TextXAlignment=Y or ap.Center,Position=c(12,V),Size=d(1,-24,0,16),ZIndex=3}),{TextColor3=X})end
local function V(W,X,Y,Z,_)
local aE=a(X,{Name=W,Position=c(12,Y),Size=d(1,-24,0,Z),ZIndex=2},T)
return aE,a8(aE,_)end
U(11,13,"TextPrimary",ap.Left).Text=B.Text
local W,X=V("Well","TextButton",40,56,10)
W.Text,W.AutoButtonColor="",false
local Y=b.Grain(W,3,198,45,328,b.ENDS,{ImageColor3="Accent"})
if Y then
Y.AnchorPoint,Y.Position=ab(.5,.5),ah(.5,.5)end
local Z=g(aq(W,{Name="Key",TextSize=16,TextXAlignment=ap.Center,AnchorPoint=ab(.5,.5),Position=ah(.5,.5),ZIndex=4}),{BackgroundColor3="Accent"})
an(Z,9)
W.MouseButton1Click:Connect(function()
L(not G)end)
local _=U(102,11,"TextMuted")
local aE,aV=nil,{}
if Q then
local ba=V("Modes","Frame",130,32,9)
aE=a3(ba,7,3,false,true)
aE.AnchorPoint,aE.Size=Vector2.zero,d(1/#P,-6,1,-6)
for bb,bl in ac(P)do
local bv=g(a("TextButton",{Text=tostring(bl),BackgroundTransparency=1,TextSize=12,TextTruncate=Enum.TextTruncate.AtEnd,Position=ah((bb-1)/#P,0),Size=ah(1/#P,1),ZIndex=4},ba),bg.Bold)
a5(bv)
aV[bl]=bv
bv.MouseButton1Click:Connect(function()
B._mode(bl)end)end end
local ba=U(Q and 168 or 122,11,"TextMuted")
E=T
function F()
local bb=G and"Press a key"or bW(B.Value)
I(Z,"Text",bb)
Z.TextColor3=G and f.TextPrimary or aF()
Z.BackgroundTransparency=G and 1 or 0
I(Z,"Size",c(af(aC(bb,16,Enum.Font.GothamBold)+22,38,R-40),36))
X.Color,X.Transparency=G and f.Accent or bE(),G and.1 or.78
if Y then
Y.ImageTransparency=G and b.Faint(.1)or.75 end
_.Text=if not G then(h.IsMobile and"Tap"or"Click").." the key to change it"elseif h.IsMobile then"Needs a keyboard"else"Esc cancels, Backspace clears it"
local bl=table.find(P,B.Mode)
if aE then
local bv=d(((bl or 1)-1)/#P,3,0,3)
if aE.Visible and aE.Parent.AbsoluteSize.Y>0 and bl then
ad(aE,aa.Move,{Position=bv})else
aE.Position=bv end
aE.Visible=bl~=nil end
for bv,b5 in pairs(aV)do
b5.TextColor3=bv==B.Mode and f.TextPrimary or f.TextMuted end
ba.Text=M[B.Mode]or aE and""or tostring(B.Mode)end
L(O)
y:PlacePopup(T,C,8,S,true)
local bb=aa.Pour(y,T,C,R,S)
y:OpenPopup(bb.Shell,function()
E=nil
L(false)
bb.Close()end)end
local function O(P)
C=g(a("TextButton",{Name="Keycap",RichText=true,BackgroundTransparency=.84,TextSize=11,Visible=not(h.IsMobile and v and v.Type=="Toggle"),LayoutOrder=500,ZIndex=4},P),{BackgroundColor3="LensTint",TextColor3="TextPrimary",FontFace=bg.Bold.FontFace})
a5(C)
an(C,7)
D=g(a("UIStroke",{ApplyStrokeMode=Enum.ApplyStrokeMode.Border,Transparency=.55},C),{Color="Rim"})
ao.Bind(C,J)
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
function B._mode(Q)
B._ended()
if Q and table.find(B.Modes,Q)then
B.Mode=Q end
if B.Mode=="Hold"and B.Toggled and not B.SyncToggleState then
P(false)end
J()
if h._changed then
h._changed()end
h:UpdateKeybindFrame()end
function B:SetValue(Q)
local R,S=Q,nil
if al(Q)=="table"then
R,S=Q[1],Q[2]end
if al(R)=="EnumItem"then
R=R.Name end
B.Value=tostring(R or"None")
B._mode(S)
h:SafeCallback(B.ChangedCallback,B.Value)
h:SafeCallback(B.Changed,B.Value)end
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
if y.Listening or aK:GetFocusedTextBox()or B.SyncToggleState and v and v.Disabled then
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
h:GiveSignal(aK.InputBegan:Connect(function(Q)
local R=l(Q)
if not R then
return end
for S,T in ac(table.clone(i))do
if T.Value==R or T._listening()then
task.spawn(T._began,R,Q)end end end))
h:GiveSignal(aK.InputEnded:Connect(function(Q)
local R=l(Q)
if not R then
return end
for S,T in ac(table.clone(i))do
if T.Value==R then
task.spawn(T._ended)end end end))
h:GiveSignal(aK.WindowFocusReleased:Connect(function()
for Q,R in ac(table.clone(i))do
task.spawn(R._ended)end end))end
z:Mount(function()
O(u())end)
if v and B.SyncToggleState then
v._synced=true end
ak(i,B)
h:UpdateKeybindFrame()
if w then
h.Options[w]=B end
return B end end
local cu
do
local i=232
local j=i-24
local k=143
local l=16
local m=13
function cu()
local n={}
for o=0,6 do
ak(n,aJ(o/6,Color3.fromHSV(o/6,1,1)))end
return ColorSequence.new(n)end
local function n(o)
local p=b0(o,14,4,6)
p.Size,p.Position=c(8,14),ah(0,.5)
return p end
local function o(p,q,r,s,t)
local u=a("UIScale",{Scale=1},q)
ce(p,function(v,w)
ad(u,aa.Enter,{Scale=1.2})
return r()end,s,function()
ad(u,aa.Leave,{Scale=1})end,t)end
bL.ColorPicker=function(p,q,r,s,t)
t=t or{}
local u=p.W
local v=p:Control{Type="ColorPicker",Value=t.Default or as(1,1,1),Transparency=t.Transparency,Title=t.Title or(r and r.Text)or tostring(s),Callback=t.Callback,Changed=nil}
local w,x,y=v.Value:ToHSV()
local z,A,B
p:Mount(function()
z=a("TextButton",{Name="ColorOrb",BackgroundTransparency=1,Size=c(22,22),LayoutOrder=600,ZIndex=4},q())
A=a("Frame",{AnchorPoint=ab(.5,.5),Position=ah(.5,.5),Size=c(20,20),BackgroundColor3=v.Value,ZIndex=4},z)
an(A,6)
g(a("UIStroke",{Thickness=1.5,Transparency=.35},A),{Color="Rim"})
a("UIGradient",{Rotation=90,Color=ColorSequence.new(as(1,1,1),Color3.fromRGB(214,214,222))},A)
local C=a("UIScale",{Scale=1},A)
z.MouseEnter:Connect(function()
ad(C,aa.Enter,{Scale=1.12})end)
z.MouseLeave:Connect(function()
ad(C,aa.Leave,{Scale=1})end)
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
h:SafeCallback(v.Callback,v.Value)
h:SafeCallback(v.Changed,v.Value)
if h._changed then
h._changed()end end
function B()
p.Host:Build()
u:ClosePopup()
local F=v.Transparency~=nil
local G=12+18+8+k+12+l+(F and l+8 or 0)+12+30+12
local H=a("Frame",{Name="ColorPanel",Size=c(i,0),ClipsDescendants=true},nil)
bq(H,12,30)
u:PlacePopup(H,z,8,G)
g(aq(H,{Text=v.Title,TextSize=13,Position=c(12,10),Size=d(1,-42,0,18),ZIndex=2}),{TextColor3="TextPrimary"})
c6(H,u)
local I=38
local J=a("Frame",{Position=c(12,I),Size=c(j,k),ZIndex=2},H)
an(J,8)
local K=a("Frame",{Size=ah(1,1),BackgroundColor3=as(1,1,1),ZIndex=3},J)
an(K,8)
a("UIGradient",{Transparency=NumberSequence.new(0,1)},K)
local L=a("Frame",{Size=ah(1,1),BackgroundColor3=as(0,0,0),ZIndex=4},J)
an(L,8)
a("UIGradient",{Rotation=90,Transparency=NumberSequence.new(1,0)},L)
b.Cells(J,16,11,5,8)
local M=b0(J,m*2,9,6)
an(a("Frame",{Name="Color",Position=c(3,3),Size=d(1,-6,1,-6),ZIndex=6},M),6)
I+=k+12
local N=a("Frame",{Position=c(12,I),Size=c(j,l),BackgroundColor3=as(1,1,1),ZIndex=2},H)
an(N,7)
a("UIGradient",{Color=cu()},N)
b.Cells(N,26,2,3,7)
local O=n(N)
I+=l+8
local P,Q
if F then
local R=a("Frame",{Position=c(12,I),Size=c(j,l),ZIndex=2},H)
a8(R,7)
local S=a("Frame",{Size=ah(1,1),BackgroundColor3=as(1,1,1),ZIndex=3},R)
an(S,7)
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
an(R,8)
g(a("UIStroke",{Transparency=.4},R),{Color="Rim"})
local S=a("Frame",{Position=c(50,I),Size=c(j-38,30),ZIndex=2},H)
a8(S,8)
local T=g(a("TextBox",{BackgroundTransparency=1,Position=c(10,0),Size=d(1,-20,1,0),FontFace=bO,TextSize=13,TextXAlignment=ap.Left,ClearTextOnFocus=false,ZIndex=3},S),{TextColor3="TextPrimary"})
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
local U=aa.Pour(u,H,z,i,G,true)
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
h.Options[s]=v end
return v end end
local aV,bv,ba,bb
do
local i=aZ*b2+26
local j=4
local k=1.2
local l={success={"check","Accent","Success"},warning={"triangle-alert","Warning","Warning"},error={"circle-x","Danger","Error"},info={"info","Accent"}}
ba,bb={},{}
local function m()
if aV and aV.Parent then
return aV end
local n=h.ScreenGui
if not n then
if bv and bv.Parent then
n=bv else
n=a("ScreenGui",{Name="FishyUINotifications",ResetOnSpawn=false,IgnoreGuiInset=true,DisplayOrder=1001},nil)
cf(n)
bv=n end end
aV=a("Frame",{Name="Notifications",BackgroundTransparency=1,ZIndex=300},n)
a("UIListLayout",{Padding=ar(0,8),SortOrder=Enum.SortOrder.LayoutOrder},aV)
return aV end
local function n()
local o=h.IsMobile and h.Window and h.Window._W
if not(o and o.Shape=="side"and o.Holder.Visible and not o.Customizing)then
return nil end
local p,q=o.Holder.AbsolutePosition.X+o.Holder.AbsoluteSize.X,o.Holder.AbsolutePosition.Y-h.ScreenGui.AbsolutePosition.Y
return p>i+120 and p<h.ScreenGui.AbsolutePosition.X+aY().X+40 and q<aY().Y/2 and o or nil end
local function o()
local p=h.IsMobile and h.Window and h.Window._W
if not(p and p.Holder.Visible)then
return j end
return p.Shape=="side"and not p.Customizing and 1 or 2 end
local function p(q)
local r=n()
if r then
local s=r.Holder.AbsolutePosition-h.ScreenGui.AbsolutePosition
q.AnchorPoint,q.Size=ab(1,0),d(0,i,1,-8)
q.Position=c(s.X+r.Holder.AbsoluteSize.X-e.HeaderReserve*r.Scale.Scale-4,s.Y+5)
q.UIListLayout.VerticalAlignment=Enum.VerticalAlignment.Top
return.5,true end
local s=if h.NotifySide=="Left"then 0 else 1
local t=not h.IsMobile
if not t then
s=.5 end
local u=h.Window and h.Window._W
local v=if t and u and u.PillBeside(s==0 and aR or a2,330)then 60 else 16
q.AnchorPoint=ab(s,t and 1 or 0)
q.Size=d(0,i,1,t and-32 or-(bm:GetGuiInset().Y+20))
q.Position=d(s,v*(1-2*s),t and 1 or 0,t and-16 or bm:GetGuiInset().Y+4)
q.UIListLayout.VerticalAlignment=t and Enum.VerticalAlignment.Bottom or Enum.VerticalAlignment.Top
return s end
local function q()
local r
for s,t in ac(ba)do
if not t._steps then
r=r or t
if t._lifetime<=60 then
r=t
break end end end
if r and r._hurry then
r._hurry()end end
local function r()
while bb[1]do
local s=0
for t,u in ac(ba)do
if not u._steps then
s+=1 end end
if s>0 and#ba>=o()then
return q()end
table.remove(bb,1)()end end
local s=0
local function t(u,v,w,x)
local y=m()
local z,A=p(y)
local B=z==.5 and c(0,-160)or c((z*2-1)*(i+40),0)
local C=l[tostring(v.Type):lower()]
local D=if C and C[2]~="Accent"then f[C[2]]else bi()
s+=1
local E=a("Frame",{Name="Toast",BackgroundTransparency=1,Size=d(1,0,0,0),LayoutOrder=s},y)
local F=a("TextButton",{Size=d(1,0,0,0),AutomaticSize=aA.Y,Position=B,BackgroundColor3=as(1,1,1),ZIndex=2},E)
an(F,14)
a("UIGradient",{Rotation=90,Color=bZ()},F)
a("UIStroke",{ApplyStrokeMode=Enum.ApplyStrokeMode.Border,Color=f.Rim,Transparency=bD()},F)
bY(F,14,.8,3)
local G=aS(F,v.Icon,nil,19,5)or aS(F,C and C[1],not C and tostring((v.Title or"")~=""and v.Title or v.Description)or nil,19,5)or aS(F,"bell",nil,19,5)
if G then
local H=a("Frame",{Name="Plate",Position=c(13,A and 6 or 13),Size=c(A and 28 or 36,A and 28 or 36),BackgroundColor3=D,BackgroundTransparency=.82,ZIndex=4},F)
an(H,A and 8 or 10)
G.Position,G.ImageColor3,G.Parent=ah(.5,.5),D,H end
local H=a("Frame",{Name="Body",BackgroundTransparency=1,Size=d(1,0,0,A and 44 or 67),AutomaticSize=aA.Y,ZIndex=3},F)
a("UIPadding",{PaddingLeft=ar(0,if not G then 13 elseif A then 50 else 59),PaddingRight=ar(0,13),PaddingTop=ar(0,A and 6 or 15),PaddingBottom=ar(0,A and 10 or 20)},H)
a("UIListLayout",{Padding=ar(0,1),SortOrder=Enum.SortOrder.LayoutOrder,VerticalAlignment=Enum.VerticalAlignment.Center},H)
local I,J
local function K()
local L,M=v.Title and v.Title~="",v.Description and v.Description~=""
if L then
I=I or aq(H,{TextSize=A and 13 or 14,Size=d(1,0,0,A and 15 or 18),TextColor3=f.TextPrimary,LayoutOrder=1,ZIndex=3})
I.Text=tostring(v.Title)end
if M then
J=J or aq(H,{FontFace=ax,TextSize=A and 12 or 13,RichText=true,TextColor3=f.TextSecondary,TextWrapped=true,TextTruncate=Enum.TextTruncate.None,TextYAlignment=Enum.TextYAlignment.Top,Size=d(1,0,0,0),AutomaticSize=aA.Y,LayoutOrder=2,ZIndex=3})
J.Text=tostring(v.Description)end
if I then
I.Visible=L end
if J then
J.Visible=M end end
K()
local L,M=cT(F,D,4)
L.AnchorPoint,L.Position=ab(0,1),d(0,13,1,A and-4 or-9)
local N=false
local O,P=os.clock(),false
local Q,R,S=aZ,af(w/aZ,0,86400),nil
ak(ba,x)
local T,U=tonumber(v.Steps),nil
x._lifetime,x._steps=w,T
local function V()
if not N then
ad(E,aa.Move,{Size=d(1,0,0,F.AbsoluteSize.Y)})end end
x._changed=function()
if N then
return end
K()
task.defer(V)
if T then
local W=if T>0 then af((tonumber(v.Step)or 0)/T,0,1)else 1
M(ag(aZ*W+.5))
if W==1 and not x._done then
x._done=true
S=av(aj(w,4),function()
x:Destroy()end)end end end
function x:Destroy()
if N then
return end
N=true
local W=table.find(ba,x)
if W then
table.remove(ba,W)end
if S then
pcall(task.cancel,S)end
ad(F,aa.Leave,{Position=B})
av(aa.Exit.Time,function()
ad(E,aa.Move,{Size=d(1,0,0,0)})
av(aa.Move.Time,function()
E:Destroy()end)
r()end)end
task.defer(function()
if N then
return end
at(C and C[3]or"Notify")
V()
U=ad(F,aa.Move,{Position=d()})
local function W()
if T or h.Unloaded then
return end
S=av(R,function()
Q-=1
M(ae(0,Q))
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
R=aj(R,ae(.05,k-(os.clock()-O))/Q)
W()end
if#bb>0 then
q()end end)
F.InputBegan:Connect(function(W)
if not aQ(W)or N then
return end
local X,Y=W.Position,ab(math.sign(B.X.Offset),math.sign(B.Y.Offset))
local Z,_=0,false
a1(W,function(aE)
if N then
return end
local bl=aE-X
_=_ or ab(bl.X,bl.Y).Magnitude>e.TapSlop
if not _ then
return end
Z=bl.X*Y.X+bl.Y*Y.Y
if Z<0 then
Z=Z/(1-Z/24)end
if U then
U:Cancel()end
F.Position=c(ag(Z*Y.X+.5),ag(Z*Y.Y+.5))end,function(aE,bl)
if N or bl and not _ then
return end
if not _ or not bl and(Z>90 or Z>8 and aE:Dot(Y)>500)then
return x:Destroy()end
U=ad(F,aa.Move,{Position=d()})end)end)end
function h:Notify(u,v)
if al(u)~="table"then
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
ak(bb,z)
function x:Destroy()
local A=table.find(bb,z)
if A then
table.remove(bb,A)end end
r()
return x end
function h:SetNotifySide(u)
self.NotifySide=u
if aV and aV.Parent then
p(aV)end end end
local b5,cv,aE=420,16,14
local bl=24
local cw
do
local i,j=as(1,1,1),as()
local k,l,m=.88,.85,(bl-1)/bl
local function n(o,p)
if o>=m then
return as(1-p,1-p,1-p)end
local q=af(o/m,0,.9999)
if p<.5 then
return Color3.fromHSV(q,1-k*(1-2*p),1)end
return Color3.fromHSV(q,1,1-l*(2*p-1))end
local function o(p)
local q,r,s=p:ToHSV()
if r<.06 then
return m+.5/bl,1-s end
local t=if s>.97 then(1-(1-r)/k)/2 else.5+(1-s)/l/2
return q*m,af(t,0,1)end
local p=12
local function q(r,s,t)
local u,v=p/r.Size.X.Offset,p/r.Size.Y.Offset
return ah(af(s,u,1-u),af(t,v,1-v))end
function cw(r,s,t,u,v,w,x,y,z)
local A=u/bl
local B=a("Frame",{Name="ColorField",Position=c(s,t),Size=c(u,ag(A*v+.5)),BackgroundColor3=i,ZIndex=w},r)
a("UIGradient",{Color=cu()},B)
local function C(D,E,F,G,H,I,J)
local K=a("Frame",{Name=D,BackgroundColor3=E,Position=F,Size=G,ZIndex=H},B)
a("UIGradient",{Rotation=90,Transparency=I,Color=J},K)
return K end
C("Tint",i,d(),ah(1,.5),w+1,NumberSequence.new(1-k,1),ca)
C("Shade",j,ah(0,.5),ah(1,.5),w+1,NumberSequence.new(1,1-l),ca)
C("Greys",i,ah(m,0),ah(1-m,1),w+2,NumberSequence.new(0),ColorSequence.new(i,j))
b.Cells(B,bl,v,w+3)
B.Active=true
ce(B,function(D,E)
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
for w,x in ac(u:GetChildren())do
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
A,B=ae(A,F.X),ae(B,F.Y)
C,D=aj(C,F.X+G.X),aj(D,F.Y+G.Y)end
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
local A=bR().Keypoints
return z(A[1].Value,A[#A].Value)elseif x=="Popups"then
return z(f.PaneTop,f.PaneBottom)elseif x=="Accent"or x=="Toggles"or x=="Sliders"then
local A=a0().Keypoints
return z(A[1].Value,A[#A].Value)end
return y(f[({Sidebar="Deep",Cards="Deep",Buttons="LensTint",Fields="Field",Tabs="LensTint",Titles="TextPrimary",Text="TextSecondary",Small="TextMuted",Icons="Glyph",Knobs="Knob",Borders="Rim",Edge="EdgeMid",Shadow="Shadow"})[x]])end
local x={[0]="Right",[45]="Down right",[90]="Down",[135]="Down left",[180]="Left",[225]="Up left",[270]="Up",[315]="Up right"}
local y={{Name="Paint",Icon="palette"},{Name="Glass",Icon="sparkles"},{Name="Shape",Icon="hexagon"},{Name="Fonts"},{Name="Looks",Icon="user"}}
local function z()
local A,B,C=f.Accent,b.Luminance(f.TextPrimary)>.4,bR().Keypoints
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
local G=bu(C,"")
if not G then
return nil end
return g(a("ImageLabel",{Name="Glyph",AnchorPoint=ab(.5,.5),BackgroundTransparency=1,Image=a4(),ImageRectOffset=G,ImageRectSize=ab(aL,aL),Size=c(D,D),ZIndex=E},B),{ImageColor3=F})end
function aP.Customize(B)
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
if h.ThemeMorph then
h.ThemeMorph:Disconnect()
h.ThemeMorph=nil end
local _,da=b.Resolve(b.Current)
b.Painted=da
for db,dc in pairs(_)do
f[db]=dc end
by(true,false,Z)
if N then
N()end end
local Z
local function _()
if P then
return end
P=bc.Heartbeat:Connect(function()
P:Disconnect()
P=nil
if T then
return end
Z=Z or cF(F)
Y(Z())end)end
local function da(db)
if db and db==R and Q then
return end
R=db
ak(L,b.Copy(b.Current))
if#L>40 then
table.remove(L,1)end end
local function db()
if P then
P:Disconnect()
P=nil end
if b1()then
ao.Apply()end
Z=nil
Y()
local dc=L[#L]
if dc and b.Encode(dc)==b.Encode(b.Current)then
table.remove(L)
R=nil
return end
b.Current.mine,b.Current.name=true,nil
h.Theme=b.DEFAULT_NAME
cb()
h:UpdateKeybindFrame()
Q={}
local dd=Q
av(.5,function()
if Q~=dd then
return end
Q=nil
b.Save()end)end
local function dc(dd)
R=nil
h:_showLook(dd,.3)
if N then
N(true)end
b.Save()end
local dd=a("Frame",{Name="Customize",AnchorPoint=ab(.5,.5),BackgroundTransparency=1,ZIndex=1},C)
local de=a("UIScale",{Scale=1},dd)
bp(dd,22,"ShadowTransparency",0)
local df=a("Frame",{Name="Body",Size=ah(1,1),Active=true,ClipsDescendants=true,ZIndex=1},dd)
local dg=cg(df,h.CornerRadius,50,true)
local dh=a("Frame",{Name="Sheen",Size=d(1,0,.55,0),BackgroundColor3=i,ZIndex=2},df)
local di=an(dh,h.CornerRadius)
g(a("UIGradient",{Rotation=90},dh),{Transparency=cz})
local dj=setmetatable({Scale=de,Holder=dd,PinControl=false,Found=false},{__index=B})
function dj:ShowTooltip()end
function dj:HideTooltip()end
local function dk(dl,dm,dn,dp,dq,dr,ds,dt)
dt=dt or{}
return g(aq(dl,{Text=dm,TextSize=dn,FontFace=dt.Bold and bn or ax,TextXAlignment=dt.Align or ap.Left,Position=c(dp,dq),Size=c(dr,dt.Height or 18),ZIndex=dt.Z or 8},true),{TextColor3=ds})end
local function dl(dm,dn,dp,dq,dr,ds,dt,du,dv)
dv=dv or{}
local dw=dv.Medium and"Medium"or"Bold"
local dx=g(a("TextButton",{Name="Link",Text=dn,TextSize=dp,BackgroundTransparency=1,TextXAlignment=dv.Align or ap.Left,TextTransparency=.08,Position=c(dq,dr),Size=c(ds,dv.Height or 28),ZIndex=9},dm),{TextColor3=dt,FontFace=function()
return ay[dw]end})
dx.MouseEnter:Connect(function()
ad(dx,aa.Hover,{TextTransparency=0})end)
dx.MouseLeave:Connect(function()
ad(dx,aa.Leave,{TextTransparency=.08})end)
dx.MouseButton1Click:Connect(function()
at"Press"
du()end)
return dx end
local function dm(dn,dp,dq,dr,ds,dt,du)
local dv=g(a("TextButton",{Name=dp,Position=c(dq,dr),Size=c(ds,dt),ZIndex=8},dn),{BackgroundColor3=function()
return b.Button.Color{}end,BackgroundTransparency=function()
return b.Button.Clear{}end})
ao.Corner(dv,10,"ButtonCorner",9)
g(a("UIGradient",{},dv),aX("Buttons",90))
local dw=g(ao.Border(dv,b.Button.Rim{}),{Color="Rim"})
dv.MouseEnter:Connect(function()
ad(dv,aa.Hover,{BackgroundTransparency=b.Button.Clear{}-.08})
ad(dw,aa.Hover,{Transparency=.5})
at"Hover"end)
dv.MouseLeave:Connect(function()
ad(dv,aa.Leave,{BackgroundTransparency=b.Button.Clear{}})
ad(dw,aa.Leave,{Transparency=b.Button.Rim{}})end)
dv.MouseButton1Click:Connect(function()
at"Press"
du()end)
return dv end
local function dn(dp,dq,dr)
local ds=a("Frame",{Name="Card",Position=c(aE,dq),Size=c(X.width-aE*2,dr),ZIndex=3},dp)
b_(ds,e.CardRadius)
return ds end
local function dp(dq,dr,ds,dt)
ds,dt=ds or 14,dt or 12
local du=g(a("Frame",{Name="Mark",AnchorPoint=ab(0,.5),Position=c(ds,dt+11),Size=c(4,13),ZIndex=8},dq),{BackgroundColor3="Accent"})
an(du,2)
return dk(dq,dr,15,ds+12,dt,150,"TextPrimary",{Bold=true,Height=22})end
local dq=a("Frame",{Name="Head",BackgroundTransparency=1,Size=d(1,0,0,0),ZIndex=5},df)
local dr=a("Frame",{Name="Foot",BackgroundTransparency=1,AnchorPoint=ab(0,1),Position=ah(0,1),Size=d(1,0,0,56),ZIndex=5},df)
local ds=a("TextButton",{Name="PaintCover",BackgroundTransparency=1,Size=ah(1,1),Visible=false,ZIndex=4},B.Overlay)
local dt=a("Frame",{Name="PaintRing",BackgroundTransparency=1,Visible=false,ZIndex=6},B.Overlay)
local du=an(dt,12)
local dv=g(a("UIStroke",{Thickness=2,Transparency=1},dt),{Color="TextPrimary"})
local dw,dx=false,0
local function dy()
dw=false
dx+=1
local dz=dx
ad(dv,aa.Exit,{Transparency=1})
av(aa.Exit.Time,function()
if dz==dx then
dt.Visible=false end end)end
local function dz(dA)
S=dA
if not dA or O~=1 then
return dy()end
local dB=dA==D
local dC,dD,dE=4,Vector2.zero,D.AbsoluteSize/E.Scale
if not dB then
local dF,dG,dH,dI=v(dA,B.Main)
if dH<=dF or dI<=dG then
return dy()end
dC=aj(dH-dF,dI-dG)>60*E.Scale and 2 or 5
dD,dE=B:ToLocal(ab(dF,dG)),ab(dH-dF,dI-dG)/E.Scale end
local dF={Position=c(dD.X-dC,dD.Y-dC),Size=c(dE.X+dC*2,dE.Y+dC*2)}
local dG=dA:FindFirstChildOfClass"UICorner"
du.CornerRadius=ar(0,(dB and h.CornerRadius or dG and dG.CornerRadius.Offset or 6)+dC)
if dw then
return ad(dt,aa.Move,dF)end
dw=true
dx+=1
dt.Position,dt.Size,dt.Visible=dF.Position,dF.Size,true
ad(dv,aa.Hover,{Transparency=0})end
local function dA(dB)
if dB=="Window"or dB=="Edge"or dB=="Shadow"or dB=="Borders"then
return D end
local dC,dD
t(B.Main,function(dE,dF)
if dF~=dB or aj(dE.AbsoluteSize.X,dE.AbsoluteSize.Y)<3*E.Scale then
return end
local dG,dH,dI,dJ=v(dE,B.Main)
local dK=ae(0,dI-dG)*ae(0,dJ-dH)
if dK>0 and(not dC or dK>dD)then
dC,dD=dE,dK end end)
return dC end
local dB={}
local function dC(dD,dE,dF,dG,dH,dI,dJ,dK)
local dL=a("Frame",{Name="Segments",Position=c(dE,dF),Size=c(dG,dH),ZIndex=4},dD)
a8(dL,8)
local dM=(dG-6)/#dI
local dN=a("Frame",{Name="Choice",BackgroundTransparency=1,Position=c(3,3),Size=c(dM,dH-6),ZIndex=5},dL)
a3(dN,6,5,false,true)
local dO,dP={},1
for dQ,dR in ac(dI)do
local dS=a("TextButton",{Name="Segment",BackgroundTransparency=1,Position=c(3+(dQ-1)*dM,0),Size=d(0,dM,1,0),ZIndex=8},dL)
dO[dQ]=dk(dS,dR,12,0,0,dM,function()
return dP==dQ and f.TextPrimary or f.TextMuted end,{Align=ap.Center,Height=dH})
if dJ then
g(dO[dQ],{FontFace=function()
return dJ(dQ)end})end
dS.MouseButton1Click:Connect(function()
at"Tab"
dK(dQ)end)end
return dL,function(dQ,dR)
dN.Visible=dQ~=nil
dP=dQ
for dS,dT in ac(dO)do
dT.TextColor3=dP==dS and f.TextPrimary or f.TextMuted end
if not dQ then
return end
local dS={Position=c(3+(dQ-1)*dM,3)}
if dR then
dN.Position=dS.Position else
ad(dN,aa.Move,dS)end end end
dB[1]=function(dD,dE)
local dF=X.width-aE*2
local dG=dF-28
local dH=dE<330
local dI=dH and 34 or 42
local dJ=dI+(dH and 30 or 38)
local dK=dG/bl
local dL,dM,dN=dH and 42 or 46,dH and 8 or 12,dH and 28 or 36
local dO=dL+dM+dN+(dH and 28 or 36)
local dP=af(ag((dE-dJ-8-dO)/dK),4,14)
local dQ=dn(dD,0,ag(dO+dP*dK+.5))
dQ.Active=true
local dR=dp(dQ,"")
local dS={}
local dT=1
local dU=b.PartNamed[H]
local dV=aG()
local function dW()
local dX=b.Current.paint[dU.Key]
return dX and dX.stops or w(dU.Key),dX end
local function dX()
local dY,dZ=dW()
if not dZ then
dZ={stops=dY,angle=dU.Key=="Window"and 90 or(dU.Key=="Accent"or dU.Key=="Toggles"or dU.Key=="Sliders")and 0 or 90}
b.Current.paint[dU.Key]=dZ end
dT=aj(dT,#dZ.stops)
return dZ.stops,dZ end
local function dY(dZ)
local d_=#dW()
if dZ==(d_>1)then
return end
da()
local d0,d1=dX()
if dZ then
local d2=d1.stops[1].color
local d3,d4,d5=d2:ToHSV()
d1.stops=dS[dU.Key]or{{color=d2,position=0},{color=d4<.06 and d2:Lerp(d5>.5 and j or i,.4)or Color3.fromHSV((d3+.11)%1,d4,d5),position=1}}
d1.stops[1].color=d2 else
dS[dU.Key]=d1.stops
d1.stops={{color=d1.stops[dT].color,position=0}}end
dT=1
db()end
local dZ,d_=dC(dQ,14+dG-142,9,142,28,{"Solid","Gradient"},nil,function(dZ)
dY(dZ==2)end)
local d0
local d1,d2={},{}
local d3
local function d4(d5,d6,d7)
local d8=dX()
d8[dT].color=d5
d3={d6,d7}
_()end
d0=cw(dQ,14,dL,dG,dP,4,function(d5,d6,d7)
da()
local d8=d0.AbsoluteSize
for d9,ea in ac(d1)do
local eb,ec=(ea.Position.X.Scale-d6)*d8.X,(ea.Position.Y.Scale-d7)*d8.Y
if d9~=dT and eb*eb+ec*ec<(13*de.Scale)^2 then
dT=d9
N()
return end end
at"Press"
d4(d5,d6,d7)end,d4,function()
d3=nil
db()end)
local d5=dL+ag(dP*dK+.5)+dM
local d6=a("Frame",{Name="Ramp",Position=c(14,d5+(dN-26)/2),Size=c(dG-dN-14,26),BackgroundColor3=i,Active=true,ZIndex=4},dQ)
an(d6,9)
local d7=a("UIGradient",{},d6)
b.Hairline(d6)
local d8=a("TextButton",{Name="Direction",Position=c(14+dG-dN,d5),Size=c(dN,dN),BackgroundColor3=i,ZIndex=4},dQ)
an(d8,11)
local d9=a("UIGradient",{},d8)
b.Hairline(d8)
local ea=a("Frame",{Name="Arrow",BackgroundTransparency=1,AnchorPoint=ab(.5,.5),Position=ah(.5,.5),Size=c(18,18),ZIndex=5},d8)
local eb={}
for ec,ed in ac{{9,9,16,0},{13.6,6.2,8,45},{13.6,11.8,8,-45}}do
eb[ec]=a("Frame",{AnchorPoint=ab(.5,.5),Position=d(ed[1]/18,0,ed[2]/18,0),Size=c(ed[3],2),Rotation=ed[4],ZIndex=6},ea)end
d8.MouseButton1Click:Connect(function()
da()
local ec,ed=dX()
ed.angle=(ag(ed.angle/45+.5)*45+45)%360
at"Tick"
db()end)
ce(d6,function(ec)
local ed=dW()
if#ed<2 then
return false end
local ee,ef=1,math.huge
for eg,eh in ac(ed)do
if ai(eh.position-ec)<ef then
ee,ef=eg,ai(eh.position-ec)end end
da()
dT=ee
N()
return ef*d6.AbsoluteSize.X<14 and ed[ee].position or nil end,function(ec)
local ed=dX()
local ee=ed[dT]
if ai(ee.position-ec)<.002 then
return end
ee.position=af(ec,0,1)
table.sort(ed,function(ef,eg)
return ef.position<eg.position end)
dT=table.find(ed,ee)
_()end,db)
local ec,ed,ee,ef,eg,eh
local ei=d5+dN+(dH and 1 or 4)
local ej=dG<350
ec=g(a("TextBox",{Name="Hex",BackgroundTransparency=1,ClearTextOnFocus=false,Text="",TextSize=13,TextXAlignment=ap.Left,Position=c(14,ei),Size=c(74,26),ZIndex=9},dQ),{TextColor3="TextPrimary",FontFace=function()
return ay.Bold end})
ec.FocusLost:Connect(function()
if T or not ec.Parent or O~=1 then
return end
local ek=ec.Text:gsub("[#%s]","")
if#ek==3 then
ek=ek:gsub("%x","%0%0")end
if#ek==6 and not ek:find"%X"and ek:lower()~=dW()[dT].color:ToHex()then
da()
dX()[dT].color=Color3.fromHex(ek)
db()end
N()end)
ed=dl(dQ,"Add",13,ej and 88 or 98,ei,34,z,function()
local ek=#dW()
if ek>=b.MAX_STOPS then
return end
if ek==1 then
return dY(true)end
da()
local el=dX()
local em,en=.5,-1
for eo=1,#el-1 do
local ep=el[eo+1].position-el[eo].position
if ep>en then
em,en=(el[eo+1].position+el[eo].position)/2,ep end end
local eo={color=b.Sample(el,em),position=em}
ak(el,eo)
table.sort(el,function(ep,eq)
return ep.position<eq.position end)
dT=table.find(el,eo)
db()end,{Height=26})
ee=dl(dQ,"Flip",13,ej and 122 or 140,ei,34,z,function()
da()
local ek=dX()
for el,em in ac(ek)do
em.position=1-em.position end
table.sort(ek,function(el,em)
return el.position<em.position end)
dT=#ek-dT+1
db()end,{Height=26})
ef=dl(dQ,"Remove",13,ej and 156 or 180,ei,56,z,function()
da()
table.remove(dX(),dT)
dT=1
db()end,{Height=26})
eg=dl(dQ,"Reset",13,dG-138,ei,44,"TextMuted",function()
da()
b.Current.paint[dU.Key],dS[dU.Key]=nil,nil
dT=1
db()end,{Height=26,Align=ap.Right})
eh=dk(dQ,"",12,dG-84,ei,98,"TextMuted",{Align=ap.Right,Height=26})
local ek=dn(dD,dQ.Size.Y.Offset+8,dJ)
local el=dF-14-dI/2
local em=el//(el//56)
local en=14-(em-dI)//2
local eo=a("ScrollingFrame",{Name="Parts",BackgroundTransparency=1,Size=ah(1,1),CanvasSize=c(#b.Parts*em+en*2,0),ScrollBarThickness=0,ScrollingDirection=Enum.ScrollingDirection.X,ZIndex=4},ek)
local ep=g(a("UIStroke",{Thickness=2.5,ApplyStrokeMode=Enum.ApplyStrokeMode.Border}),{Color="Accent"})
local eq,er={},{}
local es,et
local function eu(ev,ew)
dU,H,dT=b.PartNamed[ev],ev,1
dz(ew or dA(ev))
N()
local ex=(dU.Index-1)*em
local ey,ez=eo.CanvasPosition.X,dF-80
if ex<ey or ex>ey+ez then
ad(eo,aa.Move,{CanvasPosition=ab(ae(0,ex-ez/2),0)})end end
for ev,ew in ac(b.Parts)do
local ex=en+(ev-1)*em
local ey=a("TextButton",{Name=ew.Key,BackgroundTransparency=1,Position=c(ex,0),Size=d(0,em,1,0),ZIndex=5},eo)
local ez=g(a("Frame",{Name="Dab",AnchorPoint=ab(.5,0),Position=d(.5,0,0,dH and 7 or 10),Size=c(dI,dI),ZIndex=6},ey),{BackgroundColor3=function()
if ew.Fill then
return i end
local ez=b.Painted[ew.Key]
return ez and ez.Color or w(ew.Key)[1].color end})
if ew.Fill then
g(a("UIGradient",{},ez),{Color=function()
local eA=b.Painted[ew.Key]
return eA and eA.Sequence or b.Sequence(w(ew.Key))end,Rotation=function()
local eA=b.Painted[ew.Key]
return eA and eA.Angle or 0 end})end
an(ez,dI*.3)
local eA=dk(ey,ew.Name,11,0,(dH and 9 or 13)+dI,em,function()
return dU==ew and f.TextPrimary or f.TextMuted end,{Align=ap.Center,Height=16})
ey.MouseButton1Click:Connect(function()
at"Press"
eu(ew.Key)end)
eq[ew]={Dab=ez,Name=eA,Line=b.Hairline(ez)}end
N=function()
local ev,ew=dW()
dT=af(dT,1,#ev)
local ex=#ev>1
local ey=dU.Fill==true
dV(dR,"Text",dU.Name)
dV(dZ,"Visible",ey)
if ey and es~=ex then
d_(ex and 2 or 1,es==nil)
es=ex end
local ez=b.Sequence(ev)
d7.Color,d9.Color=ez,ez
local eA=ew and ew.angle or 90
if not ew and(dU.Key=="Accent"or dU.Key=="Toggles"or dU.Key=="Sliders")then
eA=0 end
dV(d9,"Rotation",eA)
dV(ea,"Rotation",eA)
dV(d8,"Visible",ex)
dV(d6,"Size",c(ex and dG-dN-14 or dG,26))
local eB=b.Luminance(b.Sample(ev,.5))>.45 and j or i
for eC,eD in ac(eb)do
dV(eD,"BackgroundColor3",eB)end
for eC=#d1,#ev+1,-1 do
d1[eC]:Destroy()
d2[eC]:Destroy()
d1[eC],d2[eC],er[eC]=nil,nil,nil end
for eC,eD in ac(ev)do
if not d1[eC]then
d1[eC]=a("Frame",{Name="Knob",AnchorPoint=ab(.5,.5),ZIndex=9},d0)
an(d1[eC],9)
a("UIStroke",{Thickness=3},d1[eC])
d2[eC]=a("Frame",{Name="Stop",AnchorPoint=ab(.5,.5),Size=c(18,18),ZIndex=6},d6)
an(d2[eC],6)
er[eC]=a("UIStroke",{},d2[eC])end
local eE=eC==dT
local eF,eG=o(eD.color)
if eE and d3 then
eF,eG=d3[1],d3[2]end
local eH,eI=d1[eC],d2[eC]
dV(eH,"BackgroundColor3",eD.color)
dV(eI,"BackgroundColor3",eD.color)
dV(er[eC],"Color",b.RingColor(eD.color))
dV(eH:FindFirstChildOfClass"UIStroke","Color",b.RingColor(eD.color))
dV(eH,"Position",q(d0,eF,eG))
dV(eH,"Size",eE and c(30,30)or c(22,22))
dV(eH,"ZIndex",eE and 10 or 9)
dV(eI,"Position",d(eD.position,13*(1-2*eD.position),.5,0))
dV(eI,"ZIndex",eE and 7 or 6)
dV(er[eC],"Thickness",eE and 3 or 1.5)
dV(eI,"Visible",ex)end
if not ec:IsFocused()then
ec.Text="#"..ev[dT].color:ToHex():upper()end
dV(ed,"Visible",ey and#ev<b.MAX_STOPS)
dV(ee,"Visible",ex)
dV(ef,"Visible",#ev>2)
dV(eg,"Visible",ew~=nil)
dV(eg,"Position",c(dG-(ex and not ej and 138 or 30),eg.Position.Y.Offset))
dV(eh,"Text",x[ag(eA+.5)]or"")
dV(eh,"Visible",ex and not ej)
if et~=dU then
et=dU
ep.Parent=eq[dU].Dab
for eC,eD in pairs(eq)do
eD.Line.Enabled=dU~=eC
eD.Name.TextColor3=dU==eC and f.TextPrimary or f.TextMuted end end end
local function ev(ew)
if u(B.MinimizeButton,ew)then
return h:Toggle(false)end
if u(B.CustomizeButton,ew)then
return B.Customizing.Close()end
for ex,ey in ac(F.Tabs)do
if ey~=F.ActiveTab and u(ey.Button,ew)and u(B.Sidebar,ew)then
ey:Show()
av(aa.Move.Time,function()
if not T and O==1 then
dz(dA(dU.Key))end end)
return end end
local ex,ey,ez
t(B.Main,function(eA,eB)
if eB=="Knobs"then
return end
local eC,eD,eE,eF=v(eA,B.Main)
if ew.X<eC or ew.Y<eD or ew.X>eE or ew.Y>eF then
return end
local eG=eA.AbsoluteSize
local eH=eG.X*eG.Y
if not ex or eH<=ez then
ex,ey,ez=eA,eB,eH end end)
at"Press"
eu(ey or"Window",ex or D)end
local ew=ds.InputBegan:Connect(function(ew)
if aQ(ew)then
ev(ew.Position)end end)
ak(U,ew)
ds.Visible=true
N()
task.defer(function()
if not T and O==1 then
dz(dA(dU.Key))end end)
return function()
ew:Disconnect()
ds.Visible=false end end
local function dD(dE)
local dF=co(dj)
dF.Scope,dF.Attach,dF.Schedule=bf,function()end,function()end
table.remove(bU)
local dG=bM(dj,dF)
dG.Frame=dE
return dG end
local function dE(dF,dG,dH)
local dI=a("Frame",{Name="Card",Position=c(aE,0),Size=c(X.width-aE*2,0),AutomaticSize=aA.Y,ZIndex=3},dF)
b_(dI,e.CardRadius)
a("UIPadding",{PaddingTop=ar(0,12),PaddingBottom=ar(0,14),PaddingLeft=ar(0,14),PaddingRight=ar(0,14)},dI)
bk(dI,dH)
local dJ=dD(dI)
local dK=a("Frame",{Name="Title",BackgroundTransparency=1,Size=d(1,0,0,22),LayoutOrder=dJ:NextOrder()},dI)
dp(dK,dG,0,0)
return dJ end
local function dF(dG,dH,dI,dJ,dK)
local dL=af(ag((dI-28-22-#dJ*46-(dK and 30 or 0))/(#dJ+(dK and 1 or 0))),9,16)
local dM=dE(dG,dH,dL)
local dN,dO={},false
for dP,dQ in ac(dJ)do
local dR,dS=dQ[1],b.Settings[dQ[1]]
local dT=b.Setting(dR)or h.CornerRadius
dN[dR]=dM:AddSlider(nil,{Text=dQ[2],Min=dS[1],Max=dS[2],Default=dT,Suffix=dQ[3],Callback=function(dU)
if dO or b.Current.set[dR]==dU then
return end
da(dR)
b.Current.set[dR]=dU
if dQ[4]then
if dR=="WindowCorner"then
F:SetCornerRadius(dU)end
ao.Apply()end
db()end})end
local dP=dK and dK(dM)
dM.Host:Build()
N=function(dQ)
if not dQ then
return end
dO=true
for dR,dS in pairs(dN)do
dS:SetValue(b.Setting(dR)or h.CornerRadius)end
dO=false
if dP then
dP()end end end
local function dG(dH,dI,dJ)
local dK=false
local dL=dH:AddToggle(nil,{Text=dI,Default=not b.Current[dJ],Callback=function(dL)
if dK then
return end
da()
b.Current[dJ]=not dL or nil
db()end})
return function()
dK=true
dL:SetValue(not b.Current[dJ])
dK=false end end
dB[2]=function(dH,dI)
dF(dH,"Glass",dI,{{"Clear","See-through","%"},{"Cards","Card strength","%"},{"Edge","Edge light","%"},{"Shine","Shine","%"},{"Shadow","Shadow","%"},{"Popups","See-through popups","%"}})end
dB[3]=function(dH,dI)
dF(dH,"Shape",dI,{{"WindowCorner","Window corners"," px",true},{"CardCorner","Card corners"," px",true},{"ButtonCorner","Button corners"," px",true},{"SwitchCorner","Switch corners"," px",true},{"SliderHeight","Slider height"," px",true},{"Border","Border width"," px",true}},function(dJ)
return dG(dJ,"Moving pixels","still")end)end
local dH={"Titles","Text","Small"}
dB[4]=function(dI,dJ)
local dK=X.width-aE*2
local dL=dK-28
local dM=true
local dN,dO=4,6
local dP=42
local dQ=math.ceil(#bH/dN)
local dR=dn(dI,0,40+dQ*(dP+dO)+8)
dp(dR,"Font")
local dS,dT={},{}
for dU,dV in ac(bH)do
local dW=(dU-1)%dN
local dX=dW*(dL+dO)//dN
local dY=(dW+1)*(dL+dO)//dN-dO-dX
local dZ=g(a("TextButton",{Name="Face",BackgroundTransparency=.92,Position=c(14+dX,40+(dU-1)//dN*(dP+dO)),Size=c(dY,dP),ZIndex=4},dR),{BackgroundColor3="LensTint"})
ao.Corner(dZ,9,"ButtonCorner",9)
dS[dV.Name]=g(a("UIStroke",{ApplyStrokeMode=Enum.ApplyStrokeMode.Border},dZ),{Color=function()
return h.FontFamily==dV.Name and f.Accent or f.Rim end})
dT[dU]=dk(dZ,"Aa",18,0,3,dY,"TextPrimary",{Align=ap.Center,Height=22})
g(dT[dU],{FontFace=function()
return bI(dV,aj(900,b.Setting"Weight"+200))end})
local d_=dk(dZ,dV.Name,dV.Label or 10,0,25,dY,"TextMuted",{Align=ap.Center,Height=13})
g(d_,{FontFace=function()
return bI(dV,500)end})
dZ.MouseEnter:Connect(function()
ad(dZ,aa.Hover,{BackgroundTransparency=.84})end)
dZ.MouseLeave:Connect(function()
ad(dZ,aa.Leave,{BackgroundTransparency=.92})end)
dZ.MouseButton1Click:Connect(function()
at"Press"
da()
b.Current.font=dV.Name
db()
N(true)end)end
local dU=dn(dI,dR.Size.Y.Offset+8,82)
dk(dU,"Boldness",13,14,12,74,"TextSecondary",{Height=28})
local dV,dW,dX
local function dY()
return b.Fonts[h.FontFamily]end
local function dZ()
local d_=dY()
if dX~=d_.Weights then
dX=d_.Weights
if dV then
dV:Destroy()end
local d0={}
for d1,d2 in ac(d_.Weights)do
d0[d1]=#d_.Weights<=4 and cl[d2]or"Aa"end
dV,dW=dC(dU,90,11,dL-76,30,d0,function(d1)
return bI(d_,d_.Weights[d1])end,function(d1)
da()
b.Current.set.Weight=d_.Weights[d1]
db()
N(true)end)end
local d0,d1=b.Setting"Weight",1
for d2,d3 in ac(d_.Weights)do
if ai(d3-d0)<ai(d_.Weights[d1]-d0)then
d1=d2 end end
dW(d1)end
local function d_()
local d0=dY()
if d0.Learned then
return end
task.spawn(function()
if c9(d0)and dM and not T and dY()==d0 then
dZ()end end)end
dk(dU,"Size",13,14,44,74,"TextSecondary",{Height=28})
local d0,d1=false,b.Settings.TextSize
local d2=dD(a("Frame",{Name="Size",BackgroundTransparency=1,Position=c(28,45),Size=c(dL-14,28),ZIndex=4},dU))
local d3=d2:AddSlider(nil,{Text="",Min=d1[1],Max=d1[2],Default=b.Setting"TextSize",Suffix="%",Compact=true,Callback=function(d3)
if d0 or b.Setting"TextSize"==d3 then
return end
da"TextSize"
b.Current.set.TextSize=d3
ao.Apply()
db()end})
d2.Host:Build()
local d4=dL/bl
local d5=dR.Size.Y.Offset+82+16
local d6=af(ag((dJ-d5-46-38)/d4),3,8)
local d7=dn(dI,d5,ag(46+d6*d4+.5)+38)
dp(d7,"Text color")
local d8=1
local d9={"All","Titles","Text","Small"}
local ea=aj(206,dL-116)
local eb,ec=dC(d7,14+dL-ea,9,ea,28,d9,nil,function(eb)
d8=eb
N(true)end)
local ed,ee,ef
local function eg(eh,ei,ej)
ef={ei,ej}
for ek,el in ac(dH)do
if d8==1 or d8==ek+1 then
b.Current.paint[el]={stops={{color=eh,position=0}},angle=90}end end
_()end
ed=cw(d7,14,46,dL,d6,4,function(eh,ei,ej)
dI.ScrollingEnabled=false
da()
at"Press"
eg(eh,ei,ej)end,eg,function()
dI.ScrollingEnabled=true
ef=nil
db()end)
ee=a("Frame",{Name="Knob",AnchorPoint=ab(.5,.5),Size=c(24,24),ZIndex=9},ed)
an(ee,8)
local eh=a("UIStroke",{Thickness=3},ee)
local ei=46+ag(d6*d4+.5)+4
local ej=dl(d7,"Reset",13,14+dL-102,ei,44,"TextMuted",function()
da()
for ej,ek in ac(dH)do
if d8==1 or d8==ej+1 then
b.Current.paint[ek]=nil end end
db()end,{Height=30,Align=ap.Right})
local ek=dD(a("Frame",{Name="Readable",BackgroundTransparency=1,Position=c(14,ei),Size=c(dL,30),ZIndex=8},d7))
local el=dG(ek,"Keep text readable","raw")
ek.Host:Build()
N=function(em)
if em then
dZ()
d_()
for en,eo in pairs(dS)do
local ep=h.FontFamily==en
eo.Thickness,eo.Transparency=ep and 2 or 1,ep and 0 or.75
eo.Color=ep and f.Accent or f.Rim end
ec(d8)
d0=true
d3:SetValue(b.Setting"TextSize")
d0=false
el()end
local en=dH[d8==1 and 2 or d8-1]
local eo=b.Current.paint[en]
local ep=eo and eo.stops[1].color or w(en)[1].color
local eq,er=o(ep)
if ef then
eq,er=ef[1],ef[2]end
ee.Position,ee.BackgroundColor3=q(ed,eq,er),ep
eh.Color=b.RingColor(ep)
local es=false
for et,eu in ac(dH)do
if(d8==1 or d8==et+1)and b.Current.paint[eu]then
es=true end end
ej.Visible=es end
N(true)
return function()
dM=false end end
dB[5]=function(dI)
local dJ=X.width-aE*2
local dK=ag((dJ-12)/2)
local dL=ag(dK*.52)
local dM={}
local function dN(dO,dP,dQ)
local dR,dS=b.Resolve(dO.look)
local dT=dP==0
local dU=dS.Accent and dS.Accent.Sequence or ColorSequence.new(dR.AccentDeep,dR.Accent)
local dV=c(aE+dP%2*(dK+12),dQ+dP//2*(dL+34))
local dW=a("TextButton",{Name="Look",BackgroundColor3=i,Position=dV,Size=c(dK,dL),ZIndex=4},dI)
ao.Corner(dW,12,"CardCorner",12)
local dX=a("UIGradient",{Rotation=dS.Window and dS.Window.Angle or 115,Color=dS.Window and dS.Window.Sequence or ColorSequence.new{aJ(0,dR.PaneTop),aJ(.5,dR.PaneMid),aJ(1,dR.PaneBottom)}},dW)
if dT then
g(dX,{Color=bR,Rotation=aX("Window",115).Rotation})
g(a("UIStroke",{Thickness=2,ApplyStrokeMode=Enum.ApplyStrokeMode.Border},dW),{Color="Accent"})else
a("UIStroke",{Color=dR.Rim,Transparency=.6,ApplyStrokeMode=Enum.ApplyStrokeMode.Border},dW)end
local function dY(dZ,d_,d0,d1,d2,d3,d4)
local d5=a("Frame",{Position=ah(dZ,d_),Size=ah(d0,d1),BackgroundColor3=dR[d2]or i,BackgroundTransparency=d3,ZIndex=5},dW)
if dT and dR[d2]then
g(d5,{BackgroundColor3=d2})end
if d4 then
an(d5,d4)end
return d5 end
for dZ=0,2 do
dY(.06,.14+dZ*.17,.17,.08,dZ==0 and"LensTint"or"Glyph",dZ==0 and.4 or.7,3)end
local dZ=dY(.29,.1,.65,.8,"Deep",.5,8)
if dT then
g(dZ,{BackgroundColor3=function()
return b.Painted.Cards and b.Painted.Cards.Color or f.Deep end})elseif dS.Cards then
dZ.BackgroundColor3=dS.Cards.Color end
for d_,d0 in ac{{.34,.4},{.8,.1}}do
local d1=a("UIGradient",{Color=dU},dY(d0[1],.24,d0[2],.13,nil,0,4))
if dT then
g(d1,{Color=a0})end end
for d_=0,1 do
dY(.34,.5+d_*.16,.34-d_*.1,.06,"TextPrimary",.35,2)end
local d_=dk(dI,dO.name,13,dV.X.Offset+2,dV.Y.Offset+dL+6,dK-62,"TextPrimary",{Bold=true})
ak(dM,dW)
ak(dM,d_)
if dT then
ak(dM,dk(dI,"In use",12,dV.X.Offset+dK-62,dV.Y.Offset+dL+6,60,z,{Align=ap.Right}))else
dW.MouseButton1Click:Connect(function()
da()
at"Open"
local d0=b.Copy(dO.look)
d0.name,d0.mine=dO.name,true
dc(d0)end)
ak(dM,dl(dI,"Delete",12,dV.X.Offset+dK-62,dV.Y.Offset+dL+2,60,"TextMuted",function()
local d0,d1=b.Find(dO.name)
if d1 then
table.remove(b.Saved,d1)end
b.Relist()
b.Save()
N(true)end,{Medium=true,Align=ap.Right,Height=26}))end end
local dO=dn(dI,0,136)
local dP=dJ-28
local function dQ(dR,dS,dT,dU,dV)
local dW=g(a("TextBox",{Name=dS,BackgroundTransparency=1,ClearTextOnFocus=false,Text="",PlaceholderText=dT,TextSize=13,TextXAlignment=ap.Left,ClipsDescendants=true,Position=c(14,dR),Size=c(dP-112,36),ZIndex=8},dO),{TextColor3="TextPrimary",PlaceholderColor3="TextMuted",FontFace=function()
return ay.Medium end})
local dX
dX=dl(dO,dU,13,14+dP-108,dR,108,z,function()
dV(dW,dX)end,{Align=ap.Right,Height=36})
g(a("Frame",{Position=c(14,dR+37),Size=d(1,-28,0,1),BackgroundTransparency=.85,Visible=dR<80,ZIndex=5},dO),{BackgroundColor3="Rim"})
return dW,dX end
local dR,dS={},{}
local function dT(dU,dV)
dR[dU]=dR[dU]or dU.Text
local dW={}
dS[dU],dU.Text=dW,dV
av(1.6,function()
if dS[dU]==dW and dU.Parent then
dU.Text=dR[dU]end end)end
dQ(10,"NewName","Name this look","Save",function(dU,dV)
local dW=b.Current.paint.Window
local dX=b.CleanName(dU.Text)
if dX==""then
dX=b.FreeName(dW and b.Describe(dW.stops)or"Look")elseif dX==b.DEFAULT_NAME or rawget(aN,dX)then
dX=b.FreeName(dX)end
local dY=b.Find(dX)
if dY then
dY.look=b.Copy(b.Current)elseif#b.Saved>=24 then
return dT(dV,"Full, delete one")else
ak(b.Saved,1,{name=dX,look=b.Copy(b.Current)})end
dU.Text=""
b.Relist()
b.Save()
N(true)
dT(dV,"Saved")end)
dQ(50,"MyCode","Share this look with a code","Copy my code",function(dU,dV)
local dW=b.Encode(b.Current)
local dX=al(setclipboard)=="function"and setclipboard or al(toclipboard)=="function"and toclipboard
if dX and pcall(dX,dW)then
dT(dV,"Copied")else
dU.Text=dW end end)
dQ(90,"Paste","Paste a friend's code here","Use it",function(dU,dV)
local dW=b.Decode(dU.Text)
if not dW then
return dT(dV,"Not a code")end
da()
dU.Text=""
dW.mine=true
dc(dW)
dT(dV,"Done")end)
N=function(dU)
if not dU then
return end
for dV,dW in ac(dM)do
dW:Destroy()end
table.clear(dM)
dN({name="Now",look=b.Current},0,148)
for dV,dW in ac(b.Saved)do
dN(dW,dV,148)end
dI.CanvasSize=c(0,148+math.ceil((#b.Saved+1)/2)*(dL+34)+6)end
N(true)end
local dI,dJ,dK=nil,{},nil
local function dL(dM,dN,dO)
local dP=dM:FindFirstChild("Arrow",true)
for dQ,dR in ac(dP and dP:GetChildren()or{})do
if dO then
ad(dR,dO,{BackgroundTransparency=dN})else
dR.BackgroundTransparency=dN end end end
local function dM(dN,dO,dP)
local dQ=dN[dO]
g(dN,{[dO]=dP})
local dR=dN[dO]
if dQ==dR then
return end
dN[dO]=dQ
ad(dN,aa.Hover,{[dO]=dR})end
function W(dN,dO,dP)
if al(dN)=="string"then
for dQ,dR in ac(y)do
if dR.Name==dN then
dN=dQ end end end
if not y[dN]then
dN=1 end
if dO and b.PartNamed[dO]then
H=dO end
if dN==1 then
B:ClosePopup()end
if dK then
dK()end
dK,N=nil,nil
local dQ=O and dN<O and-1 or 1
local dR=0
if M then
local dS=M
if dP then
dS:Destroy()else
dS.Interactable,dS.ScrollingEnabled=false,false
dR=dS.Position.X.Scale
dL(dS,1,aa.Press)
ad(dS,aa.Move,{Position=d(-dQ,0,0,dS.Position.Y.Offset)})
av(aa.Move.Time,function()
dS:Destroy()end)end end
O,G=dN,dN
dz(nil)
local dS=X.header+X.tabs+8
local dT=X.height-dS-58
M=a("ScrollingFrame",{Name="Page",BackgroundTransparency=1,Position=c(0,dS),Size=d(1,-4,0,dT),CanvasSize=d(),AutomaticCanvasSize=dN~=5 and aA.Y or aA.None,ScrollingDirection=Enum.ScrollingDirection.Y,ScrollingEnabled=dN~=1,ScrollBarThickness=dN~=1 and 3 or 0,ScrollBarImageTransparency=.5,ZIndex=5},df)
g(M,{ScrollBarImageColor3="Glyph"})
dK=dB[dN](M,dT)
if not dP then
M.Position=d(dR+dQ,0,0,dS)
local dU=M
dL(dU,1)
av(aa.Move.Time*.7,function()
if dU.Parent then
dL(dU,0,aa.Hover)end end)
ad(M,aa.Move,{Position=c(0,dS)})end
for dU,dV in ac(dJ)do
local dW=dU==dN
local dX=dW and"TextPrimary"or"TextMuted"
if dV.Icon then
dM(dV.Icon,dV.Icon:IsA"TextLabel"and"TextColor3"or"ImageColor3",dX)end
if dV.Label then
dM(dV.Label,"TextColor3",dX)end end
dI:SetTarget(aE+(dN-1)*dI.length)
if dP then
dI:Snap()end end
local function dN()
dq:ClearAllChildren()
dr:ClearAllChildren()
table.clear(dJ)
local dO=X.kind=="side"
local function dP(dQ,dR)
local dS=dm(dq,"Close",dQ-15,dR-15,30,30,function()
h:CloseCustomize()end)
for dT,dU in ac{45,-45}do
local dV=g(a("Frame",{AnchorPoint=ab(.5,.5),Position=ah(.5,.5),Size=c(13,2),Rotation=dU,ZIndex=9},dS),{BackgroundColor3="TextPrimary"})
an(dV,1)end end
if X.header>0 then
dk(dq,"Customize",20,aE+4,9,240,"TextPrimary",{Bold=true,Height=24})
dk(dq,"Tap any part of your menu to paint it",12,aE+4,33,320,"TextMuted",{Height=16})
dP(X.width-aE-15,30)elseif dO then
dP(X.width-aE-15,27)end
local dQ=X.width-aE*2-(dO and 40 or 0)
local dR=dQ/#y
local dS,dT=X.header+(X.header>0 and 0 or 8),X.tabs-(X.header>0 and 0 or 8)
local dU=a("Frame",{Name="Lens",BackgroundTransparency=1,Position=c(aE,dS),Size=c(dR,dT),ZIndex=5},dq)
local dV=a3(dU,e.TabRadius,5,true,true)
dI=bt(dU,dV,{Axis="X",Width=dR,MaxStretch=26,StretchPerSpeed=.04,Squash=3,PressX=4,PressY=2})
for dW,dX in ac(y)do
local dY=a("TextButton",{Name=dX.Name,BackgroundTransparency=1,Position=c(aE+(dW-1)*dR,dS),Size=c(dR,dT),ZIndex=8},dq)
local dZ={Icon=dX.Icon and A(dY,dX.Icon,19,9,"TextMuted")}
if not dX.Icon then
dZ.Icon=dk(dY,"Aa",16,0,0,40,"TextMuted",{Align=ap.Center,Bold=true,Height=20,Z=9})
dZ.Icon.AnchorPoint=ab(.5,.5)end
if dZ.Icon then
dZ.Icon.Position=d(.5,0,dO and.5 or 0,dO and 0 or 17)end
if not(dO and dZ.Icon)then
dZ.Label=dk(dY,dX.Name,12,0,0,dR,"TextMuted",{Align=ap.Center,Bold=true,Z=9})
dZ.Label.Position=dZ.Icon and c(0,dT-21)or d(0,0,.5,-9)end
dJ[dW]=dZ
dY.MouseButton1Down:Connect(function()
dI:SetPressed(true)end)
dY.MouseButton1Up:Connect(function()
dI:SetPressed(false)end)
dY.MouseLeave:Connect(function()
dI:SetPressed(false)end)
dY.MouseButton1Click:Connect(function()
if O==dW then
return end
at"Tab"
W(dW)end)end
local function dW(dX,dY,dZ,d_)
dk(dm(dr,dX,aE+dY,6,dZ,38,d_),dX,13,0,0,dZ,"TextPrimary",{Bold=true,Align=ap.Center,Height=38,Z=9})end
dW("Undo",0,62,function()
local dX=table.remove(L)
if dX then
dc(dX)end end)
dW("Surprise me",70,110,function()
da()
local dX=b.Copy(b.Current)
dX.name,dX.mine=nil,true
local dY,dZ=math.random(),(math.random()<.5 and-1 or 1)*(.06+math.random()*.14)
local d_=math.random()<.2
local d0,d1=d_ and.12+math.random()*.2 or.55+math.random()*.4,d_ and.97 or.4+math.random()*.6
local d2=(dY+.42+math.random()*.2)%1
dX.paint={Window={angle=45*math.random(0,7),stops={{color=Color3.fromHSV(dY,d0,d1),position=0},{color=Color3.fromHSV((dY+dZ)%1,d0,d1*.92),position=1}}},Accent={angle=0,stops={{color=Color3.fromHSV(d2,d_ and.85 or.62,d_ and.8 or 1),position=0},{color=Color3.fromHSV((d2+.07)%1,d_ and.75 or.5,d_ and.92 or 1),position=1}}}}
dc(dX)end)
local dX=aj(124,X.width-aE*2-188)
local dY=g(a("TextButton",{Name="Done",Text="Done",TextSize=14,BackgroundColor3=i,AnchorPoint=ab(1,0),Position=d(1,-aE,0,6),Size=c(dX,38),ZIndex=8},dr),{FontFace=function()
return ay.Bold end})
dY.Text=""
ao.Corner(dY,10,"ButtonCorner",9)
b.Hairline(dY)
g(a("UIGradient",{},dY),{Color=a0})
dk(dY,"Done",13,0,0,dX,aF,{Bold=true,Align=ap.Center,Height=38,Z=9})
dY.MouseButton1Click:Connect(function()
at"Close"
h:CloseCustomize()end)end
function V(dO)
local dP,dQ=aY(),cH()
local dR,dS=D.Size.X.Offset,D.Size.Y.Offset
local dT=af(dS,560,640)
local dU=aj(dP.X*.96/(dR+cv+b5),dP.Y*e.ViewportFill/ae(dS,dT))
local dV=aj(h.DPIScale,dU)
local dW=aK.TouchEnabled and not aK.KeyboardEnabled
local dX,dY,dZ
if dU>=(dW and.78 or.6)then
local d_=(dP.X-(dR+cv+b5)*dV)/2
dX={kind="wide",width=b5,height=dT,header=60,tabs=50,scale=dV,at=ab(d_+(dR+cv+b5/2)*dV,dP.Y/2)}
dY,dZ=ab(d_+dR*dV/2,dP.Y/2),dV elseif dP.X>dP.Y then
local d_,d0=af(ag(dP.X*.45),300,400),aj(dP.Y-24,560)
local d1,d2=dP.X-d_-36,dP.Y-dQ-12
dX={kind="side",width=d_,height=d0,header=0,tabs=46,scale=1,at=ab(dP.X-12-d_/2,dP.Y/2)}
dZ=aj(d1/dR,d2/dS)
dY=ab(12+d1/2,dQ+d2/2)else
local d_,d0=aj(dP.X-16,460),af(ag(dP.Y*.56),380,520)
local d1=dP.Y-dQ-d0-24
dX={kind="tall",width=d_,height=d0,header=0,tabs=58,scale=1,at=ab(dP.X/2,dP.Y-8-d0/2)}
dZ=aj((dP.X-20)/dR,d1/dS)
dY=ab(dP.X/2,dQ+4+d1/2)end
local d_=not X or X.kind~=dX.kind or X.width~=dX.width or X.height~=dX.height
X=dX
dd.Size=c(dX.width,dX.height)
local d0,d1,d2=c(dY.X,dY.Y),c(dX.at.X,dX.at.Y),dO and aa.Now or aa.Move
if dO then
D.Position,E.Scale,dd.Position,de.Scale=d0,dZ,d1,dX.scale else
dd.Position,de.Scale=d1+(dX.kind=="tall"and c(0,60)or c(60,0)),dX.scale*.94 end
ad(D,d2,{Position=d0})
ad(E,d2,{Scale=dZ})
ad(dd,d2,{Position=d1})
ad(de,d2,{Scale=dX.scale})
if d_ then
dN()
W(O or G,nil,true)end end
B.Customizing={Place=function(dO)
V(dO)
if S then
task.defer(function()
if not T then
dz(S)end end)end end,Show=W,Refresh=function()
if N then
N(true)end end,Corner=function(dO)
dg.Corner.CornerRadius,di.CornerRadius=ar(0,dO),ar(0,dO)
dg.Specular.Size=d(1,-dO*4,0,1)
dg.Edge.SliceScale=ae(dO,1)/e.SliceBaseRadius end,Close=function(dO)
if T then
return end
T=true
B.Customizing,N=nil,function()end
if P then
P:Disconnect()
P=nil
Y()end
if dK then
dK()end
for dP,dQ in ac(U)do
dQ:Disconnect()end
if Q then
Q=nil
b.Save()end
ds:Destroy()
dt:Destroy()
local dP=B:FitScale()
local dQ=B.Phone and B.RestAt or B.KeepInReach(K,dP)
if dO then
B.CustomizeHome=nil
ad(D,aa.Now,{Position=dQ})
ad(E,aa.Now,{Scale=dP})
D.Position,E.Scale=dQ,dP
dd:Destroy()
return end
local dR=ad(D,aa.Move,{Position=dQ})
B.GoingHome=dR
av(aa.Move.Time+.1,function()
if B.Customizing or B.GoingHome~=dR then
return end
B.CustomizeHome=nil
if B:FitScale()~=dP or B.Phone and B.RestAt~=dQ then
F:_rescale()end end)
ad(E,aa.Move,{Scale=dP})
ad(de,aa.Exit,{Scale=de.Scale*.9})
ad(dd,aa.Exit,{Position=dd.Position+(X.kind=="tall"and c(0,X.height+40)or c(X.width+60,0))})
av(aa.Exit.Time,function()
dd:Destroy()end)end}
O=y[I]and I or nil
if al(I)=="string"then
for dO,dP in ac(y)do
if dP.Name==I then
O=dO end end end
if J and b.PartNamed[J]then
H=J end
at"Open"
V(false)
dt.Visible=false
av(aa.Move.Time,function()
if not T and O==1 then
dz(dA(H))end end)end end end
local function da(i,j)
local k=bu("palette","")
if k then
return g(a("ImageLabel",{Name="Glyph",AnchorPoint=ab(.5,.5),Position=ah(.5,.5),Size=c(17,17),BackgroundTransparency=1,Image=a4(),ImageRectOffset=k,ImageRectSize=ab(aL,aL),ZIndex=j},i),{ImageColor3="TextPrimary"})end
for l=-1,1 do
an(g(a("Frame",{AnchorPoint=ab(.5,.5),Position=d(.5,l*6,.5,l==0 and-3 or 2),Size=c(5,5),ZIndex=j},i),{BackgroundColor3=l==0 and"TextPrimary"or"Accent"}),3)end
return nil end
function h:OpenCustomize(i,j)
local k=self.Window and self.Window._W
if k and k.OpenCustomize then
k.OpenCustomize(i,j)end end
function h:CloseCustomize()
local i=self.Window and self.Window._W
if i and i.Customizing then
i.Customizing.Close()end end
cO()
b.Current=b.Load()or b.Current
b.Relist()
function aH:AddPalette(i,j)
j=j or{}
local k,l,m,n=self.W,self:NextOrder(),true,nil
local o=self:Control{Type="Palette",Text=j.Text or"Accent Gradient"}
self:Mount(function()
n=a("Frame",{Name="Palette",BackgroundTransparency=1,Size=d(1,0,0,42),LayoutOrder=l,Visible=m})
g(aq(n,{Name="Label",Text=o.Text,FontFace=ax,TextSize=13,Size=d(1,0,0,18)}),{TextColor3="TextSecondary"})
local p=a("TextButton",{Name="Ramp",AnchorPoint=ab(0,1),Position=d(0,0,1,0),Size=d(1,0,0,20),BackgroundColor3=as(1,1,1),ZIndex=2},n)
ao.Bind(a("UICorner",{},p),b4)
g(a("UIGradient",{},p),{Color=a0})
local q=g(ao.Border(p,.6),{Color="Rim"})
p.MouseEnter:Connect(function()
ad(q,aa.Hover,{Transparency=.25})
at"Hover"end)
p.MouseLeave:Connect(function()
ad(q,aa.Leave,{Transparency=.6})end)
p.MouseButton1Click:Connect(function()
o:Open()end)
cq(k,p,function()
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
local db={Title="",Footer="",Icon=nil,Position=c(6,6),Size=c(760,600),AutoShow=true,Center=true,AlwaysOnTop=false,CornerRadius=14,NotifySide="Right",ShowCustomCursor=true,ToggleKeybind=Enum.KeyCode.RightControl,Brand="Fishy Studios",Theme=nil,ThemeSelect=nil,Blur=false,Bubble=true,Satellites=false,BubbleText=nil}
function h:CreateWindow(i)
i=bV(db,i)
self.CornerRadius=i.CornerRadius
self.NotifySide=i.NotifySide
self.ShowCustomCursor=i.ShowCustomCursor
self.ToggleKeybind=i.ToggleKeybind
cO()
cn()
local j=b.Load()
b.Relist()
if i.Theme and rawget(aN,i.Theme)and not(j and j.mine)then
j={base=i.Theme,paint={},set={},name=i.Theme}
self.Theme=i.Theme end
if j then
b.Current=j
local k,l=b.Resolve(j)
b.Painted=l
for m,n in pairs(k)do
f[m]=n end end
b1()
i.OwnCornerRadius=i.CornerRadius
i.CornerRadius=b.Current.set.WindowCorner or i.CornerRadius
self.CornerRadius=i.CornerRadius
cb()
local k={AlwaysOnTop=i.AlwaysOnTop,Tabs={},ActiveTab=nil,OnTabOrderChanged=nil,OnThemeChanged=nil}
local l={Info=i,Window=k,Found={}}
self.Window=k
local m=cd()
local n=h.IsMobile and aj(m.X,m.Y)<600
l.Phone,l.Shape=n,n and(m.X>m.Y and"side"or"up")or"desk"
if n then
e.SidebarWidth,e.HeaderButton,e.PageHeaderHeight,e.FooterHeight,e.PagePadding=172,36,48,0,10
e.HeaderReserve=e.PagePadding+e.HeaderButtons*e.HeaderButton+8 end
local o=cd()
local p=ab(i.Size.X.Scale*o.X+i.Size.X.Offset,i.Size.Y.Scale*o.Y+i.Size.Y.Offset)
p=ab(ae(p.X,e.MinWindow.X),ae(p.Y,e.MinWindow.Y))
local q=a("ScreenGui",{Name="FishyUI",ResetOnSpawn=false,IgnoreGuiInset=true,ClipToDeviceSafeArea=false,ZIndexBehavior=Enum.ZIndexBehavior.Sibling,DisplayOrder=i.AlwaysOnTop and 1000 or 100},nil)
self.ScreenGui=q
local r=a("Frame",{Name="Window",BackgroundTransparency=1,AnchorPoint=ab(.5,.5),Position=i.Center and ah(.5,.5)or(i.Position+c(p.X/2,p.Y/2)),Size=c(p.X,p.Y),Visible=false,ZIndex=1},q)
local s=a("UIScale",{Scale=1},r)
bp(r,22,"ShadowTransparency",0)
local t=a("Frame",{Name="Main",Size=ah(1,1),ClipsDescendants=true,ZIndex=1},r)
local u=cg(t,i.CornerRadius,50,true)
local v=a("Frame",{Name="Sheen",Size=d(1,0,.55,0),BackgroundColor3=as(1,1,1),ZIndex=2},t)
local w=an(v,i.CornerRadius)
g(a("UIGradient",{Rotation=90},v),{Transparency=cz})
l.ScreenGui,l.Holder,l.Scale,l.Main=q,r,s,t
local x=a("Frame",{Name="Overlay",BackgroundTransparency=1,Size=ah(1,1),ZIndex=150},r)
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
a("TextButton",{Name="PopupCatcher",BackgroundTransparency=1,Size=ah(1,1),ZIndex=0},A)end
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
local D=C+aY()/s.Scale
return ae(0,C.X),ae(0,C.Y),aj(r.Size.X.Offset,D.X),aj(r.Size.Y.Offset,D.Y)end
function l:PlacePopup(C,D,E,F,G)
local H=l:ToLocal(D.AbsolutePosition)
local I=D.AbsoluteSize/s.Scale
local J=C.Size.X.Offset
local K,L,M,N=B()
if G and N-ae(L,e.PageHeaderHeight)>=F+16 then
L=ae(L,e.PageHeaderHeight)end
local O=J>=I.X-1 and H.X or(H.X+I.X-J)
local P=e.PagePadding
O=aj(af(O,K+P,ae(K+P,M-J-P)),ae(M-J-P,P))
local Q=H.Y+I.Y+E
if Q+F>N-8 and H.Y-E-F>L+8 then
C.AnchorPoint=ab(0,1)
C.Position=c(O,ae(L+F+8,aj(H.Y-E,N-8)))else
C.AnchorPoint=ab(0,0)
C.Position=c(O,aj(af(Q,L+8,ae(L+8,N-F-8)),ae(N,F+16)-F-8))end
return N-8-Q end
local C,D,E,F
local function G()
C=a("Frame",{Name="Tooltip",Size=c(0,0),AutomaticSize=aA.XY,Visible=false,ZIndex=50},x)
local H=bq(C,8,20)
H.Edge.Position,H.Edge.Size=c(-9,-6),d(1,18,1,12)
H.Specular.Position=d(.5,0,0,-5)
a("UIPadding",{PaddingTop=ar(0,6),PaddingBottom=ar(0,6),PaddingLeft=ar(0,9),PaddingRight=ar(0,9)},C)
D=g(aq(C,{FontFace=ax,TextSize=12,TextWrapped=true,TextTruncate=Enum.TextTruncate.None,AutomaticSize=aA.Y,ZIndex=51}),{TextColor3="TextSecondary"})
E=a("UIScale",{Scale=1},C)
F=cC{{C,"BackgroundTransparency","PopupClear"},{H.Border,"Transparency","BorderTransparency"},{H.Specular,"BackgroundTransparency"},{H.Edge,"ImageTransparency","EdgeTransparency"},{D,"TextTransparency"}}end
local H,I,J=nil,0,0
function l:ShowTooltip(K,L)
H=K
I+=1
local M=I
av(os.clock()-J<.3 and.05 or.35,function()
if M~=I or H~=K or not K.Parent or next(bX)then
return end
if z and not K:IsDescendantOf(z.Frame)then
return end
if not C then
G()end
D.Text=L
local N=aj(240,aC(L,12,Enum.Font.GothamMedium)*1.05+2)
D.Size=c(N,0)
local O=l:ToLocal(K.AbsolutePosition)
local P=K.AbsoluteSize/s.Scale
local Q,R,S=B()
local T=O.Y+P.Y+6
local U=T+12+cc(L,12,N)+8>l:ToLocal(q.AbsolutePosition+aY()).Y
C.AnchorPoint=ab(0,U and 1 or 0)
C.Position=c(af(O.X,Q+8,ae(Q+8,S-N-26)),U and O.Y-6 or T)
if not C.Visible then
E.Scale=.92
F(0)end
C.Visible=true
F(1,aa.Hover)
ad(E,aa.Enter,{Scale=1})end)end
function l:HideTooltip(K)
if K and K~=H then
return end
H=nil
I+=1
if not C or not C.Visible then
return end
local L=I
J=os.clock()
F(0,aa.Exit)
ad(E,aa.Exit,{Scale=.95})
av(aa.Exit.Time,function()
if L==I then
C.Visible=false end end)end
local K=a("Frame",{Name="BrandHeader",BackgroundTransparency=1,Position=c(e.SidebarInset+6,10),Size=d(0,e.SidebarWidth-e.SidebarInset*2,0,e.BrandHeight-14),ZIndex=6},t)
local L=i.Brand~=""
local M=g(aq(K,{Name="Title",Text=i.Title~=""and i.Title or"FishyUI",TextSize=16,AnchorPoint=ab(0,.5),Position=d(0,0,.5,L and-9 or 0),Size=d(1,0,0,20),ZIndex=6}),{TextColor3="TextPrimary"})
if L then
g(aq(K,{Name="Brand",Text=i.Brand,FontFace=ax,TextSize=11,AnchorPoint=ab(0,.5),Position=d(0,0,.5,10),Size=d(1,0,0,14),ZIndex=6}),{TextColor3="TextMuted"})end
local N=e.PageHeaderHeight+2-e.SidebarPad
local O=a("ScrollingFrame",{Name="Sidebar",BackgroundTransparency=1,Position=c(e.SidebarInset-e.SidebarPad,N),CanvasSize=d(),ScrollBarThickness=0,ScrollingDirection=Enum.ScrollingDirection.Y,ZIndex=5},t)
local P=ar(0,e.SidebarPad)
a("UIPadding",{PaddingTop=P,PaddingBottom=P,PaddingLeft=P,PaddingRight=P},O)
local Q=g(a("Frame",{Name="SidePlate",Position=c(8,8),Size=d(0,e.SidebarWidth-8,1,-16),ZIndex=1},t),{BackgroundColor3=cK"Sidebar",BackgroundTransparency=function()
return b.Painted.Sidebar and.2 or 1-f.CardFill*.84 end})
ao.Corner(Q,10,"CardCorner",12)
g(a("UIGradient",{},Q),aX("Sidebar",90))
local R=a("Frame",{Name="Content",BackgroundTransparency=1,Position=c(e.SidebarWidth,0),Size=d(1,-e.SidebarWidth,1,-e.FooterHeight),ClipsDescendants=true,ZIndex=5},t)
local S=a("Frame",{Name="DragLayer",BackgroundTransparency=1,Size=ah(1,1),ZIndex=100},r)
l.Sidebar,l.Content,l.DragLayer=O,R,S
local T=g(aq(t,{Name="Footer",Text=i.Footer,FontFace=ax,TextSize=11,AnchorPoint=ab(0,1),Visible=not n,ZIndex=15}),{TextColor3="TextMuted"})
local function U()
if n then
return end
local V=e.SidebarWidth-e.SidebarInset*2-12
local W=aC(T.Text,11,Enum.Font.GothamMedium)<=V
T.TextXAlignment=W and ap.Left or ap.Center
T.Position=W and d(0,e.SidebarInset+6,1,-14)or d(0,e.SidebarWidth,1,0)
T.Size=W and c(V,18)or d(1,-e.SidebarWidth-30,0,e.FooterHeight)
R.Size=d(1,-e.SidebarWidth,1,W and-15 or-e.FooterHeight)
O.Size=d(0,e.SidebarWidth-8,1,-N-(W and T.Text~=""and e.FooterHeight+6 or 8))end
U()
local V=a("TextButton",{Name="ResizeGrip",BackgroundTransparency=1,AnchorPoint=ab(1,1),Position=d(1,-2,1,-2),Size=c(e.ResizeGrip,e.ResizeGrip),Visible=not n,ZIndex=25},t)
local W={}
for X,Y in ac{{center=ab(9.5,9.5),size=ab(9,1.5),rotation=45},{center=ab(10.75,13),size=ab(5,1.5),rotation=0},{center=ab(13,10.75),size=ab(1.5,5),rotation=0}}do
ak(W,g(a("Frame",{AnchorPoint=ab(.5,.5),Position=c(Y.center.X,Y.center.Y),Size=c(Y.size.X,Y.size.Y),Rotation=Y.rotation,BackgroundTransparency=.35,ZIndex=26},V),{BackgroundColor3="Glyph"}))end
local X,Y
local function Z(_)
for dc,dd in ac(W)do
ad(dd,aa.Hover,{BackgroundColor3=_ and f.Accent or f.Glyph,BackgroundTransparency=_ and 0 or.35})end end
V.MouseEnter:Connect(function()
Z(true)end)
V.MouseLeave:Connect(function()
if not X then
Z(false)end end)
V.InputBegan:Connect(function(_)
if not aQ(_)or l.Customizing then
return end
X=true
Z(true)
local dc,dd,de,df=_.Position,r.Position,r.Size.X.Offset,r.Size.Y.Offset
a1(_,function(dg)
local dh=s.Scale
local di=aY()
local dj=dg-dc
local dk=af(de+dj.X/dh,e.MinWindow.X,ae(e.MinWindow.X,di.X*e.ViewportFill/dh))
local dl=af(df+dj.Y/dh,e.MinWindow.Y,ae(e.MinWindow.Y,di.Y*e.ViewportFill/dh))
r.Size=c(dk,dl)
r.Position=l.KeepInReach(d(dd.X.Scale,dd.X.Offset+(dk-de)*dh/2,dd.Y.Scale,dd.Y.Offset+(dl-df)*dh/2),dh)end,function()
X,Y=false,s.Scale
Z(false)end)end)
local function _(dc)
local dd,de=aY(),r.Size
return(e.HeaderReserve+e.Grip-de.X.Offset)*dc,dd.X-(e.SidebarInset+8+e.Grip)*dc,n and 6 or af(dd.Y-de.Y.Offset*dc,0,cH()),dd.Y-(K.Position.Y.Offset+30)*dc end
local function dc(dd,de)
local df=aY()
return dd.X.Scale*df.X+dd.X.Offset-r.Size.X.Offset*de/2,dd.Y.Scale*df.Y+dd.Y.Offset-r.Size.Y.Offset*de/2 end
function l.KeepInReach(dd,de)
local df,dg=dc(dd,de)
local dh,di,dj,dk=_(de)
return dd+c(ae(dh,aj(df,di))-df,ae(dj,aj(dg,dk))-dg)end
local dd={Whole=true,x=0,y=0,vx=0,vy=0}
local function de(df,dg,dh)
dd.x,dd.y,dd.vx,dd.vy=r.Position.X.Offset,r.Position.Y.Offset,dg.X,dg.Y
dd.to,dd.stiffness,dd.seen=df,dh,r.Position
am.Wake(dd)end
function dd:Step(df)
if r.Position~=self.seen then
return false end
local dg=self.to
self.x,self.vx=am.Solve(self.x,self.vx,dg.X.Offset,self.stiffness,1,df)
self.y,self.vy=am.Solve(self.y,self.vy,dg.Y.Offset,self.stiffness,1,df)
local dh=ai(self.x-dg.X.Offset)+ai(self.y-dg.Y.Offset)>.4 or ai(self.vx)+ai(self.vy)>6
self.seen=dh and d(dg.X.Scale,ag(self.x+.5),dg.Y.Scale,ag(self.y+.5))or dg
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
dj=ab(af(dj.X,-750,750),af(dj.Y,-750,750))
local dn=l.KeepInReach(r.Position+c(dj.X*.08,dj.Y*.08),s.Scale)
dn=d(dn.X.Scale,ag(dn.X.Offset+.5),dn.Y.Scale,ag(dn.Y.Offset+.5))
dg,l.RestAt=dn,dn
de(dn,dj,au.Glide)end
local di
local function dj(dk,dl,dm)
di=dk
a1(dk,function(dn)
if di==dk then
dl(dn)end end,function(dn)
if di==dk then
dm(dn)end end)end
function l:BindDrag(dk)
dk.InputBegan:Connect(function(dl)
if not aQ(dl)or l.Customizing then
return end
if l.GoingHome then
l.GoingHome:Cancel()end
if l.Shape=="up"then
return l.PullSheet(dl)end
dd.seen=nil
local dm,dn=dl.Position,r.Position
local dp,dq=dc(dn,s.Scale)
local dr,ds,dt,du=_(s.Scale)
dt,du=aj(dt,dq)-dq,ae(du,dq)-dq
local dv=false
dj(dl,function(dw)
local dx=dw-dm
dv=dv or dx.Magnitude>2
local dy=af(dx.Y,dt,du)
dy+=math.sign(dx.Y-dy)*df(ai(dx.Y-dy),24)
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
h:Toggle(false)elseif dq~=0 then
de(dn,dr,au.Move)end end)end
function l.Arrange()
if not n then
return end
di,l.AfterPour=nil,nil
local dm=aY()
local dn=dm.Y>dm.X
local dp=dn and"up"or"side"
if l.Shape~=dp then
A()end
l.Shape=dp
if dn then
dk=af((dm.X-12)/322,1,1.25)
local dq,dr=aj(dm.Y*.72,640),l:FitScale()
r.Size=c(ag((dm.X-12)/dr),ag(dq/dr))
r.Position=d(.5,0,1,-ag(dq/2)-4)else
dk=af((dm.X-16)/636,1,1.25)
local dq,dr=aj(dm.X-16,820),dm.Y-12
r.Size=c(ag(dq/dk),ag(dr/dk))
r.Position=l.KeepInReach(dg or ah(.5,.5),l:FitScale())end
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
an(dl,2)end else
local dr=bm.TopbarInset
local ds,dt=(dm.X-r.Size.X.Offset*dk)/2,6
local du=if dr.Min.X>ds+20 then ae(0,(dr.Max.Y-dt)/dk-8)else 0
local dv=e.BrandHeight+2+du
K.Position=c(e.SidebarInset+6,12+du)
O.Position,O.Size=c(8,dv-e.SidebarPad),d(0,e.SidebarWidth-8,1,-dv-8+e.SidebarPad)
O.ScrollingDirection=Enum.ScrollingDirection.Y
Q.Position,Q.Size=c(8,8),d(0,e.SidebarWidth-8,1,-16)
R.Position,R.Size=c(e.SidebarWidth,0),d(1,-e.SidebarWidth,1,0)
dq=ae(0,math.ceil((dr.Min.X-ds)/dk)-e.SidebarWidth-e.PagePadding)end
l.TitleIndent=dq
if dl then
dl.Visible=dn end
for dr,ds in ac{l.MinimizeButton,l.CustomizeButton,l.SearchButton}do
ds.Position=d(1,ds.Position.X.Offset,0,dn and 14 or 6)end
l.HeaderKey.Position=d(1,-10,0,dn and 17 or 9)
if l.ArrangeTabs then
l.ArrangeTabs()end end
local dm=g(a("Frame",{Name="HeaderKey",AnchorPoint=ab(1,0),Position=d(1,-e.PagePadding,0,15),Size=c(e.HeaderButtons*e.HeaderButton,30),BackgroundTransparency=.88,ZIndex=19},t),{BackgroundColor3="LensTint"})
an(dm,10)
g(a("UIStroke",{Transparency=.7},dm),{Color="Rim"})
for dn=1,e.HeaderButtons-1 do
g(a("Frame",{Name="Split",Position=d(dn/e.HeaderButtons,0,0,8),Size=d(0,1,1,-16),BackgroundTransparency=.8,ZIndex=20},dm),{BackgroundColor3="Rim"})end
l.HeaderKey=dm
local dn=cj(t,"Minimize",0)
local dp=g(a("Frame",{Name="Bar",AnchorPoint=ab(.5,.5),Position=ah(.5,.5),Size=c(11,2),ZIndex=21},dn),{BackgroundColor3="TextPrimary"})
an(dp,1)
dn.MouseEnter:Connect(function()
ad(dp,aa.Hover,{Size=c(13,2)})end)
dn.MouseLeave:Connect(function()
ad(dp,aa.Leave,{Size=c(11,2)})end)
dn.MouseButton1Click:Connect(function()
h:Toggle(false)end)
local dq=cj(t,"Customize",1)
da(dq,21)
dq.MouseButton1Click:Connect(function()
h:OpenCustomize()end)
local dr=cj(t,"Search",2)
local ds=aS(dr,"search",nil,15,21)
if ds then
ds.Position=ah(.5,.5)
g(ds,{ImageColor3="TextPrimary"})end
l.MinimizeButton,l.CustomizeButton,l.SearchButton=dn,dq,dr
function l:OnThemeChanged()end
setmetatable(self,{__index=function(dt,du)
if du~="KeybindFrame"or dt.Unloaded then
return nil end
dt.KeybindFrame=aP.KeybindFrame(q)
return rawget(dt,"KeybindFrame")end})
function l:FitScale()
if n then
return dk*aj(h.DPIScale,l.Shape=="up"and 1.25 or 1)end
local dt=aY()
local du=r.Size
return aj(Y or h.DPIScale,ae(.4,aj(dt.X*e.ViewportFill/du.X.Offset,dt.Y*e.ViewportFill/du.Y.Offset)))end
function k:_rescale()
Y=nil
l.Arrange()
if l.GoingHome then
l.GoingHome:Cancel()end
if l.Customizing then
return l.Customizing.Place(true)end
ad(s,aa.Now,{Scale=l:FitScale()})
s.Scale=l:FitScale()
if not n then
r.Position=l.KeepInReach(r.Position,s.Scale)end end
aw.Start()
aP.Tabs(l)
aP.Pill(l)
aP.Search(l,dr)
aP.Dialog(l)
l.Pods={}
l.OpenAttachments=function()end
l.PinControl=function()end
aP.Customize(l)
l.OpenCursors=function()end
bz,bA=nil,nil
cf(q)
k:_rescale()
local function dt()
bz,bA=nil,nil
k:_rescale()
l.OnViewportChanged()end
local du=bw.CurrentCamera
if du then
h:GiveSignal(du:GetPropertyChangedSignal"ViewportSize":Connect(dt))end
h:GiveSignal(q:GetPropertyChangedSignal"AbsoluteSize":Connect(dt))
if n then
h:GiveSignal(bm:GetPropertyChangedSignal"TopbarInset":Connect(dt))end
h:GiveSignal(aK.InputBegan:Connect(function(dv)
if not h.PlayerActed and r.Visible and aQ(dv)then
local dw,dx,dy=dv.Position,r.AbsolutePosition,r.AbsoluteSize
h.PlayerActed=dw.X>=dx.X and dw.Y>=dx.Y and dw.X<=dx.X+dy.X and dw.Y<=dx.Y+dy.Y end
if aK:GetFocusedTextBox()then
return end
if dv.KeyCode==Enum.KeyCode.F and aK:IsKeyDown(Enum.KeyCode.LeftControl)then
l:OpenSearch()end
local dw=c_(h.ToggleKeybind)
if dw and dv.KeyCode==dw and not l.Listening then
h:Toggle()end end))
function k:SetCornerRadius(dv)
h.CornerRadius=dv
u.Corner.CornerRadius=ar(0,dv)
u.Specular.Size=d(1,-dv*4,0,1)
u.Edge.SliceScale=ae(dv,1)/e.SliceBaseRadius
w.CornerRadius=ar(0,dv)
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
h:Toggle(true)end end
if i.AutoShow then
h:Toggle(true)end
return k end
function aP.Tabs(i)
local j,k,l,m,n=i.Window,i.Sidebar,i.Content,i.DragLayer,i.Scale
local o=e.SidebarPad
local p=e.SidebarWidth-8-o*2
local q
local function r(s,t)
local u={}
for v,w in ac(s)do
if w~=t then
ak(u,w)end end
return u end
local function s()
return 1-(1-ci())*.6 end
local t=a("Frame",{Name="Indicator",BackgroundTransparency=1,Size=d(1,0,0,e.TabHeight),Visible=false,ZIndex=6},k)
local u=a3(t,e.TabRadius,6,true)
bs(u,7,28,28).Position=d(0,e.RailX,.5,0)
local v=b.Grain(u,7,78,30,424,aT(0,1,.3,.9,1,.3),{ImageColor3="Accent",ImageTransparency=function()
return b.Faint(.25)end})
if v then
v.AnchorPoint=ab(1,.5)
v.Position=d(1,i.Phone and-6 or-30,.5,0)end
local w=bt(t,u,bS.TabLens)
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
x=g(a("Frame",{AnchorPoint=ab(.5,.5),Position=ah(.5,.5),Size=ah(1,1),BackgroundTransparency=1,ZIndex=5},B),{BackgroundColor3="LensTint"})
an(x,e.TabRadius)
y=g(a("UIStroke",{Transparency=1},x),{Color="Rim"})
z=bt(B,x,bS.Slot)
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
self.at,self.speed=am.Solve(self.at,self.speed,self.to,au.Move,1,G)
self.drawer,self.pace=am.Solve(self.drawer,self.pace,self.drawerTo,au.Move,1,G)
if ai(self.at-self.to)+ai(self.drawer-self.drawerTo)>.3 or ai(self.speed)+ai(self.pace)>6 then
return true end
self.at,self.speed,self.drawer,self.pace=self.to,0,self.drawerTo,0
return false end
local G=aG()
function F:Render()
if q and q.tab==E then
return end
local H=ag(self.at+.5)
if i.Shape=="up"then
return G(E.Entry,"Position",c(H,0))end
G(E.Entry,"Position",d(.5,0,0,H))
local I=ag(self.drawer+.5)
G(E.Drawer,"Size",d(1,0,0,I))
G(E.Entry,"Size",d(1,0,0,e.TabHeight+I))end
function F:Go(H,I,J)
self.to,self.drawerTo=H,I
if J and(self.at~=H or self.drawer~=I)then
return am.Wake(self)end
self.at,self.speed,self.drawer,self.pace=H,0,I,0 end
function F:Fresh()
G=aG()end
return F end
local E=nil
local F
local G=0
local function H(I,J)
local K=i.Holder.Size.X.Offset+k.Size.X.Offset-o*2
local L=#j.Tabs
G=ag(L<=5 and K/ae(1,L)or ae(56,K/5.5))
for M,N in ac(J or j.Tabs)do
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
F=bs(k,5,44,27)end
F.Visible=true
local N={Position=c(ag((M-.5)*G),19)}
if I then
ad(F,aa.Move,N)else
F.Position=N.Position end
if q then
return end
local O={CanvasPosition=ab(af((M-.5)*G-K/2,0,ae(0,L*G-K))*n.Scale,0)}
if I then
ad(k,aa.Move,O)else
k.CanvasPosition=O.CanvasPosition end end
local function I(J,K)
if i.Shape=="up"then
return H(J,K)end
local L=0
for M,N in ac(K or j.Tabs)do
local O,P=N.Mover,B(N)
N.SlotY=L
if O.to~=L or O.drawerTo~=P or not J then
O:Go(L,P,J)
if not J then
O:Render()end end
L+=e.TabHeight+P+e.TabGap end
local M=ae(0,L-e.TabGap)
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
ad(O,aa.Hover,{[P]=Q})end end
N(K.Label,"TextColor3",M and f.TextPrimary or f.TextSecondary)
K.Label.FontFace=M and ay.Bold or ay.Medium
N(K.Mark,K.MarkColor,M and aF()or f.Glyph)
if K.MarkTile then
N(K.MarkTile,"BackgroundTransparency",M and 1 or.9)end
for O,P in ac(K.ChevronParts)do
N(P,K.ChevronColor,M and f.TextSecondary or f.TextMuted)end
N(K.Hover,"BackgroundTransparency",1)end
local function K()
for L,M in ac(j.Tabs)do
J(M)end end
local function L(M)
M.EffectToken+=1
local N=M.EffectToken
M.Fold(true)
M.BuildDrawer()
for O,P in ac(M.Sections)do
local Q=P.Label
Q.TextTransparency=1
Q.Position=c(e.LabelX+8,0)
av(.06+O*.035,function()
if M.EffectToken~=N then
return end
ad(Q,aa.Enter,{TextTransparency=0,Position=c(e.LabelX,0)})end)end
M.BeadBody.BackgroundTransparency=1
av(.14,function()
if M.EffectToken~=N then
return end
ad(M.BeadBody,aa.Enter,{BackgroundTransparency=s()})end)end
local function M(N)
N.EffectToken+=1
N.Fold(false)
if not N.Bead then
return end
ad(N.BeadBody,aa.Exit,{BackgroundTransparency=1})
for O,P in ac(N.Sections)do
ad(P.Label,aa.Exit,{TextTransparency=1,Position=c(e.LabelX,0)})end end
local N={Whole=true,at=0,speed=0,lag=0,lagSpeed=0,strip={}}
local function O(P,Q,R)
local S,T=i.Shape=="up",i.Holder.Size.Y.Offset+l.Size.Y.Offset
if S~=N.flat then
N:Finish()end
N.flat,N.full=S,S and i.Holder.Size.X.Offset or T
local U,V,W=N.strip,nil,false
for X,Y in ac(U)do
if Y.Tab==Q then
V,W=Y.At,true
table.remove(U,X)
break end end
if not V then
local X=R>0 and P or Q
V=R*(S and N.full or aj(T,X and X.Tall or T))end
for X,Y in ac(U)do
Y.At-=V end
if P then
ak(U,{Tab=P,At=-V})end
N.new,N.way,N.at=Q,R,N.at+V
N.lag,N.lagSpeed=W and 0 or 1,0
N:Render()
am.Wake(N)end
function N:Step(P)
self.at,self.speed=am.Solve(self.at,self.speed,0,au.Move,1,P)
self.lag,self.lagSpeed=am.Solve(self.lag,self.lagSpeed,0,au.Glide,1,P)
if ai(self.at)>.4 or self.lag>.01 or ai(self.speed)>8 then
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
local P,Q=ag(self.at+.5),self.way*self.lag
self:Place(self.new,P,ag(Q*14+.5),ag(Q*40+.5))
for R=#self.strip,1,-1 do
local S=self.strip[R]
if ai(P+S.At)>=self.full-1 or self.at==0 then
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
ad(T.Label,aa.Hover,{TextColor3=f.TextMuted})end
Q.Bead:SetTarget(C(R.Index))
if S then
R.Label.TextColor3=f.TextPrimary
Q.Bead:Snap()else
ad(R.Label,aa.Hover,{TextColor3=f.TextPrimary})end end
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
ad(x,T and aa.Enter or aa.Exit,{BackgroundTransparency=T and.94 or 1})
ad(y,T and aa.Enter or aa.Exit,{Transparency=T and.55 or 1})end
local function T(U,V)
local W=0
for X,Y in ac(V)do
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
self.x,self.vx=am.Solve(self.x,self.vx,Z.X,au.Move,1,V)
self.y,self.vy=am.Solve(self.y,self.vy,Z.Y,au.Move,1,V)
if ai(Z.X-self.x)+ai(Z.Y-self.y)>.4 or ai(self.vx)+ai(self.vy)>8 then
return true end
W.releasing()
return false end
self.x,self.y=W.start.X+W.dx,W.start.Y+W.dy
local Z=k.Position
local _=Y and i.Holder.Size.X.Offset+k.Size.X.Offset or i.Holder.Size.Y.Offset+k.Size.Y.Offset
_-=o*2
local dc=(Y and self.x-Z.X.Offset or self.y-Z.Y.Offset)-o
local dd,de=Y and G or e.TabHeight,ae(0,(E or 0)-_)
local df=if dc<16 then dc-16 elseif dc+dd>_-16 then dc+dd-_+16 else 0
local dg=Q()
local dh=af(dg+af(df*12,-520,520)*V,0,de)
local di=df~=0 and ai(dh-dg)>.01
if di then
k.CanvasPosition=(Y and ab(dh,0)or ab(0,dh))*n.Scale end
local dj=Y and ai(W.dy)>90 or not Y and self.x-Z.X.Offset>p*.75
local dk=r(W.first,X)
local dl=dj and W.slot0 or T(dc+dh,dk)
if dl~=W.slot then
W.slot=dl
ak(dk,dl,X)
W.order=dk
I(true,dk)
at"Tick"end
return di end
function U:Render()
if not q then
return end
q.tab.Entry.Position=c(ag(self.x+q.width/2+.5),ag(self.y+.5))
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
for Z,_ in ac(W.Sections)do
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
W.LiftShadow=W.LiftShadow or bp(W.Entry,14,1,8)
ad(W.EntryScale,aa.Enter,{Scale=e.LiftScale})
ad(W.LiftShadow,aa.Enter,{ImageTransparency=.35})
W.LiftRim=W.LiftRim or g(a("UIStroke",{ApplyStrokeMode=Enum.ApplyStrokeMode.Border,Transparency=1},W.Button),{Color="Rim"})
ad(W.LiftRim,aa.Enter,{Transparency=.35})
ad(W.Label,aa.Hover,{TextColor3=f.TextPrimary})
ad(W.Mark,aa.Hover,{[W.MarkColor]=f.Accent})
W.Button.BackgroundColor3=bh(.3)
ad(W.Button,aa.Press,{BackgroundTransparency=.04})
w:SetPressed(false)
k.ScrollingEnabled=false
if not X then
A()
if j.ActiveTab~=W then
S(true)end end
at"Lift"
I(true)
am.Wake(U)end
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
for df,dg in ac(_.order)do
de=de or j.Tabs[df]~=dg end end
j.Tabs=_.order
dc.Entry.Parent,dc.Entry.AnchorPoint=k,i.Shape=="up"and Vector2.zero or ab(.5,0)
dc.Mover:Fresh()
dc.Mover:Go(dc.SlotY,0)
dc.Mover:Render()
ad(dc.EntryScale,aa.Move,{Scale=1})
ad(dc.LiftShadow,aa.Move,{ImageTransparency=1})
ad(dc.Button,aa.Move,{BackgroundTransparency=1}).Completed:Connect(function()
if not(q and q.tab==dc)then
dc.Button.BackgroundColor3=f.LensTint end end)
ad(dc.LiftRim,aa.Move,{Transparency=1})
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
aB.TabOrder[i.Info.Title]=df
bj()end
if X then
return dd()end
if _.releasing then
return end
_.releasing=dd
Y=Y/n.Scale
U.vx,U.vy=af(Y.X,-900,900),af(Y.Y,-900,900)
at"Drop"
am.Wake(U)end
i.EndTabDrag=function()
W(true)end
local X=false
local function Y()
local Z=aB.TabOrder[i.Info.Title]
if X or al(Z)~="table"then
return end
X=true
task.defer(function()
X=false
if not h.Unloaded and not j.OnTabOrderChanged and not j.Ordered then
j:_order(Z)end end)end
function j:AddTab(Z,_,dc)
if al(Z)=="table"then
_,dc,Z=Z.Icon,Z.Description,Z.Name end
local dd=co(i)
dd.Name=Z
local de=setmetatable({Name=Z,Description=dc,Sections={},Open=false,EffectToken=0,SlotY=0,CardOrder=0},dd.Meta)
de.Host=dd
local function df()
return j.ActiveTab==de end
local dg=a("Frame",{Name="Tab_"..Z,AnchorPoint=ab(.5,0),BackgroundTransparency=1,Size=d(1,0,0,e.TabHeight),ZIndex=10},k)
local dh=g(a("TextButton",{Name="Button",BackgroundTransparency=1,Size=d(1,0,0,e.TabHeight),ZIndex=10},dg),{BackgroundColor3="LensTint"})
an(dh,e.TabRadius)
local di=dh
local function dj()
return df()and aF()or f.Glyph end
local dk,dl=cI(_),nil
if not dk then
dl=bu(_,Z)
dk=dl and a4()end
if dk then
de.IconImage=g(a("ImageLabel",{Name="Icon",AnchorPoint=ab(.5,.5),Position=d(0,e.RailX,.5,0),Size=c(e.IconSize+2,e.IconSize+2),BackgroundTransparency=1,Image=dk,ImageRectOffset=dl or Vector2.zero,ImageRectSize=dl and ab(aL,aL)or Vector2.zero,ScaleType=Enum.ScaleType.Fit,ZIndex=11},dh),{ImageColor3=dj})
de.Mark,de.MarkColor=de.IconImage,"ImageColor3"else
de.MarkTile=g(a("Frame",{Name="Icon",AnchorPoint=ab(.5,.5),Position=d(0,e.RailX,.5,0),Size=c(22,22),ZIndex=11},dh),{BackgroundColor3="LensTint",BackgroundTransparency=function()
return df()and 1 or.9 end})
an(de.MarkTile,7)
de.Mark,de.MarkColor=g(aq(de.MarkTile,{Text=b.Initial(Z),TextSize=12,TextXAlignment=ap.Center,TextTruncate=Enum.TextTruncate.None,Size=ah(1,1),ZIndex=12},true),{TextColor3=dj}),"TextColor3"end
de.Label=g(aq(dh,{Name="Label",Text=Z,TextSize=14,Position=c(e.LabelX,0),Size=d(1,-(e.LabelX+28),1,0),ZIndex=11}),{TextColor3=function()
return df()and f.TextPrimary or f.TextSecondary end,FontFace=function()
return df()and ay.Bold or ay.Medium end})
de.Fold,de.Chevron,de.ChevronParts,de.ChevronColor=b3(dh,11,function()
return df()and f.TextSecondary or f.TextMuted end)
de.Chevron.Visible=false
local dm=a("Frame",{Name="Drawer",BackgroundTransparency=1,ClipsDescendants=true,Position=c(0,e.TabHeight),Size=d(1,0,0,0),ZIndex=10},dg)
de.Entry,de.Button,de.Hover,de.Drawer=dg,dh,di,dm
local dn,dp,dq,dr
local ds=0
if i.Phone then
dc=nil end
dd:Mount(function()
dn=a("Frame",{Name="Page_"..Z,BackgroundTransparency=1,Size=ah(1,1),Visible=j.ActiveTab==de,ZIndex=5})
local dt=a("Frame",{Name="Header",BackgroundTransparency=1,Active=true,Size=d(1,0,0,e.PageHeaderHeight),ZIndex=5},dn)
i:BindDrag(dt)
de.PageTitle=g(aq(dt,{Name="Title",Text=Z,TextSize=20,Position=c(e.PagePadding+4,dc and 9 or 0),Size=d(1,-(e.PagePadding+e.HeaderReserve),0,dc and 24 or e.PageHeaderHeight),ZIndex=6}),{TextColor3="TextPrimary"})
if i.Phone then
i.PlaceTitle(de)end
if dc then
g(aq(dt,{Text=dc,FontFace=ax,TextSize=12,Position=c(e.PagePadding+4,33),Size=d(1,-(e.PagePadding+e.HeaderReserve),0,16),ZIndex=6}),{TextColor3="TextMuted"})end
dp=a("ScrollingFrame",{Name="Scroller",BackgroundTransparency=1,Position=c(0,e.PageHeaderHeight),Size=d(1,-4,1,-e.PageHeaderHeight),CanvasSize=d(),AutomaticCanvasSize=aA.Y,ScrollBarThickness=3,ScrollBarImageTransparency=.6,ScrollingDirection=Enum.ScrollingDirection.Y,ZIndex=5},dn)
g(dp,{ScrollBarImageColor3="Glyph"})
a("UIPadding",{PaddingTop=ar(0,2),PaddingBottom=ar(0,i.Phone and e.PagePadding or 2),PaddingLeft=ar(0,e.PagePadding),PaddingRight=ar(0,e.PagePadding-4)},dp)
a("UIListLayout",{Padding=ar(0,e.ColumnGap),SortOrder=Enum.SortOrder.LayoutOrder},dp)
local du=a("Frame",{Name="Columns",BackgroundTransparency=1,Size=d(1,0,0,0),AutomaticSize=aA.Y,LayoutOrder=2},dp)
local function dv(dw)
local dx=a("Frame",{Name=dw,BackgroundTransparency=1,Position=d(dw=="Left"and 0 or.5,dw=="Left"and 0 or e.ColumnGap/2,0,0),Size=d(.5,-e.ColumnGap/2,0,0),AutomaticSize=aA.Y},du)
a("UIListLayout",{Padding=ar(0,e.ColumnGap),SortOrder=Enum.SortOrder.LayoutOrder},dx)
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
for dA,dB in ac(de.Sections)do
local dC=if dB==de.Sections[1]then dz else dB.Box.Card.AbsolutePosition.Y
if(dC-dw)/dx<=48 and dC>=dz then
dy,dz=dB,dC end end
P(de,dy,false)end)end)
dd.Attach=function()
dn.Parent=l end
local function dt(du)
local dv=du.Box.Card.AbsolutePosition.Y-dp.AbsolutePosition.Y+dp.CanvasPosition.Y-2*n.Scale
local dw=ae(0,dp.AbsoluteCanvasSize.Y-dp.AbsoluteSize.Y)
ds=os.clock()+aa.Move.Time+.05
ad(dp,aa.Move,{CanvasPosition=ab(0,af(dv,0,dw))})end
function de:_reveal(du,dv)
if not du or not dp then
return end
local dw,dx=du.AbsolutePosition.Y-dp.AbsolutePosition.Y,dp.AbsoluteSize.Y
local dy=ae(0,dp.AbsoluteCanvasSize.Y-dx)
if dw<0 or dw+du.AbsoluteSize.Y>dx then
ad(dp,aa.Move,{CanvasPosition=ab(0,af(dp.CanvasPosition.Y+dw-dx*.3,0,dy))})end
if not dv then
return end
local dz=a("Frame",{Name="Mark",BackgroundTransparency=1,Position=c(-6,-3),Size=d(1,12,1,6),ZIndex=9},du)
an(dz,8)
local dA=g(a("UIStroke",{Thickness=1.5,Transparency=1},dz),{Color="Accent"})
ad(dA,aa.Enter,{Transparency=.1})
av(1.2,function()
ad(dA,aa.Move,{Transparency=1})end)
av(1.2+aa.Move.Time,function()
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
aD.Release()
if du and du.Host.Built then
du.Tall=e.PageHeaderHeight+du.Scroller.AbsoluteCanvasSize.Y/n.Scale+10 end
dd.Scope.hidden=false
dd:Build()
cY(dd.Scope)
dd:CatchUp()
j.ActiveTab=de
at"Tab"
for dv,dw in ac(j.Tabs)do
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
ad(di,aa.Hover,{BackgroundTransparency=.94})
ad(de.Label,aa.Hover,{TextColor3=f.TextPrimary})end end)
dh.MouseLeave:Connect(function()
if q and q.tab==de then
return end
ad(di,aa.Leave,{BackgroundTransparency=1})
if j.ActiveTab~=de then
ad(de.Label,aa.Leave,{TextColor3=f.TextSecondary})end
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
if not aQ(du)or q then
return end
de.SuppressClick=false
local dv,dw=du.UserInputType==aI.Touch,du.Position
local dx,dy,dz=false,false,nil
local function dA()
if q or dy or h.Unloaded or#j.Tabs<2 then
return end
dx,de.SuppressClick=true,true
V(de)end
if dv then
dz=av(e.DragHold,dA)end
a1(du,function(dB)
local dC=dB-dw
if not dx and not dy and dC.Magnitude>=e.DragSlop then
if dv then
dy=true else
dA()end end
if not dx or not q or q.releasing then
return end
q.dx,q.dy=dC.X/n.Scale,dC.Y/n.Scale
am.Wake(U)end,function(dB,dC)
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
dv.Label=g(aq(dw,{Name="Label",Text=dv.Title,FontFace=ax,TextSize=13,TextTransparency=de.Open and 0 or 1,Position=c(e.LabelX,0),Size=d(1,-(e.LabelX+8),1,0),ZIndex=12}),{TextColor3=function()
return de.ActiveSection==dv and f.TextPrimary or f.TextMuted end})
dw.MouseEnter:Connect(function()
if de.ActiveSection~=dv then
ad(dv.Label,aa.Hover,{TextColor3=f.TextSecondary})end end)
dw.MouseLeave:Connect(function()
if de.ActiveSection~=dv then
ad(dv.Label,aa.Leave,{TextColor3=f.TextMuted})end end)
dw.MouseButton1Click:Connect(function()
P(de,dv,false)
dt(dv)end)end
local function dv()
local dw=a("Frame",{Name="Bead",BackgroundTransparency=1,Position=c(e.LabelX-12,0),Size=d(1,12-e.LabelX,0,e.BeadHeight),ZIndex=11},dm)
local dx=a3(dw,8,11)
g(dx,{BackgroundTransparency=function()
return de.Open and s()or 1 end})
return dw,dx end
function de.BuildDrawer()
if de.Bead then
return end
local dw,dx=dv()
de.BeadBody=dx
de.Bead=bt(dw,de.BeadBody,bS.Bead)
for dy,dz in ac(de.Sections)do
du(dz)end
if de.ActiveSection then
de.Bead:SetTarget(C(de.ActiveSection.Index))
de.Bead:Snap()end end
local function dw(dx,dy)
local dz=#de.Sections+1
local dA={Name=dx,Title=dx,Index=dz,Box=dy}
ak(de.Sections,dA)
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
for dB,dC in ac(de.Sections)do
dC.Label.TextTransparency=0 end end
if i.Shape~="up"then
I(false)end
return dA end
local function dx()
de.CardOrder+=1
return de.CardOrder end
function de:AddLeftGroupbox(dy,dz,dA,dB,dC)
local dD=ct(i,dd,function()
return dq end,dy,dz,dx(),dA,dB,dC)
dw(dy,dD)
return dD end
function de:AddRightGroupbox(dy,dz,dA,dB,dC)
local dD=ct(i,dd,function()
return dr end,dy,dz,dx(),dA,dB,dC)
dw(dy,dD)
return dD end
local function dy(dz,dA)
local dB=cU(i,dd,dz,dx())
local dC=dw(dA or"Tabbox",dB)
local dD=dB.AddTab
function dB:AddTab(dE)
local dF=dD(dB,dE)
if not dA then
local dG={}
for dH,dI in ac(dB.Tabs)do
ak(dG,dI.Name)end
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
return if dz.IsNormal then bi()else f.Warning end
if not dA then
if dC.Visible==false then
return end
local dE=a("Frame",{Name="WarningBox",Size=d(1,0,0,0),AutomaticSize=aA.Y,LayoutOrder=1,Visible=false},dp)
g(b_(dE,e.CardRadius),{Color=dD,Transparency=function()
return.6 end})
local dF=a("Frame",{BackgroundTransparency=1,Size=d(1,0,0,0),AutomaticSize=aA.Y},dE)
a("UIPadding",{PaddingTop=ar(0,11),PaddingBottom=ar(0,12),PaddingLeft=ar(0,52),PaddingRight=ar(0,14)},dF)
bk(dF,2)
local dG=g(a("Frame",{Name="Tile",BackgroundTransparency=.8,Position=c(12,12),Size=c(28,28),ZIndex=3},dE),{BackgroundColor3=dD})
an(dG,8)
dA={Box=dE,Tile=dG}
dA.Title=g(aq(dF,{TextSize=14,Size=d(1,0,0,18),LayoutOrder=1}),{TextColor3="TextPrimary"})
dA.Text=g(aq(dF,{FontFace=ax,TextSize=13,RichText=true,TextWrapped=true,TextTruncate=Enum.TextTruncate.None,TextYAlignment=Enum.TextYAlignment.Top,Size=d(1,0,0,0),AutomaticSize=aA.Y,LayoutOrder=2}),{TextColor3="TextSecondary"})end
local dE=if dC.IsNormal then"info"else"triangle-alert"
if dA.Name~=dE then
dA.Name=dE
if dA.Sign then
dA.Sign:Destroy()end
dA.Sign=aS(dA.Tile,dE,nil,17,4)
if dA.Sign then
dA.Sign.Position=ah(.5,.5)
g(dA.Sign,{ImageColor3=dD})else
dA.Sign=g(aq(dA.Tile,{Text=dC.IsNormal and"i"or"!",TextSize=15,TextXAlignment=ap.Center,Size=ah(1,1),ZIndex=4}),{TextColor3=dD})end
dA.Tile.BackgroundColor3=dD()
dA.Box:FindFirstChildOfClass"UIStroke".Color=dD()end
dA.Box.Visible=dC.Visible~=false
dA.Title.Text=dC.Title or"Notice"
dA.Text.Text=dC.Text or""end
function de:UpdateWarningBox(dC)
local dD=dz~=nil
dz=bV(dz or{},dC)
dz.Visible=(dC or{}).Visible
if dd.Built then
dB(dz)elseif not dD then
dd:Mount(function()
dB(dz)end)end end
function de:SelectSection(dC)
for dD,dE in ac(de.Sections)do
if dE.Name==dC then
dd:Build()
P(de,dE,false)
dt(dE)
return end end end
de.Mover=D(de)
W(true)
ak(j.Tabs,de)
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
Z.Button.Size=_ and ah(1,1)or d(1,0,0,e.TabHeight)
if dc then
dc.Position=_ and d(.5,0,0,19)or d(0,e.RailX,.5,0)end
be[dd],dd.TextSize=nil,_ and 11 or 14
if not _ then
a5(dd)end
dd.TextXAlignment=_ and ap.Center or ap.Left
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
a("UIListLayout",{Padding=ar(0,e.ColumnGap),SortOrder=Enum.SortOrder.LayoutOrder},_)elseif dd and not dc then
dd:Destroy()end
for de,df in ac{"Left","Right"}do
local dg=_[df]
dg.LayoutOrder=de
dg.Size=dc and ah(1,0)or d(.5,-e.ColumnGap/2,0,0)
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
for _,dc in ac(j.Tabs)do
i.DressTab(dc)
dc.Mover:Fresh()
if rawget(dc,"Columns")then
i.ArrangeColumns(dc)end
if rawget(dc,"PageTitle")then
i.PlaceTitle(dc)end end
I(false)end
function j:GetTabOrder()
local Z={}
for _,dc in ac(j.Tabs)do
Z[_]=dc.Name end
return Z end
function j:SetTabOrder(Z)
j.Ordered=true
j:_order(Z)end
function j:_order(Z)
W(true)
local _,dc={},{}
for dd,de in ac(Z)do
for df,dg in ac(j.Tabs)do
if dg.Name==de and not dc[dg]then
ak(_,dg)
dc[dg]=true
break end end end
for dd,de in ac(j.Tabs)do
if not dc[de]then
ak(_,de)end end
j.Tabs=_
I(true)end end
do
local i={Tuck={Length=62,Depth=9,Radius=5,Join=9},Rest={Length=104,Depth=40,Radius=15,Join=13},ListWidth=188,ListHead=44,ListFoot=42,ListRow=34,ListRadius=18,ListJoin=16,FloatHeight=42,Magnet=72,Catch=30,Pull=74,TuckAfter=4}
local j={Tuck={Length=66,Depth=11,Radius=6,Join=10},Rest={Length=110,Depth=44,Radius=16,Join=14},ListWidth=196,ListHead=46,ListFoot=38,ListRow=44,ListRadius=18,ListJoin=16,FloatHeight=46,Magnet=72,Catch=34,Pull=84,TuckAfter=4}
local k,l,m,n=a7,a2,br,aR
local o={"Top","Right","Bottom","Left"}
local p=aq
local q=.35
local r=.15
function aP.Pill(s)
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
local H=bp(G,17,"ShadowTransparency",1)
local I=a("Frame",{Name="Body",BackgroundColor3=as(1,1,1),Size=ah(1,1),ZIndex=2},G)
local J=aG()
local K=an(I,z.Rest.Radius)
g(a("UIGradient",{Rotation=90},I),{Color=bZ})
local L=bY(I,z.Rest.Radius,.8,3)
local M=g(a("UIStroke",{Transparency=bD()},I),{Color="Rim"})
local N={}
for O=1,2 do
N[O]=bF(G,3)
N[O].size=0 end
local O=a("Frame",{Name="Clip",BackgroundTransparency=1,ClipsDescendants=true,Size=ah(1,1),ZIndex=4},G)
local P=a("Frame",{Name="Inner",BackgroundTransparency=1,Size=ah(1,1)},O)
local function Q(R)
local S=a("Frame",{Name="Signal",BackgroundTransparency=1,AnchorPoint=ab(.5,.5),Size=c(11,11),ZIndex=5},R)
local T={}
for U=0,2 do
for V=0,U do
T[#T+1]={Column=U,Frame=a("Frame",{Position=c(U*4,8-V*4),Size=c(3,3),ZIndex=5},S)}end end
local U
local function V(W)
for X,Y in ac(T)do
local Z=Y.Column<(U or 0)
local _,dc=if Z then aw.StrengthColor(U)else f.Glyph,Z and 0 or.65
if W then
ad(Y.Frame,aa.Leave,{BackgroundColor3=_,BackgroundTransparency=dc})else
Y.Frame.BackgroundColor3,Y.Frame.BackgroundTransparency=_,dc end end end
return S,function(W,X)
if W==U and not X then
return end
local Y=U~=nil and not X
U=W
V(Y)end end
local R=a("Frame",{Name="Face",BackgroundTransparency=1,AnchorPoint=ab(.5,.5),Position=ah(.5,.5),Size=ah(1,1),ZIndex=5},P)
local S=bs(R,5,28,28)
local T=g(a("ImageLabel",{Name="Icon",BackgroundTransparency=1,AnchorPoint=ab(.5,.5),Position=ah(.5,.5),Size=c(18,18),ScaleType=Enum.ScaleType.Fit,ZIndex=6},S),{ImageColor3=aF})
local U=g(t(S,{Name="Letter",TextSize=14,Size=ah(1,1),TextXAlignment=ap.Center,ZIndex=6}),{TextColor3=aF})
local V=a("Frame",{Name="Stats",BackgroundTransparency=1,AnchorPoint=ab(.5,.5),Position=ah(.5,.5),Size=ah(1,1),ZIndex=5},R)
local W,X=Q(V)
local Y=g(t(V,{Name="Ping",Text="--",TextSize=13,AnchorPoint=ab(.5,.5),Size=c(36,16),TextXAlignment=ap.Center,TextTruncate=Enum.TextTruncate.None,ZIndex=5}),{TextColor3="TextPrimary"})
local Z=g(t(R,{Name="Label",Text=y,TextSize=14,AnchorPoint=ab(0,.5),Position=d(0,45,.5,0),Size=d(1,-116,0,20),Visible=false,ZIndex=5}),{TextColor3="TextPrimary"})
local _,dc
local function dd()
_=aj(180,math.ceil(aC(y,14,Enum.Font.GothamBold)/aW()*1.06)+4)
dc=45+_+14+11+8+34+8 end
dd()
local de=a("Frame",{Name="Sliver",BackgroundTransparency=1,Position=ah(.5,.5),Visible=false,ZIndex=5},P)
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
dm.Tween=ad(dm.Scale,aa.Press,{Scale=dm.Small})
av(aa.Press.Time,function()
if dn==dm.Token then
dm.Frame.Visible=false end end)else
av(dk and aa.Press.Time or 0,function()
if dn~=dm.Token then
return end
dm.Frame.Visible=true
dm.Tween=ad(dm.Scale,aa.Enter,{Scale=1})end)end end
local di={}
for dj=1,3 do
di[dj]=a("Frame",{AnchorPoint=ab(.5,.5),Size=c(3,3),ZIndex=5},de)
an(di[dj],1)end
local dj=a("TextButton",{Name="Hitbox",BackgroundTransparency=1,ZIndex=6},G)
local dk
local function dl(dm)
local dn=aw.Strength(aw.Ping)
local dp=aw.Ping and tostring(ag(aw.Ping+.5))or"--"
if E.mode=="Tuck"then
if dn~=E.sliverShown or dm then
E.sliverShown=dn
for dq,dr in ac(di)do
dr.BackgroundColor3=if dq<=ae(1,dn)then aw.StrengthColor(dn)else f.Glyph
dr.BackgroundTransparency=dq<=ae(1,dn)and 0 or.6 end end
return end
X(dn,dm)
if Y.Text~=dp then
Y.Text=dp end
if dk and E.mode=="List"then
dk.Refresh(dn,dp,dm)end end
g(de,{BackgroundColor3=function()
task.defer(function()
if not h.Unloaded and G.Visible then
dl(true)end end)
return bi()end})
local dm,dn=ab(1,1),{0,0,0,0}
local function dp()
dm=F.AbsoluteSize
local dq,dr=s.ScreenGui.AbsolutePosition,F.AbsolutePosition
local ds=dr+dm-(dq+s.ScreenGui.AbsoluteSize)
dn={dq.Y-dr.Y-10,ds.X-10,ds.Y-10,dq.X-dr.X-10}
for dt,du in ac(dn)do
dn[dt]=ae(0,du)end end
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
local dw,dx=af(dv.X,0,dm.X),af(dv.Y,0,dm.Y)
local dy={dx,dm.X-dw,dm.Y-dx,dw}
local dz=k
for dA=2,4 do
if dy[dA]<dy[dz]then
dz=dA end end
local dA=({dw,dx,dm.X-dw,dm.Y-dx})[dz]
return dr(dz)+dA,dy[dz],dz end
local function dv(dw,dx)
local dy=ds()
return dw+ag((dx-dw)/dy+.5)*dy end
local function dw(dx)
local dy,dz=dt(dx)
local dA=dq(dy)
local dB=z.Rest.Length/2+z.Rest.Join+12
local dC,dD=dB,dA-dB
if h.IsMobile then
if dy==l then
dD=aj(dD,dA*.56)end
if dy==n then
dC=ae(dC,dA*.44)end
if dy==m then
dC,dD=ae(dC,dA*.36),aj(dD,dA*.64)end end
if dC>dD then
dC,dD=dA/2,dA/2 end
return dx+af(dz,dC,dD)-dz end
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
local dG=af(dF/dA,0,1)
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
local dA=ae(1,#u.Tabs)*z.ListRow
return aj(z.ListHead+dA+z.ListFoot,dm.Y-2*z.ListJoin-16)end
local dA={0,0,0,0}
local dB,dC={0,0,0,0},{0,0,0,0}
local dD,dE,dF=0,0,0
local function dG()
local dH=E.mode
if dH=="Window"then
local dI
dC[1],dC[2],dC[3],dC[4],dI=s.PillWindowRect(F)
dE,dF=h.CornerRadius*dI,0
return end
if not E.docked then
local dI,dJ=dc,z.FloatHeight
if dH=="List"then
dI,dJ=z.ListWidth,dz()end
local dK=af(E.at.X,dI/2+6,ae(dI/2+6,dm.X-dI/2-6))
local dL=af(E.at.Y,dJ/2+6,ae(dJ/2+6,dm.Y-dJ/2-6))
dC[1],dC[2],dC[3],dC[4]=dK-dI/2,dL-dJ/2,dK+dI/2,dL+dJ/2
dE,dF=dH=="List"and z.ListRadius or z.Rest.Radius,0
return end
local dI,dJ=dt(E.s)
if dH=="List"then
local dK=dI%2==1
local dL,dM=dK and z.ListWidth or dz(),dK and dz()or z.ListWidth
local dN=dL/2
local dO=dq(dI)
dJ=af(dJ,dN+z.ListJoin+4,ae(dN+z.ListJoin+4,dO-dN-z.ListJoin-4))
dC[1],dC[2],dC[3],dC[4]=dx(dI,dJ-dN,dJ+dN,dM+dn[dI])
dE,dF=z.ListRadius,z.ListJoin
return end
local dK=dH=="Tuck"and z.Tuck or z.Rest
local dL,dM=dK.Depth,dK.Length
if dH=="Drag"then
dL+=af((E.pull or 0)*.42,0,26)elseif dH=="Rest"then
dL+=(E.near and 4 or 0)-(E.press and 3 or 0)end
dC[1],dC[2],dC[3],dC[4]=dy(E.s,dM,dL)
local dN=aj(dJ,dq(dI)-dJ)
local dO=dH=="Drag"and af(1-dN/(dM*.55),0,1)or 0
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
local dN,dO=self.s-self.sGoal,dH and au.Grip or self.glide or au.Glide
if ai(dN)>.3 or ai(self.sSpeed)>4 then
dJ(function()
self.s,self.sSpeed=am.Solve(self.s,self.sSpeed,self.sGoal,dO,1,dL)end)
dM=true else
self.s,self.sSpeed=self.sGoal,0
dG()end
if self.corner~=dK then
dK=self.corner
self.Layout()end
local dP=self.mode=="Window"
for dQ=1,4 do
local dR=dC[dQ]-dA[dQ]
if ai(dR)>.15 or ai(dB[dQ])>3 then
local dS=if dQ<=2 then dR<0 else dR>0
dA[dQ],dB[dQ]=am.Solve(dA[dQ],dB[dQ],dC[dQ],dS and not dP and au.Quick or au.Move,1,dL)
dM=true else
dA[dQ],dB[dQ]=dC[dQ],0 end end
if ai(dE-dD)>.1 then
dD+=(dE-dD)*(1-math.exp(-18*dL))
dM=true else
dD=dE end
for dQ,dR in ac(N)do
local dS=dR.want or 0
if ai(dS-dR.size)>.2 then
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
dM.want=af(aj(dF+af(dZ*.03,-5,16),d_-dT,dY),0,40)
if dF==0 then
dM.want=0 end
local d0=ag(aj(dM.size,ae(0,dY))+.5)
dM.Place(J,dN,dO,d0,ae(dP,0)-dU,ae(dQ,0)-dV,aj(dR,dm.X)-dU,aj(dS,dm.Y)-dV,dW)end
function E:Render()
local dM,dN,dO,dP=ag(dA[1]+.5),ag(dA[2]+.5),ag(dA[3]+.5),ag(dA[4]+.5)
dO,dP=ae(dO,dM+4),ae(dP,dN+4)
local dQ=self.docked and self.mode~="Window"
local dR={dQ and dN<=1,dQ and dO>=dm.X-1,dQ and dP>=dm.Y-1,dQ and dM<=1}
local dS=ag(aj(dD,(dO-dM)/2,(dP-dN)/2)+.5)
local dT=dS+1
local dU,dV=dR[n]and-dT or dM,dR[k]and-dT or dN
local dW,dX=dR[l]and dm.X+dT or dO,dR[m]and dm.Y+dT or dP
J(G,"Position",c(dU,dV))
J(G,"Size",c(dW-dU,dX-dV))
J(K,"CornerRadius",ar(0,dS))
J(L,"SliceScale",ae(dS,1)/e.SliceBaseRadius)
local dY=af(dS*1.3,12,28)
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
for d3,d4 in ac(N)do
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
local d3=dI and self.mode~="Window"and ai(self.s-self.sGoal)<3 and ai(self.sSpeed)<40
for d4=1,4 do
d3=d3 and ai(dA[d4]-dC[d4])<2 end
if d3 then
local d4=dI
dI=nil
task.defer(d4)end end
local function dM()
am.Wake(E)end
local dN,dO
local function dP(dQ)
if dQ then
pcall(task.cancel,dQ)end end
local dQ={}
local function dR(dS,dT,dU)
if dS.Position==dT then
return end
if dU and G.Visible then
dQ[dS]=ad(dS,aa.Hover,{Position=dT})else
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
for d3,d4 in ac(di)do
J(d4,"Position",d(.5,dY and(d3-2)*7 or 0,.5,dY and 0 or(d3-2)*7))end elseif d_ then
J(Z,"Visible",dW)
b.ShowTab(J,T,U,u.ActiveTab,y)
local d3,d4,d5
local d6=(z.Rest.Depth-z.Rest.Length)/2
if dZ then
d3=ah(.5,.5)elseif dW then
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
local d3=dV and(h.IsMobile and 34 or 6)or 0
J(dj,"Position",c(-d3,-d3))
J(dj,"Size",d(1,d3*2,1,d3*2))
J(dj,"Visible",not dU and dT~="Window")
aw.CountFrames("pill",dU)end
E.Layout=dS
local dT
local function dU()
dP(dN)
dN=av(z.TuckAfter,function()
if not h.Unloaded and E.mode=="Rest"and E.docked and not E.press and not E.near then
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
local d0,d1=cN(dZ,7)
d0.Position=d(1,-22,.5,2)
for d2,d3 in ac(d1)do
g(d3,{BackgroundColor3="TextMuted"})end
local d2=a("ScrollingFrame",{Name="Rows",BackgroundTransparency=1,ScrollBarThickness=0,ScrollingDirection=Enum.ScrollingDirection.Y,Position=c(0,z.ListHead),Size=d(1,0,1,-z.ListHead-z.ListFoot),CanvasSize=d(),ZIndex=6},dY)
local d3=a("Frame",{Name="Foot",BackgroundTransparency=1,AnchorPoint=ab(0,1),Position=d(0,0,1,-4),Size=d(1,0,0,26),ZIndex=6},dY)
g(a("Frame",{Name="Line",Position=c(18,-5),Size=d(1,-36,0,1),BackgroundTransparency=.86,ZIndex=6},d3),{BackgroundColor3="Rim"})
local d4,d5=Q(d3)
d4.Position=d(0,23,.5,0)
local function d6(d7,d8,d9,ea,eb)
return g(t(d3,{TextSize=12,FontFace=eb,AnchorPoint=ab(d8,0),Position=d7,Size=d(0,56,1,0),TextXAlignment=d9,TextTruncate=Enum.TextTruncate.None,ZIndex=7}),{TextColor3=ea})end
local d7=d6(c(35,0),0,ap.Left,"TextPrimary",bn)
local d8=d6(d(.5,14,0,0),.5,ap.Center,"TextSecondary",ax)
local d9=d6(d(1,-18,0,0),1,ap.Right,"TextSecondary",ax)
local ea={Frame=dY,Title=d_}
function ea.Refresh(eb,ec,ed)
d5(eb,ed)
local ee=aw.Clock(os.clock()-aw.SessionStart):gsub("^00:","")
for ef,eg in pairs{[d7]=ec.." ms",[d8]=(aw.Fps>0 and aw.Fps or"--").." fps",[d9]=ee}do
if ef.Text~=eg then
ef.Text=eg end end end
local eb={}
function ea.Fill()
for ec,ed in ac(u.Tabs)do
local ee=eb[ed]
if not ee then
ee={}
ee.Button=a("TextButton",{Name="Tab_"..ed.Name,BackgroundTransparency=1,Size=d(1,0,0,z.ListRow),ZIndex=6},d2)
ee.Plate=g(a("Frame",{Position=c(9,1),Size=d(1,-18,1,-2),BackgroundTransparency=1,ZIndex=6},ee.Button),{BackgroundColor3="LensTint"})
an(ee.Plate,9)
ee.Tile=bs(ee.Button,6,24,24,7)
ee.Tile.Position=d(0,27,.5,0)
ee.Open=a3(ee.Plate,9,6,true)
local ef=function()
return u.ActiveTab==ed and aF()or f.TextSecondary end
if ed.IconImage then
ee.Glyph=g(a("ImageLabel",{AnchorPoint=ab(.5,.5),Position=d(0,27,.5,0),Size=c(17,17),BackgroundTransparency=1,Image=ed.IconImage.Image,ImageRectOffset=ed.IconImage.ImageRectOffset,ImageRectSize=ed.IconImage.ImageRectSize,ScaleType=Enum.ScaleType.Fit,ZIndex=7},ee.Button),{ImageColor3=ef})else
ee.Mark=g(a("Frame",{AnchorPoint=ab(.5,.5),Position=d(0,27,.5,0),Size=c(22,22),BackgroundTransparency=.9,ZIndex=6},ee.Button),{BackgroundColor3="LensTint"})
an(ee.Mark,7)
ee.Glyph=g(t(ee.Button,{Text=b.Initial(ed.Name),TextSize=12,AnchorPoint=ab(.5,.5),Position=d(0,27,.5,0),Size=c(20,20),TextXAlignment=ap.Center,ZIndex=7}),{TextColor3=ef})end
ee.Label=g(t(ee.Button,{Text=ed.Name,FontFace=ax,TextSize=h.IsMobile and 15 or 13,Position=c(47,0),Size=d(1,-63,1,0),ZIndex=7}),{FontFace=function()
return u.ActiveTab==ed and ay.Bold or ay.Medium end,TextColor3=function()
return u.ActiveTab==ed and f.TextPrimary or f.TextSecondary end})
function ee.Light(eg)
if eg then
at"Hover"end
if u.ActiveTab==ed then
return end
ad(ee.Plate,eg and aa.Hover or aa.Leave,{BackgroundTransparency=eg and.92 or 1})end
ee.Button.MouseEnter:Connect(function()
if not dH then
ee.Light(true)end end)
ee.Button.MouseLeave:Connect(function()
if not dH then
ee.Light(false)end end)
function ee.Pick()
ed:Show()
h:Toggle(true)end
ee.Button.MouseButton1Click:Connect(ee.Pick)
eb[ed]=ee end
local ef=u.ActiveTab==ed
ee.Button.Position=c(0,(ec-1)*z.ListRow)
ee.Plate.BackgroundTransparency=1
ee.Open.Visible,ee.Tile.Visible=ef,ef
if ee.Mark then
ee.Mark.Visible=not ef end
ee.Label.FontFace=ef and ay.Bold or ay.Medium
ee.Label.TextColor3=ef and f.TextPrimary or f.TextSecondary
ee.Glyph[ed.IconImage and"ImageColor3"or"TextColor3"]=ef and aF()or f.TextSecondary end
d2.CanvasSize=c(0,#u.Tabs*z.ListRow)
d2.CanvasPosition=ab(0,ae(0,(table.find(u.Tabs,u.ActiveTab)or 1)-3)*z.ListRow)end
dZ.InputBegan:Connect(function(ec)
dV(ec)end)
d3.InputBegan:Connect(function(ec)
dV(ec)end)
dZ.MouseButton1Click:Connect(function()
if not E.carried then
h:Toggle(true)end end)
local ec
function ea.Point(ed)
local ee=ed+F.AbsolutePosition-d2.AbsolutePosition
local ef=ee.X>0 and ee.Y>0 and ee.X<d2.AbsoluteSize.X and ee.Y<d2.AbsoluteSize.Y
local eg=ef and u.Tabs[ag((ee.Y+d2.CanvasPosition.Y)/z.ListRow)+1]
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
ed=ee and aK.InputBegan:Connect(function(ef)
if not aQ(ef)and ef.UserInputType~=aI.MouseButton2 or dH or E.mode~="List"then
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
dZ.Position=ah(dZ.AnchorPoint.X,dZ.AnchorPoint.Y)
dP(dN)
E.near,dI=false,nil
at"Open"
dT"List"
task.defer(function()
if E.mode=="List"then
dk.Watch(true)end end)end
local function dY()
return ab((dA[1]+dA[3])/2,(dA[2]+dA[4])/2)end
local function dZ()
local d_,d0=dt(E.sGoal)
aB.Pill=if E.docked then string.format("%s:%.4f",o[d_],d0/dq(d_))else string.format("Float:%.4f:%.4f",E.at.X/dm.X,E.at.Y/dm.Y)
bj()end
local d_={ab(1,0),ab(0,1),ab(-1,0),ab(0,-1)}
local function d0(d1,d2)
E.docked,E.pull,E.sSpeed=d1,0,0
if d1 then
E.s,E.sGoal=d2,d2 end
at(d1 and"Drop"or"Lift")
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
E.pull=ae(0,d4-z.Rest.Depth/2)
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
local d5=dw(E.s+af(d4*r,-520,520))
local d6=d5-E.s
E.glide=au.Glide
E.sSpeed,E.sGoal=0,d5
if d6*d4>0 then
local d7=af(ai(d4/d6),1/r,math.sqrt(au.Move))
E.glide,E.sSpeed=d7*d7,af(d4,-ai(d7*d6),ai(d7*d6))end
at"Drop"else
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
d0(true,dw(dr(d6)+af(d7,1,dq(d6)-1)))end end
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
if d3.UserInputType==aI.MouseButton2 and not d4 then
return E.OpenList()end
if not aQ(d3)then
return end
local d5=d3.UserInputType==aI.Touch
local d6=dW(d3.Position)
dH={moved=false}
local d7=dH
E.press,E.carried=dH,false
E.sGoal,E.sSpeed=E.s,0
dM()
dP(dO)
if not d4 then
dO=av(q,function()
if dH~=d7 or d7.moved or h.Unloaded then
return end
E.OpenList()
d7.list=E.mode=="List"end)end
a1(d3,function(d8)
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
if h.Unloaded or E.mode=="Window"or E.mode=="Hidden"then
return end
dM()
if d7.list and not d9 then
dk.LetGo()end
if d7.moved and not d7.list then
d2(d8)elseif not(d9 or d4 or d7.list)then
h:Toggle(true)elseif E.mode=="Drag"then
d2(Vector2.zero)end end)end
dj.InputBegan:Connect(dV)
dj.MouseEnter:Connect(function()
if aK:GetLastInputType()==aI.Touch then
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
aw.OnTick(function()
if G.Visible and E.mode~="Window"and E.mode~="Drag"then
dl()end end)
local d3={}
local function d4(d5,d6)
for d7,d8 in ac(d3)do
d8:Cancel()end
table.clear(d3)
for d7,d8 in ac{{I,"BackgroundTransparency",0},{M,"Transparency",bD()},{L,"ImageTransparency",.8},{H,"ImageTransparency",f.ShadowTransparency}}do
local d9=1-(1-d8[3])*d5
if d6 then
ak(d3,ad(d8[1],d6,{[d8[2]]=d9}))else
d8[1][d8[2]]=d9 end end end
local function d5()
dG()
for d6=1,4 do
dA[d6],dB[d6]=dC[d6],0 end
dD=dE
E:Render()end
local function d6()
dp()
local d7,d8,d9=tostring(aB.Pill):match"^(%a+):([%d%.]+):?([%d%.]*)$"
d8,d9=tonumber(d8),tonumber(d9)
if d7=="Float"and d8 and d9 then
E.docked,E.at=false,ab(af(d8,0,1)*dm.X,af(d9,0,1)*dm.Y)
E.s=dr(l)+dm.Y/2 else
local ea=table.find(o,d7)or l
local eb=table.find(o,d7)and d8 or(h.IsMobile and.38 or.46)
E.docked=true
E.s=dw(dr(ea)+af(eb,.01,.99)*dq(ea))end
E.sGoal,E.sSpeed=E.s,0 end
function E:Cling(d7,d8)
dp()
local d9=d7==l and d8 or dm.Y-d8
self.docked=true
self.s=dw(dr(d7)+af(d9,1,dm.Y-1))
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
d4(1,aa.Press)
av(aa.Press.Time,d7)end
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
d4(0,aa.Hover)
local eb=B
av(aa.Hover.Time,function()
if eb~=B or self.mode~="Window"then
return end
self:Hide()end)end end
function E:Hide()
dP(dN)
dP(dO)
if dk then
dk.Watch(false)end
aw.CountFrames("pill",false)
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
local d9=d8/ae(1,dq(d7))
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
h:OnUnload(function()
dP(dN)
dP(dO)
if dk then
dk.Watch(false)end
F:Destroy()end)
s.ScreenGui:GetPropertyChangedSignal"DisplayOrder":Connect(function()
F.DisplayOrder=s.ScreenGui.DisplayOrder+1 end)
cf(F)
d6()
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
local H,I,J=v.Position,v.Size,bw.CurrentCamera and bw.CurrentCamera.ViewportSize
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
ad(w,aa.Enter,{Scale=I})end end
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
at"Open"
L:Grow(function()
if J~=B then
return end
G(.96)
v.Visible=true end)elseif v.Visible or not K then
if s.BeforePour then
s.BeforePour(L)end
s.BeforePour=nil
at"Close"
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
local n=j+7
function aP.Search(o,p)
local q=o.Window
local function r(s)
while s.Within do
if s.Hidden then
return nil end
s=s.Within end
return s end
local function s(t)
for u,v in ac(q.Tabs)do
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
if not h.Unloaded then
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
ak(y,{Name=F,Path=B,Rank=J*10+C,Index=#y,Tab=D,Go=E})end
for A,B in ac(q.Tabs)do
z(B.Name,"Tab",0,B,function()
t(B)end)
for C,D in ac(B.Sections)do
if not D.Box.Tabs then
z(D.Title,B.Name,1,B,function()
t(B,D.Box)end)end end end
local A
for B,C in ac(o.Found)do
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
bq(y,12,40)
local z=af(ag((o:PlacePopup(y,p,8,x)-n-4)/k),1,l)
local A=aS(y,"search",nil,15,3)
if A then
A.Position=c(25,j/2)
g(A,{ImageColor3="TextMuted"})end
g(a("Frame",{Position=c(12,j),Size=d(1,-24,0,1),BackgroundTransparency=.82,ZIndex=3},y),{BackgroundColor3="Rim"})
local B=g(a("TextBox",{Name="Search",BackgroundTransparency=1,Position=c(47,0),Size=d(1,-59,0,j),Text="",PlaceholderText="Search the menu",TextSize=14,TextXAlignment=ap.Left,ClearTextOnFocus=false,ZIndex=3},y),{TextColor3="TextPrimary",PlaceholderColor3="TextMuted",FontFace=bg.Medium.FontFace})
a5(B)
local C=a("ScrollingFrame",{Name="Results",BackgroundTransparency=1,Position=c(0,n),Size=d(1,0,0,k),CanvasSize=d(),ScrollBarThickness=2,ScrollingDirection=Enum.ScrollingDirection.Y,ZIndex=2},y)
g(C,{ScrollBarImageColor3="Accent"})
local D=g(aq(C,{FontFace=ax,TextSize=13,TextXAlignment=ap.Center,Size=d(1,0,0,k-2),ZIndex=3}),{TextColor3="TextMuted"})
local E,F,G={},{},aG()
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
local P=a3(O,8,2)
P.Position,P.Size=d(.5,0,.5,-1),d(1,0,1,-2)
bs(O,3,26,26).Position=N
if not h.IsMobile then
local Q=aC("Enter",11,Enum.Font.GothamBold)+14
M-=Q+6
local R=g(aq(O,{Name="Enter",Text="Enter",TextSize=11,TextXAlignment=ap.Center,BackgroundTransparency=.84,AnchorPoint=ab(1,.5),Position=d(1,-9,.5,-1),Size=c(Q,20),ZIndex=4}),{BackgroundColor3="LensTint",TextColor3="TextSecondary"})
an(R,6)end else
local P=g(a("Frame",{Size=d(1,0,1,-2),BackgroundTransparency=1,ZIndex=2},O),{BackgroundColor3="LensTint"})
an(P,8)
O.MouseEnter:Connect(function()
ad(P,aa.Hover,{BackgroundTransparency=.92})end)
O.MouseLeave:Connect(function()
ad(P,aa.Leave,{BackgroundTransparency=1})end)end
local P=L and aF or"TextSecondary"
local function Q(R,S,T,U)
return g(aq(O,{FontFace=ax,TextSize=R,Position=c(41,S),Size=c(M,T),ZIndex=4}),{TextColor3=U})end
K={Button=O,Name=Q(13,4,16,"TextPrimary"),Path=Q(11,20,14,"TextMuted")}
K.Letter=g(aq(O,{TextSize=12,TextXAlignment=ap.Center,Position=c(9,9),Size=c(20,20),ZIndex=4}),{TextColor3=P})
K.Icon=g(a("ImageLabel",{Name="Icon",BackgroundTransparency=1,AnchorPoint=ab(.5,.5),Position=N,Size=c(17,17),ScaleType=Enum.ScaleType.Fit,ZIndex=4},O),{ImageColor3=P})
O.MouseButton1Click:Connect(function()
H(J)end)
E[J]=K
return K end
local J=aa.Pour(o,y,p,i,x,true)
local function K()
F=v(B.Text)
local L=aj(#F,m)
for M=1,ae(L,#E)do
local N,O=I(M),F[M]
N.Button.Visible=M<=L
if M<=L then
N.Name.Text,N.Path.Text=O.Name,O.Path
b.ShowTab(G,N.Icon,N.Letter,O.Tab)end end
C.CanvasPosition,C.CanvasSize=Vector2.zero,c(0,L*k)
D.Visible,D.Text=L==0,B.Text==""and"A tab, a card or a control"or"Nothing found"
local M=af(L,1,z)*k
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
function aP.Dialog(l)
local m=l.Window
function l:Ask(n,o,p)
local q=i-j*2
local r=a("Frame",{Name="Dialog",Size=c(i,0),ClipsDescendants=true})
bq(r,12,40)
local function s(t,u,v,w,x)
return g(aq(r,{Name=t,Text=u,FontFace=w,TextSize=v,RichText=t=="Description",TextWrapped=true,TextTruncate=Enum.TextTruncate.None,TextYAlignment=Enum.TextYAlignment.Top,AutomaticSize=aA.Y,Position=c(j,j),Size=c(q,0),ZIndex=3}),{TextColor3=x})end
local t=s("Title",tostring(n.Title or"Are you sure?"),15,nil,"TextPrimary")
local u=tostring(n.Description or n.Text or"")
local v=u~=""and s("Description",u,13,ax,"TextSecondary")
local function w(x,y)
if v then
local z=l.Holder.Size.Y.Offset-16-j*2-x-8-16-k
if y>z then
y,v.AutomaticSize,v.TextTruncate,v.Size=z,aA.None,Enum.TextTruncate.AtEnd,c(q,z)end
v.Position=c(j,j+x+8)
x+=8+y end
return j+x+16+k+j end
local x=w(cc(t.Text,15,q),cc(u,13,q))
local y=o
if y then
l:PlacePopup(r,y,8,x)else
local z=l.Holder.Size
r.Position=c(ag((z.X.Offset-i)/2),ag(ae(8,(z.Y.Offset-x)/2)))
y=a("Frame",{Name="Middle",BackgroundTransparency=1,AnchorPoint=ab(.5,.5),Position=d(.5,0,0,r.Position.Y.Offset+x/2),Size=c(80,2)},l.Holder)end
p=p or{}
local z=n.Buttons or{{Text="Cancel"},{Text="OK",Func=n.Func,Primary=true}}
for A,B in ac(z)do
if al(B)=="string"then
B={Text=B}end
local C,D={Risky=B.Risky},B.Primary and not B.Risky
local function E()
return D and 0 or b.Button.Clear(C)end
local F=D and.6 or b.Button.Rim(C)
local G,H=ag((A-1)*(q+8)/#z),ag(A*(q+8)/#z)-8
local I=g(a("TextButton",{Name="Answer",AnchorPoint=ab(0,1),Position=d(0,j+G,1,-j),Size=c(H-G,k),ZIndex=3},r),{BackgroundColor3=function()
return D and as(1,1,1)or b.Button.Color(C)end,BackgroundTransparency=E})
ao.Corner(I,9,"ButtonCorner",9)
g(a("UIGradient",{},I),D and{Color=a0}or aX("Buttons",90))
local J=g(ao.Border(I,F),{Color=B.Risky and"Danger"or D and"Accent"or"Rim"})
g(aq(I,{Text=tostring(B.Text or B[1]or"OK"),TextSize=13,TextXAlignment=ap.Center,Position=c(6,0),Size=d(1,-12,1,0),ZIndex=4}),{TextColor3=function()
return D and aF()or b.Button.Text(C)end})
I.MouseEnter:Connect(function()
ad(I,aa.Hover,{BackgroundTransparency=ae(0,E()-.1)})
ad(J,aa.Hover,{Transparency=.15})
at"Hover"end)
I.MouseLeave:Connect(function()
ad(I,aa.Leave,{BackgroundTransparency=E()})
ad(J,aa.Leave,{Transparency=F})end)
I.MouseButton1Click:Connect(function()
at"Press"
if n.AutoDismiss~=false then
p:Dismiss()end
h:SafeCallback(B.Func or B.Callback,p)end)end
local A=aa.Pour(l,r,y,i,x,true)
local function B()
local C=l.Scale.Scale
A.Fit(ag(w(t.AbsoluteSize.Y/C,v and v.AbsoluteSize.Y/C or 0)+.5))end
for C,D in ac{t,v or nil}do
D:GetPropertyChangedSignal"AbsoluteSize":Connect(B)end
local C=a("TextButton",{Name="Shade",BackgroundColor3=as(),BackgroundTransparency=1,Size=ah(1,1),ZIndex=0},A.Shell)
an(C,h.CornerRadius)
ad(C,aa.Enter,{BackgroundTransparency=.55})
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
at(n.Risky and"Warning"or"Ask")
l:OpenPopup(A.Shell,function()
if D and l.MustAnswer then
l.Unanswered=p end
D,l.MustAnswer=false,false
if y~=o then
av(aa.Move.Time,function()
y:Destroy()end)end
ad(C,aa.Exit,{BackgroundTransparency=1})
A.Close()end,n.Dismissable==false)
l.MustAnswer=n.Dismissable==false
return p end
function m:AddDialog(n,o)
local p=al(n)=="table"and n or o or{}
if p.FooterButtons then
local q={}
for r,s in pairs(p.FooterButtons)do
ak(q,{Text=s.Title or r,Order=s.Order or 0,Risky=s.Variant=="Destructive",Primary=(s.Variant or"Primary")=="Primary",Func=s.Callback})end
table.sort(q,function(r,s)
return if r.Order==s.Order then tostring(r.Text)<tostring(s.Text)else r.Order<s.Order end)
p=bV(p,{Buttons=q,Dismissable=p.OutsideClickDismiss})end
if not h.Toggled then
h:Toggle(true)end
return l:Ask(p)end end end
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
aD.Release()end
self.Window:_setVisible(i)
local k=i and j.Unanswered
if k then
j.Unanswered=nil
k._again()end end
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
l,m=b.Resolve(i)
b.Painted=m
for o,p in pairs(l)do
f[o]=p end
by()
cb()
self:UpdateKeybindFrame()
local o=self.Window and self.Window._W
if o and o.Customizing then
o.Customizing.Refresh()end end
if b1()then
k=true end
local o=self.Window
local p=o and o._W
if k then
ao.Apply()end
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
local v=p and p.Holder.Visible and cF(o)
self.ThemeMorph=bc.Heartbeat:Connect(function(w)
r+=w
if r>=j then
self.ThemeMorph:Disconnect()
self.ThemeMorph=nil
return n()end
if r-s<1/61 then
return end
s=r
local x=cx:GetValue(r/j,Enum.EasingStyle.Quint,Enum.EasingDirection.Out)
for y,z in pairs(l)do
local A=q[y]
if al(A)=="number"then
f[y]=A+(z-A)*x elseif A then
f[y]=A:Lerp(z,x)end end
for y,z in pairs(u)do
local A={}
for B=0,4 do
local C=B/4
A[B+1]=aJ(C,b.Sample(z.a.Stops,C):Lerp(b.Sample(z.b.Stops,C),x))end
b.Painted[y]={Sequence=ColorSequence.new(A),Color=z.b.Color,Stops=z.b.Stops,Angle=z.a.Angle+(z.b.Angle-z.a.Angle)*x}end
by(true,not(p and p.Holder.Visible),v and v())end)else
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
if not j and not rawget(aN,i)then
return i==b.DEFAULT_NAME end
if not self:_mayRestyle()then
return true end
local k=j and b.Copy(j.look)or{base=i,paint={},set={}}
k.name,k.mine=i,j~=nil
self.AccentGradient=nil
self:_showLook(k,cy)
b.Save()
return true end
function h:SetAccentGradient(i)
self.AccentGradient=i
if not self:_mayRestyle()then
return end
local j
if i then
j={}
for k,l in ac(i.Keypoints)do
ak(j,{color=l.Value,position=l.Time})end end
b.Current.paint.Accent=j and{stops=j,angle=0}or nil
local k,l=b.Resolve(b.Current)
b.Painted=l
f.Accent,f.AccentDeep=k.Accent,k.AccentDeep
by(true)
local m=self.Window and self.Window._W
if m and m.Customizing then
m.Customizing.Refresh()end end
function h:FactoryReset()
c8()
cn()
self.AccentGradient=nil
self:_showLook({base=b.START,paint={},set={}},cy)
b.Save()
return true end
local i={BackgroundColor="PaneMid",MainColor="PaneTop",AccentColor="AccentDeep",OutlineColor="Rim",FontColor="TextPrimary",RedColor="Danger",DarkColor="PaneBottom"}
function h:ApplyScheme(j)
if al(j)~="table"then
return false end
if not self:_mayRestyle()then
return true end
local k=b.Copy(b.Current)
k.tokens,j=k.tokens or{},table.clone(j)
for l,m in pairs(j)do
local n=i[l]or l
local o=f[n]
if o~=nil and al(m)==al(o)then
k.tokens[n]=m else
j[l]=nil end end
if j.PaneMid or j.MainColor or j.BackgroundColor then
k.paint={}
for l,m in ac{"Clear","Cards","Edge","Shine","Shadow","Popups"}do
k.set[m]=nil end elseif j.Accent or j.AccentColor then
k.paint.Accent,k.paint.Toggles,k.paint.Sliders=nil,nil,nil end
local l=k.tokens
if l.PaneMid and not j.Deep then
local m=l.PaneMid.G<.5
l.Deep=m and l.PaneMid:Lerp(as(),.62)or as(1,1,1)
l.CardFill=j.CardFill or(m and.5 or.64)
l.Ink=(l.PaneBottom or f.PaneBottom):Lerp(as(),m and.3 or.8)end
if j.PaneTransparency and not j.WindowClear then
l.WindowClear,l.PopupClear=aj(j.PaneTransparency*.5,.16),0 end
self:_showLook(k)
if self.PlayerActed then
b.Save()end
return true end
function h:GetScheme()
local j={}
for k,l in pairs(f)do
j[k]=l end
return j end
function h:SetCursor()
return true end
function h:SetDPIScale(j)
self.DPIScale=j/100
if self.Window then
self.Window:_rescale()end end
function h:OnUnload(j)
ak(self.UnloadSignals,j)end
function h:Unload()
if self.Unloaded then
return end
if self.Window and self.Window._W.Customizing then
self.Window._W.Customizing.Close(true)end
self.Unloaded=true
if self.ThemeMorph then
self.ThemeMorph:Disconnect()end
am.Stop()
aw.Stop()
aD.Stop()
for j in pairs(table.clone(bX))do
j()end
for j,k in ac(self.Signals)do
pcall(function()
k:Disconnect()end)end
for j,k in ac(self.UnloadSignals)do
task.spawn(k)end
if self.ScreenGui then
pcall(function()
self.ScreenGui:Destroy()end)end
table.clear(ba)
table.clear(bb)
if aV then
pcall(function()
aV:Destroy()end)end
if bv then
pcall(function()
bv:Destroy()end)end
for j,k in pairs(bK)do
pcall(function()
k:Destroy()end)
bK[j]=nil end
table.clear(self.Registry)
table.clear(bo)
table.clear(bT)
table.clear(bU)
table.clear(bf.Members)
table.clear(ao.Bound)
table.clear(be)
table.clear(az.New)
table.clear(az.Lists)end
local j,k=pcall(getgenv)
k=j and k or _G
k.Library=h
return h end
