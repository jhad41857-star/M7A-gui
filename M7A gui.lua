اللاعب المحلي = game.Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

local screenGui = Instance.new("ScreenGui", playerGui)
screenGui.Name = "MainGui"
screenGui.ResetOnSpawn = false

local gui1 = Instance.new("Frame", screenGui)
gui1.Name = "Gui1"
gui1.Size = UDim2.new(0, 630, 0, 400)
gui1.Position = UDim2.new(0.5, 0, 0.5, 0)
gui1.AnchorPoint = Vector2.new(0.5, 0.5)
gui1.BackgroundColor3 = Color3.new(1, 1, 1)
gui1.BorderColor3 = Color3.new(0, 0, 0)
gui1.BorderSizePixel = 2

local corner = Instance.new("UICorner", gui1)
corner.CornerRadius = UDim.new(0, 30)

local gui2 = Instance.new("Frame", gui1)
gui2.Name = "Gui2"
gui2.Size = UDim2.new(0, 630, 0, 5)
gui2.Position = UDim2.new(0, 0, 0, 60)
gui2.BackgroundColor3 = Color3.new(0, 0, 0)
-- gui2 فاضي كما طلبت، داخل gui1

local UserInputService = game:GetService("UserInputService")

سحب محلي
إدخال السحب المحلي
بدء التشغيل المحلي
نقطة البداية المحلية

دالة محلية تحديث(المدخلات)
	إذا كان السحب...
		local delta = input.Position - dragStart
		gui1.Position = UDim2.new(0, startPos.X.Offset + delta.X, 0, startPos.Y.Offset + delta.Y)
	نهاية
نهاية

gui1.InputBegan:Connect(function(input)
	إذا كان نوع إدخال المستخدم يساوي Enum.UserInputType.MouseButton1 أو نوع إدخال المستخدم يساوي Enum.UserInputType.Touch،
		السحب = صحيح
		dragStart = input.Position
		startPos = gui1.Position

		input.Changed:Connect(function()
			إذا كانت حالة إدخال المستخدم تساوي Enum.UserInputState.End،
				السحب = خطأ
			نهاية
		نهاية)
	نهاية
نهاية)

gui1.InputChanged:Connect(function(input)
	إذا كان نوع إدخال المستخدم يساوي Enum.UserInputType.MouseMovement أو Enum.UserInputType يساوي Enum.UserInputType.Touch،
		dragInput = input
	نهاية
نهاية)

UserInputService.InputChanged:Connect(function(input)
	إذا كان الإدخال يساوي dragInput،
		تحديث(المدخلات)
	نهاية
نهاية)

دالة محلية createButton(name, posX, posY, sizeX, sizeY, textSize)
	local btn = Instance.new("TextButton", gui1)
	btn.Name = name
	btn.Text = name
	btn.Position = UDim2.new(0, posX, 0, posY)
	btn.Size = UDim2.new(0, sizeX or 200, 0, sizeY or 50)
	btn.BackgroundColor3 = Color3.new(1, 1, 1)
	btn.BorderColor3 = Color3.new(0, 0, 0)
	btn.BorderSizePixel = 2
	btn.TextSize = textSize or 48
	btn.Font = Enum.Font.Antique
	btn.TextColor3 = Color3.new(0, 0, 0)
	زر الإرجاع
نهاية

دالة محلية classicHint(text)
	local hint = Instance.new("Hint", workspace)
	hint.Text = text
	انتظر (4)
	تلميح: تدمير()
نهاية

دالة محلية classicMsg(text)
	local msg = Instance.new("Message", workspace)
	msg.Text = text
	انتظر (4)
	msg:Destroy()
نهاية

إنشاء زر ("Decal", 215, 86).MouseButton1Click:Connect(function()
	for _, obj in ipairs(workspace:GetDescendants()) do
		إذا كان الكائن من نوع "جزء"
			for _, face in ipairs(Enum.NormalId:GetEnumItems()) do
				local decal = Instance.new("Decal", obj)
				decal.Face = face
				decal.Texture = "rbxassetid://104657690194884"
			نهاية
		نهاية
	نهاية
	for _, p in ipairs(game.Players:GetPlayers()) do
		إذا كان p.Character
			for _, part in ipairs(p.Character:GetDescendants()) do
				إذا كان الجزء:IsA("Part")
					for _, face in ipairs(Enum.NormalId:GetEnumItems()) do
						local decal = Instance.new("Decal", part)
						decal.Face = face
						decal.Texture = "rbxassetid://104657690194884"
					نهاية
				نهاية
			نهاية
		نهاية
	نهاية
نهاية)

إنشاء زر ("إيقاف التشغيل"، 5، 213). النقر بزر الماوس الأول: الاتصال(دالة()
	for _, plr in ipairs(game.Players:GetPlayers()) do
		plr:Kick("R7J هنا!")
	نهاية
نهاية)

إنشاء زر ("إعادة", 555، 15، 40، 30، 48).MouseButton1Click:Connect(function()
	local char = player.Character
	إذا كان حرفًا،
		char:BreakJoints()
	نهاية
نهاية)

صوت السمة المحلية
إنشاء زر ("Theme", 20, 15, 60, 35, 24).MouseButton1Click:Connect(function()
	إذا كان صوت السمة
		themeSound:Destroy()
	نهاية
	themeSound = Instance.new("Sound", workspace)
	themeSound.SoundId = "rbxassetid://84690995964261"
	مستوى صوت السمة = 10
	themeSound.PlaybackSpeed ​​= 0.12
	themeSound.Looped = false
	themeSound:Play()
نهاية)

إنشاء زر ("إيقاف الموسيقى"، 90، 15، 60، 35، 24). النقر بزر الماوس مرة واحدة: الاتصال(دالة()
	إذا كان صوت السمة
		themeSound:stop()
		themeSound:Destroy()
		themeSound = nil
	نهاية
نهاية)

إنشاء زر ("تلميح"، 215، 150). النقر بزر الماوس الأول: الاتصال(دالة()
	classicHint("R7J في المقدمة!")
نهاية)

إنشاء زر ("تلميح 2"، 425، 150). النقر بزر الماوس الأيمن: الاتصال(دالة()
	classicHint("تم اختراق حسابك من قبل فريق R7J! 1!1!1!1")
نهاية)

إنشاء زر ("Jumpscare", 5, 150).MouseButton1Click:Connect(function()
	local img = Instance.new("ImageLabel", screenGui)
	img.Size = UDim2.new(1, 0, 1, 0)
	img.BackgroundTransparency = 1
	img.Image = "rbxassetid://74587875188398"
	img.ZIndex = 10
	local sound = Instance.new("Sound", workspace)
	sound.SoundId = "rbxassetid://7236490488"
	مستوى الصوت = 10
	الصوت: تشغيل()
	تم إنهاء الصوت: الاتصال(دالة())
		img:Destroy()
	نهاية)
نهاية)

إنشاء زر ("Jumpscare 2", 215, 213).MouseButton1Click:Connect(function()
	local img = Instance.new("ImageLabel", screenGui)
	img.Size = UDim2.new(1, 0, 1, 0)
	img.BackgroundTransparency = 1
	img.Image = "rbxassetid://88621855656012"
	img.ZIndex = 10
	local sound = Instance.new("Sound", workspace)
	sound.SoundId = "rbxassetid://7236490488"
	مستوى الصوت = 10
	الصوت: تشغيل()
	تم إنهاء الصوت: الاتصال(دالة())
		img:Destroy()
	نهاية)
نهاية)

إنشاء زر ("جسيمات"، 425، 86). النقر بزر الماوس الأيمن: الاتصال(دالة()
	for _, p in ipairs(game.Players:GetPlayers()) do
		إذا كان p.Character
			local humanoidRoot = p.Character:FindFirstChild("HumanoidRootPart")
			إذا كان الجذر البشري
				إذا كان humanoidRoot:FindFirstChild("R7JParticles")
					humanoidRoot.R7JParticles:Destroy()
				نهاية
				local sparkles = Instance.new("ParticleEmitter")
				sparkles.Name = "R7JParticles"
				sparkles.Texture = "rbxassetid://104657690194884"
				معدل البريق = 20
				sparkles.Lifetime = NumberRange.new(1, 2)
				sparkles.Speed ​​= NumberRange.new(1, 2)
				sparkles.Size = NumberSequence.new(1)
				شرارات.انبعاث الضوء = 1
				sparkles.Part = humanoidRoot
			نهاية
		نهاية
	نهاية
نهاية)

إنشاء زر ("Skybox"، 5، 86). النقر بزر الماوس الأول: الاتصال(دالة()
	for _, v in ipairs(game.Lighting:GetChildren()) do
		إذا كان v:IsA("Sky")، فقم بتدميره.
	نهاية
	local sky = Instance.new("Sky", game.Lighting)
	sky.SkyboxBk = "rbxassetid://1000047184"
	sky.SkyboxDn = "rbxassetid://1000047184"
	sky.SkyboxFt = "rbxassetid://1000047184"
	sky.SkyboxLf = "rbxassetid://1000047184"
	sky.SkyboxRt = "rbxassetid://1000047184"
	sky.SkyboxUp = "rbxassetid://1000047184"
	game.Lighting.TimeOfDay = "15:00:00"
نهاية)

إنشاء زر ("ديسكو"، 425، 213). النقر بزر الماوس الأول: الاتصال(دالة()
	إنشاء (دالة()
		صحيح، لكن
			game.Lighting.FogColor = Color3.fromHSV(tick() % 1, 1, 1)
			game.Lighting.FogEnd = 100
			انتظر (0.1)
		نهاية
	نهاية)
نهاية)

إنشاء زر("666", 5, 276).MouseButton1Click:Connect(function()
	for _, obj in ipairs(workspace:GetDescendants()) do
		إذا كان الكائن من نوع "جزء"
			obj.BrickColor = BrickColor.new("أسود داكن جدًا")
			obj.Material = Enum.Material.Neon
			obj.Color = Color3.new(0, 0, 0)
			obj.BorderColor3 = Color3.new(1, 0, 0)
			local fire = Instance.new("Fire", obj)
			حجم النار = 25
			حرارة النار = 25
			fire.Color = Color3.new(1, 0, 0)
		نهاية
	نهاية
	for _, v in ipairs(game.Lighting:GetChildren()) do
		إذا كان v:IsA("Sky")، فقم بتدميره.
	نهاية
	local sky = Instance.new("Sky", game.Lighting)
	sky.SkyboxBk = ""
	game.Lighting.FogColor = Color3.new(0, 0, 0)
	game.Lighting.FogEnd = 20
نهاية)

إنشاء زر ("فك التثبيت"، 215، 276). النقر بزر الماوس الأول: الاتصال(دالة()
	for _, obj in ipairs(workspace:GetDescendants()) do
		إذا كان الكائن من نوع "الجزء الأساسي"،
			obj.Anchored = false
		نهاية
	نهاية
نهاية)

إنشاء زر ("رسالة"، 425، 276). النقر بزر الماوس الأيمن: الاتصال(دالة()
	classicMsg("R7J هنا")
نهاية)

local label = Instance.new("TextLabel", gui1)
label.Position = UDim2.new(0, 220, 0, 0)
label.Size = UDim2.new(0, 200, 0, 50)
label.text = "R7J Gui V2"
label.TextSize = 60
label.Font = Enum.Font.Antique
label.TextColor3 = Color3.new(0, 0, 0)
label.BackgroundTransparency = 1
