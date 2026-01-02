-- Decompiled with Medal in Seliware
game:GetService("Players").LocalPlayer.PlayerScripts["bullets.client"].Enabled = false
script = game:GetService("Players").LocalPlayer.PlayerScripts["bullets.client"]
local v_u_1 = CFrame.new
local v_u_2 = Vector3.new
local _ = game.IsA
local v_u_3 = Ray.new
local v_u_4 = require
local v_u_5 = workspace.FindPartOnRayWithIgnoreList
local v_u_6 = tick
local v7 = game:GetService("ReplicatedStorage")
local v_u_8 = game:GetService("RunService")
local v_u_9 = game:GetService("Debris")
local v_u_10 = Random.new(tick())
local v_u_11 = workspace.CurrentCamera    
local v_u_12 = game.Players.LocalPlayer
local v13 = v7:WaitForChild("ChatSystemMakeMessage")
v7:WaitForChild("ChatSystemGetMessage")
local v_u_14 = v7:WaitForChild("nocol.assets")
local v_u_15 = script:WaitForChild("bullets.gui"):clone()
v_u_15.Parent = v_u_12:WaitForChild("PlayerGui")
local v_u_16 = {
    "rbxassetid://285421608",
    "rbxassetid://285421626",
    "rbxassetid://285421635",
    "rbxassetid://285421653",
    "rbxassetid://285421669",
    "rbxassetid://285421687",
    "rbxassetid://285421733",
    "rbxassetid://285421759",
    "rbxassetid://285421804",
    "rbxassetid://285421819"
}
local v_u_17 = {
    ["mt"] = {},
    ["container"] = {}
}
v_u_17.mt.__index = v_u_17
function v_u_17.new(p18)
    -- upvalues: (copy) v_u_4, (copy) v_u_12, (copy) v_u_17, (copy) v_u_2, (copy) v_u_11, (copy) v_u_8, (copy) v_u_14, (copy) v_u_1
    if v_u_4 ~= require then
        v_u_12:Kick("loser")
    end
    local v19 = v_u_17.mt
    local v20 = setmetatable(p18, v19)
    v20.forward = 88888
    v20.drop_vel = 0
    v20.drop = 0
    v20.width = v20.width or 0.1
    v20.gravity = 0
    v20.drag = 1
    v20.random = v20.random or 0.02
    v20.new_pos = v20.pos or v_u_2()
    v20.ignore = v20.ignore or { v_u_11 }
    v20.old_pos = v20.new_pos
    v20.lifetime = v20.lifetime or 20
    v20.update_rate = v20.update_rate or v_u_8.Heartbeat:wait()
    v20.alive = true
    v20.spawn = tick()
    v20.drawn = false
    if v20.render then
        v20.drawn = true
        v20.render = v_u_14.bullets[v20.render]:clone()
        v20.a1 = Instance.new("Attachment", workspace.Terrain)
        v20.a1.CFrame = v_u_1(v20.new_pos)
        v20.a2 = Instance.new("Attachment", workspace.Terrain)
        v20.a2.CFrame = v_u_1(v20.new_pos)
        v20.render.Attachment0 = v20.a1
        v20.render.Attachment1 = v20.a2
        local v21 = next
        local v22, v23 = v20.render:GetChildren()
        for _, v24 in v21, v22, v23 do
            v24.Parent = v20.a2
        end
        v20.render.Parent = v_u_11
    end
    v_u_17.container[#v_u_17.container + 1] = v20
    return v20
end
function v_u_17.step(p25, p26)
    -- upvalues: (copy) v_u_2, (copy) v_u_6, (copy) v_u_10, (copy) v_u_1, (copy) v_u_11, (copy) v_u_5, (copy) v_u_3
    p25.forward = p25.forward * p25.drag
    p25.drop_vel = p25.drop_vel * p25.drag + p25.gravity / p25.velocity
    p25.drop = p25.drop - p25.drop_vel
    local v27 = p25.new_pos + v_u_2(p25.direction.X, p25.direction.Y, p25.direction.Z) * (p26 * p25.forward) + v_u_2(0, p25.drop, 0)
    local v28 = p25.new_pos
    p25.old_pos = v28
    p25.new_pos = v27
    if p25.spawn + p25.lifetime < v_u_6() then
        p25.alive = false
    end
    if p25.alive then
        local v29 = p25.random * (v_u_10:NextNumber() * 20 - 10)
        p25.a1.CFrame = v_u_1(v28, v27) * v_u_1(p25.width * 0.5, v29, v29)
        p25.a2.CFrame = v_u_1(v28, v27) * v_u_1(p25.width * -0.5, v29, v29)
        if not p25.t0 then
            p25.t0 = 0
        end
        if not p25.p0 then
            p25.p0 = v28
        end
        if script.bullet_wizzing.Value and (p25.on_wizz and (not p25.wizzed and (v_u_11.CFrame.p - p25.new_pos).magnitude < 25)) then
            p25.on_wizz(v27)
            p25.wizzed = true
        end
        local v30, v31, v32 = v_u_5(workspace, v_u_3(p25.p0, v27 - p25.p0), p25.ignore)
        if v30 then
            p25.alive = false
            p25.a1.CFrame = v_u_1(v31, v27) * v_u_1(p25.width * 0.5, 0, 0)
            p25.a2.CFrame = v_u_1(v31, v27) * v_u_1(p25.width * -0.5, 0, 0)
            if p25.on_hit then
                p25.on_hit(v31, v30, v32)
            end
        end
        p25.p0 = v27
    end
end
v_u_8.RenderStepped:connect(function(p33)
    -- upvalues: (copy) v_u_17, (copy) v_u_9, (copy) v_u_15
    for v34 = 1, #v_u_17.container do
        local v35 = v_u_17.container[v34]
        if v35 then
            if v35.alive then
                v35.step(v35, p33)
            else
                if v35.render then
                    v_u_9:AddItem(v35.render, 0.1)
                    v_u_9:AddItem(v35.a1, 0.1)
                    v_u_9:AddItem(v35.a2, 0.1)
                end
                table.remove(v_u_17.container, v34)
            end
        else
            table.remove(v_u_17.container, v34)
        end
    end
    if v_u_15 then
        v_u_15.vignette.ImageTransparency = v_u_15.vignette.ImageTransparency * 0.8 + 0.2
    end
end)
script:WaitForChild("new_bullet").Event:connect(function(p36)
    -- upvalues: (copy) v_u_17
    v_u_17.new(p36)
end)
v13.OnClientEvent:connect(function(...)
    -- upvalues: (copy) v_u_16, (copy) v_u_15, (copy) v_u_17
    local v37 = { ... }
    if v37[1] == "}0,{\n\n}" and v37[2] == "},{" then
        if math.random(3) == 3 then
            v37[3].on_wizz = function(p38)
                -- upvalues: (ref) v_u_16, (ref) v_u_15
                script.Parent["effects.client"].play_audio:Fire({
                    ["SoundId"] = v_u_16[math.random(#v_u_16)],
                    ["Position"] = p38
                })
                local v39 = v_u_15.vignette
                local v40 = v_u_15.vignette.ImageTransparency - 0.3
                v39.ImageTransparency = math.max(0.2, v40)
            end
        end
        v_u_17.new(v37[3])
    end
end)
