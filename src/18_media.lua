-------------------------------------------------------------------------------------------------------
-- Media: pictures, videos, 3D models and a script's own interface in a card. None of them holds a value, so
-- configs and the search leave them alone.
-------------------------------------------------------------------------------------------------------
do
-- What the four share. `fill` puts the content in the holder once the tab is built, and may return what to do
-- before it is hidden or gone. `carried` names the field with the script's own instance, which goes with the element.
local function Block(container, idx, Media, fill, carried)
    Media.Connections, Media.Destroyed, Media.Visible = {}, false, Media.Visible ~= false
    local order = container:NextOrder()
    local holder, leave
    container:Control(Media)
    container:Mount(function()
        if Media.Destroyed then return end
        holder = New("Frame", { Name = Media.Type, BackgroundTransparency = 1, Size = UDim2.new(1, 0, 0, Media.Height), LayoutOrder = order, Visible = Media.Visible })
        leave = fill(holder)
        holder.Parent, Media.Holder = container.Frame, holder
    end)

    function Media:SetHeight(value)
        Media.Height = value
        if holder then holder.Size = UDim2.new(1, 0, 0, value) end
    end

    function Media:SetVisible(value)
        Media.Visible = value
        if leave then leave() end
        if holder then holder.Visible = value end
    end

    function Media:Destroy()
        if Media.Destroyed then return end
        Media.Destroyed = true
        if leave then leave() end
        if carried then Media[carried]:Destroy() end
        if holder then holder:Destroy() end
        if Library.Options[idx] == Media then Library.Options[idx] = nil end
    end

    if idx then Library.Options[idx] = Media end
    return Media
end

-- The well a picture lies in, and the picture.
local function Framed(holder, class)
    local well = New("Frame", { Name = "Field", Size = UDim2.fromScale(1, 1), ZIndex = 2 }, holder)
    FieldMaterial(well, 9)
    return New(class, { BackgroundTransparency = 1, Position = UDim2.fromOffset(6, 6), Size = UDim2.new(1, -12, 1, -12), ZIndex = 3 }, well), well
end

-- Object:SetX(value) for each key: keeps it as Object.X and has it drawn.
function Looks.Setters(object, keys, draw)
    for _, key in ipairs(keys) do
        object["Set" .. key] = function(_, value)
            object[key] = value
            draw(key)
        end
    end
end

local WHITE = Color3.new(1, 1, 1)

function Container:AddImage(idx, info)
    local Image = merge({ Type = "Image", Color = WHITE, ScaleType = Enum.ScaleType.Fit, Transparency = 0, BackgroundTransparency = 0, Height = 200 }, info)
    local label, picture, spot
    local function draw()
        if not label then return end
        label.Image, label.ScaleType, label.ImageTransparency = picture or "", Image.ScaleType, Image.Transparency
        label.ImageRectOffset, label.ImageRectSize = Image.RectOffset, Image.RectSize
        -- The library's own icons are drawn in white: untinted they take the color of the words.
        Themed(label, { ImageColor3 = function() return spot and Image.Color == WHITE and Glass.TextPrimary or Image.Color end })
    end
    local function load(icon, offset, size)
        local found = findIcon(icon) or {}
        picture, spot = found.Url, found.IconName
        Image.RectOffset, Image.RectSize = offset or found.ImageRectOffset or Vector2.zero, size or found.ImageRectSize or Vector2.zero
    end
    load(Image.Image, Image.RectOffset, Image.RectSize)

    function Image:SetImage(icon)
        load(icon)
        Image.Image = picture or icon
        draw()
    end
    Looks.Setters(Image, { "Color", "RectOffset", "RectSize", "ScaleType", "Transparency" }, draw)

    return Block(self, idx, Image, function(holder)
        local well
        label, well = Framed(holder, "ImageLabel")
        local usual = Library.Registry[well].BackgroundTransparency
        Themed(well, { BackgroundTransparency = function() return 1 - (1 - usual()) * (1 - Image.BackgroundTransparency) end })
        Image.ImageLabel = label
        draw()
    end)
end

local VIDEO = { "Video", "Looped", "Volume", "Playing" }
function Container:AddVideo(idx, info)
    local Video = merge({ Type = "Video", Video = "", Looped = false, Volume = 1, Playing = false, Height = 200 }, info)
    local view
    local function draw(key)
        if view then view[key] = key == "Video" and resolveIcon(Video.Video) or Video[key] end
    end
    Looks.Setters(Video, VIDEO, draw)
    function Video:Play() Video:SetPlaying(true) end
    function Video:Pause() Video:SetPlaying(false) end

    return Block(self, idx, Video, function(holder)
        view = Framed(holder, "VideoFrame")
        Video.VideoFrame = view
        for _, key in ipairs(VIDEO) do draw(key) end
    end)
end

function Container:AddUIPassthrough(idx, info)
    local Passthrough, home = merge({ Type = "UIPassthrough", Height = 24 }, info), nil
    Passthrough.Instance.Parent = nil
    function Passthrough:SetInstance(instance)
        Passthrough.Instance.Parent = nil
        Passthrough.Instance, instance.Parent = instance, home
    end
    return Block(self, idx, Passthrough, function(holder) home, Passthrough.Instance.Parent = holder, holder end, "Instance")
end

-- A copy of something in the game, whether or not the game lets it be copied.
local function copied(object)
    local could = object.Archivable
    object.Archivable = true
    local copy = object:Clone()
    object.Archivable = could
    return copy
end

function Container:AddViewport(idx, info)
    local Viewport = merge({ Type = "Viewport", Interactive = false, AutoFocus = true, Clone = true, Height = 200 }, info)
    local view, page
    if Viewport.Clone then Viewport.Object = copied(Viewport.Object) end
    Viewport.Object.Parent = nil
    Viewport.Camera = Viewport.Camera or Instance.new("Camera")

    local function middle() return Viewport.Object:GetPivot().Position end
    local function eye(cframe)
        if cframe then Viewport.Camera.CFrame = cframe end
        return Viewport.Camera.CFrame
    end
    -- Around the middle of the object, and never over its top.
    local function orbit(yaw, pitch)
        local at = CFrame.new(middle())
        local turned = at * CFrame.fromAxisAngle(Vector3.new(0, 1, 0), yaw) * at:Inverse() * eye()
        local tipped = at * CFrame.fromAxisAngle(turned.RightVector, pitch) * at:Inverse() * turned
        eye(if tipped.UpVector.Y > 0.1 then tipped else turned)
    end
    -- The page stays where it is while the wheel or a finger is busy here.
    local function hold(on)
        page = page or view:FindFirstAncestorWhichIsA("ScrollingFrame")
        if page and page.ScrollingEnabled == on then page.ScrollingEnabled = not on end
    end

    function Viewport:Focus()
        local object, at = Viewport.Object, middle()
        local size = if object:IsA("Model") then object:GetExtentsSize() else object.Size
        local most = math.max(size.X, size.Y, size.Z)
        eye(CFrame.lookAt(at + Vector3.new(0, most / 2, most * 2), at))
    end
    function Viewport:SetObject(object, clone)
        if clone then object = copied(object) end
        if object ~= Viewport.Object then Viewport.Object:Destroy() end
        Viewport.Object, object.Parent = object, view
    end
    function Viewport:SetCamera(camera)
        Viewport.Camera = camera
        if view then view.CurrentCamera = camera end
    end
    function Viewport:SetCameraCFrame(cframe) eye(cframe) end
    function Viewport:GetCameraCFrame() return eye() end
    function Viewport:Rotate(yaw, pitch) orbit(math.rad(yaw or 0), math.rad(pitch or 0)) end
    function Viewport:Zoom(amount) eye(eye() + eye().LookVector * amount) end
    function Viewport:LookAt(target) eye(CFrame.lookAt(eye().Position, target or middle())) end
    function Viewport:GetDistance() return (eye().Position - middle()).Magnitude end
    function Viewport:SetDistance(distance)
        local at = middle()
        local way = eye().Position - at
        eye(CFrame.lookAt(at + (way.Magnitude > 0 and way.Unit or -eye().LookVector) * distance, at))
    end
    function Viewport:SetFieldOfView(degrees) Viewport.Camera.FieldOfView = math.clamp(degrees, 1, 120) end
    function Viewport:SetInteractive(on)
        Viewport.Interactive = on
        if not view then return end
        view.Active = on
        hold(false)
    end

    if Viewport.AutoFocus then Viewport:Focus() end
    return Block(self, idx, Viewport, function(holder)
        view = Framed(holder, "ViewportFrame")
        view.CurrentCamera, view.Active, Viewport.ViewportFrame, Viewport.Object.Parent = Viewport.Camera, Viewport.Interactive, view, view

        local apart -- how far off the camera was when two fingers went down
        view.MouseEnter:Connect(function()
            if Viewport.Interactive and UserInputService:GetLastInputType() ~= Enum.UserInputType.Touch then hold(true) end
        end)
        view.MouseLeave:Connect(function() hold(false) end)
        view.InputBegan:Connect(function(input)
            if not Viewport.Interactive or not isPointer(input) and input.UserInputType ~= Enum.UserInputType.MouseButton2 then return end
            local last, touch = input.Position, input.UserInputType == Enum.UserInputType.Touch
            if touch then hold(true) end
            follow(input, function(position)
                if not apart then orbit((last.X - position.X) * 0.01, (last.Y - position.Y) * 0.01) end
                last = position
            end, function() if touch then hold(false) end end)
        end)
        view.InputChanged:Connect(function(input)
            if Viewport.Interactive and input.UserInputType == Enum.UserInputType.MouseWheel then Viewport:Zoom(input.Position.Z * Viewport:GetDistance() * 0.12) end
        end)
        view.TouchPinch:Connect(function(_, scale, _, state)
            local far = Viewport:GetDistance()
            apart = Viewport.Interactive and state == Enum.UserInputState.Change and (apart or far)
            if apart then Viewport:Zoom(far - apart / math.max(scale, 0.05)) end
        end)
        return function() hold(false) end
    end, "Object")
end
end
