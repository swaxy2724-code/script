--// Santa Scripts Spawner
--// ServerScriptService içine koy

local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Players = game:GetService("Players")

---------------------------------------------------
-- AYARLAR
---------------------------------------------------

local SpawnPart = workspace:WaitForChild("SpawnPoint") -- Base'deki spawn partı
local SpawnCooldown = 4 -- saniye
local MaxBrainrots = 20

---------------------------------------------------
-- BRAINROTLAR
---------------------------------------------------

local AllBrainrots = {
	"Reinito Sleighito","La Ginger Sekolah","La Secret Combinasion",
	"Spaghetti Tualetti","La Casa Boo","Los Spooky Combinasionas",
	"Meowl","Strawberry Elephant","La Vacca Saturno Saturnita",
	"Chimpanzini Spiderini","Los Tralaleritos","Las Tralaleritas",
	"Graipuss Medussi","La Grande Combinasion","Nuclearo Dinossauro",
	"Tortuginni Dragonfruitini","Pot Hotspot","Las Vaquitas Saturnitas",
	"Chicleteira Bicicleteira","Coco Elefanto","Girafa Celestre",
	"Gattatino Nyanino","Matteo","Tralalero Tralala",
	"Espresso Signora","Odin Din Din Dun","Statutino Libertino",
	"Trenostruzzo Turbo 3000","Ballerino Lololo","Trigoligre Frutonni",
	"Orcalero Orcala","Los Crocodillitos","Frigo Camelo",
	"Orangutini Ananassini","Rhino Toasterino","Bombardiro Crocodilo",
	"Bombombini Gusini","Cavallo Virtuoso","Gorillo Watermelondrillo",
	"Spioniro Golubiro","Zibra Zubra Zibralini","Tigrilini Watermelini",
	"Sigma Boy","Sigma Girl","Pi Pi Watermelon",
	"Burbaloni Loliloli","Chimpanzini Bananini",
	"Ballerina Cappuccina","Chef Crabracadabra",
	"Noobini Pizzanini","Lirilì Larilà","Tim Cheese",
	"Fluriflura","Talpa Di Fero","Svinina Bombardino",
	"Pipi Kiwi","Pipi Corni","Raccooni Jandelini","BloxInformer"
}

local AllTraits = {
	"None","Strawberry","Meowl","Skibidi","Fireworks","Nyan",
	"Paint","Fire","Reindeer","Zombie","Sombrero",
	"Indonesia Flag","Claws (Crab)","R.I.P.","Tie",
	"Wizard Hat","Extinct","Spider","Rain","Snowy","Cometstruck"
}

local AllMutations = {
	"None","Gold","Diamond","Rainbow","Bloodrot",
	"Candy","Lava","Galaxy","Yin Yang","Radioactive"
}

---------------------------------------------------
-- FONKSİYONLAR
---------------------------------------------------

local function randomFromTable(tab)
	return tab[math.random(1,#tab)]
end

local function applyMutation(part, mutation)

	if mutation == "Gold" then
		part.Color = Color3.fromRGB(255, 221, 0)
		part.Material = Enum.Material.Gold

	elseif mutation == "Diamond" then
		part.Color = Color3.fromRGB(185,242,255)
		part.Material = Enum.Material.Ice

	elseif mutation == "Rainbow" then
		task.spawn(function()
			while part and part.Parent do
				part.Color = Color3.fromHSV(tick()%5/5,1,1)
				task.wait(0.1)
			end
		end)

	elseif mutation == "Bloodrot" then
		part.Color = Color3.fromRGB(170,0,0)
		part.Material = Enum.Material.Neon

	elseif mutation == "Candy" then
		part.Color = Color3.fromRGB(255,105,180)

	elseif mutation == "Lava" then
		part.Color = Color3.fromRGB(255,85,0)
		part.Material = Enum.Material.Neon

	elseif mutation == "Galaxy" then
		part.Color = Color3.fromRGB(85,0,255)
		part.Material = Enum.Material.Neon

	elseif mutation == "Yin Yang" then
		part.Color = Color3.fromRGB(255,255,255)

	elseif mutation == "Radioactive" then
		part.Color = Color3.fromRGB(0,255,0)
		part.Material = Enum.Material.Neon

		local light = Instance.new("PointLight")
		light.Brightness = 3
		light.Range = 12
		light.Color = Color3.fromRGB(0,255,0)
		light.Parent = part
	end
end

local function applyTrait(part, trait)

	if trait == "Fire" then
		local fire = Instance.new("Fire")
		fire.Size = 5
		fire.Parent = part

	elseif trait == "Snowy" then
		local particle = Instance.new("ParticleEmitter")
		particle.Texture = "rbxasset://textures/particles/snow_main.dds"
		particle.Rate = 20
		particle.Parent = part

	elseif trait == "Rain" then
		local rain = Instance.new("ParticleEmitter")
		rain.Texture = "rbxasset://textures/particles/rain_main.dds"
		rain.Rate = 80
		rain.Parent = part

	elseif trait == "Fireworks" then
		local sparkles = Instance.new("Sparkles")
		sparkles.Parent = part

	elseif trait == "Zombie" then
		part.Color = Color3.fromRGB(85,255,0)

	elseif trait == "Nyan" then
		part.Material = Enum.Material.Neon

	elseif trait == "Spider" then
		part.Color = Color3.fromRGB(20,20,20)
	end
end

---------------------------------------------------
-- SPAWN SİSTEMİ
---------------------------------------------------

local function createBrainrot()

	local current = workspace:FindFirstChild("SpawnedBrainrots")

	if not current then
		current = Instance.new("Folder")
		current.Name = "SpawnedBrainrots"
		current.Parent = workspace
	end

	if #current:GetChildren() >= MaxBrainrots then
		return
	end

	local brainrotName = randomFromTable(AllBrainrots)
	local trait = randomFromTable(AllTraits)
	local mutation = randomFromTable(AllMutations)

	------------------------------------------------
	-- MODEL
	------------------------------------------------

	local model = Instance.new("Model")
	model.Name = brainrotName

	local part = Instance.new("Part")
	part.Name = "Main"
	part.Size = Vector3.new(4,4,4)
	part.Position = SpawnPart.Position + Vector3.new(
		math.random(-10,10),
		5,
		math.random(-10,10)
	)

	part.Anchored = false
	part.CanCollide = true
	part.TopSurface = Enum.SurfaceType.Smooth
	part.BottomSurface = Enum.SurfaceType.Smooth

	part.Parent = model

	model.PrimaryPart = part

	------------------------------------------------
	-- İSİM LABEL
	------------------------------------------------

	local billboard = Instance.new("BillboardGui")
	billboard.Size = UDim2.new(0,200,0,50)
	billboard.AlwaysOnTop = true
	billboard.StudsOffset = Vector3.new(0,4,0)
	billboard.Parent = part

	local text = Instance.new("TextLabel")
	text.Size = UDim2.new(1,0,1,0)
	text.BackgroundTransparency = 1
	text.TextScaled = true
	text.Font = Enum.Font.GothamBold
	text.TextColor3 = Color3.new(1,1,1)

	text.Text = brainrotName..
	"\nTrait: "..trait..
	"\nMutation: "..mutation

	text.Parent = billboard

	------------------------------------------------
	-- TAŞIMA SİSTEMİ
	------------------------------------------------

	local prompt = Instance.new("ProximityPrompt")
	prompt.ActionText = "Pick Up"
	prompt.ObjectText = brainrotName
	prompt.KeyboardKeyCode = Enum.KeyCode.E
	prompt.HoldDuration = 0
	prompt.MaxActivationDistance = 10
	prompt.Parent = part

	local carrying = false

	prompt.Triggered:Connect(function(player)

		local char = player.Character
		if not char then return end

		local hrp = char:FindFirstChild("HumanoidRootPart")
		if not hrp then return end

		if carrying == false then
			carrying = true

			part:SetNetworkOwner(player)

			local weld = Instance.new("WeldConstraint")
			weld.Name = "CarryWeld"
			weld.Part0 = part
			weld.Part1 = hrp
			weld.Parent = part

			part.CFrame = hrp.CFrame * CFrame.new(0,0,-5)

			prompt.ActionText = "Drop"

		else
			carrying = false

			local weld = part:FindFirstChild("CarryWeld")
			if weld then
				weld:Destroy()
			end

			prompt.ActionText = "Pick Up"
		end
	end)

	------------------------------------------------
	-- EFEKTLER
	------------------------------------------------

	applyTrait(part, trait)
	applyMutation(part, mutation)

	model.Parent = current
end

---------------------------------------------------
-- LOOP
---------------------------------------------------

while true do
	task.wait(SpawnCooldown)
	createBrainrot()
end
