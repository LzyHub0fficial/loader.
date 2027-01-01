-- Blox Fruits (redz hub) - SATU FILE: UI + fitur, tanpa loader
-- Digabung dari Scripts-main.zip: Library/main.luau (UI), Icons, Quests,
-- GuideModule, Codes.json tertanam di bawah.
-- PENTING: Games/BloxFruits.luau di zip DAN di repo tlredz/Scripts kosong
-- (0 byte), jadi wiring fitur aslinya tidak ada di sumber. Bagian fitur di
-- file ini ditulis ulang di atas UI library-nya (auto farm mob terdekat,
-- codes, WalkSpeed/JumpPower, NoClip, Fly, AntiAFK, rejoin/server hop)
-- dan BELUM teruji di dalam game.

local Settings = {
    JoinTeam = "Pirates", -- "Pirates" / "Marines"
    Translator = true,
}

-- ================= UI LIBRARY (Library/main.luau) =================
local Library = (function()

























local a=cloneref or(function(...)return...end)

local b=delfolder or deletefolder
local c=delfile or deletefile
local d=makefolder
local e=writefile
local f=readfile

local g=setmetatable({},{
__index=function(g,h)
rawset(g,h,a(game:GetService(h)))
return rawget(g,h)
end
})

local h=g.MarketplaceService
local i=g.UserInputService
local j=g.TweenService
local k=g.HttpService
local l=g.RunService
local m=g.Players

local n=l.Heartbeat

local o=m.LocalPlayer
local p=o:GetMouse()

local q=(gethui or function()return g.CoreGui end)()

local r={
Darker={
Colors={
Background=ColorSequence.new{
ColorSequenceKeypoint.new(0.00,Color3.fromRGB(25,25,25)),
ColorSequenceKeypoint.new(0.50,Color3.fromRGB(32.5,32.5,32.5)),
ColorSequenceKeypoint.new(1.00,Color3.fromRGB(25,25,25))
},
Primary=Color3.fromRGB(88,101,242),
OnPrimary=Color3.fromRGB(61,67,135),
ScrollBar=Color3.fromRGB(1,76,105),
Stroke=Color3.fromRGB(45,45,45),

Error=Color3.fromRGB(255,102,102),
Icons=Color3.fromRGB(232,233,235),

JoinButton=Color3.fromRGB(37,128,69),
Link=Color3.fromRGB(40,150,255),

Dialog={
Background=Color3.fromRGB(28,28,28)
},
Buttons={
Holding=Color3.fromRGB(34,34,34),
Default=Color3.fromRGB(28,28,30)
},
Border={
Holding=Color3.fromRGB(60,60,60),
Default=Color3.fromRGB(38,38,38),
},
Text={
Default=Color3.fromRGB(255,255,255),
Dark=Color3.fromRGB(200,200,200),
Darker=Color3.fromRGB(175,175,175),
},
Slider={
SliderBar=Color3.fromRGB(1,76,105),
SliderNumber=Color3.fromRGB(232,233,235),
},
Dropdown={
Holder=Color3.fromRGB(30,30,30),
}
},
Icons={
Error="rbxassetid://10709752996",
Button="rbxassetid://10709791437",
Close="rbxassetid://10747384394",
TextBox="rbxassetid://15637081879",
Search="rbxassetid://10734943674",
Keybind="rbxassetid://10734982144",
Dropdown={
Open="rbxassetid://10709791523",
Close="rbxassetid://10709790948"
}
},
Font={
Normal=Enum.Font.BuilderSans,
Medium=Enum.Font.BuilderSansMedium,
Bold=Enum.Font.BuilderSansBold,
ExtraBold=Enum.Font.BuilderSansExtraBold,
SliderValue=Enum.Font.FredokaOne
},
BackgroundTransparency=0.03
}
}

for s,t in r do
t.Name=s
table.freeze(t)
end

local s={
Information={
Version="v2.0.1",
GitHubOwner="tlredz"
},
Default={
Theme="Darker",
UISize=UDim2.fromOffset(550,380),
TabSize=160
},

Themes=r,

Connections={},
Options={},
Icons={},
Tabs={}
}

s.Info=s.Information
s.Save=s.Default

local t=workspace.CurrentCamera.ViewportSize local u=function(

u, v, w)
table.insert(s.Connections,u[w or"Connect"](u,v))end


local v={}
v.__index=v local w=function(

w, x)
for y in x:gmatch"[^%.]+"do
w=w[y]
end

return w end local x=function(


x, y, z, A)
if not A then
A=s.CurrentTheme
end

x[y]=w(A,if type(z)=="function"then z()else z)end local y=function(


y, z, A)
for B,C in A do
x(z,B,C,y)
end end local z=function(


z, A)
if d then
local B=z:split"/"
B[#B]=nil

local C=table.concat(B,"/")

if C~=""and(isfolder==nil or not isfolder(C))then
d(C)
end
end

e(z,A)end


local A=false

local B={
MAX_SCALE=1.6,
MIN_SCALE=0.6,

TEXTBOX={
PLACEHOLDER_TEXT="Input"
}
}

function v:add(C,D)
self.Descendants[D]=C

if self.IS_RENDERING then
y(s.CurrentTheme,C,D)
end
end

function v:update()
if self.IS_RENDERING and not self.UPDATED_OBJECTS then
local C=s.CurrentTheme
self.UPDATED_OBJECTS=true

for D,E in self.Descendants do
local F=typeof(E)
if F=="table"then E:update()continue end

y(C,E,D)
end
end
end

function v:destroy()
local C=self.Parent and table.find(self.Parent.Descendants)

if C then
table.remove(self.Parent.Descendants,C)
end

table.clear(self.Descendants)
setmetatable(self,nil)
end

function v:changeRendering(C)
if self.IS_RENDERING~=C then
self.IS_RENDERING=C
self.UPDATED_OBJECTS=false
end
end

function v:new()
local C=setmetatable({
IS_RENDERING=true,
UPDATED_OBJECTS=false,
Descendants={},
Parent=self.Descendants~=nil and self or nil
},v)

if self.Descendants then
table.insert(self.Descendants,C)
end

return C
end

local C=v:new()

local D,E={}do
local F={}

local G={}do
G.ElementsTable={
Corner=function(H)
return E("UICorner",{
CornerRadius=H or UDim.new(0,8)
})
end,
Stroke=function(H,I)
return E("UIStroke",{
Color=H or Color3.fromRGB(60,60,60),
Thickness=I or 1
})
end,
Image=function(H)
return E("ImageLabel",{
Image=H or"",
BackgroundTransparency=1,
Size=UDim2.fromScale(1,1)
})
end,
Button=function()
return E("TextButton",{
Text="",
Size=UDim2.fromScale(1,1),
AutoButtonColor=false
})
end,
Padding=function(H,I,J,K)
return E("UIPadding",{
PaddingLeft=H or UDim.new(0,10),
PaddingRight=I or UDim.new(0,10),
PaddingTop=J or UDim.new(0,10),
PaddingBottom=K or UDim.new(0,10)
})
end,
ListLayout=function(H)
return E("UIListLayout",{
Padding=H or UDim.new(0,5)
})
end,
Text=function(H)
return E("TextLabel",{
BackgroundTransparency=1,
Text=H or""
})
end,
Gradient=function(H)
return E("UIGradient",{
Color=H
})
end
}

function G:Create(H,I,...)
local J=self.ElementsTable[I]

if J then
local K=J(...)
K.Parent=H
return K
end
end
end

local H={}

function H:Childs(I)
for J=1,#I do
I[J].Parent=self
end
end

function H:Elements(I)
for J,K in pairs(I)do
if type(K)=="table"then
D.SetProperties(G:Create(self,J),K)
else
G:Create(self,J,K)
end
end
end

function H:ThemeTag(I)
local J=I.OBJECTS
I.OBJECTS=nil
return(J or C):add(self,I)
end

function D:SetProperties(I)
for J,K in pairs(I)do
if H[J]then
H[J](self,K)
else
self[J]=K
end
end
end

function D:SetValues(...)
local I=self

for J,K in{...}do
local L=typeof(K)

if L=="table"then
D.SetProperties(I,K)
else
I[if L=="string"then"Name"else"Parent"]=K
end
end

return I
end

local I

function D:Draggable(J,K,L)
local M,N,O,P
local Q=K or 0.28
local R=0
local S local T=function(

T)
local U=T.Position-N
local V
R=tick()

if L then
V=L(
O.X.Scale,O.X.Offset+U.X/J.Scale,
O.Y.Scale,O.Y.Offset+U.Y/J.Scale
)
else
V=UDim2.new(
O.X.Scale,O.X.Offset+U.X/J.Scale,
O.Y.Scale,O.Y.Offset+U.Y/J.Scale
)
end
self.Position=self.Position:Lerp(V,Q)end local U=function()



while I==self do
if(tick()-R)>=1 then
S()
break
end
task.wait()
end end


local V={
[Enum.UserInputType.MouseButton1]=true,
[Enum.UserInputType.Touch]=true
}

local W={
[Enum.UserInputType.MouseMovement]=true,
[Enum.UserInputType.Touch]=true
}

u(self.InputBegan,function(X)
if A==false and I==nil and V[X.UserInputType]then
N=X.Position
O=self.Position
I=self
R=tick()
A=true

local Y;

function S()
A=false
I=nil
Y:Disconnect()
end

task.spawn(U)

Y=X.Changed:Connect(function()
if X.UserInputState==Enum.UserInputState.End then
S()
end
end)
end
end)

u(i.InputChanged,function(X)
if I==self and W[X.UserInputType]then
T(X)
end
end)
end

function D:CreateNewTemplate(J)
return D.CloneObject(F[self],J)
end

function D.new(J,...)
return D.SetValues(Instance.new(J),...)
end

E=D.new
end local F=function(

F)
if F==nil then
return{}
end

if type(F)~="function"and type(F)~="table"then
error(`Failed to get Callback: 'function', or 'table' expected, got {typeof(F)}`,2)
end

if type(F)~="function"then
local G=F[1]
local H=F[2]

F=function(I)
G[H]=I
end
end

return table.pack(F)end local G=function(


G, ...)
for H=1,#G do
task.spawn(G[H],...)
end end


local H="redz-library-v5"
local I=q:FindFirstChild(H)

if not I then
I=E("ScreenGui",H,q,{
IgnoreGuiInset=true
})
end local J=function(

J, K, L, M, ...)
local N=TweenInfo.new(M,EasingStyle or Enum.EasingStyle.Quint,...)

return j:Create(J,N,{
[K]=L
})end local K=function(


K)
local L={}
for M=1,#K do
rawset(L,K[M],true)
end
return L end


local L=K(string.split"\n\t,_:;()[]#&=!. \"'*^<>$")local M=function(

M)
return string.gsub(M:lower(),".",function(N)
return L[N]and""or N
end)end local N=function(


N)
local O,P,Q=tostring(N),"",0

for R=#O,1,-1 do
P=O:sub(R,R)..P
Q+=1

if R>1 and Q%3==0 then
P=","..P
end
end

return P end local O=function(


O)
local P="rbxassetid://"
return O:sub(1,#P)==P end local P=function(


P)
return(t.Y/450)*P end local Q=function(


Q)
local R=math.floor(Q/60)
local S=math.floor(Q/60/60)
Q=math.floor((Q-(R*60))*10)/10
R=R-(S*60)

if S>0 then
return`{S}h {R}m {math.floor(Q)}s`
elseif R>0 then
return`{R}m {math.floor(Q)}s`
else
return tostring(Q)
end end


local R={}do
local S={}
local T={}
local U={}
local V={}

local W
local X
local Y
local Z
local _
local aa
local ab
local ac
local ad
local ae

local af=""

local ag={SelectedTab=1,Minimized=false}
ag.__index=ag

local ah={}
ah.__index=ah

local ai={}
ai.__index=ai

local aj={}
aj.__index=aj

local ak={}do local al=function()

local al={}
al.__index=function(am,an)
return al[an]or rawget(ai,an)
end

return al end


local am=al()
ak.TextBox=am

local an=al()
ak.Toggle=an

local ao=al()
ak.Slider=ao

local ap=al()
ak.Dropdown=ap

local aq=al()
ak.Keybind=aq

local ar=al()
ak.Dialog=ar local as=function()


Z.Closed=true
Z.Closing=false
setmetatable(Z,nil)

Z=nil
aa.Parent=nil end local at=function()



if Z~=nil then
Z:Close()
end end


function ar:NewOption(au)
local av=au[1]or au.Name or au.Title
local aw=F(au[2]or au.Callback)

table.insert(aw,at)

assert(type(av)=="string",`"Dialog.NewOption.Name". 'string' expected, got {typeof(av)}`)

local ax=E("TextButton",{
AutoButtonColor=false,
Size=UDim2.fromScale(0.2,1),
BackgroundTransparency=1,
TextSize=10,
Text=av,
Elements={
Corner=UDim.new(1,0)
},
ThemeTag={
BackgroundColor3="Colors.Buttons.Default",
TextColor3="Colors.Text.Dark",
Font="Font.Normal"
}
})

local ay=J(ax,"BackgroundTransparency",0,0.3)
local az=J(ax,"BackgroundTransparency",1,0.3)

u(ax.MouseLeave,function()az:Play()end)
u(ax.MouseEnter,function()ay:Play()end)
u(ax.Activated,function()G(aw)end)

ax.Parent=aa.Template.Options
end

function ar:Close(au)
if self.Closed or self.Closing or Z~=self then
return nil
end

self.Closing=true

local av=J(self.TEMPLATE,"Size",self.NEW_SIZE,0.1)
av:Play()

if au then
av.Completed:Wait()
as()
else
u(av.Completed,as)
end
end

function ar.new(au,av)
return setmetatable({
TITLE_LABEL=au,
DESCRIPTION_LABEL=au,
Content=au.Text,
Title=av.Text,

Closed=false,
Closing=false,
Kind="Dialog"
},ar)
end

function ap:SetEnabled(au)
assert(type(au)=="table",`"Dropdown.SetEnabled[param 1]". 'table' expected, got {typeof(au)}`)

self.SET_ENABLED_OPTIONS(au)
end

function ap:Clear()
self.CLEAR_DROPDOWN()
end

function ap:NewOptions(...)
self:Clear()
self:Add(...)
end

function ap:GetOptionsCount()
return#self.DROPDOWN_OPTIONS
end

function ap:Remove(...)
local au={...}
assert(#au>0,"'Dropdown.Remove' requires one or more options.")

for av,aw in au do
self.REMOVE_DROPDOWN_OPTION(aw)
end
end

function ap:Add(...)
local au={...}
assert(#au>0,"'Dropdown.Add' requires one or more options.")

for av,aw in au do
self.ADD_DROPDOWN_OPTION(aw)
end
end

function ap.new(au,av,aw,ax,ay)
return setmetatable({
CALLBACKS=ay,

DESTROY_ELEMENT=av,
VISIBLE_ELEMENT=av,

TITLE_LABEL=aw,
DESCRIPTION_LABEL=ax,
Description=ax.Text,
Title=aw.Text,

Parent=au,
Kind="Dropdown"
},ap)
end

function ao:SetValue(au)
assert(type(au)=="number",`"Slider.SetValue". 'number' expected, got {typeof(au)}`)

if self.Value~=au then
self.WHEN_VALUE_CHANGED(au)
end
end

function ao.new(au,av,aw,ax,ay)
return setmetatable({
CALLBACKS=ay,

DESTROY_ELEMENT=av,
VISIBLE_ELEMENT=av,

TITLE_LABEL=aw,
DESCRIPTION_LABEL=ax,
Description=ax.Text,
Title=aw.Text,

Parent=au,
Kind="Slider"
},ao)
end

function an:SetValue(au)
assert(type(au)=="boolean",`"Toggle.SetValue". 'boolean' expected, got {typeof(au)}`)

if self.Value~=au then
self.Value=au
self.WHEN_VALUE_CHANGED(au)
end
end

function an.new(au,av,aw,ax,ay,az)
return setmetatable({
CALLBACKS=az,
WHEN_VALUE_CHANGED=ay,

DESTROY_ELEMENT=av,
VISIBLE_ELEMENT=av,

TITLE_LABEL=aw,
DESCRIPTION_LABEL=ax,
Description=ax.Text,
Title=aw.Text,

Parent=au,
Kind="Toggle"
},an)
end

function am:SetText(au)
assert(type(au)=="string",`"TextBox.SetText". 'string' expected, got {typeof(au)}`)

self.TEXTBOX.Text=au
return self
end

function am:SetPlaceholder(au)
assert(type(au)=="string",`"TextBox.SetPlaceholder". 'string' expected, got {typeof(au)}`)

self.TEXTBOX.PlaceholderText=au
return self
end

function am:CaptureFocus()
self.TEXTBOX:CaptureFocus()
return self
end

function am:Clear()
self.TEXTBOX.Text=""
return self
end

function am:SetTextFilter(au)
if au~=nil then
assert(type(au)=="function",`"TextBox.SetTextFilter[param 1]". 'function', or 'nil' expected, got {typeof(au)}`)
end

self.TEXTBOX_TEXT_FILTER=au
return self
end

function am.new(au,av,aw,ax,ay,az)
return setmetatable({
Title=av.Text,
Description=aw.Text,
DESCRIPTION_LABEL=aw,
TITLE_LABEL=av,

CALLBACKS=az,
DESTROY_ELEMENT=ax,
VISIBLE_ELEMENT=ax,

TEXTBOX=ay,
BUTTON=ax,

Parent=au,
Kind="TextBox"
},am)
end

am.Set=am.SetText
an.Set=an.SetValue
ao.Set=ao.SetValue
end local al=function(

al, am, an)
local ao=E("TextButton","Button",an,{
Size=UDim2.new(1,0,0,24),
AutoButtonColor=false,
Text="",
Elements={
Corner=UDim.new(0,6)
},
ThemeTag={
BackgroundColor3="Colors.Buttons.Default"
},
Childs={
E("TextLabel","Title",{
BackgroundTransparency=1,
Font=Enum.Font.GothamMedium,
Text=am.Title,
TextSize=10,
TextXAlignment=Enum.TextXAlignment.Left,
TextTransparency=(FirstTab and 0.3)or 0,
TextTruncate=Enum.TextTruncate.AtEnd,
ThemeTag={
TextColor3="Colors.Text.Default"
}
})
}
})

local ap=E("Frame",ao,{
Position=UDim2.new(0,1,0.5,0),
AnchorPoint=Vector2.new(0,0.5),
Size=UDim2.fromOffset(4,4),
BackgroundTransparency=1,
ThemeTag={
BackgroundColor3="Colors.Primary"
},
Elements={
Corner=UDim.new(0.5,0)
}
})

local aq=E("ScrollingFrame","Container",{
Size=UDim2.new(1,0,1,0),
Position=UDim2.new(0,0,1),
AnchorPoint=Vector2.new(0,1),
ScrollBarThickness=1.5,
BackgroundTransparency=1,
ScrollBarImageTransparency=0.2,
AutomaticCanvasSize=Enum.AutomaticSize.Y,
ScrollingDirection=Enum.ScrollingDirection.Y,
BorderSizePixel=0,
CanvasSize=UDim2.new(),
ThemeTag={
ScrollBarImageColor3="Colors.ScrollBar"
},
Elements={
Padding={
PaddingLeft=UDim.new(0,10),
PaddingRight=UDim.new(0,10),
PaddingTop=UDim.new(0,10),
PaddingBottom=UDim.new(0,10)
},
ListLayout={
Padding=UDim.new(0,5)
}
}
})

local ar=E("ImageLabel",ao,{
Position=UDim2.new(0,8,0.5),
Size=UDim2.new(0,13,0,13),
AnchorPoint=Vector2.new(0,0.5),
BackgroundTransparency=1,
ImageTransparency=0.3,
Image=am.Icon or""
})local as=function()


local as=string.sub(ar.Image,1,13)=="rbxassetid://"
local at=ao.Title
ar.Visible=as
at.Size=UDim2.new(1,as and-25 or-15,1)
at.Position=UDim2.fromOffset(as and 25 or 15)end


u(ar:GetPropertyChangedSignal"Image",as)
as()

return ao,aq,ap,ar end local am=function(


am, an, ao, ap)
local aq=E("TextLabel",{
TextXAlignment=Enum.TextXAlignment.Left,
TextTruncate=Enum.TextTruncate.AtEnd,
AutomaticSize=Enum.AutomaticSize.Y,
Size=UDim2.new(1,-20),
Position=UDim2.fromScale(0,0.5),
AnchorPoint=Vector2.new(0,0.5),
BackgroundTransparency=1,
TextSize=11,
ThemeTag={
OBJECTS=C,
TextColor3="Colors.Text.Default",
Font="Font.Medium"
}
})

local ar=V[am]
local as=T[am].Container

local at=E("TextLabel",{
TextXAlignment=Enum.TextXAlignment.Left,
AutomaticSize=Enum.AutomaticSize.Y,
Size=UDim2.new(1,-20),
Position=UDim2.new(0,12,0,15),
BackgroundTransparency=1,
TextWrapped=true,
TextSize=8,
RichText=true,
ThemeTag={
OBJECTS=ar,
TextColor3="Colors.Text.Dark",
Font="Font.Normal"
}
})

local au={
OBJECTS=ar,
BackgroundColor3="Colors.Buttons.Default"
}

local av=E("TextButton","Option",{
AutomaticSize=Enum.AutomaticSize.Y,
Size=UDim2.new(1,0,0,25),
AutoButtonColor=false,
Text="",
ThemeTag=au,
Elements={
Corner=UDim.new(0,6)
},
Childs={
E("Frame","Holder",{
AutomaticSize=Enum.AutomaticSize.Y,
BackgroundTransparency=1,
Size=ap,
Elements={
ListLayout={
SortOrder=Enum.SortOrder.LayoutOrder,
VerticalAlignment=Enum.VerticalAlignment.Center,
Padding=UDim.new(0,2)
},
Padding={
PaddingBottom=UDim.new(0,5),
PaddingTop=UDim.new(0,5)
}
},
Childs={aq,at}
})
}
})

local aw=av.Holder local ax=function(

ax, ay)
if ay then
if _ then
local az=w(s.CurrentTheme,"Colors.Buttons.Default")
_.Theme.BackgroundColor3="Colors.Buttons.Default"
J(_.Button,"BackgroundColor3",az,0.2):Play()
end

_={
Button=av,
Theme=au
}
end

au.BackgroundColor3=ax
J(av,"BackgroundColor3",w(s.CurrentTheme,ax),0.2):Play()end


u(av.MouseLeave,function()ax("Colors.Buttons.Default",false)end)
u(av.MouseEnter,function()ax("Colors.Buttons.Holding",true)end)

u(at:GetPropertyChangedSignal"Text",function()
local ay=#at.Text>0

if at.Visible~=ay then
local az=ay and 0 or 0.5
at.Visible=ay
aw.Position=UDim2.fromScale(0,az)
aw.AnchorPoint=Vector2.new(0,az)
end
end)

aq.Text=an
at.Text=ao or""

av.Parent=as

return av,aq,at end local an=function(


an, ao)
if type(ao)~="table"then
error(`"Tab.Add{an}[Configs]". 'table' expected, got {typeof(ao)}`,2)
end

local ap=ao[1]or ao.Name or ao.Title
local aq=ao.Desc or ao.Description

assert(type(ap)=="string",`"Tab.Add{an}.Title". 'string' expected, got {typeof(ap)}`)

if aq~=nil and type(aq)~="string"then
error(`"Tab.Add{an}.Description". 'string', or 'nil' expected, got {typeof(aq)}`,2)
end

return ap,aq or""end local ao=function(


ao, ap)
if ap~=nil and type(ap)~="string"then
error(`"Tab.Add{ao}.Flag". 'nil', or 'string' expected, got {typeof(ap)}`)
end

return ap end local ap=function()



local ap=160

local aq={
Corner=UDim.new(0,6),
Stroke={
ThemeTag={
Color="Colors.Stroke"
}
},
Gradient={
Rotation=45,
ThemeTag={
Color="Colors.Background"
}
}
}

local ar=E("TextButton",OutBox,{
Size=UDim2.fromScale(1,1),
BackgroundTransparency=1,
Active=true,
Text=""
})

local as=E("Frame","Dropdown",ar,{
Size=UDim2.fromOffset(ap,100),
Position=UDim2.fromOffset(50,50),
Elements=aq,
Active=true,
ThemeTag={
BackgroundTransparency="BackgroundTransparency"
}
})

local at=E("TextButton","Search",as,{
Position=UDim2.new(1,5,0,5),
Size=UDim2.new(0,25,0,25),
AutomaticSize=Enum.AutomaticSize.X,
Active=true,
Elements=aq,
Text="",
ThemeTag={
BackgroundTransparency="BackgroundTransparency"
},
Childs={
E("UIPadding",{
PaddingLeft=UDim.new(0,5),
PaddingRight=UDim.new(0,5),
PaddingBottom=UDim.new(0,5),
PaddingTop=UDim.new(0,5)
}),
E("UIListLayout",{
Padding=UDim.new(0,5),
FillDirection=Enum.FillDirection.Horizontal
}),
E("TextBox","SearchBox",{
Size=UDim2.fromScale(0,1),
Position=UDim2.fromScale(0.5,0.5),
AnchorPoint=Vector2.new(0.5,0.5),
Visible=false,
PlaceholderText="Search...",
ClearTextOnFocus=false,
Text="",
Elements={
Corner=UDim.new(0,6)
},
ThemeTag={
BackgroundColor3="Colors.Stroke",
TextColor3="Colors.Text.Default",
Font="Font.ExtraBold"
}
}),
E("ImageLabel","SearchIcon",{
Size=UDim2.fromScale(1,1),
SizeConstraint=Enum.SizeConstraint.RelativeYY,
Position=UDim2.fromScale(0.5,0.5),
AnchorPoint=Vector2.new(0.5,0.5),
BackgroundTransparency=1,
ThemeTag={
BackgroundColor3="Colors.Stroke",
ImageColor3="Colors.Icons",
Image="Icons.Search"
}
})
}
})

local au=E("ScrollingFrame",as,{
Size=UDim2.new(1,-6,1,-6),
Position=UDim2.fromScale(0.5,0.5),
AnchorPoint=Vector2.new(0.5,0.5),
ScrollBarThickness=3,
BackgroundTransparency=1,
BorderSizePixel=0,
CanvasSize=UDim2.new(),
ScrollingDirection=Enum.ScrollingDirection.Y,
AutomaticCanvasSize=Enum.AutomaticSize.Y,
Active=true,
ThemeTag={
OBJECTS=C,
ScrollBarImageColor3="Colors.ScrollBar"
},
Elements={
Padding={
PaddingLeft=UDim.new(0,8),
PaddingRight=UDim.new(0,8),
PaddingTop=UDim.new(0,5),
PaddingBottom=UDim.new(0,5)
},
ListLayout={
Padding=UDim.new(0,4)
}
}
})

local av=at.SearchIcon
local aw=at.SearchBox

local ax=130

local ay=J(as,"Size",UDim2.fromOffset(ap,0),0.2)
local az=J(aw,"Size",UDim2.new(0,ax-30,1,0),0.3)
local aA=J(aw,"Size",UDim2.new(0,0,1,0),0.2)

local aB={}
local aC=false
local aD=false
local aE
local aF
local aG
local aH
local aI

local aJ=0

local aK=25
local aL=(aK*12)+10
local aM=5 local aN=function(

aN)
local aO=I.AbsoluteSize.Y/ad.Scale
return math.min((aK*math.max(aN,0.5))+10,aL,aO/1.75)end local aO=function()



local aO=as.AbsolutePosition
local aP=as.AbsoluteSize

local aQ=Vector2.new(p.X,p.Y)

local aR=aQ.X>=aO.X and aQ.X<=(aO.X+aP.X)
local aS=aQ.Y>=aO.Y and aQ.Y<=(aO.Y+aP.Y)

return aR and aS end local aP=function(


aP, aQ)
local aR=aI.AbsolutePosition
local aS=aI.AbsoluteSize
local aT=I.AbsoluteSize
local aU=ad.Scale
local aV=aN(aP)

local aW=aT.X/aU
local aX=aT.Y/aU
local aY=aR.X/aU
local aZ=aR.Y/aU
local a_=aS.X/aU
local a0=aS.Y/aU

local a1=aZ+(a0/2)
local a2=a1-(aV/2)

local a3=aM
local a4=aX-aV-aM

local a5=math.clamp(a2,a3,a4)

local a6=Vector2.new(0,0)

if a5>(aX*0.7)then
a6=Vector2.new(0,1)
a5=math.min(a1+(aV/2),aX-aM)
end

local a7=math.clamp(
aY,
aM,
aW-as.Size.X.Offset-(aM*2)-(at.AbsoluteSize.X/aU)
)

return Vector2.new(a7,a5),a6 end local aQ=function(...)



local aQ,aR=aP(...)

as.AnchorPoint=aR
as.Position=UDim2.fromOffset(aQ.X,aQ.Y)end local aR=function()



if not aD then return end

aD=false

aw.Text=""
aA:Play()
aA.Completed:Wait()
aw.Visible=false end local aS=function()



if aD then return end

aD=true

aw.Visible=true
az:Play()

aw:CaptureFocus()

local aS=as.AbsoluteSize
local aT=I.AbsoluteSize
local aU=ad.Scale
local aV=as.AnchorPoint

local aW=ax*aU

local aX=as.AbsolutePosition.X

local aY=aX+aS.X+5+aW

if aY>aT.X-(aM*aU)then
local aZ=(aT.X-aS.X-aW-5-(aM*aU))/aU

aZ=math.max(aZ,aM)

J(as,"Position",UDim2.fromOffset(aZ,as.Position.Y.Offset),0.3):Play()
end end local aT=function(


aT)
if not aC then
aE=aT
ar.Parent=Y
return true
end end local aU=function()



if aC then return end

if aE then
aE()
aE=nil
end

task.spawn(aR)
aC=true
ay:Play()
ay.Completed:Wait()
ar.Parent=nil
aC=false end local aV=function()



if aw:IsFocused()then
aJ=tick()
return nil
end

if(tick()-aJ)>=0.3 and not aO()then
aU()
end end local aW=function()



for aW,aX in aB do
aW.Parent=nil
aB[aW]=nil
end end local aX=function(


aX, aY)
aX.Selected=aY

if aX.Instance then
local aZ=aX.Instance
local a_=aZ.TextLabel
local a0=aZ.Frame

local a1=aY and 0 or(aH and 0.8 or 1)
local a2=aY and 0 or 0.4
local a3=UDim2.fromOffset(4,aY and 14 or 4)

if aZ.Parent then
J(a0,"BackgroundTransparency",a1,0.35):Play()
J(a_,"TextTransparency",a2,0.35):Play()
J(a0,"Size",a3,0.35):Play()
else
a_.TextTransparency=a2
a0.BackgroundTransparency=a1
a0.Size=a3
end
end end local aY=function(


aY)
if aw.Visible==false or not aY then
local aZ=aG and#aG or 0
as.Size=UDim2.fromOffset(ap,aN(aZ))
return nil
end

if aY then
local aZ=aY.Instance
local a_=M(aw.Text)
aZ.Visible=#a_==0 or aY.SearchText:find(a_)~=nil

if aZ.Visible~=false then
SEARCH_RESULT_COUNT+=1
as.Size=UDim2.fromOffset(ap,aN(SEARCH_RESULT_COUNT))
end
end end local aZ=function(


aZ, a_, a0, a1)
local a2=true

if a_=="+"or a_=="-"then
a2=aZ.Selected==(a_=="+")
a0=a0:sub(2,-1)
end

return a2 and a1:find(a0,1,true)~=nil end local a_=function(


a_, a0)
local a1=E("TextButton",{
Size=UDim2.new(1,0,0,21),
AutoButtonColor=false,
Text="",
Elements={
Corner=UDim.new(0,4)
},
ThemeTag={
BackgroundColor3="Colors.Buttons.Default"
},
Childs={
E("Frame",{
Position=UDim2.new(0,1,0.5),
Size=UDim2.new(0,4,0,4),
BackgroundTransparency=1,
AnchorPoint=Vector2.new(0,0.5),
Elements={
Corner=UDim.new(0.5,0)
},
ThemeTag={
BackgroundColor3="Colors.Primary"
}
}),
E("TextLabel",{
Size=UDim2.fromScale(1,1),
Position=UDim2.fromOffset(10,0),
TextXAlignment=Enum.TextXAlignment.Left,
BackgroundTransparency=1,
TextTransparency=0.4,
Text=a_.DisplayName,
TextSize=9,
ThemeTag={
Font="Font.Bold",
TextColor3="Colors.Text.Default"
}
})
}
})

local a2=0

u(a1.Activated,function()
if(tick()-a2)<0 then return end

if ar.Parent and not aC then
a2=tick()+0.2
aF(a_)
end
end)

a_.SearchText=M(a_.DisplayName)
a_.Instance=a1

if a0 then
local a3=aw.Text

if#a3>0 then
local a4=string.sub(a3,1,1)
local a5=M(aw.Text)
a1.Visible=aZ(a_,a4,a5,a_.SearchText)
end

a1.Parent=au
aY(a_)
end

aX(a_,a_.Selected)end local a0=function(


a0)
aW()
aG=a0

for a1=1,#a0 do
local a2=a0[a1]
local a3=a2.Instance

if a3==nil then
a_(a2)
a3=a2.Instance
end

a3.Parent=au
aB[a3]=true
end

aQ(#a0)
J(as,"Size",UDim2.fromOffset(ap,aN(#a0)),0.3):Play()end local a1=function()



local a1=aw.Text
local a2=string.sub(a1,1,1)
local a3=M(a1)
local a4=#a3==0
local a5=0

for a6=1,#aG do
local a7=aG[a6]
local a8=a4 or aZ(a7,a2,a3,a7.SearchText)
a7.Instance.Visible=a8

if a8 then
a5+=1
end
end

SEARCH_RESULT_COUNT=a5
as.Size=UDim2.fromOffset(ap,aN(a5))end


u(ab:GetPropertyChangedSignal"Visible",aV)
u(ab:GetPropertyChangedSignal"Size",aV)
u(ar.MouseButton1Down,aV)
u(ar.Activated,aV)

u(at.Activated,aS)
u(aw:GetPropertyChangedSignal"Text",a1)

return table.freeze{
CreateOptionTemplate=a_,
SetOptionValue=aX,
CloseDropdown=aU,
OpenDropdown=aT,
SetOptions=a0,
Clear=aW,
SetOnClicked=function(...)
aF=...
end,
SetMultiSelect=function(...)
aH=...
end,
SetHolder=function(...)
aI=...
end
}end


local aq

local ar={"W","A","S","D","Tab","Slash","Backspace","Escape","Unknown"}
local as={"MouseButton1","MouseButton2","MouseButton3"}

local at=K({"number","string","nil","boolean","table"},true)local au=function(

au)
if aq==nil then
aq=K(Enum.KeyCode:GetEnumItems())
end

return typeof(au)=="EnumItem"and aq[au]end


function ah:GetNoSelfCall(av)
assert(type(av)=="string",`"Tab.GetNoSelfCall". 'string' expected, got {typeof(av)}`)
local aw=self[av]
assert(type(aw)=="function",`"Tab.GetNoSelfCall". '{aw}' is not a 'function'-{av}`)

return function(...)
return aw(self,...)
end
end

function ah:AddSection(av)
assert(av==nil or type(av)=="string",`"Tab.AddSection[param 1]". 'string', or 'nil' expected, got {typeof(av)}`)
av=av or""

local aw=V[self]

local ax=E("Frame","Option",T[self].Container,{
Size=UDim2.new(1,0,0,20),
BackgroundTransparency=1
})

local ay=E("TextLabel",ax,{
TextXAlignment=Enum.TextXAlignment.Left,
TextTruncate=Enum.TextTruncate.AtEnd,
Size=UDim2.new(1,-25,1,0),
Position=UDim2.new(0,5),
BackgroundTransparency=1,
TextSize=17,
Text=av,
ThemeTag={
OBJECTS=aw,
TextColor3="Colors.Text.Default",
Font="Font.Bold"
}
})

return setmetatable({
Title=av,

DESTROY_ELEMENT=ax,
VISIBLE_ELEMENT=ax,
TITLE_LABEL=ay,

Kind="Section",
Parent=self
},ai)
end

function ah:AddToggle(av)
local aw,ax=an("Toggle",av)
local ay=ao("Toggle",av[4]or av.Flag)

local az=av[2]or av.Default or false
local aA=F(av[3]or av.Callback)

if type(az)~="boolean"then
error(`"Tab.AddToggle.Default". 'boolean' expected, got {typeof(az)}`,2)
end

if ay~=nil and type(ae[ay])=="number"then
az=ae[ay]==0
end

local aB=V[self]
local aC,aD,aE=am(self,aw,ax,UDim2.new(1,-38,0,0))

local aF=E("Frame",aC,{
Size=UDim2.new(0,35,0,18),
Position=UDim2.new(1,-10,0.5),
AnchorPoint=Vector2.new(1,0.5),
Elements={
Corner=UDim.new(0.5,0)
},
ThemeTag={
OBJECTS=aB,
BackgroundColor3="Colors.Stroke"
}
})

local aG=E("Frame",aF,{
BackgroundTransparency=1,
Size=UDim2.new(0.8,0,0.8,0),
Position=UDim2.new(0.5,0,0.5,0),
AnchorPoint=Vector2.new(0.5,0.5)
})

local aH={
OBJECTS=aB,
BackgroundColor3="Colors.OnPrimary"
}

local aI=E("Frame",aG,{
Size=UDim2.new(0,12,0,12),
Position=UDim2.new(0,0,0.5),
AnchorPoint=Vector2.new(0,0.5),
Elements={
Corner=UDim.new(0.5,0)
},
ThemeTag=aH
})

local aJ=tick()
local aK=0.2
local aL={}local aM=function(

aM)
aL={}
for aN=1,#aM do
aM[aN]:Play()
aL[aN]=aM[aN]
end end local aN=function()



for aN=#aL,1,-1 do
local aO=aL[aN]
if aO.PlaybackState==Enum.PlaybackState.Playing then
aO:Cancel()
end
aL[aN]=nil
end end local aO=function(


aO)
if ay~=nil then ae[ay]=aO and 0 or 1 end
G(aA,aO)

local aP=UDim2.new(aO and 1 or 0,0,0.5,0)
local aQ=Vector2.new(aO and 1 or 0,0.5)
local aR=aO and"Colors.Primary"or"Colors.OnPrimary"
local aS=w(s.CurrentTheme,aR)

aH.BackgroundColor3=aR

if self.Selected and(tick()-aJ)>=aK then
aM{
J(aI,"Position",aP,0.25),
J(aI,"AnchorPoint",aQ,0.25),
J(aI,"BackgroundColor3",aS,0.25)
}
else
aN()
aI.Position=aP
aI.AnchorPoint=aQ
aI.BackgroundColor3=aS
end

aJ=tick()end


local aP=ak.Toggle.new(self,aC,aD,aE,aO,aA)
aP:SetValue(az)

local aQ=0

u(aC.Activated,function()
if(tick()-aQ)>=aK then
aQ=tick()
aP:SetValue(not aP.Value)
end
end)

return aP
end

function ah:AddButton(av)
local aw,ax=an("Button",av)
local ay=F(av[2]or av.Callback)
local az=av.Debounce or av.Cooldown

local aA=V[self]
local aB,aC,aD=am(self,aw,ax,UDim2.new(1,-20,0,0))

local aE=E("ImageLabel",aB,{
Size=UDim2.new(0,14,0,14),
Position=UDim2.new(1,-10,0.5),
AnchorPoint=Vector2.new(1,0.5),
BackgroundTransparency=1,
ThemeTag={
OBJECTS=aA,
Image="Icons.Button"
}
})

local aF=0

u(aB.Activated,function()
if az~=nil and(tick()-aF)<0 then return end

if az~=nil then
aF=tick()+az
end

G(ay)
end)

return setmetatable({
CALLBACKS=ay,
DESTROY_ELEMENT=aB,
VISIBLE_ELEMENT=aB,
TITLE_LABEL=aC,
DESCRIPTION_LABEL=aD,

Title=aw,
Description=ax,

Parent=self,
Kind="Button"
},ai)
end

function ah:AddTextBox(av)
local aw,ax=an("TextBox",av)
local ay=ao("TextBox",av[4]or av.Flag)

local az=av[2]or av.Default
local aA=F(av[3]or av.Callback)

local aB=av.Placeholder or av.PlaceholderText
local aC=av.ClearOnFocus or av.ClearTextOnFocus

if az~=nil and type(az)~="string"then
error(`"Tab.AddTextBox.Default". 'string', or 'nil' expected, got {typeof(az)}`,2)
end

if ay and type(ae[ay])=="string"then
az=ae[ay]
end

local aD=V[self]
local aE,aF,aG=am(self,aw,ax,UDim2.new(1,-150,0,0))

local aH=E("Frame",aE,{
Size=UDim2.new(0,150,0,18),
Position=UDim2.new(1,-10,0.5),
AnchorPoint=Vector2.new(1,0.5),
ThemeTag={
OBJECTS=aD,
BackgroundColor3="Colors.Stroke"
},
Elements={
Corner=UDim.new(0,4)
}
})

local aI=E("TextBox",aH,{
Size=UDim2.new(0.85,0,0.85,0),
AnchorPoint=Vector2.new(0.5,0.5),
Position=UDim2.new(0.5,0,0.5,0),
BackgroundTransparency=1,
TextScaled=true,
Active=true,
Text="",
PlaceholderText=B.TEXTBOX.PLACEHOLDER_TEXT,
ThemeTag={
OBJECTS=aD,
TextColor3="Colors.Text.Default",
Font="Font.Bold"
}
})

local aJ={
OBJECTS=aD,
Image="Icons.TextBox",
ImageColor3="Colors.Icons"
}

local aK=E("ImageLabel",aH,{
Size=UDim2.new(0,12,0,12),
Position=UDim2.new(0,-5,0.5),
AnchorPoint=Vector2.new(1,0.5),
BackgroundTransparency=1,
ThemeTag=aJ
})

if az~=nil then
aI.Text=az
end

if aC~=nil then
aI.ClearTextOnFocus=aC
end

if aB~=nil then
aI.PlaceholderText=aB
end

local aL=ak.TextBox.new(self,aF,aG,aE,aI,aA)local aM=function(

aM)
aJ.ImageColor3=aM
J(aK,"ImageColor3",w(s.CurrentTheme,aM),0.5):Play()end


if ay~=nil then
u(aI:GetPropertyChangedSignal"Text",function()
ae[ay]=aI.Text
end)
end

u(aI.Focused,function()
aM"Colors.Primary"
end)

u(aI.FocusLost,function()
aM"Colors.Icons"
local aN=aL.TEXTBOX_TEXT_FILTER

if aN then
local aO=aN(aI.Text)
if type(aO)=="string"then
aI.Text=aO
end
end

G(aA,aI.Text)
end)

u(aE.Activated,function()
aI:CaptureFocus()
end)

return aL
end

function ah:AddSlider(av)
local aw,ax=an("Slider",av)
local ay=ao("Slider",av[7]or av.Flag)

local az=av[2]or av.Min
local aA=av[3]or av.Max
local aB=av[4]or av.Increment
local aC=av[5]or av.Default
local aD=F(av[6]or av.Callback)

if aB~=nil and type(aB)~="number"then
error(`"Tab.AddSlider.Increment". 'number', or 'nil' expected, got {typeof(aB)}`,2)
end

if aC~=nil and type(aC)~="number"then
error(`"Tab.AddSlider.Default". 'number', or 'nil' expected, got {typeof(aC)}`,2)
end

assert(type(az)=="number",`"Tab.AddSlider.Min", 'number' expected, got {typeof(az)}`)
assert(type(aA)=="number",`"Tab.AddSlider.Max", 'number' expected, got {typeof(aA)}`)

local aE=V[self]
local aF=T[self].Container

local aG,aH,aI=am(self,aw,ax,UDim2.new(0.55,0,0,0))

if aC==nil then
aC=az
end

if aB==nil then
aB=1
end

if ay~=nil and type(ae[ay])=="number"then
aC=ae[ay]
end

local aJ=E("TextButton",aG,{
Size=UDim2.new(0.45,0,1,0),
Position=UDim2.new(1,0,0,0),
AnchorPoint=Vector2.new(1,0),
AutoButtonColor=false,
BackgroundTransparency=1,
Text=""
})

local aK=E("Frame",aJ,{
Size=UDim2.new(1,-20,0,6),
Position=UDim2.fromScale(0.5,0.5),
AnchorPoint=Vector2.new(0.5,0.5),
ThemeTag={
OBJECTS=aE,
BackgroundColor3="Colors.Stroke"
},
Elements={
Corner=UDim.new(0.5,0)
}
})

local aL=E("Frame",aK,{
Size=UDim2.fromScale(0,1),
BorderSizePixel=0,
ThemeTag={
OBJECTS=aE,
BackgroundColor3="Colors.Primary"
},
Elements={
Corner=UDim.new(0.5,0)
}
})

local aM=E("Frame",aK,{
Size=UDim2.new(0,6,0,12),
BackgroundColor3=Color3.fromRGB(220,220,220),
Position=UDim2.fromScale(0,0.5),
AnchorPoint=Vector2.new(0.5,0.5),
BackgroundTransparency=0.2,
Elements={
Corner=UDim.new(0,6)
}
})

local aN=E("TextLabel",aJ,{
Size=UDim2.new(0,50,0,14),
AnchorPoint=Vector2.new(1,0.5),
Position=UDim2.new(0,-1,0.5,0),
BackgroundTransparency=1,
TextSize=12,
TextXAlignment=Enum.TextXAlignment.Right,
ThemeTag={
OBJECTS=aE,
TextColor3="Colors.Text.Default",
Font="Font.SliderValue"
}
})

local aO=E("UIScale",aN)

local aP=ak.Slider.new(self,aG,aH,aI,aD)

aP.Min=az
aP.Max=aA
aP.Increment=aB local aQ=function(

aQ)
return(aQ-az)/(aA-az)end local aR=function(


aR)
return(aR*(aA-az))+az end local aS=function(


aS)
return math.round(aS/aB)*aB end local aT=function(


aT, aU)
if aT==aP.Value then return end

if ay~=nil then
ae[ay]=aT
end

task.defer(G,aD,aT)
aP.Value=aT

local aV=UDim2.fromScale(aU,0.5)
local aW=UDim2.fromScale(aU,1)

aN.Text=tostring(math.floor(aT*1000)/1000)

if self.Selected then
J(aM,"Position",aV,0.3):Play()
J(aL,"Size",aW,0.3):Play()
else
aM.Position=aV
aL.Size=aW
end end local aU=function(


aU)
local aV=math.clamp(aS(aU),az,aA)
aT(aV,aQ(aV))end


aP.WHEN_VALUE_CHANGED=aU local aV=function(

aV, aW)
local aX=(p.X-aV.X)/aW.X
local aY=math.clamp(aX,0,1)
local aZ=aR(aY)
local a_=aS(aZ)
local a0=math.clamp(a_,az,aA)
aT(a0,aQ(a0))end


local aW=Random.new()
aU(aC)

u(aJ.MouseButton1Down,function()
if A~=false then return end

J(aM,"BackgroundTransparency",0,0.3):Play()
aF.ScrollingEnabled=false
A=true

local aX=aK.AbsolutePosition
local aY=aK.AbsoluteSize

while i:IsMouseButtonPressed(Enum.UserInputType.MouseButton1)do
aV(aX,aY)
task.wait()
end

A=false
J(aM,"BackgroundTransparency",0.2,0.3):Play()
aF.ScrollingEnabled=true
end)

u(aN:GetPropertyChangedSignal"Text",function()
if not self.Selected then return end

aO.Scale=0.3
J(aO,"Scale",1.2,0.1):Play()

local aX=J(aN,"Rotation",aW:NextNumber(-7.5,7.5),0.15)
aX:Play()
aX.Completed:Wait()

J(aO,"Scale",1,0.2):Play()
J(aN,"Rotation",0,0.1):Play()
end)

return aP
end

function ah:AddDiscordInvite(av)
local aw,ax=an("DiscordInvite",av)
local ay=av.Icon or av.Image or av.Logo
local az=av.Banner or av.BannerColor
local aA=av.Online or av.MembersOnline
local aB=av.Members or av.TotalMembers
local aC=av.Invite or av.Link

assert(type(aC)=="string",`"Tab.AddDiscordInvite.Invite". 'string' expected, got {typeof(aC)}`)

if az~=nil and typeof(az)~="Color3"and type(az)~="string"then
error(`"Tab.AddDiscordInvite.Banner". 'nil', 'Color3', or 'string' expected, got {typeof(az)}`,2)
end

if aA~=nil and type(aA)~="number"then
error(`"Tab.AddDiscordInvite.Online". 'number' expected, got {typeof(aA)}`,2)
end

if aB~=nil and type(aB)~="number"then
error(`"Tab.AddDiscordInvite.Members". 'nil', or 'number' expected, got {typeof(aB)}`,2)
end

if I.ZIndexBehavior~=Enum.ZIndexBehavior.Sibling then
I.ZIndexBehavior=Enum.ZIndexBehavior.Sibling
end

local aD=V[self]
local aE=T[self].Container

local aF=E("Frame","Option",aE,{
BackgroundTransparency=1,
Size=UDim2.new(1,0,0,148)
})

local aG=E("CanvasGroup",aF,{
Size=UDim2.new(0,178,1,-15),
Position=UDim2.new(0,5,1,0),
AnchorPoint=Vector2.new(0,1),
ClipsDescendants=true,
Elements={
Corner=UDim.new(0,9),
Stroke={
ThemeTag={
Color="Colors.Border.Default"
}
}
},
ThemeTag={
OBJECTS=aD,
BackgroundColor3="Colors.Buttons.Default"
}
})

local aH=E("ImageLabel",aG,{
BackgroundColor3=Color3.new(1,1,1),
Size=UDim2.fromScale(1,0.28),
BackgroundTransparency=1
})

local aI=E("TextLabel",aF,{
Position=UDim2.fromOffset(5,0),
Size=UDim2.new(1,0,0,15),
TextColor3=Color3.fromRGB(40,150,255),
TextXAlignment=Enum.TextXAlignment.Left,
BackgroundTransparency=1,
TextSize=9,
Text=aC,
ThemeTag={
OBJECTS=aD,
TextColor3="Colors.Link",
Font="Font.Medium"
}
})

local aJ=E("ImageLabel",aG,{
Size=UDim2.fromOffset(33,33),
Position=UDim2.new(0,10,0.28,0),
AnchorPoint=Vector2.new(0,0.5),
Image=ay,
ThemeTag={
OBJECTS=aD,
BackgroundColor3="Colors.Buttons.Default"
},
Elements={
Corner=UDim.new(0,8),
Stroke={
Thickness=2.2,
ApplyStrokeMode=Enum.ApplyStrokeMode.Border,
ThemeTag={
OBJECTS=aD,
Color="Colors.Buttons.Default"
}
}
}
})

local aK=E("TextLabel",aG,{
Size=UDim2.new(1,-10,0,10),
Position=UDim2.new(0,10,0.44,0),
TextXAlignment=Enum.TextXAlignment.Left,
BackgroundTransparency=1,
TextSize=11,
Text=aw,
ThemeTag={
OBJECTS=aD,
TextColor3="Colors.Text.Default",
Font="Font.Bold"
}
})

local aL

if aA or aB then
aL=E("Frame",aG,{
Size=UDim2.new(1,-10,0,9),
Position=UDim2.new(0,0,0.52,0),
BackgroundTransparency=1,
Elements={
Padding={
PaddingLeft=UDim.new(0,7),
PaddingRight=UDim.new(0,10)
},
ListLayout={
HorizontalAlignment=Enum.HorizontalAlignment.Left,
VerticalAlignment=Enum.VerticalAlignment.Center,
FillDirection=Enum.FillDirection.Horizontal,
Padding=UDim.new(0,4),
}
}
})local aM=function(

aM, aN)
return E("Frame",aL,{
Size=UDim2.fromScale(0,1),
AutomaticSize=Enum.AutomaticSize.X,
BackgroundTransparency=1,
Childs={
E("Frame",{
Size=UDim2.fromOffset(3,3),
Position=UDim2.new(0,5,0.5,0),
AnchorPoint=Vector2.new(0,0.5),
BackgroundColor3=aM,
Elements={
Corner=UDim.new(1,0)
}
}),
E("TextLabel",{
Size=UDim2.new(0,0,1,0),
Position=UDim2.new(0,12,0.5,0),
AnchorPoint=Vector2.new(0,0.5),
AutomaticSize=Enum.AutomaticSize.X,
BackgroundTransparency=1,
TextSize=7,
Text=aN,
ThemeTag={
OBJECTS=aD,
TextColor3="Colors.Text.Darker",
Font="Font.Normal"
}
})
}
})end


if aA~=nil then
aM(Color3.fromRGB(67,181,129),N(aA).." Online")
end
if aB~=nil then
aM(Color3.fromRGB(86,101,105),N(aB).." Members")
end
end

local aM=E("TextLabel",aG,{
Size=UDim2.new(1,-50,0,8),
Position=UDim2.new(0,10,aL and 0.6 or 0.56,0),
TextXAlignment=Enum.TextXAlignment.Left,
AutomaticSize=Enum.AutomaticSize.Y,
BackgroundTransparency=1,
TextSize=8,
Text=ax or"",
TextWrapped=true,
ThemeTag={
OBJECTS=aD,
TextColor3="Colors.Text.Darker",
Font="Font.Medium"
}
})

local aN=E("Frame",aG,{
Size=UDim2.new(1,0,0.28,0),
Position=UDim2.fromScale(0,1),
AnchorPoint=Vector2.new(0,1),
BorderSizePixel=0,
ThemeTag={
OBJECTS=aD,
BackgroundColor3="Colors.Buttons.Default"
}
})

if#aM.Text>0 then
aN.Size=UDim2.new(1,0,0.42,0)

E("UIGradient",aN,{
Rotation=-90,
Transparency=NumberSequence.new{
NumberSequenceKeypoint.new(0.00,0.00),
NumberSequenceKeypoint.new(0.60,0.00),
NumberSequenceKeypoint.new(1.00,1.00)
}
})
end

local aO=E("TextButton",aN,{
Position=UDim2.new(0.5,0,1,-9),
Size=UDim2.new(1,-18,0,18),
AnchorPoint=Vector2.new(0.5,1),
Text="Go to Server",
Elements={
Corner=UDim.new(0.5,0)
},
ThemeTag={
OBJECTS=aD,
BackgroundColor3="Colors.JoinButton",
TextColor3="Colors.Text.Default",
Font="Font.Bold"
}
})

local aP=0

u(aO.Activated,function()
if(tick()-aP)<0 then return end

aP=tick()+5
local aQ=aO.Text
aO.Text="Copied to Clipboard!"
setclipboard(aC)
task.wait(4)
aO.Text=aQ
end)

if type(az)=="string"then
aH.ScaleType=Enum.ScaleType.Crop
aH.Image=az
elseif typeof(az)=="Color3"then
aH.BackgroundTransparency=0
E("UIGradient",aH,{
Rotation=-15,
Color=ColorSequence.new{
ColorSequenceKeypoint.new(0,az),
ColorSequenceKeypoint.new(1,az:Lerp(Color3.new(1,1,1),0.2))
}
})
end

return setmetatable({
DESTROY_ELEMENT=aF,
VISIBLE_ELEMENT=aF,

Title=aw,
Description=ax,
DESCRIPTION_LABEL=aM,
TITLE_LABEL=aK,

Kind="DiscordInvite",
Parent=self
},ai)
end

function ah:AddParagraph(av,aw)
assert(type(av)=="string",`"Tab.AddParagraph[param 1]". 'string' expected, got {typeof(av)}`)

if aw~=nil and type(aw)~="string"then
error(`"Tab.AddParagraph[param 2]". 'string', or 'nil' expected, got {typeof(aw)}`,2)
end

local ax=V[self]
local ay,az,aA=am(self,av,aw,UDim2.new(1,0,0,0))

return setmetatable({
DESTROY_ELEMENT=ay,
VISIBLE_ELEMENT=ay,
TITLE_LABEL=az,
DESCRIPTION_LABEL=aA,

Title=av,
Description=aw,

Parent=self,
Kind="Paragraph"
},ai)
end

function ah:AddDropdown(av)
local aw,ax=an("Dropdown",av)
local ay=ao("Dropdown",av[5]or av.Flag)

local az=av[2]or av.Options
local aA=av[3]or av.Default
local aB=F(av[4]or av.Callback)
local aC=av.MultiSelect

if aA~=nil and type(aA)~="table"and type(aA)~="string"then
error(`"Tab.AddDropdown.Default". 'string', 'table', or 'nil' expected, got {typeof(aA)}`,2)
end

if az~=nil and type(az)~="table"then
error(`"Tab.AddDropdown.Options". 'table', or 'nil' expected, got {typeof(az)}`,2)
end

if aC~=nil and type(aC)~="boolean"then
error(`"Tab.AddDropdown.MultiSelect". 'boolean', or 'nil' expected, got {typeof(aC)}`,2)
end

if ay and type(ae[ay])==(aC and"table"or"string")then
aA=ae[ay]
end

local aD=V[self]
local aE,aF,aG=am(self,aw,ax,UDim2.new(1,-150,0,0))

local aH=E("Frame",aE,{
Size=UDim2.new(0,150,0,18),
Position=UDim2.new(1,-10,0.5),
AnchorPoint=Vector2.new(1,0.5),
Elements={
Corner=UDim.new(0,4)
},
ThemeTag={
OBJECTS=aD,
BackgroundColor3="Colors.Stroke"
}
})

local aI=E("TextLabel",aH,{
Size=UDim2.new(0.85,0,0.85,0),
AnchorPoint=Vector2.new(0.5,0.5),
Position=UDim2.new(0.5,0,0.5,0),
BackgroundTransparency=1,
TextScaled=true,
Text="...",
ThemeTag={
OBJECTS=aD,
TextColor3="Colors.Text.Default",
Font="Font.Bold"
}
})

local aJ={
OBJECTS=aD,
Image="Icons.Dropdown.Open",
ImageColor3="Colors.Icons"
}

local aK=E("ImageLabel",aH,{
Size=UDim2.new(0,15,0,15),
Position=UDim2.new(0,-5,0.5),
AnchorPoint=Vector2.new(1,0.5),
BackgroundTransparency=1,
ThemeTag=aJ
})

local aL=ak.Dropdown.new(self,aE,aF,aG,aB)

local aM
local aN=false
local aO=false

local aP={}
local aQ={}
local aR={}
local aS={}

aL.DROPDOWN_OPTIONS=aR
aL.Opened=aO local aT=function(

aT, aU)
aJ.ImageColor3=aT
aJ.Image=aU

J(aK,"ImageColor3",w(s.CurrentTheme,aT),0.35):Play()
aK.Image=w(s.CurrentTheme,aU)end local aU=function(


aU)
aO=aU
aL.Opened=aU

local aV=aU and"Colors.Primary"or"Colors.Icons"
local aW=aU and"Icons.Dropdown.Close"or"Icons.Dropdown.Open"
aT(aV,aW)end local aV=function()



aU(false)end local aW=function()



local aW={}
for aX,aY in aQ do
if not aY then continue end
aW[#aW+1]=aX
end
return aW end local aX=function(


aX)
local aY=type(aX)=="table"and table.concat(aX,", ")or(aX or"")

if#aY>=100 then
aY=aY:sub(1,97).."..."
end

aI.Text=#aY~=0 and aY or"..."end local aY=function()



aN=false

local aY=aC and aW()or aM and aM.Name
G(aB,aC and aQ or aY)
aX(aY)

if ay~=nil then
ae[ay]=aY
end end local aZ=function()



if not aN then
aN=true
task.delay(0.1,aY)
end end local a_=function(


a_)
if aC then
local a0=not a_.Selected
X.SetOptionValue(a_,a0)
aQ[a_.Name]=a0
else
if aM==a_ then
return nil
elseif aM~=nil then
X.SetOptionValue(aM,false)
end

aM=a_
X.SetOptionValue(a_,true)
end

aZ()end local a0=function(


a0)
a0=tostring(a0)
if aS[a0]then return end

local a1={
Name=a0,
DisplayName=a0,
Selected=false
}

if aC and aQ[a0]==nil then
aQ[a0]=false
end

aS[a0]=a1
aR[#aR+1]=a1
return a1 end local a1=function(


a1)
if aO==a1 then return end

if not X then
X=ap()
end

if a1 then
if not X.OpenDropdown(aV)then return end

X.SetHolder(aH)
X.SetMultiSelect(aC)
X.SetOnClicked(a_)
X.SetOptions(aR)
else
X.CloseDropdown()
end

aU(a1)end local a2=function(


a2, a3)
if a3 and type(a2)=="boolean"then
return a2==true and aR[a3]
end

return if type(a2)=="number"then aR[a2]else aS[tostring(a2)]end local a3=function(


a3)
a3.Selected=true

if aC then
aQ[a3.Name]=true
else
aM=a3
end end local a4=function(...)



local a4=a2(...)

if a4 then
a3(a4)
elseif aC and type(...)=="string"then
aP[select(1,...)]=true
end end local a5=function()



if not aA then return end

for a5=1,(aC and#aA or 1)do
a4(aA[a5],a5)
end end local a6=function(


a6)
local a7=table.find(aR,a6)

if a7 then
table.remove(aR,a7)
end

if a6.Instance then
a6.Instance:Destroy()
end

aS[a6.Name]=nil end local a7=function(


a7)
if aC then
local a8=a7.Name
return(aQ[a8]or aP[a8])==true
else
return aM and aM.Name==a7.Name
end end


aL.ADD_DROPDOWN_OPTION=function(a8)
if type(a8)=="table"then
for a9=1,#a8 do
aL:Add(a8[a9])
end

return nil
end

local a9=a0(a8)

if a9 then
if aL.Opened then
X.CreateOptionTemplate(a9,true)
end

if a7(a9)then
a3(a9)

if a9.Instance then
X.SetOptionValue(a9,a9.Selected)
end
end

aZ()
end
end

aL.REMOVE_DROPDOWN_OPTION=function(a8)
local a9=aS[tostring(a8)]
if a9 then
a6(a9)
end
end

aL.CLEAR_DROPDOWN=function()
for a8=#aR,1,-1 do
local a9=aR[a8]
if a9.Instance then
a9.Instance:Destroy()
end

aS[a9.Name]=nil
aR[a8]=nil
end

if aL.Opened then
X.Clear()
end
end

do
if az then
for a8=1,#az do
a0(az[a8])
end
end

if type(aA)=="table"then
a5()
elseif type(aA)=="string"or type(aA)=="number"then
local a8=a2(aA)

if a8 then
a3(a8)
end
end

if aC then
local a8=aW()
task.defer(G,aB,aQ)
aX(a8)
else
local a8=aM
local a9=a8 and a8.Name or""
task.defer(G,aB,a9)
aX(a9)
end
end

u(aE.Activated,function()
a1(not aO)
end)

return aL
end

function ah:Destroy()
assert(type(self)=="table"and self.IS_A_TAB,`"Tab.Destroy". {tostring(self)} is not a tab`)
if self.IS_DESTROYED then return end
local av=table.find(S,self)
assert(av,`"Tab.Destroy". failed to destroy '{self.Title}'`)

table.remove(S,av)

for aw,ax in T[self]do
ax:Destroy()
end

V[self]:destroy()

T[self]=nil
V[self]=nil

setmetatable(self,nil)
end

function ah:SetVisible(av)
assert(type(av)=="boolean",`"Tab.SetVisible[param 1]". 'boolean' extected, got {typeof(av)}`)

for aw,ax in T[self]do
ax.Visible=av
end
end

function ah:Select()
if ac==self then
return nil
end

if ac then
U[ac].Unselect()
end

ac=self
U[ac].Select()
end

function ai:SetTitle(av)
assert(type(av)=="string",`"Option.SetTitle". 'string' expected, got {typeof(av)}`)
assert(self.TITLE_LABEL,`"Option.SetTitle". cannot change this option name {self.KIND}:{self.Title}`)

self.TITLE_LABEL.Text=av
self.Title=av
return self
end

function ai:SetDescription(av)
assert(av==nil or type(av)=="string",`"Option.SetDescription". 'string', or 'nil' expected, got {typeof(av)}`)
assert(self.DESCRIPTION_LABEL,`"Option.SetDescription". cannot change this option description {self.KIND}:{self.Title}`)

self.DESCRIPTION_LABEL.Text=av
self.Description=av
return self
end

function ai:SetVisible(av)
assert(typeof(self.VISIBLE_ELEMENT)=="Instance",`"Option.SetVisible". cannot change this option visibility {self.KIND}:{self.Title}`)
assert(type(av)=="boolean",`"Option.SetVisible". 'boolean' expected, got {typeof(av)}`)

self.VISIBLE_ELEMENT.Visible=av
end

function ai:Destroy()
assert(typeof(self.DESTROY_ELEMENT)=="Instance",`"Option.Destroy". cannot destroy this option {self.KIND}:{self.Title}`)

self.DESTROY_ELEMENT:Destroy()
setmetatable(self,nil)

self.Destroyed=true
end

function ai:AddCallback(av)
assert(self.CALLBACKS,"\"Option.AddCallback\". cannot add callback to this option.")
assert(type(av)=="function",`"Option.AddCallback[param 1]". 'function' expected, got {typeof(av)}`)

table.insert(self.CALLBACKS,av)
return self
end

ai.NewCallback=ai.AddCallback
ai.SetContent=ai.SetDescription
ai.SetDesc=ai.SetDescription

function aj:CreateMobileMinimizer(av)
local aw=E("ImageButton",I,{
Size=UDim2.fromOffset(35,35),
Position=UDim2.fromScale(0.17,0.28),
AnchorPoint=Vector2.new(0.5,0.5),
AutoButtonColor=false,
ThemeTag={
BackgroundColor3="Colors.Buttons.Default"
}
})

u(aw.Activated,function()
ag:Minimize()
end)

av.Elements={}

if av.Corner then
av.Elements.Corner=av.Corner
av.Corner=nil
end

if av.Stroke then
av.Elements.Stroke=av.Stroke
av.Stroke=nil
end

D.Draggable(aw,ad,0.5)
D.SetProperties(aw,av)

return aw
end

function aj:SetKeyCode(av)
assert(au(av),`"Minimizer.SetKeyCode[param 1]". 'KeyCode' expected, got {typeof(av)}`)

self.KeyCode=av
end

function ag:SelectTab(av)
local aw=type(av)=="number"and S[av]

if type(av)=="table"and av.IS_A_TAB then
aw=av
end

if aw then
aw:Select()
elseif not aw then
assert(type(av)=="number",`"Window.SelectTab" number or tab expected, got {typeof(av)}`)
assert(av>0,`"Window.SelectTab" the number must be greater than 0, value: {av}`)
assert(av==math.floor(av),`"Winow.SelectTab" floor number expected, got {av}`)

self.SelectedTab=av
end
end

function ag:Minimize()
ab.Visible=not ab.Visible
end

function ag:MakeTab(av)
local aw=av[1]or av.Name or av.Title
local ax=av[2]or av.Icon or av.Image

assert(type(aw)=="string",`"Tab.Title" 'string' expected, got {typeof(aw)}`)
assert(ax==nil or type(ax)=="string",`"Tab.Icon" 'string' expected, got {typeof(ax)}`)

local ay=setmetatable({
Selected=self.SelectedTab==#S+1,
Icon=s:GetIconByName(ax),
Title=aw,

Parent=self,
IS_A_TAB=true
},ah)

local az=self:GetElements()
local aA=az.TabsContainer
local aB=az.ContainerHolder

local aC,aD,aE=al(self,ay,aA)

local aF=J(aD,"Size",UDim2.new(1,0,1,0),0.3)
local aG=UDim2.new(1,0,1,150)

local aH=0.45

local aI={
J(aE,"BackgroundTransparency",0,aH),
J(aE,"Size",UDim2.fromOffset(4,13),aH)
}

local aJ={
J(aE,"BackgroundTransparency",1,aH),
J(aE,"Size",UDim2.fromOffset(4,4),aH)
}

local aK=C:new()
V[ay]=aK local aL=function(

aL)
for aM=1,#aL do
aL[aM]:Play()
end end local aM=function()



aL(aI)
ay.Selected=true
aK:changeRendering(true)
aK:update()
aD.Parent=aB
aD.Size=aG
aF:Play()end local aN=function()



aL(aJ)
ay.Selected=false
aD.Parent=nil
aK:changeRendering(false)end


U[ay]=table.freeze{
Unselect=aN,
Select=aM
}

T[ay]=table.freeze{
SelectTabButton=aC,
Container=aD
}

table.insert(S,ay)

u(aC.Activated,function()
ay:Select()
end)

if ay.Selected then
ay:Select()
end

return ay
end

function ag:StartWindow(av)
local aw=av.MinimizeButton
local ax=av.MainFrame
local ay=av.Resizers
local az=av.TopBar

local aA=av.SubTitle
local aB=av.Title

Y=av.Dropdowns
ab=av.MainFrame
ad=av.UIScale
ae=av.Flags

local aC=ax.Size
local aD=0

function ag:MinimizeButton()
if(tick()-aD)<0 then
return false
end

if self.Minimized then
aw.Image="rbxassetid://10734896206"
J(ax,"Size",aC,0.25):Play()
else
aC=ax.Size
aw.Image="rbxassetid://10734924532"
J(ax,"Size",UDim2.fromOffset(ax.Size.X.Offset,az.Size.Y.Offset),0.25):Play()
end

for aE,aF in ay do
aF.Visible=self.Minimized
end

self.Minimized=not self.Minimized
aD=tick()+0.5

return true
end

function ag:GetTitle()
return aB.Text
end

function ag:GetSubTitle()
return aA.Text
end

function ag:SetTitle(aE)
assert(type(aE)=="string",`"Window.SetTitle". 'string' expected, got {typeof(aE)}`)
assert(#aE>0,"\"Window.SetTitle\". the new 'Title' is too short.")

aB.Text=aE
end

function ag:SetSubTitle(aE)
assert(type(aE)=="string",`"Window.SetSubTitle". 'string' expected, got {typeof(aE)}`)
assert(#aE>0,"\"Window.SetSubTitle\". the new 'SubTitle' is too short.")

aA.Text=aE
end

W=E("Frame",I,{
Size=UDim2.new(0,280,1,0),
Position=UDim2.fromScale(1,0),
AnchorPoint=Vector2.new(1,0),
BackgroundTransparency=1,
Elements={
Padding={
PaddingBottom=UDim.new(0,20)
},
ListLayout={
HorizontalAlignment=Enum.HorizontalAlignment.Center,
VerticalAlignment=Enum.VerticalAlignment.Bottom,
SortOrder=Enum.SortOrder.LayoutOrder,
Padding=UDim.new(0,20)
}
}
})

aa=E("TextButton","OutBox",{
Size=UDim2.fromScale(1,1),
BackgroundTransparency=0.3,
AutoButtonColor=false,
Text="",
ThemeTag={
BackgroundColor3="Colors.Buttons.Default"
},
Childs={
ax:FindFirstChildOfClass"UICorner":Clone(),
E("Frame","Template",{
Size=UDim2.new(0.35,60,0.20,80),
Position=UDim2.fromScale(0.5,0.5),
AnchorPoint=Vector2.new(0.5,0.5),
Active=true,
Elements={
Corner=UDim.new(0,6),
Gradient={
Rotation=45,
ThemeTag={
Color="Colors.Background"
}
}
},
Childs={
E("TextLabel","Title",{
Size=UDim2.new(1,-20,0,20),
TextTruncate=Enum.TextTruncate.AtEnd,
TextSize=15,
Position=UDim2.new(0.5,0,0,28),
AnchorPoint=Vector2.new(0.5,0),
BackgroundTransparency=1,
ThemeTag={
Font="Font.ExtraBold",
TextColor3="Colors.Text.Default"
}
}),
E("TextLabel","Description",{
Position=UDim2.new(0.5,0,0,46),
Size=UDim2.new(1,-20,0,0),
AnchorPoint=Vector2.new(0.5,0),
TextWrapped=true,
TextSize=11,
AutomaticSize=Enum.AutomaticSize.Y,
BackgroundTransparency=1,
ThemeTag={
TextColor3="Colors.Text.Darker",
Font="Font.Medium"
}
}),
E("Frame","Options",{
Size=UDim2.new(1,-20,0.15,18),
Position=UDim2.new(0.5,0,1,-10),
AnchorPoint=Vector2.new(0.5,1),
BackgroundTransparency=1,
Elements={
Padding={
PaddingLeft=UDim.new(0,10),
PaddingRight=UDim.new(0,10),
PaddingBottom=UDim.new(0,30),
PaddingTop=UDim.new(0,30)
},
ListLayout={
HorizontalAlignment=Enum.HorizontalAlignment.Right,
VerticalAlignment=Enum.VerticalAlignment.Center,
FillDirection=Enum.FillDirection.Horizontal
}
}
})
}
})
}
})

aa.Template:SetAttribute("OriginalSize",aa.Template.Size)

u(aa.Activated,function()
if Z~=nil and not Z.Closing and not Z.Closed then
Z:Close()
end
end)

ag.StartWindow=nil
end

function ag:DeleteFlags()
return ae()
end

function ag:SetFlag(av,aw)
assert(type(av)=="string",`"Window.SetFlag[param 1]". 'string' expected, got {typeof(av)}`)

if at[typeof(aw)]~=true then
local ax={}

for ay,az in at do
table.insert(ax,ay)
end

return error(`"Window.SetFlag[param 2]". '{table.concat(ax,"', '")}' expected, got {typeof(aw)}`,2)
end

ae[av]=aw
end

function ag:GetFlag(av)
return ae[av]
end

function ag:ReadFile(av)
assert(type(av)=="string",`"Window.ReadFile[param 1]". 'string' expected, got {typeof(av)}`)
av=`{self.ScriptFolder}/{av}`

if f~=nil and(isfile==nil or not isfile(av))then
return f(av)
end
end

function ag:WriteFile(av,aw)
assert(type(av)=="string",`"Window.WriteFile[param 1]". 'string' expected, got {typeof(av)}`)
av=`{self.ScriptFolder}/{av}`

if aw~=nil and type(aw)~="string"then
error(`"Window.WriteFile[param 2]". 'string', or 'nil' expected, got {typeof(aw)}`,2)
end

if aw==nil then
if c~=nil then
c(`{self.ScriptFolder}/{av}`)
return true
end
else
if e~=nil then
z(`{self.ScriptFolder}/{av}`)
return true
end
end

return false
end

function ag:NewMinimizer(av)
local aw=type(av)=="table"and(av[1]or av.KeyCode)or av

if not au(aw)then
error(`"Window.NewMinimizer.KeyCode". 'KeyCode' expected, got {typeof(aw)}`,2)
end

local ax=setmetatable({
KeyCode=aw
},aj)

u(i.InputBegan,function(ay)
if ay.KeyCode==ax.KeyCode then
ag:Minimize()
end
end)

return ax
end

function ag:Dialog(av)
if self.Minimized then
while not self:MinimizeButton()do task.wait()end
end

if Z then
Z:Close(true)
end

local aw=av.Title or av.Name
local ax=av.Content or av.Description
local ay=av.Options

assert(type(aw)=="string",`"Window.Dialog.Title". 'string' expected, got {typeof(aw)}`)
assert(type(ax)=="string",`"Window.Dialog.Content". 'string' expected, got {typeof(ax)}`)
assert(type(ay)=="table",`"Window.Dialog.Options". 'table' expected, got {typeof(ay)}`)
assert(#ay>0,"\"Window.Dialog.Options\". requires one or more options.")local az=function()


local az=aa.Template
local aA=az.Description
local aB=az.Title

local aC=az:GetAttribute"OriginalSize"
local aD=UDim2.new(aC.X.Scale*1.2,aC.X.Offset,aC.Y.Scale*1.2,aC.Y.Offset)

az.Size=aD
aa.Parent=ab
aA.Text=ax
aB.Text=aw

J(az,"Size",aC,0.3):Play()

local aE=ak.Dialog.new(aA,aB)
aE.NEW_SIZE=aD
aE.TEMPLATE=az

for aF,aG in az.Options:GetChildren()do
if aG:IsA"GuiObject"then
aG:Destroy()
end
end

for aF=#ay,1,-1 do
aE:NewOption(ay[aF])
end

return aE end


Z=az()
return Z
end

function ag:SetNotifyDefaultIcon(av)
assert(type(av)=="string",`"Window.SetNotifyDefaultIcon[param 1]". 'string' expected, got {typeof(av)}`)

af=av
end

function ag:Notify(av)
if type(av)~="table"then
av={}
end

local aw=av[1]or av.Name or av.Title
local ax=av[2]or av.Content
local ay=av[3]or av.Icon or av.Image
local az=av[4]or av.Duration or av.Countdown or av.Time

if self.NOTIFICATION_GROUP then
if az==nil then az=self.Duration end
if ax==nil then ax=self.Content end
if aw==nil then aw=self.Title end
if ay==nil then ay=self.Icon end
end

assert(type(aw)=="string",`"Window.Notify.Title". 'string' expected, got {typeof(aw)}`)
assert(type(ax)=="string",`"Window.Notify.Content". 'string' expected, got {typeof(aw)}`)
assert(ay==nil or type(ay)=="string",`"Window.Notify.Icon". 'nil' or 'string' expected, got {typeof(ay)}`)

if az~=nil and type(az)~="number"then
error(`"Window.Notify.Time". 'number', or 'nil' expected, got {typeof(az)}`,2)
elseif az==nil then
az=5
end

local aA=E("Frame","Notification",W,{
Size=UDim2.new(0.85,0,0,60),
BackgroundTransparency=1,
AutomaticSize=Enum.AutomaticSize.Y
})

local aB=E("TextButton",aA,{
AutomaticSize=Enum.AutomaticSize.Y,
Size=UDim2.fromScale(1,1),
AutoButtonColor=false,
Text="",
ThemeTag={
BackgroundTransparency="BackgroundTransparency"
},
Elements={
Corner=UDim.new(0,9),
Gradient={
Rotation=45,
ThemeTag={
Color="Colors.Background"
}
}
}
})

local aC=E("UIScale",aA)

local aD=E("Frame","Holder",aB,{
AutomaticSize=Enum.AutomaticSize.Y,
BackgroundTransparency=1,
Size=UDim2.fromScale(1,1),
Elements={
ListLayout={
SortOrder=Enum.SortOrder.LayoutOrder,
VerticalAlignment=Enum.VerticalAlignment.Center,
Padding=UDim.new(0,4)
},
Padding={
PaddingBottom=UDim.new(0,8),
PaddingTop=UDim.new(0,8),
PaddingLeft=UDim.new(0,40)
}
}
})

local aE=E("TextLabel",aD,{
Size=UDim2.new(1,0,0,20),
TextTruncate=Enum.TextTruncate.AtEnd,
TextXAlignment=Enum.TextXAlignment.Left,
TextYAlignment=Enum.TextYAlignment.Bottom,
BackgroundTransparency=1,
TextSize=14,
ThemeTag={
TextColor3="Colors.Text.Default",
Font="Font.Bold"
}
})

local aF=E("TextLabel",aD,{
Size=UDim2.new(1,0,0,20),
TextXAlignment=Enum.TextXAlignment.Left,
TextYAlignment=Enum.TextYAlignment.Top,
AutomaticSize=Enum.AutomaticSize.Y,
BackgroundTransparency=1,
TextWrapped=true,
TextSize=12,
ThemeTag={
TextColor3="Colors.Text.Dark",
Font="Font.Normal"
}
})

local aG=E("ImageLabel",aB,{
Size=UDim2.fromOffset(24,24),
Position=UDim2.new(0,8,0.5,0),
AnchorPoint=Vector2.new(0,0.5),
BackgroundTransparency=1,
ThemeTag={
ImageColor3="Colors.Icons"
}
})

local aH=E("TextLabel",aB,{
Size=UDim2.new(0,40,0,16),
Position=UDim2.new(1,-10,0,8),
AnchorPoint=Vector2.new(1,0),
BackgroundTransparency=1,
TextSize=10,
ThemeTag={
TextColor3="Colors.Text.Darker",
Font="Font.Normal"
}
})

local aI=false

local aJ=J(aC,"Scale",1.22,0.35)
local aK=J(aC,"Scale",1.00,0.35)

local aL=setmetatable({
TITLE_LABEL=aE,
DESCRIPTION_LABEL=aF,
VISIBLE_ELEMENT=aA,
DESTROY_ELEMENT=aA,
NOTIFICATION=aB,

Kind="Notification",
Closed=false,
Parent=self
},ai)

function aL:Close()
if self.Closed==true then return end

self:Destroy()
self.Closed=true

local aM=J(aB,"Position",UDim2.fromScale(3,0),0.8)
aM:Play()
aM.Completed:Wait()
aA:Destroy()
end local aM=function()


ay=s:GetIconByName(ay or af)
aG.Image=ay

if not O(ay)then
aG.Visible=false
aD.UIPadding.PaddingLeft=UDim.new(0,15)
end

aB.Position=UDim2.fromScale(3,0)
J(aB,"Position",UDim2.fromScale(0,0),0.35):Play()

aE.Text=aw
aF.Text=ax

local aM=aB.MouseLeave

while az>0 do
aH.Text=Q(az)
if aI==true then aM:Wait()end
az-=task.wait()
end

aL:Close()end


u(aB.MouseButton1Down,function()aJ:Play()aI=true end)
u(aB.MouseLeave,function()aK:Play()aI=false end)

task.defer(aM)

return aL
end

function ag:NewNotifyGroup(av)
local aw=av[1]or av.Name or av.Title
local ax=av[2]or av.Content
local ay=av[3]or av.Icon or av.Image
local az=av[4]or av.Duration or av.Countdown or av.Time

if aw~=nil and type(aw)~="string"then
error(`"Window.NewNotifyGroup.Title". 'string', or 'nil' expected, got {typeof(aw)}`,2)
end

if ax~=nil and type(ax)~="string"then
error(`"Window.NewNotifyGroup.Content". 'string', or 'nil' expected, got {typeof(ax)}`,2)
end

if ay~=nil and type(ay)~="string"then
error(`"Window.NewNotifyGroup.Icon". 'string', or 'nil' expected, got {typeof(ay)}`,2)
end

if az~=nil and type(az)~="number"then
error(`"Window.NewNotifyGroup.Time". 'number', or 'nil' expected, got {typeof(az)}`,2)
end

return{
NOTIFICATION_GROUP=true,
Notify=ag.Notify,

Duration=az,
Content=ax,
Title=aw,
Icon=ay,
}
end

function ag:GetTabByTitle(av)
assert(type(av)=="string",`"Window.GetTabByTitle[param 1]". 'string' expected, got {typeof(av)}`)

for aw=1,#S do
if S[aw].Title==av then
return S[aw]
end
end
end

ag.NewNotificationGroup=ag.NewNotifyGroup
ag.SetDefaultNotifyIcon=SetNotifyDefaultIcon
ag.GetTabByName=ag.GetTabByTitle
ag.Notificafion=ag.Notify

R.Window=ag
end local aa=function(

aa, ab)
local ac=ab.Size.Y.Offset
local ad=UDim2.new(0,aa.TabSize or s.Default.TabSize,1,-ac)
local ae=UDim2.new(1,-ad.X.Offset,1,-ac)

local af=E("ScrollingFrame","TabsScroll",{
AutomaticCanvasSize=Enum.AutomaticSize.Y,
ScrollingDirection=Enum.ScrollingDirection.Y,
Position=UDim2.new(0,0,1,0),
AnchorPoint=Vector2.new(0,1),
ScrollBarThickness=2.2,
BackgroundTransparency=1,
ScrollBarImageTransparency=0.2,
CanvasSize=UDim2.new(),
BorderSizePixel=0,
Size=ad,
ThemeTag={
ScrollBarImageColor3="Colors.ScrollBar"
},
Elements={
Padding={
PaddingLeft=UDim.new(0,10),
PaddingRight=UDim.new(0,10),
PaddingTop=UDim.new(0,10),
PaddingBottom=UDim.new(0,10)
},
ListLayout={
Padding=UDim.new(0,5)
}
}
})

local ag=E("Frame","Containers",{
Size=ae,
AnchorPoint=Vector2.new(1,1),
Position=UDim2.new(1,0,1,0),
BackgroundTransparency=1,
ClipsDescendants=true
})

return af,ag end


function s:GetIconByName(ab)
if ab==nil then return end
assert(ab,`"Library.GetIconByName". 'string' expected, got {typeof(ab)}`)

if O(ab)or#ab==0 then
return ab
end

local ac=M(ab)

if self.Icons[ac]then
return"rbxassetid://"..self.Icons[ac]
end

for ad,ae in self.Icons do
if ad:find(ac,1,true)then
return"rbxassetid://"..ae
end
end
end

function s:IsValidTheme(ab)
assert(type(ab)=="string",`"Library.IsValidTheme". string extected, got {typeof(ab)}`)

return self.Themes[ab]~=nil
end

function s:GetThemes()
local ab={}
for ac,ad in self.Themes do
table.insert(ab,ac)
end
return ab
end

function s:GetTheme(ab)
assert(ab==nil or type(ab)=="string",`"Library.GetTheme". 'string' expected, got {typeof(ab)}`)

if ab==nil then
return self.CurrentTheme
end

local ac=self.Themes[ab]
assert(ac~=nil,`"Library.GetTheme". theme not found: {ab}`)
return ac
end

function s:SetTheme(ab)
assert(type(ab)=="string",`"Library.SetTheme". string extected, got {typeof(ab)}`)
local ac=self.Themes[ab]
assert(ac,`"Library.SetTheme". theme not found: {ab}`)

self.CurrentTheme=ac
self.WindowSettings.SelectedTheme=ac.Name

C:update()
end

function s:SetUIScale(ab)
local ac=B.MIN_SCALE
local ad=B.MAX_SCALE

assert(type(ab)=="number",`"Library.SetUIScale". 'number' expected, got {typeof(ab)}`)
assert(ab>=ac and ab<=ad,`"Library.SetUIScale". Min Scale: {ac}, Max Scale: {ad}`)

I.Scale.Scale=P(ab)
end

function s:GetMaxScale()
return B.MAX_SCALE
end

function s:GetMinScale()
return B.MIN_SCALE
end

function s:GetCurrentTheme()
if not self.LOADED_UI_LIBRARY then
return error("failed to get current theme: UI is not loaded",2)
end
return self.CurrentTheme
end

function s:Destroy()
for ab,ac in self.Connections do
ac:Disconnect()
end

if I and I:GetAttribute"UID"==self.SCREENGUI_UID then
pcall(I.Destroy,I)
end
end

function s:MakeWindow(ab)
if self.LOADED_UI_LIBRARY then
return error("you can create only 1 Window",2)
end

local ac=math.random()
I:SetAttribute("UID",ac)
self.SCREENGUI_UID=ac
I:ClearAllChildren()

local ad=E("UIScale","Scale",I,{
Scale=P(1)
})

local ae={
Title=ab[1]or ab.Name or ab.Title,
SubTitle=ab[2]or ab.SubName or ab.SubTitle,
ScriptFolder=ab[3]or ab.ScriptFolder or ab.FolderName
}

assert(type(ae.Title)=="string",`"Window.Title". 'string' expected, got {typeof(ae.Title)}`)
assert(type(ae.SubTitle)=="string",`"Window.SubTitle". 'string' expected, got {typeof(ae.SubTitle)}`)

if ae.ScriptFolder~=nil and type(ae.ScriptFolder)~="string"then
return error(`"Window.ScriptFolder". 'string', or nil expected, got {typeof(ae.ScriptFolder)}`,2)
end

local af=(function()
local af=ae.ScriptFolder
local ag=false

local ah,ai=pcall(function()
return af and k:JSONDecode(f(`{af}/LibrarySettings.json`))
end)

if type(ai)~="table"then
ai={}
end local aj=function()


ag=false

return pcall(function()
return z(`{af}/LibrarySettings.json`,k:JSONEncode(ai))
end)end local ak=function(


ak, al, am)
rawset(ai,al,am)

if af and not ag then
ag=true
task.delay(0.5,aj)
end end


return setmetatable({},{
__newindex=ak,
__index=ai
})
end)()

local ag=(function()
local ag=ae.ScriptFolder
local ah=false

local ai,aj=pcall(function()
return ag and k:JSONDecode(f(`{ag}/ScriptFlags.json`))
end)

if type(aj)~="table"then
aj={}
end local ak=function()


ah=false

return pcall(function()
z(`{ag}/ScriptFlags.json`,k:JSONEncode(aj))
end)end local al=function(


al, am, an)
rawset(aj,am,an)

if ag and not ah then
ah=true
task.delay(0.5,ak)
end end local am=function()



table.clear(aj)
return pcall(function()
return ag and c(`{ag}/ScriptFlags.json`)
end)end


return setmetatable({},{
__newindex=al,
__call=am,
__index=aj
})
end)()

self.ThemesObjects=C
self.WindowSettings=af
self.Flags=ag

if type(af.SelectedTheme)=="string"and self:IsValidTheme(af.SelectedTheme)then
self:SetTheme(af.SelectedTheme)
else
self:SetTheme(self.Default.Theme)
end

self.LOADED_UI_LIBRARY=true

local ah=self.Default.UISize

if af and type(af.UISize)=="table"then
local ak,al=unpack(af.UISize)

if type(ak)=="number"and type(al)=="number"then
local am=I.AbsoluteSize
ak=math.clamp(ak,430,1000)
al=math.clamp(al,200,500)
ah=UDim2.fromOffset(ak,al)
end
end

local ak=E("Frame","Window",I,{
Position=UDim2.new(0.5,-ah.X.Offset/2,0.5,-ah.Y.Offset/2),
Active=true,
Size=ah,
ThemeTag={
BackgroundTransparency="BackgroundTransparency"
},
Elements={
Corner=UDim.new(0,8),
Gradient={
Rotation=45,
ThemeTag={
Color="Colors.Background"
}
}
}
})

u(ak.Destroying,function()
self:Destroy()
end)

u(I:GetAttributeChangedSignal"UID",function()
self:Destroy()
ak:Destroy()
end)

D.Draggable(ak,ad,0.5)

local al=E("Folder","Components",ak)
local am=E("Folder","Dropdowns",I)

local an=E("Frame","TopBar",al,{
Size=UDim2.new(1,0,0,28),
BackgroundTransparency=1
})

local ao=E("TextLabel","Title",an,{
TextXAlignment=Enum.TextXAlignment.Left,
AutomaticSize=Enum.AutomaticSize.XY,
Position=UDim2.new(0,15,0.5,0),
AnchorPoint=Vector2.new(0,0.5),
Text=ae.Title,
TextSize=12,
BackgroundTransparency=1,
ThemeTag={
TextColor3="Colors.Text.Default",
Font="Font.Bold"
},
Childs={
E("TextLabel","SubTitle",{
Size=UDim2.fromScale(0,1),
AutomaticSize="X",
AnchorPoint=Vector2.new(0,1),
Position=UDim2.new(1,5,0.9),
Text=ae.SubTitle,
BackgroundTransparency=1,
TextXAlignment="Left",
TextYAlignment="Bottom",
TextSize=8,
ThemeTag={
TextColor3="Colors.Text.Dark",
Font="Font.Normal"
}
})
}
})

local ap=E("Folder","Buttons",an,{
Childs={
E("ImageButton","Close",{
Size=UDim2.new(0,18,0,18),
Position=UDim2.new(1,-10,0.5),
AnchorPoint=Vector2.new(1,0.5),
BackgroundTransparency=1,
BackgroundColor3=Color3.fromRGB(255,35,35),
AutoButtonColor=false,
ThemeTag={
Image="Icons.Close"
},
Elements={
Corner=UDim.new(0.2,0)
}
}),
E("ImageButton","Minimize",{
Size=UDim2.new(0,18,0,18),
Position=UDim2.new(1,-35,0.5),
AnchorPoint=Vector2.new(1,0.5),
BackgroundTransparency=1,
BackgroundColor3=Color3.new(1,1,1),
Image="rbxassetid://10734896206",
AutoButtonColor=false,
Elements={
Corner=UDim.new(0.2,0)
}
})
}
})

local aq=ap.Minimize
local ar=ap.Close

local as=setmetatable(ae,{
__index=R.Window
})

local at,au=aa(af,an)

at.Parent=al
au.Parent=al

local av=table.freeze{
ContainerHolder=au,
TabsContainer=at,
Components=al,
MainFrame=ak
}

function as:GetElements()
return av
end

local aw=E("Frame","ControlWindowSize",ak,{
Size=UDim2.new(0,35,0,35),
Position=ak.Size,
AnchorPoint=Vector2.new(0.8,0.8),
BackgroundTransparency=1,
Active=true,
Elements={
Corner=UDim.new(0,6)
},
ThemeTag={
BackgroundColor3="Colors.OnPrimary"
}
})

local ax=E("Frame","ControlTabsSize",ak,{
Size=UDim2.new(0,16,0.75,-30),
Position=UDim2.new(0,at.Size.X.Offset,0.5,15),
AnchorPoint=Vector2.new(0.5,0.5),
BackgroundTransparency=1,
Active=true,
Elements={
Corner=UDim.new(0,6)
},
ThemeTag={
BackgroundColor3="Colors.OnPrimary"
}
})local ay=function(

ay)
local az=ay:GetAttribute"Resizing"
ay:SetAttribute("Resizing",tick())

if az and(tick()-az)<=0.1 then
return nil
end

J(ay,"BackgroundTransparency",0.5,0.3):Play()
while tick()-ay:GetAttribute"Resizing"<=0.1 do task.wait()end
J(ay,"BackgroundTransparency",1,0.4):Play()end


u(aw:GetPropertyChangedSignal"Position",function()
ay(aw)
local az=aw.Position
ak.Size=az
af.UISize={az.X.Offset,az.Y.Offset}
end)

u(ax:GetPropertyChangedSignal"Position",function()
ay(ax)
local az=ax.Position
at.Size=UDim2.new(0,az.X.Offset,1,-an.Size.Y.Offset)
au.Size=UDim2.new(1,-at.Size.X.Offset,1,-an.Size.Y.Offset)
af.TabSize=az.X.Offset
end)

D.Draggable(aw,ad,0.68,function(az,aA,aB,aC)
return UDim2.fromOffset(math.clamp(aA,430,1000),math.clamp(aC,200,500))
end)

D.Draggable(ax,ad,0.68,function(aA,aB)
return UDim2.new(0,math.clamp(aB,135,210),0.5,15)
end)

local aA={
Title="Close Window?",
Content="You Want Close UI?",
Options={
{
Title="Yes",
Callback=function()self:Destroy()end
},
{
Title="No"
}
}
}

u(aq.MouseEnter,function()aq.BackgroundTransparency=0.65 end)
u(aq.MouseLeave,function()aq.BackgroundTransparency=1.00 end)

u(ar.MouseEnter,function()ar.BackgroundTransparency=0.65 end)
u(ar.MouseLeave,function()ar.BackgroundTransparency=1.00 end)

as.SetUIScale=self.SetUIScale
as.SUBTITLE_LABEL=ao.SubTitle
as.TITLE_LABEL=ao

local aB=as:StartWindow{
Resizers={aw,ax},
MinimizeButton=aq,
Dropdowns=am,
MainFrame=ak,
TopBar=an,

SubTitle=ao.SubTitle,
Title=ao,

UIScale=ad,
Flags=ag
}

u(aq.Activated,function()
as:MinimizeButton()
end)

u(ar.Activated,function()
as:Dialog(aA)
end)

return as
end

return s

end)()

-- ================= DATA TERTANAM =================
local Icons = (function()
return {
	accessibility = 10709751939,
	activity = 10709752035,
	airvent = 10709752131,
	airplay = 10709752254,
	alarmcheck = 10709752405,
	alarmclock = 10709752630,
	alarmclockoff = 10709752508,
	alarmminus = 10709752732,
	alarmplus = 10709752825,
	album = 10709752906,
	alertcircle = 10709752996,
	alertoctagon = 10709753064,
	alerttriangle = 10709753149,
	aligncenter = 10709753570,
	aligncenterhorizontal = 10709753272,
	aligncentervertical = 10709753421,
	alignendhorizontal = 10709753692,
	alignendvertical = 10709753808,
	alignhorizontaldistributecenter = 10747779791,
	alignhorizontaldistributeend = 10747784534,
	alignhorizontaldistributestart = 10709754118,
	alignhorizontaljustifycenter = 10709754204,
	alignhorizontaljustifyend = 10709754317,
	alignhorizontaljustifystart = 10709754436,
	alignhorizontalspacearound = 10709754590,
	alignhorizontalspacebetween = 10709754749,
	alignjustify = 10709759610,
	alignleft = 10709759764,
	alignright = 10709759895,
	alignstarthorizontal = 10709760051,
	alignstartvertical = 10709760244,
	alignverticaldistributecenter = 10709760351,
	alignverticaldistributeend = 10709760434,
	alignverticaldistributestart = 10709760612,
	alignverticaljustifycenter = 10709760814,
	alignverticaljustifyend = 10709761003,
	alignverticaljustifystart = 10709761176,
	alignverticalspacearound = 10709761324,
	alignverticalspacebetween = 10709761434,
	anchor = 10709761530,
	angry = 10709761629,
	annoyed = 10709761722,
	aperture = 10709761813,
	apple = 10709761889,
	archive = 10709762233,
	archiverestore = 10709762058,
	armchair = 10709762327,
	arrowbigdown = 10747796644,
	arrowbigleft = 10709762574,
	arrowbigright = 10709762727,
	arrowbigup = 10709762879,
	arrowdown = 10709767827,
	arrowdowncircle = 10709763034,
	arrowdownleft = 10709767656,
	arrowdownright = 10709767750,
	arrowleft = 10709768114,
	arrowleftcircle = 10709767936,
	arrowleftright = 10709768019,
	arrowright = 10709768347,
	arrowrightcircle = 10709768226,
	arrowup = 10709768939,
	arrowupcircle = 10709768432,
	arrowupdown = 10709768538,
	arrowupleft = 10709768661,
	arrowupright = 10709768787,
	asterisk = 10709769095,
	atsign = 10709769286,
	award = 10709769406,
	axe = 10709769508,
	axis3d = 10709769598,
	baby = 10709769732,
	backpack = 10709769841,
	baggageclaim = 10709769935,
	banana = 10709770005,
	banknote = 10709770178,
	barchart = 10709773755,
	barchart2 = 10709770317,
	barchart3 = 10709770431,
	barchart4 = 10709770560,
	barcharthorizontal = 10709773669,
	barcode = 10747360675,
	baseline = 10709773863,
	bath = 10709773963,
	battery = 10709774640,
	batterycharging = 10709774068,
	batteryfull = 10709774206,
	batterylow = 10709774370,
	batterymedium = 10709774513,
	beaker = 10709774756,
	bed = 10709775036,
	beddouble = 10709774864,
	bedsingle = 10709774968,
	beer = 10709775167,
	bell = 10709775704,
	bellminus = 10709775241,
	belloff = 10709775320,
	bellplus = 10709775448,
	bellring = 10709775560,
	bike = 10709775894,
	binary = 10709776050,
	bitcoin = 10709776126,
	bluetooth = 10709776655,
	bluetoothconnected = 10709776240,
	bluetoothoff = 10709776344,
	bluetoothsearching = 10709776501,
	bold = 10747813908,
	bomb = 10709781460,
	bone = 10709781605,
	book = 10709781824,
	bookopen = 10709781717,
	bookmark = 10709782154,
	bookmarkminus = 10709781919,
	bookmarkplus = 10709782044,
	bot = 10709782230,
	box = 10709782497,
	boxselect = 10709782342,
	boxes = 10709782582,
	briefcase = 10709782662,
	brush = 10709782758,
	bug = 10709782845,
	building = 10709783051,
	building2 = 10709782939,
	bus = 10709783137,
	cake = 10709783217,
	calculator = 10709783311,
	calendar = 10709789505,
	calendarcheck = 10709783474,
	calendarcheck2 = 10709783392,
	calendarclock = 10709783577,
	calendardays = 10709783673,
	calendarheart = 10709783835,
	calendarminus = 10709783959,
	calendaroff = 10709788784,
	calendarplus = 10709788937,
	calendarrange = 10709789053,
	calendarsearch = 10709789200,
	calendarx = 10709789407,
	calendarx2 = 10709789329,
	camera = 10709789686,
	cameraoff = 10747822677,
	car = 10709789810,
	carrot = 10709789960,
	cast = 10709790097,
	charge = 10709790202,
	check = 10709790644,
	checkcircle = 10709790387,
	checkcircle2 = 10709790298,
	checksquare = 10709790537,
	chefhat = 10709790757,
	cherry = 10709790875,
	chevrondown = 10709790948,
	chevronfirst = 10709791015,
	chevronlast = 10709791130,
	chevronleft = 10709791281,
	chevronright = 10709791437,
	chevronup = 10709791523,
	chevronsdown = 10709796864,
	chevronsdownup = 10709791632,
	chevronsleft = 10709797151,
	chevronsleftright = 10709797006,
	chevronsright = 10709797382,
	chevronsrightleft = 10709797274,
	chevronsup = 10709797622,
	chevronsupdown = 10709797508,
	chrome = 10709797725,
	circle = 10709798174,
	circledot = 10709797837,
	circleellipsis = 10709797985,
	circleslashed = 10709798100,
	citrus = 10709798276,
	clapperboard = 10709798350,
	clipboard = 10709799288,
	clipboardcheck = 10709798443,
	clipboardcopy = 10709798574,
	clipboardedit = 10709798682,
	clipboardlist = 10709798792,
	clipboardsignature = 10709798890,
	clipboardtype = 10709798999,
	clipboardx = 10709799124,
	clock = 10709805144,
	clock1 = 10709799535,
	clock10 = 10709799718,
	clock11 = 10709799818,
	clock12 = 10709799962,
	clock2 = 10709803876,
	clock3 = 10709803989,
	clock4 = 10709804164,
	clock5 = 10709804291,
	clock6 = 10709804435,
	clock7 = 10709804599,
	clock8 = 10709804784,
	clock9 = 10709804996,
	cloud = 10709806740,
	cloudcog = 10709805262,
	clouddrizzle = 10709805371,
	cloudfog = 10709805477,
	cloudhail = 10709805596,
	cloudlightning = 10709805727,
	cloudmoon = 10709805942,
	cloudmoonrain = 10709805838,
	cloudoff = 10709806060,
	cloudrain = 10709806277,
	cloudrainwind = 10709806166,
	cloudsnow = 10709806374,
	cloudsun = 10709806631,
	cloudsunrain = 10709806475,
	cloudy = 10709806859,
	clover = 10709806995,
	code = 10709810463,
	code2 = 10709807111,
	codepen = 10709810534,
	codesandbox = 10709810676,
	coffee = 10709810814,
	cog = 10709810948,
	coins = 10709811110,
	columns = 10709811261,
	command = 10709811365,
	compass = 10709811445,
	component = 10709811595,
	conciergebell = 10709811706,
	connection = 10747361219,
	contact = 10709811834,
	contrast = 10709811939,
	cookie = 10709812067,
	copy = 10709812159,
	copyleft = 10709812251,
	copyright = 10709812311,
	cornerdownleft = 10709812396,
	cornerdownright = 10709812485,
	cornerleftdown = 10709812632,
	cornerleftup = 10709812784,
	cornerrightdown = 10709812939,
	cornerrightup = 10709813094,
	cornerupleft = 10709813185,
	cornerupright = 10709813281,
	cpu = 10709813383,
	croissant = 10709818125,
	crop = 10709818245,
	cross = 10709818399,
	crosshair = 10709818534,
	crown = 10709818626,
	cupsoda = 10709818763,
	curlybraces = 10709818847,
	currency = 10709818931,
	database = 10709818996,
	delete = 10709819059,
	diamond = 10709819149,
	dice1 = 10709819266,
	dice2 = 10709819361,
	dice3 = 10709819508,
	dice4 = 10709819670,
	dice5 = 10709819801,
	dice6 = 10709819896,
	dices = 10723343321,
	diff = 10723343416,
	disc = 10723343537,
	divide = 10723343805,
	dividecircle = 10723343636,
	dividesquare = 10723343737,
	dollarsign = 10723343958,
	download = 10723344270,
	downloadcloud = 10723344088,
	droplet = 10723344432,
	droplets = 10734883356,
	drumstick = 10723344737,
	edit = 10734883598,
	edit2 = 10723344885,
	edit3 = 10723345088,
	egg = 10723345518,
	eggfried = 10723345347,
	electricity = 10723345749,
	electricityoff = 10723345643,
	equal = 10723345990,
	equalnot = 10723345866,
	eraser = 10723346158,
	euro = 10723346372,
	expand = 10723346553,
	externallink = 10723346684,
	eye = 10723346959,
	eyeoff = 10723346871,
	factory = 10723347051,
	fan = 10723354359,
	fastforward = 10723354521,
	feather = 10723354671,
	figma = 10723354801,
	file = 10723374641,
	filearchive = 10723354921,
	fileaudio = 10723355148,
	fileaudio2 = 10723355026,
	fileaxis3d = 10723355272,
	filebadge = 10723355622,
	filebadge2 = 10723355451,
	filebarchart = 10723355887,
	filebarchart2 = 10723355746,
	filebox = 10723355989,
	filecheck = 10723356210,
	filecheck2 = 10723356100,
	fileclock = 10723356329,
	filecode = 10723356507,
	filecog = 10723356830,
	filecog2 = 10723356676,
	filediff = 10723357039,
	filedigit = 10723357151,
	filedown = 10723357322,
	fileedit = 10723357495,
	fileheart = 10723357637,
	fileimage = 10723357790,
	fileinput = 10723357933,
	filejson = 10723364435,
	filejson2 = 10723364361,
	filekey = 10723364605,
	filekey2 = 10723364515,
	filelinechart = 10723364725,
	filelock = 10723364957,
	filelock2 = 10723364861,
	fileminus = 10723365254,
	fileminus2 = 10723365086,
	fileoutput = 10723365457,
	filepiechart = 10723365598,
	fileplus = 10723365877,
	fileplus2 = 10723365766,
	filequestion = 10723365987,
	filescan = 10723366167,
	filesearch = 10723366550,
	filesearch2 = 10723366340,
	filesignature = 10723366741,
	filespreadsheet = 10723366962,
	filesymlink = 10723367098,
	fileterminal = 10723367244,
	filetext = 10723367380,
	filetype = 10723367606,
	filetype2 = 10723367509,
	fileup = 10723367734,
	filevideo = 10723373884,
	filevideo2 = 10723367834,
	filevolume = 10723374172,
	filevolume2 = 10723374030,
	filewarning = 10723374276,
	filex = 10723374544,
	filex2 = 10723374378,
	files = 10723374759,
	film = 10723374981,
	filter = 10723375128,
	fingerprint = 10723375250,
	fish = 127664059821666,
	flag = 10723375890,
	flagoff = 10723375443,
	flagtriangleleft = 10723375608,
	flagtriangleright = 10723375727,
	flame = 10723376114,
	flashlight = 10723376471,
	flashlightoff = 10723376365,
	flaskconical = 10734883986,
	flaskround = 10723376614,
	fliphorizontal = 10723376884,
	fliphorizontal2 = 10723376745,
	flipvertical = 10723377138,
	flipvertical2 = 10723377026,
	flower = 10747830374,
	flower2 = 10723377305,
	focus = 10723377537,
	folder = 10723387563,
	folderarchive = 10723384478,
	foldercheck = 10723384605,
	folderclock = 10723384731,
	folderclosed = 10723384893,
	foldercog = 10723385213,
	foldercog2 = 10723385036,
	folderdown = 10723385338,
	folderedit = 10723385445,
	folderheart = 10723385545,
	folderinput = 10723385721,
	folderkey = 10723385848,
	folderlock = 10723386005,
	folderminus = 10723386127,
	folderopen = 10723386277,
	folderoutput = 10723386386,
	folderplus = 10723386531,
	foldersearch = 10723386787,
	foldersearch2 = 10723386674,
	foldersymlink = 10723386930,
	foldertree = 10723387085,
	folderup = 10723387265,
	folderx = 10723387448,
	folders = 10723387721,
	forminput = 10723387841,
	forward = 10723388016,
	frame = 10723394389,
	framer = 10723394565,
	frown = 10723394681,
	fuel = 10723394846,
	functionsquare = 10723395041,
	gamepad = 10723395457,
	gamepad2 = 10723395215,
	gauge = 10723395708,
	gavel = 10723395896,
	gem = 10723396000,
	ghost = 10723396107,
	gift = 10723396402,
	giftcard = 10723396225,
	gitbranch = 10723396676,
	gitbranchplus = 10723396542,
	gitcommit = 10723396812,
	gitcompare = 10723396954,
	gitfork = 10723397049,
	gitmerge = 10723397165,
	gitpullrequest = 10723397431,
	gitpullrequestclosed = 10723397268,
	gitpullrequestdraft = 10734884302,
	glass = 10723397788,
	glass2 = 10723397529,
	glasswater = 10723397678,
	glasses = 10723397895,
	globe = 10723404337,
	globe2 = 10723398002,
	grab = 10723404472,
	graduationcap = 10723404691,
	grape = 10723404822,
	grid = 10723404936,
	griphorizontal = 10723405089,
	gripvertical = 10723405236,
	hammer = 10723405360,
	hand = 10723405649,
	handmetal = 10723405508,
	harddrive = 10723405749,
	hardhat = 10723405859,
	hash = 10723405975,
	haze = 10723406078,
	headphones = 10723406165,
	heart = 10723406885,
	heartcrack = 10723406299,
	hearthandshake = 10723406480,
	heartoff = 10723406662,
	heartpulse = 10723406795,
	helpcircle = 10723406988,
	hexagon = 10723407092,
	highlighter = 10723407192,
	history = 10723407335,
	home = 10723407389,
	hourglass = 10723407498,
	icecream = 10723414308,
	image = 10723415040,
	imageminus = 10723414487,
	imageoff = 10723414677,
	imageplus = 10723414827,
	import = 10723415205,
	inbox = 10723415335,
	indent = 10723415494,
	indianrupee = 10723415642,
	infinity = 10723415766,
	info = 10723415903,
	inspect = 10723416057,
	italic = 10723416195,
	japaneseyen = 10723416363,
	joystick = 10723416527,
	key = 10723416652,
	keyboard = 10723416765,
	lamp = 10723417513,
	lampceiling = 10723416922,
	lampdesk = 10723417016,
	lampfloor = 10723417131,
	lampwalldown = 10723417240,
	lampwallup = 10723417356,
	landmark = 10723417608,
	languages = 10723417703,
	laptop = 10723423881,
	laptop2 = 10723417797,
	lasso = 10723424235,
	lassoselect = 10723424058,
	laugh = 10723424372,
	layers = 10723424505,
	layout = 10723425376,
	layoutdashboard = 10723424646,
	layoutgrid = 10723424838,
	layoutlist = 10723424963,
	layouttemplate = 10723425187,
	leaf = 10723425539,
	library = 10723425615,
	lifebuoy = 10723425685,
	lightbulb = 10723425852,
	lightbulboff = 10723425762,
	linechart = 10723426393,
	link = 10723426722,
	link2 = 10723426595,
	link2off = 10723426513,
	list = 10723433811,
	listchecks = 10734884548,
	listend = 10723426886,
	listminus = 10723426986,
	listmusic = 10723427081,
	listordered = 10723427199,
	listplus = 10723427334,
	liststart = 10723427494,
	listvideo = 10723427619,
	listx = 10723433655,
	loader = 10723434070,
	loader2 = 10723433935,
	locate = 10723434557,
	locatefixed = 10723434236,
	locateoff = 10723434379,
	lock = 10723434711,
	login = 10723434830,
	logout = 10723434906,
	luggage = 10723434993,
	magnet = 10723435069,
	mail = 10734885430,
	mailcheck = 10723435182,
	mailminus = 10723435261,
	mailopen = 10723435342,
	mailplus = 10723435443,
	mailquestion = 10723435515,
	mailsearch = 10734884739,
	mailwarning = 10734885015,
	mailx = 10734885247,
	mails = 10734885614,
	map = 10734886202,
	mappin = 10734886004,
	mappinoff = 10734885803,
	maximize = 10734886735,
	maximize2 = 10734886496,
	medal = 10734887072,
	megaphone = 10734887454,
	megaphoneoff = 10734887311,
	meh = 10734887603,
	menu = 10734887784,
	messagecircle = 10734888000,
	messagesquare = 10734888228,
	mic = 10734888864,
	mic2 = 10734888430,
	micoff = 10734888646,
	microscope = 10734889106,
	microwave = 10734895076,
	milestone = 10734895310,
	minimize = 10734895698,
	minimize2 = 10734895530,
	minus = 10734896206,
	minuscircle = 10734895856,
	minussquare = 10734896029,
	monitor = 10734896881,
	monitoroff = 10734896360,
	monitorspeaker = 10734896512,
	moon = 10734897102,
	morehorizontal = 10734897250,
	morevertical = 10734897387,
	mountain = 10734897956,
	mountainsnow = 10734897665,
	mouse = 10734898592,
	mousepointer = 10734898476,
	mousepointer2 = 10734898194,
	mousepointerclick = 10734898355,
	move = 10734900011,
	move3d = 10734898756,
	movediagonal = 10734899164,
	movediagonal2 = 10734898934,
	movehorizontal = 10734899414,
	movevertical = 10734899821,
	music = 10734905958,
	music2 = 10734900215,
	music3 = 10734905665,
	music4 = 10734905823,
	navigation = 10734906744,
	navigation2 = 10734906332,
	navigation2off = 10734906144,
	navigationoff = 10734906580,
	network = 10734906975,
	newspaper = 10734907168,
	octagon = 10734907361,
	option = 10734907649,
	outdent = 10734907933,
	package = 10734909540,
	package2 = 10734908151,
	packagecheck = 10734908384,
	packageminus = 10734908626,
	packageopen = 10734908793,
	packageplus = 10734909016,
	packagesearch = 10734909196,
	packagex = 10734909375,
	paintbucket = 10734909847,
	paintbrush = 10734910187,
	paintbrush2 = 10734910030,
	palette = 10734910430,
	palmtree = 10734910680,
	paperclip = 10734910927,
	partypopper = 10734918735,
	pause = 10734919336,
	pausecircle = 10735024209,
	pauseoctagon = 10734919143,
	pentool = 10734919503,
	pencil = 10734919691,
	percent = 10734919919,
	personstanding = 10734920149,
	phone = 10734921524,
	phonecall = 10734920305,
	phoneforwarded = 10734920508,
	phoneincoming = 10734920694,
	phonemissed = 10734920845,
	phoneoff = 10734921077,
	phoneoutgoing = 10734921288,
	piechart = 10734921727,
	piggybank = 10734921935,
	pin = 10734922324,
	pinoff = 10734922180,
	pipette = 10734922497,
	pizza = 10734922774,
	plane = 10734922971,
	play = 10734923549,
	playcircle = 10734923214,
	plus = 10734924532,
	pluscircle = 10734923868,
	plussquare = 10734924219,
	podcast = 10734929553,
	pointer = 10734929723,
	poundsterling = 10734929981,
	power = 10734930466,
	poweroff = 10734930257,
	printer = 10734930632,
	puzzle = 10734930886,
	quote = 10734931234,
	radio = 10734931596,
	radioreceiver = 10734931402,
	rectanglehorizontal = 10734931777,
	rectanglevertical = 10734932081,
	recycle = 10734932295,
	redo = 10734932822,
	redo2 = 10734932586,
	refreshccw = 10734933056,
	refreshcw = 10734933222,
	refrigerator = 10734933465,
	regex = 10734933655,
	["repeat"] = 10734933966,
	repeat1 = 10734933826,
	reply = 10734934252,
	replyall = 10734934132,
	rewind = 10734934347,
	rocket = 10734934585,
	rockingchair = 10734939942,
	rotate3d = 10734940107,
	rotateccw = 10734940376,
	rotatecw = 10734940654,
	rss = 10734940825,
	ruler = 10734941018,
	russianruble = 10734941199,
	sailboat = 10734941354,
	save = 10734941499,
	scale = 10734941912,
	scale3d = 10734941739,
	scaling = 10734942072,
	scan = 10734942565,
	scanface = 10734942198,
	scanline = 10734942351,
	scissors = 10734942778,
	screenshare = 10734943193,
	screenshareoff = 10734942967,
	scroll = 10734943448,
	search = 10734943674,
	send = 10734943902,
	separatorhorizontal = 10734944115,
	separatorvertical = 10734944326,
	server = 10734949856,
	servercog = 10734944444,
	servercrash = 10734944554,
	serveroff = 10734944668,
	settings = 10734950309,
	settings2 = 10734950020,
	share = 10734950813,
	share2 = 10734950553,
	sheet = 10734951038,
	shield = 10734951847,
	shieldalert = 10734951173,
	shieldcheck = 10734951367,
	shieldclose = 10734951535,
	shieldoff = 10734951684,
	shirt = 10734952036,
	shoppingbag = 10734952273,
	shoppingcart = 10734952479,
	shovel = 10734952773,
	showerhead = 10734952942,
	shrink = 10734953073,
	shrub = 10734953241,
	shuffle = 10734953451,
	sidebar = 10734954301,
	sidebarclose = 10734953715,
	sidebaropen = 10734954000,
	sigma = 10734954538,
	signal = 10734961133,
	signalhigh = 10734954807,
	signallow = 10734955080,
	signalmedium = 10734955336,
	signalzero = 10734960878,
	siren = 10734961284,
	skipback = 10734961526,
	skipforward = 10734961809,
	skull = 10734962068,
	slack = 10734962339,
	slash = 10734962600,
	slice = 10734963024,
	sliders = 10734963400,
	slidershorizontal = 10734963191,
	smartphone = 10734963940,
	smartphonecharging = 10734963671,
	smile = 10734964441,
	smileplus = 10734964188,
	snowflake = 10734964600,
	sofa = 10734964852,
	sortasc = 10734965115,
	sortdesc = 10734965287,
	speaker = 10734965419,
	sprout = 10734965572,
	square = 10734965702,
	star = 10734966248,
	starhalf = 10734965897,
	staroff = 10734966097,
	stethoscope = 10734966384,
	sticker = 10734972234,
	stickynote = 10734972463,
	stopcircle = 10734972621,
	stretchhorizontal = 10734972862,
	stretchvertical = 10734973130,
	strikethrough = 10734973290,
	subscript = 10734973457,
	sun = 10734974297,
	sundim = 10734973645,
	sunmedium = 10734973778,
	sunmoon = 10734973999,
	sunsnow = 10734974130,
	sunrise = 10734974522,
	sunset = 10734974689,
	superscript = 10734974850,
	swissfranc = 10734975024,
	switchcamera = 10734975214,
	sword = 10734975486,
	swords = 10734975692,
	syringe = 10734975932,
	table = 10734976230,
	table2 = 10734976097,
	tablet = 10734976394,
	tag = 10734976528,
	tags = 10734976739,
	target = 10734977012,
	tent = 10734981750,
	terminal = 10734982144,
	terminalsquare = 10734981995,
	textcursor = 10734982395,
	textcursorinput = 10734982297,
	thermometer = 10734983134,
	thermometersnowflake = 10734982571,
	thermometersun = 10734982771,
	thumbsdown = 10734983359,
	thumbsup = 10734983629,
	ticket = 10734983868,
	timer = 10734984606,
	timeroff = 10734984138,
	timerreset = 10734984355,
	toggleleft = 10734984834,
	toggleright = 10734985040,
	tornado = 10734985247,
	toybrick = 10747361919,
	train = 10747362105,
	trash = 10747362393,
	trash2 = 10747362241,
	treedeciduous = 10747362534,
	treepine = 10747362748,
	trees = 10747363016,
	trendingdown = 10747363205,
	trendingup = 10747363465,
	triangle = 10747363621,
	trophy = 10747363809,
	truck = 10747364031,
	tv = 10747364593,
	tv2 = 10747364302,
	type = 10747364761,
	umbrella = 10747364971,
	underline = 10747365191,
	undo = 10747365484,
	undo2 = 10747365359,
	unlink = 10747365771,
	unlink2 = 10747397871,
	unlock = 10747366027,
	upload = 10747366434,
	uploadcloud = 10747366266,
	usb = 10747366606,
	user = 10747373176,
	usercheck = 10747371901,
	usercog = 10747372167,
	userminus = 10747372346,
	userplus = 10747372702,
	userx = 10747372992,
	users = 10747373426,
	utensils = 10747373821,
	utensilscrossed = 10747373629,
	venetianmask = 10747374003,
	verified = 10747374131,
	vibrate = 10747374489,
	vibrateoff = 10747374269,
	video = 10747374938,
	videooff = 10747374721,
	view = 10747375132,
	voicemail = 10747375281,
	volume = 10747376008,
	volume1 = 10747375450,
	volume2 = 10747375679,
	volumex = 10747375880,
	wallet = 10747376205,
	wand = 10747376565,
	wand2 = 10747376349,
	watch = 10747376722,
	waves = 10747376931,
	webcam = 10747381992,
	wifi = 10747382504,
	wifioff = 10747382268,
	wind = 10747382750,
	wraptext = 10747383065,
	wrench = 10747383470,
	x = 10747384394,
	xcircle = 10747383819,
	xoctagon = 10747384037,
	xsquare = 10747384217,
	zoomin = 10747384552,
	zoomout = 10747384679
}

end)()

local Quests = (function()
return {
  ForgottenQuest = {
    {
      LevelReq = 1425,
      Name = "Sea Soldier",
      Task = {
        ["Sea Soldier"] = 8
      }
    },
    {
      LevelReq = 1450,
      Name = "Water Fighter",
      Task = {
        ["Water Fighter"] = 8
      }
    },
    {
      LevelReq = 1475,
      Name = "Tide Keeper",
      Task = {
        ["Tide Keeper"] = 1
      }
    }
  },
  HauntedQuest2 = {
    {
      LevelReq = 2025,
      Name = "Demonic Soul",
      Task = {
        ["Demonic Soul"] = 8
      }
    },
    {
      LevelReq = 2050,
      Name = "Posessed Mummy",
      Task = {
        ["Posessed Mummy"] = 8
      }
    }
  },
  SkyQuest = {
    {
      LevelReq = 150,
      Name = "Sky Bandit",
      Task = {
        ["Sky Bandit"] = 7
      }
    },
    {
      LevelReq = 175,
      Name = "Dark Master",
      Task = {
        ["Dark Master"] = 8
      }
    }
  },
  ImpelQuest = {
    {
      LevelReq = 220,
      Name = "Warden",
      Task = {
        Warden = 1
      }
    },
    {
      LevelReq = 230,
      Name = "Chief Warden",
      Task = {
        ["Chief Warden"] = 1
      }
    },
    {
      LevelReq = 240,
      Name = "Swan",
      Task = {
        Swan = 1
      }
    }
  },
  TikiQuest2 = {
    {
      LevelReq = 2500,
      Name = "Sun-kissed Warrior",
      Task = {
        ["Sun-kissed Warrior"] = 8
      }
    },
    {
      LevelReq = 2525,
      Name = "Isle Champion",
      Task = {
        ["Isle Champion"] = 8
      }
    }
  },
  Area1Quest = {
    {
      LevelReq = 700,
      Name = "Raider",
      Task = {
        Raider = 8
      }
    },
    {
      LevelReq = 725,
      Name = "Mercenary",
      Task = {
        Mercenary = 8
      }
    },
    {
      LevelReq = 750,
      Name = "Diamond",
      Task = {
        Diamond = 1
      }
    }
  },
  DeepForestIsland3 = {
    {
      LevelReq = 1775,
      Name = "Fishman Raider",
      Task = {
        ["Fishman Raider"] = 8
      }
    },
    {
      LevelReq = 1800,
      Name = "Fishman Captain",
      Task = {
        ["Fishman Captain"] = 8
      }
    }
  },
  CandyQuest1 = {
    {
      LevelReq = 2400,
      Name = "Candy Pirate",
      Task = {
        ["Candy Pirate"] = 8
      }
    },
    {
      LevelReq = 2425,
      Name = "Snow Demon",
      Task = {
        ["Snow Demon"] = 8
      }
    }
  },
  FireSideQuest = {
    {
      LevelReq = 1175,
      Name = "Magma Ninja",
      Task = {
        ["Magma Ninja"] = 8
      }
    },
    {
      LevelReq = 1200,
      Name = "Lava Pirate",
      Task = {
        ["Lava Pirate"] = 8
      }
    }
  },
  JungleQuest = {
    {
      LevelReq = 10,
      Name = "Monkeys",
      Task = {
        Monkey = 6
      }
    },
    {
      LevelReq = 15,
      Name = "Gorillas",
      Task = {
        Gorilla = 8
      }
    },
    {
      LevelReq = 20,
      Name = "Gorilla King",
      Task = {
        ["The Gorilla King"] = 1
      }
    }
  },
  FountainQuest = {
    {
      LevelReq = 625,
      Name = "Galley Pirate",
      Task = {
        ["Galley Pirate"] = 8
      }
    },
    {
      LevelReq = 650,
      Name = "Galley Captain",
      Task = {
        ["Galley Captain"] = 9
      }
    },
    {
      LevelReq = 675,
      Name = "Cyborg",
      Task = {
        Cyborg = 1
      }
    }
  },
  DesertQuest = {
    {
      LevelReq = 60,
      Name = "Desert Bandit",
      Task = {
        ["Desert Bandit"] = 8
      }
    },
    {
      LevelReq = 75,
      Name = "Desert Officer",
      Task = {
        ["Desert Officer"] = 6
      }
    }
  },
  SnowQuest = {
    {
      LevelReq = 90,
      Name = "Snow Bandit",
      Task = {
        ["Snow Bandit"] = 7
      }
    },
    {
      LevelReq = 100,
      Name = "Snowman",
      Task = {
        Snowman = 8
      }
    },
    {
      LevelReq = 105,
      Name = "Yeti",
      Task = {
        Yeti = 1
      }
    }
  },
  MarineTreeIsland = {
    {
      LevelReq = 1700,
      Name = "Marine Commodore",
      Task = {
        ["Marine Commodore"] = 8
      }
    },
    {
      LevelReq = 1725,
      Name = "Marine Rear Admiral",
      Task = {
        ["Marine Rear Admiral"] = 8
      }
    },
    {
      LevelReq = 1750,
      Name = "Kilo Admiral",
      Task = {
        ["Kilo Admiral"] = 1
      }
    }
  },
  HauntedQuest1 = {
    {
      LevelReq = 1975,
      Name = "Reborn Skeleton",
      Task = {
        ["Reborn Skeleton"] = 8
      }
    },
    {
      LevelReq = 2000,
      Name = "Living Zombie",
      Task = {
        ["Living Zombie"] = 8
      }
    }
  },
  DeepForestIsland = {
    {
      LevelReq = 1825,
      Name = "Forest Pirate",
      Task = {
        ["Forest Pirate"] = 8
      }
    },
    {
      LevelReq = 1850,
      Name = "Mythological Pirate",
      Task = {
        ["Mythological Pirate"] = 8
      }
    },
    {
      LevelReq = 1875,
      Name = "Captain Elephant",
      Task = {
        ["Captain Elephant"] = 1
      }
    }
  },
  BuggyQuest1 = {
    {
      LevelReq = 30,
      Name = "Pirates",
      Task = {
        Pirate = 8
      }
    },
    {
      LevelReq = 40,
      Name = "Brute",
      Task = {
        Brute = 8
      }
    },
    {
      LevelReq = 55,
      Name = "Bobby",
      Task = {
        Bobby = 1
      }
    }
  },
  Area2Quest = {
    {
      LevelReq = 775,
      Name = "Swan Pirate",
      Task = {
        ["Swan Pirate"] = 8
      }
    },
    {
      LevelReq = 800,
      Name = "Factory Staff",
      Task = {
        ["Factory Staff"] = 8
      }
    },
    {
      LevelReq = 850,
      Name = "Jeremy",
      Task = {
        Jeremy = 1
      }
    }
  },
  SkyExp1Quest = {
    {
      LevelReq = 450,
      Name = "God's Guard",
      Task = {
        ["God's Guard"] = 7
      }
    },
    {
      LevelReq = 475,
      Name = "Shanda",
      Task = {
        Shanda = 9
      }
    },
    {
      LevelReq = 500,
      Name = "Wysper",
      Task = {
        Wysper = 1
      }
    }
  },
  ZombieQuest = {
    {
      LevelReq = 950,
      Name = "Zombie",
      Task = {
        Zombie = 8
      }
    },
    {
      LevelReq = 975,
      Name = "Vampire",
      Task = {
        Vampire = 8
      }
    }
  },
  CakeQuest2 = {
    {
      LevelReq = 2250,
      Name = "Baking Staff",
      Task = {
        ["Baking Staff"] = 8
      }
    },
    {
      LevelReq = 2275,
      Name = "Head Baker",
      Task = {
        ["Head Baker"] = 8
      }
    }
  },
  SnowMountainQuest = {
    {
      LevelReq = 1000,
      Name = "Snow Trooper",
      Task = {
        ["Snow Trooper"] = 8
      }
    },
    {
      LevelReq = 1050,
      Name = "Winter Warrior",
      Task = {
        ["Winter Warrior"] = 9
      }
    }
  },
  ShipQuest1 = {
    {
      LevelReq = 1250,
      Name = "Ship Deckhand",
      Task = {
        ["Ship Deckhand"] = 8
      }
    },
    {
      LevelReq = 1275,
      Name = "Ship Engineer",
      Task = {
        ["Ship Engineer"] = 8
      }
    }
  },
  DeepForestIsland2 = {
    {
      LevelReq = 1900,
      Name = "Jungle Pirate",
      Task = {
        ["Jungle Pirate"] = 8
      }
    },
    {
      LevelReq = 1925,
      Name = "Musketeer Pirate",
      Task = {
        ["Musketeer Pirate"] = 8
      }
    },
    {
      LevelReq = 1950,
      Name = "Beautiful Pirate",
      Task = {
        ["Beautiful Pirate"] = 1
      }
    }
  },
  FrostQuest = {
    {
      LevelReq = 1350,
      Name = "Arctic Warrior",
      Task = {
        ["Arctic Warrior"] = 8
      }
    },
    {
      LevelReq = 1375,
      Name = "Snow Lurker",
      Task = {
        ["Snow Lurker"] = 8
      }
    },
    {
      LevelReq = 1400,
      Name = "Ice Admiral",
      Task = {
        ["Awakened Ice Admiral"] = 1
      }
    }
  },
  PiratePortQuest = {
    {
      LevelReq = 1500,
      Name = "Pirate Millionaire",
      Task = {
        ["Pirate Millionaire"] = 8
      }
    },
    {
      LevelReq = 1525,
      Name = "Pistol Billionaire",
      Task = {
        ["Pistol Billionaire"] = 8
      }
    },
    {
      LevelReq = 1550,
      Name = "Stone",
      Task = {
        Stone = 1
      }
    }
  },
  PrisonerQuest = {
    {
      LevelReq = 190,
      Name = "Prisoner",
      Task = {
        Prisoner = 8
      }
    },
    {
      LevelReq = 210,
      Name = "Dangerous Prisoner",
      Task = {
        ["Dangerous Prisoner"] = 8
      }
    }
  },
  MarineQuest3 = {
    {
      LevelReq = 875,
      Name = "Marine Lieutenant",
      Task = {
        ["Marine Lieutenant"] = 8
      }
    },
    {
      LevelReq = 900,
      Name = "Marine Captain",
      Task = {
        ["Marine Captain"] = 9
      }
    },
    {
      LevelReq = 925,
      Name = "Fajita",
      Task = {
        Fajita = 1
      }
    }
  },
  BanditQuest1 = {
    {
      LevelReq = 0,
      Name = "Bandits",
      Task = {
        Bandit = 5
      }
    }
  },
  DragonCrewQuest = {
    {
      LevelReq = 1575,
      Name = "Dragon Crew Warrior",
      Task = {
        ["Dragon Crew Warrior"] = 8
      }
    },
    {
      LevelReq = 1600,
      Name = "Dragon Crew Archer",
      Task = {
        ["Dragon Crew Archer"] = 8
      }
    }
  },
  MagmaQuest = {
    {
      LevelReq = 300,
      Name = "Mil. Soldier",
      Task = {
        ["Military Soldier"] = 7
      }
    },
    {
      LevelReq = 325,
      Name = "Mil. Spy",
      Task = {
        ["Military Spy"] = 8
      }
    },
    {
      LevelReq = 350,
      Name = "Magma Admiral",
      Task = {
        ["Magma Admiral"] = 1
      }
    }
  },
  VenomCrewQuest = {
    {
      LevelReq = 1625,
      Name = "Hydra Enforcer",
      Task = {
        ["Hydra Enforcer"] = 8
      }
    },
    {
      LevelReq = 1650,
      Name = "Venomous Assailant",
      Task = {
        ["Venomous Assailant"] = 8
      }
    },
    {
      LevelReq = 1675,
      Name = "Hydra Leader",
      Task = {
        ["Hydra Leader"] = 1
      }
    }
  },
  CakeQuest1 = {
    {
      LevelReq = 2200,
      Name = "Cookie Crafter",
      Task = {
        ["Cookie Crafter"] = 8
      }
    },
    {
      LevelReq = 2225,
      Name = "Cake Guard",
      Task = {
        ["Cake Guard"] = 8
      }
    }
  },
  TikiQuest3 = {
    {
      LevelReq = 2550,
      Name = "Serpent Hunter",
      Task = {
        ["Serpent Hunter"] = 8
      }
    },
    {
      LevelReq = 2575,
      Name = "Skull Slayer",
      Task = {
        ["Skull Slayer"] = 8
      }
    }
  },
  TikiQuest1 = {
    {
      LevelReq = 2450,
      Name = "Isle Outlaw",
      Task = {
        ["Isle Outlaw"] = 8
      }
    },
    {
      LevelReq = 2475,
      Name = "Island Boy",
      Task = {
        ["Island Boy"] = 8
      }
    }
  },
  SkyExp2Quest = {
    {
      LevelReq = 525,
      Name = "Royal Squad",
      Task = {
        ["Royal Squad"] = 8
      }
    },
    {
      LevelReq = 550,
      Name = "Royal Soldier",
      Task = {
        ["Royal Soldier"] = 8
      }
    },
    {
      LevelReq = 575,
      Name = "Thunder God",
      Task = {
        ["Thunder God"] = 1
      }
    }
  },
  MarineQuest2 = {
    {
      LevelReq = 120,
      Name = "Chief Petty Officer",
      Task = {
        ["Chief Petty Officer"] = 8
      }
    },
    {
      LevelReq = 130,
      Name = "Vice Admiral",
      Task = {
        ["Vice Admiral"] = 1
      }
    }
  },
  IceSideQuest = {
    {
      LevelReq = 1100,
      Name = "Lab Subordinate",
      Task = {
        ["Lab Subordinate"] = 8
      }
    },
    {
      LevelReq = 1125,
      Name = "Horned Warrior",
      Task = {
        ["Horned Warrior"] = 9
      }
    },
    {
      LevelReq = 1150,
      Name = "Smoke Admiral",
      Task = {
        ["Smoke Admiral"] = 1
      }
    }
  },
  ColosseumQuest = {
    {
      LevelReq = 250,
      Name = "Toga Warrior",
      Task = {
        ["Toga Warrior"] = 7
      }
    },
    {
      LevelReq = 275,
      Name = "Gladiator",
      Task = {
        Gladiator = 8
      }
    }
  },
  ShipQuest2 = {
    {
      LevelReq = 1300,
      Name = "Ship Steward",
      Task = {
        ["Ship Steward"] = 8
      }
    },
    {
      LevelReq = 1325,
      Name = "Ship Officer",
      Task = {
        ["Ship Officer"] = 8
      }
    }
  },
  NutsIslandQuest = {
    {
      LevelReq = 2075,
      Name = "Peanut Scout",
      Task = {
        ["Peanut Scout"] = 8
      }
    },
    {
      LevelReq = 2100,
      Name = "Peanut President",
      Task = {
        ["Peanut President"] = 8
      }
    }
  },
  IceCreamIslandQuest = {
    {
      LevelReq = 2125,
      Name = "Ice Cream Chef",
      Task = {
        ["Ice Cream Chef"] = 8
      }
    },
    {
      LevelReq = 2150,
      Name = "Ice Cream Commander",
      Task = {
        ["Ice Cream Commander"] = 8
      }
    },
    {
      LevelReq = 2175,
      Name = "Cake Queen",
      Task = {
        ["Cake Queen"] = 1
      }
    }
  },
  FishmanQuest = {
    {
      LevelReq = 375,
      Name = "Fishman Warrior",
      Task = {
        ["Fishman Warrior"] = 8
      }
    },
    {
      LevelReq = 400,
      Name = "Fishman Commando",
      Task = {
        ["Fishman Commando"] = 7
      }
    },
    {
      LevelReq = 425,
      Name = "Fishman Lord",
      Task = {
        ["Fishman Lord"] = 1
      }
    }
  },
  ChocQuest1 = {
    {
      LevelReq = 2300,
      Name = "Cocoa Warrior",
      Task = {
        ["Cocoa Warrior"] = 8
      }
    },
    {
      LevelReq = 2325,
      Name = "Chocolate Bar Battler",
      Task = {
        ["Chocolate Bar Battler"] = 8
      }
    }
  },
  ChocQuest2 = {
    {
      LevelReq = 2350,
      Name = "Sweet Thief",
      Task = {
        ["Sweet Thief"] = 8
      }
    },
    {
      LevelReq = 2375,
      Name = "Candy Rebel",
      Task = {
        ["Candy Rebel"] = 8
      }
    }
  }
}

end)()

local GuideModule = (function()
return {
  Data = {
    LastClosestNPC = "",
    IsFakeData = true,
    NPCs = {
      ["BuggyQuest1"] = "Pirate Adventurer",
      ["FountainQuest"] = "Freezeburg Quest Giver",
      ["ColosseumQuest"] = "Colosseum Quest Giver",
      ["SkyQuest"] = "Sky Adventurer",
      ["JungleQuest"] = "Adventurer",
      ["MagmaQuest"] = "The Mayor",
      ["PrisonerQuest"] = "Jail Keeper",
      ["SkyExp2Quest"] = "Sky Quest Giver 2",
      ["MarineQuest2"] = "Marine",
      ["BanditQuest1"] = "Bandit Quest Giver",
      ["FishmanQuest"] = "King Neptune",
      ["MarineQuest"] = "Marine Leader",
      ["SkyExp1Quest"] = "Mole",
      ["DesertQuest"] = "Desert Adventurer",
      ["ImpelQuest"] = "Head Jailer",
      ["SnowQuest"] = "Villager",
      ["IceSideQuest"] = "Ice Quest Giver",
      ["ZombieQuest"] = "Graveyard Quest Giver",
      ["Area2Quest"] = "Area 2 Quest Giver",
      ["Area1Quest"] = "Area 1 Quest Giver",
      ["MarineQuest3"] = "Marine Quest Giver",
      ["SnowMountainQuest"] = "Snow Quest Giver",
      ["ShipQuest1"] = "Rear Crew Quest Giver",
      ["FireSideQuest"] = "Fire Quest Giver",
      ["ShipQuest2"] = "Front Crew Quest Giver",
      ["ForgottenQuest"] = "Forgotten Quest Giver",
      ["FrostQuest"] = "Frost Quest Giver",
      ["IceCreamIslandQuest"] = "Ice Cream Quest Giver",
      ["VenomCrewQuest"] = "Hydra Town Quest Giver",
      ["ChocQuest1"] = "Chocolate Quest Giver 1",
      ["DeepForestIsland"] = "Deep Forest Quest Giver",
      ["DragonCrewQuest"] = "Dragon Crew Quest Giver",
      ["DeepForestIsland2"] = "Deep Forest Area 2 Quest Giver",
      ["NutsIslandQuest"] = "Peanut Quest Giver",
      ["HornedMan"] = "Horned Man",
      ["PiratePortQuest"] = "Pirate Port Quest Giver",
      ["CandyQuest1"] = "Candy Cane Quest Giver",
      ["MarineTreeIsland"] = "Marine Tree Quest Giver",
      ["HauntedQuest2"] = "Haunted Castle Quest Giver 2",
      ["TikiQuest2"] = "Tiki Quest Giver 2",
      ["TikiQuest1"] = "Tiki Quest Giver 1",
      ["DeepForestIsland3"] = "Turtle Adventure Quest Giver",
      ["CakeQuest2"] = "Cake Quest Giver 2",
      ["ArenaTrainer"] = "Arena Trainer",
      ["TikiQuest3"] = "Tiki Quest Giver 3",
      ["CakeQuest1"] = "Cake Quest Giver 1",
      ["ChocQuest2"] = "Chocolate Quest Giver 2",
      ["HauntedQuest1"] = "Haunted Castle Quest Giver 1"
    }
  }
}

end)()

local Codes = game:GetService("HttpService"):JSONDecode([==[["LIGHTNINGABUSE","1LOSTADMIN ","ADMINFIGHT","NOMOREHACK","BANEXPLOIT","krazydares","TRIPLEABUSE","24NOADMIN","REWARDFUN","Chandler","NEWTROLL","KITT_RESET","Sub2CaptainMaui","kittgaming","Sub2Fer999","Enyu_is_Pro","Magicbus","JCWK","Starcodeheo","Bluxxy","fudd10_v2","SUB2GAMERROBOT_EXP1","Sub2NoobMaster123","Sub2UncleKizaru","Sub2Daigrock","Axiore","TantaiGaming","StrawHatMaine","Sub2OfficialNoobie","Fudd10","Bignews","TheGreatAce","SECRET_ADMIN","SUB2GAMERROBOT_RESET1","SUB2OFFICIALNOOBIE","AXIORE","BIGNEWS","BLUXXY","CHANDLER","ENYU_IS_PRO","FUDD10","FUDD10_V2","KITTGAMING","MAGICBUS","STARCODEHEO","STRAWHATMAINE","SUB2CAPTAINMAUI","SUB2DAIGROCK","SUB2FER999","SUB2NOOBMASTER123","SUB2UNCLEKIZARU","TANTAIGAMING","THEGREATACE"]]==])

-- ================= FITUR (wiring ditulis ulang) =================
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local TeleportService = game:GetService("TeleportService")
local HttpService = game:GetService("HttpService")
local VirtualUser = game:GetService("VirtualUser")
local LocalPlayer = Players.LocalPlayer

local Flags = {
    AutoFarm = false, KillAura = true, FarmDistance = 8, WalkSpeed = 16, JumpPower = 50,
    NoClip = false, Fly = false, FlySpeed = 60, AntiAFK = false,
}

local function Character() return LocalPlayer.Character end
local function Root()
    local c = Character()
    return c and c:FindFirstChild("HumanoidRootPart")
end
local function Humanoid()
    local c = Character()
    return c and c:FindFirstChildOfClass("Humanoid")
end
local function CommF()
    local remotes = ReplicatedStorage:FindFirstChild("Remotes")
    return remotes and remotes:FindFirstChild("CommF_")
end

-- Join team
task.spawn(function()
    local remote = CommF()
    if remote then
        pcall(function() remote:InvokeServer("SetTeam", Settings.JoinTeam) end)
    end
end)

-- Equip tool pertama di backpack
local function EquipTool()
    local c, hum = Character(), Humanoid()
    if not c or not hum then return end
    if c:FindFirstChildOfClass("Tool") then return end
    local tool = LocalPlayer.Backpack:FindFirstChildOfClass("Tool")
    if tool then hum:EquipTool(tool) end
end

_G.LzyQuestStatus = "Quest: -"
local function PlayerLevel()
    local data = LocalPlayer:FindFirstChild("Data")
    local level = data and data:FindFirstChild("Level")
    return level and level.Value or 1
end
local function CurrentQuest()
    local level = PlayerLevel()
    local bestName, bestIndex, bestEntry = nil, nil, nil
    for questName, entries in pairs(Quests) do
        for index, entry in ipairs(entries) do
            if entry.LevelReq and entry.LevelReq <= level then
                if not bestEntry or entry.LevelReq > bestEntry.LevelReq then
                    bestName, bestIndex, bestEntry = questName, index, entry
                end
            end
        end
    end
    return bestName, bestIndex, bestEntry
end
local function QuestMobName(entry)
    if entry and entry.Task then
        for mobName in pairs(entry.Task) do return mobName end
    end
    return entry and entry.Name
end
local lastQuestTake = 0
local function HasActiveQuest()
    local gui = LocalPlayer:FindFirstChild("PlayerGui")
    if not gui then return false end
    for _, obj in ipairs(gui:GetDescendants()) do
        if obj:IsA("GuiObject") and obj.Visible and (obj.Name == "Quest" or obj.Name == "QuestFrame") then
            return true
        end
        if obj:IsA("TextLabel") and obj.Visible and obj.Text and obj.Text:find("%(%d+/%d+%)") then
            return true
        end
    end
    return false
end
local function TakeQuest()
    local questName, questIndex, entry = CurrentQuest()
    if not questName then return false end
    _G.LzyQuestStatus = "Quest: " .. tostring(QuestMobName(entry) or questName)
    local root = Root()
    local npcName = GuideModule.Data.NPCs[questName]
    local npcs = workspace:FindFirstChild("NPCs")
    local npc = npcs and npcName and npcs:FindFirstChild(npcName)
    local npcRoot = npc and (npc:FindFirstChild("HumanoidRootPart") or npc:FindFirstChildWhichIsA("BasePart", true))
    if root and npcRoot then
        root.CFrame = npcRoot.CFrame * CFrame.new(0, 3, 3)
        task.wait(0.35)
    end
    local remote = CommF()
    if remote then
        pcall(function() remote:InvokeServer("StartQuest", questName, questIndex) end)
    end
    lastQuestTake = tick()
    task.wait(0.35)
    return true
end
local function NearestQuestEnemy()
    local _, _, entry = CurrentQuest()
    local mobName = QuestMobName(entry)
    _G.LzyQuestStatus = "Quest: " .. tostring(mobName or "-") .. " (Lv " .. PlayerLevel() .. ")"
    local root = Root()
    local enemies = workspace:FindFirstChild("Enemies")
    if not root or not enemies then return nil end
    local best, bestDist = nil, math.huge
    local candidates = enemies:GetChildren()
    if mobName then
        for _, obj in ipairs(workspace:GetDescendants()) do
            if obj:IsA("Model") and obj.Name:find(mobName, 1, true) then
                table.insert(candidates, obj)
            end
        end
    end
    for _, mob in ipairs(candidates) do
        local humCheck = mob:FindFirstChildOfClass("Humanoid")
        if mobName == nil or mob.Name:find(mobName, 1, true) or (humCheck and humCheck.DisplayName and humCheck.DisplayName:find(mobName, 1, true)) then
            local hrp = mob:FindFirstChild("HumanoidRootPart")
            local hum = mob:FindFirstChildOfClass("Humanoid")
            if hrp and hum and hum.Health > 0 then
                local dist = (hrp.Position - root.Position).Magnitude
                if dist < bestDist then best, bestDist = mob, dist end
            end
        end
    end
    return best
end
local function KillAura(target)
    if not Flags.KillAura then return end
    local root = Root()
    local enemies = workspace:FindFirstChild("Enemies")
    if not root or not enemies then return end
    pcall(function()
        if sethiddenproperty then
            sethiddenproperty(LocalPlayer, "SimulationRadius", math.huge)
        end
    end)
    for _, mob in ipairs(enemies:GetChildren()) do
        local hrp = mob:FindFirstChild("HumanoidRootPart")
        local hum = mob:FindFirstChildOfClass("Humanoid")
        if hrp and hum and hum.Health > 0 and (hrp.Position - root.Position).Magnitude <= 60 then
            pcall(function()
                hrp.CanCollide = false
                hrp.CFrame = root.CFrame * CFrame.new(0, -Flags.FarmDistance, -3)
                hrp.AssemblyLinearVelocity = Vector3.zero
            end)
        end
    end
    EquipTool()
    local tool = Character() and Character():FindFirstChildOfClass("Tool")
    if tool then pcall(function() tool:Activate() end) end
    pcall(function()
        VirtualUser:CaptureController()
        VirtualUser:ClickButton1(Vector2.new(0, 0))
    end)
end

-- Auto farm mengikuti quest: ambil quest -> farm mob quest -> selesai ambil lagi
task.spawn(function()
    while true do
        task.wait(0.12)
        if Flags.AutoFarm then
            if not HasActiveQuest() and tick() - lastQuestTake > 6 then
                TakeQuest()
            end
            local root, mob = Root(), NearestQuestEnemy()
            if root and mob then
                local hrp = mob:FindFirstChild("HumanoidRootPart")
                if hrp then
                    EquipTool()
                    root.CFrame = hrp.CFrame * CFrame.new(0, Flags.FarmDistance, 0)
                        * CFrame.Angles(math.rad(-90), 0, 0)
                    root.AssemblyLinearVelocity = Vector3.zero
                    KillAura(mob)
                end
            elseif root then
                -- Mob quest belum ke-load: keliling area NPC biar musuh spawn/ke-load
                local questName = CurrentQuest()
                local npcName = GuideModule.Data.NPCs[questName]
                local npcs = workspace:FindFirstChild("NPCs")
                local npc = npcs and npcName and npcs:FindFirstChild(npcName)
                local npcRoot = npc and (npc:FindFirstChild("HumanoidRootPart") or npc:FindFirstChildWhichIsA("BasePart", true))
                if npcRoot then
                    local step = math.floor(tick() / 2) % 8
                    local offsets = {{120,0},{-120,0},{0,120},{0,-120},{180,180},{-180,180},{180,-180},{-180,-180}}
                    local off = offsets[step + 1]
                    root.CFrame = npcRoot.CFrame * CFrame.new(off[1], 35, off[2])
                    root.AssemblyLinearVelocity = Vector3.zero
                end
                if not HasActiveQuest() and tick() - lastQuestTake > 6 then
                    TakeQuest()
                end
            end
        end
    end
end)

-- WalkSpeed / JumpPower / NoClip / Fly
RunService.Stepped:Connect(function()
    local hum, root, c = Humanoid(), Root(), Character()
    if hum then
        hum.WalkSpeed = Flags.WalkSpeed
        hum.JumpPower = Flags.JumpPower
    end
    if Flags.NoClip and c then
        for _, part in ipairs(c:GetDescendants()) do
            if part:IsA("BasePart") then part.CanCollide = false end
        end
    end
    if Flags.Fly and root and hum then
        local dir = hum.MoveDirection
        root.AssemblyLinearVelocity = dir * Flags.FlySpeed
    end
end)

-- Anti AFK
LocalPlayer.Idled:Connect(function()
    if Flags.AntiAFK then
        VirtualUser:CaptureController()
        VirtualUser:ClickButton2(Vector2.new(0, 0))
    end
end)

-- ================= UI Lzy hub (gaya script Chop Tree) =================
local UserInputService = game:GetService("UserInputService")
local TweenService = game:GetService("TweenService")
local CoreGui = game:GetService("CoreGui")

local guiParent = (gethui and gethui()) or CoreGui
local oldGui = guiParent:FindFirstChild("LzyHubBloxFruits")
if oldGui then oldGui:Destroy() end

local Gui = Instance.new("ScreenGui")
Gui.Name = "LzyHubBloxFruits"
Gui.ResetOnSpawn = false
Gui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
Gui.Parent = guiParent

local function corner(parent, radius)
    local c = Instance.new("UICorner")
    c.CornerRadius = UDim.new(0, radius or 8)
    c.Parent = parent
    return c
end
local function stroke(parent, color)
    local st = Instance.new("UIStroke")
    st.Color = color or Color3.fromRGB(45, 45, 55)
    st.Thickness = 1
    st.Parent = parent
    return st
end
local function label(parent, text, size, pos, textSize, bold, color)
    local l = Instance.new("TextLabel")
    l.BackgroundTransparency = 1
    l.Size = size
    l.Position = pos
    l.Text = text
    l.TextSize = textSize or 14
    l.Font = bold and Enum.Font.GothamBold or Enum.Font.Gotham
    l.TextColor3 = color or Color3.fromRGB(235, 235, 240)
    l.TextXAlignment = Enum.TextXAlignment.Left
    l.Parent = parent
    return l
end

local Main = Instance.new("Frame")
Main.Name = "Main"
Main.Size = UDim2.new(0, 620, 0, 420)
Main.Position = UDim2.new(0.5, -310, 0.5, -210)
Main.BackgroundColor3 = Color3.fromRGB(5, 5, 8)
Main.BorderSizePixel = 0
Main.Active = true
Main.Parent = Gui
corner(Main, 12)
stroke(Main)

-- Top bar
local Top = Instance.new("Frame")
Top.Size = UDim2.new(1, 0, 0, 52)
Top.BackgroundColor3 = Color3.fromRGB(5, 5, 8)
Top.BorderSizePixel = 0
Top.Parent = Main
corner(Top, 12)
label(Top, "Lzy hub - Blox Fruits", UDim2.new(0, 260, 0, 24), UDim2.new(0, 16, 0, 6), 18, true)
label(Top, "Blox Fruits", UDim2.new(0, 160, 0, 18), UDim2.new(0, 16, 0, 29), 12, false, Color3.fromRGB(150, 150, 165))
local StatusPill = Instance.new("Frame")
StatusPill.Size = UDim2.new(0, 190, 0, 26)
StatusPill.Position = UDim2.new(1, -292, 0, 13)
StatusPill.BackgroundColor3 = Color3.fromRGB(12, 12, 16)
StatusPill.BorderSizePixel = 0
StatusPill.Parent = Top
corner(StatusPill, 8)
stroke(StatusPill)
local StatusLabel = label(StatusPill, "● Quest: -", UDim2.new(1, -12, 1, 0), UDim2.new(0, 8, 0, 0), 11, false, Color3.fromRGB(190, 255, 190))
task.spawn(function()
    while Gui.Parent do
        StatusLabel.Text = "● " .. tostring(_G.LzyQuestStatus or "Quest: -")
        task.wait(0.5)
    end
end)
local Footer = label(Main, "Lzy hub — Blox Fruits", UDim2.new(0, 300, 0, 16), UDim2.new(1, -316, 1, -20), 10, false, Color3.fromRGB(130, 130, 140))
Footer.TextXAlignment = Enum.TextXAlignment.Right
local Profile = Instance.new("Frame")
Profile.Size = UDim2.new(0, 150, 0, 38)
Profile.Position = UDim2.new(0, 10, 1, -48)
Profile.BackgroundColor3 = Color3.fromRGB(12, 12, 16)
Profile.BorderSizePixel = 0
Profile.Parent = Main
corner(Profile, 8)
stroke(Profile)
label(Profile, "Lifetime", UDim2.new(1, -16, 1, 0), UDim2.new(0, 14, 0, 0), 13, true, Color3.fromRGB(120, 170, 255))

local function topButton(text, x)
    local b = Instance.new("TextButton")
    b.Size = UDim2.new(0, 34, 0, 34)
    b.Position = UDim2.new(1, x, 0, 9)
    b.BackgroundColor3 = Color3.fromRGB(35, 35, 45)
    b.Text = text
    b.TextColor3 = Color3.fromRGB(235, 235, 240)
    b.Font = Enum.Font.GothamBold
    b.TextSize = 16
    b.Parent = Top
    corner(b, 8)
    return b
end
local MinBtn = topButton("-", -82)
local CloseBtn = topButton("X", -42)

local OpenBtn = Instance.new("TextButton")
OpenBtn.Size = UDim2.new(0, 52, 0, 52)
OpenBtn.Position = UDim2.new(0, 16, 0.5, -26)
OpenBtn.BackgroundColor3 = Color3.fromRGB(88, 101, 242)
OpenBtn.Text = "Lzy"
OpenBtn.TextColor3 = Color3.new(1, 1, 1)
OpenBtn.Font = Enum.Font.GothamBold
OpenBtn.TextSize = 15
OpenBtn.Visible = false
OpenBtn.Parent = Gui
corner(OpenBtn, 26)

MinBtn.MouseButton1Click:Connect(function()
    Main.Visible = false
    OpenBtn.Visible = true
end)
OpenBtn.MouseButton1Click:Connect(function()
    Main.Visible = true
    OpenBtn.Visible = false
end)
CloseBtn.MouseButton1Click:Connect(function()
    Gui:Destroy()
end)

-- Drag window
do
    local dragging, dragStart, startPos = false, nil, nil
    Top.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            dragging = true
            dragStart = input.Position
            startPos = Main.Position
        end
    end)
    UserInputService.InputChanged:Connect(function(input)
        if dragging and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
            local delta = input.Position - dragStart
            Main.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X, startPos.Y.Scale, startPos.Y.Offset + delta.Y)
        end
    end)
    UserInputService.InputEnded:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            dragging = false
        end
    end)
end

-- Tab list kiri, isi kanan (kayak UI Chop Tree)
local TabList = Instance.new("Frame")
TabList.Size = UDim2.new(0, 150, 1, -116)
TabList.Position = UDim2.new(0, 10, 0, 60)
TabList.BackgroundTransparency = 1
TabList.Parent = Main
local tabLayout = Instance.new("UIListLayout")
tabLayout.Padding = UDim.new(0, 6)
tabLayout.Parent = TabList

local Pages = {}
local TabButtons = {}
local function makePage(name)
    local page = Instance.new("ScrollingFrame")
    page.Name = name
    page.Size = UDim2.new(1, -180, 1, -88)
    page.Position = UDim2.new(0, 170, 0, 60)
    page.BackgroundTransparency = 1
    page.BorderSizePixel = 0
    page.ScrollBarThickness = 4
    page.CanvasSize = UDim2.new(0, 0, 0, 0)
    page.AutomaticCanvasSize = Enum.AutomaticSize.Y
    page.Visible = false
    page.Parent = Main
    local layout = Instance.new("UIListLayout")
    layout.Padding = UDim.new(0, 8)
    layout.Parent = page

    local btn = Instance.new("TextButton")
    btn.Size = UDim2.new(1, 0, 0, 38)
    btn.BackgroundColor3 = Color3.fromRGB(5, 5, 8)
    btn.Text = "  " .. name
    btn.TextColor3 = Color3.fromRGB(200, 200, 210)
    btn.Font = Enum.Font.GothamBold
    btn.TextSize = 14
    btn.TextXAlignment = Enum.TextXAlignment.Left
    btn.Parent = TabList
    corner(btn, 8)
    Pages[name] = page
    TabButtons[name] = btn
    btn.MouseButton1Click:Connect(function()
        for pageName, p in pairs(Pages) do
            p.Visible = pageName == name
            TabButtons[pageName].BackgroundColor3 = pageName == name and Color3.fromRGB(22, 22, 28) or Color3.fromRGB(5, 5, 8)
            TabButtons[pageName].TextColor3 = pageName == name and Color3.new(1, 1, 1) or Color3.fromRGB(200, 200, 210)
        end
    end)
    return page
end

local function row(page)
    local f = Instance.new("Frame")
    f.Size = UDim2.new(1, -8, 0, 44)
    f.BackgroundColor3 = Color3.fromRGB(12, 12, 16)
    f.BorderSizePixel = 0
    f.Parent = page
    corner(f, 8)
    return f
end

local function addSection(page, text)
    local l = label(page, text, UDim2.new(1, -8, 0, 24), UDim2.new(0, 2, 0, 0), 15, true, Color3.fromRGB(160, 170, 255))
    return l
end

local function addToggle(page, name, flag)
    local f = row(page)
    label(f, name, UDim2.new(1, -80, 1, 0), UDim2.new(0, 12, 0, 0), 14, false)
    local btn = Instance.new("TextButton")
    btn.Size = UDim2.new(0, 52, 0, 26)
    btn.Position = UDim2.new(1, -64, 0.5, -13)
    btn.Text = Flags[flag] and "●" or "○"
    btn.Font = Enum.Font.GothamBold
    btn.TextSize = 12
    btn.TextColor3 = Color3.fromRGB(10, 10, 10)
    btn.BackgroundColor3 = Flags[flag] and Color3.fromRGB(245, 245, 245) or Color3.fromRGB(55, 55, 65)
    btn.Parent = f
    corner(btn, 13)
    btn.MouseButton1Click:Connect(function()
        Flags[flag] = not Flags[flag]
        btn.Text = Flags[flag] and "●" or "○"
        btn.BackgroundColor3 = Flags[flag] and Color3.fromRGB(245, 245, 245) or Color3.fromRGB(55, 55, 65)
    end)
end

local function addSlider(page, name, flag, min, max, step)
    local f = row(page)
    local valueLabel = label(f, name .. ": " .. tostring(Flags[flag]), UDim2.new(1, -120, 1, 0), UDim2.new(0, 12, 0, 0), 14, false)
    local function smallButton(text, x, delta)
        local b = Instance.new("TextButton")
        b.Size = UDim2.new(0, 34, 0, 30)
        b.Position = UDim2.new(1, x, 0.5, -15)
        b.BackgroundColor3 = Color3.fromRGB(45, 45, 60)
        b.Text = text
        b.TextColor3 = Color3.new(1, 1, 1)
        b.Font = Enum.Font.GothamBold
        b.TextSize = 16
        b.Parent = f
        corner(b, 8)
        b.MouseButton1Click:Connect(function()
            Flags[flag] = math.clamp(Flags[flag] + delta, min, max)
            valueLabel.Text = name .. ": " .. tostring(Flags[flag])
        end)
    end
    smallButton("-", -84, -step)
    smallButton("+", -44, step)
end

local function addButton(page, name, callback)
    local f = row(page)
    local btn = Instance.new("TextButton")
    btn.Size = UDim2.new(1, 0, 1, 0)
    btn.BackgroundTransparency = 1
    btn.Text = name
    btn.TextColor3 = Color3.fromRGB(235, 235, 240)
    btn.Font = Enum.Font.GothamBold
    btn.TextSize = 14
    btn.Parent = f
    btn.MouseButton1Click:Connect(function()
        task.spawn(callback)
    end)
end

local MainPage = makePage("Main")
addSection(MainPage, "Auto Farm Quest")
addToggle(MainPage, "Auto Farm (ikut quest, selesai ambil lagi)", "AutoFarm")
addToggle(MainPage, "Kill Aura", "KillAura")
addSlider(MainPage, "Jarak Farm", "FarmDistance", 3, 20, 1)
addSection(MainPage, "Codes")
addButton(MainPage, "Redeem Semua Codes", function()
    local remote = CommF()
    if not remote then return end
    for _, code in ipairs(Codes) do
        pcall(function() remote:InvokeServer("RedeemCode", code) end)
        task.wait(0.2)
    end
end)

local PlayerPage = makePage("Player")
addSection(PlayerPage, "Movement")
addSlider(PlayerPage, "WalkSpeed", "WalkSpeed", 16, 300, 4)
addSlider(PlayerPage, "JumpPower", "JumpPower", 50, 300, 5)
addToggle(PlayerPage, "NoClip", "NoClip")
addToggle(PlayerPage, "Fly (ikut arah jalan)", "Fly")
addSlider(PlayerPage, "Fly Speed", "FlySpeed", 20, 300, 5)

local MiscPage = makePage("Misc")
addSection(MiscPage, "Misc")
addToggle(MiscPage, "Anti AFK", "AntiAFK")
addButton(MiscPage, "Rejoin Server", function()
    TeleportService:TeleportToPlaceInstance(game.PlaceId, game.JobId, LocalPlayer)
end)
addButton(MiscPage, "Server Hop", function()
    TeleportService:Teleport(game.PlaceId, LocalPlayer)
end)

local SettingsPage = makePage("Settings")
addSection(SettingsPage, "Settings")
addButton(SettingsPage, "Sembunyikan UI", function()
    Main.Visible = false
    OpenBtn.Visible = true
end)
addButton(SettingsPage, "Tutup Script", function()
    Gui:Destroy()
end)

Pages.Main.Visible = true
TabButtons.Main.BackgroundColor3 = Color3.fromRGB(22, 22, 28)
TabButtons.Main.TextColor3 = Color3.new(1, 1, 1)
