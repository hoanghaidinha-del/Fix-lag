-- =======================================================
-- SCRIPT: FPS BOOSTER (CLEAN VERSION)
-- =======================================================

local Lighting = game:GetService("Lighting")
local Terrain = workspace:FindFirstChildOfClass("Terrain")

-- [1] TỐI ƯU HÓA HỆ THỐNG
settings().Rendering.QualityLevel = 1 -- Đặt mức chất lượng thấp nhất
Lighting.GlobalShadows = false         -- Tắt đổ bóng
Lighting.FogEnd = 9e9                  -- Bỏ sương mù
Lighting.Brightness = 2                -- Cố định độ sáng

-- [2] XÓA BỎ VẬT THỂ NẶNG
for _, obj in pairs(workspace:GetDescendants()) do
    -- Tắt hiệu ứng hạt, lửa, khói...
    if obj:IsA("ParticleEmitter") or obj:IsA("Beam") or obj:IsA("Fire") or obj:IsA("Smoke") or obj:IsA("Sparkles") or obj:IsA("Trail") then
        obj.Enabled = false
    -- Ẩn decal/texture trang trí
    elseif obj:IsA("Decal") or obj:IsA("Texture") then
        obj.Transparency = 1
    -- Chuyển chất liệu sang nhựa đơn giản (Plastic)
    elseif obj:IsA("Part") or obj:IsA("MeshPart") or obj:IsA("UnionOperation") then
        obj.Material = Enum.Material.Plastic
        if obj:FindFirstChild("Reflectance") then obj.Reflectance = 0 end
    end
end

-- [3] TẮT CÁC HIỆU ỨNG ÁNH SÁNG NẶNG
for _, effect in pairs(Lighting:GetChildren()) do
    if effect:IsA("BloomEffect") or effect:IsA("ColorCorrectionEffect") or effect:IsA("SunRaysEffect") or effect:IsA("DepthOfFieldEffect") then
        effect.Enabled = false
    end
end

-- [4] DỌN DẸP TERRAIN (ĐẤT/NƯỚC)
if Terrain then
    Terrain.WaterWaveSize = 0
    Terrain.WaterReflectance = 0
end

print("FPS BOOSTER: Tối ưu hóa hoàn tất - Chế độ mượt mà đã sẵn sàng!")
