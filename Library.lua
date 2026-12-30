--!optimize 0
-- Generated from src/ by tools/build.sh: edit src/, not this. To write a script with it, read API.md instead.
--[[
    FishyUI — liquid glass UI library by Fishy Studios
    Drop-in API replacement for deividcomsono/Obsidian

    Target : Roblox client, Luau, any executor. Also previews in Studio edit mode.
    Load   : loadstring(game:HttpGet("https://raw.githubusercontent.com/centvindisc-byte/FishyUI/main/Library.lua"))()
    Icons  : Lucide (lucide.dev), ISC License, Copyright (c) Lucide Icons and Contributors; some from Feather, MIT License,
             Copyright (c) 2013-present Cole Bemis. Both in full: LICENSE-LUCIDE in the repository.
]]
local d,b,ag,aC,ac,as,ae,ai,af,ah,ak,aj,aq,ax,ab,al,aA,aJ,bh,aK,aL,aS,ap,av,aX,a3=UDim2.new,UDim2.fromOffset,UDim2.fromScale,UDim.new,Vector2.new,Color3.new,math.max,math.min,math.clamp,math.floor,math.abs,table.insert,Enum.TextXAlignment,task.delay,ipairs,typeof,Enum.AutomaticSize,Enum.UserInputType,ColorSequenceKeypoint.new,Enum.TextTruncate,table.clear,ColorSequence.new,tostring,Enum.Font,Enum.ScrollingDirection,Enum.ApplyStrokeMode
local function aQ(i)
local j=game:GetService(i)
return al(cloneref)=="function"and cloneref(j)or j end
local bp=aQ"GuiService"
local bX=aQ"HttpService"
local a6=aQ"Players"
local bq=aQ"RunService"
local bY=aQ"TextService"
local cq=aQ"TweenService"
local aN=aQ"UserInputService"
local bZ=aQ"Workspace"
local function aY(...)
local i,j={},{...}
for k=1,#j,2 do
aj(i,NumberSequenceKeypoint.new(j[k],j[k+1]))end
return NumberSequence.new(i)end
local br=Font.fromEnum(av.GothamBold)
local aw=Font.new(br.Family,Enum.FontWeight.Medium)
local b_=Font.fromEnum(av.RobotoMono)
local aB={Bold=br,Medium=aw,Mono=b_,Room=1}
local aT={Dusk={"323337 292A2E 232427 B2B5C0 AAADB8 8C8F9A D6D9E4 0E0E11 9DB3E0 7B93C8 F4F5F9 A8ABB6 060609 F1F2F6 BABDC7 9497A2","0.04 0.88 0.72 0.97 0.62 0.62",Deep="191A1D",CardFill=.66,Calm=.6},Slate={"242933 1A1E26 14171E 96A4BC 92A0B8 74829C C8D6EE 06080C 86AAD2 6A8FBB F2F6FB 98A4B8 020408 EEF2F8 B0BACA 8893A6","0.04 0.88 0.72 0.97 0.62 0.62",Deep="0F1218",CardFill=.66,Calm=.6},Sand={"353332 2A2827 222120 BEB8B0 B6B0A8 98928A E6DFD6 100F0E D6BA96 BFA079 FAF7F3 B4AEA6 080706 F5F3F0 C5C0B9 A09A92","0.04 0.88 0.72 0.97 0.62 0.62",Deep="1B1A19",CardFill=.66,Calm=.6},Amethyst={"261642 0F091B 07030F E2D2FF E8E0FF C0A6F8 DECEFF 000000 CD91FF 9D5BFF FFFFFF B2A0CD 030108 F8F6FD C0B7D8 968BB4","0.3 0.66 0.5 0.9 0.72 0.55"},Glacier={"183250 0A1526 040712 CEEAFF DEF0FF 94C6F4 C8E6FF 000814 7CD0FF 3E96EE FFFFFF 9AB8D2 01040A F4FAFF B4CCE2 809AB4","0.44 0.46 0.34 0.82 0.66 0.62",Clear=.09},Sakura={"4E1E38 1C0A18 0B040C FFD8EA FFE4F0 F6A2CC FFD2E6 0A0006 FF8EC2 E85298 FFFFFF D6AAC0 080206 FFF7FB E6C0D2 B28A9E","0.3 0.62 0.48 0.9 0.72 0.55"},Aurora={"10423E 091822 0D0618 C6FFEC D6FFF2 96CEEE BEFAE4 000808 62F2C2 26C696 FFFFFF 9ACEC0 010606 F2FFFA B0DED0 7CAA9E","0.3 0.6 0.45 0.88 0.72 0.55",Clear=.09},Onyx={"24221F 131211 0A0A09 96886E D2C4AA 968468 ECD4A4 000000 EAC278 C69646 FCF6EA ACA292 000000 F6F1E8 C0B7A8 8A8276","0.04 0.9 0.7 1 0.6 0.35"},Frost={"FCFDFF EAEFF8 D6DEEE A0AECC FFFFFF CED8EC 2E4074 2E4074 4070F0 2852D6 FFFFFF 606A84 1E2848 161A28 465068 7A8498","0.16 0.3 0.42 0.78 0.93 0.72"},Neon={"240836 0D0419 04020C FF54CC FF8CDE 5CDEFF FF7ADE 000000 48ECFF FF48C0 FFFFFF CC98E0 961496 FFF4FC DEB6E8 A27AB2","0.2 0.42 0.08 1 0.58 0.62"},Ember={"522610 1F0E08 0C0604 FFD6B2 FFE4CC F0A064 FFD0A2 080200 FF9E4A E86A28 FFFAF4 D6B092 0A0402 FFF8F0 E8C4A8 B08A6E","0.28 0.62 0.5 0.88 0.72 0.55"},Midnight={"08080A 030304 000000 484854 787882 50505A FFFFFF FFFFFF 8EA2FF 6270F2 F2F2F8 8E8E98 000000 EEEEF4 A2A2AC 666670","0.02 1 0.25 1 0.95 0.3"},Smoke={"303036 151518 08080A ECECF2 F0F0F6 B2B2BE F0F0F8 000000 EEEEF6 AAAAB8 1C1C20 AAAAB2 000000 F8F8FA C0C0C6 8C8C94","0.34 0.6 0.55 0.88 0.72 0.55",Clear=.1}}
local cF={"PaneTop PaneMid PaneBottom Rim EdgeMid EdgeLow LensTint Field Accent AccentDeep Knob Glyph Shadow TextPrimary TextSecondary TextMuted","PaneTransparency EdgeTransparency BorderTransparency SheenTransparency FieldTransparency ShadowTransparency"}
for i,j in pairs(aT)do
local k={Warning=Color3.fromRGB(255,198,112),Danger=Color3.fromRGB(255,112,132),Success=Color3.fromRGB(110,232,160)}
for l,m in ab(cF)do
local n=j[l]:gmatch"%S+"
for o in m:gmatch"%S+"do
k[o]=if l==1 then Color3.fromHex(n())else tonumber(n())end end
local l=k.PaneMid.G<.5
local m,n,o=k.TextPrimary,k.TextSecondary,k.TextMuted
k.TextSecondary=n:Lerp(m,j.Calm and.3 or l and.6 or.25)
k.TextMuted=if j.Calm then o:Lerp(n,.4)elseif l then n:Lerp(m,.42)else o:Lerp(m,.5)
k.Deep=j.Deep and Color3.fromHex(j.Deep)or l and k.PaneMid:Lerp(as(),.62)or as(1,1,1)
k.Ink=k.PaneBottom:Lerp(as(),l and.3 or.8)
k.WindowClear=j.Clear or ai(k.PaneTransparency*.5,.16)
k.CardFill=j.CardFill or(l and.5 or.64)
k.Calm=j.Calm or 0
k.PopupClear=0
aT[i]=k end
local aa=table.clone(aT.Dusk)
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
local j={bh(0,i[1].color)}
local k=0
for l,m in ab(i)do
local n=af(m.position,0,1)
if n>k+.001 and n<.998 then
aj(j,bh(n,m.color))
k=n end end
aj(j,bh(1,i[#i].color))
return aS(j)end
function a.Readable(i,j,k,l)
local m=a.Luminance(j)>.4 and as()or as(1,1,1)
for n=1,40 do
if a.Contrast(k:Lerp(i,l),j)>=a.READABLE then
break end
i=i:Lerp(m,.06)end
return i end
function a.Resolve(i)
local j=table.clone(aT[i.base]or aT.Amethyst)
local k={}
local l,m=i.paint,i.set
local n=not i.raw
local o,p=as(1,1,1),as()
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
if m=="b"and rawget(aT,n)then
j.base=n elseif m=="p"then
local o,p,q=n:match"^(%d%d?)_(%d%d?%d?)_(%x+)$"
local r=o and a.Parts[tonumber(o)]
if r and#q%8==0 then
local s={}
for t=1,ai(#q/8,r.Fill and 20 or 1)do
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
function a.Lower(i)
return(i:lower():gsub("([\195\208])([\128-\175])",function(j,k)
local l=k:byte()
if j=="\195"then
return l<159 and j..string.char(l+32)or nil end
return if l<144 then"\209"..string.char(l+16)elseif l<160 then j..string.char(l+32)else"\209"..string.char(l-32)end))end
function a.CleanName(i)
i=ap(i or""):gsub("%c",""):gsub("^%s+",""):gsub("%s+$","")
local j,k=pcall(function()
return utf8.offset(i,25)end)
return if j and k then i:sub(1,k-1)else i:sub(1,96)end
function a.FreeName(i)
local j,k=i,1
while j==a.DEFAULT_NAME or rawget(aT,j)or a.Find(j)do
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
writefile("FishyUI/"..i,al(j)=="table"and bX:JSONEncode(j)or j)end)end
do
local i
local function j()
local k=a.Read"looks.json"
if not k then
return end
local l,m=pcall(bX.JSONDecode,bX,k)
m=l and al(m)=="table"and m or{}
local n={}
if al(m.saved)~="table"then
m.saved={}end
for o,p in ab(m.saved)do
if al(p)=="table"then
n[p.name or""]=true end end
return m,n end
local function k(l)
local m=al(l)=="table"and a.Decode(l.code)
local n=m and a.FreeName(a.CleanName(l.name))
if m and n~=""and#a.Saved<24 then
aj(a.Saved,{name=n,look=m})end end
function a.Save(l)
local m,n=a.Encode(a.Current),a.Current.mine==true
local o={version=2,current=m,mine=n,saved={}}
local p,q=j()
if p and i then
for r=#a.Saved,1,-1 do
local s=a.Saved[r].name
if i.names[s]and not q[s]then
table.remove(a.Saved,r)end end
for r,s in ab(p.saved)do
if al(s)=="table"and not i.names[s.name]and not a.Find(s.name)then
k(s)end end
a.Relist()
if not l and p.current and(m==i.current or p.mine==true and not i.mine and not n)then
o.current,o.mine=p.current,p.mine==true end end
q={}
for r,s in ab(a.Saved)do
o.saved[r],q[s.name]={name=s.name,code=a.Encode(s.look)},true end
i={current=m,mine=n,names=q}
a.Write("looks.json",o)end
function a.Load()
local l,m=j()
i={names=m or{}}
if not l then
local n=a.Read"theme.txt"
return if n and n~="Amethyst"and rawget(aT,n)then{base=n,paint={},set={}}else nil end
local n=a.Decode(l.current)
if n then
n.mine=l.mine==true end
if not l.version and l.current=="FISHY1.bAmethyst"and not n.mine then
n=nil end
i.current,i.mine=n and a.Encode(n),n~=nil and n.mine
aL(a.Saved)
for o,p in ab(l.saved)do
k(p)end
return n end end
function a.Find(i)
for j,k in ab(a.Saved)do
if k.name==i then
return k,j end end
return nil end
function a.Relist()
aL(a.Order)
aj(a.Order,a.DEFAULT_NAME)
for i,j in ab(a.Saved)do
aj(a.Order,j.name)end end
setmetatable(aT,{__index=function(i,j)
if j==a.DEFAULT_NAME or j==a.Current.name then
return aa end
local k=a.Find(j)
return k and(a.Resolve(k.look))end})
local function aO()
local i=aa.Accent
local j=.3*i.R+.59*i.G+.11*i.B>.55
return j and aa.Ink or as(1,1,1)end
function a.Blend(i,j,k,l)
return aS{bh(0,i),bh(l or.5,j),bh(1,k)}end
function a.WindowColor()
if a.Painted.Window then
return a.Painted.Window.Sequence end
local i=aa.LensTint
local j=as(i.R*.6,i.G*.6,i.B*.6)
local k=if aa.PaneMid.G<.5 then ai(aa.PaneTransparency,.3)*.9 else 0
local l,m=aa.PaneTop:Lerp(aa.AccentDeep,.16*aa.Calm),aa.PaneMid:Lerp(aa.AccentDeep,.05*aa.Calm)
return a.Blend(l:Lerp(j,k),m:Lerp(j,k),aa.PaneBottom:Lerp(j,k))end
function a.WindowFoot()
local i=a.WindowColor().Keypoints
return i[ae(1,#i-1)].Value:Lerp(i[#i].Value,.6)end
local h
do
local function i(j,k)
return TweenInfo.new(j,Enum.EasingStyle[k],Enum.EasingDirection.Out)end
h={Now=i(0,"Quad"),Press=i(.1,"Quad"),Hover=i(.18,"Quart"),Leave=i(.32,"Quart"),Enter=i(.26,"Quint"),Exit=i(.16,"Quad"),Move=i(.4,"Quint")}
function h.Look()
local j,k=pcall(function()
return bp.ReducedMotionEnabled end)
h.Less=j and k==true end
h.Look()end
local aU={}
local f={ViewportFill=.94,MinWindow=ac(600,400),PhoneUnder=720,FooterHeight=28,ResizeGrip=18,HeaderButton=32,SliceBaseRadius=18,GlowRingInset=28,SidebarWidth=208,SidebarInset=12,SidebarPad=4,BrandHeight=56,TabHeight=32,TabGap=2,TabRadius=9,IconX=12,IconSize=16,SubHeight=25,DrawerPadTop=2,DrawerPadBottom=4,BeadHeight=14,GroupHeight=17,GroupLine=9,SearchHeight=30,DragHold=.22,DragSlop=8,LiftScale=1.03,PageHeaderHeight=60,PagePadding=14,ColumnGap=12,CardPadding=12,CardRadius=12,ElementGap=8,RowHeight=30,Grip=72,TapSlop=6,PingGood=100,PingFair=200}
f.RailX=f.IconX+f.IconSize/2
f.LabelX=f.IconX+f.IconSize+12
local au={Grip=1400,Quick=900,Move=520,Glide=150,Give=.9,Drop=.76}
local bB={TabLens={Height=f.TabHeight,MaxStretch=30,StretchPerSpeed=.055,Squash=6,PressX=4,PressY=2,FlareRest=.62,FlarePeak=.24},Bead={Height=f.BeadHeight,MaxStretch=9,StretchPerSpeed=.035,Squash=1,PressX=0,PressY=0},Slot={Height=f.TabHeight,MaxStretch=12,StretchPerSpeed=.04,Squash=3,PressX=0,PressY=0},ListLens={Height=28,MaxStretch=10,StretchPerSpeed=.03,Squash=3,PressX=0,PressY=0}}
local e={LocalPlayer=a6.LocalPlayer,IsMobile=aN.TouchEnabled and not aN.KeyboardEnabled,ScreenGui=nil,Window=nil,KeybindFrame=nil,Toggled=false,Unloaded=false,Options={},Toggles={},Labels={},Buttons={},DependencyBoxes={},Signals={},UnloadSignals={},Icons={},Themes=aT,ThemeOrder=a.Order,Theme=a.DEFAULT_NAME,StartTheme=a.START,Language="en",FontFamily="Gotham",AccentGradient=nil,Registry={},ActivityLog={},ActivityListeners={},CornerRadius=14,DPIScale=1,NotifySide="Right",ShowCustomCursor=true,CursorStyles={"Default"},ForceCheckbox=false,ShowToggleFrameInKeybinds=true,ToggleKeybind=Enum.KeyCode.RightControl,Scheme={BackgroundImage=""}}
a.Scheme={BackgroundColor="PaneMid",MainColor="PaneTop",AccentColor="AccentDeep",FontColor="TextPrimary",RedColor="Danger",DarkColor="PaneBottom",OutlineColor=function()
return aa.PaneTop:Lerp(aa.AccentDeep,.35)end,DestructiveColor=function()
return aa.Danger end,WhiteColor=function()
return as(1,1,1)end,Red="Danger",Dark="PaneBottom",Font=function()
return aB.Bold end}
a.Synced={}
local c
do
local i={TextButton={Text="",AutoButtonColor=false},TextLabel={BackgroundTransparency=1,TextSize=14,TextXAlignment=aq.Left,TextTruncate=aK.AtEnd}}
for j,k in ab{"Frame","TextButton","ImageLabel","TextLabel","TextBox","ScrollingFrame"}do
local l=Instance.new(k)
l.BorderSizePixel=0
for m,n in pairs(i[k]or{})do
l[m]=n end
i[k]=l end
function c(j,k,l)
local m=i[j]and i[j]:Clone()or Instance.new(j)
for n,o in pairs(k)do
m[n]=o end
if l then
m.Parent=l end
return m end end
local cG={Position=true,Size=true,Rotation=true,Scale=true,Offset=true,CanvasPosition=true}
local function ad(i,j,k)
if h.Less then
for l in pairs(k)do
if cG[l]then
j=h.Now end end end
local l=cq:Create(i,j,k)
l:Play()
return l end
local function am(i,j)
return c("UICorner",{CornerRadius=aC(0,j)},i)end
local function aR(i,j,k,l,m)
return c("UIPadding",{PaddingLeft=aC(0,j),PaddingTop=aC(0,k or 0),PaddingRight=aC(0,l or 0),PaddingBottom=aC(0,m or 0)},i)end
local ao={Bound={},Corners={}}
function ao.Get(i,j)
return a.Current.set[i]or j end
function ao.Bind(i,j)
ao.Bound[i]=j
j(i)
return i end
function ao.Corner(i,j,k,l)
local m=k..j
local n=ao.Corners[m]
if not n then
n=function(o)
o.CornerRadius=aC(0,ah(j*ao.Get(k,l)/l+.5))end
ao.Corners[m]=n end
return ao.Bind(c("UICorner",{},i),n)end
do
local function i(j)
j.Thickness=ao.Get("Border",1)end
function ao.Border(j,k)
local l=c("UIStroke",{ApplyStrokeMode=a3.Border,Transparency=k},j)
ao.Bound[l]=i
if ao.Get("Border",1)~=1 then
i(l)end
return l end end
local bs={}
local function a4()
return ao.Get("TextSize",100)/100 end
local function ba(i)
local j=i.TextSize
bs[i]=j
if a4()~=1 then
i.TextSize=j*a4()end
return i end
function ao.Apply()
local i=a4()
for j,k in pairs(bs)do
if j.Parent==nil then
bs[j]=nil else
j.TextSize=k*i end end
for j,k in pairs(ao.Bound)do
if j.Parent==nil then
ao.Bound[j]=nil else
k(j)end end end
local at
local function bC(i)
if al(i)=="function"then
return i()end
local j=aa[i]
if j==nil and a.Scheme[i]then
return bC(a.Scheme[i])end
return j end
local function cr(i)
for j,k in ab(i)do
local l=e.Registry[k[1]]
k[3]=k[3]or l and l[k[2]]or k[1][k[2]]end
return function(j,k)
for l,m in ab(i)do
local n=m[3]
if al(n)~="number"then
n=bC(n)end
local o=1-(1-n)*j
if m[4]then
m[4]:Cancel()end
m[4]=k and ad(m[1],k,{[m[2]]=o})
if not k then
m[1][m[2]]=o end end end end
local bi=nil
local bt={Members={}}
local bQ={bt}
local function cH(i)
local j={hidden=i,stale=false,Members={}}
aj(bQ,j)
return j end
setmetatable(e.Registry,{__newindex=function(i,j,k)
rawset(i,j,k)
bt.Members[j]=k end})
local g,bD,b8,bj,b0
do
local i=setmetatable({},{__index=function(i,j)
local k={}
i[j]=k
return k end})
local j={}
function bD(k)
local l=j[k]or bt
l.Members[k],j[k],i[k],e.Registry[k]=nil,nil,nil,nil end
local k=0
function b8()
for l in pairs(e.Registry)do
if l.Parent==nil then
bD(l)end end
for l in pairs(ao.Bound)do
if l.Parent==nil then
ao.Bound[l]=nil end end
for l in pairs(bs)do
if l.Parent==nil then
bs[l]=nil end end end
function g(l,m)
local n,o=e.Registry[l],i[l]
if not n then
n={}
rawset(e.Registry,l,n)
j[l]=bi
local p=bi or bt
p.Members[l]=n
k+=1
if k>=1000 then
k=-math.huge
task.defer(function()
k=0
if not e.Unloaded then
b8()end end)end end
for p,q in pairs(m)do
local r=bC(q)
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
return bD(n)end
local r=i[n]
for s,t in pairs(o)do
local u
if l[t]then
u=q[t]
if u==nil then
u=t()
q[t]=u end else
u=bC(t)end
if u~=nil and(r[s]~=u or not(p or s=="Rotation"))then
r[s]=u
n[s]=u end end end
function bj(n,o,p)
local q={}
for r,s in ab(bQ)do
if s.hidden or(o and s~=bt)then
s.stale=true else
for t,u in pairs(s.Members)do
if not(p and p[t])then
m(t,u,n,q)end end end end end
function b0(n)
if not n.stale then
return end
n.stale=false
local o={}
for p,q in pairs(n.Members)do
m(p,q,false,o)end end
function a.Forget()
for n,o in ab{e.Registry,i,j,bQ,bt.Members,ao.Bound,bs}do
aL(o)end end end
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
local a7
do
local i,j,k
a7=a.Shared(function()
local l=a.Painted.Accent
if l then
return l.Sequence end
if i~=aa.AccentDeep or j~=aa.Accent then
i,j=aa.AccentDeep,aa.Accent
k=aS(i,j)end
return k end)end
local function cs()
local i=a.Painted.Toggles
return i and i.Sequence or a7()end
local function cI()
local i=a.Painted.Sliders
return i and i.Sequence or a7()end
a.PLAIN=aS(as(1,1,1))
local ct={}
local function a8(i,j,k)
local l=i..j..(k and"+"or"")
local m=ct[l]
if m then
return m end
m={Color=a.Shared(function()
local n=a.Painted[i]
if n then
return n.Sequence end
return k and k()or a.PLAIN end),Rotation=a.Shared(function()
local n=a.Painted[i]
return n and n.Angle or j end)}
ct[l]=m
return m end
function e:Log(i)
aj(self.ActivityLog,1,{time=os.date"%H:%M:%S",title=ap(i)})
while#self.ActivityLog>20 do
table.remove(self.ActivityLog)end
for j,k in ab(self.ActivityListeners)do
self:SafeCallback(k)end end
local function bE()
for i,j in pairs(a.Scheme)do
local k=bC(j)
e.Scheme[i],a.Synced[i]=k,k end end
bE()
local bb={Bold={FontFace=a.Shared(function()
return aB.Bold end)},Medium={FontFace=a.Shared(function()
return aB.Medium end)},Mono={FontFace=a.Shared(function()
return aB.Mono end)}}
local function ar(i,j,k)
local l=c("TextLabel",{})
for m,n in pairs(j)do
if m~="FontFace"then
l[m]=n end end
local m=j.FontFace
g(l,bb[if m==b_ then"Mono"elseif m==aw then"Medium"else"Bold"])
if not k then
ba(l)end
l.Parent=i
return l end
local aD
do
local i,j,k={},0,os.clock()+5
function aD(l,m,n)
local o=l.."\0"..m..n.Name
local p=i[o]
if not p then
p=bY:GetTextSize(l,m,n,ac(4000,200)).X
if os.clock()>k then
if j>=2000 then
i,j={},0 end
i[o]=p
j+=1 end end
return math.ceil(p*a4()*aB.Room)end end
local function b9(i,j,k)
return math.ceil(bY:GetTextSize(i,j*a4(),av.GothamMedium,ac(k/aB.Room,4000)).Y)end
local function aZ(i,j)
local k=table.clone(i)
for l,m in pairs(j or{})do
k[l]=m end
return k end
local function bc()
local i=bZ.CurrentCamera
return i and i.ViewportSize or ac(1280,720)end
local bR,bS
local function a_()
if bR then
return bR end
local i=e.ScreenGui
local j=i and i.Parent and i.AbsoluteSize
if j and j.X>0 then
bR=j
return j end
return bc()end
function a.Scale()
if a.ScaleSet or a.SizeSet or e.DPIScale~=1 then
return e.DPIScale end
local i=bc()
if e.IsMobile then
return ai(i.X,i.Y)<f.PhoneUnder and 1 or 1.15 end
return af(ah(ai(i.X/2560,i.Y/1440)*4+.5)/4,1,2)end
function a.ScaleFor(i,j)
local k=a_()
return ai(a.Scale(),e.IsMobile and 1 or ae(1,ai(k.X/i,k.Y/j)))end
local function ca()
local i=e.ScreenGui
if not(i and i.Parent)then
return bp:GetGuiInset().Y end
bS=bS or ae(0,-i.AbsolutePosition.Y)
return bS end
local function bT(i)
if al(i)=="number"then
return"rbxassetid://"..i end
if al(i)=="string"then
if i:match"^%w+://"then
return i end
if tonumber(i)then
return"rbxassetid://"..i end
return e.Icons[i]end
return nil end
local function cJ(i)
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
local cb
do
local i={LeftShift="LShift",RightShift="RShift",LeftControl="LCtrl",RightControl="RCtrl",LeftAlt="LAlt",RightAlt="RAlt",LeftSuper="LCmd",RightSuper="RCmd",Return="Enter",Backspace="Back",CapsLock="Caps",Escape="Esc",PageUp="PgUp",PageDown="PgDn",MB1="MB1",MB2="MB2",MB3="MB3",Zero="0",One="1",Two="2",Three="3",Four="4",Five="5",Six="6",Seven="7",Eight="8",Nine="9"}
function cb(j)
if not j or j==""or j=="None"then
return"None"end
return i[j]or j end end
local function aP(i)
return i.UserInputType==aJ.MouseButton1 or i.UserInputType==aJ.Touch end
local b1={}
local function aV(i,j,k)
local l=i.UserInputType==aJ.Touch
local m,n={os.clock()},{i.Position}
local o,p
local function q()
o:Disconnect()
p:Disconnect()
b1[q]=nil end
b1[q]=true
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
v=ac(x.X,x.Y)/w end
k(v,r==Enum.UserInputState.Cancel)end)end
local function cc(i,j,k,l,m)
m=m or 0
i.InputBegan:Connect(function(n)
if not aP(n)then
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
aV(n,function(v)
k(q(v))end,l)end)end
local function bU(i)
if e.Unloaded then
return end
local j={}
if bq:IsStudio()and not bq:IsRunning()then
aj(j,aQ"StarterGui")else
if al(gethui)=="function"then
local k,l=pcall(gethui)
if k and al(l)=="Instance"then
aj(j,l)end end
aj(j,aQ"CoreGui")
if a6.LocalPlayer then
aj(j,a6.LocalPlayer:WaitForChild"PlayerGui")end end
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
warn("[FishyUI] callback error: "..ap(j[2]))
if e.NotifyOnError then
e:Notify{Title="Error",Description=ap(j[2]),Type="Error"}end end
local an={active={},pending={},stepping=false,connection=nil,frame=0}
function an.Solve(i,j,k,l,m,n)
if h.Less then
return k,0 end
local o,p=math.sqrt(l),i-k
local q=math.exp(-o*m*n)
if m>=1 then
local r=j+o*p
return k+(p+r*n)*q,(j-o*r*n)*q end
local r,s=o*math.sqrt(1-m*m),o*m
local t,u=math.sin(r*n),math.cos(r*n)
local v=(j+s*p)/r
return k+(p*u+v*t)*q,(j*u-(s*v+r*p)*t)*q end
function an.Wake(i)
if e.Unloaded then
return end
if an.stepping then
i.Again=true
aj(an.pending,i)elseif not i.Awake then
i.Awake=true
aj(an.active,i)end
if an.connection then
return end
an.connection=bq.RenderStepped:Connect(function(j)
j=ai(j,.25)
local k=ai(j,1/20)
local l=ae(1,math.ceil(k*240))
local m=k/l
an.frame+=1
an.stepping=true
for n=1,2 do
for o,p in ab(an.active)do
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
an.stepping=false
local n={}
for o,p in ab(an.active)do
if p.Awake then
aj(n,p)end end
for o,p in ab(an.pending)do
if p.Again and not p.Awake then
p.Awake=true
aj(n,p)end
p.Again=nil end
an.active=n
aL(an.pending)
if#n==0 then
an.Stop()end end)end
function an.Stop()
if an.connection then
an.connection:Disconnect()end
an.connection=nil
aL(an.active)
aL(an.pending)end
local function bu(i,j,k,l,m)
m=m or.01
local n={value=k,velocity=0,target=k,Whole=true}
function n:Step(o)
self.value,self.velocity=an.Solve(self.value,self.velocity,self.target,i,j,o)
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
an.Wake(self)end
function n:Snap(o)
self.value,self.target,self.velocity=o,o,0
l(o,0)end
function n:Stop()
self.Step,self.Render=function()
return false end,nil end
l(k,0)
return n end
a.EdgeClear=a.Shared(function()
return 1-(1-aa.EdgeTransparency)^.22 end)
local bd,bv,cd
do
local i=60
local j="iVBORw0KGgoAAAANSUhEUgAAAGAAAABgBAMAAAAQtmoLAAAAMFBMVEX///////////////////////////////////////////////////////////////9Or7hAAAAAEHRSTlMAmYh3qrvM3e5m/1VEMyIR6eF2PQAAAzVJREFUeAFiQAOCaEDJmAEfcE2v6EAB7WUhQpY4lbOkr0IHHR3lqY7KE7CrZ60CqmhPdUEGjiIuoaE4dLB2Adoxayi3gSCATpiZmZmZmZMmTFWYqjBV4bSGSgdVWM1Rc4zVPe/6uTzw6qWPtee+kLNjtgVeBTr/ev79GelYVb/uW1DakEudf97EccsqrecfL2ukLJ9wwD9//jaTMVDsc7WUMo2b0IWyobQVcrmoqtfKKOOWsICiNEIOg1X1QRnFD98Xy8cQkUBdY27invplB86bxxFDGA00N/B9Gs7H7OA6IaGcwMNGZj+PEZ3Q7MC3Fal5MJFsMPoTUlxWHzZp8f3BijFJQ0u/AwzYziOJpbRUYor6RgQc5tHABE+fPCMeiIKzoWupjT6XYSAKTsQTiZ2GqNcpBsAJPN1ICse/rzAFrIXkTve+lKMAhRBHsMQJD3GjqISAR+BrPiETQMFgIXwL31bKCXg1w5u/lONGUoKOwuXXVASkhJhOAfrfux7EjSSFEPR7KXUzIgQSgoEfZ2p4grzwYSeXFgzSCpue4EMCWYHCpsdNPCYtBIRw1a1wjboRGmHT6aA7YeOZID6k/yV0/n+hKBSFolAUDrgSymCdW8HrRuBC8E2QFfCHYk0ZVLsVaha4ECL+MhjmQjAi6z0wbENQ/odo73wPjNjQhL+NyQnd8ythpF9e4B0TKgHqUJB8SNUTACDQKC+smwYoaCjInPBr4QoAGCknjMGbD64FgFFECFG5E055QECo3O+URmTjaUDCKMhs1DvpGCCjmISAv3q3n5sLyGhW+AgMRDbd8AACuib8woHuw2cgAWd9BYz4HyhVt6ZBgtGYcFpqDAZ6Jz/2QBIdE/bGmHig+nZyo8TZaMTs5zHwBJ9ROsFjiFUk+Zei985pAFPC5KT/Tuw88j4rgAk07DB476Zn2QF82w6GwcPeO48xkAULU41bz3Me9l34MAEgL0Go5d+7HOcPPzvtgXwjTIiImGEBMX9qLYDJIA0NjcTifw7zzj/FeUtDUZSGOiWbDfMOnb+5by1YMpLU+TfMnz8um4OHzh2c4AE7REMY2Ywbv2AbOCEOUXJogFx+A/cKp6h0Qnr2AAAAAElFTkSuQmCC"
local k="iVBORw0KGgoAAAANSUhEUgAAAIAAAACACAMAAAD04JH5AAAAkFBMVEX///////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////9oY44IAAAAL3RSTlMABQsQFhshJisxNjxBR0xRV1xiZ3J9bXeCjYiSmJ2jqK6zw77OydneuOTp1O/0+shYPioAAASgSURBVHgB7JJBcsMgEARJSJwQQIBt//+rGU2tpCsLXFy1fbarm9U4400wDMMwDMP4GGChfJxl+s8BViRccq/mipjUi/xLiUTMJBx6yr/VMOJIGNTTTvkN/Ci4AUawYSRBXk893b9KWMEEucKAn3rYIQ8h/KnAHxCBBiawQO+nHna4Y4wpxW74W1SggQnKAvq9x/Gphz3l7JTkjAgm7B/Ce02BnJ/Phz7lTasn+FtCAo8gn0H3/lNf3CDlTDhuoPbv+uqGqXuCskD2Rz+eX2pzE7RacAQW9C7x8uP8W2l3N8W9lQ2f4Sro9wf4a3u4SR6toiB0F8gAOvzqAplB3wGwP/qf8wFPFmCJHSdggAwA+6N/SQGWKDNgQM8BIv2vFQEvFsR/duxAQ2AYCAKoE7RahTZtk2a37f9/5cnaRSEXLA7zBXlmsjBdEVgAUsB6yPsOgmOVEiyC7gDO5ANIZ2cEegIWQNyzDyDv0SKQQ2gBPgFcxQdQrk8EAmg1MIz6AzL5ACjrLxiHdgcCsAa2mAr7ALikuGkHfwFC0BuoDZAXgGoHegchAAAAAAAAAAAAAAAAAAAAAAAAAAAA8M8BspPqSke3D+Am2+lsK+2YCetKx48P4OG608lQ2AeY5kV2Un59AC/LVrrMUxvwIwDbKeMv72aZZjcMQ9Ey93HIAYc50/3vrle2frg48nv5Rhs4x1dxBqTEaVHtI1AV+Eeh859KgP4VwMsIvJEIXPcWuPoJcAL1HvyaE/AWSPK9BPLEW4BvQdM+zm8bvgUeAvY9oDK9j4DOlH0PPCvgzitCehNWXf8ov+8qehOGzsQCIMnABE8h9WB4jD9QB+gSnMVvQmdklOmx66dH+FPfjTpzhkb/FeCZFU8twwgXkSKY7+fPFAAuYRTy7JKnVtKxJSKo6mVY7+Wvw1JXCEA6uoSA2wOKINcjGWz34DfijzqnALgD/xdwJ8ccgUITxm4Z5u3JF/+0zcPSjWiA4gCc6bF4do4mwKBu+wkKPzwK+Klva/DRAPH8nAU4AtsEY9B0CxTWdRPWugK/dI3h2wZwAP8X4HvAEaAJ1iDX1Vh37dIPwySqYeiXtqvHSueWjwZwAHwHhAsceAxgoNK8KKuxgYO0QG/GqizyVIGPB0C4xOGu8Hw2TSCDQCGEQsNhbIQ1gq4LHF8FxDcN+Oys8ogiYINLeAsQAhQKrUthaV0Aj+MHt/DCfEkAHIFrgOfgeougkKRZlosry9IE+Oh2Rf9/5Yu2WFwDagMpxEol4lIqJjzF7/I5AEkEbGBWqRBCCIcogIWsgiACPcTxzSIV890AfAwOpGAcPIrohD948t2bwAZW4XQmCXEBfj5ZPPP91ukQAWdgQoDC4QgJWMjqBPjxALw5Pp/fBOC9T4oQbApwgIWwDijeqMTxvfdKHQOEYBTIAUFIC0cnusFT/J58NuAHgRTIARLyApzohOf2+2+1cgisAAe/Ap3xfHzU3XvVvFXtt9YMOuO9+Y4BK6A+UHksdgOOEqyXyxTuXG73x8u3+/33+1/2+waGi/DyDzw82ft85PHqta2fI3eLCeNQ22VD/31Go2AUAADM4AHK4zgnUwAAAABJRU5ErkJggg=="
local l="iVBORw0KGgoAAAANSUhEUgAAAEAAAABACAMAAACdt4HsAAAAYFBMVEX///////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////8GYpHzAAAAH3RSTlMACBAZISkxOkJKUlpja3N7hIyUnKWttb3Fztbe5u/3CRh9FwAAAWNJREFUeAG00oEKgzAMRVGT///mOgxedzEEELFdt4G8Y581tpfjS4DL+xNgvrA/AoIfwoMxADHuwMQIhJbzrBlwXILzEDMQ/hjwZwLIhwCOkeguoQNEa5JHYNbfAQhPlSClqVDLn1/kJVTUggHnUVSBrAUDytdCYJBnSYj/L1kBQRwAgbMwEEQt1HD+YgSQJy6B94A8BIIB0hauCuRlCFABjVZBQyUA2H92oeUXLQC8AYgZWN6CAO5vwRWcZw8GfP80EBwCee8BgAbE0x1oQB6CDkEDx3MAlgg6xL1BnhBvAm8BwaUODaiwO3AKalDIHeARmOgVFOchGHB+3oEFAA6hqkMcq+Azvx0R4vWXY5iAbBXW18CLCr/e64QEAAAIQmD/1oYYMMK9q9xEH6Mvkq8yHZOfsz8Uf2n8VPmte7BwtHm4crw7YDDiOGQ55jloOuo6bDvuu3C48rh0ufa5eLr6vvYell6Ibj8Hbi0AAAAASUVORK5CYII="
local m
function a.EdgeScale(n)
return ae(n,1)/(m and 36 or f.SliceBaseRadius)end
local n=a.Shared(function()
if a.Current.paint.Edge then
return a.Blend(aa.EdgeMid,aa.EdgeMid,aa.EdgeLow,.4)end
local n=as(1,1,1)
return a.Blend(n,aa.EdgeMid:Lerp(n,.3),aa.Accent:Lerp(n,.35),.5)end)
local o=a.Shared(function()
return a.Current.paint.Edge and as(1,1,1)or aa.Rim:Lerp(as(1,1,1),.6)end)
function bd(p,q,r)
m=a.Picture("rim1.png",j)
local s=g(c("ImageLabel",{Name="GlassEdge",Size=ag(1,1),BackgroundTransparency=1,Image=m or"rbxassetid://108437916503362",ScaleType=Enum.ScaleType.Slice,SliceCenter=m and Rect.new(47,47,49,49)or Rect.new(50,50,78,78),ZIndex=r},p),{ImageColor3=o,ImageTransparency=a.EdgeClear})
s.SliceScale=a.EdgeScale(q)
g(c("UIGradient",{Rotation=i,Transparency=aY(0,0,.5,.5,1,.05)},s),{Color=n})
return s end
function a.Swing(p)
local q,r=p:FindFirstChildOfClass"UIGradient",i
local s=bu(110,.6,i,function(s)
s=ah(s/2+.5)*2
if s~=r then
r=s
q.Rotation=s end end,.4)
return function(t,u)
if h.Less then
return end
s.value-=t
s.velocity=af(s.velocity+(u or 0),-900,900)
an.Wake(s)end end
function bv(p,q,r,s)
local t=g(c("ImageLabel",{Name="Shadow",AnchorPoint=ac(.5,.5),Position=ag(.5,.5),Size=d(1,q*2,1,q*2),BackgroundTransparency=1,Image=a.Picture("shadow1.png",k)or"rbxassetid://99623734860368",ScaleType=Enum.ScaleType.Slice,SliceCenter=Rect.new(50,50,78,78),SliceScale=q/f.GlowRingInset,ZIndex=s},p),{ImageColor3="Shadow"})
if al(r)=="number"then
t.ImageTransparency=r else
g(t,{ImageTransparency=r})end
return t end
local function p()
local q=aa.SheenTransparency
return aY(0,q,.55,q+(1-q)*.65,1,1)end
local q=a.Shared(function()
local q=1-aa.SheenTransparency
return 1-ai(q^.6,.1+q*.7)end)
local r=a.Shared(function()
return a.Luminance(aa.LensTint)<.4 and as(1,1,1)or aa.LensTint end)
local s=a.Shared(function()
return 1-ai(.13,(1-q())*1.1)end)
function cd(t,u)
local v,w=a.Picture("glow1.png",l),{}
local x=c(v and"ImageLabel"or"Frame",{Name="Sheen",Size=d(1,0,.55,0),ZIndex=2},t)
if v then
x.BackgroundTransparency,x.Image=1,v
x.ImageRectOffset,x.ImageRectSize=ac(16,32),ac(48,32)
g(x,{ImageColor3=r,ImageTransparency=q})
local y=g(c("ImageLabel",{Name="Pool",BackgroundTransparency=1,Image=v,ImageRectOffset=ac(0,0),ImageRectSize=ac(48,32),AnchorPoint=ac(1,1),Position=ag(1,1),Size=ag(.7,.6),ZIndex=49},t),{ImageColor3="Accent",ImageTransparency=s})
w[2]=am(y,u)else
x.BackgroundColor3=as(1,1,1)
g(c("UIGradient",{Rotation=90},x),{Transparency=p})end
w[1]=am(x,u)
return function(y)
for z,A in ab(w)do
A.CornerRadius=aC(0,y)end end end end
a.LIT=aY(0,0,.45,.6,1,.25)
function a.LitLine(i)
c("UIGradient",{Rotation=65,Transparency=a.LIT},i)
return i end
local function bF()
local i=aa.PaneMid
return af((i.R*.3+i.G*.6+i.B*.1-.35)/.3,0,1)end
local function bk(i)
local j,k=a.Painted.Popups,a.Painted.Window
if j then
return a.Sample(j.Stops,i)end
local l=if k and#k.Stops>1 then.3 else 1
local m=aa.LensTint
local n=(1-bF())*(.2+.8*af((ae(aa.Rim.R,aa.Rim.G,aa.Rim.B)-.58)/.42,0,1))*(1-.7*aa.Calm)
local o=as(m.R*.54,m.G*.56,m.B*(.76-.2*aa.Calm))
local p,q=aa.PaneMid:Lerp(aa.PaneTop,l):Lerp(o,.42*n),aa.PaneMid:Lerp(o,.3*n)
local r=aa.PaneMid:Lerp(aa.PaneBottom,l):Lerp(o,.2*n):Lerp(aa.AccentDeep,.08)
if i<.5 then
return p:Lerp(q,i*2)end
return q:Lerp(r,i*2-1)end
local b2=a.Shared(function()
return a.Blend(bk(0),bk(.5),bk(1))end)
local function bl()
local i,j=bk(.5),aa.Accent
for k=1,20 do
if a.Contrast(j,i)>=a.READABLE then
break end
j=j:Lerp(aa.TextPrimary,.1)end
return j end
local function bw()
return ae(0,aa.BorderTransparency-.12)end
local function ce(i,j,k,l)
i.BackgroundColor3=as(1,1,1)
g(i,{BackgroundTransparency=l and"WindowClear"or"PopupClear"})
local m=am(i,j)
local n=g(c("UIGradient",{Rotation=115},i),l and a8("Window",115,a.WindowColor)or a8("Popups",90,b2))
if l then
g(n,{Transparency=function()
return aY(0,.05*(1-aa.Calm),1,.08*(1-aa.Calm))end})end
local o=a.LitLine(g(ao.Border(i),{Color="Rim",Transparency="BorderTransparency"}))
return{Corner=m,Border=o,Edge=bd(i,j,k)}end
local bx=ce
a.Foot={BackgroundColor3=a.Shared(a.WindowFoot),BackgroundTransparency=a.Shared(function()
return a.Painted.Window and#a.Painted.Window.Stops>1 and 1 or 0 end)}
local cf={}
local function cK(i)
cf[i]=cf[i]or a.Shared(function()
return a.Painted[i]and as(1,1,1)or aa.Deep end)
return cf[i]end
local cg=a.Shared(function()
return.5+.28*ae(bF(),aa.Field.G)end)
local function cL()
local i=not a.Painted.Window and ae(bF(),af(aa.Field.G*2-1,0,1))or 0
return aa.Glyph:Lerp(aa.Deep,.4*(1-i))end
local bG=a.Shared(function()
return if a.Current.paint.Borders then aa.Rim else aa.Rim:Lerp(aa.LensTint,ae(bF(),.85))end)
local bm,be,bH,a0=1,2,3,4
local function bV(i,j)
local k={t=-1}
k.Clip=c("Frame",{Name="Join",BackgroundTransparency=1,ClipsDescendants=true,Visible=false,ZIndex=j},i)
k.Ring=c("Frame",{BackgroundTransparency=1,AnchorPoint=ac(.5,.5)},k.Clip)
local function l(m,n)
local o=c("Frame",{BackgroundTransparency=1,Position=b(n,n),Size=d(1,-n*2,1,-n*2),ZIndex=m},k.Ring)
c("UICorner",{CornerRadius=aC(.5,0)},o)
return c("UIStroke",{},o)end
k.GlassStroke,k.RimStroke=l(1,0),l(2,1)
g(k.RimStroke,{Color="Rim",Transparency=bw})
g(k.GlassStroke,{Color=function()
return bk(ae(0,k.t))end})
function k.Place(m,n,o,p,q,r,s,t,u)
m(k.Clip,"Visible",p>=1)
if p<1 then
return end
local v=3
local w=if n<=be then not o else o
local x,y,z,A
if n%2==1 then
x,y=w and q-p or s-v,n==bm and r or t-p
z,A=w and 0 or p+v,n==bm and p or 0
m(k.Clip,"Size",b(p+v,p))else
x,y=n==a0 and q or s-p,w and r-p or t-v
z,A=n==a0 and p or 0,w and 0 or p+v
m(k.Clip,"Size",b(p,p+v))end
m(k.Clip,"Position",b(x,y))
m(k.Ring,"Position",b(z,A))
m(k.Ring,"Size",b(p*2,p*2))
m(k.GlassStroke,"Thickness",math.ceil(p*.45)+v+2)
local B=ah(af((y+p/2)/ae(1,u),0,1)*20+.5)/20
if B~=k.t then
k.t=B
k.GlassStroke.Color=bk(B)end end
return k end
local bI
do
local i=a.Shared(function()
return 1-aa.CardFill end)
local j=a.Shared(function()
return a.Current.paint.Borders and.25 or.45+aa.BorderTransparency*.3 end)
local k=a8("Cards",90,a.Shared(function()
return a.Blend(aa.Deep:Lerp(aa.LensTint,.07),aa.Deep,aa.Deep,.4)end))
function bI(l,m)
l.BackgroundColor3=as(1,1,1)
g(l,{BackgroundTransparency=i})
g(c("UIGradient",{},l),k)
ao.Corner(l,m,"CardCorner",12)
return a.LitLine(g(ao.Border(l),{Color="Rim",Transparency=j}))end end
local a9
do
local function i(j)
local function k()
return not j and a.Painted.Fields end
return{BackgroundColor3=a.Shared(function()
return k()and as(1,1,1)or aa.Field end),BackgroundTransparency=a.Shared(function()
if k()then
return.12 end
return ai(aa.FieldTransparency,.5+.4*ae(bF(),aa.Field.G))end)}end
local j,k=i(true),i(false)
function a9(l,m,n)
g(l,n and j or k)
ao.Corner(l,m,"ButtonCorner",9)
local o=c("UIGradient",{Transparency=aY(0,0,1,.35),Rotation=90},l)
if not n then
g(o,a8("Fields",90))end
return g(ao.Border(l,.78),{Color=bG})end end
local function cu(i,j,k,l,m)
local n=e.Registry[i].BackgroundTransparency
local function o()
local p=n()
return k.Disabled and p+(1-p)*.5 or p end
g(i,{BackgroundTransparency=o})
return function()
l.TextTransparency=k.Disabled and.5 or 0
if m then
m.TextTransparency=l.TextTransparency end
i.BackgroundTransparency=o()
ad(j,h.Now,{Transparency=k.Disabled and.9 or.78})end end
local function ch(i,j,k,l)
local m=c("Frame",{Name="Fill",BackgroundColor3=as(1,1,1),ZIndex=j},i)
g(c("UIGradient",{},m),{Color=k,Rotation=function()
local n=a.Painted[l]or a.Painted.Accent
return n and n.Angle or 0 end})
return m end
local bW
do
local i=a.Shared(function()
return(a.Current.paint.Knobs or aa.Knob.G>.5)and aa.Knob or as(1,1,1)end)
local j=a.Shared(function()
return a.Current.paint.Knobs and a.Luminance(aa.Knob)<.2 and as(1,1,1)or aa.Ink end)
function bW(k,l,m,n)
local o=g(c("Frame",{Name="Knob",AnchorPoint=ac(.5,.5),Size=b(l,l),ZIndex=n},k),{BackgroundColor3=i})
if m then
am(o,m)end
g(c("UIStroke",{Transparency=.65},o),{Color=j})
return o end end
local function b3(i,j,k)
return g(c("UIStroke",{ApplyStrokeMode=a3.Border,Transparency=k},i),{Color=j})end
local cv=a.Shared(function()
if a.Painted.Tabs then
return.25 end
return if a.Painted.Accent or a.Painted.Window then.62 else.62+.04*math.ceil(ae(0,a.Luminance(aa.Accent)-.5)*12.5)end)
local function bn(i,j,k,l,m)
local n=g(c("Frame",{Name="Lens",AnchorPoint=ac(.5,.5),Position=ag(.5,.5),Size=ag(1,1),BackgroundColor3=as(1,1,1),ZIndex=k},i),{BackgroundTransparency=cv})
am(n,j)
g(c("UIGradient",{Transparency=NumberSequence.new(0,m and 0 or.63)},n),a8("Tabs",0,a7))
if l then
b3(n,"Accent",.6)end
return n end
local function bJ(i,j,k,l,m)
local n=c("Frame",{Name="Tile",AnchorPoint=ac(.5,.5),Size=b(k,l),BackgroundColor3=as(1,1,1),ZIndex=j},i)
am(n,m or 8)
g(c("UIGradient",{Rotation=45},n),{Color=a7})
return n end
local function cM(i,j)
if h.Less then
return end
local k,l=i.AbsolutePosition,i.AbsoluteSize
local m,n=(aN:GetMouseLocation()-ac(0,ca())-k)/l,ae(l.X,l.Y)*2.2
if m.X<0 or m.X>1 or m.Y<0 or m.Y>1 then
m=ac(.5,.5)end
local o=a.Picture"glow1.png"
local p=o and"ImageTransparency"or"BackgroundTransparency"
local q=g(c(o and"ImageLabel"or"Frame",{Name="Pulse",AnchorPoint=ac(.5,.5),Position=ag(m.X,m.Y),Size=b(12,12),BackgroundTransparency=1,[p]=o and.2 or.72,ZIndex=j or 5},i),{[o and"ImageColor3"or"BackgroundColor3"]="Accent"})
if o then
q.Image=o else
am(q,999)end
ad(q,h.Move,{Size=b(n,n),[p]=1})
ax(h.Move.Time,function()
q:Destroy()end)end
local function ci(i,j,k)
local l=c("TextButton",{Name=j,BackgroundTransparency=1,AnchorPoint=ac(1,0),Position=d(1,-f.PagePadding-k*f.HeaderButton,0,14),Size=b(f.HeaderButton,f.HeaderButton),ZIndex=20},i)
local m
local function n(o)
if not m then
m=g(c("Frame",{Name="Plate",AnchorPoint=ac(.5,.5),Position=ag(.5,.5),Size=d(1,-6,0,24),BackgroundTransparency=1,ZIndex=20},l),{BackgroundColor3="LensTint"})
am(m,7)end
ad(m,o and h.Hover or h.Leave,{BackgroundTransparency=o and.8 or 1})end
local o=c("UIScale",{Scale=1},l)
l.MouseEnter:Connect(function()
n(true)
ad(o,h.Enter,{Scale=1.08})
at"Hover"end)
l.MouseLeave:Connect(function()
n(false)
ad(o,h.Leave,{Scale=1})end)
l.MouseButton1Down:Connect(function()
ad(o,h.Press,{Scale=.9})end)
l.MouseButton1Up:Connect(function()
ad(o,h.Enter,{Scale=1.08})end)
l.MouseButton1Click:Connect(function()
at"Press"end)
return l end
local function cN(i,j)
local k=c("TextButton",{Name="Close",BackgroundTransparency=1,AnchorPoint=ac(1,0),Position=d(1,-12,0,10),Size=b(18,18),ZIndex=30},i)
local l=g(c("Frame",{Size=ag(1,1),BackgroundTransparency=.9,ZIndex=30},k),{BackgroundColor3="LensTint"})
am(l,6)
local m=g(c("Frame",{AnchorPoint=ac(.5,.5),Position=ag(.5,.5),Size=b(9,2),ZIndex=31},k),{BackgroundColor3="TextSecondary"})
am(m,1)
k.MouseEnter:Connect(function()
ad(l,h.Hover,{BackgroundTransparency=.76})
ad(m,h.Hover,{Size=b(11,2),BackgroundColor3=aa.TextPrimary})
at"Hover"end)
k.MouseLeave:Connect(function()
ad(l,h.Leave,{BackgroundTransparency=.9})
ad(m,h.Leave,{Size=b(9,2),BackgroundColor3=aa.TextSecondary})end)
k.MouseButton1Click:Connect(function()
j:ClosePopup()end)
return k end
local function bK(i,j,k,l)
local m=k.Axis~="X"
local n,o=m and i.Position.X or i.Position.Y,m and i.Size.X or i.Size.Y
local p={Whole=true,Late=true,value=0,velocity=0,target=0,targetFn=nil,length=k.Height or k.Width,press=0,pressVelocity=0,pressTarget=0,holdUntil=0}
local function q()
if p.targetFn then
return p.targetFn()end
return p.target end
local r=aG()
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
if t~=an.frame then
t,u=an.frame,q()end
local w=u
self.value,self.velocity=an.Solve(self.value,self.velocity,w,au.Move,au.Drop,v)
self.press,self.pressVelocity=an.Solve(self.press,self.pressVelocity,self.pressTarget,au.Quick,au.Give,v)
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
an.Wake(self)end
function p:Wake(v)
if v then
self.holdUntil=ae(self.holdUntil,os.clock()+v)end
an.Wake(self)end
function p:Snap()
self.value,self.velocity=q(),0
s()end
function p:SetPressed(v)
self.pressTarget=v and 1 or 0
an.Wake(self)end
return p end
local aE={New={},Lists={}}
function aE.Clip(i,j)
local k=aE.Lists[i]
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
function aE.Look(i)
local j={}
for k in pairs(i)do
if aE.Lists[k]then
aE.Clip(k,j)end end
for k,l in pairs(j)do
k.Visible=l end end
function aE.Sort()
aE.Due=false
local i,j={},{}
for k,l in ab(aE.New)do
local m=l:FindFirstAncestorWhichIsA"ScrollingFrame"
if m then
local n=aE.Lists[m]
if not n then
n={}
aE.Lists[m]=n
local function o()
if#aE.New>0 then
aE.Sort()end
aE.Look{[m]=true}end
for p,q in ab{"CanvasPosition","AbsoluteSize","AbsoluteCanvasSize"}do
m:GetPropertyChangedSignal(q):Connect(o)end
m.Destroying:Connect(function()
aE.Lists[m]=nil end)end
aj(n,l)
i[m]=true elseif l.Parent and not l:FindFirstAncestorWhichIsA"ScreenGui"then
aj(j,l)end end
aE.New=j
aE.Look(i)end
function aE.Add(i)
aj(aE.New,i)
if aE.Due then
return end
aE.Due=true
ax(0,aE.Sort)end
local function cw(i,j)
local k=c("Frame",{Name="Chevron",AnchorPoint=ac(.5,.5),BackgroundTransparency=1,Size=b(10,10),ZIndex=j},i)
local l={}
for m,n in ab{45,-45}do
l[m]=c("Frame",{AnchorPoint=ac(.5,.5),Position=d(.5,0,.5,m==1 and-2 or 2),Size=b(6,1.5),Rotation=n,ZIndex=j},k)
aE.Add(l[m])end
return k,l end
local ay={SessionStart=os.clock(),Fps=0,Ping=nil,Region="--",Listeners={},Running=false}
do
function ay.Strength(i)
if not i or i<=0 then
return 0 end
if i<=f.PingGood then
return 3 end
if i<=f.PingFair then
return 2 end
return 1 end
function ay.StrengthColor(i)
if i>=3 then
return aa.Accent end
if i==2 then
return aa.Warning end
return aa.Danger end
function ay.Clock(i)
i=ae(0,ah(i))
return string.format("%02d:%02d:%02d",ah(i/3600),ah(i%3600/60),i%60)end
function ay.OnTick(i)
aj(ay.Listeners,i)end
function ay.Tell()
for i,j in ab(ay.Listeners)do
e:SafeCallback(j)end end
local function i()
local j,k=pcall(function()
return aQ"Stats".Network.ServerStatsItem["Data Ping"]:GetValue()end)
if j and al(k)=="number"and k>0 then
return k end
local l=a6.LocalPlayer
if l then
local m,n=pcall(l.GetNetworkPing,l)
if m and al(n)=="number"and n>0 then
return n*1000 end end
return nil end
function ay.Start()
if ay.Running then
return end
ay.Running=true
task.spawn(function()
local j=a6.LocalPlayer
if not j then
return end
local k,l=pcall(function()
return aQ"LocalizationService":GetCountryRegionForPlayerAsync(j)end)
if k and al(l)=="string"and l~=""then
ay.Region=l end end)
local function j()
if e.Unloaded then
return end
ay.Ping=i()
ay.Tell()
ay.Timer=ax(1,j)end
task.defer(j)end
local j,k={},nil
function ay.CountFrames(l,m)
j[l]=m or nil
if next(j)==nil then
if k then
k:Disconnect()end
k=nil elseif not k then
local n,o,p=0,0,.25
k=bq.Heartbeat:Connect(function(q)
n+=1
o+=q
if o<p then
return end
ay.Fps=ah(n/o+.5)
n,o=0,0
if p<1 then
p=1
ay.Tell()end end)end end
function ay.Stop()
aL(j)
if k then
k:Disconnect()end
k=nil
if ay.Timer then
task.cancel(ay.Timer)end
ay.Timer=nil end end
local aF={TabOrder={},Folds={},FontFamily="Gotham",Pill="",SoundEnabled=true,SoundVolume=.6}
local function cx()
local i={}
pcall(function()
for j,k in pairs(bX:JSONDecode(a.Read"setup.json"))do
if al(k)==al(aF[j])then
i[j]=k end end end)
return i end
local function bL(i,j)
local k=cx()
if j then
k[i]=k[i]or{}
k[i][j]=aF[i][j]else
k[i]=aF[i]end
for l,m in pairs(aF)do
if k[l]==nil then
k[l]=m end end
a.Write("setup.json",k)end
function a.LoadPrefs()
for i,j in pairs(cx())do
aF[i]=j end end
function a.ClearPrefs()
aF.FontFamily,aF.Pill,aF.SoundEnabled,aF.SoundVolume,aF.TabOrder,aF.Folds="Gotham","",true,.6,{},{}
if al(delfile)~="function"then
return a.Write("setup.json",aF)end
pcall(function()
for i,j in ab{"setup.json","theme.txt"}do
if a.Read(j)then
delfile("FishyUI/"..j)end end end)end
function e:SetLanguage()
return true end
function e:T(i)
return i=="factory_reset"and"Factory Reset"or i end
a.Families={{Name="Gotham",Font=av.Gotham,Weights={400,500,700,900}},{Name="Builder",Font=av.BuilderSans},{Name="Roboto",Font=av.Roboto},{Name="Nunito",Font=av.Nunito,Label=11},{Name="Ubuntu",Font=av.Ubuntu},{Name="Source",Font=av.SourceSans,Label=12},{Name="Titillium",Font=av.TitilliumWeb,Label=12},{Name="Josefin",Font=av.JosefinSans,Label=11},{Name="Oswald",Font=av.Oswald,Label=12},{Name="Merriweather",Font=av.Merriweather,Room=1.08},{Name="Fredoka",Font=av.FredokaOne,Weights={400}},{Name="Mono",Font=av.RobotoMono,Room=1.12}}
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
return bY:GetFamilyInfoAsync(i.Family)end)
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
local function b4()
local i=a.Current
local j=a.Fonts[i.font or aF.FontFamily]or a.Families[1]
local k=i.set.Weight or 500
local l=ai(900,k+200)
local m=j.Name..k
e.FontFamily=j.Name
if aB.Id==m then
return false end
aB.Id=m
aB.Bold,aB.Medium=a.Face(j,l),a.Face(j,k)
aB.Mono=if j.Name=="Mono"then aB.Bold else b_
aB.Room=(j.Room or 1)*(1+ae(0,l-700)/200*.08)
e.Scheme.Font,a.Synced.Font=aB.Bold,aB.Bold
return true end
function e:SetFontFamily(i)
local j=a.Current
if j.font and not self:_mayRestyle()then
return true end
aF.FontFamily=(a.Fonts[i]or a.Families[1]).Name
bL"FontFamily"
if j.font then
j.font=nil
a.Save()end
if b4()then
ao.Apply()end
bj()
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
local H=c("Frame",{Name="Pour",BackgroundTransparency=1,Size=ag(1,1)})
local I=c("Frame",{Name="Cut",BackgroundTransparency=1,ClipsDescendants=z,ZIndex=2,Position=z and b(-4000,t and A-4000 or A)or nil,Size=b(9000,4000)},H)
local J,K=z and 4000 or 0,if not z then 0 elseif t then 4000-A else-A
local L=c("Frame",{Name="Inner",BackgroundTransparency=1,Size=b(o,p),ZIndex=2})
for M,N in ab(m:GetChildren())do
if N:IsA"GuiObject"and N.Name~="GlassEdge"then
N.Parent=L end end
L.Parent=m
c("TextButton",{Name="Catcher",BackgroundTransparency=1,Size=ag(1,1),ZIndex=0},m)
c("Folder",{Name="PopupCatcher"},H)
m.AnchorPoint,m.ZIndex,m.ClipsDescendants=Vector2.zero,2,true
m.Parent=I
local M=bv(I,20,"ShadowTransparency",0)
M.AnchorPoint=Vector2.zero
local N=z and{bV(I,3),bV(I,3)}or{}
local O=aG()
local P,Q=t and 2 or 4,t and 4 or 2
local R,S=ae(1,ak(w[P]-A)),p
local T={F-E/2,A,F+E/2,A}
local U,V={0,0,0,0},{T[1],A,T[3],A}
local W,X=true,false
local Y={Shell=H}
function Y:Step(Z)
local _=ak(T[P]-A)/R
V[P],V[Q]=W and w[P]or A,W and _>.86 and w[Q]or A
local az=af(if not W then _*1.1-.25 elseif D then _*1.1 else _*1.25-.12,0,1)
if W then
az=D and az^.6 or az*az*(3-2*az)end
V[1]=F-E/2+(w[1]-F+E/2)*az
V[3]=F+E/2+(w[3]-F-E/2)*az
local aH=false
for aI=1,4 do
local aM=V[aI]-T[aI]
if ak(aM)>.12 or ak(U[aI])>3 then
T[aI],U[aI]=an.Solve(T[aI],U[aI],V[aI],W and aI%2==0 and au.Move or au.Quick,W and au.Drop or 1,Z)
aH=true else
T[aI],U[aI]=V[aI],0 end end
return aH and(W or ak(T[P]-A)>3)end
function Y:Render()
local Z,_=ah(T[1]+.5),ah(T[2]+.5)
local az,aH=ae(Z+2,ah(T[3]+.5)),ae(_+1,ah(T[4]+.5))
local aI,aM=az-Z,aH-_
local aW=ak((t and aH or _)-A)
local a1=W and ai(28,aI*.34)*af(1.3-2*aM/p,0,1)or 0
local a2=ah(ai(ae(s,a1),aI/2,ae(aM,4))+.5)
local a5=z and ah(a2*af(1-aW/6,0,1)+.5)or 0
local bf=t and _ or _-a5
O(m,"Position",b(Z+J,bf+K))
O(m,"Size",b(aI,aM+a5))
O(r,"CornerRadius",aC(0,a2))
local bg=ah(af(1-ak(T[P]-A)/R,0,1)*18+.5)
O(L,"Position",b(0,w[2]-bf-B*bg))
O(L,"Size",b(q and o or aI,S))
O(L,"Visible",aM>26)
O(M,"Position",b(Z-20+J,bf-20+K))
O(M,"Size",b(aI+40,aM+a5+40))
for bo,by in ab(N)do
local bz=if bo==2 then y.X-az else Z-x.X
local bA=ah(af(ai(bz,aM*.5,k*(1-aW/4)),0,k)+.5)
by.Place(O,t and bH or bm,(bo==2)~=t,bA,Z+J,_+K,az+J,aH+K,t and 4000 or aM+a5)end
if not W and not X and ak(T[P]-A)<=3 then
X=true
task.defer(function()
if Y.Gone then
Y.Gone()end
H:Destroy()
if e.Unloaded or not n.Parent or n:FindFirstChildOfClass"UIScale"then
return end
local bo=c("UIScale",{Scale=1.025},n)
ad(bo,h.Move,{Scale=1})
ax(h.Move.Time,function()
bo:Destroy()end)end)end end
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
an.Wake(Y)end
function Y.Close()
W,m.Interactable=false,false
an.Wake(Y)end
Y:Render()
an.Wake(Y)
a.Swing(m.GlassEdge)(110)
return Y end end
local cy,cz,aM,cj
do
local i="iVBORw0KGgoAAAANSUhEUgAABAAAAADwBAMAAABs7gu6AAAAElBMVEX///////////////////////+65XQCAAAABnRSTlMAKFB9r+sWdAwjAAAJVElEQVR42u2dS1JbSRBF63009xJYgpfAElgqpvFcSDDXd66f508SjDB2Tyqbq+uSewF1TgQBjXifirgdzluZlZkSVE3TfEm/z1/Txyyl1N+mn5Ob9GuTUmq+pN9H++w5f43zxW3+2/h5d5N+HfI9tvna+Zf0++0uvT/epp/Tr+ljIdc0X9Lvk/ztSu4dn5/zNYfb9PPlLr3f2+dD/nl0l94f5N2H/P3tLr1/y//d53s82DvUvP6W/wfqBgEgAEAAgAAAAKC6fYA2e0z1uOGBh5RSl33w6C69//M1fSyzL91mDxt+spdr4/ftTfr1I3tX96nH/HW6Sb/22QNPs28+ir9tzMPei+/emg/2z9THx/uv5D3VY9e6fmIAgkBAAIAAAAEAAEBd+wDhHyMXvrN8tXrQx9v080k87FHy2J4nD58ceezv+Tlxz8ifb+UZ7sGD8OLJfLa+Y5J7buTaPvvrmS5a3uFH5esnBiAIBAQACAAQAAAA1LUPEP5T9wOexIs2krOemcfd5rrz8Lid1L17zfvMfO1cfPTSfO5g158kZx+e1v3vwWr64x6vsr4HyZMP+T1Wla+fGIAgEBAAIABAAAAAUNc+QJd96FJq3j0nHufbX3Jt+dx85nP2oHvxtOpT+0KuXH22++TW/GwSj30onKEf7Bl6j8ild1/Tx1r8+kyeXfP6iQEIAgEBAAIABAAAAHXtA7hnXNoZ9fgszpevpb79aD51mT9/tBr3V6mr93y2+thn87KpcI9788fBSJ6rdfT+s75fyTPXtn5iAIJAQACAAAABAABAXfsA2i/vh9W3ew25+lw/c96LB9W+95qP1h514bGj7n2Xv67l1LXG3f27Pl89+cLO309kjeqxa14/MQBBICAAQACAAAAAoK59gE7OvR8sX320fnraL38vefOT1dJrDjqujTP0pZp39bGlvnat3bt0nl4/m1svP++71xbetdb1EwMQBAICAAQACAAAAOraB9C69/v02U9uL+fg1Tt6/br60lb66XXmkzcFz9sUPm9l5t7Wnr8Xn+v3HFlP/tLcv8jjrwoz/mpdPzEAQSAgAEAAgAAAAKCufYDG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"
local j,k,l=1024,6,40
local function m(n)
local o={}
for p=1,64 do
o[("ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/"):byte(p)]=p-1 end
local p={}
for q=1,#n,4 do
local r,s,t,u=n:byte(q,q+3)
local v=o[r]*262144+o[s]*4096+(o[t]or 0)*64+(o[u]or 0)
local w=string.char(v//65536,v//256%256,v%256)
p[#p+1]=o[u]and w or w:sub(1,o[t]and 2 or 1)end
return table.concat(p)end
local n={}
function a.Picture(o,p)
if n[o]==nil then
n[o]=false
pcall(function()
local q="FishyUI/"..o
if not isfile(q)then
a.Write(o,al(p)=="function"and p()or m(p))end
local r=isfile(q)and getcustomasset(q)
if al(r)=="string"and r~=""then
n[o]=r end end)end
return n[o]end
local function o()
return a.Picture("sheet2.png",i)end
local p="iVBORw0KGgoAAAANSUhEUgAAACAAAAAgBAMAAACBVGfHAAAAMFBMVEX///////////////////////////////////////////////////////////////9Or7hAAAAAEHRSTlMAESIzRFVmd4iZqrvM3e7/dpUBFQAAAGlJREFUeNrdkbENgDAQA50oJUNkFAZCsBKjUDEKLR0FBUeDlE8eiR6XZ+nltwOqFdUKWPNjDoBgK+4I4uoLSDvisAcmxGJBR9RswSmRqxSoCYYL9i9Qv6+o3oIkV+FLyW4GN1QzZfhc/wZ2pjY3TCUjrwAAAABJRU5ErkJggg=="
function a.Cells(q,r,s,t,u)
local v=a.Picture("cell1.png",p)
if not v then
return end
local w=g(c("ImageLabel",{Name="Cells",BackgroundTransparency=1,Image=v,ScaleType=Enum.ScaleType.Tile,TileSize=ag(1/r,1/s),Size=ag(1,1),ZIndex=t},q),{ImageColor3=function()
return aa.PaneMid:Lerp(aa.Deep,.72)end})
if u then
am(w,u)end end
function a.Initial(q)
return(q:match"^%s*([%z\1-\127\194-\244][\128-\191]*)"or"?"):upper()end
function a.ShowTab(q,r,s,t,u)
local v=t and t.IconImage
q(r,"Visible",v~=nil)
q(s,"Visible",v==nil)
if not v then
return q(s,"Text",a.Initial(t and t.Name or u))end
for w,x in ab{"Image","ImageRectOffset","ImageRectSize"}do
q(r,x,v[x])end end
local function q(r)
local s=a.Painted[r]or a.Painted.Accent
local t=s and s.Stops[#s.Stops].color or aa.Accent
if.2126*t.R+.7152*t.G+.0722*t.B>.85 then
return aa.Ink:Lerp(aa.AccentDeep,.25)end
return as(1,1,1):Lerp(t,aa.Calm)end
function cy()
return q"Toggles"end
function cz()
return q"Sliders"end
aM={live={},connection=nil}
local r=12
local s=.42
function aM.Stop()
if aM.connection then
aM.connection:Disconnect()end
aM.connection=nil
aL(aM.live)end
function aM.Release()
for t in pairs(aM.live)do
t.hovered,t.held=false,false end end
function a.Grain(t,u,v,w,x,y,z)
local A=o()
if not A then
return nil end
local B=g(c("ImageLabel",{Name="Pixels",BackgroundTransparency=1,Image=A,ImageRectOffset=ac(x,0),ImageRectSize=ac(v*l/w,l),Size=b(v,w),ZIndex=u},t),z)
c("UIGradient",{Transparency=y},B)
return B end
a.ENDS=aY(0,0,.28,1,.72,1,1,0)
function a.Faint(t)
return t+(1-t)*.4*aa.Calm end
function a.Lit(t,u)
return function()
if t.Disabled then
return aS(aa.Glyph:Lerp(aa.Deep,.35))end
if t.Risky then
return aS(aa.Danger:Lerp(as(),.28),aa.Danger)end
return u()end end
function a.RiskyText()
return aa.Danger:Lerp(aa.TextPrimary,.3)end
local t=aY(0,.75,.5,.3,1,0)
function cj(u,v,w,x)
local y=o()
local z=g(c(y and"ImageLabel"or"Frame",{Name="Pixels",AnchorPoint=ac(0,.5),Position=d(0,3,.5,0),Size=d(1,-6,0,l/2),BackgroundTransparency=y and 1 or 0,ZIndex=v},u),{[y and"ImageColor3"or"BackgroundColor3"]=w})
local A,B
if y then
z.Image=y
z.ImageTransparency=x
c("UIGradient",{Transparency=t},z)else
local C={}
for D=0,8 do
C[D+1]=NumberSequenceKeypoint.new(D/8,D%2==0 and 1 or.55+x*.45)end
A=c("UIGradient",{Transparency=NumberSequence.new(C)},z)end
local C={Label=z,width=0,height=l/2,from=0,restAt=0,held=false,hovered=false,soft=false,phase=0,pace=0,glow=0,shown=1,showing=true}
local D=aG()
function C:Draw()
if not y then
D(A,"Offset",ac(self.phase%k/k*.25,0))
return end
local E=ah(self.phase)
local F=(1-x+.2*self.glow)*self.shown
local function G(H,I,J)
D(H,"ImageRectOffset",ac(self.from,I%k*l))
D(H,"ImageTransparency",1-ah(ai(1,F)*J*40+.5)/40)end
local H=0
if self.soft and self.stop and self.pace<r*.7 then
H=af((self.phase-E-.5)*(1+self.pace/3)+.5,0,1)
if not B then
B=z:Clone()
B.Parent=u end
G(B,E+1,math.sin(H*math.pi/2))elseif B then
B:Destroy()
B=nil end
G(z,E,math.cos(H*math.pi/2))end
function C:Fit(E,F)
E=ae(0,ah(E-5.5))
F=F or l/2
if E==self.width and F==self.height then
return end
if F~=self.height then
z.Size=d(1,-6,0,F)end
self.width,self.height=E,F
if y then
z.ImageRectSize=ac(ai(E*l/F,j),l)end
if B then
B.Size,B.ImageRectSize=z.Size,z.ImageRectSize end end
function C:Step(E,F)
if self.held or self.hovered or F<self.restAt then
self.stop=nil
self.pace+=((self.drive or r)-self.pace)*(1-math.exp(-E/.16))
self.phase+=self.pace*E else
if not self.stop then
self.stop=math.ceil(self.phase+self.pace*s)
self.brake=(self.stop-self.phase)/ae(self.pace,1.5)end
local G=(self.stop-self.phase)*math.exp(-E/self.brake)
self.phase,self.pace=self.stop-G,G/self.brake
if G<.03 then
self.phase,self.pace=self.stop,0 end end
self.glow+=(self.pace/r-self.glow)*(1-math.exp(-E/.14))
local G=self.showing and 1 or 0
self.shown+=(G-self.shown)*(1-math.exp(-E/.09))
if ak(G-self.shown)<.02 then
self.shown=G end
if not self.showing and self.shown==0 or self.pace==0 and self.stop and self.glow<.02 and self.shown==G then
self.glow,self.pace,self.soft=0,0,false
self.phase=(self.stop or math.ceil(self.phase))%k
self.stop=nil
z.Visible=self.showing
return false end
return true end
local function E()
if aM.live[C]then
return end
aM.live[C]=true
if aM.connection then
return end
aM.connection=bq.Heartbeat:Connect(function(F)
F=ai(F,.1)
local G=os.clock()
for H in pairs(aM.live)do
if not H.Label.Parent or not H:Step(F,G)then
aM.live[H]=nil end
H:Draw()end
if next(aM.live)==nil then
aM.Stop()end end)end
function C:Wake(F)
if e.Unloaded or a.Current.still or h.Less or not self.showing then
return end
self.restAt=ae(self.restAt,os.clock()+F)
E()end
function C:Hold(F)
self.held=F and not(a.Current.still or h.Less)
self.soft=true
if F then
self:Wake(0)end end
function C:Hover(F)
if F and aN:GetLastInputType()==aJ.Touch then
self.soft=true
return self:Wake(.9)end
self.hovered=F and not(a.Current.still or h.Less)
if F then
self.soft=true
self:Wake(0)end end
function C:Show(F,G)
if F==self.showing and not G then
return end
self.showing=F
if F then
z.Visible=true end
if G then
self.shown=F and 1 or 0
z.Visible=F
self:Draw()else
E()end end
C:Draw()
return C end end
local ck,cl
do
ck=aQ"SoundService"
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
local t=c("Sound",{Name="FishyUI_"..p,SoundId=s or i,RollOffMaxDistance=0},ck)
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
aF.SoundEnabled=self.SoundEnabled
bL"SoundEnabled"end
function e:SetSoundVolume(p)
self.SoundVolume=af(tonumber(p)or.6,0,1)
aF.SoundVolume=self.SoundVolume
bL"SoundVolume"end
function e:PlaySound(p)
at(p)end
function cl()
e.SoundEnabled=aF.SoundEnabled~=false
e.SoundVolume=tonumber(aF.SoundVolume)or.6 end end
local a5,bf,bM,aH,b5,cA,cB
do
local i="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"
a.ICON_CELL=40
local j,k=16,480
a5,bf=27,10
local l="house sprout scroll hexagon globe user settings swords eye crosshair zap coins shopping-bag gift map-pin gauge ".."timer bug sparkles activity shield wrench palette gamepad-2 keyboard check triangle-alert circle-x bell info search grip ".."chevron-down chevron-up fish leaf trees carrot apple flower-2 egg paw-print bone cat dog bird rabbit turtle ".."feather worm cloud sun moon snowflake flame droplet wind mountain waves tent-tree anchor ship plane rocket ".."car train-front gem crown trophy medal star heart skull ghost sword axe pickaxe hammer bomb target ".."radar scan key lock lock-open eye-off users user-plus bot brain cpu server database wifi battery plug ".."power terminal code folder save download upload copy clipboard-list trash-2 pencil link image camera video music ".."volume-2 mic message-circle mail phone send calendar clock hourglass history refresh-cw repeat play pause square skip-forward ".."plus minus x circle-check circle-help list layers layout-dashboard layout-grid package backpack briefcase wallet banknote piggy-bank shopping-cart ".."store tag percent chart-line trending-up sliders-horizontal toggle-right mouse-pointer-click move maximize footprints person-standing dumbbell hand magnet flask-conical ".."wand-sparkles dices puzzle book-open ticket party-popper utensils candy flag compass route castle door-open bed lightbulb infinity ".."hash type monitor smartphone shirt heart-pulse pill shield-check ban log-out text-cursor-input square-stack "
local m="fish fish angl bait,egg egg hatch incubat easter,type text font label typograph,eye-off hide stealth invisib,".."eye esp visual render wallhack see. cham xray,target hitbox trigger,".."crosshair aim target silent gun weapon shoot,sprout farm garden plant grow harvest seed crop autofarm planter,".."swords combat fight kill boss mob pvp battle raid enem attack,sword sword melee blade katana slash,".."skull skull death dead die.,ghost ghost spirit halloween haunt noclip,bomb bomb grenade nuke tnt,".."hexagon hive honey,bug bee insect debug,paw-print pet animal creature mount,cat cat. cats kitten,".."dog dog. dogs puppy,bird bird chicken duck,rabbit rabbit bunny,turtle turtle,worm worm,bone bone fossil,".."feather wing feather,flower-2 flower bloom rose. petal,carrot carrot vegetable,apple apple fruit berry,".."trees tree wood forest chop lumber,leaf leaf nature herb,".."pickaxe mine. mining miner ore. ores dig quarry rock stone pickaxe,axe axe,".."scroll quest. quests questl mission task,clipboard-list checklist todo bounty,".."shield-check admin whitelist verif godmode god.,shield defen protect safe anti shield armor,".."ban ban. kick blacklist,shopping-cart cart autobuy purchas,store merchant vendor market,".."shopping-bag shop store buy sell trad,ticket ticket pass. gamepass raffle,".."gift reward gift code. codes redeem event claim,wallet wallet balance,banknote bank salary pay,".."piggy-bank saving,gem gem gems diamond crystal jewel,coins money cash coin token currency gold earn,".."crown crown king royal vip premium,medal badge achiev medal,trophy trophy rank leaderboard champion win. wins,".."star star. stars favorit favourit prestige xp. level mastery,map-pin teleport travel location warp tp. waypoint,".."map world. map island zone area,server server lobby,globe world global region language,".."users players team. group friend guild clan crew member,user-plus invite follow,".."user player character local self profile,person-standing avatar emote pose dance body humanoid animat,".."shirt cloth outfit cosmetic wardrobe skin,footprints walk,plane fly flight plane,".."rocket rocket space. launch jetpack,car car. cars vehicle driv drive,ship boat ship sail pirate,".."anchor anchor dock harbor,zap boost power speed exploit fast instant turbo,trending-up upgrade increas multipl,".."timer timer time cooldown playtime,clock clock hour,calendar calendar daily week season,".."hourglass wait delay afk idle,gauge performance fps stat ping,activity status live log. logs,".."terminal terminal console command execut,code script source lua developer dev.,cpu cpu. memory hardware,".."database database data.,brain brain ai. smart,bot bot. bots npc robot automat,".."dices luck chance random gambl casino dice roll spin,percent percent odds,".."wand-sparkles magic spell wand enchant skill abilit,flask-conical potion brew alchem chem lab.,".."flame fire burn lava flame heat,snowflake snow ice. freez winter christmas,droplet water. liquid blood,".."waves sea. ocean swim beach wave waves,mountain mountain hill climb terrain,sun sun. sunny day.,moon moon night,".."cloud cloud weather rain sky,wind wind.,tent-tree camp surviv,castle castle tower dungeon tycoon base.,".."door-open door room,bed bed. sleep,utensils food cook eat hunger kitchen,candy candy sweet,".."heart heart love heal life lives,heart-pulse health medic revive,pill pill drug,".."dumbbell train gym strength workout muscle,magnet magnet collect attract vacuum pickup loot,".."backpack inventor backpack bag,package item crate chest box package drop. drops,".."briefcase job. jobs work. business,hammer build craft hammer forge smith,sparkles auto feature,".."palette theme colour color appearance paint style look customi,keyboard keybind hotkey shortcut keyboard bind,".."bell notif alert remind announc,volume-2 sound volume mute,music music song audio radio,".."mic voice mic. microphone,image image picture photo texture media,camera camera fov zoom freecam screenshot,".."video video record,monitor screen display window,smartphone mobile,message-circle chat message discord talk,".."send send webhook,mail mail inbox,phone phone,save save config. configs preset,folder folder file,".."download download import,upload upload export,copy copy clone duplicat,trash-2 delete remove clear clean trash,".."pencil edit rename write,link link url website,history changelog history update news,".."refresh-cw refresh reset reload restart respawn rejoin,repeat repeat loop rebirth macro,play play. start.,".."pause pause,square stop,skip-forward skip next,log-out unload exit leave quit logout,key key. keys unlock,".."lock lock security password login,circle-help ask. question help faq support tutorial,info about info credit,".."book-open book guide read document lore,search search find,scan scan,radar radar track detect,".."compass explore navigat,route path route,flag flag checkpoint race finish,hand hand. hands grab touch steal,".."move drag position movement move,toggle-right toggle switch,sliders-horizontal slider adjust tuning filter,".."mouse-pointer-click button click,text-cursor-input input textbox field,list dropdown list,".."layers layer section stack,square-stack depend nested,layout-dashboard dashboard overview,".."layout-grid universal general hub. hubs element widget gallery,wifi network internet connect,".."battery battery energy stamina,plug plugin addon extension,lightbulb idea tip. tips hint light,".."puzzle puzzle minigame,infinity infinit unlimit,hash number count id.,chart-line chart graph analytic,".."tag price tag,circle-check done complete accept confirm apply,circle-x cancel close,plus add. create new.,".."party-popper fun. troll celebrat,house home main welcome spawn,gamepad-2 game mode mini,".."settings setting config option interface ui preference gear,wrench misc tool other util extra,".."train-front station railway,"
local n={home="house",unlock="lock-open",edit="pencil",sliders="sliders-horizontal",wand="wand-sparkles",dice="dices",paw="paw-print",["alert-triangle"]="triangle-alert",["x-circle"]="circle-x",["check-circle"]="circle-check",["help-circle"]="circle-help",["circle-question-mark"]="circle-help"}
local o,p={},{}
do
local q,r=0,0
for s in l:gmatch"%S+"do
o[s]=q
q+=1 end
for s in m:gmatch"[^,]+"do
r+=1
local t,u=s:match"^(%S+) (.*)$"
for v in u:gmatch"%S+"do
p[v]={r,o[t]}end end end
local function q()
return a.Picture("icons1.png",i)end
local function r(s)
if al(s)~="string"then
return nil end
s=s:lower():gsub("^lucide%-","")
s=n[s]or s
if o[s]then
return o[s]end
local t=s
while t:find("-",1,true)do
t=t:gsub("%-[^%-]*$","")
if o[n[t]or t]then
return o[n[t]or t]end end
local u
for v,w in pairs(o)do
if(#s>1 and v:sub(1,#s+1)==s.."-"or#v>3 and s:sub(1,#v)==v)and(not u or w<u)then
u=w end end
return u end
local function s(t)
local u
for v in t:lower():gmatch"%w+"do
local w=p[v.."."]
if w and(not u or w[1]<u[1])then
u=w end
for x=2,#v do
w=p[v:sub(1,x)]
if w and(not u or w[1]<u[1])then
u=w end end end
return u and u[2]end
local function t(u)
if al(u)=="string"then
u=r(u)end
return u and ac(u%j,u//j)*a.ICON_CELL end
local u
function bM(v,w)
if v==false then
return nil end
local x=bT(v)
if x then
return{Url=x,ImageRectOffset=Vector2.zero,ImageRectSize=Vector2.zero}end
if u and v then
local y,z=pcall(u.GetAsset,v)
if y and z and z.Url then
return z end end
local y=t(r(v)or w and s(w))
x=y and q()
return x and{Url=x,IconName=v,ImageRectOffset=y,ImageRectSize=ac(a.ICON_CELL,a.ICON_CELL)}or nil end
function e:SetIconModule(v)
u=v end
function e:ApplyIcon(v,w)
if al(w)=="string"then
w=bM(w)end
w=w or{Url="",ImageRectOffset=Vector2.zero,ImageRectSize=Vector2.zero}
v.Image,v.ImageRectOffset,v.ImageRectSize=w.Url,w.ImageRectOffset,w.ImageRectSize
return v end
function e:CreateIcon(v,w,x,y)
local z=self:ApplyIcon(c(x and"ImageButton"or"ImageLabel",{BackgroundTransparency=1,ScaleType=Enum.ScaleType.Fit}),v)
for A,B in pairs(w or{})do
if al(B)=="function"or al(B)=="string"and A~="Name"and bC(B)then
g(z,{[A]=B})else
z[A]=B end end
z.Parent=y or z.Parent
return z end
function aH(v,w,x,y,z)
local A=bM(w,x)
return A and e:CreateIcon(A,{Name="Icon",AnchorPoint=ac(.5,.5),Size=b(y,y),ZIndex=z},false,v)end
function b5(v,w,x)
local y=aH(v,"chevron-down",nil,15,w)
if not y then
local z,A=cw(v,w)
z.Position,z.Rotation=d(1,-16,.5,0),90
for B,C in ab(A)do
g(C,{BackgroundColor3=x or"TextSecondary"})end
return function(B,C)
ad(z,C and h.Now or h.Move,{Rotation=B and-90 or 90})end,z,A,"BackgroundColor3"end
y.Position=d(1,-16,.5,0)
g(y,{ImageColor3=x or"TextSecondary"})
y.ScaleType=Enum.ScaleType.Stretch
local z,A=false,0
return function(B,C)
if B==z then
return end
z=B
A+=1
local D=A
local function E()
y.ImageRectOffset=t(z and"chevron-up"or"chevron-down")end
if C or not e.Toggled then
ad(y,h.Now,{Size=b(15,15)})
return E()end
ad(y,h.Press,{Size=b(15,1)})
ax(h.Press.Time,function()
E()
if D~=A then
return end
ad(y,h.Move,{Size=b(15,15)})end)end,y,{y},"ImageColor3"end
function cA(v,w)
local x=aH(v,"check",nil,14,w)
if x then
x.Position,x.ImageTransparency=ag(.5,.5),1
g(x,{ImageColor3=aO})
return function(y,z)
if z then
x.ImageTransparency=y and 0 or 1 else
ad(x,h.Hover,{ImageTransparency=y and 0 or 1})end end end
local y=c("Frame",{Name="Check",AnchorPoint=ac(.5,.5),Position=ag(.5,.5),BackgroundTransparency=1,Size=b(12,12),ZIndex=w},v)
local function z(A,B,C)
local D=g(c("Frame",{AnchorPoint=ac(.5,.5),Position=b(A,B),Size=b(0,2),Rotation=C,ZIndex=w},y),{BackgroundColor3=aO})
am(D,1)
aE.Add(D)
return D end
local A,B=z(2.9,7.3,45),z(7.3,5.6,-50)
local C=0
return function(D,E)
C+=1
local F=C
if E then
A.Size=b(D and 4.5 or 0,2)
B.Size=b(D and 9 or 0,2)elseif D then
ad(A,h.Press,{Size=b(4.5,2)})
ax(.08,function()
if F==C then
ad(B,h.Exit,{Size=b(9,2)})end end)else
ad(B,h.Exit,{Size=b(0,2)})
ad(A,h.Exit,{Size=b(0,2)})end end end
a.BAR_CELLS=a5
function a.Bar(v,w,x,y)
local z=q()
local A=c(z and"ImageLabel"or"Frame",{Name="Bar",BackgroundTransparency=1,ZIndex=w},v)
if z then
A.Image,A.ImageRectOffset=z,ac(0,k)end
g(A,{[z and"ImageColor3"or"BackgroundColor3"]=x})
return function(B,C,D,E,F)
y(A,"Visible",C>0)
y(A,"Position",b(0,B))
y(A,"Size",b(C*(E+2)/D-2,4))
if z then
y(A,"ImageRectSize",ac((C*bf-2)*2,8))end
y(A,z and"ImageTransparency"or"BackgroundTransparency",F)end end
function cB(v,w,x)
local y,z=a5*bf,aG()
local A=c("Frame",{Name="Fuse",BackgroundTransparency=1,Size=b(y,4),ZIndex=x},v)
local B,C=a.Bar(A,x,"TextMuted",z),a.Bar(A,x,function()
return w end,z)
B(0,a5,a5,y-2,.78)
return A,function(D)
C(0,D,a5,y-2,0)end end end
local by,aW,bN,cm,az,bg,a1,bO,cn,cC,b6,co,bz,aI
do
by={}
function aI(i,j)
local k=i and table.find(i,j)
if k then
table.remove(i,k)end end
aW={}
aW.__index=aW
local i={Frame=true,Card=true,Container=true,Instance=true,Holder=true,Page=true,Scroller=true,Sides=true,Button=true,Label=true,TextLabel=true,ImageLabel=true,VideoFrame=true,ViewportFrame=true}
local j={}
function bN(k)
local l=setmetatable({W=k,Built=false,Queue={},Tracks={},Scope=cH(true)},aW)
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
local l=bi
bi=self.Scope
local m,n=pcall(k)
bi=l
if not m then
error(n,0)end
return end
aj(self.Queue,k)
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
local k,l=self.Queue,bi
self.Queue,self.Building=nil,true
bi=self.Scope
for m,n in ab(k)do
local o,p=xpcall(n,debug.traceback)
if not o then
warn("[FishyUI] could not build a control: "..ap(p))end end
self.Attach()
bi,self.Building=l,false
local m=self.Tracks
self.Tracks=nil
local n=self.W.Scale.Scale
for o,p in ab{true,false}do
local q={}
for r,s in ab(m)do
if s.Early==p then
s:Measure(n)
aj(q,s.Read(s.Width))end end
for r,s in ab(q)do
s()end end end
local k={}
k.__index=k
function k:Measure(l)
self.Scale=l
self.Width=self.Inst.AbsoluteSize.X/self.Scale end
local l,m={},{}
local function n(o)
local p=l
l={}
if e.Unloaded then
return end
local q={}
for r,s in ab{true,false}do
local t={}
for u in pairs(p)do
if u.Early==s then
local v,w=u.Width,u.Scale
q[u.W]=q[u.W]or u.W.Scale.Scale
u:Measure(q[u.W])
local x=ak(u.Width-v)
if x<1 and u.Scale~=w and not o then
u.Width=v
if next(m)==nil then
ax(.12,function()
for y in pairs(m)do
l[y]=true end
m={}
n()end)end
m[u]=true elseif x>.01 then
aj(t,u.Read(u.Width))else
u.Width=v end end end
for u,v in ab(t)do
v()end end end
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
aj(self.Tracks,r)else
r:Measure(self.W.Scale.Scale)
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
aj(self.Waiting,o)else
task.defer(o)end end
function aW:Open()
self.Scope.hidden=false
self:Build()
b0(self.Scope)
self:CatchUp()end
function aW:Drop()
self.Built,self.Scope.hidden=true,true
aI(bQ,self.Scope)
for o in pairs(table.clone(self.Scope.Members))do
bD(o)end end
function aW:Seen()
return self.Built and not self.Scope.hidden and self.W.Holder.Visible end
az={}
az.__index=function(o,p)
local q=az[p]
if q~=nil then
return q end
local r=rawget(o,"Host")
if not i[p]or not r or r.Built then
return nil end
r:Build()
return rawget(o,p)end
function bg(o,p)
return setmetatable({W=o,Host=p,Order=0,Visible=true,Elements={}},az)end
function az:Mount(o,p)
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
for t in pairs(aM.live)do
if t.Label:IsDescendantOf(r)then
t.hovered,t.held=false,false end end end
function az:Hold(q)
q.List=self.Elements
aj(self.Elements,q)
if self.Destroyed then
q:Destroy()end end
function az:View(q,r)
self.Card,self.Holder,self.Frame,self.Container=q,q,r,r
if not self.Visible then
q.Visible=false end end
function az:SetVisible(q)
self.Off=not q
self:Update()end
function az:Show()
self:SetVisible(true)end
function az:Hide()
self:SetVisible(false)end
function az:Update()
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
function az:Destroy()
if self.Destroyed then
return end
self.Destroyed,self.Off=true,true
for q,r in ab(table.clone(self.Elements))do
if r.Destroy then
r:Destroy()end end
if self._gone then
self._gone()end
aI(self.List,self)
aI(e.DependencyBoxes,self)
self:Update()
if self.Own then
self.Own:Drop()end
for q,r in ab{"Card","Button","Page","Entry"}do
local s=rawget(self,r)
if s then
s:Destroy()end end end
for q in("Resize RefreshSides Hover UpdateTabInfo UpdateCorners SetPoppedOut TogglePoppedOut SetMaxPopOutHeight SetPopOutWidth"):gmatch"%a+"do
az[q]=function()end end
function az:SetMaxHeight(q)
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
s=c("Frame",{Name="Content",BackgroundTransparency=1,Size=ag(1,0),AutomaticSize=aA.Y})
for u,v in ab(r:GetChildren())do
if v:IsA"GuiObject"then
v.Parent=s end end
a1(s,f.ElementGap)
s.Parent,self.Frame,self.Container=r,s,s end
local u=g(c("ScrollingFrame",{BackgroundTransparency=1,LayoutOrder=3,CanvasSize=d(),AutomaticCanvasSize=aA.Y,ScrollBarThickness=3,ScrollBarImageTransparency=.6,ScrollingDirection=aX.Y},s.Parent),{ScrollBarImageColor3="Glyph"})
aR(u,8,1,8)
s.Parent=u
function self.Fit()
u.Visible=s.Visible
u.Size=d(1,16,0,math.ceil(ai(s.AbsoluteSize.Y/self.W.Scale.Scale+2,ae(40,(self.MaxHeight or 9999)-t))))end
for v,w in ab{"AbsoluteSize","Visible"}do
s:GetPropertyChangedSignal(w):Connect(self.Fit)end
self.Fit()end)end
function co(q,r,s,...)
local t=false
task.defer(function()
if not t then
q()end end)
e:SafeCallback(r,...)
e:SafeCallback(s,...)
t=true
q()end
function bz(q,r)
co(function()
e:UpdateDependencyBoxes()
if q._synced then
e:UpdateKeybindFrame()end end,q.Callback,function(s)
return e:SafeCallback(q.Changed,if r==nil then q.Value else s)end,if r==nil then q.Value else r)end
function az:Control(q,r,s,t,u)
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
bz(self)end end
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
aI(self.Parent.Addons or self.Parent.Elements,self)
if q and r==nil then
aI(q,self)elseif q and q[r]==self then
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
by.KeyPicker(self._box,self,q,r)
return self end
function j:AddColorPicker(q,r)
by.ColorPicker(self._box,self,q,r)
return self end
function j:AddSettings(q)
return self.Settings or by.Settings(self._box,self,q or{})end
local function q(r,s,t,u,v)
local w=c("Frame",{Name="Accessories",BackgroundTransparency=1,AnchorPoint=ac(1,.5),Position=d(1,0,.5,0),Size=ag(0,1),AutomaticSize=aA.X,ZIndex=3})
c("UIListLayout",{FillDirection=Enum.FillDirection.Horizontal,HorizontalAlignment=Enum.HorizontalAlignment.Right,VerticalAlignment=Enum.VerticalAlignment.Center,SortOrder=Enum.SortOrder.LayoutOrder,Padding=aC(0,5)},w)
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
function az:NextOrder()
self.Order+=1
return self.Order end
function a1(r,s)
return c("UIListLayout",{Padding=aC(0,s),SortOrder=Enum.SortOrder.LayoutOrder,HorizontalAlignment=Enum.HorizontalAlignment.Center},r)end
function bO(r,s,t)
return r.MouseEnter:Connect(function()
local u=s()
t=t or e.Window and e.Window._W
if t and u and u~=""then
t:ShowTooltip(r,u)end end),r.MouseLeave:Connect(function()
if t then
t:HideTooltip(r)end end)end
function az:SetTooltip(r)
self.Tooltip=r
if self.Tipped or not(r or self.W.Slim)then
return end
self.Tipped=true
local function s()
bO(self.Button,function()
return self.Tooltip or self.W.Slim and self.Name end,self.W)end
if rawget(self,"Button")then
s()else
self:Mount(s)end end
function cm(r,s,t,u,v)
local w,x=0,aG()
local function y()
if w==0 then
return end
local z,A=aD(t.Text,13,av.GothamMedium)*1.04+12,w
local B=v()
local C=z+B<=A
local D=ah(C and ai(A-z,ae(B,A*.52,104))or A)
x(s,"Size",d(1,0,0,C and f.RowHeight or f.RowHeight+22))
x(t,"Size",C and d(1,-D-8,1,0)or d(1,0,0,18))
x(u,"AnchorPoint",ac(1,1))
x(u,"Position",ag(1,1))
x(u,"Size",d(0,D,0,f.RowHeight))
return D end
r.Host:Track(s,function(z)
w=z
return y end)
return y end
function cn(r,s,t)
local u=c("Frame",{Name="Row",BackgroundTransparency=1,Size=d(1,0,0,t and ae(22,t+9)or f.RowHeight),LayoutOrder=s})
local v=g(ar(u,{Name="Label",FontFace=aw,TextSize=t or 13,RichText=true,Size=d(1,-10,1,0),ZIndex=2}),{TextColor3="TextSecondary"})
local w={Row=u,Label=v}
local x,y
function w.SetControl(z,A)
x=z
z.AnchorPoint,z.Position=ac(1,.5),ag(1,.5)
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
local v=c("Frame",{Name="Header",BackgroundTransparency=1,Size=d(1,0,0,23),LayoutOrder=1},s)
local w,x=aH(v,u,t,16,3),13
if w then
w.Position,x=d(0,8,.5,0),24
g(w,{ImageColor3="Accent"})else
local y=g(c("Frame",{AnchorPoint=ac(0,.5),Position=ag(0,.5),Size=b(4,13),ZIndex=3},v),{BackgroundColor3="Accent"})
am(y,2)end
local y=g(ar(v,{Text=t,TextSize=14,Position=b(x,0),Size=d(1,-x,1,0),ZIndex=3}),{TextColor3="TextPrimary"})
local z=g(c("Frame",{Name="Line",Position=d(0,0,1,3),Size=d(1,0,0,1),BackgroundTransparency=.9,ZIndex=3},v),{BackgroundColor3="Rim"})
return v,y,z end
local function s(t,u,v,w)
local x=c("Frame",{Name=u,Size=d(1,0,0,0),AutomaticSize=aA.Y,LayoutOrder=v},t)
if w then
x.BackgroundTransparency=1 else
bI(x,f.CardRadius)
aR(x,f.CardPadding,f.CardPadding,f.CardPadding,f.CardPadding)end
a1(x,9)
return x,x end
az.NewCard=s
function cC(t,u,v,w,x,y)
local z,A,B=bg(t,u),x.Name or"Groupbox",x.Collapsed==true
z.Name,z.Type,z.Place=A,"Groupbox",w
local C,D=string.format("%s/%s/%s",t.Info.Title,ap(u.Name),A),nil
while u[C]do
C..="+"end
u[C],y[A]=true,z
function z._gone()
u[C]=nil
if y[A]==z then
y[A]=nil end end
local E=x.DisableCollapsing~=true
z.Collapsed=B
if E and aF.Folds[C]~=nil then
z.Collapsed=aF.Folds[C]end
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
F=F or g(ar(self.Frame,{FontFace=aw,TextSize=12,TextWrapped=true,TextTruncate=aK.None,Size=ag(1,0),AutomaticSize=aA.Y,LayoutOrder=0}),{TextColor3="TextMuted"})
F.Text,F.Visible=self.Description or"",self.Description~=nil end)end
z:Mount(function()
local G,H=s(nil,"Groupbox_"..A,w)
local I,J,K=r(H,ap(A),x.IconName or x.Icon)
local L
if E then
J.Size-=b(22,0)
local M
L,M=b5(I,3,"TextMuted")
M.Position=d(1,-7,.5,0)end
local M=c("Frame",{Name="Content",BackgroundTransparency=1,Size=d(1,0,0,0),AutomaticSize=aA.Y,LayoutOrder=3},H)
a1(M,f.ElementGap)
z:View(G,M)
local N,O=M:FindFirstChildOfClass"UIListLayout",H:FindFirstChildOfClass"UIListLayout"
local P,Q=0,nil
function D(R)
local S=z.Collapsed and 0 or 1
if L then
L(S==1,R)end
K.Visible=S==1
if not Q then
O.Padding=aC()
aR(M,0,9)
Q=bu(au.Move,1,1-S,function(T)
M.Visible=T>0
M.ClipsDescendants=T<1
M.AutomaticSize=T<1 and aA.None or aA.Y
M.Size=d(1,0,0,T<1 and ah(T*P+.5)or 0)end,.002)end
if R then
return Q:Snap(S)end
M.Visible=true
P=N.AbsoluteContentSize.Y/t.Scale.Scale+9
Q:Set(S)end
if z.Collapsed then
M.Visible,K.Visible=false,false end
if L then
L(not z.Collapsed,true)
local R=c("TextButton",{Name="Fold",BackgroundTransparency=1,Position=b(-f.CardPadding,-f.CardPadding),Size=d(1,f.CardPadding*2,1,f.CardPadding+6),ZIndex=4},I)
R.MouseButton1Click:Connect(function()
z:SetCollapsed(not z.Collapsed)
aF.Folds[C]=if z.Collapsed==B then nil else z.Collapsed
bL("Folds",C)
at(z.Collapsed and"ToggleOff"or"ToggleOn")end)end
G.Parent=v()end)
if x.Description then
z:SetDescription(x.Description)end
if x.MaxHeight then
z:SetMaxHeight(x.MaxHeight)end
if x.Visible==false then
z:Hide()end
return z end
function b6(t,u,v,w,x,y)
local z=bg(t,u)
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
M.Position=b(N,0)
M.Size=d(0,I,1,0)
if L.Sign then
local O=L.Label.Text
local P=O==""and-5 or ai(aD(O,12,av.GothamBold)+2,I-24)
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
A=c("Frame",{Name="Segments",Size=d(1,0,0,f.RowHeight),LayoutOrder=1},B)
a9(A,9)
C=c("Frame",{Name="Lens",BackgroundTransparency=1,Position=d(0,0,0,3),Size=d(0,0,1,-6),ZIndex=3},A)
D=bK(C,bn(C,7,3,false,true),{Axis="X",Width=0,MaxStretch=16,StretchPerSpeed=.04,Squash=2,PressX=0,PressY=0})
z:View(H)
z.Track=A
H.Parent=v()
u:Track(A,function(I)
E=I
return G end)
ao.Bind(A,G)end)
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
ad(L.Label,h.Hover,{TextColor3=M})
if L.Sign then
ad(L.Sign,h.Hover,{ImageColor3=M})end end end
if not(I and J)then
C.Visible=I~=nil end
F(not J)end
function z:SetMaxHeight(I)
x.MaxHeight=I
for J,K in ab(z.Tabs)do
K:SetMaxHeight(I)end end
function z:AddTab(I,J,K)
I=ap(I or"")
local L,M=bg(t,u),I:match"%S"and I or ap(#z.Tabs+1)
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
local N=c("Frame",{Name="Tab_"..M,BackgroundTransparency=1,Size=d(1,0,0,0),AutomaticSize=aA.Y,LayoutOrder=3,Visible=z.ActiveTab==L},B)
a1(N,f.ElementGap)
L:View(N,N)
L.Button=c("TextButton",{Name=M,BackgroundTransparency=1,ZIndex=4},A)
if not L.Visible then
L.Button.Visible=false end
local function O()
return z.ActiveTab==L and aa.TextPrimary or aa.TextMuted end
L.Label=g(ar(L.Button,{Text=I,TextSize=12,TextXAlignment=aq.Center,Position=b(4,0),Size=d(1,-8,1,0),ZIndex=5}),{TextColor3=O})
L.Sign=J and aH(L.Button,J,nil,14,5)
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
function az:AddTabbox(t)
local u=b6(self.W,self.Host,function()
return self.Frame end,self:NextOrder(),al(t)=="table"and t or{},true)
u.Within=self
self:Hold(u)
return u end
local function t(u,v,w)
local x=bg(u.W,u.Host)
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
aj(e.DependencyBoxes,x)
u:Hold(x)
x:Update()
return x end
function az:AddDependencyBox()
local u=self:NextOrder()
return t(self,function()
local v=c("Frame",{Name="DependencyBox",BackgroundTransparency=1,Size=d(1,0,0,0),AutomaticSize=aA.Y,LayoutOrder=u},self.Frame)
a1(v,f.ElementGap)
return v,v end)end
function az:AddDependencyGroupbox()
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
function az:AddLabel(...)
local v,w=u("DoesWrap",...)
local x=self:Control({Type="Label",Text=v.Text or"",DoesWrap=v.DoesWrap==true},w,v,e.Labels)
local y,z=self:NextOrder(),v.Size or 13
local A
self:Mount(function()
if v.DoesWrap then
A=g(ar(nil,{Name="Label",Text=x.Text,FontFace=aw,TextSize=z,RichText=true,TextWrapped=true,TextTruncate=aK.None,TextYAlignment=Enum.TextYAlignment.Top,Size=d(1,0,0,0),AutomaticSize=aA.Y,LineHeight=1.15,LayoutOrder=y}),{TextColor3="TextSecondary"})
x.Instance=A else
local B=cn(self,y,z)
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
function az:AddStats(v,w)
local x,y=nil,v
if al(v)~="table"then
x,y=v,w end
y=y or{}
local z=self.Host
local A=self:Control({Type="Stats",Text=y.Text,Values={}},x,nil,x and e.Labels)
local B,C,D={},0,{}
local E,F,G=self:NextOrder(),false,0
local H=aG()
local I,J
local function K(L)
local M=D[L]
if M then
return M end
M={Name=g(ar(I,{Name="Name",FontFace=aw,TextSize=13}),{TextColor3="TextSecondary"}),Value=g(ar(I,{Name="Value",TextSize=13,TextXAlignment=aq.Right,TextTruncate=aK.None}),{TextColor3="TextPrimary"})}
D[L]=M
return M end
local function L(M)
if M.Rest then
M.Rest(0,0,1,0,0)end
if M.Bar then
M.Bar(0,0,1,0,0)end end
local function M()
F=false
if not I or not I.Parent or e.Unloaded then
return end
local N,O=0,y.Max or 0
if A.Text then
J=J or g(ar(I,{Name="Title",FontFace=aw,TextSize=12,Size=d(1,0,0,16)}),{TextColor3="TextMuted"})
N=24 end
if J then
H(J,"Text",A.Text or"")
H(J,"Visible",A.Text~=nil)end
for P,Q in ab(B)do
O=ae(O,Q.Amount or 0)end
if y.Sort~=false and not y.Max then
table.sort(B,function(P,Q)
local R,S=P.Amount or-math.huge,Q.Amount or-math.huge
if R==S then
return P.Added<Q.Added end
return R>S end)end
local P=af(ah(G/10),1,a.BAR_CELLS)
for Q,R in ab(B)do
local S=K(Q)
local T,U=R.Shown:match"^([%d%.,%-]+)([^%d<>&]+)$"
local V=aD(R.Shown,13,av.GothamBold)+6
H(S.Name,"Text",R.Name)
H(S.Name,"Position",b(0,N))
H(S.Name,"Size",d(1,-V-8,0,17))
H(S.Value,"RichText",T~=nil)
H(S.Value,"Text",if T then T..'<font transparency="0.35">'..U.."</font>"else R.Shown)
H(S.Value,"Position",d(1,-V,0,N))
H(S.Value,"Size",b(V,17))
local W=R.Amount and y.Bars~=false
if W then
local X=O>0 and R.Amount>0 and af(ah(P*R.Amount/O+.5),1,P)or 0
if y.Max then
S.Rest=S.Rest or a.Bar(I,2,"TextMuted",H)
S.Rest(N+21,P,P,G,.78)end
S.Bar=S.Bar or a.Bar(I,3,bl,H)
S.Bar(N+21,X,P,G,y.Max and 0 or ai(.6,(Q-1)*.2))else
L(S)end
N+=W and 33 or 25 end
for Q,R in ab(D)do
H(R.Name,"Visible",Q<=#B)
H(R.Value,"Visible",Q<=#B)
if Q>#B then
L(R)end end
H(I,"Size",d(1,0,0,ae(0,N-8)))
H(I,"Visible",A.Visible and N>0)end
local function N()
if F or not I then
return end
F=true
z:Shown(M)end
self:Mount(function()
I=c("Frame",{Name="Stats",BackgroundTransparency=1,Size=d(1,0,0,0),LayoutOrder=E},self.Frame)
A.Instance,A.Holder=I,I
z:Track(I,function(O)
G=O
return M end)
ao.Bind(I,N)end,A)
function A:Set(O,P,Q)
O=ap(O)
local R
for S,T in ab(B)do
if T.Name==O then
R=S end end
A.Values[O]=P
if P==nil then
if R then
table.remove(B,R)end
return N()end
local S=al(P)=="number"and P==P and ak(P)<math.huge and P or nil
Q=ap(Q or(S and ah(S*100+.5)/100 ..(y.Suffix or""))or P)
local T=B[R]
if not T then
C+=1
T={Name=O,Added=C}
aj(B,T)elseif T.Amount==S and T.Shown==Q then
return end
T.Amount,T.Shown=S,Q
N()end
function A:Remove(O)
A:Set(O)end
function A:Clear()
B={}
aL(A.Values)
N()end
function A:SetText(O)
A.Text=O
N()end
function A:SetVisible(O)
A.Visible=O
N()end
return A end
function a.Divider(v,w,x)
local y,z=c("Frame",{Name="Divider",BackgroundTransparency=1,Size=d(1,0,0,w and 16 or 10)}),9
for A,B in pairs(x)do
y[A]=B end
y.Parent=v
if w then
z=aD(w,12,av.GothamMedium)/2+9
g(ar(y,{Text=w,FontFace=aw,TextSize=12,TextXAlignment=aq.Center,Size=ag(1,1),ZIndex=3}),{TextColor3="TextMuted"})end
for A=0,1 do
local B=g(c("Frame",{AnchorPoint=ac(A,.5),Position=d(A,0,.5,0),Size=d(.5,-z,0,1),BackgroundTransparency=.55},y),{BackgroundColor3="Rim"})
c("UIGradient",{Rotation=A==0 and 0 or 180,Transparency=aY(0,1,1,.3)},B)end
if w then
return y end
local A=g(c("Frame",{AnchorPoint=ac(.5,.5),Position=ag(.5,.5),Size=b(4,4),BackgroundTransparency=.15},y),{BackgroundColor3="Accent"})
am(A,1)
return y end
function az:AddDivider(v)
local w=al(v)=="table"and v or{Text=v}
local x,y,z=w.MarginTop or w.Margin or 0,w.MarginBottom or w.Margin or 0,self:NextOrder()
local A=self:Control({Type="Divider",Text=w.Text,MarginTop=x,MarginBottom=y},nil,w)
self:Mount(function()
local B=self.Frame
if x+y>0 then
B=c("Frame",{Name="Margins",BackgroundTransparency=1,Size=d(1,0,0,(w.Text and 16 or 10)+x+y),LayoutOrder=z},B)end
local C=a.Divider(B,w.Text,{LayoutOrder=z,Position=x>0 and b(0,x)or nil})
A.Holder=B==self.Frame and C or B
if not A.Visible then
A.Holder.Visible=false end end,A)
return A end
local v=1.6
local w={}
a.Button=w
function w.Color(x)
if a.Painted.Buttons then
return as(1,1,1)end
return x.Risky and not x.Disabled and aa.Danger or aa.LensTint end
function w.Clear(x)
if x.Disabled then
return.95 end
return a.Painted.Buttons and.15 or x.Risky and.82 or.83 end
function w.Rim(x)
return x.Disabled and.9 or x.Risky and.4 or.6 end
function w.Light(x)
return x.Risky and aa.Danger or aa.Accent end
function w.Text(x)
return x.Risky and a.RiskyText()or aa.TextPrimary end
function az:AddButton(...)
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
local F=self:Control({Type=A[1]and"SubButton"or"Button",Text=D.Text or"Button",Func=D.Func or D.Callback,Risky=D.Risky==true,DoubleClick=D.DoubleClick==true,Icon=if D.Icon~=nil then D.Icon else D.IconName},E,D,e.Buttons)
local G=#A+1
local H,I,J,K
local L=F.Icon~=nil
local M,N
function F:_fit()
if not(K and M)then
return j._fit(F)end
local O=M-6-F._taken
local P=aD(H.Text,13,av.GothamBold)+2
local Q=P<=O-22
local R=L or Q
if K.Visible~=R then
K.Visible=R end
if not R then
H.Position,N=b(6,0),nil
return j._fit(F)end
local S=Q and P or ae(0,O-22)
local T=ah(-(F._taken+16+S)/2+.5)
if N==T*10000+S then
return end
N=T*10000+S
K.Position=d(.5,T+8,.5,0)
H.Position,H.Size=d(.5,T+22,0,0),d(0,S,1,0)end
local function O()
if K then
K:Destroy()end
K=aH(F.Holder,F.Icon,not L and F.Text or nil,15,4)
if K then
K.Position=d(0,18,.5,0)
if not M then
M=false
self.Host:Track(F.Holder,function(P)
M=P
return F._fit end)
ao.Bind(H,F._fit)end
g(K,{ImageColor3=function()
return w.Text(F)end,ImageTransparency=function()
return F.Disabled and.55 or 0 end})end
H.Position,N=b(K and 30 or 6,0),nil
F:_fit()end
local function P()
if not z then
z=c("Frame",{Name="Buttons",BackgroundTransparency=1,Size=d(1,0,0,f.RowHeight),LayoutOrder=y},self.Frame)
c("UIListLayout",{FillDirection=Enum.FillDirection.Horizontal,SortOrder=Enum.SortOrder.LayoutOrder,Padding=aC(0,8)},z)end
local Q=g(c("TextButton",{Name="Button",LayoutOrder=G,ClipsDescendants=true,Visible=F.Visible}),{BackgroundColor3=function()
return w.Color(F)end,BackgroundTransparency=function()
return w.Clear(F)end})
ao.Corner(Q,9,"ButtonCorner",9)
g(c("UIGradient",{Transparency=aY(0,0,1,.2)},Q),a8("Buttons",90))
I=a.LitLine(g(ao.Border(Q),{Color=F.Risky and"Danger"or"Rim"}))
H=g(ar(Q,{Text=F.Text,TextSize=13,TextXAlignment=aq.Center,Size=d(1,-12,1,0),Position=b(6,0),ZIndex=4}),{TextColor3=function()
return w.Text(F)end})
local function R()
H.TextTransparency=F.Disabled and.55 or 0
if K then
K.ImageTransparency=H.TextTransparency end
I.Transparency=w.Rim(F)
ad(Q,h.Now,{BackgroundColor3=w.Color(F),BackgroundTransparency=w.Clear(F)})end
R()
F._paint=R
local S
local function T(U)
if not S and U then
S=a.Grain(Q,3,Q.AbsoluteSize.X/x.Scale.Scale-8,25,328,a.ENDS,{ImageColor3=function()
return w.Light(F)end})
if not S then
return end
S.AnchorPoint,S.Position,S.Size=ac(.5,.5),ag(.5,.5),d(1,-8,0,25)
S.ImageTransparency=1 end
if S then
ad(S,U and h.Hover or h.Leave,{ImageTransparency=U and a.Faint(.1)or 1})end end
local U,V=false,false
local function W(X)
if X==V or(X and a.Painted.Buttons)then
return end
V=X
ad(Q,h.Hover,{BackgroundColor3=X and w.Light(F)or w.Color(F)})
ad(Q,h.Hover,{BackgroundTransparency=X and 0 or w.Clear(F)-(U and.1 or 0)})
ad(H,h.Hover,{TextColor3=X and aO()or w.Text(F)})
if K then
ad(K,h.Hover,{ImageColor3=X and aO()or w.Text(F)})end
if S then
S.ImageColor3=X and aO()or w.Light(F)end end
local X,Y
local function Z(_)
if not Y then
if _==0 then
return end
local a2=c("UIScale",{},Q)
Y=bu(au.Quick,.6,0,function(bo)
a2.Scale=1-bo*.045 end,.004)end
Y:Set(_)
if _==1 then
Y.velocity+=20 end end
local function _()
J=nil
H.Text=F.Text
F:_fit()
ad(H,h.Hover,{TextColor3=w.Text(F)})
ad(X,h.Exit,{Size=d(0,0,0,2)})end
Q.MouseEnter:Connect(function()
if not F.Disabled then
U=true
ad(Q,h.Hover,{BackgroundTransparency=w.Clear(F)-.1})
ad(I,h.Hover,{Transparency=.15,Color=w.Light(F)})
T(true)
at"Hover"end
F:_tip(Q)end)
Q.MouseLeave:Connect(function()
U=false
W(false)
ad(Q,h.Leave,{BackgroundTransparency=w.Clear(F)})
ad(I,h.Leave,{Transparency=w.Rim(F),Color=F.Risky and aa.Danger or aa.Rim})
T(false)
Z(0)
x:HideTooltip(Q)end)
Q.MouseButton1Down:Connect(function()
if F.Disabled then
return end
Z(1)
W(true)end)
Q.MouseButton1Up:Connect(function()
Z(0)
W(false)end)
Q.MouseButton1Click:Connect(function()
if F.Disabled then
return end
cM(Q,3)
at(F.Risky and"Close"or"Press")
if F.DoubleClick and not D.Confirm and not J then
local a2={}
J=a2
H.Text="Click again to confirm"
F:_fit()
ad(H,h.Hover,{TextColor3=aa.Warning})
X=X or g(c("Frame",{Name="Fuse",AnchorPoint=ac(.5,1),Position=d(.5,0,1,0),ZIndex=4},Q),{BackgroundColor3="Warning"})
X.Size=d(1,0,0,2)
ad(X,TweenInfo.new(v,Enum.EasingStyle.Linear),{Size=d(0,0,0,2)})
ax(v,function()
if J==a2 then
_()end end)
return end
if J then
_()end
if D.Confirm then
return x:Ask({Title=F.Text,Text=D.Confirm,Buttons={"Cancel",{Text=F.Text,Risky=F.Risky,Primary=true,Func=F.Func}}},Q)end
e:SafeCallback(F.Func)end)
F.Holder,F._field,F._words,F._inset,F._taken=Q,Q,H,4,6
if F.Icon~=false then
O()end
Q.Parent=z
B()end
function F:SetText(Q)
F.Text=Q
if H and not J then
H.Text=Q
if L then
F:_fit()else
O()end end end
function F:SetIcon(Q)
F.Icon,L=Q,true
if H then
O()end end
function F:SetVisible(Q)
j.SetVisible(F,Q)
if H then
B()end end
function F:AddButton(...)
F.SubButton=C(u("Func",...))
return F.SubButton end
function F._gone()
aI(A,F)
if F.Type=="Button"then
for Q,R in ab(table.clone(A))do
R:Destroy()end end
if z and A[1]then
B()elseif z then
z:Destroy()end end
aj(A,F)
self:Mount(P,F)
return F end
return C(u("Func",...))end end
by.Settings=function(i,j,k)
local l=i.W
local m=(l.Level or 1)+1
local n=setmetatable({Level=m,OpenPopup=function(n,o,p,q,r)
l:OpenPopup(o,p,q,r or m)end,ClosePopup=function(n,o)
l:ClosePopup(o or m)end},{__index=l,__newindex=l})
local o=bN(n)
local p=bg(n,o)
p.Type,p.Parent,p.Within,p.Width="Settings",j,i,k.Width
local q,r,s,t,u
local function v(w)
s.Parent,s.Visible,s.Position,s.Size=n.Overlay,w,b(-4000,0),b(ai(p.Width or 250,n.Holder.Size.X.Offset-16),40)end
function o.Attach()
v(not o.Scope.hidden)end
local function w()
return math.ceil(t.AbsoluteContentSize.Y/n.Scale.Scale)+24 end
i:Mount(function()
q=g(c("TextButton",{Name="Gear",BackgroundTransparency=.84,TextSize=12,Size=b(24,24),LayoutOrder=700,ZIndex=5},j:_strip()),{BackgroundColor3="LensTint",TextColor3="TextSecondary",FontFace=bb.Bold.FontFace})
am(q,7)
b3(q,"Rim",.55)
r=aH(q,"settings",nil,15,5)
if r then
r.Position=ag(.5,.5)
g(r,{ImageColor3="TextSecondary"})else
q.Text="..."end
q.MouseEnter:Connect(function()
if not j.Disabled then
ad(q,h.Hover,{BackgroundTransparency=.7})end end)
q.MouseLeave:Connect(function()
ad(q,h.Leave,{BackgroundTransparency=.84})end)
q.MouseButton1Click:Connect(function()
p:Toggle()end)
p.Gear=q
p:Update()end,p)
o:Mount(function()
s=c("ScrollingFrame",{Name="Content",BackgroundTransparency=1,CanvasSize=d(),ScrollBarThickness=2,ScrollingDirection=aX.Y,ZIndex=2},n.Overlay)
g(s,{ScrollBarImageColor3="Accent"})
aR(s,12,12,12)
t=a1(s,f.ElementGap)
p.Frame,p.Holder,p.Container=s,s,s
t:GetPropertyChangedSignal"AbsoluteContentSize":Connect(function()
if not u then
return end
s.CanvasSize=b(0,w())
u.Fit(w())end)end)
function p:Open()
i.Host:Build()
if u or not(q and q.Parent)or j.Disabled or not j.Visible then
return end
o.Scope.hidden=false
o:Build()
v(true)
b0(o.Scope)
o:CatchUp()
local x,y=s.Size.X.Offset,ai(w(),n.Holder.Size.Y.Offset-40)
s.CanvasSize=b(0,w())
local z=c("Frame",{Name="SettingsCard",Size=b(x,0),ClipsDescendants=true})
bx(z,12,30)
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
aI(j.Addons,p)
o:Drop()
if q then
q:Destroy()end
if s then
s:Destroy()end end
aj(j.Addons,p)
j.Settings=p
return p end
do
local function i()
local j,k,l=nil,0,false
return{already=function(m,n)
local o=os.clock()
if m==j and(l or not n)then
return true end
j,l=m,n and o-k>.5
if not n then
k=o end
return false end,forget=function()
j=nil end}end
local j,k,l=44,24,18
local m=14
local n,o=8,5
local function p(q,r)
local s=g(c("Frame",{Name="Switch",Size=b(j,k),LayoutOrder=1000,ZIndex=3}),{BackgroundColor3="Field",BackgroundTransparency=cg})
ao.Corner(s,n,"SwitchCorner",n)
local t=g(c("UIStroke",{},s),{Color=bG})
local u=bW(s,l,nil,6)
ao.Corner(u,o,"SwitchCorner",n)
local v,w,x
local y=a.Lit(r,cs)
local function z()
v=ch(s,4,y,"Toggles")
w=v:FindFirstChildOfClass"UIGradient"
ao.Corner(v,n,"SwitchCorner",n)
v.Size=ag(1,1)
v.BackgroundTransparency=1
x=cj(v,5,cy,.1)
x.from=64
x.Label.Size=b(20,20)
x:Fit(26)
x:Draw()end
local A,B,C=r.Value and 1 or 0,0,0
local D=aG()
local E=0
local function F()
local G=ai(9,ak(B)*1.5)+C*5
local H=m+(l-m)*A
local I=H-2*A+G
local J=H-ai(3,G*.3)
local K=k/2
local L=K+(j-k)*A+(.5-af(A,0,1))*C*5
D(u,"Position",b(L,k/2))
D(u,"Size",b(I,J+C*2))
D(u,"BackgroundTransparency",1-(1-E)*(1-(.12+.43*af(A,0,1))*af(C,0,1)))end
local G=bu(au.Move,au.Drop,A,function(G,H)
A,B=G,H
F()end,.002)
local H
local function I()
local J,K=r.Value,aa.Knob
if not J then
K=cL()elseif not a.Current.paint.Knobs and aa.Knob.G<=.5 then
K=as(1,1,1)end
return K,r.Disabled and(J and.3 or.5)or 0 end
g(u,{BackgroundColor3=function()
return(I())end})
local function J()
return r.Value and(r.Disabled and.6 or 0)or 1 end
local K,L={},i()
local M=false
function K.render(N)
local O=r.Value
if L.already(O,N)then
if O and not N then
x:Wake(1.2)end
return end
if O and not v then
z()end
if v then
x:Show(O and not r.Disabled,N)
x:Hover(O and M and not r.Disabled)end
local P
P,E=I()
t.Transparency=O and.55 or.78
if N then
G:Snap(O and 1 or 0)
if v then
v.BackgroundTransparency=J()end
u.BackgroundColor3=P else
G:Set(O and 1 or 0)
if v then
ad(v,h.Hover,{BackgroundTransparency=J()})end
ad(u,h.Hover,{BackgroundColor3=P})
F()
if O then
x:Wake(1.2)end end end
function K.dim()
L.forget()
K.render(true)
if not v then
return end
w.Color=y()
ad(v,h.Now,{BackgroundTransparency=J()})end
function K.press(N)
if not H then
if N==0 then
return end
H=bu(au.Quick,au.Give,0,function(O)
if O==C then
return end
C=O
F()end,.002)end
H:Set(N)end
function K.hold(N,O,P)
local Q=(N.Position.X-s.AbsolutePosition.X)/O
local R,S,T,U=N.Position,nil,j-k,nil
K.press(1)
aV(N,function(V)
local W=V-R
if Q<-8 or Q>j+8 then
return end
if not S then
if ak(W.X)<5 or ak(W.Y)>ak(W.X)then
return end
S,K.sliding=A-W.X/O/T,true
U=N.UserInputType==aJ.Touch and s:FindFirstAncestorWhichIsA"ScrollingFrame"
if U then
U.ScrollingEnabled=false end
L.forget()end
G:Snap(af(S+W.X/O/T,0,1))end,function(V,W)
K.press(0)
if not S then
return end
K.sliding=false
if U then
U.ScrollingEnabled=true end
local X=V.X/O/T
G.velocity=af(X,-8,8)
if W then
P(r.Value)else
P(if ak(X)>12 then X>0 else A>.5)end end)end
function K.hover(N)
M=N
if v then
x:Hover(N and r.Value)end end
q.SetControl(s,j)
return K end
local function q(r,s)
local t=c("Frame",{Name="Checkbox",Size=b(20,20),LayoutOrder=1000,ZIndex=3})
a9(t,7,true)
local u=a.Lit(s,cs)
local v=ch(t,4,u,"Toggles")
v.AnchorPoint,v.Position=ac(.5,.5),ag(.5,.5)
ao.Corner(v,7,"ButtonCorner",9)
local w=v:FindFirstChildOfClass"UIGradient"
local function x()
return s.Value and(s.Disabled and.6 or 0)or 1 end
local function y()
return ag(s.Value and 1 or.6,s.Value and 1 or.6)end
local z=cA(t,5)
local A,B={},i()
function A.render(C)
local D=s.Value
if B.already(D,C)then
return end
if C then
v.BackgroundTransparency,v.Size=x(),y()else
ad(v,h.Hover,{BackgroundTransparency=x()})
ad(v,D and h.Enter or h.Exit,{Size=y()})end
z(D,C)end
function A.dim()
w.Color=u()
B.forget()
A.render(true)
ad(v,h.Now,{BackgroundTransparency=x()})end
r.SetControl(t,20)
return A end
function az:AddToggle(r,s)
s=s or{}
local t,u=self.W,self.Host
local v=self:Control({Type="Toggle",Value=s.Default==true,Text=s.Text or ap(r),Risky=s.Risky==true},r,s,e.Toggles)
local w=s.Checkbox==true or e.ForceCheckbox
local x=self:NextOrder()
local y,z
local A
local function B()
if v.Risky then
return a.RiskyText()end
return v.Value and aa.TextPrimary or aa.TextSecondary end
local function C()
y.Label.TextTransparency=v.Disabled and.5 or 0
z.dim()end
self:Mount(function()
y=cn(self,x)
y.Label.Text=v.Text
g(y.Label,{TextColor3=B})
z=if w then q(y,v)else p(y,v)
local D=g(c("TextButton",{Name="Hitbox",AnchorPoint=ac(.5,.5),Position=ag(.5,.5),Size=d(1,8,1,6),BackgroundTransparency=1,ZIndex=1},y.Row),{BackgroundColor3="LensTint"})
local E
D.MouseEnter:Connect(function()
if not v.Disabled then
E=E or am(D,11)
ad(D,h.Hover,{BackgroundTransparency=.94})
if z.hover then
z.hover(true)end
at"Hover"end
v:_tip(D)end)
D.MouseLeave:Connect(function()
ad(D,h.Leave,{BackgroundTransparency=1})
if z.press then
z.press(0)
z.hover(false)end
t:HideTooltip(D)end)
local F=0
if z.hold then
D.InputBegan:Connect(function(G)
if v.Disabled or not aP(G)then
return end
z.hold(G,t.Scale.Scale,function(H)
F=os.clock()
if H==v.Value or v.Disabled then
return z.render(false)end
task.spawn(v.SetValue,v,H)
at(H and"ToggleOn"or"ToggleOff")end)end)end
D.MouseButton1Click:Connect(function()
if v.Disabled or z.sliding or os.clock()-F<.05 then
return end
local G=not v.Value
task.spawn(v.SetValue,v,G)
at(G and"ToggleOn"or"ToggleOff")end)
C()
if not v.Visible then
y.Row.Visible=false end
v.Container,v.TextLabel,v._strip=y.Row,y.Label,y.Strip
y.Row.Parent,v.Holder=self.Frame,y.Row
function v._paint()
y.Label.TextColor3=B()
C()end end,v)
function v:SetValue(D)
v.Value=D==true
if y then
local E,F=u:Seen(),B()
z.render(not E)
if not E then
y.Label.TextColor3=F elseif F~=A or y.Label.TextColor3~=F then
ad(y.Label,h.Hover,{TextColor3=F})end
A=F end
for E,F in ab(v.Addons)do
if F.SyncToggleState then
F.Toggled=v.Value end end
bz(v)end
function v:SetText(D)
v.Text=D
if y then
y.Label.Text=D end end
return v end
function az:AddCheckbox(r,s)
return self:AddToggle(r,aZ(s or{},{Checkbox=true}))end end
local b7
do
local function i()
return ao.Get("SliderHeight",20)end
local function j()
return ah(i()/2)end
function b7(k)
k.CornerRadius=aC(0,ah(i()*.35+.5))end
local function k(l)
l.CornerRadius=aC(0,ah(i()*.2+.5))end
local function l(m,n,o,p,q)
local r,s=m.W,m.Host
local t=n.Compact
local u=c("Frame",{Name="Slider",BackgroundTransparency=1,LayoutOrder=p})
local v,w=i(),j()
local x,y,z=0,0,0
local function A()
z=ae(aD(q(n.Min),12,av.GothamBold),aD(q(n.Max),12,av.GothamBold))+14
if not t then
return end
x=ae(62,aD(n.Text,13,av.GothamMedium)+10)
y=ae(46,z)end
A()
local B=g(ar(u,{Name="Label",Text=n.Text,FontFace=aw,TextSize=13,Size=t and d(0,x,1,0)or d(1,-z,0,18),ZIndex=2}),{TextColor3="TextSecondary"})
local C=g(ar(u,{Name="Value",TextSize=12,FontFace=br,TextTruncate=aK.None,TextXAlignment=aq.Right,AnchorPoint=ac(1,t and.5 or 0),Position=t and d(1,0,.5,0)or d(1,0,0,0),ZIndex=2}),{TextColor3="TextPrimary"})
local D=g(c("Frame",{Name="Tube",AnchorPoint=ac(0,t and.5 or 1),Position=t and d(0,x,.5,0)or d(0,0,1,0),Size=d(1,-x-y,0,v),ZIndex=2},u),{BackgroundColor3="Field",BackgroundTransparency=cg})
ao.Bind(c("UICorner",{},D),b7)
g(c("UIStroke",{Transparency=.78},D),{Color=bG})
local E=a.Lit(n,cI)
local F=ch(D,3,E,"Sliders")
ao.Bind(c("UICorner",{},F),b7)
local G=cj(F,4,cz,.1)
local H=bW(D,v-4,nil,6)
ao.Bind(c("UICorner",{},H),k)
local I,J
local K=aG()
local L={}
local function M()
local N=n.Max-n.Min
local O=n.Rounding==0 and N>=2 and N<=12 and ah(N-1)or 0
for P=1,ae(O,#L)do
local Q=L[P]
if not Q then
Q={Frame=c("Frame",{AnchorPoint=ac(.5,.5),Size=b(2,6),ZIndex=5},D)}
am(Q.Frame,1)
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
O=aD(Q,12,av.GothamBold)+4
local R,S=Q:match"^([%d%.,%-]+)([^%d<>&]+)$"
K(C,"RichText",R~=nil)
C.Text=if R then R..'<font transparency="0.35">'..S.."</font>"else Q
K(C,"Size",b(O,18))
if I then
I.Text=Q
K(I,"Size",b(O+12,20))end end
local function Q(R)
if not I then
if not R then
return end
I=g(ar(D,{Name="Bubble",Text=N,TextSize=11,TextTruncate=aK.None,TextXAlignment=aq.Center,AnchorPoint=ac(.5,1),Size=b(O+12,20),BackgroundTransparency=0,ZIndex=8}),{BackgroundColor3="Accent",TextColor3=aO})
am(I,6)
J=c("UIScale",{Scale=0},I)end
ad(J,R and h.Enter or h.Exit,{Scale=R and 1 or 0})end
local R=c("TextButton",{Name="Hitbox",BackgroundTransparency=1,Position=b(0,-4),Size=d(1,0,1,8),ZIndex=10},D)
local S=aG()
local T,U=false,false
local V,W
local X,Y=0,0
local Z=0
local _,a2=0,0
local bo,bA=0,0
local bP,cp=0,0
local cD=0
local function cE()
local cO=w+4
local cP=ah(cO*(1-X)+.5)
K(F,"Size",d(X,cP,1,0))
G:Fit(X*cD+cP,v)
local cQ=ai(4,ak(Y)/160)
local cR=(X>.5 and 1 or-1)*bP-math.sign(Y)*cQ/2
K(H,"Position",d(X,cP-cO/2+cR,.5,0))
K(H,"BackgroundTransparency",1-(n.Disabled and.7 or 1)*(1-ah(af(bo*1.7-.7,0,1)*10+.5)*.045))
K(H,"Size",b(w+bo*3+cQ-bP*2,v-4+bo*2-cQ*.3+bP))
if I then
K(I,"Position",d(X,cP-cO/2,0,-5))end
for cS,cT in ab(L)do
local cU=cT.Pct<=X+.001
cT.Lit=cU
S(cT.Frame,"BackgroundColor3",cU and aa.Knob or aa.Glyph)
S(cT.Frame,"BackgroundTransparency",cU and 1 or.6)end end
s:Track(D,function(cO)
cD=cO
return cE end)
local cO
if t then
s:Track(u,function(cP)
cO=function()
local cQ=ah(af(cP-y-52,0,x))
K(B,"Size",d(0,ae(0,cQ-8),1,0))
K(D,"Position",d(0,cQ,.5,0))
D.Size=d(1,-cQ-y,0,v)end
return cO end,true)end
local function cP()
A()
if cO then
cO()elseif not t then
K(B,"Size",d(1,-z,0,18))end end
local cQ=v
local cR=aB.Room*a4()
ao.Bind(u,function()
v,w=i(),j()
u.Size=d(1,0,0,t and ae(f.RowHeight,v)or 22+v)
if cR~=aB.Room*a4()then
cR=aB.Room*a4()
cP()
local cS=N
if cS then
N=nil
P(cS)end end
if v==cQ then
return end
cQ=v
D.Size=d(1,D.Size.X.Offset,0,v)
M()
cE()end)
local function cS(cT)
if n.Max==n.Min then
return 0 end
return af((cT-n.Min)/(n.Max-n.Min),0,1)end
X=cS(n.Value)
local function cT(cU)
if not W then
return cU end
local cV=cU*W
local cW=ah(cV+.5)
local cX=(cV-cW)*2
return(cW+math.sign(cX)*ak(cX)^2.2/2)/W end
local cU={Whole=true}
function cU:Step(cV)
local cW=ae(1,cD-w-4)
local cX,cY=cS(n.Value),0
if V then
cX=cT(af(V,0,1))
Z+=((cX-X+_)*cW/cV-Z)*(1-math.exp(-cV/.04))
_,a2=an.Solve(_,a2,0,au.Grip,1,cV)
X,Y=cX+_,Z+a2*cW
cY=ai(1,ae(-V,V-1,0)*cW/40)else
local cZ
X,cZ=an.Solve(X,Y/cW,cX,au.Move,au.Give,cV)
Y=cZ*cW
if X<0 or X>1 then
X,cp,Y=af(X,0,1),cp+ai(8,ak(Y)/40),0 end end
local cZ=U and 1 or T and.4 or 0
bo,bA=an.Solve(bo,bA,cZ,U and au.Quick or au.Move,au.Give,cV)
bP,cp=an.Solve(bP,cp,cY,au.Quick,au.Give,cV)
if ak(X-cX)*cW>.15 or ak(Y)>3 or ak(a2)*cW>3 or ak(bo-cZ)+ak(bP-cY)>.02 or ak(bA)+ak(cp)>.4 then
return true end
X,Y,_,a2,bo,bA,bP,cp=cX,0,0,0,cZ,0,cY,0
return false end
function cU:Render()
G.drive=U and 3+ai(15,ak(Y)/40)or nil
cE()end
local cV=0
local function cW(cX)
local cY,cZ=D.AbsolutePosition.X,D.AbsoluteSize.X
if cZ<=0 then
return end
local c_=(w+4)/2*r.Scale.Scale
local c0=V
V=(cX-cV-cY-c_)/ae(1,cZ-c_*2)
if c0 and(V>=1 and c0<1 or V<=0 and c0>0)then
cp+=ai(8,ak(Y)/40)
at"End"end
task.spawn(n.SetValue,n,n.Min+(n.Max-n.Min)*af(V,0,1))
an.Wake(cU)end
local function cX(cY,cZ)
local c_=ah((n.Max-n.Min)*10^n.Rounding+.5)
W=c_>=1 and cD/c_>=10 and c_ or nil
local c0=X
V,Z=X,0
cV=cY-D.AbsolutePosition.X-((w+4)/2+X*(cD-w-4))*r.Scale.Scale
if not cZ then
cV=0
cW(cY)end
_,a2=c0-cT(af(V,0,1)),cZ and 0 or Y/ae(1,cD-w-4)end
local function cY(cZ)
U=cZ
at(cZ and"Press"or"ToggleOff")
G:Hold(cZ)
Q(cZ)
an.Wake(cU)end
R.MouseEnter:Connect(function()
if not n.Disabled then
T=true
G:Hover(true)
at"Hover"
an.Wake(cU)end
n:_tip(R)end)
R.MouseLeave:Connect(function()
T=false
G:Hover(false)
an.Wake(cU)
r:HideTooltip(R)end)
R.InputBegan:Connect(function(cZ)
if not aP(cZ)or n.Disabled or U then
return end
local c_=cZ.UserInputType==aJ.Touch
local c0,c1=cZ.Position,nil
local c2=D.AbsolutePosition.X+((w+4)/2+X*(cD-w-4))*r.Scale.Scale
local c3=ak(c0.X-c2)<=(w/2+(c_ and 14 or 3))*r.Scale.Scale
local function c4(c5)
c1=c_ and R:FindFirstAncestorWhichIsA"ScrollingFrame"
if c1 then
c1.ScrollingEnabled=false end
cY(true)
cX(c5,c3)end
if c3 or not c_ then
c4(c0.X)end
local c5=false
aV(cZ,function(c6)
if n.Disabled then
return end
if not U and not c5 then
local c7,c8=ak(c6.X-c0.X),ak(c6.Y-c0.Y)
if ae(c7,c8)<8 then
return end
c5=c8>c7
if not c5 then
c4(c6.X)end end
if U then
cW(c6.X)end end,function(c6,c7)
if not U then
if c5 or c7 or n.Disabled then
return end
c4(c0.X)end
if c1 then
c1.ScrollingEnabled=true end
V,_,a2=nil,0,0
Y=af(c6.X/r.Scale.Scale*.3,-160,160)
cY(false)end)end)
local cZ
local c_=c("TextButton",{Name="Type",BackgroundTransparency=1,AnchorPoint=ac(1,1),Position=d(1,4,1,0),Size=d(1,12,1,3),ZIndex=11},C)
c_.MouseButton1Click:Connect(function()
if n.Disabled or cZ or o.AllowRightClickInput==false then
return end
cZ=c("TextBox",{Name="Number",BackgroundTransparency=1,TextXAlignment=aq.Right,TextSize=12*a4(),FontFace=aB.Bold,TextColor3=bl(),Text=string.format("%."..n.Rounding.."f",n.Value),ClearTextOnFocus=false,AnchorPoint=C.AnchorPoint,Position=C.Position,Size=b(ae(t and y-10 or 64,O),18),ZIndex=12},u)
c("Frame",{BackgroundColor3=bl(),AnchorPoint=ac(1,1),Position=ag(1,1),Size=b(ae(28,O),1),ZIndex=12},cZ)
C.Visible=false
cZ.FocusLost:Connect(function()
local c0=cZ.Text
local c1,c2=c0:match"^(%D*%d+),(%d+)%D*$"
if c2 and(#c2~=3 or c1:match"^%D*0$")then
c0=c0:gsub(",",".")end
local c3=not n.Disabled and(tonumber(c0)or tonumber((c0:gsub("[^%d%.%-]",""))))
cZ:Destroy()
cZ,C.Visible=nil,true
if c3 then
task.spawn(n.SetValue,n,c3)end end)
cZ:CaptureFocus()
cZ.CursorPosition,cZ.SelectionStart=#cZ.Text+1,1 end)
local c0={Holder=u,Label=B,Refit=cP}
function c0.range()
cP()
M()
cE()end
function c0.show(c1)
P(q(n.Value))
if V then
return end
if c1 then
if X~=cS(n.Value)then
an.Wake(cU)end else
X,Y=cS(n.Value),0
cE()end end
function c0.changed(c1)
if c1 then
G:Wake(1.2)end
if U then
at("Tick",.9+.25*cS(n.Value))end end
function c0.disable(c1)
B.TextTransparency=c1 and.5 or 0
C.TextTransparency=c1 and.5 or 0
F:FindFirstChildOfClass"UIGradient".Color=E()
F.BackgroundTransparency=c1 and.6 or 0
G:Show(not c1,true)
cE()end
return c0 end
function az:AddSlider(m,n)
n=n or{}
local o=self.Host
local p=self:Control({Type="Slider",Min=n.Min or 0,Max=n.Max or 100,Rounding=n.Rounding or 0,Suffix=n.Suffix or"",Prefix=n.Prefix or"",Text=n.Text or ap(m),Compact=n.Compact==true,HideMax=n.HideMax},m,n,e.Options)
local q=self:NextOrder()
local r
local function s(t)
local u=n.FormatDisplayValue and n.FormatDisplayValue(p,t)
if u~=nil then
return ap(u)end
local v=p.Rounding>0 and string.format("%."..p.Rounding.."f",t)or ap(ah(t+.5))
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
bz(p,u)end end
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
p.Prefix=ap(u or"")
if r then
r.show(false)
r.Refit()end end
function p:SetSuffix(u)
p.Suffix=ap(u or"")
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
function az:AddDropdown(n,o)
o=o or{}
local p=self.W
local q=self:Control({Type="Dropdown",Values=o.Values or{},Multi=o.Multi==true,AllowNull=o.AllowNull==true,SpecialType=o.SpecialType,Text=o.Text,DragSelect=o.DragSelect==true,ValueImages=o.ValueImages or{},FormatValue=o.FormatValue,FormatListValue=o.FormatListValue,FormatDisplayValue=o.FormatDisplayValue,DefaultValues=o.Values},n,o,e.Options)
local r,s=self:NextOrder(),o.Text~=nil
local function t()
local u,v={},q.FormatListValue or q.FormatValue
local function w(x,y,z,A)
z=ap(if v then v(y)else z)
local B=if v then z:gsub("<.->","")else z
aj(u,{Key=x,Raw=y,Label=z,Plain=B,Image=q.ValueImages[x]or q.ValueImages[y]or A or nil})end
if q.SpecialType=="Player"then
for x,y in ab(a6:GetPlayers())do
if y~=a6.LocalPlayer or o.ExcludeLocalPlayer==false then
w(y.Name,y,y.DisplayName,o.EnablePlayerImages and"rbxthumb://type=AvatarHeadShot&id="..y.UserId.."&w=48&h=48")end end elseif q.SpecialType=="Team"then
for x,y in ab(aQ"Teams":GetTeams())do
w(y.Name,y,y.Name)end elseif#q.Values>0 then
for x,y in ab(q.Values)do
if al(y)=="table"and y.DropdownDivider then
aj(u,{Divider=true,Title=y.Title and ap(y.Title),Plain=""})else
w(y,y,y)end end else
local x={}
for y in pairs(q.Values)do
aj(x,y)end
table.sort(x,function(y,z)
return ap(y)<ap(z)end)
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
aj(x,w and ap(w(if q.Multi then A.Raw else ap(A.Raw)))or A.Label)
y=y or A.Image end end
return x,y end
local x=q.Value
if x==nil or not table.find(q.Values,x)then
return{}end
return{ap(x)}end
local function w(x,y,z)
local A=aH(x,y,nil,18,4)
if not A then
return nil end
A.Position=d(0,z,.5,0)
if A.ImageRectSize.X>0 then
A.ImageColor3=aa.TextSecondary else
am(A,5)end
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
B.Position=b(H and 36 or 12,0)
q:_fit()end
if#K==0 then
I(o.Placeholder or"Select...",aa.TextMuted)else
local M=table.concat(K,", ")
if#K>1 and aD(M,13,av.GothamMedium)>F+B.Size.X.Offset-4 then
M=#K.." picked"end
I(M,aa.TextPrimary)end end
local K
local function L()
J()
if K then
K()end
bz(q)end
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
T=ae(T,ai(320,aD(V.Plain,13,av.GothamMedium)*1.05+62+S))end end
local U,V,W=p:ToLocal(z.AbsolutePosition),z.AbsoluteSize/p.Scale.Scale,p.Holder.Size
local X=U.X+V.X
local Y=U.X+T>W.X.Offset-f.PagePadding
if Y and X-T<f.PagePadding then
T=x.AbsoluteSize.X/p.Scale.Scale end
T=ah(T+.5)
local Z=q.Multi and#O>1 and j or 0
local _=12+Q+Z
local a2=(ae(W.Y.Offset-U.Y-V.Y,U.Y)-15-_)//i
if a2<l then
a2=(W.Y.Offset-16-_)//i end
a2=af(a2,1,o.MaxVisibleDropdownItems or k)
local function bo(bA)
return _+af(bA,1,a2)*i end
local bA=bo(#O)
local bP=c("Frame",{Name="DropdownDrawer",Size=b(T,0),ClipsDescendants=true,ZIndex=1},nil)
bx(bP,12,40)
p:PlacePopup(bP,z,6,bA)
if Y then
bP.Position=b(X-T,bP.Position.Y.Offset)end
local cp
local cD
if P then
local cE=aH(bP,"search",nil,15,3)
if cE then
cE.Position=b(21,22)
g(cE,{ImageColor3="TextMuted"})end
g(c("Frame",{Position=b(10,Q+1),Size=d(1,-20,0,1),BackgroundTransparency=.82,ZIndex=3},bP),{BackgroundColor3="Rim"})
cD=g(c("TextBox",{BackgroundTransparency=1,Position=b(36,4),Size=d(1,-46,0,Q-2),Text="",PlaceholderText="Search",FontFace=aw,TextSize=13,TextXAlignment=aq.Left,ClearTextOnFocus=false,ZIndex=3},bP),{TextColor3="TextPrimary",PlaceholderColor3="TextMuted",FontFace=bb.Medium.FontFace})
ba(cD)end
local cE=c("ScrollingFrame",{BackgroundTransparency=1,Position=b(0,6+Q),Size=d(1,0,1,-_),CanvasSize=d(),ScrollBarThickness=2,ScrollingDirection=aX.Y,ZIndex=2},bP)
g(cE,{ScrollBarImageColor3="Accent"})
local cO=c("Frame",{BackgroundTransparency=1,Position=b(6,0),Size=d(1,-12,0,i),Visible=false,ZIndex=2},cE)
local cP=g(c("Frame",{AnchorPoint=ac(.5,.5),Position=ag(.5,.5),Size=ag(1,1),BackgroundTransparency=.92,ZIndex=2},cO),{BackgroundColor3="LensTint"})
am(cP,8)
local cQ=bK(cO,cP,bB.ListLens)
local cR=cr{{cP,"BackgroundTransparency"}}
cR(0)
local cS
local cT=bA-_
local cU,cV,cW,cX={},{},{},{}
K=function()
for cY,cZ in pairs(cX)do
cZ()end end
local cY=q.Multi and q.DragSelect and not e.IsMobile
local function cZ(c_,c0)
local c1=q.Value
local function c2(c3)
if not M then
return end
local c4=af((c3.Y-cE.AbsolutePosition.Y+cE.CanvasPosition.Y)//(i*p.Scale.Scale)+1,1,#cV)
q.Value=table.clone(c1)
for c5=ai(c_,c4),ae(c_,c4)do
local c6=cV[c5].Key
if c6~=nil and not q.DisabledValues[c6]then
q.Value[c6]=not c1[c6]or nil end end
J()
if K then
K()end end
c2(c0.Position)
aV(c0,c2,L)end
local function c_(c0)
local c1=cV[c0]
local c2=(c0-1)*i
if c1.Divider then
return aj(cU,(a.Divider(cE,c1.Title,{Position=b(12,c2),Size=d(1,-24,0,i),ZIndex=3})))end
local c3=c("TextButton",{Name=c1.Label,BackgroundTransparency=1,Position=b(6,c2),Size=d(1,-12,0,i),ZIndex=3},cE)
aj(cU,c3)
local c4=q.DisabledValues[c1.Key]
local c5=c1.Image and w(c3,c1.Image,19)
if c5 and c4 then
c5.ImageTransparency=.55 end
local c6=ar(c3,{Text=c1.Label,FontFace=aw,TextSize=13,RichText=c1.Label~=c1.Plain or nil,Position=b(10+S,0),Size=d(0,T-52-S,1,0),TextColor3=u(c1.Key)and aa.TextPrimary or aa.TextSecondary,TextTransparency=c4 and.55 or 0,ZIndex=4})
local c7,c8
local function c9()
c7=bn(c3,8,2)
c7.Size,c7.BackgroundTransparency=d(1,0,1,-2),1
c8=bJ(c3,4,20,20,6)
c8.Position=d(0,T-30,.5,0)
local da=aH(c8,"check",nil,14,5)
if da then
da.Position,da.ImageColor3=ag(.5,.5),aO()end end
local da
local function db(dc)
local dd=u(c1.Key)
if dd==da then
return end
da=dd
local de=dd and aa.TextPrimary or aa.TextSecondary
if dd and not c7 then
c9()end
if c7 then
c8.Visible=dd
local df=dd and cv()or 1
if dc then
c7.BackgroundTransparency=df else
ad(c7,h.Hover,{BackgroundTransparency=df})end end
if dc then
c6.TextColor3=de else
ad(c6,h.Hover,{TextColor3=de})end end
db(true)
cX[c0]=db
c3.MouseEnter:Connect(function()
cQ:SetTarget(c2)
if not cO.Visible then
cQ:Snap()end
cO.Visible=true
if not cS then
cR(1,h.Hover)end
cS=c0
if not u(c1.Key)then
ad(c6,h.Hover,{TextColor3=aa.TextPrimary})end end)
c3.MouseLeave:Connect(function()
task.defer(function()
if cS~=c0 or not c3.Parent then
return end
cS=nil
cR(0,h.Leave)end)
if not u(c1.Key)then
ad(c6,h.Leave,{TextColor3=aa.TextSecondary})end end)
if cY then
return c3.InputBegan:Connect(function(dc)
if not c4 and dc.UserInputType==aJ.MouseButton1 then
cZ(c0,dc)end end)end
c3.MouseButton1Click:Connect(function()
if c4 then
return end
if q.Multi then
q.Value[c1.Key]=(not q.Value[c1.Key])or nil
task.spawn(L)else
if q.Value==c1.Key and q.AllowNull then
q.Value=nil else
q.Value=c1.Key end
task.spawn(L)
if M then
p:ClosePopup()end end end)end
local function c0()
local c1=ae(0,#cV*i-cT)
local c2=af(cE.CanvasPosition.Y/p.Scale.Scale,0,c1)
local c3=ae(1,ah(c2/i)-1)
local c4=ai(#cV,math.ceil((c2+cT)/i)+2)
for c5=c3,c4 do
if not cW[c5]then
cW[c5]=true
c_(c5)end end end
local c1
local function c2(c3)
for c4,c5 in ab(cU)do
c5:Destroy()end
aL(cU)
aL(cV)
aL(cW)
aL(cX)
local c4=c3 and c3~=""and a.Lower(c3)or nil
local c5
for c6,c7 in ab(O)do
if c4 and c7.Divider then
c5=c7 elseif not c4 or a.Lower(c7.Plain):find(c4,1,true)then
if c5 then
aj(cV,c5)end
c5=nil
aj(cV,c7)end end
cE.CanvasSize=b(0,#cV*i)
c0()
if#cV==0 and not c1 then
c1=g(ar(cE,{FontFace=aw,TextSize=13,TextXAlignment=aq.Center,Size=d(1,0,0,i),ZIndex=4}),{TextColor3="TextMuted"})end
if c1 then
c1.Visible,c1.Text=#cV==0,c4 and"Nothing found"or"Nothing here yet"end
if cp then
cp.Fit(bo(#cV))end end
cE:GetPropertyChangedSignal"CanvasPosition":Connect(c0)
c2(nil)
if cD then
cD:GetPropertyChangedSignal"Text":Connect(function()
cO.Visible,cS=false,nil
cR(0)
c2(cD.Text)end)end
if Z>0 then
local function c3(c4,c5,c6)
local c7=g(c("TextButton",{Name=c4,Text=c4,BackgroundTransparency=.88,TextSize=12,AnchorPoint=ac(c5,1),Position=d(c5,6-12*c5,1,-6),Size=d(.5,-9,0,Z-8),ZIndex=4},bP),{TextColor3="TextPrimary",BackgroundColor3="LensTint",FontFace=bb.Bold.FontFace})
am(c7,8)
b3(c7,"Rim",.6)
c7.MouseEnter:Connect(function()
ad(c7,h.Hover,{BackgroundTransparency=.78})end)
c7.MouseLeave:Connect(function()
ad(c7,h.Leave,{BackgroundTransparency=.88})end)
ba(c7)
c7.MouseButton1Click:Connect(c6)end
local function c4(c5)
local c6=false
for c7,c8 in ab(cV)do
if not c8.Divider and u(c8.Key)~=c5 and not q.DisabledValues[c8.Key]then
q.Value[c8.Key],c6=c5 or nil,true end end
if c6 then
task.spawn(L)end end
c3("Pick all",0,function()
c4(true)end)
c3("Clear",1,function()
c4(false)end)end
ad(A,h.Hover,{Transparency=.35})
C(true)
cp=h.Pour(p,bP,z,T,bA)
p:OpenPopup(cp.Shell,function()
M,K=false,nil
ad(A,h.Leave,{Transparency=q.Disabled and.9 or.78})
C(false)
cp.Close()end)end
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
q:SetDisabledValues(aZ(q.DisabledValues,O(P)))end
function q:SetValueImages(P)
q.ValueImages=P or{}
if M then
p:ClosePopup()end
J()end
function q:AddValueImages(P)
q:SetValueImages(aZ(q.ValueImages,P))end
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
for R,S in ab{a6.PlayerAdded,a6.ChildRemoved}do
Q[R]=e:GiveSignal(S:Connect(J))end end
function q._shut()
if M then
p:ClosePopup()end end
function q._gone()
for R,S in ab(Q)do
S:Disconnect()
aI(e.Signals,S)end end
local R=self
self:Mount(function()
x=c("Frame",{Name="Dropdown",BackgroundTransparency=1,Size=d(1,0,0,s and f.RowHeight+22 or f.RowHeight),LayoutOrder=r,Visible=q.Visible})
if s then
y=g(ar(x,{Text=q.Text,FontFace=aw,TextSize=13,Size=d(1,0,0,18)}),{TextColor3="TextSecondary"})end
z=c("TextButton",{Name="Field",AnchorPoint=ac(0,1),Position=d(0,0,1,0),Size=d(1,0,0,f.RowHeight),ZIndex=2},x)
A=a9(z,9)
B=ar(z,{FontFace=aw,TextSize=13,Position=b(12,0),Size=d(1,-40,1,0),ZIndex=3})
local S
C,S=b5(z,3)
q._field,q._words,q._inset,q._taken=z,B,28,28
z.MouseButton1Click:Connect(function()
if M then
p:ClosePopup()else
N()end end)
z.MouseEnter:Connect(function()
if not M and not q.Disabled then
ad(A,h.Hover,{Transparency=.6})end
q:_tip(z)end)
z.MouseLeave:Connect(function()
if not M and not q.Disabled then
ad(A,h.Leave,{Transparency=.78})end
p:HideTooltip(z)end)
local function T()
local U,V=0,o.Placeholder or"Select..."
for W,X in ab(t())do
if#X.Plain>U then
U,V=#X.Plain,X.Plain end end
if q.Multi then
V="10 picked"end
return aD(V,13,av.GothamMedium)*1.06+6-B.Size.X.Offset end
if s then
local U=cm(R,x,y,z,T)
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
g(B,{TextColor3=function()
return B.Text==(o.Placeholder or"Select...")and aa.TextMuted or aa.TextPrimary end})
local U=cu(z,A,q,B,y)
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
function az:AddInput(i,j)
j=j or{}
local k=self:Control({Type="Input",Value=ap(j.Default or""),Numeric=j.Numeric==true,Finished=j.Finished==true or j.VerifyValue~=nil,MaxLength=j.MaxLength,Text=j.Text,Placeholder=j.Placeholder or"",ClearTextOnFocus=j.ClearTextOnFocus==true,ClearTextOnBlur=j.ClearTextOnBlur==true,AllowEmpty=j.AllowEmpty~=false,EmptyReset=j.EmptyReset or"---",VerifyValue=j.VerifyValue},i,j,e.Options)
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
bz(k,A)end
self:Mount(function()
q=c("Frame",{Name="Input",BackgroundTransparency=1,Size=d(1,0,0,m and f.RowHeight+22 or f.RowHeight),LayoutOrder=l,Visible=k.Visible})
if m then
r=g(ar(q,{Text=k.Text,FontFace=aw,TextSize=13,Size=d(1,0,0,18)}),{TextColor3="TextSecondary"})end
t=c("Frame",{Name="Field",AnchorPoint=ac(0,1),Position=d(0,0,1,0),Size=d(1,0,0,f.RowHeight),ClipsDescendants=true,ZIndex=2},q)
local A=a9(t,9)
u=g(c("TextBox",{BackgroundTransparency=1,Position=b(12,0),Size=d(1,-24,1,0),Text=p,PlaceholderText=k.Placeholder,TextSize=13,FontFace=aw,TextXAlignment=aq.Left,TextTruncate=aK.AtEnd,ClearTextOnFocus=k.ClearTextOnFocus,ZIndex=3},t),{TextColor3="TextPrimary",PlaceholderColor3="TextMuted",FontFace=bb.Medium.FontFace})
ba(u)
if k.MaxLength then
s=g(ar(t,{TextSize=11,FontFace=aw,TextXAlignment=aq.Right,AnchorPoint=ac(1,0),Position=d(1,-12,0,0),ZIndex=3}),{TextColor3="TextMuted"})end
local B=cu(t,A,k,u,r)
function x()
u.TextEditable=not k.Disabled
B()end
k._paint,k._field,k._words,k._inset,k._taken=x,t,u,s and 16 or 5,12
local C
local function D()
C=C or bu(au.Quick,.35,0,function(E)
t.Position=d(t.AnchorPoint.X,ah(E+.5),1,0)end,.4)
C.velocity=-200
an.Wake(C)end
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
ad(A,h.Hover,{Transparency=.1,Color=aa.Accent})end)
u.FocusLost:Connect(function(E)
ad(A,h.Leave,{Transparency=.78,Color=bG()})
if not k.Finished or u.Text==k.Value then
return end
if E then
task.spawn(k.SetValue,k,u.Text)elseif k.ClearTextOnBlur then
u.Text=k.Value end end)
bO(t,function()
return k:_says()end,self.W)
y()
if k.Disabled then
x()end
local E=0
local F=m and cm(self,q,r,t,function()
local F=k.MaxLength and aD(("n"):rep(ai(k.MaxLength,60)),13,av.GothamMedium)or 0
return ae(110,F+E+28,aD(k.Placeholder,13,av.GothamMedium)+E+28)end)
function v()
if s then
local G=aD(("0"):rep(#ap(k.MaxLength)*2).."/",11,av.GothamMedium)+8
k._inset,k._taken,E=k._inset+G-E,k._taken+G-E,G
s.Size=d(0,E,1,0)
if k._line then
k._line.Position=d(1,-k._inset,.5,0)end
k:_fit()end
if F then
F()end end
ao.Bind(q,v)
q.Parent,k.Holder=self.Frame,q end,k)
function k:SetValue(A)
A=o(n(ap(A or"")))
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
local k={[aJ.MouseButton1]="MB1",[aJ.MouseButton2]="MB2",[aJ.MouseButton3]="MB3"}
local function l(m)
if m.UserInputType==aJ.Keyboard then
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
local y=c("Frame",{BackgroundTransparency=1,Size=d(1,-4,0,p.Row),ZIndex=3},v)
local z=c("Frame",{Name="Cap",AnchorPoint=ac(0,.5),Position=d(0,0,.5,0),ZIndex=3},y)
am(z,6)
local A=c("UIStroke",{},z)
local B=ar(z,{TextSize=12,TextXAlignment=aq.Center,TextTruncate=aK.None,Size=ag(1,1),ZIndex=4})
local C=ar(y,{FontFace=aw,TextSize=13,ZIndex=3})
local D=ar(y,{FontFace=aw,TextSize=12,TextXAlignment=aq.Right,TextTruncate=aK.None,AnchorPoint=ac(1,0),Position=ag(1,0),Size=d(0,50,1,0),ZIndex=3})
local E={Row=y,Cap=z,Rim=A,Key=B,Label=C,Mode=D,Paint=aG()}
local F={}
function E.Glide(G,H,I)
local J=F[G]or{}
if J[H]==I then
return end
if J[H]==nil then
G[H]=I else
ad(G,h.Hover,{[H]=I})end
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
y[E]=o(E.Modifiers,cb(E.Value))
B=ae(B,aD(y[E],12,av.GothamBold)+14)
C=ae(C,aD(E.Text,13,av.GothamMedium)*1.06)end end
for D,E in ab(i)do
if y[E]then
z+=1
local F=E:GetState()
if F then
A+=1 end
local G=u(x,E)
local H,I=G.Paint,G.Glide
H(G.Row,"Position",b(2,(z-1)*p.Row))
H(G.Cap,"Size",b(B,24))
I(G.Cap,"BackgroundColor3",F and aa.Accent or aa.LensTint)
I(G.Cap,"BackgroundTransparency",F and 0 or.88)
H(G.Rim,"Color",aa.Rim)
I(G.Rim,"Transparency",F and.4 or.7)
H(G.Key,"Text",y[E])
I(G.Key,"TextColor3",F and aO()or aa.TextSecondary)
H(G.Label,"Position",b(B+10,0))
H(G.Label,"Size",d(1,-B-62,1,0))
H(G.Label,"Text",E.Text)
I(G.Label,"TextColor3",F and aa.TextPrimary or aa.TextSecondary)
H(G.Mode,"Text",if F then"On"elseif E.Mode=="Toggle"then"Off"else E.Mode)
I(G.Mode,"TextColor3",F and bl()or aa.TextMuted)end end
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
local x=aG()
local y=1
local z=c("Frame",{Name="Keybinds",BackgroundTransparency=1,Position=d(0,0,.4,0),Size=b(p.Width,p.Head),Visible=false,ZIndex=150},w)
local A=c("UIScale",{},z)
local B=c("TextButton",{Name="Body",BackgroundColor3=as(1,1,1)},z)
am(B,p.Radius)
g(c("UIGradient",{Rotation=90},B),{Color=b2})
g(c("UIStroke",{ApplyStrokeMode=a3.Border},B),{Color="Rim",Transparency=bw})
bd(B,p.Radius,2)
local C=bv(B,21,"ShadowTransparency",0)
C.Parent=z
local D={bV(z,2),bV(z,2)}
local E=aH(z,"keyboard",nil,17,3)
if E then
E.Position=b(p.Pad+8,20)
g(E,{ImageColor3="TextMuted"})end
g(ar(z,{Text="Keybinds",TextSize=14,Position=b(E and 39 or p.Pad,10),Size=d(1,-110,0,20),ZIndex=3}),{TextColor3="TextPrimary"})
local F=g(ar(z,{FontFace=aw,TextSize=12,Text="",TextXAlignment=aq.Right,AnchorPoint=ac(1,0),Position=d(1,-p.Pad,0,10),Size=b(60,20),ZIndex=3}),{TextColor3="TextMuted"})
local G=c("ScrollingFrame",{Name="Rows",BackgroundTransparency=1,Active=false,ScrollingEnabled=false,ScrollingDirection=aX.Y,ScrollBarThickness=0,CanvasSize=d(),Position=b(p.Pad-2,p.Head),Size=d(1,-p.Pad*2+4,1,-p.Head-p.Foot),ZIndex=3},z)
local H,I=Vector2.zero,ac(p.Width,p.Head)
local J={x=0,y=0,vx=0,vy=0,toX=0,toY=0,Whole=true,join=p.Join,side=a0}
local K={0,0,0,0}
local L
local function M()
H=w.AbsoluteSize
local N=J.side
J.toX,J.toY=af(J.toX,0,ae(0,H.X-I.X)),af(J.toY,0,ae(0,H.Y-I.Y))
local O=(p.Join+4)*y
if N==a0 or N==be then
J.toX=N==a0 and 0 or H.X-I.X
J.toY=af(J.toY,O,ae(O,H.Y-I.Y-O))elseif N then
J.toY=N==bm and 0 or H.Y-I.Y
J.toX=af(J.toX,O,ae(O,H.X-I.X-O))end end
function J:Step(N)
local O=ak(self.toX-self.x)+ak(self.toY-self.y)>.3 or ak(self.vx)+ak(self.vy)>6
local P=self.held and au.Grip or au.Glide
if O then
self.x,self.vx=an.Solve(self.x,self.vx,self.toX,P,1,N)
self.y,self.vy=an.Solve(self.y,self.vy,self.toY,P,1,N)else
self.x,self.y,self.vx,self.vy=self.toX,self.toY,0,0 end
local Q=self.side and p.Join or 0
if ak(Q-self.join)>.3 then
self.join+=(Q-self.join)*(1-math.exp(-22*N))
O=true else
self.join=Q end
return O end
function J:Render()
local N,O,P=ah(self.x+.5),ah(self.y+.5),self.side
L=b(N,O)
x(z,"Position",L)
local Q=(K[P]or 0)/y
N,O=N/y,O/y
local R,S=H.X/y-N,H.Y/y-O
local T,U=I.X/y,I.Y/y
local V=p.Radius+1+Q
local W=P==a0 and N+V or 0
local X=P==bm and O+V or 0
local Y=P==be and R-T+V or 0
local Z=P==bH and S-U+V or 0
x(B,"Position",b(-W,-X))
x(B,"Size",d(1,W+Y,1,X+Z))
x(C,"Position",d(.5,(Y-W)/2,.5,(Z-X)/2))
x(C,"Size",d(1,W+Y+42,1,X+Z+42))
local _=ah(self.join+.5)
if P then
for a2,bo in ab(D)do
bo.Place(x,P,a2==2,_,P==a0 and-N-Q or 0,P==bm and-O-Q or 0,P==be and R+Q or T,P==bH and S+Q or U,U)end else
for a2,bo in ab(D)do
x(bo.Clip,"Visible",false)end end end
local function N()
M()
local O,P=w.AbsolutePosition,bc()
local Q=O.Y+bp:GetGuiInset().Y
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
x(G,"CanvasSize",b(0,P))
x(G,"ScrollingEnabled",S)
x(G,"Active",S)
local T,U=I,ac(O,Q)*y
if U==T then
return end
I=U
x(z,"Size",b(O,Q))
if J.side==be then
J.toX-=U.X-T.X elseif J.side==bH then
J.toY-=U.Y-T.Y end
N()end}
local function O(P,Q,R)
local S={Q,H.X-P-I.X,H.Y-Q-I.Y,P}
local T=a0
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
x=aG()
N()end)
w:GetPropertyChangedSignal"AbsoluteSize":Connect(function()
if not z.Visible then
return end
local P=H
if J.side==a0 or J.side==be then
J.toY*=w.AbsoluteSize.Y/ae(1,P.Y)end
v()
N()end)
B.InputBegan:Connect(function(P)
if not aP(P)then
return end
local Q,R,S=P.Position,J.x,J.y
local T=false
J.toX,J.toY,J.vx,J.vy=R,S,0,0
aV(P,function(U)
local V=U-Q
if not T and ac(V.X,V.Y).Magnitude<f.TapSlop then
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
an.Wake(J)end,function(U)
J.held=false
if not T then
return end
local V=J.side
J.vx,J.vy=V~=a0 and V~=be and U.X or 0,V~=bm and V~=bH and U.Y or 0
local W=1/math.sqrt(au.Glide)
J.toX,J.toY=J.toX+J.vx*W,J.toY+J.vy*W
J.side=V or O(J.toX,J.toY,22)
if J.side~=V then
J.join=0 end
M()
an.Wake(J)end)end)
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
by.KeyPicker=function(w,x,y,z)
z=z or{}
local A,B=w.W,w.Host
local C,D=x.Type=="Toggle",x.Type:find"Button"~=nil
local E=D or z.Mode=="Press"
local F=z.Default
if al(F)=="EnumItem"then
F=F.Name end
local G=w:Control({Type="KeyPicker",Value=F or"None",Mode=E and"Press"or z.Mode or"Toggle",Modes=E and{"Press"}or z.Modes or{"Always","Toggle","Hold"},Text=z.Text or x.Text or ap(y),NoUI=z.NoUI==true,MenuVisible=not z.NoUI,SyncToggleState=z.SyncToggleState==true and not E,Blacklisted=z.Blacklisted or{},BlacklistedModifiers=z.BlacklistedModifiers or{},Whitelisted=z.Whitelisted or{},WhitelistedModifiers=z.WhitelistedModifiers or{},ChangedCallback=z.ChangedCallback,Clicked=z.Clicked,Toggled=z.SyncToggleState==true and C and x.Value},y,z,e.Options,x)
local H,I
local J,K
local L,M=false,false
local N={}
local O=aG()
local function P()
return L and o(N,"...")or o(G.Modifiers,cb(G.Value))end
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
local T=not L and G.Value~="None"and G.Mode~="Toggle"and G.Mode~="Press"and" "..ap(G.Mode):lower()or""
O(H,"Text",(S:gsub("[<>&]",{["<"]="&lt;",[">"]="&gt;",["&"]="&amp;"}))..(T~=""and'<font transparency="0.4">'..T.."</font>"or""))
O(H,"Size",b(ae(32,aD(S..T,11,av.GothamBold)+16),24))
I.Color,I.Transparency=L and aa.Accent or aa.Rim,L and.05 or.55
if J then
K()end end
local function S()
if not H or not B:Seen()then
return end
ad(H,h.Press,{BackgroundTransparency=.5})
ax(.1,function()
ad(H,h.Enter,{BackgroundTransparency=.84})end)end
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
local a2=c("Frame",{Name="KeyCard",Size=b(Z,0),ClipsDescendants=true})
bx(a2,12,30)
local function bo(bA,bP,cp,cD)
return g(ar(a2,{FontFace=not cD and aw or nil,TextSize=bP,TextXAlignment=cD or aq.Center,Position=b(12,bA),Size=d(1,-24,0,16),ZIndex=3}),{TextColor3=cp})end
local function bA(bP,cp,cD,cE,cO)
local cP=c(cp,{Name=bP,Position=b(12,cD),Size=d(1,-24,0,cE),ZIndex=2},a2)
return cP,a9(cP,cO)end
bo(11,13,"TextPrimary",aq.Left).Text=G.Text
local bP,cp=bA("Well","TextButton",40,56,10)
bP.Text,bP.AutoButtonColor="",false
local cD=a.Grain(bP,3,198,45,328,a.ENDS,{ImageColor3="Accent"})
if cD then
cD.AnchorPoint,cD.Position=ac(.5,.5),ag(.5,.5)end
local cE=g(ar(bP,{Name="Key",TextSize=16,TextXAlignment=aq.Center,AnchorPoint=ac(.5,.5),Position=ag(.5,.5),ZIndex=4}),{BackgroundColor3="Accent"})
am(cE,9)
bP.MouseButton1Click:Connect(function()
if J then
T(not L)end end)
local cO=bo(102,11,"TextMuted")
local cP,cQ=nil,{}
if Y then
local cR=bA("Modes","Frame",130,32,9)
cP=bn(cR,7,3,false,true)
cP.AnchorPoint,cP.Size=Vector2.zero,d(1/#X,-6,1,-6)
for cS,cT in ab(X)do
local cU=g(c("TextButton",{Text=ap(cT),BackgroundTransparency=1,TextSize=12,TextTruncate=aK.AtEnd,Position=ag((cS-1)/#X,0),Size=ag(1/#X,1),ZIndex=4},cR),bb.Bold)
ba(cU)
cQ[cT]=cU
cU.MouseButton1Click:Connect(function()
G._mode(cT)end)end end
local cR=bo(Y and 168 or 122,11,"TextMuted")
J=a2
function K()
local cS=L and#N==0 and"Press a key"or P()
O(cE,"Text",cS)
cE.TextColor3=L and aa.TextPrimary or aO()
cE.BackgroundTransparency=L and 1 or 0
O(cE,"Size",b(af(aD(cS,16,av.GothamBold)+22,38,Z-40),36))
cp.Color,cp.Transparency=L and aa.Accent or bG(),L and.1 or.78
if cD then
cD.ImageTransparency=L and a.Faint(.1)or.75 end
cO.Text=if not L then(e.IsMobile and"Tap"or"Click").." the key to change it"elseif e.IsMobile then"Needs a keyboard"else"Esc cancels, Backspace clears it"
local cT=table.find(X,G.Mode)
if cP then
local cU=d(((cT or 1)-1)/#X,3,0,3)
if cP.Visible and cP.Parent.AbsoluteSize.Y>0 and cT then
ad(cP,h.Move,{Position=cU})else
cP.Position=cU end
cP.Visible=cT~=nil end
for cU,cV in pairs(cQ)do
cV.TextColor3=cU==G.Mode and aa.TextPrimary or aa.TextMuted end
cR.Text=U[G.Mode]or cP and""or ap(G.Mode)end
T(W)
A:PlacePopup(a2,H,8,_,true)
local cS=h.Pour(A,a2,H,Z,_)
A:OpenPopup(cS.Shell,function()
J=nil
T(false)
cS.Close()end)end
local function W()
H=g(c("TextButton",{Name="Keycap",RichText=true,BackgroundTransparency=.84,TextSize=11,Visible=not(e.IsMobile and(C or D)),LayoutOrder=500,ZIndex=4},x:_strip()),{BackgroundColor3="LensTint",TextColor3="TextPrimary",FontFace=bb.Bold.FontFace})
ba(H)
am(H,7)
I=b3(H,"Rim",.55)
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
local function Y(Z)
if G.Mode=="Press"and(z.WaitForCallback and X>0 or D and x.Disabled)then
return end
G.Toggled=Z
S()
if G.SyncToggleState and C and x.Value~=Z then
x:SetValue(Z)end
X+=1
co(function()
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
local _,a2,bo=Z,nil,nil
if al(Z)=="table"then
_,a2,bo=Z[1],Z[2],Z[3]end
if al(_)=="EnumItem"then
_=_.Name end
G.Value=ap(_ or"None")
Q(bo or G.Modifiers)
G._mode(a2)
G:RunChanged()end
function G:RunChanged()
local Z={}
for _,a2 in ab(G.Modifiers)do
Z[_]=Enum.KeyCode[m[a2]]end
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
if not aN:IsKeyDown(Enum.KeyCode[m[_]])then
return false end end
return true end
local function Z(_,a2,bo)
return(#a2==0 or table.find(a2,_)~=nil)and not table.find(bo,_)end
local function _(a2)
local bo=N
T(false)
G:SetValue{a2,G.Mode,bo}end
function G._began(a2,bo)
if L then
if a2=="MB1"then
local bA,bP,cp=bo.Position,J.AbsolutePosition,J.AbsoluteSize
if bA.X<bP.X or bA.Y<bP.Y or bA.X>bP.X+cp.X or bA.Y>bP.Y+cp.Y then
A:ClosePopup()end elseif a2=="Escape"then
A:ClosePopup()elseif a2=="Backspace"then
N={}
_"None"else
local bA=n(a2)
if bA and not table.find(N,bA)and Z(bA,G.WhitelistedModifiers,G.BlacklistedModifiers)then
aj(N,bA)
R()elseif not bA and Z(a2,G.Whitelisted,G.Blacklisted)then
_(a2)end end
return end
if A.Listening or aN:GetFocusedTextBox()or not G._held()or G.SyncToggleState and C and x.Disabled then
return end
if G.Mode=="Toggle"then
Y(not G:GetState())elseif G.Mode=="Hold"then
M=true
Y(true)elseif G.Mode=="Press"then
Y(true)end end
function G._ended(a2)
local bo=a2 and n(a2)
if L and bo and bo==N[#N]then
table.remove(N)
if Z(a2,G.Whitelisted,G.Blacklisted)then
return _(a2)end
R()elseif L and not a2 then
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
e:GiveSignal(aN.InputBegan:Connect(function(a2)
local bo=l(a2)
if not bo then
return end
for bA,bP in ab(table.clone(i))do
if bP.Value==bo or bP._listening()then
task.spawn(bP._began,bo,a2)end end end))
e:GiveSignal(aN.InputEnded:Connect(function(a2)
local bo=l(a2)
if not bo then
return end
for bA,bP in ab(table.clone(i))do
if bP.Value==bo or bP._listening()or table.find(bP.Modifiers,n(bo)or"")then
task.spawn(bP._ended,bo)end end end))
e:GiveSignal(aN.WindowFocusReleased:Connect(function()
for a2,bo in ab(table.clone(i))do
task.spawn(bo._ended)end end))end
function G._shut()
if J then
A:ClosePopup()end end
function G._gone()
G._ended()
aI(i,G)
e:UpdateKeybindFrame()end
w:Mount(W,G)
if G.SyncToggleState then
x._synced=true end
aj(i,G)
e:UpdateKeybindFrame()
return G end end
local cp
do
local i=232
local j=i-24
local k=143
local l=16
local m=13
function cp()
local n={}
for o=0,6 do
aj(n,bh(o/6,Color3.fromHSV(o/6,1,1)))end
return aS(n)end
local function n(o)
local p=bW(o,14,4,6)
p.Size,p.Position=b(8,14),ag(0,.5)
return p end
local function o(p,q,r,s,t)
local u=c("UIScale",{Scale=1},q)
cc(p,function(v,w)
ad(u,h.Enter,{Scale=1.2})
return r()end,s,function()
ad(u,h.Leave,{Scale=1})end,t)end
by.ColorPicker=function(p,q,r,s)
s=s or{}
local t=p.W
local u=p:Control({Type="ColorPicker",Value=s.Default or as(1,1,1),Transparency=s.Transparency or 0,Title=s.Title or q.Text or ap(r)},r,s,e.Options,q)
local v=s.Transparency~=nil
function u:SetHSVFromRGB(w)
self.Hue,self.Sat,self.Vib=w:ToHSV()end
u:SetHSVFromRGB(u.Value)
local w,x,y
p:Mount(function()
w=c("TextButton",{Name="ColorOrb",BackgroundTransparency=1,Size=b(22,e.IsMobile and 28 or 22),LayoutOrder=600,ZIndex=4},q:_strip())
x=c("Frame",{AnchorPoint=ac(.5,.5),Position=ag(.5,.5),Size=b(20,20),BackgroundColor3=u.Value,ZIndex=4},w)
am(x,6)
g(c("UIStroke",{Thickness=1.5,Transparency=.35},x),{Color="Rim"})
c("UIGradient",{Rotation=90,Color=aS(as(1,1,1),Color3.fromRGB(214,214,222))},x)
local z=c("UIScale",{Scale=1},x)
w.MouseEnter:Connect(function()
ad(z,h.Enter,{Scale=1.12})end)
w.MouseLeave:Connect(function()
ad(z,h.Leave,{Scale=1})end)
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
z.AlphaGradient.Color=aS(u.Value)end
if not z.Hex:IsFocused()then
z.Hex.Text="#"..u.Value:ToHex():upper()end end
function u:Display()
u.Value=Color3.fromHSV(u.Hue,u.Sat,u.Vib)
A()end
function u:Update()
u:Display()
bz(u)end
function y()
p.Host:Build()
if not(w and w.Parent)then
return end
t:ClosePopup()
local B=12+18+8+k+12+l+(v and l+8 or 0)+12+30+12
local C=c("Frame",{Name="ColorPanel",Size=b(i,0),ClipsDescendants=true},nil)
bx(C,12,30)
t:PlacePopup(C,w,8,B)
g(ar(C,{Text=u.Title,TextSize=13,Position=b(12,10),Size=d(1,-42,0,18),ZIndex=2}),{TextColor3="TextPrimary"})
cN(C,t)
local D=38
local E=c("Frame",{Position=b(12,D),Size=b(j,k),ZIndex=2},C)
am(E,8)
local F=c("Frame",{Size=ag(1,1),BackgroundColor3=as(1,1,1),ZIndex=3},E)
am(F,8)
c("UIGradient",{Transparency=NumberSequence.new(0,1)},F)
local G=c("Frame",{Size=ag(1,1),BackgroundColor3=as(0,0,0),ZIndex=4},E)
am(G,8)
c("UIGradient",{Rotation=90,Transparency=NumberSequence.new(1,0)},G)
a.Cells(E,16,11,5,8)
local H=bW(E,m*2,9,6)
am(c("Frame",{Name="Color",Position=b(3,3),Size=d(1,-6,1,-6),ZIndex=6},H),6)
D+=k+12
local I=c("Frame",{Position=b(12,D),Size=b(j,l),BackgroundColor3=as(1,1,1),ZIndex=2},C)
am(I,7)
c("UIGradient",{Color=cp()},I)
a.Cells(I,26,2,3,7)
local J=n(I)
D+=l+8
local K,L
if v then
local M=c("Frame",{Position=b(12,D),Size=b(j,l),ZIndex=2},C)
a9(M,7)
local N=c("Frame",{Size=ag(1,1),BackgroundColor3=as(1,1,1),ZIndex=3},M)
am(N,7)
L=c("UIGradient",{Color=aS(u.Value),Transparency=NumberSequence.new(0,1)},N)
a.Cells(N,26,2,4,7)
K=n(M)
o(M,K,function()
return u.Transparency end,function(O)
u.Transparency=O
task.spawn(u.Update,u)end,7)
D+=l+8 end
D+=4
local M=c("Frame",{Position=b(12,D),Size=b(30,30),BackgroundColor3=u.Value,ZIndex=2},C)
am(M,8)
g(c("UIStroke",{Transparency=.4},M),{Color="Rim"})
local N=c("Frame",{Position=b(50,D),Size=b(j-38,30),ZIndex=2},C)
a9(N,8)
local O=g(c("TextBox",{BackgroundTransparency=1,Position=b(10,0),Size=d(1,-20,1,0),FontFace=b_,TextSize=13,TextXAlignment=aq.Left,ClearTextOnFocus=false,ZIndex=3},N),{TextColor3="TextPrimary"})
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
local a2,bP,bo,bA
do
local i=a5*bf+26
local j=4
local k=1.2
local l={success={"check","Accent","Success"},warning={"triangle-alert","Warning","Warning"},error={"circle-x","Danger","Error"},info={"info","Accent"}}
bo,bA={},{}
local function m()
if a2 and a2.Parent then
return a2 end
local n=e.ScreenGui
if not n then
if bP and bP.Parent then
n=bP else
n=c("ScreenGui",{Name="FishyUINotifications",ResetOnSpawn=false,IgnoreGuiInset=true,DisplayOrder=1001},nil)
bU(n)
bP=n end end
a2=c("Frame",{Name="Notifications",BackgroundTransparency=1,ZIndex=300},n)
c("UIListLayout",{Padding=aC(0,8),SortOrder=Enum.SortOrder.LayoutOrder},a2)
c("UIScale",{},a2)
return a2 end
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
q.AnchorPoint,q.Size=ac(1,0),d(0,i,1/r,-8)
q.Position=b(t.X+s.Holder.AbsoluteSize.X-f.HeaderReserve*s.Scale.Scale-4,t.Y+5*r)
q.UIListLayout.VerticalAlignment=Enum.VerticalAlignment.Top
return.5,true end
local t=ap(e.NotifySide):lower()
local u=if e.IsMobile then.5 elseif t:find"left"then 0 else 1
local v=not e.IsMobile and not t:find"top"
local w=e.Window and e.Window._W
local x=r*if v and w and w.PillBeside(u==0 and a0 or be,330)then 60 else 16
q.AnchorPoint=ac(u,v and 1 or 0)
q.Size=d(0,i,1/r,v and-32 or-(bp:GetGuiInset().Y/r+20))
q.Position=d(u,x*(1-2*u),v and 1 or 0,v and-16*r or bp:GetGuiInset().Y+4*r)
q.UIListLayout.VerticalAlignment=v and Enum.VerticalAlignment.Bottom or Enum.VerticalAlignment.Top
return u end
local function q()
local r
for s,t in ab(bo)do
if not t._steps then
r=r or t
if t._lifetime<=60 then
r=t
break end end end
if r and r._hurry then
r._hurry()end end
local function r()
while bA[1]do
local s=0
for t,u in ab(bo)do
if not u._steps then
s+=1 end end
if s>0 and#bo>=o()then
return q()end
table.remove(bA,1)()end end
local s=0
local function t(u,v)
local w=u
local x=m()
local y,z=p(x)
local A=y==.5 and b(0,-160)or b((y*2-1)*(i+40),0)
local B=l[ap(u.Type):lower()]
local C=if B and B[2]~="Accent"then aa[B[2]]else bl()
if u.IconColor then
C=e.Scheme[u.IconColor]or u.IconColor end
s+=1
local D=c("Frame",{Name="Toast",BackgroundTransparency=1,Size=d(1,0,0,0),LayoutOrder=s},x)
local E=c("TextButton",{Size=d(1,0,0,0),AutomaticSize=aA.Y,Position=A,BackgroundColor3=as(1,1,1),ZIndex=2},D)
am(E,14)
c("UIGradient",{Rotation=90,Color=b2()},E)
a.LitLine(c("UIStroke",{ApplyStrokeMode=a3.Border,Color=aa.Rim,Transparency=bw()},E))
bd(E,14,3)
local F=aH(E,u.BigIcon or u.Icon,nil,19,5)or aH(E,B and B[1],not B and ap((u.Title or"")~=""and u.Title or u.Description)or nil,19,5)or aH(E,"bell",nil,19,5)
if F then
local G=c("Frame",{Name="Plate",Position=b(13,z and 6 or 13),Size=b(z and 28 or 36,z and 28 or 36),BackgroundColor3=C,BackgroundTransparency=.82,ZIndex=4},E)
am(G,z and 8 or 10)
F.Position,F.ImageColor3,F.Parent=ag(.5,.5),C,G end
local G=c("Frame",{Name="Body",BackgroundTransparency=1,Size=d(1,0,0,z and 44 or 67),AutomaticSize=aA.Y,ZIndex=3},E)
aR(G,if not F then 13 elseif z then 50 else 59,z and 6 or 15,13,z and 10 or 20)
c("UIListLayout",{Padding=aC(0,1),SortOrder=Enum.SortOrder.LayoutOrder,VerticalAlignment=Enum.VerticalAlignment.Center},G)
local H,I
local function J()
local K,L=(u.Title or"")~="",(u.Description or"")~=""
if K then
H=H or ar(G,{TextSize=z and 13 or 14,Size=d(1,0,0,z and 15 or 18),TextColor3=u.TitleColor or aa.TextPrimary,LayoutOrder=1,ZIndex=3})
H.Text=ap(u.Title)end
if L then
I=I or ar(G,{FontFace=aw,TextSize=z and 12 or 13,RichText=true,TextColor3=u.DescriptionColor or aa.TextSecondary,TextWrapped=true,TextTruncate=aK.None,TextYAlignment=Enum.TextYAlignment.Top,Size=d(1,0,0,0),AutomaticSize=aA.Y,LayoutOrder=2,ZIndex=3})
I.Text=ap(u.Description)end
if H then
H.Visible=K end
if I then
I.Visible=L end end
J()
local K,L=cB(E,C,4)
K.AnchorPoint,K.Position=ac(0,1),d(0,13,1,z and-4 or-9)
local M=false
local N,O=os.clock(),false
local P,Q,R=a5,af(v/a5,0,86400),nil
local S,T=tonumber(u.Steps),nil
local U=S or v==math.huge
if v<math.huge then
aj(bo,w)elseif not S then
K.Visible=false end
w._lifetime,w._steps=v,S
local function V()
if not M and x.Parent then
ad(D,h.Move,{Size=d(1,0,0,E.AbsoluteSize.Y/x.UIScale.Scale)})end end
w._changed=function()
if M then
return end
J()
task.defer(V)
if S then
local W=if S>0 then af((tonumber(u.Step)or 0)/S,0,1)else 1
L(ah(a5*W+.5))
if W==1 and v<math.huge and not w._done then
w._done=true
R=ax(ai(v,4),function()
w:Destroy"timer"end)end end end
function w._close()
M=true
local W=table.find(bo,w)
if W then
table.remove(bo,W)end
if R then
pcall(task.cancel,R)end
if T then
T=T:Stop()end
ad(E,h.Leave,{Position=A})
ax(h.Exit.Time,function()
ad(D,h.Move,{Size=d(1,0,0,0)})
ax(h.Move.Time,function()
D:Destroy()end)
r()end)end
task.defer(function()
if M or not E.Parent then
return end
at(B and B[3]or"Notify")
V()
local W=c("UIScale",{Scale=.8},E)
T=bu(au.Move*.6,au.Drop,1,function(X)
E.Position=b(ah(A.X.Offset*X+.5),ah(A.Y.Offset*X+.5))
W.Scale=1-.2*X end,.002)
T:Set(0)
a.Swing(E.GlassEdge)(120)
local function X()
if U or e.Unloaded then
return end
R=ax(Q,function()
P-=1
L(ae(0,P))
if P<=0 then
R=nil
w:Destroy"timer"else
X()end end)end
if S then
w._changed()elseif not O then
X()end
E.MouseEnter:Connect(function()
O=true
if R and not S then
pcall(task.cancel,R)end end)
E.MouseLeave:Connect(function()
if O and not M then
X()end
O=false end)
w._hurry=function()
if M or O or U then
return end
if R then
pcall(task.cancel,R)end
Q=ai(Q,ae(.05,k-(os.clock()-N))/P)
X()end
if#bA>0 then
q()end end)
E.InputBegan:Connect(function(W)
if not aP(W)or M then
return end
local X,Y=W.Position,ac(math.sign(A.X.Offset),math.sign(A.Y.Offset))
local Z,_=0,false
aV(W,function(cD)
if M then
return end
local cE=(cD-X)/x.UIScale.Scale
_=_ or ac(cE.X,cE.Y).Magnitude>f.TapSlop
if not _ then
return end
Z=cE.X*Y.X+cE.Y*Y.Y
if Z<0 then
Z=Z/(1-Z/24)end
if T then
T=T:Stop()
E.UIScale.Scale=1 end
E.Position=b(ah(Z*Y.X+.5),ah(Z*Y.Y+.5))end,function(cD,cE)
if M or cE and not _ then
return end
if not _ or not cE and(Z>90 or Z>8 and cD:Dot(Y)>500)then
return w:Destroy"user"end
ad(E,h.Move,{Position=d()})end)end)end
function e:Notify(u,v,w,x)
if al(u)~="table"then
u={Title="",Description=ap(u),Time=v,SoundId=w,Volume=x}end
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
aI(e.Signals,A)end
if y._close then
y._close()else
aI(bA,D)end
task.spawn(e.SafeCallback,e,u.Callback,E or"script",y)end
if z then
A=self:GiveSignal(z.Destroying:Connect(function()
y:Destroy"timer"end))end
if u.SoundId and self.SoundEnabled then
c("Sound",{SoundId=bT(u.SoundId),Volume=tonumber(u.Volume)or 3,PlayOnRemove=true},ck):Destroy()end
aj(bA,D)
r()
return y end
function e:SetNotifySide(u)
self.NotifySide=u
if a2 and a2.Parent then
p(a2)end end end
do
local function i(j,k,l,m,n)
l.Connections,l.Destroyed={},false
j:Control(l,k,l,e.Options)
local o,p=j:NextOrder(),nil
j:Mount(function()
local q=c("Frame",{Name=l.Type,BackgroundTransparency=1,Size=d(1,0,0,l.Height),LayoutOrder=o,Visible=l.Visible})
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
local m=c("Frame",{Name="Field",Size=ag(1,1),ZIndex=2},k)
a9(m,9)
return c(l,{BackgroundTransparency=1,Position=b(6,6),Size=d(1,-12,1,-12),ZIndex=3},m),m end
function a.Setters(k,l,m)
for n,o in ab(l)do
k["Set"..o]=function(p,q)
k[o]=q
m(o)end end end
local k=as(1,1,1)
function az:AddImage(l,m)
local n=aZ({Type="Image",Color=k,ScaleType=Enum.ScaleType.Fit,Transparency=0,BackgroundTransparency=0,Height=200},m)
local o,p,q
local function r()
if not o then
return end
o.Image,o.ScaleType,o.ImageTransparency=p or"",n.ScaleType,n.Transparency
o.ImageRectOffset,o.ImageRectSize=n.RectOffset,n.RectSize
g(o,{ImageColor3=function()
return q and n.Color==k and aa.TextPrimary or n.Color end})end
local function s(t,u,v)
local w=bM(t)or{}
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
function az:AddVideo(m,n)
local o=aZ({Type="Video",Video="",Looped=false,Volume=1,Playing=false,Height=200},n)
local p
local function q(r)
if p then
p[r]=r=="Video"and bT(o.Video)or o[r]end end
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
function az:AddUIPassthrough(m,n)
local o,p=aZ({Type="UIPassthrough",Height=24},n),c("Folder",{})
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
function az:AddViewport(n,o)
local p=aZ({Type="Viewport",Interactive=false,AutoFocus=true,Clone=true,Height=200},o)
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
if p.Interactive and aN:GetLastInputType()~=aJ.Touch then
v(true)end end)
q.MouseLeave:Connect(function()
v(false)end)
q.InputBegan:Connect(function(y)
if not p.Interactive or not aP(y)and y.UserInputType~=aJ.MouseButton2 then
return end
local z,A=y.Position,y.UserInputType==aJ.Touch
if A then
v(true)end
aV(y,function(B)
if not x then
u((z.X-B.X)*.01,(z.Y-B.Y)*.01)end
z=B end,function()
if A then
v(false)end end)end)
q.InputChanged:Connect(function(y)
if p.Interactive and y.UserInputType==aJ.MouseWheel then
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
local m,n=as(1,1,1),as()
local o,p,q=.88,.85,(l-1)/l
local function r(s,t)
if s>=q then
return as(1-t,1-t,1-t)end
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
local G=c("Frame",{Name="ColorField",Position=b(x,y),Size=b(z,ah(F*A+.5)),BackgroundColor3=m,ZIndex=B},w)
c("UIGradient",{Color=cp()},G)
local function H(I,J,K,L,M,N,O)
local P=c("Frame",{Name=I,BackgroundColor3=J,Position=K,Size=L,ZIndex=M},G)
c("UIGradient",{Rotation=90,Transparency=N,Color=O},P)
return P end
H("Tint",m,d(),ag(1,.5),B+1,NumberSequence.new(1-o,1),a.PLAIN)
H("Shade",n,ag(0,.5),ag(1,.5),B+1,NumberSequence.new(1,1-p),a.PLAIN)
H("Greys",m,ag(q,0),ag(1-q,1),B+2,NumberSequence.new(0),aS(m,n))
a.Cells(G,l,A,B+3)
G.Active=true
cc(G,function(I,J)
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
local G=a7().Keypoints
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
return g(c("UIStroke",{Transparency=.72,ApplyStrokeMode=a3.Border},H),{Color="Glyph"})end
function a.RingColor(H)
return a.Luminance(H)>.8 and Color3.fromRGB(52,52,60)or m end
local function H(I,J,K,L,M)
local N=aH(I,J,nil,K,L)
if N then
N.ScaleType=Enum.ScaleType.Stretch end
return N and g(N,{ImageColor3=M})end
function aU.Customize(I)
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
local cD={}
local cE,cO
local cP
local function cQ(cR)
a.Wear()
bj(true,false,cR)
if U then
U()end end
local cR
local function cS()
if W then
return end
W=bq.Heartbeat:Connect(function()
W:Disconnect()
W=nil
if _ then
return end
cR=cR or a.OutOfSight(M)
cQ(cR())end)end
local function cT(cU)
if cU and cU==Y and X then
return end
Y=cU
aj(S,a.Copy(a.Current))
if#S>40 then
table.remove(S,1)end end
local function cU()
if W then
W:Disconnect()
W=nil end
if b4()then
ao.Apply()end
cR=nil
cQ()
local cV=S[#S]
if cV and a.Encode(cV)==a.Encode(a.Current)then
table.remove(S)
Y=nil
return end
a.Current.mine,a.Current.name=true,nil
e.Theme=a.DEFAULT_NAME
bE()
e:UpdateKeybindFrame()
X={}
local cW=X
ax(.5,function()
if X~=cW then
return end
X=nil
a.Save()end)end
local function cV(cW)
Y=nil
e:_showLook(cW,.3)
if U then
U(true)end
a.Save()end
local cW=c("Frame",{Name="Customize",AnchorPoint=ac(.5,.5),BackgroundTransparency=1,ZIndex=1},J)
local cX=c("UIScale",{Scale=1},cW)
bv(cW,22,"ShadowTransparency",0)
local cY=c("Frame",{Name="Body",Size=ag(1,1),Active=true,ClipsDescendants=true,ZIndex=1},cW)
local cZ=ce(cY,e.CornerRadius,50,true)
local c_=cd(cY,e.CornerRadius)
local c0=setmetatable({Scale=cX,Holder=cW,Found=false},{__index=I})
function c0:ShowTooltip()end
function c0:HideTooltip()end
local function c1(c2,c3,c4,c5,c6,c7,c8,c9)
c9=c9 or{}
return g(ar(c2,{Text=c3,TextSize=c4,FontFace=c9.Bold and br or aw,TextXAlignment=c9.Align or aq.Left,Position=b(c5,c6),Size=b(c7,c9.Height or 18),ZIndex=c9.Z or 8},true),{TextColor3=c8})end
local function c2(c3,c4,c5,c6,c7,c8,c9,da,db)
db=db or{}
local dc=db.Medium and"Medium"or"Bold"
local dd=g(c("TextButton",{Name="Link",Text=c4,TextSize=c5,BackgroundTransparency=1,TextXAlignment=db.Align or aq.Left,TextTransparency=.08,Position=b(c6,c7),Size=b(c8,db.Height or 28),ZIndex=9},c3),{TextColor3=c9,FontFace=function()
return aB[dc]end})
dd.MouseEnter:Connect(function()
ad(dd,h.Hover,{TextTransparency=0})end)
dd.MouseLeave:Connect(function()
ad(dd,h.Leave,{TextTransparency=.08})end)
dd.MouseButton1Click:Connect(function()
at"Press"
da()end)
return dd end
local function c3(c4,c5,c6,c7,c8,c9,da)
local db=g(c("TextButton",{Name=c5,Position=b(c6,c7),Size=b(c8,c9),ZIndex=8},c4),{BackgroundColor3=function()
return a.Button.Color{}end,BackgroundTransparency=function()
return a.Button.Clear{}end})
ao.Corner(db,10,"ButtonCorner",9)
g(c("UIGradient",{},db),a8("Buttons",90))
local dc=g(ao.Border(db,a.Button.Rim{}),{Color="Rim"})
db.MouseEnter:Connect(function()
ad(db,h.Hover,{BackgroundTransparency=a.Button.Clear{}-.08})
ad(dc,h.Hover,{Transparency=.5})
at"Hover"end)
db.MouseLeave:Connect(function()
ad(db,h.Leave,{BackgroundTransparency=a.Button.Clear{}})
ad(dc,h.Leave,{Transparency=a.Button.Rim{}})end)
db.MouseButton1Click:Connect(function()
at"Press"
da()end)
return db end
local function c4(c5,c6,c7)
local c8=c("Frame",{Name="Card",Position=b(k,c6),Size=b(cP.width-k*2,c7),ZIndex=3},c5)
bI(c8,f.CardRadius)
return c8 end
local function c5(c6,c7,c8,c9)
c8,c9=c8 or 14,c9 or 12
local da=g(c("Frame",{Name="Mark",AnchorPoint=ac(0,.5),Position=b(c8,c9+11),Size=b(4,13),ZIndex=8},c6),{BackgroundColor3="Accent"})
am(da,2)
return c1(c6,c7,15,c8+12,c9,150,"TextPrimary",{Bold=true,Height=22})end
local c6=c("Frame",{Name="Head",BackgroundTransparency=1,Size=d(1,0,0,0),ZIndex=5},cY)
local c7=c("Frame",{Name="Foot",BackgroundTransparency=1,AnchorPoint=ac(0,1),Position=ag(0,1),Size=d(1,0,0,56),ZIndex=5},cY)
local c8=c("TextButton",{Name="PaintCover",BackgroundTransparency=1,Size=ag(1,1),Visible=false,ZIndex=4},I.Overlay)
local c9=c("Frame",{Name="PaintRing",BackgroundTransparency=1,Visible=false,ZIndex=6},I.Overlay)
local da=am(c9,12)
local db=g(c("UIStroke",{Thickness=2,Transparency=1},c9),{Color="TextPrimary"})
local dc,dd=false,0
local function de()
dc=false
dd+=1
local df=dd
ad(db,h.Exit,{Transparency=1})
ax(h.Exit.Time,function()
if df==dd then
c9.Visible=false end end)end
local function df(dg)
Z=dg
if not dg or V~=1 then
return de()end
local dh=dg==K
local di,dj,dk=4,Vector2.zero,K.AbsoluteSize/L.Scale
if not dh then
local dl,dm,dn,dp=A(dg,I.Main)
if dn<=dl or dp<=dm then
return de()end
di=ai(dn-dl,dp-dm)>60*L.Scale and 2 or 5
dj,dk=I:ToLocal(ac(dl,dm)),ac(dn-dl,dp-dm)/L.Scale end
local dl={Position=b(dj.X-di,dj.Y-di),Size=b(dk.X+di*2,dk.Y+di*2)}
local dm=dg:FindFirstChildOfClass"UICorner"
da.CornerRadius=aC(0,(dh and e.CornerRadius or dm and dm.CornerRadius.Offset or 6)+di)
if dc then
return ad(c9,h.Move,dl)end
dc=true
dd+=1
c9.Position,c9.Size,c9.Visible=dl.Position,dl.Size,true
ad(db,h.Hover,{Transparency=0})end
local function dg(dh)
if dh=="Window"or dh=="Edge"or dh=="Shadow"or dh=="Borders"then
return K end
local di,dj
y(I.Main,function(dk,dl)
if dl~=dh or ai(dk.AbsoluteSize.X,dk.AbsoluteSize.Y)<3*L.Scale then
return end
local dm,dn,dp,dq=A(dk,I.Main)
local dr=ae(0,dp-dm)*ae(0,dq-dn)
if dr>0 and(not di or dr>dj)then
di,dj=dk,dr end end)
return di end
local dh={}
local function di(dj,dk,dl,dm,dn,dp,dq,dr)
local ds=c("Frame",{Name="Segments",Position=b(dk,dl),Size=b(dm,dn),ZIndex=4},dj)
a9(ds,8)
local dt=(dm-6)/#dp
local du=c("Frame",{Name="Choice",BackgroundTransparency=1,Position=b(3,3),Size=b(dt,dn-6),ZIndex=5},ds)
bn(du,6,5,false,true)
local dv,dw={},1
for dx,dy in ab(dp)do
local dz=c("TextButton",{Name="Segment",BackgroundTransparency=1,Position=b(3+(dx-1)*dt,0),Size=d(0,dt,1,0),ZIndex=8},ds)
dv[dx]=c1(dz,dy,dt<44 and 11 or 12,0,0,dt,function()
return dw==dx and aa.TextPrimary or aa.TextMuted end,{Align=aq.Center,Height=dn})
if dq then
g(dv[dx],{FontFace=function()
return dq(dx)end})end
dz.MouseButton1Click:Connect(function()
at"Tab"
dr(dx)end)end
return ds,function(dx,dy)
du.Visible=dx~=nil
dw=dx
for dz,dA in ab(dv)do
dA.TextColor3=dw==dz and aa.TextPrimary or aa.TextMuted end
if not dx then
return end
local dz={Position=b(3+(dx-1)*dt,3)}
if dy then
du.Position=dz.Position else
ad(du,h.Move,dz)end end end
dh[1]=function(dj,dk)
local dl=cP.width-k*2
local dm=dl-28
local dn=dk<330
local dp=dn and 34 or 42
local dq=dp+(dn and 30 or 38)
local dr=dm/l
local ds,dt,du=dn and 42 or 46,dn and 8 or 12,dn and 28 or 36
local dv=ds+dt+du+(dn and 28 or 36)
local dw=af(ah((dk-dq-8-dv)/dr),4,14)
local dx=c4(dj,0,ah(dv+dw*dr+.5))
dx.Active=true
local dy=c5(dx,"")
local dz={}
local dA=1
local dB=a.PartNamed[O]
local dC=aG()
local function dD()
local dE=a.Current.paint[dB.Key]
return dE and dE.stops or C(dB.Key),dE end
local function dE()
local dF,dG=dD()
if not dG then
dG={stops=dF,angle=B(dB.Key)}
a.Current.paint[dB.Key]=dG end
dA=ai(dA,#dG.stops)
return dG.stops,dG end
local function dF(dG)
local dH=#dD()
if dG==(dH>1)then
return end
cT()
local dI,dJ=dE()
if dG then
local dK=dJ.stops[1].color
local dL,dM,dN=dK:ToHSV()
dJ.stops=dz[dB.Key]or{{color=dK,position=0},{color=dM<.06 and dK:Lerp(dN>.5 and n or m,.4)or Color3.fromHSV((dL+.11)%1,dM,dN),position=1}}
dJ.stops[1].color=dK else
dz[dB.Key]=dJ.stops
dJ.stops={{color=dJ.stops[dA].color,position=0}}end
dA=1
cU()end
local dG,dH=di(dx,14+dm-142,9,142,28,{"Solid","Gradient"},nil,function(dG)
dF(dG==2)end)
local dI
local dJ,dK={},{}
local dL
local function dM(dN,dO,dP)
local dQ=dE()
dQ[dA].color=dN
dL={dO,dP}
cS()end
dI=v(dx,14,ds,dm,dw,4,function(dN,dO,dP)
cT()
local dQ=dI.AbsoluteSize
for dR,dS in ab(dJ)do
local dT,dU=(dS.Position.X.Scale-dO)*dQ.X,(dS.Position.Y.Scale-dP)*dQ.Y
if dR~=dA and dT*dT+dU*dU<(13*cX.Scale)^2 then
dA=dR
U()
return end end
at"Press"
dM(dN,dO,dP)end,dM,function()
dL=nil
cU()end)
local dN=ds+ah(dw*dr+.5)+dt
local dO=c("Frame",{Name="Ramp",Position=b(14,dN+(du-26)/2),Size=b(dm-du-14,26),BackgroundColor3=m,Active=true,ZIndex=4},dx)
am(dO,9)
local dP=c("UIGradient",{},dO)
a.Hairline(dO)
local dQ=c("TextButton",{Name="Direction",Position=b(14+dm-du,dN),Size=b(du,du),BackgroundColor3=m,ZIndex=4},dx)
am(dQ,11)
local dR=c("UIGradient",{},dQ)
a.Hairline(dQ)
local dS=c("Frame",{Name="Arrow",BackgroundTransparency=1,AnchorPoint=ac(.5,.5),Position=ag(.5,.5),Size=b(18,18),ZIndex=5},dQ)
local dT={}
for dU,dV in ab{{9,9,16,0},{13.6,6.2,8,45},{13.6,11.8,8,-45}}do
dT[dU]=c("Frame",{AnchorPoint=ac(.5,.5),Position=d(dV[1]/18,0,dV[2]/18,0),Size=b(dV[3],2),Rotation=dV[4],ZIndex=6},dS)end
dQ.MouseButton1Click:Connect(function()
cT()
local dU,dV=dE()
dV.angle=(ah(dV.angle/45+.5)*45+45)%360
at"Tick"
cU()end)
cc(dO,function(dU)
local dV=dD()
if#dV<2 then
return false end
local dW,dX=1,math.huge
for dY,dZ in ab(dV)do
if ak(dZ.position-dU)<dX then
dW,dX=dY,ak(dZ.position-dU)end end
cT()
dA=dW
U()
return dX*dO.AbsoluteSize.X<14 and dV[dW].position or nil end,function(dU)
local dV=dE()
local dW=dV[dA]
if ak(dW.position-dU)<.002 then
return end
dW.position=af(dU,0,1)
table.sort(dV,function(dX,dY)
return dX.position<dY.position end)
dA=table.find(dV,dW)
cS()end,cU)
local dU,dV,dW,dX,dY,dZ
local d_=dN+du+(dn and 1 or 4)
local d0=dm<350
dU=g(c("TextBox",{Name="Hex",BackgroundTransparency=1,ClearTextOnFocus=false,Text="",TextSize=13,TextXAlignment=aq.Left,Position=b(14,d_),Size=b(74,26),ZIndex=9},dx),{TextColor3="TextPrimary",FontFace=function()
return aB.Bold end})
dU.FocusLost:Connect(function()
if _ or not dU.Parent or V~=1 then
return end
local d1=dU.Text:gsub("[#%s]","")
if#d1==3 then
d1=d1:gsub("%x","%0%0")end
if#d1==6 and not d1:find"%X"and d1:lower()~=dD()[dA].color:ToHex()then
cT()
dE()[dA].color=Color3.fromHex(d1)
cU()end
U()end)
dV=c2(dx,"Add",13,d0 and 88 or 98,d_,34,G,function()
local d1=#dD()
if d1>=a.MAX_STOPS then
return end
if d1==1 then
return dF(true)end
cT()
local d2=dE()
local d3,d4=.5,-1
for d5=1,#d2-1 do
local d6=d2[d5+1].position-d2[d5].position
if d6>d4 then
d3,d4=(d2[d5+1].position+d2[d5].position)/2,d6 end end
local d5={color=a.Sample(d2,d3),position=d3}
aj(d2,d5)
table.sort(d2,function(d6,d7)
return d6.position<d7.position end)
dA=table.find(d2,d5)
cU()end,{Height=26})
dW=c2(dx,"Flip",13,d0 and 122 or 140,d_,34,G,function()
cT()
local d1=dE()
for d2,d3 in ab(d1)do
d3.position=1-d3.position end
table.sort(d1,function(d2,d3)
return d2.position<d3.position end)
dA=#d1-dA+1
cU()end,{Height=26})
dX=c2(dx,"Remove",13,d0 and 156 or 180,d_,56,G,function()
cT()
table.remove(dE(),dA)
dA=1
cU()end,{Height=26})
dY=c2(dx,"Reset",13,dm-138,d_,44,"TextMuted",function()
cT()
a.Current.paint[dB.Key],dz[dB.Key]=nil,nil
dA=1
cU()end,{Height=26,Align=aq.Right})
dZ=c1(dx,"",12,dm-84,d_,98,"TextMuted",{Align=aq.Right,Height=26})
local d1=c4(dj,dx.Size.Y.Offset+8,dq)
local d2=dl-14-dp/2
local d3=d2//(d2//56)
local d4=14-(d3-dp)//2
local d5=c("ScrollingFrame",{Name="Parts",BackgroundTransparency=1,Size=ag(1,1),CanvasSize=b(#a.Parts*d3+d4*2,0),ScrollBarThickness=0,ScrollingDirection=aX.X,ZIndex=4},d1)
local d6=g(c("UIStroke",{Thickness=2.5,ApplyStrokeMode=a3.Border}),{Color="Accent"})
local d7,d8={},{}
local d9,ea
local function eb(ec,ed)
dB,O,dA=a.PartNamed[ec],ec,1
df(ed or dg(ec))
U()
local ee=(dB.Index-1)*d3
local ef,eg=d5.CanvasPosition.X,dl-80
if ee<ef or ee>ef+eg then
ad(d5,h.Move,{CanvasPosition=ac(ae(0,ee-eg/2),0)})end end
for ec,ed in ab(a.Parts)do
local ee=d4+(ec-1)*d3
local ef=c("TextButton",{Name=ed.Key,BackgroundTransparency=1,Position=b(ee,0),Size=d(0,d3,1,0),ZIndex=5},d5)
local eg=g(c("Frame",{Name="Dab",AnchorPoint=ac(.5,0),Position=d(.5,0,0,dn and 7 or 10),Size=b(dp,dp),ZIndex=6},ef),{BackgroundColor3=function()
if ed.Fill then
return m end
local eg=a.Painted[ed.Key]
return eg and eg.Color or C(ed.Key)[1].color end})
if ed.Fill then
g(c("UIGradient",{},eg),{Color=function()
local eh=a.Painted[ed.Key]
return eh and eh.Sequence or a.Sequence(C(ed.Key))end,Rotation=function()
local eh=a.Painted[ed.Key]
return eh and eh.Angle or 0 end})end
am(eg,dp*.3)
local eh=c1(ef,ed.Name,11,0,(dn and 9 or 13)+dp,d3,function()
return dB==ed and aa.TextPrimary or aa.TextMuted end,{Align=aq.Center,Height=16})
ef.MouseButton1Click:Connect(function()
at"Press"
eb(ed.Key)end)
d7[ed]={Dab=eg,Name=eh,Line=a.Hairline(eg)}end
U=function()
local ec,ed=dD()
dA=af(dA,1,#ec)
local ee=#ec>1
local ef=dB.Fill==true
dC(dy,"Text",dB.Name)
dC(dG,"Visible",ef)
if ef and d9~=ee then
dH(ee and 2 or 1,d9==nil)
d9=ee end
local eg=a.Sequence(ec)
dP.Color,dR.Color=eg,eg
local eh=ed and(ed.angle or 90)or B(dB.Key)
dC(dR,"Rotation",eh)
dC(dS,"Rotation",eh)
dC(dQ,"Visible",ee)
dC(dO,"Size",b(ee and dm-du-14 or dm,26))
local ei=a.Luminance(a.Sample(ec,.5))>.45 and n or m
for ej,ek in ab(dT)do
dC(ek,"BackgroundColor3",ei)end
for ej=#dJ,#ec+1,-1 do
dJ[ej]:Destroy()
dK[ej]:Destroy()
dJ[ej],dK[ej],d8[ej]=nil,nil,nil end
for ej,ek in ab(ec)do
if not dJ[ej]then
dJ[ej]=c("Frame",{Name="Knob",AnchorPoint=ac(.5,.5),ZIndex=9},dI)
am(dJ[ej],9)
c("UIStroke",{Thickness=3},dJ[ej])
dK[ej]=c("Frame",{Name="Stop",AnchorPoint=ac(.5,.5),Size=b(18,18),ZIndex=6},dO)
am(dK[ej],6)
d8[ej]=c("UIStroke",{},dK[ej])end
local el=ej==dA
local em,en=s(ek.color)
if el and dL then
em,en=dL[1],dL[2]end
local eo,ep=dJ[ej],dK[ej]
dC(eo,"BackgroundColor3",ek.color)
dC(ep,"BackgroundColor3",ek.color)
dC(d8[ej],"Color",a.RingColor(ek.color))
dC(eo:FindFirstChildOfClass"UIStroke","Color",a.RingColor(ek.color))
dC(eo,"Position",u(dI,em,en))
dC(eo,"Size",el and b(30,30)or b(22,22))
dC(eo,"ZIndex",el and 10 or 9)
dC(ep,"Position",d(ek.position,13*(1-2*ek.position),.5,0))
dC(ep,"ZIndex",el and 7 or 6)
dC(d8[ej],"Thickness",el and 3 or 1.5)
dC(ep,"Visible",ee)end
if not dU:IsFocused()then
dU.Text="#"..ec[dA].color:ToHex():upper()end
dC(dV,"Visible",ef and#ec<a.MAX_STOPS)
dC(dW,"Visible",ee)
dC(dX,"Visible",#ec>2)
dC(dY,"Visible",ed~=nil)
dC(dY,"Position",b(dm-(ee and not d0 and 138 or 30),dY.Position.Y.Offset))
dC(dZ,"Text",D[ah(eh+.5)]or"")
dC(dZ,"Visible",ee and not d0)
if ea~=dB then
ea=dB
d6.Parent=d7[dB].Dab
for ej,ek in pairs(d7)do
ek.Line.Enabled=dB~=ej
ek.Name.TextColor3=dB==ej and aa.TextPrimary or aa.TextMuted end end end
local function ec(ed)
if z(I.MinimizeButton,ed)then
return e:Toggle(false)end
if z(I.CustomizeButton,ed)then
return I.Customizing.Close()end
for ee,ef in ab(M.Tabs)do
if ef~=M.ActiveTab and z(ef.Button,ed)and z(I.Sidebar,ed)then
ef:Show()
ax(h.Move.Time,function()
if not _ and V==1 then
df(dg(dB.Key))end end)
return end end
local ee,ef,eg
y(I.Main,function(eh,ei)
if ei=="Knobs"then
return end
local ej,ek,el,em=A(eh,I.Main)
if ed.X<ej or ed.Y<ek or ed.X>el or ed.Y>em then
return end
local en=eh.AbsoluteSize
local eo=en.X*en.Y
if not ee or eo<=eg then
ee,ef,eg=eh,ei,eo end end)
at"Press"
eb(ef or"Window",ee or K)end
local ed=c8.InputBegan:Connect(function(ed)
if aP(ed)then
ec(ed.Position)end end)
aj(cD,ed)
c8.Visible=true
U()
task.defer(function()
if not _ and V==1 then
df(dg(dB.Key))end end)
return function()
ed:Disconnect()
c8.Visible=false end end
local function dj(dk)
local dl=bN(c0)
dl.Scope,dl.Attach,dl.Schedule=bt,function()end,function()end
table.remove(bQ)
local dm=bg(c0,dl)
dm.Frame=dk
return dm end
local function dk(dl,dm,dn)
local dp=c("Frame",{Name="Card",Position=b(k,0),Size=b(cP.width-k*2,0),AutomaticSize=aA.Y,ZIndex=3},dl)
bI(dp,f.CardRadius)
aR(dp,14,12,14,14)
a1(dp,dn)
local dq=dj(dp)
local dr=c("Frame",{Name="Title",BackgroundTransparency=1,Size=d(1,0,0,22),LayoutOrder=dq:NextOrder()},dp)
c5(dr,dm,0,0)
return dq end
local function dl(dm,dn,dp,dq,dr)
local ds=af(ah((dp-28-22-#dq*46-(dr and 30 or 0))/(#dq+(dr and 1 or 0))),9,16)
local dt=dk(dm,dn,ds)
local du,dv={},false
for dw,dx in ab(dq)do
local dy,dz=dx[1],a.Settings[dx[1]]
local dA=a.Setting(dy)or e.CornerRadius
du[dy]=dt:AddSlider(nil,{Text=dx[2],Min=dz[1],Max=dz[2],Default=dA,Suffix=dx[3],Callback=function(dB)
if dv or a.Current.set[dy]==dB then
return end
cT(dy)
a.Current.set[dy]=dB
if dx[4]then
if dy=="WindowCorner"then
M:SetCornerRadius(dB)end
ao.Apply()end
cU()end})end
local dw=dr and dr(dt)
dt.Host:Build()
U=function(dx)
if not dx then
return end
dv=true
for dy,dz in pairs(du)do
dz:SetValue(a.Setting(dy)or e.CornerRadius)end
dv=false
if dw then
dw()end end end
local function dm(dn,dp,dq)
local dr=false
local ds=dn:AddToggle(nil,{Text=dp,Default=not a.Current[dq],Callback=function(ds)
if dr then
return end
cT()
a.Current[dq]=not ds or nil
cU()end})
return function()
dr=true
ds:SetValue(not a.Current[dq])
dr=false end end
dh[2]=function(dn,dp)
dl(dn,"Glass",dp,{{"Clear","See-through","%"},{"Cards","Card strength","%"},{"Edge","Edge light","%"},{"Shine","Shine","%"},{"Shadow","Shadow","%"},{"Popups","See-through popups","%"}})end
dh[3]=function(dn,dp)
dl(dn,"Shape",dp,{{"WindowCorner","Window corners"," px",true},{"CardCorner","Card corners"," px",true},{"ButtonCorner","Button corners"," px",true},{"SwitchCorner","Switch corners"," px",true},{"SliderHeight","Slider height"," px",true},{"Border","Border width"," px",true}},function(dq)
return dm(dq,"Moving pixels","still")end)end
local dn={"Titles","Text","Small"}
dh[4]=function(dp,dq)
local dr=cP.width-k*2
local ds=dr-28
local dt=true
local du,dv=4,6
local dw=42
local dx=math.ceil(#a.Families/du)
local dy=c4(dp,0,40+dx*(dw+dv)+8)
c5(dy,"Font")
local dz,dA={},{}
for dB,dC in ab(a.Families)do
local dD=(dB-1)%du
local dE=dD*(ds+dv)//du
local dF=(dD+1)*(ds+dv)//du-dv-dE
local dG=g(c("TextButton",{Name="Face",BackgroundTransparency=.92,Position=b(14+dE,40+(dB-1)//du*(dw+dv)),Size=b(dF,dw),ZIndex=4},dy),{BackgroundColor3="LensTint"})
ao.Corner(dG,9,"ButtonCorner",9)
dz[dC.Name]=g(c("UIStroke",{ApplyStrokeMode=a3.Border},dG),{Color=function()
return e.FontFamily==dC.Name and aa.Accent or aa.Rim end})
dA[dB]=c1(dG,"Aa",18,0,3,dF,"TextPrimary",{Align=aq.Center,Height=22})
g(dA[dB],{FontFace=function()
return a.Face(dC,ai(900,a.Setting"Weight"+200))end})
local dH=c1(dG,dC.Name,dC.Label or 10,0,25,dF,"TextMuted",{Align=aq.Center,Height=13})
g(dH,{FontFace=function()
return a.Face(dC,500)end})
dG.MouseEnter:Connect(function()
ad(dG,h.Hover,{BackgroundTransparency=.84})end)
dG.MouseLeave:Connect(function()
ad(dG,h.Leave,{BackgroundTransparency=.92})end)
dG.MouseButton1Click:Connect(function()
at"Press"
cT()
a.Current.font=dC.Name
cU()
U(true)end)end
local dB=c4(dp,dy.Size.Y.Offset+8,82)
c1(dB,"Boldness",13,14,12,74,"TextSecondary",{Height=28})
local dC,dD,dE
local function dF()
return a.Fonts[e.FontFamily]end
local function dG()
local dH=dF()
if dE~=dH.Weights then
dE=dH.Weights
if dC then
dC:Destroy()end
local dI={}
for dJ,dK in ab(dH.Weights)do
dI[dJ]=#dH.Weights<=4 and a.Weights[dK]or"Aa"end
dC,dD=di(dB,90,11,ds-76,30,dI,function(dJ)
return a.Face(dH,dH.Weights[dJ])end,function(dJ)
cT()
a.Current.set.Weight=dH.Weights[dJ]
cU()
U(true)end)end
local dI,dJ=a.Setting"Weight",1
for dK,dL in ab(dH.Weights)do
if ak(dL-dI)<ak(dH.Weights[dJ]-dI)then
dJ=dK end end
dD(dJ)end
local function dH()
local dI=dF()
if dI.Learned then
return end
task.spawn(function()
if a.LearnWeights(dI)and dt and not _ and dF()==dI then
dG()end end)end
c1(dB,"Size",13,14,44,74,"TextSecondary",{Height=28})
local dI,dJ=false,a.Settings.TextSize
local dK=dj(c("Frame",{Name="Size",BackgroundTransparency=1,Position=b(28,45),Size=b(ds-14,28),ZIndex=4},dB))
local dL=dK:AddSlider(nil,{Text="",Min=dJ[1],Max=dJ[2],Default=a.Setting"TextSize",Suffix="%",Compact=true,Callback=function(dL)
if dI or a.Setting"TextSize"==dL then
return end
cT"TextSize"
a.Current.set.TextSize=dL
ao.Apply()
cU()end})
dK.Host:Build()
local dM=ds/l
local dN=dy.Size.Y.Offset+82+16
local dO=af(ah((dq-dN-46-38)/dM),3,8)
local dP=c4(dp,dN,ah(46+dO*dM+.5)+38)
c5(dP,"Text color")
local dQ=1
local dR={"All","Titles","Text","Small"}
local dS=ai(206,ds-116)
local dT,dU=di(dP,14+ds-dS,9,dS,28,dR,nil,function(dT)
dQ=dT
U(true)end)
local dV,dW,dX
local function dY(dZ,d_,d0)
dX={d_,d0}
for d1,d2 in ab(dn)do
if dQ==1 or dQ==d1+1 then
a.Current.paint[d2]={stops={{color=dZ,position=0}},angle=90}end end
cS()end
dV=v(dP,14,46,ds,dO,4,function(dZ,d_,d0)
dp.ScrollingEnabled=false
cT()
at"Press"
dY(dZ,d_,d0)end,dY,function()
dp.ScrollingEnabled=true
dX=nil
cU()end)
dW=c("Frame",{Name="Knob",AnchorPoint=ac(.5,.5),Size=b(24,24),ZIndex=9},dV)
am(dW,8)
local dZ=c("UIStroke",{Thickness=3},dW)
local d_=46+ah(dO*dM+.5)+4
local d0=c2(dP,"Reset",13,14+ds-102,d_,44,"TextMuted",function()
cT()
for d0,d1 in ab(dn)do
if dQ==1 or dQ==d0+1 then
a.Current.paint[d1]=nil end end
cU()end,{Height=30,Align=aq.Right})
local d1=dj(c("Frame",{Name="Readable",BackgroundTransparency=1,Position=b(14,d_),Size=b(ds,30),ZIndex=8},dP))
local d2=dm(d1,"Keep text readable","raw")
d1.Host:Build()
U=function(d3)
if d3 then
dG()
dH()
for d4,d5 in pairs(dz)do
local d6=e.FontFamily==d4
d5.Thickness,d5.Transparency=d6 and 2 or 1,d6 and 0 or.75
d5.Color=d6 and aa.Accent or aa.Rim end
dU(dQ)
dI=true
dL:SetValue(a.Setting"TextSize")
dI=false
d2()end
local d4=dn[dQ==1 and 2 or dQ-1]
local d5=a.Current.paint[d4]
local d6=d5 and d5.stops[1].color or C(d4)[1].color
local d7,d8=s(d6)
if dX then
d7,d8=dX[1],dX[2]end
dW.Position,dW.BackgroundColor3=u(dV,d7,d8),d6
dZ.Color=a.RingColor(d6)
local d9=false
for ea,eb in ab(dn)do
if(dQ==1 or dQ==ea+1)and a.Current.paint[eb]then
d9=true end end
d0.Visible=d9 end
U(true)
return function()
dt=false end end
dh[5]=function(dp)
local dq=cP.width-k*2
local dr=ah((dq-12)/2)
local ds=ah(dr*.52)
local dt={}
local function du(dv,dw,dx)
local dy,dz=a.Resolve(dv.look)
local dA=dw==0
local dB=dz.Accent and dz.Accent.Sequence or aS(dy.AccentDeep,dy.Accent)
local dC=b(k+dw%2*(dr+12),dx+dw//2*(ds+34))
local dD=c("TextButton",{Name="Look",BackgroundColor3=m,Position=dC,Size=b(dr,ds),ZIndex=4},dp)
ao.Corner(dD,12,"CardCorner",12)
local dE=c("UIGradient",{Rotation=dz.Window and dz.Window.Angle or 115,Color=dz.Window and dz.Window.Sequence or a.Blend(dy.PaneTop,dy.PaneMid,dy.PaneBottom)},dD)
if dA then
g(dE,{Color=a.WindowColor,Rotation=a8("Window",115).Rotation})
g(c("UIStroke",{Thickness=2,ApplyStrokeMode=a3.Border},dD),{Color="Accent"})else
c("UIStroke",{Color=dy.Rim,Transparency=.6,ApplyStrokeMode=a3.Border},dD)end
local function dF(dG,dH,dI,dJ,dK,dL,dM)
local dN=c("Frame",{Position=ag(dG,dH),Size=ag(dI,dJ),BackgroundColor3=dy[dK]or m,BackgroundTransparency=dL,ZIndex=5},dD)
if dA and dy[dK]then
g(dN,{BackgroundColor3=dK})end
if dM then
am(dN,dM)end
return dN end
for dG=0,2 do
dF(.06,.14+dG*.17,.17,.08,dG==0 and"LensTint"or"Glyph",dG==0 and.4 or.7,3)end
local dG=dF(.29,.1,.65,.8,"Deep",.5,8)
if dA then
g(dG,{BackgroundColor3=function()
return a.Painted.Cards and a.Painted.Cards.Color or aa.Deep end})elseif dz.Cards then
dG.BackgroundColor3=dz.Cards.Color end
for dH,dI in ab{{.34,.4},{.8,.1}}do
local dJ=c("UIGradient",{Color=dB},dF(dI[1],.24,dI[2],.13,nil,0,4))
if dA then
g(dJ,{Color=a7})end end
for dH=0,1 do
dF(.34,.5+dH*.16,.34-dH*.1,.06,"TextPrimary",.35,2)end
local dH=c1(dp,dv.name,13,dC.X.Offset+2,dC.Y.Offset+ds+6,dr-62,"TextPrimary",{Bold=true})
aj(dt,dD)
aj(dt,dH)
if dA then
aj(dt,c1(dp,"In use",12,dC.X.Offset+dr-62,dC.Y.Offset+ds+6,60,G,{Align=aq.Right}))else
dD.MouseButton1Click:Connect(function()
cT()
at"Open"
local dI=a.Copy(dv.look)
dI.name,dI.mine=dv.name,true
cV(dI)end)
aj(dt,c2(dp,"Delete",12,dC.X.Offset+dr-62,dC.Y.Offset+ds+2,60,"TextMuted",function()
local dI,dJ=a.Find(dv.name)
if dJ then
table.remove(a.Saved,dJ)end
a.Relist()
a.Save()
U(true)end,{Medium=true,Align=aq.Right,Height=26}))end end
local dv=c4(dp,0,136)
local dw=dq-28
local function dx(dy,dz,dA,dB,dC)
local dD=g(c("TextBox",{Name=dz,BackgroundTransparency=1,ClearTextOnFocus=false,Text="",PlaceholderText=dA,TextSize=13,TextXAlignment=aq.Left,ClipsDescendants=true,Position=b(14,dy),Size=b(dw-112,36),ZIndex=8},dv),{TextColor3="TextPrimary",PlaceholderColor3="TextMuted",FontFace=function()
return aB.Medium end})
local dE
dE=c2(dv,dB,13,14+dw-108,dy,108,G,function()
dC(dD,dE)end,{Align=aq.Right,Height=36})
g(c("Frame",{Position=b(14,dy+37),Size=d(1,-28,0,1),BackgroundTransparency=.85,Visible=dy<80,ZIndex=5},dv),{BackgroundColor3="Rim"})
return dD,dE end
local dy,dz={},{}
local function dA(dB,dC)
dy[dB]=dy[dB]or dB.Text
local dD={}
dz[dB],dB.Text=dD,dC
ax(1.6,function()
if dz[dB]==dD and dB.Parent then
dB.Text=dy[dB]end end)end
dx(10,"NewName","Name this look","Save",function(dB,dC)
local dD=a.Current.paint.Window
local dE=a.CleanName(dB.Text)
if dE==""then
dE=a.FreeName(dD and a.Describe(dD.stops)or"Look")elseif dE==a.DEFAULT_NAME or rawget(aT,dE)then
dE=a.FreeName(dE)end
local dF=a.Find(dE)
if dF then
dF.look=a.Copy(a.Current)elseif#a.Saved>=24 then
return dA(dC,"Full, delete one")else
aj(a.Saved,1,{name=dE,look=a.Copy(a.Current)})end
dB.Text=""
a.Relist()
a.Save()
U(true)
dA(dC,"Saved")end)
dx(50,"MyCode","Share it with a code","Copy my code",function(dB,dC)
local dD=a.Encode(a.Current)
local dE=al(setclipboard)=="function"and setclipboard or al(toclipboard)=="function"and toclipboard
if dE and pcall(dE,dD)then
dA(dC,"Copied")else
dB.Text=dD end end)
dx(90,"Paste","Paste a friend's code","Use it",function(dB,dC)
local dD=a.Decode(dB.Text)
if not dD then
return dA(dC,"Not a code")end
cT()
dB.Text=""
dD.mine=true
cV(dD)
dA(dC,"Done")end)
U=function(dB)
if not dB then
return end
for dC,dD in ab(dt)do
dD:Destroy()end
aL(dt)
du({name="Now",look=a.Current},0,148)
for dC,dD in ab(a.Saved)do
du(dD,dC,148)end
dp.CanvasSize=b(0,148+math.ceil((#a.Saved+1)/2)*(ds+34)+6)end
U(true)end
local dp,dq,dr=nil,{},nil
local function ds(dt,du,dv)
local dw=dt:FindFirstChild("Arrow",true)
for dx,dy in ab(dw and dw:GetChildren()or{})do
if dv then
ad(dy,dv,{BackgroundTransparency=du})else
dy.BackgroundTransparency=du end end end
local function dt(du,dv,dw)
local dx=du[dv]
g(du,{[dv]=dw})
local dy=du[dv]
if dx==dy then
return end
du[dv]=dx
ad(du,h.Hover,{[dv]=dy})end
function cO(du,dv,dw)
du=F(du)or 1
if dv and a.PartNamed[dv]then
O=dv end
if du==1 then
I:ClosePopup()end
if dr then
dr()end
dr,U=nil,nil
local dx=V and du<V and-1 or 1
local dy=0
if T then
local dz=T
if dw then
dz:Destroy()else
dz.Interactable,dz.ScrollingEnabled=false,false
dy=dz.Position.X.Scale
ds(dz,1,h.Press)
ad(dz,h.Move,{Position=d(-dx,0,0,dz.Position.Y.Offset)})
ax(h.Move.Time,function()
dz:Destroy()end)end end
V,N=du,du
df(nil)
local dz=cP.header+cP.tabs+8
local dA=cP.height-dz-58
T=c("ScrollingFrame",{Name="Page",BackgroundTransparency=1,Position=b(0,dz),Size=d(1,-4,0,dA),CanvasSize=d(),AutomaticCanvasSize=du~=5 and aA.Y or aA.None,ScrollingDirection=aX.Y,ScrollingEnabled=du~=1,ScrollBarThickness=du~=1 and 3 or 0,ScrollBarImageTransparency=.5,ZIndex=5},cY)
g(T,{ScrollBarImageColor3="Glyph"})
dr=dh[du](T,dA)
if not dw then
T.Position=d(dy+dx,0,0,dz)
local dB=T
ds(dB,1)
ax(h.Move.Time*.7,function()
if dB.Parent then
ds(dB,0,h.Hover)end end)
ad(T,h.Move,{Position=b(0,dz)})end
for dB,dC in ab(dq)do
local dD=dB==du
local dE=dD and"TextPrimary"or"TextMuted"
if dC.Icon then
dt(dC.Icon,dC.Icon:IsA"TextLabel"and"TextColor3"or"ImageColor3",dE)end
if dC.Label then
dt(dC.Label,"TextColor3",dE)end end
dp:SetTarget(k+(du-1)*dp.length)
if dw then
dp:Snap()end end
local function du()
c6:ClearAllChildren()
c7:ClearAllChildren()
aL(dq)
local dv=cP.kind=="side"
local function dw(dx,dy)
local dz=c3(c6,"Close",dx-15,dy-15,30,30,function()
e:CloseCustomize()end)
for dA,dB in ab{45,-45}do
local dC=g(c("Frame",{AnchorPoint=ac(.5,.5),Position=ag(.5,.5),Size=b(13,2),Rotation=dB,ZIndex=9},dz),{BackgroundColor3="TextPrimary"})
am(dC,1)end end
if cP.header>0 then
c1(c6,"Customize",20,k+4,9,240,"TextPrimary",{Bold=true,Height=24})
c1(c6,"Tap any part of your menu to paint it",12,k+4,33,320,"TextMuted",{Height=16})
dw(cP.width-k-15,30)elseif dv then
dw(cP.width-k-15,27)end
local dx=cP.width-k*2-(dv and 40 or 0)
local dy=dx/#E
local dz,dA=cP.header+(cP.header>0 and 0 or 8),cP.tabs-(cP.header>0 and 0 or 8)
local dB=c("Frame",{Name="Lens",BackgroundTransparency=1,Position=b(k,dz),Size=b(dy,dA),ZIndex=5},c6)
local dC=bn(dB,f.TabRadius,5,true,true)
dp=bK(dB,dC,{Axis="X",Width=dy,MaxStretch=26,StretchPerSpeed=.04,Squash=3,PressX=4,PressY=2})
for dD,dE in ab(E)do
local dF=c("TextButton",{Name=dE.Name,BackgroundTransparency=1,Position=b(k+(dD-1)*dy,dz),Size=b(dy,dA),ZIndex=8},c6)
local dG={Icon=dE.Icon and H(dF,dE.Icon,19,9,"TextMuted")}
if not dE.Icon then
dG.Icon=c1(dF,"Aa",16,0,0,40,"TextMuted",{Align=aq.Center,Bold=true,Height=20,Z=9})
dG.Icon.AnchorPoint=ac(.5,.5)end
if dG.Icon then
dG.Icon.Position=d(.5,0,dv and.5 or 0,dv and 0 or 17)end
if not(dv and dG.Icon)then
dG.Label=c1(dF,dE.Name,12,0,0,dy,"TextMuted",{Align=aq.Center,Bold=true,Z=9})
dG.Label.Position=dG.Icon and b(0,dA-21)or d(0,0,.5,-9)end
dq[dD]=dG
dF.MouseButton1Down:Connect(function()
dp:SetPressed(true)end)
dF.MouseButton1Up:Connect(function()
dp:SetPressed(false)end)
dF.MouseLeave:Connect(function()
dp:SetPressed(false)end)
dF.MouseButton1Click:Connect(function()
if V==dD then
return end
at"Tab"
cO(dD)end)end
local function dD(dE,dF,dG,dH)
c1(c3(c7,dE,k+dF,6,dG,38,dH),dE,13,0,0,dG,"TextPrimary",{Bold=true,Align=aq.Center,Height=38,Z=9})end
dD("Undo",0,62,function()
local dE=table.remove(S)
if dE then
cV(dE)end end)
dD("Surprise me",70,110,function()
cT()
local dE=a.Copy(a.Current)
dE.name,dE.mine=nil,true
local dF,dG=math.random(),(math.random()<.5 and-1 or 1)*(.06+math.random()*.14)
local dH=math.random()<.2
local dI,dJ=dH and.12+math.random()*.2 or.55+math.random()*.4,dH and.97 or.4+math.random()*.6
local dK=(dF+.42+math.random()*.2)%1
dE.paint={Window={angle=45*math.random(0,7),stops={{color=Color3.fromHSV(dF,dI,dJ),position=0},{color=Color3.fromHSV((dF+dG)%1,dI,dJ*.92),position=1}}},Accent={angle=0,stops={{color=Color3.fromHSV(dK,dH and.85 or.62,dH and.8 or 1),position=0},{color=Color3.fromHSV((dK+.07)%1,dH and.75 or.5,dH and.92 or 1),position=1}}}}
cV(dE)end)
local dE=ai(124,cP.width-k*2-188)
local dF=c("TextButton",{Name="Done",BackgroundColor3=m,AnchorPoint=ac(1,0),Position=d(1,-k,0,6),Size=b(dE,38),ZIndex=8},c7)
ao.Corner(dF,10,"ButtonCorner",9)
a.Hairline(dF)
g(c("UIGradient",{},dF),{Color=a7})
c1(dF,"Done",13,0,0,dE,aO,{Bold=true,Align=aq.Center,Height=38,Z=9})
dF.MouseButton1Click:Connect(function()
at"Close"
e:CloseCustomize()end)end
function cE(dv)
local dw,dx=a_(),ca()
local dy,dz=K.Size.X.Offset,K.Size.Y.Offset
local dA=af(dz,560,640)
local dB=ai(dw.X*.96/(dy+j+i),dw.Y*f.ViewportFill/ae(dz,dA))
local dC=ai(a.Scale(),dB)
local dD=aN.TouchEnabled and not aN.KeyboardEnabled
local dE,dF,dG
if dB>=(dD and.78 or.6)then
local dH=(dw.X-(dy+j+i)*dC)/2
dE={kind="wide",width=i,height=dA,header=60,tabs=50,scale=dC,at=ac(dH+(dy+j+i/2)*dC,dw.Y/2)}
dF,dG=ac(dH+dy*dC/2,dw.Y/2),dC elseif dw.X>dw.Y then
local dH,dI=af(ah(dw.X*.45),300,400),ai(dw.Y-24,560)
local dJ,dK=dw.X-dH-36,dw.Y-dx-12
dE={kind="side",width=dH,height=dI,header=0,tabs=46,scale=1,at=ac(dw.X-12-dH/2,dw.Y/2)}
dG=ai(dJ/dy,dK/dz)
dF=ac(12+dJ/2,dx+dK/2)else
local dH,dI=ai(dw.X-16,460),af(ah(dw.Y*.56),380,520)
local dJ=dw.Y-dx-dI-24
dE={kind="tall",width=dH,height=dI,header=0,tabs=58,scale=1,at=ac(dw.X/2,dw.Y-8-dI/2)}
dG=ai((dw.X-20)/dy,dJ/dz)
dF=ac(dw.X/2,dx+4+dJ/2)end
local dH=not cP or cP.kind~=dE.kind or cP.width~=dE.width or cP.height~=dE.height
cP=dE
cW.Size=b(dE.width,dE.height)
local dI,dJ,dK=b(dF.X,dF.Y),b(dE.at.X,dE.at.Y),dv and h.Now or h.Move
if dv then
K.Position,L.Scale,cW.Position,cX.Scale=dI,dG,dJ,dE.scale else
cW.Position,cX.Scale=dJ+(dE.kind=="tall"and b(0,60)or b(60,0)),dE.scale*.94 end
ad(K,dK,{Position=dI})
ad(L,dK,{Scale=dG})
ad(cW,dK,{Position=dJ})
ad(cX,dK,{Scale=dE.scale})
if dH then
du()
cO(V or N,nil,true)end end
I.Customizing={Place=function(dv)
cE(dv)
if Z then
task.defer(function()
if not _ then
df(Z)end end)end end,Show=cO,Refresh=function()
if U then
U(true)end end,Corner=function(dv)
cZ.Corner.CornerRadius=aC(0,dv)
c_(dv)
cZ.Edge.SliceScale=a.EdgeScale(dv)end,Close=function(dv)
if _ then
return end
_=true
I.Customizing,U=nil,function()end
if W then
W:Disconnect()
W=nil
cQ()end
if dr then
dr()end
for dw,dx in ab(cD)do
dx:Disconnect()end
if X then
X=nil
a.Save()end
c8:Destroy()
c9:Destroy()
local dw=I:FitScale()
local dx=I.Phone and I.RestAt or I.KeepInReach(R,dw)
if dv then
I.CustomizeHome=nil
ad(K,h.Now,{Position=dx})
ad(L,h.Now,{Scale=dw})
K.Position,L.Scale=dx,dw
cW:Destroy()
return end
local dy=ad(K,h.Move,{Position=dx})
I.GoingHome=dy
ax(h.Move.Time+.1,function()
if I.Customizing or I.GoingHome~=dy then
return end
I.CustomizeHome=nil
if I:FitScale()~=dw or I.Phone and I.RestAt~=dx then
M:_rescale()end end)
ad(L,h.Move,{Scale=dw})
ad(cX,h.Exit,{Scale=cX.Scale*.9})
ad(cW,h.Exit,{Position=cW.Position+(cP.kind=="tall"and b(0,cP.height+40)or b(cP.width+60,0))})
ax(h.Exit.Time,function()
cW:Destroy()end)end}
V=F(P)
if Q and a.PartNamed[Q]then
O=Q end
at"Open"
cE(false)
c9.Visible=false
ax(h.Move.Time,function()
if not _ and V==1 then
df(dg(O))end end)end end end
function a.CustomizeSign(i,j)
local k=aH(i,"palette",nil,17,j)
if k then
k.Position,k.ScaleType=ag(.5,.5),Enum.ScaleType.Stretch
return g(k,{ImageColor3="TextPrimary"})end
for l=-1,1 do
am(g(c("Frame",{AnchorPoint=ac(.5,.5),Position=d(.5,l*6,.5,l==0 and-3 or 2),Size=b(5,5),ZIndex=j},i),{BackgroundColor3=l==0 and"TextPrimary"or"Accent"}),3)end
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
function az:AddPalette(i,j)
j=j or{}
local k=self:NextOrder()
local l=self:Control({Type="Palette",Text=j.Text or"Accent Gradient"},i,j,e.Options)
l.Tooltip=j.Tooltip or"Change the accent"
self:Mount(function()
local m=c("Frame",{Name="Palette",BackgroundTransparency=1,Size=d(1,0,0,42),LayoutOrder=k,Visible=l.Visible})
g(ar(m,{Name="Label",Text=l.Text,FontFace=aw,TextSize=13,Size=d(1,0,0,18)}),{TextColor3="TextSecondary"})
local n=c("TextButton",{Name="Ramp",AnchorPoint=ac(0,1),Position=d(0,0,1,0),Size=d(1,0,0,20),BackgroundColor3=as(1,1,1),ZIndex=2},m)
ao.Bind(c("UICorner",{},n),b7)
g(c("UIGradient",{},n),{Color=a7})
local o=g(ao.Border(n,.6),{Color="Rim"})
n.MouseEnter:Connect(function()
ad(o,h.Hover,{Transparency=.25})
at"Hover"end)
n.MouseLeave:Connect(function()
ad(o,h.Leave,{Transparency=.6})end)
n.MouseButton1Click:Connect(function()
l:Open()end)
bO(n,function()
return l:_says()end,self.W)
m.Parent,l.Holder=self.Frame,m end,l)
function l:Open()
e:OpenCustomize("Paint","Accent")end
return l end
local function cD(i,j)
cl()
local k=a.Load()
a.Relist()
if j and rawget(aT,j)and not(k and k.mine)then
k={base=j,paint={},set={},name=j}
i.Theme=j end
if k then
a.Current=k
local l,m=a.Resolve(k)
a.Painted=m
for n,o in pairs(l)do
aa[n]=o end end
b4()
bE()
if i.ActiveLoading then
bj()end end
local function cE(i,j,k,l)
local m=c("ScreenGui",{Name="FishyUI",ResetOnSpawn=false,IgnoreGuiInset=true,ClipToDeviceSafeArea=false,ZIndexBehavior=Enum.ZIndexBehavior.Sibling,DisplayOrder=l and 1000 or 100})
local n=c("Frame",{Name=j,BackgroundTransparency=1,AnchorPoint=ac(.5,.5),Visible=false,ZIndex=1},m)
local o=c("UIScale",{Scale=1},n)
bv(n,22,"ShadowTransparency",0)
local p=c("Frame",{Name="Main",Size=ag(1,1),ClipsDescendants=true,ZIndex=1},n)
local q=ce(p,k,50,true)
local r=cd(p,k)
i.Swing=a.Swing(q.Edge)
i.ScreenGui,i.Holder,i.Scale,i.Main=m,n,o,p
local s=c("Frame",{Name="Overlay",BackgroundTransparency=1,Size=ag(1,1),ZIndex=150},n)
local t=c("TextButton",{Name="Scrim",BackgroundTransparency=1,Position=b(-4000,-4000),Size=d(1,8000,1,8000),Visible=false,ZIndex=1},s)
i.Overlay=s
local u={}
function i:OpenPopup(v,w,x,y)
y=y or 1
i:ClosePopup(y)
v.ZIndex=9+y
i:HideTooltip()
v.Parent=s
if not v:FindFirstChild"PopupCatcher"then
c("TextButton",{Name="PopupCatcher",BackgroundTransparency=1,Size=ag(1,1),ZIndex=0},v)end
t.Visible=true
aj(u,{Frame=v,OnClose=w,Stays=x})end
function i:ClosePopup(v)
while#u>=(v or 1)do
local w=table.remove(u)
t.Visible=#u>0
if w.OnClose then
w.OnClose()else
w.Frame:Destroy()end end end
function i.Beside(v)
if u[1]and not u[#u].Stays then
i:ClosePopup(v==true and 1 or#u)end end
t.MouseButton1Click:Connect(i.Beside)
t.MouseButton2Click:Connect(i.Beside)
function i:ToLocal(v)
return(v-n.AbsolutePosition)/o.Scale end
local function v(w)
local x=i:ToLocal(m.AbsolutePosition)
local y=x+a_()/o.Scale
if w then
return x.X,x.Y,y.X,y.Y end
return ae(0,x.X),ae(0,x.Y),ai(n.Size.X.Offset,y.X),ai(n.Size.Y.Offset,y.Y)end
function i:PlacePopup(w,x,y,z,A)
local B=i:ToLocal(x.AbsolutePosition)
local C=x.AbsoluteSize/o.Scale
local D=w.Size.X.Offset
local E,F,G,H=v()
if A and H-ae(F,f.PageHeaderHeight)>=z+16 then
F=ae(F,f.PageHeaderHeight)end
local I=D>=C.X-1 and B.X or(B.X+C.X-D)
local J=f.PagePadding
I=ai(af(I,E+J,ae(E+J,G-D-J)),ae(G-D-J,J))
local K=B.Y+C.Y+y
if K+z>H-8 and B.Y-y-z>F+8 then
w.AnchorPoint=ac(0,1)
w.Position=b(I,ae(F+z+8,ai(B.Y-y,H-8)))else
w.AnchorPoint=ac(0,0)
w.Position=b(I,ai(af(K,F+8,ae(F+8,H-z-8)),ae(H,z+16)-z-8))end
return H-8-K end
local w,x,y,z
local function A()
w=c("Frame",{Name="Tooltip",Size=b(0,0),AutomaticSize=aA.XY,Visible=false,ZIndex=50},s)
local B=bx(w,8,20)
B.Edge.Position,B.Edge.Size=b(-9,-6),d(1,18,1,12)
aR(w,9,6,9,6)
x=g(ar(w,{FontFace=aw,TextSize=12,TextWrapped=true,TextTruncate=aK.None,AutomaticSize=aA.Y,ZIndex=51}),{TextColor3="TextSecondary"})
y=c("UIScale",{Scale=1},w)
z=cr{{w,"BackgroundTransparency","PopupClear"},{B.Border,"Transparency","BorderTransparency"},{B.Edge,"ImageTransparency",a.EdgeClear},{x,"TextTransparency"}}end
local B,C,D=nil,0,0
function i:ShowTooltip(E,F)
B=E
C+=1
local G=C
ax(os.clock()-D<.3 and.05 or.35,function()
if G~=C or B~=E or not E.Parent or next(b1)then
return end
if u[1]and not E:IsDescendantOf(u[#u].Frame)then
return end
if not w then
A()end
x.Text=F
local H=ai(240,aD(F,12,av.GothamMedium)*1.05+2)
x.Size=b(H,0)
local I=i:ToLocal(E.AbsolutePosition)
local J=E.AbsoluteSize/o.Scale
local K,L,M=v(not E:IsDescendantOf(n))
local N=I.Y+J.Y+6
local O=N+12+b9(F,12,H)+8>i:ToLocal(m.AbsolutePosition+a_()).Y
w.AnchorPoint=ac(0,O and 1 or 0)
w.Position=b(af(I.X,K+8,ae(K+8,M-H-26)),O and I.Y-6 or N)
if i.Slim and(E==i.SearchButton or E:IsDescendantOf(i.Sidebar))then
w.AnchorPoint,w.Position=ac(0,.5),b(f.SidebarWidth+4,I.Y+J.Y/2)end
if not w.Visible then
y.Scale=.92
z(0)end
w.Visible=true
z(1,h.Hover)
ad(y,h.Enter,{Scale=1})end)end
function i:HideTooltip(E)
if E and not(B and(E==B or B:IsDescendantOf(E)))then
return end
B=nil
C+=1
if not w or not w.Visible then
return end
local F=C
D=os.clock()
z(0,h.Exit)
ad(y,h.Exit,{Scale=.95})
ax(h.Exit.Time,function()
if F==C then
w.Visible=false end end)end
return m,n,o,p,q,r end
function e:CreateWindow(i)
local j=i and i.Size~=nil
i=aZ({Title="",Footer="",Icon=nil,Position=b(6,6),Size=b(760,600),AutoShow=true,Center=true,AlwaysOnTop=false,CornerRadius=14,NotifySide="Right",ShowCustomCursor=true,ToggleKeybind=Enum.KeyCode.RightControl,Brand="Fishy Studios",Theme=nil,ThemeSelect=nil,Blur=false,Bubble=true,Satellites=false,Profile=nil,BubbleText=nil},i)
self.CornerRadius=i.CornerRadius
self.NotifySide=i.NotifySide
self.ShowCustomCursor=i.ShowCustomCursor
self.ToggleKeybind=i.ToggleKeybind
cD(self,i.Theme)
i.OwnCornerRadius=i.CornerRadius
i.CornerRadius=a.Current.set.WindowCorner or i.CornerRadius
self.CornerRadius=i.CornerRadius
local k={AlwaysOnTop=i.AlwaysOnTop,Tabs={},ActiveTab=nil,OnTabOrderChanged=nil,OnThemeChanged=nil}
local l={Info=i,Window=k,Found={}}
self.Window=k
local m=bc()
local n=e.IsMobile and ai(m.X,m.Y)<f.PhoneUnder
a.SizeSet=j and not n
l.Phone,l.Flat=n,n
l.Shape=n and(m.X>m.Y and"side"or"up")or"desk"
local o=not n and not i.DisableSearch
f.HeaderButtons=(o or i.DisableSearch)and 2 or 3
if e.IsMobile then
f.TabHeight,f.SubHeight,f.SearchHeight=38,28,36
bB.TabLens.Height,bB.Slot.Height=f.TabHeight,f.TabHeight end
if n then
f.SidebarWidth,f.HeaderButton,f.PageHeaderHeight,f.FooterHeight,f.PagePadding=172,36,48,0,10 end
f.HeaderReserve=f.PagePadding+f.HeaderButtons*f.HeaderButton+(n and 8 or 14)
local p=bc()
local q=ac(i.Size.X.Scale*p.X+i.Size.X.Offset,i.Size.Y.Scale*p.Y+i.Size.Y.Offset)
q=ac(ae(q.X,f.MinWindow.X),ae(q.Y,f.MinWindow.Y))
local r,s,t,u,v,w=cE(l,"Window",i.CornerRadius,i.AlwaysOnTop)
local x=self.ScreenGui
if x then
self:OnUnload(function()
x:Destroy()end)end
self.ScreenGui=r
s.Position=i.Center and ag(.5,.5)or(i.Position+b(q.X/2,q.Y/2))
s.Size=b(q.X,q.Y)
local y=c("Frame",{Name="BrandHeader",BackgroundTransparency=1,Position=b(f.SidebarInset+6,10),Size=d(0,f.SidebarWidth-f.SidebarInset*2,0,f.BrandHeight-14),ZIndex=6},u)
local z,A=i.Brand~="",i.Title~=""and i.Title or"FishyUI"
local B=i.Icon and aH(y,i.Icon,nil,28,6)
local C=B and 37 or 0
if B then
B.Position=d(0,12,.5,0)
if B.ImageRectSize.X>0 then
g(B,{ImageColor3="Accent"})end end
local D=g(ar(y,{Name="Title",Text=A,TextSize=16,AnchorPoint=ac(0,.5),Position=d(0,C,.5,z and-9 or 0),Size=d(1,-C,0,20),ZIndex=6}),{TextColor3="TextPrimary"})
local E
if z then
E=g(ar(y,{Name="Brand",Text=i.Brand,FontFace=aw,TextSize=11,AnchorPoint=ac(0,.5),Position=d(0,C,.5,10),Size=d(1,-C,0,14),ZIndex=6}),{TextColor3="TextMuted"})end
local F=f.PageHeaderHeight+2-f.SidebarPad
if o then
F+=f.SearchHeight+3 end
local G=c("ScrollingFrame",{Name="Sidebar",BackgroundTransparency=1,Position=b(f.SidebarInset-f.SidebarPad,F),CanvasSize=d(),ScrollBarThickness=0,ScrollingDirection=aX.Y,ZIndex=5},u)
aR(G,f.SidebarPad,f.SidebarPad,f.SidebarPad,f.SidebarPad)
local H=g(c("Frame",{Name="SidePlate",Position=b(8,8),Size=d(0,f.SidebarWidth-8,1,-16),ZIndex=1},u),{BackgroundColor3=cK"Sidebar",BackgroundTransparency=function()
return a.Painted.Sidebar and.2 or 1-aa.CardFill*.84 end})
ao.Corner(H,10,"CardCorner",12)
g(c("UIGradient",{},H),a8("Sidebar",90))
local I=c("Frame",{Name="Content",BackgroundTransparency=1,Position=b(f.SidebarWidth,0),Size=d(1,-f.SidebarWidth,1,-f.FooterHeight),ClipsDescendants=true,ZIndex=5},u)
local J=c("Frame",{Name="DragLayer",BackgroundTransparency=1,Size=ag(1,1),ZIndex=100},s)
l.Sidebar,l.Content,l.DragLayer=G,I,J
local K=g(ar(u,{Name="Footer",Text=i.Footer,FontFace=aw,TextSize=11,AnchorPoint=ac(0,1),Visible=not n,ZIndex=15}),{TextColor3="TextMuted"})
local L
local function M()
if n then
return end
local N=f.SidebarWidth-f.SidebarInset*2-12
if L then
N=f.SidebarWidth-74 end
local O=aD(K.Text,11,av.GothamMedium)<=N
K.TextXAlignment=O and aq.Left or aq.Center
K.Position=O and d(0,f.SidebarInset+6,1,-14)or d(0,f.SidebarWidth,1,0)
K.Size=O and b(N,18)or d(1,-f.SidebarWidth-30,0,f.FooterHeight)
I.Size=d(1,-f.SidebarWidth,1,O and-15 or-f.FooterHeight)
G.Size=d(0,f.SidebarWidth-8,1,-F-(O and K.Text~=""and f.FooterHeight+6 or 8))
K.Visible=not(L and O)
if L then
L(O and K.Text or"")end
if l.FadeTabs then
l.FadeTabs()end end
M()
local N
function k:SetProfile(O)
if n then
return end
if N then
N:Destroy()end
N,L=nil,nil
if not O then
return M()end
O=al(O)=="table"and O or{}
local P=a6.LocalPlayer
local Q=ap(O.Name or P and P.DisplayName or"Player")
local R=g(c("Frame",{Name="Profile",AnchorPoint=ac(0,1),Position=d(0,f.SidebarInset+2,1,-14),BackgroundTransparency=.94,ZIndex=15},u),{BackgroundColor3="LensTint"})
am(R,10)
bd(R,10,18)
local S=g(c("Frame",{Name="Face",AnchorPoint=ac(.5,.5),Position=d(0,18,.5,0),Size=b(26,26),BackgroundTransparency=.86,ZIndex=16},R),{BackgroundColor3="LensTint"})
am(S,13)
g(ar(S,{Text=a.Initial(Q),TextSize=13,TextXAlignment=aq.Center,TextTruncate=aK.None,Size=ag(1,1),ZIndex=16},true),{TextColor3="TextPrimary"})
local T=bT(O.Image)or not O.Image and P and"rbxthumb://type=AvatarHeadShot&id="..P.UserId.."&w=48&h=48"
if T then
am(c("ImageLabel",{Name="Picture",BackgroundTransparency=1,Image=T,Size=ag(1,1),ZIndex=17},S),13)end
local U=g(ar(R,{Name="Title",Text=Q,TextSize=13,AnchorPoint=ac(0,.5),Size=d(1,-46,0,16),ZIndex=16}),{TextColor3="TextPrimary"})
local V=g(ar(R,{Name="Footer",FontFace=aw,TextSize=11,Position=b(38,21),Size=d(1,-46,0,14),ZIndex=16}),{TextColor3="TextMuted"})
N=R
function L(W)
local X,Y=f.SidebarWidth<104,ap(O.Text or W)
R.Size=b(X and 36 or f.SidebarWidth-20,X and 36 or 40)
V.Text,V.Visible,U.Visible=Y,Y~=""and not X,not X
U.Position=d(0,38,.5,Y~=""and-8 or 0)
G.Size=d(0,f.SidebarWidth-8,1,-F-(X and 53 or 57))end
M()end
local O=e.IsMobile and 34 or f.ResizeGrip
local P=c("TextButton",{Name="ResizeGrip",BackgroundTransparency=1,AnchorPoint=ac(1,1),Position=d(1,-2,1,-2),Size=b(O,O),Visible=not n and i.Resizable~=false,ZIndex=25},u)
local Q={}
for R,S in ab{{center=ac(9.5,9.5),size=ac(9,1.5),rotation=45},{center=ac(10.75,13),size=ac(5,1.5),rotation=0},{center=ac(13,10.75),size=ac(1.5,5),rotation=0}}do
aj(Q,g(c("Frame",{AnchorPoint=ac(.5,.5),Position=b(O-f.ResizeGrip+S.center.X,O-f.ResizeGrip+S.center.Y),Size=b(S.size.X,S.size.Y),Rotation=S.rotation,BackgroundTransparency=.35,ZIndex=26},P),{BackgroundColor3="Glyph"}))end
local R,S
local function T(U)
for V,W in ab(Q)do
ad(W,h.Hover,{BackgroundColor3=U and aa.Accent or aa.Glyph,BackgroundTransparency=U and 0 or.35})end end
P.MouseEnter:Connect(function()
T(true)end)
P.MouseLeave:Connect(function()
if not R then
T(false)end end)
P.InputBegan:Connect(function(U)
if not aP(U)or l.Customizing then
return end
R=true
T(true)
local V,W,X,Y=U.Position,s.Position,s.Size.X.Offset,s.Size.Y.Offset
aV(U,function(Z)
local _=t.Scale
local cO=a_()
local cP=Z-V
local cQ=af(X+cP.X/_,f.MinWindow.X,ae(f.MinWindow.X,cO.X*f.ViewportFill/_))
local cR=af(Y+cP.Y/_,f.MinWindow.Y,ae(f.MinWindow.Y,cO.Y*f.ViewportFill/_))
s.Size=b(cQ,cR)
s.Position=l.KeepInReach(d(W.X.Scale,W.X.Offset+(cQ-X)*_/2,W.Y.Scale,W.Y.Offset+(cR-Y)*_/2),_)end,function()
R,S=false,t.Scale
T(false)end)end)
local function U(V)
local W,X=a_(),s.Size
return(f.HeaderReserve+f.Grip-X.X.Offset)*V,W.X-(f.SidebarInset+8+f.Grip)*V,n and 6 or af(W.Y-X.Y.Offset*V,0,ca()),W.Y-(y.Position.Y.Offset+30)*V end
local function V(W,X)
local Y=a_()
return W.X.Scale*Y.X+W.X.Offset-s.Size.X.Offset*X/2,W.Y.Scale*Y.Y+W.Y.Offset-s.Size.Y.Offset*X/2 end
function l.KeepInReach(W,X)
local Y,Z=V(W,X)
local _,cO,cP,cQ=U(X)
return W+b(ae(_,ai(Y,cO))-Y,ae(cP,ai(Z,cQ))-Z)end
local W={Whole=true,x=0,y=0,vx=0,vy=0}
local function X(Y,Z,_)
W.x,W.y,W.vx,W.vy=s.Position.X.Offset,s.Position.Y.Offset,Z.X,Z.Y
W.to,W.stiffness,W.seen=Y,_,s.Position
an.Wake(W)end
function W:Step(Y)
if s.Position~=self.seen then
return false end
local Z=self.to
self.x,self.vx=an.Solve(self.x,self.vx,Z.X.Offset,self.stiffness,1,Y)
self.y,self.vy=an.Solve(self.y,self.vy,Z.Y.Offset,self.stiffness,1,Y)
local _=ak(self.x-Z.X.Offset)+ak(self.y-Z.Y.Offset)>.4 or ak(self.vx)+ak(self.vy)>6
self.seen=_ and d(Z.X.Scale,ah(self.x+.5),Z.Y.Scale,ah(self.y+.5))or Z
s.Position=self.seen
return _ end
local function Y(Z,_)
return _*(1-math.exp(-Z/(_*2.5)))end
local Z
local function _(cO,cP)
local cQ=V(s.Position,t.Scale)
local cR,cS=U(t.Scale)
if cQ<cR-12 or cQ>cS+12 then
if k.ActiveTab then
return l.EnterPill(cQ<cR and"Left"or"Right",cO)end end
cP=ac(af(cP.X,-750,750),af(cP.Y,-750,750))
local cT=l.KeepInReach(s.Position+b(cP.X*.08,cP.Y*.08),t.Scale)
cT=d(cT.X.Scale,ah(cT.X.Offset+.5),cT.Y.Scale,ah(cT.Y.Offset+.5))
Z,l.RestAt=cT,cT
X(cT,cP,au.Glide)end
local cO
local function cP(cQ,cR,cS)
cO=cQ
aV(cQ,function(cT)
if cO==cQ then
cR(cT)end end,function(cT)
if cO==cQ then
cS(cT)end end)end
function l:BindDrag(cQ)
cQ.InputBegan:Connect(function(cR)
if not aP(cR)or l.Customizing or e.CantDragForced then
return end
if l.GoingHome then
l.GoingHome:Cancel()end
if l.Shape=="up"then
return l.PullSheet(cR)end
W.seen=nil
local cS,cT=cR.Position,s.Position
local cU,cV=V(cT,t.Scale)
local cW,cX,cY,cZ=U(t.Scale)
cY,cZ=ai(cY,cV)-cV,ae(cZ,cV)-cV
local c_,c0=false,cS
cP(cR,function(c1)
local c2=c1-cS
l.Swing(0,(c1.X-c0.X)*9+(c1.Y-c0.Y)*5)
c0=c1
c_=c_ or c2.Magnitude>2
local c3=af(c2.Y,cY,cZ)
c3+=math.sign(c2.Y-c3)*Y(ak(c2.Y-c3),24)
s.Position=cT+b(c2.X,c3)end,function(c1)
if c_ then
_(cT,c1)end end)end)end
y.Active=true
l:BindDrag(y)
local cQ,cR=1,nil
function l.PullSheet(cS)
W.seen=nil
local cT=l.RestAt or s.Position
local cU,cV=cS.Position.Y-s.Position.Y.Offset+cT.Y.Offset,0
cP(cS,function(cW)
cV=cW.Y-cU
s.Position=cT+b(0,cV>0 and cV or-Y(-cV,10))end,function(cW)
if cW.Y>-200 and(cV>90 or cV>12 and cW.Y>700)then
l.AfterPour=function()
s.Position=cT end
e:Toggle(false)elseif cV~=0 then
X(cT,cW,au.Move)end end)end
function l.Arrange()
if not n then
return end
cO,l.AfterPour=nil,nil
local cS=a_()
local cT=cS.Y>cS.X
local cU=cT and"up"or"side"
if l.Shape~=cU then
l:ClosePopup()end
l.Shape=cU
if cT then
cQ=af((cS.X-12)/322,.95,1.25)
local cV,cW=ai(cS.X-12,540),ai(cS.Y*.72,640)
s.Size=b(ah(cV/cQ),ah(cW/cQ))
s.Position=d(.5,0,1,-ah(cW/2)-4)else
cQ=af((cS.X-16)/636,.9,1.25)
local cV,cW=ai(cS.X-16,820),ai(cS.Y-12,540)
s.Size=b(ah(cV/cQ),ah(cW/cQ))
s.Position=l.KeepInReach(Z or ag(.5,.5),l:FitScale())end
l.RestAt=s.Position
t.Scale=l:FitScale()
y.Visible=not cT
local cV=0
if cT then
local cW=60
G.Position,G.Size=d(0,6,1,-cW-8),d(1,-12,0,cW+4)
G.ScrollingDirection=aX.X
H.Position,H.Size=d(0,6,1,-cW-6),d(1,-12,0,cW)
I.Position,I.Size=b(0,8),d(1,0,1,-cW-18)
if not cR then
cR=g(c("Frame",{Name="Grabber",AnchorPoint=ac(.5,0),Position=d(.5,0,0,6),Size=b(34,4),BackgroundTransparency=.5,ZIndex=22},u),{BackgroundColor3="Rim"})
am(cR,2)end else
local cW=bp.TopbarInset
local cX,cY=(cS.X-s.Size.X.Offset*cQ)/2,(cS.Y-s.Size.Y.Offset*cQ)/2
local cZ=if cW.Min.X>cX+20 then ae(0,(cW.Max.Y-cY)/cQ-8)else 0
local c_=f.BrandHeight+2+cZ
y.Position=b(f.SidebarInset+6,12+cZ)
G.Position,G.Size=b(8,c_-f.SidebarPad),d(0,f.SidebarWidth-8,1,-c_-8+f.SidebarPad)
G.ScrollingDirection=aX.Y
H.Position,H.Size=b(8,8),d(0,f.SidebarWidth-8,1,-16)
I.Position,I.Size=b(f.SidebarWidth,0),d(1,-f.SidebarWidth,1,0)
cV=ae(0,math.ceil((cW.Min.X-cX)/cQ)-f.SidebarWidth-f.PagePadding)end
l.TitleIndent=cV
if cR then
cR.Visible=cT end
for cW,cX in ab{l.MinimizeButton,l.CustomizeButton,l.SearchButton or nil}do
cX.Position=d(1,cX.Position.X.Offset,0,cT and 14 or 6)end
l.HeaderKey.Position=d(1,-10,0,cT and 17 or 9)
if l.ArrangeTabs then
l.ArrangeTabs()end
l.AskAgain()end
local cS=g(c("Frame",{Name="HeaderKey",AnchorPoint=ac(1,0),Position=d(1,-f.PagePadding,0,15),Size=b(f.HeaderButtons*f.HeaderButton,30),BackgroundTransparency=.88,ZIndex=19},u),{BackgroundColor3="LensTint"})
am(cS,10)
g(c("UIStroke",{Transparency=.7},cS),{Color="Rim"})
bd(cS,10,19)
for cT=1,f.HeaderButtons-1 do
g(c("Frame",{Name="Split",Position=d(cT/f.HeaderButtons,0,0,8),Size=d(0,1,1,-16),BackgroundTransparency=.8,ZIndex=20},cS),{BackgroundColor3="Rim"})end
l.HeaderKey=cS
local cT=ci(u,"Minimize",0)
local cU=g(c("Frame",{Name="Bar",AnchorPoint=ac(.5,.5),Position=ag(.5,.5),Size=b(11,2),ZIndex=21},cT),{BackgroundColor3="TextPrimary"})
am(cU,1)
cT.MouseEnter:Connect(function()
ad(cU,h.Hover,{Size=b(13,2)})end)
cT.MouseLeave:Connect(function()
ad(cU,h.Leave,{Size=b(11,2)})end)
cT.MouseButton1Click:Connect(function()
e:Toggle(false)end)
local cV=ci(u,"Customize",1)
a.CustomizeSign(cV,21)
cV.MouseButton1Click:Connect(function()
e:OpenCustomize()end)
local cW,cX=not i.DisableSearch and not o and ci(u,"Search",2),nil
if o then
cW=g(c("TextButton",{Name="Search",Position=b(f.SidebarInset+4,F-f.SearchHeight-5),Size=b(f.SidebarWidth-24,f.SearchHeight),ZIndex=9},u),{BackgroundColor3="Field",BackgroundTransparency=cg})
am(cW,f.TabRadius)
local cY=g(c("UIStroke",{ApplyStrokeMode=a3.Border,Transparency=.78},cW),{Color=bG})
cX=g(ar(cW,{Name="Hint",Text="Find a tab or setting",FontFace=aw,TextSize=12,Position=b(f.LabelX-4,0),Size=d(1,-(f.LabelX+4),1,0),ZIndex=10}),{TextColor3="TextMuted"})
cW.MouseEnter:Connect(function()
ad(cY,h.Hover,{Transparency=.5})end)
cW.MouseLeave:Connect(function()
ad(cY,h.Leave,{Transparency=.78})end)
cW.MouseButton1Click:Connect(function()
at"Press"end)
bO(cW,function()
return l.Slim and"Find a tab or setting"end,l)end
local cY=cW and aH(cW,"search",nil,15,21)
if cY then
cY.Position=o and d(0,f.RailX-4,.5,0)or ag(.5,.5)
g(cY,{ImageColor3="TextPrimary"})end
l.MinimizeButton,l.CustomizeButton,l.SearchButton=cT,cV,cW
if i.UnlockMouseWhileOpen then
cT.Modal=true end
function l:OnThemeChanged()
l.FadeTabs()end
self.Tabs,self.Dialogues={},{}
local cZ=getmetatable(self).__index
setmetatable(self,{__index=function(c_,c0)
if c0~="KeybindFrame"and c0~="KeybindMenu"and c0~="KeybindContainer"or c_.Unloaded then
return cZ(c_,c0)end
aU.KeybindFrame(r)
return rawget(c_,c0)end})
local c_,c0=q,nil
local function c1()
local c2=s.Size
if n or c2.X.Scale~=0 or c2.Y.Scale~=0 then
return end
if c0 and c2~=c0 then
c_=ac(c2.X.Offset,c2.Y.Offset)end
local c3,c4=a.Scale(),a_()*f.ViewportFill
local c5=if c3>1 and not e.IsMobile then c3 else ai(c3,e.IsMobile and 1 or c3*.85)
local c6=af(ai(c4.X/c_.X,c4.Y/c_.Y),c5,c3)
local function c7(c8)
return af(ah(c4[c8]/c6),ai(f.MinWindow[c8],c_[c8]),c_[c8])end
c0=b(c7"X",c7"Y")
if c2~=c0 then
s.Size=c0 end end
function l:FitScale()
if n then
return cQ*ai(1,e.DPIScale)end
local c2=a_()
local c3=s.Size
return ai(S or a.Scale(),ae(.4,ai(c2.X*f.ViewportFill/c3.X.Offset,c2.Y*f.ViewportFill/c3.Y.Offset)))end
function k:_rescale()
S=nil
l.Arrange()
c1()
if l.Customizing then
return l.Customizing.Place(true)end
local c2=l:FitScale()
local c3=if n then l.RestAt else l.KeepInReach(l.CustomizeHome or s.Position,c2)
ad(t,h.Now,{Scale=c2})
ad(s,h.Now,{Position=c3})
t.Scale,s.Position=c2,c3 end
ay.Start()
aU.Tabs(l)
aU.Pill(l)
if cW then
aU.Search(l,cW)end
aU.Dialog(l)
l.Pods={}
l.OpenAttachments=function()end
l.PinControl=function()end
aU.Customize(l)
l.OpenCursors=function()end
bR,bS=nil,nil
bU(r)
if not i.Center and not n then
c1()
s.Position=i.Position+b(s.Size.X.Offset*l:FitScale()/2,s.Size.Y.Offset*l:FitScale()/2)end
k:_rescale()
local c2=a.Scale()
local function c3()
bR,bS=nil,nil
k:_rescale()
l.OnViewportChanged()
if c2~=a.Scale()then
c2=a.Scale()
e:_rescaleRest()end end
local c4=bZ.CurrentCamera
if c4 then
e:GiveSignal(c4:GetPropertyChangedSignal"ViewportSize":Connect(c3))end
e:GiveSignal(r:GetPropertyChangedSignal"AbsoluteSize":Connect(c3))
if n then
e:GiveSignal(bp:GetPropertyChangedSignal"TopbarInset":Connect(c3))end
e:GiveSignal(aN.InputBegan:Connect(function(c5)
if not e.PlayerActed and s.Visible and aP(c5)then
local c6,c7,c8=c5.Position,s.AbsolutePosition,s.AbsoluteSize
e.PlayerActed=c6.X>=c7.X and c6.Y>=c7.Y and c6.X<=c7.X+c8.X and c6.Y<=c7.Y+c8.Y end
if e.Window~=k or aN:GetFocusedTextBox()then
return end
if c5.KeyCode==Enum.KeyCode.F and l.OpenSearch and not l.Listening and aN:IsKeyDown(Enum.KeyCode.LeftControl)then
l:OpenSearch()end
local c6=cJ(e.ToggleKeybind)
if c6 and c5.KeyCode==c6 and not l.Listening then
e:Toggle()end end))
local c5
function k:SetCornerRadius(c6)
e.CornerRadius=c6
v.Corner.CornerRadius=aC(0,c6)
v.Edge.SliceScale=a.EdgeScale(c6)
w(c6)
if c5 then
c5.UICorner.CornerRadius=aC(0,c6)end
if l.Customizing then
l.Customizing.Corner(c6)end end
function k:SetFooter(c6)
K.Text=c6
M()end
local function c6()
D.Text=l.Slim and(B and""or a.Initial(A))or A end
function k:SetTitle(c7)
A=c7
c6()
l.RetitlePill(c7)end
k.ChangeTitle=k.SetTitle
function k:Toggle(c7)
e:Toggle(c7)end
local c7=f.SidebarWidth
function k:GetSidebarWidth()
return f.SidebarWidth end
function k:IsSidebarCompacted()
return l.Slim==true end
function k:SetCompact(c8)
k:SetSidebarWidth(c8 and 0 or c7)end
function k:SetSidebarWidth(c8)
if n then
return end
local c9=c8<104
if c9 then
c8=56 else
c8=ah(af(c8,148,ae(148,s.Size.X.Offset-392)))
c7=c8 end
f.SidebarWidth=c8
y.Size=b(c8-f.SidebarInset*2,f.BrandHeight-14)
H.Size,I.Position=d(0,c8-8,1,-16),b(c8,0)
M()
l.Slim,l.Flat=c9,c9
c6()
D.Position=d(0,c9 and 8 or C,.5,z and not c9 and-9 or 0)
if B then
B.Position=d(0,c9 and 14 or 12,.5,0)end
if E then
E.Visible=not c9 end
if cX then
cX.Visible,cW.Size=not c9,b(c8-24,f.SearchHeight)end
l.SlimTabs()end
function k:SetBackgroundImage(c8)
if not c5 then
c5=c("ImageLabel",{Name="Picture",BackgroundTransparency=1,Size=ag(1,1),ScaleType=Enum.ScaleType.Crop,ImageTransparency=.7,ZIndex=1},u)
am(c5,e.CornerRadius)end
c5.Image=bT(c8)or""end
if(i.BackgroundImage or"")~=""then
k:SetBackgroundImage(i.BackgroundImage)end
function k:SetAnimations()end
function k:SetSnapping()end
function k:SetAlwaysOnTop(c8)
k.AlwaysOnTop=c8
r.DisplayOrder=c8 and 1000 or 100 end
k._W=l
k.Holder=s
k.Main,k.MainFrame=u,s
function k:ShowSetup(c8)
if c8 then
c8()else
e:Toggle(true)end end
if i.Profile then
k:SetProfile(i.Profile)end
if i.Compact or i.SidebarCompacted then
k:SetCompact(true)end
if i.Font then
e[al(i.Font)=="string"and"SetFontFamily"or"SetFont"](e,i.Font)end
if i.AutoShow then
e:Toggle(true)end
return k end
function aU.Tabs(i)
local j,k,l,m,n=i.Window,i.Sidebar,i.Content,i.DragLayer,i.Scale
local o=f.SidebarPad
local p
local q={}
local r=false
local function s(t)
if not r then
return t end
local u,v={},{}
for w,x in ab(t)do
if not x.Group then
aj(u,x)elseif not v[x.Group]then
v[x.Group]=true
for y,z in ab(t)do
if z.Group==x.Group then
aj(u,z)end end end end
return u end
local function t()
q=s(q)
local u={}
for v,w in ab(q)do
if w.Visible then
aj(u,w)end end
return u end
local function u(v,w,x)
aI(v,w)
w.Rank=x
local y=#v+1
for z=#v,1,-1 do
if v[z].Rank>x then
y=z end end
aj(v,y,w)end
local v=c("Frame",{Name="Indicator",BackgroundTransparency=1,Size=d(1,0,0,f.TabHeight),Visible=false,ZIndex=6},k)
local w=g(c("Frame",{Name="Body",AnchorPoint=ac(.5,.5),Position=ag(.5,.5),BackgroundTransparency=.93,ZIndex=5},v),{BackgroundColor3="LensTint"})
am(w,f.TabRadius)
bd(w,f.TabRadius,8)
local x=bn(w,f.TabRadius,6)
x.AnchorPoint,x.Position=ac(.5,0),ag(.5,0)
local y=e.IsMobile and 28 or 24
bJ(x,7,y,y,y/4+1).Position=d(0,f.RailX,.5,0)
local z,A=b5(x,8,"TextSecondary")
A.Visible=false
local B=bK(v,w,bB.TabLens)
local C,D,E=B.Render,B.Snap,aG()
local function F()
local G=0
for H,I in ab(j.Tabs)do
if not(p and p.tab==I)then
G+=I.Mover.drawer end end
G=ah(G+.5)
B.length=f.TabHeight+G
E(x,"Size",d(1,0,1,-G))end
function B.Render()
F()
C()end
function B:Snap()
F()
D(self)end
B:SetTarget(function()
local G=j.ActiveTab
if not G then
return 0 end
return if p and p.tab==G then G.SlotY else G.Entry.Position.Y.Offset end)
local function G()
local H=j.ActiveTab
local I=H~=nil and H.Visible and i.Shape~="up"
if v.Visible~=I then
v.Visible=I end end
local H,I,J
local function K()
if J then
return end
local L=c("Frame",{Name="DropSlot",BackgroundTransparency=1,Size=d(1,0,0,f.TabHeight),ZIndex=5},k)
H=g(c("Frame",{AnchorPoint=ac(.5,.5),Position=ag(.5,.5),Size=ag(1,1),BackgroundTransparency=1,ZIndex=5},L),{BackgroundColor3="LensTint"})
am(H,f.TabRadius)
I=g(c("UIStroke",{Transparency=1},H),{Color="Rim"})
J=bK(L,H,bB.Slot)
J:SetTarget(function()
return p and p.tab.SlotY or 0 end)end
local function L(M)
if not M.Open or#M.Sections==0 then
return 0 end
return f.DrawerPadTop+#M.Sections*f.SubHeight+f.DrawerPadBottom end
local function M(N)
return f.DrawerPadTop+(N-1)*f.SubHeight+(f.SubHeight-f.BeadHeight)/2 end
local function N(O)
local P={Whole=true,at=0,speed=0,to=0,drawer=0,pace=0,drawerTo=0}
function P:Step(Q)
if p and p.tab==O then
return false end
self.at,self.speed=an.Solve(self.at,self.speed,self.to,au.Move,1,Q)
self.drawer,self.pace=an.Solve(self.drawer,self.pace,self.drawerTo,au.Move,1,Q)
if ak(self.at-self.to)+ak(self.drawer-self.drawerTo)>.3 or ak(self.speed)+ak(self.pace)>6 then
return true end
self.at,self.speed,self.drawer,self.pace=self.to,0,self.drawerTo,0
return false end
local Q=aG()
function P:Render()
if p and p.tab==O then
return end
local R=ah(self.at+.5)
if i.Shape=="up"then
return Q(O.Entry,"Position",b(R,0))end
Q(O.Entry,"Position",d(.5,0,0,R))
if not O.Drawer then
return end
local S=ah(self.drawer+.5)
Q(O.Drawer,"Size",d(1,0,0,S))
Q(O.Entry,"Size",d(1,0,0,f.TabHeight+S))end
function P:Go(R,S,T)
self.to,self.drawerTo=R,S
if T and(self.at~=R or self.drawer~=S)then
return an.Wake(self)end
self.at,self.speed,self.drawer,self.pace=R,0,S,0 end
function P:Fresh()
Q=aG()end
return P end
local function O(P,Q)
if not r or i.Shape=="up"or P.Group==(Q and Q.Group)then
return 0 end
if i.Slim or i.Phone then
return Q and f.GroupLine or 0 end
if not P.Group then
return f.GroupLine end
return f.GroupHeight+(Q and 4 or 0)end
local P={}
local function Q(R,S)
for T,U in pairs(P)do
if not R[T]then
U.Entry.Visible,U.Fresh=false,true end end
for T,U in pairs(R)do
local V=P[T]
if not V then
V={Fresh=true,Entry=g(ar(k,{Name="Heading",FontFace=aw,TextSize=11,AnchorPoint=ac(.5,0),Size=d(1,-22,0,f.GroupHeight),ZIndex=10}),{TextColor3="TextMuted"})}
V.Mover=N(V)
P[T]=V end
local W=al(T)=="string"and not i.Slim and not i.Phone
if not W and not V.Line then
V.Line=g(c("Frame",{Name="Line",AnchorPoint=ac(0,.5),Position=ag(0,.5),Size=d(1,0,0,1),BackgroundTransparency=.85,ZIndex=10},V.Entry),{BackgroundColor3="Rim"})end
V.Entry.Text=W and T or""
if V.Line then
V.Line.Visible=not W end
local X=S and not V.Fresh
V.Mover:Go(W and U-f.GroupHeight or U-ah((f.GroupHeight+f.GroupLine+f.TabGap)/2),0,X)
if not X then
V.Mover:Render()end
V.Fresh,V.Entry.Visible=false,true end end
local R=nil
local S=g(c("Frame",{Name="More",AnchorPoint=ac(0,1),Visible=false,ZIndex=14},i.Main),{BackgroundColor3=function()
return a.WindowFoot():Lerp(aa.Deep,aa.CardFill*.84)end})
ao.Corner(S,10,"CardCorner",12)
c("UIGradient",{Rotation=90,Transparency=aY(0,1,.7,.12,1,0)},S)
local T=aG()
function i.FadeTabs()
local U,V=k.Position.Y.Offset,k.Size.Y.Offset
local W=i.Shape~="up"and R and R+o-(i.Holder.Size.Y.Offset+V-o)-k.CanvasPosition.Y/n.Scale or 0
local X=W>1 and not a.Painted.Sidebar and a.Foot.BackgroundTransparency()~=1
T(S,"Visible",X)
if not X then
return end
T(S,"BackgroundTransparency",1-ai(1,math.ceil(W/4)/6))
T(S,"Position",d(0,8,1,U+V))
T(S,"Size",b(f.SidebarWidth-8,34))end
k:GetPropertyChangedSignal"CanvasPosition":Connect(function()
i.FadeTabs()end)
i.Holder:GetPropertyChangedSignal"Size":Connect(function()
i.FadeTabs()end)
local U
local V=0
local function W(X,Y)
local Z=i.Holder.Size.X.Offset+k.Size.X.Offset-o*2
local _=#j.Tabs
V=ah(_<=5 and Z/ae(1,_)or ae(56,Z/5.5))
for cO,cP in ab(Y or j.Tabs)do
cP.SlotY=(cO-1)*V
cP.Entry.AnchorPoint,cP.Entry.Size=Vector2.zero,d(0,V,1,0)
cP.Mover:Go(cP.SlotY,0,X)
if not X then
cP.Mover:Render()end end
k.CanvasSize=b(_*V+o*2,0)
R=_*V
local cO=table.find(Y or j.Tabs,j.ActiveTab)
if not cO then
if U then
U.Visible=false end
return end
if not U then
U=bJ(k,5,44,27)end
U.Visible=true
local cP={Position=b(ah((cO-.5)*V),19)}
if X then
ad(U,h.Move,cP)else
U.Position=cP.Position end
if p then
return end
local cQ={CanvasPosition=ac(af((cO-.5)*V-Z/2,0,ae(0,_*V-Z))*n.Scale,0)}
if X then
ad(k,h.Move,cQ)else
k.CanvasPosition=cQ.CanvasPosition end end
local function X(Y,Z)
if i.Shape=="up"then
if r then
Q{}end
i.FadeTabs()
return W(Y,Z)end
local _,cO,cP=0,nil,{}
for cQ,cR in ab(Z or j.Tabs)do
local cS=O(cR,cO)
if cS>0 then
cP[cR.Group or cR]=_+cS end
_+=cS
cO=cR
local cT,cU=cR.Mover,L(cR)
cR.SlotY=_
if cT.to~=_ or cT.drawerTo~=cU or not Y then
cT:Go(_,cU,Y)
if not Y then
cT:Render()end end
_+=f.TabHeight+cU+f.TabGap end
local cQ=ae(0,_-f.TabGap)
if cQ~=R then
R=cQ
k.CanvasSize=b(0,cQ+o*2)end
if r then
Q(cP,Y)end
local cR=j.ActiveTab
local cS=cR~=nil and#cR.Sections>0 and not i.Flat and not(p and p.tab==cR)
if A.Visible~=cS then
A.Visible=cS end
if cS then
z(cR.Open,not Y)end
if Y then
B:Wake(.7)else
B:Snap()end
i.FadeTabs()end
local function Y(Z)
local _,cO=Z.Badge,Z.Tag
local cP=i.Shape=="up"
local cQ=cP or i.Slim
local cR=_ and _~=true and not cQ and ap(_)
local cS=cR and af(math.ceil(aD(cR,10,av.GothamBold)*1.08)+12,18,64)or 0
if not cP then
Z.Label.Size=d(1,-(f.LabelX+ae(i.Phone and 20 or 28,cS+16)),1,0)end
if not _ then
if cO then
cO.Visible=false end
return end
if not cO then
cO=g(ar(Z.Button,{Name="Badge",TextSize=10,TextXAlignment=aq.Center,ZIndex=12}),{TextColor3=bl,BackgroundColor3="Accent"})
Z.Tag,Z.TagCorner=cO,am(cO,6)end
cO.Text,cO.BackgroundTransparency=cR or"",cR and.82 or 0
Z.TagCorner.CornerRadius=aC(0,cR and 6 or 2)
cO.AnchorPoint=cR and ac(1,.5)or ac(.5,.5)
cO.Size=cR and b(cS,16)or b(6,6)
cO.Position=if cR then d(1,-8,.5,0)elseif cP then d(.5,11,0,11)elseif i.Slim then d(0,f.RailX+10,.5,-9)else d(1,-16,.5,0)
cO.Visible=Z~=j.ActiveTab end
local function Z(_,cO)
local cP=_==j.ActiveTab
local function cQ(cR,cS,cT)
if not cO or cR[cS]~=cT then
ad(cR,h.Hover,{[cS]=cT})end end
cQ(_.Label,"TextColor3",cP and aa.TextPrimary or aa.TextSecondary)
_.Label.FontFace=cP and aB.Bold or aB.Medium
cQ(_.Mark,_.MarkColor,cP and aO()or aa.Glyph)
if _.MarkLine then
cQ(_.MarkLine,"Transparency",cP and 1 or.35)end
if _.Tag then
Y(_)end
cQ(_.Button,"BackgroundTransparency",1)end
local function _(cO)
cO.Open=true
cO.EffectToken+=1
local cP=cO.EffectToken
cO.BuildDrawer()
for cQ,cR in ab(cO.Sections)do
local cS=cR.Label
cS.TextTransparency=1
cS.Position=b(f.LabelX+8,0)
ax(.06+cQ*.035,function()
if cO.EffectToken~=cP then
return end
ad(cS,h.Enter,{TextTransparency=0,Position=b(f.LabelX,0)})end)end end
local function cO(cP)
cP.Open=false
cP.EffectToken+=1
if not cP.Bead then
return end
for cQ,cR in ab(cP.Sections)do
ad(cR.Label,h.Exit,{TextTransparency=1,Position=b(f.LabelX,0)})end end
local cP={Whole=true,at=0,speed=0,lag=0,lagSpeed=0,strip={},put=aG()}
local function cQ(cR,cS,cT)
local cU,cV=i.Shape=="up",i.Holder.Size.Y.Offset+l.Size.Y.Offset
if cU~=cP.flat then
cP:Finish()end
cP.flat,cP.full=cU,cU and i.Holder.Size.X.Offset or cV
local cW,cX,cY=cP.strip,nil,false
for cZ,c_ in ab(cW)do
if c_.Tab==cS then
cX,cY=c_.At,true
table.remove(cW,cZ)
break end end
if not cX then
local cZ=cT>0 and cR or cS
cX=cT*(cU and cP.full or ai(cV,cZ and cZ.Tall or cV))end
for cZ,c_ in ab(cW)do
c_.At-=cX end
if cR then
aj(cW,{Tab=cR,At=-cX})end
cP.new,cP.way,cP.at=cS,cT,cP.at+cX
cP.lag,cP.lagSpeed=cY and 0 or 1,0
if#cW<2 then
cP.put=aG()end
cP:Render()
an.Wake(cP)end
function cP:Step(cR)
self.at,self.speed=an.Solve(self.at,self.speed,0,au.Move,1,cR)
self.lag,self.lagSpeed=an.Solve(self.lag,self.lagSpeed,0,au.Glide,1,cR)
if ak(self.at)>.4 or self.lag>.01 or ak(self.speed)>8 then
return true end
self.at,self.speed,self.lag,self.lagSpeed=0,0,0,0
return false end
function cP:Place(cR,cS,cT,cU)
local cV=self.put
cV(cR.Page,"Position",self.flat and b(cS,0)or b(0,cS))
if self.flat or i.Phone or not cR.Left or not cT then
return end
cV(cR.Left,"Position",b(0,cT))
cV(cR.Right,"Position",d(.5,f.ColumnGap/2,0,cU))end
function cP:Render()
if not self.new then
return end
local cR,cS=ah(self.at+.5),self.way*self.lag
self:Place(self.new,cR,ah(cS*14+.5),ah(cS*40+.5))
for cT=#self.strip,1,-1 do
local cU=self.strip[cT]
if ak(cR+cU.At)>=self.full-1 or self.at==0 then
cU.Tab.Page.Visible=false
self:Place(cU.Tab,0,0,0)
table.remove(self.strip,cT)else
self:Place(cU.Tab,cR+cU.At)end end end
function cP:Finish()
self.at,self.speed,self.lag,self.lagSpeed=0,0,0,0
self:Render()end
local function cR(cS,cT,cU)
local cV=cS.ActiveSection
if cV==cT then
return end
cS.ActiveSection=cT
if not cS.Bead then
return end
if cV then
ad(cV.Label,h.Hover,{TextColor3=aa.TextMuted})end
cS.Bead:SetTarget(M(cT.Index))
if cU then
cT.Label.TextColor3=aa.TextPrimary
cS.Bead:Snap()else
ad(cT.Label,h.Hover,{TextColor3=aa.TextPrimary})end end
local function cS()
local cT=k.CanvasPosition
return(i.Shape=="up"and cT.X or cT.Y)/n.Scale end
local function cT(cU)
local cV=k.Position
if i.Shape=="up"then
return ac(cV.X.Offset+o+cU-cS(),i.Holder.Size.Y.Offset+cV.Y.Offset+o)end
return ac(cV.X.Offset+o,cV.Y.Offset+o+cU-cS())end
local function cU(cV)
if not J then
return end
if cV then
J:Snap()end
ad(H,cV and h.Enter or h.Exit,{BackgroundTransparency=cV and.94 or 1})
ad(I,cV and h.Enter or h.Exit,{Transparency=cV and.55 or 1})end
local function cV(cW,cX)
local cY,cZ=0,nil
for c_,c0 in ab(cX)do
cY+=O(c0,cZ)
cZ=c0
local c1=if i.Shape=="up"then V else f.TabHeight+f.TabGap+L(c0)
if cW<cY+c1/2 then
return c_ end
cY+=c1 end
return#cX+1 end
local function cW(cX,cY,cZ)
if not r then
return cY end
local c_,c0
for c1,c2 in ab(cZ)do
if cX.Group and c2.Group==cX.Group then
c_,c0=c_ or c1,c1 end end
if c_ then
return af(cY,c_,c0+1)end
while cZ[cY-1]and cZ[cY]and cZ[cY].Group and cZ[cY].Group==cZ[cY-1].Group do
cY+=1 end
return cY end
local cX={Whole=true,x=0,y=0,vx=0,vy=0}
function cX:Step(cY)
local cZ=p
if not cZ then
return false end
local c_,c0=cZ.tab,i.Shape=="up"
if cZ.releasing then
local c1=cT(c_.SlotY)
self.x,self.vx=an.Solve(self.x,self.vx,c1.X,au.Move,1,cY)
self.y,self.vy=an.Solve(self.y,self.vy,c1.Y,au.Move,1,cY)
if ak(c1.X-self.x)+ak(c1.Y-self.y)>.4 or ak(self.vx)+ak(self.vy)>8 then
return true end
cZ.releasing()
return false end
self.x,self.y=cZ.start.X+cZ.dx,cZ.start.Y+cZ.dy
local c1=k.Position
local c2=c0 and i.Holder.Size.X.Offset+k.Size.X.Offset or i.Holder.Size.Y.Offset+k.Size.Y.Offset
c2-=o*2
local c3=(c0 and self.x-c1.X.Offset or self.y-c1.Y.Offset)-o
local c4,c5=c0 and V or f.TabHeight,ae(0,(R or 0)-c2)
local c6=if c3<16 then c3-16 elseif c3+c4>c2-16 then c3+c4-c2+16 else 0
local c7=cS()
local c8=af(c7+af(c6*12,-520,520)*cY,0,c5)
local c9=c6~=0 and ak(c8-c7)>.01
if c9 then
k.CanvasPosition=(c0 and ac(c8,0)or ac(0,c8))*n.Scale end
local da=c0 and ak(cZ.dy)>90 or not c0 and self.x-c1.X.Offset>144
local db=table.clone(cZ.first)
aI(db,c_)
local dc=da and cZ.slot0 or cW(c_,cV(c3+c8,db),db)
if dc~=cZ.slot then
cZ.slot=dc
aj(db,dc,c_)
cZ.order=db
X(true,db)
at"Tick"end
return c9 end
function cX:Render()
if not p then
return end
p.tab.Entry.Position=b(ah(self.x+p.width/2+.5),ah(self.y+.5))
B:Wake(.1)
if J then
J:Wake(.1)end end
local function cY(cZ)
if p then
return end
i:ClosePopup()
i:HideTooltip()
local c_,c0=i.Shape=="up",cZ.Open
if c0 then
cZ.Open=false
cZ.EffectToken+=1 end
if cZ.Bead then
for c1,c2 in ab(cZ.Sections)do
c2.Label.TextTransparency=1 end end
local c1=cT(c_ and cZ.Entry.Position.X.Offset or cZ.Entry.Position.Y.Offset)
local c2=c_ and V or k.Size.X.Offset-o*2
p={tab=cZ,width=c2,wasOpen=c0,start=c1,dx=0,dy=0,first=table.clone(j.Tabs),order=j.Tabs,began=os.clock()}
p.slot0=table.find(j.Tabs,cZ)
p.slot=p.slot0
cX.x,cX.y,cX.vx,cX.vy=c1.X,c1.Y,0,0
cZ.Entry.Parent,cZ.Entry.AnchorPoint=m,ac(.5,0)
cZ.Entry.Size=b(c2,c_ and k.Size.Y.Offset-o*2 or f.TabHeight)
cZ.Drawer.Size=d(1,0,0,0)
cZ.Entry.Position=b(c1.X+c2/2,c1.Y)
cZ.EntryScale=cZ.EntryScale or c("UIScale",{Scale=1},cZ.Entry)
cZ.LiftShadow=cZ.LiftShadow or bv(cZ.Entry,14,1,8)
ad(cZ.EntryScale,h.Enter,{Scale=f.LiftScale})
ad(cZ.LiftShadow,h.Enter,{ImageTransparency=.35})
cZ.LiftRim=cZ.LiftRim or g(c("UIStroke",{ApplyStrokeMode=a3.Border,Transparency=1},cZ.Button),{Color="Rim"})
ad(cZ.LiftRim,h.Enter,{Transparency=.35})
ad(cZ.Label,h.Hover,{TextColor3=aa.TextPrimary})
ad(cZ.Mark,h.Hover,{[cZ.MarkColor]=aa.Accent})
cZ.Button.BackgroundColor3=bk(.3)
ad(cZ.Button,h.Press,{BackgroundTransparency=.04})
B:SetPressed(false)
k.ScrollingEnabled=false
if not c_ then
K()
if j.ActiveTab~=cZ then
cU(true)end end
at"Lift"
X(true)
an.Wake(cX)end
local function cZ(c_,c0,c1)
local c2=p
if not c2 then
return end
local c3=c2.tab
if c1 then
c2.order=c2.first
X(true,c2.order)end
local function c4()
if p~=c2 then
return end
p=nil
local c5=false
for c6,c7 in ab(c2.order)do
c5=c5 or j.Tabs[c6]~=c7 end
j.Tabs=c2.order
local c6=0
for c7,c8 in ab(q)do
if c8.Visible then
c6+=1
q[c7]=c2.order[c6]end end
c3.Entry.Parent,c3.Entry.AnchorPoint=k,i.Shape=="up"and Vector2.zero or ac(.5,0)
c3.Mover:Fresh()
c3.Mover:Go(c3.SlotY,0)
c3.Mover:Render()
ad(c3.EntryScale,h.Move,{Scale=1})
ad(c3.LiftShadow,h.Move,{ImageTransparency=1})
ad(c3.Button,h.Move,{BackgroundTransparency=1})
ax(h.Move.Time,function()
if not(p and p.tab==c3)then
c3.Button.BackgroundColor3=aa.LensTint end end)
ad(c3.LiftRim,h.Move,{Transparency=1})
cU(false)
k.ScrollingEnabled=true
if c2.wasOpen and j.ActiveTab==c3 and#c3.Sections>0 then
_(c3)end
X(not c_)
for c7,c8 in ab(j.Tabs)do
Z(c8)end
if not c5 then
return end
local c7=j:GetTabOrder()
if j.OnTabOrderChanged then
return task.spawn(j.OnTabOrderChanged,c7)end
aF.TabOrder[i.Info.Title]=c7
bL("TabOrder",i.Info.Title)end
if c_ then
return c4()end
if c2.releasing then
return end
c2.releasing=c4
c0=c0/n.Scale
cX.vx,cX.vy=af(c0.X,-900,900),af(c0.Y,-900,900)
at"Drop"
an.Wake(cX)end
i.EndTabDrag=function()
cZ(true)end
local c_=false
local function c0()
local c1=aF.TabOrder[i.Info.Title]
if c_ or al(c1)~="table"then
return end
c_=true
task.defer(function()
c_=false
if not e.Unloaded and not j.OnTabOrderChanged and not j.Ordered then
j:_order(c1)end end)end
local function c1(c2,c3,c4,c5)
if al(c2)=="table"then
return c2 end
return{Name=c2,Icon=c3,Description=c4,Order=c5}end
local function c2(c3)
c3.Own.Scope.hidden=true
if c3.ActiveSubTab then
c3.ActiveSubTab.Own.Scope.hidden=true end end
local function c3()
task.defer(function()
local c4=j.Tabs[1]
if c4 and not j.ActiveTab and not e.Unloaded then
c4:Show()end end)end
local function c4()
j.Tabs=t()
i.RefillPill()
G()
X(true)end
local function c5(c6,c7)
local c8,c9,da=c6.Own,nil,nil
c8:Mount(function()
local db=c("Frame",{Name="Columns",BackgroundTransparency=1,Size=d(1,0,0,0),AutomaticSize=aA.Y,LayoutOrder=2},not c6.ParentTab and c6.Frame or nil)
local function dc(dd)
local de=c("Frame",{Name=dd,BackgroundTransparency=1,AutomaticSize=aA.Y},db)
c("UIListLayout",{Padding=aC(0,f.ColumnGap),SortOrder=Enum.SortOrder.LayoutOrder},de)
return de end
c9,da=dc"Left",dc"Right"
c6.Columns,c6.Left,c6.Right,c6.Sides=db,c9,da,{c9,da}
i.ArrangeColumns(c6)end)
c6.Groupboxes={}
local function db(dc)
local dd=dc==2 or al(dc)=="string"and dc:lower()=="right"
return function()
return dd and da or c9 end end
local function dc(dd,de,df,dg,dh,di)
return{Side=dd,Name=de,IconName=df,Visible=dg,Collapsed=dh,DisableCollapsing=di}end
function c6:AddGroupbox(dd)
local de=cC(i,c8,db(dd.Side),c6:NextOrder(),dd,c6.Groupboxes)
c7(de.Name,de)
return de end
function c6:AddLeftGroupbox(...)
return c6:AddGroupbox(dc(1,...))end
function c6:AddRightGroupbox(...)
return c6:AddGroupbox(dc(2,...))end
function c6:AddTabbox(dd)
dd=dd or{}
local de=b6(i,c8,db(dd.Side),c6:NextOrder(),dd)
local df=c7(dd.Name or"Tabbox",de)
if dd.Name then
return de end
local dg,dh=de.AddTab,de.Relist
local function di()
local dj={}
for dk,dl in ab(de.Tabs)do
if dl.Visible then
aj(dj,dl.Name)end end
df.Title=table.concat(dj," / ")
if df.Label then
df.Label.Text=df.Title end end
function de.Relist()
di()
dh()end
function de:AddTab(...)
local dj,dk=dg(de,...)
di()
return dj,dk end
return de end
function c6:AddLeftTabbox(dd)
return c6:AddTabbox{Side=1,Name=dd}end
function c6:AddRightTabbox(dd)
return c6:AddTabbox{Side=2,Name=dd}end
local dd,de
local function df(dg)
local function dh()
return if dd.IsNormal then bl()else aa.Warning end
if not de then
if dg.Visible==false then
return end
local di=c("Frame",{Name="WarningBox",Size=d(1,0,0,0),AutomaticSize=aA.Y,LayoutOrder=1,Visible=false},c6.Frame)
g(bI(di,f.CardRadius),{Color=dh,Transparency=function()
return.6 end})
local dj=c("Frame",{BackgroundTransparency=1,Size=d(1,0,0,0),AutomaticSize=aA.Y},di)
aR(dj,52,11,14,12)
a1(dj,2)
local dk=g(c("Frame",{Name="Tile",BackgroundTransparency=.8,Position=b(12,12),Size=b(28,28),ZIndex=3},di),{BackgroundColor3=dh})
am(dk,8)
de={Box=di,Tile=dk}
de.Title=g(ar(dj,{TextSize=14,Size=d(1,0,0,18),LayoutOrder=1}),{TextColor3="TextPrimary"})
de.Text=g(ar(dj,{FontFace=aw,TextSize=13,RichText=true,TextWrapped=true,TextTruncate=aK.None,TextYAlignment=Enum.TextYAlignment.Top,Size=d(1,0,0,0),AutomaticSize=aA.Y,LayoutOrder=2}),{TextColor3="TextSecondary"})end
local di=if dg.IsNormal then"info"else"triangle-alert"
if de.Name~=di then
de.Name=di
if de.Sign then
de.Sign:Destroy()end
de.Sign=aH(de.Tile,di,nil,17,4)
if de.Sign then
de.Sign.Position=ag(.5,.5)
g(de.Sign,{ImageColor3=dh})else
de.Sign=g(ar(de.Tile,{Text=dg.IsNormal and"i"or"!",TextSize=15,TextXAlignment=aq.Center,Size=ag(1,1),ZIndex=4}),{TextColor3=dh})end
de.Tile.BackgroundColor3=dh()
de.Box:FindFirstChildOfClass"UIStroke".Color=dh()end
de.Box.Visible=dg.Visible~=false
de.Title.Text=dg.Title or"Notice"
de.Text.Text=dg.Text or""end
function c6:UpdateWarningBox(dg)
local dh=dd~=nil
dd=aZ(dd or{},dg)
dd.Visible=(dg or{}).Visible
if c8.Built then
df(dd)elseif not dh then
c8:Mount(function()
df(dd)end)end end
function c6:SelectSection(dg)
for dh,di in ab(c6.Sections)do
if di.Name==dg then
c8:Build()
return c6:_select(di)end end end end
local function c6(c7,...)
local c8=c1(...)
local c9,da,db=ap(c8.Name or"Tab"),c8.Icon,c8.Description
i.EndTabDrag()
local dc=bN(i)
dc.Name=c9
local dd=bg(i,dc)
dc.Owner,dd.Own=dd,dc
dd.Name,dd.Description=c9,db
dd.Sections,dd.Open,dd.EffectToken,dd.SlotY={},false,0,0
local de=not c7 and c8.SubTabs==true
local function df()
return j.ActiveTab==dd end
local dg=c("Frame",{Name="Tab_"..c9,AnchorPoint=ac(.5,0),BackgroundTransparency=1,Size=d(1,0,0,f.TabHeight),ZIndex=10},k)
local dh=g(c("TextButton",{Name="Button",BackgroundTransparency=1,Size=d(1,0,0,f.TabHeight),ZIndex=10},dg),{BackgroundColor3="LensTint"})
am(dh,f.TabRadius)
local function di()
return df()and aO()or aa.Glyph end
dd.IconImage=aH(dh,da,c9,f.IconSize+2,11)
if dd.IconImage then
dd.IconImage.Position=d(0,f.RailX,.5,0)
g(dd.IconImage,{ImageColor3=di})
dd.Mark,dd.MarkColor=dd.IconImage,"ImageColor3"else
dd.MarkTile=c("Frame",{Name="Icon",AnchorPoint=ac(.5,.5),Position=d(0,f.RailX,.5,0),Size=b(17,17),BackgroundTransparency=1,ZIndex=11},dh)
am(dd.MarkTile,5)
dd.MarkLine=g(c("UIStroke",{Thickness=1.4},dd.MarkTile),{Color="Glyph",Transparency=function()
return df()and 1 or.35 end})
dd.Mark,dd.MarkColor=g(ar(dd.MarkTile,{Text=a.Initial(c9),TextSize=11,TextXAlignment=aq.Center,TextTruncate=aK.None,Size=ag(1,1),ZIndex=12},true),{TextColor3=di}),"TextColor3"end
dd.Label=g(ar(dh,{Name="Label",Text=c9,TextSize=14,Position=b(f.LabelX,0),Size=d(1,-(f.LabelX+28),1,0),ZIndex=11}),{TextColor3=function()
return df()and aa.TextPrimary or aa.TextSecondary end,FontFace=function()
return df()and aB.Bold or aB.Medium end})
local dj=c("Frame",{Name="Drawer",BackgroundTransparency=1,ClipsDescendants=true,Position=b(0,f.TabHeight),Size=d(1,0,0,0),ZIndex=10},dg)
dd.Entry,dd.Button,dd.Drawer=dg,dh,dj
dd.Fold=function()end
if(c8.Group or"")~=""then
dd.Group,r=ap(c8.Group),true end
function dd:SetBadge(dk)
dd.Badge=dk~=""and dk or nil
Y(dd)end
if c8.Badge then
dd:SetBadge(c8.Badge)end
local dk,dl
local dm,dn=0,nil
function dd:_info(dp,dq)
dc:Build()
if not dp then
local dr=dd.ActiveSubTab
dp,dq=dd.Name,dr and dr.Description or dd.Description end
local dr=dd.PageTitle
local ds=dq and dq~=""
dr.Text=dp
if i.Phone then
return i.PlaceTitle(dd)end
dr.Position=b(f.PagePadding+4,ds and 9 or 0)
dr.Size=d(1,-(f.PagePadding+f.HeaderReserve),0,ds and 24 or f.PageHeaderHeight)
if ds and not dn then
dn=g(ar(dr.Parent,{FontFace=aw,TextSize=12,Position=b(f.PagePadding+4,33),Size=d(1,-(f.PagePadding+f.HeaderReserve),0,16),ZIndex=6}),{TextColor3="TextMuted"})end
if dn then
dn.Text=ds and dq or""end end
dc:Mount(function()
dk=c("Frame",{Name="Page_"..c9,BackgroundTransparency=1,Size=ag(1,1),Visible=j.ActiveTab==dd,ZIndex=5})
local dp=c("Frame",{Name="Header",BackgroundTransparency=1,Active=true,Size=d(1,0,0,f.PageHeaderHeight),ZIndex=5},dk)
i:BindDrag(dp)
dd.PageTitle=g(ar(dp,{Name="Title",TextSize=20,ZIndex=6}),{TextColor3="TextPrimary"})
dd:_info()
dd.Page=dk
if c7=="Custom"then
dd.Container=c("Frame",{BackgroundTransparency=1,Position=b(0,f.PageHeaderHeight),Size=d(1,0,1,-f.PageHeaderHeight),ZIndex=5},dk)
return end
dl=c("ScrollingFrame",{Name="Scroller",BackgroundTransparency=1,Position=b(0,f.PageHeaderHeight),Size=d(1,-4,1,-f.PageHeaderHeight),CanvasSize=d(),AutomaticCanvasSize=aA.Y,ScrollBarThickness=3,ScrollBarImageTransparency=.6,ScrollingDirection=aX.Y,ZIndex=5},dk)
g(dl,{ScrollBarImageColor3="Glyph"})
aR(dl,f.PagePadding,2,f.PagePadding-4,14)
c("UIListLayout",{Padding=aC(0,f.ColumnGap),SortOrder=Enum.SortOrder.LayoutOrder},dl)
dd.Scroller,dd.Frame,dd.Container=dl,dl,dk
if c7 then
local dq=az.NewCard(dl,"KeyCard",2)
dd.Frame,dd.Container=dq,dq end
if c7 or de then
return end
local dq=g(c("Frame",{Name="Foot",AnchorPoint=ac(0,1),Position=ag(0,1),Size=d(1,-10,0,22),ZIndex=9},dk),a.Foot)
c("UIGradient",{Rotation=90,Transparency=aY(0,1,.5,.5,1,.05)},dq)
dl:GetPropertyChangedSignal"CanvasPosition":Connect(function()
if os.clock()<dm or#dd.Sections==0 then
return end
local dr,ds=dl.AbsolutePosition.Y,n.Scale
local dt=dd.Sections[1]
local du=dt.Box.Card.AbsolutePosition.Y
for dv,dw in ab(dd.Sections)do
local dx=if dw==dd.Sections[1]then du else dw.Box.Card.AbsolutePosition.Y
if(dx-dr)/ds<=48 and dx>=du then
dt,du=dw,dx end end
cR(dd,dt,false)end)end)
dc.Attach=function()
dk.Parent=l end
local function dp(dq)
ad(dl,h.Move,{CanvasPosition=ac(0,af(dl.CanvasPosition.Y+dq,0,ae(0,dl.AbsoluteCanvasSize.Y-dl.AbsoluteSize.Y)))})end
local function dq(dr)
dm=os.clock()+h.Move.Time+.05
dp(dr.Box.Card.AbsolutePosition.Y-dl.AbsolutePosition.Y-2*n.Scale)end
function dd:_reveal(dr,ds)
if not dr or not dl then
return end
local dt,du=dr.AbsolutePosition.Y-dl.AbsolutePosition.Y,dl.AbsoluteSize.Y
if dt<0 or dt+dr.AbsoluteSize.Y>du then
dp(dt-du*.3)end
if not ds then
return end
local dv=c("Frame",{Name="Mark",BackgroundTransparency=1,Position=b(-6,-3),Size=d(1,12,1,6),ZIndex=9},dr)
am(dv,8)
local dw=g(c("UIStroke",{Thickness=1.5,Transparency=1},dv),{Color="Accent"})
ad(dw,h.Enter,{Transparency=.1})
ax(1.2,function()
ad(dw,h.Move,{Transparency=1})end)
ax(1.2+h.Move.Time,function()
dv:Destroy()end)end
function dd:Show()
if p or dd.Destroyed then
return end
i.Beside(true)
i:HideTooltip()
if j.ActiveTab==dd then
if#dd.Sections>0 and not i.Flat then
if dd.Open then
cO(dd)else
_(dd)end
X(true)end
return end
local dr=j.ActiveTab
aM.Release()
if dr and rawget(dr,"Scroller")then
dr.Tall=f.PageHeaderHeight+dr.Scroller.AbsoluteCanvasSize.Y/n.Scale+10 end
dc:Open()
if dd.ActiveSubTab then
dd.ActiveSubTab.Own:Open()end
j.ActiveTab=dd
at"Tab"
for ds,dt in ab(j.Tabs)do
if dt~=dd and dt.Open then
cO(dt)end end
if dr then
c2(dr)end
G()
cQ(dr and dr.Host.Built and dr or nil,dd,dr and table.find(q,dd)<table.find(q,dr)and-1 or 1)
dk.Visible=true
if#dd.Sections>0 and not i.Flat then
_(dd)end
X(true)
if dr then
Z(dr)
i.Swing(0,cP.way*260)end
Z(dd)end
function dd:Hide()
if not df()then
return end
i.Beside(true)
c2(dd)
j.ActiveTab=nil
if dk then
dk.Visible=false end
aM.Release()
if dd.Open then
cO(dd)end
c4()
Z(dd)
c3()end
function dd:Update()
local dr=not dd.Off
if dr==dd.Visible and dr then
return end
i.EndTabDrag()
dd.Visible,dg.Visible=dr,dr
if not dr then
dd:Hide()
cP:Finish()end
if dd.Destroyed then
aI(q,dd)
if e.Tabs[c9]==dd then
e.Tabs[c9]=nil end end
c4()
c3()end
function dd:SetOrder(dr)
i.EndTabDrag()
u(q,dd,dr)
c4()end
dd:SetTooltip(c8.Tooltip)
dh.MouseEnter:Connect(function()
if j.ActiveTab~=dd and not p then
ad(dh,h.Hover,{BackgroundTransparency=.94})
ad(dd.Label,h.Hover,{TextColor3=aa.TextPrimary})end end)
dh.MouseLeave:Connect(function()
if p and p.tab==dd then
return end
ad(dh,h.Leave,{BackgroundTransparency=1})
if j.ActiveTab~=dd then
ad(dd.Label,h.Leave,{TextColor3=aa.TextSecondary})end
B:SetPressed(false)end)
dh.MouseButton1Down:Connect(function()
if j.ActiveTab==dd and not p then
B:SetPressed(true)end
dc:Build()end)
dh.MouseButton1Up:Connect(function()
B:SetPressed(false)end)
dh.MouseButton1Click:Connect(function()
if dd.SuppressClick then
dd.SuppressClick=false
return end
dd:Show()end)
dh.InputBegan:Connect(function(dr)
if not aP(dr)or p then
return end
dd.SuppressClick=false
local ds,dt=dr.UserInputType==aJ.Touch,dr.Position
local du,dv,dw=false,false,nil
local function dx()
if p or dv or e.Unloaded or#j.Tabs<2 or not dd.Visible then
return end
du,dd.SuppressClick=true,true
cY(dd)end
if ds then
dw=ax(f.DragHold,dx)end
aV(dr,function(dy)
local dz=dy-dt
if not du and not dv and dz.Magnitude>=f.DragSlop then
if ds then
dv=true else
dx()end end
if not du or not p or p.releasing then
return end
p.dx,p.dy=dz.X/n.Scale,dz.Y/n.Scale
an.Wake(cX)end,function(dy,dz)
if dw then
pcall(task.cancel,dw)end
if not du or not p then
return end
local dA=p.slot==p.slot0 and os.clock()-p.began<.25
cZ(dA,dy,dz)
if dA and not dz then
dd:Show()end end)end)
local function dr(ds)
local dt=c("TextButton",{Name="Sub_"..ds.Name,BackgroundTransparency=1,Position=b(0,f.DrawerPadTop+(ds.Index-1)*f.SubHeight),Size=d(1,0,0,f.SubHeight),ZIndex=11},dj)
ds.Label=g(ar(dt,{Name="Label",Text=ds.Title,FontFace=aw,TextSize=13,TextTransparency=dd.Open and 0 or 1,Position=b(f.LabelX,0),Size=d(1,-(f.LabelX+8),1,0),ZIndex=12}),{TextColor3=function()
return dd.ActiveSection==ds and aa.TextPrimary or aa.TextMuted end})
dt.MouseEnter:Connect(function()
if dd.ActiveSection~=ds then
ad(ds.Label,h.Hover,{TextColor3=aa.TextSecondary})end end)
dt.MouseLeave:Connect(function()
if dd.ActiveSection~=ds then
ad(ds.Label,h.Leave,{TextColor3=aa.TextMuted})end end)
dt.MouseButton1Click:Connect(function()
cR(dd,ds,false)
dq(ds)end)end
local function ds()
dd.Line=g(c("Frame",{Name="Line",BackgroundTransparency=.82,Position=b(f.RailX-1,f.DrawerPadTop+1),ZIndex=10},dj),{BackgroundColor3="LensTint"})
local dt=c("Frame",{Name="Bead",BackgroundTransparency=1,Position=b(f.RailX-2,0),Size=d(0,4,0,f.BeadHeight),ZIndex=11},dj)
local du=g(c("Frame",{AnchorPoint=ac(.5,.5),Position=ag(.5,.5),ZIndex=11},dt),{BackgroundColor3="Accent"})
a.Cells(du,1,3,12)
return dt,du end
local function dt()
dd.Line.Size=b(2,#dd.Sections*f.SubHeight-4)end
function dd.BuildDrawer()
if dd.Bead then
return end
local du,dv=ds()
dd.Bead=bK(du,dv,bB.Bead)
dt()
for dw,dx in ab(dd.Sections)do
dr(dx)end
if dd.ActiveSection then
dd.Bead:SetTarget(M(dd.ActiveSection.Index))
dd.Bead:Snap()end end
local du={}
local function dv()
if dd.Destroyed then
return end
local dw={}
for dx,dy in ab(du)do
if dy.Box.Visible then
aj(dw,dy)
dy.Index=#dw end end
dd.Sections=dw
if not table.find(dw,dd.ActiveSection)then
dd.ActiveSection=dw[1]end
if dd.Bead then
dj:ClearAllChildren()
dd.Bead=nil
if dd.Open then
dd.BuildDrawer()end end
if i.Shape~="up"then
X(true)end end
local function dw(dx,dy)
local dz=#dd.Sections+1
local dA={Name=dx,Title=dx,Index=dz,Box=dy}
aj(du,dA)
dd:Hold(dy)
function dy.Relist()
if dy.Destroyed then
aI(du,dA)end
dv()end
if not dy.Visible then
return dA end
aj(dd.Sections,dA)
if not dd.ActiveSection then
dd.ActiveSection=dA end
if dd.Bead then
dr(dA)
dt()end
if j.ActiveTab==dd and not dd.Open and not i.Flat then
dd.Open=true
dd.BuildDrawer()
for dB,dC in ab(dd.Sections)do
dC.Label.TextTransparency=0 end end
if i.Shape~="up"then
X(false)end
return dA end
function dd:_select(dx)
cR(dd,dx,false)
dq(dx)end
if c7=="Key"then
function dd:AddKeyBox(dx)
local dy={}
local dz=dd:AddInput(dy,{Placeholder="Key"})
e.Options[dy]=nil
dd:AddButton("Execute",function()
dx(dz.Value)end)end elseif de then
local dx=b6(i,dc,function()
return dl end,2,{},true)
dc:Mount(function()
dx.Track.Position,dx.Track.Size=b(f.PagePadding,f.PageHeaderHeight+2),d(1,-f.PagePadding*2,0,30)
dx.Track.Parent=dk
dl.Position,dl.Size=b(0,f.PageHeaderHeight+44),d(1,-4,1,-f.PageHeaderHeight-44)end)
dd:Hold(dx)
dd.SubTabs=dx.Tabs
function dx.Opened(dy,dz)
if dz then
dz.Own.Scope.hidden=true end
dd.ActiveSubTab=dy
if dd.Destroyed then
return end
if dy and not dc.Scope.hidden then
dy.Own:Open()end
if not dc.Built then
return end
dl.CanvasPosition=Vector2.zero
dd:_info()end
function dd:AddSubTab(...)
local dy,dz=c1(...),bN(i)
local dA=dx:AddTab(dy.Name or"Tab",dy.Icon)
dz.Name,dz.Owner=c9.."/"..dA.Name,dd
dA.Own,dA.ParentTab,dA.Sections,dA.Description=dz,dd,{},dy.Description
function dz.Attach()
dA.Columns.Parent,dA.Scroller=dA.Frame,dl
dA.Frame.UIListLayout.Padding=aC(0,f.ColumnGap)end
c5(dA,function(dB,dC)
local dD={Name=dB,Title=dB,Box=dC}
dC.Within=dA
dA:Hold(dC)
aj(dA.Sections,dD)
function dC.Relist()
if dC.Destroyed then
aI(dA.Sections,dD)end end
return dD end)
function dA:_select(dB)
dA:Show()
dq(dB)end
local dB=dA.Show
function dA:Show()
dB()
if not df()then
dd:Show()end end
function dA:SetOrder(dC)
u(dx.Tabs,dA,dC)
dx.Arrange()end
dA:SetOrder(tonumber(dy.Order)or#dx.Tabs)
dA:SetTooltip(dy.Tooltip)
if dx.ActiveTab==dA then
dd.ActiveSubTab,dz.Scope.hidden=dA,dc.Scope.hidden
if not dz.Scope.hidden then
dz:Schedule()end
if dy.Description and dc.Built then
dd:_info()end end
return dA end elseif not c7 then
c5(dd,dw)end
dd.Mover=N(dd)
cZ(true)
u(q,dd,tonumber(c8.Order)or#q+1)
j.Tabs=t()
e.Tabs[c9]=dd
c0()
if not j.ActiveTab then
j.ActiveTab=dd
dc.Scope.hidden=false
dc:Schedule()
G()end
if i.Shape=="up"then
i.DressTab(dd)end
if i.Slim then
i.SlimTabs()end
X(false)
Z(dd,true)
return dd end
function j:AddTab(...)
return c6(nil,...)end
function j:AddKeyTab(...)
return c6("Key",...)end
function j:AddCustomTab(...)
local c7=c6("Custom",...)
return c7.Container,c7 end
function j:ShowTabInfo(c7,c8)
if j.ActiveTab then
j.ActiveTab:_info(ap(c7),c8)end end
function j:HideTabInfo()
if j.ActiveTab then
j.ActiveTab:_info()end end
function i.SlimTabs()
i.EndTabDrag()
for c7,c8 in ab(q)do
if c8.Open==i.Slim then
if c8.Open then
cO(c8)elseif c8==j.ActiveTab and#c8.Sections>0 then
_(c8)end end
c8.Label.Visible=not i.Slim
if c8.Badge then
Y(c8)end
c8:SetTooltip(c8.Tooltip)end
X(false)end
function i.DressTab(c7)
local c8=i.Shape=="up"
local c9,da=c7.Button:FindFirstChild"Icon",c7.Label
c7.Button.Size=c8 and ag(1,1)or d(1,0,0,f.TabHeight)
if c9 then
c9.Position=c8 and d(.5,0,0,19)or d(0,f.RailX,.5,0)end
bs[da],da.TextSize=nil,c8 and 11 or 14
if not c8 then
ba(da)end
da.TextXAlignment=c8 and aq.Center or aq.Left
da.Position=c8 and b(1,35)or b(f.LabelX,0)
if c8 then
da.Size=d(1,-2,0,15)end
Y(c7)
if not c8 then
c7.Entry.AnchorPoint=ac(.5,0)end end
function i.ArrangeColumns(c7)
local c8=c7.Columns
if not c8 then
return end
local c9,da=i.Shape=="up",c8:FindFirstChildOfClass"UIListLayout"
if c9 and not da then
c("UIListLayout",{Padding=aC(0,f.ColumnGap),SortOrder=Enum.SortOrder.LayoutOrder},c8)elseif da and not c9 then
da:Destroy()end
for db,dc in ab{"Left","Right"}do
local dd=c8[dc]
if c9 then
dd.LayoutOrder=db end
dd.Size=c9 and ag(1,0)or d(.5,-f.ColumnGap/2,0,0)
dd.Position=c9 and d()or d(db==1 and 0 or.5,db==1 and 0 or f.ColumnGap/2,0,0)end end
function i.PlaceTitle(c7)
local c8=f.PagePadding+4+(i.TitleIndent or 0)
c7.PageTitle.Position=b(c8,0)
c7.PageTitle.Size=d(1,-(c8+f.HeaderReserve),0,f.PageHeaderHeight)end
function i.ArrangeTabs()
if p then
i.EndTabDrag()end
local c7=i.Shape=="up"
G()
if U then
U.Visible=c7 end
for c8,c9 in ab(q)do
i.DressTab(c9)
c9.Mover:Fresh()
if rawget(c9,"Columns")then
i.ArrangeColumns(c9)end
for da,db in ab(c9.SubTabs or{})do
if rawget(db,"Columns")then
i.ArrangeColumns(db)end end
if rawget(c9,"PageTitle")then
i.PlaceTitle(c9)end end
X(false)end
function j:GetTabOrder()
local c7={}
for c8,c9 in ab(q)do
c7[c8]=c9.Name end
return c7 end
function j:SetTabOrder(c7)
j.Ordered=true
j:_order(c7)end
function j:_order(c7)
cZ(true)
local c8={}
for c9,da in ab(c7)do
for db,dc in ab(q)do
if dc.Name==da then
aI(q,dc)
aj(c8,dc)
break end end end
for c9,da in ab(q)do
aj(c8,da)end
q=c8
c4()end end
do
local i={Tuck={Length=62,Depth=9,Radius=5,Join=9},Rest={Length=104,Depth=40,Radius=15,Join=13},ListWidth=188,ListHead=44,ListFoot=42,ListRow=34,ListRadius=18,ListJoin=16,FloatHeight=42,Magnet=72,Catch=30,Pull=74,TuckAfter=4}
local j={Tuck={Length=66,Depth=11,Radius=6,Join=10},Rest={Length=110,Depth=44,Radius=16,Join=14},ListWidth=196,ListHead=46,ListFoot=38,ListRow=44,ListRadius=18,ListJoin=16,FloatHeight=46,Magnet=72,Catch=34,Pull=84,TuckAfter=4}
local k,l,m,n=bm,be,bH,a0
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
local F=c("ScreenGui",{Name="FishyUIPill",ResetOnSpawn=false,IgnoreGuiInset=true,ScreenInsets=Enum.ScreenInsets.None,ClipToDeviceSafeArea=false,ZIndexBehavior=Enum.ZIndexBehavior.Sibling,DisplayOrder=s.ScreenGui.DisplayOrder+1},nil)
local G=1
local H=c("UIScale",{},c("Frame",{Name="Scaled",BackgroundTransparency=1},F))
local I=c("Frame",{Name="Bubble",BackgroundTransparency=1,Visible=false},H.Parent)
local J=bv(I,17,"ShadowTransparency",1)
local K=c("Frame",{Name="Body",BackgroundColor3=as(1,1,1),Size=ag(1,1),ZIndex=2},I)
local L=aG()
local M=am(K,z.Rest.Radius)
g(c("UIGradient",{Rotation=90},K),{Color=b2})
local N=bd(K,z.Rest.Radius,3)
local O=a.LitLine(g(c("UIStroke",{Transparency=bw()},K),{Color="Rim"}))
local P={}
for Q=1,2 do
P[Q]=bV(I,3)
P[Q].size=0 end
local Q=c("Frame",{Name="Clip",BackgroundTransparency=1,ClipsDescendants=true,Size=ag(1,1),ZIndex=4},I)
local R=c("Frame",{Name="Inner",BackgroundTransparency=1,Size=ag(1,1)},Q)
local function S(T)
local U=c("Frame",{Name="Signal",BackgroundTransparency=1,AnchorPoint=ac(.5,.5),Size=b(11,11),ZIndex=5},T)
local V={}
for W=0,2 do
for X=0,W do
V[#V+1]={Column=W,Frame=c("Frame",{Position=b(W*4,8-X*4),Size=b(3,3),ZIndex=5},U)}end end
local W
local function X(Y)
for Z,_ in ab(V)do
local cO=_.Column<(W or 0)
local cP,cQ=if cO then ay.StrengthColor(W)else aa.Glyph,cO and 0 or.65
if Y then
ad(_.Frame,h.Leave,{BackgroundColor3=cP,BackgroundTransparency=cQ})else
_.Frame.BackgroundColor3,_.Frame.BackgroundTransparency=cP,cQ end end end
return U,function(Y,Z)
if Y==W and not Z then
return end
local _=W~=nil and not Z
W=Y
X(_)end end
local T=c("Frame",{Name="Face",BackgroundTransparency=1,AnchorPoint=ac(.5,.5),Position=ag(.5,.5),Size=ag(1,1),ZIndex=5},R)
local U=bJ(T,5,28,28)
local V=g(c("ImageLabel",{Name="Icon",BackgroundTransparency=1,AnchorPoint=ac(.5,.5),Position=ag(.5,.5),Size=b(18,18),ScaleType=Enum.ScaleType.Fit,ZIndex=6},U),{ImageColor3=aO})
local W=g(t(U,{Name="Letter",TextSize=14,Size=ag(1,1),TextXAlignment=aq.Center,ZIndex=6}),{TextColor3=aO})
local X=c("Frame",{Name="Stats",BackgroundTransparency=1,AnchorPoint=ac(.5,.5),Position=ag(.5,.5),Size=ag(1,1),ZIndex=5},T)
local Y,Z=S(X)
local _=g(t(X,{Name="Ping",Text="--",TextSize=13,AnchorPoint=ac(.5,.5),Size=b(36,16),TextXAlignment=aq.Center,TextTruncate=aK.None,ZIndex=5}),{TextColor3="TextPrimary"})
local cO=g(t(T,{Name="Label",Text=y,TextSize=14,AnchorPoint=ac(0,.5),Position=d(0,45,.5,0),Size=d(1,-116,0,20),Visible=false,ZIndex=5}),{TextColor3="TextPrimary"})
local cP,cQ
local function cR()
cP=ai(180,math.ceil(aD(y,14,av.GothamBold)/a4()*1.06)+4)
cQ=45+cP+14+11+8+34+8 end
cR()
local cS=c("Frame",{Name="Sliver",BackgroundTransparency=1,Position=ag(.5,.5),Visible=false,ZIndex=5},R)
local cT={}
local function cU(cV,cW,cX)
cT[cV]={Frame=cW,Scale=c("UIScale",{Scale=cX},cW),Small=cX,On=false,Token=0}end
cU("Full",T,0)
cU("Stats",X,0)
cU("Tuck",cS,0)
local function cV(cW,cX,cY,cZ)
local c_=cT[cW]
if not c_ or cX==c_.On then
return end
c_.On=cX
c_.Token+=1
local c0=c_.Token
if cZ or not I.Visible then
if c_.Tween then
c_.Tween:Cancel()end
c_.Scale.Scale,c_.Frame.Visible=cX and 1 or c_.Small,cX elseif not cX then
c_.Tween=ad(c_.Scale,h.Press,{Scale=c_.Small})
ax(h.Press.Time,function()
if c0==c_.Token then
c_.Frame.Visible=false end end)else
ax(cY and h.Press.Time or 0,function()
if c0~=c_.Token then
return end
c_.Frame.Visible=true
c_.Tween=ad(c_.Scale,h.Enter,{Scale=1})end)end end
local cW={}
for cX=1,3 do
cW[cX]=c("Frame",{AnchorPoint=ac(.5,.5),Size=b(3,3),ZIndex=5},cS)
am(cW[cX],1)end
local cX=c("TextButton",{Name="Hitbox",BackgroundTransparency=1,ZIndex=6},I)
local cY
local function cZ(c_)
local c0=ay.Strength(ay.Ping)
local c1=ay.Ping and ap(ah(ay.Ping+.5))or"--"
if E.mode=="Tuck"then
if c0~=E.sliverShown or c_ then
E.sliverShown=c0
for c2,c3 in ab(cW)do
c3.BackgroundColor3=if c2<=ae(1,c0)then ay.StrengthColor(c0)else aa.Glyph
c3.BackgroundTransparency=c2<=ae(1,c0)and 0 or.6 end end
return end
Z(c0,c_)
if _.Text~=c1 then
_.Text=c1 end
if cY and E.mode=="List"then
cY.Refresh(c0,c1,c_)end end
g(cS,{BackgroundColor3=function()
task.defer(function()
if not e.Unloaded and I.Visible then
cZ(true)end end)
return bl()end})
local c_,c0=ac(1,1),{0,0,0,0}
local function c1()
G=a.ScaleFor(z.ListWidth+24,260)
H.Scale=G
c_=F.AbsoluteSize
local c2,c3=s.ScreenGui.AbsolutePosition,F.AbsolutePosition
local c4=c3+c_-(c2+s.ScreenGui.AbsoluteSize)
c0={c2.Y-c3.Y-10,c4.X-10,c4.Y-10,c2.X-c3.X-10}
for c5,c6 in ab(c0)do
c0[c5]=ae(0,c6/G)end
c_/=G end
local function c2(c3)
return if c3%2==1 then c_.X else c_.Y end
local function c3(c4)
if c4==k then
return 0 end
if c4==l then
return c_.X end
if c4==m then
return c_.X+c_.Y end
return c_.X*2+c_.Y end
local function c4()
return(c_.X+c_.Y)*2 end
local function c5(c6)
c6=c6%c4()
for c7=n,l,-1 do
if c6>=c3(c7)then
return c7,c6-c3(c7)end end
return k,c6 end
local function c6(c7)
local c8,c9=af(c7.X,0,c_.X),af(c7.Y,0,c_.Y)
local da={c9,c_.X-c8,c_.Y-c9,c8}
local db=k
for dc=2,4 do
if da[dc]<da[db]then
db=dc end end
local dc=({c8,c9,c_.X-c8,c_.Y-c9})[db]
return c3(db)+dc,da[db],db end
local function c7(c8,c9)
local da=c4()
return c8+ah((c9-c8)/da+.5)*da end
local function c8(c9)
local da,db=c5(c9)
local dc=c2(da)
local dd=z.Rest.Length/2+z.Rest.Join+12
local de,df=dd,dc-dd
if e.IsMobile then
if da==l then
df=ai(df,dc*.56)end
if da==n then
de=ae(de,dc*.44)end
if da==m then
de,df=ae(de,dc*.36),ai(df,dc*.64)end end
if de>df then
de,df=dc/2,dc/2 end
return c9+af(db,de,df)-db end
local function c9(da,db,dc,dd)
if da==k then
return db,0,dc,dd end
if da==l then
return c_.X-dd,db,c_.X,dc end
if da==m then
return c_.X-dc,c_.Y-dd,c_.X-db,c_.Y end
return 0,c_.Y-dc,dd,c_.Y-db end
local function da(db,dc,dd)
local de,df=c5(db)
local dg=c2(de)
local dh=df+dc/2-dg
if dh<=0 then
dh=df+dc/2
if dh>=dc then
return c9(de,df-dc/2,df+dc/2,dd+c0[de])end
de=(de-2)%4+1 end
local di=af(dh/dc,0,1)
local dj,dk=dd+(dc-dd)*(1-di)^1.45,dd+(dc-dd)*di^1.45
local dl=de%4+1
local dm,dn=dj+c0[dl],dk+c0[de]
if de==k then
return c_.X-dm,0,c_.X,dn end
if de==l then
return c_.X-dn,c_.Y-dm,c_.X,c_.Y end
if de==m then
return 0,c_.Y-dn,dm,c_.Y end
return 0,0,dn,dm end
local function db()
local dc=ae(1,#u.Tabs)*z.ListRow
return ai(z.ListHead+dc+z.ListFoot,c_.Y-2*z.ListJoin-16)end
local dc={0,0,0,0}
local dd,de={0,0,0,0},{0,0,0,0}
local df,dg,dh=0,0,0
local function di()
local dj=E.mode
if dj=="Window"then
local dk
de[1],de[2],de[3],de[4],dk=s.PillWindowRect(F,G)
dg,dh=e.CornerRadius*dk,0
return end
if not E.docked then
local dk,dl=cQ,z.FloatHeight
if dj=="List"then
dk,dl=z.ListWidth,db()end
local dm=af(E.at.X,dk/2+6,ae(dk/2+6,c_.X-dk/2-6))
local dn=af(E.at.Y,dl/2+6,ae(dl/2+6,c_.Y-dl/2-6))
de[1],de[2],de[3],de[4]=dm-dk/2,dn-dl/2,dm+dk/2,dn+dl/2
dg,dh=dj=="List"and z.ListRadius or z.Rest.Radius,0
return end
local dk,dl=c5(E.s)
if dj=="List"then
local dm=dk%2==1
local dn,dp=dm and z.ListWidth or db(),dm and db()or z.ListWidth
local dq=dn/2
local dr=c2(dk)
dl=af(dl,dq+z.ListJoin+4,ae(dq+z.ListJoin+4,dr-dq-z.ListJoin-4))
de[1],de[2],de[3],de[4]=c9(dk,dl-dq,dl+dq,dp+c0[dk])
dg,dh=z.ListRadius,z.ListJoin
return end
local dm=dj=="Tuck"and z.Tuck or z.Rest
local dn,dp=dm.Depth,dm.Length
if dj=="Drag"then
dn+=af((E.pull or 0)*.42,0,26)elseif dj=="Rest"then
dn+=(E.near and 4 or 0)-(E.press and 3 or 0)end
de[1],de[2],de[3],de[4]=da(E.s,dp,dn)
local dq=ai(dl,c2(dk)-dl)
local dr=dj=="Drag"and af(1-dq/(dp*.55),0,1)or 0
E.corner=dr>0
dg,dh=dm.Radius+(dn*.8-dm.Radius)*dr,dm.Join+9*dr end
local dj
local dk
local function dl(dm)
di()
local dn,dp,dq,dr=de[1],de[2],de[3],de[4]
dm()
di()
dc[1]+=de[1]-dn
dc[2]+=de[2]-dp
dc[3]+=de[3]-dq
dc[4]+=de[4]-dr end
local dm=false
E.Whole=true
function E:Step(dn)
if self.mode=="Hidden"then
self.s,self.sSpeed=self.sGoal,0
return false end
local dp=false
local dq,dr=self.s-self.sGoal,dj and au.Grip or self.glide or au.Glide
if ak(dq)>.3 or ak(self.sSpeed)>4 then
dl(function()
self.s,self.sSpeed=an.Solve(self.s,self.sSpeed,self.sGoal,dr,1,dn)end)
dp=true else
self.s,self.sSpeed=self.sGoal,0
di()end
if self.corner~=dm then
dm=self.corner
self.Layout()end
local ds=self.mode=="Window"
for dt=1,4 do
local du=de[dt]-dc[dt]
if ak(du)>.15 or ak(dd[dt])>3 then
local dv=if dt<=2 then du<0 else du>0
dc[dt],dd[dt]=an.Solve(dc[dt],dd[dt],de[dt],dv and not ds and au.Quick or au.Move,1,dn)
dp=true else
dc[dt],dd[dt]=de[dt],0 end end
if ak(dg-df)>.1 then
df+=(dg-df)*(1-math.exp(-18*dn))
dp=true else
df=dg end
for dt,du in ab(P)do
local dv=du.want or 0
if ak(dv-du.size)>.2 then
du.size+=(dv-du.size)*(1-math.exp(-26*dn))
dp=true else
du.size=dv end end
return dp end
local function dn(dp,dq,dr,ds,dt,du,dv,dw,dx,dy,dz)
local dA=dq*2+(dr and 1 or 0)
if dp.key~=dA then
dp.key,dp.size=dA,0 end
local dB,dC,dD
if dq==k then
dB,dC,dD=dr and c_.X-du or ds,dr and-dd[3]or dd[1],dv elseif dq==l then
dB,dC,dD=dr and c_.Y-dv or dt,dr and-dd[4]or dd[2],c_.X-ds elseif dq==m then
dB,dC,dD=dr and ds or c_.X-du,dr and dd[1]or-dd[3],c_.Y-dt else
dB,dC,dD=dr and dt or c_.Y-dv,dr and dd[2]or-dd[4],du end
dp.want=af(ai(dh+af(dC*.03,-5,16),dD-dw,dB),0,40)
if dh==0 then
dp.want=0 end
local dE=ah(ai(dp.size,ae(0,dB))+.5)
dp.Place(L,dq,dr,dE,ae(ds,0)-dx,ae(dt,0)-dy,ai(du,c_.X)-dx,ai(dv,c_.Y)-dy,dz)end
function E:Render()
local dp,dq,dr,ds=ah(dc[1]+.5),ah(dc[2]+.5),ah(dc[3]+.5),ah(dc[4]+.5)
dr,ds=ae(dr,dp+4),ae(ds,dq+4)
local dt=self.docked and self.mode~="Window"
local du={dt and dq<=1,dt and dr>=c_.X-1,dt and ds>=c_.Y-1,dt and dp<=1}
local dv=ah(ai(df,(dr-dp)/2,(ds-dq)/2)+.5)
local dw=dv+1
local dx,dy=du[n]and-dw or dp,du[k]and-dw or dq
local dz,dA=du[l]and c_.X+dw or dr,du[m]and c_.Y+dw or ds
L(I,"Position",b(dx,dy))
L(I,"Size",b(dz-dx,dA-dy))
L(M,"CornerRadius",aC(0,dv))
L(N,"SliceScale",a.EdgeScale(dv))
local dB=af(dv*1.3,12,28)
L(J,"SliceScale",dB/f.GlowRingInset)
L(J,"Size",d(1,dB*2,1,dB*2))
local dC,dD=(du[n]and dw+c0[n]or 0),(du[k]and dw+c0[k]or 0)
local dE,dF=(du[l]and dw+c0[l]or 0),(du[m]and dw+c0[m]or 0)
L(R,"Position",b(dC,dD))
L(R,"Size",d(1,-dC-dE,1,-dD-dF))
local dG={}
for dH=1,4 do
if du[dH]then
dG[#dG+1]=dH end end
if#dG==0 or#dG>2 then
for dH,dI in ab(P)do
dI.want=0
L(dI.Clip,"Visible",false)
dI.key=nil end else
local dH,dI=dG[1],dG[2]or dG[1]
if dH==k and dI==n then
dH,dI=dI,dH end
dn(P[1],dH,false,dp,dq,dr,ds,dv,dx,dy,dA-dy)
dn(P[2],dI,true,dp,dq,dr,ds,dv,dx,dy,dA-dy)end
if self.opening then
self.opening(dp,dq,dr,ds)end
local dH=dk and self.mode~="Window"and ak(self.s-self.sGoal)<3 and ak(self.sSpeed)<40
for dI=1,4 do
dH=dH and ak(dc[dI]-de[dI])<2 end
if dH then
local dI=dk
dk=nil
task.defer(dI)end end
local function dp()
an.Wake(E)end
local dq,dr
local function ds(dt)
if dt then
pcall(task.cancel,dt)end end
local dt={}
local function du(dv,dw,dx)
if dv.Position==dw then
return end
if dx and I.Visible then
dt[dv]=ad(dv,h.Hover,{Position=dw})else
if dt[dv]then
dt[dv]:Cancel()end
dv.Position=dw end end
local function dv()
local dw=E.mode
local dx,dy,dz=dw=="List",dw=="Tuck",not E.docked
local dA=c5(E.s)
local dB=dz or dA%2==1
local dC=dw=="Drag"and not dz and E.corner
local dD=not dx and not dy and dw~="Window"
local dE,dF=cT.Full.On,cT.Stats.On
local dG=dE or cT.Tuck.On or cT.List~=nil and cT.List.On
if dy then
for dH,dI in ab(cW)do
L(dI,"Position",d(.5,dB and(dH-2)*7 or 0,.5,dB and 0 or(dH-2)*7))end elseif dD then
L(cO,"Visible",dz)
a.ShowTab(L,V,W,u.ActiveTab,y)
local dH,dI,dJ
local dK=(z.Rest.Depth-z.Rest.Length)/2
if dC then
dH=ag(.5,.5)elseif dz then
dH,dI,dJ=d(0,z.FloatHeight/2,.5,0),d(1,-56,.5,0),d(1,-26,.5,0)elseif dB then
dH,dI,dJ=d(.5,dK,.5,0),d(.5,1,.5,0),d(.5,29,.5,0)else
dH,dI,dJ=d(.5,0,.5,dK),d(.5,0,.5,5),d(.5,0,.5,29)end
du(U,dH,dE)
if dI then
du(Y,dI,dE and dF)
du(_,dJ,dE and dF)end
cV("Stats",not dC,false,not dE)end
cV("Full",dD,dG)
cV("Tuck",dy,dG)
cV("List",dx,dG)
local dH=dy and(e.IsMobile and 34 or 6)or 0
L(cX,"Position",b(-dH,-dH))
L(cX,"Size",d(1,dH*2,1,dH*2))
L(cX,"Visible",not dx and dw~="Window")
ay.CountFrames("pill",dx)end
E.Layout=dv
local dw
local function dx()
ds(dq)
dq=ax(z.TuckAfter,function()
if not e.Unloaded and E.mode=="Rest"and E.docked and not E.press and not E.near then
dw"Tuck"end end)end
dw=function(dy)
E.mode=dy
dv()
cZ(true)
if dy=="Rest"then
dx()end
if cY and dy~="List"then
cY.Watch(false)end
dp()end
local dy
local function dz(dA)
return(ac(dA.X,dA.Y)-F.AbsolutePosition)/G end
local function dA()
local dB=c("Frame",{Name="List",BackgroundTransparency=1,Visible=false,ZIndex=6},R)
local dC=c("TextButton",{Name="Head",BackgroundTransparency=1,Size=d(1,0,0,z.ListHead),ZIndex=6},dB)
local dD=g(t(dC,{Text=y,TextSize=14,Position=b(18,2),Size=d(1,-52,1,0),ZIndex=7}),{TextColor3="TextPrimary"})
local dE,dF=cw(dC,7)
dE.Position=d(1,-22,.5,2)
for dG,dH in ab(dF)do
g(dH,{BackgroundColor3="TextMuted"})end
local dG=c("ScrollingFrame",{Name="Rows",BackgroundTransparency=1,ScrollBarThickness=0,ScrollingDirection=aX.Y,Position=b(0,z.ListHead),Size=d(1,0,1,-z.ListHead-z.ListFoot),CanvasSize=d(),ZIndex=6},dB)
local dH=c("Frame",{Name="Foot",BackgroundTransparency=1,AnchorPoint=ac(0,1),Position=d(0,0,1,-4),Size=d(1,0,0,26),ZIndex=6},dB)
g(c("Frame",{Name="Line",Position=b(18,-5),Size=d(1,-36,0,1),BackgroundTransparency=.86,ZIndex=6},dH),{BackgroundColor3="Rim"})
local dI,dJ=S(dH)
dI.Position=d(0,23,.5,0)
local function dK(dL,dM,dN,dO,dP)
return g(t(dH,{TextSize=12,FontFace=dP,AnchorPoint=ac(dM,0),Position=dL,Size=d(0,56,1,0),TextXAlignment=dN,TextTruncate=aK.None,ZIndex=7}),{TextColor3=dO})end
local dL=dK(b(35,0),0,aq.Left,"TextPrimary",br)
local dM=dK(d(.5,14,0,0),.5,aq.Center,"TextSecondary",aw)
local dN=dK(d(1,-18,0,0),1,aq.Right,"TextSecondary",aw)
local dO={Frame=dB,Title=dD}
function dO.Refresh(dP,dQ,dR)
dJ(dP,dR)
local dS=ay.Clock(os.clock()-ay.SessionStart):gsub("^00:","")
for dT,dU in pairs{[dL]=dQ.." ms",[dM]=(ay.Fps>0 and ay.Fps or"--").." fps",[dN]=dS}do
if dT.Text~=dU then
dT.Text=dU end end end
local dP={}
function dO.Fill()
for dQ,dR in ab(u.Tabs)do
local dS=dP[dR]
if not dS then
dS={}
dS.Button=c("TextButton",{Name="Tab_"..dR.Name,BackgroundTransparency=1,Size=d(1,0,0,z.ListRow),ZIndex=6},dG)
dS.Plate=g(c("Frame",{Position=b(9,1),Size=d(1,-18,1,-2),BackgroundTransparency=1,ZIndex=6},dS.Button),{BackgroundColor3="LensTint"})
am(dS.Plate,9)
dS.Tile=bJ(dS.Button,6,24,24,7)
dS.Tile.Position=d(0,27,.5,0)
dS.Open=bn(dS.Plate,9,6,true)
local dT=function()
return u.ActiveTab==dR and aO()or aa.TextSecondary end
if dR.IconImage then
dS.Glyph=g(c("ImageLabel",{AnchorPoint=ac(.5,.5),Position=d(0,27,.5,0),Size=b(17,17),BackgroundTransparency=1,Image=dR.IconImage.Image,ImageRectOffset=dR.IconImage.ImageRectOffset,ImageRectSize=dR.IconImage.ImageRectSize,ScaleType=Enum.ScaleType.Fit,ZIndex=7},dS.Button),{ImageColor3=dT})else
dS.Mark=g(c("Frame",{AnchorPoint=ac(.5,.5),Position=d(0,27,.5,0),Size=b(22,22),BackgroundTransparency=.9,ZIndex=6},dS.Button),{BackgroundColor3="LensTint"})
am(dS.Mark,7)
dS.Glyph=g(t(dS.Button,{Text=a.Initial(dR.Name),TextSize=12,AnchorPoint=ac(.5,.5),Position=d(0,27,.5,0),Size=b(20,20),TextXAlignment=aq.Center,ZIndex=7}),{TextColor3=dT})end
dS.Label=g(t(dS.Button,{Text=dR.Name,FontFace=aw,TextSize=e.IsMobile and 15 or 13,Position=b(47,0),Size=d(1,-63,1,0),ZIndex=7}),{FontFace=function()
return u.ActiveTab==dR and aB.Bold or aB.Medium end,TextColor3=function()
return u.ActiveTab==dR and aa.TextPrimary or aa.TextSecondary end})
function dS.Light(dU)
if dU then
at"Hover"end
if u.ActiveTab==dR then
return end
ad(dS.Plate,dU and h.Hover or h.Leave,{BackgroundTransparency=dU and.92 or 1})end
dS.Button.MouseEnter:Connect(function()
if not dj then
dS.Light(true)end end)
dS.Button.MouseLeave:Connect(function()
if not dj then
dS.Light(false)end end)
function dS.Pick()
if u.ActiveTab~=dR then
dR:Show()end
e:Toggle(true)end
dS.Button.MouseButton1Click:Connect(dS.Pick)
dP[dR]=dS end
local dT=u.ActiveTab==dR
dS.Button.Position=b(0,(dQ-1)*z.ListRow)
dS.Plate.BackgroundTransparency=1
dS.Open.Visible,dS.Tile.Visible=dT,dT
if dS.Mark then
dS.Mark.Visible=not dT end
dS.Label.FontFace=dT and aB.Bold or aB.Medium
dS.Label.TextColor3=dT and aa.TextPrimary or aa.TextSecondary
dS.Glyph[dR.IconImage and"ImageColor3"or"TextColor3"]=dT and aO()or aa.TextSecondary end
for dQ,dR in pairs(dP)do
if not table.find(u.Tabs,dQ)then
dR.Button:Destroy()
dP[dQ]=nil end end
dG.CanvasSize=b(0,#u.Tabs*z.ListRow)
local dQ=#u.Tabs*z.ListRow-(db()-z.ListHead-z.ListFoot)
dG.CanvasPosition=ac(0,af(((table.find(u.Tabs,u.ActiveTab)or 1)-3)*z.ListRow,0,ae(0,dQ))*G)end
dC.InputBegan:Connect(function(dQ)
dy(dQ)end)
dH.InputBegan:Connect(function(dQ)
dy(dQ)end)
dC.MouseButton1Click:Connect(function()
if not E.carried then
e:Toggle(true)end end)
local dQ
function dO.Point(dR)
local dS=dR*G+F.AbsolutePosition-dG.AbsolutePosition
local dT=dS.X>0 and dS.Y>0 and dS.X<dG.AbsoluteSize.X and dS.Y<dG.AbsoluteSize.Y
local dU=dT and u.Tabs[ah((dS.Y+dG.CanvasPosition.Y)/(z.ListRow*G))+1]
local dV=dU and dP[dU]or nil
if dV==dQ then
return end
if dQ then
dQ.Light(false)end
if dV then
dV.Light(true)end
dQ=dV end
function dO.LetGo()
local dR=dQ
if dR then
dR.Light(false)
dQ=nil
dR.Pick()end end
local dR
function dO.Watch(dS)
if dR then
dR:Disconnect()end
dR=dS and aN.InputBegan:Connect(function(dT)
if not aP(dT)and dT.UserInputType~=aJ.MouseButton2 or dj or E.mode~="List"then
return end
local dU=dz(dT.Position)
if dU.X<de[1]or dU.X>de[3]or dU.Y<de[2]or dU.Y>de[4]then
dw"Rest"end end)or nil end
return dO end
function E.Fill()
cY.Fill()
cY.Frame.Size=b(z.ListWidth,db())
dp()end
function E.OpenList()
if E.mode=="List"or E.mode=="Window"or E.mode=="Hidden"then
return end
if not cY then
cY=dA()
cU("List",cY.Frame,.94)end
E.Fill()
local dB=c5(E.s)
local dC=cY.Frame
local dD=not E.docked or dB%2==1
dC.AnchorPoint=ac(if dB==n and E.docked then 1 elseif dD then.5 else 0,if dB==k and E.docked then 1 elseif dD and E.docked then 0 else.5)
dC.Position=ag(dC.AnchorPoint.X,dC.AnchorPoint.Y)
ds(dq)
E.near,dk=false,nil
at"Open"
dw"List"
task.defer(function()
if E.mode=="List"then
cY.Watch(true)end end)end
local function dB()
return ac((dc[1]+dc[3])/2,(dc[2]+dc[4])/2)end
local function dC()
local dD,dE=c5(E.sGoal)
aF.Pill=if E.docked then string.format("%s:%.4f",o[dD],dE/c2(dD))else string.format("Float:%.4f:%.4f",E.at.X/c_.X,E.at.Y/c_.Y)
bL"Pill"end
local dD={ac(1,0),ac(0,1),ac(-1,0),ac(0,-1)}
local function dE(dF,dG)
E.docked,E.pull,E.sSpeed=dF,0,0
if dF then
E.s,E.sGoal=dG,dG end
at(dF and"Drop"or"Lift")
dw"Drag"end
local function dF(dG)
if E.docked then
local dH,dI,dJ=c6(dG)
if dI-z.Rest.Depth/2>z.Pull then
E.at=dG-dj.grab
dE(false)
return end
local dK=c7(dH-dj.lead,E.s)
local dL=dj.side~=dJ
dj.side=dJ
dl(function()
E.pull=ae(0,dI-z.Rest.Depth/2)
if not dL then
E.s+=dK-E.sGoal end
E.sGoal=dK end)else
if dj.side then
dl(function()
E.at=dG-dj.grab end)else
E.at=dG-dj.grab end
dj.side=dj.side or k
local dH,dI,dJ=c6(dG)
if dI<z.Catch then
dj.lead,dj.side=0,dJ
dE(true,dH)
return end end
dp()end
local function dG(dH)
dH/=G
if E.docked then
dl(function()
E.pull=0 end)
local dI=dD[c5(E.s)]:Dot(dH)
local dJ=c8(E.s+af(dI*r,-520,520))
local dK=dJ-E.s
E.glide=au.Glide
E.sSpeed,E.sGoal=0,dJ
if dK*dI>0 then
local dL=af(ak(dI/dK),1/r,math.sqrt(au.Move))
E.glide,E.sSpeed=dL*dL,af(dI,-ak(dL*dK),ak(dL*dK))end
at"Drop"else
local dI=dH*r
if dI.Magnitude>260 then
dI=dI.Unit*260 end
E.at+=dI
di()
E.at=ac((de[1]+de[3])/2,(de[2]+de[4])/2)
for dJ=1,4 do
dd[dJ]=dJ%2==1 and dH.X or dH.Y end
local dJ={de[2],c_.X-de[3],c_.Y-de[4],de[1]}
local dK=k
for dL=2,4 do
if dJ[dL]<dJ[dK]then
dK=dL end end
if dJ[dK]<z.Magnet then
local dL=({E.at.X,E.at.Y,c_.X-E.at.X,c_.Y-E.at.Y})[dK]
dE(true,c8(c3(dK)+af(dL,1,c2(dK)-1)))end end
dC()
dv()
dk=function()
if E.mode=="Drag"and not dj then
dw"Rest"end end
dp()end
dy=function(dH)
if dj or E.mode=="Window"or E.mode=="Hidden"then
return end
local dI=E.mode=="List"
if dH.UserInputType==aJ.MouseButton2 and not dI then
return E.OpenList()end
if not aP(dH)then
return end
local dJ=dH.UserInputType==aJ.Touch
local dK=dz(dH.Position)
dj={moved=false}
local dL=dj
E.press,E.carried=dj,false
E.sGoal,E.sSpeed=E.s,0
dp()
ds(dr)
if not dI then
dr=ax(q,function()
if dj~=dL or dL.moved or e.Unloaded then
return end
E.OpenList()
dL.list=E.mode=="List"end)end
aV(dH,function(dM)
if dj~=dL or E.mode=="Window"or E.mode=="Hidden"then
return end
local dN=dz(dM)
if dL.list then
dL.moved=dL.moved or(dN-dK).Magnitude>10
if dL.moved then
cY.Point(dN)end
return end
if not dL.moved then
if(dN-dK).Magnitude<(dJ and 10 or f.TapSlop)then
return end
dL.moved,E.carried=true,true
dL.grab,dL.lead=dK-dB(),c7((c6(dK)),E.s)-E.s
if dI then
dL.grab,dL.lead=Vector2.zero,0 end
dw"Drag"end
dF(dN)end,function(dM,dN)
if dj~=dL then
return end
dj,E.press=nil,nil
if e.Unloaded or E.mode=="Window"or E.mode=="Hidden"then
return end
dp()
if dL.list and not dN then
cY.LetGo()end
if dL.moved and not dL.list then
dG(dM)elseif not(dN or dI or dL.list)then
e:Toggle(true)elseif E.mode=="Drag"then
dG(Vector2.zero)end end)end
cX.InputBegan:Connect(dy)
cX.MouseEnter:Connect(function()
if aN:GetLastInputType()==aJ.Touch then
return end
E.near=true
if E.mode=="Tuck"then
dw"Rest"else
dp()end end)
cX.MouseLeave:Connect(function()
if not E.near then
return end
E.near=false
dp()
if E.mode=="Rest"then
dx()end end)
ay.OnTick(function()
if I.Visible and E.mode~="Window"and E.mode~="Drag"then
cZ()end end)
local dH={}
local function dI(dJ,dK)
for dL,dM in ab(dH)do
dM:Cancel()end
aL(dH)
for dL,dM in ab{{K,"BackgroundTransparency",0},{O,"Transparency",bw()},{N,"ImageTransparency",a.EdgeClear()},{J,"ImageTransparency",aa.ShadowTransparency}}do
local dN=1-(1-dM[3])*dJ
if dK then
aj(dH,ad(dM[1],dK,{[dM[2]]=dN}))else
dM[1][dM[2]]=dN end end end
local function dJ()
di()
for dK=1,4 do
dc[dK],dd[dK]=de[dK],0 end
df=dg
E:Render()end
local function dK()
c1()
local dL,dM,dN=ap(aF.Pill):match"^(%a+):([%d%.]+):?([%d%.]*)$"
dM,dN=tonumber(dM),tonumber(dN)
if dL=="Float"and dM and dN then
E.docked,E.at=false,ac(af(dM,0,1)*c_.X,af(dN,0,1)*c_.Y)
E.s=c3(l)+c_.Y/2 else
local dO=table.find(o,dL)or(e.IsMobile and x.MobileButtonsSide=="Left"and n or l)
local dP=table.find(o,dL)and dM or(e.IsMobile and.38 or.46)
E.docked=true
E.s=c8(c3(dO)+af(dP,.01,.99)*c2(dO))end
E.sGoal,E.sSpeed=E.s,0 end
function E:Cling(dL,dM)
c1()
dM/=G
local dN=dL==l and dM or c_.Y-dM
self.docked=true
self.s=c8(c3(dL)+af(dN,1,c_.Y-1))
self.sGoal,self.sSpeed=self.s,0
dC()end
function E:Pour(dL)
c1()
cR()
self.opening=nil
if self.mode=="Hidden"then
self.mode="Window"
dv()
dJ()
dI(0)
I.Visible=true end
dI(1,h.Press)
ax(h.Press.Time,dL)end
function E:Shrink()
self.opening=nil
dI(1)
dw"Drag"
dk=function()
if self.mode=="Drag"and not dj then
dw"Rest"end end end
function E:Grow(dL)
c1()
dw"Window"
self.opening=function(dM,dN,dO)
if dO-dM<(de[3]-de[1])*.8 then
return end
self.opening=nil
dL()
dI(0,h.Hover)
local dP=B
ax(h.Hover.Time,function()
if dP~=B or self.mode~="Window"then
return end
self:Hide()end)end end
function E:Hide()
ds(dq)
ds(dr)
if cY then
cY.Watch(false)end
ay.CountFrames("pill",false)
I.Visible=false
self.mode,self.opening,dk,self.near="Hidden",nil,nil,false end
function E:Beside(dL,dM)
return c5(self.sGoal)==dL and de[4]>c_.Y-dM end
function E:Retitle()
cO.Text=y
if cY then
cY.Title.Text=y end
cR()
if self.mode~="Hidden"then
dv()
dp()end end
function E:Refit()
local dL,dM=c5(self.sGoal)
local dN=dM/ae(1,c2(dL))
local dO,dP=self.at and self.at.X/c_.X,self.at and self.at.Y/c_.Y
c1()
self.s=c8(c3(dL)+dN*c2(dL))
self.sGoal,self.sSpeed=self.s,0
if self.at then
self.at=ac(dO*c_.X,dP*c_.Y)end
if self.mode=="List"then
dw"Rest"end
if self.mode~="Hidden"then
dJ()end end
e:OnUnload(function()
ds(dq)
ds(dr)
if cY then
cY.Watch(false)end
F:Destroy()end)
s.ScreenGui:GetPropertyChangedSignal"DisplayOrder":Connect(function()
F.DisplayOrder=s.ScreenGui.DisplayOrder+1 end)
bU(F)
dK()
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
local I,J,K=v.Position,v.Size,bZ.CurrentCamera and bZ.CurrentCamera.ViewportSize
if not F or F.At~=I or F.Extent~=J or F.Screen~=K or F.DPI~=a.Scale()then
local L=v.AbsolutePosition+v.AbsoluteSize/2-G.AbsolutePosition
local M=s:FitScale()
F={At=I,Extent=J,Screen=K,DPI=a.Scale(),Middle=L,Scale=M}end
local L=F.Scale/H
local M,N=F.Middle/H,ac(J.X.Offset,J.Y.Offset)*L/2
return M.X-N.X,M.Y-N.Y,M.X+N.X,M.Y+N.Y,L end
local G={Whole=true,at=1,speed=0}
function G:Step(H)
if w.Scale~=self.seen then
return false end
self.at,self.speed=an.Solve(self.at,self.speed,1,au.Move,au.Drop,H)
local I=ak(1-self.at)>.0005 or ak(self.speed)>.01
w.Scale=self.fit*(I and self.at or 1)
self.seen=w.Scale
return I end
local function H(I)
G.fit,G.at,G.speed=s:FitScale(),I,0
w.Scale=G.fit*I
G.seen=w.Scale
if I==1 then
return end
s.Swing(140)
an.Wake(G)end
function u:_setVisible(I,J)
B+=1
local K=B
if I then
h.Look()
if s.AfterPour then
s.AfterPour()end
s.BeforePour,s.AfterPour=nil,nil else
s:ClosePopup()
s:HideTooltip()end
local L=C and C.mode~="Hidden"
if(not(x.Bubble or J)and not L)or not A then
if I and not v.Visible then
H(s.Phone and not A and 1 or.97)end
A=A or I
v.Visible=I
return end
s.EndTabDrag()
local M=E()
if I then
if not L then
H(.97)
v.Visible=true
return end
at"Open"
M:Grow(function()
if K~=B then
return end
H(.96)
v.Visible=true end)elseif v.Visible or not L then
if s.BeforePour then
s.BeforePour(M)end
s.BeforePour=nil
at"Close"
M:Pour(function()
if K~=B then
return end
v.Visible=false
if s.AfterPour then
s.AfterPour()end
s.AfterPour=nil
M:Shrink()end)elseif M.mode=="Window"then
M:Shrink()end end
function s.EnterPill(I,J)
local K=I=="Left"and n or l
s.BeforePour=function(L)
L:Cling(K,v.AbsolutePosition.Y+v.AbsoluteSize.Y/2-L.Gui.AbsolutePosition.Y)end
s.AfterPour=function()
v.Position=J end
e.Toggled=false
u:_setVisible(false,true)end
s.OnViewportChanged=function()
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
function aU.Search(o,p)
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
local w,x=a.Lower(v):match"^%s*(.-)%s*$",{}
if w==""then
return x end
local function y(z,A,B,C,D)
local E=ap(z):gsub("</?%a.->","")
local F,G=a.Lower(E),a.Lower(E.." "..A)
for H in w:gmatch"%S+"do
if not G:find(H,1,true)then
return end end
local H=F:find(w,1,true)
local I=if H==1 then 0 elseif H and F:sub(H-1,H-1):find"%W"then 1 elseif H then 2 else 3
aj(x,{Name=E,Path=A,Rank=I*10+B,Index=#x,Tab=C,Go=D})end
for z,A in ab(q.Tabs)do
y(A.Name,"Tab",0,A,function()
t(A)end)
local function B(C,D)
for E,F in ab(C.Sections)do
if not F.Box.Tabs and F.Box.Visible then
y(F.Title,D,1,A,function()
t(A,F.Box)end)end end end
B(A,A.Name)
for C,D in ab(A.SubTabs or{})do
if D.Visible then
y(D.Name,A.Name,0,A,function()
D:Show()end)
B(D,A.Name.."  /  "..D.Name)end end end
local z
for A,B in ab(o.Found)do
local C,D,E=B[1],r(B[2])
local F,G=D and s(D),B[2]
local H=C.Type=="KeyPicker"and C.Text==z
z=C.Text or z
if F and not H and C.Text and C.Text~=""and C.Visible and C.Parent.Visible then
y(C.Text,F.Name..(D.Name and D~=F and"  /  "..D.Name or""),2,F,function()
t(F,G,function()
return(E or C).Holder end)end)end end
table.sort(x,function(A,B)
return if A.Rank==B.Rank then A.Index<B.Index else A.Rank<B.Rank end)
return x end
local v=false
function o:OpenSearch()
if v or o.MustAnswer or not o.Holder.Visible or o.Customizing then
return end
v=true
local w=n+k+4
local x=c("Frame",{Name="SearchPanel",Size=b(i,0),ClipsDescendants=true})
bx(x,12,40)
local y=af(ah((o:PlacePopup(x,p,8,w)-n-4)/k),1,l)
local z=aH(x,"search",nil,15,3)
if z then
z.Position=b(25,j/2)
g(z,{ImageColor3="TextMuted"})end
g(c("Frame",{Position=b(12,j),Size=d(1,-24,0,1),BackgroundTransparency=.82,ZIndex=3},x),{BackgroundColor3="Rim"})
local A=g(c("TextBox",{Name="Search",BackgroundTransparency=1,Position=b(47,0),Size=d(1,-59,0,j),Text="",PlaceholderText="Search the menu",TextSize=14,TextXAlignment=aq.Left,ClearTextOnFocus=false,ZIndex=3},x),{TextColor3="TextPrimary",PlaceholderColor3="TextMuted",FontFace=bb.Medium.FontFace})
ba(A)
local B=c("ScrollingFrame",{Name="Results",BackgroundTransparency=1,Position=b(0,n),Size=d(1,0,0,k),CanvasSize=d(),ScrollBarThickness=2,ScrollingDirection=aX.Y,ZIndex=2},x)
g(B,{ScrollBarImageColor3="Accent"})
local C=g(ar(B,{FontFace=aw,TextSize=13,TextXAlignment=aq.Center,Size=d(1,0,0,k-2),ZIndex=3}),{TextColor3="TextMuted"})
local D,E,F={},{},aG()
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
local N=c("TextButton",{Name="Result",BackgroundTransparency=1,Position=b(6,(I-1)*k),Size=d(1,-12,0,k),ZIndex=3},B)
if K then
local O=bn(N,8,2)
O.Position,O.Size=d(.5,0,.5,-1),d(1,0,1,-2)
bJ(N,3,26,26).Position=M
if not e.IsMobile then
local P=aD("Enter",11,av.GothamBold)+14
L-=P+6
local Q=g(ar(N,{Name="Enter",Text="Enter",TextSize=11,TextXAlignment=aq.Center,BackgroundTransparency=.84,AnchorPoint=ac(1,.5),Position=d(1,-9,.5,-1),Size=b(P,20),ZIndex=4}),{BackgroundColor3="LensTint",TextColor3="TextSecondary"})
am(Q,6)end else
local O=g(c("Frame",{Size=d(1,0,1,-2),BackgroundTransparency=1,ZIndex=2},N),{BackgroundColor3="LensTint"})
am(O,8)
N.MouseEnter:Connect(function()
ad(O,h.Hover,{BackgroundTransparency=.92})end)
N.MouseLeave:Connect(function()
ad(O,h.Leave,{BackgroundTransparency=1})end)end
local O=K and aO or"TextSecondary"
local function P(Q,R,S,T)
return g(ar(N,{FontFace=aw,TextSize=Q,Position=b(41,R),Size=b(L,S),ZIndex=4}),{TextColor3=T})end
J={Button=N,Name=P(13,4,16,"TextPrimary"),Path=P(11,20,14,"TextMuted")}
J.Letter=g(ar(N,{TextSize=12,TextXAlignment=aq.Center,Position=b(9,9),Size=b(20,20),ZIndex=4}),{TextColor3=O})
if not K then
g(J.Letter,{BackgroundColor3="LensTint"})
J.Letter.BackgroundTransparency=.9
am(J.Letter,6)end
J.Icon=g(c("ImageLabel",{Name="Icon",BackgroundTransparency=1,AnchorPoint=ac(.5,.5),Position=M,Size=b(17,17),ScaleType=Enum.ScaleType.Fit,ZIndex=4},N),{ImageColor3=O})
N.MouseButton1Click:Connect(function()
G(I)end)
D[I]=J
return J end
local I=h.Pour(o,x,p,i,w,true)
local function J()
E=u(A.Text)
local K=ai(#E,m)
for L=1,ae(K,#D)do
local M,N=H(L),E[L]
M.Button.Visible=L<=K
if L<=K then
M.Name.Text,M.Path.Text=N.Name,N.Path
a.ShowTab(F,M.Icon,M.Letter,N.Tab)end end
B.CanvasPosition,B.CanvasSize=Vector2.zero,b(0,K*k)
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
local l=i-j*2
function a.Answer(m,n,o)
local p=o.Main
local function q()
return if p then 0 elseif o.Bare then 1 else a.Button.Clear(o)end
local r=if p then.6 elseif o.Bare then 1 else a.Button.Rim(o)
local s=g(c("TextButton",{Name="Answer",ZIndex=3},m),{BackgroundColor3=function()
return p and as(1,1,1)or a.Button.Color(o)end,BackgroundTransparency=q})
ao.Corner(s,9,"ButtonCorner",9)
g(c("UIGradient",{},s),p and{Color=a7}or a8("Buttons",90))
local t=g(ao.Border(s,r),{Color=o.Risky and"Danger"or p and"Accent"or"Rim"})
local u=g(ar(s,{Text=ap(n),TextSize=13,TextXAlignment=aq.Center,Position=b(6,0),Size=d(1,-12,1,0),ZIndex=4}),{TextColor3=function()
return p and aO()or a.Button.Text(o)end,TextTransparency=function()
return o.Off and.55 or 0 end})
s.MouseEnter:Connect(function()
if o.Off then
return end
ad(s,h.Hover,{BackgroundTransparency=ae(0,q()-.1)})
ad(t,h.Hover,{Transparency=.15})
at"Hover"end)
s.MouseLeave:Connect(function()
ad(s,h.Leave,{BackgroundTransparency=q()})
ad(t,h.Leave,{Transparency=r})end)
return s,u end
function a.Variant(m)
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
local z=c("Frame",{Name="Dialog",Size=b(i,0),ClipsDescendants=true})
local A=z
bx(z,12,40)
local function B()
return p.TitleColor or aa.TextPrimary end
local C=p.Icon and aH(z,p.Icon,nil,18,3)
local D=C and 26 or 0
if C then
C.Position=b(j+9,j+10)
g(C,{ImageColor3=B})end
local function E(F,G,H,I,J)
return g(ar(z,{Name=F,Text=ap(G),FontFace=I,TextSize=H,RichText=F=="Description",TextWrapped=true,TextTruncate=aK.None,TextYAlignment=Enum.TextYAlignment.Top,AutomaticSize=aA.Y,ZIndex=3}),{TextColor3=J})end
local F=E("Title",p.Title or"Are you sure?",15,nil,B)
F.Position,F.Size=b(j+D,j),b(l-D,0)
local G=E("Description",p.Description or p.Text or"",13,aw,function()
return p.DescriptionColor or aa.TextSecondary end)
G.Size=b(l,0)
local function H(I,J)
local K=#v>0 and 16+k or 0
G.Visible=G.Text~=""
if G.Visible then
local L=m.Holder.Size.Y.Offset-16-j*2-I-8-K
if J>L then
J,G.AutomaticSize,G.TextTruncate,G.Size=L,aA.None,aK.AtEnd,b(l,L)end
G.Position=b(j,j+I+8)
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
return if L.Order==M.Order then ap(L.Key)<ap(M.Key)else L.Order<M.Order end)
for L,M in ab(v)do
local N,O=ah((L-1)*(l+8)/#v),ah(L*(l+8)/#v)-8
M.Button.AnchorPoint,M.Button.Position,M.Button.Size=ac(0,1),d(0,j+N,1,-j),b(O-N,k)end
J()end
s=s or{}
local function L(M,N)
for O,P in ab(v)do
if P.Key==M then
return N(P)end end end
function s._again()
m:Ask(p,nil,r,s,v)end
function s:Dismiss()
aI(o,s)
s.Destroyed=true
if r and e.Dialogues[r]==s then
e.Dialogues[r]=nil end
if w then
w=false
m:ClosePopup(y)
m.AskAgain()end end
function s:SetTitle(M)
p.Title=M
F.Text=ap(M)end
function s:SetDescription(M)
p.Description=M or""
G.Text,G.AutomaticSize,G.TextTruncate,G.Size=ap(M or""),aA.Y,aK.None,b(l,0)
J()end
function s:RemoveFooterButton(M)
L(M,function(N)
N.Button:Destroy()
aI(v,N)
K()end)end
function s:SetButtonDisabled(M,N)
L(M,function(O)
O.Look.Off=N
ad(O.Label,h.Hover,{TextTransparency=N and.55 or 0})end)end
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
ax(S,function()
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
local N=H(b9(F.Text,15,l-D),b9(G.Text,13,l))
local O=q
if O then
m:PlacePopup(z,O,8,N)else
z.Position=b(ah((m.Holder.Size.X.Offset-i)/2),I(N))
O=c("Frame",{Name="Middle",BackgroundTransparency=1,AnchorPoint=ac(.5,.5),Position=d(.5,0,0,z.Position.Y.Offset+N/2),Size=b(80,2)},m.Holder)end
x=h.Pour(m,z,O,i,N,true)
A=z.Inner
for P,Q in ab{F,G}do
Q:GetPropertyChangedSignal"AbsoluteSize":Connect(J)end
local P=c("TextButton",{Name="Shade",BackgroundColor3=as(),BackgroundTransparency=1,Size=ag(1,1),ZIndex=0},x.Shell)
am(P,e.CornerRadius)
ad(P,h.Enter,{BackgroundTransparency=.55})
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
ax(h.Move.Time,function()
O:Destroy()end)end
ad(P,h.Exit,{BackgroundTransparency=1})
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
local l={FontFace=aw,TextWrapped=true,TextTruncate=aK.None,AutomaticSize=aA.Y,Size=ag(1,0)}
local m={Title="FishyUI",IconSize=b(30,30),LoadingIconTweenTime=1,CurrentStep=0,TotalSteps=10,ShowSidebar=false,AutoResizeHeight=false,AlwaysOnTop=true,WindowWidth=450,WindowHeight=275,ContentWidth=450,SidebarWidth=250,IsError=false,Destroyed=false}
function e:CreateLoading(n)
if self.ActiveLoading then
warn"[FishyUI] there is a loading screen already"
return self.ActiveLoading end
cD(self)
local o=aZ(m,n)
o.BaseWindowHeight,o.WindowErrorHeight=o.WindowHeight,o.WindowHeight
local p={Info=o,Window={},Found={}}
local q,r,s,t=cE(p,"Loading",a.Current.set.WindowCorner or self.CornerRadius,o.AlwaysOnTop)
o.ScreenGui=q
r.Position,r.Visible,t.Active,s.Scale=ag(.5,.5),true,true,.9
aU.Dialog(p)
local function u(v,w,x)
return c("Frame",{Name=v,BackgroundTransparency=1,LayoutOrder=x,ZIndex=3},w)end
local function v(w,x,y,z)
local A=bM(x)
return A and e:CreateIcon(A,{AnchorPoint=ac(.5,.5),Position=ag(.5,.5),Size=y,ImageColor3=function()
return z or A.IconName and aa.Accent or as(1,1,1)end},false,w)end
local w,x=u("TopBar",t),j
w.Active=true
w.InputBegan:Connect(function(y)
if not aP(y)then
return end
local z,A=y.Position,r.Position
aV(y,function(B)
r.Position=A+b(B.X-z.X,B.Y-z.Y)end)end)
local y=v(w,o.Icon,o.IconSize)
if y then
local z=o.IconSize.X.Offset
y.Position,x=d(0,j+z/2,.5,0),j+z+10 end
g(ar(w,{Text=o.Title,TextSize=16,Position=b(x,0),Size=d(1,-x-j,1,0)}),{TextColor3="TextPrimary"})
g(c("Frame",{Position=d(0,j,1,0),Size=d(1,-j*2,0,1),BackgroundTransparency=.82},w),{BackgroundColor3="Rim"})
local function z(A,B,C)
local D=u("Page",t)
D.Position=b(j,A)
return D,a1(D,B),function(E,F,G,H)
return g(ar(D,aZ(l,{LayoutOrder=E,TextSize=F,TextXAlignment=C,FontFace=H or aw})),{TextColor3=G})end end
local A,B,C=z(i,12,aq.Center)
B.VerticalAlignment=Enum.VerticalAlignment.Center
local D=u("IconHolder",A,1)
D.Size=b(64,64)
local E,F=C(2,16,"TextPrimary",br),C(3,13,"TextSecondary")
E.Visible,F.Visible=false,false
local G,H=u("Steps",A,4),aG()
local I,J=a.Bar(G,1,"TextMuted",H),a.Bar(G,2,"Accent",H)
local K=C(5,12,"TextMuted")
local L,M,N=z(i+j,8,aq.Left)
L.Visible=false
N(1,16,"Danger",br).Text="Error"
local O,P=N(2,13,"TextSecondary"),u("Buttons",L,3)
P.Size,P.AutomaticSize=ag(1,0),aA.Y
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
local U=c("Frame",{BackgroundTransparency=1,Position=b(10,10),Size=b(44,44)},D)
c("UICorner",{CornerRadius=aC(.5,0)},U)
T=c("UIGradient",{Transparency=aY(0,0,.35,.1,.8,.85,1,.9)},g(c("UIStroke",{Thickness=4},U),{Color=function()
return S or aa.Accent end}))end
local U=o.LoadingIconTweenTime
Q=U>0 and ad(T,TweenInfo.new(U,Enum.EasingStyle.Linear,Enum.EasingDirection.Out,-1),{Rotation=360})end
a.Setters(o,{"LoadingIcon","LoadingIconColor","LoadingIconTweenTime"},R)
R()
local S=u("SideBar",t)
S.Visible=false
local T=c("Frame",{Position=b(0,8),Size=d(1,-8,1,-16)},S)
bI(T,10)
local U=g(c("ScrollingFrame",{BackgroundTransparency=1,Size=ag(1,1),CanvasSize=d(),AutomaticCanvasSize=aA.Y,ScrollBarThickness=2},T),{ScrollBarImageColor3="Rim"})
aR(U,12,12,12,12)
a1(U,f.ElementGap)
local V=bN(p)
local W,X=V.Scope,bg(p,V)
function V.Attach()end
X.Frame,X.Container,X.BoxHolder,X.Tab,o.Sidebar=U,U,U,X,X
X.Elements,X.DependencyBoxes,X.DependencyGroupboxes,X.Tabboxes={},{},{},{}
function X:Resize()end
local function Y()
o.CurrentStep=af(o.CurrentStep,0,o.TotalSteps)
local Z=G.Size.X.Offset//bf
I(0,Z,Z,Z*bf,.78)
J(0,ah(Z*o.CurrentStep/ae(1,o.TotalSteps)+.5),Z,Z*bf,0)
K.Text=string.format("%d/%d",o.CurrentStep,o.TotalSteps)end
a.Setters(o,{"CurrentStep","TotalSteps"},Y)
local function Z(_)
return _.AbsoluteContentSize.Y/s.Scale end
function o:UpdateLayout()
if o.Destroyed then
return end
local _,cO=o.ShowSidebar,bc()
local cP=e.IsMobile and cO.X<cO.Y
local cQ=_ and o.ContentWidth or o.WindowWidth
if cP then
cQ=ai(cQ,cO.X-24)end
local cR=cQ-j*2
w.Size,L.Size=b(cQ,i),b(cR,0)
if o.IsError then
o:RecalculateErrorHeight()end
local cS=o.IsError and o.WindowErrorHeight or o.WindowHeight
A.Size=b(cR,cS-i)
G.Size=b(af(cR*.7//bf,1,a5)*bf,4)
Y()
local cT=ac(cQ,cS)
if cP then
S.Position,S.Size=b(8,cS),b(cQ-8,k)
if _ then
cT+=ac(0,k)end else
S.Position,S.Size=b(cQ,0),b(o.SidebarWidth,cS)
if _ then
cT+=ac(o.SidebarWidth,0)end end
ad(s,h.Move,{Scale=ai(1,(cP and 1 or f.ViewportFill)*cO.X/cT.X,cO.Y*f.ViewportFill/cT.Y)*a.ScaleFor(cT.X,cT.Y)})
ad(r,r.Size.X.Offset>0 and h.Move or h.Now,{Size=b(cT.X,cT.Y)})
if _==not W.hidden then
return end
W.hidden=not _
if _ then
S.Visible=true
V:Schedule()
b0(W)
V:CatchUp()else
ax(h.Move.Time,function()
S.Visible=not W.hidden end)end end
a.Setters(o,{"WindowHeight","WindowWidth","ContentWidth","SidebarWidth"},o.UpdateLayout)
function o:RecalculateLoadingHeight()
if o.AutoResizeHeight then
o.WindowHeight=ae(o.BaseWindowHeight,i+j*3+Z(B))end end
function o:RecalculateErrorHeight()
o.WindowErrorHeight=i+j*2+Z(M)end
local function _(cO,cP)
cO.Text,cO.Visible=cP,cP~=""
o:RecalculateLoadingHeight()
o:UpdateLayout()end
function o:SetMessage(cO)
_(E,cO)end
function o:SetDescription(cO)
_(F,cO)end
function o:ShowSidebarPage(cO)
o.ShowSidebar=cO
o:UpdateLayout()end
function o:SetErrorMessage(cO)
_(O,cO)end
function o:ShowErrorPage(cO)
o.IsError,A.Visible,L.Visible=cO,not cO,cO
o:ShowSidebarPage(o.ShowSidebar and not cO)end
function o:SetErrorButtons(cO)
P:ClearAllChildren()
c("UIListLayout",{FillDirection=Enum.FillDirection.Horizontal,HorizontalAlignment=Enum.HorizontalAlignment.Right,Padding=aC(0,8),Wraps=true},P)
local cP={}
for cQ in pairs(cO)do
aj(cP,cQ)end
table.sort(cP,function(cQ,cR)
return ap(cQ)<ap(cR)end)
for cQ,cR in ab(cP)do
local cS=cO[cR]
local cT=ap(cS.Title or cR)
local cU=a.Answer(P,cT,a.Variant(cS.Variant))
cU.Size=b(aD(cT,13,av.GothamBold)+30,30)
cU.MouseButton1Click:Connect(function()
at"Press"
e:SafeCallback(cS.Callback,o)end)end
o:UpdateLayout()end
function o:Destroy()
if o.Destroyed then
return end
o.Destroyed,e.ActiveLoading=true,nil
p:ClosePopup()
if Q then
Q:Cancel()end
q:Destroy()
V:Drop()
task.defer(b8)
if not e.Toggled then
e:Toggle(true)end end
function o:Continue()
o:Destroy()end
if self.Toggled then
self:Toggle(false)end
self.ActiveLoading=o
bU(q)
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
e.MinSize=ac(480,360)
e.IsRobloxFocused,e.SearchText=true,""
local m
function i()
if not m then
m=c("ScreenGui",{Name="FishyUIFloats",ResetOnSpawn=false,ZIndexBehavior=Enum.ZIndexBehavior.Sibling,DisplayOrder=1001})
if not e.Unloaded then
bU(m)end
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
return bF()>.5 end
if p:find"%l+Info$"then
return h.Move end
return(p:find"Cursor"or p:find"^Update")and n or nil end})
e.Cursor=setmetatable({},{__index=function()
return n end})
e.Tabs={}
function e:AddToRegistry(o,p)
bD(o)
self.Registry[o]=p end
function e:RemoveFromRegistry(o)
bD(o)end
function e:UpdateColorsUsingRegistry()
local o,p=self.Scheme,{}
for q,r in pairs(o)do
if(a.Synced[q]or r)~=r then
p[q]=r end end
if p.Font then
self:SetFont(p.Font)end
if not next(p)then
return bj()end
local q,r=p.AccentColor,p.BackgroundColor
p.Accent=q and q:Lerp(as(1,1,1),.2)
if r then
p.DarkColor=p.DarkColor or r:Lerp(as(),.2)end
self:ApplyScheme(p,true)
bE()end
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
local t=bY:GetTextBoundsAsync(c("GetTextBoundsParams",{Text=o,RichText=true,Font=p,Size=q*s,Width=r and r*s or bc().X-32}))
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
return bM(o)end
e.GetCustomIcon=e.GetIcon
function e:ApplyLucideIcon(o,p,q)
o.Rotation=q or o.Rotation
return self:ApplyIcon(o,p)end
function e:MakeLine(o,p)
return g(c("Frame",aZ({BackgroundTransparency=.8,ZIndex=o.ZIndex},p),o),{BackgroundColor3="Rim"})end
function e:AddOutline(o)
local p=g(ao.Border(o),{Color="Rim",Transparency=bw})
return p,p end
function e:MakeOutline(o,p,q)
local r=c("Frame",{BackgroundTransparency=1,Size=ag(1,1),ZIndex=q or 1},o)
am(r,p or 0)
self:AddOutline(r)
return r,r end
function j(o)
local p,q=o:FindFirstAncestorWhichIsA"LayerCollector",o.Position
local r=p.AbsolutePosition-o.AbsolutePosition
local s=r+(p.AbsoluteSize.X>0 and p.AbsoluteSize or bc())-o.AbsoluteSize
return function(t)
o.Position=q+b(ae(r.X,ai(t.X,s.X)),ae(r.Y,ai(t.Y,s.Y)))end end
function k(o,p)
return o.InputBegan:Connect(function(q)
local r=aP(q)and p()
if not r then
return end
local s,t=q.Position,false
aV(q,function(u)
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
local s,t=bO(q,function()
return r.Disabled and p or not r.Disabled and o end)
local u=q.Destroying:Connect(function()
r:Destroy()end)
r.Signals={self:GiveSignal(s),self:GiveSignal(t),self:GiveSignal(u)}
function r:Destroy()
for v,w in ab(r.Signals)do
w:Disconnect()
aI(e.Signals,w)end
if e.Window then
e.Window._W:HideTooltip(q)end end
return r end
function l(o)
am(o,10)
return e:AddOutline(g(o,{BackgroundColor3=function()
return bk(.5)end})),bd(o,10,1)end end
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
return((u>0 and u or bc().X)-12)/(v and v.Scale or 1)end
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
u.Position=b(6,y)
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
if ao.Bound[y]then
ao.Bound[y]()end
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
aI(n,w)end
function o(w,x)
for y,z in ab(table.clone(n))do
if not z.Parent then
v(z)end end
w.Active=true
w.Parent=i()
if not x then
e.Scales[w]=c("UIScale",{Scale=a.ScaleFor(200,40)},w)end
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
local x,y=s and not w and t+6 or 0,if w then.5 elseif ap(self._side):lower()=="right"then 1 else 0
local z=w and b(t+12,t+12)or b(ai(aD(u,14,av.GothamBold)+m*2+x,p(r)),math.ceil(18+(14+v*17)*a4()))
r.TextXAlignment=aq[x==0 and"Center"or y==0 and"Right"or"Left"]
if s then
s.Size,s.Position=b(t,t),d(y,(.5-y)*t,.5,0)end
if z==r.Size then
return end
r.Size=z
if r.Parent then
j(r)(Vector2.zero)end end
function q:SetText(r)
self._ui.Text=ap(r)end
function q:SetVisible(r)
self._ui.Visible=r end
function q:SetIcon(r)
if self.IconImage then
self.IconImage:Destroy()end
self.IconImage=aH(self._ui,r,nil,16,2)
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
aI(n,self._ui)
e.Scales[self._ui]=nil
self._ui:Destroy()end
local function r(s,t,u)
local v=c(s,{Name="Float",BackgroundTransparency=0,TextSize=14,RichText=true,TextTruncate=aK.AtEnd,Text=ap(t.Text or"")})
local w,x=l(ba(g(v,{FontFace=bb.Bold.FontFace,TextColor3="TextPrimary"})))
aR(v,m,0,m)
x.Position,x.Size=b(-m,0),d(1,m*2,1,0)
local y=setmetatable({Connections={},Destroyed=false,_ui=v,_side=t.IconPosition,_size=t.IconSize or u},q)
y[s:sub(5)]=v
y:SetIcon(t.Icon)
local function z()
y:_fit()end
ao.Bind(v,z)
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
ad(w,h.Hover,{Transparency=0})
at"Hover"end)
v.MouseLeave:Connect(function()
ad(w,h.Leave,{Transparency=bw()})end)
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
local t=c("Frame",{Name="Float",AutomaticSize=aA.XY})
ao.Bind(t,function()
t.Size=b(ai(aD(s,14,av.GothamBold)+m*2,p(t)),35)end)
l(t)
local u=g(ar(t,{Text=s,Size=d(1,0,0,34),Active=true}),{TextColor3="TextPrimary"})
local v=c("Frame",{Name="Container",BackgroundTransparency=1,AutomaticSize=aA.XY,Position=b(0,35),Size=ag(1,0)},t)
a1(v,7)
aR(v,7,7,7,7)
self:MakeDraggable(t,u,true)
o(t)
return t,v,u,self:MakeLine(t,{Position=b(0,34),Size=d(1,0,0,1)}),aR(u,m)end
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
local j=2/255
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
aM.Release()end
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
bj(m)
bE()
self:UpdateKeybindFrame()
local p=self.Window and self.Window._W
if p and p.Customizing then
p.Customizing.Refresh()end end
if b4()then
n=true end
local p=self.Window
local q=p and p._W
if n then
ao.Apply()end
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
self.ThemeMorph=bq.Heartbeat:Connect(function(y)
u+=y
if u>=l then
return o()end
if u-v<1/61 then
return end
v=u
local z=cq:GetValue(u/l,Enum.EasingStyle.Quint,Enum.EasingDirection.Out)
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
C[D+1]=bh(E,a.Sample(B.a.Stops,E):Lerp(a.Sample(B.b.Stops,E),z))end
a.Painted[A]={Sequence=aS(C),Color=B.b.Color,Stops=B.b.Stops,Angle=B.a.Angle+(B.b.Angle-B.a.Angle)*z}end
bj(true,not(q and q.Holder.Visible),x and x())end)else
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
if not l and not rawget(aT,k)then
return k==a.DEFAULT_NAME end
if not self:_mayRestyle()then
return true end
local m=l and a.Copy(l.look)or{base=k,paint={},set={}}
m.name,m.mine=k,l~=nil
self.AccentGradient=nil
self:_showLook(m,i)
a.Save(self.PlayerActed)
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
bj(true)
bE()
local o=self.Window and self.Window._W
if o and o.Customizing then
o.Customizing.Refresh()end end
function e:FactoryReset()
a.ClearPrefs()
cl()
self.AccentGradient=nil
self:_showLook({base=a.START,paint={},set={}},i)
a.Save(true)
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
n.Accent=k.AccentColor:Lerp(as(1,1,1),.22)end
if n.PaneMid and not k.Deep then
local o=n.PaneMid.G<.5
n.Deep=o and n.PaneMid:Lerp(as(),.62)or as(1,1,1)
n.CardFill=k.CardFill or(o and.5 or.64)
n.Ink=(n.PaneBottom or aa.PaneBottom):Lerp(as(),o and.3 or.8)end
if k.PaneTransparency and not k.WindowClear then
n.WindowClear,n.PopupClear=ai(k.PaneTransparency*.5,.16),0 end
self:_showLook(m,nil,l)
if self.PlayerActed and not l then
a.Save(true)end
return true end
function e:GetScheme()
return table.clone(aa)end
function e:SetDPIScale(k)
self.DPIScale=(tonumber(ap(k):match"[%d.]+")or 100)/100
a.ScaleSet=true
if self.Window then
self.Window:_rescale()
self.Window._W.OnViewportChanged()end
self:_rescaleRest()end
function e:_rescaleRest()
for k,l in pairs(self.Scales)do
l.Scale=a.ScaleFor(200,40)end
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
an.Stop()
ay.Stop()
aM.Stop()
for k in pairs(table.clone(b1))do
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
aL(bo)
aL(bA)
if a2 then
pcall(function()
a2:Destroy()end)end
if bP then
pcall(function()
bP:Destroy()end)end
for k,l in pairs(a.Voices)do
pcall(function()
l:Destroy()end)end
aL(a.Voices)
a.Forget()
aL(aE.New)
aL(aE.Lists)end
local k,l=pcall(getgenv)
l=k and l or _G
l.Library=e
return e end
