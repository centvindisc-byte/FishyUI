-- Generated from src/ by tools/build.sh: edit src/, not this. To write a script with it, read API.md instead.
--[[
    FishyUI — liquid glass UI library by Fishy Studios
    Drop-in API replacement for deividcomsono/Obsidian

    Target : Roblox client, Luau, any executor. Also previews in Studio edit mode.
    Load   : loadstring(game:HttpGet("https://raw.githubusercontent.com/centvindisc-byte/FishyUI/main/Library.lua"))()
]]
local d,c,ah,ao,ad,as,ae,ai,af,ag,al,ak,ap,au,ab,aj,az,aH,aO,aI,aB,aP=UDim2.new,UDim2.fromOffset,UDim2.fromScale,UDim.new,Vector2.new,Color3.new,math.max,math.min,math.clamp,math.floor,math.abs,table.insert,Enum.TextXAlignment,task.delay,ipairs,typeof,Enum.AutomaticSize,Enum.UserInputType,ColorSequenceKeypoint.new,Enum.TextTruncate,table.clear,ColorSequence.new
local function aR(i)
local j=game:GetService(i)
return aj(cloneref)=="function"and cloneref(j)or j end
local by=aR"GuiService"
local b2=aR"HttpService"
local a5=aR"Players"
local bi=aR"RunService"
local b3=aR"TextService"
local cC=aR"TweenService"
local aN=aR"UserInputService"
local bL=aR"Workspace"
local function aX(...)
local i,j={},{...}
for k=1,#j,2 do
ak(i,NumberSequenceKeypoint.new(j[k],j[k+1]))end
return NumberSequence.new(i)end
local bj=Font.fromEnum(Enum.Font.GothamBold)
local aw=Font.new(bj.Family,Enum.FontWeight.Medium)
local b4=Font.fromEnum(Enum.Font.RobotoMono)
local aA={Bold=bj,Medium=aw,Mono=b4,Room=1}
local aS={Dusk={"323337 292A2E 232427 B2B5C0 AAADB8 8C8F9A D6D9E4 0E0E11 9DB3E0 7B93C8 F4F5F9 A8ABB6 060609 F1F2F6 BABDC7 9497A2","0.04 0.88 0.72 0.97 0.94 0.62 0.62",Deep="191A1D",CardFill=.66,Calm=.6},Slate={"242933 1A1E26 14171E 96A4BC 92A0B8 74829C C8D6EE 06080C 86AAD2 6A8FBB F2F6FB 98A4B8 020408 EEF2F8 B0BACA 8893A6","0.04 0.88 0.72 0.97 0.94 0.62 0.62",Deep="0F1218",CardFill=.66,Calm=.6},Sand={"353332 2A2827 222120 BEB8B0 B6B0A8 98928A E6DFD6 100F0E D6BA96 BFA079 FAF7F3 B4AEA6 080706 F5F3F0 C5C0B9 A09A92","0.04 0.88 0.72 0.97 0.94 0.62 0.62",Deep="1B1A19",CardFill=.66,Calm=.6},Amethyst={"261642 0F091B 07030F E2D2FF E8E0FF C0A6F8 DECEFF 000000 CD91FF 9D5BFF FFFFFF B2A0CD 030108 F8F6FD C0B7D8 968BB4","0.3 0.66 0.5 0.9 0.94 0.72 0.55"},Glacier={"183250 0A1526 040712 CEEAFF DEF0FF 94C6F4 C8E6FF 000814 7CD0FF 3E96EE FFFFFF 9AB8D2 01040A F4FAFF B4CCE2 809AB4","0.44 0.46 0.34 0.82 0.93 0.66 0.62",Clear=.09},Sakura={"4E1E38 1C0A18 0B040C FFD8EA FFE4F0 F6A2CC FFD2E6 0A0006 FF8EC2 E85298 FFFFFF D6AAC0 080206 FFF7FB E6C0D2 B28A9E","0.3 0.62 0.48 0.9 0.94 0.72 0.55"},Aurora={"10423E 091822 0D0618 C6FFEC D6FFF2 96CEEE BEFAE4 000808 62F2C2 26C696 FFFFFF 9ACEC0 010606 F2FFFA B0DED0 7CAA9E","0.3 0.6 0.45 0.88 0.94 0.72 0.55",Clear=.09},Onyx={"24221F 131211 0A0A09 96886E D2C4AA 968468 ECD4A4 000000 EAC278 C69646 FCF6EA ACA292 000000 F6F1E8 C0B7A8 8A8276","0.04 0.9 0.7 1 0.95 0.6 0.35"},Frost={"FCFDFF EAEFF8 D6DEEE A0AECC FFFFFF CED8EC 2E4074 2E4074 4070F0 2852D6 FFFFFF 606A84 1E2848 161A28 465068 7A8498","0.16 0.3 0.42 0.78 0.95 0.93 0.72"},Neon={"240836 0D0419 04020C FF54CC FF8CDE 5CDEFF FF7ADE 000000 48ECFF FF48C0 FFFFFF CC98E0 961496 FFF4FC DEB6E8 A27AB2","0.2 0.42 0.08 1 0.95 0.58 0.62"},Ember={"522610 1F0E08 0C0604 FFD6B2 FFE4CC F0A064 FFD0A2 080200 FF9E4A E86A28 FFFAF4 D6B092 0A0402 FFF8F0 E8C4A8 B08A6E","0.28 0.62 0.5 0.88 0.94 0.72 0.55"},Midnight={"08080A 030304 000000 484854 787882 50505A FFFFFF FFFFFF 8EA2FF 6270F2 F2F2F8 8E8E98 000000 EEEEF4 A2A2AC 666670","0.02 1 0.25 1 0.965 0.95 0.3"},Smoke={"303036 151518 08080A ECECF2 F0F0F6 B2B2BE F0F0F8 000000 EEEEF6 AAAAB8 1C1C20 AAAAB2 000000 F8F8FA C0C0C6 8C8C94","0.34 0.6 0.55 0.88 0.94 0.72 0.55",Clear=.1}}
for i,j in pairs(aS)do
local k={"PaneTop PaneMid PaneBottom Rim EdgeMid EdgeLow LensTint Field Accent AccentDeep Knob Glyph Shadow TextPrimary TextSecondary TextMuted","PaneTransparency EdgeTransparency BorderTransparency SheenTransparency CardTransparency FieldTransparency ShadowTransparency"}
local l={Deep=j.Deep and Color3.fromHex(j.Deep),CardFill=j.CardFill,Calm=j.Calm,Clear=j.Clear}
for m,n in ab(k)do
local o=j[m]:gmatch"%S+"
for p in n:gmatch"%S+"do
l[p]=if m==1 then Color3.fromHex(o())else tonumber(o())end end
aS[i]=l end
for i,j in pairs(aS)do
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
local aa=table.clone(aS.Dusk)
local aT="FishyUI"
local b5=aT.."/theme.txt"
local cD=.45
local b={MAX_STOPS=8,FILE=aT.."/looks.json",DEFAULT_NAME="My look",START="Dusk",READABLE=3.4,Parts={{Key="Window",Fill=true},{Key="Sidebar",Fill=true},{Key="Cards",Fill=true},{Key="Toggles",Fill=true},{Key="Sliders",Fill=true},{Key="Accent",Fill=true},{Key="Buttons",Fill=true},{Key="Fields",Fill=true},{Key="Tabs",Fill=true},{Key="Popups",Fill=true},{Key="Titles"},{Key="Text"},{Key="Small",Name="Small text"},{Key="Icons"},{Key="Knobs"},{Key="Borders"},{Key="Edge",Name="Edge light"},{Key="Shadow"}},PartNamed={},Settings={Clear={0,60,"a"},Cards={0,100,"b"},Edge={0,100,"c"},Shine={0,60,"d"},Shadow={0,100,"e"},Popups={0,40,"f"},WindowCorner={0,28,"g"},CardCorner={0,20,"h"},ButtonCorner={0,16,"i"},SwitchCorner={0,12,"j"},SliderHeight={12,28,"k"},Border={0,3,"l"},Weight={100,900,"m"},TextSize={85,120,"n"}},Current={base="Dusk",paint={},set={}},Saved={},Fonts={},Painted={}}
for i,j in ab(b.Parts)do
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
for n,o in ab(l.stops)do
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
local j={aO(0,i[1].color)}
local k=0
for l,m in ab(i)do
local n=af(m.position,0,1)
if n>k+.001 and n<.998 then
ak(j,aO(n,m.color))
k=n end end
ak(j,aO(1,i[#i].color))
return aP(j)end
function b.Readable(i,j,k,l)
local m=b.Luminance(j)>.4 and as()or as(1,1,1)
for n=1,40 do
if b.Contrast(k:Lerp(i,l),j)>=b.READABLE then
break end
i=i:Lerp(m,.06)end
return i end
function b.Resolve(i)
local j=table.clone(aS[i.base]or aS.Amethyst)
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
for C,D in ab(A.stops)do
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
for z,A in ab{"Danger","Warning","Success"}do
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
for k,l in ab(b.Parts)do
local m=i.paint[l.Key]
if m then
local n=string.format("p%d_%d_",l.Index,(m.angle or 90)%360)
for o,p in ab(m.stops)do
n..=p.color:ToHex():upper()..string.format("%02X",ag(p.position*100+.5))end
ak(j,n)end end
local k={}
for l,m in pairs(i.set)do
ak(k,"s"..b.Settings[l][3]..string.format("%d",ag(m+.5)))end
for l,m in pairs(i.tokens or{})do
if aj(m)=="Color3"then
ak(k,"t"..l.."_"..m:ToHex():upper())else
ak(k,"n"..l.."_"..string.format("%d",ag(m*1000+.5)))end end
table.sort(k)
for l,m in ab(k)do
ak(j,m)end
if i.font then
ak(j,"f"..i.font)end
if i.still then
ak(j,"x")end
if i.raw then
ak(j,"r")end
return table.concat(j,".")end
function b.Decode(i)
if aj(i)~="string"or#i>6000 then
return nil end
i=i:gsub("%s","")
if not i:match"^FISHY1%."then
return nil end
local j={base="Amethyst",paint={},set={}}
local function k(l)
return Color3.fromRGB(tonumber(l:sub(1,2),16),tonumber(l:sub(3,4),16),tonumber(l:sub(5,6),16))end
for l in i:gmatch"[^%.]+"do
local m,n=l:sub(1,1),l:sub(2)
if m=="b"and rawget(aS,n)then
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
local q=o and aa[o]
if m=="t"and aj(q)=="Color3"and#p==6 then
j.tokens=j.tokens or{}
j.tokens[o]=k(p)elseif m=="n"and aj(q)=="number"and tonumber(p)then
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
while j==b.DEFAULT_NAME or rawget(aS,j)or b.Find(j)do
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
for q,r in ab(p)do
if l<r then
return o[q]end end
return"Red"end
local k,l=j(i[1].color),j(i[#i].color)
return k==l and k or k.." to "..l:lower()end
function b.Save()
if aj(writefile)~="function"then
return end
local i={}
for j,k in ab(b.Saved)do
i[j]={name=k.name,code=b.Encode(k.look)}end
pcall(function()
if aj(isfolder)=="function"and aj(makefolder)=="function"and not isfolder(aT)then
makefolder(aT)end
writefile(b.FILE,b2:JSONEncode{version=2,current=b.Encode(b.Current),mine=b.Current.mine==true,saved=i})end)end
function b.Load()
if aj(readfile)~="function"or aj(isfile)~="function"then
return nil end
local i
pcall(function()
if isfile(b.FILE)then
local j=b2:JSONDecode(readfile(b.FILE))
i=b.Decode(j.current)
if i then
i.mine=j.mine==true end
if not j.version and j.current=="FISHY1.bAmethyst"and not i.mine then
i=nil end
aB(b.Saved)
for k,l in ab(aj(j.saved)=="table"and j.saved or{})do
local m=aj(l)=="table"and b.Decode(l.code)
local n=m and b.FreeName(b.CleanName(l.name))
if m and n~=""and#b.Saved<24 then
ak(b.Saved,{name=n,look=m})end end elseif isfile(b5)then
local j=readfile(b5)
if j~="Amethyst"and rawget(aS,j)then
i={base=j,paint={},set={}}end end end)
return i end
local b6={b.DEFAULT_NAME}
function b.Find(i)
for j,k in ab(b.Saved)do
if k.name==i then
return k,j end end
return nil end
function b.Relist()
aB(b6)
ak(b6,b.DEFAULT_NAME)
for i,j in ab(b.Saved)do
ak(b6,j.name)end end
setmetatable(aS,{__index=function(i,j)
if j==b.DEFAULT_NAME or j==b.Current.name then
return aa end
local k=b.Find(j)
return k and(b.Resolve(k.look))or nil end})
local function aJ()
local i=aa.Accent
local j=.3*i.R+.59*i.G+.11*i.B>.55
return j and aa.Ink or as(1,1,1)end
local function b7()
if b.Painted.Window then
return b.Painted.Window.Sequence end
local i=aa.LensTint
local j=as(i.R*.6,i.G*.6,i.B*.6)
local k=if aa.PaneMid.G<.5 then ai(aa.PaneTransparency,.3)*.9 else 0
return aP{aO(.0,aa.PaneTop:Lerp(j,k)),aO(.5,aa.PaneMid:Lerp(j,k)),aO(1.0,aa.PaneBottom:Lerp(j,k))}end
local function c_()
return aP{aO(.00,b.Current.paint.Edge and aa.EdgeMid or as(1,1,1)),aO(.40,aa.EdgeMid),aO(1.00,aa.EdgeLow)}end
local function cE()
local i=aa.SheenTransparency
return aX(0,i,.55,i+(1-i)*.65,1,1)end
local cF={GlassEdge="rbxassetid://108437916503362",GlassGlow="rbxassetid://99623734860368",Spark="rbxassetid://86707188750389"}
local function bk(i,j)
return TweenInfo.new(i,Enum.EasingStyle[j],Enum.EasingDirection.Out)end
local h={Now=bk(0,"Quad"),Press=bk(.1,"Quad"),Hover=bk(.18,"Quart"),Leave=bk(.32,"Quart"),Enter=bk(.26,"Quint"),Exit=bk(.16,"Quad"),Move=bk(.4,"Quint")}
local aU={}
local g={ViewportFill=.94,MinWindow=ad(600,400),FooterHeight=28,ResizeGrip=18,HeaderButton=32,HeaderButtons=3,SliceBaseRadius=18,GlowRingInset=28,SidebarWidth=208,SidebarInset=12,SidebarPad=4,BrandHeight=56,TabHeight=38,TabGap=4,TabRadius=10,IconX=12,IconSize=16,SubHeight=28,DrawerPadTop=2,DrawerPadBottom=6,BeadHeight=24,DragHold=.22,DragSlop=8,LiftScale=1.03,PageHeaderHeight=60,PagePadding=14,ColumnGap=12,CardPadding=12,CardRadius=12,ElementGap=8,RowHeight=30,Grip=72,TapSlop=6,PingGood=100,PingFair=200}
g.RailX=g.IconX+g.IconSize/2
g.LabelX=g.IconX+g.IconSize+12
g.HeaderReserve=14+g.HeaderButtons*g.HeaderButton+14
local av={Grip=1400,Quick=900,Move=520,Glide=150,Give=.9}
local b8={TabLens={Height=g.TabHeight,MaxStretch=22,StretchPerSpeed=.045,Squash=5,PressX=4,PressY=2,FlareRest=.62,FlarePeak=.24},Bead={Height=g.BeadHeight,MaxStretch=9,StretchPerSpeed=.035,Squash=1,PressX=0,PressY=0},Slot={Height=g.TabHeight,MaxStretch=12,StretchPerSpeed=.04,Squash=3,PressX=0,PressY=0},ListLens={Height=28,MaxStretch=10,StretchPerSpeed=.03,Squash=3,PressX=0,PressY=0}}
local e={LocalPlayer=a5.LocalPlayer,IsMobile=aN.TouchEnabled and not aN.KeyboardEnabled,ScreenGui=nil,Window=nil,KeybindFrame=nil,Toggled=false,Unloaded=false,Options={},Toggles={},Labels={},Buttons={},DependencyBoxes={},Signals={},UnloadSignals={},Icons={},Themes=aS,ThemeOrder=b6,Theme=b.DEFAULT_NAME,StartTheme=b.START,Language="en",FontFamily="Gotham",AccentGradient=nil,Registry={},ActivityLog={},ActivityListeners={},CornerRadius=14,DPIScale=1,NotifySide="Right",ShowCustomCursor=true,CursorStyles={"Default"},ForceCheckbox=false,ShowToggleFrameInKeybinds=true,ToggleKeybind=Enum.KeyCode.RightControl,Scheme={BackgroundImage=""}}
b.Scheme={BackgroundColor="PaneMid",MainColor="PaneTop",AccentColor="AccentDeep",FontColor="TextPrimary",RedColor="Danger",DarkColor="PaneBottom",OutlineColor=function()
return aa.PaneTop:Lerp(aa.AccentDeep,.35)end,DestructiveColor=function()
return aa.Danger end,WhiteColor=function()
return as(1,1,1)end,Red="Danger",Dark="PaneBottom",Font=function()
return aA.Bold end}
b.Synced={}
local bM={TextButton={Text="",AutoButtonColor=false},TextLabel={BackgroundTransparency=1,TextSize=14,TextXAlignment=ap.Left,TextTruncate=aI.AtEnd}}
for i,j in ab{"Frame","TextButton","ImageLabel","TextLabel","TextBox","ScrollingFrame"}do
local k=Instance.new(j)
k.BorderSizePixel=0
for l,m in pairs(bM[j]or{})do
k[l]=m end
bM[j]=k end
local function a(i,j,k)
local l=bM[i]and bM[i]:Clone()or Instance.new(i)
for m,n in pairs(j)do
l[m]=n end
if k then
l.Parent=k end
return l end
local function ac(i,j,k)
local l=cC:Create(i,j,k)
l:Play()
return l end
local function an(i,j)
return a("UICorner",{CornerRadius=ao(0,j)},i)end
local aq={Bound={},Corners={}}
function aq.Get(i,j)
return b.Current.set[i]or j end
function aq.Bind(i,j)
aq.Bound[i]=j
j(i)
return i end
function aq.Corner(i,j,k,l)
local m=k..j
local n=aq.Corners[m]
if not n then
n=function(o)
o.CornerRadius=ao(0,ag(j*aq.Get(k,l)/l+.5))end
aq.Corners[m]=n end
return aq.Bind(a("UICorner",{},i),n)end
local function cG(i)
i.Thickness=aq.Get("Border",1)end
function aq.Border(i,j)
local k=a("UIStroke",{ApplyStrokeMode=Enum.ApplyStrokeMode.Border,Transparency=j},i)
aq.Bound[k]=cG
if aq.Get("Border",1)~=1 then
cG(k)end
return k end
local bl={}
local function a0()
return aq.Get("TextSize",100)/100 end
local function a6(i)
local j=i.TextSize
bl[i]=j
if a0()~=1 then
i.TextSize=j*a0()end
return i end
function aq.Apply()
local i=a0()
for j,k in pairs(bl)do
if j.Parent==nil then
bl[j]=nil else
j.TextSize=k*i end end
for j,k in pairs(aq.Bound)do
if j.Parent==nil then
aq.Bound[j]=nil else
k(j)end end end
local at
local function bz(i)
if aj(i)=="function"then
return i()end
local j=aa[i]
if j==nil and b.Scheme[i]then
return bz(b.Scheme[i])end
return j end
local function cH(i)
for j,k in ab(i)do
local l=e.Registry[k[1]]
k[3]=k[3]or l and l[k[2]]or k[1][k[2]]end
return function(j,k)
for l,m in ab(i)do
local n=m[3]
if aj(n)~="number"then
n=bz(n)end
local o=1-(1-n)*j
if m[4]then
m[4]:Cancel()end
m[4]=k and ac(m[1],k,{[m[2]]=o})
if not k then
m[1][m[2]]=o end end end end
local bA={}
local be=nil
local b9={}
local bm={Members={}}
local bB={bm}
local function c0(i)
local j={hidden=i,stale=false,Members={}}
ak(bB,j)
return j end
local function bN(i)
local j=b9[i]or bm
j.Members[i],b9[i],bA[i],e.Registry[i]=nil,nil,nil,nil end
setmetatable(e.Registry,{__newindex=function(i,j,k)
rawset(i,j,k)
bm.Members[j]=k end})
local ca=0
local function cI()
local i=e.Registry
for j in pairs(i)do
if j.Parent==nil then
bN(j)end end
for j in pairs(aq.Bound)do
if j.Parent==nil then
aq.Bound[j]=nil end end
for j in pairs(bl)do
if j.Parent==nil then
bl[j]=nil end end end
local function f(i,j)
local k=e.Registry[i]
local l=bA[i]
if not k then
k={}
rawset(e.Registry,i,k)
b9[i]=be
local m=be or bm
m.Members[i]=k
ca+=1
if ca>=1000 then
ca=-math.huge
task.defer(function()
ca=0
if not e.Unloaded then
cI()end end)end end
if not l then
l={}
bA[i]=l end
for m,n in pairs(j)do
local o=bz(n)
k[m]=n
l[m]=o
i[m]=o end
return i end
local function cJ(i,j,k)
if not k and i.Parent==nil then
return bN(i)end
local l=bA[i]
if not l then
l={}
bA[i]=l end
for m,n in pairs(j)do
local o=bz(n)
if o~=nil and(l[m]~=o or not(k or m=="Rotation"))then
l[m]=o
i[m]=o end end end
local function bn(i,j,k)
for l,m in ab(bB)do
if m.hidden or(j and m~=bm)then
m.stale=true else
for n,o in pairs(m.Members)do
if not(k and k[n])then
cJ(n,o,i)end end end end end
local function cK(i)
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
for p,q in ab(i.Tabs)do
if q~=j and not q.Open and q.Drawer.Size.Y.Offset==0 then
for r,s in ab(q.Drawer:GetDescendants())do
l[s]=true end end end
return function()
if l and(i.ActiveTab~=j or al(k.CanvasPosition.Y-m)>n/4)then
l=nil end
return l end end
local function ck(i)
if not i.stale then
return end
i.stale=false
for j,k in pairs(i.Members)do
cJ(j,k,false)end end
local function aK()
local i={}
return function(j,k,l)
local m=i[j]
if not m then
m={}
i[j]=m elseif m[k]==l then
return end
m[k]=l
j[k]=l end end
local function a7()
local i=b.Painted.Accent
return i and i.Sequence or aP(aa.AccentDeep,aa.Accent)end
local function cL()
local i=b.Painted.Toggles
return i and i.Sequence or a7()end
local function c1()
local i=b.Painted.Sliders
return i and i.Sequence or a7()end
local cl=aP(as(1,1,1))
local function a4(i,j,k)
return{Color=function()
local l=b.Painted[i]
if l then
return l.Sequence end
return k and k()or cl end,Rotation=function()
local l=b.Painted[i]
return l and l.Angle or j end}end
function e:Log(i)
ak(self.ActivityLog,1,{time=os.date"%H:%M:%S",title=tostring(i)})
while#self.ActivityLog>20 do
table.remove(self.ActivityLog)end
for j,k in ab(self.ActivityListeners)do
self:SafeCallback(k)end end
local function bC()
for i,j in pairs(b.Scheme)do
local k=bz(j)
e.Scheme[i],b.Synced[i]=k,k end end
bC()
local a8={Bold={FontFace=function()
return aA.Bold end},Medium={FontFace=function()
return aA.Medium end},Mono={FontFace=function()
return aA.Mono end}}
local function ar(i,j,k)
local l=bM.TextLabel:Clone()
for m,n in pairs(j)do
if m~="FontFace"then
l[m]=n end end
local m=j.FontFace
f(l,a8[if m==b4 then"Mono"elseif m==aw then"Medium"else"Bold"])
if not k then
a6(l)end
l.Parent=i
return l end
local function aD(i,j,k)
local l=b3:GetTextSize(i,j,k,ad(4000,200)).X
return math.ceil(l*a0()*aA.Room)end
local function cm(i,j,k)
return math.ceil(b3:GetTextSize(i,j*a0(),Enum.Font.GothamMedium,ad(k/aA.Room,4000)).Y)end
local function aY(i,j)
local k={}
for l,m in pairs(i)do
k[l]=m end
for l,m in pairs(j or{})do
k[l]=m end
return k end
local bO,bP
local function a1()
if bO then
return bO end
local i=e.ScreenGui
local j=i and i.Parent and i.AbsoluteSize
if j and j.X>0 then
bO=j
return j end
local k=bL.CurrentCamera
return k and k.ViewportSize or ad(1280,720)end
function b.ScaleFor(i,j)
local k=a1()
return ai(e.DPIScale,e.IsMobile and 1 or ae(1,ai(k.X/i,k.Y/j)))end
local function cM()
local i=e.ScreenGui
if not(i and i.Parent)then
return by:GetGuiInset().Y end
bP=bP or ae(0,-i.AbsolutePosition.Y)
return bP end
local function bo()
local i=bL.CurrentCamera
return i and i.ViewportSize or ad(1280,720)end
local function cb(i)
if aj(i)=="number"then
return"rbxassetid://"..i end
if aj(i)=="string"then
if i:match"^%w+://"then
return i end
if tonumber(i)then
return"rbxassetid://"..i end
return e.Icons[i]end
return nil end
local function c2(i)
if aj(i)=="EnumItem"then
return i end
local j=i
if aj(i)=="table"then
j=(not i._held or i._held())and i.Value end
if aj(j)=="string"then
local k,l=pcall(function()
return Enum.KeyCode[j]end)
if k then
return l end end
return nil end
local cn
do
local i={LeftShift="LShift",RightShift="RShift",LeftControl="LCtrl",RightControl="RCtrl",LeftAlt="LAlt",RightAlt="RAlt",LeftSuper="LCmd",RightSuper="RCmd",Return="Enter",Backspace="Back",CapsLock="Caps",Escape="Esc",PageUp="PgUp",PageDown="PgDn",MB1="MB1",MB2="MB2",MB3="MB3",Zero="0",One="1",Two="2",Three="3",Four="4",Five="5",Six="6",Seven="7",Eight="8",Nine="9"}
function cn(j)
if not j or j==""or j=="None"then
return"None"end
return i[j]or j end end
local function aQ(i)
return i.UserInputType==aH.MouseButton1 or i.UserInputType==aH.Touch end
local cc={}
local function aV(i,j,k)
local l=i.UserInputType==aH.Touch
local m,n={os.clock()},{i.Position}
local o,p
local function q()
o:Disconnect()
p:Disconnect()
cc[q]=nil end
cc[q]=true
o=aN.InputChanged:Connect(function(r)
local s=r.UserInputType
if s~=aH.MouseMovement and s~=aH.Touch or l and r~=i then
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
v=ad(x.X,x.Y)/w end
k(v,r==Enum.UserInputState.Cancel)end)end
local function co(i,j,k,l,m)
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
if al(w)<14 and al(x)<14 then
o,p=w,x else
k(r,s)end end
aV(n,function(v)
k(q(v))end,l)end)end
local function c3()
local i,j=pcall(function()
return aR"Stats".Network.ServerStatsItem["Data Ping"]:GetValue()end)
if i and aj(j)=="number"and j>0 then
return j end
local k=a5.LocalPlayer
if k then
local l,m=pcall(k.GetNetworkPing,k)
if l and aj(m)=="number"and m>0 then
return m*1000 end end
return nil end
local function bQ(i)
if e.Unloaded then
return end
local j={}
if bi:IsStudio()and not bi:IsRunning()then
ak(j,aR"StarterGui")else
if aj(gethui)=="function"then
local k,l=pcall(gethui)
if k and aj(l)=="Instance"then
ak(j,l)end end
ak(j,aR"CoreGui")
if a5.LocalPlayer then
ak(j,a5.LocalPlayer:WaitForChild"PlayerGui")end end
for k,l in ab(j)do
if pcall(function()
i.Parent=l end)and i.Parent==l then
return end end end
function e:GiveSignal(i)
if self.Unloaded then
i:Disconnect()else
ak(self.Signals,i)end
return i end
function e:SafeCallback(i,...)
if aj(i)~="function"then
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
if e.Unloaded then
return end
if am.stepping then
i.Again=true
ak(am.pending,i)elseif not i.Awake then
i.Awake=true
ak(am.active,i)end
if am.connection then
return end
am.connection=bi.RenderStepped:Connect(function(j)
j=ai(j,.25)
local k=ai(j,1/20)
local l=ae(1,math.ceil(k*240))
local m=k/l
am.frame+=1
am.stepping=true
for n=1,2 do
for o,p in ab(am.active)do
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
for o,p in ab(am.active)do
if p.Awake then
ak(n,p)end end
for o,p in ab(am.pending)do
if p.Again and not p.Awake then
p.Awake=true
ak(n,p)end
p.Again=nil end
am.active=n
aB(am.pending)
if#n==0 then
am.Stop()end end)end
function am.Stop()
if am.connection then
am.connection:Disconnect()end
am.connection=nil
aB(am.active)
aB(am.pending)end
local function bR(i,j,k,l,m)
m=m or.01
local n={value=k,velocity=0,target=k,Whole=true}
function n:Step(o)
self.value,self.velocity=am.Solve(self.value,self.velocity,self.target,i,j,o)
if al(self.target-self.value)<m and al(self.velocity)<m*10 then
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
local function cN(i,j,k)
if aj(k)=="number"then
i[j]=k else
f(i,{[j]=k})end end
local function bS(i,j,k,l)
local m=f(a("ImageLabel",{Name="GlassEdge",Size=ah(1,1),BackgroundTransparency=1,Image=cF.GlassEdge,ScaleType=Enum.ScaleType.Slice,SliceCenter=Rect.new(50,50,78,78),SliceScale=ae(j,1)/g.SliceBaseRadius,ZIndex=l or 1},i),{ImageColor3=function()
return b.Current.paint.Edge and as(1,1,1)or aa.Rim end})
cN(m,"ImageTransparency",k)
f(a("UIGradient",{Rotation=104,Transparency=aX(0,0,.50,.30,1,.08)},m),{Color=c_})
return m end
local function bD(i,j,k,l)
local m=f(a("ImageLabel",{Name="Shadow",AnchorPoint=ad(.5,.5),Position=ah(.5,.5),Size=d(1,j*2,1,j*2),BackgroundTransparency=1,Image=cF.GlassGlow,ScaleType=Enum.ScaleType.Slice,SliceCenter=Rect.new(50,50,78,78),SliceScale=j/g.GlowRingInset,ZIndex=l or 0},i),{ImageColor3="Shadow"})
cN(m,"ImageTransparency",k)
return m end
local function c4(i,j,k,l)
local m=f(a("Frame",{Name="Specular",AnchorPoint=ad(.5,0),Position=d(.5,0,0,1),Size=d(1,-j,0,1),BackgroundColor3=as(1,1,1),ZIndex=l or 1},i),{BackgroundTransparency=function()
return 1-(1-k)*(1-aa.Calm)end})
a("UIGradient",{Transparency=aX(0,1,.5,0,1,1)},m)
return m end
local function bE()
local i=aa.PaneMid
return af((i.R*.3+i.G*.6+i.B*.1-.35)/.3,0,1)end
local function bf(i)
local j,k=b.Painted.Popups,b.Painted.Window
if j then
return b.Sample(j.Stops,i)end
local l=if k and#k.Stops>1 then.3 else 1
local m=aa.LensTint
local n=(1-bE())*(.2+.8*af((ae(aa.Rim.R,aa.Rim.G,aa.Rim.B)-.58)/.42,0,1))*(1-.7*aa.Calm)
local o=as(m.R*.54,m.G*.56,m.B*(.76-.2*aa.Calm))
local p,q=aa.PaneMid:Lerp(aa.PaneTop,l):Lerp(o,.42*n),aa.PaneMid:Lerp(o,.3*n)
local r=aa.PaneMid:Lerp(aa.PaneBottom,l):Lerp(o,.2*n):Lerp(aa.AccentDeep,.08)
if i<.5 then
return p:Lerp(q,i*2)end
return q:Lerp(r,i*2-1)end
local function cd()
return aP{aO(0,bf(0)),aO(.5,bf(.5)),aO(1,bf(1))}end
local function bp()
local i,j=bf(.5),aa.Accent
for k=1,20 do
if b.Contrast(j,i)>=b.READABLE then
break end
j=j:Lerp(aa.TextPrimary,.1)end
return j end
local function bq()
return ae(0,aa.BorderTransparency-.12)end
local function cp(i,j,k,l)
i.BackgroundColor3=as(1,1,1)
f(i,{BackgroundTransparency=l and"WindowClear"or"PaneTransparency"})
local m=an(i,j)
local n=f(a("UIGradient",{Rotation=115},i),l and a4("Window",115,b7)or a4("Popups",90,cd))
if l then
f(n,{Transparency=function()
return aX(0,.05*(1-aa.Calm),1,.08*(1-aa.Calm))end})end
local o=f(aq.Border(i),{Color="Rim",Transparency="BorderTransparency"})
a("UIGradient",{Rotation=110,Transparency=aX(0,0,.45,.72,1,.4)},o)
local p=c4(i,j*4,.35,k-1)
local q=bS(i,j,"EdgeTransparency",k)
return{Corner=m,Border=o,Specular=p,Edge=q}end
local function cO(i)
return function()
return b.Painted[i]and as(1,1,1)or aa.Deep end end
local function cP()
return.5+.28*ae(bE(),aa.Field.G)end
local function c5()
local i=not b.Painted.Window and ae(bE(),af(aa.Field.G*2-1,0,1))or 0
return aa.Glyph:Lerp(aa.Deep,.4*(1-i))end
local function bT()
return if b.Current.paint.Borders then aa.Rim else aa.Rim:Lerp(aa.LensTint,ae(bE(),.85))end
local function br(i,j,k)
local l=cp(i,j,k)
f(i,{BackgroundTransparency="PopupClear"})
return l end
local bg,a9,bF,aZ=1,2,3,4
local function bU(i,j)
local k={t=-1}
k.Clip=a("Frame",{Name="Join",BackgroundTransparency=1,ClipsDescendants=true,Visible=false,ZIndex=j},i)
k.Ring=a("Frame",{BackgroundTransparency=1,AnchorPoint=ad(.5,.5)},k.Clip)
local function l(m,n)
local o=a("Frame",{BackgroundTransparency=1,Position=c(n,n),Size=d(1,-n*2,1,-n*2),ZIndex=m},k.Ring)
a("UICorner",{CornerRadius=ao(.5,0)},o)
return a("UIStroke",{},o)end
k.GlassStroke,k.RimStroke=l(1,0),l(2,1)
f(k.RimStroke,{Color="Rim",Transparency=bq})
f(k.GlassStroke,{Color=function()
return bf(ae(0,k.t))end})
function k.Place(m,n,o,p,q,r,s,t,u)
m(k.Clip,"Visible",p>=1)
if p<1 then
return end
local v=3
local w=if n<=a9 then not o else o
local x,y,z,A
if n%2==1 then
x,y=w and q-p or s-v,n==bg and r or t-p
z,A=w and 0 or p+v,n==bg and p or 0
m(k.Clip,"Size",c(p+v,p))else
x,y=n==aZ and q or s-p,w and r-p or t-v
z,A=n==aZ and p or 0,w and 0 or p+v
m(k.Clip,"Size",c(p,p+v))end
m(k.Clip,"Position",c(x,y))
m(k.Ring,"Position",c(z,A))
m(k.Ring,"Size",c(p*2,p*2))
m(k.GlassStroke,"Thickness",math.ceil(p*.45)+v+2)
local B=ag(af((y+p/2)/ae(1,u),0,1)*20+.5)/20
if B~=k.t then
k.t=B
k.GlassStroke.Color=bf(B)end end
return k end
local bG
do
local function i()
return 1-aa.CardFill end
local function j()
return b.Current.paint.Borders and.4 or.68+aa.BorderTransparency*.3 end
function bG(k,l)
f(k,{BackgroundColor3=cO"Cards",BackgroundTransparency=i})
aq.Corner(k,l,"CardCorner",12)
f(a("UIGradient",{},k),a4("Cards",90))
return f(aq.Border(k),{Color="Rim",Transparency=j})end end
local function ba(i,j,k)
local function l()
return not k and b.Painted.Fields end
f(i,{BackgroundColor3=function()
return l()and as(1,1,1)or aa.Field end,BackgroundTransparency=function()
if l()then
return.12 end
return ai(aa.FieldTransparency,.5+.4*ae(bE(),aa.Field.G))end})
aq.Corner(i,j,"ButtonCorner",9)
local m=a("UIGradient",{Transparency=aX(0,0,1,.35),Rotation=90},i)
if not k then
f(m,a4("Fields",90))end
return f(aq.Border(i,.78),{Color=bT})end
local function cQ(i,j,k,l)
local m=e.Registry[i].BackgroundTransparency
local function n()
local o=m()
return k.Disabled and o+(1-o)*.5 or o end
f(i,{BackgroundTransparency=n})
return function()
l.TextTransparency=k.Disabled and.5 or 0
i.BackgroundTransparency=n()
ac(j,h.Now,{Transparency=k.Disabled and.9 or.78})end end
local function cq(i,j,k,l)
local m=a("Frame",{Name="Fill",BackgroundColor3=as(1,1,1),ZIndex=j},i)
f(a("UIGradient",{},m),{Color=k,Rotation=function()
local n=b.Painted[l]or b.Painted.Accent
return n and n.Angle or 0 end})
return m end
local function ce(i,j,k,l)
local m=f(a("Frame",{Name="Knob",AnchorPoint=ad(.5,.5),Size=c(j,j),ZIndex=l},i),{BackgroundColor3=function()
return(b.Current.paint.Knobs or aa.Knob.G>.5)and aa.Knob or as(1,1,1)end})
if k then
an(m,k)end
f(a("UIStroke",{Transparency=.65},m),{Color=function()
return b.Current.paint.Knobs and b.Luminance(aa.Knob)<.2 and as(1,1,1)or aa.Ink end})
return m end
local function cr()
if b.Painted.Tabs then
return.25 end
return if b.Painted.Accent or b.Painted.Window then.62 else.62+.04*math.ceil(ae(0,b.Luminance(aa.Accent)-.5)*12.5)end
local function bb(i,j,k,l,m)
local n=f(a("Frame",{Name="Lens",AnchorPoint=ad(.5,.5),Position=ah(.5,.5),Size=ah(1,1),BackgroundColor3=as(1,1,1),ZIndex=k},i),{BackgroundTransparency=cr})
an(n,j)
f(a("UIGradient",{Transparency=NumberSequence.new(0,m and 0 or.63)},n),a4("Tabs",0,a7))
if l then
f(a("UIStroke",{ApplyStrokeMode=Enum.ApplyStrokeMode.Border,Transparency=.6},n),{Color="Accent"})end
return n end
local function bH(i,j,k,l,m)
local n=a("Frame",{Name="Tile",AnchorPoint=ad(.5,.5),Size=c(k,l),BackgroundColor3=as(1,1,1),ZIndex=j},i)
an(n,m or 8)
f(a("UIGradient",{Rotation=45},n),{Color=a7})
return n end
local function c6(i,j)
local k=ae(i.AbsoluteSize.X,i.AbsoluteSize.Y)
local l=f(a("Frame",{Name="Pulse",AnchorPoint=ad(.5,.5),Position=ah(.5,.5),Size=c(0,0),BackgroundTransparency=.72,ZIndex=j or 5},i),{BackgroundColor3="Accent"})
an(l,999)
ac(l,h.Move,{Size=c(k*1.3,k*1.3),BackgroundTransparency=1})
au(h.Move.Time,function()
l:Destroy()end)end
local function cs(i,j,k)
local l=a("TextButton",{Name=j,BackgroundTransparency=1,AnchorPoint=ad(1,0),Position=d(1,-g.PagePadding-k*g.HeaderButton,0,14),Size=c(g.HeaderButton,g.HeaderButton),ZIndex=20},i)
local m
local function n(o)
if not m then
m=f(a("Frame",{Name="Plate",AnchorPoint=ad(.5,.5),Position=ah(.5,.5),Size=d(1,-6,0,24),BackgroundTransparency=1,ZIndex=20},l),{BackgroundColor3="LensTint"})
an(m,7)end
ac(m,o and h.Hover or h.Leave,{BackgroundTransparency=o and.8 or 1})end
local o=a("UIScale",{Scale=1},l)
l.MouseEnter:Connect(function()
n(true)
ac(o,h.Enter,{Scale=1.08})
at"Hover"end)
l.MouseLeave:Connect(function()
n(false)
ac(o,h.Leave,{Scale=1})end)
l.MouseButton1Down:Connect(function()
ac(o,h.Press,{Scale=.9})end)
l.MouseButton1Up:Connect(function()
ac(o,h.Enter,{Scale=1.08})end)
l.MouseButton1Click:Connect(function()
at"Press"end)
return l end
local function c7(i,j)
local k=a("TextButton",{Name="Close",BackgroundTransparency=1,AnchorPoint=ad(1,0),Position=d(1,-12,0,10),Size=c(18,18),ZIndex=30},i)
local l=f(a("Frame",{Size=ah(1,1),BackgroundTransparency=.9,ZIndex=30},k),{BackgroundColor3="LensTint"})
an(l,6)
local m=f(a("Frame",{AnchorPoint=ad(.5,.5),Position=ah(.5,.5),Size=c(9,2),ZIndex=31},k),{BackgroundColor3="TextSecondary"})
an(m,1)
k.MouseEnter:Connect(function()
ac(l,h.Hover,{BackgroundTransparency=.76})
ac(m,h.Hover,{Size=c(11,2),BackgroundColor3=aa.TextPrimary})
at"Hover"end)
k.MouseLeave:Connect(function()
ac(l,h.Leave,{BackgroundTransparency=.9})
ac(m,h.Leave,{Size=c(9,2),BackgroundColor3=aa.TextSecondary})end)
k.MouseButton1Click:Connect(function()
j:ClosePopup()end)
return k end
local function bI(i,j,k,l)
local m=k.Axis~="X"
local n,o=m and i.Position.X or i.Position.Y,m and i.Size.X or i.Size.Y
local p={Whole=true,Late=true,value=0,velocity=0,target=0,targetFn=nil,length=k.Height or k.Width,press=0,pressVelocity=0,pressTarget=0,holdUntil=0}
local function q()
if p.targetFn then
return p.targetFn()end
return p.target end
local r=aK()
local function s()
local t=al(p.velocity)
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
self.value,self.velocity=am.Solve(self.value,self.velocity,w,av.Move,av.Give,v)
self.press,self.pressVelocity=am.Solve(self.press,self.pressVelocity,self.pressTarget,av.Quick,av.Give,v)
if os.clock()>=self.holdUntil and al(w-self.value)<.05 and al(self.velocity)<.5 and al(self.pressTarget-self.press)<.002 and al(self.pressVelocity)<.02 then
self.value,self.velocity=w,0
self.press,self.pressVelocity=self.pressTarget,0
return false end
return true end
p.Render=s
function p:SetTarget(v)
if aj(v)=="function"then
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
local aC={New={},Lists={}}
function aC.Clip(i,j)
local k=aC.Lists[i]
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
function aC.Look(i)
local j={}
for k in pairs(i)do
if aC.Lists[k]then
aC.Clip(k,j)end end
for k,l in pairs(j)do
k.Visible=l end end
function aC.Sort()
aC.Due=false
local i,j={},{}
for k,l in ab(aC.New)do
local m=l:FindFirstAncestorWhichIsA"ScrollingFrame"
if m then
local n=aC.Lists[m]
if not n then
n={}
aC.Lists[m]=n
local function o()
if#aC.New>0 then
aC.Sort()end
aC.Look{[m]=true}end
for p,q in ab{"CanvasPosition","AbsoluteSize","AbsoluteCanvasSize"}do
m:GetPropertyChangedSignal(q):Connect(o)end
m.Destroying:Connect(function()
aC.Lists[m]=nil end)end
ak(n,l)
i[m]=true elseif l.Parent and not l:FindFirstAncestorWhichIsA"ScreenGui"then
ak(j,l)end end
aC.New=j
aC.Look(i)end
function aC.Add(i)
ak(aC.New,i)
if aC.Due then
return end
aC.Due=true
au(0,aC.Sort)end
local function cR(i,j)
local k=a("Frame",{Name="Chevron",AnchorPoint=ad(.5,.5),BackgroundTransparency=1,Size=c(10,10),ZIndex=j},i)
local l={}
for m,n in ab{45,-45}do
l[m]=a("Frame",{AnchorPoint=ad(.5,.5),Position=d(.5,0,.5,m==1 and-2 or 2),Size=c(6,1.5),Rotation=n,ZIndex=j},k)
aC.Add(l[m])end
return k,l end
local function c8(i,j)
local k=a("Frame",{Name="Check",AnchorPoint=ad(.5,.5),Position=ah(.5,.5),BackgroundTransparency=1,Size=c(12,12),ZIndex=j},i)
local l=f(a("Frame",{AnchorPoint=ad(.5,.5),Position=c(2.9,7.3),Size=c(0,2),Rotation=45,ZIndex=j},k),{BackgroundColor3=aJ})
local m=f(a("Frame",{AnchorPoint=ad(.5,.5),Position=c(7.3,5.6),Size=c(0,2),Rotation=-50,ZIndex=j},k),{BackgroundColor3=aJ})
an(l,1)
an(m,1)
aC.Add(l)
aC.Add(m)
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
au(.08,function()
if r==n then
ac(m,h.Exit,{Size=c(9,2)})end end)else
ac(m,h.Exit,{Size=c(0,2)})
ac(l,h.Exit,{Size=c(0,2)})end end
return k,o end
local ax={SessionStart=os.clock(),Fps=0,Ping=nil,Region="--",Listeners={},Running=false}
function ax.Strength(i)
if not i or i<=0 then
return 0 end
if i<=g.PingGood then
return 3 end
if i<=g.PingFair then
return 2 end
return 1 end
function ax.StrengthColor(i)
if i>=3 then
return aa.Accent end
if i==2 then
return aa.Warning end
return aa.Danger end
function ax.Clock(i)
i=ae(0,ag(i))
return string.format("%02d:%02d:%02d",ag(i/3600),ag(i%3600/60),i%60)end
function ax.OnTick(i)
ak(ax.Listeners,i)end
function ax.Tell()
for i,j in ab(ax.Listeners)do
e:SafeCallback(j)end end
function ax.Start()
if ax.Running then
return end
ax.Running=true
task.spawn(function()
local i=a5.LocalPlayer
if not i then
return end
local j,k=pcall(function()
return aR"LocalizationService":GetCountryRegionForPlayerAsync(i)end)
if j and aj(k)=="string"and k~=""then
ax.Region=k end end)
local function i()
ax.Ping=c3()
ax.Tell()end
local function j()
if e.Unloaded then
return end
i()
ax.Timer=au(1,j)end
task.defer(j)end
do
local i,j={},nil
function ax.CountFrames(k,l)
i[k]=l or nil
if next(i)==nil then
if j then
j:Disconnect()end
j=nil elseif not j then
local m,n,o=0,0,.25
j=bi.Heartbeat:Connect(function(p)
m+=1
n+=p
if n<o then
return end
ax.Fps=ag(m/n+.5)
m,n=0,0
if o<1 then
o=1
ax.Tell()end end)end end
function ax.Stop()
aB(i)
if j then
j:Disconnect()end
j=nil
if ax.Timer then
task.cancel(ax.Timer)end
ax.Timer=nil end end
local bV=aT.."/setup.json"
local aE={TabOrder={},Folds={},FontFamily="Gotham",Pill=""}
local function bs()
if aj(writefile)~="function"then
return end
pcall(function()
if aj(isfolder)=="function"and aj(makefolder)=="function"and not isfolder(aT)then
makefolder(aT)end
writefile(bV,b2:JSONEncode(aE))end)end
local function c9()
if aj(readfile)~="function"or aj(isfile)~="function"then
return end
pcall(function()
if not isfile(bV)then
return end
local i=b2:JSONDecode(readfile(bV))
if aj(i)~="table"then
return end
for j,k in pairs(i)do
if aj(k)==aj(aE[j])then
aE[j]=k end end end)end
local function da()
aE.FontFamily,aE.Pill,aE.SoundEnabled,aE.SoundVolume,aE.TabOrder,aE.Folds="Gotham","",true,.6,{},{}
if aj(delfile)=="function"and aj(isfile)=="function"then
pcall(function()
if isfile(bV)then
delfile(bV)end
if isfile(b5)then
delfile(b5)end end)else
bs()end end
function e:SetLanguage()
return true end
function e:T(i)
return i=="factory_reset"and"Factory Reset"or i end
local bW={{Name="Gotham",Font=Enum.Font.Gotham,Weights={400,500,700,900}},{Name="Builder",Font=Enum.Font.BuilderSans},{Name="Roboto",Font=Enum.Font.Roboto},{Name="Nunito",Font=Enum.Font.Nunito,Label=11},{Name="Ubuntu",Font=Enum.Font.Ubuntu},{Name="Source",Font=Enum.Font.SourceSans,Label=12},{Name="Titillium",Font=Enum.Font.TitilliumWeb,Label=12},{Name="Josefin",Font=Enum.Font.JosefinSans,Label=11},{Name="Oswald",Font=Enum.Font.Oswald,Label=12},{Name="Merriweather",Font=Enum.Font.Merriweather,Room=1.08},{Name="Fredoka",Font=Enum.Font.FredokaOne,Weights={400}},{Name="Mono",Font=Enum.Font.RobotoMono,Room=1.12}}
for i,j in ab(bW)do
j.Family=Font.fromEnum(j.Font).Family
j.Weights=j.Weights or{400,700}
b.Fonts[j.Name]=j end
local ct={[100]="Thin",[200]="ExtraLight",[300]="Light",[400]="Regular",[500]="Medium",[600]="SemiBold",[700]="Bold",[800]="ExtraBold",[900]="Heavy"}
local function bX(i,j)
return Font.new(i.Family,Enum.FontWeight[ct[af(ag(j/100+.5),1,9)*100]])end
local function db(i)
if i.Learned then
return true end
local j,k=pcall(function()
return b3:GetFamilyInfoAsync(i.Family)end)
if not j or aj(k)~="table"or aj(k.Faces)~="table"then
return false end
local l,m={},{}
for n,o in pairs(k.Faces)do
local p=aj(o.Weight)=="EnumItem"and o.Weight.Value or tonumber(o.Weight)
if p and ct[p]and not l[p]then
l[p]=true
ak(m,p)end end
if#m==0 then
return false end
table.sort(m)
i.Weights,i.Learned=m,true
return true end
local function cf()
local i=b.Current
local j=b.Fonts[i.font or aE.FontFamily]or bW[1]
local k=i.set.Weight or 500
local l=ai(900,k+200)
local m=j.Name..k
e.FontFamily=j.Name
if aA.Id==m then
return false end
aA.Id=m
aA.Bold,aA.Medium=bX(j,l),bX(j,k)
aA.Mono=if j.Name=="Mono"then aA.Bold else b4
aA.Room=(j.Room or 1)*(1+ae(0,l-700)/200*.08)
e.Scheme.Font,b.Synced.Font=aA.Bold,aA.Bold
return true end
function e:SetFontFamily(i)
local j=b.Current
if j.font and not self:_mayRestyle()then
return true end
aE.FontFamily=(b.Fonts[i]or bW[1]).Name
bs()
if j.font then
j.font=nil
b.Save()end
if cf()then
aq.Apply()end
bn()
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
local F=l:ToLocal(aN:GetMouseLocation()).X
if F<x.X or F>y.X then
F=(x.X+y.X)/2 end
local G=E/2+ai(k*.8,(C-E)/2)
F=af(F,x.X+G,ae(x.X+G,y.X-G))
local H=a("Frame",{Name="Pour",BackgroundTransparency=1,Size=ah(1,1)})
local I=a("Frame",{Name="Cut",BackgroundTransparency=1,ClipsDescendants=z,ZIndex=2,Position=z and c(-4000,t and A-4000 or A)or nil,Size=c(9000,4000)},H)
local J,K=z and 4000 or 0,if not z then 0 elseif t then 4000-A else-A
local L=a("Frame",{Name="Inner",BackgroundTransparency=1,Size=c(o,p),ZIndex=2})
for M,N in ab(m:GetChildren())do
if N:IsA"GuiObject"and N.Name~="Specular"and N.Name~="GlassEdge"then
N.Parent=L end end
L.Parent=m
a("TextButton",{Name="Catcher",BackgroundTransparency=1,Size=ah(1,1),ZIndex=0},m)
a("Folder",{Name="PopupCatcher"},H)
m.AnchorPoint,m.ZIndex,m.ClipsDescendants=Vector2.zero,2,true
m.Parent=I
local M=bD(I,20,"ShadowTransparency",0)
M.AnchorPoint=Vector2.zero
local N=z and{bU(I,3),bU(I,3)}or{}
local O=aK()
local P,Q=t and 2 or 4,t and 4 or 2
local R,S=ae(1,al(w[P]-A)),p
local T={F-E/2,A,F+E/2,A}
local U,V={0,0,0,0},{T[1],A,T[3],A}
local W=true
local X={Shell=H}
function X:Step(Y)
local Z=al(T[P]-A)/R
V[P],V[Q]=W and w[P]or A,W and Z>.86 and w[Q]or A
local _=af(if not W then Z*1.1-.25 elseif D then Z*1.1 else Z*1.25-.12,0,1)
if W then
_=D and _^.6 or _*_*(3-2*_)end
V[1]=F-E/2+(w[1]-F+E/2)*_
V[3]=F+E/2+(w[3]-F-E/2)*_
local ay=false
for aF=1,4 do
local aG=V[aF]-T[aF]
if al(aG)>.12 or al(U[aF])>3 then
T[aF],U[aF]=am.Solve(T[aF],U[aF],V[aF],W and aF%2==0 and av.Move or av.Quick,1,Y)
ay=true else
T[aF],U[aF]=V[aF],0 end end
return ay and(W or al(T[P]-A)>3)end
function X:Render()
local Y,Z=ag(T[1]+.5),ag(T[2]+.5)
local _,ay=ae(Y+2,ag(T[3]+.5)),ae(Z+1,ag(T[4]+.5))
local aF,aG=_-Y,ay-Z
local aL=al((t and ay or Z)-A)
local aM=W and ai(28,aF*.34)*af(1.3-2*aG/p,0,1)or 0
local aW=ag(ai(ae(s,aM),aF/2,ae(aG,4))+.5)
local a_=z and ag(aW*af(1-aL/6,0,1)+.5)or 0
local a2=t and Z or Z-a_
O(m,"Position",c(Y+J,a2+K))
O(m,"Size",c(aF,aG+a_))
O(r,"CornerRadius",ao(0,aW))
local a3=ag(af(1-al(T[P]-A)/R,0,1)*18+.5)
O(L,"Position",c(0,w[2]-a2-B*a3))
O(L,"Size",c(q and o or aF,S))
O(L,"Visible",aG>26)
O(M,"Position",c(Y-20+J,a2-20+K))
O(M,"Size",c(aF+40,aG+a_+40))
for bc,bd in ab(N)do
local bh=if bc==2 then y.X-_ else Y-x.X
local bt=ag(af(ai(bh,aG*.5,k*(1-aL/4)),0,k)+.5)
bd.Place(O,t and bF or bg,(bc==2)~=t,bt,Y+J,Z+K,_+J,ay+K,t and 4000 or aG+a_)end
if not W and not X.gone and al(T[P]-A)<=3 then
X.gone=true
task.defer(function()
if X.Gone then
X.Gone()end
H:Destroy()
if e.Unloaded or not n.Parent or n:FindFirstChildOfClass"UIScale"then
return end
local bc=a("UIScale",{Scale=1.025},n)
ac(bc,h.Move,{Scale=1})
au(h.Move.Time,function()
bc:Destroy()end)end)end end
function X.Fit(Y,Z)
if not Z then
Y=ai(Y,t and w[4]-8 or l.Holder.Size.Y.Offset-w[2]-8)end
if Y==S and(not Z or Z==w[2])then
return end
S=Y
if t and not Z then
w[2]=w[4]-S else
w[4]=(Z or w[2])+S end
if Z then
w[2]=Z end
R=af(al(w[P]-A),1,R)
am.Wake(X)end
function X.Close()
W,m.Interactable=false,false
am.Wake(X)end
X:Render()
am.Wake(X)
return X end end
local bt,bY,bZ,cS,cT,cU,aL,cu
do
local i="iVBORw0KGgoAAAANSUhEUgAABAAAAAEYBAMAAAAwjpnhAAAAG1BMVEX///////////////////////////////////8HBRbfAAAACXRSTlMAKFB9r+taqv8mVsscAAAcaUlEQVR42u1dPXPcRrY9AKmmI7vJQHa0DzMBxdA/wT/B8UbQBEOFJAPtWAHXYiDPMpCYPWqCITbZ2OvV5rIk59RXFTnBEPrYKlvBqCnZr5awDbygu9EXPRiSkvbVC3BPlaTRDNBfuH37nntvNwBGoxEEEsXbz/H7PoD5L/DbvQh5CiCQKI693x6YP3fNzaG51n5+HiF/acp4Zu59KFH88iV+vfMFfrv/OX5/RO4JJIo35NonpGz7+1tzz8sv8NsPX+LXb73flfl84Uv8+h1puzL//vIlfv27+f+8KeM7rw1N7n/Ic6DZYAFgAWCwADBYABgMBoPROD9AaDgm5biWAysAc4YHX/gSv/7jc/z+2PDSZ4bDWj45T+6134cR8n8Z7urz1GPz502E/IXhwPcNbz4m/DbwOOy3hHc/83iw/xvl8bb9T0g7Kcduav/ZBmAjkMECwGABYLAAMBgMBqNZfgDLH20s/LkXr6Yc9M4X+O17wmGPSRzbj5Nbnmzj2P809dgybfz8GanD5+AWlovD49m0jSBlpuTeecOv92mnSRv+1fD+sw3ARiCDBYDBAsBgAWAwGAxGs/wAln9Sf8D3hIsGJGa973HcZybv3HLcOZL37ue873u89iHh0Y89nqu8+9+QmL3ltD7/fenl9Nsyfib9+47EyZVpx5OG959tADYCGSwADBYABgsAg8FgMJrlB5gzPPQxyXn3Y+J2f/sPJrf8occzHxgO+oJwWspT52ti5ZRn+zw59PgsCMd+WbOHXnl10DJsLH3uc/z+lPD1fVJ3k/vPNgAbgQwWAAYLAIMFgMFgMBjN8gP4nPGxt0fd/mb3lz8l+e3HHk99bH6/4+W4/0zy6v14NuWxDzwui5oyvvX4scUFUi/No/c/0/bVceam9Z9tADYCGSwADBYABgsAg8FgMJrlB6Dn5f3Ly2/3c8gpz/X3nM8TDkrPvafxaHpGneXYNu/9ufkzK6ZOc9x9/k7rp5z8kbf//h7pI+XYTe4/2wBsBDJYABgsAAwWAAaDwWA0yw8wR/a9v/Ti1cfeeXr0vPwXJG7+xsulpzFoe6/dQ1+X8055bN25dqFXdt1+evrbQ+8sP//cvbCmrU3tP9sAbAQyWAAYLAAMFgAGg8FgNMsPQPPev4U7T+4F2QdPuaOfv055aUjO05vzeHJaw3mDmt9D8s69Z179LwjP9cu84J3JX/fePxvHf1Lzjr+m9p9tADYCGSwADBYABgsAg8FgMJrlBwi899/d9+LNlOs+IWfl7cOdcffkjHPyAu899995HHauJsf+Xg0Pfu7ltVfWMu9sv5+9c//pOXkXPL7c5P6zDcBGIIMFgMECwGABYDAYDEYz/QAK1fPzH3k81L5Pz+5RD2fw1JeGK//dy5m3efVPyD76hzX1Uj4czHh3H83lT0n7fiDv/rvr8XyF6vn+d0kdTe4/2wBsBDJYABgsAAwWAAaDwWA00w9wbN6P9y3c2fiPPa76xvDZO4TrWh7s55/freGyPxMO/Ii88/4ZaQPlqXM19aek3J+99/GlpC1PvDZa3v625rz+JvefbQA2AhksAAwWAAYLAIPBYDCa5wewPPMXkvNuuWpKeOYzwlN/IPnt/jv0Qo/bnhbLDma8n2+fNtKLy9+r2U8P0uYX5t/nXswepIy7mM4FaGL/2QZgI5DBAsBgAWCwADAYDAajmX4Aeg6ePUvugbfH3HJImvdel3d+l3DN0NsLb/mqPevumVe+5cnzpO7jGk79xIu5/+zlxd/zyg69WP63mH4nQBP7zzYAG4EMFgAGCwCDBYDBYDAYzfMDHHt72Z97+ef0d8slvyc8lvLZN+S8e1qG5bk23v2IxMPf1Jyb99iLx9PzDPdpBwgHp1z6qRdXD0m/7Dl5c9479prYf7YB2AhksAAwWAAYLAAMBoPBaJYfYK7mXfUvyBn4Kfk+RTWP/WXNeXtvzPf3yRn7d+Fy5S3nnSO5689r4uKUu77w9rTPezF3W/9bL/d+znvHXh2Xbnr/2QZgI5DBAsBgAWCwADAYDAajWX6AeRLbfl6TG3/f46D0jLv7hE9SjnqPxMSfeWfi75tr7B77O2SvuiJ1759SluXvT2e8Q8/W9fSUvfa0H03uP9sAbAQyWAAYLAAMFgAGg8FgNMsPQOPbL0gu+hyJZdPceMsv75D98288jhp4OfbPZuzDv1cT6647J4+CnqEPTMfE7Zn792e8/4/eQ7l1U/vPNgAbgQwWAAYLAIMFgMFgMBjN9ANQf4DNRX9qzsSn587TveePavLZQ8KjHxpO+v2MfHcbU39Yc/884bL++/vou/UsN35E8vRnvffvrfnuqXc+QJP7zzYAG4EMFgAGCwCDBYDBYDAYzfIDhF5M+njGO/AoB73v5dQfe7FwhWqcuu7d9ve9vezweLJ/Jj688uGV7b9b7wGJ1ytU3w0wT/jydw3vP9sAbAQyWAAYLAAMFgAGg8FgNMsPMF/DFe25+HXn2lNO/EvN/vSAvNvu6Zf49Z/kHXsK1f3pj8mf/RqOO0fi17QM+m69u6Revw4aU98nnN5/D2CT+882ABuBDBYABgsAgwWAwWAwGM3yA9iY+EvCh/3c+G9RjTtTruzz4NDLofc5qOWnD8hZeX83OesPPa5N75/3zu+/QM7YA6oxd8uL35L2+7F+G5f/oeH9ZxuAjUAGCwCDBYDBAsBgMBiMZvkBaGz5ey8f/iV5Px09D+9nw0lfkn/ve/ntc+S9efe8OLqC28P+xDsvP6w51y6oybu3mK/JnZ/33tt3z+PIdA//44b3n20ANgIZLAAMFgAGCwCDwWAwmuUH8PeX07ixf+68ve4t2eP+qGZ/vS2H5tfvexX78fjU47mhudeey3+ftIGeaQDC048Jx/7OO/+f5sS/8c7sb3L/2QZgI5DBAsBgAWCwADAYDAajWX6AeZKbrmoumPPOxT/28uK/q4l1W25613y+QPLn6f75fUzH4cu1ycu7rzvDz7ZvH9Xz9uYIP39EOLbv87C59U3uP9sAbAQyWAAYLAAMFgAGg8FgNMsPQHPj7bvujsk75uj+9pc1e9R9nmpz52ks3M+N9/nwI3JP6nHhlyQeTtuS1nDfhzUc+SmJx8/XtKPp/WcbgI1ABgsAgwWAwQLAYDAYjGb5Aea98+oUqjny9kz8CyT2TfPm7xLOmqKaGz9Hzqmb987he0HevXffe5ceCFd+a77zz8Xz4+j+2fl++22M/DnJk39Zc15f0/rPNgAbgQwWAAYLAIMFgMFgMBjN8gNcIDzXf7+dz0EfGK5p95q/Je+1u+PxUPruPHqvhT0nz49xBzNy5FOPH6ua32hM/rlp4y81+/ODGp7e1P6zDcBGIIMFgMECwGABYDAYDEaz/AD+u+hDbz+5fX/eY+8sPHpm/g/eu/Us6Jn5dz0eSnly3Tl6ATmnz56n9w+St3/s5fY/IvnuIcmz98/8V4QHz5MYfFP7zzYAG4EMFgAGCwCDBYDBYDAYzfIDXPgSv/7T5Lw/J3nvinDhl2R/+kMvt93msz8ke+OVx4ln7aNPCYdNPQ6sUN3/Tjn5vse1KY+ndRyTmD59D6CfD9Dk/rMNwEYggwWAwQLAYAFgMBgMBoPBYDQEQfmpmyXvXYr449S94vInr85V4AfUO6OOuhKrl4rYfKBX6ttEPPBKw+Bc3QC8C/WgTA3N9NfdwTnHVNdT7Z2I8QEPjgjAwnUcvG9Bqy3/XrEhARSHyXvce+7HP6OOup4sXAfw4469c6v8wV3ZkzhIILaQX6s2D+dpoNiauu7KH66VfxP0cZBUv+7n12oLrKlWbMia9tXdf17M25LXgZU4Oe0JifXF8svJNh3dln+vfjYILlVLXG1VbwSAFnCp0u2yN39aPHXkZ9QBrAPSv/Y6AHxmr+y4X5bLTkjgErABhGs71fGdMTBnU+zu4idplHtNmWqdqL15g7SNfCuB0LXGjEH4zeF7KwHrB+jIIq2rEVdatiUd9/yxtFYZ3SLFSuy1Uz8d7/lj6arf+yINYtqc8IapeBGITmn5hkShCuXVASzIAhe9azvA5MiNaFSMDZwf5DImKlgTspiQu0ULxeQI1c4BotuNvRqy8Xg8rj6FIdqLYRujqQGXQFcGXaeEg5phl4WyI0G/xaTSL4licqQQLH+oI0hEOBwijKfnmXsGladBBmkDxeFuRQIWJCYKqjhCQAWlBQBLsbcEHQ69KaFbIaLTG74gMflKFf1qHQDWcZhOd+Jg+/am7Z/AycAgRXlzvn0TFzs43E4DIjjF4fbtXnVqiNWtdnul69UxGAy8pTxLASD35mZcKAHRlkE7ni0A3V6Ew5sIb3Sn+rEDJOT/k6+2b/fHmJaVdxSADvIkq1MBHUx6qRm2/M846Gm4QRIbsjhMMFTk5nVMdmSugpMjfEqLKg42lVdHgCSrTFg72h3kvcqo976pTLt1s5rcrtQBLMg8iaY6+WMCZH82MtxB6maprTvKkKVhlCdIXN8ibWHspnRqdFoA0D51yIX+dbypJy5teOFfGwOegum1JSZJliL0a5kkHeRkmdBjMNh0c1f0+gbfxOcXABEVI2CoplWAzN2iPXJtd4O0IXGYANlNJ4ULMt8OMRpC3k7J9JTFYZLdVETcV7vdtRxQQXe1SzRnGAMiqujO7lZLBu2KkrENq9QBrGMkkFU7sYYddGOcYMF0VnQN4nLklAD2gFdAXLjBMWvrkIjtlQjFeKz8SSdWr5LBCwMAyAdZGgCIKipOBcjGqqALhqcCpTaydsdAuFaZjdsiwsiSGKHHQMRwc1dslWUFK/G5BWADPyVAdguXpgQgO/3+K9JYatlmOSTrGCHWM3vopqeQRQJkyq34V1rttgSggnbLiHqBWHcmRJ4462i1rf91XVp38jGkKmBB5gmQ+lIM0V4GrN4K2iXc4AcxCkBByFIAYqu/MxVQtXs4GPTH1QVzdau1tOLsmyKIgSirsfJ0dQNVlAuGbyYixuuxntnjo4p2jHI9LhvGKNNj0FkBdm0DO7Sg5fMKwKrMdwDgJA1u+DZa6jpSp+oiTOwgWT0kZJ4gyoE0QOYsvACvAGDPiXsEACNg6FZ+YNmoAIycqhYtFOODzbEzNIR0a2tGrch1jKYCXAKZXmYTxJgR/1qVwUp/C1jpb8nwqlsWIHrfxIAT2w4m2wmAQWXB1GzBt3A/6vejAAAUnVFJMNU6z2jN/2KkY3C7KsoZYozQkXqwojwRV2NEcA0UUWFX6d5mjUKvFwDRstOJ2oHdbtlC0/6LlwFoxYkaQpgd6Wcb4BUEMiAJYvK8A11MUX4hkI9fjxMgG7+emI6eINQqIJ8kIkLibLFBkg2G5aAbaRqOPJlakHmCGD4pUjhRZPkdE+h7tYFacpzYSf+GDC6RKkRklx5qGCy0tDVekqMCy7iiP96ozEoBFIhtyzVSdU7HBxRknljzWOAVwiUJhQQY6ukUwBHC7NYUHZ7hB+iUpmqWRstOpvsHibbyTQOXlgDRrtgxIQiv39syhEoBSPVllJLppYLYfyNT7cCtXWm0jOFWGCfbKM0da4shG25ITYJ1HcYHRurQK0PuO7sUoD52wjeo+GWqDlGip0MkWJBAsLZTim2HLD1by67a/BqAK5FdjDIlu+Y5hatRhQmkUy5IqE/OabIrKBl/hCLQzVOIITHJAWTqY2NTu6tPziMAIYCIrqdGrBda0B6alS2jbbN0tiFrFZTUxl5iL5N09Zx2QiawKtbei6FVAaRZHfyU6Ouym0YFlHVUV2htAUTZezhENbnJe71er2cHrgAu42ATF5GpchkmS0/oXA/XAGBXlfaoQhuTXq/XO0JLaysyerL6BBIE52ymRILlCEeGUCZIkGKwbUxLAHEOLJSKSYlzCYAol3GnxnEZr8cwFoF5DrvjI+PwGJ3eykL3Ss8kIgBx1SIqEMOqWK1utZgZK0BYvSSifMdelxm9KwvPriYKQOB/qqtUOeJBuRhrO1qcvkbGAGSeaEteGLU7ciXsWfp2GT/pD7dKXbSbQq8VtxUK51nsbiABLnYrjgFX0NnIESL/aznO/9ZcQsSEl11etlGD8ywtoa/Gy1H7y2ATQQcoSn/sYM84PM7wO2bmWWdKEK9FYS0ERdZJo2KJ9epUQDGyTRy566zXqDLJk4oCAJbajjGKXgwnACWhWnZ/z0ahWRCx2kJaQmF9Y9I+4hMn7kPbxB0cOl9GW+bI0rBNfRoFcB5drbVklgIjrTtlVq5mnRUznajF0I7Po1nCejVuzeuoOPjqHd3M2mbMq/PcrdSXSwHI0jC2KlZEzgwxKiCzFcdISlVsLGZRFW5bh7YAMkqtxYaUmVU7xDoM/Efd7/f7/Sjs9/v9vi09oKtvlRiKyAg4ACFPrPdnhxCSVGvjgjBFaVkP8WlEM5fU6ZEVwO7RQRLn3hhEdpAl0IveyS04XyqnqnGUfB0nGG5hKsrQ9S2YmoZ2YVzdQdcNYqY+iRPjDbBWlITME6T/5dYZaBPQGaOGJ5fXpVGc6DoGZYuCKjfcjIGli6W3XEFJYPhHICrqbL0aq8YNrfpYe4akx9k7GJXGW2CWr06AvDqXL/+BFN0C8Pp1AmSbnQhYsW1/ZXlgF6dHnjvIANyGKFshjJZR0jhNZC5MuChOxsmVdwgGrbbbbep3zLEMZGqKUIl2u92+dLo9tdRuy6Dd1n+3yiFRwaVYbJDVO4O0KjYEsa2cL8CyHaKK98o64rJFpo7QSFE2GAyU854n2MEasgQLOHGezBgQzsuVVTSKmeZJAKgwFlHhHGJZyQYTU0ppeouoqCjQqflbTA40wc92N8cKsWm7MgK32i77NMvnYgTNWJUKW+aJTSZ2EmRZChQJxCUMkLzDEhB4Ki/TXoR81tr4HhgiWNmSGJ19nbYCxLsGOOKchEky061JAuT4LAbEdechzLFciQlA5Y4FpGRl2cPKFl5ZfVuqXc0Gi9KMc0pBz8Re36UcYKV/w1csZKgnibZiq66IWgWQJ9Be8h0rU6aYwbYjgLtp/hUQFO+4BER5ipAGUZRc6S7KKQHIxr4FNi0dE4WlT44ALH1yhKClXJEACH8TSK2KLWCD3CLLjC9gIyCRR6uKcRmJqSMpW2TrCLp2ebLP9jK2tXtj5epxi0TmMiWvBovFWeaNxImS2opX9BmKKE+mJyiRP08PhHGCDEEbN0YJgO7iojZds7HR+gEQkD7NUAAjXImuBot2Wko6FeOKgOJEC+jZiQylEZh5xv2uQnuxxow8DwsYDBQGg8FAFfRak8Bxg4h0qWKL0q/auWFVgFksNN22qtiuwpkLvpZ17AXtdnul8jBkjtUbwBBYaoEqn9dYWsTrs0jAReCmKg6nbGXjDioc77XfaRqQecGIIgGwCSBciQHRXgR0YN/EkPcQ4zK2bZ+CWQpARFhaLOkRMudDdHYBhq8oM3pXFuBws6qzzo2s6uwvVdOqxORgk4SuRZQnVsVmpV9VGhY4LJ/XHmLY67SP2V9qTR1FORWsv07ITLTCGNmfAeBHMii3UyDfPqMnKgCy/lcJWV1kxUpAjeWgp09v0/3noPeVDpaMFfTSg2JysO3bo3m9DqIKoAOUSXAZJHa3PZGEArKdd3lcswUg643HlNW8CxG05lFGQt0tTLaTjIauMQJOFFDsOH4PVZqAeUL8BfY6q9uF77HRIzw+8rSx0oN4snk0OagMzO54fGYmnQsBRZ6ZMqIzVc96/R2xcaecD9mgP07DGFEx/mo78Y0qJ9LUdivtVKMADsZjS49LP5/odnsRmfLCxmuKDxIAYDB4L2tPBaZqgdSNyIKZcFlqu6otf61i3Zy2JqBzumvtoK9bMI+26mC2dWSDwV+RVBz2KhvjIoDs9nbi9+7MnpQhoAXPdC15cFLz3ZQAkB8Ge4DA4WBKa14kgXfi0xGeAsgT12w7BmKr3aapYmKj3W63L8UfqgFq3NYAsNrv9/v9r9GPvbZW5k15Yxldv+wijhdpP7WKdeaLZYERpQWXYn2dsGkAiqomEsFHnPsm2iB97/2PZZTpsnmIU0vP7BkL532KTx9RragETWKQfuzIKgAqh0bL6nXBLmcS6Ghba/k/IQA1KMnKJWeiW9nQrdXzRuqyAxsJIa6+oFTtq3+KAaD7p26H2BthnKUg6QxZGizHxq1nSjFzUxge/grU7CAKABLYwxrE1fcRAGuZOAurGl4x/K8yY203Nqx4RGVHTIA9nKE1p+UO6CCpKoAaWZLFmC5nIsJkPB4jjKl35T0FYNqv4QYg0KuMS/Jcbbn2Z0poz6v1/JI0rb1y9oatRWMVt8s1TESAxBA5CbcPES53Y9HdKL0IZoy0M995lyGQVRWAoUrh0nupgD29+IelRNUuPYUzEULblI+kSVZdKPOcF9rtNT2iNY8lCD3jE5bFmHKnFEApJ/KkzEfN1MW4g3x7MBikWBZr/xcawOaFblqFXSbpWJ6dqTCGCoEoh4gM1w6dhrOSq7nSstVhxp3ewRgKHYyGWL5SWncI2ytbbenSj0i2S1mHUZlEAWRKaLIUv98acKIWAGCtfGRJdenJTC0L9qu1ogxgjK33aWx0wTrwKaBEXNRJGs1iKaPKC3ZFiacVQKmfqFZS4YoRkyHCLZl/qACIM4lgmQ9OtnTcwjL2EAtk6NhAKRH7Uq3sjidjFQAoxuPJNTMRonywmegobFgmU2aGVI1L2nPLrRCkDoSeBaDCGNhNpvPuzm3QrgELMp/hA02nHlhRUtxBihUZbiEf6JQ1IQtjudSa1rSFQ3ymx3Tdcp5oWgGUqaoqpF/BTJIsBc72ugKhZ8j5j9wTANmhXhwAGKa4FOvdAaNy3oRXCyx3kK5GNlBKxb4U2cH2QAVAdDIYbJcDPEIGKB00K2vPNseqmBwMyNy0mXuuDgAxEmoBWFthFWfmiAR0ESUD+mklAfXkiNr99j97Ni113VkjIwz1AjQqKe5Pt6YWkXrBskm+HZf5OK0AgEyPAc0myDaVzdHbPSrG5/AGzQMFVvrAR33o/Cgz6Fci48cmW88yfKa/IVM6G24Fy3Z3gJ2e15fW1CdRsdByk3MGo9y7Hv+NSFmW6mp3fddK5jOnW9eXrm5ry+Mn6o2pUoACn8UJRIua2LUO0uRr3a0+Kq7uLI3W/pskoOI2vel2KY3yxjUAV8rEgABAtrlVuz1S1hpbFREdboU3rokNEjiR0woAuLm1dHW7OrJZv76ppwlApqTvtaw208lsSiZHXgrdVnjjjaSB4xMllwAELZoMQzTAx/RpLG9QNTMkee2narATJZe+OQ56slpHsFG5K0ujlavBojd5lrukb2mlN1Sz6/Z8un62Jr11Pfzm9fGiJLKYANmm3rlrB/jTdQDJ1/LfdWMiqa61Y+pStS5u1HgfszRa+ub1h53yEwK4SeouDqd1vxOxoRua187S2kQoq/s4bYllacZBPf05U6GsuFOce7vIT9VgNxUCGUhSB4C9QFbvGqLiPdfdCd2+gBYNcpnfJ5X2+CXWSuMRgqWWxGSnbDuNr6hU2/aySFBM7Voww628RSCULuM6S8PaMOpuimBJFskHCECA/wC6bX/X7/m3h4ut6R3D5/Q419QxvalaTOvhK9Sxe9bW6vpt2lNYbQFndGThOn7cgdhCr+bHK1HvtDGdOUqrLbLt/f9NAD7ogIipExneodrpOmpK6055aWlO5uA9+nbOtkw3ZDCzvOl2V7+ZOUoixgAMBoPBYLw7/hdvjxLdpBWLygAAAABJRU5ErkJggg=="
local j=aT.."/sheet1.png"
local k,l,m
k,l,m,bt=1024,6,40,40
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
function bY(r,s)
local t=false
if aj(getcustomasset)=="function"and aj(writefile)=="function"and aj(isfile)=="function"then
pcall(function()
if not isfile(r)then
if aj(isfolder)=="function"and aj(makefolder)=="function"and not isfolder(aT)then
makefolder(aT)end
writefile(r,aj(s)=="function"and s()or q(s))end
local u=getcustomasset(r)
if aj(u)=="string"and u~=""then
t=u end end)end
return t end
local r=aT.."/cell1.png"
local s="iVBORw0KGgoAAAANSUhEUgAAACAAAAAgBAMAAACBVGfHAAAAMFBMVEX///////////////////////////////////////////////////////////////9Or7hAAAAAEHRSTlMAESIzRFVmd4iZqrvM3e7/dpUBFQAAAGlJREFUeNrdkbENgDAQA50oJUNkFAZCsBKjUDEKLR0FBUeDlE8eiR6XZ+nltwOqFdUKWPNjDoBgK+4I4uoLSDvisAcmxGJBR9RswSmRqxSoCYYL9i9Qv6+o3oIkV+FLyW4GN1QzZfhc/wZ2pjY3TCUjrwAAAABJRU5ErkJggg=="
local t
function b.Cells(u,v,w,x,y)
if t==nil then
t=bY(r,s)end
if not t then
return end
local z=f(a("ImageLabel",{Name="Cells",BackgroundTransparency=1,Image=t,ScaleType=Enum.ScaleType.Tile,TileSize=ah(1/v,1/w),Size=ah(1,1),ZIndex=x},u),{ImageColor3=function()
return aa.PaneMid:Lerp(aa.Deep,.72)end})
if y then
an(z,y)end end
function bZ()
if p==nil then
p=bY(j,i)end
return p end
function cS(u,v)
if not bZ()then
return nil end
local w
if aj(u)=="string"and u~=""then
local x=u:lower()
for y,z in ab(n)do
if x=="home"or x:sub(1,#z)==z then
w=x=="home"and 1 or y
break end end end
if not w then
local x=" "..v:lower():gsub("[^%w]+"," ")
for y,z in ab(o)do
for A in z[2]:gmatch"%S+"do
if x:find(" "..A,1,true)then
w=table.find(n,z[1])
break end end
if w then
break end end end
if not w then
return nil end
return ad((w-1)*bt,l*m)end
function b.Initial(u)
return(u:match"^%s*([%z\1-\127\194-\244][\128-\191]*)"or"?"):upper()end
function b.ShowTab(u,v,w,x,y)
local z=x and x.IconImage
u(v,"Visible",z~=nil)
u(w,"Visible",z==nil)
if not z then
return u(w,"Text",b.Initial(x and x.Name or y))end
for A,B in ab{"Image","ImageRectOffset","ImageRectSize"}do
u(v,B,z[B])end end
local function u(v)
local w=b.Painted[v]or b.Painted.Accent
local x=w and w.Stops[#w.Stops].color or aa.Accent
if.2126*x.R+.7152*x.G+.0722*x.B>.85 then
return aa.Ink:Lerp(aa.AccentDeep,.25)end
return as(1,1,1):Lerp(x,aa.Calm)end
function cT()
return u"Toggles"end
function cU()
return u"Sliders"end
aL={live={},connection=nil}
local v=12
local w=.42
function aL.Stop()
if aL.connection then
aL.connection:Disconnect()end
aL.connection=nil
aB(aL.live)end
function aL.Release()
for x in pairs(aL.live)do
x.hovered,x.held=false,false end end
function b.Grain(x,y,z,A,B,C,D)
local E=bZ()
if not E then
return nil end
local F=f(a("ImageLabel",{Name="Pixels",BackgroundTransparency=1,Image=E,ImageRectOffset=ad(B,0),ImageRectSize=ad(z*m/A,m),Size=c(z,A),ZIndex=y},x),D)
a("UIGradient",{Transparency=C},F)
return F end
b.ENDS=aX(0,0,.28,1,.72,1,1,0)
function b.Faint(x)
return x+(1-x)*.4*(aa.Calm or 0)end
function b.Lit(x,y)
return function()
if x.Disabled then
return aP(aa.Glyph:Lerp(aa.Deep,.35))end
if x.Risky then
return aP(aa.Danger:Lerp(as(),.28),aa.Danger)end
return y()end end
function b.RiskyText()
return aa.Danger:Lerp(aa.TextPrimary,.3)end
local x=aX(0,.75,.5,.3,1,0)
function cu(y,z,A,B)
local C=bZ()
local D=f(a(C and"ImageLabel"or"Frame",{Name="Pixels",AnchorPoint=ad(0,.5),Position=d(0,3,.5,0),Size=d(1,-6,0,m/2),BackgroundTransparency=C and 1 or 0,ZIndex=z},y),{[C and"ImageColor3"or"BackgroundColor3"]=A})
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
local H=aK()
function G:Draw()
if not C then
H(E,"Offset",ad(self.phase%l/l*.25,0))
return end
local I=ag(self.phase)
local J=(1-B+.2*self.glow)*self.shown
local function K(L,M,N)
H(L,"ImageRectOffset",ad(self.from,M%l*m))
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
D.ImageRectSize=ad(ai(I*m/J,k),m)end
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
if al(K-self.shown)<.02 then
self.shown=K end
if not self.showing and self.shown==0 or self.pace==0 and self.stop and self.glow<.02 and self.shown==K then
self.glow,self.pace,self.soft=0,0,false
self.phase=(self.stop or math.ceil(self.phase))%l
self.stop=nil
D.Visible=self.showing
return false end
return true end
local function I()
if aL.live[G]then
return end
aL.live[G]=true
if aL.connection then
return end
aL.connection=bi.Heartbeat:Connect(function(J)
J=ai(J,.1)
local K=os.clock()
for L in pairs(aL.live)do
if not L.Label.Parent or not L:Step(J,K)then
aL.live[L]=nil end
L:Draw()end
if next(aL.live)==nil then
aL.Stop()end end)end
function G:Wake(J)
if e.Unloaded or b.Current.still or not self.showing then
return end
self.restAt=ae(self.restAt,os.clock()+J)
I()end
function G:Hold(J)
self.held=J and not b.Current.still
self.soft=true
if J then
self:Wake(0)end end
function G:Hover(J)
if J and aN:GetLastInputType()==aH.Touch then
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
local cv,b_,cw
do
cv=aR"SoundService"
local i="rbxasset://sounds/electronicpingshort.wav"
local j=22050
aE.SoundEnabled=true
aE.SoundVolume=.6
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
q=ae(q,al(P))
r+=1
if r%2500==0 then
task.wait()end end end
local v=buffer.create(44+o*2)
buffer.writestring(v,0,"RIFF    WAVEfmt                     data")
for w,x in pairs{[4]=36+o*2,[16]=16,[20]=65537,[24]=j,[28]=j*2,[32]=1048578,[40]=o*2}do
buffer.writeu32(v,w,x)end
for w,x in ab(s)do
buffer.writei16(v,42+w*2,ag(x/q*23000*ai(1,(o-w)/100)))end
return buffer.tostring(v)end
local m,n
b_,m,n={},{},{}
local function o(p)
local q=b_[p]
if q and q.Parent then
return q end
local r=k[p]
local s=bY(aT.."/s1_"..p..".wav",function()
return l(r)end)
if e.Unloaded then
return end
local t=a("Sound",{Name="FishyUI_"..p,SoundId=s or i,RollOffMaxDistance=0},cv)
t:SetAttribute("Speed",s and 1 or r[4])
b_[p]=t
return t end
function at(p,q)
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
aE.SoundEnabled=self.SoundEnabled
bs()end
function e:SetSoundVolume(p)
self.SoundVolume=af(tonumber(p)or.6,0,1)
aE.SoundVolume=self.SoundVolume
bs()end
function e:PlaySound(p)
at(p)end
function cw()
e.SoundEnabled=aE.SoundEnabled~=false
e.SoundVolume=tonumber(aE.SoundVolume)or.6 end end
local a2,bc,b0,aF,cg,cV,cW
do
local i="iVBORw0KGgoAAAANSUhEUgAAAhwAAAAwAgMAAAAnYUuLAAAADFBMVEX////////////////1pQ5zAAAABHRSTlMAWqr/q1J2EgAABHBJREFUeNrtmLFv20YUxn9HMaJkDWYBB1DaoNKgpV3UApmtC9A/oEMSoJ08ZCjQRf+AIyZTt6p7Bi0BAmXJkG4xdDCQAt1YFOhSDQLaIiqQgYNS0Qql63BHi6I9KJabGKgfIPL4ESS/e+97794JLu3SNrKrt9LRlS9PYu/Milp3zUgMFjKP4f7Hn69N7GCg9cKMKlqP8tiWPjqnDzr9fr/f7wc5uDM3Z08/+lqHBvr723kOE4NjzxS7xe5GE9daa60nOVhrezuGprmppVjkME+/SZ9sTmrxBt6gbgalHH70mfHQ3nfwa9lASn8erGLV2ZXrW+YJH38jrdwzp4P0uiIBCtG2AjAeGEigEMG2WsU6IWJgxNuaNJNNeBys0IFmAFAJvRFAIQZoKsALzS+LLYBmeC5xyVtXAexEyQ5AaQwwrANEkKxizgIY+gAMH74cb8SjEjz72BkdA7sKoB4sXAB3BBD7aaXwDVZQxD6IGIh3AHjdntU34uHe/OKDm34KlKcm2oedFwB15UgR6FKWR13h+ugSlF4Bi5w8ixKETWFHrq+Potwri26qDxvtuRd2AFpGKQmwHYATAS1wAkigosAGa2nbIXiRFf1ofX/MVG+q28fyaAM4b+BpALRIGtUIlX2mBYsAVFrU1eorkwZULY9G9Yw6tfIQMYyMT2flvTbChiS7nIiUglitp9My7PXsrIpvwWNHSCM1eSyP0giSOqDRD+4pFOAr0C6gQcgTbvjk7rVvAFgcStEJ7KzuB+vz+LTYfQzgPIPGEJO2Ng8k9KZmyr4CbekWuwbLyHBZT9vd4iwVfW/vDHEpp/KgHpzMAwlw5ZR3tHLXw0bVVpLGcFxdn8dPs/Yt61ArD1oK9AsjgL2y8cMuwP2lLjUk/vJNEZFNnGn5WB7tWfEMdb0ZVuziOccJ6AD7iHlHsg8iAWhJ2Df1fd+mpTDlfKtb7KUti21OnDl0grfnUZnY6uHE6UqzizephTwHbwJQC2HX8HgOhQn2sGJNu9BUJlBbr4K4QB+4Yxxq5WGmOJIgcIdjHwnuK4BXfpqnSNAlbFFdFYiVhzuEsb8uD3E7FeHi0MqjFIFJ3Egetmc9JwH39W3A8SGSCnASWDhAI8q/dGoDNG3DrLduXITWWst7Zu22TZjCCylMoKZIWw/Tt0VQUxQUhcj0HwwCzsOy/UcltJko8UJEki4QlRF4hkeYxajFeLZ5rnS90dlZrNaIf+wy03rArI0WEFcBGiM4ugPAkyzG2OtfTUyJuHH3++om/sj3hZmL/ZUecLmwLDEx0PoHk6WteLO+sGX8nZzC4wCT/848t6dYYlv6yJaITfvT0/YNHbOnSVb3Ddy9dmIvgWtqyqb9qcsfTwD4LYs+NSnwGhh7j3589IuBv/rwAeSwBMZ1gN8fvnx83pvKZW5k95DH9TqLASLa/IvidPh2mhvw0Z/8dd3W65/tbiuDAUj1bv93EPI9/u9waf9r62g9uQAHtNbJBTg4FyQslzwuKI8AYt7/4aLYv/Gcw74ZhNS5AAAAAElFTkSuQmCC"
local j=aT.."/symbols2.png"
local k={"keyboard","check","triangle-alert","circle-x","bell","info","search","grip","chevron-down","chevron-up"}
a2,bc=27,10
local l
local function m()
if l==nil then
l=bY(j,i)end
return l end
local n
function b0(o,p)
local q,r,s=cb(o),Vector2.zero,Vector2.zero
if q then
return{Url=q,ImageRectOffset=r,ImageRectSize=s}end
if n and o then
local t,u=pcall(n.GetAsset,o)
if t and u and u.Url then
return u end end
local t=table.find(k,o)
if t then
q,r=m(),ad((t-1)*bt,0)else
q,r=bZ(),cS(o,p or"")end
return q and r and{Url=q,IconName=o,ImageRectOffset=r,ImageRectSize=ad(bt,bt)}or nil end
function e:SetIconModule(o)
n=o end
function e:ApplyIcon(o,p)
p=p or{Url="",ImageRectOffset=Vector2.zero,ImageRectSize=Vector2.zero}
o.Image,o.ImageRectOffset,o.ImageRectSize=p.Url,p.ImageRectOffset,p.ImageRectSize
return o end
function e:CreateIcon(o,p,q,r)
local s=self:ApplyIcon(a(q and"ImageButton"or"ImageLabel",{BackgroundTransparency=1,ScaleType=Enum.ScaleType.Fit}),o)
for t,u in pairs(p or{})do
if aj(u)=="function"or aj(u)=="string"and t~="Name"and bz(u)then
f(s,{[t]=u})else
s[t]=u end end
s.Parent=r or s.Parent
return s end
function aF(o,p,q,r,s)
local t=b0(p,q)
return t and e:CreateIcon(t,{Name="Icon",AnchorPoint=ad(.5,.5),Size=c(r,r),ZIndex=s},false,o)end
function cg(o,p,q)
local r=aF(o,"chevron-down",nil,15,p)
if not r then
local s,t=cR(o,p)
s.Position,s.Rotation=d(1,-16,.5,0),90
for u,v in ab(t)do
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
r.ImageRectOffset=ad((table.find(k,s and"chevron-up"or"chevron-down")-1)*bt,0)end
if v or not e.Toggled then
ac(r,h.Now,{Size=c(15,15)})
return x()end
ac(r,h.Press,{Size=c(15,1)})
au(h.Press.Time,function()
x()
if w~=t then
return end
ac(r,h.Move,{Size=c(15,15)})end)end,r,{r},"ImageColor3"end
function cV(o,p)
local q=aF(o,"check",nil,14,p)
if not q then
local r,s=c8(o,p)
return s end
q.Position,q.ImageTransparency=ah(.5,.5),1
f(q,{ImageColor3=aJ})
return function(r,s)
if s then
q.ImageTransparency=r and 0 or 1 else
ac(q,h.Hover,{ImageTransparency=r and 0 or 1})end end end
b.BAR_CELLS=a2
function b.Bar(o,p,q,r)
local s=m()
local t=a(s and"ImageLabel"or"Frame",{Name="Bar",BackgroundTransparency=1,ZIndex=p},o)
if s then
t.Image,t.ImageRectOffset=s,ad(0,bt)end
f(t,{[s and"ImageColor3"or"BackgroundColor3"]=q})
return function(u,v,w,x,y)
r(t,"Visible",v>0)
r(t,"Position",c(0,u))
r(t,"Size",c(v*(x+2)/w-2,4))
if s then
r(t,"ImageRectSize",ad((v*bc-2)*2,8))end
r(t,s and"ImageTransparency"or"BackgroundTransparency",y)end end
function cW(o,p,q)
local r,s=a2*bc,aK()
local t=a("Frame",{Name="Fuse",BackgroundTransparency=1,Size=c(r,4),ZIndex=q},o)
local u,v=b.Bar(t,q,"TextMuted",s),b.Bar(t,q,function()
return p end,s)
u(0,a2,a2,r-2,.78)
return t,function(w)
v(0,w,a2,r-2,0)end end end
local bu,aW,bJ,cx,ay,bd,a3,b1,cy,cX,ch,bv,aG
do
bu={}
function aG(i,j)
local k=i and table.find(i,j)
if k then
table.remove(i,k)end end
aW={}
aW.__index=aW
local i={Frame=true,Card=true,Container=true,Instance=true,Holder=true,Page=true,Scroller=true,Sides=true,Button=true,Label=true,TextLabel=true,ImageLabel=true,TextLabel=true,VideoFrame=true,ViewportFrame=true}
local j={}
function bJ(k)
local l=setmetatable({W=k,Built=false,Queue={},Tracks={},Scope=c0(true)},aW)
l.Meta={__index=function(m,n)
if not i[n]or l.Built then
return nil end
l:Build()
return rawget(m,n)end}
l.Shared={__index=function(m,n)
return j[n]or l.Meta.__index(m,n)end}
return l end
function aW:Mount(k)
if self.Built then
local l=be
be=self.Scope
local m,n=pcall(k)
be=l
if not m then
error(n,0)end
return end
ak(self.Queue,k)
if not self.Scope.hidden then
self:Schedule()end end
function aW:Schedule()
if self.Built or self.Scheduled then
return end
self.Scheduled=true
task.defer(function()
self.Scheduled=false
if not self.Scope.hidden and not e.Unloaded then
self:Build()end end)end
function aW:Build()
if self.Built or e.Unloaded then
return end
self.Built=true
local k,l=self.Queue,be
self.Queue,self.Building=nil,true
be=self.Scope
for m,n in ab(k)do
local o,p=xpcall(n,debug.traceback)
if not o then
warn("[FishyUI] could not build a control: "..tostring(p))end end
self.Attach()
be,self.Building=l,false
local m=self.Tracks
self.Tracks=nil
for n,o in ab{true,false}do
local p={}
for q,r in ab(m)do
if r.Early==o then
r:Measure()
ak(p,r.Read(r.Width))end end
for q,r in ab(p)do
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
for q,r in ab{true,false}do
local s={}
for t in pairs(p)do
if t.Early==r then
local u,v=t.Width,t.Scale
t:Measure()
local w=al(t.Width-u)
if w<1 and t.Scale~=v and not o then
t.Width=u
if next(m)==nil then
au(.12,function()
for x in pairs(m)do
l[x]=true end
m={}
n()end)end
m[t]=true elseif w>.01 then
ak(s,t.Read(t.Width))else
t.Width=u end end end
for t,u in ab(s)do
u()end end end
function aW:Track(o,p,q)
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
ak(self.Tracks,r)else
r:Measure()
p(r.Width)()end end
function aW:CatchUp()
local o,p=self.Waiting,self.Late
self.Waiting=nil
for q,r in ab(o or{})do
r()end
if not p then
return end
self.Late=nil
for q=1,2 do
for r in pairs(p)do
l[r]=true end
n(true)end end
function aW:Shown(o)
if self.Scope.hidden then
self.Waiting=self.Waiting or{}
ak(self.Waiting,o)else
task.defer(o)end end
function aW:Open()
self.Scope.hidden=false
self:Build()
ck(self.Scope)
self:CatchUp()end
function aW:Drop()
self.Built,self.Scope.hidden=true,true
aG(bB,self.Scope)
for o in pairs(table.clone(self.Scope.Members))do
bN(o)end end
function aW:Seen()
return self.Built and not self.Scope.hidden and self.W.Holder.Visible end
ay={}
ay.__index=function(o,p)
local q=ay[p]
if q~=nil then
return q end
local r=rawget(o,"Host")
if not i[p]or not r or r.Built then
return nil end
r:Build()
return rawget(o,p)end
function bd(o,p)
return setmetatable({W=o,Host=p,Order=0,Visible=true,Elements={}},ay)end
function ay:Mount(o,p)
self.Host:Mount(function()
if not self.Destroyed and not(p and p.Destroyed)then
o()end end)end
function ay:Hold(o)
o.List=self.Elements
ak(self.Elements,o)end
function ay:View(o,p)
self.Card,self.Holder,self.Frame,self.Container=o,o,p,p
if not self.Visible then
o.Visible=false end end
function ay:SetVisible(o)
self.Off=not o
self:Update()end
function ay:Show()
self:SetVisible(true)end
function ay:Hide()
self:SetVisible(false)end
function ay:Update()
local o=not self.Off and(not self.Allows or self.Allows())
if o==self.Visible and not self.Destroyed then
return end
self.Visible=o
local p=rawget(self,"Card")
if p then
p.Visible=o end
if self.Relist then
self.Relist()end
for q,r in ab(self.Elements)do
if r.Allows then
r:Update()end end end
function ay:Destroy()
if self.Destroyed then
return end
self.Destroyed,self.Off=true,true
for o,p in ab(table.clone(self.Elements))do
if p.Destroy then
p:Destroy()end end
local o=self.W.Found
for p=#o,1,-1 do
if o[p][2]==self then
table.remove(o,p)end end
aG(self.List,self)
aG(e.DependencyBoxes,self)
if self._gone then
self._gone()end
self:Update()
if self.Own then
self.Own:Drop()end
for p,q in ab{"Card","Button","Page","Entry"}do
local r=rawget(self,q)
if r then
r:Destroy()end end end
for o in("Resize RefreshSides Hover UpdateTabInfo UpdateCorners SetPoppedOut TogglePoppedOut SetMaxPopOutHeight SetPopOutWidth"):gmatch"%a+"do
ay[o]=function()end end
function ay:SetMaxHeight(o)
self.MaxHeight=o
self:Mount(function()
if self.Fit then
return self.Fit()end
local p=self.Frame
local q=f(a("ScrollingFrame",{BackgroundTransparency=1,LayoutOrder=3,CanvasSize=d(),AutomaticCanvasSize=az.Y,ScrollBarThickness=3,ScrollBarImageTransparency=.6,ScrollingDirection=Enum.ScrollingDirection.Y},p.Parent),{ScrollBarImageColor3="Glyph"})
a("UIPadding",{PaddingLeft=ao(0,8),PaddingRight=ao(0,8),PaddingTop=ao(0,1)},q)
p.Parent=q
function self.Fit()
q.Visible=p.Visible
q.Size=d(1,16,0,math.ceil(ai(p.AbsoluteSize.Y/self.W.Scale.Scale+2,ae(40,(self.MaxHeight or 9999)-(self.Tabbox and 65 or 55)))))end
for r,s in ab{"AbsoluteSize","Visible"}do
p:GetPropertyChangedSignal(s):Connect(self.Fit)end
self.Fit()end)end
function bv(o)
e:SafeCallback(o.Callback,o.Value)
e:SafeCallback(o.Changed,o.Value)
e:UpdateDependencyBoxes()end
function ay:Control(o,p,q,r,s)
q=q or{}
if p==nil then
p=q.Idx end
o.Idx,o.Parent,o.Addons,o.Disabled,o.Visible=p,s or self,{},q.Disabled==true,q.Visible~=false
o.Callback,o.Changed,o.Tooltip,o.DisabledTooltip=q.Callback,q.Changed,q.Tooltip,q.DisabledTooltip
o._box,o._list=self,r
ak(s and s.Addons or self.Elements,o)
if p~=nil and r then
r[p]=o elseif r==e.Labels or r==e.Buttons then
ak(r,o)end
if self.W.Found and o.Type~="Label"and o.Type~="Stats"and o.Type~="Divider"then
ak(self.W.Found,{o,self})end
return setmetatable(o,self.Host.Shared)end
function j:OnChanged(o)
self.Changed=o end
function j:RunChanged()
if not self.Disabled then
bv(self)end end
function j:Display()
if self._paint then
self._paint()end end
for o in("UpdateColors Update RefreshPool BuildDropdownList RecalculateListSize"):gmatch"%a+"do
j[o]=j.Display end
function j:SetDisabled(o)
self.Disabled=o
j.Display(self)
if o and self._shut then
self._shut()end
if self.Settings then
self.Settings:Update()end end
function j:SetVisible(o)
self.Visible=o
local p=rawget(self,"Holder")
if p then
p.Visible=o end
if not o and self._shut then
self._shut()end
if self.Settings then
self.Settings:Update()end end
function j:Destroy()
if self.Destroyed then
return end
self.Destroyed=true
local o,p,q,r=self._list,self.Idx,self._box.W,rawget(self,"Holder")
if self._shut then
self._shut()end
if self._gone then
self._gone()end
for s,t in ab(table.clone(self.Addons))do
t:Destroy()end
if r then
q:HideTooltip()
r:Destroy()end
aG(self.Parent.Addons or self.Parent.Elements,self)
if o and p==nil then
aG(o,self)elseif o and o[p]==self then
o[p]=nil end
for s,t in ab(q.Found or{})do
if t[1]==self then
table.remove(q.Found,s)
break end end
for s,t in ab(e.DependencyBoxes)do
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
bu.KeyPicker(self._box,self,o,p)
return self end
function j:AddColorPicker(o,p)
bu.ColorPicker(self._box,self,o,p)
return self end
function j:AddSettings(o)
return self.Settings or bu.Settings(self._box,self,o or{})end
local function o(p,q,r,s,t)
local u=a("Frame",{Name="Accessories",BackgroundTransparency=1,AnchorPoint=ad(1,.5),Position=d(1,0,.5,0),Size=ah(0,1),AutomaticSize=az.X,ZIndex=3})
a("UIListLayout",{FillDirection=Enum.FillDirection.Horizontal,HorizontalAlignment=Enum.HorizontalAlignment.Right,VerticalAlignment=Enum.VerticalAlignment.Center,SortOrder=Enum.SortOrder.LayoutOrder,Padding=ao(0,5)},u)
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
function ay:NextOrder()
self.Order+=1
return self.Order end
function a3(p,q)
return a("UIListLayout",{Padding=ao(0,q),SortOrder=Enum.SortOrder.LayoutOrder,HorizontalAlignment=Enum.HorizontalAlignment.Center},p)end
function b1(p,q,r)
return p.MouseEnter:Connect(function()
local s=q()
r=r or e.Window and e.Window._W
if r and s and s~=""then
r:ShowTooltip(p,s)end end),p.MouseLeave:Connect(function()
if r then
r:HideTooltip(p)end end)end
function ay:SetTooltip(p)
self.Tooltip=p
if self.Tipped or not(p or self.W.Slim)then
return end
self.Tipped=true
local function q()
b1(self.Button,function()
return self.Tooltip or self.W.Slim and self.Name end,self.W)end
if rawget(self,"Button")then
q()else
self:Mount(q)end end
function cx(p,q,r,s,t)
local u,v=0,aK()
local function w()
if u==0 then
return end
local x,y=aD(r.Text,13,Enum.Font.GothamMedium)*1.04+12,u
local z=t()
local A=x+z<=y
local B=ag(A and ai(y-x,ae(z,y*.52,104))or y)
v(q,"Size",d(1,0,0,A and g.RowHeight or g.RowHeight+22))
v(r,"Size",A and d(1,-B-8,1,0)or d(1,0,0,18))
v(s,"AnchorPoint",ad(1,1))
v(s,"Position",ah(1,1))
v(s,"Size",d(0,B,0,g.RowHeight))
return B end
p.Host:Track(q,function(x)
u=x
return w end)
return w end
function cy(p,q,r)
local s=a("Frame",{Name="Row",BackgroundTransparency=1,Size=d(1,0,0,r and ae(22,r+9)or g.RowHeight),LayoutOrder=q})
local t=f(ar(s,{Name="Label",FontFace=aw,TextSize=r or 13,RichText=true,Size=d(1,-10,1,0),ZIndex=2}),{TextColor3="TextSecondary"})
local u={Row=s,Label=t}
local v,w
function u.SetControl(x,y)
v=x
x.AnchorPoint,x.Position=ad(1,.5),ah(1,.5)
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
local u,v=aF(t,s,r,16,3),13
if u then
u.Position,v=d(0,8,.5,0),24
f(u,{ImageColor3="Accent"})else
local w=f(a("Frame",{AnchorPoint=ad(0,.5),Position=ah(0,.5),Size=c(4,13),ZIndex=3},t),{BackgroundColor3="Accent"})
an(w,2)end
local w=f(ar(t,{Text=r,TextSize=14,Position=c(v,0),Size=d(1,-v,1,0),ZIndex=3}),{TextColor3="TextPrimary"})
return t,w end
local function q(r,s,t,u)
local v=a("Frame",{Name=s,Size=d(1,0,0,0),AutomaticSize=az.Y,LayoutOrder=t},r)
if u then
v.BackgroundTransparency=1 else
bG(v,g.CardRadius)
a("UIPadding",{PaddingTop=ao(0,g.CardPadding),PaddingBottom=ao(0,g.CardPadding),PaddingLeft=ao(0,g.CardPadding),PaddingRight=ao(0,g.CardPadding)},v)end
a3(v,9)
return v,v end
ay.NewCard=q
function cX(r,s,t,u,v)
local w,x,y=bd(r,s),v.Name or"Groupbox",v.Collapsed==true
w.Name,w.Type,w.Place=x,"Groupbox",u
local z,A=string.format("%s/%s/%s",r.Info.Title,tostring(s.Name),x),nil
while s[z]do
z..="+"end
s[z]=true
function w._gone()
s[z]=nil end
local B=v.DisableCollapsing~=true
w.Collapsed=y
if B and aE.Folds[z]~=nil then
w.Collapsed=aE.Folds[z]end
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
C=C or f(ar(self.Frame,{FontFace=aw,TextSize=12,TextWrapped=true,TextTruncate=aI.None,Size=ah(1,0),AutomaticSize=az.Y,LayoutOrder=0}),{TextColor3="TextMuted"})
C.Text,C.Visible=self.Description or"",self.Description~=nil end)end
w:Mount(function()
local D,E=q(nil,"Groupbox_"..x,u)
local F,G=p(E,x,v.IconName or v.Icon)
local H
if B then
G.Size-=c(22,0)
local I
H,I=cg(F,3,"TextMuted")
I.Position=d(1,-7,.5,0)end
local I=a("Frame",{Name="Content",BackgroundTransparency=1,Size=d(1,0,0,0),AutomaticSize=az.Y,LayoutOrder=3},E)
a3(I,g.ElementGap)
w:View(D,I)
local J,K=I:FindFirstChildOfClass"UIListLayout",E:FindFirstChildOfClass"UIListLayout"
local L,M=0,nil
function A(N)
local O=w.Collapsed and 0 or 1
if H then
H(O==1,N)end
if not M then
K.Padding=ao()
a("UIPadding",{PaddingTop=ao(0,9)},I)
M=bR(av.Move,1,1-O,function(P)
I.Visible=P>0
I.ClipsDescendants=P<1
I.AutomaticSize=P<1 and az.None or az.Y
I.Size=d(1,0,0,P<1 and ag(P*L+.5)or 0)end,.002)end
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
aE.Folds[z]=if w.Collapsed==y then nil else w.Collapsed
bs()
at(w.Collapsed and"ToggleOff"or"ToggleOn")end)end
D.Parent=t()end)
if v.Description then
w:SetDescription(v.Description)end
if v.MaxHeight then
w:SetMaxHeight(v.MaxHeight)end
if v.Visible==false then
w:Hide()end
return w end
function ch(r,s,t,u,v,w)
local x=bd(r,s)
x.Name,x.Type="Tabbox","Tabbox"
x.Tabs=x.Elements
local y,z,A,B
local C=0
local function D(E)
if not y then
return end
local F={}
for G,H in ab(x.Tabs)do
if H.Visible then
ak(F,H)end end
local G,H=(C-6)/ae(1,#F),nil
for I,J in ab(F)do
local K,L=rawget(J,"Button"),3+(I-1)*G
if K then
K.Position=c(L,0)
K.Size=d(0,G,1,0)
if J.Sign then
local M=J.Label.Text
local N=M==""and-5 or ai(aD(M,12,Enum.Font.GothamBold)+2,G-24)
J.Sign.Position=d(.5,-(N+5)/2,.5,0)
J.Label.Position,J.Label.Size=d(.5,(19-N)/2,0,0),d(0,ae(0,N),1,0)end end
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
ba(y,9)
A=a("Frame",{Name="Lens",BackgroundTransparency=1,Position=d(0,0,0,3),Size=d(0,0,1,-6),ZIndex=3},y)
B=bI(A,bb(A,7,3,false,true),{Axis="X",Width=0,MaxStretch=16,StretchPerSpeed=.04,Squash=2,PressX=0,PressY=0})
x:View(F)
x.Track=y
F.Parent=t()
s:Track(y,function(G)
C=G
return E end)
aq.Bind(y,E)end)
local function F(G)
local H=x.ActiveTab
x.ActiveTab=G
if x.Opened then
x.Opened(G,H)end
if not y then
return end
for I,J in ab(x.Tabs)do
if rawget(J,"Frame")then
J.Frame.Visible=J==G
local K=J==G and aa.TextPrimary or aa.TextMuted
ac(J.Label,h.Hover,{TextColor3=K})
if J.Sign then
ac(J.Sign,h.Hover,{ImageColor3=K})end end end
if not(G and H)then
A.Visible=G~=nil end
D(not H)end
function x:SetMaxHeight(G)
v.MaxHeight=G
for H,I in ab(x.Tabs)do
I:SetMaxHeight(G)end end
function x:AddTab(G,H,I)
G=tostring(G or"")
local J,K=bd(r,s),G:match"%S"and G or tostring(#x.Tabs+1)
J.Name,J.Type,J.Tabbox,J.Within=K,"SubTab",x,x.Within
if K~=G then
G=""end
function J:Show()
if x.ActiveTab==J then
return end
at"Tab"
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
for N,O in ab(x.Tabs)do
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
local L=a("Frame",{Name="Tab_"..K,BackgroundTransparency=1,Size=d(1,0,0,0),AutomaticSize=az.Y,LayoutOrder=3,Visible=x.ActiveTab==J},z)
a3(L,g.ElementGap)
J:View(L,L)
J.Button=a("TextButton",{Name=K,BackgroundTransparency=1,ZIndex=4},y)
if not J.Visible then
J.Button.Visible=false end
local function M()
return x.ActiveTab==J and aa.TextPrimary or aa.TextMuted end
J.Label=f(ar(J.Button,{Text=G,TextSize=12,TextXAlignment=ap.Center,Position=c(4,0),Size=d(1,-8,1,0),ZIndex=5}),{TextColor3=M})
J.Sign=H and aF(J.Button,H,nil,14,5)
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
function ay:AddTabbox(r)
local s=ch(self.W,self.Host,function()
return self.Frame end,self:NextOrder(),aj(r)=="table"and r or{},true)
s.Within=self
self:Hold(s)
return s end
local function r(s,t,u)
local v=bd(s.W,s.Host)
v.Dependencies,v.Within={},s
function v.Allows()
if u and not s.Visible then
return false end
for w,x in pairs(v.Dependencies)do
local y,z=x[1],x[2]
local A=y and y.Value
if aj(A)=="table"then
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
ak(e.DependencyBoxes,v)
return v end
function ay:AddDependencyBox()
local s=self:NextOrder()
return r(self,function()
local t=a("Frame",{Name="DependencyBox",BackgroundTransparency=1,Size=d(1,0,0,0),AutomaticSize=az.Y,LayoutOrder=s},self.Frame)
a3(t,g.ElementGap)
return t,t end)end
function ay:AddDependencyGroupbox()
if not self.Place then
return self:AddDependencyBox()end
return r(self,function()
return q(self.Card.Parent,"DependencyGroupbox",self.Place)end,true)end
function e:UpdateDependencyBoxes()
if self._changed then
self._changed()end
for s,t in ab(self.DependencyBoxes)do
t:Update()end end
local function s(t,u,v,w)
if aj(u)=="table"then
return u elseif aj(v)=="table"then
return v,u end
return{Text=u,[t]=v},w end
function ay:AddLabel(...)
local t,u=s("DoesWrap",...)
local v=self:Control({Type="Label",Text=t.Text or"",DoesWrap=t.DoesWrap==true},u,t,e.Labels)
local w,x=self:NextOrder(),t.Size or 13
local y
self:Mount(function()
if t.DoesWrap then
y=f(ar(nil,{Name="Label",Text=v.Text,FontFace=aw,TextSize=x,RichText=true,TextWrapped=true,TextTruncate=aI.None,TextYAlignment=Enum.TextYAlignment.Top,Size=d(1,0,0,0),AutomaticSize=az.Y,LineHeight=1.15,LayoutOrder=w}),{TextColor3="TextSecondary"})
v.Instance=y else
local z=cy(self,w,x)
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
function ay:AddStats(t,u)
local v,w=nil,t
if aj(t)~="table"then
v,w=t,u end
w=w or{}
local x,y=self.Host,self.W
local z=self:Control({Type="Stats",Text=w.Text,Values={}},v,nil,v and e.Labels)
local A,B,C={},0,{}
local D,E,F=self:NextOrder(),false,0
local G=aK()
local H,I
local function J(K)
local L=C[K]
if L then
return L end
L={Name=f(ar(H,{Name="Name",FontFace=aw,TextSize=13}),{TextColor3="TextSecondary"}),Value=f(ar(H,{Name="Value",TextSize=13,TextXAlignment=ap.Right,TextTruncate=aI.None}),{TextColor3="TextPrimary"})}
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
I=I or f(ar(H,{Name="Title",FontFace=aw,TextSize=12,Size=d(1,0,0,16)}),{TextColor3="TextMuted"})
M=24 end
if I then
G(I,"Text",z.Text or"")
G(I,"Visible",z.Text~=nil)end
for O,P in ab(A)do
N=ae(N,P.Amount or 0)end
if w.Sort~=false and not w.Max then
table.sort(A,function(O,P)
local Q,R=O.Amount or-math.huge,P.Amount or-math.huge
if Q==R then
return O.Added<P.Added end
return Q>R end)end
local O=af(ag(F/10),1,b.BAR_CELLS)
for P,Q in ab(A)do
local R=J(P)
local S,T=Q.Shown:match"^([%d%.,%-]+)([^%d<>&]+)$"
local U=aD(Q.Shown,13,Enum.Font.GothamBold)+6
G(R.Name,"Text",Q.Name)
G(R.Name,"Position",c(0,M))
G(R.Name,"Size",d(1,-U-8,0,17))
G(R.Value,"RichText",S~=nil)
G(R.Value,"Text",if S then S..'<font transparency="0.35">'..T.."</font>"else Q.Shown)
G(R.Value,"Position",d(1,-U,0,M))
G(R.Value,"Size",c(U,17))
local V=Q.Amount and w.Bars~=false
if V then
local W=N>0 and Q.Amount>0 and af(ag(O*Q.Amount/N+.5),1,O)or 0
if w.Max then
R.Rest=R.Rest or b.Bar(H,2,"TextMuted",G)
R.Rest(M+21,O,O,F,.78)end
R.Bar=R.Bar or b.Bar(H,3,bp,G)
R.Bar(M+21,W,O,F,w.Max and 0 or ai(.6,(P-1)*.2))else
K(R)end
M+=V and 33 or 25 end
for P,Q in ab(C)do
G(Q.Name,"Visible",P<=#A)
G(Q.Value,"Visible",P<=#A)
if P>#A then
K(Q)end end
G(H,"Size",d(1,0,0,ae(0,M-8)))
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
aq.Bind(H,M)end,z)
function z:Set(N,O,P)
N=tostring(N)
local Q
for R,S in ab(A)do
if S.Name==N then
Q=R end end
z.Values[N]=O
if O==nil then
if Q then
table.remove(A,Q)end
return M()end
local R=aj(O)=="number"and O==O and al(O)<math.huge and O or nil
P=tostring(P or(R and ag(R*100+.5)/100 ..(w.Suffix or""))or O)
local S=A[Q]
if not S then
B+=1
S={Name=N,Added=B}
ak(A,S)elseif S.Amount==R and S.Shown==P then
return end
S.Amount,S.Shown=R,P
M()end
function z:Remove(N)
z:Set(N)end
function z:Clear()
A={}
aB(z.Values)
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
x=aD(u,12,Enum.Font.GothamMedium)/2+9
f(ar(w,{Text=u,FontFace=aw,TextSize=12,TextXAlignment=ap.Center,Size=ah(1,1),ZIndex=3}),{TextColor3="TextMuted"})end
for y=0,1 do
local z=f(a("Frame",{AnchorPoint=ad(y,.5),Position=d(y,0,.5,0),Size=d(.5,-x,0,1),BackgroundTransparency=.55},w),{BackgroundColor3="Rim"})
a("UIGradient",{Rotation=y==0 and 0 or 180,Transparency=aX(0,1,1,.3)},z)end
if u then
return w end
local y=f(a("Frame",{AnchorPoint=ad(.5,.5),Position=ah(.5,.5),Size=c(4,4),BackgroundTransparency=.15},w),{BackgroundColor3="Accent"})
an(y,1)
return w end
function ay:AddDivider(t)
local u=aj(t)=="table"and t or{Text=t}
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
return as(1,1,1)end
return v.Risky and not v.Disabled and aa.Danger or aa.LensTint end
function u.Clear(v)
if v.Disabled then
return.95 end
return b.Painted.Buttons and.15 or v.Risky and.82 or.83 end
function u.Rim(v)
return v.Disabled and.9 or v.Risky and.55 or.76 end
function u.Light(v)
return v.Risky and aa.Danger or aa.Accent end
function u.Text(v)
return v.Risky and b.RiskyText()or aa.TextPrimary end
function ay:AddButton(...)
local v,w=self.W,self:NextOrder()
local x
local y={}
local function z()
local A=0
for B,C in ab(y)do
if C.Visible then
A+=1 end end
for B,C in ab(y)do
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
I=aF(D.Holder,D.Icon,nil,15,4)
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
a("UIListLayout",{FillDirection=Enum.FillDirection.Horizontal,SortOrder=Enum.SortOrder.LayoutOrder,Padding=ao(0,8)},x)end
local L=f(a("TextButton",{Name="Button",LayoutOrder=E,ClipsDescendants=true,Visible=D.Visible}),{BackgroundColor3=function()
return u.Color(D)end,BackgroundTransparency=function()
return u.Clear(D)end})
aq.Corner(L,9,"ButtonCorner",9)
f(a("UIGradient",{Transparency=aX(0,0,1,.2)},L),a4("Buttons",90))
G=f(aq.Border(L),{Color=D.Risky and"Danger"or"Rim"})
F=f(ar(L,{Text=D.Text,TextSize=13,TextXAlignment=ap.Center,Size=d(1,-12,1,0),Position=c(6,0),ZIndex=4}),{TextColor3=function()
return u.Text(D)end})
local function M()
F.TextTransparency=D.Disabled and.55 or 0
if I then
I.ImageTransparency=F.TextTransparency end
G.Transparency=u.Rim(D)
ac(L,h.Now,{BackgroundColor3=u.Color(D),BackgroundTransparency=u.Clear(D)})end
M()
D._paint=M
local N
local function O(P)
if not N and P then
N=b.Grain(L,3,L.AbsoluteSize.X/v.Scale.Scale-8,25,328,b.ENDS,{ImageColor3=function()
return u.Light(D)end})
if not N then
return end
N.AnchorPoint,N.Position,N.Size=ad(.5,.5),ah(.5,.5),d(1,-8,0,25)
N.ImageTransparency=1 end
if N then
ac(N,P and h.Hover or h.Leave,{ImageTransparency=P and b.Faint(.1)or 1})end end
local P,Q=false,false
local function R(S)
if S==Q or(S and b.Painted.Buttons)then
return end
Q=S
ac(L,h.Hover,{BackgroundColor3=S and u.Light(D)or u.Color(D)})
ac(L,h.Hover,{BackgroundTransparency=S and 0 or u.Clear(D)-(P and.1 or 0)})
ac(F,h.Hover,{TextColor3=S and aJ()or u.Text(D)})
if I then
ac(I,h.Hover,{ImageColor3=S and aJ()or u.Text(D)})end
if N then
N.ImageColor3=S and aJ()or u.Light(D)end end
local S,T
local function U(V)
if not T then
if V==0 then
return end
local W=a("UIScale",{},L)
T=bR(av.Quick,av.Give,0,function(X)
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
at"Hover"end
D:_tip(L)end)
L.MouseLeave:Connect(function()
P=false
R(false)
ac(L,h.Leave,{BackgroundTransparency=u.Clear(D)})
ac(G,h.Leave,{Transparency=u.Rim(D),Color=D.Risky and aa.Danger or aa.Rim})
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
c6(L,3)
at(D.Risky and"Close"or"Press")
if D.DoubleClick and not B.Confirm and not H then
local W={}
H=W
F.Text="Click again to confirm"
ac(F,h.Hover,{TextColor3=aa.Warning})
S=S or f(a("Frame",{Name="Fuse",AnchorPoint=ad(.5,1),Position=d(.5,0,1,0),ZIndex=4},L),{BackgroundColor3="Warning"})
S.Size=d(1,0,0,2)
ac(S,TweenInfo.new(t,Enum.EasingStyle.Linear),{Size=d(0,0,0,2)})
au(t,function()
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
aG(y,D)
if D.Type=="Button"then
for L,M in ab(table.clone(y))do
M:Destroy()end end
if x and y[1]then
z()elseif x then
x:Destroy()end end
ak(y,D)
self:Mount(K,D)
return D end
return A(s("Func",...))end end
bu.Settings=function(i,j,k)
local l=i.W
local m=(l.Level or 1)+1
local n=setmetatable({Level=m,OpenPopup=function(n,o,p,q,r)
l:OpenPopup(o,p,q,r or m)end,ClosePopup=function(n,o)
l:ClosePopup(o or m)end},{__index=l,__newindex=l})
local o=bJ(n)
local p=bd(n,o)
p.Type,p.Parent,p.Within,p.Width="Settings",j,i,k.Width
local q,r,s,t,u
local function v(w)
s.Parent,s.Visible,s.Position,s.Size=n.Overlay,w,c(-4000,0),c(ai(p.Width or 250,n.Holder.Size.X.Offset-16),40)end
function o.Attach()
v(not o.Scope.hidden)end
local function w()
return math.ceil(t.AbsoluteContentSize.Y/n.Scale.Scale)+24 end
i:Mount(function()
q=f(a("TextButton",{Name="Gear",BackgroundTransparency=.84,TextSize=12,Size=c(24,24),LayoutOrder=700,ZIndex=5},j:_strip()),{BackgroundColor3="LensTint",TextColor3="TextSecondary",FontFace=a8.Bold.FontFace})
an(q,7)
f(a("UIStroke",{ApplyStrokeMode=Enum.ApplyStrokeMode.Border,Transparency=.55},q),{Color="Rim"})
r=aF(q,"settings",nil,15,5)
if r then
r.Position=ah(.5,.5)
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
s=a("ScrollingFrame",{Name="Content",BackgroundTransparency=1,CanvasSize=d(),ScrollBarThickness=2,ScrollingDirection=Enum.ScrollingDirection.Y,ZIndex=2},n.Overlay)
f(s,{ScrollBarImageColor3="Accent"})
a("UIPadding",{PaddingTop=ao(0,12),PaddingLeft=ao(0,12),PaddingRight=ao(0,12)},s)
t=a3(s,g.ElementGap)
p.Frame,p.Holder,p.Container=s,s,s
t:GetPropertyChangedSignal"AbsoluteContentSize":Connect(function()
if not u then
return end
s.CanvasSize=c(0,w())
u.Fit(w())end)end)
function p:Open()
i.Host:Build()
if u or not q or not q.Parent or j.Disabled or not j.Visible then
return end
o.Scope.hidden=false
o:Build()
v(true)
ck(o.Scope)
o:CatchUp()
local x,y=s.Size.X.Offset,ai(w(),n.Holder.Size.Y.Offset-40)
s.CanvasSize=c(0,w())
local z=a("Frame",{Name="SettingsCard",Size=c(x,0),ClipsDescendants=true})
br(z,12,30)
n:PlacePopup(z,q,8,y)
s.Parent,s.Position,s.Size=z,d(),ah(1,1)
local A=h.Pour(n,z,q,x,y,true)
z.Catcher.MouseButton1Click:Connect(function()
l:ClosePopup(m)end)
function A.Gone()
if not u and s.Parent then
v(false)end end
at"Open"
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
if j.Disabled or not j.Visible then
p:Close()end
if r then
r.ImageTransparency=j.Disabled and.6 or 0 end end
function p:Destroy()
if p.Destroyed then
return end
p.Destroyed,j.Settings=true,nil
p:Close()
for x,y in ab(table.clone(p.Elements))do
y:Destroy()end
aG(j.Addons,p)
aG(bB,o.Scope)
if q then
q:Destroy()end
if s then
s:Destroy()end end
ak(j.Addons,p)
j.Settings=p
return p end
do
local i,j,k=44,24,18
local l=14
local m,n=8,5
local function o(p,q)
local r=f(a("Frame",{Name="Switch",Size=c(i,j),LayoutOrder=1000,ZIndex=3}),{BackgroundColor3="Field",BackgroundTransparency=cP})
aq.Corner(r,m,"SwitchCorner",m)
local s=f(a("UIStroke",{},r),{Color=bT})
local t=ce(r,k,nil,6)
aq.Corner(t,n,"SwitchCorner",m)
local u,v,w
local x=b.Lit(q,cL)
local function y()
u=cq(r,4,x,"Toggles")
v=u:FindFirstChildOfClass"UIGradient"
aq.Corner(u,m,"SwitchCorner",m)
u.Size=ah(1,1)
u.BackgroundTransparency=1
w=cu(u,5,cT,.1)
w.from=64
w.Label.Size=c(20,20)
w:Fit(26)
w:Draw()end
local z,A,B=q.Value and 1 or 0,0,0
local C=aK()
local function D()
local E=ai(6,al(A)*1.2)+B*5
local F=l+(k-l)*z
local G=F-2*z+E
local H=F-ai(3,E*.3)
local I=j/2
local J=I+(i-j)*z+(.5-af(z,0,1))*B*5
C(t,"Position",c(J,j/2))
C(t,"Size",c(G,H))end
local E=bR(av.Move,av.Give,z,function(E,F)
z,A=E,F
D()end,.002)
local F
local function G()
local H,I=q.Value,aa.Knob
if not H then
I=c5()elseif not b.Current.paint.Knobs and aa.Knob.G<=.5 then
I=as(1,1,1)end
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
F=bR(av.Quick,av.Give,0,function(L)
if L==B then
return end
B=L
D()end,.002)end
F:Set(K)end
function I.hold(K,L,M)
local N=(K.Position.X-r.AbsolutePosition.X)/L
local O,P,Q,R=K.Position,nil,i-j,nil
I.press(1)
aV(K,function(S)
local T=S-O
if N<-8 or N>i+8 then
return end
if not P then
if al(T.X)<5 or al(T.Y)>al(T.X)then
return end
P,I.sliding=z-T.X/L/Q,true
R=K.UserInputType==aH.Touch and r:FindFirstAncestorWhichIsA"ScrollingFrame"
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
M(if al(U)>12 then U>0 else z>.5)end end)end
function I.hover(K)
J=K
if u then
w:Hover(K and q.Value)end end
p.SetControl(r,i)
return I end
local function p(q,r)
local s=a("Frame",{Name="Checkbox",Size=c(20,20),LayoutOrder=1000,ZIndex=3})
ba(s,7,true)
local t=b.Lit(r,cL)
local u=cq(s,4,t,"Toggles")
u.AnchorPoint,u.Position=ad(.5,.5),ah(.5,.5)
aq.Corner(u,7,"ButtonCorner",9)
local v=u:FindFirstChildOfClass"UIGradient"
local function w()
return r.Value and(r.Disabled and.6 or 0)or 1 end
local function x()
return ah(r.Value and 1 or.6,r.Value and 1 or.6)end
local y=cV(s,5)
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
function ay:AddToggle(q,r)
r=r or{}
local s,t=self.W,self.Host
local u=self:Control({Type="Toggle",Value=r.Default==true,Text=r.Text or tostring(q),Risky=r.Risky==true},q,r,e.Toggles)
local v=r.Checkbox==true or e.ForceCheckbox
local w=self:NextOrder()
local x,y
local function z()
if u.Risky then
return b.RiskyText()end
return u.Value and aa.TextPrimary or aa.TextSecondary end
local function A()
x.Label.TextTransparency=u.Disabled and.5 or 0
y.dim()end
self:Mount(function()
x=cy(self,w)
x.Label.Text=u.Text
f(x.Label,{TextColor3=z})
y=if v then p(x,u)else o(x,u)
local B=f(a("TextButton",{Name="Hitbox",AnchorPoint=ad(.5,.5),Position=ah(.5,.5),Size=d(1,8,1,6),BackgroundTransparency=1,ZIndex=1},x.Row),{BackgroundColor3="LensTint"})
an(B,11)
B.MouseEnter:Connect(function()
if not u.Disabled then
ac(B,h.Hover,{BackgroundTransparency=.94})
if y.hover then
y.hover(true)end
at"Hover"end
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
if u.Disabled or not aQ(D)then
return end
y.hold(D,s.Scale.Scale,function(E)
C=os.clock()
if E==u.Value or u.Disabled then
return y.render(false)end
u:SetValue(E)
at(E and"ToggleOn"or"ToggleOff")end)end)end
B.MouseButton1Click:Connect(function()
if u.Disabled or y.sliding or os.clock()-C<.05 then
return end
u:SetValue(not u.Value)
at(u.Value and"ToggleOn"or"ToggleOff")end)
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
for C,D in ab(u.Addons)do
if D.SyncToggleState then
D.Toggled=u.Value end end
bv(u)
if u._synced then
e:UpdateKeybindFrame()end end
function u:SetText(B)
u.Text=B
if x then
x.Label.Text=B end end
return u end
function ay:AddCheckbox(q,r)
return self:AddToggle(q,aY(r or{},{Checkbox=true}))end end
local ci
do
local function i()
return aq.Get("SliderHeight",20)end
local function j()
return ag(i()/2)end
function ci(k)
k.CornerRadius=ao(0,ag(i()*.35+.5))end
local function k(l)
l.CornerRadius=ao(0,ag(i()*.2+.5))end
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
local B=f(ar(u,{Name="Label",Text=n.Text,FontFace=aw,TextSize=13,Size=t and d(0,x,1,0)or d(1,-z,0,18),ZIndex=2}),{TextColor3="TextSecondary"})
local C=f(ar(u,{Name="Value",TextSize=12,FontFace=bj,TextTruncate=aI.None,TextXAlignment=ap.Right,AnchorPoint=ad(1,t and.5 or 0),Position=t and d(1,0,.5,0)or d(1,0,0,0),ZIndex=2}),{TextColor3="TextPrimary"})
local D=f(a("Frame",{Name="Tube",AnchorPoint=ad(0,t and.5 or 1),Position=t and d(0,x,.5,0)or d(0,0,1,0),Size=d(1,-x-y,0,v),ZIndex=2},u),{BackgroundColor3="Field",BackgroundTransparency=cP})
aq.Bind(a("UICorner",{},D),ci)
f(a("UIStroke",{Transparency=.78},D),{Color=bT})
local E=b.Lit(n,c1)
local F=cq(D,3,E,"Sliders")
aq.Bind(a("UICorner",{},F),ci)
local G=cu(F,4,cU,.1)
local H=ce(D,v-4,nil,6)
aq.Bind(a("UICorner",{},H),k)
local I,J
local K=aK()
local L={}
local function M()
local N=n.Max-n.Min
local O=n.Rounding==0 and N>=2 and N<=12 and ag(N-1)or 0
for P=1,ae(O,#L)do
local Q=L[P]
if not Q then
Q={Frame=a("Frame",{AnchorPoint=ad(.5,.5),Size=c(2,6),ZIndex=5},D)}
an(Q.Frame,1)
f(Q.Frame,{BackgroundColor3=function()
return Q.Lit and aa.Knob or aa.Glyph end})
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
I=f(ar(D,{Name="Bubble",Text=N,TextSize=11,TextTruncate=aI.None,TextXAlignment=ap.Center,AnchorPoint=ad(.5,1),Size=c(O+12,20),BackgroundTransparency=0,ZIndex=8}),{BackgroundColor3="Accent",TextColor3=aJ})
an(I,6)
J=a("UIScale",{Scale=0},I)end
ac(J,R and h.Enter or h.Exit,{Scale=R and 1 or 0})end
local R=a("TextButton",{Name="Hitbox",BackgroundTransparency=1,Position=c(0,-4),Size=d(1,0,1,8),ZIndex=10},D)
local S=aK()
local T,U=false,false
local V,W
local X,Y=0,0
local Z=0
local _,aM=0,0
local a_,bh=0,0
local bw,bx=0,0
local bK=0
local function cj()
local cz=w+4
local cA=ag(cz*(1-X)+.5)
K(F,"Size",d(X,cA,1,0))
G:Fit(X*bK+cA,v)
local cB=ai(4,al(Y)/160)
local cY=(X>.5 and 1 or-1)*bw-math.sign(Y)*cB/2
K(H,"Position",d(X,cA-cz/2+cY,.5,0))
K(H,"Size",c(w+a_*3+cB-bw*2,v-4+a_*2-cB*.3+bw))
if I then
K(I,"Position",d(X,cA-cz/2,0,-5))end
for cZ,dc in ab(L)do
local dd=dc.Pct<=X+.001
dc.Lit=dd
S(dc.Frame,"BackgroundColor3",dd and aa.Knob or aa.Glyph)
S(dc.Frame,"BackgroundTransparency",dd and 1 or.6)end end
s:Track(D,function(cz)
bK=cz
return cj end)
local cz
if t then
s:Track(u,function(cA)
cz=function()
local cB=ag(af(cA-y-52,0,x))
K(B,"Size",d(0,ae(0,cB-8),1,0))
K(D,"Position",d(0,cB,.5,0))
D.Size=d(1,-cB-y,0,v)end
return cz end,true)end
local function cA()
A()
if cz then
cz()elseif not t then
K(B,"Size",d(1,-z,0,18))end end
local cB=v
local cY=aA.Room*a0()
aq.Bind(u,function()
v,w=i(),j()
u.Size=d(1,0,0,t and ae(g.RowHeight,v)or 22+v)
if cY~=aA.Room*a0()then
cY=aA.Room*a0()
cA()
local cZ=N
if cZ then
N=nil
P(cZ)end end
if v==cB then
return end
cB=v
D.Size=d(1,D.Size.X.Offset,0,v)
M()
cj()end)
local function cZ(dc)
if n.Max==n.Min then
return 0 end
return af((dc-n.Min)/(n.Max-n.Min),0,1)end
X=cZ(n.Value)
local function dc(dd)
if not W then
return dd end
local de=dd*W
local df=ag(de+.5)
local dg=(de-df)*2
return(df+math.sign(dg)*al(dg)^2.2/2)/W end
local dd={Whole=true}
function dd:Step(de)
local df=ae(1,bK-w-4)
local dg,dh=cZ(n.Value),0
if V then
dg=dc(af(V,0,1))
Z+=((dg-X+_)*df/de-Z)*(1-math.exp(-de/.04))
_,aM=am.Solve(_,aM,0,av.Grip,1,de)
X,Y=dg+_,Z+aM*df
dh=ai(1,ae(-V,V-1,0)*df/40)else
local di
X,di=am.Solve(X,Y/df,dg,av.Move,av.Give,de)
Y=di*df
if X<0 or X>1 then
X,bx,Y=af(X,0,1),bx+ai(8,al(Y)/40),0 end end
local di=U and 1 or T and.4 or 0
a_,bh=am.Solve(a_,bh,di,U and av.Quick or av.Move,av.Give,de)
bw,bx=am.Solve(bw,bx,dh,av.Quick,av.Give,de)
if al(X-dg)*df>.15 or al(Y)>3 or al(aM)*df>3 or al(a_-di)+al(bw-dh)>.02 or al(bh)+al(bx)>.4 then
return true end
X,Y,_,aM,a_,bh,bw,bx=dg,0,0,0,di,0,dh,0
return false end
function dd:Render()
G.drive=U and 3+ai(15,al(Y)/40)or nil
cj()end
local de=0
local function df(dg)
local dh,di=D.AbsolutePosition.X,D.AbsoluteSize.X
if di<=0 then
return end
local dj=(w+4)/2*r.Scale.Scale
local dk=V
V=(dg-de-dh-dj)/ae(1,di-dj*2)
if dk and(V>=1 and dk<1 or V<=0 and dk>0)then
bx+=ai(8,al(Y)/40)
at"End"end
n:SetValue(n.Min+(n.Max-n.Min)*af(V,0,1))
am.Wake(dd)end
local function dg(dh,di)
local dj=ag((n.Max-n.Min)*10^n.Rounding+.5)
W=dj>=1 and bK/dj>=10 and dj or nil
local dk=X
V,Z=X,0
de=dh-D.AbsolutePosition.X-((w+4)/2+X*(bK-w-4))*r.Scale.Scale
if not di then
de=0
df(dh)end
_,aM=dk-dc(af(V,0,1)),di and 0 or Y/ae(1,bK-w-4)end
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
n:_tip(R)end)
R.MouseLeave:Connect(function()
T=false
G:Hover(false)
am.Wake(dd)
r:HideTooltip(R)end)
R.InputBegan:Connect(function(di)
if not aQ(di)or n.Disabled or U then
return end
local dj=di.UserInputType==aH.Touch
local dk,dl=di.Position,nil
local dm=D.AbsolutePosition.X+((w+4)/2+X*(bK-w-4))*r.Scale.Scale
local dn=al(dk.X-dm)<=(w/2+(dj and 14 or 3))*r.Scale.Scale
local function dp(dq)
dl=dj and R:FindFirstAncestorWhichIsA"ScrollingFrame"
if dl then
dl.ScrollingEnabled=false end
dh(true)
dg(dq,dn)end
if dn or not dj then
dp(dk.X)end
local dq=false
aV(di,function(dr)
if n.Disabled then
return end
if not U and not dq then
local ds,dt=al(dr.X-dk.X),al(dr.Y-dk.Y)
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
V,_,aM=nil,0,0
Y=af(dr.X/r.Scale.Scale*.3,-160,160)
dh(false)end)end)
local di
local dj=a("TextButton",{Name="Type",BackgroundTransparency=1,AnchorPoint=ad(1,1),Position=d(1,4,1,0),Size=d(1,12,1,3),ZIndex=11},C)
dj.MouseButton1Click:Connect(function()
if n.Disabled or di or o.AllowRightClickInput==false then
return end
di=a("TextBox",{Name="Number",BackgroundTransparency=1,TextXAlignment=ap.Right,TextSize=12*a0(),FontFace=aA.Bold,TextColor3=bp(),Text=string.format("%."..n.Rounding.."f",n.Value),ClearTextOnFocus=false,AnchorPoint=C.AnchorPoint,Position=C.Position,Size=c(ae(t and y-10 or 64,O),18),ZIndex=12},u)
a("Frame",{BackgroundColor3=bp(),AnchorPoint=ad(1,1),Position=ah(1,1),Size=c(ae(28,O),1),ZIndex=12},di)
C.Visible=false
di.FocusLost:Connect(function()
local dk=not n.Disabled and(tonumber(di.Text)or tonumber((di.Text:gsub("[^%d%.%-]",""))))
di:Destroy()
di,C.Visible=nil,true
if dk then
n:SetValue(dk)end end)
di:CaptureFocus()
di.CursorPosition,di.SelectionStart=#di.Text+1,1 end)
local dk={Holder=u,Label=B,Refit=cA}
function dk.range()
cA()
M()
cj()end
function dk.show(dl)
P(q(n.Value))
if V then
return end
if dl then
if X~=cZ(n.Value)then
am.Wake(dd)end else
X,Y=cZ(n.Value),0
cj()end end
function dk.changed(dl)
if dl then
G:Wake(1.2)end
if U then
at("Tick",.9+.25*cZ(n.Value))end end
function dk.disable(dl)
B.TextTransparency=dl and.5 or 0
C.TextTransparency=dl and.5 or 0
F:FindFirstChildOfClass"UIGradient".Color=E()
F.BackgroundTransparency=dl and.6 or 0
G:Show(not dl,true)
H.BackgroundTransparency=dl and.3 or 0 end
return dk end
function ay:AddSlider(m,n)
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
local v,w,x=p.Min,ae(p.Min,p.Max),10^p.Rounding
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
bv(p)end end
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
r.show(false)
r.Refit()end end
function p:SetSuffix(u)
p.Suffix=tostring(u or"")
if r then
r.show(false)
r.Refit()end end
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
function ay:AddDropdown(n,o)
o=o or{}
local p=self.W
local q=self:Control({Type="Dropdown",Values=o.Values or{},Multi=o.Multi==true,AllowNull=o.AllowNull==true,SpecialType=o.SpecialType,Text=o.Text,DragSelect=o.DragSelect==true,ValueImages=o.ValueImages or{},FormatValue=o.FormatValue,FormatListValue=o.FormatListValue,FormatDisplayValue=o.FormatDisplayValue,DefaultValues=o.Values},n,o,e.Options)
local r,s=self:NextOrder(),o.Text~=nil
local function t()
local u,v={},q.FormatListValue or q.FormatValue
local function w(x,y,z,A)
z=tostring(if v then v(y)else z)
local B=if v then z:gsub("<.->","")else z
ak(u,{Key=x,Raw=y,Label=z,Plain=B,Image=q.ValueImages[x]or q.ValueImages[y]or A or nil})end
if q.SpecialType=="Player"then
for x,y in ab(a5:GetPlayers())do
if y~=a5.LocalPlayer or o.ExcludeLocalPlayer==false then
w(y.Name,y,y.DisplayName,o.EnablePlayerImages and"rbxthumb://type=AvatarHeadShot&id="..y.UserId.."&w=48&h=48")end end elseif q.SpecialType=="Team"then
for x,y in ab(aR"Teams":GetTeams())do
w(y.Name,y,y.Name)end elseif#q.Values>0 then
for x,y in ab(q.Values)do
if aj(y)=="table"and y.DropdownDivider then
ak(u,{Divider=true,Title=y.Title and tostring(y.Title),Plain=""})else
w(y,y,y)end end else
local x={}
for y in pairs(q.Values)do
ak(x,y)end
table.sort(x,function(y,z)
return tostring(y)<tostring(z)end)
for y,z in ab(x)do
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
for z,A in ab(t())do
if not A.Divider and u(A.Key)then
ak(x,w and tostring(w(if q.Multi then A.Raw else tostring(A.Raw)))or A.Label)
y=y or A.Image end end
return x,y end
local x=q.Value
if x==nil or not table.find(q.Values,x)then
return{}end
return{tostring(x)}end
local function w(x,y,z)
local A=aF(x,y,nil,18,4)
if not A then
return nil end
A.Position=d(0,z,.5,0)
if A.ImageRectSize.X>0 then
A.ImageColor3=aa.TextSecondary else
an(A,5)end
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
I(o.Placeholder or"Select...",aa.TextMuted)else
local M=table.concat(K,", ")
if#K>1 and aD(M,13,Enum.Font.GothamMedium)>F+B.Size.X.Offset-4 then
M=#K.." picked"end
I(M,aa.TextPrimary)end end
local K
local function L()
J()
if K then
K()end
bv(q)end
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
for T,U in ab(O)do
R=ae(R,#U.Plain)
if U.Image then
S=26 end end
local T=z.AbsoluteSize.X/p.Scale.Scale
for U,V in ab(O)do
if#V.Plain>R-3 then
T=ae(T,ai(320,aD(V.Plain,13,Enum.Font.GothamMedium)*1.05+62+S))end end
local U,V,W=p:ToLocal(z.AbsolutePosition),z.AbsoluteSize/p.Scale.Scale,p.Holder.Size
local X=U.X+V.X
local Y=U.X+T>W.X.Offset-g.PagePadding
if Y and X-T<g.PagePadding then
T=x.AbsoluteSize.X/p.Scale.Scale end
T=ag(T+.5)
local Z=q.Multi and#O>1 and j or 0
local _=12+Q+Z
local aM=(ae(W.Y.Offset-U.Y-V.Y,U.Y)-15-_)//i
if aM<l then
aM=(W.Y.Offset-16-_)//i end
aM=af(aM,1,o.MaxVisibleDropdownItems or k)
local function a_(bh)
return _+af(bh,1,aM)*i end
local bh=a_(#O)
local bw=a("Frame",{Name="DropdownDrawer",Size=c(T,0),ClipsDescendants=true,ZIndex=1},nil)
br(bw,12,40)
p:PlacePopup(bw,z,6,bh)
if Y then
bw.Position=c(X-T,bw.Position.Y.Offset)end
local bx
local bK
if P then
local cj=aF(bw,"search",nil,15,3)
if cj then
cj.Position=c(21,22)
f(cj,{ImageColor3="TextMuted"})end
f(a("Frame",{Position=c(10,Q+1),Size=d(1,-20,0,1),BackgroundTransparency=.82,ZIndex=3},bw),{BackgroundColor3="Rim"})
bK=f(a("TextBox",{BackgroundTransparency=1,Position=c(36,4),Size=d(1,-46,0,Q-2),Text="",PlaceholderText="Search",FontFace=aw,TextSize=13,TextXAlignment=ap.Left,ClearTextOnFocus=false,ZIndex=3},bw),{TextColor3="TextPrimary",PlaceholderColor3="TextMuted",FontFace=a8.Medium.FontFace})
a6(bK)end
local cj=a("ScrollingFrame",{BackgroundTransparency=1,Position=c(0,6+Q),Size=d(1,0,1,-_),CanvasSize=d(),ScrollBarThickness=2,ScrollingDirection=Enum.ScrollingDirection.Y,ZIndex=2},bw)
f(cj,{ScrollBarImageColor3="Accent"})
local cz=a("Frame",{BackgroundTransparency=1,Position=c(6,0),Size=d(1,-12,0,i),Visible=false,ZIndex=2},cj)
local cA=f(a("Frame",{AnchorPoint=ad(.5,.5),Position=ah(.5,.5),Size=ah(1,1),BackgroundTransparency=.92,ZIndex=2},cz),{BackgroundColor3="LensTint"})
an(cA,8)
local cB=bI(cz,cA,b8.ListLens)
local cY=cH{{cA,"BackgroundTransparency"}}
cY(0)
local cZ
local dc=bh-_
local dd,de,df,dg={},{},{},{}
K=function()
for dh,di in pairs(dg)do
di()end end
local dh=q.Multi and q.DragSelect and not e.IsMobile
local function di(dj,dk)
local dl=q.Value
local function dm(dn)
if not M then
return end
local dp=af((dn.Y-cj.AbsolutePosition.Y+cj.CanvasPosition.Y)//(i*p.Scale.Scale)+1,1,#de)
q.Value=table.clone(dl)
for dq=ai(dj,dp),ae(dj,dp)do
local dr=de[dq].Key
if dr~=nil and not q.DisabledValues[dr]then
q.Value[dr]=not dl[dr]or nil end end
J()
if K then
K()end end
dm(dk.Position)
aV(dk,dm,L)end
local function dj(dk)
local dl=de[dk]
local dm=(dk-1)*i
if dl.Divider then
return ak(dd,(b.Divider(cj,dl.Title,{Position=c(12,dm),Size=d(1,-24,0,i),ZIndex=3})))end
local dn=a("TextButton",{Name=dl.Label,BackgroundTransparency=1,Position=c(6,dm),Size=d(1,-12,0,i),ZIndex=3},cj)
ak(dd,dn)
local dp=q.DisabledValues[dl.Key]
local dq=dl.Image and w(dn,dl.Image,19)
if dq and dp then
dq.ImageTransparency=.55 end
local dr=ar(dn,{Text=dl.Label,FontFace=aw,TextSize=13,RichText=dl.Label~=dl.Plain or nil,Position=c(10+S,0),Size=d(0,T-52-S,1,0),TextColor3=u(dl.Key)and aa.TextPrimary or aa.TextSecondary,TextTransparency=dp and.55 or 0,ZIndex=4})
local ds,dt
local function du()
ds=bb(dn,8,2)
ds.Size,ds.BackgroundTransparency=d(1,0,1,-2),1
dt=bH(dn,4,20,20,6)
dt.Position=d(0,T-30,.5,0)
local dv=aF(dt,"check",nil,14,5)
if dv then
dv.Position,dv.ImageColor3=ah(.5,.5),aJ()end end
local dv
local function dw(dx)
local dy=u(dl.Key)
if dy==dv then
return end
dv=dy
local dz=dy and aa.TextPrimary or aa.TextSecondary
if dy and not ds then
du()end
if ds then
dt.Visible=dy
local dA=dy and cr()or 1
if dx then
ds.BackgroundTransparency=dA else
ac(ds,h.Hover,{BackgroundTransparency=dA})end end
if dx then
dr.TextColor3=dz else
ac(dr,h.Hover,{TextColor3=dz})end end
dw(true)
dg[dk]=dw
dn.MouseEnter:Connect(function()
cB:SetTarget(dm)
if not cz.Visible then
cB:Snap()end
cz.Visible=true
if not cZ then
cY(1,h.Hover)end
cZ=dk
if not u(dl.Key)then
ac(dr,h.Hover,{TextColor3=aa.TextPrimary})end end)
dn.MouseLeave:Connect(function()
task.defer(function()
if cZ~=dk or not dn.Parent then
return end
cZ=nil
cY(0,h.Leave)end)
if not u(dl.Key)then
ac(dr,h.Leave,{TextColor3=aa.TextSecondary})end end)
if dh then
return dn.InputBegan:Connect(function(dx)
if not dp and dx.UserInputType==aH.MouseButton1 then
di(dk,dx)end end)end
dn.MouseButton1Click:Connect(function()
if dp then
return end
if q.Multi then
q.Value[dl.Key]=(not q.Value[dl.Key])or nil
L()else
if q.Value==dl.Key and q.AllowNull then
q.Value=nil else
q.Value=dl.Key end
L()
if M then
p:ClosePopup()end end end)end
local function dk()
local dl=ae(0,#de*i-dc)
local dm=af(cj.CanvasPosition.Y/p.Scale.Scale,0,dl)
local dn=ae(1,ag(dm/i)-1)
local dp=ai(#de,math.ceil((dm+dc)/i)+2)
for dq=dn,dp do
if not df[dq]then
df[dq]=true
dj(dq)end end end
local dl
local function dm(dn)
for dp,dq in ab(dd)do
dq:Destroy()end
aB(dd)
aB(de)
aB(df)
aB(dg)
local dp=dn and dn~=""and dn:lower()or nil
local dq
for dr,ds in ab(O)do
if dp and ds.Divider then
dq=ds elseif not dp or ds.Plain:lower():find(dp,1,true)then
if dq then
ak(de,dq)end
dq=nil
ak(de,ds)end end
cj.CanvasSize=c(0,#de*i)
dk()
if#de==0 and not dl then
dl=f(ar(cj,{FontFace=aw,TextSize=13,TextXAlignment=ap.Center,Size=d(1,0,0,i),ZIndex=4}),{TextColor3="TextMuted"})end
if dl then
dl.Visible,dl.Text=#de==0,dp and"Nothing found"or"Nothing here yet"end
if bx then
bx.Fit(a_(#de))end end
cj:GetPropertyChangedSignal"CanvasPosition":Connect(dk)
dm(nil)
if bK then
bK:GetPropertyChangedSignal"Text":Connect(function()
cz.Visible,cZ=false,nil
cY(0)
dm(bK.Text)end)end
if Z>0 then
local function dn(dp,dq,dr)
local ds=f(a("TextButton",{Name=dp,Text=dp,BackgroundTransparency=.88,TextSize=12,AnchorPoint=ad(dq,1),Position=d(dq,6-12*dq,1,-6),Size=d(.5,-9,0,Z-8),ZIndex=4},bw),{TextColor3="TextPrimary",BackgroundColor3="LensTint",FontFace=a8.Bold.FontFace})
an(ds,8)
f(a("UIStroke",{ApplyStrokeMode=Enum.ApplyStrokeMode.Border,Transparency=.6},ds),{Color="Rim"})
ds.MouseEnter:Connect(function()
ac(ds,h.Hover,{BackgroundTransparency=.78})end)
ds.MouseLeave:Connect(function()
ac(ds,h.Leave,{BackgroundTransparency=.88})end)
a6(ds)
ds.MouseButton1Click:Connect(dr)end
local function dp(dq)
local dr=false
for ds,dt in ab(de)do
if not dt.Divider and u(dt.Key)~=dq and not q.DisabledValues[dt.Key]then
q.Value[dt.Key],dr=dq or nil,true end end
if dr then
L()end end
dn("Pick all",0,function()
dp(true)end)
dn("Clear",1,function()
dp(false)end)end
ac(A,h.Hover,{Transparency=.35})
C(true)
bx=h.Pour(p,bw,z,T,bh)
p:OpenPopup(bx.Shell,function()
M,K=false,nil
ac(A,h.Leave,{Transparency=q.Disabled and.9 or.78})
C(false)
bx.Close()end)end
local function O(P)
local Q={}
if P==""then
return Q end
for R,S in pairs(aj(P)=="table"and P or{P})do
if aj(R)=="number"and aj(S)~="boolean"then
Q[S]=true elseif S then
Q[R]=true end end
return Q end
function q:SetValue(P)
q.Value=if q.Multi then O(P)else P
L()end
function q:SetValues(P)
q.Values=P or{}
local Q={}
for R,S in ab(t())do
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
J()
for R,S in ab(e.DependencyBoxes)do
S:Update()end end
function q:AddValues(P)
local Q=table.clone(q.Values)
for R,S in pairs(aj(P)=="table"and P or{P})do
if aj(R)~="number"then
Q[R]=S elseif#Q==0 and next(Q)then
Q[S]=S else
ak(Q,S)end end
q:SetValues(Q)end
function q:SetDisabledValues(P)
q.DisabledValues=O(P)
if M then
p:ClosePopup()end end
function q:AddDisabledValues(P)
q:SetDisabledValues(aY(q.DisabledValues,O(P)))end
function q:SetValueImages(P)
q.ValueImages=P or{}
if M then
p:ClosePopup()end
J()end
function q:AddValueImages(P)
q:SetValueImages(aY(q.ValueImages,P))end
function q:SetDragSelect(P)
q.DragSelect=P==true
if M then
p:ClosePopup()end end
function q:GetActiveValues(P)
if not q.Multi then
return q.Value~=nil and 1 or 0 end
local Q={}
for R in pairs(q.Value)do
ak(Q,R)end
return if P==true then#Q else Q end
function q:SetText(P)
q.Text=P
if y then
y.Text=P end
if D then
D()end end
local P=o.Default
if aj(P)=="number"and#q.Values>0 and(q.Values[P]~=nil or not table.find(q.Values,P))then
P=q.Values[P]end
q.Value=if q.Multi then O(P)else P
q.DisabledValues,q.Default=O(o.DisabledValues or{}),P
local Q={}
if q.SpecialType then
for R,S in ab{a5.PlayerAdded,a5.ChildRemoved}do
Q[R]=e:GiveSignal(S:Connect(J))end end
function q._shut()
if M then
p:ClosePopup()end end
function q._gone()
for R,S in ab(Q)do
S:Disconnect()
aG(e.Signals,S)end end
local R=self
self:Mount(function()
x=a("Frame",{Name="Dropdown",BackgroundTransparency=1,Size=d(1,0,0,s and g.RowHeight+22 or g.RowHeight),LayoutOrder=r,Visible=q.Visible})
if s then
y=f(ar(x,{Text=q.Text,FontFace=aw,TextSize=13,Size=d(1,0,0,18)}),{TextColor3="TextSecondary"})end
z=a("TextButton",{Name="Field",AnchorPoint=ad(0,1),Position=d(0,0,1,0),Size=d(1,0,0,g.RowHeight),ZIndex=2},x)
A=ba(z,9)
B=ar(z,{FontFace=aw,TextSize=13,Position=c(12,0),Size=d(1,-40,1,0),ZIndex=3})
local S
C,S=cg(z,3)
q._field,q._words,q._inset,q._taken=z,B,28,28
function q._fit()
B.Size=d(1,-B.Position.X.Offset-q._taken,1,0)end
z.MouseButton1Click:Connect(function()
if M then
p:ClosePopup()else
N()end end)
z.MouseEnter:Connect(function()
if not M and not q.Disabled then
ac(A,h.Hover,{Transparency=.6})end
q:_tip(z)end)
z.MouseLeave:Connect(function()
if not M and not q.Disabled then
ac(A,h.Leave,{Transparency=.78})end
p:HideTooltip(z)end)
local function T()
local U,V=0,o.Placeholder or"Select..."
for W,X in ab(t())do
if#X.Plain>U then
U,V=#X.Plain,X.Plain end end
if q.Multi then
V="10 picked"end
return aD(V,13,Enum.Font.GothamMedium)*1.06+6-B.Size.X.Offset end
if s then
local U=cx(R,x,y,z,T)
D=function()
F=U()or F
J()end end
if q.Multi then
R.Host:Track(z,function(U)
if z:FindFirstChildOfClass"UIScale"then
return function()end end
F=U
return J end)end
aq.Bind(B,D or J)
f(B,{TextColor3=function()
return B.Text==(o.Placeholder or"Select...")and aa.TextMuted or aa.TextPrimary end})
local U=cQ(z,A,q,B)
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
function ay:AddInput(i,j)
j=j or{}
local k=self:Control({Type="Input",Value=tostring(j.Default or""),Numeric=j.Numeric==true,Finished=j.Finished==true or j.VerifyValue~=nil,MaxLength=j.MaxLength,Text=j.Text,Placeholder=j.Placeholder or"",ClearTextOnFocus=j.ClearTextOnFocus==true,ClearTextOnBlur=j.ClearTextOnBlur==true,AllowEmpty=j.AllowEmpty~=false,EmptyReset=j.EmptyReset or"---",VerifyValue=j.VerifyValue},i,j,e.Options)
local l,m=self:NextOrder(),j.Text~=nil
local function n(o)
local p=k.MaxLength and utf8.offset(o,k.MaxLength+1)
return p and o:sub(1,p-1)or o end
local function o(p)
local q=k.EmptyReset
if not k.AllowEmpty and not p:find"%S"or k.VerifyValue and p~=q and k.VerifyValue(p)~=true then
return q end
return p end
k.Value=n(k.Value)
if k.VerifyValue then
k.Value=o(k.Value)end
local p=k.Value
local q,r,s,t,u,v
local w=false
local x
local function y()
if s then
s.Text=string.format("%d/%d",utf8.len(u.Text)or#u.Text,k.MaxLength)end end
local function z(A)
k.Value=A
bv(k)end
self:Mount(function()
q=a("Frame",{Name="Input",BackgroundTransparency=1,Size=d(1,0,0,m and g.RowHeight+22 or g.RowHeight),LayoutOrder=l,Visible=k.Visible})
if m then
r=f(ar(q,{Text=k.Text,FontFace=aw,TextSize=13,Size=d(1,0,0,18)}),{TextColor3="TextSecondary"})end
t=a("Frame",{Name="Field",AnchorPoint=ad(0,1),Position=d(0,0,1,0),Size=d(1,0,0,g.RowHeight),ClipsDescendants=true,ZIndex=2},q)
local A=ba(t,9)
u=f(a("TextBox",{BackgroundTransparency=1,Position=c(12,0),Size=d(1,-24,1,0),Text=p,PlaceholderText=k.Placeholder,TextSize=13,FontFace=aw,TextXAlignment=ap.Left,TextTruncate=aI.AtEnd,ClearTextOnFocus=k.ClearTextOnFocus,ZIndex=3},t),{TextColor3="TextPrimary",PlaceholderColor3="TextMuted",FontFace=a8.Medium.FontFace})
a6(u)
if k.MaxLength then
s=f(ar(t,{TextSize=11,FontFace=aw,TextXAlignment=ap.Right,AnchorPoint=ad(1,0),Position=d(1,-12,0,0),ZIndex=3}),{TextColor3="TextMuted"})end
local B=cQ(t,A,k,u)
function x()
u.TextEditable=not k.Disabled
B()end
k._paint,k._field,k._words,k._inset=x,t,u,5
local C
local function D()
C=C or bR(av.Quick,.35,0,function(E)
t.Position=d(t.AnchorPoint.X,ag(E+.5),1,0)end,.4)
C.velocity=-200
am.Wake(C)end
u:GetPropertyChangedSignal"Text":Connect(function()
if w then
return end
local E=u.Text
local F=E
if k.Numeric then
F=F:gsub("[^%d%.%-]","")end
F=n(F)
if F~=E then
w=true
u.Text=F
w=false
if k.Numeric then
D()end end
y()
if not k.Finished and F~=k.Value then
if o(F)==F then
z(F)else
k:SetValue(F)end end end)
u.Focused:Connect(function()
ac(A,h.Hover,{Transparency=.1,Color=aa.Accent})end)
u.FocusLost:Connect(function(E)
ac(A,h.Leave,{Transparency=.78,Color=bT()})
if not k.Finished or u.Text==k.Value then
return end
if E then
k:SetValue(u.Text)elseif k.ClearTextOnBlur then
u.Text=k.Value end end)
b1(t,function()
return k:_says()end,self.W)
y()
if k.Disabled then
x()end
local E=0
local F=m and cx(self,q,r,t,function()
local F=k.MaxLength and aD(("n"):rep(ai(k.MaxLength,60)),13,Enum.Font.GothamMedium)or 0
return ae(110,F+E+28,aD(k.Placeholder,13,Enum.Font.GothamMedium)+E+28)end)
function v()
if s then
E=aD(("0"):rep(#tostring(k.MaxLength)*2).."/",11,Enum.Font.GothamMedium)+8
s.Size,u.Size=d(0,E,1,0),d(1,-24-E,1,0)
k._inset=E+16 end
if F then
F()end end
aq.Bind(q,v)
q.Parent,k.Holder=self.Frame,q end,k)
function k:SetValue(A)
A=o(n(tostring(A or"")))
p=A
if u then
w=true
u.Text=A
w=false
y()end
z(A)end
function k:SetText(A)
k.Text=A
if r then
r.Text=A end
if v then
v()end end
return k end end
do
local i={}
local j=false
local k={[aH.MouseButton1]="MB1",[aH.MouseButton2]="MB2",[aH.MouseButton3]="MB3"}
local function l(m)
if m.UserInputType==aH.Keyboard then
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
local z=a("Frame",{Name="Cap",AnchorPoint=ad(0,.5),Position=d(0,0,.5,0),ZIndex=3},y)
an(z,6)
local A=a("UIStroke",{},z)
local B=ar(z,{TextSize=12,TextXAlignment=ap.Center,TextTruncate=aI.None,Size=ah(1,1),ZIndex=4})
local C=ar(y,{FontFace=aw,TextSize=13,ZIndex=3})
local D=ar(y,{FontFace=aw,TextSize=12,TextXAlignment=ap.Right,TextTruncate=aI.None,AnchorPoint=ad(1,0),Position=ah(1,0),Size=d(0,50,1,0),ZIndex=3})
local E={Row=y,Cap=z,Rim=A,Key=B,Label=C,Mode=D,Paint=aK()}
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
for D,E in ab(i)do
if not E.NoUI and E.MenuVisible and E.Value~="None"then
y[E]=o(E.Modifiers,cn(E.Value))
B=ae(B,aD(y[E],12,Enum.Font.GothamBold)+14)
C=ae(C,aD(E.Text,13,Enum.Font.GothamMedium)*1.06)end end
for D,E in ab(i)do
if y[E]then
z+=1
local F=E:GetState()
if F then
A+=1 end
local G=u(x,E)
local H,I=G.Paint,G.Glide
H(G.Row,"Position",c(2,(z-1)*p.Row))
H(G.Cap,"Size",c(B,24))
I(G.Cap,"BackgroundColor3",F and aa.Accent or aa.LensTint)
I(G.Cap,"BackgroundTransparency",F and 0 or.88)
H(G.Rim,"Color",aa.Rim)
I(G.Rim,"Transparency",F and.4 or.7)
H(G.Key,"Text",y[E])
I(G.Key,"TextColor3",F and aJ()or aa.TextSecondary)
H(G.Label,"Position",c(B+10,0))
H(G.Label,"Size",d(1,-B-62,1,0))
H(G.Label,"Text",E.Text)
I(G.Label,"TextColor3",F and aa.TextPrimary or aa.TextSecondary)
H(G.Mode,"Text",if F then"On"elseif E.Mode=="Toggle"then"Off"else E.Mode)
I(G.Mode,"TextColor3",F and bp()or aa.TextMuted)end end
for D,E in pairs(q)do
if not y[D]then
E.Row:Destroy()
q[D]=nil end end
t.Paint(t.Count,"Text",A>0 and A.." on"or"")
local D=e.KeybindMenu and e.KeybindMenu.Collapsed
t.Paint(x,"Visible",not D)
t.Resize(af(math.ceil(p.Pad*2+B+C+64),p.Width,p.MaxWidth),D and 0 or z*p.Row)end
function e:UpdateKeybindFrame()
if s then
return end
s=true
task.defer(v)end
function aU.KeybindFrame(w)
local x=aK()
local y=1
local z=a("Frame",{Name="Keybinds",BackgroundTransparency=1,Position=d(0,0,.4,0),Size=c(p.Width,p.Head),Visible=false,ZIndex=150},w)
local A=a("UIScale",{},z)
local B=a("TextButton",{Name="Body",BackgroundColor3=as(1,1,1)},z)
an(B,p.Radius)
f(a("UIGradient",{Rotation=90},B),{Color=cd})
f(a("UIStroke",{ApplyStrokeMode=Enum.ApplyStrokeMode.Border},B),{Color="Rim",Transparency=bq})
bS(B,p.Radius,.8,2)
local C=bD(B,21,"ShadowTransparency",0)
C.Parent=z
local D={bU(z,2),bU(z,2)}
local E=aF(z,"keyboard",nil,17,3)
if E then
E.Position=c(p.Pad+8,20)
f(E,{ImageColor3="TextMuted"})end
f(ar(z,{Text="Keybinds",TextSize=14,Position=c(E and 39 or p.Pad,10),Size=d(1,-110,0,20),ZIndex=3}),{TextColor3="TextPrimary"})
local F=f(ar(z,{FontFace=aw,TextSize=12,Text="",TextXAlignment=ap.Right,AnchorPoint=ad(1,0),Position=d(1,-p.Pad,0,10),Size=c(60,20),ZIndex=3}),{TextColor3="TextMuted"})
local G=a("ScrollingFrame",{Name="Rows",BackgroundTransparency=1,Active=false,ScrollingEnabled=false,ScrollingDirection=Enum.ScrollingDirection.Y,ScrollBarThickness=0,CanvasSize=d(),Position=c(p.Pad-2,p.Head),Size=d(1,-p.Pad*2+4,1,-p.Head-p.Foot),ZIndex=3},z)
local H,I=Vector2.zero,ad(p.Width,p.Head)
local J={x=0,y=0,vx=0,vy=0,toX=0,toY=0,Whole=true,join=p.Join,side=aZ}
local K={0,0,0,0}
local L
local function M()
H=w.AbsoluteSize
local N=J.side
J.toX,J.toY=af(J.toX,0,ae(0,H.X-I.X)),af(J.toY,0,ae(0,H.Y-I.Y))
local O=(p.Join+4)*y
if N==aZ or N==a9 then
J.toX=N==aZ and 0 or H.X-I.X
J.toY=af(J.toY,O,ae(O,H.Y-I.Y-O))elseif N then
J.toY=N==bg and 0 or H.Y-I.Y
J.toX=af(J.toX,O,ae(O,H.X-I.X-O))end end
function J:Step(N)
local O=al(self.toX-self.x)+al(self.toY-self.y)>.3 or al(self.vx)+al(self.vy)>6
local P=self.held and av.Grip or av.Glide
if O then
self.x,self.vx=am.Solve(self.x,self.vx,self.toX,P,1,N)
self.y,self.vy=am.Solve(self.y,self.vy,self.toY,P,1,N)else
self.x,self.y,self.vx,self.vy=self.toX,self.toY,0,0 end
local Q=self.side and p.Join or 0
if al(Q-self.join)>.3 then
self.join+=(Q-self.join)*(1-math.exp(-22*N))
O=true else
self.join=Q end
return O end
function J:Render()
local N,O,P=ag(self.x+.5),ag(self.y+.5),self.side
L=c(N,O)
x(z,"Position",L)
local Q=(K[P]or 0)/y
N,O=N/y,O/y
local R,S=H.X/y-N,H.Y/y-O
local T,U=I.X/y,I.Y/y
local V=p.Radius+1+Q
local W=P==aZ and N+V or 0
local X=P==bg and O+V or 0
local Y=P==a9 and R-T+V or 0
local Z=P==bF and S-U+V or 0
x(B,"Position",c(-W,-X))
x(B,"Size",d(1,W+Y,1,X+Z))
x(C,"Position",d(.5,(Y-W)/2,.5,(Z-X)/2))
x(C,"Size",d(1,W+Y+42,1,X+Z+42))
local _=ag(self.join+.5)
if P then
for aM,a_ in ab(D)do
a_.Place(x,P,aM==2,_,P==aZ and-N-Q or 0,P==bg and-O-Q or 0,P==a9 and R+Q or T,P==bF and S+Q or U,U)end else
for aM,a_ in ab(D)do
x(a_.Clip,"Visible",false)end end end
local function N()
M()
local O,P=w.AbsolutePosition,bo()
local Q=O.Y+by:GetGuiInset().Y
K={Q,P.X-O.X-H.X,P.Y-Q-H.Y,O.X}
J.x,J.y,J.vx,J.vy=J.toX,J.toY,0,0
J.join=J.side and p.Join or 0
J:Render()end
t={Paint=x,Count=F,Resize=function(O,P)
y=b.ScaleFor(O+16,200)
A.Scale=y
local Q,R=p.Head+P+(P>0 and p.Foot or 0),w.AbsoluteSize.Y/y-p.Join*2-8
local S=Q>R
Q=ai(Q,R)
x(G,"CanvasSize",c(0,P))
x(G,"ScrollingEnabled",S)
x(G,"Active",S)
local T,U=I,ad(O,Q)*y
if U==T then
return end
I=U
x(z,"Size",c(O,Q))
if J.side==a9 then
J.toX-=U.X-T.X elseif J.side==bF then
J.toY-=U.Y-T.Y end
N()end}
local function O(P,Q,R)
local S={Q,H.X-P-I.X,H.Y-Q-I.Y,P}
local T=aZ
for U,V in ab(S)do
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
x=aK()
N()end)
w:GetPropertyChangedSignal"AbsoluteSize":Connect(function()
if not z.Visible then
return end
local P=H
if J.side==aZ or J.side==a9 then
J.toY*=w.AbsoluteSize.Y/ae(1,P.Y)end
v()
N()end)
B.InputBegan:Connect(function(P)
if not aQ(P)then
return end
local Q,R,S=P.Position,J.x,J.y
local T=false
J.toX,J.toY,J.vx,J.vy=R,S,0,0
aV(P,function(U)
local V=U-Q
if not T and ad(V.X,V.Y).Magnitude<g.TapSlop then
return end
T,J.held=true,true
local W,X,Y=J.side,J.toX,J.toY
local Z=O(R+V.X,S+V.Y,J.side and 44 or 22)
if Z~=J.side then
if Z==nil or J.side==nil then
at(Z and"Drop"or"Lift")end
J.side,J.join=Z,0 end
J.toX,J.toY=R+V.X,S+V.Y
M()
if Z==W then
J.x,J.y=J.x+J.toX-X,J.y+J.toY-Y end
am.Wake(J)end,function(U)
J.held=false
if not T then
return end
local V=J.side
J.vx,J.vy=V~=aZ and V~=a9 and U.X or 0,V~=bg and V~=bF and U.Y or 0
local W=1/math.sqrt(av.Glide)
J.toX,J.toY=J.toX+J.vx*W,J.toY+J.vy*W
J.side=V or O(J.toX,J.toY,22)
if J.side~=V then
J.join=0 end
M()
am.Wake(J)end)end)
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
for Q,R in ab{"SetSettingsOpen","ToggleSettings","RefreshSettings","Destroy"}do
P[R]=function()end end
e.KeybindFrame,e.KeybindContainer,e.KeybindMenu=z,G,P end
bu.KeyPicker=function(w,x,y,z)
z=z or{}
local A,B=w.W,w.Host
local C,D=x.Type=="Toggle",x.Type:find"Button"~=nil
local E=D or z.Mode=="Press"
local F=z.Default
if aj(F)=="EnumItem"then
F=F.Name end
local G=w:Control({Type="KeyPicker",Value=F or"None",Mode=E and"Press"or z.Mode or"Toggle",Modes=E and{"Press"}or z.Modes or{"Always","Toggle","Hold"},Text=z.Text or x.Text or tostring(y),NoUI=z.NoUI==true,MenuVisible=not z.NoUI,SyncToggleState=z.SyncToggleState==true and not E,Blacklisted=z.Blacklisted or{},BlacklistedModifiers=z.BlacklistedModifiers or{},Whitelisted=z.Whitelisted or{},WhitelistedModifiers=z.WhitelistedModifiers or{},ChangedCallback=z.ChangedCallback,Clicked=z.Clicked,Toggled=z.SyncToggleState==true and C and x.Value},y,z,e.Options,x)
local H,I
local J,K
local L,M=false,false
local N={}
local O=aK()
local function P()
return L and o(N,"...")or o(G.Modifiers,cn(G.Value))end
local function Q(R)
G.Modifiers={}
for S,T in ab(R or{})do
if m[T]then
ak(G.Modifiers,T)end end
G.DisplayValue=o(G.Modifiers,G.Value)end
Q(z.DefaultModifiers)
local function R(S)
if not H then
return end
S=S or P()
local T=not L and G.Value~="None"and G.Mode~="Toggle"and G.Mode~="Press"and" "..tostring(G.Mode):lower()or""
O(H,"Text",(S:gsub("[<>&]",{["<"]="&lt;",[">"]="&gt;",["&"]="&amp;"}))..(T~=""and'<font transparency="0.4">'..T.."</font>"or""))
O(H,"Size",c(ae(32,aD(S..T,11,Enum.Font.GothamBold)+16),24))
I.Color,I.Transparency=L and aa.Accent or aa.Rim,L and.05 or.55
if J then
K()end end
local function S()
if not H or not B:Seen()then
return end
ac(H,h.Press,{BackgroundTransparency=.5})
au(.1,function()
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
for Y,Z in ab{"Toggle","Hold","Always"}do
if table.find(G.Modes,Z)then
ak(X,Z)end end
for Y,Z in ab(G.Modes)do
if not table.find(X,Z)then
ak(X,Z)end end
local Y=#X>1
local Z,_=236,Y and 196 or 150
local aM=a("Frame",{Name="KeyCard",Size=c(Z,0),ClipsDescendants=true})
br(aM,12,30)
local function a_(bh,bw,bx,bK)
return f(ar(aM,{FontFace=not bK and aw or nil,TextSize=bw,TextXAlignment=bK or ap.Center,Position=c(12,bh),Size=d(1,-24,0,16),ZIndex=3}),{TextColor3=bx})end
local function bh(bw,bx,bK,cj,cz)
local cA=a(bx,{Name=bw,Position=c(12,bK),Size=d(1,-24,0,cj),ZIndex=2},aM)
return cA,ba(cA,cz)end
a_(11,13,"TextPrimary",ap.Left).Text=G.Text
local bw,bx=bh("Well","TextButton",40,56,10)
bw.Text,bw.AutoButtonColor="",false
local bK=b.Grain(bw,3,198,45,328,b.ENDS,{ImageColor3="Accent"})
if bK then
bK.AnchorPoint,bK.Position=ad(.5,.5),ah(.5,.5)end
local cj=f(ar(bw,{Name="Key",TextSize=16,TextXAlignment=ap.Center,AnchorPoint=ad(.5,.5),Position=ah(.5,.5),ZIndex=4}),{BackgroundColor3="Accent"})
an(cj,9)
bw.MouseButton1Click:Connect(function()
if J then
T(not L)end end)
local cz=a_(102,11,"TextMuted")
local cA,cB=nil,{}
if Y then
local cY=bh("Modes","Frame",130,32,9)
cA=bb(cY,7,3,false,true)
cA.AnchorPoint,cA.Size=Vector2.zero,d(1/#X,-6,1,-6)
for cZ,dc in ab(X)do
local dd=f(a("TextButton",{Text=tostring(dc),BackgroundTransparency=1,TextSize=12,TextTruncate=aI.AtEnd,Position=ah((cZ-1)/#X,0),Size=ah(1/#X,1),ZIndex=4},cY),a8.Bold)
a6(dd)
cB[dc]=dd
dd.MouseButton1Click:Connect(function()
G._mode(dc)end)end end
local cY=a_(Y and 168 or 122,11,"TextMuted")
J=aM
function K()
local cZ=L and#N==0 and"Press a key"or P()
O(cj,"Text",cZ)
cj.TextColor3=L and aa.TextPrimary or aJ()
cj.BackgroundTransparency=L and 1 or 0
O(cj,"Size",c(af(aD(cZ,16,Enum.Font.GothamBold)+22,38,Z-40),36))
bx.Color,bx.Transparency=L and aa.Accent or bT(),L and.1 or.78
if bK then
bK.ImageTransparency=L and b.Faint(.1)or.75 end
cz.Text=if not L then(e.IsMobile and"Tap"or"Click").." the key to change it"elseif e.IsMobile then"Needs a keyboard"else"Esc cancels, Backspace clears it"
local dc=table.find(X,G.Mode)
if cA then
local dd=d(((dc or 1)-1)/#X,3,0,3)
if cA.Visible and cA.Parent.AbsoluteSize.Y>0 and dc then
ac(cA,h.Move,{Position=dd})else
cA.Position=dd end
cA.Visible=dc~=nil end
for dd,de in pairs(cB)do
de.TextColor3=dd==G.Mode and aa.TextPrimary or aa.TextMuted end
cY.Text=U[G.Mode]or cA and""or tostring(G.Mode)end
T(W)
A:PlacePopup(aM,H,8,_,true)
local cZ=h.Pour(A,aM,H,Z,_)
A:OpenPopup(cZ.Shell,function()
J=nil
T(false)
cZ.Close()end)end
local function W()
H=f(a("TextButton",{Name="Keycap",RichText=true,BackgroundTransparency=.84,TextSize=11,Visible=not(e.IsMobile and(C or D)),LayoutOrder=500,ZIndex=4},x:_strip()),{BackgroundColor3="LensTint",TextColor3="TextPrimary",FontFace=a8.Bold.FontFace})
a6(H)
an(H,7)
I=f(a("UIStroke",{ApplyStrokeMode=Enum.ApplyStrokeMode.Border,Transparency=.55},H),{Color="Rim"})
aq.Bind(H,function()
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
if aj(Z)~="function"then
return end
X+=1
e:SafeCallback(function()
local aM,a_=pcall(Z,_)
X-=1
if X==0 and G.Mode=="Press"then
G.Toggled=false
e:UpdateKeybindFrame()end
if not aM then
error(a_,0)end end)end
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
function G._mode(_)
G._ended()
if _ and table.find(G.Modes,_)then
G.Mode=_ end
if G.Mode=="Hold"and G.Toggled and not G.SyncToggleState then
Z(false)end
R()
if e._changed then
e._changed()end
e:UpdateKeybindFrame()end
function G:SetValue(_)
local aM,a_,bh=_,nil,nil
if aj(_)=="table"then
aM,a_,bh=_[1],_[2],_[3]end
if aj(aM)=="EnumItem"then
aM=aM.Name end
G.Value=tostring(aM or"None")
Q(bh or G.Modifiers)
G._mode(a_)
G:RunChanged()end
function G:RunChanged()
local _={}
for aM,a_ in ab(G.Modifiers)do
_[aM]=Enum.KeyCode[m[a_]]end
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
for _,aM in ab(G.Modifiers)do
if not aN:IsKeyDown(Enum.KeyCode[m[aM]])then
return false end end
return true end
local function _(aM,a_,bh)
return(#a_==0 or table.find(a_,aM)~=nil)and not table.find(bh,aM)end
local function aM(a_)
local bh=N
T(false)
G:SetValue{a_,G.Mode,bh}end
function G._began(a_,bh)
if L then
if a_=="MB1"then
local bw,bx,bK=bh.Position,J.AbsolutePosition,J.AbsoluteSize
if bw.X<bx.X or bw.Y<bx.Y or bw.X>bx.X+bK.X or bw.Y>bx.Y+bK.Y then
A:ClosePopup()end elseif a_=="Escape"then
A:ClosePopup()elseif a_=="Backspace"then
N={}
aM"None"else
local bw=n(a_)
if bw and not table.find(N,bw)and _(bw,G.WhitelistedModifiers,G.BlacklistedModifiers)then
ak(N,bw)
R()elseif not bw and _(a_,G.Whitelisted,G.Blacklisted)then
aM(a_)end end
return end
if A.Listening or aN:GetFocusedTextBox()or not G._held()or G.SyncToggleState and C and x.Disabled then
return end
if G.Mode=="Toggle"then
Z(not G:GetState())elseif G.Mode=="Hold"then
M=true
Z(true)elseif G.Mode=="Press"then
Z(true)end end
function G._ended(a_)
local bh=a_ and n(a_)
if L and bh and bh==N[#N]then
table.remove(N)
if _(a_,G.Whitelisted,G.Blacklisted)then
return aM(a_)end
R()elseif L and not a_ then
N={}
R()end
if not M then
return end
M=false
Z(false)end
function G._listening()
return L end
if not j then
j=true
e:GiveSignal(aN.InputBegan:Connect(function(a_)
local bh=l(a_)
if not bh then
return end
for bw,bx in ab(table.clone(i))do
if bx.Value==bh or bx._listening()then
task.spawn(bx._began,bh,a_)end end end))
e:GiveSignal(aN.InputEnded:Connect(function(a_)
local bh=l(a_)
if not bh then
return end
for bw,bx in ab(table.clone(i))do
if bx.Value==bh or bx._listening()or table.find(bx.Modifiers,n(bh)or"")then
task.spawn(bx._ended,bh)end end end))
e:GiveSignal(aN.WindowFocusReleased:Connect(function()
for a_,bh in ab(table.clone(i))do
task.spawn(bh._ended)end end))end
function G._gone()
G._ended()
if J then
A:ClosePopup()end
aG(i,G)
e:UpdateKeybindFrame()end
w:Mount(W,G)
if G.SyncToggleState then
x._synced=true end
ak(i,G)
e:UpdateKeybindFrame()
return G end end
local cz
do
local i=232
local j=i-24
local k=143
local l=16
local m=13
function cz()
local n={}
for o=0,6 do
ak(n,aO(o/6,Color3.fromHSV(o/6,1,1)))end
return aP(n)end
local function n(o)
local p=ce(o,14,4,6)
p.Size,p.Position=c(8,14),ah(0,.5)
return p end
local function o(p,q,r,s,t)
local u=a("UIScale",{Scale=1},q)
co(p,function(v,w)
ac(u,h.Enter,{Scale=1.2})
return r()end,s,function()
ac(u,h.Leave,{Scale=1})end,t)end
bu.ColorPicker=function(p,q,r,s)
s=s or{}
local t=p.W
local u=p:Control({Type="ColorPicker",Value=s.Default or as(1,1,1),Transparency=s.Transparency or 0,Title=s.Title or q.Text or tostring(r)},r,s,e.Options,q)
local v=s.Transparency~=nil
function u:SetHSVFromRGB(w)
self.Hue,self.Sat,self.Vib=w:ToHSV()end
u:SetHSVFromRGB(u.Value)
local w,x,y
p:Mount(function()
w=a("TextButton",{Name="ColorOrb",BackgroundTransparency=1,Size=c(22,22),LayoutOrder=600,ZIndex=4},q:_strip())
x=a("Frame",{AnchorPoint=ad(.5,.5),Position=ah(.5,.5),Size=c(20,20),BackgroundColor3=u.Value,ZIndex=4},w)
an(x,6)
f(a("UIStroke",{Thickness=1.5,Transparency=.35},x),{Color="Rim"})
a("UIGradient",{Rotation=90,Color=aP(as(1,1,1),Color3.fromRGB(214,214,222))},x)
local z=a("UIScale",{Scale=1},x)
w.MouseEnter:Connect(function()
ac(z,h.Enter,{Scale=1.12})end)
w.MouseLeave:Connect(function()
ac(z,h.Leave,{Scale=1})end)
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
z.AlphaGradient.Color=aP(u.Value)end
if not z.Hex:IsFocused()then
z.Hex.Text="#"..u.Value:ToHex():upper()end end
function u:Display()
u.Value=Color3.fromHSV(u.Hue,u.Sat,u.Vib)
A()end
function u:Update()
u:Display()
bv(u)end
function y()
p.Host:Build()
t:ClosePopup()
local B=12+18+8+k+12+l+(v and l+8 or 0)+12+30+12
local C=a("Frame",{Name="ColorPanel",Size=c(i,0),ClipsDescendants=true},nil)
br(C,12,30)
t:PlacePopup(C,w,8,B)
f(ar(C,{Text=u.Title,TextSize=13,Position=c(12,10),Size=d(1,-42,0,18),ZIndex=2}),{TextColor3="TextPrimary"})
c7(C,t)
local D=38
local E=a("Frame",{Position=c(12,D),Size=c(j,k),ZIndex=2},C)
an(E,8)
local F=a("Frame",{Size=ah(1,1),BackgroundColor3=as(1,1,1),ZIndex=3},E)
an(F,8)
a("UIGradient",{Transparency=NumberSequence.new(0,1)},F)
local G=a("Frame",{Size=ah(1,1),BackgroundColor3=as(0,0,0),ZIndex=4},E)
an(G,8)
a("UIGradient",{Rotation=90,Transparency=NumberSequence.new(1,0)},G)
b.Cells(E,16,11,5,8)
local H=ce(E,m*2,9,6)
an(a("Frame",{Name="Color",Position=c(3,3),Size=d(1,-6,1,-6),ZIndex=6},H),6)
D+=k+12
local I=a("Frame",{Position=c(12,D),Size=c(j,l),BackgroundColor3=as(1,1,1),ZIndex=2},C)
an(I,7)
a("UIGradient",{Color=cz()},I)
b.Cells(I,26,2,3,7)
local J=n(I)
D+=l+8
local K,L
if v then
local M=a("Frame",{Position=c(12,D),Size=c(j,l),ZIndex=2},C)
ba(M,7)
local N=a("Frame",{Size=ah(1,1),BackgroundColor3=as(1,1,1),ZIndex=3},M)
an(N,7)
L=a("UIGradient",{Color=aP(u.Value),Transparency=NumberSequence.new(0,1)},N)
b.Cells(N,26,2,4,7)
K=n(M)
o(M,K,function()
return u.Transparency end,function(O)
u.Transparency=O
u:Update()end,7)
D+=l+8 end
D+=4
local M=a("Frame",{Position=c(12,D),Size=c(30,30),BackgroundColor3=u.Value,ZIndex=2},C)
an(M,8)
f(a("UIStroke",{Transparency=.4},M),{Color="Rim"})
local N=a("Frame",{Position=c(50,D),Size=c(j-38,30),ZIndex=2},C)
ba(N,8)
local O=f(a("TextBox",{BackgroundTransparency=1,Position=c(10,0),Size=d(1,-20,1,0),FontFace=b4,TextSize=13,TextXAlignment=ap.Left,ClearTextOnFocus=false,ZIndex=3},N),{TextColor3="TextPrimary"})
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
local P=h.Pour(t,C,w,i,B,true)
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
if aj(C)=="Color3"then
return u:SetValueRGB(C,D)end
u.Hue,u.Sat,u.Vib=C[1],C[2],C[3]
B(D)end
function u._gone()
if z then
t:ClosePopup()end end
return u end end
local a_,bK,bh,bw
do
local i=a2*bc+26
local j=4
local k=1.2
local l={success={"check","Accent","Success"},warning={"triangle-alert","Warning","Warning"},error={"circle-x","Danger","Error"},info={"info","Accent"}}
bh,bw={},{}
local function m()
if a_ and a_.Parent then
return a_ end
local n=e.ScreenGui
if not n then
if bK and bK.Parent then
n=bK else
n=a("ScreenGui",{Name="FishyUINotifications",ResetOnSpawn=false,IgnoreGuiInset=true,DisplayOrder=1001},nil)
bQ(n)
bK=n end end
a_=a("Frame",{Name="Notifications",BackgroundTransparency=1,ZIndex=300},n)
a("UIListLayout",{Padding=ao(0,8),SortOrder=Enum.SortOrder.LayoutOrder},a_)
a("UIScale",{},a_)
return a_ end
local function n()
local o=e.IsMobile and e.Window and e.Window._W
if not(o and o.Shape=="side"and o.Holder.Visible and not o.Customizing)then
return nil end
local p,q=o.Holder.AbsolutePosition.X+o.Holder.AbsoluteSize.X,o.Holder.AbsolutePosition.Y-e.ScreenGui.AbsolutePosition.Y
return p>i*b.ScaleFor(i+32,200)+120 and p<e.ScreenGui.AbsolutePosition.X+a1().X+40 and q<a1().Y/2 and o or nil end
local function o()
local p=e.IsMobile and e.Window and e.Window._W
if not(p and p.Holder.Visible)then
return j end
return p.Shape=="side"and not p.Customizing and 1 or 2 end
local function p(q)
local r=b.ScaleFor(i+32,200)
q.UIScale.Scale=r
local s=n()
if s then
local t=s.Holder.AbsolutePosition-e.ScreenGui.AbsolutePosition
q.AnchorPoint,q.Size=ad(1,0),d(0,i,1/r,-8)
q.Position=c(t.X+s.Holder.AbsoluteSize.X-g.HeaderReserve*s.Scale.Scale-4,t.Y+5*r)
q.UIListLayout.VerticalAlignment=Enum.VerticalAlignment.Top
return.5,true end
local t=tostring(e.NotifySide):lower()
local u=if e.IsMobile then.5 elseif t:find"left"then 0 else 1
local v=not e.IsMobile and not t:find"top"
local w=e.Window and e.Window._W
local x=r*if v and w and w.PillBeside(u==0 and aZ or a9,330)then 60 else 16
q.AnchorPoint=ad(u,v and 1 or 0)
q.Size=d(0,i,1/r,v and-32 or-(by:GetGuiInset().Y/r+20))
q.Position=d(u,x*(1-2*u),v and 1 or 0,v and-16*r or by:GetGuiInset().Y+4*r)
q.UIListLayout.VerticalAlignment=v and Enum.VerticalAlignment.Bottom or Enum.VerticalAlignment.Top
return u end
local function q()
local r
for s,t in ab(bh)do
if not t._steps then
r=r or t
if t._lifetime<=60 then
r=t
break end end end
if r and r._hurry then
r._hurry()end end
local function r()
while bw[1]do
local s=0
for t,u in ab(bh)do
if not u._steps then
s+=1 end end
if s>0 and#bh>=o()then
return q()end
table.remove(bw,1)()end end
local s=0
local function t(u,v)
local w=u
local x=m()
local y,z=p(x)
local A=y==.5 and c(0,-160)or c((y*2-1)*(i+40),0)
local B=l[tostring(u.Type):lower()]
local C=if B and B[2]~="Accent"then aa[B[2]]else bp()
if u.IconColor then
C=e.Scheme[u.IconColor]or u.IconColor end
s+=1
local D=a("Frame",{Name="Toast",BackgroundTransparency=1,Size=d(1,0,0,0),LayoutOrder=s},x)
local E=a("TextButton",{Size=d(1,0,0,0),AutomaticSize=az.Y,Position=A,BackgroundColor3=as(1,1,1),ZIndex=2},D)
an(E,14)
a("UIGradient",{Rotation=90,Color=cd()},E)
a("UIStroke",{ApplyStrokeMode=Enum.ApplyStrokeMode.Border,Color=aa.Rim,Transparency=bq()},E)
bS(E,14,.8,3)
local F=aF(E,u.BigIcon or u.Icon,nil,19,5)or aF(E,B and B[1],not B and tostring((u.Title or"")~=""and u.Title or u.Description)or nil,19,5)or aF(E,"bell",nil,19,5)
if F then
local G=a("Frame",{Name="Plate",Position=c(13,z and 6 or 13),Size=c(z and 28 or 36,z and 28 or 36),BackgroundColor3=C,BackgroundTransparency=.82,ZIndex=4},E)
an(G,z and 8 or 10)
F.Position,F.ImageColor3,F.Parent=ah(.5,.5),C,G end
local G=a("Frame",{Name="Body",BackgroundTransparency=1,Size=d(1,0,0,z and 44 or 67),AutomaticSize=az.Y,ZIndex=3},E)
a("UIPadding",{PaddingLeft=ao(0,if not F then 13 elseif z then 50 else 59),PaddingRight=ao(0,13),PaddingTop=ao(0,z and 6 or 15),PaddingBottom=ao(0,z and 10 or 20)},G)
a("UIListLayout",{Padding=ao(0,1),SortOrder=Enum.SortOrder.LayoutOrder,VerticalAlignment=Enum.VerticalAlignment.Center},G)
local H,I
local function J()
local K,L=u.Title and u.Title~="",u.Description and u.Description~=""
if K then
H=H or ar(G,{TextSize=z and 13 or 14,Size=d(1,0,0,z and 15 or 18),TextColor3=u.TitleColor or aa.TextPrimary,LayoutOrder=1,ZIndex=3})
H.Text=tostring(u.Title)end
if L then
I=I or ar(G,{FontFace=aw,TextSize=z and 12 or 13,RichText=true,TextColor3=u.DescriptionColor or aa.TextSecondary,TextWrapped=true,TextTruncate=aI.None,TextYAlignment=Enum.TextYAlignment.Top,Size=d(1,0,0,0),AutomaticSize=az.Y,LayoutOrder=2,ZIndex=3})
I.Text=tostring(u.Description)end
if H then
H.Visible=K end
if I then
I.Visible=L end end
J()
local K,L=cW(E,C,4)
K.AnchorPoint,K.Position=ad(0,1),d(0,13,1,z and-4 or-9)
local M=false
local N,O=os.clock(),false
local P,Q,R=a2,af(v/a2,0,86400),nil
local S,T=tonumber(u.Steps),nil
local U=S or v==math.huge
if v<math.huge then
ak(bh,w)elseif not S then
K.Visible=false end
w._lifetime,w._steps=v,S
local function V()
if not M and x.Parent then
ac(D,h.Move,{Size=d(1,0,0,E.AbsoluteSize.Y/x.UIScale.Scale)})end end
w._changed=function()
if M then
return end
J()
task.defer(V)
if S then
local W=if S>0 then af((tonumber(u.Step)or 0)/S,0,1)else 1
L(ag(a2*W+.5))
if W==1 and v<math.huge and not w._done then
w._done=true
R=au(ai(v,4),function()
w:Destroy"timer"end)end end end
function w._close()
M=true
local W=table.find(bh,w)
if W then
table.remove(bh,W)end
if R then
pcall(task.cancel,R)end
ac(E,h.Leave,{Position=A})
au(h.Exit.Time,function()
ac(D,h.Move,{Size=d(1,0,0,0)})
au(h.Move.Time,function()
D:Destroy()end)
r()end)end
task.defer(function()
if M then
return end
at(B and B[3]or"Notify")
V()
T=ac(E,h.Move,{Position=d()})
local function W()
if U or e.Unloaded then
return end
R=au(Q,function()
P-=1
L(ae(0,P))
if P<=0 then
R=nil
w:Destroy"timer"else
W()end end)end
if S then
w._changed()elseif not O then
W()end
E.MouseEnter:Connect(function()
O=true
if R and not S then
pcall(task.cancel,R)end end)
E.MouseLeave:Connect(function()
if O and not M then
W()end
O=false end)
w._hurry=function()
if M or O or U then
return end
if R then
pcall(task.cancel,R)end
Q=ai(Q,ae(.05,k-(os.clock()-N))/P)
W()end
if#bw>0 then
q()end end)
E.InputBegan:Connect(function(W)
if not aQ(W)or M then
return end
local X,Y=W.Position,ad(math.sign(A.X.Offset),math.sign(A.Y.Offset))
local Z,_=0,false
aV(W,function(aM)
if M then
return end
local bx=(aM-X)/x.UIScale.Scale
_=_ or ad(bx.X,bx.Y).Magnitude>g.TapSlop
if not _ then
return end
Z=bx.X*Y.X+bx.Y*Y.Y
if Z<0 then
Z=Z/(1-Z/24)end
if T then
T:Cancel()end
E.Position=c(ag(Z*Y.X+.5),ag(Z*Y.Y+.5))end,function(aM,bx)
if M or bx and not _ then
return end
if not _ or not bx and(Z>90 or Z>8 and aM:Dot(Y)>500)then
return w:Destroy"user"end
T=ac(E,h.Move,{Position=d()})end)end)end
function e:Notify(u,v,w,x)
if aj(u)~="table"then
u={Title="",Description=tostring(u),Time=v,SoundId=w,Volume=x}end
local y=table.clone(u)
u=y
local z,A=aj(u.Time)=="Instance"and u.Time,nil
local B=if z or u.Persist then math.huge else tonumber(u.Time or v)or 4
self:Log(u.Title~=nil and u.Title~=""and u.Title or u.Description)
y.Destroyed=false
local function C(D,E)
if D then
u[D]=E end
if y._changed then
y._changed()end end
function y:ChangeTitle(D)
C("Title",D)end
function y:ChangeDescription(D)
C("Description",D)end
function y:ChangeStep(D)
C("Step",D)end
function y:Resize()
C()end
local function D()
t(u,B)end
function y:Destroy(E)
if y.Destroyed then
return end
y.Destroyed=true
if A then
A:Disconnect()
aG(e.Signals,A)end
if y._close then
y._close()else
aG(bw,D)end
e:SafeCallback(u.Callback,E or"script",y)end
if z then
A=self:GiveSignal(z.Destroying:Connect(function()
y:Destroy"timer"end))end
if u.SoundId and self.SoundEnabled then
a("Sound",{SoundId=cb(u.SoundId),Volume=tonumber(u.Volume)or 3,PlayOnRemove=true},cv):Destroy()end
ak(bw,D)
r()
return y end
function e:SetNotifySide(u)
self.NotifySide=u
if a_ and a_.Parent then
p(a_)end end end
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
local m=a("Frame",{Name="Field",Size=ah(1,1),ZIndex=2},k)
ba(m,9)
return a(l,{BackgroundTransparency=1,Position=c(6,6),Size=d(1,-12,1,-12),ZIndex=3},m),m end
function b.Setters(k,l,m)
for n,o in ab(l)do
k["Set"..o]=function(p,q)
k[o]=q
m(o)end end end
local k=as(1,1,1)
function ay:AddImage(l,m)
local n=aY({Type="Image",Color=k,ScaleType=Enum.ScaleType.Fit,Transparency=0,BackgroundTransparency=0,Height=200},m)
local o,p,q
local function r()
if not o then
return end
o.Image,o.ScaleType,o.ImageTransparency=p or"",n.ScaleType,n.Transparency
o.ImageRectOffset,o.ImageRectSize=n.RectOffset,n.RectSize
f(o,{ImageColor3=function()
return q and n.Color==k and aa.TextPrimary or n.Color end})end
local function s(t,u,v)
local w=b0(t)or{}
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
function ay:AddVideo(m,n)
local o=aY({Type="Video",Video="",Looped=false,Volume=1,Playing=false,Height=200},n)
local p
local function q(r)
if p then
p[r]=r=="Video"and cb(o.Video)or o[r]end end
b.Setters(o,l,q)
function o:Play()
o:SetPlaying(true)end
function o:Pause()
o:SetPlaying(false)end
return i(self,m,o,function(r)
p=j(r,"VideoFrame")
o.VideoFrame=p
for s,t in ab(l)do
q(t)end end)end
function ay:AddUIPassthrough(m,n)
local o,p=aY({Type="UIPassthrough",Height=24},n),a("Folder",{})
o.Instance.Parent=p
function o:SetInstance(q)
if o.Instance.Parent then
o.Instance.Parent=nil end
o.Instance,q.Parent=q,p end
return i(self,m,o,function(q)
p,o.Instance.Parent=q,q end,"Instance")end
local function m(n)
local o=n.Archivable
n.Archivable=true
local p=n:Clone()
n.Archivable=o
return p end
function ay:AddViewport(n,o)
local p=aY({Type="Viewport",Interactive=false,AutoFocus=true,Clone=true,Height=200},o)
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
local z=ae(y.X,y.Y,y.Z)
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
if p.Interactive and aN:GetLastInputType()~=aH.Touch then
v(true)end end)
q.MouseLeave:Connect(function()
v(false)end)
q.InputBegan:Connect(function(y)
if not p.Interactive or not aQ(y)and y.UserInputType~=aH.MouseButton2 then
return end
local z,A=y.Position,y.UserInputType==aH.Touch
if A then
v(true)end
aV(y,function(B)
if not x then
u((z.X-B.X)*.01,(z.Y-B.Y)*.01)end
z=B end,function()
if A then
v(false)end end)end)
q.InputChanged:Connect(function(y)
if p.Interactive and y.UserInputType==aH.MouseWheel then
p:Zoom(y.Position.Z*p:GetDistance()*.12)end end)
q.TouchPinch:Connect(function(y,z,A,B)
local C=p:GetDistance()
x=p.Interactive and B==Enum.UserInputState.Change and(x or C)
if x then
p:Zoom(C-x/ae(z,.05))end end)
return function()
v(false)end end,"Object")end end
local cj,cA,aM=420,16,14
local bx=24
local cB
do
local i,j=as(1,1,1),as()
local k,l,m=.88,.85,(bx-1)/bx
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
return m+.5/bx,1-s end
local t=if s>.97 then(1-(1-r)/k)/2 else.5+(1-s)/l/2
return q*m,af(t,0,1)end
local p=12
local function q(r,s,t)
local u,v=p/r.Size.X.Offset,p/r.Size.Y.Offset
return ah(af(s,u,1-u),af(t,v,1-v))end
function cB(r,s,t,u,v,w,x,y,z)
local A=u/bx
local B=a("Frame",{Name="ColorField",Position=c(s,t),Size=c(u,ag(A*v+.5)),BackgroundColor3=i,ZIndex=w},r)
a("UIGradient",{Color=cz()},B)
local function C(D,E,F,G,H,I,J)
local K=a("Frame",{Name=D,BackgroundColor3=E,Position=F,Size=G,ZIndex=H},B)
a("UIGradient",{Rotation=90,Transparency=I,Color=J},K)
return K end
C("Tint",i,d(),ah(1,.5),w+1,NumberSequence.new(1-k,1),cl)
C("Shade",j,ah(0,.5),ah(1,.5),w+1,NumberSequence.new(1,1-l),cl)
C("Greys",i,ah(m,0),ah(1-m,1),w+2,NumberSequence.new(0),aP(i,j))
b.Cells(B,bx,v,w+3)
B.Active=true
co(B,function(D,E)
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
for w,x in ab(u:GetChildren())do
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
local A=b7().Keypoints
return z(A[1].Value,A[#A].Value)elseif x=="Popups"then
return z(aa.PaneTop,aa.PaneBottom)elseif x=="Accent"or x=="Toggles"or x=="Sliders"then
local A=a7().Keypoints
return z(A[1].Value,A[#A].Value)end
return y(aa[({Sidebar="Deep",Cards="Deep",Buttons="LensTint",Fields="Field",Tabs="LensTint",Titles="TextPrimary",Text="TextSecondary",Small="TextMuted",Icons="Glyph",Knobs="Knob",Borders="Rim",Edge="EdgeMid",Shadow="Shadow"})[x]])end
local x={[0]="Right",[45]="Down right",[90]="Down",[135]="Down left",[180]="Left",[225]="Up left",[270]="Up",[315]="Up right"}
local y={{Name="Paint",Icon="palette"},{Name="Glass",Icon="sparkles"},{Name="Shape",Icon="hexagon"},{Name="Fonts"},{Name="Looks",Icon="user"}}
local function z()
local A,B,C=aa.Accent,b.Luminance(aa.TextPrimary)>.4,b7().Keypoints
local D=C[B and 1 or#C].Value:Lerp(B and i or j,aa.WindowClear)
for E=1,20 do
if b.Contrast(A,D)>=4 then
break end
A=A:Lerp(aa.TextPrimary,.12)end
return A end
function b.Hairline(A)
return f(a("UIStroke",{Transparency=.72,ApplyStrokeMode=Enum.ApplyStrokeMode.Border},A),{Color="Glyph"})end
function b.RingColor(A)
return b.Luminance(A)>.8 and Color3.fromRGB(52,52,60)or i end
local function A(B,C,D,E,F)
local G=aF(B,C,nil,D,E)
if G then
G.ScaleType=Enum.ScaleType.Stretch end
return G and f(G,{ImageColor3=F})end
function aU.Customize(B)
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
if e.ThemeMorph then
e.ThemeMorph:Disconnect()
e.ThemeMorph=nil end
local _,cY=b.Resolve(b.Current)
b.Painted=cY
for cZ,dc in pairs(_)do
aa[cZ]=dc end
bn(true,false,Z)
if N then
N()end end
local Z
local function _()
if P then
return end
P=bi.Heartbeat:Connect(function()
P:Disconnect()
P=nil
if T then
return end
Z=Z or cK(F)
Y(Z())end)end
local function cY(cZ)
if cZ and cZ==R and Q then
return end
R=cZ
ak(L,b.Copy(b.Current))
if#L>40 then
table.remove(L,1)end end
local function cZ()
if P then
P:Disconnect()
P=nil end
if cf()then
aq.Apply()end
Z=nil
Y()
local dc=L[#L]
if dc and b.Encode(dc)==b.Encode(b.Current)then
table.remove(L)
R=nil
return end
b.Current.mine,b.Current.name=true,nil
e.Theme=b.DEFAULT_NAME
bC()
e:UpdateKeybindFrame()
Q={}
local dd=Q
au(.5,function()
if Q~=dd then
return end
Q=nil
b.Save()end)end
local function dc(dd)
R=nil
e:_showLook(dd,.3)
if N then
N(true)end
b.Save()end
local dd=a("Frame",{Name="Customize",AnchorPoint=ad(.5,.5),BackgroundTransparency=1,ZIndex=1},C)
local de=a("UIScale",{Scale=1},dd)
bD(dd,22,"ShadowTransparency",0)
local df=a("Frame",{Name="Body",Size=ah(1,1),Active=true,ClipsDescendants=true,ZIndex=1},dd)
local dg=cp(df,e.CornerRadius,50,true)
local dh=a("Frame",{Name="Sheen",Size=d(1,0,.55,0),BackgroundColor3=i,ZIndex=2},df)
local di=an(dh,e.CornerRadius)
f(a("UIGradient",{Rotation=90},dh),{Transparency=cE})
local dj=setmetatable({Scale=de,Holder=dd,PinControl=false,Found=false},{__index=B})
function dj:ShowTooltip()end
function dj:HideTooltip()end
local function dk(dl,dm,dn,dp,dq,dr,ds,dt)
dt=dt or{}
return f(ar(dl,{Text=dm,TextSize=dn,FontFace=dt.Bold and bj or aw,TextXAlignment=dt.Align or ap.Left,Position=c(dp,dq),Size=c(dr,dt.Height or 18),ZIndex=dt.Z or 8},true),{TextColor3=ds})end
local function dl(dm,dn,dp,dq,dr,ds,dt,du,dv)
dv=dv or{}
local dw=dv.Medium and"Medium"or"Bold"
local dx=f(a("TextButton",{Name="Link",Text=dn,TextSize=dp,BackgroundTransparency=1,TextXAlignment=dv.Align or ap.Left,TextTransparency=.08,Position=c(dq,dr),Size=c(ds,dv.Height or 28),ZIndex=9},dm),{TextColor3=dt,FontFace=function()
return aA[dw]end})
dx.MouseEnter:Connect(function()
ac(dx,h.Hover,{TextTransparency=0})end)
dx.MouseLeave:Connect(function()
ac(dx,h.Leave,{TextTransparency=.08})end)
dx.MouseButton1Click:Connect(function()
at"Press"
du()end)
return dx end
local function dm(dn,dp,dq,dr,ds,dt,du)
local dv=f(a("TextButton",{Name=dp,Position=c(dq,dr),Size=c(ds,dt),ZIndex=8},dn),{BackgroundColor3=function()
return b.Button.Color{}end,BackgroundTransparency=function()
return b.Button.Clear{}end})
aq.Corner(dv,10,"ButtonCorner",9)
f(a("UIGradient",{},dv),a4("Buttons",90))
local dw=f(aq.Border(dv,b.Button.Rim{}),{Color="Rim"})
dv.MouseEnter:Connect(function()
ac(dv,h.Hover,{BackgroundTransparency=b.Button.Clear{}-.08})
ac(dw,h.Hover,{Transparency=.5})
at"Hover"end)
dv.MouseLeave:Connect(function()
ac(dv,h.Leave,{BackgroundTransparency=b.Button.Clear{}})
ac(dw,h.Leave,{Transparency=b.Button.Rim{}})end)
dv.MouseButton1Click:Connect(function()
at"Press"
du()end)
return dv end
local function dn(dp,dq,dr)
local ds=a("Frame",{Name="Card",Position=c(aM,dq),Size=c(X.width-aM*2,dr),ZIndex=3},dp)
bG(ds,g.CardRadius)
return ds end
local function dp(dq,dr,ds,dt)
ds,dt=ds or 14,dt or 12
local du=f(a("Frame",{Name="Mark",AnchorPoint=ad(0,.5),Position=c(ds,dt+11),Size=c(4,13),ZIndex=8},dq),{BackgroundColor3="Accent"})
an(du,2)
return dk(dq,dr,15,ds+12,dt,150,"TextPrimary",{Bold=true,Height=22})end
local dq=a("Frame",{Name="Head",BackgroundTransparency=1,Size=d(1,0,0,0),ZIndex=5},df)
local dr=a("Frame",{Name="Foot",BackgroundTransparency=1,AnchorPoint=ad(0,1),Position=ah(0,1),Size=d(1,0,0,56),ZIndex=5},df)
local ds=a("TextButton",{Name="PaintCover",BackgroundTransparency=1,Size=ah(1,1),Visible=false,ZIndex=4},B.Overlay)
local dt=a("Frame",{Name="PaintRing",BackgroundTransparency=1,Visible=false,ZIndex=6},B.Overlay)
local du=an(dt,12)
local dv=f(a("UIStroke",{Thickness=2,Transparency=1},dt),{Color="TextPrimary"})
local dw,dx=false,0
local function dy()
dw=false
dx+=1
local dz=dx
ac(dv,h.Exit,{Transparency=1})
au(h.Exit.Time,function()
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
dC=ai(dH-dF,dI-dG)>60*E.Scale and 2 or 5
dD,dE=B:ToLocal(ad(dF,dG)),ad(dH-dF,dI-dG)/E.Scale end
local dF={Position=c(dD.X-dC,dD.Y-dC),Size=c(dE.X+dC*2,dE.Y+dC*2)}
local dG=dA:FindFirstChildOfClass"UICorner"
du.CornerRadius=ao(0,(dB and e.CornerRadius or dG and dG.CornerRadius.Offset or 6)+dC)
if dw then
return ac(dt,h.Move,dF)end
dw=true
dx+=1
dt.Position,dt.Size,dt.Visible=dF.Position,dF.Size,true
ac(dv,h.Hover,{Transparency=0})end
local function dA(dB)
if dB=="Window"or dB=="Edge"or dB=="Shadow"or dB=="Borders"then
return D end
local dC,dD
t(B.Main,function(dE,dF)
if dF~=dB or ai(dE.AbsoluteSize.X,dE.AbsoluteSize.Y)<3*E.Scale then
return end
local dG,dH,dI,dJ=v(dE,B.Main)
local dK=ae(0,dI-dG)*ae(0,dJ-dH)
if dK>0 and(not dC or dK>dD)then
dC,dD=dE,dK end end)
return dC end
local dB={}
local function dC(dD,dE,dF,dG,dH,dI,dJ,dK)
local dL=a("Frame",{Name="Segments",Position=c(dE,dF),Size=c(dG,dH),ZIndex=4},dD)
ba(dL,8)
local dM=(dG-6)/#dI
local dN=a("Frame",{Name="Choice",BackgroundTransparency=1,Position=c(3,3),Size=c(dM,dH-6),ZIndex=5},dL)
bb(dN,6,5,false,true)
local dO,dP={},1
for dQ,dR in ab(dI)do
local dS=a("TextButton",{Name="Segment",BackgroundTransparency=1,Position=c(3+(dQ-1)*dM,0),Size=d(0,dM,1,0),ZIndex=8},dL)
dO[dQ]=dk(dS,dR,12,0,0,dM,function()
return dP==dQ and aa.TextPrimary or aa.TextMuted end,{Align=ap.Center,Height=dH})
if dJ then
f(dO[dQ],{FontFace=function()
return dJ(dQ)end})end
dS.MouseButton1Click:Connect(function()
at"Tab"
dK(dQ)end)end
return dL,function(dQ,dR)
dN.Visible=dQ~=nil
dP=dQ
for dS,dT in ab(dO)do
dT.TextColor3=dP==dS and aa.TextPrimary or aa.TextMuted end
if not dQ then
return end
local dS={Position=c(3+(dQ-1)*dM,3)}
if dR then
dN.Position=dS.Position else
ac(dN,h.Move,dS)end end end
dB[1]=function(dD,dE)
local dF=X.width-aM*2
local dG=dF-28
local dH=dE<330
local dI=dH and 34 or 42
local dJ=dI+(dH and 30 or 38)
local dK=dG/bx
local dL,dM,dN=dH and 42 or 46,dH and 8 or 12,dH and 28 or 36
local dO=dL+dM+dN+(dH and 28 or 36)
local dP=af(ag((dE-dJ-8-dO)/dK),4,14)
local dQ=dn(dD,0,ag(dO+dP*dK+.5))
dQ.Active=true
local dR=dp(dQ,"")
local dS={}
local dT=1
local dU=b.PartNamed[H]
local dV=aK()
local function dW()
local dX=b.Current.paint[dU.Key]
return dX and dX.stops or w(dU.Key),dX end
local function dX()
local dY,dZ=dW()
if not dZ then
dZ={stops=dY,angle=dU.Key=="Window"and 90 or(dU.Key=="Accent"or dU.Key=="Toggles"or dU.Key=="Sliders")and 0 or 90}
b.Current.paint[dU.Key]=dZ end
dT=ai(dT,#dZ.stops)
return dZ.stops,dZ end
local function dY(dZ)
local d_=#dW()
if dZ==(d_>1)then
return end
cY()
local d0,d1=dX()
if dZ then
local d2=d1.stops[1].color
local d3,d4,d5=d2:ToHSV()
d1.stops=dS[dU.Key]or{{color=d2,position=0},{color=d4<.06 and d2:Lerp(d5>.5 and j or i,.4)or Color3.fromHSV((d3+.11)%1,d4,d5),position=1}}
d1.stops[1].color=d2 else
dS[dU.Key]=d1.stops
d1.stops={{color=d1.stops[dT].color,position=0}}end
dT=1
cZ()end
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
d0=cB(dQ,14,dL,dG,dP,4,function(d5,d6,d7)
cY()
local d8=d0.AbsoluteSize
for d9,ea in ab(d1)do
local eb,ec=(ea.Position.X.Scale-d6)*d8.X,(ea.Position.Y.Scale-d7)*d8.Y
if d9~=dT and eb*eb+ec*ec<(13*de.Scale)^2 then
dT=d9
N()
return end end
at"Press"
d4(d5,d6,d7)end,d4,function()
d3=nil
cZ()end)
local d5=dL+ag(dP*dK+.5)+dM
local d6=a("Frame",{Name="Ramp",Position=c(14,d5+(dN-26)/2),Size=c(dG-dN-14,26),BackgroundColor3=i,Active=true,ZIndex=4},dQ)
an(d6,9)
local d7=a("UIGradient",{},d6)
b.Hairline(d6)
local d8=a("TextButton",{Name="Direction",Position=c(14+dG-dN,d5),Size=c(dN,dN),BackgroundColor3=i,ZIndex=4},dQ)
an(d8,11)
local d9=a("UIGradient",{},d8)
b.Hairline(d8)
local ea=a("Frame",{Name="Arrow",BackgroundTransparency=1,AnchorPoint=ad(.5,.5),Position=ah(.5,.5),Size=c(18,18),ZIndex=5},d8)
local eb={}
for ec,ed in ab{{9,9,16,0},{13.6,6.2,8,45},{13.6,11.8,8,-45}}do
eb[ec]=a("Frame",{AnchorPoint=ad(.5,.5),Position=d(ed[1]/18,0,ed[2]/18,0),Size=c(ed[3],2),Rotation=ed[4],ZIndex=6},ea)end
d8.MouseButton1Click:Connect(function()
cY()
local ec,ed=dX()
ed.angle=(ag(ed.angle/45+.5)*45+45)%360
at"Tick"
cZ()end)
co(d6,function(ec)
local ed=dW()
if#ed<2 then
return false end
local ee,ef=1,math.huge
for eg,eh in ab(ed)do
if al(eh.position-ec)<ef then
ee,ef=eg,al(eh.position-ec)end end
cY()
dT=ee
N()
return ef*d6.AbsoluteSize.X<14 and ed[ee].position or nil end,function(ec)
local ed=dX()
local ee=ed[dT]
if al(ee.position-ec)<.002 then
return end
ee.position=af(ec,0,1)
table.sort(ed,function(ef,eg)
return ef.position<eg.position end)
dT=table.find(ed,ee)
_()end,cZ)
local ec,ed,ee,ef,eg,eh
local ei=d5+dN+(dH and 1 or 4)
local ej=dG<350
ec=f(a("TextBox",{Name="Hex",BackgroundTransparency=1,ClearTextOnFocus=false,Text="",TextSize=13,TextXAlignment=ap.Left,Position=c(14,ei),Size=c(74,26),ZIndex=9},dQ),{TextColor3="TextPrimary",FontFace=function()
return aA.Bold end})
ec.FocusLost:Connect(function()
if T or not ec.Parent or O~=1 then
return end
local ek=ec.Text:gsub("[#%s]","")
if#ek==3 then
ek=ek:gsub("%x","%0%0")end
if#ek==6 and not ek:find"%X"and ek:lower()~=dW()[dT].color:ToHex()then
cY()
dX()[dT].color=Color3.fromHex(ek)
cZ()end
N()end)
ed=dl(dQ,"Add",13,ej and 88 or 98,ei,34,z,function()
local ek=#dW()
if ek>=b.MAX_STOPS then
return end
if ek==1 then
return dY(true)end
cY()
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
cZ()end,{Height=26})
ee=dl(dQ,"Flip",13,ej and 122 or 140,ei,34,z,function()
cY()
local ek=dX()
for el,em in ab(ek)do
em.position=1-em.position end
table.sort(ek,function(el,em)
return el.position<em.position end)
dT=#ek-dT+1
cZ()end,{Height=26})
ef=dl(dQ,"Remove",13,ej and 156 or 180,ei,56,z,function()
cY()
table.remove(dX(),dT)
dT=1
cZ()end,{Height=26})
eg=dl(dQ,"Reset",13,dG-138,ei,44,"TextMuted",function()
cY()
b.Current.paint[dU.Key],dS[dU.Key]=nil,nil
dT=1
cZ()end,{Height=26,Align=ap.Right})
eh=dk(dQ,"",12,dG-84,ei,98,"TextMuted",{Align=ap.Right,Height=26})
local ek=dn(dD,dQ.Size.Y.Offset+8,dJ)
local el=dF-14-dI/2
local em=el//(el//56)
local en=14-(em-dI)//2
local eo=a("ScrollingFrame",{Name="Parts",BackgroundTransparency=1,Size=ah(1,1),CanvasSize=c(#b.Parts*em+en*2,0),ScrollBarThickness=0,ScrollingDirection=Enum.ScrollingDirection.X,ZIndex=4},ek)
local ep=f(a("UIStroke",{Thickness=2.5,ApplyStrokeMode=Enum.ApplyStrokeMode.Border}),{Color="Accent"})
local eq,er={},{}
local es,et
local function eu(ev,ew)
dU,H,dT=b.PartNamed[ev],ev,1
dz(ew or dA(ev))
N()
local ex=(dU.Index-1)*em
local ey,ez=eo.CanvasPosition.X,dF-80
if ex<ey or ex>ey+ez then
ac(eo,h.Move,{CanvasPosition=ad(ae(0,ex-ez/2),0)})end end
for ev,ew in ab(b.Parts)do
local ex=en+(ev-1)*em
local ey=a("TextButton",{Name=ew.Key,BackgroundTransparency=1,Position=c(ex,0),Size=d(0,em,1,0),ZIndex=5},eo)
local ez=f(a("Frame",{Name="Dab",AnchorPoint=ad(.5,0),Position=d(.5,0,0,dH and 7 or 10),Size=c(dI,dI),ZIndex=6},ey),{BackgroundColor3=function()
if ew.Fill then
return i end
local ez=b.Painted[ew.Key]
return ez and ez.Color or w(ew.Key)[1].color end})
if ew.Fill then
f(a("UIGradient",{},ez),{Color=function()
local eA=b.Painted[ew.Key]
return eA and eA.Sequence or b.Sequence(w(ew.Key))end,Rotation=function()
local eA=b.Painted[ew.Key]
return eA and eA.Angle or 0 end})end
an(ez,dI*.3)
local eA=dk(ey,ew.Name,11,0,(dH and 9 or 13)+dI,em,function()
return dU==ew and aa.TextPrimary or aa.TextMuted end,{Align=ap.Center,Height=16})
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
for eC,eD in ab(eb)do
dV(eD,"BackgroundColor3",eB)end
for eC=#d1,#ev+1,-1 do
d1[eC]:Destroy()
d2[eC]:Destroy()
d1[eC],d2[eC],er[eC]=nil,nil,nil end
for eC,eD in ab(ev)do
if not d1[eC]then
d1[eC]=a("Frame",{Name="Knob",AnchorPoint=ad(.5,.5),ZIndex=9},d0)
an(d1[eC],9)
a("UIStroke",{Thickness=3},d1[eC])
d2[eC]=a("Frame",{Name="Stop",AnchorPoint=ad(.5,.5),Size=c(18,18),ZIndex=6},d6)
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
eD.Name.TextColor3=dU==eC and aa.TextPrimary or aa.TextMuted end end end
local function ev(ew)
if u(B.MinimizeButton,ew)then
return e:Toggle(false)end
if u(B.CustomizeButton,ew)then
return B.Customizing.Close()end
for ex,ey in ab(F.Tabs)do
if ey~=F.ActiveTab and u(ey.Button,ew)and u(B.Sidebar,ew)then
ey:Show()
au(h.Move.Time,function()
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
local dF=bJ(dj)
dF.Scope,dF.Attach,dF.Schedule=bm,function()end,function()end
table.remove(bB)
local dG=bd(dj,dF)
dG.Frame=dE
return dG end
local function dE(dF,dG,dH)
local dI=a("Frame",{Name="Card",Position=c(aM,0),Size=c(X.width-aM*2,0),AutomaticSize=az.Y,ZIndex=3},dF)
bG(dI,g.CardRadius)
a("UIPadding",{PaddingTop=ao(0,12),PaddingBottom=ao(0,14),PaddingLeft=ao(0,14),PaddingRight=ao(0,14)},dI)
a3(dI,dH)
local dJ=dD(dI)
local dK=a("Frame",{Name="Title",BackgroundTransparency=1,Size=d(1,0,0,22),LayoutOrder=dJ:NextOrder()},dI)
dp(dK,dG,0,0)
return dJ end
local function dF(dG,dH,dI,dJ,dK)
local dL=af(ag((dI-28-22-#dJ*46-(dK and 30 or 0))/(#dJ+(dK and 1 or 0))),9,16)
local dM=dE(dG,dH,dL)
local dN,dO={},false
for dP,dQ in ab(dJ)do
local dR,dS=dQ[1],b.Settings[dQ[1]]
local dT=b.Setting(dR)or e.CornerRadius
dN[dR]=dM:AddSlider(nil,{Text=dQ[2],Min=dS[1],Max=dS[2],Default=dT,Suffix=dQ[3],Callback=function(dU)
if dO or b.Current.set[dR]==dU then
return end
cY(dR)
b.Current.set[dR]=dU
if dQ[4]then
if dR=="WindowCorner"then
F:SetCornerRadius(dU)end
aq.Apply()end
cZ()end})end
local dP=dK and dK(dM)
dM.Host:Build()
N=function(dQ)
if not dQ then
return end
dO=true
for dR,dS in pairs(dN)do
dS:SetValue(b.Setting(dR)or e.CornerRadius)end
dO=false
if dP then
dP()end end end
local function dG(dH,dI,dJ)
local dK=false
local dL=dH:AddToggle(nil,{Text=dI,Default=not b.Current[dJ],Callback=function(dL)
if dK then
return end
cY()
b.Current[dJ]=not dL or nil
cZ()end})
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
local dK=X.width-aM*2
local dL=dK-28
local dM=true
local dN,dO=4,6
local dP=42
local dQ=math.ceil(#bW/dN)
local dR=dn(dI,0,40+dQ*(dP+dO)+8)
dp(dR,"Font")
local dS,dT={},{}
for dU,dV in ab(bW)do
local dW=(dU-1)%dN
local dX=dW*(dL+dO)//dN
local dY=(dW+1)*(dL+dO)//dN-dO-dX
local dZ=f(a("TextButton",{Name="Face",BackgroundTransparency=.92,Position=c(14+dX,40+(dU-1)//dN*(dP+dO)),Size=c(dY,dP),ZIndex=4},dR),{BackgroundColor3="LensTint"})
aq.Corner(dZ,9,"ButtonCorner",9)
dS[dV.Name]=f(a("UIStroke",{ApplyStrokeMode=Enum.ApplyStrokeMode.Border},dZ),{Color=function()
return e.FontFamily==dV.Name and aa.Accent or aa.Rim end})
dT[dU]=dk(dZ,"Aa",18,0,3,dY,"TextPrimary",{Align=ap.Center,Height=22})
f(dT[dU],{FontFace=function()
return bX(dV,ai(900,b.Setting"Weight"+200))end})
local d_=dk(dZ,dV.Name,dV.Label or 10,0,25,dY,"TextMuted",{Align=ap.Center,Height=13})
f(d_,{FontFace=function()
return bX(dV,500)end})
dZ.MouseEnter:Connect(function()
ac(dZ,h.Hover,{BackgroundTransparency=.84})end)
dZ.MouseLeave:Connect(function()
ac(dZ,h.Leave,{BackgroundTransparency=.92})end)
dZ.MouseButton1Click:Connect(function()
at"Press"
cY()
b.Current.font=dV.Name
cZ()
N(true)end)end
local dU=dn(dI,dR.Size.Y.Offset+8,82)
dk(dU,"Boldness",13,14,12,74,"TextSecondary",{Height=28})
local dV,dW,dX
local function dY()
return b.Fonts[e.FontFamily]end
local function dZ()
local d_=dY()
if dX~=d_.Weights then
dX=d_.Weights
if dV then
dV:Destroy()end
local d0={}
for d1,d2 in ab(d_.Weights)do
d0[d1]=#d_.Weights<=4 and ct[d2]or"Aa"end
dV,dW=dC(dU,90,11,dL-76,30,d0,function(d1)
return bX(d_,d_.Weights[d1])end,function(d1)
cY()
b.Current.set.Weight=d_.Weights[d1]
cZ()
N(true)end)end
local d0,d1=b.Setting"Weight",1
for d2,d3 in ab(d_.Weights)do
if al(d3-d0)<al(d_.Weights[d1]-d0)then
d1=d2 end end
dW(d1)end
local function d_()
local d0=dY()
if d0.Learned then
return end
task.spawn(function()
if db(d0)and dM and not T and dY()==d0 then
dZ()end end)end
dk(dU,"Size",13,14,44,74,"TextSecondary",{Height=28})
local d0,d1=false,b.Settings.TextSize
local d2=dD(a("Frame",{Name="Size",BackgroundTransparency=1,Position=c(28,45),Size=c(dL-14,28),ZIndex=4},dU))
local d3=d2:AddSlider(nil,{Text="",Min=d1[1],Max=d1[2],Default=b.Setting"TextSize",Suffix="%",Compact=true,Callback=function(d3)
if d0 or b.Setting"TextSize"==d3 then
return end
cY"TextSize"
b.Current.set.TextSize=d3
aq.Apply()
cZ()end})
d2.Host:Build()
local d4=dL/bx
local d5=dR.Size.Y.Offset+82+16
local d6=af(ag((dJ-d5-46-38)/d4),3,8)
local d7=dn(dI,d5,ag(46+d6*d4+.5)+38)
dp(d7,"Text color")
local d8=1
local d9={"All","Titles","Text","Small"}
local ea=ai(206,dL-116)
local eb,ec=dC(d7,14+dL-ea,9,ea,28,d9,nil,function(eb)
d8=eb
N(true)end)
local ed,ee,ef
local function eg(eh,ei,ej)
ef={ei,ej}
for ek,el in ab(dH)do
if d8==1 or d8==ek+1 then
b.Current.paint[el]={stops={{color=eh,position=0}},angle=90}end end
_()end
ed=cB(d7,14,46,dL,d6,4,function(eh,ei,ej)
dI.ScrollingEnabled=false
cY()
at"Press"
eg(eh,ei,ej)end,eg,function()
dI.ScrollingEnabled=true
ef=nil
cZ()end)
ee=a("Frame",{Name="Knob",AnchorPoint=ad(.5,.5),Size=c(24,24),ZIndex=9},ed)
an(ee,8)
local eh=a("UIStroke",{Thickness=3},ee)
local ei=46+ag(d6*d4+.5)+4
local ej=dl(d7,"Reset",13,14+dL-102,ei,44,"TextMuted",function()
cY()
for ej,ek in ab(dH)do
if d8==1 or d8==ej+1 then
b.Current.paint[ek]=nil end end
cZ()end,{Height=30,Align=ap.Right})
local ek=dD(a("Frame",{Name="Readable",BackgroundTransparency=1,Position=c(14,ei),Size=c(dL,30),ZIndex=8},d7))
local el=dG(ek,"Keep text readable","raw")
ek.Host:Build()
N=function(em)
if em then
dZ()
d_()
for en,eo in pairs(dS)do
local ep=e.FontFamily==en
eo.Thickness,eo.Transparency=ep and 2 or 1,ep and 0 or.75
eo.Color=ep and aa.Accent or aa.Rim end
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
for et,eu in ab(dH)do
if(d8==1 or d8==et+1)and b.Current.paint[eu]then
es=true end end
ej.Visible=es end
N(true)
return function()
dM=false end end
dB[5]=function(dI)
local dJ=X.width-aM*2
local dK=ag((dJ-12)/2)
local dL=ag(dK*.52)
local dM={}
local function dN(dO,dP,dQ)
local dR,dS=b.Resolve(dO.look)
local dT=dP==0
local dU=dS.Accent and dS.Accent.Sequence or aP(dR.AccentDeep,dR.Accent)
local dV=c(aM+dP%2*(dK+12),dQ+dP//2*(dL+34))
local dW=a("TextButton",{Name="Look",BackgroundColor3=i,Position=dV,Size=c(dK,dL),ZIndex=4},dI)
aq.Corner(dW,12,"CardCorner",12)
local dX=a("UIGradient",{Rotation=dS.Window and dS.Window.Angle or 115,Color=dS.Window and dS.Window.Sequence or aP{aO(0,dR.PaneTop),aO(.5,dR.PaneMid),aO(1,dR.PaneBottom)}},dW)
if dT then
f(dX,{Color=b7,Rotation=a4("Window",115).Rotation})
f(a("UIStroke",{Thickness=2,ApplyStrokeMode=Enum.ApplyStrokeMode.Border},dW),{Color="Accent"})else
a("UIStroke",{Color=dR.Rim,Transparency=.6,ApplyStrokeMode=Enum.ApplyStrokeMode.Border},dW)end
local function dY(dZ,d_,d0,d1,d2,d3,d4)
local d5=a("Frame",{Position=ah(dZ,d_),Size=ah(d0,d1),BackgroundColor3=dR[d2]or i,BackgroundTransparency=d3,ZIndex=5},dW)
if dT and dR[d2]then
f(d5,{BackgroundColor3=d2})end
if d4 then
an(d5,d4)end
return d5 end
for dZ=0,2 do
dY(.06,.14+dZ*.17,.17,.08,dZ==0 and"LensTint"or"Glyph",dZ==0 and.4 or.7,3)end
local dZ=dY(.29,.1,.65,.8,"Deep",.5,8)
if dT then
f(dZ,{BackgroundColor3=function()
return b.Painted.Cards and b.Painted.Cards.Color or aa.Deep end})elseif dS.Cards then
dZ.BackgroundColor3=dS.Cards.Color end
for d_,d0 in ab{{.34,.4},{.8,.1}}do
local d1=a("UIGradient",{Color=dU},dY(d0[1],.24,d0[2],.13,nil,0,4))
if dT then
f(d1,{Color=a7})end end
for d_=0,1 do
dY(.34,.5+d_*.16,.34-d_*.1,.06,"TextPrimary",.35,2)end
local d_=dk(dI,dO.name,13,dV.X.Offset+2,dV.Y.Offset+dL+6,dK-62,"TextPrimary",{Bold=true})
ak(dM,dW)
ak(dM,d_)
if dT then
ak(dM,dk(dI,"In use",12,dV.X.Offset+dK-62,dV.Y.Offset+dL+6,60,z,{Align=ap.Right}))else
dW.MouseButton1Click:Connect(function()
cY()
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
local dW=f(a("TextBox",{Name=dS,BackgroundTransparency=1,ClearTextOnFocus=false,Text="",PlaceholderText=dT,TextSize=13,TextXAlignment=ap.Left,ClipsDescendants=true,Position=c(14,dR),Size=c(dP-112,36),ZIndex=8},dO),{TextColor3="TextPrimary",PlaceholderColor3="TextMuted",FontFace=function()
return aA.Medium end})
local dX
dX=dl(dO,dU,13,14+dP-108,dR,108,z,function()
dV(dW,dX)end,{Align=ap.Right,Height=36})
f(a("Frame",{Position=c(14,dR+37),Size=d(1,-28,0,1),BackgroundTransparency=.85,Visible=dR<80,ZIndex=5},dO),{BackgroundColor3="Rim"})
return dW,dX end
local dR,dS={},{}
local function dT(dU,dV)
dR[dU]=dR[dU]or dU.Text
local dW={}
dS[dU],dU.Text=dW,dV
au(1.6,function()
if dS[dU]==dW and dU.Parent then
dU.Text=dR[dU]end end)end
dQ(10,"NewName","Name this look","Save",function(dU,dV)
local dW=b.Current.paint.Window
local dX=b.CleanName(dU.Text)
if dX==""then
dX=b.FreeName(dW and b.Describe(dW.stops)or"Look")elseif dX==b.DEFAULT_NAME or rawget(aS,dX)then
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
local dX=aj(setclipboard)=="function"and setclipboard or aj(toclipboard)=="function"and toclipboard
if dX and pcall(dX,dW)then
dT(dV,"Copied")else
dU.Text=dW end end)
dQ(90,"Paste","Paste a friend's code here","Use it",function(dU,dV)
local dW=b.Decode(dU.Text)
if not dW then
return dT(dV,"Not a code")end
cY()
dU.Text=""
dW.mine=true
dc(dW)
dT(dV,"Done")end)
N=function(dU)
if not dU then
return end
for dV,dW in ab(dM)do
dW:Destroy()end
aB(dM)
dN({name="Now",look=b.Current},0,148)
for dV,dW in ab(b.Saved)do
dN(dW,dV,148)end
dI.CanvasSize=c(0,148+math.ceil((#b.Saved+1)/2)*(dL+34)+6)end
N(true)end
local dI,dJ,dK=nil,{},nil
local function dL(dM,dN,dO)
local dP=dM:FindFirstChild("Arrow",true)
for dQ,dR in ab(dP and dP:GetChildren()or{})do
if dO then
ac(dR,dO,{BackgroundTransparency=dN})else
dR.BackgroundTransparency=dN end end end
local function dM(dN,dO,dP)
local dQ=dN[dO]
f(dN,{[dO]=dP})
local dR=dN[dO]
if dQ==dR then
return end
dN[dO]=dQ
ac(dN,h.Hover,{[dO]=dR})end
function W(dN,dO,dP)
if aj(dN)=="string"then
for dQ,dR in ab(y)do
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
dL(dS,1,h.Press)
ac(dS,h.Move,{Position=d(-dQ,0,0,dS.Position.Y.Offset)})
au(h.Move.Time,function()
dS:Destroy()end)end end
O,G=dN,dN
dz(nil)
local dS=X.header+X.tabs+8
local dT=X.height-dS-58
M=a("ScrollingFrame",{Name="Page",BackgroundTransparency=1,Position=c(0,dS),Size=d(1,-4,0,dT),CanvasSize=d(),AutomaticCanvasSize=dN~=5 and az.Y or az.None,ScrollingDirection=Enum.ScrollingDirection.Y,ScrollingEnabled=dN~=1,ScrollBarThickness=dN~=1 and 3 or 0,ScrollBarImageTransparency=.5,ZIndex=5},df)
f(M,{ScrollBarImageColor3="Glyph"})
dK=dB[dN](M,dT)
if not dP then
M.Position=d(dR+dQ,0,0,dS)
local dU=M
dL(dU,1)
au(h.Move.Time*.7,function()
if dU.Parent then
dL(dU,0,h.Hover)end end)
ac(M,h.Move,{Position=c(0,dS)})end
for dU,dV in ab(dJ)do
local dW=dU==dN
local dX=dW and"TextPrimary"or"TextMuted"
if dV.Icon then
dM(dV.Icon,dV.Icon:IsA"TextLabel"and"TextColor3"or"ImageColor3",dX)end
if dV.Label then
dM(dV.Label,"TextColor3",dX)end end
dI:SetTarget(aM+(dN-1)*dI.length)
if dP then
dI:Snap()end end
local function dN()
dq:ClearAllChildren()
dr:ClearAllChildren()
aB(dJ)
local dO=X.kind=="side"
local function dP(dQ,dR)
local dS=dm(dq,"Close",dQ-15,dR-15,30,30,function()
e:CloseCustomize()end)
for dT,dU in ab{45,-45}do
local dV=f(a("Frame",{AnchorPoint=ad(.5,.5),Position=ah(.5,.5),Size=c(13,2),Rotation=dU,ZIndex=9},dS),{BackgroundColor3="TextPrimary"})
an(dV,1)end end
if X.header>0 then
dk(dq,"Customize",20,aM+4,9,240,"TextPrimary",{Bold=true,Height=24})
dk(dq,"Tap any part of your menu to paint it",12,aM+4,33,320,"TextMuted",{Height=16})
dP(X.width-aM-15,30)elseif dO then
dP(X.width-aM-15,27)end
local dQ=X.width-aM*2-(dO and 40 or 0)
local dR=dQ/#y
local dS,dT=X.header+(X.header>0 and 0 or 8),X.tabs-(X.header>0 and 0 or 8)
local dU=a("Frame",{Name="Lens",BackgroundTransparency=1,Position=c(aM,dS),Size=c(dR,dT),ZIndex=5},dq)
local dV=bb(dU,g.TabRadius,5,true,true)
dI=bI(dU,dV,{Axis="X",Width=dR,MaxStretch=26,StretchPerSpeed=.04,Squash=3,PressX=4,PressY=2})
for dW,dX in ab(y)do
local dY=a("TextButton",{Name=dX.Name,BackgroundTransparency=1,Position=c(aM+(dW-1)*dR,dS),Size=c(dR,dT),ZIndex=8},dq)
local dZ={Icon=dX.Icon and A(dY,dX.Icon,19,9,"TextMuted")}
if not dX.Icon then
dZ.Icon=dk(dY,"Aa",16,0,0,40,"TextMuted",{Align=ap.Center,Bold=true,Height=20,Z=9})
dZ.Icon.AnchorPoint=ad(.5,.5)end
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
dk(dm(dr,dX,aM+dY,6,dZ,38,d_),dX,13,0,0,dZ,"TextPrimary",{Bold=true,Align=ap.Center,Height=38,Z=9})end
dW("Undo",0,62,function()
local dX=table.remove(L)
if dX then
dc(dX)end end)
dW("Surprise me",70,110,function()
cY()
local dX=b.Copy(b.Current)
dX.name,dX.mine=nil,true
local dY,dZ=math.random(),(math.random()<.5 and-1 or 1)*(.06+math.random()*.14)
local d_=math.random()<.2
local d0,d1=d_ and.12+math.random()*.2 or.55+math.random()*.4,d_ and.97 or.4+math.random()*.6
local d2=(dY+.42+math.random()*.2)%1
dX.paint={Window={angle=45*math.random(0,7),stops={{color=Color3.fromHSV(dY,d0,d1),position=0},{color=Color3.fromHSV((dY+dZ)%1,d0,d1*.92),position=1}}},Accent={angle=0,stops={{color=Color3.fromHSV(d2,d_ and.85 or.62,d_ and.8 or 1),position=0},{color=Color3.fromHSV((d2+.07)%1,d_ and.75 or.5,d_ and.92 or 1),position=1}}}}
dc(dX)end)
local dX=ai(124,X.width-aM*2-188)
local dY=f(a("TextButton",{Name="Done",Text="Done",TextSize=14,BackgroundColor3=i,AnchorPoint=ad(1,0),Position=d(1,-aM,0,6),Size=c(dX,38),ZIndex=8},dr),{FontFace=function()
return aA.Bold end})
dY.Text=""
aq.Corner(dY,10,"ButtonCorner",9)
b.Hairline(dY)
f(a("UIGradient",{},dY),{Color=a7})
dk(dY,"Done",13,0,0,dX,aJ,{Bold=true,Align=ap.Center,Height=38,Z=9})
dY.MouseButton1Click:Connect(function()
at"Close"
e:CloseCustomize()end)end
function V(dO)
local dP,dQ=a1(),cM()
local dR,dS=D.Size.X.Offset,D.Size.Y.Offset
local dT=af(dS,560,640)
local dU=ai(dP.X*.96/(dR+cA+cj),dP.Y*g.ViewportFill/ae(dS,dT))
local dV=ai(e.DPIScale,dU)
local dW=aN.TouchEnabled and not aN.KeyboardEnabled
local dX,dY,dZ
if dU>=(dW and.78 or.6)then
local d_=(dP.X-(dR+cA+cj)*dV)/2
dX={kind="wide",width=cj,height=dT,header=60,tabs=50,scale=dV,at=ad(d_+(dR+cA+cj/2)*dV,dP.Y/2)}
dY,dZ=ad(d_+dR*dV/2,dP.Y/2),dV elseif dP.X>dP.Y then
local d_,d0=af(ag(dP.X*.45),300,400),ai(dP.Y-24,560)
local d1,d2=dP.X-d_-36,dP.Y-dQ-12
dX={kind="side",width=d_,height=d0,header=0,tabs=46,scale=1,at=ad(dP.X-12-d_/2,dP.Y/2)}
dZ=ai(d1/dR,d2/dS)
dY=ad(12+d1/2,dQ+d2/2)else
local d_,d0=ai(dP.X-16,460),af(ag(dP.Y*.56),380,520)
local d1=dP.Y-dQ-d0-24
dX={kind="tall",width=d_,height=d0,header=0,tabs=58,scale=1,at=ad(dP.X/2,dP.Y-8-d0/2)}
dZ=ai((dP.X-20)/dR,d1/dS)
dY=ad(dP.X/2,dQ+4+d1/2)end
local d_=not X or X.kind~=dX.kind or X.width~=dX.width or X.height~=dX.height
X=dX
dd.Size=c(dX.width,dX.height)
local d0,d1,d2=c(dY.X,dY.Y),c(dX.at.X,dX.at.Y),dO and h.Now or h.Move
if dO then
D.Position,E.Scale,dd.Position,de.Scale=d0,dZ,d1,dX.scale else
dd.Position,de.Scale=d1+(dX.kind=="tall"and c(0,60)or c(60,0)),dX.scale*.94 end
ac(D,d2,{Position=d0})
ac(E,d2,{Scale=dZ})
ac(dd,d2,{Position=d1})
ac(de,d2,{Scale=dX.scale})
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
dg.Corner.CornerRadius,di.CornerRadius=ao(0,dO),ao(0,dO)
dg.Specular.Size=d(1,-dO*4,0,1)
dg.Edge.SliceScale=ae(dO,1)/g.SliceBaseRadius end,Close=function(dO)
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
for dP,dQ in ab(U)do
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
ac(D,h.Now,{Position=dQ})
ac(E,h.Now,{Scale=dP})
D.Position,E.Scale=dQ,dP
dd:Destroy()
return end
local dR=ac(D,h.Move,{Position=dQ})
B.GoingHome=dR
au(h.Move.Time+.1,function()
if B.Customizing or B.GoingHome~=dR then
return end
B.CustomizeHome=nil
if B:FitScale()~=dP or B.Phone and B.RestAt~=dQ then
F:_rescale()end end)
ac(E,h.Move,{Scale=dP})
ac(de,h.Exit,{Scale=de.Scale*.9})
ac(dd,h.Exit,{Position=dd.Position+(X.kind=="tall"and c(0,X.height+40)or c(X.width+60,0))})
au(h.Exit.Time,function()
dd:Destroy()end)end}
O=y[I]and I or nil
if aj(I)=="string"then
for dO,dP in ab(y)do
if dP.Name==I then
O=dO end end end
if J and b.PartNamed[J]then
H=J end
at"Open"
V(false)
dt.Visible=false
au(h.Move.Time,function()
if not T and O==1 then
dz(dA(H))end end)end end end
function b.CustomizeSign(i,j)
local k=aF(i,"palette",nil,17,j)
if k then
k.Position,k.ScaleType=ah(.5,.5),Enum.ScaleType.Stretch
return f(k,{ImageColor3="TextPrimary"})end
for l=-1,1 do
an(f(a("Frame",{AnchorPoint=ad(.5,.5),Position=d(.5,l*6,.5,l==0 and-3 or 2),Size=c(5,5),ZIndex=j},i),{BackgroundColor3=l==0 and"TextPrimary"or"Accent"}),3)end
return nil end
function e:OpenCustomize(i,j)
local k=self.Window and self.Window._W
if k and k.OpenCustomize then
k.OpenCustomize(i,j)end end
function e:CloseCustomize()
local i=self.Window and self.Window._W
if i and i.Customizing then
i.Customizing.Close()end end
c9()
b.Current=b.Load()or b.Current
b.Relist()
function ay:AddPalette(i,j)
j=j or{}
local k=self:NextOrder()
local l=self:Control({Type="Palette",Text=j.Text or"Accent Gradient"},i,j,e.Options)
l.Tooltip=j.Tooltip or"Change the accent"
self:Mount(function()
local m=a("Frame",{Name="Palette",BackgroundTransparency=1,Size=d(1,0,0,42),LayoutOrder=k,Visible=l.Visible})
f(ar(m,{Name="Label",Text=l.Text,FontFace=aw,TextSize=13,Size=d(1,0,0,18)}),{TextColor3="TextSecondary"})
local n=a("TextButton",{Name="Ramp",AnchorPoint=ad(0,1),Position=d(0,0,1,0),Size=d(1,0,0,20),BackgroundColor3=as(1,1,1),ZIndex=2},m)
aq.Bind(a("UICorner",{},n),ci)
f(a("UIGradient",{},n),{Color=a7})
local o=f(aq.Border(n,.6),{Color="Rim"})
n.MouseEnter:Connect(function()
ac(o,h.Hover,{Transparency=.25})
at"Hover"end)
n.MouseLeave:Connect(function()
ac(o,h.Leave,{Transparency=.6})end)
n.MouseButton1Click:Connect(function()
l:Open()end)
b1(n,function()
return l:_says()end,self.W)
m.Parent,l.Holder=self.Frame,m end,l)
function l:Open()
e:OpenCustomize("Paint","Accent")end
return l end
local function cY(i,j)
cw()
local k=b.Load()
b.Relist()
if j and rawget(aS,j)and not(k and k.mine)then
k={base=j,paint={},set={},name=j}
i.Theme=j end
if k then
b.Current=k
local l,m=b.Resolve(k)
b.Painted=m
for n,o in pairs(l)do
aa[n]=o end end
cf()
bC()
if i.ActiveLoading then
bn()end end
local function cZ(i,j,k,l)
local m=a("ScreenGui",{Name="FishyUI",ResetOnSpawn=false,IgnoreGuiInset=true,ClipToDeviceSafeArea=false,ZIndexBehavior=Enum.ZIndexBehavior.Sibling,DisplayOrder=l and 1000 or 100})
local n=a("Frame",{Name=j,BackgroundTransparency=1,AnchorPoint=ad(.5,.5),Visible=false,ZIndex=1},m)
local o=a("UIScale",{Scale=1},n)
bD(n,22,"ShadowTransparency",0)
local p=a("Frame",{Name="Main",Size=ah(1,1),ClipsDescendants=true,ZIndex=1},n)
local q=cp(p,k,50,true)
local r=a("Frame",{Name="Sheen",Size=d(1,0,.55,0),BackgroundColor3=as(1,1,1),ZIndex=2},p)
local s=an(r,k)
f(a("UIGradient",{Rotation=90},r),{Transparency=cE})
i.ScreenGui,i.Holder,i.Scale,i.Main=m,n,o,p
local t=a("Frame",{Name="Overlay",BackgroundTransparency=1,Size=ah(1,1),ZIndex=150},n)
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
a("TextButton",{Name="PopupCatcher",BackgroundTransparency=1,Size=ah(1,1),ZIndex=0},w)end
u.Visible=true
ak(v,{Frame=w,OnClose=x,Stays=y})end
function i:ClosePopup(w)
while#v>=(w or 1)do
local x=table.remove(v)
u.Visible=#v>0
if x.OnClose then
x.OnClose()else
x.Frame:Destroy()end end end
function i.Beside(w)
if v[1]and not v[#v].Stays then
i:ClosePopup(w==true and 1 or#v)end end
u.MouseButton1Click:Connect(i.Beside)
u.MouseButton2Click:Connect(i.Beside)
function i:ToLocal(w)
return(w-n.AbsolutePosition)/o.Scale end
local function w(x)
local y=i:ToLocal(m.AbsolutePosition)
local z=y+a1()/o.Scale
if x then
return y.X,y.Y,z.X,z.Y end
return ae(0,y.X),ae(0,y.Y),ai(n.Size.X.Offset,z.X),ai(n.Size.Y.Offset,z.Y)end
function i:PlacePopup(x,y,z,A,B)
local C=i:ToLocal(y.AbsolutePosition)
local D=y.AbsoluteSize/o.Scale
local E=x.Size.X.Offset
local F,G,H,I=w()
if B and I-ae(G,g.PageHeaderHeight)>=A+16 then
G=ae(G,g.PageHeaderHeight)end
local J=E>=D.X-1 and C.X or(C.X+D.X-E)
local K=g.PagePadding
J=ai(af(J,F+K,ae(F+K,H-E-K)),ae(H-E-K,K))
local L=C.Y+D.Y+z
if L+A>I-8 and C.Y-z-A>G+8 then
x.AnchorPoint=ad(0,1)
x.Position=c(J,ae(G+A+8,ai(C.Y-z,I-8)))else
x.AnchorPoint=ad(0,0)
x.Position=c(J,ai(af(L,G+8,ae(G+8,I-A-8)),ae(I,A+16)-A-8))end
return I-8-L end
local x,y,z,A
local function B()
x=a("Frame",{Name="Tooltip",Size=c(0,0),AutomaticSize=az.XY,Visible=false,ZIndex=50},t)
local C=br(x,8,20)
C.Edge.Position,C.Edge.Size=c(-9,-6),d(1,18,1,12)
C.Specular.Position=d(.5,0,0,-5)
a("UIPadding",{PaddingTop=ao(0,6),PaddingBottom=ao(0,6),PaddingLeft=ao(0,9),PaddingRight=ao(0,9)},x)
y=f(ar(x,{FontFace=aw,TextSize=12,TextWrapped=true,TextTruncate=aI.None,AutomaticSize=az.Y,ZIndex=51}),{TextColor3="TextSecondary"})
z=a("UIScale",{Scale=1},x)
A=cH{{x,"BackgroundTransparency","PopupClear"},{C.Border,"Transparency","BorderTransparency"},{C.Specular,"BackgroundTransparency"},{C.Edge,"ImageTransparency","EdgeTransparency"},{y,"TextTransparency"}}end
local C,D,E=nil,0,0
function i:ShowTooltip(F,G)
C=F
D+=1
local H=D
au(os.clock()-E<.3 and.05 or.35,function()
if H~=D or C~=F or not F.Parent or next(cc)then
return end
if v[1]and not F:IsDescendantOf(v[#v].Frame)then
return end
if not x then
B()end
y.Text=G
local I=ai(240,aD(G,12,Enum.Font.GothamMedium)*1.05+2)
y.Size=c(I,0)
local J=i:ToLocal(F.AbsolutePosition)
local K=F.AbsoluteSize/o.Scale
local L,M,N=w(not F:IsDescendantOf(n))
local O=J.Y+K.Y+6
local P=O+12+cm(G,12,I)+8>i:ToLocal(m.AbsolutePosition+a1()).Y
x.AnchorPoint=ad(0,P and 1 or 0)
x.Position=c(af(J.X,L+8,ae(L+8,N-I-26)),P and J.Y-6 or O)
if not x.Visible then
z.Scale=.92
A(0)end
x.Visible=true
A(1,h.Hover)
ac(z,h.Enter,{Scale=1})end)end
function i:HideTooltip(F)
if F and F~=C then
return end
C=nil
D+=1
if not x or not x.Visible then
return end
local G=D
E=os.clock()
A(0,h.Exit)
ac(z,h.Exit,{Scale=.95})
au(h.Exit.Time,function()
if G==D then
x.Visible=false end end)end
return m,n,o,p,q,s end
function e:CreateWindow(i)
i=aY({Title="",Footer="",Icon=nil,Position=c(6,6),Size=c(760,600),AutoShow=true,Center=true,AlwaysOnTop=false,CornerRadius=14,NotifySide="Right",ShowCustomCursor=true,ToggleKeybind=Enum.KeyCode.RightControl,Brand="Fishy Studios",Theme=nil,ThemeSelect=nil,Blur=false,Bubble=true,Satellites=false,BubbleText=nil},i)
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
local l=bo()
local m=e.IsMobile and ai(l.X,l.Y)<600
k.Phone,k.Flat=m,m
k.Shape=m and(l.X>l.Y and"side"or"up")or"desk"
if i.DisableSearch then
g.HeaderButtons-=1
g.HeaderReserve-=g.HeaderButton end
if m then
g.SidebarWidth,g.HeaderButton,g.PageHeaderHeight,g.FooterHeight,g.PagePadding=172,36,48,0,10
g.HeaderReserve=g.PagePadding+g.HeaderButtons*g.HeaderButton+8 end
local n=bo()
local o=ad(i.Size.X.Scale*n.X+i.Size.X.Offset,i.Size.Y.Scale*n.Y+i.Size.Y.Offset)
o=ad(ae(o.X,g.MinWindow.X),ae(o.Y,g.MinWindow.Y))
local p,q,r,s,t,u=cZ(k,"Window",i.CornerRadius,i.AlwaysOnTop)
self.ScreenGui=p
q.Position=i.Center and ah(.5,.5)or(i.Position+c(o.X/2,o.Y/2))
q.Size=c(o.X,o.Y)
local v=a("Frame",{Name="BrandHeader",BackgroundTransparency=1,Position=c(g.SidebarInset+6,10),Size=d(0,g.SidebarWidth-g.SidebarInset*2,0,g.BrandHeight-14),ZIndex=6},s)
local w,x=i.Brand~="",i.Title~=""and i.Title or"FishyUI"
local y=i.Icon and aF(v,i.Icon,nil,28,6)
local z=y and 37 or 0
if y then
y.Position=d(0,12,.5,0)
if y.ImageRectSize.X>0 then
f(y,{ImageColor3="Accent"})end end
local A=f(ar(v,{Name="Title",Text=x,TextSize=16,AnchorPoint=ad(0,.5),Position=d(0,z,.5,w and-9 or 0),Size=d(1,-z,0,20),ZIndex=6}),{TextColor3="TextPrimary"})
local B
if w then
B=f(ar(v,{Name="Brand",Text=i.Brand,FontFace=aw,TextSize=11,AnchorPoint=ad(0,.5),Position=d(0,z,.5,10),Size=d(1,-z,0,14),ZIndex=6}),{TextColor3="TextMuted"})end
local C=g.PageHeaderHeight+2-g.SidebarPad
local D=a("ScrollingFrame",{Name="Sidebar",BackgroundTransparency=1,Position=c(g.SidebarInset-g.SidebarPad,C),CanvasSize=d(),ScrollBarThickness=0,ScrollingDirection=Enum.ScrollingDirection.Y,ZIndex=5},s)
local E=ao(0,g.SidebarPad)
a("UIPadding",{PaddingTop=E,PaddingBottom=E,PaddingLeft=E,PaddingRight=E},D)
local F=f(a("Frame",{Name="SidePlate",Position=c(8,8),Size=d(0,g.SidebarWidth-8,1,-16),ZIndex=1},s),{BackgroundColor3=cO"Sidebar",BackgroundTransparency=function()
return b.Painted.Sidebar and.2 or 1-aa.CardFill*.84 end})
aq.Corner(F,10,"CardCorner",12)
f(a("UIGradient",{},F),a4("Sidebar",90))
local G=a("Frame",{Name="Content",BackgroundTransparency=1,Position=c(g.SidebarWidth,0),Size=d(1,-g.SidebarWidth,1,-g.FooterHeight),ClipsDescendants=true,ZIndex=5},s)
local H=a("Frame",{Name="DragLayer",BackgroundTransparency=1,Size=ah(1,1),ZIndex=100},q)
k.Sidebar,k.Content,k.DragLayer=D,G,H
local I=f(ar(s,{Name="Footer",Text=i.Footer,FontFace=aw,TextSize=11,AnchorPoint=ad(0,1),Visible=not m,ZIndex=15}),{TextColor3="TextMuted"})
local function J()
if m then
return end
local K=g.SidebarWidth-g.SidebarInset*2-12
local L=aD(I.Text,11,Enum.Font.GothamMedium)<=K
I.TextXAlignment=L and ap.Left or ap.Center
I.Position=L and d(0,g.SidebarInset+6,1,-14)or d(0,g.SidebarWidth,1,0)
I.Size=L and c(K,18)or d(1,-g.SidebarWidth-30,0,g.FooterHeight)
G.Size=d(1,-g.SidebarWidth,1,L and-15 or-g.FooterHeight)
D.Size=d(0,g.SidebarWidth-8,1,-C-(L and I.Text~=""and g.FooterHeight+6 or 8))end
J()
local K=a("TextButton",{Name="ResizeGrip",BackgroundTransparency=1,AnchorPoint=ad(1,1),Position=d(1,-2,1,-2),Size=c(g.ResizeGrip,g.ResizeGrip),Visible=not m and i.Resizable~=false,ZIndex=25},s)
local L={}
for M,N in ab{{center=ad(9.5,9.5),size=ad(9,1.5),rotation=45},{center=ad(10.75,13),size=ad(5,1.5),rotation=0},{center=ad(13,10.75),size=ad(1.5,5),rotation=0}}do
ak(L,f(a("Frame",{AnchorPoint=ad(.5,.5),Position=c(N.center.X,N.center.Y),Size=c(N.size.X,N.size.Y),Rotation=N.rotation,BackgroundTransparency=.35,ZIndex=26},K),{BackgroundColor3="Glyph"}))end
local M,N
local function O(P)
for Q,R in ab(L)do
ac(R,h.Hover,{BackgroundColor3=P and aa.Accent or aa.Glyph,BackgroundTransparency=P and 0 or.35})end end
K.MouseEnter:Connect(function()
O(true)end)
K.MouseLeave:Connect(function()
if not M then
O(false)end end)
K.InputBegan:Connect(function(P)
if not aQ(P)or k.Customizing then
return end
M=true
O(true)
local Q,R,S,T=P.Position,q.Position,q.Size.X.Offset,q.Size.Y.Offset
aV(P,function(U)
local V=r.Scale
local W=a1()
local X=U-Q
local Y=af(S+X.X/V,g.MinWindow.X,ae(g.MinWindow.X,W.X*g.ViewportFill/V))
local Z=af(T+X.Y/V,g.MinWindow.Y,ae(g.MinWindow.Y,W.Y*g.ViewportFill/V))
q.Size=c(Y,Z)
q.Position=k.KeepInReach(d(R.X.Scale,R.X.Offset+(Y-S)*V/2,R.Y.Scale,R.Y.Offset+(Z-T)*V/2),V)end,function()
M,N=false,r.Scale
O(false)end)end)
local function P(Q)
local R,S=a1(),q.Size
return(g.HeaderReserve+g.Grip-S.X.Offset)*Q,R.X-(g.SidebarInset+8+g.Grip)*Q,m and 6 or af(R.Y-S.Y.Offset*Q,0,cM()),R.Y-(v.Position.Y.Offset+30)*Q end
local function Q(R,S)
local T=a1()
return R.X.Scale*T.X+R.X.Offset-q.Size.X.Offset*S/2,R.Y.Scale*T.Y+R.Y.Offset-q.Size.Y.Offset*S/2 end
function k.KeepInReach(R,S)
local T,U=Q(R,S)
local V,W,X,Y=P(S)
return R+c(ae(V,ai(T,W))-T,ae(X,ai(U,Y))-U)end
local R={Whole=true,x=0,y=0,vx=0,vy=0}
local function S(T,U,V)
R.x,R.y,R.vx,R.vy=q.Position.X.Offset,q.Position.Y.Offset,U.X,U.Y
R.to,R.stiffness,R.seen=T,V,q.Position
am.Wake(R)end
function R:Step(T)
if q.Position~=self.seen then
return false end
local U=self.to
self.x,self.vx=am.Solve(self.x,self.vx,U.X.Offset,self.stiffness,1,T)
self.y,self.vy=am.Solve(self.y,self.vy,U.Y.Offset,self.stiffness,1,T)
local V=al(self.x-U.X.Offset)+al(self.y-U.Y.Offset)>.4 or al(self.vx)+al(self.vy)>6
self.seen=V and d(U.X.Scale,ag(self.x+.5),U.Y.Scale,ag(self.y+.5))or U
q.Position=self.seen
return V end
local function T(U,V)
return V*(1-math.exp(-U/(V*2.5)))end
local U
local function V(W,X)
local Y=Q(q.Position,r.Scale)
local Z,_=P(r.Scale)
if Y<Z-12 or Y>_+12 then
if j.ActiveTab then
return k.EnterPill(Y<Z and"Left"or"Right",W)end end
X=ad(af(X.X,-750,750),af(X.Y,-750,750))
local dc=k.KeepInReach(q.Position+c(X.X*.08,X.Y*.08),r.Scale)
dc=d(dc.X.Scale,ag(dc.X.Offset+.5),dc.Y.Scale,ag(dc.Y.Offset+.5))
U,k.RestAt=dc,dc
S(dc,X,av.Glide)end
local W
local function X(Y,Z,_)
W=Y
aV(Y,function(dc)
if W==Y then
Z(dc)end end,function(dc)
if W==Y then
_(dc)end end)end
function k:BindDrag(Y)
Y.InputBegan:Connect(function(Z)
if not aQ(Z)or k.Customizing or e.CantDragForced then
return end
if k.GoingHome then
k.GoingHome:Cancel()end
if k.Shape=="up"then
return k.PullSheet(Z)end
R.seen=nil
local _,dc=Z.Position,q.Position
local dd,de=Q(dc,r.Scale)
local df,dg,dh,di=P(r.Scale)
dh,di=ai(dh,de)-de,ae(di,de)-de
local dj=false
X(Z,function(dk)
local dl=dk-_
dj=dj or dl.Magnitude>2
local dm=af(dl.Y,dh,di)
dm+=math.sign(dl.Y-dm)*T(al(dl.Y-dm),24)
q.Position=dc+c(dl.X,dm)end,function(dk)
if dj then
V(dc,dk)end end)end)end
v.Active=true
k:BindDrag(v)
local Y,Z=1,nil
function k.PullSheet(_)
R.seen=nil
local dc=k.RestAt or q.Position
local dd,de=_.Position.Y-q.Position.Y.Offset+dc.Y.Offset,0
X(_,function(df)
de=df.Y-dd
q.Position=dc+c(0,de>0 and de or-T(-de,10))end,function(df)
if df.Y>-200 and(de>90 or de>12 and df.Y>700)then
k.AfterPour=function()
q.Position=dc end
e:Toggle(false)elseif de~=0 then
S(dc,df,av.Move)end end)end
function k.Arrange()
if not m then
return end
W,k.AfterPour=nil,nil
local _=a1()
local dc=_.Y>_.X
local dd=dc and"up"or"side"
if k.Shape~=dd then
k:ClosePopup()end
k.Shape=dd
if dc then
Y=af((_.X-12)/322,1,1.25)
local de=ai(_.Y*.72,640)
q.Size=c(ag((_.X-12)/Y),ag(de/Y))
q.Position=d(.5,0,1,-ag(de/2)-4)else
Y=af((_.X-16)/636,1,1.25)
local de,df=ai(_.X-16,820),_.Y-12
q.Size=c(ag(de/Y),ag(df/Y))
q.Position=k.KeepInReach(U or ah(.5,.5),k:FitScale())end
k.RestAt=q.Position
r.Scale=k:FitScale()
v.Visible=not dc
local de=0
if dc then
local df=60
D.Position,D.Size=d(0,6,1,-df-8),d(1,-12,0,df+4)
D.ScrollingDirection=Enum.ScrollingDirection.X
F.Position,F.Size=d(0,6,1,-df-6),d(1,-12,0,df)
G.Position,G.Size=c(0,8),d(1,0,1,-df-18)
if not Z then
Z=f(a("Frame",{Name="Grabber",AnchorPoint=ad(.5,0),Position=d(.5,0,0,6),Size=c(34,4),BackgroundTransparency=.5,ZIndex=22},s),{BackgroundColor3="Rim"})
an(Z,2)end else
local df=by.TopbarInset
local dg,dh=(_.X-q.Size.X.Offset*Y)/2,6
local di=if df.Min.X>dg+20 then ae(0,(df.Max.Y-dh)/Y-8)else 0
local dj=g.BrandHeight+2+di
v.Position=c(g.SidebarInset+6,12+di)
D.Position,D.Size=c(8,dj-g.SidebarPad),d(0,g.SidebarWidth-8,1,-dj-8+g.SidebarPad)
D.ScrollingDirection=Enum.ScrollingDirection.Y
F.Position,F.Size=c(8,8),d(0,g.SidebarWidth-8,1,-16)
G.Position,G.Size=c(g.SidebarWidth,0),d(1,-g.SidebarWidth,1,0)
de=ae(0,math.ceil((df.Min.X-dg)/Y)-g.SidebarWidth-g.PagePadding)end
k.TitleIndent=de
if Z then
Z.Visible=dc end
for df,dg in ab{k.MinimizeButton,k.CustomizeButton,k.SearchButton or nil}do
dg.Position=d(1,dg.Position.X.Offset,0,dc and 14 or 6)end
k.HeaderKey.Position=d(1,-10,0,dc and 17 or 9)
if k.ArrangeTabs then
k.ArrangeTabs()end
k.AskAgain()end
local _=f(a("Frame",{Name="HeaderKey",AnchorPoint=ad(1,0),Position=d(1,-g.PagePadding,0,15),Size=c(g.HeaderButtons*g.HeaderButton,30),BackgroundTransparency=.88,ZIndex=19},s),{BackgroundColor3="LensTint"})
an(_,10)
f(a("UIStroke",{Transparency=.7},_),{Color="Rim"})
for dc=1,g.HeaderButtons-1 do
f(a("Frame",{Name="Split",Position=d(dc/g.HeaderButtons,0,0,8),Size=d(0,1,1,-16),BackgroundTransparency=.8,ZIndex=20},_),{BackgroundColor3="Rim"})end
k.HeaderKey=_
local dc=cs(s,"Minimize",0)
local dd=f(a("Frame",{Name="Bar",AnchorPoint=ad(.5,.5),Position=ah(.5,.5),Size=c(11,2),ZIndex=21},dc),{BackgroundColor3="TextPrimary"})
an(dd,1)
dc.MouseEnter:Connect(function()
ac(dd,h.Hover,{Size=c(13,2)})end)
dc.MouseLeave:Connect(function()
ac(dd,h.Leave,{Size=c(11,2)})end)
dc.MouseButton1Click:Connect(function()
e:Toggle(false)end)
local de=cs(s,"Customize",1)
b.CustomizeSign(de,21)
de.MouseButton1Click:Connect(function()
e:OpenCustomize()end)
local df=not i.DisableSearch and cs(s,"Search",2)
local dg=df and aF(df,"search",nil,15,21)
if dg then
dg.Position=ah(.5,.5)
f(dg,{ImageColor3="TextPrimary"})end
k.MinimizeButton,k.CustomizeButton,k.SearchButton=dc,de,df
if i.UnlockMouseWhileOpen then
dc.Modal=true end
function k:OnThemeChanged()end
self.Tabs,self.Dialogues={},{}
local dh=getmetatable(self).__index
setmetatable(self,{__index=function(di,dj)
if dj~="KeybindFrame"and dj~="KeybindMenu"and dj~="KeybindContainer"or di.Unloaded then
return dh(di,dj)end
aU.KeybindFrame(p)
return rawget(di,dj)end})
function k:FitScale()
if m then
return Y*ai(1,e.DPIScale)end
local di=a1()
local dj=q.Size
return ai(N or e.DPIScale,ae(.4,ai(di.X*g.ViewportFill/dj.X.Offset,di.Y*g.ViewportFill/dj.Y.Offset)))end
function j:_rescale()
N=nil
k.Arrange()
if k.Customizing then
return k.Customizing.Place(true)end
local di=k:FitScale()
local dj=if m then k.RestAt else k.KeepInReach(k.CustomizeHome or q.Position,di)
ac(r,h.Now,{Scale=di})
ac(q,h.Now,{Position=dj})
r.Scale,q.Position=di,dj end
ax.Start()
aU.Tabs(k)
aU.Pill(k)
if df then
aU.Search(k,df)end
aU.Dialog(k)
k.Pods={}
k.OpenAttachments=function()end
k.PinControl=function()end
aU.Customize(k)
k.OpenCursors=function()end
bO,bP=nil,nil
bQ(p)
j:_rescale()
local function di()
bO,bP=nil,nil
j:_rescale()
k.OnViewportChanged()end
local dj=bL.CurrentCamera
if dj then
e:GiveSignal(dj:GetPropertyChangedSignal"ViewportSize":Connect(di))end
e:GiveSignal(p:GetPropertyChangedSignal"AbsoluteSize":Connect(di))
if m then
e:GiveSignal(by:GetPropertyChangedSignal"TopbarInset":Connect(di))end
e:GiveSignal(aN.InputBegan:Connect(function(dk)
if not e.PlayerActed and q.Visible and aQ(dk)then
local dl,dm,dn=dk.Position,q.AbsolutePosition,q.AbsoluteSize
e.PlayerActed=dl.X>=dm.X and dl.Y>=dm.Y and dl.X<=dm.X+dn.X and dl.Y<=dm.Y+dn.Y end
if aN:GetFocusedTextBox()then
return end
if dk.KeyCode==Enum.KeyCode.F and k.OpenSearch and aN:IsKeyDown(Enum.KeyCode.LeftControl)then
k:OpenSearch()end
local dl=c2(e.ToggleKeybind)
if dl and dk.KeyCode==dl and not k.Listening then
e:Toggle()end end))
local dk
function j:SetCornerRadius(dl)
e.CornerRadius=dl
t.Corner.CornerRadius=ao(0,dl)
t.Specular.Size=d(1,-dl*4,0,1)
t.Edge.SliceScale=ae(dl,1)/g.SliceBaseRadius
u.CornerRadius=ao(0,dl)
if dk then
dk.UICorner.CornerRadius=u.CornerRadius end
if k.Customizing then
k.Customizing.Corner(dl)end end
local function dl()
A.Text=k.Slim and(y and""or b.Initial(x))or x end
function j:SetFooter(dm)
I.Text=dm
J()end
function j:SetTitle(dm)
x=dm
dl()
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
dn=ag(af(dn,148,ae(148,q.Size.X.Offset-392)))
dm=dn end
g.SidebarWidth=dn
v.Size=c(dn-g.SidebarInset*2,g.BrandHeight-14)
F.Size,G.Position=d(0,dn-8,1,-16),c(dn,0)
J()
k.Slim,k.Flat=dp,dp
dl()
A.Position=d(0,dp and 8 or z,.5,w and not dp and-9 or 0)
if y then
y.Position=d(0,dp and 14 or 12,.5,0)end
if B then
B.Visible=not dp end
k.SlimTabs()end
function j:SetBackgroundImage(dn)
if not dk then
dk=a("ImageLabel",{Name="Picture",BackgroundTransparency=1,Size=ah(1,1),ScaleType=Enum.ScaleType.Crop,ImageTransparency=.7,ZIndex=1},s)
an(dk,e.CornerRadius)end
dk.Image=cb(dn)or""end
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
if i.Font then
e[aj(i.Font)=="string"and"SetFontFamily"or"SetFont"](e,i.Font)end
if i.AutoShow then
e:Toggle(true)end
return j end
function aU.Tabs(i)
local j,k,l,m,n=i.Window,i.Sidebar,i.Content,i.DragLayer,i.Scale
local o=g.SidebarPad
local p
local q={}
local function r()
local s={}
for t,u in ab(q)do
if u.Visible then
ak(s,u)end end
return s end
local function s(t,u,v)
aG(t,u)
u.Rank=v
local w=#t+1
for x=#t,1,-1 do
if t[x].Rank>v then
w=x end end
ak(t,w,u)end
local function t()
return 1-(1-cr())*.6 end
local u=a("Frame",{Name="Indicator",BackgroundTransparency=1,Size=d(1,0,0,g.TabHeight),Visible=false,ZIndex=6},k)
local v=bb(u,g.TabRadius,6,true)
bH(v,7,28,28).Position=d(0,g.RailX,.5,0)
local w=b.Grain(v,7,78,30,424,aX(0,1,.3,.9,1,.3),{ImageColor3="Accent",ImageTransparency=function()
return b.Faint(.25)end})
if w then
w.AnchorPoint=ad(1,.5)
w.Position=d(1,i.Phone and-6 or-30,.5,0)end
local x=bI(u,v,b8.TabLens)
x:SetTarget(function()
local y=j.ActiveTab
if not y then
return 0 end
return if p and p.tab==y then y.SlotY else y.Entry.Position.Y.Offset end)
local function y()
local z=j.ActiveTab
local A=z~=nil and z.Visible and i.Shape~="up"
if u.Visible~=A then
u.Visible=A end end
local z,A,B
local function C()
if B then
return end
local D=a("Frame",{Name="DropSlot",BackgroundTransparency=1,Size=d(1,0,0,g.TabHeight),ZIndex=5},k)
z=f(a("Frame",{AnchorPoint=ad(.5,.5),Position=ah(.5,.5),Size=ah(1,1),BackgroundTransparency=1,ZIndex=5},D),{BackgroundColor3="LensTint"})
an(z,g.TabRadius)
A=f(a("UIStroke",{Transparency=1},z),{Color="Rim"})
B=bI(D,z,b8.Slot)
B:SetTarget(function()
return p and p.tab.SlotY or 0 end)end
local function D(E)
if not E.Open or#E.Sections==0 then
return 0 end
return g.DrawerPadTop+#E.Sections*g.SubHeight+g.DrawerPadBottom end
local function E(F)
return g.DrawerPadTop+(F-1)*g.SubHeight+(g.SubHeight-g.BeadHeight)/2 end
local function F(G)
local H={Whole=true,at=0,speed=0,to=0,drawer=0,pace=0,drawerTo=0}
function H:Step(I)
if p and p.tab==G then
return false end
self.at,self.speed=am.Solve(self.at,self.speed,self.to,av.Move,1,I)
self.drawer,self.pace=am.Solve(self.drawer,self.pace,self.drawerTo,av.Move,1,I)
if al(self.at-self.to)+al(self.drawer-self.drawerTo)>.3 or al(self.speed)+al(self.pace)>6 then
return true end
self.at,self.speed,self.drawer,self.pace=self.to,0,self.drawerTo,0
return false end
local I=aK()
function H:Render()
if p and p.tab==G then
return end
local J=ag(self.at+.5)
if i.Shape=="up"then
return I(G.Entry,"Position",c(J,0))end
I(G.Entry,"Position",d(.5,0,0,J))
local K=ag(self.drawer+.5)
I(G.Drawer,"Size",d(1,0,0,K))
I(G.Entry,"Size",d(1,0,0,g.TabHeight+K))end
function H:Go(J,K,L)
self.to,self.drawerTo=J,K
if L and(self.at~=J or self.drawer~=K)then
return am.Wake(self)end
self.at,self.speed,self.drawer,self.pace=J,0,K,0 end
function H:Fresh()
I=aK()end
return H end
local G=nil
local H
local I=0
local function J(K,L)
local M=i.Holder.Size.X.Offset+k.Size.X.Offset-o*2
local N=#j.Tabs
I=ag(N<=5 and M/ae(1,N)or ae(56,M/5.5))
for O,P in ab(L or j.Tabs)do
P.SlotY=(O-1)*I
P.Entry.AnchorPoint,P.Entry.Size=Vector2.zero,d(0,I,1,0)
P.Mover:Go(P.SlotY,0,K)
if not K then
P.Mover:Render()end end
k.CanvasSize=c(N*I+o*2,0)
G=N*I
local O=table.find(L or j.Tabs,j.ActiveTab)
if not O then
if H then
H.Visible=false end
return end
if not H then
H=bH(k,5,44,27)end
H.Visible=true
local P={Position=c(ag((O-.5)*I),19)}
if K then
ac(H,h.Move,P)else
H.Position=P.Position end
if p then
return end
local Q={CanvasPosition=ad(af((O-.5)*I-M/2,0,ae(0,N*I-M))*n.Scale,0)}
if K then
ac(k,h.Move,Q)else
k.CanvasPosition=Q.CanvasPosition end end
local function K(L,M)
if i.Shape=="up"then
return J(L,M)end
local N=0
for O,P in ab(M or j.Tabs)do
local Q,R=P.Mover,D(P)
P.SlotY=N
if Q.to~=N or Q.drawerTo~=R or not L then
Q:Go(N,R,L)
if not L then
Q:Render()end end
N+=g.TabHeight+R+g.TabGap end
local O=ae(0,N-g.TabGap)
if O~=G then
G=O
k.CanvasSize=c(0,O+o*2)end
if L then
x:Wake(.7)else
x:Snap()end end
local function L(M,N)
local O=M==j.ActiveTab
local function P(Q,R,S)
if not N or Q[R]~=S then
ac(Q,h.Hover,{[R]=S})end end
P(M.Label,"TextColor3",O and aa.TextPrimary or aa.TextSecondary)
M.Label.FontFace=O and aA.Bold or aA.Medium
P(M.Mark,M.MarkColor,O and aJ()or aa.Glyph)
if M.MarkTile then
P(M.MarkTile,"BackgroundTransparency",O and 1 or.9)end
for Q,R in ab(M.ChevronParts)do
P(R,M.ChevronColor,O and aa.TextSecondary or aa.TextMuted)end
P(M.Button,"BackgroundTransparency",1)end
local function M(N)
N.Open=true
N.EffectToken+=1
local O=N.EffectToken
N.Fold(true)
N.BuildDrawer()
for P,Q in ab(N.Sections)do
local R=Q.Label
R.TextTransparency=1
R.Position=c(g.LabelX+8,0)
au(.06+P*.035,function()
if N.EffectToken~=O then
return end
ac(R,h.Enter,{TextTransparency=0,Position=c(g.LabelX,0)})end)end
N.BeadBody.BackgroundTransparency=1
au(.14,function()
if N.EffectToken~=O then
return end
ac(N.BeadBody,h.Enter,{BackgroundTransparency=t()})end)end
local function N(O)
O.Open=false
O.EffectToken+=1
O.Fold(false)
if not O.Bead then
return end
ac(O.BeadBody,h.Exit,{BackgroundTransparency=1})
for P,Q in ab(O.Sections)do
ac(Q.Label,h.Exit,{TextTransparency=1,Position=c(g.LabelX,0)})end end
local O={Whole=true,at=0,speed=0,lag=0,lagSpeed=0,strip={}}
local function P(Q,R,S)
local T,U=i.Shape=="up",i.Holder.Size.Y.Offset+l.Size.Y.Offset
if T~=O.flat then
O:Finish()end
O.flat,O.full=T,T and i.Holder.Size.X.Offset or U
local V,W,X=O.strip,nil,false
for Y,Z in ab(V)do
if Z.Tab==R then
W,X=Z.At,true
table.remove(V,Y)
break end end
if not W then
local Y=S>0 and Q or R
W=S*(T and O.full or ai(U,Y and Y.Tall or U))end
for Y,Z in ab(V)do
Z.At-=W end
if Q then
ak(V,{Tab=Q,At=-W})end
O.new,O.way,O.at=R,S,O.at+W
O.lag,O.lagSpeed=X and 0 or 1,0
O:Render()
am.Wake(O)end
function O:Step(Q)
self.at,self.speed=am.Solve(self.at,self.speed,0,av.Move,1,Q)
self.lag,self.lagSpeed=am.Solve(self.lag,self.lagSpeed,0,av.Glide,1,Q)
if al(self.at)>.4 or self.lag>.01 or al(self.speed)>8 then
return true end
self.at,self.speed,self.lag,self.lagSpeed=0,0,0,0
return false end
function O:Place(Q,R,S,T)
Q.Page.Position=self.flat and c(R,0)or c(0,R)
if self.flat or i.Phone or not Q.Left or not S then
return end
Q.Left.Position,Q.Right.Position=c(0,S),d(.5,g.ColumnGap/2,0,T)end
function O:Render()
if not self.new then
return end
local Q,R=ag(self.at+.5),self.way*self.lag
self:Place(self.new,Q,ag(R*14+.5),ag(R*40+.5))
for S=#self.strip,1,-1 do
local T=self.strip[S]
if al(Q+T.At)>=self.full-1 or self.at==0 then
T.Tab.Page.Visible=false
self:Place(T.Tab,0,0,0)
table.remove(self.strip,S)else
self:Place(T.Tab,Q+T.At)end end end
function O:Finish()
self.at,self.speed,self.lag,self.lagSpeed=0,0,0,0
self:Render()end
local function Q(R,S,T)
local U=R.ActiveSection
if U==S then
return end
R.ActiveSection=S
if not R.Bead then
return end
if U then
ac(U.Label,h.Hover,{TextColor3=aa.TextMuted})end
R.Bead:SetTarget(E(S.Index))
if T then
S.Label.TextColor3=aa.TextPrimary
R.Bead:Snap()else
ac(S.Label,h.Hover,{TextColor3=aa.TextPrimary})end end
local function R()
local S=k.CanvasPosition
return(i.Shape=="up"and S.X or S.Y)/n.Scale end
local function S(T)
local U=k.Position
if i.Shape=="up"then
return ad(U.X.Offset+o+T-R(),i.Holder.Size.Y.Offset+U.Y.Offset+o)end
return ad(U.X.Offset+o,U.Y.Offset+o+T-R())end
local function T(U)
if not B then
return end
if U then
B:Snap()end
ac(z,U and h.Enter or h.Exit,{BackgroundTransparency=U and.94 or 1})
ac(A,U and h.Enter or h.Exit,{Transparency=U and.55 or 1})end
local function U(V,W)
local X=0
for Y,Z in ab(W)do
local _=if i.Shape=="up"then I else g.TabHeight+g.TabGap+D(Z)
if V<X+_/2 then
return Y end
X+=_ end
return#W+1 end
local V={Whole=true,x=0,y=0,vx=0,vy=0}
function V:Step(W)
local X=p
if not X then
return false end
local Y,Z=X.tab,i.Shape=="up"
if X.releasing then
local _=S(Y.SlotY)
self.x,self.vx=am.Solve(self.x,self.vx,_.X,av.Move,1,W)
self.y,self.vy=am.Solve(self.y,self.vy,_.Y,av.Move,1,W)
if al(_.X-self.x)+al(_.Y-self.y)>.4 or al(self.vx)+al(self.vy)>8 then
return true end
X.releasing()
return false end
self.x,self.y=X.start.X+X.dx,X.start.Y+X.dy
local _=k.Position
local dc=Z and i.Holder.Size.X.Offset+k.Size.X.Offset or i.Holder.Size.Y.Offset+k.Size.Y.Offset
dc-=o*2
local dd=(Z and self.x-_.X.Offset or self.y-_.Y.Offset)-o
local de,df=Z and I or g.TabHeight,ae(0,(G or 0)-dc)
local dg=if dd<16 then dd-16 elseif dd+de>dc-16 then dd+de-dc+16 else 0
local dh=R()
local di=af(dh+af(dg*12,-520,520)*W,0,df)
local dj=dg~=0 and al(di-dh)>.01
if dj then
k.CanvasPosition=(Z and ad(di,0)or ad(0,di))*n.Scale end
local dk=Z and al(X.dy)>90 or not Z and self.x-_.X.Offset>144
local dl=table.clone(X.first)
aG(dl,Y)
local dm=dk and X.slot0 or U(dd+di,dl)
if dm~=X.slot then
X.slot=dm
ak(dl,dm,Y)
X.order=dl
K(true,dl)
at"Tick"end
return dj end
function V:Render()
if not p then
return end
p.tab.Entry.Position=c(ag(self.x+p.width/2+.5),ag(self.y+.5))
x:Wake(.1)
if B then
B:Wake(.1)end end
local function W(X)
if p then
return end
i:ClosePopup()
i:HideTooltip()
local Y,Z=i.Shape=="up",X.Open
if Z then
X.Open=false
X.EffectToken+=1
X.Fold(false)end
if X.Bead then
X.BeadBody.BackgroundTransparency=1
for _,dc in ab(X.Sections)do
dc.Label.TextTransparency=1 end end
local _=S(Y and X.Entry.Position.X.Offset or X.Entry.Position.Y.Offset)
local dc=Y and I or k.Size.X.Offset-o*2
p={tab=X,width=dc,wasOpen=Z,start=_,dx=0,dy=0,first=table.clone(j.Tabs),order=j.Tabs,began=os.clock()}
p.slot0=table.find(j.Tabs,X)
p.slot=p.slot0
V.x,V.y,V.vx,V.vy=_.X,_.Y,0,0
X.Entry.Parent,X.Entry.AnchorPoint=m,ad(.5,0)
X.Entry.Size=c(dc,Y and k.Size.Y.Offset-o*2 or g.TabHeight)
X.Drawer.Size=d(1,0,0,0)
X.Entry.Position=c(_.X+dc/2,_.Y)
X.EntryScale=X.EntryScale or a("UIScale",{Scale=1},X.Entry)
X.LiftShadow=X.LiftShadow or bD(X.Entry,14,1,8)
ac(X.EntryScale,h.Enter,{Scale=g.LiftScale})
ac(X.LiftShadow,h.Enter,{ImageTransparency=.35})
X.LiftRim=X.LiftRim or f(a("UIStroke",{ApplyStrokeMode=Enum.ApplyStrokeMode.Border,Transparency=1},X.Button),{Color="Rim"})
ac(X.LiftRim,h.Enter,{Transparency=.35})
ac(X.Label,h.Hover,{TextColor3=aa.TextPrimary})
ac(X.Mark,h.Hover,{[X.MarkColor]=aa.Accent})
X.Button.BackgroundColor3=bf(.3)
ac(X.Button,h.Press,{BackgroundTransparency=.04})
x:SetPressed(false)
k.ScrollingEnabled=false
if not Y then
C()
if j.ActiveTab~=X then
T(true)end end
at"Lift"
K(true)
am.Wake(V)end
local function X(Y,Z,_)
local dc=p
if not dc then
return end
local dd=dc.tab
if _ then
dc.order=dc.first
K(true,dc.order)end
local function de()
if p~=dc then
return end
p=nil
local df=false
for dg,dh in ab(dc.order)do
df=df or j.Tabs[dg]~=dh end
j.Tabs=dc.order
local dg=0
for dh,di in ab(q)do
if di.Visible then
dg+=1
q[dh]=dc.order[dg]end end
dd.Entry.Parent,dd.Entry.AnchorPoint=k,i.Shape=="up"and Vector2.zero or ad(.5,0)
dd.Mover:Fresh()
dd.Mover:Go(dd.SlotY,0)
dd.Mover:Render()
ac(dd.EntryScale,h.Move,{Scale=1})
ac(dd.LiftShadow,h.Move,{ImageTransparency=1})
ac(dd.Button,h.Move,{BackgroundTransparency=1})
au(h.Move.Time,function()
if not(p and p.tab==dd)then
dd.Button.BackgroundColor3=aa.LensTint end end)
ac(dd.LiftRim,h.Move,{Transparency=1})
T(false)
k.ScrollingEnabled=true
if dc.wasOpen and j.ActiveTab==dd and#dd.Sections>0 then
M(dd)end
K(not Y)
for dh,di in ab(j.Tabs)do
L(di)end
if not df then
return end
local dh=j:GetTabOrder()
if j.OnTabOrderChanged then
return task.spawn(j.OnTabOrderChanged,dh)end
aE.TabOrder[i.Info.Title]=dh
bs()end
if Y then
return de()end
if dc.releasing then
return end
dc.releasing=de
Z=Z/n.Scale
V.vx,V.vy=af(Z.X,-900,900),af(Z.Y,-900,900)
at"Drop"
am.Wake(V)end
i.EndTabDrag=function()
X(true)end
local Y=false
local function Z()
local _=aE.TabOrder[i.Info.Title]
if Y or aj(_)~="table"then
return end
Y=true
task.defer(function()
Y=false
if not e.Unloaded and not j.OnTabOrderChanged and not j.Ordered then
j:_order(_)end end)end
local function _(dc,dd,de,df)
if aj(dc)=="table"then
return dc end
return{Name=dc,Icon=dd,Description=de,Order=df}end
local function dc(dd)
dd:_info(dd.Name,(dd.ActiveSubTab or dd).Description or dd.Description)end
local function dd(de)
de.Own.Scope.hidden=true
if de.ActiveSubTab then
de.ActiveSubTab.Own.Scope.hidden=true end end
local function de()
task.defer(function()
local df=j.Tabs[1]
if df and not j.ActiveTab and not e.Unloaded then
df:Show()end end)end
local function df()
j.Tabs=r()
i.RefillPill()
y()
K(true)end
local function dg(dh,di)
local dj,dk,dl=dh.Own,nil,nil
dj:Mount(function()
local dm=a("Frame",{Name="Columns",BackgroundTransparency=1,Size=d(1,0,0,0),AutomaticSize=az.Y,LayoutOrder=2},not dh.ParentTab and dh.Frame or nil)
local function dn(dp)
local dq=a("Frame",{Name=dp,BackgroundTransparency=1,AutomaticSize=az.Y},dm)
a("UIListLayout",{Padding=ao(0,g.ColumnGap),SortOrder=Enum.SortOrder.LayoutOrder},dq)
return dq end
dk,dl=dn"Left",dn"Right"
dh.Columns,dh.Left,dh.Right,dh.Sides=dm,dk,dl,{dk,dl}
i.ArrangeColumns(dh)end)
dh.Groupboxes={}
local function dm(dn)
local dp=dn==2 or aj(dn)=="string"and dn:lower()=="right"
return function()
return dp and dl or dk end end
local function dn(dp,dq,dr,ds,dt,du)
return{Side=dp,Name=dq,IconName=dr,Visible=ds,Collapsed=dt,DisableCollapsing=du}end
function dh:AddGroupbox(dp)
local dq=cX(i,dj,dm(dp.Side),dh:NextOrder(),dp)
dh.Groupboxes[dq.Name]=dq
di(dq.Name,dq)
return dq end
function dh:AddLeftGroupbox(...)
return dh:AddGroupbox(dn(1,...))end
function dh:AddRightGroupbox(...)
return dh:AddGroupbox(dn(2,...))end
function dh:AddTabbox(dp)
dp=dp or{}
local dq=ch(i,dj,dm(dp.Side),dh:NextOrder(),dp)
local dr=di(dp.Name or"Tabbox",dq)
if dp.Name then
return dq end
local ds,dt=dq.AddTab,dq.Relist
local function du()
local dv={}
for dw,dx in ab(dq.Tabs)do
if dx.Visible then
ak(dv,dx.Name)end end
dr.Title=table.concat(dv," / ")
if dr.Label then
dr.Label.Text=dr.Title end end
function dq.Relist()
du()
dt()end
function dq:AddTab(...)
local dv,dw=ds(dq,...)
du()
return dv,dw end
return dq end
function dh:AddLeftTabbox(dp)
return dh:AddTabbox{Side=1,Name=dp}end
function dh:AddRightTabbox(dp)
return dh:AddTabbox{Side=2,Name=dp}end
local dp,dq
local function dr(ds)
local function dt()
return if dp.IsNormal then bp()else aa.Warning end
if not dq then
if ds.Visible==false then
return end
local du=a("Frame",{Name="WarningBox",Size=d(1,0,0,0),AutomaticSize=az.Y,LayoutOrder=1,Visible=false},dh.Frame)
f(bG(du,g.CardRadius),{Color=dt,Transparency=function()
return.6 end})
local dv=a("Frame",{BackgroundTransparency=1,Size=d(1,0,0,0),AutomaticSize=az.Y},du)
a("UIPadding",{PaddingTop=ao(0,11),PaddingBottom=ao(0,12),PaddingLeft=ao(0,52),PaddingRight=ao(0,14)},dv)
a3(dv,2)
local dw=f(a("Frame",{Name="Tile",BackgroundTransparency=.8,Position=c(12,12),Size=c(28,28),ZIndex=3},du),{BackgroundColor3=dt})
an(dw,8)
dq={Box=du,Tile=dw}
dq.Title=f(ar(dv,{TextSize=14,Size=d(1,0,0,18),LayoutOrder=1}),{TextColor3="TextPrimary"})
dq.Text=f(ar(dv,{FontFace=aw,TextSize=13,RichText=true,TextWrapped=true,TextTruncate=aI.None,TextYAlignment=Enum.TextYAlignment.Top,Size=d(1,0,0,0),AutomaticSize=az.Y,LayoutOrder=2}),{TextColor3="TextSecondary"})end
local du=if ds.IsNormal then"info"else"triangle-alert"
if dq.Name~=du then
dq.Name=du
if dq.Sign then
dq.Sign:Destroy()end
dq.Sign=aF(dq.Tile,du,nil,17,4)
if dq.Sign then
dq.Sign.Position=ah(.5,.5)
f(dq.Sign,{ImageColor3=dt})else
dq.Sign=f(ar(dq.Tile,{Text=ds.IsNormal and"i"or"!",TextSize=15,TextXAlignment=ap.Center,Size=ah(1,1),ZIndex=4}),{TextColor3=dt})end
dq.Tile.BackgroundColor3=dt()
dq.Box:FindFirstChildOfClass"UIStroke".Color=dt()end
dq.Box.Visible=ds.Visible~=false
dq.Title.Text=ds.Title or"Notice"
dq.Text.Text=ds.Text or""end
function dh:UpdateWarningBox(ds)
local dt=dp~=nil
dp=aY(dp or{},ds)
dp.Visible=(ds or{}).Visible
if dj.Built then
dr(dp)elseif not dt then
dj:Mount(function()
dr(dp)end)end end
function dh:SelectSection(ds)
for dt,du in ab(dh.Sections)do
if du.Name==ds then
dj:Build()
return dh:_select(du)end end end end
local function dh(di,...)
local dj=_(...)
local dk,dl,dm=tostring(dj.Name or"Tab"),dj.Icon,dj.Description
i.EndTabDrag()
local dn=bJ(i)
dn.Name=dk
local dp=bd(i,dn)
dn.Owner,dp.Own=dp,dn
dp.Name,dp.Description=dk,dm
dp.Sections,dp.Open,dp.EffectToken,dp.SlotY={},false,0,0
local dq=not di and dj.SubTabs==true
local function dr()
return j.ActiveTab==dp end
local ds=a("Frame",{Name="Tab_"..dk,AnchorPoint=ad(.5,0),BackgroundTransparency=1,Size=d(1,0,0,g.TabHeight),ZIndex=10},k)
local dt=f(a("TextButton",{Name="Button",BackgroundTransparency=1,Size=d(1,0,0,g.TabHeight),ZIndex=10},ds),{BackgroundColor3="LensTint"})
an(dt,g.TabRadius)
local function du()
return dr()and aJ()or aa.Glyph end
dp.IconImage=aF(dt,dl,dk,g.IconSize+2,11)
if dp.IconImage then
dp.IconImage.Position=d(0,g.RailX,.5,0)
f(dp.IconImage,{ImageColor3=du})
dp.Mark,dp.MarkColor=dp.IconImage,"ImageColor3"else
dp.MarkTile=f(a("Frame",{Name="Icon",AnchorPoint=ad(.5,.5),Position=d(0,g.RailX,.5,0),Size=c(22,22),ZIndex=11},dt),{BackgroundColor3="LensTint",BackgroundTransparency=function()
return dr()and 1 or.9 end})
an(dp.MarkTile,7)
dp.Mark,dp.MarkColor=f(ar(dp.MarkTile,{Text=b.Initial(dk),TextSize=12,TextXAlignment=ap.Center,TextTruncate=aI.None,Size=ah(1,1),ZIndex=12},true),{TextColor3=du}),"TextColor3"end
dp.Label=f(ar(dt,{Name="Label",Text=dk,TextSize=14,Position=c(g.LabelX,0),Size=d(1,-(g.LabelX+28),1,0),ZIndex=11}),{TextColor3=function()
return dr()and aa.TextPrimary or aa.TextSecondary end,FontFace=function()
return dr()and aA.Bold or aA.Medium end})
dp.Fold,dp.Chevron,dp.ChevronParts,dp.ChevronColor=cg(dt,11,function()
return dr()and aa.TextSecondary or aa.TextMuted end)
dp.Chevron.Visible=false
local dv=a("Frame",{Name="Drawer",BackgroundTransparency=1,ClipsDescendants=true,Position=c(0,g.TabHeight),Size=d(1,0,0,0),ZIndex=10},ds)
dp.Entry,dp.Button,dp.Drawer=ds,dt,dv
local dw,dx
local dy,dz=0,nil
function dp:_info(dA,dB)
dn:Build()
local dC=dp.PageTitle
local dD=dB and dB~=""
dC.Text=dA
if i.Phone then
return i.PlaceTitle(dp)end
dC.Position=c(g.PagePadding+4,dD and 9 or 0)
dC.Size=d(1,-(g.PagePadding+g.HeaderReserve),0,dD and 24 or g.PageHeaderHeight)
if dD and not dz then
dz=f(ar(dC.Parent,{FontFace=aw,TextSize=12,Position=c(g.PagePadding+4,33),Size=d(1,-(g.PagePadding+g.HeaderReserve),0,16),ZIndex=6}),{TextColor3="TextMuted"})end
if dz then
dz.Text=dD and dB or""end end
dn:Mount(function()
dw=a("Frame",{Name="Page_"..dk,BackgroundTransparency=1,Size=ah(1,1),Visible=j.ActiveTab==dp,ZIndex=5})
local dA=a("Frame",{Name="Header",BackgroundTransparency=1,Active=true,Size=d(1,0,0,g.PageHeaderHeight),ZIndex=5},dw)
i:BindDrag(dA)
dp.PageTitle=f(ar(dA,{Name="Title",TextSize=20,ZIndex=6}),{TextColor3="TextPrimary"})
dp:_info(dk,dm)
dp.Page=dw
if di=="Custom"then
dp.Container=a("Frame",{BackgroundTransparency=1,Position=c(0,g.PageHeaderHeight),Size=d(1,0,1,-g.PageHeaderHeight),ZIndex=5},dw)
return end
dx=a("ScrollingFrame",{Name="Scroller",BackgroundTransparency=1,Position=c(0,g.PageHeaderHeight),Size=d(1,-4,1,-g.PageHeaderHeight),CanvasSize=d(),AutomaticCanvasSize=az.Y,ScrollBarThickness=3,ScrollBarImageTransparency=.6,ScrollingDirection=Enum.ScrollingDirection.Y,ZIndex=5},dw)
f(dx,{ScrollBarImageColor3="Glyph"})
a("UIPadding",{PaddingTop=ao(0,2),PaddingBottom=ao(0,i.Phone and g.PagePadding or 2),PaddingLeft=ao(0,g.PagePadding),PaddingRight=ao(0,g.PagePadding-4)},dx)
a("UIListLayout",{Padding=ao(0,g.ColumnGap),SortOrder=Enum.SortOrder.LayoutOrder},dx)
dp.Scroller,dp.Frame,dp.Container=dx,dx,dw
if di then
local dB=ay.NewCard(dx,"KeyCard",2)
dp.Frame,dp.Container=dB,dB end
if di or dq then
return end
dx:GetPropertyChangedSignal"CanvasPosition":Connect(function()
if os.clock()<dy or#dp.Sections==0 then
return end
local dB,dC=dx.AbsolutePosition.Y,n.Scale
local dD=dp.Sections[1]
local dE=dD.Box.Card.AbsolutePosition.Y
for dF,dG in ab(dp.Sections)do
local dH=if dG==dp.Sections[1]then dE else dG.Box.Card.AbsolutePosition.Y
if(dH-dB)/dC<=48 and dH>=dE then
dD,dE=dG,dH end end
Q(dp,dD,false)end)end)
dn.Attach=function()
dw.Parent=l end
local function dA(dB)
ac(dx,h.Move,{CanvasPosition=ad(0,af(dx.CanvasPosition.Y+dB,0,ae(0,dx.AbsoluteCanvasSize.Y-dx.AbsoluteSize.Y)))})end
local function dB(dC)
dy=os.clock()+h.Move.Time+.05
dA(dC.Box.Card.AbsolutePosition.Y-dx.AbsolutePosition.Y-2*n.Scale)end
function dp:_reveal(dC,dD)
if not dC or not dx then
return end
local dE,dF=dC.AbsolutePosition.Y-dx.AbsolutePosition.Y,dx.AbsoluteSize.Y
if dE<0 or dE+dC.AbsoluteSize.Y>dF then
dA(dE-dF*.3)end
if not dD then
return end
local dG=a("Frame",{Name="Mark",BackgroundTransparency=1,Position=c(-6,-3),Size=d(1,12,1,6),ZIndex=9},dC)
an(dG,8)
local dH=f(a("UIStroke",{Thickness=1.5,Transparency=1},dG),{Color="Accent"})
ac(dH,h.Enter,{Transparency=.1})
au(1.2,function()
ac(dH,h.Move,{Transparency=1})end)
au(1.2+h.Move.Time,function()
dG:Destroy()end)end
function dp:Show()
if p or dp.Destroyed then
return end
i.Beside(true)
i:HideTooltip()
if j.ActiveTab==dp then
if#dp.Sections>0 and not i.Flat then
if dp.Open then
N(dp)else
M(dp)end
K(true)end
return end
local dC=j.ActiveTab
aL.Release()
if dC and rawget(dC,"Scroller")then
dC.Tall=g.PageHeaderHeight+dC.Scroller.AbsoluteCanvasSize.Y/n.Scale+10 end
dn:Open()
if dp.ActiveSubTab then
dp.ActiveSubTab.Own:Open()end
j.ActiveTab=dp
at"Tab"
for dD,dE in ab(j.Tabs)do
if dE~=dp and dE.Open then
N(dE)end end
if dC then
dd(dC)end
y()
P(dC and dC.Host.Built and dC or nil,dp,dC and table.find(q,dp)<table.find(q,dC)and-1 or 1)
dw.Visible=true
if#dp.Sections>0 and not i.Flat then
M(dp)end
K(true)
if dC then
L(dC)end
L(dp)end
function dp:Hide()
if not dr()then
return end
i.Beside(true)
dd(dp)
j.ActiveTab=nil
if dw then
dw.Visible=false end
if dp.Open then
N(dp)end
df()
L(dp)
de()end
function dp:Update()
local dC=not dp.Off
if dC==dp.Visible and dC then
return end
i.EndTabDrag()
dp.Visible,ds.Visible=dC,dC
if not dC then
dp:Hide()
O:Finish()end
if dp.Destroyed then
aG(q,dp)
if e.Tabs[dk]==dp then
e.Tabs[dk]=nil end end
df()
de()end
function dp:SetOrder(dC)
i.EndTabDrag()
s(q,dp,dC)
df()end
dp:SetTooltip(dj.Tooltip)
dt.MouseEnter:Connect(function()
if j.ActiveTab~=dp and not p then
ac(dt,h.Hover,{BackgroundTransparency=.94})
ac(dp.Label,h.Hover,{TextColor3=aa.TextPrimary})end end)
dt.MouseLeave:Connect(function()
if p and p.tab==dp then
return end
ac(dt,h.Leave,{BackgroundTransparency=1})
if j.ActiveTab~=dp then
ac(dp.Label,h.Leave,{TextColor3=aa.TextSecondary})end
x:SetPressed(false)end)
dt.MouseButton1Down:Connect(function()
if j.ActiveTab==dp and not p then
x:SetPressed(true)end
dn:Build()end)
dt.MouseButton1Up:Connect(function()
x:SetPressed(false)end)
dt.MouseButton1Click:Connect(function()
if dp.SuppressClick then
dp.SuppressClick=false
return end
dp:Show()end)
dt.InputBegan:Connect(function(dC)
if not aQ(dC)or p then
return end
dp.SuppressClick=false
local dD,dE=dC.UserInputType==aH.Touch,dC.Position
local dF,dG,dH=false,false,nil
local function dI()
if p or dG or e.Unloaded or#j.Tabs<2 or not dp.Visible then
return end
dF,dp.SuppressClick=true,true
W(dp)end
if dD then
dH=au(g.DragHold,dI)end
aV(dC,function(dJ)
local dK=dJ-dE
if not dF and not dG and dK.Magnitude>=g.DragSlop then
if dD then
dG=true else
dI()end end
if not dF or not p or p.releasing then
return end
p.dx,p.dy=dK.X/n.Scale,dK.Y/n.Scale
am.Wake(V)end,function(dJ,dK)
if dH then
pcall(task.cancel,dH)end
if not dF or not p then
return end
local dL=p.slot==p.slot0 and os.clock()-p.began<.25
X(dL,dJ,dK)
if dL and not dK then
dp:Show()end end)end)
local function dC(dD)
local dE=a("TextButton",{Name="Sub_"..dD.Name,BackgroundTransparency=1,Position=c(0,g.DrawerPadTop+(dD.Index-1)*g.SubHeight),Size=d(1,0,0,g.SubHeight),ZIndex=11},dv)
dD.Label=f(ar(dE,{Name="Label",Text=dD.Title,FontFace=aw,TextSize=13,TextTransparency=dp.Open and 0 or 1,Position=c(g.LabelX,0),Size=d(1,-(g.LabelX+8),1,0),ZIndex=12}),{TextColor3=function()
return dp.ActiveSection==dD and aa.TextPrimary or aa.TextMuted end})
dE.MouseEnter:Connect(function()
if dp.ActiveSection~=dD then
ac(dD.Label,h.Hover,{TextColor3=aa.TextSecondary})end end)
dE.MouseLeave:Connect(function()
if dp.ActiveSection~=dD then
ac(dD.Label,h.Leave,{TextColor3=aa.TextMuted})end end)
dE.MouseButton1Click:Connect(function()
Q(dp,dD,false)
dB(dD)end)end
local function dD()
local dE=a("Frame",{Name="Bead",BackgroundTransparency=1,Position=c(g.LabelX-12,0),Size=d(1,12-g.LabelX,0,g.BeadHeight),ZIndex=11},dv)
local dF=bb(dE,8,11)
f(dF,{BackgroundTransparency=function()
return dp.Open and t()or 1 end})
return dE,dF end
function dp.BuildDrawer()
if dp.Bead then
return end
local dE,dF=dD()
dp.BeadBody=dF
dp.Bead=bI(dE,dp.BeadBody,b8.Bead)
for dG,dH in ab(dp.Sections)do
dC(dH)end
if dp.ActiveSection then
dp.Bead:SetTarget(E(dp.ActiveSection.Index))
dp.Bead:Snap()end end
local dE={}
local function dF()
if dp.Destroyed then
return end
local dG={}
for dH,dI in ab(dE)do
if dI.Box.Visible then
ak(dG,dI)
dI.Index=#dG end end
dp.Sections=dG
if not table.find(dG,dp.ActiveSection)then
dp.ActiveSection=dG[1]end
dp.Chevron.Visible=#dG>0 and not i.Flat
if dp.Bead then
dv:ClearAllChildren()
dp.Bead=nil
if dp.Open then
dp.BuildDrawer()end end
if i.Shape~="up"then
K(true)end end
local function dG(dH,dI)
local dJ=#dp.Sections+1
local dK={Name=dH,Title=dH,Index=dJ,Box=dI}
ak(dE,dK)
dp:Hold(dI)
function dI.Relist()
if dI.Destroyed then
aG(dE,dK)end
dF()end
if not dI.Visible then
return dK end
ak(dp.Sections,dK)
if dJ==1 then
dp.Chevron.Visible=not i.Flat end
if not dp.ActiveSection then
dp.ActiveSection=dK end
if dp.Bead then
dC(dK)end
if j.ActiveTab==dp and not dp.Open and not i.Flat then
dp.Open=true
dp.BuildDrawer()
dp.Fold(true)
dp.BeadBody.BackgroundTransparency=t()
for dL,dM in ab(dp.Sections)do
dM.Label.TextTransparency=0 end end
if i.Shape~="up"then
K(false)end
return dK end
function dp:_select(dH)
Q(dp,dH,false)
dB(dH)end
if di=="Key"then
function dp:AddKeyBox(dH)
local dI={}
local dJ=dp:AddInput(dI,{Placeholder="Key"})
e.Options[dI]=nil
dp:AddButton("Execute",function()
dH(dJ.Value)end)end elseif dq then
local dH=ch(i,dn,function()
return dx end,2,{},true)
dn:Mount(function()
dH.Track.Position,dH.Track.Size=c(g.PagePadding,g.PageHeaderHeight+2),d(1,-g.PagePadding*2,0,30)
dH.Track.Parent=dw
dx.Position,dx.Size=c(0,g.PageHeaderHeight+44),d(1,-4,1,-g.PageHeaderHeight-44)end)
dp:Hold(dH)
dp.SubTabs=dH.Tabs
function dH.Opened(dI,dJ)
if dJ then
dJ.Own.Scope.hidden=true end
dp.ActiveSubTab=dI
if not dI or dp.Destroyed then
return end
if not dn.Scope.hidden then
dI.Own:Open()end
if not dn.Built then
return end
dx.CanvasPosition=Vector2.zero
dc(dp)end
function dp:AddSubTab(...)
local dI,dJ=_(...),bJ(i)
local dK=dH:AddTab(dI.Name or"Tab",dI.Icon)
dJ.Name,dJ.Owner=dk.."/"..dK.Name,dp
dK.Own,dK.ParentTab,dK.Sections,dK.Description=dJ,dp,{},dI.Description
function dJ.Attach()
dK.Columns.Parent,dK.Scroller=dK.Frame,dx
dK.Frame.UIListLayout.Padding=ao(0,g.ColumnGap)end
dg(dK,function(dL,dM)
local dN={Name=dL,Title=dL,Box=dM}
dM.Within=dK
dK:Hold(dM)
ak(dK.Sections,dN)
function dM.Relist()
if dM.Destroyed then
aG(dK.Sections,dN)end end
return dN end)
function dK:_select(dL)
dK:Show()
dB(dL)end
local dL=dK.Show
function dK:Show()
dL()
if not dr()then
dp:Show()end end
function dK:SetOrder(dM)
s(dH.Tabs,dK,dM)
dH.Arrange()end
dK:SetOrder(tonumber(dI.Order)or#dH.Tabs)
dK:SetTooltip(dI.Tooltip)
if dH.ActiveTab==dK then
dp.ActiveSubTab,dJ.Scope.hidden=dK,dn.Scope.hidden
if not dJ.Scope.hidden then
dJ:Schedule()end
dp:Mount(function()
dc(dp)end)end
return dK end elseif not di then
dg(dp,dG)end
dp.Mover=F(dp)
X(true)
s(q,dp,tonumber(dj.Order)or#q+1)
j.Tabs=r()
e.Tabs[dk]=dp
Z()
if not j.ActiveTab then
j.ActiveTab=dp
dn.Scope.hidden=false
dn:Schedule()
y()end
if i.Shape=="up"then
i.DressTab(dp)end
if i.Slim then
i.SlimTabs()end
K(false)
L(dp,true)
return dp end
function j:AddTab(...)
return dh(nil,...)end
function j:AddKeyTab(...)
return dh("Key",...)end
function j:AddCustomTab(...)
local di=dh("Custom",...)
return di.Container,di end
function j:ShowTabInfo(di,dj)
if j.ActiveTab then
j.ActiveTab:_info(tostring(di),dj)end end
function j:HideTabInfo()
if j.ActiveTab then
dc(j.ActiveTab)end end
function i.SlimTabs()
i.EndTabDrag()
if w then
w.Visible=not i.Slim end
for di,dj in ab(q)do
if dj.Open==i.Slim then
if dj.Open then
N(dj)elseif dj==j.ActiveTab and#dj.Sections>0 then
M(dj)end end
dj.Label.Visible=not i.Slim
dj.Chevron.Visible=not i.Flat and#dj.Sections>0
dj:SetTooltip(dj.Tooltip)end
K(false)end
function i.DressTab(di)
local dj=i.Shape=="up"
local dk,dl=di.Button:FindFirstChild"Icon",di.Label
di.Button.Size=dj and ah(1,1)or d(1,0,0,g.TabHeight)
if dk then
dk.Position=dj and d(.5,0,0,19)or d(0,g.RailX,.5,0)end
bl[dl],dl.TextSize=nil,dj and 11 or 14
if not dj then
a6(dl)end
dl.TextXAlignment=dj and ap.Center or ap.Left
dl.Position=dj and c(1,35)or c(g.LabelX,0)
dl.Size=dj and d(1,-2,0,15)or d(1,-(g.LabelX+20),1,0)
if not dj then
di.Entry.AnchorPoint=ad(.5,0)end end
function i.ArrangeColumns(di)
local dj=di.Columns
if not dj then
return end
local dk,dl=i.Shape=="up",dj:FindFirstChildOfClass"UIListLayout"
if dk and not dl then
a("UIListLayout",{Padding=ao(0,g.ColumnGap),SortOrder=Enum.SortOrder.LayoutOrder},dj)elseif dl and not dk then
dl:Destroy()end
for dm,dn in ab{"Left","Right"}do
local dp=dj[dn]
if dk then
dp.LayoutOrder=dm end
dp.Size=dk and ah(1,0)or d(.5,-g.ColumnGap/2,0,0)
dp.Position=dk and d()or d(dm==1 and 0 or.5,dm==1 and 0 or g.ColumnGap/2,0,0)end end
function i.PlaceTitle(di)
local dj=g.PagePadding+4+(i.TitleIndent or 0)
di.PageTitle.Position=c(dj,0)
di.PageTitle.Size=d(1,-(dj+g.HeaderReserve),0,g.PageHeaderHeight)end
function i.ArrangeTabs()
if p then
i.EndTabDrag()end
local di=i.Shape=="up"
y()
if H then
H.Visible=di end
for dj,dk in ab(q)do
i.DressTab(dk)
dk.Mover:Fresh()
if rawget(dk,"Columns")then
i.ArrangeColumns(dk)end
for dl,dm in ab(dk.SubTabs or{})do
if rawget(dm,"Columns")then
i.ArrangeColumns(dm)end end
if rawget(dk,"PageTitle")then
i.PlaceTitle(dk)end end
K(false)end
function j:GetTabOrder()
local di={}
for dj,dk in ab(q)do
di[dj]=dk.Name end
return di end
function j:SetTabOrder(di)
j.Ordered=true
j:_order(di)end
function j:_order(di)
X(true)
local dj={}
for dk,dl in ab(di)do
for dm,dn in ab(q)do
if dn.Name==dl then
aG(q,dn)
ak(dj,dn)
break end end end
for dk,dl in ab(q)do
ak(dj,dl)end
q=dj
df()end end
do
local i={Tuck={Length=62,Depth=9,Radius=5,Join=9},Rest={Length=104,Depth=40,Radius=15,Join=13},ListWidth=188,ListHead=44,ListFoot=42,ListRow=34,ListRadius=18,ListJoin=16,FloatHeight=42,Magnet=72,Catch=30,Pull=74,TuckAfter=4}
local j={Tuck={Length=66,Depth=11,Radius=6,Join=10},Rest={Length=110,Depth=44,Radius=16,Join=14},ListWidth=196,ListHead=46,ListFoot=38,ListRow=44,ListRadius=18,ListJoin=16,FloatHeight=46,Magnet=72,Catch=34,Pull=84,TuckAfter=4}
local k,l,m,n=bg,a9,bF,aZ
local o={"Top","Right","Bottom","Left"}
local p=ar
local q=.35
local r=.15
function aU.Pill(s)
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
local J=bD(I,17,"ShadowTransparency",1)
local K=a("Frame",{Name="Body",BackgroundColor3=as(1,1,1),Size=ah(1,1),ZIndex=2},I)
local L=aK()
local M=an(K,z.Rest.Radius)
f(a("UIGradient",{Rotation=90},K),{Color=cd})
local N=bS(K,z.Rest.Radius,.8,3)
local O=f(a("UIStroke",{Transparency=bq()},K),{Color="Rim"})
local P={}
for Q=1,2 do
P[Q]=bU(I,3)
P[Q].size=0 end
local Q=a("Frame",{Name="Clip",BackgroundTransparency=1,ClipsDescendants=true,Size=ah(1,1),ZIndex=4},I)
local R=a("Frame",{Name="Inner",BackgroundTransparency=1,Size=ah(1,1)},Q)
local function S(T)
local U=a("Frame",{Name="Signal",BackgroundTransparency=1,AnchorPoint=ad(.5,.5),Size=c(11,11),ZIndex=5},T)
local V={}
for W=0,2 do
for X=0,W do
V[#V+1]={Column=W,Frame=a("Frame",{Position=c(W*4,8-X*4),Size=c(3,3),ZIndex=5},U)}end end
local W
local function X(Y)
for Z,_ in ab(V)do
local dc=_.Column<(W or 0)
local dd,de=if dc then ax.StrengthColor(W)else aa.Glyph,dc and 0 or.65
if Y then
ac(_.Frame,h.Leave,{BackgroundColor3=dd,BackgroundTransparency=de})else
_.Frame.BackgroundColor3,_.Frame.BackgroundTransparency=dd,de end end end
return U,function(Y,Z)
if Y==W and not Z then
return end
local _=W~=nil and not Z
W=Y
X(_)end end
local T=a("Frame",{Name="Face",BackgroundTransparency=1,AnchorPoint=ad(.5,.5),Position=ah(.5,.5),Size=ah(1,1),ZIndex=5},R)
local U=bH(T,5,28,28)
local V=f(a("ImageLabel",{Name="Icon",BackgroundTransparency=1,AnchorPoint=ad(.5,.5),Position=ah(.5,.5),Size=c(18,18),ScaleType=Enum.ScaleType.Fit,ZIndex=6},U),{ImageColor3=aJ})
local W=f(t(U,{Name="Letter",TextSize=14,Size=ah(1,1),TextXAlignment=ap.Center,ZIndex=6}),{TextColor3=aJ})
local X=a("Frame",{Name="Stats",BackgroundTransparency=1,AnchorPoint=ad(.5,.5),Position=ah(.5,.5),Size=ah(1,1),ZIndex=5},T)
local Y,Z=S(X)
local _=f(t(X,{Name="Ping",Text="--",TextSize=13,AnchorPoint=ad(.5,.5),Size=c(36,16),TextXAlignment=ap.Center,TextTruncate=aI.None,ZIndex=5}),{TextColor3="TextPrimary"})
local dc=f(t(T,{Name="Label",Text=y,TextSize=14,AnchorPoint=ad(0,.5),Position=d(0,45,.5,0),Size=d(1,-116,0,20),Visible=false,ZIndex=5}),{TextColor3="TextPrimary"})
local dd,de
local function df()
dd=ai(180,math.ceil(aD(y,14,Enum.Font.GothamBold)/a0()*1.06)+4)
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
dp.Tween=ac(dp.Scale,h.Press,{Scale=dp.Small})
au(h.Press.Time,function()
if dq==dp.Token then
dp.Frame.Visible=false end end)else
au(dm and h.Press.Time or 0,function()
if dq~=dp.Token then
return end
dp.Frame.Visible=true
dp.Tween=ac(dp.Scale,h.Enter,{Scale=1})end)end end
local dk={}
for dl=1,3 do
dk[dl]=a("Frame",{AnchorPoint=ad(.5,.5),Size=c(3,3),ZIndex=5},dg)
an(dk[dl],1)end
local dl=a("TextButton",{Name="Hitbox",BackgroundTransparency=1,ZIndex=6},I)
local dm
local function dn(dp)
local dq=ax.Strength(ax.Ping)
local dr=ax.Ping and tostring(ag(ax.Ping+.5))or"--"
if E.mode=="Tuck"then
if dq~=E.sliverShown or dp then
E.sliverShown=dq
for ds,dt in ab(dk)do
dt.BackgroundColor3=if ds<=ae(1,dq)then ax.StrengthColor(dq)else aa.Glyph
dt.BackgroundTransparency=ds<=ae(1,dq)and 0 or.6 end end
return end
Z(dq,dp)
if _.Text~=dr then
_.Text=dr end
if dm and E.mode=="List"then
dm.Refresh(dq,dr,dp)end end
f(dg,{BackgroundColor3=function()
task.defer(function()
if not e.Unloaded and I.Visible then
dn(true)end end)
return bp()end})
local dp,dq=ad(1,1),{0,0,0,0}
local function dr()
G=b.ScaleFor(z.ListWidth+24,260)
H.Scale=G
dp=F.AbsoluteSize
local ds,dt=s.ScreenGui.AbsolutePosition,F.AbsolutePosition
local du=dt+dp-(ds+s.ScreenGui.AbsoluteSize)
dq={ds.Y-dt.Y-10,du.X-10,du.Y-10,ds.X-dt.X-10}
for dv,dw in ab(dq)do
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
if e.IsMobile then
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
dG,dH=e.CornerRadius*dK,0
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
local dP,dQ=self.s-self.sGoal,dJ and av.Grip or self.glide or av.Glide
if al(dP)>.3 or al(self.sSpeed)>4 then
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
if al(dT)>.15 or al(dD[dS])>3 then
local dU=if dS<=2 then dT<0 else dT>0
dC[dS],dD[dS]=am.Solve(dC[dS],dD[dS],dE[dS],dU and not dR and av.Quick or av.Move,1,dN)
dO=true else
dC[dS],dD[dS]=dE[dS],0 end end
if al(dG-dF)>.1 then
dF+=(dG-dF)*(1-math.exp(-18*dN))
dO=true else
dF=dG end
for dS,dT in ab(P)do
local dU=dT.want or 0
if al(dU-dT.size)>.2 then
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
L(M,"CornerRadius",ao(0,dU))
L(N,"SliceScale",ae(dU,1)/g.SliceBaseRadius)
local d_=af(dU*1.3,12,28)
L(J,"SliceScale",d_/g.GlowRingInset)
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
for d5,d6 in ab(P)do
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
local d5=dK and self.mode~="Window"and al(self.s-self.sGoal)<3 and al(self.sSpeed)<40
for d6=1,4 do
d5=d5 and al(dC[d6]-dE[d6])<2 end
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
dS[dU]=ac(dU,h.Hover,{Position=dV})else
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
for d5,d6 in ab(dk)do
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
local d5=dX and(e.IsMobile and 34 or 6)or 0
L(dl,"Position",c(-d5,-d5))
L(dl,"Size",d(1,d5*2,1,d5*2))
L(dl,"Visible",not dW and dV~="Window")
ax.CountFrames("pill",dW)end
E.Layout=dU
local dV
local function dW()
dR(dP)
dP=au(z.TuckAfter,function()
if not e.Unloaded and E.mode=="Rest"and E.docked and not E.press and not E.near then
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
return(ad(dZ.X,dZ.Y)-F.AbsolutePosition)/G end
local function dZ()
local d_=a("Frame",{Name="List",BackgroundTransparency=1,Visible=false,ZIndex=6},R)
local d0=a("TextButton",{Name="Head",BackgroundTransparency=1,Size=d(1,0,0,z.ListHead),ZIndex=6},d_)
local d1=f(t(d0,{Text=y,TextSize=14,Position=c(18,2),Size=d(1,-52,1,0),ZIndex=7}),{TextColor3="TextPrimary"})
local d2,d3=cR(d0,7)
d2.Position=d(1,-22,.5,2)
for d4,d5 in ab(d3)do
f(d5,{BackgroundColor3="TextMuted"})end
local d4=a("ScrollingFrame",{Name="Rows",BackgroundTransparency=1,ScrollBarThickness=0,ScrollingDirection=Enum.ScrollingDirection.Y,Position=c(0,z.ListHead),Size=d(1,0,1,-z.ListHead-z.ListFoot),CanvasSize=d(),ZIndex=6},d_)
local d5=a("Frame",{Name="Foot",BackgroundTransparency=1,AnchorPoint=ad(0,1),Position=d(0,0,1,-4),Size=d(1,0,0,26),ZIndex=6},d_)
f(a("Frame",{Name="Line",Position=c(18,-5),Size=d(1,-36,0,1),BackgroundTransparency=.86,ZIndex=6},d5),{BackgroundColor3="Rim"})
local d6,d7=S(d5)
d6.Position=d(0,23,.5,0)
local function d8(d9,ea,eb,ec,ed)
return f(t(d5,{TextSize=12,FontFace=ed,AnchorPoint=ad(ea,0),Position=d9,Size=d(0,56,1,0),TextXAlignment=eb,TextTruncate=aI.None,ZIndex=7}),{TextColor3=ec})end
local d9=d8(c(35,0),0,ap.Left,"TextPrimary",bj)
local ea=d8(d(.5,14,0,0),.5,ap.Center,"TextSecondary",aw)
local eb=d8(d(1,-18,0,0),1,ap.Right,"TextSecondary",aw)
local ec={Frame=d_,Title=d1}
function ec.Refresh(ed,ee,ef)
d7(ed,ef)
local eg=ax.Clock(os.clock()-ax.SessionStart):gsub("^00:","")
for eh,ei in pairs{[d9]=ee.." ms",[ea]=(ax.Fps>0 and ax.Fps or"--").." fps",[eb]=eg}do
if eh.Text~=ei then
eh.Text=ei end end end
local ed={}
function ec.Fill()
for ee,ef in ab(u.Tabs)do
local eg=ed[ef]
if not eg then
eg={}
eg.Button=a("TextButton",{Name="Tab_"..ef.Name,BackgroundTransparency=1,Size=d(1,0,0,z.ListRow),ZIndex=6},d4)
eg.Plate=f(a("Frame",{Position=c(9,1),Size=d(1,-18,1,-2),BackgroundTransparency=1,ZIndex=6},eg.Button),{BackgroundColor3="LensTint"})
an(eg.Plate,9)
eg.Tile=bH(eg.Button,6,24,24,7)
eg.Tile.Position=d(0,27,.5,0)
eg.Open=bb(eg.Plate,9,6,true)
local eh=function()
return u.ActiveTab==ef and aJ()or aa.TextSecondary end
if ef.IconImage then
eg.Glyph=f(a("ImageLabel",{AnchorPoint=ad(.5,.5),Position=d(0,27,.5,0),Size=c(17,17),BackgroundTransparency=1,Image=ef.IconImage.Image,ImageRectOffset=ef.IconImage.ImageRectOffset,ImageRectSize=ef.IconImage.ImageRectSize,ScaleType=Enum.ScaleType.Fit,ZIndex=7},eg.Button),{ImageColor3=eh})else
eg.Mark=f(a("Frame",{AnchorPoint=ad(.5,.5),Position=d(0,27,.5,0),Size=c(22,22),BackgroundTransparency=.9,ZIndex=6},eg.Button),{BackgroundColor3="LensTint"})
an(eg.Mark,7)
eg.Glyph=f(t(eg.Button,{Text=b.Initial(ef.Name),TextSize=12,AnchorPoint=ad(.5,.5),Position=d(0,27,.5,0),Size=c(20,20),TextXAlignment=ap.Center,ZIndex=7}),{TextColor3=eh})end
eg.Label=f(t(eg.Button,{Text=ef.Name,FontFace=aw,TextSize=e.IsMobile and 15 or 13,Position=c(47,0),Size=d(1,-63,1,0),ZIndex=7}),{FontFace=function()
return u.ActiveTab==ef and aA.Bold or aA.Medium end,TextColor3=function()
return u.ActiveTab==ef and aa.TextPrimary or aa.TextSecondary end})
function eg.Light(ei)
if ei then
at"Hover"end
if u.ActiveTab==ef then
return end
ac(eg.Plate,ei and h.Hover or h.Leave,{BackgroundTransparency=ei and.92 or 1})end
eg.Button.MouseEnter:Connect(function()
if not dJ then
eg.Light(true)end end)
eg.Button.MouseLeave:Connect(function()
if not dJ then
eg.Light(false)end end)
function eg.Pick()
if u.ActiveTab~=ef then
ef:Show()end
e:Toggle(true)end
eg.Button.MouseButton1Click:Connect(eg.Pick)
ed[ef]=eg end
local eh=u.ActiveTab==ef
eg.Button.Position=c(0,(ee-1)*z.ListRow)
eg.Plate.BackgroundTransparency=1
eg.Open.Visible,eg.Tile.Visible=eh,eh
if eg.Mark then
eg.Mark.Visible=not eh end
eg.Label.FontFace=eh and aA.Bold or aA.Medium
eg.Label.TextColor3=eh and aa.TextPrimary or aa.TextSecondary
eg.Glyph[ef.IconImage and"ImageColor3"or"TextColor3"]=eh and aJ()or aa.TextSecondary end
for ee,ef in pairs(ed)do
if not table.find(u.Tabs,ee)then
ef.Button:Destroy()
ed[ee]=nil end end
d4.CanvasSize=c(0,#u.Tabs*z.ListRow)
d4.CanvasPosition=ad(0,ae(0,(table.find(u.Tabs,u.ActiveTab)or 1)-3)*z.ListRow*G)end
d0.InputBegan:Connect(function(ee)
dX(ee)end)
d5.InputBegan:Connect(function(ee)
dX(ee)end)
d0.MouseButton1Click:Connect(function()
if not E.carried then
e:Toggle(true)end end)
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
if not aQ(eh)and eh.UserInputType~=aH.MouseButton2 or dJ or E.mode~="List"then
return end
local ei=dY(eh.Position)
if ei.X<dE[1]or ei.X>dE[3]or ei.Y<dE[2]or ei.Y>dE[4]then
dV"Rest"end end)or nil end
return ec end
function E.Fill()
dm.Fill()
dm.Frame.Size=c(z.ListWidth,dB())
dO()end
function E.OpenList()
if E.mode=="List"or E.mode=="Window"or E.mode=="Hidden"then
return end
if not dm then
dm=dZ()
di("List",dm.Frame,.94)end
E.Fill()
local d_=dv(E.s)
local d0=dm.Frame
local d1=not E.docked or d_%2==1
d0.AnchorPoint=ad(if d_==n and E.docked then 1 elseif d1 then.5 else 0,if d_==k and E.docked then 1 elseif d1 and E.docked then 0 else.5)
d0.Position=ah(d0.AnchorPoint.X,d0.AnchorPoint.Y)
dR(dP)
E.near,dK=false,nil
at"Open"
dV"List"
task.defer(function()
if E.mode=="List"then
dm.Watch(true)end end)end
local function d_()
return ad((dC[1]+dC[3])/2,(dC[2]+dC[4])/2)end
local function d0()
local d1,d2=dv(E.sGoal)
aE.Pill=if E.docked then string.format("%s:%.4f",o[d1],d2/ds(d1))else string.format("Float:%.4f:%.4f",E.at.X/dp.X,E.at.Y/dp.Y)
bs()end
local d1={ad(1,0),ad(0,1),ad(-1,0),ad(0,-1)}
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
E.glide=av.Glide
E.sSpeed,E.sGoal=0,d7
if d8*d6>0 then
local d9=af(al(d6/d8),1/r,math.sqrt(av.Move))
E.glide,E.sSpeed=d9*d9,af(d6,-al(d9*d8),al(d9*d8))end
at"Drop"else
local d6=d5*r
if d6.Magnitude>260 then
d6=d6.Unit*260 end
E.at+=d6
dI()
E.at=ad((dE[1]+dE[3])/2,(dE[2]+dE[4])/2)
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
if d5.UserInputType==aH.MouseButton2 and not d6 then
return E.OpenList()end
if not aQ(d5)then
return end
local d7=d5.UserInputType==aH.Touch
local d8=dY(d5.Position)
dJ={moved=false}
local d9=dJ
E.press,E.carried=dJ,false
E.sGoal,E.sSpeed=E.s,0
dO()
dR(dQ)
if not d6 then
dQ=au(q,function()
if dJ~=d9 or d9.moved or e.Unloaded then
return end
E.OpenList()
d9.list=E.mode=="List"end)end
aV(d5,function(ea)
if dJ~=d9 or E.mode=="Window"or E.mode=="Hidden"then
return end
local eb=dY(ea)
if d9.list then
d9.moved=d9.moved or(eb-d8).Magnitude>10
if d9.moved then
dm.Point(eb)end
return end
if not d9.moved then
if(eb-d8).Magnitude<(d7 and 10 or g.TapSlop)then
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
if e.Unloaded or E.mode=="Window"or E.mode=="Hidden"then
return end
dO()
if d9.list and not eb then
dm.LetGo()end
if d9.moved and not d9.list then
d4(ea)elseif not(eb or d6 or d9.list)then
e:Toggle(true)elseif E.mode=="Drag"then
d4(Vector2.zero)end end)end
dl.InputBegan:Connect(dX)
dl.MouseEnter:Connect(function()
if aN:GetLastInputType()==aH.Touch then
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
ax.OnTick(function()
if I.Visible and E.mode~="Window"and E.mode~="Drag"then
dn()end end)
local d5={}
local function d6(d7,d8)
for d9,ea in ab(d5)do
ea:Cancel()end
aB(d5)
for d9,ea in ab{{K,"BackgroundTransparency",0},{O,"Transparency",bq()},{N,"ImageTransparency",.8},{J,"ImageTransparency",aa.ShadowTransparency}}do
local eb=1-(1-ea[3])*d7
if d8 then
ak(d5,ac(ea[1],d8,{[ea[2]]=eb}))else
ea[1][ea[2]]=eb end end end
local function d7()
dI()
for d8=1,4 do
dC[d8],dD[d8]=dE[d8],0 end
dF=dG
E:Render()end
local function d8()
dr()
local d9,ea,eb=tostring(aE.Pill):match"^(%a+):([%d%.]+):?([%d%.]*)$"
ea,eb=tonumber(ea),tonumber(eb)
if d9=="Float"and ea and eb then
E.docked,E.at=false,ad(af(ea,0,1)*dp.X,af(eb,0,1)*dp.Y)
E.s=dt(l)+dp.Y/2 else
local ec=table.find(o,d9)or(e.IsMobile and x.MobileButtonsSide=="Left"and n or l)
local ed=table.find(o,d9)and ea or(e.IsMobile and.38 or.46)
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
d6(1,h.Press)
au(h.Press.Time,d9)end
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
d6(0,h.Hover)
local ed=B
au(h.Hover.Time,function()
if ed~=B or self.mode~="Window"then
return end
self:Hide()end)end end
function E:Hide()
dR(dP)
dR(dQ)
if dm then
dm.Watch(false)end
ax.CountFrames("pill",false)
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
self.at=ad(ec*dp.X,ed*dp.Y)end
if self.mode=="List"then
dV"Rest"end
if self.mode~="Hidden"then
d7()end end
e:OnUnload(function()
dR(dP)
dR(dQ)
if dm then
dm.Watch(false)end
F:Destroy()end)
s.ScreenGui:GetPropertyChangedSignal"DisplayOrder":Connect(function()
F.DisplayOrder=s.ScreenGui.DisplayOrder+1 end)
bQ(F)
d8()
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
function s.RefillPill()
if C and C.mode=="List"then
C.Fill()end end
function s.RetitlePill(F)
if x.BubbleText then
return end
y=F~=""and F or"Menu"
if C then
C:Retitle()end end
local F
function s.PillWindowRect(G,H)
local I,J,K=v.Position,v.Size,bL.CurrentCamera and bL.CurrentCamera.ViewportSize
if not F or F.At~=I or F.Extent~=J or F.Screen~=K or F.DPI~=e.DPIScale then
local L=v.AbsolutePosition+v.AbsoluteSize/2-G.AbsolutePosition
local M=s:FitScale()
F={At=I,Extent=J,Screen=K,DPI=e.DPIScale,Middle=L,Scale=M}end
local L=F.Scale/H
local M,N=F.Middle/H,ad(J.X.Offset,J.Y.Offset)*L/2
return M.X-N.X,M.Y-N.Y,M.X+N.X,M.Y+N.Y,L end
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
function aU.Search(o,p)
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
for A,B in ab(q.Tabs)do
z(B.Name,"Tab",0,B,function()
t(B)end)
local function C(D,E)
for F,G in ab(D.Sections)do
if not G.Box.Tabs and G.Box.Visible then
z(G.Title,E,1,B,function()
t(B,G.Box)end)end end end
C(B,B.Name)
for D,E in ab(B.SubTabs or{})do
if E.Visible then
z(E.Name,B.Name,0,B,function()
E:Show()end)
C(E,B.Name.."  /  "..E.Name)end end end
local A
for B,C in ab(o.Found)do
local D,E,F=C[1],r(C[2])
local G,H=E and s(E),C[2]
local I=D.Type=="KeyPicker"and D.Text==A
A=D.Text or A
if G and not I and D.Text and D.Text~=""and D.Visible~=false then
z(D.Text,G.Name..(E.Name and E~=G and"  /  "..E.Name or""),2,G,function()
t(G,H,function()
return(F or D).Holder end)end)end end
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
br(y,12,40)
local z=af(ag((o:PlacePopup(y,p,8,x)-n-4)/k),1,l)
local A=aF(y,"search",nil,15,3)
if A then
A.Position=c(25,j/2)
f(A,{ImageColor3="TextMuted"})end
f(a("Frame",{Position=c(12,j),Size=d(1,-24,0,1),BackgroundTransparency=.82,ZIndex=3},y),{BackgroundColor3="Rim"})
local B=f(a("TextBox",{Name="Search",BackgroundTransparency=1,Position=c(47,0),Size=d(1,-59,0,j),Text="",PlaceholderText="Search the menu",TextSize=14,TextXAlignment=ap.Left,ClearTextOnFocus=false,ZIndex=3},y),{TextColor3="TextPrimary",PlaceholderColor3="TextMuted",FontFace=a8.Medium.FontFace})
a6(B)
local C=a("ScrollingFrame",{Name="Results",BackgroundTransparency=1,Position=c(0,n),Size=d(1,0,0,k),CanvasSize=d(),ScrollBarThickness=2,ScrollingDirection=Enum.ScrollingDirection.Y,ZIndex=2},y)
f(C,{ScrollBarImageColor3="Accent"})
local D=f(ar(C,{FontFace=aw,TextSize=13,TextXAlignment=ap.Center,Size=d(1,0,0,k-2),ZIndex=3}),{TextColor3="TextMuted"})
local E,F,G={},{},aK()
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
local P=bb(O,8,2)
P.Position,P.Size=d(.5,0,.5,-1),d(1,0,1,-2)
bH(O,3,26,26).Position=N
if not e.IsMobile then
local Q=aD("Enter",11,Enum.Font.GothamBold)+14
M-=Q+6
local R=f(ar(O,{Name="Enter",Text="Enter",TextSize=11,TextXAlignment=ap.Center,BackgroundTransparency=.84,AnchorPoint=ad(1,.5),Position=d(1,-9,.5,-1),Size=c(Q,20),ZIndex=4}),{BackgroundColor3="LensTint",TextColor3="TextSecondary"})
an(R,6)end else
local P=f(a("Frame",{Size=d(1,0,1,-2),BackgroundTransparency=1,ZIndex=2},O),{BackgroundColor3="LensTint"})
an(P,8)
O.MouseEnter:Connect(function()
ac(P,h.Hover,{BackgroundTransparency=.92})end)
O.MouseLeave:Connect(function()
ac(P,h.Leave,{BackgroundTransparency=1})end)end
local P=L and aJ or"TextSecondary"
local function Q(R,S,T,U)
return f(ar(O,{FontFace=aw,TextSize=R,Position=c(41,S),Size=c(M,T),ZIndex=4}),{TextColor3=U})end
K={Button=O,Name=Q(13,4,16,"TextPrimary"),Path=Q(11,20,14,"TextMuted")}
K.Letter=f(ar(O,{TextSize=12,TextXAlignment=ap.Center,Position=c(9,9),Size=c(20,20),ZIndex=4}),{TextColor3=P})
K.Icon=f(a("ImageLabel",{Name="Icon",BackgroundTransparency=1,AnchorPoint=ad(.5,.5),Position=N,Size=c(17,17),ScaleType=Enum.ScaleType.Fit,ZIndex=4},O),{ImageColor3=P})
O.MouseButton1Click:Connect(function()
H(J)end)
E[J]=K
return K end
local J=h.Pour(o,y,p,i,x,true)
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
local l=i-j*2
function b.Answer(m,n,o)
local p=o.Main
local function q()
return if p then 0 elseif o.Bare then 1 else b.Button.Clear(o)end
local r=if p then.6 elseif o.Bare then 1 else b.Button.Rim(o)
local s=f(a("TextButton",{Name="Answer",ZIndex=3},m),{BackgroundColor3=function()
return p and as(1,1,1)or b.Button.Color(o)end,BackgroundTransparency=q})
aq.Corner(s,9,"ButtonCorner",9)
f(a("UIGradient",{},s),p and{Color=a7}or a4("Buttons",90))
local t=f(aq.Border(s,r),{Color=o.Risky and"Danger"or p and"Accent"or"Rim"})
local u=f(ar(s,{Text=tostring(n),TextSize=13,TextXAlignment=ap.Center,Position=c(6,0),Size=d(1,-12,1,0),ZIndex=4}),{TextColor3=function()
return p and aJ()or b.Button.Text(o)end,TextTransparency=function()
return o.Off and.55 or 0 end})
s.MouseEnter:Connect(function()
if o.Off then
return end
ac(s,h.Hover,{BackgroundTransparency=ae(0,q()-.1)})
ac(t,h.Hover,{Transparency=.15})
at"Hover"end)
s.MouseLeave:Connect(function()
ac(s,h.Leave,{BackgroundTransparency=q()})
ac(t,h.Leave,{Transparency=r})end)
return s,u end
function b.Variant(m)
return{Risky=m=="Destructive",Main=(m or"Primary")=="Primary",Bare=m=="Ghost"}end
function aU.Dialog(m)
local n=m.Window
local o={}
function m.AskAgain()
local p=e.Toggled and not m.MustAnswer and table.remove(o)
if p then
p._again()end end
function m:Ask(p,q,r,s,t)
p=table.clone(p)
local u=r and e.Dialogues[r]
if u and u~=s then
u:Dismiss()end
local v,w,x={},true,nil
local y=self.Level
local z=a("Frame",{Name="Dialog",Size=c(i,0),ClipsDescendants=true})
local A=z
br(z,12,40)
local function B()
return p.TitleColor or aa.TextPrimary end
local C=p.Icon and aF(z,p.Icon,nil,18,3)
local D=C and 26 or 0
if C then
C.Position=c(j+9,j+10)
f(C,{ImageColor3=B})end
local function E(F,G,H,I,J)
return f(ar(z,{Name=F,Text=tostring(G),FontFace=I,TextSize=H,RichText=F=="Description",TextWrapped=true,TextTruncate=aI.None,TextYAlignment=Enum.TextYAlignment.Top,AutomaticSize=az.Y,ZIndex=3}),{TextColor3=J})end
local F=E("Title",p.Title or"Are you sure?",15,nil,B)
F.Position,F.Size=c(j+D,j),c(l-D,0)
local G=E("Description",p.Description or p.Text or"",13,aw,function()
return p.DescriptionColor or aa.TextSecondary end)
G.Size=c(l,0)
local function H(I,J)
local K=#v>0 and 16+k or 0
G.Visible=G.Text~=""
if G.Visible then
local L=m.Holder.Size.Y.Offset-16-j*2-I-8-K
if J>L then
J,G.AutomaticSize,G.TextTruncate,G.Size=L,az.None,aI.AtEnd,c(l,L)end
G.Position=c(j,j+I+8)
I+=8+J end
return j+I+K+j end
local function I(J)
return ag(ae(8,(m.Holder.Size.Y.Offset-J)/2))end
local function J()
if not x or not w then
return end
local K=m.Scale.Scale
local L=ag(H(F.AbsoluteSize.Y/K,G.AbsoluteSize.Y/K)+.5)
x.Fit(L,not q and I(L)or nil)end
local function K()
table.sort(v,function(L,M)
return if L.Order==M.Order then tostring(L.Key)<tostring(M.Key)else L.Order<M.Order end)
for L,M in ab(v)do
local N,O=ag((L-1)*(l+8)/#v),ag(L*(l+8)/#v)-8
M.Button.AnchorPoint,M.Button.Position,M.Button.Size=ad(0,1),d(0,j+N,1,-j),c(O-N,k)end
J()end
s=s or{}
local function L(M,N)
for O,P in ab(v)do
if P.Key==M then
return N(P)end end end
function s._again()
m:Ask(p,nil,r,s,v)end
function s:Dismiss()
aG(o,s)
s.Destroyed=true
if r and e.Dialogues[r]==s then
e.Dialogues[r]=nil end
if w then
w=false
m:ClosePopup(y)
m.AskAgain()end end
function s:SetTitle(M)
p.Title=M
F.Text=tostring(M)end
function s:SetDescription(M)
p.Description=M or""
G.Text,G.AutomaticSize,G.TextTruncate,G.Size=tostring(M or""),az.Y,aI.None,c(l,0)
J()end
function s:RemoveFooterButton(M)
L(M,function(N)
N.Button:Destroy()
aG(v,N)
K()end)end
function s:SetButtonDisabled(M,N)
L(M,function(O)
O.Look.Off=N
ac(O.Label,h.Hover,{TextTransparency=N and.55 or 0})end)end
function s:SetButtonOrder(M,N)
L(M,function(O)
O.Order=N
K()end)end
local function M(N,O,P,Q,R,S)
s:RemoveFooterButton(N)
local T,U=b.Answer(A,P,Q)
ak(v,{Key=N,Order=O,Button=T,Label=U,Text=P,Look=Q,Run=R})
T.MouseButton1Click:Connect(function()
if Q.Off then
return end
at"Press"
if p.AutoDismiss~=false then
s:Dismiss()end
e:SafeCallback(R,s)end)
if S and S>0 then
s:SetButtonDisabled(N,true)
au(S,function()
if not s.Destroyed then
s:SetButtonDisabled(N,false)end end)end
K()end
function s:AddFooterButton(N,O)
M(N,O.Order or 0,O.Title or N,b.Variant(O.Variant),O.Callback,O.WaitTime)end
if t then
for N,O in ab(t)do
M(O.Key,O.Order,O.Text,O.Look,O.Run)end elseif p.FooterButtons then
for N,O in pairs(p.FooterButtons)do
s:AddFooterButton(O.Id or N,O)end else
for N,O in ab(p.Buttons or r and not p.Func and{}or{"Cancel",{Text="OK",Func=p.Func,Primary=true}})do
if aj(O)=="string"then
O={Text=O}end
M(N,N,O.Text or O[1]or"OK",{Risky=O.Risky,Main=O.Primary and not O.Risky},O.Func or O.Callback)end end
local N=H(cm(F.Text,15,l-D),cm(G.Text,13,l))
local O=q
if O then
m:PlacePopup(z,O,8,N)else
z.Position=c(ag((m.Holder.Size.X.Offset-i)/2),I(N))
O=a("Frame",{Name="Middle",BackgroundTransparency=1,AnchorPoint=ad(.5,.5),Position=d(.5,0,0,z.Position.Y.Offset+N/2),Size=c(80,2)},m.Holder)end
x=h.Pour(m,z,O,i,N,true)
A=z.Inner
for P,Q in ab{F,G}do
Q:GetPropertyChangedSignal"AbsoluteSize":Connect(J)end
local P=a("TextButton",{Name="Shade",BackgroundColor3=as(),BackgroundTransparency=1,Size=ah(1,1),ZIndex=0},x.Shell)
an(P,e.CornerRadius)
ac(P,h.Enter,{BackgroundTransparency=.55})
local Q=p.Dismissable==false or p.OutsideClickDismiss==false
P.MouseButton1Click:Connect(function()
if not Q then
s:Dismiss()end end)
at(p.Risky and"Warning"or"Ask")
m:OpenPopup(x.Shell,function()
local R=w
w,m.MustAnswer,e.ActiveDialog=false,false,nil
if R then
if Q then
ak(o,s)else
s:Dismiss()end end
if O~=q then
au(h.Move.Time,function()
O:Destroy()end)end
ac(P,h.Exit,{BackgroundTransparency=1})
x.Close()end,Q,y)
m.MustAnswer,e.ActiveDialog=Q,s
if r then
e.Dialogues[r]=s end
return s end
function n:AddDialog(p,q)
if not e.Toggled then
e:Toggle(true)end
if aj(p)=="table"then
return m:Ask(p)end
return m:Ask(q or{},nil,p)end end end
do
local i,j,k=48,16,220
local l={FontFace=aw,TextWrapped=true,TextTruncate=aI.None,AutomaticSize=az.Y,Size=ah(1,0)}
local m={Title="FishyUI",IconSize=c(30,30),LoadingIconTweenTime=1,CurrentStep=0,TotalSteps=10,ShowSidebar=false,AutoResizeHeight=false,AlwaysOnTop=true,WindowWidth=450,WindowHeight=275,ContentWidth=450,SidebarWidth=250,IsError=false,Destroyed=false}
function e:CreateLoading(n)
if self.ActiveLoading then
warn"[FishyUI] there is a loading screen already"
return self.ActiveLoading end
cY(self)
local o=aY(m,n)
o.BaseWindowHeight,o.WindowErrorHeight=o.WindowHeight,o.WindowHeight
local p={Info=o,Window={}}
local q,r,s,t=cZ(p,"Loading",b.Current.set.WindowCorner or self.CornerRadius,o.AlwaysOnTop)
o.ScreenGui=q
r.Position,r.Visible,t.Active,s.Scale=ah(.5,.5),true,true,.9
aU.Dialog(p)
local function u(v,w,x)
return a("Frame",{Name=v,BackgroundTransparency=1,LayoutOrder=x,ZIndex=3},w)end
local function v(w,x,y,z)
local A=b0(x)
return A and e:CreateIcon(A,{AnchorPoint=ad(.5,.5),Position=ah(.5,.5),Size=y,ImageColor3=function()
return z or A.IconName and aa.Accent or as(1,1,1)end},false,w)end
local w,x=u("TopBar",t),j
w.Active=true
w.InputBegan:Connect(function(y)
if not aQ(y)then
return end
local z,A=y.Position,r.Position
aV(y,function(B)
r.Position=A+c(B.X-z.X,B.Y-z.Y)end)end)
local y=v(w,o.Icon,o.IconSize)
if y then
local z=o.IconSize.X.Offset
y.Position,x=d(0,j+z/2,.5,0),j+z+10 end
f(ar(w,{Text=o.Title,TextSize=16,Position=c(x,0),Size=d(1,-x-j,1,0)}),{TextColor3="TextPrimary"})
f(a("Frame",{Position=d(0,j,1,0),Size=d(1,-j*2,0,1),BackgroundTransparency=.82},w),{BackgroundColor3="Rim"})
local function z(A,B,C)
local D=u("Page",t)
D.Position=c(j,A)
return D,a3(D,B),function(E,F,G,H)
return f(ar(D,aY(l,{LayoutOrder=E,TextSize=F,TextXAlignment=C,FontFace=H or aw})),{TextColor3=G})end end
local A,B,C=z(i,12,ap.Center)
B.VerticalAlignment=Enum.VerticalAlignment.Center
local D=u("IconHolder",A,1)
D.Size=c(64,64)
local E,F=C(2,16,"TextPrimary",bj),C(3,13,"TextSecondary")
E.Visible,F.Visible=false,false
local G,H=u("Steps",A,4),aK()
local I,J=b.Bar(G,1,"TextMuted",H),b.Bar(G,2,"Accent",H)
local K=C(5,12,"TextMuted")
local L,M,N=z(i+j,8,ap.Left)
L.Visible=false
N(1,16,"Danger",bj).Text="Error"
local O,P=N(2,13,"TextSecondary"),u("Buttons",L,3)
P.Size,P.AutomaticSize=ah(1,0),az.Y
local Q
local function R()
if Q then
Q:Cancel()end
D:ClearAllChildren()
local S=o.LoadingIconColor
local T=v(D,o.LoadingIcon,ah(1,1),S)
if not T then
local U=a("Frame",{BackgroundTransparency=1,Position=c(10,10),Size=c(44,44)},D)
a("UICorner",{CornerRadius=ao(.5,0)},U)
T=a("UIGradient",{Transparency=aX(0,0,.35,.1,.8,.85,1,.9)},f(a("UIStroke",{Thickness=4},U),{Color=function()
return S or aa.Accent end}))end
local U=o.LoadingIconTweenTime
Q=U>0 and ac(T,TweenInfo.new(U,Enum.EasingStyle.Linear,Enum.EasingDirection.Out,-1),{Rotation=360})end
b.Setters(o,{"LoadingIcon","LoadingIconColor","LoadingIconTweenTime"},R)
R()
local S=u("SideBar",t)
S.Visible=false
local T=a("Frame",{Position=c(0,8),Size=d(1,-8,1,-16)},S)
bG(T,10)
local U=f(a("ScrollingFrame",{BackgroundTransparency=1,Size=ah(1,1),CanvasSize=d(),AutomaticCanvasSize=az.Y,ScrollBarThickness=2},T),{ScrollBarImageColor3="Rim"})
local V=ao(0,12)
a("UIPadding",{PaddingTop=V,PaddingBottom=V,PaddingLeft=V,PaddingRight=V},U)
a3(U,g.ElementGap)
local W=bJ(p)
local X,Y=W.Scope,bd(p,W)
function W.Attach()end
Y.Frame,Y.Container,Y.BoxHolder,Y.Tab,o.Sidebar=U,U,U,Y,Y
Y.Elements,Y.DependencyBoxes,Y.DependencyGroupboxes,Y.Tabboxes={},{},{},{}
function Y:Resize()end
local function Z()
o.CurrentStep=af(o.CurrentStep,0,o.TotalSteps)
local _=G.Size.X.Offset//bc
I(0,_,_,_*bc,.78)
J(0,ag(_*o.CurrentStep/ae(1,o.TotalSteps)+.5),_,_*bc,0)
K.Text=string.format("%d/%d",o.CurrentStep,o.TotalSteps)end
b.Setters(o,{"CurrentStep","TotalSteps"},Z)
local function _(dc)
return dc.AbsoluteContentSize.Y/s.Scale end
function o:UpdateLayout()
if o.Destroyed then
return end
local dc,dd=o.ShowSidebar,bo()
local de=e.IsMobile and dd.X<dd.Y
local df=dc and o.ContentWidth or o.WindowWidth
if de then
df=ai(df,dd.X-24)end
local dg=df-j*2
w.Size,L.Size=c(df,i),c(dg,0)
if o.IsError then
o:RecalculateErrorHeight()end
local dh=o.IsError and o.WindowErrorHeight or o.WindowHeight
A.Size=c(dg,dh-i)
G.Size=c(af(dg*.7//bc,1,a2)*bc,4)
Z()
local di=ad(df,dh)
if de then
S.Position,S.Size=c(8,dh),c(df-8,k)
if dc then
di+=ad(0,k)end else
S.Position,S.Size=c(df,0),c(o.SidebarWidth,dh)
if dc then
di+=ad(o.SidebarWidth,0)end end
ac(s,h.Move,{Scale=ai(1,(de and 1 or g.ViewportFill)*dd.X/di.X,dd.Y*g.ViewportFill/di.Y)*b.ScaleFor(di.X,di.Y)})
ac(r,r.Size.X.Offset>0 and h.Move or h.Now,{Size=c(di.X,di.Y)})
if dc==not X.hidden then
return end
X.hidden=not dc
if dc then
S.Visible=true
W:Schedule()
ck(X)
W:CatchUp()else
au(h.Move.Time,function()
S.Visible=not X.hidden end)end end
b.Setters(o,{"WindowHeight","WindowWidth","ContentWidth","SidebarWidth"},o.UpdateLayout)
function o:RecalculateLoadingHeight()
if o.AutoResizeHeight then
o.WindowHeight=ae(o.BaseWindowHeight,i+j*3+_(B))end end
function o:RecalculateErrorHeight()
o.WindowErrorHeight=i+j*2+_(M)end
local function dc(dd,de)
dd.Text,dd.Visible=de,de~=""
o:RecalculateLoadingHeight()
o:UpdateLayout()end
function o:SetMessage(dd)
dc(E,dd)end
function o:SetDescription(dd)
dc(F,dd)end
function o:ShowSidebarPage(dd)
o.ShowSidebar=dd
o:UpdateLayout()end
function o:SetErrorMessage(dd)
dc(O,dd)end
function o:ShowErrorPage(dd)
o.IsError,A.Visible,L.Visible=dd,not dd,dd
o:ShowSidebarPage(o.ShowSidebar and not dd)end
function o:SetErrorButtons(dd)
P:ClearAllChildren()
a("UIListLayout",{FillDirection=Enum.FillDirection.Horizontal,HorizontalAlignment=Enum.HorizontalAlignment.Right,Padding=ao(0,8),Wraps=true},P)
local de={}
for df in pairs(dd)do
ak(de,df)end
table.sort(de,function(df,dg)
return tostring(df)<tostring(dg)end)
for df,dg in ab(de)do
local dh=dd[dg]
local di=tostring(dh.Title or dg)
local dj=b.Answer(P,di,b.Variant(dh.Variant))
dj.Size=c(aD(di,13,Enum.Font.GothamBold)+30,30)
dj.MouseButton1Click:Connect(function()
at"Press"
e:SafeCallback(dh.Callback,o)end)end
o:UpdateLayout()end
function o:Destroy()
if o.Destroyed then
return end
o.Destroyed,e.ActiveLoading=true,nil
p:ClosePopup()
if Q then
Q:Cancel()end
q:Destroy()
W:Drop()
task.defer(cI)
if not e.Toggled then
e:Toggle(true)end end
function o:Continue()
o:Destroy()end
if self.Toggled then
self:Toggle(false)end
self.ActiveLoading=o
bQ(q)
o:UpdateLayout()
q:GetPropertyChangedSignal"AbsoluteSize":Connect(o.UpdateLayout)
return o end end
do
local i,j,k,l
do
for m in("Scales Corners SpecificCorners DraggableElements ContextMenus TabButtons Notifications Animations"):gmatch"%a+"do
e[m]=e[m]or{}end
e.MinSize=ad(480,360)
e.IsRobloxFocused,e.SearchText=true,""
local m
function i()
if not m then
m=a("ScreenGui",{Name="FishyUIFloats",ResetOnSpawn=false,ZIndexBehavior=Enum.ZIndexBehavior.Sibling,DisplayOrder=1001})
if not e.Unloaded then
bQ(m)end
m:GetPropertyChangedSignal"AbsoluteSize":Connect(function()
for n,o in ab(e.DraggableElements)do
if o.Parent then
j(o)(Vector2.zero)end end end)
e:GiveSignal{Disconnect=function()
m:Destroy()end}end
return m end
local function n()
return true end
setmetatable(e,{__index=function(o,p)
if aj(p)~="string"then
return end
local q=rawget(e,"Window")
if p=="Floats"or p=="Overlay"then
return i()end
if p=="ActiveTab"then
return q and q.ActiveTab end
if p=="IsLightTheme"then
return bE()>.5 end
if p:find"%l+Info$"then
return h.Move end
return(p:find"Cursor"or p:find"^Update")and n or nil end})
e.Cursor=setmetatable({},{__index=function()
return n end})
e.Tabs={}
function e:AddToRegistry(o,p)
bN(o)
self.Registry[o]=p end
function e:RemoveFromRegistry(o)
bN(o)end
function e:UpdateColorsUsingRegistry()
local o,p=self.Scheme,{}
for q,r in pairs(o)do
if(b.Synced[q]or r)~=r then
p[q]=r end end
if p.Font then
self:SetFont(p.Font)end
if not next(p)then
return bn()end
local q,r=p.AccentColor,p.BackgroundColor
p.Accent=q and q:Lerp(as(1,1,1),.2)
if r then
p.DarkColor=p.DarkColor or r:Lerp(as(),.2)end
self:ApplyScheme(p,true)
bC()end
function e:SetFont(o)
if aj(o)=="EnumItem"then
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
return as(af(o.R+p,0,1),af(o.G+p,0,1),af(o.B+p,0,1))end
function e:GetLighterColor(o)
local p,q,r=o:ToHSV()
return Color3.fromHSV(p,ae(0,q-.1),ai(1,r+.1))end
function e:GetDarkerColor(o)
return o:Lerp(as(),.5)end
function e:GetKeyString(o)
return o.EnumType==Enum.KeyCode and o.Value>33 and o.Value<127 and string.char(o.Value)or o.Name end
function e:GetTextBounds(o,p,q,r)
local s=self.DPIScale
local t=b3:GetTextBoundsAsync(a("GetTextBoundsParams",{Text=o,RichText=true,Font=p,Size=q*s,Width=r and r*s or bo().X-32}))
return math.ceil(t.X/s),math.ceil(t.Y/s)end
function e:MouseIsOverFrame(o,p)
local q,r=o.AbsolutePosition,o.AbsoluteSize
return p.X>=q.X and p.X<=q.X+r.X and p.Y>=q.Y and p.Y<=q.Y+r.Y end
function e:Validate(o,p)
if aj(o)~="table"then
return p end
for q,r in pairs(p)do
if aj(q)~="number"and(o[q]==nil or aj(r)=="table")then
o[q]=self:Validate(o[q],r)end end
return o end
function e:GetIcon(o)
return b0(o)end
e.GetCustomIcon=e.GetIcon
e.ApplyLucideIcon=e.ApplyIcon
function e:MakeLine(o,p)
return f(a("Frame",aY({BackgroundTransparency=.8,ZIndex=o.ZIndex},p),o),{BackgroundColor3="Rim"})end
function e:AddOutline(o)
local p=f(aq.Border(o),{Color="Rim",Transparency=bq})
return p,p end
function e:MakeOutline(o,p,q)
local r=a("Frame",{BackgroundTransparency=1,Size=ah(1,1),ZIndex=q or 1},o)
an(r,p or 0)
self:AddOutline(r)
return r,r end
function j(o)
local p,q=o:FindFirstAncestorWhichIsA"LayerCollector",o.Position
local r=p.AbsolutePosition-o.AbsolutePosition
local s=r+(p.AbsoluteSize.X>0 and p.AbsoluteSize or bo())-o.AbsoluteSize
return function(t)
o.Position=q+c(ae(r.X,ai(t.X,s.X)),ae(r.Y,ai(t.Y,s.Y)))end end
function k(o,p)
e:GiveSignal(o.InputBegan:Connect(function(q)
local r=aQ(q)and p()
if not r then
return end
local s,t=q.Position,false
aV(q,function(u)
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
o.Size=d(r.X.Scale,ae(self.MinSize.X,r.X.Offset+s.X),r.Y.Scale,ae(self.MinSize.Y,r.Y.Offset+s.Y))
self:SafeCallback(q)end end)end
function e:AddTooltip(o,p,q)
local r={Disabled=false}
local s,t=b1(q,function()
return r.Disabled and p or not r.Disabled and o end)
local u=q.Destroying:Connect(function()
r:Destroy()end)
r.Signals={self:GiveSignal(s),self:GiveSignal(t),self:GiveSignal(u)}
function r:Destroy()
for v,w in ab(r.Signals)do
w:Disconnect()
aG(e.Signals,w)end
if e.Window then
e.Window._W:HideTooltip(q)end end
return r end
function l(o)
an(o,10)
return e:AddOutline(f(o,{BackgroundColor3=function()
return bf(.5)end})),bS(o,10,.8,1)end end
do
local m=14
local n=e.DraggableElements
local function o(p,q)
for r=#n,1,-1 do
if not n[r].Parent then
e.Scales[table.remove(n,r)]=nil end end
p.Active=true
p.Parent=i()
if not q then
e.Scales[p]=a("UIScale",{Scale=b.ScaleFor(200,40)},p)end
local function r(s)
return ae(s.AbsoluteSize.Y,s.Size.Y.Offset)end
local s,t=6,nil
repeat
t=false
for u,v in ab(n)do
local w=v.Position
local x=w.Y.Offset+r(v)
if w.X.Offset<6+ae(p.AbsoluteSize.X,p.Size.X.Offset)and w.Y.Offset<s+r(p)and x>s then
s,t=x+6,true end end until not t
p.Position=c(6,s)
j(p)(Vector2.zero)
ak(n,p)end
local p={}
p.__index=p
function p:_fit()
local q,r,s=self._ui,self.IconImage,self._size
local t,u=q.Text:gsub("<.->",""):gsub("\n","\n")
local v=t==""and r
local w,x=r and not v and s+6 or 0,if v then.5 elseif tostring(self._side):lower()=="right"then 1 else 0
local y=v and c(s+12,s+12)or c(ai(aD(t,14,Enum.Font.GothamBold)+m*2+w,bo().X-12),math.ceil(18+(14+u*17)*a0()))
q.TextXAlignment=ap[w==0 and"Center"or x==0 and"Right"or"Left"]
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
self.IconImage=aF(self._ui,q,nil,16,2)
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
aG(n,self._ui)
e.Scales[self._ui]=nil
self._ui:Destroy()end
local function q(r,s,t)
local u=a(r,{Name="Float",BackgroundTransparency=0,TextSize=14,RichText=true,TextTruncate=aI.AtEnd,Text=tostring(s.Text or"")})
local v,w=l(a6(f(u,{FontFace=a8.Bold.FontFace,TextColor3="TextPrimary"})))
a("UIPadding",{PaddingLeft=ao(0,m),PaddingRight=ao(0,m)},u)
w.Position,w.Size=c(-m,0),d(1,m*2,1,0)
local x=setmetatable({Connections={},Destroyed=false,_ui=u,_side=s.IconPosition,_size=s.IconSize or t},p)
x[r:sub(5)]=u
x:SetIcon(s.Icon)
local function y()
x:_fit()end
aq.Bind(u,y)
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
ac(v,h.Hover,{Transparency=0})
at"Hover"end)
u.MouseLeave:Connect(function()
ac(v,h.Leave,{Transparency=bq()})end)
u.MouseButton1Click:Connect(function()
if z then
return end
at"Press"
e:SafeCallback(s.Callback or s.Func,x)end)end
o(u,s.ExcludeScaling)
return x end
function e:AddDraggableLabel(r,s,t)
return q("TextLabel",aj(r)=="table"and r or{Text=r,Icon=s,IconPosition=t},16)end
function e:AddDraggableButton(r,s,t,u)
return q("TextButton",aj(r)=="table"and r or{Text=r,Func=s,ExcludeScaling=t,ExcludeDragging=u},16)end
function e:AddDraggableImageButton(r,s,t,u,v)
return q("TextButton",aj(r)=="table"and r or{Icon=r,IconSize=s,Func=t,ExcludeScaling=u,ExcludeDragging=v},24)end
function e:AddDraggableMenu(r)
local s=a("Frame",{Name="Float",AutomaticSize=az.XY,Size=c(aD(r,14,Enum.Font.GothamBold)+m*2,35)})
l(s)
local t=f(ar(s,{Text=r,Size=d(1,0,0,34),Active=true}),{TextColor3="TextPrimary"})
local u=a("Frame",{Name="Container",BackgroundTransparency=1,AutomaticSize=az.XY,Position=c(0,35),Size=ah(1,0)},s)
a3(u,7)
local v=ao(0,7)
a("UIPadding",{PaddingTop=v,PaddingBottom=v,PaddingLeft=v,PaddingRight=v},u)
self:MakeDraggable(s,t,true)
o(s)
return s,u,t,self:MakeLine(s,{Position=c(0,34),Size=d(1,0,0,1)}),a("UIPadding",{PaddingLeft=ao(0,m)},t)end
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
aL.Release()end
self.Window:_setVisible(i)
j.AskAgain()end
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
m,n=b.Resolve(i)
b.Painted=n
for p,q in pairs(m)do
aa[p]=q end
bn(k)
bC()
self:UpdateKeybindFrame()
local p=self.Window and self.Window._W
if p and p.Customizing then
p.Customizing.Refresh()end end
if cf()then
l=true end
local p=self.Window
local q=p and p._W
if l then
aq.Apply()end
if q and l then
p:SetCornerRadius(i.set.WindowCorner or q.Info.OwnCornerRadius)end
if j and j>0 then
local r,s,t={},0,0
for u in pairs(m)do
r[u]=aa[u]end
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
local w=q and q.Holder.Visible and cK(p)
self.ThemeMorph=bi.Heartbeat:Connect(function(x)
s+=x
if s>=j then
self.ThemeMorph:Disconnect()
self.ThemeMorph=nil
return o()end
if s-t<1/61 then
return end
t=s
local y=cC:GetValue(s/j,Enum.EasingStyle.Quint,Enum.EasingDirection.Out)
for z,A in pairs(m)do
local B=r[z]
if aj(B)=="number"then
aa[z]=B+(A-B)*y elseif B then
aa[z]=B:Lerp(A,y)end end
for z,A in pairs(v)do
local B={}
for C=0,4 do
local D=C/4
B[C+1]=aO(D,b.Sample(A.a.Stops,D):Lerp(b.Sample(A.b.Stops,D),y))end
b.Painted[z]={Sequence=aP(B),Color=A.b.Color,Stops=A.b.Stops,Angle=A.a.Angle+(A.b.Angle-A.a.Angle)*y}end
bn(true,not(q and q.Holder.Visible),w and w())end)else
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
if not j and not rawget(aS,i)then
return i==b.DEFAULT_NAME end
if not self:_mayRestyle()then
return true end
local k=j and b.Copy(j.look)or{base=i,paint={},set={}}
k.name,k.mine=i,j~=nil
self.AccentGradient=nil
self:_showLook(k,cD)
b.Save()
return true end
function e:SetAccentGradient(i)
self.AccentGradient=i
if not self:_mayRestyle()then
return end
local j
if i then
j={}
for k,l in ab(i.Keypoints)do
ak(j,{color=l.Value,position=l.Time})end end
b.Current.paint.Accent=j and{stops=j,angle=0}or nil
local k,l=b.Resolve(b.Current)
b.Painted=l
aa.Accent,aa.AccentDeep=k.Accent,k.AccentDeep
bn(true)
bC()
local m=self.Window and self.Window._W
if m and m.Customizing then
m.Customizing.Refresh()end end
function e:FactoryReset()
da()
cw()
self.AccentGradient=nil
self:_showLook({base=b.START,paint={},set={}},cD)
b.Save()
return true end
function e:ApplyScheme(i,j)
if aj(i)~="table"then
return false end
if not self:_mayRestyle()then
return true end
local k=b.Copy(b.Current)
k.tokens,i=k.tokens or{},table.clone(i)
for l,m in pairs(i)do
local n=l=="OutlineColor"and"Rim"or b.Scheme[l]or l
local o=aa[n]
if o~=nil and aj(m)==aj(o)then
k.tokens[n]=m else
i[l]=nil end end
if i.PaneMid or i.MainColor or i.BackgroundColor then
k.paint={}
for l,m in ab{"Clear","Cards","Edge","Shine","Shadow","Popups"}do
k.set[m]=nil end elseif i.Accent or i.AccentColor then
k.paint.Accent,k.paint.Toggles,k.paint.Sliders=nil,nil,nil end
local l=k.tokens
if l.PaneMid and not i.Deep then
local m=l.PaneMid.G<.5
l.Deep=m and l.PaneMid:Lerp(as(),.62)or as(1,1,1)
l.CardFill=i.CardFill or(m and.5 or.64)
l.Ink=(l.PaneBottom or aa.PaneBottom):Lerp(as(),m and.3 or.8)end
if i.PaneTransparency and not i.WindowClear then
l.WindowClear,l.PopupClear=ai(i.PaneTransparency*.5,.16),0 end
self:_showLook(k,nil,j)
if self.PlayerActed and not j then
b.Save()end
return true end
function e:GetScheme()
local i={}
for j,k in pairs(aa)do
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
ak(self.UnloadSignals,i)end
function e:Unload()
if self.Unloaded then
return end
if self.Window and self.Window._W.Customizing then
self.Window._W.Customizing.Close(true)end
self.Unloaded=true
if self.ThemeMorph then
self.ThemeMorph:Disconnect()end
am.Stop()
ax.Stop()
aL.Stop()
for i in pairs(table.clone(cc))do
i()end
for i,j in ab(self.Signals)do
pcall(function()
j:Disconnect()end)end
for i,j in ab(self.UnloadSignals)do
task.spawn(j)end
if self.ActiveLoading then
self.ActiveLoading:Destroy()end
if self.ScreenGui then
pcall(function()
self.ScreenGui:Destroy()end)end
aB(bh)
aB(bw)
if a_ then
pcall(function()
a_:Destroy()end)end
if bK then
pcall(function()
bK:Destroy()end)end
for i,j in pairs(b_)do
pcall(function()
j:Destroy()end)
b_[i]=nil end
aB(self.Registry)
aB(bA)
aB(b9)
aB(bB)
aB(bm.Members)
aB(aq.Bound)
aB(bl)
aB(aC.New)
aB(aC.Lists)end
local i,j=pcall(getgenv)
j=i and j or _G
j.Library=e
return e end
