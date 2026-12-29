--!optimize 0
-- Generated from src/ by tools/build.sh: edit src/, not this. To write a script with it, read API.md instead.
--[[
    FishyUI — liquid glass UI library by Fishy Studios
    Drop-in API replacement for deividcomsono/Obsidian

    Target : Roblox client, Luau, any executor. Also previews in Studio edit mode.
    Load   : loadstring(game:HttpGet("https://raw.githubusercontent.com/centvindisc-byte/FishyUI/main/Library.lua"))()
]]
local d,b,ai,aC,ad,ar,ae,ag,af,ah,ak,aj,ap,av,ab,al,aA,aI,bh,aJ,aK,aS,aq,au,aY,a6=UDim2.new,UDim2.fromOffset,UDim2.fromScale,UDim.new,Vector2.new,Color3.new,math.max,math.min,math.clamp,math.floor,math.abs,table.insert,Enum.TextXAlignment,task.delay,ipairs,typeof,Enum.AutomaticSize,Enum.UserInputType,ColorSequenceKeypoint.new,Enum.TextTruncate,table.clear,ColorSequence.new,tostring,Enum.Font,Enum.ScrollingDirection,Enum.ApplyStrokeMode
local function aQ(i)
local j=game:GetService(i)
return al(cloneref)=="function"and cloneref(j)or j end
local bx=aQ"GuiService"
local bV=aQ"HttpService"
local a9=aQ"Players"
local bn=aQ"RunService"
local bW=aQ"TextService"
local cp=aQ"TweenService"
local aN=aQ"UserInputService"
local bX=aQ"Workspace"
local function aT(...)
local i,j={},{...}
for k=1,#j,2 do
aj(i,NumberSequenceKeypoint.new(j[k],j[k+1]))end
return NumberSequence.new(i)end
local bo=Font.fromEnum(au.GothamBold)
local ax=Font.new(bo.Family,Enum.FontWeight.Medium)
local bY=Font.fromEnum(au.RobotoMono)
local aB={Bold=bo,Medium=ax,Mono=bY,Room=1}
local aU={Dusk={"323337 292A2E 232427 B2B5C0 AAADB8 8C8F9A D6D9E4 0E0E11 9DB3E0 7B93C8 F4F5F9 A8ABB6 060609 F1F2F6 BABDC7 9497A2","0.04 0.88 0.72 0.97 0.62 0.62",Deep="191A1D",CardFill=.66,Calm=.6},Slate={"242933 1A1E26 14171E 96A4BC 92A0B8 74829C C8D6EE 06080C 86AAD2 6A8FBB F2F6FB 98A4B8 020408 EEF2F8 B0BACA 8893A6","0.04 0.88 0.72 0.97 0.62 0.62",Deep="0F1218",CardFill=.66,Calm=.6},Sand={"353332 2A2827 222120 BEB8B0 B6B0A8 98928A E6DFD6 100F0E D6BA96 BFA079 FAF7F3 B4AEA6 080706 F5F3F0 C5C0B9 A09A92","0.04 0.88 0.72 0.97 0.62 0.62",Deep="1B1A19",CardFill=.66,Calm=.6},Amethyst={"261642 0F091B 07030F E2D2FF E8E0FF C0A6F8 DECEFF 000000 CD91FF 9D5BFF FFFFFF B2A0CD 030108 F8F6FD C0B7D8 968BB4","0.3 0.66 0.5 0.9 0.72 0.55"},Glacier={"183250 0A1526 040712 CEEAFF DEF0FF 94C6F4 C8E6FF 000814 7CD0FF 3E96EE FFFFFF 9AB8D2 01040A F4FAFF B4CCE2 809AB4","0.44 0.46 0.34 0.82 0.66 0.62",Clear=.09},Sakura={"4E1E38 1C0A18 0B040C FFD8EA FFE4F0 F6A2CC FFD2E6 0A0006 FF8EC2 E85298 FFFFFF D6AAC0 080206 FFF7FB E6C0D2 B28A9E","0.3 0.62 0.48 0.9 0.72 0.55"},Aurora={"10423E 091822 0D0618 C6FFEC D6FFF2 96CEEE BEFAE4 000808 62F2C2 26C696 FFFFFF 9ACEC0 010606 F2FFFA B0DED0 7CAA9E","0.3 0.6 0.45 0.88 0.72 0.55",Clear=.09},Onyx={"24221F 131211 0A0A09 96886E D2C4AA 968468 ECD4A4 000000 EAC278 C69646 FCF6EA ACA292 000000 F6F1E8 C0B7A8 8A8276","0.04 0.9 0.7 1 0.6 0.35"},Frost={"FCFDFF EAEFF8 D6DEEE A0AECC FFFFFF CED8EC 2E4074 2E4074 4070F0 2852D6 FFFFFF 606A84 1E2848 161A28 465068 7A8498","0.16 0.3 0.42 0.78 0.93 0.72"},Neon={"240836 0D0419 04020C FF54CC FF8CDE 5CDEFF FF7ADE 000000 48ECFF FF48C0 FFFFFF CC98E0 961496 FFF4FC DEB6E8 A27AB2","0.2 0.42 0.08 1 0.58 0.62"},Ember={"522610 1F0E08 0C0604 FFD6B2 FFE4CC F0A064 FFD0A2 080200 FF9E4A E86A28 FFFAF4 D6B092 0A0402 FFF8F0 E8C4A8 B08A6E","0.28 0.62 0.5 0.88 0.72 0.55"},Midnight={"08080A 030304 000000 484854 787882 50505A FFFFFF FFFFFF 8EA2FF 6270F2 F2F2F8 8E8E98 000000 EEEEF4 A2A2AC 666670","0.02 1 0.25 1 0.95 0.3"},Smoke={"303036 151518 08080A ECECF2 F0F0F6 B2B2BE F0F0F8 000000 EEEEF6 AAAAB8 1C1C20 AAAAB2 000000 F8F8FA C0C0C6 8C8C94","0.34 0.6 0.55 0.88 0.72 0.55",Clear=.1}}
local cG={"PaneTop PaneMid PaneBottom Rim EdgeMid EdgeLow LensTint Field Accent AccentDeep Knob Glyph Shadow TextPrimary TextSecondary TextMuted","PaneTransparency EdgeTransparency BorderTransparency SheenTransparency FieldTransparency ShadowTransparency"}
for i,j in pairs(aU)do
local k={Warning=Color3.fromRGB(255,198,112),Danger=Color3.fromRGB(255,112,132),Success=Color3.fromRGB(110,232,160)}
for l,m in ab(cG)do
local n=j[l]:gmatch"%S+"
for o in m:gmatch"%S+"do
k[o]=if l==1 then Color3.fromHex(n())else tonumber(n())end end
local l=k.PaneMid.G<.5
local m,n,o=k.TextPrimary,k.TextSecondary,k.TextMuted
k.TextSecondary=n:Lerp(m,j.Calm and.3 or l and.6 or.25)
k.TextMuted=if j.Calm then o:Lerp(n,.4)elseif l then n:Lerp(m,.42)else o:Lerp(m,.5)
k.Deep=j.Deep and Color3.fromHex(j.Deep)or l and k.PaneMid:Lerp(ar(),.62)or ar(1,1,1)
k.Ink=k.PaneBottom:Lerp(ar(),l and.3 or.8)
k.WindowClear=j.Clear or ag(k.PaneTransparency*.5,.16)
k.CardFill=j.CardFill or(l and.5 or.64)
k.Calm=j.Calm or 0
k.PopupClear=0
aU[i]=k end
local h=table.clone(aU.Dusk)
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
return(ae(k,l)+.05)/(ag(k,l)+.05)end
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
local m=a.Luminance(j)>.4 and ar()or ar(1,1,1)
for n=1,40 do
if a.Contrast(k:Lerp(i,l),j)>=a.READABLE then
break end
i=i:Lerp(m,.06)end
return i end
function a.Resolve(i)
local j=table.clone(aU[i.base]or aU.Amethyst)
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
local u=ag(1,t*2)
local function v(w,x)
return Color3.fromHSV(s,w*u,x)end
local w=.3*r.R+.59*r.G+.11*r.B<.6
if w then
local x,y=1,0
for z=0,4 do
local A=a.Sample(q,z/4)
local B=.3*A.R+.59*A.G+.11*A.B
x,y=ag(x,B),y+B/5 end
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
local v=m.Clear and not q and ag(m.Clear/100,.15)or 0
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
if ag(a.Contrast(j[A],y),a.Contrast(j[A],C))>=a.READABLE then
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
if m=="b"and rawget(aU,n)then
j.base=n elseif m=="p"then
local o,p,q=n:match"^(%d%d?)_(%d%d?%d?)_(%x+)$"
local r=o and a.Parts[tonumber(o)]
if r and#q%8==0 then
local s={}
for t=1,ag(#q/8,r.Fill and 20 or 1)do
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
local q=o and h[o]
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
i=aq(i or""):gsub("%c",""):gsub("^%s+",""):gsub("%s+$","")
local j,k=pcall(function()
return utf8.offset(i,25)end)
return if j and k then i:sub(1,k-1)else i:sub(1,96)end
function a.FreeName(i)
local j,k=i,1
while j==a.DEFAULT_NAME or rawget(aU,j)or a.Find(j)do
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
writefile("FishyUI/"..i,al(j)=="table"and bV:JSONEncode(j)or j)end)end
do
local i
local function j()
local k=a.Read"looks.json"
if not k then
return end
local l,m=pcall(bV.JSONDecode,bV,k)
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
return if n and n~="Amethyst"and rawget(aU,n)then{base=n,paint={},set={}}else nil end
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
setmetatable(aU,{__index=function(i,j)
if j==a.DEFAULT_NAME or j==a.Current.name then
return h end
local k=a.Find(j)
return k and(a.Resolve(k.look))end})
local function aO()
local i=h.Accent
local j=.3*i.R+.59*i.G+.11*i.B>.55
return j and h.Ink or ar(1,1,1)end
function a.Blend(i,j,k,l)
return aS{bh(0,i),bh(l or.5,j),bh(1,k)}end
function a.WindowColor()
if a.Painted.Window then
return a.Painted.Window.Sequence end
local i=h.LensTint
local j=ar(i.R*.6,i.G*.6,i.B*.6)
local k=if h.PaneMid.G<.5 then ag(h.PaneTransparency,.3)*.9 else 0
local l,m=h.PaneTop:Lerp(h.AccentDeep,.16*h.Calm),h.PaneMid:Lerp(h.AccentDeep,.05*h.Calm)
return a.Blend(l:Lerp(j,k),m:Lerp(j,k),h.PaneBottom:Lerp(j,k))end
function a.WindowFoot()
local i=a.WindowColor().Keypoints
return i[ae(1,#i-1)].Value:Lerp(i[#i].Value,.6)end
local aa
do
local function i(j,k)
return TweenInfo.new(j,Enum.EasingStyle[k],Enum.EasingDirection.Out)end
aa={Now=i(0,"Quad"),Press=i(.1,"Quad"),Hover=i(.18,"Quart"),Leave=i(.32,"Quart"),Enter=i(.26,"Quint"),Exit=i(.16,"Quad"),Move=i(.4,"Quint")}end
local aV={}
local f={ViewportFill=.94,MinWindow=ad(600,400),PhoneUnder=720,FooterHeight=28,ResizeGrip=18,HeaderButton=32,SliceBaseRadius=18,GlowRingInset=28,SidebarWidth=208,SidebarInset=12,SidebarPad=4,BrandHeight=56,TabHeight=38,TabGap=4,TabRadius=10,IconX=12,IconSize=16,SubHeight=28,DrawerPadTop=2,DrawerPadBottom=6,BeadHeight=24,DragHold=.22,DragSlop=8,LiftScale=1.03,PageHeaderHeight=60,PagePadding=14,ColumnGap=12,CardPadding=12,CardRadius=12,ElementGap=8,RowHeight=30,Grip=72,TapSlop=6,PingGood=100,PingFair=200}
f.RailX=f.IconX+f.IconSize/2
f.LabelX=f.IconX+f.IconSize+12
local aw={Grip=1400,Quick=900,Move=520,Glide=150,Give=.9}
local bZ={TabLens={Height=f.TabHeight,MaxStretch=22,StretchPerSpeed=.045,Squash=5,PressX=4,PressY=2,FlareRest=.62,FlarePeak=.24},Bead={Height=f.BeadHeight,MaxStretch=9,StretchPerSpeed=.035,Squash=1,PressX=0,PressY=0},Slot={Height=f.TabHeight,MaxStretch=12,StretchPerSpeed=.04,Squash=3,PressX=0,PressY=0},ListLens={Height=28,MaxStretch=10,StretchPerSpeed=.03,Squash=3,PressX=0,PressY=0}}
local e={LocalPlayer=a9.LocalPlayer,IsMobile=aN.TouchEnabled and not aN.KeyboardEnabled,ScreenGui=nil,Window=nil,KeybindFrame=nil,Toggled=false,Unloaded=false,Options={},Toggles={},Labels={},Buttons={},DependencyBoxes={},Signals={},UnloadSignals={},Icons={},Themes=aU,ThemeOrder=a.Order,Theme=a.DEFAULT_NAME,StartTheme=a.START,Language="en",FontFamily="Gotham",AccentGradient=nil,Registry={},ActivityLog={},ActivityListeners={},CornerRadius=14,DPIScale=1,NotifySide="Right",ShowCustomCursor=true,CursorStyles={"Default"},ForceCheckbox=false,ShowToggleFrameInKeybinds=true,ToggleKeybind=Enum.KeyCode.RightControl,Scheme={BackgroundImage=""}}
a.Scheme={BackgroundColor="PaneMid",MainColor="PaneTop",AccentColor="AccentDeep",FontColor="TextPrimary",RedColor="Danger",DarkColor="PaneBottom",OutlineColor=function()
return h.PaneTop:Lerp(h.AccentDeep,.35)end,DestructiveColor=function()
return h.Danger end,WhiteColor=function()
return ar(1,1,1)end,Red="Danger",Dark="PaneBottom",Font=function()
return aB.Bold end}
a.Synced={}
local c
do
local i={TextButton={Text="",AutoButtonColor=false},TextLabel={BackgroundTransparency=1,TextSize=14,TextXAlignment=ap.Left,TextTruncate=aJ.AtEnd}}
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
local function ac(i,j,k)
local l=cp:Create(i,j,k)
l:Play()
return l end
local function an(i,j)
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
local l=c("UIStroke",{ApplyStrokeMode=a6.Border,Transparency=k},j)
ao.Bound[l]=i
if ao.Get("Border",1)~=1 then
i(l)end
return l end end
local bp={}
local function a3()
return ao.Get("TextSize",100)/100 end
local function ba(i)
local j=i.TextSize
bp[i]=j
if a3()~=1 then
i.TextSize=j*a3()end
return i end
function ao.Apply()
local i=a3()
for j,k in pairs(bp)do
if j.Parent==nil then
bp[j]=nil else
j.TextSize=k*i end end
for j,k in pairs(ao.Bound)do
if j.Parent==nil then
ao.Bound[j]=nil else
k(j)end end end
local at
local function by(i)
if al(i)=="function"then
return i()end
local j=h[i]
if j==nil and a.Scheme[i]then
return by(a.Scheme[i])end
return j end
local function cq(i)
for j,k in ab(i)do
local l=e.Registry[k[1]]
k[3]=k[3]or l and l[k[2]]or k[1][k[2]]end
return function(j,k)
for l,m in ab(i)do
local n=m[3]
if al(n)~="number"then
n=by(n)end
local o=1-(1-n)*j
if m[4]then
m[4]:Cancel()end
m[4]=k and ac(m[1],k,{[m[2]]=o})
if not k then
m[1][m[2]]=o end end end end
local bi=nil
local bq={Members={}}
local bM={bq}
local function cH(i)
local j={hidden=i,stale=false,Members={}}
aj(bM,j)
return j end
setmetatable(e.Registry,{__newindex=function(i,j,k)
rawset(i,j,k)
bq.Members[j]=k end})
local g,bz,b8,bj,b_
do
local i=setmetatable({},{__index=function(i,j)
local k={}
i[j]=k
return k end})
local j={}
function bz(k)
local l=j[k]or bq
l.Members[k],j[k],i[k],e.Registry[k]=nil,nil,nil,nil end
local k=0
function b8()
for l in pairs(e.Registry)do
if l.Parent==nil then
bz(l)end end
for l in pairs(ao.Bound)do
if l.Parent==nil then
ao.Bound[l]=nil end end
for l in pairs(bp)do
if l.Parent==nil then
bp[l]=nil end end end
function g(l,m)
local n,o=e.Registry[l],i[l]
if not n then
n={}
rawset(e.Registry,l,n)
j[l]=bi
local p=bi or bq
p.Members[l]=n
k+=1
if k>=1000 then
k=-math.huge
task.defer(function()
k=0
if not e.Unloaded then
b8()end end)end end
for p,q in pairs(m)do
local r=by(q)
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
return bz(n)end
local r=i[n]
for s,t in pairs(o)do
local u
if l[t]then
u=q[t]
if u==nil then
u=t()
q[t]=u end else
u=by(t)end
if u~=nil and(r[s]~=u or not(p or s=="Rotation"))then
r[s]=u
n[s]=u end end end
function bj(n,o,p)
local q={}
for r,s in ab(bM)do
if s.hidden or(o and s~=bq)then
s.stale=true else
for t,u in pairs(s.Members)do
if not(p and p[t])then
m(t,u,n,q)end end end end end
function b_(n)
if not n.stale then
return end
n.stale=false
local o={}
for p,q in pairs(n.Members)do
m(p,q,false,o)end end
function a.Forget()
for n,o in ab{e.Registry,i,j,bM,bq.Members,ao.Bound,bp}do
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
local function aL()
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
if i~=h.AccentDeep or j~=h.Accent then
i,j=h.AccentDeep,h.Accent
k=aS(i,j)end
return k end)end
local function cr()
local i=a.Painted.Toggles
return i and i.Sequence or a7()end
local function cI()
local i=a.Painted.Sliders
return i and i.Sequence or a7()end
a.PLAIN=aS(ar(1,1,1))
local cs={}
local function a4(i,j,k)
local l=i..j..(k and"+"or"")
local m=cs[l]
if m then
return m end
m={Color=a.Shared(function()
local n=a.Painted[i]
if n then
return n.Sequence end
return k and k()or a.PLAIN end),Rotation=a.Shared(function()
local n=a.Painted[i]
return n and n.Angle or j end)}
cs[l]=m
return m end
function e:Log(i)
aj(self.ActivityLog,1,{time=os.date"%H:%M:%S",title=aq(i)})
while#self.ActivityLog>20 do
table.remove(self.ActivityLog)end
for j,k in ab(self.ActivityListeners)do
self:SafeCallback(k)end end
local function bA()
for i,j in pairs(a.Scheme)do
local k=by(j)
e.Scheme[i],a.Synced[i]=k,k end end
bA()
local bb={Bold={FontFace=a.Shared(function()
return aB.Bold end)},Medium={FontFace=a.Shared(function()
return aB.Medium end)},Mono={FontFace=a.Shared(function()
return aB.Mono end)}}
local function as(i,j,k)
local l=c("TextLabel",{})
for m,n in pairs(j)do
if m~="FontFace"then
l[m]=n end end
local m=j.FontFace
g(l,bb[if m==bY then"Mono"elseif m==ax then"Medium"else"Bold"])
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
p=bW:GetTextSize(l,m,n,ad(4000,200)).X
if os.clock()>k then
if j>=2000 then
i,j={},0 end
i[o]=p
j+=1 end end
return math.ceil(p*a3()*aB.Room)end end
local function b9(i,j,k)
return math.ceil(bW:GetTextSize(i,j*a3(),au.GothamMedium,ad(k/aB.Room,4000)).Y)end
local function aZ(i,j)
local k=table.clone(i)
for l,m in pairs(j or{})do
k[l]=m end
return k end
local function bc()
local i=bX.CurrentCamera
return i and i.ViewportSize or ad(1280,720)end
local bN,bO
local function a_()
if bN then
return bN end
local i=e.ScreenGui
local j=i and i.Parent and i.AbsoluteSize
if j and j.X>0 then
bN=j
return j end
return bc()end
function a.Scale()
if a.ScaleSet or a.SizeSet or e.DPIScale~=1 then
return e.DPIScale end
local i=bc()
if e.IsMobile then
return ag(i.X,i.Y)<f.PhoneUnder and 1 or 1.15 end
return af(ah(ag(i.X/2560,i.Y/1440)*4+.5)/4,1,2)end
function a.ScaleFor(i,j)
local k=a_()
return ag(a.Scale(),e.IsMobile and 1 or ae(1,ag(k.X/i,k.Y/j)))end
local function ct()
local i=e.ScreenGui
if not(i and i.Parent)then
return bx:GetGuiInset().Y end
bO=bO or ae(0,-i.AbsolutePosition.Y)
return bO end
local function b0(i)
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
local ca
do
local i={LeftShift="LShift",RightShift="RShift",LeftControl="LCtrl",RightControl="RCtrl",LeftAlt="LAlt",RightAlt="RAlt",LeftSuper="LCmd",RightSuper="RCmd",Return="Enter",Backspace="Back",CapsLock="Caps",Escape="Esc",PageUp="PgUp",PageDown="PgDn",MB1="MB1",MB2="MB2",MB3="MB3",Zero="0",One="1",Two="2",Three="3",Four="4",Five="5",Six="6",Seven="7",Eight="8",Nine="9"}
function ca(j)
if not j or j==""or j=="None"then
return"None"end
return i[j]or j end end
local function aP(i)
return i.UserInputType==aI.MouseButton1 or i.UserInputType==aI.Touch end
local b1={}
local function aW(i,j,k)
local l=i.UserInputType==aI.Touch
local m,n={os.clock()},{i.Position}
local o,p
local function q()
o:Disconnect()
p:Disconnect()
b1[q]=nil end
b1[q]=true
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
local function cb(i,j,k,l,m)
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
aW(n,function(v)
k(q(v))end,l)end)end
local function bP(i)
if e.Unloaded then
return end
local j={}
if bn:IsStudio()and not bn:IsRunning()then
aj(j,aQ"StarterGui")else
if al(gethui)=="function"then
local k,l=pcall(gethui)
if k and al(l)=="Instance"then
aj(j,l)end end
aj(j,aQ"CoreGui")
if a9.LocalPlayer then
aj(j,a9.LocalPlayer:WaitForChild"PlayerGui")end end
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
warn("[FishyUI] callback error: "..aq(j[2]))
if e.NotifyOnError then
e:Notify{Title="Error",Description=aq(j[2]),Type="Error"}end end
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
am.connection=bn.RenderStepped:Connect(function(j)
j=ag(j,.25)
local k=ag(j,1/20)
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
local function bQ(i,j,k,l,m)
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
local bB
do
local i=a.Shared(function()
return a.Blend(a.Current.paint.Edge and h.EdgeMid or ar(1,1,1),h.EdgeMid,h.EdgeLow,.4)end)
local j=a.Shared(function()
return a.Current.paint.Edge and ar(1,1,1)or h.Rim end)
function bB(k,l,m,n)
local o=g(c("ImageLabel",{Name="GlassEdge",Size=ai(1,1),BackgroundTransparency=1,Image="rbxassetid://108437916503362",ScaleType=Enum.ScaleType.Slice,SliceCenter=Rect.new(50,50,78,78),SliceScale=ae(l,1)/f.SliceBaseRadius,ImageTransparency=m,ZIndex=n},k),{ImageColor3=j})
g(c("UIGradient",{Rotation=104,Transparency=aT(0,0,.50,.30,1,.08)},o),{Color=i})
return o end end
local function bC(i,j,k,l)
local m=g(c("ImageLabel",{Name="Shadow",AnchorPoint=ad(.5,.5),Position=ai(.5,.5),Size=d(1,j*2,1,j*2),BackgroundTransparency=1,Image="rbxassetid://99623734860368",ScaleType=Enum.ScaleType.Slice,SliceCenter=Rect.new(50,50,78,78),SliceScale=j/f.GlowRingInset,ZIndex=l},i),{ImageColor3="Shadow"})
if al(k)=="number"then
m.ImageTransparency=k else
g(m,{ImageTransparency=k})end
return m end
local function bD()
local i=h.PaneMid
return af((i.R*.3+i.G*.6+i.B*.1-.35)/.3,0,1)end
local function bk(i)
local j,k=a.Painted.Popups,a.Painted.Window
if j then
return a.Sample(j.Stops,i)end
local l=if k and#k.Stops>1 then.3 else 1
local m=h.LensTint
local n=(1-bD())*(.2+.8*af((ae(h.Rim.R,h.Rim.G,h.Rim.B)-.58)/.42,0,1))*(1-.7*h.Calm)
local o=ar(m.R*.54,m.G*.56,m.B*(.76-.2*h.Calm))
local p,q=h.PaneMid:Lerp(h.PaneTop,l):Lerp(o,.42*n),h.PaneMid:Lerp(o,.3*n)
local r=h.PaneMid:Lerp(h.PaneBottom,l):Lerp(o,.2*n):Lerp(h.AccentDeep,.08)
if i<.5 then
return p:Lerp(q,i*2)end
return q:Lerp(r,i*2-1)end
local b2=a.Shared(function()
return a.Blend(bk(0),bk(.5),bk(1))end)
local function br()
local i,j=bk(.5),h.Accent
for k=1,20 do
if a.Contrast(j,i)>=a.READABLE then
break end
j=j:Lerp(h.TextPrimary,.1)end
return j end
local function bs()
return ae(0,h.BorderTransparency-.12)end
local function cc(i,j,k,l)
i.BackgroundColor3=ar(1,1,1)
g(i,{BackgroundTransparency=l and"WindowClear"or"PopupClear"})
local m=an(i,j)
local n=g(c("UIGradient",{Rotation=115},i),l and a4("Window",115,a.WindowColor)or a4("Popups",90,b2))
if l then
g(n,{Transparency=function()
return aT(0,.05*(1-h.Calm),1,.08*(1-h.Calm))end})end
local o=g(ao.Border(i),{Color="Rim",Transparency="BorderTransparency"})
c("UIGradient",{Rotation=110,Transparency=aT(0,0,.45,.72,1,.4)},o)
local p=g(c("Frame",{Name="Specular",AnchorPoint=ad(.5,0),Position=d(.5,0,0,1),Size=d(1,-j*4,0,1),BackgroundColor3=ar(1,1,1),ZIndex=k-1},i),{BackgroundTransparency=function()
return 1-.65*(1-h.Calm)end})
c("UIGradient",{Transparency=aT(0,1,.5,0,1,1)},p)
local q=g(bB(i,j,nil,k),{ImageTransparency="EdgeTransparency"})
return{Corner=m,Border=o,Specular=p,Edge=q}end
local bt=cc
a.Foot={BackgroundColor3=a.Shared(a.WindowFoot),BackgroundTransparency=a.Shared(function()
return a.Painted.Window and#a.Painted.Window.Stops>1 and 1 or 0 end)}
local cd={}
local function cu(i)
cd[i]=cd[i]or a.Shared(function()
return a.Painted[i]and ar(1,1,1)or h.Deep end)
return cd[i]end
local cv=a.Shared(function()
return.5+.28*ae(bD(),h.Field.G)end)
local function cK()
local i=not a.Painted.Window and ae(bD(),af(h.Field.G*2-1,0,1))or 0
return h.Glyph:Lerp(h.Deep,.4*(1-i))end
local bR=a.Shared(function()
return if a.Current.paint.Borders then h.Rim else h.Rim:Lerp(h.LensTint,ae(bD(),.85))end)
local bl,bd,bE,a0=1,2,3,4
local function bS(i,j)
local k={t=-1}
k.Clip=c("Frame",{Name="Join",BackgroundTransparency=1,ClipsDescendants=true,Visible=false,ZIndex=j},i)
k.Ring=c("Frame",{BackgroundTransparency=1,AnchorPoint=ad(.5,.5)},k.Clip)
local function l(m,n)
local o=c("Frame",{BackgroundTransparency=1,Position=b(n,n),Size=d(1,-n*2,1,-n*2),ZIndex=m},k.Ring)
c("UICorner",{CornerRadius=aC(.5,0)},o)
return c("UIStroke",{},o)end
k.GlassStroke,k.RimStroke=l(1,0),l(2,1)
g(k.RimStroke,{Color="Rim",Transparency=bs})
g(k.GlassStroke,{Color=function()
return bk(ae(0,k.t))end})
function k.Place(m,n,o,p,q,r,s,t,u)
m(k.Clip,"Visible",p>=1)
if p<1 then
return end
local v=3
local w=if n<=bd then not o else o
local x,y,z,A
if n%2==1 then
x,y=w and q-p or s-v,n==bl and r or t-p
z,A=w and 0 or p+v,n==bl and p or 0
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
local bF
do
local i=a.Shared(function()
return 1-h.CardFill end)
local j=a.Shared(function()
return a.Current.paint.Borders and.4 or.68+h.BorderTransparency*.3 end)
function bF(k,l)
local m
local function n()
if not m and k.Parent then
m=g(c("UIGradient",{},k),a4("Cards",90))end end
if a.Painted.Cards then
m=g(c("UIGradient",{},k),a4("Cards",90))end
local o=cu"Cards"
g(k,{BackgroundTransparency=i,BackgroundColor3=function()
if a.Painted.Cards and not m then
task.defer(n)end
return o()end})
ao.Corner(k,l,"CardCorner",12)
return g(ao.Border(k),{Color="Rim",Transparency=j})end end
local a8
do
local function i(j)
local function k()
return not j and a.Painted.Fields end
return{BackgroundColor3=a.Shared(function()
return k()and ar(1,1,1)or h.Field end),BackgroundTransparency=a.Shared(function()
if k()then
return.12 end
return ag(h.FieldTransparency,.5+.4*ae(bD(),h.Field.G))end)}end
local j,k=i(true),i(false)
function a8(l,m,n)
g(l,n and j or k)
ao.Corner(l,m,"ButtonCorner",9)
local o=c("UIGradient",{Transparency=aT(0,0,1,.35),Rotation=90},l)
if not n then
g(o,a4("Fields",90))end
return g(ao.Border(l,.78),{Color=bR})end end
local function cw(i,j,k,l,m)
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
ac(j,aa.Now,{Transparency=k.Disabled and.9 or.78})end end
local function ce(i,j,k,l)
local m=c("Frame",{Name="Fill",BackgroundColor3=ar(1,1,1),ZIndex=j},i)
g(c("UIGradient",{},m),{Color=k,Rotation=function()
local n=a.Painted[l]or a.Painted.Accent
return n and n.Angle or 0 end})
return m end
local bT
do
local i=a.Shared(function()
return(a.Current.paint.Knobs or h.Knob.G>.5)and h.Knob or ar(1,1,1)end)
local j=a.Shared(function()
return a.Current.paint.Knobs and a.Luminance(h.Knob)<.2 and ar(1,1,1)or h.Ink end)
function bT(k,l,m,n)
local o=g(c("Frame",{Name="Knob",AnchorPoint=ad(.5,.5),Size=b(l,l),ZIndex=n},k),{BackgroundColor3=i})
if m then
an(o,m)end
g(c("UIStroke",{Transparency=.65},o),{Color=j})
return o end end
local function b3(i,j,k)
return g(c("UIStroke",{ApplyStrokeMode=a6.Border,Transparency=k},i),{Color=j})end
local cf
do
local function i()
local j=h.SheenTransparency
return aT(0,j,.55,j+(1-j)*.65,1,1)end
function cf(j,k)
local l=c("Frame",{Name="Sheen",Size=d(1,0,.55,0),BackgroundColor3=ar(1,1,1),ZIndex=2},j)
g(c("UIGradient",{Rotation=90},l),{Transparency=i})
return an(l,k)end end
local cg=a.Shared(function()
if a.Painted.Tabs then
return.25 end
return if a.Painted.Accent or a.Painted.Window then.62 else.62+.04*math.ceil(ae(0,a.Luminance(h.Accent)-.5)*12.5)end)
local function be(i,j,k,l,m)
local n=g(c("Frame",{Name="Lens",AnchorPoint=ad(.5,.5),Position=ai(.5,.5),Size=ai(1,1),BackgroundColor3=ar(1,1,1),ZIndex=k},i),{BackgroundTransparency=cg})
an(n,j)
g(c("UIGradient",{Transparency=NumberSequence.new(0,m and 0 or.63)},n),a4("Tabs",0,a7))
if l then
b3(n,"Accent",.6)end
return n end
local function bG(i,j,k,l,m)
local n=c("Frame",{Name="Tile",AnchorPoint=ad(.5,.5),Size=b(k,l),BackgroundColor3=ar(1,1,1),ZIndex=j},i)
an(n,m or 8)
g(c("UIGradient",{Rotation=45},n),{Color=a7})
return n end
local function cL(i,j)
local k=ae(i.AbsoluteSize.X,i.AbsoluteSize.Y)
local l=g(c("Frame",{Name="Pulse",AnchorPoint=ad(.5,.5),Position=ai(.5,.5),Size=b(0,0),BackgroundTransparency=.72,ZIndex=j or 5},i),{BackgroundColor3="Accent"})
an(l,999)
ac(l,aa.Move,{Size=b(k*1.3,k*1.3),BackgroundTransparency=1})
av(aa.Move.Time,function()
l:Destroy()end)end
local function ch(i,j,k)
local l=c("TextButton",{Name=j,BackgroundTransparency=1,AnchorPoint=ad(1,0),Position=d(1,-f.PagePadding-k*f.HeaderButton,0,14),Size=b(f.HeaderButton,f.HeaderButton),ZIndex=20},i)
local m
local function n(o)
if not m then
m=g(c("Frame",{Name="Plate",AnchorPoint=ad(.5,.5),Position=ai(.5,.5),Size=d(1,-6,0,24),BackgroundTransparency=1,ZIndex=20},l),{BackgroundColor3="LensTint"})
an(m,7)end
ac(m,o and aa.Hover or aa.Leave,{BackgroundTransparency=o and.8 or 1})end
local o=c("UIScale",{Scale=1},l)
l.MouseEnter:Connect(function()
n(true)
ac(o,aa.Enter,{Scale=1.08})
at"Hover"end)
l.MouseLeave:Connect(function()
n(false)
ac(o,aa.Leave,{Scale=1})end)
l.MouseButton1Down:Connect(function()
ac(o,aa.Press,{Scale=.9})end)
l.MouseButton1Up:Connect(function()
ac(o,aa.Enter,{Scale=1.08})end)
l.MouseButton1Click:Connect(function()
at"Press"end)
return l end
local function cM(i,j)
local k=c("TextButton",{Name="Close",BackgroundTransparency=1,AnchorPoint=ad(1,0),Position=d(1,-12,0,10),Size=b(18,18),ZIndex=30},i)
local l=g(c("Frame",{Size=ai(1,1),BackgroundTransparency=.9,ZIndex=30},k),{BackgroundColor3="LensTint"})
an(l,6)
local m=g(c("Frame",{AnchorPoint=ad(.5,.5),Position=ai(.5,.5),Size=b(9,2),ZIndex=31},k),{BackgroundColor3="TextSecondary"})
an(m,1)
k.MouseEnter:Connect(function()
ac(l,aa.Hover,{BackgroundTransparency=.76})
ac(m,aa.Hover,{Size=b(11,2),BackgroundColor3=h.TextPrimary})
at"Hover"end)
k.MouseLeave:Connect(function()
ac(l,aa.Leave,{BackgroundTransparency=.9})
ac(m,aa.Leave,{Size=b(9,2),BackgroundColor3=h.TextSecondary})end)
k.MouseButton1Click:Connect(function()
j:ClosePopup()end)
return k end
local function bH(i,j,k,l)
local m=k.Axis~="X"
local n,o=m and i.Position.X or i.Position.Y,m and i.Size.X or i.Size.Y
local p={Whole=true,Late=true,value=0,velocity=0,target=0,targetFn=nil,length=k.Height or k.Width,press=0,pressVelocity=0,pressTarget=0,holdUntil=0}
local function q()
if p.targetFn then
return p.targetFn()end
return p.target end
local r=aL()
local function s()
local t=ak(p.velocity)
local u=ag(k.MaxStretch,t*k.StretchPerSpeed)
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
local y=ag(1,t/700)
l.ImageTransparency=k.FlareRest-(k.FlareRest-k.FlarePeak)*y end end
local t,u=-1,0
function p:Step(v)
if t~=am.frame then
t,u=am.frame,q()end
local w=u
self.value,self.velocity=am.Solve(self.value,self.velocity,w,aw.Move,aw.Give,v)
self.press,self.pressVelocity=am.Solve(self.press,self.pressVelocity,self.pressTarget,aw.Quick,aw.Give,v)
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
av(0,aE.Sort)end
local function cx(i,j)
local k=c("Frame",{Name="Chevron",AnchorPoint=ad(.5,.5),BackgroundTransparency=1,Size=b(10,10),ZIndex=j},i)
local l={}
for m,n in ab{45,-45}do
l[m]=c("Frame",{AnchorPoint=ad(.5,.5),Position=d(.5,0,.5,m==1 and-2 or 2),Size=b(6,1.5),Rotation=n,ZIndex=j},k)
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
return h.Accent end
if i==2 then
return h.Warning end
return h.Danger end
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
local l=a9.LocalPlayer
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
local j=a9.LocalPlayer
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
ay.Timer=av(1,j)end
task.defer(j)end
local j,k={},nil
function ay.CountFrames(l,m)
j[l]=m or nil
if next(j)==nil then
if k then
k:Disconnect()end
k=nil elseif not k then
local n,o,p=0,0,.25
k=bn.Heartbeat:Connect(function(q)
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
aK(j)
if k then
k:Disconnect()end
k=nil
if ay.Timer then
task.cancel(ay.Timer)end
ay.Timer=nil end end
local aF={TabOrder={},Folds={},FontFamily="Gotham",Pill="",SoundEnabled=true,SoundVolume=.6}
local function cy()
local i={}
pcall(function()
for j,k in pairs(bV:JSONDecode(a.Read"setup.json"))do
if al(k)==al(aF[j])then
i[j]=k end end end)
return i end
local function bI(i,j)
local k=cy()
if j then
k[i]=k[i]or{}
k[i][j]=aF[i][j]else
k[i]=aF[i]end
for l,m in pairs(aF)do
if k[l]==nil then
k[l]=m end end
a.Write("setup.json",k)end
function a.LoadPrefs()
for i,j in pairs(cy())do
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
a.Families={{Name="Gotham",Font=au.Gotham,Weights={400,500,700,900}},{Name="Builder",Font=au.BuilderSans},{Name="Roboto",Font=au.Roboto},{Name="Nunito",Font=au.Nunito,Label=11},{Name="Ubuntu",Font=au.Ubuntu},{Name="Source",Font=au.SourceSans,Label=12},{Name="Titillium",Font=au.TitilliumWeb,Label=12},{Name="Josefin",Font=au.JosefinSans,Label=11},{Name="Oswald",Font=au.Oswald,Label=12},{Name="Merriweather",Font=au.Merriweather,Room=1.08},{Name="Fredoka",Font=au.FredokaOne,Weights={400}},{Name="Mono",Font=au.RobotoMono,Room=1.12}}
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
return bW:GetFamilyInfoAsync(i.Family)end)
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
local l=ag(900,k+200)
local m=j.Name..k
e.FontFamily=j.Name
if aB.Id==m then
return false end
aB.Id=m
aB.Bold,aB.Medium=a.Face(j,l),a.Face(j,k)
aB.Mono=if j.Name=="Mono"then aB.Bold else bY
aB.Room=(j.Room or 1)*(1+ae(0,l-700)/200*.08)
e.Scheme.Font,a.Synced.Font=aB.Bold,aB.Bold
return true end
function e:SetFontFamily(i)
local j=a.Current
if j.font and not self:_mayRestyle()then
return true end
aF.FontFamily=(a.Fonts[i]or a.Families[1]).Name
bI"FontFamily"
if j.font then
j.font=nil
a.Save()end
if b4()then
ao.Apply()end
bj()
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
local E=af(C/2,ag(C,i),j)
local F=l:ToLocal(aN:GetMouseLocation()).X
if F<x.X or F>y.X then
F=(x.X+y.X)/2 end
local G=E/2+ag(k*.8,(C-E)/2)
F=af(F,x.X+G,ae(x.X+G,y.X-G))
local H=c("Frame",{Name="Pour",BackgroundTransparency=1,Size=ai(1,1)})
local I=c("Frame",{Name="Cut",BackgroundTransparency=1,ClipsDescendants=z,ZIndex=2,Position=z and b(-4000,t and A-4000 or A)or nil,Size=b(9000,4000)},H)
local J,K=z and 4000 or 0,if not z then 0 elseif t then 4000-A else-A
local L=c("Frame",{Name="Inner",BackgroundTransparency=1,Size=b(o,p),ZIndex=2})
for M,N in ab(m:GetChildren())do
if N:IsA"GuiObject"and N.Name~="Specular"and N.Name~="GlassEdge"then
N.Parent=L end end
L.Parent=m
c("TextButton",{Name="Catcher",BackgroundTransparency=1,Size=ai(1,1),ZIndex=0},m)
c("Folder",{Name="PopupCatcher"},H)
m.AnchorPoint,m.ZIndex,m.ClipsDescendants=Vector2.zero,2,true
m.Parent=I
local M=bC(I,20,"ShadowTransparency",0)
M.AnchorPoint=Vector2.zero
local N=z and{bS(I,3),bS(I,3)}or{}
local O=aL()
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
local aG=false
for aH=1,4 do
local aM=V[aH]-T[aH]
if ak(aM)>.12 or ak(U[aH])>3 then
T[aH],U[aH]=am.Solve(T[aH],U[aH],V[aH],W and aH%2==0 and aw.Move or aw.Quick,1,Z)
aG=true else
T[aH],U[aH]=V[aH],0 end end
return aG and(W or ak(T[P]-A)>3)end
function Y:Render()
local Z,_=ah(T[1]+.5),ah(T[2]+.5)
local az,aG=ae(Z+2,ah(T[3]+.5)),ae(_+1,ah(T[4]+.5))
local aH,aM=az-Z,aG-_
local aX=ak((t and aG or _)-A)
local a1=W and ag(28,aH*.34)*af(1.3-2*aM/p,0,1)or 0
local a2=ah(ag(ae(s,a1),aH/2,ae(aM,4))+.5)
local a5=z and ah(a2*af(1-aX/6,0,1)+.5)or 0
local bf=t and _ or _-a5
O(m,"Position",b(Z+J,bf+K))
O(m,"Size",b(aH,aM+a5))
O(r,"CornerRadius",aC(0,a2))
local bg=ah(af(1-ak(T[P]-A)/R,0,1)*18+.5)
O(L,"Position",b(0,w[2]-bf-B*bg))
O(L,"Size",b(q and o or aH,S))
O(L,"Visible",aM>26)
O(M,"Position",b(Z-20+J,bf-20+K))
O(M,"Size",b(aH+40,aM+a5+40))
for bm,bu in ab(N)do
local bv=if bm==2 then y.X-az else Z-x.X
local bw=ah(af(ag(bv,aM*.5,k*(1-aX/4)),0,k)+.5)
bu.Place(O,t and bE or bl,(bm==2)~=t,bw,Z+J,_+K,az+J,aG+K,t and 4000 or aM+a5)end
if not W and not X and ak(T[P]-A)<=3 then
X=true
task.defer(function()
if Y.Gone then
Y.Gone()end
H:Destroy()
if e.Unloaded or not n.Parent or n:FindFirstChildOfClass"UIScale"then
return end
local bm=c("UIScale",{Scale=1.025},n)
ac(bm,aa.Move,{Scale=1})
av(aa.Move.Time,function()
bm:Destroy()end)end)end end
function Y.Fit(Z,_)
if not _ then
Z=ag(Z,t and w[4]-8 or l.Holder.Size.Y.Offset-w[2]-8)end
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
local cz,cA,aM,ci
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
local y=g(c("ImageLabel",{Name="Cells",BackgroundTransparency=1,Image=x,ScaleType=Enum.ScaleType.Tile,TileSize=ai(1/t,1/u),Size=ai(1,1),ZIndex=v},s),{ImageColor3=function()
return h.PaneMid:Lerp(h.Deep,.72)end})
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
local w=v and v.Stops[#v.Stops].color or h.Accent
if.2126*w.R+.7152*w.G+.0722*w.B>.85 then
return h.Ink:Lerp(h.AccentDeep,.25)end
return ar(1,1,1):Lerp(w,h.Calm)end
function cz()
return t"Toggles"end
function cA()
return t"Sliders"end
aM={live={},connection=nil}
local u=12
local v=.42
function aM.Stop()
if aM.connection then
aM.connection:Disconnect()end
aM.connection=nil
aK(aM.live)end
function aM.Release()
for w in pairs(aM.live)do
w.hovered,w.held=false,false end end
function a.Grain(w,x,y,z,A,B,C)
local D=q()
if not D then
return nil end
local E=g(c("ImageLabel",{Name="Pixels",BackgroundTransparency=1,Image=D,ImageRectOffset=ad(A,0),ImageRectSize=ad(y*l/z,l),Size=b(y,z),ZIndex=x},w),C)
c("UIGradient",{Transparency=B},E)
return E end
a.ENDS=aT(0,0,.28,1,.72,1,1,0)
function a.Faint(w)
return w+(1-w)*.4*h.Calm end
function a.Lit(w,x)
return function()
if w.Disabled then
return aS(h.Glyph:Lerp(h.Deep,.35))end
if w.Risky then
return aS(h.Danger:Lerp(ar(),.28),h.Danger)end
return x()end end
function a.RiskyText()
return h.Danger:Lerp(h.TextPrimary,.3)end
local w=aT(0,.75,.5,.3,1,0)
function ci(x,y,z,A)
local B=q()
local C=g(c(B and"ImageLabel"or"Frame",{Name="Pixels",AnchorPoint=ad(0,.5),Position=d(0,3,.5,0),Size=d(1,-6,0,l/2),BackgroundTransparency=B and 1 or 0,ZIndex=y},x),{[B and"ImageColor3"or"BackgroundColor3"]=z})
local D,E
if B then
C.Image=B
C.ImageTransparency=A
c("UIGradient",{Transparency=w},C)else
local F={}
for G=0,8 do
F[G+1]=NumberSequenceKeypoint.new(G/8,G%2==0 and 1 or.55+A*.45)end
D=c("UIGradient",{Transparency=NumberSequence.new(F)},C)end
local F={Label=C,width=0,height=l/2,from=0,restAt=0,held=false,hovered=false,soft=false,phase=0,pace=0,glow=0,shown=1,showing=true}
local G=aL()
function F:Draw()
if not B then
G(D,"Offset",ad(self.phase%k/k*.25,0))
return end
local H=ah(self.phase)
local I=(1-A+.2*self.glow)*self.shown
local function J(K,L,M)
G(K,"ImageRectOffset",ad(self.from,L%k*l))
G(K,"ImageTransparency",1-ah(ag(1,I)*M*40+.5)/40)end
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
C.ImageRectSize=ad(ag(H*l/I,j),l)end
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
if aM.live[F]then
return end
aM.live[F]=true
if aM.connection then
return end
aM.connection=bn.Heartbeat:Connect(function(I)
I=ag(I,.1)
local J=os.clock()
for K in pairs(aM.live)do
if not K.Label.Parent or not K:Step(I,J)then
aM.live[K]=nil end
K:Draw()end
if next(aM.live)==nil then
aM.Stop()end end)end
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
local cj,ck
do
cj=aQ"SoundService"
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
for L=1,ag(o-x,math.ceil(y+z*6))do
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
buffer.writei16(v,42+w*2,ah(x/q*23000*ag(1,(o-w)/100)))end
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
local t=c("Sound",{Name="FishyUI_"..p,SoundId=s or i,RollOffMaxDistance=0},cj)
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
bI"SoundEnabled"end
function e:SetSoundVolume(p)
self.SoundVolume=af(tonumber(p)or.6,0,1)
aF.SoundVolume=self.SoundVolume
bI"SoundVolume"end
function e:PlaySound(p)
at(p)end
function ck()
e.SoundEnabled=aF.SoundEnabled~=false
e.SoundVolume=tonumber(aF.SoundVolume)or.6 end end
local a5,bf,bJ,aG,b5,cB,cC
do
local i="iVBORw0KGgoAAAANSUhEUgAAAhwAAAAwAgMAAAAnYUuLAAAADFBMVEX////////////////1pQ5zAAAABHRSTlMAWqr/q1J2EgAABHBJREFUeNrtmLFv20YUxn9HMaJkDWYBB1DaoNKgpV3UApmtC9A/oEMSoJ08ZCjQRf+AIyZTt6p7Bi0BAmXJkG4xdDCQAt1YFOhSDQLaIiqQgYNS0Qql63BHi6I9KJabGKgfIPL4ESS/e+97794JLu3SNrKrt9LRlS9PYu/Milp3zUgMFjKP4f7Hn69N7GCg9cKMKlqP8tiWPjqnDzr9fr/f7wc5uDM3Z08/+lqHBvr723kOE4NjzxS7xe5GE9daa60nOVhrezuGprmppVjkME+/SZ9sTmrxBt6gbgalHH70mfHQ3nfwa9lASn8erGLV2ZXrW+YJH38jrdwzp4P0uiIBCtG2AjAeGEigEMG2WsU6IWJgxNuaNJNNeBys0IFmAFAJvRFAIQZoKsALzS+LLYBmeC5xyVtXAexEyQ5AaQwwrANEkKxizgIY+gAMH74cb8SjEjz72BkdA7sKoB4sXAB3BBD7aaXwDVZQxD6IGIh3AHjdntU34uHe/OKDm34KlKcm2oedFwB15UgR6FKWR13h+ugSlF4Bi5w8ixKETWFHrq+Potwri26qDxvtuRd2AFpGKQmwHYATAS1wAkigosAGa2nbIXiRFf1ofX/MVG+q28fyaAM4b+BpALRIGtUIlX2mBYsAVFrU1eorkwZULY9G9Yw6tfIQMYyMT2flvTbChiS7nIiUglitp9My7PXsrIpvwWNHSCM1eSyP0giSOqDRD+4pFOAr0C6gQcgTbvjk7rVvAFgcStEJ7KzuB+vz+LTYfQzgPIPGEJO2Ng8k9KZmyr4CbekWuwbLyHBZT9vd4iwVfW/vDHEpp/KgHpzMAwlw5ZR3tHLXw0bVVpLGcFxdn8dPs/Yt61ArD1oK9AsjgL2y8cMuwP2lLjUk/vJNEZFNnGn5WB7tWfEMdb0ZVuziOccJ6AD7iHlHsg8iAWhJ2Df1fd+mpTDlfKtb7KUti21OnDl0grfnUZnY6uHE6UqzizephTwHbwJQC2HX8HgOhQn2sGJNu9BUJlBbr4K4QB+4Yxxq5WGmOJIgcIdjHwnuK4BXfpqnSNAlbFFdFYiVhzuEsb8uD3E7FeHi0MqjFIFJ3Egetmc9JwH39W3A8SGSCnASWDhAI8q/dGoDNG3DrLduXITWWst7Zu22TZjCCylMoKZIWw/Tt0VQUxQUhcj0HwwCzsOy/UcltJko8UJEki4QlRF4hkeYxajFeLZ5rnS90dlZrNaIf+wy03rArI0WEFcBGiM4ugPAkyzG2OtfTUyJuHH3++om/sj3hZmL/ZUecLmwLDEx0PoHk6WteLO+sGX8nZzC4wCT/848t6dYYlv6yJaITfvT0/YNHbOnSVb3Ddy9dmIvgWtqyqb9qcsfTwD4LYs+NSnwGhh7j3589IuBv/rwAeSwBMZ1gN8fvnx83pvKZW5k95DH9TqLASLa/IvidPh2mhvw0Z/8dd3W65/tbiuDAUj1bv93EPI9/u9waf9r62g9uQAHtNbJBTg4FyQslzwuKI8AYt7/4aLYv/Gcw74ZhNS5AAAAAElFTkSuQmCC"
local j={"keyboard","check","triangle-alert","circle-x","bell","info","search","grip","chevron-down","chevron-up"}
a5,bf=27,10
local function k()
return a.Picture("symbols2.png",i)end
local function l(m)
local n=table.find(j,m)
return n and ad((n-1)*a.ICON_CELL,0)end
local m
function bJ(n,o)
local p=b0(n)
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
o=bJ(o)end
o=o or{Url="",ImageRectOffset=Vector2.zero,ImageRectSize=Vector2.zero}
n.Image,n.ImageRectOffset,n.ImageRectSize=o.Url,o.ImageRectOffset,o.ImageRectSize
return n end
function e:CreateIcon(n,o,p,q)
local r=self:ApplyIcon(c(p and"ImageButton"or"ImageLabel",{BackgroundTransparency=1,ScaleType=Enum.ScaleType.Fit}),n)
for s,t in pairs(o or{})do
if al(t)=="function"or al(t)=="string"and s~="Name"and by(t)then
g(r,{[s]=t})else
r[s]=t end end
r.Parent=q or r.Parent
return r end
function aG(n,o,p,q,r)
local s=bJ(o,p)
return s and e:CreateIcon(s,{Name="Icon",AnchorPoint=ad(.5,.5),Size=b(q,q),ZIndex=r},false,n)end
function b5(n,o,p)
local q=aG(n,"chevron-down",nil,15,o)
if not q then
local r,s=cx(n,o)
r.Position,r.Rotation=d(1,-16,.5,0),90
for t,u in ab(s)do
g(u,{BackgroundColor3=p or"TextSecondary"})end
return function(t,u)
ac(r,u and aa.Now or aa.Move,{Rotation=t and-90 or 90})end,r,s,"BackgroundColor3"end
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
ac(q,aa.Now,{Size=b(15,15)})
return w()end
ac(q,aa.Press,{Size=b(15,1)})
av(aa.Press.Time,function()
w()
if v~=s then
return end
ac(q,aa.Move,{Size=b(15,15)})end)end,q,{q},"ImageColor3"end
function cB(n,o)
local p=aG(n,"check",nil,14,o)
if p then
p.Position,p.ImageTransparency=ai(.5,.5),1
g(p,{ImageColor3=aO})
return function(q,r)
if r then
p.ImageTransparency=q and 0 or 1 else
ac(p,aa.Hover,{ImageTransparency=q and 0 or 1})end end end
local q=c("Frame",{Name="Check",AnchorPoint=ad(.5,.5),Position=ai(.5,.5),BackgroundTransparency=1,Size=b(12,12),ZIndex=o},n)
local function r(s,t,u)
local v=g(c("Frame",{AnchorPoint=ad(.5,.5),Position=b(s,t),Size=b(0,2),Rotation=u,ZIndex=o},q),{BackgroundColor3=aO})
an(v,1)
aE.Add(v)
return v end
local s,t=r(2.9,7.3,45),r(7.3,5.6,-50)
local u=0
return function(v,w)
u+=1
local x=u
if w then
s.Size=b(v and 4.5 or 0,2)
t.Size=b(v and 9 or 0,2)elseif v then
ac(s,aa.Press,{Size=b(4.5,2)})
av(.08,function()
if x==u then
ac(t,aa.Exit,{Size=b(9,2)})end end)else
ac(t,aa.Exit,{Size=b(0,2)})
ac(s,aa.Exit,{Size=b(0,2)})end end end
a.BAR_CELLS=a5
function a.Bar(n,o,p,q)
local r=k()
local s=c(r and"ImageLabel"or"Frame",{Name="Bar",BackgroundTransparency=1,ZIndex=o},n)
if r then
s.Image,s.ImageRectOffset=r,ad(0,a.ICON_CELL)end
g(s,{[r and"ImageColor3"or"BackgroundColor3"]=p})
return function(t,u,v,w,x)
q(s,"Visible",u>0)
q(s,"Position",b(0,t))
q(s,"Size",b(u*(w+2)/v-2,4))
if r then
q(s,"ImageRectSize",ad((u*bf-2)*2,8))end
q(s,r and"ImageTransparency"or"BackgroundTransparency",x)end end
function cC(n,o,p)
local q,r=a5*bf,aL()
local s=c("Frame",{Name="Fuse",BackgroundTransparency=1,Size=b(q,4),ZIndex=p},n)
local t,u=a.Bar(s,p,"TextMuted",r),a.Bar(s,p,function()
return o end,r)
t(0,a5,a5,q-2,.78)
return s,function(v)
u(0,v,a5,q-2,0)end end end
local bu,aX,bK,cl,az,bg,a1,bU,cm,cD,b6,cn,bv,aH
do
bu={}
function aH(i,j)
local k=i and table.find(i,j)
if k then
table.remove(i,k)end end
aX={}
aX.__index=aX
local i={Frame=true,Card=true,Container=true,Instance=true,Holder=true,Page=true,Scroller=true,Sides=true,Button=true,Label=true,TextLabel=true,ImageLabel=true,VideoFrame=true,ViewportFrame=true}
local j={}
function bK(k)
local l=setmetatable({W=k,Built=false,Queue={},Tracks={},Scope=cH(true)},aX)
l.Meta={__index=function(m,n)
if not i[n]or l.Built then
return nil end
l:Build()
return rawget(m,n)end}
l.Shared={__index=function(m,n)
return j[n]or l.Meta.__index(m,n)end}
return l end
function aX:Mount(k)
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
function aX:Schedule()
if self.Built or self.Scheduled then
return end
self.Scheduled=true
task.defer(function()
self.Scheduled=false
if not self.Scope.hidden and not e.Unloaded then
self:Build()end end)end
function aX:Build()
if self.Built or e.Unloaded then
return end
self.Built=true
local k,l=self.Queue,bi
self.Queue,self.Building=nil,true
bi=self.Scope
for m,n in ab(k)do
local o,p=xpcall(n,debug.traceback)
if not o then
warn("[FishyUI] could not build a control: "..aq(p))end end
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
av(.12,function()
for y in pairs(m)do
l[y]=true end
m={}
n()end)end
m[u]=true elseif x>.01 then
aj(t,u.Read(u.Width))else
u.Width=v end end end
for u,v in ab(t)do
v()end end end
function aX:Track(o,p,q)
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
function aX:CatchUp()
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
function aX:Shown(o)
if self.Scope.hidden then
self.Waiting=self.Waiting or{}
aj(self.Waiting,o)else
task.defer(o)end end
function aX:Open()
self.Scope.hidden=false
self:Build()
b_(self.Scope)
self:CatchUp()end
function aX:Drop()
self.Built,self.Scope.hidden=true,true
aH(bM,self.Scope)
for o in pairs(table.clone(self.Scope.Members))do
bz(o)end end
function aX:Seen()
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
s=c("Frame",{Name="Content",BackgroundTransparency=1,Size=ai(1,0),AutomaticSize=aA.Y})
for u,v in ab(r:GetChildren())do
if v:IsA"GuiObject"then
v.Parent=s end end
a1(s,f.ElementGap)
s.Parent,self.Frame,self.Container=r,s,s end
local u=g(c("ScrollingFrame",{BackgroundTransparency=1,LayoutOrder=3,CanvasSize=d(),AutomaticCanvasSize=aA.Y,ScrollBarThickness=3,ScrollBarImageTransparency=.6,ScrollingDirection=aY.Y},s.Parent),{ScrollBarImageColor3="Glyph"})
aR(u,8,1,8)
s.Parent=u
function self.Fit()
u.Visible=s.Visible
u.Size=d(1,16,0,math.ceil(ag(s.AbsoluteSize.Y/self.W.Scale.Scale+2,ae(40,(self.MaxHeight or 9999)-t))))end
for v,w in ab{"AbsoluteSize","Visible"}do
s:GetPropertyChangedSignal(w):Connect(self.Fit)end
self.Fit()end)end
function cn(q,r,s,...)
local t=false
task.defer(function()
if not t then
q()end end)
e:SafeCallback(r,...)
e:SafeCallback(s,...)
t=true
q()end
function bv(q,r)
cn(function()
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
bv(self)end end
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
bu.KeyPicker(self._box,self,q,r)
return self end
function j:AddColorPicker(q,r)
bu.ColorPicker(self._box,self,q,r)
return self end
function j:AddSettings(q)
return self.Settings or bu.Settings(self._box,self,q or{})end
local function q(r,s,t,u,v)
local w=c("Frame",{Name="Accessories",BackgroundTransparency=1,AnchorPoint=ad(1,.5),Position=d(1,0,.5,0),Size=ai(0,1),AutomaticSize=aA.X,ZIndex=3})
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
function bU(r,s,t)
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
bU(self.Button,function()
return self.Tooltip or self.W.Slim and self.Name end,self.W)end
if rawget(self,"Button")then
s()else
self:Mount(s)end end
function cl(r,s,t,u,v)
local w,x=0,aL()
local function y()
if w==0 then
return end
local z,A=aD(t.Text,13,au.GothamMedium)*1.04+12,w
local B=v()
local C=z+B<=A
local D=ah(C and ag(A-z,ae(B,A*.52,104))or A)
x(s,"Size",d(1,0,0,C and f.RowHeight or f.RowHeight+22))
x(t,"Size",C and d(1,-D-8,1,0)or d(1,0,0,18))
x(u,"AnchorPoint",ad(1,1))
x(u,"Position",ai(1,1))
x(u,"Size",d(0,D,0,f.RowHeight))
return D end
r.Host:Track(s,function(z)
w=z
return y end)
return y end
function cm(r,s,t)
local u=c("Frame",{Name="Row",BackgroundTransparency=1,Size=d(1,0,0,t and ae(22,t+9)or f.RowHeight),LayoutOrder=s})
local v=g(as(u,{Name="Label",FontFace=ax,TextSize=t or 13,RichText=true,Size=d(1,-10,1,0),ZIndex=2}),{TextColor3="TextSecondary"})
local w={Row=u,Label=v}
local x,y
function w.SetControl(z,A)
x=z
z.AnchorPoint,z.Position=ad(1,.5),ai(1,.5)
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
local w,x=aG(v,u,t,16,3),13
if w then
w.Position,x=d(0,8,.5,0),24
g(w,{ImageColor3="Accent"})else
local y=g(c("Frame",{AnchorPoint=ad(0,.5),Position=ai(0,.5),Size=b(4,13),ZIndex=3},v),{BackgroundColor3="Accent"})
an(y,2)end
local y=g(as(v,{Text=t,TextSize=14,Position=b(x,0),Size=d(1,-x,1,0),ZIndex=3}),{TextColor3="TextPrimary"})
local z=g(c("Frame",{Name="Line",Position=d(0,0,1,3),Size=d(1,0,0,1),BackgroundTransparency=.9,ZIndex=3},v),{BackgroundColor3="Rim"})
return v,y,z end
local function s(t,u,v,w)
local x=c("Frame",{Name=u,Size=d(1,0,0,0),AutomaticSize=aA.Y,LayoutOrder=v},t)
if w then
x.BackgroundTransparency=1 else
bF(x,f.CardRadius)
aR(x,f.CardPadding,f.CardPadding,f.CardPadding,f.CardPadding)end
a1(x,9)
return x,x end
az.NewCard=s
function cD(t,u,v,w,x,y)
local z,A,B=bg(t,u),x.Name or"Groupbox",x.Collapsed==true
z.Name,z.Type,z.Place=A,"Groupbox",w
local C,D=string.format("%s/%s/%s",t.Info.Title,aq(u.Name),A),nil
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
F=F or g(as(self.Frame,{FontFace=ax,TextSize=12,TextWrapped=true,TextTruncate=aJ.None,Size=ai(1,0),AutomaticSize=aA.Y,LayoutOrder=0}),{TextColor3="TextMuted"})
F.Text,F.Visible=self.Description or"",self.Description~=nil end)end
z:Mount(function()
local G,H=s(nil,"Groupbox_"..A,w)
local I,J,K=r(H,aq(A),x.IconName or x.Icon)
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
Q=bQ(aw.Move,1,1-S,function(T)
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
bI("Folds",C)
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
local P=O==""and-5 or ag(aD(O,12,au.GothamBold)+2,I-24)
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
a8(A,9)
C=c("Frame",{Name="Lens",BackgroundTransparency=1,Position=d(0,0,0,3),Size=d(0,0,1,-6),ZIndex=3},A)
D=bH(C,be(C,7,3,false,true),{Axis="X",Width=0,MaxStretch=16,StretchPerSpeed=.04,Squash=2,PressX=0,PressY=0})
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
local M=L==I and h.TextPrimary or h.TextMuted
ac(L.Label,aa.Hover,{TextColor3=M})
if L.Sign then
ac(L.Sign,aa.Hover,{ImageColor3=M})end end end
if not(I and J)then
C.Visible=I~=nil end
F(not J)end
function z:SetMaxHeight(I)
x.MaxHeight=I
for J,K in ab(z.Tabs)do
K:SetMaxHeight(I)end end
function z:AddTab(I,J,K)
I=aq(I or"")
local L,M=bg(t,u),I:match"%S"and I or aq(#z.Tabs+1)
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
return z.ActiveTab==L and h.TextPrimary or h.TextMuted end
L.Label=g(as(L.Button,{Text=I,TextSize=12,TextXAlignment=ap.Center,Position=b(4,0),Size=d(1,-8,1,0),ZIndex=5}),{TextColor3=O})
L.Sign=J and aG(L.Button,J,nil,14,5)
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
A=g(as(nil,{Name="Label",Text=x.Text,FontFace=ax,TextSize=z,RichText=true,TextWrapped=true,TextTruncate=aJ.None,TextYAlignment=Enum.TextYAlignment.Top,Size=d(1,0,0,0),AutomaticSize=aA.Y,LineHeight=1.15,LayoutOrder=y}),{TextColor3="TextSecondary"})
x.Instance=A else
local B=cm(self,y,z)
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
local H=aL()
local I,J
local function K(L)
local M=D[L]
if M then
return M end
M={Name=g(as(I,{Name="Name",FontFace=ax,TextSize=13}),{TextColor3="TextSecondary"}),Value=g(as(I,{Name="Value",TextSize=13,TextXAlignment=ap.Right,TextTruncate=aJ.None}),{TextColor3="TextPrimary"})}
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
J=J or g(as(I,{Name="Title",FontFace=ax,TextSize=12,Size=d(1,0,0,16)}),{TextColor3="TextMuted"})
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
local V=aD(R.Shown,13,au.GothamBold)+6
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
S.Bar=S.Bar or a.Bar(I,3,br,H)
S.Bar(N+21,X,P,G,y.Max and 0 or ag(.6,(Q-1)*.2))else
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
O=aq(O)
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
Q=aq(Q or(S and ah(S*100+.5)/100 ..(y.Suffix or""))or P)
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
aK(A.Values)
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
z=aD(w,12,au.GothamMedium)/2+9
g(as(y,{Text=w,FontFace=ax,TextSize=12,TextXAlignment=ap.Center,Size=ai(1,1),ZIndex=3}),{TextColor3="TextMuted"})end
for A=0,1 do
local B=g(c("Frame",{AnchorPoint=ad(A,.5),Position=d(A,0,.5,0),Size=d(.5,-z,0,1),BackgroundTransparency=.55},y),{BackgroundColor3="Rim"})
c("UIGradient",{Rotation=A==0 and 0 or 180,Transparency=aT(0,1,1,.3)},B)end
if w then
return y end
local A=g(c("Frame",{AnchorPoint=ad(.5,.5),Position=ai(.5,.5),Size=b(4,4),BackgroundTransparency=.15},y),{BackgroundColor3="Accent"})
an(A,1)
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
return ar(1,1,1)end
return x.Risky and not x.Disabled and h.Danger or h.LensTint end
function w.Clear(x)
if x.Disabled then
return.95 end
return a.Painted.Buttons and.15 or x.Risky and.82 or.83 end
function w.Rim(x)
return x.Disabled and.9 or x.Risky and.55 or.76 end
function w.Light(x)
return x.Risky and h.Danger or h.Accent end
function w.Text(x)
return x.Risky and a.RiskyText()or h.TextPrimary end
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
local F=self:Control({Type=A[1]and"SubButton"or"Button",Text=D.Text or"Button",Func=D.Func or D.Callback,Risky=D.Risky==true,DoubleClick=D.DoubleClick==true,Icon=D.Icon or D.IconName},E,D,e.Buttons)
local G=#A+1
local H,I,J,K
local L
function F:_fit()
if not(K and L)then
return j._fit(F)end
local M=L-6-F._taken
local N=af(aD(H.Text,13,au.GothamBold)+2,0,ae(0,M-22))
local O=ah(6+(M-22-N)/2+.5)
K.Position=d(0,O+8,.5,0)
H.Position,H.Size=b(O+22,0),d(0,N,1,0)end
local function M()
if K then
K:Destroy()end
K=aG(F.Holder,F.Icon,nil,15,4)
if K then
K.Position=d(0,18,.5,0)
if not L then
L=false
self.Host:Track(F.Holder,function(N)
L=N
return F._fit end)
ao.Bind(H,F._fit)end
g(K,{ImageColor3=function()
return w.Text(F)end,ImageTransparency=function()
return F.Disabled and.55 or 0 end})end
H.Position=b(K and 30 or 6,0)
F:_fit()end
local function N()
if not z then
z=c("Frame",{Name="Buttons",BackgroundTransparency=1,Size=d(1,0,0,f.RowHeight),LayoutOrder=y},self.Frame)
c("UIListLayout",{FillDirection=Enum.FillDirection.Horizontal,SortOrder=Enum.SortOrder.LayoutOrder,Padding=aC(0,8)},z)end
local O=g(c("TextButton",{Name="Button",LayoutOrder=G,ClipsDescendants=true,Visible=F.Visible}),{BackgroundColor3=function()
return w.Color(F)end,BackgroundTransparency=function()
return w.Clear(F)end})
ao.Corner(O,9,"ButtonCorner",9)
g(c("UIGradient",{Transparency=aT(0,0,1,.2)},O),a4("Buttons",90))
I=g(ao.Border(O),{Color=F.Risky and"Danger"or"Rim"})
H=g(as(O,{Text=F.Text,TextSize=13,TextXAlignment=ap.Center,Size=d(1,-12,1,0),Position=b(6,0),ZIndex=4}),{TextColor3=function()
return w.Text(F)end})
local function P()
H.TextTransparency=F.Disabled and.55 or 0
if K then
K.ImageTransparency=H.TextTransparency end
I.Transparency=w.Rim(F)
ac(O,aa.Now,{BackgroundColor3=w.Color(F),BackgroundTransparency=w.Clear(F)})end
P()
F._paint=P
local Q
local function R(S)
if not Q and S then
Q=a.Grain(O,3,O.AbsoluteSize.X/x.Scale.Scale-8,25,328,a.ENDS,{ImageColor3=function()
return w.Light(F)end})
if not Q then
return end
Q.AnchorPoint,Q.Position,Q.Size=ad(.5,.5),ai(.5,.5),d(1,-8,0,25)
Q.ImageTransparency=1 end
if Q then
ac(Q,S and aa.Hover or aa.Leave,{ImageTransparency=S and a.Faint(.1)or 1})end end
local S,T=false,false
local function U(V)
if V==T or(V and a.Painted.Buttons)then
return end
T=V
ac(O,aa.Hover,{BackgroundColor3=V and w.Light(F)or w.Color(F)})
ac(O,aa.Hover,{BackgroundTransparency=V and 0 or w.Clear(F)-(S and.1 or 0)})
ac(H,aa.Hover,{TextColor3=V and aO()or w.Text(F)})
if K then
ac(K,aa.Hover,{ImageColor3=V and aO()or w.Text(F)})end
if Q then
Q.ImageColor3=V and aO()or w.Light(F)end end
local V,W
local function X(Y)
if not W then
if Y==0 then
return end
local Z=c("UIScale",{},O)
W=bQ(aw.Quick,aw.Give,0,function(_)
Z.Scale=1-_*.035 end,.004)end
W:Set(Y)
if Y==1 then
W.velocity+=20 end end
local function Y()
J=nil
H.Text=F.Text
F:_fit()
ac(H,aa.Hover,{TextColor3=w.Text(F)})
ac(V,aa.Exit,{Size=d(0,0,0,2)})end
O.MouseEnter:Connect(function()
if not F.Disabled then
S=true
ac(O,aa.Hover,{BackgroundTransparency=w.Clear(F)-.1})
ac(I,aa.Hover,{Transparency=.15,Color=w.Light(F)})
R(true)
at"Hover"end
F:_tip(O)end)
O.MouseLeave:Connect(function()
S=false
U(false)
ac(O,aa.Leave,{BackgroundTransparency=w.Clear(F)})
ac(I,aa.Leave,{Transparency=w.Rim(F),Color=F.Risky and h.Danger or h.Rim})
R(false)
X(0)
x:HideTooltip(O)end)
O.MouseButton1Down:Connect(function()
if F.Disabled then
return end
X(1)
U(true)end)
O.MouseButton1Up:Connect(function()
X(0)
U(false)end)
O.MouseButton1Click:Connect(function()
if F.Disabled then
return end
cL(O,3)
at(F.Risky and"Close"or"Press")
if F.DoubleClick and not D.Confirm and not J then
local Z={}
J=Z
H.Text="Click again to confirm"
F:_fit()
ac(H,aa.Hover,{TextColor3=h.Warning})
V=V or g(c("Frame",{Name="Fuse",AnchorPoint=ad(.5,1),Position=d(.5,0,1,0),ZIndex=4},O),{BackgroundColor3="Warning"})
V.Size=d(1,0,0,2)
ac(V,TweenInfo.new(v,Enum.EasingStyle.Linear),{Size=d(0,0,0,2)})
av(v,function()
if J==Z then
Y()end end)
return end
if J then
Y()end
if D.Confirm then
return x:Ask({Title=F.Text,Text=D.Confirm,Buttons={"Cancel",{Text=F.Text,Risky=F.Risky,Primary=true,Func=F.Func}}},O)end
e:SafeCallback(F.Func)end)
F.Holder,F._field,F._words,F._inset,F._taken=O,O,H,4,6
if F.Icon then
M()end
O.Parent=z
B()end
function F:SetText(O)
F.Text=O
if H and not J then
H.Text=O
F:_fit()end end
function F:SetIcon(O)
F.Icon=O
if H then
M()end end
function F:SetVisible(O)
j.SetVisible(F,O)
if H then
B()end end
function F:AddButton(...)
F.SubButton=C(u("Func",...))
return F.SubButton end
function F._gone()
aH(A,F)
if F.Type=="Button"then
for O,P in ab(table.clone(A))do
P:Destroy()end end
if z and A[1]then
B()elseif z then
z:Destroy()end end
aj(A,F)
self:Mount(N,F)
return F end
return C(u("Func",...))end end
bu.Settings=function(i,j,k)
local l=i.W
local m=(l.Level or 1)+1
local n=setmetatable({Level=m,OpenPopup=function(n,o,p,q,r)
l:OpenPopup(o,p,q,r or m)end,ClosePopup=function(n,o)
l:ClosePopup(o or m)end},{__index=l,__newindex=l})
local o=bK(n)
local p=bg(n,o)
p.Type,p.Parent,p.Within,p.Width="Settings",j,i,k.Width
local q,r,s,t,u
local function v(w)
s.Parent,s.Visible,s.Position,s.Size=n.Overlay,w,b(-4000,0),b(ag(p.Width or 250,n.Holder.Size.X.Offset-16),40)end
function o.Attach()
v(not o.Scope.hidden)end
local function w()
return math.ceil(t.AbsoluteContentSize.Y/n.Scale.Scale)+24 end
i:Mount(function()
q=g(c("TextButton",{Name="Gear",BackgroundTransparency=.84,TextSize=12,Size=b(24,24),LayoutOrder=700,ZIndex=5},j:_strip()),{BackgroundColor3="LensTint",TextColor3="TextSecondary",FontFace=bb.Bold.FontFace})
an(q,7)
b3(q,"Rim",.55)
r=aG(q,"settings",nil,15,5)
if r then
r.Position=ai(.5,.5)
g(r,{ImageColor3="TextSecondary"})else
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
s=c("ScrollingFrame",{Name="Content",BackgroundTransparency=1,CanvasSize=d(),ScrollBarThickness=2,ScrollingDirection=aY.Y,ZIndex=2},n.Overlay)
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
b_(o.Scope)
o:CatchUp()
local x,y=s.Size.X.Offset,ag(w(),n.Holder.Size.Y.Offset-40)
s.CanvasSize=b(0,w())
local z=c("Frame",{Name="SettingsCard",Size=b(x,0),ClipsDescendants=true})
bt(z,12,30)
n:PlacePopup(z,q,8,y)
s.Parent,s.Position,s.Size=z,d(),ai(1,1)
local A=aa.Pour(n,z,q,x,y,true)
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
local s=g(c("Frame",{Name="Switch",Size=b(j,k),LayoutOrder=1000,ZIndex=3}),{BackgroundColor3="Field",BackgroundTransparency=cv})
ao.Corner(s,n,"SwitchCorner",n)
local t=g(c("UIStroke",{},s),{Color=bR})
local u=bT(s,l,nil,6)
ao.Corner(u,o,"SwitchCorner",n)
local v,w,x
local y=a.Lit(r,cr)
local function z()
v=ce(s,4,y,"Toggles")
w=v:FindFirstChildOfClass"UIGradient"
ao.Corner(v,n,"SwitchCorner",n)
v.Size=ai(1,1)
v.BackgroundTransparency=1
x=ci(v,5,cz,.1)
x.from=64
x.Label.Size=b(20,20)
x:Fit(26)
x:Draw()end
local A,B,C=r.Value and 1 or 0,0,0
local D=aL()
local function E()
local F=ag(6,ak(B)*1.2)+C*5
local G=m+(l-m)*A
local H=G-2*A+F
local I=G-ag(3,F*.3)
local J=k/2
local K=J+(j-k)*A+(.5-af(A,0,1))*C*5
D(u,"Position",b(K,k/2))
D(u,"Size",b(H,I))end
local F=bQ(aw.Move,aw.Give,A,function(F,G)
A,B=F,G
E()end,.002)
local G
local function H()
local I,J=r.Value,h.Knob
if not I then
J=cK()elseif not a.Current.paint.Knobs and h.Knob.G<=.5 then
J=ar(1,1,1)end
return J,r.Disabled and(I and.3 or.5)or 0 end
g(u,{BackgroundColor3=function()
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
ac(v,aa.Hover,{BackgroundTransparency=I()})end
ac(u,aa.Hover,{BackgroundColor3=O})
u.BackgroundTransparency=P
if N then
x:Wake(1.2)end end end
function J.dim()
K.forget()
J.render(true)
if not v then
return end
w.Color=y()
ac(v,aa.Now,{BackgroundTransparency=I()})end
function J.press(M)
if not G then
if M==0 then
return end
G=bQ(aw.Quick,aw.Give,0,function(N)
if N==C then
return end
C=N
E()end,.002)end
G:Set(M)end
function J.hold(M,N,O)
local P=(M.Position.X-s.AbsolutePosition.X)/N
local Q,R,S,T=M.Position,nil,j-k,nil
J.press(1)
aW(M,function(U)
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
local t=c("Frame",{Name="Checkbox",Size=b(20,20),LayoutOrder=1000,ZIndex=3})
a8(t,7,true)
local u=a.Lit(s,cr)
local v=ce(t,4,u,"Toggles")
v.AnchorPoint,v.Position=ad(.5,.5),ai(.5,.5)
ao.Corner(v,7,"ButtonCorner",9)
local w=v:FindFirstChildOfClass"UIGradient"
local function x()
return s.Value and(s.Disabled and.6 or 0)or 1 end
local function y()
return ai(s.Value and 1 or.6,s.Value and 1 or.6)end
local z=cB(t,5)
local A,B={},i()
function A.render(C)
local D=s.Value
if B.already(D,C)then
return end
if C then
v.BackgroundTransparency,v.Size=x(),y()else
ac(v,aa.Hover,{BackgroundTransparency=x()})
ac(v,D and aa.Enter or aa.Exit,{Size=y()})end
z(D,C)end
function A.dim()
w.Color=u()
B.forget()
A.render(true)
ac(v,aa.Now,{BackgroundTransparency=x()})end
r.SetControl(t,20)
return A end
function az:AddToggle(r,s)
s=s or{}
local t,u=self.W,self.Host
local v=self:Control({Type="Toggle",Value=s.Default==true,Text=s.Text or aq(r),Risky=s.Risky==true},r,s,e.Toggles)
local w=s.Checkbox==true or e.ForceCheckbox
local x=self:NextOrder()
local y,z
local A
local function B()
if v.Risky then
return a.RiskyText()end
return v.Value and h.TextPrimary or h.TextSecondary end
local function C()
y.Label.TextTransparency=v.Disabled and.5 or 0
z.dim()end
self:Mount(function()
y=cm(self,x)
y.Label.Text=v.Text
g(y.Label,{TextColor3=B})
z=if w then q(y,v)else p(y,v)
local D=g(c("TextButton",{Name="Hitbox",AnchorPoint=ad(.5,.5),Position=ai(.5,.5),Size=d(1,8,1,6),BackgroundTransparency=1,ZIndex=1},y.Row),{BackgroundColor3="LensTint"})
local E
D.MouseEnter:Connect(function()
if not v.Disabled then
E=E or an(D,11)
ac(D,aa.Hover,{BackgroundTransparency=.94})
if z.hover then
z.hover(true)end
at"Hover"end
v:_tip(D)end)
D.MouseLeave:Connect(function()
ac(D,aa.Leave,{BackgroundTransparency=1})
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
ac(y.Label,aa.Hover,{TextColor3=F})end
A=F end
for E,F in ab(v.Addons)do
if F.SyncToggleState then
F.Toggled=v.Value end end
bv(v)end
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
z=ae(aD(q(n.Min),12,au.GothamBold),aD(q(n.Max),12,au.GothamBold))+14
if not t then
return end
x=ae(62,aD(n.Text,13,au.GothamMedium)+10)
y=ae(46,z)end
A()
local B=g(as(u,{Name="Label",Text=n.Text,FontFace=ax,TextSize=13,Size=t and d(0,x,1,0)or d(1,-z,0,18),ZIndex=2}),{TextColor3="TextSecondary"})
local C=g(as(u,{Name="Value",TextSize=12,FontFace=bo,TextTruncate=aJ.None,TextXAlignment=ap.Right,AnchorPoint=ad(1,t and.5 or 0),Position=t and d(1,0,.5,0)or d(1,0,0,0),ZIndex=2}),{TextColor3="TextPrimary"})
local D=g(c("Frame",{Name="Tube",AnchorPoint=ad(0,t and.5 or 1),Position=t and d(0,x,.5,0)or d(0,0,1,0),Size=d(1,-x-y,0,v),ZIndex=2},u),{BackgroundColor3="Field",BackgroundTransparency=cv})
ao.Bind(c("UICorner",{},D),b7)
g(c("UIStroke",{Transparency=.78},D),{Color=bR})
local E=a.Lit(n,cI)
local F=ce(D,3,E,"Sliders")
ao.Bind(c("UICorner",{},F),b7)
local G=ci(F,4,cA,.1)
local H=bT(D,v-4,nil,6)
ao.Bind(c("UICorner",{},H),k)
local I,J
local K=aL()
local L={}
local function M()
local N=n.Max-n.Min
local O=n.Rounding==0 and N>=2 and N<=12 and ah(N-1)or 0
for P=1,ae(O,#L)do
local Q=L[P]
if not Q then
Q={Frame=c("Frame",{AnchorPoint=ad(.5,.5),Size=b(2,6),ZIndex=5},D)}
an(Q.Frame,1)
g(Q.Frame,{BackgroundColor3=function()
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
O=aD(Q,12,au.GothamBold)+4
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
I=g(as(D,{Name="Bubble",Text=N,TextSize=11,TextTruncate=aJ.None,TextXAlignment=ap.Center,AnchorPoint=ad(.5,1),Size=b(O+12,20),BackgroundTransparency=0,ZIndex=8}),{BackgroundColor3="Accent",TextColor3=aO})
an(I,6)
J=c("UIScale",{Scale=0},I)end
ac(J,R and aa.Enter or aa.Exit,{Scale=R and 1 or 0})end
local R=c("TextButton",{Name="Hitbox",BackgroundTransparency=1,Position=b(0,-4),Size=d(1,0,1,8),ZIndex=10},D)
local S=aL()
local T,U=false,false
local V,W
local X,Y=0,0
local Z=0
local _,a2=0,0
local bm,bw=0,0
local bL,co=0,0
local cE=0
local function cF()
local cN=w+4
local cO=ah(cN*(1-X)+.5)
K(F,"Size",d(X,cO,1,0))
G:Fit(X*cE+cO,v)
local cP=ag(4,ak(Y)/160)
local cQ=(X>.5 and 1 or-1)*bL-math.sign(Y)*cP/2
K(H,"Position",d(X,cO-cN/2+cQ,.5,0))
K(H,"Size",b(w+bm*3+cP-bL*2,v-4+bm*2-cP*.3+bL))
if I then
K(I,"Position",d(X,cO-cN/2,0,-5))end
for cR,cS in ab(L)do
local cT=cS.Pct<=X+.001
cS.Lit=cT
S(cS.Frame,"BackgroundColor3",cT and h.Knob or h.Glyph)
S(cS.Frame,"BackgroundTransparency",cT and 1 or.6)end end
s:Track(D,function(cN)
cE=cN
return cF end)
local cN
if t then
s:Track(u,function(cO)
cN=function()
local cP=ah(af(cO-y-52,0,x))
K(B,"Size",d(0,ae(0,cP-8),1,0))
K(D,"Position",d(0,cP,.5,0))
D.Size=d(1,-cP-y,0,v)end
return cN end,true)end
local function cO()
A()
if cN then
cN()elseif not t then
K(B,"Size",d(1,-z,0,18))end end
local cP=v
local cQ=aB.Room*a3()
ao.Bind(u,function()
v,w=i(),j()
u.Size=d(1,0,0,t and ae(f.RowHeight,v)or 22+v)
if cQ~=aB.Room*a3()then
cQ=aB.Room*a3()
cO()
local cR=N
if cR then
N=nil
P(cR)end end
if v==cP then
return end
cP=v
D.Size=d(1,D.Size.X.Offset,0,v)
M()
cF()end)
local function cR(cS)
if n.Max==n.Min then
return 0 end
return af((cS-n.Min)/(n.Max-n.Min),0,1)end
X=cR(n.Value)
local function cS(cT)
if not W then
return cT end
local cU=cT*W
local cV=ah(cU+.5)
local cW=(cU-cV)*2
return(cV+math.sign(cW)*ak(cW)^2.2/2)/W end
local cT={Whole=true}
function cT:Step(cU)
local cV=ae(1,cE-w-4)
local cW,cX=cR(n.Value),0
if V then
cW=cS(af(V,0,1))
Z+=((cW-X+_)*cV/cU-Z)*(1-math.exp(-cU/.04))
_,a2=am.Solve(_,a2,0,aw.Grip,1,cU)
X,Y=cW+_,Z+a2*cV
cX=ag(1,ae(-V,V-1,0)*cV/40)else
local cY
X,cY=am.Solve(X,Y/cV,cW,aw.Move,aw.Give,cU)
Y=cY*cV
if X<0 or X>1 then
X,co,Y=af(X,0,1),co+ag(8,ak(Y)/40),0 end end
local cY=U and 1 or T and.4 or 0
bm,bw=am.Solve(bm,bw,cY,U and aw.Quick or aw.Move,aw.Give,cU)
bL,co=am.Solve(bL,co,cX,aw.Quick,aw.Give,cU)
if ak(X-cW)*cV>.15 or ak(Y)>3 or ak(a2)*cV>3 or ak(bm-cY)+ak(bL-cX)>.02 or ak(bw)+ak(co)>.4 then
return true end
X,Y,_,a2,bm,bw,bL,co=cW,0,0,0,cY,0,cX,0
return false end
function cT:Render()
G.drive=U and 3+ag(15,ak(Y)/40)or nil
cF()end
local cU=0
local function cV(cW)
local cX,cY=D.AbsolutePosition.X,D.AbsoluteSize.X
if cY<=0 then
return end
local cZ=(w+4)/2*r.Scale.Scale
local c_=V
V=(cW-cU-cX-cZ)/ae(1,cY-cZ*2)
if c_ and(V>=1 and c_<1 or V<=0 and c_>0)then
co+=ag(8,ak(Y)/40)
at"End"end
task.spawn(n.SetValue,n,n.Min+(n.Max-n.Min)*af(V,0,1))
am.Wake(cT)end
local function cW(cX,cY)
local cZ=ah((n.Max-n.Min)*10^n.Rounding+.5)
W=cZ>=1 and cE/cZ>=10 and cZ or nil
local c_=X
V,Z=X,0
cU=cX-D.AbsolutePosition.X-((w+4)/2+X*(cE-w-4))*r.Scale.Scale
if not cY then
cU=0
cV(cX)end
_,a2=c_-cS(af(V,0,1)),cY and 0 or Y/ae(1,cE-w-4)end
local function cX(cY)
U=cY
at(cY and"Press"or"ToggleOff")
G:Hold(cY)
Q(cY)
am.Wake(cT)end
R.MouseEnter:Connect(function()
if not n.Disabled then
T=true
G:Hover(true)
at"Hover"
am.Wake(cT)end
n:_tip(R)end)
R.MouseLeave:Connect(function()
T=false
G:Hover(false)
am.Wake(cT)
r:HideTooltip(R)end)
R.InputBegan:Connect(function(cY)
if not aP(cY)or n.Disabled or U then
return end
local cZ=cY.UserInputType==aI.Touch
local c_,c0=cY.Position,nil
local c1=D.AbsolutePosition.X+((w+4)/2+X*(cE-w-4))*r.Scale.Scale
local c2=ak(c_.X-c1)<=(w/2+(cZ and 14 or 3))*r.Scale.Scale
local function c3(c4)
c0=cZ and R:FindFirstAncestorWhichIsA"ScrollingFrame"
if c0 then
c0.ScrollingEnabled=false end
cX(true)
cW(c4,c2)end
if c2 or not cZ then
c3(c_.X)end
local c4=false
aW(cY,function(c5)
if n.Disabled then
return end
if not U and not c4 then
local c6,c7=ak(c5.X-c_.X),ak(c5.Y-c_.Y)
if ae(c6,c7)<8 then
return end
c4=c7>c6
if not c4 then
c3(c5.X)end end
if U then
cV(c5.X)end end,function(c5,c6)
if not U then
if c4 or c6 or n.Disabled then
return end
c3(c_.X)end
if c0 then
c0.ScrollingEnabled=true end
V,_,a2=nil,0,0
Y=af(c5.X/r.Scale.Scale*.3,-160,160)
cX(false)end)end)
local cY
local cZ=c("TextButton",{Name="Type",BackgroundTransparency=1,AnchorPoint=ad(1,1),Position=d(1,4,1,0),Size=d(1,12,1,3),ZIndex=11},C)
cZ.MouseButton1Click:Connect(function()
if n.Disabled or cY or o.AllowRightClickInput==false then
return end
cY=c("TextBox",{Name="Number",BackgroundTransparency=1,TextXAlignment=ap.Right,TextSize=12*a3(),FontFace=aB.Bold,TextColor3=br(),Text=string.format("%."..n.Rounding.."f",n.Value),ClearTextOnFocus=false,AnchorPoint=C.AnchorPoint,Position=C.Position,Size=b(ae(t and y-10 or 64,O),18),ZIndex=12},u)
c("Frame",{BackgroundColor3=br(),AnchorPoint=ad(1,1),Position=ai(1,1),Size=b(ae(28,O),1),ZIndex=12},cY)
C.Visible=false
cY.FocusLost:Connect(function()
local c_=cY.Text
local c0,c1=c_:match"^(%D*%d+),(%d+)%D*$"
if c1 and(#c1~=3 or c0:match"^%D*0$")then
c_=c_:gsub(",",".")end
local c2=not n.Disabled and(tonumber(c_)or tonumber((c_:gsub("[^%d%.%-]",""))))
cY:Destroy()
cY,C.Visible=nil,true
if c2 then
task.spawn(n.SetValue,n,c2)end end)
cY:CaptureFocus()
cY.CursorPosition,cY.SelectionStart=#cY.Text+1,1 end)
local c_={Holder=u,Label=B,Refit=cO}
function c_.range()
cO()
M()
cF()end
function c_.show(c0)
P(q(n.Value))
if V then
return end
if c0 then
if X~=cR(n.Value)then
am.Wake(cT)end else
X,Y=cR(n.Value),0
cF()end end
function c_.changed(c0)
if c0 then
G:Wake(1.2)end
if U then
at("Tick",.9+.25*cR(n.Value))end end
function c_.disable(c0)
B.TextTransparency=c0 and.5 or 0
C.TextTransparency=c0 and.5 or 0
F:FindFirstChildOfClass"UIGradient".Color=E()
F.BackgroundTransparency=c0 and.6 or 0
G:Show(not c0,true)
H.BackgroundTransparency=c0 and.3 or 0 end
return c_ end
function az:AddSlider(m,n)
n=n or{}
local o=self.Host
local p=self:Control({Type="Slider",Min=n.Min or 0,Max=n.Max or 100,Rounding=n.Rounding or 0,Suffix=n.Suffix or"",Prefix=n.Prefix or"",Text=n.Text or aq(m),Compact=n.Compact==true,HideMax=n.HideMax},m,n,e.Options)
local q=self:NextOrder()
local r
local function s(t)
local u=n.FormatDisplayValue and n.FormatDisplayValue(p,t)
if u~=nil then
return aq(u)end
local v=p.Rounding>0 and string.format("%."..p.Rounding.."f",t)or aq(ah(t+.5))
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
bv(p,u)end end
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
p.Prefix=aq(u or"")
if r then
r.show(false)
r.Refit()end end
function p:SetSuffix(u)
p.Suffix=aq(u or"")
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
z=aq(if v then v(y)else z)
local B=if v then z:gsub("<.->","")else z
aj(u,{Key=x,Raw=y,Label=z,Plain=B,Image=q.ValueImages[x]or q.ValueImages[y]or A or nil})end
if q.SpecialType=="Player"then
for x,y in ab(a9:GetPlayers())do
if y~=a9.LocalPlayer or o.ExcludeLocalPlayer==false then
w(y.Name,y,y.DisplayName,o.EnablePlayerImages and"rbxthumb://type=AvatarHeadShot&id="..y.UserId.."&w=48&h=48")end end elseif q.SpecialType=="Team"then
for x,y in ab(aQ"Teams":GetTeams())do
w(y.Name,y,y.Name)end elseif#q.Values>0 then
for x,y in ab(q.Values)do
if al(y)=="table"and y.DropdownDivider then
aj(u,{Divider=true,Title=y.Title and aq(y.Title),Plain=""})else
w(y,y,y)end end else
local x={}
for y in pairs(q.Values)do
aj(x,y)end
table.sort(x,function(y,z)
return aq(y)<aq(z)end)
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
aj(x,w and aq(w(if q.Multi then A.Raw else aq(A.Raw)))or A.Label)
y=y or A.Image end end
return x,y end
local x=q.Value
if x==nil or not table.find(q.Values,x)then
return{}end
return{aq(x)}end
local function w(x,y,z)
local A=aG(x,y,nil,18,4)
if not A then
return nil end
A.Position=d(0,z,.5,0)
if A.ImageRectSize.X>0 then
A.ImageColor3=h.TextSecondary else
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
B.Position=b(H and 36 or 12,0)
q:_fit()end
if#K==0 then
I(o.Placeholder or"Select...",h.TextMuted)else
local M=table.concat(K,", ")
if#K>1 and aD(M,13,au.GothamMedium)>F+B.Size.X.Offset-4 then
M=#K.." picked"end
I(M,h.TextPrimary)end end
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
T=ae(T,ag(320,aD(V.Plain,13,au.GothamMedium)*1.05+62+S))end end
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
local function bm(bw)
return _+af(bw,1,a2)*i end
local bw=bm(#O)
local bL=c("Frame",{Name="DropdownDrawer",Size=b(T,0),ClipsDescendants=true,ZIndex=1},nil)
bt(bL,12,40)
p:PlacePopup(bL,z,6,bw)
if Y then
bL.Position=b(X-T,bL.Position.Y.Offset)end
local co
local cE
if P then
local cF=aG(bL,"search",nil,15,3)
if cF then
cF.Position=b(21,22)
g(cF,{ImageColor3="TextMuted"})end
g(c("Frame",{Position=b(10,Q+1),Size=d(1,-20,0,1),BackgroundTransparency=.82,ZIndex=3},bL),{BackgroundColor3="Rim"})
cE=g(c("TextBox",{BackgroundTransparency=1,Position=b(36,4),Size=d(1,-46,0,Q-2),Text="",PlaceholderText="Search",FontFace=ax,TextSize=13,TextXAlignment=ap.Left,ClearTextOnFocus=false,ZIndex=3},bL),{TextColor3="TextPrimary",PlaceholderColor3="TextMuted",FontFace=bb.Medium.FontFace})
ba(cE)end
local cF=c("ScrollingFrame",{BackgroundTransparency=1,Position=b(0,6+Q),Size=d(1,0,1,-_),CanvasSize=d(),ScrollBarThickness=2,ScrollingDirection=aY.Y,ZIndex=2},bL)
g(cF,{ScrollBarImageColor3="Accent"})
local cN=c("Frame",{BackgroundTransparency=1,Position=b(6,0),Size=d(1,-12,0,i),Visible=false,ZIndex=2},cF)
local cO=g(c("Frame",{AnchorPoint=ad(.5,.5),Position=ai(.5,.5),Size=ai(1,1),BackgroundTransparency=.92,ZIndex=2},cN),{BackgroundColor3="LensTint"})
an(cO,8)
local cP=bH(cN,cO,bZ.ListLens)
local cQ=cq{{cO,"BackgroundTransparency"}}
cQ(0)
local cR
local cS=bw-_
local cT,cU,cV,cW={},{},{},{}
K=function()
for cX,cY in pairs(cW)do
cY()end end
local cX=q.Multi and q.DragSelect and not e.IsMobile
local function cY(cZ,c_)
local c0=q.Value
local function c1(c2)
if not M then
return end
local c3=af((c2.Y-cF.AbsolutePosition.Y+cF.CanvasPosition.Y)//(i*p.Scale.Scale)+1,1,#cU)
q.Value=table.clone(c0)
for c4=ag(cZ,c3),ae(cZ,c3)do
local c5=cU[c4].Key
if c5~=nil and not q.DisabledValues[c5]then
q.Value[c5]=not c0[c5]or nil end end
J()
if K then
K()end end
c1(c_.Position)
aW(c_,c1,L)end
local function cZ(c_)
local c0=cU[c_]
local c1=(c_-1)*i
if c0.Divider then
return aj(cT,(a.Divider(cF,c0.Title,{Position=b(12,c1),Size=d(1,-24,0,i),ZIndex=3})))end
local c2=c("TextButton",{Name=c0.Label,BackgroundTransparency=1,Position=b(6,c1),Size=d(1,-12,0,i),ZIndex=3},cF)
aj(cT,c2)
local c3=q.DisabledValues[c0.Key]
local c4=c0.Image and w(c2,c0.Image,19)
if c4 and c3 then
c4.ImageTransparency=.55 end
local c5=as(c2,{Text=c0.Label,FontFace=ax,TextSize=13,RichText=c0.Label~=c0.Plain or nil,Position=b(10+S,0),Size=d(0,T-52-S,1,0),TextColor3=u(c0.Key)and h.TextPrimary or h.TextSecondary,TextTransparency=c3 and.55 or 0,ZIndex=4})
local c6,c7
local function c8()
c6=be(c2,8,2)
c6.Size,c6.BackgroundTransparency=d(1,0,1,-2),1
c7=bG(c2,4,20,20,6)
c7.Position=d(0,T-30,.5,0)
local c9=aG(c7,"check",nil,14,5)
if c9 then
c9.Position,c9.ImageColor3=ai(.5,.5),aO()end end
local c9
local function da(db)
local dc=u(c0.Key)
if dc==c9 then
return end
c9=dc
local dd=dc and h.TextPrimary or h.TextSecondary
if dc and not c6 then
c8()end
if c6 then
c7.Visible=dc
local de=dc and cg()or 1
if db then
c6.BackgroundTransparency=de else
ac(c6,aa.Hover,{BackgroundTransparency=de})end end
if db then
c5.TextColor3=dd else
ac(c5,aa.Hover,{TextColor3=dd})end end
da(true)
cW[c_]=da
c2.MouseEnter:Connect(function()
cP:SetTarget(c1)
if not cN.Visible then
cP:Snap()end
cN.Visible=true
if not cR then
cQ(1,aa.Hover)end
cR=c_
if not u(c0.Key)then
ac(c5,aa.Hover,{TextColor3=h.TextPrimary})end end)
c2.MouseLeave:Connect(function()
task.defer(function()
if cR~=c_ or not c2.Parent then
return end
cR=nil
cQ(0,aa.Leave)end)
if not u(c0.Key)then
ac(c5,aa.Leave,{TextColor3=h.TextSecondary})end end)
if cX then
return c2.InputBegan:Connect(function(db)
if not c3 and db.UserInputType==aI.MouseButton1 then
cY(c_,db)end end)end
c2.MouseButton1Click:Connect(function()
if c3 then
return end
if q.Multi then
q.Value[c0.Key]=(not q.Value[c0.Key])or nil
task.spawn(L)else
if q.Value==c0.Key and q.AllowNull then
q.Value=nil else
q.Value=c0.Key end
task.spawn(L)
if M then
p:ClosePopup()end end end)end
local function c_()
local c0=ae(0,#cU*i-cS)
local c1=af(cF.CanvasPosition.Y/p.Scale.Scale,0,c0)
local c2=ae(1,ah(c1/i)-1)
local c3=ag(#cU,math.ceil((c1+cS)/i)+2)
for c4=c2,c3 do
if not cV[c4]then
cV[c4]=true
cZ(c4)end end end
local c0
local function c1(c2)
for c3,c4 in ab(cT)do
c4:Destroy()end
aK(cT)
aK(cU)
aK(cV)
aK(cW)
local c3=c2 and c2~=""and a.Lower(c2)or nil
local c4
for c5,c6 in ab(O)do
if c3 and c6.Divider then
c4=c6 elseif not c3 or a.Lower(c6.Plain):find(c3,1,true)then
if c4 then
aj(cU,c4)end
c4=nil
aj(cU,c6)end end
cF.CanvasSize=b(0,#cU*i)
c_()
if#cU==0 and not c0 then
c0=g(as(cF,{FontFace=ax,TextSize=13,TextXAlignment=ap.Center,Size=d(1,0,0,i),ZIndex=4}),{TextColor3="TextMuted"})end
if c0 then
c0.Visible,c0.Text=#cU==0,c3 and"Nothing found"or"Nothing here yet"end
if co then
co.Fit(bm(#cU))end end
cF:GetPropertyChangedSignal"CanvasPosition":Connect(c_)
c1(nil)
if cE then
cE:GetPropertyChangedSignal"Text":Connect(function()
cN.Visible,cR=false,nil
cQ(0)
c1(cE.Text)end)end
if Z>0 then
local function c2(c3,c4,c5)
local c6=g(c("TextButton",{Name=c3,Text=c3,BackgroundTransparency=.88,TextSize=12,AnchorPoint=ad(c4,1),Position=d(c4,6-12*c4,1,-6),Size=d(.5,-9,0,Z-8),ZIndex=4},bL),{TextColor3="TextPrimary",BackgroundColor3="LensTint",FontFace=bb.Bold.FontFace})
an(c6,8)
b3(c6,"Rim",.6)
c6.MouseEnter:Connect(function()
ac(c6,aa.Hover,{BackgroundTransparency=.78})end)
c6.MouseLeave:Connect(function()
ac(c6,aa.Leave,{BackgroundTransparency=.88})end)
ba(c6)
c6.MouseButton1Click:Connect(c5)end
local function c3(c4)
local c5=false
for c6,c7 in ab(cU)do
if not c7.Divider and u(c7.Key)~=c4 and not q.DisabledValues[c7.Key]then
q.Value[c7.Key],c5=c4 or nil,true end end
if c5 then
task.spawn(L)end end
c2("Pick all",0,function()
c3(true)end)
c2("Clear",1,function()
c3(false)end)end
ac(A,aa.Hover,{Transparency=.35})
C(true)
co=aa.Pour(p,bL,z,T,bw)
p:OpenPopup(co.Shell,function()
M,K=false,nil
ac(A,aa.Leave,{Transparency=q.Disabled and.9 or.78})
C(false)
co.Close()end)end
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
for R,S in ab{a9.PlayerAdded,a9.ChildRemoved}do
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
x=c("Frame",{Name="Dropdown",BackgroundTransparency=1,Size=d(1,0,0,s and f.RowHeight+22 or f.RowHeight),LayoutOrder=r,Visible=q.Visible})
if s then
y=g(as(x,{Text=q.Text,FontFace=ax,TextSize=13,Size=d(1,0,0,18)}),{TextColor3="TextSecondary"})end
z=c("TextButton",{Name="Field",AnchorPoint=ad(0,1),Position=d(0,0,1,0),Size=d(1,0,0,f.RowHeight),ZIndex=2},x)
A=a8(z,9)
B=as(z,{FontFace=ax,TextSize=13,Position=b(12,0),Size=d(1,-40,1,0),ZIndex=3})
local S
C,S=b5(z,3)
q._field,q._words,q._inset,q._taken=z,B,28,28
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
for W,X in ab(t())do
if#X.Plain>U then
U,V=#X.Plain,X.Plain end end
if q.Multi then
V="10 picked"end
return aD(V,13,au.GothamMedium)*1.06+6-B.Size.X.Offset end
if s then
local U=cl(R,x,y,z,T)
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
return B.Text==(o.Placeholder or"Select...")and h.TextMuted or h.TextPrimary end})
local U=cw(z,A,q,B,y)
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
local k=self:Control({Type="Input",Value=aq(j.Default or""),Numeric=j.Numeric==true,Finished=j.Finished==true or j.VerifyValue~=nil,MaxLength=j.MaxLength,Text=j.Text,Placeholder=j.Placeholder or"",ClearTextOnFocus=j.ClearTextOnFocus==true,ClearTextOnBlur=j.ClearTextOnBlur==true,AllowEmpty=j.AllowEmpty~=false,EmptyReset=j.EmptyReset or"---",VerifyValue=j.VerifyValue},i,j,e.Options)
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
bv(k,A)end
self:Mount(function()
q=c("Frame",{Name="Input",BackgroundTransparency=1,Size=d(1,0,0,m and f.RowHeight+22 or f.RowHeight),LayoutOrder=l,Visible=k.Visible})
if m then
r=g(as(q,{Text=k.Text,FontFace=ax,TextSize=13,Size=d(1,0,0,18)}),{TextColor3="TextSecondary"})end
t=c("Frame",{Name="Field",AnchorPoint=ad(0,1),Position=d(0,0,1,0),Size=d(1,0,0,f.RowHeight),ClipsDescendants=true,ZIndex=2},q)
local A=a8(t,9)
u=g(c("TextBox",{BackgroundTransparency=1,Position=b(12,0),Size=d(1,-24,1,0),Text=p,PlaceholderText=k.Placeholder,TextSize=13,FontFace=ax,TextXAlignment=ap.Left,TextTruncate=aJ.AtEnd,ClearTextOnFocus=k.ClearTextOnFocus,ZIndex=3},t),{TextColor3="TextPrimary",PlaceholderColor3="TextMuted",FontFace=bb.Medium.FontFace})
ba(u)
if k.MaxLength then
s=g(as(t,{TextSize=11,FontFace=ax,TextXAlignment=ap.Right,AnchorPoint=ad(1,0),Position=d(1,-12,0,0),ZIndex=3}),{TextColor3="TextMuted"})end
local B=cw(t,A,k,u,r)
function x()
u.TextEditable=not k.Disabled
B()end
k._paint,k._field,k._words,k._inset,k._taken=x,t,u,s and 16 or 5,12
local C
local function D()
C=C or bQ(aw.Quick,.35,0,function(E)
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
ac(A,aa.Hover,{Transparency=.1,Color=h.Accent})end)
u.FocusLost:Connect(function(E)
ac(A,aa.Leave,{Transparency=.78,Color=bR()})
if not k.Finished or u.Text==k.Value then
return end
if E then
task.spawn(k.SetValue,k,u.Text)elseif k.ClearTextOnBlur then
u.Text=k.Value end end)
bU(t,function()
return k:_says()end,self.W)
y()
if k.Disabled then
x()end
local E=0
local F=m and cl(self,q,r,t,function()
local F=k.MaxLength and aD(("n"):rep(ag(k.MaxLength,60)),13,au.GothamMedium)or 0
return ae(110,F+E+28,aD(k.Placeholder,13,au.GothamMedium)+E+28)end)
function v()
if s then
local G=aD(("0"):rep(#aq(k.MaxLength)*2).."/",11,au.GothamMedium)+8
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
A=o(n(aq(A or"")))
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
local y=c("Frame",{BackgroundTransparency=1,Size=d(1,-4,0,p.Row),ZIndex=3},v)
local z=c("Frame",{Name="Cap",AnchorPoint=ad(0,.5),Position=d(0,0,.5,0),ZIndex=3},y)
an(z,6)
local A=c("UIStroke",{},z)
local B=as(z,{TextSize=12,TextXAlignment=ap.Center,TextTruncate=aJ.None,Size=ai(1,1),ZIndex=4})
local C=as(y,{FontFace=ax,TextSize=13,ZIndex=3})
local D=as(y,{FontFace=ax,TextSize=12,TextXAlignment=ap.Right,TextTruncate=aJ.None,AnchorPoint=ad(1,0),Position=ai(1,0),Size=d(0,50,1,0),ZIndex=3})
local E={Row=y,Cap=z,Rim=A,Key=B,Label=C,Mode=D,Paint=aL()}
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
for D,E in ab(i)do
if not E.NoUI and E.MenuVisible and E.Value~="None"then
y[E]=o(E.Modifiers,ca(E.Value))
B=ae(B,aD(y[E],12,au.GothamBold)+14)
C=ae(C,aD(E.Text,13,au.GothamMedium)*1.06)end end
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
I(G.Cap,"BackgroundColor3",F and h.Accent or h.LensTint)
I(G.Cap,"BackgroundTransparency",F and 0 or.88)
H(G.Rim,"Color",h.Rim)
I(G.Rim,"Transparency",F and.4 or.7)
H(G.Key,"Text",y[E])
I(G.Key,"TextColor3",F and aO()or h.TextSecondary)
H(G.Label,"Position",b(B+10,0))
H(G.Label,"Size",d(1,-B-62,1,0))
H(G.Label,"Text",E.Text)
I(G.Label,"TextColor3",F and h.TextPrimary or h.TextSecondary)
H(G.Mode,"Text",if F then"On"elseif E.Mode=="Toggle"then"Off"else E.Mode)
I(G.Mode,"TextColor3",F and br()or h.TextMuted)end end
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
function aV.KeybindFrame(w)
local x=aL()
local y=1
local z=c("Frame",{Name="Keybinds",BackgroundTransparency=1,Position=d(0,0,.4,0),Size=b(p.Width,p.Head),Visible=false,ZIndex=150},w)
local A=c("UIScale",{},z)
local B=c("TextButton",{Name="Body",BackgroundColor3=ar(1,1,1)},z)
an(B,p.Radius)
g(c("UIGradient",{Rotation=90},B),{Color=b2})
g(c("UIStroke",{ApplyStrokeMode=a6.Border},B),{Color="Rim",Transparency=bs})
bB(B,p.Radius,.8,2)
local C=bC(B,21,"ShadowTransparency",0)
C.Parent=z
local D={bS(z,2),bS(z,2)}
local E=aG(z,"keyboard",nil,17,3)
if E then
E.Position=b(p.Pad+8,20)
g(E,{ImageColor3="TextMuted"})end
g(as(z,{Text="Keybinds",TextSize=14,Position=b(E and 39 or p.Pad,10),Size=d(1,-110,0,20),ZIndex=3}),{TextColor3="TextPrimary"})
local F=g(as(z,{FontFace=ax,TextSize=12,Text="",TextXAlignment=ap.Right,AnchorPoint=ad(1,0),Position=d(1,-p.Pad,0,10),Size=b(60,20),ZIndex=3}),{TextColor3="TextMuted"})
local G=c("ScrollingFrame",{Name="Rows",BackgroundTransparency=1,Active=false,ScrollingEnabled=false,ScrollingDirection=aY.Y,ScrollBarThickness=0,CanvasSize=d(),Position=b(p.Pad-2,p.Head),Size=d(1,-p.Pad*2+4,1,-p.Head-p.Foot),ZIndex=3},z)
local H,I=Vector2.zero,ad(p.Width,p.Head)
local J={x=0,y=0,vx=0,vy=0,toX=0,toY=0,Whole=true,join=p.Join,side=a0}
local K={0,0,0,0}
local L
local function M()
H=w.AbsoluteSize
local N=J.side
J.toX,J.toY=af(J.toX,0,ae(0,H.X-I.X)),af(J.toY,0,ae(0,H.Y-I.Y))
local O=(p.Join+4)*y
if N==a0 or N==bd then
J.toX=N==a0 and 0 or H.X-I.X
J.toY=af(J.toY,O,ae(O,H.Y-I.Y-O))elseif N then
J.toY=N==bl and 0 or H.Y-I.Y
J.toX=af(J.toX,O,ae(O,H.X-I.X-O))end end
function J:Step(N)
local O=ak(self.toX-self.x)+ak(self.toY-self.y)>.3 or ak(self.vx)+ak(self.vy)>6
local P=self.held and aw.Grip or aw.Glide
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
L=b(N,O)
x(z,"Position",L)
local Q=(K[P]or 0)/y
N,O=N/y,O/y
local R,S=H.X/y-N,H.Y/y-O
local T,U=I.X/y,I.Y/y
local V=p.Radius+1+Q
local W=P==a0 and N+V or 0
local X=P==bl and O+V or 0
local Y=P==bd and R-T+V or 0
local Z=P==bE and S-U+V or 0
x(B,"Position",b(-W,-X))
x(B,"Size",d(1,W+Y,1,X+Z))
x(C,"Position",d(.5,(Y-W)/2,.5,(Z-X)/2))
x(C,"Size",d(1,W+Y+42,1,X+Z+42))
local _=ah(self.join+.5)
if P then
for a2,bm in ab(D)do
bm.Place(x,P,a2==2,_,P==a0 and-N-Q or 0,P==bl and-O-Q or 0,P==bd and R+Q or T,P==bE and S+Q or U,U)end else
for a2,bm in ab(D)do
x(bm.Clip,"Visible",false)end end end
local function N()
M()
local O,P=w.AbsolutePosition,bc()
local Q=O.Y+bx:GetGuiInset().Y
K={Q,P.X-O.X-H.X,P.Y-Q-H.Y,O.X}
J.x,J.y,J.vx,J.vy=J.toX,J.toY,0,0
J.join=J.side and p.Join or 0
J:Render()end
t={Paint=x,Count=F,Resize=function(O,P)
y=a.ScaleFor(O+16,200)
A.Scale=y
local Q,R=p.Head+P+(P>0 and p.Foot or 0),w.AbsoluteSize.Y/y-p.Join*2-8
local S=Q>R
Q=ag(Q,R)
x(G,"CanvasSize",b(0,P))
x(G,"ScrollingEnabled",S)
x(G,"Active",S)
local T,U=I,ad(O,Q)*y
if U==T then
return end
I=U
x(z,"Size",b(O,Q))
if J.side==bd then
J.toX-=U.X-T.X elseif J.side==bE then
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
x=aL()
N()end)
w:GetPropertyChangedSignal"AbsoluteSize":Connect(function()
if not z.Visible then
return end
local P=H
if J.side==a0 or J.side==bd then
J.toY*=w.AbsoluteSize.Y/ae(1,P.Y)end
v()
N()end)
B.InputBegan:Connect(function(P)
if not aP(P)then
return end
local Q,R,S=P.Position,J.x,J.y
local T=false
J.toX,J.toY,J.vx,J.vy=R,S,0,0
aW(P,function(U)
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
J.vx,J.vy=V~=a0 and V~=bd and U.X or 0,V~=bl and V~=bE and U.Y or 0
local W=1/math.sqrt(aw.Glide)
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
if al(F)=="EnumItem"then
F=F.Name end
local G=w:Control({Type="KeyPicker",Value=F or"None",Mode=E and"Press"or z.Mode or"Toggle",Modes=E and{"Press"}or z.Modes or{"Always","Toggle","Hold"},Text=z.Text or x.Text or aq(y),NoUI=z.NoUI==true,MenuVisible=not z.NoUI,SyncToggleState=z.SyncToggleState==true and not E,Blacklisted=z.Blacklisted or{},BlacklistedModifiers=z.BlacklistedModifiers or{},Whitelisted=z.Whitelisted or{},WhitelistedModifiers=z.WhitelistedModifiers or{},ChangedCallback=z.ChangedCallback,Clicked=z.Clicked,Toggled=z.SyncToggleState==true and C and x.Value},y,z,e.Options,x)
local H,I
local J,K
local L,M=false,false
local N={}
local O=aL()
local function P()
return L and o(N,"...")or o(G.Modifiers,ca(G.Value))end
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
local T=not L and G.Value~="None"and G.Mode~="Toggle"and G.Mode~="Press"and" "..aq(G.Mode):lower()or""
O(H,"Text",(S:gsub("[<>&]",{["<"]="&lt;",[">"]="&gt;",["&"]="&amp;"}))..(T~=""and'<font transparency="0.4">'..T.."</font>"or""))
O(H,"Size",b(ae(32,aD(S..T,11,au.GothamBold)+16),24))
I.Color,I.Transparency=L and h.Accent or h.Rim,L and.05 or.55
if J then
K()end end
local function S()
if not H or not B:Seen()then
return end
ac(H,aa.Press,{BackgroundTransparency=.5})
av(.1,function()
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
for Y,Z in ab{"Toggle","Hold","Always"}do
if table.find(G.Modes,Z)then
aj(X,Z)end end
for Y,Z in ab(G.Modes)do
if not table.find(X,Z)then
aj(X,Z)end end
local Y=#X>1
local Z,_=236,Y and 196 or 150
local a2=c("Frame",{Name="KeyCard",Size=b(Z,0),ClipsDescendants=true})
bt(a2,12,30)
local function bm(bw,bL,co,cE)
return g(as(a2,{FontFace=not cE and ax or nil,TextSize=bL,TextXAlignment=cE or ap.Center,Position=b(12,bw),Size=d(1,-24,0,16),ZIndex=3}),{TextColor3=co})end
local function bw(bL,co,cE,cF,cN)
local cO=c(co,{Name=bL,Position=b(12,cE),Size=d(1,-24,0,cF),ZIndex=2},a2)
return cO,a8(cO,cN)end
bm(11,13,"TextPrimary",ap.Left).Text=G.Text
local bL,co=bw("Well","TextButton",40,56,10)
bL.Text,bL.AutoButtonColor="",false
local cE=a.Grain(bL,3,198,45,328,a.ENDS,{ImageColor3="Accent"})
if cE then
cE.AnchorPoint,cE.Position=ad(.5,.5),ai(.5,.5)end
local cF=g(as(bL,{Name="Key",TextSize=16,TextXAlignment=ap.Center,AnchorPoint=ad(.5,.5),Position=ai(.5,.5),ZIndex=4}),{BackgroundColor3="Accent"})
an(cF,9)
bL.MouseButton1Click:Connect(function()
if J then
T(not L)end end)
local cN=bm(102,11,"TextMuted")
local cO,cP=nil,{}
if Y then
local cQ=bw("Modes","Frame",130,32,9)
cO=be(cQ,7,3,false,true)
cO.AnchorPoint,cO.Size=Vector2.zero,d(1/#X,-6,1,-6)
for cR,cS in ab(X)do
local cT=g(c("TextButton",{Text=aq(cS),BackgroundTransparency=1,TextSize=12,TextTruncate=aJ.AtEnd,Position=ai((cR-1)/#X,0),Size=ai(1/#X,1),ZIndex=4},cQ),bb.Bold)
ba(cT)
cP[cS]=cT
cT.MouseButton1Click:Connect(function()
G._mode(cS)end)end end
local cQ=bm(Y and 168 or 122,11,"TextMuted")
J=a2
function K()
local cR=L and#N==0 and"Press a key"or P()
O(cF,"Text",cR)
cF.TextColor3=L and h.TextPrimary or aO()
cF.BackgroundTransparency=L and 1 or 0
O(cF,"Size",b(af(aD(cR,16,au.GothamBold)+22,38,Z-40),36))
co.Color,co.Transparency=L and h.Accent or bR(),L and.1 or.78
if cE then
cE.ImageTransparency=L and a.Faint(.1)or.75 end
cN.Text=if not L then(e.IsMobile and"Tap"or"Click").." the key to change it"elseif e.IsMobile then"Needs a keyboard"else"Esc cancels, Backspace clears it"
local cS=table.find(X,G.Mode)
if cO then
local cT=d(((cS or 1)-1)/#X,3,0,3)
if cO.Visible and cO.Parent.AbsoluteSize.Y>0 and cS then
ac(cO,aa.Move,{Position=cT})else
cO.Position=cT end
cO.Visible=cS~=nil end
for cT,cU in pairs(cP)do
cU.TextColor3=cT==G.Mode and h.TextPrimary or h.TextMuted end
cQ.Text=U[G.Mode]or cO and""or aq(G.Mode)end
T(W)
A:PlacePopup(a2,H,8,_,true)
local cR=aa.Pour(A,a2,H,Z,_)
A:OpenPopup(cR.Shell,function()
J=nil
T(false)
cR.Close()end)end
local function W()
H=g(c("TextButton",{Name="Keycap",RichText=true,BackgroundTransparency=.84,TextSize=11,Visible=not(e.IsMobile and(C or D)),LayoutOrder=500,ZIndex=4},x:_strip()),{BackgroundColor3="LensTint",TextColor3="TextPrimary",FontFace=bb.Bold.FontFace})
ba(H)
an(H,7)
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
cn(function()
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
local _,a2,bm=Z,nil,nil
if al(Z)=="table"then
_,a2,bm=Z[1],Z[2],Z[3]end
if al(_)=="EnumItem"then
_=_.Name end
G.Value=aq(_ or"None")
Q(bm or G.Modifiers)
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
local function Z(_,a2,bm)
return(#a2==0 or table.find(a2,_)~=nil)and not table.find(bm,_)end
local function _(a2)
local bm=N
T(false)
G:SetValue{a2,G.Mode,bm}end
function G._began(a2,bm)
if L then
if a2=="MB1"then
local bw,bL,co=bm.Position,J.AbsolutePosition,J.AbsoluteSize
if bw.X<bL.X or bw.Y<bL.Y or bw.X>bL.X+co.X or bw.Y>bL.Y+co.Y then
A:ClosePopup()end elseif a2=="Escape"then
A:ClosePopup()elseif a2=="Backspace"then
N={}
_"None"else
local bw=n(a2)
if bw and not table.find(N,bw)and Z(bw,G.WhitelistedModifiers,G.BlacklistedModifiers)then
aj(N,bw)
R()elseif not bw and Z(a2,G.Whitelisted,G.Blacklisted)then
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
local bm=a2 and n(a2)
if L and bm and bm==N[#N]then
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
local bm=l(a2)
if not bm then
return end
for bw,bL in ab(table.clone(i))do
if bL.Value==bm or bL._listening()then
task.spawn(bL._began,bm,a2)end end end))
e:GiveSignal(aN.InputEnded:Connect(function(a2)
local bm=l(a2)
if not bm then
return end
for bw,bL in ab(table.clone(i))do
if bL.Value==bm or bL._listening()or table.find(bL.Modifiers,n(bm)or"")then
task.spawn(bL._ended,bm)end end end))
e:GiveSignal(aN.WindowFocusReleased:Connect(function()
for a2,bm in ab(table.clone(i))do
task.spawn(bm._ended)end end))end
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
local co
do
local i=232
local j=i-24
local k=143
local l=16
local m=13
function co()
local n={}
for o=0,6 do
aj(n,bh(o/6,Color3.fromHSV(o/6,1,1)))end
return aS(n)end
local function n(o)
local p=bT(o,14,4,6)
p.Size,p.Position=b(8,14),ai(0,.5)
return p end
local function o(p,q,r,s,t)
local u=c("UIScale",{Scale=1},q)
cb(p,function(v,w)
ac(u,aa.Enter,{Scale=1.2})
return r()end,s,function()
ac(u,aa.Leave,{Scale=1})end,t)end
bu.ColorPicker=function(p,q,r,s)
s=s or{}
local t=p.W
local u=p:Control({Type="ColorPicker",Value=s.Default or ar(1,1,1),Transparency=s.Transparency or 0,Title=s.Title or q.Text or aq(r)},r,s,e.Options,q)
local v=s.Transparency~=nil
function u:SetHSVFromRGB(w)
self.Hue,self.Sat,self.Vib=w:ToHSV()end
u:SetHSVFromRGB(u.Value)
local w,x,y
p:Mount(function()
w=c("TextButton",{Name="ColorOrb",BackgroundTransparency=1,Size=b(22,e.IsMobile and 28 or 22),LayoutOrder=600,ZIndex=4},q:_strip())
x=c("Frame",{AnchorPoint=ad(.5,.5),Position=ai(.5,.5),Size=b(20,20),BackgroundColor3=u.Value,ZIndex=4},w)
an(x,6)
g(c("UIStroke",{Thickness=1.5,Transparency=.35},x),{Color="Rim"})
c("UIGradient",{Rotation=90,Color=aS(ar(1,1,1),Color3.fromRGB(214,214,222))},x)
local z=c("UIScale",{Scale=1},x)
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
z.AlphaGradient.Color=aS(u.Value)end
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
if not(w and w.Parent)then
return end
t:ClosePopup()
local B=12+18+8+k+12+l+(v and l+8 or 0)+12+30+12
local C=c("Frame",{Name="ColorPanel",Size=b(i,0),ClipsDescendants=true},nil)
bt(C,12,30)
t:PlacePopup(C,w,8,B)
g(as(C,{Text=u.Title,TextSize=13,Position=b(12,10),Size=d(1,-42,0,18),ZIndex=2}),{TextColor3="TextPrimary"})
cM(C,t)
local D=38
local E=c("Frame",{Position=b(12,D),Size=b(j,k),ZIndex=2},C)
an(E,8)
local F=c("Frame",{Size=ai(1,1),BackgroundColor3=ar(1,1,1),ZIndex=3},E)
an(F,8)
c("UIGradient",{Transparency=NumberSequence.new(0,1)},F)
local G=c("Frame",{Size=ai(1,1),BackgroundColor3=ar(0,0,0),ZIndex=4},E)
an(G,8)
c("UIGradient",{Rotation=90,Transparency=NumberSequence.new(1,0)},G)
a.Cells(E,16,11,5,8)
local H=bT(E,m*2,9,6)
an(c("Frame",{Name="Color",Position=b(3,3),Size=d(1,-6,1,-6),ZIndex=6},H),6)
D+=k+12
local I=c("Frame",{Position=b(12,D),Size=b(j,l),BackgroundColor3=ar(1,1,1),ZIndex=2},C)
an(I,7)
c("UIGradient",{Color=co()},I)
a.Cells(I,26,2,3,7)
local J=n(I)
D+=l+8
local K,L
if v then
local M=c("Frame",{Position=b(12,D),Size=b(j,l),ZIndex=2},C)
a8(M,7)
local N=c("Frame",{Size=ai(1,1),BackgroundColor3=ar(1,1,1),ZIndex=3},M)
an(N,7)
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
an(M,8)
g(c("UIStroke",{Transparency=.4},M),{Color="Rim"})
local N=c("Frame",{Position=b(50,D),Size=b(j-38,30),ZIndex=2},C)
a8(N,8)
local O=g(c("TextBox",{BackgroundTransparency=1,Position=b(10,0),Size=d(1,-20,1,0),FontFace=bY,TextSize=13,TextXAlignment=ap.Left,ClearTextOnFocus=false,ZIndex=3},N),{TextColor3="TextPrimary"})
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
if al(C)=="Color3"then
return u:SetValueRGB(C,D)end
u.Hue,u.Sat,u.Vib=C[1],C[2],C[3]
B(D)end
function u._shut()
if z then
t:ClosePopup()end end
return u end end
local a2,bL,bm,bw
do
local i=a5*bf+26
local j=4
local k=1.2
local l={success={"check","Accent","Success"},warning={"triangle-alert","Warning","Warning"},error={"circle-x","Danger","Error"},info={"info","Accent"}}
bm,bw={},{}
local function m()
if a2 and a2.Parent then
return a2 end
local n=e.ScreenGui
if not n then
if bL and bL.Parent then
n=bL else
n=c("ScreenGui",{Name="FishyUINotifications",ResetOnSpawn=false,IgnoreGuiInset=true,DisplayOrder=1001},nil)
bP(n)
bL=n end end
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
q.AnchorPoint,q.Size=ad(1,0),d(0,i,1/r,-8)
q.Position=b(t.X+s.Holder.AbsoluteSize.X-f.HeaderReserve*s.Scale.Scale-4,t.Y+5*r)
q.UIListLayout.VerticalAlignment=Enum.VerticalAlignment.Top
return.5,true end
local t=aq(e.NotifySide):lower()
local u=if e.IsMobile then.5 elseif t:find"left"then 0 else 1
local v=not e.IsMobile and not t:find"top"
local w=e.Window and e.Window._W
local x=r*if v and w and w.PillBeside(u==0 and a0 or bd,330)then 60 else 16
q.AnchorPoint=ad(u,v and 1 or 0)
q.Size=d(0,i,1/r,v and-32 or-(bx:GetGuiInset().Y/r+20))
q.Position=d(u,x*(1-2*u),v and 1 or 0,v and-16*r or bx:GetGuiInset().Y+4*r)
q.UIListLayout.VerticalAlignment=v and Enum.VerticalAlignment.Bottom or Enum.VerticalAlignment.Top
return u end
local function q()
local r
for s,t in ab(bm)do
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
for t,u in ab(bm)do
if not u._steps then
s+=1 end end
if s>0 and#bm>=o()then
return q()end
table.remove(bw,1)()end end
local s=0
local function t(u,v)
local w=u
local x=m()
local y,z=p(x)
local A=y==.5 and b(0,-160)or b((y*2-1)*(i+40),0)
local B=l[aq(u.Type):lower()]
local C=if B and B[2]~="Accent"then h[B[2]]else br()
if u.IconColor then
C=e.Scheme[u.IconColor]or u.IconColor end
s+=1
local D=c("Frame",{Name="Toast",BackgroundTransparency=1,Size=d(1,0,0,0),LayoutOrder=s},x)
local E=c("TextButton",{Size=d(1,0,0,0),AutomaticSize=aA.Y,Position=A,BackgroundColor3=ar(1,1,1),ZIndex=2},D)
an(E,14)
c("UIGradient",{Rotation=90,Color=b2()},E)
c("UIStroke",{ApplyStrokeMode=a6.Border,Color=h.Rim,Transparency=bs()},E)
bB(E,14,.8,3)
local F=aG(E,u.BigIcon or u.Icon,nil,19,5)or aG(E,B and B[1],not B and aq((u.Title or"")~=""and u.Title or u.Description)or nil,19,5)or aG(E,"bell",nil,19,5)
if F then
local G=c("Frame",{Name="Plate",Position=b(13,z and 6 or 13),Size=b(z and 28 or 36,z and 28 or 36),BackgroundColor3=C,BackgroundTransparency=.82,ZIndex=4},E)
an(G,z and 8 or 10)
F.Position,F.ImageColor3,F.Parent=ai(.5,.5),C,G end
local G=c("Frame",{Name="Body",BackgroundTransparency=1,Size=d(1,0,0,z and 44 or 67),AutomaticSize=aA.Y,ZIndex=3},E)
aR(G,if not F then 13 elseif z then 50 else 59,z and 6 or 15,13,z and 10 or 20)
c("UIListLayout",{Padding=aC(0,1),SortOrder=Enum.SortOrder.LayoutOrder,VerticalAlignment=Enum.VerticalAlignment.Center},G)
local H,I
local function J()
local K,L=(u.Title or"")~="",(u.Description or"")~=""
if K then
H=H or as(G,{TextSize=z and 13 or 14,Size=d(1,0,0,z and 15 or 18),TextColor3=u.TitleColor or h.TextPrimary,LayoutOrder=1,ZIndex=3})
H.Text=aq(u.Title)end
if L then
I=I or as(G,{FontFace=ax,TextSize=z and 12 or 13,RichText=true,TextColor3=u.DescriptionColor or h.TextSecondary,TextWrapped=true,TextTruncate=aJ.None,TextYAlignment=Enum.TextYAlignment.Top,Size=d(1,0,0,0),AutomaticSize=aA.Y,LayoutOrder=2,ZIndex=3})
I.Text=aq(u.Description)end
if H then
H.Visible=K end
if I then
I.Visible=L end end
J()
local K,L=cC(E,C,4)
K.AnchorPoint,K.Position=ad(0,1),d(0,13,1,z and-4 or-9)
local M=false
local N,O=os.clock(),false
local P,Q,R=a5,af(v/a5,0,86400),nil
local S,T=tonumber(u.Steps),nil
local U=S or v==math.huge
if v<math.huge then
aj(bm,w)elseif not S then
K.Visible=false end
w._lifetime,w._steps=v,S
local function V()
if not M and x.Parent then
ac(D,aa.Move,{Size=d(1,0,0,E.AbsoluteSize.Y/x.UIScale.Scale)})end end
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
R=av(ag(v,4),function()
w:Destroy"timer"end)end end end
function w._close()
M=true
local W=table.find(bm,w)
if W then
table.remove(bm,W)end
if R then
pcall(task.cancel,R)end
ac(E,aa.Leave,{Position=A})
av(aa.Exit.Time,function()
ac(D,aa.Move,{Size=d(1,0,0,0)})
av(aa.Move.Time,function()
D:Destroy()end)
r()end)end
task.defer(function()
if M then
return end
at(B and B[3]or"Notify")
V()
T=ac(E,aa.Move,{Position=d()})
local function W()
if U or e.Unloaded then
return end
R=av(Q,function()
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
Q=ag(Q,ae(.05,k-(os.clock()-N))/P)
W()end
if#bw>0 then
q()end end)
E.InputBegan:Connect(function(W)
if not aP(W)or M then
return end
local X,Y=W.Position,ad(math.sign(A.X.Offset),math.sign(A.Y.Offset))
local Z,_=0,false
aW(W,function(cE)
if M then
return end
local cF=(cE-X)/x.UIScale.Scale
_=_ or ad(cF.X,cF.Y).Magnitude>f.TapSlop
if not _ then
return end
Z=cF.X*Y.X+cF.Y*Y.Y
if Z<0 then
Z=Z/(1-Z/24)end
if T then
T:Cancel()end
E.Position=b(ah(Z*Y.X+.5),ah(Z*Y.Y+.5))end,function(cE,cF)
if M or cF and not _ then
return end
if not _ or not cF and(Z>90 or Z>8 and cE:Dot(Y)>500)then
return w:Destroy"user"end
T=ac(E,aa.Move,{Position=d()})end)end)end
function e:Notify(u,v,w,x)
if al(u)~="table"then
u={Title="",Description=aq(u),Time=v,SoundId=w,Volume=x}end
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
aH(bw,D)end
task.spawn(e.SafeCallback,e,u.Callback,E or"script",y)end
if z then
A=self:GiveSignal(z.Destroying:Connect(function()
y:Destroy"timer"end))end
if u.SoundId and self.SoundEnabled then
c("Sound",{SoundId=b0(u.SoundId),Volume=tonumber(u.Volume)or 3,PlayOnRemove=true},cj):Destroy()end
aj(bw,D)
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
local m=c("Frame",{Name="Field",Size=ai(1,1),ZIndex=2},k)
a8(m,9)
return c(l,{BackgroundTransparency=1,Position=b(6,6),Size=d(1,-12,1,-12),ZIndex=3},m),m end
function a.Setters(k,l,m)
for n,o in ab(l)do
k["Set"..o]=function(p,q)
k[o]=q
m(o)end end end
local k=ar(1,1,1)
function az:AddImage(l,m)
local n=aZ({Type="Image",Color=k,ScaleType=Enum.ScaleType.Fit,Transparency=0,BackgroundTransparency=0,Height=200},m)
local o,p,q
local function r()
if not o then
return end
o.Image,o.ScaleType,o.ImageTransparency=p or"",n.ScaleType,n.Transparency
o.ImageRectOffset,o.ImageRectSize=n.RectOffset,n.RectSize
g(o,{ImageColor3=function()
return q and n.Color==k and h.TextPrimary or n.Color end})end
local function s(t,u,v)
local w=bJ(t)or{}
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
p[r]=r=="Video"and b0(o.Video)or o[r]end end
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
aW(y,function(B)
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
return ai(af(w,y,1-y),af(x,z,1-z))end
local function v(w,x,y,z,A,B,C,D,E)
local F=z/l
local G=c("Frame",{Name="ColorField",Position=b(x,y),Size=b(z,ah(F*A+.5)),BackgroundColor3=m,ZIndex=B},w)
c("UIGradient",{Color=co()},G)
local function H(I,J,K,L,M,N,O)
local P=c("Frame",{Name=I,BackgroundColor3=J,Position=K,Size=L,ZIndex=M},G)
c("UIGradient",{Rotation=90,Transparency=N,Color=O},P)
return P end
H("Tint",m,d(),ai(1,.5),B+1,NumberSequence.new(1-o,1),a.PLAIN)
H("Shade",n,ai(0,.5),ai(1,.5),B+1,NumberSequence.new(1,1-p),a.PLAIN)
H("Greys",m,ai(q,0),ai(1-q,1),B+2,NumberSequence.new(0),aS(m,n))
a.Cells(G,l,A,B+3)
G.Active=true
cb(G,function(I,J)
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
H,I=ag(H,K.X+L.X),ag(I,K.Y+L.Y)end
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
return F(h.PaneTop,h.PaneBottom)elseif B(D)==0 then
local G=a7().Keypoints
return F(G[1].Value,G[#G].Value)end
return E(h[({Sidebar="Deep",Cards="Deep",Buttons="LensTint",Fields="Field",Tabs="LensTint",Titles="TextPrimary",Text="TextSecondary",Small="TextMuted",Icons="Glyph",Knobs="Knob",Borders="Rim",Edge="EdgeMid",Shadow="Shadow"})[D]])end
local D={[0]="Right",[45]="Down right",[90]="Down",[135]="Down left",[180]="Left",[225]="Up left",[270]="Up",[315]="Up right"}
local E={{Name="Paint",Icon="palette"},{Name="Glass",Icon="sparkles"},{Name="Shape",Icon="hexagon"},{Name="Fonts"},{Name="Looks",Icon="user"}}
local function F(G)
for H,I in ab(E)do
if I.Name==G then
return H end end
return E[G]and G or nil end
local function G()
local H,I,J=h.Accent,a.Luminance(h.TextPrimary)>.4,a.WindowColor().Keypoints
local K=J[I and 1 or#J].Value:Lerp(I and m or n,h.WindowClear)
for L=1,20 do
if a.Contrast(H,K)>=4 then
break end
H=H:Lerp(h.TextPrimary,.12)end
return H end
function a.Hairline(H)
return g(c("UIStroke",{Transparency=.72,ApplyStrokeMode=a6.Border},H),{Color="Glyph"})end
function a.RingColor(H)
return a.Luminance(H)>.8 and Color3.fromRGB(52,52,60)or m end
local function H(I,J,K,L,M)
local N=aG(I,J,nil,K,L)
if N then
N.ScaleType=Enum.ScaleType.Stretch end
return N and g(N,{ImageColor3=M})end
function aV.Customize(I)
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
local cE={}
local cF,cN
local cO
local function cP(cQ)
a.Wear()
bj(true,false,cQ)
if U then
U()end end
local cQ
local function cR()
if W then
return end
W=bn.Heartbeat:Connect(function()
W:Disconnect()
W=nil
if _ then
return end
cQ=cQ or a.OutOfSight(M)
cP(cQ())end)end
local function cS(cT)
if cT and cT==Y and X then
return end
Y=cT
aj(S,a.Copy(a.Current))
if#S>40 then
table.remove(S,1)end end
local function cT()
if W then
W:Disconnect()
W=nil end
if b4()then
ao.Apply()end
cQ=nil
cP()
local cU=S[#S]
if cU and a.Encode(cU)==a.Encode(a.Current)then
table.remove(S)
Y=nil
return end
a.Current.mine,a.Current.name=true,nil
e.Theme=a.DEFAULT_NAME
bA()
e:UpdateKeybindFrame()
X={}
local cV=X
av(.5,function()
if X~=cV then
return end
X=nil
a.Save()end)end
local function cU(cV)
Y=nil
e:_showLook(cV,.3)
if U then
U(true)end
a.Save()end
local cV=c("Frame",{Name="Customize",AnchorPoint=ad(.5,.5),BackgroundTransparency=1,ZIndex=1},J)
local cW=c("UIScale",{Scale=1},cV)
bC(cV,22,"ShadowTransparency",0)
local cX=c("Frame",{Name="Body",Size=ai(1,1),Active=true,ClipsDescendants=true,ZIndex=1},cV)
local cY=cc(cX,e.CornerRadius,50,true)
local cZ=cf(cX,e.CornerRadius)
local c_=setmetatable({Scale=cW,Holder=cV,Found=false},{__index=I})
function c_:ShowTooltip()end
function c_:HideTooltip()end
local function c0(c1,c2,c3,c4,c5,c6,c7,c8)
c8=c8 or{}
return g(as(c1,{Text=c2,TextSize=c3,FontFace=c8.Bold and bo or ax,TextXAlignment=c8.Align or ap.Left,Position=b(c4,c5),Size=b(c6,c8.Height or 18),ZIndex=c8.Z or 8},true),{TextColor3=c7})end
local function c1(c2,c3,c4,c5,c6,c7,c8,c9,da)
da=da or{}
local db=da.Medium and"Medium"or"Bold"
local dc=g(c("TextButton",{Name="Link",Text=c3,TextSize=c4,BackgroundTransparency=1,TextXAlignment=da.Align or ap.Left,TextTransparency=.08,Position=b(c5,c6),Size=b(c7,da.Height or 28),ZIndex=9},c2),{TextColor3=c8,FontFace=function()
return aB[db]end})
dc.MouseEnter:Connect(function()
ac(dc,aa.Hover,{TextTransparency=0})end)
dc.MouseLeave:Connect(function()
ac(dc,aa.Leave,{TextTransparency=.08})end)
dc.MouseButton1Click:Connect(function()
at"Press"
c9()end)
return dc end
local function c2(c3,c4,c5,c6,c7,c8,c9)
local da=g(c("TextButton",{Name=c4,Position=b(c5,c6),Size=b(c7,c8),ZIndex=8},c3),{BackgroundColor3=function()
return a.Button.Color{}end,BackgroundTransparency=function()
return a.Button.Clear{}end})
ao.Corner(da,10,"ButtonCorner",9)
g(c("UIGradient",{},da),a4("Buttons",90))
local db=g(ao.Border(da,a.Button.Rim{}),{Color="Rim"})
da.MouseEnter:Connect(function()
ac(da,aa.Hover,{BackgroundTransparency=a.Button.Clear{}-.08})
ac(db,aa.Hover,{Transparency=.5})
at"Hover"end)
da.MouseLeave:Connect(function()
ac(da,aa.Leave,{BackgroundTransparency=a.Button.Clear{}})
ac(db,aa.Leave,{Transparency=a.Button.Rim{}})end)
da.MouseButton1Click:Connect(function()
at"Press"
c9()end)
return da end
local function c3(c4,c5,c6)
local c7=c("Frame",{Name="Card",Position=b(k,c5),Size=b(cO.width-k*2,c6),ZIndex=3},c4)
bF(c7,f.CardRadius)
return c7 end
local function c4(c5,c6,c7,c8)
c7,c8=c7 or 14,c8 or 12
local c9=g(c("Frame",{Name="Mark",AnchorPoint=ad(0,.5),Position=b(c7,c8+11),Size=b(4,13),ZIndex=8},c5),{BackgroundColor3="Accent"})
an(c9,2)
return c0(c5,c6,15,c7+12,c8,150,"TextPrimary",{Bold=true,Height=22})end
local c5=c("Frame",{Name="Head",BackgroundTransparency=1,Size=d(1,0,0,0),ZIndex=5},cX)
local c6=c("Frame",{Name="Foot",BackgroundTransparency=1,AnchorPoint=ad(0,1),Position=ai(0,1),Size=d(1,0,0,56),ZIndex=5},cX)
local c7=c("TextButton",{Name="PaintCover",BackgroundTransparency=1,Size=ai(1,1),Visible=false,ZIndex=4},I.Overlay)
local c8=c("Frame",{Name="PaintRing",BackgroundTransparency=1,Visible=false,ZIndex=6},I.Overlay)
local c9=an(c8,12)
local da=g(c("UIStroke",{Thickness=2,Transparency=1},c8),{Color="TextPrimary"})
local db,dc=false,0
local function dd()
db=false
dc+=1
local de=dc
ac(da,aa.Exit,{Transparency=1})
av(aa.Exit.Time,function()
if de==dc then
c8.Visible=false end end)end
local function de(df)
Z=df
if not df or V~=1 then
return dd()end
local dg=df==K
local dh,di,dj=4,Vector2.zero,K.AbsoluteSize/L.Scale
if not dg then
local dk,dl,dm,dn=A(df,I.Main)
if dm<=dk or dn<=dl then
return dd()end
dh=ag(dm-dk,dn-dl)>60*L.Scale and 2 or 5
di,dj=I:ToLocal(ad(dk,dl)),ad(dm-dk,dn-dl)/L.Scale end
local dk={Position=b(di.X-dh,di.Y-dh),Size=b(dj.X+dh*2,dj.Y+dh*2)}
local dl=df:FindFirstChildOfClass"UICorner"
c9.CornerRadius=aC(0,(dg and e.CornerRadius or dl and dl.CornerRadius.Offset or 6)+dh)
if db then
return ac(c8,aa.Move,dk)end
db=true
dc+=1
c8.Position,c8.Size,c8.Visible=dk.Position,dk.Size,true
ac(da,aa.Hover,{Transparency=0})end
local function df(dg)
if dg=="Window"or dg=="Edge"or dg=="Shadow"or dg=="Borders"then
return K end
local dh,di
y(I.Main,function(dj,dk)
if dk~=dg or ag(dj.AbsoluteSize.X,dj.AbsoluteSize.Y)<3*L.Scale then
return end
local dl,dm,dn,dp=A(dj,I.Main)
local dq=ae(0,dn-dl)*ae(0,dp-dm)
if dq>0 and(not dh or dq>di)then
dh,di=dj,dq end end)
return dh end
local dg={}
local function dh(di,dj,dk,dl,dm,dn,dp,dq)
local dr=c("Frame",{Name="Segments",Position=b(dj,dk),Size=b(dl,dm),ZIndex=4},di)
a8(dr,8)
local ds=(dl-6)/#dn
local dt=c("Frame",{Name="Choice",BackgroundTransparency=1,Position=b(3,3),Size=b(ds,dm-6),ZIndex=5},dr)
be(dt,6,5,false,true)
local du,dv={},1
for dw,dx in ab(dn)do
local dy=c("TextButton",{Name="Segment",BackgroundTransparency=1,Position=b(3+(dw-1)*ds,0),Size=d(0,ds,1,0),ZIndex=8},dr)
du[dw]=c0(dy,dx,ds<44 and 11 or 12,0,0,ds,function()
return dv==dw and h.TextPrimary or h.TextMuted end,{Align=ap.Center,Height=dm})
if dp then
g(du[dw],{FontFace=function()
return dp(dw)end})end
dy.MouseButton1Click:Connect(function()
at"Tab"
dq(dw)end)end
return dr,function(dw,dx)
dt.Visible=dw~=nil
dv=dw
for dy,dz in ab(du)do
dz.TextColor3=dv==dy and h.TextPrimary or h.TextMuted end
if not dw then
return end
local dy={Position=b(3+(dw-1)*ds,3)}
if dx then
dt.Position=dy.Position else
ac(dt,aa.Move,dy)end end end
dg[1]=function(di,dj)
local dk=cO.width-k*2
local dl=dk-28
local dm=dj<330
local dn=dm and 34 or 42
local dp=dn+(dm and 30 or 38)
local dq=dl/l
local dr,ds,dt=dm and 42 or 46,dm and 8 or 12,dm and 28 or 36
local du=dr+ds+dt+(dm and 28 or 36)
local dv=af(ah((dj-dp-8-du)/dq),4,14)
local dw=c3(di,0,ah(du+dv*dq+.5))
dw.Active=true
local dx=c4(dw,"")
local dy={}
local dz=1
local dA=a.PartNamed[O]
local dB=aL()
local function dC()
local dD=a.Current.paint[dA.Key]
return dD and dD.stops or C(dA.Key),dD end
local function dD()
local dE,dF=dC()
if not dF then
dF={stops=dE,angle=B(dA.Key)}
a.Current.paint[dA.Key]=dF end
dz=ag(dz,#dF.stops)
return dF.stops,dF end
local function dE(dF)
local dG=#dC()
if dF==(dG>1)then
return end
cS()
local dH,dI=dD()
if dF then
local dJ=dI.stops[1].color
local dK,dL,dM=dJ:ToHSV()
dI.stops=dy[dA.Key]or{{color=dJ,position=0},{color=dL<.06 and dJ:Lerp(dM>.5 and n or m,.4)or Color3.fromHSV((dK+.11)%1,dL,dM),position=1}}
dI.stops[1].color=dJ else
dy[dA.Key]=dI.stops
dI.stops={{color=dI.stops[dz].color,position=0}}end
dz=1
cT()end
local dF,dG=dh(dw,14+dl-142,9,142,28,{"Solid","Gradient"},nil,function(dF)
dE(dF==2)end)
local dH
local dI,dJ={},{}
local dK
local function dL(dM,dN,dO)
local dP=dD()
dP[dz].color=dM
dK={dN,dO}
cR()end
dH=v(dw,14,dr,dl,dv,4,function(dM,dN,dO)
cS()
local dP=dH.AbsoluteSize
for dQ,dR in ab(dI)do
local dS,dT=(dR.Position.X.Scale-dN)*dP.X,(dR.Position.Y.Scale-dO)*dP.Y
if dQ~=dz and dS*dS+dT*dT<(13*cW.Scale)^2 then
dz=dQ
U()
return end end
at"Press"
dL(dM,dN,dO)end,dL,function()
dK=nil
cT()end)
local dM=dr+ah(dv*dq+.5)+ds
local dN=c("Frame",{Name="Ramp",Position=b(14,dM+(dt-26)/2),Size=b(dl-dt-14,26),BackgroundColor3=m,Active=true,ZIndex=4},dw)
an(dN,9)
local dO=c("UIGradient",{},dN)
a.Hairline(dN)
local dP=c("TextButton",{Name="Direction",Position=b(14+dl-dt,dM),Size=b(dt,dt),BackgroundColor3=m,ZIndex=4},dw)
an(dP,11)
local dQ=c("UIGradient",{},dP)
a.Hairline(dP)
local dR=c("Frame",{Name="Arrow",BackgroundTransparency=1,AnchorPoint=ad(.5,.5),Position=ai(.5,.5),Size=b(18,18),ZIndex=5},dP)
local dS={}
for dT,dU in ab{{9,9,16,0},{13.6,6.2,8,45},{13.6,11.8,8,-45}}do
dS[dT]=c("Frame",{AnchorPoint=ad(.5,.5),Position=d(dU[1]/18,0,dU[2]/18,0),Size=b(dU[3],2),Rotation=dU[4],ZIndex=6},dR)end
dP.MouseButton1Click:Connect(function()
cS()
local dT,dU=dD()
dU.angle=(ah(dU.angle/45+.5)*45+45)%360
at"Tick"
cT()end)
cb(dN,function(dT)
local dU=dC()
if#dU<2 then
return false end
local dV,dW=1,math.huge
for dX,dY in ab(dU)do
if ak(dY.position-dT)<dW then
dV,dW=dX,ak(dY.position-dT)end end
cS()
dz=dV
U()
return dW*dN.AbsoluteSize.X<14 and dU[dV].position or nil end,function(dT)
local dU=dD()
local dV=dU[dz]
if ak(dV.position-dT)<.002 then
return end
dV.position=af(dT,0,1)
table.sort(dU,function(dW,dX)
return dW.position<dX.position end)
dz=table.find(dU,dV)
cR()end,cT)
local dT,dU,dV,dW,dX,dY
local dZ=dM+dt+(dm and 1 or 4)
local d_=dl<350
dT=g(c("TextBox",{Name="Hex",BackgroundTransparency=1,ClearTextOnFocus=false,Text="",TextSize=13,TextXAlignment=ap.Left,Position=b(14,dZ),Size=b(74,26),ZIndex=9},dw),{TextColor3="TextPrimary",FontFace=function()
return aB.Bold end})
dT.FocusLost:Connect(function()
if _ or not dT.Parent or V~=1 then
return end
local d0=dT.Text:gsub("[#%s]","")
if#d0==3 then
d0=d0:gsub("%x","%0%0")end
if#d0==6 and not d0:find"%X"and d0:lower()~=dC()[dz].color:ToHex()then
cS()
dD()[dz].color=Color3.fromHex(d0)
cT()end
U()end)
dU=c1(dw,"Add",13,d_ and 88 or 98,dZ,34,G,function()
local d0=#dC()
if d0>=a.MAX_STOPS then
return end
if d0==1 then
return dE(true)end
cS()
local d1=dD()
local d2,d3=.5,-1
for d4=1,#d1-1 do
local d5=d1[d4+1].position-d1[d4].position
if d5>d3 then
d2,d3=(d1[d4+1].position+d1[d4].position)/2,d5 end end
local d4={color=a.Sample(d1,d2),position=d2}
aj(d1,d4)
table.sort(d1,function(d5,d6)
return d5.position<d6.position end)
dz=table.find(d1,d4)
cT()end,{Height=26})
dV=c1(dw,"Flip",13,d_ and 122 or 140,dZ,34,G,function()
cS()
local d0=dD()
for d1,d2 in ab(d0)do
d2.position=1-d2.position end
table.sort(d0,function(d1,d2)
return d1.position<d2.position end)
dz=#d0-dz+1
cT()end,{Height=26})
dW=c1(dw,"Remove",13,d_ and 156 or 180,dZ,56,G,function()
cS()
table.remove(dD(),dz)
dz=1
cT()end,{Height=26})
dX=c1(dw,"Reset",13,dl-138,dZ,44,"TextMuted",function()
cS()
a.Current.paint[dA.Key],dy[dA.Key]=nil,nil
dz=1
cT()end,{Height=26,Align=ap.Right})
dY=c0(dw,"",12,dl-84,dZ,98,"TextMuted",{Align=ap.Right,Height=26})
local d0=c3(di,dw.Size.Y.Offset+8,dp)
local d1=dk-14-dn/2
local d2=d1//(d1//56)
local d3=14-(d2-dn)//2
local d4=c("ScrollingFrame",{Name="Parts",BackgroundTransparency=1,Size=ai(1,1),CanvasSize=b(#a.Parts*d2+d3*2,0),ScrollBarThickness=0,ScrollingDirection=aY.X,ZIndex=4},d0)
local d5=g(c("UIStroke",{Thickness=2.5,ApplyStrokeMode=a6.Border}),{Color="Accent"})
local d6,d7={},{}
local d8,d9
local function ea(eb,ec)
dA,O,dz=a.PartNamed[eb],eb,1
de(ec or df(eb))
U()
local ed=(dA.Index-1)*d2
local ee,ef=d4.CanvasPosition.X,dk-80
if ed<ee or ed>ee+ef then
ac(d4,aa.Move,{CanvasPosition=ad(ae(0,ed-ef/2),0)})end end
for eb,ec in ab(a.Parts)do
local ed=d3+(eb-1)*d2
local ee=c("TextButton",{Name=ec.Key,BackgroundTransparency=1,Position=b(ed,0),Size=d(0,d2,1,0),ZIndex=5},d4)
local ef=g(c("Frame",{Name="Dab",AnchorPoint=ad(.5,0),Position=d(.5,0,0,dm and 7 or 10),Size=b(dn,dn),ZIndex=6},ee),{BackgroundColor3=function()
if ec.Fill then
return m end
local ef=a.Painted[ec.Key]
return ef and ef.Color or C(ec.Key)[1].color end})
if ec.Fill then
g(c("UIGradient",{},ef),{Color=function()
local eg=a.Painted[ec.Key]
return eg and eg.Sequence or a.Sequence(C(ec.Key))end,Rotation=function()
local eg=a.Painted[ec.Key]
return eg and eg.Angle or 0 end})end
an(ef,dn*.3)
local eg=c0(ee,ec.Name,11,0,(dm and 9 or 13)+dn,d2,function()
return dA==ec and h.TextPrimary or h.TextMuted end,{Align=ap.Center,Height=16})
ee.MouseButton1Click:Connect(function()
at"Press"
ea(ec.Key)end)
d6[ec]={Dab=ef,Name=eg,Line=a.Hairline(ef)}end
U=function()
local eb,ec=dC()
dz=af(dz,1,#eb)
local ed=#eb>1
local ee=dA.Fill==true
dB(dx,"Text",dA.Name)
dB(dF,"Visible",ee)
if ee and d8~=ed then
dG(ed and 2 or 1,d8==nil)
d8=ed end
local ef=a.Sequence(eb)
dO.Color,dQ.Color=ef,ef
local eg=ec and(ec.angle or 90)or B(dA.Key)
dB(dQ,"Rotation",eg)
dB(dR,"Rotation",eg)
dB(dP,"Visible",ed)
dB(dN,"Size",b(ed and dl-dt-14 or dl,26))
local eh=a.Luminance(a.Sample(eb,.5))>.45 and n or m
for ei,ej in ab(dS)do
dB(ej,"BackgroundColor3",eh)end
for ei=#dI,#eb+1,-1 do
dI[ei]:Destroy()
dJ[ei]:Destroy()
dI[ei],dJ[ei],d7[ei]=nil,nil,nil end
for ei,ej in ab(eb)do
if not dI[ei]then
dI[ei]=c("Frame",{Name="Knob",AnchorPoint=ad(.5,.5),ZIndex=9},dH)
an(dI[ei],9)
c("UIStroke",{Thickness=3},dI[ei])
dJ[ei]=c("Frame",{Name="Stop",AnchorPoint=ad(.5,.5),Size=b(18,18),ZIndex=6},dN)
an(dJ[ei],6)
d7[ei]=c("UIStroke",{},dJ[ei])end
local ek=ei==dz
local el,em=s(ej.color)
if ek and dK then
el,em=dK[1],dK[2]end
local en,eo=dI[ei],dJ[ei]
dB(en,"BackgroundColor3",ej.color)
dB(eo,"BackgroundColor3",ej.color)
dB(d7[ei],"Color",a.RingColor(ej.color))
dB(en:FindFirstChildOfClass"UIStroke","Color",a.RingColor(ej.color))
dB(en,"Position",u(dH,el,em))
dB(en,"Size",ek and b(30,30)or b(22,22))
dB(en,"ZIndex",ek and 10 or 9)
dB(eo,"Position",d(ej.position,13*(1-2*ej.position),.5,0))
dB(eo,"ZIndex",ek and 7 or 6)
dB(d7[ei],"Thickness",ek and 3 or 1.5)
dB(eo,"Visible",ed)end
if not dT:IsFocused()then
dT.Text="#"..eb[dz].color:ToHex():upper()end
dB(dU,"Visible",ee and#eb<a.MAX_STOPS)
dB(dV,"Visible",ed)
dB(dW,"Visible",#eb>2)
dB(dX,"Visible",ec~=nil)
dB(dX,"Position",b(dl-(ed and not d_ and 138 or 30),dX.Position.Y.Offset))
dB(dY,"Text",D[ah(eg+.5)]or"")
dB(dY,"Visible",ed and not d_)
if d9~=dA then
d9=dA
d5.Parent=d6[dA].Dab
for ei,ej in pairs(d6)do
ej.Line.Enabled=dA~=ei
ej.Name.TextColor3=dA==ei and h.TextPrimary or h.TextMuted end end end
local function eb(ec)
if z(I.MinimizeButton,ec)then
return e:Toggle(false)end
if z(I.CustomizeButton,ec)then
return I.Customizing.Close()end
for ed,ee in ab(M.Tabs)do
if ee~=M.ActiveTab and z(ee.Button,ec)and z(I.Sidebar,ec)then
ee:Show()
av(aa.Move.Time,function()
if not _ and V==1 then
de(df(dA.Key))end end)
return end end
local ed,ee,ef
y(I.Main,function(eg,eh)
if eh=="Knobs"then
return end
local ei,ej,ek,el=A(eg,I.Main)
if ec.X<ei or ec.Y<ej or ec.X>ek or ec.Y>el then
return end
local em=eg.AbsoluteSize
local en=em.X*em.Y
if not ed or en<=ef then
ed,ee,ef=eg,eh,en end end)
at"Press"
ea(ee or"Window",ed or K)end
local ec=c7.InputBegan:Connect(function(ec)
if aP(ec)then
eb(ec.Position)end end)
aj(cE,ec)
c7.Visible=true
U()
task.defer(function()
if not _ and V==1 then
de(df(dA.Key))end end)
return function()
ec:Disconnect()
c7.Visible=false end end
local function di(dj)
local dk=bK(c_)
dk.Scope,dk.Attach,dk.Schedule=bq,function()end,function()end
table.remove(bM)
local dl=bg(c_,dk)
dl.Frame=dj
return dl end
local function dj(dk,dl,dm)
local dn=c("Frame",{Name="Card",Position=b(k,0),Size=b(cO.width-k*2,0),AutomaticSize=aA.Y,ZIndex=3},dk)
bF(dn,f.CardRadius)
aR(dn,14,12,14,14)
a1(dn,dm)
local dp=di(dn)
local dq=c("Frame",{Name="Title",BackgroundTransparency=1,Size=d(1,0,0,22),LayoutOrder=dp:NextOrder()},dn)
c4(dq,dl,0,0)
return dp end
local function dk(dl,dm,dn,dp,dq)
local dr=af(ah((dn-28-22-#dp*46-(dq and 30 or 0))/(#dp+(dq and 1 or 0))),9,16)
local ds=dj(dl,dm,dr)
local dt,du={},false
for dv,dw in ab(dp)do
local dx,dy=dw[1],a.Settings[dw[1]]
local dz=a.Setting(dx)or e.CornerRadius
dt[dx]=ds:AddSlider(nil,{Text=dw[2],Min=dy[1],Max=dy[2],Default=dz,Suffix=dw[3],Callback=function(dA)
if du or a.Current.set[dx]==dA then
return end
cS(dx)
a.Current.set[dx]=dA
if dw[4]then
if dx=="WindowCorner"then
M:SetCornerRadius(dA)end
ao.Apply()end
cT()end})end
local dv=dq and dq(ds)
ds.Host:Build()
U=function(dw)
if not dw then
return end
du=true
for dx,dy in pairs(dt)do
dy:SetValue(a.Setting(dx)or e.CornerRadius)end
du=false
if dv then
dv()end end end
local function dl(dm,dn,dp)
local dq=false
local dr=dm:AddToggle(nil,{Text=dn,Default=not a.Current[dp],Callback=function(dr)
if dq then
return end
cS()
a.Current[dp]=not dr or nil
cT()end})
return function()
dq=true
dr:SetValue(not a.Current[dp])
dq=false end end
dg[2]=function(dm,dn)
dk(dm,"Glass",dn,{{"Clear","See-through","%"},{"Cards","Card strength","%"},{"Edge","Edge light","%"},{"Shine","Shine","%"},{"Shadow","Shadow","%"},{"Popups","See-through popups","%"}})end
dg[3]=function(dm,dn)
dk(dm,"Shape",dn,{{"WindowCorner","Window corners"," px",true},{"CardCorner","Card corners"," px",true},{"ButtonCorner","Button corners"," px",true},{"SwitchCorner","Switch corners"," px",true},{"SliderHeight","Slider height"," px",true},{"Border","Border width"," px",true}},function(dp)
return dl(dp,"Moving pixels","still")end)end
local dm={"Titles","Text","Small"}
dg[4]=function(dn,dp)
local dq=cO.width-k*2
local dr=dq-28
local ds=true
local dt,du=4,6
local dv=42
local dw=math.ceil(#a.Families/dt)
local dx=c3(dn,0,40+dw*(dv+du)+8)
c4(dx,"Font")
local dy,dz={},{}
for dA,dB in ab(a.Families)do
local dC=(dA-1)%dt
local dD=dC*(dr+du)//dt
local dE=(dC+1)*(dr+du)//dt-du-dD
local dF=g(c("TextButton",{Name="Face",BackgroundTransparency=.92,Position=b(14+dD,40+(dA-1)//dt*(dv+du)),Size=b(dE,dv),ZIndex=4},dx),{BackgroundColor3="LensTint"})
ao.Corner(dF,9,"ButtonCorner",9)
dy[dB.Name]=g(c("UIStroke",{ApplyStrokeMode=a6.Border},dF),{Color=function()
return e.FontFamily==dB.Name and h.Accent or h.Rim end})
dz[dA]=c0(dF,"Aa",18,0,3,dE,"TextPrimary",{Align=ap.Center,Height=22})
g(dz[dA],{FontFace=function()
return a.Face(dB,ag(900,a.Setting"Weight"+200))end})
local dG=c0(dF,dB.Name,dB.Label or 10,0,25,dE,"TextMuted",{Align=ap.Center,Height=13})
g(dG,{FontFace=function()
return a.Face(dB,500)end})
dF.MouseEnter:Connect(function()
ac(dF,aa.Hover,{BackgroundTransparency=.84})end)
dF.MouseLeave:Connect(function()
ac(dF,aa.Leave,{BackgroundTransparency=.92})end)
dF.MouseButton1Click:Connect(function()
at"Press"
cS()
a.Current.font=dB.Name
cT()
U(true)end)end
local dA=c3(dn,dx.Size.Y.Offset+8,82)
c0(dA,"Boldness",13,14,12,74,"TextSecondary",{Height=28})
local dB,dC,dD
local function dE()
return a.Fonts[e.FontFamily]end
local function dF()
local dG=dE()
if dD~=dG.Weights then
dD=dG.Weights
if dB then
dB:Destroy()end
local dH={}
for dI,dJ in ab(dG.Weights)do
dH[dI]=#dG.Weights<=4 and a.Weights[dJ]or"Aa"end
dB,dC=dh(dA,90,11,dr-76,30,dH,function(dI)
return a.Face(dG,dG.Weights[dI])end,function(dI)
cS()
a.Current.set.Weight=dG.Weights[dI]
cT()
U(true)end)end
local dH,dI=a.Setting"Weight",1
for dJ,dK in ab(dG.Weights)do
if ak(dK-dH)<ak(dG.Weights[dI]-dH)then
dI=dJ end end
dC(dI)end
local function dG()
local dH=dE()
if dH.Learned then
return end
task.spawn(function()
if a.LearnWeights(dH)and ds and not _ and dE()==dH then
dF()end end)end
c0(dA,"Size",13,14,44,74,"TextSecondary",{Height=28})
local dH,dI=false,a.Settings.TextSize
local dJ=di(c("Frame",{Name="Size",BackgroundTransparency=1,Position=b(28,45),Size=b(dr-14,28),ZIndex=4},dA))
local dK=dJ:AddSlider(nil,{Text="",Min=dI[1],Max=dI[2],Default=a.Setting"TextSize",Suffix="%",Compact=true,Callback=function(dK)
if dH or a.Setting"TextSize"==dK then
return end
cS"TextSize"
a.Current.set.TextSize=dK
ao.Apply()
cT()end})
dJ.Host:Build()
local dL=dr/l
local dM=dx.Size.Y.Offset+82+16
local dN=af(ah((dp-dM-46-38)/dL),3,8)
local dO=c3(dn,dM,ah(46+dN*dL+.5)+38)
c4(dO,"Text color")
local dP=1
local dQ={"All","Titles","Text","Small"}
local dR=ag(206,dr-116)
local dS,dT=dh(dO,14+dr-dR,9,dR,28,dQ,nil,function(dS)
dP=dS
U(true)end)
local dU,dV,dW
local function dX(dY,dZ,d_)
dW={dZ,d_}
for d0,d1 in ab(dm)do
if dP==1 or dP==d0+1 then
a.Current.paint[d1]={stops={{color=dY,position=0}},angle=90}end end
cR()end
dU=v(dO,14,46,dr,dN,4,function(dY,dZ,d_)
dn.ScrollingEnabled=false
cS()
at"Press"
dX(dY,dZ,d_)end,dX,function()
dn.ScrollingEnabled=true
dW=nil
cT()end)
dV=c("Frame",{Name="Knob",AnchorPoint=ad(.5,.5),Size=b(24,24),ZIndex=9},dU)
an(dV,8)
local dY=c("UIStroke",{Thickness=3},dV)
local dZ=46+ah(dN*dL+.5)+4
local d_=c1(dO,"Reset",13,14+dr-102,dZ,44,"TextMuted",function()
cS()
for d_,d0 in ab(dm)do
if dP==1 or dP==d_+1 then
a.Current.paint[d0]=nil end end
cT()end,{Height=30,Align=ap.Right})
local d0=di(c("Frame",{Name="Readable",BackgroundTransparency=1,Position=b(14,dZ),Size=b(dr,30),ZIndex=8},dO))
local d1=dl(d0,"Keep text readable","raw")
d0.Host:Build()
U=function(d2)
if d2 then
dF()
dG()
for d3,d4 in pairs(dy)do
local d5=e.FontFamily==d3
d4.Thickness,d4.Transparency=d5 and 2 or 1,d5 and 0 or.75
d4.Color=d5 and h.Accent or h.Rim end
dT(dP)
dH=true
dK:SetValue(a.Setting"TextSize")
dH=false
d1()end
local d3=dm[dP==1 and 2 or dP-1]
local d4=a.Current.paint[d3]
local d5=d4 and d4.stops[1].color or C(d3)[1].color
local d6,d7=s(d5)
if dW then
d6,d7=dW[1],dW[2]end
dV.Position,dV.BackgroundColor3=u(dU,d6,d7),d5
dY.Color=a.RingColor(d5)
local d8=false
for d9,ea in ab(dm)do
if(dP==1 or dP==d9+1)and a.Current.paint[ea]then
d8=true end end
d_.Visible=d8 end
U(true)
return function()
ds=false end end
dg[5]=function(dn)
local dp=cO.width-k*2
local dq=ah((dp-12)/2)
local dr=ah(dq*.52)
local ds={}
local function dt(du,dv,dw)
local dx,dy=a.Resolve(du.look)
local dz=dv==0
local dA=dy.Accent and dy.Accent.Sequence or aS(dx.AccentDeep,dx.Accent)
local dB=b(k+dv%2*(dq+12),dw+dv//2*(dr+34))
local dC=c("TextButton",{Name="Look",BackgroundColor3=m,Position=dB,Size=b(dq,dr),ZIndex=4},dn)
ao.Corner(dC,12,"CardCorner",12)
local dD=c("UIGradient",{Rotation=dy.Window and dy.Window.Angle or 115,Color=dy.Window and dy.Window.Sequence or a.Blend(dx.PaneTop,dx.PaneMid,dx.PaneBottom)},dC)
if dz then
g(dD,{Color=a.WindowColor,Rotation=a4("Window",115).Rotation})
g(c("UIStroke",{Thickness=2,ApplyStrokeMode=a6.Border},dC),{Color="Accent"})else
c("UIStroke",{Color=dx.Rim,Transparency=.6,ApplyStrokeMode=a6.Border},dC)end
local function dE(dF,dG,dH,dI,dJ,dK,dL)
local dM=c("Frame",{Position=ai(dF,dG),Size=ai(dH,dI),BackgroundColor3=dx[dJ]or m,BackgroundTransparency=dK,ZIndex=5},dC)
if dz and dx[dJ]then
g(dM,{BackgroundColor3=dJ})end
if dL then
an(dM,dL)end
return dM end
for dF=0,2 do
dE(.06,.14+dF*.17,.17,.08,dF==0 and"LensTint"or"Glyph",dF==0 and.4 or.7,3)end
local dF=dE(.29,.1,.65,.8,"Deep",.5,8)
if dz then
g(dF,{BackgroundColor3=function()
return a.Painted.Cards and a.Painted.Cards.Color or h.Deep end})elseif dy.Cards then
dF.BackgroundColor3=dy.Cards.Color end
for dG,dH in ab{{.34,.4},{.8,.1}}do
local dI=c("UIGradient",{Color=dA},dE(dH[1],.24,dH[2],.13,nil,0,4))
if dz then
g(dI,{Color=a7})end end
for dG=0,1 do
dE(.34,.5+dG*.16,.34-dG*.1,.06,"TextPrimary",.35,2)end
local dG=c0(dn,du.name,13,dB.X.Offset+2,dB.Y.Offset+dr+6,dq-62,"TextPrimary",{Bold=true})
aj(ds,dC)
aj(ds,dG)
if dz then
aj(ds,c0(dn,"In use",12,dB.X.Offset+dq-62,dB.Y.Offset+dr+6,60,G,{Align=ap.Right}))else
dC.MouseButton1Click:Connect(function()
cS()
at"Open"
local dH=a.Copy(du.look)
dH.name,dH.mine=du.name,true
cU(dH)end)
aj(ds,c1(dn,"Delete",12,dB.X.Offset+dq-62,dB.Y.Offset+dr+2,60,"TextMuted",function()
local dH,dI=a.Find(du.name)
if dI then
table.remove(a.Saved,dI)end
a.Relist()
a.Save()
U(true)end,{Medium=true,Align=ap.Right,Height=26}))end end
local du=c3(dn,0,136)
local dv=dp-28
local function dw(dx,dy,dz,dA,dB)
local dC=g(c("TextBox",{Name=dy,BackgroundTransparency=1,ClearTextOnFocus=false,Text="",PlaceholderText=dz,TextSize=13,TextXAlignment=ap.Left,ClipsDescendants=true,Position=b(14,dx),Size=b(dv-112,36),ZIndex=8},du),{TextColor3="TextPrimary",PlaceholderColor3="TextMuted",FontFace=function()
return aB.Medium end})
local dD
dD=c1(du,dA,13,14+dv-108,dx,108,G,function()
dB(dC,dD)end,{Align=ap.Right,Height=36})
g(c("Frame",{Position=b(14,dx+37),Size=d(1,-28,0,1),BackgroundTransparency=.85,Visible=dx<80,ZIndex=5},du),{BackgroundColor3="Rim"})
return dC,dD end
local dx,dy={},{}
local function dz(dA,dB)
dx[dA]=dx[dA]or dA.Text
local dC={}
dy[dA],dA.Text=dC,dB
av(1.6,function()
if dy[dA]==dC and dA.Parent then
dA.Text=dx[dA]end end)end
dw(10,"NewName","Name this look","Save",function(dA,dB)
local dC=a.Current.paint.Window
local dD=a.CleanName(dA.Text)
if dD==""then
dD=a.FreeName(dC and a.Describe(dC.stops)or"Look")elseif dD==a.DEFAULT_NAME or rawget(aU,dD)then
dD=a.FreeName(dD)end
local dE=a.Find(dD)
if dE then
dE.look=a.Copy(a.Current)elseif#a.Saved>=24 then
return dz(dB,"Full, delete one")else
aj(a.Saved,1,{name=dD,look=a.Copy(a.Current)})end
dA.Text=""
a.Relist()
a.Save()
U(true)
dz(dB,"Saved")end)
dw(50,"MyCode","Share it with a code","Copy my code",function(dA,dB)
local dC=a.Encode(a.Current)
local dD=al(setclipboard)=="function"and setclipboard or al(toclipboard)=="function"and toclipboard
if dD and pcall(dD,dC)then
dz(dB,"Copied")else
dA.Text=dC end end)
dw(90,"Paste","Paste a friend's code","Use it",function(dA,dB)
local dC=a.Decode(dA.Text)
if not dC then
return dz(dB,"Not a code")end
cS()
dA.Text=""
dC.mine=true
cU(dC)
dz(dB,"Done")end)
U=function(dA)
if not dA then
return end
for dB,dC in ab(ds)do
dC:Destroy()end
aK(ds)
dt({name="Now",look=a.Current},0,148)
for dB,dC in ab(a.Saved)do
dt(dC,dB,148)end
dn.CanvasSize=b(0,148+math.ceil((#a.Saved+1)/2)*(dr+34)+6)end
U(true)end
local dn,dp,dq=nil,{},nil
local function dr(ds,dt,du)
local dv=ds:FindFirstChild("Arrow",true)
for dw,dx in ab(dv and dv:GetChildren()or{})do
if du then
ac(dx,du,{BackgroundTransparency=dt})else
dx.BackgroundTransparency=dt end end end
local function ds(dt,du,dv)
local dw=dt[du]
g(dt,{[du]=dv})
local dx=dt[du]
if dw==dx then
return end
dt[du]=dw
ac(dt,aa.Hover,{[du]=dx})end
function cN(dt,du,dv)
dt=F(dt)or 1
if du and a.PartNamed[du]then
O=du end
if dt==1 then
I:ClosePopup()end
if dq then
dq()end
dq,U=nil,nil
local dw=V and dt<V and-1 or 1
local dx=0
if T then
local dy=T
if dv then
dy:Destroy()else
dy.Interactable,dy.ScrollingEnabled=false,false
dx=dy.Position.X.Scale
dr(dy,1,aa.Press)
ac(dy,aa.Move,{Position=d(-dw,0,0,dy.Position.Y.Offset)})
av(aa.Move.Time,function()
dy:Destroy()end)end end
V,N=dt,dt
de(nil)
local dy=cO.header+cO.tabs+8
local dz=cO.height-dy-58
T=c("ScrollingFrame",{Name="Page",BackgroundTransparency=1,Position=b(0,dy),Size=d(1,-4,0,dz),CanvasSize=d(),AutomaticCanvasSize=dt~=5 and aA.Y or aA.None,ScrollingDirection=aY.Y,ScrollingEnabled=dt~=1,ScrollBarThickness=dt~=1 and 3 or 0,ScrollBarImageTransparency=.5,ZIndex=5},cX)
g(T,{ScrollBarImageColor3="Glyph"})
dq=dg[dt](T,dz)
if not dv then
T.Position=d(dx+dw,0,0,dy)
local dA=T
dr(dA,1)
av(aa.Move.Time*.7,function()
if dA.Parent then
dr(dA,0,aa.Hover)end end)
ac(T,aa.Move,{Position=b(0,dy)})end
for dA,dB in ab(dp)do
local dC=dA==dt
local dD=dC and"TextPrimary"or"TextMuted"
if dB.Icon then
ds(dB.Icon,dB.Icon:IsA"TextLabel"and"TextColor3"or"ImageColor3",dD)end
if dB.Label then
ds(dB.Label,"TextColor3",dD)end end
dn:SetTarget(k+(dt-1)*dn.length)
if dv then
dn:Snap()end end
local function dt()
c5:ClearAllChildren()
c6:ClearAllChildren()
aK(dp)
local du=cO.kind=="side"
local function dv(dw,dx)
local dy=c2(c5,"Close",dw-15,dx-15,30,30,function()
e:CloseCustomize()end)
for dz,dA in ab{45,-45}do
local dB=g(c("Frame",{AnchorPoint=ad(.5,.5),Position=ai(.5,.5),Size=b(13,2),Rotation=dA,ZIndex=9},dy),{BackgroundColor3="TextPrimary"})
an(dB,1)end end
if cO.header>0 then
c0(c5,"Customize",20,k+4,9,240,"TextPrimary",{Bold=true,Height=24})
c0(c5,"Tap any part of your menu to paint it",12,k+4,33,320,"TextMuted",{Height=16})
dv(cO.width-k-15,30)elseif du then
dv(cO.width-k-15,27)end
local dw=cO.width-k*2-(du and 40 or 0)
local dx=dw/#E
local dy,dz=cO.header+(cO.header>0 and 0 or 8),cO.tabs-(cO.header>0 and 0 or 8)
local dA=c("Frame",{Name="Lens",BackgroundTransparency=1,Position=b(k,dy),Size=b(dx,dz),ZIndex=5},c5)
local dB=be(dA,f.TabRadius,5,true,true)
dn=bH(dA,dB,{Axis="X",Width=dx,MaxStretch=26,StretchPerSpeed=.04,Squash=3,PressX=4,PressY=2})
for dC,dD in ab(E)do
local dE=c("TextButton",{Name=dD.Name,BackgroundTransparency=1,Position=b(k+(dC-1)*dx,dy),Size=b(dx,dz),ZIndex=8},c5)
local dF={Icon=dD.Icon and H(dE,dD.Icon,19,9,"TextMuted")}
if not dD.Icon then
dF.Icon=c0(dE,"Aa",16,0,0,40,"TextMuted",{Align=ap.Center,Bold=true,Height=20,Z=9})
dF.Icon.AnchorPoint=ad(.5,.5)end
if dF.Icon then
dF.Icon.Position=d(.5,0,du and.5 or 0,du and 0 or 17)end
if not(du and dF.Icon)then
dF.Label=c0(dE,dD.Name,12,0,0,dx,"TextMuted",{Align=ap.Center,Bold=true,Z=9})
dF.Label.Position=dF.Icon and b(0,dz-21)or d(0,0,.5,-9)end
dp[dC]=dF
dE.MouseButton1Down:Connect(function()
dn:SetPressed(true)end)
dE.MouseButton1Up:Connect(function()
dn:SetPressed(false)end)
dE.MouseLeave:Connect(function()
dn:SetPressed(false)end)
dE.MouseButton1Click:Connect(function()
if V==dC then
return end
at"Tab"
cN(dC)end)end
local function dC(dD,dE,dF,dG)
c0(c2(c6,dD,k+dE,6,dF,38,dG),dD,13,0,0,dF,"TextPrimary",{Bold=true,Align=ap.Center,Height=38,Z=9})end
dC("Undo",0,62,function()
local dD=table.remove(S)
if dD then
cU(dD)end end)
dC("Surprise me",70,110,function()
cS()
local dD=a.Copy(a.Current)
dD.name,dD.mine=nil,true
local dE,dF=math.random(),(math.random()<.5 and-1 or 1)*(.06+math.random()*.14)
local dG=math.random()<.2
local dH,dI=dG and.12+math.random()*.2 or.55+math.random()*.4,dG and.97 or.4+math.random()*.6
local dJ=(dE+.42+math.random()*.2)%1
dD.paint={Window={angle=45*math.random(0,7),stops={{color=Color3.fromHSV(dE,dH,dI),position=0},{color=Color3.fromHSV((dE+dF)%1,dH,dI*.92),position=1}}},Accent={angle=0,stops={{color=Color3.fromHSV(dJ,dG and.85 or.62,dG and.8 or 1),position=0},{color=Color3.fromHSV((dJ+.07)%1,dG and.75 or.5,dG and.92 or 1),position=1}}}}
cU(dD)end)
local dD=ag(124,cO.width-k*2-188)
local dE=c("TextButton",{Name="Done",BackgroundColor3=m,AnchorPoint=ad(1,0),Position=d(1,-k,0,6),Size=b(dD,38),ZIndex=8},c6)
ao.Corner(dE,10,"ButtonCorner",9)
a.Hairline(dE)
g(c("UIGradient",{},dE),{Color=a7})
c0(dE,"Done",13,0,0,dD,aO,{Bold=true,Align=ap.Center,Height=38,Z=9})
dE.MouseButton1Click:Connect(function()
at"Close"
e:CloseCustomize()end)end
function cF(du)
local dv,dw=a_(),ct()
local dx,dy=K.Size.X.Offset,K.Size.Y.Offset
local dz=af(dy,560,640)
local dA=ag(dv.X*.96/(dx+j+i),dv.Y*f.ViewportFill/ae(dy,dz))
local dB=ag(a.Scale(),dA)
local dC=aN.TouchEnabled and not aN.KeyboardEnabled
local dD,dE,dF
if dA>=(dC and.78 or.6)then
local dG=(dv.X-(dx+j+i)*dB)/2
dD={kind="wide",width=i,height=dz,header=60,tabs=50,scale=dB,at=ad(dG+(dx+j+i/2)*dB,dv.Y/2)}
dE,dF=ad(dG+dx*dB/2,dv.Y/2),dB elseif dv.X>dv.Y then
local dG,dH=af(ah(dv.X*.45),300,400),ag(dv.Y-24,560)
local dI,dJ=dv.X-dG-36,dv.Y-dw-12
dD={kind="side",width=dG,height=dH,header=0,tabs=46,scale=1,at=ad(dv.X-12-dG/2,dv.Y/2)}
dF=ag(dI/dx,dJ/dy)
dE=ad(12+dI/2,dw+dJ/2)else
local dG,dH=ag(dv.X-16,460),af(ah(dv.Y*.56),380,520)
local dI=dv.Y-dw-dH-24
dD={kind="tall",width=dG,height=dH,header=0,tabs=58,scale=1,at=ad(dv.X/2,dv.Y-8-dH/2)}
dF=ag((dv.X-20)/dx,dI/dy)
dE=ad(dv.X/2,dw+4+dI/2)end
local dG=not cO or cO.kind~=dD.kind or cO.width~=dD.width or cO.height~=dD.height
cO=dD
cV.Size=b(dD.width,dD.height)
local dH,dI,dJ=b(dE.X,dE.Y),b(dD.at.X,dD.at.Y),du and aa.Now or aa.Move
if du then
K.Position,L.Scale,cV.Position,cW.Scale=dH,dF,dI,dD.scale else
cV.Position,cW.Scale=dI+(dD.kind=="tall"and b(0,60)or b(60,0)),dD.scale*.94 end
ac(K,dJ,{Position=dH})
ac(L,dJ,{Scale=dF})
ac(cV,dJ,{Position=dI})
ac(cW,dJ,{Scale=dD.scale})
if dG then
dt()
cN(V or N,nil,true)end end
I.Customizing={Place=function(du)
cF(du)
if Z then
task.defer(function()
if not _ then
de(Z)end end)end end,Show=cN,Refresh=function()
if U then
U(true)end end,Corner=function(du)
cY.Corner.CornerRadius,cZ.CornerRadius=aC(0,du),aC(0,du)
cY.Specular.Size=d(1,-du*4,0,1)
cY.Edge.SliceScale=ae(du,1)/f.SliceBaseRadius end,Close=function(du)
if _ then
return end
_=true
I.Customizing,U=nil,function()end
if W then
W:Disconnect()
W=nil
cP()end
if dq then
dq()end
for dv,dw in ab(cE)do
dw:Disconnect()end
if X then
X=nil
a.Save()end
c7:Destroy()
c8:Destroy()
local dv=I:FitScale()
local dw=I.Phone and I.RestAt or I.KeepInReach(R,dv)
if du then
I.CustomizeHome=nil
ac(K,aa.Now,{Position=dw})
ac(L,aa.Now,{Scale=dv})
K.Position,L.Scale=dw,dv
cV:Destroy()
return end
local dx=ac(K,aa.Move,{Position=dw})
I.GoingHome=dx
av(aa.Move.Time+.1,function()
if I.Customizing or I.GoingHome~=dx then
return end
I.CustomizeHome=nil
if I:FitScale()~=dv or I.Phone and I.RestAt~=dw then
M:_rescale()end end)
ac(L,aa.Move,{Scale=dv})
ac(cW,aa.Exit,{Scale=cW.Scale*.9})
ac(cV,aa.Exit,{Position=cV.Position+(cO.kind=="tall"and b(0,cO.height+40)or b(cO.width+60,0))})
av(aa.Exit.Time,function()
cV:Destroy()end)end}
V=F(P)
if Q and a.PartNamed[Q]then
O=Q end
at"Open"
cF(false)
c8.Visible=false
av(aa.Move.Time,function()
if not _ and V==1 then
de(df(O))end end)end end end
function a.CustomizeSign(i,j)
local k=aG(i,"palette",nil,17,j)
if k then
k.Position,k.ScaleType=ai(.5,.5),Enum.ScaleType.Stretch
return g(k,{ImageColor3="TextPrimary"})end
for l=-1,1 do
an(g(c("Frame",{AnchorPoint=ad(.5,.5),Position=d(.5,l*6,.5,l==0 and-3 or 2),Size=b(5,5),ZIndex=j},i),{BackgroundColor3=l==0 and"TextPrimary"or"Accent"}),3)end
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
g(as(m,{Name="Label",Text=l.Text,FontFace=ax,TextSize=13,Size=d(1,0,0,18)}),{TextColor3="TextSecondary"})
local n=c("TextButton",{Name="Ramp",AnchorPoint=ad(0,1),Position=d(0,0,1,0),Size=d(1,0,0,20),BackgroundColor3=ar(1,1,1),ZIndex=2},m)
ao.Bind(c("UICorner",{},n),b7)
g(c("UIGradient",{},n),{Color=a7})
local o=g(ao.Border(n,.6),{Color="Rim"})
n.MouseEnter:Connect(function()
ac(o,aa.Hover,{Transparency=.25})
at"Hover"end)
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
local function cE(i,j)
ck()
local k=a.Load()
a.Relist()
if j and rawget(aU,j)and not(k and k.mine)then
k={base=j,paint={},set={},name=j}
i.Theme=j end
if k then
a.Current=k
local l,m=a.Resolve(k)
a.Painted=m
for n,o in pairs(l)do
h[n]=o end end
b4()
bA()
if i.ActiveLoading then
bj()end end
local function cF(i,j,k,l)
local m=c("ScreenGui",{Name="FishyUI",ResetOnSpawn=false,IgnoreGuiInset=true,ClipToDeviceSafeArea=false,ZIndexBehavior=Enum.ZIndexBehavior.Sibling,DisplayOrder=l and 1000 or 100})
local n=c("Frame",{Name=j,BackgroundTransparency=1,AnchorPoint=ad(.5,.5),Visible=false,ZIndex=1},m)
local o=c("UIScale",{Scale=1},n)
bC(n,22,"ShadowTransparency",0)
local p=c("Frame",{Name="Main",Size=ai(1,1),ClipsDescendants=true,ZIndex=1},n)
local q=cc(p,k,50,true)
local r=cf(p,k)
i.ScreenGui,i.Holder,i.Scale,i.Main=m,n,o,p
local s=c("Frame",{Name="Overlay",BackgroundTransparency=1,Size=ai(1,1),ZIndex=150},n)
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
c("TextButton",{Name="PopupCatcher",BackgroundTransparency=1,Size=ai(1,1),ZIndex=0},v)end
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
return ae(0,x.X),ae(0,x.Y),ag(n.Size.X.Offset,y.X),ag(n.Size.Y.Offset,y.Y)end
function i:PlacePopup(w,x,y,z,A)
local B=i:ToLocal(x.AbsolutePosition)
local C=x.AbsoluteSize/o.Scale
local D=w.Size.X.Offset
local E,F,G,H=v()
if A and H-ae(F,f.PageHeaderHeight)>=z+16 then
F=ae(F,f.PageHeaderHeight)end
local I=D>=C.X-1 and B.X or(B.X+C.X-D)
local J=f.PagePadding
I=ag(af(I,E+J,ae(E+J,G-D-J)),ae(G-D-J,J))
local K=B.Y+C.Y+y
if K+z>H-8 and B.Y-y-z>F+8 then
w.AnchorPoint=ad(0,1)
w.Position=b(I,ae(F+z+8,ag(B.Y-y,H-8)))else
w.AnchorPoint=ad(0,0)
w.Position=b(I,ag(af(K,F+8,ae(F+8,H-z-8)),ae(H,z+16)-z-8))end
return H-8-K end
local w,x,y,z
local function A()
w=c("Frame",{Name="Tooltip",Size=b(0,0),AutomaticSize=aA.XY,Visible=false,ZIndex=50},s)
local B=bt(w,8,20)
B.Edge.Position,B.Edge.Size=b(-9,-6),d(1,18,1,12)
B.Specular.Position=d(.5,0,0,-5)
aR(w,9,6,9,6)
x=g(as(w,{FontFace=ax,TextSize=12,TextWrapped=true,TextTruncate=aJ.None,AutomaticSize=aA.Y,ZIndex=51}),{TextColor3="TextSecondary"})
y=c("UIScale",{Scale=1},w)
z=cq{{w,"BackgroundTransparency","PopupClear"},{B.Border,"Transparency","BorderTransparency"},{B.Specular,"BackgroundTransparency"},{B.Edge,"ImageTransparency","EdgeTransparency"},{x,"TextTransparency"}}end
local B,C,D=nil,0,0
function i:ShowTooltip(E,F)
B=E
C+=1
local G=C
av(os.clock()-D<.3 and.05 or.35,function()
if G~=C or B~=E or not E.Parent or next(b1)then
return end
if u[1]and not E:IsDescendantOf(u[#u].Frame)then
return end
if not w then
A()end
x.Text=F
local H=ag(240,aD(F,12,au.GothamMedium)*1.05+2)
x.Size=b(H,0)
local I=i:ToLocal(E.AbsolutePosition)
local J=E.AbsoluteSize/o.Scale
local K,L,M=v(not E:IsDescendantOf(n))
local N=I.Y+J.Y+6
local O=N+12+b9(F,12,H)+8>i:ToLocal(m.AbsolutePosition+a_()).Y
w.AnchorPoint=ad(0,O and 1 or 0)
w.Position=b(af(I.X,K+8,ae(K+8,M-H-26)),O and I.Y-6 or N)
if not w.Visible then
y.Scale=.92
z(0)end
w.Visible=true
z(1,aa.Hover)
ac(y,aa.Enter,{Scale=1})end)end
function i:HideTooltip(E)
if E and not(B and(E==B or B:IsDescendantOf(E)))then
return end
B=nil
C+=1
if not w or not w.Visible then
return end
local F=C
D=os.clock()
z(0,aa.Exit)
ac(y,aa.Exit,{Scale=.95})
av(aa.Exit.Time,function()
if F==C then
w.Visible=false end end)end
return m,n,o,p,q,r end
function e:CreateWindow(i)
local j=i and i.Size~=nil
i=aZ({Title="",Footer="",Icon=nil,Position=b(6,6),Size=b(760,600),AutoShow=true,Center=true,AlwaysOnTop=false,CornerRadius=14,NotifySide="Right",ShowCustomCursor=true,ToggleKeybind=Enum.KeyCode.RightControl,Brand="Fishy Studios",Theme=nil,ThemeSelect=nil,Blur=false,Bubble=true,Satellites=false,BubbleText=nil},i)
self.CornerRadius=i.CornerRadius
self.NotifySide=i.NotifySide
self.ShowCustomCursor=i.ShowCustomCursor
self.ToggleKeybind=i.ToggleKeybind
cE(self,i.Theme)
i.OwnCornerRadius=i.CornerRadius
i.CornerRadius=a.Current.set.WindowCorner or i.CornerRadius
self.CornerRadius=i.CornerRadius
local k={AlwaysOnTop=i.AlwaysOnTop,Tabs={},ActiveTab=nil,OnTabOrderChanged=nil,OnThemeChanged=nil}
local l={Info=i,Window=k,Found={}}
self.Window=k
local m=bc()
local n=e.IsMobile and ag(m.X,m.Y)<f.PhoneUnder
a.SizeSet=j and not n
l.Phone,l.Flat=n,n
l.Shape=n and(m.X>m.Y and"side"or"up")or"desk"
f.HeaderButtons=i.DisableSearch and 2 or 3
if n then
f.SidebarWidth,f.HeaderButton,f.PageHeaderHeight,f.FooterHeight,f.PagePadding=172,36,48,0,10 end
f.HeaderReserve=f.PagePadding+f.HeaderButtons*f.HeaderButton+(n and 8 or 14)
local o=bc()
local p=ad(i.Size.X.Scale*o.X+i.Size.X.Offset,i.Size.Y.Scale*o.Y+i.Size.Y.Offset)
p=ad(ae(p.X,f.MinWindow.X),ae(p.Y,f.MinWindow.Y))
local q,r,s,t,u,v=cF(l,"Window",i.CornerRadius,i.AlwaysOnTop)
local w=self.ScreenGui
if w then
self:OnUnload(function()
w:Destroy()end)end
self.ScreenGui=q
r.Position=i.Center and ai(.5,.5)or(i.Position+b(p.X/2,p.Y/2))
r.Size=b(p.X,p.Y)
local x=c("Frame",{Name="BrandHeader",BackgroundTransparency=1,Position=b(f.SidebarInset+6,10),Size=d(0,f.SidebarWidth-f.SidebarInset*2,0,f.BrandHeight-14),ZIndex=6},t)
local y,z=i.Brand~="",i.Title~=""and i.Title or"FishyUI"
local A=i.Icon and aG(x,i.Icon,nil,28,6)
local B=A and 37 or 0
if A then
A.Position=d(0,12,.5,0)
if A.ImageRectSize.X>0 then
g(A,{ImageColor3="Accent"})end end
local C=g(as(x,{Name="Title",Text=z,TextSize=16,AnchorPoint=ad(0,.5),Position=d(0,B,.5,y and-9 or 0),Size=d(1,-B,0,20),ZIndex=6}),{TextColor3="TextPrimary"})
local D
if y then
D=g(as(x,{Name="Brand",Text=i.Brand,FontFace=ax,TextSize=11,AnchorPoint=ad(0,.5),Position=d(0,B,.5,10),Size=d(1,-B,0,14),ZIndex=6}),{TextColor3="TextMuted"})end
local E=f.PageHeaderHeight+2-f.SidebarPad
local F=c("ScrollingFrame",{Name="Sidebar",BackgroundTransparency=1,Position=b(f.SidebarInset-f.SidebarPad,E),CanvasSize=d(),ScrollBarThickness=0,ScrollingDirection=aY.Y,ZIndex=5},t)
aR(F,f.SidebarPad,f.SidebarPad,f.SidebarPad,f.SidebarPad)
local G=g(c("Frame",{Name="SidePlate",Position=b(8,8),Size=d(0,f.SidebarWidth-8,1,-16),ZIndex=1},t),{BackgroundColor3=cu"Sidebar",BackgroundTransparency=function()
return a.Painted.Sidebar and.2 or 1-h.CardFill*.84 end})
ao.Corner(G,10,"CardCorner",12)
g(c("UIGradient",{},G),a4("Sidebar",90))
local H=c("Frame",{Name="Content",BackgroundTransparency=1,Position=b(f.SidebarWidth,0),Size=d(1,-f.SidebarWidth,1,-f.FooterHeight),ClipsDescendants=true,ZIndex=5},t)
local I=c("Frame",{Name="DragLayer",BackgroundTransparency=1,Size=ai(1,1),ZIndex=100},r)
l.Sidebar,l.Content,l.DragLayer=F,H,I
local J=g(as(t,{Name="Footer",Text=i.Footer,FontFace=ax,TextSize=11,AnchorPoint=ad(0,1),Visible=not n,ZIndex=15}),{TextColor3="TextMuted"})
local function K()
if n then
return end
local L=f.SidebarWidth-f.SidebarInset*2-12
local M=aD(J.Text,11,au.GothamMedium)<=L
J.TextXAlignment=M and ap.Left or ap.Center
J.Position=M and d(0,f.SidebarInset+6,1,-14)or d(0,f.SidebarWidth,1,0)
J.Size=M and b(L,18)or d(1,-f.SidebarWidth-30,0,f.FooterHeight)
H.Size=d(1,-f.SidebarWidth,1,M and-15 or-f.FooterHeight)
F.Size=d(0,f.SidebarWidth-8,1,-E-(M and J.Text~=""and f.FooterHeight+6 or 8))end
K()
local L=e.IsMobile and 34 or f.ResizeGrip
local M=c("TextButton",{Name="ResizeGrip",BackgroundTransparency=1,AnchorPoint=ad(1,1),Position=d(1,-2,1,-2),Size=b(L,L),Visible=not n and i.Resizable~=false,ZIndex=25},t)
local N={}
for O,P in ab{{center=ad(9.5,9.5),size=ad(9,1.5),rotation=45},{center=ad(10.75,13),size=ad(5,1.5),rotation=0},{center=ad(13,10.75),size=ad(1.5,5),rotation=0}}do
aj(N,g(c("Frame",{AnchorPoint=ad(.5,.5),Position=b(L-f.ResizeGrip+P.center.X,L-f.ResizeGrip+P.center.Y),Size=b(P.size.X,P.size.Y),Rotation=P.rotation,BackgroundTransparency=.35,ZIndex=26},M),{BackgroundColor3="Glyph"}))end
local O,P
local function Q(R)
for S,T in ab(N)do
ac(T,aa.Hover,{BackgroundColor3=R and h.Accent or h.Glyph,BackgroundTransparency=R and 0 or.35})end end
M.MouseEnter:Connect(function()
Q(true)end)
M.MouseLeave:Connect(function()
if not O then
Q(false)end end)
M.InputBegan:Connect(function(R)
if not aP(R)or l.Customizing then
return end
O=true
Q(true)
local S,T,U,V=R.Position,r.Position,r.Size.X.Offset,r.Size.Y.Offset
aW(R,function(W)
local X=s.Scale
local Y=a_()
local Z=W-S
local _=af(U+Z.X/X,f.MinWindow.X,ae(f.MinWindow.X,Y.X*f.ViewportFill/X))
local cN=af(V+Z.Y/X,f.MinWindow.Y,ae(f.MinWindow.Y,Y.Y*f.ViewportFill/X))
r.Size=b(_,cN)
r.Position=l.KeepInReach(d(T.X.Scale,T.X.Offset+(_-U)*X/2,T.Y.Scale,T.Y.Offset+(cN-V)*X/2),X)end,function()
O,P=false,s.Scale
Q(false)end)end)
local function R(S)
local T,U=a_(),r.Size
return(f.HeaderReserve+f.Grip-U.X.Offset)*S,T.X-(f.SidebarInset+8+f.Grip)*S,n and 6 or af(T.Y-U.Y.Offset*S,0,ct()),T.Y-(x.Position.Y.Offset+30)*S end
local function S(T,U)
local V=a_()
return T.X.Scale*V.X+T.X.Offset-r.Size.X.Offset*U/2,T.Y.Scale*V.Y+T.Y.Offset-r.Size.Y.Offset*U/2 end
function l.KeepInReach(T,U)
local V,W=S(T,U)
local X,Y,Z,_=R(U)
return T+b(ae(X,ag(V,Y))-V,ae(Z,ag(W,_))-W)end
local T={Whole=true,x=0,y=0,vx=0,vy=0}
local function U(V,W,X)
T.x,T.y,T.vx,T.vy=r.Position.X.Offset,r.Position.Y.Offset,W.X,W.Y
T.to,T.stiffness,T.seen=V,X,r.Position
am.Wake(T)end
function T:Step(V)
if r.Position~=self.seen then
return false end
local W=self.to
self.x,self.vx=am.Solve(self.x,self.vx,W.X.Offset,self.stiffness,1,V)
self.y,self.vy=am.Solve(self.y,self.vy,W.Y.Offset,self.stiffness,1,V)
local X=ak(self.x-W.X.Offset)+ak(self.y-W.Y.Offset)>.4 or ak(self.vx)+ak(self.vy)>6
self.seen=X and d(W.X.Scale,ah(self.x+.5),W.Y.Scale,ah(self.y+.5))or W
r.Position=self.seen
return X end
local function V(W,X)
return X*(1-math.exp(-W/(X*2.5)))end
local W
local function X(Y,Z)
local _=S(r.Position,s.Scale)
local cN,cO=R(s.Scale)
if _<cN-12 or _>cO+12 then
if k.ActiveTab then
return l.EnterPill(_<cN and"Left"or"Right",Y)end end
Z=ad(af(Z.X,-750,750),af(Z.Y,-750,750))
local cP=l.KeepInReach(r.Position+b(Z.X*.08,Z.Y*.08),s.Scale)
cP=d(cP.X.Scale,ah(cP.X.Offset+.5),cP.Y.Scale,ah(cP.Y.Offset+.5))
W,l.RestAt=cP,cP
U(cP,Z,aw.Glide)end
local Y
local function Z(_,cN,cO)
Y=_
aW(_,function(cP)
if Y==_ then
cN(cP)end end,function(cP)
if Y==_ then
cO(cP)end end)end
function l:BindDrag(_)
_.InputBegan:Connect(function(cN)
if not aP(cN)or l.Customizing or e.CantDragForced then
return end
if l.GoingHome then
l.GoingHome:Cancel()end
if l.Shape=="up"then
return l.PullSheet(cN)end
T.seen=nil
local cO,cP=cN.Position,r.Position
local cQ,cR=S(cP,s.Scale)
local cS,cT,cU,cV=R(s.Scale)
cU,cV=ag(cU,cR)-cR,ae(cV,cR)-cR
local cW=false
Z(cN,function(cX)
local cY=cX-cO
cW=cW or cY.Magnitude>2
local cZ=af(cY.Y,cU,cV)
cZ+=math.sign(cY.Y-cZ)*V(ak(cY.Y-cZ),24)
r.Position=cP+b(cY.X,cZ)end,function(cX)
if cW then
X(cP,cX)end end)end)end
x.Active=true
l:BindDrag(x)
local _,cN=1,nil
function l.PullSheet(cO)
T.seen=nil
local cP=l.RestAt or r.Position
local cQ,cR=cO.Position.Y-r.Position.Y.Offset+cP.Y.Offset,0
Z(cO,function(cS)
cR=cS.Y-cQ
r.Position=cP+b(0,cR>0 and cR or-V(-cR,10))end,function(cS)
if cS.Y>-200 and(cR>90 or cR>12 and cS.Y>700)then
l.AfterPour=function()
r.Position=cP end
e:Toggle(false)elseif cR~=0 then
U(cP,cS,aw.Move)end end)end
function l.Arrange()
if not n then
return end
Y,l.AfterPour=nil,nil
local cO=a_()
local cP=cO.Y>cO.X
local cQ=cP and"up"or"side"
if l.Shape~=cQ then
l:ClosePopup()end
l.Shape=cQ
if cP then
_=af((cO.X-12)/322,.95,1.25)
local cR,cS=ag(cO.X-12,540),ag(cO.Y*.72,640)
r.Size=b(ah(cR/_),ah(cS/_))
r.Position=d(.5,0,1,-ah(cS/2)-4)else
_=af((cO.X-16)/636,.9,1.25)
local cR,cS=ag(cO.X-16,820),ag(cO.Y-12,540)
r.Size=b(ah(cR/_),ah(cS/_))
r.Position=l.KeepInReach(W or ai(.5,.5),l:FitScale())end
l.RestAt=r.Position
s.Scale=l:FitScale()
x.Visible=not cP
local cR=0
if cP then
local cS=60
F.Position,F.Size=d(0,6,1,-cS-8),d(1,-12,0,cS+4)
F.ScrollingDirection=aY.X
G.Position,G.Size=d(0,6,1,-cS-6),d(1,-12,0,cS)
H.Position,H.Size=b(0,8),d(1,0,1,-cS-18)
if not cN then
cN=g(c("Frame",{Name="Grabber",AnchorPoint=ad(.5,0),Position=d(.5,0,0,6),Size=b(34,4),BackgroundTransparency=.5,ZIndex=22},t),{BackgroundColor3="Rim"})
an(cN,2)end else
local cS=bx.TopbarInset
local cT,cU=(cO.X-r.Size.X.Offset*_)/2,(cO.Y-r.Size.Y.Offset*_)/2
local cV=if cS.Min.X>cT+20 then ae(0,(cS.Max.Y-cU)/_-8)else 0
local cW=f.BrandHeight+2+cV
x.Position=b(f.SidebarInset+6,12+cV)
F.Position,F.Size=b(8,cW-f.SidebarPad),d(0,f.SidebarWidth-8,1,-cW-8+f.SidebarPad)
F.ScrollingDirection=aY.Y
G.Position,G.Size=b(8,8),d(0,f.SidebarWidth-8,1,-16)
H.Position,H.Size=b(f.SidebarWidth,0),d(1,-f.SidebarWidth,1,0)
cR=ae(0,math.ceil((cS.Min.X-cT)/_)-f.SidebarWidth-f.PagePadding)end
l.TitleIndent=cR
if cN then
cN.Visible=cP end
for cS,cT in ab{l.MinimizeButton,l.CustomizeButton,l.SearchButton or nil}do
cT.Position=d(1,cT.Position.X.Offset,0,cP and 14 or 6)end
l.HeaderKey.Position=d(1,-10,0,cP and 17 or 9)
if l.ArrangeTabs then
l.ArrangeTabs()end
l.AskAgain()end
local cO=g(c("Frame",{Name="HeaderKey",AnchorPoint=ad(1,0),Position=d(1,-f.PagePadding,0,15),Size=b(f.HeaderButtons*f.HeaderButton,30),BackgroundTransparency=.88,ZIndex=19},t),{BackgroundColor3="LensTint"})
an(cO,10)
g(c("UIStroke",{Transparency=.7},cO),{Color="Rim"})
for cP=1,f.HeaderButtons-1 do
g(c("Frame",{Name="Split",Position=d(cP/f.HeaderButtons,0,0,8),Size=d(0,1,1,-16),BackgroundTransparency=.8,ZIndex=20},cO),{BackgroundColor3="Rim"})end
l.HeaderKey=cO
local cP=ch(t,"Minimize",0)
local cQ=g(c("Frame",{Name="Bar",AnchorPoint=ad(.5,.5),Position=ai(.5,.5),Size=b(11,2),ZIndex=21},cP),{BackgroundColor3="TextPrimary"})
an(cQ,1)
cP.MouseEnter:Connect(function()
ac(cQ,aa.Hover,{Size=b(13,2)})end)
cP.MouseLeave:Connect(function()
ac(cQ,aa.Leave,{Size=b(11,2)})end)
cP.MouseButton1Click:Connect(function()
e:Toggle(false)end)
local cR=ch(t,"Customize",1)
a.CustomizeSign(cR,21)
cR.MouseButton1Click:Connect(function()
e:OpenCustomize()end)
local cS=not i.DisableSearch and ch(t,"Search",2)
local cT=cS and aG(cS,"search",nil,15,21)
if cT then
cT.Position=ai(.5,.5)
g(cT,{ImageColor3="TextPrimary"})end
l.MinimizeButton,l.CustomizeButton,l.SearchButton=cP,cR,cS
if i.UnlockMouseWhileOpen then
cP.Modal=true end
function l:OnThemeChanged()end
self.Tabs,self.Dialogues={},{}
local cU=getmetatable(self).__index
setmetatable(self,{__index=function(cV,cW)
if cW~="KeybindFrame"and cW~="KeybindMenu"and cW~="KeybindContainer"or cV.Unloaded then
return cU(cV,cW)end
aV.KeybindFrame(q)
return rawget(cV,cW)end})
local cV,cW=p,nil
local function cX()
local cY=r.Size
if n or cY.X.Scale~=0 or cY.Y.Scale~=0 then
return end
if cW and cY~=cW then
cV=ad(cY.X.Offset,cY.Y.Offset)end
local cZ,c_=a.Scale(),a_()*f.ViewportFill
local c0=if cZ>1 and not e.IsMobile then cZ else ag(cZ,e.IsMobile and 1 or cZ*.85)
local c1=af(ag(c_.X/cV.X,c_.Y/cV.Y),c0,cZ)
local function c2(c3)
return af(ah(c_[c3]/c1),ag(f.MinWindow[c3],cV[c3]),cV[c3])end
cW=b(c2"X",c2"Y")
if cY~=cW then
r.Size=cW end end
function l:FitScale()
if n then
return _*ag(1,e.DPIScale)end
local cY=a_()
local cZ=r.Size
return ag(P or a.Scale(),ae(.4,ag(cY.X*f.ViewportFill/cZ.X.Offset,cY.Y*f.ViewportFill/cZ.Y.Offset)))end
function k:_rescale()
P=nil
l.Arrange()
cX()
if l.Customizing then
return l.Customizing.Place(true)end
local cY=l:FitScale()
local cZ=if n then l.RestAt else l.KeepInReach(l.CustomizeHome or r.Position,cY)
ac(s,aa.Now,{Scale=cY})
ac(r,aa.Now,{Position=cZ})
s.Scale,r.Position=cY,cZ end
ay.Start()
aV.Tabs(l)
aV.Pill(l)
if cS then
aV.Search(l,cS)end
aV.Dialog(l)
l.Pods={}
l.OpenAttachments=function()end
l.PinControl=function()end
aV.Customize(l)
l.OpenCursors=function()end
bN,bO=nil,nil
bP(q)
if not i.Center and not n then
cX()
r.Position=i.Position+b(r.Size.X.Offset*l:FitScale()/2,r.Size.Y.Offset*l:FitScale()/2)end
k:_rescale()
local cY=a.Scale()
local function cZ()
bN,bO=nil,nil
k:_rescale()
l.OnViewportChanged()
if cY~=a.Scale()then
cY=a.Scale()
e:_rescaleRest()end end
local c_=bX.CurrentCamera
if c_ then
e:GiveSignal(c_:GetPropertyChangedSignal"ViewportSize":Connect(cZ))end
e:GiveSignal(q:GetPropertyChangedSignal"AbsoluteSize":Connect(cZ))
if n then
e:GiveSignal(bx:GetPropertyChangedSignal"TopbarInset":Connect(cZ))end
e:GiveSignal(aN.InputBegan:Connect(function(c0)
if not e.PlayerActed and r.Visible and aP(c0)then
local c1,c2,c3=c0.Position,r.AbsolutePosition,r.AbsoluteSize
e.PlayerActed=c1.X>=c2.X and c1.Y>=c2.Y and c1.X<=c2.X+c3.X and c1.Y<=c2.Y+c3.Y end
if e.Window~=k or aN:GetFocusedTextBox()then
return end
if c0.KeyCode==Enum.KeyCode.F and l.OpenSearch and not l.Listening and aN:IsKeyDown(Enum.KeyCode.LeftControl)then
l:OpenSearch()end
local c1=cJ(e.ToggleKeybind)
if c1 and c0.KeyCode==c1 and not l.Listening then
e:Toggle()end end))
local c0
function k:SetCornerRadius(c1)
e.CornerRadius=c1
u.Corner.CornerRadius=aC(0,c1)
u.Specular.Size=d(1,-c1*4,0,1)
u.Edge.SliceScale=ae(c1,1)/f.SliceBaseRadius
v.CornerRadius=aC(0,c1)
if c0 then
c0.UICorner.CornerRadius=v.CornerRadius end
if l.Customizing then
l.Customizing.Corner(c1)end end
function k:SetFooter(c1)
J.Text=c1
K()end
local function c1()
C.Text=l.Slim and(A and""or a.Initial(z))or z end
function k:SetTitle(c2)
z=c2
c1()
l.RetitlePill(c2)end
k.ChangeTitle=k.SetTitle
function k:Toggle(c2)
e:Toggle(c2)end
local c2=f.SidebarWidth
function k:GetSidebarWidth()
return f.SidebarWidth end
function k:IsSidebarCompacted()
return l.Slim==true end
function k:SetCompact(c3)
k:SetSidebarWidth(c3 and 0 or c2)end
function k:SetSidebarWidth(c3)
if n then
return end
local c4=c3<104
if c4 then
c3=56 else
c3=ah(af(c3,148,ae(148,r.Size.X.Offset-392)))
c2=c3 end
f.SidebarWidth=c3
x.Size=b(c3-f.SidebarInset*2,f.BrandHeight-14)
G.Size,H.Position=d(0,c3-8,1,-16),b(c3,0)
K()
l.Slim,l.Flat=c4,c4
c1()
C.Position=d(0,c4 and 8 or B,.5,y and not c4 and-9 or 0)
if A then
A.Position=d(0,c4 and 14 or 12,.5,0)end
if D then
D.Visible=not c4 end
l.SlimTabs()end
function k:SetBackgroundImage(c3)
if not c0 then
c0=c("ImageLabel",{Name="Picture",BackgroundTransparency=1,Size=ai(1,1),ScaleType=Enum.ScaleType.Crop,ImageTransparency=.7,ZIndex=1},t)
an(c0,e.CornerRadius)end
c0.Image=b0(c3)or""end
if(i.BackgroundImage or"")~=""then
k:SetBackgroundImage(i.BackgroundImage)end
function k:SetAnimations()end
function k:SetSnapping()end
function k:SetAlwaysOnTop(c3)
k.AlwaysOnTop=c3
q.DisplayOrder=c3 and 1000 or 100 end
k._W=l
k.Holder=r
k.Main,k.MainFrame=t,r
function k:ShowSetup(c3)
if c3 then
c3()else
e:Toggle(true)end end
if i.Compact or i.SidebarCompacted then
k:SetCompact(true)end
if i.Font then
e[al(i.Font)=="string"and"SetFontFamily"or"SetFont"](e,i.Font)end
if i.AutoShow then
e:Toggle(true)end
return k end
function aV.Tabs(i)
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
aH(t,u)
u.Rank=v
local w=#t+1
for x=#t,1,-1 do
if t[x].Rank>v then
w=x end end
aj(t,w,u)end
local function t()
return 1-(1-cg())*.6 end
local u=c("Frame",{Name="Indicator",BackgroundTransparency=1,Size=d(1,0,0,f.TabHeight),Visible=false,ZIndex=6},k)
local v=be(u,f.TabRadius,6,true)
bG(v,7,28,28).Position=d(0,f.RailX,.5,0)
local w=a.Grain(v,7,78,30,424,aT(0,1,.3,.9,1,.3),{ImageColor3="Accent",ImageTransparency=function()
return a.Faint(.25)end})
if w then
w.AnchorPoint=ad(1,.5)
w.Position=d(1,i.Phone and-6 or-30,.5,0)end
local x=bH(u,v,bZ.TabLens)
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
local D=c("Frame",{Name="DropSlot",BackgroundTransparency=1,Size=d(1,0,0,f.TabHeight),ZIndex=5},k)
z=g(c("Frame",{AnchorPoint=ad(.5,.5),Position=ai(.5,.5),Size=ai(1,1),BackgroundTransparency=1,ZIndex=5},D),{BackgroundColor3="LensTint"})
an(z,f.TabRadius)
A=g(c("UIStroke",{Transparency=1},z),{Color="Rim"})
B=bH(D,z,bZ.Slot)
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
self.at,self.speed=am.Solve(self.at,self.speed,self.to,aw.Move,1,I)
self.drawer,self.pace=am.Solve(self.drawer,self.pace,self.drawerTo,aw.Move,1,I)
if ak(self.at-self.to)+ak(self.drawer-self.drawerTo)>.3 or ak(self.speed)+ak(self.pace)>6 then
return true end
self.at,self.speed,self.drawer,self.pace=self.to,0,self.drawerTo,0
return false end
local I=aL()
function H:Render()
if p and p.tab==G then
return end
local J=ah(self.at+.5)
if i.Shape=="up"then
return I(G.Entry,"Position",b(J,0))end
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
I=aL()end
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
k.CanvasSize=b(N*I+o*2,0)
G=N*I
local O=table.find(L or j.Tabs,j.ActiveTab)
if not O then
if H then
H.Visible=false end
return end
if not H then
H=bG(k,5,44,27)end
H.Visible=true
local P={Position=b(ah((O-.5)*I),19)}
if K then
ac(H,aa.Move,P)else
H.Position=P.Position end
if p then
return end
local Q={CanvasPosition=ad(af((O-.5)*I-M/2,0,ae(0,N*I-M))*n.Scale,0)}
if K then
ac(k,aa.Move,Q)else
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
k.CanvasSize=b(0,O+o*2)end
if L then
x:Wake(.7)else
x:Snap()end end
local function L(M,N)
local O=M==j.ActiveTab
local function P(Q,R,S)
if not N or Q[R]~=S then
ac(Q,aa.Hover,{[R]=S})end end
P(M.Label,"TextColor3",O and h.TextPrimary or h.TextSecondary)
M.Label.FontFace=O and aB.Bold or aB.Medium
P(M.Mark,M.MarkColor,O and aO()or h.Glyph)
if M.MarkTile then
P(M.MarkTile,"BackgroundTransparency",O and 1 or.9)end
for Q,R in ab(M.ChevronParts)do
P(R,M.ChevronColor,O and h.TextSecondary or h.TextMuted)end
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
R.Position=b(f.LabelX+8,0)
av(.06+P*.035,function()
if N.EffectToken~=O then
return end
ac(R,aa.Enter,{TextTransparency=0,Position=b(f.LabelX,0)})end)end
N.BeadBody.BackgroundTransparency=1
av(.14,function()
if N.EffectToken~=O then
return end
ac(N.BeadBody,aa.Enter,{BackgroundTransparency=t()})end)end
local function N(O)
O.Open=false
O.EffectToken+=1
O.Fold(false)
if not O.Bead then
return end
ac(O.BeadBody,aa.Exit,{BackgroundTransparency=1})
for P,Q in ab(O.Sections)do
ac(Q.Label,aa.Exit,{TextTransparency=1,Position=b(f.LabelX,0)})end end
local O={Whole=true,at=0,speed=0,lag=0,lagSpeed=0,strip={},put=aL()}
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
W=S*(T and O.full or ag(U,Y and Y.Tall or U))end
for Y,Z in ab(V)do
Z.At-=W end
if Q then
aj(V,{Tab=Q,At=-W})end
O.new,O.way,O.at=R,S,O.at+W
O.lag,O.lagSpeed=X and 0 or 1,0
if#V<2 then
O.put=aL()end
O:Render()
am.Wake(O)end
function O:Step(Q)
self.at,self.speed=am.Solve(self.at,self.speed,0,aw.Move,1,Q)
self.lag,self.lagSpeed=am.Solve(self.lag,self.lagSpeed,0,aw.Glide,1,Q)
if ak(self.at)>.4 or self.lag>.01 or ak(self.speed)>8 then
return true end
self.at,self.speed,self.lag,self.lagSpeed=0,0,0,0
return false end
function O:Place(Q,R,S,T)
local U=self.put
U(Q.Page,"Position",self.flat and b(R,0)or b(0,R))
if self.flat or i.Phone or not Q.Left or not S then
return end
U(Q.Left,"Position",b(0,S))
U(Q.Right,"Position",d(.5,f.ColumnGap/2,0,T))end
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
ac(U.Label,aa.Hover,{TextColor3=h.TextMuted})end
R.Bead:SetTarget(E(S.Index))
if T then
S.Label.TextColor3=h.TextPrimary
R.Bead:Snap()else
ac(S.Label,aa.Hover,{TextColor3=h.TextPrimary})end end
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
ac(z,U and aa.Enter or aa.Exit,{BackgroundTransparency=U and.94 or 1})
ac(A,U and aa.Enter or aa.Exit,{Transparency=U and.55 or 1})end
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
self.x,self.vx=am.Solve(self.x,self.vx,_.X,aw.Move,1,W)
self.y,self.vy=am.Solve(self.y,self.vy,_.Y,aw.Move,1,W)
if ak(_.X-self.x)+ak(_.Y-self.y)>.4 or ak(self.vx)+ak(self.vy)>8 then
return true end
X.releasing()
return false end
self.x,self.y=X.start.X+X.dx,X.start.Y+X.dy
local _=k.Position
local cN=Z and i.Holder.Size.X.Offset+k.Size.X.Offset or i.Holder.Size.Y.Offset+k.Size.Y.Offset
cN-=o*2
local cO=(Z and self.x-_.X.Offset or self.y-_.Y.Offset)-o
local cP,cQ=Z and I or f.TabHeight,ae(0,(G or 0)-cN)
local cR=if cO<16 then cO-16 elseif cO+cP>cN-16 then cO+cP-cN+16 else 0
local cS=R()
local cT=af(cS+af(cR*12,-520,520)*W,0,cQ)
local cU=cR~=0 and ak(cT-cS)>.01
if cU then
k.CanvasPosition=(Z and ad(cT,0)or ad(0,cT))*n.Scale end
local cV=Z and ak(X.dy)>90 or not Z and self.x-_.X.Offset>144
local cW=table.clone(X.first)
aH(cW,Y)
local cX=cV and X.slot0 or U(cO+cT,cW)
if cX~=X.slot then
X.slot=cX
aj(cW,cX,Y)
X.order=cW
K(true,cW)
at"Tick"end
return cU end
function V:Render()
if not p then
return end
p.tab.Entry.Position=b(ah(self.x+p.width/2+.5),ah(self.y+.5))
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
for _,cN in ab(X.Sections)do
cN.Label.TextTransparency=1 end end
local _=S(Y and X.Entry.Position.X.Offset or X.Entry.Position.Y.Offset)
local cN=Y and I or k.Size.X.Offset-o*2
p={tab=X,width=cN,wasOpen=Z,start=_,dx=0,dy=0,first=table.clone(j.Tabs),order=j.Tabs,began=os.clock()}
p.slot0=table.find(j.Tabs,X)
p.slot=p.slot0
V.x,V.y,V.vx,V.vy=_.X,_.Y,0,0
X.Entry.Parent,X.Entry.AnchorPoint=m,ad(.5,0)
X.Entry.Size=b(cN,Y and k.Size.Y.Offset-o*2 or f.TabHeight)
X.Drawer.Size=d(1,0,0,0)
X.Entry.Position=b(_.X+cN/2,_.Y)
X.EntryScale=X.EntryScale or c("UIScale",{Scale=1},X.Entry)
X.LiftShadow=X.LiftShadow or bC(X.Entry,14,1,8)
ac(X.EntryScale,aa.Enter,{Scale=f.LiftScale})
ac(X.LiftShadow,aa.Enter,{ImageTransparency=.35})
X.LiftRim=X.LiftRim or g(c("UIStroke",{ApplyStrokeMode=a6.Border,Transparency=1},X.Button),{Color="Rim"})
ac(X.LiftRim,aa.Enter,{Transparency=.35})
ac(X.Label,aa.Hover,{TextColor3=h.TextPrimary})
ac(X.Mark,aa.Hover,{[X.MarkColor]=h.Accent})
X.Button.BackgroundColor3=bk(.3)
ac(X.Button,aa.Press,{BackgroundTransparency=.04})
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
local cN=p
if not cN then
return end
local cO=cN.tab
if _ then
cN.order=cN.first
K(true,cN.order)end
local function cP()
if p~=cN then
return end
p=nil
local cQ=false
for cR,cS in ab(cN.order)do
cQ=cQ or j.Tabs[cR]~=cS end
j.Tabs=cN.order
local cR=0
for cS,cT in ab(q)do
if cT.Visible then
cR+=1
q[cS]=cN.order[cR]end end
cO.Entry.Parent,cO.Entry.AnchorPoint=k,i.Shape=="up"and Vector2.zero or ad(.5,0)
cO.Mover:Fresh()
cO.Mover:Go(cO.SlotY,0)
cO.Mover:Render()
ac(cO.EntryScale,aa.Move,{Scale=1})
ac(cO.LiftShadow,aa.Move,{ImageTransparency=1})
ac(cO.Button,aa.Move,{BackgroundTransparency=1})
av(aa.Move.Time,function()
if not(p and p.tab==cO)then
cO.Button.BackgroundColor3=h.LensTint end end)
ac(cO.LiftRim,aa.Move,{Transparency=1})
T(false)
k.ScrollingEnabled=true
if cN.wasOpen and j.ActiveTab==cO and#cO.Sections>0 then
M(cO)end
K(not Y)
for cS,cT in ab(j.Tabs)do
L(cT)end
if not cQ then
return end
local cS=j:GetTabOrder()
if j.OnTabOrderChanged then
return task.spawn(j.OnTabOrderChanged,cS)end
aF.TabOrder[i.Info.Title]=cS
bI("TabOrder",i.Info.Title)end
if Y then
return cP()end
if cN.releasing then
return end
cN.releasing=cP
Z=Z/n.Scale
V.vx,V.vy=af(Z.X,-900,900),af(Z.Y,-900,900)
at"Drop"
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
local function _(cN,cO,cP,cQ)
if al(cN)=="table"then
return cN end
return{Name=cN,Icon=cO,Description=cP,Order=cQ}end
local function cN(cO)
cO.Own.Scope.hidden=true
if cO.ActiveSubTab then
cO.ActiveSubTab.Own.Scope.hidden=true end end
local function cO()
task.defer(function()
local cP=j.Tabs[1]
if cP and not j.ActiveTab and not e.Unloaded then
cP:Show()end end)end
local function cP()
j.Tabs=r()
i.RefillPill()
y()
K(true)end
local function cQ(cR,cS)
local cT,cU,cV=cR.Own,nil,nil
cT:Mount(function()
local cW=c("Frame",{Name="Columns",BackgroundTransparency=1,Size=d(1,0,0,0),AutomaticSize=aA.Y,LayoutOrder=2},not cR.ParentTab and cR.Frame or nil)
local function cX(cY)
local cZ=c("Frame",{Name=cY,BackgroundTransparency=1,AutomaticSize=aA.Y},cW)
c("UIListLayout",{Padding=aC(0,f.ColumnGap),SortOrder=Enum.SortOrder.LayoutOrder},cZ)
return cZ end
cU,cV=cX"Left",cX"Right"
cR.Columns,cR.Left,cR.Right,cR.Sides=cW,cU,cV,{cU,cV}
i.ArrangeColumns(cR)end)
cR.Groupboxes={}
local function cW(cX)
local cY=cX==2 or al(cX)=="string"and cX:lower()=="right"
return function()
return cY and cV or cU end end
local function cX(cY,cZ,c_,c0,c1,c2)
return{Side=cY,Name=cZ,IconName=c_,Visible=c0,Collapsed=c1,DisableCollapsing=c2}end
function cR:AddGroupbox(cY)
local cZ=cD(i,cT,cW(cY.Side),cR:NextOrder(),cY,cR.Groupboxes)
cS(cZ.Name,cZ)
return cZ end
function cR:AddLeftGroupbox(...)
return cR:AddGroupbox(cX(1,...))end
function cR:AddRightGroupbox(...)
return cR:AddGroupbox(cX(2,...))end
function cR:AddTabbox(cY)
cY=cY or{}
local cZ=b6(i,cT,cW(cY.Side),cR:NextOrder(),cY)
local c_=cS(cY.Name or"Tabbox",cZ)
if cY.Name then
return cZ end
local c0,c1=cZ.AddTab,cZ.Relist
local function c2()
local c3={}
for c4,c5 in ab(cZ.Tabs)do
if c5.Visible then
aj(c3,c5.Name)end end
c_.Title=table.concat(c3," / ")
if c_.Label then
c_.Label.Text=c_.Title end end
function cZ.Relist()
c2()
c1()end
function cZ:AddTab(...)
local c3,c4=c0(cZ,...)
c2()
return c3,c4 end
return cZ end
function cR:AddLeftTabbox(cY)
return cR:AddTabbox{Side=1,Name=cY}end
function cR:AddRightTabbox(cY)
return cR:AddTabbox{Side=2,Name=cY}end
local cY,cZ
local function c_(c0)
local function c1()
return if cY.IsNormal then br()else h.Warning end
if not cZ then
if c0.Visible==false then
return end
local c2=c("Frame",{Name="WarningBox",Size=d(1,0,0,0),AutomaticSize=aA.Y,LayoutOrder=1,Visible=false},cR.Frame)
g(bF(c2,f.CardRadius),{Color=c1,Transparency=function()
return.6 end})
local c3=c("Frame",{BackgroundTransparency=1,Size=d(1,0,0,0),AutomaticSize=aA.Y},c2)
aR(c3,52,11,14,12)
a1(c3,2)
local c4=g(c("Frame",{Name="Tile",BackgroundTransparency=.8,Position=b(12,12),Size=b(28,28),ZIndex=3},c2),{BackgroundColor3=c1})
an(c4,8)
cZ={Box=c2,Tile=c4}
cZ.Title=g(as(c3,{TextSize=14,Size=d(1,0,0,18),LayoutOrder=1}),{TextColor3="TextPrimary"})
cZ.Text=g(as(c3,{FontFace=ax,TextSize=13,RichText=true,TextWrapped=true,TextTruncate=aJ.None,TextYAlignment=Enum.TextYAlignment.Top,Size=d(1,0,0,0),AutomaticSize=aA.Y,LayoutOrder=2}),{TextColor3="TextSecondary"})end
local c2=if c0.IsNormal then"info"else"triangle-alert"
if cZ.Name~=c2 then
cZ.Name=c2
if cZ.Sign then
cZ.Sign:Destroy()end
cZ.Sign=aG(cZ.Tile,c2,nil,17,4)
if cZ.Sign then
cZ.Sign.Position=ai(.5,.5)
g(cZ.Sign,{ImageColor3=c1})else
cZ.Sign=g(as(cZ.Tile,{Text=c0.IsNormal and"i"or"!",TextSize=15,TextXAlignment=ap.Center,Size=ai(1,1),ZIndex=4}),{TextColor3=c1})end
cZ.Tile.BackgroundColor3=c1()
cZ.Box:FindFirstChildOfClass"UIStroke".Color=c1()end
cZ.Box.Visible=c0.Visible~=false
cZ.Title.Text=c0.Title or"Notice"
cZ.Text.Text=c0.Text or""end
function cR:UpdateWarningBox(c0)
local c1=cY~=nil
cY=aZ(cY or{},c0)
cY.Visible=(c0 or{}).Visible
if cT.Built then
c_(cY)elseif not c1 then
cT:Mount(function()
c_(cY)end)end end
function cR:SelectSection(c0)
for c1,c2 in ab(cR.Sections)do
if c2.Name==c0 then
cT:Build()
return cR:_select(c2)end end end end
local function cR(cS,...)
local cT=_(...)
local cU,cV,cW=aq(cT.Name or"Tab"),cT.Icon,cT.Description
i.EndTabDrag()
local cX=bK(i)
cX.Name=cU
local cY=bg(i,cX)
cX.Owner,cY.Own=cY,cX
cY.Name,cY.Description=cU,cW
cY.Sections,cY.Open,cY.EffectToken,cY.SlotY={},false,0,0
local cZ=not cS and cT.SubTabs==true
local function c_()
return j.ActiveTab==cY end
local c0=c("Frame",{Name="Tab_"..cU,AnchorPoint=ad(.5,0),BackgroundTransparency=1,Size=d(1,0,0,f.TabHeight),ZIndex=10},k)
local c1=g(c("TextButton",{Name="Button",BackgroundTransparency=1,Size=d(1,0,0,f.TabHeight),ZIndex=10},c0),{BackgroundColor3="LensTint"})
an(c1,f.TabRadius)
local function c2()
return c_()and aO()or h.Glyph end
cY.IconImage=aG(c1,cV,cU,f.IconSize+2,11)
if cY.IconImage then
cY.IconImage.Position=d(0,f.RailX,.5,0)
g(cY.IconImage,{ImageColor3=c2})
cY.Mark,cY.MarkColor=cY.IconImage,"ImageColor3"else
cY.MarkTile=g(c("Frame",{Name="Icon",AnchorPoint=ad(.5,.5),Position=d(0,f.RailX,.5,0),Size=b(22,22),ZIndex=11},c1),{BackgroundColor3="LensTint",BackgroundTransparency=function()
return c_()and 1 or.9 end})
an(cY.MarkTile,7)
cY.Mark,cY.MarkColor=g(as(cY.MarkTile,{Text=a.Initial(cU),TextSize=12,TextXAlignment=ap.Center,TextTruncate=aJ.None,Size=ai(1,1),ZIndex=12},true),{TextColor3=c2}),"TextColor3"end
cY.Label=g(as(c1,{Name="Label",Text=cU,TextSize=14,Position=b(f.LabelX,0),Size=d(1,-(f.LabelX+28),1,0),ZIndex=11}),{TextColor3=function()
return c_()and h.TextPrimary or h.TextSecondary end,FontFace=function()
return c_()and aB.Bold or aB.Medium end})
cY.Fold,cY.Chevron,cY.ChevronParts,cY.ChevronColor=b5(c1,11,function()
return c_()and h.TextSecondary or h.TextMuted end)
cY.Chevron.Visible=false
local c3=c("Frame",{Name="Drawer",BackgroundTransparency=1,ClipsDescendants=true,Position=b(0,f.TabHeight),Size=d(1,0,0,0),ZIndex=10},c0)
cY.Entry,cY.Button,cY.Drawer=c0,c1,c3
local c4,c5
local c6,c7=0,nil
function cY:_info(c8,c9)
cX:Build()
if not c8 then
local da=cY.ActiveSubTab
c8,c9=cY.Name,da and da.Description or cY.Description end
local da=cY.PageTitle
local db=c9 and c9~=""
da.Text=c8
if i.Phone then
return i.PlaceTitle(cY)end
da.Position=b(f.PagePadding+4,db and 9 or 0)
da.Size=d(1,-(f.PagePadding+f.HeaderReserve),0,db and 24 or f.PageHeaderHeight)
if db and not c7 then
c7=g(as(da.Parent,{FontFace=ax,TextSize=12,Position=b(f.PagePadding+4,33),Size=d(1,-(f.PagePadding+f.HeaderReserve),0,16),ZIndex=6}),{TextColor3="TextMuted"})end
if c7 then
c7.Text=db and c9 or""end end
cX:Mount(function()
c4=c("Frame",{Name="Page_"..cU,BackgroundTransparency=1,Size=ai(1,1),Visible=j.ActiveTab==cY,ZIndex=5})
local c8=c("Frame",{Name="Header",BackgroundTransparency=1,Active=true,Size=d(1,0,0,f.PageHeaderHeight),ZIndex=5},c4)
i:BindDrag(c8)
cY.PageTitle=g(as(c8,{Name="Title",TextSize=20,ZIndex=6}),{TextColor3="TextPrimary"})
cY:_info()
cY.Page=c4
if cS=="Custom"then
cY.Container=c("Frame",{BackgroundTransparency=1,Position=b(0,f.PageHeaderHeight),Size=d(1,0,1,-f.PageHeaderHeight),ZIndex=5},c4)
return end
c5=c("ScrollingFrame",{Name="Scroller",BackgroundTransparency=1,Position=b(0,f.PageHeaderHeight),Size=d(1,-4,1,-f.PageHeaderHeight),CanvasSize=d(),AutomaticCanvasSize=aA.Y,ScrollBarThickness=3,ScrollBarImageTransparency=.6,ScrollingDirection=aY.Y,ZIndex=5},c4)
g(c5,{ScrollBarImageColor3="Glyph"})
aR(c5,f.PagePadding,2,f.PagePadding-4,14)
c("UIListLayout",{Padding=aC(0,f.ColumnGap),SortOrder=Enum.SortOrder.LayoutOrder},c5)
cY.Scroller,cY.Frame,cY.Container=c5,c5,c4
if cS then
local c9=az.NewCard(c5,"KeyCard",2)
cY.Frame,cY.Container=c9,c9 end
if cS or cZ then
return end
local c9=g(c("Frame",{Name="Foot",AnchorPoint=ad(0,1),Position=ai(0,1),Size=d(1,-10,0,22),ZIndex=9},c4),a.Foot)
c("UIGradient",{Rotation=90,Transparency=aT(0,1,.5,.5,1,.05)},c9)
c5:GetPropertyChangedSignal"CanvasPosition":Connect(function()
if os.clock()<c6 or#cY.Sections==0 then
return end
local da,db=c5.AbsolutePosition.Y,n.Scale
local dc=cY.Sections[1]
local dd=dc.Box.Card.AbsolutePosition.Y
for de,df in ab(cY.Sections)do
local dg=if df==cY.Sections[1]then dd else df.Box.Card.AbsolutePosition.Y
if(dg-da)/db<=48 and dg>=dd then
dc,dd=df,dg end end
Q(cY,dc,false)end)end)
cX.Attach=function()
c4.Parent=l end
local function c8(c9)
ac(c5,aa.Move,{CanvasPosition=ad(0,af(c5.CanvasPosition.Y+c9,0,ae(0,c5.AbsoluteCanvasSize.Y-c5.AbsoluteSize.Y)))})end
local function c9(da)
c6=os.clock()+aa.Move.Time+.05
c8(da.Box.Card.AbsolutePosition.Y-c5.AbsolutePosition.Y-2*n.Scale)end
function cY:_reveal(da,db)
if not da or not c5 then
return end
local dc,dd=da.AbsolutePosition.Y-c5.AbsolutePosition.Y,c5.AbsoluteSize.Y
if dc<0 or dc+da.AbsoluteSize.Y>dd then
c8(dc-dd*.3)end
if not db then
return end
local de=c("Frame",{Name="Mark",BackgroundTransparency=1,Position=b(-6,-3),Size=d(1,12,1,6),ZIndex=9},da)
an(de,8)
local df=g(c("UIStroke",{Thickness=1.5,Transparency=1},de),{Color="Accent"})
ac(df,aa.Enter,{Transparency=.1})
av(1.2,function()
ac(df,aa.Move,{Transparency=1})end)
av(1.2+aa.Move.Time,function()
de:Destroy()end)end
function cY:Show()
if p or cY.Destroyed then
return end
i.Beside(true)
i:HideTooltip()
if j.ActiveTab==cY then
if#cY.Sections>0 and not i.Flat then
if cY.Open then
N(cY)else
M(cY)end
K(true)end
return end
local da=j.ActiveTab
aM.Release()
if da and rawget(da,"Scroller")then
da.Tall=f.PageHeaderHeight+da.Scroller.AbsoluteCanvasSize.Y/n.Scale+10 end
cX:Open()
if cY.ActiveSubTab then
cY.ActiveSubTab.Own:Open()end
j.ActiveTab=cY
at"Tab"
for db,dc in ab(j.Tabs)do
if dc~=cY and dc.Open then
N(dc)end end
if da then
cN(da)end
y()
P(da and da.Host.Built and da or nil,cY,da and table.find(q,cY)<table.find(q,da)and-1 or 1)
c4.Visible=true
if#cY.Sections>0 and not i.Flat then
M(cY)end
K(true)
if da then
L(da)end
L(cY)end
function cY:Hide()
if not c_()then
return end
i.Beside(true)
cN(cY)
j.ActiveTab=nil
if c4 then
c4.Visible=false end
aM.Release()
if cY.Open then
N(cY)end
cP()
L(cY)
cO()end
function cY:Update()
local da=not cY.Off
if da==cY.Visible and da then
return end
i.EndTabDrag()
cY.Visible,c0.Visible=da,da
if not da then
cY:Hide()
O:Finish()end
if cY.Destroyed then
aH(q,cY)
if e.Tabs[cU]==cY then
e.Tabs[cU]=nil end end
cP()
cO()end
function cY:SetOrder(da)
i.EndTabDrag()
s(q,cY,da)
cP()end
cY:SetTooltip(cT.Tooltip)
c1.MouseEnter:Connect(function()
if j.ActiveTab~=cY and not p then
ac(c1,aa.Hover,{BackgroundTransparency=.94})
ac(cY.Label,aa.Hover,{TextColor3=h.TextPrimary})end end)
c1.MouseLeave:Connect(function()
if p and p.tab==cY then
return end
ac(c1,aa.Leave,{BackgroundTransparency=1})
if j.ActiveTab~=cY then
ac(cY.Label,aa.Leave,{TextColor3=h.TextSecondary})end
x:SetPressed(false)end)
c1.MouseButton1Down:Connect(function()
if j.ActiveTab==cY and not p then
x:SetPressed(true)end
cX:Build()end)
c1.MouseButton1Up:Connect(function()
x:SetPressed(false)end)
c1.MouseButton1Click:Connect(function()
if cY.SuppressClick then
cY.SuppressClick=false
return end
cY:Show()end)
c1.InputBegan:Connect(function(da)
if not aP(da)or p then
return end
cY.SuppressClick=false
local db,dc=da.UserInputType==aI.Touch,da.Position
local dd,de,df=false,false,nil
local function dg()
if p or de or e.Unloaded or#j.Tabs<2 or not cY.Visible then
return end
dd,cY.SuppressClick=true,true
W(cY)end
if db then
df=av(f.DragHold,dg)end
aW(da,function(dh)
local di=dh-dc
if not dd and not de and di.Magnitude>=f.DragSlop then
if db then
de=true else
dg()end end
if not dd or not p or p.releasing then
return end
p.dx,p.dy=di.X/n.Scale,di.Y/n.Scale
am.Wake(V)end,function(dh,di)
if df then
pcall(task.cancel,df)end
if not dd or not p then
return end
local dj=p.slot==p.slot0 and os.clock()-p.began<.25
X(dj,dh,di)
if dj and not di then
cY:Show()end end)end)
local function da(db)
local dc=c("TextButton",{Name="Sub_"..db.Name,BackgroundTransparency=1,Position=b(0,f.DrawerPadTop+(db.Index-1)*f.SubHeight),Size=d(1,0,0,f.SubHeight),ZIndex=11},c3)
db.Label=g(as(dc,{Name="Label",Text=db.Title,FontFace=ax,TextSize=13,TextTransparency=cY.Open and 0 or 1,Position=b(f.LabelX,0),Size=d(1,-(f.LabelX+8),1,0),ZIndex=12}),{TextColor3=function()
return cY.ActiveSection==db and h.TextPrimary or h.TextMuted end})
dc.MouseEnter:Connect(function()
if cY.ActiveSection~=db then
ac(db.Label,aa.Hover,{TextColor3=h.TextSecondary})end end)
dc.MouseLeave:Connect(function()
if cY.ActiveSection~=db then
ac(db.Label,aa.Leave,{TextColor3=h.TextMuted})end end)
dc.MouseButton1Click:Connect(function()
Q(cY,db,false)
c9(db)end)end
local function db()
local dc=c("Frame",{Name="Bead",BackgroundTransparency=1,Position=b(f.LabelX-12,0),Size=d(1,12-f.LabelX,0,f.BeadHeight),ZIndex=11},c3)
local dd=be(dc,8,11)
g(dd,{BackgroundTransparency=function()
return cY.Open and t()or 1 end})
return dc,dd end
function cY.BuildDrawer()
if cY.Bead then
return end
local dc,dd=db()
cY.BeadBody=dd
cY.Bead=bH(dc,cY.BeadBody,bZ.Bead)
for de,df in ab(cY.Sections)do
da(df)end
if cY.ActiveSection then
cY.Bead:SetTarget(E(cY.ActiveSection.Index))
cY.Bead:Snap()end end
local dc={}
local function dd()
if cY.Destroyed then
return end
local de={}
for df,dg in ab(dc)do
if dg.Box.Visible then
aj(de,dg)
dg.Index=#de end end
cY.Sections=de
if not table.find(de,cY.ActiveSection)then
cY.ActiveSection=de[1]end
cY.Chevron.Visible=#de>0 and not i.Flat
if cY.Bead then
c3:ClearAllChildren()
cY.Bead=nil
if cY.Open then
cY.BuildDrawer()end end
if i.Shape~="up"then
K(true)end end
local function de(df,dg)
local dh=#cY.Sections+1
local di={Name=df,Title=df,Index=dh,Box=dg}
aj(dc,di)
cY:Hold(dg)
function dg.Relist()
if dg.Destroyed then
aH(dc,di)end
dd()end
if not dg.Visible then
return di end
aj(cY.Sections,di)
if dh==1 then
cY.Chevron.Visible=not i.Flat end
if not cY.ActiveSection then
cY.ActiveSection=di end
if cY.Bead then
da(di)end
if j.ActiveTab==cY and not cY.Open and not i.Flat then
cY.Open=true
cY.BuildDrawer()
cY.Fold(true)
cY.BeadBody.BackgroundTransparency=t()
for dj,dk in ab(cY.Sections)do
dk.Label.TextTransparency=0 end end
if i.Shape~="up"then
K(false)end
return di end
function cY:_select(df)
Q(cY,df,false)
c9(df)end
if cS=="Key"then
function cY:AddKeyBox(df)
local dg={}
local dh=cY:AddInput(dg,{Placeholder="Key"})
e.Options[dg]=nil
cY:AddButton("Execute",function()
df(dh.Value)end)end elseif cZ then
local df=b6(i,cX,function()
return c5 end,2,{},true)
cX:Mount(function()
df.Track.Position,df.Track.Size=b(f.PagePadding,f.PageHeaderHeight+2),d(1,-f.PagePadding*2,0,30)
df.Track.Parent=c4
c5.Position,c5.Size=b(0,f.PageHeaderHeight+44),d(1,-4,1,-f.PageHeaderHeight-44)end)
cY:Hold(df)
cY.SubTabs=df.Tabs
function df.Opened(dg,dh)
if dh then
dh.Own.Scope.hidden=true end
cY.ActiveSubTab=dg
if cY.Destroyed then
return end
if dg and not cX.Scope.hidden then
dg.Own:Open()end
if not cX.Built then
return end
c5.CanvasPosition=Vector2.zero
cY:_info()end
function cY:AddSubTab(...)
local dg,dh=_(...),bK(i)
local di=df:AddTab(dg.Name or"Tab",dg.Icon)
dh.Name,dh.Owner=cU.."/"..di.Name,cY
di.Own,di.ParentTab,di.Sections,di.Description=dh,cY,{},dg.Description
function dh.Attach()
di.Columns.Parent,di.Scroller=di.Frame,c5
di.Frame.UIListLayout.Padding=aC(0,f.ColumnGap)end
cQ(di,function(dj,dk)
local dl={Name=dj,Title=dj,Box=dk}
dk.Within=di
di:Hold(dk)
aj(di.Sections,dl)
function dk.Relist()
if dk.Destroyed then
aH(di.Sections,dl)end end
return dl end)
function di:_select(dj)
di:Show()
c9(dj)end
local dj=di.Show
function di:Show()
dj()
if not c_()then
cY:Show()end end
function di:SetOrder(dk)
s(df.Tabs,di,dk)
df.Arrange()end
di:SetOrder(tonumber(dg.Order)or#df.Tabs)
di:SetTooltip(dg.Tooltip)
if df.ActiveTab==di then
cY.ActiveSubTab,dh.Scope.hidden=di,cX.Scope.hidden
if not dh.Scope.hidden then
dh:Schedule()end
if dg.Description and cX.Built then
cY:_info()end end
return di end elseif not cS then
cQ(cY,de)end
cY.Mover=F(cY)
X(true)
s(q,cY,tonumber(cT.Order)or#q+1)
j.Tabs=r()
e.Tabs[cU]=cY
Z()
if not j.ActiveTab then
j.ActiveTab=cY
cX.Scope.hidden=false
cX:Schedule()
y()end
if i.Shape=="up"then
i.DressTab(cY)end
if i.Slim then
i.SlimTabs()end
K(false)
L(cY,true)
return cY end
function j:AddTab(...)
return cR(nil,...)end
function j:AddKeyTab(...)
return cR("Key",...)end
function j:AddCustomTab(...)
local cS=cR("Custom",...)
return cS.Container,cS end
function j:ShowTabInfo(cS,cT)
if j.ActiveTab then
j.ActiveTab:_info(aq(cS),cT)end end
function j:HideTabInfo()
if j.ActiveTab then
j.ActiveTab:_info()end end
function i.SlimTabs()
i.EndTabDrag()
if w then
w.Visible=not i.Slim end
for cS,cT in ab(q)do
if cT.Open==i.Slim then
if cT.Open then
N(cT)elseif cT==j.ActiveTab and#cT.Sections>0 then
M(cT)end end
cT.Label.Visible=not i.Slim
cT.Chevron.Visible=not i.Flat and#cT.Sections>0
cT:SetTooltip(cT.Tooltip)end
K(false)end
function i.DressTab(cS)
local cT=i.Shape=="up"
local cU,cV=cS.Button:FindFirstChild"Icon",cS.Label
cS.Button.Size=cT and ai(1,1)or d(1,0,0,f.TabHeight)
if cU then
cU.Position=cT and d(.5,0,0,19)or d(0,f.RailX,.5,0)end
bp[cV],cV.TextSize=nil,cT and 11 or 14
if not cT then
ba(cV)end
cV.TextXAlignment=cT and ap.Center or ap.Left
cV.Position=cT and b(1,35)or b(f.LabelX,0)
cV.Size=cT and d(1,-2,0,15)or d(1,-(f.LabelX+20),1,0)
if not cT then
cS.Entry.AnchorPoint=ad(.5,0)end end
function i.ArrangeColumns(cS)
local cT=cS.Columns
if not cT then
return end
local cU,cV=i.Shape=="up",cT:FindFirstChildOfClass"UIListLayout"
if cU and not cV then
c("UIListLayout",{Padding=aC(0,f.ColumnGap),SortOrder=Enum.SortOrder.LayoutOrder},cT)elseif cV and not cU then
cV:Destroy()end
for cW,cX in ab{"Left","Right"}do
local cY=cT[cX]
if cU then
cY.LayoutOrder=cW end
cY.Size=cU and ai(1,0)or d(.5,-f.ColumnGap/2,0,0)
cY.Position=cU and d()or d(cW==1 and 0 or.5,cW==1 and 0 or f.ColumnGap/2,0,0)end end
function i.PlaceTitle(cS)
local cT=f.PagePadding+4+(i.TitleIndent or 0)
cS.PageTitle.Position=b(cT,0)
cS.PageTitle.Size=d(1,-(cT+f.HeaderReserve),0,f.PageHeaderHeight)end
function i.ArrangeTabs()
if p then
i.EndTabDrag()end
local cS=i.Shape=="up"
y()
if H then
H.Visible=cS end
for cT,cU in ab(q)do
i.DressTab(cU)
cU.Mover:Fresh()
if rawget(cU,"Columns")then
i.ArrangeColumns(cU)end
for cV,cW in ab(cU.SubTabs or{})do
if rawget(cW,"Columns")then
i.ArrangeColumns(cW)end end
if rawget(cU,"PageTitle")then
i.PlaceTitle(cU)end end
K(false)end
function j:GetTabOrder()
local cS={}
for cT,cU in ab(q)do
cS[cT]=cU.Name end
return cS end
function j:SetTabOrder(cS)
j.Ordered=true
j:_order(cS)end
function j:_order(cS)
X(true)
local cT={}
for cU,cV in ab(cS)do
for cW,cX in ab(q)do
if cX.Name==cV then
aH(q,cX)
aj(cT,cX)
break end end end
for cU,cV in ab(q)do
aj(cT,cV)end
q=cT
cP()end end
do
local i={Tuck={Length=62,Depth=9,Radius=5,Join=9},Rest={Length=104,Depth=40,Radius=15,Join=13},ListWidth=188,ListHead=44,ListFoot=42,ListRow=34,ListRadius=18,ListJoin=16,FloatHeight=42,Magnet=72,Catch=30,Pull=74,TuckAfter=4}
local j={Tuck={Length=66,Depth=11,Radius=6,Join=10},Rest={Length=110,Depth=44,Radius=16,Join=14},ListWidth=196,ListHead=46,ListFoot=38,ListRow=44,ListRadius=18,ListJoin=16,FloatHeight=46,Magnet=72,Catch=34,Pull=84,TuckAfter=4}
local k,l,m,n=bl,bd,bE,a0
local o={"Top","Right","Bottom","Left"}
local p=as
local q=.35
local r=.15
function aV.Pill(s)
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
local J=bC(I,17,"ShadowTransparency",1)
local K=c("Frame",{Name="Body",BackgroundColor3=ar(1,1,1),Size=ai(1,1),ZIndex=2},I)
local L=aL()
local M=an(K,z.Rest.Radius)
g(c("UIGradient",{Rotation=90},K),{Color=b2})
local N=bB(K,z.Rest.Radius,.8,3)
local O=g(c("UIStroke",{Transparency=bs()},K),{Color="Rim"})
local P={}
for Q=1,2 do
P[Q]=bS(I,3)
P[Q].size=0 end
local Q=c("Frame",{Name="Clip",BackgroundTransparency=1,ClipsDescendants=true,Size=ai(1,1),ZIndex=4},I)
local R=c("Frame",{Name="Inner",BackgroundTransparency=1,Size=ai(1,1)},Q)
local function S(T)
local U=c("Frame",{Name="Signal",BackgroundTransparency=1,AnchorPoint=ad(.5,.5),Size=b(11,11),ZIndex=5},T)
local V={}
for W=0,2 do
for X=0,W do
V[#V+1]={Column=W,Frame=c("Frame",{Position=b(W*4,8-X*4),Size=b(3,3),ZIndex=5},U)}end end
local W
local function X(Y)
for Z,_ in ab(V)do
local cN=_.Column<(W or 0)
local cO,cP=if cN then ay.StrengthColor(W)else h.Glyph,cN and 0 or.65
if Y then
ac(_.Frame,aa.Leave,{BackgroundColor3=cO,BackgroundTransparency=cP})else
_.Frame.BackgroundColor3,_.Frame.BackgroundTransparency=cO,cP end end end
return U,function(Y,Z)
if Y==W and not Z then
return end
local _=W~=nil and not Z
W=Y
X(_)end end
local T=c("Frame",{Name="Face",BackgroundTransparency=1,AnchorPoint=ad(.5,.5),Position=ai(.5,.5),Size=ai(1,1),ZIndex=5},R)
local U=bG(T,5,28,28)
local V=g(c("ImageLabel",{Name="Icon",BackgroundTransparency=1,AnchorPoint=ad(.5,.5),Position=ai(.5,.5),Size=b(18,18),ScaleType=Enum.ScaleType.Fit,ZIndex=6},U),{ImageColor3=aO})
local W=g(t(U,{Name="Letter",TextSize=14,Size=ai(1,1),TextXAlignment=ap.Center,ZIndex=6}),{TextColor3=aO})
local X=c("Frame",{Name="Stats",BackgroundTransparency=1,AnchorPoint=ad(.5,.5),Position=ai(.5,.5),Size=ai(1,1),ZIndex=5},T)
local Y,Z=S(X)
local _=g(t(X,{Name="Ping",Text="--",TextSize=13,AnchorPoint=ad(.5,.5),Size=b(36,16),TextXAlignment=ap.Center,TextTruncate=aJ.None,ZIndex=5}),{TextColor3="TextPrimary"})
local cN=g(t(T,{Name="Label",Text=y,TextSize=14,AnchorPoint=ad(0,.5),Position=d(0,45,.5,0),Size=d(1,-116,0,20),Visible=false,ZIndex=5}),{TextColor3="TextPrimary"})
local cO,cP
local function cQ()
cO=ag(180,math.ceil(aD(y,14,au.GothamBold)/a3()*1.06)+4)
cP=45+cO+14+11+8+34+8 end
cQ()
local cR=c("Frame",{Name="Sliver",BackgroundTransparency=1,Position=ai(.5,.5),Visible=false,ZIndex=5},R)
local cS={}
local function cT(cU,cV,cW)
cS[cU]={Frame=cV,Scale=c("UIScale",{Scale=cW},cV),Small=cW,On=false,Token=0}end
cT("Full",T,0)
cT("Stats",X,0)
cT("Tuck",cR,0)
local function cU(cV,cW,cX,cY)
local cZ=cS[cV]
if not cZ or cW==cZ.On then
return end
cZ.On=cW
cZ.Token+=1
local c_=cZ.Token
if cY or not I.Visible then
if cZ.Tween then
cZ.Tween:Cancel()end
cZ.Scale.Scale,cZ.Frame.Visible=cW and 1 or cZ.Small,cW elseif not cW then
cZ.Tween=ac(cZ.Scale,aa.Press,{Scale=cZ.Small})
av(aa.Press.Time,function()
if c_==cZ.Token then
cZ.Frame.Visible=false end end)else
av(cX and aa.Press.Time or 0,function()
if c_~=cZ.Token then
return end
cZ.Frame.Visible=true
cZ.Tween=ac(cZ.Scale,aa.Enter,{Scale=1})end)end end
local cV={}
for cW=1,3 do
cV[cW]=c("Frame",{AnchorPoint=ad(.5,.5),Size=b(3,3),ZIndex=5},cR)
an(cV[cW],1)end
local cW=c("TextButton",{Name="Hitbox",BackgroundTransparency=1,ZIndex=6},I)
local cX
local function cY(cZ)
local c_=ay.Strength(ay.Ping)
local c0=ay.Ping and aq(ah(ay.Ping+.5))or"--"
if E.mode=="Tuck"then
if c_~=E.sliverShown or cZ then
E.sliverShown=c_
for c1,c2 in ab(cV)do
c2.BackgroundColor3=if c1<=ae(1,c_)then ay.StrengthColor(c_)else h.Glyph
c2.BackgroundTransparency=c1<=ae(1,c_)and 0 or.6 end end
return end
Z(c_,cZ)
if _.Text~=c0 then
_.Text=c0 end
if cX and E.mode=="List"then
cX.Refresh(c_,c0,cZ)end end
g(cR,{BackgroundColor3=function()
task.defer(function()
if not e.Unloaded and I.Visible then
cY(true)end end)
return br()end})
local cZ,c_=ad(1,1),{0,0,0,0}
local function c0()
G=a.ScaleFor(z.ListWidth+24,260)
H.Scale=G
cZ=F.AbsoluteSize
local c1,c2=s.ScreenGui.AbsolutePosition,F.AbsolutePosition
local c3=c2+cZ-(c1+s.ScreenGui.AbsoluteSize)
c_={c1.Y-c2.Y-10,c3.X-10,c3.Y-10,c1.X-c2.X-10}
for c4,c5 in ab(c_)do
c_[c4]=ae(0,c5/G)end
cZ/=G end
local function c1(c2)
return if c2%2==1 then cZ.X else cZ.Y end
local function c2(c3)
if c3==k then
return 0 end
if c3==l then
return cZ.X end
if c3==m then
return cZ.X+cZ.Y end
return cZ.X*2+cZ.Y end
local function c3()
return(cZ.X+cZ.Y)*2 end
local function c4(c5)
c5=c5%c3()
for c6=n,l,-1 do
if c5>=c2(c6)then
return c6,c5-c2(c6)end end
return k,c5 end
local function c5(c6)
local c7,c8=af(c6.X,0,cZ.X),af(c6.Y,0,cZ.Y)
local c9={c8,cZ.X-c7,cZ.Y-c8,c7}
local da=k
for db=2,4 do
if c9[db]<c9[da]then
da=db end end
local db=({c7,c8,cZ.X-c7,cZ.Y-c8})[da]
return c2(da)+db,c9[da],da end
local function c6(c7,c8)
local c9=c3()
return c7+ah((c8-c7)/c9+.5)*c9 end
local function c7(c8)
local c9,da=c4(c8)
local db=c1(c9)
local dc=z.Rest.Length/2+z.Rest.Join+12
local dd,de=dc,db-dc
if e.IsMobile then
if c9==l then
de=ag(de,db*.56)end
if c9==n then
dd=ae(dd,db*.44)end
if c9==m then
dd,de=ae(dd,db*.36),ag(de,db*.64)end end
if dd>de then
dd,de=db/2,db/2 end
return c8+af(da,dd,de)-da end
local function c8(c9,da,db,dc)
if c9==k then
return da,0,db,dc end
if c9==l then
return cZ.X-dc,da,cZ.X,db end
if c9==m then
return cZ.X-db,cZ.Y-dc,cZ.X-da,cZ.Y end
return 0,cZ.Y-db,dc,cZ.Y-da end
local function c9(da,db,dc)
local dd,de=c4(da)
local df=c1(dd)
local dg=de+db/2-df
if dg<=0 then
dg=de+db/2
if dg>=db then
return c8(dd,de-db/2,de+db/2,dc+c_[dd])end
dd=(dd-2)%4+1 end
local dh=af(dg/db,0,1)
local di,dj=dc+(db-dc)*(1-dh)^1.45,dc+(db-dc)*dh^1.45
local dk=dd%4+1
local dl,dm=di+c_[dk],dj+c_[dd]
if dd==k then
return cZ.X-dl,0,cZ.X,dm end
if dd==l then
return cZ.X-dm,cZ.Y-dl,cZ.X,cZ.Y end
if dd==m then
return 0,cZ.Y-dm,dl,cZ.Y end
return 0,0,dm,dl end
local function da()
local db=ae(1,#u.Tabs)*z.ListRow
return ag(z.ListHead+db+z.ListFoot,cZ.Y-2*z.ListJoin-16)end
local db={0,0,0,0}
local dc,dd={0,0,0,0},{0,0,0,0}
local de,df,dg=0,0,0
local function dh()
local di=E.mode
if di=="Window"then
local dj
dd[1],dd[2],dd[3],dd[4],dj=s.PillWindowRect(F,G)
df,dg=e.CornerRadius*dj,0
return end
if not E.docked then
local dj,dk=cP,z.FloatHeight
if di=="List"then
dj,dk=z.ListWidth,da()end
local dl=af(E.at.X,dj/2+6,ae(dj/2+6,cZ.X-dj/2-6))
local dm=af(E.at.Y,dk/2+6,ae(dk/2+6,cZ.Y-dk/2-6))
dd[1],dd[2],dd[3],dd[4]=dl-dj/2,dm-dk/2,dl+dj/2,dm+dk/2
df,dg=di=="List"and z.ListRadius or z.Rest.Radius,0
return end
local dj,dk=c4(E.s)
if di=="List"then
local dl=dj%2==1
local dm,dn=dl and z.ListWidth or da(),dl and da()or z.ListWidth
local dp=dm/2
local dq=c1(dj)
dk=af(dk,dp+z.ListJoin+4,ae(dp+z.ListJoin+4,dq-dp-z.ListJoin-4))
dd[1],dd[2],dd[3],dd[4]=c8(dj,dk-dp,dk+dp,dn+c_[dj])
df,dg=z.ListRadius,z.ListJoin
return end
local dl=di=="Tuck"and z.Tuck or z.Rest
local dm,dn=dl.Depth,dl.Length
if di=="Drag"then
dm+=af((E.pull or 0)*.42,0,26)elseif di=="Rest"then
dm+=(E.near and 4 or 0)-(E.press and 3 or 0)end
dd[1],dd[2],dd[3],dd[4]=c9(E.s,dn,dm)
local dp=ag(dk,c1(dj)-dk)
local dq=di=="Drag"and af(1-dp/(dn*.55),0,1)or 0
E.corner=dq>0
df,dg=dl.Radius+(dm*.8-dl.Radius)*dq,dl.Join+9*dq end
local di
local dj
local function dk(dl)
dh()
local dm,dn,dp,dq=dd[1],dd[2],dd[3],dd[4]
dl()
dh()
db[1]+=dd[1]-dm
db[2]+=dd[2]-dn
db[3]+=dd[3]-dp
db[4]+=dd[4]-dq end
local dl=false
E.Whole=true
function E:Step(dm)
if self.mode=="Hidden"then
self.s,self.sSpeed=self.sGoal,0
return false end
local dn=false
local dp,dq=self.s-self.sGoal,di and aw.Grip or self.glide or aw.Glide
if ak(dp)>.3 or ak(self.sSpeed)>4 then
dk(function()
self.s,self.sSpeed=am.Solve(self.s,self.sSpeed,self.sGoal,dq,1,dm)end)
dn=true else
self.s,self.sSpeed=self.sGoal,0
dh()end
if self.corner~=dl then
dl=self.corner
self.Layout()end
local dr=self.mode=="Window"
for ds=1,4 do
local dt=dd[ds]-db[ds]
if ak(dt)>.15 or ak(dc[ds])>3 then
local du=if ds<=2 then dt<0 else dt>0
db[ds],dc[ds]=am.Solve(db[ds],dc[ds],dd[ds],du and not dr and aw.Quick or aw.Move,1,dm)
dn=true else
db[ds],dc[ds]=dd[ds],0 end end
if ak(df-de)>.1 then
de+=(df-de)*(1-math.exp(-18*dm))
dn=true else
de=df end
for ds,dt in ab(P)do
local du=dt.want or 0
if ak(du-dt.size)>.2 then
dt.size+=(du-dt.size)*(1-math.exp(-26*dm))
dn=true else
dt.size=du end end
return dn end
local function dm(dn,dp,dq,dr,ds,dt,du,dv,dw,dx,dy)
local dz=dp*2+(dq and 1 or 0)
if dn.key~=dz then
dn.key,dn.size=dz,0 end
local dA,dB,dC
if dp==k then
dA,dB,dC=dq and cZ.X-dt or dr,dq and-dc[3]or dc[1],du elseif dp==l then
dA,dB,dC=dq and cZ.Y-du or ds,dq and-dc[4]or dc[2],cZ.X-dr elseif dp==m then
dA,dB,dC=dq and dr or cZ.X-dt,dq and dc[1]or-dc[3],cZ.Y-ds else
dA,dB,dC=dq and ds or cZ.Y-du,dq and dc[2]or-dc[4],dt end
dn.want=af(ag(dg+af(dB*.03,-5,16),dC-dv,dA),0,40)
if dg==0 then
dn.want=0 end
local dD=ah(ag(dn.size,ae(0,dA))+.5)
dn.Place(L,dp,dq,dD,ae(dr,0)-dw,ae(ds,0)-dx,ag(dt,cZ.X)-dw,ag(du,cZ.Y)-dx,dy)end
function E:Render()
local dn,dp,dq,dr=ah(db[1]+.5),ah(db[2]+.5),ah(db[3]+.5),ah(db[4]+.5)
dq,dr=ae(dq,dn+4),ae(dr,dp+4)
local ds=self.docked and self.mode~="Window"
local dt={ds and dp<=1,ds and dq>=cZ.X-1,ds and dr>=cZ.Y-1,ds and dn<=1}
local du=ah(ag(de,(dq-dn)/2,(dr-dp)/2)+.5)
local dv=du+1
local dw,dx=dt[n]and-dv or dn,dt[k]and-dv or dp
local dy,dz=dt[l]and cZ.X+dv or dq,dt[m]and cZ.Y+dv or dr
L(I,"Position",b(dw,dx))
L(I,"Size",b(dy-dw,dz-dx))
L(M,"CornerRadius",aC(0,du))
L(N,"SliceScale",ae(du,1)/f.SliceBaseRadius)
local dA=af(du*1.3,12,28)
L(J,"SliceScale",dA/f.GlowRingInset)
L(J,"Size",d(1,dA*2,1,dA*2))
local dB,dC=(dt[n]and dv+c_[n]or 0),(dt[k]and dv+c_[k]or 0)
local dD,dE=(dt[l]and dv+c_[l]or 0),(dt[m]and dv+c_[m]or 0)
L(R,"Position",b(dB,dC))
L(R,"Size",d(1,-dB-dD,1,-dC-dE))
local dF={}
for dG=1,4 do
if dt[dG]then
dF[#dF+1]=dG end end
if#dF==0 or#dF>2 then
for dG,dH in ab(P)do
dH.want=0
L(dH.Clip,"Visible",false)
dH.key=nil end else
local dG,dH=dF[1],dF[2]or dF[1]
if dG==k and dH==n then
dG,dH=dH,dG end
dm(P[1],dG,false,dn,dp,dq,dr,du,dw,dx,dz-dx)
dm(P[2],dH,true,dn,dp,dq,dr,du,dw,dx,dz-dx)end
if self.opening then
self.opening(dn,dp,dq,dr)end
local dG=dj and self.mode~="Window"and ak(self.s-self.sGoal)<3 and ak(self.sSpeed)<40
for dH=1,4 do
dG=dG and ak(db[dH]-dd[dH])<2 end
if dG then
local dH=dj
dj=nil
task.defer(dH)end end
local function dn()
am.Wake(E)end
local dp,dq
local function dr(ds)
if ds then
pcall(task.cancel,ds)end end
local ds={}
local function dt(du,dv,dw)
if du.Position==dv then
return end
if dw and I.Visible then
ds[du]=ac(du,aa.Hover,{Position=dv})else
if ds[du]then
ds[du]:Cancel()end
du.Position=dv end end
local function du()
local dv=E.mode
local dw,dx,dy=dv=="List",dv=="Tuck",not E.docked
local dz=c4(E.s)
local dA=dy or dz%2==1
local dB=dv=="Drag"and not dy and E.corner
local dC=not dw and not dx and dv~="Window"
local dD,dE=cS.Full.On,cS.Stats.On
local dF=dD or cS.Tuck.On or cS.List~=nil and cS.List.On
if dx then
for dG,dH in ab(cV)do
L(dH,"Position",d(.5,dA and(dG-2)*7 or 0,.5,dA and 0 or(dG-2)*7))end elseif dC then
L(cN,"Visible",dy)
a.ShowTab(L,V,W,u.ActiveTab,y)
local dG,dH,dI
local dJ=(z.Rest.Depth-z.Rest.Length)/2
if dB then
dG=ai(.5,.5)elseif dy then
dG,dH,dI=d(0,z.FloatHeight/2,.5,0),d(1,-56,.5,0),d(1,-26,.5,0)elseif dA then
dG,dH,dI=d(.5,dJ,.5,0),d(.5,1,.5,0),d(.5,29,.5,0)else
dG,dH,dI=d(.5,0,.5,dJ),d(.5,0,.5,5),d(.5,0,.5,29)end
dt(U,dG,dD)
if dH then
dt(Y,dH,dD and dE)
dt(_,dI,dD and dE)end
cU("Stats",not dB,false,not dD)end
cU("Full",dC,dF)
cU("Tuck",dx,dF)
cU("List",dw,dF)
local dG=dx and(e.IsMobile and 34 or 6)or 0
L(cW,"Position",b(-dG,-dG))
L(cW,"Size",d(1,dG*2,1,dG*2))
L(cW,"Visible",not dw and dv~="Window")
ay.CountFrames("pill",dw)end
E.Layout=du
local dv
local function dw()
dr(dp)
dp=av(z.TuckAfter,function()
if not e.Unloaded and E.mode=="Rest"and E.docked and not E.press and not E.near then
dv"Tuck"end end)end
dv=function(dx)
E.mode=dx
du()
cY(true)
if dx=="Rest"then
dw()end
if cX and dx~="List"then
cX.Watch(false)end
dn()end
local dx
local function dy(dz)
return(ad(dz.X,dz.Y)-F.AbsolutePosition)/G end
local function dz()
local dA=c("Frame",{Name="List",BackgroundTransparency=1,Visible=false,ZIndex=6},R)
local dB=c("TextButton",{Name="Head",BackgroundTransparency=1,Size=d(1,0,0,z.ListHead),ZIndex=6},dA)
local dC=g(t(dB,{Text=y,TextSize=14,Position=b(18,2),Size=d(1,-52,1,0),ZIndex=7}),{TextColor3="TextPrimary"})
local dD,dE=cx(dB,7)
dD.Position=d(1,-22,.5,2)
for dF,dG in ab(dE)do
g(dG,{BackgroundColor3="TextMuted"})end
local dF=c("ScrollingFrame",{Name="Rows",BackgroundTransparency=1,ScrollBarThickness=0,ScrollingDirection=aY.Y,Position=b(0,z.ListHead),Size=d(1,0,1,-z.ListHead-z.ListFoot),CanvasSize=d(),ZIndex=6},dA)
local dG=c("Frame",{Name="Foot",BackgroundTransparency=1,AnchorPoint=ad(0,1),Position=d(0,0,1,-4),Size=d(1,0,0,26),ZIndex=6},dA)
g(c("Frame",{Name="Line",Position=b(18,-5),Size=d(1,-36,0,1),BackgroundTransparency=.86,ZIndex=6},dG),{BackgroundColor3="Rim"})
local dH,dI=S(dG)
dH.Position=d(0,23,.5,0)
local function dJ(dK,dL,dM,dN,dO)
return g(t(dG,{TextSize=12,FontFace=dO,AnchorPoint=ad(dL,0),Position=dK,Size=d(0,56,1,0),TextXAlignment=dM,TextTruncate=aJ.None,ZIndex=7}),{TextColor3=dN})end
local dK=dJ(b(35,0),0,ap.Left,"TextPrimary",bo)
local dL=dJ(d(.5,14,0,0),.5,ap.Center,"TextSecondary",ax)
local dM=dJ(d(1,-18,0,0),1,ap.Right,"TextSecondary",ax)
local dN={Frame=dA,Title=dC}
function dN.Refresh(dO,dP,dQ)
dI(dO,dQ)
local dR=ay.Clock(os.clock()-ay.SessionStart):gsub("^00:","")
for dS,dT in pairs{[dK]=dP.." ms",[dL]=(ay.Fps>0 and ay.Fps or"--").." fps",[dM]=dR}do
if dS.Text~=dT then
dS.Text=dT end end end
local dO={}
function dN.Fill()
for dP,dQ in ab(u.Tabs)do
local dR=dO[dQ]
if not dR then
dR={}
dR.Button=c("TextButton",{Name="Tab_"..dQ.Name,BackgroundTransparency=1,Size=d(1,0,0,z.ListRow),ZIndex=6},dF)
dR.Plate=g(c("Frame",{Position=b(9,1),Size=d(1,-18,1,-2),BackgroundTransparency=1,ZIndex=6},dR.Button),{BackgroundColor3="LensTint"})
an(dR.Plate,9)
dR.Tile=bG(dR.Button,6,24,24,7)
dR.Tile.Position=d(0,27,.5,0)
dR.Open=be(dR.Plate,9,6,true)
local dS=function()
return u.ActiveTab==dQ and aO()or h.TextSecondary end
if dQ.IconImage then
dR.Glyph=g(c("ImageLabel",{AnchorPoint=ad(.5,.5),Position=d(0,27,.5,0),Size=b(17,17),BackgroundTransparency=1,Image=dQ.IconImage.Image,ImageRectOffset=dQ.IconImage.ImageRectOffset,ImageRectSize=dQ.IconImage.ImageRectSize,ScaleType=Enum.ScaleType.Fit,ZIndex=7},dR.Button),{ImageColor3=dS})else
dR.Mark=g(c("Frame",{AnchorPoint=ad(.5,.5),Position=d(0,27,.5,0),Size=b(22,22),BackgroundTransparency=.9,ZIndex=6},dR.Button),{BackgroundColor3="LensTint"})
an(dR.Mark,7)
dR.Glyph=g(t(dR.Button,{Text=a.Initial(dQ.Name),TextSize=12,AnchorPoint=ad(.5,.5),Position=d(0,27,.5,0),Size=b(20,20),TextXAlignment=ap.Center,ZIndex=7}),{TextColor3=dS})end
dR.Label=g(t(dR.Button,{Text=dQ.Name,FontFace=ax,TextSize=e.IsMobile and 15 or 13,Position=b(47,0),Size=d(1,-63,1,0),ZIndex=7}),{FontFace=function()
return u.ActiveTab==dQ and aB.Bold or aB.Medium end,TextColor3=function()
return u.ActiveTab==dQ and h.TextPrimary or h.TextSecondary end})
function dR.Light(dT)
if dT then
at"Hover"end
if u.ActiveTab==dQ then
return end
ac(dR.Plate,dT and aa.Hover or aa.Leave,{BackgroundTransparency=dT and.92 or 1})end
dR.Button.MouseEnter:Connect(function()
if not di then
dR.Light(true)end end)
dR.Button.MouseLeave:Connect(function()
if not di then
dR.Light(false)end end)
function dR.Pick()
if u.ActiveTab~=dQ then
dQ:Show()end
e:Toggle(true)end
dR.Button.MouseButton1Click:Connect(dR.Pick)
dO[dQ]=dR end
local dS=u.ActiveTab==dQ
dR.Button.Position=b(0,(dP-1)*z.ListRow)
dR.Plate.BackgroundTransparency=1
dR.Open.Visible,dR.Tile.Visible=dS,dS
if dR.Mark then
dR.Mark.Visible=not dS end
dR.Label.FontFace=dS and aB.Bold or aB.Medium
dR.Label.TextColor3=dS and h.TextPrimary or h.TextSecondary
dR.Glyph[dQ.IconImage and"ImageColor3"or"TextColor3"]=dS and aO()or h.TextSecondary end
for dP,dQ in pairs(dO)do
if not table.find(u.Tabs,dP)then
dQ.Button:Destroy()
dO[dP]=nil end end
dF.CanvasSize=b(0,#u.Tabs*z.ListRow)
local dP=#u.Tabs*z.ListRow-(da()-z.ListHead-z.ListFoot)
dF.CanvasPosition=ad(0,af(((table.find(u.Tabs,u.ActiveTab)or 1)-3)*z.ListRow,0,ae(0,dP))*G)end
dB.InputBegan:Connect(function(dP)
dx(dP)end)
dG.InputBegan:Connect(function(dP)
dx(dP)end)
dB.MouseButton1Click:Connect(function()
if not E.carried then
e:Toggle(true)end end)
local dP
function dN.Point(dQ)
local dR=dQ*G+F.AbsolutePosition-dF.AbsolutePosition
local dS=dR.X>0 and dR.Y>0 and dR.X<dF.AbsoluteSize.X and dR.Y<dF.AbsoluteSize.Y
local dT=dS and u.Tabs[ah((dR.Y+dF.CanvasPosition.Y)/(z.ListRow*G))+1]
local dU=dT and dO[dT]or nil
if dU==dP then
return end
if dP then
dP.Light(false)end
if dU then
dU.Light(true)end
dP=dU end
function dN.LetGo()
local dQ=dP
if dQ then
dQ.Light(false)
dP=nil
dQ.Pick()end end
local dQ
function dN.Watch(dR)
if dQ then
dQ:Disconnect()end
dQ=dR and aN.InputBegan:Connect(function(dS)
if not aP(dS)and dS.UserInputType~=aI.MouseButton2 or di or E.mode~="List"then
return end
local dT=dy(dS.Position)
if dT.X<dd[1]or dT.X>dd[3]or dT.Y<dd[2]or dT.Y>dd[4]then
dv"Rest"end end)or nil end
return dN end
function E.Fill()
cX.Fill()
cX.Frame.Size=b(z.ListWidth,da())
dn()end
function E.OpenList()
if E.mode=="List"or E.mode=="Window"or E.mode=="Hidden"then
return end
if not cX then
cX=dz()
cT("List",cX.Frame,.94)end
E.Fill()
local dA=c4(E.s)
local dB=cX.Frame
local dC=not E.docked or dA%2==1
dB.AnchorPoint=ad(if dA==n and E.docked then 1 elseif dC then.5 else 0,if dA==k and E.docked then 1 elseif dC and E.docked then 0 else.5)
dB.Position=ai(dB.AnchorPoint.X,dB.AnchorPoint.Y)
dr(dp)
E.near,dj=false,nil
at"Open"
dv"List"
task.defer(function()
if E.mode=="List"then
cX.Watch(true)end end)end
local function dA()
return ad((db[1]+db[3])/2,(db[2]+db[4])/2)end
local function dB()
local dC,dD=c4(E.sGoal)
aF.Pill=if E.docked then string.format("%s:%.4f",o[dC],dD/c1(dC))else string.format("Float:%.4f:%.4f",E.at.X/cZ.X,E.at.Y/cZ.Y)
bI"Pill"end
local dC={ad(1,0),ad(0,1),ad(-1,0),ad(0,-1)}
local function dD(dE,dF)
E.docked,E.pull,E.sSpeed=dE,0,0
if dE then
E.s,E.sGoal=dF,dF end
at(dE and"Drop"or"Lift")
dv"Drag"end
local function dE(dF)
if E.docked then
local dG,dH,dI=c5(dF)
if dH-z.Rest.Depth/2>z.Pull then
E.at=dF-di.grab
dD(false)
return end
local dJ=c6(dG-di.lead,E.s)
local dK=di.side~=dI
di.side=dI
dk(function()
E.pull=ae(0,dH-z.Rest.Depth/2)
if not dK then
E.s+=dJ-E.sGoal end
E.sGoal=dJ end)else
if di.side then
dk(function()
E.at=dF-di.grab end)else
E.at=dF-di.grab end
di.side=di.side or k
local dG,dH,dI=c5(dF)
if dH<z.Catch then
di.lead,di.side=0,dI
dD(true,dG)
return end end
dn()end
local function dF(dG)
dG/=G
if E.docked then
dk(function()
E.pull=0 end)
local dH=dC[c4(E.s)]:Dot(dG)
local dI=c7(E.s+af(dH*r,-520,520))
local dJ=dI-E.s
E.glide=aw.Glide
E.sSpeed,E.sGoal=0,dI
if dJ*dH>0 then
local dK=af(ak(dH/dJ),1/r,math.sqrt(aw.Move))
E.glide,E.sSpeed=dK*dK,af(dH,-ak(dK*dJ),ak(dK*dJ))end
at"Drop"else
local dH=dG*r
if dH.Magnitude>260 then
dH=dH.Unit*260 end
E.at+=dH
dh()
E.at=ad((dd[1]+dd[3])/2,(dd[2]+dd[4])/2)
for dI=1,4 do
dc[dI]=dI%2==1 and dG.X or dG.Y end
local dI={dd[2],cZ.X-dd[3],cZ.Y-dd[4],dd[1]}
local dJ=k
for dK=2,4 do
if dI[dK]<dI[dJ]then
dJ=dK end end
if dI[dJ]<z.Magnet then
local dK=({E.at.X,E.at.Y,cZ.X-E.at.X,cZ.Y-E.at.Y})[dJ]
dD(true,c7(c2(dJ)+af(dK,1,c1(dJ)-1)))end end
dB()
du()
dj=function()
if E.mode=="Drag"and not di then
dv"Rest"end end
dn()end
dx=function(dG)
if di or E.mode=="Window"or E.mode=="Hidden"then
return end
local dH=E.mode=="List"
if dG.UserInputType==aI.MouseButton2 and not dH then
return E.OpenList()end
if not aP(dG)then
return end
local dI=dG.UserInputType==aI.Touch
local dJ=dy(dG.Position)
di={moved=false}
local dK=di
E.press,E.carried=di,false
E.sGoal,E.sSpeed=E.s,0
dn()
dr(dq)
if not dH then
dq=av(q,function()
if di~=dK or dK.moved or e.Unloaded then
return end
E.OpenList()
dK.list=E.mode=="List"end)end
aW(dG,function(dL)
if di~=dK or E.mode=="Window"or E.mode=="Hidden"then
return end
local dM=dy(dL)
if dK.list then
dK.moved=dK.moved or(dM-dJ).Magnitude>10
if dK.moved then
cX.Point(dM)end
return end
if not dK.moved then
if(dM-dJ).Magnitude<(dI and 10 or f.TapSlop)then
return end
dK.moved,E.carried=true,true
dK.grab,dK.lead=dJ-dA(),c6((c5(dJ)),E.s)-E.s
if dH then
dK.grab,dK.lead=Vector2.zero,0 end
dv"Drag"end
dE(dM)end,function(dL,dM)
if di~=dK then
return end
di,E.press=nil,nil
if e.Unloaded or E.mode=="Window"or E.mode=="Hidden"then
return end
dn()
if dK.list and not dM then
cX.LetGo()end
if dK.moved and not dK.list then
dF(dL)elseif not(dM or dH or dK.list)then
e:Toggle(true)elseif E.mode=="Drag"then
dF(Vector2.zero)end end)end
cW.InputBegan:Connect(dx)
cW.MouseEnter:Connect(function()
if aN:GetLastInputType()==aI.Touch then
return end
E.near=true
if E.mode=="Tuck"then
dv"Rest"else
dn()end end)
cW.MouseLeave:Connect(function()
if not E.near then
return end
E.near=false
dn()
if E.mode=="Rest"then
dw()end end)
ay.OnTick(function()
if I.Visible and E.mode~="Window"and E.mode~="Drag"then
cY()end end)
local dG={}
local function dH(dI,dJ)
for dK,dL in ab(dG)do
dL:Cancel()end
aK(dG)
for dK,dL in ab{{K,"BackgroundTransparency",0},{O,"Transparency",bs()},{N,"ImageTransparency",.8},{J,"ImageTransparency",h.ShadowTransparency}}do
local dM=1-(1-dL[3])*dI
if dJ then
aj(dG,ac(dL[1],dJ,{[dL[2]]=dM}))else
dL[1][dL[2]]=dM end end end
local function dI()
dh()
for dJ=1,4 do
db[dJ],dc[dJ]=dd[dJ],0 end
de=df
E:Render()end
local function dJ()
c0()
local dK,dL,dM=aq(aF.Pill):match"^(%a+):([%d%.]+):?([%d%.]*)$"
dL,dM=tonumber(dL),tonumber(dM)
if dK=="Float"and dL and dM then
E.docked,E.at=false,ad(af(dL,0,1)*cZ.X,af(dM,0,1)*cZ.Y)
E.s=c2(l)+cZ.Y/2 else
local dN=table.find(o,dK)or(e.IsMobile and x.MobileButtonsSide=="Left"and n or l)
local dO=table.find(o,dK)and dL or(e.IsMobile and.38 or.46)
E.docked=true
E.s=c7(c2(dN)+af(dO,.01,.99)*c1(dN))end
E.sGoal,E.sSpeed=E.s,0 end
function E:Cling(dK,dL)
c0()
dL/=G
local dM=dK==l and dL or cZ.Y-dL
self.docked=true
self.s=c7(c2(dK)+af(dM,1,cZ.Y-1))
self.sGoal,self.sSpeed=self.s,0
dB()end
function E:Pour(dK)
c0()
cQ()
self.opening=nil
if self.mode=="Hidden"then
self.mode="Window"
du()
dI()
dH(0)
I.Visible=true end
dH(1,aa.Press)
av(aa.Press.Time,dK)end
function E:Shrink()
self.opening=nil
dH(1)
dv"Drag"
dj=function()
if self.mode=="Drag"and not di then
dv"Rest"end end end
function E:Grow(dK)
c0()
dv"Window"
self.opening=function(dL,dM,dN)
if dN-dL<(dd[3]-dd[1])*.8 then
return end
self.opening=nil
dK()
dH(0,aa.Hover)
local dO=B
av(aa.Hover.Time,function()
if dO~=B or self.mode~="Window"then
return end
self:Hide()end)end end
function E:Hide()
dr(dp)
dr(dq)
if cX then
cX.Watch(false)end
ay.CountFrames("pill",false)
I.Visible=false
self.mode,self.opening,dj,self.near="Hidden",nil,nil,false end
function E:Beside(dK,dL)
return c4(self.sGoal)==dK and dd[4]>cZ.Y-dL end
function E:Retitle()
cN.Text=y
if cX then
cX.Title.Text=y end
cQ()
if self.mode~="Hidden"then
du()
dn()end end
function E:Refit()
local dK,dL=c4(self.sGoal)
local dM=dL/ae(1,c1(dK))
local dN,dO=self.at and self.at.X/cZ.X,self.at and self.at.Y/cZ.Y
c0()
self.s=c7(c2(dK)+dM*c1(dK))
self.sGoal,self.sSpeed=self.s,0
if self.at then
self.at=ad(dN*cZ.X,dO*cZ.Y)end
if self.mode=="List"then
dv"Rest"end
if self.mode~="Hidden"then
dI()end end
e:OnUnload(function()
dr(dp)
dr(dq)
if cX then
cX.Watch(false)end
F:Destroy()end)
s.ScreenGui:GetPropertyChangedSignal"DisplayOrder":Connect(function()
F.DisplayOrder=s.ScreenGui.DisplayOrder+1 end)
bP(F)
dJ()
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
local I,J,K=v.Position,v.Size,bX.CurrentCamera and bX.CurrentCamera.ViewportSize
if not F or F.At~=I or F.Extent~=J or F.Screen~=K or F.DPI~=a.Scale()then
local L=v.AbsolutePosition+v.AbsoluteSize/2-G.AbsolutePosition
local M=s:FitScale()
F={At=I,Extent=J,Screen=K,DPI=a.Scale(),Middle=L,Scale=M}end
local L=F.Scale/H
local M,N=F.Middle/H,ad(J.X.Offset,J.Y.Offset)*L/2
return M.X-N.X,M.Y-N.Y,M.X+N.X,M.Y+N.Y,L end
local function G(H)
local I=s:FitScale()
w.Scale=I*H
if H<1 then
ac(w,aa.Enter,{Scale=I})end end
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
function aV.Search(o,p)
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
local E=aq(z):gsub("</?%a.->","")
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
bt(x,12,40)
local y=af(ah((o:PlacePopup(x,p,8,w)-n-4)/k),1,l)
local z=aG(x,"search",nil,15,3)
if z then
z.Position=b(25,j/2)
g(z,{ImageColor3="TextMuted"})end
g(c("Frame",{Position=b(12,j),Size=d(1,-24,0,1),BackgroundTransparency=.82,ZIndex=3},x),{BackgroundColor3="Rim"})
local A=g(c("TextBox",{Name="Search",BackgroundTransparency=1,Position=b(47,0),Size=d(1,-59,0,j),Text="",PlaceholderText="Search the menu",TextSize=14,TextXAlignment=ap.Left,ClearTextOnFocus=false,ZIndex=3},x),{TextColor3="TextPrimary",PlaceholderColor3="TextMuted",FontFace=bb.Medium.FontFace})
ba(A)
local B=c("ScrollingFrame",{Name="Results",BackgroundTransparency=1,Position=b(0,n),Size=d(1,0,0,k),CanvasSize=d(),ScrollBarThickness=2,ScrollingDirection=aY.Y,ZIndex=2},x)
g(B,{ScrollBarImageColor3="Accent"})
local C=g(as(B,{FontFace=ax,TextSize=13,TextXAlignment=ap.Center,Size=d(1,0,0,k-2),ZIndex=3}),{TextColor3="TextMuted"})
local D,E,F={},{},aL()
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
local O=be(N,8,2)
O.Position,O.Size=d(.5,0,.5,-1),d(1,0,1,-2)
bG(N,3,26,26).Position=M
if not e.IsMobile then
local P=aD("Enter",11,au.GothamBold)+14
L-=P+6
local Q=g(as(N,{Name="Enter",Text="Enter",TextSize=11,TextXAlignment=ap.Center,BackgroundTransparency=.84,AnchorPoint=ad(1,.5),Position=d(1,-9,.5,-1),Size=b(P,20),ZIndex=4}),{BackgroundColor3="LensTint",TextColor3="TextSecondary"})
an(Q,6)end else
local O=g(c("Frame",{Size=d(1,0,1,-2),BackgroundTransparency=1,ZIndex=2},N),{BackgroundColor3="LensTint"})
an(O,8)
N.MouseEnter:Connect(function()
ac(O,aa.Hover,{BackgroundTransparency=.92})end)
N.MouseLeave:Connect(function()
ac(O,aa.Leave,{BackgroundTransparency=1})end)end
local O=K and aO or"TextSecondary"
local function P(Q,R,S,T)
return g(as(N,{FontFace=ax,TextSize=Q,Position=b(41,R),Size=b(L,S),ZIndex=4}),{TextColor3=T})end
J={Button=N,Name=P(13,4,16,"TextPrimary"),Path=P(11,20,14,"TextMuted")}
J.Letter=g(as(N,{TextSize=12,TextXAlignment=ap.Center,Position=b(9,9),Size=b(20,20),ZIndex=4}),{TextColor3=O})
if not K then
g(J.Letter,{BackgroundColor3="LensTint"})
J.Letter.BackgroundTransparency=.9
an(J.Letter,6)end
J.Icon=g(c("ImageLabel",{Name="Icon",BackgroundTransparency=1,AnchorPoint=ad(.5,.5),Position=M,Size=b(17,17),ScaleType=Enum.ScaleType.Fit,ZIndex=4},N),{ImageColor3=O})
N.MouseButton1Click:Connect(function()
G(I)end)
D[I]=J
return J end
local I=aa.Pour(o,x,p,i,w,true)
local function J()
E=u(A.Text)
local K=ag(#E,m)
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
return p and ar(1,1,1)or a.Button.Color(o)end,BackgroundTransparency=q})
ao.Corner(s,9,"ButtonCorner",9)
g(c("UIGradient",{},s),p and{Color=a7}or a4("Buttons",90))
local t=g(ao.Border(s,r),{Color=o.Risky and"Danger"or p and"Accent"or"Rim"})
local u=g(as(s,{Text=aq(n),TextSize=13,TextXAlignment=ap.Center,Position=b(6,0),Size=d(1,-12,1,0),ZIndex=4}),{TextColor3=function()
return p and aO()or a.Button.Text(o)end,TextTransparency=function()
return o.Off and.55 or 0 end})
s.MouseEnter:Connect(function()
if o.Off then
return end
ac(s,aa.Hover,{BackgroundTransparency=ae(0,q()-.1)})
ac(t,aa.Hover,{Transparency=.15})
at"Hover"end)
s.MouseLeave:Connect(function()
ac(s,aa.Leave,{BackgroundTransparency=q()})
ac(t,aa.Leave,{Transparency=r})end)
return s,u end
function a.Variant(m)
return{Risky=m=="Destructive",Main=(m or"Primary")=="Primary",Bare=m=="Ghost"}end
function aV.Dialog(m)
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
bt(z,12,40)
local function B()
return p.TitleColor or h.TextPrimary end
local C=p.Icon and aG(z,p.Icon,nil,18,3)
local D=C and 26 or 0
if C then
C.Position=b(j+9,j+10)
g(C,{ImageColor3=B})end
local function E(F,G,H,I,J)
return g(as(z,{Name=F,Text=aq(G),FontFace=I,TextSize=H,RichText=F=="Description",TextWrapped=true,TextTruncate=aJ.None,TextYAlignment=Enum.TextYAlignment.Top,AutomaticSize=aA.Y,ZIndex=3}),{TextColor3=J})end
local F=E("Title",p.Title or"Are you sure?",15,nil,B)
F.Position,F.Size=b(j+D,j),b(l-D,0)
local G=E("Description",p.Description or p.Text or"",13,ax,function()
return p.DescriptionColor or h.TextSecondary end)
G.Size=b(l,0)
local function H(I,J)
local K=#v>0 and 16+k or 0
G.Visible=G.Text~=""
if G.Visible then
local L=m.Holder.Size.Y.Offset-16-j*2-I-8-K
if J>L then
J,G.AutomaticSize,G.TextTruncate,G.Size=L,aA.None,aJ.AtEnd,b(l,L)end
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
return if L.Order==M.Order then aq(L.Key)<aq(M.Key)else L.Order<M.Order end)
for L,M in ab(v)do
local N,O=ah((L-1)*(l+8)/#v),ah(L*(l+8)/#v)-8
M.Button.AnchorPoint,M.Button.Position,M.Button.Size=ad(0,1),d(0,j+N,1,-j),b(O-N,k)end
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
F.Text=aq(M)end
function s:SetDescription(M)
p.Description=M or""
G.Text,G.AutomaticSize,G.TextTruncate,G.Size=aq(M or""),aA.Y,aJ.None,b(l,0)
J()end
function s:RemoveFooterButton(M)
L(M,function(N)
N.Button:Destroy()
aH(v,N)
K()end)end
function s:SetButtonDisabled(M,N)
L(M,function(O)
O.Look.Off=N
ac(O.Label,aa.Hover,{TextTransparency=N and.55 or 0})end)end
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
av(S,function()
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
O=c("Frame",{Name="Middle",BackgroundTransparency=1,AnchorPoint=ad(.5,.5),Position=d(.5,0,0,z.Position.Y.Offset+N/2),Size=b(80,2)},m.Holder)end
x=aa.Pour(m,z,O,i,N,true)
A=z.Inner
for P,Q in ab{F,G}do
Q:GetPropertyChangedSignal"AbsoluteSize":Connect(J)end
local P=c("TextButton",{Name="Shade",BackgroundColor3=ar(),BackgroundTransparency=1,Size=ai(1,1),ZIndex=0},x.Shell)
an(P,e.CornerRadius)
ac(P,aa.Enter,{BackgroundTransparency=.55})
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
av(aa.Move.Time,function()
O:Destroy()end)end
ac(P,aa.Exit,{BackgroundTransparency=1})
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
local l={FontFace=ax,TextWrapped=true,TextTruncate=aJ.None,AutomaticSize=aA.Y,Size=ai(1,0)}
local m={Title="FishyUI",IconSize=b(30,30),LoadingIconTweenTime=1,CurrentStep=0,TotalSteps=10,ShowSidebar=false,AutoResizeHeight=false,AlwaysOnTop=true,WindowWidth=450,WindowHeight=275,ContentWidth=450,SidebarWidth=250,IsError=false,Destroyed=false}
function e:CreateLoading(n)
if self.ActiveLoading then
warn"[FishyUI] there is a loading screen already"
return self.ActiveLoading end
cE(self)
local o=aZ(m,n)
o.BaseWindowHeight,o.WindowErrorHeight=o.WindowHeight,o.WindowHeight
local p={Info=o,Window={},Found={}}
local q,r,s,t=cF(p,"Loading",a.Current.set.WindowCorner or self.CornerRadius,o.AlwaysOnTop)
o.ScreenGui=q
r.Position,r.Visible,t.Active,s.Scale=ai(.5,.5),true,true,.9
aV.Dialog(p)
local function u(v,w,x)
return c("Frame",{Name=v,BackgroundTransparency=1,LayoutOrder=x,ZIndex=3},w)end
local function v(w,x,y,z)
local A=bJ(x)
return A and e:CreateIcon(A,{AnchorPoint=ad(.5,.5),Position=ai(.5,.5),Size=y,ImageColor3=function()
return z or A.IconName and h.Accent or ar(1,1,1)end},false,w)end
local w,x=u("TopBar",t),j
w.Active=true
w.InputBegan:Connect(function(y)
if not aP(y)then
return end
local z,A=y.Position,r.Position
aW(y,function(B)
r.Position=A+b(B.X-z.X,B.Y-z.Y)end)end)
local y=v(w,o.Icon,o.IconSize)
if y then
local z=o.IconSize.X.Offset
y.Position,x=d(0,j+z/2,.5,0),j+z+10 end
g(as(w,{Text=o.Title,TextSize=16,Position=b(x,0),Size=d(1,-x-j,1,0)}),{TextColor3="TextPrimary"})
g(c("Frame",{Position=d(0,j,1,0),Size=d(1,-j*2,0,1),BackgroundTransparency=.82},w),{BackgroundColor3="Rim"})
local function z(A,B,C)
local D=u("Page",t)
D.Position=b(j,A)
return D,a1(D,B),function(E,F,G,H)
return g(as(D,aZ(l,{LayoutOrder=E,TextSize=F,TextXAlignment=C,FontFace=H or ax})),{TextColor3=G})end end
local A,B,C=z(i,12,ap.Center)
B.VerticalAlignment=Enum.VerticalAlignment.Center
local D=u("IconHolder",A,1)
D.Size=b(64,64)
local E,F=C(2,16,"TextPrimary",bo),C(3,13,"TextSecondary")
E.Visible,F.Visible=false,false
local G,H=u("Steps",A,4),aL()
local I,J=a.Bar(G,1,"TextMuted",H),a.Bar(G,2,"Accent",H)
local K=C(5,12,"TextMuted")
local L,M,N=z(i+j,8,ap.Left)
L.Visible=false
N(1,16,"Danger",bo).Text="Error"
local O,P=N(2,13,"TextSecondary"),u("Buttons",L,3)
P.Size,P.AutomaticSize=ai(1,0),aA.Y
local Q
local function R()
if o.Destroyed then
return end
if Q then
Q:Cancel()end
D:ClearAllChildren()
local S=o.LoadingIconColor
local T=v(D,o.LoadingIcon,ai(1,1),S)
if not T then
local U=c("Frame",{BackgroundTransparency=1,Position=b(10,10),Size=b(44,44)},D)
c("UICorner",{CornerRadius=aC(.5,0)},U)
T=c("UIGradient",{Transparency=aT(0,0,.35,.1,.8,.85,1,.9)},g(c("UIStroke",{Thickness=4},U),{Color=function()
return S or h.Accent end}))end
local U=o.LoadingIconTweenTime
Q=U>0 and ac(T,TweenInfo.new(U,Enum.EasingStyle.Linear,Enum.EasingDirection.Out,-1),{Rotation=360})end
a.Setters(o,{"LoadingIcon","LoadingIconColor","LoadingIconTweenTime"},R)
R()
local S=u("SideBar",t)
S.Visible=false
local T=c("Frame",{Position=b(0,8),Size=d(1,-8,1,-16)},S)
bF(T,10)
local U=g(c("ScrollingFrame",{BackgroundTransparency=1,Size=ai(1,1),CanvasSize=d(),AutomaticCanvasSize=aA.Y,ScrollBarThickness=2},T),{ScrollBarImageColor3="Rim"})
aR(U,12,12,12,12)
a1(U,f.ElementGap)
local V=bK(p)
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
local _,cN=o.ShowSidebar,bc()
local cO=e.IsMobile and cN.X<cN.Y
local cP=_ and o.ContentWidth or o.WindowWidth
if cO then
cP=ag(cP,cN.X-24)end
local cQ=cP-j*2
w.Size,L.Size=b(cP,i),b(cQ,0)
if o.IsError then
o:RecalculateErrorHeight()end
local cR=o.IsError and o.WindowErrorHeight or o.WindowHeight
A.Size=b(cQ,cR-i)
G.Size=b(af(cQ*.7//bf,1,a5)*bf,4)
Y()
local cS=ad(cP,cR)
if cO then
S.Position,S.Size=b(8,cR),b(cP-8,k)
if _ then
cS+=ad(0,k)end else
S.Position,S.Size=b(cP,0),b(o.SidebarWidth,cR)
if _ then
cS+=ad(o.SidebarWidth,0)end end
ac(s,aa.Move,{Scale=ag(1,(cO and 1 or f.ViewportFill)*cN.X/cS.X,cN.Y*f.ViewportFill/cS.Y)*a.ScaleFor(cS.X,cS.Y)})
ac(r,r.Size.X.Offset>0 and aa.Move or aa.Now,{Size=b(cS.X,cS.Y)})
if _==not W.hidden then
return end
W.hidden=not _
if _ then
S.Visible=true
V:Schedule()
b_(W)
V:CatchUp()else
av(aa.Move.Time,function()
S.Visible=not W.hidden end)end end
a.Setters(o,{"WindowHeight","WindowWidth","ContentWidth","SidebarWidth"},o.UpdateLayout)
function o:RecalculateLoadingHeight()
if o.AutoResizeHeight then
o.WindowHeight=ae(o.BaseWindowHeight,i+j*3+Z(B))end end
function o:RecalculateErrorHeight()
o.WindowErrorHeight=i+j*2+Z(M)end
local function _(cN,cO)
cN.Text,cN.Visible=cO,cO~=""
o:RecalculateLoadingHeight()
o:UpdateLayout()end
function o:SetMessage(cN)
_(E,cN)end
function o:SetDescription(cN)
_(F,cN)end
function o:ShowSidebarPage(cN)
o.ShowSidebar=cN
o:UpdateLayout()end
function o:SetErrorMessage(cN)
_(O,cN)end
function o:ShowErrorPage(cN)
o.IsError,A.Visible,L.Visible=cN,not cN,cN
o:ShowSidebarPage(o.ShowSidebar and not cN)end
function o:SetErrorButtons(cN)
P:ClearAllChildren()
c("UIListLayout",{FillDirection=Enum.FillDirection.Horizontal,HorizontalAlignment=Enum.HorizontalAlignment.Right,Padding=aC(0,8),Wraps=true},P)
local cO={}
for cP in pairs(cN)do
aj(cO,cP)end
table.sort(cO,function(cP,cQ)
return aq(cP)<aq(cQ)end)
for cP,cQ in ab(cO)do
local cR=cN[cQ]
local cS=aq(cR.Title or cQ)
local cT=a.Answer(P,cS,a.Variant(cR.Variant))
cT.Size=b(aD(cS,13,au.GothamBold)+30,30)
cT.MouseButton1Click:Connect(function()
at"Press"
e:SafeCallback(cR.Callback,o)end)end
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
bP(q)
o:UpdateLayout()
q:GetPropertyChangedSignal"AbsoluteSize":Connect(function()
r.Position=ai(.5,.5)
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
m=c("ScreenGui",{Name="FishyUIFloats",ResetOnSpawn=false,ZIndexBehavior=Enum.ZIndexBehavior.Sibling,DisplayOrder=1001})
if not e.Unloaded then
bP(m)end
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
return bD()>.5 end
if p:find"%l+Info$"then
return aa.Move end
return(p:find"Cursor"or p:find"^Update")and n or nil end})
e.Cursor=setmetatable({},{__index=function()
return n end})
e.Tabs={}
function e:AddToRegistry(o,p)
bz(o)
self.Registry[o]=p end
function e:RemoveFromRegistry(o)
bz(o)end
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
p.Accent=q and q:Lerp(ar(1,1,1),.2)
if r then
p.DarkColor=p.DarkColor or r:Lerp(ar(),.2)end
self:ApplyScheme(p,true)
bA()end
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
return Color3.fromHSV(p,ae(0,q-.1),ag(1,r+.1))end
function e:GetDarkerColor(o)
return o:Lerp(ar(),.5)end
function e:GetKeyString(o)
return o.EnumType==Enum.KeyCode and o.Value>33 and o.Value<127 and string.char(o.Value)or o.Name end
function e:GetTextBounds(o,p,q,r)
local s=self.DPIScale
local t=bW:GetTextBoundsAsync(c("GetTextBoundsParams",{Text=o,RichText=true,Font=p,Size=q*s,Width=r and r*s or bc().X-32}))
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
return bJ(o)end
e.GetCustomIcon=e.GetIcon
function e:ApplyLucideIcon(o,p,q)
o.Rotation=q or o.Rotation
return self:ApplyIcon(o,p)end
function e:MakeLine(o,p)
return g(c("Frame",aZ({BackgroundTransparency=.8,ZIndex=o.ZIndex},p),o),{BackgroundColor3="Rim"})end
function e:AddOutline(o)
local p=g(ao.Border(o),{Color="Rim",Transparency=bs})
return p,p end
function e:MakeOutline(o,p,q)
local r=c("Frame",{BackgroundTransparency=1,Size=ai(1,1),ZIndex=q or 1},o)
an(r,p or 0)
self:AddOutline(r)
return r,r end
function j(o)
local p,q=o:FindFirstAncestorWhichIsA"LayerCollector",o.Position
local r=p.AbsolutePosition-o.AbsolutePosition
local s=r+(p.AbsoluteSize.X>0 and p.AbsoluteSize or bc())-o.AbsoluteSize
return function(t)
o.Position=q+b(ae(r.X,ag(t.X,s.X)),ae(r.Y,ag(t.Y,s.Y)))end end
function k(o,p)
return o.InputBegan:Connect(function(q)
local r=aP(q)and p()
if not r then
return end
local s,t=q.Position,false
aW(q,function(u)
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
local s,t=bU(q,function()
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
return e:AddOutline(g(o,{BackgroundColor3=function()
return bk(.5)end})),bB(o,10,.8,1)end end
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
aH(n,w)end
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
local x,y=s and not w and t+6 or 0,if w then.5 elseif aq(self._side):lower()=="right"then 1 else 0
local z=w and b(t+12,t+12)or b(ag(aD(u,14,au.GothamBold)+m*2+x,p(r)),math.ceil(18+(14+v*17)*a3()))
r.TextXAlignment=ap[x==0 and"Center"or y==0 and"Right"or"Left"]
if s then
s.Size,s.Position=b(t,t),d(y,(.5-y)*t,.5,0)end
if z==r.Size then
return end
r.Size=z
if r.Parent then
j(r)(Vector2.zero)end end
function q:SetText(r)
self._ui.Text=aq(r)end
function q:SetVisible(r)
self._ui.Visible=r end
function q:SetIcon(r)
if self.IconImage then
self.IconImage:Destroy()end
self.IconImage=aG(self._ui,r,nil,16,2)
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
aH(n,self._ui)
e.Scales[self._ui]=nil
self._ui:Destroy()end
local function r(s,t,u)
local v=c(s,{Name="Float",BackgroundTransparency=0,TextSize=14,RichText=true,TextTruncate=aJ.AtEnd,Text=aq(t.Text or"")})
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
ac(w,aa.Hover,{Transparency=0})
at"Hover"end)
v.MouseLeave:Connect(function()
ac(w,aa.Leave,{Transparency=bs()})end)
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
t.Size=b(ag(aD(s,14,au.GothamBold)+m*2,p(t)),35)end)
l(t)
local u=g(as(t,{Text=s,Size=d(1,0,0,34),Active=true}),{TextColor3="TextPrimary"})
local v=c("Frame",{Name="Container",BackgroundTransparency=1,AutomaticSize=aA.XY,Position=b(0,35),Size=ai(1,0)},t)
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
h[m]=n end end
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
bA()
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
if h[w]~=x then
t[w]=h[w]end end
local w={}
for x,y in pairs(s)do
if a.Painted[x]then
w[x]={a=a.Painted[x],b=y}end end
a.Painted=table.clone(s)
local x=q and q.Holder.Visible and a.OutOfSight(p)
self.ThemeMorph=bn.Heartbeat:Connect(function(y)
u+=y
if u>=l then
return o()end
if u-v<1/61 then
return end
v=u
local z=cp:GetValue(u/l,Enum.EasingStyle.Quint,Enum.EasingDirection.Out)
for A,B in pairs(t)do
local C,D=r[A],h[A]
if al(B)=="number"then
local E=B+(C-B)*z
if ak(E-D)>=j then
h[A]=E end else
local E=B:Lerp(C,z)
if ae(ak(E.R-D.R),ak(E.G-D.G),ak(E.B-D.B))>=j then
h[A]=E end end end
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
if not l and not rawget(aU,k)then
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
h.Accent,h.AccentDeep=m.Accent,m.AccentDeep
bj(true)
bA()
local o=self.Window and self.Window._W
if o and o.Customizing then
o.Customizing.Refresh()end end
function e:FactoryReset()
a.ClearPrefs()
ck()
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
local q=h[p]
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
n.Ink=(n.PaneBottom or h.PaneBottom):Lerp(ar(),o and.3 or.8)end
if k.PaneTransparency and not k.WindowClear then
n.WindowClear,n.PopupClear=ag(k.PaneTransparency*.5,.16),0 end
self:_showLook(m,nil,l)
if self.PlayerActed and not l then
a.Save(true)end
return true end
function e:GetScheme()
return table.clone(h)end
function e:SetDPIScale(k)
self.DPIScale=(tonumber(aq(k):match"[%d.]+")or 100)/100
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
am.Stop()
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
aK(bm)
aK(bw)
if a2 then
pcall(function()
a2:Destroy()end)end
if bL then
pcall(function()
bL:Destroy()end)end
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
