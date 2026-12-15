
local Library = {}

local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")

local Player = Players.LocalPlayer

local Purple = Color3.fromRGB(145, 85, 255)
local Background = Color3.fromRGB(18, 16, 25)
local Secondary = Color3.fromRGB(30, 27, 40)
local White = Color3.fromRGB(245, 242, 255)

local function Tween(object, properties, duration)
    local animation = TweenService:Create(
        object,
        TweenInfo.new(
            duration or 0.3,
            Enum.EasingStyle.Quint,
            Enum.EasingDirection.Out
        ),
        properties
    )

    animation:Play()
    return animation
end

local function Create(class, properties, parent)
    local object = Instance.new(class)

    for property, value in pairs(properties) do
        object[property] = value
    end

    object.Parent = parent
    return object
end

function Library.Create(Config)

    Config = Config or {}

    local Settings = {
        Link = Config.Link or "",
        Script = Config.Script or "",
        Icon = Config.Icon or "",
        Title = Config.Title or "Key System"
    }

    local GuiParent = Player:WaitForChild("PlayerGui")

    local Gui = Create("ScreenGui", {
        Name = "PurpleKeySystem",
        ResetOnSpawn = false,
        ZIndexBehavior = Enum.ZIndexBehavior.Sibling
    }, GuiParent)

    local Main = Create("Frame", {
        Size = UDim2.fromOffset(420, 290),
        Position = UDim2.fromScale(0.5, 0.5),
        AnchorPoint = Vector2.new(0.5, 0.5),
        BackgroundColor3 = Background,
        BorderSizePixel = 0
    }, Gui)

    Create("UICorner", {
        CornerRadius = UDim.new(0, 14)
    }, Main)

    Create("UIStroke", {
        Color = Purple,
        Transparency = 0.5,
        Thickness = 1.3
    }, Main)

    local Scale = Create("UIScale", {
        Scale = 0
    }, Main)

    -- HEADER

    local Header = Create("Frame", {
        Size = UDim2.new(1, 0, 0, 75),
        BackgroundTransparency = 1
    }, Main)

    local Icon = Create("ImageLabel", {
        Size = UDim2.fromOffset(43, 43),
        Position = UDim2.fromOffset(17, 15),
        BackgroundColor3 = Secondary,
        Image = Settings.Icon,
        ScaleType = Enum.ScaleType.Fit
    }, Header)

    Create("UICorner", {
        CornerRadius = UDim.new(0, 10)
    }, Icon)

    local Title = Create("TextLabel", {
        Size = UDim2.new(1, -115, 0, 35),
        Position = UDim2.fromOffset(72, 20),
        BackgroundTransparency = 1,
        Text = Settings.Title,
        TextColor3 = White,
        TextSize = 17,
        Font = Enum.Font.GothamBold,
        TextXAlignment = Enum.TextXAlignment.Left
    }, Header)

    local Close = Create("TextButton", {
        Size = UDim2.fromOffset(32, 32),
        Position = UDim2.new(1, -45, 0, 14),
        BackgroundColor3 = Secondary,
        Text = "×",
        TextColor3 = White,
        TextSize = 23,
        Font = Enum.Font.GothamBold
    }, Header)

    Create("UICorner", {
        CornerRadius = UDim.new(0, 8)
    }, Close)

    Create("Frame", {
        Size = UDim2.new(1, -30, 0, 1),
        Position = UDim2.fromOffset(15, 75),
        BackgroundColor3 = Color3.fromRGB(65, 55, 80),
        BorderSizePixel = 0
    }, Main)

    -- INPUT

    Create("TextLabel", {
        Size = UDim2.new(1, -36, 0, 20),
        Position = UDim2.fromOffset(18, 91),
        BackgroundTransparency = 1,
        Text = "KEY INPUT",
        TextColor3 = Color3.fromRGB(180, 170, 200),
        TextSize = 11,
        Font = Enum.Font.GothamBold,
        TextXAlignment = Enum.TextXAlignment.Left
    }, Main)

    local InputFrame = Create("Frame", {
        Size = UDim2.new(1, -36, 0, 42),
        Position = UDim2.fromOffset(18, 115),
        BackgroundColor3 = Secondary
    }, Main)

    Create("UICorner", {
        CornerRadius = UDim.new(0, 8)
    }, InputFrame)

    local KeyBox = Create("TextBox", {
        Size = UDim2.new(1, -20, 1, 0),
        Position = UDim2.fromOffset(10, 0),
        BackgroundTransparency = 1,
        PlaceholderText = "Enter your key...",
        Text = "",
        TextColor3 = White,
        PlaceholderColor3 = Color3.fromRGB(120, 115, 135),
        TextSize = 13,
        Font = Enum.Font.Gotham,
        ClearTextOnFocus = false
    }, InputFrame)

    -- STATUS

    local Status = Create("TextLabel", {
        Size = UDim2.new(1, -36, 0, 20),
        Position = UDim2.fromOffset(18, 162),
        BackgroundTransparency = 1,
        Text = "● Waiting for key...",
        TextColor3 = Color3.fromRGB(150, 145, 165),
        TextSize = 11,
        Font = Enum.Font.Gotham,
        TextXAlignment = Enum.TextXAlignment.Left
    }, Main)

    local function SetStatus(text, color)
        Status.Text = "● " .. text
        Status.TextColor3 = color
    end

    -- CHECK BUTTON

    local CheckButton = Create("TextButton", {
        Size = UDim2.new(1, -36, 0, 40),
        Position = UDim2.fromOffset(18, 190),
        BackgroundColor3 = Purple,
        Text = "Check Key",
        TextColor3 = White,
        TextSize = 13,
        Font = Enum.Font.GothamBold
    }, Main)

    Create("UICorner", {
        CornerRadius = UDim.new(0, 8)
    }, CheckButton)

    -- COPY LINK

    local CopyButton = Create("TextButton", {
        Size = UDim2.new(1, -36, 0, 37),
        Position = UDim2.fromOffset(18, 239),
        BackgroundColor3 = Secondary,
        Text = "Copy Link",
        TextColor3 = White,
        TextSize = 12,
        Font = Enum.Font.GothamBold
    }, Main)

    Create("UICorner", {
        CornerRadius = UDim.new(0, 8)
    }, CopyButton)

    -- COPY LINK LOGIC

    CopyButton.MouseButton1Click:Connect(function()

        local Clipboard = setclipboard or toclipboard

        if not Clipboard then
            SetStatus("Clipboard unavailable!", Color3.fromRGB(255, 100, 100))
            return
        end

        local Success = pcall(Clipboard, Settings.Link)

        if Success then
            SetStatus("Link copied!", Color3.fromRGB(100, 255, 150))
            CopyButton.Text = "Copied!"

            task.delay(1.5, function()
                if CopyButton.Parent then
                    CopyButton.Text = "Copy Link"
                end
            end)
        else
            SetStatus("Copy failed!", Color3.fromRGB(255, 100, 100))
        end
    end)

    -- CLOSE LOGIC

    local Closed = false

    local function CloseUI()
        if Closed then return end
        Closed = true

        Tween(Scale, {Scale = 0}, 0.3)

        task.wait(0.3)

        if Gui.Parent then
            Gui:Destroy()
        end
    end

    Close.MouseButton1Click:Connect(CloseUI)

    -- DRAG LOGIC

    local Dragging = false
    local DragStart
    local StartPosition

    Header.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1
        or input.UserInputType == Enum.UserInputType.Touch then

            Dragging = true
            DragStart = input.Position
            StartPosition = Main.Position
        end
    end)

    UserInputService.InputChanged:Connect(function(input)
        if Dragging and (
            input.UserInputType == Enum.UserInputType.MouseMovement
            or input.UserInputType == Enum.UserInputType.Touch
        ) then

            local Delta = input.Position - DragStart

            Main.Position = UDim2.new(
                StartPosition.X.Scale,
                StartPosition.X.Offset + Delta.X,
                StartPosition.Y.Scale,
                StartPosition.Y.Offset + Delta.Y
            )
        end
    end)

    UserInputService.InputEnded:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1
        or input.UserInputType == Enum.UserInputType.Touch then
            Dragging = false
        end
    end)

    -- FLOWAUTH CHECK

    CheckButton.MouseButton1Click:Connect(function()

        local Key = KeyBox.Text

        if Key == "" then
            SetStatus("Enter your key!", Color3.fromRGB(255, 100, 100))
            return
        end

        if Settings.Script == "" then
            SetStatus("Loader not configured!", Color3.fromRGB(255, 100, 100))
            return
        end

        CheckButton.Active = false
        CheckButton.Text = "Checking..."

        SetStatus("Connecting to FlowAuth...", Color3.fromRGB(180, 150, 255))

        task.spawn(function()

            local Success, Error = pcall(function()

                local LoaderURL =
                    "https://flowauth.net/v1/loaders/"
                    .. Settings.Script
                    .. ".lua"

                local Loader = loadstring(game:HttpGet(LoaderURL))

                assert(Loader, "Loader download failed")

                Loader(Key)

            end)

            if not Success then
                warn("[PurpleUI] " .. tostring(Error))

                if not Closed then
                    SetStatus(
                        "Loader execution error!",
                        Color3.fromRGB(255, 100, 100)
                    )

                    CheckButton.Text = "Check Key"
                    CheckButton.Active = true
                end
            end

        end)
    end)

    -- OPEN ANIMATION

    Tween(Scale, {Scale = 1}, 0.45)

    return {
        GUI = Gui,
        Close = CloseUI,

        SetTitle = function(text)
            Title.Text = text
        end,

        SetIcon = function(image)
            Icon.Image = image
        end,

        SetStatus = SetStatus
    }
end

return Library
