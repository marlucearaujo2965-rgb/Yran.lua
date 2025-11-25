-- YRAN BLOX MULTI-SCRIPT (Compactado)
local Players,RunService,UserInputService=game:GetService("Players"),game:GetService("RunService"),game:GetService("UserInputService")
local player=Players.LocalPlayer
-- LOADING
do
 local g=Instance.new("ScreenGui",game.CoreGui)
 g.IgnoreGuiInset=true
 local f=Instance.new("Frame",g)
 f.Size=UDim2.new(1,0,1,0)
 f.BackgroundColor3=Color3.new(0,0,0)
 local t=Instance.new("TextLabel",f)
 t.Size=UDim2.new(1,0,1,0)
 t.BackgroundTransparency=1
 t.TextColor3=Color3.new(1,1,1)
 t.Font=Enum.Font.GothamBold
 t.TextScaled=true
 for i=1,100 do t.Text="Carregando... "..i.."%"
  task.wait(0.02)
 end
 g:Destroy()
end

-- GUI PRINCIPAL
local gui=Instance.new("ScreenGui",game.CoreGui)
gui.ResetOnSpawn=false
local function newBtn(p,s,t)
 local b=Instance.new("TextButton",p)
 b.Size=s b.Position=t
 b.Text="" b.TextScaled=true b.Font=Enum.Font.GothamBlack
 b.TextColor3=Color3.new(1,1,1)
 b.BackgroundColor3=Color3.fromRGB(30,30,30)
 Instance.new("UICorner",b).CornerRadius=UDim.new(1,0)
 local st=Instance.new("UIStroke",b)
 st.Thickness=3
 return b,st
end
local openBtn,rgbStrokeBtn=newBtn(gui,UDim2.new(0,70,0,70),UDim2.new(0.05,0,0.4,0))
openBtn.Text="YR"
local menu=Instance.new("Frame",gui)
menu.Size=UDim2.new(0,260,0,360)
menu.Position=UDim2.new(0.14,0,0.3,0)
menu.BackgroundColor3=Color3.fromRGB(20,20,20)
menu.Visible=false
Instance.new("UICorner",menu)
local rgbStrokeMenu=Instance.new("UIStroke",menu)
rgbStrokeMenu.Thickness=2

-- RGB ANIMATION
task.spawn(function()
 while true do
  for i=0,255 do local c=Color3.fromRGB(i,0,255-i) rgbStrokeBtn.Color=c rgbStrokeMenu.Color=c task.wait() end
  for i=0,255 do local c=Color3.fromRGB(255-i,i,0) rgbStrokeBtn.Color=c rgbStrokeMenu.Color=c task.wait() end
  for i=0,255 do local c=Color3.fromRGB(0,255-i,i) rgbStrokeBtn.Color=c rgbStrokeMenu.Color=c task.wait() end
 end
end)

-- MENU BUTTONS
local function createMenuBtn(name,y)
 local b=Instance.new("TextButton",menu)
 b.Size=UDim2.new(1,-20,0,38)
 b.Position=UDim2.new(0,10,0,10+y*45)
 b.Text=name
 b.TextScaled=true b.Font=Enum.Font.GothamBold
 b.BackgroundColor3=Color3.fromRGB(40,40,40)
 b.TextColor3=Color3.new(1,1,1)
 Instance.new("UICorner",b)
 return b
end

local btnSalvar,btnTP,btnJump,btnGod,btnXray,btnEsp,btnNoClip=
 createMenuBtn("Salvar local",0),
 createMenuBtn("Teleportar",1),
 createMenuBtn("Infinite Jump",2),
 createMenuBtn("Godmode",3),
 createMenuBtn("X-Ray Brilho",4),
 createMenuBtn("ESP Jogadores",5),
 createMenuBtn("NoClip",6)

-- SALVAR / TELEPORTAR
local savedPos
btnSalvar.MouseButton1Click:Connect(function()
 local c=player.Character or player.CharacterAdded:Wait()
 savedPos=c.HumanoidRootPart.CFrame
end)
btnTP.MouseButton1Click:Connect(function()
 if savedPos then (player.Character or player.CharacterAdded:Wait()).HumanoidRootPart.CFrame=savedPos end
end)

-- INFINITE JUMP
local jumpOn=false
btnJump.MouseButton1Click:Connect(function()
 jumpOn=not jumpOn
 btnJump.Text=jumpOn and "Infinite Jump: ON" or "Infinite Jump"
end)
UserInputService.JumpRequest:Connect(function()
 if jumpOn then
  local h=player.Character and player.Character:FindFirstChildWhichIsA("Humanoid")
  if h then h:ChangeState(Enum.HumanoidStateType.Jumping) end
 end
end)

-- GODMODE
local godMode=false
local function toggleGodMode(c)
 local ff=c:FindFirstChildOfClass("ForceField")
 if godMode then
  if not ff then ff=Instance.new("ForceField") ff.Visible=false ff.Parent=c end
 else if ff then ff:Destroy() end
 end
end
btnGod.MouseButton1Click:Connect(function()
 godMode=not godMode
 btnGod.Text=godMode and "Godmode ON" or "Godmode VOID"
 toggleGodMode(player.Character)
end)
player.CharacterAdded:Connect(toggleGodMode)
if player.Character then toggleGodMode(player.Character) end

-- XRAY
local xr=false
btnXray.MouseButton1Click:Connect(function()
 xr=not xr
 btnXray.Text=xr and "X-Ray: ON" or "X-Ray Brilho"
 for _,v in ipairs(workspace:GetDescendants()) do if v:IsA("BasePart") then v.LocalTransparencyModifier=xr and 0.7 or 0 end end
end)

-- ESP
local esp=false
local espObjs={}
local function createESP(c)
 local h=c:FindFirstChild("Head")
 if not h then return end
 local p=Players:GetPlayerFromCharacter(c)
 if not p then return end
 local hi=Instance.new("Highlight",c)
 hi.Adornee=c hi.FillColor=Color3.fromRGB(255,0,0) hi.OutlineColor=Color3.fromRGB(255,0,0)
 local b=Instance.new("BillboardGui",h)
 b.Adornee=h b.Size=UDim2.new(0,100,0,40) b.AlwaysOnTop=true
 local t=Instance.new("TextLabel",b)
 t.Size=UDim2.new(1,0,1,0) t.BackgroundTransparency=1 t.TextColor3=Color3.new(1,0,0)
 t.TextStrokeTransparency=0.5 t.TextScaled=true t.Text=p.Name
 espObjs[p.Name]={hi=hi,billboard=b}
end
local function removeESP() for _,v in pairs(espObjs) do if v.hi then v.hi:Destroy() end if v.billboard then v.billboard:Destroy() end end espObjs={} end
btnEsp.MouseButton1Click:Connect(function()
 esp=not esp btnEsp.Text=esp and "ESP Jogadores ON" or "ESP Jogadores" removeESP()
 if esp then
  for _,p in pairs(Players:GetPlayers()) do if p~=player and p.Character then createESP(p.Character) end end
  Players.PlayerAdded:Connect(function(p) p.CharacterAdded:Connect(function(c) if esp then createESP(c) end end) end)
  for _,p in pairs(Players:GetPlayers()) do p.CharacterAdded:Connect(function(c) if esp then createESP(c) end end) end
 end
end)

-- NOCLIP
local noclip=false
local function toggleNoclip()
 noclip=not noclip
 btnNoClip.Text=noclip and "NoClip: ON" or "NoClip"
 local c=player.Character
 if c then
  local h=c:FindFirstChildWhichIsA("Humanoid")
  if h then h:ChangeState(noclip and Enum.HumanoidStateType.Physics or Enum.HumanoidStateType.GettingUp) end
 end
end
btnNoClip.MouseButton1Click:Connect(toggleNoclip)
RunService.Stepped:Connect(function()
 local c=player.Character
 if c then for _,p in pairs(c:GetChildren()) do if p:IsA("BasePart") then p.CanCollide=not noclip end end end
end)
player.CharacterAdded:Connect(function() wait(1) if noclip then toggleNoclip() end end)

-- ABRIR MENU
openBtn.MouseButton1Click:Connect(function() menu.Visible=not menu.Visible end)

-- DRAG
local function drag(f)
 local d,i,s
 local m=UserInputService
 local function u(input)
  local delta=input.Position-s
  f.Position=UDim2.new(i.X.Scale,i.X.Offset+delta.X,i.Y.Scale,i.Y.Offset+delta.Y)
 end
 f.InputBegan:Connect(function(input)
  if input.UserInputType==Enum.UserInputType.MouseButton1 or input.UserInputType==Enum.UserInputType.Touch then
   d=true s=input.Position i=f.Position
   input.Changed:Connect(function() if input.UserInputState==Enum.UserInputState.End then d=false end end)
  end
 end)
 f.InputChanged:Connect(function(input) if input.UserInputType==Enum.UserInputType.MouseMovement or input.UserInputType==Enum.UserInputType.Touch then d=input end end)
 m.InputChanged:Connect(function(input) if input==d then u(input) end end)
end
drag(menu) drag(openBtn)
