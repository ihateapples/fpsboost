local _Workspace = game.Workspace
local _Lighting = game.Lighting
local _Terrain = _Workspace.Terrain

_Terrain.WaterWaveSize = 0
_Terrain.WaterWaveSpeed = 0
_Terrain.WaterReflectance = 0
_Terrain.WaterTransparency = 0
_Lighting.GlobalShadows = false
_Lighting.FogEnd = 99
_Lighting.Brightness = 0

settings().Rendering.QualityLevel = 'Level01'

for _, object in pairs(game:GetDescendants()) do
    if object:IsA('Part') or object:IsA('UnionOperation') or object:IsA('MeshPart') then
        object.Material = Enum.Material.Plastic
        object.Reflectance = 0
    elseif object:IsA('Decal') or object:IsA('Texture') then
        object.Transparency = 1
    elseif object:IsA('ParticleEmitter') or object:IsA('Trail') or object:IsA('Smoke') or object:IsA('Sparkles') then
        object.Lifetime = NumberRange.new(0)
        object.Enabled = false
    end
end
