-- Lzy hub - Blox Fruits (NO KEY)
-- UI gaya Pastefy Chop Tree (UI saja), fitur Blox Fruits dibuat sendiri dan dirapikan.
local Players=game:GetService("Players")
local ReplicatedStorage=game:GetService("ReplicatedStorage")
local RunService=game:GetService("RunService")
local TeleportService=game:GetService("TeleportService")
local UserInputService=game:GetService("UserInputService")
local VirtualUser=game:GetService("VirtualUser")
local CoreGui=game:GetService("CoreGui")
local LocalPlayer=Players.LocalPlayer

local Flags={AutoFarm=false,KillAura=true,BringMob=true,FarmDistance=8,WalkSpeed=16,JumpPower=50,NoClip=false,Fly=false,FlySpeed=60,AntiAFK=false,ESP=false}
local Status="Quest: -"
local Quests={
{Level=0,Quest="BanditQuest1",Index=1,Mob="Bandit"},
{Level=10,Quest="JungleQuest",Index=1,Mob="Monkey"},
{Level=15,Quest="JungleQuest",Index=2,Mob="Gorilla"},
{Level=20,Quest="JungleQuest",Index=3,Mob="The Gorilla King"},
{Level=30,Quest="BuggyQuest1",Index=1,Mob="Pirate"},
{Level=40,Quest="BuggyQuest1",Index=2,Mob="Brute"},
{Level=55,Quest="BuggyQuest1",Index=3,Mob="Bobby"},
{Level=60,Quest="DesertQuest",Index=1,Mob="Desert Bandit"},
{Level=75,Quest="DesertQuest",Index=2,Mob="Desert Officer"},
{Level=90,Quest="SnowQuest",Index=1,Mob="Snow Bandit"},
{Level=100,Quest="SnowQuest",Index=2,Mob="Snowman"},
{Level=105,Quest="SnowQuest",Index=3,Mob="Yeti"},
{Level=120,Quest="MarineQuest2",Index=1,Mob="Chief Petty Officer"},
{Level=130,Quest="MarineQuest2",Index=2,Mob="Vice Admiral"},
{Level=150,Quest="SkyQuest",Index=1,Mob="Sky Bandit"},
{Level=175,Quest="SkyQuest",Index=2,Mob="Dark Master"},
{Level=190,Quest="PrisonerQuest",Index=1,Mob="Prisoner"},
{Level=210,Quest="PrisonerQuest",Index=2,Mob="Dangerous Prisoner"},
{Level=220,Quest="ImpelQuest",Index=1,Mob="Warden"},
{Level=230,Quest="ImpelQuest",Index=2,Mob="Chief Warden"},
{Level=240,Quest="ImpelQuest",Index=3,Mob="Swan"},
{Level=250,Quest="ColosseumQuest",Index=1,Mob="Toga Warrior"},
{Level=275,Quest="ColosseumQuest",Index=2,Mob="Gladiator"},
{Level=300,Quest="MagmaQuest",Index=1,Mob="Military Soldier"},
{Level=325,Quest="MagmaQuest",Index=2,Mob="Military Spy"},
{Level=350,Quest="MagmaQuest",Index=3,Mob="Magma Admiral"},
{Level=375,Quest="FishmanQuest",Index=1,Mob="Fishman Warrior"},
{Level=400,Quest="FishmanQuest",Index=2,Mob="Fishman Commando"},
{Level=425,Quest="FishmanQuest",Index=3,Mob="Fishman Lord"},
{Level=450,Quest="SkyExp1Quest",Index=1,Mob="God's Guard"},
{Level=475,Quest="SkyExp1Quest",Index=2,Mob="Shanda"},
{Level=500,Quest="SkyExp1Quest",Index=3,Mob="Wysper"},
{Level=525,Quest="SkyExp2Quest",Index=1,Mob="Royal Squad"},
{Level=550,Quest="SkyExp2Quest",Index=2,Mob="Royal Soldier"},
{Level=575,Quest="SkyExp2Quest",Index=3,Mob="Thunder God"},
{Level=625,Quest="FountainQuest",Index=1,Mob="Galley Pirate"},
{Level=650,Quest="FountainQuest",Index=2,Mob="Galley Captain"},
{Level=675,Quest="FountainQuest",Index=3,Mob="Cyborg"},
{Level=700,Quest="Area1Quest",Index=1,Mob="Raider"},
{Level=725,Quest="Area1Quest",Index=2,Mob="Mercenary"},
{Level=750,Quest="Area1Quest",Index=3,Mob="Diamond"},
{Level=775,Quest="Area2Quest",Index=1,Mob="Swan Pirate"},
{Level=800,Quest="Area2Quest",Index=2,Mob="Factory Staff"},
{Level=850,Quest="Area2Quest",Index=3,Mob="Jeremy"},
{Level=875,Quest="MarineQuest3",Index=1,Mob="Marine Lieutenant"},
{Level=900,Quest="MarineQuest3",Index=2,Mob="Marine Captain"},
{Level=925,Quest="MarineQuest3",Index=3,Mob="Fajita"},
{Level=950,Quest="ZombieQuest",Index=1,Mob="Zombie"},
{Level=975,Quest="ZombieQuest",Index=2,Mob="Vampire"},
{Level=1000,Quest="SnowMountainQuest",Index=1,Mob="Snow Trooper"},
{Level=1050,Quest="SnowMountainQuest",Index=2,Mob="Winter Warrior"},
{Level=1100,Quest="IceSideQuest",Index=1,Mob="Lab Subordinate"},
{Level=1125,Quest="IceSideQuest",Index=2,Mob="Horned Warrior"},
{Level=1150,Quest="IceSideQuest",Index=3,Mob="Smoke Admiral"},
{Level=1175,Quest="FireSideQuest",Index=1,Mob="Magma Ninja"},
{Level=1200,Quest="FireSideQuest",Index=2,Mob="Lava Pirate"},
{Level=1250,Quest="ShipQuest1",Index=1,Mob="Ship Deckhand"},
{Level=1275,Quest="ShipQuest1",Index=2,Mob="Ship Engineer"},
{Level=1300,Quest="ShipQuest2",Index=1,Mob="Ship Steward"},
{Level=1325,Quest="ShipQuest2",Index=2,Mob="Ship Officer"},
{Level=1350,Quest="FrostQuest",Index=1,Mob="Arctic Warrior"},
{Level=1375,Quest="FrostQuest",Index=2,Mob="Snow Lurker"},
{Level=1400,Quest="FrostQuest",Index=3,Mob="Awakened Ice Admiral"},
{Level=1425,Quest="ForgottenQuest",Index=1,Mob="Sea Soldier"},
{Level=1450,Quest="ForgottenQuest",Index=2,Mob="Water Fighter"},
{Level=1475,Quest="ForgottenQuest",Index=3,Mob="Tide Keeper"},
{Level=1500,Quest="PiratePortQuest",Index=1,Mob="Pirate Millionaire"},
{Level=1525,Quest="PiratePortQuest",Index=2,Mob="Pistol Billionaire"},
{Level=1550,Quest="PiratePortQuest",Index=3,Mob="Stone"},
{Level=1575,Quest="DragonCrewQuest",Index=1,Mob="Dragon Crew Warrior"},
{Level=1600,Quest="DragonCrewQuest",Index=2,Mob="Dragon Crew Archer"},
{Level=1625,Quest="VenomCrewQuest",Index=1,Mob="Hydra Enforcer"},
{Level=1650,Quest="VenomCrewQuest",Index=2,Mob="Venomous Assailant"},
{Level=1675,Quest="VenomCrewQuest",Index=3,Mob="Hydra Leader"},
{Level=1975,Quest="HauntedQuest1",Index=1,Mob="Reborn Skeleton"},
{Level=2000,Quest="HauntedQuest1",Index=2,Mob="Living Zombie"},
{Level=2025,Quest="HauntedQuest2",Index=1,Mob="Demonic Soul"},
{Level=2050,Quest="HauntedQuest2",Index=2,Mob="Posessed Mummy"},
{Level=2075,Quest="NutsIslandQuest",Index=1,Mob="Peanut Scout"},
{Level=2100,Quest="NutsIslandQuest",Index=2,Mob="Peanut President"},
{Level=2125,Quest="IceCreamIslandQuest",Index=1,Mob="Ice Cream Chef"},
{Level=2150,Quest="IceCreamIslandQuest",Index=2,Mob="Ice Cream Commander"},
{Level=2175,Quest="IceCreamIslandQuest",Index=3,Mob="Cake Queen"},
{Level=2200,Quest="CakeQuest1",Index=1,Mob="Cookie Crafter"},
{Level=2225,Quest="CakeQuest1",Index=2,Mob="Cake Guard"},
{Level=2250,Quest="CakeQuest2",Index=1,Mob="Baking Staff"},
{Level=2275,Quest="CakeQuest2",Index=2,Mob="Head Baker"},
{Level=2300,Quest="ChocQuest1",Index=1,Mob="Cocoa Warrior"},
{Level=2325,Quest="ChocQuest1",Index=2,Mob="Chocolate Bar Battler"},
{Level=2400,Quest="CandyQuest1",Index=1,Mob="Candy Pirate"},
{Level=2425,Quest="CandyQuest1",Index=2,Mob="Snow Demon"},
{Level=2450,Quest="TikiQuest1",Index=1,Mob="Isle Outlaw"},
{Level=2475,Quest="TikiQuest1",Index=2,Mob="Island Boy"},
{Level=2500,Quest="TikiQuest2",Index=1,Mob="Sun-kissed Warrior"},
{Level=2525,Quest="TikiQuest2",Index=2,Mob="Isle Champion"},
{Level=2550,Quest="TikiQuest3",Index=1,Mob="Serpent Hunter"},
{Level=2575,Quest="TikiQuest3",Index=2,Mob="Skull Slayer"},
}
local NPCs={
["Area1Quest"]="Area 1 Quest Giver",
["Area2Quest"]="Area 2 Quest Giver",
["BanditQuest1"]="Bandit Quest Giver",
["BuggyQuest1"]="Pirate Adventurer",
["CakeQuest1"]="Cake Quest Giver 1",
["CakeQuest2"]="Cake Quest Giver 2",
["CandyQuest1"]="Candy Cane Quest Giver",
["ChocQuest1"]="Chocolate Quest Giver 1",
["ChocQuest2"]="Chocolate Quest Giver 2",
["ColosseumQuest"]="Colosseum Quest Giver",
["DesertQuest"]="Desert Adventurer",
["DragonCrewQuest"]="Dragon Crew Quest Giver",
["FireSideQuest"]="Fire Quest Giver",
["FishmanQuest"]="King Neptune",
["ForgottenQuest"]="Forgotten Quest Giver",
["FountainQuest"]="Freezeburg Quest Giver",
["FrostQuest"]="Frost Quest Giver",
["HauntedQuest1"]="Haunted Castle Quest Giver 1",
["HauntedQuest2"]="Haunted Castle Quest Giver 2",
["IceCreamIslandQuest"]="Ice Cream Quest Giver",
["IceSideQuest"]="Ice Quest Giver",
["ImpelQuest"]="Head Jailer",
["JungleQuest"]="Adventurer",
["MagmaQuest"]="The Mayor",
["MarineQuest"]="Marine Leader",
["MarineQuest2"]="Marine",
["MarineQuest3"]="Marine Quest Giver",
["NutsIslandQuest"]="Peanut Quest Giver",
["PiratePortQuest"]="Pirate Port Quest Giver",
["PrisonerQuest"]="Jail Keeper",
["ShipQuest1"]="Rear Crew Quest Giver",
["ShipQuest2"]="Front Crew Quest Giver",
["SkyExp1Quest"]="Mole",
["SkyExp2Quest"]="Sky Quest Giver 2",
["SkyQuest"]="Sky Adventurer",
["SnowMountainQuest"]="Snow Quest Giver",
["SnowQuest"]="Villager",
["TikiQuest1"]="Tiki Quest Giver 1",
["TikiQuest2"]="Tiki Quest Giver 2",
["TikiQuest3"]="Tiki Quest Giver 3",
["VenomCrewQuest"]="Hydra Town Quest Giver",
["ZombieQuest"]="Graveyard Quest Giver",
}
local Codes={"LIGHTNINGABUSE","1LOSTADMIN ","ADMINFIGHT","NOMOREHACK","BANEXPLOIT","krazydares","TRIPLEABUSE","24NOADMIN","REWARDFUN","Chandler","NEWTROLL","KITT_RESET","Sub2CaptainMaui","kittgaming","Sub2Fer999","Enyu_is_Pro","Magicbus","JCWK","Starcodeheo","Bluxxy","fudd10_v2","SUB2GAMERROBOT_EXP1","Sub2NoobMaster123","Sub2UncleKizaru","Sub2Daigrock","Axiore","TantaiGaming","StrawHatMaine","Sub2OfficialNoobie","Fudd10","Bignews","TheGreatAce","SECRET_ADMIN","SUB2GAMERROBOT_RESET1","SUB2OFFICIALNOOBIE","AXIORE","BIGNEWS","BLUXXY","CHANDLER","ENYU_IS_PRO","FUDD10","FUDD10_V2","KITTGAMING","MAGICBUS","STARCODEHEO","STRAWHATMAINE","SUB2CAPTAINMAUI","SUB2DAIGROCK","SUB2FER999","SUB2NOOBMASTER123","SUB2UNCLEKIZARU","TANTAIGAMING","THEGREATACE"}

local function Char() return LocalPlayer.Character end
local function Root() local c=Char() return c and c:FindFirstChild("HumanoidRootPart") end
local function Hum() local c=Char() return c and c:FindFirstChildOfClass("Humanoid") end
local function CommF() local r=ReplicatedStorage:FindFirstChild("Remotes") return r and r:FindFirstChild("CommF_") end
local function Level() local d=LocalPlayer:FindFirstChild("Data") local l=d and d:FindFirstChild("Level") return l and l.Value or 1 end
local function CurrentQuest()
 local lv=Level() local best=nil
 for _,q in ipairs(Quests) do if q.Level<=lv and (not best or q.Level>best.Level) then best=q end end
 return best
end
local function HasQuest()
 local gui=LocalPlayer:FindFirstChild("PlayerGui") if not gui then return false end
 for _,o in ipairs(gui:GetDescendants()) do
  if o:IsA("TextLabel") and o.Visible and o.Text and o.Text:find("%(%d+/%d+%)") then return true end
 end
 return false
end
local lastTake=0
local function TakeQuest()
 local q=CurrentQuest() if not q then return end
 Status="Ambil quest: "..q.Mob
 local npcName=NPCs[q.Quest]
 local folder=workspace:FindFirstChild("NPCs")
 local npc=folder and npcName and folder:FindFirstChild(npcName)
 local nr=npc and (npc:FindFirstChild("HumanoidRootPart") or npc:FindFirstChildWhichIsA("BasePart",true))
 local root=Root()
 if root and nr then root.CFrame=nr.CFrame*CFrame.new(0,3,3) root.AssemblyLinearVelocity=Vector3.zero task.wait(0.4) end
 local remote=CommF()
 if remote then pcall(function() remote:InvokeServer("StartQuest",q.Quest,q.Index) end) end
 lastTake=tick() task.wait(0.4)
end
local function Equip()
 local c,h=Char(),Hum() if not c or not h then return end
 if c:FindFirstChildOfClass("Tool") then return end
 local tool=LocalPlayer.Backpack:FindFirstChildOfClass("Tool")
 if tool then h:EquipTool(tool) end
end
local function FindMob()
 local q=CurrentQuest() if not q then return nil end
 Status="Quest: "..q.Mob.." (Lv "..Level()..")"
 local root=Root() if not root then return nil end
 local best,bd=nil,math.huge
 local function check(mob)
  if not mob:IsA("Model") then return end
  local hrp=mob:FindFirstChild("HumanoidRootPart") local h=mob:FindFirstChildOfClass("Humanoid")
  if hrp and h and h.Health>0 and (mob.Name:find(q.Mob,1,true) or (h.DisplayName and h.DisplayName:find(q.Mob,1,true))) then
   local dist=(hrp.Position-root.Position).Magnitude
   if dist<bd then best,bd=mob,dist end
  end
 end
 local enemies=workspace:FindFirstChild("Enemies")
 if enemies then for _,m in ipairs(enemies:GetChildren()) do check(m) end end
 if not best then for _,o in ipairs(workspace:GetDescendants()) do check(o) end end
 return best
end
local function Attack()
 Equip()
 local tool=Char() and Char():FindFirstChildOfClass("Tool")
 if tool then pcall(function() tool:Activate() end) end
 pcall(function() VirtualUser:CaptureController() VirtualUser:ClickButton1(Vector2.new(0,0)) end)
end
local function KillAura()
 if not Flags.KillAura then return end
 local root=Root() local enemies=workspace:FindFirstChild("Enemies")
 if not root or not enemies then return end
 pcall(function() if sethiddenproperty then sethiddenproperty(LocalPlayer,"SimulationRadius",math.huge) end end)
 if Flags.BringMob then
  for _,mob in ipairs(enemies:GetChildren()) do
   local hrp=mob:FindFirstChild("HumanoidRootPart") local h=mob:FindFirstChildOfClass("Humanoid")
   if hrp and h and h.Health>0 and (hrp.Position-root.Position).Magnitude<=70 then
    pcall(function() hrp.CanCollide=false hrp.CFrame=root.CFrame*CFrame.new(0,-Flags.FarmDistance,-3) hrp.AssemblyLinearVelocity=Vector3.zero end)
   end
  end
 end
 Attack()
end

task.spawn(function()
 local remote=CommF() if remote then pcall(function() remote:InvokeServer("SetTeam","Pirates") end) end
end)
task.spawn(function()
 while true do
  task.wait(0.12)
  if Flags.AutoFarm then
   if not HasQuest() and tick()-lastTake>6 then TakeQuest() end
   local root,mob=Root(),FindMob()
   if root and mob then
    local hrp=mob:FindFirstChild("HumanoidRootPart")
    if hrp then
     root.CFrame=hrp.CFrame*CFrame.new(0,Flags.FarmDistance,0)*CFrame.Angles(math.rad(-90),0,0)
     root.AssemblyLinearVelocity=Vector3.zero
     KillAura()
    end
   elseif root then
    Status="Cari musuh quest..."
    local q=CurrentQuest() local npcName=q and NPCs[q.Quest]
    local folder=workspace:FindFirstChild("NPCs") local npc=folder and npcName and folder:FindFirstChild(npcName)
    local nr=npc and (npc:FindFirstChild("HumanoidRootPart") or npc:FindFirstChildWhichIsA("BasePart",true))
    if nr then
     local step=math.floor(tick()/2)%8
     local offs={{140,0},{-140,0},{0,140},{0,-140},{200,200},{-200,200},{200,-200},{-200,-200}}
     local o=offs[step+1]
     root.CFrame=nr.CFrame*CFrame.new(o[1],40,o[2]) root.AssemblyLinearVelocity=Vector3.zero
    end
   end
  end
 end
end)
RunService.Stepped:Connect(function()
 local h,root,c=Hum(),Root(),Char()
 if h then h.WalkSpeed=Flags.WalkSpeed h.JumpPower=Flags.JumpPower end
 if Flags.NoClip and c then for _,p in ipairs(c:GetDescendants()) do if p:IsA("BasePart") then p.CanCollide=false end end end
 if Flags.Fly and root and h then root.AssemblyLinearVelocity=h.MoveDirection*Flags.FlySpeed end
end)
LocalPlayer.Idled:Connect(function() if Flags.AntiAFK then pcall(function() VirtualUser:CaptureController() VirtualUser:ClickButton2(Vector2.new(0,0)) end) end end)

-- ESP sederhana
task.spawn(function()
 while true do
  task.wait(1)
  local enemies=workspace:FindFirstChild("Enemies")
  if enemies then
   for _,mob in ipairs(enemies:GetChildren()) do
    local hrp=mob:FindFirstChild("HumanoidRootPart")
    if hrp then
     local hl=hrp:FindFirstChild("LzyESP")
     if Flags.ESP and not hl then
      hl=Instance.new("BillboardGui") hl.Name="LzyESP" hl.Size=UDim2.new(0,120,0,24) hl.AlwaysOnTop=true hl.Parent=hrp
      local t=Instance.new("TextLabel") t.Size=UDim2.new(1,0,1,0) t.BackgroundTransparency=1 t.Text=mob.Name t.TextColor3=Color3.fromRGB(255,80,80) t.Font=Enum.Font.GothamBold t.TextSize=12 t.Parent=hl
     elseif not Flags.ESP and hl then hl:Destroy() end
    end
   end
  end
 end
end)

-- ================= UI hitam gaya Chop Tree =================
local parent=(gethui and gethui()) or CoreGui
local old=parent:FindFirstChild("LzyHubBloxFruits") if old then old:Destroy() end
local Gui=Instance.new("ScreenGui") Gui.Name="LzyHubBloxFruits" Gui.ResetOnSpawn=false Gui.Parent=parent
local function corner(p,r) local c=Instance.new("UICorner") c.CornerRadius=UDim.new(0,r or 8) c.Parent=p end
local function stroke(p) local s=Instance.new("UIStroke") s.Color=Color3.fromRGB(45,45,55) s.Thickness=1 s.Parent=p end
local function label(p,text,size,pos,ts,bold,color)
 local l=Instance.new("TextLabel") l.BackgroundTransparency=1 l.Size=size l.Position=pos l.Text=text l.TextSize=ts or 14
 l.Font=bold and Enum.Font.GothamBold or Enum.Font.Gotham l.TextColor3=color or Color3.fromRGB(235,235,240)
 l.TextXAlignment=Enum.TextXAlignment.Left l.Parent=p return l
end
local Main=Instance.new("Frame") Main.Size=UDim2.new(0,640,0,430) Main.Position=UDim2.new(0.5,-320,0.5,-215)
Main.BackgroundColor3=Color3.fromRGB(5,5,8) Main.BorderSizePixel=0 Main.Active=true Main.Parent=Gui corner(Main,12) stroke(Main)
local Top=Instance.new("Frame") Top.Size=UDim2.new(1,0,0,54) Top.BackgroundColor3=Color3.fromRGB(5,5,8) Top.BorderSizePixel=0 Top.Parent=Main corner(Top,12)
label(Top,"Lzy hub - Blox Fruits",UDim2.new(0,280,0,24),UDim2.new(0,16,0,6),17,true)
label(Top,"No Key",UDim2.new(0,160,0,18),UDim2.new(0,16,0,30),12,false,Color3.fromRGB(150,150,165))
local LangPill=Instance.new("Frame") LangPill.Size=UDim2.new(0,64,0,26) LangPill.Position=UDim2.new(1,-372,0,14) LangPill.BackgroundColor3=Color3.fromRGB(12,12,16) LangPill.BorderSizePixel=0 LangPill.Parent=Top corner(LangPill,13) stroke(LangPill)
label(LangPill,"🌐 EN",UDim2.new(1,0,1,0),UDim2.new(0,10,0,0),12,true)
local Pill=Instance.new("Frame") Pill.Size=UDim2.new(0,200,0,26) Pill.Position=UDim2.new(1,-300,0,14) Pill.BackgroundColor3=Color3.fromRGB(12,12,16) Pill.BorderSizePixel=0 Pill.Parent=Top corner(Pill,8) stroke(Pill)
local StatusLabel=label(Pill,"● Quest: -",UDim2.new(1,-12,1,0),UDim2.new(0,8,0,0),11,false,Color3.fromRGB(190,255,190))
task.spawn(function() while Gui.Parent do StatusLabel.Text="● "..Status task.wait(0.5) end end)
local function topBtn(text,x)
 local b=Instance.new("TextButton") b.Size=UDim2.new(0,34,0,34) b.Position=UDim2.new(1,x,0,10) b.BackgroundColor3=Color3.fromRGB(22,22,28)
 b.Text=text b.TextColor3=Color3.new(1,1,1) b.Font=Enum.Font.GothamBold b.TextSize=15 b.Parent=Top corner(b,8) return b
end
local MinBtn=topBtn("-",-84) local CloseBtn=topBtn("X",-44)
local OpenBtn=Instance.new("TextButton") OpenBtn.Size=UDim2.new(0,54,0,54) OpenBtn.Position=UDim2.new(0,16,0.5,-27)
OpenBtn.BackgroundColor3=Color3.fromRGB(10,10,14) OpenBtn.Text="Lzy" OpenBtn.TextColor3=Color3.new(1,1,1)
OpenBtn.Font=Enum.Font.GothamBold OpenBtn.TextSize=15 OpenBtn.Visible=false OpenBtn.Parent=Gui corner(OpenBtn,27) stroke(OpenBtn)
MinBtn.MouseButton1Click:Connect(function() Main.Visible=false OpenBtn.Visible=true end)
OpenBtn.MouseButton1Click:Connect(function() Main.Visible=true OpenBtn.Visible=false end)
CloseBtn.MouseButton1Click:Connect(function() Gui:Destroy() end)
do
 local drag,start,startPos=false,nil,nil
 Top.InputBegan:Connect(function(i) if i.UserInputType==Enum.UserInputType.MouseButton1 or i.UserInputType==Enum.UserInputType.Touch then drag=true start=i.Position startPos=Main.Position end end)
 UserInputService.InputChanged:Connect(function(i) if drag and (i.UserInputType==Enum.UserInputType.MouseMovement or i.UserInputType==Enum.UserInputType.Touch) then local d=i.Position-start Main.Position=UDim2.new(startPos.X.Scale,startPos.X.Offset+d.X,startPos.Y.Scale,startPos.Y.Offset+d.Y) end end)
 UserInputService.InputEnded:Connect(function(i) if i.UserInputType==Enum.UserInputType.MouseButton1 or i.UserInputType==Enum.UserInputType.Touch then drag=false end end)
end
label(Main,"Collapse <",UDim2.new(0,150,0,18),UDim2.new(0,10,0,58),11,false,Color3.fromRGB(150,150,165)).TextXAlignment=Enum.TextXAlignment.Right
local TabList=Instance.new("Frame") TabList.Size=UDim2.new(0,150,1,-144) TabList.Position=UDim2.new(0,10,0,82) TabList.BackgroundTransparency=1 TabList.Parent=Main
local tl=Instance.new("UIListLayout") tl.Padding=UDim.new(0,6) tl.Parent=TabList
local Profile=Instance.new("Frame") Profile.Size=UDim2.new(0,150,0,38) Profile.Position=UDim2.new(0,10,1,-50) Profile.BackgroundColor3=Color3.fromRGB(12,12,16) Profile.BorderSizePixel=0 Profile.Parent=Main corner(Profile,8) stroke(Profile)
label(Profile,"Lifetime",UDim2.new(1,-16,1,0),UDim2.new(0,14,0,0),13,true,Color3.fromRGB(120,170,255))
local Footer=label(Main,"Lzy hub — Blox Fruits (No Key)",UDim2.new(0,320,0,16),UDim2.new(1,-336,1,-22),10,false,Color3.fromRGB(130,130,140)) Footer.TextXAlignment=Enum.TextXAlignment.Right
local Pages,Buttons={},{}
local function makePage(name)
 local page=Instance.new("ScrollingFrame") page.Size=UDim2.new(1,-182,1,-92) page.Position=UDim2.new(0,172,0,62)
 page.BackgroundTransparency=1 page.BorderSizePixel=0 page.ScrollBarThickness=4 page.CanvasSize=UDim2.new(0,0,0,0)
 page.AutomaticCanvasSize=Enum.AutomaticSize.Y page.Visible=false page.Parent=Main
 local layout=Instance.new("UIListLayout") layout.Padding=UDim.new(0,8) layout.Parent=page
 local btn=Instance.new("TextButton") btn.Size=UDim2.new(1,0,0,38) btn.BackgroundColor3=Color3.fromRGB(5,5,8)
 btn.Text="  "..name btn.TextColor3=Color3.fromRGB(200,200,210) btn.Font=Enum.Font.GothamBold btn.TextSize=14
 btn.TextXAlignment=Enum.TextXAlignment.Left btn.Parent=TabList corner(btn,8)
 Pages[name]=page Buttons[name]=btn
 btn.MouseButton1Click:Connect(function()
  for n,p in pairs(Pages) do p.Visible=n==name Buttons[n].BackgroundColor3=n==name and Color3.fromRGB(22,22,28) or Color3.fromRGB(5,5,8) end
 end)
 return page
end
local function section(page,text) local l=label(page,text,UDim2.new(1,-40,0,26),UDim2.new(0,2,0,0),16,true) local c=label(page,"⌄",UDim2.new(0,24,0,26),UDim2.new(1,-32,0,0),16,true,Color3.fromRGB(170,170,180)) c.TextXAlignment=Enum.TextXAlignment.Right end
local function row(page)
 local f=Instance.new("Frame") f.Size=UDim2.new(1,-8,0,46) f.BackgroundColor3=Color3.fromRGB(12,12,16) f.BorderSizePixel=0 f.Parent=page corner(f,8) return f
end
local function toggle(page,name,flag)
 local f=row(page) label(f,name,UDim2.new(1,-84,1,0),UDim2.new(0,12,0,0),14)
 local b=Instance.new("TextButton") b.Size=UDim2.new(0,52,0,26) b.Position=UDim2.new(1,-64,0.5,-13)
 b.Font=Enum.Font.GothamBold b.TextSize=14 b.TextColor3=Color3.fromRGB(10,10,10) b.Parent=f corner(b,13)
 local function refresh() b.Text=Flags[flag] and "●" or "○" b.BackgroundColor3=Flags[flag] and Color3.fromRGB(245,245,245) or Color3.fromRGB(55,55,65) end
 refresh() b.MouseButton1Click:Connect(function() Flags[flag]=not Flags[flag] refresh() end)
end
local function slider(page,name,flag,min,max,step)
 local f=row(page) local v=label(f,name..": "..Flags[flag],UDim2.new(1,-124,1,0),UDim2.new(0,12,0,0),14)
 local function sb(text,x,delta)
  local b=Instance.new("TextButton") b.Size=UDim2.new(0,34,0,30) b.Position=UDim2.new(1,x,0.5,-15)
  b.BackgroundColor3=Color3.fromRGB(30,30,40) b.Text=text b.TextColor3=Color3.new(1,1,1) b.Font=Enum.Font.GothamBold b.TextSize=16 b.Parent=f corner(b,8)
  b.MouseButton1Click:Connect(function() Flags[flag]=math.clamp(Flags[flag]+delta,min,max) v.Text=name..": "..Flags[flag] end)
 end
 sb("-",-86,-step) sb("+",-46,step)
end
local function button(page,name,cb)
 local f=row(page) local b=Instance.new("TextButton") b.Size=UDim2.new(1,0,1,0) b.BackgroundTransparency=1
 b.Text=name b.TextColor3=Color3.fromRGB(235,235,240) b.Font=Enum.Font.GothamBold b.TextSize=14 b.Parent=f
 b.MouseButton1Click:Connect(function() task.spawn(cb) end)
end

local MainPage=makePage("⚙  Main")
section(MainPage,"Auto Farm Quest")
toggle(MainPage,"Auto Farm (ikut quest, selesai ambil lagi)","AutoFarm")
toggle(MainPage,"Kill Aura","KillAura")
toggle(MainPage,"Bring Mob","BringMob")
slider(MainPage,"Jarak Farm","FarmDistance",3,20,1)
section(MainPage,"Codes")
button(MainPage,"Redeem Semua Codes",function()
 local remote=CommF() if not remote then return end
 for _,code in ipairs(Codes) do pcall(function() remote:InvokeServer("RedeemCode",code) end) task.wait(0.2) end
end)

local PlayerPage=makePage("👤  Player")
section(PlayerPage,"Movement")
slider(PlayerPage,"WalkSpeed","WalkSpeed",16,300,4)
slider(PlayerPage,"JumpPower","JumpPower",50,300,5)
toggle(PlayerPage,"NoClip","NoClip")
toggle(PlayerPage,"Fly (ikut arah jalan)","Fly")
slider(PlayerPage,"Fly Speed","FlySpeed",20,300,5)

local MiscPage=makePage("✦  Misc")
section(MiscPage,"Misc")
toggle(MiscPage,"ESP Musuh","ESP")
toggle(MiscPage,"Anti AFK","AntiAFK")
button(MiscPage,"Rejoin Server",function() TeleportService:TeleportToPlaceInstance(game.PlaceId,game.JobId,LocalPlayer) end)
button(MiscPage,"Server Hop",function() TeleportService:Teleport(game.PlaceId,LocalPlayer) end)

local SettingsPage=makePage("⚙  Settings")
section(SettingsPage,"Settings")
button(SettingsPage,"Sembunyikan UI",function() Main.Visible=false OpenBtn.Visible=true end)
button(SettingsPage,"Tutup Script",function() Gui:Destroy() end)

Pages["⚙  Main"].Visible=true Buttons["⚙  Main"].BackgroundColor3=Color3.fromRGB(22,22,28)
