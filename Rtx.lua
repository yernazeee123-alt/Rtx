-- Realistic Lighting Stack

local Lighting = game:GetService("Lighting")

-- Защита от повторного запуска
if Lighting:FindFirstChild("RealisticFX_Loaded") then return end

local tag = Instance.new("BoolValue")
tag.Name = "RealisticFX_Loaded"
tag.Parent = Lighting

-- Удаляем старые эффекты
for _, v in pairs(Lighting:GetChildren()) do
	if v:IsA("PostEffect") 
	or v:IsA("Sky") 
	or v:IsA("Atmosphere") then
		v:Destroy()
	end
end

-- Мягкий Bloom
local Bloom = Instance.new("BloomEffect")
Bloom.Name = "RealisticBloom"
Bloom.Intensity = 0.15
Bloom.Size = 12
Bloom.Threshold = 1
Bloom.Parent = Lighting

-- Цветовая коррекция
local ColorCor = Instance.new("ColorCorrectionEffect")
ColorCor.Name = "RealisticColor"
ColorCor.Brightness = 0.02
ColorCor.Contrast = 0.05
ColorCor.Saturation = -0.05
ColorCor.TintColor = Color3.fromRGB(255,245,230)
ColorCor.Parent = Lighting

-- Реалистичные солнечные лучи
local SunRays = Instance.new("SunRaysEffect")
SunRays.Name = "RealisticSunRays"
SunRays.Intensity = 0.03
SunRays.Spread = 0.5
SunRays.Parent = Lighting

-- Атмосфера
local Atm = Instance.new("Atmosphere")
Atm.Name = "RealisticAtmosphere"
Atm.Density = 0.25
Atm.Offset = 0.2
Atm.Color = Color3.fromRGB(200,200,200)
Atm.Decay = Color3.fromRGB(90,80,70)
Atm.Glare = 0.1
Atm.Haze = 1
Atm.Parent = Lighting


-- Настройки освещения
Lighting.Ambient = Color3.fromRGB(45,45,45)
Lighting.Brightness = 1.6

Lighting.OutdoorAmbient = Color3.fromRGB(50,50,50)

Lighting.EnvironmentDiffuseScale = 0.8
Lighting.EnvironmentSpecularScale = 0.7

-- Реалистичные тени
Lighting.GlobalShadows = true
Lighting.ShadowSoftness = 0.35

-- День
Lighting.ClockTime = 16
Lighting.GeographicLatitude = 45

-- Убираем сильный пересвет
Lighting.ExposureCompensation = 0.2
