local _={}
local __=function(...)return string.char(...)end
local ___=table.concat

local g=game
local gs=g.GetService

local Players=gs(g,"Players")
local RS=gs(g,"RunService")
local Workspace=gs(g,"Workspace")

local FootId=___({114,98,120,97,115,115,101,116,105,100,58,47,47,56,57,55,52,54,57,51,56,54,50,51,50,48,55})
local JumpId=___({114,98,120,97,115,115,101,116,105,100,58,47,47,55,54,54,57,51,51,55,50,51,48,55,57,53,56})

-- sons
local function ApplySounds(c)
	local r=c:FindFirstChild("HumanoidRootPart")
	if not r then return end
	for _,s in ipairs(r:GetChildren()) do
		if s:IsA("Sound") then
			if s.Name=="Running" then
				s.SoundId=FootId
				s.Volume=0.3
			elseif s.Name=="Jumping" then
				s.SoundId=JumpId
				s.Volume=0.3
			end
		end
	end
end

for _,v in ipairs(Workspace:GetChildren()) do
	if v:IsA("Model") and v:FindFirstChild("HumanoidRootPart") then
		ApplySounds(v)
	end
end

Workspace.ChildAdded:Connect(function(c)
	task.wait(1)
	ApplySounds(c)
end)

-- GUI
local LP=Players.LocalPlayer
local Gui=Instance.new("ScreenGui",LP:WaitForChild("PlayerGui"))
Gui.Name="FTF_MASTER_GUI"
Gui.ResetOnSpawn=false

local ESP_ON=false
local Objects={}

local function AddESP(o,c)
	if o:FindFirstChild("ESP_HIGHLIGHT") then return end
	local h=Instance.new("Highlight")
	h.Name="ESP_HIGHLIGHT"
	h.FillColor=c
	h.OutlineColor=c
	h.FillTransparency=0.6
	h.OutlineTransparency=0.1
	h.Parent=o
	table.insert(Objects,o)
end

local function EnableESP()
	for _,p in ipairs(Players:GetPlayers()) do
		if p~=LP and p.Character then
			AddESP(p.Character,Color3.fromRGB(255,0,0))
		end
	end
	for _,m in ipairs(Workspace:GetDescendants()) do
		if m:IsA("Model") then
			local n=m.Name:lower()
			if n:find("door") or n:find("exit") then
				AddESP(m,Color3.fromRGB(255,220,0))
			end
		end
	end
end

local function DisableESP()
	for _,o in ipairs(Objects) do
		if o:FindFirstChild("ESP_HIGHLIGHT") then
			o.ESP_HIGHLIGHT:Destroy()
		end
	end
	Objects={}
end

-- botão
local Btn=Instance.new("TextButton",Gui)
Btn.Size=UDim2.new(0,120,0,60)
Btn.Position=UDim2.new(0,10,0,10)
Btn.BackgroundColor3=Color3.fromRGB(25,25,25)
Btn.BorderSizePixel=0
Btn.Text="OFF"
Btn.TextScaled=true
Btn.Font=Enum.Font.GothamBold
Btn.TextColor3=Color3.fromRGB(255,80,80)

Btn.MouseButton1Click:Connect(function()
	ESP_ON=not ESP_ON
	if ESP_ON then
		Btn.Text="ON"
		Btn.TextColor3=Color3.fromRGB(80,255,80)
		EnableESP()
	else
		Btn.Text="OFF"
		Btn.TextColor3=Color3.fromRGB(255,80,80)
		DisableESP()
	end
end)

print("✔ SCRIPT OFUSCADO FUNCIONANDO")
