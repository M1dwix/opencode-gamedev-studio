# Luau recipes for `execute_luau`

Paste into `execute_luau({ studio_id, datamodel_type: "Edit", code })`.
Always `return` a short summary string so the result is verifiable evidence.

---

## Create a part

```lua
local size = Vector3.new(4, 4, 4)
local part = Instance.new("Part")
part.Name = "Cube"
part.Shape = Enum.PartType.Block
part.Size = size
part.Anchored = true
part.CanCollide = true
part.Material = Enum.Material.SmoothPlastic
part.Color = Color3.fromRGB(80, 160, 255)
part.TopSurface = Enum.SurfaceType.Smooth
part.BottomSurface = Enum.SurfaceType.Smooth
part.Position = Vector3.new(0, size.Y / 2, 0)
part.Parent = workspace
return ("%s %s size=%s"):format(part:GetFullName(), tostring(part.Position), tostring(part.Size))
```

## Shapes and primitives

| Shape | Enum | Size quirk |
| --- | --- | --- |
| Cube | `Enum.PartType.Block` | all three axes equal |
| Ball | `Enum.PartType.Ball` | only `X` is used |
| Cylinder | `Enum.PartType.Cylinder` | `X` is length, `Y` is radius |
| Wedge | `Enum.PartType.Wedge` | full `Size` |

## Sit a part on the baseplate

```lua
local base = workspace:FindFirstChild("Baseplate")
assert(base and base:IsA("BasePart"), "Baseplate not found")
local topY = base.Position.Y + base.Size.Y / 2
local s = 4
local p = Instance.new("Part")
p.Name = "Cube"
p.Size = Vector3.new(s, s, s)
p.Anchored = true
p.Shape = Enum.PartType.Block
p.Position = Vector3.new(0, topY + s / 2, 0)
p.Parent = workspace
return tostring(p.Position)
```

## Ensure a folder exists

```lua
local function ensure(parent, className, name)
    local found = parent:FindFirstChild(name)
    if found and found.ClassName == className then return found end
    if found then found:Destroy() end
    local f = Instance.new(className)
    f.Name = name
    f.Parent = parent
    return f
end

local root = ensure(workspace, "Model", "Level1")
return root:GetFullName()
```

## Build a model from parts and pivot it to the center

```lua
local model = Instance.new("Model")
model.Name = "Tower"
model.Parent = workspace

for i = 1, 5 do
    local b = Instance.new("Part")
    b.Name = "Block" .. i
    b.Size = Vector3.new(4, 2, 4)
    b.Anchored = true
    b.Position = Vector3.new(0, i * 2, 0)
    b.Parent = model
end

-- Pivot at the model's geometric center so rotation behaves predictably
local cf = model:GetBoundingBox()
model:PivotTo(cf)
return ("%s children=%d pivot=%s"):format(model:GetFullName(), #model:GetChildren(), tostring(model:GetPivot().Position))
```

## Weld parts together into a rigid assembly

```lua
local root = workspace:FindFirstChild("Model")
assert(root, "model not found")
local primary = root.PrimaryPart or root:FindFirstChildWhichIsA("BasePart")
assert(primary, "no parts to weld")

for _, d in ipairs(root:GetDescendants()) do
    if d:IsA("BasePart") and d ~= primary then
        local w = Instance.new("WeldConstraint")
        w.Part0 = primary
        w.Part1 = d
        w.Parent = primary
        d.Anchored = false
    end
end
primary.Anchored = true
return ("welded %d parts"):format(#root:GetDescendants())
```

## Attributes as tunable parameters

```lua
local m = workspace:FindFirstChild("Model")
assert(m, "model not found")
m:SetAttribute("HeadSize", 1.0)
m:SetAttribute("ArmLength", 2.0)
local names = {}
for k in m:GetAttributes() do table.insert(names, k) end
table.sort(names)
return table.concat(names, ", ")
```

## Look at / orient toward a target

```lua
local part = workspace:FindFirstChild("Cube")
assert(part, "Cube not found")
local target = Vector3.new(0, 0, 0)
part.CFrame = CFrame.lookAt(part.Position, target)
return tostring(part.CFrame.LookVector)
```

## Tween (needs a persistent script, not a one-shot)

```lua
-- One-shot tweens cannot survive execute_luau; put this in a Script in StarterPlayerScripts.
local TweenService = game:GetService("TweenService")
local part = workspace:FindFirstChild("Cube")
assert(part, "Cube not found")
local info = TweenInfo.new(2, Enum.EasingStyle.Linear, Enum.EasingDirection.In)
local tween = TweenService:Create(part, info, { Position = part.Position + Vector3.new(0, 10, 0) })
tween:Play()
return "tween started"
```

## Raycast / line of sight

```lua
local origin = Vector3.new(0, 50, 0)
local dir = Vector3.new(0, -50, 0)
local params = RaycastParams.new()
params.FilterType = Enum.RaycastFilterType.Exclude
params.FilterDescendantsInstances = { workspace.CurrentCamera }
local r = workspace:Raycast(origin, dir, params)
if r then
    return ("hit %s at %s"):format(r.Instance:GetFullName(), tostring(r.Position))
end
return "no hit"
```

## Bounds of everything in a folder

```lua
local folder = workspace:FindFirstChild("Level1")
assert(folder, "folder not found")
local min, max = Vector3.new(math.huge, math.huge, math.huge), Vector3.new(-math.huge, -math.huge, -math.huge)
local n = 0
for _, d in ipairs(folder:GetDescendants()) do
    if d:IsA("BasePart") then
        n += 1
        local half = d.Size / 2
        min = Vector3.new(math.min(min.X, d.Position.X - half.X), math.min(min.Y, d.Position.Y - half.Y), math.min(min.Z, d.Position.Z - half.Z))
        max = Vector3.new(math.max(max.X, d.Position.X + half.X), math.max(max.Y, d.Position.Y + half.Y), math.max(max.Z, d.Position.Z + half.Z))
    end
end
if n == 0 then return "no parts" end
return ("parts=%d min=%s max=%s"):format(n, tostring(min), tostring(max))
```

## Collision groups

```lua
local PhysicsService = game:GetService("PhysicsService")
PhysicsService:RegisterCollisionGroup("Triggers")
PhysicsService:RegisterCollisionGroup("Projectiles")
PhysicsService:CollisionGroupSetCollidable("Triggers", "Projectiles", false)

local part = Instance.new("Part")
part.Name = "HazardZone"
part.Size = Vector3.new(16, 8, 16)
part.Anchored = true
part.Transparency = 0.5
part.Color = Color3.fromRGB(255, 80, 80)
part.CollisionGroup = "Triggers"
part.Parent = workspace
return part.CollisionGroup
```

## Client-side GUI

```lua
-- Run with datamodel_type: "Client" during a playtest
local Players = game:GetService("Players")
local player = Players.LocalPlayer
local gui = Instance.new("ScreenGui")
gui.Name = "HUD"
gui.ResetOnSpawn = false
gui.Parent = player:WaitForChild("PlayerGui")

local label = Instance.new("TextLabel")
label.Size = UDim2.fromScale(0.3, 0.1)
label.Position = UDim2.fromScale(0.35, 0.05)
label.BackgroundTransparency = 1
label.Text = "Hello"
label.TextColor3 = Color3.new(1, 1, 1)
label.TextScaled = true
label.Font = Enum.Font.GothamBold
label.Parent = gui
return gui:GetFullName()
```

## Client input for a UI button

```lua
-- datamodel_type: "Client"
local Players = game:GetService("Players")
local gui = Players.LocalPlayer:WaitForChild("PlayerGui"):FindFirstChild("HUD")
assert(gui, "HUD not found")
local VirtualInputManager = game:GetService("VirtualInputManager")
VirtualInputManager:SendKeyEvent(true, Enum.KeyCode.Space, false, game)
VirtualInputManager:SendKeyEvent(false, Enum.KeyCode.Space, false, game)
return "sent space"
```

## Lighting and atmosphere

```lua
local Lighting = game:GetService("Lighting")
Lighting.ClockTime = 19.5
Lighting.Brightness = 2.5
Lighting.Ambient = Color3.fromRGB(60, 60, 75)
Lighting.OutdoorAmbient = Color3.fromRGB(90, 90, 110)
local atmo = Lighting:FindFirstChildOfClass("Atmosphere") or Instance.new("Atmosphere")
atmo.Density = 0.3
atmo.Offset = 0.1
atmo.Color = Color3.fromRGB(200, 160, 140)
atmo.Decay = Color3.fromRGB(90, 80, 100)
atmo.Parent = Lighting
return ("clockTime=%.1f"):format(Lighting.ClockTime)
```

## Scene audit (scene hygiene)

```lua
local parts, meshes, unparented, scripts = 0, 0, 0, 0
for _, d in ipairs(workspace:GetDescendants()) do
    if d:IsA("BasePart") then parts += 1
    elseif d:IsA("MeshPart") then meshes += 1 end
    if d:IsA("BaseScript") then scripts += 1 end
end
-- Parts with huge counts are the usual cause of bad frame time
local tri = 0
for _, d in ipairs(workspace:GetDescendants()) do
    if d:IsA("MeshPart") or d:IsA("UnionOperation") then
        local m = d:FindFirstChildWhichIsA("Mesh", true)
        if m and m:IsA("Mesh") then tri += m.VertexCount end
    end
end
return ("parts=%d meshParts=%d scripts=%d meshVertices=%d"):format(parts, meshes, scripts, tri)
```

## Report a script's error state

```lua
-- datamodel_type: "Edit" - check for a script that was never wired up
local s = game.ServerScriptService:FindFirstChild("Main")
if not s then return "no Main script in ServerScriptService" end
return ("%s class=%s enabled=%s disabled=%s"):format(s:GetFullName(), s.ClassName, tostring(s.Enabled), tostring(s.Disabled))
```

## Safe removal

```lua
-- Always echo exactly what will be deleted, and get user consent first.
local target = workspace:FindFirstChild("OldPrototype")
if not target then return "nothing to remove" end
local n = #target:GetDescendants()
local path = target:GetFullName()
target:Destroy()
return ("destroyed %s (%d descendants)"):format(path, n)
```

## Report-only diagnostic (no side effects)

```lua
local out = {}
for _, d in ipairs(workspace:GetChildren()) do
    if d:IsA("BasePart") then
        table.insert(out, ("%s [%s] pos=%s size=%s anchored=%s"):format(
            d.Name, d.ClassName, tostring(d.Position), tostring(d.Size), tostring(d.Anchored)))
    end
end
table.sort(out)
return table.concat(out, "\n")
```
