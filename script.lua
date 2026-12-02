local P,R,U,TS=game:GetService("Players"),game:GetService("RunService"),game:GetService("UserInputService"),game:GetService("TweenService")
local L=game:GetService("Lighting")
local pl,pg=P.LocalPlayer,P.LocalPlayer:WaitForChild("PlayerGui")
local cam=workspace.CurrentCamera
local function I(c,p,par)local i=Instance.new(c)for k,v in pairs(p)do i[k]=v end i.Parent=par return i end
local function DG(f,h)local d,ds,sp
h.InputBegan:Connect(function(i)if i.UserInputType.Name:find("MouseButton1")or i.UserInputType.Name:find("Touch")then d=true;ds=i.Position;sp=f.Position end end)
U.InputChanged:Connect(function(i)if d and(i.UserInputType.Name:find("MouseMovement")or i.UserInputType.Name:find("Touch"))then local v=i.Position-ds;f.Position=UDim2.new(sp.X.Scale,sp.X.Offset+v.X,sp.Y.Scale,sp.Y.Offset+v.Y)end end)
U.InputEnded:Connect(function(i)if i.UserInputType.Name:find("MouseButton1")or i.UserInputType.Name:find("Touch")then d=false end end)end
for _,g in ipairs(pg:GetChildren())do if g.Name=="ESP_PvP"then g:Destroy()end end
for _,f in ipairs(workspace:GetChildren())do if f.Name=="ESP_PvPFolder"then f:Destroy()end end
for _,b in ipairs(L:GetChildren())do if b:IsA("BlurEffect")and b.Name=="ESPBlur"then b:Destroy()end end
local sg=I("ScreenGui",{Name="ESP_PvP",ResetOnSpawn=false,IgnoreGuiInset=false,DisplayOrder=999,ZIndexBehavior=Enum.ZIndexBehavior.Sibling},pg)
local fd=I("Folder",{Name="ESP_PvPFolder"},workspace)
local HR,LR,OFF=1000,1000,30
local H1,H2,H3=Color3.fromRGB(80,230,120),Color3.fromRGB(250,200,70),Color3.fromRGB(240,70,70)
local SK,CP,CM=Color3.fromRGB(0,0,0),Color3.fromRGB(255,40,40),Color3.fromRGB(40,120,255)
local ON,HL,CH,BX,TP,SKEL,RAINBOW=true,true,true,true,true,false,true
local D,CC={},{}
local SKEL_BONES={
{"Head","UpperTorso"},
{"UpperTorso","LowerTorso"},
{"UpperTorso","LeftUpperArm"},
{"LeftUpperArm","LeftLowerArm"},
{"LeftLowerArm","LeftHand"},
{"UpperTorso","RightUpperArm"},
{"RightUpperArm","RightLowerArm"},
{"RightLowerArm","RightHand"},
{"LowerTorso","LeftUpperLeg"},
{"LeftUpperLeg","LeftLowerLeg"},
{"LeftLowerLeg","LeftFoot"},
{"LowerTorso","RightUpperLeg"},
{"RightUpperLeg","RightLowerLeg"},
{"RightLowerLeg","RightFoot"},
}
local SKEL_BONES_R6={
{"Head","Torso"},
{"Torso","Left Arm"},
{"Torso","Right Arm"},
{"Torso","Left Leg"},
{"Torso","Right Leg"},
}
local function PN(v)if type(v)=="number"then return v end if type(v)=="string"then return tonumber(v:gsub(",",""))or 0 end return 0 end
local function GL(p)local ls=p:FindFirstChild("leaderstats")
if ls then for _,n in ipairs({"Level","Lvl","Lv","level"})do local v=ls:FindFirstChild(n)if v then return PN(v.Value)end end end
for _,fn in ipairs({"Data","Stats","BloxFruits"})do local f=p:FindFirstChild(fn)if f then for _,n in ipairs({"Level","Lvl","Lv"})do local v=f:FindFirstChild(n)if v then return PN(v.Value)end end end end
return 0 end
local function GT(p)
local d=p:FindFirstChild("Data")
if d then
for _,key in ipairs({"Team","team","Faction","faction","Side","side"})do
local t=d:FindFirstChild(key)
if t and type(t.Value)=="string"then
local v=t.Value:lower()
if v:find("pirate")then return "pirate" end
if v:find("marine")then return "marine" end
end
end
end
local pt=p.Team
if pt then
local n=pt.Name:lower()
if n:find("pirate")then return "pirate" end
if n:find("marine")then return "marine" end
end
for _,key in ipairs({"Team","team","Faction"})do
local a=p:GetAttribute(key)
if type(a)=="string"then
local v=a:lower()
if v:find("pirate")then return "pirate" end
if v:find("marine")then return "marine" end
end
end
return "unknown"
end
local function GC(id)if CC[id]then return CC[id]end local c=Color3.fromHSV((id*0.618033988749895)%1,.75,1)CC[id]=c return c end
local function AC2(h,c)h.FillColor=c h.OutlineColor=Color3.fromRGB(255,255,255)h.FillTransparency=CH and .1 or .45 h.OutlineTransparency=0 end
local function CE(p)if p==pl or D[p]then return end
local col=GC(p.UserId)
local h=I("Highlight",{FillColor=col,OutlineColor=Color3.fromRGB(255,255,255),FillTransparency=CH and .1 or .45,OutlineTransparency=0,DepthMode=Enum.HighlightDepthMode.AlwaysOnTop,Enabled=false},fd)
local ln=I("Frame",{BackgroundColor3=col,BackgroundTransparency=0,BorderSizePixel=0,AnchorPoint=Vector2.new(.5,.5),Visible=false,ZIndex=5},sg)
I("UICorner",{CornerRadius=UDim.new(1,0)},ln)
local bx=I("Frame",{BackgroundTransparency=1,BorderSizePixel=0,Visible=false,ZIndex=6},sg)
local bst=I("UIStroke",{Color=col,Thickness=1.5,Transparency=0},bx)
local ct=I("Frame",{Size=UDim2.new(0,140,0,44),AnchorPoint=Vector2.new(.5,1),BackgroundTransparency=1,BorderSizePixel=0,Visible=false,ZIndex=10},sg)
I("TextLabel",{Size=UDim2.new(1,0,0,11),BackgroundTransparency=1,Text=p.Name,TextColor3=Color3.fromRGB(255,255,255),TextSize=11,Font=Enum.Font.GothamBold,TextXAlignment=Enum.TextXAlignment.Center,TextStrokeTransparency=0,TextStrokeColor3=SK},ct)
local tm=I("TextLabel",{Size=UDim2.new(1,0,0,10),Position=UDim2.new(0,0,0,11),BackgroundTransparency=1,Text="",TextColor3=Color3.fromRGB(180,180,190),TextSize=9,Font=Enum.Font.GothamBold,TextXAlignment=Enum.TextXAlignment.Center,TextStrokeTransparency=0,TextStrokeColor3=SK},ct)
local lv=I("TextLabel",{Size=UDim2.new(0,70,0,10),Position=UDim2.new(0,0,0,22),BackgroundTransparency=1,Text="",TextColor3=Color3.fromRGB(255,215,100),TextSize=10,Font=Enum.Font.GothamBold,TextXAlignment=Enum.TextXAlignment.Left,TextStrokeTransparency=0,TextStrokeColor3=SK},ct)
local dl=I("TextLabel",{Size=UDim2.new(0,70,0,10),Position=UDim2.new(1,-70,0,22),BackgroundTransparency=1,Text="",TextColor3=Color3.fromRGB(150,200,255),TextSize=10,Font=Enum.Font.GothamBold,TextXAlignment=Enum.TextXAlignment.Right,TextStrokeTransparency=0,TextStrokeColor3=SK},ct)
local hb=I("Frame",{Size=UDim2.new(1,0,0,3),Position=UDim2.new(0,0,0,33),BackgroundColor3=Color3.fromRGB(0,0,0),BackgroundTransparency=.5,BorderSizePixel=0},ct)
I("UICorner",{CornerRadius=UDim.new(1,0)},hb)
local hf=I("Frame",{Size=UDim2.new(1,0,1,0),BackgroundColor3=H1,BorderSizePixel=0},hb)
I("UICorner",{CornerRadius=UDim.new(1,0)},hf)
local hl=I("TextLabel",{Size=UDim2.new(1,0,0,9),Position=UDim2.new(0,0,0,36),BackgroundTransparency=1,Text="",TextColor3=Color3.fromRGB(230,230,240),TextSize=9,Font=Enum.Font.GothamBold,TextXAlignment=Enum.TextXAlignment.Center,TextStrokeTransparency=0,TextStrokeColor3=SK},ct)
local sk={}
for i=1,14 do
local glow=I("Frame",{BackgroundColor3=col,BackgroundTransparency=.7,BorderSizePixel=0,AnchorPoint=Vector2.new(.5,.5),Visible=false,ZIndex=7},sg)
I("UICorner",{CornerRadius=UDim.new(1,0)},glow)
local f=I("Frame",{BackgroundColor3=col,BackgroundTransparency=0,BorderSizePixel=0,AnchorPoint=Vector2.new(.5,.5),Visible=false,ZIndex=8},sg)
I("UICorner",{CornerRadius=UDim.new(1,0)},f)
sk[i]={f=f,g=glow}
end
D[p]={h=h,ln=ln,bx=bx,bst=bst,ct=ct,hf=hf,lv=lv,dl=dl,hl=hl,tm=tm,sk=sk,c=col,t=GT(p),l=0,ts=0}end
local function RE(p)local d=D[p]if not d then return end d.h:Destroy()d.ln:Destroy()d.bx:Destroy()d.ct:Destroy()for _,o in ipairs(d.sk)do o.f:Destroy()o.g:Destroy()end D[p]=nil end
local function CA()for p in pairs(D)do RE(p)end end
local function RC()for p,d in pairs(D)do AC2(d.h,d.c)d.bst.Color=d.c end end
for _,p in ipairs(P:GetPlayers())do CE(p)end
P.PlayerAdded:Connect(function(p)if ON then CE(p)end end)
P.PlayerRemoving:Connect(RE)
local FT=0
R.Heartbeat:Connect(function(dt)FT=FT+dt end)
local function DL(f,x1,y1,x2,y2)local dx,dy=x2-x1,y2-y1 local L2=math.sqrt(dx*dx+dy*dy)
if L2<1 then f.Visible=false return end
f.Size=UDim2.new(0,L2,0,1)f.Position=UDim2.new(0,(x1+x2)/2,0,(y1+y2)/2)f.Rotation=math.deg(math.atan2(dy,dx))f.Visible=true end
local function drawBone(bone,p1,p2,color)
local s1,o1=cam:WorldToScreenPoint(p1)
local s2,o2=cam:WorldToScreenPoint(p2)
if not o1 or not o2 or s1.Z<=0 or s2.Z<=0 then
bone.f.Visible=false
bone.g.Visible=false
return
end
local dx=s2.X-s1.X
local dy=s2.Y-s1.Y
local len=math.sqrt(dx*dx+dy*dy)
if len<1 then
bone.f.Visible=false
bone.g.Visible=false
return
end
local rot=math.deg(math.atan2(dy,dx))
local cx=(s1.X+s2.X)/2
local cy=(s1.Y+s2.Y)/2
bone.f.Size=UDim2.new(0,len,0,1)
bone.f.Position=UDim2.new(0,cx,0,cy)
bone.f.Rotation=rot
bone.f.BackgroundColor3=color
bone.f.Visible=true
bone.g.Size=UDim2.new(0,len+2,0,5)
bone.g.Position=UDim2.new(0,cx,0,cy)
bone.g.Rotation=rot
bone.g.BackgroundColor3=color
bone.g.Visible=true
end
local function DB(bx,ch)
local hr=ch:FindFirstChild("HumanoidRootPart")
if not hr then bx.Visible=false return end
local hu=ch:FindFirstChildOfClass("Humanoid")
if not hu then bx.Visible=false return end
local hh=hu.HipHeight
if hh==0 then hh=2 end
local h=(hh+0.5)*2
local w=2.2
local d=2.2
local mX,MX,mY,MY=math.huge,-math.huge,math.huge,-math.huge
local v=false
for _,sx in ipairs({-1,1})do for _,sy in ipairs({-1,1})do for _,sz in ipairs({-1,1})do
local wp=(hr.CFrame*CFrame.new(sx*w/2,sy*h/2,sz*d/2)).Position
local sp,os=cam:WorldToScreenPoint(wp)
if os and sp.Z>0 then v=true
if sp.X<mX then mX=sp.X end
if sp.X>MX then MX=sp.X end
if sp.Y<mY then mY=sp.Y end
if sp.Y>MY then MY=sp.Y end
end
end end end
if not v then bx.Visible=false return end
bx.Position=UDim2.new(0,mX,0,mY)
bx.Size=UDim2.new(0,MX-mX,0,MY-mY)
bx.Visible=true
end
R.RenderStepped:Connect(function()
if not ON then return end
if not cam then cam=workspace.CurrentCamera end
if not cam then return end
local T=tick()
local mc=pl.Character
local mr=mc and mc:FindFirstChild("HumanoidRootPart")
local og=mr and mr.Position or Vector3.zero
local vp=cam.ViewportSize
local ms=select(1,cam:WorldToScreenPoint(og))
local sx,sy=vp.X/2,vp.Y-80
if ms.Z>0 then sx,sy=ms.X,ms.Y end
for p,d in pairs(D)do
if not p.Parent then RE(p)else
if FT-d.ts>1 then d.ts=FT d.l=GL(p)d.t=GT(p)end
local ch=p.Character
local hd=ch and ch:FindFirstChild("Head")
local hr=ch and ch:FindFirstChild("HumanoidRootPart")
local hu=ch and ch:FindFirstChildOfClass("Humanoid")
if ch and hd and hr and hu and hu.Health>0 then
local ds=0
if mr then local v=hr.Position-og ds=math.sqrt(v.X*v.X+v.Y*v.Y+v.Z*v.Z)end
local sp,os=cam:WorldToScreenPoint(hd.Position)
if os and sp.Z>0 then
d.ct.Position=UDim2.new(0,sp.X,0,sp.Y-OFF)
d.ct.Visible=true
if d.t=="pirate"then d.tm.Text="HẢI TẶC" d.tm.TextColor3=Color3.fromRGB(255,120,120)
elseif d.t=="marine"then d.tm.Text="HẢI QUÂN" d.tm.TextColor3=Color3.fromRGB(150,200,255)
else d.tm.Text="" end
local pc=hu.MaxHealth>0 and math.clamp(hu.Health/hu.MaxHealth,0,1)or 0
d.hf.Size=UDim2.new(pc,0,1,0)
if pc>.5 then d.hf.BackgroundColor3=H1 elseif pc>.25 then d.hf.BackgroundColor3=H2 else d.hf.BackgroundColor3=H3 end
d.lv.Text="Lv "..(d.l>0 and tostring(d.l)or "?")
d.dl.Text=math.floor(ds+.5).."m"
d.hl.Text=math.floor(hu.Health+.5).."/"..math.floor(hu.MaxHealth+.5).." HP"
if SKEL and ds<=HR then
local boneList
if ch:FindFirstChild("UpperTorso")then boneList=SKEL_BONES else boneList=SKEL_BONES_R6 end
for i=1,14 do
if i<=#boneList then
local b=boneList[i]
local p1=ch:FindFirstChild(b[1])
local p2=ch:FindFirstChild(b[2])
if p1 and p2 then
local bc
if RAINBOW then
local hue=((T*0.35)+(i*0.06)+p.UserId*0.0001)%1
bc=Color3.fromHSV(hue,1,1)
else
if TP then
if d.t=="pirate"then bc=CP
elseif d.t=="marine"then bc=CM
else bc=d.c end
else bc=d.c end
end
drawBone(d.sk[i],p1.Position,p2.Position,bc)
else
d.sk[i].f.Visible=false
d.sk[i].g.Visible=false
end
else
d.sk[i].f.Visible=false
d.sk[i].g.Visible=false
end
end
else
for i=1,14 do d.sk[i].f.Visible=false d.sk[i].g.Visible=false end
end
if BX and ds<=HR and ds>3 then
if TP then
if d.t=="pirate"then d.bst.Color=CP
elseif d.t=="marine"then d.bst.Color=CM
else d.bst.Color=d.c end
else d.bst.Color=d.c end
DB(d.bx,ch)
else d.bx.Visible=false end
if ds<=LR and ds>3 then
if TP then
if d.t=="pirate"then d.ln.BackgroundColor3=CP
elseif d.t=="marine"then d.ln.BackgroundColor3=CM
else d.ln.BackgroundColor3=d.c end
else d.ln.BackgroundColor3=d.c end
local bp,bs2=cam:WorldToScreenPoint(hr.Position)
if bs2 and bp.Z>0 then DL(d.ln,sx,sy,bp.X,bp.Y)else d.ln.Visible=false end
else d.ln.Visible=false end
else
d.ct.Visible=false d.ln.Visible=false d.bx.Visible=false
for i=1,14 do d.sk[i].f.Visible=false d.sk[i].g.Visible=false end
end
if HL and ds<=HR and ds>3 then
if d.h.Adornee~=ch then d.h.Adornee=ch end
d.h.Enabled=true
if TP then
if d.t=="pirate"then d.h.FillColor=CP d.h.OutlineColor=Color3.fromRGB(255,120,120)
elseif d.t=="marine"then d.h.FillColor=CM d.h.OutlineColor=Color3.fromRGB(150,200,255)
else d.h.FillColor=d.c d.h.OutlineColor=Color3.fromRGB(255,255,255)end
else d.h.FillColor=d.c d.h.OutlineColor=Color3.fromRGB(255,255,255)end
else d.h.Enabled=false end
else
d.ct.Visible=false d.h.Enabled=false d.ln.Visible=false d.bx.Visible=false
for i=1,14 do d.sk[i].f.Visible=false d.sk[i].g.Visible=false end
end
end end end)local SPD,JPW=false,false
local SPD_VAL,JPW_VAL=16,50
local FOV_VAL=100

-- ===== THEME =====
local TH={
    bg=Color3.fromRGB(18,18,22),
    panel=Color3.fromRGB(24,24,30),
    card=Color3.fromRGB(30,30,38),
    cardHov=Color3.fromRGB(42,42,52),
    border=Color3.fromRGB(55,55,68),
    txtP=Color3.fromRGB(242,242,248),
    txtS=Color3.fromRGB(138,142,162),
    accent=Color3.fromRGB(110,170,255),
    accent2=Color3.fromRGB(180,120,255),
}
local F_BOLD=Enum.Font.GothamBold
local F_MED=Enum.Font.GothamMedium
local F_REG=Enum.Font.Gotham
local F_BLK=Enum.Font.GothamBlack

-- ===== FAB =====
local fab=I("Frame",{Size=UDim2.new(0,64,0,64),Position=UDim2.new(.5,-32,.5,-32),BackgroundColor3=TH.accent,BorderSizePixel=0,ZIndex=100},sg)
I("UICorner",{CornerRadius=UDim.new(1,0)},fab)
I("UIStroke",{Color=TH.accent2,Thickness=2,Transparency=.1},fab)
I("UIGradient",{Color=ColorSequence.new{ColorSequenceKeypoint.new(0,TH.accent),ColorSequenceKeypoint.new(1,TH.accent2)},Rotation=45},fab)
local MB=I("TextButton",{Size=UDim2.new(1,0,1,0),BackgroundTransparency=1,Text="ESP",TextColor3=TH.txtP,TextSize=14,Font=F_BLK,ZIndex=101},fab)
DG(MB,MB)

-- ===== MENU =====
local MW,MH=520,440
local M=I("CanvasGroup",{Size=UDim2.new(0,MW,0,MH),Position=UDim2.new(.5,0,.5,0),AnchorPoint=Vector2.new(.5,.5),BackgroundColor3=TH.bg,GroupTransparency=1,BorderSizePixel=0,Visible=false,Active=true,ZIndex=200},sg)
I("UICorner",{CornerRadius=UDim.new(0,16)},M)
I("UIStroke",{Color=TH.border,Thickness=1,Transparency=0},M)

local MENU_OPEN=false
local function openMenu()
    if MENU_OPEN then return end
    MENU_OPEN=true
    M.Visible=true
    M.Size=UDim2.new(0,MW*.85,0,MH*.85)
    M.GroupTransparency=1
    TS:Create(M,TweenInfo.new(.28,Enum.EasingStyle.Back,Enum.EasingDirection.Out),{Size=UDim2.new(0,MW,0,MH),GroupTransparency=0}):Play()
end
local function closeMenu()
    if not MENU_OPEN then return end
    MENU_OPEN=false
    TS:Create(M,TweenInfo.new(.16,Enum.EasingStyle.Quad,Enum.EasingDirection.In),{Size=UDim2.new(0,MW*.85,0,MH*.85),GroupTransparency=1}):Play()
    task.wait(.16)
    M.Visible=false
end

-- ===== HEADER =====
local HD=I("Frame",{Size=UDim2.new(1,0,0,60),BackgroundColor3=TH.panel,BorderSizePixel=0,ZIndex=201},M)
I("UICorner",{CornerRadius=UDim.new(0,16)},HD)
I("Frame",{Size=UDim2.new(1,0,0,20),Position=UDim2.new(0,0,1,-20),BackgroundColor3=TH.panel,BorderSizePixel=0,ZIndex=201},HD)
I("Frame",{Size=UDim2.new(1,0,0,1),Position=UDim2.new(0,0,1,0),BackgroundColor3=TH.border,BorderSizePixel=0,ZIndex=202},HD)

local logo=I("Frame",{Size=UDim2.new(0,34,0,34),Position=UDim2.new(0,16,.5,-17),BackgroundColor3=TH.accent,BorderSizePixel=0,ZIndex=203},HD)
I("UICorner",{CornerRadius=UDim.new(0,10)},logo)
I("UIGradient",{Color=ColorSequence.new{ColorSequenceKeypoint.new(0,TH.accent),ColorSequenceKeypoint.new(1,TH.accent2)},Rotation=45},logo)
I("TextLabel",{Size=UDim2.new(1,0,1,0),BackgroundTransparency=1,Text="E",TextColor3=TH.txtP,TextSize=20,Font=F_BLK,ZIndex=204},logo)

I("TextLabel",{Size=UDim2.new(0,240,0,18),Position=UDim2.new(0,62,.5,-17),BackgroundTransparency=1,Text="ESP MENU",TextColor3=TH.txtP,TextSize=15,Font=F_BLK,TextXAlignment=Enum.TextXAlignment.Left,ZIndex=203},HD)
I("TextLabel",{Size=UDim2.new(0,240,0,13),Position=UDim2.new(0,62,.5,2),BackgroundTransparency=1,Text="v2.0 • enhanced UI",TextColor3=TH.txtS,TextSize=10,Font=F_MED,TextXAlignment=Enum.TextXAlignment.Left,ZIndex=203},HD)

local closeBtn=I("TextButton",{Size=UDim2.new(0,32,0,32),Position=UDim2.new(1,-46,.5,-16),BackgroundColor3=TH.card,Text="×",TextColor3=TH.txtP,TextSize=22,Font=F_BLK,BorderSizePixel=0,AutoButtonColor=false,ZIndex=204},HD)
I("UICorner",{CornerRadius=UDim.new(0,10)},closeBtn)
I("UIStroke",{Color=TH.border,Thickness=1},closeBtn)
DG(M,HD)

-- ===== SIDEBAR + CONTENT =====
local SB=I("Frame",{Size=UDim2.new(0,140,1,-60),Position=UDim2.new(0,0,0,60),BackgroundTransparency=1,ZIndex=201},M)
I("Frame",{Size=UDim2.new(0,1,1,-20),Position=UDim2.new(1,-1,0,10),BackgroundColor3=TH.border,BorderSizePixel=0,ZIndex=201},SB)
local CONT=I("Frame",{Size=UDim2.new(1,-140,1,-60),Position=UDim2.new(0,140,0,60),BackgroundTransparency=1,ZIndex=202},M)

local PAGES={}
local TABBTNS={}

local function mkTab(name,y,canvasH)
    local b=I("TextButton",{Size=UDim2.new(1,-20,0,42),Position=UDim2.new(0,10,0,y),BackgroundColor3=TH.card,Text="",BorderSizePixel=0,AutoButtonColor=false,ZIndex=203},SB)
    I("UICorner",{CornerRadius=UDim.new(0,10)},b)
    local stroke=I("UIStroke",{Color=TH.border,Thickness=1,Transparency=1},b)
    local ind=I("Frame",{Size=UDim2.new(0,3,0,18),Position=UDim2.new(0,0,.5,-9),BackgroundColor3=TH.accent,BorderSizePixel=0,ZIndex=205,Visible=false},b)
    I("UICorner",{CornerRadius=UDim.new(1,0)},ind)
    local lbl=I("TextLabel",{Size=UDim2.new(1,0,1,0),BackgroundTransparency=1,Text=name,TextColor3=TH.txtS,TextSize=13,Font=F_BOLD,ZIndex=204},b)

    local sf=I("ScrollingFrame",{Size=UDim2.new(1,-20,1,-16),Position=UDim2.new(0,10,0,8),BackgroundTransparency=1,BorderSizePixel=0,CanvasSize=UDim2.new(0,0,0,canvasH),ScrollBarThickness=4,ScrollBarImageColor3=TH.accent,ScrollBarImageTransparency=.3,ScrollingDirection=Enum.ScrollingDirection.Y,Visible=false,ZIndex=203},CONT)

    PAGES[name]=sf
    TABBTNS[name]={btn=b,page=sf,ind=ind,lbl=lbl,stroke=stroke}
    b:SetAttribute("active",false)

    b.MouseEnter:Connect(function()
        if not b:GetAttribute("active")then
            TS:Create(b,TweenInfo.new(.12),{BackgroundColor3=TH.cardHov}):Play()
            TS:Create(stroke,TweenInfo.new(.12),{Transparency=0,Color=TH.border}):Play()
        end
    end)
    b.MouseLeave:Connect(function()
        if not b:GetAttribute("active")then
            TS:Create(b,TweenInfo.new(.12),{BackgroundColor3=TH.card}):Play()
            TS:Create(stroke,TweenInfo.new(.12),{Transparency=1}):Play()
        end
    end)

    b.MouseButton1Click:Connect(function()
        for n,t in pairs(TABBTNS)do
            t.page.Visible=false
            t.ind.Visible=false
            t.btn:SetAttribute("active",false)
            TS:Create(t.btn,TweenInfo.new(.15),{BackgroundColor3=TH.card}):Play()
            TS:Create(t.stroke,TweenInfo.new(.15),{Transparency=1}):Play()
            TS:Create(t.lbl,TweenInfo.new(.15),{TextColor3=TH.txtS}):Play()
        end
        sf.Visible=true
        ind.Visible=true
        b:SetAttribute("active",true)
        TS:Create(b,TweenInfo.new(.15),{BackgroundColor3=TH.cardHov}):Play()
        TS:Create(stroke,TweenInfo.new(.15),{Transparency=0,Color=TH.accent}):Play()
        TS:Create(lbl,TweenInfo.new(.15),{TextColor3=TH.txtP}):Play()
    end)
    return sf
end

-- ===== TOGGLE (pill switch) =====
local function TGL(parent,y,txt,desc,init,cb)
    local row=I("TextButton",{Size=UDim2.new(1,-4,0,52),Position=UDim2.new(0,2,0,y),BackgroundColor3=TH.card,Text="",BorderSizePixel=0,AutoButtonColor=false,ZIndex=204},parent)
    I("UICorner",{CornerRadius=UDim.new(0,10)},row)
    local stroke=I("UIStroke",{Color=TH.border,Thickness=1,Transparency=1},row)
    I("TextLabel",{Size=UDim2.new(1,-72,0,16),Position=UDim2.new(0,14,0,10),BackgroundTransparency=1,Text=txt,TextColor3=TH.txtP,TextSize=13,Font=F_BOLD,TextXAlignment=Enum.TextXAlignment.Left,ZIndex=205},row)
    I("TextLabel",{Size=UDim2.new(1,-72,0,13),Position=UDim2.new(0,14,0,28),BackgroundTransparency=1,Text=desc,TextColor3=TH.txtS,TextSize=10,Font=F_REG,TextXAlignment=Enum.TextXAlignment.Left,TextTruncate=Enum.TextTruncate.AtEnd,ZIndex=205},row)
    local sw=I("Frame",{Size=UDim2.new(0,44,0,24),Position=UDim2.new(1,-58,.5,-12),BackgroundColor3=TH.panel,BorderSizePixel=0,ZIndex=205},row)
    I("UICorner",{CornerRadius=UDim.new(1,0)},sw)
    local swStroke=I("UIStroke",{Color=TH.border,Thickness=1,Transparency=1},sw)
    local kn=I("Frame",{Size=UDim2.new(0,18,0,18),Position=UDim2.new(0,3,.5,-9),BackgroundColor3=TH.txtS,BorderSizePixel=0,ZIndex=206},sw)
    I("UICorner",{CornerRadius=UDim.new(1,0)},kn)
    local on=init
    local function setState(v,anim)
        on=v
        local tgtTrack=v and TH.accent or TH.panel
        local tgtKnob=v and UDim2.new(1,-21,.5,-9) or UDim2.new(0,3,.5,-9)
        local tgtKnobCol=v and TH.txtP or TH.txtS
        if anim then
            TS:Create(sw,TweenInfo.new(.18,Enum.EasingStyle.Quad),{BackgroundColor3=tgtTrack}):Play()
            TS:Create(kn,TweenInfo.new(.18,Enum.EasingStyle.Quad),{Position=tgtKnob,BackgroundColor3=tgtKnobCol}):Play()
            TS:Create(swStroke,TweenInfo.new(.18),{Color=v and TH.accent or TH.border,Transparency=v and 0 or 1}):Play()
        else
            sw.BackgroundColor3=tgtTrack
            kn.Position=tgtKnob
            kn.BackgroundColor3=tgtKnobCol
            swStroke.Color=v and TH.accent or TH.border
            swStroke.Transparency=v and 0 or 1
        end
    end
    setState(init,false)
    row.MouseEnter:Connect(function()TS:Create(stroke,TweenInfo.new(.12),{Transparency=0,Color=TH.border}):Play()end)
    row.MouseLeave:Connect(function()TS:Create(stroke,TweenInfo.new(.12),{Transparency=1}):Play()end)
    row.MouseButton1Click:Connect(function()
        setState(not on,true)
        cb(on)
    end)
end

-- ===== SLIDER =====
local function SLIDER(parent,y,label,desc,init,min,max,cb,fmt)
    local card=I("Frame",{Size=UDim2.new(1,-4,0,72),Position=UDim2.new(0,2,0,y),BackgroundColor3=TH.card,BorderSizePixel=0,ZIndex=204},parent)
    I("UICorner",{CornerRadius=UDim.new(0,10)},card)
    I("UIStroke",{Color=TH.border,Thickness=1,Transparency=1},card)
    I("TextLabel",{Size=UDim2.new(.7,0,0,16),Position=UDim2.new(0,14,0,10),BackgroundTransparency=1,Text=label,TextColor3=TH.txtP,TextSize=13,Font=F_BOLD,TextXAlignment=Enum.TextXAlignment.Left,ZIndex=205},card)
    local val=I("TextLabel",{Size=UDim2.new(.3,-14,0,16),Position=UDim2.new(.7,0,0,10),BackgroundTransparency=1,Text=fmt and fmt(init)or tostring(init),TextColor3=TH.accent,TextSize=12,Font=F_BLK,TextXAlignment=Enum.TextXAlignment.Right,ZIndex=205},card)
    local track=I("Frame",{Size=UDim2.new(1,-28,0,5),Position=UDim2.new(0,14,0,38),BackgroundColor3=TH.panel,BorderSizePixel=0,ZIndex=205},card)
    I("UICorner",{CornerRadius=UDim.new(1,0)},track)
    local p0=(init-min)/(max-min)
    local fill=I("Frame",{Size=UDim2.new(p0,0,1,0),BackgroundColor3=TH.accent,BorderSizePixel=0,ZIndex=206},track)
    I("UICorner",{CornerRadius=UDim.new(1,0)},fill)
    I("UIGradient",{Color=ColorSequence.new{ColorSequenceKeypoint.new(0,TH.accent),ColorSequenceKeypoint.new(1,TH.accent2)}},fill)
    local kn=I("Frame",{Size=UDim2.new(0,14,0,14),Position=UDim2.new(p0,0,.5,0),AnchorPoint=Vector2.new(.5,.5),BackgroundColor3=TH.txtP,BorderSizePixel=0,ZIndex=207},track)
    I("UICorner",{CornerRadius=UDim.new(1,0)},kn)
    I("UIStroke",{Color=TH.accent,Thickness=2,Transparency=0},kn)
    I("TextLabel",{Size=UDim2.new(1,-28,0,14),Position=UDim2.new(0,14,0,50),BackgroundTransparency=1,Text=desc,TextColor3=TH.txtS,TextSize=10,Font=F_REG,TextXAlignment=Enum.TextXAlignment.Left,TextTruncate=Enum.TextTruncate.AtEnd,ZIndex=205},card)
    local hit=I("TextButton",{Size=UDim2.new(1,-28,0,22),Position=UDim2.new(0,14,0,32),BackgroundTransparency=1,Text="",AutoButtonColor=false,ZIndex=208},card)
    local drag=false
    local function upd()
        local mx=U:GetMouseLocation().X
        local ap=track.AbsolutePosition.X
        local aw=track.AbsoluteSize.X
        if aw<1 then return end
        local v=math.clamp((mx-ap)/aw,0,1)
        local real=math.floor(min+(max-min)*v+.5)
        fill.Size=UDim2.new(v,0,1,0)
        kn.Position=UDim2.new(v,0,.5,0)
        val.Text=fmt and fmt(real)or tostring(real)
        cb(real)
    end
    hit.InputBegan:Connect(function(i)if i.UserInputType.Name=="MouseButton1"or i.UserInputType.Name=="Touch"then drag=true upd()end end)
    U.InputChanged:Connect(function(i)if drag and(i.UserInputType.Name=="MouseMovement"or i.UserInputType.Name=="Touch")then upd()end end)
    U.InputEnded:Connect(function(i)if i.UserInputType.Name=="MouseButton1"or i.UserInputType.Name=="Touch"then drag=false end end)
    return val,fill
end

-- ===== PAGES =====
local PG_ESP=mkTab("ESP",12,540)
TGL(PG_ESP,4,"ESP","Bật / tắt toàn bộ hệ thống ESP",ON,function(v)ON=v if ON then for _,p in ipairs(P:GetPlayers())do CE(p)end else CA()end end)
TGL(PG_ESP,62,"HIGHLIGHT","Viền phát sáng xuyên tường quanh nhân vật",HL,function(v)HL=v if not HL then for _,d in pairs(D)do d.h.Enabled=false end end end)
TGL(PG_ESP,120,"CHAMS","Đổ màu nhân vật đậm hơn khi nhìn xuyên",CH,function(v)CH=v RC()end)
TGL(PG_ESP,178,"BOX","Khung vuông bao quanh nhân vật",BX,function(v)BX=v if not BX then for _,d in pairs(D)do d.bx.Visible=false end end end)
TGL(PG_ESP,236,"TEAM","Đổi màu theo phe Hải Tặc / Hải Quân",TP,function(v)TP=v end)
TGL(PG_ESP,294,"SKELETON","Vẽ xương nhân vật theo khung xương",SKEL,function(v)SKEL=v if not SKEL then for _,d in pairs(D)do for _,o in ipairs(d.sk)do o.f.Visible=false o.g.Visible=false end end end end)
TGL(PG_ESP,352,"RAINBOW","Xương đổi màu cầu vồng liên tục",RAINBOW,function(v)RAINBOW=v end)
TGL(PG_ESP,410,"TIA","Đường kẻ từ tâm màn hình tới mục tiêu",LR>0,function(v)LR=v and 1000 or 0 if not v then for _,d in pairs(D)do d.ln.Visible=false end end end)

local PG_OPT=mkTab("OPT",66,500)
TGL(PG_OPT,4,"SPEED","Bật tốc độ chạy tùy chỉnh bên dưới",SPD,function(v)SPD=v end)
SLIDER(PG_OPT,62,"WALK","Kéo để chỉnh tốc độ chạy (mặc định 16)",SPD_VAL,16,300,function(v)SPD_VAL=v end)
TGL(PG_OPT,140,"JUMP","Bật lực nhảy tùy chỉnh bên dưới",JPW,function(v)JPW=v end)
SLIDER(PG_OPT,198,"JUMP","Kéo để chỉnh lực nhảy (mặc định 50)",JPW_VAL,50,500,function(v)JPW_VAL=v end)
SLIDER(PG_OPT,276,"FOV","Góc nhìn camera - 100 gốc, 200 nhìn xa",FOV_VAL,100,200,function(v)FOV_VAL=v end)
SLIDER(PG_OPT,354,"OPACITY","Độ trong suốt của bảng menu",100,20,100,function(v)M.BackgroundTransparency=.05+(1-(v/100))*.4 end,function(v)return v.."%"end)

PAGES["ESP"].Visible=true
local t0=TABBTNS["ESP"]
t0.ind.Visible=true
t0.btn:SetAttribute("active",true)
t0.btn.BackgroundColor3=TH.cardHov
t0.stroke.Transparency=0
t0.stroke.Color=TH.accent
t0.lbl.TextColor3=TH.txtP

-- ===== STATS APPLY =====
local function applyStats()
    local ch=pl.Character
    if not ch then return end
    local hu=ch:FindFirstChildOfClass("Humanoid")
    if not hu then return end
    if SPD and hu.WalkSpeed~=SPD_VAL then hu.WalkSpeed=SPD_VAL end
    if JPW then
        if not hu.UseJumpPower then hu.UseJumpPower=true end
        if hu.JumpPower~=JPW_VAL then hu.JumpPower=JPW_VAL end
    end
    if cam and cam.FieldOfView~=FOV_VAL then cam.FieldOfView=FOV_VAL end
end
R.Heartbeat:Connect(applyStats)
R.RenderStepped:Connect(function()
    if cam and cam.FieldOfView~=FOV_VAL then cam.FieldOfView=FOV_VAL end
end)
local function hookChar(ch)
    task.wait(1)
    local hu=ch:WaitForChild("Humanoid",5)
    if not hu then return end
    hu:GetPropertyChangedSignal("WalkSpeed"):Connect(function()if SPD and hu.WalkSpeed~=SPD_VAL then hu.WalkSpeed=SPD_VAL end end)
    hu:GetPropertyChangedSignal("JumpPower"):Connect(function()if JPW and hu.JumpPower~=JPW_VAL then hu.JumpPower=JPW_VAL end end)
    hu:GetPropertyChangedSignal("UseJumpPower"):Connect(function()if JPW and not hu.UseJumpPower then hu.UseJumpPower=true end end)
end
if pl.Character then hookChar(pl.Character) end
pl.CharacterAdded:Connect(hookChar)

MB.MouseButton1Click:Connect(function()
    if MENU_OPEN then closeMenu() else openMenu() end
end)
closeBtn.MouseButton1Click:Connect(closeMenu)
print("[ESP] UI LOADED")