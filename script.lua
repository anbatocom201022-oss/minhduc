-- AIM CONTROL MOBILE - PART 1
local Players=game:GetService("Players")
local RunService=game:GetService("RunService")
local UIS=game:GetService("UserInputService")
local TS=game:GetService("TweenService")
local LP=Players.LocalPlayer
local PG=LP:WaitForChild("PlayerGui")
local Cam=workspace.CurrentCamera
for _,g in ipairs(PG:GetChildren())do if g.Name=="AimControlUI"then g:Destroy()end end

local T={bg=Color3.fromRGB(8,8,10),panel=Color3.fromRGB(18,18,22),card=Color3.fromRGB(26,26,32),border=Color3.fromRGB(48,48,58),text=Color3.fromRGB(240,240,248),dim=Color3.fromRGB(140,140,155),red=Color3.fromRGB(255,42,68),redDim=Color3.fromRGB(90,15,25)}
local F={b=Enum.Font.GothamBold,m=Enum.Font.GothamMedium,r=Enum.Font.Gotham}
local CFG={activeMode=nil,maxDist=250,fovRadius=140,lockedTarget=nil,aimSmooth=12}

local function new(c,p,par)local i=Instance.new(c)for k,v in pairs(p)do i[k]=v end if par then i.Parent=par end return i end
local function corner(i,r)return new("UICorner",{CornerRadius=UDim.new(0,r)},i)end
local function stroke(i,c,t,tr)return new("UIStroke",{Color=c,Thickness=t or 1,Transparency=tr or 0},i)end
local function pressFX(btn)
  local sc=new("UIScale",{Scale=1},btn)
  btn.MouseButton1Down:Connect(function()TS:Create(sc,TweenInfo.new(0.08),{Scale=0.92}):Play()end)
  btn.MouseButton1Up:Connect(function()TS:Create(sc,TweenInfo.new(0.15,Enum.EasingStyle.Back,Enum.EasingDirection.Out),{Scale=1}):Play()end)
end

local GUI=new("ScreenGui",{Name="AimControlUI",ResetOnSpawn=false,DisplayOrder=999,IgnoreGuiInset=true,ZIndexBehavior=Enum.ZIndexBehavior.Sibling},PG)

local fovCircle=new("Frame",{Size=UDim2.new(0,CFG.fovRadius*2,0,CFG.fovRadius*2),Position=UDim2.new(0.5,-CFG.fovRadius,0.5,-CFG.fovRadius),BackgroundTransparency=1,BorderSizePixel=0,Visible=false,ZIndex=50},GUI)
corner(fovCircle,9999)stroke(fovCircle,T.red,1.5,0.2)
local function updateFovCircle()local r=CFG.fovRadius fovCircle.Size=UDim2.new(0,r*2,0,r*2)fovCircle.Position=UDim2.new(0.5,-r,0.5,-r)end

local root=new("Frame",{Size=UDim2.new(0,340,0,560),Position=UDim2.new(0,12,0.5,-280),BackgroundColor3=T.bg,BorderSizePixel=0,ClipsDescendants=true,ZIndex=10},GUI)
corner(root,14)stroke(root,T.red,1.5,0)

local header=new("Frame",{Size=UDim2.new(1,0,0,46),BackgroundColor3=T.panel,BorderSizePixel=0,Active=true,ZIndex=11},root)
new("Frame",{Size=UDim2.new(1,0,0,1),Position=UDim2.new(0,0,1,-1),BackgroundColor3=T.red,BorderSizePixel=0,ZIndex=12},header)
new("TextLabel",{Size=UDim2.new(1,-100,0,20),Position=UDim2.new(0,14,0,4),BackgroundTransparency=1,Text="AIM CONTROL",TextColor3=T.red,TextSize=15,Font=F.b,TextXAlignment=Enum.TextXAlignment.Left,ZIndex=13},header)
new("TextLabel",{Size=UDim2.new(1,-100,0,12),Position=UDim2.new(0,14,0,25),BackgroundTransparency=1,Text="Mobile Aim System",TextColor3=T.dim,TextSize=10,Font=F.r,TextXAlignment=Enum.TextXAlignment.Left,ZIndex=13},header)
local minBtn=new("TextButton",{Size=UDim2.new(0,28,0,28),Position=UDim2.new(1,-66,0.5,-14),BackgroundColor3=T.card,Text="−",TextColor3=T.text,TextSize=16,Font=F.b,AutoButtonColor=false,ZIndex=14},header)
corner(minBtn,6)stroke(minBtn,T.border,1)pressFX(minBtn)
local closeBtn=new("TextButton",{Size=UDim2.new(0,28,0,28),Position=UDim2.new(1,-34,0.5,-14),BackgroundColor3=T.card,Text="X",TextColor3=T.red,TextSize=13,Font=F.b,AutoButtonColor=false,ZIndex=14},header)
corner(closeBtn,6)stroke(closeBtn,T.red,1,0.7)pressFX(closeBtn)

local tabBar=new("Frame",{Size=UDim2.new(1,-16,0,34),Position=UDim2.new(0,8,0,48),BackgroundTransparency=1,ZIndex=11},root)
new("UIListLayout",{FillDirection=Enum.FillDirection.Horizontal,HorizontalAlignment=Enum.HorizontalAlignment.Center,Padding=UDim.new(0,6),SortOrder=Enum.SortOrder.LayoutOrder},tabBar)

local content=new("ScrollingFrame",{Size=UDim2.new(1,-12,1,-132),Position=UDim2.new(0,6,0,88),BackgroundTransparency=1,BorderSizePixel=0,CanvasSize=UDim2.new(0,0,0,0),ScrollBarThickness=3,ScrollBarImageColor3=T.red,ScrollingDirection=Enum.ScrollingDirection.Y,ZIndex=11},root)
local contentLayout=new("UIListLayout",{SortOrder=Enum.SortOrder.LayoutOrder,Padding=UDim.new(0,8)},content)
contentLayout:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function()content.CanvasSize=UDim2.new(0,0,0,contentLayout.AbsoluteContentSize.Y+8)end)

local footer=new("Frame",{Size=UDim2.new(1,0,0,40),Position=UDim2.new(0,0,1,-40),BackgroundColor3=T.panel,BorderSizePixel=0,ZIndex=11},root)
new("Frame",{Size=UDim2.new(1,0,0,1),BackgroundColor3=T.redDim,BorderSizePixel=0,ZIndex=12},footer)
local statusLbl=new("TextLabel",{Size=UDim2.new(1,-90,1,0),Position=UDim2.new(0,12,0,0),BackgroundTransparency=1,Text="Idle",TextColor3=T.dim,TextSize=11,Font=F.m,TextXAlignment=Enum.TextXAlignment.Left,ZIndex=13},footer)
local unlockBtn=new("TextButton",{Size=UDim2.new(0,76,0,26),Position=UDim2.new(1,-84,0.5,-13),BackgroundColor3=T.redDim,Text="UNLOCK",TextColor3=T.text,TextSize=10,Font=F.b,AutoButtonColor=false,Visible=false,ZIndex=13},footer)
corner(unlockBtn,6)pressFX(unlockBtn)

local aimState={active=false,targetPos=nil,savedType=nil,conn=nil}
local function getTargetPos(ch)if not ch then return nil end local h=ch:FindFirstChild("HumanoidRootPart")if not h then return nil end return h.Position+Vector3.new(0,2.5,0)end
local function isTargetValid(ch)if not ch or not ch.Parent then return false end local hu=ch:FindFirstChildOfClass("Humanoid")if not hu or hu.Health<=0 then return false end return ch:FindFirstChild("HumanoidRootPart")~=nil end
local function checkAim180(pos)
  local cf=Cam.CFrame local look=Vector3.new(cf.LookVector.X,0,cf.LookVector.Z)
  local to=Vector3.new(pos.X-cf.Position.X,0,pos.Z-cf.Position.Z)
  if to.Magnitude<0.1 or look.Magnitude<0.1 then return false end
  return look.Unit:Dot(to.Unit)>=0
end
local function checkFov(pos)
  local vp=Cam.ViewportSize local sp,on=Cam:WorldToViewportPoint(pos)
  if not on or sp.Z<=0 then return false end
  local dx,dy=sp.X-vp.X/2,sp.Y-vp.Y/2
  return math.sqrt(dx*dx+dy*dy)<=CFG.fovRadius
end
local function scoreTarget(pos,mode)
  local camPos=Cam.CFrame.Position local dist=(camPos-pos).Magnitude
  if mode=="360"then return dist end
  local vp=Cam.ViewportSize local sp=Cam:WorldToViewportPoint(pos)
  if sp.Z<=0 then return math.huge end
  local dx,dy=sp.X-vp.X/2,sp.Y-vp.Y/2 local cd=math.sqrt(dx*dx+dy*dy)
  if mode=="fov"then return cd end
  return dist+cd*0.5
end
local function startAim()
  if aimState.active then return end
  aimState.active=true aimState.savedType=Cam.CameraType Cam.CameraType=Enum.CameraType.Scriptable
  aimState.conn=RunService.RenderStepped:Connect(function(dt)
    if not CFG.activeMode or not aimState.targetPos then return end
    if not Cam then return end
    local desired=CFrame.lookAt(Cam.CFrame.Position,aimState.targetPos)
    local alpha=math.clamp(dt*CFG.aimSmooth,0.05,0.45)
    Cam.CFrame=Cam.CFrame:Lerp(desired,alpha)
  end)
end
local function stopAim()
  if not aimState.active then return end
  aimState.active=false
  if aimState.conn then aimState.conn:Disconnect()aimState.conn=nil end
  if aimState.savedType then Cam.CameraType=aimState.savedType aimState.savedType=nil end
  aimState.targetPos=nil
end

local notifFrame=new("Frame",{Size=UDim2.new(0,220,0,26),Position=UDim2.new(0.5,-110,0,-40),BackgroundColor3=T.redDim,BorderSizePixel=0,Visible=false,ZIndex=200},GUI)
corner(notifFrame,6)stroke(notifFrame,T.red,1,0.4)
local notifLbl=new("TextLabel",{Size=UDim2.new(1,-8,1,0),Position=UDim2.new(0,4,0,0),BackgroundTransparency=1,Text="",TextColor3=T.text,TextSize=10,Font=F.m,TextXAlignment=Enum.TextXAlignment.Center,ZIndex=201},notifFrame)
local notifToken=0
local function notify(text)
  notifToken+=1 local t=notifToken notifLbl.Text=text notifFrame.Visible=true
  TS:Create(notifFrame,TweenInfo.new(0.2),{Position=UDim2.new(0.5,-110,0,8)}):Play()
  task.delay(2,function()
    if notifToken~=t then return end
    TS:Create(notifFrame,TweenInfo.new(0.3),{Position=UDim2.new(0.5,-110,0,-40)}):Play()
    task.wait(0.3)if notifToken==t then notifFrame.Visible=false end
  end)
end

local tracked={}
local avatarCache={}
local function fetchAvatar(uid)
  if avatarCache[uid]then return avatarCache[uid]end
  local ok,url=pcall(function()return Players:GetUserThumbnailAsync(uid,Enum.ThumbnailType.HeadShot,Enum.ThumbnailSize.Size100x100)end)
  local final=(ok and url)or string.format("rbxthumb://type=AvatarHeadShot&id=%d&w=100&h=100",uid)
  avatarCache[uid]=final return final
end

local targetListPanel=new("Frame",{Size=UDim2.new(1,0,0,80),BackgroundColor3=T.panel,BorderSizePixel=0,LayoutOrder=100,ZIndex=12},content)
corner(targetListPanel,8)stroke(targetListPanel,T.border,1,0.4)
local targetListHeader=new("TextLabel",{Size=UDim2.new(1,-12,0,20),Position=UDim2.new(0,8,0,4),BackgroundTransparency=1,Text="🎯 TARGETS (0)",TextColor3=T.red,TextSize=11,Font=F.b,TextXAlignment=Enum.TextXAlignment.Left,ZIndex=13},targetListPanel)
local noTargetsLbl=new("TextLabel",{Size=UDim2.new(1,-8,0,30),Position=UDim2.new(0,4,0,26),BackgroundTransparency=1,Text="Không có mục tiêu trong tầm",TextColor3=T.dim,TextSize=10,Font=F.r,TextXAlignment=Enum.TextXAlignment.Center,ZIndex=13},targetListPanel)
local targetListContent=new("ScrollingFrame",{Size=UDim2.new(1,-8,0,0),Position=UDim2.new(0,4,0,26),BackgroundTransparency=1,BorderSizePixel=0,CanvasSize=UDim2.new(0,0,0,0),ScrollBarThickness=2,ScrollBarImageColor3=T.red,ScrollingDirection=Enum.ScrollingDirection.Y,ZIndex=13},targetListPanel)
local targetListLayout=new("UIListLayout",{SortOrder=Enum.SortOrder.LayoutOrder,Padding=UDim.new(0,4)},targetListContent)
local function updateTargetPanelHeight()
  local h=targetListLayout.AbsoluteContentSize.Y targetListContent.CanvasSize=UDim2.new(0,0,0,h)
  local count=0 for _ in pairs(tracked)do count+=1 end
  if count==0 then
    noTargetsLbl.Visible=true targetListContent.Visible=false targetListContent.Size=UDim2.new(1,-8,0,0)
    targetListPanel.Size=UDim2.new(1,0,0,26+30+8)
  else
    noTargetsLbl.Visible=false targetListContent.Visible=true
    local sh=math.max(40,math.min(h,180))targetListContent.Size=UDim2.new(1,-8,0,sh)
    targetListPanel.Size=UDim2.new(1,0,0,26+sh+8)
  end
end
targetListLayout:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(updateTargetPanelHeight)updateTargetPanelHeight()

local setModeRef
local function makeCard(player)
  local card=new("Frame",{Size=UDim2.new(1,0,0,44),BackgroundColor3=T.card,BorderSizePixel=0,ZIndex=14},targetListContent)
  corner(card,6)local cst=stroke(card,T.border,1,0.5)
  local avatar=new("ImageLabel",{Size=UDim2.new(0,36,0,36),Position=UDim2.new(0,4,0.5,-18),BackgroundColor3=T.panel,BorderSizePixel=0,Image=fetchAvatar(player.UserId),ScaleType=Enum.ScaleType.Crop,ZIndex=15},card)
  corner(avatar,6)stroke(avatar,T.red,1,0.5)
  local nameLbl=new("TextLabel",{Size=UDim2.new(1,-100,0,14),Position=UDim2.new(0,46,0,4),BackgroundTransparency=1,Text=player.DisplayName,TextColor3=T.text,TextSize=11,Font=F.b,TextXAlignment=Enum.TextXAlignment.Left,TextTruncate=Enum.TextTruncate.AtEnd,ZIndex=15},card)
  local distLbl=new("TextLabel",{Size=UDim2.new(1,-100,0,10),Position=UDim2.new(0,46,0,20),BackgroundTransparency=1,Text="0m",TextColor3=T.dim,TextSize=9,Font=F.m,TextXAlignment=Enum.TextXAlignment.Left,ZIndex=15},card)
  local lockBtn=new("TextButton",{Size=UDim2.new(0,44,0,22),Position=UDim2.new(1,-48,0.5,-11),BackgroundColor3=T.redDim,Text="LOCK",TextColor3=T.text,TextSize=9,Font=F.b,AutoButtonColor=false,ZIndex=15},card)
  corner(lockBtn,5)
  local function onToggle()
    if CFG.lockedTarget==player.Character then CFG.lockedTarget=nil notify("Bỏ chọn: "..player.DisplayName)
    else CFG.lockedTarget=player.Character notify("Đã khóa: "..player.DisplayName)
      if not CFG.activeMode and setModeRef then setModeRef("360")end
    end
  end
  lockBtn.MouseButton1Click:Connect(onToggle)
  local hit=new("TextButton",{Size=UDim2.new(1,-44,1,0),BackgroundTransparency=1,Text="",ZIndex=16},card)
  hit.MouseButton1Click:Connect(onToggle)
  return{card=card,stroke=cst,avatar=avatar,name=nameLbl,dist=distLbl,lock=lockBtn,player=player}
end
local function updateCard(t,dist)
  t.dist.Text=string.format("%dm",math.floor(dist+0.5))
  if CFG.lockedTarget==t.player.Character then
    t.card.BackgroundColor3=T.redDim t.stroke.Color=T.red t.stroke.Transparency=0
    t.lock.Text="UNLOCK"t.lock.BackgroundColor3=T.red
  else
    t.card.BackgroundColor3=T.card t.stroke.Color=T.border t.stroke.Transparency=0.5
    t.lock.Text="LOCK"t.lock.BackgroundColor3=T.redDim
  end
end-- AIM CONTROL MOBILE - PART 2
local tabButtons,pages={},{}
local function createTabButton(text,idx,order)
  local btn=new("TextButton",{Size=UDim2.new(0.32,-4,1,0),BackgroundColor3=T.card,Text=text,TextColor3=T.dim,TextSize=11,Font=F.b,AutoButtonColor=false,LayoutOrder=order,ZIndex=12},tabBar)
  corner(btn,6)local st=stroke(btn,T.border,1,0.5)pressFX(btn)
  tabButtons[idx]={btn=btn,stroke=st}
  btn.MouseButton1Click:Connect(function()
    for i,t in pairs(tabButtons)do
      local on=(i==idx)
      t.btn.BackgroundColor3=on and T.redDim or T.card
      t.btn.TextColor3=on and T.text or T.dim
      t.stroke.Color=on and T.red or T.border
      t.stroke.Transparency=on and 0 or 0.5
    end
    for i,p in pairs(pages)do p.Visible=(i==idx)end
  end)
end

local function createToggle(parent,label,init,cb,color)
  color=color or T.red
  local card=new("Frame",{Size=UDim2.new(1,0,0,36),BackgroundColor3=T.card,BorderSizePixel=0,ZIndex=12},parent)
  corner(card,8)
  new("TextLabel",{Size=UDim2.new(1,-60,1,0),Position=UDim2.new(0,12,0,0),BackgroundTransparency=1,Text=label,TextColor3=T.text,TextSize=11,Font=F.m,TextXAlignment=Enum.TextXAlignment.Left,ZIndex=13},card)
  local track=new("Frame",{Size=UDim2.new(0,40,0,20),Position=UDim2.new(1,-50,0.5,-10),BackgroundColor3=init and color or T.border,BorderSizePixel=0,ZIndex=13},card)
  corner(track,10)
  local knob=new("Frame",{Size=UDim2.new(0,14,0,14),Position=init and UDim2.new(1,-18,0.5,-7)or UDim2.new(0,2,0.5,-7),BackgroundColor3=T.text,BorderSizePixel=0,ZIndex=14},track)
  corner(knob,7)
  local on=init
  local function set(v,anim)
    on=v local pos=v and UDim2.new(1,-18,0.5,-7)or UDim2.new(0,2,0.5,-7)
    local col=v and color or T.border
    if anim then
      TS:Create(knob,TweenInfo.new(0.18),{Position=pos}):Play()
      TS:Create(track,TweenInfo.new(0.18),{BackgroundColor3=col}):Play()
    else knob.Position=pos track.BackgroundColor3=col end
    cb(v)
  end
  local hit=new("TextButton",{Size=UDim2.new(1,0,1,0),BackgroundTransparency=1,Text="",ZIndex=15},card)
  hit.MouseButton1Click:Connect(function()set(not on,true)end)
  return set
end

local function createSlider(parent,label,min,max,init,cb,isInt)
  local box=new("Frame",{Size=UDim2.new(1,0,0,44),BackgroundColor3=T.card,BorderSizePixel=0,ZIndex=12},parent)
  corner(box,8)
  new("TextLabel",{Size=UDim2.new(0.65,0,0,14),Position=UDim2.new(0,12,0,6),BackgroundTransparency=1,Text=label,TextColor3=T.text,TextSize=11,Font=F.m,TextXAlignment=Enum.TextXAlignment.Left,ZIndex=13},box)
  local valLbl=new("TextLabel",{Size=UDim2.new(0.35,0,0,14),Position=UDim2.new(0.65,-12,0,6),BackgroundTransparency=1,Text=isInt and tostring(init)or string.format("%.2f",init),TextColor3=T.red,TextSize=11,Font=F.b,TextXAlignment=Enum.TextXAlignment.Right,ZIndex=13},box)
  local bar=new("Frame",{Size=UDim2.new(1,-24,0,5),Position=UDim2.new(0,12,0,28),BackgroundColor3=T.border,BorderSizePixel=0,ZIndex=13},box)corner(bar,3)
  local p0=(init-min)/(max-min)
  local fill=new("Frame",{Size=UDim2.new(p0,0,1,0),BackgroundColor3=T.red,BorderSizePixel=0,ZIndex=14},bar)corner(fill,3)
  local knob=new("Frame",{Size=UDim2.new(0,12,0,12),Position=UDim2.new(p0,0,0.5,0),AnchorPoint=Vector2.new(0.5,0.5),BackgroundColor3=T.text,BorderSizePixel=0,ZIndex=15},bar)
  corner(knob,6)stroke(knob,T.red,2)
  local hit=new("TextButton",{Size=UDim2.new(1,-24,0,24),Position=UDim2.new(0,12,0,16),BackgroundTransparency=1,Text="",ZIndex=16},box)
  local drag=false
  local function setVal(real)
    local a=math.clamp((real-min)/(max-min),0,1)
    fill.Size=UDim2.new(a,0,1,0)knob.Position=UDim2.new(a,0,0.5,0)
    local out=isInt and math.floor(real+0.5)or real
    valLbl.Text=isInt and tostring(out)or string.format("%.2f",out)
    cb(out)
  end
  hit.InputBegan:Connect(function(i)if i.UserInputType==Enum.UserInputType.MouseButton1 or i.UserInputType==Enum.UserInputType.Touch then drag=true end end)
  UIS.InputChanged:Connect(function(i)
    if not drag then return end
    if i.UserInputType~=Enum.UserInputType.MouseMovement and i.UserInputType~=Enum.UserInputType.Touch then return end
    local ap,as=bar.AbsolutePosition.X,bar.AbsoluteSize.X if as<1 then return end
    setVal(min+(max-min)*math.clamp((i.Position.X-ap)/as,0,1))
  end)
  UIS.InputEnded:Connect(function(i)if i.UserInputType==Enum.UserInputType.MouseButton1 or i.UserInputType==Enum.UserInputType.Touch then drag=false end end)
end

local function makePage()
  local p=new("Frame",{Size=UDim2.new(1,0,0,100),AutomaticSize=Enum.AutomaticSize.Y,BackgroundTransparency=1,Visible=false,ZIndex=11},content)
  new("UIListLayout",{SortOrder=Enum.SortOrder.LayoutOrder,Padding=UDim.new(0,6)},p)
  return p
end
pages[1]=makePage()pages[2]=makePage()pages[3]=makePage()
createTabButton("AIM 180°",1,1)createTabButton("AIM 360°",2,2)createTabButton("FOV",3,3)

local toggle180,toggle360,toggleFov
local function setMode(mode)
  local prev=CFG.activeMode CFG.activeMode=mode
  if mode and not aimState.active then startAim()end
  if not mode and aimState.active then stopAim()end
  if toggle180 then toggle180(mode=="180",false)end
  if toggle360 then toggle360(mode=="360",false)end
  if toggleFov then toggleFov(mode=="fov",false)end
  fovCircle.Visible=(mode=="fov")updateFovCircle()
  for _,d in pairs(tracked)do if d.card and d.card.Parent then d.card:Destroy()end end
  tracked={}updateTargetPanelHeight()
  if prev~=mode then
    if mode then notify("Chế độ: "..mode:upper().."°")else notify("Đã tắt Aim")end
  end
end
setModeRef=setMode

toggle180=createToggle(pages[1],"Bật AIM 180° (phía trước)",false,function(v)setMode(v and "180"or nil)end)
createSlider(pages[1],"Khoảng cách tối đa (m)",20,600,CFG.maxDist,function(v)CFG.maxDist=v end,true)
toggle360=createToggle(pages[2],"Bật AIM 360° (mọi hướng)",false,function(v)setMode(v and "360"or nil)end)
createSlider(pages[2],"Khoảng cách tối đa (m)",20,600,CFG.maxDist,function(v)CFG.maxDist=v end,true)
toggleFov=createToggle(pages[3],"Bật FOV Aim",false,function(v)setMode(v and "fov"or nil)end)
createSlider(pages[3],"Bán kính FOV (px)",40,400,CFG.fovRadius,function(v)CFG.fovRadius=v updateFovCircle()end,true)
createSlider(pages[3],"Khoảng cách tối đa (m)",20,600,CFG.maxDist,function(v)CFG.maxDist=v end,true)

tabButtons[1].btn.BackgroundColor3=T.redDim tabButtons[1].btn.TextColor3=T.text tabButtons[1].stroke.Color=T.red tabButtons[1].stroke.Transparency=0 pages[1].Visible=true

unlockBtn.MouseButton1Click:Connect(function()CFG.lockedTarget=nil notify("Đã bỏ chọn mục tiêu")end)

local scanAccum=0
local SCAN_INTERVAL=0.2
local function scanTargets()
  local lc=LP.Character local lhrp=lc and lc:FindFirstChild("HumanoidRootPart")if not lhrp then return end
  local lpos=lhrp.Position
  if CFG.lockedTarget and not isTargetValid(CFG.lockedTarget)then CFG.lockedTarget=nil end
  local valid={}local mode=CFG.activeMode
  for _,p in ipairs(Players:GetPlayers())do
    if p~=LP then
      local ch=p.Character
      if isTargetValid(ch)then
        local pos=getTargetPos(ch)
        if pos then
          local dist=(lpos-pos).Magnitude
          if dist<=CFG.maxDist then
            local ok=true
            if mode=="180"then ok=checkAim180(pos)elseif mode=="fov"then ok=checkFov(pos)end
            if ok then valid[p]={dist=dist,score=scoreTarget(pos,mode or "360")}end
          end
        end
      end
    end
  end
  for p,data in pairs(tracked)do
    if not valid[p]then
      notify("Mất mục tiêu: "..p.DisplayName)
      if data.card and data.card.Parent then data.card:Destroy()end
      tracked[p]=nil if CFG.lockedTarget==p.Character then CFG.lockedTarget=nil end
    end
  end
  for p,info in pairs(valid)do
    if not tracked[p]then tracked[p]=makeCard(p)notify("Phát hiện: "..p.DisplayName)end
    updateCard(tracked[p],info.dist)
  end
  local sorted={}for p,info in pairs(valid)do table.insert(sorted,{player=p,score=info.score})end
  table.sort(sorted,function(a,b)return a.score<b.score end)
  targetListHeader.Text=string.format("🎯 TARGETS (%d)",#sorted)
  local chosen=nil
  if CFG.lockedTarget and isTargetValid(CFG.lockedTarget)then chosen=CFG.lockedTarget
  elseif mode and #sorted>0 then chosen=sorted[1].player.Character end
  aimState.targetPos=chosen and getTargetPos(chosen)or nil
  if chosen then
    local tp=Players:GetPlayerFromCharacter(chosen)
    statusLbl.Text="🎯 "..(tp and tp.DisplayName or "Target")statusLbl.TextColor3=T.red
  else
    statusLbl.Text=mode and "Đang tìm..."or "Idle"statusLbl.TextColor3=T.dim
  end
  unlockBtn.Visible=CFG.lockedTarget~=nil
end
RunService.Heartbeat:Connect(function(dt)scanAccum+=dt if scanAccum>=SCAN_INTERVAL then scanAccum=0 pcall(scanTargets)end end)

local minimized=false
local EXP=UDim2.new(0,340,0,560)
local COL=UDim2.new(0,340,0,46)
minBtn.MouseButton1Click:Connect(function()
  minimized=not minimized
  if minimized then
    TS:Create(root,TweenInfo.new(0.2),{Size=COL}):Play()
    tabBar.Visible=false content.Visible=false footer.Visible=false minBtn.Text="+"
  else
    TS:Create(root,TweenInfo.new(0.2),{Size=EXP}):Play()
    tabBar.Visible=true content.Visible=true footer.Visible=true minBtn.Text="−"
  end
end)

local fab=new("TextButton",{Size=UDim2.new(0,46,0,46),Position=UDim2.new(1,-58,0.5,-23),BackgroundColor3=T.red,Text="AIM",TextColor3=T.text,TextSize=11,Font=F.b,AutoButtonColor=false,Visible=false,ZIndex=100},GUI)
corner(fab,23)stroke(fab,T.text,1.5,0.6)pressFX(fab)
closeBtn.MouseButton1Click:Connect(function()
  stopAim()CFG.activeMode=nil CFG.lockedTarget=nil
  if toggle180 then toggle180(false,false)end
  if toggle360 then toggle360(false,false)end
  if toggleFov then toggleFov(false,false)end
  fovCircle.Visible=false root.Visible=false fab.Visible=true
  for _,d in pairs(tracked)do if d.card and d.card.Parent then d.card:Destroy()end end
  tracked={}updateTargetPanelHeight()
end)
fab.MouseButton1Click:Connect(function()root.Visible=true fab.Visible=false end)

local dragging=false
local dragStart,frameStart=Vector2.new(),UDim2.new()
local DRAG_TH=5
local function inRect(pos,btn)local ap,as=btn.AbsolutePosition,btn.AbsoluteSize return pos.X>=ap.X and pos.X<=ap.X+as.X and pos.Y>=ap.Y and pos.Y<=ap.Y+as.Y end
header.InputBegan:Connect(function(input)
  if input.UserInputType~=Enum.UserInputType.MouseButton1 and input.UserInputType~=Enum.UserInputType.Touch then return end
  if inRect(input.Position,minBtn)or inRect(input.Position,closeBtn)then return end
  dragging=true dragStart=Vector2.new(input.Position.X,input.Position.Y)frameStart=root.Position
end)
UIS.InputChanged:Connect(function(input)
  if not dragging then return end
  if input.UserInputType~=Enum.UserInputType.MouseMovement and input.UserInputType~=Enum.UserInputType.Touch then return end
  local d=Vector2.new(input.Position.X,input.Position.Y)-dragStart
  if d.Magnitude>DRAG_TH then
    root.Position=UDim2.new(frameStart.X.Scale,frameStart.X.Offset+d.X,frameStart.Y.Scale,frameStart.Y.Offset+d.Y)
  end
end)
UIS.InputEnded:Connect(function(input)if input.UserInputType==Enum.UserInputType.MouseButton1 or input.UserInputType==Enum.UserInputType.Touch then dragging=false end end)

local function hookDeath(ch)
  local hum=ch:WaitForChild("Humanoid",5)if not hum then return end
  hum.Died:Connect(function()CFG.lockedTarget=nil if CFG.activeMode then setMode(nil)end end)
end
if LP.Character then hookDeath(LP.Character)end
LP.CharacterAdded:Connect(hookDeath)

task.spawn(function()for _,p in ipairs(Players:GetPlayers())do if p~=LP then task.spawn(function()fetchAvatar(p.UserId)end)end end end)
Players.PlayerAdded:Connect(function(p)if p~=LP then task.spawn(function()fetchAvatar(p.UserId)end)end end)
print("[AimControl] Loaded")