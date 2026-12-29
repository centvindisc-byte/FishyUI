-- Generated from src/ by tools/build.sh: edit src/, not this. To write a script with it, read API.md instead.
--[[
    FishyUI — liquid glass UI library by Fishy Studios
    Drop-in API replacement for deividcomsono/Obsidian

    Target : Roblox client, Luau, any executor. Also previews in Studio edit mode.
    Load   : loadstring(game:HttpGet("https://raw.githubusercontent.com/centvindisc-byte/FishyUI/main/Library.lua"))()
]]
local d,c,ag,ao,ad,ar,ae,ai,af,ah,ak,aj,aq,au,ab,al,az,aF,bb,aH,aI,aP=UDim2.new,UDim2.fromOffset,UDim2.fromScale,UDim.new,Vector2.new,Color3.new,math.max,math.min,math.clamp,math.floor,math.abs,table.insert,Enum.TextXAlignment,task.delay,ipairs,typeof,Enum.AutomaticSize,Enum.UserInputType,ColorSequenceKeypoint.new,Enum.TextTruncate,table.clear,ColorSequence.new
local function aO(i)
local j=game:GetService(i)
return al(cloneref)=="function"and cloneref(j)or j end
local bt=aO"GuiService"
local b1=aO"HttpService"
local a4=aO"Players"
local bi=aO"RunService"
local bQ=aO"TextService"
local ci=aO"TweenService"
local aL=aO"UserInputService"
local bR=aO"Workspace"
local function aU(...)
local i,j={},{...}
for k=1,#j,2 do
aj(i,NumberSequenceKeypoint.new(j[k],j[k+1]))end
return NumberSequence.new(i)end
local bj=Font.fromEnum(Enum.Font.GothamBold)
local aw=Font.new(bj.Family,Enum.FontWeight.Medium)
local bS=Font.fromEnum(Enum.Font.RobotoMono)
local aA={Bold=bj,Medium=aw,Mono=bS,Room=1}
local aQ={Dusk={"323337 292A2E 232427 B2B5C0 AAADB8 8C8F9A D6D9E4 0E0E11 9DB3E0 7B93C8 F4F5F9 A8ABB6 060609 F1F2F6 BABDC7 9497A2","0.04 0.88 0.72 0.97 0.62 0.62",Deep="191A1D",CardFill=.66,Calm=.6},Slate={"242933 1A1E26 14171E 96A4BC 92A0B8 74829C C8D6EE 06080C 86AAD2 6A8FBB F2F6FB 98A4B8 020408 EEF2F8 B0BACA 8893A6","0.04 0.88 0.72 0.97 0.62 0.62",Deep="0F1218",CardFill=.66,Calm=.6},Sand={"353332 2A2827 222120 BEB8B0 B6B0A8 98928A E6DFD6 100F0E D6BA96 BFA079 FAF7F3 B4AEA6 080706 F5F3F0 C5C0B9 A09A92","0.04 0.88 0.72 0.97 0.62 0.62",Deep="1B1A19",CardFill=.66,Calm=.6},Amethyst={"261642 0F091B 07030F E2D2FF E8E0FF C0A6F8 DECEFF 000000 CD91FF 9D5BFF FFFFFF B2A0CD 030108 F8F6FD C0B7D8 968BB4","0.3 0.66 0.5 0.9 0.72 0.55"},Glacier={"183250 0A1526 040712 CEEAFF DEF0FF 94C6F4 C8E6FF 000814 7CD0FF 3E96EE FFFFFF 9AB8D2 01040A F4FAFF B4CCE2 809AB4","0.44 0.46 0.34 0.82 0.66 0.62",Clear=.09},Sakura={"4E1E38 1C0A18 0B040C FFD8EA FFE4F0 F6A2CC FFD2E6 0A0006 FF8EC2 E85298 FFFFFF D6AAC0 080206 FFF7FB E6C0D2 B28A9E","0.3 0.62 0.48 0.9 0.72 0.55"},Aurora={"10423E 091822 0D0618 C6FFEC D6FFF2 96CEEE BEFAE4 000808 62F2C2 26C696 FFFFFF 9ACEC0 010606 F2FFFA B0DED0 7CAA9E","0.3 0.6 0.45 0.88 0.72 0.55",Clear=.09},Onyx={"24221F 131211 0A0A09 96886E D2C4AA 968468 ECD4A4 000000 EAC278 C69646 FCF6EA ACA292 000000 F6F1E8 C0B7A8 8A8276","0.04 0.9 0.7 1 0.6 0.35"},Frost={"FCFDFF EAEFF8 D6DEEE A0AECC FFFFFF CED8EC 2E4074 2E4074 4070F0 2852D6 FFFFFF 606A84 1E2848 161A28 465068 7A8498","0.16 0.3 0.42 0.78 0.93 0.72"},Neon={"240836 0D0419 04020C FF54CC FF8CDE 5CDEFF FF7ADE 000000 48ECFF FF48C0 FFFFFF CC98E0 961496 FFF4FC DEB6E8 A27AB2","0.2 0.42 0.08 1 0.58 0.62"},Ember={"522610 1F0E08 0C0604 FFD6B2 FFE4CC F0A064 FFD0A2 080200 FF9E4A E86A28 FFFAF4 D6B092 0A0402 FFF8F0 E8C4A8 B08A6E","0.28 0.62 0.5 0.88 0.72 0.55"},Midnight={"08080A 030304 000000 484854 787882 50505A FFFFFF FFFFFF 8EA2FF 6270F2 F2F2F8 8E8E98 000000 EEEEF4 A2A2AC 666670","0.02 1 0.25 1 0.95 0.3"},Smoke={"303036 151518 08080A ECECF2 F0F0F6 B2B2BE F0F0F8 000000 EEEEF6 AAAAB8 1C1C20 AAAAB2 000000 F8F8FA C0C0C6 8C8C94","0.34 0.6 0.55 0.88 0.72 0.55",Clear=.1}}
local cz={"PaneTop PaneMid PaneBottom Rim EdgeMid EdgeLow LensTint Field Accent AccentDeep Knob Glyph Shadow TextPrimary TextSecondary TextMuted","PaneTransparency EdgeTransparency BorderTransparency SheenTransparency FieldTransparency ShadowTransparency"}
for i,j in pairs(aQ)do
local k={Warning=Color3.fromRGB(255,198,112),Danger=Color3.fromRGB(255,112,132),Success=Color3.fromRGB(110,232,160)}
for l,m in ab(cz)do
local n=j[l]:gmatch"%S+"
for o in m:gmatch"%S+"do
k[o]=if l==1 then Color3.fromHex(n())else tonumber(n())end end
local l=k.PaneMid.G<.5
local m,n,o=k.TextPrimary,k.TextSecondary,k.TextMuted
k.TextSecondary=n:Lerp(m,j.Calm and.3 or l and.6 or.25)
k.TextMuted=if j.Calm then o:Lerp(n,.4)elseif l then n:Lerp(m,.42)else o:Lerp(m,.5)
k.Deep=j.Deep and Color3.fromHex(j.Deep)or l and k.PaneMid:Lerp(ar(),.62)or ar(1,1,1)
k.Ink=k.PaneBottom:Lerp(ar(),l and.3 or.8)
k.WindowClear=j.Clear or ai(k.PaneTransparency*.5,.16)
k.CardFill=j.CardFill or(l and.5 or.64)
k.Calm=j.Calm or 0
k.PopupClear=0
aQ[i]=k end
local aa=table.clone(aQ.Dusk)
local a={MAX_STOPS=8,DEFAULT_NAME="My look",START="Dusk",READABLE=3.4,Parts={{Key="Window",Fill=true},{Key="Sidebar",Fill=true},{Key="Cards",Fill=true},{Key="Toggles",Fill=true},{Key="Sliders",Fill=true},{Key="Accent",Fill=true},{Key="Buttons",Fill=true},{Key="Fields",Fill=true},{Key="Tabs",Fill=true},{Key="Popups",Fill=true},{Key="Titles"},{Key="Text"},{Key="Small",Name="Small text"},{Key="Icons"},{Key="Knobs"},{Key="Borders"},{Key="Edge",Name="Edge light"},{Key="Shadow"}},PartNamed={},Settings={Clear={0,60,"a"},Cards={0,100,"b"},Edge={0,100,"c"},Shine={0,60,"d"},Shadow={0,100,"e"},Popups={0,40,"f"},WindowCorner={0,28,"g"},CardCorner={0,20,"h"},ButtonCorner={0,16,"i"},SwitchCorner={0,12,"j"},SliderHeight={12,28,"k"},Border={0,3,"l"},Weight={100,900,"m"},TextSize={85,120,"n"}},Current={base="Dusk",paint={},set={}},Saved={},Order={},Fonts={},Painted={}}
for i,j in ab(a.Parts)do
j.Index,j.Name=i,j.Name or j.Key
a.PartNamed[j.Key]=j end
function a.Luminance(i)
local function j(k)
return k<=.04045 and k/12.92 or((k+.055)/1.055)^2.4 end
return.2126*j(i.R)+.7152*j(i.G)+.0722*j(i.B)end
function a.Contrast(i,j)
local k,l=a.Luminance(i),a.Luminance(j)
return(ae(k,l)+.05)/(ai(k,l)+.05)end
function a.Copy(i)
local j={base=i.base,paint={},set=table.clone(i.set),font=i.font,still=i.still,raw=i.raw,mine=i.mine,name=i.name}
j.tokens=i.tokens and table.clone(i.tokens)
for k,l in pairs(i.paint)do
local m={}
for n,o in ab(l.stops)do
m[n]={color=o.color,position=o.position}end
j.paint[k]={stops=m,angle=l.angle}end
return j end
function a.Sample(i,j)
if j<=i[1].position then
return i[1].color end
for k=2,#i do
local l,m=i[k-1],i[k]
if j<=m.position then
local n=m.position-l.position
return n>0 and l.color:Lerp(m.color,(j-l.position)/n)or m.color end end
return i[#i].color end
function a.Sequence(i)
local j={bb(0,i[1].color)}
local k=0
for l,m in ab(i)do
local n=af(m.position,0,1)
if n>k+.001 and n<.998 then
aj(j,bb(n,m.color))
k=n end end
aj(j,bb(1,i[#i].color))
return aP(j)end
function a.Readable(i,j,k,l)
local m=a.Luminance(j)>.4 and ar()or ar(1,1,1)
for n=1,40 do
if a.Contrast(k:Lerp(i,l),j)>=a.READABLE then
break end
i=i:Lerp(m,.06)end
return i end
function a.Resolve(i)
local j=table.clone(aQ[i.base]or aQ.Amethyst)
local k={}
local l,m=i.paint,i.set
local n=not i.raw
local o,p=ar(1,1,1),ar()
for q,r in pairs(i.tokens or{})do
j[q]=r end
local q=l.Window and l.Window.stops
if q then
local r=a.Sample(q,0):Lerp(a.Sample(q,1),.5):Lerp(a.Sample(q,.5),.34)
local s,t=r:ToHSV()
local u=ai(1,t*2)
local function v(w,x)
return Color3.fromHSV(s,w*u,x)end
local w=.3*r.R+.59*r.G+.11*r.B<.6
if w then
local x,y=1,0
for z=0,4 do
local A=a.Sample(q,z/4)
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
local s=a.Luminance(j.TextSecondary)>.4
local t=s and o or p
local function u()
return 1-(1-j.WindowClear)*.93 end
if n and(q or m.Clear)then
local v=m.Clear and not q and ai(m.Clear/100,.15)or 0
local w=q and a.Sample(q,.5)or j.PaneMid
while j.WindowClear>v do
local x=w:Lerp(s and p or o,.75)
if a.Contrast(x:Lerp(t,u()),j.TextMuted)>=a.READABLE then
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
E=a.Readable(E,x,y,z)end
B[C]={color=E,position=D.position}end
k[w]={Sequence=a.Sequence(B),Angle=A.angle or 90,Color=B[1].color,Stops=B}
return B end
local w=v("Window",j.TextMuted,t,1-u())
if w then
if#w==1 then
local x=w[1].color
w={{color=x,position=0},{color=x:Lerp(s and p or o,.2),position=1}}
k.Window.Sequence,k.Window.Angle=a.Sequence(w),115 end
j.PaneTop,j.PaneMid,j.PaneBottom=a.Sample(w,0),a.Sample(w,.5),a.Sample(w,1)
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
local A=a.Luminance(x)<.18 and o or p
for B=1,40 do
if a.Contrast(j[z],x)>=a.READABLE then
break end
j[z]=j[z]:Lerp(A,.08)end end end
local y=k.Cards and k.Cards.Color or j.PaneMid:Lerp(j.Deep,j.CardFill)
for z,A in ab{"Danger","Warning","Success"}do
for B=1,30 do
local C=k.Buttons and k.Buttons.Color or y
if ai(a.Contrast(j[A],y),a.Contrast(j[A],C))>=a.READABLE then
break end
j[A]=j[A]:Lerp(s and o or p,.08)end end
for z=1,30 do
if a.Contrast(j.Accent,y)>=(s and 3 or 2)and a.Contrast(j.Accent,j.PaneMid)>=1.8 then
break end
j.Accent=j.Accent:Lerp(s and o or p,.08)end end
return j,k end
function a.Setting(i)
local j=a.Current.set[i]or({CardCorner=12,ButtonCorner=9,SwitchCorner=8,SliderHeight=20,Border=1,Weight=500,TextSize=100})[i]
if j or i=="WindowCorner"then
return j end
local k=a.Resolve(a.Current)
local l=({Clear=k.WindowClear,Cards=k.CardFill,Edge=1-k.EdgeTransparency,Shine=1-k.SheenTransparency,Shadow=1-k.ShadowTransparency,Popups=k.PopupClear})[i]
return ah(l*100+.5)end
function a.Encode(i)
local j={"FISHY1","b"..i.base}
for k,l in ab(a.Parts)do
local m=i.paint[l.Key]
if m then
local n=string.format("p%d_%d_",l.Index,(m.angle or 90)%360)
for o,p in ab(m.stops)do
n..=p.color:ToHex():upper()..string.format("%02X",ah(p.position*100+.5))end
aj(j,n)end end
local k={}
for l,m in pairs(i.set)do
aj(k,"s"..a.Settings[l][3]..string.format("%d",ah(m+.5)))end
for l,m in pairs(i.tokens or{})do
if al(m)=="Color3"then
aj(k,"t"..l.."_"..m:ToHex():upper())else
aj(k,"n"..l.."_"..string.format("%d",ah(m*1000+.5)))end end
table.sort(k)
for l,m in ab(k)do
aj(j,m)end
if i.font then
aj(j,"f"..i.font)end
if i.still then
aj(j,"x")end
if i.raw then
aj(j,"r")end
return table.concat(j,".")end
function a.Decode(i)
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
local r=o and a.Parts[tonumber(o)]
if r and#q%8==0 then
local s={}
for t=1,ai(#q/8,r.Fill and a.MAX_STOPS or 1)do
local u=(t-1)*8
aj(s,{color=k(q:sub(u+1,u+6)),position=af(tonumber(q:sub(u+7,u+8),16)/100,0,1)})end
table.sort(s,function(t,u)
return t.position<u.position end)
j.paint[r.Key]={stops=s,angle=tonumber(p)%360}end elseif m=="s"then
local o,p=n:match"^(%l)(%d%d?%d?)$"
for q,r in pairs(a.Settings)do
if r[3]==o then
j.set[q]=af(tonumber(p),r[1],r[2])end end elseif m=="t"or m=="n"then
local o,p=n:match"^(%a+)_(%x+)$"
local q=o and aa[o]
if m=="t"and al(q)=="Color3"and#p==6 then
j.tokens=j.tokens or{}
j.tokens[o]=k(p)elseif m=="n"and al(q)=="number"and tonumber(p)then
j.tokens=j.tokens or{}
j.tokens[o]=af(tonumber(p)/1000,0,1)end elseif m=="f"and a.Fonts[n]then
j.font=n elseif l=="x"then
j.still=true elseif l=="r"then
j.raw=true end end
return j end
function a.CleanName(i)
i=tostring(i or""):gsub("%c",""):gsub("^%s+",""):gsub("%s+$","")
local j,k=pcall(function()
return utf8.offset(i,25)end)
return if j and k then i:sub(1,k-1)else i:sub(1,96)end
function a.FreeName(i)
local j,k=i,1
while j==a.DEFAULT_NAME or rawget(aQ,j)or a.Find(j)do
k+=1
j=i.." "..k end
return j end
function a.Describe(i)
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
return o[q]end end end
local k,l=j(i[1].color),j(i[#i].color)
return k==l and k or k.." to "..l:lower()end
function a.Read(i)
if al(readfile)~="function"or al(isfile)~="function"then
return nil end
local j,k=pcall(function()
return isfile("FishyUI/"..i)and readfile("FishyUI/"..i)end)
return j and k or nil end
function a.Write(i,j)
if al(writefile)~="function"then
return end
pcall(function()
if al(isfolder)=="function"and al(makefolder)=="function"and not isfolder"FishyUI"then
makefolder"FishyUI"end
writefile("FishyUI/"..i,al(j)=="table"and b1:JSONEncode(j)or j)end)end
function a.Save()
local i={}
for j,k in ab(a.Saved)do
i[j]={name=k.name,code=a.Encode(k.look)}end
a.Write("looks.json",{version=2,current=a.Encode(a.Current),mine=a.Current.mine==true,saved=i})end
function a.Load()
local i,j=a.Read"looks.json",nil
if not i then
local k=a.Read"theme.txt"
return if k and k~="Amethyst"and rawget(aQ,k)then{base=k,paint={},set={}}else nil end
pcall(function()
local k=b1:JSONDecode(i)
j=a.Decode(k.current)
if j then
j.mine=k.mine==true end
if not k.version and k.current=="FISHY1.bAmethyst"and not j.mine then
j=nil end
aI(a.Saved)
for l,m in ab(al(k.saved)=="table"and k.saved or{})do
local n=al(m)=="table"and a.Decode(m.code)
local o=n and a.FreeName(a.CleanName(m.name))
if n and o~=""and#a.Saved<24 then
aj(a.Saved,{name=o,look=n})end end end)
return j end
function a.Find(i)
for j,k in ab(a.Saved)do
if k.name==i then
return k,j end end
return nil end
function a.Relist()
aI(a.Order)
aj(a.Order,a.DEFAULT_NAME)
for i,j in ab(a.Saved)do
aj(a.Order,j.name)end end
setmetatable(aQ,{__index=function(i,j)
if j==a.DEFAULT_NAME or j==a.Current.name then
return aa end
local k=a.Find(j)
return k and(a.Resolve(k.look))end})
local function aM()
local i=aa.Accent
local j=.3*i.R+.59*i.G+.11*i.B>.55
return j and aa.Ink or ar(1,1,1)end
function a.Blend(i,j,k,l)
return aP{bb(0,i),bb(l or.5,j),bb(1,k)}end
function a.WindowColor()
if a.Painted.Window then
return a.Painted.Window.Sequence end
local i=aa.LensTint
local j=ar(i.R*.6,i.G*.6,i.B*.6)
local k=if aa.PaneMid.G<.5 then ai(aa.PaneTransparency,.3)*.9 else 0
return a.Blend(aa.PaneTop:Lerp(j,k),aa.PaneMid:Lerp(j,k),aa.PaneBottom:Lerp(j,k))end
local function cj()
local i=aa.SheenTransparency
return aU(0,i,.55,i+(1-i)*.65,1,1)end
local h
do
local function i(j,k)
return TweenInfo.new(j,Enum.EasingStyle[k],Enum.EasingDirection.Out)end
h={Now=i(0,"Quad"),Press=i(.1,"Quad"),Hover=i(.18,"Quart"),Leave=i(.32,"Quart"),Enter=i(.26,"Quint"),Exit=i(.16,"Quad"),Move=i(.4,"Quint")}end
local aR={}
local f={ViewportFill=.94,MinWindow=ad(600,400),FooterHeight=28,ResizeGrip=18,HeaderButton=32,HeaderButtons=3,SliceBaseRadius=18,GlowRingInset=28,SidebarWidth=208,SidebarInset=12,SidebarPad=4,BrandHeight=56,TabHeight=38,TabGap=4,TabRadius=10,IconX=12,IconSize=16,SubHeight=28,DrawerPadTop=2,DrawerPadBottom=6,BeadHeight=24,DragHold=.22,DragSlop=8,LiftScale=1.03,PageHeaderHeight=60,PagePadding=14,ColumnGap=12,CardPadding=12,CardRadius=12,ElementGap=8,RowHeight=30,Grip=72,TapSlop=6,PingGood=100,PingFair=200}
f.RailX=f.IconX+f.IconSize/2
f.LabelX=f.IconX+f.IconSize+12
f.HeaderReserve=14+f.HeaderButtons*f.HeaderButton+14
local av={Grip=1400,Quick=900,Move=520,Glide=150,Give=.9}
local bT={TabLens={Height=f.TabHeight,MaxStretch=22,StretchPerSpeed=.045,Squash=5,PressX=4,PressY=2,FlareRest=.62,FlarePeak=.24},Bead={Height=f.BeadHeight,MaxStretch=9,StretchPerSpeed=.035,Squash=1,PressX=0,PressY=0},Slot={Height=f.TabHeight,MaxStretch=12,StretchPerSpeed=.04,Squash=3,PressX=0,PressY=0},ListLens={Height=28,MaxStretch=10,StretchPerSpeed=.03,Squash=3,PressX=0,PressY=0}}
local e={LocalPlayer=a4.LocalPlayer,IsMobile=aL.TouchEnabled and not aL.KeyboardEnabled,ScreenGui=nil,Window=nil,KeybindFrame=nil,Toggled=false,Unloaded=false,Options={},Toggles={},Labels={},Buttons={},DependencyBoxes={},Signals={},UnloadSignals={},Icons={},Themes=aQ,ThemeOrder=a.Order,Theme=a.DEFAULT_NAME,StartTheme=a.START,Language="en",FontFamily="Gotham",AccentGradient=nil,Registry={},ActivityLog={},ActivityListeners={},CornerRadius=14,DPIScale=1,NotifySide="Right",ShowCustomCursor=true,CursorStyles={"Default"},ForceCheckbox=false,ShowToggleFrameInKeybinds=true,ToggleKeybind=Enum.KeyCode.RightControl,Scheme={BackgroundImage=""}}
a.Scheme={BackgroundColor="PaneMid",MainColor="PaneTop",AccentColor="AccentDeep",FontColor="TextPrimary",RedColor="Danger",DarkColor="PaneBottom",OutlineColor=function()
return aa.PaneTop:Lerp(aa.AccentDeep,.35)end,DestructiveColor=function()
return aa.Danger end,WhiteColor=function()
return ar(1,1,1)end,Red="Danger",Dark="PaneBottom",Font=function()
return aA.Bold end}
a.Synced={}
local b
do
local i={TextButton={Text="",AutoButtonColor=false},TextLabel={BackgroundTransparency=1,TextSize=14,TextXAlignment=aq.Left,TextTruncate=aH.AtEnd}}
for j,k in ab{"Frame","TextButton","ImageLabel","TextLabel","TextBox","ScrollingFrame"}do
local l=Instance.new(k)
l.BorderSizePixel=0
for m,n in pairs(i[k]or{})do
l[m]=n end
i[k]=l end
function b(j,k,l)
local m=i[j]and i[j]:Clone()or Instance.new(j)
for n,o in pairs(k)do
m[n]=o end
if l then
m.Parent=l end
return m end end
local function ac(i,j,k)
local l=ci:Create(i,j,k)
l:Play()
return l end
local function an(i,j)
return b("UICorner",{CornerRadius=ao(0,j)},i)end
local ap={Bound={},Corners={}}
function ap.Get(i,j)
return a.Current.set[i]or j end
function ap.Bind(i,j)
ap.Bound[i]=j
j(i)
return i end
function ap.Corner(i,j,k,l)
local m=k..j
local n=ap.Corners[m]
if not n then
n=function(o)
o.CornerRadius=ao(0,ah(j*ap.Get(k,l)/l+.5))end
ap.Corners[m]=n end
return ap.Bind(b("UICorner",{},i),n)end
do
local function i(j)
j.Thickness=ap.Get("Border",1)end
function ap.Border(j,k)
local l=b("UIStroke",{ApplyStrokeMode=Enum.ApplyStrokeMode.Border,Transparency=k},j)
ap.Bound[l]=i
if ap.Get("Border",1)~=1 then
i(l)end
return l end end
local bk={}
local function aZ()
return ap.Get("TextSize",100)/100 end
local function a5(i)
local j=i.TextSize
bk[i]=j
if aZ()~=1 then
i.TextSize=j*aZ()end
return i end
function ap.Apply()
local i=aZ()
for j,k in pairs(bk)do
if j.Parent==nil then
bk[j]=nil else
j.TextSize=k*i end end
for j,k in pairs(ap.Bound)do
if j.Parent==nil then
ap.Bound[j]=nil else
k(j)end end end
local at
local function bu(i)
if al(i)=="function"then
return i()end
local j=aa[i]
if j==nil and a.Scheme[i]then
return bu(a.Scheme[i])end
return j end
local function ck(i)
for j,k in ab(i)do
local l=e.Registry[k[1]]
k[3]=k[3]or l and l[k[2]]or k[1][k[2]]end
return function(j,k)
for l,m in ab(i)do
local n=m[3]
if al(n)~="number"then
n=bu(n)end
local o=1-(1-n)*j
if m[4]then
m[4]:Cancel()end
m[4]=k and ac(m[1],k,{[m[2]]=o})
if not k then
m[1][m[2]]=o end end end end
local bc=nil
local bl={Members={}}
local bH={bl}
local function cA(i)
local j={hidden=i,stale=false,Members={}}
aj(bH,j)
return j end
setmetatable(e.Registry,{__newindex=function(i,j,k)
rawset(i,j,k)
bl.Members[j]=k end})
local g,bv,b2,bd,bU
do
local i=setmetatable({},{__index=function(i,j)
local k={}
i[j]=k
return k end})
local j={}
function bv(k)
local l=j[k]or bl
l.Members[k],j[k],i[k],e.Registry[k]=nil,nil,nil,nil end
local k=0
function b2()
for l in pairs(e.Registry)do
if l.Parent==nil then
bv(l)end end
for l in pairs(ap.Bound)do
if l.Parent==nil then
ap.Bound[l]=nil end end
for l in pairs(bk)do
if l.Parent==nil then
bk[l]=nil end end end
function g(l,m)
local n,o=e.Registry[l],i[l]
if not n then
n={}
rawset(e.Registry,l,n)
j[l]=bc
local p=bc or bl
p.Members[l]=n
k+=1
if k>=1000 then
k=-math.huge
task.defer(function()
k=0
if not e.Unloaded then
b2()end end)end end
for p,q in pairs(m)do
local r=bu(q)
n[p]=q
o[p]=r
l[p]=r end
return l end
local l={}
function a.Shared(m)
l[m]=true
return m end
local function m(n,o,p,q)
if not p and n.Parent==nil then
return bv(n)end
local r=i[n]
for s,t in pairs(o)do
local u
if l[t]then
u=q[t]
if u==nil then
u=t()
q[t]=u end else
u=bu(t)end
if u~=nil and(r[s]~=u or not(p or s=="Rotation"))then
r[s]=u
n[s]=u end end end
function bd(n,o,p)
local q={}
for r,s in ab(bH)do
if s.hidden or(o and s~=bl)then
s.stale=true else
for t,u in pairs(s.Members)do
if not(p and p[t])then
m(t,u,n,q)end end end end end
function bU(n)
if not n.stale then
return end
n.stale=false
local o={}
for p,q in pairs(n.Members)do
m(p,q,false,o)end end
function a.Forget()
for n,o in ab{e.Registry,i,j,bH,bl.Members,ap.Bound,bk}do
aI(o)end end end
function a.OutOfSight(i)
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
if l and(i.ActiveTab~=j or ak(k.CanvasPosition.Y-m)>n/4)then
l=nil end
return l end end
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
local a1
do
local i,j,k
a1=a.Shared(function()
local l=a.Painted.Accent
if l then
return l.Sequence end
if i~=aa.AccentDeep or j~=aa.Accent then
i,j=aa.AccentDeep,aa.Accent
k=aP(i,j)end
return k end)end
local function cl()
local i=a.Painted.Toggles
return i and i.Sequence or a1()end
local function cB()
local i=a.Painted.Sliders
return i and i.Sequence or a1()end
a.PLAIN=aP(ar(1,1,1))
local cm={}
local function a2(i,j,k)
local l=i..j..(k and"+"or"")
local m=cm[l]
if m then
return m end
m={Color=a.Shared(function()
local n=a.Painted[i]
if n then
return n.Sequence end
return k and k()or a.PLAIN end),Rotation=a.Shared(function()
local n=a.Painted[i]
return n and n.Angle or j end)}
cm[l]=m
return m end
function e:Log(i)
aj(self.ActivityLog,1,{time=os.date"%H:%M:%S",title=tostring(i)})
while#self.ActivityLog>20 do
table.remove(self.ActivityLog)end
for j,k in ab(self.ActivityListeners)do
self:SafeCallback(k)end end
local function bw()
for i,j in pairs(a.Scheme)do
local k=bu(j)
e.Scheme[i],a.Synced[i]=k,k end end
bw()
local a6={Bold={FontFace=a.Shared(function()
return aA.Bold end)},Medium={FontFace=a.Shared(function()
return aA.Medium end)},Mono={FontFace=a.Shared(function()
return aA.Mono end)}}
local function as(i,j,k)
local l=b("TextLabel",{})
for m,n in pairs(j)do
if m~="FontFace"then
l[m]=n end end
local m=j.FontFace
g(l,a6[if m==bS then"Mono"elseif m==aw then"Medium"else"Bold"])
if not k then
a5(l)end
l.Parent=i
return l end
local function aB(i,j,k)
local l=bQ:GetTextSize(i,j,k,ad(4000,200)).X
return math.ceil(l*aZ()*aA.Room)end
local function b3(i,j,k)
return math.ceil(bQ:GetTextSize(i,j*aZ(),Enum.Font.GothamMedium,ad(k/aA.Room,4000)).Y)end
local function aV(i,j)
local k=table.clone(i)
for l,m in pairs(j or{})do
k[l]=m end
return k end
local function be()
local i=bR.CurrentCamera
return i and i.ViewportSize or ad(1280,720)end
local bI,bJ
local function a_()
if bI then
return bI end
local i=e.ScreenGui
local j=i and i.Parent and i.AbsoluteSize
if j and j.X>0 then
bI=j
return j end
return be()end
function a.ScaleFor(i,j)
local k=a_()
return ai(e.DPIScale,e.IsMobile and 1 or ae(1,ai(k.X/i,k.Y/j)))end
local function cn()
local i=e.ScreenGui
if not(i and i.Parent)then
return bt:GetGuiInset().Y end
bJ=bJ or ae(0,-i.AbsolutePosition.Y)
return bJ end
local function bV(i)
if al(i)=="number"then
return"rbxassetid://"..i end
if al(i)=="string"then
if i:match"^%w+://"then
return i end
if tonumber(i)then
return"rbxassetid://"..i end
return e.Icons[i]end
return nil end
local function cC(i)
if al(i)=="EnumItem"then
return i end
local j=i
if al(i)=="table"then
j=(not i._held or i._held())and i.Value end
if al(j)=="string"then
local k,l=pcall(function()
return Enum.KeyCode[j]end)
if k then
return l end end
return nil end
local b4
do
local i={LeftShift="LShift",RightShift="RShift",LeftControl="LCtrl",RightControl="RCtrl",LeftAlt="LAlt",RightAlt="RAlt",LeftSuper="LCmd",RightSuper="RCmd",Return="Enter",Backspace="Back",CapsLock="Caps",Escape="Esc",PageUp="PgUp",PageDown="PgDn",MB1="MB1",MB2="MB2",MB3="MB3",Zero="0",One="1",Two="2",Three="3",Four="4",Five="5",Six="6",Seven="7",Eight="8",Nine="9"}
function b4(j)
if not j or j==""or j=="None"then
return"None"end
return i[j]or j end end
local function aN(i)
return i.UserInputType==aF.MouseButton1 or i.UserInputType==aF.Touch end
local bW={}
local function aS(i,j,k)
local l=i.UserInputType==aF.Touch
local m,n={os.clock()},{i.Position}
local o,p
local function q()
o:Disconnect()
p:Disconnect()
bW[q]=nil end
bW[q]=true
o=aL.InputChanged:Connect(function(r)
local s=r.UserInputType
if s~=aF.MouseMovement and s~=aF.Touch or l and r~=i then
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
local function b5(i,j,k,l,m)
m=m or 0
i.InputBegan:Connect(function(n)
if not aN(n)then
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
if ak(w)<14 and ak(x)<14 then
o,p=w,x else
k(r,s)end end
aS(n,function(v)
k(q(v))end,l)end)end
local function bK(i)
if e.Unloaded then
return end
local j={}
if bi:IsStudio()and not bi:IsRunning()then
aj(j,aO"StarterGui")else
if al(gethui)=="function"then
local k,l=pcall(gethui)
if k and al(l)=="Instance"then
aj(j,l)end end
aj(j,aO"CoreGui")
if a4.LocalPlayer then
aj(j,a4.LocalPlayer:WaitForChild"PlayerGui")end end
for k,l in ab(j)do
if pcall(function()
i.Parent=l end)and i.Parent==l then
return end end end
function e:GiveSignal(i)
if self.Unloaded then
i:Disconnect()else
aj(self.Signals,i)end
return i end
function e:SafeCallback(i,...)
if al(i)~="function"then
return end
local j=table.pack(pcall(i,...))
if j[1]then
return table.unpack(j,2,j.n)end
warn("[FishyUI] callback error: "..tostring(j[2]))
if e.NotifyOnError then
e:Notify{Title="Error",Description=tostring(j[2]),Type="Error"}end end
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
aj(am.pending,i)elseif not i.Awake then
i.Awake=true
aj(am.active,i)end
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
aj(n,p)end end
for o,p in ab(am.pending)do
if p.Again and not p.Awake then
p.Awake=true
aj(n,p)end
p.Again=nil end
am.active=n
aI(am.pending)
if#n==0 then
am.Stop()end end)end
function am.Stop()
if am.connection then
am.connection:Disconnect()end
am.connection=nil
aI(am.active)
aI(am.pending)end
local function bL(i,j,k,l,m)
m=m or.01
local n={value=k,velocity=0,target=k,Whole=true}
function n:Step(o)
self.value,self.velocity=am.Solve(self.value,self.velocity,self.target,i,j,o)
if ak(self.target-self.value)<m and ak(self.velocity)<m*10 then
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
local bx
do
local i=a.Shared(function()
return a.Blend(a.Current.paint.Edge and aa.EdgeMid or ar(1,1,1),aa.EdgeMid,aa.EdgeLow,.4)end)
local j=a.Shared(function()
return a.Current.paint.Edge and ar(1,1,1)or aa.Rim end)
function bx(k,l,m,n)
local o=g(b("ImageLabel",{Name="GlassEdge",Size=ag(1,1),BackgroundTransparency=1,Image="rbxassetid://108437916503362",ScaleType=Enum.ScaleType.Slice,SliceCenter=Rect.new(50,50,78,78),SliceScale=ae(l,1)/f.SliceBaseRadius,ImageTransparency=m,ZIndex=n},k),{ImageColor3=j})
g(b("UIGradient",{Rotation=104,Transparency=aU(0,0,.50,.30,1,.08)},o),{Color=i})
return o end end
local function by(i,j,k,l)
local m=g(b("ImageLabel",{Name="Shadow",AnchorPoint=ad(.5,.5),Position=ag(.5,.5),Size=d(1,j*2,1,j*2),BackgroundTransparency=1,Image="rbxassetid://99623734860368",ScaleType=Enum.ScaleType.Slice,SliceCenter=Rect.new(50,50,78,78),SliceScale=j/f.GlowRingInset,ZIndex=l},i),{ImageColor3="Shadow"})
if al(k)=="number"then
m.ImageTransparency=k else
g(m,{ImageTransparency=k})end
return m end
local function bz()
local i=aa.PaneMid
return af((i.R*.3+i.G*.6+i.B*.1-.35)/.3,0,1)end
local function bf(i)
local j,k=a.Painted.Popups,a.Painted.Window
if j then
return a.Sample(j.Stops,i)end
local l=if k and#k.Stops>1 then.3 else 1
local m=aa.LensTint
local n=(1-bz())*(.2+.8*af((ae(aa.Rim.R,aa.Rim.G,aa.Rim.B)-.58)/.42,0,1))*(1-.7*aa.Calm)
local o=ar(m.R*.54,m.G*.56,m.B*(.76-.2*aa.Calm))
local p,q=aa.PaneMid:Lerp(aa.PaneTop,l):Lerp(o,.42*n),aa.PaneMid:Lerp(o,.3*n)
local r=aa.PaneMid:Lerp(aa.PaneBottom,l):Lerp(o,.2*n):Lerp(aa.AccentDeep,.08)
if i<.5 then
return p:Lerp(q,i*2)end
return q:Lerp(r,i*2-1)end
local bX=a.Shared(function()
return a.Blend(bf(0),bf(.5),bf(1))end)
local function bm()
local i,j=bf(.5),aa.Accent
for k=1,20 do
if a.Contrast(j,i)>=a.READABLE then
break end
j=j:Lerp(aa.TextPrimary,.1)end
return j end
local function bn()
return ae(0,aa.BorderTransparency-.12)end
local function b6(i,j,k,l)
i.BackgroundColor3=ar(1,1,1)
g(i,{BackgroundTransparency=l and"WindowClear"or"PopupClear"})
local m=an(i,j)
local n=g(b("UIGradient",{Rotation=115},i),l and a2("Window",115,a.WindowColor)or a2("Popups",90,bX))
if l then
g(n,{Transparency=function()
return aU(0,.05*(1-aa.Calm),1,.08*(1-aa.Calm))end})end
local o=g(ap.Border(i),{Color="Rim",Transparency="BorderTransparency"})
b("UIGradient",{Rotation=110,Transparency=aU(0,0,.45,.72,1,.4)},o)
local p=g(b("Frame",{Name="Specular",AnchorPoint=ad(.5,0),Position=d(.5,0,0,1),Size=d(1,-j*4,0,1),BackgroundColor3=ar(1,1,1),ZIndex=k-1},i),{BackgroundTransparency=function()
return 1-.65*(1-aa.Calm)end})
b("UIGradient",{Transparency=aU(0,1,.5,0,1,1)},p)
local q=g(bx(i,j,nil,k),{ImageTransparency="EdgeTransparency"})
return{Corner=m,Border=o,Specular=p,Edge=q}end
local bo=b6
local b7={}
local function co(i)
b7[i]=b7[i]or a.Shared(function()
return a.Painted[i]and ar(1,1,1)or aa.Deep end)
return b7[i]end
local cp=a.Shared(function()
return.5+.28*ae(bz(),aa.Field.G)end)
local function cD()
local i=not a.Painted.Window and ae(bz(),af(aa.Field.G*2-1,0,1))or 0
return aa.Glyph:Lerp(aa.Deep,.4*(1-i))end
local bM=a.Shared(function()
return if a.Current.paint.Borders then aa.Rim else aa.Rim:Lerp(aa.LensTint,ae(bz(),.85))end)
local bg,a7,bA,aW=1,2,3,4
local function bN(i,j)
local k={t=-1}
k.Clip=b("Frame",{Name="Join",BackgroundTransparency=1,ClipsDescendants=true,Visible=false,ZIndex=j},i)
k.Ring=b("Frame",{BackgroundTransparency=1,AnchorPoint=ad(.5,.5)},k.Clip)
local function l(m,n)
local o=b("Frame",{BackgroundTransparency=1,Position=c(n,n),Size=d(1,-n*2,1,-n*2),ZIndex=m},k.Ring)
b("UICorner",{CornerRadius=ao(.5,0)},o)
return b("UIStroke",{},o)end
k.GlassStroke,k.RimStroke=l(1,0),l(2,1)
g(k.RimStroke,{Color="Rim",Transparency=bn})
g(k.GlassStroke,{Color=function()
return bf(ae(0,k.t))end})
function k.Place(m,n,o,p,q,r,s,t,u)
m(k.Clip,"Visible",p>=1)
if p<1 then
return end
local v=3
local w=if n<=a7 then not o else o
local x,y,z,A
if n%2==1 then
x,y=w and q-p or s-v,n==bg and r or t-p
z,A=w and 0 or p+v,n==bg and p or 0
m(k.Clip,"Size",c(p+v,p))else
x,y=n==aW and q or s-p,w and r-p or t-v
z,A=n==aW and p or 0,w and 0 or p+v
m(k.Clip,"Size",c(p,p+v))end
m(k.Clip,"Position",c(x,y))
m(k.Ring,"Position",c(z,A))
m(k.Ring,"Size",c(p*2,p*2))
m(k.GlassStroke,"Thickness",math.ceil(p*.45)+v+2)
local B=ah(af((y+p/2)/ae(1,u),0,1)*20+.5)/20
if B~=k.t then
k.t=B
k.GlassStroke.Color=bf(B)end end
return k end
local bB
do
local i=a.Shared(function()
return 1-aa.CardFill end)
local j=a.Shared(function()
return a.Current.paint.Borders and.4 or.68+aa.BorderTransparency*.3 end)
function bB(k,l)
g(k,{BackgroundColor3=co"Cards",BackgroundTransparency=i})
ap.Corner(k,l,"CardCorner",12)
g(b("UIGradient",{},k),a2("Cards",90))
return g(ap.Border(k),{Color="Rim",Transparency=j})end end
local a3
do
local function i(j)
local function k()
return not j and a.Painted.Fields end
return{BackgroundColor3=a.Shared(function()
return k()and ar(1,1,1)or aa.Field end),BackgroundTransparency=a.Shared(function()
if k()then
return.12 end
return ai(aa.FieldTransparency,.5+.4*ae(bz(),aa.Field.G))end)}end
local j,k=i(true),i(false)
function a3(l,m,n)
g(l,n and j or k)
ap.Corner(l,m,"ButtonCorner",9)
local o=b("UIGradient",{Transparency=aU(0,0,1,.35),Rotation=90},l)
if not n then
g(o,a2("Fields",90))end
return g(ap.Border(l,.78),{Color=bM})end end
local function cq(i,j,k,l)
local m=e.Registry[i].BackgroundTransparency
local function n()
local o=m()
return k.Disabled and o+(1-o)*.5 or o end
g(i,{BackgroundTransparency=n})
return function()
l.TextTransparency=k.Disabled and.5 or 0
i.BackgroundTransparency=n()
ac(j,h.Now,{Transparency=k.Disabled and.9 or.78})end end
local function b8(i,j,k,l)
local m=b("Frame",{Name="Fill",BackgroundColor3=ar(1,1,1),ZIndex=j},i)
g(b("UIGradient",{},m),{Color=k,Rotation=function()
local n=a.Painted[l]or a.Painted.Accent
return n and n.Angle or 0 end})
return m end
local bO
do
local i=a.Shared(function()
return(a.Current.paint.Knobs or aa.Knob.G>.5)and aa.Knob or ar(1,1,1)end)
local j=a.Shared(function()
return a.Current.paint.Knobs and a.Luminance(aa.Knob)<.2 and ar(1,1,1)or aa.Ink end)
function bO(k,l,m,n)
local o=g(b("Frame",{Name="Knob",AnchorPoint=ad(.5,.5),Size=c(l,l),ZIndex=n},k),{BackgroundColor3=i})
if m then
an(o,m)end
g(b("UIStroke",{Transparency=.65},o),{Color=j})
return o end end
local b9=a.Shared(function()
if a.Painted.Tabs then
return.25 end
return if a.Painted.Accent or a.Painted.Window then.62 else.62+.04*math.ceil(ae(0,a.Luminance(aa.Accent)-.5)*12.5)end)
local function a8(i,j,k,l,m)
local n=g(b("Frame",{Name="Lens",AnchorPoint=ad(.5,.5),Position=ag(.5,.5),Size=ag(1,1),BackgroundColor3=ar(1,1,1),ZIndex=k},i),{BackgroundTransparency=b9})
an(n,j)
g(b("UIGradient",{Transparency=NumberSequence.new(0,m and 0 or.63)},n),a2("Tabs",0,a1))
if l then
g(b("UIStroke",{ApplyStrokeMode=Enum.ApplyStrokeMode.Border,Transparency=.6},n),{Color="Accent"})end
return n end
local function bC(i,j,k,l,m)
local n=b("Frame",{Name="Tile",AnchorPoint=ad(.5,.5),Size=c(k,l),BackgroundColor3=ar(1,1,1),ZIndex=j},i)
an(n,m or 8)
g(b("UIGradient",{Rotation=45},n),{Color=a1})
return n end
local function cE(i,j)
local k=ae(i.AbsoluteSize.X,i.AbsoluteSize.Y)
local l=g(b("Frame",{Name="Pulse",AnchorPoint=ad(.5,.5),Position=ag(.5,.5),Size=c(0,0),BackgroundTransparency=.72,ZIndex=j or 5},i),{BackgroundColor3="Accent"})
an(l,999)
ac(l,h.Move,{Size=c(k*1.3,k*1.3),BackgroundTransparency=1})
au(h.Move.Time,function()
l:Destroy()end)end
local function ca(i,j,k)
local l=b("TextButton",{Name=j,BackgroundTransparency=1,AnchorPoint=ad(1,0),Position=d(1,-f.PagePadding-k*f.HeaderButton,0,14),Size=c(f.HeaderButton,f.HeaderButton),ZIndex=20},i)
local m
local function n(o)
if not m then
m=g(b("Frame",{Name="Plate",AnchorPoint=ad(.5,.5),Position=ag(.5,.5),Size=d(1,-6,0,24),BackgroundTransparency=1,ZIndex=20},l),{BackgroundColor3="LensTint"})
an(m,7)end
ac(m,o and h.Hover or h.Leave,{BackgroundTransparency=o and.8 or 1})end
local o=b("UIScale",{Scale=1},l)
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
local function cF(i,j)
local k=b("TextButton",{Name="Close",BackgroundTransparency=1,AnchorPoint=ad(1,0),Position=d(1,-12,0,10),Size=c(18,18),ZIndex=30},i)
local l=g(b("Frame",{Size=ag(1,1),BackgroundTransparency=.9,ZIndex=30},k),{BackgroundColor3="LensTint"})
an(l,6)
local m=g(b("Frame",{AnchorPoint=ad(.5,.5),Position=ag(.5,.5),Size=c(9,2),ZIndex=31},k),{BackgroundColor3="TextSecondary"})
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
local function bD(i,j,k,l)
local m=k.Axis~="X"
local n,o=m and i.Position.X or i.Position.Y,m and i.Size.X or i.Size.Y
local p={Whole=true,Late=true,value=0,velocity=0,target=0,targetFn=nil,length=k.Height or k.Width,press=0,pressVelocity=0,pressTarget=0,holdUntil=0}
local function q()
if p.targetFn then
return p.targetFn()end
return p.target end
local r=aK()
local function s()
local t=ak(p.velocity)
local u=ai(k.MaxStretch,t*k.StretchPerSpeed)
local v=ah(p.value-u*(p.velocity>=0 and.65 or.35)+.5)
u=ah(u+.5)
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
if os.clock()>=self.holdUntil and ak(w-self.value)<.05 and ak(self.velocity)<.5 and ak(self.pressTarget-self.press)<.002 and ak(self.pressVelocity)<.02 then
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
aj(n,l)
i[m]=true elseif l.Parent and not l:FindFirstAncestorWhichIsA"ScreenGui"then
aj(j,l)end end
aC.New=j
aC.Look(i)end
function aC.Add(i)
aj(aC.New,i)
if aC.Due then
return end
aC.Due=true
au(0,aC.Sort)end
local function cr(i,j)
local k=b("Frame",{Name="Chevron",AnchorPoint=ad(.5,.5),BackgroundTransparency=1,Size=c(10,10),ZIndex=j},i)
local l={}
for m,n in ab{45,-45}do
l[m]=b("Frame",{AnchorPoint=ad(.5,.5),Position=d(.5,0,.5,m==1 and-2 or 2),Size=c(6,1.5),Rotation=n,ZIndex=j},k)
aC.Add(l[m])end
return k,l end
local ax={SessionStart=os.clock(),Fps=0,Ping=nil,Region="--",Listeners={},Running=false}
do
function ax.Strength(i)
if not i or i<=0 then
return 0 end
if i<=f.PingGood then
return 3 end
if i<=f.PingFair then
return 2 end
return 1 end
function ax.StrengthColor(i)
if i>=3 then
return aa.Accent end
if i==2 then
return aa.Warning end
return aa.Danger end
function ax.Clock(i)
i=ae(0,ah(i))
return string.format("%02d:%02d:%02d",ah(i/3600),ah(i%3600/60),i%60)end
function ax.OnTick(i)
aj(ax.Listeners,i)end
function ax.Tell()
for i,j in ab(ax.Listeners)do
e:SafeCallback(j)end end
local function i()
local j,k=pcall(function()
return aO"Stats".Network.ServerStatsItem["Data Ping"]:GetValue()end)
if j and al(k)=="number"and k>0 then
return k end
local l=a4.LocalPlayer
if l then
local m,n=pcall(l.GetNetworkPing,l)
if m and al(n)=="number"and n>0 then
return n*1000 end end
return nil end
function ax.Start()
if ax.Running then
return end
ax.Running=true
task.spawn(function()
local j=a4.LocalPlayer
if not j then
return end
local k,l=pcall(function()
return aO"LocalizationService":GetCountryRegionForPlayerAsync(j)end)
if k and al(l)=="string"and l~=""then
ax.Region=l end end)
local function j()
if e.Unloaded then
return end
ax.Ping=i()
ax.Tell()
ax.Timer=au(1,j)end
task.defer(j)end
local j,k={},nil
function ax.CountFrames(l,m)
j[l]=m or nil
if next(j)==nil then
if k then
k:Disconnect()end
k=nil elseif not k then
local n,o,p=0,0,.25
k=bi.Heartbeat:Connect(function(q)
n+=1
o+=q
if o<p then
return end
ax.Fps=ah(n/o+.5)
n,o=0,0
if p<1 then
p=1
ax.Tell()end end)end end
function ax.Stop()
aI(j)
if k then
k:Disconnect()end
k=nil
if ax.Timer then
task.cancel(ax.Timer)end
ax.Timer=nil end end
local aG={TabOrder={},Folds={},FontFamily="Gotham",Pill="",SoundEnabled=true,SoundVolume=.6}
local function bp()
a.Write("setup.json",aG)end
function a.LoadPrefs()
pcall(function()
for i,j in pairs(b1:JSONDecode(a.Read"setup.json"))do
if al(j)==al(aG[i])then
aG[i]=j end end end)end
function a.ClearPrefs()
aG.FontFamily,aG.Pill,aG.SoundEnabled,aG.SoundVolume,aG.TabOrder,aG.Folds="Gotham","",true,.6,{},{}
if al(delfile)~="function"then
return bp()end
pcall(function()
for i,j in ab{"setup.json","theme.txt"}do
if a.Read(j)then
delfile("FishyUI/"..j)end end end)end
function e:SetLanguage()
return true end
function e:T(i)
return i=="factory_reset"and"Factory Reset"or i end
a.Families={{Name="Gotham",Font=Enum.Font.Gotham,Weights={400,500,700,900}},{Name="Builder",Font=Enum.Font.BuilderSans},{Name="Roboto",Font=Enum.Font.Roboto},{Name="Nunito",Font=Enum.Font.Nunito,Label=11},{Name="Ubuntu",Font=Enum.Font.Ubuntu},{Name="Source",Font=Enum.Font.SourceSans,Label=12},{Name="Titillium",Font=Enum.Font.TitilliumWeb,Label=12},{Name="Josefin",Font=Enum.Font.JosefinSans,Label=11},{Name="Oswald",Font=Enum.Font.Oswald,Label=12},{Name="Merriweather",Font=Enum.Font.Merriweather,Room=1.08},{Name="Fredoka",Font=Enum.Font.FredokaOne,Weights={400}},{Name="Mono",Font=Enum.Font.RobotoMono,Room=1.12}}
for i,j in ab(a.Families)do
j.Family=Font.fromEnum(j.Font).Family
j.Weights=j.Weights or{400,700}
a.Fonts[j.Name]=j end
a.Weights={[100]="Thin",[200]="ExtraLight",[300]="Light",[400]="Regular",[500]="Medium",[600]="SemiBold",[700]="Bold",[800]="ExtraBold",[900]="Heavy"}
function a.Face(i,j)
return Font.new(i.Family,Enum.FontWeight[a.Weights[af(ah(j/100+.5),1,9)*100]])end
function a.LearnWeights(i)
if i.Learned then
return true end
local j,k=pcall(function()
return bQ:GetFamilyInfoAsync(i.Family)end)
if not j or al(k)~="table"or al(k.Faces)~="table"then
return false end
local l,m={},{}
for n,o in pairs(k.Faces)do
local p=al(o.Weight)=="EnumItem"and o.Weight.Value or tonumber(o.Weight)
if p and a.Weights[p]and not l[p]then
l[p]=true
aj(m,p)end end
if#m==0 then
return false end
table.sort(m)
i.Weights,i.Learned=m,true
return true end
local function bY()
local i=a.Current
local j=a.Fonts[i.font or aG.FontFamily]or a.Families[1]
local k=i.set.Weight or 500
local l=ai(900,k+200)
local m=j.Name..k
e.FontFamily=j.Name
if aA.Id==m then
return false end
aA.Id=m
aA.Bold,aA.Medium=a.Face(j,l),a.Face(j,k)
aA.Mono=if j.Name=="Mono"then aA.Bold else bS
aA.Room=(j.Room or 1)*(1+ae(0,l-700)/200*.08)
e.Scheme.Font,a.Synced.Font=aA.Bold,aA.Bold
return true end
function e:SetFontFamily(i)
local j=a.Current
if j.font and not self:_mayRestyle()then
return true end
aG.FontFamily=(a.Fonts[i]or a.Families[1]).Name
bp()
if j.font then
j.font=nil
a.Save()end
if bY()then
ap.Apply()end
bd()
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
local F=l:ToLocal(aL:GetMouseLocation()).X
if F<x.X or F>y.X then
F=(x.X+y.X)/2 end
local G=E/2+ai(k*.8,(C-E)/2)
F=af(F,x.X+G,ae(x.X+G,y.X-G))
local H=b("Frame",{Name="Pour",BackgroundTransparency=1,Size=ag(1,1)})
local I=b("Frame",{Name="Cut",BackgroundTransparency=1,ClipsDescendants=z,ZIndex=2,Position=z and c(-4000,t and A-4000 or A)or nil,Size=c(9000,4000)},H)
local J,K=z and 4000 or 0,if not z then 0 elseif t then 4000-A else-A
local L=b("Frame",{Name="Inner",BackgroundTransparency=1,Size=c(o,p),ZIndex=2})
for M,N in ab(m:GetChildren())do
if N:IsA"GuiObject"and N.Name~="Specular"and N.Name~="GlassEdge"then
N.Parent=L end end
L.Parent=m
b("TextButton",{Name="Catcher",BackgroundTransparency=1,Size=ag(1,1),ZIndex=0},m)
b("Folder",{Name="PopupCatcher"},H)
m.AnchorPoint,m.ZIndex,m.ClipsDescendants=Vector2.zero,2,true
m.Parent=I
local M=by(I,20,"ShadowTransparency",0)
M.AnchorPoint=Vector2.zero
local N=z and{bN(I,3),bN(I,3)}or{}
local O=aK()
local P,Q=t and 2 or 4,t and 4 or 2
local R,S=ae(1,ak(w[P]-A)),p
local T={F-E/2,A,F+E/2,A}
local U,V={0,0,0,0},{T[1],A,T[3],A}
local W,X=true,false
local Y={Shell=H}
function Y:Step(Z)
local _=ak(T[P]-A)/R
V[P],V[Q]=W and w[P]or A,W and _>.86 and w[Q]or A
local ay=af(if not W then _*1.1-.25 elseif D then _*1.1 else _*1.25-.12,0,1)
if W then
ay=D and ay^.6 or ay*ay*(3-2*ay)end
V[1]=F-E/2+(w[1]-F+E/2)*ay
V[3]=F+E/2+(w[3]-F-E/2)*ay
local aD=false
for aE=1,4 do
local aJ=V[aE]-T[aE]
if ak(aJ)>.12 or ak(U[aE])>3 then
T[aE],U[aE]=am.Solve(T[aE],U[aE],V[aE],W and aE%2==0 and av.Move or av.Quick,1,Z)
aD=true else
T[aE],U[aE]=V[aE],0 end end
return aD and(W or ak(T[P]-A)>3)end
function Y:Render()
local Z,_=ah(T[1]+.5),ah(T[2]+.5)
local ay,aD=ae(Z+2,ah(T[3]+.5)),ae(_+1,ah(T[4]+.5))
local aE,aJ=ay-Z,aD-_
local aT=ak((t and aD or _)-A)
local aX=W and ai(28,aE*.34)*af(1.3-2*aJ/p,0,1)or 0
local aY=ah(ai(ae(s,aX),aE/2,ae(aJ,4))+.5)
local a0=z and ah(aY*af(1-aT/6,0,1)+.5)or 0
local a9=t and _ or _-a0
O(m,"Position",c(Z+J,a9+K))
O(m,"Size",c(aE,aJ+a0))
O(r,"CornerRadius",ao(0,aY))
local ba=ah(af(1-ak(T[P]-A)/R,0,1)*18+.5)
O(L,"Position",c(0,w[2]-a9-B*ba))
O(L,"Size",c(q and o or aE,S))
O(L,"Visible",aJ>26)
O(M,"Position",c(Z-20+J,a9-20+K))
O(M,"Size",c(aE+40,aJ+a0+40))
for bh,bq in ab(N)do
local br=if bh==2 then y.X-ay else Z-x.X
local bs=ah(af(ai(br,aJ*.5,k*(1-aT/4)),0,k)+.5)
bq.Place(O,t and bA or bg,(bh==2)~=t,bs,Z+J,_+K,ay+J,aD+K,t and 4000 or aJ+a0)end
if not W and not X and ak(T[P]-A)<=3 then
X=true
task.defer(function()
if Y.Gone then
Y.Gone()end
H:Destroy()
if e.Unloaded or not n.Parent or n:FindFirstChildOfClass"UIScale"then
return end
local bh=b("UIScale",{Scale=1.025},n)
ac(bh,h.Move,{Scale=1})
au(h.Move.Time,function()
bh:Destroy()end)end)end end
function Y.Fit(Z,_)
if not _ then
Z=ai(Z,t and w[4]-8 or l.Holder.Size.Y.Offset-w[2]-8)end
if Z==S and(not _ or _==w[2])then
return end
S=Z
if t and not _ then
w[2]=w[4]-S else
w[4]=(_ or w[2])+S end
if _ then
w[2]=_ end
R=af(ak(w[P]-A),1,R)
am.Wake(Y)end
function Y.Close()
W,m.Interactable=false,false
am.Wake(Y)end
Y:Render()
am.Wake(Y)
return Y end end
local cs,ct,aJ,cb
do
local i="iVBORw0KGgoAAAANSUhEUgAABAAAAAEYBAMAAAAwjpnhAAAAG1BMVEX///////////////////////////////////8HBRbfAAAACXRSTlMAKFB9r+taqv8mVsscAAAcaUlEQVR42u1dPXPcRrY9AKmmI7vJQHa0DzMBxdA/wT/B8UbQBEOFJAPtWAHXYiDPMpCYPWqCITbZ2OvV5rIk59RXFTnBEPrYKlvBqCnZr5awDbygu9EXPRiSkvbVC3BPlaTRDNBfuH37nntvNwBGoxEEEsXbz/H7PoD5L/DbvQh5CiCQKI693x6YP3fNzaG51n5+HiF/acp4Zu59KFH88iV+vfMFfrv/OX5/RO4JJIo35NonpGz7+1tzz8sv8NsPX+LXb73flfl84Uv8+h1puzL//vIlfv27+f+8KeM7rw1N7n/Ic6DZYAFgAWCwADBYABgMBoPROD9AaDgm5biWAysAc4YHX/gSv/7jc/z+2PDSZ4bDWj45T+6134cR8n8Z7urz1GPz502E/IXhwPcNbz4m/DbwOOy3hHc/83iw/xvl8bb9T0g7Kcduav/ZBmAjkMECwGABYLAAMBgMBqNZfgDLH20s/LkXr6Yc9M4X+O17wmGPSRzbj5Nbnmzj2P809dgybfz8GanD5+AWlovD49m0jSBlpuTeecOv92mnSRv+1fD+sw3ARiCDBYDBAsBgAWAwGAxGs/wAln9Sf8D3hIsGJGa973HcZybv3HLcOZL37ue873u89iHh0Y89nqu8+9+QmL3ltD7/fenl9Nsyfib9+47EyZVpx5OG959tADYCGSwADBYABgsAg8FgMJrlB5gzPPQxyXn3Y+J2f/sPJrf8occzHxgO+oJwWspT52ti5ZRn+zw59PgsCMd+WbOHXnl10DJsLH3uc/z+lPD1fVJ3k/vPNgAbgQwWAAYLAIMFgMFgMBjN8gP4nPGxt0fd/mb3lz8l+e3HHk99bH6/4+W4/0zy6v14NuWxDzwui5oyvvX4scUFUi/No/c/0/bVceam9Z9tADYCGSwADBYABgsAg8FgMJrlB6Dn5f3Ly2/3c8gpz/X3nM8TDkrPvafxaHpGneXYNu/9ufkzK6ZOc9x9/k7rp5z8kbf//h7pI+XYTe4/2wBsBDJYABgsAAwWAAaDwWA0yw8wR/a9v/Ti1cfeeXr0vPwXJG7+xsulpzFoe6/dQ1+X8055bN25dqFXdt1+evrbQ+8sP//cvbCmrU3tP9sAbAQyWAAYLAAMFgAGg8FgNMsPQPPev4U7T+4F2QdPuaOfv055aUjO05vzeHJaw3mDmt9D8s69Z179LwjP9cu84J3JX/fePxvHf1Lzjr+m9p9tADYCGSwADBYABgsAg8FgMJrlBwi899/d9+LNlOs+IWfl7cOdcffkjHPyAu899995HHauJsf+Xg0Pfu7ltVfWMu9sv5+9c//pOXkXPL7c5P6zDcBGIIMFgMECwGABYDAYDEYz/QAK1fPzH3k81L5Pz+5RD2fw1JeGK//dy5m3efVPyD76hzX1Uj4czHh3H83lT0n7fiDv/rvr8XyF6vn+d0kdTe4/2wBsBDJYABgsAAwWAAaDwWA00w9wbN6P9y3c2fiPPa76xvDZO4TrWh7s55/freGyPxMO/Ii88/4ZaQPlqXM19aek3J+99/GlpC1PvDZa3v625rz+JvefbQA2AhksAAwWAAYLAIPBYDCa5wewPPMXkvNuuWpKeOYzwlN/IPnt/jv0Qo/bnhbLDma8n2+fNtKLy9+r2U8P0uYX5t/nXswepIy7mM4FaGL/2QZgI5DBAsBgAWCwADAYDAajmX4Aeg6ePUvugbfH3HJImvdel3d+l3DN0NsLb/mqPevumVe+5cnzpO7jGk79xIu5/+zlxd/zyg69WP63mH4nQBP7zzYAG4EMFgAGCwCDBYDBYDAYzfMDHHt72Z97+ef0d8slvyc8lvLZN+S8e1qG5bk23v2IxMPf1Jyb99iLx9PzDPdpBwgHp1z6qRdXD0m/7Dl5c9479prYf7YB2AhksAAwWAAYLAAMBoPBaJYfYK7mXfUvyBn4Kfk+RTWP/WXNeXtvzPf3yRn7d+Fy5S3nnSO5689r4uKUu77w9rTPezF3W/9bL/d+znvHXh2Xbnr/2QZgI5DBAsBgAWCwADAYDAajWX6AeRLbfl6TG3/f46D0jLv7hE9SjnqPxMSfeWfi75tr7B77O2SvuiJ1759SluXvT2e8Q8/W9fSUvfa0H03uP9sAbAQyWAAYLAAMFgAGg8FgNMsPQOPbL0gu+hyJZdPceMsv75D98288jhp4OfbPZuzDv1cT6647J4+CnqEPTMfE7Zn792e8/4/eQ7l1U/vPNgAbgQwWAAYLAIMFgMFgMBjN9ANQf4DNRX9qzsSn587TveePavLZQ8KjHxpO+v2MfHcbU39Yc/884bL++/vou/UsN35E8vRnvffvrfnuqXc+QJP7zzYAG4EMFgAGCwCDBYDBYDAYzfIDhF5M+njGO/AoB73v5dQfe7FwhWqcuu7d9ve9vezweLJ/Jj688uGV7b9b7wGJ1ytU3w0wT/jydw3vP9sAbAQyWAAYLAAMFgAGg8FgNMsPMF/DFe25+HXn2lNO/EvN/vSAvNvu6Zf49Z/kHXsK1f3pj8mf/RqOO0fi17QM+m69u6Revw4aU98nnN5/D2CT+882ABuBDBYABgsAgwWAwWAwGM3yA9iY+EvCh/3c+G9RjTtTruzz4NDLofc5qOWnD8hZeX83OesPPa5N75/3zu+/QM7YA6oxd8uL35L2+7F+G5f/oeH9ZxuAjUAGCwCDBYDBAsBgMBiMZvkBaGz5ey8f/iV5Px09D+9nw0lfkn/ve/ntc+S9efe8OLqC28P+xDsvP6w51y6oybu3mK/JnZ/33tt3z+PIdA//44b3n20ANgIZLAAMFgAGCwCDwWAwmuUH8PeX07ixf+68ve4t2eP+qGZ/vS2H5tfvexX78fjU47mhudeey3+ftIGeaQDC048Jx/7OO/+f5sS/8c7sb3L/2QZgI5DBAsBgAWCwADAYDAajWX6AeZKbrmoumPPOxT/28uK/q4l1W25613y+QPLn6f75fUzH4cu1ycu7rzvDz7ZvH9Xz9uYIP39EOLbv87C59U3uP9sAbAQyWAAYLAAMFgAGg8FgNMsPQHPj7bvujsk75uj+9pc1e9R9nmpz52ks3M+N9/nwI3JP6nHhlyQeTtuS1nDfhzUc+SmJx8/XtKPp/WcbgI1ABgsAgwWAwQLAYDAYjGb5Aea98+oUqjny9kz8CyT2TfPm7xLOmqKaGz9Hzqmb987he0HevXffe5ceCFd+a77zz8Xz4+j+2fl++22M/DnJk39Zc15f0/rPNgAbgQwWAAYLAIMFgMFgMBjN8gNcIDzXf7+dz0EfGK5p95q/Je+1u+PxUPruPHqvhT0nz49xBzNy5FOPH6ua32hM/rlp4y81+/ODGp7e1P6zDcBGIIMFgMECwGABYDAYDEaz/AD+u+hDbz+5fX/eY+8sPHpm/g/eu/Us6Jn5dz0eSnly3Tl6ATmnz56n9w+St3/s5fY/IvnuIcmz98/8V4QHz5MYfFP7zzYAG4EMFgAGCwCDBYDBYDAYzfIDXPgSv/7T5Lw/J3nvinDhl2R/+kMvt93msz8ke+OVx4ln7aNPCYdNPQ6sUN3/Tjn5vse1KY+ndRyTmD59D6CfD9Dk/rMNwEYggwWAwQLAYAFgMBgMBoPBYDQEQfmpmyXvXYr449S94vInr85V4AfUO6OOuhKrl4rYfKBX6ttEPPBKw+Bc3QC8C/WgTA3N9NfdwTnHVNdT7Z2I8QEPjgjAwnUcvG9Bqy3/XrEhARSHyXvce+7HP6OOup4sXAfw4469c6v8wV3ZkzhIILaQX6s2D+dpoNiauu7KH66VfxP0cZBUv+7n12oLrKlWbMia9tXdf17M25LXgZU4Oe0JifXF8svJNh3dln+vfjYILlVLXG1VbwSAFnCp0u2yN39aPHXkZ9QBrAPSv/Y6AHxmr+y4X5bLTkjgErABhGs71fGdMTBnU+zu4idplHtNmWqdqL15g7SNfCuB0LXGjEH4zeF7KwHrB+jIIq2rEVdatiUd9/yxtFYZ3SLFSuy1Uz8d7/lj6arf+yINYtqc8IapeBGITmn5hkShCuXVASzIAhe9azvA5MiNaFSMDZwf5DImKlgTspiQu0ULxeQI1c4BotuNvRqy8Xg8rj6FIdqLYRujqQGXQFcGXaeEg5phl4WyI0G/xaTSL4licqQQLH+oI0hEOBwijKfnmXsGladBBmkDxeFuRQIWJCYKqjhCQAWlBQBLsbcEHQ69KaFbIaLTG74gMflKFf1qHQDWcZhOd+Jg+/am7Z/AycAgRXlzvn0TFzs43E4DIjjF4fbtXnVqiNWtdnul69UxGAy8pTxLASD35mZcKAHRlkE7ni0A3V6Ew5sIb3Sn+rEDJOT/k6+2b/fHmJaVdxSADvIkq1MBHUx6qRm2/M846Gm4QRIbsjhMMFTk5nVMdmSugpMjfEqLKg42lVdHgCSrTFg72h3kvcqo976pTLt1s5rcrtQBLMg8iaY6+WMCZH82MtxB6maprTvKkKVhlCdIXN8ibWHspnRqdFoA0D51yIX+dbypJy5teOFfGwOegum1JSZJliL0a5kkHeRkmdBjMNh0c1f0+gbfxOcXABEVI2CoplWAzN2iPXJtd4O0IXGYANlNJ4ULMt8OMRpC3k7J9JTFYZLdVETcV7vdtRxQQXe1SzRnGAMiqujO7lZLBu2KkrENq9QBrGMkkFU7sYYddGOcYMF0VnQN4nLklAD2gFdAXLjBMWvrkIjtlQjFeKz8SSdWr5LBCwMAyAdZGgCIKipOBcjGqqALhqcCpTaydsdAuFaZjdsiwsiSGKHHQMRwc1dslWUFK/G5BWADPyVAdguXpgQgO/3+K9JYatlmOSTrGCHWM3vopqeQRQJkyq34V1rttgSggnbLiHqBWHcmRJ4462i1rf91XVp38jGkKmBB5gmQ+lIM0V4GrN4K2iXc4AcxCkBByFIAYqu/MxVQtXs4GPTH1QVzdau1tOLsmyKIgSirsfJ0dQNVlAuGbyYixuuxntnjo4p2jHI9LhvGKNNj0FkBdm0DO7Sg5fMKwKrMdwDgJA1u+DZa6jpSp+oiTOwgWT0kZJ4gyoE0QOYsvACvAGDPiXsEACNg6FZ+YNmoAIycqhYtFOODzbEzNIR0a2tGrch1jKYCXAKZXmYTxJgR/1qVwUp/C1jpb8nwqlsWIHrfxIAT2w4m2wmAQWXB1GzBt3A/6vejAAAUnVFJMNU6z2jN/2KkY3C7KsoZYozQkXqwojwRV2NEcA0UUWFX6d5mjUKvFwDRstOJ2oHdbtlC0/6LlwFoxYkaQpgd6Wcb4BUEMiAJYvK8A11MUX4hkI9fjxMgG7+emI6eINQqIJ8kIkLibLFBkg2G5aAbaRqOPJlakHmCGD4pUjhRZPkdE+h7tYFacpzYSf+GDC6RKkRklx5qGCy0tDVekqMCy7iiP96ozEoBFIhtyzVSdU7HBxRknljzWOAVwiUJhQQY6ukUwBHC7NYUHZ7hB+iUpmqWRstOpvsHibbyTQOXlgDRrtgxIQiv39syhEoBSPVllJLppYLYfyNT7cCtXWm0jOFWGCfbKM0da4shG25ITYJ1HcYHRurQK0PuO7sUoD52wjeo+GWqDlGip0MkWJBAsLZTim2HLD1by67a/BqAK5FdjDIlu+Y5hatRhQmkUy5IqE/OabIrKBl/hCLQzVOIITHJAWTqY2NTu6tPziMAIYCIrqdGrBda0B6alS2jbbN0tiFrFZTUxl5iL5N09Zx2QiawKtbei6FVAaRZHfyU6Ouym0YFlHVUV2htAUTZezhENbnJe71er2cHrgAu42ATF5GpchkmS0/oXA/XAGBXlfaoQhuTXq/XO0JLaysyerL6BBIE52ymRILlCEeGUCZIkGKwbUxLAHEOLJSKSYlzCYAol3GnxnEZr8cwFoF5DrvjI+PwGJ3eykL3Ss8kIgBx1SIqEMOqWK1utZgZK0BYvSSifMdelxm9KwvPriYKQOB/qqtUOeJBuRhrO1qcvkbGAGSeaEteGLU7ciXsWfp2GT/pD7dKXbSbQq8VtxUK51nsbiABLnYrjgFX0NnIESL/aznO/9ZcQsSEl11etlGD8ywtoa/Gy1H7y2ATQQcoSn/sYM84PM7wO2bmWWdKEK9FYS0ERdZJo2KJ9epUQDGyTRy566zXqDLJk4oCAJbajjGKXgwnACWhWnZ/z0ahWRCx2kJaQmF9Y9I+4hMn7kPbxB0cOl9GW+bI0rBNfRoFcB5drbVklgIjrTtlVq5mnRUznajF0I7Po1nCejVuzeuoOPjqHd3M2mbMq/PcrdSXSwHI0jC2KlZEzgwxKiCzFcdISlVsLGZRFW5bh7YAMkqtxYaUmVU7xDoM/Efd7/f7/Sjs9/v9vi09oKtvlRiKyAg4ACFPrPdnhxCSVGvjgjBFaVkP8WlEM5fU6ZEVwO7RQRLn3hhEdpAl0IveyS04XyqnqnGUfB0nGG5hKsrQ9S2YmoZ2YVzdQdcNYqY+iRPjDbBWlITME6T/5dYZaBPQGaOGJ5fXpVGc6DoGZYuCKjfcjIGli6W3XEFJYPhHICrqbL0aq8YNrfpYe4akx9k7GJXGW2CWr06AvDqXL/+BFN0C8Pp1AmSbnQhYsW1/ZXlgF6dHnjvIANyGKFshjJZR0jhNZC5MuChOxsmVdwgGrbbbbep3zLEMZGqKUIl2u92+dLo9tdRuy6Dd1n+3yiFRwaVYbJDVO4O0KjYEsa2cL8CyHaKK98o64rJFpo7QSFE2GAyU854n2MEasgQLOHGezBgQzsuVVTSKmeZJAKgwFlHhHGJZyQYTU0ppeouoqCjQqflbTA40wc92N8cKsWm7MgK32i77NMvnYgTNWJUKW+aJTSZ2EmRZChQJxCUMkLzDEhB4Ki/TXoR81tr4HhgiWNmSGJ19nbYCxLsGOOKchEky061JAuT4LAbEdechzLFciQlA5Y4FpGRl2cPKFl5ZfVuqXc0Gi9KMc0pBz8Re36UcYKV/w1csZKgnibZiq66IWgWQJ9Be8h0rU6aYwbYjgLtp/hUQFO+4BER5ipAGUZRc6S7KKQHIxr4FNi0dE4WlT44ALH1yhKClXJEACH8TSK2KLWCD3CLLjC9gIyCRR6uKcRmJqSMpW2TrCLp2ebLP9jK2tXtj5epxi0TmMiWvBovFWeaNxImS2opX9BmKKE+mJyiRP08PhHGCDEEbN0YJgO7iojZds7HR+gEQkD7NUAAjXImuBot2Wko6FeOKgOJEC+jZiQylEZh5xv2uQnuxxow8DwsYDBQGg8FAFfRak8Bxg4h0qWKL0q/auWFVgFksNN22qtiuwpkLvpZ17AXtdnul8jBkjtUbwBBYaoEqn9dYWsTrs0jAReCmKg6nbGXjDioc77XfaRqQecGIIgGwCSBciQHRXgR0YN/EkPcQ4zK2bZ+CWQpARFhaLOkRMudDdHYBhq8oM3pXFuBws6qzzo2s6uwvVdOqxORgk4SuRZQnVsVmpV9VGhY4LJ/XHmLY67SP2V9qTR1FORWsv07ITLTCGNmfAeBHMii3UyDfPqMnKgCy/lcJWV1kxUpAjeWgp09v0/3noPeVDpaMFfTSg2JysO3bo3m9DqIKoAOUSXAZJHa3PZGEArKdd3lcswUg643HlNW8CxG05lFGQt0tTLaTjIauMQJOFFDsOH4PVZqAeUL8BfY6q9uF77HRIzw+8rSx0oN4snk0OagMzO54fGYmnQsBRZ6ZMqIzVc96/R2xcaecD9mgP07DGFEx/mo78Y0qJ9LUdivtVKMADsZjS49LP5/odnsRmfLCxmuKDxIAYDB4L2tPBaZqgdSNyIKZcFlqu6otf61i3Zy2JqBzumvtoK9bMI+26mC2dWSDwV+RVBz2KhvjIoDs9nbi9+7MnpQhoAXPdC15cFLz3ZQAkB8Ge4DA4WBKa14kgXfi0xGeAsgT12w7BmKr3aapYmKj3W63L8UfqgFq3NYAsNrv9/v9r9GPvbZW5k15Yxldv+wijhdpP7WKdeaLZYERpQWXYn2dsGkAiqomEsFHnPsm2iB97/2PZZTpsnmIU0vP7BkL532KTx9RragETWKQfuzIKgAqh0bL6nXBLmcS6Ghba/k/IQA1KMnKJWeiW9nQrdXzRuqyAxsJIa6+oFTtq3+KAaD7p26H2BthnKUg6QxZGizHxq1nSjFzUxge/grU7CAKABLYwxrE1fcRAGuZOAurGl4x/K8yY203Nqx4RGVHTIA9nKE1p+UO6CCpKoAaWZLFmC5nIsJkPB4jjKl35T0FYNqv4QYg0KuMS/Jcbbn2Z0poz6v1/JI0rb1y9oatRWMVt8s1TESAxBA5CbcPES53Y9HdKL0IZoy0M995lyGQVRWAoUrh0nupgD29+IelRNUuPYUzEULblI+kSVZdKPOcF9rtNT2iNY8lCD3jE5bFmHKnFEApJ/KkzEfN1MW4g3x7MBikWBZr/xcawOaFblqFXSbpWJ6dqTCGCoEoh4gM1w6dhrOSq7nSstVhxp3ewRgKHYyGWL5SWncI2ytbbenSj0i2S1mHUZlEAWRKaLIUv98acKIWAGCtfGRJdenJTC0L9qu1ogxgjK33aWx0wTrwKaBEXNRJGs1iKaPKC3ZFiacVQKmfqFZS4YoRkyHCLZl/qACIM4lgmQ9OtnTcwjL2EAtk6NhAKRH7Uq3sjidjFQAoxuPJNTMRonywmegobFgmU2aGVI1L2nPLrRCkDoSeBaDCGNhNpvPuzm3QrgELMp/hA02nHlhRUtxBihUZbiEf6JQ1IQtjudSa1rSFQ3ymx3Tdcp5oWgGUqaoqpF/BTJIsBc72ugKhZ8j5j9wTANmhXhwAGKa4FOvdAaNy3oRXCyx3kK5GNlBKxb4U2cH2QAVAdDIYbJcDPEIGKB00K2vPNseqmBwMyNy0mXuuDgAxEmoBWFthFWfmiAR0ESUD+mklAfXkiNr99j97Ni113VkjIwz1AjQqKe5Pt6YWkXrBskm+HZf5OK0AgEyPAc0myDaVzdHbPSrG5/AGzQMFVvrAR33o/Cgz6Fci48cmW88yfKa/IVM6G24Fy3Z3gJ2e15fW1CdRsdByk3MGo9y7Hv+NSFmW6mp3fddK5jOnW9eXrm5ry+Mn6o2pUoACn8UJRIua2LUO0uRr3a0+Kq7uLI3W/pskoOI2vel2KY3yxjUAV8rEgABAtrlVuz1S1hpbFREdboU3rokNEjiR0woAuLm1dHW7OrJZv76ppwlApqTvtaw208lsSiZHXgrdVnjjjaSB4xMllwAELZoMQzTAx/RpLG9QNTMkee2narATJZe+OQ56slpHsFG5K0ujlavBojd5lrukb2mlN1Sz6/Z8un62Jr11Pfzm9fGiJLKYANmm3rlrB/jTdQDJ1/LfdWMiqa61Y+pStS5u1HgfszRa+ub1h53yEwK4SeouDqd1vxOxoRua187S2kQoq/s4bYllacZBPf05U6GsuFOce7vIT9VgNxUCGUhSB4C9QFbvGqLiPdfdCd2+gBYNcpnfJ5X2+CXWSuMRgqWWxGSnbDuNr6hU2/aySFBM7Voww628RSCULuM6S8PaMOpuimBJFskHCECA/wC6bX/X7/m3h4ut6R3D5/Q419QxvalaTOvhK9Sxe9bW6vpt2lNYbQFndGThOn7cgdhCr+bHK1HvtDGdOUqrLbLt/f9NAD7ogIipExneodrpOmpK6055aWlO5uA9+nbOtkw3ZDCzvOl2V7+ZOUoixgAMBoPBYLw7/hdvjxLdpBWLygAAAABJRU5ErkJggg=="
local j,k,l=1024,6,40
a.ICON_CELL=40
local m={"house","sprout","scroll","hexagon","globe","user","settings","swords","eye","crosshair","zap","coins","shopping","gift","map","gauge","timer","bug","sparkles","activity","shield","wrench","palette","gamepad"}
local n={{"house","home main dashboard welcome"},{"sprout","farm field garden plant grow harvest"},{"scroll","quest mission task"},{"hexagon","hive honey"},{"eye","esp visual render wallhack see"},{"crosshair","aim target silent gun weapon"},{"swords","combat fight kill boss mob pvp battle"},{"shield","defen protect safe anti"},{"shopping","shop store buy market sell"},{"gift","reward gift code redeem event"},{"coins","money cash coin token currency gem"},{"map","teleport travel location warp"},{"globe","world map server island"},{"user","player character local self"},{"bug","bee pet debug"},{"zap","boost power speed exploit"},{"timer","timer time cooldown"},{"gauge","performance fps stat"},{"activity","status live info log"},{"sparkles","auto feature egg"},{"palette","theme colour color appearance"},{"settings","setting config option interface ui"},{"gamepad","game mode mini"},{"wrench","misc tool other util extra"}}
local function o(p)
local q={}
for r=1,64 do
q[("ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/"):byte(r)]=r-1 end
local r={}
for s=1,#p,4 do
local t,u,v,w=p:byte(s,s+3)
local x=q[t]*262144+q[u]*4096+(q[v]or 0)*64+(q[w]or 0)
local y=string.char(x//65536,x//256%256,x%256)
r[#r+1]=q[w]and y or y:sub(1,q[v]and 2 or 1)end
return table.concat(r)end
local p={}
function a.Picture(q,r)
if p[q]==nil then
p[q]=false
pcall(function()
local s="FishyUI/"..q
if not isfile(s)then
a.Write(q,al(r)=="function"and r()or o(r))end
local t=isfile(s)and getcustomasset(s)
if al(t)=="string"and t~=""then
p[q]=t end end)end
return p[q]end
local function q()
return a.Picture("sheet1.png",i)end
local r="iVBORw0KGgoAAAANSUhEUgAAACAAAAAgBAMAAACBVGfHAAAAMFBMVEX///////////////////////////////////////////////////////////////9Or7hAAAAAEHRSTlMAESIzRFVmd4iZqrvM3e7/dpUBFQAAAGlJREFUeNrdkbENgDAQA50oJUNkFAZCsBKjUDEKLR0FBUeDlE8eiR6XZ+nltwOqFdUKWPNjDoBgK+4I4uoLSDvisAcmxGJBR9RswSmRqxSoCYYL9i9Qv6+o3oIkV+FLyW4GN1QzZfhc/wZ2pjY3TCUjrwAAAABJRU5ErkJggg=="
function a.Cells(s,t,u,v,w)
local x=a.Picture("cell1.png",r)
if not x then
return end
local y=g(b("ImageLabel",{Name="Cells",BackgroundTransparency=1,Image=x,ScaleType=Enum.ScaleType.Tile,TileSize=ag(1/t,1/u),Size=ag(1,1),ZIndex=v},s),{ImageColor3=function()
return aa.PaneMid:Lerp(aa.Deep,.72)end})
if w then
an(y,w)end end
local function s(t,u)
local v=al(t)=="string"and t:lower()or""
if v=="home"then
return 1 end
for w,x in ab(m)do
if v:sub(1,#x)==x then
return w end end
local w=" "..u:lower():gsub("[^%w]+"," ")
for x,y in ab(n)do
for z in y[2]:gmatch"%S+"do
if w:find(" "..z,1,true)then
return table.find(m,y[1])end end end
return nil end
function a.SheetIcon(t,u)
local v=q()
local w=v and s(t,u)
if w then
return v,ad((w-1)*a.ICON_CELL,k*l)end
return nil end
function a.Initial(t)
return(t:match"^%s*([%z\1-\127\194-\244][\128-\191]*)"or"?"):upper()end
function a.ShowTab(t,u,v,w,x)
local y=w and w.IconImage
t(u,"Visible",y~=nil)
t(v,"Visible",y==nil)
if not y then
return t(v,"Text",a.Initial(w and w.Name or x))end
for z,A in ab{"Image","ImageRectOffset","ImageRectSize"}do
t(u,A,y[A])end end
local function t(u)
local v=a.Painted[u]or a.Painted.Accent
local w=v and v.Stops[#v.Stops].color or aa.Accent
if.2126*w.R+.7152*w.G+.0722*w.B>.85 then
return aa.Ink:Lerp(aa.AccentDeep,.25)end
return ar(1,1,1):Lerp(w,aa.Calm)end
function cs()
return t"Toggles"end
function ct()
return t"Sliders"end
aJ={live={},connection=nil}
local u=12
local v=.42
function aJ.Stop()
if aJ.connection then
aJ.connection:Disconnect()end
aJ.connection=nil
aI(aJ.live)end
function aJ.Release()
for w in pairs(aJ.live)do
w.hovered,w.held=false,false end end
function a.Grain(w,x,y,z,A,B,C)
local D=q()
if not D then
return nil end
local E=g(b("ImageLabel",{Name="Pixels",BackgroundTransparency=1,Image=D,ImageRectOffset=ad(A,0),ImageRectSize=ad(y*l/z,l),Size=c(y,z),ZIndex=x},w),C)
b("UIGradient",{Transparency=B},E)
return E end
a.ENDS=aU(0,0,.28,1,.72,1,1,0)
function a.Faint(w)
return w+(1-w)*.4*aa.Calm end
function a.Lit(w,x)
return function()
if w.Disabled then
return aP(aa.Glyph:Lerp(aa.Deep,.35))end
if w.Risky then
return aP(aa.Danger:Lerp(ar(),.28),aa.Danger)end
return x()end end
function a.RiskyText()
return aa.Danger:Lerp(aa.TextPrimary,.3)end
local w=aU(0,.75,.5,.3,1,0)
function cb(x,y,z,A)
local B=q()
local C=g(b(B and"ImageLabel"or"Frame",{Name="Pixels",AnchorPoint=ad(0,.5),Position=d(0,3,.5,0),Size=d(1,-6,0,l/2),BackgroundTransparency=B and 1 or 0,ZIndex=y},x),{[B and"ImageColor3"or"BackgroundColor3"]=z})
local D,E
if B then
C.Image=B
C.ImageTransparency=A
b("UIGradient",{Transparency=w},C)else
local F={}
for G=0,8 do
F[G+1]=NumberSequenceKeypoint.new(G/8,G%2==0 and 1 or.55+A*.45)end
D=b("UIGradient",{Transparency=NumberSequence.new(F)},C)end
local F={Label=C,width=0,height=l/2,from=0,restAt=0,held=false,hovered=false,soft=false,phase=0,pace=0,glow=0,shown=1,showing=true}
local G=aK()
function F:Draw()
if not B then
G(D,"Offset",ad(self.phase%k/k*.25,0))
return end
local H=ah(self.phase)
local I=(1-A+.2*self.glow)*self.shown
local function J(K,L,M)
G(K,"ImageRectOffset",ad(self.from,L%k*l))
G(K,"ImageTransparency",1-ah(ai(1,I)*M*40+.5)/40)end
local K=0
if self.soft and self.stop and self.pace<u*.7 then
K=af((self.phase-H-.5)*(1+self.pace/3)+.5,0,1)
if not E then
E=C:Clone()
E.Parent=x end
J(E,H+1,math.sin(K*math.pi/2))elseif E then
E:Destroy()
E=nil end
J(C,H,math.cos(K*math.pi/2))end
function F:Fit(H,I)
H=ae(0,ah(H-5.5))
I=I or l/2
if H==self.width and I==self.height then
return end
if I~=self.height then
C.Size=d(1,-6,0,I)end
self.width,self.height=H,I
if B then
C.ImageRectSize=ad(ai(H*l/I,j),l)end
if E then
E.Size,E.ImageRectSize=C.Size,C.ImageRectSize end end
function F:Step(H,I)
if self.held or self.hovered or I<self.restAt then
self.stop=nil
self.pace+=((self.drive or u)-self.pace)*(1-math.exp(-H/.16))
self.phase+=self.pace*H else
if not self.stop then
self.stop=math.ceil(self.phase+self.pace*v)
self.brake=(self.stop-self.phase)/ae(self.pace,1.5)end
local J=(self.stop-self.phase)*math.exp(-H/self.brake)
self.phase,self.pace=self.stop-J,J/self.brake
if J<.03 then
self.phase,self.pace=self.stop,0 end end
self.glow+=(self.pace/u-self.glow)*(1-math.exp(-H/.14))
local J=self.showing and 1 or 0
self.shown+=(J-self.shown)*(1-math.exp(-H/.09))
if ak(J-self.shown)<.02 then
self.shown=J end
if not self.showing and self.shown==0 or self.pace==0 and self.stop and self.glow<.02 and self.shown==J then
self.glow,self.pace,self.soft=0,0,false
self.phase=(self.stop or math.ceil(self.phase))%k
self.stop=nil
C.Visible=self.showing
return false end
return true end
local function H()
if aJ.live[F]then
return end
aJ.live[F]=true
if aJ.connection then
return end
aJ.connection=bi.Heartbeat:Connect(function(I)
I=ai(I,.1)
local J=os.clock()
for K in pairs(aJ.live)do
if not K.Label.Parent or not K:Step(I,J)then
aJ.live[K]=nil end
K:Draw()end
if next(aJ.live)==nil then
aJ.Stop()end end)end
function F:Wake(I)
if e.Unloaded or a.Current.still or not self.showing then
return end
self.restAt=ae(self.restAt,os.clock()+I)
H()end
function F:Hold(I)
self.held=I and not a.Current.still
self.soft=true
if I then
self:Wake(0)end end
function F:Hover(I)
if I and aL:GetLastInputType()==aF.Touch then
self.soft=true
return self:Wake(.9)end
self.hovered=I and not a.Current.still
if I then
self.soft=true
self:Wake(0)end end
function F:Show(I,J)
if I==self.showing and not J then
return end
self.showing=I
if I then
C.Visible=true end
if J then
self.shown=I and 1 or 0
C.Visible=I
self:Draw()else
H()end end
F:Draw()
return F end end
local cc,cd
do
cc=aO"SoundService"
local i="rbxasset://sounds/electronicpingshort.wav"
local j=22050
local k={Hover={.11,.05,.05,2.6,{0,1175,1175,2,7,1,.5}},Tick={.17,.03,.035,2.3,{0,880,840,1,8,1,.35}},End={.22,.02,.08,.8,{0,220,165,2,22,1,.3}},Press={.42,.02,0,1.9,{0,587,540,1,18,1,.45},{0,294,280,2,24,.5,0}},ToggleOn={.29,.01,0,1.65,{0,587,587,2,26,.7,.3},{60,880,880,2,48,1,.1}},ToggleOff={.29,.01,0,1.12,{0,880,880,2,24,.7,.3},{60,587,580,2,44,1,.1}},Tab={.3,.02,0,.72,{0,700,1500,45,40,0,.9},{20,440,440,3,42,1,.1}},Open={.31,0,0,.95,{0,294,294,6,70,.7,.15},{45,440,440,6,80,.8,0},{95,587,587,6,110,1,0}},Close={.3,0,0,.66,{0,587,587,5,50,.8,.15},{45,440,440,5,60,.8,0},{95,294,290,5,90,1,0}},Lift={.22,.02,0,1.4,{0,440,587,4,24,1,.3}},Drop={.36,.02,0,1.0,{0,294,235,1,34,1,.5},{0,587,560,1,14,.4,.2}},Deploy={.28,0,0,1.35,{0,587,587,3,60,1,.2},{70,740,740,3,90,1,0}},Ask={.33,0,0,1.2,{0,587,587,5,110,1,.1},{0,880,880,5,90,.6,0}},Notify={.27,0,.15,1.2,{0,880,880,4,100,.8,.1},{90,1175,1175,4,160,1,0}},Success={.29,0,.15,1.3,{0,587,587,4,80,.7,.1},{80,880,880,4,90,.8,0},{160,1175,1175,4,170,1,0}},Warning={.26,0,.15,.9,{0,740,740,4,70,1,.1},{130,740,740,4,130,1,.1}},Error={.28,0,.15,.75,{0,440,440,4,80,.9,.2},{110,311,306,4,150,1,.1}}}
local function l(m)
local n=0
for o=5,#m do
n=ae(n,m[o][1]+m[o][4]+m[o][5]*6)end
local o,p,q,r=math.ceil(n/1000*j),7,0,0
local s,t,u=table.create(o,0),math.sin,math.pi*2/j
for v=5,#m do
local w=m[v]
local x,y,z=ah(w[1]/1000*j),w[4]/1000*j,w[5]/1000*j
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
q=ae(q,ak(P))
r+=1
if r%2500==0 then
task.wait()end end end
local v=buffer.create(44+o*2)
buffer.writestring(v,0,"RIFF    WAVEfmt                     data")
for w,x in pairs{[4]=36+o*2,[16]=16,[20]=65537,[24]=j,[28]=j*2,[32]=1048578,[40]=o*2}do
buffer.writeu32(v,w,x)end
for w,x in ab(s)do
buffer.writei16(v,42+w*2,ah(x/q*23000*ai(1,(o-w)/100)))end
return buffer.tostring(v)end
a.Voices={}
local m,n={},{}
local function o(p)
local q=a.Voices[p]
if q and q.Parent then
return q end
local r=k[p]
local s=a.Picture("s1_"..p..".wav",function()
return l(r)end)
if e.Unloaded then
return end
local t=b("Sound",{Name="FishyUI_"..p,SoundId=s or i,RollOffMaxDistance=0},cc)
t:SetAttribute("Speed",s and 1 or r[4])
a.Voices[p]=t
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
aG.SoundEnabled=self.SoundEnabled
bp()end
function e:SetSoundVolume(p)
self.SoundVolume=af(tonumber(p)or.6,0,1)
aG.SoundVolume=self.SoundVolume
bp()end
function e:PlaySound(p)
at(p)end
function cd()
e.SoundEnabled=aG.SoundEnabled~=false
e.SoundVolume=tonumber(aG.SoundVolume)or.6 end end
local a0,a9,bE,aD,bZ,cu,cv
do
local i="iVBORw0KGgoAAAANSUhEUgAAAhwAAAAwAgMAAAAnYUuLAAAADFBMVEX////////////////1pQ5zAAAABHRSTlMAWqr/q1J2EgAABHBJREFUeNrtmLFv20YUxn9HMaJkDWYBB1DaoNKgpV3UApmtC9A/oEMSoJ08ZCjQRf+AIyZTt6p7Bi0BAmXJkG4xdDCQAt1YFOhSDQLaIiqQgYNS0Qql63BHi6I9KJabGKgfIPL4ESS/e+97794JLu3SNrKrt9LRlS9PYu/Milp3zUgMFjKP4f7Hn69N7GCg9cKMKlqP8tiWPjqnDzr9fr/f7wc5uDM3Z08/+lqHBvr723kOE4NjzxS7xe5GE9daa60nOVhrezuGprmppVjkME+/SZ9sTmrxBt6gbgalHH70mfHQ3nfwa9lASn8erGLV2ZXrW+YJH38jrdwzp4P0uiIBCtG2AjAeGEigEMG2WsU6IWJgxNuaNJNNeBys0IFmAFAJvRFAIQZoKsALzS+LLYBmeC5xyVtXAexEyQ5AaQwwrANEkKxizgIY+gAMH74cb8SjEjz72BkdA7sKoB4sXAB3BBD7aaXwDVZQxD6IGIh3AHjdntU34uHe/OKDm34KlKcm2oedFwB15UgR6FKWR13h+ugSlF4Bi5w8ixKETWFHrq+Potwri26qDxvtuRd2AFpGKQmwHYATAS1wAkigosAGa2nbIXiRFf1ofX/MVG+q28fyaAM4b+BpALRIGtUIlX2mBYsAVFrU1eorkwZULY9G9Yw6tfIQMYyMT2flvTbChiS7nIiUglitp9My7PXsrIpvwWNHSCM1eSyP0giSOqDRD+4pFOAr0C6gQcgTbvjk7rVvAFgcStEJ7KzuB+vz+LTYfQzgPIPGEJO2Ng8k9KZmyr4CbekWuwbLyHBZT9vd4iwVfW/vDHEpp/KgHpzMAwlw5ZR3tHLXw0bVVpLGcFxdn8dPs/Yt61ArD1oK9AsjgL2y8cMuwP2lLjUk/vJNEZFNnGn5WB7tWfEMdb0ZVuziOccJ6AD7iHlHsg8iAWhJ2Df1fd+mpTDlfKtb7KUti21OnDl0grfnUZnY6uHE6UqzizephTwHbwJQC2HX8HgOhQn2sGJNu9BUJlBbr4K4QB+4Yxxq5WGmOJIgcIdjHwnuK4BXfpqnSNAlbFFdFYiVhzuEsb8uD3E7FeHi0MqjFIFJ3Egetmc9JwH39W3A8SGSCnASWDhAI8q/dGoDNG3DrLduXITWWst7Zu22TZjCCylMoKZIWw/Tt0VQUxQUhcj0HwwCzsOy/UcltJko8UJEki4QlRF4hkeYxajFeLZ5rnS90dlZrNaIf+wy03rArI0WEFcBGiM4ugPAkyzG2OtfTUyJuHH3++om/sj3hZmL/ZUecLmwLDEx0PoHk6WteLO+sGX8nZzC4wCT/848t6dYYlv6yJaITfvT0/YNHbOnSVb3Ddy9dmIvgWtqyqb9qcsfTwD4LYs+NSnwGhh7j3589IuBv/rwAeSwBMZ1gN8fvnx83pvKZW5k95DH9TqLASLa/IvidPh2mhvw0Z/8dd3W65/tbiuDAUj1bv93EPI9/u9waf9r62g9uQAHtNbJBTg4FyQslzwuKI8AYt7/4aLYv/Gcw74ZhNS5AAAAAElFTkSuQmCC"
local j={"keyboard","check","triangle-alert","circle-x","bell","info","search","grip","chevron-down","chevron-up"}
a0,a9=27,10
local function k()
return a.Picture("symbols2.png",i)end
local function l(m)
local n=table.find(j,m)
return n and ad((n-1)*a.ICON_CELL,0)end
local m
function bE(n,o)
local p=bV(n)
if p then
return{Url=p,ImageRectOffset=Vector2.zero,ImageRectSize=Vector2.zero}end
if m and n then
local q,r=pcall(m.GetAsset,n)
if q and r and r.Url then
return r end end
local q=l(n)
if q then
p=k()else
p,q=a.SheetIcon(n,o or"")end
return p and{Url=p,IconName=n,ImageRectOffset=q,ImageRectSize=ad(a.ICON_CELL,a.ICON_CELL)}or nil end
function e:SetIconModule(n)
m=n end
function e:ApplyIcon(n,o)
if al(o)=="string"then
o=bE(o)end
o=o or{Url="",ImageRectOffset=Vector2.zero,ImageRectSize=Vector2.zero}
n.Image,n.ImageRectOffset,n.ImageRectSize=o.Url,o.ImageRectOffset,o.ImageRectSize
return n end
function e:CreateIcon(n,o,p,q)
local r=self:ApplyIcon(b(p and"ImageButton"or"ImageLabel",{BackgroundTransparency=1,ScaleType=Enum.ScaleType.Fit}),n)
for s,t in pairs(o or{})do
if al(t)=="function"or al(t)=="string"and s~="Name"and bu(t)then
g(r,{[s]=t})else
r[s]=t end end
r.Parent=q or r.Parent
return r end
function aD(n,o,p,q,r)
local s=bE(o,p)
return s and e:CreateIcon(s,{Name="Icon",AnchorPoint=ad(.5,.5),Size=c(q,q),ZIndex=r},false,n)end
function bZ(n,o,p)
local q=aD(n,"chevron-down",nil,15,o)
if not q then
local r,s=cr(n,o)
r.Position,r.Rotation=d(1,-16,.5,0),90
for t,u in ab(s)do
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
q.ImageRectOffset=l(r and"chevron-up"or"chevron-down")end
if u or not e.Toggled then
ac(q,h.Now,{Size=c(15,15)})
return w()end
ac(q,h.Press,{Size=c(15,1)})
au(h.Press.Time,function()
w()
if v~=s then
return end
ac(q,h.Move,{Size=c(15,15)})end)end,q,{q},"ImageColor3"end
function cu(n,o)
local p=aD(n,"check",nil,14,o)
if p then
p.Position,p.ImageTransparency=ag(.5,.5),1
g(p,{ImageColor3=aM})
return function(q,r)
if r then
p.ImageTransparency=q and 0 or 1 else
ac(p,h.Hover,{ImageTransparency=q and 0 or 1})end end end
local q=b("Frame",{Name="Check",AnchorPoint=ad(.5,.5),Position=ag(.5,.5),BackgroundTransparency=1,Size=c(12,12),ZIndex=o},n)
local function r(s,t,u)
local v=g(b("Frame",{AnchorPoint=ad(.5,.5),Position=c(s,t),Size=c(0,2),Rotation=u,ZIndex=o},q),{BackgroundColor3=aM})
an(v,1)
aC.Add(v)
return v end
local s,t=r(2.9,7.3,45),r(7.3,5.6,-50)
local u=0
return function(v,w)
u+=1
local x=u
if w then
s.Size=c(v and 4.5 or 0,2)
t.Size=c(v and 9 or 0,2)elseif v then
ac(s,h.Press,{Size=c(4.5,2)})
au(.08,function()
if x==u then
ac(t,h.Exit,{Size=c(9,2)})end end)else
ac(t,h.Exit,{Size=c(0,2)})
ac(s,h.Exit,{Size=c(0,2)})end end end
a.BAR_CELLS=a0
function a.Bar(n,o,p,q)
local r=k()
local s=b(r and"ImageLabel"or"Frame",{Name="Bar",BackgroundTransparency=1,ZIndex=o},n)
if r then
s.Image,s.ImageRectOffset=r,ad(0,a.ICON_CELL)end
g(s,{[r and"ImageColor3"or"BackgroundColor3"]=p})
return function(t,u,v,w,x)
q(s,"Visible",u>0)
q(s,"Position",c(0,t))
q(s,"Size",c(u*(w+2)/v-2,4))
if r then
q(s,"ImageRectSize",ad((u*a9-2)*2,8))end
q(s,r and"ImageTransparency"or"BackgroundTransparency",x)end end
function cv(n,o,p)
local q,r=a0*a9,aK()
local s=b("Frame",{Name="Fuse",BackgroundTransparency=1,Size=c(q,4),ZIndex=p},n)
local t,u=a.Bar(s,p,"TextMuted",r),a.Bar(s,p,function()
return o end,r)
t(0,a0,a0,q-2,.78)
return s,function(v)
u(0,v,a0,q-2,0)end end end
local bq,aT,bF,ce,ay,ba,aX,bP,cf,cw,b_,cg,br,aE
do
bq={}
function aE(i,j)
local k=i and table.find(i,j)
if k then
table.remove(i,k)end end
aT={}
aT.__index=aT
local i={Frame=true,Card=true,Container=true,Instance=true,Holder=true,Page=true,Scroller=true,Sides=true,Button=true,Label=true,TextLabel=true,ImageLabel=true,VideoFrame=true,ViewportFrame=true}
local j={}
function bF(k)
local l=setmetatable({W=k,Built=false,Queue={},Tracks={},Scope=cA(true)},aT)
l.Meta={__index=function(m,n)
if not i[n]or l.Built then
return nil end
l:Build()
return rawget(m,n)end}
l.Shared={__index=function(m,n)
return j[n]or l.Meta.__index(m,n)end}
return l end
function aT:Mount(k)
if self.Built then
local l=bc
bc=self.Scope
local m,n=pcall(k)
bc=l
if not m then
error(n,0)end
return end
aj(self.Queue,k)
if not self.Scope.hidden then
self:Schedule()end end
function aT:Schedule()
if self.Built or self.Scheduled then
return end
self.Scheduled=true
task.defer(function()
self.Scheduled=false
if not self.Scope.hidden and not e.Unloaded then
self:Build()end end)end
function aT:Build()
if self.Built or e.Unloaded then
return end
self.Built=true
local k,l=self.Queue,bc
self.Queue,self.Building=nil,true
bc=self.Scope
for m,n in ab(k)do
local o,p=xpcall(n,debug.traceback)
if not o then
warn("[FishyUI] could not build a control: "..tostring(p))end end
self.Attach()
bc,self.Building=l,false
local m=self.Tracks
self.Tracks=nil
for n,o in ab{true,false}do
local p={}
for q,r in ab(m)do
if r.Early==o then
r:Measure()
aj(p,r.Read(r.Width))end end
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
local w=ak(t.Width-u)
if w<1 and t.Scale~=v and not o then
t.Width=u
if next(m)==nil then
au(.12,function()
for x in pairs(m)do
l[x]=true end
m={}
n()end)end
m[t]=true elseif w>.01 then
aj(s,t.Read(t.Width))else
t.Width=u end end end
for t,u in ab(s)do
u()end end end
function aT:Track(o,p,q)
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
aj(self.Tracks,r)else
r:Measure()
p(r.Width)()end end
function aT:CatchUp()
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
function aT:Shown(o)
if self.Scope.hidden then
self.Waiting=self.Waiting or{}
aj(self.Waiting,o)else
task.defer(o)end end
function aT:Open()
self.Scope.hidden=false
self:Build()
bU(self.Scope)
self:CatchUp()end
function aT:Drop()
self.Built,self.Scope.hidden=true,true
aE(bH,self.Scope)
for o in pairs(table.clone(self.Scope.Members))do
bv(o)end end
function aT:Seen()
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
function ba(o,p)
return setmetatable({W=o,Host=p,Order=0,Visible=true,Elements={}},ay)end
function ay:Mount(o,p)
self.Host:Mount(function()
if not self.Destroyed and not(p and p.Destroyed)then
o()end end)end
local function o(p)
for q,r in ab(p)do
if r.Close then
r:Close()end
if r._shut then
r._shut()end
o(r.Addons or r.Elements)end end
local function p(q,r,s)
if not r then
return end
o(s)
q:HideTooltip(r)
for t in pairs(aJ.live)do
if t.Label:IsDescendantOf(r)then
t.hovered,t.held=false,false end end end
function ay:Hold(q)
q.List=self.Elements
aj(self.Elements,q)end
function ay:View(q,r)
self.Card,self.Holder,self.Frame,self.Container=q,q,r,r
if not self.Visible then
q.Visible=false end end
function ay:SetVisible(q)
self.Off=not q
self:Update()end
function ay:Show()
self:SetVisible(true)end
function ay:Hide()
self:SetVisible(false)end
function ay:Update()
local q=not self.Off and(not self.Allows or self.Allows())
if q==self.Visible and not self.Destroyed then
return end
self.Visible=q
local r=rawget(self,"Card")
if r then
r.Visible=q end
if not q then
p(self.W,r,self.Elements)end
if self.Relist then
self.Relist()end
for s,t in ab(self.Elements)do
if t.Allows then
t:Update()end end end
function ay:Destroy()
if self.Destroyed then
return end
self.Destroyed,self.Off=true,true
for q,r in ab(table.clone(self.Elements))do
if r.Destroy then
r:Destroy()end end
if self._gone then
self._gone()end
aE(self.List,self)
aE(e.DependencyBoxes,self)
self:Update()
if self.Own then
self.Own:Drop()end
for q,r in ab{"Card","Button","Page","Entry"}do
local s=rawget(self,r)
if s then
s:Destroy()end end end
for q in("Resize RefreshSides Hover UpdateTabInfo UpdateCorners SetPoppedOut TogglePoppedOut SetMaxPopOutHeight SetPopOutWidth"):gmatch"%a+"do
ay[q]=function()end end
function ay:SetMaxHeight(q)
self.MaxHeight=q
self:Mount(function()
if self.Fit then
return self.Fit()end
local r,s=rawget(self,"Card"),self.Frame
if not r then
return end
local t=if self.Tabbox then 65 else 55
if r==s and not self.Tabbox then
t=r:FindFirstChildOfClass"UIPadding"and 26 or 2
s=b("Frame",{Name="Content",BackgroundTransparency=1,Size=ag(1,0),AutomaticSize=az.Y})
for u,v in ab(r:GetChildren())do
if v:IsA"GuiObject"then
v.Parent=s end end
aX(s,f.ElementGap)
s.Parent,self.Frame,self.Container=r,s,s end
local u=g(b("ScrollingFrame",{BackgroundTransparency=1,LayoutOrder=3,CanvasSize=d(),AutomaticCanvasSize=az.Y,ScrollBarThickness=3,ScrollBarImageTransparency=.6,ScrollingDirection=Enum.ScrollingDirection.Y},s.Parent),{ScrollBarImageColor3="Glyph"})
b("UIPadding",{PaddingLeft=ao(0,8),PaddingRight=ao(0,8),PaddingTop=ao(0,1)},u)
s.Parent=u
function self.Fit()
u.Visible=s.Visible
u.Size=d(1,16,0,math.ceil(ai(s.AbsoluteSize.Y/self.W.Scale.Scale+2,ae(40,(self.MaxHeight or 9999)-t))))end
for v,w in ab{"AbsoluteSize","Visible"}do
s:GetPropertyChangedSignal(w):Connect(self.Fit)end
self.Fit()end)end
function cg(q,r,s,...)
local t=false
task.defer(function()
if not t then
q()end end)
e:SafeCallback(r,...)
e:SafeCallback(s,...)
t=true
q()end
function br(q,r)
cg(function()
e:UpdateDependencyBoxes()
if q._synced then
e:UpdateKeybindFrame()end end,q.Callback,function(s)
return e:SafeCallback(q.Changed,if r==nil then q.Value else s)end,if r==nil then q.Value else r)end
function ay:Control(q,r,s,t,u)
s=s or{}
if r==nil then
r=s.Idx end
q.Idx,q.Parent,q.Addons,q.Disabled,q.Visible=r,u or self,{},s.Disabled==true,s.Visible~=false
q.Callback,q.Changed,q.Tooltip,q.DisabledTooltip=s.Callback,s.Changed,s.Tooltip,s.DisabledTooltip
q._box,q._list=self,t
aj(u and u.Addons or self.Elements,q)
if r~=nil and t then
t[r]=q elseif t==e.Labels or t==e.Buttons then
aj(t,q)end
if self.W.Found and q.Type~="Label"and q.Type~="Stats"and q.Type~="Divider"then
aj(self.W.Found,{q,self})end
return setmetatable(q,self.Host.Shared)end
function j:OnChanged(q)
self.Changed=q end
function j:RunChanged()
if not self.Disabled then
br(self)end end
function j:Display()
if self._paint then
self._paint()end
if self.SetText and self.Text then
self:SetText(self.Text)end end
for q in("UpdateColors Update RefreshPool BuildDropdownList RecalculateListSize"):gmatch"%a+"do
j[q]=j.Display end
function j:SetDisabled(q)
self.Disabled=q
if self._paint then
self._paint()end
if q and self._shut then
self._shut()end
if self.Settings then
self.Settings:Update()end end
function j:SetVisible(q)
self.Visible=q
local r=rawget(self,"Holder")
if r then
r.Visible=q end
if not q then
p(self._box.W,r,{self})end
if self.Settings then
self.Settings:Update()end end
function j:Destroy()
if self.Destroyed then
return end
self.Destroyed,self.Disabled=true,true
local q,r,s,t=self._list,self.Idx,self._box.W,rawget(self,"Holder")
p(s,t,{self})
if self._gone then
self._gone()end
for u,v in ab(table.clone(self.Addons))do
v:Destroy()end
if t then
t:Destroy()end
aE(self.Parent.Addons or self.Parent.Elements,self)
if q and r==nil then
aE(q,self)elseif q and q[r]==self then
q[r]=nil end
for u,v in ab(s.Found or{})do
if v[1]==self then
table.remove(s.Found,u)
break end end
for u,v in ab(e.DependencyBoxes)do
for w=#v.Dependencies,1,-1 do
if v.Dependencies[w][1]==self then
table.remove(v.Dependencies,w)
v:Update()end end end end
function j:_says()
return self.Disabled and self.DisabledTooltip or self.Tooltip end
function j:_tip(q)
local r=self:_says()
if r and r~=""then
self._box.W:ShowTooltip(q,r)end end
function j:AddKeyPicker(q,r)
bq.KeyPicker(self._box,self,q,r)
return self end
function j:AddColorPicker(q,r)
bq.ColorPicker(self._box,self,q,r)
return self end
function j:AddSettings(q)
return self.Settings or bq.Settings(self._box,self,q or{})end
local function q(r,s,t,u,v)
local w=b("Frame",{Name="Accessories",BackgroundTransparency=1,AnchorPoint=ad(1,.5),Position=d(1,0,.5,0),Size=ag(0,1),AutomaticSize=az.X,ZIndex=3})
b("UIListLayout",{FillDirection=Enum.FillDirection.Horizontal,HorizontalAlignment=Enum.HorizontalAlignment.Right,VerticalAlignment=Enum.VerticalAlignment.Center,SortOrder=Enum.SortOrder.LayoutOrder,Padding=ao(0,5)},w)
if t then
t.AnchorPoint,t.Position=Vector2.zero,d()
t.Parent=w end
w.Parent=s
r.Host:Track(w,function(x)
return function()
u(x)end end,v)
return w end
function j:_strip()
assert(self._words,"nothing can be added to a "..self.Type.." like this one")
local r=q(self._box,self._field,nil,function(r)
self._taken=self._inset+r+4
self:_fit()end,true)
r.Position,r.ZIndex,self._line=d(1,-self._inset,.5,0),5,r
self._strip=function()
return r end
return r end
function j:_fit()
self._words.Size=d(1,-self._words.Position.X.Offset-self._taken,1,0)end
function ay:NextOrder()
self.Order+=1
return self.Order end
function aX(r,s)
return b("UIListLayout",{Padding=ao(0,s),SortOrder=Enum.SortOrder.LayoutOrder,HorizontalAlignment=Enum.HorizontalAlignment.Center},r)end
function bP(r,s,t)
return r.MouseEnter:Connect(function()
local u=s()
t=t or e.Window and e.Window._W
if t and u and u~=""then
t:ShowTooltip(r,u)end end),r.MouseLeave:Connect(function()
if t then
t:HideTooltip(r)end end)end
function ay:SetTooltip(r)
self.Tooltip=r
if self.Tipped or not(r or self.W.Slim)then
return end
self.Tipped=true
local function s()
bP(self.Button,function()
return self.Tooltip or self.W.Slim and self.Name end,self.W)end
if rawget(self,"Button")then
s()else
self:Mount(s)end end
function ce(r,s,t,u,v)
local w,x=0,aK()
local function y()
if w==0 then
return end
local z,A=aB(t.Text,13,Enum.Font.GothamMedium)*1.04+12,w
local B=v()
local C=z+B<=A
local D=ah(C and ai(A-z,ae(B,A*.52,104))or A)
x(s,"Size",d(1,0,0,C and f.RowHeight or f.RowHeight+22))
x(t,"Size",C and d(1,-D-8,1,0)or d(1,0,0,18))
x(u,"AnchorPoint",ad(1,1))
x(u,"Position",ag(1,1))
x(u,"Size",d(0,D,0,f.RowHeight))
return D end
r.Host:Track(s,function(z)
w=z
return y end)
return y end
function cf(r,s,t)
local u=b("Frame",{Name="Row",BackgroundTransparency=1,Size=d(1,0,0,t and ae(22,t+9)or f.RowHeight),LayoutOrder=s})
local v=g(as(u,{Name="Label",FontFace=aw,TextSize=t or 13,RichText=true,Size=d(1,-10,1,0),ZIndex=2}),{TextColor3="TextSecondary"})
local w={Row=u,Label=v}
local x,y
function w.SetControl(z,A)
x=z
z.AnchorPoint,z.Position=ad(1,.5),ag(1,.5)
z.Parent=u
v.Size=d(1,-A-10,1,0)end
function w.Strip()
if y then
return y end
if t then
u.Size=d(1,0,0,f.RowHeight)end
y=q(r,u,x,function(z)
v.Size=d(1,-z-6,1,0)end)
return y end
return w end
local function r(s,t,u)
local v=b("Frame",{Name="Header",BackgroundTransparency=1,Size=d(1,0,0,20),LayoutOrder=1},s)
local w,x=aD(v,u,t,16,3),13
if w then
w.Position,x=d(0,8,.5,0),24
g(w,{ImageColor3="Accent"})else
local y=g(b("Frame",{AnchorPoint=ad(0,.5),Position=ag(0,.5),Size=c(4,13),ZIndex=3},v),{BackgroundColor3="Accent"})
an(y,2)end
local y=g(as(v,{Text=t,TextSize=14,Position=c(x,0),Size=d(1,-x,1,0),ZIndex=3}),{TextColor3="TextPrimary"})
return v,y end
local function s(t,u,v,w)
local x=b("Frame",{Name=u,Size=d(1,0,0,0),AutomaticSize=az.Y,LayoutOrder=v},t)
if w then
x.BackgroundTransparency=1 else
bB(x,f.CardRadius)
b("UIPadding",{PaddingTop=ao(0,f.CardPadding),PaddingBottom=ao(0,f.CardPadding),PaddingLeft=ao(0,f.CardPadding),PaddingRight=ao(0,f.CardPadding)},x)end
aX(x,9)
return x,x end
ay.NewCard=s
function cw(t,u,v,w,x,y)
local z,A,B=ba(t,u),x.Name or"Groupbox",x.Collapsed==true
z.Name,z.Type,z.Place=A,"Groupbox",w
local C,D=string.format("%s/%s/%s",t.Info.Title,tostring(u.Name),A),nil
while u[C]do
C..="+"end
u[C],y[A]=true,z
function z._gone()
u[C]=nil
if y[A]==z then
y[A]=nil end end
local E=x.DisableCollapsing~=true
z.Collapsed=B
if E and aG.Folds[C]~=nil then
z.Collapsed=aG.Folds[C]end
function z:SetCollapsed(F,G)
if self.Collapsed==(F==true)then
return end
self.Collapsed=F==true
if self.Collapsed then
p(t,rawget(self,"Frame"),self.Elements)end
if D then
D(G==true or not u:Seen())end end
function z:ToggleCollapsed()
self:SetCollapsed(not self.Collapsed)end
local F
function z:SetDescription(G)
self.Description=G
self:Mount(function()
F=F or g(as(self.Frame,{FontFace=aw,TextSize=12,TextWrapped=true,TextTruncate=aH.None,Size=ag(1,0),AutomaticSize=az.Y,LayoutOrder=0}),{TextColor3="TextMuted"})
F.Text,F.Visible=self.Description or"",self.Description~=nil end)end
z:Mount(function()
local G,H=s(nil,"Groupbox_"..A,w)
local I,J=r(H,A,x.IconName or x.Icon)
local K
if E then
J.Size-=c(22,0)
local L
K,L=bZ(I,3,"TextMuted")
L.Position=d(1,-7,.5,0)end
local L=b("Frame",{Name="Content",BackgroundTransparency=1,Size=d(1,0,0,0),AutomaticSize=az.Y,LayoutOrder=3},H)
aX(L,f.ElementGap)
z:View(G,L)
local M,N=L:FindFirstChildOfClass"UIListLayout",H:FindFirstChildOfClass"UIListLayout"
local O,P=0,nil
function D(Q)
local R=z.Collapsed and 0 or 1
if K then
K(R==1,Q)end
if not P then
N.Padding=ao()
b("UIPadding",{PaddingTop=ao(0,9)},L)
P=bL(av.Move,1,1-R,function(S)
L.Visible=S>0
L.ClipsDescendants=S<1
L.AutomaticSize=S<1 and az.None or az.Y
L.Size=d(1,0,0,S<1 and ah(S*O+.5)or 0)end,.002)end
if Q then
return P:Snap(R)end
L.Visible=true
O=M.AbsoluteContentSize.Y/t.Scale.Scale+9
P:Set(R)end
if z.Collapsed then
L.Visible=false end
if K then
K(not z.Collapsed,true)
local Q=b("TextButton",{Name="Fold",BackgroundTransparency=1,Position=c(-f.CardPadding,-f.CardPadding),Size=d(1,f.CardPadding*2,1,f.CardPadding+6),ZIndex=4},I)
Q.MouseButton1Click:Connect(function()
z:SetCollapsed(not z.Collapsed)
aG.Folds[C]=if z.Collapsed==B then nil else z.Collapsed
bp()
at(z.Collapsed and"ToggleOff"or"ToggleOn")end)end
G.Parent=v()end)
if x.Description then
z:SetDescription(x.Description)end
if x.MaxHeight then
z:SetMaxHeight(x.MaxHeight)end
if x.Visible==false then
z:Hide()end
return z end
function b_(t,u,v,w,x,y)
local z=ba(t,u)
z.Name,z.Type="Tabbox","Tabbox"
z.Tabs=z.Elements
local A,B,C,D
local E=0
local function F(G)
if not A then
return end
local H={}
for I,J in ab(z.Tabs)do
if J.Visible then
aj(H,J)end end
local I,J=(E-6)/ae(1,#H),nil
for K,L in ab(H)do
local M,N=rawget(L,"Button"),3+(K-1)*I
if M then
M.Position=c(N,0)
M.Size=d(0,I,1,0)
if L.Sign then
local O=L.Label.Text
local P=O==""and-5 or ai(aB(O,12,Enum.Font.GothamBold)+2,I-24)
L.Sign.Position=d(.5,-(P+5)/2,.5,0)
L.Label.Position,L.Label.Size=d(.5,(19-P)/2,0,0),d(0,ae(0,P),1,0)end end
if L==z.ActiveTab then
J=N end end
if not J then
return end
D.length=I
D:SetTarget(J)
if G then
D:Snap()end end
local function G()
F(true)end
z.Arrange=G
z:Mount(function()
local H
H,B=s(nil,"Tabbox",w,y)
A=b("Frame",{Name="Segments",Size=d(1,0,0,f.RowHeight),LayoutOrder=1},B)
a3(A,9)
C=b("Frame",{Name="Lens",BackgroundTransparency=1,Position=d(0,0,0,3),Size=d(0,0,1,-6),ZIndex=3},A)
D=bD(C,a8(C,7,3,false,true),{Axis="X",Width=0,MaxStretch=16,StretchPerSpeed=.04,Squash=2,PressX=0,PressY=0})
z:View(H)
z.Track=A
H.Parent=v()
u:Track(A,function(I)
E=I
return G end)
ap.Bind(A,G)end)
local function H(I)
local J=z.ActiveTab
if J then
p(t,rawget(J,"Frame"),J.Elements)end
z.ActiveTab=I
if z.Opened then
z.Opened(I,J)end
if not A then
return end
for K,L in ab(z.Tabs)do
if rawget(L,"Frame")then
L.Frame.Visible=L==I
local M=L==I and aa.TextPrimary or aa.TextMuted
ac(L.Label,h.Hover,{TextColor3=M})
if L.Sign then
ac(L.Sign,h.Hover,{ImageColor3=M})end end end
if not(I and J)then
C.Visible=I~=nil end
F(not J)end
function z:SetMaxHeight(I)
x.MaxHeight=I
for J,K in ab(z.Tabs)do
K:SetMaxHeight(I)end end
function z:AddTab(I,J,K)
I=tostring(I or"")
local L,M=ba(t,u),I:match"%S"and I or tostring(#z.Tabs+1)
L.Name,L.Type,L.Tabbox,L.Within=M,"SubTab",z,z.Within
if M~=I then
I=""end
function L:Show()
if z.ActiveTab==L then
return end
at"Tab"
H(L)end
function L:Hide()
if z.ActiveTab==L then
H()end end
function L:Update()
local N=not self.Off
if N==self.Visible then
return end
self.Visible=N
if rawget(self,"Button")then
self.Button.Visible=N end
if N and not z.ActiveTab then
H(self)elseif not N and z.ActiveTab==self then
local O
for P,Q in ab(z.Tabs)do
if not O and Q.Visible then
O=Q end end
H(O)end
G()
if z.Relist then
z.Relist()end end
z:Hold(L)
if not z.ActiveTab then
z.ActiveTab=L end
L:Mount(function()
local N=b("Frame",{Name="Tab_"..M,BackgroundTransparency=1,Size=d(1,0,0,0),AutomaticSize=az.Y,LayoutOrder=3,Visible=z.ActiveTab==L},B)
aX(N,f.ElementGap)
L:View(N,N)
L.Button=b("TextButton",{Name=M,BackgroundTransparency=1,ZIndex=4},A)
if not L.Visible then
L.Button.Visible=false end
local function O()
return z.ActiveTab==L and aa.TextPrimary or aa.TextMuted end
L.Label=g(as(L.Button,{Text=I,TextSize=12,TextXAlignment=aq.Center,Position=c(4,0),Size=d(1,-8,1,0),ZIndex=5}),{TextColor3=O})
L.Sign=J and aD(L.Button,J,nil,14,5)
if L.Sign then
g(L.Sign,{ImageColor3=O})end
L.Button.MouseButton1Click:Connect(function()
L:Show()end)
if not u.Building then
F(true)end end)
K=K or x.MaxHeight
if K then
L:SetMaxHeight(K)end
return L,M end
return z end
function ay:AddTabbox(t)
local u=b_(self.W,self.Host,function()
return self.Frame end,self:NextOrder(),al(t)=="table"and t or{},true)
u.Within=self
self:Hold(u)
return u end
local function t(u,v,w)
local x=ba(u.W,u.Host)
x.Dependencies,x.Within={},u
function x.Allows()
if w and not u.Visible then
return false end
for y,z in pairs(x.Dependencies)do
local A,B=z[1],z[2]
local C=A and A.Value
if al(C)=="table"then
C=C[B]and B end
if A and C~=B then
return false end end
return true end
function x:SetupDependencies(y)
x.Dependencies=y or{}
x:Update()end
x:Mount(function()
x:View(v())end)
u:Hold(x)
x:Update()
aj(e.DependencyBoxes,x)
return x end
function ay:AddDependencyBox()
local u=self:NextOrder()
return t(self,function()
local v=b("Frame",{Name="DependencyBox",BackgroundTransparency=1,Size=d(1,0,0,0),AutomaticSize=az.Y,LayoutOrder=u},self.Frame)
aX(v,f.ElementGap)
return v,v end)end
function ay:AddDependencyGroupbox()
if not self.Place then
return self:AddDependencyBox()end
return t(self,function()
return s(self.Card.Parent,"DependencyGroupbox",self.Place)end,true)end
function e:UpdateDependencyBoxes()
if self._changed then
self._changed()end
for u,v in ab(self.DependencyBoxes)do
v:Update()end end
local function u(v,w,x,y)
if al(w)=="table"then
return w elseif al(x)=="table"then
return x,w end
return{Text=w,[v]=x},y end
function ay:AddLabel(...)
local v,w=u("DoesWrap",...)
local x=self:Control({Type="Label",Text=v.Text or"",DoesWrap=v.DoesWrap==true},w,v,e.Labels)
local y,z=self:NextOrder(),v.Size or 13
local A
self:Mount(function()
if v.DoesWrap then
A=g(as(nil,{Name="Label",Text=x.Text,FontFace=aw,TextSize=z,RichText=true,TextWrapped=true,TextTruncate=aH.None,TextYAlignment=Enum.TextYAlignment.Top,Size=d(1,0,0,0),AutomaticSize=az.Y,LineHeight=1.15,LayoutOrder=y}),{TextColor3="TextSecondary"})
x.Instance=A else
local B=cf(self,y,z)
A,x._strip=B.Label,B.Strip
A.Text=x.Text
x.Instance=B.Row end
if not x.Visible then
x.Instance.Visible=false end
x.Instance.Parent=self.Frame
x.Holder,x.TextLabel=x.Instance,A end,x)
function x:SetText(B)
x.Text=B
if A then
A.Text=B end end
return x end
function ay:AddStats(v,w)
local x,y=nil,v
if al(v)~="table"then
x,y=v,w end
y=y or{}
local z,A=self.Host,self.W
local B=self:Control({Type="Stats",Text=y.Text,Values={}},x,nil,x and e.Labels)
local C,D,E={},0,{}
local F,G,H=self:NextOrder(),false,0
local I=aK()
local J,K
local function L(M)
local N=E[M]
if N then
return N end
N={Name=g(as(J,{Name="Name",FontFace=aw,TextSize=13}),{TextColor3="TextSecondary"}),Value=g(as(J,{Name="Value",TextSize=13,TextXAlignment=aq.Right,TextTruncate=aH.None}),{TextColor3="TextPrimary"})}
E[M]=N
return N end
local function M(N)
if N.Rest then
N.Rest(0,0,1,0,0)end
if N.Bar then
N.Bar(0,0,1,0,0)end end
local function N()
G=false
if not J or not J.Parent or e.Unloaded then
return end
local O,P=0,y.Max or 0
if B.Text then
K=K or g(as(J,{Name="Title",FontFace=aw,TextSize=12,Size=d(1,0,0,16)}),{TextColor3="TextMuted"})
O=24 end
if K then
I(K,"Text",B.Text or"")
I(K,"Visible",B.Text~=nil)end
for Q,R in ab(C)do
P=ae(P,R.Amount or 0)end
if y.Sort~=false and not y.Max then
table.sort(C,function(Q,R)
local S,T=Q.Amount or-math.huge,R.Amount or-math.huge
if S==T then
return Q.Added<R.Added end
return S>T end)end
local Q=af(ah(H/10),1,a.BAR_CELLS)
for R,S in ab(C)do
local T=L(R)
local U,V=S.Shown:match"^([%d%.,%-]+)([^%d<>&]+)$"
local W=aB(S.Shown,13,Enum.Font.GothamBold)+6
I(T.Name,"Text",S.Name)
I(T.Name,"Position",c(0,O))
I(T.Name,"Size",d(1,-W-8,0,17))
I(T.Value,"RichText",U~=nil)
I(T.Value,"Text",if U then U..'<font transparency="0.35">'..V.."</font>"else S.Shown)
I(T.Value,"Position",d(1,-W,0,O))
I(T.Value,"Size",c(W,17))
local X=S.Amount and y.Bars~=false
if X then
local Y=P>0 and S.Amount>0 and af(ah(Q*S.Amount/P+.5),1,Q)or 0
if y.Max then
T.Rest=T.Rest or a.Bar(J,2,"TextMuted",I)
T.Rest(O+21,Q,Q,H,.78)end
T.Bar=T.Bar or a.Bar(J,3,bm,I)
T.Bar(O+21,Y,Q,H,y.Max and 0 or ai(.6,(R-1)*.2))else
M(T)end
O+=X and 33 or 25 end
for R,S in ab(E)do
I(S.Name,"Visible",R<=#C)
I(S.Value,"Visible",R<=#C)
if R>#C then
M(S)end end
I(J,"Size",d(1,0,0,ae(0,O-8)))
I(J,"Visible",B.Visible and O>0)end
local function O()
if G or not J then
return end
G=true
z:Shown(N)end
self:Mount(function()
J=b("Frame",{Name="Stats",BackgroundTransparency=1,Size=d(1,0,0,0),LayoutOrder=F},self.Frame)
B.Instance,B.Holder=J,J
z:Track(J,function(P)
H=P
return N end)
ap.Bind(J,O)end,B)
function B:Set(P,Q,R)
P=tostring(P)
local S
for T,U in ab(C)do
if U.Name==P then
S=T end end
B.Values[P]=Q
if Q==nil then
if S then
table.remove(C,S)end
return O()end
local T=al(Q)=="number"and Q==Q and ak(Q)<math.huge and Q or nil
R=tostring(R or(T and ah(T*100+.5)/100 ..(y.Suffix or""))or Q)
local U=C[S]
if not U then
D+=1
U={Name=P,Added=D}
aj(C,U)elseif U.Amount==T and U.Shown==R then
return end
U.Amount,U.Shown=T,R
O()end
function B:Remove(P)
B:Set(P)end
function B:Clear()
C={}
aI(B.Values)
O()end
function B:SetText(P)
B.Text=P
O()end
function B:SetVisible(P)
B.Visible=P
O()end
return B end
function a.Divider(v,w,x)
local y,z=b("Frame",{Name="Divider",BackgroundTransparency=1,Size=d(1,0,0,w and 16 or 10)}),9
for A,B in pairs(x)do
y[A]=B end
y.Parent=v
if w then
z=aB(w,12,Enum.Font.GothamMedium)/2+9
g(as(y,{Text=w,FontFace=aw,TextSize=12,TextXAlignment=aq.Center,Size=ag(1,1),ZIndex=3}),{TextColor3="TextMuted"})end
for A=0,1 do
local B=g(b("Frame",{AnchorPoint=ad(A,.5),Position=d(A,0,.5,0),Size=d(.5,-z,0,1),BackgroundTransparency=.55},y),{BackgroundColor3="Rim"})
b("UIGradient",{Rotation=A==0 and 0 or 180,Transparency=aU(0,1,1,.3)},B)end
if w then
return y end
local A=g(b("Frame",{AnchorPoint=ad(.5,.5),Position=ag(.5,.5),Size=c(4,4),BackgroundTransparency=.15},y),{BackgroundColor3="Accent"})
an(A,1)
return y end
function ay:AddDivider(v)
local w=al(v)=="table"and v or{Text=v}
local x,y,z=w.MarginTop or w.Margin or 0,w.MarginBottom or w.Margin or 0,self:NextOrder()
local A=self:Control({Type="Divider",Text=w.Text,MarginTop=x,MarginBottom=y},nil,w)
self:Mount(function()
local B=self.Frame
if x+y>0 then
B=b("Frame",{Name="Margins",BackgroundTransparency=1,Size=d(1,0,0,(w.Text and 16 or 10)+x+y),LayoutOrder=z},B)end
local C=a.Divider(B,w.Text,{LayoutOrder=z,Position=x>0 and c(0,x)or nil})
A.Holder=B==self.Frame and C or B
if not A.Visible then
A.Holder.Visible=false end end,A)
return A end
local v=1.6
local w={}
a.Button=w
function w.Color(x)
if a.Painted.Buttons then
return ar(1,1,1)end
return x.Risky and not x.Disabled and aa.Danger or aa.LensTint end
function w.Clear(x)
if x.Disabled then
return.95 end
return a.Painted.Buttons and.15 or x.Risky and.82 or.83 end
function w.Rim(x)
return x.Disabled and.9 or x.Risky and.55 or.76 end
function w.Light(x)
return x.Risky and aa.Danger or aa.Accent end
function w.Text(x)
return x.Risky and a.RiskyText()or aa.TextPrimary end
function ay:AddButton(...)
local x,y=self.W,self:NextOrder()
local z
local A={}
local function B()
local C=0
for D,E in ab(A)do
if E.Visible then
C+=1 end end
for D,E in ab(A)do
local F=E.Visible and rawget(E,"Holder")
if F then
F.Size=d(1/C,-(8*(C-1))/C,1,0)end end
z.Visible=C>0 end
local function C(D,E)
local F=self:Control({Type=A[1]and"SubButton"or"Button",Text=D.Text or"Button",Func=D.Func or D.Callback,Risky=D.Risky==true,DoubleClick=D.DoubleClick==true,Icon=D.Icon or D.IconName},E,D,e.Buttons)
local G=#A+1
local H,I,J,K
local function L()
if K then
K:Destroy()end
K=aD(F.Holder,F.Icon,nil,15,4)
if K then
K.Position=d(0,18,.5,0)
g(K,{ImageColor3=function()
return w.Text(F)end,ImageTransparency=function()
return F.Disabled and.55 or 0 end})end
H.Position=c(K and 30 or 6,0)
F:_fit()end
local function M()
if not z then
z=b("Frame",{Name="Buttons",BackgroundTransparency=1,Size=d(1,0,0,f.RowHeight),LayoutOrder=y},self.Frame)
b("UIListLayout",{FillDirection=Enum.FillDirection.Horizontal,SortOrder=Enum.SortOrder.LayoutOrder,Padding=ao(0,8)},z)end
local N=g(b("TextButton",{Name="Button",LayoutOrder=G,ClipsDescendants=true,Visible=F.Visible}),{BackgroundColor3=function()
return w.Color(F)end,BackgroundTransparency=function()
return w.Clear(F)end})
ap.Corner(N,9,"ButtonCorner",9)
g(b("UIGradient",{Transparency=aU(0,0,1,.2)},N),a2("Buttons",90))
I=g(ap.Border(N),{Color=F.Risky and"Danger"or"Rim"})
H=g(as(N,{Text=F.Text,TextSize=13,TextXAlignment=aq.Center,Size=d(1,-12,1,0),Position=c(6,0),ZIndex=4}),{TextColor3=function()
return w.Text(F)end})
local function O()
H.TextTransparency=F.Disabled and.55 or 0
if K then
K.ImageTransparency=H.TextTransparency end
I.Transparency=w.Rim(F)
ac(N,h.Now,{BackgroundColor3=w.Color(F),BackgroundTransparency=w.Clear(F)})end
O()
F._paint=O
local P
local function Q(R)
if not P and R then
P=a.Grain(N,3,N.AbsoluteSize.X/x.Scale.Scale-8,25,328,a.ENDS,{ImageColor3=function()
return w.Light(F)end})
if not P then
return end
P.AnchorPoint,P.Position,P.Size=ad(.5,.5),ag(.5,.5),d(1,-8,0,25)
P.ImageTransparency=1 end
if P then
ac(P,R and h.Hover or h.Leave,{ImageTransparency=R and a.Faint(.1)or 1})end end
local R,S=false,false
local function T(U)
if U==S or(U and a.Painted.Buttons)then
return end
S=U
ac(N,h.Hover,{BackgroundColor3=U and w.Light(F)or w.Color(F)})
ac(N,h.Hover,{BackgroundTransparency=U and 0 or w.Clear(F)-(R and.1 or 0)})
ac(H,h.Hover,{TextColor3=U and aM()or w.Text(F)})
if K then
ac(K,h.Hover,{ImageColor3=U and aM()or w.Text(F)})end
if P then
P.ImageColor3=U and aM()or w.Light(F)end end
local U,V
local function W(X)
if not V then
if X==0 then
return end
local Y=b("UIScale",{},N)
V=bL(av.Quick,av.Give,0,function(Z)
Y.Scale=1-Z*.035 end,.004)end
V:Set(X)
if X==1 then
V.velocity+=20 end end
local function X()
J=nil
H.Text=F.Text
ac(H,h.Hover,{TextColor3=w.Text(F)})
ac(U,h.Exit,{Size=d(0,0,0,2)})end
N.MouseEnter:Connect(function()
if not F.Disabled then
R=true
ac(N,h.Hover,{BackgroundTransparency=w.Clear(F)-.1})
ac(I,h.Hover,{Transparency=.15,Color=w.Light(F)})
Q(true)
at"Hover"end
F:_tip(N)end)
N.MouseLeave:Connect(function()
R=false
T(false)
ac(N,h.Leave,{BackgroundTransparency=w.Clear(F)})
ac(I,h.Leave,{Transparency=w.Rim(F),Color=F.Risky and aa.Danger or aa.Rim})
Q(false)
W(0)
x:HideTooltip(N)end)
N.MouseButton1Down:Connect(function()
if F.Disabled then
return end
W(1)
T(true)end)
N.MouseButton1Up:Connect(function()
W(0)
T(false)end)
N.MouseButton1Click:Connect(function()
if F.Disabled then
return end
cE(N,3)
at(F.Risky and"Close"or"Press")
if F.DoubleClick and not D.Confirm and not J then
local Y={}
J=Y
H.Text="Click again to confirm"
ac(H,h.Hover,{TextColor3=aa.Warning})
U=U or g(b("Frame",{Name="Fuse",AnchorPoint=ad(.5,1),Position=d(.5,0,1,0),ZIndex=4},N),{BackgroundColor3="Warning"})
U.Size=d(1,0,0,2)
ac(U,TweenInfo.new(v,Enum.EasingStyle.Linear),{Size=d(0,0,0,2)})
au(v,function()
if J==Y then
X()end end)
return end
if J then
X()end
if D.Confirm then
return x:Ask({Title=F.Text,Text=D.Confirm,Buttons={"Cancel",{Text=F.Text,Risky=F.Risky,Primary=true,Func=F.Func}}},N)end
e:SafeCallback(F.Func)end)
F.Holder,F._field,F._words,F._inset,F._taken=N,N,H,4,6
if F.Icon then
L()end
N.Parent=z
B()end
function F:SetText(N)
F.Text=N
if H and not J then
H.Text=N end end
function F:SetIcon(N)
F.Icon=N
if H then
L()end end
function F:SetVisible(N)
j.SetVisible(F,N)
if H then
B()end end
function F:AddButton(...)
F.SubButton=C(u("Func",...))
return F.SubButton end
function F._gone()
aE(A,F)
if F.Type=="Button"then
for N,O in ab(table.clone(A))do
O:Destroy()end end
if z and A[1]then
B()elseif z then
z:Destroy()end end
aj(A,F)
self:Mount(M,F)
return F end
return C(u("Func",...))end end
bq.Settings=function(i,j,k)
local l=i.W
local m=(l.Level or 1)+1
local n=setmetatable({Level=m,OpenPopup=function(n,o,p,q,r)
l:OpenPopup(o,p,q,r or m)end,ClosePopup=function(n,o)
l:ClosePopup(o or m)end},{__index=l,__newindex=l})
local o=bF(n)
local p=ba(n,o)
p.Type,p.Parent,p.Within,p.Width="Settings",j,i,k.Width
local q,r,s,t,u
local function v(w)
s.Parent,s.Visible,s.Position,s.Size=n.Overlay,w,c(-4000,0),c(ai(p.Width or 250,n.Holder.Size.X.Offset-16),40)end
function o.Attach()
v(not o.Scope.hidden)end
local function w()
return math.ceil(t.AbsoluteContentSize.Y/n.Scale.Scale)+24 end
i:Mount(function()
q=g(b("TextButton",{Name="Gear",BackgroundTransparency=.84,TextSize=12,Size=c(24,24),LayoutOrder=700,ZIndex=5},j:_strip()),{BackgroundColor3="LensTint",TextColor3="TextSecondary",FontFace=a6.Bold.FontFace})
an(q,7)
g(b("UIStroke",{ApplyStrokeMode=Enum.ApplyStrokeMode.Border,Transparency=.55},q),{Color="Rim"})
r=aD(q,"settings",nil,15,5)
if r then
r.Position=ag(.5,.5)
g(r,{ImageColor3="TextSecondary"})else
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
s=b("ScrollingFrame",{Name="Content",BackgroundTransparency=1,CanvasSize=d(),ScrollBarThickness=2,ScrollingDirection=Enum.ScrollingDirection.Y,ZIndex=2},n.Overlay)
g(s,{ScrollBarImageColor3="Accent"})
b("UIPadding",{PaddingTop=ao(0,12),PaddingLeft=ao(0,12),PaddingRight=ao(0,12)},s)
t=aX(s,f.ElementGap)
p.Frame,p.Holder,p.Container=s,s,s
t:GetPropertyChangedSignal"AbsoluteContentSize":Connect(function()
if not u then
return end
s.CanvasSize=c(0,w())
u.Fit(w())end)end)
function p:Open()
i.Host:Build()
if u or not(q and q.Parent)or j.Disabled or not j.Visible then
return end
o.Scope.hidden=false
o:Build()
v(true)
bU(o.Scope)
o:CatchUp()
local x,y=s.Size.X.Offset,ai(w(),n.Holder.Size.Y.Offset-40)
s.CanvasSize=c(0,w())
local z=b("Frame",{Name="SettingsCard",Size=c(x,0),ClipsDescendants=true})
bo(z,12,30)
n:PlacePopup(z,q,8,y)
s.Parent,s.Position,s.Size=z,d(),ag(1,1)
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
aE(j.Addons,p)
o:Drop()
if q then
q:Destroy()end
if s then
s:Destroy()end end
aj(j.Addons,p)
j.Settings=p
return p end
do
local i,j,k=44,24,18
local l=14
local m,n=8,5
local function o(p,q)
local r=g(b("Frame",{Name="Switch",Size=c(i,j),LayoutOrder=1000,ZIndex=3}),{BackgroundColor3="Field",BackgroundTransparency=cp})
ap.Corner(r,m,"SwitchCorner",m)
local s=g(b("UIStroke",{},r),{Color=bM})
local t=bO(r,k,nil,6)
ap.Corner(t,n,"SwitchCorner",m)
local u,v,w
local x=a.Lit(q,cl)
local function y()
u=b8(r,4,x,"Toggles")
v=u:FindFirstChildOfClass"UIGradient"
ap.Corner(u,m,"SwitchCorner",m)
u.Size=ag(1,1)
u.BackgroundTransparency=1
w=cb(u,5,cs,.1)
w.from=64
w.Label.Size=c(20,20)
w:Fit(26)
w:Draw()end
local z,A,B=q.Value and 1 or 0,0,0
local C=aK()
local function D()
local E=ai(6,ak(A)*1.2)+B*5
local F=l+(k-l)*z
local G=F-2*z+E
local H=F-ai(3,E*.3)
local I=j/2
local J=I+(i-j)*z+(.5-af(z,0,1))*B*5
C(t,"Position",c(J,j/2))
C(t,"Size",c(G,H))end
local E=bL(av.Move,av.Give,z,function(E,F)
z,A=E,F
D()end,.002)
local F
local function G()
local H,I=q.Value,aa.Knob
if not H then
I=cD()elseif not a.Current.paint.Knobs and aa.Knob.G<=.5 then
I=ar(1,1,1)end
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
F=bL(av.Quick,av.Give,0,function(L)
if L==B then
return end
B=L
D()end,.002)end
F:Set(K)end
function I.hold(K,L,M)
local N=(K.Position.X-r.AbsolutePosition.X)/L
local O,P,Q,R=K.Position,nil,i-j,nil
I.press(1)
aS(K,function(S)
local T=S-O
if N<-8 or N>i+8 then
return end
if not P then
if ak(T.X)<5 or ak(T.Y)>ak(T.X)then
return end
P,I.sliding=z-T.X/L/Q,true
R=K.UserInputType==aF.Touch and r:FindFirstAncestorWhichIsA"ScrollingFrame"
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
M(if ak(U)>12 then U>0 else z>.5)end end)end
function I.hover(K)
J=K
if u then
w:Hover(K and q.Value)end end
p.SetControl(r,i)
return I end
local function p(q,r)
local s=b("Frame",{Name="Checkbox",Size=c(20,20),LayoutOrder=1000,ZIndex=3})
a3(s,7,true)
local t=a.Lit(r,cl)
local u=b8(s,4,t,"Toggles")
u.AnchorPoint,u.Position=ad(.5,.5),ag(.5,.5)
ap.Corner(u,7,"ButtonCorner",9)
local v=u:FindFirstChildOfClass"UIGradient"
local function w()
return r.Value and(r.Disabled and.6 or 0)or 1 end
local function x()
return ag(r.Value and 1 or.6,r.Value and 1 or.6)end
local y=cu(s,5)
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
return a.RiskyText()end
return u.Value and aa.TextPrimary or aa.TextSecondary end
local function A()
x.Label.TextTransparency=u.Disabled and.5 or 0
y.dim()end
self:Mount(function()
x=cf(self,w)
x.Label.Text=u.Text
g(x.Label,{TextColor3=z})
y=if v then p(x,u)else o(x,u)
local B=g(b("TextButton",{Name="Hitbox",AnchorPoint=ad(.5,.5),Position=ag(.5,.5),Size=d(1,8,1,6),BackgroundTransparency=1,ZIndex=1},x.Row),{BackgroundColor3="LensTint"})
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
if u.Disabled or not aN(D)then
return end
y.hold(D,s.Scale.Scale,function(E)
C=os.clock()
if E==u.Value or u.Disabled then
return y.render(false)end
task.spawn(u.SetValue,u,E)
at(E and"ToggleOn"or"ToggleOff")end)end)end
B.MouseButton1Click:Connect(function()
if u.Disabled or y.sliding or os.clock()-C<.05 then
return end
local D=not u.Value
task.spawn(u.SetValue,u,D)
at(D and"ToggleOn"or"ToggleOff")end)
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
br(u)end
function u:SetText(B)
u.Text=B
if x then
x.Label.Text=B end end
return u end
function ay:AddCheckbox(q,r)
return self:AddToggle(q,aV(r or{},{Checkbox=true}))end end
local b0
do
local function i()
return ap.Get("SliderHeight",20)end
local function j()
return ah(i()/2)end
function b0(k)
k.CornerRadius=ao(0,ah(i()*.35+.5))end
local function k(l)
l.CornerRadius=ao(0,ah(i()*.2+.5))end
local function l(m,n,o,p,q)
local r,s=m.W,m.Host
local t=n.Compact
local u=b("Frame",{Name="Slider",BackgroundTransparency=1,LayoutOrder=p})
local v,w=i(),j()
local x,y,z=0,0,0
local function A()
z=ae(aB(q(n.Min),12,Enum.Font.GothamBold),aB(q(n.Max),12,Enum.Font.GothamBold))+14
if not t then
return end
x=ae(62,aB(n.Text,13,Enum.Font.GothamMedium)+10)
y=ae(46,z)end
A()
local B=g(as(u,{Name="Label",Text=n.Text,FontFace=aw,TextSize=13,Size=t and d(0,x,1,0)or d(1,-z,0,18),ZIndex=2}),{TextColor3="TextSecondary"})
local C=g(as(u,{Name="Value",TextSize=12,FontFace=bj,TextTruncate=aH.None,TextXAlignment=aq.Right,AnchorPoint=ad(1,t and.5 or 0),Position=t and d(1,0,.5,0)or d(1,0,0,0),ZIndex=2}),{TextColor3="TextPrimary"})
local D=g(b("Frame",{Name="Tube",AnchorPoint=ad(0,t and.5 or 1),Position=t and d(0,x,.5,0)or d(0,0,1,0),Size=d(1,-x-y,0,v),ZIndex=2},u),{BackgroundColor3="Field",BackgroundTransparency=cp})
ap.Bind(b("UICorner",{},D),b0)
g(b("UIStroke",{Transparency=.78},D),{Color=bM})
local E=a.Lit(n,cB)
local F=b8(D,3,E,"Sliders")
ap.Bind(b("UICorner",{},F),b0)
local G=cb(F,4,ct,.1)
local H=bO(D,v-4,nil,6)
ap.Bind(b("UICorner",{},H),k)
local I,J
local K=aK()
local L={}
local function M()
local N=n.Max-n.Min
local O=n.Rounding==0 and N>=2 and N<=12 and ah(N-1)or 0
for P=1,ae(O,#L)do
local Q=L[P]
if not Q then
Q={Frame=b("Frame",{AnchorPoint=ad(.5,.5),Size=c(2,6),ZIndex=5},D)}
an(Q.Frame,1)
g(Q.Frame,{BackgroundColor3=function()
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
O=aB(Q,12,Enum.Font.GothamBold)+4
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
I=g(as(D,{Name="Bubble",Text=N,TextSize=11,TextTruncate=aH.None,TextXAlignment=aq.Center,AnchorPoint=ad(.5,1),Size=c(O+12,20),BackgroundTransparency=0,ZIndex=8}),{BackgroundColor3="Accent",TextColor3=aM})
an(I,6)
J=b("UIScale",{Scale=0},I)end
ac(J,R and h.Enter or h.Exit,{Scale=R and 1 or 0})end
local R=b("TextButton",{Name="Hitbox",BackgroundTransparency=1,Position=c(0,-4),Size=d(1,0,1,8),ZIndex=10},D)
local S=aK()
local T,U=false,false
local V,W
local X,Y=0,0
local Z=0
local _,aY=0,0
local bh,bs=0,0
local bG,ch=0,0
local cx=0
local function cy()
local cG=w+4
local cH=ah(cG*(1-X)+.5)
K(F,"Size",d(X,cH,1,0))
G:Fit(X*cx+cH,v)
local cI=ai(4,ak(Y)/160)
local cJ=(X>.5 and 1 or-1)*bG-math.sign(Y)*cI/2
K(H,"Position",d(X,cH-cG/2+cJ,.5,0))
K(H,"Size",c(w+bh*3+cI-bG*2,v-4+bh*2-cI*.3+bG))
if I then
K(I,"Position",d(X,cH-cG/2,0,-5))end
for cK,cL in ab(L)do
local cM=cL.Pct<=X+.001
cL.Lit=cM
S(cL.Frame,"BackgroundColor3",cM and aa.Knob or aa.Glyph)
S(cL.Frame,"BackgroundTransparency",cM and 1 or.6)end end
s:Track(D,function(cG)
cx=cG
return cy end)
local cG
if t then
s:Track(u,function(cH)
cG=function()
local cI=ah(af(cH-y-52,0,x))
K(B,"Size",d(0,ae(0,cI-8),1,0))
K(D,"Position",d(0,cI,.5,0))
D.Size=d(1,-cI-y,0,v)end
return cG end,true)end
local function cH()
A()
if cG then
cG()elseif not t then
K(B,"Size",d(1,-z,0,18))end end
local cI=v
local cJ=aA.Room*aZ()
ap.Bind(u,function()
v,w=i(),j()
u.Size=d(1,0,0,t and ae(f.RowHeight,v)or 22+v)
if cJ~=aA.Room*aZ()then
cJ=aA.Room*aZ()
cH()
local cK=N
if cK then
N=nil
P(cK)end end
if v==cI then
return end
cI=v
D.Size=d(1,D.Size.X.Offset,0,v)
M()
cy()end)
local function cK(cL)
if n.Max==n.Min then
return 0 end
return af((cL-n.Min)/(n.Max-n.Min),0,1)end
X=cK(n.Value)
local function cL(cM)
if not W then
return cM end
local cN=cM*W
local cO=ah(cN+.5)
local cP=(cN-cO)*2
return(cO+math.sign(cP)*ak(cP)^2.2/2)/W end
local cM={Whole=true}
function cM:Step(cN)
local cO=ae(1,cx-w-4)
local cP,cQ=cK(n.Value),0
if V then
cP=cL(af(V,0,1))
Z+=((cP-X+_)*cO/cN-Z)*(1-math.exp(-cN/.04))
_,aY=am.Solve(_,aY,0,av.Grip,1,cN)
X,Y=cP+_,Z+aY*cO
cQ=ai(1,ae(-V,V-1,0)*cO/40)else
local cR
X,cR=am.Solve(X,Y/cO,cP,av.Move,av.Give,cN)
Y=cR*cO
if X<0 or X>1 then
X,ch,Y=af(X,0,1),ch+ai(8,ak(Y)/40),0 end end
local cR=U and 1 or T and.4 or 0
bh,bs=am.Solve(bh,bs,cR,U and av.Quick or av.Move,av.Give,cN)
bG,ch=am.Solve(bG,ch,cQ,av.Quick,av.Give,cN)
if ak(X-cP)*cO>.15 or ak(Y)>3 or ak(aY)*cO>3 or ak(bh-cR)+ak(bG-cQ)>.02 or ak(bs)+ak(ch)>.4 then
return true end
X,Y,_,aY,bh,bs,bG,ch=cP,0,0,0,cR,0,cQ,0
return false end
function cM:Render()
G.drive=U and 3+ai(15,ak(Y)/40)or nil
cy()end
local cN=0
local function cO(cP)
local cQ,cR=D.AbsolutePosition.X,D.AbsoluteSize.X
if cR<=0 then
return end
local cS=(w+4)/2*r.Scale.Scale
local cT=V
V=(cP-cN-cQ-cS)/ae(1,cR-cS*2)
if cT and(V>=1 and cT<1 or V<=0 and cT>0)then
ch+=ai(8,ak(Y)/40)
at"End"end
task.spawn(n.SetValue,n,n.Min+(n.Max-n.Min)*af(V,0,1))
am.Wake(cM)end
local function cP(cQ,cR)
local cS=ah((n.Max-n.Min)*10^n.Rounding+.5)
W=cS>=1 and cx/cS>=10 and cS or nil
local cT=X
V,Z=X,0
cN=cQ-D.AbsolutePosition.X-((w+4)/2+X*(cx-w-4))*r.Scale.Scale
if not cR then
cN=0
cO(cQ)end
_,aY=cT-cL(af(V,0,1)),cR and 0 or Y/ae(1,cx-w-4)end
local function cQ(cR)
U=cR
at(cR and"Press"or"ToggleOff")
G:Hold(cR)
Q(cR)
am.Wake(cM)end
R.MouseEnter:Connect(function()
if not n.Disabled then
T=true
G:Hover(true)
at"Hover"
am.Wake(cM)end
n:_tip(R)end)
R.MouseLeave:Connect(function()
T=false
G:Hover(false)
am.Wake(cM)
r:HideTooltip(R)end)
R.InputBegan:Connect(function(cR)
if not aN(cR)or n.Disabled or U then
return end
local cS=cR.UserInputType==aF.Touch
local cT,cU=cR.Position,nil
local cV=D.AbsolutePosition.X+((w+4)/2+X*(cx-w-4))*r.Scale.Scale
local cW=ak(cT.X-cV)<=(w/2+(cS and 14 or 3))*r.Scale.Scale
local function cX(cY)
cU=cS and R:FindFirstAncestorWhichIsA"ScrollingFrame"
if cU then
cU.ScrollingEnabled=false end
cQ(true)
cP(cY,cW)end
if cW or not cS then
cX(cT.X)end
local cY=false
aS(cR,function(cZ)
if n.Disabled then
return end
if not U and not cY then
local c_,c0=ak(cZ.X-cT.X),ak(cZ.Y-cT.Y)
if ae(c_,c0)<8 then
return end
cY=c0>c_
if not cY then
cX(cZ.X)end end
if U then
cO(cZ.X)end end,function(cZ,c_)
if not U then
if cY or c_ or n.Disabled then
return end
cX(cT.X)end
if cU then
cU.ScrollingEnabled=true end
V,_,aY=nil,0,0
Y=af(cZ.X/r.Scale.Scale*.3,-160,160)
cQ(false)end)end)
local cR
local cS=b("TextButton",{Name="Type",BackgroundTransparency=1,AnchorPoint=ad(1,1),Position=d(1,4,1,0),Size=d(1,12,1,3),ZIndex=11},C)
cS.MouseButton1Click:Connect(function()
if n.Disabled or cR or o.AllowRightClickInput==false then
return end
cR=b("TextBox",{Name="Number",BackgroundTransparency=1,TextXAlignment=aq.Right,TextSize=12*aZ(),FontFace=aA.Bold,TextColor3=bm(),Text=string.format("%."..n.Rounding.."f",n.Value),ClearTextOnFocus=false,AnchorPoint=C.AnchorPoint,Position=C.Position,Size=c(ae(t and y-10 or 64,O),18),ZIndex=12},u)
b("Frame",{BackgroundColor3=bm(),AnchorPoint=ad(1,1),Position=ag(1,1),Size=c(ae(28,O),1),ZIndex=12},cR)
C.Visible=false
cR.FocusLost:Connect(function()
local cT=not n.Disabled and(tonumber(cR.Text)or tonumber((cR.Text:gsub("[^%d%.%-]",""))))
cR:Destroy()
cR,C.Visible=nil,true
if cT then
task.spawn(n.SetValue,n,cT)end end)
cR:CaptureFocus()
cR.CursorPosition,cR.SelectionStart=#cR.Text+1,1 end)
local cT={Holder=u,Label=B,Refit=cH}
function cT.range()
cH()
M()
cy()end
function cT.show(cU)
P(q(n.Value))
if V then
return end
if cU then
if X~=cK(n.Value)then
am.Wake(cM)end else
X,Y=cK(n.Value),0
cy()end end
function cT.changed(cU)
if cU then
G:Wake(1.2)end
if U then
at("Tick",.9+.25*cK(n.Value))end end
function cT.disable(cU)
B.TextTransparency=cU and.5 or 0
C.TextTransparency=cU and.5 or 0
F:FindFirstChildOfClass"UIGradient".Color=E()
F.BackgroundTransparency=cU and.6 or 0
G:Show(not cU,true)
H.BackgroundTransparency=cU and.3 or 0 end
return cT end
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
local v=p.Rounding>0 and string.format("%."..p.Rounding.."f",t)or tostring(ah(t+.5))
v=p.Prefix..v..p.Suffix
return if p.HideMax==false then v.."/"..p.Prefix..p.Max..p.Suffix else v end
local function t(u)
local v,w,x=p.Min,ae(p.Min,p.Max),10^p.Rounding
u=ah(af(u,v,w)*x+.5)/x
if u>w then
u=ah(w*x)/x elseif u<v then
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
br(p,u)end end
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
aj(u,{Key=x,Raw=y,Label=z,Plain=B,Image=q.ValueImages[x]or q.ValueImages[y]or A or nil})end
if q.SpecialType=="Player"then
for x,y in ab(a4:GetPlayers())do
if y~=a4.LocalPlayer or o.ExcludeLocalPlayer==false then
w(y.Name,y,y.DisplayName,o.EnablePlayerImages and"rbxthumb://type=AvatarHeadShot&id="..y.UserId.."&w=48&h=48")end end elseif q.SpecialType=="Team"then
for x,y in ab(aO"Teams":GetTeams())do
w(y.Name,y,y.Name)end elseif#q.Values>0 then
for x,y in ab(q.Values)do
if al(y)=="table"and y.DropdownDivider then
aj(u,{Divider=true,Title=y.Title and tostring(y.Title),Plain=""})else
w(y,y,y)end end else
local x={}
for y in pairs(q.Values)do
aj(x,y)end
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
aj(x,w and tostring(w(if q.Multi then A.Raw else tostring(A.Raw)))or A.Label)
y=y or A.Image end end
return x,y end
local x=q.Value
if x==nil or not table.find(q.Values,x)then
return{}end
return{tostring(x)}end
local function w(x,y,z)
local A=aD(x,y,nil,18,4)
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
q:_fit()end
if#K==0 then
I(o.Placeholder or"Select...",aa.TextMuted)else
local M=table.concat(K,", ")
if#K>1 and aB(M,13,Enum.Font.GothamMedium)>F+B.Size.X.Offset-4 then
M=#K.." picked"end
I(M,aa.TextPrimary)end end
local K
local function L()
J()
if K then
K()end
br(q)end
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
T=ae(T,ai(320,aB(V.Plain,13,Enum.Font.GothamMedium)*1.05+62+S))end end
local U,V,W=p:ToLocal(z.AbsolutePosition),z.AbsoluteSize/p.Scale.Scale,p.Holder.Size
local X=U.X+V.X
local Y=U.X+T>W.X.Offset-f.PagePadding
if Y and X-T<f.PagePadding then
T=x.AbsoluteSize.X/p.Scale.Scale end
T=ah(T+.5)
local Z=q.Multi and#O>1 and j or 0
local _=12+Q+Z
local aY=(ae(W.Y.Offset-U.Y-V.Y,U.Y)-15-_)//i
if aY<l then
aY=(W.Y.Offset-16-_)//i end
aY=af(aY,1,o.MaxVisibleDropdownItems or k)
local function bh(bs)
return _+af(bs,1,aY)*i end
local bs=bh(#O)
local bG=b("Frame",{Name="DropdownDrawer",Size=c(T,0),ClipsDescendants=true,ZIndex=1},nil)
bo(bG,12,40)
p:PlacePopup(bG,z,6,bs)
if Y then
bG.Position=c(X-T,bG.Position.Y.Offset)end
local ch
local cx
if P then
local cy=aD(bG,"search",nil,15,3)
if cy then
cy.Position=c(21,22)
g(cy,{ImageColor3="TextMuted"})end
g(b("Frame",{Position=c(10,Q+1),Size=d(1,-20,0,1),BackgroundTransparency=.82,ZIndex=3},bG),{BackgroundColor3="Rim"})
cx=g(b("TextBox",{BackgroundTransparency=1,Position=c(36,4),Size=d(1,-46,0,Q-2),Text="",PlaceholderText="Search",FontFace=aw,TextSize=13,TextXAlignment=aq.Left,ClearTextOnFocus=false,ZIndex=3},bG),{TextColor3="TextPrimary",PlaceholderColor3="TextMuted",FontFace=a6.Medium.FontFace})
a5(cx)end
local cy=b("ScrollingFrame",{BackgroundTransparency=1,Position=c(0,6+Q),Size=d(1,0,1,-_),CanvasSize=d(),ScrollBarThickness=2,ScrollingDirection=Enum.ScrollingDirection.Y,ZIndex=2},bG)
g(cy,{ScrollBarImageColor3="Accent"})
local cG=b("Frame",{BackgroundTransparency=1,Position=c(6,0),Size=d(1,-12,0,i),Visible=false,ZIndex=2},cy)
local cH=g(b("Frame",{AnchorPoint=ad(.5,.5),Position=ag(.5,.5),Size=ag(1,1),BackgroundTransparency=.92,ZIndex=2},cG),{BackgroundColor3="LensTint"})
an(cH,8)
local cI=bD(cG,cH,bT.ListLens)
local cJ=ck{{cH,"BackgroundTransparency"}}
cJ(0)
local cK
local cL=bs-_
local cM,cN,cO,cP={},{},{},{}
K=function()
for cQ,cR in pairs(cP)do
cR()end end
local cQ=q.Multi and q.DragSelect and not e.IsMobile
local function cR(cS,cT)
local cU=q.Value
local function cV(cW)
if not M then
return end
local cX=af((cW.Y-cy.AbsolutePosition.Y+cy.CanvasPosition.Y)//(i*p.Scale.Scale)+1,1,#cN)
q.Value=table.clone(cU)
for cY=ai(cS,cX),ae(cS,cX)do
local cZ=cN[cY].Key
if cZ~=nil and not q.DisabledValues[cZ]then
q.Value[cZ]=not cU[cZ]or nil end end
J()
if K then
K()end end
cV(cT.Position)
aS(cT,cV,L)end
local function cS(cT)
local cU=cN[cT]
local cV=(cT-1)*i
if cU.Divider then
return aj(cM,(a.Divider(cy,cU.Title,{Position=c(12,cV),Size=d(1,-24,0,i),ZIndex=3})))end
local cW=b("TextButton",{Name=cU.Label,BackgroundTransparency=1,Position=c(6,cV),Size=d(1,-12,0,i),ZIndex=3},cy)
aj(cM,cW)
local cX=q.DisabledValues[cU.Key]
local cY=cU.Image and w(cW,cU.Image,19)
if cY and cX then
cY.ImageTransparency=.55 end
local cZ=as(cW,{Text=cU.Label,FontFace=aw,TextSize=13,RichText=cU.Label~=cU.Plain or nil,Position=c(10+S,0),Size=d(0,T-52-S,1,0),TextColor3=u(cU.Key)and aa.TextPrimary or aa.TextSecondary,TextTransparency=cX and.55 or 0,ZIndex=4})
local c_,c0
local function c1()
c_=a8(cW,8,2)
c_.Size,c_.BackgroundTransparency=d(1,0,1,-2),1
c0=bC(cW,4,20,20,6)
c0.Position=d(0,T-30,.5,0)
local c2=aD(c0,"check",nil,14,5)
if c2 then
c2.Position,c2.ImageColor3=ag(.5,.5),aM()end end
local c2
local function c3(c4)
local c5=u(cU.Key)
if c5==c2 then
return end
c2=c5
local c6=c5 and aa.TextPrimary or aa.TextSecondary
if c5 and not c_ then
c1()end
if c_ then
c0.Visible=c5
local c7=c5 and b9()or 1
if c4 then
c_.BackgroundTransparency=c7 else
ac(c_,h.Hover,{BackgroundTransparency=c7})end end
if c4 then
cZ.TextColor3=c6 else
ac(cZ,h.Hover,{TextColor3=c6})end end
c3(true)
cP[cT]=c3
cW.MouseEnter:Connect(function()
cI:SetTarget(cV)
if not cG.Visible then
cI:Snap()end
cG.Visible=true
if not cK then
cJ(1,h.Hover)end
cK=cT
if not u(cU.Key)then
ac(cZ,h.Hover,{TextColor3=aa.TextPrimary})end end)
cW.MouseLeave:Connect(function()
task.defer(function()
if cK~=cT or not cW.Parent then
return end
cK=nil
cJ(0,h.Leave)end)
if not u(cU.Key)then
ac(cZ,h.Leave,{TextColor3=aa.TextSecondary})end end)
if cQ then
return cW.InputBegan:Connect(function(c4)
if not cX and c4.UserInputType==aF.MouseButton1 then
cR(cT,c4)end end)end
cW.MouseButton1Click:Connect(function()
if cX then
return end
if q.Multi then
q.Value[cU.Key]=(not q.Value[cU.Key])or nil
task.spawn(L)else
if q.Value==cU.Key and q.AllowNull then
q.Value=nil else
q.Value=cU.Key end
task.spawn(L)
if M then
p:ClosePopup()end end end)end
local function cT()
local cU=ae(0,#cN*i-cL)
local cV=af(cy.CanvasPosition.Y/p.Scale.Scale,0,cU)
local cW=ae(1,ah(cV/i)-1)
local cX=ai(#cN,math.ceil((cV+cL)/i)+2)
for cY=cW,cX do
if not cO[cY]then
cO[cY]=true
cS(cY)end end end
local cU
local function cV(cW)
for cX,cY in ab(cM)do
cY:Destroy()end
aI(cM)
aI(cN)
aI(cO)
aI(cP)
local cX=cW and cW~=""and cW:lower()or nil
local cY
for cZ,c_ in ab(O)do
if cX and c_.Divider then
cY=c_ elseif not cX or c_.Plain:lower():find(cX,1,true)then
if cY then
aj(cN,cY)end
cY=nil
aj(cN,c_)end end
cy.CanvasSize=c(0,#cN*i)
cT()
if#cN==0 and not cU then
cU=g(as(cy,{FontFace=aw,TextSize=13,TextXAlignment=aq.Center,Size=d(1,0,0,i),ZIndex=4}),{TextColor3="TextMuted"})end
if cU then
cU.Visible,cU.Text=#cN==0,cX and"Nothing found"or"Nothing here yet"end
if ch then
ch.Fit(bh(#cN))end end
cy:GetPropertyChangedSignal"CanvasPosition":Connect(cT)
cV(nil)
if cx then
cx:GetPropertyChangedSignal"Text":Connect(function()
cG.Visible,cK=false,nil
cJ(0)
cV(cx.Text)end)end
if Z>0 then
local function cW(cX,cY,cZ)
local c_=g(b("TextButton",{Name=cX,Text=cX,BackgroundTransparency=.88,TextSize=12,AnchorPoint=ad(cY,1),Position=d(cY,6-12*cY,1,-6),Size=d(.5,-9,0,Z-8),ZIndex=4},bG),{TextColor3="TextPrimary",BackgroundColor3="LensTint",FontFace=a6.Bold.FontFace})
an(c_,8)
g(b("UIStroke",{ApplyStrokeMode=Enum.ApplyStrokeMode.Border,Transparency=.6},c_),{Color="Rim"})
c_.MouseEnter:Connect(function()
ac(c_,h.Hover,{BackgroundTransparency=.78})end)
c_.MouseLeave:Connect(function()
ac(c_,h.Leave,{BackgroundTransparency=.88})end)
a5(c_)
c_.MouseButton1Click:Connect(cZ)end
local function cX(cY)
local cZ=false
for c_,c0 in ab(cN)do
if not c0.Divider and u(c0.Key)~=cY and not q.DisabledValues[c0.Key]then
q.Value[c0.Key],cZ=cY or nil,true end end
if cZ then
task.spawn(L)end end
cW("Pick all",0,function()
cX(true)end)
cW("Clear",1,function()
cX(false)end)end
ac(A,h.Hover,{Transparency=.35})
C(true)
ch=h.Pour(p,bG,z,T,bs)
p:OpenPopup(ch.Shell,function()
M,K=false,nil
ac(A,h.Leave,{Transparency=q.Disabled and.9 or.78})
C(false)
ch.Close()end)end
local function O(P)
local Q={}
if P==""then
return Q end
for R,S in pairs(al(P)=="table"and P or{P})do
if al(R)=="number"and al(S)~="boolean"then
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
for R,S in pairs(al(P)=="table"and P or{P})do
if al(R)~="number"then
Q[R]=S elseif#Q==0 and next(Q)then
Q[S]=S else
aj(Q,S)end end
q:SetValues(Q)end
function q:SetDisabledValues(P)
q.DisabledValues=O(P)
if M then
p:ClosePopup()end end
function q:AddDisabledValues(P)
q:SetDisabledValues(aV(q.DisabledValues,O(P)))end
function q:SetValueImages(P)
q.ValueImages=P or{}
if M then
p:ClosePopup()end
J()end
function q:AddValueImages(P)
q:SetValueImages(aV(q.ValueImages,P))end
function q:SetDragSelect(P)
q.DragSelect=P==true
if M then
p:ClosePopup()end end
function q:GetActiveValues(P)
if not q.Multi then
return q.Value~=nil and 1 or 0 end
local Q={}
for R in pairs(q.Value)do
aj(Q,R)end
return if P==true then#Q else Q end
function q:SetText(P)
q.Text=P
if y then
y.Text=P end
if D then
D()end end
local P=o.Default
if al(P)=="number"and#q.Values>0 and(q.Values[P]~=nil or not table.find(q.Values,P))then
P=q.Values[P]end
q.Value=if q.Multi then O(P)else P
q.DisabledValues,q.Default=O(o.DisabledValues or{}),P
local Q={}
if q.SpecialType then
for R,S in ab{a4.PlayerAdded,a4.ChildRemoved}do
Q[R]=e:GiveSignal(S:Connect(J))end end
function q._shut()
if M then
p:ClosePopup()end end
function q._gone()
for R,S in ab(Q)do
S:Disconnect()
aE(e.Signals,S)end end
local R=self
self:Mount(function()
x=b("Frame",{Name="Dropdown",BackgroundTransparency=1,Size=d(1,0,0,s and f.RowHeight+22 or f.RowHeight),LayoutOrder=r,Visible=q.Visible})
if s then
y=g(as(x,{Text=q.Text,FontFace=aw,TextSize=13,Size=d(1,0,0,18)}),{TextColor3="TextSecondary"})end
z=b("TextButton",{Name="Field",AnchorPoint=ad(0,1),Position=d(0,0,1,0),Size=d(1,0,0,f.RowHeight),ZIndex=2},x)
A=a3(z,9)
B=as(z,{FontFace=aw,TextSize=13,Position=c(12,0),Size=d(1,-40,1,0),ZIndex=3})
local S
C,S=bZ(z,3)
q._field,q._words,q._inset,q._taken=z,B,28,28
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
return aB(V,13,Enum.Font.GothamMedium)*1.06+6-B.Size.X.Offset end
if s then
local U=ce(R,x,y,z,T)
D=function()
F=U()or F
J()end end
if q.Multi then
R.Host:Track(z,function(U)
if z:FindFirstChildOfClass"UIScale"then
return function()end end
F=U
return J end)end
ap.Bind(B,D or J)
g(B,{TextColor3=function()
return B.Text==(o.Placeholder or"Select...")and aa.TextMuted or aa.TextPrimary end})
local U=cq(z,A,q,B)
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
br(k,A)end
self:Mount(function()
q=b("Frame",{Name="Input",BackgroundTransparency=1,Size=d(1,0,0,m and f.RowHeight+22 or f.RowHeight),LayoutOrder=l,Visible=k.Visible})
if m then
r=g(as(q,{Text=k.Text,FontFace=aw,TextSize=13,Size=d(1,0,0,18)}),{TextColor3="TextSecondary"})end
t=b("Frame",{Name="Field",AnchorPoint=ad(0,1),Position=d(0,0,1,0),Size=d(1,0,0,f.RowHeight),ClipsDescendants=true,ZIndex=2},q)
local A=a3(t,9)
u=g(b("TextBox",{BackgroundTransparency=1,Position=c(12,0),Size=d(1,-24,1,0),Text=p,PlaceholderText=k.Placeholder,TextSize=13,FontFace=aw,TextXAlignment=aq.Left,TextTruncate=aH.AtEnd,ClearTextOnFocus=k.ClearTextOnFocus,ZIndex=3},t),{TextColor3="TextPrimary",PlaceholderColor3="TextMuted",FontFace=a6.Medium.FontFace})
a5(u)
if k.MaxLength then
s=g(as(t,{TextSize=11,FontFace=aw,TextXAlignment=aq.Right,AnchorPoint=ad(1,0),Position=d(1,-12,0,0),ZIndex=3}),{TextColor3="TextMuted"})end
local B=cq(t,A,k,u)
function x()
u.TextEditable=not k.Disabled
B()end
k._paint,k._field,k._words,k._inset,k._taken=x,t,u,s and 16 or 5,12
local C
local function D()
C=C or bL(av.Quick,.35,0,function(E)
t.Position=d(t.AnchorPoint.X,ah(E+.5),1,0)end,.4)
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
task.spawn(z,F)else
task.spawn(k.SetValue,k,F)end end end)
u.Focused:Connect(function()
ac(A,h.Hover,{Transparency=.1,Color=aa.Accent})end)
u.FocusLost:Connect(function(E)
ac(A,h.Leave,{Transparency=.78,Color=bM()})
if not k.Finished or u.Text==k.Value then
return end
if E then
task.spawn(k.SetValue,k,u.Text)elseif k.ClearTextOnBlur then
u.Text=k.Value end end)
bP(t,function()
return k:_says()end,self.W)
y()
if k.Disabled then
x()end
local E=0
local F=m and ce(self,q,r,t,function()
local F=k.MaxLength and aB(("n"):rep(ai(k.MaxLength,60)),13,Enum.Font.GothamMedium)or 0
return ae(110,F+E+28,aB(k.Placeholder,13,Enum.Font.GothamMedium)+E+28)end)
function v()
if s then
local G=aB(("0"):rep(#tostring(k.MaxLength)*2).."/",11,Enum.Font.GothamMedium)+8
k._inset,k._taken,E=k._inset+G-E,k._taken+G-E,G
s.Size=d(0,E,1,0)
if k._line then
k._line.Position=d(1,-k._inset,.5,0)end
k:_fit()end
if F then
F()end end
ap.Bind(q,v)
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
local k={[aF.MouseButton1]="MB1",[aF.MouseButton2]="MB2",[aF.MouseButton3]="MB3"}
local function l(m)
if m.UserInputType==aF.Keyboard then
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
local y=b("Frame",{BackgroundTransparency=1,Size=d(1,-4,0,p.Row),ZIndex=3},v)
local z=b("Frame",{Name="Cap",AnchorPoint=ad(0,.5),Position=d(0,0,.5,0),ZIndex=3},y)
an(z,6)
local A=b("UIStroke",{},z)
local B=as(z,{TextSize=12,TextXAlignment=aq.Center,TextTruncate=aH.None,Size=ag(1,1),ZIndex=4})
local C=as(y,{FontFace=aw,TextSize=13,ZIndex=3})
local D=as(y,{FontFace=aw,TextSize=12,TextXAlignment=aq.Right,TextTruncate=aH.None,AnchorPoint=ad(1,0),Position=ag(1,0),Size=d(0,50,1,0),ZIndex=3})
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
y[E]=o(E.Modifiers,b4(E.Value))
B=ae(B,aB(y[E],12,Enum.Font.GothamBold)+14)
C=ae(C,aB(E.Text,13,Enum.Font.GothamMedium)*1.06)end end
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
I(G.Key,"TextColor3",F and aM()or aa.TextSecondary)
H(G.Label,"Position",c(B+10,0))
H(G.Label,"Size",d(1,-B-62,1,0))
H(G.Label,"Text",E.Text)
I(G.Label,"TextColor3",F and aa.TextPrimary or aa.TextSecondary)
H(G.Mode,"Text",if F then"On"elseif E.Mode=="Toggle"then"Off"else E.Mode)
I(G.Mode,"TextColor3",F and bm()or aa.TextMuted)end end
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
function aR.KeybindFrame(w)
local x=aK()
local y=1
local z=b("Frame",{Name="Keybinds",BackgroundTransparency=1,Position=d(0,0,.4,0),Size=c(p.Width,p.Head),Visible=false,ZIndex=150},w)
local A=b("UIScale",{},z)
local B=b("TextButton",{Name="Body",BackgroundColor3=ar(1,1,1)},z)
an(B,p.Radius)
g(b("UIGradient",{Rotation=90},B),{Color=bX})
g(b("UIStroke",{ApplyStrokeMode=Enum.ApplyStrokeMode.Border},B),{Color="Rim",Transparency=bn})
bx(B,p.Radius,.8,2)
local C=by(B,21,"ShadowTransparency",0)
C.Parent=z
local D={bN(z,2),bN(z,2)}
local E=aD(z,"keyboard",nil,17,3)
if E then
E.Position=c(p.Pad+8,20)
g(E,{ImageColor3="TextMuted"})end
g(as(z,{Text="Keybinds",TextSize=14,Position=c(E and 39 or p.Pad,10),Size=d(1,-110,0,20),ZIndex=3}),{TextColor3="TextPrimary"})
local F=g(as(z,{FontFace=aw,TextSize=12,Text="",TextXAlignment=aq.Right,AnchorPoint=ad(1,0),Position=d(1,-p.Pad,0,10),Size=c(60,20),ZIndex=3}),{TextColor3="TextMuted"})
local G=b("ScrollingFrame",{Name="Rows",BackgroundTransparency=1,Active=false,ScrollingEnabled=false,ScrollingDirection=Enum.ScrollingDirection.Y,ScrollBarThickness=0,CanvasSize=d(),Position=c(p.Pad-2,p.Head),Size=d(1,-p.Pad*2+4,1,-p.Head-p.Foot),ZIndex=3},z)
local H,I=Vector2.zero,ad(p.Width,p.Head)
local J={x=0,y=0,vx=0,vy=0,toX=0,toY=0,Whole=true,join=p.Join,side=aW}
local K={0,0,0,0}
local L
local function M()
H=w.AbsoluteSize
local N=J.side
J.toX,J.toY=af(J.toX,0,ae(0,H.X-I.X)),af(J.toY,0,ae(0,H.Y-I.Y))
local O=(p.Join+4)*y
if N==aW or N==a7 then
J.toX=N==aW and 0 or H.X-I.X
J.toY=af(J.toY,O,ae(O,H.Y-I.Y-O))elseif N then
J.toY=N==bg and 0 or H.Y-I.Y
J.toX=af(J.toX,O,ae(O,H.X-I.X-O))end end
function J:Step(N)
local O=ak(self.toX-self.x)+ak(self.toY-self.y)>.3 or ak(self.vx)+ak(self.vy)>6
local P=self.held and av.Grip or av.Glide
if O then
self.x,self.vx=am.Solve(self.x,self.vx,self.toX,P,1,N)
self.y,self.vy=am.Solve(self.y,self.vy,self.toY,P,1,N)else
self.x,self.y,self.vx,self.vy=self.toX,self.toY,0,0 end
local Q=self.side and p.Join or 0
if ak(Q-self.join)>.3 then
self.join+=(Q-self.join)*(1-math.exp(-22*N))
O=true else
self.join=Q end
return O end
function J:Render()
local N,O,P=ah(self.x+.5),ah(self.y+.5),self.side
L=c(N,O)
x(z,"Position",L)
local Q=(K[P]or 0)/y
N,O=N/y,O/y
local R,S=H.X/y-N,H.Y/y-O
local T,U=I.X/y,I.Y/y
local V=p.Radius+1+Q
local W=P==aW and N+V or 0
local X=P==bg and O+V or 0
local Y=P==a7 and R-T+V or 0
local Z=P==bA and S-U+V or 0
x(B,"Position",c(-W,-X))
x(B,"Size",d(1,W+Y,1,X+Z))
x(C,"Position",d(.5,(Y-W)/2,.5,(Z-X)/2))
x(C,"Size",d(1,W+Y+42,1,X+Z+42))
local _=ah(self.join+.5)
if P then
for aY,bh in ab(D)do
bh.Place(x,P,aY==2,_,P==aW and-N-Q or 0,P==bg and-O-Q or 0,P==a7 and R+Q or T,P==bA and S+Q or U,U)end else
for aY,bh in ab(D)do
x(bh.Clip,"Visible",false)end end end
local function N()
M()
local O,P=w.AbsolutePosition,be()
local Q=O.Y+bt:GetGuiInset().Y
K={Q,P.X-O.X-H.X,P.Y-Q-H.Y,O.X}
J.x,J.y,J.vx,J.vy=J.toX,J.toY,0,0
J.join=J.side and p.Join or 0
J:Render()end
t={Paint=x,Count=F,Resize=function(O,P)
y=a.ScaleFor(O+16,200)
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
if J.side==a7 then
J.toX-=U.X-T.X elseif J.side==bA then
J.toY-=U.Y-T.Y end
N()end}
local function O(P,Q,R)
local S={Q,H.X-P-I.X,H.Y-Q-I.Y,P}
local T=aW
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
if J.side==aW or J.side==a7 then
J.toY*=w.AbsoluteSize.Y/ae(1,P.Y)end
v()
N()end)
B.InputBegan:Connect(function(P)
if not aN(P)then
return end
local Q,R,S=P.Position,J.x,J.y
local T=false
J.toX,J.toY,J.vx,J.vy=R,S,0,0
aS(P,function(U)
local V=U-Q
if not T and ad(V.X,V.Y).Magnitude<f.TapSlop then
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
J.vx,J.vy=V~=aW and V~=a7 and U.X or 0,V~=bg and V~=bA and U.Y or 0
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
bq.KeyPicker=function(w,x,y,z)
z=z or{}
local A,B=w.W,w.Host
local C,D=x.Type=="Toggle",x.Type:find"Button"~=nil
local E=D or z.Mode=="Press"
local F=z.Default
if al(F)=="EnumItem"then
F=F.Name end
local G=w:Control({Type="KeyPicker",Value=F or"None",Mode=E and"Press"or z.Mode or"Toggle",Modes=E and{"Press"}or z.Modes or{"Always","Toggle","Hold"},Text=z.Text or x.Text or tostring(y),NoUI=z.NoUI==true,MenuVisible=not z.NoUI,SyncToggleState=z.SyncToggleState==true and not E,Blacklisted=z.Blacklisted or{},BlacklistedModifiers=z.BlacklistedModifiers or{},Whitelisted=z.Whitelisted or{},WhitelistedModifiers=z.WhitelistedModifiers or{},ChangedCallback=z.ChangedCallback,Clicked=z.Clicked,Toggled=z.SyncToggleState==true and C and x.Value},y,z,e.Options,x)
local H,I
local J,K
local L,M=false,false
local N={}
local O=aK()
local function P()
return L and o(N,"...")or o(G.Modifiers,b4(G.Value))end
local function Q(R)
G.Modifiers={}
for S,T in ab(R or{})do
if m[T]then
aj(G.Modifiers,T)end end
G.DisplayValue=o(G.Modifiers,G.Value)end
Q(z.DefaultModifiers)
local function R(S)
if not H then
return end
S=S or P()
local T=not L and G.Value~="None"and G.Mode~="Toggle"and G.Mode~="Press"and" "..tostring(G.Mode):lower()or""
O(H,"Text",(S:gsub("[<>&]",{["<"]="&lt;",[">"]="&gt;",["&"]="&amp;"}))..(T~=""and'<font transparency="0.4">'..T.."</font>"or""))
O(H,"Size",c(ae(32,aB(S..T,11,Enum.Font.GothamBold)+16),24))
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
aj(X,Z)end end
for Y,Z in ab(G.Modes)do
if not table.find(X,Z)then
aj(X,Z)end end
local Y=#X>1
local Z,_=236,Y and 196 or 150
local aY=b("Frame",{Name="KeyCard",Size=c(Z,0),ClipsDescendants=true})
bo(aY,12,30)
local function bh(bs,bG,ch,cx)
return g(as(aY,{FontFace=not cx and aw or nil,TextSize=bG,TextXAlignment=cx or aq.Center,Position=c(12,bs),Size=d(1,-24,0,16),ZIndex=3}),{TextColor3=ch})end
local function bs(bG,ch,cx,cy,cG)
local cH=b(ch,{Name=bG,Position=c(12,cx),Size=d(1,-24,0,cy),ZIndex=2},aY)
return cH,a3(cH,cG)end
bh(11,13,"TextPrimary",aq.Left).Text=G.Text
local bG,ch=bs("Well","TextButton",40,56,10)
bG.Text,bG.AutoButtonColor="",false
local cx=a.Grain(bG,3,198,45,328,a.ENDS,{ImageColor3="Accent"})
if cx then
cx.AnchorPoint,cx.Position=ad(.5,.5),ag(.5,.5)end
local cy=g(as(bG,{Name="Key",TextSize=16,TextXAlignment=aq.Center,AnchorPoint=ad(.5,.5),Position=ag(.5,.5),ZIndex=4}),{BackgroundColor3="Accent"})
an(cy,9)
bG.MouseButton1Click:Connect(function()
if J then
T(not L)end end)
local cG=bh(102,11,"TextMuted")
local cH,cI=nil,{}
if Y then
local cJ=bs("Modes","Frame",130,32,9)
cH=a8(cJ,7,3,false,true)
cH.AnchorPoint,cH.Size=Vector2.zero,d(1/#X,-6,1,-6)
for cK,cL in ab(X)do
local cM=g(b("TextButton",{Text=tostring(cL),BackgroundTransparency=1,TextSize=12,TextTruncate=aH.AtEnd,Position=ag((cK-1)/#X,0),Size=ag(1/#X,1),ZIndex=4},cJ),a6.Bold)
a5(cM)
cI[cL]=cM
cM.MouseButton1Click:Connect(function()
G._mode(cL)end)end end
local cJ=bh(Y and 168 or 122,11,"TextMuted")
J=aY
function K()
local cK=L and#N==0 and"Press a key"or P()
O(cy,"Text",cK)
cy.TextColor3=L and aa.TextPrimary or aM()
cy.BackgroundTransparency=L and 1 or 0
O(cy,"Size",c(af(aB(cK,16,Enum.Font.GothamBold)+22,38,Z-40),36))
ch.Color,ch.Transparency=L and aa.Accent or bM(),L and.1 or.78
if cx then
cx.ImageTransparency=L and a.Faint(.1)or.75 end
cG.Text=if not L then(e.IsMobile and"Tap"or"Click").." the key to change it"elseif e.IsMobile then"Needs a keyboard"else"Esc cancels, Backspace clears it"
local cL=table.find(X,G.Mode)
if cH then
local cM=d(((cL or 1)-1)/#X,3,0,3)
if cH.Visible and cH.Parent.AbsoluteSize.Y>0 and cL then
ac(cH,h.Move,{Position=cM})else
cH.Position=cM end
cH.Visible=cL~=nil end
for cM,cN in pairs(cI)do
cN.TextColor3=cM==G.Mode and aa.TextPrimary or aa.TextMuted end
cJ.Text=U[G.Mode]or cH and""or tostring(G.Mode)end
T(W)
A:PlacePopup(aY,H,8,_,true)
local cK=h.Pour(A,aY,H,Z,_)
A:OpenPopup(cK.Shell,function()
J=nil
T(false)
cK.Close()end)end
local function W()
H=g(b("TextButton",{Name="Keycap",RichText=true,BackgroundTransparency=.84,TextSize=11,Visible=not(e.IsMobile and(C or D)),LayoutOrder=500,ZIndex=4},x:_strip()),{BackgroundColor3="LensTint",TextColor3="TextPrimary",FontFace=a6.Bold.FontFace})
a5(H)
an(H,7)
I=g(b("UIStroke",{ApplyStrokeMode=Enum.ApplyStrokeMode.Border,Transparency=.55},H),{Color="Rim"})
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
local function Y(Z)
if G.Mode=="Press"and(z.WaitForCallback and X>0 or D and x.Disabled)then
return end
G.Toggled=Z
S()
if G.SyncToggleState and C and x.Value~=Z then
x:SetValue(Z)end
X+=1
cg(function()
e:UpdateKeybindFrame()end,G.Callback,function()
e:SafeCallback(G.Clicked,Z)
if D then
e:SafeCallback(x.Func,Z)end
X-=1
if X==0 and G.Mode=="Press"then
G.Toggled=false end end,Z)end
function G._mode(Z)
G._ended()
if Z and table.find(G.Modes,Z)then
G.Mode=Z end
if G.Mode=="Hold"and G.Toggled and not G.SyncToggleState then
task.spawn(Y,false)end
R()
if e._changed then
e._changed()end
e:UpdateKeybindFrame()end
function G:SetValue(Z)
local _,aY,bh=Z,nil,nil
if al(Z)=="table"then
_,aY,bh=Z[1],Z[2],Z[3]end
if al(_)=="EnumItem"then
_=_.Name end
G.Value=tostring(_ or"None")
Q(bh or G.Modifiers)
G._mode(aY)
G:RunChanged()end
function G:RunChanged()
local Z={}
for _,aY in ab(G.Modifiers)do
Z[_]=Enum.KeyCode[m[aY]]end
e:SafeCallback(G.ChangedCallback,G.Value,Z)
e:SafeCallback(G.Changed,G.Value,Z)end
function G:OnClick(Z)
G.Clicked=Z end
function G:DoClick()
if not L and not x.Disabled then
task.spawn(Y,G.Mode=="Press"or G:GetState())end
if e.ToggleKeybind==G then
e:Toggle()end end
function G:Display(Z)
R(Z)end
function G:Update()
if G.SyncToggleState and C and G.Mode~="Always"and x.Value~=G.Toggled then
x:SetValue(G.Toggled)end
R()
e:UpdateKeybindFrame()end
function G:SetText(Z)
G.Text=Z
e:UpdateKeybindFrame()end
function G:SetMenuVisibility(Z)
G.MenuVisible=Z
e:UpdateKeybindFrame()end
function G._held()
for Z,_ in ab(G.Modifiers)do
if not aL:IsKeyDown(Enum.KeyCode[m[_]])then
return false end end
return true end
local function Z(_,aY,bh)
return(#aY==0 or table.find(aY,_)~=nil)and not table.find(bh,_)end
local function _(aY)
local bh=N
T(false)
G:SetValue{aY,G.Mode,bh}end
function G._began(aY,bh)
if L then
if aY=="MB1"then
local bs,bG,ch=bh.Position,J.AbsolutePosition,J.AbsoluteSize
if bs.X<bG.X or bs.Y<bG.Y or bs.X>bG.X+ch.X or bs.Y>bG.Y+ch.Y then
A:ClosePopup()end elseif aY=="Escape"then
A:ClosePopup()elseif aY=="Backspace"then
N={}
_"None"else
local bs=n(aY)
if bs and not table.find(N,bs)and Z(bs,G.WhitelistedModifiers,G.BlacklistedModifiers)then
aj(N,bs)
R()elseif not bs and Z(aY,G.Whitelisted,G.Blacklisted)then
_(aY)end end
return end
if A.Listening or aL:GetFocusedTextBox()or not G._held()or G.SyncToggleState and C and x.Disabled then
return end
if G.Mode=="Toggle"then
Y(not G:GetState())elseif G.Mode=="Hold"then
M=true
Y(true)elseif G.Mode=="Press"then
Y(true)end end
function G._ended(aY)
local bh=aY and n(aY)
if L and bh and bh==N[#N]then
table.remove(N)
if Z(aY,G.Whitelisted,G.Blacklisted)then
return _(aY)end
R()elseif L and not aY then
N={}
R()end
if not M then
return end
M=false
task.spawn(Y,false)end
function G._listening()
return L end
if not j then
j=true
e:GiveSignal(aL.InputBegan:Connect(function(aY)
local bh=l(aY)
if not bh then
return end
for bs,bG in ab(table.clone(i))do
if bG.Value==bh or bG._listening()then
task.spawn(bG._began,bh,aY)end end end))
e:GiveSignal(aL.InputEnded:Connect(function(aY)
local bh=l(aY)
if not bh then
return end
for bs,bG in ab(table.clone(i))do
if bG.Value==bh or bG._listening()or table.find(bG.Modifiers,n(bh)or"")then
task.spawn(bG._ended,bh)end end end))
e:GiveSignal(aL.WindowFocusReleased:Connect(function()
for aY,bh in ab(table.clone(i))do
task.spawn(bh._ended)end end))end
function G._shut()
if J then
A:ClosePopup()end end
function G._gone()
G._ended()
aE(i,G)
e:UpdateKeybindFrame()end
w:Mount(W,G)
if G.SyncToggleState then
x._synced=true end
aj(i,G)
e:UpdateKeybindFrame()
return G end end
local ch
do
local i=232
local j=i-24
local k=143
local l=16
local m=13
function ch()
local n={}
for o=0,6 do
aj(n,bb(o/6,Color3.fromHSV(o/6,1,1)))end
return aP(n)end
local function n(o)
local p=bO(o,14,4,6)
p.Size,p.Position=c(8,14),ag(0,.5)
return p end
local function o(p,q,r,s,t)
local u=b("UIScale",{Scale=1},q)
b5(p,function(v,w)
ac(u,h.Enter,{Scale=1.2})
return r()end,s,function()
ac(u,h.Leave,{Scale=1})end,t)end
bq.ColorPicker=function(p,q,r,s)
s=s or{}
local t=p.W
local u=p:Control({Type="ColorPicker",Value=s.Default or ar(1,1,1),Transparency=s.Transparency or 0,Title=s.Title or q.Text or tostring(r)},r,s,e.Options,q)
local v=s.Transparency~=nil
function u:SetHSVFromRGB(w)
self.Hue,self.Sat,self.Vib=w:ToHSV()end
u:SetHSVFromRGB(u.Value)
local w,x,y
p:Mount(function()
w=b("TextButton",{Name="ColorOrb",BackgroundTransparency=1,Size=c(22,22),LayoutOrder=600,ZIndex=4},q:_strip())
x=b("Frame",{AnchorPoint=ad(.5,.5),Position=ag(.5,.5),Size=c(20,20),BackgroundColor3=u.Value,ZIndex=4},w)
an(x,6)
g(b("UIStroke",{Thickness=1.5,Transparency=.35},x),{Color="Rim"})
b("UIGradient",{Rotation=90,Color=aP(ar(1,1,1),Color3.fromRGB(214,214,222))},x)
local z=b("UIScale",{Scale=1},x)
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
br(u)end
function y()
p.Host:Build()
t:ClosePopup()
local B=12+18+8+k+12+l+(v and l+8 or 0)+12+30+12
local C=b("Frame",{Name="ColorPanel",Size=c(i,0),ClipsDescendants=true},nil)
bo(C,12,30)
t:PlacePopup(C,w,8,B)
g(as(C,{Text=u.Title,TextSize=13,Position=c(12,10),Size=d(1,-42,0,18),ZIndex=2}),{TextColor3="TextPrimary"})
cF(C,t)
local D=38
local E=b("Frame",{Position=c(12,D),Size=c(j,k),ZIndex=2},C)
an(E,8)
local F=b("Frame",{Size=ag(1,1),BackgroundColor3=ar(1,1,1),ZIndex=3},E)
an(F,8)
b("UIGradient",{Transparency=NumberSequence.new(0,1)},F)
local G=b("Frame",{Size=ag(1,1),BackgroundColor3=ar(0,0,0),ZIndex=4},E)
an(G,8)
b("UIGradient",{Rotation=90,Transparency=NumberSequence.new(1,0)},G)
a.Cells(E,16,11,5,8)
local H=bO(E,m*2,9,6)
an(b("Frame",{Name="Color",Position=c(3,3),Size=d(1,-6,1,-6),ZIndex=6},H),6)
D+=k+12
local I=b("Frame",{Position=c(12,D),Size=c(j,l),BackgroundColor3=ar(1,1,1),ZIndex=2},C)
an(I,7)
b("UIGradient",{Color=ch()},I)
a.Cells(I,26,2,3,7)
local J=n(I)
D+=l+8
local K,L
if v then
local M=b("Frame",{Position=c(12,D),Size=c(j,l),ZIndex=2},C)
a3(M,7)
local N=b("Frame",{Size=ag(1,1),BackgroundColor3=ar(1,1,1),ZIndex=3},M)
an(N,7)
L=b("UIGradient",{Color=aP(u.Value),Transparency=NumberSequence.new(0,1)},N)
a.Cells(N,26,2,4,7)
K=n(M)
o(M,K,function()
return u.Transparency end,function(O)
u.Transparency=O
task.spawn(u.Update,u)end,7)
D+=l+8 end
D+=4
local M=b("Frame",{Position=c(12,D),Size=c(30,30),BackgroundColor3=u.Value,ZIndex=2},C)
an(M,8)
g(b("UIStroke",{Transparency=.4},M),{Color="Rim"})
local N=b("Frame",{Position=c(50,D),Size=c(j-38,30),ZIndex=2},C)
a3(N,8)
local O=g(b("TextBox",{BackgroundTransparency=1,Position=c(10,0),Size=d(1,-20,1,0),FontFace=bS,TextSize=13,TextXAlignment=aq.Left,ClearTextOnFocus=false,ZIndex=3},N),{TextColor3="TextPrimary"})
O.FocusLost:Connect(function()
local P,Q=pcall(Color3.fromHex,(O.Text:gsub("#","")))
if P and Q then
task.spawn(u.SetValueRGB,u,Q)else
A()end end)
z={Field=E,Cursor=H,HueThumb=J,Preview=M,AlphaThumb=K,AlphaGradient=L,Hex=O}
o(E,H,function()
return u.Sat,1-u.Vib end,function(P,Q)
u.Sat,u.Vib=P,1-Q
task.spawn(u.Update,u)end,m)
o(I,J,function()
return u.Hue end,function(P)
u.Hue=P
task.spawn(u.Update,u)end,7)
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
if al(C)=="Color3"then
return u:SetValueRGB(C,D)end
u.Hue,u.Sat,u.Vib=C[1],C[2],C[3]
B(D)end
function u._shut()
if z then
t:ClosePopup()end end
return u end end
local aY,bG,bh,bs
do
local i=a0*a9+26
local j=4
local k=1.2
local l={success={"check","Accent","Success"},warning={"triangle-alert","Warning","Warning"},error={"circle-x","Danger","Error"},info={"info","Accent"}}
bh,bs={},{}
local function m()
if aY and aY.Parent then
return aY end
local n=e.ScreenGui
if not n then
if bG and bG.Parent then
n=bG else
n=b("ScreenGui",{Name="FishyUINotifications",ResetOnSpawn=false,IgnoreGuiInset=true,DisplayOrder=1001},nil)
bK(n)
bG=n end end
aY=b("Frame",{Name="Notifications",BackgroundTransparency=1,ZIndex=300},n)
b("UIListLayout",{Padding=ao(0,8),SortOrder=Enum.SortOrder.LayoutOrder},aY)
b("UIScale",{},aY)
return aY end
local function n()
local o=e.IsMobile and e.Window and e.Window._W
if not(o and o.Shape=="side"and o.Holder.Visible and not o.Customizing)then
return nil end
local p,q=o.Holder.AbsolutePosition.X+o.Holder.AbsoluteSize.X,o.Holder.AbsolutePosition.Y-e.ScreenGui.AbsolutePosition.Y
return p>i*a.ScaleFor(i+32,200)+120 and p<e.ScreenGui.AbsolutePosition.X+a_().X+40 and q<a_().Y/2 and o or nil end
local function o()
local p=e.IsMobile and e.Window and e.Window._W
if not(p and p.Holder.Visible)then
return j end
return p.Shape=="side"and not p.Customizing and 1 or 2 end
local function p(q)
local r=a.ScaleFor(i+32,200)
q.UIScale.Scale=r
local s=n()
if s then
local t=s.Holder.AbsolutePosition-e.ScreenGui.AbsolutePosition
q.AnchorPoint,q.Size=ad(1,0),d(0,i,1/r,-8)
q.Position=c(t.X+s.Holder.AbsoluteSize.X-f.HeaderReserve*s.Scale.Scale-4,t.Y+5*r)
q.UIListLayout.VerticalAlignment=Enum.VerticalAlignment.Top
return.5,true end
local t=tostring(e.NotifySide):lower()
local u=if e.IsMobile then.5 elseif t:find"left"then 0 else 1
local v=not e.IsMobile and not t:find"top"
local w=e.Window and e.Window._W
local x=r*if v and w and w.PillBeside(u==0 and aW or a7,330)then 60 else 16
q.AnchorPoint=ad(u,v and 1 or 0)
q.Size=d(0,i,1/r,v and-32 or-(bt:GetGuiInset().Y/r+20))
q.Position=d(u,x*(1-2*u),v and 1 or 0,v and-16*r or bt:GetGuiInset().Y+4*r)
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
while bs[1]do
local s=0
for t,u in ab(bh)do
if not u._steps then
s+=1 end end
if s>0 and#bh>=o()then
return q()end
table.remove(bs,1)()end end
local s=0
local function t(u,v)
local w=u
local x=m()
local y,z=p(x)
local A=y==.5 and c(0,-160)or c((y*2-1)*(i+40),0)
local B=l[tostring(u.Type):lower()]
local C=if B and B[2]~="Accent"then aa[B[2]]else bm()
if u.IconColor then
C=e.Scheme[u.IconColor]or u.IconColor end
s+=1
local D=b("Frame",{Name="Toast",BackgroundTransparency=1,Size=d(1,0,0,0),LayoutOrder=s},x)
local E=b("TextButton",{Size=d(1,0,0,0),AutomaticSize=az.Y,Position=A,BackgroundColor3=ar(1,1,1),ZIndex=2},D)
an(E,14)
b("UIGradient",{Rotation=90,Color=bX()},E)
b("UIStroke",{ApplyStrokeMode=Enum.ApplyStrokeMode.Border,Color=aa.Rim,Transparency=bn()},E)
bx(E,14,.8,3)
local F=aD(E,u.BigIcon or u.Icon,nil,19,5)or aD(E,B and B[1],not B and tostring((u.Title or"")~=""and u.Title or u.Description)or nil,19,5)or aD(E,"bell",nil,19,5)
if F then
local G=b("Frame",{Name="Plate",Position=c(13,z and 6 or 13),Size=c(z and 28 or 36,z and 28 or 36),BackgroundColor3=C,BackgroundTransparency=.82,ZIndex=4},E)
an(G,z and 8 or 10)
F.Position,F.ImageColor3,F.Parent=ag(.5,.5),C,G end
local G=b("Frame",{Name="Body",BackgroundTransparency=1,Size=d(1,0,0,z and 44 or 67),AutomaticSize=az.Y,ZIndex=3},E)
b("UIPadding",{PaddingLeft=ao(0,if not F then 13 elseif z then 50 else 59),PaddingRight=ao(0,13),PaddingTop=ao(0,z and 6 or 15),PaddingBottom=ao(0,z and 10 or 20)},G)
b("UIListLayout",{Padding=ao(0,1),SortOrder=Enum.SortOrder.LayoutOrder,VerticalAlignment=Enum.VerticalAlignment.Center},G)
local H,I
local function J()
local K,L=(u.Title or"")~="",(u.Description or"")~=""
if K then
H=H or as(G,{TextSize=z and 13 or 14,Size=d(1,0,0,z and 15 or 18),TextColor3=u.TitleColor or aa.TextPrimary,LayoutOrder=1,ZIndex=3})
H.Text=tostring(u.Title)end
if L then
I=I or as(G,{FontFace=aw,TextSize=z and 12 or 13,RichText=true,TextColor3=u.DescriptionColor or aa.TextSecondary,TextWrapped=true,TextTruncate=aH.None,TextYAlignment=Enum.TextYAlignment.Top,Size=d(1,0,0,0),AutomaticSize=az.Y,LayoutOrder=2,ZIndex=3})
I.Text=tostring(u.Description)end
if H then
H.Visible=K end
if I then
I.Visible=L end end
J()
local K,L=cv(E,C,4)
K.AnchorPoint,K.Position=ad(0,1),d(0,13,1,z and-4 or-9)
local M=false
local N,O=os.clock(),false
local P,Q,R=a0,af(v/a0,0,86400),nil
local S,T=tonumber(u.Steps),nil
local U=S or v==math.huge
if v<math.huge then
aj(bh,w)elseif not S then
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
L(ah(a0*W+.5))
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
if#bs>0 then
q()end end)
E.InputBegan:Connect(function(W)
if not aN(W)or M then
return end
local X,Y=W.Position,ad(math.sign(A.X.Offset),math.sign(A.Y.Offset))
local Z,_=0,false
aS(W,function(cx)
if M then
return end
local cy=(cx-X)/x.UIScale.Scale
_=_ or ad(cy.X,cy.Y).Magnitude>f.TapSlop
if not _ then
return end
Z=cy.X*Y.X+cy.Y*Y.Y
if Z<0 then
Z=Z/(1-Z/24)end
if T then
T:Cancel()end
E.Position=c(ah(Z*Y.X+.5),ah(Z*Y.Y+.5))end,function(cx,cy)
if M or cy and not _ then
return end
if not _ or not cy and(Z>90 or Z>8 and cx:Dot(Y)>500)then
return w:Destroy"user"end
T=ac(E,h.Move,{Position=d()})end)end)end
function e:Notify(u,v,w,x)
if al(u)~="table"then
u={Title="",Description=tostring(u),Time=v,SoundId=w,Volume=x}end
local y=table.clone(u)
u=y
local z,A=al(u.Time)=="Instance"and u.Time,nil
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
aE(e.Signals,A)end
if y._close then
y._close()else
aE(bs,D)end
task.spawn(e.SafeCallback,e,u.Callback,E or"script",y)end
if z then
A=self:GiveSignal(z.Destroying:Connect(function()
y:Destroy"timer"end))end
if u.SoundId and self.SoundEnabled then
b("Sound",{SoundId=bV(u.SoundId),Volume=tonumber(u.Volume)or 3,PlayOnRemove=true},cc):Destroy()end
aj(bs,D)
r()
return y end
function e:SetNotifySide(u)
self.NotifySide=u
if aY and aY.Parent then
p(aY)end end end
do
local function i(j,k,l,m,n)
l.Connections,l.Destroyed={},false
j:Control(l,k,l,e.Options)
local o,p=j:NextOrder(),nil
j:Mount(function()
local q=b("Frame",{Name=l.Type,BackgroundTransparency=1,Size=d(1,0,0,l.Height),LayoutOrder=o,Visible=l.Visible})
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
local m=b("Frame",{Name="Field",Size=ag(1,1),ZIndex=2},k)
a3(m,9)
return b(l,{BackgroundTransparency=1,Position=c(6,6),Size=d(1,-12,1,-12),ZIndex=3},m),m end
function a.Setters(k,l,m)
for n,o in ab(l)do
k["Set"..o]=function(p,q)
k[o]=q
m(o)end end end
local k=ar(1,1,1)
function ay:AddImage(l,m)
local n=aV({Type="Image",Color=k,ScaleType=Enum.ScaleType.Fit,Transparency=0,BackgroundTransparency=0,Height=200},m)
local o,p,q
local function r()
if not o then
return end
o.Image,o.ScaleType,o.ImageTransparency=p or"",n.ScaleType,n.Transparency
o.ImageRectOffset,o.ImageRectSize=n.RectOffset,n.RectSize
g(o,{ImageColor3=function()
return q and n.Color==k and aa.TextPrimary or n.Color end})end
local function s(t,u,v)
local w=bE(t)or{}
p,q=w.Url,w.IconName
n.RectOffset,n.RectSize=u or w.ImageRectOffset or Vector2.zero,v or w.ImageRectSize or Vector2.zero end
s(n.Image,n.RectOffset,n.RectSize)
function n:SetImage(t)
s(t)
n.Image=p or t
r()end
a.Setters(n,{"Color","RectOffset","RectSize","ScaleType","Transparency"},r)
return i(self,l,n,function(t)
local u
o,u=j(t,"ImageLabel")
local v=e.Registry[u].BackgroundTransparency
g(u,{BackgroundTransparency=function()
return 1-(1-v())*(1-n.BackgroundTransparency)end})
n.ImageLabel=o
r()end)end
local l={"Video","Looped","Volume","Playing"}
function ay:AddVideo(m,n)
local o=aV({Type="Video",Video="",Looped=false,Volume=1,Playing=false,Height=200},n)
local p
local function q(r)
if p then
p[r]=r=="Video"and bV(o.Video)or o[r]end end
a.Setters(o,l,q)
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
local o,p=aV({Type="UIPassthrough",Height=24},n),b("Folder",{})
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
local p=aV({Type="Viewport",Interactive=false,AutoFocus=true,Clone=true,Height=200},o)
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
if p.Interactive and aL:GetLastInputType()~=aF.Touch then
v(true)end end)
q.MouseLeave:Connect(function()
v(false)end)
q.InputBegan:Connect(function(y)
if not p.Interactive or not aN(y)and y.UserInputType~=aF.MouseButton2 then
return end
local z,A=y.Position,y.UserInputType==aF.Touch
if A then
v(true)end
aS(y,function(B)
if not x then
u((z.X-B.X)*.01,(z.Y-B.Y)*.01)end
z=B end,function()
if A then
v(false)end end)end)
q.InputChanged:Connect(function(y)
if p.Interactive and y.UserInputType==aF.MouseWheel then
p:Zoom(y.Position.Z*p:GetDistance()*.12)end end)
q.TouchPinch:Connect(function(y,z,A,B)
local C=p:GetDistance()
x=p.Interactive and B==Enum.UserInputState.Change and(x or C)
if x then
p:Zoom(C-x/ae(z,.05))end end)
return function()
v(false)end end,"Object")end end
do
local i,j,k=420,16,14
local l=24
local m,n=ar(1,1,1),ar()
local o,p,q=.88,.85,(l-1)/l
local function r(s,t)
if s>=q then
return ar(1-t,1-t,1-t)end
local u=af(s/q,0,.9999)
if t<.5 then
return Color3.fromHSV(u,1-o*(1-2*t),1)end
return Color3.fromHSV(u,1,1-p*(2*t-1))end
local function s(t)
local u,v,w=t:ToHSV()
if v<.06 then
return q+.5/l,1-w end
local x=if w>.97 then(1-(1-v)/o)/2 else.5+(1-w)/p/2
return u*q,af(x,0,1)end
local t=12
local function u(v,w,x)
local y,z=t/v.Size.X.Offset,t/v.Size.Y.Offset
return ag(af(w,y,1-y),af(x,z,1-z))end
local function v(w,x,y,z,A,B,C,D,E)
local F=z/l
local G=b("Frame",{Name="ColorField",Position=c(x,y),Size=c(z,ah(F*A+.5)),BackgroundColor3=m,ZIndex=B},w)
b("UIGradient",{Color=ch()},G)
local function H(I,J,K,L,M,N,O)
local P=b("Frame",{Name=I,BackgroundColor3=J,Position=K,Size=L,ZIndex=M},G)
b("UIGradient",{Rotation=90,Transparency=N,Color=O},P)
return P end
H("Tint",m,d(),ag(1,.5),B+1,NumberSequence.new(1-o,1),a.PLAIN)
H("Shade",n,ag(0,.5),ag(1,.5),B+1,NumberSequence.new(1,1-p),a.PLAIN)
H("Greys",m,ag(q,0),ag(1-q,1),B+2,NumberSequence.new(0),aP(m,n))
a.Cells(G,l,A,B+3)
G.Active=true
b5(G,function(I,J)
return C(r(I,J),I,J)end,function(I,J)
D(r(I,J),I,J)end,E)
return G end
local w={Switch="Toggles",Checkbox="Toggles",Tube="Sliders",Field="Fields",Segments="Fields",Keycap="Fields",SidePlate="Sidebar",Indicator="Tabs",Lens="Tabs",Bead="Accent",Icon="Icons",Title="Titles",Label="Text",Value="Titles",Brand="Small",Footer="Small",Button="Buttons",Knob="Knobs"}
local function x(y)
local z=y.Name
if z=="Button"and y.Parent.Name~="Buttons"then
return nil end
if z=="Knob"and y.Parent.Name~="Switch"and y.Parent.Name~="Tube"then
return nil end
if z:sub(1,9)=="Groupbox_"or z=="Tabbox"then
return"Cards"end
return w[z]end
local function y(z,A)
for B,C in ab(z:GetChildren())do
if C:IsA"GuiObject"and C.Visible then
local D=x(C)
if D then
A(C,D)end
y(C,A)end end end
local function z(A,B)
local C,D=A.AbsolutePosition,A.AbsoluteSize
return B.X>=C.X and B.Y>=C.Y and B.X<=C.X+D.X and B.Y<=C.Y+D.Y end
local function A(B,C)
local D,E=B.AbsolutePosition,B.AbsoluteSize
local F,G,H,I=D.X,D.Y,D.X+E.X,D.Y+E.Y
local J=B.Parent
while J do
if J.ClipsDescendants then
local K,L=J.AbsolutePosition,J.AbsoluteSize
F,G=ae(F,K.X),ae(G,K.Y)
H,I=ai(H,K.X+L.X),ai(I,K.Y+L.Y)end
if J==C then
break end
J=J.Parent end
return F,G,H,I end
local function B(C)
return(C=="Accent"or C=="Toggles"or C=="Sliders")and 0 or 90 end
local function C(D)
local function E(F)
return{{color=F,position=0}}end
local function F(G,H)
return{{color=G,position=0},{color=H,position=1}}end
if D=="Window"then
local G=a.WindowColor().Keypoints
return F(G[1].Value,G[#G].Value)elseif D=="Popups"then
return F(aa.PaneTop,aa.PaneBottom)elseif B(D)==0 then
local G=a1().Keypoints
return F(G[1].Value,G[#G].Value)end
return E(aa[({Sidebar="Deep",Cards="Deep",Buttons="LensTint",Fields="Field",Tabs="LensTint",Titles="TextPrimary",Text="TextSecondary",Small="TextMuted",Icons="Glyph",Knobs="Knob",Borders="Rim",Edge="EdgeMid",Shadow="Shadow"})[D]])end
local D={[0]="Right",[45]="Down right",[90]="Down",[135]="Down left",[180]="Left",[225]="Up left",[270]="Up",[315]="Up right"}
local E={{Name="Paint",Icon="palette"},{Name="Glass",Icon="sparkles"},{Name="Shape",Icon="hexagon"},{Name="Fonts"},{Name="Looks",Icon="user"}}
local function F(G)
for H,I in ab(E)do
if I.Name==G then
return H end end
return E[G]and G or nil end
local function G()
local H,I,J=aa.Accent,a.Luminance(aa.TextPrimary)>.4,a.WindowColor().Keypoints
local K=J[I and 1 or#J].Value:Lerp(I and m or n,aa.WindowClear)
for L=1,20 do
if a.Contrast(H,K)>=4 then
break end
H=H:Lerp(aa.TextPrimary,.12)end
return H end
function a.Hairline(H)
return g(b("UIStroke",{Transparency=.72,ApplyStrokeMode=Enum.ApplyStrokeMode.Border},H),{Color="Glyph"})end
function a.RingColor(H)
return a.Luminance(H)>.8 and Color3.fromRGB(52,52,60)or m end
local function H(I,J,K,L,M)
local N=aD(I,J,nil,K,L)
if N then
N.ScaleType=Enum.ScaleType.Stretch end
return N and g(N,{ImageColor3=M})end
function aR.Customize(I)
local J,K,L,M=I.ScreenGui,I.Holder,I.Scale,I.Window
local N,O=1,"Window"
function I.OpenCustomize(P,Q)
if I.Customizing then
if P then
I.Customizing.Show(P,Q)end
return end
if not K.Visible or e.Unloaded then
return end
I:ClosePopup()
I:HideTooltip()
local R=I.CustomizeHome or K.Position
I.CustomizeHome=R
local S={}
local T,U,V,W,X,Y
local Z
local _=false
local cx={}
local cy,cG
local cH
local function cI(cJ)
a.Wear()
bd(true,false,cJ)
if U then
U()end end
local cJ
local function cK()
if W then
return end
W=bi.Heartbeat:Connect(function()
W:Disconnect()
W=nil
if _ then
return end
cJ=cJ or a.OutOfSight(M)
cI(cJ())end)end
local function cL(cM)
if cM and cM==Y and X then
return end
Y=cM
aj(S,a.Copy(a.Current))
if#S>40 then
table.remove(S,1)end end
local function cM()
if W then
W:Disconnect()
W=nil end
if bY()then
ap.Apply()end
cJ=nil
cI()
local cN=S[#S]
if cN and a.Encode(cN)==a.Encode(a.Current)then
table.remove(S)
Y=nil
return end
a.Current.mine,a.Current.name=true,nil
e.Theme=a.DEFAULT_NAME
bw()
e:UpdateKeybindFrame()
X={}
local cO=X
au(.5,function()
if X~=cO then
return end
X=nil
a.Save()end)end
local function cN(cO)
Y=nil
e:_showLook(cO,.3)
if U then
U(true)end
a.Save()end
local cO=b("Frame",{Name="Customize",AnchorPoint=ad(.5,.5),BackgroundTransparency=1,ZIndex=1},J)
local cP=b("UIScale",{Scale=1},cO)
by(cO,22,"ShadowTransparency",0)
local cQ=b("Frame",{Name="Body",Size=ag(1,1),Active=true,ClipsDescendants=true,ZIndex=1},cO)
local cR=b6(cQ,e.CornerRadius,50,true)
local cS=b("Frame",{Name="Sheen",Size=d(1,0,.55,0),BackgroundColor3=m,ZIndex=2},cQ)
local cT=an(cS,e.CornerRadius)
g(b("UIGradient",{Rotation=90},cS),{Transparency=cj})
local cU=setmetatable({Scale=cP,Holder=cO,PinControl=false,Found=false},{__index=I})
function cU:ShowTooltip()end
function cU:HideTooltip()end
local function cV(cW,cX,cY,cZ,c_,c0,c1,c2)
c2=c2 or{}
return g(as(cW,{Text=cX,TextSize=cY,FontFace=c2.Bold and bj or aw,TextXAlignment=c2.Align or aq.Left,Position=c(cZ,c_),Size=c(c0,c2.Height or 18),ZIndex=c2.Z or 8},true),{TextColor3=c1})end
local function cW(cX,cY,cZ,c_,c0,c1,c2,c3,c4)
c4=c4 or{}
local c5=c4.Medium and"Medium"or"Bold"
local c6=g(b("TextButton",{Name="Link",Text=cY,TextSize=cZ,BackgroundTransparency=1,TextXAlignment=c4.Align or aq.Left,TextTransparency=.08,Position=c(c_,c0),Size=c(c1,c4.Height or 28),ZIndex=9},cX),{TextColor3=c2,FontFace=function()
return aA[c5]end})
c6.MouseEnter:Connect(function()
ac(c6,h.Hover,{TextTransparency=0})end)
c6.MouseLeave:Connect(function()
ac(c6,h.Leave,{TextTransparency=.08})end)
c6.MouseButton1Click:Connect(function()
at"Press"
c3()end)
return c6 end
local function cX(cY,cZ,c_,c0,c1,c2,c3)
local c4=g(b("TextButton",{Name=cZ,Position=c(c_,c0),Size=c(c1,c2),ZIndex=8},cY),{BackgroundColor3=function()
return a.Button.Color{}end,BackgroundTransparency=function()
return a.Button.Clear{}end})
ap.Corner(c4,10,"ButtonCorner",9)
g(b("UIGradient",{},c4),a2("Buttons",90))
local c5=g(ap.Border(c4,a.Button.Rim{}),{Color="Rim"})
c4.MouseEnter:Connect(function()
ac(c4,h.Hover,{BackgroundTransparency=a.Button.Clear{}-.08})
ac(c5,h.Hover,{Transparency=.5})
at"Hover"end)
c4.MouseLeave:Connect(function()
ac(c4,h.Leave,{BackgroundTransparency=a.Button.Clear{}})
ac(c5,h.Leave,{Transparency=a.Button.Rim{}})end)
c4.MouseButton1Click:Connect(function()
at"Press"
c3()end)
return c4 end
local function cY(cZ,c_,c0)
local c1=b("Frame",{Name="Card",Position=c(k,c_),Size=c(cH.width-k*2,c0),ZIndex=3},cZ)
bB(c1,f.CardRadius)
return c1 end
local function cZ(c_,c0,c1,c2)
c1,c2=c1 or 14,c2 or 12
local c3=g(b("Frame",{Name="Mark",AnchorPoint=ad(0,.5),Position=c(c1,c2+11),Size=c(4,13),ZIndex=8},c_),{BackgroundColor3="Accent"})
an(c3,2)
return cV(c_,c0,15,c1+12,c2,150,"TextPrimary",{Bold=true,Height=22})end
local c_=b("Frame",{Name="Head",BackgroundTransparency=1,Size=d(1,0,0,0),ZIndex=5},cQ)
local c0=b("Frame",{Name="Foot",BackgroundTransparency=1,AnchorPoint=ad(0,1),Position=ag(0,1),Size=d(1,0,0,56),ZIndex=5},cQ)
local c1=b("TextButton",{Name="PaintCover",BackgroundTransparency=1,Size=ag(1,1),Visible=false,ZIndex=4},I.Overlay)
local c2=b("Frame",{Name="PaintRing",BackgroundTransparency=1,Visible=false,ZIndex=6},I.Overlay)
local c3=an(c2,12)
local c4=g(b("UIStroke",{Thickness=2,Transparency=1},c2),{Color="TextPrimary"})
local c5,c6=false,0
local function c7()
c5=false
c6+=1
local c8=c6
ac(c4,h.Exit,{Transparency=1})
au(h.Exit.Time,function()
if c8==c6 then
c2.Visible=false end end)end
local function c8(c9)
Z=c9
if not c9 or V~=1 then
return c7()end
local da=c9==K
local db,dc,dd=4,Vector2.zero,K.AbsoluteSize/L.Scale
if not da then
local de,df,dg,dh=A(c9,I.Main)
if dg<=de or dh<=df then
return c7()end
db=ai(dg-de,dh-df)>60*L.Scale and 2 or 5
dc,dd=I:ToLocal(ad(de,df)),ad(dg-de,dh-df)/L.Scale end
local de={Position=c(dc.X-db,dc.Y-db),Size=c(dd.X+db*2,dd.Y+db*2)}
local df=c9:FindFirstChildOfClass"UICorner"
c3.CornerRadius=ao(0,(da and e.CornerRadius or df and df.CornerRadius.Offset or 6)+db)
if c5 then
return ac(c2,h.Move,de)end
c5=true
c6+=1
c2.Position,c2.Size,c2.Visible=de.Position,de.Size,true
ac(c4,h.Hover,{Transparency=0})end
local function c9(da)
if da=="Window"or da=="Edge"or da=="Shadow"or da=="Borders"then
return K end
local db,dc
y(I.Main,function(dd,de)
if de~=da or ai(dd.AbsoluteSize.X,dd.AbsoluteSize.Y)<3*L.Scale then
return end
local df,dg,dh,di=A(dd,I.Main)
local dj=ae(0,dh-df)*ae(0,di-dg)
if dj>0 and(not db or dj>dc)then
db,dc=dd,dj end end)
return db end
local da={}
local function db(dc,dd,de,df,dg,dh,di,dj)
local dk=b("Frame",{Name="Segments",Position=c(dd,de),Size=c(df,dg),ZIndex=4},dc)
a3(dk,8)
local dl=(df-6)/#dh
local dm=b("Frame",{Name="Choice",BackgroundTransparency=1,Position=c(3,3),Size=c(dl,dg-6),ZIndex=5},dk)
a8(dm,6,5,false,true)
local dn,dp={},1
for dq,dr in ab(dh)do
local ds=b("TextButton",{Name="Segment",BackgroundTransparency=1,Position=c(3+(dq-1)*dl,0),Size=d(0,dl,1,0),ZIndex=8},dk)
dn[dq]=cV(ds,dr,12,0,0,dl,function()
return dp==dq and aa.TextPrimary or aa.TextMuted end,{Align=aq.Center,Height=dg})
if di then
g(dn[dq],{FontFace=function()
return di(dq)end})end
ds.MouseButton1Click:Connect(function()
at"Tab"
dj(dq)end)end
return dk,function(dq,dr)
dm.Visible=dq~=nil
dp=dq
for ds,dt in ab(dn)do
dt.TextColor3=dp==ds and aa.TextPrimary or aa.TextMuted end
if not dq then
return end
local ds={Position=c(3+(dq-1)*dl,3)}
if dr then
dm.Position=ds.Position else
ac(dm,h.Move,ds)end end end
da[1]=function(dc,dd)
local de=cH.width-k*2
local df=de-28
local dg=dd<330
local dh=dg and 34 or 42
local di=dh+(dg and 30 or 38)
local dj=df/l
local dk,dl,dm=dg and 42 or 46,dg and 8 or 12,dg and 28 or 36
local dn=dk+dl+dm+(dg and 28 or 36)
local dp=af(ah((dd-di-8-dn)/dj),4,14)
local dq=cY(dc,0,ah(dn+dp*dj+.5))
dq.Active=true
local dr=cZ(dq,"")
local ds={}
local dt=1
local du=a.PartNamed[O]
local dv=aK()
local function dw()
local dx=a.Current.paint[du.Key]
return dx and dx.stops or C(du.Key),dx end
local function dx()
local dy,dz=dw()
if not dz then
dz={stops=dy,angle=B(du.Key)}
a.Current.paint[du.Key]=dz end
dt=ai(dt,#dz.stops)
return dz.stops,dz end
local function dy(dz)
local dA=#dw()
if dz==(dA>1)then
return end
cL()
local dB,dC=dx()
if dz then
local dD=dC.stops[1].color
local dE,dF,dG=dD:ToHSV()
dC.stops=ds[du.Key]or{{color=dD,position=0},{color=dF<.06 and dD:Lerp(dG>.5 and n or m,.4)or Color3.fromHSV((dE+.11)%1,dF,dG),position=1}}
dC.stops[1].color=dD else
ds[du.Key]=dC.stops
dC.stops={{color=dC.stops[dt].color,position=0}}end
dt=1
cM()end
local dz,dA=db(dq,14+df-142,9,142,28,{"Solid","Gradient"},nil,function(dz)
dy(dz==2)end)
local dB
local dC,dD={},{}
local dE
local function dF(dG,dH,dI)
local dJ=dx()
dJ[dt].color=dG
dE={dH,dI}
cK()end
dB=v(dq,14,dk,df,dp,4,function(dG,dH,dI)
cL()
local dJ=dB.AbsoluteSize
for dK,dL in ab(dC)do
local dM,dN=(dL.Position.X.Scale-dH)*dJ.X,(dL.Position.Y.Scale-dI)*dJ.Y
if dK~=dt and dM*dM+dN*dN<(13*cP.Scale)^2 then
dt=dK
U()
return end end
at"Press"
dF(dG,dH,dI)end,dF,function()
dE=nil
cM()end)
local dG=dk+ah(dp*dj+.5)+dl
local dH=b("Frame",{Name="Ramp",Position=c(14,dG+(dm-26)/2),Size=c(df-dm-14,26),BackgroundColor3=m,Active=true,ZIndex=4},dq)
an(dH,9)
local dI=b("UIGradient",{},dH)
a.Hairline(dH)
local dJ=b("TextButton",{Name="Direction",Position=c(14+df-dm,dG),Size=c(dm,dm),BackgroundColor3=m,ZIndex=4},dq)
an(dJ,11)
local dK=b("UIGradient",{},dJ)
a.Hairline(dJ)
local dL=b("Frame",{Name="Arrow",BackgroundTransparency=1,AnchorPoint=ad(.5,.5),Position=ag(.5,.5),Size=c(18,18),ZIndex=5},dJ)
local dM={}
for dN,dO in ab{{9,9,16,0},{13.6,6.2,8,45},{13.6,11.8,8,-45}}do
dM[dN]=b("Frame",{AnchorPoint=ad(.5,.5),Position=d(dO[1]/18,0,dO[2]/18,0),Size=c(dO[3],2),Rotation=dO[4],ZIndex=6},dL)end
dJ.MouseButton1Click:Connect(function()
cL()
local dN,dO=dx()
dO.angle=(ah(dO.angle/45+.5)*45+45)%360
at"Tick"
cM()end)
b5(dH,function(dN)
local dO=dw()
if#dO<2 then
return false end
local dP,dQ=1,math.huge
for dR,dS in ab(dO)do
if ak(dS.position-dN)<dQ then
dP,dQ=dR,ak(dS.position-dN)end end
cL()
dt=dP
U()
return dQ*dH.AbsoluteSize.X<14 and dO[dP].position or nil end,function(dN)
local dO=dx()
local dP=dO[dt]
if ak(dP.position-dN)<.002 then
return end
dP.position=af(dN,0,1)
table.sort(dO,function(dQ,dR)
return dQ.position<dR.position end)
dt=table.find(dO,dP)
cK()end,cM)
local dN,dO,dP,dQ,dR,dS
local dT=dG+dm+(dg and 1 or 4)
local dU=df<350
dN=g(b("TextBox",{Name="Hex",BackgroundTransparency=1,ClearTextOnFocus=false,Text="",TextSize=13,TextXAlignment=aq.Left,Position=c(14,dT),Size=c(74,26),ZIndex=9},dq),{TextColor3="TextPrimary",FontFace=function()
return aA.Bold end})
dN.FocusLost:Connect(function()
if _ or not dN.Parent or V~=1 then
return end
local dV=dN.Text:gsub("[#%s]","")
if#dV==3 then
dV=dV:gsub("%x","%0%0")end
if#dV==6 and not dV:find"%X"and dV:lower()~=dw()[dt].color:ToHex()then
cL()
dx()[dt].color=Color3.fromHex(dV)
cM()end
U()end)
dO=cW(dq,"Add",13,dU and 88 or 98,dT,34,G,function()
local dV=#dw()
if dV>=a.MAX_STOPS then
return end
if dV==1 then
return dy(true)end
cL()
local dW=dx()
local dX,dY=.5,-1
for dZ=1,#dW-1 do
local d_=dW[dZ+1].position-dW[dZ].position
if d_>dY then
dX,dY=(dW[dZ+1].position+dW[dZ].position)/2,d_ end end
local dZ={color=a.Sample(dW,dX),position=dX}
aj(dW,dZ)
table.sort(dW,function(d_,d0)
return d_.position<d0.position end)
dt=table.find(dW,dZ)
cM()end,{Height=26})
dP=cW(dq,"Flip",13,dU and 122 or 140,dT,34,G,function()
cL()
local dV=dx()
for dW,dX in ab(dV)do
dX.position=1-dX.position end
table.sort(dV,function(dW,dX)
return dW.position<dX.position end)
dt=#dV-dt+1
cM()end,{Height=26})
dQ=cW(dq,"Remove",13,dU and 156 or 180,dT,56,G,function()
cL()
table.remove(dx(),dt)
dt=1
cM()end,{Height=26})
dR=cW(dq,"Reset",13,df-138,dT,44,"TextMuted",function()
cL()
a.Current.paint[du.Key],ds[du.Key]=nil,nil
dt=1
cM()end,{Height=26,Align=aq.Right})
dS=cV(dq,"",12,df-84,dT,98,"TextMuted",{Align=aq.Right,Height=26})
local dV=cY(dc,dq.Size.Y.Offset+8,di)
local dW=de-14-dh/2
local dX=dW//(dW//56)
local dY=14-(dX-dh)//2
local dZ=b("ScrollingFrame",{Name="Parts",BackgroundTransparency=1,Size=ag(1,1),CanvasSize=c(#a.Parts*dX+dY*2,0),ScrollBarThickness=0,ScrollingDirection=Enum.ScrollingDirection.X,ZIndex=4},dV)
local d_=g(b("UIStroke",{Thickness=2.5,ApplyStrokeMode=Enum.ApplyStrokeMode.Border}),{Color="Accent"})
local d0,d1={},{}
local d2,d3
local function d4(d5,d6)
du,O,dt=a.PartNamed[d5],d5,1
c8(d6 or c9(d5))
U()
local d7=(du.Index-1)*dX
local d8,d9=dZ.CanvasPosition.X,de-80
if d7<d8 or d7>d8+d9 then
ac(dZ,h.Move,{CanvasPosition=ad(ae(0,d7-d9/2),0)})end end
for d5,d6 in ab(a.Parts)do
local d7=dY+(d5-1)*dX
local d8=b("TextButton",{Name=d6.Key,BackgroundTransparency=1,Position=c(d7,0),Size=d(0,dX,1,0),ZIndex=5},dZ)
local d9=g(b("Frame",{Name="Dab",AnchorPoint=ad(.5,0),Position=d(.5,0,0,dg and 7 or 10),Size=c(dh,dh),ZIndex=6},d8),{BackgroundColor3=function()
if d6.Fill then
return m end
local d9=a.Painted[d6.Key]
return d9 and d9.Color or C(d6.Key)[1].color end})
if d6.Fill then
g(b("UIGradient",{},d9),{Color=function()
local ea=a.Painted[d6.Key]
return ea and ea.Sequence or a.Sequence(C(d6.Key))end,Rotation=function()
local ea=a.Painted[d6.Key]
return ea and ea.Angle or 0 end})end
an(d9,dh*.3)
local ea=cV(d8,d6.Name,11,0,(dg and 9 or 13)+dh,dX,function()
return du==d6 and aa.TextPrimary or aa.TextMuted end,{Align=aq.Center,Height=16})
d8.MouseButton1Click:Connect(function()
at"Press"
d4(d6.Key)end)
d0[d6]={Dab=d9,Name=ea,Line=a.Hairline(d9)}end
U=function()
local d5,d6=dw()
dt=af(dt,1,#d5)
local d7=#d5>1
local d8=du.Fill==true
dv(dr,"Text",du.Name)
dv(dz,"Visible",d8)
if d8 and d2~=d7 then
dA(d7 and 2 or 1,d2==nil)
d2=d7 end
local d9=a.Sequence(d5)
dI.Color,dK.Color=d9,d9
local ea=d6 and(d6.angle or 90)or B(du.Key)
dv(dK,"Rotation",ea)
dv(dL,"Rotation",ea)
dv(dJ,"Visible",d7)
dv(dH,"Size",c(d7 and df-dm-14 or df,26))
local eb=a.Luminance(a.Sample(d5,.5))>.45 and n or m
for ec,ed in ab(dM)do
dv(ed,"BackgroundColor3",eb)end
for ec=#dC,#d5+1,-1 do
dC[ec]:Destroy()
dD[ec]:Destroy()
dC[ec],dD[ec],d1[ec]=nil,nil,nil end
for ec,ed in ab(d5)do
if not dC[ec]then
dC[ec]=b("Frame",{Name="Knob",AnchorPoint=ad(.5,.5),ZIndex=9},dB)
an(dC[ec],9)
b("UIStroke",{Thickness=3},dC[ec])
dD[ec]=b("Frame",{Name="Stop",AnchorPoint=ad(.5,.5),Size=c(18,18),ZIndex=6},dH)
an(dD[ec],6)
d1[ec]=b("UIStroke",{},dD[ec])end
local ee=ec==dt
local ef,eg=s(ed.color)
if ee and dE then
ef,eg=dE[1],dE[2]end
local eh,ei=dC[ec],dD[ec]
dv(eh,"BackgroundColor3",ed.color)
dv(ei,"BackgroundColor3",ed.color)
dv(d1[ec],"Color",a.RingColor(ed.color))
dv(eh:FindFirstChildOfClass"UIStroke","Color",a.RingColor(ed.color))
dv(eh,"Position",u(dB,ef,eg))
dv(eh,"Size",ee and c(30,30)or c(22,22))
dv(eh,"ZIndex",ee and 10 or 9)
dv(ei,"Position",d(ed.position,13*(1-2*ed.position),.5,0))
dv(ei,"ZIndex",ee and 7 or 6)
dv(d1[ec],"Thickness",ee and 3 or 1.5)
dv(ei,"Visible",d7)end
if not dN:IsFocused()then
dN.Text="#"..d5[dt].color:ToHex():upper()end
dv(dO,"Visible",d8 and#d5<a.MAX_STOPS)
dv(dP,"Visible",d7)
dv(dQ,"Visible",#d5>2)
dv(dR,"Visible",d6~=nil)
dv(dR,"Position",c(df-(d7 and not dU and 138 or 30),dR.Position.Y.Offset))
dv(dS,"Text",D[ah(ea+.5)]or"")
dv(dS,"Visible",d7 and not dU)
if d3~=du then
d3=du
d_.Parent=d0[du].Dab
for ec,ed in pairs(d0)do
ed.Line.Enabled=du~=ec
ed.Name.TextColor3=du==ec and aa.TextPrimary or aa.TextMuted end end end
local function d5(d6)
if z(I.MinimizeButton,d6)then
return e:Toggle(false)end
if z(I.CustomizeButton,d6)then
return I.Customizing.Close()end
for d7,d8 in ab(M.Tabs)do
if d8~=M.ActiveTab and z(d8.Button,d6)and z(I.Sidebar,d6)then
d8:Show()
au(h.Move.Time,function()
if not _ and V==1 then
c8(c9(du.Key))end end)
return end end
local d7,d8,d9
y(I.Main,function(ea,eb)
if eb=="Knobs"then
return end
local ec,ed,ee,ef=A(ea,I.Main)
if d6.X<ec or d6.Y<ed or d6.X>ee or d6.Y>ef then
return end
local eg=ea.AbsoluteSize
local eh=eg.X*eg.Y
if not d7 or eh<=d9 then
d7,d8,d9=ea,eb,eh end end)
at"Press"
d4(d8 or"Window",d7 or K)end
local d6=c1.InputBegan:Connect(function(d6)
if aN(d6)then
d5(d6.Position)end end)
aj(cx,d6)
c1.Visible=true
U()
task.defer(function()
if not _ and V==1 then
c8(c9(du.Key))end end)
return function()
d6:Disconnect()
c1.Visible=false end end
local function dc(dd)
local de=bF(cU)
de.Scope,de.Attach,de.Schedule=bl,function()end,function()end
table.remove(bH)
local df=ba(cU,de)
df.Frame=dd
return df end
local function dd(de,df,dg)
local dh=b("Frame",{Name="Card",Position=c(k,0),Size=c(cH.width-k*2,0),AutomaticSize=az.Y,ZIndex=3},de)
bB(dh,f.CardRadius)
b("UIPadding",{PaddingTop=ao(0,12),PaddingBottom=ao(0,14),PaddingLeft=ao(0,14),PaddingRight=ao(0,14)},dh)
aX(dh,dg)
local di=dc(dh)
local dj=b("Frame",{Name="Title",BackgroundTransparency=1,Size=d(1,0,0,22),LayoutOrder=di:NextOrder()},dh)
cZ(dj,df,0,0)
return di end
local function de(df,dg,dh,di,dj)
local dk=af(ah((dh-28-22-#di*46-(dj and 30 or 0))/(#di+(dj and 1 or 0))),9,16)
local dl=dd(df,dg,dk)
local dm,dn={},false
for dp,dq in ab(di)do
local dr,ds=dq[1],a.Settings[dq[1]]
local dt=a.Setting(dr)or e.CornerRadius
dm[dr]=dl:AddSlider(nil,{Text=dq[2],Min=ds[1],Max=ds[2],Default=dt,Suffix=dq[3],Callback=function(du)
if dn or a.Current.set[dr]==du then
return end
cL(dr)
a.Current.set[dr]=du
if dq[4]then
if dr=="WindowCorner"then
M:SetCornerRadius(du)end
ap.Apply()end
cM()end})end
local dp=dj and dj(dl)
dl.Host:Build()
U=function(dq)
if not dq then
return end
dn=true
for dr,ds in pairs(dm)do
ds:SetValue(a.Setting(dr)or e.CornerRadius)end
dn=false
if dp then
dp()end end end
local function df(dg,dh,di)
local dj=false
local dk=dg:AddToggle(nil,{Text=dh,Default=not a.Current[di],Callback=function(dk)
if dj then
return end
cL()
a.Current[di]=not dk or nil
cM()end})
return function()
dj=true
dk:SetValue(not a.Current[di])
dj=false end end
da[2]=function(dg,dh)
de(dg,"Glass",dh,{{"Clear","See-through","%"},{"Cards","Card strength","%"},{"Edge","Edge light","%"},{"Shine","Shine","%"},{"Shadow","Shadow","%"},{"Popups","See-through popups","%"}})end
da[3]=function(dg,dh)
de(dg,"Shape",dh,{{"WindowCorner","Window corners"," px",true},{"CardCorner","Card corners"," px",true},{"ButtonCorner","Button corners"," px",true},{"SwitchCorner","Switch corners"," px",true},{"SliderHeight","Slider height"," px",true},{"Border","Border width"," px",true}},function(di)
return df(di,"Moving pixels","still")end)end
local dg={"Titles","Text","Small"}
da[4]=function(dh,di)
local dj=cH.width-k*2
local dk=dj-28
local dl=true
local dm,dn=4,6
local dp=42
local dq=math.ceil(#a.Families/dm)
local dr=cY(dh,0,40+dq*(dp+dn)+8)
cZ(dr,"Font")
local ds,dt={},{}
for du,dv in ab(a.Families)do
local dw=(du-1)%dm
local dx=dw*(dk+dn)//dm
local dy=(dw+1)*(dk+dn)//dm-dn-dx
local dz=g(b("TextButton",{Name="Face",BackgroundTransparency=.92,Position=c(14+dx,40+(du-1)//dm*(dp+dn)),Size=c(dy,dp),ZIndex=4},dr),{BackgroundColor3="LensTint"})
ap.Corner(dz,9,"ButtonCorner",9)
ds[dv.Name]=g(b("UIStroke",{ApplyStrokeMode=Enum.ApplyStrokeMode.Border},dz),{Color=function()
return e.FontFamily==dv.Name and aa.Accent or aa.Rim end})
dt[du]=cV(dz,"Aa",18,0,3,dy,"TextPrimary",{Align=aq.Center,Height=22})
g(dt[du],{FontFace=function()
return a.Face(dv,ai(900,a.Setting"Weight"+200))end})
local dA=cV(dz,dv.Name,dv.Label or 10,0,25,dy,"TextMuted",{Align=aq.Center,Height=13})
g(dA,{FontFace=function()
return a.Face(dv,500)end})
dz.MouseEnter:Connect(function()
ac(dz,h.Hover,{BackgroundTransparency=.84})end)
dz.MouseLeave:Connect(function()
ac(dz,h.Leave,{BackgroundTransparency=.92})end)
dz.MouseButton1Click:Connect(function()
at"Press"
cL()
a.Current.font=dv.Name
cM()
U(true)end)end
local du=cY(dh,dr.Size.Y.Offset+8,82)
cV(du,"Boldness",13,14,12,74,"TextSecondary",{Height=28})
local dv,dw,dx
local function dy()
return a.Fonts[e.FontFamily]end
local function dz()
local dA=dy()
if dx~=dA.Weights then
dx=dA.Weights
if dv then
dv:Destroy()end
local dB={}
for dC,dD in ab(dA.Weights)do
dB[dC]=#dA.Weights<=4 and a.Weights[dD]or"Aa"end
dv,dw=db(du,90,11,dk-76,30,dB,function(dC)
return a.Face(dA,dA.Weights[dC])end,function(dC)
cL()
a.Current.set.Weight=dA.Weights[dC]
cM()
U(true)end)end
local dB,dC=a.Setting"Weight",1
for dD,dE in ab(dA.Weights)do
if ak(dE-dB)<ak(dA.Weights[dC]-dB)then
dC=dD end end
dw(dC)end
local function dA()
local dB=dy()
if dB.Learned then
return end
task.spawn(function()
if a.LearnWeights(dB)and dl and not _ and dy()==dB then
dz()end end)end
cV(du,"Size",13,14,44,74,"TextSecondary",{Height=28})
local dB,dC=false,a.Settings.TextSize
local dD=dc(b("Frame",{Name="Size",BackgroundTransparency=1,Position=c(28,45),Size=c(dk-14,28),ZIndex=4},du))
local dE=dD:AddSlider(nil,{Text="",Min=dC[1],Max=dC[2],Default=a.Setting"TextSize",Suffix="%",Compact=true,Callback=function(dE)
if dB or a.Setting"TextSize"==dE then
return end
cL"TextSize"
a.Current.set.TextSize=dE
ap.Apply()
cM()end})
dD.Host:Build()
local dF=dk/l
local dG=dr.Size.Y.Offset+82+16
local dH=af(ah((di-dG-46-38)/dF),3,8)
local dI=cY(dh,dG,ah(46+dH*dF+.5)+38)
cZ(dI,"Text color")
local dJ=1
local dK={"All","Titles","Text","Small"}
local dL=ai(206,dk-116)
local dM,dN=db(dI,14+dk-dL,9,dL,28,dK,nil,function(dM)
dJ=dM
U(true)end)
local dO,dP,dQ
local function dR(dS,dT,dU)
dQ={dT,dU}
for dV,dW in ab(dg)do
if dJ==1 or dJ==dV+1 then
a.Current.paint[dW]={stops={{color=dS,position=0}},angle=90}end end
cK()end
dO=v(dI,14,46,dk,dH,4,function(dS,dT,dU)
dh.ScrollingEnabled=false
cL()
at"Press"
dR(dS,dT,dU)end,dR,function()
dh.ScrollingEnabled=true
dQ=nil
cM()end)
dP=b("Frame",{Name="Knob",AnchorPoint=ad(.5,.5),Size=c(24,24),ZIndex=9},dO)
an(dP,8)
local dS=b("UIStroke",{Thickness=3},dP)
local dT=46+ah(dH*dF+.5)+4
local dU=cW(dI,"Reset",13,14+dk-102,dT,44,"TextMuted",function()
cL()
for dU,dV in ab(dg)do
if dJ==1 or dJ==dU+1 then
a.Current.paint[dV]=nil end end
cM()end,{Height=30,Align=aq.Right})
local dV=dc(b("Frame",{Name="Readable",BackgroundTransparency=1,Position=c(14,dT),Size=c(dk,30),ZIndex=8},dI))
local dW=df(dV,"Keep text readable","raw")
dV.Host:Build()
U=function(dX)
if dX then
dz()
dA()
for dY,dZ in pairs(ds)do
local d_=e.FontFamily==dY
dZ.Thickness,dZ.Transparency=d_ and 2 or 1,d_ and 0 or.75
dZ.Color=d_ and aa.Accent or aa.Rim end
dN(dJ)
dB=true
dE:SetValue(a.Setting"TextSize")
dB=false
dW()end
local dY=dg[dJ==1 and 2 or dJ-1]
local dZ=a.Current.paint[dY]
local d_=dZ and dZ.stops[1].color or C(dY)[1].color
local d0,d1=s(d_)
if dQ then
d0,d1=dQ[1],dQ[2]end
dP.Position,dP.BackgroundColor3=u(dO,d0,d1),d_
dS.Color=a.RingColor(d_)
local d2=false
for d3,d4 in ab(dg)do
if(dJ==1 or dJ==d3+1)and a.Current.paint[d4]then
d2=true end end
dU.Visible=d2 end
U(true)
return function()
dl=false end end
da[5]=function(dh)
local di=cH.width-k*2
local dj=ah((di-12)/2)
local dk=ah(dj*.52)
local dl={}
local function dm(dn,dp,dq)
local dr,ds=a.Resolve(dn.look)
local dt=dp==0
local du=ds.Accent and ds.Accent.Sequence or aP(dr.AccentDeep,dr.Accent)
local dv=c(k+dp%2*(dj+12),dq+dp//2*(dk+34))
local dw=b("TextButton",{Name="Look",BackgroundColor3=m,Position=dv,Size=c(dj,dk),ZIndex=4},dh)
ap.Corner(dw,12,"CardCorner",12)
local dx=b("UIGradient",{Rotation=ds.Window and ds.Window.Angle or 115,Color=ds.Window and ds.Window.Sequence or a.Blend(dr.PaneTop,dr.PaneMid,dr.PaneBottom)},dw)
if dt then
g(dx,{Color=a.WindowColor,Rotation=a2("Window",115).Rotation})
g(b("UIStroke",{Thickness=2,ApplyStrokeMode=Enum.ApplyStrokeMode.Border},dw),{Color="Accent"})else
b("UIStroke",{Color=dr.Rim,Transparency=.6,ApplyStrokeMode=Enum.ApplyStrokeMode.Border},dw)end
local function dy(dz,dA,dB,dC,dD,dE,dF)
local dG=b("Frame",{Position=ag(dz,dA),Size=ag(dB,dC),BackgroundColor3=dr[dD]or m,BackgroundTransparency=dE,ZIndex=5},dw)
if dt and dr[dD]then
g(dG,{BackgroundColor3=dD})end
if dF then
an(dG,dF)end
return dG end
for dz=0,2 do
dy(.06,.14+dz*.17,.17,.08,dz==0 and"LensTint"or"Glyph",dz==0 and.4 or.7,3)end
local dz=dy(.29,.1,.65,.8,"Deep",.5,8)
if dt then
g(dz,{BackgroundColor3=function()
return a.Painted.Cards and a.Painted.Cards.Color or aa.Deep end})elseif ds.Cards then
dz.BackgroundColor3=ds.Cards.Color end
for dA,dB in ab{{.34,.4},{.8,.1}}do
local dC=b("UIGradient",{Color=du},dy(dB[1],.24,dB[2],.13,nil,0,4))
if dt then
g(dC,{Color=a1})end end
for dA=0,1 do
dy(.34,.5+dA*.16,.34-dA*.1,.06,"TextPrimary",.35,2)end
local dA=cV(dh,dn.name,13,dv.X.Offset+2,dv.Y.Offset+dk+6,dj-62,"TextPrimary",{Bold=true})
aj(dl,dw)
aj(dl,dA)
if dt then
aj(dl,cV(dh,"In use",12,dv.X.Offset+dj-62,dv.Y.Offset+dk+6,60,G,{Align=aq.Right}))else
dw.MouseButton1Click:Connect(function()
cL()
at"Open"
local dB=a.Copy(dn.look)
dB.name,dB.mine=dn.name,true
cN(dB)end)
aj(dl,cW(dh,"Delete",12,dv.X.Offset+dj-62,dv.Y.Offset+dk+2,60,"TextMuted",function()
local dB,dC=a.Find(dn.name)
if dC then
table.remove(a.Saved,dC)end
a.Relist()
a.Save()
U(true)end,{Medium=true,Align=aq.Right,Height=26}))end end
local dn=cY(dh,0,136)
local dp=di-28
local function dq(dr,ds,dt,du,dv)
local dw=g(b("TextBox",{Name=ds,BackgroundTransparency=1,ClearTextOnFocus=false,Text="",PlaceholderText=dt,TextSize=13,TextXAlignment=aq.Left,ClipsDescendants=true,Position=c(14,dr),Size=c(dp-112,36),ZIndex=8},dn),{TextColor3="TextPrimary",PlaceholderColor3="TextMuted",FontFace=function()
return aA.Medium end})
local dx
dx=cW(dn,du,13,14+dp-108,dr,108,G,function()
dv(dw,dx)end,{Align=aq.Right,Height=36})
g(b("Frame",{Position=c(14,dr+37),Size=d(1,-28,0,1),BackgroundTransparency=.85,Visible=dr<80,ZIndex=5},dn),{BackgroundColor3="Rim"})
return dw,dx end
local dr,ds={},{}
local function dt(du,dv)
dr[du]=dr[du]or du.Text
local dw={}
ds[du],du.Text=dw,dv
au(1.6,function()
if ds[du]==dw and du.Parent then
du.Text=dr[du]end end)end
dq(10,"NewName","Name this look","Save",function(du,dv)
local dw=a.Current.paint.Window
local dx=a.CleanName(du.Text)
if dx==""then
dx=a.FreeName(dw and a.Describe(dw.stops)or"Look")elseif dx==a.DEFAULT_NAME or rawget(aQ,dx)then
dx=a.FreeName(dx)end
local dy=a.Find(dx)
if dy then
dy.look=a.Copy(a.Current)elseif#a.Saved>=24 then
return dt(dv,"Full, delete one")else
aj(a.Saved,1,{name=dx,look=a.Copy(a.Current)})end
du.Text=""
a.Relist()
a.Save()
U(true)
dt(dv,"Saved")end)
dq(50,"MyCode","Share this look with a code","Copy my code",function(du,dv)
local dw=a.Encode(a.Current)
local dx=al(setclipboard)=="function"and setclipboard or al(toclipboard)=="function"and toclipboard
if dx and pcall(dx,dw)then
dt(dv,"Copied")else
du.Text=dw end end)
dq(90,"Paste","Paste a friend's code here","Use it",function(du,dv)
local dw=a.Decode(du.Text)
if not dw then
return dt(dv,"Not a code")end
cL()
du.Text=""
dw.mine=true
cN(dw)
dt(dv,"Done")end)
U=function(du)
if not du then
return end
for dv,dw in ab(dl)do
dw:Destroy()end
aI(dl)
dm({name="Now",look=a.Current},0,148)
for dv,dw in ab(a.Saved)do
dm(dw,dv,148)end
dh.CanvasSize=c(0,148+math.ceil((#a.Saved+1)/2)*(dk+34)+6)end
U(true)end
local dh,di,dj=nil,{},nil
local function dk(dl,dm,dn)
local dp=dl:FindFirstChild("Arrow",true)
for dq,dr in ab(dp and dp:GetChildren()or{})do
if dn then
ac(dr,dn,{BackgroundTransparency=dm})else
dr.BackgroundTransparency=dm end end end
local function dl(dm,dn,dp)
local dq=dm[dn]
g(dm,{[dn]=dp})
local dr=dm[dn]
if dq==dr then
return end
dm[dn]=dq
ac(dm,h.Hover,{[dn]=dr})end
function cG(dm,dn,dp)
dm=F(dm)or 1
if dn and a.PartNamed[dn]then
O=dn end
if dm==1 then
I:ClosePopup()end
if dj then
dj()end
dj,U=nil,nil
local dq=V and dm<V and-1 or 1
local dr=0
if T then
local ds=T
if dp then
ds:Destroy()else
ds.Interactable,ds.ScrollingEnabled=false,false
dr=ds.Position.X.Scale
dk(ds,1,h.Press)
ac(ds,h.Move,{Position=d(-dq,0,0,ds.Position.Y.Offset)})
au(h.Move.Time,function()
ds:Destroy()end)end end
V,N=dm,dm
c8(nil)
local ds=cH.header+cH.tabs+8
local dt=cH.height-ds-58
T=b("ScrollingFrame",{Name="Page",BackgroundTransparency=1,Position=c(0,ds),Size=d(1,-4,0,dt),CanvasSize=d(),AutomaticCanvasSize=dm~=5 and az.Y or az.None,ScrollingDirection=Enum.ScrollingDirection.Y,ScrollingEnabled=dm~=1,ScrollBarThickness=dm~=1 and 3 or 0,ScrollBarImageTransparency=.5,ZIndex=5},cQ)
g(T,{ScrollBarImageColor3="Glyph"})
dj=da[dm](T,dt)
if not dp then
T.Position=d(dr+dq,0,0,ds)
local du=T
dk(du,1)
au(h.Move.Time*.7,function()
if du.Parent then
dk(du,0,h.Hover)end end)
ac(T,h.Move,{Position=c(0,ds)})end
for du,dv in ab(di)do
local dw=du==dm
local dx=dw and"TextPrimary"or"TextMuted"
if dv.Icon then
dl(dv.Icon,dv.Icon:IsA"TextLabel"and"TextColor3"or"ImageColor3",dx)end
if dv.Label then
dl(dv.Label,"TextColor3",dx)end end
dh:SetTarget(k+(dm-1)*dh.length)
if dp then
dh:Snap()end end
local function dm()
c_:ClearAllChildren()
c0:ClearAllChildren()
aI(di)
local dn=cH.kind=="side"
local function dp(dq,dr)
local ds=cX(c_,"Close",dq-15,dr-15,30,30,function()
e:CloseCustomize()end)
for dt,du in ab{45,-45}do
local dv=g(b("Frame",{AnchorPoint=ad(.5,.5),Position=ag(.5,.5),Size=c(13,2),Rotation=du,ZIndex=9},ds),{BackgroundColor3="TextPrimary"})
an(dv,1)end end
if cH.header>0 then
cV(c_,"Customize",20,k+4,9,240,"TextPrimary",{Bold=true,Height=24})
cV(c_,"Tap any part of your menu to paint it",12,k+4,33,320,"TextMuted",{Height=16})
dp(cH.width-k-15,30)elseif dn then
dp(cH.width-k-15,27)end
local dq=cH.width-k*2-(dn and 40 or 0)
local dr=dq/#E
local ds,dt=cH.header+(cH.header>0 and 0 or 8),cH.tabs-(cH.header>0 and 0 or 8)
local du=b("Frame",{Name="Lens",BackgroundTransparency=1,Position=c(k,ds),Size=c(dr,dt),ZIndex=5},c_)
local dv=a8(du,f.TabRadius,5,true,true)
dh=bD(du,dv,{Axis="X",Width=dr,MaxStretch=26,StretchPerSpeed=.04,Squash=3,PressX=4,PressY=2})
for dw,dx in ab(E)do
local dy=b("TextButton",{Name=dx.Name,BackgroundTransparency=1,Position=c(k+(dw-1)*dr,ds),Size=c(dr,dt),ZIndex=8},c_)
local dz={Icon=dx.Icon and H(dy,dx.Icon,19,9,"TextMuted")}
if not dx.Icon then
dz.Icon=cV(dy,"Aa",16,0,0,40,"TextMuted",{Align=aq.Center,Bold=true,Height=20,Z=9})
dz.Icon.AnchorPoint=ad(.5,.5)end
if dz.Icon then
dz.Icon.Position=d(.5,0,dn and.5 or 0,dn and 0 or 17)end
if not(dn and dz.Icon)then
dz.Label=cV(dy,dx.Name,12,0,0,dr,"TextMuted",{Align=aq.Center,Bold=true,Z=9})
dz.Label.Position=dz.Icon and c(0,dt-21)or d(0,0,.5,-9)end
di[dw]=dz
dy.MouseButton1Down:Connect(function()
dh:SetPressed(true)end)
dy.MouseButton1Up:Connect(function()
dh:SetPressed(false)end)
dy.MouseLeave:Connect(function()
dh:SetPressed(false)end)
dy.MouseButton1Click:Connect(function()
if V==dw then
return end
at"Tab"
cG(dw)end)end
local function dw(dx,dy,dz,dA)
cV(cX(c0,dx,k+dy,6,dz,38,dA),dx,13,0,0,dz,"TextPrimary",{Bold=true,Align=aq.Center,Height=38,Z=9})end
dw("Undo",0,62,function()
local dx=table.remove(S)
if dx then
cN(dx)end end)
dw("Surprise me",70,110,function()
cL()
local dx=a.Copy(a.Current)
dx.name,dx.mine=nil,true
local dy,dz=math.random(),(math.random()<.5 and-1 or 1)*(.06+math.random()*.14)
local dA=math.random()<.2
local dB,dC=dA and.12+math.random()*.2 or.55+math.random()*.4,dA and.97 or.4+math.random()*.6
local dD=(dy+.42+math.random()*.2)%1
dx.paint={Window={angle=45*math.random(0,7),stops={{color=Color3.fromHSV(dy,dB,dC),position=0},{color=Color3.fromHSV((dy+dz)%1,dB,dC*.92),position=1}}},Accent={angle=0,stops={{color=Color3.fromHSV(dD,dA and.85 or.62,dA and.8 or 1),position=0},{color=Color3.fromHSV((dD+.07)%1,dA and.75 or.5,dA and.92 or 1),position=1}}}}
cN(dx)end)
local dx=ai(124,cH.width-k*2-188)
local dy=b("TextButton",{Name="Done",BackgroundColor3=m,AnchorPoint=ad(1,0),Position=d(1,-k,0,6),Size=c(dx,38),ZIndex=8},c0)
ap.Corner(dy,10,"ButtonCorner",9)
a.Hairline(dy)
g(b("UIGradient",{},dy),{Color=a1})
cV(dy,"Done",13,0,0,dx,aM,{Bold=true,Align=aq.Center,Height=38,Z=9})
dy.MouseButton1Click:Connect(function()
at"Close"
e:CloseCustomize()end)end
function cy(dn)
local dp,dq=a_(),cn()
local dr,ds=K.Size.X.Offset,K.Size.Y.Offset
local dt=af(ds,560,640)
local du=ai(dp.X*.96/(dr+j+i),dp.Y*f.ViewportFill/ae(ds,dt))
local dv=ai(e.DPIScale,du)
local dw=aL.TouchEnabled and not aL.KeyboardEnabled
local dx,dy,dz
if du>=(dw and.78 or.6)then
local dA=(dp.X-(dr+j+i)*dv)/2
dx={kind="wide",width=i,height=dt,header=60,tabs=50,scale=dv,at=ad(dA+(dr+j+i/2)*dv,dp.Y/2)}
dy,dz=ad(dA+dr*dv/2,dp.Y/2),dv elseif dp.X>dp.Y then
local dA,dB=af(ah(dp.X*.45),300,400),ai(dp.Y-24,560)
local dC,dD=dp.X-dA-36,dp.Y-dq-12
dx={kind="side",width=dA,height=dB,header=0,tabs=46,scale=1,at=ad(dp.X-12-dA/2,dp.Y/2)}
dz=ai(dC/dr,dD/ds)
dy=ad(12+dC/2,dq+dD/2)else
local dA,dB=ai(dp.X-16,460),af(ah(dp.Y*.56),380,520)
local dC=dp.Y-dq-dB-24
dx={kind="tall",width=dA,height=dB,header=0,tabs=58,scale=1,at=ad(dp.X/2,dp.Y-8-dB/2)}
dz=ai((dp.X-20)/dr,dC/ds)
dy=ad(dp.X/2,dq+4+dC/2)end
local dA=not cH or cH.kind~=dx.kind or cH.width~=dx.width or cH.height~=dx.height
cH=dx
cO.Size=c(dx.width,dx.height)
local dB,dC,dD=c(dy.X,dy.Y),c(dx.at.X,dx.at.Y),dn and h.Now or h.Move
if dn then
K.Position,L.Scale,cO.Position,cP.Scale=dB,dz,dC,dx.scale else
cO.Position,cP.Scale=dC+(dx.kind=="tall"and c(0,60)or c(60,0)),dx.scale*.94 end
ac(K,dD,{Position=dB})
ac(L,dD,{Scale=dz})
ac(cO,dD,{Position=dC})
ac(cP,dD,{Scale=dx.scale})
if dA then
dm()
cG(V or N,nil,true)end end
I.Customizing={Place=function(dn)
cy(dn)
if Z then
task.defer(function()
if not _ then
c8(Z)end end)end end,Show=cG,Refresh=function()
if U then
U(true)end end,Corner=function(dn)
cR.Corner.CornerRadius,cT.CornerRadius=ao(0,dn),ao(0,dn)
cR.Specular.Size=d(1,-dn*4,0,1)
cR.Edge.SliceScale=ae(dn,1)/f.SliceBaseRadius end,Close=function(dn)
if _ then
return end
_=true
I.Customizing,U=nil,function()end
if W then
W:Disconnect()
W=nil
cI()end
if dj then
dj()end
for dp,dq in ab(cx)do
dq:Disconnect()end
if X then
X=nil
a.Save()end
c1:Destroy()
c2:Destroy()
local dp=I:FitScale()
local dq=I.Phone and I.RestAt or I.KeepInReach(R,dp)
if dn then
I.CustomizeHome=nil
ac(K,h.Now,{Position=dq})
ac(L,h.Now,{Scale=dp})
K.Position,L.Scale=dq,dp
cO:Destroy()
return end
local dr=ac(K,h.Move,{Position=dq})
I.GoingHome=dr
au(h.Move.Time+.1,function()
if I.Customizing or I.GoingHome~=dr then
return end
I.CustomizeHome=nil
if I:FitScale()~=dp or I.Phone and I.RestAt~=dq then
M:_rescale()end end)
ac(L,h.Move,{Scale=dp})
ac(cP,h.Exit,{Scale=cP.Scale*.9})
ac(cO,h.Exit,{Position=cO.Position+(cH.kind=="tall"and c(0,cH.height+40)or c(cH.width+60,0))})
au(h.Exit.Time,function()
cO:Destroy()end)end}
V=F(P)
if Q and a.PartNamed[Q]then
O=Q end
at"Open"
cy(false)
c2.Visible=false
au(h.Move.Time,function()
if not _ and V==1 then
c8(c9(O))end end)end end end
function a.CustomizeSign(i,j)
local k=aD(i,"palette",nil,17,j)
if k then
k.Position,k.ScaleType=ag(.5,.5),Enum.ScaleType.Stretch
return g(k,{ImageColor3="TextPrimary"})end
for l=-1,1 do
an(g(b("Frame",{AnchorPoint=ad(.5,.5),Position=d(.5,l*6,.5,l==0 and-3 or 2),Size=c(5,5),ZIndex=j},i),{BackgroundColor3=l==0 and"TextPrimary"or"Accent"}),3)end
return nil end
function e:OpenCustomize(i,j)
local k=self.Window and self.Window._W
if k and k.OpenCustomize then
k.OpenCustomize(i,j)end end
function e:CloseCustomize()
local i=self.Window and self.Window._W
if i and i.Customizing then
i.Customizing.Close()end end
a.LoadPrefs()
a.Current=a.Load()or a.Current
a.Relist()
function ay:AddPalette(i,j)
j=j or{}
local k=self:NextOrder()
local l=self:Control({Type="Palette",Text=j.Text or"Accent Gradient"},i,j,e.Options)
l.Tooltip=j.Tooltip or"Change the accent"
self:Mount(function()
local m=b("Frame",{Name="Palette",BackgroundTransparency=1,Size=d(1,0,0,42),LayoutOrder=k,Visible=l.Visible})
g(as(m,{Name="Label",Text=l.Text,FontFace=aw,TextSize=13,Size=d(1,0,0,18)}),{TextColor3="TextSecondary"})
local n=b("TextButton",{Name="Ramp",AnchorPoint=ad(0,1),Position=d(0,0,1,0),Size=d(1,0,0,20),BackgroundColor3=ar(1,1,1),ZIndex=2},m)
ap.Bind(b("UICorner",{},n),b0)
g(b("UIGradient",{},n),{Color=a1})
local o=g(ap.Border(n,.6),{Color="Rim"})
n.MouseEnter:Connect(function()
ac(o,h.Hover,{Transparency=.25})
at"Hover"end)
n.MouseLeave:Connect(function()
ac(o,h.Leave,{Transparency=.6})end)
n.MouseButton1Click:Connect(function()
l:Open()end)
bP(n,function()
return l:_says()end,self.W)
m.Parent,l.Holder=self.Frame,m end,l)
function l:Open()
e:OpenCustomize("Paint","Accent")end
return l end
local function cx(i,j)
cd()
local k=a.Load()
a.Relist()
if j and rawget(aQ,j)and not(k and k.mine)then
k={base=j,paint={},set={},name=j}
i.Theme=j end
if k then
a.Current=k
local l,m=a.Resolve(k)
a.Painted=m
for n,o in pairs(l)do
aa[n]=o end end
bY()
bw()
if i.ActiveLoading then
bd()end end
local function cy(i,j,k,l)
local m=b("ScreenGui",{Name="FishyUI",ResetOnSpawn=false,IgnoreGuiInset=true,ClipToDeviceSafeArea=false,ZIndexBehavior=Enum.ZIndexBehavior.Sibling,DisplayOrder=l and 1000 or 100})
local n=b("Frame",{Name=j,BackgroundTransparency=1,AnchorPoint=ad(.5,.5),Visible=false,ZIndex=1},m)
local o=b("UIScale",{Scale=1},n)
by(n,22,"ShadowTransparency",0)
local p=b("Frame",{Name="Main",Size=ag(1,1),ClipsDescendants=true,ZIndex=1},n)
local q=b6(p,k,50,true)
local r=b("Frame",{Name="Sheen",Size=d(1,0,.55,0),BackgroundColor3=ar(1,1,1),ZIndex=2},p)
local s=an(r,k)
g(b("UIGradient",{Rotation=90},r),{Transparency=cj})
i.ScreenGui,i.Holder,i.Scale,i.Main=m,n,o,p
local t=b("Frame",{Name="Overlay",BackgroundTransparency=1,Size=ag(1,1),ZIndex=150},n)
local u=b("TextButton",{Name="Scrim",BackgroundTransparency=1,Position=c(-4000,-4000),Size=d(1,8000,1,8000),Visible=false,ZIndex=1},t)
i.Overlay=t
local v={}
function i:OpenPopup(w,x,y,z)
z=z or 1
i:ClosePopup(z)
w.ZIndex=9+z
i:HideTooltip()
w.Parent=t
if not w:FindFirstChild"PopupCatcher"then
b("TextButton",{Name="PopupCatcher",BackgroundTransparency=1,Size=ag(1,1),ZIndex=0},w)end
u.Visible=true
aj(v,{Frame=w,OnClose=x,Stays=y})end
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
local z=y+a_()/o.Scale
if x then
return y.X,y.Y,z.X,z.Y end
return ae(0,y.X),ae(0,y.Y),ai(n.Size.X.Offset,z.X),ai(n.Size.Y.Offset,z.Y)end
function i:PlacePopup(x,y,z,A,B)
local C=i:ToLocal(y.AbsolutePosition)
local D=y.AbsoluteSize/o.Scale
local E=x.Size.X.Offset
local F,G,H,I=w()
if B and I-ae(G,f.PageHeaderHeight)>=A+16 then
G=ae(G,f.PageHeaderHeight)end
local J=E>=D.X-1 and C.X or(C.X+D.X-E)
local K=f.PagePadding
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
x=b("Frame",{Name="Tooltip",Size=c(0,0),AutomaticSize=az.XY,Visible=false,ZIndex=50},t)
local C=bo(x,8,20)
C.Edge.Position,C.Edge.Size=c(-9,-6),d(1,18,1,12)
C.Specular.Position=d(.5,0,0,-5)
b("UIPadding",{PaddingTop=ao(0,6),PaddingBottom=ao(0,6),PaddingLeft=ao(0,9),PaddingRight=ao(0,9)},x)
y=g(as(x,{FontFace=aw,TextSize=12,TextWrapped=true,TextTruncate=aH.None,AutomaticSize=az.Y,ZIndex=51}),{TextColor3="TextSecondary"})
z=b("UIScale",{Scale=1},x)
A=ck{{x,"BackgroundTransparency","PopupClear"},{C.Border,"Transparency","BorderTransparency"},{C.Specular,"BackgroundTransparency"},{C.Edge,"ImageTransparency","EdgeTransparency"},{y,"TextTransparency"}}end
local C,D,E=nil,0,0
function i:ShowTooltip(F,G)
C=F
D+=1
local H=D
au(os.clock()-E<.3 and.05 or.35,function()
if H~=D or C~=F or not F.Parent or next(bW)then
return end
if v[1]and not F:IsDescendantOf(v[#v].Frame)then
return end
if not x then
B()end
y.Text=G
local I=ai(240,aB(G,12,Enum.Font.GothamMedium)*1.05+2)
y.Size=c(I,0)
local J=i:ToLocal(F.AbsolutePosition)
local K=F.AbsoluteSize/o.Scale
local L,M,N=w(not F:IsDescendantOf(n))
local O=J.Y+K.Y+6
local P=O+12+b3(G,12,I)+8>i:ToLocal(m.AbsolutePosition+a_()).Y
x.AnchorPoint=ad(0,P and 1 or 0)
x.Position=c(af(J.X,L+8,ae(L+8,N-I-26)),P and J.Y-6 or O)
if not x.Visible then
z.Scale=.92
A(0)end
x.Visible=true
A(1,h.Hover)
ac(z,h.Enter,{Scale=1})end)end
function i:HideTooltip(F)
if F and not(C and(F==C or C:IsDescendantOf(F)))then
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
i=aV({Title="",Footer="",Icon=nil,Position=c(6,6),Size=c(760,600),AutoShow=true,Center=true,AlwaysOnTop=false,CornerRadius=14,NotifySide="Right",ShowCustomCursor=true,ToggleKeybind=Enum.KeyCode.RightControl,Brand="Fishy Studios",Theme=nil,ThemeSelect=nil,Blur=false,Bubble=true,Satellites=false,BubbleText=nil},i)
self.CornerRadius=i.CornerRadius
self.NotifySide=i.NotifySide
self.ShowCustomCursor=i.ShowCustomCursor
self.ToggleKeybind=i.ToggleKeybind
cx(self,i.Theme)
i.OwnCornerRadius=i.CornerRadius
i.CornerRadius=a.Current.set.WindowCorner or i.CornerRadius
self.CornerRadius=i.CornerRadius
local j={AlwaysOnTop=i.AlwaysOnTop,Tabs={},ActiveTab=nil,OnTabOrderChanged=nil,OnThemeChanged=nil}
local k={Info=i,Window=j,Found={}}
self.Window=j
local l=be()
local m=e.IsMobile and ai(l.X,l.Y)<600
k.Phone,k.Flat=m,m
k.Shape=m and(l.X>l.Y and"side"or"up")or"desk"
if i.DisableSearch then
f.HeaderButtons-=1
f.HeaderReserve-=f.HeaderButton end
if m then
f.SidebarWidth,f.HeaderButton,f.PageHeaderHeight,f.FooterHeight,f.PagePadding=172,36,48,0,10
f.HeaderReserve=f.PagePadding+f.HeaderButtons*f.HeaderButton+8 end
local n=be()
local o=ad(i.Size.X.Scale*n.X+i.Size.X.Offset,i.Size.Y.Scale*n.Y+i.Size.Y.Offset)
o=ad(ae(o.X,f.MinWindow.X),ae(o.Y,f.MinWindow.Y))
local p,q,r,s,t,u=cy(k,"Window",i.CornerRadius,i.AlwaysOnTop)
self.ScreenGui=p
q.Position=i.Center and ag(.5,.5)or(i.Position+c(o.X/2,o.Y/2))
q.Size=c(o.X,o.Y)
local v=b("Frame",{Name="BrandHeader",BackgroundTransparency=1,Position=c(f.SidebarInset+6,10),Size=d(0,f.SidebarWidth-f.SidebarInset*2,0,f.BrandHeight-14),ZIndex=6},s)
local w,x=i.Brand~="",i.Title~=""and i.Title or"FishyUI"
local y=i.Icon and aD(v,i.Icon,nil,28,6)
local z=y and 37 or 0
if y then
y.Position=d(0,12,.5,0)
if y.ImageRectSize.X>0 then
g(y,{ImageColor3="Accent"})end end
local A=g(as(v,{Name="Title",Text=x,TextSize=16,AnchorPoint=ad(0,.5),Position=d(0,z,.5,w and-9 or 0),Size=d(1,-z,0,20),ZIndex=6}),{TextColor3="TextPrimary"})
local B
if w then
B=g(as(v,{Name="Brand",Text=i.Brand,FontFace=aw,TextSize=11,AnchorPoint=ad(0,.5),Position=d(0,z,.5,10),Size=d(1,-z,0,14),ZIndex=6}),{TextColor3="TextMuted"})end
local C=f.PageHeaderHeight+2-f.SidebarPad
local D=b("ScrollingFrame",{Name="Sidebar",BackgroundTransparency=1,Position=c(f.SidebarInset-f.SidebarPad,C),CanvasSize=d(),ScrollBarThickness=0,ScrollingDirection=Enum.ScrollingDirection.Y,ZIndex=5},s)
local E=ao(0,f.SidebarPad)
b("UIPadding",{PaddingTop=E,PaddingBottom=E,PaddingLeft=E,PaddingRight=E},D)
local F=g(b("Frame",{Name="SidePlate",Position=c(8,8),Size=d(0,f.SidebarWidth-8,1,-16),ZIndex=1},s),{BackgroundColor3=co"Sidebar",BackgroundTransparency=function()
return a.Painted.Sidebar and.2 or 1-aa.CardFill*.84 end})
ap.Corner(F,10,"CardCorner",12)
g(b("UIGradient",{},F),a2("Sidebar",90))
local G=b("Frame",{Name="Content",BackgroundTransparency=1,Position=c(f.SidebarWidth,0),Size=d(1,-f.SidebarWidth,1,-f.FooterHeight),ClipsDescendants=true,ZIndex=5},s)
local H=b("Frame",{Name="DragLayer",BackgroundTransparency=1,Size=ag(1,1),ZIndex=100},q)
k.Sidebar,k.Content,k.DragLayer=D,G,H
local I=g(as(s,{Name="Footer",Text=i.Footer,FontFace=aw,TextSize=11,AnchorPoint=ad(0,1),Visible=not m,ZIndex=15}),{TextColor3="TextMuted"})
local function J()
if m then
return end
local K=f.SidebarWidth-f.SidebarInset*2-12
local L=aB(I.Text,11,Enum.Font.GothamMedium)<=K
I.TextXAlignment=L and aq.Left or aq.Center
I.Position=L and d(0,f.SidebarInset+6,1,-14)or d(0,f.SidebarWidth,1,0)
I.Size=L and c(K,18)or d(1,-f.SidebarWidth-30,0,f.FooterHeight)
G.Size=d(1,-f.SidebarWidth,1,L and-15 or-f.FooterHeight)
D.Size=d(0,f.SidebarWidth-8,1,-C-(L and I.Text~=""and f.FooterHeight+6 or 8))end
J()
local K=b("TextButton",{Name="ResizeGrip",BackgroundTransparency=1,AnchorPoint=ad(1,1),Position=d(1,-2,1,-2),Size=c(f.ResizeGrip,f.ResizeGrip),Visible=not m and i.Resizable~=false,ZIndex=25},s)
local L={}
for M,N in ab{{center=ad(9.5,9.5),size=ad(9,1.5),rotation=45},{center=ad(10.75,13),size=ad(5,1.5),rotation=0},{center=ad(13,10.75),size=ad(1.5,5),rotation=0}}do
aj(L,g(b("Frame",{AnchorPoint=ad(.5,.5),Position=c(N.center.X,N.center.Y),Size=c(N.size.X,N.size.Y),Rotation=N.rotation,BackgroundTransparency=.35,ZIndex=26},K),{BackgroundColor3="Glyph"}))end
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
if not aN(P)or k.Customizing then
return end
M=true
O(true)
local Q,R,S,T=P.Position,q.Position,q.Size.X.Offset,q.Size.Y.Offset
aS(P,function(U)
local V=r.Scale
local W=a_()
local X=U-Q
local Y=af(S+X.X/V,f.MinWindow.X,ae(f.MinWindow.X,W.X*f.ViewportFill/V))
local Z=af(T+X.Y/V,f.MinWindow.Y,ae(f.MinWindow.Y,W.Y*f.ViewportFill/V))
q.Size=c(Y,Z)
q.Position=k.KeepInReach(d(R.X.Scale,R.X.Offset+(Y-S)*V/2,R.Y.Scale,R.Y.Offset+(Z-T)*V/2),V)end,function()
M,N=false,r.Scale
O(false)end)end)
local function P(Q)
local R,S=a_(),q.Size
return(f.HeaderReserve+f.Grip-S.X.Offset)*Q,R.X-(f.SidebarInset+8+f.Grip)*Q,m and 6 or af(R.Y-S.Y.Offset*Q,0,cn()),R.Y-(v.Position.Y.Offset+30)*Q end
local function Q(R,S)
local T=a_()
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
local V=ak(self.x-U.X.Offset)+ak(self.y-U.Y.Offset)>.4 or ak(self.vx)+ak(self.vy)>6
self.seen=V and d(U.X.Scale,ah(self.x+.5),U.Y.Scale,ah(self.y+.5))or U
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
local cG=k.KeepInReach(q.Position+c(X.X*.08,X.Y*.08),r.Scale)
cG=d(cG.X.Scale,ah(cG.X.Offset+.5),cG.Y.Scale,ah(cG.Y.Offset+.5))
U,k.RestAt=cG,cG
S(cG,X,av.Glide)end
local W
local function X(Y,Z,_)
W=Y
aS(Y,function(cG)
if W==Y then
Z(cG)end end,function(cG)
if W==Y then
_(cG)end end)end
function k:BindDrag(Y)
Y.InputBegan:Connect(function(Z)
if not aN(Z)or k.Customizing or e.CantDragForced then
return end
if k.GoingHome then
k.GoingHome:Cancel()end
if k.Shape=="up"then
return k.PullSheet(Z)end
R.seen=nil
local _,cG=Z.Position,q.Position
local cH,cI=Q(cG,r.Scale)
local cJ,cK,cL,cM=P(r.Scale)
cL,cM=ai(cL,cI)-cI,ae(cM,cI)-cI
local cN=false
X(Z,function(cO)
local cP=cO-_
cN=cN or cP.Magnitude>2
local cQ=af(cP.Y,cL,cM)
cQ+=math.sign(cP.Y-cQ)*T(ak(cP.Y-cQ),24)
q.Position=cG+c(cP.X,cQ)end,function(cO)
if cN then
V(cG,cO)end end)end)end
v.Active=true
k:BindDrag(v)
local Y,Z=1,nil
function k.PullSheet(_)
R.seen=nil
local cG=k.RestAt or q.Position
local cH,cI=_.Position.Y-q.Position.Y.Offset+cG.Y.Offset,0
X(_,function(cJ)
cI=cJ.Y-cH
q.Position=cG+c(0,cI>0 and cI or-T(-cI,10))end,function(cJ)
if cJ.Y>-200 and(cI>90 or cI>12 and cJ.Y>700)then
k.AfterPour=function()
q.Position=cG end
e:Toggle(false)elseif cI~=0 then
S(cG,cJ,av.Move)end end)end
function k.Arrange()
if not m then
return end
W,k.AfterPour=nil,nil
local _=a_()
local cG=_.Y>_.X
local cH=cG and"up"or"side"
if k.Shape~=cH then
k:ClosePopup()end
k.Shape=cH
if cG then
Y=af((_.X-12)/322,1,1.25)
local cI=ai(_.Y*.72,640)
q.Size=c(ah((_.X-12)/Y),ah(cI/Y))
q.Position=d(.5,0,1,-ah(cI/2)-4)else
Y=af((_.X-16)/636,1,1.25)
local cI,cJ=ai(_.X-16,820),_.Y-12
q.Size=c(ah(cI/Y),ah(cJ/Y))
q.Position=k.KeepInReach(U or ag(.5,.5),k:FitScale())end
k.RestAt=q.Position
r.Scale=k:FitScale()
v.Visible=not cG
local cI=0
if cG then
local cJ=60
D.Position,D.Size=d(0,6,1,-cJ-8),d(1,-12,0,cJ+4)
D.ScrollingDirection=Enum.ScrollingDirection.X
F.Position,F.Size=d(0,6,1,-cJ-6),d(1,-12,0,cJ)
G.Position,G.Size=c(0,8),d(1,0,1,-cJ-18)
if not Z then
Z=g(b("Frame",{Name="Grabber",AnchorPoint=ad(.5,0),Position=d(.5,0,0,6),Size=c(34,4),BackgroundTransparency=.5,ZIndex=22},s),{BackgroundColor3="Rim"})
an(Z,2)end else
local cJ=bt.TopbarInset
local cK,cL=(_.X-q.Size.X.Offset*Y)/2,6
local cM=if cJ.Min.X>cK+20 then ae(0,(cJ.Max.Y-cL)/Y-8)else 0
local cN=f.BrandHeight+2+cM
v.Position=c(f.SidebarInset+6,12+cM)
D.Position,D.Size=c(8,cN-f.SidebarPad),d(0,f.SidebarWidth-8,1,-cN-8+f.SidebarPad)
D.ScrollingDirection=Enum.ScrollingDirection.Y
F.Position,F.Size=c(8,8),d(0,f.SidebarWidth-8,1,-16)
G.Position,G.Size=c(f.SidebarWidth,0),d(1,-f.SidebarWidth,1,0)
cI=ae(0,math.ceil((cJ.Min.X-cK)/Y)-f.SidebarWidth-f.PagePadding)end
k.TitleIndent=cI
if Z then
Z.Visible=cG end
for cJ,cK in ab{k.MinimizeButton,k.CustomizeButton,k.SearchButton or nil}do
cK.Position=d(1,cK.Position.X.Offset,0,cG and 14 or 6)end
k.HeaderKey.Position=d(1,-10,0,cG and 17 or 9)
if k.ArrangeTabs then
k.ArrangeTabs()end
k.AskAgain()end
local _=g(b("Frame",{Name="HeaderKey",AnchorPoint=ad(1,0),Position=d(1,-f.PagePadding,0,15),Size=c(f.HeaderButtons*f.HeaderButton,30),BackgroundTransparency=.88,ZIndex=19},s),{BackgroundColor3="LensTint"})
an(_,10)
g(b("UIStroke",{Transparency=.7},_),{Color="Rim"})
for cG=1,f.HeaderButtons-1 do
g(b("Frame",{Name="Split",Position=d(cG/f.HeaderButtons,0,0,8),Size=d(0,1,1,-16),BackgroundTransparency=.8,ZIndex=20},_),{BackgroundColor3="Rim"})end
k.HeaderKey=_
local cG=ca(s,"Minimize",0)
local cH=g(b("Frame",{Name="Bar",AnchorPoint=ad(.5,.5),Position=ag(.5,.5),Size=c(11,2),ZIndex=21},cG),{BackgroundColor3="TextPrimary"})
an(cH,1)
cG.MouseEnter:Connect(function()
ac(cH,h.Hover,{Size=c(13,2)})end)
cG.MouseLeave:Connect(function()
ac(cH,h.Leave,{Size=c(11,2)})end)
cG.MouseButton1Click:Connect(function()
e:Toggle(false)end)
local cI=ca(s,"Customize",1)
a.CustomizeSign(cI,21)
cI.MouseButton1Click:Connect(function()
e:OpenCustomize()end)
local cJ=not i.DisableSearch and ca(s,"Search",2)
local cK=cJ and aD(cJ,"search",nil,15,21)
if cK then
cK.Position=ag(.5,.5)
g(cK,{ImageColor3="TextPrimary"})end
k.MinimizeButton,k.CustomizeButton,k.SearchButton=cG,cI,cJ
if i.UnlockMouseWhileOpen then
cG.Modal=true end
function k:OnThemeChanged()end
self.Tabs,self.Dialogues={},{}
local cL=getmetatable(self).__index
setmetatable(self,{__index=function(cM,cN)
if cN~="KeybindFrame"and cN~="KeybindMenu"and cN~="KeybindContainer"or cM.Unloaded then
return cL(cM,cN)end
aR.KeybindFrame(p)
return rawget(cM,cN)end})
function k:FitScale()
if m then
return Y*ai(1,e.DPIScale)end
local cM=a_()
local cN=q.Size
return ai(N or e.DPIScale,ae(.4,ai(cM.X*f.ViewportFill/cN.X.Offset,cM.Y*f.ViewportFill/cN.Y.Offset)))end
function j:_rescale()
N=nil
k.Arrange()
if k.Customizing then
return k.Customizing.Place(true)end
local cM=k:FitScale()
local cN=if m then k.RestAt else k.KeepInReach(k.CustomizeHome or q.Position,cM)
ac(r,h.Now,{Scale=cM})
ac(q,h.Now,{Position=cN})
r.Scale,q.Position=cM,cN end
ax.Start()
aR.Tabs(k)
aR.Pill(k)
if cJ then
aR.Search(k,cJ)end
aR.Dialog(k)
k.Pods={}
k.OpenAttachments=function()end
k.PinControl=function()end
aR.Customize(k)
k.OpenCursors=function()end
bI,bJ=nil,nil
bK(p)
j:_rescale()
local function cM()
bI,bJ=nil,nil
j:_rescale()
k.OnViewportChanged()end
local cN=bR.CurrentCamera
if cN then
e:GiveSignal(cN:GetPropertyChangedSignal"ViewportSize":Connect(cM))end
e:GiveSignal(p:GetPropertyChangedSignal"AbsoluteSize":Connect(cM))
if m then
e:GiveSignal(bt:GetPropertyChangedSignal"TopbarInset":Connect(cM))end
e:GiveSignal(aL.InputBegan:Connect(function(cO)
if not e.PlayerActed and q.Visible and aN(cO)then
local cP,cQ,cR=cO.Position,q.AbsolutePosition,q.AbsoluteSize
e.PlayerActed=cP.X>=cQ.X and cP.Y>=cQ.Y and cP.X<=cQ.X+cR.X and cP.Y<=cQ.Y+cR.Y end
if aL:GetFocusedTextBox()then
return end
if cO.KeyCode==Enum.KeyCode.F and k.OpenSearch and not k.Listening and aL:IsKeyDown(Enum.KeyCode.LeftControl)then
k:OpenSearch()end
local cP=cC(e.ToggleKeybind)
if cP and cO.KeyCode==cP and not k.Listening then
e:Toggle()end end))
local cO
function j:SetCornerRadius(cP)
e.CornerRadius=cP
t.Corner.CornerRadius=ao(0,cP)
t.Specular.Size=d(1,-cP*4,0,1)
t.Edge.SliceScale=ae(cP,1)/f.SliceBaseRadius
u.CornerRadius=ao(0,cP)
if cO then
cO.UICorner.CornerRadius=u.CornerRadius end
if k.Customizing then
k.Customizing.Corner(cP)end end
local function cP()
A.Text=k.Slim and(y and""or a.Initial(x))or x end
function j:SetFooter(cQ)
I.Text=cQ
J()end
local function cQ()
A.Text=k.Slim and(y and""or a.Initial(x))or x end
function j:SetTitle(cR)
x=cR
cQ()
k.RetitlePill(cR)end
j.ChangeTitle=j.SetTitle
function j:Toggle(cR)
e:Toggle(cR)end
local cR=f.SidebarWidth
function j:GetSidebarWidth()
return f.SidebarWidth end
function j:IsSidebarCompacted()
return k.Slim==true end
function j:SetCompact(cS)
j:SetSidebarWidth(cS and 0 or cR)end
function j:SetSidebarWidth(cS)
if m then
return end
local cT=cS<104
if cT then
cS=56 else
cS=ah(af(cS,148,ae(148,q.Size.X.Offset-392)))
cR=cS end
f.SidebarWidth=cS
v.Size=c(cS-f.SidebarInset*2,f.BrandHeight-14)
F.Size,G.Position=d(0,cS-8,1,-16),c(cS,0)
J()
k.Slim,k.Flat=cT,cT
cQ()
A.Position=d(0,cT and 8 or z,.5,w and not cT and-9 or 0)
if y then
y.Position=d(0,cT and 14 or 12,.5,0)end
if B then
B.Visible=not cT end
k.SlimTabs()end
function j:SetBackgroundImage(cS)
if not cO then
cO=b("ImageLabel",{Name="Picture",BackgroundTransparency=1,Size=ag(1,1),ScaleType=Enum.ScaleType.Crop,ImageTransparency=.7,ZIndex=1},s)
an(cO,e.CornerRadius)end
cO.Image=bV(cS)or""end
if(i.BackgroundImage or"")~=""then
j:SetBackgroundImage(i.BackgroundImage)end
function j:SetAnimations()end
function j:SetSnapping()end
function j:SetAlwaysOnTop(cS)
j.AlwaysOnTop=cS
p.DisplayOrder=cS and 1000 or 100 end
j._W=k
j.Holder=q
j.Main,j.MainFrame=s,q
function j:ShowSetup(cS)
if cS then
cS()else
e:Toggle(true)end end
if i.Compact or i.SidebarCompacted then
j:SetCompact(true)end
if i.Font then
e[al(i.Font)=="string"and"SetFontFamily"or"SetFont"](e,i.Font)end
if i.AutoShow then
e:Toggle(true)end
return j end
function aR.Tabs(i)
local j,k,l,m,n=i.Window,i.Sidebar,i.Content,i.DragLayer,i.Scale
local o=f.SidebarPad
local p
local q={}
local function r()
local s={}
for t,u in ab(q)do
if u.Visible then
aj(s,u)end end
return s end
local function s(t,u,v)
aE(t,u)
u.Rank=v
local w=#t+1
for x=#t,1,-1 do
if t[x].Rank>v then
w=x end end
aj(t,w,u)end
local function t()
return 1-(1-b9())*.6 end
local u=b("Frame",{Name="Indicator",BackgroundTransparency=1,Size=d(1,0,0,f.TabHeight),Visible=false,ZIndex=6},k)
local v=a8(u,f.TabRadius,6,true)
bC(v,7,28,28).Position=d(0,f.RailX,.5,0)
local w=a.Grain(v,7,78,30,424,aU(0,1,.3,.9,1,.3),{ImageColor3="Accent",ImageTransparency=function()
return a.Faint(.25)end})
if w then
w.AnchorPoint=ad(1,.5)
w.Position=d(1,i.Phone and-6 or-30,.5,0)end
local x=bD(u,v,bT.TabLens)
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
local D=b("Frame",{Name="DropSlot",BackgroundTransparency=1,Size=d(1,0,0,f.TabHeight),ZIndex=5},k)
z=g(b("Frame",{AnchorPoint=ad(.5,.5),Position=ag(.5,.5),Size=ag(1,1),BackgroundTransparency=1,ZIndex=5},D),{BackgroundColor3="LensTint"})
an(z,f.TabRadius)
A=g(b("UIStroke",{Transparency=1},z),{Color="Rim"})
B=bD(D,z,bT.Slot)
B:SetTarget(function()
return p and p.tab.SlotY or 0 end)end
local function D(E)
if not E.Open or#E.Sections==0 then
return 0 end
return f.DrawerPadTop+#E.Sections*f.SubHeight+f.DrawerPadBottom end
local function E(F)
return f.DrawerPadTop+(F-1)*f.SubHeight+(f.SubHeight-f.BeadHeight)/2 end
local function F(G)
local H={Whole=true,at=0,speed=0,to=0,drawer=0,pace=0,drawerTo=0}
function H:Step(I)
if p and p.tab==G then
return false end
self.at,self.speed=am.Solve(self.at,self.speed,self.to,av.Move,1,I)
self.drawer,self.pace=am.Solve(self.drawer,self.pace,self.drawerTo,av.Move,1,I)
if ak(self.at-self.to)+ak(self.drawer-self.drawerTo)>.3 or ak(self.speed)+ak(self.pace)>6 then
return true end
self.at,self.speed,self.drawer,self.pace=self.to,0,self.drawerTo,0
return false end
local I=aK()
function H:Render()
if p and p.tab==G then
return end
local J=ah(self.at+.5)
if i.Shape=="up"then
return I(G.Entry,"Position",c(J,0))end
I(G.Entry,"Position",d(.5,0,0,J))
local K=ah(self.drawer+.5)
I(G.Drawer,"Size",d(1,0,0,K))
I(G.Entry,"Size",d(1,0,0,f.TabHeight+K))end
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
I=ah(N<=5 and M/ae(1,N)or ae(56,M/5.5))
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
H=bC(k,5,44,27)end
H.Visible=true
local P={Position=c(ah((O-.5)*I),19)}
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
N+=f.TabHeight+R+f.TabGap end
local O=ae(0,N-f.TabGap)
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
P(M.Mark,M.MarkColor,O and aM()or aa.Glyph)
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
R.Position=c(f.LabelX+8,0)
au(.06+P*.035,function()
if N.EffectToken~=O then
return end
ac(R,h.Enter,{TextTransparency=0,Position=c(f.LabelX,0)})end)end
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
ac(Q.Label,h.Exit,{TextTransparency=1,Position=c(f.LabelX,0)})end end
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
aj(V,{Tab=Q,At=-W})end
O.new,O.way,O.at=R,S,O.at+W
O.lag,O.lagSpeed=X and 0 or 1,0
O:Render()
am.Wake(O)end
function O:Step(Q)
self.at,self.speed=am.Solve(self.at,self.speed,0,av.Move,1,Q)
self.lag,self.lagSpeed=am.Solve(self.lag,self.lagSpeed,0,av.Glide,1,Q)
if ak(self.at)>.4 or self.lag>.01 or ak(self.speed)>8 then
return true end
self.at,self.speed,self.lag,self.lagSpeed=0,0,0,0
return false end
function O:Place(Q,R,S,T)
Q.Page.Position=self.flat and c(R,0)or c(0,R)
if self.flat or i.Phone or not Q.Left or not S then
return end
Q.Left.Position,Q.Right.Position=c(0,S),d(.5,f.ColumnGap/2,0,T)end
function O:Render()
if not self.new then
return end
local Q,R=ah(self.at+.5),self.way*self.lag
self:Place(self.new,Q,ah(R*14+.5),ah(R*40+.5))
for S=#self.strip,1,-1 do
local T=self.strip[S]
if ak(Q+T.At)>=self.full-1 or self.at==0 then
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
local _=if i.Shape=="up"then I else f.TabHeight+f.TabGap+D(Z)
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
if ak(_.X-self.x)+ak(_.Y-self.y)>.4 or ak(self.vx)+ak(self.vy)>8 then
return true end
X.releasing()
return false end
self.x,self.y=X.start.X+X.dx,X.start.Y+X.dy
local _=k.Position
local cG=Z and i.Holder.Size.X.Offset+k.Size.X.Offset or i.Holder.Size.Y.Offset+k.Size.Y.Offset
cG-=o*2
local cH=(Z and self.x-_.X.Offset or self.y-_.Y.Offset)-o
local cI,cJ=Z and I or f.TabHeight,ae(0,(G or 0)-cG)
local cK=if cH<16 then cH-16 elseif cH+cI>cG-16 then cH+cI-cG+16 else 0
local cL=R()
local cM=af(cL+af(cK*12,-520,520)*W,0,cJ)
local cN=cK~=0 and ak(cM-cL)>.01
if cN then
k.CanvasPosition=(Z and ad(cM,0)or ad(0,cM))*n.Scale end
local cO=Z and ak(X.dy)>90 or not Z and self.x-_.X.Offset>144
local cP=table.clone(X.first)
aE(cP,Y)
local cQ=cO and X.slot0 or U(cH+cM,cP)
if cQ~=X.slot then
X.slot=cQ
aj(cP,cQ,Y)
X.order=cP
K(true,cP)
at"Tick"end
return cN end
function V:Render()
if not p then
return end
p.tab.Entry.Position=c(ah(self.x+p.width/2+.5),ah(self.y+.5))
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
for _,cG in ab(X.Sections)do
cG.Label.TextTransparency=1 end end
local _=S(Y and X.Entry.Position.X.Offset or X.Entry.Position.Y.Offset)
local cG=Y and I or k.Size.X.Offset-o*2
p={tab=X,width=cG,wasOpen=Z,start=_,dx=0,dy=0,first=table.clone(j.Tabs),order=j.Tabs,began=os.clock()}
p.slot0=table.find(j.Tabs,X)
p.slot=p.slot0
V.x,V.y,V.vx,V.vy=_.X,_.Y,0,0
X.Entry.Parent,X.Entry.AnchorPoint=m,ad(.5,0)
X.Entry.Size=c(cG,Y and k.Size.Y.Offset-o*2 or f.TabHeight)
X.Drawer.Size=d(1,0,0,0)
X.Entry.Position=c(_.X+cG/2,_.Y)
X.EntryScale=X.EntryScale or b("UIScale",{Scale=1},X.Entry)
X.LiftShadow=X.LiftShadow or by(X.Entry,14,1,8)
ac(X.EntryScale,h.Enter,{Scale=f.LiftScale})
ac(X.LiftShadow,h.Enter,{ImageTransparency=.35})
X.LiftRim=X.LiftRim or g(b("UIStroke",{ApplyStrokeMode=Enum.ApplyStrokeMode.Border,Transparency=1},X.Button),{Color="Rim"})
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
local cG=p
if not cG then
return end
local cH=cG.tab
if _ then
cG.order=cG.first
K(true,cG.order)end
local function cI()
if p~=cG then
return end
p=nil
local cJ=false
for cK,cL in ab(cG.order)do
cJ=cJ or j.Tabs[cK]~=cL end
j.Tabs=cG.order
local cK=0
for cL,cM in ab(q)do
if cM.Visible then
cK+=1
q[cL]=cG.order[cK]end end
cH.Entry.Parent,cH.Entry.AnchorPoint=k,i.Shape=="up"and Vector2.zero or ad(.5,0)
cH.Mover:Fresh()
cH.Mover:Go(cH.SlotY,0)
cH.Mover:Render()
ac(cH.EntryScale,h.Move,{Scale=1})
ac(cH.LiftShadow,h.Move,{ImageTransparency=1})
ac(cH.Button,h.Move,{BackgroundTransparency=1})
au(h.Move.Time,function()
if not(p and p.tab==cH)then
cH.Button.BackgroundColor3=aa.LensTint end end)
ac(cH.LiftRim,h.Move,{Transparency=1})
T(false)
k.ScrollingEnabled=true
if cG.wasOpen and j.ActiveTab==cH and#cH.Sections>0 then
M(cH)end
K(not Y)
for cL,cM in ab(j.Tabs)do
L(cM)end
if not cJ then
return end
local cL=j:GetTabOrder()
if j.OnTabOrderChanged then
return task.spawn(j.OnTabOrderChanged,cL)end
aG.TabOrder[i.Info.Title]=cL
bp()end
if Y then
return cI()end
if cG.releasing then
return end
cG.releasing=cI
Z=Z/n.Scale
V.vx,V.vy=af(Z.X,-900,900),af(Z.Y,-900,900)
at"Drop"
am.Wake(V)end
i.EndTabDrag=function()
X(true)end
local Y=false
local function Z()
local _=aG.TabOrder[i.Info.Title]
if Y or al(_)~="table"then
return end
Y=true
task.defer(function()
Y=false
if not e.Unloaded and not j.OnTabOrderChanged and not j.Ordered then
j:_order(_)end end)end
local function _(cG,cH,cI,cJ)
if al(cG)=="table"then
return cG end
return{Name=cG,Icon=cH,Description=cI,Order=cJ}end
local function cG(cH)
cH.Own.Scope.hidden=true
if cH.ActiveSubTab then
cH.ActiveSubTab.Own.Scope.hidden=true end end
local function cH()
task.defer(function()
local cI=j.Tabs[1]
if cI and not j.ActiveTab and not e.Unloaded then
cI:Show()end end)end
local function cI()
j.Tabs=r()
i.RefillPill()
y()
K(true)end
local function cJ(cK,cL)
local cM,cN,cO=cK.Own,nil,nil
cM:Mount(function()
local cP=b("Frame",{Name="Columns",BackgroundTransparency=1,Size=d(1,0,0,0),AutomaticSize=az.Y,LayoutOrder=2},not cK.ParentTab and cK.Frame or nil)
local function cQ(cR)
local cS=b("Frame",{Name=cR,BackgroundTransparency=1,AutomaticSize=az.Y},cP)
b("UIListLayout",{Padding=ao(0,f.ColumnGap),SortOrder=Enum.SortOrder.LayoutOrder},cS)
return cS end
cN,cO=cQ"Left",cQ"Right"
cK.Columns,cK.Left,cK.Right,cK.Sides=cP,cN,cO,{cN,cO}
i.ArrangeColumns(cK)end)
cK.Groupboxes={}
local function cP(cQ)
local cR=cQ==2 or al(cQ)=="string"and cQ:lower()=="right"
return function()
return cR and cO or cN end end
local function cQ(cR,cS,cT,cU,cV,cW)
return{Side=cR,Name=cS,IconName=cT,Visible=cU,Collapsed=cV,DisableCollapsing=cW}end
function cK:AddGroupbox(cR)
local cS=cw(i,cM,cP(cR.Side),cK:NextOrder(),cR,cK.Groupboxes)
cL(cS.Name,cS)
return cS end
function cK:AddLeftGroupbox(...)
return cK:AddGroupbox(cQ(1,...))end
function cK:AddRightGroupbox(...)
return cK:AddGroupbox(cQ(2,...))end
function cK:AddTabbox(cR)
cR=cR or{}
local cS=b_(i,cM,cP(cR.Side),cK:NextOrder(),cR)
local cT=cL(cR.Name or"Tabbox",cS)
if cR.Name then
return cS end
local cU,cV=cS.AddTab,cS.Relist
local function cW()
local cX={}
for cY,cZ in ab(cS.Tabs)do
if cZ.Visible then
aj(cX,cZ.Name)end end
cT.Title=table.concat(cX," / ")
if cT.Label then
cT.Label.Text=cT.Title end end
function cS.Relist()
cW()
cV()end
function cS:AddTab(...)
local cX,cY=cU(cS,...)
cW()
return cX,cY end
return cS end
function cK:AddLeftTabbox(cR)
return cK:AddTabbox{Side=1,Name=cR}end
function cK:AddRightTabbox(cR)
return cK:AddTabbox{Side=2,Name=cR}end
local cR,cS
local function cT(cU)
local function cV()
return if cR.IsNormal then bm()else aa.Warning end
if not cS then
if cU.Visible==false then
return end
local cW=b("Frame",{Name="WarningBox",Size=d(1,0,0,0),AutomaticSize=az.Y,LayoutOrder=1,Visible=false},cK.Frame)
g(bB(cW,f.CardRadius),{Color=cV,Transparency=function()
return.6 end})
local cX=b("Frame",{BackgroundTransparency=1,Size=d(1,0,0,0),AutomaticSize=az.Y},cW)
b("UIPadding",{PaddingTop=ao(0,11),PaddingBottom=ao(0,12),PaddingLeft=ao(0,52),PaddingRight=ao(0,14)},cX)
aX(cX,2)
local cY=g(b("Frame",{Name="Tile",BackgroundTransparency=.8,Position=c(12,12),Size=c(28,28),ZIndex=3},cW),{BackgroundColor3=cV})
an(cY,8)
cS={Box=cW,Tile=cY}
cS.Title=g(as(cX,{TextSize=14,Size=d(1,0,0,18),LayoutOrder=1}),{TextColor3="TextPrimary"})
cS.Text=g(as(cX,{FontFace=aw,TextSize=13,RichText=true,TextWrapped=true,TextTruncate=aH.None,TextYAlignment=Enum.TextYAlignment.Top,Size=d(1,0,0,0),AutomaticSize=az.Y,LayoutOrder=2}),{TextColor3="TextSecondary"})end
local cW=if cU.IsNormal then"info"else"triangle-alert"
if cS.Name~=cW then
cS.Name=cW
if cS.Sign then
cS.Sign:Destroy()end
cS.Sign=aD(cS.Tile,cW,nil,17,4)
if cS.Sign then
cS.Sign.Position=ag(.5,.5)
g(cS.Sign,{ImageColor3=cV})else
cS.Sign=g(as(cS.Tile,{Text=cU.IsNormal and"i"or"!",TextSize=15,TextXAlignment=aq.Center,Size=ag(1,1),ZIndex=4}),{TextColor3=cV})end
cS.Tile.BackgroundColor3=cV()
cS.Box:FindFirstChildOfClass"UIStroke".Color=cV()end
cS.Box.Visible=cU.Visible~=false
cS.Title.Text=cU.Title or"Notice"
cS.Text.Text=cU.Text or""end
function cK:UpdateWarningBox(cU)
local cV=cR~=nil
cR=aV(cR or{},cU)
cR.Visible=(cU or{}).Visible
if cM.Built then
cT(cR)elseif not cV then
cM:Mount(function()
cT(cR)end)end end
function cK:SelectSection(cU)
for cV,cW in ab(cK.Sections)do
if cW.Name==cU then
cM:Build()
return cK:_select(cW)end end end end
local function cK(cL,...)
local cM=_(...)
local cN,cO,cP=tostring(cM.Name or"Tab"),cM.Icon,cM.Description
i.EndTabDrag()
local cQ=bF(i)
cQ.Name=cN
local cR=ba(i,cQ)
cQ.Owner,cR.Own=cR,cQ
cR.Name,cR.Description=cN,cP
cR.Sections,cR.Open,cR.EffectToken,cR.SlotY={},false,0,0
local cS=not cL and cM.SubTabs==true
local function cT()
return j.ActiveTab==cR end
local cU=b("Frame",{Name="Tab_"..cN,AnchorPoint=ad(.5,0),BackgroundTransparency=1,Size=d(1,0,0,f.TabHeight),ZIndex=10},k)
local cV=g(b("TextButton",{Name="Button",BackgroundTransparency=1,Size=d(1,0,0,f.TabHeight),ZIndex=10},cU),{BackgroundColor3="LensTint"})
an(cV,f.TabRadius)
local function cW()
return cT()and aM()or aa.Glyph end
cR.IconImage=aD(cV,cO,cN,f.IconSize+2,11)
if cR.IconImage then
cR.IconImage.Position=d(0,f.RailX,.5,0)
g(cR.IconImage,{ImageColor3=cW})
cR.Mark,cR.MarkColor=cR.IconImage,"ImageColor3"else
cR.MarkTile=g(b("Frame",{Name="Icon",AnchorPoint=ad(.5,.5),Position=d(0,f.RailX,.5,0),Size=c(22,22),ZIndex=11},cV),{BackgroundColor3="LensTint",BackgroundTransparency=function()
return cT()and 1 or.9 end})
an(cR.MarkTile,7)
cR.Mark,cR.MarkColor=g(as(cR.MarkTile,{Text=a.Initial(cN),TextSize=12,TextXAlignment=aq.Center,TextTruncate=aH.None,Size=ag(1,1),ZIndex=12},true),{TextColor3=cW}),"TextColor3"end
cR.Label=g(as(cV,{Name="Label",Text=cN,TextSize=14,Position=c(f.LabelX,0),Size=d(1,-(f.LabelX+28),1,0),ZIndex=11}),{TextColor3=function()
return cT()and aa.TextPrimary or aa.TextSecondary end,FontFace=function()
return cT()and aA.Bold or aA.Medium end})
cR.Fold,cR.Chevron,cR.ChevronParts,cR.ChevronColor=bZ(cV,11,function()
return cT()and aa.TextSecondary or aa.TextMuted end)
cR.Chevron.Visible=false
local cX=b("Frame",{Name="Drawer",BackgroundTransparency=1,ClipsDescendants=true,Position=c(0,f.TabHeight),Size=d(1,0,0,0),ZIndex=10},cU)
cR.Entry,cR.Button,cR.Drawer=cU,cV,cX
local cY,cZ
local c_,c0=0,nil
function cR:_info(c1,c2)
cQ:Build()
if not c1 then
local c3=cR.ActiveSubTab
c1,c2=cR.Name,c3 and c3.Description or cR.Description end
local c3=cR.PageTitle
local c4=c2 and c2~=""
c3.Text=c1
if i.Phone then
return i.PlaceTitle(cR)end
c3.Position=c(f.PagePadding+4,c4 and 9 or 0)
c3.Size=d(1,-(f.PagePadding+f.HeaderReserve),0,c4 and 24 or f.PageHeaderHeight)
if c4 and not c0 then
c0=g(as(c3.Parent,{FontFace=aw,TextSize=12,Position=c(f.PagePadding+4,33),Size=d(1,-(f.PagePadding+f.HeaderReserve),0,16),ZIndex=6}),{TextColor3="TextMuted"})end
if c0 then
c0.Text=c4 and c2 or""end end
cQ:Mount(function()
cY=b("Frame",{Name="Page_"..cN,BackgroundTransparency=1,Size=ag(1,1),Visible=j.ActiveTab==cR,ZIndex=5})
local c1=b("Frame",{Name="Header",BackgroundTransparency=1,Active=true,Size=d(1,0,0,f.PageHeaderHeight),ZIndex=5},cY)
i:BindDrag(c1)
cR.PageTitle=g(as(c1,{Name="Title",TextSize=20,ZIndex=6}),{TextColor3="TextPrimary"})
cR:_info()
cR.Page=cY
if cL=="Custom"then
cR.Container=b("Frame",{BackgroundTransparency=1,Position=c(0,f.PageHeaderHeight),Size=d(1,0,1,-f.PageHeaderHeight),ZIndex=5},cY)
return end
cZ=b("ScrollingFrame",{Name="Scroller",BackgroundTransparency=1,Position=c(0,f.PageHeaderHeight),Size=d(1,-4,1,-f.PageHeaderHeight),CanvasSize=d(),AutomaticCanvasSize=az.Y,ScrollBarThickness=3,ScrollBarImageTransparency=.6,ScrollingDirection=Enum.ScrollingDirection.Y,ZIndex=5},cY)
g(cZ,{ScrollBarImageColor3="Glyph"})
b("UIPadding",{PaddingTop=ao(0,2),PaddingBottom=ao(0,i.Phone and f.PagePadding or 2),PaddingLeft=ao(0,f.PagePadding),PaddingRight=ao(0,f.PagePadding-4)},cZ)
b("UIListLayout",{Padding=ao(0,f.ColumnGap),SortOrder=Enum.SortOrder.LayoutOrder},cZ)
cR.Scroller,cR.Frame,cR.Container=cZ,cZ,cY
if cL then
local c2=ay.NewCard(cZ,"KeyCard",2)
cR.Frame,cR.Container=c2,c2 end
if cL or cS then
return end
cZ:GetPropertyChangedSignal"CanvasPosition":Connect(function()
if os.clock()<c_ or#cR.Sections==0 then
return end
local c2,c3=cZ.AbsolutePosition.Y,n.Scale
local c4=cR.Sections[1]
local c5=c4.Box.Card.AbsolutePosition.Y
for c6,c7 in ab(cR.Sections)do
local c8=if c7==cR.Sections[1]then c5 else c7.Box.Card.AbsolutePosition.Y
if(c8-c2)/c3<=48 and c8>=c5 then
c4,c5=c7,c8 end end
Q(cR,c4,false)end)end)
cQ.Attach=function()
cY.Parent=l end
local function c1(c2)
ac(cZ,h.Move,{CanvasPosition=ad(0,af(cZ.CanvasPosition.Y+c2,0,ae(0,cZ.AbsoluteCanvasSize.Y-cZ.AbsoluteSize.Y)))})end
local function c2(c3)
c_=os.clock()+h.Move.Time+.05
c1(c3.Box.Card.AbsolutePosition.Y-cZ.AbsolutePosition.Y-2*n.Scale)end
function cR:_reveal(c3,c4)
if not c3 or not cZ then
return end
local c5,c6=c3.AbsolutePosition.Y-cZ.AbsolutePosition.Y,cZ.AbsoluteSize.Y
if c5<0 or c5+c3.AbsoluteSize.Y>c6 then
c1(c5-c6*.3)end
if not c4 then
return end
local c7=b("Frame",{Name="Mark",BackgroundTransparency=1,Position=c(-6,-3),Size=d(1,12,1,6),ZIndex=9},c3)
an(c7,8)
local c8=g(b("UIStroke",{Thickness=1.5,Transparency=1},c7),{Color="Accent"})
ac(c8,h.Enter,{Transparency=.1})
au(1.2,function()
ac(c8,h.Move,{Transparency=1})end)
au(1.2+h.Move.Time,function()
c7:Destroy()end)end
function cR:Show()
if p or cR.Destroyed then
return end
i.Beside(true)
i:HideTooltip()
if j.ActiveTab==cR then
if#cR.Sections>0 and not i.Flat then
if cR.Open then
N(cR)else
M(cR)end
K(true)end
return end
local c3=j.ActiveTab
aJ.Release()
if c3 and rawget(c3,"Scroller")then
c3.Tall=f.PageHeaderHeight+c3.Scroller.AbsoluteCanvasSize.Y/n.Scale+10 end
cQ:Open()
if cR.ActiveSubTab then
cR.ActiveSubTab.Own:Open()end
j.ActiveTab=cR
at"Tab"
for c4,c5 in ab(j.Tabs)do
if c5~=cR and c5.Open then
N(c5)end end
if c3 then
cG(c3)end
y()
P(c3 and c3.Host.Built and c3 or nil,cR,c3 and table.find(q,cR)<table.find(q,c3)and-1 or 1)
cY.Visible=true
if#cR.Sections>0 and not i.Flat then
M(cR)end
K(true)
if c3 then
L(c3)end
L(cR)end
function cR:Hide()
if not cT()then
return end
i.Beside(true)
cG(cR)
j.ActiveTab=nil
if cY then
cY.Visible=false end
aJ.Release()
if cR.Open then
N(cR)end
cI()
L(cR)
cH()end
function cR:Update()
local c3=not cR.Off
if c3==cR.Visible and c3 then
return end
i.EndTabDrag()
cR.Visible,cU.Visible=c3,c3
if not c3 then
cR:Hide()
O:Finish()end
if cR.Destroyed then
aE(q,cR)
if e.Tabs[cN]==cR then
e.Tabs[cN]=nil end end
cI()
cH()end
function cR:SetOrder(c3)
i.EndTabDrag()
s(q,cR,c3)
cI()end
cR:SetTooltip(cM.Tooltip)
cV.MouseEnter:Connect(function()
if j.ActiveTab~=cR and not p then
ac(cV,h.Hover,{BackgroundTransparency=.94})
ac(cR.Label,h.Hover,{TextColor3=aa.TextPrimary})end end)
cV.MouseLeave:Connect(function()
if p and p.tab==cR then
return end
ac(cV,h.Leave,{BackgroundTransparency=1})
if j.ActiveTab~=cR then
ac(cR.Label,h.Leave,{TextColor3=aa.TextSecondary})end
x:SetPressed(false)end)
cV.MouseButton1Down:Connect(function()
if j.ActiveTab==cR and not p then
x:SetPressed(true)end
cQ:Build()end)
cV.MouseButton1Up:Connect(function()
x:SetPressed(false)end)
cV.MouseButton1Click:Connect(function()
if cR.SuppressClick then
cR.SuppressClick=false
return end
cR:Show()end)
cV.InputBegan:Connect(function(c3)
if not aN(c3)or p then
return end
cR.SuppressClick=false
local c4,c5=c3.UserInputType==aF.Touch,c3.Position
local c6,c7,c8=false,false,nil
local function c9()
if p or c7 or e.Unloaded or#j.Tabs<2 or not cR.Visible then
return end
c6,cR.SuppressClick=true,true
W(cR)end
if c4 then
c8=au(f.DragHold,c9)end
aS(c3,function(da)
local db=da-c5
if not c6 and not c7 and db.Magnitude>=f.DragSlop then
if c4 then
c7=true else
c9()end end
if not c6 or not p or p.releasing then
return end
p.dx,p.dy=db.X/n.Scale,db.Y/n.Scale
am.Wake(V)end,function(da,db)
if c8 then
pcall(task.cancel,c8)end
if not c6 or not p then
return end
local dc=p.slot==p.slot0 and os.clock()-p.began<.25
X(dc,da,db)
if dc and not db then
cR:Show()end end)end)
local function c3(c4)
local c5=b("TextButton",{Name="Sub_"..c4.Name,BackgroundTransparency=1,Position=c(0,f.DrawerPadTop+(c4.Index-1)*f.SubHeight),Size=d(1,0,0,f.SubHeight),ZIndex=11},cX)
c4.Label=g(as(c5,{Name="Label",Text=c4.Title,FontFace=aw,TextSize=13,TextTransparency=cR.Open and 0 or 1,Position=c(f.LabelX,0),Size=d(1,-(f.LabelX+8),1,0),ZIndex=12}),{TextColor3=function()
return cR.ActiveSection==c4 and aa.TextPrimary or aa.TextMuted end})
c5.MouseEnter:Connect(function()
if cR.ActiveSection~=c4 then
ac(c4.Label,h.Hover,{TextColor3=aa.TextSecondary})end end)
c5.MouseLeave:Connect(function()
if cR.ActiveSection~=c4 then
ac(c4.Label,h.Leave,{TextColor3=aa.TextMuted})end end)
c5.MouseButton1Click:Connect(function()
Q(cR,c4,false)
c2(c4)end)end
local function c4()
local c5=b("Frame",{Name="Bead",BackgroundTransparency=1,Position=c(f.LabelX-12,0),Size=d(1,12-f.LabelX,0,f.BeadHeight),ZIndex=11},cX)
local c6=a8(c5,8,11)
g(c6,{BackgroundTransparency=function()
return cR.Open and t()or 1 end})
return c5,c6 end
function cR.BuildDrawer()
if cR.Bead then
return end
local c5,c6=c4()
cR.BeadBody=c6
cR.Bead=bD(c5,cR.BeadBody,bT.Bead)
for c7,c8 in ab(cR.Sections)do
c3(c8)end
if cR.ActiveSection then
cR.Bead:SetTarget(E(cR.ActiveSection.Index))
cR.Bead:Snap()end end
local c5={}
local function c6()
if cR.Destroyed then
return end
local c7={}
for c8,c9 in ab(c5)do
if c9.Box.Visible then
aj(c7,c9)
c9.Index=#c7 end end
cR.Sections=c7
if not table.find(c7,cR.ActiveSection)then
cR.ActiveSection=c7[1]end
cR.Chevron.Visible=#c7>0 and not i.Flat
if cR.Bead then
cX:ClearAllChildren()
cR.Bead=nil
if cR.Open then
cR.BuildDrawer()end end
if i.Shape~="up"then
K(true)end end
local function c7(c8,c9)
local da=#cR.Sections+1
local db={Name=c8,Title=c8,Index=da,Box=c9}
aj(c5,db)
cR:Hold(c9)
function c9.Relist()
if c9.Destroyed then
aE(c5,db)end
c6()end
if not c9.Visible then
return db end
aj(cR.Sections,db)
if da==1 then
cR.Chevron.Visible=not i.Flat end
if not cR.ActiveSection then
cR.ActiveSection=db end
if cR.Bead then
c3(db)end
if j.ActiveTab==cR and not cR.Open and not i.Flat then
cR.Open=true
cR.BuildDrawer()
cR.Fold(true)
cR.BeadBody.BackgroundTransparency=t()
for dc,dd in ab(cR.Sections)do
dd.Label.TextTransparency=0 end end
if i.Shape~="up"then
K(false)end
return db end
function cR:_select(c8)
Q(cR,c8,false)
c2(c8)end
if cL=="Key"then
function cR:AddKeyBox(c8)
local c9={}
local da=cR:AddInput(c9,{Placeholder="Key"})
e.Options[c9]=nil
cR:AddButton("Execute",function()
c8(da.Value)end)end elseif cS then
local c8=b_(i,cQ,function()
return cZ end,2,{},true)
cQ:Mount(function()
c8.Track.Position,c8.Track.Size=c(f.PagePadding,f.PageHeaderHeight+2),d(1,-f.PagePadding*2,0,30)
c8.Track.Parent=cY
cZ.Position,cZ.Size=c(0,f.PageHeaderHeight+44),d(1,-4,1,-f.PageHeaderHeight-44)end)
cR:Hold(c8)
cR.SubTabs=c8.Tabs
function c8.Opened(c9,da)
if da then
da.Own.Scope.hidden=true end
cR.ActiveSubTab=c9
if cR.Destroyed then
return end
if c9 and not cQ.Scope.hidden then
c9.Own:Open()end
if not cQ.Built then
return end
cZ.CanvasPosition=Vector2.zero
cR:_info()end
function cR:AddSubTab(...)
local c9,da=_(...),bF(i)
local db=c8:AddTab(c9.Name or"Tab",c9.Icon)
da.Name,da.Owner=cN.."/"..db.Name,cR
db.Own,db.ParentTab,db.Sections,db.Description=da,cR,{},c9.Description
function da.Attach()
db.Columns.Parent,db.Scroller=db.Frame,cZ
db.Frame.UIListLayout.Padding=ao(0,f.ColumnGap)end
cJ(db,function(dc,dd)
local de={Name=dc,Title=dc,Box=dd}
dd.Within=db
db:Hold(dd)
aj(db.Sections,de)
function dd.Relist()
if dd.Destroyed then
aE(db.Sections,de)end end
return de end)
function db:_select(dc)
db:Show()
c2(dc)end
local dc=db.Show
function db:Show()
dc()
if not cT()then
cR:Show()end end
function db:SetOrder(dd)
s(c8.Tabs,db,dd)
c8.Arrange()end
db:SetOrder(tonumber(c9.Order)or#c8.Tabs)
db:SetTooltip(c9.Tooltip)
if c8.ActiveTab==db then
cR.ActiveSubTab,da.Scope.hidden=db,cQ.Scope.hidden
if not da.Scope.hidden then
da:Schedule()end
if c9.Description and cQ.Built then
cR:_info()end end
return db end elseif not cL then
cJ(cR,c7)end
cR.Mover=F(cR)
X(true)
s(q,cR,tonumber(cM.Order)or#q+1)
j.Tabs=r()
e.Tabs[cN]=cR
Z()
if not j.ActiveTab then
j.ActiveTab=cR
cQ.Scope.hidden=false
cQ:Schedule()
y()end
if i.Shape=="up"then
i.DressTab(cR)end
if i.Slim then
i.SlimTabs()end
K(false)
L(cR,true)
return cR end
function j:AddTab(...)
return cK(nil,...)end
function j:AddKeyTab(...)
return cK("Key",...)end
function j:AddCustomTab(...)
local cL=cK("Custom",...)
return cL.Container,cL end
function j:ShowTabInfo(cL,cM)
if j.ActiveTab then
j.ActiveTab:_info(tostring(cL),cM)end end
function j:HideTabInfo()
if j.ActiveTab then
j.ActiveTab:_info()end end
function i.SlimTabs()
i.EndTabDrag()
if w then
w.Visible=not i.Slim end
for cL,cM in ab(q)do
if cM.Open==i.Slim then
if cM.Open then
N(cM)elseif cM==j.ActiveTab and#cM.Sections>0 then
M(cM)end end
cM.Label.Visible=not i.Slim
cM.Chevron.Visible=not i.Flat and#cM.Sections>0
cM:SetTooltip(cM.Tooltip)end
K(false)end
function i.DressTab(cL)
local cM=i.Shape=="up"
local cN,cO=cL.Button:FindFirstChild"Icon",cL.Label
cL.Button.Size=cM and ag(1,1)or d(1,0,0,f.TabHeight)
if cN then
cN.Position=cM and d(.5,0,0,19)or d(0,f.RailX,.5,0)end
bk[cO],cO.TextSize=nil,cM and 11 or 14
if not cM then
a5(cO)end
cO.TextXAlignment=cM and aq.Center or aq.Left
cO.Position=cM and c(1,35)or c(f.LabelX,0)
cO.Size=cM and d(1,-2,0,15)or d(1,-(f.LabelX+20),1,0)
if not cM then
cL.Entry.AnchorPoint=ad(.5,0)end end
function i.ArrangeColumns(cL)
local cM=cL.Columns
if not cM then
return end
local cN,cO=i.Shape=="up",cM:FindFirstChildOfClass"UIListLayout"
if cN and not cO then
b("UIListLayout",{Padding=ao(0,f.ColumnGap),SortOrder=Enum.SortOrder.LayoutOrder},cM)elseif cO and not cN then
cO:Destroy()end
for cP,cQ in ab{"Left","Right"}do
local cR=cM[cQ]
if cN then
cR.LayoutOrder=cP end
cR.Size=cN and ag(1,0)or d(.5,-f.ColumnGap/2,0,0)
cR.Position=cN and d()or d(cP==1 and 0 or.5,cP==1 and 0 or f.ColumnGap/2,0,0)end end
function i.PlaceTitle(cL)
local cM=f.PagePadding+4+(i.TitleIndent or 0)
cL.PageTitle.Position=c(cM,0)
cL.PageTitle.Size=d(1,-(cM+f.HeaderReserve),0,f.PageHeaderHeight)end
function i.ArrangeTabs()
if p then
i.EndTabDrag()end
local cL=i.Shape=="up"
y()
if H then
H.Visible=cL end
for cM,cN in ab(q)do
i.DressTab(cN)
cN.Mover:Fresh()
if rawget(cN,"Columns")then
i.ArrangeColumns(cN)end
for cO,cP in ab(cN.SubTabs or{})do
if rawget(cP,"Columns")then
i.ArrangeColumns(cP)end end
if rawget(cN,"PageTitle")then
i.PlaceTitle(cN)end end
K(false)end
function j:GetTabOrder()
local cL={}
for cM,cN in ab(q)do
cL[cM]=cN.Name end
return cL end
function j:SetTabOrder(cL)
j.Ordered=true
j:_order(cL)end
function j:_order(cL)
X(true)
local cM={}
for cN,cO in ab(cL)do
for cP,cQ in ab(q)do
if cQ.Name==cO then
aE(q,cQ)
aj(cM,cQ)
break end end end
for cN,cO in ab(q)do
aj(cM,cO)end
q=cM
cI()end end
do
local i={Tuck={Length=62,Depth=9,Radius=5,Join=9},Rest={Length=104,Depth=40,Radius=15,Join=13},ListWidth=188,ListHead=44,ListFoot=42,ListRow=34,ListRadius=18,ListJoin=16,FloatHeight=42,Magnet=72,Catch=30,Pull=74,TuckAfter=4}
local j={Tuck={Length=66,Depth=11,Radius=6,Join=10},Rest={Length=110,Depth=44,Radius=16,Join=14},ListWidth=196,ListHead=46,ListFoot=38,ListRow=44,ListRadius=18,ListJoin=16,FloatHeight=46,Magnet=72,Catch=34,Pull=84,TuckAfter=4}
local k,l,m,n=bg,a7,bA,aW
local o={"Top","Right","Bottom","Left"}
local p=as
local q=.35
local r=.15
function aR.Pill(s)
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
local F=b("ScreenGui",{Name="FishyUIPill",ResetOnSpawn=false,IgnoreGuiInset=true,ScreenInsets=Enum.ScreenInsets.None,ClipToDeviceSafeArea=false,ZIndexBehavior=Enum.ZIndexBehavior.Sibling,DisplayOrder=s.ScreenGui.DisplayOrder+1},nil)
local G=1
local H=b("UIScale",{},b("Frame",{Name="Scaled",BackgroundTransparency=1},F))
local I=b("Frame",{Name="Bubble",BackgroundTransparency=1,Visible=false},H.Parent)
local J=by(I,17,"ShadowTransparency",1)
local K=b("Frame",{Name="Body",BackgroundColor3=ar(1,1,1),Size=ag(1,1),ZIndex=2},I)
local L=aK()
local M=an(K,z.Rest.Radius)
g(b("UIGradient",{Rotation=90},K),{Color=bX})
local N=bx(K,z.Rest.Radius,.8,3)
local O=g(b("UIStroke",{Transparency=bn()},K),{Color="Rim"})
local P={}
for Q=1,2 do
P[Q]=bN(I,3)
P[Q].size=0 end
local Q=b("Frame",{Name="Clip",BackgroundTransparency=1,ClipsDescendants=true,Size=ag(1,1),ZIndex=4},I)
local R=b("Frame",{Name="Inner",BackgroundTransparency=1,Size=ag(1,1)},Q)
local function S(T)
local U=b("Frame",{Name="Signal",BackgroundTransparency=1,AnchorPoint=ad(.5,.5),Size=c(11,11),ZIndex=5},T)
local V={}
for W=0,2 do
for X=0,W do
V[#V+1]={Column=W,Frame=b("Frame",{Position=c(W*4,8-X*4),Size=c(3,3),ZIndex=5},U)}end end
local W
local function X(Y)
for Z,_ in ab(V)do
local cG=_.Column<(W or 0)
local cH,cI=if cG then ax.StrengthColor(W)else aa.Glyph,cG and 0 or.65
if Y then
ac(_.Frame,h.Leave,{BackgroundColor3=cH,BackgroundTransparency=cI})else
_.Frame.BackgroundColor3,_.Frame.BackgroundTransparency=cH,cI end end end
return U,function(Y,Z)
if Y==W and not Z then
return end
local _=W~=nil and not Z
W=Y
X(_)end end
local T=b("Frame",{Name="Face",BackgroundTransparency=1,AnchorPoint=ad(.5,.5),Position=ag(.5,.5),Size=ag(1,1),ZIndex=5},R)
local U=bC(T,5,28,28)
local V=g(b("ImageLabel",{Name="Icon",BackgroundTransparency=1,AnchorPoint=ad(.5,.5),Position=ag(.5,.5),Size=c(18,18),ScaleType=Enum.ScaleType.Fit,ZIndex=6},U),{ImageColor3=aM})
local W=g(t(U,{Name="Letter",TextSize=14,Size=ag(1,1),TextXAlignment=aq.Center,ZIndex=6}),{TextColor3=aM})
local X=b("Frame",{Name="Stats",BackgroundTransparency=1,AnchorPoint=ad(.5,.5),Position=ag(.5,.5),Size=ag(1,1),ZIndex=5},T)
local Y,Z=S(X)
local _=g(t(X,{Name="Ping",Text="--",TextSize=13,AnchorPoint=ad(.5,.5),Size=c(36,16),TextXAlignment=aq.Center,TextTruncate=aH.None,ZIndex=5}),{TextColor3="TextPrimary"})
local cG=g(t(T,{Name="Label",Text=y,TextSize=14,AnchorPoint=ad(0,.5),Position=d(0,45,.5,0),Size=d(1,-116,0,20),Visible=false,ZIndex=5}),{TextColor3="TextPrimary"})
local cH,cI
local function cJ()
cH=ai(180,math.ceil(aB(y,14,Enum.Font.GothamBold)/aZ()*1.06)+4)
cI=45+cH+14+11+8+34+8 end
cJ()
local cK=b("Frame",{Name="Sliver",BackgroundTransparency=1,Position=ag(.5,.5),Visible=false,ZIndex=5},R)
local cL={}
local function cM(cN,cO,cP)
cL[cN]={Frame=cO,Scale=b("UIScale",{Scale=cP},cO),Small=cP,On=false,Token=0}end
cM("Full",T,0)
cM("Stats",X,0)
cM("Tuck",cK,0)
local function cN(cO,cP,cQ,cR)
local cS=cL[cO]
if not cS or cP==cS.On then
return end
cS.On=cP
cS.Token+=1
local cT=cS.Token
if cR or not I.Visible then
if cS.Tween then
cS.Tween:Cancel()end
cS.Scale.Scale,cS.Frame.Visible=cP and 1 or cS.Small,cP elseif not cP then
cS.Tween=ac(cS.Scale,h.Press,{Scale=cS.Small})
au(h.Press.Time,function()
if cT==cS.Token then
cS.Frame.Visible=false end end)else
au(cQ and h.Press.Time or 0,function()
if cT~=cS.Token then
return end
cS.Frame.Visible=true
cS.Tween=ac(cS.Scale,h.Enter,{Scale=1})end)end end
local cO={}
for cP=1,3 do
cO[cP]=b("Frame",{AnchorPoint=ad(.5,.5),Size=c(3,3),ZIndex=5},cK)
an(cO[cP],1)end
local cP=b("TextButton",{Name="Hitbox",BackgroundTransparency=1,ZIndex=6},I)
local cQ
local function cR(cS)
local cT=ax.Strength(ax.Ping)
local cU=ax.Ping and tostring(ah(ax.Ping+.5))or"--"
if E.mode=="Tuck"then
if cT~=E.sliverShown or cS then
E.sliverShown=cT
for cV,cW in ab(cO)do
cW.BackgroundColor3=if cV<=ae(1,cT)then ax.StrengthColor(cT)else aa.Glyph
cW.BackgroundTransparency=cV<=ae(1,cT)and 0 or.6 end end
return end
Z(cT,cS)
if _.Text~=cU then
_.Text=cU end
if cQ and E.mode=="List"then
cQ.Refresh(cT,cU,cS)end end
g(cK,{BackgroundColor3=function()
task.defer(function()
if not e.Unloaded and I.Visible then
cR(true)end end)
return bm()end})
local cS,cT=ad(1,1),{0,0,0,0}
local function cU()
G=a.ScaleFor(z.ListWidth+24,260)
H.Scale=G
cS=F.AbsoluteSize
local cV,cW=s.ScreenGui.AbsolutePosition,F.AbsolutePosition
local cX=cW+cS-(cV+s.ScreenGui.AbsoluteSize)
cT={cV.Y-cW.Y-10,cX.X-10,cX.Y-10,cV.X-cW.X-10}
for cY,cZ in ab(cT)do
cT[cY]=ae(0,cZ/G)end
cS/=G end
local function cV(cW)
return if cW%2==1 then cS.X else cS.Y end
local function cW(cX)
if cX==k then
return 0 end
if cX==l then
return cS.X end
if cX==m then
return cS.X+cS.Y end
return cS.X*2+cS.Y end
local function cX()
return(cS.X+cS.Y)*2 end
local function cY(cZ)
cZ=cZ%cX()
for c_=n,l,-1 do
if cZ>=cW(c_)then
return c_,cZ-cW(c_)end end
return k,cZ end
local function cZ(c_)
local c0,c1=af(c_.X,0,cS.X),af(c_.Y,0,cS.Y)
local c2={c1,cS.X-c0,cS.Y-c1,c0}
local c3=k
for c4=2,4 do
if c2[c4]<c2[c3]then
c3=c4 end end
local c4=({c0,c1,cS.X-c0,cS.Y-c1})[c3]
return cW(c3)+c4,c2[c3],c3 end
local function c_(c0,c1)
local c2=cX()
return c0+ah((c1-c0)/c2+.5)*c2 end
local function c0(c1)
local c2,c3=cY(c1)
local c4=cV(c2)
local c5=z.Rest.Length/2+z.Rest.Join+12
local c6,c7=c5,c4-c5
if e.IsMobile then
if c2==l then
c7=ai(c7,c4*.56)end
if c2==n then
c6=ae(c6,c4*.44)end
if c2==m then
c6,c7=ae(c6,c4*.36),ai(c7,c4*.64)end end
if c6>c7 then
c6,c7=c4/2,c4/2 end
return c1+af(c3,c6,c7)-c3 end
local function c1(c2,c3,c4,c5)
if c2==k then
return c3,0,c4,c5 end
if c2==l then
return cS.X-c5,c3,cS.X,c4 end
if c2==m then
return cS.X-c4,cS.Y-c5,cS.X-c3,cS.Y end
return 0,cS.Y-c4,c5,cS.Y-c3 end
local function c2(c3,c4,c5)
local c6,c7=cY(c3)
local c8=cV(c6)
local c9=c7+c4/2-c8
if c9<=0 then
c9=c7+c4/2
if c9>=c4 then
return c1(c6,c7-c4/2,c7+c4/2,c5+cT[c6])end
c6=(c6-2)%4+1 end
local da=af(c9/c4,0,1)
local db,dc=c5+(c4-c5)*(1-da)^1.45,c5+(c4-c5)*da^1.45
local dd=c6%4+1
local de,df=db+cT[dd],dc+cT[c6]
if c6==k then
return cS.X-de,0,cS.X,df end
if c6==l then
return cS.X-df,cS.Y-de,cS.X,cS.Y end
if c6==m then
return 0,cS.Y-df,de,cS.Y end
return 0,0,df,de end
local function c3()
local c4=ae(1,#u.Tabs)*z.ListRow
return ai(z.ListHead+c4+z.ListFoot,cS.Y-2*z.ListJoin-16)end
local c4={0,0,0,0}
local c5,c6={0,0,0,0},{0,0,0,0}
local c7,c8,c9=0,0,0
local function da()
local db=E.mode
if db=="Window"then
local dc
c6[1],c6[2],c6[3],c6[4],dc=s.PillWindowRect(F,G)
c8,c9=e.CornerRadius*dc,0
return end
if not E.docked then
local dc,dd=cI,z.FloatHeight
if db=="List"then
dc,dd=z.ListWidth,c3()end
local de=af(E.at.X,dc/2+6,ae(dc/2+6,cS.X-dc/2-6))
local df=af(E.at.Y,dd/2+6,ae(dd/2+6,cS.Y-dd/2-6))
c6[1],c6[2],c6[3],c6[4]=de-dc/2,df-dd/2,de+dc/2,df+dd/2
c8,c9=db=="List"and z.ListRadius or z.Rest.Radius,0
return end
local dc,dd=cY(E.s)
if db=="List"then
local de=dc%2==1
local df,dg=de and z.ListWidth or c3(),de and c3()or z.ListWidth
local dh=df/2
local di=cV(dc)
dd=af(dd,dh+z.ListJoin+4,ae(dh+z.ListJoin+4,di-dh-z.ListJoin-4))
c6[1],c6[2],c6[3],c6[4]=c1(dc,dd-dh,dd+dh,dg+cT[dc])
c8,c9=z.ListRadius,z.ListJoin
return end
local de=db=="Tuck"and z.Tuck or z.Rest
local df,dg=de.Depth,de.Length
if db=="Drag"then
df+=af((E.pull or 0)*.42,0,26)elseif db=="Rest"then
df+=(E.near and 4 or 0)-(E.press and 3 or 0)end
c6[1],c6[2],c6[3],c6[4]=c2(E.s,dg,df)
local dh=ai(dd,cV(dc)-dd)
local di=db=="Drag"and af(1-dh/(dg*.55),0,1)or 0
E.corner=di>0
c8,c9=de.Radius+(df*.8-de.Radius)*di,de.Join+9*di end
local db
local dc
local function dd(de)
da()
local df,dg,dh,di=c6[1],c6[2],c6[3],c6[4]
de()
da()
c4[1]+=c6[1]-df
c4[2]+=c6[2]-dg
c4[3]+=c6[3]-dh
c4[4]+=c6[4]-di end
local de=false
E.Whole=true
function E:Step(df)
local dg=false
local dh,di=self.s-self.sGoal,db and av.Grip or self.glide or av.Glide
if ak(dh)>.3 or ak(self.sSpeed)>4 then
dd(function()
self.s,self.sSpeed=am.Solve(self.s,self.sSpeed,self.sGoal,di,1,df)end)
dg=true else
self.s,self.sSpeed=self.sGoal,0
da()end
if self.corner~=de then
de=self.corner
self.Layout()end
local dj=self.mode=="Window"
for dk=1,4 do
local dl=c6[dk]-c4[dk]
if ak(dl)>.15 or ak(c5[dk])>3 then
local dm=if dk<=2 then dl<0 else dl>0
c4[dk],c5[dk]=am.Solve(c4[dk],c5[dk],c6[dk],dm and not dj and av.Quick or av.Move,1,df)
dg=true else
c4[dk],c5[dk]=c6[dk],0 end end
if ak(c8-c7)>.1 then
c7+=(c8-c7)*(1-math.exp(-18*df))
dg=true else
c7=c8 end
for dk,dl in ab(P)do
local dm=dl.want or 0
if ak(dm-dl.size)>.2 then
dl.size+=(dm-dl.size)*(1-math.exp(-26*df))
dg=true else
dl.size=dm end end
return dg end
local function df(dg,dh,di,dj,dk,dl,dm,dn,dp,dq,dr)
local ds=dh*2+(di and 1 or 0)
if dg.key~=ds then
dg.key,dg.size=ds,0 end
local dt,du,dv
if dh==k then
dt,du,dv=di and cS.X-dl or dj,di and-c5[3]or c5[1],dm elseif dh==l then
dt,du,dv=di and cS.Y-dm or dk,di and-c5[4]or c5[2],cS.X-dj elseif dh==m then
dt,du,dv=di and dj or cS.X-dl,di and c5[1]or-c5[3],cS.Y-dk else
dt,du,dv=di and dk or cS.Y-dm,di and c5[2]or-c5[4],dl end
dg.want=af(ai(c9+af(du*.03,-5,16),dv-dn,dt),0,40)
if c9==0 then
dg.want=0 end
local dw=ah(ai(dg.size,ae(0,dt))+.5)
dg.Place(L,dh,di,dw,ae(dj,0)-dp,ae(dk,0)-dq,ai(dl,cS.X)-dp,ai(dm,cS.Y)-dq,dr)end
function E:Render()
local dg,dh,di,dj=ah(c4[1]+.5),ah(c4[2]+.5),ah(c4[3]+.5),ah(c4[4]+.5)
di,dj=ae(di,dg+4),ae(dj,dh+4)
local dk=self.docked and self.mode~="Window"
local dl={dk and dh<=1,dk and di>=cS.X-1,dk and dj>=cS.Y-1,dk and dg<=1}
local dm=ah(ai(c7,(di-dg)/2,(dj-dh)/2)+.5)
local dn=dm+1
local dp,dq=dl[n]and-dn or dg,dl[k]and-dn or dh
local dr,ds=dl[l]and cS.X+dn or di,dl[m]and cS.Y+dn or dj
L(I,"Position",c(dp,dq))
L(I,"Size",c(dr-dp,ds-dq))
L(M,"CornerRadius",ao(0,dm))
L(N,"SliceScale",ae(dm,1)/f.SliceBaseRadius)
local dt=af(dm*1.3,12,28)
L(J,"SliceScale",dt/f.GlowRingInset)
L(J,"Size",d(1,dt*2,1,dt*2))
local du,dv=(dl[n]and dn+cT[n]or 0),(dl[k]and dn+cT[k]or 0)
local dw,dx=(dl[l]and dn+cT[l]or 0),(dl[m]and dn+cT[m]or 0)
L(R,"Position",c(du,dv))
L(R,"Size",d(1,-du-dw,1,-dv-dx))
local dy={}
for dz=1,4 do
if dl[dz]then
dy[#dy+1]=dz end end
if#dy==0 or#dy>2 then
for dz,dA in ab(P)do
dA.want=0
L(dA.Clip,"Visible",false)
dA.key=nil end else
local dz,dA=dy[1],dy[2]or dy[1]
if dz==k and dA==n then
dz,dA=dA,dz end
df(P[1],dz,false,dg,dh,di,dj,dm,dp,dq,ds-dq)
df(P[2],dA,true,dg,dh,di,dj,dm,dp,dq,ds-dq)end
if self.opening then
self.opening(dg,dh,di,dj)end
local dz=dc and self.mode~="Window"and ak(self.s-self.sGoal)<3 and ak(self.sSpeed)<40
for dA=1,4 do
dz=dz and ak(c4[dA]-c6[dA])<2 end
if dz then
local dA=dc
dc=nil
task.defer(dA)end end
local function dg()
am.Wake(E)end
local dh,di
local function dj(dk)
if dk then
pcall(task.cancel,dk)end end
local dk={}
local function dl(dm,dn,dp)
if dm.Position==dn then
return end
if dp and I.Visible then
dk[dm]=ac(dm,h.Hover,{Position=dn})else
if dk[dm]then
dk[dm]:Cancel()end
dm.Position=dn end end
local function dm()
local dn=E.mode
local dp,dq,dr=dn=="List",dn=="Tuck",not E.docked
local ds=cY(E.s)
local dt=dr or ds%2==1
local du=dn=="Drag"and not dr and E.corner
local dv=not dp and not dq and dn~="Window"
local dw,dx=cL.Full.On,cL.Stats.On
local dy=dw or cL.Tuck.On or cL.List~=nil and cL.List.On
if dq then
for dz,dA in ab(cO)do
L(dA,"Position",d(.5,dt and(dz-2)*7 or 0,.5,dt and 0 or(dz-2)*7))end elseif dv then
L(cG,"Visible",dr)
a.ShowTab(L,V,W,u.ActiveTab,y)
local dz,dA,dB
local dC=(z.Rest.Depth-z.Rest.Length)/2
if du then
dz=ag(.5,.5)elseif dr then
dz,dA,dB=d(0,z.FloatHeight/2,.5,0),d(1,-56,.5,0),d(1,-26,.5,0)elseif dt then
dz,dA,dB=d(.5,dC,.5,0),d(.5,1,.5,0),d(.5,29,.5,0)else
dz,dA,dB=d(.5,0,.5,dC),d(.5,0,.5,5),d(.5,0,.5,29)end
dl(U,dz,dw)
if dA then
dl(Y,dA,dw and dx)
dl(_,dB,dw and dx)end
cN("Stats",not du,false,not dw)end
cN("Full",dv,dy)
cN("Tuck",dq,dy)
cN("List",dp,dy)
local dz=dq and(e.IsMobile and 34 or 6)or 0
L(cP,"Position",c(-dz,-dz))
L(cP,"Size",d(1,dz*2,1,dz*2))
L(cP,"Visible",not dp and dn~="Window")
ax.CountFrames("pill",dp)end
E.Layout=dm
local dn
local function dp()
dj(dh)
dh=au(z.TuckAfter,function()
if not e.Unloaded and E.mode=="Rest"and E.docked and not E.press and not E.near then
dn"Tuck"end end)end
dn=function(dq)
E.mode=dq
dm()
cR(true)
if dq=="Rest"then
dp()end
if cQ and dq~="List"then
cQ.Watch(false)end
dg()end
local dq
local function dr(ds)
return(ad(ds.X,ds.Y)-F.AbsolutePosition)/G end
local function ds()
local dt=b("Frame",{Name="List",BackgroundTransparency=1,Visible=false,ZIndex=6},R)
local du=b("TextButton",{Name="Head",BackgroundTransparency=1,Size=d(1,0,0,z.ListHead),ZIndex=6},dt)
local dv=g(t(du,{Text=y,TextSize=14,Position=c(18,2),Size=d(1,-52,1,0),ZIndex=7}),{TextColor3="TextPrimary"})
local dw,dx=cr(du,7)
dw.Position=d(1,-22,.5,2)
for dy,dz in ab(dx)do
g(dz,{BackgroundColor3="TextMuted"})end
local dy=b("ScrollingFrame",{Name="Rows",BackgroundTransparency=1,ScrollBarThickness=0,ScrollingDirection=Enum.ScrollingDirection.Y,Position=c(0,z.ListHead),Size=d(1,0,1,-z.ListHead-z.ListFoot),CanvasSize=d(),ZIndex=6},dt)
local dz=b("Frame",{Name="Foot",BackgroundTransparency=1,AnchorPoint=ad(0,1),Position=d(0,0,1,-4),Size=d(1,0,0,26),ZIndex=6},dt)
g(b("Frame",{Name="Line",Position=c(18,-5),Size=d(1,-36,0,1),BackgroundTransparency=.86,ZIndex=6},dz),{BackgroundColor3="Rim"})
local dA,dB=S(dz)
dA.Position=d(0,23,.5,0)
local function dC(dD,dE,dF,dG,dH)
return g(t(dz,{TextSize=12,FontFace=dH,AnchorPoint=ad(dE,0),Position=dD,Size=d(0,56,1,0),TextXAlignment=dF,TextTruncate=aH.None,ZIndex=7}),{TextColor3=dG})end
local dD=dC(c(35,0),0,aq.Left,"TextPrimary",bj)
local dE=dC(d(.5,14,0,0),.5,aq.Center,"TextSecondary",aw)
local dF=dC(d(1,-18,0,0),1,aq.Right,"TextSecondary",aw)
local dG={Frame=dt,Title=dv}
function dG.Refresh(dH,dI,dJ)
dB(dH,dJ)
local dK=ax.Clock(os.clock()-ax.SessionStart):gsub("^00:","")
for dL,dM in pairs{[dD]=dI.." ms",[dE]=(ax.Fps>0 and ax.Fps or"--").." fps",[dF]=dK}do
if dL.Text~=dM then
dL.Text=dM end end end
local dH={}
function dG.Fill()
for dI,dJ in ab(u.Tabs)do
local dK=dH[dJ]
if not dK then
dK={}
dK.Button=b("TextButton",{Name="Tab_"..dJ.Name,BackgroundTransparency=1,Size=d(1,0,0,z.ListRow),ZIndex=6},dy)
dK.Plate=g(b("Frame",{Position=c(9,1),Size=d(1,-18,1,-2),BackgroundTransparency=1,ZIndex=6},dK.Button),{BackgroundColor3="LensTint"})
an(dK.Plate,9)
dK.Tile=bC(dK.Button,6,24,24,7)
dK.Tile.Position=d(0,27,.5,0)
dK.Open=a8(dK.Plate,9,6,true)
local dL=function()
return u.ActiveTab==dJ and aM()or aa.TextSecondary end
if dJ.IconImage then
dK.Glyph=g(b("ImageLabel",{AnchorPoint=ad(.5,.5),Position=d(0,27,.5,0),Size=c(17,17),BackgroundTransparency=1,Image=dJ.IconImage.Image,ImageRectOffset=dJ.IconImage.ImageRectOffset,ImageRectSize=dJ.IconImage.ImageRectSize,ScaleType=Enum.ScaleType.Fit,ZIndex=7},dK.Button),{ImageColor3=dL})else
dK.Mark=g(b("Frame",{AnchorPoint=ad(.5,.5),Position=d(0,27,.5,0),Size=c(22,22),BackgroundTransparency=.9,ZIndex=6},dK.Button),{BackgroundColor3="LensTint"})
an(dK.Mark,7)
dK.Glyph=g(t(dK.Button,{Text=a.Initial(dJ.Name),TextSize=12,AnchorPoint=ad(.5,.5),Position=d(0,27,.5,0),Size=c(20,20),TextXAlignment=aq.Center,ZIndex=7}),{TextColor3=dL})end
dK.Label=g(t(dK.Button,{Text=dJ.Name,FontFace=aw,TextSize=e.IsMobile and 15 or 13,Position=c(47,0),Size=d(1,-63,1,0),ZIndex=7}),{FontFace=function()
return u.ActiveTab==dJ and aA.Bold or aA.Medium end,TextColor3=function()
return u.ActiveTab==dJ and aa.TextPrimary or aa.TextSecondary end})
function dK.Light(dM)
if dM then
at"Hover"end
if u.ActiveTab==dJ then
return end
ac(dK.Plate,dM and h.Hover or h.Leave,{BackgroundTransparency=dM and.92 or 1})end
dK.Button.MouseEnter:Connect(function()
if not db then
dK.Light(true)end end)
dK.Button.MouseLeave:Connect(function()
if not db then
dK.Light(false)end end)
function dK.Pick()
if u.ActiveTab~=dJ then
dJ:Show()end
e:Toggle(true)end
dK.Button.MouseButton1Click:Connect(dK.Pick)
dH[dJ]=dK end
local dL=u.ActiveTab==dJ
dK.Button.Position=c(0,(dI-1)*z.ListRow)
dK.Plate.BackgroundTransparency=1
dK.Open.Visible,dK.Tile.Visible=dL,dL
if dK.Mark then
dK.Mark.Visible=not dL end
dK.Label.FontFace=dL and aA.Bold or aA.Medium
dK.Label.TextColor3=dL and aa.TextPrimary or aa.TextSecondary
dK.Glyph[dJ.IconImage and"ImageColor3"or"TextColor3"]=dL and aM()or aa.TextSecondary end
for dI,dJ in pairs(dH)do
if not table.find(u.Tabs,dI)then
dJ.Button:Destroy()
dH[dI]=nil end end
dy.CanvasSize=c(0,#u.Tabs*z.ListRow)
dy.CanvasPosition=ad(0,ae(0,(table.find(u.Tabs,u.ActiveTab)or 1)-3)*z.ListRow*G)end
du.InputBegan:Connect(function(dI)
dq(dI)end)
dz.InputBegan:Connect(function(dI)
dq(dI)end)
du.MouseButton1Click:Connect(function()
if not E.carried then
e:Toggle(true)end end)
local dI
function dG.Point(dJ)
local dK=dJ*G+F.AbsolutePosition-dy.AbsolutePosition
local dL=dK.X>0 and dK.Y>0 and dK.X<dy.AbsoluteSize.X and dK.Y<dy.AbsoluteSize.Y
local dM=dL and u.Tabs[ah((dK.Y+dy.CanvasPosition.Y)/(z.ListRow*G))+1]
local dN=dM and dH[dM]or nil
if dN==dI then
return end
if dI then
dI.Light(false)end
if dN then
dN.Light(true)end
dI=dN end
function dG.LetGo()
local dJ=dI
if dJ then
dJ.Light(false)
dI=nil
dJ.Pick()end end
local dJ
function dG.Watch(dK)
if dJ then
dJ:Disconnect()end
dJ=dK and aL.InputBegan:Connect(function(dL)
if not aN(dL)and dL.UserInputType~=aF.MouseButton2 or db or E.mode~="List"then
return end
local dM=dr(dL.Position)
if dM.X<c6[1]or dM.X>c6[3]or dM.Y<c6[2]or dM.Y>c6[4]then
dn"Rest"end end)or nil end
return dG end
function E.Fill()
cQ.Fill()
cQ.Frame.Size=c(z.ListWidth,c3())
dg()end
function E.OpenList()
if E.mode=="List"or E.mode=="Window"or E.mode=="Hidden"then
return end
if not cQ then
cQ=ds()
cM("List",cQ.Frame,.94)end
E.Fill()
local dt=cY(E.s)
local du=cQ.Frame
local dv=not E.docked or dt%2==1
du.AnchorPoint=ad(if dt==n and E.docked then 1 elseif dv then.5 else 0,if dt==k and E.docked then 1 elseif dv and E.docked then 0 else.5)
du.Position=ag(du.AnchorPoint.X,du.AnchorPoint.Y)
dj(dh)
E.near,dc=false,nil
at"Open"
dn"List"
task.defer(function()
if E.mode=="List"then
cQ.Watch(true)end end)end
local function dt()
return ad((c4[1]+c4[3])/2,(c4[2]+c4[4])/2)end
local function du()
local dv,dw=cY(E.sGoal)
aG.Pill=if E.docked then string.format("%s:%.4f",o[dv],dw/cV(dv))else string.format("Float:%.4f:%.4f",E.at.X/cS.X,E.at.Y/cS.Y)
bp()end
local dv={ad(1,0),ad(0,1),ad(-1,0),ad(0,-1)}
local function dw(dx,dy)
E.docked,E.pull,E.sSpeed=dx,0,0
if dx then
E.s,E.sGoal=dy,dy end
at(dx and"Drop"or"Lift")
dn"Drag"end
local function dx(dy)
if E.docked then
local dz,dA,dB=cZ(dy)
if dA-z.Rest.Depth/2>z.Pull then
E.at=dy-db.grab
dw(false)
return end
local dC=c_(dz-db.lead,E.s)
local dD=db.side~=dB
db.side=dB
dd(function()
E.pull=ae(0,dA-z.Rest.Depth/2)
if not dD then
E.s+=dC-E.sGoal end
E.sGoal=dC end)else
if db.side then
dd(function()
E.at=dy-db.grab end)else
E.at=dy-db.grab end
db.side=db.side or k
local dz,dA,dB=cZ(dy)
if dA<z.Catch then
db.lead,db.side=0,dB
dw(true,dz)
return end end
dg()end
local function dy(dz)
dz/=G
if E.docked then
dd(function()
E.pull=0 end)
local dA=dv[cY(E.s)]:Dot(dz)
local dB=c0(E.s+af(dA*r,-520,520))
local dC=dB-E.s
E.glide=av.Glide
E.sSpeed,E.sGoal=0,dB
if dC*dA>0 then
local dD=af(ak(dA/dC),1/r,math.sqrt(av.Move))
E.glide,E.sSpeed=dD*dD,af(dA,-ak(dD*dC),ak(dD*dC))end
at"Drop"else
local dA=dz*r
if dA.Magnitude>260 then
dA=dA.Unit*260 end
E.at+=dA
da()
E.at=ad((c6[1]+c6[3])/2,(c6[2]+c6[4])/2)
for dB=1,4 do
c5[dB]=dB%2==1 and dz.X or dz.Y end
local dB={c6[2],cS.X-c6[3],cS.Y-c6[4],c6[1]}
local dC=k
for dD=2,4 do
if dB[dD]<dB[dC]then
dC=dD end end
if dB[dC]<z.Magnet then
local dD=({E.at.X,E.at.Y,cS.X-E.at.X,cS.Y-E.at.Y})[dC]
dw(true,c0(cW(dC)+af(dD,1,cV(dC)-1)))end end
du()
dm()
dc=function()
if E.mode=="Drag"and not db then
dn"Rest"end end
dg()end
dq=function(dz)
if db or E.mode=="Window"or E.mode=="Hidden"then
return end
local dA=E.mode=="List"
if dz.UserInputType==aF.MouseButton2 and not dA then
return E.OpenList()end
if not aN(dz)then
return end
local dB=dz.UserInputType==aF.Touch
local dC=dr(dz.Position)
db={moved=false}
local dD=db
E.press,E.carried=db,false
E.sGoal,E.sSpeed=E.s,0
dg()
dj(di)
if not dA then
di=au(q,function()
if db~=dD or dD.moved or e.Unloaded then
return end
E.OpenList()
dD.list=E.mode=="List"end)end
aS(dz,function(dE)
if db~=dD or E.mode=="Window"or E.mode=="Hidden"then
return end
local dF=dr(dE)
if dD.list then
dD.moved=dD.moved or(dF-dC).Magnitude>10
if dD.moved then
cQ.Point(dF)end
return end
if not dD.moved then
if(dF-dC).Magnitude<(dB and 10 or f.TapSlop)then
return end
dD.moved,E.carried=true,true
dD.grab,dD.lead=dC-dt(),c_((cZ(dC)),E.s)-E.s
if dA then
dD.grab,dD.lead=Vector2.zero,0 end
dn"Drag"end
dx(dF)end,function(dE,dF)
if db~=dD then
return end
db,E.press=nil,nil
if e.Unloaded or E.mode=="Window"or E.mode=="Hidden"then
return end
dg()
if dD.list and not dF then
cQ.LetGo()end
if dD.moved and not dD.list then
dy(dE)elseif not(dF or dA or dD.list)then
e:Toggle(true)elseif E.mode=="Drag"then
dy(Vector2.zero)end end)end
cP.InputBegan:Connect(dq)
cP.MouseEnter:Connect(function()
if aL:GetLastInputType()==aF.Touch then
return end
E.near=true
if E.mode=="Tuck"then
dn"Rest"else
dg()end end)
cP.MouseLeave:Connect(function()
if not E.near then
return end
E.near=false
dg()
if E.mode=="Rest"then
dp()end end)
ax.OnTick(function()
if I.Visible and E.mode~="Window"and E.mode~="Drag"then
cR()end end)
local dz={}
local function dA(dB,dC)
for dD,dE in ab(dz)do
dE:Cancel()end
aI(dz)
for dD,dE in ab{{K,"BackgroundTransparency",0},{O,"Transparency",bn()},{N,"ImageTransparency",.8},{J,"ImageTransparency",aa.ShadowTransparency}}do
local dF=1-(1-dE[3])*dB
if dC then
aj(dz,ac(dE[1],dC,{[dE[2]]=dF}))else
dE[1][dE[2]]=dF end end end
local function dB()
da()
for dC=1,4 do
c4[dC],c5[dC]=c6[dC],0 end
c7=c8
E:Render()end
local function dC()
cU()
local dD,dE,dF=tostring(aG.Pill):match"^(%a+):([%d%.]+):?([%d%.]*)$"
dE,dF=tonumber(dE),tonumber(dF)
if dD=="Float"and dE and dF then
E.docked,E.at=false,ad(af(dE,0,1)*cS.X,af(dF,0,1)*cS.Y)
E.s=cW(l)+cS.Y/2 else
local dG=table.find(o,dD)or(e.IsMobile and x.MobileButtonsSide=="Left"and n or l)
local dH=table.find(o,dD)and dE or(e.IsMobile and.38 or.46)
E.docked=true
E.s=c0(cW(dG)+af(dH,.01,.99)*cV(dG))end
E.sGoal,E.sSpeed=E.s,0 end
function E:Cling(dD,dE)
cU()
dE/=G
local dF=dD==l and dE or cS.Y-dE
self.docked=true
self.s=c0(cW(dD)+af(dF,1,cS.Y-1))
self.sGoal,self.sSpeed=self.s,0
du()end
function E:Pour(dD)
cU()
cJ()
self.opening=nil
if self.mode=="Hidden"then
self.mode="Window"
dm()
dB()
dA(0)
I.Visible=true end
dA(1,h.Press)
au(h.Press.Time,dD)end
function E:Shrink()
self.opening=nil
dA(1)
dn"Drag"
dc=function()
if self.mode=="Drag"and not db then
dn"Rest"end end end
function E:Grow(dD)
cU()
dn"Window"
self.opening=function(dE,dF,dG)
if dG-dE<(c6[3]-c6[1])*.8 then
return end
self.opening=nil
dD()
dA(0,h.Hover)
local dH=B
au(h.Hover.Time,function()
if dH~=B or self.mode~="Window"then
return end
self:Hide()end)end end
function E:Hide()
dj(dh)
dj(di)
if cQ then
cQ.Watch(false)end
ax.CountFrames("pill",false)
I.Visible=false
self.mode,self.opening,dc,self.near="Hidden",nil,nil,false end
function E:Beside(dD,dE)
return cY(self.sGoal)==dD and c6[4]>cS.Y-dE end
function E:Retitle()
cG.Text=y
if cQ then
cQ.Title.Text=y end
cJ()
if self.mode~="Hidden"then
dm()
dg()end end
function E:Refit()
local dD,dE=cY(self.sGoal)
local dF=dE/ae(1,cV(dD))
local dG,dH=self.at and self.at.X/cS.X,self.at and self.at.Y/cS.Y
cU()
self.s=c0(cW(dD)+dF*cV(dD))
self.sGoal,self.sSpeed=self.s,0
if self.at then
self.at=ad(dG*cS.X,dH*cS.Y)end
if self.mode=="List"then
dn"Rest"end
if self.mode~="Hidden"then
dB()end end
e:OnUnload(function()
dj(dh)
dj(di)
if cQ then
cQ.Watch(false)end
F:Destroy()end)
s.ScreenGui:GetPropertyChangedSignal"DisplayOrder":Connect(function()
F.DisplayOrder=s.ScreenGui.DisplayOrder+1 end)
bK(F)
dC()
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
local I,J,K=v.Position,v.Size,bR.CurrentCamera and bR.CurrentCamera.ViewportSize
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
function aR.Search(o,p)
local q=o.Window
local function r(s)
local t
while true do
if not s.Visible or s.Tabbox and not s.Tabbox.Visible then
return nil end
if s.Type=="Settings"then
t=s.Parent
if not t.Visible then
return nil end end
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
aj(y,{Name=F,Path=B,Rank=J*10+C,Index=#y,Tab=D,Go=E})end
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
if G and not I and D.Text and D.Text~=""and D.Visible and D.Parent.Visible then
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
local y=b("Frame",{Name="SearchPanel",Size=c(i,0),ClipsDescendants=true})
bo(y,12,40)
local z=af(ah((o:PlacePopup(y,p,8,x)-n-4)/k),1,l)
local A=aD(y,"search",nil,15,3)
if A then
A.Position=c(25,j/2)
g(A,{ImageColor3="TextMuted"})end
g(b("Frame",{Position=c(12,j),Size=d(1,-24,0,1),BackgroundTransparency=.82,ZIndex=3},y),{BackgroundColor3="Rim"})
local B=g(b("TextBox",{Name="Search",BackgroundTransparency=1,Position=c(47,0),Size=d(1,-59,0,j),Text="",PlaceholderText="Search the menu",TextSize=14,TextXAlignment=aq.Left,ClearTextOnFocus=false,ZIndex=3},y),{TextColor3="TextPrimary",PlaceholderColor3="TextMuted",FontFace=a6.Medium.FontFace})
a5(B)
local C=b("ScrollingFrame",{Name="Results",BackgroundTransparency=1,Position=c(0,n),Size=d(1,0,0,k),CanvasSize=d(),ScrollBarThickness=2,ScrollingDirection=Enum.ScrollingDirection.Y,ZIndex=2},y)
g(C,{ScrollBarImageColor3="Accent"})
local D=g(as(C,{FontFace=aw,TextSize=13,TextXAlignment=aq.Center,Size=d(1,0,0,k-2),ZIndex=3}),{TextColor3="TextMuted"})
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
local O=b("TextButton",{Name="Result",BackgroundTransparency=1,Position=c(6,(J-1)*k),Size=d(1,-12,0,k),ZIndex=3},C)
if L then
local P=a8(O,8,2)
P.Position,P.Size=d(.5,0,.5,-1),d(1,0,1,-2)
bC(O,3,26,26).Position=N
if not e.IsMobile then
local Q=aB("Enter",11,Enum.Font.GothamBold)+14
M-=Q+6
local R=g(as(O,{Name="Enter",Text="Enter",TextSize=11,TextXAlignment=aq.Center,BackgroundTransparency=.84,AnchorPoint=ad(1,.5),Position=d(1,-9,.5,-1),Size=c(Q,20),ZIndex=4}),{BackgroundColor3="LensTint",TextColor3="TextSecondary"})
an(R,6)end else
local P=g(b("Frame",{Size=d(1,0,1,-2),BackgroundTransparency=1,ZIndex=2},O),{BackgroundColor3="LensTint"})
an(P,8)
O.MouseEnter:Connect(function()
ac(P,h.Hover,{BackgroundTransparency=.92})end)
O.MouseLeave:Connect(function()
ac(P,h.Leave,{BackgroundTransparency=1})end)end
local P=L and aM or"TextSecondary"
local function Q(R,S,T,U)
return g(as(O,{FontFace=aw,TextSize=R,Position=c(41,S),Size=c(M,T),ZIndex=4}),{TextColor3=U})end
K={Button=O,Name=Q(13,4,16,"TextPrimary"),Path=Q(11,20,14,"TextMuted")}
K.Letter=g(as(O,{TextSize=12,TextXAlignment=aq.Center,Position=c(9,9),Size=c(20,20),ZIndex=4}),{TextColor3=P})
K.Icon=g(b("ImageLabel",{Name="Icon",BackgroundTransparency=1,AnchorPoint=ad(.5,.5),Position=N,Size=c(17,17),ScaleType=Enum.ScaleType.Fit,ZIndex=4},O),{ImageColor3=P})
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
a.ShowTab(G,N.Icon,N.Letter,O.Tab)end end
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
function a.Answer(m,n,o)
local p=o.Main
local function q()
return if p then 0 elseif o.Bare then 1 else a.Button.Clear(o)end
local r=if p then.6 elseif o.Bare then 1 else a.Button.Rim(o)
local s=g(b("TextButton",{Name="Answer",ZIndex=3},m),{BackgroundColor3=function()
return p and ar(1,1,1)or a.Button.Color(o)end,BackgroundTransparency=q})
ap.Corner(s,9,"ButtonCorner",9)
g(b("UIGradient",{},s),p and{Color=a1}or a2("Buttons",90))
local t=g(ap.Border(s,r),{Color=o.Risky and"Danger"or p and"Accent"or"Rim"})
local u=g(as(s,{Text=tostring(n),TextSize=13,TextXAlignment=aq.Center,Position=c(6,0),Size=d(1,-12,1,0),ZIndex=4}),{TextColor3=function()
return p and aM()or a.Button.Text(o)end,TextTransparency=function()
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
function a.Variant(m)
return{Risky=m=="Destructive",Main=(m or"Primary")=="Primary",Bare=m=="Ghost"}end
function aR.Dialog(m)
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
local z=b("Frame",{Name="Dialog",Size=c(i,0),ClipsDescendants=true})
local A=z
bo(z,12,40)
local function B()
return p.TitleColor or aa.TextPrimary end
local C=p.Icon and aD(z,p.Icon,nil,18,3)
local D=C and 26 or 0
if C then
C.Position=c(j+9,j+10)
g(C,{ImageColor3=B})end
local function E(F,G,H,I,J)
return g(as(z,{Name=F,Text=tostring(G),FontFace=I,TextSize=H,RichText=F=="Description",TextWrapped=true,TextTruncate=aH.None,TextYAlignment=Enum.TextYAlignment.Top,AutomaticSize=az.Y,ZIndex=3}),{TextColor3=J})end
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
J,G.AutomaticSize,G.TextTruncate,G.Size=L,az.None,aH.AtEnd,c(l,L)end
G.Position=c(j,j+I+8)
I+=8+J end
return j+I+K+j end
local function I(J)
return ah(ae(8,(m.Holder.Size.Y.Offset-J)/2))end
local function J()
if not x or not w then
return end
local K=m.Scale.Scale
local L=ah(H(F.AbsoluteSize.Y/K,G.AbsoluteSize.Y/K)+.5)
x.Fit(L,not q and I(L)or nil)end
local function K()
table.sort(v,function(L,M)
return if L.Order==M.Order then tostring(L.Key)<tostring(M.Key)else L.Order<M.Order end)
for L,M in ab(v)do
local N,O=ah((L-1)*(l+8)/#v),ah(L*(l+8)/#v)-8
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
aE(o,s)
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
G.Text,G.AutomaticSize,G.TextTruncate,G.Size=tostring(M or""),az.Y,aH.None,c(l,0)
J()end
function s:RemoveFooterButton(M)
L(M,function(N)
N.Button:Destroy()
aE(v,N)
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
local T,U=a.Answer(A,P,Q)
aj(v,{Key=N,Order=O,Button=T,Label=U,Text=P,Look=Q,Run=R})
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
M(N,O.Order or 0,O.Title or N,a.Variant(O.Variant),O.Callback,O.WaitTime)end
if t then
for N,O in ab(t)do
M(O.Key,O.Order,O.Text,O.Look,O.Run)end elseif p.FooterButtons then
for N,O in pairs(p.FooterButtons)do
s:AddFooterButton(O.Id or N,O)end else
for N,O in ab(p.Buttons or r and not p.Func and{}or{"Cancel",{Text="OK",Func=p.Func,Primary=true}})do
if al(O)=="string"then
O={Text=O}end
M(N,N,O.Text or O[1]or"OK",{Risky=O.Risky,Main=O.Primary and not O.Risky},O.Func or O.Callback)end end
local N=H(b3(F.Text,15,l-D),b3(G.Text,13,l))
local O=q
if O then
m:PlacePopup(z,O,8,N)else
z.Position=c(ah((m.Holder.Size.X.Offset-i)/2),I(N))
O=b("Frame",{Name="Middle",BackgroundTransparency=1,AnchorPoint=ad(.5,.5),Position=d(.5,0,0,z.Position.Y.Offset+N/2),Size=c(80,2)},m.Holder)end
x=h.Pour(m,z,O,i,N,true)
A=z.Inner
for P,Q in ab{F,G}do
Q:GetPropertyChangedSignal"AbsoluteSize":Connect(J)end
local P=b("TextButton",{Name="Shade",BackgroundColor3=ar(),BackgroundTransparency=1,Size=ag(1,1),ZIndex=0},x.Shell)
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
aj(o,s)else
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
if al(p)=="table"then
return m:Ask(p)end
return m:Ask(q or{},nil,p)end end end
do
local i,j,k=48,16,220
local l={FontFace=aw,TextWrapped=true,TextTruncate=aH.None,AutomaticSize=az.Y,Size=ag(1,0)}
local m={Title="FishyUI",IconSize=c(30,30),LoadingIconTweenTime=1,CurrentStep=0,TotalSteps=10,ShowSidebar=false,AutoResizeHeight=false,AlwaysOnTop=true,WindowWidth=450,WindowHeight=275,ContentWidth=450,SidebarWidth=250,IsError=false,Destroyed=false}
function e:CreateLoading(n)
if self.ActiveLoading then
warn"[FishyUI] there is a loading screen already"
return self.ActiveLoading end
cx(self)
local o=aV(m,n)
o.BaseWindowHeight,o.WindowErrorHeight=o.WindowHeight,o.WindowHeight
local p={Info=o,Window={},Found={}}
local q,r,s,t=cy(p,"Loading",a.Current.set.WindowCorner or self.CornerRadius,o.AlwaysOnTop)
o.ScreenGui=q
r.Position,r.Visible,t.Active,s.Scale=ag(.5,.5),true,true,.9
aR.Dialog(p)
local function u(v,w,x)
return b("Frame",{Name=v,BackgroundTransparency=1,LayoutOrder=x,ZIndex=3},w)end
local function v(w,x,y,z)
local A=bE(x)
return A and e:CreateIcon(A,{AnchorPoint=ad(.5,.5),Position=ag(.5,.5),Size=y,ImageColor3=function()
return z or A.IconName and aa.Accent or ar(1,1,1)end},false,w)end
local w,x=u("TopBar",t),j
w.Active=true
w.InputBegan:Connect(function(y)
if not aN(y)then
return end
local z,A=y.Position,r.Position
aS(y,function(B)
r.Position=A+c(B.X-z.X,B.Y-z.Y)end)end)
local y=v(w,o.Icon,o.IconSize)
if y then
local z=o.IconSize.X.Offset
y.Position,x=d(0,j+z/2,.5,0),j+z+10 end
g(as(w,{Text=o.Title,TextSize=16,Position=c(x,0),Size=d(1,-x-j,1,0)}),{TextColor3="TextPrimary"})
g(b("Frame",{Position=d(0,j,1,0),Size=d(1,-j*2,0,1),BackgroundTransparency=.82},w),{BackgroundColor3="Rim"})
local function z(A,B,C)
local D=u("Page",t)
D.Position=c(j,A)
return D,aX(D,B),function(E,F,G,H)
return g(as(D,aV(l,{LayoutOrder=E,TextSize=F,TextXAlignment=C,FontFace=H or aw})),{TextColor3=G})end end
local A,B,C=z(i,12,aq.Center)
B.VerticalAlignment=Enum.VerticalAlignment.Center
local D=u("IconHolder",A,1)
D.Size=c(64,64)
local E,F=C(2,16,"TextPrimary",bj),C(3,13,"TextSecondary")
E.Visible,F.Visible=false,false
local G,H=u("Steps",A,4),aK()
local I,J=a.Bar(G,1,"TextMuted",H),a.Bar(G,2,"Accent",H)
local K=C(5,12,"TextMuted")
local L,M,N=z(i+j,8,aq.Left)
L.Visible=false
N(1,16,"Danger",bj).Text="Error"
local O,P=N(2,13,"TextSecondary"),u("Buttons",L,3)
P.Size,P.AutomaticSize=ag(1,0),az.Y
local Q
local function R()
if o.Destroyed then
return end
if Q then
Q:Cancel()end
D:ClearAllChildren()
local S=o.LoadingIconColor
local T=v(D,o.LoadingIcon,ag(1,1),S)
if not T then
local U=b("Frame",{BackgroundTransparency=1,Position=c(10,10),Size=c(44,44)},D)
b("UICorner",{CornerRadius=ao(.5,0)},U)
T=b("UIGradient",{Transparency=aU(0,0,.35,.1,.8,.85,1,.9)},g(b("UIStroke",{Thickness=4},U),{Color=function()
return S or aa.Accent end}))end
local U=o.LoadingIconTweenTime
Q=U>0 and ac(T,TweenInfo.new(U,Enum.EasingStyle.Linear,Enum.EasingDirection.Out,-1),{Rotation=360})end
a.Setters(o,{"LoadingIcon","LoadingIconColor","LoadingIconTweenTime"},R)
R()
local S=u("SideBar",t)
S.Visible=false
local T=b("Frame",{Position=c(0,8),Size=d(1,-8,1,-16)},S)
bB(T,10)
local U=g(b("ScrollingFrame",{BackgroundTransparency=1,Size=ag(1,1),CanvasSize=d(),AutomaticCanvasSize=az.Y,ScrollBarThickness=2},T),{ScrollBarImageColor3="Rim"})
local V=ao(0,12)
b("UIPadding",{PaddingTop=V,PaddingBottom=V,PaddingLeft=V,PaddingRight=V},U)
aX(U,f.ElementGap)
local W=bF(p)
local X,Y=W.Scope,ba(p,W)
function W.Attach()end
Y.Frame,Y.Container,Y.BoxHolder,Y.Tab,o.Sidebar=U,U,U,Y,Y
Y.Elements,Y.DependencyBoxes,Y.DependencyGroupboxes,Y.Tabboxes={},{},{},{}
function Y:Resize()end
local function Z()
o.CurrentStep=af(o.CurrentStep,0,o.TotalSteps)
local _=G.Size.X.Offset//a9
I(0,_,_,_*a9,.78)
J(0,ah(_*o.CurrentStep/ae(1,o.TotalSteps)+.5),_,_*a9,0)
K.Text=string.format("%d/%d",o.CurrentStep,o.TotalSteps)end
a.Setters(o,{"CurrentStep","TotalSteps"},Z)
local function _(cG)
return cG.AbsoluteContentSize.Y/s.Scale end
function o:UpdateLayout()
if o.Destroyed then
return end
local cG,cH=o.ShowSidebar,be()
local cI=e.IsMobile and cH.X<cH.Y
local cJ=cG and o.ContentWidth or o.WindowWidth
if cI then
cJ=ai(cJ,cH.X-24)end
local cK=cJ-j*2
w.Size,L.Size=c(cJ,i),c(cK,0)
if o.IsError then
o:RecalculateErrorHeight()end
local cL=o.IsError and o.WindowErrorHeight or o.WindowHeight
A.Size=c(cK,cL-i)
G.Size=c(af(cK*.7//a9,1,a0)*a9,4)
Z()
local cM=ad(cJ,cL)
if cI then
S.Position,S.Size=c(8,cL),c(cJ-8,k)
if cG then
cM+=ad(0,k)end else
S.Position,S.Size=c(cJ,0),c(o.SidebarWidth,cL)
if cG then
cM+=ad(o.SidebarWidth,0)end end
ac(s,h.Move,{Scale=ai(1,(cI and 1 or f.ViewportFill)*cH.X/cM.X,cH.Y*f.ViewportFill/cM.Y)*a.ScaleFor(cM.X,cM.Y)})
ac(r,r.Size.X.Offset>0 and h.Move or h.Now,{Size=c(cM.X,cM.Y)})
if cG==not X.hidden then
return end
X.hidden=not cG
if cG then
S.Visible=true
W:Schedule()
bU(X)
W:CatchUp()else
au(h.Move.Time,function()
S.Visible=not X.hidden end)end end
a.Setters(o,{"WindowHeight","WindowWidth","ContentWidth","SidebarWidth"},o.UpdateLayout)
function o:RecalculateLoadingHeight()
if o.AutoResizeHeight then
o.WindowHeight=ae(o.BaseWindowHeight,i+j*3+_(B))end end
function o:RecalculateErrorHeight()
o.WindowErrorHeight=i+j*2+_(M)end
local function cG(cH,cI)
cH.Text,cH.Visible=cI,cI~=""
o:RecalculateLoadingHeight()
o:UpdateLayout()end
function o:SetMessage(cH)
cG(E,cH)end
function o:SetDescription(cH)
cG(F,cH)end
function o:ShowSidebarPage(cH)
o.ShowSidebar=cH
o:UpdateLayout()end
function o:SetErrorMessage(cH)
cG(O,cH)end
function o:ShowErrorPage(cH)
o.IsError,A.Visible,L.Visible=cH,not cH,cH
o:ShowSidebarPage(o.ShowSidebar and not cH)end
function o:SetErrorButtons(cH)
P:ClearAllChildren()
b("UIListLayout",{FillDirection=Enum.FillDirection.Horizontal,HorizontalAlignment=Enum.HorizontalAlignment.Right,Padding=ao(0,8),Wraps=true},P)
local cI={}
for cJ in pairs(cH)do
aj(cI,cJ)end
table.sort(cI,function(cJ,cK)
return tostring(cJ)<tostring(cK)end)
for cJ,cK in ab(cI)do
local cL=cH[cK]
local cM=tostring(cL.Title or cK)
local cN=a.Answer(P,cM,a.Variant(cL.Variant))
cN.Size=c(aB(cM,13,Enum.Font.GothamBold)+30,30)
cN.MouseButton1Click:Connect(function()
at"Press"
e:SafeCallback(cL.Callback,o)end)end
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
task.defer(b2)
if not e.Toggled then
e:Toggle(true)end end
function o:Continue()
o:Destroy()end
if self.Toggled then
self:Toggle(false)end
self.ActiveLoading=o
bK(q)
o:UpdateLayout()
q:GetPropertyChangedSignal"AbsoluteSize":Connect(function()
r.Position=ag(.5,.5)
o:UpdateLayout()end)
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
m=b("ScreenGui",{Name="FishyUIFloats",ResetOnSpawn=false,ZIndexBehavior=Enum.ZIndexBehavior.Sibling,DisplayOrder=1001})
if not e.Unloaded then
bK(m)end
e:GiveSignal{Disconnect=function()
m:Destroy()end}end
return m end
local function n()
return true end
setmetatable(e,{__index=function(o,p)
if al(p)~="string"then
return end
local q=rawget(e,"Window")
if p=="Floats"or p=="Overlay"then
return i()end
if p=="ActiveTab"then
return q and q.ActiveTab end
if p=="IsLightTheme"then
return bz()>.5 end
if p:find"%l+Info$"then
return h.Move end
return(p:find"Cursor"or p:find"^Update")and n or nil end})
e.Cursor=setmetatable({},{__index=function()
return n end})
e.Tabs={}
function e:AddToRegistry(o,p)
bv(o)
self.Registry[o]=p end
function e:RemoveFromRegistry(o)
bv(o)end
function e:UpdateColorsUsingRegistry()
local o,p=self.Scheme,{}
for q,r in pairs(o)do
if(a.Synced[q]or r)~=r then
p[q]=r end end
if p.Font then
self:SetFont(p.Font)end
if not next(p)then
return bd()end
local q,r=p.AccentColor,p.BackgroundColor
p.Accent=q and q:Lerp(ar(1,1,1),.2)
if r then
p.DarkColor=p.DarkColor or r:Lerp(ar(),.2)end
self:ApplyScheme(p,true)
bw()end
function e:SetFont(o)
if al(o)=="EnumItem"then
o=Font.fromEnum(o)end
local p=o.Family
for q,r in pairs(a.Fonts)do
if r.Family==p then
p=q
break end end
a.Fonts[p]=a.Fonts[p]or{Name=p,Family=p,Weights={400,700},Room=1.12}
self:SetFontFamily(p)end
function e:SetBackgroundImage(o)
self.Scheme.BackgroundImage=o
local p=self.Window
self:SafeCallback(p and p.SetBackgroundImage,p,o)end
function e:GetBetterColor(o,p)
p*=(self.IsLightTheme and-4 or 2)/255
return ar(af(o.R+p,0,1),af(o.G+p,0,1),af(o.B+p,0,1))end
function e:GetLighterColor(o)
local p,q,r=o:ToHSV()
return Color3.fromHSV(p,ae(0,q-.1),ai(1,r+.1))end
function e:GetDarkerColor(o)
return o:Lerp(ar(),.5)end
function e:GetKeyString(o)
return o.EnumType==Enum.KeyCode and o.Value>33 and o.Value<127 and string.char(o.Value)or o.Name end
function e:GetTextBounds(o,p,q,r)
local s=self.DPIScale
local t=bQ:GetTextBoundsAsync(b("GetTextBoundsParams",{Text=o,RichText=true,Font=p,Size=q*s,Width=r and r*s or be().X-32}))
return math.ceil(t.X/s),math.ceil(t.Y/s)end
function e:MouseIsOverFrame(o,p)
local q,r=o.AbsolutePosition,o.AbsoluteSize
return p.X>=q.X and p.X<=q.X+r.X and p.Y>=q.Y and p.Y<=q.Y+r.Y end
function e:Validate(o,p)
if al(o)~="table"then
return p end
for q,r in pairs(p)do
if al(q)~="number"and(o[q]==nil or al(r)=="table")then
o[q]=self:Validate(o[q],r)end end
return o end
function e:GetIcon(o)
return bE(o)end
e.GetCustomIcon=e.GetIcon
function e:ApplyLucideIcon(o,p,q)
o.Rotation=q or o.Rotation
return self:ApplyIcon(o,p)end
function e:MakeLine(o,p)
return g(b("Frame",aV({BackgroundTransparency=.8,ZIndex=o.ZIndex},p),o),{BackgroundColor3="Rim"})end
function e:AddOutline(o)
local p=g(ap.Border(o),{Color="Rim",Transparency=bn})
return p,p end
function e:MakeOutline(o,p,q)
local r=b("Frame",{BackgroundTransparency=1,Size=ag(1,1),ZIndex=q or 1},o)
an(r,p or 0)
self:AddOutline(r)
return r,r end
function j(o)
local p,q=o:FindFirstAncestorWhichIsA"LayerCollector",o.Position
local r=p.AbsolutePosition-o.AbsolutePosition
local s=r+(p.AbsoluteSize.X>0 and p.AbsoluteSize or be())-o.AbsoluteSize
return function(t)
o.Position=q+c(ae(r.X,ai(t.X,s.X)),ae(r.Y,ai(t.Y,s.Y)))end end
function k(o,p)
return o.InputBegan:Connect(function(q)
local r=aN(q)and p()
if not r then
return end
local s,t=q.Position,false
aS(q,function(u)
local v=u-s
t=t or v.Magnitude>f.TapSlop
if t then
r(v)end end)end)end
function e:MakeDraggable(o,p,q,r)
self:GiveSignal(k(p,function()
return(q or self.Toggled)and not(r and self.CantDragForced)and j(o)end))end
function e:MakeResizable(o,p,q)
self:GiveSignal(k(p,function()
local r=o.Size
return function(s)
o.Size=d(r.X.Scale,ae(self.MinSize.X,r.X.Offset+s.X),r.Y.Scale,ae(self.MinSize.Y,r.Y.Offset+s.Y))
self:SafeCallback(q)end end))end
function e:AddTooltip(o,p,q)
local r={Disabled=false}
local s,t=bP(q,function()
return r.Disabled and p or not r.Disabled and o end)
local u=q.Destroying:Connect(function()
r:Destroy()end)
r.Signals={self:GiveSignal(s),self:GiveSignal(t),self:GiveSignal(u)}
function r:Destroy()
for v,w in ab(r.Signals)do
w:Disconnect()
aE(e.Signals,w)end
if e.Window then
e.Window._W:HideTooltip(q)end end
return r end
function l(o)
an(o,10)
return e:AddOutline(g(o,{BackgroundColor3=function()
return bf(.5)end})),bx(o,10,.8,1)end end
do
local m=14
local n=e.DraggableElements
local o,p
do
local q,r={},false
local function s(t)
local u,v,w=t.AbsoluteSize,t.Size,e.Scales[t]
w=w and w.Scale or 1
return ae(u.X,v.X.Offset*w),ae(u.Y,v.Y.Offset*w)end
function p(t)
local u,v=i().AbsoluteSize.X,e.Scales[t]
return((u>0 and u or be().X)-12)/(v and v.Scale or 1)end
local function t(u,v)
local w,x=s(u)
local y,z=6,nil
repeat
z=false
for A,B in ab(v)do
local C,D,E=B.Position,s(B)
local F=C.Y.Offset+E
if C.X.Offset<6+w and C.Y.Offset<y+x and F>y then
y,z=F+6,true end end until not z
u.Position=c(6,y)
j(u)(Vector2.zero)
q[u]=u.Position end
local function u()
if r then
return end
r=true
task.defer(function()
r=false
local v,w={},{}
for x,y in ab(n)do
if ap.Bound[y]then
ap.Bound[y]()end
if y.Position~=q[y]then
j(y)(Vector2.zero)end
aj(y.Position==q[y]and v or w,y)end
table.sort(v,function(x,y)
return x.Position.Y.Offset<y.Position.Y.Offset end)
for x,y in ab(v)do
t(y,w)
aj(w,y)end end)end
local function v(w)
e.Scales[w],q[w]=nil,nil
aE(n,w)end
function o(w,x)
for y,z in ab(table.clone(n))do
if not z.Parent then
v(z)end end
w.Active=true
w.Parent=i()
if not x then
e.Scales[w]=b("UIScale",{Scale=a.ScaleFor(200,40)},w)end
t(w,n)
aj(n,w)
local y,z=w.Parent:GetPropertyChangedSignal"AbsoluteSize":Connect(u),w.AbsoluteSize.Y
w:GetPropertyChangedSignal"AbsoluteSize":Connect(function()
local A=w.AbsoluteSize.Y
if A~=z then
u()end
z=A end)
w.Destroying:Connect(function()
y:Disconnect()
v(w)end)end end
local q={}
q.__index=q
function q:_fit()
local r,s,t=self._ui,self.IconImage,self._size
local u,v=r.Text:gsub("<.->",""):gsub("\n","\n")
local w=u==""and s
local x,y=s and not w and t+6 or 0,if w then.5 elseif tostring(self._side):lower()=="right"then 1 else 0
local z=w and c(t+12,t+12)or c(ai(aB(u,14,Enum.Font.GothamBold)+m*2+x,p(r)),math.ceil(18+(14+v*17)*aZ()))
r.TextXAlignment=aq[x==0 and"Center"or y==0 and"Right"or"Left"]
if s then
s.Size,s.Position=c(t,t),d(y,(.5-y)*t,.5,0)end
if z==r.Size then
return end
r.Size=z
if r.Parent then
j(r)(Vector2.zero)end end
function q:SetText(r)
self._ui.Text=tostring(r)end
function q:SetVisible(r)
self._ui.Visible=r end
function q:SetIcon(r)
if self.IconImage then
self.IconImage:Destroy()end
self.IconImage=aD(self._ui,r,nil,16,2)
if self.IconImage then
g(self.IconImage,{ImageColor3="TextPrimary"})end
self:_fit()end
function q:SetIconPosition(r)
self._side=r
self:_fit()end
function q:SetIconSize(r)
self._size=r
self:_fit()end
function q:Destroy()
self.Destroyed=true
for r,s in pairs(self.Connections)do
s:Disconnect()end
aE(n,self._ui)
e.Scales[self._ui]=nil
self._ui:Destroy()end
local function r(s,t,u)
local v=b(s,{Name="Float",BackgroundTransparency=0,TextSize=14,RichText=true,TextTruncate=aH.AtEnd,Text=tostring(t.Text or"")})
local w,x=l(a5(g(v,{FontFace=a6.Bold.FontFace,TextColor3="TextPrimary"})))
b("UIPadding",{PaddingLeft=ao(0,m),PaddingRight=ao(0,m)},v)
x.Position,x.Size=c(-m,0),d(1,m*2,1,0)
local y=setmetatable({Connections={},Destroyed=false,_ui=v,_side=t.IconPosition,_size=t.IconSize or u},q)
y[s:sub(5)]=v
y:SetIcon(t.Icon)
local function z()
y:_fit()end
ap.Bind(v,z)
v:GetPropertyChangedSignal"Text":Connect(z)
local A
k(v,function()
A=false
local B=j(v)
return not t.ExcludeDragging and function(C)
A=true
B(C)end end)
if s=="TextButton"then
v.MouseEnter:Connect(function()
ac(w,h.Hover,{Transparency=0})
at"Hover"end)
v.MouseLeave:Connect(function()
ac(w,h.Leave,{Transparency=bn()})end)
v.MouseButton1Click:Connect(function()
if A then
return end
at"Press"
e:SafeCallback(t.Callback or t.Func,y)end)end
o(v,t.ExcludeScaling)
return y end
function e:AddDraggableLabel(s,t,u)
return r("TextLabel",al(s)=="table"and s or{Text=s,Icon=t,IconPosition=u},16)end
function e:AddDraggableButton(s,t,u,v)
return r("TextButton",al(s)=="table"and s or{Text=s,Func=t,ExcludeScaling=u,ExcludeDragging=v},16)end
function e:AddDraggableImageButton(s,t,u,v,w)
return r("TextButton",al(s)=="table"and s or{Icon=s,IconSize=t,Func=u,ExcludeScaling=v,ExcludeDragging=w},24)end
function e:AddDraggableMenu(s)
local t=b("Frame",{Name="Float",AutomaticSize=az.XY})
ap.Bind(t,function()
t.Size=c(ai(aB(s,14,Enum.Font.GothamBold)+m*2,p(t)),35)end)
l(t)
local u=g(as(t,{Text=s,Size=d(1,0,0,34),Active=true}),{TextColor3="TextPrimary"})
local v=b("Frame",{Name="Container",BackgroundTransparency=1,AutomaticSize=az.XY,Position=c(0,35),Size=ag(1,0)},t)
aX(v,7)
local w=ao(0,7)
b("UIPadding",{PaddingTop=w,PaddingBottom=w,PaddingLeft=w,PaddingRight=w},v)
self:MakeDraggable(t,u,true)
o(t)
return t,v,u,self:MakeLine(t,{Position=c(0,34),Size=d(1,0,0,1)}),b("UIPadding",{PaddingLeft=ao(0,m)},u)end
local s
function e:SetWatermarkVisibility(t)
s=s or self:AddDraggableLabel""
s:SetVisible(t)end
function e:SetWatermark(t)
if not s then
self:SetWatermarkVisibility(false)end
s:SetText(t)end end end
do
local i=.45
local j=1/255
function e:Toggle(k)
if self.Unloaded or not self.Window then
return end
if k==nil then
k=not self.Toggled end
if k and self.ActiveLoading then
return end
local l=self.Window._W
if l and l.Customizing and not k then
l.Customizing.Close(true)end
self.Toggled=k
if not k then
aJ.Release()end
self.Window:_setVisible(k)
l.AskAgain()end
function a.Wear()
if e.ThemeMorph then
e.ThemeMorph:Disconnect()
e.ThemeMorph=nil end
local k,l=a.Resolve(a.Current)
a.Painted=l
for m,n in pairs(k)do
aa[m]=n end end
function e:_showLook(k,l,m)
if self.Unloaded then
return end
local n=false
for o in pairs(a.Settings)do
n=n or k.set[o]~=a.Current.set[o]end
a.Current=k
self.Theme=k.name or a.DEFAULT_NAME
local function o()
a.Wear()
bd(m)
bw()
self:UpdateKeybindFrame()
local p=self.Window and self.Window._W
if p and p.Customizing then
p.Customizing.Refresh()end end
if bY()then
n=true end
local p=self.Window
local q=p and p._W
if n then
ap.Apply()end
if q and n then
p:SetCornerRadius(k.set.WindowCorner or q.Info.OwnCornerRadius)end
if l and l>0 then
if self.ThemeMorph then
self.ThemeMorph:Disconnect()end
local r,s=a.Resolve(k)
local t,u,v={},0,0
for w,x in pairs(r)do
if aa[w]~=x then
t[w]=aa[w]end end
local w={}
for x,y in pairs(s)do
if a.Painted[x]then
w[x]={a=a.Painted[x],b=y}end end
a.Painted=table.clone(s)
local x=q and q.Holder.Visible and a.OutOfSight(p)
self.ThemeMorph=bi.Heartbeat:Connect(function(y)
u+=y
if u>=l then
return o()end
if u-v<1/61 then
return end
v=u
local z=ci:GetValue(u/l,Enum.EasingStyle.Quint,Enum.EasingDirection.Out)
for A,B in pairs(t)do
local C,D=r[A],aa[A]
if al(B)=="number"then
local E=B+(C-B)*z
if ak(E-D)>=j then
aa[A]=E end else
local E=B:Lerp(C,z)
if ae(ak(E.R-D.R),ak(E.G-D.G),ak(E.B-D.B))>=j then
aa[A]=E end end end
for A,B in pairs(w)do
local C={}
for D=0,4 do
local E=D/4
C[D+1]=bb(E,a.Sample(B.a.Stops,E):Lerp(a.Sample(B.b.Stops,E),z))end
a.Painted[A]={Sequence=aP(C),Color=B.b.Color,Stops=B.b.Stops,Angle=B.a.Angle+(B.b.Angle-B.a.Angle)*z}end
bd(true,not(q and q.Holder.Visible),x and x())end)else
o()end
if q then
q:OnThemeChanged()
if p.OnThemeChanged then
task.spawn(p.OnThemeChanged,self.Theme)end end end
function e:_mayRestyle()
return not a.Current.mine or self.PlayerActed==true end
function e:SetTheme(k)
if self.Unloaded then
return false end
local l=a.Find(k)
if not l and not rawget(aQ,k)then
return k==a.DEFAULT_NAME end
if not self:_mayRestyle()then
return true end
local m=l and a.Copy(l.look)or{base=k,paint={},set={}}
m.name,m.mine=k,l~=nil
self.AccentGradient=nil
self:_showLook(m,i)
a.Save()
return true end
function e:SetAccentGradient(k)
self.AccentGradient=k
if not self:_mayRestyle()then
return end
local l
if k then
l={}
for m,n in ab(k.Keypoints)do
aj(l,{color=n.Value,position=n.Time})end end
a.Current.paint.Accent=l and{stops=l,angle=0}or nil
local m,n=a.Resolve(a.Current)
a.Painted=n
aa.Accent,aa.AccentDeep=m.Accent,m.AccentDeep
bd(true)
bw()
local o=self.Window and self.Window._W
if o and o.Customizing then
o.Customizing.Refresh()end end
function e:FactoryReset()
a.ClearPrefs()
cd()
self.AccentGradient=nil
self:_showLook({base=a.START,paint={},set={}},i)
a.Save()
return true end
function e:ApplyScheme(k,l)
if al(k)~="table"then
return false end
if not self:_mayRestyle()then
return true end
local m=a.Copy(a.Current)
m.tokens,k=m.tokens or{},table.clone(k)
for n,o in pairs(k)do
local p=n=="OutlineColor"and"Rim"or a.Scheme[n]or n
local q=aa[p]
if q~=nil and al(o)==al(q)then
m.tokens[p]=o else
k[n]=nil end end
if k.PaneMid or k.MainColor or k.BackgroundColor then
m.paint={}
for n,o in ab{"Clear","Cards","Edge","Shine","Shadow","Popups"}do
m.set[o]=nil end elseif k.Accent or k.AccentColor then
m.paint.Accent,m.paint.Toggles,m.paint.Sliders=nil,nil,nil end
local n=m.tokens
if k.AccentColor and not k.Accent then
n.Accent=k.AccentColor:Lerp(ar(1,1,1),.22)end
if n.PaneMid and not k.Deep then
local o=n.PaneMid.G<.5
n.Deep=o and n.PaneMid:Lerp(ar(),.62)or ar(1,1,1)
n.CardFill=k.CardFill or(o and.5 or.64)
n.Ink=(n.PaneBottom or aa.PaneBottom):Lerp(ar(),o and.3 or.8)end
if k.PaneTransparency and not k.WindowClear then
n.WindowClear,n.PopupClear=ai(k.PaneTransparency*.5,.16),0 end
self:_showLook(m,nil,l)
if self.PlayerActed and not l then
a.Save()end
return true end
function e:GetScheme()
return table.clone(aa)end
function e:SetDPIScale(k)
self.DPIScale=(tonumber(tostring(k):match"[%d.]+")or 100)/100
for l,m in pairs(self.Scales)do
m.Scale=a.ScaleFor(200,40)end
if self.Window then
self.Window:_rescale()
self.Window._W.OnViewportChanged()end
if self.ActiveLoading then
self.ActiveLoading:UpdateLayout()end
self:SetNotifySide(self.NotifySide)
self:UpdateKeybindFrame()end
function e:OnUnload(k)
aj(self.UnloadSignals,k)end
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
aJ.Stop()
for k in pairs(table.clone(bW))do
k()end
for k,l in ab(self.Signals)do
pcall(function()
l:Disconnect()end)end
for k,l in ab(self.UnloadSignals)do
task.spawn(l)end
if self.ActiveLoading then
self.ActiveLoading:Destroy()end
if self.ScreenGui then
pcall(function()
self.ScreenGui:Destroy()end)end
aI(bh)
aI(bs)
if aY then
pcall(function()
aY:Destroy()end)end
if bG then
pcall(function()
bG:Destroy()end)end
for k,l in pairs(a.Voices)do
pcall(function()
l:Destroy()end)end
aI(a.Voices)
a.Forget()
aI(aC.New)
aI(aC.Lists)end
local k,l=pcall(getgenv)
l=k and l or _G
l.Library=e
return e end
