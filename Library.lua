-- Generated from src/ by tools/build.sh: edit src/, not this. To write a script with it, read API.md instead.
--[[
    FishyUI — liquid glass UI library by Fishy Studios
    Drop-in API replacement for deividcomsono/Obsidian

    Target : Roblox client, Luau, any executor. Also previews in Studio edit mode.
    Load   : loadstring(game:HttpGet("https://raw.githubusercontent.com/centvindisc-byte/FishyUI/main/Library.lua"))()
]]
local d,c,ag,ao,ad,as,ae,ai,af,ah,ak,aj,aq,aw,ab,al,aB,aH,bf,aJ,aK,aR,ar,av,aX,aS=UDim2.new,UDim2.fromOffset,UDim2.fromScale,UDim.new,Vector2.new,Color3.new,math.max,math.min,math.clamp,math.floor,math.abs,table.insert,Enum.TextXAlignment,task.delay,ipairs,typeof,Enum.AutomaticSize,Enum.UserInputType,ColorSequenceKeypoint.new,Enum.TextTruncate,table.clear,ColorSequence.new,tostring,Enum.Font,Enum.ScrollingDirection,Enum.ApplyStrokeMode
local function aQ(i)
local j=game:GetService(i)
return al(cloneref)=="function"and cloneref(j)or j end
local bx=aQ"GuiService"
local b5=aQ"HttpService"
local a8=aQ"Players"
local bm=aQ"RunService"
local bU=aQ"TextService"
local cm=aQ"TweenService"
local aN=aQ"UserInputService"
local bV=aQ"Workspace"
local function aY(...)
local i,j={},{...}
for k=1,#j,2 do
aj(i,NumberSequenceKeypoint.new(j[k],j[k+1]))end
return NumberSequence.new(i)end
local bn=Font.fromEnum(av.GothamBold)
local ay=Font.new(bn.Family,Enum.FontWeight.Medium)
local bW=Font.fromEnum(av.RobotoMono)
local aC={Bold=bn,Medium=ay,Mono=bW,Room=1}
local aT={Dusk={"323337 292A2E 232427 B2B5C0 AAADB8 8C8F9A D6D9E4 0E0E11 9DB3E0 7B93C8 F4F5F9 A8ABB6 060609 F1F2F6 BABDC7 9497A2","0.04 0.88 0.72 0.97 0.62 0.62",Deep="191A1D",CardFill=.66,Calm=.6},Slate={"242933 1A1E26 14171E 96A4BC 92A0B8 74829C C8D6EE 06080C 86AAD2 6A8FBB F2F6FB 98A4B8 020408 EEF2F8 B0BACA 8893A6","0.04 0.88 0.72 0.97 0.62 0.62",Deep="0F1218",CardFill=.66,Calm=.6},Sand={"353332 2A2827 222120 BEB8B0 B6B0A8 98928A E6DFD6 100F0E D6BA96 BFA079 FAF7F3 B4AEA6 080706 F5F3F0 C5C0B9 A09A92","0.04 0.88 0.72 0.97 0.62 0.62",Deep="1B1A19",CardFill=.66,Calm=.6},Amethyst={"261642 0F091B 07030F E2D2FF E8E0FF C0A6F8 DECEFF 000000 CD91FF 9D5BFF FFFFFF B2A0CD 030108 F8F6FD C0B7D8 968BB4","0.3 0.66 0.5 0.9 0.72 0.55"},Glacier={"183250 0A1526 040712 CEEAFF DEF0FF 94C6F4 C8E6FF 000814 7CD0FF 3E96EE FFFFFF 9AB8D2 01040A F4FAFF B4CCE2 809AB4","0.44 0.46 0.34 0.82 0.66 0.62",Clear=.09},Sakura={"4E1E38 1C0A18 0B040C FFD8EA FFE4F0 F6A2CC FFD2E6 0A0006 FF8EC2 E85298 FFFFFF D6AAC0 080206 FFF7FB E6C0D2 B28A9E","0.3 0.62 0.48 0.9 0.72 0.55"},Aurora={"10423E 091822 0D0618 C6FFEC D6FFF2 96CEEE BEFAE4 000808 62F2C2 26C696 FFFFFF 9ACEC0 010606 F2FFFA B0DED0 7CAA9E","0.3 0.6 0.45 0.88 0.72 0.55",Clear=.09},Onyx={"24221F 131211 0A0A09 96886E D2C4AA 968468 ECD4A4 000000 EAC278 C69646 FCF6EA ACA292 000000 F6F1E8 C0B7A8 8A8276","0.04 0.9 0.7 1 0.6 0.35"},Frost={"FCFDFF EAEFF8 D6DEEE A0AECC FFFFFF CED8EC 2E4074 2E4074 4070F0 2852D6 FFFFFF 606A84 1E2848 161A28 465068 7A8498","0.16 0.3 0.42 0.78 0.93 0.72"},Neon={"240836 0D0419 04020C FF54CC FF8CDE 5CDEFF FF7ADE 000000 48ECFF FF48C0 FFFFFF CC98E0 961496 FFF4FC DEB6E8 A27AB2","0.2 0.42 0.08 1 0.58 0.62"},Ember={"522610 1F0E08 0C0604 FFD6B2 FFE4CC F0A064 FFD0A2 080200 FF9E4A E86A28 FFFAF4 D6B092 0A0402 FFF8F0 E8C4A8 B08A6E","0.28 0.62 0.5 0.88 0.72 0.55"},Midnight={"08080A 030304 000000 484854 787882 50505A FFFFFF FFFFFF 8EA2FF 6270F2 F2F2F8 8E8E98 000000 EEEEF4 A2A2AC 666670","0.02 1 0.25 1 0.95 0.3"},Smoke={"303036 151518 08080A ECECF2 F0F0F6 B2B2BE F0F0F8 000000 EEEEF6 AAAAB8 1C1C20 AAAAB2 000000 F8F8FA C0C0C6 8C8C94","0.34 0.6 0.55 0.88 0.72 0.55",Clear=.1}}
local cD={"PaneTop PaneMid PaneBottom Rim EdgeMid EdgeLow LensTint Field Accent AccentDeep Knob Glyph Shadow TextPrimary TextSecondary TextMuted","PaneTransparency EdgeTransparency BorderTransparency SheenTransparency FieldTransparency ShadowTransparency"}
for i,j in pairs(aT)do
local k={Warning=Color3.fromRGB(255,198,112),Danger=Color3.fromRGB(255,112,132),Success=Color3.fromRGB(110,232,160)}
for l,m in ab(cD)do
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
writefile("FishyUI/"..i,al(j)=="table"and b5:JSONEncode(j)or j)end)end
function a.Save()
local i={}
for j,k in ab(a.Saved)do
i[j]={name=k.name,code=a.Encode(k.look)}end
a.Write("looks.json",{version=2,current=a.Encode(a.Current),mine=a.Current.mine==true,saved=i})end
function a.Load()
local i,j=a.Read"looks.json",nil
if not i then
local k=a.Read"theme.txt"
return if k and k~="Amethyst"and rawget(aT,k)then{base=k,paint={},set={}}else nil end
pcall(function()
local k=b5:JSONDecode(i)
j=a.Decode(k.current)
if j then
j.mine=k.mine==true end
if not k.version and k.current=="FISHY1.bAmethyst"and not j.mine then
j=nil end
aK(a.Saved)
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
local f={ViewportFill=.94,MinWindow=ad(600,400),FooterHeight=28,ResizeGrip=18,HeaderButton=32,HeaderButtons=3,SliceBaseRadius=18,GlowRingInset=28,SidebarWidth=208,SidebarInset=12,SidebarPad=4,BrandHeight=56,TabHeight=38,TabGap=4,TabRadius=10,IconX=12,IconSize=16,SubHeight=28,DrawerPadTop=2,DrawerPadBottom=6,BeadHeight=24,DragHold=.22,DragSlop=8,LiftScale=1.03,PageHeaderHeight=60,PagePadding=14,ColumnGap=12,CardPadding=12,CardRadius=12,ElementGap=8,RowHeight=30,Grip=72,TapSlop=6,PingGood=100,PingFair=200}
f.RailX=f.IconX+f.IconSize/2
f.LabelX=f.IconX+f.IconSize+12
f.HeaderReserve=14+f.HeaderButtons*f.HeaderButton+14
local ax={Grip=1400,Quick=900,Move=520,Glide=150,Give=.9}
local bX={TabLens={Height=f.TabHeight,MaxStretch=22,StretchPerSpeed=.045,Squash=5,PressX=4,PressY=2,FlareRest=.62,FlarePeak=.24},Bead={Height=f.BeadHeight,MaxStretch=9,StretchPerSpeed=.035,Squash=1,PressX=0,PressY=0},Slot={Height=f.TabHeight,MaxStretch=12,StretchPerSpeed=.04,Squash=3,PressX=0,PressY=0},ListLens={Height=28,MaxStretch=10,StretchPerSpeed=.03,Squash=3,PressX=0,PressY=0}}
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
local function by(i)
if al(i)=="function"then
return i()end
local j=aa[i]
if j==nil and a.Scheme[i]then
return by(a.Scheme[i])end
return j end
local function co(i)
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
local bg=nil
local bp={Members={}}
local bL={bp}
local function cE(i)
local j={hidden=i,stale=false,Members={}}
aj(bL,j)
return j end
setmetatable(e.Registry,{__newindex=function(i,j,k)
rawset(i,j,k)
bp.Members[j]=k end})
local g,bz,b6,bh,bY
do
local i=setmetatable({},{__index=function(i,j)
local k={}
i[j]=k
return k end})
local j={}
function bz(k)
local l=j[k]or bp
l.Members[k],j[k],i[k],e.Registry[k]=nil,nil,nil,nil end
local k=0
function b6()
for l in pairs(e.Registry)do
if l.Parent==nil then
bz(l)end end
for l in pairs(ap.Bound)do
if l.Parent==nil then
ap.Bound[l]=nil end end
for l in pairs(bo)do
if l.Parent==nil then
bo[l]=nil end end end
function g(l,m)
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
function bh(n,o,p)
local q={}
for r,s in ab(bL)do
if s.hidden or(o and s~=bp)then
s.stale=true else
for t,u in pairs(s.Members)do
if not(p and p[t])then
m(t,u,n,q)end end end end end
function bY(n)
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
local function cF()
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
local function bA()
for i,j in pairs(a.Scheme)do
local k=by(j)
e.Scheme[i],a.Synced[i]=k,k end end
bA()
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
g(l,ba[if m==bW then"Mono"elseif m==ay then"Medium"else"Bold"])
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
p=bU:GetTextSize(l,m,n,ad(4000,200)).X
if os.clock()>k then
if j>=2000 then
i,j={},0 end
i[o]=p
j+=1 end end
return math.ceil(p*a2()*aC.Room)end end
local function b7(i,j,k)
return math.ceil(bU:GetTextSize(i,j*a2(),av.GothamMedium,ad(k/aC.Room,4000)).Y)end
local function aZ(i,j)
local k=table.clone(i)
for l,m in pairs(j or{})do
k[l]=m end
return k end
local function bi()
local i=bV.CurrentCamera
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
return bx:GetGuiInset().Y end
bN=bN or ae(0,-i.AbsolutePosition.Y)
return bN end
local function bZ(i)
if al(i)=="number"then
return"rbxassetid://"..i end
if al(i)=="string"then
if i:match"^%w+://"then
return i end
if tonumber(i)then
return"rbxassetid://"..i end
return e.Icons[i]end
return nil end
local function cG(i)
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
return i.UserInputType==aH.MouseButton1 or i.UserInputType==aH.Touch end
local b_={}
local function aV(i,j,k)
local l=i.UserInputType==aH.Touch
local m,n={os.clock()},{i.Position}
local o,p
local function q()
o:Disconnect()
p:Disconnect()
b_[q]=nil end
b_[q]=true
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
local bB
do
local i=a.Shared(function()
return a.Blend(a.Current.paint.Edge and aa.EdgeMid or as(1,1,1),aa.EdgeMid,aa.EdgeLow,.4)end)
local j=a.Shared(function()
return a.Current.paint.Edge and as(1,1,1)or aa.Rim end)
function bB(k,l,m,n)
local o=g(b("ImageLabel",{Name="GlassEdge",Size=ag(1,1),BackgroundTransparency=1,Image="rbxassetid://108437916503362",ScaleType=Enum.ScaleType.Slice,SliceCenter=Rect.new(50,50,78,78),SliceScale=ae(l,1)/f.SliceBaseRadius,ImageTransparency=m,ZIndex=n},k),{ImageColor3=j})
g(b("UIGradient",{Rotation=104,Transparency=aY(0,0,.50,.30,1,.08)},o),{Color=i})
return o end end
local function bC(i,j,k,l)
local m=g(b("ImageLabel",{Name="Shadow",AnchorPoint=ad(.5,.5),Position=ag(.5,.5),Size=d(1,j*2,1,j*2),BackgroundTransparency=1,Image="rbxassetid://99623734860368",ScaleType=Enum.ScaleType.Slice,SliceCenter=Rect.new(50,50,78,78),SliceScale=j/f.GlowRingInset,ZIndex=l},i),{ImageColor3="Shadow"})
if al(k)=="number"then
m.ImageTransparency=k else
g(m,{ImageTransparency=k})end
return m end
local function bD()
local i=aa.PaneMid
return af((i.R*.3+i.G*.6+i.B*.1-.35)/.3,0,1)end
local function bj(i)
local j,k=a.Painted.Popups,a.Painted.Window
if j then
return a.Sample(j.Stops,i)end
local l=if k and#k.Stops>1 then.3 else 1
local m=aa.LensTint
local n=(1-bD())*(.2+.8*af((ae(aa.Rim.R,aa.Rim.G,aa.Rim.B)-.58)/.42,0,1))*(1-.7*aa.Calm)
local o=as(m.R*.54,m.G*.56,m.B*(.76-.2*aa.Calm))
local p,q=aa.PaneMid:Lerp(aa.PaneTop,l):Lerp(o,.42*n),aa.PaneMid:Lerp(o,.3*n)
local r=aa.PaneMid:Lerp(aa.PaneBottom,l):Lerp(o,.2*n):Lerp(aa.AccentDeep,.08)
if i<.5 then
return p:Lerp(q,i*2)end
return q:Lerp(r,i*2-1)end
local b0=a.Shared(function()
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
g(i,{BackgroundTransparency=l and"WindowClear"or"PopupClear"})
local m=an(i,j)
local n=g(b("UIGradient",{Rotation=115},i),l and a6("Window",115,a.WindowColor)or a6("Popups",90,b0))
if l then
g(n,{Transparency=function()
return aY(0,.05*(1-aa.Calm),1,.08*(1-aa.Calm))end})end
local o=g(ap.Border(i),{Color="Rim",Transparency="BorderTransparency"})
b("UIGradient",{Rotation=110,Transparency=aY(0,0,.45,.72,1,.4)},o)
local p=g(b("Frame",{Name="Specular",AnchorPoint=ad(.5,0),Position=d(.5,0,0,1),Size=d(1,-j*4,0,1),BackgroundColor3=as(1,1,1),ZIndex=k-1},i),{BackgroundTransparency=function()
return 1-.65*(1-aa.Calm)end})
b("UIGradient",{Transparency=aY(0,1,.5,0,1,1)},p)
local q=g(bB(i,j,nil,k),{ImageTransparency="EdgeTransparency"})
return{Corner=m,Border=o,Specular=p,Edge=q}end
local bs=ca
local cb={}
local function cs(i)
cb[i]=cb[i]or a.Shared(function()
return a.Painted[i]and as(1,1,1)or aa.Deep end)
return cb[i]end
local ct=a.Shared(function()
return.5+.28*ae(bD(),aa.Field.G)end)
local function cH()
local i=not a.Painted.Window and ae(bD(),af(aa.Field.G*2-1,0,1))or 0
return aa.Glyph:Lerp(aa.Deep,.4*(1-i))end
local bQ=a.Shared(function()
return if a.Current.paint.Borders then aa.Rim else aa.Rim:Lerp(aa.LensTint,ae(bD(),.85))end)
local bk,bb,bE,a_=1,2,3,4
local function bR(i,j)
local k={t=-1}
k.Clip=b("Frame",{Name="Join",BackgroundTransparency=1,ClipsDescendants=true,Visible=false,ZIndex=j},i)
k.Ring=b("Frame",{BackgroundTransparency=1,AnchorPoint=ad(.5,.5)},k.Clip)
local function l(m,n)
local o=b("Frame",{BackgroundTransparency=1,Position=c(n,n),Size=d(1,-n*2,1,-n*2),ZIndex=m},k.Ring)
b("UICorner",{CornerRadius=ao(.5,0)},o)
return b("UIStroke",{},o)end
k.GlassStroke,k.RimStroke=l(1,0),l(2,1)
g(k.RimStroke,{Color="Rim",Transparency=br})
g(k.GlassStroke,{Color=function()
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
local bF
do
local i=a.Shared(function()
return 1-aa.CardFill end)
local j=a.Shared(function()
return a.Current.paint.Borders and.4 or.68+aa.BorderTransparency*.3 end)
function bF(k,l)
g(k,{BackgroundColor3=cs"Cards",BackgroundTransparency=i})
ap.Corner(k,l,"CardCorner",12)
g(b("UIGradient",{},k),a6("Cards",90))
return g(ap.Border(k),{Color="Rim",Transparency=j})end end
local a7
do
local function i(j)
local function k()
return not j and a.Painted.Fields end
return{BackgroundColor3=a.Shared(function()
return k()and as(1,1,1)or aa.Field end),BackgroundTransparency=a.Shared(function()
if k()then
return.12 end
return ai(aa.FieldTransparency,.5+.4*ae(bD(),aa.Field.G))end)}end
local j,k=i(true),i(false)
function a7(l,m,n)
g(l,n and j or k)
ap.Corner(l,m,"ButtonCorner",9)
local o=b("UIGradient",{Transparency=aY(0,0,1,.35),Rotation=90},l)
if not n then
g(o,a6("Fields",90))end
return g(ap.Border(l,.78),{Color=bQ})end end
local function cu(i,j,k,l)
local m=e.Registry[i].BackgroundTransparency
local function n()
local o=m()
return k.Disabled and o+(1-o)*.5 or o end
g(i,{BackgroundTransparency=n})
return function()
l.TextTransparency=k.Disabled and.5 or 0
i.BackgroundTransparency=n()
ac(j,h.Now,{Transparency=k.Disabled and.9 or.78})end end
local function cc(i,j,k,l)
local m=b("Frame",{Name="Fill",BackgroundColor3=as(1,1,1),ZIndex=j},i)
g(b("UIGradient",{},m),{Color=k,Rotation=function()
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
local o=g(b("Frame",{Name="Knob",AnchorPoint=ad(.5,.5),Size=c(l,l),ZIndex=n},k),{BackgroundColor3=i})
if m then
an(o,m)end
g(b("UIStroke",{Transparency=.65},o),{Color=j})
return o end end
local cd=a.Shared(function()
if a.Painted.Tabs then
return.25 end
return if a.Painted.Accent or a.Painted.Window then.62 else.62+.04*math.ceil(ae(0,a.Luminance(aa.Accent)-.5)*12.5)end)
local function bc(i,j,k,l,m)
local n=g(b("Frame",{Name="Lens",AnchorPoint=ad(.5,.5),Position=ag(.5,.5),Size=ag(1,1),BackgroundColor3=as(1,1,1),ZIndex=k},i),{BackgroundTransparency=cd})
an(n,j)
g(b("UIGradient",{Transparency=NumberSequence.new(0,m and 0 or.63)},n),a6("Tabs",0,a5))
if l then
g(b("UIStroke",{ApplyStrokeMode=aS.Border,Transparency=.6},n),{Color="Accent"})end
return n end
local function bG(i,j,k,l,m)
local n=b("Frame",{Name="Tile",AnchorPoint=ad(.5,.5),Size=c(k,l),BackgroundColor3=as(1,1,1),ZIndex=j},i)
an(n,m or 8)
g(b("UIGradient",{Rotation=45},n),{Color=a5})
return n end
local function cI(i,j)
local k=ae(i.AbsoluteSize.X,i.AbsoluteSize.Y)
local l=g(b("Frame",{Name="Pulse",AnchorPoint=ad(.5,.5),Position=ag(.5,.5),Size=c(0,0),BackgroundTransparency=.72,ZIndex=j or 5},i),{BackgroundColor3="Accent"})
an(l,999)
ac(l,h.Move,{Size=c(k*1.3,k*1.3),BackgroundTransparency=1})
aw(h.Move.Time,function()
l:Destroy()end)end
local function ce(i,j,k)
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
local function cJ(i,j)
local k=b("TextButton",{Name="Close",BackgroundTransparency=1,AnchorPoint=ad(1,0),Position=d(1,-12,0,10),Size=c(18,18),ZIndex=30},i)
local l=g(b("Frame",{Size=ag(1,1),BackgroundTransparency=.9,ZIndex=30},k),{BackgroundColor3="LensTint"})
an(l,6)
local m=g(b("Frame",{AnchorPoint=ad(.5,.5),Position=ag(.5,.5),Size=c(9,2),ZIndex=31},k),{BackgroundColor3="TextSecondary"})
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
local function bH(i,j,k,l)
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
if i<=f.PingGood then
return 3 end
if i<=f.PingFair then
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
local aI={TabOrder={},Folds={},FontFamily="Gotham",Pill="",SoundEnabled=true,SoundVolume=.6}
local function bt()
a.Write("setup.json",aI)end
function a.LoadPrefs()
pcall(function()
for i,j in pairs(b5:JSONDecode(a.Read"setup.json"))do
if al(j)==al(aI[i])then
aI[i]=j end end end)end
function a.ClearPrefs()
aI.FontFamily,aI.Pill,aI.SoundEnabled,aI.SoundVolume,aI.TabOrder,aI.Folds="Gotham","",true,.6,{},{}
if al(delfile)~="function"then
return bt()end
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
return bU:GetFamilyInfoAsync(i.Family)end)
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
local function b1()
local i=a.Current
local j=a.Fonts[i.font or aI.FontFamily]or a.Families[1]
local k=i.set.Weight or 500
local l=ai(900,k+200)
local m=j.Name..k
e.FontFamily=j.Name
if aC.Id==m then
return false end
aC.Id=m
aC.Bold,aC.Medium=a.Face(j,l),a.Face(j,k)
aC.Mono=if j.Name=="Mono"then aC.Bold else bW
aC.Room=(j.Room or 1)*(1+ae(0,l-700)/200*.08)
e.Scheme.Font,a.Synced.Font=aC.Bold,aC.Bold
return true end
function e:SetFontFamily(i)
local j=a.Current
if j.font and not self:_mayRestyle()then
return true end
aI.FontFamily=(a.Fonts[i]or a.Families[1]).Name
bt()
if j.font then
j.font=nil
a.Save()end
if b1()then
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
local M=bC(I,20,"ShadowTransparency",0)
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
local aF=false
for aG=1,4 do
local aL=V[aG]-T[aG]
if ak(aL)>.12 or ak(U[aG])>3 then
T[aG],U[aG]=am.Solve(T[aG],U[aG],V[aG],W and aG%2==0 and ax.Move or ax.Quick,1,Z)
aF=true else
T[aG],U[aG]=V[aG],0 end end
return aF and(W or ak(T[P]-A)>3)end
function Y:Render()
local Z,_=ah(T[1]+.5),ah(T[2]+.5)
local aA,aF=ae(Z+2,ah(T[3]+.5)),ae(_+1,ah(T[4]+.5))
local aG,aL=aA-Z,aF-_
local aW=ak((t and aF or _)-A)
local a0=W and ai(28,aG*.34)*af(1.3-2*aL/p,0,1)or 0
local a1=ah(ai(ae(s,a0),aG/2,ae(aL,4))+.5)
local a4=z and ah(a1*af(1-aW/6,0,1)+.5)or 0
local bd=t and _ or _-a4
O(m,"Position",c(Z+J,bd+K))
O(m,"Size",c(aG,aL+a4))
O(r,"CornerRadius",ao(0,a1))
local be=ah(af(1-ak(T[P]-A)/R,0,1)*18+.5)
O(L,"Position",c(0,w[2]-bd-B*be))
O(L,"Size",c(q and o or aG,S))
O(L,"Visible",aL>26)
O(M,"Position",c(Z-20+J,bd-20+K))
O(M,"Size",c(aG+40,aL+a4+40))
for bl,bu in ab(N)do
local bv=if bl==2 then y.X-aA else Z-x.X
local bw=ah(af(ai(bv,aL*.5,k*(1-aW/4)),0,k)+.5)
bu.Place(O,t and bE or bk,(bl==2)~=t,bw,Z+J,_+K,aA+J,aF+K,t and 4000 or aL+a4)end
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
local cw,cx,aL,cf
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
return as(1,1,1):Lerp(w,aa.Calm)end
function cw()
return t"Toggles"end
function cx()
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
local E=g(b("ImageLabel",{Name="Pixels",BackgroundTransparency=1,Image=D,ImageRectOffset=ad(A,0),ImageRectSize=ad(y*l/z,l),Size=c(y,z),ZIndex=x},w),C)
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
if I and aN:GetLastInputType()==aH.Touch then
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
aI.SoundEnabled=self.SoundEnabled
bt()end
function e:SetSoundVolume(p)
self.SoundVolume=af(tonumber(p)or.6,0,1)
aI.SoundVolume=self.SoundVolume
bt()end
function e:PlaySound(p)
au(p)end
function ch()
e.SoundEnabled=aI.SoundEnabled~=false
e.SoundVolume=tonumber(aI.SoundVolume)or.6 end end
local a4,bd,bI,aF,b2,cy,cz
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
local p=bZ(n)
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
if al(t)=="function"or al(t)=="string"and s~="Name"and by(t)then
g(r,{[s]=t})else
r[s]=t end end
r.Parent=q or r.Parent
return r end
function aF(n,o,p,q,r)
local s=bI(o,p)
return s and e:CreateIcon(s,{Name="Icon",AnchorPoint=ad(.5,.5),Size=c(q,q),ZIndex=r},false,n)end
function b2(n,o,p)
local q=aF(n,"chevron-down",nil,15,o)
if not q then
local r,s=cv(n,o)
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
aw(h.Press.Time,function()
w()
if v~=s then
return end
ac(q,h.Move,{Size=c(15,15)})end)end,q,{q},"ImageColor3"end
function cy(n,o)
local p=aF(n,"check",nil,14,o)
if p then
p.Position,p.ImageTransparency=ag(.5,.5),1
g(p,{ImageColor3=aO})
return function(q,r)
if r then
p.ImageTransparency=q and 0 or 1 else
ac(p,h.Hover,{ImageTransparency=q and 0 or 1})end end end
local q=b("Frame",{Name="Check",AnchorPoint=ad(.5,.5),Position=ag(.5,.5),BackgroundTransparency=1,Size=c(12,12),ZIndex=o},n)
local function r(s,t,u)
local v=g(b("Frame",{AnchorPoint=ad(.5,.5),Position=c(s,t),Size=c(0,2),Rotation=u,ZIndex=o},q),{BackgroundColor3=aO})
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
g(s,{[r and"ImageColor3"or"BackgroundColor3"]=p})
return function(t,u,v,w,x)
q(s,"Visible",u>0)
q(s,"Position",c(0,t))
q(s,"Size",c(u*(w+2)/v-2,4))
if r then
q(s,"ImageRectSize",ad((u*bd-2)*2,8))end
q(s,r and"ImageTransparency"or"BackgroundTransparency",x)end end
function cz(n,o,p)
local q,r=a4*bd,aM()
local s=b("Frame",{Name="Fuse",BackgroundTransparency=1,Size=c(q,4),ZIndex=p},n)
local t,u=a.Bar(s,p,"TextMuted",r),a.Bar(s,p,function()
return o end,r)
t(0,a4,a4,q-2,.78)
return s,function(v)
u(0,v,a4,q-2,0)end end end
local bu,aW,bJ,ci,aA,be,a0,bT,cj,cA,b3,ck,bv,aG
do
bu={}
function aG(i,j)
local k=i and table.find(i,j)
if k then
table.remove(i,k)end end
aW={}
aW.__index=aW
local i={Frame=true,Card=true,Container=true,Instance=true,Holder=true,Page=true,Scroller=true,Sides=true,Button=true,Label=true,TextLabel=true,ImageLabel=true,VideoFrame=true,ViewportFrame=true}
local j={}
function bJ(k)
local l=setmetatable({W=k,Built=false,Queue={},Tracks={},Scope=cE(true)},aW)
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
bY(self.Scope)
self:CatchUp()end
function aW:Drop()
self.Built,self.Scope.hidden=true,true
aG(bL,self.Scope)
for o in pairs(table.clone(self.Scope.Members))do
bz(o)end end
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
aj(self.Elements,q)end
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
aG(self.List,self)
aG(e.DependencyBoxes,self)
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
a0(s,f.ElementGap)
s.Parent,self.Frame,self.Container=r,s,s end
local u=g(b("ScrollingFrame",{BackgroundTransparency=1,LayoutOrder=3,CanvasSize=d(),AutomaticCanvasSize=aB.Y,ScrollBarThickness=3,ScrollBarImageTransparency=.6,ScrollingDirection=aX.Y},s.Parent),{ScrollBarImageColor3="Glyph"})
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
function bv(q,r)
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
aG(self.Parent.Addons or self.Parent.Elements,self)
if q and r==nil then
aG(q,self)elseif q and q[r]==self then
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
function cj(r,s,t)
local u=b("Frame",{Name="Row",BackgroundTransparency=1,Size=d(1,0,0,t and ae(22,t+9)or f.RowHeight),LayoutOrder=s})
local v=g(at(u,{Name="Label",FontFace=ay,TextSize=t or 13,RichText=true,Size=d(1,-10,1,0),ZIndex=2}),{TextColor3="TextSecondary"})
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
local w,x=aF(v,u,t,16,3),13
if w then
w.Position,x=d(0,8,.5,0),24
g(w,{ImageColor3="Accent"})else
local y=g(b("Frame",{AnchorPoint=ad(0,.5),Position=ag(0,.5),Size=c(4,13),ZIndex=3},v),{BackgroundColor3="Accent"})
an(y,2)end
local y=g(at(v,{Text=t,TextSize=14,Position=c(x,0),Size=d(1,-x,1,0),ZIndex=3}),{TextColor3="TextPrimary"})
return v,y end
local function s(t,u,v,w)
local x=b("Frame",{Name=u,Size=d(1,0,0,0),AutomaticSize=aB.Y,LayoutOrder=v},t)
if w then
x.BackgroundTransparency=1 else
bF(x,f.CardRadius)
b("UIPadding",{PaddingTop=ao(0,f.CardPadding),PaddingBottom=ao(0,f.CardPadding),PaddingLeft=ao(0,f.CardPadding),PaddingRight=ao(0,f.CardPadding)},x)end
a0(x,9)
return x,x end
aA.NewCard=s
function cA(t,u,v,w,x,y)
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
if E and aI.Folds[C]~=nil then
z.Collapsed=aI.Folds[C]end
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
F=F or g(at(self.Frame,{FontFace=ay,TextSize=12,TextWrapped=true,TextTruncate=aJ.None,Size=ag(1,0),AutomaticSize=aB.Y,LayoutOrder=0}),{TextColor3="TextMuted"})
F.Text,F.Visible=self.Description or"",self.Description~=nil end)end
z:Mount(function()
local G,H=s(nil,"Groupbox_"..A,w)
local I,J=r(H,A,x.IconName or x.Icon)
local K
if E then
J.Size-=c(22,0)
local L
K,L=b2(I,3,"TextMuted")
L.Position=d(1,-7,.5,0)end
local L=b("Frame",{Name="Content",BackgroundTransparency=1,Size=d(1,0,0,0),AutomaticSize=aB.Y,LayoutOrder=3},H)
a0(L,f.ElementGap)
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
local Q=b("TextButton",{Name="Fold",BackgroundTransparency=1,Position=c(-f.CardPadding,-f.CardPadding),Size=d(1,f.CardPadding*2,1,f.CardPadding+6),ZIndex=4},I)
Q.MouseButton1Click:Connect(function()
z:SetCollapsed(not z.Collapsed)
aI.Folds[C]=if z.Collapsed==B then nil else z.Collapsed
bt()
au(z.Collapsed and"ToggleOff"or"ToggleOn")end)end
G.Parent=v()end)
if x.Description then
z:SetDescription(x.Description)end
if x.MaxHeight then
z:SetMaxHeight(x.MaxHeight)end
if x.Visible==false then
z:Hide()end
return z end
function b3(t,u,v,w,x,y)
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
A=b("Frame",{Name="Segments",Size=d(1,0,0,f.RowHeight),LayoutOrder=1},B)
a7(A,9)
C=b("Frame",{Name="Lens",BackgroundTransparency=1,Position=d(0,0,0,3),Size=d(0,0,1,-6),ZIndex=3},A)
D=bH(C,bc(C,7,3,false,true),{Axis="X",Width=0,MaxStretch=16,StretchPerSpeed=.04,Squash=2,PressX=0,PressY=0})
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
a0(N,f.ElementGap)
L:View(N,N)
L.Button=b("TextButton",{Name=M,BackgroundTransparency=1,ZIndex=4},A)
if not L.Visible then
L.Button.Visible=false end
local function O()
return z.ActiveTab==L and aa.TextPrimary or aa.TextMuted end
L.Label=g(at(L.Button,{Text=I,TextSize=12,TextXAlignment=aq.Center,Position=c(4,0),Size=d(1,-8,1,0),ZIndex=5}),{TextColor3=O})
L.Sign=J and aF(L.Button,J,nil,14,5)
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
function aA:AddTabbox(t)
local u=b3(self.W,self.Host,function()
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
u:Hold(x)
x:Update()
aj(e.DependencyBoxes,x)
return x end
function aA:AddDependencyBox()
local u=self:NextOrder()
return t(self,function()
local v=b("Frame",{Name="DependencyBox",BackgroundTransparency=1,Size=d(1,0,0,0),AutomaticSize=aB.Y,LayoutOrder=u},self.Frame)
a0(v,f.ElementGap)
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
A=g(at(nil,{Name="Label",Text=x.Text,FontFace=ay,TextSize=z,RichText=true,TextWrapped=true,TextTruncate=aJ.None,TextYAlignment=Enum.TextYAlignment.Top,Size=d(1,0,0,0),AutomaticSize=aB.Y,LineHeight=1.15,LayoutOrder=y}),{TextColor3="TextSecondary"})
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
N={Name=g(at(J,{Name="Name",FontFace=ay,TextSize=13}),{TextColor3="TextSecondary"}),Value=g(at(J,{Name="Value",TextSize=13,TextXAlignment=aq.Right,TextTruncate=aJ.None}),{TextColor3="TextPrimary"})}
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
K=K or g(at(J,{Name="Title",FontFace=ay,TextSize=12,Size=d(1,0,0,16)}),{TextColor3="TextMuted"})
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
g(at(y,{Text=w,FontFace=ay,TextSize=12,TextXAlignment=aq.Center,Size=ag(1,1),ZIndex=3}),{TextColor3="TextMuted"})end
for A=0,1 do
local B=g(b("Frame",{AnchorPoint=ad(A,.5),Position=d(A,0,.5,0),Size=d(.5,-z,0,1),BackgroundTransparency=.55},y),{BackgroundColor3="Rim"})
b("UIGradient",{Rotation=A==0 and 0 or 180,Transparency=aY(0,1,1,.3)},B)end
if w then
return y end
local A=g(b("Frame",{AnchorPoint=ad(.5,.5),Position=ag(.5,.5),Size=c(4,4),BackgroundTransparency=.15},y),{BackgroundColor3="Accent"})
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
K=aF(F.Holder,F.Icon,nil,15,4)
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
g(b("UIGradient",{Transparency=aY(0,0,1,.2)},N),a6("Buttons",90))
I=g(ap.Border(N),{Color=F.Risky and"Danger"or"Rim"})
H=g(at(N,{Text=F.Text,TextSize=13,TextXAlignment=aq.Center,Size=d(1,-12,1,0),Position=c(6,0),ZIndex=4}),{TextColor3=function()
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
cI(N,3)
au(F.Risky and"Close"or"Press")
if F.DoubleClick and not D.Confirm and not J then
local Y={}
J=Y
H.Text="Click again to confirm"
ac(H,h.Hover,{TextColor3=aa.Warning})
U=U or g(b("Frame",{Name="Fuse",AnchorPoint=ad(.5,1),Position=d(.5,0,1,0),ZIndex=4},N),{BackgroundColor3="Warning"})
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
aG(A,F)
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
bu.Settings=function(i,j,k)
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
q=g(b("TextButton",{Name="Gear",BackgroundTransparency=.84,TextSize=12,Size=c(24,24),LayoutOrder=700,ZIndex=5},j:_strip()),{BackgroundColor3="LensTint",TextColor3="TextSecondary",FontFace=ba.Bold.FontFace})
an(q,7)
g(b("UIStroke",{ApplyStrokeMode=aS.Border,Transparency=.55},q),{Color="Rim"})
r=aF(q,"settings",nil,15,5)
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
s=b("ScrollingFrame",{Name="Content",BackgroundTransparency=1,CanvasSize=d(),ScrollBarThickness=2,ScrollingDirection=aX.Y,ZIndex=2},n.Overlay)
g(s,{ScrollBarImageColor3="Accent"})
b("UIPadding",{PaddingTop=ao(0,12),PaddingLeft=ao(0,12),PaddingRight=ao(0,12)},s)
t=a0(s,f.ElementGap)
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
bY(o.Scope)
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
aG(j.Addons,p)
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
local s=g(b("Frame",{Name="Switch",Size=c(j,k),LayoutOrder=1000,ZIndex=3}),{BackgroundColor3="Field",BackgroundTransparency=ct})
ap.Corner(s,n,"SwitchCorner",n)
local t=g(b("UIStroke",{},s),{Color=bQ})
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
x=cf(v,5,cw,.1)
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
J=cH()elseif not a.Current.paint.Knobs and aa.Knob.G<=.5 then
J=as(1,1,1)end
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
T=M.UserInputType==aH.Touch and s:FindFirstAncestorWhichIsA"ScrollingFrame"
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
local z=cy(t,5)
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
g(y.Label,{TextColor3=B})
z=if w then q(y,v)else p(y,v)
local D=g(b("TextButton",{Name="Hitbox",AnchorPoint=ad(.5,.5),Position=ag(.5,.5),Size=d(1,8,1,6),BackgroundTransparency=1,ZIndex=1},y.Row),{BackgroundColor3="LensTint"})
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
bv(v)end
function v:SetText(D)
v.Text=D
if y then
y.Label.Text=D end end
return v end
function aA:AddCheckbox(r,s)
return self:AddToggle(r,aZ(s or{},{Checkbox=true}))end end
local b4
do
local function i()
return ap.Get("SliderHeight",20)end
local function j()
return ah(i()/2)end
function b4(k)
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
local B=g(at(u,{Name="Label",Text=n.Text,FontFace=ay,TextSize=13,Size=t and d(0,x,1,0)or d(1,-z,0,18),ZIndex=2}),{TextColor3="TextSecondary"})
local C=g(at(u,{Name="Value",TextSize=12,FontFace=bn,TextTruncate=aJ.None,TextXAlignment=aq.Right,AnchorPoint=ad(1,t and.5 or 0),Position=t and d(1,0,.5,0)or d(1,0,0,0),ZIndex=2}),{TextColor3="TextPrimary"})
local D=g(b("Frame",{Name="Tube",AnchorPoint=ad(0,t and.5 or 1),Position=t and d(0,x,.5,0)or d(0,0,1,0),Size=d(1,-x-y,0,v),ZIndex=2},u),{BackgroundColor3="Field",BackgroundTransparency=ct})
ap.Bind(b("UICorner",{},D),b4)
g(b("UIStroke",{Transparency=.78},D),{Color=bQ})
local E=a.Lit(n,cF)
local F=cc(D,3,E,"Sliders")
ap.Bind(b("UICorner",{},F),b4)
local G=cf(F,4,cx,.1)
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
K(C,"Size",c(O,18))
if I then
I.Text=Q
K(I,"Size",c(O+12,20))end end
local function Q(R)
if not I then
if not R then
return end
I=g(at(D,{Name="Bubble",Text=N,TextSize=11,TextTruncate=aJ.None,TextXAlignment=aq.Center,AnchorPoint=ad(.5,1),Size=c(O+12,20),BackgroundTransparency=0,ZIndex=8}),{BackgroundColor3="Accent",TextColor3=aO})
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
local bl,bw=0,0
local bK,cl=0,0
local cB=0
local function cC()
local cK=w+4
local cL=ah(cK*(1-X)+.5)
K(F,"Size",d(X,cL,1,0))
G:Fit(X*cB+cL,v)
local cM=ai(4,ak(Y)/160)
local cN=(X>.5 and 1 or-1)*bK-math.sign(Y)*cM/2
K(H,"Position",d(X,cL-cK/2+cN,.5,0))
K(H,"Size",c(w+bl*3+cM-bK*2,v-4+bl*2-cM*.3+bK))
if I then
K(I,"Position",d(X,cL-cK/2,0,-5))end
for cO,cP in ab(L)do
local cQ=cP.Pct<=X+.001
cP.Lit=cQ
S(cP.Frame,"BackgroundColor3",cQ and aa.Knob or aa.Glyph)
S(cP.Frame,"BackgroundTransparency",cQ and 1 or.6)end end
s:Track(D,function(cK)
cB=cK
return cC end)
local cK
if t then
s:Track(u,function(cL)
cK=function()
local cM=ah(af(cL-y-52,0,x))
K(B,"Size",d(0,ae(0,cM-8),1,0))
K(D,"Position",d(0,cM,.5,0))
D.Size=d(1,-cM-y,0,v)end
return cK end,true)end
local function cL()
A()
if cK then
cK()elseif not t then
K(B,"Size",d(1,-z,0,18))end end
local cM=v
local cN=aC.Room*a2()
ap.Bind(u,function()
v,w=i(),j()
u.Size=d(1,0,0,t and ae(f.RowHeight,v)or 22+v)
if cN~=aC.Room*a2()then
cN=aC.Room*a2()
cL()
local cO=N
if cO then
N=nil
P(cO)end end
if v==cM then
return end
cM=v
D.Size=d(1,D.Size.X.Offset,0,v)
M()
cC()end)
local function cO(cP)
if n.Max==n.Min then
return 0 end
return af((cP-n.Min)/(n.Max-n.Min),0,1)end
X=cO(n.Value)
local function cP(cQ)
if not W then
return cQ end
local cR=cQ*W
local cS=ah(cR+.5)
local cT=(cR-cS)*2
return(cS+math.sign(cT)*ak(cT)^2.2/2)/W end
local cQ={Whole=true}
function cQ:Step(cR)
local cS=ae(1,cB-w-4)
local cT,cU=cO(n.Value),0
if V then
cT=cP(af(V,0,1))
Z+=((cT-X+_)*cS/cR-Z)*(1-math.exp(-cR/.04))
_,a1=am.Solve(_,a1,0,ax.Grip,1,cR)
X,Y=cT+_,Z+a1*cS
cU=ai(1,ae(-V,V-1,0)*cS/40)else
local cV
X,cV=am.Solve(X,Y/cS,cT,ax.Move,ax.Give,cR)
Y=cV*cS
if X<0 or X>1 then
X,cl,Y=af(X,0,1),cl+ai(8,ak(Y)/40),0 end end
local cV=U and 1 or T and.4 or 0
bl,bw=am.Solve(bl,bw,cV,U and ax.Quick or ax.Move,ax.Give,cR)
bK,cl=am.Solve(bK,cl,cU,ax.Quick,ax.Give,cR)
if ak(X-cT)*cS>.15 or ak(Y)>3 or ak(a1)*cS>3 or ak(bl-cV)+ak(bK-cU)>.02 or ak(bw)+ak(cl)>.4 then
return true end
X,Y,_,a1,bl,bw,bK,cl=cT,0,0,0,cV,0,cU,0
return false end
function cQ:Render()
G.drive=U and 3+ai(15,ak(Y)/40)or nil
cC()end
local cR=0
local function cS(cT)
local cU,cV=D.AbsolutePosition.X,D.AbsoluteSize.X
if cV<=0 then
return end
local cW=(w+4)/2*r.Scale.Scale
local cX=V
V=(cT-cR-cU-cW)/ae(1,cV-cW*2)
if cX and(V>=1 and cX<1 or V<=0 and cX>0)then
cl+=ai(8,ak(Y)/40)
au"End"end
task.spawn(n.SetValue,n,n.Min+(n.Max-n.Min)*af(V,0,1))
am.Wake(cQ)end
local function cT(cU,cV)
local cW=ah((n.Max-n.Min)*10^n.Rounding+.5)
W=cW>=1 and cB/cW>=10 and cW or nil
local cX=X
V,Z=X,0
cR=cU-D.AbsolutePosition.X-((w+4)/2+X*(cB-w-4))*r.Scale.Scale
if not cV then
cR=0
cS(cU)end
_,a1=cX-cP(af(V,0,1)),cV and 0 or Y/ae(1,cB-w-4)end
local function cU(cV)
U=cV
au(cV and"Press"or"ToggleOff")
G:Hold(cV)
Q(cV)
am.Wake(cQ)end
R.MouseEnter:Connect(function()
if not n.Disabled then
T=true
G:Hover(true)
au"Hover"
am.Wake(cQ)end
n:_tip(R)end)
R.MouseLeave:Connect(function()
T=false
G:Hover(false)
am.Wake(cQ)
r:HideTooltip(R)end)
R.InputBegan:Connect(function(cV)
if not aP(cV)or n.Disabled or U then
return end
local cW=cV.UserInputType==aH.Touch
local cX,cY=cV.Position,nil
local cZ=D.AbsolutePosition.X+((w+4)/2+X*(cB-w-4))*r.Scale.Scale
local c_=ak(cX.X-cZ)<=(w/2+(cW and 14 or 3))*r.Scale.Scale
local function c0(c1)
cY=cW and R:FindFirstAncestorWhichIsA"ScrollingFrame"
if cY then
cY.ScrollingEnabled=false end
cU(true)
cT(c1,c_)end
if c_ or not cW then
c0(cX.X)end
local c1=false
aV(cV,function(c2)
if n.Disabled then
return end
if not U and not c1 then
local c3,c4=ak(c2.X-cX.X),ak(c2.Y-cX.Y)
if ae(c3,c4)<8 then
return end
c1=c4>c3
if not c1 then
c0(c2.X)end end
if U then
cS(c2.X)end end,function(c2,c3)
if not U then
if c1 or c3 or n.Disabled then
return end
c0(cX.X)end
if cY then
cY.ScrollingEnabled=true end
V,_,a1=nil,0,0
Y=af(c2.X/r.Scale.Scale*.3,-160,160)
cU(false)end)end)
local cV
local cW=b("TextButton",{Name="Type",BackgroundTransparency=1,AnchorPoint=ad(1,1),Position=d(1,4,1,0),Size=d(1,12,1,3),ZIndex=11},C)
cW.MouseButton1Click:Connect(function()
if n.Disabled or cV or o.AllowRightClickInput==false then
return end
cV=b("TextBox",{Name="Number",BackgroundTransparency=1,TextXAlignment=aq.Right,TextSize=12*a2(),FontFace=aC.Bold,TextColor3=bq(),Text=string.format("%."..n.Rounding.."f",n.Value),ClearTextOnFocus=false,AnchorPoint=C.AnchorPoint,Position=C.Position,Size=c(ae(t and y-10 or 64,O),18),ZIndex=12},u)
b("Frame",{BackgroundColor3=bq(),AnchorPoint=ad(1,1),Position=ag(1,1),Size=c(ae(28,O),1),ZIndex=12},cV)
C.Visible=false
cV.FocusLost:Connect(function()
local cX=not n.Disabled and(tonumber(cV.Text)or tonumber((cV.Text:gsub("[^%d%.%-]",""))))
cV:Destroy()
cV,C.Visible=nil,true
if cX then
task.spawn(n.SetValue,n,cX)end end)
cV:CaptureFocus()
cV.CursorPosition,cV.SelectionStart=#cV.Text+1,1 end)
local cX={Holder=u,Label=B,Refit=cL}
function cX.range()
cL()
M()
cC()end
function cX.show(cY)
P(q(n.Value))
if V then
return end
if cY then
if X~=cO(n.Value)then
am.Wake(cQ)end else
X,Y=cO(n.Value),0
cC()end end
function cX.changed(cY)
if cY then
G:Wake(1.2)end
if U then
au("Tick",.9+.25*cO(n.Value))end end
function cX.disable(cY)
B.TextTransparency=cY and.5 or 0
C.TextTransparency=cY and.5 or 0
F:FindFirstChildOfClass"UIGradient".Color=E()
F.BackgroundTransparency=cY and.6 or 0
G:Show(not cY,true)
H.BackgroundTransparency=cY and.3 or 0 end
return cX end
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
T=ae(T,ai(320,aD(V.Plain,13,av.GothamMedium)*1.05+62+S))end end
local U,V,W=p:ToLocal(z.AbsolutePosition),z.AbsoluteSize/p.Scale.Scale,p.Holder.Size
local X=U.X+V.X
local Y=U.X+T>W.X.Offset-f.PagePadding
if Y and X-T<f.PagePadding then
T=x.AbsoluteSize.X/p.Scale.Scale end
T=ah(T+.5)
local Z=q.Multi and#O>1 and j or 0
local _=12+Q+Z
local a1=(ae(W.Y.Offset-U.Y-V.Y,U.Y)-15-_)//i
if a1<l then
a1=(W.Y.Offset-16-_)//i end
a1=af(a1,1,o.MaxVisibleDropdownItems or k)
local function bl(bw)
return _+af(bw,1,a1)*i end
local bw=bl(#O)
local bK=b("Frame",{Name="DropdownDrawer",Size=c(T,0),ClipsDescendants=true,ZIndex=1},nil)
bs(bK,12,40)
p:PlacePopup(bK,z,6,bw)
if Y then
bK.Position=c(X-T,bK.Position.Y.Offset)end
local cl
local cB
if P then
local cC=aF(bK,"search",nil,15,3)
if cC then
cC.Position=c(21,22)
g(cC,{ImageColor3="TextMuted"})end
g(b("Frame",{Position=c(10,Q+1),Size=d(1,-20,0,1),BackgroundTransparency=.82,ZIndex=3},bK),{BackgroundColor3="Rim"})
cB=g(b("TextBox",{BackgroundTransparency=1,Position=c(36,4),Size=d(1,-46,0,Q-2),Text="",PlaceholderText="Search",FontFace=ay,TextSize=13,TextXAlignment=aq.Left,ClearTextOnFocus=false,ZIndex=3},bK),{TextColor3="TextPrimary",PlaceholderColor3="TextMuted",FontFace=ba.Medium.FontFace})
a9(cB)end
local cC=b("ScrollingFrame",{BackgroundTransparency=1,Position=c(0,6+Q),Size=d(1,0,1,-_),CanvasSize=d(),ScrollBarThickness=2,ScrollingDirection=aX.Y,ZIndex=2},bK)
g(cC,{ScrollBarImageColor3="Accent"})
local cK=b("Frame",{BackgroundTransparency=1,Position=c(6,0),Size=d(1,-12,0,i),Visible=false,ZIndex=2},cC)
local cL=g(b("Frame",{AnchorPoint=ad(.5,.5),Position=ag(.5,.5),Size=ag(1,1),BackgroundTransparency=.92,ZIndex=2},cK),{BackgroundColor3="LensTint"})
an(cL,8)
local cM=bH(cK,cL,bX.ListLens)
local cN=co{{cL,"BackgroundTransparency"}}
cN(0)
local cO
local cP=bw-_
local cQ,cR,cS,cT={},{},{},{}
K=function()
for cU,cV in pairs(cT)do
cV()end end
local cU=q.Multi and q.DragSelect and not e.IsMobile
local function cV(cW,cX)
local cY=q.Value
local function cZ(c_)
if not M then
return end
local c0=af((c_.Y-cC.AbsolutePosition.Y+cC.CanvasPosition.Y)//(i*p.Scale.Scale)+1,1,#cR)
q.Value=table.clone(cY)
for c1=ai(cW,c0),ae(cW,c0)do
local c2=cR[c1].Key
if c2~=nil and not q.DisabledValues[c2]then
q.Value[c2]=not cY[c2]or nil end end
J()
if K then
K()end end
cZ(cX.Position)
aV(cX,cZ,L)end
local function cW(cX)
local cY=cR[cX]
local cZ=(cX-1)*i
if cY.Divider then
return aj(cQ,(a.Divider(cC,cY.Title,{Position=c(12,cZ),Size=d(1,-24,0,i),ZIndex=3})))end
local c_=b("TextButton",{Name=cY.Label,BackgroundTransparency=1,Position=c(6,cZ),Size=d(1,-12,0,i),ZIndex=3},cC)
aj(cQ,c_)
local c0=q.DisabledValues[cY.Key]
local c1=cY.Image and w(c_,cY.Image,19)
if c1 and c0 then
c1.ImageTransparency=.55 end
local c2=at(c_,{Text=cY.Label,FontFace=ay,TextSize=13,RichText=cY.Label~=cY.Plain or nil,Position=c(10+S,0),Size=d(0,T-52-S,1,0),TextColor3=u(cY.Key)and aa.TextPrimary or aa.TextSecondary,TextTransparency=c0 and.55 or 0,ZIndex=4})
local c3,c4
local function c5()
c3=bc(c_,8,2)
c3.Size,c3.BackgroundTransparency=d(1,0,1,-2),1
c4=bG(c_,4,20,20,6)
c4.Position=d(0,T-30,.5,0)
local c6=aF(c4,"check",nil,14,5)
if c6 then
c6.Position,c6.ImageColor3=ag(.5,.5),aO()end end
local c6
local function c7(c8)
local c9=u(cY.Key)
if c9==c6 then
return end
c6=c9
local da=c9 and aa.TextPrimary or aa.TextSecondary
if c9 and not c3 then
c5()end
if c3 then
c4.Visible=c9
local db=c9 and cd()or 1
if c8 then
c3.BackgroundTransparency=db else
ac(c3,h.Hover,{BackgroundTransparency=db})end end
if c8 then
c2.TextColor3=da else
ac(c2,h.Hover,{TextColor3=da})end end
c7(true)
cT[cX]=c7
c_.MouseEnter:Connect(function()
cM:SetTarget(cZ)
if not cK.Visible then
cM:Snap()end
cK.Visible=true
if not cO then
cN(1,h.Hover)end
cO=cX
if not u(cY.Key)then
ac(c2,h.Hover,{TextColor3=aa.TextPrimary})end end)
c_.MouseLeave:Connect(function()
task.defer(function()
if cO~=cX or not c_.Parent then
return end
cO=nil
cN(0,h.Leave)end)
if not u(cY.Key)then
ac(c2,h.Leave,{TextColor3=aa.TextSecondary})end end)
if cU then
return c_.InputBegan:Connect(function(c8)
if not c0 and c8.UserInputType==aH.MouseButton1 then
cV(cX,c8)end end)end
c_.MouseButton1Click:Connect(function()
if c0 then
return end
if q.Multi then
q.Value[cY.Key]=(not q.Value[cY.Key])or nil
task.spawn(L)else
if q.Value==cY.Key and q.AllowNull then
q.Value=nil else
q.Value=cY.Key end
task.spawn(L)
if M then
p:ClosePopup()end end end)end
local function cX()
local cY=ae(0,#cR*i-cP)
local cZ=af(cC.CanvasPosition.Y/p.Scale.Scale,0,cY)
local c_=ae(1,ah(cZ/i)-1)
local c0=ai(#cR,math.ceil((cZ+cP)/i)+2)
for c1=c_,c0 do
if not cS[c1]then
cS[c1]=true
cW(c1)end end end
local cY
local function cZ(c_)
for c0,c1 in ab(cQ)do
c1:Destroy()end
aK(cQ)
aK(cR)
aK(cS)
aK(cT)
local c0=c_ and c_~=""and c_:lower()or nil
local c1
for c2,c3 in ab(O)do
if c0 and c3.Divider then
c1=c3 elseif not c0 or c3.Plain:lower():find(c0,1,true)then
if c1 then
aj(cR,c1)end
c1=nil
aj(cR,c3)end end
cC.CanvasSize=c(0,#cR*i)
cX()
if#cR==0 and not cY then
cY=g(at(cC,{FontFace=ay,TextSize=13,TextXAlignment=aq.Center,Size=d(1,0,0,i),ZIndex=4}),{TextColor3="TextMuted"})end
if cY then
cY.Visible,cY.Text=#cR==0,c0 and"Nothing found"or"Nothing here yet"end
if cl then
cl.Fit(bl(#cR))end end
cC:GetPropertyChangedSignal"CanvasPosition":Connect(cX)
cZ(nil)
if cB then
cB:GetPropertyChangedSignal"Text":Connect(function()
cK.Visible,cO=false,nil
cN(0)
cZ(cB.Text)end)end
if Z>0 then
local function c_(c0,c1,c2)
local c3=g(b("TextButton",{Name=c0,Text=c0,BackgroundTransparency=.88,TextSize=12,AnchorPoint=ad(c1,1),Position=d(c1,6-12*c1,1,-6),Size=d(.5,-9,0,Z-8),ZIndex=4},bK),{TextColor3="TextPrimary",BackgroundColor3="LensTint",FontFace=ba.Bold.FontFace})
an(c3,8)
g(b("UIStroke",{ApplyStrokeMode=aS.Border,Transparency=.6},c3),{Color="Rim"})
c3.MouseEnter:Connect(function()
ac(c3,h.Hover,{BackgroundTransparency=.78})end)
c3.MouseLeave:Connect(function()
ac(c3,h.Leave,{BackgroundTransparency=.88})end)
a9(c3)
c3.MouseButton1Click:Connect(c2)end
local function c0(c1)
local c2=false
for c3,c4 in ab(cR)do
if not c4.Divider and u(c4.Key)~=c1 and not q.DisabledValues[c4.Key]then
q.Value[c4.Key],c2=c1 or nil,true end end
if c2 then
task.spawn(L)end end
c_("Pick all",0,function()
c0(true)end)
c_("Clear",1,function()
c0(false)end)end
ac(A,h.Hover,{Transparency=.35})
C(true)
cl=h.Pour(p,bK,z,T,bw)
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
aG(e.Signals,S)end end
local R=self
self:Mount(function()
x=b("Frame",{Name="Dropdown",BackgroundTransparency=1,Size=d(1,0,0,s and f.RowHeight+22 or f.RowHeight),LayoutOrder=r,Visible=q.Visible})
if s then
y=g(at(x,{Text=q.Text,FontFace=ay,TextSize=13,Size=d(1,0,0,18)}),{TextColor3="TextSecondary"})end
z=b("TextButton",{Name="Field",AnchorPoint=ad(0,1),Position=d(0,0,1,0),Size=d(1,0,0,f.RowHeight),ZIndex=2},x)
A=a7(z,9)
B=at(z,{FontFace=ay,TextSize=13,Position=c(12,0),Size=d(1,-40,1,0),ZIndex=3})
local S
C,S=b2(z,3)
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
g(B,{TextColor3=function()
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
bv(k,A)end
self:Mount(function()
q=b("Frame",{Name="Input",BackgroundTransparency=1,Size=d(1,0,0,m and f.RowHeight+22 or f.RowHeight),LayoutOrder=l,Visible=k.Visible})
if m then
r=g(at(q,{Text=k.Text,FontFace=ay,TextSize=13,Size=d(1,0,0,18)}),{TextColor3="TextSecondary"})end
t=b("Frame",{Name="Field",AnchorPoint=ad(0,1),Position=d(0,0,1,0),Size=d(1,0,0,f.RowHeight),ClipsDescendants=true,ZIndex=2},q)
local A=a7(t,9)
u=g(b("TextBox",{BackgroundTransparency=1,Position=c(12,0),Size=d(1,-24,1,0),Text=p,PlaceholderText=k.Placeholder,TextSize=13,FontFace=ay,TextXAlignment=aq.Left,TextTruncate=aJ.AtEnd,ClearTextOnFocus=k.ClearTextOnFocus,ZIndex=3},t),{TextColor3="TextPrimary",PlaceholderColor3="TextMuted",FontFace=ba.Medium.FontFace})
a9(u)
if k.MaxLength then
s=g(at(t,{TextSize=11,FontFace=ay,TextXAlignment=aq.Right,AnchorPoint=ad(1,0),Position=d(1,-12,0,0),ZIndex=3}),{TextColor3="TextMuted"})end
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
g(b("UIGradient",{Rotation=90},B),{Color=b0})
g(b("UIStroke",{ApplyStrokeMode=aS.Border},B),{Color="Rim",Transparency=br})
bB(B,p.Radius,.8,2)
local C=bC(B,21,"ShadowTransparency",0)
C.Parent=z
local D={bR(z,2),bR(z,2)}
local E=aF(z,"keyboard",nil,17,3)
if E then
E.Position=c(p.Pad+8,20)
g(E,{ImageColor3="TextMuted"})end
g(at(z,{Text="Keybinds",TextSize=14,Position=c(E and 39 or p.Pad,10),Size=d(1,-110,0,20),ZIndex=3}),{TextColor3="TextPrimary"})
local F=g(at(z,{FontFace=ay,TextSize=12,Text="",TextXAlignment=aq.Right,AnchorPoint=ad(1,0),Position=d(1,-p.Pad,0,10),Size=c(60,20),ZIndex=3}),{TextColor3="TextMuted"})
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
local Z=P==bE and S-U+V or 0
x(B,"Position",c(-W,-X))
x(B,"Size",d(1,W+Y,1,X+Z))
x(C,"Position",d(.5,(Y-W)/2,.5,(Z-X)/2))
x(C,"Size",d(1,W+Y+42,1,X+Z+42))
local _=ah(self.join+.5)
if P then
for a1,bl in ab(D)do
bl.Place(x,P,a1==2,_,P==a_ and-N-Q or 0,P==bk and-O-Q or 0,P==bb and R+Q or T,P==bE and S+Q or U,U)end else
for a1,bl in ab(D)do
x(bl.Clip,"Visible",false)end end end
local function N()
M()
local O,P=w.AbsolutePosition,bi()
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
J.toX-=U.X-T.X elseif J.side==bE then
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
if not T and ad(V.X,V.Y).Magnitude<f.TapSlop then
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
J.vx,J.vy=V~=a_ and V~=bb and U.X or 0,V~=bk and V~=bE and U.Y or 0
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
bu.KeyPicker=function(w,x,y,z)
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
local function bl(bw,bK,cl,cB)
return g(at(a1,{FontFace=not cB and ay or nil,TextSize=bK,TextXAlignment=cB or aq.Center,Position=c(12,bw),Size=d(1,-24,0,16),ZIndex=3}),{TextColor3=cl})end
local function bw(bK,cl,cB,cC,cK)
local cL=b(cl,{Name=bK,Position=c(12,cB),Size=d(1,-24,0,cC),ZIndex=2},a1)
return cL,a7(cL,cK)end
bl(11,13,"TextPrimary",aq.Left).Text=G.Text
local bK,cl=bw("Well","TextButton",40,56,10)
bK.Text,bK.AutoButtonColor="",false
local cB=a.Grain(bK,3,198,45,328,a.ENDS,{ImageColor3="Accent"})
if cB then
cB.AnchorPoint,cB.Position=ad(.5,.5),ag(.5,.5)end
local cC=g(at(bK,{Name="Key",TextSize=16,TextXAlignment=aq.Center,AnchorPoint=ad(.5,.5),Position=ag(.5,.5),ZIndex=4}),{BackgroundColor3="Accent"})
an(cC,9)
bK.MouseButton1Click:Connect(function()
if J then
T(not L)end end)
local cK=bl(102,11,"TextMuted")
local cL,cM=nil,{}
if Y then
local cN=bw("Modes","Frame",130,32,9)
cL=bc(cN,7,3,false,true)
cL.AnchorPoint,cL.Size=Vector2.zero,d(1/#X,-6,1,-6)
for cO,cP in ab(X)do
local cQ=g(b("TextButton",{Text=ar(cP),BackgroundTransparency=1,TextSize=12,TextTruncate=aJ.AtEnd,Position=ag((cO-1)/#X,0),Size=ag(1/#X,1),ZIndex=4},cN),ba.Bold)
a9(cQ)
cM[cP]=cQ
cQ.MouseButton1Click:Connect(function()
G._mode(cP)end)end end
local cN=bl(Y and 168 or 122,11,"TextMuted")
J=a1
function K()
local cO=L and#N==0 and"Press a key"or P()
O(cC,"Text",cO)
cC.TextColor3=L and aa.TextPrimary or aO()
cC.BackgroundTransparency=L and 1 or 0
O(cC,"Size",c(af(aD(cO,16,av.GothamBold)+22,38,Z-40),36))
cl.Color,cl.Transparency=L and aa.Accent or bQ(),L and.1 or.78
if cB then
cB.ImageTransparency=L and a.Faint(.1)or.75 end
cK.Text=if not L then(e.IsMobile and"Tap"or"Click").." the key to change it"elseif e.IsMobile then"Needs a keyboard"else"Esc cancels, Backspace clears it"
local cP=table.find(X,G.Mode)
if cL then
local cQ=d(((cP or 1)-1)/#X,3,0,3)
if cL.Visible and cL.Parent.AbsoluteSize.Y>0 and cP then
ac(cL,h.Move,{Position=cQ})else
cL.Position=cQ end
cL.Visible=cP~=nil end
for cQ,cR in pairs(cM)do
cR.TextColor3=cQ==G.Mode and aa.TextPrimary or aa.TextMuted end
cN.Text=U[G.Mode]or cL and""or ar(G.Mode)end
T(W)
A:PlacePopup(a1,H,8,_,true)
local cO=h.Pour(A,a1,H,Z,_)
A:OpenPopup(cO.Shell,function()
J=nil
T(false)
cO.Close()end)end
local function W()
H=g(b("TextButton",{Name="Keycap",RichText=true,BackgroundTransparency=.84,TextSize=11,Visible=not(e.IsMobile and(C or D)),LayoutOrder=500,ZIndex=4},x:_strip()),{BackgroundColor3="LensTint",TextColor3="TextPrimary",FontFace=ba.Bold.FontFace})
a9(H)
an(H,7)
I=g(b("UIStroke",{ApplyStrokeMode=aS.Border,Transparency=.55},H),{Color="Rim"})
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
local bw,bK,cl=bl.Position,J.AbsolutePosition,J.AbsoluteSize
if bw.X<bK.X or bw.Y<bK.Y or bw.X>bK.X+cl.X or bw.Y>bK.Y+cl.Y then
A:ClosePopup()end elseif a1=="Escape"then
A:ClosePopup()elseif a1=="Backspace"then
N={}
_"None"else
local bw=n(a1)
if bw and not table.find(N,bw)and Z(bw,G.WhitelistedModifiers,G.BlacklistedModifiers)then
aj(N,bw)
R()elseif not bw and Z(a1,G.Whitelisted,G.Blacklisted)then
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
for bw,bK in ab(table.clone(i))do
if bK.Value==bl or bK._listening()then
task.spawn(bK._began,bl,a1)end end end))
e:GiveSignal(aN.InputEnded:Connect(function(a1)
local bl=l(a1)
if not bl then
return end
for bw,bK in ab(table.clone(i))do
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
aG(i,G)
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
bu.ColorPicker=function(p,q,r,s)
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
g(b("UIStroke",{Thickness=1.5,Transparency=.35},x),{Color="Rim"})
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
bv(u)end
function y()
p.Host:Build()
t:ClosePopup()
local B=12+18+8+k+12+l+(v and l+8 or 0)+12+30+12
local C=b("Frame",{Name="ColorPanel",Size=c(i,0),ClipsDescendants=true},nil)
bs(C,12,30)
t:PlacePopup(C,w,8,B)
g(at(C,{Text=u.Title,TextSize=13,Position=c(12,10),Size=d(1,-42,0,18),ZIndex=2}),{TextColor3="TextPrimary"})
cJ(C,t)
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
g(b("UIStroke",{Transparency=.4},M),{Color="Rim"})
local N=b("Frame",{Position=c(50,D),Size=c(j-38,30),ZIndex=2},C)
a7(N,8)
local O=g(b("TextBox",{BackgroundTransparency=1,Position=c(10,0),Size=d(1,-20,1,0),FontFace=bW,TextSize=13,TextXAlignment=aq.Left,ClearTextOnFocus=false,ZIndex=3},N),{TextColor3="TextPrimary"})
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
local a1,bK,bl,bw
do
local i=a4*bd+26
local j=4
local k=1.2
local l={success={"check","Accent","Success"},warning={"triangle-alert","Warning","Warning"},error={"circle-x","Danger","Error"},info={"info","Accent"}}
bl,bw={},{}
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
q.Position=c(t.X+s.Holder.AbsoluteSize.X-f.HeaderReserve*s.Scale.Scale-4,t.Y+5*r)
q.UIListLayout.VerticalAlignment=Enum.VerticalAlignment.Top
return.5,true end
local t=ar(e.NotifySide):lower()
local u=if e.IsMobile then.5 elseif t:find"left"then 0 else 1
local v=not e.IsMobile and not t:find"top"
local w=e.Window and e.Window._W
local x=r*if v and w and w.PillBeside(u==0 and a_ or bb,330)then 60 else 16
q.AnchorPoint=ad(u,v and 1 or 0)
q.Size=d(0,i,1/r,v and-32 or-(bx:GetGuiInset().Y/r+20))
q.Position=d(u,x*(1-2*u),v and 1 or 0,v and-16*r or bx:GetGuiInset().Y+4*r)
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
while bw[1]do
local s=0
for t,u in ab(bl)do
if not u._steps then
s+=1 end end
if s>0 and#bl>=o()then
return q()end
table.remove(bw,1)()end end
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
b("UIGradient",{Rotation=90,Color=b0()},E)
b("UIStroke",{ApplyStrokeMode=aS.Border,Color=aa.Rim,Transparency=br()},E)
bB(E,14,.8,3)
local F=aF(E,u.BigIcon or u.Icon,nil,19,5)or aF(E,B and B[1],not B and ar((u.Title or"")~=""and u.Title or u.Description)or nil,19,5)or aF(E,"bell",nil,19,5)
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
local K,L=cz(E,C,4)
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
if#bw>0 then
q()end end)
E.InputBegan:Connect(function(W)
if not aP(W)or M then
return end
local X,Y=W.Position,ad(math.sign(A.X.Offset),math.sign(A.Y.Offset))
local Z,_=0,false
aV(W,function(cB)
if M then
return end
local cC=(cB-X)/x.UIScale.Scale
_=_ or ad(cC.X,cC.Y).Magnitude>f.TapSlop
if not _ then
return end
Z=cC.X*Y.X+cC.Y*Y.Y
if Z<0 then
Z=Z/(1-Z/24)end
if T then
T:Cancel()end
E.Position=c(ah(Z*Y.X+.5),ah(Z*Y.Y+.5))end,function(cB,cC)
if M or cC and not _ then
return end
if not _ or not cC and(Z>90 or Z>8 and cB:Dot(Y)>500)then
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
aG(e.Signals,A)end
if y._close then
y._close()else
aG(bw,D)end
task.spawn(e.SafeCallback,e,u.Callback,E or"script",y)end
if z then
A=self:GiveSignal(z.Destroying:Connect(function()
y:Destroy"timer"end))end
if u.SoundId and self.SoundEnabled then
b("Sound",{SoundId=bZ(u.SoundId),Volume=tonumber(u.Volume)or 3,PlayOnRemove=true},cg):Destroy()end
aj(bw,D)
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
g(o,{ImageColor3=function()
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
g(u,{BackgroundTransparency=function()
return 1-(1-v())*(1-n.BackgroundTransparency)end})
n.ImageLabel=o
r()end)end
local l={"Video","Looped","Volume","Playing"}
function aA:AddVideo(m,n)
local o=aZ({Type="Video",Video="",Looped=false,Volume=1,Playing=false,Height=200},n)
local p
local function q(r)
if p then
p[r]=r=="Video"and bZ(o.Video)or o[r]end end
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
if p.Interactive and aN:GetLastInputType()~=aH.Touch then
v(true)end end)
q.MouseLeave:Connect(function()
v(false)end)
q.InputBegan:Connect(function(y)
if not p.Interactive or not aP(y)and y.UserInputType~=aH.MouseButton2 then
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
return g(b("UIStroke",{Transparency=.72,ApplyStrokeMode=aS.Border},H),{Color="Glyph"})end
function a.RingColor(H)
return a.Luminance(H)>.8 and Color3.fromRGB(52,52,60)or m end
local function H(I,J,K,L,M)
local N=aF(I,J,nil,K,L)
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
local cB={}
local cC,cK
local cL
local function cM(cN)
a.Wear()
bh(true,false,cN)
if U then
U()end end
local cN
local function cO()
if W then
return end
W=bm.Heartbeat:Connect(function()
W:Disconnect()
W=nil
if _ then
return end
cN=cN or a.OutOfSight(M)
cM(cN())end)end
local function cP(cQ)
if cQ and cQ==Y and X then
return end
Y=cQ
aj(S,a.Copy(a.Current))
if#S>40 then
table.remove(S,1)end end
local function cQ()
if W then
W:Disconnect()
W=nil end
if b1()then
ap.Apply()end
cN=nil
cM()
local cR=S[#S]
if cR and a.Encode(cR)==a.Encode(a.Current)then
table.remove(S)
Y=nil
return end
a.Current.mine,a.Current.name=true,nil
e.Theme=a.DEFAULT_NAME
bA()
e:UpdateKeybindFrame()
X={}
local cS=X
aw(.5,function()
if X~=cS then
return end
X=nil
a.Save()end)end
local function cR(cS)
Y=nil
e:_showLook(cS,.3)
if U then
U(true)end
a.Save()end
local cS=b("Frame",{Name="Customize",AnchorPoint=ad(.5,.5),BackgroundTransparency=1,ZIndex=1},J)
local cT=b("UIScale",{Scale=1},cS)
bC(cS,22,"ShadowTransparency",0)
local cU=b("Frame",{Name="Body",Size=ag(1,1),Active=true,ClipsDescendants=true,ZIndex=1},cS)
local cV=ca(cU,e.CornerRadius,50,true)
local cW=b("Frame",{Name="Sheen",Size=d(1,0,.55,0),BackgroundColor3=m,ZIndex=2},cU)
local cX=an(cW,e.CornerRadius)
g(b("UIGradient",{Rotation=90},cW),{Transparency=cn})
local cY=setmetatable({Scale=cT,Holder=cS,PinControl=false,Found=false},{__index=I})
function cY:ShowTooltip()end
function cY:HideTooltip()end
local function cZ(c_,c0,c1,c2,c3,c4,c5,c6)
c6=c6 or{}
return g(at(c_,{Text=c0,TextSize=c1,FontFace=c6.Bold and bn or ay,TextXAlignment=c6.Align or aq.Left,Position=c(c2,c3),Size=c(c4,c6.Height or 18),ZIndex=c6.Z or 8},true),{TextColor3=c5})end
local function c_(c0,c1,c2,c3,c4,c5,c6,c7,c8)
c8=c8 or{}
local c9=c8.Medium and"Medium"or"Bold"
local da=g(b("TextButton",{Name="Link",Text=c1,TextSize=c2,BackgroundTransparency=1,TextXAlignment=c8.Align or aq.Left,TextTransparency=.08,Position=c(c3,c4),Size=c(c5,c8.Height or 28),ZIndex=9},c0),{TextColor3=c6,FontFace=function()
return aC[c9]end})
da.MouseEnter:Connect(function()
ac(da,h.Hover,{TextTransparency=0})end)
da.MouseLeave:Connect(function()
ac(da,h.Leave,{TextTransparency=.08})end)
da.MouseButton1Click:Connect(function()
au"Press"
c7()end)
return da end
local function c0(c1,c2,c3,c4,c5,c6,c7)
local c8=g(b("TextButton",{Name=c2,Position=c(c3,c4),Size=c(c5,c6),ZIndex=8},c1),{BackgroundColor3=function()
return a.Button.Color{}end,BackgroundTransparency=function()
return a.Button.Clear{}end})
ap.Corner(c8,10,"ButtonCorner",9)
g(b("UIGradient",{},c8),a6("Buttons",90))
local c9=g(ap.Border(c8,a.Button.Rim{}),{Color="Rim"})
c8.MouseEnter:Connect(function()
ac(c8,h.Hover,{BackgroundTransparency=a.Button.Clear{}-.08})
ac(c9,h.Hover,{Transparency=.5})
au"Hover"end)
c8.MouseLeave:Connect(function()
ac(c8,h.Leave,{BackgroundTransparency=a.Button.Clear{}})
ac(c9,h.Leave,{Transparency=a.Button.Rim{}})end)
c8.MouseButton1Click:Connect(function()
au"Press"
c7()end)
return c8 end
local function c1(c2,c3,c4)
local c5=b("Frame",{Name="Card",Position=c(k,c3),Size=c(cL.width-k*2,c4),ZIndex=3},c2)
bF(c5,f.CardRadius)
return c5 end
local function c2(c3,c4,c5,c6)
c5,c6=c5 or 14,c6 or 12
local c7=g(b("Frame",{Name="Mark",AnchorPoint=ad(0,.5),Position=c(c5,c6+11),Size=c(4,13),ZIndex=8},c3),{BackgroundColor3="Accent"})
an(c7,2)
return cZ(c3,c4,15,c5+12,c6,150,"TextPrimary",{Bold=true,Height=22})end
local c3=b("Frame",{Name="Head",BackgroundTransparency=1,Size=d(1,0,0,0),ZIndex=5},cU)
local c4=b("Frame",{Name="Foot",BackgroundTransparency=1,AnchorPoint=ad(0,1),Position=ag(0,1),Size=d(1,0,0,56),ZIndex=5},cU)
local c5=b("TextButton",{Name="PaintCover",BackgroundTransparency=1,Size=ag(1,1),Visible=false,ZIndex=4},I.Overlay)
local c6=b("Frame",{Name="PaintRing",BackgroundTransparency=1,Visible=false,ZIndex=6},I.Overlay)
local c7=an(c6,12)
local c8=g(b("UIStroke",{Thickness=2,Transparency=1},c6),{Color="TextPrimary"})
local c9,da=false,0
local function db()
c9=false
da+=1
local dc=da
ac(c8,h.Exit,{Transparency=1})
aw(h.Exit.Time,function()
if dc==da then
c6.Visible=false end end)end
local function dc(dd)
Z=dd
if not dd or V~=1 then
return db()end
local de=dd==K
local df,dg,dh=4,Vector2.zero,K.AbsoluteSize/L.Scale
if not de then
local di,dj,dk,dl=A(dd,I.Main)
if dk<=di or dl<=dj then
return db()end
df=ai(dk-di,dl-dj)>60*L.Scale and 2 or 5
dg,dh=I:ToLocal(ad(di,dj)),ad(dk-di,dl-dj)/L.Scale end
local di={Position=c(dg.X-df,dg.Y-df),Size=c(dh.X+df*2,dh.Y+df*2)}
local dj=dd:FindFirstChildOfClass"UICorner"
c7.CornerRadius=ao(0,(de and e.CornerRadius or dj and dj.CornerRadius.Offset or 6)+df)
if c9 then
return ac(c6,h.Move,di)end
c9=true
da+=1
c6.Position,c6.Size,c6.Visible=di.Position,di.Size,true
ac(c8,h.Hover,{Transparency=0})end
local function dd(de)
if de=="Window"or de=="Edge"or de=="Shadow"or de=="Borders"then
return K end
local df,dg
y(I.Main,function(dh,di)
if di~=de or ai(dh.AbsoluteSize.X,dh.AbsoluteSize.Y)<3*L.Scale then
return end
local dj,dk,dl,dm=A(dh,I.Main)
local dn=ae(0,dl-dj)*ae(0,dm-dk)
if dn>0 and(not df or dn>dg)then
df,dg=dh,dn end end)
return df end
local de={}
local function df(dg,dh,di,dj,dk,dl,dm,dn)
local dp=b("Frame",{Name="Segments",Position=c(dh,di),Size=c(dj,dk),ZIndex=4},dg)
a7(dp,8)
local dq=(dj-6)/#dl
local dr=b("Frame",{Name="Choice",BackgroundTransparency=1,Position=c(3,3),Size=c(dq,dk-6),ZIndex=5},dp)
bc(dr,6,5,false,true)
local ds,dt={},1
for du,dv in ab(dl)do
local dw=b("TextButton",{Name="Segment",BackgroundTransparency=1,Position=c(3+(du-1)*dq,0),Size=d(0,dq,1,0),ZIndex=8},dp)
ds[du]=cZ(dw,dv,12,0,0,dq,function()
return dt==du and aa.TextPrimary or aa.TextMuted end,{Align=aq.Center,Height=dk})
if dm then
g(ds[du],{FontFace=function()
return dm(du)end})end
dw.MouseButton1Click:Connect(function()
au"Tab"
dn(du)end)end
return dp,function(du,dv)
dr.Visible=du~=nil
dt=du
for dw,dx in ab(ds)do
dx.TextColor3=dt==dw and aa.TextPrimary or aa.TextMuted end
if not du then
return end
local dw={Position=c(3+(du-1)*dq,3)}
if dv then
dr.Position=dw.Position else
ac(dr,h.Move,dw)end end end
de[1]=function(dg,dh)
local di=cL.width-k*2
local dj=di-28
local dk=dh<330
local dl=dk and 34 or 42
local dm=dl+(dk and 30 or 38)
local dn=dj/l
local dp,dq,dr=dk and 42 or 46,dk and 8 or 12,dk and 28 or 36
local ds=dp+dq+dr+(dk and 28 or 36)
local dt=af(ah((dh-dm-8-ds)/dn),4,14)
local du=c1(dg,0,ah(ds+dt*dn+.5))
du.Active=true
local dv=c2(du,"")
local dw={}
local dx=1
local dy=a.PartNamed[O]
local dz=aM()
local function dA()
local dB=a.Current.paint[dy.Key]
return dB and dB.stops or C(dy.Key),dB end
local function dB()
local dC,dD=dA()
if not dD then
dD={stops=dC,angle=B(dy.Key)}
a.Current.paint[dy.Key]=dD end
dx=ai(dx,#dD.stops)
return dD.stops,dD end
local function dC(dD)
local dE=#dA()
if dD==(dE>1)then
return end
cP()
local dF,dG=dB()
if dD then
local dH=dG.stops[1].color
local dI,dJ,dK=dH:ToHSV()
dG.stops=dw[dy.Key]or{{color=dH,position=0},{color=dJ<.06 and dH:Lerp(dK>.5 and n or m,.4)or Color3.fromHSV((dI+.11)%1,dJ,dK),position=1}}
dG.stops[1].color=dH else
dw[dy.Key]=dG.stops
dG.stops={{color=dG.stops[dx].color,position=0}}end
dx=1
cQ()end
local dD,dE=df(du,14+dj-142,9,142,28,{"Solid","Gradient"},nil,function(dD)
dC(dD==2)end)
local dF
local dG,dH={},{}
local dI
local function dJ(dK,dL,dM)
local dN=dB()
dN[dx].color=dK
dI={dL,dM}
cO()end
dF=v(du,14,dp,dj,dt,4,function(dK,dL,dM)
cP()
local dN=dF.AbsoluteSize
for dO,dP in ab(dG)do
local dQ,dR=(dP.Position.X.Scale-dL)*dN.X,(dP.Position.Y.Scale-dM)*dN.Y
if dO~=dx and dQ*dQ+dR*dR<(13*cT.Scale)^2 then
dx=dO
U()
return end end
au"Press"
dJ(dK,dL,dM)end,dJ,function()
dI=nil
cQ()end)
local dK=dp+ah(dt*dn+.5)+dq
local dL=b("Frame",{Name="Ramp",Position=c(14,dK+(dr-26)/2),Size=c(dj-dr-14,26),BackgroundColor3=m,Active=true,ZIndex=4},du)
an(dL,9)
local dM=b("UIGradient",{},dL)
a.Hairline(dL)
local dN=b("TextButton",{Name="Direction",Position=c(14+dj-dr,dK),Size=c(dr,dr),BackgroundColor3=m,ZIndex=4},du)
an(dN,11)
local dO=b("UIGradient",{},dN)
a.Hairline(dN)
local dP=b("Frame",{Name="Arrow",BackgroundTransparency=1,AnchorPoint=ad(.5,.5),Position=ag(.5,.5),Size=c(18,18),ZIndex=5},dN)
local dQ={}
for dR,dS in ab{{9,9,16,0},{13.6,6.2,8,45},{13.6,11.8,8,-45}}do
dQ[dR]=b("Frame",{AnchorPoint=ad(.5,.5),Position=d(dS[1]/18,0,dS[2]/18,0),Size=c(dS[3],2),Rotation=dS[4],ZIndex=6},dP)end
dN.MouseButton1Click:Connect(function()
cP()
local dR,dS=dB()
dS.angle=(ah(dS.angle/45+.5)*45+45)%360
au"Tick"
cQ()end)
b9(dL,function(dR)
local dS=dA()
if#dS<2 then
return false end
local dT,dU=1,math.huge
for dV,dW in ab(dS)do
if ak(dW.position-dR)<dU then
dT,dU=dV,ak(dW.position-dR)end end
cP()
dx=dT
U()
return dU*dL.AbsoluteSize.X<14 and dS[dT].position or nil end,function(dR)
local dS=dB()
local dT=dS[dx]
if ak(dT.position-dR)<.002 then
return end
dT.position=af(dR,0,1)
table.sort(dS,function(dU,dV)
return dU.position<dV.position end)
dx=table.find(dS,dT)
cO()end,cQ)
local dR,dS,dT,dU,dV,dW
local dX=dK+dr+(dk and 1 or 4)
local dY=dj<350
dR=g(b("TextBox",{Name="Hex",BackgroundTransparency=1,ClearTextOnFocus=false,Text="",TextSize=13,TextXAlignment=aq.Left,Position=c(14,dX),Size=c(74,26),ZIndex=9},du),{TextColor3="TextPrimary",FontFace=function()
return aC.Bold end})
dR.FocusLost:Connect(function()
if _ or not dR.Parent or V~=1 then
return end
local dZ=dR.Text:gsub("[#%s]","")
if#dZ==3 then
dZ=dZ:gsub("%x","%0%0")end
if#dZ==6 and not dZ:find"%X"and dZ:lower()~=dA()[dx].color:ToHex()then
cP()
dB()[dx].color=Color3.fromHex(dZ)
cQ()end
U()end)
dS=c_(du,"Add",13,dY and 88 or 98,dX,34,G,function()
local dZ=#dA()
if dZ>=a.MAX_STOPS then
return end
if dZ==1 then
return dC(true)end
cP()
local d_=dB()
local d0,d1=.5,-1
for d2=1,#d_-1 do
local d3=d_[d2+1].position-d_[d2].position
if d3>d1 then
d0,d1=(d_[d2+1].position+d_[d2].position)/2,d3 end end
local d2={color=a.Sample(d_,d0),position=d0}
aj(d_,d2)
table.sort(d_,function(d3,d4)
return d3.position<d4.position end)
dx=table.find(d_,d2)
cQ()end,{Height=26})
dT=c_(du,"Flip",13,dY and 122 or 140,dX,34,G,function()
cP()
local dZ=dB()
for d_,d0 in ab(dZ)do
d0.position=1-d0.position end
table.sort(dZ,function(d_,d0)
return d_.position<d0.position end)
dx=#dZ-dx+1
cQ()end,{Height=26})
dU=c_(du,"Remove",13,dY and 156 or 180,dX,56,G,function()
cP()
table.remove(dB(),dx)
dx=1
cQ()end,{Height=26})
dV=c_(du,"Reset",13,dj-138,dX,44,"TextMuted",function()
cP()
a.Current.paint[dy.Key],dw[dy.Key]=nil,nil
dx=1
cQ()end,{Height=26,Align=aq.Right})
dW=cZ(du,"",12,dj-84,dX,98,"TextMuted",{Align=aq.Right,Height=26})
local dZ=c1(dg,du.Size.Y.Offset+8,dm)
local d_=di-14-dl/2
local d0=d_//(d_//56)
local d1=14-(d0-dl)//2
local d2=b("ScrollingFrame",{Name="Parts",BackgroundTransparency=1,Size=ag(1,1),CanvasSize=c(#a.Parts*d0+d1*2,0),ScrollBarThickness=0,ScrollingDirection=aX.X,ZIndex=4},dZ)
local d3=g(b("UIStroke",{Thickness=2.5,ApplyStrokeMode=aS.Border}),{Color="Accent"})
local d4,d5={},{}
local d6,d7
local function d8(d9,ea)
dy,O,dx=a.PartNamed[d9],d9,1
dc(ea or dd(d9))
U()
local eb=(dy.Index-1)*d0
local ec,ed=d2.CanvasPosition.X,di-80
if eb<ec or eb>ec+ed then
ac(d2,h.Move,{CanvasPosition=ad(ae(0,eb-ed/2),0)})end end
for d9,ea in ab(a.Parts)do
local eb=d1+(d9-1)*d0
local ec=b("TextButton",{Name=ea.Key,BackgroundTransparency=1,Position=c(eb,0),Size=d(0,d0,1,0),ZIndex=5},d2)
local ed=g(b("Frame",{Name="Dab",AnchorPoint=ad(.5,0),Position=d(.5,0,0,dk and 7 or 10),Size=c(dl,dl),ZIndex=6},ec),{BackgroundColor3=function()
if ea.Fill then
return m end
local ed=a.Painted[ea.Key]
return ed and ed.Color or C(ea.Key)[1].color end})
if ea.Fill then
g(b("UIGradient",{},ed),{Color=function()
local ee=a.Painted[ea.Key]
return ee and ee.Sequence or a.Sequence(C(ea.Key))end,Rotation=function()
local ee=a.Painted[ea.Key]
return ee and ee.Angle or 0 end})end
an(ed,dl*.3)
local ee=cZ(ec,ea.Name,11,0,(dk and 9 or 13)+dl,d0,function()
return dy==ea and aa.TextPrimary or aa.TextMuted end,{Align=aq.Center,Height=16})
ec.MouseButton1Click:Connect(function()
au"Press"
d8(ea.Key)end)
d4[ea]={Dab=ed,Name=ee,Line=a.Hairline(ed)}end
U=function()
local d9,ea=dA()
dx=af(dx,1,#d9)
local eb=#d9>1
local ec=dy.Fill==true
dz(dv,"Text",dy.Name)
dz(dD,"Visible",ec)
if ec and d6~=eb then
dE(eb and 2 or 1,d6==nil)
d6=eb end
local ed=a.Sequence(d9)
dM.Color,dO.Color=ed,ed
local ee=ea and(ea.angle or 90)or B(dy.Key)
dz(dO,"Rotation",ee)
dz(dP,"Rotation",ee)
dz(dN,"Visible",eb)
dz(dL,"Size",c(eb and dj-dr-14 or dj,26))
local ef=a.Luminance(a.Sample(d9,.5))>.45 and n or m
for eg,eh in ab(dQ)do
dz(eh,"BackgroundColor3",ef)end
for eg=#dG,#d9+1,-1 do
dG[eg]:Destroy()
dH[eg]:Destroy()
dG[eg],dH[eg],d5[eg]=nil,nil,nil end
for eg,eh in ab(d9)do
if not dG[eg]then
dG[eg]=b("Frame",{Name="Knob",AnchorPoint=ad(.5,.5),ZIndex=9},dF)
an(dG[eg],9)
b("UIStroke",{Thickness=3},dG[eg])
dH[eg]=b("Frame",{Name="Stop",AnchorPoint=ad(.5,.5),Size=c(18,18),ZIndex=6},dL)
an(dH[eg],6)
d5[eg]=b("UIStroke",{},dH[eg])end
local ei=eg==dx
local ej,ek=s(eh.color)
if ei and dI then
ej,ek=dI[1],dI[2]end
local el,em=dG[eg],dH[eg]
dz(el,"BackgroundColor3",eh.color)
dz(em,"BackgroundColor3",eh.color)
dz(d5[eg],"Color",a.RingColor(eh.color))
dz(el:FindFirstChildOfClass"UIStroke","Color",a.RingColor(eh.color))
dz(el,"Position",u(dF,ej,ek))
dz(el,"Size",ei and c(30,30)or c(22,22))
dz(el,"ZIndex",ei and 10 or 9)
dz(em,"Position",d(eh.position,13*(1-2*eh.position),.5,0))
dz(em,"ZIndex",ei and 7 or 6)
dz(d5[eg],"Thickness",ei and 3 or 1.5)
dz(em,"Visible",eb)end
if not dR:IsFocused()then
dR.Text="#"..d9[dx].color:ToHex():upper()end
dz(dS,"Visible",ec and#d9<a.MAX_STOPS)
dz(dT,"Visible",eb)
dz(dU,"Visible",#d9>2)
dz(dV,"Visible",ea~=nil)
dz(dV,"Position",c(dj-(eb and not dY and 138 or 30),dV.Position.Y.Offset))
dz(dW,"Text",D[ah(ee+.5)]or"")
dz(dW,"Visible",eb and not dY)
if d7~=dy then
d7=dy
d3.Parent=d4[dy].Dab
for eg,eh in pairs(d4)do
eh.Line.Enabled=dy~=eg
eh.Name.TextColor3=dy==eg and aa.TextPrimary or aa.TextMuted end end end
local function d9(ea)
if z(I.MinimizeButton,ea)then
return e:Toggle(false)end
if z(I.CustomizeButton,ea)then
return I.Customizing.Close()end
for eb,ec in ab(M.Tabs)do
if ec~=M.ActiveTab and z(ec.Button,ea)and z(I.Sidebar,ea)then
ec:Show()
aw(h.Move.Time,function()
if not _ and V==1 then
dc(dd(dy.Key))end end)
return end end
local eb,ec,ed
y(I.Main,function(ee,ef)
if ef=="Knobs"then
return end
local eg,eh,ei,ej=A(ee,I.Main)
if ea.X<eg or ea.Y<eh or ea.X>ei or ea.Y>ej then
return end
local ek=ee.AbsoluteSize
local el=ek.X*ek.Y
if not eb or el<=ed then
eb,ec,ed=ee,ef,el end end)
au"Press"
d8(ec or"Window",eb or K)end
local ea=c5.InputBegan:Connect(function(ea)
if aP(ea)then
d9(ea.Position)end end)
aj(cB,ea)
c5.Visible=true
U()
task.defer(function()
if not _ and V==1 then
dc(dd(dy.Key))end end)
return function()
ea:Disconnect()
c5.Visible=false end end
local function dg(dh)
local di=bJ(cY)
di.Scope,di.Attach,di.Schedule=bp,function()end,function()end
table.remove(bL)
local dj=be(cY,di)
dj.Frame=dh
return dj end
local function dh(di,dj,dk)
local dl=b("Frame",{Name="Card",Position=c(k,0),Size=c(cL.width-k*2,0),AutomaticSize=aB.Y,ZIndex=3},di)
bF(dl,f.CardRadius)
b("UIPadding",{PaddingTop=ao(0,12),PaddingBottom=ao(0,14),PaddingLeft=ao(0,14),PaddingRight=ao(0,14)},dl)
a0(dl,dk)
local dm=dg(dl)
local dn=b("Frame",{Name="Title",BackgroundTransparency=1,Size=d(1,0,0,22),LayoutOrder=dm:NextOrder()},dl)
c2(dn,dj,0,0)
return dm end
local function di(dj,dk,dl,dm,dn)
local dp=af(ah((dl-28-22-#dm*46-(dn and 30 or 0))/(#dm+(dn and 1 or 0))),9,16)
local dq=dh(dj,dk,dp)
local dr,ds={},false
for dt,du in ab(dm)do
local dv,dw=du[1],a.Settings[du[1]]
local dx=a.Setting(dv)or e.CornerRadius
dr[dv]=dq:AddSlider(nil,{Text=du[2],Min=dw[1],Max=dw[2],Default=dx,Suffix=du[3],Callback=function(dy)
if ds or a.Current.set[dv]==dy then
return end
cP(dv)
a.Current.set[dv]=dy
if du[4]then
if dv=="WindowCorner"then
M:SetCornerRadius(dy)end
ap.Apply()end
cQ()end})end
local dt=dn and dn(dq)
dq.Host:Build()
U=function(du)
if not du then
return end
ds=true
for dv,dw in pairs(dr)do
dw:SetValue(a.Setting(dv)or e.CornerRadius)end
ds=false
if dt then
dt()end end end
local function dj(dk,dl,dm)
local dn=false
local dp=dk:AddToggle(nil,{Text=dl,Default=not a.Current[dm],Callback=function(dp)
if dn then
return end
cP()
a.Current[dm]=not dp or nil
cQ()end})
return function()
dn=true
dp:SetValue(not a.Current[dm])
dn=false end end
de[2]=function(dk,dl)
di(dk,"Glass",dl,{{"Clear","See-through","%"},{"Cards","Card strength","%"},{"Edge","Edge light","%"},{"Shine","Shine","%"},{"Shadow","Shadow","%"},{"Popups","See-through popups","%"}})end
de[3]=function(dk,dl)
di(dk,"Shape",dl,{{"WindowCorner","Window corners"," px",true},{"CardCorner","Card corners"," px",true},{"ButtonCorner","Button corners"," px",true},{"SwitchCorner","Switch corners"," px",true},{"SliderHeight","Slider height"," px",true},{"Border","Border width"," px",true}},function(dm)
return dj(dm,"Moving pixels","still")end)end
local dk={"Titles","Text","Small"}
de[4]=function(dl,dm)
local dn=cL.width-k*2
local dp=dn-28
local dq=true
local dr,ds=4,6
local dt=42
local du=math.ceil(#a.Families/dr)
local dv=c1(dl,0,40+du*(dt+ds)+8)
c2(dv,"Font")
local dw,dx={},{}
for dy,dz in ab(a.Families)do
local dA=(dy-1)%dr
local dB=dA*(dp+ds)//dr
local dC=(dA+1)*(dp+ds)//dr-ds-dB
local dD=g(b("TextButton",{Name="Face",BackgroundTransparency=.92,Position=c(14+dB,40+(dy-1)//dr*(dt+ds)),Size=c(dC,dt),ZIndex=4},dv),{BackgroundColor3="LensTint"})
ap.Corner(dD,9,"ButtonCorner",9)
dw[dz.Name]=g(b("UIStroke",{ApplyStrokeMode=aS.Border},dD),{Color=function()
return e.FontFamily==dz.Name and aa.Accent or aa.Rim end})
dx[dy]=cZ(dD,"Aa",18,0,3,dC,"TextPrimary",{Align=aq.Center,Height=22})
g(dx[dy],{FontFace=function()
return a.Face(dz,ai(900,a.Setting"Weight"+200))end})
local dE=cZ(dD,dz.Name,dz.Label or 10,0,25,dC,"TextMuted",{Align=aq.Center,Height=13})
g(dE,{FontFace=function()
return a.Face(dz,500)end})
dD.MouseEnter:Connect(function()
ac(dD,h.Hover,{BackgroundTransparency=.84})end)
dD.MouseLeave:Connect(function()
ac(dD,h.Leave,{BackgroundTransparency=.92})end)
dD.MouseButton1Click:Connect(function()
au"Press"
cP()
a.Current.font=dz.Name
cQ()
U(true)end)end
local dy=c1(dl,dv.Size.Y.Offset+8,82)
cZ(dy,"Boldness",13,14,12,74,"TextSecondary",{Height=28})
local dz,dA,dB
local function dC()
return a.Fonts[e.FontFamily]end
local function dD()
local dE=dC()
if dB~=dE.Weights then
dB=dE.Weights
if dz then
dz:Destroy()end
local dF={}
for dG,dH in ab(dE.Weights)do
dF[dG]=#dE.Weights<=4 and a.Weights[dH]or"Aa"end
dz,dA=df(dy,90,11,dp-76,30,dF,function(dG)
return a.Face(dE,dE.Weights[dG])end,function(dG)
cP()
a.Current.set.Weight=dE.Weights[dG]
cQ()
U(true)end)end
local dF,dG=a.Setting"Weight",1
for dH,dI in ab(dE.Weights)do
if ak(dI-dF)<ak(dE.Weights[dG]-dF)then
dG=dH end end
dA(dG)end
local function dE()
local dF=dC()
if dF.Learned then
return end
task.spawn(function()
if a.LearnWeights(dF)and dq and not _ and dC()==dF then
dD()end end)end
cZ(dy,"Size",13,14,44,74,"TextSecondary",{Height=28})
local dF,dG=false,a.Settings.TextSize
local dH=dg(b("Frame",{Name="Size",BackgroundTransparency=1,Position=c(28,45),Size=c(dp-14,28),ZIndex=4},dy))
local dI=dH:AddSlider(nil,{Text="",Min=dG[1],Max=dG[2],Default=a.Setting"TextSize",Suffix="%",Compact=true,Callback=function(dI)
if dF or a.Setting"TextSize"==dI then
return end
cP"TextSize"
a.Current.set.TextSize=dI
ap.Apply()
cQ()end})
dH.Host:Build()
local dJ=dp/l
local dK=dv.Size.Y.Offset+82+16
local dL=af(ah((dm-dK-46-38)/dJ),3,8)
local dM=c1(dl,dK,ah(46+dL*dJ+.5)+38)
c2(dM,"Text color")
local dN=1
local dO={"All","Titles","Text","Small"}
local dP=ai(206,dp-116)
local dQ,dR=df(dM,14+dp-dP,9,dP,28,dO,nil,function(dQ)
dN=dQ
U(true)end)
local dS,dT,dU
local function dV(dW,dX,dY)
dU={dX,dY}
for dZ,d_ in ab(dk)do
if dN==1 or dN==dZ+1 then
a.Current.paint[d_]={stops={{color=dW,position=0}},angle=90}end end
cO()end
dS=v(dM,14,46,dp,dL,4,function(dW,dX,dY)
dl.ScrollingEnabled=false
cP()
au"Press"
dV(dW,dX,dY)end,dV,function()
dl.ScrollingEnabled=true
dU=nil
cQ()end)
dT=b("Frame",{Name="Knob",AnchorPoint=ad(.5,.5),Size=c(24,24),ZIndex=9},dS)
an(dT,8)
local dW=b("UIStroke",{Thickness=3},dT)
local dX=46+ah(dL*dJ+.5)+4
local dY=c_(dM,"Reset",13,14+dp-102,dX,44,"TextMuted",function()
cP()
for dY,dZ in ab(dk)do
if dN==1 or dN==dY+1 then
a.Current.paint[dZ]=nil end end
cQ()end,{Height=30,Align=aq.Right})
local dZ=dg(b("Frame",{Name="Readable",BackgroundTransparency=1,Position=c(14,dX),Size=c(dp,30),ZIndex=8},dM))
local d_=dj(dZ,"Keep text readable","raw")
dZ.Host:Build()
U=function(d0)
if d0 then
dD()
dE()
for d1,d2 in pairs(dw)do
local d3=e.FontFamily==d1
d2.Thickness,d2.Transparency=d3 and 2 or 1,d3 and 0 or.75
d2.Color=d3 and aa.Accent or aa.Rim end
dR(dN)
dF=true
dI:SetValue(a.Setting"TextSize")
dF=false
d_()end
local d1=dk[dN==1 and 2 or dN-1]
local d2=a.Current.paint[d1]
local d3=d2 and d2.stops[1].color or C(d1)[1].color
local d4,d5=s(d3)
if dU then
d4,d5=dU[1],dU[2]end
dT.Position,dT.BackgroundColor3=u(dS,d4,d5),d3
dW.Color=a.RingColor(d3)
local d6=false
for d7,d8 in ab(dk)do
if(dN==1 or dN==d7+1)and a.Current.paint[d8]then
d6=true end end
dY.Visible=d6 end
U(true)
return function()
dq=false end end
de[5]=function(dl)
local dm=cL.width-k*2
local dn=ah((dm-12)/2)
local dp=ah(dn*.52)
local dq={}
local function dr(ds,dt,du)
local dv,dw=a.Resolve(ds.look)
local dx=dt==0
local dy=dw.Accent and dw.Accent.Sequence or aR(dv.AccentDeep,dv.Accent)
local dz=c(k+dt%2*(dn+12),du+dt//2*(dp+34))
local dA=b("TextButton",{Name="Look",BackgroundColor3=m,Position=dz,Size=c(dn,dp),ZIndex=4},dl)
ap.Corner(dA,12,"CardCorner",12)
local dB=b("UIGradient",{Rotation=dw.Window and dw.Window.Angle or 115,Color=dw.Window and dw.Window.Sequence or a.Blend(dv.PaneTop,dv.PaneMid,dv.PaneBottom)},dA)
if dx then
g(dB,{Color=a.WindowColor,Rotation=a6("Window",115).Rotation})
g(b("UIStroke",{Thickness=2,ApplyStrokeMode=aS.Border},dA),{Color="Accent"})else
b("UIStroke",{Color=dv.Rim,Transparency=.6,ApplyStrokeMode=aS.Border},dA)end
local function dC(dD,dE,dF,dG,dH,dI,dJ)
local dK=b("Frame",{Position=ag(dD,dE),Size=ag(dF,dG),BackgroundColor3=dv[dH]or m,BackgroundTransparency=dI,ZIndex=5},dA)
if dx and dv[dH]then
g(dK,{BackgroundColor3=dH})end
if dJ then
an(dK,dJ)end
return dK end
for dD=0,2 do
dC(.06,.14+dD*.17,.17,.08,dD==0 and"LensTint"or"Glyph",dD==0 and.4 or.7,3)end
local dD=dC(.29,.1,.65,.8,"Deep",.5,8)
if dx then
g(dD,{BackgroundColor3=function()
return a.Painted.Cards and a.Painted.Cards.Color or aa.Deep end})elseif dw.Cards then
dD.BackgroundColor3=dw.Cards.Color end
for dE,dF in ab{{.34,.4},{.8,.1}}do
local dG=b("UIGradient",{Color=dy},dC(dF[1],.24,dF[2],.13,nil,0,4))
if dx then
g(dG,{Color=a5})end end
for dE=0,1 do
dC(.34,.5+dE*.16,.34-dE*.1,.06,"TextPrimary",.35,2)end
local dE=cZ(dl,ds.name,13,dz.X.Offset+2,dz.Y.Offset+dp+6,dn-62,"TextPrimary",{Bold=true})
aj(dq,dA)
aj(dq,dE)
if dx then
aj(dq,cZ(dl,"In use",12,dz.X.Offset+dn-62,dz.Y.Offset+dp+6,60,G,{Align=aq.Right}))else
dA.MouseButton1Click:Connect(function()
cP()
au"Open"
local dF=a.Copy(ds.look)
dF.name,dF.mine=ds.name,true
cR(dF)end)
aj(dq,c_(dl,"Delete",12,dz.X.Offset+dn-62,dz.Y.Offset+dp+2,60,"TextMuted",function()
local dF,dG=a.Find(ds.name)
if dG then
table.remove(a.Saved,dG)end
a.Relist()
a.Save()
U(true)end,{Medium=true,Align=aq.Right,Height=26}))end end
local ds=c1(dl,0,136)
local dt=dm-28
local function du(dv,dw,dx,dy,dz)
local dA=g(b("TextBox",{Name=dw,BackgroundTransparency=1,ClearTextOnFocus=false,Text="",PlaceholderText=dx,TextSize=13,TextXAlignment=aq.Left,ClipsDescendants=true,Position=c(14,dv),Size=c(dt-112,36),ZIndex=8},ds),{TextColor3="TextPrimary",PlaceholderColor3="TextMuted",FontFace=function()
return aC.Medium end})
local dB
dB=c_(ds,dy,13,14+dt-108,dv,108,G,function()
dz(dA,dB)end,{Align=aq.Right,Height=36})
g(b("Frame",{Position=c(14,dv+37),Size=d(1,-28,0,1),BackgroundTransparency=.85,Visible=dv<80,ZIndex=5},ds),{BackgroundColor3="Rim"})
return dA,dB end
local dv,dw={},{}
local function dx(dy,dz)
dv[dy]=dv[dy]or dy.Text
local dA={}
dw[dy],dy.Text=dA,dz
aw(1.6,function()
if dw[dy]==dA and dy.Parent then
dy.Text=dv[dy]end end)end
du(10,"NewName","Name this look","Save",function(dy,dz)
local dA=a.Current.paint.Window
local dB=a.CleanName(dy.Text)
if dB==""then
dB=a.FreeName(dA and a.Describe(dA.stops)or"Look")elseif dB==a.DEFAULT_NAME or rawget(aT,dB)then
dB=a.FreeName(dB)end
local dC=a.Find(dB)
if dC then
dC.look=a.Copy(a.Current)elseif#a.Saved>=24 then
return dx(dz,"Full, delete one")else
aj(a.Saved,1,{name=dB,look=a.Copy(a.Current)})end
dy.Text=""
a.Relist()
a.Save()
U(true)
dx(dz,"Saved")end)
du(50,"MyCode","Share this look with a code","Copy my code",function(dy,dz)
local dA=a.Encode(a.Current)
local dB=al(setclipboard)=="function"and setclipboard or al(toclipboard)=="function"and toclipboard
if dB and pcall(dB,dA)then
dx(dz,"Copied")else
dy.Text=dA end end)
du(90,"Paste","Paste a friend's code here","Use it",function(dy,dz)
local dA=a.Decode(dy.Text)
if not dA then
return dx(dz,"Not a code")end
cP()
dy.Text=""
dA.mine=true
cR(dA)
dx(dz,"Done")end)
U=function(dy)
if not dy then
return end
for dz,dA in ab(dq)do
dA:Destroy()end
aK(dq)
dr({name="Now",look=a.Current},0,148)
for dz,dA in ab(a.Saved)do
dr(dA,dz,148)end
dl.CanvasSize=c(0,148+math.ceil((#a.Saved+1)/2)*(dp+34)+6)end
U(true)end
local dl,dm,dn=nil,{},nil
local function dp(dq,dr,ds)
local dt=dq:FindFirstChild("Arrow",true)
for du,dv in ab(dt and dt:GetChildren()or{})do
if ds then
ac(dv,ds,{BackgroundTransparency=dr})else
dv.BackgroundTransparency=dr end end end
local function dq(dr,ds,dt)
local du=dr[ds]
g(dr,{[ds]=dt})
local dv=dr[ds]
if du==dv then
return end
dr[ds]=du
ac(dr,h.Hover,{[ds]=dv})end
function cK(dr,ds,dt)
dr=F(dr)or 1
if ds and a.PartNamed[ds]then
O=ds end
if dr==1 then
I:ClosePopup()end
if dn then
dn()end
dn,U=nil,nil
local du=V and dr<V and-1 or 1
local dv=0
if T then
local dw=T
if dt then
dw:Destroy()else
dw.Interactable,dw.ScrollingEnabled=false,false
dv=dw.Position.X.Scale
dp(dw,1,h.Press)
ac(dw,h.Move,{Position=d(-du,0,0,dw.Position.Y.Offset)})
aw(h.Move.Time,function()
dw:Destroy()end)end end
V,N=dr,dr
dc(nil)
local dw=cL.header+cL.tabs+8
local dx=cL.height-dw-58
T=b("ScrollingFrame",{Name="Page",BackgroundTransparency=1,Position=c(0,dw),Size=d(1,-4,0,dx),CanvasSize=d(),AutomaticCanvasSize=dr~=5 and aB.Y or aB.None,ScrollingDirection=aX.Y,ScrollingEnabled=dr~=1,ScrollBarThickness=dr~=1 and 3 or 0,ScrollBarImageTransparency=.5,ZIndex=5},cU)
g(T,{ScrollBarImageColor3="Glyph"})
dn=de[dr](T,dx)
if not dt then
T.Position=d(dv+du,0,0,dw)
local dy=T
dp(dy,1)
aw(h.Move.Time*.7,function()
if dy.Parent then
dp(dy,0,h.Hover)end end)
ac(T,h.Move,{Position=c(0,dw)})end
for dy,dz in ab(dm)do
local dA=dy==dr
local dB=dA and"TextPrimary"or"TextMuted"
if dz.Icon then
dq(dz.Icon,dz.Icon:IsA"TextLabel"and"TextColor3"or"ImageColor3",dB)end
if dz.Label then
dq(dz.Label,"TextColor3",dB)end end
dl:SetTarget(k+(dr-1)*dl.length)
if dt then
dl:Snap()end end
local function dr()
c3:ClearAllChildren()
c4:ClearAllChildren()
aK(dm)
local ds=cL.kind=="side"
local function dt(du,dv)
local dw=c0(c3,"Close",du-15,dv-15,30,30,function()
e:CloseCustomize()end)
for dx,dy in ab{45,-45}do
local dz=g(b("Frame",{AnchorPoint=ad(.5,.5),Position=ag(.5,.5),Size=c(13,2),Rotation=dy,ZIndex=9},dw),{BackgroundColor3="TextPrimary"})
an(dz,1)end end
if cL.header>0 then
cZ(c3,"Customize",20,k+4,9,240,"TextPrimary",{Bold=true,Height=24})
cZ(c3,"Tap any part of your menu to paint it",12,k+4,33,320,"TextMuted",{Height=16})
dt(cL.width-k-15,30)elseif ds then
dt(cL.width-k-15,27)end
local du=cL.width-k*2-(ds and 40 or 0)
local dv=du/#E
local dw,dx=cL.header+(cL.header>0 and 0 or 8),cL.tabs-(cL.header>0 and 0 or 8)
local dy=b("Frame",{Name="Lens",BackgroundTransparency=1,Position=c(k,dw),Size=c(dv,dx),ZIndex=5},c3)
local dz=bc(dy,f.TabRadius,5,true,true)
dl=bH(dy,dz,{Axis="X",Width=dv,MaxStretch=26,StretchPerSpeed=.04,Squash=3,PressX=4,PressY=2})
for dA,dB in ab(E)do
local dC=b("TextButton",{Name=dB.Name,BackgroundTransparency=1,Position=c(k+(dA-1)*dv,dw),Size=c(dv,dx),ZIndex=8},c3)
local dD={Icon=dB.Icon and H(dC,dB.Icon,19,9,"TextMuted")}
if not dB.Icon then
dD.Icon=cZ(dC,"Aa",16,0,0,40,"TextMuted",{Align=aq.Center,Bold=true,Height=20,Z=9})
dD.Icon.AnchorPoint=ad(.5,.5)end
if dD.Icon then
dD.Icon.Position=d(.5,0,ds and.5 or 0,ds and 0 or 17)end
if not(ds and dD.Icon)then
dD.Label=cZ(dC,dB.Name,12,0,0,dv,"TextMuted",{Align=aq.Center,Bold=true,Z=9})
dD.Label.Position=dD.Icon and c(0,dx-21)or d(0,0,.5,-9)end
dm[dA]=dD
dC.MouseButton1Down:Connect(function()
dl:SetPressed(true)end)
dC.MouseButton1Up:Connect(function()
dl:SetPressed(false)end)
dC.MouseLeave:Connect(function()
dl:SetPressed(false)end)
dC.MouseButton1Click:Connect(function()
if V==dA then
return end
au"Tab"
cK(dA)end)end
local function dA(dB,dC,dD,dE)
cZ(c0(c4,dB,k+dC,6,dD,38,dE),dB,13,0,0,dD,"TextPrimary",{Bold=true,Align=aq.Center,Height=38,Z=9})end
dA("Undo",0,62,function()
local dB=table.remove(S)
if dB then
cR(dB)end end)
dA("Surprise me",70,110,function()
cP()
local dB=a.Copy(a.Current)
dB.name,dB.mine=nil,true
local dC,dD=math.random(),(math.random()<.5 and-1 or 1)*(.06+math.random()*.14)
local dE=math.random()<.2
local dF,dG=dE and.12+math.random()*.2 or.55+math.random()*.4,dE and.97 or.4+math.random()*.6
local dH=(dC+.42+math.random()*.2)%1
dB.paint={Window={angle=45*math.random(0,7),stops={{color=Color3.fromHSV(dC,dF,dG),position=0},{color=Color3.fromHSV((dC+dD)%1,dF,dG*.92),position=1}}},Accent={angle=0,stops={{color=Color3.fromHSV(dH,dE and.85 or.62,dE and.8 or 1),position=0},{color=Color3.fromHSV((dH+.07)%1,dE and.75 or.5,dE and.92 or 1),position=1}}}}
cR(dB)end)
local dB=ai(124,cL.width-k*2-188)
local dC=b("TextButton",{Name="Done",BackgroundColor3=m,AnchorPoint=ad(1,0),Position=d(1,-k,0,6),Size=c(dB,38),ZIndex=8},c4)
ap.Corner(dC,10,"ButtonCorner",9)
a.Hairline(dC)
g(b("UIGradient",{},dC),{Color=a5})
cZ(dC,"Done",13,0,0,dB,aO,{Bold=true,Align=aq.Center,Height=38,Z=9})
dC.MouseButton1Click:Connect(function()
au"Close"
e:CloseCustomize()end)end
function cC(ds)
local dt,du=a3(),cr()
local dv,dw=K.Size.X.Offset,K.Size.Y.Offset
local dx=af(dw,560,640)
local dy=ai(dt.X*.96/(dv+j+i),dt.Y*f.ViewportFill/ae(dw,dx))
local dz=ai(e.DPIScale,dy)
local dA=aN.TouchEnabled and not aN.KeyboardEnabled
local dB,dC,dD
if dy>=(dA and.78 or.6)then
local dE=(dt.X-(dv+j+i)*dz)/2
dB={kind="wide",width=i,height=dx,header=60,tabs=50,scale=dz,at=ad(dE+(dv+j+i/2)*dz,dt.Y/2)}
dC,dD=ad(dE+dv*dz/2,dt.Y/2),dz elseif dt.X>dt.Y then
local dE,dF=af(ah(dt.X*.45),300,400),ai(dt.Y-24,560)
local dG,dH=dt.X-dE-36,dt.Y-du-12
dB={kind="side",width=dE,height=dF,header=0,tabs=46,scale=1,at=ad(dt.X-12-dE/2,dt.Y/2)}
dD=ai(dG/dv,dH/dw)
dC=ad(12+dG/2,du+dH/2)else
local dE,dF=ai(dt.X-16,460),af(ah(dt.Y*.56),380,520)
local dG=dt.Y-du-dF-24
dB={kind="tall",width=dE,height=dF,header=0,tabs=58,scale=1,at=ad(dt.X/2,dt.Y-8-dF/2)}
dD=ai((dt.X-20)/dv,dG/dw)
dC=ad(dt.X/2,du+4+dG/2)end
local dE=not cL or cL.kind~=dB.kind or cL.width~=dB.width or cL.height~=dB.height
cL=dB
cS.Size=c(dB.width,dB.height)
local dF,dG,dH=c(dC.X,dC.Y),c(dB.at.X,dB.at.Y),ds and h.Now or h.Move
if ds then
K.Position,L.Scale,cS.Position,cT.Scale=dF,dD,dG,dB.scale else
cS.Position,cT.Scale=dG+(dB.kind=="tall"and c(0,60)or c(60,0)),dB.scale*.94 end
ac(K,dH,{Position=dF})
ac(L,dH,{Scale=dD})
ac(cS,dH,{Position=dG})
ac(cT,dH,{Scale=dB.scale})
if dE then
dr()
cK(V or N,nil,true)end end
I.Customizing={Place=function(ds)
cC(ds)
if Z then
task.defer(function()
if not _ then
dc(Z)end end)end end,Show=cK,Refresh=function()
if U then
U(true)end end,Corner=function(ds)
cV.Corner.CornerRadius,cX.CornerRadius=ao(0,ds),ao(0,ds)
cV.Specular.Size=d(1,-ds*4,0,1)
cV.Edge.SliceScale=ae(ds,1)/f.SliceBaseRadius end,Close=function(ds)
if _ then
return end
_=true
I.Customizing,U=nil,function()end
if W then
W:Disconnect()
W=nil
cM()end
if dn then
dn()end
for dt,du in ab(cB)do
du:Disconnect()end
if X then
X=nil
a.Save()end
c5:Destroy()
c6:Destroy()
local dt=I:FitScale()
local du=I.Phone and I.RestAt or I.KeepInReach(R,dt)
if ds then
I.CustomizeHome=nil
ac(K,h.Now,{Position=du})
ac(L,h.Now,{Scale=dt})
K.Position,L.Scale=du,dt
cS:Destroy()
return end
local dv=ac(K,h.Move,{Position=du})
I.GoingHome=dv
aw(h.Move.Time+.1,function()
if I.Customizing or I.GoingHome~=dv then
return end
I.CustomizeHome=nil
if I:FitScale()~=dt or I.Phone and I.RestAt~=du then
M:_rescale()end end)
ac(L,h.Move,{Scale=dt})
ac(cT,h.Exit,{Scale=cT.Scale*.9})
ac(cS,h.Exit,{Position=cS.Position+(cL.kind=="tall"and c(0,cL.height+40)or c(cL.width+60,0))})
aw(h.Exit.Time,function()
cS:Destroy()end)end}
V=F(P)
if Q and a.PartNamed[Q]then
O=Q end
au"Open"
cC(false)
c6.Visible=false
aw(h.Move.Time,function()
if not _ and V==1 then
dc(dd(O))end end)end end end
function a.CustomizeSign(i,j)
local k=aF(i,"palette",nil,17,j)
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
function aA:AddPalette(i,j)
j=j or{}
local k=self:NextOrder()
local l=self:Control({Type="Palette",Text=j.Text or"Accent Gradient"},i,j,e.Options)
l.Tooltip=j.Tooltip or"Change the accent"
self:Mount(function()
local m=b("Frame",{Name="Palette",BackgroundTransparency=1,Size=d(1,0,0,42),LayoutOrder=k,Visible=l.Visible})
g(at(m,{Name="Label",Text=l.Text,FontFace=ay,TextSize=13,Size=d(1,0,0,18)}),{TextColor3="TextSecondary"})
local n=b("TextButton",{Name="Ramp",AnchorPoint=ad(0,1),Position=d(0,0,1,0),Size=d(1,0,0,20),BackgroundColor3=as(1,1,1),ZIndex=2},m)
ap.Bind(b("UICorner",{},n),b4)
g(b("UIGradient",{},n),{Color=a5})
local o=g(ap.Border(n,.6),{Color="Rim"})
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
local function cB(i,j)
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
b1()
bA()
if i.ActiveLoading then
bh()end end
local function cC(i,j,k,l)
local m=b("ScreenGui",{Name="FishyUI",ResetOnSpawn=false,IgnoreGuiInset=true,ClipToDeviceSafeArea=false,ZIndexBehavior=Enum.ZIndexBehavior.Sibling,DisplayOrder=l and 1000 or 100})
local n=b("Frame",{Name=j,BackgroundTransparency=1,AnchorPoint=ad(.5,.5),Visible=false,ZIndex=1},m)
local o=b("UIScale",{Scale=1},n)
bC(n,22,"ShadowTransparency",0)
local p=b("Frame",{Name="Main",Size=ag(1,1),ClipsDescendants=true,ZIndex=1},n)
local q=ca(p,k,50,true)
local r=b("Frame",{Name="Sheen",Size=d(1,0,.55,0),BackgroundColor3=as(1,1,1),ZIndex=2},p)
local s=an(r,k)
g(b("UIGradient",{Rotation=90},r),{Transparency=cn})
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
x=b("Frame",{Name="Tooltip",Size=c(0,0),AutomaticSize=aB.XY,Visible=false,ZIndex=50},t)
local C=bs(x,8,20)
C.Edge.Position,C.Edge.Size=c(-9,-6),d(1,18,1,12)
C.Specular.Position=d(.5,0,0,-5)
b("UIPadding",{PaddingTop=ao(0,6),PaddingBottom=ao(0,6),PaddingLeft=ao(0,9),PaddingRight=ao(0,9)},x)
y=g(at(x,{FontFace=ay,TextSize=12,TextWrapped=true,TextTruncate=aJ.None,AutomaticSize=aB.Y,ZIndex=51}),{TextColor3="TextSecondary"})
z=b("UIScale",{Scale=1},x)
A=co{{x,"BackgroundTransparency","PopupClear"},{C.Border,"Transparency","BorderTransparency"},{C.Specular,"BackgroundTransparency"},{C.Edge,"ImageTransparency","EdgeTransparency"},{y,"TextTransparency"}}end
local C,D,E=nil,0,0
function i:ShowTooltip(F,G)
C=F
D+=1
local H=D
aw(os.clock()-E<.3 and.05 or.35,function()
if H~=D or C~=F or not F.Parent or next(b_)then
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
cB(self,i.Theme)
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
if i.DisableSearch then
f.HeaderButtons-=1
f.HeaderReserve-=f.HeaderButton end
if m then
f.SidebarWidth,f.HeaderButton,f.PageHeaderHeight,f.FooterHeight,f.PagePadding=172,36,48,0,10
f.HeaderReserve=f.PagePadding+f.HeaderButtons*f.HeaderButton+8 end
local n=bi()
local o=ad(i.Size.X.Scale*n.X+i.Size.X.Offset,i.Size.Y.Scale*n.Y+i.Size.Y.Offset)
o=ad(ae(o.X,f.MinWindow.X),ae(o.Y,f.MinWindow.Y))
local p,q,r,s,t,u=cC(k,"Window",i.CornerRadius,i.AlwaysOnTop)
self.ScreenGui=p
q.Position=i.Center and ag(.5,.5)or(i.Position+c(o.X/2,o.Y/2))
q.Size=c(o.X,o.Y)
local v=b("Frame",{Name="BrandHeader",BackgroundTransparency=1,Position=c(f.SidebarInset+6,10),Size=d(0,f.SidebarWidth-f.SidebarInset*2,0,f.BrandHeight-14),ZIndex=6},s)
local w,x=i.Brand~="",i.Title~=""and i.Title or"FishyUI"
local y=i.Icon and aF(v,i.Icon,nil,28,6)
local z=y and 37 or 0
if y then
y.Position=d(0,12,.5,0)
if y.ImageRectSize.X>0 then
g(y,{ImageColor3="Accent"})end end
local A=g(at(v,{Name="Title",Text=x,TextSize=16,AnchorPoint=ad(0,.5),Position=d(0,z,.5,w and-9 or 0),Size=d(1,-z,0,20),ZIndex=6}),{TextColor3="TextPrimary"})
local B
if w then
B=g(at(v,{Name="Brand",Text=i.Brand,FontFace=ay,TextSize=11,AnchorPoint=ad(0,.5),Position=d(0,z,.5,10),Size=d(1,-z,0,14),ZIndex=6}),{TextColor3="TextMuted"})end
local C=f.PageHeaderHeight+2-f.SidebarPad
local D=b("ScrollingFrame",{Name="Sidebar",BackgroundTransparency=1,Position=c(f.SidebarInset-f.SidebarPad,C),CanvasSize=d(),ScrollBarThickness=0,ScrollingDirection=aX.Y,ZIndex=5},s)
local E=ao(0,f.SidebarPad)
b("UIPadding",{PaddingTop=E,PaddingBottom=E,PaddingLeft=E,PaddingRight=E},D)
local F=g(b("Frame",{Name="SidePlate",Position=c(8,8),Size=d(0,f.SidebarWidth-8,1,-16),ZIndex=1},s),{BackgroundColor3=cs"Sidebar",BackgroundTransparency=function()
return a.Painted.Sidebar and.2 or 1-aa.CardFill*.84 end})
ap.Corner(F,10,"CardCorner",12)
g(b("UIGradient",{},F),a6("Sidebar",90))
local G=b("Frame",{Name="Content",BackgroundTransparency=1,Position=c(f.SidebarWidth,0),Size=d(1,-f.SidebarWidth,1,-f.FooterHeight),ClipsDescendants=true,ZIndex=5},s)
local H=b("Frame",{Name="DragLayer",BackgroundTransparency=1,Size=ag(1,1),ZIndex=100},q)
k.Sidebar,k.Content,k.DragLayer=D,G,H
local I=g(at(s,{Name="Footer",Text=i.Footer,FontFace=ay,TextSize=11,AnchorPoint=ad(0,1),Visible=not m,ZIndex=15}),{TextColor3="TextMuted"})
local function J()
if m then
return end
local K=f.SidebarWidth-f.SidebarInset*2-12
local L=aD(I.Text,11,av.GothamMedium)<=K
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
if not aP(P)or k.Customizing then
return end
M=true
O(true)
local Q,R,S,T=P.Position,q.Position,q.Size.X.Offset,q.Size.Y.Offset
aV(P,function(U)
local V=r.Scale
local W=a3()
local X=U-Q
local Y=af(S+X.X/V,f.MinWindow.X,ae(f.MinWindow.X,W.X*f.ViewportFill/V))
local Z=af(T+X.Y/V,f.MinWindow.Y,ae(f.MinWindow.Y,W.Y*f.ViewportFill/V))
q.Size=c(Y,Z)
q.Position=k.KeepInReach(d(R.X.Scale,R.X.Offset+(Y-S)*V/2,R.Y.Scale,R.Y.Offset+(Z-T)*V/2),V)end,function()
M,N=false,r.Scale
O(false)end)end)
local function P(Q)
local R,S=a3(),q.Size
return(f.HeaderReserve+f.Grip-S.X.Offset)*Q,R.X-(f.SidebarInset+8+f.Grip)*Q,m and 6 or af(R.Y-S.Y.Offset*Q,0,cr()),R.Y-(v.Position.Y.Offset+30)*Q end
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
local cK=k.KeepInReach(q.Position+c(X.X*.08,X.Y*.08),r.Scale)
cK=d(cK.X.Scale,ah(cK.X.Offset+.5),cK.Y.Scale,ah(cK.Y.Offset+.5))
U,k.RestAt=cK,cK
S(cK,X,ax.Glide)end
local W
local function X(Y,Z,_)
W=Y
aV(Y,function(cK)
if W==Y then
Z(cK)end end,function(cK)
if W==Y then
_(cK)end end)end
function k:BindDrag(Y)
Y.InputBegan:Connect(function(Z)
if not aP(Z)or k.Customizing or e.CantDragForced then
return end
if k.GoingHome then
k.GoingHome:Cancel()end
if k.Shape=="up"then
return k.PullSheet(Z)end
R.seen=nil
local _,cK=Z.Position,q.Position
local cL,cM=Q(cK,r.Scale)
local cN,cO,cP,cQ=P(r.Scale)
cP,cQ=ai(cP,cM)-cM,ae(cQ,cM)-cM
local cR=false
X(Z,function(cS)
local cT=cS-_
cR=cR or cT.Magnitude>2
local cU=af(cT.Y,cP,cQ)
cU+=math.sign(cT.Y-cU)*T(ak(cT.Y-cU),24)
q.Position=cK+c(cT.X,cU)end,function(cS)
if cR then
V(cK,cS)end end)end)end
v.Active=true
k:BindDrag(v)
local Y,Z=1,nil
function k.PullSheet(_)
R.seen=nil
local cK=k.RestAt or q.Position
local cL,cM=_.Position.Y-q.Position.Y.Offset+cK.Y.Offset,0
X(_,function(cN)
cM=cN.Y-cL
q.Position=cK+c(0,cM>0 and cM or-T(-cM,10))end,function(cN)
if cN.Y>-200 and(cM>90 or cM>12 and cN.Y>700)then
k.AfterPour=function()
q.Position=cK end
e:Toggle(false)elseif cM~=0 then
S(cK,cN,ax.Move)end end)end
function k.Arrange()
if not m then
return end
W,k.AfterPour=nil,nil
local _=a3()
local cK=_.Y>_.X
local cL=cK and"up"or"side"
if k.Shape~=cL then
k:ClosePopup()end
k.Shape=cL
if cK then
Y=af((_.X-12)/322,1,1.25)
local cM=ai(_.Y*.72,640)
q.Size=c(ah((_.X-12)/Y),ah(cM/Y))
q.Position=d(.5,0,1,-ah(cM/2)-4)else
Y=af((_.X-16)/636,1,1.25)
local cM,cN=ai(_.X-16,820),_.Y-12
q.Size=c(ah(cM/Y),ah(cN/Y))
q.Position=k.KeepInReach(U or ag(.5,.5),k:FitScale())end
k.RestAt=q.Position
r.Scale=k:FitScale()
v.Visible=not cK
local cM=0
if cK then
local cN=60
D.Position,D.Size=d(0,6,1,-cN-8),d(1,-12,0,cN+4)
D.ScrollingDirection=aX.X
F.Position,F.Size=d(0,6,1,-cN-6),d(1,-12,0,cN)
G.Position,G.Size=c(0,8),d(1,0,1,-cN-18)
if not Z then
Z=g(b("Frame",{Name="Grabber",AnchorPoint=ad(.5,0),Position=d(.5,0,0,6),Size=c(34,4),BackgroundTransparency=.5,ZIndex=22},s),{BackgroundColor3="Rim"})
an(Z,2)end else
local cN=bx.TopbarInset
local cO,cP=(_.X-q.Size.X.Offset*Y)/2,6
local cQ=if cN.Min.X>cO+20 then ae(0,(cN.Max.Y-cP)/Y-8)else 0
local cR=f.BrandHeight+2+cQ
v.Position=c(f.SidebarInset+6,12+cQ)
D.Position,D.Size=c(8,cR-f.SidebarPad),d(0,f.SidebarWidth-8,1,-cR-8+f.SidebarPad)
D.ScrollingDirection=aX.Y
F.Position,F.Size=c(8,8),d(0,f.SidebarWidth-8,1,-16)
G.Position,G.Size=c(f.SidebarWidth,0),d(1,-f.SidebarWidth,1,0)
cM=ae(0,math.ceil((cN.Min.X-cO)/Y)-f.SidebarWidth-f.PagePadding)end
k.TitleIndent=cM
if Z then
Z.Visible=cK end
for cN,cO in ab{k.MinimizeButton,k.CustomizeButton,k.SearchButton or nil}do
cO.Position=d(1,cO.Position.X.Offset,0,cK and 14 or 6)end
k.HeaderKey.Position=d(1,-10,0,cK and 17 or 9)
if k.ArrangeTabs then
k.ArrangeTabs()end
k.AskAgain()end
local _=g(b("Frame",{Name="HeaderKey",AnchorPoint=ad(1,0),Position=d(1,-f.PagePadding,0,15),Size=c(f.HeaderButtons*f.HeaderButton,30),BackgroundTransparency=.88,ZIndex=19},s),{BackgroundColor3="LensTint"})
an(_,10)
g(b("UIStroke",{Transparency=.7},_),{Color="Rim"})
for cK=1,f.HeaderButtons-1 do
g(b("Frame",{Name="Split",Position=d(cK/f.HeaderButtons,0,0,8),Size=d(0,1,1,-16),BackgroundTransparency=.8,ZIndex=20},_),{BackgroundColor3="Rim"})end
k.HeaderKey=_
local cK=ce(s,"Minimize",0)
local cL=g(b("Frame",{Name="Bar",AnchorPoint=ad(.5,.5),Position=ag(.5,.5),Size=c(11,2),ZIndex=21},cK),{BackgroundColor3="TextPrimary"})
an(cL,1)
cK.MouseEnter:Connect(function()
ac(cL,h.Hover,{Size=c(13,2)})end)
cK.MouseLeave:Connect(function()
ac(cL,h.Leave,{Size=c(11,2)})end)
cK.MouseButton1Click:Connect(function()
e:Toggle(false)end)
local cM=ce(s,"Customize",1)
a.CustomizeSign(cM,21)
cM.MouseButton1Click:Connect(function()
e:OpenCustomize()end)
local cN=not i.DisableSearch and ce(s,"Search",2)
local cO=cN and aF(cN,"search",nil,15,21)
if cO then
cO.Position=ag(.5,.5)
g(cO,{ImageColor3="TextPrimary"})end
k.MinimizeButton,k.CustomizeButton,k.SearchButton=cK,cM,cN
if i.UnlockMouseWhileOpen then
cK.Modal=true end
function k:OnThemeChanged()end
self.Tabs,self.Dialogues={},{}
local cP=getmetatable(self).__index
setmetatable(self,{__index=function(cQ,cR)
if cR~="KeybindFrame"and cR~="KeybindMenu"and cR~="KeybindContainer"or cQ.Unloaded then
return cP(cQ,cR)end
aU.KeybindFrame(p)
return rawget(cQ,cR)end})
function k:FitScale()
if m then
return Y*ai(1,e.DPIScale)end
local cQ=a3()
local cR=q.Size
return ai(N or e.DPIScale,ae(.4,ai(cQ.X*f.ViewportFill/cR.X.Offset,cQ.Y*f.ViewportFill/cR.Y.Offset)))end
function j:_rescale()
N=nil
k.Arrange()
if k.Customizing then
return k.Customizing.Place(true)end
local cQ=k:FitScale()
local cR=if m then k.RestAt else k.KeepInReach(k.CustomizeHome or q.Position,cQ)
ac(r,h.Now,{Scale=cQ})
ac(q,h.Now,{Position=cR})
r.Scale,q.Position=cQ,cR end
az.Start()
aU.Tabs(k)
aU.Pill(k)
if cN then
aU.Search(k,cN)end
aU.Dialog(k)
k.Pods={}
k.OpenAttachments=function()end
k.PinControl=function()end
aU.Customize(k)
k.OpenCursors=function()end
bM,bN=nil,nil
bO(p)
j:_rescale()
local function cQ()
bM,bN=nil,nil
j:_rescale()
k.OnViewportChanged()end
local cR=bV.CurrentCamera
if cR then
e:GiveSignal(cR:GetPropertyChangedSignal"ViewportSize":Connect(cQ))end
e:GiveSignal(p:GetPropertyChangedSignal"AbsoluteSize":Connect(cQ))
if m then
e:GiveSignal(bx:GetPropertyChangedSignal"TopbarInset":Connect(cQ))end
e:GiveSignal(aN.InputBegan:Connect(function(cS)
if not e.PlayerActed and q.Visible and aP(cS)then
local cT,cU,cV=cS.Position,q.AbsolutePosition,q.AbsoluteSize
e.PlayerActed=cT.X>=cU.X and cT.Y>=cU.Y and cT.X<=cU.X+cV.X and cT.Y<=cU.Y+cV.Y end
if aN:GetFocusedTextBox()then
return end
if cS.KeyCode==Enum.KeyCode.F and k.OpenSearch and not k.Listening and aN:IsKeyDown(Enum.KeyCode.LeftControl)then
k:OpenSearch()end
local cT=cG(e.ToggleKeybind)
if cT and cS.KeyCode==cT and not k.Listening then
e:Toggle()end end))
local cS
function j:SetCornerRadius(cT)
e.CornerRadius=cT
t.Corner.CornerRadius=ao(0,cT)
t.Specular.Size=d(1,-cT*4,0,1)
t.Edge.SliceScale=ae(cT,1)/f.SliceBaseRadius
u.CornerRadius=ao(0,cT)
if cS then
cS.UICorner.CornerRadius=u.CornerRadius end
if k.Customizing then
k.Customizing.Corner(cT)end end
local function cT()
A.Text=k.Slim and(y and""or a.Initial(x))or x end
function j:SetFooter(cU)
I.Text=cU
J()end
local function cU()
A.Text=k.Slim and(y and""or a.Initial(x))or x end
function j:SetTitle(cV)
x=cV
cU()
k.RetitlePill(cV)end
j.ChangeTitle=j.SetTitle
function j:Toggle(cV)
e:Toggle(cV)end
local cV=f.SidebarWidth
function j:GetSidebarWidth()
return f.SidebarWidth end
function j:IsSidebarCompacted()
return k.Slim==true end
function j:SetCompact(cW)
j:SetSidebarWidth(cW and 0 or cV)end
function j:SetSidebarWidth(cW)
if m then
return end
local cX=cW<104
if cX then
cW=56 else
cW=ah(af(cW,148,ae(148,q.Size.X.Offset-392)))
cV=cW end
f.SidebarWidth=cW
v.Size=c(cW-f.SidebarInset*2,f.BrandHeight-14)
F.Size,G.Position=d(0,cW-8,1,-16),c(cW,0)
J()
k.Slim,k.Flat=cX,cX
cU()
A.Position=d(0,cX and 8 or z,.5,w and not cX and-9 or 0)
if y then
y.Position=d(0,cX and 14 or 12,.5,0)end
if B then
B.Visible=not cX end
k.SlimTabs()end
function j:SetBackgroundImage(cW)
if not cS then
cS=b("ImageLabel",{Name="Picture",BackgroundTransparency=1,Size=ag(1,1),ScaleType=Enum.ScaleType.Crop,ImageTransparency=.7,ZIndex=1},s)
an(cS,e.CornerRadius)end
cS.Image=bZ(cW)or""end
if(i.BackgroundImage or"")~=""then
j:SetBackgroundImage(i.BackgroundImage)end
function j:SetAnimations()end
function j:SetSnapping()end
function j:SetAlwaysOnTop(cW)
j.AlwaysOnTop=cW
p.DisplayOrder=cW and 1000 or 100 end
j._W=k
j.Holder=q
j.Main,j.MainFrame=s,q
function j:ShowSetup(cW)
if cW then
cW()else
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
aG(t,u)
u.Rank=v
local w=#t+1
for x=#t,1,-1 do
if t[x].Rank>v then
w=x end end
aj(t,w,u)end
local function t()
return 1-(1-cd())*.6 end
local u=b("Frame",{Name="Indicator",BackgroundTransparency=1,Size=d(1,0,0,f.TabHeight),Visible=false,ZIndex=6},k)
local v=bc(u,f.TabRadius,6,true)
bG(v,7,28,28).Position=d(0,f.RailX,.5,0)
local w=a.Grain(v,7,78,30,424,aY(0,1,.3,.9,1,.3),{ImageColor3="Accent",ImageTransparency=function()
return a.Faint(.25)end})
if w then
w.AnchorPoint=ad(1,.5)
w.Position=d(1,i.Phone and-6 or-30,.5,0)end
local x=bH(u,v,bX.TabLens)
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
B=bH(D,z,bX.Slot)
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
I(G.Entry,"Size",d(1,0,0,f.TabHeight+K))end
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
H=bG(k,5,44,27)end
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
R.Position=c(f.LabelX+8,0)
aw(.06+P*.035,function()
if N.EffectToken~=O then
return end
ac(R,h.Enter,{TextTransparency=0,Position=c(f.LabelX,0)})end)end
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
self.x,self.vx=am.Solve(self.x,self.vx,_.X,ax.Move,1,W)
self.y,self.vy=am.Solve(self.y,self.vy,_.Y,ax.Move,1,W)
if ak(_.X-self.x)+ak(_.Y-self.y)>.4 or ak(self.vx)+ak(self.vy)>8 then
return true end
X.releasing()
return false end
self.x,self.y=X.start.X+X.dx,X.start.Y+X.dy
local _=k.Position
local cK=Z and i.Holder.Size.X.Offset+k.Size.X.Offset or i.Holder.Size.Y.Offset+k.Size.Y.Offset
cK-=o*2
local cL=(Z and self.x-_.X.Offset or self.y-_.Y.Offset)-o
local cM,cN=Z and I or f.TabHeight,ae(0,(G or 0)-cK)
local cO=if cL<16 then cL-16 elseif cL+cM>cK-16 then cL+cM-cK+16 else 0
local cP=R()
local cQ=af(cP+af(cO*12,-520,520)*W,0,cN)
local cR=cO~=0 and ak(cQ-cP)>.01
if cR then
k.CanvasPosition=(Z and ad(cQ,0)or ad(0,cQ))*n.Scale end
local cS=Z and ak(X.dy)>90 or not Z and self.x-_.X.Offset>144
local cT=table.clone(X.first)
aG(cT,Y)
local cU=cS and X.slot0 or U(cL+cQ,cT)
if cU~=X.slot then
X.slot=cU
aj(cT,cU,Y)
X.order=cT
K(true,cT)
au"Tick"end
return cR end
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
for _,cK in ab(X.Sections)do
cK.Label.TextTransparency=1 end end
local _=S(Y and X.Entry.Position.X.Offset or X.Entry.Position.Y.Offset)
local cK=Y and I or k.Size.X.Offset-o*2
p={tab=X,width=cK,wasOpen=Z,start=_,dx=0,dy=0,first=table.clone(j.Tabs),order=j.Tabs,began=os.clock()}
p.slot0=table.find(j.Tabs,X)
p.slot=p.slot0
V.x,V.y,V.vx,V.vy=_.X,_.Y,0,0
X.Entry.Parent,X.Entry.AnchorPoint=m,ad(.5,0)
X.Entry.Size=c(cK,Y and k.Size.Y.Offset-o*2 or f.TabHeight)
X.Drawer.Size=d(1,0,0,0)
X.Entry.Position=c(_.X+cK/2,_.Y)
X.EntryScale=X.EntryScale or b("UIScale",{Scale=1},X.Entry)
X.LiftShadow=X.LiftShadow or bC(X.Entry,14,1,8)
ac(X.EntryScale,h.Enter,{Scale=f.LiftScale})
ac(X.LiftShadow,h.Enter,{ImageTransparency=.35})
X.LiftRim=X.LiftRim or g(b("UIStroke",{ApplyStrokeMode=aS.Border,Transparency=1},X.Button),{Color="Rim"})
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
local cK=p
if not cK then
return end
local cL=cK.tab
if _ then
cK.order=cK.first
K(true,cK.order)end
local function cM()
if p~=cK then
return end
p=nil
local cN=false
for cO,cP in ab(cK.order)do
cN=cN or j.Tabs[cO]~=cP end
j.Tabs=cK.order
local cO=0
for cP,cQ in ab(q)do
if cQ.Visible then
cO+=1
q[cP]=cK.order[cO]end end
cL.Entry.Parent,cL.Entry.AnchorPoint=k,i.Shape=="up"and Vector2.zero or ad(.5,0)
cL.Mover:Fresh()
cL.Mover:Go(cL.SlotY,0)
cL.Mover:Render()
ac(cL.EntryScale,h.Move,{Scale=1})
ac(cL.LiftShadow,h.Move,{ImageTransparency=1})
ac(cL.Button,h.Move,{BackgroundTransparency=1})
aw(h.Move.Time,function()
if not(p and p.tab==cL)then
cL.Button.BackgroundColor3=aa.LensTint end end)
ac(cL.LiftRim,h.Move,{Transparency=1})
T(false)
k.ScrollingEnabled=true
if cK.wasOpen and j.ActiveTab==cL and#cL.Sections>0 then
M(cL)end
K(not Y)
for cP,cQ in ab(j.Tabs)do
L(cQ)end
if not cN then
return end
local cP=j:GetTabOrder()
if j.OnTabOrderChanged then
return task.spawn(j.OnTabOrderChanged,cP)end
aI.TabOrder[i.Info.Title]=cP
bt()end
if Y then
return cM()end
if cK.releasing then
return end
cK.releasing=cM
Z=Z/n.Scale
V.vx,V.vy=af(Z.X,-900,900),af(Z.Y,-900,900)
au"Drop"
am.Wake(V)end
i.EndTabDrag=function()
X(true)end
local Y=false
local function Z()
local _=aI.TabOrder[i.Info.Title]
if Y or al(_)~="table"then
return end
Y=true
task.defer(function()
Y=false
if not e.Unloaded and not j.OnTabOrderChanged and not j.Ordered then
j:_order(_)end end)end
local function _(cK,cL,cM,cN)
if al(cK)=="table"then
return cK end
return{Name=cK,Icon=cL,Description=cM,Order=cN}end
local function cK(cL)
cL.Own.Scope.hidden=true
if cL.ActiveSubTab then
cL.ActiveSubTab.Own.Scope.hidden=true end end
local function cL()
task.defer(function()
local cM=j.Tabs[1]
if cM and not j.ActiveTab and not e.Unloaded then
cM:Show()end end)end
local function cM()
j.Tabs=r()
i.RefillPill()
y()
K(true)end
local function cN(cO,cP)
local cQ,cR,cS=cO.Own,nil,nil
cQ:Mount(function()
local cT=b("Frame",{Name="Columns",BackgroundTransparency=1,Size=d(1,0,0,0),AutomaticSize=aB.Y,LayoutOrder=2},not cO.ParentTab and cO.Frame or nil)
local function cU(cV)
local cW=b("Frame",{Name=cV,BackgroundTransparency=1,AutomaticSize=aB.Y},cT)
b("UIListLayout",{Padding=ao(0,f.ColumnGap),SortOrder=Enum.SortOrder.LayoutOrder},cW)
return cW end
cR,cS=cU"Left",cU"Right"
cO.Columns,cO.Left,cO.Right,cO.Sides=cT,cR,cS,{cR,cS}
i.ArrangeColumns(cO)end)
cO.Groupboxes={}
local function cT(cU)
local cV=cU==2 or al(cU)=="string"and cU:lower()=="right"
return function()
return cV and cS or cR end end
local function cU(cV,cW,cX,cY,cZ,c_)
return{Side=cV,Name=cW,IconName=cX,Visible=cY,Collapsed=cZ,DisableCollapsing=c_}end
function cO:AddGroupbox(cV)
local cW=cA(i,cQ,cT(cV.Side),cO:NextOrder(),cV,cO.Groupboxes)
cP(cW.Name,cW)
return cW end
function cO:AddLeftGroupbox(...)
return cO:AddGroupbox(cU(1,...))end
function cO:AddRightGroupbox(...)
return cO:AddGroupbox(cU(2,...))end
function cO:AddTabbox(cV)
cV=cV or{}
local cW=b3(i,cQ,cT(cV.Side),cO:NextOrder(),cV)
local cX=cP(cV.Name or"Tabbox",cW)
if cV.Name then
return cW end
local cY,cZ=cW.AddTab,cW.Relist
local function c_()
local c0={}
for c1,c2 in ab(cW.Tabs)do
if c2.Visible then
aj(c0,c2.Name)end end
cX.Title=table.concat(c0," / ")
if cX.Label then
cX.Label.Text=cX.Title end end
function cW.Relist()
c_()
cZ()end
function cW:AddTab(...)
local c0,c1=cY(cW,...)
c_()
return c0,c1 end
return cW end
function cO:AddLeftTabbox(cV)
return cO:AddTabbox{Side=1,Name=cV}end
function cO:AddRightTabbox(cV)
return cO:AddTabbox{Side=2,Name=cV}end
local cV,cW
local function cX(cY)
local function cZ()
return if cV.IsNormal then bq()else aa.Warning end
if not cW then
if cY.Visible==false then
return end
local c_=b("Frame",{Name="WarningBox",Size=d(1,0,0,0),AutomaticSize=aB.Y,LayoutOrder=1,Visible=false},cO.Frame)
g(bF(c_,f.CardRadius),{Color=cZ,Transparency=function()
return.6 end})
local c0=b("Frame",{BackgroundTransparency=1,Size=d(1,0,0,0),AutomaticSize=aB.Y},c_)
b("UIPadding",{PaddingTop=ao(0,11),PaddingBottom=ao(0,12),PaddingLeft=ao(0,52),PaddingRight=ao(0,14)},c0)
a0(c0,2)
local c1=g(b("Frame",{Name="Tile",BackgroundTransparency=.8,Position=c(12,12),Size=c(28,28),ZIndex=3},c_),{BackgroundColor3=cZ})
an(c1,8)
cW={Box=c_,Tile=c1}
cW.Title=g(at(c0,{TextSize=14,Size=d(1,0,0,18),LayoutOrder=1}),{TextColor3="TextPrimary"})
cW.Text=g(at(c0,{FontFace=ay,TextSize=13,RichText=true,TextWrapped=true,TextTruncate=aJ.None,TextYAlignment=Enum.TextYAlignment.Top,Size=d(1,0,0,0),AutomaticSize=aB.Y,LayoutOrder=2}),{TextColor3="TextSecondary"})end
local c_=if cY.IsNormal then"info"else"triangle-alert"
if cW.Name~=c_ then
cW.Name=c_
if cW.Sign then
cW.Sign:Destroy()end
cW.Sign=aF(cW.Tile,c_,nil,17,4)
if cW.Sign then
cW.Sign.Position=ag(.5,.5)
g(cW.Sign,{ImageColor3=cZ})else
cW.Sign=g(at(cW.Tile,{Text=cY.IsNormal and"i"or"!",TextSize=15,TextXAlignment=aq.Center,Size=ag(1,1),ZIndex=4}),{TextColor3=cZ})end
cW.Tile.BackgroundColor3=cZ()
cW.Box:FindFirstChildOfClass"UIStroke".Color=cZ()end
cW.Box.Visible=cY.Visible~=false
cW.Title.Text=cY.Title or"Notice"
cW.Text.Text=cY.Text or""end
function cO:UpdateWarningBox(cY)
local cZ=cV~=nil
cV=aZ(cV or{},cY)
cV.Visible=(cY or{}).Visible
if cQ.Built then
cX(cV)elseif not cZ then
cQ:Mount(function()
cX(cV)end)end end
function cO:SelectSection(cY)
for cZ,c_ in ab(cO.Sections)do
if c_.Name==cY then
cQ:Build()
return cO:_select(c_)end end end end
local function cO(cP,...)
local cQ=_(...)
local cR,cS,cT=ar(cQ.Name or"Tab"),cQ.Icon,cQ.Description
i.EndTabDrag()
local cU=bJ(i)
cU.Name=cR
local cV=be(i,cU)
cU.Owner,cV.Own=cV,cU
cV.Name,cV.Description=cR,cT
cV.Sections,cV.Open,cV.EffectToken,cV.SlotY={},false,0,0
local cW=not cP and cQ.SubTabs==true
local function cX()
return j.ActiveTab==cV end
local cY=b("Frame",{Name="Tab_"..cR,AnchorPoint=ad(.5,0),BackgroundTransparency=1,Size=d(1,0,0,f.TabHeight),ZIndex=10},k)
local cZ=g(b("TextButton",{Name="Button",BackgroundTransparency=1,Size=d(1,0,0,f.TabHeight),ZIndex=10},cY),{BackgroundColor3="LensTint"})
an(cZ,f.TabRadius)
local function c_()
return cX()and aO()or aa.Glyph end
cV.IconImage=aF(cZ,cS,cR,f.IconSize+2,11)
if cV.IconImage then
cV.IconImage.Position=d(0,f.RailX,.5,0)
g(cV.IconImage,{ImageColor3=c_})
cV.Mark,cV.MarkColor=cV.IconImage,"ImageColor3"else
cV.MarkTile=g(b("Frame",{Name="Icon",AnchorPoint=ad(.5,.5),Position=d(0,f.RailX,.5,0),Size=c(22,22),ZIndex=11},cZ),{BackgroundColor3="LensTint",BackgroundTransparency=function()
return cX()and 1 or.9 end})
an(cV.MarkTile,7)
cV.Mark,cV.MarkColor=g(at(cV.MarkTile,{Text=a.Initial(cR),TextSize=12,TextXAlignment=aq.Center,TextTruncate=aJ.None,Size=ag(1,1),ZIndex=12},true),{TextColor3=c_}),"TextColor3"end
cV.Label=g(at(cZ,{Name="Label",Text=cR,TextSize=14,Position=c(f.LabelX,0),Size=d(1,-(f.LabelX+28),1,0),ZIndex=11}),{TextColor3=function()
return cX()and aa.TextPrimary or aa.TextSecondary end,FontFace=function()
return cX()and aC.Bold or aC.Medium end})
cV.Fold,cV.Chevron,cV.ChevronParts,cV.ChevronColor=b2(cZ,11,function()
return cX()and aa.TextSecondary or aa.TextMuted end)
cV.Chevron.Visible=false
local c0=b("Frame",{Name="Drawer",BackgroundTransparency=1,ClipsDescendants=true,Position=c(0,f.TabHeight),Size=d(1,0,0,0),ZIndex=10},cY)
cV.Entry,cV.Button,cV.Drawer=cY,cZ,c0
local c1,c2
local c3,c4=0,nil
function cV:_info(c5,c6)
cU:Build()
if not c5 then
local c7=cV.ActiveSubTab
c5,c6=cV.Name,c7 and c7.Description or cV.Description end
local c7=cV.PageTitle
local c8=c6 and c6~=""
c7.Text=c5
if i.Phone then
return i.PlaceTitle(cV)end
c7.Position=c(f.PagePadding+4,c8 and 9 or 0)
c7.Size=d(1,-(f.PagePadding+f.HeaderReserve),0,c8 and 24 or f.PageHeaderHeight)
if c8 and not c4 then
c4=g(at(c7.Parent,{FontFace=ay,TextSize=12,Position=c(f.PagePadding+4,33),Size=d(1,-(f.PagePadding+f.HeaderReserve),0,16),ZIndex=6}),{TextColor3="TextMuted"})end
if c4 then
c4.Text=c8 and c6 or""end end
cU:Mount(function()
c1=b("Frame",{Name="Page_"..cR,BackgroundTransparency=1,Size=ag(1,1),Visible=j.ActiveTab==cV,ZIndex=5})
local c5=b("Frame",{Name="Header",BackgroundTransparency=1,Active=true,Size=d(1,0,0,f.PageHeaderHeight),ZIndex=5},c1)
i:BindDrag(c5)
cV.PageTitle=g(at(c5,{Name="Title",TextSize=20,ZIndex=6}),{TextColor3="TextPrimary"})
cV:_info()
cV.Page=c1
if cP=="Custom"then
cV.Container=b("Frame",{BackgroundTransparency=1,Position=c(0,f.PageHeaderHeight),Size=d(1,0,1,-f.PageHeaderHeight),ZIndex=5},c1)
return end
c2=b("ScrollingFrame",{Name="Scroller",BackgroundTransparency=1,Position=c(0,f.PageHeaderHeight),Size=d(1,-4,1,-f.PageHeaderHeight),CanvasSize=d(),AutomaticCanvasSize=aB.Y,ScrollBarThickness=3,ScrollBarImageTransparency=.6,ScrollingDirection=aX.Y,ZIndex=5},c1)
g(c2,{ScrollBarImageColor3="Glyph"})
b("UIPadding",{PaddingTop=ao(0,2),PaddingBottom=ao(0,i.Phone and f.PagePadding or 2),PaddingLeft=ao(0,f.PagePadding),PaddingRight=ao(0,f.PagePadding-4)},c2)
b("UIListLayout",{Padding=ao(0,f.ColumnGap),SortOrder=Enum.SortOrder.LayoutOrder},c2)
cV.Scroller,cV.Frame,cV.Container=c2,c2,c1
if cP then
local c6=aA.NewCard(c2,"KeyCard",2)
cV.Frame,cV.Container=c6,c6 end
if cP or cW then
return end
c2:GetPropertyChangedSignal"CanvasPosition":Connect(function()
if os.clock()<c3 or#cV.Sections==0 then
return end
local c6,c7=c2.AbsolutePosition.Y,n.Scale
local c8=cV.Sections[1]
local c9=c8.Box.Card.AbsolutePosition.Y
for da,db in ab(cV.Sections)do
local dc=if db==cV.Sections[1]then c9 else db.Box.Card.AbsolutePosition.Y
if(dc-c6)/c7<=48 and dc>=c9 then
c8,c9=db,dc end end
Q(cV,c8,false)end)end)
cU.Attach=function()
c1.Parent=l end
local function c5(c6)
ac(c2,h.Move,{CanvasPosition=ad(0,af(c2.CanvasPosition.Y+c6,0,ae(0,c2.AbsoluteCanvasSize.Y-c2.AbsoluteSize.Y)))})end
local function c6(c7)
c3=os.clock()+h.Move.Time+.05
c5(c7.Box.Card.AbsolutePosition.Y-c2.AbsolutePosition.Y-2*n.Scale)end
function cV:_reveal(c7,c8)
if not c7 or not c2 then
return end
local c9,da=c7.AbsolutePosition.Y-c2.AbsolutePosition.Y,c2.AbsoluteSize.Y
if c9<0 or c9+c7.AbsoluteSize.Y>da then
c5(c9-da*.3)end
if not c8 then
return end
local db=b("Frame",{Name="Mark",BackgroundTransparency=1,Position=c(-6,-3),Size=d(1,12,1,6),ZIndex=9},c7)
an(db,8)
local dc=g(b("UIStroke",{Thickness=1.5,Transparency=1},db),{Color="Accent"})
ac(dc,h.Enter,{Transparency=.1})
aw(1.2,function()
ac(dc,h.Move,{Transparency=1})end)
aw(1.2+h.Move.Time,function()
db:Destroy()end)end
function cV:Show()
if p or cV.Destroyed then
return end
i.Beside(true)
i:HideTooltip()
if j.ActiveTab==cV then
if#cV.Sections>0 and not i.Flat then
if cV.Open then
N(cV)else
M(cV)end
K(true)end
return end
local c7=j.ActiveTab
aL.Release()
if c7 and rawget(c7,"Scroller")then
c7.Tall=f.PageHeaderHeight+c7.Scroller.AbsoluteCanvasSize.Y/n.Scale+10 end
cU:Open()
if cV.ActiveSubTab then
cV.ActiveSubTab.Own:Open()end
j.ActiveTab=cV
au"Tab"
for c8,c9 in ab(j.Tabs)do
if c9~=cV and c9.Open then
N(c9)end end
if c7 then
cK(c7)end
y()
P(c7 and c7.Host.Built and c7 or nil,cV,c7 and table.find(q,cV)<table.find(q,c7)and-1 or 1)
c1.Visible=true
if#cV.Sections>0 and not i.Flat then
M(cV)end
K(true)
if c7 then
L(c7)end
L(cV)end
function cV:Hide()
if not cX()then
return end
i.Beside(true)
cK(cV)
j.ActiveTab=nil
if c1 then
c1.Visible=false end
aL.Release()
if cV.Open then
N(cV)end
cM()
L(cV)
cL()end
function cV:Update()
local c7=not cV.Off
if c7==cV.Visible and c7 then
return end
i.EndTabDrag()
cV.Visible,cY.Visible=c7,c7
if not c7 then
cV:Hide()
O:Finish()end
if cV.Destroyed then
aG(q,cV)
if e.Tabs[cR]==cV then
e.Tabs[cR]=nil end end
cM()
cL()end
function cV:SetOrder(c7)
i.EndTabDrag()
s(q,cV,c7)
cM()end
cV:SetTooltip(cQ.Tooltip)
cZ.MouseEnter:Connect(function()
if j.ActiveTab~=cV and not p then
ac(cZ,h.Hover,{BackgroundTransparency=.94})
ac(cV.Label,h.Hover,{TextColor3=aa.TextPrimary})end end)
cZ.MouseLeave:Connect(function()
if p and p.tab==cV then
return end
ac(cZ,h.Leave,{BackgroundTransparency=1})
if j.ActiveTab~=cV then
ac(cV.Label,h.Leave,{TextColor3=aa.TextSecondary})end
x:SetPressed(false)end)
cZ.MouseButton1Down:Connect(function()
if j.ActiveTab==cV and not p then
x:SetPressed(true)end
cU:Build()end)
cZ.MouseButton1Up:Connect(function()
x:SetPressed(false)end)
cZ.MouseButton1Click:Connect(function()
if cV.SuppressClick then
cV.SuppressClick=false
return end
cV:Show()end)
cZ.InputBegan:Connect(function(c7)
if not aP(c7)or p then
return end
cV.SuppressClick=false
local c8,c9=c7.UserInputType==aH.Touch,c7.Position
local da,db,dc=false,false,nil
local function dd()
if p or db or e.Unloaded or#j.Tabs<2 or not cV.Visible then
return end
da,cV.SuppressClick=true,true
W(cV)end
if c8 then
dc=aw(f.DragHold,dd)end
aV(c7,function(de)
local df=de-c9
if not da and not db and df.Magnitude>=f.DragSlop then
if c8 then
db=true else
dd()end end
if not da or not p or p.releasing then
return end
p.dx,p.dy=df.X/n.Scale,df.Y/n.Scale
am.Wake(V)end,function(de,df)
if dc then
pcall(task.cancel,dc)end
if not da or not p then
return end
local dg=p.slot==p.slot0 and os.clock()-p.began<.25
X(dg,de,df)
if dg and not df then
cV:Show()end end)end)
local function c7(c8)
local c9=b("TextButton",{Name="Sub_"..c8.Name,BackgroundTransparency=1,Position=c(0,f.DrawerPadTop+(c8.Index-1)*f.SubHeight),Size=d(1,0,0,f.SubHeight),ZIndex=11},c0)
c8.Label=g(at(c9,{Name="Label",Text=c8.Title,FontFace=ay,TextSize=13,TextTransparency=cV.Open and 0 or 1,Position=c(f.LabelX,0),Size=d(1,-(f.LabelX+8),1,0),ZIndex=12}),{TextColor3=function()
return cV.ActiveSection==c8 and aa.TextPrimary or aa.TextMuted end})
c9.MouseEnter:Connect(function()
if cV.ActiveSection~=c8 then
ac(c8.Label,h.Hover,{TextColor3=aa.TextSecondary})end end)
c9.MouseLeave:Connect(function()
if cV.ActiveSection~=c8 then
ac(c8.Label,h.Leave,{TextColor3=aa.TextMuted})end end)
c9.MouseButton1Click:Connect(function()
Q(cV,c8,false)
c6(c8)end)end
local function c8()
local c9=b("Frame",{Name="Bead",BackgroundTransparency=1,Position=c(f.LabelX-12,0),Size=d(1,12-f.LabelX,0,f.BeadHeight),ZIndex=11},c0)
local da=bc(c9,8,11)
g(da,{BackgroundTransparency=function()
return cV.Open and t()or 1 end})
return c9,da end
function cV.BuildDrawer()
if cV.Bead then
return end
local c9,da=c8()
cV.BeadBody=da
cV.Bead=bH(c9,cV.BeadBody,bX.Bead)
for db,dc in ab(cV.Sections)do
c7(dc)end
if cV.ActiveSection then
cV.Bead:SetTarget(E(cV.ActiveSection.Index))
cV.Bead:Snap()end end
local c9={}
local function da()
if cV.Destroyed then
return end
local db={}
for dc,dd in ab(c9)do
if dd.Box.Visible then
aj(db,dd)
dd.Index=#db end end
cV.Sections=db
if not table.find(db,cV.ActiveSection)then
cV.ActiveSection=db[1]end
cV.Chevron.Visible=#db>0 and not i.Flat
if cV.Bead then
c0:ClearAllChildren()
cV.Bead=nil
if cV.Open then
cV.BuildDrawer()end end
if i.Shape~="up"then
K(true)end end
local function db(dc,dd)
local de=#cV.Sections+1
local df={Name=dc,Title=dc,Index=de,Box=dd}
aj(c9,df)
cV:Hold(dd)
function dd.Relist()
if dd.Destroyed then
aG(c9,df)end
da()end
if not dd.Visible then
return df end
aj(cV.Sections,df)
if de==1 then
cV.Chevron.Visible=not i.Flat end
if not cV.ActiveSection then
cV.ActiveSection=df end
if cV.Bead then
c7(df)end
if j.ActiveTab==cV and not cV.Open and not i.Flat then
cV.Open=true
cV.BuildDrawer()
cV.Fold(true)
cV.BeadBody.BackgroundTransparency=t()
for dg,dh in ab(cV.Sections)do
dh.Label.TextTransparency=0 end end
if i.Shape~="up"then
K(false)end
return df end
function cV:_select(dc)
Q(cV,dc,false)
c6(dc)end
if cP=="Key"then
function cV:AddKeyBox(dc)
local dd={}
local de=cV:AddInput(dd,{Placeholder="Key"})
e.Options[dd]=nil
cV:AddButton("Execute",function()
dc(de.Value)end)end elseif cW then
local dc=b3(i,cU,function()
return c2 end,2,{},true)
cU:Mount(function()
dc.Track.Position,dc.Track.Size=c(f.PagePadding,f.PageHeaderHeight+2),d(1,-f.PagePadding*2,0,30)
dc.Track.Parent=c1
c2.Position,c2.Size=c(0,f.PageHeaderHeight+44),d(1,-4,1,-f.PageHeaderHeight-44)end)
cV:Hold(dc)
cV.SubTabs=dc.Tabs
function dc.Opened(dd,de)
if de then
de.Own.Scope.hidden=true end
cV.ActiveSubTab=dd
if cV.Destroyed then
return end
if dd and not cU.Scope.hidden then
dd.Own:Open()end
if not cU.Built then
return end
c2.CanvasPosition=Vector2.zero
cV:_info()end
function cV:AddSubTab(...)
local dd,de=_(...),bJ(i)
local df=dc:AddTab(dd.Name or"Tab",dd.Icon)
de.Name,de.Owner=cR.."/"..df.Name,cV
df.Own,df.ParentTab,df.Sections,df.Description=de,cV,{},dd.Description
function de.Attach()
df.Columns.Parent,df.Scroller=df.Frame,c2
df.Frame.UIListLayout.Padding=ao(0,f.ColumnGap)end
cN(df,function(dg,dh)
local di={Name=dg,Title=dg,Box=dh}
dh.Within=df
df:Hold(dh)
aj(df.Sections,di)
function dh.Relist()
if dh.Destroyed then
aG(df.Sections,di)end end
return di end)
function df:_select(dg)
df:Show()
c6(dg)end
local dg=df.Show
function df:Show()
dg()
if not cX()then
cV:Show()end end
function df:SetOrder(dh)
s(dc.Tabs,df,dh)
dc.Arrange()end
df:SetOrder(tonumber(dd.Order)or#dc.Tabs)
df:SetTooltip(dd.Tooltip)
if dc.ActiveTab==df then
cV.ActiveSubTab,de.Scope.hidden=df,cU.Scope.hidden
if not de.Scope.hidden then
de:Schedule()end
if dd.Description and cU.Built then
cV:_info()end end
return df end elseif not cP then
cN(cV,db)end
cV.Mover=F(cV)
X(true)
s(q,cV,tonumber(cQ.Order)or#q+1)
j.Tabs=r()
e.Tabs[cR]=cV
Z()
if not j.ActiveTab then
j.ActiveTab=cV
cU.Scope.hidden=false
cU:Schedule()
y()end
if i.Shape=="up"then
i.DressTab(cV)end
if i.Slim then
i.SlimTabs()end
K(false)
L(cV,true)
return cV end
function j:AddTab(...)
return cO(nil,...)end
function j:AddKeyTab(...)
return cO("Key",...)end
function j:AddCustomTab(...)
local cP=cO("Custom",...)
return cP.Container,cP end
function j:ShowTabInfo(cP,cQ)
if j.ActiveTab then
j.ActiveTab:_info(ar(cP),cQ)end end
function j:HideTabInfo()
if j.ActiveTab then
j.ActiveTab:_info()end end
function i.SlimTabs()
i.EndTabDrag()
if w then
w.Visible=not i.Slim end
for cP,cQ in ab(q)do
if cQ.Open==i.Slim then
if cQ.Open then
N(cQ)elseif cQ==j.ActiveTab and#cQ.Sections>0 then
M(cQ)end end
cQ.Label.Visible=not i.Slim
cQ.Chevron.Visible=not i.Flat and#cQ.Sections>0
cQ:SetTooltip(cQ.Tooltip)end
K(false)end
function i.DressTab(cP)
local cQ=i.Shape=="up"
local cR,cS=cP.Button:FindFirstChild"Icon",cP.Label
cP.Button.Size=cQ and ag(1,1)or d(1,0,0,f.TabHeight)
if cR then
cR.Position=cQ and d(.5,0,0,19)or d(0,f.RailX,.5,0)end
bo[cS],cS.TextSize=nil,cQ and 11 or 14
if not cQ then
a9(cS)end
cS.TextXAlignment=cQ and aq.Center or aq.Left
cS.Position=cQ and c(1,35)or c(f.LabelX,0)
cS.Size=cQ and d(1,-2,0,15)or d(1,-(f.LabelX+20),1,0)
if not cQ then
cP.Entry.AnchorPoint=ad(.5,0)end end
function i.ArrangeColumns(cP)
local cQ=cP.Columns
if not cQ then
return end
local cR,cS=i.Shape=="up",cQ:FindFirstChildOfClass"UIListLayout"
if cR and not cS then
b("UIListLayout",{Padding=ao(0,f.ColumnGap),SortOrder=Enum.SortOrder.LayoutOrder},cQ)elseif cS and not cR then
cS:Destroy()end
for cT,cU in ab{"Left","Right"}do
local cV=cQ[cU]
if cR then
cV.LayoutOrder=cT end
cV.Size=cR and ag(1,0)or d(.5,-f.ColumnGap/2,0,0)
cV.Position=cR and d()or d(cT==1 and 0 or.5,cT==1 and 0 or f.ColumnGap/2,0,0)end end
function i.PlaceTitle(cP)
local cQ=f.PagePadding+4+(i.TitleIndent or 0)
cP.PageTitle.Position=c(cQ,0)
cP.PageTitle.Size=d(1,-(cQ+f.HeaderReserve),0,f.PageHeaderHeight)end
function i.ArrangeTabs()
if p then
i.EndTabDrag()end
local cP=i.Shape=="up"
y()
if H then
H.Visible=cP end
for cQ,cR in ab(q)do
i.DressTab(cR)
cR.Mover:Fresh()
if rawget(cR,"Columns")then
i.ArrangeColumns(cR)end
for cS,cT in ab(cR.SubTabs or{})do
if rawget(cT,"Columns")then
i.ArrangeColumns(cT)end end
if rawget(cR,"PageTitle")then
i.PlaceTitle(cR)end end
K(false)end
function j:GetTabOrder()
local cP={}
for cQ,cR in ab(q)do
cP[cQ]=cR.Name end
return cP end
function j:SetTabOrder(cP)
j.Ordered=true
j:_order(cP)end
function j:_order(cP)
X(true)
local cQ={}
for cR,cS in ab(cP)do
for cT,cU in ab(q)do
if cU.Name==cS then
aG(q,cU)
aj(cQ,cU)
break end end end
for cR,cS in ab(q)do
aj(cQ,cS)end
q=cQ
cM()end end
do
local i={Tuck={Length=62,Depth=9,Radius=5,Join=9},Rest={Length=104,Depth=40,Radius=15,Join=13},ListWidth=188,ListHead=44,ListFoot=42,ListRow=34,ListRadius=18,ListJoin=16,FloatHeight=42,Magnet=72,Catch=30,Pull=74,TuckAfter=4}
local j={Tuck={Length=66,Depth=11,Radius=6,Join=10},Rest={Length=110,Depth=44,Radius=16,Join=14},ListWidth=196,ListHead=46,ListFoot=38,ListRow=44,ListRadius=18,ListJoin=16,FloatHeight=46,Magnet=72,Catch=34,Pull=84,TuckAfter=4}
local k,l,m,n=bk,bb,bE,a_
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
local J=bC(I,17,"ShadowTransparency",1)
local K=b("Frame",{Name="Body",BackgroundColor3=as(1,1,1),Size=ag(1,1),ZIndex=2},I)
local L=aM()
local M=an(K,z.Rest.Radius)
g(b("UIGradient",{Rotation=90},K),{Color=b0})
local N=bB(K,z.Rest.Radius,.8,3)
local O=g(b("UIStroke",{Transparency=br()},K),{Color="Rim"})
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
local cK=_.Column<(W or 0)
local cL,cM=if cK then az.StrengthColor(W)else aa.Glyph,cK and 0 or.65
if Y then
ac(_.Frame,h.Leave,{BackgroundColor3=cL,BackgroundTransparency=cM})else
_.Frame.BackgroundColor3,_.Frame.BackgroundTransparency=cL,cM end end end
return U,function(Y,Z)
if Y==W and not Z then
return end
local _=W~=nil and not Z
W=Y
X(_)end end
local T=b("Frame",{Name="Face",BackgroundTransparency=1,AnchorPoint=ad(.5,.5),Position=ag(.5,.5),Size=ag(1,1),ZIndex=5},R)
local U=bG(T,5,28,28)
local V=g(b("ImageLabel",{Name="Icon",BackgroundTransparency=1,AnchorPoint=ad(.5,.5),Position=ag(.5,.5),Size=c(18,18),ScaleType=Enum.ScaleType.Fit,ZIndex=6},U),{ImageColor3=aO})
local W=g(t(U,{Name="Letter",TextSize=14,Size=ag(1,1),TextXAlignment=aq.Center,ZIndex=6}),{TextColor3=aO})
local X=b("Frame",{Name="Stats",BackgroundTransparency=1,AnchorPoint=ad(.5,.5),Position=ag(.5,.5),Size=ag(1,1),ZIndex=5},T)
local Y,Z=S(X)
local _=g(t(X,{Name="Ping",Text="--",TextSize=13,AnchorPoint=ad(.5,.5),Size=c(36,16),TextXAlignment=aq.Center,TextTruncate=aJ.None,ZIndex=5}),{TextColor3="TextPrimary"})
local cK=g(t(T,{Name="Label",Text=y,TextSize=14,AnchorPoint=ad(0,.5),Position=d(0,45,.5,0),Size=d(1,-116,0,20),Visible=false,ZIndex=5}),{TextColor3="TextPrimary"})
local cL,cM
local function cN()
cL=ai(180,math.ceil(aD(y,14,av.GothamBold)/a2()*1.06)+4)
cM=45+cL+14+11+8+34+8 end
cN()
local cO=b("Frame",{Name="Sliver",BackgroundTransparency=1,Position=ag(.5,.5),Visible=false,ZIndex=5},R)
local cP={}
local function cQ(cR,cS,cT)
cP[cR]={Frame=cS,Scale=b("UIScale",{Scale=cT},cS),Small=cT,On=false,Token=0}end
cQ("Full",T,0)
cQ("Stats",X,0)
cQ("Tuck",cO,0)
local function cR(cS,cT,cU,cV)
local cW=cP[cS]
if not cW or cT==cW.On then
return end
cW.On=cT
cW.Token+=1
local cX=cW.Token
if cV or not I.Visible then
if cW.Tween then
cW.Tween:Cancel()end
cW.Scale.Scale,cW.Frame.Visible=cT and 1 or cW.Small,cT elseif not cT then
cW.Tween=ac(cW.Scale,h.Press,{Scale=cW.Small})
aw(h.Press.Time,function()
if cX==cW.Token then
cW.Frame.Visible=false end end)else
aw(cU and h.Press.Time or 0,function()
if cX~=cW.Token then
return end
cW.Frame.Visible=true
cW.Tween=ac(cW.Scale,h.Enter,{Scale=1})end)end end
local cS={}
for cT=1,3 do
cS[cT]=b("Frame",{AnchorPoint=ad(.5,.5),Size=c(3,3),ZIndex=5},cO)
an(cS[cT],1)end
local cT=b("TextButton",{Name="Hitbox",BackgroundTransparency=1,ZIndex=6},I)
local cU
local function cV(cW)
local cX=az.Strength(az.Ping)
local cY=az.Ping and ar(ah(az.Ping+.5))or"--"
if E.mode=="Tuck"then
if cX~=E.sliverShown or cW then
E.sliverShown=cX
for cZ,c_ in ab(cS)do
c_.BackgroundColor3=if cZ<=ae(1,cX)then az.StrengthColor(cX)else aa.Glyph
c_.BackgroundTransparency=cZ<=ae(1,cX)and 0 or.6 end end
return end
Z(cX,cW)
if _.Text~=cY then
_.Text=cY end
if cU and E.mode=="List"then
cU.Refresh(cX,cY,cW)end end
g(cO,{BackgroundColor3=function()
task.defer(function()
if not e.Unloaded and I.Visible then
cV(true)end end)
return bq()end})
local cW,cX=ad(1,1),{0,0,0,0}
local function cY()
G=a.ScaleFor(z.ListWidth+24,260)
H.Scale=G
cW=F.AbsoluteSize
local cZ,c_=s.ScreenGui.AbsolutePosition,F.AbsolutePosition
local c0=c_+cW-(cZ+s.ScreenGui.AbsoluteSize)
cX={cZ.Y-c_.Y-10,c0.X-10,c0.Y-10,cZ.X-c_.X-10}
for c1,c2 in ab(cX)do
cX[c1]=ae(0,c2/G)end
cW/=G end
local function cZ(c_)
return if c_%2==1 then cW.X else cW.Y end
local function c_(c0)
if c0==k then
return 0 end
if c0==l then
return cW.X end
if c0==m then
return cW.X+cW.Y end
return cW.X*2+cW.Y end
local function c0()
return(cW.X+cW.Y)*2 end
local function c1(c2)
c2=c2%c0()
for c3=n,l,-1 do
if c2>=c_(c3)then
return c3,c2-c_(c3)end end
return k,c2 end
local function c2(c3)
local c4,c5=af(c3.X,0,cW.X),af(c3.Y,0,cW.Y)
local c6={c5,cW.X-c4,cW.Y-c5,c4}
local c7=k
for c8=2,4 do
if c6[c8]<c6[c7]then
c7=c8 end end
local c8=({c4,c5,cW.X-c4,cW.Y-c5})[c7]
return c_(c7)+c8,c6[c7],c7 end
local function c3(c4,c5)
local c6=c0()
return c4+ah((c5-c4)/c6+.5)*c6 end
local function c4(c5)
local c6,c7=c1(c5)
local c8=cZ(c6)
local c9=z.Rest.Length/2+z.Rest.Join+12
local da,db=c9,c8-c9
if e.IsMobile then
if c6==l then
db=ai(db,c8*.56)end
if c6==n then
da=ae(da,c8*.44)end
if c6==m then
da,db=ae(da,c8*.36),ai(db,c8*.64)end end
if da>db then
da,db=c8/2,c8/2 end
return c5+af(c7,da,db)-c7 end
local function c5(c6,c7,c8,c9)
if c6==k then
return c7,0,c8,c9 end
if c6==l then
return cW.X-c9,c7,cW.X,c8 end
if c6==m then
return cW.X-c8,cW.Y-c9,cW.X-c7,cW.Y end
return 0,cW.Y-c8,c9,cW.Y-c7 end
local function c6(c7,c8,c9)
local da,db=c1(c7)
local dc=cZ(da)
local dd=db+c8/2-dc
if dd<=0 then
dd=db+c8/2
if dd>=c8 then
return c5(da,db-c8/2,db+c8/2,c9+cX[da])end
da=(da-2)%4+1 end
local de=af(dd/c8,0,1)
local df,dg=c9+(c8-c9)*(1-de)^1.45,c9+(c8-c9)*de^1.45
local dh=da%4+1
local di,dj=df+cX[dh],dg+cX[da]
if da==k then
return cW.X-di,0,cW.X,dj end
if da==l then
return cW.X-dj,cW.Y-di,cW.X,cW.Y end
if da==m then
return 0,cW.Y-dj,di,cW.Y end
return 0,0,dj,di end
local function c7()
local c8=ae(1,#u.Tabs)*z.ListRow
return ai(z.ListHead+c8+z.ListFoot,cW.Y-2*z.ListJoin-16)end
local c8={0,0,0,0}
local c9,da={0,0,0,0},{0,0,0,0}
local db,dc,dd=0,0,0
local function de()
local df=E.mode
if df=="Window"then
local dg
da[1],da[2],da[3],da[4],dg=s.PillWindowRect(F,G)
dc,dd=e.CornerRadius*dg,0
return end
if not E.docked then
local dg,dh=cM,z.FloatHeight
if df=="List"then
dg,dh=z.ListWidth,c7()end
local di=af(E.at.X,dg/2+6,ae(dg/2+6,cW.X-dg/2-6))
local dj=af(E.at.Y,dh/2+6,ae(dh/2+6,cW.Y-dh/2-6))
da[1],da[2],da[3],da[4]=di-dg/2,dj-dh/2,di+dg/2,dj+dh/2
dc,dd=df=="List"and z.ListRadius or z.Rest.Radius,0
return end
local dg,dh=c1(E.s)
if df=="List"then
local di=dg%2==1
local dj,dk=di and z.ListWidth or c7(),di and c7()or z.ListWidth
local dl=dj/2
local dm=cZ(dg)
dh=af(dh,dl+z.ListJoin+4,ae(dl+z.ListJoin+4,dm-dl-z.ListJoin-4))
da[1],da[2],da[3],da[4]=c5(dg,dh-dl,dh+dl,dk+cX[dg])
dc,dd=z.ListRadius,z.ListJoin
return end
local di=df=="Tuck"and z.Tuck or z.Rest
local dj,dk=di.Depth,di.Length
if df=="Drag"then
dj+=af((E.pull or 0)*.42,0,26)elseif df=="Rest"then
dj+=(E.near and 4 or 0)-(E.press and 3 or 0)end
da[1],da[2],da[3],da[4]=c6(E.s,dk,dj)
local dl=ai(dh,cZ(dg)-dh)
local dm=df=="Drag"and af(1-dl/(dk*.55),0,1)or 0
E.corner=dm>0
dc,dd=di.Radius+(dj*.8-di.Radius)*dm,di.Join+9*dm end
local df
local dg
local function dh(di)
de()
local dj,dk,dl,dm=da[1],da[2],da[3],da[4]
di()
de()
c8[1]+=da[1]-dj
c8[2]+=da[2]-dk
c8[3]+=da[3]-dl
c8[4]+=da[4]-dm end
local di=false
E.Whole=true
function E:Step(dj)
if self.mode=="Hidden"then
self.s,self.sSpeed=self.sGoal,0
return false end
local dk=false
local dl,dm=self.s-self.sGoal,df and ax.Grip or self.glide or ax.Glide
if ak(dl)>.3 or ak(self.sSpeed)>4 then
dh(function()
self.s,self.sSpeed=am.Solve(self.s,self.sSpeed,self.sGoal,dm,1,dj)end)
dk=true else
self.s,self.sSpeed=self.sGoal,0
de()end
if self.corner~=di then
di=self.corner
self.Layout()end
local dn=self.mode=="Window"
for dp=1,4 do
local dq=da[dp]-c8[dp]
if ak(dq)>.15 or ak(c9[dp])>3 then
local dr=if dp<=2 then dq<0 else dq>0
c8[dp],c9[dp]=am.Solve(c8[dp],c9[dp],da[dp],dr and not dn and ax.Quick or ax.Move,1,dj)
dk=true else
c8[dp],c9[dp]=da[dp],0 end end
if ak(dc-db)>.1 then
db+=(dc-db)*(1-math.exp(-18*dj))
dk=true else
db=dc end
for dp,dq in ab(P)do
local dr=dq.want or 0
if ak(dr-dq.size)>.2 then
dq.size+=(dr-dq.size)*(1-math.exp(-26*dj))
dk=true else
dq.size=dr end end
return dk end
local function dj(dk,dl,dm,dn,dp,dq,dr,ds,dt,du,dv)
local dw=dl*2+(dm and 1 or 0)
if dk.key~=dw then
dk.key,dk.size=dw,0 end
local dx,dy,dz
if dl==k then
dx,dy,dz=dm and cW.X-dq or dn,dm and-c9[3]or c9[1],dr elseif dl==l then
dx,dy,dz=dm and cW.Y-dr or dp,dm and-c9[4]or c9[2],cW.X-dn elseif dl==m then
dx,dy,dz=dm and dn or cW.X-dq,dm and c9[1]or-c9[3],cW.Y-dp else
dx,dy,dz=dm and dp or cW.Y-dr,dm and c9[2]or-c9[4],dq end
dk.want=af(ai(dd+af(dy*.03,-5,16),dz-ds,dx),0,40)
if dd==0 then
dk.want=0 end
local dA=ah(ai(dk.size,ae(0,dx))+.5)
dk.Place(L,dl,dm,dA,ae(dn,0)-dt,ae(dp,0)-du,ai(dq,cW.X)-dt,ai(dr,cW.Y)-du,dv)end
function E:Render()
local dk,dl,dm,dn=ah(c8[1]+.5),ah(c8[2]+.5),ah(c8[3]+.5),ah(c8[4]+.5)
dm,dn=ae(dm,dk+4),ae(dn,dl+4)
local dp=self.docked and self.mode~="Window"
local dq={dp and dl<=1,dp and dm>=cW.X-1,dp and dn>=cW.Y-1,dp and dk<=1}
local dr=ah(ai(db,(dm-dk)/2,(dn-dl)/2)+.5)
local ds=dr+1
local dt,du=dq[n]and-ds or dk,dq[k]and-ds or dl
local dv,dw=dq[l]and cW.X+ds or dm,dq[m]and cW.Y+ds or dn
L(I,"Position",c(dt,du))
L(I,"Size",c(dv-dt,dw-du))
L(M,"CornerRadius",ao(0,dr))
L(N,"SliceScale",ae(dr,1)/f.SliceBaseRadius)
local dx=af(dr*1.3,12,28)
L(J,"SliceScale",dx/f.GlowRingInset)
L(J,"Size",d(1,dx*2,1,dx*2))
local dy,dz=(dq[n]and ds+cX[n]or 0),(dq[k]and ds+cX[k]or 0)
local dA,dB=(dq[l]and ds+cX[l]or 0),(dq[m]and ds+cX[m]or 0)
L(R,"Position",c(dy,dz))
L(R,"Size",d(1,-dy-dA,1,-dz-dB))
local dC={}
for dD=1,4 do
if dq[dD]then
dC[#dC+1]=dD end end
if#dC==0 or#dC>2 then
for dD,dE in ab(P)do
dE.want=0
L(dE.Clip,"Visible",false)
dE.key=nil end else
local dD,dE=dC[1],dC[2]or dC[1]
if dD==k and dE==n then
dD,dE=dE,dD end
dj(P[1],dD,false,dk,dl,dm,dn,dr,dt,du,dw-du)
dj(P[2],dE,true,dk,dl,dm,dn,dr,dt,du,dw-du)end
if self.opening then
self.opening(dk,dl,dm,dn)end
local dD=dg and self.mode~="Window"and ak(self.s-self.sGoal)<3 and ak(self.sSpeed)<40
for dE=1,4 do
dD=dD and ak(c8[dE]-da[dE])<2 end
if dD then
local dE=dg
dg=nil
task.defer(dE)end end
local function dk()
am.Wake(E)end
local dl,dm
local function dn(dp)
if dp then
pcall(task.cancel,dp)end end
local dp={}
local function dq(dr,ds,dt)
if dr.Position==ds then
return end
if dt and I.Visible then
dp[dr]=ac(dr,h.Hover,{Position=ds})else
if dp[dr]then
dp[dr]:Cancel()end
dr.Position=ds end end
local function dr()
local ds=E.mode
local dt,du,dv=ds=="List",ds=="Tuck",not E.docked
local dw=c1(E.s)
local dx=dv or dw%2==1
local dy=ds=="Drag"and not dv and E.corner
local dz=not dt and not du and ds~="Window"
local dA,dB=cP.Full.On,cP.Stats.On
local dC=dA or cP.Tuck.On or cP.List~=nil and cP.List.On
if du then
for dD,dE in ab(cS)do
L(dE,"Position",d(.5,dx and(dD-2)*7 or 0,.5,dx and 0 or(dD-2)*7))end elseif dz then
L(cK,"Visible",dv)
a.ShowTab(L,V,W,u.ActiveTab,y)
local dD,dE,dF
local dG=(z.Rest.Depth-z.Rest.Length)/2
if dy then
dD=ag(.5,.5)elseif dv then
dD,dE,dF=d(0,z.FloatHeight/2,.5,0),d(1,-56,.5,0),d(1,-26,.5,0)elseif dx then
dD,dE,dF=d(.5,dG,.5,0),d(.5,1,.5,0),d(.5,29,.5,0)else
dD,dE,dF=d(.5,0,.5,dG),d(.5,0,.5,5),d(.5,0,.5,29)end
dq(U,dD,dA)
if dE then
dq(Y,dE,dA and dB)
dq(_,dF,dA and dB)end
cR("Stats",not dy,false,not dA)end
cR("Full",dz,dC)
cR("Tuck",du,dC)
cR("List",dt,dC)
local dD=du and(e.IsMobile and 34 or 6)or 0
L(cT,"Position",c(-dD,-dD))
L(cT,"Size",d(1,dD*2,1,dD*2))
L(cT,"Visible",not dt and ds~="Window")
az.CountFrames("pill",dt)end
E.Layout=dr
local ds
local function dt()
dn(dl)
dl=aw(z.TuckAfter,function()
if not e.Unloaded and E.mode=="Rest"and E.docked and not E.press and not E.near then
ds"Tuck"end end)end
ds=function(du)
E.mode=du
dr()
cV(true)
if du=="Rest"then
dt()end
if cU and du~="List"then
cU.Watch(false)end
dk()end
local du
local function dv(dw)
return(ad(dw.X,dw.Y)-F.AbsolutePosition)/G end
local function dw()
local dx=b("Frame",{Name="List",BackgroundTransparency=1,Visible=false,ZIndex=6},R)
local dy=b("TextButton",{Name="Head",BackgroundTransparency=1,Size=d(1,0,0,z.ListHead),ZIndex=6},dx)
local dz=g(t(dy,{Text=y,TextSize=14,Position=c(18,2),Size=d(1,-52,1,0),ZIndex=7}),{TextColor3="TextPrimary"})
local dA,dB=cv(dy,7)
dA.Position=d(1,-22,.5,2)
for dC,dD in ab(dB)do
g(dD,{BackgroundColor3="TextMuted"})end
local dC=b("ScrollingFrame",{Name="Rows",BackgroundTransparency=1,ScrollBarThickness=0,ScrollingDirection=aX.Y,Position=c(0,z.ListHead),Size=d(1,0,1,-z.ListHead-z.ListFoot),CanvasSize=d(),ZIndex=6},dx)
local dD=b("Frame",{Name="Foot",BackgroundTransparency=1,AnchorPoint=ad(0,1),Position=d(0,0,1,-4),Size=d(1,0,0,26),ZIndex=6},dx)
g(b("Frame",{Name="Line",Position=c(18,-5),Size=d(1,-36,0,1),BackgroundTransparency=.86,ZIndex=6},dD),{BackgroundColor3="Rim"})
local dE,dF=S(dD)
dE.Position=d(0,23,.5,0)
local function dG(dH,dI,dJ,dK,dL)
return g(t(dD,{TextSize=12,FontFace=dL,AnchorPoint=ad(dI,0),Position=dH,Size=d(0,56,1,0),TextXAlignment=dJ,TextTruncate=aJ.None,ZIndex=7}),{TextColor3=dK})end
local dH=dG(c(35,0),0,aq.Left,"TextPrimary",bn)
local dI=dG(d(.5,14,0,0),.5,aq.Center,"TextSecondary",ay)
local dJ=dG(d(1,-18,0,0),1,aq.Right,"TextSecondary",ay)
local dK={Frame=dx,Title=dz}
function dK.Refresh(dL,dM,dN)
dF(dL,dN)
local dO=az.Clock(os.clock()-az.SessionStart):gsub("^00:","")
for dP,dQ in pairs{[dH]=dM.." ms",[dI]=(az.Fps>0 and az.Fps or"--").." fps",[dJ]=dO}do
if dP.Text~=dQ then
dP.Text=dQ end end end
local dL={}
function dK.Fill()
for dM,dN in ab(u.Tabs)do
local dO=dL[dN]
if not dO then
dO={}
dO.Button=b("TextButton",{Name="Tab_"..dN.Name,BackgroundTransparency=1,Size=d(1,0,0,z.ListRow),ZIndex=6},dC)
dO.Plate=g(b("Frame",{Position=c(9,1),Size=d(1,-18,1,-2),BackgroundTransparency=1,ZIndex=6},dO.Button),{BackgroundColor3="LensTint"})
an(dO.Plate,9)
dO.Tile=bG(dO.Button,6,24,24,7)
dO.Tile.Position=d(0,27,.5,0)
dO.Open=bc(dO.Plate,9,6,true)
local dP=function()
return u.ActiveTab==dN and aO()or aa.TextSecondary end
if dN.IconImage then
dO.Glyph=g(b("ImageLabel",{AnchorPoint=ad(.5,.5),Position=d(0,27,.5,0),Size=c(17,17),BackgroundTransparency=1,Image=dN.IconImage.Image,ImageRectOffset=dN.IconImage.ImageRectOffset,ImageRectSize=dN.IconImage.ImageRectSize,ScaleType=Enum.ScaleType.Fit,ZIndex=7},dO.Button),{ImageColor3=dP})else
dO.Mark=g(b("Frame",{AnchorPoint=ad(.5,.5),Position=d(0,27,.5,0),Size=c(22,22),BackgroundTransparency=.9,ZIndex=6},dO.Button),{BackgroundColor3="LensTint"})
an(dO.Mark,7)
dO.Glyph=g(t(dO.Button,{Text=a.Initial(dN.Name),TextSize=12,AnchorPoint=ad(.5,.5),Position=d(0,27,.5,0),Size=c(20,20),TextXAlignment=aq.Center,ZIndex=7}),{TextColor3=dP})end
dO.Label=g(t(dO.Button,{Text=dN.Name,FontFace=ay,TextSize=e.IsMobile and 15 or 13,Position=c(47,0),Size=d(1,-63,1,0),ZIndex=7}),{FontFace=function()
return u.ActiveTab==dN and aC.Bold or aC.Medium end,TextColor3=function()
return u.ActiveTab==dN and aa.TextPrimary or aa.TextSecondary end})
function dO.Light(dQ)
if dQ then
au"Hover"end
if u.ActiveTab==dN then
return end
ac(dO.Plate,dQ and h.Hover or h.Leave,{BackgroundTransparency=dQ and.92 or 1})end
dO.Button.MouseEnter:Connect(function()
if not df then
dO.Light(true)end end)
dO.Button.MouseLeave:Connect(function()
if not df then
dO.Light(false)end end)
function dO.Pick()
if u.ActiveTab~=dN then
dN:Show()end
e:Toggle(true)end
dO.Button.MouseButton1Click:Connect(dO.Pick)
dL[dN]=dO end
local dP=u.ActiveTab==dN
dO.Button.Position=c(0,(dM-1)*z.ListRow)
dO.Plate.BackgroundTransparency=1
dO.Open.Visible,dO.Tile.Visible=dP,dP
if dO.Mark then
dO.Mark.Visible=not dP end
dO.Label.FontFace=dP and aC.Bold or aC.Medium
dO.Label.TextColor3=dP and aa.TextPrimary or aa.TextSecondary
dO.Glyph[dN.IconImage and"ImageColor3"or"TextColor3"]=dP and aO()or aa.TextSecondary end
for dM,dN in pairs(dL)do
if not table.find(u.Tabs,dM)then
dN.Button:Destroy()
dL[dM]=nil end end
dC.CanvasSize=c(0,#u.Tabs*z.ListRow)
dC.CanvasPosition=ad(0,ae(0,(table.find(u.Tabs,u.ActiveTab)or 1)-3)*z.ListRow*G)end
dy.InputBegan:Connect(function(dM)
du(dM)end)
dD.InputBegan:Connect(function(dM)
du(dM)end)
dy.MouseButton1Click:Connect(function()
if not E.carried then
e:Toggle(true)end end)
local dM
function dK.Point(dN)
local dO=dN*G+F.AbsolutePosition-dC.AbsolutePosition
local dP=dO.X>0 and dO.Y>0 and dO.X<dC.AbsoluteSize.X and dO.Y<dC.AbsoluteSize.Y
local dQ=dP and u.Tabs[ah((dO.Y+dC.CanvasPosition.Y)/(z.ListRow*G))+1]
local dR=dQ and dL[dQ]or nil
if dR==dM then
return end
if dM then
dM.Light(false)end
if dR then
dR.Light(true)end
dM=dR end
function dK.LetGo()
local dN=dM
if dN then
dN.Light(false)
dM=nil
dN.Pick()end end
local dN
function dK.Watch(dO)
if dN then
dN:Disconnect()end
dN=dO and aN.InputBegan:Connect(function(dP)
if not aP(dP)and dP.UserInputType~=aH.MouseButton2 or df or E.mode~="List"then
return end
local dQ=dv(dP.Position)
if dQ.X<da[1]or dQ.X>da[3]or dQ.Y<da[2]or dQ.Y>da[4]then
ds"Rest"end end)or nil end
return dK end
function E.Fill()
cU.Fill()
cU.Frame.Size=c(z.ListWidth,c7())
dk()end
function E.OpenList()
if E.mode=="List"or E.mode=="Window"or E.mode=="Hidden"then
return end
if not cU then
cU=dw()
cQ("List",cU.Frame,.94)end
E.Fill()
local dx=c1(E.s)
local dy=cU.Frame
local dz=not E.docked or dx%2==1
dy.AnchorPoint=ad(if dx==n and E.docked then 1 elseif dz then.5 else 0,if dx==k and E.docked then 1 elseif dz and E.docked then 0 else.5)
dy.Position=ag(dy.AnchorPoint.X,dy.AnchorPoint.Y)
dn(dl)
E.near,dg=false,nil
au"Open"
ds"List"
task.defer(function()
if E.mode=="List"then
cU.Watch(true)end end)end
local function dx()
return ad((c8[1]+c8[3])/2,(c8[2]+c8[4])/2)end
local function dy()
local dz,dA=c1(E.sGoal)
aI.Pill=if E.docked then string.format("%s:%.4f",o[dz],dA/cZ(dz))else string.format("Float:%.4f:%.4f",E.at.X/cW.X,E.at.Y/cW.Y)
bt()end
local dz={ad(1,0),ad(0,1),ad(-1,0),ad(0,-1)}
local function dA(dB,dC)
E.docked,E.pull,E.sSpeed=dB,0,0
if dB then
E.s,E.sGoal=dC,dC end
au(dB and"Drop"or"Lift")
ds"Drag"end
local function dB(dC)
if E.docked then
local dD,dE,dF=c2(dC)
if dE-z.Rest.Depth/2>z.Pull then
E.at=dC-df.grab
dA(false)
return end
local dG=c3(dD-df.lead,E.s)
local dH=df.side~=dF
df.side=dF
dh(function()
E.pull=ae(0,dE-z.Rest.Depth/2)
if not dH then
E.s+=dG-E.sGoal end
E.sGoal=dG end)else
if df.side then
dh(function()
E.at=dC-df.grab end)else
E.at=dC-df.grab end
df.side=df.side or k
local dD,dE,dF=c2(dC)
if dE<z.Catch then
df.lead,df.side=0,dF
dA(true,dD)
return end end
dk()end
local function dC(dD)
dD/=G
if E.docked then
dh(function()
E.pull=0 end)
local dE=dz[c1(E.s)]:Dot(dD)
local dF=c4(E.s+af(dE*r,-520,520))
local dG=dF-E.s
E.glide=ax.Glide
E.sSpeed,E.sGoal=0,dF
if dG*dE>0 then
local dH=af(ak(dE/dG),1/r,math.sqrt(ax.Move))
E.glide,E.sSpeed=dH*dH,af(dE,-ak(dH*dG),ak(dH*dG))end
au"Drop"else
local dE=dD*r
if dE.Magnitude>260 then
dE=dE.Unit*260 end
E.at+=dE
de()
E.at=ad((da[1]+da[3])/2,(da[2]+da[4])/2)
for dF=1,4 do
c9[dF]=dF%2==1 and dD.X or dD.Y end
local dF={da[2],cW.X-da[3],cW.Y-da[4],da[1]}
local dG=k
for dH=2,4 do
if dF[dH]<dF[dG]then
dG=dH end end
if dF[dG]<z.Magnet then
local dH=({E.at.X,E.at.Y,cW.X-E.at.X,cW.Y-E.at.Y})[dG]
dA(true,c4(c_(dG)+af(dH,1,cZ(dG)-1)))end end
dy()
dr()
dg=function()
if E.mode=="Drag"and not df then
ds"Rest"end end
dk()end
du=function(dD)
if df or E.mode=="Window"or E.mode=="Hidden"then
return end
local dE=E.mode=="List"
if dD.UserInputType==aH.MouseButton2 and not dE then
return E.OpenList()end
if not aP(dD)then
return end
local dF=dD.UserInputType==aH.Touch
local dG=dv(dD.Position)
df={moved=false}
local dH=df
E.press,E.carried=df,false
E.sGoal,E.sSpeed=E.s,0
dk()
dn(dm)
if not dE then
dm=aw(q,function()
if df~=dH or dH.moved or e.Unloaded then
return end
E.OpenList()
dH.list=E.mode=="List"end)end
aV(dD,function(dI)
if df~=dH or E.mode=="Window"or E.mode=="Hidden"then
return end
local dJ=dv(dI)
if dH.list then
dH.moved=dH.moved or(dJ-dG).Magnitude>10
if dH.moved then
cU.Point(dJ)end
return end
if not dH.moved then
if(dJ-dG).Magnitude<(dF and 10 or f.TapSlop)then
return end
dH.moved,E.carried=true,true
dH.grab,dH.lead=dG-dx(),c3((c2(dG)),E.s)-E.s
if dE then
dH.grab,dH.lead=Vector2.zero,0 end
ds"Drag"end
dB(dJ)end,function(dI,dJ)
if df~=dH then
return end
df,E.press=nil,nil
if e.Unloaded or E.mode=="Window"or E.mode=="Hidden"then
return end
dk()
if dH.list and not dJ then
cU.LetGo()end
if dH.moved and not dH.list then
dC(dI)elseif not(dJ or dE or dH.list)then
e:Toggle(true)elseif E.mode=="Drag"then
dC(Vector2.zero)end end)end
cT.InputBegan:Connect(du)
cT.MouseEnter:Connect(function()
if aN:GetLastInputType()==aH.Touch then
return end
E.near=true
if E.mode=="Tuck"then
ds"Rest"else
dk()end end)
cT.MouseLeave:Connect(function()
if not E.near then
return end
E.near=false
dk()
if E.mode=="Rest"then
dt()end end)
az.OnTick(function()
if I.Visible and E.mode~="Window"and E.mode~="Drag"then
cV()end end)
local dD={}
local function dE(dF,dG)
for dH,dI in ab(dD)do
dI:Cancel()end
aK(dD)
for dH,dI in ab{{K,"BackgroundTransparency",0},{O,"Transparency",br()},{N,"ImageTransparency",.8},{J,"ImageTransparency",aa.ShadowTransparency}}do
local dJ=1-(1-dI[3])*dF
if dG then
aj(dD,ac(dI[1],dG,{[dI[2]]=dJ}))else
dI[1][dI[2]]=dJ end end end
local function dF()
de()
for dG=1,4 do
c8[dG],c9[dG]=da[dG],0 end
db=dc
E:Render()end
local function dG()
cY()
local dH,dI,dJ=ar(aI.Pill):match"^(%a+):([%d%.]+):?([%d%.]*)$"
dI,dJ=tonumber(dI),tonumber(dJ)
if dH=="Float"and dI and dJ then
E.docked,E.at=false,ad(af(dI,0,1)*cW.X,af(dJ,0,1)*cW.Y)
E.s=c_(l)+cW.Y/2 else
local dK=table.find(o,dH)or(e.IsMobile and x.MobileButtonsSide=="Left"and n or l)
local dL=table.find(o,dH)and dI or(e.IsMobile and.38 or.46)
E.docked=true
E.s=c4(c_(dK)+af(dL,.01,.99)*cZ(dK))end
E.sGoal,E.sSpeed=E.s,0 end
function E:Cling(dH,dI)
cY()
dI/=G
local dJ=dH==l and dI or cW.Y-dI
self.docked=true
self.s=c4(c_(dH)+af(dJ,1,cW.Y-1))
self.sGoal,self.sSpeed=self.s,0
dy()end
function E:Pour(dH)
cY()
cN()
self.opening=nil
if self.mode=="Hidden"then
self.mode="Window"
dr()
dF()
dE(0)
I.Visible=true end
dE(1,h.Press)
aw(h.Press.Time,dH)end
function E:Shrink()
self.opening=nil
dE(1)
ds"Drag"
dg=function()
if self.mode=="Drag"and not df then
ds"Rest"end end end
function E:Grow(dH)
cY()
ds"Window"
self.opening=function(dI,dJ,dK)
if dK-dI<(da[3]-da[1])*.8 then
return end
self.opening=nil
dH()
dE(0,h.Hover)
local dL=B
aw(h.Hover.Time,function()
if dL~=B or self.mode~="Window"then
return end
self:Hide()end)end end
function E:Hide()
dn(dl)
dn(dm)
if cU then
cU.Watch(false)end
az.CountFrames("pill",false)
I.Visible=false
self.mode,self.opening,dg,self.near="Hidden",nil,nil,false end
function E:Beside(dH,dI)
return c1(self.sGoal)==dH and da[4]>cW.Y-dI end
function E:Retitle()
cK.Text=y
if cU then
cU.Title.Text=y end
cN()
if self.mode~="Hidden"then
dr()
dk()end end
function E:Refit()
local dH,dI=c1(self.sGoal)
local dJ=dI/ae(1,cZ(dH))
local dK,dL=self.at and self.at.X/cW.X,self.at and self.at.Y/cW.Y
cY()
self.s=c4(c_(dH)+dJ*cZ(dH))
self.sGoal,self.sSpeed=self.s,0
if self.at then
self.at=ad(dK*cW.X,dL*cW.Y)end
if self.mode=="List"then
ds"Rest"end
if self.mode~="Hidden"then
dF()end end
e:OnUnload(function()
dn(dl)
dn(dm)
if cU then
cU.Watch(false)end
F:Destroy()end)
s.ScreenGui:GetPropertyChangedSignal"DisplayOrder":Connect(function()
F.DisplayOrder=s.ScreenGui.DisplayOrder+1 end)
bO(F)
dG()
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
local I,J,K=v.Position,v.Size,bV.CurrentCamera and bV.CurrentCamera.ViewportSize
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
local F=ar(A):gsub("</?%a.->","")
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
bs(y,12,40)
local z=af(ah((o:PlacePopup(y,p,8,x)-n-4)/k),1,l)
local A=aF(y,"search",nil,15,3)
if A then
A.Position=c(25,j/2)
g(A,{ImageColor3="TextMuted"})end
g(b("Frame",{Position=c(12,j),Size=d(1,-24,0,1),BackgroundTransparency=.82,ZIndex=3},y),{BackgroundColor3="Rim"})
local B=g(b("TextBox",{Name="Search",BackgroundTransparency=1,Position=c(47,0),Size=d(1,-59,0,j),Text="",PlaceholderText="Search the menu",TextSize=14,TextXAlignment=aq.Left,ClearTextOnFocus=false,ZIndex=3},y),{TextColor3="TextPrimary",PlaceholderColor3="TextMuted",FontFace=ba.Medium.FontFace})
a9(B)
local C=b("ScrollingFrame",{Name="Results",BackgroundTransparency=1,Position=c(0,n),Size=d(1,0,0,k),CanvasSize=d(),ScrollBarThickness=2,ScrollingDirection=aX.Y,ZIndex=2},y)
g(C,{ScrollBarImageColor3="Accent"})
local D=g(at(C,{FontFace=ay,TextSize=13,TextXAlignment=aq.Center,Size=d(1,0,0,k-2),ZIndex=3}),{TextColor3="TextMuted"})
local E,F,G={},{},aM()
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
local P=bc(O,8,2)
P.Position,P.Size=d(.5,0,.5,-1),d(1,0,1,-2)
bG(O,3,26,26).Position=N
if not e.IsMobile then
local Q=aD("Enter",11,av.GothamBold)+14
M-=Q+6
local R=g(at(O,{Name="Enter",Text="Enter",TextSize=11,TextXAlignment=aq.Center,BackgroundTransparency=.84,AnchorPoint=ad(1,.5),Position=d(1,-9,.5,-1),Size=c(Q,20),ZIndex=4}),{BackgroundColor3="LensTint",TextColor3="TextSecondary"})
an(R,6)end else
local P=g(b("Frame",{Size=d(1,0,1,-2),BackgroundTransparency=1,ZIndex=2},O),{BackgroundColor3="LensTint"})
an(P,8)
O.MouseEnter:Connect(function()
ac(P,h.Hover,{BackgroundTransparency=.92})end)
O.MouseLeave:Connect(function()
ac(P,h.Leave,{BackgroundTransparency=1})end)end
local P=L and aO or"TextSecondary"
local function Q(R,S,T,U)
return g(at(O,{FontFace=ay,TextSize=R,Position=c(41,S),Size=c(M,T),ZIndex=4}),{TextColor3=U})end
K={Button=O,Name=Q(13,4,16,"TextPrimary"),Path=Q(11,20,14,"TextMuted")}
K.Letter=g(at(O,{TextSize=12,TextXAlignment=aq.Center,Position=c(9,9),Size=c(20,20),ZIndex=4}),{TextColor3=P})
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
return p and as(1,1,1)or a.Button.Color(o)end,BackgroundTransparency=q})
ap.Corner(s,9,"ButtonCorner",9)
g(b("UIGradient",{},s),p and{Color=a5}or a6("Buttons",90))
local t=g(ap.Border(s,r),{Color=o.Risky and"Danger"or p and"Accent"or"Rim"})
local u=g(at(s,{Text=ar(n),TextSize=13,TextXAlignment=aq.Center,Position=c(6,0),Size=d(1,-12,1,0),ZIndex=4}),{TextColor3=function()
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
local C=p.Icon and aF(z,p.Icon,nil,18,3)
local D=C and 26 or 0
if C then
C.Position=c(j+9,j+10)
g(C,{ImageColor3=B})end
local function E(F,G,H,I,J)
return g(at(z,{Name=F,Text=ar(G),FontFace=I,TextSize=H,RichText=F=="Description",TextWrapped=true,TextTruncate=aJ.None,TextYAlignment=Enum.TextYAlignment.Top,AutomaticSize=aB.Y,ZIndex=3}),{TextColor3=J})end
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
F.Text=ar(M)end
function s:SetDescription(M)
p.Description=M or""
G.Text,G.AutomaticSize,G.TextTruncate,G.Size=ar(M or""),aB.Y,aJ.None,c(l,0)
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
cB(self)
local o=aZ(m,n)
o.BaseWindowHeight,o.WindowErrorHeight=o.WindowHeight,o.WindowHeight
local p={Info=o,Window={},Found={}}
local q,r,s,t=cC(p,"Loading",a.Current.set.WindowCorner or self.CornerRadius,o.AlwaysOnTop)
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
g(at(w,{Text=o.Title,TextSize=16,Position=c(x,0),Size=d(1,-x-j,1,0)}),{TextColor3="TextPrimary"})
g(b("Frame",{Position=d(0,j,1,0),Size=d(1,-j*2,0,1),BackgroundTransparency=.82},w),{BackgroundColor3="Rim"})
local function z(A,B,C)
local D=u("Page",t)
D.Position=c(j,A)
return D,a0(D,B),function(E,F,G,H)
return g(at(D,aZ(l,{LayoutOrder=E,TextSize=F,TextXAlignment=C,FontFace=H or ay})),{TextColor3=G})end end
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
T=b("UIGradient",{Transparency=aY(0,0,.35,.1,.8,.85,1,.9)},g(b("UIStroke",{Thickness=4},U),{Color=function()
return S or aa.Accent end}))end
local U=o.LoadingIconTweenTime
Q=U>0 and ac(T,TweenInfo.new(U,Enum.EasingStyle.Linear,Enum.EasingDirection.Out,-1),{Rotation=360})end
a.Setters(o,{"LoadingIcon","LoadingIconColor","LoadingIconTweenTime"},R)
R()
local S=u("SideBar",t)
S.Visible=false
local T=b("Frame",{Position=c(0,8),Size=d(1,-8,1,-16)},S)
bF(T,10)
local U=g(b("ScrollingFrame",{BackgroundTransparency=1,Size=ag(1,1),CanvasSize=d(),AutomaticCanvasSize=aB.Y,ScrollBarThickness=2},T),{ScrollBarImageColor3="Rim"})
local V=ao(0,12)
b("UIPadding",{PaddingTop=V,PaddingBottom=V,PaddingLeft=V,PaddingRight=V},U)
a0(U,f.ElementGap)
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
local function _(cK)
return cK.AbsoluteContentSize.Y/s.Scale end
function o:UpdateLayout()
if o.Destroyed then
return end
local cK,cL=o.ShowSidebar,bi()
local cM=e.IsMobile and cL.X<cL.Y
local cN=cK and o.ContentWidth or o.WindowWidth
if cM then
cN=ai(cN,cL.X-24)end
local cO=cN-j*2
w.Size,L.Size=c(cN,i),c(cO,0)
if o.IsError then
o:RecalculateErrorHeight()end
local cP=o.IsError and o.WindowErrorHeight or o.WindowHeight
A.Size=c(cO,cP-i)
G.Size=c(af(cO*.7//bd,1,a4)*bd,4)
Z()
local cQ=ad(cN,cP)
if cM then
S.Position,S.Size=c(8,cP),c(cN-8,k)
if cK then
cQ+=ad(0,k)end else
S.Position,S.Size=c(cN,0),c(o.SidebarWidth,cP)
if cK then
cQ+=ad(o.SidebarWidth,0)end end
ac(s,h.Move,{Scale=ai(1,(cM and 1 or f.ViewportFill)*cL.X/cQ.X,cL.Y*f.ViewportFill/cQ.Y)*a.ScaleFor(cQ.X,cQ.Y)})
ac(r,r.Size.X.Offset>0 and h.Move or h.Now,{Size=c(cQ.X,cQ.Y)})
if cK==not X.hidden then
return end
X.hidden=not cK
if cK then
S.Visible=true
W:Schedule()
bY(X)
W:CatchUp()else
aw(h.Move.Time,function()
S.Visible=not X.hidden end)end end
a.Setters(o,{"WindowHeight","WindowWidth","ContentWidth","SidebarWidth"},o.UpdateLayout)
function o:RecalculateLoadingHeight()
if o.AutoResizeHeight then
o.WindowHeight=ae(o.BaseWindowHeight,i+j*3+_(B))end end
function o:RecalculateErrorHeight()
o.WindowErrorHeight=i+j*2+_(M)end
local function cK(cL,cM)
cL.Text,cL.Visible=cM,cM~=""
o:RecalculateLoadingHeight()
o:UpdateLayout()end
function o:SetMessage(cL)
cK(E,cL)end
function o:SetDescription(cL)
cK(F,cL)end
function o:ShowSidebarPage(cL)
o.ShowSidebar=cL
o:UpdateLayout()end
function o:SetErrorMessage(cL)
cK(O,cL)end
function o:ShowErrorPage(cL)
o.IsError,A.Visible,L.Visible=cL,not cL,cL
o:ShowSidebarPage(o.ShowSidebar and not cL)end
function o:SetErrorButtons(cL)
P:ClearAllChildren()
b("UIListLayout",{FillDirection=Enum.FillDirection.Horizontal,HorizontalAlignment=Enum.HorizontalAlignment.Right,Padding=ao(0,8),Wraps=true},P)
local cM={}
for cN in pairs(cL)do
aj(cM,cN)end
table.sort(cM,function(cN,cO)
return ar(cN)<ar(cO)end)
for cN,cO in ab(cM)do
local cP=cL[cO]
local cQ=ar(cP.Title or cO)
local cR=a.Answer(P,cQ,a.Variant(cP.Variant))
cR.Size=c(aD(cQ,13,av.GothamBold)+30,30)
cR.MouseButton1Click:Connect(function()
au"Press"
e:SafeCallback(cP.Callback,o)end)end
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
return bD()>.5 end
if p:find"%l+Info$"then
return h.Move end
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
return bh()end
local q,r=p.AccentColor,p.BackgroundColor
p.Accent=q and q:Lerp(as(1,1,1),.2)
if r then
p.DarkColor=p.DarkColor or r:Lerp(as(),.2)end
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
local t=bU:GetTextBoundsAsync(b("GetTextBoundsParams",{Text=o,RichText=true,Font=p,Size=q*s,Width=r and r*s or bi().X-32}))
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
return g(b("Frame",aZ({BackgroundTransparency=.8,ZIndex=o.ZIndex},p),o),{BackgroundColor3="Rim"})end
function e:AddOutline(o)
local p=g(ap.Border(o),{Color="Rim",Transparency=br})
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
local s,t=bT(q,function()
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
return e:AddOutline(g(o,{BackgroundColor3=function()
return bj(.5)end})),bB(o,10,.8,1)end end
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
aG(n,w)end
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
self.IconImage=aF(self._ui,r,nil,16,2)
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
aG(n,self._ui)
e.Scales[self._ui]=nil
self._ui:Destroy()end
local function r(s,t,u)
local v=b(s,{Name="Float",BackgroundTransparency=0,TextSize=14,RichText=true,TextTruncate=aJ.AtEnd,Text=ar(t.Text or"")})
local w,x=l(a9(g(v,{FontFace=ba.Bold.FontFace,TextColor3="TextPrimary"})))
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
local u=g(at(t,{Text=s,Size=d(1,0,0,34),Active=true}),{TextColor3="TextPrimary"})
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
bA()
self:UpdateKeybindFrame()
local p=self.Window and self.Window._W
if p and p.Customizing then
p.Customizing.Refresh()end end
if b1()then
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
bh(true)
bA()
local o=self.Window and self.Window._W
if o and o.Customizing then
o.Customizing.Refresh()end end
function e:FactoryReset()
a.ClearPrefs()
ch()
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
a.Save()end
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
for k in pairs(table.clone(b_))do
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
aK(bw)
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
