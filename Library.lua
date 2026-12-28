-- Generated from src/ by tools/build.sh: edit src/, not this. To write a script with it, read API.md instead.
--[[
    FishyUI — liquid glass UI library by Fishy Studios
    Drop-in API replacement for deividcomsono/Obsidian

    Target : Roblox client, Luau, any executor. Also previews in Studio edit mode.
    Load   : loadstring(game:HttpGet("https://raw.githubusercontent.com/centvindisc-byte/FishyUI/main/Library.lua"))()
]]
local d,c,ah,ar,ab,as,ae,ai,af,ag,aj,ak,ap,av,ac,al,aB,aJ,aK,aL,az,aM=UDim2.new,UDim2.fromOffset,UDim2.fromScale,UDim.new,Vector2.new,Color3.new,math.max,math.min,math.clamp,math.floor,math.abs,table.insert,Enum.TextXAlignment,task.delay,ipairs,typeof,Enum.AutomaticSize,Enum.UserInputType,ColorSequenceKeypoint.new,Enum.TextTruncate,table.clear,ColorSequence.new
local function aP(i)
local j=game:GetService(i)
return al(cloneref)=="function"and cloneref(j)or j end
local bp=aP"GuiService"
local bR=aP"HttpService"
local a2=aP"Players"
local bf=aP"RunService"
local b9=aP"TextService"
local cA=aP"TweenService"
local aN=aP"UserInputService"
local bz=aP"Workspace"
local function aX(...)
local i,j={},{...}
for k=1,#j,2 do
ak(i,NumberSequenceKeypoint.new(j[k],j[k+1]))end
return NumberSequence.new(i)end
local bq=Font.fromEnum(Enum.Font.GothamBold)
local ax=Font.new(bq.Family,Enum.FontWeight.Medium)
local bS=Font.fromEnum(Enum.Font.RobotoMono)
local ay={Bold=bq,Medium=ax,Mono=bS,Room=1}
local aQ={Dusk={"323337 292A2E 232427 B2B5C0 AAADB8 8C8F9A D6D9E4 0E0E11 9DB3E0 7B93C8 F4F5F9 A8ABB6 060609 F1F2F6 BABDC7 9497A2","0.04 0.88 0.72 0.97 0.94 0.62 0.62",Deep="191A1D",CardFill=.66,Calm=.6},Slate={"242933 1A1E26 14171E 96A4BC 92A0B8 74829C C8D6EE 06080C 86AAD2 6A8FBB F2F6FB 98A4B8 020408 EEF2F8 B0BACA 8893A6","0.04 0.88 0.72 0.97 0.94 0.62 0.62",Deep="0F1218",CardFill=.66,Calm=.6},Sand={"353332 2A2827 222120 BEB8B0 B6B0A8 98928A E6DFD6 100F0E D6BA96 BFA079 FAF7F3 B4AEA6 080706 F5F3F0 C5C0B9 A09A92","0.04 0.88 0.72 0.97 0.94 0.62 0.62",Deep="1B1A19",CardFill=.66,Calm=.6},Amethyst={"261642 0F091B 07030F E2D2FF E8E0FF C0A6F8 DECEFF 000000 CD91FF 9D5BFF FFFFFF B2A0CD 030108 F8F6FD C0B7D8 968BB4","0.3 0.66 0.5 0.9 0.94 0.72 0.55"},Glacier={"183250 0A1526 040712 CEEAFF DEF0FF 94C6F4 C8E6FF 000814 7CD0FF 3E96EE FFFFFF 9AB8D2 01040A F4FAFF B4CCE2 809AB4","0.44 0.46 0.34 0.82 0.93 0.66 0.62",Clear=.09},Sakura={"4E1E38 1C0A18 0B040C FFD8EA FFE4F0 F6A2CC FFD2E6 0A0006 FF8EC2 E85298 FFFFFF D6AAC0 080206 FFF7FB E6C0D2 B28A9E","0.3 0.62 0.48 0.9 0.94 0.72 0.55"},Aurora={"10423E 091822 0D0618 C6FFEC D6FFF2 96CEEE BEFAE4 000808 62F2C2 26C696 FFFFFF 9ACEC0 010606 F2FFFA B0DED0 7CAA9E","0.3 0.6 0.45 0.88 0.94 0.72 0.55",Clear=.09},Onyx={"24221F 131211 0A0A09 96886E D2C4AA 968468 ECD4A4 000000 EAC278 C69646 FCF6EA ACA292 000000 F6F1E8 C0B7A8 8A8276","0.04 0.9 0.7 1 0.95 0.6 0.35"},Frost={"FCFDFF EAEFF8 D6DEEE A0AECC FFFFFF CED8EC 2E4074 2E4074 4070F0 2852D6 FFFFFF 606A84 1E2848 161A28 465068 7A8498","0.16 0.3 0.42 0.78 0.95 0.93 0.72"},Neon={"240836 0D0419 04020C FF54CC FF8CDE 5CDEFF FF7ADE 000000 48ECFF FF48C0 FFFFFF CC98E0 961496 FFF4FC DEB6E8 A27AB2","0.2 0.42 0.08 1 0.95 0.58 0.62"},Ember={"522610 1F0E08 0C0604 FFD6B2 FFE4CC F0A064 FFD0A2 080200 FF9E4A E86A28 FFFAF4 D6B092 0A0402 FFF8F0 E8C4A8 B08A6E","0.28 0.62 0.5 0.88 0.94 0.72 0.55"},Midnight={"08080A 030304 000000 484854 787882 50505A FFFFFF FFFFFF 8EA2FF 6270F2 F2F2F8 8E8E98 000000 EEEEF4 A2A2AC 666670","0.02 1 0.25 1 0.965 0.95 0.3"},Smoke={"303036 151518 08080A ECECF2 F0F0F6 B2B2BE F0F0F8 000000 EEEEF6 AAAAB8 1C1C20 AAAAB2 000000 F8F8FA C0C0C6 8C8C94","0.34 0.6 0.55 0.88 0.94 0.72 0.55",Clear=.1}}
for i,j in pairs(aQ)do
local k={"PaneTop PaneMid PaneBottom Rim EdgeMid EdgeLow LensTint Field Accent AccentDeep Knob Glyph Shadow TextPrimary TextSecondary TextMuted","PaneTransparency EdgeTransparency BorderTransparency SheenTransparency CardTransparency FieldTransparency ShadowTransparency"}
local l={Deep=j.Deep and Color3.fromHex(j.Deep),CardFill=j.CardFill,Calm=j.Calm,Clear=j.Clear}
for m,n in ac(k)do
local o=j[m]:gmatch"%S+"
for p in n:gmatch"%S+"do
l[p]=if m==1 then Color3.fromHex(o())else tonumber(o())end end
aQ[i]=l end
for i,j in pairs(aQ)do
local k=j.PaneMid.G<.5
local l,m=j.TextSecondary,j.TextMuted
j.TextSecondary=l:Lerp(j.TextPrimary,j.Calm and.3 or k and.6 or.25)
j.TextMuted=if j.Calm then m:Lerp(l,.4)elseif k then l:Lerp(j.TextPrimary,.42)else m:Lerp(j.TextPrimary,.5)
j.Warning,j.Danger,j.Success=Color3.fromRGB(255,198,112),Color3.fromRGB(255,112,132),Color3.fromRGB(110,232,160)
j.Deep=j.Deep or k and j.PaneMid:Lerp(as(),.62)or as(1,1,1)
j.Ink=j.PaneBottom:Lerp(as(),k and.3 or.8)
j.WindowClear=j.Clear or ai(j.PaneTransparency*.5,.16)
j.Clear=nil
j.CardFill=j.CardFill or(k and.5 or.64)
j.Calm=j.Calm or 0
j.PopupClear=0 end
local f=table.clone(aQ.Dusk)
local aR="FishyUI"
local bT=aR.."/theme.txt"
local cB=.45
local b={MAX_STOPS=8,FILE=aR.."/looks.json",DEFAULT_NAME="My look",START="Dusk",READABLE=3.4,Parts={{Key="Window",Fill=true},{Key="Sidebar",Fill=true},{Key="Cards",Fill=true},{Key="Toggles",Fill=true},{Key="Sliders",Fill=true},{Key="Accent",Fill=true},{Key="Buttons",Fill=true},{Key="Fields",Fill=true},{Key="Tabs",Fill=true},{Key="Popups",Fill=true},{Key="Titles"},{Key="Text"},{Key="Small",Name="Small text"},{Key="Icons"},{Key="Knobs"},{Key="Borders"},{Key="Edge",Name="Edge light"},{Key="Shadow"}},PartNamed={},Settings={Clear={0,60,"a"},Cards={0,100,"b"},Edge={0,100,"c"},Shine={0,60,"d"},Shadow={0,100,"e"},Popups={0,40,"f"},WindowCorner={0,28,"g"},CardCorner={0,20,"h"},ButtonCorner={0,16,"i"},SwitchCorner={0,12,"j"},SliderHeight={12,28,"k"},Border={0,3,"l"},Weight={100,900,"m"},TextSize={85,120,"n"}},Current={base="Dusk",paint={},set={}},Saved={},Fonts={},Painted={}}
for i,j in ac(b.Parts)do
j.Index,j.Name=i,j.Name or j.Key
b.PartNamed[j.Key]=j end
function b.Luminance(i)
local function j(k)
return k<=.04045 and k/12.92 or((k+.055)/1.055)^2.4 end
return.2126*j(i.R)+.7152*j(i.G)+.0722*j(i.B)end
function b.Contrast(i,j)
local k,l=b.Luminance(i),b.Luminance(j)
return(ae(k,l)+.05)/(ai(k,l)+.05)end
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
local j={aK(0,i[1].color)}
local k=0
for l,m in ac(i)do
local n=af(m.position,0,1)
if n>k+.001 and n<.998 then
ak(j,aK(n,m.color))
k=n end end
ak(j,aK(1,i[#i].color))
return aM(j)end
function b.Readable(i,j,k,l)
local m=b.Luminance(j)>.4 and as()or as(1,1,1)
for n=1,40 do
if b.Contrast(k:Lerp(i,l),j)>=b.READABLE then
break end
i=i:Lerp(m,.06)end
return i end
function b.Resolve(i)
local j=table.clone(aQ[i.base]or aQ.Amethyst)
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
if m=="b"and rawget(aQ,n)then
j.base=n elseif m=="p"then
local o,p,q=n:match"^(%d%d?)_(%d%d?%d?)_(%x+)$"
local r=o and b.Parts[tonumber(o)]
if r and#q%8==0 then
local s={}
for t=1,ai(#q/8,r.Fill and b.MAX_STOPS or 1)do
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
while j==b.DEFAULT_NAME or rawget(aQ,j)or b.Find(j)do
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
if al(isfolder)=="function"and al(makefolder)=="function"and not isfolder(aR)then
makefolder(aR)end
writefile(b.FILE,bR:JSONEncode{version=2,current=b.Encode(b.Current),mine=b.Current.mine==true,saved=i})end)end
function b.Load()
if al(readfile)~="function"or al(isfile)~="function"then
return nil end
local i
pcall(function()
if isfile(b.FILE)then
local j=bR:JSONDecode(readfile(b.FILE))
i=b.Decode(j.current)
if i then
i.mine=j.mine==true end
if not j.version and j.current=="FISHY1.bAmethyst"and not i.mine then
i=nil end
az(b.Saved)
for k,l in ac(al(j.saved)=="table"and j.saved or{})do
local m=al(l)=="table"and b.Decode(l.code)
local n=m and b.FreeName(b.CleanName(l.name))
if m and n~=""and#b.Saved<24 then
ak(b.Saved,{name=n,look=m})end end elseif isfile(bT)then
local j=readfile(bT)
if j~="Amethyst"and rawget(aQ,j)then
i={base=j,paint={},set={}}end end end)
return i end
local bU={b.DEFAULT_NAME}
function b.Find(i)
for j,k in ac(b.Saved)do
if k.name==i then
return k,j end end
return nil end
function b.Relist()
az(bU)
ak(bU,b.DEFAULT_NAME)
for i,j in ac(b.Saved)do
ak(bU,j.name)end end
setmetatable(aQ,{__index=function(i,j)
if j==b.DEFAULT_NAME or j==b.Current.name then
return f end
local k=b.Find(j)
return k and(b.Resolve(k.look))or nil end})
local function aG()
local i=f.Accent
local j=.3*i.R+.59*i.G+.11*i.B>.55
return j and f.Ink or as(1,1,1)end
local function bV()
if b.Painted.Window then
return b.Painted.Window.Sequence end
local i=f.LensTint
local j=as(i.R*.6,i.G*.6,i.B*.6)
local k=if f.PaneMid.G<.5 then ai(f.PaneTransparency,.3)*.9 else 0
return aM{aK(.0,f.PaneTop:Lerp(j,k)),aK(.5,f.PaneMid:Lerp(j,k)),aK(1.0,f.PaneBottom:Lerp(j,k))}end
local function cX()
return aM{aK(.00,b.Current.paint.Edge and f.EdgeMid or as(1,1,1)),aK(.40,f.EdgeMid),aK(1.00,f.EdgeLow)}end
local function cC()
local i=f.SheenTransparency
return aX(0,i,.55,i+(1-i)*.65,1,1)end
local cD={GlassEdge="rbxassetid://108437916503362",GlassGlow="rbxassetid://99623734860368",Spark="rbxassetid://86707188750389"}
local function bg(i,j)
return TweenInfo.new(i,Enum.EasingStyle[j],Enum.EasingDirection.Out)end
local aa={Now=bg(0,"Quad"),Press=bg(.1,"Quad"),Hover=bg(.18,"Quart"),Leave=bg(.32,"Quart"),Enter=bg(.26,"Quint"),Exit=bg(.16,"Quad"),Move=bg(.4,"Quint")}
local aS={}
local e={ViewportFill=.94,MinWindow=ab(600,400),FooterHeight=28,ResizeGrip=18,HeaderButton=32,HeaderButtons=3,SliceBaseRadius=18,GlowRingInset=28,SidebarWidth=208,SidebarInset=12,SidebarPad=4,BrandHeight=56,TabHeight=38,TabGap=4,TabRadius=10,IconX=12,IconSize=16,SubHeight=28,DrawerPadTop=2,DrawerPadBottom=6,BeadHeight=24,DragHold=.22,DragSlop=8,LiftScale=1.03,PageHeaderHeight=60,PagePadding=14,ColumnGap=12,CardPadding=12,CardRadius=12,ElementGap=8,RowHeight=30,Grip=72,TapSlop=6,PingGood=100,PingFair=200}
e.RailX=e.IconX+e.IconSize/2
e.LabelX=e.IconX+e.IconSize+12
e.HeaderReserve=14+e.HeaderButtons*e.HeaderButton+14
local au={Grip=1400,Quick=900,Move=520,Glide=150,Give=.9}
local bW={TabLens={Height=e.TabHeight,MaxStretch=22,StretchPerSpeed=.045,Squash=5,PressX=4,PressY=2,FlareRest=.62,FlarePeak=.24},Bead={Height=e.BeadHeight,MaxStretch=9,StretchPerSpeed=.035,Squash=1,PressX=0,PressY=0},Slot={Height=e.TabHeight,MaxStretch=12,StretchPerSpeed=.04,Squash=3,PressX=0,PressY=0},ListLens={Height=28,MaxStretch=10,StretchPerSpeed=.03,Squash=3,PressX=0,PressY=0}}
local h={LocalPlayer=a2.LocalPlayer,IsMobile=aN.TouchEnabled and not aN.KeyboardEnabled,ScreenGui=nil,Window=nil,KeybindFrame=nil,Toggled=false,Unloaded=false,Options={},Toggles={},Labels={},Buttons={},DependencyBoxes={},Signals={},UnloadSignals={},Icons={},Themes=aQ,ThemeOrder=bU,Theme=b.DEFAULT_NAME,StartTheme=b.START,Language="en",FontFamily="Gotham",AccentGradient=nil,Registry={},ActivityLog={},ActivityListeners={},CornerRadius=14,DPIScale=1,NotifySide="Right",ShowCustomCursor=true,Cursor="Default",CursorStyles={"Default"},ForceCheckbox=false,ShowToggleFrameInKeybinds=true,ToggleKeybind=Enum.KeyCode.RightControl,Scheme={BackgroundColor=f.PaneMid,MainColor=f.PaneTop,AccentColor=f.AccentDeep,OutlineColor=f.PaneTop,FontColor=f.TextPrimary,RedColor=f.Danger,DarkColor=f.PaneBottom,WhiteColor=as(1,1,1),Font=bq}}
local bA={TextButton={Text="",AutoButtonColor=false},TextLabel={BackgroundTransparency=1,TextSize=14,TextXAlignment=ap.Left,TextTruncate=aL.AtEnd}}
for i,j in ac{"Frame","TextButton","ImageLabel","TextLabel","TextBox","ScrollingFrame"}do
local k=Instance.new(j)
k.BorderSizePixel=0
for l,m in pairs(bA[j]or{})do
k[l]=m end
bA[j]=k end
local function a(i,j,k)
local l=bA[i]and bA[i]:Clone()or Instance.new(i)
for m,n in pairs(j)do
l[m]=n end
if k then
l.Parent=k end
return l end
local function ad(i,j,k)
local l=cA:Create(i,j,k)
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
local function cE(i)
i.Thickness=ao.Get("Border",1)end
function ao.Border(i,j)
local k=a("UIStroke",{ApplyStrokeMode=Enum.ApplyStrokeMode.Border,Transparency=j},i)
ao.Bound[k]=cE
if ao.Get("Border",1)~=1 then
cE(k)end
return k end
local bh={}
local function a_()
return ao.Get("TextSize",100)/100 end
local function a8(i)
local j=i.TextSize
bh[i]=j
if a_()~=1 then
i.TextSize=j*a_()end
return i end
function ao.Apply()
local i=a_()
for j,k in pairs(bh)do
if j.Parent==nil then
bh[j]=nil else
j.TextSize=k*i end end
for j,k in pairs(ao.Bound)do
if j.Parent==nil then
ao.Bound[j]=nil else
k(j)end end end
local at
local function ca(i)
if al(i)=="function"then
return i()end
return f[i]end
local function cF(i)
for j,k in ac(i)do
local l=h.Registry[k[1]]
k[3]=k[3]or l and l[k[2]]or k[1][k[2]]end
return function(j,k)
for l,m in ac(i)do
local n=m[3]
if al(n)~="number"then
n=ca(n)end
local o=1-(1-n)*j
if m[4]then
m[4]:Cancel()end
m[4]=k and ad(m[1],k,{[m[2]]=o})
if not k then
m[1][m[2]]=o end end end end
local br={}
local a9=nil
local bX={}
local bi={Members={}}
local bY={bi}
local function cY(i)
local j={hidden=i,stale=false,Members={}}
ak(bY,j)
return j end
local function cG(i)
local j=bX[i]or bi
j.Members[i],bX[i],br[i],h.Registry[i]=nil,nil,nil,nil end
setmetatable(h.Registry,{__newindex=function(i,j,k)
rawset(i,j,k)
bi.Members[j]=k end})
local cb,cc=0,false
local function cZ()
local i=h.Registry
for j in pairs(i)do
if j.Parent==nil then
cG(j)end end
for j in pairs(ao.Bound)do
if j.Parent==nil then
ao.Bound[j]=nil end end
for j in pairs(bh)do
if j.Parent==nil then
bh[j]=nil end end end
local function g(i,j)
local k=h.Registry[i]
local l=br[i]
if not k then
k={}
rawset(h.Registry,i,k)
bX[i]=a9
local m=a9 or bi
m.Members[i]=k
cb+=1
if cb>=1000 and not cc then
cc=true
task.defer(function()
cc,cb=false,0
if not h.Unloaded then
cZ()end end)end end
if not l then
l={}
br[i]=l end
for m,n in pairs(j)do
local o=ca(n)
k[m]=n
l[m]=o
i[m]=o end
return i end
local function cH(i,j,k)
if not k and i.Parent==nil then
return cG(i)end
local l=br[i]
if not l then
l={}
br[i]=l end
for m,n in pairs(j)do
local o=ca(n)
if l[m]~=o or not(k or m=="Rotation")then
l[m]=o
i[m]=o end end end
local function bB(i,j,k)
for l,m in ac(bY)do
if m.hidden or(j and m~=bi)then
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
for p,q in ac(i.Tabs)do
if q~=j and not q.Open and q.Drawer.Size.Y.Offset==0 then
for r,s in ac(q.Drawer:GetDescendants())do
l[s]=true end end end
return function()
if l and(i.ActiveTab~=j or aj(k.CanvasPosition.Y-m)>n/4)then
l=nil end
return l end end
local function c_(i)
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
local function a3()
local i=b.Painted.Accent
return i and i.Sequence or aM(f.AccentDeep,f.Accent)end
local function cJ()
local i=b.Painted.Toggles
return i and i.Sequence or a3()end
local function c0()
local i=b.Painted.Sliders
return i and i.Sequence or a3()end
local cd=aM(as(1,1,1))
local function a0(i,j,k)
return{Color=function()
local l=b.Painted[i]
if l then
return l.Sequence end
return k and k()or cd end,Rotation=function()
local l=b.Painted[i]
return l and l.Angle or j end}end
function h:Log(i)
ak(self.ActivityLog,1,{time=os.date"%H:%M:%S",title=tostring(i)})
while#self.ActivityLog>20 do
table.remove(self.ActivityLog)end
for j,k in ac(self.ActivityListeners)do
self:SafeCallback(k)end end
local function ce()
local i=h.Scheme
i.BackgroundColor=f.PaneMid
i.MainColor=f.PaneTop
i.AccentColor=f.AccentDeep
i.OutlineColor=f.PaneTop:Lerp(f.AccentDeep,.35)
i.FontColor=f.TextPrimary
i.DarkColor=f.PaneBottom end
local bj={Bold={FontFace=function()
return ay.Bold end},Medium={FontFace=function()
return ay.Medium end},Mono={FontFace=function()
return ay.Mono end}}
local function aq(i,j,k)
local l=bA.TextLabel:Clone()
for m,n in pairs(j)do
if m~="FontFace"then
l[m]=n end end
local m=j.FontFace
g(l,bj[if m==bS then"Mono"elseif m==ax then"Medium"else"Bold"])
if not k then
a8(l)end
l.Parent=i
return l end
local function aD(i,j,k)
local l=b9:GetTextSize(i,j,k,ab(4000,200)).X
return math.ceil(l*a_()*ay.Room)end
local function cf(i,j,k)
return math.ceil(b9:GetTextSize(i,j*a_(),Enum.Font.GothamMedium,ab(k/ay.Room,4000)).Y)end
local function bZ(i,j)
local k={}
for l,m in pairs(i)do
k[l]=m end
for l,m in pairs(j or{})do
k[l]=m end
return k end
local bC,bD
local function aY()
if bC then
return bC end
local i=h.ScreenGui
local j=i and i.Parent and i.AbsoluteSize
if j and j.X>0 then
bC=j
return j end
local k=bz.CurrentCamera
return k and k.ViewportSize or ab(1280,720)end
function b.ScaleFor(i,j)
local k=aY()
return ai(h.DPIScale,h.IsMobile and 1 or ae(1,ai(k.X/i,k.Y/j)))end
local function cK()
local i=h.ScreenGui
if not(i and i.Parent)then
return bp:GetGuiInset().Y end
bD=bD or ae(0,-i.AbsolutePosition.Y)
return bD end
local function cg()
local i=bz.CurrentCamera
return i and i.ViewportSize or ab(1280,720)end
local function cL(i)
if al(i)=="number"then
return"rbxassetid://"..i end
if al(i)=="string"then
if i:match"^rbxasset"or i:match"^https?://"then
return i end
if tonumber(i)then
return"rbxassetid://"..i end
return h.Icons[i]end
return nil end
local function c1(i)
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
local b_
do
local i={LeftShift="LShift",RightShift="RShift",LeftControl="LCtrl",RightControl="RCtrl",LeftAlt="LAlt",RightAlt="RAlt",LeftSuper="LCmd",RightSuper="RCmd",Return="Enter",Backspace="Back",CapsLock="Caps",Escape="Esc",PageUp="PgUp",PageDown="PgDn",MB1="MB1",MB2="MB2",MB3="MB3",Zero="0",One="1",Two="2",Three="3",Four="4",Five="5",Six="6",Seven="7",Eight="8",Nine="9"}
function b_(j)
if not j or j==""or j=="None"then
return"None"end
return i[j]or j end end
local function aT(i)
return i.UserInputType==aJ.MouseButton1 or i.UserInputType==aJ.Touch end
local b0={}
local function a4(i,j,k)
local l=i.UserInputType==aJ.Touch
local m,n={os.clock()},{i.Position}
local o,p
local function q()
o:Disconnect()
p:Disconnect()
b0[q]=nil end
b0[q]=true
o=aN.InputChanged:Connect(function(r)
local s=r.UserInputType
if s~=aJ.MouseMovement and s~=aJ.Touch or l and r~=i then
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
if not aT(n)then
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
if aj(w)<14 and aj(x)<14 then
o,p=w,x else
k(r,s)end end
a4(n,function(v)
k(q(v))end,l)end)end
local function c2()
local i,j=pcall(function()
return aP"Stats".Network.ServerStatsItem["Data Ping"]:GetValue()end)
if i and al(j)=="number"and j>0 then
return j end
local k=a2.LocalPlayer
if k then
local l,m=pcall(k.GetNetworkPing,k)
if l and al(m)=="number"and m>0 then
return m*1000 end end
return nil end
local function ci(i)
if h.Unloaded then
return end
local j={}
if bf:IsStudio()and not bf:IsRunning()then
ak(j,aP"StarterGui")else
if al(gethui)=="function"then
local k,l=pcall(gethui)
if k and al(l)=="Instance"then
ak(j,l)end end
ak(j,aP"CoreGui")
if a2.LocalPlayer then
ak(j,a2.LocalPlayer:WaitForChild"PlayerGui")end end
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
am.connection=bf.RenderStepped:Connect(function(j)
j=ai(j,.25)
local k=ai(j,1/20)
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
az(am.pending)
if#n==0 then
am.Stop()end end)end
function am.Stop()
if am.connection then
am.connection:Disconnect()end
am.connection=nil
az(am.active)
az(am.pending)end
local function bE(i,j,k,l,m)
m=m or.01
local n={value=k,velocity=0,target=k,Whole=true}
function n:Step(o)
self.value,self.velocity=am.Solve(self.value,self.velocity,self.target,i,j,o)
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
am.Wake(self)end
function n:Snap(o)
self.value,self.target,self.velocity=o,o,0
l(o,0)end
l(k,0)
return n end
local function cM(i,j,k)
if al(k)=="number"then
i[j]=k else
g(i,{[j]=k})end end
local function b1(i,j,k,l)
local m=g(a("ImageLabel",{Name="GlassEdge",Size=ah(1,1),BackgroundTransparency=1,Image=cD.GlassEdge,ScaleType=Enum.ScaleType.Slice,SliceCenter=Rect.new(50,50,78,78),SliceScale=ae(j,1)/e.SliceBaseRadius,ZIndex=l or 1},i),{ImageColor3=function()
return b.Current.paint.Edge and as(1,1,1)or f.Rim end})
cM(m,"ImageTransparency",k)
g(a("UIGradient",{Rotation=104,Transparency=aX(0,0,.50,.30,1,.08)},m),{Color=cX})
return m end
local function bs(i,j,k,l)
local m=g(a("ImageLabel",{Name="Shadow",AnchorPoint=ab(.5,.5),Position=ah(.5,.5),Size=d(1,j*2,1,j*2),BackgroundTransparency=1,Image=cD.GlassGlow,ScaleType=Enum.ScaleType.Slice,SliceCenter=Rect.new(50,50,78,78),SliceScale=j/e.GlowRingInset,ZIndex=l or 0},i),{ImageColor3="Shadow"})
cM(m,"ImageTransparency",k)
return m end
local function c3(i,j,k,l)
local m=g(a("Frame",{Name="Specular",AnchorPoint=ab(.5,0),Position=d(.5,0,0,1),Size=d(1,-j,0,1),BackgroundColor3=as(1,1,1),ZIndex=l or 1},i),{BackgroundTransparency=function()
return 1-(1-k)*(1-f.Calm)end})
a("UIGradient",{Transparency=aX(0,1,.5,0,1,1)},m)
return m end
local function bF()
local i=f.PaneMid
return af((i.R*.3+i.G*.6+i.B*.1-.35)/.3,0,1)end
local function bk(i)
local j,k=b.Painted.Popups,b.Painted.Window
if j then
return b.Sample(j.Stops,i)end
local l=if k and#k.Stops>1 then.3 else 1
local m=f.LensTint
local n=(1-bF())*(.2+.8*af((ae(f.Rim.R,f.Rim.G,f.Rim.B)-.58)/.42,0,1))*(1-.7*f.Calm)
local o=as(m.R*.54,m.G*.56,m.B*(.76-.2*f.Calm))
local p,q=f.PaneMid:Lerp(f.PaneTop,l):Lerp(o,.42*n),f.PaneMid:Lerp(o,.3*n)
local r=f.PaneMid:Lerp(f.PaneBottom,l):Lerp(o,.2*n):Lerp(f.AccentDeep,.08)
if i<.5 then
return p:Lerp(q,i*2)end
return q:Lerp(r,i*2-1)end
local function b2()
return aM{aK(0,bk(0)),aK(.5,bk(.5)),aK(1,bk(1))}end
local function bl()
local i,j=bk(.5),f.Accent
for k=1,20 do
if b.Contrast(j,i)>=b.READABLE then
break end
j=j:Lerp(f.TextPrimary,.1)end
return j end
local function bG()
return ae(0,f.BorderTransparency-.12)end
local function cj(i,j,k,l)
i.BackgroundColor3=as(1,1,1)
g(i,{BackgroundTransparency=l and"WindowClear"or"PaneTransparency"})
local m=an(i,j)
local n=g(a("UIGradient",{Rotation=115},i),l and a0("Window",115,bV)or a0("Popups",90,b2))
if l then
g(n,{Transparency=function()
return aX(0,.05*(1-f.Calm),1,.08*(1-f.Calm))end})end
local o=g(ao.Border(i),{Color="Rim",Transparency="BorderTransparency"})
a("UIGradient",{Rotation=110,Transparency=aX(0,0,.45,.72,1,.4)},o)
local p=c3(i,j*4,.35,k-1)
local q=b1(i,j,"EdgeTransparency",k)
return{Corner=m,Border=o,Specular=p,Edge=q}end
local function cN(i)
return function()
return b.Painted[i]and as(1,1,1)or f.Deep end end
local function cO()
return.5+.28*ae(bF(),f.Field.G)end
local function c4()
local i=not b.Painted.Window and ae(bF(),af(f.Field.G*2-1,0,1))or 0
return f.Glyph:Lerp(f.Deep,.4*(1-i))end
local function bH()
return if b.Current.paint.Borders then f.Rim else f.Rim:Lerp(f.LensTint,ae(bF(),.85))end
local function bt(i,j,k)
local l=cj(i,j,k)
g(i,{BackgroundTransparency="PopupClear"})
return l end
local ba,a5,bu,aU=1,2,3,4
local function bI(i,j)
local k={t=-1}
k.Clip=a("Frame",{Name="Join",BackgroundTransparency=1,ClipsDescendants=true,Visible=false,ZIndex=j},i)
k.Ring=a("Frame",{BackgroundTransparency=1,AnchorPoint=ab(.5,.5)},k.Clip)
local function l(m,n)
local o=a("Frame",{BackgroundTransparency=1,Position=c(n,n),Size=d(1,-n*2,1,-n*2),ZIndex=m},k.Ring)
a("UICorner",{CornerRadius=ar(.5,0)},o)
return a("UIStroke",{},o)end
k.GlassStroke,k.RimStroke=l(1,0),l(2,1)
g(k.RimStroke,{Color="Rim",Transparency=bG})
g(k.GlassStroke,{Color=function()
return bk(ae(0,k.t))end})
function k.Place(m,n,o,p,q,r,s,t,u)
m(k.Clip,"Visible",p>=1)
if p<1 then
return end
local v=3
local w=if n<=a5 then not o else o
local x,y,z,A
if n%2==1 then
x,y=w and q-p or s-v,n==ba and r or t-p
z,A=w and 0 or p+v,n==ba and p or 0
m(k.Clip,"Size",c(p+v,p))else
x,y=n==aU and q or s-p,w and r-p or t-v
z,A=n==aU and p or 0,w and 0 or p+v
m(k.Clip,"Size",c(p,p+v))end
m(k.Clip,"Position",c(x,y))
m(k.Ring,"Position",c(z,A))
m(k.Ring,"Size",c(p*2,p*2))
m(k.GlassStroke,"Thickness",math.ceil(p*.45)+v+2)
local B=ag(af((y+p/2)/ae(1,u),0,1)*20+.5)/20
if B~=k.t then
k.t=B
k.GlassStroke.Color=bk(B)end end
return k end
local bJ
do
local function i()
return 1-f.CardFill end
local function j()
return b.Current.paint.Borders and.4 or.68+f.BorderTransparency*.3 end
function bJ(k,l)
g(k,{BackgroundColor3=cN"Cards",BackgroundTransparency=i})
ao.Corner(k,l,"CardCorner",12)
g(a("UIGradient",{},k),a0("Cards",90))
return g(ao.Border(k),{Color="Rim",Transparency=j})end end
local function bb(i,j,k)
local function l()
return not k and b.Painted.Fields end
g(i,{BackgroundColor3=function()
return l()and as(1,1,1)or f.Field end,BackgroundTransparency=function()
if l()then
return.12 end
return ai(f.FieldTransparency,.5+.4*ae(bF(),f.Field.G))end})
ao.Corner(i,j,"ButtonCorner",9)
local m=a("UIGradient",{Transparency=aX(0,0,1,.35),Rotation=90},i)
if not k then
g(m,a0("Fields",90))end
return g(ao.Border(i,.78),{Color=bH})end
local function cP(i,j,k,l)
local m=h.Registry[i].BackgroundTransparency
local function n()
local o=m()
return k.Disabled and o+(1-o)*.5 or o end
g(i,{BackgroundTransparency=n})
return function()
l.TextTransparency=k.Disabled and.5 or 0
i.BackgroundTransparency=n()
ad(j,aa.Now,{Transparency=k.Disabled and.9 or.78})end end
local function ck(i,j,k,l)
local m=a("Frame",{Name="Fill",BackgroundColor3=as(1,1,1),ZIndex=j},i)
g(a("UIGradient",{},m),{Color=k,Rotation=function()
local n=b.Painted[l]or b.Painted.Accent
return n and n.Angle or 0 end})
return m end
local function b3(i,j,k,l)
local m=g(a("Frame",{Name="Knob",AnchorPoint=ab(.5,.5),Size=c(j,j),ZIndex=l},i),{BackgroundColor3=function()
return(b.Current.paint.Knobs or f.Knob.G>.5)and f.Knob or as(1,1,1)end})
if k then
an(m,k)end
g(a("UIStroke",{Transparency=.65},m),{Color=function()
return b.Current.paint.Knobs and b.Luminance(f.Knob)<.2 and as(1,1,1)or f.Ink end})
return m end
local function cl()
if b.Painted.Tabs then
return.25 end
return if b.Painted.Accent or b.Painted.Window then.62 else.62+.04*math.ceil(ae(0,b.Luminance(f.Accent)-.5)*12.5)end
local function a6(i,j,k,l,m)
local n=g(a("Frame",{Name="Lens",AnchorPoint=ab(.5,.5),Position=ah(.5,.5),Size=ah(1,1),BackgroundColor3=as(1,1,1),ZIndex=k},i),{BackgroundTransparency=cl})
an(n,j)
g(a("UIGradient",{Transparency=NumberSequence.new(0,m and 0 or.63)},n),a0("Tabs",0,a3))
if l then
g(a("UIStroke",{ApplyStrokeMode=Enum.ApplyStrokeMode.Border,Transparency=.6},n),{Color="Accent"})end
return n end
local function bv(i,j,k,l,m)
local n=a("Frame",{Name="Tile",AnchorPoint=ab(.5,.5),Size=c(k,l),BackgroundColor3=as(1,1,1),ZIndex=j},i)
an(n,m or 8)
g(a("UIGradient",{Rotation=45},n),{Color=a3})
return n end
local function c5(i,j)
local k=ae(i.AbsoluteSize.X,i.AbsoluteSize.Y)
local l=g(a("Frame",{Name="Pulse",AnchorPoint=ab(.5,.5),Position=ah(.5,.5),Size=c(0,0),BackgroundTransparency=.72,ZIndex=j or 5},i),{BackgroundColor3="Accent"})
an(l,999)
ad(l,aa.Move,{Size=c(k*1.3,k*1.3),BackgroundTransparency=1})
av(aa.Move.Time,function()
l:Destroy()end)end
local function cm(i,j,k)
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
local function bw(i,j,k,l)
local m=k.Axis~="X"
local n,o=m and i.Position.X or i.Position.Y,m and i.Size.X or i.Size.Y
local p={Whole=true,Late=true,value=0,velocity=0,target=0,targetFn=nil,length=k.Height or k.Width,press=0,pressVelocity=0,pressTarget=0,holdUntil=0}
local function q()
if p.targetFn then
return p.targetFn()end
return p.target end
local r=aH()
local function s()
local t=aj(p.velocity)
local u=ai(k.MaxStretch,t*k.StretchPerSpeed)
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
local y=ai(1,t/700)
l.ImageTransparency=k.FlareRest-(k.FlareRest-k.FlarePeak)*y end end
local t,u=-1,0
function p:Step(v)
if t~=am.frame then
t,u=am.frame,q()end
local w=u
self.value,self.velocity=am.Solve(self.value,self.velocity,w,au.Move,au.Give,v)
self.press,self.pressVelocity=am.Solve(self.press,self.pressVelocity,self.pressTarget,au.Quick,au.Give,v)
if os.clock()>=self.holdUntil and aj(w-self.value)<.05 and aj(self.velocity)<.5 and aj(self.pressTarget-self.press)<.002 and aj(self.pressVelocity)<.02 then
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
local aA={New={},Lists={}}
function aA.Clip(i,j)
local k=aA.Lists[i]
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
function aA.Look(i)
local j={}
for k in pairs(i)do
if aA.Lists[k]then
aA.Clip(k,j)end end
for k,l in pairs(j)do
k.Visible=l end end
function aA.Sort()
aA.Due=false
local i,j={},{}
for k,l in ac(aA.New)do
local m=l:FindFirstAncestorWhichIsA"ScrollingFrame"
if m then
local n=aA.Lists[m]
if not n then
n={}
aA.Lists[m]=n
local function o()
if#aA.New>0 then
aA.Sort()end
aA.Look{[m]=true}end
for p,q in ac{"CanvasPosition","AbsoluteSize","AbsoluteCanvasSize"}do
m:GetPropertyChangedSignal(q):Connect(o)end
m.Destroying:Connect(function()
aA.Lists[m]=nil end)end
ak(n,l)
i[m]=true elseif l.Parent and not l:FindFirstAncestorWhichIsA"ScreenGui"then
ak(j,l)end end
aA.New=j
aA.Look(i)end
function aA.Add(i)
ak(aA.New,i)
if aA.Due then
return end
aA.Due=true
av(0,aA.Sort)end
local function cQ(i,j)
local k=a("Frame",{Name="Chevron",AnchorPoint=ab(.5,.5),BackgroundTransparency=1,Size=c(10,10),ZIndex=j},i)
local l={}
for m,n in ac{45,-45}do
l[m]=a("Frame",{AnchorPoint=ab(.5,.5),Position=d(.5,0,.5,m==1 and-2 or 2),Size=c(6,1.5),Rotation=n,ZIndex=j},k)
aA.Add(l[m])end
return k,l end
local function c7(i,j)
local k=a("Frame",{Name="Check",AnchorPoint=ab(.5,.5),Position=ah(.5,.5),BackgroundTransparency=1,Size=c(12,12),ZIndex=j},i)
local l=g(a("Frame",{AnchorPoint=ab(.5,.5),Position=c(2.9,7.3),Size=c(0,2),Rotation=45,ZIndex=j},k),{BackgroundColor3=aG})
local m=g(a("Frame",{AnchorPoint=ab(.5,.5),Position=c(7.3,5.6),Size=c(0,2),Rotation=-50,ZIndex=j},k),{BackgroundColor3=aG})
an(l,1)
an(m,1)
aA.Add(l)
aA.Add(m)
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
local i=a2.LocalPlayer
if not i then
return end
local j,k=pcall(function()
return aP"LocalizationService":GetCountryRegionForPlayerAsync(i)end)
if j and al(k)=="string"and k~=""then
aw.Region=k end end)
local function i()
aw.Ping=c2()
aw.Tell()end
local function j()
if h.Unloaded then
return end
i()
aw.Timer=av(1,j)end
task.defer(j)end
local cn,bc={},nil
function aw.CountFrames(i,j)
cn[i]=j or nil
if next(cn)==nil then
if bc then
bc:Disconnect()end
bc=nil elseif not bc then
local k,l,m=0,0,.25
bc=bf.Heartbeat:Connect(function(n)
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
az(cn)
if bc then
bc:Disconnect()end
bc=nil
if aw.Timer then
task.cancel(aw.Timer)end
aw.Timer=nil end
local bK=aR.."/setup.json"
local aC={TabOrder={},Folds={},FontFamily="Gotham",Pill=""}
local function bm()
if al(writefile)~="function"then
return end
pcall(function()
if al(isfolder)=="function"and al(makefolder)=="function"and not isfolder(aR)then
makefolder(aR)end
writefile(bK,bR:JSONEncode(aC))end)end
local function c8()
if al(readfile)~="function"or al(isfile)~="function"then
return end
pcall(function()
if not isfile(bK)then
return end
local i=bR:JSONDecode(readfile(bK))
if al(i)~="table"then
return end
for j,k in pairs(i)do
if al(k)==al(aC[j])then
aC[j]=k end end end)end
local function c9()
aC.FontFamily,aC.Pill,aC.SoundEnabled,aC.SoundVolume,aC.TabOrder,aC.Folds="Gotham","",true,.6,{},{}
if al(delfile)=="function"and al(isfile)=="function"then
pcall(function()
if isfile(bK)then
delfile(bK)end
if isfile(bT)then
delfile(bT)end end)else
bm()end end
function h:SetLanguage()
return true end
function h:T(i)
return i=="factory_reset"and"Factory Reset"or i end
local bL={{Name="Gotham",Font=Enum.Font.Gotham,Weights={400,500,700,900}},{Name="Builder",Font=Enum.Font.BuilderSans},{Name="Roboto",Font=Enum.Font.Roboto},{Name="Nunito",Font=Enum.Font.Nunito,Label=11},{Name="Ubuntu",Font=Enum.Font.Ubuntu},{Name="Source",Font=Enum.Font.SourceSans,Label=12},{Name="Titillium",Font=Enum.Font.TitilliumWeb,Label=12},{Name="Josefin",Font=Enum.Font.JosefinSans,Label=11},{Name="Oswald",Font=Enum.Font.Oswald,Label=12},{Name="Merriweather",Font=Enum.Font.Merriweather,Room=1.08},{Name="Fredoka",Font=Enum.Font.FredokaOne,Weights={400}},{Name="Mono",Font=Enum.Font.RobotoMono,Room=1.12}}
for i,j in ac(bL)do
j.Family=Font.fromEnum(j.Font).Family
j.Weights=j.Weights or{400,700}
b.Fonts[j.Name]=j end
local co={[100]="Thin",[200]="ExtraLight",[300]="Light",[400]="Regular",[500]="Medium",[600]="SemiBold",[700]="Bold",[800]="ExtraBold",[900]="Heavy"}
local function bM(i,j)
return Font.new(i.Family,Enum.FontWeight[co[af(ag(j/100+.5),1,9)*100]])end
local function da(i)
if i.Learned then
return true end
local j,k=pcall(function()
return b9:GetFamilyInfoAsync(i.Family)end)
if not j or al(k)~="table"or al(k.Faces)~="table"then
return false end
local l,m={},{}
for n,o in pairs(k.Faces)do
local p=al(o.Weight)=="EnumItem"and o.Weight.Value or tonumber(o.Weight)
if p and co[p]and not l[p]then
l[p]=true
ak(m,p)end end
if#m==0 then
return false end
table.sort(m)
i.Weights,i.Learned=m,true
return true end
local function b4()
local i=b.Current
local j=b.Fonts[i.font or aC.FontFamily]or bL[1]
local k=i.set.Weight or 500
local l=ai(900,k+200)
local m=j.Name..k
h.FontFamily=j.Name
if ay.Id==m then
return false end
ay.Id=m
ay.Bold,ay.Medium=bM(j,l),bM(j,k)
ay.Mono=if j.Name=="Mono"then ay.Bold else bS
ay.Room=(j.Room or 1)*(1+ae(0,l-700)/200*.08)
h.Scheme.Font=ay.Bold
return true end
function h:SetFontFamily(i)
local j=b.Current
if j.font and not self:_mayRestyle()then
return true end
aC.FontFamily=(b.Fonts[i]or bL[1]).Name
bm()
if j.font then
j.font=nil
b.Save()end
if b4()then
ao.Apply()end
bB()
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
local E=af(C/2,ai(C,i),j)
local F=l:ToLocal(aN:GetMouseLocation()).X
if F<x.X or F>y.X then
F=(x.X+y.X)/2 end
local G=E/2+ai(k*.8,(C-E)/2)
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
local M=bs(I,20,"ShadowTransparency",0)
M.AnchorPoint=Vector2.zero
local N=z and{bI(I,3),bI(I,3)}or{}
local O=aH()
local P,Q=t and 2 or 4,t and 4 or 2
local R,S=ae(1,aj(w[P]-A)),p
local T={F-E/2,A,F+E/2,A}
local U,V={0,0,0,0},{T[1],A,T[3],A}
local W=true
local X={Shell=H}
function X:Step(Y)
local Z=aj(T[P]-A)/R
V[P],V[Q]=W and w[P]or A,W and Z>.86 and w[Q]or A
local _=af(if not W then Z*1.1-.25 elseif D then Z*1.1 else Z*1.25-.12,0,1)
if W then
_=D and _^.6 or _*_*(3-2*_)end
V[1]=F-E/2+(w[1]-F+E/2)*_
V[3]=F+E/2+(w[3]-F-E/2)*_
local aE=false
for aF=1,4 do
local aI=V[aF]-T[aF]
if aj(aI)>.12 or aj(U[aF])>3 then
T[aF],U[aF]=am.Solve(T[aF],U[aF],V[aF],W and aF%2==0 and au.Move or au.Quick,1,Y)
aE=true else
T[aF],U[aF]=V[aF],0 end end
return aE and(W or aj(T[P]-A)>3)end
function X:Render()
local Y,Z=ag(T[1]+.5),ag(T[2]+.5)
local _,aE=ae(Y+2,ag(T[3]+.5)),ae(Z+1,ag(T[4]+.5))
local aF,aI=_-Y,aE-Z
local aO=aj((t and aE or Z)-A)
local aV=W and ai(28,aF*.34)*af(1.3-2*aI/p,0,1)or 0
local aW=ag(ai(ae(s,aV),aF/2,ae(aI,4))+.5)
local aZ=z and ag(aW*af(1-aO/6,0,1)+.5)or 0
local a1=t and Z or Z-aZ
O(m,"Position",c(Y+J,a1+K))
O(m,"Size",c(aF,aI+aZ))
O(r,"CornerRadius",ar(0,aW))
local a7=ag(af(1-aj(T[P]-A)/R,0,1)*18+.5)
O(L,"Position",c(0,w[2]-a1-B*a7))
O(L,"Size",c(q and o or aF,S))
O(L,"Visible",aI>26)
O(M,"Position",c(Y-20+J,a1-20+K))
O(M,"Size",c(aF+40,aI+aZ+40))
for bd,be in ac(N)do
local bn=if bd==2 then y.X-_ else Y-x.X
local bo=ag(af(ai(bn,aI*.5,k*(1-aO/4)),0,k)+.5)
be.Place(O,t and bu or ba,(bd==2)~=t,bo,Y+J,Z+K,_+J,aE+K,t and 4000 or aI+aZ)end
if not W and not X.gone and aj(T[P]-A)<=3 then
X.gone=true
task.defer(function()
H:Destroy()
if h.Unloaded or not n.Parent or n:FindFirstChildOfClass"UIScale"then
return end
local bd=a("UIScale",{Scale=1.025},n)
ad(bd,aa.Move,{Scale=1})
av(aa.Move.Time,function()
bd:Destroy()end)end)end end
function X.Fit(Y)
if Y==S then
return end
S=Y
if t then
w[2]=w[4]-S else
w[4]=w[2]+S end
R=af(aj(w[P]-A),1,R)
am.Wake(X)end
function X.Close()
W,m.Interactable=false,false
am.Wake(X)end
X:Render()
am.Wake(X)
return X end end
local aO,bN,a7,bx,cR,cS,aE,cp
do
local i="iVBORw0KGgoAAAANSUhEUgAABAAAAAEYBAMAAAAwjpnhAAAAG1BMVEX///////////////////////////////////8HBRbfAAAACXRSTlMAKFB9r+taqv8mVsscAAAcaUlEQVR42u1dPXPcRrY9AKmmI7vJQHa0DzMBxdA/wT/B8UbQBEOFJAPtWAHXYiDPMpCYPWqCITbZ2OvV5rIk59RXFTnBEPrYKlvBqCnZr5awDbygu9EXPRiSkvbVC3BPlaTRDNBfuH37nntvNwBGoxEEEsXbz/H7PoD5L/DbvQh5CiCQKI693x6YP3fNzaG51n5+HiF/acp4Zu59KFH88iV+vfMFfrv/OX5/RO4JJIo35NonpGz7+1tzz8sv8NsPX+LXb73flfl84Uv8+h1puzL//vIlfv27+f+8KeM7rw1N7n/Ic6DZYAFgAWCwADBYABgMBoPROD9AaDgm5biWAysAc4YHX/gSv/7jc/z+2PDSZ4bDWj45T+6134cR8n8Z7urz1GPz502E/IXhwPcNbz4m/DbwOOy3hHc/83iw/xvl8bb9T0g7Kcduav/ZBmAjkMECwGABYLAAMBgMBqNZfgDLH20s/LkXr6Yc9M4X+O17wmGPSRzbj5Nbnmzj2P809dgybfz8GanD5+AWlovD49m0jSBlpuTeecOv92mnSRv+1fD+sw3ARiCDBYDBAsBgAWAwGAxGs/wAln9Sf8D3hIsGJGa973HcZybv3HLcOZL37ue873u89iHh0Y89nqu8+9+QmL3ltD7/fenl9Nsyfib9+47EyZVpx5OG959tADYCGSwADBYABgsAg8FgMJrlB5gzPPQxyXn3Y+J2f/sPJrf8occzHxgO+oJwWspT52ti5ZRn+zw59PgsCMd+WbOHXnl10DJsLH3uc/z+lPD1fVJ3k/vPNgAbgQwWAAYLAIMFgMFgMBjN8gP4nPGxt0fd/mb3lz8l+e3HHk99bH6/4+W4/0zy6v14NuWxDzwui5oyvvX4scUFUi/No/c/0/bVceam9Z9tADYCGSwADBYABgsAg8FgMJrlB6Dn5f3Ly2/3c8gpz/X3nM8TDkrPvafxaHpGneXYNu/9ufkzK6ZOc9x9/k7rp5z8kbf//h7pI+XYTe4/2wBsBDJYABgsAAwWAAaDwWA0yw8wR/a9v/Ti1cfeeXr0vPwXJG7+xsulpzFoe6/dQ1+X8055bN25dqFXdt1+evrbQ+8sP//cvbCmrU3tP9sAbAQyWAAYLAAMFgAGg8FgNMsPQPPev4U7T+4F2QdPuaOfv055aUjO05vzeHJaw3mDmt9D8s69Z179LwjP9cu84J3JX/fePxvHf1Lzjr+m9p9tADYCGSwADBYABgsAg8FgMJrlBwi899/d9+LNlOs+IWfl7cOdcffkjHPyAu899995HHauJsf+Xg0Pfu7ltVfWMu9sv5+9c//pOXkXPL7c5P6zDcBGIIMFgMECwGABYDAYDEYz/QAK1fPzH3k81L5Pz+5RD2fw1JeGK//dy5m3efVPyD76hzX1Uj4czHh3H83lT0n7fiDv/rvr8XyF6vn+d0kdTe4/2wBsBDJYABgsAAwWAAaDwWA00w9wbN6P9y3c2fiPPa76xvDZO4TrWh7s55/freGyPxMO/Ii88/4ZaQPlqXM19aek3J+99/GlpC1PvDZa3v625rz+JvefbQA2AhksAAwWAAYLAIPBYDCa5wewPPMXkvNuuWpKeOYzwlN/IPnt/jv0Qo/bnhbLDma8n2+fNtKLy9+r2U8P0uYX5t/nXswepIy7mM4FaGL/2QZgI5DBAsBgAWCwADAYDAajmX4Aeg6ePUvugbfH3HJImvdel3d+l3DN0NsLb/mqPevumVe+5cnzpO7jGk79xIu5/+zlxd/zyg69WP63mH4nQBP7zzYAG4EMFgAGCwCDBYDBYDAYzfMDHHt72Z97+ef0d8slvyc8lvLZN+S8e1qG5bk23v2IxMPf1Jyb99iLx9PzDPdpBwgHp1z6qRdXD0m/7Dl5c9479prYf7YB2AhksAAwWAAYLAAMBoPBaJYfYK7mXfUvyBn4Kfk+RTWP/WXNeXtvzPf3yRn7d+Fy5S3nnSO5689r4uKUu77w9rTPezF3W/9bL/d+znvHXh2Xbnr/2QZgI5DBAsBgAWCwADAYDAajWX6AeRLbfl6TG3/f46D0jLv7hE9SjnqPxMSfeWfi75tr7B77O2SvuiJ1759SluXvT2e8Q8/W9fSUvfa0H03uP9sAbAQyWAAYLAAMFgAGg8FgNMsPQOPbL0gu+hyJZdPceMsv75D98288jhp4OfbPZuzDv1cT6647J4+CnqEPTMfE7Zn792e8/4/eQ7l1U/vPNgAbgQwWAAYLAIMFgMFgMBjN9ANQf4DNRX9qzsSn587TveePavLZQ8KjHxpO+v2MfHcbU39Yc/884bL++/vou/UsN35E8vRnvffvrfnuqXc+QJP7zzYAG4EMFgAGCwCDBYDBYDAYzfIDhF5M+njGO/AoB73v5dQfe7FwhWqcuu7d9ve9vezweLJ/Jj688uGV7b9b7wGJ1ytU3w0wT/jydw3vP9sAbAQyWAAYLAAMFgAGg8FgNMsPMF/DFe25+HXn2lNO/EvN/vSAvNvu6Zf49Z/kHXsK1f3pj8mf/RqOO0fi17QM+m69u6Revw4aU98nnN5/D2CT+882ABuBDBYABgsAgwWAwWAwGM3yA9iY+EvCh/3c+G9RjTtTruzz4NDLofc5qOWnD8hZeX83OesPPa5N75/3zu+/QM7YA6oxd8uL35L2+7F+G5f/oeH9ZxuAjUAGCwCDBYDBAsBgMBiMZvkBaGz5ey8f/iV5Px09D+9nw0lfkn/ve/ntc+S9efe8OLqC28P+xDsvP6w51y6oybu3mK/JnZ/33tt3z+PIdA//44b3n20ANgIZLAAMFgAGCwCDwWAwmuUH8PeX07ixf+68ve4t2eP+qGZ/vS2H5tfvexX78fjU47mhudeey3+ftIGeaQDC048Jx/7OO/+f5sS/8c7sb3L/2QZgI5DBAsBgAWCwADAYDAajWX6AeZKbrmoumPPOxT/28uK/q4l1W25613y+QPLn6f75fUzH4cu1ycu7rzvDz7ZvH9Xz9uYIP39EOLbv87C59U3uP9sAbAQyWAAYLAAMFgAGg8FgNMsPQHPj7bvujsk75uj+9pc1e9R9nmpz52ks3M+N9/nwI3JP6nHhlyQeTtuS1nDfhzUc+SmJx8/XtKPp/WcbgI1ABgsAgwWAwQLAYDAYjGb5Aea98+oUqjny9kz8CyT2TfPm7xLOmqKaGz9Hzqmb987he0HevXffe5ceCFd+a77zz8Xz4+j+2fl++22M/DnJk39Zc15f0/rPNgAbgQwWAAYLAIMFgMFgMBjN8gNcIDzXf7+dz0EfGK5p95q/Je+1u+PxUPruPHqvhT0nz49xBzNy5FOPH6ua32hM/rlp4y81+/ODGp7e1P6zDcBGIIMFgMECwGABYDAYDEaz/AD+u+hDbz+5fX/eY+8sPHpm/g/eu/Us6Jn5dz0eSnly3Tl6ATmnz56n9w+St3/s5fY/IvnuIcmz98/8V4QHz5MYfFP7zzYAG4EMFgAGCwCDBYDBYDAYzfIDXPgSv/7T5Lw/J3nvinDhl2R/+kMvt93msz8ke+OVx4ln7aNPCYdNPQ6sUN3/Tjn5vse1KY+ndRyTmD59D6CfD9Dk/rMNwEYggwWAwQLAYAFgMBgMBoPBYDQEQfmpmyXvXYr449S94vInr85V4AfUO6OOuhKrl4rYfKBX6ttEPPBKw+Bc3QC8C/WgTA3N9NfdwTnHVNdT7Z2I8QEPjgjAwnUcvG9Bqy3/XrEhARSHyXvce+7HP6OOup4sXAfw4469c6v8wV3ZkzhIILaQX6s2D+dpoNiauu7KH66VfxP0cZBUv+7n12oLrKlWbMia9tXdf17M25LXgZU4Oe0JifXF8svJNh3dln+vfjYILlVLXG1VbwSAFnCp0u2yN39aPHXkZ9QBrAPSv/Y6AHxmr+y4X5bLTkjgErABhGs71fGdMTBnU+zu4idplHtNmWqdqL15g7SNfCuB0LXGjEH4zeF7KwHrB+jIIq2rEVdatiUd9/yxtFYZ3SLFSuy1Uz8d7/lj6arf+yINYtqc8IapeBGITmn5hkShCuXVASzIAhe9azvA5MiNaFSMDZwf5DImKlgTspiQu0ULxeQI1c4BotuNvRqy8Xg8rj6FIdqLYRujqQGXQFcGXaeEg5phl4WyI0G/xaTSL4licqQQLH+oI0hEOBwijKfnmXsGladBBmkDxeFuRQIWJCYKqjhCQAWlBQBLsbcEHQ69KaFbIaLTG74gMflKFf1qHQDWcZhOd+Jg+/am7Z/AycAgRXlzvn0TFzs43E4DIjjF4fbtXnVqiNWtdnul69UxGAy8pTxLASD35mZcKAHRlkE7ni0A3V6Ew5sIb3Sn+rEDJOT/k6+2b/fHmJaVdxSADvIkq1MBHUx6qRm2/M846Gm4QRIbsjhMMFTk5nVMdmSugpMjfEqLKg42lVdHgCSrTFg72h3kvcqo976pTLt1s5rcrtQBLMg8iaY6+WMCZH82MtxB6maprTvKkKVhlCdIXN8ibWHspnRqdFoA0D51yIX+dbypJy5teOFfGwOegum1JSZJliL0a5kkHeRkmdBjMNh0c1f0+gbfxOcXABEVI2CoplWAzN2iPXJtd4O0IXGYANlNJ4ULMt8OMRpC3k7J9JTFYZLdVETcV7vdtRxQQXe1SzRnGAMiqujO7lZLBu2KkrENq9QBrGMkkFU7sYYddGOcYMF0VnQN4nLklAD2gFdAXLjBMWvrkIjtlQjFeKz8SSdWr5LBCwMAyAdZGgCIKipOBcjGqqALhqcCpTaydsdAuFaZjdsiwsiSGKHHQMRwc1dslWUFK/G5BWADPyVAdguXpgQgO/3+K9JYatlmOSTrGCHWM3vopqeQRQJkyq34V1rttgSggnbLiHqBWHcmRJ4462i1rf91XVp38jGkKmBB5gmQ+lIM0V4GrN4K2iXc4AcxCkBByFIAYqu/MxVQtXs4GPTH1QVzdau1tOLsmyKIgSirsfJ0dQNVlAuGbyYixuuxntnjo4p2jHI9LhvGKNNj0FkBdm0DO7Sg5fMKwKrMdwDgJA1u+DZa6jpSp+oiTOwgWT0kZJ4gyoE0QOYsvACvAGDPiXsEACNg6FZ+YNmoAIycqhYtFOODzbEzNIR0a2tGrch1jKYCXAKZXmYTxJgR/1qVwUp/C1jpb8nwqlsWIHrfxIAT2w4m2wmAQWXB1GzBt3A/6vejAAAUnVFJMNU6z2jN/2KkY3C7KsoZYozQkXqwojwRV2NEcA0UUWFX6d5mjUKvFwDRstOJ2oHdbtlC0/6LlwFoxYkaQpgd6Wcb4BUEMiAJYvK8A11MUX4hkI9fjxMgG7+emI6eINQqIJ8kIkLibLFBkg2G5aAbaRqOPJlakHmCGD4pUjhRZPkdE+h7tYFacpzYSf+GDC6RKkRklx5qGCy0tDVekqMCy7iiP96ozEoBFIhtyzVSdU7HBxRknljzWOAVwiUJhQQY6ukUwBHC7NYUHZ7hB+iUpmqWRstOpvsHibbyTQOXlgDRrtgxIQiv39syhEoBSPVllJLppYLYfyNT7cCtXWm0jOFWGCfbKM0da4shG25ITYJ1HcYHRurQK0PuO7sUoD52wjeo+GWqDlGip0MkWJBAsLZTim2HLD1by67a/BqAK5FdjDIlu+Y5hatRhQmkUy5IqE/OabIrKBl/hCLQzVOIITHJAWTqY2NTu6tPziMAIYCIrqdGrBda0B6alS2jbbN0tiFrFZTUxl5iL5N09Zx2QiawKtbei6FVAaRZHfyU6Ouym0YFlHVUV2htAUTZezhENbnJe71er2cHrgAu42ATF5GpchkmS0/oXA/XAGBXlfaoQhuTXq/XO0JLaysyerL6BBIE52ymRILlCEeGUCZIkGKwbUxLAHEOLJSKSYlzCYAol3GnxnEZr8cwFoF5DrvjI+PwGJ3eykL3Ss8kIgBx1SIqEMOqWK1utZgZK0BYvSSifMdelxm9KwvPriYKQOB/qqtUOeJBuRhrO1qcvkbGAGSeaEteGLU7ciXsWfp2GT/pD7dKXbSbQq8VtxUK51nsbiABLnYrjgFX0NnIESL/aznO/9ZcQsSEl11etlGD8ywtoa/Gy1H7y2ATQQcoSn/sYM84PM7wO2bmWWdKEK9FYS0ERdZJo2KJ9epUQDGyTRy566zXqDLJk4oCAJbajjGKXgwnACWhWnZ/z0ahWRCx2kJaQmF9Y9I+4hMn7kPbxB0cOl9GW+bI0rBNfRoFcB5drbVklgIjrTtlVq5mnRUznajF0I7Po1nCejVuzeuoOPjqHd3M2mbMq/PcrdSXSwHI0jC2KlZEzgwxKiCzFcdISlVsLGZRFW5bh7YAMkqtxYaUmVU7xDoM/Efd7/f7/Sjs9/v9vi09oKtvlRiKyAg4ACFPrPdnhxCSVGvjgjBFaVkP8WlEM5fU6ZEVwO7RQRLn3hhEdpAl0IveyS04XyqnqnGUfB0nGG5hKsrQ9S2YmoZ2YVzdQdcNYqY+iRPjDbBWlITME6T/5dYZaBPQGaOGJ5fXpVGc6DoGZYuCKjfcjIGli6W3XEFJYPhHICrqbL0aq8YNrfpYe4akx9k7GJXGW2CWr06AvDqXL/+BFN0C8Pp1AmSbnQhYsW1/ZXlgF6dHnjvIANyGKFshjJZR0jhNZC5MuChOxsmVdwgGrbbbbep3zLEMZGqKUIl2u92+dLo9tdRuy6Dd1n+3yiFRwaVYbJDVO4O0KjYEsa2cL8CyHaKK98o64rJFpo7QSFE2GAyU854n2MEasgQLOHGezBgQzsuVVTSKmeZJAKgwFlHhHGJZyQYTU0ppeouoqCjQqflbTA40wc92N8cKsWm7MgK32i77NMvnYgTNWJUKW+aJTSZ2EmRZChQJxCUMkLzDEhB4Ki/TXoR81tr4HhgiWNmSGJ19nbYCxLsGOOKchEky061JAuT4LAbEdechzLFciQlA5Y4FpGRl2cPKFl5ZfVuqXc0Gi9KMc0pBz8Re36UcYKV/w1csZKgnibZiq66IWgWQJ9Be8h0rU6aYwbYjgLtp/hUQFO+4BER5ipAGUZRc6S7KKQHIxr4FNi0dE4WlT44ALH1yhKClXJEACH8TSK2KLWCD3CLLjC9gIyCRR6uKcRmJqSMpW2TrCLp2ebLP9jK2tXtj5epxi0TmMiWvBovFWeaNxImS2opX9BmKKE+mJyiRP08PhHGCDEEbN0YJgO7iojZds7HR+gEQkD7NUAAjXImuBot2Wko6FeOKgOJEC+jZiQylEZh5xv2uQnuxxow8DwsYDBQGg8FAFfRak8Bxg4h0qWKL0q/auWFVgFksNN22qtiuwpkLvpZ17AXtdnul8jBkjtUbwBBYaoEqn9dYWsTrs0jAReCmKg6nbGXjDioc77XfaRqQecGIIgGwCSBciQHRXgR0YN/EkPcQ4zK2bZ+CWQpARFhaLOkRMudDdHYBhq8oM3pXFuBws6qzzo2s6uwvVdOqxORgk4SuRZQnVsVmpV9VGhY4LJ/XHmLY67SP2V9qTR1FORWsv07ITLTCGNmfAeBHMii3UyDfPqMnKgCy/lcJWV1kxUpAjeWgp09v0/3noPeVDpaMFfTSg2JysO3bo3m9DqIKoAOUSXAZJHa3PZGEArKdd3lcswUg643HlNW8CxG05lFGQt0tTLaTjIauMQJOFFDsOH4PVZqAeUL8BfY6q9uF77HRIzw+8rSx0oN4snk0OagMzO54fGYmnQsBRZ6ZMqIzVc96/R2xcaecD9mgP07DGFEx/mo78Y0qJ9LUdivtVKMADsZjS49LP5/odnsRmfLCxmuKDxIAYDB4L2tPBaZqgdSNyIKZcFlqu6otf61i3Zy2JqBzumvtoK9bMI+26mC2dWSDwV+RVBz2KhvjIoDs9nbi9+7MnpQhoAXPdC15cFLz3ZQAkB8Ge4DA4WBKa14kgXfi0xGeAsgT12w7BmKr3aapYmKj3W63L8UfqgFq3NYAsNrv9/v9r9GPvbZW5k15Yxldv+wijhdpP7WKdeaLZYERpQWXYn2dsGkAiqomEsFHnPsm2iB97/2PZZTpsnmIU0vP7BkL532KTx9RragETWKQfuzIKgAqh0bL6nXBLmcS6Ghba/k/IQA1KMnKJWeiW9nQrdXzRuqyAxsJIa6+oFTtq3+KAaD7p26H2BthnKUg6QxZGizHxq1nSjFzUxge/grU7CAKABLYwxrE1fcRAGuZOAurGl4x/K8yY203Nqx4RGVHTIA9nKE1p+UO6CCpKoAaWZLFmC5nIsJkPB4jjKl35T0FYNqv4QYg0KuMS/Jcbbn2Z0poz6v1/JI0rb1y9oatRWMVt8s1TESAxBA5CbcPES53Y9HdKL0IZoy0M995lyGQVRWAoUrh0nupgD29+IelRNUuPYUzEULblI+kSVZdKPOcF9rtNT2iNY8lCD3jE5bFmHKnFEApJ/KkzEfN1MW4g3x7MBikWBZr/xcawOaFblqFXSbpWJ6dqTCGCoEoh4gM1w6dhrOSq7nSstVhxp3ewRgKHYyGWL5SWncI2ytbbenSj0i2S1mHUZlEAWRKaLIUv98acKIWAGCtfGRJdenJTC0L9qu1ogxgjK33aWx0wTrwKaBEXNRJGs1iKaPKC3ZFiacVQKmfqFZS4YoRkyHCLZl/qACIM4lgmQ9OtnTcwjL2EAtk6NhAKRH7Uq3sjidjFQAoxuPJNTMRonywmegobFgmU2aGVI1L2nPLrRCkDoSeBaDCGNhNpvPuzm3QrgELMp/hA02nHlhRUtxBihUZbiEf6JQ1IQtjudSa1rSFQ3ymx3Tdcp5oWgGUqaoqpF/BTJIsBc72ugKhZ8j5j9wTANmhXhwAGKa4FOvdAaNy3oRXCyx3kK5GNlBKxb4U2cH2QAVAdDIYbJcDPEIGKB00K2vPNseqmBwMyNy0mXuuDgAxEmoBWFthFWfmiAR0ESUD+mklAfXkiNr99j97Ni113VkjIwz1AjQqKe5Pt6YWkXrBskm+HZf5OK0AgEyPAc0myDaVzdHbPSrG5/AGzQMFVvrAR33o/Cgz6Fci48cmW88yfKa/IVM6G24Fy3Z3gJ2e15fW1CdRsdByk3MGo9y7Hv+NSFmW6mp3fddK5jOnW9eXrm5ry+Mn6o2pUoACn8UJRIua2LUO0uRr3a0+Kq7uLI3W/pskoOI2vel2KY3yxjUAV8rEgABAtrlVuz1S1hpbFREdboU3rokNEjiR0woAuLm1dHW7OrJZv76ppwlApqTvtaw208lsSiZHXgrdVnjjjaSB4xMllwAELZoMQzTAx/RpLG9QNTMkee2narATJZe+OQ56slpHsFG5K0ujlavBojd5lrukb2mlN1Sz6/Z8un62Jr11Pfzm9fGiJLKYANmm3rlrB/jTdQDJ1/LfdWMiqa61Y+pStS5u1HgfszRa+ub1h53yEwK4SeouDqd1vxOxoRua187S2kQoq/s4bYllacZBPf05U6GsuFOce7vIT9VgNxUCGUhSB4C9QFbvGqLiPdfdCd2+gBYNcpnfJ5X2+CXWSuMRgqWWxGSnbDuNr6hU2/aySFBM7Voww628RSCULuM6S8PaMOpuimBJFskHCECA/wC6bX/X7/m3h4ut6R3D5/Q419QxvalaTOvhK9Sxe9bW6vpt2lNYbQFndGThOn7cgdhCr+bHK1HvtDGdOUqrLbLt/f9NAD7ogIipExneodrpOmpK6055aWlO5uA9+nbOtkw3ZDCzvOl2V7+ZOUoixgAMBoPBYLw7/hdvjxLdpBWLygAAAABJRU5ErkJggg=="
local j=aR.."/sheet1.png"
local k,l,m
k,l,m,aO=1024,6,40,40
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
if al(getcustomasset)=="function"and al(writefile)=="function"and al(isfile)=="function"then
pcall(function()
if not isfile(r)then
if al(isfolder)=="function"and al(makefolder)=="function"and not isfolder(aR)then
makefolder(aR)end
writefile(r,al(s)=="function"and s()or q(s))end
local u=getcustomasset(r)
if al(u)=="string"and u~=""then
t=u end end)end
return t end
local r=aR.."/cell1.png"
local s="iVBORw0KGgoAAAANSUhEUgAAACAAAAAgBAMAAACBVGfHAAAAMFBMVEX///////////////////////////////////////////////////////////////9Or7hAAAAAEHRSTlMAESIzRFVmd4iZqrvM3e7/dpUBFQAAAGlJREFUeNrdkbENgDAQA50oJUNkFAZCsBKjUDEKLR0FBUeDlE8eiR6XZ+nltwOqFdUKWPNjDoBgK+4I4uoLSDvisAcmxGJBR9RswSmRqxSoCYYL9i9Qv6+o3oIkV+FLyW4GN1QzZfhc/wZ2pjY3TCUjrwAAAABJRU5ErkJggg=="
local t
function b.Cells(u,v,w,x,y)
if t==nil then
t=bN(r,s)end
if not t then
return end
local z=g(a("ImageLabel",{Name="Cells",BackgroundTransparency=1,Image=t,ScaleType=Enum.ScaleType.Tile,TileSize=ah(1/v,1/w),Size=ah(1,1),ZIndex=x},u),{ImageColor3=function()
return f.PaneMid:Lerp(f.Deep,.72)end})
if y then
an(z,y)end end
function a7()
if p==nil then
p=bN(j,i)end
return p end
function bx(u,v)
if not a7()then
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
return ab((w-1)*aO,l*m)end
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
function cR()
return u"Toggles"end
function cS()
return u"Sliders"end
aE={live={},connection=nil}
local v=12
local w=.42
function aE.Stop()
if aE.connection then
aE.connection:Disconnect()end
aE.connection=nil
az(aE.live)end
function aE.Release()
for x in pairs(aE.live)do
x.hovered,x.held=false,false end end
function b.Grain(x,y,z,A,B,C,D)
local E=a7()
if not E then
return nil end
local F=g(a("ImageLabel",{Name="Pixels",BackgroundTransparency=1,Image=E,ImageRectOffset=ab(B,0),ImageRectSize=ab(z*m/A,m),Size=c(z,A),ZIndex=y},x),D)
a("UIGradient",{Transparency=C},F)
return F end
b.ENDS=aX(0,0,.28,1,.72,1,1,0)
function b.Faint(x)
return x+(1-x)*.4*(f.Calm or 0)end
function b.Lit(x,y)
return function()
if x.Disabled then
return aM(f.Glyph:Lerp(f.Deep,.35))end
if x.Risky then
return aM(f.Danger:Lerp(as(),.28),f.Danger)end
return y()end end
function b.RiskyText()
return f.Danger:Lerp(f.TextPrimary,.3)end
local x=aX(0,.75,.5,.3,1,0)
function cp(y,z,A,B)
local C=a7()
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
local H=aH()
function G:Draw()
if not C then
H(E,"Offset",ab(self.phase%l/l*.25,0))
return end
local I=ag(self.phase)
local J=(1-B+.2*self.glow)*self.shown
local function K(L,M,N)
H(L,"ImageRectOffset",ab(self.from,M%l*m))
H(L,"ImageTransparency",1-ag(ai(1,J)*N*40+.5)/40)end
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
self.brake=(self.stop-self.phase)/ae(self.pace,1.5)end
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
if aE.live[G]then
return end
aE.live[G]=true
if aE.connection then
return end
aE.connection=bf.Heartbeat:Connect(function(J)
J=ai(J,.1)
local K=os.clock()
for L in pairs(aE.live)do
if not L:Step(J,K)then
aE.live[L]=nil end
L:Draw()end
if next(aE.live)==nil then
aE.Stop()end end)end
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
if J and aN:GetLastInputType()==aJ.Touch then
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
local cT,bO,cq
do
cT=aP"SoundService"
local i="rbxasset://sounds/electronicpingshort.wav"
local j=22050
aC.SoundEnabled=true
aC.SoundVolume=.6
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
q=ae(q,aj(P))
r+=1
if r%2500==0 then
task.wait()end end end
local v=buffer.create(44+o*2)
buffer.writestring(v,0,"RIFF    WAVEfmt                     data")
for w,x in pairs{[4]=36+o*2,[16]=16,[20]=65537,[24]=j,[28]=j*2,[32]=1048578,[40]=o*2}do
buffer.writeu32(v,w,x)end
for w,x in ac(s)do
buffer.writei16(v,42+w*2,ag(x/q*23000*ai(1,(o-w)/100)))end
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
if h.Unloaded then
return end
local t=a("Sound",{Name="FishyUI_"..p,SoundId=s or i,RollOffMaxDistance=0},cT)
t:SetAttribute("Speed",s and 1 or r[4])
bO[p]=t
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
aC.SoundEnabled=self.SoundEnabled
bm()end
function h:SetSoundVolume(p)
self.SoundVolume=af(tonumber(p)or.6,0,1)
aC.SoundVolume=self.SoundVolume
bm()end
function h:PlaySound(p)
at(p)end
function cq()
h.SoundEnabled=aC.SoundEnabled~=false
h.SoundVolume=tonumber(aC.SoundVolume)or.6 end end
local a1,b5,aV,b6,cU,cV
do
local i="iVBORw0KGgoAAAANSUhEUgAAAhwAAAAwAgMAAAAnYUuLAAAADFBMVEX////////////////1pQ5zAAAABHRSTlMAWqr/q1J2EgAABHBJREFUeNrtmLFv20YUxn9HMaJkDWYBB1DaoNKgpV3UApmtC9A/oEMSoJ08ZCjQRf+AIyZTt6p7Bi0BAmXJkG4xdDCQAt1YFOhSDQLaIiqQgYNS0Qql63BHi6I9KJabGKgfIPL4ESS/e+97794JLu3SNrKrt9LRlS9PYu/Milp3zUgMFjKP4f7Hn69N7GCg9cKMKlqP8tiWPjqnDzr9fr/f7wc5uDM3Z08/+lqHBvr723kOE4NjzxS7xe5GE9daa60nOVhrezuGprmppVjkME+/SZ9sTmrxBt6gbgalHH70mfHQ3nfwa9lASn8erGLV2ZXrW+YJH38jrdwzp4P0uiIBCtG2AjAeGEigEMG2WsU6IWJgxNuaNJNNeBys0IFmAFAJvRFAIQZoKsALzS+LLYBmeC5xyVtXAexEyQ5AaQwwrANEkKxizgIY+gAMH74cb8SjEjz72BkdA7sKoB4sXAB3BBD7aaXwDVZQxD6IGIh3AHjdntU34uHe/OKDm34KlKcm2oedFwB15UgR6FKWR13h+ugSlF4Bi5w8ixKETWFHrq+Potwri26qDxvtuRd2AFpGKQmwHYATAS1wAkigosAGa2nbIXiRFf1ofX/MVG+q28fyaAM4b+BpALRIGtUIlX2mBYsAVFrU1eorkwZULY9G9Yw6tfIQMYyMT2flvTbChiS7nIiUglitp9My7PXsrIpvwWNHSCM1eSyP0giSOqDRD+4pFOAr0C6gQcgTbvjk7rVvAFgcStEJ7KzuB+vz+LTYfQzgPIPGEJO2Ng8k9KZmyr4CbekWuwbLyHBZT9vd4iwVfW/vDHEpp/KgHpzMAwlw5ZR3tHLXw0bVVpLGcFxdn8dPs/Yt61ArD1oK9AsjgL2y8cMuwP2lLjUk/vJNEZFNnGn5WB7tWfEMdb0ZVuziOccJ6AD7iHlHsg8iAWhJ2Df1fd+mpTDlfKtb7KUti21OnDl0grfnUZnY6uHE6UqzizephTwHbwJQC2HX8HgOhQn2sGJNu9BUJlBbr4K4QB+4Yxxq5WGmOJIgcIdjHwnuK4BXfpqnSNAlbFFdFYiVhzuEsb8uD3E7FeHi0MqjFIFJ3Egetmc9JwH39W3A8SGSCnASWDhAI8q/dGoDNG3DrLduXITWWst7Zu22TZjCCylMoKZIWw/Tt0VQUxQUhcj0HwwCzsOy/UcltJko8UJEki4QlRF4hkeYxajFeLZ5rnS90dlZrNaIf+wy03rArI0WEFcBGiM4ugPAkyzG2OtfTUyJuHH3++om/sj3hZmL/ZUecLmwLDEx0PoHk6WteLO+sGX8nZzC4wCT/848t6dYYlv6yJaITfvT0/YNHbOnSVb3Ddy9dmIvgWtqyqb9qcsfTwD4LYs+NSnwGhh7j3589IuBv/rwAeSwBMZ1gN8fvnx83pvKZW5k95DH9TqLASLa/IvidPh2mhvw0Z/8dd3W65/tbiuDAUj1bv93EPI9/u9waf9r62g9uQAHtNbJBTg4FyQslzwuKI8AYt7/4aLYv/Gcw74ZhNS5AAAAAElFTkSuQmCC"
local j=aR.."/symbols2.png"
local k={"keyboard","check","triangle-alert","circle-x","bell","info","search","grip","chevron-down","chevron-up"}
a1,b5=27,10
local l
local function m()
if l==nil then
l=bN(j,i)end
return l end
function aV(n,o,p,q,r)
local s,t
local u=table.find(k,o)
if u then
s,t=m(),ab((u-1)*aO,0)else
t=bx(o,p or"")
s=t and a7()end
if not s then
return nil end
return a("ImageLabel",{Name="Icon",BackgroundTransparency=1,Image=s,ImageRectOffset=t,ImageRectSize=ab(aO,aO),ScaleType=Enum.ScaleType.Fit,AnchorPoint=ab(.5,.5),Size=c(q,q),ZIndex=r},n)end
function b6(n,o,p)
local q=aV(n,"chevron-down",nil,15,o)
if not q then
local r,s=cQ(n,o)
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
q.ImageRectOffset=ab((table.find(k,r and"chevron-up"or"chevron-down")-1)*aO,0)end
if u or not h.Toggled then
ad(q,aa.Now,{Size=c(15,15)})
return w()end
ad(q,aa.Press,{Size=c(15,1)})
av(aa.Press.Time,function()
w()
if v~=s then
return end
ad(q,aa.Move,{Size=c(15,15)})end)end,q,{q},"ImageColor3"end
function cU(n,o)
local p=aV(n,"check",nil,14,o)
if not p then
local q,r=c7(n,o)
return r end
p.Position,p.ImageTransparency=ah(.5,.5),1
g(p,{ImageColor3=aG})
return function(q,r)
if r then
p.ImageTransparency=q and 0 or 1 else
ad(p,aa.Hover,{ImageTransparency=q and 0 or 1})end end end
b.BAR_CELLS=a1
function b.Bar(n,o,p,q)
local r=m()
local s=a(r and"ImageLabel"or"Frame",{Name="Bar",BackgroundTransparency=1,ZIndex=o},n)
if r then
s.Image,s.ImageRectOffset=r,ab(0,aO)end
g(s,{[r and"ImageColor3"or"BackgroundColor3"]=p})
return function(t,u,v,w,x)
q(s,"Visible",u>0)
q(s,"Position",c(0,t))
q(s,"Size",c(u*(w+2)/v-2,4))
if r then
q(s,"ImageRectSize",ab((u*b5-2)*2,8))end
q(s,r and"ImageTransparency"or"BackgroundTransparency",x)end end
function cV(n,o,p)
local q,r=a1*b5,aH()
local s=a("Frame",{Name="Fuse",BackgroundTransparency=1,Size=c(q,4),ZIndex=p},n)
local t,u=b.Bar(s,p,"TextMuted",r),b.Bar(s,p,function()
return o end,r)
t(0,a1,a1,q-2,.78)
return s,function(v)
u(0,v,a1,q-2,0)end end end
local bP,aZ,cr,cs,aI,bQ,bn,ct,cu,cv,cw,cW
do
bP={}
aZ={}
aZ.__index=aZ
local i={Frame=true,Card=true,Container=true,Instance=true,Holder=true,Page=true,Scroller=true,Button=true,Label=true}
function cr(j)
local k=setmetatable({W=j,Built=false,Queue={},Tracks={},Scope=cY(true)},aZ)
k.Meta={__index=function(l,m)
if not i[m]or k.Built then
return nil end
k:Build()
return rawget(l,m)end}
return k end
function aZ:Mount(j)
if self.Built then
local k=a9
a9=self.Scope
local l,m=pcall(j)
a9=k
if not l then
error(m,0)end
return end
ak(self.Queue,j)
if not self.Scope.hidden then
self:Schedule()end end
function aZ:Schedule()
if self.Built or self.Scheduled then
return end
self.Scheduled=true
task.defer(function()
self.Scheduled=false
if not self.Scope.hidden and not h.Unloaded then
self:Build()end end)end
function aZ:Build()
if self.Built or h.Unloaded then
return end
self.Built=true
local j,k=self.Queue,a9
self.Queue,self.Building=nil,true
a9=self.Scope
for l,m in ac(j)do
local n,o=xpcall(m,debug.traceback)
if not n then
warn("[FishyUI] could not build a control: "..tostring(o))end end
self.Attach()
a9,self.Building=k,false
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
local v=aj(s.Width-t)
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
function aZ:Track(n,o,p)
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
function aZ:CatchUp()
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
function aZ:Shown(n)
if self.Scope.hidden then
self.Waiting=self.Waiting or{}
ak(self.Waiting,n)else
task.defer(n)end end
function aZ:Seen()
return self.Built and not self.Scope.hidden and self.W.Holder.Visible end
aI={}
aI.__index=function(n,o)
local p=aI[o]
if p~=nil then
return p end
local q=rawget(n,"Host")
if not i[o]or not q or q.Built then
return nil end
q:Build()
return rawget(n,o)end
function bQ(n,o)
return setmetatable({W=n,Host=o,Order=0},aI)end
function aI:Mount(n)
self.Host:Mount(n)end
function aI:Control(n)
if self.W.Found and n.Type~="Label"and n.Type~="Stats"then
ak(self.W.Found,{n,self})end
return setmetatable(n,self.Host.Meta)end
function aI:NextOrder()
self.Order+=1
return self.Order end
function bn(n,o)
return a("UIListLayout",{Padding=ar(0,o),SortOrder=Enum.SortOrder.LayoutOrder,HorizontalAlignment=Enum.HorizontalAlignment.Center},n)end
function ct(n,o,p)
o.MouseEnter:Connect(function()
local q=p()
if q and q~=""then
n:ShowTooltip(o,q)end end)
o.MouseLeave:Connect(function()
n:HideTooltip(o)end)end
function cs(n,o,p,q,r)
local s,t=0,aH()
local function u()
if s==0 then
return end
local v,w=aD(p.Text,13,Enum.Font.GothamMedium)*1.04+12,s
local x=r()
local y=v+x<=w
local z=ag(y and ai(w-v,ae(x,w*.52,104))or w)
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
function cu(n,o,p)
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
u=a("Frame",{Name="Accessories",BackgroundTransparency=1,AnchorPoint=ab(1,.5),Position=d(1,0,.5,0),Size=ah(0,1),AutomaticSize=aB.X,ZIndex=3})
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
function cv(n,o,p)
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
local s=cL(q)
local t=not s and bx(q,p)
local u=13
if s or t then
local v=g(a("ImageLabel",{AnchorPoint=ab(0,.5),Position=d(0,0,.5,0),Size=c(16,16),BackgroundTransparency=1,Image=s or a7(),ScaleType=Enum.ScaleType.Fit,ZIndex=3},r),{ImageColor3="Accent"})
if t then
v.ImageRectOffset,v.ImageRectSize=t,ab(aO,aO)end
u=24 else
local v=g(a("Frame",{AnchorPoint=ab(0,.5),Position=ah(0,.5),Size=c(4,13),ZIndex=3},r),{BackgroundColor3="Accent"})
an(v,2)end
local v=g(aq(r,{Text=p,TextSize=14,Position=c(u,0),Size=d(1,-u,1,0),ZIndex=3}),{TextColor3="TextPrimary"})
return r,v end
local function o(p,q,r)
local s=a("Frame",{Name=q,Size=d(1,0,0,0),AutomaticSize=aB.Y,LayoutOrder=r},p)
bJ(s,e.CardRadius)
a("UIPadding",{PaddingTop=ar(0,e.CardPadding),PaddingBottom=ar(0,e.CardPadding),PaddingLeft=ar(0,e.CardPadding),PaddingRight=ar(0,e.CardPadding)},s)
bn(s,9)
return s,s end
function cw(p,q,r,s,t,u,v,w,x)
local y=bQ(p,q)
y.Name=s
local z,A,B=string.format("%s/%s/%s",p.Info.Title,tostring(q.Name),s),nil,nil
while q[z]do
z..="+"end
q[z]=true
y.Visible=v~=false
y.Collapsed=w==true
if aC.Folds[z]~=nil and not x then
y.Collapsed=aC.Folds[z]end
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
F,G=b6(D,3,"TextMuted")
G.Position=d(1,-7,.5,0)end
local G=a("Frame",{Name="Content",BackgroundTransparency=1,Size=d(1,0,0,0),AutomaticSize=aB.Y,LayoutOrder=3},C)
bn(G,e.ElementGap)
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
K=bE(au.Move,1,1-M,function(N)
G.Visible=N>0
G.ClipsDescendants=N<1
G.AutomaticSize=N<1 and aB.None or aB.Y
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
aC.Folds[z]=if y.Collapsed==(w==true)then nil else y.Collapsed
bm()
at(y.Collapsed and"ToggleOff"or"ToggleOn")end)end
A.Parent=r()end)
return y end
function cW(p,q,r,s)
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
bb(u,9)
w=a("Frame",{Name="Lens",BackgroundTransparency=1,Position=d(0,0,0,3),Size=d(0,0,1,-6),ZIndex=3},u)
x=bw(w,a6(w,7,3,false,true),{Axis="X",Width=0,MaxStretch=16,StretchPerSpeed=.04,Squash=2,PressX=0,PressY=0})
t.Card=C
C.Parent=r()
q:Track(u,function(D)
y=D
return B end)end)
function t:AddTab(C)
local D=bQ(p,q)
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
local E=a("Frame",{Name="Tab_"..C,BackgroundTransparency=1,Size=d(1,0,0,0),AutomaticSize=aB.Y,LayoutOrder=3,Visible=t.ActiveTab==D},v)
bn(E,e.ElementGap)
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
function aI:AddDependencyBox()
local p,q=self,self:NextOrder()
local r=bQ(self.W,self.Host)
r.Dependencies,r.Within={},self
local s=nil
local t
self:Mount(function()
t=a("Frame",{Name="DependencyBox",BackgroundTransparency=1,Size=d(1,0,0,0),AutomaticSize=aB.Y,LayoutOrder=q,Visible=s~=false},p.Frame)
bn(t,e.ElementGap)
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
function aI:AddLabel(p,q)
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
w=g(aq(nil,{Name="Label",Text=t.Text,FontFace=ax,TextSize=13,RichText=true,TextWrapped=true,TextTruncate=aL.None,TextYAlignment=Enum.TextYAlignment.Top,Size=d(1,0,0,0),AutomaticSize=aB.Y,LineHeight=1.15,LayoutOrder=u}),{TextColor3="TextSecondary"})
t.Instance=w else
x=cu(self,u,true)
w=x.Label
w.Text=t.Text
t.Instance=x.Row end
if not v then
t.Instance.Visible=false end
t.Instance.Parent=self.Frame end)
if not s.DoesWrap then
cv(t,self,function()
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
function aI:AddStats(p,q)
local r,s=nil,p
if al(p)~="table"then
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
I={Name=g(aq(E,{Name="Name",FontFace=ax,TextSize=13}),{TextColor3="TextSecondary"}),Value=g(aq(E,{Name="Value",TextSize=13,TextXAlignment=ap.Right,TextTruncate=aL.None}),{TextColor3="TextPrimary"})}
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
local R=aD(N.Shown,13,Enum.Font.GothamBold)+6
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
O.Bar=O.Bar or b.Bar(E,3,bl,D)
O.Bar(J+21,T,L,C,s.Max and 0 or ai(.6,(M-1)*.2))else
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
local O=al(L)=="number"and L==L and aj(L)<math.huge and L or nil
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
az(v.Values)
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
a("UIGradient",{Rotation=t==0 and 0 or 180,Transparency=aX(0,1,1,.3)},u)end
local t=g(a("Frame",{AnchorPoint=ab(.5,.5),Position=ah(.5,.5),Size=c(4,4),BackgroundTransparency=.15},s),{BackgroundColor3="Accent"})
an(t,1)end
function aI:AddDivider()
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
function aI:AddButton(s,t)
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
g(a("UIGradient",{Transparency=aX(0,0,1,.2)},L),a0("Buttons",90))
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
ad(G,aa.Hover,{TextColor3=R and aG()or r.Text(E)})
if M then
M.ImageColor3=R and aG()or r.Light(E)end end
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
local r=g(a("Frame",{Name="Switch",Size=c(i,j),LayoutOrder=1000,ZIndex=3}),{BackgroundColor3="Field",BackgroundTransparency=cO})
ao.Corner(r,m,"SwitchCorner",m)
local s=g(a("UIStroke",{},r),{Color=bH})
local t=b3(r,k,nil,6)
ao.Corner(t,n,"SwitchCorner",m)
local u,v,w
local x=b.Lit(q,cJ)
local function y()
u=ck(r,4,x,"Toggles")
v=u:FindFirstChildOfClass"UIGradient"
ao.Corner(u,m,"SwitchCorner",m)
u.Size=ah(1,1)
u.BackgroundTransparency=1
w=cp(u,5,cR,.1)
w.from=64
w.Label.Size=c(20,20)
w:Fit(26)
w:Draw()end
local z,A,B=q.Value and 1 or 0,0,0
local C=aH()
local function D()
local E=ai(6,aj(A)*1.2)+B*5
local F=l+(k-l)*z
local G=F-2*z+E
local H=F-ai(3,E*.3)
local I=j/2
local J=I+(i-j)*z+(.5-af(z,0,1))*B*5
C(t,"Position",c(J,j/2))
C(t,"Size",c(G,H))end
local E=bE(au.Move,au.Give,z,function(E,F)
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
a4(K,function(S)
local T=S-O
if N<-8 or N>i+8 then
return end
if not P then
if aj(T.X)<5 or aj(T.Y)>aj(T.X)then
return end
P,I.sliding=z-T.X/L/Q,true
R=K.UserInputType==aJ.Touch and r:FindFirstAncestorWhichIsA"ScrollingFrame"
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
local s=a("Frame",{Name="Checkbox",Size=c(20,20),LayoutOrder=1000,ZIndex=3})
bb(s,7,true)
local t=b.Lit(r,cJ)
local u=ck(s,4,t,"Toggles")
u.AnchorPoint,u.Position=ab(.5,.5),ah(.5,.5)
ao.Corner(u,7,"ButtonCorner",9)
local v=u:FindFirstChildOfClass"UIGradient"
local function w()
return r.Value and(r.Disabled and.6 or 0)or 1 end
local function x()
return ah(r.Value and 1 or.6,r.Value and 1 or.6)end
local y=cU(s,5)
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
function aI:AddToggle(q,r)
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
y=cu(self,w)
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
if u.Disabled or not aT(E)then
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
cv(u,self,function()
return y end)
if q then
h.Toggles[q]=u end
return u end
function aI:AddCheckbox(q,r)
return self:AddToggle(q,bZ(r or{},{Checkbox=true}))end end
local b7
do
local function i()
return ao.Get("SliderHeight",20)end
local function j()
return ag(i()/2)end
function b7(k)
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
z=ae(aD(q(n.Min),12,Enum.Font.GothamBold),aD(q(n.Max),12,Enum.Font.GothamBold))+14
if not t then
return end
x=ae(62,aD(n.Text,13,Enum.Font.GothamMedium)+10)
y=ae(46,z)end
A()
local B=g(aq(u,{Name="Label",Text=n.Text,FontFace=ax,TextSize=13,Size=t and d(0,x,1,0)or d(1,-z,0,18),ZIndex=2}),{TextColor3="TextSecondary"})
local C=g(aq(u,{Name="Value",TextSize=12,FontFace=bq,TextTruncate=aL.None,TextXAlignment=ap.Right,AnchorPoint=ab(1,t and.5 or 0),Position=t and d(1,0,.5,0)or d(1,0,0,0),ZIndex=2}),{TextColor3="TextPrimary"})
local D=g(a("Frame",{Name="Tube",AnchorPoint=ab(0,t and.5 or 1),Position=t and d(0,x,.5,0)or d(0,0,1,0),Size=d(1,-x-y,0,v),ZIndex=2},u),{BackgroundColor3="Field",BackgroundTransparency=cO})
ao.Bind(a("UICorner",{},D),b7)
g(a("UIStroke",{Transparency=.78},D),{Color=bH})
local E=b.Lit(n,c0)
local F=ck(D,3,E,"Sliders")
ao.Bind(a("UICorner",{},F),b7)
local G=cp(F,4,cS,.1)
local H=b3(D,v-4,nil,6)
ao.Bind(a("UICorner",{},H),k)
local I,J
local K=aH()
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
O=aD(Q,12,Enum.Font.GothamBold)+4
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
I=g(aq(D,{Name="Bubble",Text=N,TextSize=11,TextTruncate=aL.None,TextXAlignment=ap.Center,AnchorPoint=ab(.5,1),Size=c(O+12,20),BackgroundTransparency=0,ZIndex=8}),{BackgroundColor3="Accent",TextColor3=aG})
an(I,6)
J=a("UIScale",{Scale=0},I)end
ad(J,R and aa.Enter or aa.Exit,{Scale=R and 1 or 0})end
local R=a("TextButton",{Name="Hitbox",BackgroundTransparency=1,Position=c(0,-4),Size=d(1,0,1,8),ZIndex=10},D)
local S=aH()
local T,U=false,false
local V,W
local X,Y=0,0
local Z=0
local _,aF=0,0
local aW,bd=0,0
local be,bo=0,0
local by=0
local function b8()
local cx=w+4
local cy=ag(cx*(1-X)+.5)
K(F,"Size",d(X,cy,1,0))
G:Fit(X*by+cy,v)
local cz=ai(4,aj(Y)/160)
local db=(X>.5 and 1 or-1)*be-math.sign(Y)*cz/2
K(H,"Position",d(X,cy-cx/2+db,.5,0))
K(H,"Size",c(w+aW*3+cz-be*2,v-4+aW*2-cz*.3+be))
if I then
K(I,"Position",d(X,cy-cx/2,0,-5))end
for dc,dd in ac(L)do
local de=dd.Pct<=X+.001
dd.Lit=de
S(dd.Frame,"BackgroundColor3",de and f.Knob or f.Glyph)
S(dd.Frame,"BackgroundTransparency",de and 1 or.6)end end
s:Track(D,function(cx)
by=cx
return b8 end)
local cx
if t then
s:Track(u,function(cy)
cx=function()
local cz=ag(af(cy-y-52,0,x))
K(B,"Size",d(0,ae(0,cz-8),1,0))
K(D,"Position",d(0,cz,.5,0))
D.Size=d(1,-cz-y,0,v)end
return cx end,true)end
local function cy()
A()
if cx then
cx()elseif not t then
K(B,"Size",d(1,-z,0,18))end end
local cz=v
local db=ay.Room*a_()
ao.Bind(u,function()
v,w=i(),j()
u.Size=d(1,0,0,t and ae(e.RowHeight,v)or 22+v)
if db~=ay.Room*a_()then
db=ay.Room*a_()
cy()
local dc=N
if dc then
N=nil
P(dc)end end
if v==cz then
return end
cz=v
D.Size=d(1,D.Size.X.Offset,0,v)
M()
b8()end)
local function dc(dd)
if n.Max==n.Min then
return 0 end
return af((dd-n.Min)/(n.Max-n.Min),0,1)end
X=dc(n.Value)
local function dd(de)
if not W then
return de end
local df=de*W
local dg=ag(df+.5)
local dh=(df-dg)*2
return(dg+math.sign(dh)*aj(dh)^2.2/2)/W end
local de={Whole=true}
function de:Step(df)
local dg=ae(1,by-w-4)
local dh,di=dc(n.Value),0
if V then
dh=dd(af(V,0,1))
Z+=((dh-X+_)*dg/df-Z)*(1-math.exp(-df/.04))
_,aF=am.Solve(_,aF,0,au.Grip,1,df)
X,Y=dh+_,Z+aF*dg
di=ai(1,ae(-V,V-1,0)*dg/40)else
local dj
X,dj=am.Solve(X,Y/dg,dh,au.Move,au.Give,df)
Y=dj*dg
if X<0 or X>1 then
X,bo,Y=af(X,0,1),bo+ai(8,aj(Y)/40),0 end end
local dj=U and 1 or T and.4 or 0
aW,bd=am.Solve(aW,bd,dj,U and au.Quick or au.Move,au.Give,df)
be,bo=am.Solve(be,bo,di,au.Quick,au.Give,df)
if aj(X-dh)*dg>.15 or aj(Y)>3 or aj(aF)*dg>3 or aj(aW-dj)+aj(be-di)>.02 or aj(bd)+aj(bo)>.4 then
return true end
X,Y,_,aF,aW,bd,be,bo=dh,0,0,0,dj,0,di,0
return false end
function de:Render()
G.drive=U and 3+ai(15,aj(Y)/40)or nil
b8()end
local df=0
local function dg(dh)
local di,dj=D.AbsolutePosition.X,D.AbsoluteSize.X
if dj<=0 then
return end
local dk=(w+4)/2*r.Scale.Scale
local dl=V
V=(dh-df-di-dk)/ae(1,dj-dk*2)
if dl and(V>=1 and dl<1 or V<=0 and dl>0)then
bo+=ai(8,aj(Y)/40)
at"End"end
n:SetValue(n.Min+(n.Max-n.Min)*af(V,0,1))
am.Wake(de)end
local function dh(di,dj)
local dk=ag((n.Max-n.Min)*10^n.Rounding+.5)
W=dk>=1 and by/dk>=10 and dk or nil
local dl=X
V,Z=X,0
df=di-D.AbsolutePosition.X-((w+4)/2+X*(by-w-4))*r.Scale.Scale
if not dj then
df=0
dg(di)end
_,aF=dl-dd(af(V,0,1)),dj and 0 or Y/ae(1,by-w-4)end
local function di(dj)
U=dj
at(dj and"Press"or"ToggleOff")
G:Hold(dj)
Q(dj)
am.Wake(de)end
R.MouseEnter:Connect(function()
T=true
if not n.Disabled then
G:Hover(true)end
at"Hover"
am.Wake(de)
local dj=n.Disabled and o.DisabledTooltip or n.Tooltip
if dj and dj~=""then
r:ShowTooltip(R,dj)end end)
R.MouseLeave:Connect(function()
T=false
G:Hover(false)
am.Wake(de)
r:HideTooltip(R)end)
R.InputBegan:Connect(function(dj)
if not aT(dj)or n.Disabled or U then
return end
local dk=dj.UserInputType==aJ.Touch
local dl,dm=dj.Position,nil
local dn=D.AbsolutePosition.X+((w+4)/2+X*(by-w-4))*r.Scale.Scale
local dp=aj(dl.X-dn)<=(w/2+(dk and 14 or 3))*r.Scale.Scale
local function dq(dr)
dm=dk and R:FindFirstAncestorWhichIsA"ScrollingFrame"
if dm then
dm.ScrollingEnabled=false end
di(true)
dh(dr,dp)end
if dp or not dk then
dq(dl.X)end
local dr=false
a4(dj,function(ds)
if n.Disabled then
return end
if not U and not dr then
local dt,du=aj(ds.X-dl.X),aj(ds.Y-dl.Y)
if ae(dt,du)<8 then
return end
dr=du>dt
if not dr then
dq(ds.X)end end
if U then
dg(ds.X)end end,function(ds,dt)
if not U then
if dr or dt or n.Disabled then
return end
dq(dl.X)end
if dm then
dm.ScrollingEnabled=true end
V,_,aF=nil,0,0
Y=af(ds.X/r.Scale.Scale*.3,-160,160)
di(false)end)end)
local dj
local dk=a("TextButton",{Name="Type",BackgroundTransparency=1,AnchorPoint=ab(1,1),Position=d(1,4,1,0),Size=d(1,12,1,3),ZIndex=11},C)
dk.MouseButton1Click:Connect(function()
if n.Disabled or dj then
return end
dj=a("TextBox",{Name="Number",BackgroundTransparency=1,TextXAlignment=ap.Right,TextSize=12*a_(),FontFace=ay.Bold,TextColor3=bl(),Text=string.format("%."..n.Rounding.."f",n.Value),ClearTextOnFocus=false,AnchorPoint=C.AnchorPoint,Position=C.Position,Size=c(ae(t and y-10 or 64,O),18),ZIndex=12},u)
a("Frame",{BackgroundColor3=bl(),AnchorPoint=ab(1,1),Position=ah(1,1),Size=c(ae(28,O),1),ZIndex=12},dj)
C.Visible=false
dj.FocusLost:Connect(function()
local dl=not n.Disabled and(tonumber(dj.Text)or tonumber((dj.Text:gsub("[^%d%.%-]",""))))
dj:Destroy()
dj,C.Visible=nil,true
if dl then
n:SetValue(dl)end end)
dj:CaptureFocus()
dj.CursorPosition,dj.SelectionStart=#dj.Text+1,1 end)
local dl={Holder=u,Label=B,Refit=cy}
function dl.range()
cy()
M()
b8()end
function dl.show(dm)
P(q(n.Value))
if V then
return end
if dm then
if X~=dc(n.Value)then
am.Wake(de)end else
X,Y=dc(n.Value),0
b8()end end
function dl.changed(dm)
if dm then
G:Wake(1.2)end
if U then
at("Tick",.9+.25*dc(n.Value))end end
function dl.disable(dm)
B.TextTransparency=dm and.5 or 0
C.TextTransparency=dm and.5 or 0
F:FindFirstChildOfClass"UIGradient".Color=E()
F.BackgroundTransparency=dm and.6 or 0
G:Show(not dm,true)
H.BackgroundTransparency=dm and.3 or 0 end
return dl end
function aI:AddSlider(m,n)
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
function aI:AddDropdown(n,o)
o=o or{}
local p=self.W
local q=self:Control{Type="Dropdown",Values=o.Values or{},Multi=o.Multi==true,AllowNull=o.AllowNull==true,SpecialType=o.SpecialType,Text=o.Text,Disabled=o.Disabled==true,Tooltip=o.Tooltip,Callback=o.Callback,Changed=nil}
local r,s,t=self:NextOrder(),o.Visible~=false,o.Text~=nil
q.Visible=s
local function u()
local v={}
if q.SpecialType=="Player"then
for w,x in ac(a2:GetPlayers())do
if x~=a2.LocalPlayer or o.ExcludeLocalPlayer==false then
ak(v,{Key=x.Name,Label=x.DisplayName})end end elseif q.SpecialType=="Team"then
for w,x in ac(aP"Teams":GetTeams())do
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
if#I>1 and aD(J,13,Enum.Font.GothamMedium)>F-44 then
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
Q=ae(Q,ai(320,aD(S.Label,13,Enum.Font.GothamMedium)*1.05+62))end end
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
local aF=a("Frame",{Name="DropdownDrawer",Size=c(Q,0),ClipsDescendants=true,ZIndex=1},nil)
bt(aF,12,40)
p:PlacePopup(aF,z,6,_)
if V then
aF.Position=c(U-Q,aF.Position.Y.Offset)end
local aW
local bd
if N then
local be=aV(aF,"search",nil,15,3)
if be then
be.Position=c(21,22)
g(be,{ImageColor3="TextMuted"})end
g(a("Frame",{Position=c(10,O+1),Size=d(1,-20,0,1),BackgroundTransparency=.82,ZIndex=3},aF),{BackgroundColor3="Rim"})
bd=g(a("TextBox",{BackgroundTransparency=1,Position=c(36,4),Size=d(1,-46,0,O-2),Text="",PlaceholderText="Search",FontFace=ax,TextSize=13,TextXAlignment=ap.Left,ClearTextOnFocus=false,ZIndex=3},aF),{TextColor3="TextPrimary",PlaceholderColor3="TextMuted",FontFace=bj.Medium.FontFace})
a8(bd)end
local be=a("ScrollingFrame",{BackgroundTransparency=1,Position=c(0,6+O),Size=d(1,0,1,-X),CanvasSize=d(),ScrollBarThickness=2,ScrollingDirection=Enum.ScrollingDirection.Y,ZIndex=2},aF)
g(be,{ScrollBarImageColor3="Accent"})
local bo=a("Frame",{BackgroundTransparency=1,Position=c(6,0),Size=d(1,-12,0,i),Visible=false,ZIndex=2},be)
local by=g(a("Frame",{AnchorPoint=ab(.5,.5),Position=ah(.5,.5),Size=ah(1,1),BackgroundTransparency=.92,ZIndex=2},bo),{BackgroundColor3="LensTint"})
an(by,8)
local b8=bw(bo,by,bW.ListLens)
local cx=cF{{by,"BackgroundTransparency"}}
cx(0)
local cy
local cz=_-X
local db,dc,dd,de={},{},{},{}
I=function()
for df,dg in pairs(de)do
dg()end end
local function df(dg)
local dh=dc[dg]
local di=(dg-1)*i
local dj=a("TextButton",{Name=dh.Label,BackgroundTransparency=1,Position=c(6,di),Size=d(1,-12,0,i),ZIndex=3},be)
ak(db,dj)
local dk=q.DisabledValues[dh.Key]
local dl=aq(dj,{Text=dh.Label,FontFace=ax,TextSize=13,Position=c(10,0),Size=d(0,Q-52,1,0),TextColor3=v(dh.Key)and f.TextPrimary or f.TextSecondary,TextTransparency=dk and.55 or 0,ZIndex=4})
local dm,dn
local function dp()
dm=a6(dj,8,2)
dm.Size,dm.BackgroundTransparency=d(1,0,1,-2),1
dn=bv(dj,4,20,20,6)
dn.Position=d(0,Q-30,.5,0)
local dq=aV(dn,"check",nil,14,5)
if dq then
dq.Position,dq.ImageColor3=ah(.5,.5),aG()end end
local dq
local function dr(ds)
local dt=v(dh.Key)
if dt==dq then
return end
dq=dt
local du=dt and f.TextPrimary or f.TextSecondary
if dt and not dm then
dp()end
if dm then
dn.Visible=dt
local dv=dt and cl()or 1
if ds then
dm.BackgroundTransparency=dv else
ad(dm,aa.Hover,{BackgroundTransparency=dv})end end
if ds then
dl.TextColor3=du else
ad(dl,aa.Hover,{TextColor3=du})end end
dr(true)
de[dg]=dr
dj.MouseEnter:Connect(function()
b8:SetTarget(di)
if not bo.Visible then
b8:Snap()end
bo.Visible=true
if not cy then
cx(1,aa.Hover)end
cy=dg
if not v(dh.Key)then
ad(dl,aa.Hover,{TextColor3=f.TextPrimary})end end)
dj.MouseLeave:Connect(function()
task.defer(function()
if cy~=dg or not dj.Parent then
return end
cy=nil
cx(0,aa.Leave)end)
if not v(dh.Key)then
ad(dl,aa.Leave,{TextColor3=f.TextSecondary})end end)
dj.MouseButton1Click:Connect(function()
if dk then
return end
if q.Multi then
q.Value[dh.Key]=(not q.Value[dh.Key])or nil
J()else
if q.Value==dh.Key and q.AllowNull then
q.Value=nil else
q.Value=dh.Key end
J()
if K then
p:ClosePopup()end end end)end
local function dg()
local dh=ae(0,#dc*i-cz)
local di=af(be.CanvasPosition.Y/p.Scale.Scale,0,dh)
local dj=ae(1,ag(di/i)-1)
local dk=ai(#dc,math.ceil((di+cz)/i)+2)
for dl=dj,dk do
if not dd[dl]then
dd[dl]=true
df(dl)end end end
local dh
local function di(dj)
for dk,dl in ac(db)do
dl:Destroy()end
az(db)
az(dc)
az(dd)
az(de)
local dk=dj and dj~=""and dj:lower()or nil
for dl,dm in ac(M)do
if not dk or dm.Label:lower():find(dk,1,true)then
ak(dc,dm)end end
be.CanvasSize=c(0,#dc*i)
dg()
if#dc==0 and not dh then
dh=g(aq(be,{FontFace=ax,TextSize=13,TextXAlignment=ap.Center,Size=d(1,0,0,i),ZIndex=4}),{TextColor3="TextMuted"})end
if dh then
dh.Visible,dh.Text=#dc==0,dk and"Nothing found"or"Nothing here yet"end
if aW then
aW.Fit(Z(#dc))end end
be:GetPropertyChangedSignal"CanvasPosition":Connect(dg)
di(nil)
if bd then
bd:GetPropertyChangedSignal"Text":Connect(function()
bo.Visible,cy=false,nil
cx(0)
di(bd.Text)end)end
if W>0 then
local function dj(dk,dl,dm)
local dn=g(a("TextButton",{Name=dk,Text=dk,BackgroundTransparency=.88,TextSize=12,AnchorPoint=ab(dl,1),Position=d(dl,6-12*dl,1,-6),Size=d(.5,-9,0,W-8),ZIndex=4},aF),{TextColor3="TextPrimary",BackgroundColor3="LensTint",FontFace=bj.Bold.FontFace})
an(dn,8)
g(a("UIStroke",{ApplyStrokeMode=Enum.ApplyStrokeMode.Border,Transparency=.6},dn),{Color="Rim"})
dn.MouseEnter:Connect(function()
ad(dn,aa.Hover,{BackgroundTransparency=.78})end)
dn.MouseLeave:Connect(function()
ad(dn,aa.Leave,{BackgroundTransparency=.88})end)
a8(dn)
dn.MouseButton1Click:Connect(dm)end
local function dk(dl)
local dm=false
for dn,dp in ac(dc)do
if v(dp.Key)~=dl and not q.DisabledValues[dp.Key]then
q.Value[dp.Key],dm=dl or nil,true end end
if dm then
J()end end
dj("Pick all",0,function()
dk(true)end)
dj("Clear",1,function()
dk(false)end)end
ad(A,aa.Hover,{Transparency=.35})
C(true)
aW=aa.Pour(p,aF,z,Q,_)
p:OpenPopup(aW.Shell,function()
K,I=false,nil
ad(A,aa.Leave,{Transparency=q.Disabled and.9 or.78})
C(false)
aW.Close()end)end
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
h:GiveSignal(a2.PlayerAdded:Connect(H))
h:GiveSignal(a2.ChildRemoved:Connect(H))end
local O=self
self:Mount(function()
x=a("Frame",{Name="Dropdown",BackgroundTransparency=1,Size=d(1,0,0,t and e.RowHeight+22 or e.RowHeight),LayoutOrder=r,Visible=s})
if t then
y=g(aq(x,{Text=q.Text,FontFace=ax,TextSize=13,Size=d(1,0,0,18)}),{TextColor3="TextSecondary"})end
z=a("TextButton",{Name="Field",AnchorPoint=ab(0,1),Position=d(0,0,1,0),Size=d(1,0,0,e.RowHeight),ZIndex=2},x)
A=bb(z,9)
B=aq(z,{FontFace=ax,TextSize=13,Position=c(12,0),Size=d(1,-40,1,0),ZIndex=3})
local P
C,P=b6(z,3)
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
return aD(S,13,Enum.Font.GothamMedium)*1.06+46 end
if t then
local R=cs(O,x,y,z,Q)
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
local R=cP(z,A,q,B)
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
function aI:AddInput(i,j)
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
local B=bb(u,9)
v=g(a("TextBox",{BackgroundTransparency=1,Position=c(12,0),Size=d(1,-24,1,0),Text=q,PlaceholderText=j.Placeholder or"",TextSize=13,FontFace=ax,TextXAlignment=ap.Left,TextTruncate=aL.AtEnd,ClearTextOnFocus=j.ClearTextOnFocus==true,ZIndex=3},u),{TextColor3="TextPrimary",PlaceholderColor3="TextMuted",FontFace=bj.Medium.FontFace})
a8(v)
if l.MaxLength then
t=g(aq(u,{TextSize=11,FontFace=ax,TextXAlignment=ap.Right,AnchorPoint=ab(1,0),Position=d(1,-12,0,0),ZIndex=3}),{TextColor3="TextMuted"})end
local C=cP(u,B,l,v)
function y()
v.TextEditable=not l.Disabled
C()end
local D
local function E()
D=D or bE(au.Quick,.35,0,function(F)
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
ad(B,aa.Leave,{Transparency=.78,Color=bH()})
if l.Finished and F and v.Text~=l.Value then
A(v.Text)end end)
ct(k,u,function()
if l.Disabled and j.DisabledTooltip then
return j.DisabledTooltip end
return l.Tooltip end)
z()
if l.Disabled then
y()end
local F=0
local G=o and cs(self,r,s,u,function()
local G=l.MaxLength and aD(("n"):rep(ai(l.MaxLength,60)),13,Enum.Font.GothamMedium)or 0
return ae(110,G+F+28,aD(j.Placeholder or"",13,Enum.Font.GothamMedium)+F+28)end)
function w()
if t then
F=aD(("0"):rep(#tostring(l.MaxLength)*2).."/",11,Enum.Font.GothamMedium)+8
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
local k={[aJ.MouseButton1]="MB1",[aJ.MouseButton2]="MB2",[aJ.MouseButton3]="MB3"}
local function l(m)
if m.UserInputType==aJ.Keyboard then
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
local v=a("Frame",{BackgroundTransparency=1,Size=d(1,-4,0,m.Row),ZIndex=3},s)
local w=a("Frame",{Name="Cap",AnchorPoint=ab(0,.5),Position=d(0,0,.5,0),ZIndex=3},v)
an(w,6)
local x=a("UIStroke",{},w)
local y=aq(w,{TextSize=12,TextXAlignment=ap.Center,TextTruncate=aL.None,Size=ah(1,1),ZIndex=4})
local z=aq(v,{FontFace=ax,TextSize=13,ZIndex=3})
local A=aq(v,{FontFace=ax,TextSize=12,TextXAlignment=ap.Right,TextTruncate=aL.None,AnchorPoint=ab(1,0),Position=ah(1,0),Size=d(0,50,1,0),ZIndex=3})
local B={Row=v,Cap=w,Rim=x,Key=y,Label=z,Mode=A,Paint=aH()}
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
v[B]=b_(B.Value)
y=ae(y,aD(v[B],12,Enum.Font.GothamBold)+14)
z=ae(z,aD(B.Text,13,Enum.Font.GothamMedium)*1.06)end end
for A,B in ac(i)do
if v[B]then
w+=1
local C=B:GetState()
if C then
x+=1 end
local D=r(u,B)
local E,F=D.Paint,D.Glide
E(D.Row,"Position",c(2,(w-1)*m.Row))
E(D.Cap,"Size",c(y,24))
F(D.Cap,"BackgroundColor3",C and f.Accent or f.LensTint)
F(D.Cap,"BackgroundTransparency",C and 0 or.88)
E(D.Rim,"Color",f.Rim)
F(D.Rim,"Transparency",C and.4 or.7)
E(D.Key,"Text",v[B])
F(D.Key,"TextColor3",C and aG()or f.TextSecondary)
E(D.Label,"Position",c(y+10,0))
E(D.Label,"Size",d(1,-y-62,1,0))
E(D.Label,"Text",B.Text)
F(D.Label,"TextColor3",C and f.TextPrimary or f.TextSecondary)
E(D.Mode,"Text",if C then"On"elseif B.Mode=="Toggle"then"Off"else B.Mode)
F(D.Mode,"TextColor3",C and bl()or f.TextMuted)end end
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
function aS.KeybindFrame(t)
local u=aH()
local v=1
local w=a("Frame",{Name="Keybinds",BackgroundTransparency=1,Position=d(0,0,.4,0),Size=c(m.Width,m.Head),Visible=false,ZIndex=150},t)
local x=a("UIScale",{},w)
local y=a("TextButton",{Name="Body",BackgroundColor3=as(1,1,1)},w)
an(y,m.Radius)
g(a("UIGradient",{Rotation=90},y),{Color=b2})
g(a("UIStroke",{ApplyStrokeMode=Enum.ApplyStrokeMode.Border},y),{Color="Rim",Transparency=bG})
b1(y,m.Radius,.8,2)
local z=bs(y,21,"ShadowTransparency",0)
z.Parent=w
local A={bI(w,2),bI(w,2)}
local B=aV(w,"keyboard",nil,17,3)
if B then
B.Position=c(m.Pad+8,20)
g(B,{ImageColor3="TextMuted"})end
g(aq(w,{Text="Keybinds",TextSize=14,Position=c(B and 39 or m.Pad,10),Size=d(1,-110,0,20),ZIndex=3}),{TextColor3="TextPrimary"})
local C=g(aq(w,{FontFace=ax,TextSize=12,Text="",TextXAlignment=ap.Right,AnchorPoint=ab(1,0),Position=d(1,-m.Pad,0,10),Size=c(60,20),ZIndex=3}),{TextColor3="TextMuted"})
local D=a("ScrollingFrame",{Name="Rows",BackgroundTransparency=1,Active=false,ScrollingEnabled=false,ScrollingDirection=Enum.ScrollingDirection.Y,ScrollBarThickness=0,CanvasSize=d(),Position=c(m.Pad-2,m.Head),Size=d(1,-m.Pad*2+4,1,-m.Head-m.Foot),ZIndex=3},w)
local E,F=Vector2.zero,ab(m.Width,m.Head)
local G={x=0,y=0,vx=0,vy=0,toX=0,toY=0,Whole=true,join=m.Join,side=aU}
local H={0,0,0,0}
local I
local function J()
E=t.AbsoluteSize
local K=G.side
G.toX,G.toY=af(G.toX,0,ae(0,E.X-F.X)),af(G.toY,0,ae(0,E.Y-F.Y))
local L=(m.Join+4)*v
if K==aU or K==a5 then
G.toX=K==aU and 0 or E.X-F.X
G.toY=af(G.toY,L,ae(L,E.Y-F.Y-L))elseif K then
G.toY=K==ba and 0 or E.Y-F.Y
G.toX=af(G.toX,L,ae(L,E.X-F.X-L))end end
function G:Step(K)
local L=aj(self.toX-self.x)+aj(self.toY-self.y)>.3 or aj(self.vx)+aj(self.vy)>6
local M=self.held and au.Grip or au.Glide
if L then
self.x,self.vx=am.Solve(self.x,self.vx,self.toX,M,1,K)
self.y,self.vy=am.Solve(self.y,self.vy,self.toY,M,1,K)else
self.x,self.y,self.vx,self.vy=self.toX,self.toY,0,0 end
local N=self.side and m.Join or 0
if aj(N-self.join)>.3 then
self.join+=(N-self.join)*(1-math.exp(-22*K))
L=true else
self.join=N end
return L end
function G:Render()
local K,L,M=ag(self.x+.5),ag(self.y+.5),self.side
I=c(K,L)
u(w,"Position",I)
local N=(H[M]or 0)/v
K,L=K/v,L/v
local O,P=E.X/v-K,E.Y/v-L
local Q,R=F.X/v,F.Y/v
local S=m.Radius+1+N
local T=M==aU and K+S or 0
local U=M==ba and L+S or 0
local V=M==a5 and O-Q+S or 0
local W=M==bu and P-R+S or 0
u(y,"Position",c(-T,-U))
u(y,"Size",d(1,T+V,1,U+W))
u(z,"Position",d(.5,(V-T)/2,.5,(W-U)/2))
u(z,"Size",d(1,T+V+42,1,U+W+42))
local X=ag(self.join+.5)
if M then
for Y,Z in ac(A)do
Z.Place(u,M,Y==2,X,M==aU and-K-N or 0,M==ba and-L-N or 0,M==a5 and O+N or Q,M==bu and P+N or R,R)end else
for Y,Z in ac(A)do
u(Z.Clip,"Visible",false)end end end
local function K()
J()
local L,M=t.AbsolutePosition,cg()
local N=L.Y+bp:GetGuiInset().Y
H={N,M.X-L.X-E.X,M.Y-N-E.Y,L.X}
G.x,G.y,G.vx,G.vy=G.toX,G.toY,0,0
G.join=G.side and m.Join or 0
G:Render()end
q={Paint=u,Count=C,Resize=function(L,M)
v=b.ScaleFor(L+16,200)
x.Scale=v
local N,O=m.Head+M+(M>0 and m.Foot or 0),t.AbsoluteSize.Y/v-m.Join*2-8
local P=N>O
N=ai(N,O)
u(D,"CanvasSize",c(0,M))
u(D,"ScrollingEnabled",P)
u(D,"Active",P)
local Q,R=F,ab(L,N)*v
if R==Q then
return end
F=R
u(w,"Size",c(L,N))
if G.side==a5 then
G.toX-=R.X-Q.X elseif G.side==bu then
G.toY-=R.Y-Q.Y end
K()end}
local function L(M,N,O)
local P={N,E.X-M-F.X,E.Y-N-F.Y,M}
local Q=aU
for R,S in ac(P)do
if S<P[Q]then
Q=R end end
return P[Q]<O and Q or nil end
w:GetPropertyChangedSignal"Visible":Connect(function()
if not w.Visible then
return end
K()
if o then
s()end end)
w:GetPropertyChangedSignal"Position":Connect(function()
if w.Position==I then
return end
local M=w.AbsolutePosition-t.AbsolutePosition
E=t.AbsoluteSize
G.toX,G.toY,G.side=M.X,M.Y,L(M.X,M.Y,6)
u=aH()
K()end)
t:GetPropertyChangedSignal"AbsoluteSize":Connect(function()
if not w.Visible then
return end
local M=E
if G.side==aU or G.side==a5 then
G.toY*=t.AbsoluteSize.Y/ae(1,M.Y)end
s()
K()end)
y.InputBegan:Connect(function(M)
if not aT(M)then
return end
local N,O,P=M.Position,G.x,G.y
local Q=false
G.toX,G.toY,G.vx,G.vy=O,P,0,0
a4(M,function(R)
local S=R-N
if not Q and ab(S.X,S.Y).Magnitude<e.TapSlop then
return end
Q,G.held=true,true
local T,U,V=G.side,G.toX,G.toY
local W=L(O+S.X,P+S.Y,G.side and 44 or 22)
if W~=G.side then
if W==nil or G.side==nil then
at(W and"Drop"or"Lift")end
G.side,G.join=W,0 end
G.toX,G.toY=O+S.X,P+S.Y
J()
if W==T then
G.x,G.y=G.x+G.toX-U,G.y+G.toY-V end
am.Wake(G)end,function(R)
G.held=false
if not Q then
return end
local S=G.side
G.vx,G.vy=S~=aU and S~=a5 and R.X or 0,S~=ba and S~=bu and R.Y or 0
local T=1/math.sqrt(au.Glide)
G.toX,G.toY=G.toX+G.vx*T,G.toY+G.vy*T
G.side=S or L(G.toX,G.toY,22)
if G.side~=S then
G.join=0 end
J()
am.Wake(G)end)end)
J()
G.toY=E.Y*.4
K()
return w end
bP.KeyPicker=function(t,u,v,w,x)
x=x or{}
local y,z=t.W,t.Host
local A=x.Default
if al(A)=="EnumItem"then
A=A.Name end
local B=t:Control{Type="KeyPicker",Value=A or"None",Mode=x.Mode or"Toggle",Modes=x.Modes or{"Always","Toggle","Hold"},Text=x.Text or(v and v.Text)or tostring(w),NoUI=x.NoUI==true,SyncToggleState=x.SyncToggleState==true,Callback=x.Callback,ChangedCallback=x.ChangedCallback,Toggled=false,Changed=nil,Clicked=nil}
local C,D
local E,F
local G,H=false,false
local I=aH()
local function J()
if not C then
return end
local K=G and"..."or b_(B.Value)
local L=not G and B.Value~="None"and B.Mode~="Toggle"and" "..tostring(B.Mode):lower()or""
I(C,"Text",(K:gsub("[<>&]",{["<"]="&lt;",[">"]="&gt;",["&"]="&amp;"}))..(L~=""and'<font transparency="0.4">'..L.."</font>"or""))
I(C,"Size",c(ae(32,aD(K..L,11,Enum.Font.GothamBold)+16),24))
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
bt(T,12,30)
local function U(V,W,X,Y)
return g(aq(T,{FontFace=not Y and ax or nil,TextSize=W,TextXAlignment=Y or ap.Center,Position=c(12,V),Size=d(1,-24,0,16),ZIndex=3}),{TextColor3=X})end
local function V(W,X,Y,Z,_)
local aF=a(X,{Name=W,Position=c(12,Y),Size=d(1,-24,0,Z),ZIndex=2},T)
return aF,bb(aF,_)end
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
local aF,aW=nil,{}
if Q then
local bd=V("Modes","Frame",130,32,9)
aF=a6(bd,7,3,false,true)
aF.AnchorPoint,aF.Size=Vector2.zero,d(1/#P,-6,1,-6)
for be,bo in ac(P)do
local by=g(a("TextButton",{Text=tostring(bo),BackgroundTransparency=1,TextSize=12,TextTruncate=aL.AtEnd,Position=ah((be-1)/#P,0),Size=ah(1/#P,1),ZIndex=4},bd),bj.Bold)
a8(by)
aW[bo]=by
by.MouseButton1Click:Connect(function()
B._mode(bo)end)end end
local bd=U(Q and 168 or 122,11,"TextMuted")
E=T
function F()
local be=G and"Press a key"or b_(B.Value)
I(Z,"Text",be)
Z.TextColor3=G and f.TextPrimary or aG()
Z.BackgroundTransparency=G and 1 or 0
I(Z,"Size",c(af(aD(be,16,Enum.Font.GothamBold)+22,38,R-40),36))
X.Color,X.Transparency=G and f.Accent or bH(),G and.1 or.78
if Y then
Y.ImageTransparency=G and b.Faint(.1)or.75 end
_.Text=if not G then(h.IsMobile and"Tap"or"Click").." the key to change it"elseif h.IsMobile then"Needs a keyboard"else"Esc cancels, Backspace clears it"
local bo=table.find(P,B.Mode)
if aF then
local by=d(((bo or 1)-1)/#P,3,0,3)
if aF.Visible and aF.Parent.AbsoluteSize.Y>0 and bo then
ad(aF,aa.Move,{Position=by})else
aF.Position=by end
aF.Visible=bo~=nil end
for by,b8 in pairs(aW)do
b8.TextColor3=by==B.Mode and f.TextPrimary or f.TextMuted end
bd.Text=M[B.Mode]or aF and""or tostring(B.Mode)end
L(O)
y:PlacePopup(T,C,8,S,true)
local be=aa.Pour(y,T,C,R,S)
y:OpenPopup(be.Shell,function()
E=nil
L(false)
be.Close()end)end
local function O(P)
C=g(a("TextButton",{Name="Keycap",RichText=true,BackgroundTransparency=.84,TextSize=11,Visible=not(h.IsMobile and v and v.Type=="Toggle"),LayoutOrder=500,ZIndex=4},P),{BackgroundColor3="LensTint",TextColor3="TextPrimary",FontFace=bj.Bold.FontFace})
a8(C)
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
if y.Listening or aN:GetFocusedTextBox()or B.SyncToggleState and v and v.Disabled then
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
h:GiveSignal(aN.InputBegan:Connect(function(Q)
local R=l(Q)
if not R then
return end
for S,T in ac(table.clone(i))do
if T.Value==R or T._listening()then
task.spawn(T._began,R,Q)end end end))
h:GiveSignal(aN.InputEnded:Connect(function(Q)
local R=l(Q)
if not R then
return end
for S,T in ac(table.clone(i))do
if T.Value==R then
task.spawn(T._ended)end end end))
h:GiveSignal(aN.WindowFocusReleased:Connect(function()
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
local cx
do
local i=232
local j=i-24
local k=143
local l=16
local m=13
function cx()
local n={}
for o=0,6 do
ak(n,aK(o/6,Color3.fromHSV(o/6,1,1)))end
return aM(n)end
local function n(o)
local p=b3(o,14,4,6)
p.Size,p.Position=c(8,14),ah(0,.5)
return p end
local function o(p,q,r,s,t)
local u=a("UIScale",{Scale=1},q)
ch(p,function(v,w)
ad(u,aa.Enter,{Scale=1.2})
return r()end,s,function()
ad(u,aa.Leave,{Scale=1})end,t)end
bP.ColorPicker=function(p,q,r,s,t)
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
a("UIGradient",{Rotation=90,Color=aM(as(1,1,1),Color3.fromRGB(214,214,222))},A)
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
C.AlphaGradient.Color=aM(v.Value)end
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
bt(H,12,30)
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
local M=b3(J,m*2,9,6)
an(a("Frame",{Name="Color",Position=c(3,3),Size=d(1,-6,1,-6),ZIndex=6},M),6)
I+=k+12
local N=a("Frame",{Position=c(12,I),Size=c(j,l),BackgroundColor3=as(1,1,1),ZIndex=2},H)
an(N,7)
a("UIGradient",{Color=cx()},N)
b.Cells(N,26,2,3,7)
local O=n(N)
I+=l+8
local P,Q
if F then
local R=a("Frame",{Position=c(12,I),Size=c(j,l),ZIndex=2},H)
bb(R,7)
local S=a("Frame",{Size=ah(1,1),BackgroundColor3=as(1,1,1),ZIndex=3},R)
an(S,7)
Q=a("UIGradient",{Color=aM(v.Value),Transparency=NumberSequence.new(0,1)},S)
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
bb(S,8)
local T=g(a("TextBox",{BackgroundTransparency=1,Position=c(10,0),Size=d(1,-20,1,0),FontFace=bS,TextSize=13,TextXAlignment=ap.Left,ClearTextOnFocus=false,ZIndex=3},S),{TextColor3="TextPrimary"})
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
local aW,by,bd,be
do
local i=a1*b5+26
local j=4
local k=1.2
local l={success={"check","Accent","Success"},warning={"triangle-alert","Warning","Warning"},error={"circle-x","Danger","Error"},info={"info","Accent"}}
bd,be={},{}
local function m()
if aW and aW.Parent then
return aW end
local n=h.ScreenGui
if not n then
if by and by.Parent then
n=by else
n=a("ScreenGui",{Name="FishyUINotifications",ResetOnSpawn=false,IgnoreGuiInset=true,DisplayOrder=1001},nil)
ci(n)
by=n end end
aW=a("Frame",{Name="Notifications",BackgroundTransparency=1,ZIndex=300},n)
a("UIListLayout",{Padding=ar(0,8),SortOrder=Enum.SortOrder.LayoutOrder},aW)
a("UIScale",{},aW)
return aW end
local function n()
local o=h.IsMobile and h.Window and h.Window._W
if not(o and o.Shape=="side"and o.Holder.Visible and not o.Customizing)then
return nil end
local p,q=o.Holder.AbsolutePosition.X+o.Holder.AbsoluteSize.X,o.Holder.AbsolutePosition.Y-h.ScreenGui.AbsolutePosition.Y
return p>i*b.ScaleFor(i+32,200)+120 and p<h.ScreenGui.AbsolutePosition.X+aY().X+40 and q<aY().Y/2 and o or nil end
local function o()
local p=h.IsMobile and h.Window and h.Window._W
if not(p and p.Holder.Visible)then
return j end
return p.Shape=="side"and not p.Customizing and 1 or 2 end
local function p(q)
local r=b.ScaleFor(i+32,200)
q.UIScale.Scale=r
local s=n()
if s then
local t=s.Holder.AbsolutePosition-h.ScreenGui.AbsolutePosition
q.AnchorPoint,q.Size=ab(1,0),d(0,i,1/r,-8)
q.Position=c(t.X+s.Holder.AbsoluteSize.X-e.HeaderReserve*s.Scale.Scale-4,t.Y+5*r)
q.UIListLayout.VerticalAlignment=Enum.VerticalAlignment.Top
return.5,true end
local t=if h.NotifySide=="Left"then 0 else 1
local u=not h.IsMobile
if not u then
t=.5 end
local v=h.Window and h.Window._W
local w=r*if u and v and v.PillBeside(t==0 and aU or a5,330)then 60 else 16
q.AnchorPoint=ab(t,u and 1 or 0)
q.Size=d(0,i,1/r,u and-32 or-(bp:GetGuiInset().Y/r+20))
q.Position=d(t,w*(1-2*t),u and 1 or 0,u and-16*r or bp:GetGuiInset().Y+4*r)
q.UIListLayout.VerticalAlignment=u and Enum.VerticalAlignment.Bottom or Enum.VerticalAlignment.Top
return t end
local function q()
local r
for s,t in ac(bd)do
if not t._steps then
r=r or t
if t._lifetime<=60 then
r=t
break end end end
if r and r._hurry then
r._hurry()end end
local function r()
while be[1]do
local s=0
for t,u in ac(bd)do
if not u._steps then
s+=1 end end
if s>0 and#bd>=o()then
return q()end
table.remove(be,1)()end end
local s=0
local function t(u,v,w,x)
local y=m()
local z,A=p(y)
local B=z==.5 and c(0,-160)or c((z*2-1)*(i+40),0)
local C=l[tostring(v.Type):lower()]
local D=if C and C[2]~="Accent"then f[C[2]]else bl()
s+=1
local E=a("Frame",{Name="Toast",BackgroundTransparency=1,Size=d(1,0,0,0),LayoutOrder=s},y)
local F=a("TextButton",{Size=d(1,0,0,0),AutomaticSize=aB.Y,Position=B,BackgroundColor3=as(1,1,1),ZIndex=2},E)
an(F,14)
a("UIGradient",{Rotation=90,Color=b2()},F)
a("UIStroke",{ApplyStrokeMode=Enum.ApplyStrokeMode.Border,Color=f.Rim,Transparency=bG()},F)
b1(F,14,.8,3)
local G=aV(F,v.Icon,nil,19,5)or aV(F,C and C[1],not C and tostring((v.Title or"")~=""and v.Title or v.Description)or nil,19,5)or aV(F,"bell",nil,19,5)
if G then
local H=a("Frame",{Name="Plate",Position=c(13,A and 6 or 13),Size=c(A and 28 or 36,A and 28 or 36),BackgroundColor3=D,BackgroundTransparency=.82,ZIndex=4},F)
an(H,A and 8 or 10)
G.Position,G.ImageColor3,G.Parent=ah(.5,.5),D,H end
local H=a("Frame",{Name="Body",BackgroundTransparency=1,Size=d(1,0,0,A and 44 or 67),AutomaticSize=aB.Y,ZIndex=3},F)
a("UIPadding",{PaddingLeft=ar(0,if not G then 13 elseif A then 50 else 59),PaddingRight=ar(0,13),PaddingTop=ar(0,A and 6 or 15),PaddingBottom=ar(0,A and 10 or 20)},H)
a("UIListLayout",{Padding=ar(0,1),SortOrder=Enum.SortOrder.LayoutOrder,VerticalAlignment=Enum.VerticalAlignment.Center},H)
local I,J
local function K()
local L,M=v.Title and v.Title~="",v.Description and v.Description~=""
if L then
I=I or aq(H,{TextSize=A and 13 or 14,Size=d(1,0,0,A and 15 or 18),TextColor3=f.TextPrimary,LayoutOrder=1,ZIndex=3})
I.Text=tostring(v.Title)end
if M then
J=J or aq(H,{FontFace=ax,TextSize=A and 12 or 13,RichText=true,TextColor3=f.TextSecondary,TextWrapped=true,TextTruncate=aL.None,TextYAlignment=Enum.TextYAlignment.Top,Size=d(1,0,0,0),AutomaticSize=aB.Y,LayoutOrder=2,ZIndex=3})
J.Text=tostring(v.Description)end
if I then
I.Visible=L end
if J then
J.Visible=M end end
K()
local L,M=cV(F,D,4)
L.AnchorPoint,L.Position=ab(0,1),d(0,13,1,A and-4 or-9)
local N=false
local O,P=os.clock(),false
local Q,R,S=a1,af(w/a1,0,86400),nil
ak(bd,x)
local T,U=tonumber(v.Steps),nil
x._lifetime,x._steps=w,T
local function V()
if not N then
ad(E,aa.Move,{Size=d(1,0,0,F.AbsoluteSize.Y/y.UIScale.Scale)})end end
x._changed=function()
if N then
return end
K()
task.defer(V)
if T then
local W=if T>0 then af((tonumber(v.Step)or 0)/T,0,1)else 1
M(ag(a1*W+.5))
if W==1 and not x._done then
x._done=true
S=av(ai(w,4),function()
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
R=ai(R,ae(.05,k-(os.clock()-O))/Q)
W()end
if#be>0 then
q()end end)
F.InputBegan:Connect(function(W)
if not aT(W)or N then
return end
local X,Y=W.Position,ab(math.sign(B.X.Offset),math.sign(B.Y.Offset))
local Z,_=0,false
a4(W,function(aF)
if N then
return end
local bo=(aF-X)/y.UIScale.Scale
_=_ or ab(bo.X,bo.Y).Magnitude>e.TapSlop
if not _ then
return end
Z=bo.X*Y.X+bo.Y*Y.Y
if Z<0 then
Z=Z/(1-Z/24)end
if U then
U:Cancel()end
F.Position=c(ag(Z*Y.X+.5),ag(Z*Y.Y+.5))end,function(aF,bo)
if N or bo and not _ then
return end
if not _ or not bo and(Z>90 or Z>8 and aF:Dot(Y)>500)then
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
ak(be,z)
function x:Destroy()
local A=table.find(be,z)
if A then
table.remove(be,A)end end
r()
return x end
function h:SetNotifySide(u)
self.NotifySide=u
if aW and aW.Parent then
p(aW)end end end
local b8,cy,aF=420,16,14
local bo=24
local cz
do
local i,j=as(1,1,1),as()
local k,l,m=.88,.85,(bo-1)/bo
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
return m+.5/bo,1-s end
local t=if s>.97 then(1-(1-r)/k)/2 else.5+(1-s)/l/2
return q*m,af(t,0,1)end
local p=12
local function q(r,s,t)
local u,v=p/r.Size.X.Offset,p/r.Size.Y.Offset
return ah(af(s,u,1-u),af(t,v,1-v))end
function cz(r,s,t,u,v,w,x,y,z)
local A=u/bo
local B=a("Frame",{Name="ColorField",Position=c(s,t),Size=c(u,ag(A*v+.5)),BackgroundColor3=i,ZIndex=w},r)
a("UIGradient",{Color=cx()},B)
local function C(D,E,F,G,H,I,J)
local K=a("Frame",{Name=D,BackgroundColor3=E,Position=F,Size=G,ZIndex=H},B)
a("UIGradient",{Rotation=90,Transparency=I,Color=J},K)
return K end
C("Tint",i,d(),ah(1,.5),w+1,NumberSequence.new(1-k,1),cd)
C("Shade",j,ah(0,.5),ah(1,.5),w+1,NumberSequence.new(1,1-l),cd)
C("Greys",i,ah(m,0),ah(1-m,1),w+2,NumberSequence.new(0),aM(i,j))
b.Cells(B,bo,v,w+3)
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
local A=bV().Keypoints
return z(A[1].Value,A[#A].Value)elseif x=="Popups"then
return z(f.PaneTop,f.PaneBottom)elseif x=="Accent"or x=="Toggles"or x=="Sliders"then
local A=a3().Keypoints
return z(A[1].Value,A[#A].Value)end
return y(f[({Sidebar="Deep",Cards="Deep",Buttons="LensTint",Fields="Field",Tabs="LensTint",Titles="TextPrimary",Text="TextSecondary",Small="TextMuted",Icons="Glyph",Knobs="Knob",Borders="Rim",Edge="EdgeMid",Shadow="Shadow"})[x]])end
local x={[0]="Right",[45]="Down right",[90]="Down",[135]="Down left",[180]="Left",[225]="Up left",[270]="Up",[315]="Up right"}
local y={{Name="Paint",Icon="palette"},{Name="Glass",Icon="sparkles"},{Name="Shape",Icon="hexagon"},{Name="Fonts"},{Name="Looks",Icon="user"}}
local function z()
local A,B,C=f.Accent,b.Luminance(f.TextPrimary)>.4,bV().Keypoints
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
local G=bx(C,"")
if not G then
return nil end
return g(a("ImageLabel",{Name="Glyph",AnchorPoint=ab(.5,.5),BackgroundTransparency=1,Image=a7(),ImageRectOffset=G,ImageRectSize=ab(aO,aO),Size=c(D,D),ZIndex=E},B),{ImageColor3=F})end
function aS.Customize(B)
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
local _,db=b.Resolve(b.Current)
b.Painted=db
for dc,dd in pairs(_)do
f[dc]=dd end
bB(true,false,Z)
if N then
N()end end
local Z
local function _()
if P then
return end
P=bf.Heartbeat:Connect(function()
P:Disconnect()
P=nil
if T then
return end
Z=Z or cI(F)
Y(Z())end)end
local function db(dc)
if dc and dc==R and Q then
return end
R=dc
ak(L,b.Copy(b.Current))
if#L>40 then
table.remove(L,1)end end
local function dc()
if P then
P:Disconnect()
P=nil end
if b4()then
ao.Apply()end
Z=nil
Y()
local dd=L[#L]
if dd and b.Encode(dd)==b.Encode(b.Current)then
table.remove(L)
R=nil
return end
b.Current.mine,b.Current.name=true,nil
h.Theme=b.DEFAULT_NAME
ce()
h:UpdateKeybindFrame()
Q={}
local de=Q
av(.5,function()
if Q~=de then
return end
Q=nil
b.Save()end)end
local function dd(de)
R=nil
h:_showLook(de,.3)
if N then
N(true)end
b.Save()end
local de=a("Frame",{Name="Customize",AnchorPoint=ab(.5,.5),BackgroundTransparency=1,ZIndex=1},C)
local df=a("UIScale",{Scale=1},de)
bs(de,22,"ShadowTransparency",0)
local dg=a("Frame",{Name="Body",Size=ah(1,1),Active=true,ClipsDescendants=true,ZIndex=1},de)
local dh=cj(dg,h.CornerRadius,50,true)
local di=a("Frame",{Name="Sheen",Size=d(1,0,.55,0),BackgroundColor3=i,ZIndex=2},dg)
local dj=an(di,h.CornerRadius)
g(a("UIGradient",{Rotation=90},di),{Transparency=cC})
local dk=setmetatable({Scale=df,Holder=de,PinControl=false,Found=false},{__index=B})
function dk:ShowTooltip()end
function dk:HideTooltip()end
local function dl(dm,dn,dp,dq,dr,ds,dt,du)
du=du or{}
return g(aq(dm,{Text=dn,TextSize=dp,FontFace=du.Bold and bq or ax,TextXAlignment=du.Align or ap.Left,Position=c(dq,dr),Size=c(ds,du.Height or 18),ZIndex=du.Z or 8},true),{TextColor3=dt})end
local function dm(dn,dp,dq,dr,ds,dt,du,dv,dw)
dw=dw or{}
local dx=dw.Medium and"Medium"or"Bold"
local dy=g(a("TextButton",{Name="Link",Text=dp,TextSize=dq,BackgroundTransparency=1,TextXAlignment=dw.Align or ap.Left,TextTransparency=.08,Position=c(dr,ds),Size=c(dt,dw.Height or 28),ZIndex=9},dn),{TextColor3=du,FontFace=function()
return ay[dx]end})
dy.MouseEnter:Connect(function()
ad(dy,aa.Hover,{TextTransparency=0})end)
dy.MouseLeave:Connect(function()
ad(dy,aa.Leave,{TextTransparency=.08})end)
dy.MouseButton1Click:Connect(function()
at"Press"
dv()end)
return dy end
local function dn(dp,dq,dr,ds,dt,du,dv)
local dw=g(a("TextButton",{Name=dq,Position=c(dr,ds),Size=c(dt,du),ZIndex=8},dp),{BackgroundColor3=function()
return b.Button.Color{}end,BackgroundTransparency=function()
return b.Button.Clear{}end})
ao.Corner(dw,10,"ButtonCorner",9)
g(a("UIGradient",{},dw),a0("Buttons",90))
local dx=g(ao.Border(dw,b.Button.Rim{}),{Color="Rim"})
dw.MouseEnter:Connect(function()
ad(dw,aa.Hover,{BackgroundTransparency=b.Button.Clear{}-.08})
ad(dx,aa.Hover,{Transparency=.5})
at"Hover"end)
dw.MouseLeave:Connect(function()
ad(dw,aa.Leave,{BackgroundTransparency=b.Button.Clear{}})
ad(dx,aa.Leave,{Transparency=b.Button.Rim{}})end)
dw.MouseButton1Click:Connect(function()
at"Press"
dv()end)
return dw end
local function dp(dq,dr,ds)
local dt=a("Frame",{Name="Card",Position=c(aF,dr),Size=c(X.width-aF*2,ds),ZIndex=3},dq)
bJ(dt,e.CardRadius)
return dt end
local function dq(dr,ds,dt,du)
dt,du=dt or 14,du or 12
local dv=g(a("Frame",{Name="Mark",AnchorPoint=ab(0,.5),Position=c(dt,du+11),Size=c(4,13),ZIndex=8},dr),{BackgroundColor3="Accent"})
an(dv,2)
return dl(dr,ds,15,dt+12,du,150,"TextPrimary",{Bold=true,Height=22})end
local dr=a("Frame",{Name="Head",BackgroundTransparency=1,Size=d(1,0,0,0),ZIndex=5},dg)
local ds=a("Frame",{Name="Foot",BackgroundTransparency=1,AnchorPoint=ab(0,1),Position=ah(0,1),Size=d(1,0,0,56),ZIndex=5},dg)
local dt=a("TextButton",{Name="PaintCover",BackgroundTransparency=1,Size=ah(1,1),Visible=false,ZIndex=4},B.Overlay)
local du=a("Frame",{Name="PaintRing",BackgroundTransparency=1,Visible=false,ZIndex=6},B.Overlay)
local dv=an(du,12)
local dw=g(a("UIStroke",{Thickness=2,Transparency=1},du),{Color="TextPrimary"})
local dx,dy=false,0
local function dz()
dx=false
dy+=1
local dA=dy
ad(dw,aa.Exit,{Transparency=1})
av(aa.Exit.Time,function()
if dA==dy then
du.Visible=false end end)end
local function dA(dB)
S=dB
if not dB or O~=1 then
return dz()end
local dC=dB==D
local dD,dE,dF=4,Vector2.zero,D.AbsoluteSize/E.Scale
if not dC then
local dG,dH,dI,dJ=v(dB,B.Main)
if dI<=dG or dJ<=dH then
return dz()end
dD=ai(dI-dG,dJ-dH)>60*E.Scale and 2 or 5
dE,dF=B:ToLocal(ab(dG,dH)),ab(dI-dG,dJ-dH)/E.Scale end
local dG={Position=c(dE.X-dD,dE.Y-dD),Size=c(dF.X+dD*2,dF.Y+dD*2)}
local dH=dB:FindFirstChildOfClass"UICorner"
dv.CornerRadius=ar(0,(dC and h.CornerRadius or dH and dH.CornerRadius.Offset or 6)+dD)
if dx then
return ad(du,aa.Move,dG)end
dx=true
dy+=1
du.Position,du.Size,du.Visible=dG.Position,dG.Size,true
ad(dw,aa.Hover,{Transparency=0})end
local function dB(dC)
if dC=="Window"or dC=="Edge"or dC=="Shadow"or dC=="Borders"then
return D end
local dD,dE
t(B.Main,function(dF,dG)
if dG~=dC or ai(dF.AbsoluteSize.X,dF.AbsoluteSize.Y)<3*E.Scale then
return end
local dH,dI,dJ,dK=v(dF,B.Main)
local dL=ae(0,dJ-dH)*ae(0,dK-dI)
if dL>0 and(not dD or dL>dE)then
dD,dE=dF,dL end end)
return dD end
local dC={}
local function dD(dE,dF,dG,dH,dI,dJ,dK,dL)
local dM=a("Frame",{Name="Segments",Position=c(dF,dG),Size=c(dH,dI),ZIndex=4},dE)
bb(dM,8)
local dN=(dH-6)/#dJ
local dO=a("Frame",{Name="Choice",BackgroundTransparency=1,Position=c(3,3),Size=c(dN,dI-6),ZIndex=5},dM)
a6(dO,6,5,false,true)
local dP,dQ={},1
for dR,dS in ac(dJ)do
local dT=a("TextButton",{Name="Segment",BackgroundTransparency=1,Position=c(3+(dR-1)*dN,0),Size=d(0,dN,1,0),ZIndex=8},dM)
dP[dR]=dl(dT,dS,12,0,0,dN,function()
return dQ==dR and f.TextPrimary or f.TextMuted end,{Align=ap.Center,Height=dI})
if dK then
g(dP[dR],{FontFace=function()
return dK(dR)end})end
dT.MouseButton1Click:Connect(function()
at"Tab"
dL(dR)end)end
return dM,function(dR,dS)
dO.Visible=dR~=nil
dQ=dR
for dT,dU in ac(dP)do
dU.TextColor3=dQ==dT and f.TextPrimary or f.TextMuted end
if not dR then
return end
local dT={Position=c(3+(dR-1)*dN,3)}
if dS then
dO.Position=dT.Position else
ad(dO,aa.Move,dT)end end end
dC[1]=function(dE,dF)
local dG=X.width-aF*2
local dH=dG-28
local dI=dF<330
local dJ=dI and 34 or 42
local dK=dJ+(dI and 30 or 38)
local dL=dH/bo
local dM,dN,dO=dI and 42 or 46,dI and 8 or 12,dI and 28 or 36
local dP=dM+dN+dO+(dI and 28 or 36)
local dQ=af(ag((dF-dK-8-dP)/dL),4,14)
local dR=dp(dE,0,ag(dP+dQ*dL+.5))
dR.Active=true
local dS=dq(dR,"")
local dT={}
local dU=1
local dV=b.PartNamed[H]
local dW=aH()
local function dX()
local dY=b.Current.paint[dV.Key]
return dY and dY.stops or w(dV.Key),dY end
local function dY()
local dZ,d_=dX()
if not d_ then
d_={stops=dZ,angle=dV.Key=="Window"and 90 or(dV.Key=="Accent"or dV.Key=="Toggles"or dV.Key=="Sliders")and 0 or 90}
b.Current.paint[dV.Key]=d_ end
dU=ai(dU,#d_.stops)
return d_.stops,d_ end
local function dZ(d_)
local d0=#dX()
if d_==(d0>1)then
return end
db()
local d1,d2=dY()
if d_ then
local d3=d2.stops[1].color
local d4,d5,d6=d3:ToHSV()
d2.stops=dT[dV.Key]or{{color=d3,position=0},{color=d5<.06 and d3:Lerp(d6>.5 and j or i,.4)or Color3.fromHSV((d4+.11)%1,d5,d6),position=1}}
d2.stops[1].color=d3 else
dT[dV.Key]=d2.stops
d2.stops={{color=d2.stops[dU].color,position=0}}end
dU=1
dc()end
local d_,d0=dD(dR,14+dH-142,9,142,28,{"Solid","Gradient"},nil,function(d_)
dZ(d_==2)end)
local d1
local d2,d3={},{}
local d4
local function d5(d6,d7,d8)
local d9=dY()
d9[dU].color=d6
d4={d7,d8}
_()end
d1=cz(dR,14,dM,dH,dQ,4,function(d6,d7,d8)
db()
local d9=d1.AbsoluteSize
for ea,eb in ac(d2)do
local ec,ed=(eb.Position.X.Scale-d7)*d9.X,(eb.Position.Y.Scale-d8)*d9.Y
if ea~=dU and ec*ec+ed*ed<(13*df.Scale)^2 then
dU=ea
N()
return end end
at"Press"
d5(d6,d7,d8)end,d5,function()
d4=nil
dc()end)
local d6=dM+ag(dQ*dL+.5)+dN
local d7=a("Frame",{Name="Ramp",Position=c(14,d6+(dO-26)/2),Size=c(dH-dO-14,26),BackgroundColor3=i,Active=true,ZIndex=4},dR)
an(d7,9)
local d8=a("UIGradient",{},d7)
b.Hairline(d7)
local d9=a("TextButton",{Name="Direction",Position=c(14+dH-dO,d6),Size=c(dO,dO),BackgroundColor3=i,ZIndex=4},dR)
an(d9,11)
local ea=a("UIGradient",{},d9)
b.Hairline(d9)
local eb=a("Frame",{Name="Arrow",BackgroundTransparency=1,AnchorPoint=ab(.5,.5),Position=ah(.5,.5),Size=c(18,18),ZIndex=5},d9)
local ec={}
for ed,ee in ac{{9,9,16,0},{13.6,6.2,8,45},{13.6,11.8,8,-45}}do
ec[ed]=a("Frame",{AnchorPoint=ab(.5,.5),Position=d(ee[1]/18,0,ee[2]/18,0),Size=c(ee[3],2),Rotation=ee[4],ZIndex=6},eb)end
d9.MouseButton1Click:Connect(function()
db()
local ed,ee=dY()
ee.angle=(ag(ee.angle/45+.5)*45+45)%360
at"Tick"
dc()end)
ch(d7,function(ed)
local ee=dX()
if#ee<2 then
return false end
local ef,eg=1,math.huge
for eh,ei in ac(ee)do
if aj(ei.position-ed)<eg then
ef,eg=eh,aj(ei.position-ed)end end
db()
dU=ef
N()
return eg*d7.AbsoluteSize.X<14 and ee[ef].position or nil end,function(ed)
local ee=dY()
local ef=ee[dU]
if aj(ef.position-ed)<.002 then
return end
ef.position=af(ed,0,1)
table.sort(ee,function(eg,eh)
return eg.position<eh.position end)
dU=table.find(ee,ef)
_()end,dc)
local ed,ee,ef,eg,eh,ei
local ej=d6+dO+(dI and 1 or 4)
local ek=dH<350
ed=g(a("TextBox",{Name="Hex",BackgroundTransparency=1,ClearTextOnFocus=false,Text="",TextSize=13,TextXAlignment=ap.Left,Position=c(14,ej),Size=c(74,26),ZIndex=9},dR),{TextColor3="TextPrimary",FontFace=function()
return ay.Bold end})
ed.FocusLost:Connect(function()
if T or not ed.Parent or O~=1 then
return end
local el=ed.Text:gsub("[#%s]","")
if#el==3 then
el=el:gsub("%x","%0%0")end
if#el==6 and not el:find"%X"and el:lower()~=dX()[dU].color:ToHex()then
db()
dY()[dU].color=Color3.fromHex(el)
dc()end
N()end)
ee=dm(dR,"Add",13,ek and 88 or 98,ej,34,z,function()
local el=#dX()
if el>=b.MAX_STOPS then
return end
if el==1 then
return dZ(true)end
db()
local em=dY()
local en,eo=.5,-1
for ep=1,#em-1 do
local eq=em[ep+1].position-em[ep].position
if eq>eo then
en,eo=(em[ep+1].position+em[ep].position)/2,eq end end
local ep={color=b.Sample(em,en),position=en}
ak(em,ep)
table.sort(em,function(eq,er)
return eq.position<er.position end)
dU=table.find(em,ep)
dc()end,{Height=26})
ef=dm(dR,"Flip",13,ek and 122 or 140,ej,34,z,function()
db()
local el=dY()
for em,en in ac(el)do
en.position=1-en.position end
table.sort(el,function(em,en)
return em.position<en.position end)
dU=#el-dU+1
dc()end,{Height=26})
eg=dm(dR,"Remove",13,ek and 156 or 180,ej,56,z,function()
db()
table.remove(dY(),dU)
dU=1
dc()end,{Height=26})
eh=dm(dR,"Reset",13,dH-138,ej,44,"TextMuted",function()
db()
b.Current.paint[dV.Key],dT[dV.Key]=nil,nil
dU=1
dc()end,{Height=26,Align=ap.Right})
ei=dl(dR,"",12,dH-84,ej,98,"TextMuted",{Align=ap.Right,Height=26})
local el=dp(dE,dR.Size.Y.Offset+8,dK)
local em=dG-14-dJ/2
local en=em//(em//56)
local eo=14-(en-dJ)//2
local ep=a("ScrollingFrame",{Name="Parts",BackgroundTransparency=1,Size=ah(1,1),CanvasSize=c(#b.Parts*en+eo*2,0),ScrollBarThickness=0,ScrollingDirection=Enum.ScrollingDirection.X,ZIndex=4},el)
local eq=g(a("UIStroke",{Thickness=2.5,ApplyStrokeMode=Enum.ApplyStrokeMode.Border}),{Color="Accent"})
local er,es={},{}
local et,eu
local function ev(ew,ex)
dV,H,dU=b.PartNamed[ew],ew,1
dA(ex or dB(ew))
N()
local ey=(dV.Index-1)*en
local ez,eA=ep.CanvasPosition.X,dG-80
if ey<ez or ey>ez+eA then
ad(ep,aa.Move,{CanvasPosition=ab(ae(0,ey-eA/2),0)})end end
for ew,ex in ac(b.Parts)do
local ey=eo+(ew-1)*en
local ez=a("TextButton",{Name=ex.Key,BackgroundTransparency=1,Position=c(ey,0),Size=d(0,en,1,0),ZIndex=5},ep)
local eA=g(a("Frame",{Name="Dab",AnchorPoint=ab(.5,0),Position=d(.5,0,0,dI and 7 or 10),Size=c(dJ,dJ),ZIndex=6},ez),{BackgroundColor3=function()
if ex.Fill then
return i end
local eA=b.Painted[ex.Key]
return eA and eA.Color or w(ex.Key)[1].color end})
if ex.Fill then
g(a("UIGradient",{},eA),{Color=function()
local eB=b.Painted[ex.Key]
return eB and eB.Sequence or b.Sequence(w(ex.Key))end,Rotation=function()
local eB=b.Painted[ex.Key]
return eB and eB.Angle or 0 end})end
an(eA,dJ*.3)
local eB=dl(ez,ex.Name,11,0,(dI and 9 or 13)+dJ,en,function()
return dV==ex and f.TextPrimary or f.TextMuted end,{Align=ap.Center,Height=16})
ez.MouseButton1Click:Connect(function()
at"Press"
ev(ex.Key)end)
er[ex]={Dab=eA,Name=eB,Line=b.Hairline(eA)}end
N=function()
local ew,ex=dX()
dU=af(dU,1,#ew)
local ey=#ew>1
local ez=dV.Fill==true
dW(dS,"Text",dV.Name)
dW(d_,"Visible",ez)
if ez and et~=ey then
d0(ey and 2 or 1,et==nil)
et=ey end
local eA=b.Sequence(ew)
d8.Color,ea.Color=eA,eA
local eB=ex and ex.angle or 90
if not ex and(dV.Key=="Accent"or dV.Key=="Toggles"or dV.Key=="Sliders")then
eB=0 end
dW(ea,"Rotation",eB)
dW(eb,"Rotation",eB)
dW(d9,"Visible",ey)
dW(d7,"Size",c(ey and dH-dO-14 or dH,26))
local eC=b.Luminance(b.Sample(ew,.5))>.45 and j or i
for eD,eE in ac(ec)do
dW(eE,"BackgroundColor3",eC)end
for eD=#d2,#ew+1,-1 do
d2[eD]:Destroy()
d3[eD]:Destroy()
d2[eD],d3[eD],es[eD]=nil,nil,nil end
for eD,eE in ac(ew)do
if not d2[eD]then
d2[eD]=a("Frame",{Name="Knob",AnchorPoint=ab(.5,.5),ZIndex=9},d1)
an(d2[eD],9)
a("UIStroke",{Thickness=3},d2[eD])
d3[eD]=a("Frame",{Name="Stop",AnchorPoint=ab(.5,.5),Size=c(18,18),ZIndex=6},d7)
an(d3[eD],6)
es[eD]=a("UIStroke",{},d3[eD])end
local eF=eD==dU
local eG,eH=o(eE.color)
if eF and d4 then
eG,eH=d4[1],d4[2]end
local eI,eJ=d2[eD],d3[eD]
dW(eI,"BackgroundColor3",eE.color)
dW(eJ,"BackgroundColor3",eE.color)
dW(es[eD],"Color",b.RingColor(eE.color))
dW(eI:FindFirstChildOfClass"UIStroke","Color",b.RingColor(eE.color))
dW(eI,"Position",q(d1,eG,eH))
dW(eI,"Size",eF and c(30,30)or c(22,22))
dW(eI,"ZIndex",eF and 10 or 9)
dW(eJ,"Position",d(eE.position,13*(1-2*eE.position),.5,0))
dW(eJ,"ZIndex",eF and 7 or 6)
dW(es[eD],"Thickness",eF and 3 or 1.5)
dW(eJ,"Visible",ey)end
if not ed:IsFocused()then
ed.Text="#"..ew[dU].color:ToHex():upper()end
dW(ee,"Visible",ez and#ew<b.MAX_STOPS)
dW(ef,"Visible",ey)
dW(eg,"Visible",#ew>2)
dW(eh,"Visible",ex~=nil)
dW(eh,"Position",c(dH-(ey and not ek and 138 or 30),eh.Position.Y.Offset))
dW(ei,"Text",x[ag(eB+.5)]or"")
dW(ei,"Visible",ey and not ek)
if eu~=dV then
eu=dV
eq.Parent=er[dV].Dab
for eD,eE in pairs(er)do
eE.Line.Enabled=dV~=eD
eE.Name.TextColor3=dV==eD and f.TextPrimary or f.TextMuted end end end
local function ew(ex)
if u(B.MinimizeButton,ex)then
return h:Toggle(false)end
if u(B.CustomizeButton,ex)then
return B.Customizing.Close()end
for ey,ez in ac(F.Tabs)do
if ez~=F.ActiveTab and u(ez.Button,ex)and u(B.Sidebar,ex)then
ez:Show()
av(aa.Move.Time,function()
if not T and O==1 then
dA(dB(dV.Key))end end)
return end end
local ey,ez,eA
t(B.Main,function(eB,eC)
if eC=="Knobs"then
return end
local eD,eE,eF,eG=v(eB,B.Main)
if ex.X<eD or ex.Y<eE or ex.X>eF or ex.Y>eG then
return end
local eH=eB.AbsoluteSize
local eI=eH.X*eH.Y
if not ey or eI<=eA then
ey,ez,eA=eB,eC,eI end end)
at"Press"
ev(ez or"Window",ey or D)end
local ex=dt.InputBegan:Connect(function(ex)
if aT(ex)then
ew(ex.Position)end end)
ak(U,ex)
dt.Visible=true
N()
task.defer(function()
if not T and O==1 then
dA(dB(dV.Key))end end)
return function()
ex:Disconnect()
dt.Visible=false end end
local function dE(dF)
local dG=cr(dk)
dG.Scope,dG.Attach,dG.Schedule=bi,function()end,function()end
table.remove(bY)
local dH=bQ(dk,dG)
dH.Frame=dF
return dH end
local function dF(dG,dH,dI)
local dJ=a("Frame",{Name="Card",Position=c(aF,0),Size=c(X.width-aF*2,0),AutomaticSize=aB.Y,ZIndex=3},dG)
bJ(dJ,e.CardRadius)
a("UIPadding",{PaddingTop=ar(0,12),PaddingBottom=ar(0,14),PaddingLeft=ar(0,14),PaddingRight=ar(0,14)},dJ)
bn(dJ,dI)
local dK=dE(dJ)
local dL=a("Frame",{Name="Title",BackgroundTransparency=1,Size=d(1,0,0,22),LayoutOrder=dK:NextOrder()},dJ)
dq(dL,dH,0,0)
return dK end
local function dG(dH,dI,dJ,dK,dL)
local dM=af(ag((dJ-28-22-#dK*46-(dL and 30 or 0))/(#dK+(dL and 1 or 0))),9,16)
local dN=dF(dH,dI,dM)
local dO,dP={},false
for dQ,dR in ac(dK)do
local dS,dT=dR[1],b.Settings[dR[1]]
local dU=b.Setting(dS)or h.CornerRadius
dO[dS]=dN:AddSlider(nil,{Text=dR[2],Min=dT[1],Max=dT[2],Default=dU,Suffix=dR[3],Callback=function(dV)
if dP or b.Current.set[dS]==dV then
return end
db(dS)
b.Current.set[dS]=dV
if dR[4]then
if dS=="WindowCorner"then
F:SetCornerRadius(dV)end
ao.Apply()end
dc()end})end
local dQ=dL and dL(dN)
dN.Host:Build()
N=function(dR)
if not dR then
return end
dP=true
for dS,dT in pairs(dO)do
dT:SetValue(b.Setting(dS)or h.CornerRadius)end
dP=false
if dQ then
dQ()end end end
local function dH(dI,dJ,dK)
local dL=false
local dM=dI:AddToggle(nil,{Text=dJ,Default=not b.Current[dK],Callback=function(dM)
if dL then
return end
db()
b.Current[dK]=not dM or nil
dc()end})
return function()
dL=true
dM:SetValue(not b.Current[dK])
dL=false end end
dC[2]=function(dI,dJ)
dG(dI,"Glass",dJ,{{"Clear","See-through","%"},{"Cards","Card strength","%"},{"Edge","Edge light","%"},{"Shine","Shine","%"},{"Shadow","Shadow","%"},{"Popups","See-through popups","%"}})end
dC[3]=function(dI,dJ)
dG(dI,"Shape",dJ,{{"WindowCorner","Window corners"," px",true},{"CardCorner","Card corners"," px",true},{"ButtonCorner","Button corners"," px",true},{"SwitchCorner","Switch corners"," px",true},{"SliderHeight","Slider height"," px",true},{"Border","Border width"," px",true}},function(dK)
return dH(dK,"Moving pixels","still")end)end
local dI={"Titles","Text","Small"}
dC[4]=function(dJ,dK)
local dL=X.width-aF*2
local dM=dL-28
local dN=true
local dO,dP=4,6
local dQ=42
local dR=math.ceil(#bL/dO)
local dS=dp(dJ,0,40+dR*(dQ+dP)+8)
dq(dS,"Font")
local dT,dU={},{}
for dV,dW in ac(bL)do
local dX=(dV-1)%dO
local dY=dX*(dM+dP)//dO
local dZ=(dX+1)*(dM+dP)//dO-dP-dY
local d_=g(a("TextButton",{Name="Face",BackgroundTransparency=.92,Position=c(14+dY,40+(dV-1)//dO*(dQ+dP)),Size=c(dZ,dQ),ZIndex=4},dS),{BackgroundColor3="LensTint"})
ao.Corner(d_,9,"ButtonCorner",9)
dT[dW.Name]=g(a("UIStroke",{ApplyStrokeMode=Enum.ApplyStrokeMode.Border},d_),{Color=function()
return h.FontFamily==dW.Name and f.Accent or f.Rim end})
dU[dV]=dl(d_,"Aa",18,0,3,dZ,"TextPrimary",{Align=ap.Center,Height=22})
g(dU[dV],{FontFace=function()
return bM(dW,ai(900,b.Setting"Weight"+200))end})
local d0=dl(d_,dW.Name,dW.Label or 10,0,25,dZ,"TextMuted",{Align=ap.Center,Height=13})
g(d0,{FontFace=function()
return bM(dW,500)end})
d_.MouseEnter:Connect(function()
ad(d_,aa.Hover,{BackgroundTransparency=.84})end)
d_.MouseLeave:Connect(function()
ad(d_,aa.Leave,{BackgroundTransparency=.92})end)
d_.MouseButton1Click:Connect(function()
at"Press"
db()
b.Current.font=dW.Name
dc()
N(true)end)end
local dV=dp(dJ,dS.Size.Y.Offset+8,82)
dl(dV,"Boldness",13,14,12,74,"TextSecondary",{Height=28})
local dW,dX,dY
local function dZ()
return b.Fonts[h.FontFamily]end
local function d_()
local d0=dZ()
if dY~=d0.Weights then
dY=d0.Weights
if dW then
dW:Destroy()end
local d1={}
for d2,d3 in ac(d0.Weights)do
d1[d2]=#d0.Weights<=4 and co[d3]or"Aa"end
dW,dX=dD(dV,90,11,dM-76,30,d1,function(d2)
return bM(d0,d0.Weights[d2])end,function(d2)
db()
b.Current.set.Weight=d0.Weights[d2]
dc()
N(true)end)end
local d1,d2=b.Setting"Weight",1
for d3,d4 in ac(d0.Weights)do
if aj(d4-d1)<aj(d0.Weights[d2]-d1)then
d2=d3 end end
dX(d2)end
local function d0()
local d1=dZ()
if d1.Learned then
return end
task.spawn(function()
if da(d1)and dN and not T and dZ()==d1 then
d_()end end)end
dl(dV,"Size",13,14,44,74,"TextSecondary",{Height=28})
local d1,d2=false,b.Settings.TextSize
local d3=dE(a("Frame",{Name="Size",BackgroundTransparency=1,Position=c(28,45),Size=c(dM-14,28),ZIndex=4},dV))
local d4=d3:AddSlider(nil,{Text="",Min=d2[1],Max=d2[2],Default=b.Setting"TextSize",Suffix="%",Compact=true,Callback=function(d4)
if d1 or b.Setting"TextSize"==d4 then
return end
db"TextSize"
b.Current.set.TextSize=d4
ao.Apply()
dc()end})
d3.Host:Build()
local d5=dM/bo
local d6=dS.Size.Y.Offset+82+16
local d7=af(ag((dK-d6-46-38)/d5),3,8)
local d8=dp(dJ,d6,ag(46+d7*d5+.5)+38)
dq(d8,"Text color")
local d9=1
local ea={"All","Titles","Text","Small"}
local eb=ai(206,dM-116)
local ec,ed=dD(d8,14+dM-eb,9,eb,28,ea,nil,function(ec)
d9=ec
N(true)end)
local ee,ef,eg
local function eh(ei,ej,ek)
eg={ej,ek}
for el,em in ac(dI)do
if d9==1 or d9==el+1 then
b.Current.paint[em]={stops={{color=ei,position=0}},angle=90}end end
_()end
ee=cz(d8,14,46,dM,d7,4,function(ei,ej,ek)
dJ.ScrollingEnabled=false
db()
at"Press"
eh(ei,ej,ek)end,eh,function()
dJ.ScrollingEnabled=true
eg=nil
dc()end)
ef=a("Frame",{Name="Knob",AnchorPoint=ab(.5,.5),Size=c(24,24),ZIndex=9},ee)
an(ef,8)
local ei=a("UIStroke",{Thickness=3},ef)
local ej=46+ag(d7*d5+.5)+4
local ek=dm(d8,"Reset",13,14+dM-102,ej,44,"TextMuted",function()
db()
for ek,el in ac(dI)do
if d9==1 or d9==ek+1 then
b.Current.paint[el]=nil end end
dc()end,{Height=30,Align=ap.Right})
local el=dE(a("Frame",{Name="Readable",BackgroundTransparency=1,Position=c(14,ej),Size=c(dM,30),ZIndex=8},d8))
local em=dH(el,"Keep text readable","raw")
el.Host:Build()
N=function(en)
if en then
d_()
d0()
for eo,ep in pairs(dT)do
local eq=h.FontFamily==eo
ep.Thickness,ep.Transparency=eq and 2 or 1,eq and 0 or.75
ep.Color=eq and f.Accent or f.Rim end
ed(d9)
d1=true
d4:SetValue(b.Setting"TextSize")
d1=false
em()end
local eo=dI[d9==1 and 2 or d9-1]
local ep=b.Current.paint[eo]
local eq=ep and ep.stops[1].color or w(eo)[1].color
local er,es=o(eq)
if eg then
er,es=eg[1],eg[2]end
ef.Position,ef.BackgroundColor3=q(ee,er,es),eq
ei.Color=b.RingColor(eq)
local et=false
for eu,ev in ac(dI)do
if(d9==1 or d9==eu+1)and b.Current.paint[ev]then
et=true end end
ek.Visible=et end
N(true)
return function()
dN=false end end
dC[5]=function(dJ)
local dK=X.width-aF*2
local dL=ag((dK-12)/2)
local dM=ag(dL*.52)
local dN={}
local function dO(dP,dQ,dR)
local dS,dT=b.Resolve(dP.look)
local dU=dQ==0
local dV=dT.Accent and dT.Accent.Sequence or aM(dS.AccentDeep,dS.Accent)
local dW=c(aF+dQ%2*(dL+12),dR+dQ//2*(dM+34))
local dX=a("TextButton",{Name="Look",BackgroundColor3=i,Position=dW,Size=c(dL,dM),ZIndex=4},dJ)
ao.Corner(dX,12,"CardCorner",12)
local dY=a("UIGradient",{Rotation=dT.Window and dT.Window.Angle or 115,Color=dT.Window and dT.Window.Sequence or aM{aK(0,dS.PaneTop),aK(.5,dS.PaneMid),aK(1,dS.PaneBottom)}},dX)
if dU then
g(dY,{Color=bV,Rotation=a0("Window",115).Rotation})
g(a("UIStroke",{Thickness=2,ApplyStrokeMode=Enum.ApplyStrokeMode.Border},dX),{Color="Accent"})else
a("UIStroke",{Color=dS.Rim,Transparency=.6,ApplyStrokeMode=Enum.ApplyStrokeMode.Border},dX)end
local function dZ(d_,d0,d1,d2,d3,d4,d5)
local d6=a("Frame",{Position=ah(d_,d0),Size=ah(d1,d2),BackgroundColor3=dS[d3]or i,BackgroundTransparency=d4,ZIndex=5},dX)
if dU and dS[d3]then
g(d6,{BackgroundColor3=d3})end
if d5 then
an(d6,d5)end
return d6 end
for d_=0,2 do
dZ(.06,.14+d_*.17,.17,.08,d_==0 and"LensTint"or"Glyph",d_==0 and.4 or.7,3)end
local d_=dZ(.29,.1,.65,.8,"Deep",.5,8)
if dU then
g(d_,{BackgroundColor3=function()
return b.Painted.Cards and b.Painted.Cards.Color or f.Deep end})elseif dT.Cards then
d_.BackgroundColor3=dT.Cards.Color end
for d0,d1 in ac{{.34,.4},{.8,.1}}do
local d2=a("UIGradient",{Color=dV},dZ(d1[1],.24,d1[2],.13,nil,0,4))
if dU then
g(d2,{Color=a3})end end
for d0=0,1 do
dZ(.34,.5+d0*.16,.34-d0*.1,.06,"TextPrimary",.35,2)end
local d0=dl(dJ,dP.name,13,dW.X.Offset+2,dW.Y.Offset+dM+6,dL-62,"TextPrimary",{Bold=true})
ak(dN,dX)
ak(dN,d0)
if dU then
ak(dN,dl(dJ,"In use",12,dW.X.Offset+dL-62,dW.Y.Offset+dM+6,60,z,{Align=ap.Right}))else
dX.MouseButton1Click:Connect(function()
db()
at"Open"
local d1=b.Copy(dP.look)
d1.name,d1.mine=dP.name,true
dd(d1)end)
ak(dN,dm(dJ,"Delete",12,dW.X.Offset+dL-62,dW.Y.Offset+dM+2,60,"TextMuted",function()
local d1,d2=b.Find(dP.name)
if d2 then
table.remove(b.Saved,d2)end
b.Relist()
b.Save()
N(true)end,{Medium=true,Align=ap.Right,Height=26}))end end
local dP=dp(dJ,0,136)
local dQ=dK-28
local function dR(dS,dT,dU,dV,dW)
local dX=g(a("TextBox",{Name=dT,BackgroundTransparency=1,ClearTextOnFocus=false,Text="",PlaceholderText=dU,TextSize=13,TextXAlignment=ap.Left,ClipsDescendants=true,Position=c(14,dS),Size=c(dQ-112,36),ZIndex=8},dP),{TextColor3="TextPrimary",PlaceholderColor3="TextMuted",FontFace=function()
return ay.Medium end})
local dY
dY=dm(dP,dV,13,14+dQ-108,dS,108,z,function()
dW(dX,dY)end,{Align=ap.Right,Height=36})
g(a("Frame",{Position=c(14,dS+37),Size=d(1,-28,0,1),BackgroundTransparency=.85,Visible=dS<80,ZIndex=5},dP),{BackgroundColor3="Rim"})
return dX,dY end
local dS,dT={},{}
local function dU(dV,dW)
dS[dV]=dS[dV]or dV.Text
local dX={}
dT[dV],dV.Text=dX,dW
av(1.6,function()
if dT[dV]==dX and dV.Parent then
dV.Text=dS[dV]end end)end
dR(10,"NewName","Name this look","Save",function(dV,dW)
local dX=b.Current.paint.Window
local dY=b.CleanName(dV.Text)
if dY==""then
dY=b.FreeName(dX and b.Describe(dX.stops)or"Look")elseif dY==b.DEFAULT_NAME or rawget(aQ,dY)then
dY=b.FreeName(dY)end
local dZ=b.Find(dY)
if dZ then
dZ.look=b.Copy(b.Current)elseif#b.Saved>=24 then
return dU(dW,"Full, delete one")else
ak(b.Saved,1,{name=dY,look=b.Copy(b.Current)})end
dV.Text=""
b.Relist()
b.Save()
N(true)
dU(dW,"Saved")end)
dR(50,"MyCode","Share this look with a code","Copy my code",function(dV,dW)
local dX=b.Encode(b.Current)
local dY=al(setclipboard)=="function"and setclipboard or al(toclipboard)=="function"and toclipboard
if dY and pcall(dY,dX)then
dU(dW,"Copied")else
dV.Text=dX end end)
dR(90,"Paste","Paste a friend's code here","Use it",function(dV,dW)
local dX=b.Decode(dV.Text)
if not dX then
return dU(dW,"Not a code")end
db()
dV.Text=""
dX.mine=true
dd(dX)
dU(dW,"Done")end)
N=function(dV)
if not dV then
return end
for dW,dX in ac(dN)do
dX:Destroy()end
az(dN)
dO({name="Now",look=b.Current},0,148)
for dW,dX in ac(b.Saved)do
dO(dX,dW,148)end
dJ.CanvasSize=c(0,148+math.ceil((#b.Saved+1)/2)*(dM+34)+6)end
N(true)end
local dJ,dK,dL=nil,{},nil
local function dM(dN,dO,dP)
local dQ=dN:FindFirstChild("Arrow",true)
for dR,dS in ac(dQ and dQ:GetChildren()or{})do
if dP then
ad(dS,dP,{BackgroundTransparency=dO})else
dS.BackgroundTransparency=dO end end end
local function dN(dO,dP,dQ)
local dR=dO[dP]
g(dO,{[dP]=dQ})
local dS=dO[dP]
if dR==dS then
return end
dO[dP]=dR
ad(dO,aa.Hover,{[dP]=dS})end
function W(dO,dP,dQ)
if al(dO)=="string"then
for dR,dS in ac(y)do
if dS.Name==dO then
dO=dR end end end
if not y[dO]then
dO=1 end
if dP and b.PartNamed[dP]then
H=dP end
if dO==1 then
B:ClosePopup()end
if dL then
dL()end
dL,N=nil,nil
local dR=O and dO<O and-1 or 1
local dS=0
if M then
local dT=M
if dQ then
dT:Destroy()else
dT.Interactable,dT.ScrollingEnabled=false,false
dS=dT.Position.X.Scale
dM(dT,1,aa.Press)
ad(dT,aa.Move,{Position=d(-dR,0,0,dT.Position.Y.Offset)})
av(aa.Move.Time,function()
dT:Destroy()end)end end
O,G=dO,dO
dA(nil)
local dT=X.header+X.tabs+8
local dU=X.height-dT-58
M=a("ScrollingFrame",{Name="Page",BackgroundTransparency=1,Position=c(0,dT),Size=d(1,-4,0,dU),CanvasSize=d(),AutomaticCanvasSize=dO~=5 and aB.Y or aB.None,ScrollingDirection=Enum.ScrollingDirection.Y,ScrollingEnabled=dO~=1,ScrollBarThickness=dO~=1 and 3 or 0,ScrollBarImageTransparency=.5,ZIndex=5},dg)
g(M,{ScrollBarImageColor3="Glyph"})
dL=dC[dO](M,dU)
if not dQ then
M.Position=d(dS+dR,0,0,dT)
local dV=M
dM(dV,1)
av(aa.Move.Time*.7,function()
if dV.Parent then
dM(dV,0,aa.Hover)end end)
ad(M,aa.Move,{Position=c(0,dT)})end
for dV,dW in ac(dK)do
local dX=dV==dO
local dY=dX and"TextPrimary"or"TextMuted"
if dW.Icon then
dN(dW.Icon,dW.Icon:IsA"TextLabel"and"TextColor3"or"ImageColor3",dY)end
if dW.Label then
dN(dW.Label,"TextColor3",dY)end end
dJ:SetTarget(aF+(dO-1)*dJ.length)
if dQ then
dJ:Snap()end end
local function dO()
dr:ClearAllChildren()
ds:ClearAllChildren()
az(dK)
local dP=X.kind=="side"
local function dQ(dR,dS)
local dT=dn(dr,"Close",dR-15,dS-15,30,30,function()
h:CloseCustomize()end)
for dU,dV in ac{45,-45}do
local dW=g(a("Frame",{AnchorPoint=ab(.5,.5),Position=ah(.5,.5),Size=c(13,2),Rotation=dV,ZIndex=9},dT),{BackgroundColor3="TextPrimary"})
an(dW,1)end end
if X.header>0 then
dl(dr,"Customize",20,aF+4,9,240,"TextPrimary",{Bold=true,Height=24})
dl(dr,"Tap any part of your menu to paint it",12,aF+4,33,320,"TextMuted",{Height=16})
dQ(X.width-aF-15,30)elseif dP then
dQ(X.width-aF-15,27)end
local dR=X.width-aF*2-(dP and 40 or 0)
local dS=dR/#y
local dT,dU=X.header+(X.header>0 and 0 or 8),X.tabs-(X.header>0 and 0 or 8)
local dV=a("Frame",{Name="Lens",BackgroundTransparency=1,Position=c(aF,dT),Size=c(dS,dU),ZIndex=5},dr)
local dW=a6(dV,e.TabRadius,5,true,true)
dJ=bw(dV,dW,{Axis="X",Width=dS,MaxStretch=26,StretchPerSpeed=.04,Squash=3,PressX=4,PressY=2})
for dX,dY in ac(y)do
local dZ=a("TextButton",{Name=dY.Name,BackgroundTransparency=1,Position=c(aF+(dX-1)*dS,dT),Size=c(dS,dU),ZIndex=8},dr)
local d_={Icon=dY.Icon and A(dZ,dY.Icon,19,9,"TextMuted")}
if not dY.Icon then
d_.Icon=dl(dZ,"Aa",16,0,0,40,"TextMuted",{Align=ap.Center,Bold=true,Height=20,Z=9})
d_.Icon.AnchorPoint=ab(.5,.5)end
if d_.Icon then
d_.Icon.Position=d(.5,0,dP and.5 or 0,dP and 0 or 17)end
if not(dP and d_.Icon)then
d_.Label=dl(dZ,dY.Name,12,0,0,dS,"TextMuted",{Align=ap.Center,Bold=true,Z=9})
d_.Label.Position=d_.Icon and c(0,dU-21)or d(0,0,.5,-9)end
dK[dX]=d_
dZ.MouseButton1Down:Connect(function()
dJ:SetPressed(true)end)
dZ.MouseButton1Up:Connect(function()
dJ:SetPressed(false)end)
dZ.MouseLeave:Connect(function()
dJ:SetPressed(false)end)
dZ.MouseButton1Click:Connect(function()
if O==dX then
return end
at"Tab"
W(dX)end)end
local function dX(dY,dZ,d_,d0)
dl(dn(ds,dY,aF+dZ,6,d_,38,d0),dY,13,0,0,d_,"TextPrimary",{Bold=true,Align=ap.Center,Height=38,Z=9})end
dX("Undo",0,62,function()
local dY=table.remove(L)
if dY then
dd(dY)end end)
dX("Surprise me",70,110,function()
db()
local dY=b.Copy(b.Current)
dY.name,dY.mine=nil,true
local dZ,d_=math.random(),(math.random()<.5 and-1 or 1)*(.06+math.random()*.14)
local d0=math.random()<.2
local d1,d2=d0 and.12+math.random()*.2 or.55+math.random()*.4,d0 and.97 or.4+math.random()*.6
local d3=(dZ+.42+math.random()*.2)%1
dY.paint={Window={angle=45*math.random(0,7),stops={{color=Color3.fromHSV(dZ,d1,d2),position=0},{color=Color3.fromHSV((dZ+d_)%1,d1,d2*.92),position=1}}},Accent={angle=0,stops={{color=Color3.fromHSV(d3,d0 and.85 or.62,d0 and.8 or 1),position=0},{color=Color3.fromHSV((d3+.07)%1,d0 and.75 or.5,d0 and.92 or 1),position=1}}}}
dd(dY)end)
local dY=ai(124,X.width-aF*2-188)
local dZ=g(a("TextButton",{Name="Done",Text="Done",TextSize=14,BackgroundColor3=i,AnchorPoint=ab(1,0),Position=d(1,-aF,0,6),Size=c(dY,38),ZIndex=8},ds),{FontFace=function()
return ay.Bold end})
dZ.Text=""
ao.Corner(dZ,10,"ButtonCorner",9)
b.Hairline(dZ)
g(a("UIGradient",{},dZ),{Color=a3})
dl(dZ,"Done",13,0,0,dY,aG,{Bold=true,Align=ap.Center,Height=38,Z=9})
dZ.MouseButton1Click:Connect(function()
at"Close"
h:CloseCustomize()end)end
function V(dP)
local dQ,dR=aY(),cK()
local dS,dT=D.Size.X.Offset,D.Size.Y.Offset
local dU=af(dT,560,640)
local dV=ai(dQ.X*.96/(dS+cy+b8),dQ.Y*e.ViewportFill/ae(dT,dU))
local dW=ai(h.DPIScale,dV)
local dX=aN.TouchEnabled and not aN.KeyboardEnabled
local dY,dZ,d_
if dV>=(dX and.78 or.6)then
local d0=(dQ.X-(dS+cy+b8)*dW)/2
dY={kind="wide",width=b8,height=dU,header=60,tabs=50,scale=dW,at=ab(d0+(dS+cy+b8/2)*dW,dQ.Y/2)}
dZ,d_=ab(d0+dS*dW/2,dQ.Y/2),dW elseif dQ.X>dQ.Y then
local d0,d1=af(ag(dQ.X*.45),300,400),ai(dQ.Y-24,560)
local d2,d3=dQ.X-d0-36,dQ.Y-dR-12
dY={kind="side",width=d0,height=d1,header=0,tabs=46,scale=1,at=ab(dQ.X-12-d0/2,dQ.Y/2)}
d_=ai(d2/dS,d3/dT)
dZ=ab(12+d2/2,dR+d3/2)else
local d0,d1=ai(dQ.X-16,460),af(ag(dQ.Y*.56),380,520)
local d2=dQ.Y-dR-d1-24
dY={kind="tall",width=d0,height=d1,header=0,tabs=58,scale=1,at=ab(dQ.X/2,dQ.Y-8-d1/2)}
d_=ai((dQ.X-20)/dS,d2/dT)
dZ=ab(dQ.X/2,dR+4+d2/2)end
local d0=not X or X.kind~=dY.kind or X.width~=dY.width or X.height~=dY.height
X=dY
de.Size=c(dY.width,dY.height)
local d1,d2,d3=c(dZ.X,dZ.Y),c(dY.at.X,dY.at.Y),dP and aa.Now or aa.Move
if dP then
D.Position,E.Scale,de.Position,df.Scale=d1,d_,d2,dY.scale else
de.Position,df.Scale=d2+(dY.kind=="tall"and c(0,60)or c(60,0)),dY.scale*.94 end
ad(D,d3,{Position=d1})
ad(E,d3,{Scale=d_})
ad(de,d3,{Position=d2})
ad(df,d3,{Scale=dY.scale})
if d0 then
dO()
W(O or G,nil,true)end end
B.Customizing={Place=function(dP)
V(dP)
if S then
task.defer(function()
if not T then
dA(S)end end)end end,Show=W,Refresh=function()
if N then
N(true)end end,Corner=function(dP)
dh.Corner.CornerRadius,dj.CornerRadius=ar(0,dP),ar(0,dP)
dh.Specular.Size=d(1,-dP*4,0,1)
dh.Edge.SliceScale=ae(dP,1)/e.SliceBaseRadius end,Close=function(dP)
if T then
return end
T=true
B.Customizing,N=nil,function()end
if P then
P:Disconnect()
P=nil
Y()end
if dL then
dL()end
for dQ,dR in ac(U)do
dR:Disconnect()end
if Q then
Q=nil
b.Save()end
dt:Destroy()
du:Destroy()
local dQ=B:FitScale()
local dR=B.Phone and B.RestAt or B.KeepInReach(K,dQ)
if dP then
B.CustomizeHome=nil
ad(D,aa.Now,{Position=dR})
ad(E,aa.Now,{Scale=dQ})
D.Position,E.Scale=dR,dQ
de:Destroy()
return end
local dS=ad(D,aa.Move,{Position=dR})
B.GoingHome=dS
av(aa.Move.Time+.1,function()
if B.Customizing or B.GoingHome~=dS then
return end
B.CustomizeHome=nil
if B:FitScale()~=dQ or B.Phone and B.RestAt~=dR then
F:_rescale()end end)
ad(E,aa.Move,{Scale=dQ})
ad(df,aa.Exit,{Scale=df.Scale*.9})
ad(de,aa.Exit,{Position=de.Position+(X.kind=="tall"and c(0,X.height+40)or c(X.width+60,0))})
av(aa.Exit.Time,function()
de:Destroy()end)end}
O=y[I]and I or nil
if al(I)=="string"then
for dP,dQ in ac(y)do
if dQ.Name==I then
O=dP end end end
if J and b.PartNamed[J]then
H=J end
at"Open"
V(false)
du.Visible=false
av(aa.Move.Time,function()
if not T and O==1 then
dA(dB(H))end end)end end end
local function db(i,j)
local k=bx("palette","")
if k then
return g(a("ImageLabel",{Name="Glyph",AnchorPoint=ab(.5,.5),Position=ah(.5,.5),Size=c(17,17),BackgroundTransparency=1,Image=a7(),ImageRectOffset=k,ImageRectSize=ab(aO,aO),ZIndex=j},i),{ImageColor3="TextPrimary"})end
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
c8()
b.Current=b.Load()or b.Current
b.Relist()
function aI:AddPalette(i,j)
j=j or{}
local k,l,m,n=self.W,self:NextOrder(),true,nil
local o=self:Control{Type="Palette",Text=j.Text or"Accent Gradient"}
self:Mount(function()
n=a("Frame",{Name="Palette",BackgroundTransparency=1,Size=d(1,0,0,42),LayoutOrder=l,Visible=m})
g(aq(n,{Name="Label",Text=o.Text,FontFace=ax,TextSize=13,Size=d(1,0,0,18)}),{TextColor3="TextSecondary"})
local p=a("TextButton",{Name="Ramp",AnchorPoint=ab(0,1),Position=d(0,0,1,0),Size=d(1,0,0,20),BackgroundColor3=as(1,1,1),ZIndex=2},n)
ao.Bind(a("UICorner",{},p),b7)
g(a("UIGradient",{},p),{Color=a3})
local q=g(ao.Border(p,.6),{Color="Rim"})
p.MouseEnter:Connect(function()
ad(q,aa.Hover,{Transparency=.25})
at"Hover"end)
p.MouseLeave:Connect(function()
ad(q,aa.Leave,{Transparency=.6})end)
p.MouseButton1Click:Connect(function()
o:Open()end)
ct(k,p,function()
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
function h:CreateWindow(i)
i=bZ({Title="",Footer="",Icon=nil,Position=c(6,6),Size=c(760,600),AutoShow=true,Center=true,AlwaysOnTop=false,CornerRadius=14,NotifySide="Right",ShowCustomCursor=true,ToggleKeybind=Enum.KeyCode.RightControl,Brand="Fishy Studios",Theme=nil,ThemeSelect=nil,Blur=false,Bubble=true,Satellites=false,BubbleText=nil},i)
self.CornerRadius=i.CornerRadius
self.NotifySide=i.NotifySide
self.ShowCustomCursor=i.ShowCustomCursor
self.ToggleKeybind=i.ToggleKeybind
cq()
local j=b.Load()
b.Relist()
if i.Theme and rawget(aQ,i.Theme)and not(j and j.mine)then
j={base=i.Theme,paint={},set={},name=i.Theme}
self.Theme=i.Theme end
if j then
b.Current=j
local k,l=b.Resolve(j)
b.Painted=l
for m,n in pairs(k)do
f[m]=n end end
b4()
i.OwnCornerRadius=i.CornerRadius
i.CornerRadius=b.Current.set.WindowCorner or i.CornerRadius
self.CornerRadius=i.CornerRadius
ce()
local k={AlwaysOnTop=i.AlwaysOnTop,Tabs={},ActiveTab=nil,OnTabOrderChanged=nil,OnThemeChanged=nil}
local l={Info=i,Window=k,Found={}}
self.Window=k
local m=cg()
local n=h.IsMobile and ai(m.X,m.Y)<600
l.Phone,l.Shape=n,n and(m.X>m.Y and"side"or"up")or"desk"
if n then
e.SidebarWidth,e.HeaderButton,e.PageHeaderHeight,e.FooterHeight,e.PagePadding=172,36,48,0,10
e.HeaderReserve=e.PagePadding+e.HeaderButtons*e.HeaderButton+8 end
local o=cg()
local p=ab(i.Size.X.Scale*o.X+i.Size.X.Offset,i.Size.Y.Scale*o.Y+i.Size.Y.Offset)
p=ab(ae(p.X,e.MinWindow.X),ae(p.Y,e.MinWindow.Y))
local q=a("ScreenGui",{Name="FishyUI",ResetOnSpawn=false,IgnoreGuiInset=true,ClipToDeviceSafeArea=false,ZIndexBehavior=Enum.ZIndexBehavior.Sibling,DisplayOrder=i.AlwaysOnTop and 1000 or 100},nil)
self.ScreenGui=q
local r=a("Frame",{Name="Window",BackgroundTransparency=1,AnchorPoint=ab(.5,.5),Position=i.Center and ah(.5,.5)or(i.Position+c(p.X/2,p.Y/2)),Size=c(p.X,p.Y),Visible=false,ZIndex=1},q)
local s=a("UIScale",{Scale=1},r)
bs(r,22,"ShadowTransparency",0)
local t=a("Frame",{Name="Main",Size=ah(1,1),ClipsDescendants=true,ZIndex=1},r)
local u=cj(t,i.CornerRadius,50,true)
local v=a("Frame",{Name="Sheen",Size=d(1,0,.55,0),BackgroundColor3=as(1,1,1),ZIndex=2},t)
local w=an(v,i.CornerRadius)
g(a("UIGradient",{Rotation=90},v),{Transparency=cC})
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
return ae(0,C.X),ae(0,C.Y),ai(r.Size.X.Offset,D.X),ai(r.Size.Y.Offset,D.Y)end
function l:PlacePopup(C,D,E,F,G)
local H=l:ToLocal(D.AbsolutePosition)
local I=D.AbsoluteSize/s.Scale
local J=C.Size.X.Offset
local K,L,M,N=B()
if G and N-ae(L,e.PageHeaderHeight)>=F+16 then
L=ae(L,e.PageHeaderHeight)end
local O=J>=I.X-1 and H.X or(H.X+I.X-J)
local P=e.PagePadding
O=ai(af(O,K+P,ae(K+P,M-J-P)),ae(M-J-P,P))
local Q=H.Y+I.Y+E
if Q+F>N-8 and H.Y-E-F>L+8 then
C.AnchorPoint=ab(0,1)
C.Position=c(O,ae(L+F+8,ai(H.Y-E,N-8)))else
C.AnchorPoint=ab(0,0)
C.Position=c(O,ai(af(Q,L+8,ae(L+8,N-F-8)),ae(N,F+16)-F-8))end
return N-8-Q end
local C,D,E,F
local function G()
C=a("Frame",{Name="Tooltip",Size=c(0,0),AutomaticSize=aB.XY,Visible=false,ZIndex=50},x)
local H=bt(C,8,20)
H.Edge.Position,H.Edge.Size=c(-9,-6),d(1,18,1,12)
H.Specular.Position=d(.5,0,0,-5)
a("UIPadding",{PaddingTop=ar(0,6),PaddingBottom=ar(0,6),PaddingLeft=ar(0,9),PaddingRight=ar(0,9)},C)
D=g(aq(C,{FontFace=ax,TextSize=12,TextWrapped=true,TextTruncate=aL.None,AutomaticSize=aB.Y,ZIndex=51}),{TextColor3="TextSecondary"})
E=a("UIScale",{Scale=1},C)
F=cF{{C,"BackgroundTransparency","PopupClear"},{H.Border,"Transparency","BorderTransparency"},{H.Specular,"BackgroundTransparency"},{H.Edge,"ImageTransparency","EdgeTransparency"},{D,"TextTransparency"}}end
local H,I,J=nil,0,0
function l:ShowTooltip(K,L)
H=K
I+=1
local M=I
av(os.clock()-J<.3 and.05 or.35,function()
if M~=I or H~=K or not K.Parent or next(b0)then
return end
if z and not K:IsDescendantOf(z.Frame)then
return end
if not C then
G()end
D.Text=L
local N=ai(240,aD(L,12,Enum.Font.GothamMedium)*1.05+2)
D.Size=c(N,0)
local O=l:ToLocal(K.AbsolutePosition)
local P=K.AbsoluteSize/s.Scale
local Q,R,S=B()
local T=O.Y+P.Y+6
local U=T+12+cf(L,12,N)+8>l:ToLocal(q.AbsolutePosition+aY()).Y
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
local Q=g(a("Frame",{Name="SidePlate",Position=c(8,8),Size=d(0,e.SidebarWidth-8,1,-16),ZIndex=1},t),{BackgroundColor3=cN"Sidebar",BackgroundTransparency=function()
return b.Painted.Sidebar and.2 or 1-f.CardFill*.84 end})
ao.Corner(Q,10,"CardCorner",12)
g(a("UIGradient",{},Q),a0("Sidebar",90))
local R=a("Frame",{Name="Content",BackgroundTransparency=1,Position=c(e.SidebarWidth,0),Size=d(1,-e.SidebarWidth,1,-e.FooterHeight),ClipsDescendants=true,ZIndex=5},t)
local S=a("Frame",{Name="DragLayer",BackgroundTransparency=1,Size=ah(1,1),ZIndex=100},r)
l.Sidebar,l.Content,l.DragLayer=O,R,S
local T=g(aq(t,{Name="Footer",Text=i.Footer,FontFace=ax,TextSize=11,AnchorPoint=ab(0,1),Visible=not n,ZIndex=15}),{TextColor3="TextMuted"})
local function U()
if n then
return end
local V=e.SidebarWidth-e.SidebarInset*2-12
local W=aD(T.Text,11,Enum.Font.GothamMedium)<=V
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
if not aT(_)or l.Customizing then
return end
X=true
Z(true)
local dc,dd,de,df=_.Position,r.Position,r.Size.X.Offset,r.Size.Y.Offset
a4(_,function(dg)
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
return(e.HeaderReserve+e.Grip-de.X.Offset)*dc,dd.X-(e.SidebarInset+8+e.Grip)*dc,n and 6 or af(dd.Y-de.Y.Offset*dc,0,cK()),dd.Y-(K.Position.Y.Offset+30)*dc end
local function dc(dd,de)
local df=aY()
return dd.X.Scale*df.X+dd.X.Offset-r.Size.X.Offset*de/2,dd.Y.Scale*df.Y+dd.Y.Offset-r.Size.Y.Offset*de/2 end
function l.KeepInReach(dd,de)
local df,dg=dc(dd,de)
local dh,di,dj,dk=_(de)
return dd+c(ae(dh,ai(df,di))-df,ae(dj,ai(dg,dk))-dg)end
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
local dh=aj(self.x-dg.X.Offset)+aj(self.y-dg.Y.Offset)>.4 or aj(self.vx)+aj(self.vy)>6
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
a4(dk,function(dn)
if di==dk then
dl(dn)end end,function(dn)
if di==dk then
dm(dn)end end)end
function l:BindDrag(dk)
dk.InputBegan:Connect(function(dl)
if not aT(dl)or l.Customizing then
return end
if l.GoingHome then
l.GoingHome:Cancel()end
if l.Shape=="up"then
return l.PullSheet(dl)end
dd.seen=nil
local dm,dn=dl.Position,r.Position
local dp,dq=dc(dn,s.Scale)
local dr,ds,dt,du=_(s.Scale)
dt,du=ai(dt,dq)-dq,ae(du,dq)-dq
local dv=false
dj(dl,function(dw)
local dx=dw-dm
dv=dv or dx.Magnitude>2
local dy=af(dx.Y,dt,du)
dy+=math.sign(dx.Y-dy)*df(aj(dx.Y-dy),24)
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
local dq=ai(dm.Y*.72,640)
r.Size=c(ag((dm.X-12)/dk),ag(dq/dk))
r.Position=d(.5,0,1,-ag(dq/2)-4)else
dk=af((dm.X-16)/636,1,1.25)
local dq,dr=ai(dm.X-16,820),dm.Y-12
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
local dr=bp.TopbarInset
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
local dn=cm(t,"Minimize",0)
local dp=g(a("Frame",{Name="Bar",AnchorPoint=ab(.5,.5),Position=ah(.5,.5),Size=c(11,2),ZIndex=21},dn),{BackgroundColor3="TextPrimary"})
an(dp,1)
dn.MouseEnter:Connect(function()
ad(dp,aa.Hover,{Size=c(13,2)})end)
dn.MouseLeave:Connect(function()
ad(dp,aa.Leave,{Size=c(11,2)})end)
dn.MouseButton1Click:Connect(function()
h:Toggle(false)end)
local dq=cm(t,"Customize",1)
db(dq,21)
dq.MouseButton1Click:Connect(function()
h:OpenCustomize()end)
local dr=cm(t,"Search",2)
local ds=aV(dr,"search",nil,15,21)
if ds then
ds.Position=ah(.5,.5)
g(ds,{ImageColor3="TextPrimary"})end
l.MinimizeButton,l.CustomizeButton,l.SearchButton=dn,dq,dr
function l:OnThemeChanged()end
setmetatable(self,{__index=function(dt,du)
if du~="KeybindFrame"or dt.Unloaded then
return nil end
dt.KeybindFrame=aS.KeybindFrame(q)
return rawget(dt,"KeybindFrame")end})
function l:FitScale()
if n then
return dk*ai(1,h.DPIScale)end
local dt=aY()
local du=r.Size
return ai(Y or h.DPIScale,ae(.4,ai(dt.X*e.ViewportFill/du.X.Offset,dt.Y*e.ViewportFill/du.Y.Offset)))end
function k:_rescale()
Y=nil
l.Arrange()
if l.Customizing then
return l.Customizing.Place(true)end
local dt=l:FitScale()
local du=if n then l.RestAt else l.KeepInReach(l.CustomizeHome or r.Position,dt)
ad(s,aa.Now,{Scale=dt})
ad(r,aa.Now,{Position=du})
s.Scale,r.Position=dt,du end
aw.Start()
aS.Tabs(l)
aS.Pill(l)
aS.Search(l,dr)
aS.Dialog(l)
l.Pods={}
l.OpenAttachments=function()end
l.PinControl=function()end
aS.Customize(l)
l.OpenCursors=function()end
bC,bD=nil,nil
ci(q)
k:_rescale()
local function dt()
bC,bD=nil,nil
k:_rescale()
l.OnViewportChanged()end
local du=bz.CurrentCamera
if du then
h:GiveSignal(du:GetPropertyChangedSignal"ViewportSize":Connect(dt))end
h:GiveSignal(q:GetPropertyChangedSignal"AbsoluteSize":Connect(dt))
if n then
h:GiveSignal(bp:GetPropertyChangedSignal"TopbarInset":Connect(dt))end
h:GiveSignal(aN.InputBegan:Connect(function(dv)
if not h.PlayerActed and r.Visible and aT(dv)then
local dw,dx,dy=dv.Position,r.AbsolutePosition,r.AbsoluteSize
h.PlayerActed=dw.X>=dx.X and dw.Y>=dx.Y and dw.X<=dx.X+dy.X and dw.Y<=dx.Y+dy.Y end
if aN:GetFocusedTextBox()then
return end
if dv.KeyCode==Enum.KeyCode.F and aN:IsKeyDown(Enum.KeyCode.LeftControl)then
l:OpenSearch()end
local dw=c1(h.ToggleKeybind)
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
function aS.Tabs(i)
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
return 1-(1-cl())*.6 end
local t=a("Frame",{Name="Indicator",BackgroundTransparency=1,Size=d(1,0,0,e.TabHeight),Visible=false,ZIndex=6},k)
local u=a6(t,e.TabRadius,6,true)
bv(u,7,28,28).Position=d(0,e.RailX,.5,0)
local v=b.Grain(u,7,78,30,424,aX(0,1,.3,.9,1,.3),{ImageColor3="Accent",ImageTransparency=function()
return b.Faint(.25)end})
if v then
v.AnchorPoint=ab(1,.5)
v.Position=d(1,i.Phone and-6 or-30,.5,0)end
local w=bw(t,u,bW.TabLens)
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
z=bw(B,x,bW.Slot)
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
if aj(self.at-self.to)+aj(self.drawer-self.drawerTo)>.3 or aj(self.speed)+aj(self.pace)>6 then
return true end
self.at,self.speed,self.drawer,self.pace=self.to,0,self.drawerTo,0
return false end
local G=aH()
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
G=aH()end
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
F=bv(k,5,44,27)end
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
N(K.Mark,K.MarkColor,M and aG()or f.Glyph)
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
V=R*(S and N.full or ai(T,X and X.Tall or T))end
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
if aj(self.at)>.4 or self.lag>.01 or aj(self.speed)>8 then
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
if aj(Z.X-self.x)+aj(Z.Y-self.y)>.4 or aj(self.vx)+aj(self.vy)>8 then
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
local di=df~=0 and aj(dh-dg)>.01
if di then
k.CanvasPosition=(Y and ab(dh,0)or ab(0,dh))*n.Scale end
local dj=Y and aj(W.dy)>90 or not Y and self.x-Z.X.Offset>p*.75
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
W.LiftShadow=W.LiftShadow or bs(W.Entry,14,1,8)
ad(W.EntryScale,aa.Enter,{Scale=e.LiftScale})
ad(W.LiftShadow,aa.Enter,{ImageTransparency=.35})
W.LiftRim=W.LiftRim or g(a("UIStroke",{ApplyStrokeMode=Enum.ApplyStrokeMode.Border,Transparency=1},W.Button),{Color="Rim"})
ad(W.LiftRim,aa.Enter,{Transparency=.35})
ad(W.Label,aa.Hover,{TextColor3=f.TextPrimary})
ad(W.Mark,aa.Hover,{[W.MarkColor]=f.Accent})
W.Button.BackgroundColor3=bk(.3)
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
aC.TabOrder[i.Info.Title]=df
bm()end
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
local Z=aC.TabOrder[i.Info.Title]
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
local dd=cr(i)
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
return df()and aG()or f.Glyph end
local dk,dl=cL(_),nil
if not dk then
dl=bx(_,Z)
dk=dl and a7()end
if dk then
de.IconImage=g(a("ImageLabel",{Name="Icon",AnchorPoint=ab(.5,.5),Position=d(0,e.RailX,.5,0),Size=c(e.IconSize+2,e.IconSize+2),BackgroundTransparency=1,Image=dk,ImageRectOffset=dl or Vector2.zero,ImageRectSize=dl and ab(aO,aO)or Vector2.zero,ScaleType=Enum.ScaleType.Fit,ZIndex=11},dh),{ImageColor3=dj})
de.Mark,de.MarkColor=de.IconImage,"ImageColor3"else
de.MarkTile=g(a("Frame",{Name="Icon",AnchorPoint=ab(.5,.5),Position=d(0,e.RailX,.5,0),Size=c(22,22),ZIndex=11},dh),{BackgroundColor3="LensTint",BackgroundTransparency=function()
return df()and 1 or.9 end})
an(de.MarkTile,7)
de.Mark,de.MarkColor=g(aq(de.MarkTile,{Text=b.Initial(Z),TextSize=12,TextXAlignment=ap.Center,TextTruncate=aL.None,Size=ah(1,1),ZIndex=12},true),{TextColor3=dj}),"TextColor3"end
de.Label=g(aq(dh,{Name="Label",Text=Z,TextSize=14,Position=c(e.LabelX,0),Size=d(1,-(e.LabelX+28),1,0),ZIndex=11}),{TextColor3=function()
return df()and f.TextPrimary or f.TextSecondary end,FontFace=function()
return df()and ay.Bold or ay.Medium end})
de.Fold,de.Chevron,de.ChevronParts,de.ChevronColor=b6(dh,11,function()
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
dp=a("ScrollingFrame",{Name="Scroller",BackgroundTransparency=1,Position=c(0,e.PageHeaderHeight),Size=d(1,-4,1,-e.PageHeaderHeight),CanvasSize=d(),AutomaticCanvasSize=aB.Y,ScrollBarThickness=3,ScrollBarImageTransparency=.6,ScrollingDirection=Enum.ScrollingDirection.Y,ZIndex=5},dn)
g(dp,{ScrollBarImageColor3="Glyph"})
a("UIPadding",{PaddingTop=ar(0,2),PaddingBottom=ar(0,i.Phone and e.PagePadding or 2),PaddingLeft=ar(0,e.PagePadding),PaddingRight=ar(0,e.PagePadding-4)},dp)
a("UIListLayout",{Padding=ar(0,e.ColumnGap),SortOrder=Enum.SortOrder.LayoutOrder},dp)
local du=a("Frame",{Name="Columns",BackgroundTransparency=1,Size=d(1,0,0,0),AutomaticSize=aB.Y,LayoutOrder=2},dp)
local function dv(dw)
local dx=a("Frame",{Name=dw,BackgroundTransparency=1,Position=d(dw=="Left"and 0 or.5,dw=="Left"and 0 or e.ColumnGap/2,0,0),Size=d(.5,-e.ColumnGap/2,0,0),AutomaticSize=aB.Y},du)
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
aE.Release()
if du and du.Host.Built then
du.Tall=e.PageHeaderHeight+du.Scroller.AbsoluteCanvasSize.Y/n.Scale+10 end
dd.Scope.hidden=false
dd:Build()
c_(dd.Scope)
dd:CatchUp()
j.ActiveTab=de
at"Tab"
for dv,dw in ac(j.Tabs)do
if dw~=de and dw.Open then
dw.Open=false
M(dw)end end
if du then
du.Host.Scope.hidden=true end
O(du and du.Host.Built and du or nil,de,du and table.find(j.Tabs,de)<table.find(j.Tabs,du)and-1 or 1)
dn.Visible=true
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
if not aT(du)or q then
return end
de.SuppressClick=false
local dv,dw=du.UserInputType==aJ.Touch,du.Position
local dx,dy,dz=false,false,nil
local function dA()
if q or dy or h.Unloaded or#j.Tabs<2 then
return end
dx,de.SuppressClick=true,true
V(de)end
if dv then
dz=av(e.DragHold,dA)end
a4(du,function(dB)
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
local dx=a6(dw,8,11)
g(dx,{BackgroundTransparency=function()
return de.Open and s()or 1 end})
return dw,dx end
function de.BuildDrawer()
if de.Bead then
return end
local dw,dx=dv()
de.BeadBody=dx
de.Bead=bw(dw,de.BeadBody,bW.Bead)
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
local dD=cw(i,dd,function()
return dq end,dy,dz,dx(),dA,dB,dC)
dw(dy,dD)
return dD end
function de:AddRightGroupbox(dy,dz,dA,dB,dC)
local dD=cw(i,dd,function()
return dr end,dy,dz,dx(),dA,dB,dC)
dw(dy,dD)
return dD end
local function dy(dz,dA)
local dB=cW(i,dd,dz,dx())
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
return if dz.IsNormal then bl()else f.Warning end
if not dA then
if dC.Visible==false then
return end
local dE=a("Frame",{Name="WarningBox",Size=d(1,0,0,0),AutomaticSize=aB.Y,LayoutOrder=1,Visible=false},dp)
g(bJ(dE,e.CardRadius),{Color=dD,Transparency=function()
return.6 end})
local dF=a("Frame",{BackgroundTransparency=1,Size=d(1,0,0,0),AutomaticSize=aB.Y},dE)
a("UIPadding",{PaddingTop=ar(0,11),PaddingBottom=ar(0,12),PaddingLeft=ar(0,52),PaddingRight=ar(0,14)},dF)
bn(dF,2)
local dG=g(a("Frame",{Name="Tile",BackgroundTransparency=.8,Position=c(12,12),Size=c(28,28),ZIndex=3},dE),{BackgroundColor3=dD})
an(dG,8)
dA={Box=dE,Tile=dG}
dA.Title=g(aq(dF,{TextSize=14,Size=d(1,0,0,18),LayoutOrder=1}),{TextColor3="TextPrimary"})
dA.Text=g(aq(dF,{FontFace=ax,TextSize=13,RichText=true,TextWrapped=true,TextTruncate=aL.None,TextYAlignment=Enum.TextYAlignment.Top,Size=d(1,0,0,0),AutomaticSize=aB.Y,LayoutOrder=2}),{TextColor3="TextSecondary"})end
local dE=if dC.IsNormal then"info"else"triangle-alert"
if dA.Name~=dE then
dA.Name=dE
if dA.Sign then
dA.Sign:Destroy()end
dA.Sign=aV(dA.Tile,dE,nil,17,4)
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
dz=bZ(dz or{},dC)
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
bh[dd],dd.TextSize=nil,_ and 11 or 14
if not _ then
a8(dd)end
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
local k,l,m,n=ba,a5,bu,aU
local o={"Top","Right","Bottom","Left"}
local p=aq
local q=.35
local r=.15
function aS.Pill(s)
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
local G=1
local H=a("UIScale",{},a("Frame",{Name="Scaled",BackgroundTransparency=1},F))
local I=a("Frame",{Name="Bubble",BackgroundTransparency=1,Visible=false},H.Parent)
local J=bs(I,17,"ShadowTransparency",1)
local K=a("Frame",{Name="Body",BackgroundColor3=as(1,1,1),Size=ah(1,1),ZIndex=2},I)
local L=aH()
local M=an(K,z.Rest.Radius)
g(a("UIGradient",{Rotation=90},K),{Color=b2})
local N=b1(K,z.Rest.Radius,.8,3)
local O=g(a("UIStroke",{Transparency=bG()},K),{Color="Rim"})
local P={}
for Q=1,2 do
P[Q]=bI(I,3)
P[Q].size=0 end
local Q=a("Frame",{Name="Clip",BackgroundTransparency=1,ClipsDescendants=true,Size=ah(1,1),ZIndex=4},I)
local R=a("Frame",{Name="Inner",BackgroundTransparency=1,Size=ah(1,1)},Q)
local function S(T)
local U=a("Frame",{Name="Signal",BackgroundTransparency=1,AnchorPoint=ab(.5,.5),Size=c(11,11),ZIndex=5},T)
local V={}
for W=0,2 do
for X=0,W do
V[#V+1]={Column=W,Frame=a("Frame",{Position=c(W*4,8-X*4),Size=c(3,3),ZIndex=5},U)}end end
local W
local function X(Y)
for Z,_ in ac(V)do
local dc=_.Column<(W or 0)
local dd,de=if dc then aw.StrengthColor(W)else f.Glyph,dc and 0 or.65
if Y then
ad(_.Frame,aa.Leave,{BackgroundColor3=dd,BackgroundTransparency=de})else
_.Frame.BackgroundColor3,_.Frame.BackgroundTransparency=dd,de end end end
return U,function(Y,Z)
if Y==W and not Z then
return end
local _=W~=nil and not Z
W=Y
X(_)end end
local T=a("Frame",{Name="Face",BackgroundTransparency=1,AnchorPoint=ab(.5,.5),Position=ah(.5,.5),Size=ah(1,1),ZIndex=5},R)
local U=bv(T,5,28,28)
local V=g(a("ImageLabel",{Name="Icon",BackgroundTransparency=1,AnchorPoint=ab(.5,.5),Position=ah(.5,.5),Size=c(18,18),ScaleType=Enum.ScaleType.Fit,ZIndex=6},U),{ImageColor3=aG})
local W=g(t(U,{Name="Letter",TextSize=14,Size=ah(1,1),TextXAlignment=ap.Center,ZIndex=6}),{TextColor3=aG})
local X=a("Frame",{Name="Stats",BackgroundTransparency=1,AnchorPoint=ab(.5,.5),Position=ah(.5,.5),Size=ah(1,1),ZIndex=5},T)
local Y,Z=S(X)
local _=g(t(X,{Name="Ping",Text="--",TextSize=13,AnchorPoint=ab(.5,.5),Size=c(36,16),TextXAlignment=ap.Center,TextTruncate=aL.None,ZIndex=5}),{TextColor3="TextPrimary"})
local dc=g(t(T,{Name="Label",Text=y,TextSize=14,AnchorPoint=ab(0,.5),Position=d(0,45,.5,0),Size=d(1,-116,0,20),Visible=false,ZIndex=5}),{TextColor3="TextPrimary"})
local dd,de
local function df()
dd=ai(180,math.ceil(aD(y,14,Enum.Font.GothamBold)/a_()*1.06)+4)
de=45+dd+14+11+8+34+8 end
df()
local dg=a("Frame",{Name="Sliver",BackgroundTransparency=1,Position=ah(.5,.5),Visible=false,ZIndex=5},R)
local dh={}
local function di(dj,dk,dl)
dh[dj]={Frame=dk,Scale=a("UIScale",{Scale=dl},dk),Small=dl,On=false,Token=0}end
di("Full",T,0)
di("Stats",X,0)
di("Tuck",dg,0)
local function dj(dk,dl,dm,dn)
local dp=dh[dk]
if not dp or dl==dp.On then
return end
dp.On=dl
dp.Token+=1
local dq=dp.Token
if dn or not I.Visible then
if dp.Tween then
dp.Tween:Cancel()end
dp.Scale.Scale,dp.Frame.Visible=dl and 1 or dp.Small,dl elseif not dl then
dp.Tween=ad(dp.Scale,aa.Press,{Scale=dp.Small})
av(aa.Press.Time,function()
if dq==dp.Token then
dp.Frame.Visible=false end end)else
av(dm and aa.Press.Time or 0,function()
if dq~=dp.Token then
return end
dp.Frame.Visible=true
dp.Tween=ad(dp.Scale,aa.Enter,{Scale=1})end)end end
local dk={}
for dl=1,3 do
dk[dl]=a("Frame",{AnchorPoint=ab(.5,.5),Size=c(3,3),ZIndex=5},dg)
an(dk[dl],1)end
local dl=a("TextButton",{Name="Hitbox",BackgroundTransparency=1,ZIndex=6},I)
local dm
local function dn(dp)
local dq=aw.Strength(aw.Ping)
local dr=aw.Ping and tostring(ag(aw.Ping+.5))or"--"
if E.mode=="Tuck"then
if dq~=E.sliverShown or dp then
E.sliverShown=dq
for ds,dt in ac(dk)do
dt.BackgroundColor3=if ds<=ae(1,dq)then aw.StrengthColor(dq)else f.Glyph
dt.BackgroundTransparency=ds<=ae(1,dq)and 0 or.6 end end
return end
Z(dq,dp)
if _.Text~=dr then
_.Text=dr end
if dm and E.mode=="List"then
dm.Refresh(dq,dr,dp)end end
g(dg,{BackgroundColor3=function()
task.defer(function()
if not h.Unloaded and I.Visible then
dn(true)end end)
return bl()end})
local dp,dq=ab(1,1),{0,0,0,0}
local function dr()
G=b.ScaleFor(z.ListWidth+24,260)
H.Scale=G
dp=F.AbsoluteSize
local ds,dt=s.ScreenGui.AbsolutePosition,F.AbsolutePosition
local du=dt+dp-(ds+s.ScreenGui.AbsoluteSize)
dq={ds.Y-dt.Y-10,du.X-10,du.Y-10,ds.X-dt.X-10}
for dv,dw in ac(dq)do
dq[dv]=ae(0,dw/G)end
dp/=G end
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
if h.IsMobile then
if dA==l then
dF=ai(dF,dC*.56)end
if dA==n then
dE=ae(dE,dC*.44)end
if dA==m then
dE,dF=ae(dE,dC*.36),ai(dF,dC*.64)end end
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
local dC=ae(1,#u.Tabs)*z.ListRow
return ai(z.ListHead+dC+z.ListFoot,dp.Y-2*z.ListJoin-16)end
local dC={0,0,0,0}
local dD,dE={0,0,0,0},{0,0,0,0}
local dF,dG,dH=0,0,0
local function dI()
local dJ=E.mode
if dJ=="Window"then
local dK
dE[1],dE[2],dE[3],dE[4],dK=s.PillWindowRect(F,G)
dG,dH=h.CornerRadius*dK,0
return end
if not E.docked then
local dK,dL=de,z.FloatHeight
if dJ=="List"then
dK,dL=z.ListWidth,dB()end
local dM=af(E.at.X,dK/2+6,ae(dK/2+6,dp.X-dK/2-6))
local dN=af(E.at.Y,dL/2+6,ae(dL/2+6,dp.Y-dL/2-6))
dE[1],dE[2],dE[3],dE[4]=dM-dK/2,dN-dL/2,dM+dK/2,dN+dL/2
dG,dH=dJ=="List"and z.ListRadius or z.Rest.Radius,0
return end
local dK,dL=dv(E.s)
if dJ=="List"then
local dM=dK%2==1
local dN,dO=dM and z.ListWidth or dB(),dM and dB()or z.ListWidth
local dP=dN/2
local dQ=ds(dK)
dL=af(dL,dP+z.ListJoin+4,ae(dP+z.ListJoin+4,dQ-dP-z.ListJoin-4))
dE[1],dE[2],dE[3],dE[4]=dz(dK,dL-dP,dL+dP,dO+dq[dK])
dG,dH=z.ListRadius,z.ListJoin
return end
local dM=dJ=="Tuck"and z.Tuck or z.Rest
local dN,dO=dM.Depth,dM.Length
if dJ=="Drag"then
dN+=af((E.pull or 0)*.42,0,26)elseif dJ=="Rest"then
dN+=(E.near and 4 or 0)-(E.press and 3 or 0)end
dE[1],dE[2],dE[3],dE[4]=dA(E.s,dO,dN)
local dP=ai(dL,ds(dK)-dL)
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
local dP,dQ=self.s-self.sGoal,dJ and au.Grip or self.glide or au.Glide
if aj(dP)>.3 or aj(self.sSpeed)>4 then
dL(function()
self.s,self.sSpeed=am.Solve(self.s,self.sSpeed,self.sGoal,dQ,1,dN)end)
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
dC[dS],dD[dS]=am.Solve(dC[dS],dD[dS],dE[dS],dU and not dR and au.Quick or au.Move,1,dN)
dO=true else
dC[dS],dD[dS]=dE[dS],0 end end
if aj(dG-dF)>.1 then
dF+=(dG-dF)*(1-math.exp(-18*dN))
dO=true else
dF=dG end
for dS,dT in ac(P)do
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
dO.want=af(ai(dH+af(d0*.03,-5,16),d1-dV,d_),0,40)
if dH==0 then
dO.want=0 end
local d2=ag(ai(dO.size,ae(0,d_))+.5)
dO.Place(L,dP,dQ,d2,ae(dR,0)-dW,ae(dS,0)-dX,ai(dT,dp.X)-dW,ai(dU,dp.Y)-dX,dY)end
function E:Render()
local dO,dP,dQ,dR=ag(dC[1]+.5),ag(dC[2]+.5),ag(dC[3]+.5),ag(dC[4]+.5)
dQ,dR=ae(dQ,dO+4),ae(dR,dP+4)
local dS=self.docked and self.mode~="Window"
local dT={dS and dP<=1,dS and dQ>=dp.X-1,dS and dR>=dp.Y-1,dS and dO<=1}
local dU=ag(ai(dF,(dQ-dO)/2,(dR-dP)/2)+.5)
local dV=dU+1
local dW,dX=dT[n]and-dV or dO,dT[k]and-dV or dP
local dY,dZ=dT[l]and dp.X+dV or dQ,dT[m]and dp.Y+dV or dR
L(I,"Position",c(dW,dX))
L(I,"Size",c(dY-dW,dZ-dX))
L(M,"CornerRadius",ar(0,dU))
L(N,"SliceScale",ae(dU,1)/e.SliceBaseRadius)
local d_=af(dU*1.3,12,28)
L(J,"SliceScale",d_/e.GlowRingInset)
L(J,"Size",d(1,d_*2,1,d_*2))
local d0,d1=(dT[n]and dV+dq[n]or 0),(dT[k]and dV+dq[k]or 0)
local d2,d3=(dT[l]and dV+dq[l]or 0),(dT[m]and dV+dq[m]or 0)
L(R,"Position",c(d0,d1))
L(R,"Size",d(1,-d0-d2,1,-d1-d3))
local d4={}
for d5=1,4 do
if dT[d5]then
d4[#d4+1]=d5 end end
if#d4==0 or#d4>2 then
for d5,d6 in ac(P)do
d6.want=0
L(d6.Clip,"Visible",false)
d6.key=nil end else
local d5,d6=d4[1],d4[2]or d4[1]
if d5==k and d6==n then
d5,d6=d6,d5 end
dN(P[1],d5,false,dO,dP,dQ,dR,dU,dW,dX,dZ-dX)
dN(P[2],d6,true,dO,dP,dQ,dR,dU,dW,dX,dZ-dX)end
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
am.Wake(E)end
local dP,dQ
local function dR(dS)
if dS then
pcall(task.cancel,dS)end end
local dS={}
local function dT(dU,dV,dW)
if dU.Position==dV then
return end
if dW and I.Visible then
dS[dU]=ad(dU,aa.Hover,{Position=dV})else
if dS[dU]then
dS[dU]:Cancel()end
dU.Position=dV end end
local function dU()
local dV=E.mode
local dW,dX,dY=dV=="List",dV=="Tuck",not E.docked
local dZ=dv(E.s)
local d_=dY or dZ%2==1
local d0=dV=="Drag"and not dY and E.corner
local d1=not dW and not dX and dV~="Window"
local d2,d3=dh.Full.On,dh.Stats.On
local d4=d2 or dh.Tuck.On or dh.List~=nil and dh.List.On
if dX then
for d5,d6 in ac(dk)do
L(d6,"Position",d(.5,d_ and(d5-2)*7 or 0,.5,d_ and 0 or(d5-2)*7))end elseif d1 then
L(dc,"Visible",dY)
b.ShowTab(L,V,W,u.ActiveTab,y)
local d5,d6,d7
local d8=(z.Rest.Depth-z.Rest.Length)/2
if d0 then
d5=ah(.5,.5)elseif dY then
d5,d6,d7=d(0,z.FloatHeight/2,.5,0),d(1,-56,.5,0),d(1,-26,.5,0)elseif d_ then
d5,d6,d7=d(.5,d8,.5,0),d(.5,1,.5,0),d(.5,29,.5,0)else
d5,d6,d7=d(.5,0,.5,d8),d(.5,0,.5,5),d(.5,0,.5,29)end
dT(U,d5,d2)
if d6 then
dT(Y,d6,d2 and d3)
dT(_,d7,d2 and d3)end
dj("Stats",not d0,false,not d2)end
dj("Full",d1,d4)
dj("Tuck",dX,d4)
dj("List",dW,d4)
local d5=dX and(h.IsMobile and 34 or 6)or 0
L(dl,"Position",c(-d5,-d5))
L(dl,"Size",d(1,d5*2,1,d5*2))
L(dl,"Visible",not dW and dV~="Window")
aw.CountFrames("pill",dW)end
E.Layout=dU
local dV
local function dW()
dR(dP)
dP=av(z.TuckAfter,function()
if not h.Unloaded and E.mode=="Rest"and E.docked and not E.press and not E.near then
dV"Tuck"end end)end
dV=function(dX)
E.mode=dX
dU()
dn(true)
if dX=="Rest"then
dW()end
if dm and dX~="List"then
dm.Watch(false)end
dO()end
E.SetMode=dV
local dX
local function dY(dZ)
return(ab(dZ.X,dZ.Y)-F.AbsolutePosition)/G end
local function dZ()
local d_=a("Frame",{Name="List",BackgroundTransparency=1,Visible=false,ZIndex=6},R)
local d0=a("TextButton",{Name="Head",BackgroundTransparency=1,Size=d(1,0,0,z.ListHead),ZIndex=6},d_)
local d1=g(t(d0,{Text=y,TextSize=14,Position=c(18,2),Size=d(1,-52,1,0),ZIndex=7}),{TextColor3="TextPrimary"})
local d2,d3=cQ(d0,7)
d2.Position=d(1,-22,.5,2)
for d4,d5 in ac(d3)do
g(d5,{BackgroundColor3="TextMuted"})end
local d4=a("ScrollingFrame",{Name="Rows",BackgroundTransparency=1,ScrollBarThickness=0,ScrollingDirection=Enum.ScrollingDirection.Y,Position=c(0,z.ListHead),Size=d(1,0,1,-z.ListHead-z.ListFoot),CanvasSize=d(),ZIndex=6},d_)
local d5=a("Frame",{Name="Foot",BackgroundTransparency=1,AnchorPoint=ab(0,1),Position=d(0,0,1,-4),Size=d(1,0,0,26),ZIndex=6},d_)
g(a("Frame",{Name="Line",Position=c(18,-5),Size=d(1,-36,0,1),BackgroundTransparency=.86,ZIndex=6},d5),{BackgroundColor3="Rim"})
local d6,d7=S(d5)
d6.Position=d(0,23,.5,0)
local function d8(d9,ea,eb,ec,ed)
return g(t(d5,{TextSize=12,FontFace=ed,AnchorPoint=ab(ea,0),Position=d9,Size=d(0,56,1,0),TextXAlignment=eb,TextTruncate=aL.None,ZIndex=7}),{TextColor3=ec})end
local d9=d8(c(35,0),0,ap.Left,"TextPrimary",bq)
local ea=d8(d(.5,14,0,0),.5,ap.Center,"TextSecondary",ax)
local eb=d8(d(1,-18,0,0),1,ap.Right,"TextSecondary",ax)
local ec={Frame=d_,Title=d1}
function ec.Refresh(ed,ee,ef)
d7(ed,ef)
local eg=aw.Clock(os.clock()-aw.SessionStart):gsub("^00:","")
for eh,ei in pairs{[d9]=ee.." ms",[ea]=(aw.Fps>0 and aw.Fps or"--").." fps",[eb]=eg}do
if eh.Text~=ei then
eh.Text=ei end end end
local ed={}
function ec.Fill()
for ee,ef in ac(u.Tabs)do
local eg=ed[ef]
if not eg then
eg={}
eg.Button=a("TextButton",{Name="Tab_"..ef.Name,BackgroundTransparency=1,Size=d(1,0,0,z.ListRow),ZIndex=6},d4)
eg.Plate=g(a("Frame",{Position=c(9,1),Size=d(1,-18,1,-2),BackgroundTransparency=1,ZIndex=6},eg.Button),{BackgroundColor3="LensTint"})
an(eg.Plate,9)
eg.Tile=bv(eg.Button,6,24,24,7)
eg.Tile.Position=d(0,27,.5,0)
eg.Open=a6(eg.Plate,9,6,true)
local eh=function()
return u.ActiveTab==ef and aG()or f.TextSecondary end
if ef.IconImage then
eg.Glyph=g(a("ImageLabel",{AnchorPoint=ab(.5,.5),Position=d(0,27,.5,0),Size=c(17,17),BackgroundTransparency=1,Image=ef.IconImage.Image,ImageRectOffset=ef.IconImage.ImageRectOffset,ImageRectSize=ef.IconImage.ImageRectSize,ScaleType=Enum.ScaleType.Fit,ZIndex=7},eg.Button),{ImageColor3=eh})else
eg.Mark=g(a("Frame",{AnchorPoint=ab(.5,.5),Position=d(0,27,.5,0),Size=c(22,22),BackgroundTransparency=.9,ZIndex=6},eg.Button),{BackgroundColor3="LensTint"})
an(eg.Mark,7)
eg.Glyph=g(t(eg.Button,{Text=b.Initial(ef.Name),TextSize=12,AnchorPoint=ab(.5,.5),Position=d(0,27,.5,0),Size=c(20,20),TextXAlignment=ap.Center,ZIndex=7}),{TextColor3=eh})end
eg.Label=g(t(eg.Button,{Text=ef.Name,FontFace=ax,TextSize=h.IsMobile and 15 or 13,Position=c(47,0),Size=d(1,-63,1,0),ZIndex=7}),{FontFace=function()
return u.ActiveTab==ef and ay.Bold or ay.Medium end,TextColor3=function()
return u.ActiveTab==ef and f.TextPrimary or f.TextSecondary end})
function eg.Light(ei)
if ei then
at"Hover"end
if u.ActiveTab==ef then
return end
ad(eg.Plate,ei and aa.Hover or aa.Leave,{BackgroundTransparency=ei and.92 or 1})end
eg.Button.MouseEnter:Connect(function()
if not dJ then
eg.Light(true)end end)
eg.Button.MouseLeave:Connect(function()
if not dJ then
eg.Light(false)end end)
function eg.Pick()
ef:Show()
h:Toggle(true)end
eg.Button.MouseButton1Click:Connect(eg.Pick)
ed[ef]=eg end
local eh=u.ActiveTab==ef
eg.Button.Position=c(0,(ee-1)*z.ListRow)
eg.Plate.BackgroundTransparency=1
eg.Open.Visible,eg.Tile.Visible=eh,eh
if eg.Mark then
eg.Mark.Visible=not eh end
eg.Label.FontFace=eh and ay.Bold or ay.Medium
eg.Label.TextColor3=eh and f.TextPrimary or f.TextSecondary
eg.Glyph[ef.IconImage and"ImageColor3"or"TextColor3"]=eh and aG()or f.TextSecondary end
d4.CanvasSize=c(0,#u.Tabs*z.ListRow)
d4.CanvasPosition=ab(0,ae(0,(table.find(u.Tabs,u.ActiveTab)or 1)-3)*z.ListRow*G)end
d0.InputBegan:Connect(function(ee)
dX(ee)end)
d5.InputBegan:Connect(function(ee)
dX(ee)end)
d0.MouseButton1Click:Connect(function()
if not E.carried then
h:Toggle(true)end end)
local ee
function ec.Point(ef)
local eg=ef*G+F.AbsolutePosition-d4.AbsolutePosition
local eh=eg.X>0 and eg.Y>0 and eg.X<d4.AbsoluteSize.X and eg.Y<d4.AbsoluteSize.Y
local ei=eh and u.Tabs[ag((eg.Y+d4.CanvasPosition.Y)/(z.ListRow*G))+1]
local ej=ei and ed[ei]or nil
if ej==ee then
return end
if ee then
ee.Light(false)end
if ej then
ej.Light(true)end
ee=ej end
function ec.LetGo()
local ef=ee
if ef then
ef.Light(false)
ee=nil
ef.Pick()end end
local ef
function ec.Watch(eg)
if ef then
ef:Disconnect()end
ef=eg and aN.InputBegan:Connect(function(eh)
if not aT(eh)and eh.UserInputType~=aJ.MouseButton2 or dJ or E.mode~="List"then
return end
local ei=dY(eh.Position)
if ei.X<dE[1]or ei.X>dE[3]or ei.Y<dE[2]or ei.Y>dE[4]then
dV"Rest"end end)or nil end
return ec end
function E.OpenList()
if E.mode=="List"or E.mode=="Window"or E.mode=="Hidden"then
return end
if not dm then
dm=dZ()
di("List",dm.Frame,.94)end
dm.Fill()
local d_=dv(E.s)
local d0=dm.Frame
d0.Size=c(z.ListWidth,dB())
local d1=not E.docked or d_%2==1
d0.AnchorPoint=ab(if d_==n and E.docked then 1 elseif d1 then.5 else 0,if d_==k and E.docked then 1 elseif d1 and E.docked then 0 else.5)
d0.Position=ah(d0.AnchorPoint.X,d0.AnchorPoint.Y)
dR(dP)
E.near,dK=false,nil
at"Open"
dV"List"
task.defer(function()
if E.mode=="List"then
dm.Watch(true)end end)end
local function d_()
return ab((dC[1]+dC[3])/2,(dC[2]+dC[4])/2)end
local function d0()
local d1,d2=dv(E.sGoal)
aC.Pill=if E.docked then string.format("%s:%.4f",o[d1],d2/ds(d1))else string.format("Float:%.4f:%.4f",E.at.X/dp.X,E.at.Y/dp.Y)
bm()end
local d1={ab(1,0),ab(0,1),ab(-1,0),ab(0,-1)}
local function d2(d3,d4)
E.docked,E.pull,E.sSpeed=d3,0,0
if d3 then
E.s,E.sGoal=d4,d4 end
at(d3 and"Drop"or"Lift")
dV"Drag"end
local function d3(d4)
if E.docked then
local d5,d6,d7=dw(d4)
if d6-z.Rest.Depth/2>z.Pull then
E.at=d4-dJ.grab
d2(false)
return end
local d8=dx(d5-dJ.lead,E.s)
local d9=dJ.side~=d7
dJ.side=d7
dL(function()
E.pull=ae(0,d6-z.Rest.Depth/2)
if not d9 then
E.s+=d8-E.sGoal end
E.sGoal=d8 end)else
if dJ.side then
dL(function()
E.at=d4-dJ.grab end)else
E.at=d4-dJ.grab end
dJ.side=dJ.side or k
local d5,d6,d7=dw(d4)
if d6<z.Catch then
dJ.lead,dJ.side=0,d7
d2(true,d5)
return end end
dO()end
local function d4(d5)
d5/=G
if E.docked then
dL(function()
E.pull=0 end)
local d6=d1[dv(E.s)]:Dot(d5)
local d7=dy(E.s+af(d6*r,-520,520))
local d8=d7-E.s
E.glide=au.Glide
E.sSpeed,E.sGoal=0,d7
if d8*d6>0 then
local d9=af(aj(d6/d8),1/r,math.sqrt(au.Move))
E.glide,E.sSpeed=d9*d9,af(d6,-aj(d9*d8),aj(d9*d8))end
at"Drop"else
local d6=d5*r
if d6.Magnitude>260 then
d6=d6.Unit*260 end
E.at+=d6
dI()
E.at=ab((dE[1]+dE[3])/2,(dE[2]+dE[4])/2)
for d7=1,4 do
dD[d7]=d7%2==1 and d5.X or d5.Y end
local d7={dE[2],dp.X-dE[3],dp.Y-dE[4],dE[1]}
local d8=k
for d9=2,4 do
if d7[d9]<d7[d8]then
d8=d9 end end
if d7[d8]<z.Magnet then
local d9=({E.at.X,E.at.Y,dp.X-E.at.X,dp.Y-E.at.Y})[d8]
d2(true,dy(dt(d8)+af(d9,1,ds(d8)-1)))end end
d0()
dU()
dK=function()
if E.mode=="Drag"and not dJ then
dV"Rest"end end
dO()end
dX=function(d5)
if dJ or E.mode=="Window"or E.mode=="Hidden"then
return end
local d6=E.mode=="List"
if d5.UserInputType==aJ.MouseButton2 and not d6 then
return E.OpenList()end
if not aT(d5)then
return end
local d7=d5.UserInputType==aJ.Touch
local d8=dY(d5.Position)
dJ={moved=false}
local d9=dJ
E.press,E.carried=dJ,false
E.sGoal,E.sSpeed=E.s,0
dO()
dR(dQ)
if not d6 then
dQ=av(q,function()
if dJ~=d9 or d9.moved or h.Unloaded then
return end
E.OpenList()
d9.list=E.mode=="List"end)end
a4(d5,function(ea)
if dJ~=d9 or E.mode=="Window"or E.mode=="Hidden"then
return end
local eb=dY(ea)
if d9.list then
d9.moved=d9.moved or(eb-d8).Magnitude>10
if d9.moved then
dm.Point(eb)end
return end
if not d9.moved then
if(eb-d8).Magnitude<(d7 and 10 or e.TapSlop)then
return end
d9.moved,E.carried=true,true
d9.grab,d9.lead=d8-d_(),dx((dw(d8)),E.s)-E.s
if d6 then
d9.grab,d9.lead=Vector2.zero,0 end
dV"Drag"end
d3(eb)end,function(ea,eb)
if dJ~=d9 then
return end
dJ,E.press=nil,nil
if h.Unloaded or E.mode=="Window"or E.mode=="Hidden"then
return end
dO()
if d9.list and not eb then
dm.LetGo()end
if d9.moved and not d9.list then
d4(ea)elseif not(eb or d6 or d9.list)then
h:Toggle(true)elseif E.mode=="Drag"then
d4(Vector2.zero)end end)end
dl.InputBegan:Connect(dX)
dl.MouseEnter:Connect(function()
if aN:GetLastInputType()==aJ.Touch then
return end
E.near=true
if E.mode=="Tuck"then
dV"Rest"else
dO()end end)
dl.MouseLeave:Connect(function()
if not E.near then
return end
E.near=false
dO()
if E.mode=="Rest"then
dW()end end)
aw.OnTick(function()
if I.Visible and E.mode~="Window"and E.mode~="Drag"then
dn()end end)
local d5={}
local function d6(d7,d8)
for d9,ea in ac(d5)do
ea:Cancel()end
az(d5)
for d9,ea in ac{{K,"BackgroundTransparency",0},{O,"Transparency",bG()},{N,"ImageTransparency",.8},{J,"ImageTransparency",f.ShadowTransparency}}do
local eb=1-(1-ea[3])*d7
if d8 then
ak(d5,ad(ea[1],d8,{[ea[2]]=eb}))else
ea[1][ea[2]]=eb end end end
local function d7()
dI()
for d8=1,4 do
dC[d8],dD[d8]=dE[d8],0 end
dF=dG
E:Render()end
local function d8()
dr()
local d9,ea,eb=tostring(aC.Pill):match"^(%a+):([%d%.]+):?([%d%.]*)$"
ea,eb=tonumber(ea),tonumber(eb)
if d9=="Float"and ea and eb then
E.docked,E.at=false,ab(af(ea,0,1)*dp.X,af(eb,0,1)*dp.Y)
E.s=dt(l)+dp.Y/2 else
local ec=table.find(o,d9)or l
local ed=table.find(o,d9)and ea or(h.IsMobile and.38 or.46)
E.docked=true
E.s=dy(dt(ec)+af(ed,.01,.99)*ds(ec))end
E.sGoal,E.sSpeed=E.s,0 end
function E:Cling(d9,ea)
dr()
ea/=G
local eb=d9==l and ea or dp.Y-ea
self.docked=true
self.s=dy(dt(d9)+af(eb,1,dp.Y-1))
self.sGoal,self.sSpeed=self.s,0
d0()end
function E:Pour(d9)
dr()
df()
self.opening=nil
if self.mode=="Hidden"then
self.mode="Window"
dU()
d7()
d6(0)
I.Visible=true end
d6(1,aa.Press)
av(aa.Press.Time,d9)end
function E:Shrink()
self.opening=nil
d6(1)
dV"Drag"
dK=function()
if self.mode=="Drag"and not dJ then
dV"Rest"end end end
function E:Grow(d9)
dr()
dV"Window"
self.opening=function(ea,eb,ec)
if ec-ea<(dE[3]-dE[1])*.8 then
return end
self.opening=nil
d9()
d6(0,aa.Hover)
local ed=B
av(aa.Hover.Time,function()
if ed~=B or self.mode~="Window"then
return end
self:Hide()end)end end
function E:Hide()
dR(dP)
dR(dQ)
if dm then
dm.Watch(false)end
aw.CountFrames("pill",false)
I.Visible=false
self.mode,self.opening,dK,self.near="Hidden",nil,nil,false end
function E:Beside(d9,ea)
return dv(self.sGoal)==d9 and dE[4]>dp.Y-ea end
function E:Retitle()
dc.Text=y
if dm then
dm.Title.Text=y end
df()
if self.mode~="Hidden"then
dU()
dO()end end
function E:Refit()
local d9,ea=dv(self.sGoal)
local eb=ea/ae(1,ds(d9))
local ec,ed=self.at and self.at.X/dp.X,self.at and self.at.Y/dp.Y
dr()
self.s=dy(dt(d9)+eb*ds(d9))
self.sGoal,self.sSpeed=self.s,0
if self.at then
self.at=ab(ec*dp.X,ed*dp.Y)end
if self.mode=="List"then
dV"Rest"end
if self.mode~="Hidden"then
d7()end end
h:OnUnload(function()
dR(dP)
dR(dQ)
if dm then
dm.Watch(false)end
F:Destroy()end)
s.ScreenGui:GetPropertyChangedSignal"DisplayOrder":Connect(function()
F.DisplayOrder=s.ScreenGui.DisplayOrder+1 end)
ci(F)
d8()
E.Shape,E.Gui=I,F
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
function s.PillWindowRect(G,H)
local I,J,K=v.Position,v.Size,bz.CurrentCamera and bz.CurrentCamera.ViewportSize
if not F or F.At~=I or F.Extent~=J or F.Screen~=K or F.DPI~=h.DPIScale then
local L=v.AbsolutePosition+v.AbsoluteSize/2-G.AbsolutePosition
local M=s:FitScale()
F={At=I,Extent=J,Screen=K,DPI=h.DPIScale,Middle=L,Scale=M}end
local L=F.Scale/H
local M,N=F.Middle/H,ab(J.X.Offset,J.Y.Offset)*L/2
return M.X-N.X,M.Y-N.Y,M.X+N.X,M.Y+N.Y,L end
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
function aS.Search(o,p)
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
bt(y,12,40)
local z=af(ag((o:PlacePopup(y,p,8,x)-n-4)/k),1,l)
local A=aV(y,"search",nil,15,3)
if A then
A.Position=c(25,j/2)
g(A,{ImageColor3="TextMuted"})end
g(a("Frame",{Position=c(12,j),Size=d(1,-24,0,1),BackgroundTransparency=.82,ZIndex=3},y),{BackgroundColor3="Rim"})
local B=g(a("TextBox",{Name="Search",BackgroundTransparency=1,Position=c(47,0),Size=d(1,-59,0,j),Text="",PlaceholderText="Search the menu",TextSize=14,TextXAlignment=ap.Left,ClearTextOnFocus=false,ZIndex=3},y),{TextColor3="TextPrimary",PlaceholderColor3="TextMuted",FontFace=bj.Medium.FontFace})
a8(B)
local C=a("ScrollingFrame",{Name="Results",BackgroundTransparency=1,Position=c(0,n),Size=d(1,0,0,k),CanvasSize=d(),ScrollBarThickness=2,ScrollingDirection=Enum.ScrollingDirection.Y,ZIndex=2},y)
g(C,{ScrollBarImageColor3="Accent"})
local D=g(aq(C,{FontFace=ax,TextSize=13,TextXAlignment=ap.Center,Size=d(1,0,0,k-2),ZIndex=3}),{TextColor3="TextMuted"})
local E,F,G={},{},aH()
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
local P=a6(O,8,2)
P.Position,P.Size=d(.5,0,.5,-1),d(1,0,1,-2)
bv(O,3,26,26).Position=N
if not h.IsMobile then
local Q=aD("Enter",11,Enum.Font.GothamBold)+14
M-=Q+6
local R=g(aq(O,{Name="Enter",Text="Enter",TextSize=11,TextXAlignment=ap.Center,BackgroundTransparency=.84,AnchorPoint=ab(1,.5),Position=d(1,-9,.5,-1),Size=c(Q,20),ZIndex=4}),{BackgroundColor3="LensTint",TextColor3="TextSecondary"})
an(R,6)end else
local P=g(a("Frame",{Size=d(1,0,1,-2),BackgroundTransparency=1,ZIndex=2},O),{BackgroundColor3="LensTint"})
an(P,8)
O.MouseEnter:Connect(function()
ad(P,aa.Hover,{BackgroundTransparency=.92})end)
O.MouseLeave:Connect(function()
ad(P,aa.Leave,{BackgroundTransparency=1})end)end
local P=L and aG or"TextSecondary"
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
local L=ai(#F,m)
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
function aS.Dialog(l)
local m=l.Window
function l:Ask(n,o,p)
local q=i-j*2
local r=a("Frame",{Name="Dialog",Size=c(i,0),ClipsDescendants=true})
bt(r,12,40)
local function s(t,u,v,w,x)
return g(aq(r,{Name=t,Text=u,FontFace=w,TextSize=v,RichText=t=="Description",TextWrapped=true,TextTruncate=aL.None,TextYAlignment=Enum.TextYAlignment.Top,AutomaticSize=aB.Y,Position=c(j,j),Size=c(q,0),ZIndex=3}),{TextColor3=x})end
local t=s("Title",tostring(n.Title or"Are you sure?"),15,nil,"TextPrimary")
local u=tostring(n.Description or n.Text or"")
local v=u~=""and s("Description",u,13,ax,"TextSecondary")
local function w(x,y)
if v then
local z=l.Holder.Size.Y.Offset-16-j*2-x-8-16-k
if y>z then
y,v.AutomaticSize,v.TextTruncate,v.Size=z,aB.None,aL.AtEnd,c(q,z)end
v.Position=c(j,j+x+8)
x+=8+y end
return j+x+16+k+j end
local x=w(cf(t.Text,15,q),cf(u,13,q))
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
g(a("UIGradient",{},I),D and{Color=a3}or a0("Buttons",90))
local J=g(ao.Border(I,F),{Color=B.Risky and"Danger"or D and"Accent"or"Rim"})
g(aq(I,{Text=tostring(B.Text or B[1]or"OK"),TextSize=13,TextXAlignment=ap.Center,Position=c(6,0),Size=d(1,-12,1,0),ZIndex=4}),{TextColor3=function()
return D and aG()or b.Button.Text(C)end})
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
p=bZ(p,{Buttons=q,Dismissable=p.OutsideClickDismiss})end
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
aE.Release()end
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
bB()
ce()
self:UpdateKeybindFrame()
local o=self.Window and self.Window._W
if o and o.Customizing then
o.Customizing.Refresh()end end
if b4()then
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
local v=p and p.Holder.Visible and cI(o)
self.ThemeMorph=bf.Heartbeat:Connect(function(w)
r+=w
if r>=j then
self.ThemeMorph:Disconnect()
self.ThemeMorph=nil
return n()end
if r-s<1/61 then
return end
s=r
local x=cA:GetValue(r/j,Enum.EasingStyle.Quint,Enum.EasingDirection.Out)
for y,z in pairs(l)do
local A=q[y]
if al(A)=="number"then
f[y]=A+(z-A)*x elseif A then
f[y]=A:Lerp(z,x)end end
for y,z in pairs(u)do
local A={}
for B=0,4 do
local C=B/4
A[B+1]=aK(C,b.Sample(z.a.Stops,C):Lerp(b.Sample(z.b.Stops,C),x))end
b.Painted[y]={Sequence=aM(A),Color=z.b.Color,Stops=z.b.Stops,Angle=z.a.Angle+(z.b.Angle-z.a.Angle)*x}end
bB(true,not(p and p.Holder.Visible),v and v())end)else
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
if not j and not rawget(aQ,i)then
return i==b.DEFAULT_NAME end
if not self:_mayRestyle()then
return true end
local k=j and b.Copy(j.look)or{base=i,paint={},set={}}
k.name,k.mine=i,j~=nil
self.AccentGradient=nil
self:_showLook(k,cB)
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
bB(true)
local m=self.Window and self.Window._W
if m and m.Customizing then
m.Customizing.Refresh()end end
function h:FactoryReset()
c9()
cq()
self.AccentGradient=nil
self:_showLook({base=b.START,paint={},set={}},cB)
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
l.WindowClear,l.PopupClear=ai(j.PaneTransparency*.5,.16),0 end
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
self.Window:_rescale()
self.Window._W.OnViewportChanged()end
self:SetNotifySide(self.NotifySide)
self:UpdateKeybindFrame()end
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
aE.Stop()
for j in pairs(table.clone(b0))do
j()end
for j,k in ac(self.Signals)do
pcall(function()
k:Disconnect()end)end
for j,k in ac(self.UnloadSignals)do
task.spawn(k)end
if self.ScreenGui then
pcall(function()
self.ScreenGui:Destroy()end)end
az(bd)
az(be)
if aW then
pcall(function()
aW:Destroy()end)end
if by then
pcall(function()
by:Destroy()end)end
for j,k in pairs(bO)do
pcall(function()
k:Destroy()end)
bO[j]=nil end
az(self.Registry)
az(br)
az(bX)
az(bY)
az(bi.Members)
az(ao.Bound)
az(bh)
az(aA.New)
az(aA.Lists)end
local j,k=pcall(getgenv)
k=j and k or _G
k.Library=h
return h end
