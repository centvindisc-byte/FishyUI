-- Generated from src/ by tools/build.sh: edit src/, not this. To write a script with it, read API.md instead.
--[[
    FishyUI — liquid glass UI library by Fishy Studios
    Drop-in API replacement for deividcomsono/Obsidian

    Target : Roblox client, Luau, any executor. Also previews in Studio edit mode.
    Load   : loadstring(game:HttpGet("https://raw.githubusercontent.com/centvindisc-byte/FishyUI/main/Library.lua"))()
]]
local cB=(typeof(cloneref)=="function"and cloneref)or function(i)
return i end
local function as(i)
return cB(game:GetService(i))end
local cC=as"CoreGui"
local a8=as"GuiService"
local bo=as"HttpService"
local cD=as"LocalizationService"
local aD=as"Players"
local aP=as"RunService"
local cE=as"StarterGui"
local cF=as"Stats"
local b8=as"TextService"
local b9=as"TweenService"
local at=as"UserInputService"
local a9=as"Workspace"
local function ax(...)
local i,j={},{...}
for k=1,#j,2 do
table.insert(i,NumberSequenceKeypoint.new(j[k],j[k+1]))end
return NumberSequence.new(i)end
local cG=aP:IsStudio()and not aP:IsRunning()
local cH=(typeof(getgenv)=="function"and getgenv())or _G
local a_=Font.fromEnum(Enum.Font.GothamBold)
local ag=Font.new(a_.Family,Enum.FontWeight.Medium)
local bp=Font.fromEnum(Enum.Font.RobotoMono)
local ai={Bold=a_,Medium=ag,Mono=bp,Room=1}
local cI="PaneTop PaneMid PaneBottom Rim EdgeMid EdgeLow LensTint Field Accent AccentDeep Knob Glyph Shadow TextPrimary TextSecondary TextMuted"
local cJ="PaneTransparency EdgeTransparency BorderTransparency SheenTransparency CardTransparency FieldTransparency ShadowTransparency"
local au={Dusk={"323337 292A2E 232427 B2B5C0 AAADB8 8C8F9A D6D9E4 0E0E11 9DB3E0 7B93C8 F4F5F9 A8ABB6 060609 F1F2F6 BABDC7 9497A2","0.04 0.88 0.72 0.97 0.94 0.62 0.62",Deep="191A1D",CardFill=.66,Calm=.6},Slate={"242933 1A1E26 14171E 96A4BC 92A0B8 74829C C8D6EE 06080C 86AAD2 6A8FBB F2F6FB 98A4B8 020408 EEF2F8 B0BACA 8893A6","0.04 0.88 0.72 0.97 0.94 0.62 0.62",Deep="0F1218",CardFill=.66,Calm=.6},Sand={"353332 2A2827 222120 BEB8B0 B6B0A8 98928A E6DFD6 100F0E D6BA96 BFA079 FAF7F3 B4AEA6 080706 F5F3F0 C5C0B9 A09A92","0.04 0.88 0.72 0.97 0.94 0.62 0.62",Deep="1B1A19",CardFill=.66,Calm=.6},Amethyst={"261642 0F091B 07030F E2D2FF E8E0FF C0A6F8 DECEFF 000000 CD91FF 9D5BFF FFFFFF B2A0CD 030108 F8F6FD C0B7D8 968BB4","0.3 0.66 0.5 0.9 0.94 0.72 0.55"},Glacier={"183250 0A1526 040712 CEEAFF DEF0FF 94C6F4 C8E6FF 000814 7CD0FF 3E96EE FFFFFF 9AB8D2 01040A F4FAFF B4CCE2 809AB4","0.44 0.46 0.34 0.82 0.93 0.66 0.62"},Sakura={"4E1E38 1C0A18 0B040C FFD8EA FFE4F0 F6A2CC FFD2E6 0A0006 FF8EC2 E85298 FFFFFF D6AAC0 080206 FFF7FB E6C0D2 B28A9E","0.3 0.62 0.48 0.9 0.94 0.72 0.55"},Aurora={"10423E 091822 0D0618 C6FFEC D6FFF2 96CEEE BEFAE4 000808 62F2C2 26C696 FFFFFF 9ACEC0 010606 F2FFFA B0DED0 7CAA9E","0.3 0.6 0.45 0.88 0.94 0.72 0.55"},Onyx={"24221F 131211 0A0A09 96886E D2C4AA 968468 ECD4A4 000000 EAC278 C69646 FCF6EA ACA292 000000 F6F1E8 C0B7A8 8A8276","0.04 0.9 0.7 1 0.95 0.6 0.35"},Frost={"FCFDFF EAEFF8 D6DEEE A0AECC FFFFFF CED8EC 2E4074 2E4074 4070F0 2852D6 FFFFFF 606A84 1E2848 161A28 465068 7A8498","0.16 0.3 0.42 0.78 0.95 0.93 0.72"},Neon={"240836 0D0419 04020C FF54CC FF8CDE 5CDEFF FF7ADE 000000 48ECFF FF48C0 FFFFFF CC98E0 961496 FFF4FC DEB6E8 A27AB2","0.2 0.42 0.08 1 0.95 0.58 0.62"},Ember={"522610 1F0E08 0C0604 FFD6B2 FFE4CC F0A064 FFD0A2 080200 FF9E4A E86A28 FFFAF4 D6B092 0A0402 FFF8F0 E8C4A8 B08A6E","0.28 0.62 0.5 0.88 0.94 0.72 0.55"},Midnight={"08080A 030304 000000 484854 787882 50505A FFFFFF FFFFFF 8EA2FF 6270F2 F2F2F8 8E8E98 000000 EEEEF4 A2A2AC 666670","0.02 1 0.25 1 0.965 0.95 0.3"},Smoke={"303036 151518 08080A ECECF2 F0F0F6 B2B2BE F0F0F8 000000 EEEEF6 AAAAB8 1C1C20 AAAAB2 000000 F8F8FA C0C0C6 8C8C94","0.34 0.6 0.55 0.88 0.94 0.72 0.55"}}
for i,j in pairs(au)do
local k={Deep=j.Deep and Color3.fromHex(j.Deep),CardFill=j.CardFill,Calm=j.Calm}
for l,m in ipairs{cI,cJ}do
local n=j[l]:gmatch"%S+"
for o in m:gmatch"%S+"do
k[o]=if l==1 then Color3.fromHex(n())else tonumber(n())end end
au[i]=k end
for i,j in pairs(au)do
local k=j.PaneMid.G<.5
local l,m=j.TextSecondary,j.TextMuted
j.TextSecondary=l:Lerp(j.TextPrimary,j.Calm and.3 or k and.6 or.25)
j.TextMuted=if j.Calm then m:Lerp(l,.4)elseif k then l:Lerp(j.TextPrimary,.42)else m:Lerp(j.TextPrimary,.5)
j.Warning,j.Danger,j.Success=Color3.fromRGB(255,198,112),Color3.fromRGB(255,112,132),Color3.fromRGB(110,232,160)
j.Deep=j.Deep or k and j.PaneMid:Lerp(Color3.new(),.62)or Color3.new(1,1,1)
j.Ink=j.PaneBottom:Lerp(Color3.new(),k and.3 or.8)
j.WindowClear=math.min(j.PaneTransparency*.5,.16)
j.CardFill=j.CardFill or(k and.5 or.64)
j.Calm=j.Calm or 0
j.PopupClear=0 end
local c=table.clone(au.Dusk)
local av="FishyUI"
local bq=av.."/theme.txt"
local ca=.45
local b={MAX_STOPS=8,FILE=av.."/looks.json",DEFAULT_NAME="My look",START="Dusk",READABLE=3.4,Parts={{Key="Window",Fill=true},{Key="Sidebar",Fill=true},{Key="Cards",Fill=true},{Key="Toggles",Fill=true},{Key="Sliders",Fill=true},{Key="Accent",Fill=true},{Key="Buttons",Fill=true},{Key="Fields",Fill=true},{Key="Tabs",Fill=true},{Key="Popups",Fill=true},{Key="Titles"},{Key="Text"},{Key="Small",Name="Small text"},{Key="Icons"},{Key="Knobs"},{Key="Borders"},{Key="Edge",Name="Edge light"},{Key="Shadow"}},PartNamed={},Settings={Clear={0,60,"a"},Cards={0,100,"b"},Edge={0,100,"c"},Shine={0,60,"d"},Shadow={0,100,"e"},Popups={0,40,"f"},WindowCorner={0,28,"g"},CardCorner={0,20,"h"},ButtonCorner={0,16,"i"},SwitchCorner={0,12,"j"},SliderHeight={12,28,"k"},Border={0,3,"l"},Weight={100,900,"m"},TextSize={85,120,"n"}},Current={base="Dusk",paint={},set={}},Saved={},Fonts={},Painted={}}
for i,j in ipairs(b.Parts)do
j.Index,j.Name=i,j.Name or j.Key
b.PartNamed[j.Key]=j end
function b.Luminance(i)
local function j(k)
return k<=.04045 and k/12.92 or((k+.055)/1.055)^2.4 end
return.2126*j(i.R)+.7152*j(i.G)+.0722*j(i.B)end
function b.Contrast(i,j)
local k,l=b.Luminance(i),b.Luminance(j)
return(math.max(k,l)+.05)/(math.min(k,l)+.05)end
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
local n=math.clamp(m.position,0,1)
if n>k+.001 and n<.998 then
table.insert(j,ColorSequenceKeypoint.new(n,m.color))
k=n end end
table.insert(j,ColorSequenceKeypoint.new(1,i[#i].color))
return ColorSequence.new(j)end
function b.Readable(i,j,k,l)
local m=b.Luminance(j)>.4 and Color3.new()or Color3.new(1,1,1)
for n=1,40 do
if b.Contrast(k:Lerp(i,l),j)>=b.READABLE then
break end
i=i:Lerp(m,.06)end
return i end
function b.Resolve(i)
local j=table.clone(au[i.base]or au.Amethyst)
local k={}
local l,m=i.paint,i.set
local n=not i.raw
local o,p=Color3.new(1,1,1),Color3.new()
for q,r in pairs(i.tokens or{})do
j[q]=r end
local q=l.Window and l.Window.stops
if q then
local r=b.Sample(q,0):Lerp(b.Sample(q,1),.5):Lerp(b.Sample(q,.5),.34)
local s,t=r:ToHSV()
local u=math.min(1,t*2)
local function v(w,x)
return Color3.fromHSV(s,w*u,x)end
local w=.3*r.R+.59*r.G+.11*r.B<.6
if w then
local x,y=1,0
for z=0,4 do
local A=b.Sample(q,z/4)
local B=.3*A.R+.59*A.G+.11*A.B
x,y=math.min(x,B),y+B/5 end
local z=math.clamp((x+y)/2/.38,0,1)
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
local v=m.Clear and not q and math.min(m.Clear/100,.15)or 0
local w=q and b.Sample(q,.5)or j.PaneMid
while j.WindowClear>v do
local x=w:Lerp(s and p or o,.75)
if b.Contrast(x:Lerp(t,u()),j.TextMuted)>=b.READABLE then
break end
j.WindowClear=math.max(v,j.WindowClear-.02)end end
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
v("Cards",j.TextSecondary,x,math.max(.4,j.CardFill))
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
if math.min(b.Contrast(j[A],y),b.Contrast(j[A],C))>=b.READABLE then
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
return math.floor(l[i]*100+.5)end
return({CardCorner=12,ButtonCorner=9,SwitchCorner=8,SliderHeight=20,Border=1,Weight=500,TextSize=100})[i]end
function b.Encode(i)
local j={"FISHY1","b"..i.base}
for k,l in ipairs(b.Parts)do
local m=i.paint[l.Key]
if m then
local n=string.format("p%d_%d_",l.Index,(m.angle or 90)%360)
for o,p in ipairs(m.stops)do
n..=p.color:ToHex():upper()..string.format("%02X",math.floor(p.position*100+.5))end
table.insert(j,n)end end
local k={}
for l,m in pairs(i.set)do
table.insert(k,"s"..b.Settings[l][3]..string.format("%d",math.floor(m+.5)))end
for l,m in pairs(i.tokens or{})do
if typeof(m)=="Color3"then
table.insert(k,"t"..l.."_"..m:ToHex():upper())else
table.insert(k,"n"..l.."_"..string.format("%d",math.floor(m*1000+.5)))end end
table.sort(k)
for l,m in ipairs(k)do
table.insert(j,m)end
if i.font then
table.insert(j,"f"..i.font)end
if i.still then
table.insert(j,"x")end
if i.raw then
table.insert(j,"r")end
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
if m=="b"and rawget(au,n)then
j.base=n elseif m=="p"then
local o,p,q=n:match"^(%d%d?)_(%d%d?%d?)_(%x+)$"
local r=o and b.Parts[tonumber(o)]
if r and#q%8==0 then
local s={}
for t=1,math.min(#q/8,r.Fill and b.MAX_STOPS or 1)do
local u=(t-1)*8
table.insert(s,{color=k(q:sub(u+1,u+6)),position=math.clamp(tonumber(q:sub(u+7,u+8),16)/100,0,1)})end
table.sort(s,function(t,u)
return t.position<u.position end)
j.paint[r.Key]={stops=s,angle=tonumber(p)%360}end elseif m=="s"then
local o,p=n:match"^(%l)(%d%d?%d?)$"
for q,r in pairs(b.Settings)do
if r[3]==o then
j.set[q]=math.clamp(tonumber(p),r[1],r[2])end end elseif m=="t"or m=="n"then
local o,p=n:match"^(%a+)_(%x+)$"
local q=o and c[o]
if m=="t"and typeof(q)=="Color3"and#p==6 then
j.tokens=j.tokens or{}
j.tokens[o]=k(p)elseif m=="n"and typeof(q)=="number"and tonumber(p)then
j.tokens=j.tokens or{}
j.tokens[o]=math.clamp(tonumber(p)/1000,0,1)end elseif m=="f"and b.Fonts[n]then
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
while j==b.DEFAULT_NAME or rawget(au,j)or b.Find(j)do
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
if typeof(isfolder)=="function"and typeof(makefolder)=="function"and not isfolder(av)then
makefolder(av)end
writefile(b.FILE,bo:JSONEncode{version=2,current=b.Encode(b.Current),mine=b.Current.mine==true,saved=i})end)end
function b.Load()
if typeof(readfile)~="function"or typeof(isfile)~="function"then
return nil end
local i
pcall(function()
if isfile(b.FILE)then
local j=bo:JSONDecode(readfile(b.FILE))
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
table.insert(b.Saved,{name=n,look=m})end end elseif isfile(bq)then
local j=readfile(bq)
if j~="Amethyst"and rawget(au,j)then
i={base=j,paint={},set={}}end end end)
return i end
local br={b.DEFAULT_NAME}
function b.Find(i)
for j,k in ipairs(b.Saved)do
if k.name==i then
return k,j end end
return nil end
function b.Relist()
table.clear(br)
table.insert(br,b.DEFAULT_NAME)
for i,j in ipairs(b.Saved)do
table.insert(br,j.name)end end
setmetatable(au,{__index=function(i,j)
if j==b.DEFAULT_NAME then
return c end
local k=b.Find(j)
return k and(b.Resolve(k.look))or nil end})
local function aq()
local i=c.Accent
local j=.3*i.R+.59*i.G+.11*i.B>.55
return j and c.Ink or Color3.new(1,1,1)end
local function bF()
if b.Painted.Window then
return b.Painted.Window.Sequence end
local i=c.LensTint
local j=Color3.new(i.R*.6,i.G*.6,i.B*.6)
local k=if c.PaneMid.G<.5 then math.min(c.PaneTransparency,.3)*.9 else 0
return ColorSequence.new{ColorSequenceKeypoint.new(.0,c.PaneTop:Lerp(j,k)),ColorSequenceKeypoint.new(.5,c.PaneMid:Lerp(j,k)),ColorSequenceKeypoint.new(1.0,c.PaneBottom:Lerp(j,k))}end
local function cK()
return ColorSequence.new{ColorSequenceKeypoint.new(.00,b.Current.paint.Edge and c.EdgeMid or Color3.new(1,1,1)),ColorSequenceKeypoint.new(.40,c.EdgeMid),ColorSequenceKeypoint.new(1.00,c.EdgeLow)}end
local function cb()
local i=c.SheenTransparency
return ax(0,i,.55,i+(1-i)*.65,1,1)end
local cc={GlassEdge="rbxassetid://108437916503362",GlassGlow="rbxassetid://99623734860368",Spark="rbxassetid://86707188750389"}
local function aQ(i,j)
return TweenInfo.new(i,Enum.EasingStyle[j],Enum.EasingDirection.Out)end
local g={Now=aQ(0,"Quad"),Press=aQ(.1,"Quad"),Hover=aQ(.18,"Quart"),Leave=aQ(.32,"Quart"),Enter=aQ(.26,"Quint"),Exit=aQ(.16,"Quad"),Move=aQ(.4,"Quint")}
local e={ViewportFill=.94,MinWindow=Vector2.new(600,400),FooterHeight=28,ResizeGrip=18,HeaderButton=32,HeaderButtons=2,SliceBaseRadius=18,GlowRingInset=28,SidebarWidth=208,SidebarInset=12,BrandHeight=56,TabHeight=38,TabGap=4,TabRadius=10,IconX=12,IconSize=16,SubHeight=28,DrawerPadTop=2,DrawerPadBottom=6,BeadHeight=24,DragHold=.22,DragSlop=8,LiftScale=1.03,PageHeaderHeight=60,PagePadding=14,ColumnGap=12,CardPadding=12,CardRadius=12,ElementGap=8,Grip=72,TapSlop=6,PingGood=100,PingFair=200}
e.RailX=e.IconX+e.IconSize/2
e.SubLabelX=e.RailX+14
e.HeaderReserve=14+e.HeaderButtons*e.HeaderButton+14
local ah={Quick=900,Move=420,Glide=150,Give=.9}
local bs={TabLens={Height=e.TabHeight,MaxStretch=22,StretchPerSpeed=.045,Squash=5,PressX=4,PressY=2,FlareRest=.62,FlarePeak=.24},Bead={Height=e.BeadHeight,MaxStretch=9,StretchPerSpeed=.035,Squash=1,PressX=0,PressY=0},Slot={Height=e.TabHeight,MaxStretch=12,StretchPerSpeed=.04,Squash=3,PressX=0,PressY=0},ListLens={Height=28,MaxStretch=10,StretchPerSpeed=.03,Squash=3,PressX=0,PressY=0}}
local f={LocalPlayer=aD.LocalPlayer,IsMobile=at.TouchEnabled and not at.KeyboardEnabled,ScreenGui=nil,Window=nil,KeybindFrame=nil,Toggled=false,Unloaded=false,Options={},Toggles={},Labels={},Buttons={},DependencyBoxes={},Signals={},UnloadSignals={},Icons={},Themes=au,ThemeOrder=br,Theme=b.DEFAULT_NAME,StartTheme=b.START,Language="en",FontFamily="Gotham",AccentGradient=nil,Registry={},ActivityLog={},ActivityListeners={},CornerRadius=14,DPIScale=1,NotifySide="Right",ShowCustomCursor=true,Cursor="Default",CursorStyles={"Default"},ForceCheckbox=false,ShowToggleFrameInKeybinds=true,ToggleKeybind=Enum.KeyCode.RightControl,Scheme={BackgroundColor=c.PaneMid,MainColor=c.PaneTop,AccentColor=c.AccentDeep,OutlineColor=c.PaneTop,FontColor=c.TextPrimary,RedColor=c.Danger,DarkColor=c.PaneBottom,WhiteColor=Color3.new(1,1,1),Font=a_}}
local function a(i,j,k)
local l=Instance.new(i)
for m,n in pairs(j)do
l[m]=n end
if k then
l.Parent=k end
return l end
local function h(i,j,k)
local l=b9:Create(i,j,k)
l:Play()
return l end
local function ab(i,j)
return a("UICorner",{CornerRadius=UDim.new(0,j)},i)end
local ac={Bound={},Corners={}}
function ac.Get(i,j)
return b.Current.set[i]or j end
function ac.Bind(i,j)
ac.Bound[i]=j
j(i)
return i end
function ac.Corner(i,j,k,l)
local m=k..j
local n=ac.Corners[m]
if not n then
n=function(o)
o.CornerRadius=UDim.new(0,math.floor(j*ac.Get(k,l)/l+.5))end
ac.Corners[m]=n end
return ac.Bind(a("UICorner",{},i),n)end
local function cd(i)
i.Thickness=ac.Get("Border",1)end
function ac.Border(i,j)
local k=a("UIStroke",{ApplyStrokeMode=Enum.ApplyStrokeMode.Border,Transparency=j},i)
ac.Bound[k]=cd
if ac.Get("Border",1)~=1 then
cd(k)end
return k end
local aR={}
local function aE()
return ac.Get("TextSize",100)/100 end
local function aS(i)
local j=i.TextSize
aR[i]=j
if aE()~=1 then
i.TextSize=j*aE()end
return i end
function ac.Apply()
local i=aE()
for j,k in pairs(aR)do
if j.Parent==nil then
aR[j]=nil else
j.TextSize=k*i end end
for j,k in pairs(ac.Bound)do
if j.Parent==nil then
ac.Bound[j]=nil else
k(j)end end end
local ae
local function bG(i)
if typeof(i)=="function"then
return i()end
return c[i]end
local function ce(i)
for j,k in ipairs(i)do
local l=f.Registry[k[1]]
k[3]=k[3]or l and l[k[2]]or k[1][k[2]]end
return function(j,k)
for l,m in ipairs(i)do
local n=m[3]
if typeof(n)~="number"then
n=bG(n)end
local o=1-(1-n)*j
if m[4]then
m[4]:Cancel()end
m[4]=k and h(m[1],k,{[m[2]]=o})
if not k then
m[1][m[2]]=o end end end end
local a0={}
local aK=nil
local bt={}
local a1={Members={}}
local bH={a1}
local function cL(i)
local j={hidden=i,stale=false,Members={}}
table.insert(bH,j)
return j end
local function cf(i)
local j=bt[i]or a1
j.Members[i],bt[i],a0[i],f.Registry[i]=nil,nil,nil,nil end
setmetatable(f.Registry,{__newindex=function(i,j,k)
rawset(i,j,k)
a1.Members[j]=k end})
local cM=1000
local bI,bJ=0,false
local function cN()
local i=f.Registry
for j in pairs(i)do
if j.Parent==nil then
cf(j)end end
for j in pairs(ac.Bound)do
if j.Parent==nil then
ac.Bound[j]=nil end end
for j in pairs(aR)do
if j.Parent==nil then
aR[j]=nil end end end
local function d(i,j)
local k=f.Registry[i]
local l=a0[i]
if not k then
k={}
rawset(f.Registry,i,k)
bt[i]=aK
local m=aK or a1
m.Members[i]=k
bI+=1
if bI>=cM and not bJ then
bJ=true
task.defer(function()
bJ,bI=false,0
if not f.Unloaded then
cN()end end)end end
if not l then
l={}
a0[i]=l end
for m,n in pairs(j)do
local o=bG(n)
k[m]=n
l[m]=o
i[m]=o end
return i end
local function cg(i,j,k)
if not k and i.Parent==nil then
return cf(i)end
local l=a0[i]
if not l then
l={}
a0[i]=l end
for m,n in pairs(j)do
local o=bG(n)
if l[m]~=o or not(k or m=="Rotation")then
l[m]=o
i[m]=o end end end
local function ba(i,j,k)
for l,m in ipairs(bH)do
if m.hidden or(j and m~=a1)then
m.stale=true else
for n,o in pairs(m.Members)do
if not(k and k[n])then
cg(n,o,i)end end end end end
local function ch(i)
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
if l and(i.ActiveTab~=j or math.abs(k.CanvasPosition.Y-m)>n/4)then
l=nil end
return l end end
local function cO(i)
if not i.stale then
return end
i.stale=false
for j,k in pairs(i.Members)do
cg(j,k,false)end end
local function ao()
local i={}
return function(j,k,l)
local m=i[j]
if not m then
m={}
i[j]=m elseif m[k]==l then
return end
m[k]=l
j[k]=l end end
local function aL()
local i=b.Painted.Accent
return i and i.Sequence or ColorSequence.new(c.AccentDeep,c.Accent)end
local function ci()
local i=b.Painted.Toggles
return i and i.Sequence or aL()end
local function cP()
local i=b.Painted.Sliders
return i and i.Sequence or aL()end
local bK=ColorSequence.new(Color3.new(1,1,1))
local function aF(i,j,k)
return{Color=function()
local l=b.Painted[i]
if l then
return l.Sequence end
return k and k()or bK end,Rotation=function()
local l=b.Painted[i]
return l and l.Angle or j end}end
function f:Log(i)
table.insert(self.ActivityLog,1,{time=os.date"%H:%M:%S",title=tostring(i)})
while#self.ActivityLog>20 do
table.remove(self.ActivityLog)end
for j,k in ipairs(self.ActivityListeners)do
self:SafeCallback(k)end end
local function bL()
local i=f.Scheme
i.BackgroundColor=c.PaneMid
i.MainColor=c.PaneTop
i.AccentColor=c.AccentDeep
i.OutlineColor=c.PaneTop:Lerp(c.AccentDeep,.35)
i.FontColor=c.TextPrimary
i.DarkColor=c.PaneBottom end
local cQ={BackgroundTransparency=1,TextSize=14,TextXAlignment=Enum.TextXAlignment.Left,TextTruncate=Enum.TextTruncate.AtEnd}
local a2={Bold={FontFace=function()
return ai.Bold end},Medium={FontFace=function()
return ai.Medium end},Mono={FontFace=function()
return ai.Mono end}}
local function ad(i,j,k)
local l=Instance.new"TextLabel"
for m,n in pairs(cQ)do
if j[m]==nil then
l[m]=n end end
for m,n in pairs(j)do
if m~="FontFace"then
l[m]=n end end
local m=j.FontFace
d(l,a2[if m==bp then"Mono"elseif m==ag then"Medium"else"Bold"])
if not k then
aS(l)end
l.Parent=i
return l end
local function ap(i,j,k)
local l=b8:GetTextSize(i,j,k,Vector2.new(4000,200)).X
return math.ceil(l*aE()*ai.Room)end
local function bM(i,j)
local k={}
for l,m in pairs(i)do
k[l]=m end
for l,m in pairs(j or{})do
k[l]=m end
return k end
local function cR(i,j)
local k={}
for l,m in ipairs(i)do
if m~=j then
table.insert(k,m)end end
return k end
local bb,bc
local function aG()
if bb then
return bb end
local i=f.ScreenGui
local j=i and i.Parent and i.AbsoluteSize
if j and j.X>0 then
bb=j
return j end
local k=a9.CurrentCamera
return k and k.ViewportSize or Vector2.new(1280,720)end
local function cj()
local i=f.ScreenGui
if not(i and i.Parent)then
return a8:GetGuiInset().Y end
bc=bc or math.max(0,-i.AbsolutePosition.Y)
return bc end
local function ck()
local i=a9.CurrentCamera
return i and i.ViewportSize or Vector2.new(1280,720)end
local function cS(i)
local j=ck()
return Vector2.new(i.X.Scale*j.X+i.X.Offset,i.Y.Scale*j.Y+i.Y.Offset)end
local function cl(i)
if typeof(i)=="number"then
return"rbxassetid://"..i end
if typeof(i)=="string"then
if i:match"^rbxasset"or i:match"^https?://"then
return i end
if tonumber(i)then
return"rbxassetid://"..i end
return f.Icons[i]end
return nil end
local function cT(i)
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
local cU={LeftShift="LShift",RightShift="RShift",LeftControl="LCtrl",RightControl="RCtrl",LeftAlt="LAlt",RightAlt="RAlt",LeftSuper="LCmd",RightSuper="RCmd",Return="Enter",Backspace="Back",CapsLock="Caps",Escape="Esc",PageUp="PgUp",PageDown="PgDn",MB1="MB1",MB2="MB2",MB3="MB3",Zero="0",One="1",Two="2",Three="3",Four="4",Five="5",Six="6",Seven="7",Eight="8",Nine="9"}
local function bN(i)
if not i or i==""or i=="None"then
return"None"end
return cU[i]or i end
local function aw(i)
return i.UserInputType==Enum.UserInputType.MouseButton1 or i.UserInputType==Enum.UserInputType.Touch end
local function cV(i)
return i.UserInputType==Enum.UserInputType.MouseMovement or i.UserInputType==Enum.UserInputType.Touch end
local bO={}
local function aB(i,j,k)
local l=i.UserInputType==Enum.UserInputType.Touch
local m,n={os.clock()},{i.Position}
local o,p
local function q()
o:Disconnect()
p:Disconnect()
bO[q]=nil end
bO[q]=true
o=at.InputChanged:Connect(function(r)
if not cV(r)or l and r~=i then
return end
local s=#m
if s>=64 then
m,n,s=table.move(m,33,s,1,{}),table.move(n,33,s,1,{}),s-32 end
m[s+1],n[s+1]=os.clock(),r.Position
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
v=Vector2.new(x.X,x.Y)/w end
k(v,r==Enum.UserInputState.Cancel)end)end
local function cW()
local i,j=pcall(function()
return cF.Network.ServerStatsItem["Data Ping"]:GetValue()end)
if i and typeof(j)=="number"and j>0 then
return j end
local k=aD.LocalPlayer
if k then
local l,m=pcall(k.GetNetworkPing,k)
if l and typeof(m)=="number"and m>0 then
return m*1000 end end
return nil end
local function bP(i)
local j={}
if cG then
table.insert(j,cE)else
if typeof(gethui)=="function"then
local k,l=pcall(gethui)
if k and typeof(l)=="Instance"then
table.insert(j,l)end end
table.insert(j,cC)
if aD.LocalPlayer then
table.insert(j,aD.LocalPlayer:WaitForChild"PlayerGui")end end
for k,l in ipairs(j)do
if pcall(function()
i.Parent=l end)and i.Parent==l then
return end end end
function f:GiveSignal(i)
table.insert(self.Signals,i)
return i end
local function cX(i,...)
local j,k=pcall(i,...)
if not j then
warn("[FishyUI] callback error: "..tostring(k))end end
function f:SafeCallback(i,...)
if typeof(i)=="function"then
task.spawn(cX,i,...)end end
local aa={active={},pending={},stepping=false,connection=nil,frame=0}
local cY=1/240
function aa.Solve(i,j,k,l,m,n)
local o,p=math.sqrt(l),i-k
local q=math.exp(-o*m*n)
if m>=1 then
local r=j+o*p
return k+(p+r*n)*q,(j-o*r*n)*q end
local r,s=o*math.sqrt(1-m*m),o*m
local t,u=math.sin(r*n),math.cos(r*n)
local v=(j+s*p)/r
return k+(p*u+v*t)*q,(j*u-(s*v+r*p)*t)*q end
function aa.Wake(i)
if f.Unloaded then
return end
if aa.stepping then
aa.pending[i]=true else
aa.active[i]=true end
if aa.connection then
return end
aa.connection=aP.RenderStepped:Connect(function(j)
j=math.min(j,.25)
local k=math.min(j,1/20)
local l=math.max(1,math.ceil(k/cY))
local m=k/l
aa.frame+=1
aa.stepping=true
for n in pairs(aa.active)do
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
aa.active[n]=nil end end
aa.stepping=false
for n in pairs(aa.pending)do
aa.active[n]=true
aa.pending[n]=nil end
if next(aa.active)==nil then
aa.connection:Disconnect()
aa.connection=nil end end)end
function aa.Stop()
if aa.connection then
aa.connection:Disconnect()end
aa.connection=nil
table.clear(aa.active)
table.clear(aa.pending)end
local function bu(i,j,k,l,m)
m=m or.01
local n={value=k,velocity=0,target=k,Whole=true}
function n:Step(o)
self.value,self.velocity=aa.Solve(self.value,self.velocity,self.target,i,j,o)
if math.abs(self.target-self.value)<m and math.abs(self.velocity)<m*10 then
self.value,self.velocity=self.target,0
return false end
return true end
function n:Render()
l(self.value,self.velocity)end
function n:Set(o)
if o==self.target and self.value==o and self.velocity==0 then
return end
self.target=o
aa.Wake(self)end
function n:Snap(o)
self.value,self.target,self.velocity=o,o,0
l(o,0)end
l(k,0)
return n end
local function cm(i,j,k)
if typeof(k)=="number"then
i[j]=k else
d(i,{[j]=k})end end
local function bv(i,j,k,l)
local m=d(a("ImageLabel",{Name="GlassEdge",Size=UDim2.fromScale(1,1),BackgroundTransparency=1,BorderSizePixel=0,Image=cc.GlassEdge,ScaleType=Enum.ScaleType.Slice,SliceCenter=Rect.new(50,50,78,78),SliceScale=math.max(j,1)/e.SliceBaseRadius,ZIndex=l or 1},i),{ImageColor3=function()
return b.Current.paint.Edge and Color3.new(1,1,1)or c.Rim end})
cm(m,"ImageTransparency",k)
d(a("UIGradient",{Rotation=104,Transparency=ax(0,0,.50,.30,1,.08)},m),{Color=cK})
return m end
local function a3(i,j,k,l)
local m=d(a("ImageLabel",{Name="Shadow",AnchorPoint=Vector2.new(.5,.5),Position=UDim2.fromScale(.5,.5),Size=UDim2.new(1,j*2,1,j*2),BackgroundTransparency=1,Image=cc.GlassGlow,ScaleType=Enum.ScaleType.Slice,SliceCenter=Rect.new(50,50,78,78),SliceScale=j/e.GlowRingInset,ZIndex=l or 0},i),{ImageColor3="Shadow"})
cm(m,"ImageTransparency",k)
return m end
local function cZ(i,j,k,l)
local m=d(a("Frame",{Name="Specular",AnchorPoint=Vector2.new(.5,0),Position=UDim2.new(.5,0,0,1),Size=UDim2.new(1,-j,0,1),BackgroundColor3=Color3.new(1,1,1),BorderSizePixel=0,ZIndex=l or 1},i),{BackgroundTransparency=function()
return 1-(1-k)*(1-c.Calm)end})
a("UIGradient",{Transparency=ax(0,1,.5,0,1,1)},m)
return m end
local function bw()
local i=c.PaneMid
return math.clamp((i.R*.3+i.G*.6+i.B*.1-.35)/.3,0,1)end
local function aT(i)
local j,k=b.Painted.Popups,b.Painted.Window
if j then
return b.Sample(j.Stops,i)end
local l=if k and#k.Stops>1 then.3 else 1
local m=c.LensTint
local n=(1-bw())*(.2+.8*math.clamp((math.max(c.Rim.R,c.Rim.G,c.Rim.B)-.58)/.42,0,1))*(1-.7*c.Calm)
local o=Color3.new(m.R*.54,m.G*.56,m.B*(.76-.2*c.Calm))
local p,q=c.PaneMid:Lerp(c.PaneTop,l):Lerp(o,.42*n),c.PaneMid:Lerp(o,.3*n)
local r=c.PaneMid:Lerp(c.PaneBottom,l):Lerp(o,.2*n):Lerp(c.AccentDeep,.08)
if i<.5 then
return p:Lerp(q,i*2)end
return q:Lerp(r,i*2-1)end
local function bx()
return ColorSequence.new{ColorSequenceKeypoint.new(0,aT(0)),ColorSequenceKeypoint.new(.5,aT(.5)),ColorSequenceKeypoint.new(1,aT(1))}end
local function aU()
local i,j=aT(.5),c.Accent
for k=1,20 do
if b.Contrast(j,i)>=b.READABLE then
break end
j=j:Lerp(c.TextPrimary,.1)end
return j end
local function bd()
return math.max(0,c.BorderTransparency-.12)end
local function bQ(i,j,k,l)
i.BackgroundColor3=Color3.new(1,1,1)
i.BorderSizePixel=0
d(i,{BackgroundTransparency=l and"WindowClear"or"PaneTransparency"})
local m=ab(i,j)
local n=d(a("UIGradient",{Rotation=115},i),l and aF("Window",115,bF)or aF("Popups",90,bx))
if l then
d(n,{Transparency=function()
return ax(0,.05*(1-c.Calm),1,.08*(1-c.Calm))end})end
local o=d(ac.Border(i),{Color="Rim",Transparency="BorderTransparency"})
a("UIGradient",{Rotation=110,Transparency=ax(0,0,.45,.72,1,.4)},o)
local p=cZ(i,j*4,.35,k-1)
local q=bv(i,j,"EdgeTransparency",k)
return{Corner=m,Border=o,Specular=p,Edge=q}end
local function c_()
return 1-c.CardFill end
local function c0()
return b.Current.paint.Borders and.4 or.68+c.BorderTransparency*.3 end
local function cn(i)
return function()
return b.Painted[i]and Color3.new(1,1,1)or c.Deep end end
local function bR()
return.5+.28*math.max(bw(),c.Field.G)end
local function be()
return if b.Current.paint.Borders then c.Rim else c.Rim:Lerp(c.LensTint,math.max(bw(),.85))end
local function by(i,j,k)
local l=bQ(i,j,k)
d(i,{BackgroundTransparency="PopupClear"})
return l end
local aV,aM,bf,ay=1,2,3,4
local function bg(i,j)
local k={t=-1}
k.Clip=a("Frame",{Name="Join",BackgroundTransparency=1,ClipsDescendants=true,Visible=false,ZIndex=j},i)
k.Ring=a("Frame",{BackgroundTransparency=1,AnchorPoint=Vector2.new(.5,.5)},k.Clip)
local function l(m,n)
local o=a("Frame",{BackgroundTransparency=1,Position=UDim2.fromOffset(n,n),Size=UDim2.new(1,-n*2,1,-n*2),ZIndex=m},k.Ring)
a("UICorner",{CornerRadius=UDim.new(.5,0)},o)
return a("UIStroke",{},o)end
k.GlassStroke,k.RimStroke=l(1,0),l(2,1)
d(k.RimStroke,{Color="Rim",Transparency=bd})
d(k.GlassStroke,{Color=function()
return aT(math.max(0,k.t))end})
function k.Place(m,n,o,p,q,r,s,t,u)
m(k.Clip,"Visible",p>=1)
if p<1 then
return end
local v=3
local w=if n<=aM then not o else o
local x,y,z,A
if n%2==1 then
x,y=w and q-p or s-v,n==aV and r or t-p
z,A=w and 0 or p+v,n==aV and p or 0
m(k.Clip,"Size",UDim2.fromOffset(p+v,p))else
x,y=n==ay and q or s-p,w and r-p or t-v
z,A=n==ay and p or 0,w and 0 or p+v
m(k.Clip,"Size",UDim2.fromOffset(p,p+v))end
m(k.Clip,"Position",UDim2.fromOffset(x,y))
m(k.Ring,"Position",UDim2.fromOffset(z,A))
m(k.Ring,"Size",UDim2.fromOffset(p*2,p*2))
m(k.GlassStroke,"Thickness",math.ceil(p*.45)+v+2)
local B=math.floor(math.clamp((y+p/2)/math.max(1,u),0,1)*20+.5)/20
if B~=k.t then
k.t=B
k.GlassStroke.Color=aT(B)end end
return k end
local function bz(i,j)
i.BorderSizePixel=0
d(i,{BackgroundColor3=cn"Cards",BackgroundTransparency=c_})
ac.Corner(i,j,"CardCorner",12)
d(a("UIGradient",{},i),aF("Cards",90))
return d(ac.Border(i),{Color="Rim",Transparency=c0})end
local function aW(i,j,k)
local function l()
return not k and b.Painted.Fields end
i.BorderSizePixel=0
d(i,{BackgroundColor3=function()
return l()and Color3.new(1,1,1)or c.Field end,BackgroundTransparency=function()
if l()then
return.12 end
return math.min(c.FieldTransparency,.5+.4*math.max(bw(),c.Field.G))end})
ac.Corner(i,j,"ButtonCorner",9)
local m=a("UIGradient",{Transparency=ax(0,0,1,.35),Rotation=90},i)
if not k then
d(m,aF("Fields",90))end
return d(ac.Border(i,.78),{Color=be})end
local function co(i,j,k,l)
local m=f.Registry[i].BackgroundTransparency
local function n()
local o=m()
return k.Disabled and o+(1-o)*.5 or o end
d(i,{BackgroundTransparency=n})
return function()
l.TextTransparency=k.Disabled and.5 or 0
i.BackgroundTransparency,j.Transparency=n(),k.Disabled and.9 or.78 end end
local function bS(i,j,k,l)
local m=a("Frame",{Name="Fill",BackgroundColor3=Color3.new(1,1,1),BorderSizePixel=0,ZIndex=j},i)
d(a("UIGradient",{},m),{Color=k,Rotation=function()
local n=b.Painted[l]or b.Painted.Accent
return n and n.Angle or 0 end})
return m end
local function bT(i,j,k,l)
local m=d(a("Frame",{Name="Knob",AnchorPoint=Vector2.new(.5,.5),Size=UDim2.fromOffset(j,j),BorderSizePixel=0,ZIndex=l},i),{BackgroundColor3=function()
return(b.Current.paint.Knobs or c.Knob.G>.5)and c.Knob or Color3.new(1,1,1)end})
if k then
ab(m,k)end
d(a("UIStroke",{Transparency=.65},m),{Color=function()
return b.Current.paint.Knobs and b.Luminance(c.Knob)<.2 and Color3.new(1,1,1)or c.Ink end})
return m end
local function bU()
return b.Painted.Tabs and.25 or.62 end
local function aX(i,j,k,l,m)
local n=d(a("Frame",{Name="Lens",AnchorPoint=Vector2.new(.5,.5),Position=UDim2.fromScale(.5,.5),Size=UDim2.fromScale(1,1),BackgroundColor3=Color3.new(1,1,1),BorderSizePixel=0,ZIndex=k},i),{BackgroundTransparency=bU})
ab(n,j)
d(a("UIGradient",{Transparency=NumberSequence.new(0,m and 0 or.63)},n),aF("Tabs",0,aL))
if l then
d(a("UIStroke",{ApplyStrokeMode=Enum.ApplyStrokeMode.Border,Transparency=.6},n),{Color="Accent"})end
return n end
local function bh(i,j,k,l,m)
local n=a("Frame",{Name="Tile",AnchorPoint=Vector2.new(.5,.5),Size=UDim2.fromOffset(k,l),BackgroundColor3=Color3.new(1,1,1),BorderSizePixel=0,ZIndex=j},i)
ab(n,m or 8)
d(a("UIGradient",{Rotation=45},n),{Color=aL})
return n end
local function c1(i,j)
local k=math.max(i.AbsoluteSize.X,i.AbsoluteSize.Y)
local l=d(a("Frame",{Name="Pulse",AnchorPoint=Vector2.new(.5,.5),Position=UDim2.fromScale(.5,.5),Size=UDim2.fromOffset(0,0),BackgroundTransparency=.72,BorderSizePixel=0,ZIndex=j or 5},i),{BackgroundColor3="Accent"})
ab(l,999)
h(l,g.Move,{Size=UDim2.fromOffset(k*1.3,k*1.3),BackgroundTransparency=1})
task.delay(g.Move.Time,function()
l:Destroy()end)end
local function cp(i,j,k)
local l=a("TextButton",{Name=j,Text="",AutoButtonColor=false,BackgroundTransparency=1,AnchorPoint=Vector2.new(1,0),Position=UDim2.new(1,k,0,13),Size=UDim2.fromOffset(e.HeaderButton,e.HeaderButton),ZIndex=20},i)
local m
local function n(o)
if not m then
m=d(a("Frame",{Name="Plate",AnchorPoint=Vector2.new(.5,.5),Position=UDim2.fromScale(.5,.5),Size=UDim2.new(1,-6,0,24),BackgroundTransparency=1,BorderSizePixel=0,ZIndex=20},l),{BackgroundColor3="LensTint"})
ab(m,7)end
h(m,o and g.Hover or g.Leave,{BackgroundTransparency=o and.8 or 1})end
local o=a("UIScale",{Scale=1},l)
l.MouseEnter:Connect(function()
n(true)
h(o,g.Enter,{Scale=1.08})
ae"Hover"end)
l.MouseLeave:Connect(function()
n(false)
h(o,g.Leave,{Scale=1})end)
l.MouseButton1Down:Connect(function()
h(o,g.Press,{Scale=.9})end)
l.MouseButton1Up:Connect(function()
h(o,g.Enter,{Scale=1.08})end)
l.MouseButton1Click:Connect(function()
ae"Press"end)
return l end
local function c2(i,j)
local k=a("TextButton",{Name="Close",Text="",AutoButtonColor=false,BackgroundTransparency=1,AnchorPoint=Vector2.new(1,0),Position=UDim2.new(1,-10,0,10),Size=UDim2.fromOffset(18,18),ZIndex=30},i)
local l=d(a("Frame",{Size=UDim2.fromScale(1,1),BackgroundTransparency=.9,BorderSizePixel=0,ZIndex=30},k),{BackgroundColor3="LensTint"})
ab(l,6)
local m=d(a("Frame",{AnchorPoint=Vector2.new(.5,.5),Position=UDim2.fromScale(.5,.5),Size=UDim2.fromOffset(9,2),BorderSizePixel=0,ZIndex=31},k),{BackgroundColor3="TextSecondary"})
ab(m,1)
k.MouseEnter:Connect(function()
h(l,g.Hover,{BackgroundTransparency=.76})
h(m,g.Hover,{Size=UDim2.fromOffset(11,2),BackgroundColor3=c.TextPrimary})
ae"Hover"end)
k.MouseLeave:Connect(function()
h(l,g.Leave,{BackgroundTransparency=.9})
h(m,g.Leave,{Size=UDim2.fromOffset(9,2),BackgroundColor3=c.TextSecondary})end)
k.MouseButton1Click:Connect(function()
j:ClosePopup()end)
return k end
local function a4(i,j,k,l)
local m=k.Axis~="X"
local n,o=m and i.Position.X or i.Position.Y,m and i.Size.X or i.Size.Y
local p={Whole=true,value=0,velocity=0,target=0,targetFn=nil,length=k.Height or k.Width,press=0,pressVelocity=0,pressTarget=0,holdUntil=0}
local function q()
if p.targetFn then
return p.targetFn()end
return p.target end
local r=ao()
local function s()
local t=math.abs(p.velocity)
local u=math.min(k.MaxStretch,t*k.StretchPerSpeed)
local v=p.value-u*(p.velocity>=0 and.65 or.35)
local w=(u/k.MaxStretch)*k.Squash
local x=math.max(0,p.press)
if m then
r(i,"Position",UDim2.new(n.Scale,n.Offset,0,v))
r(i,"Size",UDim2.new(o.Scale,o.Offset,0,p.length+u))
r(j,"Size",UDim2.new(1,-(w+x*k.PressX)*2,1,-x*k.PressY*2))else
r(i,"Position",UDim2.new(0,v,n.Scale,n.Offset))
r(i,"Size",UDim2.new(0,p.length+u,o.Scale,o.Offset))
r(j,"Size",UDim2.new(1,-x*k.PressX*2,1,-(w+x*k.PressY)*2))end
if l then
local y=math.min(1,t/700)
l.ImageTransparency=k.FlareRest-(k.FlareRest-k.FlarePeak)*y end end
local t,u=-1,0
function p:Step(v)
if t~=aa.frame then
t,u=aa.frame,q()end
local w=u
self.value,self.velocity=aa.Solve(self.value,self.velocity,w,ah.Move,ah.Give,v)
self.press,self.pressVelocity=aa.Solve(self.press,self.pressVelocity,self.pressTarget,ah.Quick,ah.Give,v)
if os.clock()>=self.holdUntil and math.abs(w-self.value)<.05 and math.abs(self.velocity)<.5 and math.abs(self.pressTarget-self.press)<.002 and math.abs(self.pressVelocity)<.02 then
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
aa.Wake(self)end
function p:Wake(v)
if v then
self.holdUntil=math.max(self.holdUntil,os.clock()+v)end
aa.Wake(self)end
function p:Snap()
self.value,self.velocity=q(),0
s()end
function p:SetPressed(v)
self.pressTarget=v and 1 or 0
aa.Wake(self)end
return p end
local aj={New={},Lists={}}
function aj.Clip(i,j)
local k=aj.Lists[i]
local l=i.AbsolutePosition.Y
local m=l+i.AbsoluteWindowSize.Y
for n=#k,1,-1 do
local o=k[n]
if not o.Parent then
table.remove(k,n)else
local p=o.AbsoluteSize
local q,r=o.AbsolutePosition.Y+p.Y/2,math.max(p.X,p.Y)/2
local s=q-r>=l-.5 and q+r<=m+.5
if o.Visible~=s then
j[o]=s end end end end
function aj.Look(i)
local j={}
for k in pairs(i)do
if aj.Lists[k]then
aj.Clip(k,j)end end
for k,l in pairs(j)do
k.Visible=l end end
function aj.Sort()
aj.Due=false
local i,j={},{}
for k,l in ipairs(aj.New)do
local m=l:FindFirstAncestorWhichIsA"ScrollingFrame"
if m then
local n=aj.Lists[m]
if not n then
n={}
aj.Lists[m]=n
local function o()
if#aj.New>0 then
aj.Sort()end
aj.Look{[m]=true}end
for p,q in ipairs{"CanvasPosition","AbsoluteSize","AbsoluteCanvasSize"}do
m:GetPropertyChangedSignal(q):Connect(o)end
m.Destroying:Connect(function()
aj.Lists[m]=nil end)end
table.insert(n,l)
i[m]=true elseif l.Parent and not l:FindFirstAncestorWhichIsA"ScreenGui"then
table.insert(j,l)end end
aj.New=j
aj.Look(i)end
function aj.Add(i)
table.insert(aj.New,i)
if aj.Due then
return end
aj.Due=true
task.delay(0,aj.Sort)end
local function cq(i,j)
local k=a("Frame",{Name="Chevron",AnchorPoint=Vector2.new(.5,.5),BackgroundTransparency=1,Size=UDim2.fromOffset(10,10),ZIndex=j},i)
local l={}
for m,n in ipairs{45,-45}do
l[m]=a("Frame",{AnchorPoint=Vector2.new(.5,.5),Position=UDim2.new(.5,0,.5,m==1 and-2 or 2),Size=UDim2.fromOffset(6,1.5),Rotation=n,BorderSizePixel=0,ZIndex=j},k)
aj.Add(l[m])end
return k,l end
local function c3(i,j)
local k=a("Frame",{Name="Check",AnchorPoint=Vector2.new(.5,.5),Position=UDim2.fromScale(.5,.5),BackgroundTransparency=1,Size=UDim2.fromOffset(12,12),ZIndex=j},i)
local l=d(a("Frame",{AnchorPoint=Vector2.new(.5,.5),Position=UDim2.fromOffset(2.9,7.3),Size=UDim2.fromOffset(0,2),Rotation=45,BorderSizePixel=0,ZIndex=j},k),{BackgroundColor3=aq})
local m=d(a("Frame",{AnchorPoint=Vector2.new(.5,.5),Position=UDim2.fromOffset(7.3,5.6),Size=UDim2.fromOffset(0,2),Rotation=-50,BorderSizePixel=0,ZIndex=j},k),{BackgroundColor3=aq})
ab(l,1)
ab(m,1)
aj.Add(l)
aj.Add(m)
local n=0
local function o(p,q)
n+=1
local r=n
if q then
l.Size=UDim2.fromOffset(p and 4.5 or 0,2)
m.Size=UDim2.fromOffset(p and 9 or 0,2)
return end
if p then
h(l,g.Press,{Size=UDim2.fromOffset(4.5,2)})
task.delay(.08,function()
if r==n then
h(m,g.Exit,{Size=UDim2.fromOffset(9,2)})end end)else
h(m,g.Exit,{Size=UDim2.fromOffset(0,2)})
h(l,g.Exit,{Size=UDim2.fromOffset(0,2)})end end
return k,o end
local af={SessionStart=os.clock(),Fps=0,Ping=nil,Region="--",Listeners={},Running=false}
function af.Strength(i)
if not i or i<=0 then
return 0 end
if i<=e.PingGood then
return 3 end
if i<=e.PingFair then
return 2 end
return 1 end
function af.StrengthColor(i)
if i>=3 then
return c.Accent end
if i==2 then
return c.Warning end
return c.Danger end
function af.Clock(i)
i=math.max(0,math.floor(i))
return string.format("%02d:%02d:%02d",math.floor(i/3600),math.floor(i%3600/60),i%60)end
function af.OnTick(i)
table.insert(af.Listeners,i)end
function af.Tell()
for i,j in ipairs(af.Listeners)do
f:SafeCallback(j)end end
function af.Start()
if af.Running then
return end
af.Running=true
task.spawn(function()
local i=aD.LocalPlayer
if not i then
return end
local j,k=pcall(function()
return cD:GetCountryRegionForPlayerAsync(i)end)
if j and typeof(k)=="string"and k~=""then
af.Region=k end end)
local function i()
af.Ping=cW()
af.Tell()end
local function j()
if f.Unloaded then
return end
i()
af.Timer=task.delay(1,j)end
task.defer(j)end
local bV,aN={},nil
function af.CountFrames(i,j)
bV[i]=j or nil
if next(bV)==nil then
if aN then
aN:Disconnect()end
aN=nil elseif not aN then
local k,l,m=0,0,.25
aN=aP.Heartbeat:Connect(function(n)
k+=1
l+=n
if l<m then
return end
af.Fps=math.floor(k/l+.5)
k,l=0,0
if m<1 then
m=1
af.Tell()end end)end end
function af.Stop()
table.clear(bV)
if aN then
aN:Disconnect()end
aN=nil
if af.Timer then
task.cancel(af.Timer)end
af.Timer=nil end
local bi=av.."/setup.json"
local ak={TabOrder={},FontFamily="Gotham",Pill=""}
local function a5()
if typeof(writefile)~="function"then
return end
pcall(function()
if typeof(isfolder)=="function"and typeof(makefolder)=="function"and not isfolder(av)then
makefolder(av)end
writefile(bi,bo:JSONEncode(ak))end)end
local function c4()
if typeof(readfile)~="function"or typeof(isfile)~="function"then
return end
pcall(function()
if not isfile(bi)then
return end
local i=bo:JSONDecode(readfile(bi))
if typeof(i)~="table"then
return end
for j,k in pairs(i)do
if typeof(k)==typeof(ak[j])then
ak[j]=k end end end)end
local function c5()
ak.FontFamily,ak.Pill,ak.SoundEnabled,ak.SoundVolume,ak.TabOrder="Gotham","",true,.6,{}
if typeof(delfile)=="function"and typeof(isfile)=="function"then
pcall(function()
if isfile(bi)then
delfile(bi)end
if isfile(bq)then
delfile(bq)end end)else
a5()end end
function f:SetLanguage()
return true end
function f:T(i)
return i=="factory_reset"and"Factory Reset"or i end
local bj={{Name="Gotham",Font=Enum.Font.Gotham,Weights={400,500,700,900}},{Name="Builder",Font=Enum.Font.BuilderSans},{Name="Roboto",Font=Enum.Font.Roboto},{Name="Nunito",Font=Enum.Font.Nunito,Label=11},{Name="Ubuntu",Font=Enum.Font.Ubuntu},{Name="Source",Font=Enum.Font.SourceSans,Label=12},{Name="Titillium",Font=Enum.Font.TitilliumWeb,Label=12},{Name="Josefin",Font=Enum.Font.JosefinSans,Label=11},{Name="Oswald",Font=Enum.Font.Oswald,Label=12},{Name="Merriweather",Font=Enum.Font.Merriweather,Room=1.08},{Name="Fredoka",Font=Enum.Font.FredokaOne,Weights={400}},{Name="Mono",Font=Enum.Font.RobotoMono,Room=1.12}}
for i,j in ipairs(bj)do
j.Family=Font.fromEnum(j.Font).Family
j.Weights=j.Weights or{400,700}
b.Fonts[j.Name]=j end
local bW={[100]="Thin",[200]="ExtraLight",[300]="Light",[400]="Regular",[500]="Medium",[600]="SemiBold",[700]="Bold",[800]="ExtraBold",[900]="Heavy"}
local function bk(i,j)
return Font.new(i.Family,Enum.FontWeight[bW[math.clamp(math.floor(j/100+.5),1,9)*100]])end
local function c6(i)
if i.Learned then
return true end
local j,k=pcall(function()
return b8:GetFamilyInfoAsync(i.Family)end)
if not j or typeof(k)~="table"or typeof(k.Faces)~="table"then
return false end
local l,m={},{}
for n,o in pairs(k.Faces)do
local p=typeof(o.Weight)=="EnumItem"and o.Weight.Value or tonumber(o.Weight)
if p and bW[p]and not l[p]then
l[p]=true
table.insert(m,p)end end
if#m==0 then
return false end
table.sort(m)
i.Weights,i.Learned=m,true
return true end
local function bA()
local i=b.Current
local j=b.Fonts[i.font or ak.FontFamily]or bj[1]
local k=i.set.Weight or 500
local l=math.min(900,k+200)
local m=j.Name..k
f.FontFamily=j.Name
if ai.Id==m then
return false end
ai.Id=m
ai.Bold,ai.Medium=bk(j,l),bk(j,k)
ai.Mono=if j.Name=="Mono"then ai.Bold else bp
ai.Room=(j.Room or 1)*(1+math.max(0,l-700)/200*.08)
f.Scheme.Font=ai.Bold
return true end
function f:SetFontFamily(i)
local j=b.Current
if j.font and not self:_mayRestyle()then
return true end
ak.FontFamily=(b.Fonts[i]or bj[1]).Name
a5()
if j.font then
j.font=nil
b.Save()end
if bA()then
ac.Apply()end
ba()
return true end
local cr,bl,bX
do
cr=as"SoundService"
local i="rbxasset://sounds/electronicpingshort.wav"
ak.SoundEnabled=true
ak.SoundVolume=.6
local j={ToggleOn={Speed=1.65,Volume=.30},ToggleOff={Speed=1.12,Volume=.24},Tick={Speed=2.30,Volume=.07,MinGap=.035},Tab={Speed=.72,Volume=.26},Open={Speed=.95,Volume=.32},Close={Speed=.66,Volume=.26},End={Speed=.8,Volume=.10,MinGap=.08},Hover={Speed=2.60,Volume=.045,MinGap=.05},Deploy={Speed=1.35,Volume=.24},Press={Speed=1.90,Volume=.16}}
local k
bl,k={},{}
local function l(m)
local n=bl[m]
if n and n.Parent then
return n end
local o=j[m]
local p=a("Sound",{Name="FishyUI_"..m,SoundId=i,PlaybackSpeed=o.Speed,Volume=o.Volume,RollOffMaxDistance=0},cr)
bl[m]=p
return p end
function ae(m,n)
if not f.SoundEnabled or f.Unloaded then
return end
local o=j[m]
if not o then
return end
local p=os.clock()
if o.MinGap and p-(k[m]or 0)<o.MinGap then
return end
k[m]=p
pcall(function()
local q=l(m)
q.Volume=o.Volume*f.SoundVolume
if n then
q.PlaybackSpeed=o.Speed*n end
q.TimePosition=0
q:Play()end)end
f.SoundEnabled=true
f.SoundVolume=.6
function f:SetSoundEnabled(m)
self.SoundEnabled=m==true
ak.SoundEnabled=self.SoundEnabled
a5()end
function f:SetSoundVolume(m)
self.SoundVolume=math.clamp(tonumber(m)or.6,0,1)
ak.SoundVolume=self.SoundVolume
a5()end
function f:PlaySound(m)
ae(m)end
function bX()
f.SoundEnabled=ak.SoundEnabled~=false
f.SoundVolume=tonumber(ak.SoundVolume)or.6 end end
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
local E=math.clamp(C/2,math.min(C,i),j)
local F=l:ToLocal(at:GetMouseLocation()).X
if F<x.X or F>y.X then
F=(x.X+y.X)/2 end
local G=E/2+math.min(k*.8,(C-E)/2)
F=math.clamp(F,x.X+G,math.max(x.X+G,y.X-G))
local H=a("Frame",{Name="Pour",BackgroundTransparency=1,Size=UDim2.fromScale(1,1)})
local I=a("Frame",{Name="Cut",BackgroundTransparency=1,ClipsDescendants=z,ZIndex=2,Position=z and UDim2.fromOffset(-4000,t and A-4000 or A)or nil,Size=UDim2.fromOffset(9000,4000)},H)
local J,K=z and 4000 or 0,if not z then 0 elseif t then 4000-A else-A
local L=a("Frame",{Name="Inner",BackgroundTransparency=1,Size=UDim2.fromOffset(o,p),ZIndex=2})
for M,N in ipairs(m:GetChildren())do
if N:IsA"GuiObject"and N.Name~="Specular"and N.Name~="GlassEdge"then
N.Parent=L end end
L.Parent=m
a("TextButton",{Name="Catcher",Text="",AutoButtonColor=false,BackgroundTransparency=1,Size=UDim2.fromScale(1,1),ZIndex=0},m)
a("Folder",{Name="PopupCatcher"},H)
m.AnchorPoint,m.ZIndex,m.ClipsDescendants=Vector2.zero,2,true
m.Parent=I
local M=a3(I,20,"ShadowTransparency",0)
M.AnchorPoint=Vector2.zero
local N=z and{bg(I,3),bg(I,3)}or{}
local O=ao()
local P,Q=t and 2 or 4,t and 4 or 2
local R={F-E/2,A,F+E/2,A}
local S,T={0,0,0,0},{R[1],A,R[3],A}
local U=true
local V={Shell=H}
function V:Step(W)
local X=(R[P]-A)/(w[P]-A)
T[P],T[Q]=U and w[P]or A,U and X>.86 and w[Q]or A
local Y=math.clamp(if not U then X*1.1-.25 elseif D then X*1.1 else X*1.25-.12,0,1)
if U then
Y=D and Y^.6 or Y*Y*(3-2*Y)end
T[1]=F-E/2+(w[1]-F+E/2)*Y
T[3]=F+E/2+(w[3]-F-E/2)*Y
local Z=false
for _=1,4 do
local al=_%2==1
local am=if al then(U and 520 or 1300)elseif _==P then(U and 270 or 430)else(U and 300 or 1200)
local an=if not U then 1 elseif al then.74 elseif _==P then.76 else.66
local ar=T[_]-R[_]
if math.abs(ar)>.12 or math.abs(S[_])>3 then
S[_]+=(am*ar-2*math.sqrt(am)*an*S[_])*W
R[_]+=S[_]*W
Z=true else
R[_],S[_]=T[_],0 end end
return Z and(U or math.abs(R[P]-A)>3)end
function V:Render()
local W,X=math.floor(R[1]+.5),math.floor(R[2]+.5)
local Y,Z=math.max(W+2,math.floor(R[3]+.5)),math.max(X+1,math.floor(R[4]+.5))
local _,al=Y-W,Z-X
local am=math.abs((t and Z or X)-A)
local an=U and math.min(28,_*.34)*math.clamp(1.3-2*al/p,0,1)or 0
local ar=math.floor(math.min(math.max(s,an),_/2,math.max(al,4))+.5)
local az=z and math.floor(ar*math.clamp(1-am/6,0,1)+.5)or 0
local aA=t and X or X-az
O(m,"Position",UDim2.fromOffset(W+J,aA+K))
O(m,"Size",UDim2.fromOffset(_,al+az))
O(r,"CornerRadius",UDim.new(0,ar))
local aC=math.floor(math.clamp(1-math.abs(R[P]-A)/p,0,1)*18+.5)
O(L,"Position",UDim2.fromOffset(0,w[2]-aA-B*aC))
O(L,"Size",UDim2.fromOffset(q and o or _,p))
O(L,"Visible",al>26)
O(M,"Position",UDim2.fromOffset(W-20+J,aA-20+K))
O(M,"Size",UDim2.fromOffset(_+40,al+az+40))
for aH,aI in ipairs(N)do
local aJ=if aH==2 then y.X-Y else W-x.X
local aO=math.floor(math.clamp(math.min(aJ,al*.5,k*(1-am/4)),0,k)+.5)
aI.Place(O,t and bf or aV,(aH==2)~=t,aO,W+J,X+K,Y+J,Z+K,t and 4000 or al+az)end
if not U and not V.gone and math.abs(R[P]-A)<=3 then
V.gone=true
task.defer(function()
H:Destroy()
if f.Unloaded or not n.Parent or n:FindFirstChildOfClass"UIScale"then
return end
local aH=a("UIScale",{Scale=1.025},n)
h(aH,g.Move,{Scale=1})
task.delay(g.Move.Time,function()
aH:Destroy()end)end)end end
function V.Close()
U,m.Interactable=false,false
for W=1,4 do
S[W]*=.3 end
aa.Wake(V)end
V:Render()
aa.Wake(V)
return V end end
local ar,bB,aH,a6,cs,ct,al,bY
do
local i="iVBORw0KGgoAAAANSUhEUgAABAAAAAEYBAMAAAAwjpnhAAAAG1BMVEX///////////////////////////////////8HBRbfAAAACXRSTlMAKFB9r+taqv8mVsscAAAcaUlEQVR42u1dPXPcRrY9AKmmI7vJQHa0DzMBxdA/wT/B8UbQBEOFJAPtWAHXYiDPMpCYPWqCITbZ2OvV5rIk59RXFTnBEPrYKlvBqCnZr5awDbygu9EXPRiSkvbVC3BPlaTRDNBfuH37nntvNwBGoxEEEsXbz/H7PoD5L/DbvQh5CiCQKI693x6YP3fNzaG51n5+HiF/acp4Zu59KFH88iV+vfMFfrv/OX5/RO4JJIo35NonpGz7+1tzz8sv8NsPX+LXb73flfl84Uv8+h1puzL//vIlfv27+f+8KeM7rw1N7n/Ic6DZYAFgAWCwADBYABgMBoPROD9AaDgm5biWAysAc4YHX/gSv/7jc/z+2PDSZ4bDWj45T+6134cR8n8Z7urz1GPz502E/IXhwPcNbz4m/DbwOOy3hHc/83iw/xvl8bb9T0g7Kcduav/ZBmAjkMECwGABYLAAMBgMBqNZfgDLH20s/LkXr6Yc9M4X+O17wmGPSRzbj5Nbnmzj2P809dgybfz8GanD5+AWlovD49m0jSBlpuTeecOv92mnSRv+1fD+sw3ARiCDBYDBAsBgAWAwGAxGs/wAln9Sf8D3hIsGJGa973HcZybv3HLcOZL37ue873u89iHh0Y89nqu8+9+QmL3ltD7/fenl9Nsyfib9+47EyZVpx5OG959tADYCGSwADBYABgsAg8FgMJrlB5gzPPQxyXn3Y+J2f/sPJrf8occzHxgO+oJwWspT52ti5ZRn+zw59PgsCMd+WbOHXnl10DJsLH3uc/z+lPD1fVJ3k/vPNgAbgQwWAAYLAIMFgMFgMBjN8gP4nPGxt0fd/mb3lz8l+e3HHk99bH6/4+W4/0zy6v14NuWxDzwui5oyvvX4scUFUi/No/c/0/bVceam9Z9tADYCGSwADBYABgsAg8FgMJrlB6Dn5f3Ly2/3c8gpz/X3nM8TDkrPvafxaHpGneXYNu/9ufkzK6ZOc9x9/k7rp5z8kbf//h7pI+XYTe4/2wBsBDJYABgsAAwWAAaDwWA0yw8wR/a9v/Ti1cfeeXr0vPwXJG7+xsulpzFoe6/dQ1+X8055bN25dqFXdt1+evrbQ+8sP//cvbCmrU3tP9sAbAQyWAAYLAAMFgAGg8FgNMsPQPPev4U7T+4F2QdPuaOfv055aUjO05vzeHJaw3mDmt9D8s69Z179LwjP9cu84J3JX/fePxvHf1Lzjr+m9p9tADYCGSwADBYABgsAg8FgMJrlBwi899/d9+LNlOs+IWfl7cOdcffkjHPyAu899995HHauJsf+Xg0Pfu7ltVfWMu9sv5+9c//pOXkXPL7c5P6zDcBGIIMFgMECwGABYDAYDEYz/QAK1fPzH3k81L5Pz+5RD2fw1JeGK//dy5m3efVPyD76hzX1Uj4czHh3H83lT0n7fiDv/rvr8XyF6vn+d0kdTe4/2wBsBDJYABgsAAwWAAaDwWA00w9wbN6P9y3c2fiPPa76xvDZO4TrWh7s55/freGyPxMO/Ii88/4ZaQPlqXM19aek3J+99/GlpC1PvDZa3v625rz+JvefbQA2AhksAAwWAAYLAIPBYDCa5wewPPMXkvNuuWpKeOYzwlN/IPnt/jv0Qo/bnhbLDma8n2+fNtKLy9+r2U8P0uYX5t/nXswepIy7mM4FaGL/2QZgI5DBAsBgAWCwADAYDAajmX4Aeg6ePUvugbfH3HJImvdel3d+l3DN0NsLb/mqPevumVe+5cnzpO7jGk79xIu5/+zlxd/zyg69WP63mH4nQBP7zzYAG4EMFgAGCwCDBYDBYDAYzfMDHHt72Z97+ef0d8slvyc8lvLZN+S8e1qG5bk23v2IxMPf1Jyb99iLx9PzDPdpBwgHp1z6qRdXD0m/7Dl5c9479prYf7YB2AhksAAwWAAYLAAMBoPBaJYfYK7mXfUvyBn4Kfk+RTWP/WXNeXtvzPf3yRn7d+Fy5S3nnSO5689r4uKUu77w9rTPezF3W/9bL/d+znvHXh2Xbnr/2QZgI5DBAsBgAWCwADAYDAajWX6AeRLbfl6TG3/f46D0jLv7hE9SjnqPxMSfeWfi75tr7B77O2SvuiJ1759SluXvT2e8Q8/W9fSUvfa0H03uP9sAbAQyWAAYLAAMFgAGg8FgNMsPQOPbL0gu+hyJZdPceMsv75D98288jhp4OfbPZuzDv1cT6647J4+CnqEPTMfE7Zn792e8/4/eQ7l1U/vPNgAbgQwWAAYLAIMFgMFgMBjN9ANQf4DNRX9qzsSn587TveePavLZQ8KjHxpO+v2MfHcbU39Yc/884bL++/vou/UsN35E8vRnvffvrfnuqXc+QJP7zzYAG4EMFgAGCwCDBYDBYDAYzfIDhF5M+njGO/AoB73v5dQfe7FwhWqcuu7d9ve9vezweLJ/Jj688uGV7b9b7wGJ1ytU3w0wT/jydw3vP9sAbAQyWAAYLAAMFgAGg8FgNMsPMF/DFe25+HXn2lNO/EvN/vSAvNvu6Zf49Z/kHXsK1f3pj8mf/RqOO0fi17QM+m69u6Revw4aU98nnN5/D2CT+882ABuBDBYABgsAgwWAwWAwGM3yA9iY+EvCh/3c+G9RjTtTruzz4NDLofc5qOWnD8hZeX83OesPPa5N75/3zu+/QM7YA6oxd8uL35L2+7F+G5f/oeH9ZxuAjUAGCwCDBYDBAsBgMBiMZvkBaGz5ey8f/iV5Px09D+9nw0lfkn/ve/ntc+S9efe8OLqC28P+xDsvP6w51y6oybu3mK/JnZ/33tt3z+PIdA//44b3n20ANgIZLAAMFgAGCwCDwWAwmuUH8PeX07ixf+68ve4t2eP+qGZ/vS2H5tfvexX78fjU47mhudeey3+ftIGeaQDC048Jx/7OO/+f5sS/8c7sb3L/2QZgI5DBAsBgAWCwADAYDAajWX6AeZKbrmoumPPOxT/28uK/q4l1W25613y+QPLn6f75fUzH4cu1ycu7rzvDz7ZvH9Xz9uYIP39EOLbv87C59U3uP9sAbAQyWAAYLAAMFgAGg8FgNMsPQHPj7bvujsk75uj+9pc1e9R9nmpz52ks3M+N9/nwI3JP6nHhlyQeTtuS1nDfhzUc+SmJx8/XtKPp/WcbgI1ABgsAgwWAwQLAYDAYjGb5Aea98+oUqjny9kz8CyT2TfPm7xLOmqKaGz9Hzqmb987he0HevXffe5ceCFd+a77zz8Xz4+j+2fl++22M/DnJk39Zc15f0/rPNgAbgQwWAAYLAIMFgMFgMBjN8gNcIDzXf7+dz0EfGK5p95q/Je+1u+PxUPruPHqvhT0nz49xBzNy5FOPH6ua32hM/rlp4y81+/ODGp7e1P6zDcBGIIMFgMECwGABYDAYDEaz/AD+u+hDbz+5fX/eY+8sPHpm/g/eu/Us6Jn5dz0eSnly3Tl6ATmnz56n9w+St3/s5fY/IvnuIcmz98/8V4QHz5MYfFP7zzYAG4EMFgAGCwCDBYDBYDAYzfIDXPgSv/7T5Lw/J3nvinDhl2R/+kMvt93msz8ke+OVx4ln7aNPCYdNPQ6sUN3/Tjn5vse1KY+ndRyTmD59D6CfD9Dk/rMNwEYggwWAwQLAYAFgMBgMBoPBYDQEQfmpmyXvXYr449S94vInr85V4AfUO6OOuhKrl4rYfKBX6ttEPPBKw+Bc3QC8C/WgTA3N9NfdwTnHVNdT7Z2I8QEPjgjAwnUcvG9Bqy3/XrEhARSHyXvce+7HP6OOup4sXAfw4469c6v8wV3ZkzhIILaQX6s2D+dpoNiauu7KH66VfxP0cZBUv+7n12oLrKlWbMia9tXdf17M25LXgZU4Oe0JifXF8svJNh3dln+vfjYILlVLXG1VbwSAFnCp0u2yN39aPHXkZ9QBrAPSv/Y6AHxmr+y4X5bLTkjgErABhGs71fGdMTBnU+zu4idplHtNmWqdqL15g7SNfCuB0LXGjEH4zeF7KwHrB+jIIq2rEVdatiUd9/yxtFYZ3SLFSuy1Uz8d7/lj6arf+yINYtqc8IapeBGITmn5hkShCuXVASzIAhe9azvA5MiNaFSMDZwf5DImKlgTspiQu0ULxeQI1c4BotuNvRqy8Xg8rj6FIdqLYRujqQGXQFcGXaeEg5phl4WyI0G/xaTSL4licqQQLH+oI0hEOBwijKfnmXsGladBBmkDxeFuRQIWJCYKqjhCQAWlBQBLsbcEHQ69KaFbIaLTG74gMflKFf1qHQDWcZhOd+Jg+/am7Z/AycAgRXlzvn0TFzs43E4DIjjF4fbtXnVqiNWtdnul69UxGAy8pTxLASD35mZcKAHRlkE7ni0A3V6Ew5sIb3Sn+rEDJOT/k6+2b/fHmJaVdxSADvIkq1MBHUx6qRm2/M846Gm4QRIbsjhMMFTk5nVMdmSugpMjfEqLKg42lVdHgCSrTFg72h3kvcqo976pTLt1s5rcrtQBLMg8iaY6+WMCZH82MtxB6maprTvKkKVhlCdIXN8ibWHspnRqdFoA0D51yIX+dbypJy5teOFfGwOegum1JSZJliL0a5kkHeRkmdBjMNh0c1f0+gbfxOcXABEVI2CoplWAzN2iPXJtd4O0IXGYANlNJ4ULMt8OMRpC3k7J9JTFYZLdVETcV7vdtRxQQXe1SzRnGAMiqujO7lZLBu2KkrENq9QBrGMkkFU7sYYddGOcYMF0VnQN4nLklAD2gFdAXLjBMWvrkIjtlQjFeKz8SSdWr5LBCwMAyAdZGgCIKipOBcjGqqALhqcCpTaydsdAuFaZjdsiwsiSGKHHQMRwc1dslWUFK/G5BWADPyVAdguXpgQgO/3+K9JYatlmOSTrGCHWM3vopqeQRQJkyq34V1rttgSggnbLiHqBWHcmRJ4462i1rf91XVp38jGkKmBB5gmQ+lIM0V4GrN4K2iXc4AcxCkBByFIAYqu/MxVQtXs4GPTH1QVzdau1tOLsmyKIgSirsfJ0dQNVlAuGbyYixuuxntnjo4p2jHI9LhvGKNNj0FkBdm0DO7Sg5fMKwKrMdwDgJA1u+DZa6jpSp+oiTOwgWT0kZJ4gyoE0QOYsvACvAGDPiXsEACNg6FZ+YNmoAIycqhYtFOODzbEzNIR0a2tGrch1jKYCXAKZXmYTxJgR/1qVwUp/C1jpb8nwqlsWIHrfxIAT2w4m2wmAQWXB1GzBt3A/6vejAAAUnVFJMNU6z2jN/2KkY3C7KsoZYozQkXqwojwRV2NEcA0UUWFX6d5mjUKvFwDRstOJ2oHdbtlC0/6LlwFoxYkaQpgd6Wcb4BUEMiAJYvK8A11MUX4hkI9fjxMgG7+emI6eINQqIJ8kIkLibLFBkg2G5aAbaRqOPJlakHmCGD4pUjhRZPkdE+h7tYFacpzYSf+GDC6RKkRklx5qGCy0tDVekqMCy7iiP96ozEoBFIhtyzVSdU7HBxRknljzWOAVwiUJhQQY6ukUwBHC7NYUHZ7hB+iUpmqWRstOpvsHibbyTQOXlgDRrtgxIQiv39syhEoBSPVllJLppYLYfyNT7cCtXWm0jOFWGCfbKM0da4shG25ITYJ1HcYHRurQK0PuO7sUoD52wjeo+GWqDlGip0MkWJBAsLZTim2HLD1by67a/BqAK5FdjDIlu+Y5hatRhQmkUy5IqE/OabIrKBl/hCLQzVOIITHJAWTqY2NTu6tPziMAIYCIrqdGrBda0B6alS2jbbN0tiFrFZTUxl5iL5N09Zx2QiawKtbei6FVAaRZHfyU6Ouym0YFlHVUV2htAUTZezhENbnJe71er2cHrgAu42ATF5GpchkmS0/oXA/XAGBXlfaoQhuTXq/XO0JLaysyerL6BBIE52ymRILlCEeGUCZIkGKwbUxLAHEOLJSKSYlzCYAol3GnxnEZr8cwFoF5DrvjI+PwGJ3eykL3Ss8kIgBx1SIqEMOqWK1utZgZK0BYvSSifMdelxm9KwvPriYKQOB/qqtUOeJBuRhrO1qcvkbGAGSeaEteGLU7ciXsWfp2GT/pD7dKXbSbQq8VtxUK51nsbiABLnYrjgFX0NnIESL/aznO/9ZcQsSEl11etlGD8ywtoa/Gy1H7y2ATQQcoSn/sYM84PM7wO2bmWWdKEK9FYS0ERdZJo2KJ9epUQDGyTRy566zXqDLJk4oCAJbajjGKXgwnACWhWnZ/z0ahWRCx2kJaQmF9Y9I+4hMn7kPbxB0cOl9GW+bI0rBNfRoFcB5drbVklgIjrTtlVq5mnRUznajF0I7Po1nCejVuzeuoOPjqHd3M2mbMq/PcrdSXSwHI0jC2KlZEzgwxKiCzFcdISlVsLGZRFW5bh7YAMkqtxYaUmVU7xDoM/Efd7/f7/Sjs9/v9vi09oKtvlRiKyAg4ACFPrPdnhxCSVGvjgjBFaVkP8WlEM5fU6ZEVwO7RQRLn3hhEdpAl0IveyS04XyqnqnGUfB0nGG5hKsrQ9S2YmoZ2YVzdQdcNYqY+iRPjDbBWlITME6T/5dYZaBPQGaOGJ5fXpVGc6DoGZYuCKjfcjIGli6W3XEFJYPhHICrqbL0aq8YNrfpYe4akx9k7GJXGW2CWr06AvDqXL/+BFN0C8Pp1AmSbnQhYsW1/ZXlgF6dHnjvIANyGKFshjJZR0jhNZC5MuChOxsmVdwgGrbbbbep3zLEMZGqKUIl2u92+dLo9tdRuy6Dd1n+3yiFRwaVYbJDVO4O0KjYEsa2cL8CyHaKK98o64rJFpo7QSFE2GAyU854n2MEasgQLOHGezBgQzsuVVTSKmeZJAKgwFlHhHGJZyQYTU0ppeouoqCjQqflbTA40wc92N8cKsWm7MgK32i77NMvnYgTNWJUKW+aJTSZ2EmRZChQJxCUMkLzDEhB4Ki/TXoR81tr4HhgiWNmSGJ19nbYCxLsGOOKchEky061JAuT4LAbEdechzLFciQlA5Y4FpGRl2cPKFl5ZfVuqXc0Gi9KMc0pBz8Re36UcYKV/w1csZKgnibZiq66IWgWQJ9Be8h0rU6aYwbYjgLtp/hUQFO+4BER5ipAGUZRc6S7KKQHIxr4FNi0dE4WlT44ALH1yhKClXJEACH8TSK2KLWCD3CLLjC9gIyCRR6uKcRmJqSMpW2TrCLp2ebLP9jK2tXtj5epxi0TmMiWvBovFWeaNxImS2opX9BmKKE+mJyiRP08PhHGCDEEbN0YJgO7iojZds7HR+gEQkD7NUAAjXImuBot2Wko6FeOKgOJEC+jZiQylEZh5xv2uQnuxxow8DwsYDBQGg8FAFfRak8Bxg4h0qWKL0q/auWFVgFksNN22qtiuwpkLvpZ17AXtdnul8jBkjtUbwBBYaoEqn9dYWsTrs0jAReCmKg6nbGXjDioc77XfaRqQecGIIgGwCSBciQHRXgR0YN/EkPcQ4zK2bZ+CWQpARFhaLOkRMudDdHYBhq8oM3pXFuBws6qzzo2s6uwvVdOqxORgk4SuRZQnVsVmpV9VGhY4LJ/XHmLY67SP2V9qTR1FORWsv07ITLTCGNmfAeBHMii3UyDfPqMnKgCy/lcJWV1kxUpAjeWgp09v0/3noPeVDpaMFfTSg2JysO3bo3m9DqIKoAOUSXAZJHa3PZGEArKdd3lcswUg643HlNW8CxG05lFGQt0tTLaTjIauMQJOFFDsOH4PVZqAeUL8BfY6q9uF77HRIzw+8rSx0oN4snk0OagMzO54fGYmnQsBRZ6ZMqIzVc96/R2xcaecD9mgP07DGFEx/mo78Y0qJ9LUdivtVKMADsZjS49LP5/odnsRmfLCxmuKDxIAYDB4L2tPBaZqgdSNyIKZcFlqu6otf61i3Zy2JqBzumvtoK9bMI+26mC2dWSDwV+RVBz2KhvjIoDs9nbi9+7MnpQhoAXPdC15cFLz3ZQAkB8Ge4DA4WBKa14kgXfi0xGeAsgT12w7BmKr3aapYmKj3W63L8UfqgFq3NYAsNrv9/v9r9GPvbZW5k15Yxldv+wijhdpP7WKdeaLZYERpQWXYn2dsGkAiqomEsFHnPsm2iB97/2PZZTpsnmIU0vP7BkL532KTx9RragETWKQfuzIKgAqh0bL6nXBLmcS6Ghba/k/IQA1KMnKJWeiW9nQrdXzRuqyAxsJIa6+oFTtq3+KAaD7p26H2BthnKUg6QxZGizHxq1nSjFzUxge/grU7CAKABLYwxrE1fcRAGuZOAurGl4x/K8yY203Nqx4RGVHTIA9nKE1p+UO6CCpKoAaWZLFmC5nIsJkPB4jjKl35T0FYNqv4QYg0KuMS/Jcbbn2Z0poz6v1/JI0rb1y9oatRWMVt8s1TESAxBA5CbcPES53Y9HdKL0IZoy0M995lyGQVRWAoUrh0nupgD29+IelRNUuPYUzEULblI+kSVZdKPOcF9rtNT2iNY8lCD3jE5bFmHKnFEApJ/KkzEfN1MW4g3x7MBikWBZr/xcawOaFblqFXSbpWJ6dqTCGCoEoh4gM1w6dhrOSq7nSstVhxp3ewRgKHYyGWL5SWncI2ytbbenSj0i2S1mHUZlEAWRKaLIUv98acKIWAGCtfGRJdenJTC0L9qu1ogxgjK33aWx0wTrwKaBEXNRJGs1iKaPKC3ZFiacVQKmfqFZS4YoRkyHCLZl/qACIM4lgmQ9OtnTcwjL2EAtk6NhAKRH7Uq3sjidjFQAoxuPJNTMRonywmegobFgmU2aGVI1L2nPLrRCkDoSeBaDCGNhNpvPuzm3QrgELMp/hA02nHlhRUtxBihUZbiEf6JQ1IQtjudSa1rSFQ3ymx3Tdcp5oWgGUqaoqpF/BTJIsBc72ugKhZ8j5j9wTANmhXhwAGKa4FOvdAaNy3oRXCyx3kK5GNlBKxb4U2cH2QAVAdDIYbJcDPEIGKB00K2vPNseqmBwMyNy0mXuuDgAxEmoBWFthFWfmiAR0ESUD+mklAfXkiNr99j97Ni113VkjIwz1AjQqKe5Pt6YWkXrBskm+HZf5OK0AgEyPAc0myDaVzdHbPSrG5/AGzQMFVvrAR33o/Cgz6Fci48cmW88yfKa/IVM6G24Fy3Z3gJ2e15fW1CdRsdByk3MGo9y7Hv+NSFmW6mp3fddK5jOnW9eXrm5ry+Mn6o2pUoACn8UJRIua2LUO0uRr3a0+Kq7uLI3W/pskoOI2vel2KY3yxjUAV8rEgABAtrlVuz1S1hpbFREdboU3rokNEjiR0woAuLm1dHW7OrJZv76ppwlApqTvtaw208lsSiZHXgrdVnjjjaSB4xMllwAELZoMQzTAx/RpLG9QNTMkee2narATJZe+OQ56slpHsFG5K0ujlavBojd5lrukb2mlN1Sz6/Z8un62Jr11Pfzm9fGiJLKYANmm3rlrB/jTdQDJ1/LfdWMiqa61Y+pStS5u1HgfszRa+ub1h53yEwK4SeouDqd1vxOxoRua187S2kQoq/s4bYllacZBPf05U6GsuFOce7vIT9VgNxUCGUhSB4C9QFbvGqLiPdfdCd2+gBYNcpnfJ5X2+CXWSuMRgqWWxGSnbDuNr6hU2/aySFBM7Voww628RSCULuM6S8PaMOpuimBJFskHCECA/wC6bX/X7/m3h4ut6R3D5/Q419QxvalaTOvhK9Sxe9bW6vpt2lNYbQFndGThOn7cgdhCr+bHK1HvtDGdOUqrLbLt/f9NAD7ogIipExneodrpOmpK6055aWlO5uA9+nbOtkw3ZDCzvOl2V7+ZOUoixgAMBoPBYLw7/hdvjxLdpBWLygAAAABJRU5ErkJggg=="
local j=av.."/sheet1.png"
local k,l,m
k,l,m,ar=1024,6,40,40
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
if typeof(isfolder)=="function"and typeof(makefolder)=="function"and not isfolder(av)then
makefolder(av)end
writefile(r,q(s))end
local u=getcustomasset(r)
if typeof(u)=="string"and u~=""then
t=u end end)end
return t end
local r=av.."/cell1.png"
local s="iVBORw0KGgoAAAANSUhEUgAAACAAAAAgBAMAAACBVGfHAAAAMFBMVEX///////////////////////////////////////////////////////////////9Or7hAAAAAEHRSTlMAESIzRFVmd4iZqrvM3e7/dpUBFQAAAGlJREFUeNrdkbENgDAQA50oJUNkFAZCsBKjUDEKLR0FBUeDlE8eiR6XZ+nltwOqFdUKWPNjDoBgK+4I4uoLSDvisAcmxGJBR9RswSmRqxSoCYYL9i9Qv6+o3oIkV+FLyW4GN1QzZfhc/wZ2pjY3TCUjrwAAAABJRU5ErkJggg=="
local t
function b.Cells(u,v,w,x,y)
if t==nil then
t=bB(r,s)end
if not t then
return end
local z=d(a("ImageLabel",{Name="Cells",BackgroundTransparency=1,Image=t,ScaleType=Enum.ScaleType.Tile,TileSize=UDim2.fromScale(1/v,1/w),Size=UDim2.fromScale(1,1),ZIndex=x},u),{ImageColor3=function()
return c.PaneMid:Lerp(c.Deep,.72)end})
if y then
ab(z,y)end end
function aH()
if p==nil then
p=bB(j,i)end
return p end
function a6(u,v)
if not aH()then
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
return Vector2.new((w-1)*ar,l*m)end
function b.Initial(u)
return(u:match"^%s*([%z\1-\127\194-\244][\128-\191]*)"or"?"):upper()end
local function u(v)
local w=b.Painted[v]or b.Painted.Accent
local x=w and w.Stops[#w.Stops].color or c.Accent
if.2126*x.R+.7152*x.G+.0722*x.B>.85 then
return c.Ink:Lerp(c.AccentDeep,.25)end
return Color3.new(1,1,1):Lerp(x,c.Calm)end
function cs()
return u"Toggles"end
function ct()
return u"Sliders"end
al={live={},connection=nil}
local v=12
local w=.42
function al.Stop()
if al.connection then
al.connection:Disconnect()end
al.connection=nil
table.clear(al.live)end
function al.Release()
for x in pairs(al.live)do
x.hovered,x.held=false,false end end
function b.Grain(x,y,z,A,B,C,D)
local E=aH()
if not E then
return nil end
local F=d(a("ImageLabel",{Name="Pixels",BackgroundTransparency=1,Image=E,ImageRectOffset=Vector2.new(B,0),ImageRectSize=Vector2.new(z*m/A,m),Size=UDim2.fromOffset(z,A),ZIndex=y},x),D)
a("UIGradient",{Transparency=C},F)
return F end
b.ENDS=ax(0,0,.28,1,.72,1,1,0)
function b.Faint(x)
return x+(1-x)*.4*(c.Calm or 0)end
function b.Lit(x,y)
return function()
if x.Disabled then
return ColorSequence.new(c.Glyph:Lerp(c.Deep,.35))end
if x.Risky then
return ColorSequence.new(c.Danger:Lerp(Color3.new(),.28),c.Danger)end
return y()end end
function b.RiskyText()
return c.Danger:Lerp(c.TextPrimary,.3)end
local x=ax(0,.75,.5,.3,1,0)
function bY(y,z,A,B)
local C=aH()
local D=d(a(C and"ImageLabel"or"Frame",{Name="Pixels",AnchorPoint=Vector2.new(0,.5),Position=UDim2.new(0,3,.5,0),Size=UDim2.new(1,-6,0,m/2),BackgroundTransparency=C and 1 or 0,BorderSizePixel=0,ZIndex=z},y),{[C and"ImageColor3"or"BackgroundColor3"]=A})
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
local H=ao()
function G:Draw()
if not C then
H(E,"Offset",Vector2.new(self.phase%l/l*.25,0))
return end
local I=math.floor(self.phase)
local J=(1-B+.2*self.glow)*self.shown
local function K(L,M,N)
H(L,"ImageRectOffset",Vector2.new(self.from,M%l*m))
H(L,"ImageTransparency",1-math.floor(math.min(1,J)*N*40+.5)/40)end
local L=0
if self.soft and self.stop and self.pace<v*.7 then
L=math.clamp((self.phase-I-.5)*(1+self.pace/3)+.5,0,1)
if not F then
F=D:Clone()
F.Parent=y end
K(F,I+1,math.sin(L*math.pi/2))elseif F then
F:Destroy()
F=nil end
K(D,I,math.cos(L*math.pi/2))end
function G:Fit(I,J)
I=math.max(0,math.floor(I-5.5))
J=J or m/2
if I==self.width and J==self.height then
return end
if J~=self.height then
D.Size=UDim2.new(1,-6,0,J)end
self.width,self.height=I,J
if C then
D.ImageRectSize=Vector2.new(math.min(I*m/J,k),m)end
if F then
F.Size,F.ImageRectSize=D.Size,D.ImageRectSize end end
function G:Step(I,J)
if self.held or self.hovered or J<self.restAt then
self.stop=nil
self.pace+=((self.drive or v)-self.pace)*(1-math.exp(-I/.16))
self.phase+=self.pace*I else
if not self.stop then
self.stop=math.ceil(self.phase+self.pace*w)
self.brake=(self.stop-self.phase)/math.max(self.pace,1.5)end
local K=(self.stop-self.phase)*math.exp(-I/self.brake)
self.phase,self.pace=self.stop-K,K/self.brake
if K<.03 then
self.phase,self.pace=self.stop,0 end end
self.glow+=(self.pace/v-self.glow)*(1-math.exp(-I/.14))
local K=self.showing and 1 or 0
self.shown+=(K-self.shown)*(1-math.exp(-I/.09))
if math.abs(K-self.shown)<.02 then
self.shown=K end
if not self.showing and self.shown==0 or self.pace==0 and self.stop and self.glow<.02 and self.shown==K then
self.glow,self.pace,self.soft=0,0,false
self.phase=(self.stop or math.ceil(self.phase))%l
self.stop=nil
D.Visible=self.showing
return false end
return true end
local function I()
if al.live[G]then
return end
al.live[G]=true
if al.connection then
return end
al.connection=aP.Heartbeat:Connect(function(J)
J=math.min(J,.1)
local K=os.clock()
for L in pairs(al.live)do
if not L:Step(J,K)then
al.live[L]=nil end
L:Draw()end
if next(al.live)==nil then
al.Stop()end end)end
function G:Wake(J)
if f.Unloaded or b.Current.still or not self.showing then
return end
self.restAt=math.max(self.restAt,os.clock()+J)
I()end
function G:Hold(J)
self.held=J and not b.Current.still
self.soft=true
if J then
self:Wake(0)end end
function G:Hover(J)
if J and at:GetLastInputType()==Enum.UserInputType.Touch then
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
local aI,bC,aC,bZ,cu,cv
do
local i="iVBORw0KGgoAAAANSUhEUgAAAhwAAAAwAgMAAAAnYUuLAAAADFBMVEX////////////////1pQ5zAAAABHRSTlMAWqr/q1J2EgAABHBJREFUeNrtmLFv20YUxn9HMaJkDWYBB1DaoNKgpV3UApmtC9A/oEMSoJ08ZCjQRf+AIyZTt6p7Bi0BAmXJkG4xdDCQAt1YFOhSDQLaIiqQgYNS0Qql63BHi6I9KJabGKgfIPL4ESS/e+97794JLu3SNrKrt9LRlS9PYu/Milp3zUgMFjKP4f7Hn69N7GCg9cKMKlqP8tiWPjqnDzr9fr/f7wc5uDM3Z08/+lqHBvr723kOE4NjzxS7xe5GE9daa60nOVhrezuGprmppVjkME+/SZ9sTmrxBt6gbgalHH70mfHQ3nfwa9lASn8erGLV2ZXrW+YJH38jrdwzp4P0uiIBCtG2AjAeGEigEMG2WsU6IWJgxNuaNJNNeBys0IFmAFAJvRFAIQZoKsALzS+LLYBmeC5xyVtXAexEyQ5AaQwwrANEkKxizgIY+gAMH74cb8SjEjz72BkdA7sKoB4sXAB3BBD7aaXwDVZQxD6IGIh3AHjdntU34uHe/OKDm34KlKcm2oedFwB15UgR6FKWR13h+ugSlF4Bi5w8ixKETWFHrq+Potwri26qDxvtuRd2AFpGKQmwHYATAS1wAkigosAGa2nbIXiRFf1ofX/MVG+q28fyaAM4b+BpALRIGtUIlX2mBYsAVFrU1eorkwZULY9G9Yw6tfIQMYyMT2flvTbChiS7nIiUglitp9My7PXsrIpvwWNHSCM1eSyP0giSOqDRD+4pFOAr0C6gQcgTbvjk7rVvAFgcStEJ7KzuB+vz+LTYfQzgPIPGEJO2Ng8k9KZmyr4CbekWuwbLyHBZT9vd4iwVfW/vDHEpp/KgHpzMAwlw5ZR3tHLXw0bVVpLGcFxdn8dPs/Yt61ArD1oK9AsjgL2y8cMuwP2lLjUk/vJNEZFNnGn5WB7tWfEMdb0ZVuziOccJ6AD7iHlHsg8iAWhJ2Df1fd+mpTDlfKtb7KUti21OnDl0grfnUZnY6uHE6UqzizephTwHbwJQC2HX8HgOhQn2sGJNu9BUJlBbr4K4QB+4Yxxq5WGmOJIgcIdjHwnuK4BXfpqnSNAlbFFdFYiVhzuEsb8uD3E7FeHi0MqjFIFJ3Egetmc9JwH39W3A8SGSCnASWDhAI8q/dGoDNG3DrLduXITWWst7Zu22TZjCCylMoKZIWw/Tt0VQUxQUhcj0HwwCzsOy/UcltJko8UJEki4QlRF4hkeYxajFeLZ5rnS90dlZrNaIf+wy03rArI0WEFcBGiM4ugPAkyzG2OtfTUyJuHH3++om/sj3hZmL/ZUecLmwLDEx0PoHk6WteLO+sGX8nZzC4wCT/848t6dYYlv6yJaITfvT0/YNHbOnSVb3Ddy9dmIvgWtqyqb9qcsfTwD4LYs+NSnwGhh7j3589IuBv/rwAeSwBMZ1gN8fvnx83pvKZW5k95DH9TqLASLa/IvidPh2mhvw0Z/8dd3W65/tbiuDAUj1bv93EPI9/u9waf9r62g9uQAHtNbJBTg4FyQslzwuKI8AYt7/4aLYv/Gcw74ZhNS5AAAAAElFTkSuQmCC"
local j=av.."/symbols2.png"
local k={"keyboard","check","triangle-alert","circle-x","bell","info","search","grip","chevron-down","chevron-up"}
aI,bC=27,10
local l
local function m()
if l==nil then
l=bB(j,i)end
return l end
function aC(n,o,p,q,r)
local s,t
local u=table.find(k,o)
if u then
s,t=m(),Vector2.new((u-1)*ar,0)else
t=a6(o,p or"")
s=t and aH()end
if not s then
return nil end
return a("ImageLabel",{Name="Icon",BackgroundTransparency=1,Image=s,ImageRectOffset=t,ImageRectSize=Vector2.new(ar,ar),ScaleType=Enum.ScaleType.Fit,AnchorPoint=Vector2.new(.5,.5),Size=UDim2.fromOffset(q,q),ZIndex=r},n)end
function bZ(n,o,p)
local q=aC(n,"chevron-down",nil,15,o)
if not q then
local r,s=cq(n,o)
r.Position,r.Rotation=UDim2.new(1,-16,.5,0),90
for t,u in ipairs(s)do
d(u,{BackgroundColor3=p or"TextSecondary"})end
return function(t)
h(r,g.Move,{Rotation=t and-90 or 90})end,r,s,"BackgroundColor3"end
q.Position=UDim2.new(1,-16,.5,0)
d(q,{ImageColor3=p or"TextSecondary"})
q.ScaleType=Enum.ScaleType.Stretch
local r,s=false,0
return function(t)
if t==r then
return end
r=t
s+=1
local u=s
local function v()
q.ImageRectOffset=Vector2.new((table.find(k,r and"chevron-up"or"chevron-down")-1)*ar,0)end
if not f.Toggled then
return v()end
h(q,g.Press,{Size=UDim2.fromOffset(15,1)})
task.delay(g.Press.Time,function()
v()
if u~=s then
return end
h(q,g.Move,{Size=UDim2.fromOffset(15,15)})end)end,q,{q},"ImageColor3"end
function cu(n,o)
local p=aC(n,"check",nil,14,o)
if not p then
local q,r=c3(n,o)
return r end
p.Position,p.ImageTransparency=UDim2.fromScale(.5,.5),1
d(p,{ImageColor3=aq})
return function(q,r)
if r then
p.ImageTransparency=q and 0 or 1 else
h(p,g.Hover,{ImageTransparency=q and 0 or 1})end end end
b.BAR_CELLS=aI
function b.Bar(n,o,p,q)
local r=m()
local s=a(r and"ImageLabel"or"Frame",{Name="Bar",BackgroundTransparency=1,BorderSizePixel=0,ZIndex=o},n)
if r then
s.Image,s.ImageRectOffset=r,Vector2.new(0,ar)end
d(s,{[r and"ImageColor3"or"BackgroundColor3"]=p})
return function(t,u,v,w,x)
q(s,"Visible",u>0)
q(s,"Position",UDim2.fromOffset(0,t))
q(s,"Size",UDim2.fromOffset(u*w/v,4))
if r then
q(s,"ImageRectSize",Vector2.new(u*bC*2,8))end
q(s,r and"ImageTransparency"or"BackgroundTransparency",x)end end
function cv(n,o,p)
local q,r=aI*bC,ao()
local s=a("Frame",{Name="Fuse",BackgroundTransparency=1,Size=UDim2.fromOffset(q,4),ZIndex=p},n)
local t,u=b.Bar(s,p,"TextMuted",r),b.Bar(s,p,function()
return o end,r)
t(0,aI,aI,q,.78)
return s,function(v)
u(0,v,aI,q,0)end end end
local bm,az,b_,b0,an,bn,aY,b1,b2,b3,b4,cw
do
bm={}
az={}
az.__index=az
local i={Frame=true,Card=true,Container=true,Instance=true,Holder=true,Page=true,Scroller=true,Button=true,Label=true}
function b_(j)
local k=setmetatable({W=j,Built=false,Queue={},Tracks={},Scope=cL(true)},az)
k.Meta={__index=function(l,m)
if not i[m]or k.Built then
return nil end
k:Build()
return rawget(l,m)end}
return k end
function az:Mount(j)
if self.Built then
local k=aK
aK=self.Scope
local l,m=pcall(j)
aK=k
if not l then
error(m,0)end
return end
table.insert(self.Queue,j)
if not self.Scope.hidden then
self:Schedule()end end
function az:Schedule()
if self.Built or self.Scheduled then
return end
self.Scheduled=true
task.defer(function()
self.Scheduled=false
if not self.Scope.hidden and not f.Unloaded then
self:Build()end end)end
function az:Build()
if self.Built or f.Unloaded then
return end
self.Built=true
local j,k=self.Queue,aK
self.Queue,self.Building=nil,true
aK=self.Scope
for l,m in ipairs(j)do
local n,o=xpcall(m,debug.traceback)
if not n then
warn("[FishyUI] could not build a control: "..tostring(o))end end
self.Attach()
aK,self.Building=k,false
local l=self.Tracks
self.Tracks=nil
for m,n in ipairs{true,false}do
local o={}
for p,q in ipairs(l)do
if q.Early==n then
q:Measure()
table.insert(o,q.Read(q.Width))end end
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
if f.Unloaded then
return end
for p,q in ipairs{true,false}do
local r={}
for s in pairs(o)do
if s.Early==q then
local t,u=s.Width,s.Scale
s:Measure()
local v=math.abs(s.Width-t)
if v<1 and s.Scale~=u and not n then
s.Width=t
if next(l)==nil then
task.delay(.12,function()
for w in pairs(l)do
k[w]=true end
l={}
m()end)end
l[s]=true elseif v>.01 then
table.insert(r,s.Read(s.Width))else
s.Width=t end end end
for s,t in ipairs(r)do
t()end end end
function az:Track(n,o,p)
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
table.insert(self.Tracks,q)else
q:Measure()
o(q.Width)()end end
function az:CatchUp()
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
function az:Shown(n)
if self.Scope.hidden then
self.Waiting=self.Waiting or{}
table.insert(self.Waiting,n)else
task.defer(n)end end
function az:Seen()
return self.Built and not self.Scope.hidden and self.W.Holder.Visible end
an={}
an.__index=function(n,o)
local p=an[o]
if p~=nil then
return p end
local q=rawget(n,"Host")
if not i[o]or not q or q.Built then
return nil end
q:Build()
return rawget(n,o)end
function bn(n,o)
return setmetatable({W=n,Host=o,Order=0},an)end
function an:Mount(n)
self.Host:Mount(n)end
function an:Control(n)
return setmetatable(n,self.Host.Meta)end
function an:NextOrder()
self.Order+=1
return self.Order end
function aY(n,o)
return a("UIListLayout",{Padding=UDim.new(0,o),SortOrder=Enum.SortOrder.LayoutOrder,HorizontalAlignment=Enum.HorizontalAlignment.Center},n)end
function b1(n,o,p)
o.MouseEnter:Connect(function()
local q=p()
if q and q~=""then
n:ShowTooltip(o,q)end end)
o.MouseLeave:Connect(function()
n:HideTooltip(o)end)end
function b0(n,o,p,q,r,s)
local t,u=0,ao()
local function v()
if t==0 then
return end
local w,x=ap(p.Text,13,Enum.Font.GothamMedium)*1.04+12,t
local y=s()
local z=w+y<=x
local A=math.floor(z and math.min(x-w,math.max(y,x*.52))or x)
u(o,"Size",UDim2.new(1,0,0,z and r or r+22))
u(p,"Size",z and UDim2.new(1,-A-8,1,0)or UDim2.new(1,0,0,18))
u(q,"AnchorPoint",Vector2.new(1,1))
u(q,"Position",UDim2.fromScale(1,1))
u(q,"Size",UDim2.new(0,A,0,r))
return A end
n.Host:Track(o,function(w)
t=w
return v end)
return v end
function b2(n,o,p)
local q=a("Frame",{Name="Row",BackgroundTransparency=1,Size=UDim2.new(1,0,0,o),LayoutOrder=p})
local r=d(ad(q,{Name="Label",FontFace=ag,TextSize=13,RichText=true,Size=UDim2.new(1,-10,1,0),ZIndex=2}),{TextColor3="TextSecondary"})
local s={Row=q,Label=r}
local t,u
function s.SetControl(v,w)
t=v
v.AnchorPoint,v.Position=Vector2.new(1,.5),UDim2.fromScale(1,.5)
v.Parent=q
r.Size=UDim2.new(1,-w-10,1,0)end
function s.Strip()
if u then
return u end
u=a("Frame",{Name="Accessories",BackgroundTransparency=1,AnchorPoint=Vector2.new(1,.5),Position=UDim2.new(1,0,.5,0),Size=UDim2.fromScale(0,1),AutomaticSize=Enum.AutomaticSize.X,ZIndex=3})
a("UIListLayout",{FillDirection=Enum.FillDirection.Horizontal,HorizontalAlignment=Enum.HorizontalAlignment.Right,VerticalAlignment=Enum.VerticalAlignment.Center,SortOrder=Enum.SortOrder.LayoutOrder,Padding=UDim.new(0,6)},u)
if t then
t.AnchorPoint,t.Position=Vector2.zero,UDim2.new()
t.Parent=u end
u.Parent=q
n.Host:Track(u,function(v)
return function()
r.Size=UDim2.new(1,-v-10,1,0)end end)
return u end
return s end
function b3(n,o,p)
local function q()
return p().Strip()end
function n:AddKeyPicker(r,s)
bm.KeyPicker(o,q,n,r,s)
return n end
function n:AddColorPicker(r,s)
bm.ColorPicker(o,q,n,r,s)
return n end end
local function n(o,p,q)
local r=a("Frame",{Name="Header",BackgroundTransparency=1,Size=UDim2.new(1,0,0,20),LayoutOrder=1},o)
local s=cl(q)
local t=not s and a6(q,p)
local u=13
if s or t then
local v=d(a("ImageLabel",{AnchorPoint=Vector2.new(0,.5),Position=UDim2.new(0,0,.5,0),Size=UDim2.fromOffset(16,16),BackgroundTransparency=1,Image=s or aH(),ScaleType=Enum.ScaleType.Fit,ZIndex=3},r),{ImageColor3="Accent"})
if t then
v.ImageRectOffset,v.ImageRectSize=t,Vector2.new(ar,ar)end
u=24 else
local v=d(a("Frame",{AnchorPoint=Vector2.new(0,.5),Position=UDim2.fromScale(0,.5),Size=UDim2.fromOffset(4,13),BorderSizePixel=0,ZIndex=3},r),{BackgroundColor3="Accent"})
ab(v,2)end
local v=d(ad(r,{Text=p,TextSize=14,Position=UDim2.fromOffset(u,0),Size=UDim2.new(1,-u,1,0),ZIndex=3}),{TextColor3="TextPrimary"})
return r,v end
local function o(p,q,r)
local s=a("Frame",{Name=q,Size=UDim2.new(1,0,0,0),AutomaticSize=Enum.AutomaticSize.Y,LayoutOrder=r},p)
bz(s,e.CardRadius)
a("UIPadding",{PaddingTop=UDim.new(0,e.CardPadding),PaddingBottom=UDim.new(0,e.CardPadding+2),PaddingLeft=UDim.new(0,e.CardPadding),PaddingRight=UDim.new(0,e.CardPadding)},s)
aY(s,9)
return s,s end
function b4(p,q,r,s,t,u)
local v=bn(p,q)
v.Name=s
q:Mount(function()
local w,x=o(nil,"Groupbox_"..s,u)
n(x,s,t)
local y=a("Frame",{Name="Content",BackgroundTransparency=1,Size=UDim2.new(1,0,0,0),AutomaticSize=Enum.AutomaticSize.Y,LayoutOrder=3},x)
aY(y,e.ElementGap)
v.Card,v.Frame=w,y
w.Parent=r()end)
return v end
function cw(p,q,r,s)
local t=setmetatable({Tabs={},ActiveTab=nil,Name="Tabbox"},q.Meta)
local u,v,w,x
local y=0
local function z(A)
local B=y-6
local C=B/math.max(1,#t.Tabs)
return 3+(A-1)*C,C end
local function A(B)
for C,D in ipairs(t.Tabs)do
local E=rawget(D,"Button")
if E then
local F,G=z(C)
E.Position=UDim2.fromOffset(F,0)
E.Size=UDim2.new(0,G,1,0)end end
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
u=a("Frame",{Name="Segments",Size=UDim2.new(1,0,0,30),LayoutOrder=1},v)
aW(u,9)
w=a("Frame",{Name="Lens",BackgroundTransparency=1,Position=UDim2.new(0,0,0,3),Size=UDim2.new(0,0,1,-6),ZIndex=3},u)
x=a4(w,aX(w,7,3,false,true),{Axis="X",Width=0,MaxStretch=16,StretchPerSpeed=.04,Squash=2,PressX=0,PressY=0})
t.Card=C
C.Parent=r()
q:Track(u,function(D)
y=D
return B end)end)
function t:AddTab(C)
local D=bn(p,q)
D.Name=C
function D:Show()
if t.ActiveTab==D then
return end
t.ActiveTab=D
ae"Tab"
if not u then
return end
for E,F in ipairs(t.Tabs)do
if rawget(F,"Frame")then
F.Frame.Visible=F==D
h(F.Label,g.Hover,{TextColor3=F==D and c.TextPrimary or c.TextMuted})end end
A(false)end
table.insert(t.Tabs,D)
if not t.ActiveTab then
t.ActiveTab=D end
q:Mount(function()
local E=a("Frame",{Name="Tab_"..C,BackgroundTransparency=1,Size=UDim2.new(1,0,0,0),AutomaticSize=Enum.AutomaticSize.Y,LayoutOrder=3,Visible=t.ActiveTab==D},v)
aY(E,e.ElementGap)
D.Frame=E
D.Button=a("TextButton",{Name=C,Text="",AutoButtonColor=false,BackgroundTransparency=1,ZIndex=4},u)
D.Label=d(ad(D.Button,{Text=C,TextSize=12,TextXAlignment=Enum.TextXAlignment.Center,Size=UDim2.fromScale(1,1),ZIndex=5}),{TextColor3=function()
return t.ActiveTab==D and c.TextPrimary or c.TextMuted end})
D.Button.MouseButton1Click:Connect(function()
D:Show()end)
if not q.Building then
A(true)end end)
return D end
return t end
function an:AddDependencyBox()
local p,q=self,self:NextOrder()
local r=bn(self.W,self.Host)
r.Dependencies={}
local s=nil
local t
self:Mount(function()
t=a("Frame",{Name="DependencyBox",BackgroundTransparency=1,Size=UDim2.new(1,0,0,0),AutomaticSize=Enum.AutomaticSize.Y,LayoutOrder=q,Visible=s~=false},p.Frame)
aY(t,e.ElementGap)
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
s=u
if t then
t.Visible=u end end end
table.insert(f.DependencyBoxes,r)
return r end
function f:UpdateDependencyBoxes()
for p,q in ipairs(self.DependencyBoxes)do
q:Update()end end
function an:AddLabel(p,q)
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
w=d(ad(nil,{Name="Label",Text=t.Text,FontFace=ag,TextSize=13,RichText=true,TextWrapped=true,TextTruncate=Enum.TextTruncate.None,TextYAlignment=Enum.TextYAlignment.Top,Size=UDim2.new(1,0,0,0),AutomaticSize=Enum.AutomaticSize.Y,LineHeight=1.15,LayoutOrder=u}),{TextColor3="TextSecondary"})
t.Instance=w else
x=b2(self,22,u)
w=x.Label
w.Text=t.Text
t.Instance=x.Row end
if not v then
t.Instance.Visible=false end
t.Instance.Parent=self.Frame end)
if not s.DoesWrap then
b3(t,self,function()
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
f.Labels[r]=t end
return t end
function an:AddStats(p,q)
local r,s=nil,p
if typeof(p)~="table"then
r,s=p,q end
s=s or{}
local t,u=self.Host,self.W
local v=self:Control{Type="Stats",Text=s.Text,Values={}}
local w,x,y={},0,{}
local z,A,B,C=self:NextOrder(),true,false,0
local D=ao()
local E,F
local function G(H)
local I=y[H]
if I then
return I end
I={Name=d(ad(E,{Name="Name",FontFace=ag,TextSize=13}),{TextColor3="TextSecondary"}),Value=d(ad(E,{Name="Value",TextSize=13,TextXAlignment=Enum.TextXAlignment.Right,TextTruncate=Enum.TextTruncate.None}),{TextColor3="TextPrimary"})}
y[H]=I
return I end
local function H(I)
if I.Rest then
I.Rest(0,0,1,0,0)end
if I.Bar then
I.Bar(0,0,1,0,0)end end
local function I()
B=false
if not E or not E.Parent or f.Unloaded then
return end
local J,K=0,s.Max or 0
if v.Text then
F=F or d(ad(E,{Name="Title",FontFace=ag,TextSize=12,Size=UDim2.new(1,0,0,16)}),{TextColor3="TextMuted"})
J=24 end
if F then
D(F,"Text",v.Text or"")
D(F,"Visible",v.Text~=nil)end
for L,M in ipairs(w)do
K=math.max(K,M.Amount or 0)end
if s.Sort~=false and not s.Max then
table.sort(w,function(L,M)
local N,O=L.Amount or-math.huge,M.Amount or-math.huge
if N==O then
return L.Added<M.Added end
return N>O end)end
local L=math.clamp(math.floor(C/10),1,b.BAR_CELLS)
for M,N in ipairs(w)do
local O=G(M)
local P,Q=N.Shown:match"^([%d%.,%-]+)([^%d<>&]+)$"
local R=ap(N.Shown,13,Enum.Font.GothamBold)+6
D(O.Name,"Text",N.Name)
D(O.Name,"Position",UDim2.fromOffset(0,J))
D(O.Name,"Size",UDim2.new(1,-R-8,0,17))
D(O.Value,"RichText",P~=nil)
D(O.Value,"Text",if P then P..'<font transparency="0.35">'..Q.."</font>"else N.Shown)
D(O.Value,"Position",UDim2.new(1,-R,0,J))
D(O.Value,"Size",UDim2.fromOffset(R,17))
local S=N.Amount and s.Bars~=false
if S then
local T=K>0 and N.Amount>0 and math.clamp(math.floor(L*N.Amount/K+.5),1,L)or 0
if s.Max then
O.Rest=O.Rest or b.Bar(E,2,"TextMuted",D)
O.Rest(J+21,L,L,C,.78)end
O.Bar=O.Bar or b.Bar(E,3,aU,D)
O.Bar(J+21,T,L,C,s.Max and 0 or math.min(.6,(M-1)*.2))else
H(O)end
J+=S and 33 or 25 end
for M,N in ipairs(y)do
D(N.Name,"Visible",M<=#w)
D(N.Value,"Visible",M<=#w)
if M>#w then
H(N)end end
D(E,"Size",UDim2.new(1,0,0,math.max(0,J-8)))
D(E,"Visible",A and J>0)end
local function J()
if B or not E then
return end
B=true
t:Shown(I)end
self:Mount(function()
E=a("Frame",{Name="Stats",BackgroundTransparency=1,Size=UDim2.new(1,0,0,0),LayoutOrder=z},self.Frame)
v.Instance=E
t:Track(E,function(K)
C=K
return I end)
ac.Bind(E,J)end)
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
local O=typeof(L)=="number"and L==L and math.abs(L)<math.huge and L or nil
M=tostring(M or(O and math.floor(O*100+.5)/100 ..(s.Suffix or""))or L)
local P=w[N]
if not P then
x+=1
P={Name=K,Added=x}
table.insert(w,P)elseif P.Amount==O and P.Shown==M then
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
f.Labels[r]=v end
return v end
local function p(q,r)
local s=a("Frame",{Name="Divider",BackgroundTransparency=1,Size=UDim2.new(1,0,0,10),LayoutOrder=r},q)
for t=0,1 do
local u=d(a("Frame",{AnchorPoint=Vector2.new(t,.5),Position=UDim2.new(t,0,.5,0),Size=UDim2.new(.5,-9,0,1),BackgroundTransparency=.55,BorderSizePixel=0},s),{BackgroundColor3="Rim"})
a("UIGradient",{Rotation=t==0 and 0 or 180,Transparency=ax(0,1,1,.3)},u)end
local t=d(a("Frame",{AnchorPoint=Vector2.new(.5,.5),Position=UDim2.fromScale(.5,.5),Size=UDim2.fromOffset(4,4),BackgroundTransparency=.15,BorderSizePixel=0},s),{BackgroundColor3="Accent"})
ab(t,1)end
function an:AddDivider()
local q=self:NextOrder()
self:Mount(function()
p(self.Frame,q)end)end
local q=1.6
local r={}
b.Button=r
function r.Color(s)
if b.Painted.Buttons then
return Color3.new(1,1,1)end
return s.Risky and not s.Disabled and c.Danger or c.LensTint end
function r.Clear(s)
if s.Disabled then
return.95 end
return b.Painted.Buttons and.15 or s.Risky and.82 or.83 end
function r.Rim(s)
return s.Disabled and.9 or s.Risky and.55 or.76 end
function r.Light(s)
return s.Risky and c.Danger or c.Accent end
function r.Text(s)
return s.Risky and b.RiskyText()or c.TextPrimary end
function an:AddButton(s,t)
local u
if typeof(s)=="table"then
u=s elseif typeof(t)=="table"then
u=t else
u={Text=s,Func=t}end
local v,w=self.W,self.Host
local x=self:NextOrder()
local y
self:Mount(function()
y=a("Frame",{Name="Buttons",BackgroundTransparency=1,Size=UDim2.new(1,0,0,32),LayoutOrder=x},self.Frame)
a("UIListLayout",{FillDirection=Enum.FillDirection.Horizontal,SortOrder=Enum.SortOrder.LayoutOrder,Padding=UDim.new(0,8)},y)end)
local z,A={},{}
local function B()
local C=0
for D,E in ipairs(z)do
if not A[E]then
C+=1 end end
for D,E in ipairs(z)do
local F=not A[E]and rawget(E,"Holder")
if F then
F.Size=UDim2.new(1/C,-(8*(C-1))/C,1,0)end end
y.Visible=C>0 end
local function C(D)
local E=self:Control{Type="Button",Text=D.Text or"Button",Func=D.Func or D.Callback,Disabled=D.Disabled==true,Risky=D.Risky==true,DoubleClick=D.DoubleClick==true,Tooltip=D.Tooltip}
local F=#z+1
local G,H,I,J
local function K()
local L=d(a("TextButton",{Name="Button",Text="",AutoButtonColor=false,BorderSizePixel=0,LayoutOrder=F,ClipsDescendants=true,Visible=not A[E]}),{BackgroundColor3=function()
return r.Color(E)end,BackgroundTransparency=function()
return r.Clear(E)end})
ac.Corner(L,9,"ButtonCorner",9)
d(a("UIGradient",{Transparency=ax(0,0,1,.2)},L),aF("Buttons",90))
H=d(ac.Border(L),{Color=E.Risky and"Danger"or"Rim"})
G=d(ad(L,{Text=E.Text,TextSize=13,TextXAlignment=Enum.TextXAlignment.Center,Size=UDim2.new(1,-12,1,0),Position=UDim2.fromOffset(6,0),ZIndex=4}),{TextColor3=function()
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
M.AnchorPoint,M.Position,M.Size=Vector2.new(.5,.5),UDim2.fromScale(.5,.5),UDim2.new(1,-8,0,25)
M.ImageTransparency=1 end
if M then
h(M,O and g.Hover or g.Leave,{ImageTransparency=O and b.Faint(.1)or 1})end end
local O,P=false,false
local function Q(R)
if R==P or(R and b.Painted.Buttons)then
return end
P=R
h(L,g.Hover,{BackgroundColor3=R and r.Light(E)or r.Color(E),BackgroundTransparency=R and 0 or r.Clear(E)-(O and.1 or 0)})
h(G,g.Hover,{TextColor3=R and aq()or r.Text(E)})
if M then
M.ImageColor3=R and aq()or r.Light(E)end end
local R,S
local function T(U)
if not S then
if U==0 then
return end
local V=a("UIScale",{},L)
S=bu(ah.Quick,ah.Give,0,function(W)
V.Scale=1-W*.035 end,.004)end
S:Set(U)
if U==1 then
S.velocity+=20 end end
local function U()
I=nil
G.Text=E.Text
h(G,g.Hover,{TextColor3=r.Text(E)})
h(R,g.Exit,{Size=UDim2.new(0,0,0,2)})end
L.MouseEnter:Connect(function()
local V=E.Disabled and D.DisabledTooltip or E.Tooltip
if not E.Disabled then
O=true
h(L,g.Hover,{BackgroundTransparency=r.Clear(E)-.1})
h(H,g.Hover,{Transparency=.15,Color=r.Light(E)})
N(true)
ae"Hover"end
if V and V~=""then
v:ShowTooltip(L,V)end end)
L.MouseLeave:Connect(function()
O=false
Q(false)
h(L,g.Leave,{BackgroundTransparency=r.Clear(E)})
h(H,g.Leave,{Transparency=r.Rim(E),Color=E.Risky and c.Danger or c.Rim})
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
ae(E.Risky and"Close"or"Press")
if E.DoubleClick and not I then
local V={}
I=V
G.Text="Click again to confirm"
h(G,g.Hover,{TextColor3=c.Warning})
R=R or d(a("Frame",{Name="Fuse",AnchorPoint=Vector2.new(.5,1),Position=UDim2.new(.5,0,1,0),BorderSizePixel=0,ZIndex=4},L),{BackgroundColor3="Warning"})
R.Size=UDim2.new(1,0,0,2)
h(R,TweenInfo.new(q,Enum.EasingStyle.Linear),{Size=UDim2.new(0,0,0,2)})
task.delay(q,function()
if I==V then
U()end end)
return end
if I then
U()end
f:SafeCallback(E.Func)end)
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
A[E]=not L or nil
if G then
E.Holder.Visible=L
B()end end
function E:AddButton(L,M)
local N=typeof(L)=="table"and L or(typeof(M)=="table"and M or{Text=L,Func=M})
return C(N)end
table.insert(z,E)
w:Mount(K)
return E end
return C(u)end end
do
local i,j,k=44,24,18
local l=14
local m,n=8,5
local function o(p,q)
local r=d(a("Frame",{Name="Switch",Size=UDim2.fromOffset(i,j),BorderSizePixel=0,LayoutOrder=1000,ZIndex=3}),{BackgroundColor3="Field",BackgroundTransparency=bR})
ac.Corner(r,m,"SwitchCorner",m)
local s=d(a("UIStroke",{},r),{Color=be})
local t=bT(r,k,nil,6)
ac.Corner(t,n,"SwitchCorner",m)
local u,v,w
local x=b.Lit(q,ci)
local function y()
u=bS(r,4,x,"Toggles")
v=u:FindFirstChildOfClass"UIGradient"
ac.Corner(u,m,"SwitchCorner",m)
u.Size=UDim2.fromScale(1,1)
u.BackgroundTransparency=1
w=bY(u,5,cs,.1)
w.from=64
w.Label.Size=UDim2.fromOffset(20,20)
w:Fit(26)
w:Draw()end
local z,A,B=q.Value and 1 or 0,0,0
local C=ao()
local function D()
local E=math.min(6,math.abs(A)*1.2)+B*5
local F=l+(k-l)*z
local G=F-2*z+E
local H=F-math.min(3,E*.3)
local I=j/2
local J=I+(i-j)*z+(.5-math.clamp(z,0,1))*B*5
C(t,"Position",UDim2.fromOffset(J,j/2))
C(t,"Size",UDim2.fromOffset(G,H))end
local E=bu(520,ah.Give,z,function(E,F)
z,A=E,F
D()end,.002)
local F
local function G()
local H,I=q.Value,c.Knob
if not H then
I=c.Glyph:Lerp(c.Deep,.4)elseif not b.Current.paint.Knobs and c.Knob.G<=.5 then
I=Color3.new(1,1,1)end
return I,q.Disabled and(H and.3 or.5)or 0 end
d(t,{BackgroundColor3=function()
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
h(u,g.Hover,{BackgroundTransparency=H()})end
h(t,g.Hover,{BackgroundColor3=M})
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
F=bu(ah.Quick,ah.Give,0,function(L)
if L==B then
return end
B=L
D()end,.002)end
F:Set(K)end
function I.hold(K,L,M)
local N=(K.Position.X-r.AbsolutePosition.X)/L
local O,P,Q,R=K.Position,nil,i-j,nil
I.press(1)
aB(K,function(S)
local T=S-O
if N<-8 or N>i+8 then
return end
if not P then
if math.abs(T.X)<5 or math.abs(T.Y)>math.abs(T.X)then
return end
P,I.sliding=z-T.X/L/Q,true
R=K.UserInputType==Enum.UserInputType.Touch and r:FindFirstAncestorWhichIsA"ScrollingFrame"
if R then
R.ScrollingEnabled=false end end
E:Snap(math.clamp(P+T.X/L/Q,0,1))end,function(S,T)
I.press(0)
if not P then
return end
I.sliding=false
if R then
R.ScrollingEnabled=true end
local U=S.X/L/Q
E.velocity=math.clamp(U,-8,8)
if T then
M(q.Value)else
M(if math.abs(U)>12 then U>0 else z>.5)end end)end
function I.hover(K)
J=K
if u then
w:Hover(K and q.Value)end end
p.SetControl(r,i)
return I end
local function p(q,r)
local s=a("Frame",{Name="Checkbox",Size=UDim2.fromOffset(20,20),LayoutOrder=1000,ZIndex=3})
aW(s,7,true)
local t=b.Lit(r,ci)
local u=bS(s,4,t,"Toggles")
u.AnchorPoint,u.Position=Vector2.new(.5,.5),UDim2.fromScale(.5,.5)
ac.Corner(u,7,"ButtonCorner",9)
local v=u:FindFirstChildOfClass"UIGradient"
local function w()
return r.Value and(r.Disabled and.6 or 0)or 1 end
local function x()
return UDim2.fromScale(r.Value and 1 or.6,r.Value and 1 or.6)end
local y=cu(s,5)
local z={}
function z.render(A)
local B=r.Value
if A then
u.BackgroundTransparency,u.Size=w(),x()else
h(u,g.Hover,{BackgroundTransparency=w()})
h(u,B and g.Enter or g.Exit,{Size=x()})end
y(B,A)end
function z.dim()
v.Color=t()
z.render(true)end
q.SetControl(s,20)
return z end
function an:AddToggle(q,r)
r=r or{}
local s,t=self.W,self.Host
local u=self:Control{Type="Toggle",Value=r.Default==true,Text=r.Text or tostring(q),Risky=r.Risky==true,Disabled=r.Disabled==true,Tooltip=r.Tooltip,Callback=r.Callback,Changed=nil}
local v=r.Checkbox==true or f.ForceCheckbox
local w,x=self:NextOrder(),r.Visible~=false
local y,z
local function A()
if u.Risky then
return b.RiskyText()end
return u.Value and c.TextPrimary or c.TextSecondary end
local function B()
y.Label.TextTransparency=u.Disabled and.5 or 0
z.dim()end
self:Mount(function()
y=b2(self,30,w)
y.Label.Text=u.Text
d(y.Label,{TextColor3=A})
z=if v then p(y,u)else o(y,u)
local C=d(a("TextButton",{Name="Hitbox",Text="",AutoButtonColor=false,AnchorPoint=Vector2.new(.5,.5),Position=UDim2.fromScale(.5,.5),Size=UDim2.new(1,8,1,6),BackgroundTransparency=1,BorderSizePixel=0,ZIndex=1},y.Row),{BackgroundColor3="LensTint"})
ab(C,11)
C.MouseEnter:Connect(function()
if not u.Disabled then
h(C,g.Hover,{BackgroundTransparency=.94})
if z.hover then
z.hover(true)end
ae"Hover"end
local D=u.Disabled and r.DisabledTooltip or u.Tooltip
if D and D~=""then
s:ShowTooltip(C,D)end end)
C.MouseLeave:Connect(function()
h(C,g.Leave,{BackgroundTransparency=1})
if z.press then
z.press(0)
z.hover(false)end
s:HideTooltip(C)end)
local D=0
if z.hold then
C.InputBegan:Connect(function(E)
if u.Disabled or not aw(E)then
return end
z.hold(E,s.Scale.Scale,function(F)
D=os.clock()
if F==u.Value then
return z.render(false)end
u:SetValue(F)
ae(F and"ToggleOn"or"ToggleOff")end)end)end
C.MouseButton1Click:Connect(function()
if u.Disabled or z.sliding or os.clock()-D<.05 then
return end
u:SetValue(not u.Value)
ae(u.Value and"ToggleOn"or"ToggleOff")end)
B()
if not x then
y.Row.Visible=false end
u.Container=y.Row
y.Row.Parent=self.Frame end)
function u:SetValue(C)
u.Value=C==true
if y then
local D=t:Seen()
z.render(not D)
if D then
h(y.Label,g.Hover,{TextColor3=A()})else
y.Label.TextColor3=A()end end
f:SafeCallback(u.Callback,u.Value)
f:SafeCallback(u.Changed,u.Value)
f:UpdateDependencyBoxes()
if u._synced then
f:UpdateKeybindFrame()end end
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
x=C
if y then
y.Row.Visible=C end end
b3(u,self,function()
return y end)
if q then
f.Toggles[q]=u end
return u end
function an:AddCheckbox(q,r)
return self:AddToggle(q,bM(r or{},{Checkbox=true}))end end
local bD
do
local function i()
return ac.Get("SliderHeight",20)end
local function j()
return math.floor(i()/2)end
function bD(k)
k.CornerRadius=UDim.new(0,math.floor(i()*.35+.5))end
local function k(l)
l.CornerRadius=UDim.new(0,math.floor(i()*.2+.5))end
local function l(m,n,o,p,q)
local r,s=m.W,m.Host
local t=n.Compact
local u=a("Frame",{Name="Slider",BackgroundTransparency=1,LayoutOrder=p})
local v,w=i(),j()
local x,y=0,0
local function z()
if not t then
return end
local A=math.max(ap(q(n.Min),12,Enum.Font.GothamBold),ap(q(n.Max),12,Enum.Font.GothamBold))
x=math.max(62,ap(n.Text,13,Enum.Font.GothamMedium)+10)
y=A+16+8 end
z()
local A=d(ad(u,{Name="Label",Text=n.Text,FontFace=ag,TextSize=13,Size=t and UDim2.new(0,x,1,0)or UDim2.new(1,-90,0,18),ZIndex=2}),{TextColor3="TextSecondary"})
local B=d(ad(u,{Name="Value",TextSize=12,FontFace=a_,TextTruncate=Enum.TextTruncate.None,TextXAlignment=Enum.TextXAlignment.Right,AnchorPoint=Vector2.new(1,t and.5 or 0),Position=t and UDim2.new(1,0,.5,0)or UDim2.new(1,0,0,0),ZIndex=2}),{TextColor3="TextPrimary"})
local C=d(a("Frame",{Name="Tube",AnchorPoint=Vector2.new(0,t and.5 or 1),Position=t and UDim2.new(0,x,.5,0)or UDim2.new(0,0,1,0),Size=UDim2.new(1,-x-y,0,v),BorderSizePixel=0,ZIndex=2},u),{BackgroundColor3="Field",BackgroundTransparency=bR})
ac.Bind(a("UICorner",{},C),bD)
d(a("UIStroke",{Transparency=.78},C),{Color=be})
local D=b.Lit(n,cP)
local E=bS(C,3,D,"Sliders")
ac.Bind(a("UICorner",{},E),bD)
local F=bY(E,4,ct,.1)
local G=bT(C,v-4,nil,6)
ac.Bind(a("UICorner",{},G),k)
local H,I
local J=ao()
local K={}
local function L()
local M=n.Max-n.Min
local N=n.Rounding==0 and M>=2 and M<=12 and math.floor(M-1)or 0
for O=1,math.max(N,#K)do
local P=K[O]
if not P then
P={Frame=a("Frame",{AnchorPoint=Vector2.new(.5,.5),Size=UDim2.fromOffset(2,6),BorderSizePixel=0,ZIndex=5},C)}
ab(P.Frame,1)
d(P.Frame,{BackgroundColor3=function()
return P.Lit and c.Knob or c.Rim end})
K[O]=P end
P.Pct=O/M
if O<=N then
J(P.Frame,"Position",UDim2.new(P.Pct,(w+4)*(.5-P.Pct),.5,0))end
if N<#K then
J(P.Frame,"Visible",O<=N)end end end
L()
local M,N
local function O(P)
if P==M then
return end
M=P
N=ap(P,12,Enum.Font.GothamBold)+4
local Q,R=P:match"^([%d%.,%-]+)([^%d<>&]+)$"
J(B,"RichText",Q~=nil)
B.Text=if Q then Q..'<font transparency="0.35">'..R.."</font>"else P
J(B,"Size",UDim2.fromOffset(N,18))
if H then
H.Text=P
J(H,"Size",UDim2.fromOffset(N+12,20))end end
local function P(Q)
if not H then
if not Q then
return end
H=d(ad(C,{Name="Bubble",Text=M,TextSize=11,TextTruncate=Enum.TextTruncate.None,TextXAlignment=Enum.TextXAlignment.Center,AnchorPoint=Vector2.new(.5,1),Size=UDim2.fromOffset(N+12,20),BackgroundTransparency=0,BorderSizePixel=0,ZIndex=8}),{BackgroundColor3="Accent",TextColor3=aq})
ab(H,6)
I=a("UIScale",{Scale=0},H)end
h(I,Q and g.Enter or g.Exit,{Scale=Q and 1 or 0})end
local Q=a("TextButton",{Name="Hitbox",Text="",AutoButtonColor=false,BackgroundTransparency=1,Position=UDim2.fromOffset(0,-4),Size=UDim2.new(1,0,1,8),ZIndex=10},C)
local R=ao()
local S,T=false,false
local U,V
local W,X=0,0
local Y=0
local Z,_=0,0
local am,aA=0,0
local aJ,aO=0,0
local aZ=0
local function a7()
local bE=w+4
local b5=math.floor(bE*(1-W)+.5)
J(E,"Size",UDim2.new(W,b5,1,0))
F:Fit(W*aZ+b5,v)
local b6=math.min(4,math.abs(X)/160)
local b7=(W>.5 and 1 or-1)*aJ-math.sign(X)*b6/2
J(G,"Position",UDim2.new(W,b5-bE/2+b7,.5,0))
J(G,"Size",UDim2.fromOffset(w+am*3+b6-aJ*2,v-4+am*2-b6*.3+aJ))
if H then
J(H,"Position",UDim2.new(W,b5-bE/2,0,-5))end
for cx,cy in ipairs(K)do
local cz=cy.Pct<=W+.001
cy.Lit=cz
R(cy.Frame,"BackgroundColor3",cz and c.Knob or c.Rim)
R(cy.Frame,"BackgroundTransparency",cz and 1 or.6)end end
s:Track(C,function(bE)
aZ=bE
return a7 end)
local bE
if t then
s:Track(u,function(b5)
bE=function()
local b6=math.floor(math.clamp(b5-y-56,0,x))
J(A,"Size",UDim2.new(0,math.max(0,b6-8),1,0))
J(C,"Position",UDim2.new(0,b6,.5,0))
C.Size=UDim2.new(1,-b6-y,0,v)end
return bE end,true)end
local function b5()
z()
if bE then
bE()end end
local b6=v
local b7=ai.Room*aE()
ac.Bind(u,function()
v,w=i(),j()
u.Size=UDim2.new(1,0,0,t and math.max(26,v)or 26+v)
if b7~=ai.Room*aE()then
b7=ai.Room*aE()
b5()
local cx=M
if cx then
M=nil
O(cx)end end
if v==b6 then
return end
b6=v
C.Size=UDim2.new(1,C.Size.X.Offset,0,v)
L()
a7()end)
local function cx(cy)
if n.Max==n.Min then
return 0 end
return math.clamp((cy-n.Min)/(n.Max-n.Min),0,1)end
W=cx(n.Value)
local function cy(cz)
if not V then
return cz end
local cA=cz*V
local c7=math.floor(cA+.5)
local c8=(cA-c7)*2
return(c7+math.sign(c8)*math.abs(c8)^2.2/2)/V end
local cz={Whole=true}
function cz:Step(cA)
local c7=math.max(1,aZ-w-4)
local c8,c9=cx(n.Value),0
if U then
c8=cy(math.clamp(U,0,1))
Y+=((c8-W+Z)*c7/cA-Y)*(1-math.exp(-cA/.04))
Z,_=aa.Solve(Z,_,0,1400,1,cA)
W,X=c8+Z,Y+_*c7
c9=math.min(1,math.max(-U,U-1,0)*c7/40)else
local da
W,da=aa.Solve(W,X/c7,c8,ah.Move,ah.Give,cA)
X=da*c7
if W<0 or W>1 then
W,aO,X=math.clamp(W,0,1),aO+math.min(8,math.abs(X)/40),0 end end
local da=T and 1 or S and.4 or 0
am,aA=aa.Solve(am,aA,da,T and ah.Quick or ah.Move,ah.Give,cA)
aJ,aO=aa.Solve(aJ,aO,c9,ah.Quick,ah.Give,cA)
if math.abs(W-c8)*c7>.15 or math.abs(X)>3 or math.abs(_)*c7>3 or math.abs(am-da)+math.abs(aJ-c9)>.02 or math.abs(aA)+math.abs(aO)>.4 then
return true end
W,X,Z,_,am,aA,aJ,aO=c8,0,0,0,da,0,c9,0
return false end
function cz:Render()
F.drive=T and 3+math.min(15,math.abs(X)/40)or nil
a7()end
local cA=0
local function c7(c8)
local c9,da=C.AbsolutePosition.X,C.AbsoluteSize.X
if da<=0 then
return end
local db=(w+4)/2*r.Scale.Scale
local dc=U
U=(c8-cA-c9-db)/math.max(1,da-db*2)
if dc and(U>=1 and dc<1 or U<=0 and dc>0)then
aO+=math.min(8,math.abs(X)/40)
ae"End"end
n:SetValue(n.Min+(n.Max-n.Min)*math.clamp(U,0,1))
aa.Wake(cz)end
local function c8(c9,da)
local db=math.floor((n.Max-n.Min)*10^n.Rounding+.5)
V=db>=1 and aZ/db>=10 and db or nil
local dc=W
U,Y=W,0
cA=c9-C.AbsolutePosition.X-((w+4)/2+W*(aZ-w-4))*r.Scale.Scale
if not da then
cA=0
c7(c9)end
Z,_=dc-cy(math.clamp(U,0,1)),da and 0 or X/math.max(1,aZ-w-4)end
local function c9(da)
T=da
ae(da and"Press"or"ToggleOff")
F:Hold(da)
P(da)
aa.Wake(cz)end
Q.MouseEnter:Connect(function()
S=true
if not n.Disabled then
F:Hover(true)end
ae"Hover"
aa.Wake(cz)
local da=n.Disabled and o.DisabledTooltip or n.Tooltip
if da and da~=""then
r:ShowTooltip(Q,da)end end)
Q.MouseLeave:Connect(function()
S=false
F:Hover(false)
aa.Wake(cz)
r:HideTooltip(Q)end)
Q.InputBegan:Connect(function(da)
if not aw(da)or n.Disabled or T then
return end
local db=da.UserInputType==Enum.UserInputType.Touch
local dc,dd=da.Position,nil
local de=C.AbsolutePosition.X+((w+4)/2+W*(aZ-w-4))*r.Scale.Scale
local df=math.abs(dc.X-de)<=(w/2+(db and 14 or 3))*r.Scale.Scale
local function dg(dh)
dd=db and Q:FindFirstAncestorWhichIsA"ScrollingFrame"
if dd then
dd.ScrollingEnabled=false end
c9(true)
c8(dh,df)end
if df or not db then
dg(dc.X)end
local dh=false
aB(da,function(di)
if n.Disabled then
return end
if not T and not dh then
local dj,dk=math.abs(di.X-dc.X),math.abs(di.Y-dc.Y)
if math.max(dj,dk)<8 then
return end
dh=dk>dj
if not dh then
dg(di.X)end end
if T then
c7(di.X)end end,function(di,dj)
if not T then
if dh or dj or n.Disabled then
return end
dg(dc.X)end
if dd then
dd.ScrollingEnabled=true end
U=nil
X=math.clamp(di.X/r.Scale.Scale*.3,-160,160)
c9(false)end)end)
local da
local db=a("TextButton",{Name="Type",Text="",AutoButtonColor=false,BackgroundTransparency=1,AnchorPoint=Vector2.new(1,.5),Position=UDim2.new(1,4,.5,0),Size=UDim2.new(1,12,1,6),ZIndex=11},B)
db.MouseButton1Click:Connect(function()
if n.Disabled or da then
return end
da=a("TextBox",{Name="Number",BackgroundTransparency=1,TextXAlignment=Enum.TextXAlignment.Right,TextSize=12*aE(),FontFace=ai.Bold,TextColor3=aU(),Text=string.format("%."..n.Rounding.."f",n.Value),ClearTextOnFocus=false,AnchorPoint=B.AnchorPoint,Position=B.Position,Size=UDim2.fromOffset(math.max(64,N),18),ZIndex=12},u)
a("Frame",{BackgroundColor3=aU(),BorderSizePixel=0,AnchorPoint=Vector2.new(1,1),Position=UDim2.fromScale(1,1),Size=UDim2.fromOffset(math.max(28,N),1),ZIndex=12},da)
B.Visible=false
da.FocusLost:Connect(function()
local dc=tonumber((da.Text:gsub("[^%d%.%-]","")))
da:Destroy()
da,B.Visible=nil,true
if dc then
n:SetValue(dc)end end)
da:CaptureFocus()
da.CursorPosition,da.SelectionStart=#da.Text+1,1 end)
local dc={Holder=u,Label=A,Refit=b5}
function dc.range()
b5()
L()
a7()end
function dc.show(dd)
O(q(n.Value))
if U then
return end
if dd then
if W~=cx(n.Value)then
aa.Wake(cz)end else
W,X=cx(n.Value),0
a7()end end
function dc.changed(dd)
if dd then
F:Wake(1.2)end
if T then
ae("Tick",.9+.25*cx(n.Value))end end
function dc.disable(dd)
A.TextTransparency=dd and.5 or 0
B.TextTransparency=dd and.5 or 0
E:FindFirstChildOfClass"UIGradient".Color=D()
E.BackgroundTransparency=dd and.6 or 0
F:Show(not dd,true)
G.BackgroundTransparency=dd and.3 or 0 end
return dc end
function an:AddSlider(m,n)
n=n or{}
local o=self.Host
local p=self:Control{Type="Slider",Min=n.Min or 0,Max=n.Max or 100,Rounding=n.Rounding or 0,Suffix=n.Suffix or"",Prefix=n.Prefix or"",Text=n.Text or tostring(m),Compact=n.Compact==true,Disabled=n.Disabled==true,Tooltip=n.Tooltip,Callback=n.Callback,Changed=nil}
local q,r=self:NextOrder(),n.Visible~=false
local s
local function t(u)
local v=p.Rounding>0 and string.format("%."..p.Rounding.."f",u)or tostring(math.floor(u+.5))
return p.Prefix..v..p.Suffix end
local function u(v)
local w,x,y=p.Min,math.max(p.Min,p.Max),10^p.Rounding
v=math.floor(math.clamp(v,w,x)*y+.5)/y
if v>x then
v=math.floor(x*y)/y elseif v<w then
v=math.ceil(w*y)/y end
return math.clamp(v,w,x)end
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
f:SafeCallback(p.Callback,v)
f:SafeCallback(p.Changed,v)
f:UpdateDependencyBoxes()end end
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
r=v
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
s.Holder.Parent=self.Frame end)
if m then
f.Options[m]=p end
return p end end
do
local i=f.IsMobile and 37 or 32
local j=38
local k=7
local l=8
function an:AddDropdown(m,n)
n=n or{}
local o=self.W
local p=self:Control{Type="Dropdown",Values=n.Values or{},Multi=n.Multi==true,AllowNull=n.AllowNull==true,SpecialType=n.SpecialType,Text=n.Text,Disabled=n.Disabled==true,Tooltip=n.Tooltip,Callback=n.Callback,Changed=nil}
local q,r,s=self:NextOrder(),n.Visible~=false,n.Text~=nil
local function t()
local u={}
if p.SpecialType=="Player"then
for v,w in ipairs(aD:GetPlayers())do
if w~=aD.LocalPlayer or n.ExcludeLocalPlayer==false then
table.insert(u,{Key=w.Name,Label=w.DisplayName})end end elseif p.SpecialType=="Team"then
for v,w in ipairs(as"Teams":GetTeams())do
table.insert(u,{Key=w.Name,Label=w.Name})end elseif#p.Values>0 then
for v,w in ipairs(p.Values)do
table.insert(u,{Key=w,Label=tostring(w)})end else
local v={}
for w in pairs(p.Values)do
table.insert(v,w)end
table.sort(v,function(w,x)
return tostring(w)<tostring(x)end)
for w,x in ipairs(v)do
table.insert(u,{Key=x,Label=tostring(p.Values[x])})end end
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
table.insert(w,y.Label)end end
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
F(n.Placeholder or"Select...",c.TextMuted)else
local I=table.concat(H,", ")
if#H>1 and ap(I,13,Enum.Font.GothamMedium)>E-44 then
I=#H.." picked"end
F(I,c.TextPrimary)end end
local H
local function I()
G()
if H then
H()end
f:SafeCallback(p.Callback,p.Value)
f:SafeCallback(p.Changed,p.Value)
f:UpdateDependencyBoxes()end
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
O=math.max(O,#Q.Label)end
local P=y.AbsoluteSize.X/o.Scale.Scale
for Q,R in ipairs(L)do
if#R.Label>O-3 then
P=math.max(P,math.min(320,ap(R.Label,13,Enum.Font.GothamMedium)*1.05+62))end end
P=math.ceil(P)
local Q=p.Multi and#L>1 and j or 0
local R=math.min(#L,k)*i
local S=12+N+math.max(R,i)+Q
local T=a("Frame",{Name="DropdownDrawer",Size=UDim2.fromOffset(P,0),ClipsDescendants=true,ZIndex=1},nil)
by(T,12,40)
o:PlacePopup(T,y,6,S)
local U
if M then
local V=aC(T,"search",nil,15,3)
if V then
V.Position=UDim2.fromOffset(21,22)
d(V,{ImageColor3="TextMuted"})end
d(a("Frame",{Position=UDim2.fromOffset(10,N+1),Size=UDim2.new(1,-20,0,1),BackgroundTransparency=.82,BorderSizePixel=0,ZIndex=3},T),{BackgroundColor3="Rim"})
U=d(a("TextBox",{BackgroundTransparency=1,Position=UDim2.fromOffset(36,4),Size=UDim2.new(1,-46,0,N-2),Text="",PlaceholderText="Search",FontFace=ag,TextSize=13,TextXAlignment=Enum.TextXAlignment.Left,ClearTextOnFocus=false,ZIndex=3},T),{TextColor3="TextPrimary",PlaceholderColor3="TextMuted",FontFace=a2.Medium.FontFace})
aS(U)end
local V=a("ScrollingFrame",{BackgroundTransparency=1,BorderSizePixel=0,Position=UDim2.fromOffset(0,6+N),Size=UDim2.new(1,0,1,-(12+N+Q)),CanvasSize=UDim2.new(),ScrollBarThickness=2,ScrollingDirection=Enum.ScrollingDirection.Y,ZIndex=2},T)
d(V,{ScrollBarImageColor3="Accent"})
local W=a("Frame",{BackgroundTransparency=1,Position=UDim2.fromOffset(6,0),Size=UDim2.new(1,-12,0,i),Visible=false,ZIndex=2},V)
local X=d(a("Frame",{AnchorPoint=Vector2.new(.5,.5),Position=UDim2.fromScale(.5,.5),Size=UDim2.fromScale(1,1),BackgroundTransparency=.92,BorderSizePixel=0,ZIndex=2},W),{BackgroundColor3="LensTint"})
ab(X,8)
local Y=a4(W,X,bs.ListLens)
local Z=ce{{X,"BackgroundTransparency"}}
Z(0)
local _
local am=S-(12+N+Q)
local aA,aJ,aO,aZ={},{},{},{}
H=function()
for a7,bE in pairs(aZ)do
bE()end end
local function a7(bE)
local b5=aJ[bE]
local b6=(bE-1)*i
local b7=a("TextButton",{Name=b5.Label,Text="",AutoButtonColor=false,BackgroundTransparency=1,Position=UDim2.fromOffset(6,b6),Size=UDim2.new(1,-12,0,i),ZIndex=3},V)
table.insert(aA,b7)
local cx=ad(b7,{Text=b5.Label,FontFace=ag,TextSize=13,Position=UDim2.fromOffset(10,0),Size=UDim2.new(0,P-52,1,0),TextColor3=u(b5.Key)and c.TextPrimary or c.TextSecondary,ZIndex=4})
local cy,cz
local function cA()
cy=aX(b7,8,2)
cy.Size,cy.BackgroundTransparency=UDim2.new(1,0,1,-2),1
cz=bh(b7,4,20,20,6)
cz.Position=UDim2.new(0,P-30,.5,0)
local c7=aC(cz,"check",nil,14,5)
if c7 then
c7.Position,c7.ImageColor3=UDim2.fromScale(.5,.5),aq()end end
local c7
local function c8(c9)
local da=u(b5.Key)
if da==c7 then
return end
c7=da
local db=da and c.TextPrimary or c.TextSecondary
if da and not cy then
cA()end
if cy then
cz.Visible=da
local dc=da and bU()or 1
if c9 then
cy.BackgroundTransparency=dc else
h(cy,g.Hover,{BackgroundTransparency=dc})end end
if c9 then
cx.TextColor3=db else
h(cx,g.Hover,{TextColor3=db})end end
c8(true)
aZ[bE]=c8
b7.MouseEnter:Connect(function()
Y:SetTarget(b6)
if not W.Visible then
Y:Snap()end
W.Visible=true
if not _ then
Z(1,g.Hover)end
_=bE
if not u(b5.Key)then
h(cx,g.Hover,{TextColor3=c.TextPrimary})end end)
b7.MouseLeave:Connect(function()
task.defer(function()
if _~=bE or not b7.Parent then
return end
_=nil
Z(0,g.Leave)end)
if not u(b5.Key)then
h(cx,g.Leave,{TextColor3=c.TextSecondary})end end)
b7.MouseButton1Click:Connect(function()
if p.Multi then
p.Value[b5.Key]=(not p.Value[b5.Key])or nil
I()else
if p.Value==b5.Key and p.AllowNull then
p.Value=nil else
p.Value=b5.Key end
I()
o:ClosePopup()end end)end
local function bE()
local b5=math.max(0,#aJ*i-am)
local b6=math.clamp(V.CanvasPosition.Y,0,b5)
local b7=math.max(1,math.floor(b6/i)-1)
local cx=math.min(#aJ,math.ceil((b6+am)/i)+2)
for cy=b7,cx do
if not aO[cy]then
aO[cy]=true
a7(cy)end end end
local b5
local function b6(b7)
for cx,cy in ipairs(aA)do
cy:Destroy()end
table.clear(aA)
table.clear(aJ)
table.clear(aO)
table.clear(aZ)
local cx=b7 and b7~=""and b7:lower()or nil
for cy,cz in ipairs(L)do
if not cx or cz.Label:lower():find(cx,1,true)then
table.insert(aJ,cz)end end
V.CanvasSize=UDim2.fromOffset(0,#aJ*i)
bE()
if#aJ==0 and not b5 then
b5=d(ad(V,{FontFace=ag,TextSize=13,TextXAlignment=Enum.TextXAlignment.Center,Size=UDim2.new(1,0,0,i),ZIndex=4}),{TextColor3="TextMuted"})end
if b5 then
b5.Visible,b5.Text=#aJ==0,cx and"Nothing found"or"Nothing here yet"end end
V:GetPropertyChangedSignal"CanvasPosition":Connect(bE)
b6(nil)
if U then
U:GetPropertyChangedSignal"Text":Connect(function()
W.Visible,_=false,nil
Z(0)
b6(U.Text)end)end
if Q>0 then
local function b7(cx,cy,cz)
local cA=d(a("TextButton",{Name=cx,Text=cx,AutoButtonColor=false,BackgroundTransparency=.88,BorderSizePixel=0,TextSize=12,AnchorPoint=Vector2.new(cy,1),Position=UDim2.new(cy,6-12*cy,1,-6),Size=UDim2.new(.5,-9,0,Q-8),ZIndex=4},T),{TextColor3="TextPrimary",BackgroundColor3="LensTint",FontFace=a2.Bold.FontFace})
ab(cA,8)
d(a("UIStroke",{ApplyStrokeMode=Enum.ApplyStrokeMode.Border,Transparency=.6},cA),{Color="Rim"})
cA.MouseEnter:Connect(function()
h(cA,g.Hover,{BackgroundTransparency=.78})end)
cA.MouseLeave:Connect(function()
h(cA,g.Leave,{BackgroundTransparency=.88})end)
aS(cA)
cA.MouseButton1Click:Connect(cz)end
local function cx(cy)
local cz=false
for cA,c7 in ipairs(aJ)do
if u(c7.Key)~=cy then
p.Value[c7.Key],cz=cy or nil,true end end
if cz then
I()end end
b7("Pick all",0,function()
cx(true)end)
b7("Clear",1,function()
cx(false)end)end
h(z,g.Hover,{Transparency=.35})
B(true)
local b7=g.Pour(o,T,y,P,S)
o:OpenPopup(b7.Shell,function()
J,H=false,nil
h(z,g.Leave,{Transparency=p.Disabled and.9 or.78})
B(false)
b7.Close()end)end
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
function p:GetActiveValues()
if not p.Multi then
return p.Value~=nil and 1 or 0 end
local M={}
for N in pairs(p.Value)do
table.insert(M,N)end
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
r=M
if w then
w.Visible=M end end
local M=n.Default
if typeof(M)=="number"and#p.Values>0 and p.Values[M]~=nil then
M=p.Values[M]end
p.Value=if p.Multi then L(M)else M
if p.SpecialType then
f:GiveSignal(aD.PlayerAdded:Connect(G))
f:GiveSignal(aD.PlayerRemoving:Connect(G))end
local N=self
self:Mount(function()
w=a("Frame",{Name="Dropdown",BackgroundTransparency=1,Size=UDim2.new(1,0,0,s and 54 or 32),LayoutOrder=q,Visible=r})
if s then
x=d(ad(w,{Text=p.Text,FontFace=ag,TextSize=13,Size=UDim2.new(1,0,0,18)}),{TextColor3="TextSecondary"})end
y=a("TextButton",{Name="Field",Text="",AutoButtonColor=false,AnchorPoint=Vector2.new(0,1),Position=UDim2.new(0,0,1,0),Size=UDim2.new(1,0,0,32),ZIndex=2},w)
z=aW(y,9)
A=ad(y,{FontFace=ag,TextSize=13,Position=UDim2.fromOffset(12,0),Size=UDim2.new(1,-40,1,0),ZIndex=3})
local O
B,O=bZ(y,3)
y.MouseButton1Click:Connect(function()
if J then
o:ClosePopup()else
K()end end)
y.MouseEnter:Connect(function()
if not J and not p.Disabled then
h(z,g.Hover,{Transparency=.6})end
local P=p.Disabled and n.DisabledTooltip or p.Tooltip
if P and P~=""then
o:ShowTooltip(y,P)end end)
y.MouseLeave:Connect(function()
if not J and not p.Disabled then
h(z,g.Leave,{Transparency=.78})end
o:HideTooltip(y)end)
local function P()
local Q,R=0,"Nothing yet"
for S,T in ipairs(t())do
if#T.Label>Q then
Q,R=#T.Label,T.Label end end
if p.Multi then
R="10 picked"end
return ap(R,13,Enum.Font.GothamMedium)*1.06+46 end
if s then
local Q=b0(N,w,x,y,32,P)
C=function()
E=Q()or E
G()end end
if p.Multi then
N.Host:Track(y,function(Q)
if y:FindFirstChildOfClass"UIScale"then
return function()end end
E=Q
return G end)
ac.Bind(A,function()
if E>0 then
G()end end)end
G()
d(A,{TextColor3=function()
return A.Text==(n.Placeholder or"Select...")and c.TextMuted or c.TextPrimary end})
local Q=co(y,z,p,A)
function D()
Q()
if O:IsA"ImageLabel"then
O.ImageTransparency=p.Disabled and.5 or 0 end end
if p.Disabled then
D()end
w.Parent=N.Frame end)
if m then
f.Options[m]=p end
return p end end
do
function an:AddInput(i,j)
j=j or{}
local k=self.W
local l=self:Control{Type="Input",Value=tostring(j.Default or""),Numeric=j.Numeric==true,Finished=j.Finished==true,MaxLength=j.MaxLength,Text=j.Text,Disabled=j.Disabled==true,Tooltip=j.Tooltip,Callback=j.Callback,Changed=nil}
local m,n,o=self:NextOrder(),j.Visible~=false,j.Text~=nil
local p=l.Value
local q,r,s,t,u,v
local w=false
local x
local function y()
if s then
s.Text=string.format("%d/%d",utf8.len(u.Text)or#u.Text,l.MaxLength)end end
local function z(A)
l.Value=A
f:SafeCallback(l.Callback,A)
f:SafeCallback(l.Changed,A)
f:UpdateDependencyBoxes()end
self:Mount(function()
q=a("Frame",{Name="Input",BackgroundTransparency=1,Size=UDim2.new(1,0,0,o and 56 or 34),LayoutOrder=m,Visible=n})
if o then
r=d(ad(q,{Text=l.Text,FontFace=ag,TextSize=13,Size=UDim2.new(1,-50,0,18)}),{TextColor3="TextSecondary"})end
if l.MaxLength then
s=d(ad(q,{TextSize=11,FontFace=ag,TextXAlignment=Enum.TextXAlignment.Right,AnchorPoint=Vector2.new(1,0),Position=UDim2.new(1,0,0,0),Size=UDim2.fromOffset(50,18)}),{TextColor3="TextMuted"})end
t=a("Frame",{Name="Field",AnchorPoint=Vector2.new(0,1),Position=UDim2.new(0,0,1,0),Size=UDim2.new(1,0,0,34),ClipsDescendants=true,ZIndex=2},q)
local A=aW(t,9)
u=d(a("TextBox",{BackgroundTransparency=1,Position=UDim2.fromOffset(12,0),Size=UDim2.new(1,-24,1,0),Text=p,PlaceholderText=j.Placeholder or"",TextSize=13,FontFace=ag,TextXAlignment=Enum.TextXAlignment.Left,TextTruncate=Enum.TextTruncate.AtEnd,ClearTextOnFocus=j.ClearTextOnFocus==true,ZIndex=3},t),{TextColor3="TextPrimary",PlaceholderColor3="TextMuted",FontFace=a2.Medium.FontFace})
aS(u)
local B=co(t,A,l,u)
function x()
u.TextEditable=not l.Disabled
B()end
local C
local function D()
C=C or bu(ah.Quick,.2,0,function(E)
t.Position=UDim2.new(t.AnchorPoint.X,math.floor(E+.5),1,0)end,.4)
C.velocity=-200
aa.Wake(C)end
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
h(A,g.Hover,{Transparency=.1,Color=c.Accent})end)
u.FocusLost:Connect(function(E)
h(A,g.Leave,{Transparency=.78,Color=be()})
if l.Finished and E and u.Text~=l.Value then
z(u.Text)end end)
b1(k,t,function()
if l.Disabled and j.DisabledTooltip then
return j.DisabledTooltip end
return l.Tooltip end)
y()
if l.Disabled then
x()end
if o and not l.MaxLength then
v=b0(self,q,r,t,32,function()
return math.max(110,ap(j.Placeholder or"",13,Enum.Font.GothamMedium)+28)end)end
q.Parent=self.Frame end)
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
n=A
if q then
q.Visible=A end end
if i then
f.Options[i]=l end
return l end end
local cx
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
local v=a("Frame",{BackgroundTransparency=1,Size=UDim2.new(1,0,0,m.Row),ZIndex=3},s)
local w=a("Frame",{Name="Cap",AnchorPoint=Vector2.new(0,.5),Position=UDim2.new(0,0,.5,0),BorderSizePixel=0,ZIndex=3},v)
ab(w,6)
local x=a("UIStroke",{},w)
local y=ad(w,{TextSize=12,TextXAlignment=Enum.TextXAlignment.Center,TextTruncate=Enum.TextTruncate.None,Size=UDim2.fromScale(1,1),ZIndex=4})
local z=ad(v,{FontFace=ag,TextSize=13,ZIndex=3})
local A=ad(v,{FontFace=ag,TextSize=12,TextXAlignment=Enum.TextXAlignment.Right,TextTruncate=Enum.TextTruncate.None,AnchorPoint=Vector2.new(1,0),Position=UDim2.fromScale(1,0),Size=UDim2.new(0,50,1,0),ZIndex=3})
local B={Row=v,Cap=w,Rim=x,Key=y,Label=z,Mode=A,Paint=ao()}
local C={}
function B.Glide(D,E,F)
local G=C[D]or{}
if G[E]==F then
return end
if G[E]==nil then
D[E]=F else
h(D,g.Hover,{[E]=F})end
G[E],C[D]=F,G end
n[t]=B
return B end
local function s()
p=false
local t=rawget(f,"KeybindFrame")
if not t then
o=true end
if f.Unloaded or not t or not t:FindFirstChild"Rows"then
return end
if not t.Visible then
o=true
return end
o=false
local u=t.Rows
local v,w,x,y,z={},0,0,27,0
for A,B in ipairs(i)do
if not B.NoUI and B.Value~="None"then
v[B]=bN(B.Value)
y=math.max(y,ap(v[B],12,Enum.Font.GothamBold)+14)
z=math.max(z,ap(B.Text,13,Enum.Font.GothamMedium)*1.06)end end
for A,B in ipairs(i)do
if v[B]then
w+=1
local C=B:GetState()
if C then
x+=1 end
local D=r(u,B)
local E,F=D.Paint,D.Glide
E(D.Row,"Position",UDim2.fromOffset(0,(w-1)*m.Row))
E(D.Cap,"Size",UDim2.fromOffset(y,24))
F(D.Cap,"BackgroundColor3",C and c.Accent or c.LensTint)
F(D.Cap,"BackgroundTransparency",C and 0 or.88)
E(D.Rim,"Color",c.Rim)
F(D.Rim,"Transparency",C and.4 or.7)
E(D.Key,"Text",v[B])
F(D.Key,"TextColor3",C and aq()or c.TextSecondary)
E(D.Label,"Position",UDim2.fromOffset(y+10,0))
E(D.Label,"Size",UDim2.new(1,-y-62,1,0))
E(D.Label,"Text",B.Text)
F(D.Label,"TextColor3",C and c.TextPrimary or c.TextSecondary)
E(D.Mode,"Text",if C then"On"elseif B.Mode=="Toggle"then"Off"else B.Mode)
F(D.Mode,"TextColor3",C and aU()or c.TextMuted)end end
for A,B in pairs(n)do
if not v[A]then
B.Row:Destroy()
n[A]=nil end end
q.Paint(q.Count,"Text",x>0 and x.." on"or"")
q.Resize(math.clamp(math.ceil(m.Pad*2+y+z+64),m.Width,m.MaxWidth),m.Head+w*m.Row+(w>0 and m.Foot or 0))end
function f:UpdateKeybindFrame()
if p then
return end
p=true
task.defer(s)end
function cx(t)
local u=ao()
local v=a("Frame",{Name="Keybinds",BackgroundTransparency=1,Position=UDim2.new(0,0,.4,0),Size=UDim2.fromOffset(m.Width,m.Head),Visible=false,ZIndex=150},t)
local w=a("TextButton",{Name="Body",Text="",AutoButtonColor=false,BackgroundColor3=Color3.new(1,1,1),BorderSizePixel=0},v)
ab(w,m.Radius)
d(a("UIGradient",{Rotation=90},w),{Color=bx})
d(a("UIStroke",{ApplyStrokeMode=Enum.ApplyStrokeMode.Border},w),{Color="Rim",Transparency=bd})
bv(w,m.Radius,.8,2)
local x=a3(w,21,"ShadowTransparency",0)
x.Parent=v
local y={bg(v,2),bg(v,2)}
local z=aC(v,"keyboard",nil,17,3)
if z then
z.Position=UDim2.fromOffset(25,22)
d(z,{ImageColor3="TextMuted"})end
d(ad(v,{Text="Keybinds",TextSize=14,Position=UDim2.fromOffset(z and 42 or m.Pad,12),Size=UDim2.new(1,-110,0,20),ZIndex=3}),{TextColor3="TextPrimary"})
local A=d(ad(v,{FontFace=ag,TextSize=12,Text="",TextXAlignment=Enum.TextXAlignment.Right,AnchorPoint=Vector2.new(1,0),Position=UDim2.new(1,-m.Pad,0,12),Size=UDim2.fromOffset(60,20),ZIndex=3}),{TextColor3="TextMuted"})
a("Frame",{Name="Rows",BackgroundTransparency=1,Position=UDim2.fromOffset(m.Pad,m.Head),Size=UDim2.new(1,-m.Pad*2,1,-m.Head),ZIndex=3},v)
local B,C=Vector2.zero,Vector2.new(m.Width,m.Head)
local D={x=0,y=0,vx=0,vy=0,toX=0,toY=0,join=m.Join,side=ay}
local E
local function F()
B=t.AbsoluteSize
local G=D.side
D.toX,D.toY=math.clamp(D.toX,0,math.max(0,B.X-C.X)),math.clamp(D.toY,0,math.max(0,B.Y-C.Y))
local H=m.Join+4
if G==ay or G==aM then
D.toX=G==ay and 0 or B.X-C.X
D.toY=math.clamp(D.toY,H,math.max(H,B.Y-C.Y-H))elseif G then
D.toY=G==aV and 0 or B.Y-C.Y
D.toX=math.clamp(D.toX,H,math.max(H,B.X-C.X-H))end end
function D:Step(G)
local H=false
for I,J in pairs{x=self.toX,y=self.toY}do
local K="v"..I
local L=J-self[I]
if math.abs(L)>.2 or math.abs(self[K])>4 then
self[K]+=(900*L-52*self[K])*G
self[I]+=self[K]*G
H=true else
self[I],self[K]=J,0 end end
local I=self.side and m.Join or 0
if math.abs(I-self.join)>.3 then
self.join+=(I-self.join)*math.min(1,G*22)
H=true else
self.join=I end
return H end
function D:Render()
local G,H,I=math.floor(self.x+.5),math.floor(self.y+.5),self.side
E=UDim2.fromOffset(G,H)
u(v,"Position",E)
local J=m.Radius+1
local K=I==ay and G+J or 0
local L=I==aV and H+J or 0
local M=I==aM and B.X-G-C.X+J or 0
local N=I==bf and B.Y-H-C.Y+J or 0
u(w,"Position",UDim2.fromOffset(-K,-L))
u(w,"Size",UDim2.new(1,K+M,1,L+N))
u(x,"Position",UDim2.new(.5,(M-K)/2,.5,(N-L)/2))
u(x,"Size",UDim2.new(1,K+M+42,1,L+N+42))
local O=math.floor(self.join+.5)
if I then
for P,Q in ipairs(y)do
Q.Place(u,I,P==2,O,I==ay and-G or 0,I==aV and-H or 0,I==aM and B.X-G or C.X,I==bf and B.Y-H or C.Y,C.Y)end else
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
C=Vector2.new(H,I)
u(v,"Size",UDim2.fromOffset(H,I))
if D.side==aM then
D.toX-=H-J.X elseif D.side==bf then
D.toY-=I-J.Y end
G()end}
local function H(I,J,K)
local L={J,B.X-I-C.X,B.Y-J-C.Y,I}
local M=ay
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
u=ao()
G()end)
t:GetPropertyChangedSignal"AbsoluteSize":Connect(function()
if not v.Visible then
return end
local I=B
if D.side==ay or D.side==aM then
D.toY*=t.AbsoluteSize.Y/math.max(1,I.Y)end
G()end)
w.InputBegan:Connect(function(I)
if not aw(I)then
return end
local J,K,L=I.Position,D.toX,D.toY
local M=false
aB(I,function(N)
local O=N-J
if not M and Vector2.new(O.X,O.Y).Magnitude<e.TapSlop then
return end
M=true
local P=H(K+O.X,L+O.Y,D.side and 44 or 22)
if P~=D.side then
if P==nil or D.side==nil then
ae"Tick"end
D.side,D.join=P,0 end
D.toX,D.toY=K+O.X,L+O.Y
F()
aa.Wake(D)end)end)
F()
D.toY=B.Y*.4
G()
return v end
bm.KeyPicker=function(t,u,v,w,x)
x=x or{}
local y,z=t.W,t.Host
local A=x.Default
if typeof(A)=="EnumItem"then
A=A.Name end
local B=t:Control{Type="KeyPicker",Value=A or"None",Mode=x.Mode or"Toggle",Modes=x.Modes or{"Always","Toggle","Hold"},Text=x.Text or(v and v.Text)or tostring(w),NoUI=x.NoUI==true,SyncToggleState=x.SyncToggleState==true,Callback=x.Callback,ChangedCallback=x.ChangedCallback,Toggled=false,Changed=nil,Clicked=nil}
local C,D
local E,F
local G,H=false,false
local I=ao()
local function J()
if not C then
return end
local K=G and"..."or bN(B.Value)
local L=not G and B.Value~="None"and B.Mode~="Toggle"and" "..tostring(B.Mode):lower()or""
I(C,"Text",(K:gsub("[<>&]",{["<"]="&lt;",[">"]="&gt;",["&"]="&amp;"}))..(L~=""and'<font transparency="0.4">'..L.."</font>"or""))
I(C,"Size",UDim2.fromOffset(math.max(32,ap(K..L,11,Enum.Font.GothamBold)+16),24))
D.Color,D.Transparency=G and c.Accent or c.Rim,G and.05 or.55
if E then
F()end end
local function K()
if not C or not z:Seen()then
return end
h(C,g.Press,{BackgroundTransparency=.5})
task.delay(.1,function()
h(C,g.Enter,{BackgroundTransparency=.84})end)end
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
table.insert(P,R)end end
for Q,R in ipairs(B.Modes)do
if not table.find(P,R)then
table.insert(P,R)end end
local Q=#P>1
local R,S=236,Q and 206 or 164
local T=a("Frame",{Name="KeyCard",Size=UDim2.fromOffset(R,0),ClipsDescendants=true})
by(T,12,30)
local function U(V,W,X,Y)
return d(ad(T,{FontFace=ag,TextSize=W,TextXAlignment=Y or Enum.TextXAlignment.Center,Position=UDim2.fromOffset(14,V),Size=UDim2.new(1,-28,0,16),ZIndex=3}),{TextColor3=X})end
local function V(W,X,Y,Z,_)
local am=d(a(X,{Name=W,BorderSizePixel=0,Position=UDim2.fromOffset(12,Y),Size=UDim2.new(1,-24,0,Z),ZIndex=2},T),{BackgroundColor3="Field",BackgroundTransparency=bR})
ab(am,_)
return am end
U(13,13,"TextPrimary",Enum.TextXAlignment.Left).Text=B.Text
local W=V("Well","TextButton",40,56,10)
W.Text,W.AutoButtonColor="",false
local X=a("UIStroke",{ApplyStrokeMode=Enum.ApplyStrokeMode.Border},W)
local Y=b.Grain(W,3,198,45,328,b.ENDS,{ImageColor3="Accent"})
if Y then
Y.AnchorPoint,Y.Position=Vector2.new(.5,.5),UDim2.fromScale(.5,.5)end
local Z=d(ad(W,{Name="Key",TextSize=16,TextXAlignment=Enum.TextXAlignment.Center,AnchorPoint=Vector2.new(.5,.5),Position=UDim2.fromScale(.5,.5),BorderSizePixel=0,ZIndex=4}),{BackgroundColor3="Accent"})
ab(Z,9)
W.MouseButton1Click:Connect(function()
L(not G)end)
local _=U(102,11,"TextMuted")
local am,aA=nil,{}
if Q then
local aJ=V("Modes","Frame",130,32,9)
am=d(a("Frame",{Name="Lens",BorderSizePixel=0,BackgroundTransparency=.72,Size=UDim2.new(1/#P,-6,1,-6),ZIndex=3},aJ),{BackgroundColor3="Accent"})
ab(am,7)
for aO,aZ in ipairs(P)do
local a7=d(a("TextButton",{Text=tostring(aZ),AutoButtonColor=false,BackgroundTransparency=1,TextSize=12,TextTruncate=Enum.TextTruncate.AtEnd,Position=UDim2.fromScale((aO-1)/#P,0),Size=UDim2.fromScale(1/#P,1),ZIndex=4},aJ),a2.Bold)
aS(a7)
aA[aZ]=a7
a7.MouseButton1Click:Connect(function()
B.Mode,B.Toggled=aZ,false
J()
f:UpdateKeybindFrame()end)end end
local aJ=U(Q and 172 or 130,11,"TextMuted")
E=T
function F()
local aO=G and"Press a key"or bN(B.Value)
I(Z,"Text",aO)
Z.TextColor3=G and c.TextPrimary or aq()
Z.BackgroundTransparency=G and 1 or 0
I(Z,"Size",UDim2.fromOffset(math.clamp(ap(aO,16,Enum.Font.GothamBold)+22,38,R-40),36))
X.Color,X.Transparency=G and c.Accent or be(),G and.1 or.78
if Y then
Y.ImageTransparency=G and b.Faint(.1)or.75 end
_.Text=if not G then(f.IsMobile and"Tap"or"Click").." the key to change it"elseif f.IsMobile then"Needs a keyboard"else"Esc cancels, Backspace clears it"
local aZ=table.find(P,B.Mode)
if am then
am.Visible=aZ~=nil
am.Position=UDim2.new(((aZ or 1)-1)/#P,3,0,3)end
for a7,bE in pairs(aA)do
bE.TextColor3=a7==B.Mode and c.TextPrimary or c.TextMuted end
aJ.Text=M[B.Mode]or am and""or tostring(B.Mode)end
L(O)
y:PlacePopup(T,C,8,S,true)
local aO=g.Pour(y,T,C,R,S)
y:OpenPopup(aO.Shell,function()
E=nil
L(false)
aO.Close()end)end
local function O(P)
C=d(a("TextButton",{Name="Keycap",Text="",RichText=true,AutoButtonColor=false,BackgroundTransparency=.84,BorderSizePixel=0,TextSize=11,Visible=not(f.IsMobile and v and v.Type=="Toggle"),LayoutOrder=500,ZIndex=4},P),{BackgroundColor3="LensTint",TextColor3="TextPrimary",FontFace=a2.Bold.FontFace})
aS(C)
ab(C,7)
D=d(a("UIStroke",{ApplyStrokeMode=Enum.ApplyStrokeMode.Border,Transparency=.55},C),{Color="Rim"})
ac.Bind(C,J)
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
f:SafeCallback(B.Callback,Q)
f:SafeCallback(B.Clicked,Q)
f:UpdateKeybindFrame()end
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
f:SafeCallback(B.ChangedCallback,B.Value)
f:SafeCallback(B.Changed,B.Value)
f:UpdateKeybindFrame()end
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
if at:GetFocusedTextBox()then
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
f:GiveSignal(at.InputBegan:Connect(function(Q)
local R=l(Q)
if not R then
return end
for S,T in ipairs(table.clone(i))do
if T.Value==R or T._listening()then
task.spawn(T._began,R,Q)end end end))
f:GiveSignal(at.InputEnded:Connect(function(Q)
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
table.insert(i,B)
f:UpdateKeybindFrame()
if w then
f.Options[w]=B end
return B end end
local b5
do
local i=232
local j=i-24
local k=143
local l=16
function b5()
local m={}
for n=0,6 do
table.insert(m,ColorSequenceKeypoint.new(n/6,Color3.fromHSV(n/6,1,1)))end
return ColorSequence.new(m)end
local function m(n)
local o=bT(n,14,4,6)
o.Size,o.Position=UDim2.fromOffset(8,14),UDim2.fromScale(0,.5)
return o end
local function n(o,p)
o.InputBegan:Connect(function(q)
if not aw(q)then
return end
local function r(s)
local t,u=o.AbsolutePosition,o.AbsoluteSize
p(math.clamp((s.X-t.X)/math.max(1,u.X),0,1),math.clamp((s.Y-t.Y)/math.max(1,u.Y),0,1))end
r(q.Position)
aB(q,r)end)end
bm.ColorPicker=function(o,p,q,r,s)
s=s or{}
local t=o.W
local u=o:Control{Type="ColorPicker",Value=s.Default or Color3.new(1,1,1),Transparency=s.Transparency,Title=s.Title or(q and q.Text)or tostring(r),Callback=s.Callback,Changed=nil}
local v,w,x=u.Value:ToHSV()
local y,z,A
o:Mount(function()
y=a("TextButton",{Name="ColorOrb",Text="",AutoButtonColor=false,BackgroundTransparency=1,Size=UDim2.fromOffset(22,22),LayoutOrder=600,ZIndex=4},p())
z=a("Frame",{AnchorPoint=Vector2.new(.5,.5),Position=UDim2.fromScale(.5,.5),Size=UDim2.fromOffset(18,18),BackgroundColor3=u.Value,BorderSizePixel=0,ZIndex=4},y)
ab(z,6)
d(a("UIStroke",{Thickness=1.5,Transparency=.35},z),{Color="Rim"})
a("UIGradient",{Rotation=90,Color=ColorSequence.new(Color3.new(1,1,1),Color3.fromRGB(214,214,222))},z)
local B=a("UIScale",{Scale=1},z)
y.MouseEnter:Connect(function()
h(B,g.Enter,{Scale=1.12})end)
y.MouseLeave:Connect(function()
h(B,g.Leave,{Scale=1})end)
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
B.Cursor.Position=UDim2.fromScale(w,1-x)
B.HueThumb.Position=UDim2.new(v,7-14*v,.5,0)
B.Preview.BackgroundColor3=u.Value
if B.AlphaThumb then
B.AlphaThumb.Position=UDim2.new(u.Transparency or 0,7-14*(u.Transparency or 0),.5,0)
B.AlphaGradient.Color=ColorSequence.new(u.Value)end
if not B.Hex:IsFocused()then
B.Hex.Text="#"..u.Value:ToHex():upper()end end
local function D()
u.Value=Color3.fromHSV(v,w,x)
C()
f:SafeCallback(u.Callback,u.Value)
f:SafeCallback(u.Changed,u.Value)end
function A()
o.Host:Build()
local E=u.Transparency~=nil
local F=12+18+8+k+12+l+(E and l+8 or 0)+12+30+12
local G=a("Frame",{Name="ColorPanel",Size=UDim2.fromOffset(i,0),ClipsDescendants=true},nil)
by(G,12,30)
t:PlacePopup(G,y,8,F)
d(ad(G,{Text=u.Title,TextSize=12,Position=UDim2.fromOffset(12,12),Size=UDim2.new(1,-42,0,18),ZIndex=2}),{TextColor3="TextPrimary"})
c2(G,t)
local H=38
local I=a("Frame",{Position=UDim2.fromOffset(12,H),Size=UDim2.fromOffset(j,k),BorderSizePixel=0,ZIndex=2},G)
ab(I,8)
local J=a("Frame",{Size=UDim2.fromScale(1,1),BackgroundColor3=Color3.new(1,1,1),BorderSizePixel=0,ZIndex=3},I)
ab(J,8)
a("UIGradient",{Transparency=NumberSequence.new(0,1)},J)
local K=a("Frame",{Size=UDim2.fromScale(1,1),BackgroundColor3=Color3.new(0,0,0),BorderSizePixel=0,ZIndex=4},I)
ab(K,8)
a("UIGradient",{Rotation=90,Transparency=NumberSequence.new(1,0)},K)
b.Cells(I,16,11,5,8)
local L=a("Frame",{AnchorPoint=Vector2.new(.5,.5),Size=UDim2.fromOffset(20,20),BorderSizePixel=0,ZIndex=6},I)
ab(L,7)
a("UIStroke",{Color=Color3.new(1,1,1),Thickness=3},L)
H+=k+12
local M=a("Frame",{Position=UDim2.fromOffset(12,H),Size=UDim2.fromOffset(j,l),BackgroundColor3=Color3.new(1,1,1),BorderSizePixel=0,ZIndex=2},G)
ab(M,7)
a("UIGradient",{Color=b5()},M)
b.Cells(M,26,2,3,7)
local N=m(M)
H+=l+8
local O,P
if E then
local Q=a("Frame",{Position=UDim2.fromOffset(12,H),Size=UDim2.fromOffset(j,l),ZIndex=2},G)
aW(Q,7)
local R=a("Frame",{Size=UDim2.fromScale(1,1),BackgroundColor3=Color3.new(1,1,1),BorderSizePixel=0,ZIndex=3},Q)
ab(R,7)
P=a("UIGradient",{Color=ColorSequence.new(u.Value),Transparency=NumberSequence.new(0,1)},R)
b.Cells(R,26,2,4,7)
O=m(Q)
n(Q,function(S)
u.Transparency=S
D()end)
H+=l+8 end
H+=4
local Q=a("Frame",{Position=UDim2.fromOffset(12,H+2),Size=UDim2.fromOffset(26,26),BackgroundColor3=u.Value,BorderSizePixel=0,ZIndex=2},G)
ab(Q,8)
d(a("UIStroke",{Transparency=.4},Q),{Color="Rim"})
local R=a("Frame",{Position=UDim2.fromOffset(46,H),Size=UDim2.fromOffset(j-34,30),ZIndex=2},G)
aW(R,8)
local S=d(a("TextBox",{BackgroundTransparency=1,Position=UDim2.fromOffset(10,0),Size=UDim2.new(1,-20,1,0),FontFace=bp,TextSize=13,TextXAlignment=Enum.TextXAlignment.Left,ClearTextOnFocus=false,ZIndex=3},R),{TextColor3="TextPrimary"})
S.FocusLost:Connect(function()
local T,U=pcall(Color3.fromHex,(S.Text:gsub("#","")))
if T and U then
v,w,x=U:ToHSV()
D()else
C()end end)
B={Field=I,Cursor=L,HueThumb=N,Preview=Q,AlphaThumb=O,AlphaGradient=P,Hex=S}
n(I,function(T,U)
w,x=T,1-U
D()end)
n(M,function(T)
v=T
D()end)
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
f.Options[r]=u end
return u end end
local aA,a7,aO,aJ
do
local i=aI*bC+26
local j=4
local k=1.2
local l={success={"check","Accent"},warning={"triangle-alert","Warning"},error={"circle-x","Danger"},info={"info","Accent"}}
aO,aJ={},{}
local function m()
if aA and aA.Parent then
return aA end
local n=f.ScreenGui
if not n then
if a7 and a7.Parent then
n=a7 else
n=a("ScreenGui",{Name="FishyUINotifications",ResetOnSpawn=false,IgnoreGuiInset=true,DisplayOrder=1001},nil)
bP(n)
a7=n end end
aA=a("Frame",{Name="Notifications",BackgroundTransparency=1,ZIndex=300},n)
a("UIListLayout",{Padding=UDim.new(0,8),SortOrder=Enum.SortOrder.LayoutOrder},aA)
return aA end
local function n()
local o=f.IsMobile and f.Window and f.Window._W
if not(o and o.Shape=="side"and o.Holder.Visible and not o.Customizing)then
return nil end
local p,q=o.Holder.AbsolutePosition.X+o.Holder.AbsoluteSize.X,o.Holder.AbsolutePosition.Y-f.ScreenGui.AbsolutePosition.Y
return p>i+120 and p<f.ScreenGui.AbsolutePosition.X+aG().X+40 and q<aG().Y/2 and o or nil end
local function o()
local p=f.IsMobile and f.Window and f.Window._W
if p and p.Shape=="side"and p.Holder.Visible and not p.Customizing then
return 1 end
return p and p.Shape=="up"and p.Holder.Visible and 2 or j end
local function p(q)
local r=n()
if r then
local s=r.Holder.AbsolutePosition-f.ScreenGui.AbsolutePosition
q.AnchorPoint,q.Size=Vector2.new(1,0),UDim2.new(0,i,1,-8)
q.Position=UDim2.fromOffset(s.X+r.Holder.AbsoluteSize.X-e.HeaderReserve*r.Scale.Scale-4,s.Y+5)
q.UIListLayout.VerticalAlignment=Enum.VerticalAlignment.Top
return.5,true end
local s=if f.NotifySide=="Left"then 0 else 1
local t=not f.IsMobile
if not t then
s=.5 end
local u=f.Window and f.Window._W
local v=if t and u and u.PillBeside(s==0 and ay or aM,330)then 60 else 16
q.AnchorPoint=Vector2.new(s,t and 1 or 0)
q.Size=UDim2.new(0,i,1,t and-32 or-(a8:GetGuiInset().Y+20))
q.Position=UDim2.new(s,v*(1-2*s),t and 1 or 0,t and-16 or a8:GetGuiInset().Y+4)
q.UIListLayout.VerticalAlignment=t and Enum.VerticalAlignment.Bottom or Enum.VerticalAlignment.Top
return s end
local function q()
local r=aO[1]
for s,t in ipairs(aO)do
if t._lifetime<=60 then
r=t
break end end
if r and r._hurry then
r._hurry()end end
local r=0
local function s(t,u,v,w)
local x=m()
local y,z=p(x)
local A=y==.5 and UDim2.fromOffset(0,-160)or UDim2.fromOffset((y*2-1)*(i+40),0)
local B=l[tostring(u.Type):lower()]
local C=if B and B[2]~="Accent"then c[B[2]]else aU()
local D,E=u.Title and u.Title~="",u.Description and u.Description~=""
r+=1
local F=a("Frame",{Name="Toast",BackgroundTransparency=1,Size=UDim2.new(1,0,0,0),LayoutOrder=r},x)
local G=a("TextButton",{Text="",AutoButtonColor=false,Size=UDim2.new(1,0,0,0),AutomaticSize=Enum.AutomaticSize.Y,Position=A,BackgroundColor3=Color3.new(1,1,1),BorderSizePixel=0,ZIndex=2},F)
ab(G,14)
a("UIGradient",{Rotation=90,Color=bx()},G)
a("UIStroke",{ApplyStrokeMode=Enum.ApplyStrokeMode.Border,Color=c.Rim,Transparency=bd()},G)
bv(G,14,.8,3)
local H=aC(G,u.Icon,nil,19,5)or aC(G,B and B[1],not B and tostring(D and u.Title or u.Description)or nil,19,5)or aC(G,"bell",nil,19,5)
if H then
local I=a("Frame",{Name="Plate",Position=UDim2.fromOffset(z and 8 or 13,z and 6 or 13),Size=UDim2.fromOffset(z and 28 or 36,z and 28 or 36),BackgroundColor3=C,BackgroundTransparency=.82,BorderSizePixel=0,ZIndex=4},G)
ab(I,z and 8 or 10)
H.Position,H.ImageColor3,H.Parent=UDim2.fromScale(.5,.5),C,I end
local I=a("Frame",{Name="Body",BackgroundTransparency=1,Size=UDim2.new(1,0,0,0),AutomaticSize=Enum.AutomaticSize.Y,ZIndex=3},G)
a("UIPadding",{PaddingTop=UDim.new(0,if z then(D and 4 or 12)elseif D then 13 else 22),PaddingBottom=UDim.new(0,if z then(D and 11 or 18)elseif D then 22 else 32),PaddingLeft=UDim.new(0,if not H then 14 elseif z then 46 else 60),PaddingRight=UDim.new(0,14)},I)
a("UIListLayout",{Padding=UDim.new(0,1),SortOrder=Enum.SortOrder.LayoutOrder},I)
if D then
ad(I,{Text=u.Title,TextSize=z and 13 or 14,TextColor3=c.TextPrimary,Size=UDim2.new(1,0,0,if E then(z and 16 or 18)elseif z then 32 else 36),LayoutOrder=1,ZIndex=3})end
if E then
ad(I,{Text=u.Description,FontFace=ag,TextSize=z and 12 or 13,RichText=true,TextColor3=c.TextSecondary,TextWrapped=true,TextTruncate=Enum.TextTruncate.None,TextYAlignment=Enum.TextYAlignment.Top,Size=UDim2.new(1,0,0,0),AutomaticSize=Enum.AutomaticSize.Y,LayoutOrder=2,ZIndex=3})end
local J,K=cv(G,C,4)
J.AnchorPoint,J.Position=Vector2.new(0,1),UDim2.new(0,13,1,z and-4 or-9)
local L=false
local M,N=os.clock(),false
local O,P,Q=aI,math.clamp(v/aI,0,86400),nil
w._lifetime=v
table.insert(aO,w)
function w:Destroy()
if L then
return end
L=true
local R=table.find(aO,w)
if R then
table.remove(aO,R)end
if Q then
pcall(task.cancel,Q)end
h(G,g.Leave,{Position=A})
task.delay(.22,function()
h(F,g.Move,{Size=UDim2.new(1,0,0,0)})
local S=table.remove(aJ,1)
if S then
S()end
if#aJ>0 then
q()end
task.delay(g.Move.Time,function()
F:Destroy()end)end)end
task.defer(function()
if L then
return end
local R=G.AbsoluteSize.Y
h(F,g.Move,{Size=UDim2.new(1,0,0,R)})
h(G,g.Move,{Position=UDim2.fromOffset(0,0)})
local function S()
Q=task.delay(P,function()
O-=1
K(math.max(0,O))
if O<=0 then
Q=nil
w:Destroy()else
S()end end)end
if not N then
S()end
G.MouseEnter:Connect(function()
N=true
if Q then
pcall(task.cancel,Q)end end)
G.MouseLeave:Connect(function()
if N and not L then
S()end
N=false end)
w._hurry=function()
if L or N then
return end
if Q then
pcall(task.cancel,Q)end
P=math.min(P,math.max(.05,k-(os.clock()-M))/O)
S()end
if#aJ>0 then
q()end end)
G.MouseButton1Click:Connect(function()
w:Destroy()end)end
function f:Notify(t,u)
if typeof(t)~="table"then
t={Title="",Description=tostring(t),Time=u}end
local v=tonumber(t.Time or u)or 4
self:Log(t.Title~=nil and t.Title~=""and t.Title or t.Description)
local w={}
if#aO<o()and#aJ==0 then
s(self,t,v,w)
return w end
local function x()
s(self,t,v,w)end
table.insert(aJ,x)
function w:Destroy()
local y=table.find(aJ,x)
if y then
table.remove(aJ,y)end end
q()
return w end
function f:SetNotifySide(t)
self.NotifySide=t
if aA and aA.Parent then
p(aA)end end end
local bE,b6,am=420,16,14
local aZ=24
local cy,b7
do
local i,j=Color3.new(1,1,1),Color3.new()
local function k(l,m,n,o)
l.InputBegan:Connect(function(p)
if not aw(p)then
return end
local function q(r)
local s,t=l.AbsolutePosition,l.AbsoluteSize
return math.clamp((r.X-s.X)/math.max(1,t.X),0,1),math.clamp((r.Y-s.Y)/math.max(1,t.Y),0,1)end
if m(q(p.Position))==false then
return end
aB(p,function(r)
n(q(r))end,o)end)end
local l,m,n=.88,.85,(aZ-1)/aZ
local function o(p,q)
if p>=n then
return Color3.new(1-q,1-q,1-q)end
local r=math.clamp(p/n,0,.9999)
if q<.5 then
return Color3.fromHSV(r,1-l*(1-2*q),1)end
return Color3.fromHSV(r,1,1-m*(2*q-1))end
local function p(q)
local r,s,t=q:ToHSV()
if s<.06 then
return n+.5/aZ,1-t end
local u=if t>.97 then(1-(1-s)/l)/2 else.5+(1-t)/m/2
return r*n,math.clamp(u,0,1)end
function b7(q,r,s,t,u,v,w,x,y)
local z=t/aZ
local A=a("Frame",{Name="ColorField",Position=UDim2.fromOffset(r,s),Size=UDim2.fromOffset(t,math.floor(z*u+.5)),BackgroundColor3=i,BorderSizePixel=0,ZIndex=v},q)
a("UIGradient",{Color=b5()},A)
local function B(C,D,E,F,G,H,I)
local J=a("Frame",{Name=C,BackgroundColor3=D,Position=E,Size=F,BorderSizePixel=0,ZIndex=G},A)
a("UIGradient",{Rotation=90,Transparency=H,Color=I},J)
return J end
B("Tint",i,UDim2.new(),UDim2.fromScale(1,.5),v+1,NumberSequence.new(1-l,1),bK)
B("Shade",j,UDim2.fromScale(0,.5),UDim2.fromScale(1,.5),v+1,NumberSequence.new(1,1-m),bK)
B("Greys",i,UDim2.fromScale(n,0),UDim2.fromScale(1-n,1),v+2,NumberSequence.new(0),ColorSequence.new(i,j))
b.Cells(A,aZ,u,v+3)
A.Active=true
k(A,function(C,D)
return w(o(C,D),C,D)end,function(C,D)
x(o(C,D),C,D)end,y)
return A end
local q={Switch="Toggles",Checkbox="Toggles",Tube="Sliders",Field="Fields",Segments="Fields",Keycap="Fields",SidePlate="Sidebar",Indicator="Tabs",Lens="Tabs",LightLeak="Accent",Bead="Accent",Icon="Icons",Title="Titles",Label="Text",Value="Titles",Brand="Small",Footer="Small",Button="Buttons",Knob="Knobs"}
local function r(s)
local t=s.Name
if t=="Button"and s.Parent.Name~="Buttons"then
return nil end
if t=="Knob"and s.Parent.Name~="Switch"and s.Parent.Name~="Tube"then
return nil end
if t:sub(1,9)=="Groupbox_"or t=="Tabbox"then
return"Cards"end
return q[t]end
local function s(t,u)
for v,w in ipairs(t:GetChildren())do
if w:IsA"GuiObject"and w.Visible then
local x=r(w)
if x then
u(w,x)end
s(w,u)end end end
local function t(u,v)
local w,x=u.AbsolutePosition,u.AbsoluteSize
return v.X>=w.X and v.Y>=w.Y and v.X<=w.X+x.X and v.Y<=w.Y+x.Y end
local function u(v,w)
local x,y=v.AbsolutePosition,v.AbsoluteSize
local z,A,B,C=x.X,x.Y,x.X+y.X,x.Y+y.Y
local D=v.Parent
while D do
if D.ClipsDescendants then
local E,F=D.AbsolutePosition,D.AbsoluteSize
z,A=math.max(z,E.X),math.max(A,E.Y)
B,C=math.min(B,E.X+F.X),math.min(C,E.Y+F.Y)end
if D==w then
break end
D=D.Parent end
return z,A,B,C end
local function v(w)
local function x(y)
return{{color=y,position=0}}end
local function y(z,A)
return{{color=z,position=0},{color=A,position=1}}end
if w=="Window"then
local z=bF().Keypoints
return y(z[1].Value,z[#z].Value)elseif w=="Popups"then
return y(c.PaneTop,c.PaneBottom)elseif w=="Accent"or w=="Toggles"or w=="Sliders"then
local z=aL().Keypoints
return y(z[1].Value,z[#z].Value)end
return x(c[({Sidebar="Deep",Cards="Deep",Buttons="LensTint",Fields="Field",Tabs="LensTint",Titles="TextPrimary",Text="TextSecondary",Small="TextMuted",Icons="Glyph",Knobs="Knob",Borders="Rim",Edge="EdgeMid",Shadow="Shadow"})[w]])end
local w={[0]="Right",[45]="Down right",[90]="Down",[135]="Down left",[180]="Left",[225]="Up left",[270]="Up",[315]="Up right"}
local x={{Name="Paint",Icon="palette"},{Name="Glass",Icon="sparkles"},{Name="Shape",Icon="hexagon"},{Name="Fonts"},{Name="Looks",Icon="user"}}
local function y()
local z,A=c.PaneMid:Lerp(c.Deep,c.CardFill),c.Accent
for B=1,20 do
if b.Contrast(A,z)>=4 then
break end
A=A:Lerp(c.TextPrimary,.12)end
return A end
function b.Hairline(z)
return d(a("UIStroke",{Transparency=.72,ApplyStrokeMode=Enum.ApplyStrokeMode.Border},z),{Color="Glyph"})end
function b.RingColor(z)
return b.Luminance(z)>.8 and Color3.fromRGB(52,52,60)or i end
local function z(A,B,C,D,E)
local F=a6(B,"")
if not F then
return nil end
return d(a("ImageLabel",{Name="Glyph",AnchorPoint=Vector2.new(.5,.5),BackgroundTransparency=1,Image=aH(),ImageRectOffset=F,ImageRectSize=Vector2.new(ar,ar),Size=UDim2.fromOffset(C,C),ZIndex=D},A),{ImageColor3=E})end
function cy(A)
local B,C,D,E=A.ScreenGui,A.Holder,A.Scale,A.Window
local F,G=1,"Window"
function A.OpenCustomize(H,I)
if A.Customizing then
if H then
A.Customizing.Show(H,I)end
return end
if not C.Visible or f.Unloaded then
return end
A:ClosePopup()
A:HideTooltip()
local J=A.CustomizeHome or C.Position
A.CustomizeHome=J
local K={}
local L,M,N,O,P,Q
local R
local S=false
local T={}
local U,V
local function W(X)
local Y,Z=b.Resolve(b.Current)
b.Painted=Z
for _,cz in pairs(Y)do
c[_]=cz end
ba(true,false,X)
if M then
M()end end
local X
local function Y()
if O then
return end
O=aP.Heartbeat:Connect(function()
O:Disconnect()
O=nil
if S then
return end
X=X or ch(E)
W(X())end)end
local function Z(_)
if _ and _==Q and P then
return end
Q=_
table.insert(K,b.Copy(b.Current))
if#K>40 then
table.remove(K,1)end end
local function _()
if O then
O:Disconnect()
O=nil end
if bA()then
ac.Apply()end
X=nil
W()
local cz=K[#K]
if cz and b.Encode(cz)==b.Encode(b.Current)then
table.remove(K)
Q=nil
return end
b.Current.mine,b.Current.name=true,nil
f.Theme=b.DEFAULT_NAME
bL()
f:UpdateKeybindFrame()
P={}
local cA=P
task.delay(.5,function()
if P~=cA then
return end
P=nil
b.Save()end)end
local function cz(cA)
Q=nil
f:_showLook(cA,.3)
if M then
M(true)end
b.Save()end
local cA=a("Frame",{Name="Customize",AnchorPoint=Vector2.new(.5,.5),BackgroundTransparency=1,ZIndex=1},B)
local c7=a("UIScale",{Scale=1},cA)
a3(cA,22,"ShadowTransparency",0)
local c8=a("Frame",{Name="Body",Size=UDim2.fromScale(1,1),Active=true,ClipsDescendants=true,ZIndex=1},cA)
local c9=bQ(c8,f.CornerRadius,50,true)
local da=a("Frame",{Name="Sheen",Size=UDim2.new(1,0,.55,0),BackgroundColor3=i,BorderSizePixel=0,ZIndex=2},c8)
local db=ab(da,f.CornerRadius)
d(a("UIGradient",{Rotation=90},da),{Transparency=cb})
local dc=setmetatable({Scale=c7,Holder=cA,PinControl=false},{__index=A})
function dc:ShowTooltip()end
function dc:HideTooltip()end
local function dd(de,df,dg,dh,di,dj,dk,dl)
dl=dl or{}
return d(ad(de,{Text=df,TextSize=dg,FontFace=dl.Bold and a_ or ag,TextXAlignment=dl.Align or Enum.TextXAlignment.Left,Position=UDim2.fromOffset(dh,di),Size=UDim2.fromOffset(dj,dl.Height or 18),ZIndex=dl.Z or 8},true),{TextColor3=dk})end
local function de(df,dg,dh,di,dj,dk,dl,dm,dn)
dn=dn or{}
local dp=dn.Medium and"Medium"or"Bold"
local dq=d(a("TextButton",{Name="Link",Text=dg,TextSize=dh,AutoButtonColor=false,BackgroundTransparency=1,TextXAlignment=dn.Align or Enum.TextXAlignment.Left,TextTransparency=.08,Position=UDim2.fromOffset(di,dj),Size=UDim2.fromOffset(dk,dn.Height or 28),ZIndex=9},df),{TextColor3=dl,FontFace=function()
return ai[dp]end})
dq.MouseEnter:Connect(function()
h(dq,g.Hover,{TextTransparency=0})end)
dq.MouseLeave:Connect(function()
h(dq,g.Leave,{TextTransparency=.08})end)
dq.MouseButton1Click:Connect(function()
ae"Press"
dm()end)
return dq end
local function df(dg,dh,di,dj,dk,dl,dm)
local dn=d(a("TextButton",{Name=dh,Text="",AutoButtonColor=false,BorderSizePixel=0,Position=UDim2.fromOffset(di,dj),Size=UDim2.fromOffset(dk,dl),ZIndex=8},dg),{BackgroundColor3=function()
return b.Button.Color{}end,BackgroundTransparency=function()
return b.Button.Clear{}end})
ac.Corner(dn,10,"ButtonCorner",9)
d(a("UIGradient",{},dn),aF("Buttons",90))
local dp=d(ac.Border(dn,b.Button.Rim{}),{Color="Rim"})
dn.MouseEnter:Connect(function()
h(dn,g.Hover,{BackgroundTransparency=b.Button.Clear{}-.08})
h(dp,g.Hover,{Transparency=.5})
ae"Hover"end)
dn.MouseLeave:Connect(function()
h(dn,g.Leave,{BackgroundTransparency=b.Button.Clear{}})
h(dp,g.Leave,{Transparency=b.Button.Rim{}})end)
dn.MouseButton1Click:Connect(function()
ae"Press"
dm()end)
return dn end
local function dg(dh,di,dj)
local dk=a("Frame",{Name="Card",Position=UDim2.fromOffset(am,di),Size=UDim2.new(1,-am*2,0,dj),ZIndex=3},dh)
bz(dk,e.CardRadius)
return dk end
local function dh(di,dj,dk,dl)
dk,dl=dk or 14,dl or 12
local dm=d(a("Frame",{Name="Mark",AnchorPoint=Vector2.new(0,.5),Position=UDim2.fromOffset(dk,dl+11),Size=UDim2.fromOffset(4,13),BorderSizePixel=0,ZIndex=8},di),{BackgroundColor3="Accent"})
ab(dm,2)
return dd(di,dj,15,dk+12,dl,150,"TextPrimary",{Bold=true,Height=22})end
local di=a("Frame",{Name="Head",BackgroundTransparency=1,Size=UDim2.new(1,0,0,0),ZIndex=5},c8)
local dj=a("Frame",{Name="Foot",BackgroundTransparency=1,AnchorPoint=Vector2.new(0,1),Position=UDim2.fromScale(0,1),Size=UDim2.new(1,0,0,56),ZIndex=5},c8)
local dk
local dl=a("TextButton",{Name="PaintCover",Text="",AutoButtonColor=false,BackgroundTransparency=1,Size=UDim2.fromScale(1,1),Visible=false,ZIndex=4},A.Overlay)
local dm=a("Frame",{Name="PaintRing",BackgroundTransparency=1,Visible=false,ZIndex=6},A.Overlay)
local dn=ab(dm,12)
local dp=d(a("UIStroke",{Thickness=2,Transparency=1},dm),{Color="TextPrimary"})
local dq,dr=false,0
local function ds()
dq=false
dr+=1
local dt=dr
h(dp,g.Exit,{Transparency=1})
task.delay(g.Exit.Time,function()
if dt==dr then
dm.Visible=false end end)end
local function dt(du)
R=du
if not du or N~=1 then
return ds()end
local dv=du==C
local dw,dx,dy=4,Vector2.zero,C.AbsoluteSize/D.Scale
if not dv then
local dz,dA,dB,dC=u(du,A.Main)
if dB<=dz or dC<=dA then
return ds()end
dw=math.min(dB-dz,dC-dA)>60*D.Scale and 2 or 5
dx,dy=A:ToLocal(Vector2.new(dz,dA)),Vector2.new(dB-dz,dC-dA)/D.Scale end
local dz={Position=UDim2.fromOffset(dx.X-dw,dx.Y-dw),Size=UDim2.fromOffset(dy.X+dw*2,dy.Y+dw*2)}
local dA=du:FindFirstChildOfClass"UICorner"
dn.CornerRadius=UDim.new(0,(dv and f.CornerRadius or dA and dA.CornerRadius.Offset or 6)+dw)
if dq then
return h(dm,g.Move,dz)end
dq=true
dr+=1
dm.Position,dm.Size,dm.Visible=dz.Position,dz.Size,true
h(dp,g.Hover,{Transparency=0})end
local function du(dv)
if dv=="Window"or dv=="Edge"or dv=="Shadow"or dv=="Borders"then
return C end
local dw,dx
s(A.Main,function(dy,dz)
if dz~=dv or math.min(dy.AbsoluteSize.X,dy.AbsoluteSize.Y)<3*D.Scale then
return end
local dA,dB,dC,dD=u(dy,A.Main)
local dE=math.max(0,dC-dA)*math.max(0,dD-dB)
if dE>0 and(not dw or dE>dx)then
dw,dx=dy,dE end end)
return dw end
local dv={}
local function dw(dx,dy,dz,dA)
local dB
k(dx,function(dC,dD)
dB=L
dB.ScrollingEnabled=false
return dy(dC,dD)end,dz,function()
dB.ScrollingEnabled=true
dA()end)end
local function dx(dy,dz,dA,dB,dC,dD,dE,dF)
local dG=a("Frame",{Name="Segments",Position=UDim2.fromOffset(dz,dA),Size=UDim2.fromOffset(dB,dC),ZIndex=4},dy)
aW(dG,8)
local dH=(dB-6)/#dD
local dI=a("Frame",{Name="Choice",BackgroundTransparency=1,Position=UDim2.fromOffset(3,3),Size=UDim2.fromOffset(dH,dC-6),ZIndex=5},dG)
aX(dI,6,5,false,true)
local dJ,dK={},1
for dL,dM in ipairs(dD)do
local dN=a("TextButton",{Name="Segment",Text="",AutoButtonColor=false,BackgroundTransparency=1,Position=UDim2.fromOffset(3+(dL-1)*dH,0),Size=UDim2.new(0,dH,1,0),ZIndex=8},dG)
dJ[dL]=dd(dN,dM,12,0,0,dH,function()
return dK==dL and c.TextPrimary or c.TextMuted end,{Align=Enum.TextXAlignment.Center,Height=dC})
if dE then
d(dJ[dL],{FontFace=function()
return dE(dL)end})end
dN.MouseButton1Click:Connect(function()
ae"Tab"
dF(dL)end)end
return dG,function(dL,dM)
dI.Visible=dL~=nil
dK=dL
for dN,dO in ipairs(dJ)do
dO.TextColor3=dK==dN and c.TextPrimary or c.TextMuted end
if not dL then
return end
local dN={Position=UDim2.fromOffset(3+(dL-1)*dH,3)}
if dM then
dI.Position=dN.Position else
h(dI,g.Move,dN)end end end
dv[1]=function(dy,dz)
local dA=dk.width-am*2
local dB=dA-28
local dC=dz<330
local dD=dC and 34 or 42
local dE=dD+(dC and 30 or 38)
local dF=dB/aZ
local dG,dH,dI=dC and 38 or 46,dC and 8 or 12,dC and 28 or 36
local dJ=dG+dH+dI+(dC and 30 or 36)
local dK=math.clamp(math.floor((dz-dE-8-dJ)/dF),4,14)
local dL=dg(dy,0,math.floor(dJ+dK*dF+.5))
dL.Active=true
local dM=dh(dL,"")
local dN={}
local dO=1
local dP=b.PartNamed[G]
local dQ=ao()
local function dR()
local dS=b.Current.paint[dP.Key]
return dS and dS.stops or v(dP.Key),dS end
local function dS()
local dT,dU=dR()
if not dU then
dU={stops=dT,angle=dP.Key=="Window"and 90 or(dP.Key=="Accent"or dP.Key=="Toggles"or dP.Key=="Sliders")and 0 or 90}
b.Current.paint[dP.Key]=dU end
return dU.stops,dU end
local function dT(dU)
local dV=#dR()
if dU==(dV>1)then
return end
Z()
local dW,dX=dS()
if dU then
local dY=dX.stops[1].color
local dZ,d_,d0=dY:ToHSV()
dX.stops=dN[dP.Key]or{{color=dY,position=0},{color=d_<.06 and dY:Lerp(d0>.5 and j or i,.4)or Color3.fromHSV((dZ+.11)%1,d_,d0),position=1}}
dX.stops[1].color=dY else
dN[dP.Key]=dX.stops
dX.stops={{color=dX.stops[dO].color,position=0}}end
dO=1
_()end
local dU,dV=dx(dL,14+dB-142,9,142,28,{"Solid","Gradient"},nil,function(dU)
dT(dU==2)end)
local dW
local dX,dY={},{}
local dZ
local function d_(d0,d1,d2)
local d3=dS()
d3[dO].color=d0
dZ={d1,d2}
Y()end
dW=b7(dL,14,dG,dB,dK,4,function(d0,d1,d2)
Z()
local d3=dW.AbsoluteSize
for d4,d5 in ipairs(dX)do
local d6,d7=(d5.Position.X.Scale-d1)*d3.X,(d5.Position.Y.Scale-d2)*d3.Y
if d4~=dO and d6*d6+d7*d7<(13*c7.Scale)^2 then
dO=d4
M()
return end end
ae"Press"
d_(d0,d1,d2)end,d_,function()
dZ=nil
_()end)
local d0=dG+math.floor(dK*dF+.5)+dH
local d1=a("Frame",{Name="Ramp",Position=UDim2.fromOffset(14,d0+(dI-26)/2),Size=UDim2.fromOffset(dB-dI-14,26),BackgroundColor3=i,BorderSizePixel=0,Active=true,ZIndex=4},dL)
ab(d1,9)
local d2=a("UIGradient",{},d1)
b.Hairline(d1)
local d3=a("TextButton",{Name="Direction",Text="",AutoButtonColor=false,Position=UDim2.fromOffset(14+dB-dI,d0),Size=UDim2.fromOffset(dI,dI),BackgroundColor3=i,BorderSizePixel=0,ZIndex=4},dL)
ab(d3,11)
local d4=a("UIGradient",{},d3)
b.Hairline(d3)
local d5=a("Frame",{Name="Arrow",BackgroundTransparency=1,AnchorPoint=Vector2.new(.5,.5),Position=UDim2.fromScale(.5,.5),Size=UDim2.fromOffset(18,18),ZIndex=5},d3)
local d6={}
for d7,d8 in ipairs{{9,9,16,0},{13.6,6.2,8,45},{13.6,11.8,8,-45}}do
d6[d7]=a("Frame",{AnchorPoint=Vector2.new(.5,.5),Position=UDim2.new(d8[1]/18,0,d8[2]/18,0),Size=UDim2.fromOffset(d8[3],2),Rotation=d8[4],BorderSizePixel=0,ZIndex=6},d5)end
d3.MouseButton1Click:Connect(function()
Z()
local d7,d8=dS()
d8.angle=(math.floor(d8.angle/45+.5)*45+45)%360
ae"Tick"
_()end)
k(d1,function(d7)
local d8=dR()
if#d8<2 then
return false end
local d9,ea=1,math.huge
for eb,ec in ipairs(d8)do
if math.abs(ec.position-d7)<ea then
d9,ea=eb,math.abs(ec.position-d7)end end
Z()
dO=d9
M()end,function(d7)
local d8=dS()
local d9=d8[dO]
if math.abs(d9.position-d7)<.012 then
return end
d9.position=math.clamp(d7,0,1)
table.sort(d8,function(ea,eb)
return ea.position<eb.position end)
dO=table.find(d8,d9)
Y()end,_)
local d7,d8,d9,ea,eb,ec
local ed=d0+dI+(dC and 1 or 4)
d7=d(a("TextBox",{Name="Hex",BackgroundTransparency=1,ClearTextOnFocus=false,Text="",TextSize=13,TextXAlignment=Enum.TextXAlignment.Left,Position=UDim2.fromOffset(14,ed),Size=UDim2.fromOffset(74,26),ZIndex=9},dL),{TextColor3="TextPrimary",FontFace=function()
return ai.Bold end})
d7.FocusLost:Connect(function()
if S or not d7.Parent or N~=1 then
return end
local ee=d7.Text:gsub("[#%s]","")
if#ee==3 then
ee=ee:gsub("%x","%0%0")end
if#ee==6 and not ee:find"%X"then
Z()
dS()[dO].color=Color3.fromHex(ee)
_()end
M()end)
d8=de(dL,"Add",13,98,ed,34,y,function()
local ee=#dR()
if ee>=b.MAX_STOPS then
return end
Z()
local ef=dS()
if ee==1 then
table.remove(K)
return dT(true)end
local eg,eh=.5,-1
for ei=1,#ef-1 do
local ej=ef[ei+1].position-ef[ei].position
if ej>eh then
eg,eh=(ef[ei+1].position+ef[ei].position)/2,ej end end
local ei={color=b.Sample(ef,eg),position=eg}
table.insert(ef,ei)
table.sort(ef,function(ej,ek)
return ej.position<ek.position end)
dO=table.find(ef,ei)
_()end,{Height=26})
d9=de(dL,"Flip",13,140,ed,34,y,function()
Z()
local ee=dS()
for ef,eg in ipairs(ee)do
eg.position=1-eg.position end
table.sort(ee,function(ef,eg)
return ef.position<eg.position end)
dO=#ee-dO+1
_()end,{Height=26})
ea=de(dL,"Remove",13,180,ed,56,y,function()
Z()
table.remove(dS(),dO)
dO=1
_()end,{Height=26})
eb=de(dL,"Reset",13,dB-138,ed,44,"TextMuted",function()
Z()
b.Current.paint[dP.Key],dN[dP.Key]=nil,nil
dO=1
_()end,{Height=26,Align=Enum.TextXAlignment.Right})
ec=dd(dL,"",12,dB-84,ed,98,"TextMuted",{Align=Enum.TextXAlignment.Right,Height=26})
local ee=dg(dy,dL.Size.Y.Offset+8,dE)
local ef=a("ScrollingFrame",{Name="Parts",BackgroundTransparency=1,BorderSizePixel=0,Size=UDim2.fromScale(1,1),CanvasSize=UDim2.fromOffset(#b.Parts*62+12,0),ScrollBarThickness=0,ScrollingDirection=Enum.ScrollingDirection.X,ZIndex=4},ee)
local eg=d(a("UIStroke",{Thickness=2.5,ApplyStrokeMode=Enum.ApplyStrokeMode.Border}),{Color="Accent"})
local eh,ei={},{}
local ej,ek
local function el(em,en)
dP,G,dO=b.PartNamed[em],em,1
dt(en or du(em))
M()
local eo=(dP.Index-1)*62
local ep,eq=ef.CanvasPosition.X,dA-80
if eo<ep or eo>ep+eq then
h(ef,g.Move,{CanvasPosition=Vector2.new(math.max(0,eo-eq/2),0)})end end
for em,en in ipairs(b.Parts)do
local eo=10+(em-1)*62
local ep=a("TextButton",{Name=en.Key,Text="",AutoButtonColor=false,BackgroundTransparency=1,Position=UDim2.fromOffset(eo,0),Size=UDim2.new(0,62,1,0),ZIndex=5},ef)
local eq=d(a("Frame",{Name="Dab",AnchorPoint=Vector2.new(.5,0),Position=UDim2.new(.5,0,0,dC and 7 or 10),Size=UDim2.fromOffset(dD,dD),BorderSizePixel=0,ZIndex=6},ep),{BackgroundColor3=function()
if en.Fill then
return i end
local eq=b.Painted[en.Key]
return eq and eq.Color or v(en.Key)[1].color end})
if en.Fill then
d(a("UIGradient",{},eq),{Color=function()
local er=b.Painted[en.Key]
return er and er.Sequence or b.Sequence(v(en.Key))end,Rotation=function()
local er=b.Painted[en.Key]
return er and er.Angle or 0 end})end
ab(eq,dD*.3)
local er=dd(ep,en.Name,11,0,(dC and 9 or 13)+dD,62,function()
return dP==en and c.TextPrimary or c.TextMuted end,{Align=Enum.TextXAlignment.Center,Height=16})
ep.MouseButton1Click:Connect(function()
ae"Press"
el(en.Key)end)
eh[en]={Dab=eq,Name=er,Line=b.Hairline(eq)}end
M=function()
local em,en=dR()
dO=math.clamp(dO,1,#em)
local eo=#em>1
local ep=dP.Fill==true
dQ(dM,"Text",dP.Name)
dQ(dU,"Visible",ep)
if ep and ej~=eo then
dV(eo and 2 or 1,ej==nil)
ej=eo end
local eq=b.Sequence(em)
d2.Color,d4.Color=eq,eq
local er=en and en.angle or 90
if not en and(dP.Key=="Accent"or dP.Key=="Toggles"or dP.Key=="Sliders")then
er=0 end
dQ(d4,"Rotation",er)
dQ(d5,"Rotation",er)
dQ(d3,"Visible",eo)
dQ(d1,"Size",UDim2.fromOffset(eo and dB-dI-14 or dB,26))
local es=b.Luminance(b.Sample(em,.5))>.45 and j or i
for et,eu in ipairs(d6)do
dQ(eu,"BackgroundColor3",es)end
for et=#dX,#em+1,-1 do
dX[et]:Destroy()
dY[et]:Destroy()
dX[et],dY[et],ei[et]=nil,nil,nil end
for et,eu in ipairs(em)do
if not dX[et]then
dX[et]=a("Frame",{Name="Knob",AnchorPoint=Vector2.new(.5,.5),BorderSizePixel=0,ZIndex=9},dW)
ab(dX[et],9)
a("UIStroke",{Thickness=3},dX[et])
dY[et]=a("Frame",{Name="Stop",AnchorPoint=Vector2.new(.5,.5),Size=UDim2.fromOffset(18,18),BorderSizePixel=0,ZIndex=6},d1)
ab(dY[et],6)
ei[et]=a("UIStroke",{},dY[et])end
local ev=et==dO
local ew,ex=p(eu.color)
if ev and dZ then
ew,ex=dZ[1],dZ[2]end
local ey,ez=dX[et],dY[et]
dQ(ey,"BackgroundColor3",eu.color)
dQ(ez,"BackgroundColor3",eu.color)
dQ(ei[et],"Color",b.RingColor(eu.color))
dQ(ey:FindFirstChildOfClass"UIStroke","Color",b.RingColor(eu.color))
dQ(ey,"Position",UDim2.fromScale(ew,ex))
dQ(ey,"Size",ev and UDim2.fromOffset(30,30)or UDim2.fromOffset(22,22))
dQ(ey,"ZIndex",ev and 10 or 9)
dQ(ez,"Position",UDim2.new(eu.position,13*(1-2*eu.position),.5,0))
dQ(ez,"ZIndex",ev and 7 or 6)
dQ(ei[et],"Thickness",ev and 3 or 1.5)
dQ(ez,"Visible",eo)end
if not d7:IsFocused()then
d7.Text="#"..em[dO].color:ToHex():upper()end
dQ(d8,"Visible",ep and#em<b.MAX_STOPS)
dQ(d9,"Visible",eo)
dQ(ea,"Visible",#em>2)
dQ(eb,"Visible",en~=nil)
dQ(ec,"Text",w[math.floor(er+.5)]or"")
dQ(ec,"Visible",eo)
if ek~=dP then
ek=dP
eg.Parent=eh[dP].Dab
for et,eu in pairs(eh)do
eu.Line.Enabled=dP~=et
eu.Name.TextColor3=dP==et and c.TextPrimary or c.TextMuted end end end
local function em(en)
if t(A.MinimizeButton,en)then
return f:Toggle(false)end
if t(A.CustomizeButton,en)then
return A.Customizing.Close()end
for eo,ep in ipairs(E.Tabs)do
if ep~=E.ActiveTab and t(ep.Button,en)and t(A.Sidebar,en)then
ep:Show()
task.delay(g.Move.Time,function()
if not S and N==1 then
dt(du(dP.Key))end end)
return end end
local eo,ep,eq
s(A.Main,function(er,es)
if es=="Knobs"then
return end
local et,eu,ev,ew=u(er,A.Main)
if en.X<et or en.Y<eu or en.X>ev or en.Y>ew then
return end
local ex=er.AbsoluteSize
local ey=ex.X*ex.Y
if not eo or ey<=eq then
eo,ep,eq=er,es,ey end end)
ae"Press"
el(ep or"Window",eo or C)end
local en=dl.InputBegan:Connect(function(en)
if aw(en)then
em(en.Position)end end)
table.insert(T,en)
dl.Visible=true
M()
task.defer(function()
if not S and N==1 then
dt(du(dP.Key))end end)
return function()
en:Disconnect()
dl.Visible=false end end
local function dy(dz)
local dA=b_(dc)
dA.Scope.hidden,dA.Attach,dA.Schedule=false,function()end,function()end
local dB=bn(dc,dA)
dB.Frame=dz
return dB end
local function dz(dA,dB,dC)
local dD=a("Frame",{Name="Card",Position=UDim2.fromOffset(am,0),Size=UDim2.new(1,-am*2,0,0),AutomaticSize=Enum.AutomaticSize.Y,ZIndex=3},dA)
bz(dD,e.CardRadius)
a("UIPadding",{PaddingTop=UDim.new(0,12),PaddingBottom=UDim.new(0,14),PaddingLeft=UDim.new(0,14),PaddingRight=UDim.new(0,14)},dD)
aY(dD,dC)
local dE=dy(dD)
local dF=a("Frame",{Name="Title",BackgroundTransparency=1,Size=UDim2.new(1,0,0,22),LayoutOrder=dE:NextOrder()},dD)
dh(dF,dB,0,0)
return dE end
local function dA(dB,dC,dD,dE,dF)
local dG=math.clamp(math.floor((dD-26-22-#dE*44-(dF and 30 or 0))/(#dE+(dF and 1 or 0))),10,16)
local dH=dz(dB,dC,dG)
local dI,dJ={},false
for dK,dL in ipairs(dE)do
local dM,dN=dL[1],b.Settings[dL[1]]
local dO=b.Setting(dM)or f.CornerRadius
dI[dM]=dH:AddSlider(nil,{Text=dL[2],Min=dN[1],Max=dN[2],Default=dO,Suffix=dL[3],Callback=function(dP)
if dJ or b.Current.set[dM]==dP then
return end
Z(dM)
b.Current.set[dM]=dP
if dL[4]then
if dM=="WindowCorner"then
E:SetCornerRadius(dP)end
ac.Apply()end
_()end})end
local dK=dF and dF(dH)
dH.Host:Build()
M=function(dL)
if not dL then
return end
dJ=true
for dM,dN in pairs(dI)do
dN:SetValue(b.Setting(dM)or f.CornerRadius)end
dJ=false
if dK then
dK()end end end
local function dB(dC,dD,dE)
local dF=false
local dG=dC:AddToggle(nil,{Text=dD,Default=not b.Current[dE],Callback=function(dG)
if dF then
return end
Z()
b.Current[dE]=not dG or nil
_()end})
return function()
dF=true
dG:SetValue(not b.Current[dE])
dF=false end end
dv[2]=function(dC,dD)
dA(dC,"Glass",dD,{{"Clear","See-through","%"},{"Cards","Card strength","%"},{"Edge","Edge light","%"},{"Shine","Shine","%"},{"Shadow","Shadow","%"},{"Popups","See-through popups","%"}})end
dv[3]=function(dC,dD)
dA(dC,"Shape",dD,{{"WindowCorner","Window corners"," px",true},{"CardCorner","Card corners"," px",true},{"ButtonCorner","Button corners"," px",true},{"SwitchCorner","Switch corners"," px",true},{"SliderHeight","Slider height"," px",true},{"Border","Border width"," px",true}},function(dE)
return dB(dE,"Moving pixels","still")end)end
local dC={"Titles","Text","Small"}
dv[4]=function(dD,dE)
local dF=dk.width-am*2
local dG=dF-28
local dH=true
local dI,dJ=4,6
local dK=math.floor((dG-(dI-1)*dJ)/dI)
local dL=42
local dM=math.ceil(#bj/dI)
local dN=dg(dD,0,40+dM*(dL+dJ)+6)
dh(dN,"Font")
local dO,dP={},{}
for dQ,dR in ipairs(bj)do
local dS=d(a("TextButton",{Name="Face",Text="",AutoButtonColor=false,BackgroundTransparency=.92,BorderSizePixel=0,Position=UDim2.fromOffset(14+(dQ-1)%dI*(dK+dJ),40+(dQ-1)//dI*(dL+dJ)),Size=UDim2.fromOffset(dK,dL),ZIndex=4},dN),{BackgroundColor3="LensTint"})
ac.Corner(dS,9,"ButtonCorner",9)
dO[dR.Name]=d(a("UIStroke",{ApplyStrokeMode=Enum.ApplyStrokeMode.Border},dS),{Color=function()
return f.FontFamily==dR.Name and c.Accent or c.Rim end})
dP[dQ]=dd(dS,"Aa",18,0,3,dK,"TextPrimary",{Align=Enum.TextXAlignment.Center,Height=22})
d(dP[dQ],{FontFace=function()
return bk(dR,math.min(900,b.Setting"Weight"+200))end})
local dT=dd(dS,dR.Name,dR.Label or 10,0,25,dK,"TextMuted",{Align=Enum.TextXAlignment.Center,Height=13})
d(dT,{FontFace=function()
return bk(dR,500)end})
dS.MouseEnter:Connect(function()
h(dS,g.Hover,{BackgroundTransparency=.84})end)
dS.MouseLeave:Connect(function()
h(dS,g.Leave,{BackgroundTransparency=.92})end)
dS.MouseButton1Click:Connect(function()
ae"Press"
Z()
b.Current.font=dR.Name
_()
M(true)end)end
local dQ=dg(dD,dN.Size.Y.Offset+8,82)
dd(dQ,"Boldness",13,14,12,74,"TextSecondary",{Height=28})
local dR,dS,dT
local function dU()
return b.Fonts[f.FontFamily]end
local function dV()
local dW=dU()
if dT~=dW.Weights then
dT=dW.Weights
if dR then
dR:Destroy()end
local dX={}
for dY,dZ in ipairs(dW.Weights)do
dX[dY]=#dW.Weights<=4 and bW[dZ]or"Aa"end
dR,dS=dx(dQ,90,11,dG-76,30,dX,function(dY)
return bk(dW,dW.Weights[dY])end,function(dY)
Z()
b.Current.set.Weight=dW.Weights[dY]
_()
M(true)end)end
local dX,dY=b.Setting"Weight",1
for dZ,d_ in ipairs(dW.Weights)do
if math.abs(d_-dX)<math.abs(dW.Weights[dY]-dX)then
dY=dZ end end
dS(dY)end
local function dW()
local dX=dU()
if dX.Learned then
return end
task.spawn(function()
if c6(dX)and dH and not S and dU()==dX then
dV()end end)end
dd(dQ,"Size",13,14,44,74,"TextSecondary",{Height=28})
local dX,dY=false,b.Settings.TextSize
local dZ=dy(a("Frame",{Name="Size",BackgroundTransparency=1,Position=UDim2.fromOffset(28,45),Size=UDim2.fromOffset(dG-14,28),ZIndex=4},dQ))
local d_=dZ:AddSlider(nil,{Text="",Min=dY[1],Max=dY[2],Default=b.Setting"TextSize",Suffix="%",Compact=true,Callback=function(d_)
if dX or b.Setting"TextSize"==d_ then
return end
Z"TextSize"
b.Current.set.TextSize=d_
ac.Apply()
_()end})
dZ.Host:Build()
local d0=dG/aZ
local d1=dN.Size.Y.Offset+82+16
local d2=math.clamp(math.floor((dE-d1-46-38)/d0),3,8)
local d3=dg(dD,d1,math.floor(46+d2*d0+.5)+38)
dh(d3,"Text color")
local d4=1
local d5={"All","Titles","Text","Small"}
local d6,d7=dx(d3,14+dG-206,9,206,28,d5,nil,function(d6)
d4=d6
M(true)end)
local d8,d9,ea
local function eb(ec,ed,ee)
ea={ed,ee}
for ef,eg in ipairs(dC)do
if d4==1 or d4==ef+1 then
b.Current.paint[eg]={stops={{color=ec,position=0}},angle=90}end end
Y()end
d8=b7(d3,14,46,dG,d2,4,function(ec,ed,ee)
dD.ScrollingEnabled=false
Z()
ae"Press"
eb(ec,ed,ee)end,eb,function()
dD.ScrollingEnabled=true
ea=nil
_()end)
d9=a("Frame",{Name="Knob",AnchorPoint=Vector2.new(.5,.5),Size=UDim2.fromOffset(24,24),BorderSizePixel=0,ZIndex=9},d8)
ab(d9,8)
local ec=a("UIStroke",{Thickness=3},d9)
local ed=46+math.floor(d2*d0+.5)+4
local ee=de(d3,"Reset",13,14+dG-44,ed,44,"TextMuted",function()
Z()
for ee,ef in ipairs(dC)do
if d4==1 or d4==ee+1 then
b.Current.paint[ef]=nil end end
_()end,{Height=30,Align=Enum.TextXAlignment.Right})
local ef=dy(a("Frame",{Name="Readable",BackgroundTransparency=1,Position=UDim2.fromOffset(14,ed),Size=UDim2.fromOffset(206,30),ZIndex=9},d3))
local eg=dB(ef,"Keep text readable","raw")
ef.Host:Build()
M=function(eh)
if eh then
dV()
dW()
for ei,ej in pairs(dO)do
local ek=f.FontFamily==ei
ej.Thickness,ej.Transparency=ek and 2 or 1,ek and 0 or.75
ej.Color=ek and c.Accent or c.Rim end
d7(d4)
dX=true
d_:SetValue(b.Setting"TextSize")
dX=false
eg()end
local ei=dC[d4==1 and 2 or d4-1]
local ej=b.Current.paint[ei]
local ek=ej and ej.stops[1].color or v(ei)[1].color
local el,em=p(ek)
if ea then
el,em=ea[1],ea[2]end
d9.Position,d9.BackgroundColor3=UDim2.fromScale(el,em),ek
ec.Color=b.RingColor(ek)
local en=false
for eo,ep in ipairs(dC)do
if(d4==1 or d4==eo+1)and b.Current.paint[ep]then
en=true end end
ee.Visible=en end
M(true)
return function()
dH=false end end
dv[5]=function(dD)
local dE=dk.width-am*2
local dF=math.floor((dE-12)/2)
local dG=math.floor(dF*.52)
local dH={}
local function dI(dJ,dK,dL)
local dM,dN=b.Resolve(dJ.look)
local dO=dK==0
local dP=dN.Accent and dN.Accent.Sequence or ColorSequence.new(dM.AccentDeep,dM.Accent)
local dQ=UDim2.fromOffset(am+dK%2*(dF+12),dL+dK//2*(dG+34))
local dR=a("TextButton",{Name="Look",Text="",AutoButtonColor=false,BackgroundColor3=i,BorderSizePixel=0,Position=dQ,Size=UDim2.fromOffset(dF,dG),ZIndex=4},dD)
ac.Corner(dR,12,"CardCorner",12)
local dS=a("UIGradient",{Rotation=dN.Window and dN.Window.Angle or 115,Color=dN.Window and dN.Window.Sequence or ColorSequence.new{ColorSequenceKeypoint.new(0,dM.PaneTop),ColorSequenceKeypoint.new(.5,dM.PaneMid),ColorSequenceKeypoint.new(1,dM.PaneBottom)}},dR)
if dO then
d(dS,{Color=bF,Rotation=aF("Window",115).Rotation})
d(a("UIStroke",{Thickness=2,ApplyStrokeMode=Enum.ApplyStrokeMode.Border},dR),{Color="Accent"})else
a("UIStroke",{Color=dM.Rim,Transparency=.6,ApplyStrokeMode=Enum.ApplyStrokeMode.Border},dR)end
local function dT(dU,dV,dW,dX,dY,dZ,d_)
local d0=a("Frame",{Position=UDim2.fromScale(dU,dV),Size=UDim2.fromScale(dW,dX),BackgroundColor3=dM[dY]or i,BackgroundTransparency=dZ,BorderSizePixel=0,ZIndex=5},dR)
if dO and dM[dY]then
d(d0,{BackgroundColor3=dY})end
if d_ then
ab(d0,d_)end
return d0 end
for dU=0,2 do
dT(.06,.14+dU*.17,.17,.08,dU==0 and"LensTint"or"Glyph",dU==0 and.4 or.7,3)end
local dU=dT(.29,.1,.65,.8,"Deep",.5,8)
if dO then
d(dU,{BackgroundColor3=function()
return b.Painted.Cards and b.Painted.Cards.Color or c.Deep end})elseif dN.Cards then
dU.BackgroundColor3=dN.Cards.Color end
for dV,dW in ipairs{{.34,.4},{.8,.1}}do
local dX=a("UIGradient",{Color=dP},dT(dW[1],.24,dW[2],.13,nil,0,4))
if dO then
d(dX,{Color=aL})end end
for dV=0,1 do
dT(.34,.5+dV*.16,.34-dV*.1,.06,"TextPrimary",.35,2)end
local dV=dd(dD,dJ.name,13,dQ.X.Offset+2,dQ.Y.Offset+dG+6,dF-62,"TextPrimary",{Bold=true})
table.insert(dH,dR)
table.insert(dH,dV)
if dO then
table.insert(dH,dd(dD,"In use",12,dQ.X.Offset+dF-62,dQ.Y.Offset+dG+6,60,y,{Align=Enum.TextXAlignment.Right}))else
dR.MouseButton1Click:Connect(function()
Z()
ae"Open"
local dW=b.Copy(dJ.look)
dW.name,dW.mine=dJ.name,true
cz(dW)end)
table.insert(dH,de(dD,"Delete",12,dQ.X.Offset+dF-62,dQ.Y.Offset+dG+2,60,"TextMuted",function()
local dW,dX=b.Find(dJ.name)
if dX then
table.remove(b.Saved,dX)end
b.Relist()
b.Save()
M(true)end,{Medium=true,Align=Enum.TextXAlignment.Right,Height=26}))end end
local dJ=dg(dD,0,136)
local dK=dE-28
local function dL(dM,dN,dO,dP,dQ)
local dR=d(a("TextBox",{Name=dN,BackgroundTransparency=1,ClearTextOnFocus=false,Text="",PlaceholderText=dO,TextSize=13,TextXAlignment=Enum.TextXAlignment.Left,ClipsDescendants=true,Position=UDim2.fromOffset(14,dM),Size=UDim2.fromOffset(dK-112,36),ZIndex=8},dJ),{TextColor3="TextPrimary",PlaceholderColor3="TextMuted",FontFace=function()
return ai.Medium end})
local dS
dS=de(dJ,dP,13,14+dK-108,dM,108,y,function()
dQ(dR,dS)end,{Align=Enum.TextXAlignment.Right,Height=36})
d(a("Frame",{Position=UDim2.fromOffset(14,dM+37),Size=UDim2.new(1,-28,0,1),BackgroundTransparency=.85,BorderSizePixel=0,Visible=dM<80,ZIndex=5},dJ),{BackgroundColor3="Rim"})
return dR,dS end
local dM,dN={},{}
local function dO(dP,dQ)
dM[dP]=dM[dP]or dP.Text
local dR={}
dN[dP],dP.Text=dR,dQ
task.delay(1.6,function()
if dN[dP]==dR and dP.Parent then
dP.Text=dM[dP]end end)end
dL(10,"NewName","Name this look","Save",function(dP,dQ)
local dR=b.Current.paint.Window
local dS=b.CleanName(dP.Text)
if dS==""then
dS=b.FreeName(dR and b.Describe(dR.stops)or"Look")elseif dS==b.DEFAULT_NAME or rawget(au,dS)then
dS=b.FreeName(dS)end
local dT=b.Find(dS)
if dT then
dT.look=b.Copy(b.Current)elseif#b.Saved>=24 then
return dO(dQ,"Full, delete one")else
table.insert(b.Saved,1,{name=dS,look=b.Copy(b.Current)})end
dP.Text=""
b.Relist()
b.Save()
M(true)
dO(dQ,"Saved")end)
dL(50,"MyCode","Share this look with a code","Copy my code",function(dP,dQ)
local dR=b.Encode(b.Current)
local dS=typeof(setclipboard)=="function"and setclipboard or typeof(toclipboard)=="function"and toclipboard
if dS and pcall(dS,dR)then
dO(dQ,"Copied")else
dP.Text=dR end end)
dL(90,"Paste","Paste a friend's code here","Use it",function(dP,dQ)
local dR=b.Decode(dP.Text)
if not dR then
return dO(dQ,"Not a code")end
Z()
dP.Text=""
dR.mine=true
cz(dR)
dO(dQ,"Done")end)
M=function(dP)
if not dP then
return end
for dQ,dR in ipairs(dH)do
dR:Destroy()end
table.clear(dH)
dI({name="Now",look=b.Current},0,146)
for dQ,dR in ipairs(b.Saved)do
dI(dR,dQ,146)end
dD.CanvasSize=UDim2.fromOffset(0,146+math.ceil((#b.Saved+1)/2)*(dG+34)+6)end
M(true)end
local dD,dE,dF=nil,{},nil
local function dG(dH,dI,dJ)
local dK=dH:FindFirstChild("Arrow",true)
for dL,dM in ipairs(dK and dK:GetChildren()or{})do
if dJ then
h(dM,dJ,{BackgroundTransparency=dI})else
dM.BackgroundTransparency=dI end end end
local function dH(dI,dJ,dK)
local dL=dI[dJ]
d(dI,{[dJ]=dK})
local dM=dI[dJ]
if dL==dM then
return end
dI[dJ]=dL
h(dI,g.Hover,{[dJ]=dM})end
function V(dI,dJ,dK)
if typeof(dI)=="string"then
for dL,dM in ipairs(x)do
if dM.Name==dI then
dI=dL end end end
if not x[dI]then
dI=1 end
if dJ and b.PartNamed[dJ]then
G=dJ end
if dI==1 then
A:ClosePopup()end
if dF then
dF()end
dF,M=nil,nil
local dL=N and dI<N and-1 or 1
local dM=0
if L then
local dN=L
if dK then
dN:Destroy()else
dN.Interactable,dN.ScrollingEnabled=false,false
dM=dN.Position.X.Scale
dG(dN,1,g.Press)
h(dN,g.Move,{Position=UDim2.new(-dL,0,0,dN.Position.Y.Offset)})
task.delay(g.Move.Time,function()
dN:Destroy()end)end end
N,F=dI,dI
dt(nil)
local dN=dk.header+dk.tabs+8
local dO=dk.height-dN-58
L=a("ScrollingFrame",{Name="Page",BackgroundTransparency=1,BorderSizePixel=0,Position=UDim2.fromOffset(0,dN),Size=UDim2.new(1,0,0,dO),CanvasSize=UDim2.new(),AutomaticCanvasSize=dI~=5 and Enum.AutomaticSize.Y or Enum.AutomaticSize.None,ScrollingDirection=Enum.ScrollingDirection.Y,ScrollingEnabled=dI~=1,ScrollBarThickness=dI~=1 and 3 or 0,ScrollBarImageTransparency=.5,ZIndex=5},c8)
d(L,{ScrollBarImageColor3="Glyph"})
dF=dv[dI](L,dO)
if not dK then
L.Position=UDim2.new(dM+dL,0,0,dN)
local dP=L
dG(dP,1)
task.delay(g.Move.Time*.7,function()
if dP.Parent then
dG(dP,0,g.Hover)end end)
h(L,g.Move,{Position=UDim2.fromOffset(0,dN)})end
for dP,dQ in ipairs(dE)do
local dR=dP==dI
if dQ.Icon then
dH(dQ.Icon,dQ.Icon:IsA"TextLabel"and"TextColor3"or"ImageColor3",dR and"Accent"or"Glyph")end
if dQ.Label then
dH(dQ.Label,"TextColor3",dR and"TextPrimary"or"TextMuted")end end
dD:SetTarget(am+(dI-1)*dD.length)
if dK then
dD:Snap()end end
local function dI()
di:ClearAllChildren()
dj:ClearAllChildren()
table.clear(dE)
local dJ=dk.kind=="side"
local function dK(dL,dM)
local dN=df(di,"Close",dL-15,dM-15,30,30,function()
A.Customizing.Close()end)
for dO,dP in ipairs{45,-45}do
local dQ=d(a("Frame",{AnchorPoint=Vector2.new(.5,.5),Position=UDim2.fromScale(.5,.5),Size=UDim2.fromOffset(13,2),Rotation=dP,BorderSizePixel=0,ZIndex=9},dN),{BackgroundColor3="TextPrimary"})
ab(dQ,1)end end
if dk.header>0 then
dd(di,"Customize",20,am+4,12,240,"TextPrimary",{Bold=true,Height=24})
dd(di,"Tap any part of your menu to paint it",12,am+4,36,320,"TextMuted",{Height=16})
dK(dk.width-am-15,29)elseif dJ then
dK(dk.width-am-15,27)end
local dL=dk.width-am*2-(dJ and 40 or 0)
local dM=dL/#x
local dN,dO=dk.header+(dk.header>0 and 0 or 8),dk.tabs-(dk.header>0 and 0 or 8)
local dP=a("Frame",{Name="Lens",BackgroundTransparency=1,Position=UDim2.fromOffset(am,dN),Size=UDim2.fromOffset(dM,dO),ZIndex=5},di)
local dQ=aX(dP,e.TabRadius,5,true,true)
dD=a4(dP,dQ,{Axis="X",Width=dM,MaxStretch=26,StretchPerSpeed=.04,Squash=3,PressX=4,PressY=2})
for dR,dS in ipairs(x)do
local dT=a("TextButton",{Name=dS.Name,Text="",AutoButtonColor=false,BackgroundTransparency=1,Position=UDim2.fromOffset(am+(dR-1)*dM,dN),Size=UDim2.fromOffset(dM,dO),ZIndex=8},di)
local dU={Icon=dS.Icon and z(dT,dS.Icon,19,9,"Glyph")}
if not dS.Icon then
dU.Icon=dd(dT,"Aa",16,0,0,40,"Glyph",{Align=Enum.TextXAlignment.Center,Bold=true,Height=20,Z=9})
dU.Icon.AnchorPoint=Vector2.new(.5,.5)end
if dU.Icon then
dU.Icon.Position=UDim2.new(.5,0,dJ and.5 or 0,dJ and 0 or 17)end
if not(dJ and dU.Icon)then
dU.Label=dd(dT,dS.Name,12,0,0,dM,"TextMuted",{Align=Enum.TextXAlignment.Center,Bold=true,Z=9})
dU.Label.Position=dU.Icon and UDim2.fromOffset(0,dO-21)or UDim2.new(0,0,.5,-9)end
dE[dR]=dU
dT.MouseButton1Down:Connect(function()
dD:SetPressed(true)end)
dT.MouseButton1Up:Connect(function()
dD:SetPressed(false)end)
dT.MouseLeave:Connect(function()
dD:SetPressed(false)end)
dT.MouseButton1Click:Connect(function()
if N==dR then
return end
ae"Tab"
V(dR)end)end
local function dR(dS,dT,dU,dV)
dd(df(dj,dS,am+dT,6,dU,38,dV),dS,13,0,0,dU,"TextPrimary",{Bold=true,Align=Enum.TextXAlignment.Center,Height=38,Z=9})end
dR("Undo",0,62,function()
local dS=table.remove(K)
if dS then
cz(dS)end end)
dR("Surprise me",70,110,function()
Z()
local dS=b.Copy(b.Current)
dS.name,dS.mine=nil,true
local dT,dU=math.random(),(math.random()<.5 and-1 or 1)*(.06+math.random()*.14)
local dV=math.random()<.2
local dW,dX=dV and.12+math.random()*.2 or.55+math.random()*.4,dV and.97 or.4+math.random()*.6
local dY=(dT+.42+math.random()*.2)%1
dS.paint={Window={angle=45*math.random(0,7),stops={{color=Color3.fromHSV(dT,dW,dX),position=0},{color=Color3.fromHSV((dT+dU)%1,dW,dX*.92),position=1}}},Accent={angle=0,stops={{color=Color3.fromHSV(dY,dV and.85 or.62,dV and.8 or 1),position=0},{color=Color3.fromHSV((dY+.07)%1,dV and.75 or.5,dV and.92 or 1),position=1}}}}
cz(dS)end)
local dS=math.min(124,dk.width-am*2-188)
local dT=d(a("TextButton",{Name="Done",Text="Done",TextSize=14,AutoButtonColor=false,BorderSizePixel=0,BackgroundColor3=i,AnchorPoint=Vector2.new(1,0),Position=UDim2.new(1,-am,0,6),Size=UDim2.fromOffset(dS,38),ZIndex=8},dj),{FontFace=function()
return ai.Bold end})
dT.Text=""
ac.Corner(dT,10,"ButtonCorner",9)
b.Hairline(dT)
d(a("UIGradient",{},dT),{Color=aL})
dd(dT,"Done",13,0,0,dS,aq,{Bold=true,Align=Enum.TextXAlignment.Center,Height=38,Z=9})
dT.MouseButton1Click:Connect(function()
ae"Close"
A.Customizing.Close()end)end
function U(dJ)
local dK,dL=aG(),cj()
local dM,dN=C.Size.X.Offset,C.Size.Y.Offset
local dO=math.clamp(dN,560,640)
local dP=math.min(1,dK.X*.96/(dM+b6+bE),dK.Y*e.ViewportFill/math.max(dN,dO))*f.DPIScale
local dQ=at.TouchEnabled and not at.KeyboardEnabled
local dR,dS,dT
if dP>=(dQ and.78 or.6)then
local dU=(dK.X-(dM+b6+bE)*dP)/2
dR={kind="wide",width=bE,height=dO,header=60,tabs=50,scale=dP,at=Vector2.new(dU+(dM+b6+bE/2)*dP,dK.Y/2)}
dS,dT=Vector2.new(dU+dM*dP/2,dK.Y/2),dP elseif dK.X>dK.Y then
local dU,dV=math.clamp(math.floor(dK.X*.45),300,400),math.min(dK.Y-24,560)
local dW,dX=dK.X-dU-36,dK.Y-dL-12
dR={kind="side",width=dU,height=dV,header=0,tabs=46,scale=1,at=Vector2.new(dK.X-12-dU/2,dK.Y/2)}
dT=math.min(dW/dM,dX/dN)
dS=Vector2.new(12+dW/2,dL+dX/2)else
local dU,dV=math.min(dK.X-16,460),math.clamp(math.floor(dK.Y*.56),380,520)
local dW=dK.Y-dL-dV-24
dR={kind="tall",width=dU,height=dV,header=0,tabs=58,scale=1,at=Vector2.new(dK.X/2,dK.Y-8-dV/2)}
dT=math.min((dK.X-20)/dM,dW/dN)
dS=Vector2.new(dK.X/2,dL+4+dW/2)end
local dU=not dk or dk.kind~=dR.kind or dk.width~=dR.width or dk.height~=dR.height
dk=dR
cA.Size=UDim2.fromOffset(dR.width,dR.height)
local dV={Position=UDim2.fromOffset(dS.X,dS.Y)}
if dJ then
C.Position,D.Scale=dV.Position,dT
cA.Position,c7.Scale=UDim2.fromOffset(dR.at.X,dR.at.Y),dR.scale else
h(C,g.Move,dV)
h(D,g.Move,{Scale=dT})
local dW=dR.kind=="tall"and Vector2.new(0,60)or Vector2.new(60,0)
cA.Position,c7.Scale=UDim2.fromOffset(dR.at.X+dW.X,dR.at.Y+dW.Y),dR.scale*.94
h(cA,g.Move,{Position=UDim2.fromOffset(dR.at.X,dR.at.Y)})
h(c7,g.Move,{Scale=dR.scale})end
if dU then
dI()
V(N or F,nil,true)end end
A.Customizing={Place=function(dJ)
U(dJ)
if R then
task.defer(function()
if not S then
dt(R)end end)end end,Show=V,Refresh=function()
if M then
M(true)end end,Corner=function(dJ)
c9.Corner.CornerRadius,db.CornerRadius=UDim.new(0,dJ),UDim.new(0,dJ)
c9.Specular.Size=UDim2.new(1,-dJ*4,0,1)
c9.Edge.SliceScale=math.max(dJ,1)/e.SliceBaseRadius end,Close=function(dJ)
if S then
return end
S=true
A.Customizing,M=nil,nil
if O then
O:Disconnect()
O=nil
W()end
if dF then
dF()end
for dK,dL in ipairs(T)do
dL:Disconnect()end
if P then
P=nil
b.Save()end
dl:Destroy()
dm:Destroy()
local dK=A:FitScale()
local dL=A.Phone and A.RestAt or A.KeepInReach(J,dK)
if dJ then
A.CustomizeHome=nil
h(C,g.Now,{Position=dL})
h(D,g.Now,{Scale=dK})
C.Position,D.Scale=dL,dK
cA:Destroy()
return end
task.delay(g.Move.Time,function()
if not A.Customizing then
A.CustomizeHome=nil end end)
A.GoingHome=h(C,g.Move,{Position=dL})
h(D,g.Move,{Scale=dK})
h(c7,g.Exit,{Scale=c7.Scale*.9})
h(cA,g.Exit,{Position=cA.Position+(dk.kind=="tall"and UDim2.fromOffset(0,dk.height+40)or UDim2.fromOffset(dk.width+60,0))})
task.delay(g.Exit.Time,function()
cA:Destroy()end)end}
N=x[H]and H or nil
if typeof(H)=="string"then
for dJ,dK in ipairs(x)do
if dK.Name==H then
N=dJ end end end
if I and b.PartNamed[I]then
G=I end
ae"Open"
U(false)
dm.Visible=false
task.delay(g.Move.Time,function()
if not S and N==1 then
dt(du(G))end end)end end end
local function c7(i,j)
local k=a6("palette","")
if k then
return d(a("ImageLabel",{Name="Glyph",AnchorPoint=Vector2.new(.5,.5),Position=UDim2.fromScale(.5,.5),Size=UDim2.fromOffset(17,17),BackgroundTransparency=1,Image=aH(),ImageRectOffset=k,ImageRectSize=Vector2.new(ar,ar),ZIndex=j},i),{ImageColor3="TextPrimary"})end
for l=-1,1 do
ab(d(a("Frame",{AnchorPoint=Vector2.new(.5,.5),Position=UDim2.new(.5,l*6,.5,l==0 and-3 or 2),Size=UDim2.fromOffset(5,5),BorderSizePixel=0,ZIndex=j},i),{BackgroundColor3=l==0 and"TextPrimary"or"Accent"}),3)end
return nil end
function f:OpenCustomize(i,j)
local k=self.Window and self.Window._W
if k and k.OpenCustomize then
k.OpenCustomize(i,j)end end
function f:CloseCustomize()
local i=self.Window and self.Window._W
if i and i.Customizing then
i.Customizing.Close()end end
function an:AddPalette(i,j)
j=j or{}
local k,l,m,n=self.W,self:NextOrder(),true,nil
local o=self:Control{Type="Palette",Text=j.Text or"Accent Gradient"}
self:Mount(function()
n=a("Frame",{Name="Palette",BackgroundTransparency=1,Size=UDim2.new(1,0,0,46),LayoutOrder=l,Visible=m})
d(ad(n,{Name="Label",Text=o.Text,FontFace=ag,TextSize=13,Size=UDim2.new(1,0,0,18)}),{TextColor3="TextSecondary"})
local p=a("TextButton",{Name="Ramp",Text="",AutoButtonColor=false,AnchorPoint=Vector2.new(0,1),Position=UDim2.new(0,0,1,0),Size=UDim2.new(1,0,0,20),BackgroundColor3=Color3.new(1,1,1),BorderSizePixel=0,ZIndex=2},n)
ac.Bind(a("UICorner",{},p),bD)
d(a("UIGradient",{},p),{Color=aL})
local q=d(ac.Border(p,.6),{Color="Rim"})
p.MouseEnter:Connect(function()
h(q,g.Hover,{Transparency=.25})
ae"Hover"end)
p.MouseLeave:Connect(function()
h(q,g.Leave,{Transparency=.6})end)
p.MouseButton1Click:Connect(function()
o:Open()end)
b1(k,p,function()
return j.Tooltip or"Change the accent"end)
n.Parent=self.Frame end)
function o:Open()
f:OpenCustomize("Paint","Accent")end
function o:SetVisible(p)
m=p
if n then
n.Visible=p end end
if i then
f.Options[i]=o end
return o end
local cz,cA
local c8={Title="",Footer="",Icon=nil,Position=UDim2.fromOffset(6,6),Size=UDim2.fromOffset(760,600),AutoShow=true,Center=true,AlwaysOnTop=false,CornerRadius=14,NotifySide="Right",ShowCustomCursor=true,ToggleKeybind=Enum.KeyCode.RightControl,Brand="Fishy Studios",Theme=nil,ThemeSelect=nil,Blur=false,Bubble=true,Satellites=false,BubbleText=nil}
function f:CreateWindow(i)
i=bM(c8,i)
self.CornerRadius=i.CornerRadius
self.NotifySide=i.NotifySide
self.ShowCustomCursor=i.ShowCustomCursor
self.ToggleKeybind=i.ToggleKeybind
c4()
bX()
local j=b.Load()
b.Relist()
if i.Theme and rawget(au,i.Theme)and not(j and j.mine)then
j={base=i.Theme,paint={},set={},name=i.Theme}
self.Theme=i.Theme end
if j then
b.Current=j
local k,l=b.Resolve(j)
b.Painted=l
for m,n in pairs(k)do
c[m]=n end end
bA()
i.OwnCornerRadius=i.CornerRadius
i.CornerRadius=b.Current.set.WindowCorner or i.CornerRadius
self.CornerRadius=i.CornerRadius
bL()
local k={AlwaysOnTop=i.AlwaysOnTop,Tabs={},ActiveTab=nil,OnTabOrderChanged=nil,OnThemeChanged=nil}
local l={Info=i,Window=k}
self.Window=k
local m=ck()
local n=f.IsMobile and math.min(m.X,m.Y)<600
l.Phone,l.Shape=n,n and(m.X>m.Y and"side"or"up")or"desk"
if n then
e.SidebarWidth,e.HeaderButton,e.PageHeaderHeight,e.FooterHeight,e.PagePadding=172,36,48,0,10
e.HeaderReserve=8+e.HeaderButtons*e.HeaderButton+8 end
local o=cS(i.Size)
o=Vector2.new(math.max(o.X,e.MinWindow.X),math.max(o.Y,e.MinWindow.Y))
local p=a("ScreenGui",{Name="FishyUI",ResetOnSpawn=false,IgnoreGuiInset=true,ClipToDeviceSafeArea=false,ZIndexBehavior=Enum.ZIndexBehavior.Sibling,DisplayOrder=i.AlwaysOnTop and 1000 or 100},nil)
self.ScreenGui=p
local q=a("Frame",{Name="Window",BackgroundTransparency=1,AnchorPoint=Vector2.new(.5,.5),Position=i.Center and UDim2.fromScale(.5,.5)or(i.Position+UDim2.fromOffset(o.X/2,o.Y/2)),Size=UDim2.fromOffset(o.X,o.Y),Visible=false,ZIndex=1},p)
local r=a("UIScale",{Scale=1},q)
a3(q,22,"ShadowTransparency",0)
local s=a("Frame",{Name="Main",Size=UDim2.fromScale(1,1),ClipsDescendants=true,ZIndex=1},q)
local t=bQ(s,i.CornerRadius,50,true)
local u=a("Frame",{Name="Sheen",Size=UDim2.new(1,0,.55,0),BackgroundColor3=Color3.new(1,1,1),BorderSizePixel=0,ZIndex=2},s)
local v=ab(u,i.CornerRadius)
d(a("UIGradient",{Rotation=90},u),{Transparency=cb})
l.ScreenGui,l.Holder,l.Scale,l.Main=p,q,r,s
local w=a("Frame",{Name="Overlay",BackgroundTransparency=1,Size=UDim2.fromScale(1,1),ZIndex=150},q)
local x=a("TextButton",{Name="Scrim",Text="",AutoButtonColor=false,BackgroundTransparency=1,Position=UDim2.fromOffset(-4000,-4000),Size=UDim2.new(1,8000,1,8000),Visible=false,ZIndex=1},w)
l.Overlay=w
local y
function l:OpenPopup(z,A)
if y then
l:ClosePopup()end
z.ZIndex=10
z.Parent=w
if not z:FindFirstChild"PopupCatcher"then
a("TextButton",{Name="PopupCatcher",Text="",AutoButtonColor=false,BackgroundTransparency=1,Size=UDim2.fromScale(1,1),ZIndex=0},z)end
x.Visible=true
y={Frame=z,OnClose=A}end
function l:ClosePopup()
local z=y
if not z then
return end
y=nil
x.Visible=false
if z.OnClose then
z.OnClose()else
z.Frame:Destroy()end end
x.MouseButton1Click:Connect(function()
l:ClosePopup()end)
x.MouseButton2Click:Connect(function()
l:ClosePopup()end)
function l:ToLocal(z)
return(z-q.AbsolutePosition)/r.Scale end
local function z()
local A=l:ToLocal(p.AbsolutePosition)
local B=A+aG()/r.Scale
return math.max(0,A.X),math.max(0,A.Y),math.min(q.Size.X.Offset,B.X),math.min(q.Size.Y.Offset,B.Y)end
function l:PlacePopup(A,B,C,D,E)
local F=l:ToLocal(B.AbsolutePosition)
local G=B.AbsoluteSize/r.Scale
local H=A.Size.X.Offset
local I,J,K,L=z()
if E and L-math.max(J,e.PageHeaderHeight)>=D+16 then
J=math.max(J,e.PageHeaderHeight)end
local M=H>=G.X-1 and F.X or(F.X+G.X-H)
M=math.min(math.clamp(M,I+8,math.max(I+8,K-H-8)),math.max(K,H+16)-H-8)
local N=F.Y+G.Y+C
if N+D>L-8 and F.Y-C-D>J+8 then
A.AnchorPoint=Vector2.new(0,1)
A.Position=UDim2.fromOffset(M,math.max(J+D+8,math.min(F.Y-C,L-8)))else
A.AnchorPoint=Vector2.new(0,0)
A.Position=UDim2.fromOffset(M,math.min(math.clamp(N,J+8,math.max(J+8,L-D-8)),math.max(L,D+16)-D-8))end end
local A,B,C,D
local function E()
A=a("Frame",{Name="Tooltip",Size=UDim2.fromOffset(0,0),AutomaticSize=Enum.AutomaticSize.XY,Visible=false,ZIndex=50},w)
local F=by(A,8,20)
F.Edge.Position,F.Edge.Size=UDim2.fromOffset(-9,-6),UDim2.new(1,18,1,12)
F.Specular.Position=UDim2.new(.5,0,0,-5)
a("UIPadding",{PaddingTop=UDim.new(0,6),PaddingBottom=UDim.new(0,6),PaddingLeft=UDim.new(0,9),PaddingRight=UDim.new(0,9)},A)
B=d(ad(A,{FontFace=ag,TextSize=12,TextWrapped=true,TextTruncate=Enum.TextTruncate.None,AutomaticSize=Enum.AutomaticSize.Y,ZIndex=51}),{TextColor3="TextSecondary"})
C=a("UIScale",{Scale=1},A)
D=ce{{A,"BackgroundTransparency","PopupClear"},{F.Border,"Transparency","BorderTransparency"},{F.Specular,"BackgroundTransparency"},{F.Edge,"ImageTransparency","EdgeTransparency"},{B,"TextTransparency"}}end
local F,G=nil,0
function l:ShowTooltip(H,I)
F=H
G+=1
local J=G
task.delay(.35,function()
if J~=G or F~=H or not H.Parent then
return end
if not A then
E()end
B.Text=I
B.Size=UDim2.fromOffset(math.min(240,ap(I,12,Enum.Font.GothamMedium)*1.05+2),0)
local K=l:ToLocal(H.AbsolutePosition)
local L=H.AbsoluteSize/r.Scale
local M,N,O,P=z()
local Q=K.Y+L.Y+6
local R=Q+44>P+60
A.AnchorPoint=Vector2.new(0,R and 1 or 0)
A.Position=UDim2.fromOffset(math.clamp(K.X,M+8,math.max(M+8,O-260)),R and K.Y-6 or Q)
if not A.Visible then
C.Scale=.92
D(0)end
A.Visible=true
D(1,g.Hover)
h(C,g.Enter,{Scale=1})end)end
function l:HideTooltip(H)
if H and H~=F then
return end
F=nil
G+=1
if not A or not A.Visible then
return end
local I=G
D(0,g.Exit)
h(C,g.Exit,{Scale=.95})
task.delay(g.Exit.Time,function()
if I==G or F==nil then
A.Visible=false end end)end
local H=a("Frame",{Name="BrandHeader",BackgroundTransparency=1,Position=UDim2.fromOffset(e.SidebarInset+8,14),Size=UDim2.new(0,e.SidebarWidth-e.SidebarInset*2-8,0,e.BrandHeight-14),ZIndex=6},s)
local I=i.Brand~=""
local J=d(ad(H,{Name="Title",Text=i.Title~=""and i.Title or"FishyUI",TextSize=16,AnchorPoint=Vector2.new(0,.5),Position=UDim2.new(0,0,.5,I and-8 or 0),Size=UDim2.new(1,0,0,20),ZIndex=6}),{TextColor3="TextPrimary"})
if I then
d(ad(H,{Name="Brand",Text=i.Brand,FontFace=ag,TextSize=11,AnchorPoint=Vector2.new(0,.5),Position=UDim2.new(0,0,.5,10),Size=UDim2.new(1,0,0,14),ZIndex=6}),{TextColor3="TextMuted"})end
local K=e.BrandHeight+12
local L=a("ScrollingFrame",{Name="Sidebar",BackgroundTransparency=1,BorderSizePixel=0,Position=UDim2.fromOffset(e.SidebarInset,K),Size=UDim2.new(0,e.SidebarWidth-e.SidebarInset*2,1,-(K+e.FooterHeight+6)),CanvasSize=UDim2.new(),ScrollBarThickness=0,ScrollingDirection=Enum.ScrollingDirection.Y,ZIndex=5},s)
local M=d(a("Frame",{Name="SidePlate",Position=UDim2.fromOffset(8,8),Size=UDim2.new(0,e.SidebarWidth-12,1,-16),BorderSizePixel=0,ZIndex=1},s),{BackgroundColor3=cn"Sidebar",BackgroundTransparency=function()
return b.Painted.Sidebar and.2 or 1-c.CardFill*.84 end})
ac.Corner(M,10,"CardCorner",12)
d(a("UIGradient",{},M),aF("Sidebar",90))
local N=a("Frame",{Name="Content",BackgroundTransparency=1,Position=UDim2.fromOffset(e.SidebarWidth,0),Size=UDim2.new(1,-e.SidebarWidth,1,-e.FooterHeight),ClipsDescendants=true,ZIndex=5},s)
local O=a("Frame",{Name="DragLayer",BackgroundTransparency=1,Size=UDim2.fromScale(1,1),ZIndex=100},q)
l.Sidebar,l.Content,l.DragLayer=L,N,O
local P=d(ad(s,{Name="Footer",Text=i.Footer,FontFace=ag,TextSize=11,AnchorPoint=Vector2.new(0,1),Visible=not n,ZIndex=15}),{TextColor3="TextMuted"})
local function Q()
if n then
return end
local R=e.SidebarWidth-e.SidebarInset*2-12
local S=ap(P.Text,11,Enum.Font.GothamMedium)<=R
P.TextXAlignment=S and Enum.TextXAlignment.Left or Enum.TextXAlignment.Center
P.Position=S and UDim2.new(0,e.SidebarInset+8,1,-14)or UDim2.new(0,e.SidebarWidth,1,0)
P.Size=S and UDim2.fromOffset(R,18)or UDim2.new(1,-e.SidebarWidth-30,0,e.FooterHeight)
N.Size=UDim2.new(1,-e.SidebarWidth,1,S and-8 or-e.FooterHeight)end
Q()
local R=a("TextButton",{Name="ResizeGrip",Text="",AutoButtonColor=false,BackgroundTransparency=1,AnchorPoint=Vector2.new(1,1),Position=UDim2.new(1,-5,1,-5),Size=UDim2.fromOffset(e.ResizeGrip,e.ResizeGrip),Visible=not n,ZIndex=25},s)
local S={}
for T,U in ipairs{{center=Vector2.new(9.5,9.5),size=Vector2.new(9,1.5),rotation=45},{center=Vector2.new(10.75,13),size=Vector2.new(5,1.5),rotation=0},{center=Vector2.new(13,10.75),size=Vector2.new(1.5,5),rotation=0}}do
table.insert(S,d(a("Frame",{AnchorPoint=Vector2.new(.5,.5),Position=UDim2.fromOffset(U.center.X,U.center.Y),Size=UDim2.fromOffset(U.size.X,U.size.Y),Rotation=U.rotation,BackgroundTransparency=.35,BorderSizePixel=0,ZIndex=26},R),{BackgroundColor3="Glyph"}))end
local T
local function U(V)
for W,X in ipairs(S)do
h(X,g.Hover,{BackgroundColor3=V and c.Accent or c.Glyph,BackgroundTransparency=V and 0 or.35})end end
R.MouseEnter:Connect(function()
U(true)end)
R.MouseLeave:Connect(function()
if not T then
U(false)end end)
R.InputBegan:Connect(function(V)
if not aw(V)or l.Customizing then
return end
T=true
U(true)
local W,X,Y,Z=V.Position,q.Position,q.Size.X.Offset,q.Size.Y.Offset
aB(V,function(_)
local c9=r.Scale
local da=aG()
local db=_-W
local dc=math.clamp(Y+db.X/c9,e.MinWindow.X,math.max(e.MinWindow.X,da.X*e.ViewportFill/c9))
local dd=math.clamp(Z+db.Y/c9,e.MinWindow.Y,math.max(e.MinWindow.Y,da.Y*e.ViewportFill/c9))
q.Size=UDim2.fromOffset(dc,dd)
q.Position=l.KeepInReach(UDim2.new(X.X.Scale,X.X.Offset+(dc-Y)*c9/2,X.Y.Scale,X.Y.Offset+(dd-Z)*c9/2),c9)end,function()
T=false
U(false)end)end)
local function V(W)
local X,Y=aG(),q.Size
return(e.HeaderReserve+e.Grip-Y.X.Offset)*W,X.X-(e.SidebarInset+8+e.Grip)*W,n and 6 or math.clamp(X.Y-Y.Y.Offset*W,0,cj()),X.Y-(H.Position.Y.Offset+30)*W end
local function W(X,Y)
local Z=aG()
return X.X.Scale*Z.X+X.X.Offset-q.Size.X.Offset*Y/2,X.Y.Scale*Z.Y+X.Y.Offset-q.Size.Y.Offset*Y/2 end
function l.KeepInReach(X,Y)
local Z,_=W(X,Y)
local c9,da,db,dc=V(Y)
return X+UDim2.fromOffset(math.max(c9,math.min(Z,da))-Z,math.max(db,math.min(_,dc))-_)end
local X={Whole=true,x=0,y=0,vx=0,vy=0}
local function Y(Z,_,c9)
X.x,X.y,X.vx,X.vy=q.Position.X.Offset,q.Position.Y.Offset,_.X,_.Y
X.to,X.stiffness,X.seen=Z,c9,q.Position
aa.Wake(X)end
function X:Step(Z)
if q.Position~=self.seen then
return false end
local _=self.to
self.x,self.vx=aa.Solve(self.x,self.vx,_.X.Offset,self.stiffness,1,Z)
self.y,self.vy=aa.Solve(self.y,self.vy,_.Y.Offset,self.stiffness,1,Z)
local c9=math.abs(self.x-_.X.Offset)+math.abs(self.y-_.Y.Offset)>.4 or math.abs(self.vx)+math.abs(self.vy)>6
self.seen=c9 and UDim2.new(_.X.Scale,math.floor(self.x+.5),_.Y.Scale,math.floor(self.y+.5))or _
q.Position=self.seen
return c9 end
local function Z(_,c9)
return c9*(1-math.exp(-_/(c9*2.5)))end
local _
local function c9(da,db)
local dc=W(q.Position,r.Scale)
local dd,de=V(r.Scale)
if dc<dd-12 or dc>de+12 then
if k.ActiveTab then
return l.EnterPill(dc<dd and"Left"or"Right",da)end end
db=Vector2.new(math.clamp(db.X,-750,750),math.clamp(db.Y,-750,750))
local df=l.KeepInReach(q.Position+UDim2.fromOffset(db.X*.08,db.Y*.08),r.Scale)
df=UDim2.new(df.X.Scale,math.floor(df.X.Offset+.5),df.Y.Scale,math.floor(df.Y.Offset+.5))
_,l.RestAt=df,df
Y(df,db,ah.Glide)end
function l:BindDrag(da)
da.InputBegan:Connect(function(db)
if not aw(db)or l.Customizing then
return end
if l.Shape=="up"then
return l.PullSheet(db)end
if l.GoingHome then
l.GoingHome:Cancel()end
X.seen=nil
local dc,dd=db.Position,q.Position
local de,df=W(dd,r.Scale)
local dg,dh,di,dj=V(r.Scale)
di,dj=math.min(di,df)-df,math.max(dj,df)-df
local dk=false
aB(db,function(dl)
local dm=dl-dc
dk=dk or dm.Magnitude>2
local dn=math.clamp(dm.Y,di,dj)
dn+=math.sign(dm.Y-dn)*Z(math.abs(dm.Y-dn),24)
q.Position=dd+UDim2.fromOffset(dm.X,dn)end,function(dl)
if dk then
c9(dd,dl)end end)end)end
H.Active=true
l:BindDrag(H)
local da,db=1,nil
function l.PullSheet(dc)
X.seen=nil
local dd=l.RestAt or q.Position
local de,df=dc.Position.Y-q.Position.Y.Offset+dd.Y.Offset,0
aB(dc,function(dg)
df=dg.Y-de
q.Position=dd+UDim2.fromOffset(0,df>0 and df or-Z(-df,10))end,function(dg)
if dg.Y>-200 and(df>90 or df>12 and dg.Y>700)then
l.AfterPour=function()
q.Position=dd end
f:Toggle(false)elseif df~=0 then
Y(dd,dg,ah.Move)end end)end
function l.Arrange()
if not n then
return end
local dc=aG()
local dd=dc.Y>dc.X
local de=dd and"up"or"side"
if dd then
da=math.clamp((dc.X-12)/322,1,1.25)
local df=math.min(dc.Y*.72,640)
q.Size=UDim2.fromOffset(math.floor((dc.X-12)/da),math.floor(df/da))
q.Position=UDim2.new(.5,0,1,-math.floor(df/2)-4)else
da=math.clamp((dc.X-16)/636,1,1.25)
local df,dg=math.min(dc.X-16,820),dc.Y-12
q.Size=UDim2.fromOffset(math.floor(df/da),math.floor(dg/da))
q.Position=_ and l.KeepInReach(_,l:FitScale())or UDim2.fromScale(.5,.5)end
l.RestAt=q.Position
r.Scale=l:FitScale()
l.Shape=de
H.Visible=not dd
local df=0
if dd then
local dg=60
L.Position,L.Size=UDim2.new(0,10,1,-dg-4),UDim2.new(1,-20,0,dg-4)
L.ScrollingDirection=Enum.ScrollingDirection.X
M.Position,M.Size=UDim2.new(0,6,1,-dg-6),UDim2.new(1,-12,0,dg)
N.Position,N.Size=UDim2.fromOffset(0,8),UDim2.new(1,0,1,-dg-18)
if not db then
db=d(a("Frame",{Name="Grabber",AnchorPoint=Vector2.new(.5,0),Position=UDim2.new(.5,0,0,6),Size=UDim2.fromOffset(34,4),BackgroundTransparency=.5,BorderSizePixel=0,ZIndex=22},s),{BackgroundColor3="Rim"})
ab(db,2)end else
local dg=a8.TopbarInset
local dh,di=(dc.X-q.Size.X.Offset*da)/2,6
local dj=if dg.Min.X>dh+20 then math.max(0,(dg.Max.Y-di)/da-8)else 0
local dk=e.BrandHeight+2+dj
H.Position=UDim2.fromOffset(e.SidebarInset+8,10+dj)
L.Position,L.Size=UDim2.fromOffset(e.SidebarInset,dk),UDim2.new(0,e.SidebarWidth-e.SidebarInset*2,1,-dk-14)
L.ScrollingDirection=Enum.ScrollingDirection.Y
M.Position,M.Size=UDim2.fromOffset(8,8),UDim2.new(0,e.SidebarWidth-12,1,-16)
N.Position,N.Size=UDim2.fromOffset(e.SidebarWidth,0),UDim2.new(1,-e.SidebarWidth,1,0)
df=math.max(0,math.ceil((dg.Min.X-dh)/da)-e.SidebarWidth-e.PagePadding)end
l.TitleIndent=df
if db then
db.Visible=dd end
for dg,dh in ipairs{l.MinimizeButton,l.CustomizeButton}do
dh.Position=UDim2.new(1,dh.Position.X.Offset,0,dd and 14 or 6)end
l.HeaderKey.Position=UDim2.new(1,-10,0,dd and 17 or 9)
if l.ArrangeTabs then
l.ArrangeTabs()end end
local dc=d(a("Frame",{Name="HeaderKey",AnchorPoint=Vector2.new(1,0),Position=UDim2.new(1,n and-10 or-14,0,14),Size=UDim2.fromOffset(e.HeaderButtons*e.HeaderButton-(n and 4 or 0),30),BackgroundTransparency=.88,BorderSizePixel=0,ZIndex=19},s),{BackgroundColor3="LensTint"})
ab(dc,10)
d(a("UIStroke",{Transparency=.7},dc),{Color="Rim"})
d(a("Frame",{Name="Split",Position=UDim2.new(.5,0,0,8),Size=UDim2.new(0,1,1,-16),BackgroundTransparency=.8,BorderSizePixel=0,ZIndex=20},dc),{BackgroundColor3="Rim"})
l.HeaderKey=dc
local dd=cp(s,"Minimize",n and-8 or-14)
local de=d(a("Frame",{Name="Bar",AnchorPoint=Vector2.new(.5,.5),Position=UDim2.fromScale(.5,.5),Size=UDim2.fromOffset(11,2),BorderSizePixel=0,ZIndex=21},dd),{BackgroundColor3="TextPrimary"})
ab(de,1)
dd.MouseEnter:Connect(function()
h(de,g.Hover,{Size=UDim2.fromOffset(13,2)})end)
dd.MouseLeave:Connect(function()
h(de,g.Leave,{Size=UDim2.fromOffset(11,2)})end)
dd.MouseButton1Click:Connect(function()
f:Toggle(false)end)
local df=cp(s,"Customize",(n and-8 or-14)-e.HeaderButton)
c7(df,21)
df.MouseButton1Click:Connect(function()
f:OpenCustomize()end)
l.MinimizeButton,l.CustomizeButton=dd,df
function l:OnThemeChanged()end
setmetatable(self,{__index=function(dg,dh)
if dh~="KeybindFrame"or dg.Unloaded then
return nil end
dg.KeybindFrame=cx(p)
return rawget(dg,"KeybindFrame")end})
function l:FitScale()
if n then
return da*f.DPIScale end
local dg=aG()
local dh=q.Size
local di=math.min(1,dg.X*e.ViewportFill/dh.X.Offset,dg.Y*e.ViewportFill/dh.Y.Offset)
return math.max(.4,di)*f.DPIScale end
function k:_rescale()
l.Arrange()
if l.Customizing then
return l.Customizing.Place(true)end
r.Scale=l:FitScale()
if not n then
q.Position=l.KeepInReach(q.Position,r.Scale)end end
af.Start()
cz(l)
cA(l)
l.Pods={}
l.OpenAttachments=function()end
l.PinControl=function()end
cy(l)
l.OpenCursors=function()end
bb,bc=nil,nil
bP(p)
l.Arrange()
local function dg()
bb,bc=nil,nil
k:_rescale()end
local dh=a9.CurrentCamera
if dh then
f:GiveSignal(dh:GetPropertyChangedSignal"ViewportSize":Connect(function()
dg()
if l.OnViewportChanged then
l.OnViewportChanged()end end))end
f:GiveSignal(p:GetPropertyChangedSignal"AbsoluteSize":Connect(dg))
if n then
f:GiveSignal(a8:GetPropertyChangedSignal"TopbarInset":Connect(dg))end
f:GiveSignal(at.InputBegan:Connect(function(di)
if not f.PlayerActed and q.Visible and aw(di)then
local dj,dk,dl=di.Position,q.AbsolutePosition,q.AbsoluteSize
f.PlayerActed=dj.X>=dk.X and dj.Y>=dk.Y and dj.X<=dk.X+dl.X and dj.Y<=dk.Y+dl.Y end
if at:GetFocusedTextBox()then
return end
local dj=cT(f.ToggleKeybind)
if dj and di.KeyCode==dj and not l.Listening then
f:Toggle()end end))
function k:SetCornerRadius(di)
f.CornerRadius=di
t.Corner.CornerRadius=UDim.new(0,di)
t.Specular.Size=UDim2.new(1,-di*4,0,1)
t.Edge.SliceScale=math.max(di,1)/e.SliceBaseRadius
v.CornerRadius=UDim.new(0,di)
if l.Customizing then
l.Customizing.Corner(di)end end
function k:SetFooter(di)
P.Text=di
Q()end
function k:SetTitle(di)
J.Text=di
l.RetitlePill(di)end
function k:SetAlwaysOnTop(di)
k.AlwaysOnTop=di
p.DisplayOrder=di and 1000 or 100 end
k._W=l
k.Holder=q
k.Main=s
function k:ShowSetup(di)
if di then
di()else
f:Toggle(true)end end
if i.AutoShow then
f:Toggle(true)end
return k end
cz=function(i)
local j,k,l,m,n=i.Window,i.Sidebar,i.Content,i.DragLayer,i.Scale
local o=e.SidebarWidth-e.SidebarInset*2
local p
local function q()
return 1-(1-bU())*.6 end
local r=a("Frame",{Name="Indicator",BackgroundTransparency=1,Position=UDim2.fromOffset(1,0),Size=UDim2.new(1,-2,0,e.TabHeight-2),Visible=false,ZIndex=6},k)
local s=aX(r,11,6,true)
bh(s,7,28,28).Position=UDim2.new(0,e.RailX-1,.5,0)
local t=b.Grain(s,7,78,30,424,ax(0,1,.3,.9,1,.3),{ImageColor3="Accent",ImageTransparency=function()
return b.Faint(.25)end})
if t then
t.AnchorPoint=Vector2.new(1,.5)
t.Position=UDim2.new(1,i.Phone and-6 or-30,.5,0)end
local u=a4(r,s,bs.TabLens)
u.length=e.TabHeight-2
u:SetTarget(function()
local v=j.ActiveTab
if not v then
return 0 end
return(if p and p.tab==v then v.SlotY else v.Entry.Position.Y.Offset)+1 end)
local v,w,x
local function y()
if x then
return end
local z=a("Frame",{Name="DropSlot",BackgroundTransparency=1,Size=UDim2.new(1,0,0,e.TabHeight),ZIndex=5},k)
v=d(a("Frame",{AnchorPoint=Vector2.new(.5,.5),Position=UDim2.fromScale(.5,.5),Size=UDim2.fromScale(1,1),BackgroundTransparency=1,BorderSizePixel=0,ZIndex=5},z),{BackgroundColor3="LensTint"})
ab(v,e.TabRadius)
w=d(a("UIStroke",{Transparency=1},v),{Color="Rim"})
x=a4(z,v,bs.Slot)
x:SetTarget(function()
return p and p.tab.SlotY or 0 end)end
local function z(A)
if not A.Open or#A.Sections==0 then
return 0 end
return e.DrawerPadTop+#A.Sections*e.SubHeight+e.DrawerPadBottom end
local function A(B)
return e.DrawerPadTop+(B-1)*e.SubHeight+(e.SubHeight-e.BeadHeight)/2 end
local function B(C)
local D={Whole=true,at=0,speed=0,to=0,drawer=0,pace=0,drawerTo=0}
function D:Step(E)
if p and p.tab==C then
return false end
self.at,self.speed=aa.Solve(self.at,self.speed,self.to,ah.Move,1,E)
self.drawer,self.pace=aa.Solve(self.drawer,self.pace,self.drawerTo,260,1,E)
if math.abs(self.at-self.to)+math.abs(self.drawer-self.drawerTo)>.3 or math.abs(self.speed)+math.abs(self.pace)>6 then
return true end
self.at,self.speed,self.drawer,self.pace=self.to,0,self.drawerTo,0
return false end
local E=ao()
function D:Render()
if p and p.tab==C then
return end
local F=math.floor(self.at+.5)
if i.Shape=="up"then
return E(C.Entry,"Position",UDim2.fromOffset(F,0))end
E(C.Entry,"Position",UDim2.new(.5,0,0,F))
local G=math.floor(self.drawer+.5)
E(C.Drawer,"Size",UDim2.new(1,0,0,G))
E(C.Entry,"Size",UDim2.new(1,0,0,e.TabHeight+G))end
function D:Go(F,G,H)
self.to,self.drawerTo=F,G
if H and(self.at~=F or self.drawer~=G)then
return aa.Wake(self)end
self.at,self.speed,self.drawer,self.pace=F,0,G,0 end
function D:Fresh()
E=ao()end
return D end
local C=nil
local D
local E=0
local function F(G,H)
local I=i.Holder.Size.X.Offset+k.Size.X.Offset
local J=#j.Tabs
E=math.floor(J<=5 and I/math.max(1,J)or math.max(58,I/5.35))
for K,L in ipairs(H or j.Tabs)do
L.SlotY=(K-1)*E
L.Entry.AnchorPoint,L.Entry.Size=Vector2.zero,UDim2.new(0,E,1,0)
L.Mover:Go(L.SlotY,0,G)
if not G then
L.Mover:Render()end end
k.CanvasSize=UDim2.fromOffset(J*E,0)
C=J*E
local K=table.find(H or j.Tabs,j.ActiveTab)
if not K then
return end
if not D then
D=bh(k,5,44,27)end
D.Visible=true
local L={Position=UDim2.fromOffset(math.floor((K-.5)*E),18)}
if G then
h(D,g.Move,L)else
D.Position=L.Position end
if p then
return end
local M={CanvasPosition=Vector2.new(math.clamp((K-.5)*E-I/2,0,math.max(0,J*E-I))*n.Scale,0)}
if G then
h(k,g.Move,M)else
k.CanvasPosition=M.CanvasPosition end end
local function G(H,I)
if i.Shape=="up"then
return F(H,I)end
local J=0
for K,L in ipairs(I or j.Tabs)do
local M,N=L.Mover,z(L)
L.SlotY=J
if M.to~=J or M.drawerTo~=N or not H then
M:Go(J,N,H)
if not H then
M:Render()end end
J+=e.TabHeight+N+e.TabGap end
local K=math.max(0,J-e.TabGap)
if K~=C then
C=K
k.CanvasSize=UDim2.fromOffset(0,K)end
if H then
u:Wake(.7)else
u:Snap()end end
local function H(I,J)
local K=I==j.ActiveTab
local function L(M,N,O)
if not J or M[N]~=O then
h(M,g.Hover,{[N]=O})end end
L(I.Label,"TextColor3",K and c.TextPrimary or c.TextSecondary)
I.Label.FontFace=K and ai.Bold or ai.Medium
L(I.Mark,I.MarkColor,K and aq()or c.Glyph)
if I.MarkTile then
L(I.MarkTile,"BackgroundTransparency",K and 1 or.9)end
for M,N in ipairs(I.ChevronParts)do
L(N,I.ChevronColor,K and c.TextSecondary or c.TextMuted)end
L(I.Hover,"BackgroundTransparency",1)end
local function I()
for J,K in ipairs(j.Tabs)do
H(K)end end
local function J(K)
K.EffectToken+=1
local L=K.EffectToken
K.Fold(true)
K.BuildDrawer()
for M,N in ipairs(K.Sections)do
local O=N.Label
O.TextTransparency=1
O.Position=UDim2.fromOffset(e.SubLabelX+8,0)
task.delay(.06+M*.035,function()
if K.EffectToken~=L then
return end
h(O,g.Enter,{TextTransparency=0,Position=UDim2.fromOffset(e.SubLabelX,0)})end)end
K.BeadBody.BackgroundTransparency=1
task.delay(.14,function()
if K.EffectToken~=L then
return end
h(K.BeadBody,g.Enter,{BackgroundTransparency=q()})end)end
local function K(L)
L.EffectToken+=1
L.Fold(false)
if not L.Bead then
return end
h(L.BeadBody,g.Exit,{BackgroundTransparency=1})
for M,N in ipairs(L.Sections)do
h(N.Label,g.Exit,{TextTransparency=1,Position=UDim2.fromOffset(e.SubLabelX,0)})end end
local L={Whole=true,at=0,speed=0,lag=0,lagSpeed=0,strip={}}
local function M(N,O,P)
local Q,R=i.Shape=="up",i.Holder.Size.Y.Offset+l.Size.Y.Offset
if Q~=L.flat then
L:Finish()end
L.flat,L.full=Q,Q and i.Holder.Size.X.Offset or R
local S,T,U=L.strip,nil,false
for V,W in ipairs(S)do
if W.Tab==O then
T,U=W.At,true
table.remove(S,V)
break end end
if not T then
local V=P>0 and N or O
T=P*(Q and L.full or math.min(R,V and V.Tall or R))end
for V,W in ipairs(S)do
W.At-=T end
if N then
table.insert(S,{Tab=N,At=-T})end
L.new,L.way,L.at=O,P,L.at+T
L.lag,L.lagSpeed=U and 0 or 1,0
L:Render()
aa.Wake(L)end
function L:Step(N)
self.at,self.speed=aa.Solve(self.at,self.speed,0,ah.Move,1,N)
self.lag,self.lagSpeed=aa.Solve(self.lag,self.lagSpeed,0,ah.Glide,1,N)
if math.abs(self.at)>.4 or self.lag>.01 or math.abs(self.speed)>8 then
return true end
self.at,self.speed,self.lag,self.lagSpeed=0,0,0,0
return false end
function L:Place(N,O,P,Q)
N.Page.Position=self.flat and UDim2.fromOffset(O,0)or UDim2.fromOffset(0,O)
if self.flat or i.Phone or not N.Left or not P then
return end
N.Left.Position,N.Right.Position=UDim2.fromOffset(0,P),UDim2.new(.5,e.ColumnGap/2,0,Q)end
function L:Render()
if not self.new then
return end
local N,O=math.floor(self.at+.5),self.way*self.lag
self:Place(self.new,N,math.floor(O*14+.5),math.floor(O*40+.5))
for P=#self.strip,1,-1 do
local Q=self.strip[P]
if math.abs(N+Q.At)>=self.full-1 or self.at==0 then
Q.Tab.Page.Visible=false
self:Place(Q.Tab,0,0,0)
table.remove(self.strip,P)else
self:Place(Q.Tab,N+Q.At)end end end
function L:Finish()
self.at,self.speed,self.lag,self.lagSpeed=0,0,0,0
self:Render()end
local function N(O,P,Q)
local R=O.ActiveSection
if R==P then
return end
O.ActiveSection=P
if not O.Bead then
return end
if R then
h(R.Label,g.Hover,{TextColor3=c.TextMuted})end
O.Bead:SetTarget(A(P.Index))
if Q then
P.Label.TextColor3=c.TextPrimary
O.Bead:Snap()else
h(P.Label,g.Hover,{TextColor3=c.TextPrimary})end end
local function O()
local P=k.CanvasPosition
return(i.Shape=="up"and P.X or P.Y)/n.Scale end
local function P(Q)
local R=k.Position
if i.Shape=="up"then
return Vector2.new(R.X.Offset+Q-O(),i.Holder.Size.Y.Offset+R.Y.Offset)end
return Vector2.new(R.X.Offset,R.Y.Offset+Q-O())end
local function Q(R)
if not x then
return end
if R then
x:Snap()end
h(v,R and g.Enter or g.Exit,{BackgroundTransparency=R and.94 or 1})
h(w,R and g.Enter or g.Exit,{Transparency=R and.55 or 1})end
local function R(S,T)
local U=0
for V,W in ipairs(T)do
local X=if i.Shape=="up"then E else e.TabHeight+e.TabGap+z(W)
if S<U+X/2 then
return V end
U+=X end
return#T+1 end
local S={Whole=true,x=0,y=0,vx=0,vy=0}
function S:Step(T)
local U=p
if not U then
return false end
local V,W=U.tab,i.Shape=="up"
if U.releasing then
local X=P(V.SlotY)
self.x,self.vx=aa.Solve(self.x,self.vx,X.X,ah.Move,1,T)
self.y,self.vy=aa.Solve(self.y,self.vy,X.Y,ah.Move,1,T)
if math.abs(X.X-self.x)+math.abs(X.Y-self.y)>.4 or math.abs(self.vx)+math.abs(self.vy)>8 then
return true end
U.releasing()
return false end
self.x,self.y=U.start.X+U.dx,U.start.Y+U.dy
local X=k.Position
local Y=W and i.Holder.Size.X.Offset+k.Size.X.Offset or i.Holder.Size.Y.Offset+k.Size.Y.Offset
local Z=W and self.x-X.X.Offset or self.y-X.Y.Offset
local _,c9=W and E or e.TabHeight,math.max(0,(C or 0)-Y)
local da=if Z<16 then Z-16 elseif Z+_>Y-16 then Z+_-Y+16 else 0
local db=O()
local dc=math.clamp(db+math.clamp(da*12,-520,520)*T,0,c9)
local dd=da~=0 and math.abs(dc-db)>.01
if dd then
k.CanvasPosition=(W and Vector2.new(dc,0)or Vector2.new(0,dc))*n.Scale end
local de=W and math.abs(U.dy)>90 or not W and self.x-X.X.Offset>o*.75
local df=cR(U.first,V)
local dg=de and U.slot0 or R(Z+dc,df)
if dg~=U.slot then
U.slot=dg
table.insert(df,dg,V)
U.order=df
G(true,df)
ae"Tick"end
return dd end
function S:Render()
if not p then
return end
p.tab.Entry.Position=UDim2.fromOffset(math.floor(self.x+p.width/2+.5),math.floor(self.y+.5))
u:Wake(.1)
if x then
x:Wake(.1)end end
local function T(U)
if p then
return end
i:ClosePopup()
i:HideTooltip()
local V,W=i.Shape=="up",U.Open
if W then
U.Open=false
U.EffectToken+=1
U.Fold(false)end
if U.Bead then
U.BeadBody.BackgroundTransparency=1
for X,Y in ipairs(U.Sections)do
Y.Label.TextTransparency=1 end end
local X=P(V and U.Entry.Position.X.Offset or U.Entry.Position.Y.Offset)
local Y=V and E or o
p={tab=U,width=Y,wasOpen=W,start=X,dx=0,dy=0,first=table.clone(j.Tabs),order=j.Tabs,began=os.clock()}
p.slot0=table.find(j.Tabs,U)
p.slot=p.slot0
S.x,S.y,S.vx,S.vy=X.X,X.Y,0,0
U.Entry.Parent,U.Entry.AnchorPoint=m,Vector2.new(.5,0)
U.Entry.Size=UDim2.fromOffset(Y,V and i.Holder.Size.Y.Offset*k.Size.Y.Scale+k.Size.Y.Offset or e.TabHeight)
U.Drawer.Size=UDim2.new(1,0,0,0)
U.Entry.Position=UDim2.fromOffset(X.X+Y/2,X.Y)
U.EntryScale=U.EntryScale or a("UIScale",{Scale=1},U.Entry)
U.LiftShadow=U.LiftShadow or a3(U.Entry,14,1,8)
h(U.EntryScale,g.Enter,{Scale=e.LiftScale})
h(U.LiftShadow,g.Enter,{ImageTransparency=.35})
U.LiftRim=U.LiftRim or d(a("UIStroke",{ApplyStrokeMode=Enum.ApplyStrokeMode.Border,Transparency=1},U.Button),{Color="Rim"})
h(U.LiftRim,g.Enter,{Transparency=.35})
h(U.Label,g.Hover,{TextColor3=c.TextPrimary})
h(U.Mark,g.Hover,{[U.MarkColor]=c.Accent})
U.Button.BackgroundColor3=aT(.3)
h(U.Button,g.Press,{BackgroundTransparency=.04})
u:SetPressed(false)
k.ScrollingEnabled=false
if not V then
y()
if j.ActiveTab~=U then
Q(true)end end
ae"Press"
G(true)
aa.Wake(S)end
local function U(V,W,X)
local Y=p
if not Y then
return end
local Z=Y.tab
if X then
Y.order=Y.first
G(true,Y.order)end
local function _()
if p~=Y then
return end
p=nil
local c9=Y.order~=j.Tabs
if c9 then
c9=false
for da,db in ipairs(Y.order)do
c9=c9 or j.Tabs[da]~=db end end
j.Tabs=Y.order
Z.Entry.Parent,Z.Entry.AnchorPoint=k,i.Shape=="up"and Vector2.zero or Vector2.new(.5,0)
Z.Mover:Fresh()
Z.Mover:Go(Z.SlotY,0)
Z.Mover:Render()
h(Z.EntryScale,g.Move,{Scale=1})
h(Z.LiftShadow,g.Move,{ImageTransparency=1})
h(Z.Button,g.Move,{BackgroundTransparency=1}).Completed:Connect(function()
if not(p and p.tab==Z)then
Z.Button.BackgroundColor3=c.LensTint end end)
h(Z.LiftRim,g.Move,{Transparency=1})
Q(false)
k.ScrollingEnabled=true
if Y.wasOpen and j.ActiveTab==Z and#Z.Sections>0 then
Z.Open=true
J(Z)end
G(not V)
I()
if not c9 then
return end
local da=j:GetTabOrder()
if j.OnTabOrderChanged then
return task.spawn(j.OnTabOrderChanged,da)end
ak.TabOrder[i.Info.Title]=da
a5()end
if V then
return _()end
if Y.releasing then
return end
Y.releasing=_
W=W/n.Scale
S.vx,S.vy=math.clamp(W.X,-900,900),math.clamp(W.Y,-900,900)
ae"ToggleOff"
aa.Wake(S)end
i.EndTabDrag=function()
U(true)end
local V=false
local function W()
local X=ak.TabOrder[i.Info.Title]
if V or typeof(X)~="table"then
return end
V=true
task.defer(function()
V=false
if not f.Unloaded and not j.OnTabOrderChanged and not j.Ordered then
j:_order(X)end end)end
function j:AddTab(X,Y,Z)
if typeof(X)=="table"then
Y,Z,X=X.Icon,X.Description,X.Name end
local _=b_(i)
local c9=setmetatable({Name=X,Description=Z,Sections={},Open=false,EffectToken=0,SlotY=0,CardOrder=0},_.Meta)
c9.Host=_
local function da()
return j.ActiveTab==c9 end
local db=a("Frame",{Name="Tab_"..X,AnchorPoint=Vector2.new(.5,0),BackgroundTransparency=1,Size=UDim2.new(1,0,0,e.TabHeight),ZIndex=10},k)
local dc=d(a("TextButton",{Name="Button",Text="",AutoButtonColor=false,BackgroundTransparency=1,BorderSizePixel=0,Size=UDim2.new(1,0,0,e.TabHeight),ZIndex=10},db),{BackgroundColor3="LensTint"})
ab(dc,e.TabRadius)
local dd=dc
local function de()
return da()and aq()or c.Glyph end
local df,dg=cl(Y),nil
if not df then
dg=a6(Y,X)
df=dg and aH()end
if df then
c9.IconImage=d(a("ImageLabel",{Name="Icon",AnchorPoint=Vector2.new(.5,.5),Position=UDim2.new(0,e.RailX,.5,0),Size=UDim2.fromOffset(e.IconSize+2,e.IconSize+2),BackgroundTransparency=1,Image=df,ImageRectOffset=dg or Vector2.zero,ImageRectSize=dg and Vector2.new(ar,ar)or Vector2.zero,ScaleType=Enum.ScaleType.Fit,ZIndex=11},dc),{ImageColor3=de})
c9.Mark,c9.MarkColor=c9.IconImage,"ImageColor3"else
c9.MarkTile=d(a("Frame",{Name="Icon",AnchorPoint=Vector2.new(.5,.5),Position=UDim2.new(0,e.RailX,.5,0),Size=UDim2.fromOffset(22,22),BorderSizePixel=0,ZIndex=11},dc),{BackgroundColor3="LensTint",BackgroundTransparency=function()
return da()and 1 or.9 end})
ab(c9.MarkTile,7)
c9.Mark,c9.MarkColor=d(ad(c9.MarkTile,{Text=b.Initial(X),TextSize=12,TextXAlignment=Enum.TextXAlignment.Center,TextTruncate=Enum.TextTruncate.None,Size=UDim2.fromScale(1,1),ZIndex=12},true),{TextColor3=de}),"TextColor3"end
c9.Label=d(ad(dc,{Name="Label",Text=X,TextSize=14,Position=UDim2.fromOffset(e.IconX+e.IconSize+12,0),Size=UDim2.new(1,-(e.IconX+e.IconSize+12+28),1,0),ZIndex=11}),{TextColor3=function()
return da()and c.TextPrimary or c.TextSecondary end,FontFace=function()
return da()and ai.Bold or ai.Medium end})
c9.Fold,c9.Chevron,c9.ChevronParts,c9.ChevronColor=bZ(dc,11,function()
return da()and c.TextSecondary or c.TextMuted end)
c9.Chevron.Visible=false
local dh=a("Frame",{Name="Drawer",BackgroundTransparency=1,ClipsDescendants=true,Position=UDim2.fromOffset(0,e.TabHeight),Size=UDim2.new(1,0,0,0),ZIndex=10},db)
c9.Entry,c9.Button,c9.Hover,c9.Drawer=db,dc,dd,dh
local di,dj,dk,dl
local dm=0
if i.Phone then
Z=nil end
_:Mount(function()
di=a("Frame",{Name="Page_"..X,BackgroundTransparency=1,Size=UDim2.fromScale(1,1),Visible=j.ActiveTab==c9,ZIndex=5})
local dn=a("Frame",{Name="Header",BackgroundTransparency=1,Active=true,Size=UDim2.new(1,0,0,e.PageHeaderHeight),ZIndex=5},di)
i:BindDrag(dn)
c9.PageTitle=d(ad(dn,{Name="Title",Text=X,TextSize=20,Position=UDim2.fromOffset(e.PagePadding+4,Z and 12 or 0),Size=UDim2.new(1,-(e.PagePadding+e.HeaderReserve),0,Z and 24 or e.PageHeaderHeight),ZIndex=6}),{TextColor3="TextPrimary"})
if i.Phone then
i.PlaceTitle(c9)end
if Z then
d(ad(dn,{Text=Z,FontFace=ag,TextSize=12,Position=UDim2.fromOffset(e.PagePadding+4,36),Size=UDim2.new(1,-(e.PagePadding+e.HeaderReserve),0,16),ZIndex=6}),{TextColor3="TextMuted"})end
dj=a("ScrollingFrame",{Name="Scroller",BackgroundTransparency=1,BorderSizePixel=0,Position=UDim2.fromOffset(0,e.PageHeaderHeight),Size=UDim2.new(1,-4,1,-e.PageHeaderHeight),CanvasSize=UDim2.new(),AutomaticCanvasSize=Enum.AutomaticSize.Y,ScrollBarThickness=3,ScrollBarImageTransparency=.6,ScrollingDirection=Enum.ScrollingDirection.Y,ZIndex=5},di)
d(dj,{ScrollBarImageColor3="Glyph"})
a("UIPadding",{PaddingTop=UDim.new(0,2),PaddingBottom=UDim.new(0,e.PagePadding),PaddingLeft=UDim.new(0,e.PagePadding),PaddingRight=UDim.new(0,e.PagePadding-4)},dj)
a("UIListLayout",{Padding=UDim.new(0,e.ColumnGap),SortOrder=Enum.SortOrder.LayoutOrder},dj)
local dp=a("Frame",{Name="Columns",BackgroundTransparency=1,Size=UDim2.new(1,0,0,0),AutomaticSize=Enum.AutomaticSize.Y,LayoutOrder=2},dj)
local function dq(dr)
local ds=a("Frame",{Name=dr,BackgroundTransparency=1,Position=UDim2.new(dr=="Left"and 0 or.5,dr=="Left"and 0 or e.ColumnGap/2,0,0),Size=UDim2.new(.5,-e.ColumnGap/2,0,0),AutomaticSize=Enum.AutomaticSize.Y},dp)
a("UIListLayout",{Padding=UDim.new(0,e.ColumnGap),SortOrder=Enum.SortOrder.LayoutOrder},ds)
return ds end
dk,dl=dq"Left",dq"Right"
c9.Columns,c9.Left,c9.Right=dp,dk,dl
if i.Phone then
i.ArrangeColumns(c9)end
c9.Page,c9.Scroller=di,dj
dj:GetPropertyChangedSignal"CanvasPosition":Connect(function()
if os.clock()<dm or#c9.Sections==0 then
return end
local dr,ds=dj.AbsolutePosition.Y,n.Scale
local dt=c9.Sections[1]
local du=dt.Box.Card.AbsolutePosition.Y
for dv,dw in ipairs(c9.Sections)do
local dx=if dw==c9.Sections[1]then du else dw.Box.Card.AbsolutePosition.Y
if(dx-dr)/ds<=48 and dx>=du then
dt,du=dw,dx end end
N(c9,dt,false)end)end)
_.Attach=function()
di.Parent=l end
local function dn(dp)
local dq=(dp.Box.Card.AbsolutePosition.Y-dj.AbsolutePosition.Y)/n.Scale+dj.CanvasPosition.Y-2
local dr=math.max(0,dj.AbsoluteCanvasSize.Y/n.Scale-dj.AbsoluteSize.Y/n.Scale)
dm=os.clock()+g.Move.Time+.05
h(dj,g.Move,{CanvasPosition=Vector2.new(0,math.clamp(dq,0,dr))})end
function c9:Show()
if p then
return end
i:ClosePopup()
i:HideTooltip()
if j.ActiveTab==c9 then
if#c9.Sections>0 and not i.Phone then
c9.Open=not c9.Open
if c9.Open then
J(c9)else
K(c9)end
G(true)end
return end
local dp=j.ActiveTab
al.Release()
if dp and dp.Host.Built then
dp.Tall=e.PageHeaderHeight+dp.Scroller.AbsoluteCanvasSize.Y/n.Scale+10 end
_.Scope.hidden=false
_:Build()
cO(_.Scope)
_:CatchUp()
j.ActiveTab=c9
ae"Tab"
for dq,dr in ipairs(j.Tabs)do
if dr~=c9 and dr.Open then
dr.Open=false
K(dr)end end
if dp then
dp.Host.Scope.hidden=true end
di.Visible=true
M(dp and dp.Host.Built and dp or nil,c9,dp and table.find(j.Tabs,c9)<table.find(j.Tabs,dp)and-1 or 1)
if#c9.Sections>0 and not i.Phone then
c9.Open=true
J(c9)end
G(true)
if dp then
H(dp)end
H(c9)end
dc.MouseEnter:Connect(function()
if j.ActiveTab~=c9 and not p then
h(dd,g.Hover,{BackgroundTransparency=.94})
h(c9.Label,g.Hover,{TextColor3=c.TextPrimary})end end)
dc.MouseLeave:Connect(function()
if p and p.tab==c9 then
return end
h(dd,g.Leave,{BackgroundTransparency=1})
if j.ActiveTab~=c9 then
h(c9.Label,g.Leave,{TextColor3=c.TextSecondary})end
u:SetPressed(false)end)
dc.MouseButton1Down:Connect(function()
if j.ActiveTab==c9 and not p then
u:SetPressed(true)end
_:Build()end)
dc.MouseButton1Up:Connect(function()
u:SetPressed(false)end)
dc.MouseButton1Click:Connect(function()
if c9.SuppressClick then
c9.SuppressClick=false
return end
c9:Show()end)
dc.InputBegan:Connect(function(dp)
if not aw(dp)or p then
return end
c9.SuppressClick=false
local dq,dr=dp.UserInputType==Enum.UserInputType.Touch,dp.Position
local ds,dt,du=false,false,nil
local function dv()
if p or dt or f.Unloaded or#j.Tabs<2 then
return end
ds,c9.SuppressClick=true,true
T(c9)end
if dq then
du=task.delay(e.DragHold,dv)end
aB(dp,function(dw)
local dx=dw-dr
if not ds and not dt and dx.Magnitude>=e.DragSlop then
if dq then
dt=true else
dv()end end
if not ds or not p or p.releasing then
return end
p.dx,p.dy=dx.X/n.Scale,dx.Y/n.Scale
aa.Wake(S)end,function(dw,dx)
if du then
pcall(task.cancel,du)end
if not ds or not p then
return end
local dy=p.slot==p.slot0 and os.clock()-p.began<.25
U(dy,dw,dx)
if dy and not dx then
c9:Show()end end)end)
local function dp(dq)
local dr=a("TextButton",{Name="Sub_"..dq.Name,Text="",AutoButtonColor=false,BackgroundTransparency=1,Position=UDim2.fromOffset(0,e.DrawerPadTop+(dq.Index-1)*e.SubHeight),Size=UDim2.new(1,0,0,e.SubHeight),ZIndex=11},dh)
dq.Label=d(ad(dr,{Name="Label",Text=dq.Title,FontFace=ag,TextSize=13,TextTransparency=c9.Open and 0 or 1,Position=UDim2.fromOffset(e.SubLabelX,0),Size=UDim2.new(1,-(e.SubLabelX+8),1,0),ZIndex=12}),{TextColor3=function()
return c9.ActiveSection==dq and c.TextPrimary or c.TextMuted end})
dr.MouseEnter:Connect(function()
if c9.ActiveSection~=dq then
h(dq.Label,g.Hover,{TextColor3=c.TextSecondary})end end)
dr.MouseLeave:Connect(function()
if c9.ActiveSection~=dq then
h(dq.Label,g.Leave,{TextColor3=c.TextMuted})end end)
dr.MouseButton1Click:Connect(function()
N(c9,dq,false)
dn(dq)end)end
local function dq()
local dr=a("Frame",{Name="Bead",BackgroundTransparency=1,Position=UDim2.fromOffset(e.SubLabelX-12,0),Size=UDim2.new(1,12-e.SubLabelX,0,e.BeadHeight),ZIndex=11},dh)
local ds=aX(dr,8,11)
d(ds,{BackgroundTransparency=function()
return c9.Open and q()or 1 end})
return dr,ds end
function c9.BuildDrawer()
if c9.Bead then
return end
local dr,ds=dq()
c9.BeadBody=ds
c9.Bead=a4(dr,c9.BeadBody,bs.Bead)
for dt,du in ipairs(c9.Sections)do
dp(du)end
if c9.ActiveSection then
c9.Bead:SetTarget(A(c9.ActiveSection.Index))
c9.Bead:Snap()end end
local function dr(ds,dt)
local du=#c9.Sections+1
local dv={Name=ds,Title=ds,Index=du,Box=dt}
table.insert(c9.Sections,dv)
if du==1 then
c9.Chevron.Visible=not i.Phone end
if not c9.ActiveSection then
c9.ActiveSection=dv end
if c9.Bead then
dp(dv)end
if j.ActiveTab==c9 and not c9.Open and not i.Phone then
c9.Open=true
c9.BuildDrawer()
c9.Fold(true)
c9.BeadBody.BackgroundTransparency=q()
for dw,dx in ipairs(c9.Sections)do
dx.Label.TextTransparency=0 end end
if i.Shape~="up"then
G(false)end
return dv end
local function ds()
c9.CardOrder+=1
return c9.CardOrder end
function c9:AddLeftGroupbox(dt,du)
local dv=b4(i,_,function()
return dk end,dt,du,ds())
dr(dt,dv)
return dv end
function c9:AddRightGroupbox(dt,du)
local dv=b4(i,_,function()
return dl end,dt,du,ds())
dr(dt,dv)
return dv end
local function dt(du,dv)
local dw=cw(i,_,du,ds())
local dx=dr(dv or"Tabbox",dw)
local dy=dw.AddTab
function dw:AddTab(dz)
local dA=dy(dw,dz)
if not dv then
local dB={}
for dC,dD in ipairs(dw.Tabs)do
table.insert(dB,dD.Name)end
dx.Title=table.concat(dB," / ")
if dx.Label then
dx.Label.Text=dx.Title end end
return dA end
return dw end
function c9:AddLeftTabbox(du)
return dt(function()
return dk end,du)end
function c9:AddRightTabbox(du)
return dt(function()
return dl end,du)end
local du,dv
local function dw(dx)
local function dy()
return if du.IsNormal then aU()else c.Warning end
if not dv then
if dx.Visible==false then
return end
local dz=a("Frame",{Name="WarningBox",Size=UDim2.new(1,0,0,0),AutomaticSize=Enum.AutomaticSize.Y,LayoutOrder=1,Visible=false},dj)
d(bz(dz,e.CardRadius),{Color=dy,Transparency=function()
return.6 end})
local dA=a("Frame",{BackgroundTransparency=1,Size=UDim2.new(1,0,0,0),AutomaticSize=Enum.AutomaticSize.Y},dz)
a("UIPadding",{PaddingTop=UDim.new(0,11),PaddingBottom=UDim.new(0,12),PaddingLeft=UDim.new(0,52),PaddingRight=UDim.new(0,14)},dA)
aY(dA,2)
local dB=d(a("Frame",{Name="Tile",BackgroundTransparency=.8,BorderSizePixel=0,Position=UDim2.fromOffset(12,12),Size=UDim2.fromOffset(28,28),ZIndex=3},dz),{BackgroundColor3=dy})
ab(dB,8)
dv={Box=dz,Tile=dB}
dv.Title=d(ad(dA,{TextSize=14,Size=UDim2.new(1,0,0,18),LayoutOrder=1}),{TextColor3="TextPrimary"})
dv.Text=d(ad(dA,{FontFace=ag,TextSize=13,RichText=true,TextWrapped=true,TextTruncate=Enum.TextTruncate.None,TextYAlignment=Enum.TextYAlignment.Top,Size=UDim2.new(1,0,0,0),AutomaticSize=Enum.AutomaticSize.Y,LayoutOrder=2}),{TextColor3="TextSecondary"})end
local dz=if dx.IsNormal then"info"else"triangle-alert"
if dv.Name~=dz then
dv.Name=dz
if dv.Sign then
dv.Sign:Destroy()end
dv.Sign=aC(dv.Tile,dz,nil,17,4)
if dv.Sign then
dv.Sign.Position=UDim2.fromScale(.5,.5)
d(dv.Sign,{ImageColor3=dy})else
dv.Sign=d(ad(dv.Tile,{Text=dx.IsNormal and"i"or"!",TextSize=15,TextXAlignment=Enum.TextXAlignment.Center,Size=UDim2.fromScale(1,1),ZIndex=4}),{TextColor3=dy})end
dv.Tile.BackgroundColor3=dy()
dv.Box:FindFirstChildOfClass"UIStroke".Color=dy()end
dv.Box.Visible=dx.Visible~=false
dv.Title.Text=dx.Title or"Notice"
dv.Text.Text=dx.Text or""end
function c9:UpdateWarningBox(dx)
local dy=du~=nil
du=bM(du or{},dx)
du.Visible=(dx or{}).Visible
if _.Built then
dw(du)elseif not dy then
_:Mount(function()
dw(du)end)end end
function c9:SelectSection(dx)
for dy,dz in ipairs(c9.Sections)do
if dz.Name==dx then
_:Build()
N(c9,dz,false)
dn(dz)
return end end end
c9.Mover=B(c9)
table.insert(j.Tabs,c9)
W()
if not j.ActiveTab then
j.ActiveTab=c9
_.Scope.hidden=false
_:Schedule()
r.Visible=i.Shape~="up"end
if i.Shape=="up"then
i.DressTab(c9)end
G(false)
H(c9,true)
return c9 end
function i.DressTab(X)
local Y=i.Shape=="up"
local Z,_=X.Button:FindFirstChild"Icon",X.Label
X.Button.Size=Y and UDim2.fromScale(1,1)or UDim2.new(1,0,0,e.TabHeight)
if Z then
Z.Position=Y and UDim2.new(.5,0,0,18)or UDim2.new(0,e.RailX,.5,0)end
aR[_],_.TextSize=nil,Y and 11 or 14
if not Y then
aS(_)end
_.TextXAlignment=Y and Enum.TextXAlignment.Center or Enum.TextXAlignment.Left
_.Position=Y and UDim2.fromOffset(1,34)or UDim2.fromOffset(e.IconX+e.IconSize+12,0)
_.Size=Y and UDim2.new(1,-2,0,15)or UDim2.new(1,-(e.IconX+e.IconSize+12+20),1,0)
if not Y then
X.Entry.AnchorPoint=Vector2.new(.5,0)end end
function i.ArrangeColumns(X)
local Y=X.Columns
if not Y then
return end
local Z,_=i.Shape=="up",Y:FindFirstChildOfClass"UIListLayout"
if Z and not _ then
a("UIListLayout",{Padding=UDim.new(0,e.ColumnGap),SortOrder=Enum.SortOrder.LayoutOrder},Y)elseif _ and not Z then
_:Destroy()end
for c9,da in ipairs{"Left","Right"}do
local db=Y[da]
db.LayoutOrder=c9
db.Size=Z and UDim2.fromScale(1,0)or UDim2.new(.5,-e.ColumnGap/2,0,0)
db.Position=Z and UDim2.new()or UDim2.new(c9==1 and 0 or.5,c9==1 and 0 or e.ColumnGap/2,0,0)end end
function i.PlaceTitle(X)
local Y=e.PagePadding+4+(i.TitleIndent or 0)
X.PageTitle.Position=UDim2.fromOffset(Y,0)
X.PageTitle.Size=UDim2.new(1,-(Y+e.HeaderReserve),0,e.PageHeaderHeight)end
function i.ArrangeTabs()
if p then
i.EndTabDrag()end
local X=i.Shape=="up"
r.Visible=not X and j.ActiveTab~=nil
if D then
D.Visible=X end
for Y,Z in ipairs(j.Tabs)do
i.DressTab(Z)
Z.Mover:Fresh()
if rawget(Z,"Columns")then
i.ArrangeColumns(Z)end
if rawget(Z,"PageTitle")then
i.PlaceTitle(Z)end end
G(false)end
function j:GetTabOrder()
local X={}
for Y,Z in ipairs(j.Tabs)do
X[Y]=Z.Name end
return X end
function j:SetTabOrder(X)
j.Ordered=true
j:_order(X)end
function j:_order(X)
if p then
return end
local Y,Z,_={},{},{}
for c9,da in ipairs(j.Tabs)do
Y[da.Name]=da end
for c9,da in ipairs(X)do
local db=Y[da]
if db and not _[db]then
table.insert(Z,db)
_[db]=true end end
for c9,da in ipairs(j.Tabs)do
if not _[da]then
table.insert(Z,da)end end
j.Tabs=Z
G(true)end end
do
local i={Tuck={Length=62,Depth=9,Radius=5,Join=9},Rest={Length=104,Depth=40,Radius=15,Join=13},ListWidth=188,ListHead=44,ListFoot=42,ListRow=34,ListRadius=18,ListJoin=16,FloatHeight=42,Magnet=72,Catch=30,Pull=74,TuckAfter=4}
local j={Tuck={Length=66,Depth=11,Radius=6,Join=10},Rest={Length=110,Depth=44,Radius=16,Join=14},ListWidth=196,ListHead=46,ListFoot=38,ListRow=44,ListRadius=18,ListJoin=16,FloatHeight=46,Magnet=72,Catch=34,Pull=84,TuckAfter=4}
local k,l,m,n=aV,aM,bf,ay
local o={"Top","Right","Bottom","Left"}
local p=ad
local q=.35
local r=.15
cA=function(s)
local function t(u,v)
return p(u,v,true)end
local u,v,w,x=s.Window,s.Holder,s.Scale,s.Info
local y=x.BubbleText or((x.Title~=""and x.Title)or"Menu")
local z=if f.IsMobile then j else i
local A=false
local B=0
local C
local function D()
local E={mode="Hidden",docked=true,s=0,sGoal=0,sSpeed=0}
local F=a("ScreenGui",{Name="FishyUIPill",ResetOnSpawn=false,IgnoreGuiInset=true,ScreenInsets=Enum.ScreenInsets.None,ClipToDeviceSafeArea=false,ZIndexBehavior=Enum.ZIndexBehavior.Sibling,DisplayOrder=s.ScreenGui.DisplayOrder+1},nil)
local G=a("Frame",{Name="Bubble",BackgroundTransparency=1,Visible=false},F)
local H=a3(G,17,"ShadowTransparency",1)
local I=a("Frame",{Name="Body",BackgroundColor3=Color3.new(1,1,1),BorderSizePixel=0,Size=UDim2.fromScale(1,1),ZIndex=2},G)
local J=ao()
local K=ab(I,z.Rest.Radius)
d(a("UIGradient",{Rotation=90},I),{Color=bx})
local L=bv(I,z.Rest.Radius,.8,3)
local M=d(a("UIStroke",{Transparency=bd()},I),{Color="Rim"})
local N={}
for O=1,2 do
N[O]=bg(G,3)
N[O].size=0 end
local O=a("Frame",{Name="Clip",BackgroundTransparency=1,ClipsDescendants=true,Size=UDim2.fromScale(1,1),ZIndex=4},G)
local P=a("Frame",{Name="Inner",BackgroundTransparency=1,Size=UDim2.fromScale(1,1)},O)
local function Q(R)
local S=a("Frame",{Name="Signal",BackgroundTransparency=1,AnchorPoint=Vector2.new(.5,.5),Size=UDim2.fromOffset(11,11),ZIndex=5},R)
local T={}
for U=0,2 do
for V=0,U do
T[#T+1]={Column=U,Frame=a("Frame",{BorderSizePixel=0,Position=UDim2.fromOffset(U*4,8-V*4),Size=UDim2.fromOffset(3,3),ZIndex=5},S)}end end
local U
local function V(W)
for X,Y in ipairs(T)do
local Z=Y.Column<(U or 0)
local _,c9=if Z then af.StrengthColor(U)else c.Glyph,Z and 0 or.65
if W then
h(Y.Frame,g.Leave,{BackgroundColor3=_,BackgroundTransparency=c9})else
Y.Frame.BackgroundColor3,Y.Frame.BackgroundTransparency=_,c9 end end end
return S,function(W,X)
if W==U and not X then
return end
local Y=U~=nil and not X
U=W
V(Y)end end
local R=a("Frame",{Name="Face",BackgroundTransparency=1,AnchorPoint=Vector2.new(.5,.5),Position=UDim2.fromScale(.5,.5),Size=UDim2.fromScale(1,1),ZIndex=5},P)
local S=bh(R,5,28,28)
local T=d(a("ImageLabel",{Name="Icon",BackgroundTransparency=1,AnchorPoint=Vector2.new(.5,.5),Size=UDim2.fromOffset(18,18),ScaleType=Enum.ScaleType.Fit,ZIndex=6},R),{ImageColor3=aq})
local U=d(t(R,{Name="Letter",Text="",TextSize=14,AnchorPoint=Vector2.new(.5,.5),Size=UDim2.fromOffset(24,20),TextXAlignment=Enum.TextXAlignment.Center,ZIndex=6}),{TextColor3=aq})
local V=a("Frame",{Name="Stats",BackgroundTransparency=1,AnchorPoint=Vector2.new(.5,.5),Position=UDim2.fromScale(.5,.5),Size=UDim2.fromScale(1,1),ZIndex=5},R)
local W,X=Q(V)
local Y=d(t(V,{Name="Ping",Text="--",TextSize=13,AnchorPoint=Vector2.new(.5,.5),Size=UDim2.fromOffset(36,16),TextXAlignment=Enum.TextXAlignment.Center,TextTruncate=Enum.TextTruncate.None,ZIndex=5}),{TextColor3="TextPrimary"})
local Z=d(t(R,{Name="Label",Text=y,TextSize=14,AnchorPoint=Vector2.new(0,.5),Position=UDim2.new(0,45,.5,0),Size=UDim2.new(1,-116,0,20),Visible=false,ZIndex=5}),{TextColor3="TextPrimary"})
local _,c9
local function da()
_=math.min(180,math.ceil(ap(y,14,Enum.Font.GothamBold)/aE()*1.06)+4)
c9=45+_+14+11+8+34+8 end
da()
local db=a("Frame",{Name="Sliver",BackgroundTransparency=1,Position=UDim2.fromScale(.5,.5),Visible=false,ZIndex=5},P)
local dc={}
local function dd(de,df,dg)
dc[de]={Frame=df,Scale=a("UIScale",{Scale=dg},df),Small=dg,On=false,Token=0}end
dd("Full",R,0)
dd("Stats",V,0)
dd("Tuck",db,0)
local function de(df,dg,dh)
local di=dc[df]
if not di or dg==di.On then
return end
di.On=dg
di.Token+=1
local dj=di.Token
if not G.Visible then
h(di.Scale,g.Now,{Scale=dg and 1 or di.Small})
di.Frame.Visible=dg elseif not dg then
h(di.Scale,g.Press,{Scale=di.Small})
task.delay(g.Press.Time,function()
if dj==di.Token then
di.Frame.Visible=false end end)else
task.delay(dh and g.Press.Time or 0,function()
if dj~=di.Token then
return end
di.Frame.Visible=true
h(di.Scale,g.Enter,{Scale=1})end)end end
local df={}
for dg=1,3 do
df[dg]=a("Frame",{AnchorPoint=Vector2.new(.5,.5),BorderSizePixel=0,Size=UDim2.fromOffset(3,3),ZIndex=5},db)
ab(df[dg],1)end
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
J(U,"Text",b.Initial(di and di.Name or y))end end
local di
local function dj(dk)
local dl=af.Strength(af.Ping)
local dm=af.Ping and tostring(math.floor(af.Ping+.5))or"--"
if E.mode=="Tuck"then
if dl~=E.sliverShown or dk then
E.sliverShown=dl
for dn,dp in ipairs(df)do
dp.BackgroundColor3=if dn<=math.max(1,dl)then af.StrengthColor(dl)else c.Glyph
dp.BackgroundTransparency=dn<=math.max(1,dl)and 0 or.6 end end
return end
X(dl,dk)
if Y.Text~=dm then
Y.Text=dm end
if di and E.mode=="List"then
di.Refresh(dl,dm,dk)end end
d(db,{BackgroundColor3=function()
task.defer(function()
if not f.Unloaded and G.Visible then
dj(true)end end)
return aU()end})
local dk,dl=Vector2.new(1,1),{0,0,0,0}
local function dm()
dk=F.AbsoluteSize
local dn,dp=s.ScreenGui.AbsolutePosition,F.AbsolutePosition
local dq=dp+dk-(dn+s.ScreenGui.AbsoluteSize)
dl={dn.Y-dp.Y-10,dq.X-10,dq.Y-10,dn.X-dp.X-10}
for dr,ds in ipairs(dl)do
dl[dr]=math.max(0,ds)end end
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
local du,dv=math.clamp(dt.X,0,dk.X),math.clamp(dt.Y,0,dk.Y)
local dw={dv,dk.X-du,dk.Y-dv,du}
local dx=k
for dy=2,4 do
if dw[dy]<dw[dx]then
dx=dy end end
local dy=({du,dv,dk.X-du,dk.Y-dv})[dx]
return dp(dx)+dy,dw[dx],dx end
local function dt(du,dv)
local dw=dq()
return du+math.floor((dv-du)/dw+.5)*dw end
local function du(dv)
local dw,dx=dr(dv)
local dy=dn(dw)
local dz=z.Rest.Length/2+z.Rest.Join+12
local dA,dB=dz,dy-dz
if f.IsMobile then
if dw==l then
dB=math.min(dB,dy*.56)end
if dw==n then
dA=math.max(dA,dy*.44)end
if dw==m then
dA,dB=math.max(dA,dy*.36),math.min(dB,dy*.64)end end
if dA>dB then
dA,dB=dy/2,dy/2 end
return dv+math.clamp(dx,dA,dB)-dx end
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
local dE=math.clamp(dD/dy,0,1)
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
local dy=math.max(1,#u.Tabs)*z.ListRow
return math.min(z.ListHead+dy+z.ListFoot,dk.Y-2*z.ListJoin-16)end
local dy={0,0,0,0}
local dz,dA={0,0,0,0},{0,0,0,0}
local dB,dC,dD=0,0,0
local function dE()
local dF=E.mode
if dF=="Window"then
local dG
dA[1],dA[2],dA[3],dA[4],dG=s.PillWindowRect(F)
dC,dD=f.CornerRadius*dG,0
return end
if not E.docked then
local dG,dH=c9,z.FloatHeight
if dF=="List"then
dG,dH=z.ListWidth,dx()end
local dI=math.clamp(E.at.X,dG/2+6,math.max(dG/2+6,dk.X-dG/2-6))
local dJ=math.clamp(E.at.Y,dH/2+6,math.max(dH/2+6,dk.Y-dH/2-6))
dA[1],dA[2],dA[3],dA[4]=dI-dG/2,dJ-dH/2,dI+dG/2,dJ+dH/2
dC,dD=dF=="List"and z.ListRadius or z.Rest.Radius,0
return end
local dG,dH=dr(E.s)
if dF=="List"then
local dI=dG%2==1
local dJ,dK=dI and z.ListWidth or dx(),dI and dx()or z.ListWidth
local dL=dJ/2
local dM=dn(dG)
dH=math.clamp(dH,dL+z.ListJoin+4,math.max(dL+z.ListJoin+4,dM-dL-z.ListJoin-4))
dA[1],dA[2],dA[3],dA[4]=dv(dG,dH-dL,dH+dL,dK+dl[dG])
dC,dD=z.ListRadius,z.ListJoin
return end
local dI=dF=="Tuck"and z.Tuck or z.Rest
local dJ,dK=dI.Depth,dI.Length
if dF=="Drag"then
dJ+=math.clamp((E.pull or 0)*.42,0,26)elseif dF=="Rest"then
dJ+=(E.near and 4 or 0)-(E.press and 3 or 0)end
dA[1],dA[2],dA[3],dA[4]=dw(E.s,dK,dJ)
local dL=math.min(dH,dn(dG)-dH)
local dM=dF=="Drag"and math.clamp(1-dL/(dK*.55),0,1)or 0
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
local dL,dM=self.s-self.sGoal,dF and ah.Quick or self.glide or ah.Glide
if math.abs(dL)>.3 or math.abs(self.sSpeed)>4 then
dH(function()
self.s,self.sSpeed=aa.Solve(self.s,self.sSpeed,self.sGoal,dM,1,dJ)end)
dK=true else
self.s,self.sSpeed=self.sGoal,0
dE()end
if self.corner~=dI then
dI=self.corner
self.Layout()end
local dN=self.mode=="Window"
for dO=1,4 do
local dP=dA[dO]-dy[dO]
if math.abs(dP)>.15 or math.abs(dz[dO])>3 then
local dQ=if dO<=2 then dP<0 else dP>0
dy[dO],dz[dO]=aa.Solve(dy[dO],dz[dO],dA[dO],dQ and not dN and ah.Quick or ah.Move,1,dJ)
dK=true else
dy[dO],dz[dO]=dA[dO],0 end end
if math.abs(dC-dB)>.1 then
dB+=(dC-dB)*(1-math.exp(-18*dJ))
dK=true else
dB=dC end
for dO,dP in ipairs(N)do
local dQ=dP.want or 0
if math.abs(dQ-dP.size)>.2 then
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
dK.want=math.clamp(math.min(dD+math.clamp(dX*.03,-5,16),dY-dR,dW),0,40)
if dD==0 then
dK.want=0 end
local dZ=math.floor(math.min(dK.size,math.max(0,dW))+.5)
dK.Place(J,dL,dM,dZ,math.max(dN,0)-dS,math.max(dO,0)-dT,math.min(dP,dk.X)-dS,math.min(dQ,dk.Y)-dT,dU)end
function E:Render()
local dK,dL,dM,dN=math.floor(dy[1]+.5),math.floor(dy[2]+.5),math.floor(dy[3]+.5),math.floor(dy[4]+.5)
dM,dN=math.max(dM,dK+4),math.max(dN,dL+4)
local dO=self.docked and self.mode~="Window"
local dP={dO and dL<=1,dO and dM>=dk.X-1,dO and dN>=dk.Y-1,dO and dK<=1}
local dQ=math.floor(math.min(dB,(dM-dK)/2,(dN-dL)/2)+.5)
local dR=dQ+1
local dS,dT=dP[n]and-dR or dK,dP[k]and-dR or dL
local dU,dV=dP[l]and dk.X+dR or dM,dP[m]and dk.Y+dR or dN
J(G,"Position",UDim2.fromOffset(dS,dT))
J(G,"Size",UDim2.fromOffset(dU-dS,dV-dT))
J(K,"CornerRadius",UDim.new(0,dQ))
J(L,"SliceScale",math.max(dQ,1)/e.SliceBaseRadius)
local dW=math.clamp(dQ*1.3,12,28)
J(H,"SliceScale",dW/e.GlowRingInset)
J(H,"Size",UDim2.new(1,dW*2,1,dW*2))
local dX,dY=(dP[n]and dR+dl[n]or 0),(dP[k]and dR+dl[k]or 0)
local dZ,d_=(dP[l]and dR+dl[l]or 0),(dP[m]and dR+dl[m]or 0)
J(P,"Position",UDim2.fromOffset(dX,dY))
J(P,"Size",UDim2.new(1,-dX-dZ,1,-dY-d_))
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
local d1=dG and self.mode~="Window"and math.abs(self.s-self.sGoal)<3 and math.abs(self.sSpeed)<40
for d2=1,4 do
d1=d1 and math.abs(dy[d2]-dA[d2])<2 end
if d1 then
local d2=dG
dG=nil
task.defer(d2)end end
local function dK()
aa.Wake(E)end
local dL,dM
local function dN(dO)
if dO then
pcall(task.cancel,dO)end end
local function dO(dP,dQ,dR)
if dP.Position==dQ then
return end
if dR and G.Visible then
h(dP,g.Hover,{Position=dQ})else
h(dP,g.Now,{Position=dQ})
dP.Position=dQ end end
local function dP()
local dQ=E.mode
local dR,dS,dT=dQ=="List",dQ=="Tuck",not E.docked
local dU=dr(E.s)
local dV=dT or dU%2==1
local dW=dQ=="Drag"and not dT and E.corner
local dX=not dR and not dS and dQ~="Window"
local dY,dZ=dc.Full.On,dc.Stats.On
local d_=dY or dc.Tuck.On or dc.List~=nil and dc.List.On
if dS then
for d0,d1 in ipairs(df)do
J(d1,"Position",UDim2.new(.5,dV and(d0-2)*7 or 0,.5,dV and 0 or(d0-2)*7))end elseif dX then
J(Z,"Visible",dT)
dh()
local d0,d1,d2
local d3=(z.Rest.Depth-z.Rest.Length)/2
if dW then
d0=UDim2.fromScale(.5,.5)elseif dT then
d0,d1,d2=UDim2.new(0,z.FloatHeight/2,.5,0),UDim2.new(1,-56,.5,0),UDim2.new(1,-26,.5,0)elseif dV then
d0,d1,d2=UDim2.new(.5,d3,.5,0),UDim2.new(.5,1,.5,0),UDim2.new(.5,29,.5,0)else
d0,d1,d2=UDim2.new(.5,0,.5,d3),UDim2.new(.5,0,.5,5),UDim2.new(.5,0,.5,29)end
for d4,d5 in ipairs{S,T,U}do
dO(d5,d0,dY)end
if d1 then
dO(W,d1,dY and dZ)
dO(Y,d2,dY and dZ)end
de("Stats",not dW)end
de("Full",dX,d_)
de("Tuck",dS,d_)
de("List",dR,d_)
local d0=dS and(f.IsMobile and 34 or 6)or 0
J(dg,"Position",UDim2.fromOffset(-d0,-d0))
J(dg,"Size",UDim2.new(1,d0*2,1,d0*2))
J(dg,"Visible",not dR and dQ~="Window")
af.CountFrames("pill",dR)end
E.Layout=dP
local dQ
local function dR()
dN(dL)
dL=task.delay(z.TuckAfter,function()
if not f.Unloaded and E.mode=="Rest"and E.docked and not E.press and not E.near then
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
return Vector2.new(dU.X,dU.Y)-F.AbsolutePosition end
local function dU()
local dV=a("Frame",{Name="List",BackgroundTransparency=1,Visible=false,ZIndex=6},P)
local dW=a("TextButton",{Name="Head",Text="",AutoButtonColor=false,BackgroundTransparency=1,Size=UDim2.new(1,0,0,z.ListHead),ZIndex=6},dV)
local dX=d(t(dW,{Text=y,TextSize=14,Position=UDim2.fromOffset(18,2),Size=UDim2.new(1,-52,1,0),ZIndex=7}),{TextColor3="TextPrimary"})
local dY,dZ=cq(dW,7)
dY.Position=UDim2.new(1,-22,.5,1)
for d_,d0 in ipairs(dZ)do
d(d0,{BackgroundColor3="TextMuted"})end
local d_=a("ScrollingFrame",{Name="Rows",BackgroundTransparency=1,BorderSizePixel=0,ScrollBarThickness=0,ScrollingDirection=Enum.ScrollingDirection.Y,Position=UDim2.fromOffset(0,z.ListHead),Size=UDim2.new(1,0,1,-z.ListHead-z.ListFoot),CanvasSize=UDim2.new(),ZIndex=6},dV)
local d0=a("Frame",{Name="Foot",BackgroundTransparency=1,AnchorPoint=Vector2.new(0,1),Position=UDim2.new(0,0,1,-4),Size=UDim2.new(1,0,0,26),ZIndex=6},dV)
d(a("Frame",{Name="Line",Position=UDim2.fromOffset(18,-5),Size=UDim2.new(1,-36,0,1),BackgroundTransparency=.86,BorderSizePixel=0,ZIndex=6},d0),{BackgroundColor3="Rim"})
local d1,d2=Q(d0)
d1.Position=UDim2.new(0,23,.5,0)
local function d3(d4,d5,d6,d7,d8)
return d(t(d0,{TextSize=12,FontFace=d8,AnchorPoint=Vector2.new(d5,0),Position=d4,Size=UDim2.new(0,56,1,0),TextXAlignment=d6,TextTruncate=Enum.TextTruncate.None,ZIndex=7}),{TextColor3=d7})end
local d4=d3(UDim2.fromOffset(35,0),0,Enum.TextXAlignment.Left,"TextPrimary",a_)
local d5=d3(UDim2.new(.5,14,0,0),.5,Enum.TextXAlignment.Center,"TextSecondary",ag)
local d6=d3(UDim2.new(1,-18,0,0),1,Enum.TextXAlignment.Right,"TextSecondary",ag)
local d7={Frame=dV,Title=dX}
function d7.Refresh(d8,d9,ea)
d2(d8,ea)
local eb=af.Clock(os.clock()-af.SessionStart):gsub("^00:","")
for ec,ed in pairs{[d4]=d9.." ms",[d5]=(af.Fps>0 and af.Fps or"--").." fps",[d6]=eb}do
if ec.Text~=ed then
ec.Text=ed end end end
local d8={}
function d7.Fill()
for d9,ea in ipairs(u.Tabs)do
local eb=d8[ea]
if not eb then
eb={}
eb.Button=a("TextButton",{Name="Tab_"..ea.Name,Text="",AutoButtonColor=false,BackgroundTransparency=1,Size=UDim2.new(1,0,0,z.ListRow),ZIndex=6},d_)
eb.Plate=d(a("Frame",{Position=UDim2.fromOffset(9,1),Size=UDim2.new(1,-18,1,-3),BorderSizePixel=0,BackgroundTransparency=1,ZIndex=6},eb.Button),{BackgroundColor3="LensTint"})
ab(eb.Plate,9)
eb.Tile=bh(eb.Button,6,24,24,7)
eb.Tile.Position=UDim2.new(0,27,.5,0)
eb.Open=aX(eb.Plate,9,6,true)
local ec=function()
return u.ActiveTab==ea and aq()or c.TextSecondary end
if ea.IconImage then
eb.Glyph=d(a("ImageLabel",{AnchorPoint=Vector2.new(.5,.5),Position=UDim2.new(0,27,.5,0),Size=UDim2.fromOffset(17,17),BackgroundTransparency=1,Image=ea.IconImage.Image,ImageRectOffset=ea.IconImage.ImageRectOffset,ImageRectSize=ea.IconImage.ImageRectSize,ScaleType=Enum.ScaleType.Fit,ZIndex=7},eb.Button),{ImageColor3=ec})else
eb.Mark=d(a("Frame",{AnchorPoint=Vector2.new(.5,.5),Position=UDim2.new(0,27,.5,0),Size=UDim2.fromOffset(22,22),BackgroundTransparency=.9,BorderSizePixel=0,ZIndex=6},eb.Button),{BackgroundColor3="LensTint"})
ab(eb.Mark,7)
eb.Glyph=d(t(eb.Button,{Text=b.Initial(ea.Name),TextSize=12,AnchorPoint=Vector2.new(.5,.5),Position=UDim2.new(0,27,.5,0),Size=UDim2.fromOffset(20,20),TextXAlignment=Enum.TextXAlignment.Center,ZIndex=7}),{TextColor3=ec})end
eb.Label=d(t(eb.Button,{Text=ea.Name,FontFace=ag,TextSize=f.IsMobile and 15 or 13,Position=UDim2.fromOffset(47,0),Size=UDim2.new(1,-63,1,0),ZIndex=7}),{FontFace=function()
return u.ActiveTab==ea and ai.Bold or ai.Medium end,TextColor3=function()
return u.ActiveTab==ea and c.TextPrimary or c.TextSecondary end})
function eb.Light(ed)
if ed then
ae"Hover"end
if u.ActiveTab==ea then
return end
h(eb.Plate,ed and g.Hover or g.Leave,{BackgroundTransparency=ed and.92 or 1})end
eb.Button.MouseEnter:Connect(function()
if not dF then
eb.Light(true)end end)
eb.Button.MouseLeave:Connect(function()
if not dF then
eb.Light(false)end end)
function eb.Pick()
ea:Show()
f:Toggle(true)end
eb.Button.MouseButton1Click:Connect(eb.Pick)
d8[ea]=eb end
local ec=u.ActiveTab==ea
eb.Button.Position=UDim2.fromOffset(0,(d9-1)*z.ListRow)
eb.Plate.BackgroundTransparency=1
eb.Open.Visible,eb.Tile.Visible=ec,ec
if eb.Mark then
eb.Mark.Visible=not ec end
eb.Label.FontFace=ec and ai.Bold or ai.Medium
eb.Label.TextColor3=ec and c.TextPrimary or c.TextSecondary
eb.Glyph[ea.IconImage and"ImageColor3"or"TextColor3"]=ec and aq()or c.TextSecondary end
d_.CanvasSize=UDim2.fromOffset(0,#u.Tabs*z.ListRow)end
dW.InputBegan:Connect(function(d9)
dS(d9)end)
d0.InputBegan:Connect(function(d9)
dS(d9)end)
dW.MouseButton1Click:Connect(function()
if not E.carried then
f:Toggle(true)end end)
local d9
function d7.Point(ea)
local eb=ea+F.AbsolutePosition-d_.AbsolutePosition
local ec=eb.X>0 and eb.Y>0 and eb.X<d_.AbsoluteSize.X and eb.Y<d_.AbsoluteSize.Y
local ed=ec and u.Tabs[math.floor((eb.Y+d_.CanvasPosition.Y)/z.ListRow)+1]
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
ea=eb and at.InputBegan:Connect(function(ec)
if not aw(ec)and ec.UserInputType~=Enum.UserInputType.MouseButton2 or dF or E.mode~="List"then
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
dd("List",di.Frame,.94)end
di.Fill()
local dV=dr(E.s)
local dW=di.Frame
dW.Size=UDim2.fromOffset(z.ListWidth,dx())
local dX=not E.docked or dV%2==1
dW.AnchorPoint=Vector2.new(if dV==n and E.docked then 1 elseif dX then.5 else 0,if dV==k and E.docked then 1 elseif dX and E.docked then 0 else.5)
dW.Position=UDim2.fromScale(dW.AnchorPoint.X,dW.AnchorPoint.Y)
dN(dL)
E.near,dG=false,nil
ae"Open"
dQ"List"
task.defer(function()
if E.mode=="List"then
di.Watch(true)end end)end
local function dV()
return Vector2.new((dy[1]+dy[3])/2,(dy[2]+dy[4])/2)end
local function dW()
local dX,dY=dr(E.sGoal)
ak.Pill=if E.docked then string.format("%s:%.4f",o[dX],dY/dn(dX))else string.format("Float:%.4f:%.4f",E.at.X/dk.X,E.at.Y/dk.Y)
a5()end
local dX={Vector2.new(1,0),Vector2.new(0,1),Vector2.new(-1,0),Vector2.new(0,-1)}
local function dY(dZ,d_)
E.docked,E.pull,E.sSpeed=dZ,0,0
if dZ then
E.s,E.sGoal=d_,d_ end
ae"Tick"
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
E.pull=math.max(0,d1-z.Rest.Depth/2)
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
local d2=du(E.s+math.clamp(d1*r,-520,520))
local d3=d2-E.s
E.glide=ah.Glide
E.sSpeed,E.sGoal=0,d2
if d3*d1>0 then
local d4=math.clamp(math.abs(d1/d3),1/r,math.sqrt(ah.Move))
E.glide,E.sSpeed=d4*d4,math.clamp(d1,-math.abs(d4*d3),math.abs(d4*d3))end
ae"ToggleOff"else
local d1=d0*r
if d1.Magnitude>260 then
d1=d1.Unit*260 end
E.at+=d1
dE()
E.at=Vector2.new((dA[1]+dA[3])/2,(dA[2]+dA[4])/2)
for d2=1,4 do
dz[d2]=d2%2==1 and d0.X or d0.Y end
local d2={dA[2],dk.X-dA[3],dk.Y-dA[4],dA[1]}
local d3=k
for d4=2,4 do
if d2[d4]<d2[d3]then
d3=d4 end end
if d2[d3]<z.Magnet then
local d4=({E.at.X,E.at.Y,dk.X-E.at.X,dk.Y-E.at.Y})[d3]
dY(true,du(dp(d3)+math.clamp(d4,1,dn(d3)-1)))end end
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
if not aw(d0)then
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
dM=task.delay(q,function()
if dF~=d4 or d4.moved or f.Unloaded then
return end
E.OpenList()
d4.list=E.mode=="List"end)end
aB(d0,function(d5)
if dF~=d4 or E.mode=="Window"or E.mode=="Hidden"then
return end
local d6=dT(d5)
if d4.list then
d4.moved=d4.moved or(d6-d3).Magnitude>10
if d4.moved then
di.Point(d6)end
return end
if not d4.moved then
if(d6-d3).Magnitude<(d2 and 10 or e.TapSlop)then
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
if f.Unloaded or E.mode=="Window"or E.mode=="Hidden"then
return end
if d4.list then
if not d6 then
di.LetGo()end elseif d4.moved then
d_(d5)else
dK()
if d6 and E.mode=="Drag"then
d_(Vector2.zero)elseif not d1 and not d6 then
f:Toggle(true)end end end)end
dg.InputBegan:Connect(dS)
dg.MouseEnter:Connect(function()
if at:GetLastInputType()==Enum.UserInputType.Touch then
return end
E.near=true
if E.mode=="Tuck"then
dQ"Rest"else
dK()end end)
dg.MouseLeave:Connect(function()
if not E.near then
return end
E.near=false
dK()
if E.mode=="Rest"then
dR()end end)
af.OnTick(function()
if G.Visible and E.mode~="Window"and E.mode~="Drag"then
dj()end end)
local d0={}
local function d1(d2,d3)
for d4,d5 in ipairs(d0)do
d5:Cancel()end
table.clear(d0)
for d4,d5 in ipairs{{I,"BackgroundTransparency",0},{M,"Transparency",bd()},{L,"ImageTransparency",.8},{H,"ImageTransparency",c.ShadowTransparency}}do
local d6=1-(1-d5[3])*d2
if d3 then
table.insert(d0,h(d5[1],d3,{[d5[2]]=d6}))else
d5[1][d5[2]]=d6 end end end
local function d2()
dE()
for d3=1,4 do
dy[d3],dz[d3]=dA[d3],0 end
dB=dC
E:Render()end
local function d3()
dm()
local d4,d5,d6=tostring(ak.Pill):match"^(%a+):([%d%.]+):?([%d%.]*)$"
d5,d6=tonumber(d5),tonumber(d6)
if d4=="Float"and d5 and d6 then
E.docked,E.at=false,Vector2.new(math.clamp(d5,0,1)*dk.X,math.clamp(d6,0,1)*dk.Y)
E.s=dp(l)+dk.Y/2 else
local d7=table.find(o,d4)or l
local d8=table.find(o,d4)and d5 or(f.IsMobile and.38 or.46)
E.docked=true
E.s=du(dp(d7)+math.clamp(d8,.01,.99)*dn(d7))end
E.sGoal,E.sSpeed=E.s,0 end
function E:Cling(d4,d5)
dm()
local d6=d4==l and d5 or dk.Y-d5
self.docked=true
self.s=du(dp(d4)+math.clamp(d6,1,dk.Y-1))
self.sGoal,self.sSpeed=self.s,0
dW()end
function E:Pour(d4)
dm()
da()
self.opening=nil
if self.mode=="Hidden"then
self.mode="Window"
dP()
d2()
d1(0)
G.Visible=true end
d1(1,g.Press)
task.delay(g.Press.Time,d4)end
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
d1(0,g.Hover)
local d9=B
task.delay(g.Hover.Time,function()
if d9~=B or self.mode~="Window"then
return end
self:Hide()end)end end
function E:Hide()
dN(dL)
dN(dM)
if di then
di.Watch(false)end
af.CountFrames("pill",false)
G.Visible=false
self.mode,self.opening,dG,self.near="Hidden",nil,nil,false end
function E:Beside(d4,d5)
return dr(self.sGoal)==d4 and dA[4]>dk.Y-d5 end
function E:Retitle()
Z.Text=y
if di then
di.Title.Text=y end
da()
if self.mode~="Hidden"then
dP()
dK()end end
function E:Refit()
local d4,d5=dr(self.sGoal)
local d6=d5/math.max(1,dn(d4))
local d7,d8=self.at and self.at.X/dk.X,self.at and self.at.Y/dk.Y
dm()
self.s=du(dp(d4)+d6*dn(d4))
self.sGoal,self.sSpeed=self.s,0
if self.at then
self.at=Vector2.new(d7*dk.X,d8*dk.Y)end
if self.mode=="List"then
dQ"Rest"end
if self.mode~="Hidden"then
d2()end end
f:OnUnload(function()
dN(dL)
dN(dM)
if di then
di.Watch(false)end
F:Destroy()end)
s.ScreenGui:GetPropertyChangedSignal"DisplayOrder":Connect(function()
F.DisplayOrder=s.ScreenGui.DisplayOrder+1 end)
bP(F)
d3()
E.Shape,E.Gui=G,F
return E end
local function E()
if not C and not f.Unloaded then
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
local H,I,J=v.Position,v.Size,a9.CurrentCamera and a9.CurrentCamera.ViewportSize
if not F or F.At~=H or F.Extent~=I or F.Screen~=J or F.DPI~=f.DPIScale then
local K=v.AbsolutePosition+v.AbsoluteSize/2-G.AbsolutePosition
local L=s:FitScale()
F={At=H,Extent=I,Screen=J,DPI=f.DPIScale,Middle=K,Scale=L}end
local K,L=F.Middle,Vector2.new(I.X.Offset,I.Y.Offset)*F.Scale/2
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
ae"Open"
K:Grow(function()
if I~=B then
return end
local L=s:FitScale()
w.Scale=L*.96
v.Visible=true
h(w,g.Hover,{Scale=L})end)elseif v.Visible or not J then
if s.BeforePour then
s.BeforePour(K)end
s.BeforePour=nil
ae"Close"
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
f.Toggled=false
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
function f:Toggle(i)
if self.Unloaded or not self.Window then
return end
if i==nil then
i=not self.Toggled end
local j=self.Window._W
if j and j.Customizing and not i then
j.Customizing.Close(true)end
self.Toggled=i
if not i then
al.Release()end
self.Window:_setVisible(i)end
function f:_showLook(i,j)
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
c[o]=p end
ba()
bL()
self:UpdateKeybindFrame()
local o=self.Window and self.Window._W
if o and o.Customizing then
o.Customizing.Refresh()end end
if bA()then
k=true end
local o=self.Window
local p=o and o._W
if k then
ac.Apply()end
if p and k then
o:SetCornerRadius(i.set.WindowCorner or p.Info.OwnCornerRadius)end
if j and j>0 then
local q,r,s={},0,0
for t in pairs(l)do
q[t]=c[t]end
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
local v=p and p.Holder.Visible and ch(o)
self.ThemeMorph=aP.Heartbeat:Connect(function(w)
r+=w
if r>=j then
self.ThemeMorph:Disconnect()
self.ThemeMorph=nil
return n()end
if r-s<1/61 then
return end
s=r
local x=b9:GetValue(r/j,Enum.EasingStyle.Quint,Enum.EasingDirection.Out)
for y,z in pairs(l)do
local A=q[y]
if typeof(A)=="number"then
c[y]=A+(z-A)*x elseif A then
c[y]=A:Lerp(z,x)end end
for y,z in pairs(u)do
local A={}
for B=0,4 do
local C=B/4
A[B+1]=ColorSequenceKeypoint.new(C,b.Sample(z.a.Stops,C):Lerp(b.Sample(z.b.Stops,C),x))end
b.Painted[y]={Sequence=ColorSequence.new(A),Color=z.b.Color,Stops=z.b.Stops,Angle=z.a.Angle+(z.b.Angle-z.a.Angle)*x}end
ba(true,not(p and p.Holder.Visible),v and v())end)else
n()end
if p then
p:OnThemeChanged()
if o.OnThemeChanged then
task.spawn(o.OnThemeChanged,self.Theme)end end end
function f:_mayRestyle()
return not b.Current.mine or self.PlayerActed==true end
function f:SetTheme(i)
if self.Unloaded then
return false end
local j=b.Find(i)
if not j and not rawget(au,i)then
return i==b.DEFAULT_NAME end
if not self:_mayRestyle()then
return true end
local k=j and b.Copy(j.look)or{base=i,paint={},set={}}
k.name,k.mine=i,j~=nil
self.AccentGradient=nil
self:_showLook(k,ca)
b.Save()
return true end
function f:SetAccentGradient(i)
self.AccentGradient=i
if not self:_mayRestyle()then
return end
local j
if i then
j={}
for k,l in ipairs(i.Keypoints)do
table.insert(j,{color=l.Value,position=l.Time})end end
b.Current.paint.Accent=j and{stops=j,angle=0}or nil
local k,l=b.Resolve(b.Current)
b.Painted=l
c.Accent,c.AccentDeep=k.Accent,k.AccentDeep
ba(true)
local m=self.Window and self.Window._W
if m and m.Customizing then
m.Customizing.Refresh()end end
function f:FactoryReset()
c5()
bX()
self.AccentGradient=nil
self:_showLook({base=b.START,paint={},set={}},ca)
b.Save()
return true end
local i={BackgroundColor="PaneMid",MainColor="PaneTop",AccentColor="AccentDeep",OutlineColor="Rim",FontColor="TextPrimary",RedColor="Danger",DarkColor="PaneBottom"}
function f:ApplyScheme(j)
if typeof(j)~="table"then
return false end
if not self:_mayRestyle()then
return true end
local k=b.Copy(b.Current)
k.tokens=k.tokens or{}
for l,m in pairs(j)do
local n=i[l]or l
local o=c[n]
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
l.Deep=m and l.PaneMid:Lerp(Color3.new(),.62)or Color3.new(1,1,1)
l.CardFill=j.CardFill or(m and.5 or.64)
l.Ink=(l.PaneBottom or c.PaneBottom):Lerp(Color3.new(),m and.3 or.8)end
if j.PaneTransparency and not j.WindowClear then
l.WindowClear,l.PopupClear=math.min(j.PaneTransparency*.5,.16),0 end
self:_showLook(k)
if self.PlayerActed then
b.Save()end
return true end
function f:GetScheme()
local j={}
for k,l in pairs(c)do
j[k]=l end
return j end
function f:SetCursor()
return true end
function f:SetDPIScale(j)
self.DPIScale=j/100
if self.Window then
self.Window:_rescale()end end
function f:OnUnload(j)
table.insert(self.UnloadSignals,j)end
function f:Unload()
if self.Unloaded then
return end
if self.Window and self.Window._W.Customizing then
self.Window._W.Customizing.Close(true)end
self.Unloaded=true
if self.ThemeMorph then
self.ThemeMorph:Disconnect()end
aa.Stop()
af.Stop()
al.Stop()
for j in pairs(table.clone(bO))do
j()end
for j,k in ipairs(self.Signals)do
pcall(function()
k:Disconnect()end)end
for j,k in ipairs(self.UnloadSignals)do
task.spawn(k)end
if self.ScreenGui then
pcall(function()
self.ScreenGui:Destroy()end)end
table.clear(aO)
table.clear(aJ)
if aA then
pcall(function()
aA:Destroy()end)end
if a7 then
pcall(function()
a7:Destroy()end)end
for j,k in pairs(bl)do
pcall(function()
k:Destroy()end)
bl[j]=nil end
table.clear(self.Registry)
table.clear(a0)
table.clear(bt)
table.clear(bH)
table.clear(a1.Members)
table.clear(ac.Bound)
table.clear(aR)
table.clear(aj.New)
table.clear(aj.Lists)end
cH.Library=f
return f end
