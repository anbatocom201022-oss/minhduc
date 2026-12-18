local P=game:GetService("Players")
local L=game:GetService("Lighting")
local U=game:GetService("UserInputService")
local TS=game:GetService("TweenService")
local pl=P.LocalPlayer
local pg=pl:WaitForChild("PlayerGui")
for _,g in ipairs(pg:GetChildren())do if g.Name=="BF_Opt"then g:Destroy()end end

local function I(c,p,par)local i=Instance.new(c)for k,v in pairs(p)do i[k]=v end i.Parent=par return i end
local function DG(f,h)local d,ds,sp
h.InputBegan:Connect(function(i)if i.UserInputType.Name:find("MouseButton1")or i.UserInputType.Name:find("Touch")then d=true;ds=i.Position;sp=f.Position end end)
U.InputChanged:Connect(function(i)if d and(i.UserInputType.Name:find("MouseMovement")or i.UserInputType.Name:find("Touch"))then local v=i.Position-ds;f.Position=UDim2.new(sp.X.Scale,sp.X.Offset+v.X,sp.Y.Scale,sp.Y.Offset+v.Y)end end)
U.InputEnded:Connect(function(i)if i.UserInputType.Name:find("MouseButton1")or i.UserInputType.Name:find("Touch")then d=false end end)end

local hasFF=false
if type(setfflag)=="function"then hasFF=true
for _,f in ipairs({{"DFIntDebugFRMQualityLevelOverride","1"},{"FIntRenderShadowIntensity","0"},{"DFIntTaskSchedulerTargetFps","60"},{"FFlagDisablePostFx","true"},{"DFFlagTextureQualityOverrideEnabled","true"},{"DFIntTextureQualityOverride","0"},{"FIntRenderGrassDetailStrands","0"},{"DFIntMaxFrameBufferSize","1"},{"FIntSSAOQuality","0"},{"FFlagDisableMSAA","true"}})do pcall(setfflag,f[1],f[2])end end
pcall(function()UserSettings():GetService("UserGameSettings").SavedQualityLevel=Enum.SavedQualitySetting.QualityLevel1 end)

local Cfg={SV=true,TX=true,LT=true,PFX=true,DN="Day",Cnt=0}

local function inC(i)local p=i.Parent while p do if p:IsA("Model")and P:GetPlayerFromCharacter(p)then return true end if p==workspace or p==L or p==pg then return false end p=p.Parent end return false end
local function inT(i)local p=i.Parent while p do if p:IsA("Tool")then return true end if p==workspace or p==pg then return false end p=p.Parent end return false end

local function soften(i)
if not Cfg.SV then return end
if inC(i)or inT(i)then return end
pcall(function()
if i:IsA("ParticleEmitter")then
i.Rate=i.Rate*0.3
i.Transparency=NumberSequence.new({NumberSequenceKeypoint.new(0,0.75),NumberSequenceKeypoint.new(1,1)})
elseif i:IsA("Trail")then
i.Lifetime=i.Lifetime*0.4
i.Transparency=NumberSequence.new({NumberSequenceKeypoint.new(0,0.75),NumberSequenceKeypoint.new(1,1)})
elseif i:IsA("Beam")then
i.Width0=i.Width0*0.5 i.Width1=i.Width1*0.5
i.Transparency=NumberSequence.new({NumberSequenceKeypoint.new(0,0.75),NumberSequenceKeypoint.new(1,1)})
elseif i:IsA("Smoke")or i:IsA("Fire")or i:IsA("Sparkles")then
i.Transparency=0.8
elseif i:IsA("PointLight")or i:IsA("SpotLight")or i:IsA("SurfaceLight")then
i.Brightness=i.Brightness*0.3 i.Range=i.Range*0.5
end
end)
end

local function rm(i)
if not i or not i.Parent then return end
if i:IsDescendantOf(pg)or i:IsDescendantOf(workspace.CurrentCamera)then return end
if inC(i)or inT(i)then return end
if Cfg.PFX and(i:IsA("PostEffect")or i:IsA("Atmosphere")or i:IsA("Clouds"))then pcall(function()i:Destroy()end)Cfg.Cnt=Cfg.Cnt+1 return end
if Cfg.TX and(i:IsA("Decal")or i:IsA("Texture")or i:IsA("SurfaceAppearance"))then pcall(function()i:Destroy()end)Cfg.Cnt=Cfg.Cnt+1 return end
if Cfg.LT and(i:IsA("PointLight")or i:IsA("SpotLight")or i:IsA("SurfaceLight"))then pcall(function()i:Destroy()end)Cfg.Cnt=Cfg.Cnt+1 return end
if i:IsA("ParticleEmitter")or i:IsA("Trail")or i:IsA("Beam")or i:IsA("Smoke")or i:IsA("Fire")or i:IsA("Sparkles")then soften(i) return end
end

local function sky()
for _,v in ipairs(L:GetChildren())do if v:IsA("Sky")then v:Destroy()end end
if Cfg.DN=="Off"then return end
local s=Instance.new("Sky")
s.SkyboxBk="rbxassetid://160119510" s.SkyboxDn="rbxassetid://160114089" s.SkyboxFt="rbxassetid://160119510" s.SkyboxLf="rbxassetid://160119510" s.SkyboxRt="rbxassetid://160119510" s.SkyboxUp="rbxassetid://160119510"
if Cfg.DN=="Day"then
pcall(function()L.ClockTime=14 L.Brightness=2 L.GlobalShadows=false L.Ambient=Color3.fromRGB(140,160,180)end)
s.StarCount=0 s.CelestialBodiesShown=false
else
pcall(function()L.ClockTime=0 L.Brightness=0.5 L.GlobalShadows=false L.Ambient=Color3.fromRGB(30,30,60)end)
s.StarCount=1000 s.CelestialBodiesShown=true end
s.Parent=L
end

for _,i in ipairs(workspace:GetDescendants())do rm(i)end
for _,i in ipairs(L:GetDescendants())do rm(i)end
workspace.DescendantAdded:Connect(function(i)task.defer(function()rm(i)end)end)
L.DescendantAdded:Connect(function(i)task.defer(function()rm(i)end)end)
sky()

task.spawn(function()
while task.wait(1)do
if Cfg.SV then
for _,i in ipairs(workspace:GetDescendants())do
if i:IsA("ParticleEmitter")or i:IsA("Trail")or i:IsA("Beam")or i:IsA("Smoke")or i:IsA("Fire")or i:IsA("Sparkles")then
if not inC(i)and not inT(i)then soften(i)end
end
end
end
pcall(function()L.GlobalShadows=false L.EnvironmentDiffuseScale=0 L.EnvironmentSpecularScale=0 end)
local t=workspace:FindFirstChildOfClass("Terrain")
if t then pcall(function()t.WaterWaveSize=0 t.WaterWaveSpeed=0 t.WaterTransparency=1 t.WaterReflectance=0 end)end
end
end)local BG=Color3.fromRGB(18,18,22)
local PNL=Color3.fromRGB(26,26,30)
local CD=Color3.fromRGB(36,36,42)
local TX=Color3.fromRGB(245,245,250)
local TXS=Color3.fromRGB(150,150,160)
local GR=Color3.fromRGB(40,200,80)
local BL=Color3.fromRGB(50,150,255)
local RD=Color3.fromRGB(220,40,40)
local FB=Enum.Font.GothamBold
local FR=Enum.Font.Gotham

local sg=I("ScreenGui",{Name="BF_Opt",ResetOnSpawn=false,DisplayOrder=9999,IgnoreGuiInset=true,ZIndexBehavior=Enum.ZIndexBehavior.Sibling},pg)

local FAB=I("TextButton",{Size=UDim2.new(0,50,0,50),Position=UDim2.new(0,20,0.5,-25),BackgroundColor3=PNL,Text="BF",TextColor3=GR,TextSize=14,Font=FB,AutoButtonColor=false,ZIndex=100},sg)
I("UICorner",{CornerRadius=UDim.new(0,12)},FAB)

local MW,MH=320,370
local M=I("Frame",{Size=UDim2.new(0,MW,0,MH),Position=UDim2.new(0.5,0,0.5,0),AnchorPoint=Vector2.new(0.5,0.5),BackgroundColor3=BG,BackgroundTransparency=0.05,BorderSizePixel=0,Visible=false,ZIndex=200},sg)
I("UICorner",{CornerRadius=UDim.new(0,12)},M)

local HD=I("Frame",{Size=UDim2.new(1,0,0,42),BackgroundColor3=PNL,BorderSizePixel=0,ZIndex=201},M)
I("UICorner",{CornerRadius=UDim.new(0,12)},HD)
I("Frame",{Size=UDim2.new(1,0,0,20),Position=UDim2.new(0,0,1,-20),BackgroundColor3=PNL,BorderSizePixel=0,ZIndex=201},HD)

I("TextLabel",{Size=UDim2.new(1,-60,0,18),Position=UDim2.new(0,14,0,6),BackgroundTransparency=1,Text="BF OPTIMIZER",TextColor3=TX,TextSize=13,Font=FB,TextXAlignment=Enum.TextXAlignment.Left,ZIndex=202},HD)
I("TextLabel",{Size=UDim2.new(1,-60,0,12),Position=UDim2.new(0,14,0,23),BackgroundTransparency=1,Text="Kéo để di chuyển • FF:"..(hasFF and "Y"or"N"),TextColor3=TXS,TextSize=9,Font=FR,TextXAlignment=Enum.TextXAlignment.Left,ZIndex=202},HD)

local CL=I("TextButton",{Size=UDim2.new(0,32,0,32),Position=UDim2.new(1,-40,0,5),BackgroundColor3=CD,Text="X",TextColor3=RD,TextSize=13,Font=FB,AutoButtonColor=false,ZIndex=203},HD)
I("UICorner",{CornerRadius=UDim.new(0,8)},CL)
DG(M,HD)

local CT=I("ScrollingFrame",{Size=UDim2.new(1,-20,1,-52),Position=UDim2.new(0,10,0,50),BackgroundTransparency=1,BorderSizePixel=0,CanvasSize=UDim2.new(0,0,0,500),ScrollBarThickness=2,ScrollBarImageColor3=CD,ScrollingDirection=Enum.ScrollingDirection.Y,ZIndex=203},M)

local y=0
local function tgl(txt,desc,init,cb,col)
col=col or GR
local c=I("Frame",{Size=UDim2.new(1,0,0,42),Position=UDim2.new(0,0,0,y),BackgroundColor3=CD,BorderSizePixel=0,ZIndex=204},CT)
I("UICorner",{CornerRadius=UDim.new(0,8)},c)
I("TextLabel",{Size=UDim2.new(1,-70,0,14),Position=UDim2.new(0,12,0,6),BackgroundTransparency=1,Text=txt,TextColor3=TX,TextSize=12,Font=FB,TextXAlignment=Enum.TextXAlignment.Left,ZIndex=205},c)
I("TextLabel",{Size=UDim2.new(1,-70,0,12),Position=UDim2.new(0,12,0,22),BackgroundTransparency=1,Text=desc,TextColor3=TXS,TextSize=9,Font=FR,TextXAlignment=Enum.TextXAlignment.Left,ZIndex=205},c)
local tr=I("Frame",{Size=UDim2.new(0,44,0,22),Position=UDim2.new(1,-56,0.5,-11),BackgroundColor3=init and col or CD,BorderSizePixel=0,ZIndex=205},c)
I("UICorner",{CornerRadius=UDim.new(1,0)},tr)
local kn=I("Frame",{Size=UDim2.new(0,16,0,16),Position=init and UDim2.new(1,-18,0.5,-8)or UDim2.new(0,3,0.5,-8),BackgroundColor3=TX,BorderSizePixel=0,ZIndex=206},tr)
I("UICorner",{CornerRadius=UDim.new(1,0)},kn)
local on=init
local h=I("TextButton",{Size=UDim2.new(1,0,1,0),BackgroundTransparency=1,Text="",ZIndex=207},c)
h.MouseButton1Click:Connect(function()
on=not on
TS:Create(kn,TweenInfo.new(0.2,Enum.EasingStyle.Back),{Position=on and UDim2.new(1,-18,0.5,-8)or UDim2.new(0,3,0.5,-8)}):Play()
TS:Create(tr,TweenInfo.new(0.2),{BackgroundColor3=on and col or CD}):Play()
cb(on)
end)
y=y+48
end

local function sel(txt,desc,init,opts,cb)
local c=I("Frame",{Size=UDim2.new(1,0,0,42),Position=UDim2.new(0,0,0,y),BackgroundColor3=CD,BorderSizePixel=0,ZIndex=204},CT)
I("UICorner",{CornerRadius=UDim.new(0,8)},c)
I("TextLabel",{Size=UDim2.new(1,-100,0,14),Position=UDim2.new(0,12,0,6),BackgroundTransparency=1,Text=txt,TextColor3=TX,TextSize=12,Font=FB,TextXAlignment=Enum.TextXAlignment.Left,ZIndex=205},c)
I("TextLabel",{Size=UDim2.new(1,-100,0,12),Position=UDim2.new(0,12,0,22),BackgroundTransparency=1,Text=desc,TextColor3=TXS,TextSize=9,Font=FR,TextXAlignment=Enum.TextXAlignment.Left,ZIndex=205},c)
local cur=init
local lb=I("TextButton",{Size=UDim2.new(0,80,0,24),Position=UDim2.new(1,-90,0.5,-12),BackgroundColor3=BL,Text=cur,TextColor3=TX,TextSize=11,Font=FB,AutoButtonColor=false,ZIndex=205},c)
I("UICorner",{CornerRadius=UDim.new(0,6)},lb)
lb.MouseButton1Click:Connect(function()
local i=1
for k,v in ipairs(opts)do if v==cur then i=k break end end
i=i+1
if i>#opts then i=1 end
cur=opts[i]
lb.Text=cur
lb.BackgroundColor3=(cur=="Day" and GR)or(cur=="Night" and BL)or CD
cb(cur)
end)
y=y+48
end

tgl("Skill VFX","Làm mờ hiệu ứng chiêu",true,function(v)Cfg.SV=v end,BL)
tgl("Remove Textures","Xoá texture nền",true,function(v)Cfg.TX=v end,GR)
tgl("Remove Lights","Xoá đèn môi trường",true,function(v)Cfg.LT=v end,GR)
tgl("Remove PostFX","Xoá hiệu ứng hậu kỳ",true,function(v)Cfg.PFX=v end,GR)
sel("Day / Night","Trời sáng hoặc tối","Day",{"Day","Night","Off"},function(v)Cfg.DN=v sky()end)

local stl=I("TextLabel",{Size=UDim2.new(1,0,0,30),Position=UDim2.new(0,0,0,y),BackgroundColor3=PNL,Text="Đã xoá: 0",TextColor3=TXS,TextSize=11,Font=FB,ZIndex=204},CT)
I("UICorner",{CornerRadius=UDim.new(0,6)},stl)
CT.CanvasSize=UDim2.new(0,0,0,y+40)

task.spawn(function()
while task.wait(1)do
if M.Visible then stl.Text="Đã xoá: "..Cfg.Cnt end
end
end)

local OPEN=false
local function open()
if OPEN then return end
OPEN=true
M.Visible=true
M.Size=UDim2.new(0,MW*0.9,0,MH*0.9)
TS:Create(M,TweenInfo.new(0.2,Enum.EasingStyle.Back),{Size=UDim2.new(0,MW,0,MH)}):Play()
end
local function close()
if not OPEN then return end
OPEN=false
TS:Create(M,TweenInfo.new(0.15),{Size=UDim2.new(0,MW*0.9,0,MH*0.9)}):Play()
task.wait(0.15)
M.Visible=false
end

FAB.MouseButton1Click:Connect(function()if OPEN then close()else open()end end)
CL.MouseButton1Click:Connect(close)
print("[BF Opt] Loaded")