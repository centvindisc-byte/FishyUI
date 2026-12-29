-- Generated from src/ by tools/build.sh: edit src/, not this. To write a script with it, read API.md instead.
--[[
    FishyUI — liquid glass UI library by Fishy Studios
    Drop-in API replacement for deividcomsono/Obsidian

    Target : Roblox client, Luau, any executor. Also previews in Studio edit mode.
    Load   : loadstring(game:HttpGet("https://raw.githubusercontent.com/centvindisc-byte/FishyUI/main/Library.lua"))()
]]
local d,c,ag,ao,ad,as,ae,ai,af,ah,ak,aj,aq,aw,ab,al,aB,aI,bf,aJ,aK,aR,ar,av,aX,aS=UDim2.new,UDim2.fromOffset,UDim2.fromScale,UDim.new,Vector2.new,Color3.new,math.max,math.min,math.clamp,math.floor,math.abs,table.insert,Enum.TextXAlignment,task.delay,ipairs,typeof,Enum.AutomaticSize,Enum.UserInputType,ColorSequenceKeypoint.new,Enum.TextTruncate,table.clear,ColorSequence.new,tostring,Enum.Font,Enum.ScrollingDirection,Enum.ApplyStrokeMode
local function aQ(i)
local j=game:GetService(i)
return al(cloneref)=="function"and cloneref(j)or j end
local bw=aQ"GuiService"
local bU=aQ"HttpService"
local a8=aQ"Players"
local bm=aQ"RunService"
local bV=aQ"TextService"
local cm=aQ"TweenService"
local aN=aQ"UserInputService"
local bW=aQ"Workspace"
local function aY(...)
local i,j={},{...}
for k=1,#j,2 do
aj(i,NumberSequenceKeypoint.new(j[k],j[k+1]))end
return NumberSequence.new(i)end
local bn=Font.fromEnum(av.GothamBold)
local ay=Font.new(bn.Family,Enum.FontWeight.Medium)
local bX=Font.fromEnum(av.RobotoMono)
local aC={Bold=bn,Medium=ay,Mono=bX,Room=1}
local aT={Dusk={"323337 292A2E 232427 B2B5C0 AAADB8 8C8F9A D6D9E4 0E0E11 9DB3E0 7B93C8 F4F5F9 A8ABB6 060609 F1F2F6 BABDC7 9497A2","0.04 0.88 0.72 0.97 0.62 0.62",Deep="191A1D",CardFill=.66,Calm=.6},Slate={"242933 1A1E26 14171E 96A4BC 92A0B8 74829C C8D6EE 06080C 86AAD2 6A8FBB F2F6FB 98A4B8 020408 EEF2F8 B0BACA 8893A6","0.04 0.88 0.72 0.97 0.62 0.62",Deep="0F1218",CardFill=.66,Calm=.6},Sand={"353332 2A2827 222120 BEB8B0 B6B0A8 98928A E6DFD6 100F0E D6BA96 BFA079 FAF7F3 B4AEA6 080706 F5F3F0 C5C0B9 A09A92","0.04 0.88 0.72 0.97 0.62 0.62",Deep="1B1A19",CardFill=.66,Calm=.6},Amethyst={"261642 0F091B 07030F E2D2FF E8E0FF C0A6F8 DECEFF 000000 CD91FF 9D5BFF FFFFFF B2A0CD 030108 F8F6FD C0B7D8 968BB4","0.3 0.66 0.5 0.9 0.72 0.55"},Glacier={"183250 0A1526 040712 CEEAFF DEF0FF 94C6F4 C8E6FF 000814 7CD0FF 3E96EE FFFFFF 9AB8D2 01040A F4FAFF B4CCE2 809AB4","0.44 0.46 0.34 0.82 0.66 0.62",Clear=.09},Sakura={"4E1E38 1C0A18 0B040C FFD8EA FFE4F0 F6A2CC FFD2E6 0A0006 FF8EC2 E85298 FFFFFF D6AAC0 080206 FFF7FB E6C0D2 B28A9E","0.3 0.62 0.48 0.9 0.72 0.55"},Aurora={"10423E 091822 0D0618 C6FFEC D6FFF2 96CEEE BEFAE4 000808 62F2C2 26C696 FFFFFF 9ACEC0 010606 F2FFFA B0DED0 7CAA9E","0.3 0.6 0.45 0.88 0.72 0.55",Clear=.09},Onyx={"24221F 131211 0A0A09 96886E D2C4AA 968468 ECD4A4 000000 EAC278 C69646 FCF6EA ACA292 000000 F6F1E8 C0B7A8 8A8276","0.04 0.9 0.7 1 0.6 0.35"},Frost={"FCFDFF EAEFF8 D6DEEE A0AECC FFFFFF CED8EC 2E4074 2E4074 4070F0 2852D6 FFFFFF 606A84 1E2848 161A28 465068 7A8498","0.16 0.3 0.42 0.78 0.93 0.72"},Neon={"240836 0D0419 04020C FF54CC FF8CDE 5CDEFF FF7ADE 000000 48ECFF FF48C0 FFFFFF CC98E0 961496 FFF4FC DEB6E8 A27AB2","0.2 0.42 0.08 1 0.58 0.62"},Ember={"522610 1F0E08 0C0604 FFD6B2 FFE4CC F0A064 FFD0A2 080200 FF9E4A E86A28 FFFAF4 D6B092 0A0402 FFF8F0 E8C4A8 B08A6E","0.28 0.62 0.5 0.88 0.72 0.55"},Midnight={"08080A 030304 000000 484854 787882 50505A FFFFFF FFFFFF 8EA2FF 6270F2 F2F2F8 8E8E98 000000 EEEEF4 A2A2AC 666670","0.02 1 0.25 1 0.95 0.3"},Smoke={"303036 151518 08080A ECECF2 F0F0F6 B2B2BE F0F0F8 000000 EEEEF6 AAAAB8 1C1C20 AAAAB2 000000 F8F8FA C0C0C6 8C8C94","0.34 0.6 0.55 0.88 0.72 0.55",Clear=.1}}
local cE={"PaneTop PaneMid PaneBottom Rim EdgeMid EdgeLow LensTint Field Accent AccentDeep Knob Glyph Shadow TextPrimary TextSecondary TextMuted","PaneTransparency EdgeTransparency BorderTransparency SheenTransparency FieldTransparency ShadowTransparency"}
for i,j in pairs(aT)do
local k={Warning=Color3.fromRGB(255,198,112),Danger=Color3.fromRGB(255,112,132),Success=Color3.fromRGB(110,232,160)}
for l,m in ab(cE)do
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
local j={bf(0,i[1].color)}
local k=0
for l,m in ab(i)do
local n=af(m.position,0,1)
if n>k+.001 and n<.998 then
aj(j,bf(n,m.color))
k=n end end
aj(j,bf(1,i[#i].color))
return aR(j)end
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
i=ar(i or""):gsub("%c",""):gsub("^%s+",""):gsub("%s+$","")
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
writefile("FishyUI/"..i,al(j)=="table"and bU:JSONEncode(j)or j)end)end
do
local i
local function j()
local k=a.Read"looks.json"
if not k then
return end
local l,m=pcall(bU.JSONDecode,bU,k)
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
aK(a.Saved)
for o,p in ab(l.saved)do
k(p)end
return n end end
function a.Find(i)
for j,k in ab(a.Saved)do
if k.name==i then
return k,j end end
return nil end
function a.Relist()
aK(a.Order)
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
return aR{bf(0,i),bf(l or.5,j),bf(1,k)}end
function a.WindowColor()
if a.Painted.Window then
return a.Painted.Window.Sequence end
local i=aa.LensTint
local j=as(i.R*.6,i.G*.6,i.B*.6)
local k=if aa.PaneMid.G<.5 then ai(aa.PaneTransparency,.3)*.9 else 0
return a.Blend(aa.PaneTop:Lerp(j,k),aa.PaneMid:Lerp(j,k),aa.PaneBottom:Lerp(j,k))end
local function cn()
local i=aa.SheenTransparency
return aY(0,i,.55,i+(1-i)*.65,1,1)end
local h
do
local function i(j,k)
return TweenInfo.new(j,Enum.EasingStyle[k],Enum.EasingDirection.Out)end
h={Now=i(0,"Quad"),Press=i(.1,"Quad"),Hover=i(.18,"Quart"),Leave=i(.32,"Quart"),Enter=i(.26,"Quint"),Exit=i(.16,"Quad"),Move=i(.4,"Quint")}end
local aU={}
local g={ViewportFill=.94,MinWindow=ad(600,400),FooterHeight=28,ResizeGrip=18,HeaderButton=32,SliceBaseRadius=18,GlowRingInset=28,SidebarWidth=208,SidebarInset=12,SidebarPad=4,BrandHeight=56,TabHeight=38,TabGap=4,TabRadius=10,IconX=12,IconSize=16,SubHeight=28,DrawerPadTop=2,DrawerPadBottom=6,BeadHeight=24,DragHold=.22,DragSlop=8,LiftScale=1.03,PageHeaderHeight=60,PagePadding=14,ColumnGap=12,CardPadding=12,CardRadius=12,ElementGap=8,RowHeight=30,Grip=72,TapSlop=6,PingGood=100,PingFair=200}
g.RailX=g.IconX+g.IconSize/2
g.LabelX=g.IconX+g.IconSize+12
local ax={Grip=1400,Quick=900,Move=520,Glide=150,Give=.9}
local bY={TabLens={Height=g.TabHeight,MaxStretch=22,StretchPerSpeed=.045,Squash=5,PressX=4,PressY=2,FlareRest=.62,FlarePeak=.24},Bead={Height=g.BeadHeight,MaxStretch=9,StretchPerSpeed=.035,Squash=1,PressX=0,PressY=0},Slot={Height=g.TabHeight,MaxStretch=12,StretchPerSpeed=.04,Squash=3,PressX=0,PressY=0},ListLens={Height=28,MaxStretch=10,StretchPerSpeed=.03,Squash=3,PressX=0,PressY=0}}
local e={LocalPlayer=a8.LocalPlayer,IsMobile=aN.TouchEnabled and not aN.KeyboardEnabled,ScreenGui=nil,Window=nil,KeybindFrame=nil,Toggled=false,Unloaded=false,Options={},Toggles={},Labels={},Buttons={},DependencyBoxes={},Signals={},UnloadSignals={},Icons={},Themes=aT,ThemeOrder=a.Order,Theme=a.DEFAULT_NAME,StartTheme=a.START,Language="en",FontFamily="Gotham",AccentGradient=nil,Registry={},ActivityLog={},ActivityListeners={},CornerRadius=14,DPIScale=1,NotifySide="Right",ShowCustomCursor=true,CursorStyles={"Default"},ForceCheckbox=false,ShowToggleFrameInKeybinds=true,ToggleKeybind=Enum.KeyCode.RightControl,Scheme={BackgroundImage=""}}
a.Scheme={BackgroundColor="PaneMid",MainColor="PaneTop",AccentColor="AccentDeep",FontColor="TextPrimary",RedColor="Danger",DarkColor="PaneBottom",OutlineColor=function()
return aa.PaneTop:Lerp(aa.AccentDeep,.35)end,DestructiveColor=function()
return aa.Danger end,WhiteColor=function()
return as(1,1,1)end,Red="Danger",Dark="PaneBottom",Font=function()
return aC.Bold end}
a.Synced={}
local b
do
local i={TextButton={Text="",AutoButtonColor=false},TextLabel={BackgroundTransparency=1,TextSize=14,TextXAlignment=aq.Left,TextTruncate=aJ.AtEnd}}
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
local l=cm:Create(i,j,k)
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
local l=b("UIStroke",{ApplyStrokeMode=aS.Border,Transparency=k},j)
ap.Bound[l]=i
if ap.Get("Border",1)~=1 then
i(l)end
return l end end
local bo={}
local function a2()
return ap.Get("TextSize",100)/100 end
local function a9(i)
local j=i.TextSize
bo[i]=j
if a2()~=1 then
i.TextSize=j*a2()end
return i end
function ap.Apply()
local i=a2()
for j,k in pairs(bo)do
if j.Parent==nil then
bo[j]=nil else
j.TextSize=k*i end end
for j,k in pairs(ap.Bound)do
if j.Parent==nil then
ap.Bound[j]=nil else
k(j)end end end
local au
local function bx(i)
if al(i)=="function"then
return i()end
local j=aa[i]
if j==nil and a.Scheme[i]then
return bx(a.Scheme[i])end
return j end
local function co(i)
for j,k in ab(i)do
local l=e.Registry[k[1]]
k[3]=k[3]or l and l[k[2]]or k[1][k[2]]end
return function(j,k)
for l,m in ab(i)do
local n=m[3]
if al(n)~="number"then
n=bx(n)end
local o=1-(1-n)*j
if m[4]then
m[4]:Cancel()end
m[4]=k and ac(m[1],k,{[m[2]]=o})
if not k then
m[1][m[2]]=o end end end end
local bg=nil
local bp={Members={}}
local bL={bp}
local function cF(i)
local j={hidden=i,stale=false,Members={}}
aj(bL,j)
return j end
setmetatable(e.Registry,{__newindex=function(i,j,k)
rawset(i,j,k)
bp.Members[j]=k end})
local f,by,b6,bh,bZ
do
local i=setmetatable({},{__index=function(i,j)
local k={}
i[j]=k
return k end})
local j={}
function by(k)
local l=j[k]or bp
l.Members[k],j[k],i[k],e.Registry[k]=nil,nil,nil,nil end
local k=0
function b6()
for l in pairs(e.Registry)do
if l.Parent==nil then
by(l)end end
for l in pairs(ap.Bound)do
if l.Parent==nil then
ap.Bound[l]=nil end end
for l in pairs(bo)do
if l.Parent==nil then
bo[l]=nil end end end
function f(l,m)
local n,o=e.Registry[l],i[l]
if not n then
n={}
rawset(e.Registry,l,n)
j[l]=bg
local p=bg or bp
p.Members[l]=n
k+=1
if k>=1000 then
k=-math.huge
task.defer(function()
k=0
if not e.Unloaded then
b6()end end)end end
for p,q in pairs(m)do
local r=bx(q)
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
return by(n)end
local r=i[n]
for s,t in pairs(o)do
local u
if l[t]then
u=q[t]
if u==nil then
u=t()
q[t]=u end else
u=bx(t)end
if u~=nil and(r[s]~=u or not(p or s=="Rotation"))then
r[s]=u
n[s]=u end end end
function bh(n,o,p)
local q={}
for r,s in ab(bL)do
if s.hidden or(o and s~=bp)then
s.stale=true else
for t,u in pairs(s.Members)do
if not(p and p[t])then
m(t,u,n,q)end end end end end
function bZ(n)
if not n.stale then
return end
n.stale=false
local o={}
for p,q in pairs(n.Members)do
m(p,q,false,o)end end
function a.Forget()
for n,o in ab{e.Registry,i,j,bL,bp.Members,ap.Bound,bo}do
aK(o)end end end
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
local function aM()
local i={}
return function(j,k,l)
local m=i[j]
if not m then
m={}
i[j]=m elseif m[k]==l then
return end
m[k]=l
j[k]=l end end
local a5
do
local i,j,k
a5=a.Shared(function()
local l=a.Painted.Accent
if l then
return l.Sequence end
if i~=aa.AccentDeep or j~=aa.Accent then
i,j=aa.AccentDeep,aa.Accent
k=aR(i,j)end
return k end)end
local function cp()
local i=a.Painted.Toggles
return i and i.Sequence or a5()end
local function cG()
local i=a.Painted.Sliders
return i and i.Sequence or a5()end
a.PLAIN=aR(as(1,1,1))
local cq={}
local function a6(i,j,k)
local l=i..j..(k and"+"or"")
local m=cq[l]
if m then
return m end
m={Color=a.Shared(function()
local n=a.Painted[i]
if n then
return n.Sequence end
return k and k()or a.PLAIN end),Rotation=a.Shared(function()
local n=a.Painted[i]
return n and n.Angle or j end)}
cq[l]=m
return m end
function e:Log(i)
aj(self.ActivityLog,1,{time=os.date"%H:%M:%S",title=ar(i)})
while#self.ActivityLog>20 do
table.remove(self.ActivityLog)end
for j,k in ab(self.ActivityListeners)do
self:SafeCallback(k)end end
local function bz()
for i,j in pairs(a.Scheme)do
local k=bx(j)
e.Scheme[i],a.Synced[i]=k,k end end
bz()
local ba={Bold={FontFace=a.Shared(function()
return aC.Bold end)},Medium={FontFace=a.Shared(function()
return aC.Medium end)},Mono={FontFace=a.Shared(function()
return aC.Mono end)}}
local function at(i,j,k)
local l=b("TextLabel",{})
for m,n in pairs(j)do
if m~="FontFace"then
l[m]=n end end
local m=j.FontFace
f(l,ba[if m==bX then"Mono"elseif m==ay then"Medium"else"Bold"])
if not k then
a9(l)end
l.Parent=i
return l end
local aD
do
local i,j,k={},0,os.clock()+5
function aD(l,m,n)
local o=l.."\0"..m..n.Name
local p=i[o]
if not p then
p=bV:GetTextSize(l,m,n,ad(4000,200)).X
if os.clock()>k then
if j>=2000 then
i,j={},0 end
i[o]=p
j+=1 end end
return math.ceil(p*a2()*aC.Room)end end
local function b7(i,j,k)
return math.ceil(bV:GetTextSize(i,j*a2(),av.GothamMedium,ad(k/aC.Room,4000)).Y)end
local function aZ(i,j)
local k=table.clone(i)
for l,m in pairs(j or{})do
k[l]=m end
return k end
local function bi()
local i=bW.CurrentCamera
return i and i.ViewportSize or ad(1280,720)end
local bM,bN
local function a3()
if bM then
return bM end
local i=e.ScreenGui
local j=i and i.Parent and i.AbsoluteSize
if j and j.X>0 then
bM=j
return j end
return bi()end
function a.ScaleFor(i,j)
local k=a3()
return ai(e.DPIScale,e.IsMobile and 1 or ae(1,ai(k.X/i,k.Y/j)))end
local function cr()
local i=e.ScreenGui
if not(i and i.Parent)then
return bw:GetGuiInset().Y end
bN=bN or ae(0,-i.AbsolutePosition.Y)
return bN end
local function b_(i)
if al(i)=="number"then
return"rbxassetid://"..i end
if al(i)=="string"then
if i:match"^%w+://"then
return i end
if tonumber(i)then
return"rbxassetid://"..i end
return e.Icons[i]end
return nil end
local function cH(i)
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
local b8
do
local i={LeftShift="LShift",RightShift="RShift",LeftControl="LCtrl",RightControl="RCtrl",LeftAlt="LAlt",RightAlt="RAlt",LeftSuper="LCmd",RightSuper="RCmd",Return="Enter",Backspace="Back",CapsLock="Caps",Escape="Esc",PageUp="PgUp",PageDown="PgDn",MB1="MB1",MB2="MB2",MB3="MB3",Zero="0",One="1",Two="2",Three="3",Four="4",Five="5",Six="6",Seven="7",Eight="8",Nine="9"}
function b8(j)
if not j or j==""or j=="None"then
return"None"end
return i[j]or j end end
local function aP(i)
return i.UserInputType==aI.MouseButton1 or i.UserInputType==aI.Touch end
local b0={}
local function aV(i,j,k)
local l=i.UserInputType==aI.Touch
local m,n={os.clock()},{i.Position}
local o,p
local function q()
o:Disconnect()
p:Disconnect()
b0[q]=nil end
b0[q]=true
o=aN.InputChanged:Connect(function(r)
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
v=ad(x.X,x.Y)/w end
k(v,r==Enum.UserInputState.Cancel)end)end
local function b9(i,j,k,l,m)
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
local function bO(i)
if e.Unloaded then
return end
local j={}
if bm:IsStudio()and not bm:IsRunning()then
aj(j,aQ"StarterGui")else
if al(gethui)=="function"then
local k,l=pcall(gethui)
if k and al(l)=="Instance"then
aj(j,l)end end
aj(j,aQ"CoreGui")
if a8.LocalPlayer then
aj(j,a8.LocalPlayer:WaitForChild"PlayerGui")end end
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
warn("[FishyUI] callback error: "..ar(j[2]))
if e.NotifyOnError then
e:Notify{Title="Error",Description=ar(j[2]),Type="Error"}end end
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
am.connection=bm.RenderStepped:Connect(function(j)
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
aK(am.pending)
if#n==0 then
am.Stop()end end)end
function am.Stop()
if am.connection then
am.connection:Disconnect()end
am.connection=nil
aK(am.active)
aK(am.pending)end
local function bP(i,j,k,l,m)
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
local bA
do
local i=a.Shared(function()
return a.Blend(a.Current.paint.Edge and aa.EdgeMid or as(1,1,1),aa.EdgeMid,aa.EdgeLow,.4)end)
local j=a.Shared(function()
return a.Current.paint.Edge and as(1,1,1)or aa.Rim end)
function bA(k,l,m,n)
local o=f(b("ImageLabel",{Name="GlassEdge",Size=ag(1,1),BackgroundTransparency=1,Image="rbxassetid://108437916503362",ScaleType=Enum.ScaleType.Slice,SliceCenter=Rect.new(50,50,78,78),SliceScale=ae(l,1)/g.SliceBaseRadius,ImageTransparency=m,ZIndex=n},k),{ImageColor3=j})
f(b("UIGradient",{Rotation=104,Transparency=aY(0,0,.50,.30,1,.08)},o),{Color=i})
return o end end
local function bB(i,j,k,l)
local m=f(b("ImageLabel",{Name="Shadow",AnchorPoint=ad(.5,.5),Position=ag(.5,.5),Size=d(1,j*2,1,j*2),BackgroundTransparency=1,Image="rbxassetid://99623734860368",ScaleType=Enum.ScaleType.Slice,SliceCenter=Rect.new(50,50,78,78),SliceScale=j/g.GlowRingInset,ZIndex=l},i),{ImageColor3="Shadow"})
if al(k)=="number"then
m.ImageTransparency=k else
f(m,{ImageTransparency=k})end
return m end
local function bC()
local i=aa.PaneMid
return af((i.R*.3+i.G*.6+i.B*.1-.35)/.3,0,1)end
local function bj(i)
local j,k=a.Painted.Popups,a.Painted.Window
if j then
return a.Sample(j.Stops,i)end
local l=if k and#k.Stops>1 then.3 else 1
local m=aa.LensTint
local n=(1-bC())*(.2+.8*af((ae(aa.Rim.R,aa.Rim.G,aa.Rim.B)-.58)/.42,0,1))*(1-.7*aa.Calm)
local o=as(m.R*.54,m.G*.56,m.B*(.76-.2*aa.Calm))
local p,q=aa.PaneMid:Lerp(aa.PaneTop,l):Lerp(o,.42*n),aa.PaneMid:Lerp(o,.3*n)
local r=aa.PaneMid:Lerp(aa.PaneBottom,l):Lerp(o,.2*n):Lerp(aa.AccentDeep,.08)
if i<.5 then
return p:Lerp(q,i*2)end
return q:Lerp(r,i*2-1)end
local b1=a.Shared(function()
return a.Blend(bj(0),bj(.5),bj(1))end)
local function bq()
local i,j=bj(.5),aa.Accent
for k=1,20 do
if a.Contrast(j,i)>=a.READABLE then
break end
j=j:Lerp(aa.TextPrimary,.1)end
return j end
local function br()
return ae(0,aa.BorderTransparency-.12)end
local function ca(i,j,k,l)
i.BackgroundColor3=as(1,1,1)
f(i,{BackgroundTransparency=l and"WindowClear"or"PopupClear"})
local m=an(i,j)
local n=f(b("UIGradient",{Rotation=115},i),l and a6("Window",115,a.WindowColor)or a6("Popups",90,b1))
if l then
f(n,{Transparency=function()
return aY(0,.05*(1-aa.Calm),1,.08*(1-aa.Calm))end})end
local o=f(ap.Border(i),{Color="Rim",Transparency="BorderTransparency"})
b("UIGradient",{Rotation=110,Transparency=aY(0,0,.45,.72,1,.4)},o)
local p=f(b("Frame",{Name="Specular",AnchorPoint=ad(.5,0),Position=d(.5,0,0,1),Size=d(1,-j*4,0,1),BackgroundColor3=as(1,1,1),ZIndex=k-1},i),{BackgroundTransparency=function()
return 1-.65*(1-aa.Calm)end})
b("UIGradient",{Transparency=aY(0,1,.5,0,1,1)},p)
local q=f(bA(i,j,nil,k),{ImageTransparency="EdgeTransparency"})
return{Corner=m,Border=o,Specular=p,Edge=q}end
local bs=ca
local cb={}
local function cs(i)
cb[i]=cb[i]or a.Shared(function()
return a.Painted[i]and as(1,1,1)or aa.Deep end)
return cb[i]end
local ct=a.Shared(function()
return.5+.28*ae(bC(),aa.Field.G)end)
local function cI()
local i=not a.Painted.Window and ae(bC(),af(aa.Field.G*2-1,0,1))or 0
return aa.Glyph:Lerp(aa.Deep,.4*(1-i))end
local bQ=a.Shared(function()
return if a.Current.paint.Borders then aa.Rim else aa.Rim:Lerp(aa.LensTint,ae(bC(),.85))end)
local bk,bb,bD,a_=1,2,3,4
local function bR(i,j)
local k={t=-1}
k.Clip=b("Frame",{Name="Join",BackgroundTransparency=1,ClipsDescendants=true,Visible=false,ZIndex=j},i)
k.Ring=b("Frame",{BackgroundTransparency=1,AnchorPoint=ad(.5,.5)},k.Clip)
local function l(m,n)
local o=b("Frame",{BackgroundTransparency=1,Position=c(n,n),Size=d(1,-n*2,1,-n*2),ZIndex=m},k.Ring)
b("UICorner",{CornerRadius=ao(.5,0)},o)
return b("UIStroke",{},o)end
k.GlassStroke,k.RimStroke=l(1,0),l(2,1)
f(k.RimStroke,{Color="Rim",Transparency=br})
f(k.GlassStroke,{Color=function()
return bj(ae(0,k.t))end})
function k.Place(m,n,o,p,q,r,s,t,u)
m(k.Clip,"Visible",p>=1)
if p<1 then
return end
local v=3
local w=if n<=bb then not o else o
local x,y,z,A
if n%2==1 then
x,y=w and q-p or s-v,n==bk and r or t-p
z,A=w and 0 or p+v,n==bk and p or 0
m(k.Clip,"Size",c(p+v,p))else
x,y=n==a_ and q or s-p,w and r-p or t-v
z,A=n==a_ and p or 0,w and 0 or p+v
m(k.Clip,"Size",c(p,p+v))end
m(k.Clip,"Position",c(x,y))
m(k.Ring,"Position",c(z,A))
m(k.Ring,"Size",c(p*2,p*2))
m(k.GlassStroke,"Thickness",math.ceil(p*.45)+v+2)
local B=ah(af((y+p/2)/ae(1,u),0,1)*20+.5)/20
if B~=k.t then
k.t=B
k.GlassStroke.Color=bj(B)end end
return k end
local bE
do
local i=a.Shared(function()
return 1-aa.CardFill end)
local j=a.Shared(function()
return a.Current.paint.Borders and.4 or.68+aa.BorderTransparency*.3 end)
function bE(k,l)
f(k,{BackgroundColor3=cs"Cards",BackgroundTransparency=i})
ap.Corner(k,l,"CardCorner",12)
f(b("UIGradient",{},k),a6("Cards",90))
return f(ap.Border(k),{Color="Rim",Transparency=j})end end
local a7
do
local function i(j)
local function k()
return not j and a.Painted.Fields end
return{BackgroundColor3=a.Shared(function()
return k()and as(1,1,1)or aa.Field end),BackgroundTransparency=a.Shared(function()
if k()then
return.12 end
return ai(aa.FieldTransparency,.5+.4*ae(bC(),aa.Field.G))end)}end
local j,k=i(true),i(false)
function a7(l,m,n)
f(l,n and j or k)
ap.Corner(l,m,"ButtonCorner",9)
local o=b("UIGradient",{Transparency=aY(0,0,1,.35),Rotation=90},l)
if not n then
f(o,a6("Fields",90))end
return f(ap.Border(l,.78),{Color=bQ})end end
local function cu(i,j,k,l)
local m=e.Registry[i].BackgroundTransparency
local function n()
local o=m()
return k.Disabled and o+(1-o)*.5 or o end
f(i,{BackgroundTransparency=n})
return function()
l.TextTransparency=k.Disabled and.5 or 0
i.BackgroundTransparency=n()
ac(j,h.Now,{Transparency=k.Disabled and.9 or.78})end end
local function cc(i,j,k,l)
local m=b("Frame",{Name="Fill",BackgroundColor3=as(1,1,1),ZIndex=j},i)
f(b("UIGradient",{},m),{Color=k,Rotation=function()
local n=a.Painted[l]or a.Painted.Accent
return n and n.Angle or 0 end})
return m end
local bS
do
local i=a.Shared(function()
return(a.Current.paint.Knobs or aa.Knob.G>.5)and aa.Knob or as(1,1,1)end)
local j=a.Shared(function()
return a.Current.paint.Knobs and a.Luminance(aa.Knob)<.2 and as(1,1,1)or aa.Ink end)
function bS(k,l,m,n)
local o=f(b("Frame",{Name="Knob",AnchorPoint=ad(.5,.5),Size=c(l,l),ZIndex=n},k),{BackgroundColor3=i})
if m then
an(o,m)end
f(b("UIStroke",{Transparency=.65},o),{Color=j})
return o end end
local cd=a.Shared(function()
if a.Painted.Tabs then
return.25 end
return if a.Painted.Accent or a.Painted.Window then.62 else.62+.04*math.ceil(ae(0,a.Luminance(aa.Accent)-.5)*12.5)end)
local function bc(i,j,k,l,m)
local n=f(b("Frame",{Name="Lens",AnchorPoint=ad(.5,.5),Position=ag(.5,.5),Size=ag(1,1),BackgroundColor3=as(1,1,1),ZIndex=k},i),{BackgroundTransparency=cd})
an(n,j)
f(b("UIGradient",{Transparency=NumberSequence.new(0,m and 0 or.63)},n),a6("Tabs",0,a5))
if l then
f(b("UIStroke",{ApplyStrokeMode=aS.Border,Transparency=.6},n),{Color="Accent"})end
return n end
local function bF(i,j,k,l,m)
local n=b("Frame",{Name="Tile",AnchorPoint=ad(.5,.5),Size=c(k,l),BackgroundColor3=as(1,1,1),ZIndex=j},i)
an(n,m or 8)
f(b("UIGradient",{Rotation=45},n),{Color=a5})
return n end
local function cJ(i,j)
local k=ae(i.AbsoluteSize.X,i.AbsoluteSize.Y)
local l=f(b("Frame",{Name="Pulse",AnchorPoint=ad(.5,.5),Position=ag(.5,.5),Size=c(0,0),BackgroundTransparency=.72,ZIndex=j or 5},i),{BackgroundColor3="Accent"})
an(l,999)
ac(l,h.Move,{Size=c(k*1.3,k*1.3),BackgroundTransparency=1})
aw(h.Move.Time,function()
l:Destroy()end)end
local function ce(i,j,k)
local l=b("TextButton",{Name=j,BackgroundTransparency=1,AnchorPoint=ad(1,0),Position=d(1,-g.PagePadding-k*g.HeaderButton,0,14),Size=c(g.HeaderButton,g.HeaderButton),ZIndex=20},i)
local m
local function n(o)
if not m then
m=f(b("Frame",{Name="Plate",AnchorPoint=ad(.5,.5),Position=ag(.5,.5),Size=d(1,-6,0,24),BackgroundTransparency=1,ZIndex=20},l),{BackgroundColor3="LensTint"})
an(m,7)end
ac(m,o and h.Hover or h.Leave,{BackgroundTransparency=o and.8 or 1})end
local o=b("UIScale",{Scale=1},l)
l.MouseEnter:Connect(function()
n(true)
ac(o,h.Enter,{Scale=1.08})
au"Hover"end)
l.MouseLeave:Connect(function()
n(false)
ac(o,h.Leave,{Scale=1})end)
l.MouseButton1Down:Connect(function()
ac(o,h.Press,{Scale=.9})end)
l.MouseButton1Up:Connect(function()
ac(o,h.Enter,{Scale=1.08})end)
l.MouseButton1Click:Connect(function()
au"Press"end)
return l end
local function cK(i,j)
local k=b("TextButton",{Name="Close",BackgroundTransparency=1,AnchorPoint=ad(1,0),Position=d(1,-12,0,10),Size=c(18,18),ZIndex=30},i)
local l=f(b("Frame",{Size=ag(1,1),BackgroundTransparency=.9,ZIndex=30},k),{BackgroundColor3="LensTint"})
an(l,6)
local m=f(b("Frame",{AnchorPoint=ad(.5,.5),Position=ag(.5,.5),Size=c(9,2),ZIndex=31},k),{BackgroundColor3="TextSecondary"})
an(m,1)
k.MouseEnter:Connect(function()
ac(l,h.Hover,{BackgroundTransparency=.76})
ac(m,h.Hover,{Size=c(11,2),BackgroundColor3=aa.TextPrimary})
au"Hover"end)
k.MouseLeave:Connect(function()
ac(l,h.Leave,{BackgroundTransparency=.9})
ac(m,h.Leave,{Size=c(9,2),BackgroundColor3=aa.TextSecondary})end)
k.MouseButton1Click:Connect(function()
j:ClosePopup()end)
return k end
local function bG(i,j,k,l)
local m=k.Axis~="X"
local n,o=m and i.Position.X or i.Position.Y,m and i.Size.X or i.Size.Y
local p={Whole=true,Late=true,value=0,velocity=0,target=0,targetFn=nil,length=k.Height or k.Width,press=0,pressVelocity=0,pressTarget=0,holdUntil=0}
local function q()
if p.targetFn then
return p.targetFn()end
return p.target end
local r=aM()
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
self.value,self.velocity=am.Solve(self.value,self.velocity,w,ax.Move,ax.Give,v)
self.press,self.pressVelocity=am.Solve(self.press,self.pressVelocity,self.pressTarget,ax.Quick,ax.Give,v)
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
aw(0,aE.Sort)end
local function cv(i,j)
local k=b("Frame",{Name="Chevron",AnchorPoint=ad(.5,.5),BackgroundTransparency=1,Size=c(10,10),ZIndex=j},i)
local l={}
for m,n in ab{45,-45}do
l[m]=b("Frame",{AnchorPoint=ad(.5,.5),Position=d(.5,0,.5,m==1 and-2 or 2),Size=c(6,1.5),Rotation=n,ZIndex=j},k)
aE.Add(l[m])end
return k,l end
local az={SessionStart=os.clock(),Fps=0,Ping=nil,Region="--",Listeners={},Running=false}
do
function az.Strength(i)
if not i or i<=0 then
return 0 end
if i<=g.PingGood then
return 3 end
if i<=g.PingFair then
return 2 end
return 1 end
function az.StrengthColor(i)
if i>=3 then
return aa.Accent end
if i==2 then
return aa.Warning end
return aa.Danger end
function az.Clock(i)
i=ae(0,ah(i))
return string.format("%02d:%02d:%02d",ah(i/3600),ah(i%3600/60),i%60)end
function az.OnTick(i)
aj(az.Listeners,i)end
function az.Tell()
for i,j in ab(az.Listeners)do
e:SafeCallback(j)end end
local function i()
local j,k=pcall(function()
return aQ"Stats".Network.ServerStatsItem["Data Ping"]:GetValue()end)
if j and al(k)=="number"and k>0 then
return k end
local l=a8.LocalPlayer
if l then
local m,n=pcall(l.GetNetworkPing,l)
if m and al(n)=="number"and n>0 then
return n*1000 end end
return nil end
function az.Start()
if az.Running then
return end
az.Running=true
task.spawn(function()
local j=a8.LocalPlayer
if not j then
return end
local k,l=pcall(function()
return aQ"LocalizationService":GetCountryRegionForPlayerAsync(j)end)
if k and al(l)=="string"and l~=""then
az.Region=l end end)
local function j()
if e.Unloaded then
return end
az.Ping=i()
az.Tell()
az.Timer=aw(1,j)end
task.defer(j)end
local j,k={},nil
function az.CountFrames(l,m)
j[l]=m or nil
if next(j)==nil then
if k then
k:Disconnect()end
k=nil elseif not k then
local n,o,p=0,0,.25
k=bm.Heartbeat:Connect(function(q)
n+=1
o+=q
if o<p then
return end
az.Fps=ah(n/o+.5)
n,o=0,0
if p<1 then
p=1
az.Tell()end end)end end
function az.Stop()
aK(j)
if k then
k:Disconnect()end
k=nil
if az.Timer then
task.cancel(az.Timer)end
az.Timer=nil end end
local aF={TabOrder={},Folds={},FontFamily="Gotham",Pill="",SoundEnabled=true,SoundVolume=.6}
local function cw()
local i={}
pcall(function()
for j,k in pairs(bU:JSONDecode(a.Read"setup.json"))do
if al(k)==al(aF[j])then
i[j]=k end end end)
return i end
local function bH(i,j)
local k=cw()
if j then
k[i]=k[i]or{}
k[i][j]=aF[i][j]else
k[i]=aF[i]end
a.Write("setup.json",k)end
function a.LoadPrefs()
for i,j in pairs(cw())do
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
return bV:GetFamilyInfoAsync(i.Family)end)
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
local function b2()
local i=a.Current
local j=a.Fonts[i.font or aF.FontFamily]or a.Families[1]
local k=i.set.Weight or 500
local l=ai(900,k+200)
local m=j.Name..k
e.FontFamily=j.Name
if aC.Id==m then
return false end
aC.Id=m
aC.Bold,aC.Medium=a.Face(j,l),a.Face(j,k)
aC.Mono=if j.Name=="Mono"then aC.Bold else bX
aC.Room=(j.Room or 1)*(1+ae(0,l-700)/200*.08)
e.Scheme.Font,a.Synced.Font=aC.Bold,aC.Bold
return true end
function e:SetFontFamily(i)
local j=a.Current
if j.font and not self:_mayRestyle()then
return true end
aF.FontFamily=(a.Fonts[i]or a.Families[1]).Name
bH"FontFamily"
if j.font then
j.font=nil
a.Save()end
if b2()then
ap.Apply()end
bh()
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
local M=bB(I,20,"ShadowTransparency",0)
M.AnchorPoint=Vector2.zero
local N=z and{bR(I,3),bR(I,3)}or{}
local O=aM()
local P,Q=t and 2 or 4,t and 4 or 2
local R,S=ae(1,ak(w[P]-A)),p
local T={F-E/2,A,F+E/2,A}
local U,V={0,0,0,0},{T[1],A,T[3],A}
local W,X=true,false
local Y={Shell=H}
function Y:Step(Z)
local _=ak(T[P]-A)/R
V[P],V[Q]=W and w[P]or A,W and _>.86 and w[Q]or A
local aA=af(if not W then _*1.1-.25 elseif D then _*1.1 else _*1.25-.12,0,1)
if W then
aA=D and aA^.6 or aA*aA*(3-2*aA)end
V[1]=F-E/2+(w[1]-F+E/2)*aA
V[3]=F+E/2+(w[3]-F-E/2)*aA
local aG=false
for aH=1,4 do
local aL=V[aH]-T[aH]
if ak(aL)>.12 or ak(U[aH])>3 then
T[aH],U[aH]=am.Solve(T[aH],U[aH],V[aH],W and aH%2==0 and ax.Move or ax.Quick,1,Z)
aG=true else
T[aH],U[aH]=V[aH],0 end end
return aG and(W or ak(T[P]-A)>3)end
function Y:Render()
local Z,_=ah(T[1]+.5),ah(T[2]+.5)
local aA,aG=ae(Z+2,ah(T[3]+.5)),ae(_+1,ah(T[4]+.5))
local aH,aL=aA-Z,aG-_
local aW=ak((t and aG or _)-A)
local a0=W and ai(28,aH*.34)*af(1.3-2*aL/p,0,1)or 0
local a1=ah(ai(ae(s,a0),aH/2,ae(aL,4))+.5)
local a4=z and ah(a1*af(1-aW/6,0,1)+.5)or 0
local bd=t and _ or _-a4
O(m,"Position",c(Z+J,bd+K))
O(m,"Size",c(aH,aL+a4))
O(r,"CornerRadius",ao(0,a1))
local be=ah(af(1-ak(T[P]-A)/R,0,1)*18+.5)
O(L,"Position",c(0,w[2]-bd-B*be))
O(L,"Size",c(q and o or aH,S))
O(L,"Visible",aL>26)
O(M,"Position",c(Z-20+J,bd-20+K))
O(M,"Size",c(aH+40,aL+a4+40))
for bl,bt in ab(N)do
local bu=if bl==2 then y.X-aA else Z-x.X
local bv=ah(af(ai(bu,aL*.5,k*(1-aW/4)),0,k)+.5)
bt.Place(O,t and bD or bk,(bl==2)~=t,bv,Z+J,_+K,aA+J,aG+K,t and 4000 or aL+a4)end
if not W and not X and ak(T[P]-A)<=3 then
X=true
task.defer(function()
if Y.Gone then
Y.Gone()end
H:Destroy()
if e.Unloaded or not n.Parent or n:FindFirstChildOfClass"UIScale"then
return end
local bl=b("UIScale",{Scale=1.025},n)
ac(bl,h.Move,{Scale=1})
aw(h.Move.Time,function()
bl:Destroy()end)end)end end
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
local cx,cy,aL,cf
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
local y=f(b("ImageLabel",{Name="Cells",BackgroundTransparency=1,Image=x,ScaleType=Enum.ScaleType.Tile,TileSize=ag(1/t,1/u),Size=ag(1,1),ZIndex=v},s),{ImageColor3=function()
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
return as(1,1,1):Lerp(w,aa.Calm)end
function cx()
return t"Toggles"end
function cy()
return t"Sliders"end
aL={live={},connection=nil}
local u=12
local v=.42
function aL.Stop()
if aL.connection then
aL.connection:Disconnect()end
aL.connection=nil
aK(aL.live)end
function aL.Release()
for w in pairs(aL.live)do
w.hovered,w.held=false,false end end
function a.Grain(w,x,y,z,A,B,C)
local D=q()
if not D then
return nil end
local E=f(b("ImageLabel",{Name="Pixels",BackgroundTransparency=1,Image=D,ImageRectOffset=ad(A,0),ImageRectSize=ad(y*l/z,l),Size=c(y,z),ZIndex=x},w),C)
b("UIGradient",{Transparency=B},E)
return E end
a.ENDS=aY(0,0,.28,1,.72,1,1,0)
function a.Faint(w)
return w+(1-w)*.4*aa.Calm end
function a.Lit(w,x)
return function()
if w.Disabled then
return aR(aa.Glyph:Lerp(aa.Deep,.35))end
if w.Risky then
return aR(aa.Danger:Lerp(as(),.28),aa.Danger)end
return x()end end
function a.RiskyText()
return aa.Danger:Lerp(aa.TextPrimary,.3)end
local w=aY(0,.75,.5,.3,1,0)
function cf(x,y,z,A)
local B=q()
local C=f(b(B and"ImageLabel"or"Frame",{Name="Pixels",AnchorPoint=ad(0,.5),Position=d(0,3,.5,0),Size=d(1,-6,0,l/2),BackgroundTransparency=B and 1 or 0,ZIndex=y},x),{[B and"ImageColor3"or"BackgroundColor3"]=z})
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
local G=aM()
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
if aL.live[F]then
return end
aL.live[F]=true
if aL.connection then
return end
aL.connection=bm.Heartbeat:Connect(function(I)
I=ai(I,.1)
local J=os.clock()
for K in pairs(aL.live)do
if not K.Label.Parent or not K:Step(I,J)then
aL.live[K]=nil end
K:Draw()end
if next(aL.live)==nil then
aL.Stop()end end)end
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
if I and aN:GetLastInputType()==aI.Touch then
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
local cg,ch
do
cg=aQ"SoundService"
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
local t=b("Sound",{Name="FishyUI_"..p,SoundId=s or i,RollOffMaxDistance=0},cg)
t:SetAttribute("Speed",s and 1 or r[4])
a.Voices[p]=t
return t end
function au(p,q)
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
bH"SoundEnabled"end
function e:SetSoundVolume(p)
self.SoundVolume=af(tonumber(p)or.6,0,1)
aF.SoundVolume=self.SoundVolume
bH"SoundVolume"end
function e:PlaySound(p)
au(p)end
function ch()
e.SoundEnabled=aF.SoundEnabled~=false
e.SoundVolume=tonumber(aF.SoundVolume)or.6 end end
local a4,bd,bI,aG,b3,cz,cA
do
local i="iVBORw0KGgoAAAANSUhEUgAAAhwAAAAwAgMAAAAnYUuLAAAADFBMVEX////////////////1pQ5zAAAABHRSTlMAWqr/q1J2EgAABHBJREFUeNrtmLFv20YUxn9HMaJkDWYBB1DaoNKgpV3UApmtC9A/oEMSoJ08ZCjQRf+AIyZTt6p7Bi0BAmXJkG4xdDCQAt1YFOhSDQLaIiqQgYNS0Qql63BHi6I9KJabGKgfIPL4ESS/e+97794JLu3SNrKrt9LRlS9PYu/Milp3zUgMFjKP4f7Hn69N7GCg9cKMKlqP8tiWPjqnDzr9fr/f7wc5uDM3Z08/+lqHBvr723kOE4NjzxS7xe5GE9daa60nOVhrezuGprmppVjkME+/SZ9sTmrxBt6gbgalHH70mfHQ3nfwa9lASn8erGLV2ZXrW+YJH38jrdwzp4P0uiIBCtG2AjAeGEigEMG2WsU6IWJgxNuaNJNNeBys0IFmAFAJvRFAIQZoKsALzS+LLYBmeC5xyVtXAexEyQ5AaQwwrANEkKxizgIY+gAMH74cb8SjEjz72BkdA7sKoB4sXAB3BBD7aaXwDVZQxD6IGIh3AHjdntU34uHe/OKDm34KlKcm2oedFwB15UgR6FKWR13h+ugSlF4Bi5w8ixKETWFHrq+Potwri26qDxvtuRd2AFpGKQmwHYATAS1wAkigosAGa2nbIXiRFf1ofX/MVG+q28fyaAM4b+BpALRIGtUIlX2mBYsAVFrU1eorkwZULY9G9Yw6tfIQMYyMT2flvTbChiS7nIiUglitp9My7PXsrIpvwWNHSCM1eSyP0giSOqDRD+4pFOAr0C6gQcgTbvjk7rVvAFgcStEJ7KzuB+vz+LTYfQzgPIPGEJO2Ng8k9KZmyr4CbekWuwbLyHBZT9vd4iwVfW/vDHEpp/KgHpzMAwlw5ZR3tHLXw0bVVpLGcFxdn8dPs/Yt61ArD1oK9AsjgL2y8cMuwP2lLjUk/vJNEZFNnGn5WB7tWfEMdb0ZVuziOccJ6AD7iHlHsg8iAWhJ2Df1fd+mpTDlfKtb7KUti21OnDl0grfnUZnY6uHE6UqzizephTwHbwJQC2HX8HgOhQn2sGJNu9BUJlBbr4K4QB+4Yxxq5WGmOJIgcIdjHwnuK4BXfpqnSNAlbFFdFYiVhzuEsb8uD3E7FeHi0MqjFIFJ3Egetmc9JwH39W3A8SGSCnASWDhAI8q/dGoDNG3DrLduXITWWst7Zu22TZjCCylMoKZIWw/Tt0VQUxQUhcj0HwwCzsOy/UcltJko8UJEki4QlRF4hkeYxajFeLZ5rnS90dlZrNaIf+wy03rArI0WEFcBGiM4ugPAkyzG2OtfTUyJuHH3++om/sj3hZmL/ZUecLmwLDEx0PoHk6WteLO+sGX8nZzC4wCT/848t6dYYlv6yJaITfvT0/YNHbOnSVb3Ddy9dmIvgWtqyqb9qcsfTwD4LYs+NSnwGhh7j3589IuBv/rwAeSwBMZ1gN8fvnx83pvKZW5k95DH9TqLASLa/IvidPh2mhvw0Z/8dd3W65/tbiuDAUj1bv93EPI9/u9waf9r62g9uQAHtNbJBTg4FyQslzwuKI8AYt7/4aLYv/Gcw74ZhNS5AAAAAElFTkSuQmCC"
local j={"keyboard","check","triangle-alert","circle-x","bell","info","search","grip","chevron-down","chevron-up"}
a4,bd=27,10
local function k()
return a.Picture("symbols2.png",i)end
local function l(m)
local n=table.find(j,m)
return n and ad((n-1)*a.ICON_CELL,0)end
local m
function bI(n,o)
local p=b_(n)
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
o=bI(o)end
o=o or{Url="",ImageRectOffset=Vector2.zero,ImageRectSize=Vector2.zero}
n.Image,n.ImageRectOffset,n.ImageRectSize=o.Url,o.ImageRectOffset,o.ImageRectSize
return n end
function e:CreateIcon(n,o,p,q)
local r=self:ApplyIcon(b(p and"ImageButton"or"ImageLabel",{BackgroundTransparency=1,ScaleType=Enum.ScaleType.Fit}),n)
for s,t in pairs(o or{})do
if al(t)=="function"or al(t)=="string"and s~="Name"and bx(t)then
f(r,{[s]=t})else
r[s]=t end end
r.Parent=q or r.Parent
return r end
function aG(n,o,p,q,r)
local s=bI(o,p)
return s and e:CreateIcon(s,{Name="Icon",AnchorPoint=ad(.5,.5),Size=c(q,q),ZIndex=r},false,n)end
function b3(n,o,p)
local q=aG(n,"chevron-down",nil,15,o)
if not q then
local r,s=cv(n,o)
r.Position,r.Rotation=d(1,-16,.5,0),90
for t,u in ab(s)do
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
q.ImageRectOffset=l(r and"chevron-up"or"chevron-down")end
if u or not e.Toggled then
ac(q,h.Now,{Size=c(15,15)})
return w()end
ac(q,h.Press,{Size=c(15,1)})
aw(h.Press.Time,function()
w()
if v~=s then
return end
ac(q,h.Move,{Size=c(15,15)})end)end,q,{q},"ImageColor3"end
function cz(n,o)
local p=aG(n,"check",nil,14,o)
if p then
p.Position,p.ImageTransparency=ag(.5,.5),1
f(p,{ImageColor3=aO})
return function(q,r)
if r then
p.ImageTransparency=q and 0 or 1 else
ac(p,h.Hover,{ImageTransparency=q and 0 or 1})end end end
local q=b("Frame",{Name="Check",AnchorPoint=ad(.5,.5),Position=ag(.5,.5),BackgroundTransparency=1,Size=c(12,12),ZIndex=o},n)
local function r(s,t,u)
local v=f(b("Frame",{AnchorPoint=ad(.5,.5),Position=c(s,t),Size=c(0,2),Rotation=u,ZIndex=o},q),{BackgroundColor3=aO})
an(v,1)
aE.Add(v)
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
aw(.08,function()
if x==u then
ac(t,h.Exit,{Size=c(9,2)})end end)else
ac(t,h.Exit,{Size=c(0,2)})
ac(s,h.Exit,{Size=c(0,2)})end end end
a.BAR_CELLS=a4
function a.Bar(n,o,p,q)
local r=k()
local s=b(r and"ImageLabel"or"Frame",{Name="Bar",BackgroundTransparency=1,ZIndex=o},n)
if r then
s.Image,s.ImageRectOffset=r,ad(0,a.ICON_CELL)end
f(s,{[r and"ImageColor3"or"BackgroundColor3"]=p})
return function(t,u,v,w,x)
q(s,"Visible",u>0)
q(s,"Position",c(0,t))
q(s,"Size",c(u*(w+2)/v-2,4))
if r then
q(s,"ImageRectSize",ad((u*bd-2)*2,8))end
q(s,r and"ImageTransparency"or"BackgroundTransparency",x)end end
function cA(n,o,p)
local q,r=a4*bd,aM()
local s=b("Frame",{Name="Fuse",BackgroundTransparency=1,Size=c(q,4),ZIndex=p},n)
local t,u=a.Bar(s,p,"TextMuted",r),a.Bar(s,p,function()
return o end,r)
t(0,a4,a4,q-2,.78)
return s,function(v)
u(0,v,a4,q-2,0)end end end
local bt,aW,bJ,ci,aA,be,a0,bT,cj,cB,b4,ck,bu,aH
do
bt={}
function aH(i,j)
local k=i and table.find(i,j)
if k then
table.remove(i,k)end end
aW={}
aW.__index=aW
local i={Frame=true,Card=true,Container=true,Instance=true,Holder=true,Page=true,Scroller=true,Sides=true,Button=true,Label=true,TextLabel=true,ImageLabel=true,VideoFrame=true,ViewportFrame=true}
local j={}
function bJ(k)
local l=setmetatable({W=k,Built=false,Queue={},Tracks={},Scope=cF(true)},aW)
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
local l=bg
bg=self.Scope
local m,n=pcall(k)
bg=l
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
local k,l=self.Queue,bg
self.Queue,self.Building=nil,true
bg=self.Scope
for m,n in ab(k)do
local o,p=xpcall(n,debug.traceback)
if not o then
warn("[FishyUI] could not build a control: "..ar(p))end end
self.Attach()
bg,self.Building=l,false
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
aw(.12,function()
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
bZ(self.Scope)
self:CatchUp()end
function aW:Drop()
self.Built,self.Scope.hidden=true,true
aH(bL,self.Scope)
for o in pairs(table.clone(self.Scope.Members))do
by(o)end end
function aW:Seen()
return self.Built and not self.Scope.hidden and self.W.Holder.Visible end
aA={}
aA.__index=function(o,p)
local q=aA[p]
if q~=nil then
return q end
local r=rawget(o,"Host")
if not i[p]or not r or r.Built then
return nil end
r:Build()
return rawget(o,p)end
function be(o,p)
return setmetatable({W=o,Host=p,Order=0,Visible=true,Elements={}},aA)end
function aA:Mount(o,p)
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
for t in pairs(aL.live)do
if t.Label:IsDescendantOf(r)then
t.hovered,t.held=false,false end end end
function aA:Hold(q)
q.List=self.Elements
aj(self.Elements,q)
if self.Destroyed then
q:Destroy()end end
function aA:View(q,r)
self.Card,self.Holder,self.Frame,self.Container=q,q,r,r
if not self.Visible then
q.Visible=false end end
function aA:SetVisible(q)
self.Off=not q
self:Update()end
function aA:Show()
self:SetVisible(true)end
function aA:Hide()
self:SetVisible(false)end
function aA:Update()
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
function aA:Destroy()
if self.Destroyed then
return end
self.Destroyed,self.Off=true,true
for q,r in ab(table.clone(self.Elements))do
if r.Destroy then
r:Destroy()end end
if self._gone then
self._gone()end
aH(self.List,self)
aH(e.DependencyBoxes,self)
self:Update()
if self.Own then
self.Own:Drop()end
for q,r in ab{"Card","Button","Page","Entry"}do
local s=rawget(self,r)
if s then
s:Destroy()end end end
for q in("Resize RefreshSides Hover UpdateTabInfo UpdateCorners SetPoppedOut TogglePoppedOut SetMaxPopOutHeight SetPopOutWidth"):gmatch"%a+"do
aA[q]=function()end end
function aA:SetMaxHeight(q)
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
s=b("Frame",{Name="Content",BackgroundTransparency=1,Size=ag(1,0),AutomaticSize=aB.Y})
for u,v in ab(r:GetChildren())do
if v:IsA"GuiObject"then
v.Parent=s end end
a0(s,g.ElementGap)
s.Parent,self.Frame,self.Container=r,s,s end
local u=f(b("ScrollingFrame",{BackgroundTransparency=1,LayoutOrder=3,CanvasSize=d(),AutomaticCanvasSize=aB.Y,ScrollBarThickness=3,ScrollBarImageTransparency=.6,ScrollingDirection=aX.Y},s.Parent),{ScrollBarImageColor3="Glyph"})
b("UIPadding",{PaddingLeft=ao(0,8),PaddingRight=ao(0,8),PaddingTop=ao(0,1)},u)
s.Parent=u
function self.Fit()
u.Visible=s.Visible
u.Size=d(1,16,0,math.ceil(ai(s.AbsoluteSize.Y/self.W.Scale.Scale+2,ae(40,(self.MaxHeight or 9999)-t))))end
for v,w in ab{"AbsoluteSize","Visible"}do
s:GetPropertyChangedSignal(w):Connect(self.Fit)end
self.Fit()end)end
function ck(q,r,s,...)
local t=false
task.defer(function()
if not t then
q()end end)
e:SafeCallback(r,...)
e:SafeCallback(s,...)
t=true
q()end
function bu(q,r)
ck(function()
e:UpdateDependencyBoxes()
if q._synced then
e:UpdateKeybindFrame()end end,q.Callback,function(s)
return e:SafeCallback(q.Changed,if r==nil then q.Value else s)end,if r==nil then q.Value else r)end
function aA:Control(q,r,s,t,u)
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
bu(self)end end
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
aH(self.Parent.Addons or self.Parent.Elements,self)
if q and r==nil then
aH(q,self)elseif q and q[r]==self then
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
bt.KeyPicker(self._box,self,q,r)
return self end
function j:AddColorPicker(q,r)
bt.ColorPicker(self._box,self,q,r)
return self end
function j:AddSettings(q)
return self.Settings or bt.Settings(self._box,self,q or{})end
local function q(r,s,t,u,v)
local w=b("Frame",{Name="Accessories",BackgroundTransparency=1,AnchorPoint=ad(1,.5),Position=d(1,0,.5,0),Size=ag(0,1),AutomaticSize=aB.X,ZIndex=3})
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
function aA:NextOrder()
self.Order+=1
return self.Order end
function a0(r,s)
return b("UIListLayout",{Padding=ao(0,s),SortOrder=Enum.SortOrder.LayoutOrder,HorizontalAlignment=Enum.HorizontalAlignment.Center},r)end
function bT(r,s,t)
return r.MouseEnter:Connect(function()
local u=s()
t=t or e.Window and e.Window._W
if t and u and u~=""then
t:ShowTooltip(r,u)end end),r.MouseLeave:Connect(function()
if t then
t:HideTooltip(r)end end)end
function aA:SetTooltip(r)
self.Tooltip=r
if self.Tipped or not(r or self.W.Slim)then
return end
self.Tipped=true
local function s()
bT(self.Button,function()
return self.Tooltip or self.W.Slim and self.Name end,self.W)end
if rawget(self,"Button")then
s()else
self:Mount(s)end end
function ci(r,s,t,u,v)
local w,x=0,aM()
local function y()
if w==0 then
return end
local z,A=aD(t.Text,13,av.GothamMedium)*1.04+12,w
local B=v()
local C=z+B<=A
local D=ah(C and ai(A-z,ae(B,A*.52,104))or A)
x(s,"Size",d(1,0,0,C and g.RowHeight or g.RowHeight+22))
x(t,"Size",C and d(1,-D-8,1,0)or d(1,0,0,18))
x(u,"AnchorPoint",ad(1,1))
x(u,"Position",ag(1,1))
x(u,"Size",d(0,D,0,g.RowHeight))
return D end
r.Host:Track(s,function(z)
w=z
return y end)
return y end
function cj(r,s,t)
local u=b("Frame",{Name="Row",BackgroundTransparency=1,Size=d(1,0,0,t and ae(22,t+9)or g.RowHeight),LayoutOrder=s})
local v=f(at(u,{Name="Label",FontFace=ay,TextSize=t or 13,RichText=true,Size=d(1,-10,1,0),ZIndex=2}),{TextColor3="TextSecondary"})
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
u.Size=d(1,0,0,g.RowHeight)end
y=q(r,u,x,function(z)
v.Size=d(1,-z-6,1,0)end)
return y end
return w end
local function r(s,t,u)
local v=b("Frame",{Name="Header",BackgroundTransparency=1,Size=d(1,0,0,20),LayoutOrder=1},s)
local w,x=aG(v,u,t,16,3),13
if w then
w.Position,x=d(0,8,.5,0),24
f(w,{ImageColor3="Accent"})else
local y=f(b("Frame",{AnchorPoint=ad(0,.5),Position=ag(0,.5),Size=c(4,13),ZIndex=3},v),{BackgroundColor3="Accent"})
an(y,2)end
local y=f(at(v,{Text=t,TextSize=14,Position=c(x,0),Size=d(1,-x,1,0),ZIndex=3}),{TextColor3="TextPrimary"})
return v,y end
local function s(t,u,v,w)
local x=b("Frame",{Name=u,Size=d(1,0,0,0),AutomaticSize=aB.Y,LayoutOrder=v},t)
if w then
x.BackgroundTransparency=1 else
bE(x,g.CardRadius)
b("UIPadding",{PaddingTop=ao(0,g.CardPadding),PaddingBottom=ao(0,g.CardPadding),PaddingLeft=ao(0,g.CardPadding),PaddingRight=ao(0,g.CardPadding)},x)end
a0(x,9)
return x,x end
aA.NewCard=s
function cB(t,u,v,w,x,y)
local z,A,B=be(t,u),x.Name or"Groupbox",x.Collapsed==true
z.Name,z.Type,z.Place=A,"Groupbox",w
local C,D=string.format("%s/%s/%s",t.Info.Title,ar(u.Name),A),nil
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
F=F or f(at(self.Frame,{FontFace=ay,TextSize=12,TextWrapped=true,TextTruncate=aJ.None,Size=ag(1,0),AutomaticSize=aB.Y,LayoutOrder=0}),{TextColor3="TextMuted"})
F.Text,F.Visible=self.Description or"",self.Description~=nil end)end
z:Mount(function()
local G,H=s(nil,"Groupbox_"..A,w)
local I,J=r(H,ar(A),x.IconName or x.Icon)
local K
if E then
J.Size-=c(22,0)
local L
K,L=b3(I,3,"TextMuted")
L.Position=d(1,-7,.5,0)end
local L=b("Frame",{Name="Content",BackgroundTransparency=1,Size=d(1,0,0,0),AutomaticSize=aB.Y,LayoutOrder=3},H)
a0(L,g.ElementGap)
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
P=bP(ax.Move,1,1-R,function(S)
L.Visible=S>0
L.ClipsDescendants=S<1
L.AutomaticSize=S<1 and aB.None or aB.Y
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
local Q=b("TextButton",{Name="Fold",BackgroundTransparency=1,Position=c(-g.CardPadding,-g.CardPadding),Size=d(1,g.CardPadding*2,1,g.CardPadding+6),ZIndex=4},I)
Q.MouseButton1Click:Connect(function()
z:SetCollapsed(not z.Collapsed)
aF.Folds[C]=if z.Collapsed==B then nil else z.Collapsed
bH("Folds",C)
au(z.Collapsed and"ToggleOff"or"ToggleOn")end)end
G.Parent=v()end)
if x.Description then
z:SetDescription(x.Description)end
if x.MaxHeight then
z:SetMaxHeight(x.MaxHeight)end
if x.Visible==false then
z:Hide()end
return z end
function b4(t,u,v,w,x,y)
local z=be(t,u)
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
A=b("Frame",{Name="Segments",Size=d(1,0,0,g.RowHeight),LayoutOrder=1},B)
a7(A,9)
C=b("Frame",{Name="Lens",BackgroundTransparency=1,Position=d(0,0,0,3),Size=d(0,0,1,-6),ZIndex=3},A)
D=bG(C,bc(C,7,3,false,true),{Axis="X",Width=0,MaxStretch=16,StretchPerSpeed=.04,Squash=2,PressX=0,PressY=0})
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
I=ar(I or"")
local L,M=be(t,u),I:match"%S"and I or ar(#z.Tabs+1)
L.Name,L.Type,L.Tabbox,L.Within=M,"SubTab",z,z.Within
if M~=I then
I=""end
function L:Show()
if z.ActiveTab==L then
return end
au"Tab"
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
local N=b("Frame",{Name="Tab_"..M,BackgroundTransparency=1,Size=d(1,0,0,0),AutomaticSize=aB.Y,LayoutOrder=3,Visible=z.ActiveTab==L},B)
a0(N,g.ElementGap)
L:View(N,N)
L.Button=b("TextButton",{Name=M,BackgroundTransparency=1,ZIndex=4},A)
if not L.Visible then
L.Button.Visible=false end
local function O()
return z.ActiveTab==L and aa.TextPrimary or aa.TextMuted end
L.Label=f(at(L.Button,{Text=I,TextSize=12,TextXAlignment=aq.Center,Position=c(4,0),Size=d(1,-8,1,0),ZIndex=5}),{TextColor3=O})
L.Sign=J and aG(L.Button,J,nil,14,5)
if L.Sign then
f(L.Sign,{ImageColor3=O})end
L.Button.MouseButton1Click:Connect(function()
L:Show()end)
if not u.Building then
F(true)end end)
K=K or x.MaxHeight
if K then
L:SetMaxHeight(K)end
return L,M end
return z end
function aA:AddTabbox(t)
local u=b4(self.W,self.Host,function()
return self.Frame end,self:NextOrder(),al(t)=="table"and t or{},true)
u.Within=self
self:Hold(u)
return u end
local function t(u,v,w)
local x=be(u.W,u.Host)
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
function aA:AddDependencyBox()
local u=self:NextOrder()
return t(self,function()
local v=b("Frame",{Name="DependencyBox",BackgroundTransparency=1,Size=d(1,0,0,0),AutomaticSize=aB.Y,LayoutOrder=u},self.Frame)
a0(v,g.ElementGap)
return v,v end)end
function aA:AddDependencyGroupbox()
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
function aA:AddLabel(...)
local v,w=u("DoesWrap",...)
local x=self:Control({Type="Label",Text=v.Text or"",DoesWrap=v.DoesWrap==true},w,v,e.Labels)
local y,z=self:NextOrder(),v.Size or 13
local A
self:Mount(function()
if v.DoesWrap then
A=f(at(nil,{Name="Label",Text=x.Text,FontFace=ay,TextSize=z,RichText=true,TextWrapped=true,TextTruncate=aJ.None,TextYAlignment=Enum.TextYAlignment.Top,Size=d(1,0,0,0),AutomaticSize=aB.Y,LineHeight=1.15,LayoutOrder=y}),{TextColor3="TextSecondary"})
x.Instance=A else
local B=cj(self,y,z)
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
function aA:AddStats(v,w)
local x,y=nil,v
if al(v)~="table"then
x,y=v,w end
y=y or{}
local z,A=self.Host,self.W
local B=self:Control({Type="Stats",Text=y.Text,Values={}},x,nil,x and e.Labels)
local C,D,E={},0,{}
local F,G,H=self:NextOrder(),false,0
local I=aM()
local J,K
local function L(M)
local N=E[M]
if N then
return N end
N={Name=f(at(J,{Name="Name",FontFace=ay,TextSize=13}),{TextColor3="TextSecondary"}),Value=f(at(J,{Name="Value",TextSize=13,TextXAlignment=aq.Right,TextTruncate=aJ.None}),{TextColor3="TextPrimary"})}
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
K=K or f(at(J,{Name="Title",FontFace=ay,TextSize=12,Size=d(1,0,0,16)}),{TextColor3="TextMuted"})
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
local W=aD(S.Shown,13,av.GothamBold)+6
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
T.Bar=T.Bar or a.Bar(J,3,bq,I)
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
P=ar(P)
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
R=ar(R or(T and ah(T*100+.5)/100 ..(y.Suffix or""))or Q)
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
aK(B.Values)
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
z=aD(w,12,av.GothamMedium)/2+9
f(at(y,{Text=w,FontFace=ay,TextSize=12,TextXAlignment=aq.Center,Size=ag(1,1),ZIndex=3}),{TextColor3="TextMuted"})end
for A=0,1 do
local B=f(b("Frame",{AnchorPoint=ad(A,.5),Position=d(A,0,.5,0),Size=d(.5,-z,0,1),BackgroundTransparency=.55},y),{BackgroundColor3="Rim"})
b("UIGradient",{Rotation=A==0 and 0 or 180,Transparency=aY(0,1,1,.3)},B)end
if w then
return y end
local A=f(b("Frame",{AnchorPoint=ad(.5,.5),Position=ag(.5,.5),Size=c(4,4),BackgroundTransparency=.15},y),{BackgroundColor3="Accent"})
an(A,1)
return y end
function aA:AddDivider(v)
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
return as(1,1,1)end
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
function aA:AddButton(...)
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
K=aG(F.Holder,F.Icon,nil,15,4)
if K then
K.Position=d(0,18,.5,0)
f(K,{ImageColor3=function()
return w.Text(F)end,ImageTransparency=function()
return F.Disabled and.55 or 0 end})end
H.Position=c(K and 30 or 6,0)
F:_fit()end
local function M()
if not z then
z=b("Frame",{Name="Buttons",BackgroundTransparency=1,Size=d(1,0,0,g.RowHeight),LayoutOrder=y},self.Frame)
b("UIListLayout",{FillDirection=Enum.FillDirection.Horizontal,SortOrder=Enum.SortOrder.LayoutOrder,Padding=ao(0,8)},z)end
local N=f(b("TextButton",{Name="Button",LayoutOrder=G,ClipsDescendants=true,Visible=F.Visible}),{BackgroundColor3=function()
return w.Color(F)end,BackgroundTransparency=function()
return w.Clear(F)end})
ap.Corner(N,9,"ButtonCorner",9)
f(b("UIGradient",{Transparency=aY(0,0,1,.2)},N),a6("Buttons",90))
I=f(ap.Border(N),{Color=F.Risky and"Danger"or"Rim"})
H=f(at(N,{Text=F.Text,TextSize=13,TextXAlignment=aq.Center,Size=d(1,-12,1,0),Position=c(6,0),ZIndex=4}),{TextColor3=function()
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
ac(H,h.Hover,{TextColor3=U and aO()or w.Text(F)})
if K then
ac(K,h.Hover,{ImageColor3=U and aO()or w.Text(F)})end
if P then
P.ImageColor3=U and aO()or w.Light(F)end end
local U,V
local function W(X)
if not V then
if X==0 then
return end
local Y=b("UIScale",{},N)
V=bP(ax.Quick,ax.Give,0,function(Z)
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
au"Hover"end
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
cJ(N,3)
au(F.Risky and"Close"or"Press")
if F.DoubleClick and not D.Confirm and not J then
local Y={}
J=Y
H.Text="Click again to confirm"
ac(H,h.Hover,{TextColor3=aa.Warning})
U=U or f(b("Frame",{Name="Fuse",AnchorPoint=ad(.5,1),Position=d(.5,0,1,0),ZIndex=4},N),{BackgroundColor3="Warning"})
U.Size=d(1,0,0,2)
ac(U,TweenInfo.new(v,Enum.EasingStyle.Linear),{Size=d(0,0,0,2)})
aw(v,function()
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
aH(A,F)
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
bt.Settings=function(i,j,k)
local l=i.W
local m=(l.Level or 1)+1
local n=setmetatable({Level=m,OpenPopup=function(n,o,p,q,r)
l:OpenPopup(o,p,q,r or m)end,ClosePopup=function(n,o)
l:ClosePopup(o or m)end},{__index=l,__newindex=l})
local o=bJ(n)
local p=be(n,o)
p.Type,p.Parent,p.Within,p.Width="Settings",j,i,k.Width
local q,r,s,t,u
local function v(w)
s.Parent,s.Visible,s.Position,s.Size=n.Overlay,w,c(-4000,0),c(ai(p.Width or 250,n.Holder.Size.X.Offset-16),40)end
function o.Attach()
v(not o.Scope.hidden)end
local function w()
return math.ceil(t.AbsoluteContentSize.Y/n.Scale.Scale)+24 end
i:Mount(function()
q=f(b("TextButton",{Name="Gear",BackgroundTransparency=.84,TextSize=12,Size=c(24,24),LayoutOrder=700,ZIndex=5},j:_strip()),{BackgroundColor3="LensTint",TextColor3="TextSecondary",FontFace=ba.Bold.FontFace})
an(q,7)
f(b("UIStroke",{ApplyStrokeMode=aS.Border,Transparency=.55},q),{Color="Rim"})
r=aG(q,"settings",nil,15,5)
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
s=b("ScrollingFrame",{Name="Content",BackgroundTransparency=1,CanvasSize=d(),ScrollBarThickness=2,ScrollingDirection=aX.Y,ZIndex=2},n.Overlay)
f(s,{ScrollBarImageColor3="Accent"})
b("UIPadding",{PaddingTop=ao(0,12),PaddingLeft=ao(0,12),PaddingRight=ao(0,12)},s)
t=a0(s,g.ElementGap)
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
bZ(o.Scope)
o:CatchUp()
local x,y=s.Size.X.Offset,ai(w(),n.Holder.Size.Y.Offset-40)
s.CanvasSize=c(0,w())
local z=b("Frame",{Name="SettingsCard",Size=c(x,0),ClipsDescendants=true})
bs(z,12,30)
n:PlacePopup(z,q,8,y)
s.Parent,s.Position,s.Size=z,d(),ag(1,1)
local A=h.Pour(n,z,q,x,y,true)
z.Catcher.MouseButton1Click:Connect(function()
l:ClosePopup(m)end)
function A.Gone()
if not u and s.Parent then
v(false)end end
au"Open"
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
aH(j.Addons,p)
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
local s=f(b("Frame",{Name="Switch",Size=c(j,k),LayoutOrder=1000,ZIndex=3}),{BackgroundColor3="Field",BackgroundTransparency=ct})
ap.Corner(s,n,"SwitchCorner",n)
local t=f(b("UIStroke",{},s),{Color=bQ})
local u=bS(s,l,nil,6)
ap.Corner(u,o,"SwitchCorner",n)
local v,w,x
local y=a.Lit(r,cp)
local function z()
v=cc(s,4,y,"Toggles")
w=v:FindFirstChildOfClass"UIGradient"
ap.Corner(v,n,"SwitchCorner",n)
v.Size=ag(1,1)
v.BackgroundTransparency=1
x=cf(v,5,cx,.1)
x.from=64
x.Label.Size=c(20,20)
x:Fit(26)
x:Draw()end
local A,B,C=r.Value and 1 or 0,0,0
local D=aM()
local function E()
local F=ai(6,ak(B)*1.2)+C*5
local G=m+(l-m)*A
local H=G-2*A+F
local I=G-ai(3,F*.3)
local J=k/2
local K=J+(j-k)*A+(.5-af(A,0,1))*C*5
D(u,"Position",c(K,k/2))
D(u,"Size",c(H,I))end
local F=bP(ax.Move,ax.Give,A,function(F,G)
A,B=F,G
E()end,.002)
local G
local function H()
local I,J=r.Value,aa.Knob
if not I then
J=cI()elseif not a.Current.paint.Knobs and aa.Knob.G<=.5 then
J=as(1,1,1)end
return J,r.Disabled and(I and.3 or.5)or 0 end
f(u,{BackgroundColor3=function()
return(H())end,BackgroundTransparency=function()
return(select(2,H()))end})
local function I()
return r.Value and(r.Disabled and.6 or 0)or 1 end
local J,K={},i()
local L=false
function J.render(M)
local N=r.Value
if K.already(N,M)then
if N and not M then
x:Wake(1.2)end
return end
if N and not v then
z()end
if v then
x:Show(N and not r.Disabled,M)
x:Hover(N and L and not r.Disabled)end
local O,P=H()
t.Transparency=N and.55 or.78
if M then
F:Snap(N and 1 or 0)
if v then
v.BackgroundTransparency=I()end
u.BackgroundColor3,u.BackgroundTransparency=O,P else
F:Set(N and 1 or 0)
if v then
ac(v,h.Hover,{BackgroundTransparency=I()})end
ac(u,h.Hover,{BackgroundColor3=O})
u.BackgroundTransparency=P
if N then
x:Wake(1.2)end end end
function J.dim()
K.forget()
J.render(true)
if not v then
return end
w.Color=y()
ac(v,h.Now,{BackgroundTransparency=I()})end
function J.press(M)
if not G then
if M==0 then
return end
G=bP(ax.Quick,ax.Give,0,function(N)
if N==C then
return end
C=N
E()end,.002)end
G:Set(M)end
function J.hold(M,N,O)
local P=(M.Position.X-s.AbsolutePosition.X)/N
local Q,R,S,T=M.Position,nil,j-k,nil
J.press(1)
aV(M,function(U)
local V=U-Q
if P<-8 or P>j+8 then
return end
if not R then
if ak(V.X)<5 or ak(V.Y)>ak(V.X)then
return end
R,J.sliding=A-V.X/N/S,true
T=M.UserInputType==aI.Touch and s:FindFirstAncestorWhichIsA"ScrollingFrame"
if T then
T.ScrollingEnabled=false end
K.forget()end
F:Snap(af(R+V.X/N/S,0,1))end,function(U,V)
J.press(0)
if not R then
return end
J.sliding=false
if T then
T.ScrollingEnabled=true end
local W=U.X/N/S
F.velocity=af(W,-8,8)
if V then
O(r.Value)else
O(if ak(W)>12 then W>0 else A>.5)end end)end
function J.hover(M)
L=M
if v then
x:Hover(M and r.Value)end end
q.SetControl(s,j)
return J end
local function q(r,s)
local t=b("Frame",{Name="Checkbox",Size=c(20,20),LayoutOrder=1000,ZIndex=3})
a7(t,7,true)
local u=a.Lit(s,cp)
local v=cc(t,4,u,"Toggles")
v.AnchorPoint,v.Position=ad(.5,.5),ag(.5,.5)
ap.Corner(v,7,"ButtonCorner",9)
local w=v:FindFirstChildOfClass"UIGradient"
local function x()
return s.Value and(s.Disabled and.6 or 0)or 1 end
local function y()
return ag(s.Value and 1 or.6,s.Value and 1 or.6)end
local z=cz(t,5)
local A,B={},i()
function A.render(C)
local D=s.Value
if B.already(D,C)then
return end
if C then
v.BackgroundTransparency,v.Size=x(),y()else
ac(v,h.Hover,{BackgroundTransparency=x()})
ac(v,D and h.Enter or h.Exit,{Size=y()})end
z(D,C)end
function A.dim()
w.Color=u()
B.forget()
A.render(true)
ac(v,h.Now,{BackgroundTransparency=x()})end
r.SetControl(t,20)
return A end
function aA:AddToggle(r,s)
s=s or{}
local t,u=self.W,self.Host
local v=self:Control({Type="Toggle",Value=s.Default==true,Text=s.Text or ar(r),Risky=s.Risky==true},r,s,e.Toggles)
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
y=cj(self,x)
y.Label.Text=v.Text
f(y.Label,{TextColor3=B})
z=if w then q(y,v)else p(y,v)
local D=f(b("TextButton",{Name="Hitbox",AnchorPoint=ad(.5,.5),Position=ag(.5,.5),Size=d(1,8,1,6),BackgroundTransparency=1,ZIndex=1},y.Row),{BackgroundColor3="LensTint"})
an(D,11)
D.MouseEnter:Connect(function()
if not v.Disabled then
ac(D,h.Hover,{BackgroundTransparency=.94})
if z.hover then
z.hover(true)end
au"Hover"end
v:_tip(D)end)
D.MouseLeave:Connect(function()
ac(D,h.Leave,{BackgroundTransparency=1})
if z.press then
z.press(0)
z.hover(false)end
t:HideTooltip(D)end)
local E=0
if z.hold then
D.InputBegan:Connect(function(F)
if v.Disabled or not aP(F)then
return end
z.hold(F,t.Scale.Scale,function(G)
E=os.clock()
if G==v.Value or v.Disabled then
return z.render(false)end
task.spawn(v.SetValue,v,G)
au(G and"ToggleOn"or"ToggleOff")end)end)end
D.MouseButton1Click:Connect(function()
if v.Disabled or z.sliding or os.clock()-E<.05 then
return end
local F=not v.Value
task.spawn(v.SetValue,v,F)
au(F and"ToggleOn"or"ToggleOff")end)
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
ac(y.Label,h.Hover,{TextColor3=F})end
A=F end
for E,F in ab(v.Addons)do
if F.SyncToggleState then
F.Toggled=v.Value end end
bu(v)end
function v:SetText(D)
v.Text=D
if y then
y.Label.Text=D end end
return v end
function aA:AddCheckbox(r,s)
return self:AddToggle(r,aZ(s or{},{Checkbox=true}))end end
local b5
do
local function i()
return ap.Get("SliderHeight",20)end
local function j()
return ah(i()/2)end
function b5(k)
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
z=ae(aD(q(n.Min),12,av.GothamBold),aD(q(n.Max),12,av.GothamBold))+14
if not t then
return end
x=ae(62,aD(n.Text,13,av.GothamMedium)+10)
y=ae(46,z)end
A()
local B=f(at(u,{Name="Label",Text=n.Text,FontFace=ay,TextSize=13,Size=t and d(0,x,1,0)or d(1,-z,0,18),ZIndex=2}),{TextColor3="TextSecondary"})
local C=f(at(u,{Name="Value",TextSize=12,FontFace=bn,TextTruncate=aJ.None,TextXAlignment=aq.Right,AnchorPoint=ad(1,t and.5 or 0),Position=t and d(1,0,.5,0)or d(1,0,0,0),ZIndex=2}),{TextColor3="TextPrimary"})
local D=f(b("Frame",{Name="Tube",AnchorPoint=ad(0,t and.5 or 1),Position=t and d(0,x,.5,0)or d(0,0,1,0),Size=d(1,-x-y,0,v),ZIndex=2},u),{BackgroundColor3="Field",BackgroundTransparency=ct})
ap.Bind(b("UICorner",{},D),b5)
f(b("UIStroke",{Transparency=.78},D),{Color=bQ})
local E=a.Lit(n,cG)
local F=cc(D,3,E,"Sliders")
ap.Bind(b("UICorner",{},F),b5)
local G=cf(F,4,cy,.1)
local H=bS(D,v-4,nil,6)
ap.Bind(b("UICorner",{},H),k)
local I,J
local K=aM()
local L={}
local function M()
local N=n.Max-n.Min
local O=n.Rounding==0 and N>=2 and N<=12 and ah(N-1)or 0
for P=1,ae(O,#L)do
local Q=L[P]
if not Q then
Q={Frame=b("Frame",{AnchorPoint=ad(.5,.5),Size=c(2,6),ZIndex=5},D)}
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
O=aD(Q,12,av.GothamBold)+4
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
I=f(at(D,{Name="Bubble",Text=N,TextSize=11,TextTruncate=aJ.None,TextXAlignment=aq.Center,AnchorPoint=ad(.5,1),Size=c(O+12,20),BackgroundTransparency=0,ZIndex=8}),{BackgroundColor3="Accent",TextColor3=aO})
an(I,6)
J=b("UIScale",{Scale=0},I)end
ac(J,R and h.Enter or h.Exit,{Scale=R and 1 or 0})end
local R=b("TextButton",{Name="Hitbox",BackgroundTransparency=1,Position=c(0,-4),Size=d(1,0,1,8),ZIndex=10},D)
local S=aM()
local T,U=false,false
local V,W
local X,Y=0,0
local Z=0
local _,a1=0,0
local bl,bv=0,0
local bK,cl=0,0
local cC=0
local function cD()
local cL=w+4
local cM=ah(cL*(1-X)+.5)
K(F,"Size",d(X,cM,1,0))
G:Fit(X*cC+cM,v)
local cN=ai(4,ak(Y)/160)
local cO=(X>.5 and 1 or-1)*bK-math.sign(Y)*cN/2
K(H,"Position",d(X,cM-cL/2+cO,.5,0))
K(H,"Size",c(w+bl*3+cN-bK*2,v-4+bl*2-cN*.3+bK))
if I then
K(I,"Position",d(X,cM-cL/2,0,-5))end
for cP,cQ in ab(L)do
local cR=cQ.Pct<=X+.001
cQ.Lit=cR
S(cQ.Frame,"BackgroundColor3",cR and aa.Knob or aa.Glyph)
S(cQ.Frame,"BackgroundTransparency",cR and 1 or.6)end end
s:Track(D,function(cL)
cC=cL
return cD end)
local cL
if t then
s:Track(u,function(cM)
cL=function()
local cN=ah(af(cM-y-52,0,x))
K(B,"Size",d(0,ae(0,cN-8),1,0))
K(D,"Position",d(0,cN,.5,0))
D.Size=d(1,-cN-y,0,v)end
return cL end,true)end
local function cM()
A()
if cL then
cL()elseif not t then
K(B,"Size",d(1,-z,0,18))end end
local cN=v
local cO=aC.Room*a2()
ap.Bind(u,function()
v,w=i(),j()
u.Size=d(1,0,0,t and ae(g.RowHeight,v)or 22+v)
if cO~=aC.Room*a2()then
cO=aC.Room*a2()
cM()
local cP=N
if cP then
N=nil
P(cP)end end
if v==cN then
return end
cN=v
D.Size=d(1,D.Size.X.Offset,0,v)
M()
cD()end)
local function cP(cQ)
if n.Max==n.Min then
return 0 end
return af((cQ-n.Min)/(n.Max-n.Min),0,1)end
X=cP(n.Value)
local function cQ(cR)
if not W then
return cR end
local cS=cR*W
local cT=ah(cS+.5)
local cU=(cS-cT)*2
return(cT+math.sign(cU)*ak(cU)^2.2/2)/W end
local cR={Whole=true}
function cR:Step(cS)
local cT=ae(1,cC-w-4)
local cU,cV=cP(n.Value),0
if V then
cU=cQ(af(V,0,1))
Z+=((cU-X+_)*cT/cS-Z)*(1-math.exp(-cS/.04))
_,a1=am.Solve(_,a1,0,ax.Grip,1,cS)
X,Y=cU+_,Z+a1*cT
cV=ai(1,ae(-V,V-1,0)*cT/40)else
local cW
X,cW=am.Solve(X,Y/cT,cU,ax.Move,ax.Give,cS)
Y=cW*cT
if X<0 or X>1 then
X,cl,Y=af(X,0,1),cl+ai(8,ak(Y)/40),0 end end
local cW=U and 1 or T and.4 or 0
bl,bv=am.Solve(bl,bv,cW,U and ax.Quick or ax.Move,ax.Give,cS)
bK,cl=am.Solve(bK,cl,cV,ax.Quick,ax.Give,cS)
if ak(X-cU)*cT>.15 or ak(Y)>3 or ak(a1)*cT>3 or ak(bl-cW)+ak(bK-cV)>.02 or ak(bv)+ak(cl)>.4 then
return true end
X,Y,_,a1,bl,bv,bK,cl=cU,0,0,0,cW,0,cV,0
return false end
function cR:Render()
G.drive=U and 3+ai(15,ak(Y)/40)or nil
cD()end
local cS=0
local function cT(cU)
local cV,cW=D.AbsolutePosition.X,D.AbsoluteSize.X
if cW<=0 then
return end
local cX=(w+4)/2*r.Scale.Scale
local cY=V
V=(cU-cS-cV-cX)/ae(1,cW-cX*2)
if cY and(V>=1 and cY<1 or V<=0 and cY>0)then
cl+=ai(8,ak(Y)/40)
au"End"end
task.spawn(n.SetValue,n,n.Min+(n.Max-n.Min)*af(V,0,1))
am.Wake(cR)end
local function cU(cV,cW)
local cX=ah((n.Max-n.Min)*10^n.Rounding+.5)
W=cX>=1 and cC/cX>=10 and cX or nil
local cY=X
V,Z=X,0
cS=cV-D.AbsolutePosition.X-((w+4)/2+X*(cC-w-4))*r.Scale.Scale
if not cW then
cS=0
cT(cV)end
_,a1=cY-cQ(af(V,0,1)),cW and 0 or Y/ae(1,cC-w-4)end
local function cV(cW)
U=cW
au(cW and"Press"or"ToggleOff")
G:Hold(cW)
Q(cW)
am.Wake(cR)end
R.MouseEnter:Connect(function()
if not n.Disabled then
T=true
G:Hover(true)
au"Hover"
am.Wake(cR)end
n:_tip(R)end)
R.MouseLeave:Connect(function()
T=false
G:Hover(false)
am.Wake(cR)
r:HideTooltip(R)end)
R.InputBegan:Connect(function(cW)
if not aP(cW)or n.Disabled or U then
return end
local cX=cW.UserInputType==aI.Touch
local cY,cZ=cW.Position,nil
local c_=D.AbsolutePosition.X+((w+4)/2+X*(cC-w-4))*r.Scale.Scale
local c0=ak(cY.X-c_)<=(w/2+(cX and 14 or 3))*r.Scale.Scale
local function c1(c2)
cZ=cX and R:FindFirstAncestorWhichIsA"ScrollingFrame"
if cZ then
cZ.ScrollingEnabled=false end
cV(true)
cU(c2,c0)end
if c0 or not cX then
c1(cY.X)end
local c2=false
aV(cW,function(c3)
if n.Disabled then
return end
if not U and not c2 then
local c4,c5=ak(c3.X-cY.X),ak(c3.Y-cY.Y)
if ae(c4,c5)<8 then
return end
c2=c5>c4
if not c2 then
c1(c3.X)end end
if U then
cT(c3.X)end end,function(c3,c4)
if not U then
if c2 or c4 or n.Disabled then
return end
c1(cY.X)end
if cZ then
cZ.ScrollingEnabled=true end
V,_,a1=nil,0,0
Y=af(c3.X/r.Scale.Scale*.3,-160,160)
cV(false)end)end)
local cW
local cX=b("TextButton",{Name="Type",BackgroundTransparency=1,AnchorPoint=ad(1,1),Position=d(1,4,1,0),Size=d(1,12,1,3),ZIndex=11},C)
cX.MouseButton1Click:Connect(function()
if n.Disabled or cW or o.AllowRightClickInput==false then
return end
cW=b("TextBox",{Name="Number",BackgroundTransparency=1,TextXAlignment=aq.Right,TextSize=12*a2(),FontFace=aC.Bold,TextColor3=bq(),Text=string.format("%."..n.Rounding.."f",n.Value),ClearTextOnFocus=false,AnchorPoint=C.AnchorPoint,Position=C.Position,Size=c(ae(t and y-10 or 64,O),18),ZIndex=12},u)
b("Frame",{BackgroundColor3=bq(),AnchorPoint=ad(1,1),Position=ag(1,1),Size=c(ae(28,O),1),ZIndex=12},cW)
C.Visible=false
cW.FocusLost:Connect(function()
local cY=cW.Text
local cZ,c_=cY:match"^(%D*%d+),(%d+)%D*$"
if c_ and(#c_~=3 or cZ:match"^%D*0$")then
cY=cY:gsub(",",".")end
local c0=not n.Disabled and(tonumber(cY)or tonumber((cY:gsub("[^%d%.%-]",""))))
cW:Destroy()
cW,C.Visible=nil,true
if c0 then
task.spawn(n.SetValue,n,c0)end end)
cW:CaptureFocus()
cW.CursorPosition,cW.SelectionStart=#cW.Text+1,1 end)
local cY={Holder=u,Label=B,Refit=cM}
function cY.range()
cM()
M()
cD()end
function cY.show(cZ)
P(q(n.Value))
if V then
return end
if cZ then
if X~=cP(n.Value)then
am.Wake(cR)end else
X,Y=cP(n.Value),0
cD()end end
function cY.changed(cZ)
if cZ then
G:Wake(1.2)end
if U then
au("Tick",.9+.25*cP(n.Value))end end
function cY.disable(cZ)
B.TextTransparency=cZ and.5 or 0
C.TextTransparency=cZ and.5 or 0
F:FindFirstChildOfClass"UIGradient".Color=E()
F.BackgroundTransparency=cZ and.6 or 0
G:Show(not cZ,true)
H.BackgroundTransparency=cZ and.3 or 0 end
return cY end
function aA:AddSlider(m,n)
n=n or{}
local o=self.Host
local p=self:Control({Type="Slider",Min=n.Min or 0,Max=n.Max or 100,Rounding=n.Rounding or 0,Suffix=n.Suffix or"",Prefix=n.Prefix or"",Text=n.Text or ar(m),Compact=n.Compact==true,HideMax=n.HideMax},m,n,e.Options)
local q=self:NextOrder()
local r
local function s(t)
local u=n.FormatDisplayValue and n.FormatDisplayValue(p,t)
if u~=nil then
return ar(u)end
local v=p.Rounding>0 and string.format("%."..p.Rounding.."f",t)or ar(ah(t+.5))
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
bu(p,u)end end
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
p.Prefix=ar(u or"")
if r then
r.show(false)
r.Refit()end end
function p:SetSuffix(u)
p.Suffix=ar(u or"")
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
function aA:AddDropdown(n,o)
o=o or{}
local p=self.W
local q=self:Control({Type="Dropdown",Values=o.Values or{},Multi=o.Multi==true,AllowNull=o.AllowNull==true,SpecialType=o.SpecialType,Text=o.Text,DragSelect=o.DragSelect==true,ValueImages=o.ValueImages or{},FormatValue=o.FormatValue,FormatListValue=o.FormatListValue,FormatDisplayValue=o.FormatDisplayValue,DefaultValues=o.Values},n,o,e.Options)
local r,s=self:NextOrder(),o.Text~=nil
local function t()
local u,v={},q.FormatListValue or q.FormatValue
local function w(x,y,z,A)
z=ar(if v then v(y)else z)
local B=if v then z:gsub("<.->","")else z
aj(u,{Key=x,Raw=y,Label=z,Plain=B,Image=q.ValueImages[x]or q.ValueImages[y]or A or nil})end
if q.SpecialType=="Player"then
for x,y in ab(a8:GetPlayers())do
if y~=a8.LocalPlayer or o.ExcludeLocalPlayer==false then
w(y.Name,y,y.DisplayName,o.EnablePlayerImages and"rbxthumb://type=AvatarHeadShot&id="..y.UserId.."&w=48&h=48")end end elseif q.SpecialType=="Team"then
for x,y in ab(aQ"Teams":GetTeams())do
w(y.Name,y,y.Name)end elseif#q.Values>0 then
for x,y in ab(q.Values)do
if al(y)=="table"and y.DropdownDivider then
aj(u,{Divider=true,Title=y.Title and ar(y.Title),Plain=""})else
w(y,y,y)end end else
local x={}
for y in pairs(q.Values)do
aj(x,y)end
table.sort(x,function(y,z)
return ar(y)<ar(z)end)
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
aj(x,w and ar(w(if q.Multi then A.Raw else ar(A.Raw)))or A.Label)
y=y or A.Image end end
return x,y end
local x=q.Value
if x==nil or not table.find(q.Values,x)then
return{}end
return{ar(x)}end
local function w(x,y,z)
local A=aG(x,y,nil,18,4)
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
if#K>1 and aD(M,13,av.GothamMedium)>F+B.Size.X.Offset-4 then
M=#K.." picked"end
I(M,aa.TextPrimary)end end
local K
local function L()
J()
if K then
K()end
bu(q)end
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
local Y=U.X+T>W.X.Offset-g.PagePadding
if Y and X-T<g.PagePadding then
T=x.AbsoluteSize.X/p.Scale.Scale end
T=ah(T+.5)
local Z=q.Multi and#O>1 and j or 0
local _=12+Q+Z
local a1=(ae(W.Y.Offset-U.Y-V.Y,U.Y)-15-_)//i
if a1<l then
a1=(W.Y.Offset-16-_)//i end
a1=af(a1,1,o.MaxVisibleDropdownItems or k)
local function bl(bv)
return _+af(bv,1,a1)*i end
local bv=bl(#O)
local bK=b("Frame",{Name="DropdownDrawer",Size=c(T,0),ClipsDescendants=true,ZIndex=1},nil)
bs(bK,12,40)
p:PlacePopup(bK,z,6,bv)
if Y then
bK.Position=c(X-T,bK.Position.Y.Offset)end
local cl
local cC
if P then
local cD=aG(bK,"search",nil,15,3)
if cD then
cD.Position=c(21,22)
f(cD,{ImageColor3="TextMuted"})end
f(b("Frame",{Position=c(10,Q+1),Size=d(1,-20,0,1),BackgroundTransparency=.82,ZIndex=3},bK),{BackgroundColor3="Rim"})
cC=f(b("TextBox",{BackgroundTransparency=1,Position=c(36,4),Size=d(1,-46,0,Q-2),Text="",PlaceholderText="Search",FontFace=ay,TextSize=13,TextXAlignment=aq.Left,ClearTextOnFocus=false,ZIndex=3},bK),{TextColor3="TextPrimary",PlaceholderColor3="TextMuted",FontFace=ba.Medium.FontFace})
a9(cC)end
local cD=b("ScrollingFrame",{BackgroundTransparency=1,Position=c(0,6+Q),Size=d(1,0,1,-_),CanvasSize=d(),ScrollBarThickness=2,ScrollingDirection=aX.Y,ZIndex=2},bK)
f(cD,{ScrollBarImageColor3="Accent"})
local cL=b("Frame",{BackgroundTransparency=1,Position=c(6,0),Size=d(1,-12,0,i),Visible=false,ZIndex=2},cD)
local cM=f(b("Frame",{AnchorPoint=ad(.5,.5),Position=ag(.5,.5),Size=ag(1,1),BackgroundTransparency=.92,ZIndex=2},cL),{BackgroundColor3="LensTint"})
an(cM,8)
local cN=bG(cL,cM,bY.ListLens)
local cO=co{{cM,"BackgroundTransparency"}}
cO(0)
local cP
local cQ=bv-_
local cR,cS,cT,cU={},{},{},{}
K=function()
for cV,cW in pairs(cU)do
cW()end end
local cV=q.Multi and q.DragSelect and not e.IsMobile
local function cW(cX,cY)
local cZ=q.Value
local function c_(c0)
if not M then
return end
local c1=af((c0.Y-cD.AbsolutePosition.Y+cD.CanvasPosition.Y)//(i*p.Scale.Scale)+1,1,#cS)
q.Value=table.clone(cZ)
for c2=ai(cX,c1),ae(cX,c1)do
local c3=cS[c2].Key
if c3~=nil and not q.DisabledValues[c3]then
q.Value[c3]=not cZ[c3]or nil end end
J()
if K then
K()end end
c_(cY.Position)
aV(cY,c_,L)end
local function cX(cY)
local cZ=cS[cY]
local c_=(cY-1)*i
if cZ.Divider then
return aj(cR,(a.Divider(cD,cZ.Title,{Position=c(12,c_),Size=d(1,-24,0,i),ZIndex=3})))end
local c0=b("TextButton",{Name=cZ.Label,BackgroundTransparency=1,Position=c(6,c_),Size=d(1,-12,0,i),ZIndex=3},cD)
aj(cR,c0)
local c1=q.DisabledValues[cZ.Key]
local c2=cZ.Image and w(c0,cZ.Image,19)
if c2 and c1 then
c2.ImageTransparency=.55 end
local c3=at(c0,{Text=cZ.Label,FontFace=ay,TextSize=13,RichText=cZ.Label~=cZ.Plain or nil,Position=c(10+S,0),Size=d(0,T-52-S,1,0),TextColor3=u(cZ.Key)and aa.TextPrimary or aa.TextSecondary,TextTransparency=c1 and.55 or 0,ZIndex=4})
local c4,c5
local function c6()
c4=bc(c0,8,2)
c4.Size,c4.BackgroundTransparency=d(1,0,1,-2),1
c5=bF(c0,4,20,20,6)
c5.Position=d(0,T-30,.5,0)
local c7=aG(c5,"check",nil,14,5)
if c7 then
c7.Position,c7.ImageColor3=ag(.5,.5),aO()end end
local c7
local function c8(c9)
local da=u(cZ.Key)
if da==c7 then
return end
c7=da
local db=da and aa.TextPrimary or aa.TextSecondary
if da and not c4 then
c6()end
if c4 then
c5.Visible=da
local dc=da and cd()or 1
if c9 then
c4.BackgroundTransparency=dc else
ac(c4,h.Hover,{BackgroundTransparency=dc})end end
if c9 then
c3.TextColor3=db else
ac(c3,h.Hover,{TextColor3=db})end end
c8(true)
cU[cY]=c8
c0.MouseEnter:Connect(function()
cN:SetTarget(c_)
if not cL.Visible then
cN:Snap()end
cL.Visible=true
if not cP then
cO(1,h.Hover)end
cP=cY
if not u(cZ.Key)then
ac(c3,h.Hover,{TextColor3=aa.TextPrimary})end end)
c0.MouseLeave:Connect(function()
task.defer(function()
if cP~=cY or not c0.Parent then
return end
cP=nil
cO(0,h.Leave)end)
if not u(cZ.Key)then
ac(c3,h.Leave,{TextColor3=aa.TextSecondary})end end)
if cV then
return c0.InputBegan:Connect(function(c9)
if not c1 and c9.UserInputType==aI.MouseButton1 then
cW(cY,c9)end end)end
c0.MouseButton1Click:Connect(function()
if c1 then
return end
if q.Multi then
q.Value[cZ.Key]=(not q.Value[cZ.Key])or nil
task.spawn(L)else
if q.Value==cZ.Key and q.AllowNull then
q.Value=nil else
q.Value=cZ.Key end
task.spawn(L)
if M then
p:ClosePopup()end end end)end
local function cY()
local cZ=ae(0,#cS*i-cQ)
local c_=af(cD.CanvasPosition.Y/p.Scale.Scale,0,cZ)
local c0=ae(1,ah(c_/i)-1)
local c1=ai(#cS,math.ceil((c_+cQ)/i)+2)
for c2=c0,c1 do
if not cT[c2]then
cT[c2]=true
cX(c2)end end end
local cZ
local function c_(c0)
for c1,c2 in ab(cR)do
c2:Destroy()end
aK(cR)
aK(cS)
aK(cT)
aK(cU)
local c1=c0 and c0~=""and a.Lower(c0)or nil
local c2
for c3,c4 in ab(O)do
if c1 and c4.Divider then
c2=c4 elseif not c1 or a.Lower(c4.Plain):find(c1,1,true)then
if c2 then
aj(cS,c2)end
c2=nil
aj(cS,c4)end end
cD.CanvasSize=c(0,#cS*i)
cY()
if#cS==0 and not cZ then
cZ=f(at(cD,{FontFace=ay,TextSize=13,TextXAlignment=aq.Center,Size=d(1,0,0,i),ZIndex=4}),{TextColor3="TextMuted"})end
if cZ then
cZ.Visible,cZ.Text=#cS==0,c1 and"Nothing found"or"Nothing here yet"end
if cl then
cl.Fit(bl(#cS))end end
cD:GetPropertyChangedSignal"CanvasPosition":Connect(cY)
c_(nil)
if cC then
cC:GetPropertyChangedSignal"Text":Connect(function()
cL.Visible,cP=false,nil
cO(0)
c_(cC.Text)end)end
if Z>0 then
local function c0(c1,c2,c3)
local c4=f(b("TextButton",{Name=c1,Text=c1,BackgroundTransparency=.88,TextSize=12,AnchorPoint=ad(c2,1),Position=d(c2,6-12*c2,1,-6),Size=d(.5,-9,0,Z-8),ZIndex=4},bK),{TextColor3="TextPrimary",BackgroundColor3="LensTint",FontFace=ba.Bold.FontFace})
an(c4,8)
f(b("UIStroke",{ApplyStrokeMode=aS.Border,Transparency=.6},c4),{Color="Rim"})
c4.MouseEnter:Connect(function()
ac(c4,h.Hover,{BackgroundTransparency=.78})end)
c4.MouseLeave:Connect(function()
ac(c4,h.Leave,{BackgroundTransparency=.88})end)
a9(c4)
c4.MouseButton1Click:Connect(c3)end
local function c1(c2)
local c3=false
for c4,c5 in ab(cS)do
if not c5.Divider and u(c5.Key)~=c2 and not q.DisabledValues[c5.Key]then
q.Value[c5.Key],c3=c2 or nil,true end end
if c3 then
task.spawn(L)end end
c0("Pick all",0,function()
c1(true)end)
c0("Clear",1,function()
c1(false)end)end
ac(A,h.Hover,{Transparency=.35})
C(true)
cl=h.Pour(p,bK,z,T,bv)
p:OpenPopup(cl.Shell,function()
M,K=false,nil
ac(A,h.Leave,{Transparency=q.Disabled and.9 or.78})
C(false)
cl.Close()end)end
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
for R,S in ab{a8.PlayerAdded,a8.ChildRemoved}do
Q[R]=e:GiveSignal(S:Connect(J))end end
function q._shut()
if M then
p:ClosePopup()end end
function q._gone()
for R,S in ab(Q)do
S:Disconnect()
aH(e.Signals,S)end end
local R=self
self:Mount(function()
x=b("Frame",{Name="Dropdown",BackgroundTransparency=1,Size=d(1,0,0,s and g.RowHeight+22 or g.RowHeight),LayoutOrder=r,Visible=q.Visible})
if s then
y=f(at(x,{Text=q.Text,FontFace=ay,TextSize=13,Size=d(1,0,0,18)}),{TextColor3="TextSecondary"})end
z=b("TextButton",{Name="Field",AnchorPoint=ad(0,1),Position=d(0,0,1,0),Size=d(1,0,0,g.RowHeight),ZIndex=2},x)
A=a7(z,9)
B=at(z,{FontFace=ay,TextSize=13,Position=c(12,0),Size=d(1,-40,1,0),ZIndex=3})
local S
C,S=b3(z,3)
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
return aD(V,13,av.GothamMedium)*1.06+6-B.Size.X.Offset end
if s then
local U=ci(R,x,y,z,T)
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
f(B,{TextColor3=function()
return B.Text==(o.Placeholder or"Select...")and aa.TextMuted or aa.TextPrimary end})
local U=cu(z,A,q,B)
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
function aA:AddInput(i,j)
j=j or{}
local k=self:Control({Type="Input",Value=ar(j.Default or""),Numeric=j.Numeric==true,Finished=j.Finished==true or j.VerifyValue~=nil,MaxLength=j.MaxLength,Text=j.Text,Placeholder=j.Placeholder or"",ClearTextOnFocus=j.ClearTextOnFocus==true,ClearTextOnBlur=j.ClearTextOnBlur==true,AllowEmpty=j.AllowEmpty~=false,EmptyReset=j.EmptyReset or"---",VerifyValue=j.VerifyValue},i,j,e.Options)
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
bu(k,A)end
self:Mount(function()
q=b("Frame",{Name="Input",BackgroundTransparency=1,Size=d(1,0,0,m and g.RowHeight+22 or g.RowHeight),LayoutOrder=l,Visible=k.Visible})
if m then
r=f(at(q,{Text=k.Text,FontFace=ay,TextSize=13,Size=d(1,0,0,18)}),{TextColor3="TextSecondary"})end
t=b("Frame",{Name="Field",AnchorPoint=ad(0,1),Position=d(0,0,1,0),Size=d(1,0,0,g.RowHeight),ClipsDescendants=true,ZIndex=2},q)
local A=a7(t,9)
u=f(b("TextBox",{BackgroundTransparency=1,Position=c(12,0),Size=d(1,-24,1,0),Text=p,PlaceholderText=k.Placeholder,TextSize=13,FontFace=ay,TextXAlignment=aq.Left,TextTruncate=aJ.AtEnd,ClearTextOnFocus=k.ClearTextOnFocus,ZIndex=3},t),{TextColor3="TextPrimary",PlaceholderColor3="TextMuted",FontFace=ba.Medium.FontFace})
a9(u)
if k.MaxLength then
s=f(at(t,{TextSize=11,FontFace=ay,TextXAlignment=aq.Right,AnchorPoint=ad(1,0),Position=d(1,-12,0,0),ZIndex=3}),{TextColor3="TextMuted"})end
local B=cu(t,A,k,u)
function x()
u.TextEditable=not k.Disabled
B()end
k._paint,k._field,k._words,k._inset,k._taken=x,t,u,s and 16 or 5,12
local C
local function D()
C=C or bP(ax.Quick,.35,0,function(E)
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
ac(A,h.Leave,{Transparency=.78,Color=bQ()})
if not k.Finished or u.Text==k.Value then
return end
if E then
task.spawn(k.SetValue,k,u.Text)elseif k.ClearTextOnBlur then
u.Text=k.Value end end)
bT(t,function()
return k:_says()end,self.W)
y()
if k.Disabled then
x()end
local E=0
local F=m and ci(self,q,r,t,function()
local F=k.MaxLength and aD(("n"):rep(ai(k.MaxLength,60)),13,av.GothamMedium)or 0
return ae(110,F+E+28,aD(k.Placeholder,13,av.GothamMedium)+E+28)end)
function v()
if s then
local G=aD(("0"):rep(#ar(k.MaxLength)*2).."/",11,av.GothamMedium)+8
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
A=o(n(ar(A or"")))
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
local k={[aI.MouseButton1]="MB1",[aI.MouseButton2]="MB2",[aI.MouseButton3]="MB3"}
local function l(m)
if m.UserInputType==aI.Keyboard then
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
local B=at(z,{TextSize=12,TextXAlignment=aq.Center,TextTruncate=aJ.None,Size=ag(1,1),ZIndex=4})
local C=at(y,{FontFace=ay,TextSize=13,ZIndex=3})
local D=at(y,{FontFace=ay,TextSize=12,TextXAlignment=aq.Right,TextTruncate=aJ.None,AnchorPoint=ad(1,0),Position=ag(1,0),Size=d(0,50,1,0),ZIndex=3})
local E={Row=y,Cap=z,Rim=A,Key=B,Label=C,Mode=D,Paint=aM()}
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
y[E]=o(E.Modifiers,b8(E.Value))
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
H(G.Row,"Position",c(2,(z-1)*p.Row))
H(G.Cap,"Size",c(B,24))
I(G.Cap,"BackgroundColor3",F and aa.Accent or aa.LensTint)
I(G.Cap,"BackgroundTransparency",F and 0 or.88)
H(G.Rim,"Color",aa.Rim)
I(G.Rim,"Transparency",F and.4 or.7)
H(G.Key,"Text",y[E])
I(G.Key,"TextColor3",F and aO()or aa.TextSecondary)
H(G.Label,"Position",c(B+10,0))
H(G.Label,"Size",d(1,-B-62,1,0))
H(G.Label,"Text",E.Text)
I(G.Label,"TextColor3",F and aa.TextPrimary or aa.TextSecondary)
H(G.Mode,"Text",if F then"On"elseif E.Mode=="Toggle"then"Off"else E.Mode)
I(G.Mode,"TextColor3",F and bq()or aa.TextMuted)end end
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
local x=aM()
local y=1
local z=b("Frame",{Name="Keybinds",BackgroundTransparency=1,Position=d(0,0,.4,0),Size=c(p.Width,p.Head),Visible=false,ZIndex=150},w)
local A=b("UIScale",{},z)
local B=b("TextButton",{Name="Body",BackgroundColor3=as(1,1,1)},z)
an(B,p.Radius)
f(b("UIGradient",{Rotation=90},B),{Color=b1})
f(b("UIStroke",{ApplyStrokeMode=aS.Border},B),{Color="Rim",Transparency=br})
bA(B,p.Radius,.8,2)
local C=bB(B,21,"ShadowTransparency",0)
C.Parent=z
local D={bR(z,2),bR(z,2)}
local E=aG(z,"keyboard",nil,17,3)
if E then
E.Position=c(p.Pad+8,20)
f(E,{ImageColor3="TextMuted"})end
f(at(z,{Text="Keybinds",TextSize=14,Position=c(E and 39 or p.Pad,10),Size=d(1,-110,0,20),ZIndex=3}),{TextColor3="TextPrimary"})
local F=f(at(z,{FontFace=ay,TextSize=12,Text="",TextXAlignment=aq.Right,AnchorPoint=ad(1,0),Position=d(1,-p.Pad,0,10),Size=c(60,20),ZIndex=3}),{TextColor3="TextMuted"})
local G=b("ScrollingFrame",{Name="Rows",BackgroundTransparency=1,Active=false,ScrollingEnabled=false,ScrollingDirection=aX.Y,ScrollBarThickness=0,CanvasSize=d(),Position=c(p.Pad-2,p.Head),Size=d(1,-p.Pad*2+4,1,-p.Head-p.Foot),ZIndex=3},z)
local H,I=Vector2.zero,ad(p.Width,p.Head)
local J={x=0,y=0,vx=0,vy=0,toX=0,toY=0,Whole=true,join=p.Join,side=a_}
local K={0,0,0,0}
local L
local function M()
H=w.AbsoluteSize
local N=J.side
J.toX,J.toY=af(J.toX,0,ae(0,H.X-I.X)),af(J.toY,0,ae(0,H.Y-I.Y))
local O=(p.Join+4)*y
if N==a_ or N==bb then
J.toX=N==a_ and 0 or H.X-I.X
J.toY=af(J.toY,O,ae(O,H.Y-I.Y-O))elseif N then
J.toY=N==bk and 0 or H.Y-I.Y
J.toX=af(J.toX,O,ae(O,H.X-I.X-O))end end
function J:Step(N)
local O=ak(self.toX-self.x)+ak(self.toY-self.y)>.3 or ak(self.vx)+ak(self.vy)>6
local P=self.held and ax.Grip or ax.Glide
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
local W=P==a_ and N+V or 0
local X=P==bk and O+V or 0
local Y=P==bb and R-T+V or 0
local Z=P==bD and S-U+V or 0
x(B,"Position",c(-W,-X))
x(B,"Size",d(1,W+Y,1,X+Z))
x(C,"Position",d(.5,(Y-W)/2,.5,(Z-X)/2))
x(C,"Size",d(1,W+Y+42,1,X+Z+42))
local _=ah(self.join+.5)
if P then
for a1,bl in ab(D)do
bl.Place(x,P,a1==2,_,P==a_ and-N-Q or 0,P==bk and-O-Q or 0,P==bb and R+Q or T,P==bD and S+Q or U,U)end else
for a1,bl in ab(D)do
x(bl.Clip,"Visible",false)end end end
local function N()
M()
local O,P=w.AbsolutePosition,bi()
local Q=O.Y+bw:GetGuiInset().Y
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
if J.side==bb then
J.toX-=U.X-T.X elseif J.side==bD then
J.toY-=U.Y-T.Y end
N()end}
local function O(P,Q,R)
local S={Q,H.X-P-I.X,H.Y-Q-I.Y,P}
local T=a_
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
x=aM()
N()end)
w:GetPropertyChangedSignal"AbsoluteSize":Connect(function()
if not z.Visible then
return end
local P=H
if J.side==a_ or J.side==bb then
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
if not T and ad(V.X,V.Y).Magnitude<g.TapSlop then
return end
T,J.held=true,true
local W,X,Y=J.side,J.toX,J.toY
local Z=O(R+V.X,S+V.Y,J.side and 44 or 22)
if Z~=J.side then
if Z==nil or J.side==nil then
au(Z and"Drop"or"Lift")end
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
J.vx,J.vy=V~=a_ and V~=bb and U.X or 0,V~=bk and V~=bD and U.Y or 0
local W=1/math.sqrt(ax.Glide)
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
bt.KeyPicker=function(w,x,y,z)
z=z or{}
local A,B=w.W,w.Host
local C,D=x.Type=="Toggle",x.Type:find"Button"~=nil
local E=D or z.Mode=="Press"
local F=z.Default
if al(F)=="EnumItem"then
F=F.Name end
local G=w:Control({Type="KeyPicker",Value=F or"None",Mode=E and"Press"or z.Mode or"Toggle",Modes=E and{"Press"}or z.Modes or{"Always","Toggle","Hold"},Text=z.Text or x.Text or ar(y),NoUI=z.NoUI==true,MenuVisible=not z.NoUI,SyncToggleState=z.SyncToggleState==true and not E,Blacklisted=z.Blacklisted or{},BlacklistedModifiers=z.BlacklistedModifiers or{},Whitelisted=z.Whitelisted or{},WhitelistedModifiers=z.WhitelistedModifiers or{},ChangedCallback=z.ChangedCallback,Clicked=z.Clicked,Toggled=z.SyncToggleState==true and C and x.Value},y,z,e.Options,x)
local H,I
local J,K
local L,M=false,false
local N={}
local O=aM()
local function P()
return L and o(N,"...")or o(G.Modifiers,b8(G.Value))end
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
local T=not L and G.Value~="None"and G.Mode~="Toggle"and G.Mode~="Press"and" "..ar(G.Mode):lower()or""
O(H,"Text",(S:gsub("[<>&]",{["<"]="&lt;",[">"]="&gt;",["&"]="&amp;"}))..(T~=""and'<font transparency="0.4">'..T.."</font>"or""))
O(H,"Size",c(ae(32,aD(S..T,11,av.GothamBold)+16),24))
I.Color,I.Transparency=L and aa.Accent or aa.Rim,L and.05 or.55
if J then
K()end end
local function S()
if not H or not B:Seen()then
return end
ac(H,h.Press,{BackgroundTransparency=.5})
aw(.1,function()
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
local a1=b("Frame",{Name="KeyCard",Size=c(Z,0),ClipsDescendants=true})
bs(a1,12,30)
local function bl(bv,bK,cl,cC)
return f(at(a1,{FontFace=not cC and ay or nil,TextSize=bK,TextXAlignment=cC or aq.Center,Position=c(12,bv),Size=d(1,-24,0,16),ZIndex=3}),{TextColor3=cl})end
local function bv(bK,cl,cC,cD,cL)
local cM=b(cl,{Name=bK,Position=c(12,cC),Size=d(1,-24,0,cD),ZIndex=2},a1)
return cM,a7(cM,cL)end
bl(11,13,"TextPrimary",aq.Left).Text=G.Text
local bK,cl=bv("Well","TextButton",40,56,10)
bK.Text,bK.AutoButtonColor="",false
local cC=a.Grain(bK,3,198,45,328,a.ENDS,{ImageColor3="Accent"})
if cC then
cC.AnchorPoint,cC.Position=ad(.5,.5),ag(.5,.5)end
local cD=f(at(bK,{Name="Key",TextSize=16,TextXAlignment=aq.Center,AnchorPoint=ad(.5,.5),Position=ag(.5,.5),ZIndex=4}),{BackgroundColor3="Accent"})
an(cD,9)
bK.MouseButton1Click:Connect(function()
if J then
T(not L)end end)
local cL=bl(102,11,"TextMuted")
local cM,cN=nil,{}
if Y then
local cO=bv("Modes","Frame",130,32,9)
cM=bc(cO,7,3,false,true)
cM.AnchorPoint,cM.Size=Vector2.zero,d(1/#X,-6,1,-6)
for cP,cQ in ab(X)do
local cR=f(b("TextButton",{Text=ar(cQ),BackgroundTransparency=1,TextSize=12,TextTruncate=aJ.AtEnd,Position=ag((cP-1)/#X,0),Size=ag(1/#X,1),ZIndex=4},cO),ba.Bold)
a9(cR)
cN[cQ]=cR
cR.MouseButton1Click:Connect(function()
G._mode(cQ)end)end end
local cO=bl(Y and 168 or 122,11,"TextMuted")
J=a1
function K()
local cP=L and#N==0 and"Press a key"or P()
O(cD,"Text",cP)
cD.TextColor3=L and aa.TextPrimary or aO()
cD.BackgroundTransparency=L and 1 or 0
O(cD,"Size",c(af(aD(cP,16,av.GothamBold)+22,38,Z-40),36))
cl.Color,cl.Transparency=L and aa.Accent or bQ(),L and.1 or.78
if cC then
cC.ImageTransparency=L and a.Faint(.1)or.75 end
cL.Text=if not L then(e.IsMobile and"Tap"or"Click").." the key to change it"elseif e.IsMobile then"Needs a keyboard"else"Esc cancels, Backspace clears it"
local cQ=table.find(X,G.Mode)
if cM then
local cR=d(((cQ or 1)-1)/#X,3,0,3)
if cM.Visible and cM.Parent.AbsoluteSize.Y>0 and cQ then
ac(cM,h.Move,{Position=cR})else
cM.Position=cR end
cM.Visible=cQ~=nil end
for cR,cS in pairs(cN)do
cS.TextColor3=cR==G.Mode and aa.TextPrimary or aa.TextMuted end
cO.Text=U[G.Mode]or cM and""or ar(G.Mode)end
T(W)
A:PlacePopup(a1,H,8,_,true)
local cP=h.Pour(A,a1,H,Z,_)
A:OpenPopup(cP.Shell,function()
J=nil
T(false)
cP.Close()end)end
local function W()
H=f(b("TextButton",{Name="Keycap",RichText=true,BackgroundTransparency=.84,TextSize=11,Visible=not(e.IsMobile and(C or D)),LayoutOrder=500,ZIndex=4},x:_strip()),{BackgroundColor3="LensTint",TextColor3="TextPrimary",FontFace=ba.Bold.FontFace})
a9(H)
an(H,7)
I=f(b("UIStroke",{ApplyStrokeMode=aS.Border,Transparency=.55},H),{Color="Rim"})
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
ck(function()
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
local _,a1,bl=Z,nil,nil
if al(Z)=="table"then
_,a1,bl=Z[1],Z[2],Z[3]end
if al(_)=="EnumItem"then
_=_.Name end
G.Value=ar(_ or"None")
Q(bl or G.Modifiers)
G._mode(a1)
G:RunChanged()end
function G:RunChanged()
local Z={}
for _,a1 in ab(G.Modifiers)do
Z[_]=Enum.KeyCode[m[a1]]end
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
local function Z(_,a1,bl)
return(#a1==0 or table.find(a1,_)~=nil)and not table.find(bl,_)end
local function _(a1)
local bl=N
T(false)
G:SetValue{a1,G.Mode,bl}end
function G._began(a1,bl)
if L then
if a1=="MB1"then
local bv,bK,cl=bl.Position,J.AbsolutePosition,J.AbsoluteSize
if bv.X<bK.X or bv.Y<bK.Y or bv.X>bK.X+cl.X or bv.Y>bK.Y+cl.Y then
A:ClosePopup()end elseif a1=="Escape"then
A:ClosePopup()elseif a1=="Backspace"then
N={}
_"None"else
local bv=n(a1)
if bv and not table.find(N,bv)and Z(bv,G.WhitelistedModifiers,G.BlacklistedModifiers)then
aj(N,bv)
R()elseif not bv and Z(a1,G.Whitelisted,G.Blacklisted)then
_(a1)end end
return end
if A.Listening or aN:GetFocusedTextBox()or not G._held()or G.SyncToggleState and C and x.Disabled then
return end
if G.Mode=="Toggle"then
Y(not G:GetState())elseif G.Mode=="Hold"then
M=true
Y(true)elseif G.Mode=="Press"then
Y(true)end end
function G._ended(a1)
local bl=a1 and n(a1)
if L and bl and bl==N[#N]then
table.remove(N)
if Z(a1,G.Whitelisted,G.Blacklisted)then
return _(a1)end
R()elseif L and not a1 then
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
e:GiveSignal(aN.InputBegan:Connect(function(a1)
local bl=l(a1)
if not bl then
return end
for bv,bK in ab(table.clone(i))do
if bK.Value==bl or bK._listening()then
task.spawn(bK._began,bl,a1)end end end))
e:GiveSignal(aN.InputEnded:Connect(function(a1)
local bl=l(a1)
if not bl then
return end
for bv,bK in ab(table.clone(i))do
if bK.Value==bl or bK._listening()or table.find(bK.Modifiers,n(bl)or"")then
task.spawn(bK._ended,bl)end end end))
e:GiveSignal(aN.WindowFocusReleased:Connect(function()
for a1,bl in ab(table.clone(i))do
task.spawn(bl._ended)end end))end
function G._shut()
if J then
A:ClosePopup()end end
function G._gone()
G._ended()
aH(i,G)
e:UpdateKeybindFrame()end
w:Mount(W,G)
if G.SyncToggleState then
x._synced=true end
aj(i,G)
e:UpdateKeybindFrame()
return G end end
local cl
do
local i=232
local j=i-24
local k=143
local l=16
local m=13
function cl()
local n={}
for o=0,6 do
aj(n,bf(o/6,Color3.fromHSV(o/6,1,1)))end
return aR(n)end
local function n(o)
local p=bS(o,14,4,6)
p.Size,p.Position=c(8,14),ag(0,.5)
return p end
local function o(p,q,r,s,t)
local u=b("UIScale",{Scale=1},q)
b9(p,function(v,w)
ac(u,h.Enter,{Scale=1.2})
return r()end,s,function()
ac(u,h.Leave,{Scale=1})end,t)end
bt.ColorPicker=function(p,q,r,s)
s=s or{}
local t=p.W
local u=p:Control({Type="ColorPicker",Value=s.Default or as(1,1,1),Transparency=s.Transparency or 0,Title=s.Title or q.Text or ar(r)},r,s,e.Options,q)
local v=s.Transparency~=nil
function u:SetHSVFromRGB(w)
self.Hue,self.Sat,self.Vib=w:ToHSV()end
u:SetHSVFromRGB(u.Value)
local w,x,y
p:Mount(function()
w=b("TextButton",{Name="ColorOrb",BackgroundTransparency=1,Size=c(22,22),LayoutOrder=600,ZIndex=4},q:_strip())
x=b("Frame",{AnchorPoint=ad(.5,.5),Position=ag(.5,.5),Size=c(20,20),BackgroundColor3=u.Value,ZIndex=4},w)
an(x,6)
f(b("UIStroke",{Thickness=1.5,Transparency=.35},x),{Color="Rim"})
b("UIGradient",{Rotation=90,Color=aR(as(1,1,1),Color3.fromRGB(214,214,222))},x)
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
z.AlphaGradient.Color=aR(u.Value)end
if not z.Hex:IsFocused()then
z.Hex.Text="#"..u.Value:ToHex():upper()end end
function u:Display()
u.Value=Color3.fromHSV(u.Hue,u.Sat,u.Vib)
A()end
function u:Update()
u:Display()
bu(u)end
function y()
p.Host:Build()
if not(w and w.Parent)then
return end
t:ClosePopup()
local B=12+18+8+k+12+l+(v and l+8 or 0)+12+30+12
local C=b("Frame",{Name="ColorPanel",Size=c(i,0),ClipsDescendants=true},nil)
bs(C,12,30)
t:PlacePopup(C,w,8,B)
f(at(C,{Text=u.Title,TextSize=13,Position=c(12,10),Size=d(1,-42,0,18),ZIndex=2}),{TextColor3="TextPrimary"})
cK(C,t)
local D=38
local E=b("Frame",{Position=c(12,D),Size=c(j,k),ZIndex=2},C)
an(E,8)
local F=b("Frame",{Size=ag(1,1),BackgroundColor3=as(1,1,1),ZIndex=3},E)
an(F,8)
b("UIGradient",{Transparency=NumberSequence.new(0,1)},F)
local G=b("Frame",{Size=ag(1,1),BackgroundColor3=as(0,0,0),ZIndex=4},E)
an(G,8)
b("UIGradient",{Rotation=90,Transparency=NumberSequence.new(1,0)},G)
a.Cells(E,16,11,5,8)
local H=bS(E,m*2,9,6)
an(b("Frame",{Name="Color",Position=c(3,3),Size=d(1,-6,1,-6),ZIndex=6},H),6)
D+=k+12
local I=b("Frame",{Position=c(12,D),Size=c(j,l),BackgroundColor3=as(1,1,1),ZIndex=2},C)
an(I,7)
b("UIGradient",{Color=cl()},I)
a.Cells(I,26,2,3,7)
local J=n(I)
D+=l+8
local K,L
if v then
local M=b("Frame",{Position=c(12,D),Size=c(j,l),ZIndex=2},C)
a7(M,7)
local N=b("Frame",{Size=ag(1,1),BackgroundColor3=as(1,1,1),ZIndex=3},M)
an(N,7)
L=b("UIGradient",{Color=aR(u.Value),Transparency=NumberSequence.new(0,1)},N)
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
f(b("UIStroke",{Transparency=.4},M),{Color="Rim"})
local N=b("Frame",{Position=c(50,D),Size=c(j-38,30),ZIndex=2},C)
a7(N,8)
local O=f(b("TextBox",{BackgroundTransparency=1,Position=c(10,0),Size=d(1,-20,1,0),FontFace=bX,TextSize=13,TextXAlignment=aq.Left,ClearTextOnFocus=false,ZIndex=3},N),{TextColor3="TextPrimary"})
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
local a1,bK,bl,bv
do
local i=a4*bd+26
local j=4
local k=1.2
local l={success={"check","Accent","Success"},warning={"triangle-alert","Warning","Warning"},error={"circle-x","Danger","Error"},info={"info","Accent"}}
bl,bv={},{}
local function m()
if a1 and a1.Parent then
return a1 end
local n=e.ScreenGui
if not n then
if bK and bK.Parent then
n=bK else
n=b("ScreenGui",{Name="FishyUINotifications",ResetOnSpawn=false,IgnoreGuiInset=true,DisplayOrder=1001},nil)
bO(n)
bK=n end end
a1=b("Frame",{Name="Notifications",BackgroundTransparency=1,ZIndex=300},n)
b("UIListLayout",{Padding=ao(0,8),SortOrder=Enum.SortOrder.LayoutOrder},a1)
b("UIScale",{},a1)
return a1 end
local function n()
local o=e.IsMobile and e.Window and e.Window._W
if not(o and o.Shape=="side"and o.Holder.Visible and not o.Customizing)then
return nil end
local p,q=o.Holder.AbsolutePosition.X+o.Holder.AbsoluteSize.X,o.Holder.AbsolutePosition.Y-e.ScreenGui.AbsolutePosition.Y
return p>i*a.ScaleFor(i+32,200)+120 and p<e.ScreenGui.AbsolutePosition.X+a3().X+40 and q<a3().Y/2 and o or nil end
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
q.Position=c(t.X+s.Holder.AbsoluteSize.X-g.HeaderReserve*s.Scale.Scale-4,t.Y+5*r)
q.UIListLayout.VerticalAlignment=Enum.VerticalAlignment.Top
return.5,true end
local t=ar(e.NotifySide):lower()
local u=if e.IsMobile then.5 elseif t:find"left"then 0 else 1
local v=not e.IsMobile and not t:find"top"
local w=e.Window and e.Window._W
local x=r*if v and w and w.PillBeside(u==0 and a_ or bb,330)then 60 else 16
q.AnchorPoint=ad(u,v and 1 or 0)
q.Size=d(0,i,1/r,v and-32 or-(bw:GetGuiInset().Y/r+20))
q.Position=d(u,x*(1-2*u),v and 1 or 0,v and-16*r or bw:GetGuiInset().Y+4*r)
q.UIListLayout.VerticalAlignment=v and Enum.VerticalAlignment.Bottom or Enum.VerticalAlignment.Top
return u end
local function q()
local r
for s,t in ab(bl)do
if not t._steps then
r=r or t
if t._lifetime<=60 then
r=t
break end end end
if r and r._hurry then
r._hurry()end end
local function r()
while bv[1]do
local s=0
for t,u in ab(bl)do
if not u._steps then
s+=1 end end
if s>0 and#bl>=o()then
return q()end
table.remove(bv,1)()end end
local s=0
local function t(u,v)
local w=u
local x=m()
local y,z=p(x)
local A=y==.5 and c(0,-160)or c((y*2-1)*(i+40),0)
local B=l[ar(u.Type):lower()]
local C=if B and B[2]~="Accent"then aa[B[2]]else bq()
if u.IconColor then
C=e.Scheme[u.IconColor]or u.IconColor end
s+=1
local D=b("Frame",{Name="Toast",BackgroundTransparency=1,Size=d(1,0,0,0),LayoutOrder=s},x)
local E=b("TextButton",{Size=d(1,0,0,0),AutomaticSize=aB.Y,Position=A,BackgroundColor3=as(1,1,1),ZIndex=2},D)
an(E,14)
b("UIGradient",{Rotation=90,Color=b1()},E)
b("UIStroke",{ApplyStrokeMode=aS.Border,Color=aa.Rim,Transparency=br()},E)
bA(E,14,.8,3)
local F=aG(E,u.BigIcon or u.Icon,nil,19,5)or aG(E,B and B[1],not B and ar((u.Title or"")~=""and u.Title or u.Description)or nil,19,5)or aG(E,"bell",nil,19,5)
if F then
local G=b("Frame",{Name="Plate",Position=c(13,z and 6 or 13),Size=c(z and 28 or 36,z and 28 or 36),BackgroundColor3=C,BackgroundTransparency=.82,ZIndex=4},E)
an(G,z and 8 or 10)
F.Position,F.ImageColor3,F.Parent=ag(.5,.5),C,G end
local G=b("Frame",{Name="Body",BackgroundTransparency=1,Size=d(1,0,0,z and 44 or 67),AutomaticSize=aB.Y,ZIndex=3},E)
b("UIPadding",{PaddingLeft=ao(0,if not F then 13 elseif z then 50 else 59),PaddingRight=ao(0,13),PaddingTop=ao(0,z and 6 or 15),PaddingBottom=ao(0,z and 10 or 20)},G)
b("UIListLayout",{Padding=ao(0,1),SortOrder=Enum.SortOrder.LayoutOrder,VerticalAlignment=Enum.VerticalAlignment.Center},G)
local H,I
local function J()
local K,L=(u.Title or"")~="",(u.Description or"")~=""
if K then
H=H or at(G,{TextSize=z and 13 or 14,Size=d(1,0,0,z and 15 or 18),TextColor3=u.TitleColor or aa.TextPrimary,LayoutOrder=1,ZIndex=3})
H.Text=ar(u.Title)end
if L then
I=I or at(G,{FontFace=ay,TextSize=z and 12 or 13,RichText=true,TextColor3=u.DescriptionColor or aa.TextSecondary,TextWrapped=true,TextTruncate=aJ.None,TextYAlignment=Enum.TextYAlignment.Top,Size=d(1,0,0,0),AutomaticSize=aB.Y,LayoutOrder=2,ZIndex=3})
I.Text=ar(u.Description)end
if H then
H.Visible=K end
if I then
I.Visible=L end end
J()
local K,L=cA(E,C,4)
K.AnchorPoint,K.Position=ad(0,1),d(0,13,1,z and-4 or-9)
local M=false
local N,O=os.clock(),false
local P,Q,R=a4,af(v/a4,0,86400),nil
local S,T=tonumber(u.Steps),nil
local U=S or v==math.huge
if v<math.huge then
aj(bl,w)elseif not S then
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
L(ah(a4*W+.5))
if W==1 and v<math.huge and not w._done then
w._done=true
R=aw(ai(v,4),function()
w:Destroy"timer"end)end end end
function w._close()
M=true
local W=table.find(bl,w)
if W then
table.remove(bl,W)end
if R then
pcall(task.cancel,R)end
ac(E,h.Leave,{Position=A})
aw(h.Exit.Time,function()
ac(D,h.Move,{Size=d(1,0,0,0)})
aw(h.Move.Time,function()
D:Destroy()end)
r()end)end
task.defer(function()
if M then
return end
au(B and B[3]or"Notify")
V()
T=ac(E,h.Move,{Position=d()})
local function W()
if U or e.Unloaded then
return end
R=aw(Q,function()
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
if#bv>0 then
q()end end)
E.InputBegan:Connect(function(W)
if not aP(W)or M then
return end
local X,Y=W.Position,ad(math.sign(A.X.Offset),math.sign(A.Y.Offset))
local Z,_=0,false
aV(W,function(cC)
if M then
return end
local cD=(cC-X)/x.UIScale.Scale
_=_ or ad(cD.X,cD.Y).Magnitude>g.TapSlop
if not _ then
return end
Z=cD.X*Y.X+cD.Y*Y.Y
if Z<0 then
Z=Z/(1-Z/24)end
if T then
T:Cancel()end
E.Position=c(ah(Z*Y.X+.5),ah(Z*Y.Y+.5))end,function(cC,cD)
if M or cD and not _ then
return end
if not _ or not cD and(Z>90 or Z>8 and cC:Dot(Y)>500)then
return w:Destroy"user"end
T=ac(E,h.Move,{Position=d()})end)end)end
function e:Notify(u,v,w,x)
if al(u)~="table"then
u={Title="",Description=ar(u),Time=v,SoundId=w,Volume=x}end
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
aH(e.Signals,A)end
if y._close then
y._close()else
aH(bv,D)end
task.spawn(e.SafeCallback,e,u.Callback,E or"script",y)end
if z then
A=self:GiveSignal(z.Destroying:Connect(function()
y:Destroy"timer"end))end
if u.SoundId and self.SoundEnabled then
b("Sound",{SoundId=b_(u.SoundId),Volume=tonumber(u.Volume)or 3,PlayOnRemove=true},cg):Destroy()end
aj(bv,D)
r()
return y end
function e:SetNotifySide(u)
self.NotifySide=u
if a1 and a1.Parent then
p(a1)end end end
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
a7(m,9)
return b(l,{BackgroundTransparency=1,Position=c(6,6),Size=d(1,-12,1,-12),ZIndex=3},m),m end
function a.Setters(k,l,m)
for n,o in ab(l)do
k["Set"..o]=function(p,q)
k[o]=q
m(o)end end end
local k=as(1,1,1)
function aA:AddImage(l,m)
local n=aZ({Type="Image",Color=k,ScaleType=Enum.ScaleType.Fit,Transparency=0,BackgroundTransparency=0,Height=200},m)
local o,p,q
local function r()
if not o then
return end
o.Image,o.ScaleType,o.ImageTransparency=p or"",n.ScaleType,n.Transparency
o.ImageRectOffset,o.ImageRectSize=n.RectOffset,n.RectSize
f(o,{ImageColor3=function()
return q and n.Color==k and aa.TextPrimary or n.Color end})end
local function s(t,u,v)
local w=bI(t)or{}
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
f(u,{BackgroundTransparency=function()
return 1-(1-v())*(1-n.BackgroundTransparency)end})
n.ImageLabel=o
r()end)end
local l={"Video","Looped","Volume","Playing"}
function aA:AddVideo(m,n)
local o=aZ({Type="Video",Video="",Looped=false,Volume=1,Playing=false,Height=200},n)
local p
local function q(r)
if p then
p[r]=r=="Video"and b_(o.Video)or o[r]end end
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
function aA:AddUIPassthrough(m,n)
local o,p=aZ({Type="UIPassthrough",Height=24},n),b("Folder",{})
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
function aA:AddViewport(n,o)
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
if p.Interactive and aN:GetLastInputType()~=aI.Touch then
v(true)end end)
q.MouseLeave:Connect(function()
v(false)end)
q.InputBegan:Connect(function(y)
if not p.Interactive or not aP(y)and y.UserInputType~=aI.MouseButton2 then
return end
local z,A=y.Position,y.UserInputType==aI.Touch
if A then
v(true)end
aV(y,function(B)
if not x then
u((z.X-B.X)*.01,(z.Y-B.Y)*.01)end
z=B end,function()
if A then
v(false)end end)end)
q.InputChanged:Connect(function(y)
if p.Interactive and y.UserInputType==aI.MouseWheel then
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
local G=b("Frame",{Name="ColorField",Position=c(x,y),Size=c(z,ah(F*A+.5)),BackgroundColor3=m,ZIndex=B},w)
b("UIGradient",{Color=cl()},G)
local function H(I,J,K,L,M,N,O)
local P=b("Frame",{Name=I,BackgroundColor3=J,Position=K,Size=L,ZIndex=M},G)
b("UIGradient",{Rotation=90,Transparency=N,Color=O},P)
return P end
H("Tint",m,d(),ag(1,.5),B+1,NumberSequence.new(1-o,1),a.PLAIN)
H("Shade",n,ag(0,.5),ag(1,.5),B+1,NumberSequence.new(1,1-p),a.PLAIN)
H("Greys",m,ag(q,0),ag(1-q,1),B+2,NumberSequence.new(0),aR(m,n))
a.Cells(G,l,A,B+3)
G.Active=true
b9(G,function(I,J)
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
local G=a5().Keypoints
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
return f(b("UIStroke",{Transparency=.72,ApplyStrokeMode=aS.Border},H),{Color="Glyph"})end
function a.RingColor(H)
return a.Luminance(H)>.8 and Color3.fromRGB(52,52,60)or m end
local function H(I,J,K,L,M)
local N=aG(I,J,nil,K,L)
if N then
N.ScaleType=Enum.ScaleType.Stretch end
return N and f(N,{ImageColor3=M})end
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
local cC={}
local cD,cL
local cM
local function cN(cO)
a.Wear()
bh(true,false,cO)
if U then
U()end end
local cO
local function cP()
if W then
return end
W=bm.Heartbeat:Connect(function()
W:Disconnect()
W=nil
if _ then
return end
cO=cO or a.OutOfSight(M)
cN(cO())end)end
local function cQ(cR)
if cR and cR==Y and X then
return end
Y=cR
aj(S,a.Copy(a.Current))
if#S>40 then
table.remove(S,1)end end
local function cR()
if W then
W:Disconnect()
W=nil end
if b2()then
ap.Apply()end
cO=nil
cN()
local cS=S[#S]
if cS and a.Encode(cS)==a.Encode(a.Current)then
table.remove(S)
Y=nil
return end
a.Current.mine,a.Current.name=true,nil
e.Theme=a.DEFAULT_NAME
bz()
e:UpdateKeybindFrame()
X={}
local cT=X
aw(.5,function()
if X~=cT then
return end
X=nil
a.Save()end)end
local function cS(cT)
Y=nil
e:_showLook(cT,.3)
if U then
U(true)end
a.Save()end
local cT=b("Frame",{Name="Customize",AnchorPoint=ad(.5,.5),BackgroundTransparency=1,ZIndex=1},J)
local cU=b("UIScale",{Scale=1},cT)
bB(cT,22,"ShadowTransparency",0)
local cV=b("Frame",{Name="Body",Size=ag(1,1),Active=true,ClipsDescendants=true,ZIndex=1},cT)
local cW=ca(cV,e.CornerRadius,50,true)
local cX=b("Frame",{Name="Sheen",Size=d(1,0,.55,0),BackgroundColor3=m,ZIndex=2},cV)
local cY=an(cX,e.CornerRadius)
f(b("UIGradient",{Rotation=90},cX),{Transparency=cn})
local cZ=setmetatable({Scale=cU,Holder=cT,PinControl=false,Found=false},{__index=I})
function cZ:ShowTooltip()end
function cZ:HideTooltip()end
local function c_(c0,c1,c2,c3,c4,c5,c6,c7)
c7=c7 or{}
return f(at(c0,{Text=c1,TextSize=c2,FontFace=c7.Bold and bn or ay,TextXAlignment=c7.Align or aq.Left,Position=c(c3,c4),Size=c(c5,c7.Height or 18),ZIndex=c7.Z or 8},true),{TextColor3=c6})end
local function c0(c1,c2,c3,c4,c5,c6,c7,c8,c9)
c9=c9 or{}
local da=c9.Medium and"Medium"or"Bold"
local db=f(b("TextButton",{Name="Link",Text=c2,TextSize=c3,BackgroundTransparency=1,TextXAlignment=c9.Align or aq.Left,TextTransparency=.08,Position=c(c4,c5),Size=c(c6,c9.Height or 28),ZIndex=9},c1),{TextColor3=c7,FontFace=function()
return aC[da]end})
db.MouseEnter:Connect(function()
ac(db,h.Hover,{TextTransparency=0})end)
db.MouseLeave:Connect(function()
ac(db,h.Leave,{TextTransparency=.08})end)
db.MouseButton1Click:Connect(function()
au"Press"
c8()end)
return db end
local function c1(c2,c3,c4,c5,c6,c7,c8)
local c9=f(b("TextButton",{Name=c3,Position=c(c4,c5),Size=c(c6,c7),ZIndex=8},c2),{BackgroundColor3=function()
return a.Button.Color{}end,BackgroundTransparency=function()
return a.Button.Clear{}end})
ap.Corner(c9,10,"ButtonCorner",9)
f(b("UIGradient",{},c9),a6("Buttons",90))
local da=f(ap.Border(c9,a.Button.Rim{}),{Color="Rim"})
c9.MouseEnter:Connect(function()
ac(c9,h.Hover,{BackgroundTransparency=a.Button.Clear{}-.08})
ac(da,h.Hover,{Transparency=.5})
au"Hover"end)
c9.MouseLeave:Connect(function()
ac(c9,h.Leave,{BackgroundTransparency=a.Button.Clear{}})
ac(da,h.Leave,{Transparency=a.Button.Rim{}})end)
c9.MouseButton1Click:Connect(function()
au"Press"
c8()end)
return c9 end
local function c2(c3,c4,c5)
local c6=b("Frame",{Name="Card",Position=c(k,c4),Size=c(cM.width-k*2,c5),ZIndex=3},c3)
bE(c6,g.CardRadius)
return c6 end
local function c3(c4,c5,c6,c7)
c6,c7=c6 or 14,c7 or 12
local c8=f(b("Frame",{Name="Mark",AnchorPoint=ad(0,.5),Position=c(c6,c7+11),Size=c(4,13),ZIndex=8},c4),{BackgroundColor3="Accent"})
an(c8,2)
return c_(c4,c5,15,c6+12,c7,150,"TextPrimary",{Bold=true,Height=22})end
local c4=b("Frame",{Name="Head",BackgroundTransparency=1,Size=d(1,0,0,0),ZIndex=5},cV)
local c5=b("Frame",{Name="Foot",BackgroundTransparency=1,AnchorPoint=ad(0,1),Position=ag(0,1),Size=d(1,0,0,56),ZIndex=5},cV)
local c6=b("TextButton",{Name="PaintCover",BackgroundTransparency=1,Size=ag(1,1),Visible=false,ZIndex=4},I.Overlay)
local c7=b("Frame",{Name="PaintRing",BackgroundTransparency=1,Visible=false,ZIndex=6},I.Overlay)
local c8=an(c7,12)
local c9=f(b("UIStroke",{Thickness=2,Transparency=1},c7),{Color="TextPrimary"})
local da,db=false,0
local function dc()
da=false
db+=1
local dd=db
ac(c9,h.Exit,{Transparency=1})
aw(h.Exit.Time,function()
if dd==db then
c7.Visible=false end end)end
local function dd(de)
Z=de
if not de or V~=1 then
return dc()end
local df=de==K
local dg,dh,di=4,Vector2.zero,K.AbsoluteSize/L.Scale
if not df then
local dj,dk,dl,dm=A(de,I.Main)
if dl<=dj or dm<=dk then
return dc()end
dg=ai(dl-dj,dm-dk)>60*L.Scale and 2 or 5
dh,di=I:ToLocal(ad(dj,dk)),ad(dl-dj,dm-dk)/L.Scale end
local dj={Position=c(dh.X-dg,dh.Y-dg),Size=c(di.X+dg*2,di.Y+dg*2)}
local dk=de:FindFirstChildOfClass"UICorner"
c8.CornerRadius=ao(0,(df and e.CornerRadius or dk and dk.CornerRadius.Offset or 6)+dg)
if da then
return ac(c7,h.Move,dj)end
da=true
db+=1
c7.Position,c7.Size,c7.Visible=dj.Position,dj.Size,true
ac(c9,h.Hover,{Transparency=0})end
local function de(df)
if df=="Window"or df=="Edge"or df=="Shadow"or df=="Borders"then
return K end
local dg,dh
y(I.Main,function(di,dj)
if dj~=df or ai(di.AbsoluteSize.X,di.AbsoluteSize.Y)<3*L.Scale then
return end
local dk,dl,dm,dn=A(di,I.Main)
local dp=ae(0,dm-dk)*ae(0,dn-dl)
if dp>0 and(not dg or dp>dh)then
dg,dh=di,dp end end)
return dg end
local df={}
local function dg(dh,di,dj,dk,dl,dm,dn,dp)
local dq=b("Frame",{Name="Segments",Position=c(di,dj),Size=c(dk,dl),ZIndex=4},dh)
a7(dq,8)
local dr=(dk-6)/#dm
local ds=b("Frame",{Name="Choice",BackgroundTransparency=1,Position=c(3,3),Size=c(dr,dl-6),ZIndex=5},dq)
bc(ds,6,5,false,true)
local dt,du={},1
for dv,dw in ab(dm)do
local dx=b("TextButton",{Name="Segment",BackgroundTransparency=1,Position=c(3+(dv-1)*dr,0),Size=d(0,dr,1,0),ZIndex=8},dq)
dt[dv]=c_(dx,dw,12,0,0,dr,function()
return du==dv and aa.TextPrimary or aa.TextMuted end,{Align=aq.Center,Height=dl})
if dn then
f(dt[dv],{FontFace=function()
return dn(dv)end})end
dx.MouseButton1Click:Connect(function()
au"Tab"
dp(dv)end)end
return dq,function(dv,dw)
ds.Visible=dv~=nil
du=dv
for dx,dy in ab(dt)do
dy.TextColor3=du==dx and aa.TextPrimary or aa.TextMuted end
if not dv then
return end
local dx={Position=c(3+(dv-1)*dr,3)}
if dw then
ds.Position=dx.Position else
ac(ds,h.Move,dx)end end end
df[1]=function(dh,di)
local dj=cM.width-k*2
local dk=dj-28
local dl=di<330
local dm=dl and 34 or 42
local dn=dm+(dl and 30 or 38)
local dp=dk/l
local dq,dr,ds=dl and 42 or 46,dl and 8 or 12,dl and 28 or 36
local dt=dq+dr+ds+(dl and 28 or 36)
local du=af(ah((di-dn-8-dt)/dp),4,14)
local dv=c2(dh,0,ah(dt+du*dp+.5))
dv.Active=true
local dw=c3(dv,"")
local dx={}
local dy=1
local dz=a.PartNamed[O]
local dA=aM()
local function dB()
local dC=a.Current.paint[dz.Key]
return dC and dC.stops or C(dz.Key),dC end
local function dC()
local dD,dE=dB()
if not dE then
dE={stops=dD,angle=B(dz.Key)}
a.Current.paint[dz.Key]=dE end
dy=ai(dy,#dE.stops)
return dE.stops,dE end
local function dD(dE)
local dF=#dB()
if dE==(dF>1)then
return end
cQ()
local dG,dH=dC()
if dE then
local dI=dH.stops[1].color
local dJ,dK,dL=dI:ToHSV()
dH.stops=dx[dz.Key]or{{color=dI,position=0},{color=dK<.06 and dI:Lerp(dL>.5 and n or m,.4)or Color3.fromHSV((dJ+.11)%1,dK,dL),position=1}}
dH.stops[1].color=dI else
dx[dz.Key]=dH.stops
dH.stops={{color=dH.stops[dy].color,position=0}}end
dy=1
cR()end
local dE,dF=dg(dv,14+dk-142,9,142,28,{"Solid","Gradient"},nil,function(dE)
dD(dE==2)end)
local dG
local dH,dI={},{}
local dJ
local function dK(dL,dM,dN)
local dO=dC()
dO[dy].color=dL
dJ={dM,dN}
cP()end
dG=v(dv,14,dq,dk,du,4,function(dL,dM,dN)
cQ()
local dO=dG.AbsoluteSize
for dP,dQ in ab(dH)do
local dR,dS=(dQ.Position.X.Scale-dM)*dO.X,(dQ.Position.Y.Scale-dN)*dO.Y
if dP~=dy and dR*dR+dS*dS<(13*cU.Scale)^2 then
dy=dP
U()
return end end
au"Press"
dK(dL,dM,dN)end,dK,function()
dJ=nil
cR()end)
local dL=dq+ah(du*dp+.5)+dr
local dM=b("Frame",{Name="Ramp",Position=c(14,dL+(ds-26)/2),Size=c(dk-ds-14,26),BackgroundColor3=m,Active=true,ZIndex=4},dv)
an(dM,9)
local dN=b("UIGradient",{},dM)
a.Hairline(dM)
local dO=b("TextButton",{Name="Direction",Position=c(14+dk-ds,dL),Size=c(ds,ds),BackgroundColor3=m,ZIndex=4},dv)
an(dO,11)
local dP=b("UIGradient",{},dO)
a.Hairline(dO)
local dQ=b("Frame",{Name="Arrow",BackgroundTransparency=1,AnchorPoint=ad(.5,.5),Position=ag(.5,.5),Size=c(18,18),ZIndex=5},dO)
local dR={}
for dS,dT in ab{{9,9,16,0},{13.6,6.2,8,45},{13.6,11.8,8,-45}}do
dR[dS]=b("Frame",{AnchorPoint=ad(.5,.5),Position=d(dT[1]/18,0,dT[2]/18,0),Size=c(dT[3],2),Rotation=dT[4],ZIndex=6},dQ)end
dO.MouseButton1Click:Connect(function()
cQ()
local dS,dT=dC()
dT.angle=(ah(dT.angle/45+.5)*45+45)%360
au"Tick"
cR()end)
b9(dM,function(dS)
local dT=dB()
if#dT<2 then
return false end
local dU,dV=1,math.huge
for dW,dX in ab(dT)do
if ak(dX.position-dS)<dV then
dU,dV=dW,ak(dX.position-dS)end end
cQ()
dy=dU
U()
return dV*dM.AbsoluteSize.X<14 and dT[dU].position or nil end,function(dS)
local dT=dC()
local dU=dT[dy]
if ak(dU.position-dS)<.002 then
return end
dU.position=af(dS,0,1)
table.sort(dT,function(dV,dW)
return dV.position<dW.position end)
dy=table.find(dT,dU)
cP()end,cR)
local dS,dT,dU,dV,dW,dX
local dY=dL+ds+(dl and 1 or 4)
local dZ=dk<350
dS=f(b("TextBox",{Name="Hex",BackgroundTransparency=1,ClearTextOnFocus=false,Text="",TextSize=13,TextXAlignment=aq.Left,Position=c(14,dY),Size=c(74,26),ZIndex=9},dv),{TextColor3="TextPrimary",FontFace=function()
return aC.Bold end})
dS.FocusLost:Connect(function()
if _ or not dS.Parent or V~=1 then
return end
local d_=dS.Text:gsub("[#%s]","")
if#d_==3 then
d_=d_:gsub("%x","%0%0")end
if#d_==6 and not d_:find"%X"and d_:lower()~=dB()[dy].color:ToHex()then
cQ()
dC()[dy].color=Color3.fromHex(d_)
cR()end
U()end)
dT=c0(dv,"Add",13,dZ and 88 or 98,dY,34,G,function()
local d_=#dB()
if d_>=a.MAX_STOPS then
return end
if d_==1 then
return dD(true)end
cQ()
local d0=dC()
local d1,d2=.5,-1
for d3=1,#d0-1 do
local d4=d0[d3+1].position-d0[d3].position
if d4>d2 then
d1,d2=(d0[d3+1].position+d0[d3].position)/2,d4 end end
local d3={color=a.Sample(d0,d1),position=d1}
aj(d0,d3)
table.sort(d0,function(d4,d5)
return d4.position<d5.position end)
dy=table.find(d0,d3)
cR()end,{Height=26})
dU=c0(dv,"Flip",13,dZ and 122 or 140,dY,34,G,function()
cQ()
local d_=dC()
for d0,d1 in ab(d_)do
d1.position=1-d1.position end
table.sort(d_,function(d0,d1)
return d0.position<d1.position end)
dy=#d_-dy+1
cR()end,{Height=26})
dV=c0(dv,"Remove",13,dZ and 156 or 180,dY,56,G,function()
cQ()
table.remove(dC(),dy)
dy=1
cR()end,{Height=26})
dW=c0(dv,"Reset",13,dk-138,dY,44,"TextMuted",function()
cQ()
a.Current.paint[dz.Key],dx[dz.Key]=nil,nil
dy=1
cR()end,{Height=26,Align=aq.Right})
dX=c_(dv,"",12,dk-84,dY,98,"TextMuted",{Align=aq.Right,Height=26})
local d_=c2(dh,dv.Size.Y.Offset+8,dn)
local d0=dj-14-dm/2
local d1=d0//(d0//56)
local d2=14-(d1-dm)//2
local d3=b("ScrollingFrame",{Name="Parts",BackgroundTransparency=1,Size=ag(1,1),CanvasSize=c(#a.Parts*d1+d2*2,0),ScrollBarThickness=0,ScrollingDirection=aX.X,ZIndex=4},d_)
local d4=f(b("UIStroke",{Thickness=2.5,ApplyStrokeMode=aS.Border}),{Color="Accent"})
local d5,d6={},{}
local d7,d8
local function d9(ea,eb)
dz,O,dy=a.PartNamed[ea],ea,1
dd(eb or de(ea))
U()
local ec=(dz.Index-1)*d1
local ed,ee=d3.CanvasPosition.X,dj-80
if ec<ed or ec>ed+ee then
ac(d3,h.Move,{CanvasPosition=ad(ae(0,ec-ee/2),0)})end end
for ea,eb in ab(a.Parts)do
local ec=d2+(ea-1)*d1
local ed=b("TextButton",{Name=eb.Key,BackgroundTransparency=1,Position=c(ec,0),Size=d(0,d1,1,0),ZIndex=5},d3)
local ee=f(b("Frame",{Name="Dab",AnchorPoint=ad(.5,0),Position=d(.5,0,0,dl and 7 or 10),Size=c(dm,dm),ZIndex=6},ed),{BackgroundColor3=function()
if eb.Fill then
return m end
local ee=a.Painted[eb.Key]
return ee and ee.Color or C(eb.Key)[1].color end})
if eb.Fill then
f(b("UIGradient",{},ee),{Color=function()
local ef=a.Painted[eb.Key]
return ef and ef.Sequence or a.Sequence(C(eb.Key))end,Rotation=function()
local ef=a.Painted[eb.Key]
return ef and ef.Angle or 0 end})end
an(ee,dm*.3)
local ef=c_(ed,eb.Name,11,0,(dl and 9 or 13)+dm,d1,function()
return dz==eb and aa.TextPrimary or aa.TextMuted end,{Align=aq.Center,Height=16})
ed.MouseButton1Click:Connect(function()
au"Press"
d9(eb.Key)end)
d5[eb]={Dab=ee,Name=ef,Line=a.Hairline(ee)}end
U=function()
local ea,eb=dB()
dy=af(dy,1,#ea)
local ec=#ea>1
local ed=dz.Fill==true
dA(dw,"Text",dz.Name)
dA(dE,"Visible",ed)
if ed and d7~=ec then
dF(ec and 2 or 1,d7==nil)
d7=ec end
local ee=a.Sequence(ea)
dN.Color,dP.Color=ee,ee
local ef=eb and(eb.angle or 90)or B(dz.Key)
dA(dP,"Rotation",ef)
dA(dQ,"Rotation",ef)
dA(dO,"Visible",ec)
dA(dM,"Size",c(ec and dk-ds-14 or dk,26))
local eg=a.Luminance(a.Sample(ea,.5))>.45 and n or m
for eh,ei in ab(dR)do
dA(ei,"BackgroundColor3",eg)end
for eh=#dH,#ea+1,-1 do
dH[eh]:Destroy()
dI[eh]:Destroy()
dH[eh],dI[eh],d6[eh]=nil,nil,nil end
for eh,ei in ab(ea)do
if not dH[eh]then
dH[eh]=b("Frame",{Name="Knob",AnchorPoint=ad(.5,.5),ZIndex=9},dG)
an(dH[eh],9)
b("UIStroke",{Thickness=3},dH[eh])
dI[eh]=b("Frame",{Name="Stop",AnchorPoint=ad(.5,.5),Size=c(18,18),ZIndex=6},dM)
an(dI[eh],6)
d6[eh]=b("UIStroke",{},dI[eh])end
local ej=eh==dy
local ek,el=s(ei.color)
if ej and dJ then
ek,el=dJ[1],dJ[2]end
local em,en=dH[eh],dI[eh]
dA(em,"BackgroundColor3",ei.color)
dA(en,"BackgroundColor3",ei.color)
dA(d6[eh],"Color",a.RingColor(ei.color))
dA(em:FindFirstChildOfClass"UIStroke","Color",a.RingColor(ei.color))
dA(em,"Position",u(dG,ek,el))
dA(em,"Size",ej and c(30,30)or c(22,22))
dA(em,"ZIndex",ej and 10 or 9)
dA(en,"Position",d(ei.position,13*(1-2*ei.position),.5,0))
dA(en,"ZIndex",ej and 7 or 6)
dA(d6[eh],"Thickness",ej and 3 or 1.5)
dA(en,"Visible",ec)end
if not dS:IsFocused()then
dS.Text="#"..ea[dy].color:ToHex():upper()end
dA(dT,"Visible",ed and#ea<a.MAX_STOPS)
dA(dU,"Visible",ec)
dA(dV,"Visible",#ea>2)
dA(dW,"Visible",eb~=nil)
dA(dW,"Position",c(dk-(ec and not dZ and 138 or 30),dW.Position.Y.Offset))
dA(dX,"Text",D[ah(ef+.5)]or"")
dA(dX,"Visible",ec and not dZ)
if d8~=dz then
d8=dz
d4.Parent=d5[dz].Dab
for eh,ei in pairs(d5)do
ei.Line.Enabled=dz~=eh
ei.Name.TextColor3=dz==eh and aa.TextPrimary or aa.TextMuted end end end
local function ea(eb)
if z(I.MinimizeButton,eb)then
return e:Toggle(false)end
if z(I.CustomizeButton,eb)then
return I.Customizing.Close()end
for ec,ed in ab(M.Tabs)do
if ed~=M.ActiveTab and z(ed.Button,eb)and z(I.Sidebar,eb)then
ed:Show()
aw(h.Move.Time,function()
if not _ and V==1 then
dd(de(dz.Key))end end)
return end end
local ec,ed,ee
y(I.Main,function(ef,eg)
if eg=="Knobs"then
return end
local eh,ei,ej,ek=A(ef,I.Main)
if eb.X<eh or eb.Y<ei or eb.X>ej or eb.Y>ek then
return end
local el=ef.AbsoluteSize
local em=el.X*el.Y
if not ec or em<=ee then
ec,ed,ee=ef,eg,em end end)
au"Press"
d9(ed or"Window",ec or K)end
local eb=c6.InputBegan:Connect(function(eb)
if aP(eb)then
ea(eb.Position)end end)
aj(cC,eb)
c6.Visible=true
U()
task.defer(function()
if not _ and V==1 then
dd(de(dz.Key))end end)
return function()
eb:Disconnect()
c6.Visible=false end end
local function dh(di)
local dj=bJ(cZ)
dj.Scope,dj.Attach,dj.Schedule=bp,function()end,function()end
table.remove(bL)
local dk=be(cZ,dj)
dk.Frame=di
return dk end
local function di(dj,dk,dl)
local dm=b("Frame",{Name="Card",Position=c(k,0),Size=c(cM.width-k*2,0),AutomaticSize=aB.Y,ZIndex=3},dj)
bE(dm,g.CardRadius)
b("UIPadding",{PaddingTop=ao(0,12),PaddingBottom=ao(0,14),PaddingLeft=ao(0,14),PaddingRight=ao(0,14)},dm)
a0(dm,dl)
local dn=dh(dm)
local dp=b("Frame",{Name="Title",BackgroundTransparency=1,Size=d(1,0,0,22),LayoutOrder=dn:NextOrder()},dm)
c3(dp,dk,0,0)
return dn end
local function dj(dk,dl,dm,dn,dp)
local dq=af(ah((dm-28-22-#dn*46-(dp and 30 or 0))/(#dn+(dp and 1 or 0))),9,16)
local dr=di(dk,dl,dq)
local ds,dt={},false
for du,dv in ab(dn)do
local dw,dx=dv[1],a.Settings[dv[1]]
local dy=a.Setting(dw)or e.CornerRadius
ds[dw]=dr:AddSlider(nil,{Text=dv[2],Min=dx[1],Max=dx[2],Default=dy,Suffix=dv[3],Callback=function(dz)
if dt or a.Current.set[dw]==dz then
return end
cQ(dw)
a.Current.set[dw]=dz
if dv[4]then
if dw=="WindowCorner"then
M:SetCornerRadius(dz)end
ap.Apply()end
cR()end})end
local du=dp and dp(dr)
dr.Host:Build()
U=function(dv)
if not dv then
return end
dt=true
for dw,dx in pairs(ds)do
dx:SetValue(a.Setting(dw)or e.CornerRadius)end
dt=false
if du then
du()end end end
local function dk(dl,dm,dn)
local dp=false
local dq=dl:AddToggle(nil,{Text=dm,Default=not a.Current[dn],Callback=function(dq)
if dp then
return end
cQ()
a.Current[dn]=not dq or nil
cR()end})
return function()
dp=true
dq:SetValue(not a.Current[dn])
dp=false end end
df[2]=function(dl,dm)
dj(dl,"Glass",dm,{{"Clear","See-through","%"},{"Cards","Card strength","%"},{"Edge","Edge light","%"},{"Shine","Shine","%"},{"Shadow","Shadow","%"},{"Popups","See-through popups","%"}})end
df[3]=function(dl,dm)
dj(dl,"Shape",dm,{{"WindowCorner","Window corners"," px",true},{"CardCorner","Card corners"," px",true},{"ButtonCorner","Button corners"," px",true},{"SwitchCorner","Switch corners"," px",true},{"SliderHeight","Slider height"," px",true},{"Border","Border width"," px",true}},function(dn)
return dk(dn,"Moving pixels","still")end)end
local dl={"Titles","Text","Small"}
df[4]=function(dm,dn)
local dp=cM.width-k*2
local dq=dp-28
local dr=true
local ds,dt=4,6
local du=42
local dv=math.ceil(#a.Families/ds)
local dw=c2(dm,0,40+dv*(du+dt)+8)
c3(dw,"Font")
local dx,dy={},{}
for dz,dA in ab(a.Families)do
local dB=(dz-1)%ds
local dC=dB*(dq+dt)//ds
local dD=(dB+1)*(dq+dt)//ds-dt-dC
local dE=f(b("TextButton",{Name="Face",BackgroundTransparency=.92,Position=c(14+dC,40+(dz-1)//ds*(du+dt)),Size=c(dD,du),ZIndex=4},dw),{BackgroundColor3="LensTint"})
ap.Corner(dE,9,"ButtonCorner",9)
dx[dA.Name]=f(b("UIStroke",{ApplyStrokeMode=aS.Border},dE),{Color=function()
return e.FontFamily==dA.Name and aa.Accent or aa.Rim end})
dy[dz]=c_(dE,"Aa",18,0,3,dD,"TextPrimary",{Align=aq.Center,Height=22})
f(dy[dz],{FontFace=function()
return a.Face(dA,ai(900,a.Setting"Weight"+200))end})
local dF=c_(dE,dA.Name,dA.Label or 10,0,25,dD,"TextMuted",{Align=aq.Center,Height=13})
f(dF,{FontFace=function()
return a.Face(dA,500)end})
dE.MouseEnter:Connect(function()
ac(dE,h.Hover,{BackgroundTransparency=.84})end)
dE.MouseLeave:Connect(function()
ac(dE,h.Leave,{BackgroundTransparency=.92})end)
dE.MouseButton1Click:Connect(function()
au"Press"
cQ()
a.Current.font=dA.Name
cR()
U(true)end)end
local dz=c2(dm,dw.Size.Y.Offset+8,82)
c_(dz,"Boldness",13,14,12,74,"TextSecondary",{Height=28})
local dA,dB,dC
local function dD()
return a.Fonts[e.FontFamily]end
local function dE()
local dF=dD()
if dC~=dF.Weights then
dC=dF.Weights
if dA then
dA:Destroy()end
local dG={}
for dH,dI in ab(dF.Weights)do
dG[dH]=#dF.Weights<=4 and a.Weights[dI]or"Aa"end
dA,dB=dg(dz,90,11,dq-76,30,dG,function(dH)
return a.Face(dF,dF.Weights[dH])end,function(dH)
cQ()
a.Current.set.Weight=dF.Weights[dH]
cR()
U(true)end)end
local dG,dH=a.Setting"Weight",1
for dI,dJ in ab(dF.Weights)do
if ak(dJ-dG)<ak(dF.Weights[dH]-dG)then
dH=dI end end
dB(dH)end
local function dF()
local dG=dD()
if dG.Learned then
return end
task.spawn(function()
if a.LearnWeights(dG)and dr and not _ and dD()==dG then
dE()end end)end
c_(dz,"Size",13,14,44,74,"TextSecondary",{Height=28})
local dG,dH=false,a.Settings.TextSize
local dI=dh(b("Frame",{Name="Size",BackgroundTransparency=1,Position=c(28,45),Size=c(dq-14,28),ZIndex=4},dz))
local dJ=dI:AddSlider(nil,{Text="",Min=dH[1],Max=dH[2],Default=a.Setting"TextSize",Suffix="%",Compact=true,Callback=function(dJ)
if dG or a.Setting"TextSize"==dJ then
return end
cQ"TextSize"
a.Current.set.TextSize=dJ
ap.Apply()
cR()end})
dI.Host:Build()
local dK=dq/l
local dL=dw.Size.Y.Offset+82+16
local dM=af(ah((dn-dL-46-38)/dK),3,8)
local dN=c2(dm,dL,ah(46+dM*dK+.5)+38)
c3(dN,"Text color")
local dO=1
local dP={"All","Titles","Text","Small"}
local dQ=ai(206,dq-116)
local dR,dS=dg(dN,14+dq-dQ,9,dQ,28,dP,nil,function(dR)
dO=dR
U(true)end)
local dT,dU,dV
local function dW(dX,dY,dZ)
dV={dY,dZ}
for d_,d0 in ab(dl)do
if dO==1 or dO==d_+1 then
a.Current.paint[d0]={stops={{color=dX,position=0}},angle=90}end end
cP()end
dT=v(dN,14,46,dq,dM,4,function(dX,dY,dZ)
dm.ScrollingEnabled=false
cQ()
au"Press"
dW(dX,dY,dZ)end,dW,function()
dm.ScrollingEnabled=true
dV=nil
cR()end)
dU=b("Frame",{Name="Knob",AnchorPoint=ad(.5,.5),Size=c(24,24),ZIndex=9},dT)
an(dU,8)
local dX=b("UIStroke",{Thickness=3},dU)
local dY=46+ah(dM*dK+.5)+4
local dZ=c0(dN,"Reset",13,14+dq-102,dY,44,"TextMuted",function()
cQ()
for dZ,d_ in ab(dl)do
if dO==1 or dO==dZ+1 then
a.Current.paint[d_]=nil end end
cR()end,{Height=30,Align=aq.Right})
local d_=dh(b("Frame",{Name="Readable",BackgroundTransparency=1,Position=c(14,dY),Size=c(dq,30),ZIndex=8},dN))
local d0=dk(d_,"Keep text readable","raw")
d_.Host:Build()
U=function(d1)
if d1 then
dE()
dF()
for d2,d3 in pairs(dx)do
local d4=e.FontFamily==d2
d3.Thickness,d3.Transparency=d4 and 2 or 1,d4 and 0 or.75
d3.Color=d4 and aa.Accent or aa.Rim end
dS(dO)
dG=true
dJ:SetValue(a.Setting"TextSize")
dG=false
d0()end
local d2=dl[dO==1 and 2 or dO-1]
local d3=a.Current.paint[d2]
local d4=d3 and d3.stops[1].color or C(d2)[1].color
local d5,d6=s(d4)
if dV then
d5,d6=dV[1],dV[2]end
dU.Position,dU.BackgroundColor3=u(dT,d5,d6),d4
dX.Color=a.RingColor(d4)
local d7=false
for d8,d9 in ab(dl)do
if(dO==1 or dO==d8+1)and a.Current.paint[d9]then
d7=true end end
dZ.Visible=d7 end
U(true)
return function()
dr=false end end
df[5]=function(dm)
local dn=cM.width-k*2
local dp=ah((dn-12)/2)
local dq=ah(dp*.52)
local dr={}
local function ds(dt,du,dv)
local dw,dx=a.Resolve(dt.look)
local dy=du==0
local dz=dx.Accent and dx.Accent.Sequence or aR(dw.AccentDeep,dw.Accent)
local dA=c(k+du%2*(dp+12),dv+du//2*(dq+34))
local dB=b("TextButton",{Name="Look",BackgroundColor3=m,Position=dA,Size=c(dp,dq),ZIndex=4},dm)
ap.Corner(dB,12,"CardCorner",12)
local dC=b("UIGradient",{Rotation=dx.Window and dx.Window.Angle or 115,Color=dx.Window and dx.Window.Sequence or a.Blend(dw.PaneTop,dw.PaneMid,dw.PaneBottom)},dB)
if dy then
f(dC,{Color=a.WindowColor,Rotation=a6("Window",115).Rotation})
f(b("UIStroke",{Thickness=2,ApplyStrokeMode=aS.Border},dB),{Color="Accent"})else
b("UIStroke",{Color=dw.Rim,Transparency=.6,ApplyStrokeMode=aS.Border},dB)end
local function dD(dE,dF,dG,dH,dI,dJ,dK)
local dL=b("Frame",{Position=ag(dE,dF),Size=ag(dG,dH),BackgroundColor3=dw[dI]or m,BackgroundTransparency=dJ,ZIndex=5},dB)
if dy and dw[dI]then
f(dL,{BackgroundColor3=dI})end
if dK then
an(dL,dK)end
return dL end
for dE=0,2 do
dD(.06,.14+dE*.17,.17,.08,dE==0 and"LensTint"or"Glyph",dE==0 and.4 or.7,3)end
local dE=dD(.29,.1,.65,.8,"Deep",.5,8)
if dy then
f(dE,{BackgroundColor3=function()
return a.Painted.Cards and a.Painted.Cards.Color or aa.Deep end})elseif dx.Cards then
dE.BackgroundColor3=dx.Cards.Color end
for dF,dG in ab{{.34,.4},{.8,.1}}do
local dH=b("UIGradient",{Color=dz},dD(dG[1],.24,dG[2],.13,nil,0,4))
if dy then
f(dH,{Color=a5})end end
for dF=0,1 do
dD(.34,.5+dF*.16,.34-dF*.1,.06,"TextPrimary",.35,2)end
local dF=c_(dm,dt.name,13,dA.X.Offset+2,dA.Y.Offset+dq+6,dp-62,"TextPrimary",{Bold=true})
aj(dr,dB)
aj(dr,dF)
if dy then
aj(dr,c_(dm,"In use",12,dA.X.Offset+dp-62,dA.Y.Offset+dq+6,60,G,{Align=aq.Right}))else
dB.MouseButton1Click:Connect(function()
cQ()
au"Open"
local dG=a.Copy(dt.look)
dG.name,dG.mine=dt.name,true
cS(dG)end)
aj(dr,c0(dm,"Delete",12,dA.X.Offset+dp-62,dA.Y.Offset+dq+2,60,"TextMuted",function()
local dG,dH=a.Find(dt.name)
if dH then
table.remove(a.Saved,dH)end
a.Relist()
a.Save()
U(true)end,{Medium=true,Align=aq.Right,Height=26}))end end
local dt=c2(dm,0,136)
local du=dn-28
local function dv(dw,dx,dy,dz,dA)
local dB=f(b("TextBox",{Name=dx,BackgroundTransparency=1,ClearTextOnFocus=false,Text="",PlaceholderText=dy,TextSize=13,TextXAlignment=aq.Left,ClipsDescendants=true,Position=c(14,dw),Size=c(du-112,36),ZIndex=8},dt),{TextColor3="TextPrimary",PlaceholderColor3="TextMuted",FontFace=function()
return aC.Medium end})
local dC
dC=c0(dt,dz,13,14+du-108,dw,108,G,function()
dA(dB,dC)end,{Align=aq.Right,Height=36})
f(b("Frame",{Position=c(14,dw+37),Size=d(1,-28,0,1),BackgroundTransparency=.85,Visible=dw<80,ZIndex=5},dt),{BackgroundColor3="Rim"})
return dB,dC end
local dw,dx={},{}
local function dy(dz,dA)
dw[dz]=dw[dz]or dz.Text
local dB={}
dx[dz],dz.Text=dB,dA
aw(1.6,function()
if dx[dz]==dB and dz.Parent then
dz.Text=dw[dz]end end)end
dv(10,"NewName","Name this look","Save",function(dz,dA)
local dB=a.Current.paint.Window
local dC=a.CleanName(dz.Text)
if dC==""then
dC=a.FreeName(dB and a.Describe(dB.stops)or"Look")elseif dC==a.DEFAULT_NAME or rawget(aT,dC)then
dC=a.FreeName(dC)end
local dD=a.Find(dC)
if dD then
dD.look=a.Copy(a.Current)elseif#a.Saved>=24 then
return dy(dA,"Full, delete one")else
aj(a.Saved,1,{name=dC,look=a.Copy(a.Current)})end
dz.Text=""
a.Relist()
a.Save()
U(true)
dy(dA,"Saved")end)
dv(50,"MyCode","Share this look with a code","Copy my code",function(dz,dA)
local dB=a.Encode(a.Current)
local dC=al(setclipboard)=="function"and setclipboard or al(toclipboard)=="function"and toclipboard
if dC and pcall(dC,dB)then
dy(dA,"Copied")else
dz.Text=dB end end)
dv(90,"Paste","Paste a friend's code here","Use it",function(dz,dA)
local dB=a.Decode(dz.Text)
if not dB then
return dy(dA,"Not a code")end
cQ()
dz.Text=""
dB.mine=true
cS(dB)
dy(dA,"Done")end)
U=function(dz)
if not dz then
return end
for dA,dB in ab(dr)do
dB:Destroy()end
aK(dr)
ds({name="Now",look=a.Current},0,148)
for dA,dB in ab(a.Saved)do
ds(dB,dA,148)end
dm.CanvasSize=c(0,148+math.ceil((#a.Saved+1)/2)*(dq+34)+6)end
U(true)end
local dm,dn,dp=nil,{},nil
local function dq(dr,ds,dt)
local du=dr:FindFirstChild("Arrow",true)
for dv,dw in ab(du and du:GetChildren()or{})do
if dt then
ac(dw,dt,{BackgroundTransparency=ds})else
dw.BackgroundTransparency=ds end end end
local function dr(ds,dt,du)
local dv=ds[dt]
f(ds,{[dt]=du})
local dw=ds[dt]
if dv==dw then
return end
ds[dt]=dv
ac(ds,h.Hover,{[dt]=dw})end
function cL(ds,dt,du)
ds=F(ds)or 1
if dt and a.PartNamed[dt]then
O=dt end
if ds==1 then
I:ClosePopup()end
if dp then
dp()end
dp,U=nil,nil
local dv=V and ds<V and-1 or 1
local dw=0
if T then
local dx=T
if du then
dx:Destroy()else
dx.Interactable,dx.ScrollingEnabled=false,false
dw=dx.Position.X.Scale
dq(dx,1,h.Press)
ac(dx,h.Move,{Position=d(-dv,0,0,dx.Position.Y.Offset)})
aw(h.Move.Time,function()
dx:Destroy()end)end end
V,N=ds,ds
dd(nil)
local dx=cM.header+cM.tabs+8
local dy=cM.height-dx-58
T=b("ScrollingFrame",{Name="Page",BackgroundTransparency=1,Position=c(0,dx),Size=d(1,-4,0,dy),CanvasSize=d(),AutomaticCanvasSize=ds~=5 and aB.Y or aB.None,ScrollingDirection=aX.Y,ScrollingEnabled=ds~=1,ScrollBarThickness=ds~=1 and 3 or 0,ScrollBarImageTransparency=.5,ZIndex=5},cV)
f(T,{ScrollBarImageColor3="Glyph"})
dp=df[ds](T,dy)
if not du then
T.Position=d(dw+dv,0,0,dx)
local dz=T
dq(dz,1)
aw(h.Move.Time*.7,function()
if dz.Parent then
dq(dz,0,h.Hover)end end)
ac(T,h.Move,{Position=c(0,dx)})end
for dz,dA in ab(dn)do
local dB=dz==ds
local dC=dB and"TextPrimary"or"TextMuted"
if dA.Icon then
dr(dA.Icon,dA.Icon:IsA"TextLabel"and"TextColor3"or"ImageColor3",dC)end
if dA.Label then
dr(dA.Label,"TextColor3",dC)end end
dm:SetTarget(k+(ds-1)*dm.length)
if du then
dm:Snap()end end
local function ds()
c4:ClearAllChildren()
c5:ClearAllChildren()
aK(dn)
local dt=cM.kind=="side"
local function du(dv,dw)
local dx=c1(c4,"Close",dv-15,dw-15,30,30,function()
e:CloseCustomize()end)
for dy,dz in ab{45,-45}do
local dA=f(b("Frame",{AnchorPoint=ad(.5,.5),Position=ag(.5,.5),Size=c(13,2),Rotation=dz,ZIndex=9},dx),{BackgroundColor3="TextPrimary"})
an(dA,1)end end
if cM.header>0 then
c_(c4,"Customize",20,k+4,9,240,"TextPrimary",{Bold=true,Height=24})
c_(c4,"Tap any part of your menu to paint it",12,k+4,33,320,"TextMuted",{Height=16})
du(cM.width-k-15,30)elseif dt then
du(cM.width-k-15,27)end
local dv=cM.width-k*2-(dt and 40 or 0)
local dw=dv/#E
local dx,dy=cM.header+(cM.header>0 and 0 or 8),cM.tabs-(cM.header>0 and 0 or 8)
local dz=b("Frame",{Name="Lens",BackgroundTransparency=1,Position=c(k,dx),Size=c(dw,dy),ZIndex=5},c4)
local dA=bc(dz,g.TabRadius,5,true,true)
dm=bG(dz,dA,{Axis="X",Width=dw,MaxStretch=26,StretchPerSpeed=.04,Squash=3,PressX=4,PressY=2})
for dB,dC in ab(E)do
local dD=b("TextButton",{Name=dC.Name,BackgroundTransparency=1,Position=c(k+(dB-1)*dw,dx),Size=c(dw,dy),ZIndex=8},c4)
local dE={Icon=dC.Icon and H(dD,dC.Icon,19,9,"TextMuted")}
if not dC.Icon then
dE.Icon=c_(dD,"Aa",16,0,0,40,"TextMuted",{Align=aq.Center,Bold=true,Height=20,Z=9})
dE.Icon.AnchorPoint=ad(.5,.5)end
if dE.Icon then
dE.Icon.Position=d(.5,0,dt and.5 or 0,dt and 0 or 17)end
if not(dt and dE.Icon)then
dE.Label=c_(dD,dC.Name,12,0,0,dw,"TextMuted",{Align=aq.Center,Bold=true,Z=9})
dE.Label.Position=dE.Icon and c(0,dy-21)or d(0,0,.5,-9)end
dn[dB]=dE
dD.MouseButton1Down:Connect(function()
dm:SetPressed(true)end)
dD.MouseButton1Up:Connect(function()
dm:SetPressed(false)end)
dD.MouseLeave:Connect(function()
dm:SetPressed(false)end)
dD.MouseButton1Click:Connect(function()
if V==dB then
return end
au"Tab"
cL(dB)end)end
local function dB(dC,dD,dE,dF)
c_(c1(c5,dC,k+dD,6,dE,38,dF),dC,13,0,0,dE,"TextPrimary",{Bold=true,Align=aq.Center,Height=38,Z=9})end
dB("Undo",0,62,function()
local dC=table.remove(S)
if dC then
cS(dC)end end)
dB("Surprise me",70,110,function()
cQ()
local dC=a.Copy(a.Current)
dC.name,dC.mine=nil,true
local dD,dE=math.random(),(math.random()<.5 and-1 or 1)*(.06+math.random()*.14)
local dF=math.random()<.2
local dG,dH=dF and.12+math.random()*.2 or.55+math.random()*.4,dF and.97 or.4+math.random()*.6
local dI=(dD+.42+math.random()*.2)%1
dC.paint={Window={angle=45*math.random(0,7),stops={{color=Color3.fromHSV(dD,dG,dH),position=0},{color=Color3.fromHSV((dD+dE)%1,dG,dH*.92),position=1}}},Accent={angle=0,stops={{color=Color3.fromHSV(dI,dF and.85 or.62,dF and.8 or 1),position=0},{color=Color3.fromHSV((dI+.07)%1,dF and.75 or.5,dF and.92 or 1),position=1}}}}
cS(dC)end)
local dC=ai(124,cM.width-k*2-188)
local dD=b("TextButton",{Name="Done",BackgroundColor3=m,AnchorPoint=ad(1,0),Position=d(1,-k,0,6),Size=c(dC,38),ZIndex=8},c5)
ap.Corner(dD,10,"ButtonCorner",9)
a.Hairline(dD)
f(b("UIGradient",{},dD),{Color=a5})
c_(dD,"Done",13,0,0,dC,aO,{Bold=true,Align=aq.Center,Height=38,Z=9})
dD.MouseButton1Click:Connect(function()
au"Close"
e:CloseCustomize()end)end
function cD(dt)
local du,dv=a3(),cr()
local dw,dx=K.Size.X.Offset,K.Size.Y.Offset
local dy=af(dx,560,640)
local dz=ai(du.X*.96/(dw+j+i),du.Y*g.ViewportFill/ae(dx,dy))
local dA=ai(e.DPIScale,dz)
local dB=aN.TouchEnabled and not aN.KeyboardEnabled
local dC,dD,dE
if dz>=(dB and.78 or.6)then
local dF=(du.X-(dw+j+i)*dA)/2
dC={kind="wide",width=i,height=dy,header=60,tabs=50,scale=dA,at=ad(dF+(dw+j+i/2)*dA,du.Y/2)}
dD,dE=ad(dF+dw*dA/2,du.Y/2),dA elseif du.X>du.Y then
local dF,dG=af(ah(du.X*.45),300,400),ai(du.Y-24,560)
local dH,dI=du.X-dF-36,du.Y-dv-12
dC={kind="side",width=dF,height=dG,header=0,tabs=46,scale=1,at=ad(du.X-12-dF/2,du.Y/2)}
dE=ai(dH/dw,dI/dx)
dD=ad(12+dH/2,dv+dI/2)else
local dF,dG=ai(du.X-16,460),af(ah(du.Y*.56),380,520)
local dH=du.Y-dv-dG-24
dC={kind="tall",width=dF,height=dG,header=0,tabs=58,scale=1,at=ad(du.X/2,du.Y-8-dG/2)}
dE=ai((du.X-20)/dw,dH/dx)
dD=ad(du.X/2,dv+4+dH/2)end
local dF=not cM or cM.kind~=dC.kind or cM.width~=dC.width or cM.height~=dC.height
cM=dC
cT.Size=c(dC.width,dC.height)
local dG,dH,dI=c(dD.X,dD.Y),c(dC.at.X,dC.at.Y),dt and h.Now or h.Move
if dt then
K.Position,L.Scale,cT.Position,cU.Scale=dG,dE,dH,dC.scale else
cT.Position,cU.Scale=dH+(dC.kind=="tall"and c(0,60)or c(60,0)),dC.scale*.94 end
ac(K,dI,{Position=dG})
ac(L,dI,{Scale=dE})
ac(cT,dI,{Position=dH})
ac(cU,dI,{Scale=dC.scale})
if dF then
ds()
cL(V or N,nil,true)end end
I.Customizing={Place=function(dt)
cD(dt)
if Z then
task.defer(function()
if not _ then
dd(Z)end end)end end,Show=cL,Refresh=function()
if U then
U(true)end end,Corner=function(dt)
cW.Corner.CornerRadius,cY.CornerRadius=ao(0,dt),ao(0,dt)
cW.Specular.Size=d(1,-dt*4,0,1)
cW.Edge.SliceScale=ae(dt,1)/g.SliceBaseRadius end,Close=function(dt)
if _ then
return end
_=true
I.Customizing,U=nil,function()end
if W then
W:Disconnect()
W=nil
cN()end
if dp then
dp()end
for du,dv in ab(cC)do
dv:Disconnect()end
if X then
X=nil
a.Save()end
c6:Destroy()
c7:Destroy()
local du=I:FitScale()
local dv=I.Phone and I.RestAt or I.KeepInReach(R,du)
if dt then
I.CustomizeHome=nil
ac(K,h.Now,{Position=dv})
ac(L,h.Now,{Scale=du})
K.Position,L.Scale=dv,du
cT:Destroy()
return end
local dw=ac(K,h.Move,{Position=dv})
I.GoingHome=dw
aw(h.Move.Time+.1,function()
if I.Customizing or I.GoingHome~=dw then
return end
I.CustomizeHome=nil
if I:FitScale()~=du or I.Phone and I.RestAt~=dv then
M:_rescale()end end)
ac(L,h.Move,{Scale=du})
ac(cU,h.Exit,{Scale=cU.Scale*.9})
ac(cT,h.Exit,{Position=cT.Position+(cM.kind=="tall"and c(0,cM.height+40)or c(cM.width+60,0))})
aw(h.Exit.Time,function()
cT:Destroy()end)end}
V=F(P)
if Q and a.PartNamed[Q]then
O=Q end
au"Open"
cD(false)
c7.Visible=false
aw(h.Move.Time,function()
if not _ and V==1 then
dd(de(O))end end)end end end
function a.CustomizeSign(i,j)
local k=aG(i,"palette",nil,17,j)
if k then
k.Position,k.ScaleType=ag(.5,.5),Enum.ScaleType.Stretch
return f(k,{ImageColor3="TextPrimary"})end
for l=-1,1 do
an(f(b("Frame",{AnchorPoint=ad(.5,.5),Position=d(.5,l*6,.5,l==0 and-3 or 2),Size=c(5,5),ZIndex=j},i),{BackgroundColor3=l==0 and"TextPrimary"or"Accent"}),3)end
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
function aA:AddPalette(i,j)
j=j or{}
local k=self:NextOrder()
local l=self:Control({Type="Palette",Text=j.Text or"Accent Gradient"},i,j,e.Options)
l.Tooltip=j.Tooltip or"Change the accent"
self:Mount(function()
local m=b("Frame",{Name="Palette",BackgroundTransparency=1,Size=d(1,0,0,42),LayoutOrder=k,Visible=l.Visible})
f(at(m,{Name="Label",Text=l.Text,FontFace=ay,TextSize=13,Size=d(1,0,0,18)}),{TextColor3="TextSecondary"})
local n=b("TextButton",{Name="Ramp",AnchorPoint=ad(0,1),Position=d(0,0,1,0),Size=d(1,0,0,20),BackgroundColor3=as(1,1,1),ZIndex=2},m)
ap.Bind(b("UICorner",{},n),b5)
f(b("UIGradient",{},n),{Color=a5})
local o=f(ap.Border(n,.6),{Color="Rim"})
n.MouseEnter:Connect(function()
ac(o,h.Hover,{Transparency=.25})
au"Hover"end)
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
local function cC(i,j)
ch()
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
b2()
bz()
if i.ActiveLoading then
bh()end end
local function cD(i,j,k,l)
local m=b("ScreenGui",{Name="FishyUI",ResetOnSpawn=false,IgnoreGuiInset=true,ClipToDeviceSafeArea=false,ZIndexBehavior=Enum.ZIndexBehavior.Sibling,DisplayOrder=l and 1000 or 100})
local n=b("Frame",{Name=j,BackgroundTransparency=1,AnchorPoint=ad(.5,.5),Visible=false,ZIndex=1},m)
local o=b("UIScale",{Scale=1},n)
bB(n,22,"ShadowTransparency",0)
local p=b("Frame",{Name="Main",Size=ag(1,1),ClipsDescendants=true,ZIndex=1},n)
local q=ca(p,k,50,true)
local r=b("Frame",{Name="Sheen",Size=d(1,0,.55,0),BackgroundColor3=as(1,1,1),ZIndex=2},p)
local s=an(r,k)
f(b("UIGradient",{Rotation=90},r),{Transparency=cn})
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
local z=y+a3()/o.Scale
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
x=b("Frame",{Name="Tooltip",Size=c(0,0),AutomaticSize=aB.XY,Visible=false,ZIndex=50},t)
local C=bs(x,8,20)
C.Edge.Position,C.Edge.Size=c(-9,-6),d(1,18,1,12)
C.Specular.Position=d(.5,0,0,-5)
b("UIPadding",{PaddingTop=ao(0,6),PaddingBottom=ao(0,6),PaddingLeft=ao(0,9),PaddingRight=ao(0,9)},x)
y=f(at(x,{FontFace=ay,TextSize=12,TextWrapped=true,TextTruncate=aJ.None,AutomaticSize=aB.Y,ZIndex=51}),{TextColor3="TextSecondary"})
z=b("UIScale",{Scale=1},x)
A=co{{x,"BackgroundTransparency","PopupClear"},{C.Border,"Transparency","BorderTransparency"},{C.Specular,"BackgroundTransparency"},{C.Edge,"ImageTransparency","EdgeTransparency"},{y,"TextTransparency"}}end
local C,D,E=nil,0,0
function i:ShowTooltip(F,G)
C=F
D+=1
local H=D
aw(os.clock()-E<.3 and.05 or.35,function()
if H~=D or C~=F or not F.Parent or next(b0)then
return end
if v[1]and not F:IsDescendantOf(v[#v].Frame)then
return end
if not x then
B()end
y.Text=G
local I=ai(240,aD(G,12,av.GothamMedium)*1.05+2)
y.Size=c(I,0)
local J=i:ToLocal(F.AbsolutePosition)
local K=F.AbsoluteSize/o.Scale
local L,M,N=w(not F:IsDescendantOf(n))
local O=J.Y+K.Y+6
local P=O+12+b7(G,12,I)+8>i:ToLocal(m.AbsolutePosition+a3()).Y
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
aw(h.Exit.Time,function()
if G==D then
x.Visible=false end end)end
return m,n,o,p,q,s end
function e:CreateWindow(i)
i=aZ({Title="",Footer="",Icon=nil,Position=c(6,6),Size=c(760,600),AutoShow=true,Center=true,AlwaysOnTop=false,CornerRadius=14,NotifySide="Right",ShowCustomCursor=true,ToggleKeybind=Enum.KeyCode.RightControl,Brand="Fishy Studios",Theme=nil,ThemeSelect=nil,Blur=false,Bubble=true,Satellites=false,BubbleText=nil},i)
self.CornerRadius=i.CornerRadius
self.NotifySide=i.NotifySide
self.ShowCustomCursor=i.ShowCustomCursor
self.ToggleKeybind=i.ToggleKeybind
cC(self,i.Theme)
i.OwnCornerRadius=i.CornerRadius
i.CornerRadius=a.Current.set.WindowCorner or i.CornerRadius
self.CornerRadius=i.CornerRadius
local j={AlwaysOnTop=i.AlwaysOnTop,Tabs={},ActiveTab=nil,OnTabOrderChanged=nil,OnThemeChanged=nil}
local k={Info=i,Window=j,Found={}}
self.Window=j
local l=bi()
local m=e.IsMobile and ai(l.X,l.Y)<600
k.Phone,k.Flat=m,m
k.Shape=m and(l.X>l.Y and"side"or"up")or"desk"
g.HeaderButtons=i.DisableSearch and 2 or 3
if m then
g.SidebarWidth,g.HeaderButton,g.PageHeaderHeight,g.FooterHeight,g.PagePadding=172,36,48,0,10 end
g.HeaderReserve=g.PagePadding+g.HeaderButtons*g.HeaderButton+(m and 8 or 14)
local n=bi()
local o=ad(i.Size.X.Scale*n.X+i.Size.X.Offset,i.Size.Y.Scale*n.Y+i.Size.Y.Offset)
o=ad(ae(o.X,g.MinWindow.X),ae(o.Y,g.MinWindow.Y))
local p,q,r,s,t,u=cD(k,"Window",i.CornerRadius,i.AlwaysOnTop)
self.ScreenGui=p
q.Position=i.Center and ag(.5,.5)or(i.Position+c(o.X/2,o.Y/2))
q.Size=c(o.X,o.Y)
local v=b("Frame",{Name="BrandHeader",BackgroundTransparency=1,Position=c(g.SidebarInset+6,10),Size=d(0,g.SidebarWidth-g.SidebarInset*2,0,g.BrandHeight-14),ZIndex=6},s)
local w,x=i.Brand~="",i.Title~=""and i.Title or"FishyUI"
local y=i.Icon and aG(v,i.Icon,nil,28,6)
local z=y and 37 or 0
if y then
y.Position=d(0,12,.5,0)
if y.ImageRectSize.X>0 then
f(y,{ImageColor3="Accent"})end end
local A=f(at(v,{Name="Title",Text=x,TextSize=16,AnchorPoint=ad(0,.5),Position=d(0,z,.5,w and-9 or 0),Size=d(1,-z,0,20),ZIndex=6}),{TextColor3="TextPrimary"})
local B
if w then
B=f(at(v,{Name="Brand",Text=i.Brand,FontFace=ay,TextSize=11,AnchorPoint=ad(0,.5),Position=d(0,z,.5,10),Size=d(1,-z,0,14),ZIndex=6}),{TextColor3="TextMuted"})end
local C=g.PageHeaderHeight+2-g.SidebarPad
local D=b("ScrollingFrame",{Name="Sidebar",BackgroundTransparency=1,Position=c(g.SidebarInset-g.SidebarPad,C),CanvasSize=d(),ScrollBarThickness=0,ScrollingDirection=aX.Y,ZIndex=5},s)
local E=ao(0,g.SidebarPad)
b("UIPadding",{PaddingTop=E,PaddingBottom=E,PaddingLeft=E,PaddingRight=E},D)
local F=f(b("Frame",{Name="SidePlate",Position=c(8,8),Size=d(0,g.SidebarWidth-8,1,-16),ZIndex=1},s),{BackgroundColor3=cs"Sidebar",BackgroundTransparency=function()
return a.Painted.Sidebar and.2 or 1-aa.CardFill*.84 end})
ap.Corner(F,10,"CardCorner",12)
f(b("UIGradient",{},F),a6("Sidebar",90))
local G=b("Frame",{Name="Content",BackgroundTransparency=1,Position=c(g.SidebarWidth,0),Size=d(1,-g.SidebarWidth,1,-g.FooterHeight),ClipsDescendants=true,ZIndex=5},s)
local H=b("Frame",{Name="DragLayer",BackgroundTransparency=1,Size=ag(1,1),ZIndex=100},q)
k.Sidebar,k.Content,k.DragLayer=D,G,H
local I=f(at(s,{Name="Footer",Text=i.Footer,FontFace=ay,TextSize=11,AnchorPoint=ad(0,1),Visible=not m,ZIndex=15}),{TextColor3="TextMuted"})
local function J()
if m then
return end
local K=g.SidebarWidth-g.SidebarInset*2-12
local L=aD(I.Text,11,av.GothamMedium)<=K
I.TextXAlignment=L and aq.Left or aq.Center
I.Position=L and d(0,g.SidebarInset+6,1,-14)or d(0,g.SidebarWidth,1,0)
I.Size=L and c(K,18)or d(1,-g.SidebarWidth-30,0,g.FooterHeight)
G.Size=d(1,-g.SidebarWidth,1,L and-15 or-g.FooterHeight)
D.Size=d(0,g.SidebarWidth-8,1,-C-(L and I.Text~=""and g.FooterHeight+6 or 8))end
J()
local K=b("TextButton",{Name="ResizeGrip",BackgroundTransparency=1,AnchorPoint=ad(1,1),Position=d(1,-2,1,-2),Size=c(g.ResizeGrip,g.ResizeGrip),Visible=not m and i.Resizable~=false,ZIndex=25},s)
local L={}
for M,N in ab{{center=ad(9.5,9.5),size=ad(9,1.5),rotation=45},{center=ad(10.75,13),size=ad(5,1.5),rotation=0},{center=ad(13,10.75),size=ad(1.5,5),rotation=0}}do
aj(L,f(b("Frame",{AnchorPoint=ad(.5,.5),Position=c(N.center.X,N.center.Y),Size=c(N.size.X,N.size.Y),Rotation=N.rotation,BackgroundTransparency=.35,ZIndex=26},K),{BackgroundColor3="Glyph"}))end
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
if not aP(P)or k.Customizing then
return end
M=true
O(true)
local Q,R,S,T=P.Position,q.Position,q.Size.X.Offset,q.Size.Y.Offset
aV(P,function(U)
local V=r.Scale
local W=a3()
local X=U-Q
local Y=af(S+X.X/V,g.MinWindow.X,ae(g.MinWindow.X,W.X*g.ViewportFill/V))
local Z=af(T+X.Y/V,g.MinWindow.Y,ae(g.MinWindow.Y,W.Y*g.ViewportFill/V))
q.Size=c(Y,Z)
q.Position=k.KeepInReach(d(R.X.Scale,R.X.Offset+(Y-S)*V/2,R.Y.Scale,R.Y.Offset+(Z-T)*V/2),V)end,function()
M,N=false,r.Scale
O(false)end)end)
local function P(Q)
local R,S=a3(),q.Size
return(g.HeaderReserve+g.Grip-S.X.Offset)*Q,R.X-(g.SidebarInset+8+g.Grip)*Q,m and 6 or af(R.Y-S.Y.Offset*Q,0,cr()),R.Y-(v.Position.Y.Offset+30)*Q end
local function Q(R,S)
local T=a3()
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
local cL=k.KeepInReach(q.Position+c(X.X*.08,X.Y*.08),r.Scale)
cL=d(cL.X.Scale,ah(cL.X.Offset+.5),cL.Y.Scale,ah(cL.Y.Offset+.5))
U,k.RestAt=cL,cL
S(cL,X,ax.Glide)end
local W
local function X(Y,Z,_)
W=Y
aV(Y,function(cL)
if W==Y then
Z(cL)end end,function(cL)
if W==Y then
_(cL)end end)end
function k:BindDrag(Y)
Y.InputBegan:Connect(function(Z)
if not aP(Z)or k.Customizing or e.CantDragForced then
return end
if k.GoingHome then
k.GoingHome:Cancel()end
if k.Shape=="up"then
return k.PullSheet(Z)end
R.seen=nil
local _,cL=Z.Position,q.Position
local cM,cN=Q(cL,r.Scale)
local cO,cP,cQ,cR=P(r.Scale)
cQ,cR=ai(cQ,cN)-cN,ae(cR,cN)-cN
local cS=false
X(Z,function(cT)
local cU=cT-_
cS=cS or cU.Magnitude>2
local cV=af(cU.Y,cQ,cR)
cV+=math.sign(cU.Y-cV)*T(ak(cU.Y-cV),24)
q.Position=cL+c(cU.X,cV)end,function(cT)
if cS then
V(cL,cT)end end)end)end
v.Active=true
k:BindDrag(v)
local Y,Z=1,nil
function k.PullSheet(_)
R.seen=nil
local cL=k.RestAt or q.Position
local cM,cN=_.Position.Y-q.Position.Y.Offset+cL.Y.Offset,0
X(_,function(cO)
cN=cO.Y-cM
q.Position=cL+c(0,cN>0 and cN or-T(-cN,10))end,function(cO)
if cO.Y>-200 and(cN>90 or cN>12 and cO.Y>700)then
k.AfterPour=function()
q.Position=cL end
e:Toggle(false)elseif cN~=0 then
S(cL,cO,ax.Move)end end)end
function k.Arrange()
if not m then
return end
W,k.AfterPour=nil,nil
local _=a3()
local cL=_.Y>_.X
local cM=cL and"up"or"side"
if k.Shape~=cM then
k:ClosePopup()end
k.Shape=cM
if cL then
Y=af((_.X-12)/322,1,1.25)
local cN=ai(_.Y*.72,640)
q.Size=c(ah((_.X-12)/Y),ah(cN/Y))
q.Position=d(.5,0,1,-ah(cN/2)-4)else
Y=af((_.X-16)/636,1,1.25)
local cN,cO=ai(_.X-16,820),_.Y-12
q.Size=c(ah(cN/Y),ah(cO/Y))
q.Position=k.KeepInReach(U or ag(.5,.5),k:FitScale())end
k.RestAt=q.Position
r.Scale=k:FitScale()
v.Visible=not cL
local cN=0
if cL then
local cO=60
D.Position,D.Size=d(0,6,1,-cO-8),d(1,-12,0,cO+4)
D.ScrollingDirection=aX.X
F.Position,F.Size=d(0,6,1,-cO-6),d(1,-12,0,cO)
G.Position,G.Size=c(0,8),d(1,0,1,-cO-18)
if not Z then
Z=f(b("Frame",{Name="Grabber",AnchorPoint=ad(.5,0),Position=d(.5,0,0,6),Size=c(34,4),BackgroundTransparency=.5,ZIndex=22},s),{BackgroundColor3="Rim"})
an(Z,2)end else
local cO=bw.TopbarInset
local cP,cQ=(_.X-q.Size.X.Offset*Y)/2,6
local cR=if cO.Min.X>cP+20 then ae(0,(cO.Max.Y-cQ)/Y-8)else 0
local cS=g.BrandHeight+2+cR
v.Position=c(g.SidebarInset+6,12+cR)
D.Position,D.Size=c(8,cS-g.SidebarPad),d(0,g.SidebarWidth-8,1,-cS-8+g.SidebarPad)
D.ScrollingDirection=aX.Y
F.Position,F.Size=c(8,8),d(0,g.SidebarWidth-8,1,-16)
G.Position,G.Size=c(g.SidebarWidth,0),d(1,-g.SidebarWidth,1,0)
cN=ae(0,math.ceil((cO.Min.X-cP)/Y)-g.SidebarWidth-g.PagePadding)end
k.TitleIndent=cN
if Z then
Z.Visible=cL end
for cO,cP in ab{k.MinimizeButton,k.CustomizeButton,k.SearchButton or nil}do
cP.Position=d(1,cP.Position.X.Offset,0,cL and 14 or 6)end
k.HeaderKey.Position=d(1,-10,0,cL and 17 or 9)
if k.ArrangeTabs then
k.ArrangeTabs()end
k.AskAgain()end
local _=f(b("Frame",{Name="HeaderKey",AnchorPoint=ad(1,0),Position=d(1,-g.PagePadding,0,15),Size=c(g.HeaderButtons*g.HeaderButton,30),BackgroundTransparency=.88,ZIndex=19},s),{BackgroundColor3="LensTint"})
an(_,10)
f(b("UIStroke",{Transparency=.7},_),{Color="Rim"})
for cL=1,g.HeaderButtons-1 do
f(b("Frame",{Name="Split",Position=d(cL/g.HeaderButtons,0,0,8),Size=d(0,1,1,-16),BackgroundTransparency=.8,ZIndex=20},_),{BackgroundColor3="Rim"})end
k.HeaderKey=_
local cL=ce(s,"Minimize",0)
local cM=f(b("Frame",{Name="Bar",AnchorPoint=ad(.5,.5),Position=ag(.5,.5),Size=c(11,2),ZIndex=21},cL),{BackgroundColor3="TextPrimary"})
an(cM,1)
cL.MouseEnter:Connect(function()
ac(cM,h.Hover,{Size=c(13,2)})end)
cL.MouseLeave:Connect(function()
ac(cM,h.Leave,{Size=c(11,2)})end)
cL.MouseButton1Click:Connect(function()
e:Toggle(false)end)
local cN=ce(s,"Customize",1)
a.CustomizeSign(cN,21)
cN.MouseButton1Click:Connect(function()
e:OpenCustomize()end)
local cO=not i.DisableSearch and ce(s,"Search",2)
local cP=cO and aG(cO,"search",nil,15,21)
if cP then
cP.Position=ag(.5,.5)
f(cP,{ImageColor3="TextPrimary"})end
k.MinimizeButton,k.CustomizeButton,k.SearchButton=cL,cN,cO
if i.UnlockMouseWhileOpen then
cL.Modal=true end
function k:OnThemeChanged()end
self.Tabs,self.Dialogues={},{}
local cQ=getmetatable(self).__index
setmetatable(self,{__index=function(cR,cS)
if cS~="KeybindFrame"and cS~="KeybindMenu"and cS~="KeybindContainer"or cR.Unloaded then
return cQ(cR,cS)end
aU.KeybindFrame(p)
return rawget(cR,cS)end})
function k:FitScale()
if m then
return Y*ai(1,e.DPIScale)end
local cR=a3()
local cS=q.Size
return ai(N or e.DPIScale,ae(.4,ai(cR.X*g.ViewportFill/cS.X.Offset,cR.Y*g.ViewportFill/cS.Y.Offset)))end
function j:_rescale()
N=nil
k.Arrange()
if k.Customizing then
return k.Customizing.Place(true)end
local cR=k:FitScale()
local cS=if m then k.RestAt else k.KeepInReach(k.CustomizeHome or q.Position,cR)
ac(r,h.Now,{Scale=cR})
ac(q,h.Now,{Position=cS})
r.Scale,q.Position=cR,cS end
az.Start()
aU.Tabs(k)
aU.Pill(k)
if cO then
aU.Search(k,cO)end
aU.Dialog(k)
k.Pods={}
k.OpenAttachments=function()end
k.PinControl=function()end
aU.Customize(k)
k.OpenCursors=function()end
bM,bN=nil,nil
bO(p)
j:_rescale()
local function cR()
bM,bN=nil,nil
j:_rescale()
k.OnViewportChanged()end
local cS=bW.CurrentCamera
if cS then
e:GiveSignal(cS:GetPropertyChangedSignal"ViewportSize":Connect(cR))end
e:GiveSignal(p:GetPropertyChangedSignal"AbsoluteSize":Connect(cR))
if m then
e:GiveSignal(bw:GetPropertyChangedSignal"TopbarInset":Connect(cR))end
e:GiveSignal(aN.InputBegan:Connect(function(cT)
if not e.PlayerActed and q.Visible and aP(cT)then
local cU,cV,cW=cT.Position,q.AbsolutePosition,q.AbsoluteSize
e.PlayerActed=cU.X>=cV.X and cU.Y>=cV.Y and cU.X<=cV.X+cW.X and cU.Y<=cV.Y+cW.Y end
if e.Window~=j or aN:GetFocusedTextBox()then
return end
if cT.KeyCode==Enum.KeyCode.F and k.OpenSearch and not k.Listening and aN:IsKeyDown(Enum.KeyCode.LeftControl)then
k:OpenSearch()end
local cU=cH(e.ToggleKeybind)
if cU and cT.KeyCode==cU and not k.Listening then
e:Toggle()end end))
local cT
function j:SetCornerRadius(cU)
e.CornerRadius=cU
t.Corner.CornerRadius=ao(0,cU)
t.Specular.Size=d(1,-cU*4,0,1)
t.Edge.SliceScale=ae(cU,1)/g.SliceBaseRadius
u.CornerRadius=ao(0,cU)
if cT then
cT.UICorner.CornerRadius=u.CornerRadius end
if k.Customizing then
k.Customizing.Corner(cU)end end
local function cU()
A.Text=k.Slim and(y and""or a.Initial(x))or x end
function j:SetFooter(cV)
I.Text=cV
J()end
local function cV()
A.Text=k.Slim and(y and""or a.Initial(x))or x end
function j:SetTitle(cW)
x=cW
cV()
k.RetitlePill(cW)end
j.ChangeTitle=j.SetTitle
function j:Toggle(cW)
e:Toggle(cW)end
local cW=g.SidebarWidth
function j:GetSidebarWidth()
return g.SidebarWidth end
function j:IsSidebarCompacted()
return k.Slim==true end
function j:SetCompact(cX)
j:SetSidebarWidth(cX and 0 or cW)end
function j:SetSidebarWidth(cX)
if m then
return end
local cY=cX<104
if cY then
cX=56 else
cX=ah(af(cX,148,ae(148,q.Size.X.Offset-392)))
cW=cX end
g.SidebarWidth=cX
v.Size=c(cX-g.SidebarInset*2,g.BrandHeight-14)
F.Size,G.Position=d(0,cX-8,1,-16),c(cX,0)
J()
k.Slim,k.Flat=cY,cY
cV()
A.Position=d(0,cY and 8 or z,.5,w and not cY and-9 or 0)
if y then
y.Position=d(0,cY and 14 or 12,.5,0)end
if B then
B.Visible=not cY end
k.SlimTabs()end
function j:SetBackgroundImage(cX)
if not cT then
cT=b("ImageLabel",{Name="Picture",BackgroundTransparency=1,Size=ag(1,1),ScaleType=Enum.ScaleType.Crop,ImageTransparency=.7,ZIndex=1},s)
an(cT,e.CornerRadius)end
cT.Image=b_(cX)or""end
if(i.BackgroundImage or"")~=""then
j:SetBackgroundImage(i.BackgroundImage)end
function j:SetAnimations()end
function j:SetSnapping()end
function j:SetAlwaysOnTop(cX)
j.AlwaysOnTop=cX
p.DisplayOrder=cX and 1000 or 100 end
j._W=k
j.Holder=q
j.Main,j.MainFrame=s,q
function j:ShowSetup(cX)
if cX then
cX()else
e:Toggle(true)end end
if i.Compact or i.SidebarCompacted then
j:SetCompact(true)end
if i.Font then
e[al(i.Font)=="string"and"SetFontFamily"or"SetFont"](e,i.Font)end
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
aj(s,u)end end
return s end
local function s(t,u,v)
aH(t,u)
u.Rank=v
local w=#t+1
for x=#t,1,-1 do
if t[x].Rank>v then
w=x end end
aj(t,w,u)end
local function t()
return 1-(1-cd())*.6 end
local u=b("Frame",{Name="Indicator",BackgroundTransparency=1,Size=d(1,0,0,g.TabHeight),Visible=false,ZIndex=6},k)
local v=bc(u,g.TabRadius,6,true)
bF(v,7,28,28).Position=d(0,g.RailX,.5,0)
local w=a.Grain(v,7,78,30,424,aY(0,1,.3,.9,1,.3),{ImageColor3="Accent",ImageTransparency=function()
return a.Faint(.25)end})
if w then
w.AnchorPoint=ad(1,.5)
w.Position=d(1,i.Phone and-6 or-30,.5,0)end
local x=bG(u,v,bY.TabLens)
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
local D=b("Frame",{Name="DropSlot",BackgroundTransparency=1,Size=d(1,0,0,g.TabHeight),ZIndex=5},k)
z=f(b("Frame",{AnchorPoint=ad(.5,.5),Position=ag(.5,.5),Size=ag(1,1),BackgroundTransparency=1,ZIndex=5},D),{BackgroundColor3="LensTint"})
an(z,g.TabRadius)
A=f(b("UIStroke",{Transparency=1},z),{Color="Rim"})
B=bG(D,z,bY.Slot)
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
self.at,self.speed=am.Solve(self.at,self.speed,self.to,ax.Move,1,I)
self.drawer,self.pace=am.Solve(self.drawer,self.pace,self.drawerTo,ax.Move,1,I)
if ak(self.at-self.to)+ak(self.drawer-self.drawerTo)>.3 or ak(self.speed)+ak(self.pace)>6 then
return true end
self.at,self.speed,self.drawer,self.pace=self.to,0,self.drawerTo,0
return false end
local I=aM()
function H:Render()
if p and p.tab==G then
return end
local J=ah(self.at+.5)
if i.Shape=="up"then
return I(G.Entry,"Position",c(J,0))end
I(G.Entry,"Position",d(.5,0,0,J))
local K=ah(self.drawer+.5)
I(G.Drawer,"Size",d(1,0,0,K))
I(G.Entry,"Size",d(1,0,0,g.TabHeight+K))end
function H:Go(J,K,L)
self.to,self.drawerTo=J,K
if L and(self.at~=J or self.drawer~=K)then
return am.Wake(self)end
self.at,self.speed,self.drawer,self.pace=J,0,K,0 end
function H:Fresh()
I=aM()end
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
H=bF(k,5,44,27)end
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
M.Label.FontFace=O and aC.Bold or aC.Medium
P(M.Mark,M.MarkColor,O and aO()or aa.Glyph)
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
aw(.06+P*.035,function()
if N.EffectToken~=O then
return end
ac(R,h.Enter,{TextTransparency=0,Position=c(g.LabelX,0)})end)end
N.BeadBody.BackgroundTransparency=1
aw(.14,function()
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
aj(V,{Tab=Q,At=-W})end
O.new,O.way,O.at=R,S,O.at+W
O.lag,O.lagSpeed=X and 0 or 1,0
O:Render()
am.Wake(O)end
function O:Step(Q)
self.at,self.speed=am.Solve(self.at,self.speed,0,ax.Move,1,Q)
self.lag,self.lagSpeed=am.Solve(self.lag,self.lagSpeed,0,ax.Glide,1,Q)
if ak(self.at)>.4 or self.lag>.01 or ak(self.speed)>8 then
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
self.x,self.vx=am.Solve(self.x,self.vx,_.X,ax.Move,1,W)
self.y,self.vy=am.Solve(self.y,self.vy,_.Y,ax.Move,1,W)
if ak(_.X-self.x)+ak(_.Y-self.y)>.4 or ak(self.vx)+ak(self.vy)>8 then
return true end
X.releasing()
return false end
self.x,self.y=X.start.X+X.dx,X.start.Y+X.dy
local _=k.Position
local cL=Z and i.Holder.Size.X.Offset+k.Size.X.Offset or i.Holder.Size.Y.Offset+k.Size.Y.Offset
cL-=o*2
local cM=(Z and self.x-_.X.Offset or self.y-_.Y.Offset)-o
local cN,cO=Z and I or g.TabHeight,ae(0,(G or 0)-cL)
local cP=if cM<16 then cM-16 elseif cM+cN>cL-16 then cM+cN-cL+16 else 0
local cQ=R()
local cR=af(cQ+af(cP*12,-520,520)*W,0,cO)
local cS=cP~=0 and ak(cR-cQ)>.01
if cS then
k.CanvasPosition=(Z and ad(cR,0)or ad(0,cR))*n.Scale end
local cT=Z and ak(X.dy)>90 or not Z and self.x-_.X.Offset>144
local cU=table.clone(X.first)
aH(cU,Y)
local cV=cT and X.slot0 or U(cM+cR,cU)
if cV~=X.slot then
X.slot=cV
aj(cU,cV,Y)
X.order=cU
K(true,cU)
au"Tick"end
return cS end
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
for _,cL in ab(X.Sections)do
cL.Label.TextTransparency=1 end end
local _=S(Y and X.Entry.Position.X.Offset or X.Entry.Position.Y.Offset)
local cL=Y and I or k.Size.X.Offset-o*2
p={tab=X,width=cL,wasOpen=Z,start=_,dx=0,dy=0,first=table.clone(j.Tabs),order=j.Tabs,began=os.clock()}
p.slot0=table.find(j.Tabs,X)
p.slot=p.slot0
V.x,V.y,V.vx,V.vy=_.X,_.Y,0,0
X.Entry.Parent,X.Entry.AnchorPoint=m,ad(.5,0)
X.Entry.Size=c(cL,Y and k.Size.Y.Offset-o*2 or g.TabHeight)
X.Drawer.Size=d(1,0,0,0)
X.Entry.Position=c(_.X+cL/2,_.Y)
X.EntryScale=X.EntryScale or b("UIScale",{Scale=1},X.Entry)
X.LiftShadow=X.LiftShadow or bB(X.Entry,14,1,8)
ac(X.EntryScale,h.Enter,{Scale=g.LiftScale})
ac(X.LiftShadow,h.Enter,{ImageTransparency=.35})
X.LiftRim=X.LiftRim or f(b("UIStroke",{ApplyStrokeMode=aS.Border,Transparency=1},X.Button),{Color="Rim"})
ac(X.LiftRim,h.Enter,{Transparency=.35})
ac(X.Label,h.Hover,{TextColor3=aa.TextPrimary})
ac(X.Mark,h.Hover,{[X.MarkColor]=aa.Accent})
X.Button.BackgroundColor3=bj(.3)
ac(X.Button,h.Press,{BackgroundTransparency=.04})
x:SetPressed(false)
k.ScrollingEnabled=false
if not Y then
C()
if j.ActiveTab~=X then
T(true)end end
au"Lift"
K(true)
am.Wake(V)end
local function X(Y,Z,_)
local cL=p
if not cL then
return end
local cM=cL.tab
if _ then
cL.order=cL.first
K(true,cL.order)end
local function cN()
if p~=cL then
return end
p=nil
local cO=false
for cP,cQ in ab(cL.order)do
cO=cO or j.Tabs[cP]~=cQ end
j.Tabs=cL.order
local cP=0
for cQ,cR in ab(q)do
if cR.Visible then
cP+=1
q[cQ]=cL.order[cP]end end
cM.Entry.Parent,cM.Entry.AnchorPoint=k,i.Shape=="up"and Vector2.zero or ad(.5,0)
cM.Mover:Fresh()
cM.Mover:Go(cM.SlotY,0)
cM.Mover:Render()
ac(cM.EntryScale,h.Move,{Scale=1})
ac(cM.LiftShadow,h.Move,{ImageTransparency=1})
ac(cM.Button,h.Move,{BackgroundTransparency=1})
aw(h.Move.Time,function()
if not(p and p.tab==cM)then
cM.Button.BackgroundColor3=aa.LensTint end end)
ac(cM.LiftRim,h.Move,{Transparency=1})
T(false)
k.ScrollingEnabled=true
if cL.wasOpen and j.ActiveTab==cM and#cM.Sections>0 then
M(cM)end
K(not Y)
for cQ,cR in ab(j.Tabs)do
L(cR)end
if not cO then
return end
local cQ=j:GetTabOrder()
if j.OnTabOrderChanged then
return task.spawn(j.OnTabOrderChanged,cQ)end
aF.TabOrder[i.Info.Title]=cQ
bH("TabOrder",i.Info.Title)end
if Y then
return cN()end
if cL.releasing then
return end
cL.releasing=cN
Z=Z/n.Scale
V.vx,V.vy=af(Z.X,-900,900),af(Z.Y,-900,900)
au"Drop"
am.Wake(V)end
i.EndTabDrag=function()
X(true)end
local Y=false
local function Z()
local _=aF.TabOrder[i.Info.Title]
if Y or al(_)~="table"then
return end
Y=true
task.defer(function()
Y=false
if not e.Unloaded and not j.OnTabOrderChanged and not j.Ordered then
j:_order(_)end end)end
local function _(cL,cM,cN,cO)
if al(cL)=="table"then
return cL end
return{Name=cL,Icon=cM,Description=cN,Order=cO}end
local function cL(cM)
cM.Own.Scope.hidden=true
if cM.ActiveSubTab then
cM.ActiveSubTab.Own.Scope.hidden=true end end
local function cM()
task.defer(function()
local cN=j.Tabs[1]
if cN and not j.ActiveTab and not e.Unloaded then
cN:Show()end end)end
local function cN()
j.Tabs=r()
i.RefillPill()
y()
K(true)end
local function cO(cP,cQ)
local cR,cS,cT=cP.Own,nil,nil
cR:Mount(function()
local cU=b("Frame",{Name="Columns",BackgroundTransparency=1,Size=d(1,0,0,0),AutomaticSize=aB.Y,LayoutOrder=2},not cP.ParentTab and cP.Frame or nil)
local function cV(cW)
local cX=b("Frame",{Name=cW,BackgroundTransparency=1,AutomaticSize=aB.Y},cU)
b("UIListLayout",{Padding=ao(0,g.ColumnGap),SortOrder=Enum.SortOrder.LayoutOrder},cX)
return cX end
cS,cT=cV"Left",cV"Right"
cP.Columns,cP.Left,cP.Right,cP.Sides=cU,cS,cT,{cS,cT}
i.ArrangeColumns(cP)end)
cP.Groupboxes={}
local function cU(cV)
local cW=cV==2 or al(cV)=="string"and cV:lower()=="right"
return function()
return cW and cT or cS end end
local function cV(cW,cX,cY,cZ,c_,c0)
return{Side=cW,Name=cX,IconName=cY,Visible=cZ,Collapsed=c_,DisableCollapsing=c0}end
function cP:AddGroupbox(cW)
local cX=cB(i,cR,cU(cW.Side),cP:NextOrder(),cW,cP.Groupboxes)
cQ(cX.Name,cX)
return cX end
function cP:AddLeftGroupbox(...)
return cP:AddGroupbox(cV(1,...))end
function cP:AddRightGroupbox(...)
return cP:AddGroupbox(cV(2,...))end
function cP:AddTabbox(cW)
cW=cW or{}
local cX=b4(i,cR,cU(cW.Side),cP:NextOrder(),cW)
local cY=cQ(cW.Name or"Tabbox",cX)
if cW.Name then
return cX end
local cZ,c_=cX.AddTab,cX.Relist
local function c0()
local c1={}
for c2,c3 in ab(cX.Tabs)do
if c3.Visible then
aj(c1,c3.Name)end end
cY.Title=table.concat(c1," / ")
if cY.Label then
cY.Label.Text=cY.Title end end
function cX.Relist()
c0()
c_()end
function cX:AddTab(...)
local c1,c2=cZ(cX,...)
c0()
return c1,c2 end
return cX end
function cP:AddLeftTabbox(cW)
return cP:AddTabbox{Side=1,Name=cW}end
function cP:AddRightTabbox(cW)
return cP:AddTabbox{Side=2,Name=cW}end
local cW,cX
local function cY(cZ)
local function c_()
return if cW.IsNormal then bq()else aa.Warning end
if not cX then
if cZ.Visible==false then
return end
local c0=b("Frame",{Name="WarningBox",Size=d(1,0,0,0),AutomaticSize=aB.Y,LayoutOrder=1,Visible=false},cP.Frame)
f(bE(c0,g.CardRadius),{Color=c_,Transparency=function()
return.6 end})
local c1=b("Frame",{BackgroundTransparency=1,Size=d(1,0,0,0),AutomaticSize=aB.Y},c0)
b("UIPadding",{PaddingTop=ao(0,11),PaddingBottom=ao(0,12),PaddingLeft=ao(0,52),PaddingRight=ao(0,14)},c1)
a0(c1,2)
local c2=f(b("Frame",{Name="Tile",BackgroundTransparency=.8,Position=c(12,12),Size=c(28,28),ZIndex=3},c0),{BackgroundColor3=c_})
an(c2,8)
cX={Box=c0,Tile=c2}
cX.Title=f(at(c1,{TextSize=14,Size=d(1,0,0,18),LayoutOrder=1}),{TextColor3="TextPrimary"})
cX.Text=f(at(c1,{FontFace=ay,TextSize=13,RichText=true,TextWrapped=true,TextTruncate=aJ.None,TextYAlignment=Enum.TextYAlignment.Top,Size=d(1,0,0,0),AutomaticSize=aB.Y,LayoutOrder=2}),{TextColor3="TextSecondary"})end
local c0=if cZ.IsNormal then"info"else"triangle-alert"
if cX.Name~=c0 then
cX.Name=c0
if cX.Sign then
cX.Sign:Destroy()end
cX.Sign=aG(cX.Tile,c0,nil,17,4)
if cX.Sign then
cX.Sign.Position=ag(.5,.5)
f(cX.Sign,{ImageColor3=c_})else
cX.Sign=f(at(cX.Tile,{Text=cZ.IsNormal and"i"or"!",TextSize=15,TextXAlignment=aq.Center,Size=ag(1,1),ZIndex=4}),{TextColor3=c_})end
cX.Tile.BackgroundColor3=c_()
cX.Box:FindFirstChildOfClass"UIStroke".Color=c_()end
cX.Box.Visible=cZ.Visible~=false
cX.Title.Text=cZ.Title or"Notice"
cX.Text.Text=cZ.Text or""end
function cP:UpdateWarningBox(cZ)
local c_=cW~=nil
cW=aZ(cW or{},cZ)
cW.Visible=(cZ or{}).Visible
if cR.Built then
cY(cW)elseif not c_ then
cR:Mount(function()
cY(cW)end)end end
function cP:SelectSection(cZ)
for c_,c0 in ab(cP.Sections)do
if c0.Name==cZ then
cR:Build()
return cP:_select(c0)end end end end
local function cP(cQ,...)
local cR=_(...)
local cS,cT,cU=ar(cR.Name or"Tab"),cR.Icon,cR.Description
i.EndTabDrag()
local cV=bJ(i)
cV.Name=cS
local cW=be(i,cV)
cV.Owner,cW.Own=cW,cV
cW.Name,cW.Description=cS,cU
cW.Sections,cW.Open,cW.EffectToken,cW.SlotY={},false,0,0
local cX=not cQ and cR.SubTabs==true
local function cY()
return j.ActiveTab==cW end
local cZ=b("Frame",{Name="Tab_"..cS,AnchorPoint=ad(.5,0),BackgroundTransparency=1,Size=d(1,0,0,g.TabHeight),ZIndex=10},k)
local c_=f(b("TextButton",{Name="Button",BackgroundTransparency=1,Size=d(1,0,0,g.TabHeight),ZIndex=10},cZ),{BackgroundColor3="LensTint"})
an(c_,g.TabRadius)
local function c0()
return cY()and aO()or aa.Glyph end
cW.IconImage=aG(c_,cT,cS,g.IconSize+2,11)
if cW.IconImage then
cW.IconImage.Position=d(0,g.RailX,.5,0)
f(cW.IconImage,{ImageColor3=c0})
cW.Mark,cW.MarkColor=cW.IconImage,"ImageColor3"else
cW.MarkTile=f(b("Frame",{Name="Icon",AnchorPoint=ad(.5,.5),Position=d(0,g.RailX,.5,0),Size=c(22,22),ZIndex=11},c_),{BackgroundColor3="LensTint",BackgroundTransparency=function()
return cY()and 1 or.9 end})
an(cW.MarkTile,7)
cW.Mark,cW.MarkColor=f(at(cW.MarkTile,{Text=a.Initial(cS),TextSize=12,TextXAlignment=aq.Center,TextTruncate=aJ.None,Size=ag(1,1),ZIndex=12},true),{TextColor3=c0}),"TextColor3"end
cW.Label=f(at(c_,{Name="Label",Text=cS,TextSize=14,Position=c(g.LabelX,0),Size=d(1,-(g.LabelX+28),1,0),ZIndex=11}),{TextColor3=function()
return cY()and aa.TextPrimary or aa.TextSecondary end,FontFace=function()
return cY()and aC.Bold or aC.Medium end})
cW.Fold,cW.Chevron,cW.ChevronParts,cW.ChevronColor=b3(c_,11,function()
return cY()and aa.TextSecondary or aa.TextMuted end)
cW.Chevron.Visible=false
local c1=b("Frame",{Name="Drawer",BackgroundTransparency=1,ClipsDescendants=true,Position=c(0,g.TabHeight),Size=d(1,0,0,0),ZIndex=10},cZ)
cW.Entry,cW.Button,cW.Drawer=cZ,c_,c1
local c2,c3
local c4,c5=0,nil
function cW:_info(c6,c7)
cV:Build()
if not c6 then
local c8=cW.ActiveSubTab
c6,c7=cW.Name,c8 and c8.Description or cW.Description end
local c8=cW.PageTitle
local c9=c7 and c7~=""
c8.Text=c6
if i.Phone then
return i.PlaceTitle(cW)end
c8.Position=c(g.PagePadding+4,c9 and 9 or 0)
c8.Size=d(1,-(g.PagePadding+g.HeaderReserve),0,c9 and 24 or g.PageHeaderHeight)
if c9 and not c5 then
c5=f(at(c8.Parent,{FontFace=ay,TextSize=12,Position=c(g.PagePadding+4,33),Size=d(1,-(g.PagePadding+g.HeaderReserve),0,16),ZIndex=6}),{TextColor3="TextMuted"})end
if c5 then
c5.Text=c9 and c7 or""end end
cV:Mount(function()
c2=b("Frame",{Name="Page_"..cS,BackgroundTransparency=1,Size=ag(1,1),Visible=j.ActiveTab==cW,ZIndex=5})
local c6=b("Frame",{Name="Header",BackgroundTransparency=1,Active=true,Size=d(1,0,0,g.PageHeaderHeight),ZIndex=5},c2)
i:BindDrag(c6)
cW.PageTitle=f(at(c6,{Name="Title",TextSize=20,ZIndex=6}),{TextColor3="TextPrimary"})
cW:_info()
cW.Page=c2
if cQ=="Custom"then
cW.Container=b("Frame",{BackgroundTransparency=1,Position=c(0,g.PageHeaderHeight),Size=d(1,0,1,-g.PageHeaderHeight),ZIndex=5},c2)
return end
c3=b("ScrollingFrame",{Name="Scroller",BackgroundTransparency=1,Position=c(0,g.PageHeaderHeight),Size=d(1,-4,1,-g.PageHeaderHeight),CanvasSize=d(),AutomaticCanvasSize=aB.Y,ScrollBarThickness=3,ScrollBarImageTransparency=.6,ScrollingDirection=aX.Y,ZIndex=5},c2)
f(c3,{ScrollBarImageColor3="Glyph"})
b("UIPadding",{PaddingTop=ao(0,2),PaddingBottom=ao(0,i.Phone and g.PagePadding or 2),PaddingLeft=ao(0,g.PagePadding),PaddingRight=ao(0,g.PagePadding-4)},c3)
b("UIListLayout",{Padding=ao(0,g.ColumnGap),SortOrder=Enum.SortOrder.LayoutOrder},c3)
cW.Scroller,cW.Frame,cW.Container=c3,c3,c2
if cQ then
local c7=aA.NewCard(c3,"KeyCard",2)
cW.Frame,cW.Container=c7,c7 end
if cQ or cX then
return end
c3:GetPropertyChangedSignal"CanvasPosition":Connect(function()
if os.clock()<c4 or#cW.Sections==0 then
return end
local c7,c8=c3.AbsolutePosition.Y,n.Scale
local c9=cW.Sections[1]
local da=c9.Box.Card.AbsolutePosition.Y
for db,dc in ab(cW.Sections)do
local dd=if dc==cW.Sections[1]then da else dc.Box.Card.AbsolutePosition.Y
if(dd-c7)/c8<=48 and dd>=da then
c9,da=dc,dd end end
Q(cW,c9,false)end)end)
cV.Attach=function()
c2.Parent=l end
local function c6(c7)
ac(c3,h.Move,{CanvasPosition=ad(0,af(c3.CanvasPosition.Y+c7,0,ae(0,c3.AbsoluteCanvasSize.Y-c3.AbsoluteSize.Y)))})end
local function c7(c8)
c4=os.clock()+h.Move.Time+.05
c6(c8.Box.Card.AbsolutePosition.Y-c3.AbsolutePosition.Y-2*n.Scale)end
function cW:_reveal(c8,c9)
if not c8 or not c3 then
return end
local da,db=c8.AbsolutePosition.Y-c3.AbsolutePosition.Y,c3.AbsoluteSize.Y
if da<0 or da+c8.AbsoluteSize.Y>db then
c6(da-db*.3)end
if not c9 then
return end
local dc=b("Frame",{Name="Mark",BackgroundTransparency=1,Position=c(-6,-3),Size=d(1,12,1,6),ZIndex=9},c8)
an(dc,8)
local dd=f(b("UIStroke",{Thickness=1.5,Transparency=1},dc),{Color="Accent"})
ac(dd,h.Enter,{Transparency=.1})
aw(1.2,function()
ac(dd,h.Move,{Transparency=1})end)
aw(1.2+h.Move.Time,function()
dc:Destroy()end)end
function cW:Show()
if p or cW.Destroyed then
return end
i.Beside(true)
i:HideTooltip()
if j.ActiveTab==cW then
if#cW.Sections>0 and not i.Flat then
if cW.Open then
N(cW)else
M(cW)end
K(true)end
return end
local c8=j.ActiveTab
aL.Release()
if c8 and rawget(c8,"Scroller")then
c8.Tall=g.PageHeaderHeight+c8.Scroller.AbsoluteCanvasSize.Y/n.Scale+10 end
cV:Open()
if cW.ActiveSubTab then
cW.ActiveSubTab.Own:Open()end
j.ActiveTab=cW
au"Tab"
for c9,da in ab(j.Tabs)do
if da~=cW and da.Open then
N(da)end end
if c8 then
cL(c8)end
y()
P(c8 and c8.Host.Built and c8 or nil,cW,c8 and table.find(q,cW)<table.find(q,c8)and-1 or 1)
c2.Visible=true
if#cW.Sections>0 and not i.Flat then
M(cW)end
K(true)
if c8 then
L(c8)end
L(cW)end
function cW:Hide()
if not cY()then
return end
i.Beside(true)
cL(cW)
j.ActiveTab=nil
if c2 then
c2.Visible=false end
aL.Release()
if cW.Open then
N(cW)end
cN()
L(cW)
cM()end
function cW:Update()
local c8=not cW.Off
if c8==cW.Visible and c8 then
return end
i.EndTabDrag()
cW.Visible,cZ.Visible=c8,c8
if not c8 then
cW:Hide()
O:Finish()end
if cW.Destroyed then
aH(q,cW)
if e.Tabs[cS]==cW then
e.Tabs[cS]=nil end end
cN()
cM()end
function cW:SetOrder(c8)
i.EndTabDrag()
s(q,cW,c8)
cN()end
cW:SetTooltip(cR.Tooltip)
c_.MouseEnter:Connect(function()
if j.ActiveTab~=cW and not p then
ac(c_,h.Hover,{BackgroundTransparency=.94})
ac(cW.Label,h.Hover,{TextColor3=aa.TextPrimary})end end)
c_.MouseLeave:Connect(function()
if p and p.tab==cW then
return end
ac(c_,h.Leave,{BackgroundTransparency=1})
if j.ActiveTab~=cW then
ac(cW.Label,h.Leave,{TextColor3=aa.TextSecondary})end
x:SetPressed(false)end)
c_.MouseButton1Down:Connect(function()
if j.ActiveTab==cW and not p then
x:SetPressed(true)end
cV:Build()end)
c_.MouseButton1Up:Connect(function()
x:SetPressed(false)end)
c_.MouseButton1Click:Connect(function()
if cW.SuppressClick then
cW.SuppressClick=false
return end
cW:Show()end)
c_.InputBegan:Connect(function(c8)
if not aP(c8)or p then
return end
cW.SuppressClick=false
local c9,da=c8.UserInputType==aI.Touch,c8.Position
local db,dc,dd=false,false,nil
local function de()
if p or dc or e.Unloaded or#j.Tabs<2 or not cW.Visible then
return end
db,cW.SuppressClick=true,true
W(cW)end
if c9 then
dd=aw(g.DragHold,de)end
aV(c8,function(df)
local dg=df-da
if not db and not dc and dg.Magnitude>=g.DragSlop then
if c9 then
dc=true else
de()end end
if not db or not p or p.releasing then
return end
p.dx,p.dy=dg.X/n.Scale,dg.Y/n.Scale
am.Wake(V)end,function(df,dg)
if dd then
pcall(task.cancel,dd)end
if not db or not p then
return end
local dh=p.slot==p.slot0 and os.clock()-p.began<.25
X(dh,df,dg)
if dh and not dg then
cW:Show()end end)end)
local function c8(c9)
local da=b("TextButton",{Name="Sub_"..c9.Name,BackgroundTransparency=1,Position=c(0,g.DrawerPadTop+(c9.Index-1)*g.SubHeight),Size=d(1,0,0,g.SubHeight),ZIndex=11},c1)
c9.Label=f(at(da,{Name="Label",Text=c9.Title,FontFace=ay,TextSize=13,TextTransparency=cW.Open and 0 or 1,Position=c(g.LabelX,0),Size=d(1,-(g.LabelX+8),1,0),ZIndex=12}),{TextColor3=function()
return cW.ActiveSection==c9 and aa.TextPrimary or aa.TextMuted end})
da.MouseEnter:Connect(function()
if cW.ActiveSection~=c9 then
ac(c9.Label,h.Hover,{TextColor3=aa.TextSecondary})end end)
da.MouseLeave:Connect(function()
if cW.ActiveSection~=c9 then
ac(c9.Label,h.Leave,{TextColor3=aa.TextMuted})end end)
da.MouseButton1Click:Connect(function()
Q(cW,c9,false)
c7(c9)end)end
local function c9()
local da=b("Frame",{Name="Bead",BackgroundTransparency=1,Position=c(g.LabelX-12,0),Size=d(1,12-g.LabelX,0,g.BeadHeight),ZIndex=11},c1)
local db=bc(da,8,11)
f(db,{BackgroundTransparency=function()
return cW.Open and t()or 1 end})
return da,db end
function cW.BuildDrawer()
if cW.Bead then
return end
local da,db=c9()
cW.BeadBody=db
cW.Bead=bG(da,cW.BeadBody,bY.Bead)
for dc,dd in ab(cW.Sections)do
c8(dd)end
if cW.ActiveSection then
cW.Bead:SetTarget(E(cW.ActiveSection.Index))
cW.Bead:Snap()end end
local da={}
local function db()
if cW.Destroyed then
return end
local dc={}
for dd,de in ab(da)do
if de.Box.Visible then
aj(dc,de)
de.Index=#dc end end
cW.Sections=dc
if not table.find(dc,cW.ActiveSection)then
cW.ActiveSection=dc[1]end
cW.Chevron.Visible=#dc>0 and not i.Flat
if cW.Bead then
c1:ClearAllChildren()
cW.Bead=nil
if cW.Open then
cW.BuildDrawer()end end
if i.Shape~="up"then
K(true)end end
local function dc(dd,de)
local df=#cW.Sections+1
local dg={Name=dd,Title=dd,Index=df,Box=de}
aj(da,dg)
cW:Hold(de)
function de.Relist()
if de.Destroyed then
aH(da,dg)end
db()end
if not de.Visible then
return dg end
aj(cW.Sections,dg)
if df==1 then
cW.Chevron.Visible=not i.Flat end
if not cW.ActiveSection then
cW.ActiveSection=dg end
if cW.Bead then
c8(dg)end
if j.ActiveTab==cW and not cW.Open and not i.Flat then
cW.Open=true
cW.BuildDrawer()
cW.Fold(true)
cW.BeadBody.BackgroundTransparency=t()
for dh,di in ab(cW.Sections)do
di.Label.TextTransparency=0 end end
if i.Shape~="up"then
K(false)end
return dg end
function cW:_select(dd)
Q(cW,dd,false)
c7(dd)end
if cQ=="Key"then
function cW:AddKeyBox(dd)
local de={}
local df=cW:AddInput(de,{Placeholder="Key"})
e.Options[de]=nil
cW:AddButton("Execute",function()
dd(df.Value)end)end elseif cX then
local dd=b4(i,cV,function()
return c3 end,2,{},true)
cV:Mount(function()
dd.Track.Position,dd.Track.Size=c(g.PagePadding,g.PageHeaderHeight+2),d(1,-g.PagePadding*2,0,30)
dd.Track.Parent=c2
c3.Position,c3.Size=c(0,g.PageHeaderHeight+44),d(1,-4,1,-g.PageHeaderHeight-44)end)
cW:Hold(dd)
cW.SubTabs=dd.Tabs
function dd.Opened(de,df)
if df then
df.Own.Scope.hidden=true end
cW.ActiveSubTab=de
if cW.Destroyed then
return end
if de and not cV.Scope.hidden then
de.Own:Open()end
if not cV.Built then
return end
c3.CanvasPosition=Vector2.zero
cW:_info()end
function cW:AddSubTab(...)
local de,df=_(...),bJ(i)
local dg=dd:AddTab(de.Name or"Tab",de.Icon)
df.Name,df.Owner=cS.."/"..dg.Name,cW
dg.Own,dg.ParentTab,dg.Sections,dg.Description=df,cW,{},de.Description
function df.Attach()
dg.Columns.Parent,dg.Scroller=dg.Frame,c3
dg.Frame.UIListLayout.Padding=ao(0,g.ColumnGap)end
cO(dg,function(dh,di)
local dj={Name=dh,Title=dh,Box=di}
di.Within=dg
dg:Hold(di)
aj(dg.Sections,dj)
function di.Relist()
if di.Destroyed then
aH(dg.Sections,dj)end end
return dj end)
function dg:_select(dh)
dg:Show()
c7(dh)end
local dh=dg.Show
function dg:Show()
dh()
if not cY()then
cW:Show()end end
function dg:SetOrder(di)
s(dd.Tabs,dg,di)
dd.Arrange()end
dg:SetOrder(tonumber(de.Order)or#dd.Tabs)
dg:SetTooltip(de.Tooltip)
if dd.ActiveTab==dg then
cW.ActiveSubTab,df.Scope.hidden=dg,cV.Scope.hidden
if not df.Scope.hidden then
df:Schedule()end
if de.Description and cV.Built then
cW:_info()end end
return dg end elseif not cQ then
cO(cW,dc)end
cW.Mover=F(cW)
X(true)
s(q,cW,tonumber(cR.Order)or#q+1)
j.Tabs=r()
e.Tabs[cS]=cW
Z()
if not j.ActiveTab then
j.ActiveTab=cW
cV.Scope.hidden=false
cV:Schedule()
y()end
if i.Shape=="up"then
i.DressTab(cW)end
if i.Slim then
i.SlimTabs()end
K(false)
L(cW,true)
return cW end
function j:AddTab(...)
return cP(nil,...)end
function j:AddKeyTab(...)
return cP("Key",...)end
function j:AddCustomTab(...)
local cQ=cP("Custom",...)
return cQ.Container,cQ end
function j:ShowTabInfo(cQ,cR)
if j.ActiveTab then
j.ActiveTab:_info(ar(cQ),cR)end end
function j:HideTabInfo()
if j.ActiveTab then
j.ActiveTab:_info()end end
function i.SlimTabs()
i.EndTabDrag()
if w then
w.Visible=not i.Slim end
for cQ,cR in ab(q)do
if cR.Open==i.Slim then
if cR.Open then
N(cR)elseif cR==j.ActiveTab and#cR.Sections>0 then
M(cR)end end
cR.Label.Visible=not i.Slim
cR.Chevron.Visible=not i.Flat and#cR.Sections>0
cR:SetTooltip(cR.Tooltip)end
K(false)end
function i.DressTab(cQ)
local cR=i.Shape=="up"
local cS,cT=cQ.Button:FindFirstChild"Icon",cQ.Label
cQ.Button.Size=cR and ag(1,1)or d(1,0,0,g.TabHeight)
if cS then
cS.Position=cR and d(.5,0,0,19)or d(0,g.RailX,.5,0)end
bo[cT],cT.TextSize=nil,cR and 11 or 14
if not cR then
a9(cT)end
cT.TextXAlignment=cR and aq.Center or aq.Left
cT.Position=cR and c(1,35)or c(g.LabelX,0)
cT.Size=cR and d(1,-2,0,15)or d(1,-(g.LabelX+20),1,0)
if not cR then
cQ.Entry.AnchorPoint=ad(.5,0)end end
function i.ArrangeColumns(cQ)
local cR=cQ.Columns
if not cR then
return end
local cS,cT=i.Shape=="up",cR:FindFirstChildOfClass"UIListLayout"
if cS and not cT then
b("UIListLayout",{Padding=ao(0,g.ColumnGap),SortOrder=Enum.SortOrder.LayoutOrder},cR)elseif cT and not cS then
cT:Destroy()end
for cU,cV in ab{"Left","Right"}do
local cW=cR[cV]
if cS then
cW.LayoutOrder=cU end
cW.Size=cS and ag(1,0)or d(.5,-g.ColumnGap/2,0,0)
cW.Position=cS and d()or d(cU==1 and 0 or.5,cU==1 and 0 or g.ColumnGap/2,0,0)end end
function i.PlaceTitle(cQ)
local cR=g.PagePadding+4+(i.TitleIndent or 0)
cQ.PageTitle.Position=c(cR,0)
cQ.PageTitle.Size=d(1,-(cR+g.HeaderReserve),0,g.PageHeaderHeight)end
function i.ArrangeTabs()
if p then
i.EndTabDrag()end
local cQ=i.Shape=="up"
y()
if H then
H.Visible=cQ end
for cR,cS in ab(q)do
i.DressTab(cS)
cS.Mover:Fresh()
if rawget(cS,"Columns")then
i.ArrangeColumns(cS)end
for cT,cU in ab(cS.SubTabs or{})do
if rawget(cU,"Columns")then
i.ArrangeColumns(cU)end end
if rawget(cS,"PageTitle")then
i.PlaceTitle(cS)end end
K(false)end
function j:GetTabOrder()
local cQ={}
for cR,cS in ab(q)do
cQ[cR]=cS.Name end
return cQ end
function j:SetTabOrder(cQ)
j.Ordered=true
j:_order(cQ)end
function j:_order(cQ)
X(true)
local cR={}
for cS,cT in ab(cQ)do
for cU,cV in ab(q)do
if cV.Name==cT then
aH(q,cV)
aj(cR,cV)
break end end end
for cS,cT in ab(q)do
aj(cR,cT)end
q=cR
cN()end end
do
local i={Tuck={Length=62,Depth=9,Radius=5,Join=9},Rest={Length=104,Depth=40,Radius=15,Join=13},ListWidth=188,ListHead=44,ListFoot=42,ListRow=34,ListRadius=18,ListJoin=16,FloatHeight=42,Magnet=72,Catch=30,Pull=74,TuckAfter=4}
local j={Tuck={Length=66,Depth=11,Radius=6,Join=10},Rest={Length=110,Depth=44,Radius=16,Join=14},ListWidth=196,ListHead=46,ListFoot=38,ListRow=44,ListRadius=18,ListJoin=16,FloatHeight=46,Magnet=72,Catch=34,Pull=84,TuckAfter=4}
local k,l,m,n=bk,bb,bD,a_
local o={"Top","Right","Bottom","Left"}
local p=at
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
local F=b("ScreenGui",{Name="FishyUIPill",ResetOnSpawn=false,IgnoreGuiInset=true,ScreenInsets=Enum.ScreenInsets.None,ClipToDeviceSafeArea=false,ZIndexBehavior=Enum.ZIndexBehavior.Sibling,DisplayOrder=s.ScreenGui.DisplayOrder+1},nil)
local G=1
local H=b("UIScale",{},b("Frame",{Name="Scaled",BackgroundTransparency=1},F))
local I=b("Frame",{Name="Bubble",BackgroundTransparency=1,Visible=false},H.Parent)
local J=bB(I,17,"ShadowTransparency",1)
local K=b("Frame",{Name="Body",BackgroundColor3=as(1,1,1),Size=ag(1,1),ZIndex=2},I)
local L=aM()
local M=an(K,z.Rest.Radius)
f(b("UIGradient",{Rotation=90},K),{Color=b1})
local N=bA(K,z.Rest.Radius,.8,3)
local O=f(b("UIStroke",{Transparency=br()},K),{Color="Rim"})
local P={}
for Q=1,2 do
P[Q]=bR(I,3)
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
local cL=_.Column<(W or 0)
local cM,cN=if cL then az.StrengthColor(W)else aa.Glyph,cL and 0 or.65
if Y then
ac(_.Frame,h.Leave,{BackgroundColor3=cM,BackgroundTransparency=cN})else
_.Frame.BackgroundColor3,_.Frame.BackgroundTransparency=cM,cN end end end
return U,function(Y,Z)
if Y==W and not Z then
return end
local _=W~=nil and not Z
W=Y
X(_)end end
local T=b("Frame",{Name="Face",BackgroundTransparency=1,AnchorPoint=ad(.5,.5),Position=ag(.5,.5),Size=ag(1,1),ZIndex=5},R)
local U=bF(T,5,28,28)
local V=f(b("ImageLabel",{Name="Icon",BackgroundTransparency=1,AnchorPoint=ad(.5,.5),Position=ag(.5,.5),Size=c(18,18),ScaleType=Enum.ScaleType.Fit,ZIndex=6},U),{ImageColor3=aO})
local W=f(t(U,{Name="Letter",TextSize=14,Size=ag(1,1),TextXAlignment=aq.Center,ZIndex=6}),{TextColor3=aO})
local X=b("Frame",{Name="Stats",BackgroundTransparency=1,AnchorPoint=ad(.5,.5),Position=ag(.5,.5),Size=ag(1,1),ZIndex=5},T)
local Y,Z=S(X)
local _=f(t(X,{Name="Ping",Text="--",TextSize=13,AnchorPoint=ad(.5,.5),Size=c(36,16),TextXAlignment=aq.Center,TextTruncate=aJ.None,ZIndex=5}),{TextColor3="TextPrimary"})
local cL=f(t(T,{Name="Label",Text=y,TextSize=14,AnchorPoint=ad(0,.5),Position=d(0,45,.5,0),Size=d(1,-116,0,20),Visible=false,ZIndex=5}),{TextColor3="TextPrimary"})
local cM,cN
local function cO()
cM=ai(180,math.ceil(aD(y,14,av.GothamBold)/a2()*1.06)+4)
cN=45+cM+14+11+8+34+8 end
cO()
local cP=b("Frame",{Name="Sliver",BackgroundTransparency=1,Position=ag(.5,.5),Visible=false,ZIndex=5},R)
local cQ={}
local function cR(cS,cT,cU)
cQ[cS]={Frame=cT,Scale=b("UIScale",{Scale=cU},cT),Small=cU,On=false,Token=0}end
cR("Full",T,0)
cR("Stats",X,0)
cR("Tuck",cP,0)
local function cS(cT,cU,cV,cW)
local cX=cQ[cT]
if not cX or cU==cX.On then
return end
cX.On=cU
cX.Token+=1
local cY=cX.Token
if cW or not I.Visible then
if cX.Tween then
cX.Tween:Cancel()end
cX.Scale.Scale,cX.Frame.Visible=cU and 1 or cX.Small,cU elseif not cU then
cX.Tween=ac(cX.Scale,h.Press,{Scale=cX.Small})
aw(h.Press.Time,function()
if cY==cX.Token then
cX.Frame.Visible=false end end)else
aw(cV and h.Press.Time or 0,function()
if cY~=cX.Token then
return end
cX.Frame.Visible=true
cX.Tween=ac(cX.Scale,h.Enter,{Scale=1})end)end end
local cT={}
for cU=1,3 do
cT[cU]=b("Frame",{AnchorPoint=ad(.5,.5),Size=c(3,3),ZIndex=5},cP)
an(cT[cU],1)end
local cU=b("TextButton",{Name="Hitbox",BackgroundTransparency=1,ZIndex=6},I)
local cV
local function cW(cX)
local cY=az.Strength(az.Ping)
local cZ=az.Ping and ar(ah(az.Ping+.5))or"--"
if E.mode=="Tuck"then
if cY~=E.sliverShown or cX then
E.sliverShown=cY
for c_,c0 in ab(cT)do
c0.BackgroundColor3=if c_<=ae(1,cY)then az.StrengthColor(cY)else aa.Glyph
c0.BackgroundTransparency=c_<=ae(1,cY)and 0 or.6 end end
return end
Z(cY,cX)
if _.Text~=cZ then
_.Text=cZ end
if cV and E.mode=="List"then
cV.Refresh(cY,cZ,cX)end end
f(cP,{BackgroundColor3=function()
task.defer(function()
if not e.Unloaded and I.Visible then
cW(true)end end)
return bq()end})
local cX,cY=ad(1,1),{0,0,0,0}
local function cZ()
G=a.ScaleFor(z.ListWidth+24,260)
H.Scale=G
cX=F.AbsoluteSize
local c_,c0=s.ScreenGui.AbsolutePosition,F.AbsolutePosition
local c1=c0+cX-(c_+s.ScreenGui.AbsoluteSize)
cY={c_.Y-c0.Y-10,c1.X-10,c1.Y-10,c_.X-c0.X-10}
for c2,c3 in ab(cY)do
cY[c2]=ae(0,c3/G)end
cX/=G end
local function c_(c0)
return if c0%2==1 then cX.X else cX.Y end
local function c0(c1)
if c1==k then
return 0 end
if c1==l then
return cX.X end
if c1==m then
return cX.X+cX.Y end
return cX.X*2+cX.Y end
local function c1()
return(cX.X+cX.Y)*2 end
local function c2(c3)
c3=c3%c1()
for c4=n,l,-1 do
if c3>=c0(c4)then
return c4,c3-c0(c4)end end
return k,c3 end
local function c3(c4)
local c5,c6=af(c4.X,0,cX.X),af(c4.Y,0,cX.Y)
local c7={c6,cX.X-c5,cX.Y-c6,c5}
local c8=k
for c9=2,4 do
if c7[c9]<c7[c8]then
c8=c9 end end
local c9=({c5,c6,cX.X-c5,cX.Y-c6})[c8]
return c0(c8)+c9,c7[c8],c8 end
local function c4(c5,c6)
local c7=c1()
return c5+ah((c6-c5)/c7+.5)*c7 end
local function c5(c6)
local c7,c8=c2(c6)
local c9=c_(c7)
local da=z.Rest.Length/2+z.Rest.Join+12
local db,dc=da,c9-da
if e.IsMobile then
if c7==l then
dc=ai(dc,c9*.56)end
if c7==n then
db=ae(db,c9*.44)end
if c7==m then
db,dc=ae(db,c9*.36),ai(dc,c9*.64)end end
if db>dc then
db,dc=c9/2,c9/2 end
return c6+af(c8,db,dc)-c8 end
local function c6(c7,c8,c9,da)
if c7==k then
return c8,0,c9,da end
if c7==l then
return cX.X-da,c8,cX.X,c9 end
if c7==m then
return cX.X-c9,cX.Y-da,cX.X-c8,cX.Y end
return 0,cX.Y-c9,da,cX.Y-c8 end
local function c7(c8,c9,da)
local db,dc=c2(c8)
local dd=c_(db)
local de=dc+c9/2-dd
if de<=0 then
de=dc+c9/2
if de>=c9 then
return c6(db,dc-c9/2,dc+c9/2,da+cY[db])end
db=(db-2)%4+1 end
local df=af(de/c9,0,1)
local dg,dh=da+(c9-da)*(1-df)^1.45,da+(c9-da)*df^1.45
local di=db%4+1
local dj,dk=dg+cY[di],dh+cY[db]
if db==k then
return cX.X-dj,0,cX.X,dk end
if db==l then
return cX.X-dk,cX.Y-dj,cX.X,cX.Y end
if db==m then
return 0,cX.Y-dk,dj,cX.Y end
return 0,0,dk,dj end
local function c8()
local c9=ae(1,#u.Tabs)*z.ListRow
return ai(z.ListHead+c9+z.ListFoot,cX.Y-2*z.ListJoin-16)end
local c9={0,0,0,0}
local da,db={0,0,0,0},{0,0,0,0}
local dc,dd,de=0,0,0
local function df()
local dg=E.mode
if dg=="Window"then
local dh
db[1],db[2],db[3],db[4],dh=s.PillWindowRect(F,G)
dd,de=e.CornerRadius*dh,0
return end
if not E.docked then
local dh,di=cN,z.FloatHeight
if dg=="List"then
dh,di=z.ListWidth,c8()end
local dj=af(E.at.X,dh/2+6,ae(dh/2+6,cX.X-dh/2-6))
local dk=af(E.at.Y,di/2+6,ae(di/2+6,cX.Y-di/2-6))
db[1],db[2],db[3],db[4]=dj-dh/2,dk-di/2,dj+dh/2,dk+di/2
dd,de=dg=="List"and z.ListRadius or z.Rest.Radius,0
return end
local dh,di=c2(E.s)
if dg=="List"then
local dj=dh%2==1
local dk,dl=dj and z.ListWidth or c8(),dj and c8()or z.ListWidth
local dm=dk/2
local dn=c_(dh)
di=af(di,dm+z.ListJoin+4,ae(dm+z.ListJoin+4,dn-dm-z.ListJoin-4))
db[1],db[2],db[3],db[4]=c6(dh,di-dm,di+dm,dl+cY[dh])
dd,de=z.ListRadius,z.ListJoin
return end
local dj=dg=="Tuck"and z.Tuck or z.Rest
local dk,dl=dj.Depth,dj.Length
if dg=="Drag"then
dk+=af((E.pull or 0)*.42,0,26)elseif dg=="Rest"then
dk+=(E.near and 4 or 0)-(E.press and 3 or 0)end
db[1],db[2],db[3],db[4]=c7(E.s,dl,dk)
local dm=ai(di,c_(dh)-di)
local dn=dg=="Drag"and af(1-dm/(dl*.55),0,1)or 0
E.corner=dn>0
dd,de=dj.Radius+(dk*.8-dj.Radius)*dn,dj.Join+9*dn end
local dg
local dh
local function di(dj)
df()
local dk,dl,dm,dn=db[1],db[2],db[3],db[4]
dj()
df()
c9[1]+=db[1]-dk
c9[2]+=db[2]-dl
c9[3]+=db[3]-dm
c9[4]+=db[4]-dn end
local dj=false
E.Whole=true
function E:Step(dk)
if self.mode=="Hidden"then
self.s,self.sSpeed=self.sGoal,0
return false end
local dl=false
local dm,dn=self.s-self.sGoal,dg and ax.Grip or self.glide or ax.Glide
if ak(dm)>.3 or ak(self.sSpeed)>4 then
di(function()
self.s,self.sSpeed=am.Solve(self.s,self.sSpeed,self.sGoal,dn,1,dk)end)
dl=true else
self.s,self.sSpeed=self.sGoal,0
df()end
if self.corner~=dj then
dj=self.corner
self.Layout()end
local dp=self.mode=="Window"
for dq=1,4 do
local dr=db[dq]-c9[dq]
if ak(dr)>.15 or ak(da[dq])>3 then
local ds=if dq<=2 then dr<0 else dr>0
c9[dq],da[dq]=am.Solve(c9[dq],da[dq],db[dq],ds and not dp and ax.Quick or ax.Move,1,dk)
dl=true else
c9[dq],da[dq]=db[dq],0 end end
if ak(dd-dc)>.1 then
dc+=(dd-dc)*(1-math.exp(-18*dk))
dl=true else
dc=dd end
for dq,dr in ab(P)do
local ds=dr.want or 0
if ak(ds-dr.size)>.2 then
dr.size+=(ds-dr.size)*(1-math.exp(-26*dk))
dl=true else
dr.size=ds end end
return dl end
local function dk(dl,dm,dn,dp,dq,dr,ds,dt,du,dv,dw)
local dx=dm*2+(dn and 1 or 0)
if dl.key~=dx then
dl.key,dl.size=dx,0 end
local dy,dz,dA
if dm==k then
dy,dz,dA=dn and cX.X-dr or dp,dn and-da[3]or da[1],ds elseif dm==l then
dy,dz,dA=dn and cX.Y-ds or dq,dn and-da[4]or da[2],cX.X-dp elseif dm==m then
dy,dz,dA=dn and dp or cX.X-dr,dn and da[1]or-da[3],cX.Y-dq else
dy,dz,dA=dn and dq or cX.Y-ds,dn and da[2]or-da[4],dr end
dl.want=af(ai(de+af(dz*.03,-5,16),dA-dt,dy),0,40)
if de==0 then
dl.want=0 end
local dB=ah(ai(dl.size,ae(0,dy))+.5)
dl.Place(L,dm,dn,dB,ae(dp,0)-du,ae(dq,0)-dv,ai(dr,cX.X)-du,ai(ds,cX.Y)-dv,dw)end
function E:Render()
local dl,dm,dn,dp=ah(c9[1]+.5),ah(c9[2]+.5),ah(c9[3]+.5),ah(c9[4]+.5)
dn,dp=ae(dn,dl+4),ae(dp,dm+4)
local dq=self.docked and self.mode~="Window"
local dr={dq and dm<=1,dq and dn>=cX.X-1,dq and dp>=cX.Y-1,dq and dl<=1}
local ds=ah(ai(dc,(dn-dl)/2,(dp-dm)/2)+.5)
local dt=ds+1
local du,dv=dr[n]and-dt or dl,dr[k]and-dt or dm
local dw,dx=dr[l]and cX.X+dt or dn,dr[m]and cX.Y+dt or dp
L(I,"Position",c(du,dv))
L(I,"Size",c(dw-du,dx-dv))
L(M,"CornerRadius",ao(0,ds))
L(N,"SliceScale",ae(ds,1)/g.SliceBaseRadius)
local dy=af(ds*1.3,12,28)
L(J,"SliceScale",dy/g.GlowRingInset)
L(J,"Size",d(1,dy*2,1,dy*2))
local dz,dA=(dr[n]and dt+cY[n]or 0),(dr[k]and dt+cY[k]or 0)
local dB,dC=(dr[l]and dt+cY[l]or 0),(dr[m]and dt+cY[m]or 0)
L(R,"Position",c(dz,dA))
L(R,"Size",d(1,-dz-dB,1,-dA-dC))
local dD={}
for dE=1,4 do
if dr[dE]then
dD[#dD+1]=dE end end
if#dD==0 or#dD>2 then
for dE,dF in ab(P)do
dF.want=0
L(dF.Clip,"Visible",false)
dF.key=nil end else
local dE,dF=dD[1],dD[2]or dD[1]
if dE==k and dF==n then
dE,dF=dF,dE end
dk(P[1],dE,false,dl,dm,dn,dp,ds,du,dv,dx-dv)
dk(P[2],dF,true,dl,dm,dn,dp,ds,du,dv,dx-dv)end
if self.opening then
self.opening(dl,dm,dn,dp)end
local dE=dh and self.mode~="Window"and ak(self.s-self.sGoal)<3 and ak(self.sSpeed)<40
for dF=1,4 do
dE=dE and ak(c9[dF]-db[dF])<2 end
if dE then
local dF=dh
dh=nil
task.defer(dF)end end
local function dl()
am.Wake(E)end
local dm,dn
local function dp(dq)
if dq then
pcall(task.cancel,dq)end end
local dq={}
local function dr(ds,dt,du)
if ds.Position==dt then
return end
if du and I.Visible then
dq[ds]=ac(ds,h.Hover,{Position=dt})else
if dq[ds]then
dq[ds]:Cancel()end
ds.Position=dt end end
local function ds()
local dt=E.mode
local du,dv,dw=dt=="List",dt=="Tuck",not E.docked
local dx=c2(E.s)
local dy=dw or dx%2==1
local dz=dt=="Drag"and not dw and E.corner
local dA=not du and not dv and dt~="Window"
local dB,dC=cQ.Full.On,cQ.Stats.On
local dD=dB or cQ.Tuck.On or cQ.List~=nil and cQ.List.On
if dv then
for dE,dF in ab(cT)do
L(dF,"Position",d(.5,dy and(dE-2)*7 or 0,.5,dy and 0 or(dE-2)*7))end elseif dA then
L(cL,"Visible",dw)
a.ShowTab(L,V,W,u.ActiveTab,y)
local dE,dF,dG
local dH=(z.Rest.Depth-z.Rest.Length)/2
if dz then
dE=ag(.5,.5)elseif dw then
dE,dF,dG=d(0,z.FloatHeight/2,.5,0),d(1,-56,.5,0),d(1,-26,.5,0)elseif dy then
dE,dF,dG=d(.5,dH,.5,0),d(.5,1,.5,0),d(.5,29,.5,0)else
dE,dF,dG=d(.5,0,.5,dH),d(.5,0,.5,5),d(.5,0,.5,29)end
dr(U,dE,dB)
if dF then
dr(Y,dF,dB and dC)
dr(_,dG,dB and dC)end
cS("Stats",not dz,false,not dB)end
cS("Full",dA,dD)
cS("Tuck",dv,dD)
cS("List",du,dD)
local dE=dv and(e.IsMobile and 34 or 6)or 0
L(cU,"Position",c(-dE,-dE))
L(cU,"Size",d(1,dE*2,1,dE*2))
L(cU,"Visible",not du and dt~="Window")
az.CountFrames("pill",du)end
E.Layout=ds
local dt
local function du()
dp(dm)
dm=aw(z.TuckAfter,function()
if not e.Unloaded and E.mode=="Rest"and E.docked and not E.press and not E.near then
dt"Tuck"end end)end
dt=function(dv)
E.mode=dv
ds()
cW(true)
if dv=="Rest"then
du()end
if cV and dv~="List"then
cV.Watch(false)end
dl()end
local dv
local function dw(dx)
return(ad(dx.X,dx.Y)-F.AbsolutePosition)/G end
local function dx()
local dy=b("Frame",{Name="List",BackgroundTransparency=1,Visible=false,ZIndex=6},R)
local dz=b("TextButton",{Name="Head",BackgroundTransparency=1,Size=d(1,0,0,z.ListHead),ZIndex=6},dy)
local dA=f(t(dz,{Text=y,TextSize=14,Position=c(18,2),Size=d(1,-52,1,0),ZIndex=7}),{TextColor3="TextPrimary"})
local dB,dC=cv(dz,7)
dB.Position=d(1,-22,.5,2)
for dD,dE in ab(dC)do
f(dE,{BackgroundColor3="TextMuted"})end
local dD=b("ScrollingFrame",{Name="Rows",BackgroundTransparency=1,ScrollBarThickness=0,ScrollingDirection=aX.Y,Position=c(0,z.ListHead),Size=d(1,0,1,-z.ListHead-z.ListFoot),CanvasSize=d(),ZIndex=6},dy)
local dE=b("Frame",{Name="Foot",BackgroundTransparency=1,AnchorPoint=ad(0,1),Position=d(0,0,1,-4),Size=d(1,0,0,26),ZIndex=6},dy)
f(b("Frame",{Name="Line",Position=c(18,-5),Size=d(1,-36,0,1),BackgroundTransparency=.86,ZIndex=6},dE),{BackgroundColor3="Rim"})
local dF,dG=S(dE)
dF.Position=d(0,23,.5,0)
local function dH(dI,dJ,dK,dL,dM)
return f(t(dE,{TextSize=12,FontFace=dM,AnchorPoint=ad(dJ,0),Position=dI,Size=d(0,56,1,0),TextXAlignment=dK,TextTruncate=aJ.None,ZIndex=7}),{TextColor3=dL})end
local dI=dH(c(35,0),0,aq.Left,"TextPrimary",bn)
local dJ=dH(d(.5,14,0,0),.5,aq.Center,"TextSecondary",ay)
local dK=dH(d(1,-18,0,0),1,aq.Right,"TextSecondary",ay)
local dL={Frame=dy,Title=dA}
function dL.Refresh(dM,dN,dO)
dG(dM,dO)
local dP=az.Clock(os.clock()-az.SessionStart):gsub("^00:","")
for dQ,dR in pairs{[dI]=dN.." ms",[dJ]=(az.Fps>0 and az.Fps or"--").." fps",[dK]=dP}do
if dQ.Text~=dR then
dQ.Text=dR end end end
local dM={}
function dL.Fill()
for dN,dO in ab(u.Tabs)do
local dP=dM[dO]
if not dP then
dP={}
dP.Button=b("TextButton",{Name="Tab_"..dO.Name,BackgroundTransparency=1,Size=d(1,0,0,z.ListRow),ZIndex=6},dD)
dP.Plate=f(b("Frame",{Position=c(9,1),Size=d(1,-18,1,-2),BackgroundTransparency=1,ZIndex=6},dP.Button),{BackgroundColor3="LensTint"})
an(dP.Plate,9)
dP.Tile=bF(dP.Button,6,24,24,7)
dP.Tile.Position=d(0,27,.5,0)
dP.Open=bc(dP.Plate,9,6,true)
local dQ=function()
return u.ActiveTab==dO and aO()or aa.TextSecondary end
if dO.IconImage then
dP.Glyph=f(b("ImageLabel",{AnchorPoint=ad(.5,.5),Position=d(0,27,.5,0),Size=c(17,17),BackgroundTransparency=1,Image=dO.IconImage.Image,ImageRectOffset=dO.IconImage.ImageRectOffset,ImageRectSize=dO.IconImage.ImageRectSize,ScaleType=Enum.ScaleType.Fit,ZIndex=7},dP.Button),{ImageColor3=dQ})else
dP.Mark=f(b("Frame",{AnchorPoint=ad(.5,.5),Position=d(0,27,.5,0),Size=c(22,22),BackgroundTransparency=.9,ZIndex=6},dP.Button),{BackgroundColor3="LensTint"})
an(dP.Mark,7)
dP.Glyph=f(t(dP.Button,{Text=a.Initial(dO.Name),TextSize=12,AnchorPoint=ad(.5,.5),Position=d(0,27,.5,0),Size=c(20,20),TextXAlignment=aq.Center,ZIndex=7}),{TextColor3=dQ})end
dP.Label=f(t(dP.Button,{Text=dO.Name,FontFace=ay,TextSize=e.IsMobile and 15 or 13,Position=c(47,0),Size=d(1,-63,1,0),ZIndex=7}),{FontFace=function()
return u.ActiveTab==dO and aC.Bold or aC.Medium end,TextColor3=function()
return u.ActiveTab==dO and aa.TextPrimary or aa.TextSecondary end})
function dP.Light(dR)
if dR then
au"Hover"end
if u.ActiveTab==dO then
return end
ac(dP.Plate,dR and h.Hover or h.Leave,{BackgroundTransparency=dR and.92 or 1})end
dP.Button.MouseEnter:Connect(function()
if not dg then
dP.Light(true)end end)
dP.Button.MouseLeave:Connect(function()
if not dg then
dP.Light(false)end end)
function dP.Pick()
if u.ActiveTab~=dO then
dO:Show()end
e:Toggle(true)end
dP.Button.MouseButton1Click:Connect(dP.Pick)
dM[dO]=dP end
local dQ=u.ActiveTab==dO
dP.Button.Position=c(0,(dN-1)*z.ListRow)
dP.Plate.BackgroundTransparency=1
dP.Open.Visible,dP.Tile.Visible=dQ,dQ
if dP.Mark then
dP.Mark.Visible=not dQ end
dP.Label.FontFace=dQ and aC.Bold or aC.Medium
dP.Label.TextColor3=dQ and aa.TextPrimary or aa.TextSecondary
dP.Glyph[dO.IconImage and"ImageColor3"or"TextColor3"]=dQ and aO()or aa.TextSecondary end
for dN,dO in pairs(dM)do
if not table.find(u.Tabs,dN)then
dO.Button:Destroy()
dM[dN]=nil end end
dD.CanvasSize=c(0,#u.Tabs*z.ListRow)
dD.CanvasPosition=ad(0,ae(0,(table.find(u.Tabs,u.ActiveTab)or 1)-3)*z.ListRow*G)end
dz.InputBegan:Connect(function(dN)
dv(dN)end)
dE.InputBegan:Connect(function(dN)
dv(dN)end)
dz.MouseButton1Click:Connect(function()
if not E.carried then
e:Toggle(true)end end)
local dN
function dL.Point(dO)
local dP=dO*G+F.AbsolutePosition-dD.AbsolutePosition
local dQ=dP.X>0 and dP.Y>0 and dP.X<dD.AbsoluteSize.X and dP.Y<dD.AbsoluteSize.Y
local dR=dQ and u.Tabs[ah((dP.Y+dD.CanvasPosition.Y)/(z.ListRow*G))+1]
local dS=dR and dM[dR]or nil
if dS==dN then
return end
if dN then
dN.Light(false)end
if dS then
dS.Light(true)end
dN=dS end
function dL.LetGo()
local dO=dN
if dO then
dO.Light(false)
dN=nil
dO.Pick()end end
local dO
function dL.Watch(dP)
if dO then
dO:Disconnect()end
dO=dP and aN.InputBegan:Connect(function(dQ)
if not aP(dQ)and dQ.UserInputType~=aI.MouseButton2 or dg or E.mode~="List"then
return end
local dR=dw(dQ.Position)
if dR.X<db[1]or dR.X>db[3]or dR.Y<db[2]or dR.Y>db[4]then
dt"Rest"end end)or nil end
return dL end
function E.Fill()
cV.Fill()
cV.Frame.Size=c(z.ListWidth,c8())
dl()end
function E.OpenList()
if E.mode=="List"or E.mode=="Window"or E.mode=="Hidden"then
return end
if not cV then
cV=dx()
cR("List",cV.Frame,.94)end
E.Fill()
local dy=c2(E.s)
local dz=cV.Frame
local dA=not E.docked or dy%2==1
dz.AnchorPoint=ad(if dy==n and E.docked then 1 elseif dA then.5 else 0,if dy==k and E.docked then 1 elseif dA and E.docked then 0 else.5)
dz.Position=ag(dz.AnchorPoint.X,dz.AnchorPoint.Y)
dp(dm)
E.near,dh=false,nil
au"Open"
dt"List"
task.defer(function()
if E.mode=="List"then
cV.Watch(true)end end)end
local function dy()
return ad((c9[1]+c9[3])/2,(c9[2]+c9[4])/2)end
local function dz()
local dA,dB=c2(E.sGoal)
aF.Pill=if E.docked then string.format("%s:%.4f",o[dA],dB/c_(dA))else string.format("Float:%.4f:%.4f",E.at.X/cX.X,E.at.Y/cX.Y)
bH"Pill"end
local dA={ad(1,0),ad(0,1),ad(-1,0),ad(0,-1)}
local function dB(dC,dD)
E.docked,E.pull,E.sSpeed=dC,0,0
if dC then
E.s,E.sGoal=dD,dD end
au(dC and"Drop"or"Lift")
dt"Drag"end
local function dC(dD)
if E.docked then
local dE,dF,dG=c3(dD)
if dF-z.Rest.Depth/2>z.Pull then
E.at=dD-dg.grab
dB(false)
return end
local dH=c4(dE-dg.lead,E.s)
local dI=dg.side~=dG
dg.side=dG
di(function()
E.pull=ae(0,dF-z.Rest.Depth/2)
if not dI then
E.s+=dH-E.sGoal end
E.sGoal=dH end)else
if dg.side then
di(function()
E.at=dD-dg.grab end)else
E.at=dD-dg.grab end
dg.side=dg.side or k
local dE,dF,dG=c3(dD)
if dF<z.Catch then
dg.lead,dg.side=0,dG
dB(true,dE)
return end end
dl()end
local function dD(dE)
dE/=G
if E.docked then
di(function()
E.pull=0 end)
local dF=dA[c2(E.s)]:Dot(dE)
local dG=c5(E.s+af(dF*r,-520,520))
local dH=dG-E.s
E.glide=ax.Glide
E.sSpeed,E.sGoal=0,dG
if dH*dF>0 then
local dI=af(ak(dF/dH),1/r,math.sqrt(ax.Move))
E.glide,E.sSpeed=dI*dI,af(dF,-ak(dI*dH),ak(dI*dH))end
au"Drop"else
local dF=dE*r
if dF.Magnitude>260 then
dF=dF.Unit*260 end
E.at+=dF
df()
E.at=ad((db[1]+db[3])/2,(db[2]+db[4])/2)
for dG=1,4 do
da[dG]=dG%2==1 and dE.X or dE.Y end
local dG={db[2],cX.X-db[3],cX.Y-db[4],db[1]}
local dH=k
for dI=2,4 do
if dG[dI]<dG[dH]then
dH=dI end end
if dG[dH]<z.Magnet then
local dI=({E.at.X,E.at.Y,cX.X-E.at.X,cX.Y-E.at.Y})[dH]
dB(true,c5(c0(dH)+af(dI,1,c_(dH)-1)))end end
dz()
ds()
dh=function()
if E.mode=="Drag"and not dg then
dt"Rest"end end
dl()end
dv=function(dE)
if dg or E.mode=="Window"or E.mode=="Hidden"then
return end
local dF=E.mode=="List"
if dE.UserInputType==aI.MouseButton2 and not dF then
return E.OpenList()end
if not aP(dE)then
return end
local dG=dE.UserInputType==aI.Touch
local dH=dw(dE.Position)
dg={moved=false}
local dI=dg
E.press,E.carried=dg,false
E.sGoal,E.sSpeed=E.s,0
dl()
dp(dn)
if not dF then
dn=aw(q,function()
if dg~=dI or dI.moved or e.Unloaded then
return end
E.OpenList()
dI.list=E.mode=="List"end)end
aV(dE,function(dJ)
if dg~=dI or E.mode=="Window"or E.mode=="Hidden"then
return end
local dK=dw(dJ)
if dI.list then
dI.moved=dI.moved or(dK-dH).Magnitude>10
if dI.moved then
cV.Point(dK)end
return end
if not dI.moved then
if(dK-dH).Magnitude<(dG and 10 or g.TapSlop)then
return end
dI.moved,E.carried=true,true
dI.grab,dI.lead=dH-dy(),c4((c3(dH)),E.s)-E.s
if dF then
dI.grab,dI.lead=Vector2.zero,0 end
dt"Drag"end
dC(dK)end,function(dJ,dK)
if dg~=dI then
return end
dg,E.press=nil,nil
if e.Unloaded or E.mode=="Window"or E.mode=="Hidden"then
return end
dl()
if dI.list and not dK then
cV.LetGo()end
if dI.moved and not dI.list then
dD(dJ)elseif not(dK or dF or dI.list)then
e:Toggle(true)elseif E.mode=="Drag"then
dD(Vector2.zero)end end)end
cU.InputBegan:Connect(dv)
cU.MouseEnter:Connect(function()
if aN:GetLastInputType()==aI.Touch then
return end
E.near=true
if E.mode=="Tuck"then
dt"Rest"else
dl()end end)
cU.MouseLeave:Connect(function()
if not E.near then
return end
E.near=false
dl()
if E.mode=="Rest"then
du()end end)
az.OnTick(function()
if I.Visible and E.mode~="Window"and E.mode~="Drag"then
cW()end end)
local dE={}
local function dF(dG,dH)
for dI,dJ in ab(dE)do
dJ:Cancel()end
aK(dE)
for dI,dJ in ab{{K,"BackgroundTransparency",0},{O,"Transparency",br()},{N,"ImageTransparency",.8},{J,"ImageTransparency",aa.ShadowTransparency}}do
local dK=1-(1-dJ[3])*dG
if dH then
aj(dE,ac(dJ[1],dH,{[dJ[2]]=dK}))else
dJ[1][dJ[2]]=dK end end end
local function dG()
df()
for dH=1,4 do
c9[dH],da[dH]=db[dH],0 end
dc=dd
E:Render()end
local function dH()
cZ()
local dI,dJ,dK=ar(aF.Pill):match"^(%a+):([%d%.]+):?([%d%.]*)$"
dJ,dK=tonumber(dJ),tonumber(dK)
if dI=="Float"and dJ and dK then
E.docked,E.at=false,ad(af(dJ,0,1)*cX.X,af(dK,0,1)*cX.Y)
E.s=c0(l)+cX.Y/2 else
local dL=table.find(o,dI)or(e.IsMobile and x.MobileButtonsSide=="Left"and n or l)
local dM=table.find(o,dI)and dJ or(e.IsMobile and.38 or.46)
E.docked=true
E.s=c5(c0(dL)+af(dM,.01,.99)*c_(dL))end
E.sGoal,E.sSpeed=E.s,0 end
function E:Cling(dI,dJ)
cZ()
dJ/=G
local dK=dI==l and dJ or cX.Y-dJ
self.docked=true
self.s=c5(c0(dI)+af(dK,1,cX.Y-1))
self.sGoal,self.sSpeed=self.s,0
dz()end
function E:Pour(dI)
cZ()
cO()
self.opening=nil
if self.mode=="Hidden"then
self.mode="Window"
ds()
dG()
dF(0)
I.Visible=true end
dF(1,h.Press)
aw(h.Press.Time,dI)end
function E:Shrink()
self.opening=nil
dF(1)
dt"Drag"
dh=function()
if self.mode=="Drag"and not dg then
dt"Rest"end end end
function E:Grow(dI)
cZ()
dt"Window"
self.opening=function(dJ,dK,dL)
if dL-dJ<(db[3]-db[1])*.8 then
return end
self.opening=nil
dI()
dF(0,h.Hover)
local dM=B
aw(h.Hover.Time,function()
if dM~=B or self.mode~="Window"then
return end
self:Hide()end)end end
function E:Hide()
dp(dm)
dp(dn)
if cV then
cV.Watch(false)end
az.CountFrames("pill",false)
I.Visible=false
self.mode,self.opening,dh,self.near="Hidden",nil,nil,false end
function E:Beside(dI,dJ)
return c2(self.sGoal)==dI and db[4]>cX.Y-dJ end
function E:Retitle()
cL.Text=y
if cV then
cV.Title.Text=y end
cO()
if self.mode~="Hidden"then
ds()
dl()end end
function E:Refit()
local dI,dJ=c2(self.sGoal)
local dK=dJ/ae(1,c_(dI))
local dL,dM=self.at and self.at.X/cX.X,self.at and self.at.Y/cX.Y
cZ()
self.s=c5(c0(dI)+dK*c_(dI))
self.sGoal,self.sSpeed=self.s,0
if self.at then
self.at=ad(dL*cX.X,dM*cX.Y)end
if self.mode=="List"then
dt"Rest"end
if self.mode~="Hidden"then
dG()end end
e:OnUnload(function()
dp(dm)
dp(dn)
if cV then
cV.Watch(false)end
F:Destroy()end)
s.ScreenGui:GetPropertyChangedSignal"DisplayOrder":Connect(function()
F.DisplayOrder=s.ScreenGui.DisplayOrder+1 end)
bO(F)
dH()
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
local I,J,K=v.Position,v.Size,bW.CurrentCamera and bW.CurrentCamera.ViewportSize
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
au"Open"
L:Grow(function()
if J~=B then
return end
G(.96)
v.Visible=true end)elseif v.Visible or not K then
if s.BeforePour then
s.BeforePour(L)end
s.BeforePour=nil
au"Close"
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
local E=ar(z):gsub("</?%a.->","")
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
local x=b("Frame",{Name="SearchPanel",Size=c(i,0),ClipsDescendants=true})
bs(x,12,40)
local y=af(ah((o:PlacePopup(x,p,8,w)-n-4)/k),1,l)
local z=aG(x,"search",nil,15,3)
if z then
z.Position=c(25,j/2)
f(z,{ImageColor3="TextMuted"})end
f(b("Frame",{Position=c(12,j),Size=d(1,-24,0,1),BackgroundTransparency=.82,ZIndex=3},x),{BackgroundColor3="Rim"})
local A=f(b("TextBox",{Name="Search",BackgroundTransparency=1,Position=c(47,0),Size=d(1,-59,0,j),Text="",PlaceholderText="Search the menu",TextSize=14,TextXAlignment=aq.Left,ClearTextOnFocus=false,ZIndex=3},x),{TextColor3="TextPrimary",PlaceholderColor3="TextMuted",FontFace=ba.Medium.FontFace})
a9(A)
local B=b("ScrollingFrame",{Name="Results",BackgroundTransparency=1,Position=c(0,n),Size=d(1,0,0,k),CanvasSize=d(),ScrollBarThickness=2,ScrollingDirection=aX.Y,ZIndex=2},x)
f(B,{ScrollBarImageColor3="Accent"})
local C=f(at(B,{FontFace=ay,TextSize=13,TextXAlignment=aq.Center,Size=d(1,0,0,k-2),ZIndex=3}),{TextColor3="TextMuted"})
local D,E,F={},{},aM()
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
local N=b("TextButton",{Name="Result",BackgroundTransparency=1,Position=c(6,(I-1)*k),Size=d(1,-12,0,k),ZIndex=3},B)
if K then
local O=bc(N,8,2)
O.Position,O.Size=d(.5,0,.5,-1),d(1,0,1,-2)
bF(N,3,26,26).Position=M
if not e.IsMobile then
local P=aD("Enter",11,av.GothamBold)+14
L-=P+6
local Q=f(at(N,{Name="Enter",Text="Enter",TextSize=11,TextXAlignment=aq.Center,BackgroundTransparency=.84,AnchorPoint=ad(1,.5),Position=d(1,-9,.5,-1),Size=c(P,20),ZIndex=4}),{BackgroundColor3="LensTint",TextColor3="TextSecondary"})
an(Q,6)end else
local O=f(b("Frame",{Size=d(1,0,1,-2),BackgroundTransparency=1,ZIndex=2},N),{BackgroundColor3="LensTint"})
an(O,8)
N.MouseEnter:Connect(function()
ac(O,h.Hover,{BackgroundTransparency=.92})end)
N.MouseLeave:Connect(function()
ac(O,h.Leave,{BackgroundTransparency=1})end)end
local O=K and aO or"TextSecondary"
local function P(Q,R,S,T)
return f(at(N,{FontFace=ay,TextSize=Q,Position=c(41,R),Size=c(L,S),ZIndex=4}),{TextColor3=T})end
J={Button=N,Name=P(13,4,16,"TextPrimary"),Path=P(11,20,14,"TextMuted")}
J.Letter=f(at(N,{TextSize=12,TextXAlignment=aq.Center,Position=c(9,9),Size=c(20,20),ZIndex=4}),{TextColor3=O})
J.Icon=f(b("ImageLabel",{Name="Icon",BackgroundTransparency=1,AnchorPoint=ad(.5,.5),Position=M,Size=c(17,17),ScaleType=Enum.ScaleType.Fit,ZIndex=4},N),{ImageColor3=O})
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
local l=i-j*2
function a.Answer(m,n,o)
local p=o.Main
local function q()
return if p then 0 elseif o.Bare then 1 else a.Button.Clear(o)end
local r=if p then.6 elseif o.Bare then 1 else a.Button.Rim(o)
local s=f(b("TextButton",{Name="Answer",ZIndex=3},m),{BackgroundColor3=function()
return p and as(1,1,1)or a.Button.Color(o)end,BackgroundTransparency=q})
ap.Corner(s,9,"ButtonCorner",9)
f(b("UIGradient",{},s),p and{Color=a5}or a6("Buttons",90))
local t=f(ap.Border(s,r),{Color=o.Risky and"Danger"or p and"Accent"or"Rim"})
local u=f(at(s,{Text=ar(n),TextSize=13,TextXAlignment=aq.Center,Position=c(6,0),Size=d(1,-12,1,0),ZIndex=4}),{TextColor3=function()
return p and aO()or a.Button.Text(o)end,TextTransparency=function()
return o.Off and.55 or 0 end})
s.MouseEnter:Connect(function()
if o.Off then
return end
ac(s,h.Hover,{BackgroundTransparency=ae(0,q()-.1)})
ac(t,h.Hover,{Transparency=.15})
au"Hover"end)
s.MouseLeave:Connect(function()
ac(s,h.Leave,{BackgroundTransparency=q()})
ac(t,h.Leave,{Transparency=r})end)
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
local z=b("Frame",{Name="Dialog",Size=c(i,0),ClipsDescendants=true})
local A=z
bs(z,12,40)
local function B()
return p.TitleColor or aa.TextPrimary end
local C=p.Icon and aG(z,p.Icon,nil,18,3)
local D=C and 26 or 0
if C then
C.Position=c(j+9,j+10)
f(C,{ImageColor3=B})end
local function E(F,G,H,I,J)
return f(at(z,{Name=F,Text=ar(G),FontFace=I,TextSize=H,RichText=F=="Description",TextWrapped=true,TextTruncate=aJ.None,TextYAlignment=Enum.TextYAlignment.Top,AutomaticSize=aB.Y,ZIndex=3}),{TextColor3=J})end
local F=E("Title",p.Title or"Are you sure?",15,nil,B)
F.Position,F.Size=c(j+D,j),c(l-D,0)
local G=E("Description",p.Description or p.Text or"",13,ay,function()
return p.DescriptionColor or aa.TextSecondary end)
G.Size=c(l,0)
local function H(I,J)
local K=#v>0 and 16+k or 0
G.Visible=G.Text~=""
if G.Visible then
local L=m.Holder.Size.Y.Offset-16-j*2-I-8-K
if J>L then
J,G.AutomaticSize,G.TextTruncate,G.Size=L,aB.None,aJ.AtEnd,c(l,L)end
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
return if L.Order==M.Order then ar(L.Key)<ar(M.Key)else L.Order<M.Order end)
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
aH(o,s)
s.Destroyed=true
if r and e.Dialogues[r]==s then
e.Dialogues[r]=nil end
if w then
w=false
m:ClosePopup(y)
m.AskAgain()end end
function s:SetTitle(M)
p.Title=M
F.Text=ar(M)end
function s:SetDescription(M)
p.Description=M or""
G.Text,G.AutomaticSize,G.TextTruncate,G.Size=ar(M or""),aB.Y,aJ.None,c(l,0)
J()end
function s:RemoveFooterButton(M)
L(M,function(N)
N.Button:Destroy()
aH(v,N)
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
au"Press"
if p.AutoDismiss~=false then
s:Dismiss()end
e:SafeCallback(R,s)end)
if S and S>0 then
s:SetButtonDisabled(N,true)
aw(S,function()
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
local N=H(b7(F.Text,15,l-D),b7(G.Text,13,l))
local O=q
if O then
m:PlacePopup(z,O,8,N)else
z.Position=c(ah((m.Holder.Size.X.Offset-i)/2),I(N))
O=b("Frame",{Name="Middle",BackgroundTransparency=1,AnchorPoint=ad(.5,.5),Position=d(.5,0,0,z.Position.Y.Offset+N/2),Size=c(80,2)},m.Holder)end
x=h.Pour(m,z,O,i,N,true)
A=z.Inner
for P,Q in ab{F,G}do
Q:GetPropertyChangedSignal"AbsoluteSize":Connect(J)end
local P=b("TextButton",{Name="Shade",BackgroundColor3=as(),BackgroundTransparency=1,Size=ag(1,1),ZIndex=0},x.Shell)
an(P,e.CornerRadius)
ac(P,h.Enter,{BackgroundTransparency=.55})
local Q=p.Dismissable==false or p.OutsideClickDismiss==false
P.MouseButton1Click:Connect(function()
if not Q then
s:Dismiss()end end)
au(p.Risky and"Warning"or"Ask")
m:OpenPopup(x.Shell,function()
local R=w
w,m.MustAnswer,e.ActiveDialog=false,false,nil
if R then
if Q then
aj(o,s)else
s:Dismiss()end end
if O~=q then
aw(h.Move.Time,function()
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
local l={FontFace=ay,TextWrapped=true,TextTruncate=aJ.None,AutomaticSize=aB.Y,Size=ag(1,0)}
local m={Title="FishyUI",IconSize=c(30,30),LoadingIconTweenTime=1,CurrentStep=0,TotalSteps=10,ShowSidebar=false,AutoResizeHeight=false,AlwaysOnTop=true,WindowWidth=450,WindowHeight=275,ContentWidth=450,SidebarWidth=250,IsError=false,Destroyed=false}
function e:CreateLoading(n)
if self.ActiveLoading then
warn"[FishyUI] there is a loading screen already"
return self.ActiveLoading end
cC(self)
local o=aZ(m,n)
o.BaseWindowHeight,o.WindowErrorHeight=o.WindowHeight,o.WindowHeight
local p={Info=o,Window={},Found={}}
local q,r,s,t=cD(p,"Loading",a.Current.set.WindowCorner or self.CornerRadius,o.AlwaysOnTop)
o.ScreenGui=q
r.Position,r.Visible,t.Active,s.Scale=ag(.5,.5),true,true,.9
aU.Dialog(p)
local function u(v,w,x)
return b("Frame",{Name=v,BackgroundTransparency=1,LayoutOrder=x,ZIndex=3},w)end
local function v(w,x,y,z)
local A=bI(x)
return A and e:CreateIcon(A,{AnchorPoint=ad(.5,.5),Position=ag(.5,.5),Size=y,ImageColor3=function()
return z or A.IconName and aa.Accent or as(1,1,1)end},false,w)end
local w,x=u("TopBar",t),j
w.Active=true
w.InputBegan:Connect(function(y)
if not aP(y)then
return end
local z,A=y.Position,r.Position
aV(y,function(B)
r.Position=A+c(B.X-z.X,B.Y-z.Y)end)end)
local y=v(w,o.Icon,o.IconSize)
if y then
local z=o.IconSize.X.Offset
y.Position,x=d(0,j+z/2,.5,0),j+z+10 end
f(at(w,{Text=o.Title,TextSize=16,Position=c(x,0),Size=d(1,-x-j,1,0)}),{TextColor3="TextPrimary"})
f(b("Frame",{Position=d(0,j,1,0),Size=d(1,-j*2,0,1),BackgroundTransparency=.82},w),{BackgroundColor3="Rim"})
local function z(A,B,C)
local D=u("Page",t)
D.Position=c(j,A)
return D,a0(D,B),function(E,F,G,H)
return f(at(D,aZ(l,{LayoutOrder=E,TextSize=F,TextXAlignment=C,FontFace=H or ay})),{TextColor3=G})end end
local A,B,C=z(i,12,aq.Center)
B.VerticalAlignment=Enum.VerticalAlignment.Center
local D=u("IconHolder",A,1)
D.Size=c(64,64)
local E,F=C(2,16,"TextPrimary",bn),C(3,13,"TextSecondary")
E.Visible,F.Visible=false,false
local G,H=u("Steps",A,4),aM()
local I,J=a.Bar(G,1,"TextMuted",H),a.Bar(G,2,"Accent",H)
local K=C(5,12,"TextMuted")
local L,M,N=z(i+j,8,aq.Left)
L.Visible=false
N(1,16,"Danger",bn).Text="Error"
local O,P=N(2,13,"TextSecondary"),u("Buttons",L,3)
P.Size,P.AutomaticSize=ag(1,0),aB.Y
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
T=b("UIGradient",{Transparency=aY(0,0,.35,.1,.8,.85,1,.9)},f(b("UIStroke",{Thickness=4},U),{Color=function()
return S or aa.Accent end}))end
local U=o.LoadingIconTweenTime
Q=U>0 and ac(T,TweenInfo.new(U,Enum.EasingStyle.Linear,Enum.EasingDirection.Out,-1),{Rotation=360})end
a.Setters(o,{"LoadingIcon","LoadingIconColor","LoadingIconTweenTime"},R)
R()
local S=u("SideBar",t)
S.Visible=false
local T=b("Frame",{Position=c(0,8),Size=d(1,-8,1,-16)},S)
bE(T,10)
local U=f(b("ScrollingFrame",{BackgroundTransparency=1,Size=ag(1,1),CanvasSize=d(),AutomaticCanvasSize=aB.Y,ScrollBarThickness=2},T),{ScrollBarImageColor3="Rim"})
local V=ao(0,12)
b("UIPadding",{PaddingTop=V,PaddingBottom=V,PaddingLeft=V,PaddingRight=V},U)
a0(U,g.ElementGap)
local W=bJ(p)
local X,Y=W.Scope,be(p,W)
function W.Attach()end
Y.Frame,Y.Container,Y.BoxHolder,Y.Tab,o.Sidebar=U,U,U,Y,Y
Y.Elements,Y.DependencyBoxes,Y.DependencyGroupboxes,Y.Tabboxes={},{},{},{}
function Y:Resize()end
local function Z()
o.CurrentStep=af(o.CurrentStep,0,o.TotalSteps)
local _=G.Size.X.Offset//bd
I(0,_,_,_*bd,.78)
J(0,ah(_*o.CurrentStep/ae(1,o.TotalSteps)+.5),_,_*bd,0)
K.Text=string.format("%d/%d",o.CurrentStep,o.TotalSteps)end
a.Setters(o,{"CurrentStep","TotalSteps"},Z)
local function _(cL)
return cL.AbsoluteContentSize.Y/s.Scale end
function o:UpdateLayout()
if o.Destroyed then
return end
local cL,cM=o.ShowSidebar,bi()
local cN=e.IsMobile and cM.X<cM.Y
local cO=cL and o.ContentWidth or o.WindowWidth
if cN then
cO=ai(cO,cM.X-24)end
local cP=cO-j*2
w.Size,L.Size=c(cO,i),c(cP,0)
if o.IsError then
o:RecalculateErrorHeight()end
local cQ=o.IsError and o.WindowErrorHeight or o.WindowHeight
A.Size=c(cP,cQ-i)
G.Size=c(af(cP*.7//bd,1,a4)*bd,4)
Z()
local cR=ad(cO,cQ)
if cN then
S.Position,S.Size=c(8,cQ),c(cO-8,k)
if cL then
cR+=ad(0,k)end else
S.Position,S.Size=c(cO,0),c(o.SidebarWidth,cQ)
if cL then
cR+=ad(o.SidebarWidth,0)end end
ac(s,h.Move,{Scale=ai(1,(cN and 1 or g.ViewportFill)*cM.X/cR.X,cM.Y*g.ViewportFill/cR.Y)*a.ScaleFor(cR.X,cR.Y)})
ac(r,r.Size.X.Offset>0 and h.Move or h.Now,{Size=c(cR.X,cR.Y)})
if cL==not X.hidden then
return end
X.hidden=not cL
if cL then
S.Visible=true
W:Schedule()
bZ(X)
W:CatchUp()else
aw(h.Move.Time,function()
S.Visible=not X.hidden end)end end
a.Setters(o,{"WindowHeight","WindowWidth","ContentWidth","SidebarWidth"},o.UpdateLayout)
function o:RecalculateLoadingHeight()
if o.AutoResizeHeight then
o.WindowHeight=ae(o.BaseWindowHeight,i+j*3+_(B))end end
function o:RecalculateErrorHeight()
o.WindowErrorHeight=i+j*2+_(M)end
local function cL(cM,cN)
cM.Text,cM.Visible=cN,cN~=""
o:RecalculateLoadingHeight()
o:UpdateLayout()end
function o:SetMessage(cM)
cL(E,cM)end
function o:SetDescription(cM)
cL(F,cM)end
function o:ShowSidebarPage(cM)
o.ShowSidebar=cM
o:UpdateLayout()end
function o:SetErrorMessage(cM)
cL(O,cM)end
function o:ShowErrorPage(cM)
o.IsError,A.Visible,L.Visible=cM,not cM,cM
o:ShowSidebarPage(o.ShowSidebar and not cM)end
function o:SetErrorButtons(cM)
P:ClearAllChildren()
b("UIListLayout",{FillDirection=Enum.FillDirection.Horizontal,HorizontalAlignment=Enum.HorizontalAlignment.Right,Padding=ao(0,8),Wraps=true},P)
local cN={}
for cO in pairs(cM)do
aj(cN,cO)end
table.sort(cN,function(cO,cP)
return ar(cO)<ar(cP)end)
for cO,cP in ab(cN)do
local cQ=cM[cP]
local cR=ar(cQ.Title or cP)
local cS=a.Answer(P,cR,a.Variant(cQ.Variant))
cS.Size=c(aD(cR,13,av.GothamBold)+30,30)
cS.MouseButton1Click:Connect(function()
au"Press"
e:SafeCallback(cQ.Callback,o)end)end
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
task.defer(b6)
if not e.Toggled then
e:Toggle(true)end end
function o:Continue()
o:Destroy()end
if self.Toggled then
self:Toggle(false)end
self.ActiveLoading=o
bO(q)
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
bO(m)end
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
return bC()>.5 end
if p:find"%l+Info$"then
return h.Move end
return(p:find"Cursor"or p:find"^Update")and n or nil end})
e.Cursor=setmetatable({},{__index=function()
return n end})
e.Tabs={}
function e:AddToRegistry(o,p)
by(o)
self.Registry[o]=p end
function e:RemoveFromRegistry(o)
by(o)end
function e:UpdateColorsUsingRegistry()
local o,p=self.Scheme,{}
for q,r in pairs(o)do
if(a.Synced[q]or r)~=r then
p[q]=r end end
if p.Font then
self:SetFont(p.Font)end
if not next(p)then
return bh()end
local q,r=p.AccentColor,p.BackgroundColor
p.Accent=q and q:Lerp(as(1,1,1),.2)
if r then
p.DarkColor=p.DarkColor or r:Lerp(as(),.2)end
self:ApplyScheme(p,true)
bz()end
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
local t=bV:GetTextBoundsAsync(b("GetTextBoundsParams",{Text=o,RichText=true,Font=p,Size=q*s,Width=r and r*s or bi().X-32}))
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
return bI(o)end
e.GetCustomIcon=e.GetIcon
function e:ApplyLucideIcon(o,p,q)
o.Rotation=q or o.Rotation
return self:ApplyIcon(o,p)end
function e:MakeLine(o,p)
return f(b("Frame",aZ({BackgroundTransparency=.8,ZIndex=o.ZIndex},p),o),{BackgroundColor3="Rim"})end
function e:AddOutline(o)
local p=f(ap.Border(o),{Color="Rim",Transparency=br})
return p,p end
function e:MakeOutline(o,p,q)
local r=b("Frame",{BackgroundTransparency=1,Size=ag(1,1),ZIndex=q or 1},o)
an(r,p or 0)
self:AddOutline(r)
return r,r end
function j(o)
local p,q=o:FindFirstAncestorWhichIsA"LayerCollector",o.Position
local r=p.AbsolutePosition-o.AbsolutePosition
local s=r+(p.AbsoluteSize.X>0 and p.AbsoluteSize or bi())-o.AbsoluteSize
return function(t)
o.Position=q+c(ae(r.X,ai(t.X,s.X)),ae(r.Y,ai(t.Y,s.Y)))end end
function k(o,p)
return o.InputBegan:Connect(function(q)
local r=aP(q)and p()
if not r then
return end
local s,t=q.Position,false
aV(q,function(u)
local v=u-s
t=t or v.Magnitude>g.TapSlop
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
local s,t=bT(q,function()
return r.Disabled and p or not r.Disabled and o end)
local u=q.Destroying:Connect(function()
r:Destroy()end)
r.Signals={self:GiveSignal(s),self:GiveSignal(t),self:GiveSignal(u)}
function r:Destroy()
for v,w in ab(r.Signals)do
w:Disconnect()
aH(e.Signals,w)end
if e.Window then
e.Window._W:HideTooltip(q)end end
return r end
function l(o)
an(o,10)
return e:AddOutline(f(o,{BackgroundColor3=function()
return bj(.5)end})),bA(o,10,.8,1)end end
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
return((u>0 and u or bi().X)-12)/(v and v.Scale or 1)end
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
aH(n,w)end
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
local x,y=s and not w and t+6 or 0,if w then.5 elseif ar(self._side):lower()=="right"then 1 else 0
local z=w and c(t+12,t+12)or c(ai(aD(u,14,av.GothamBold)+m*2+x,p(r)),math.ceil(18+(14+v*17)*a2()))
r.TextXAlignment=aq[x==0 and"Center"or y==0 and"Right"or"Left"]
if s then
s.Size,s.Position=c(t,t),d(y,(.5-y)*t,.5,0)end
if z==r.Size then
return end
r.Size=z
if r.Parent then
j(r)(Vector2.zero)end end
function q:SetText(r)
self._ui.Text=ar(r)end
function q:SetVisible(r)
self._ui.Visible=r end
function q:SetIcon(r)
if self.IconImage then
self.IconImage:Destroy()end
self.IconImage=aG(self._ui,r,nil,16,2)
if self.IconImage then
f(self.IconImage,{ImageColor3="TextPrimary"})end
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
aH(n,self._ui)
e.Scales[self._ui]=nil
self._ui:Destroy()end
local function r(s,t,u)
local v=b(s,{Name="Float",BackgroundTransparency=0,TextSize=14,RichText=true,TextTruncate=aJ.AtEnd,Text=ar(t.Text or"")})
local w,x=l(a9(f(v,{FontFace=ba.Bold.FontFace,TextColor3="TextPrimary"})))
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
au"Hover"end)
v.MouseLeave:Connect(function()
ac(w,h.Leave,{Transparency=br()})end)
v.MouseButton1Click:Connect(function()
if A then
return end
au"Press"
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
local t=b("Frame",{Name="Float",AutomaticSize=aB.XY})
ap.Bind(t,function()
t.Size=c(ai(aD(s,14,av.GothamBold)+m*2,p(t)),35)end)
l(t)
local u=f(at(t,{Text=s,Size=d(1,0,0,34),Active=true}),{TextColor3="TextPrimary"})
local v=b("Frame",{Name="Container",BackgroundTransparency=1,AutomaticSize=aB.XY,Position=c(0,35),Size=ag(1,0)},t)
a0(v,7)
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
aL.Release()end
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
bh(m)
bz()
self:UpdateKeybindFrame()
local p=self.Window and self.Window._W
if p and p.Customizing then
p.Customizing.Refresh()end end
if b2()then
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
self.ThemeMorph=bm.Heartbeat:Connect(function(y)
u+=y
if u>=l then
return o()end
if u-v<1/61 then
return end
v=u
local z=cm:GetValue(u/l,Enum.EasingStyle.Quint,Enum.EasingDirection.Out)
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
C[D+1]=bf(E,a.Sample(B.a.Stops,E):Lerp(a.Sample(B.b.Stops,E),z))end
a.Painted[A]={Sequence=aR(C),Color=B.b.Color,Stops=B.b.Stops,Angle=B.a.Angle+(B.b.Angle-B.a.Angle)*z}end
bh(true,not(q and q.Holder.Visible),x and x())end)else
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
bh(true)
bz()
local o=self.Window and self.Window._W
if o and o.Customizing then
o.Customizing.Refresh()end end
function e:FactoryReset()
a.ClearPrefs()
ch()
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
self.DPIScale=(tonumber(ar(k):match"[%d.]+")or 100)/100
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
az.Stop()
aL.Stop()
for k in pairs(table.clone(b0))do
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
aK(bl)
aK(bv)
if a1 then
pcall(function()
a1:Destroy()end)end
if bK then
pcall(function()
bK:Destroy()end)end
for k,l in pairs(a.Voices)do
pcall(function()
l:Destroy()end)end
aK(a.Voices)
a.Forget()
aK(aE.New)
aK(aE.Lists)end
local k,l=pcall(getgenv)
l=k and l or _G
l.Library=e
return e end
