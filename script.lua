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

local HR,LR=1000,1000
local H1,H2,H3=Color3.fromRGB(80,230,120),Color3.fromRGB(250,200,70),Color3.fromRGB(240,70,70)
local SK,CP,CM=Color3.fromRGB(0,0,0),Color3.fromRGB(255,40,40),Color3.fromRGB(40,120,255)
local ON,HL,CH,BX,TP,SKEL,RAINBOW=true,true,true,true,true,false,true
local SHOW_LV,SHOW_DIST,SHOW_HP,SHOW_WP=true,true,true,true

local LINE_THICK, SKEL_THICK, BOX_THICK = 1.5, 1, 1.5

local D,CC={},{}
local SKEL_BONES={
{"Head","UpperTorso"},{"UpperTorso","LowerTorso"},{"UpperTorso","LeftUpperArm"},{"LeftUpperArm","LeftLowerArm"},{"LeftLowerArm","LeftHand"},{"UpperTorso","RightUpperArm"},{"RightUpperArm","RightLowerArm"},{"RightLowerArm","RightHand"},{"LowerTorso","LeftUpperLeg"},{"LeftUpperLeg","LeftLowerLeg"},{"LeftLowerLeg","LeftFoot"},{"LowerTorso","RightUpperLeg"},{"RightUpperLeg","RightLowerLeg"},{"RightLowerLeg","RightFoot"},
}
local SKEL_BONES_R6={
{"Head","Torso"},{"Torso","Left Arm"},{"Torso","Right Arm"},{"Torso","Left Leg"},{"Torso","Right Leg"},
}
local function PN(v)if type(v)=="number"then return v end if type(v)=="string"then return tonumber(v:gsub(",",""))or 0 end return 0 end
local function GL(p)local ls=p:FindFirstChild("leaderstats")
if ls then for _,n in ipairs({"Level","Lvl","Lv","level"})do local v=ls:FindFirstChild(n)if v then return PN(v.Value)end end end
for _,fn in ipairs({"Data","Stats","BloxFruits"})do local f=p:FindFirstChild(fn)if f then for _,n in ipairs({"Level","Lvl","Lv"})do local v=f:FindFirstChild(n)if v then return PN(v.Value)end end end end
return 0 end
local function GT(p)
local d=p:FindFirstChild("Data")
if d then for _,key in ipairs({"Team","team","Faction","faction","Side","side"})do local t=d:FindFirstChild(key)if t and type(t.Value)=="string"then local v=t.Value:lower()if v:find("pirate")then return "pirate" end if v:find("marine")then return "marine" end end end end
local pt=p.Team
if pt then local n=pt.Name:lower()if n:find("pirate")then return "pirate" end if n:find("marine")then return "marine" end end
for _,key in ipairs({"Team","team","Faction"})do local a=p:GetAttribute(key)if type(a)=="string"then local v=a:lower()if v:find("pirate")then return "pirate" end if v:find("marine")then return "marine" end end end
return "unknown"
end
local function GetWeaponRace(p, ch)
    local wpn = "None"
    if ch then
        local tool = ch:FindFirstChildOfClass("Tool")
        if tool then
            wpn = tool.Name
            if #wpn > 15 then wpn = string.sub(wpn, 1, 13) .. "..." end
        end
    end
    local race = "Unknown"
    local r = p:GetAttribute("Race")
    if type(r) == "string" and r ~= "" then race = r
    else
        local d = p:FindFirstChild("Data")
        if d then
            local rv = d:FindFirstChild("Race")
            if rv and type(rv.Value) == "string" then race = rv.Value end
        end
    end
    return wpn, race
end
local function GC(id)if CC[id]then return CC[id]end local c=Color3.fromHSV((id*0.618033988749895)%1,.75,1)CC[id]=c return c end
local function AC2(h,c)h.FillColor=c h.OutlineColor=Color3.fromRGB(255,255,255)h.FillTransparency=CH and .1 or .45 h.OutlineTransparency=0 end

local function CE(p)if p==pl or D[p]then return end
local col=GC(p.UserId)
local h=I("Highlight",{FillColor=col,OutlineColor=Color3.fromRGB(255,255,255),FillTransparency=CH and .1 or .45,OutlineTransparency=0,DepthMode=Enum.HighlightDepthMode.AlwaysOnTop,Enabled=false},fd)
local ln=I("Frame",{BackgroundColor3=col,BackgroundTransparency=0,BorderSizePixel=0,AnchorPoint=Vector2.new(.5,.5),Visible=false,ZIndex=5},sg)
I("UICorner",{CornerRadius=UDim.new(1,0)},ln)
local bx=I("Frame",{BackgroundTransparency=1,BorderSizePixel=0,Visible=false,ZIndex=6},sg)
local bst=I("UIStroke",{Color=col,Thickness=BOX_THICK,Transparency=0},bx)

local ct=I("Frame",{Size=UDim2.new(0,130,0,38),AnchorPoint=Vector2.new(.5,1),BackgroundTransparency=1,BorderSizePixel=0,Visible=false,ZIndex=10},sg)
local nm=I("TextLabel",{Size=UDim2.new(1,0,0,12),BackgroundTransparency=1,Text=p.Name,TextColor3=Color3.fromRGB(255,255,255),TextSize=11,Font=Enum.Font.GothamBold,TextXAlignment=Enum.TextXAlignment.Center,TextStrokeTransparency=0,TextStrokeColor3=SK},ct)
local info=I("TextLabel",{Size=UDim2.new(1,0,0,10),Position=UDim2.new(0,0,0,12),BackgroundTransparency=1,Text="",TextColor3=Color3.fromRGB(200,200,210),TextSize=10,Font=Enum.Font.GothamBold,TextXAlignment=Enum.TextXAlignment.Center,TextStrokeTransparency=0,TextStrokeColor3=SK},ct)
local hb=I("Frame",{Size=UDim2.new(0.8,0,0,2),Position=UDim2.new(0.1,0,0,24),BackgroundColor3=Color3.fromRGB(0,0,0),BackgroundTransparency=.5,BorderSizePixel=0},ct)
I("UICorner",{CornerRadius=UDim.new(1,0)},hb)
local hf=I("Frame",{Size=UDim2.new(1,0,1,0),BackgroundColor3=H1,BorderSizePixel=0},hb)
I("UICorner",{CornerRadius=UDim.new(1,0)},hf)
local wp=I("TextLabel",{Size=UDim2.new(1,0,0,10),Position=UDim2.new(0,0,0,27),BackgroundTransparency=1,Text="",TextColor3=Color3.fromRGB(150,150,160),TextSize=9,Font=Enum.Font.GothamBold,TextXAlignment=Enum.TextXAlignment.Center,TextStrokeTransparency=0,TextStrokeColor3=SK},ct)

local sk={}
for i=1,14 do
local glow=I("Frame",{BackgroundColor3=col,BackgroundTransparency=.7,BorderSizePixel=0,AnchorPoint=Vector2.new(.5,.5),Visible=false,ZIndex=7},sg)
I("UICorner",{CornerRadius=UDim.new(1,0)},glow)
local f=I("Frame",{BackgroundColor3=col,BackgroundTransparency=0,BorderSizePixel=0,AnchorPoint=Vector2.new(.5,.5),Visible=false,ZIndex=8},sg)
I("UICorner",{CornerRadius=UDim.new(1,0)},f)
sk[i]={f=f,g=glow}
end
D[p]={h=h,ln=ln,bx=bx,bst=bst,ct=ct,nm=nm,info=info,hb=hb,hf=hf,wp=wp,sk=sk,c=col,t=GT(p),l=0,ts=0}end
local function RE(p)local d=D[p]if not d then return end d.h:Destroy()d.ln:Destroy()d.bx:Destroy()d.ct:Destroy()for _,o in ipairs(d.sk)do o.f:Destroy()o.g:Destroy()end D[p]=nil end
local function CA()for p in pairs(D)do RE(p)end end
local function RC()for p,d in pairs(D)do AC2(d.h,d.c)d.bst.Color=d.c d.bst.Thickness=BOX_THICK end end
for _,p in ipairs(P:GetPlayers())do CE(p)end
P.PlayerAdded:Connect(function(p)if ON then CE(p)end end)
P.PlayerRemoving:Connect(RE)
local FT=0
R.Heartbeat:Connect(function(dt)FT=FT+dt end)

local function DL(f,x1,y1,x2,y2)local dx,dy=x2-x1,y2-y1 local L2=math.sqrt(dx*dx+dy*dy)
if L2<1 then f.Visible=false return end
f.Size=UDim2.new(0,L2,0,LINE_THICK) 
f.Position=UDim2.new(0,(x1+x2)/2,0,(y1+y2)/2)f.Rotation=math.deg(math.atan2(dy,dx))f.Visible=true end

local function drawBone(bone,p1,p2,color)
local s1,o1=cam:WorldToScreenPoint(p1)
local s2,o2=cam:WorldToScreenPoint(p2)
if not o1 or not o2 or s1.Z<=0 or s2.Z<=0 then bone.f.Visible=false bone.g.Visible=false return end
local dx=s2.X-s1.X local dy=s2.Y-s1.Y local len=math.sqrt(dx*dx+dy*dy)
if len<1 then bone.f.Visible=false bone.g.Visible=false return end
local rot=math.deg(math.atan2(dy,dx)) local cx=(s1.X+s2.X)/2 local cy=(s1.Y+s2.Y)/2
bone.f.Size=UDim2.new(0,len,0,SKEL_THICK) 
bone.f.Position=UDim2.new(0,cx,0,cy) bone.f.Rotation=rot bone.f.BackgroundColor3=color bone.f.Visible=true
bone.g.Size=UDim2.new(0,len+2,0,SKEL_THICK+4) 
bone.g.Position=UDim2.new(0,cx,0,cy) bone.g.Rotation=rot bone.g.BackgroundColor3=color bone.g.Visible=true
end

local function DB(bx,ch)
local hr=ch:FindFirstChild("HumanoidRootPart") if not hr then bx.Visible=false return end
local hu=ch:FindFirstChildOfClass("Humanoid") if not hu then bx.Visible=false return end
local hh=hu.HipHeight if hh==0 then hh=2 end
local h=(hh+0.5)*2 local w=2.2 local d=2.2
local mX,MX,mY,MY=math.huge,-math.huge,math.huge,-math.huge local v=false
for _,sx in ipairs({-1,1})do for _,sy in ipairs({-1,1})do for _,sz in ipairs({-1,1})do
local wp=(hr.CFrame*CFrame.new(sx*w/2,sy*h/2,sz*d/2)).Position
local sp,os=cam:WorldToScreenPoint(wp)
if os and sp.Z>0 then v=true
if sp.X<mX then mX=sp.X end if sp.X>MX then MX=sp.X end if sp.Y<mY then mY=sp.Y end if sp.Y>MY then MY=sp.Y end end
end end end
if not v then bx.Visible=false return end
bx.Position=UDim2.new(0,mX,0,mY) bx.Size=UDim2.new(0,MX-mX,0,MY-mY) bx.Visible=true
end

R.RenderStepped:Connect(function()
if not ON then return end
if not cam then cam=workspace.CurrentCamera end
if not cam then return end
local T=tick() local mc=pl.Character local mr=mc and mc:FindFirstChild("HumanoidRootPart") local og=mr and mr.Position or Vector3.zero
local vp=cam.ViewportSize local ms=select(1,cam:WorldToScreenPoint(og)) local sx,sy=vp.X/2,vp.Y-80
if ms.Z>0 then sx,sy=ms.X,ms.Y end
for p,d in pairs(D)do
if not p.Parent then RE(p)else
if FT-d.ts>1 then 
    d.ts=FT 
    d.l=GL(p)
    d.t=GT(p)
    local wpn, rc = GetWeaponRace(p, p.Character)
    d.wp.Text = (SHOW_WP and wpn ~= "None") and (wpn .. (rc~="Unknown" and " ["..rc.."]" or "")) or ""
end
local ch=p.Character local hd=ch and ch:FindFirstChild("Head") local hr=ch and ch:FindFirstChild("HumanoidRootPart") local hu=ch and ch:FindFirstChildOfClass("Humanoid")
if ch and hd and hr and hu and hu.Health>0 then
local ds=0 if mr then local v=hr.Position-og ds=math.sqrt(v.X*v.X+v.Y*v.Y+v.Z*v.Z)end

local headTopPos = hd.Position + Vector3.new(0, 1.2, 0)
local sp,os=cam:WorldToScreenPoint(headTopPos)
if os and sp.Z>0 then
d.ct.Position=UDim2.new(0,sp.X,0,sp.Y) 
d.ct.Visible=true

if d.t=="pirate" then d.nm.TextColor3=Color3.fromRGB(255,100,100)
elseif d.t=="marine" then d.nm.TextColor3=Color3.fromRGB(100,180,255)
else d.nm.TextColor3=Color3.fromRGB(255,255,255) end

local pc=hu.MaxHealth>0 and math.clamp(hu.Health/hu.MaxHealth,0,1)or 0 d.hf.Size=UDim2.new(pc,0,1,0)
if pc>.5 then d.hf.BackgroundColor3=H1 elseif pc>.25 then d.hf.BackgroundColor3=H2 else d.hf.BackgroundColor3=H3 end

d.hb.Visible = SHOW_HP
d.wp.Visible = SHOW_WP

local infoText = ""
if SHOW_LV then infoText = infoText .. "Lv " .. (d.l>0 and tostring(d.l) or "?") end
if SHOW_DIST then 
    if infoText ~= "" then infoText = infoText .. " | " end
    infoText = infoText .. math.floor(ds+.5).."m" 
end
if SHOW_HP then 
    if infoText ~= "" then infoText = infoText .. " | " end
    infoText = infoText .. math.floor(hu.Health).." HP" 
end
d.info.Text = infoText

if SKEL and ds<=HR then
local boneList if ch:FindFirstChild("UpperTorso")then boneList=SKEL_BONES else boneList=SKEL_BONES_R6 end
for i=1,14 do
if i<=#boneList then local b=boneList[i] local p1=ch:FindFirstChild(b[1]) local p2=ch:FindFirstChild(b[2])
if p1 and p2 then
local bc
if RAINBOW then local hue=((T*0.35)+(i*0.06)+p.UserId*0.0001)%1 bc=Color3.fromHSV(hue,1,1) else if TP then if d.t=="pirate"then bc=CP elseif d.t=="marine"then bc=CM else bc=d.c end else bc=d.c end end
drawBone(d.sk[i],p1.Position,p2.Position,bc)
else d.sk[i].f.Visible=false d.sk[i].g.Visible=false end
else d.sk[i].f.Visible=false d.sk[i].g.Visible=false end
end
else for i=1,14 do d.sk[i].f.Visible=false d.sk[i].g.Visible=false end end

if BX and ds<=HR and ds>3 then
if TP then if d.t=="pirate"then d.bst.Color=CP elseif d.t=="marine"then d.bst.Color=CM else d.bst.Color=d.c end else d.bst.Color=d.c end
d.bst.Thickness = BOX_THICK
DB(d.bx,ch)
else d.bx.Visible=false end

if ds<=LR and ds>3 then
if TP then if d.t=="pirate"then d.ln.BackgroundColor3=CP elseif d.t=="marine"then d.ln.BackgroundColor3=CM else d.ln.BackgroundColor3=d.c end else d.ln.BackgroundColor3=d.c end
local bp,bs2=cam:WorldToScreenPoint(hr.Position) if bs2 and bp.Z>0 then DL(d.ln,sx,sy,bp.X,bp.Y)else d.ln.Visible=false end
else d.ln.Visible=false end

else d.ct.Visible=false d.ln.Visible=false d.bx.Visible=false for i=1,14 do d.sk[i].f.Visible=false d.sk[i].g.Visible=false end end

if HL and ds<=HR and ds>3 then
if d.h.Adornee~=ch then d.h.Adornee=ch end d.h.Enabled=true
if TP then if d.t=="pirate"then d.h.FillColor=CP d.h.OutlineColor=Color3.fromRGB(255,120,120) elseif d.t=="marine"then d.h.FillColor=CM d.h.OutlineColor=Color3.fromRGB(150,200,255) else d.h.FillColor=d.c d.h.OutlineColor=Color3.fromRGB(255,255,255)end else d.h.FillColor=d.c d.h.OutlineColor=Color3.fromRGB(255,255,255)end
else d.h.Enabled=false end
else d.ct.Visible=false d.h.Enabled=false d.ln.Visible=false d.bx.Visible=false for i=1,14 do d.sk[i].f.Visible=false d.sk[i].g.Visible=false end end
end end end)local SPD,JPW=false,false
local SPD_VAL,JPW_VAL=16,50
local FOV_VAL=100

-- THEME
local C_BG = Color3.fromRGB(10, 10, 12)
local C_PANEL = Color3.fromRGB(16, 16, 20)
local C_CARD = Color3.fromRGB(22, 22, 28)
local C_BORDER = Color3.fromRGB(40, 40, 50)
local C_TXT_P = Color3.fromRGB(245, 245, 250)
local C_TXT_S = Color3.fromRGB(120, 120, 140)
local C_ACCENT = Color3.fromRGB(140, 80, 255) 
local C_ACCENT2 = Color3.fromRGB(200, 60, 255)

local F_BOLD = Enum.Font.GothamBold
local F_MED = Enum.Font.GothamMedium
local F_REG = Enum.Font.Gotham
local F_BLK = Enum.Font.GothamBlack

-- FAB
local FAB = I("TextButton", {
    Size = UDim2.new(0, 50, 0, 50),
    Position = UDim2.new(0, 20, 0.5, -25),
    BackgroundColor3 = C_ACCENT,
    Text = "ESP",
    TextColor3 = C_TXT_P,
    TextSize = 13,
    Font = F_BLK,
    AutoButtonColor = false,
    ZIndex = 100
}, sg)
I("UICorner", {CornerRadius = UDim.new(0, 12)}, FAB)
I("UIStroke", {Color = C_ACCENT2, Thickness = 2}, FAB)
DG(FAB, FAB) 

-- MAIN MENU
local MW, MH = 540, 380
local M = I("Frame", {
    Size = UDim2.new(0, MW, 0, MH),
    Position = UDim2.new(0.5, 0, 0.5, 0),
    AnchorPoint = Vector2.new(0.5, 0.5),
    BackgroundColor3 = C_BG,
    BorderSizePixel = 0,
    Visible = false,
    ZIndex = 200
}, sg)
I("UICorner", {CornerRadius = UDim.new(0, 14)}, M)
I("UIStroke", {Color = C_BORDER, Thickness = 1}, M)

-- HEADER
local HD = I("Frame", {Size = UDim2.new(1, 0, 0, 80), BackgroundColor3 = C_PANEL, BorderSizePixel = 0, ZIndex = 201}, M)
I("UICorner", {CornerRadius = UDim.new(0, 14)}, HD)
I("Frame", {Size = UDim2.new(1, 0, 0, 20), Position = UDim2.new(0, 0, 1, -20), BackgroundColor3 = C_PANEL, BorderSizePixel = 0, ZIndex = 201}, HD)

-- Logo & Title
local LOGO = I("Frame", {Size = UDim2.new(0, 34, 0, 34), Position = UDim2.new(0, 14, 0, 12), BackgroundColor3 = C_ACCENT, BorderSizePixel = 0, ZIndex = 202}, HD)
I("UICorner", {CornerRadius = UDim.new(1, 0)}, LOGO)
I("TextLabel", {Size = UDim2.new(1,0,1,0), BackgroundTransparency=1, Text="E", TextColor3=C_TXT_P, Font=F_BLK, TextSize=18, ZIndex=203}, LOGO)

I("TextLabel", {Size = UDim2.new(0, 300, 0, 18), Position = UDim2.new(0, 56, 0, 10), BackgroundTransparency = 1, Text = "ESP SYSTEM NEXT", TextColor3 = C_TXT_P, TextSize = 16, Font = F_BLK, TextXAlignment = Enum.TextXAlignment.Left, ZIndex = 202}, HD)
I("TextLabel", {Size = UDim2.new(0, 300, 0, 14), Position = UDim2.new(0, 56, 0, 28), BackgroundTransparency = 1, Text = "Dark Mode • PvP Edition", TextColor3 = C_TXT_S, TextSize = 11, Font = F_MED, TextXAlignment = Enum.TextXAlignment.Left, ZIndex = 202}, HD)

-- Nút Close
local CLOSE = I("TextButton", {Size = UDim2.new(0, 28, 0, 28), Position = UDim2.new(1, -42, 0, 12), BackgroundColor3 = C_CARD, Text = "×", TextColor3 = C_TXT_P, TextSize = 20, Font = F_BLK, AutoButtonColor = false, ZIndex = 202}, HD)
I("UICorner", {CornerRadius = UDim.new(0, 8)}, CLOSE)
I("UIStroke", {Color = C_BORDER, Thickness = 1}, CLOSE)

-- Tabs ngang
local TABS = I("Frame", {Size = UDim2.new(1, 0, 0, 34), Position = UDim2.new(0, 0, 0, 46), BackgroundTransparency = 1, ZIndex = 202}, HD)
I("UIListLayout", {FillDirection = Enum.FillDirection.Horizontal, HorizontalAlignment = Enum.HorizontalAlignment.Center, VerticalAlignment = Enum.VerticalAlignment.Center, Padding = UDim.new(0, 15)}, TABS)

local PAGES = {}
local TAB_BTNS = {}
local function createTab(name, icon)
    local b = I("TextButton", {Size = UDim2.new(0, 90, 1, 0), BackgroundTransparency = 1, Text = "", AutoButtonColor = false, ZIndex = 203}, TABS)
    local lbl = I("TextLabel", {Size = UDim2.new(1, 0, 1, 0), BackgroundTransparency = 1, Text = icon .. " " .. name, TextColor3 = C_TXT_S, TextSize = 13, Font = F_BOLD, ZIndex = 204}, b)
    local ind = I("Frame", {Size = UDim2.new(0, 30, 0, 3), Position = UDim2.new(0.5, -15, 1, -3), BackgroundColor3 = C_ACCENT, BorderSizePixel = 0, Visible = false, ZIndex = 205}, b)
    I("UICorner", {CornerRadius = UDim.new(1, 0)}, ind)
    
    -- Thêm Active=true và Elastisity để hỗ trợ cuộn mượt trên mobile
    local page = I("ScrollingFrame", {Size = UDim2.new(1, -20, 1, -90), Position = UDim2.new(0, 10, 0, 90), BackgroundTransparency = 1, BorderSizePixel = 0, CanvasSize = UDim2.new(0, 0, 0, 500), ScrollBarThickness = 3, ScrollBarImageColor3 = C_ACCENT, Visible = false, ZIndex = 203, ScrollingDirection = Enum.ScrollingDirection.Y, ElasticBehavior = Enum.ElasticBehavior.WhenScrollable}, M)
    
    PAGES[name] = page
    TAB_BTNS[name] = {btn=b, ind=ind, lbl=lbl}
    
    b.MouseButton1Click:Connect(function()
        for n, t in pairs(TAB_BTNS) do
            t.ind.Visible = false
            t.lbl.TextColor3 = C_TXT_S
            PAGES[n].Visible = false
        end
        ind.Visible = true
        lbl.TextColor3 = C_ACCENT
        page.Visible = true
    end)
    return page
end

local currentY = 0
local function createSection(parent, title)
    local sec = I("Frame", {Size = UDim2.new(1, -10, 0, 26), Position = UDim2.new(0, 5, 0, currentY), BackgroundColor3 = Color3.fromRGB(18, 18, 22), BorderSizePixel = 0, ClipsDescendants = true, ZIndex = 204}, parent)
    I("UICorner", {CornerRadius = UDim.new(0, 6)}, sec)
    I("UIStroke", {Color = C_BORDER, Thickness = 1}, sec)
    I("TextLabel", {Size = UDim2.new(1, -10, 1, 0), Position = UDim2.new(0, 10, 0, 0), BackgroundTransparency = 1, Text = title, TextColor3 = C_TXT_S, TextSize = 12, Font = F_BLK, TextXAlignment = Enum.TextXAlignment.Left, ZIndex = 205}, sec)
    currentY = currentY + 30
end

local function createToggle(parent, txt, init, cb)
    local row = I("TextButton", {Size = UDim2.new(1, -10, 0, 36), Position = UDim2.new(0, 5, 0, currentY), BackgroundColor3 = C_CARD, Text = "", AutoButtonColor = false, ZIndex = 204}, parent)
    I("UICorner", {CornerRadius = UDim.new(0, 8)}, row)
    local stroke = I("UIStroke", {Color = C_BORDER, Thickness = 1, Transparency = 1}, row)
    I("TextLabel", {Size = UDim2.new(1, -70, 1, 0), Position = UDim2.new(0, 12, 0, 0), BackgroundTransparency = 1, Text = txt, TextColor3 = C_TXT_P, TextSize = 13, Font = F_BOLD, TextXAlignment = Enum.TextXAlignment.Left, ZIndex = 205}, row)
    
    local track = I("Frame", {Size = UDim2.new(0, 40, 0, 20), Position = UDim2.new(1, -52, 0.5, -10), BackgroundColor3 = Color3.fromRGB(40, 40, 50), BorderSizePixel = 0, ZIndex = 205}, row)
    I("UICorner", {CornerRadius = UDim.new(1, 0)}, track)
    local knob = I("Frame", {Size = UDim2.new(0, 16, 0, 16), Position = UDim2.new(0, 2, 0.5, -8), BackgroundColor3 = C_TXT_P, BorderSizePixel = 0, ZIndex = 206}, track)
    I("UICorner", {CornerRadius = UDim.new(1, 0)}, knob)
    
    local on = init
    local function setState(v, anim)
        on = v
        local pos = v and UDim2.new(1, -18, 0.5, -8) or UDim2.new(0, 2, 0.5, -8)
        local bg = v and C_ACCENT or Color3.fromRGB(40, 40, 50)
        if anim then
            TS:Create(knob, TweenInfo.new(0.15, Enum.EasingStyle.Quad), {Position=pos}):Play()
            TS:Create(track, TweenInfo.new(0.15), {BackgroundColor3=bg}):Play()
        else
            knob.Position = pos track.BackgroundColor3 = bg
        end
    end
    setState(init, false)
    
    row.MouseEnter:Connect(function() TS:Create(stroke, TweenInfo.new(0.15), {Transparency=0}):Play() end)
    row.MouseLeave:Connect(function() TS:Create(stroke, TweenInfo.new(0.15), {Transparency=1}):Play() end)
    row.MouseButton1Click:Connect(function() setState(not on, true) cb(on) end)
    currentY = currentY + 42
end

-- HÀM SLIDER ĐÃ ĐƯỢC TỐI ƯU CHỐNG VUỐT NHẦM
local function createSlider(parent, label, init, min, max, cb)
    local card = I("Frame", {Size = UDim2.new(1, -10, 0, 50), Position = UDim2.new(0, 5, 0, currentY), BackgroundColor3 = C_CARD, BorderSizePixel = 0, ZIndex = 204}, parent)
    I("UICorner", {CornerRadius = UDim.new(0, 8)}, card)
    I("TextLabel", {Size = UDim2.new(1, -60, 0, 16), Position = UDim2.new(0, 12, 0, 8), BackgroundTransparency = 1, Text = label, TextColor3 = C_TXT_P, TextSize = 13, Font = F_BOLD, TextXAlignment = Enum.TextXAlignment.Left, ZIndex = 205}, card)
    local valLbl = I("TextLabel", {Size = UDim2.new(0, 50, 0, 16), Position = UDim2.new(1, -62, 0, 8), BackgroundTransparency = 1, Text = tostring(init), TextColor3 = C_ACCENT, TextSize = 12, Font = F_BLK, TextXAlignment = Enum.TextXAlignment.Right, ZIndex = 205}, card)
    
    local track = I("Frame", {Size = UDim2.new(1, -24, 0, 4), Position = UDim2.new(0, 12, 0, 32), BackgroundColor3 = Color3.fromRGB(40, 40, 50), BorderSizePixel = 0, ZIndex = 205}, card)
    I("UICorner", {CornerRadius = UDim.new(1, 0)}, track)
    local p0 = (init - min) / (max - min)
    local fill = I("Frame", {Size = UDim2.new(p0, 0, 1, 0), BackgroundColor3 = C_ACCENT, BorderSizePixel = 0, ZIndex = 206}, track)
    I("UICorner", {CornerRadius = UDim.new(1, 0)}, fill)
    
    local knob = I("Frame", {Size = UDim2.new(0, 12, 0, 12), Position = UDim2.new(p0, 0, 0.5, 0), AnchorPoint = Vector2.new(0.5, 0.5), BackgroundColor3 = C_TXT_P, BorderSizePixel = 0, ZIndex = 207}, track)
    I("UICorner", {CornerRadius = UDim.new(1, 0)}, knob)
    I("UIStroke", {Color = C_ACCENT, Thickness = 2}, knob)
    
    local hit = I("TextButton", {Size = UDim2.new(1, -24, 0, 20), Position = UDim2.new(0, 12, 0, 24), BackgroundTransparency = 1, Text = "", AutoButtonColor = false, ZIndex = 208}, card)
    
    local dragState = false -- false = không kéo, "pending" = đang chờ check vuốt, true = đang kéo
    local startPos = Vector2.new()
    
    local function upd()
        local mx = U:GetMouseLocation().X
        local ap = track.AbsolutePosition.X
        local aw = track.AbsoluteSize.X
        if aw < 1 then return end
        local v = math.clamp((mx - ap) / aw, 0, 1)
        local real = math.floor(min + (max - min) * v + 0.5)
        fill.Size = UDim2.new(v, 0, 1, 0)
        knob.Position = UDim2.new(v, 0, 0.5, 0)
        valLbl.Text = tostring(real)
        cb(real)
    end
    
    hit.InputBegan:Connect(function(i)
        if i.UserInputType.Name == "MouseButton1" then
            dragState = true upd()
        elseif i.UserInputType.Name == "Touch" then
            dragState = "pending"
            startPos = i.Position
        end
    end)
    
    U.InputChanged:Connect(function(i)
        if dragState == true and (i.UserInputType.Name == "MouseMovement" or i.UserInputType.Name == "Touch") then
            upd()
        elseif dragState == "pending" and i.UserInputType.Name == "Touch" then
            local delta = i.Position - startPos
            -- Nếu vuốt dọc > 5px, hủy kéo slider để cho phép cuộn menu
            if math.abs(delta.Y) > math.abs(delta.X) + 5 then
                dragState = false 
            -- Nếu vuốt ngang > 5px, xác nhận kéo slider
            elseif math.abs(delta.X) > math.abs(delta.Y) + 5 then
                dragState = true 
                upd()
            end
        end
    end)
    
    U.InputEnded:Connect(function(i)
        if i.UserInputType.Name == "MouseButton1" or i.UserInputType.Name == "Touch" then
            dragState = false
        end
    end)
    currentY = currentY + 56
end

-- XÂY DỰNG CÁC TRANG (3 TAB RÕ RÀNG)
local PG_VIS = createTab("VISUAL", "⚙")
currentY = 0
createSection(PG_VIS, "ESP SETTINGS")
createToggle(PG_VIS, "ESP Master", ON, function(v) ON=v if ON then for _,p in ipairs(P:GetPlayers())do CE(p)end else CA()end end)
createToggle(PG_VIS, "Highlight", HL, function(v) HL=v if not HL then for _,d in pairs(D)do d.h.Enabled=false end end end)
createToggle(PG_VIS, "Chams", CH, function(v) CH=v RC() end)
createToggle(PG_VIS, "Box ESP", BX, function(v) BX=v if not BX then for _,d in pairs(D)do d.bx.Visible=false end end end)
createToggle(PG_VIS, "Team Color", TP, function(v) TP=v end)
PG_VIS.CanvasSize = UDim2.new(0,0,0, currentY + 10)

local PG_INFO = createTab("INFO", "📝")
currentY = 0
createSection(PG_INFO, "TEXT INFO")
createToggle(PG_INFO, "Show Level", SHOW_LV, function(v) SHOW_LV=v end)
createToggle(PG_INFO, "Show Distance", SHOW_DIST, function(v) SHOW_DIST=v end)
createToggle(PG_INFO, "Show Health", SHOW_HP, function(v) SHOW_HP=v end)
createToggle(PG_INFO, "Weapon & Race", SHOW_WP, function(v) SHOW_WP=v end)

createSection(PG_INFO, "SKELETON & TRACER")
createToggle(PG_INFO, "Skeleton", SKEL, function(v) SKEL=v if not SKEL then for _,d in pairs(D)do for _,o in ipairs(d.sk)do o.f.Visible=false o.g.Visible=false end end end end)
createToggle(PG_INFO, "Rainbow Bones", RAINBOW, function(v) RAINBOW=v end)
createToggle(PG_INFO, "Tracer Line", LR>0, function(v) LR=v and 1000 or 0 if not v then for _,d in pairs(D)do d.ln.Visible=false end end end)
PG_INFO.CanvasSize = UDim2.new(0,0,0, currentY + 10)

local PG_OPT = createTab("OPTIONS", "👤")
currentY = 0
createSection(PG_OPT, "PLAYER STATS")
createToggle(PG_OPT, "Custom Speed", SPD, function(v) SPD=v end)
createSlider(PG_OPT, "WalkSpeed", SPD_VAL, 16, 300, function(v) SPD_VAL=v end)
createToggle(PG_OPT, "Custom Jump", JPW, function(v) JPW=v end)
createSlider(PG_OPT, "JumpPower", JPW_VAL, 50, 500, function(v) JPW_VAL=v end)

createSection(PG_OPT, "ESP THICKNESS")
createSlider(PG_OPT, "Tracer Thick", LINE_THICK, 1, 10, function(v) LINE_THICK=v end)
createSlider(PG_OPT, "Skeleton Thick", SKEL_THICK, 1, 10, function(v) SKEL_THICK=v end)
createSlider(PG_OPT, "Box Thick", BOX_THICK, 1, 10, function(v) BOX_THICK=v end)

createSection(PG_OPT, "CAMERA & UI")
createSlider(PG_OPT, "FOV", FOV_VAL, 100, 200, function(v) FOV_VAL=v end)
createSlider(PG_OPT, "UI Opacity", 100, 20, 100, function(v) M.BackgroundTransparency = 0.05 + (1 - (v/100)) * 0.4 end)
PG_OPT.CanvasSize = UDim2.new(0,0,0, currentY + 10)

-- Chọn tab mặc định
TAB_BTNS["VISUAL"].ind.Visible = true
TAB_BTNS["VISUAL"].lbl.TextColor3 = C_ACCENT
PG_VIS.Visible = true

-- ANIMATION MỞ/ĐÓNG
local MENU_OPEN = false
local function openMenu()
    if MENU_OPEN then return end
    MENU_OPEN = true
    M.Visible = true
    M.Size = UDim2.new(0, MW*0.85, 0, MH*0.85)
    TS:Create(M, TweenInfo.new(0.25, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {Size = UDim2.new(0, MW, 0, MH)}):Play()
end
local function closeMenu()
    if not MENU_OPEN then return end
    MENU_OPEN = false
    TS:Create(M, TweenInfo.new(0.15, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {Size = UDim2.new(0, MW*0.85, 0, MH*0.85)}):Play()
    task.wait(0.15)
    M.Visible = false
end

FAB.MouseButton1Click:Connect(function() if MENU_OPEN then closeMenu() else openMenu() end end)
CLOSE.MouseButton1Click:Connect(closeMenu)

-- APPLY STATS
local function applyStats()
    local ch = pl.Character
    if not ch then return end
    local hu = ch:FindFirstChildOfClass("Humanoid")
    if not hu then return end
    if SPD and hu.WalkSpeed ~= SPD_VAL then hu.WalkSpeed = SPD_VAL end
    if JPW then
        if not hu.UseJumpPower then hu.UseJumpPower = true end
        if hu.JumpPower ~= JPW_VAL then hu.JumpPower = JPW_VAL end
    end
    if cam and cam.FieldOfView ~= FOV_VAL then cam.FieldOfView = FOV_VAL end
end
R.Heartbeat:Connect(applyStats)
R.RenderStepped:Connect(function()
    if cam and cam.FieldOfView ~= FOV_VAL then cam.FieldOfView = FOV_VAL end
end)
local function hookChar(ch)
    task.wait(1)
    local hu = ch:WaitForChild("Humanoid", 5)
    if not hu then return end
    hu:GetPropertyChangedSignal("WalkSpeed"):Connect(function() if SPD and hu.WalkSpeed ~= SPD_VAL then hu.WalkSpeed = SPD_VAL end end)
    hu:GetPropertyChangedSignal("JumpPower"):Connect(function() if JPW and hu.JumpPower ~= JPW_VAL then hu.JumpPower = JPW_VAL end end)
    hu:GetPropertyChangedSignal("UseJumpPower"):Connect(function() if JPW and not hu.UseJumpPower then hu.UseJumpPower = true end end)
end
if pl.Character then hookChar(pl.Character) end
pl.CharacterAdded:Connect(hookChar)
print("[ESP] UI LOADED")