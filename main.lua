-- main.lua

-- Create the toolbar and button
local toolbar = plugin:CreateToolbar("Outfit Importer")
local button = toolbar:CreateButton("Import Outfit", "Import a user's outfit", "rbxassetid://123456789") -- Placeholder icon

-- Create the main widget
local widgetInfo = DockWidgetPluginGuiInfo.new(
    Enum.InitialDockState.Float, true, false, 250, 400, 250, 400
)
local widget = plugin:CreateDockWidgetPluginGui("OutfitImporter", widgetInfo)
widget.Title = "Outfit Importer"

-- Create the main frame and UI elements
local mainFrame = Instance.new("Frame")
mainFrame.Parent = widget
mainFrame.Size = UDim2.new(1, 0, 1, 0)
mainFrame.BackgroundColor3 = Color3.fromRGB(30, 30, 30)

local gradient = Instance.new("UIGradient")
gradient.Parent = mainFrame
gradient.Color = ColorSequence.new({
    ColorSequenceKeypoint.new(0, Color3.fromRGB(0, 0, 0)),
    ColorSequenceKeypoint.new(1, Color3.fromRGB(76, 0, 153))
})
gradient.Rotation = 90

-- User Input Section
local userInputSection = Instance.new("Frame")
userInputSection.Name = "UserInputSection"
userInputSection.Parent = mainFrame
userInputSection.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
userInputSection.BackgroundTransparency = 0.5
userInputSection.Size = UDim2.new(1, -20, 0, 50)
userInputSection.Position = UDim2.new(0, 10, 0, 10)
userInputSection.BorderSizePixel = 0

local userInputTextBox = Instance.new("TextBox")
userInputTextBox.Name = "UserInputTextBox"
userInputTextBox.Parent = userInputSection
userInputTextBox.Size = UDim2.new(1, -90, 1, -10)
userInputTextBox.Position = UDim2.new(0, 5, 0, 5)
userInputTextBox.PlaceholderText = "Enter Username or User ID"

local searchButton = Instance.new("TextButton")
searchButton.Name = "SearchButton"
searchButton.Parent = userInputSection
searchButton.Size = UDim2.new(0, 80, 1, -10)
searchButton.Position = UDim2.new(1, -85, 0, 5)
searchButton.Text = "Search"

-- History Section
local historySection = Instance.new("ScrollingFrame")
historySection.Name = "HistorySection"
historySection.Parent = mainFrame
historySection.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
historySection.BackgroundTransparency = 0.5
historySection.Size = UDim2.new(1, -20, 0, 100)
historySection.Position = UDim2.new(0, 10, 0, 70)
historySection.BorderSizePixel = 0

local historyGridLayout = Instance.new("UIGridLayout")
historyGridLayout.Parent = historySection
historyGridLayout.CellSize = UDim2.new(0, 80, 0, 80)
historyGridLayout.CellPadding = UDim2.new(0, 5, 0, 5)

-- Outfit Browser Section
local outfitBrowserSection = Instance.new("Frame")
outfitBrowserSection.Name = "OutfitBrowserSection"
outfitBrowserSection.Parent = mainFrame
outfitBrowserSection.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
outfitBrowserSection.BackgroundTransparency = 0.5
outfitBrowserSection.Size = UDim2.new(1, -20, 0, 150)
outfitBrowserSection.Position = UDim2.new(0, 10, 0, 180)
outfitBrowserSection.BorderSizePixel = 0

local viewportFrame = Instance.new("ViewportFrame")
viewportFrame.Name = "ViewportFrame"
viewportFrame.Parent = outfitBrowserSection
viewportFrame.Size = UDim2.new(1, -40, 1, -30)
viewportFrame.Position = UDim2.new(0, 20, 0, 5)
viewportFrame.BackgroundColor3 = Color3.fromRGB(50, 50, 50)

local leftArrow = Instance.new("TextButton")
leftArrow.Name = "LeftArrow"
leftArrow.Parent = outfitBrowserSection
leftArrow.Size = UDim2.new(0, 20, 1, -30)
leftArrow.Position = UDim2.new(0, 0, 0, 5)
leftArrow.Text = "<"

local rightArrow = Instance.new("TextButton")
rightArrow.Name = "RightArrow"
rightArrow.Parent = outfitBrowserSection
rightArrow.Size = UDim2.new(0, 20, 1, -30)
rightArrow.Position = UDim2.new(1, -20, 0, 5)
rightArrow.Text = ">"

local outfitInfo = Instance.new("TextLabel")
outfitInfo.Name = "OutfitInfo"
outfitInfo.Parent = outfitBrowserSection
outfitInfo.Size = UDim2.new(1, 0, 0, 20)
outfitInfo.Position = UDim2.new(0, 0, 1, -25)
outfitInfo.Text = "Outfit Name (0/0)"
outfitInfo.TextColor3 = Color3.fromRGB(255, 255, 255)
outfitInfo.BackgroundTransparency = 1

-- Import Controls Section
local importControlsSection = Instance.new("Frame")
importControlsSection.Name = "ImportControlsSection"
importControlsSection.Parent = mainFrame
importControlsSection.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
importControlsSection.BackgroundTransparency = 0.5
importControlsSection.Size = UDim2.new(1, -20, 0, 50)
importControlsSection.Position = UDim2.new(0, 10, 0, 340)
importControlsSection.BorderSizePixel = 0

local rigSelectionFrame = Instance.new("Frame")
rigSelectionFrame.Name = "RigSelectionFrame"
rigSelectionFrame.Parent = importControlsSection
rigSelectionFrame.Size = UDim2.new(1, -90, 1, 0)
rigSelectionFrame.BackgroundTransparency = 1

local rigSelectionLayout = Instance.new("UIListLayout")
rigSelectionLayout.Parent = rigSelectionFrame
rigSelectionLayout.FillDirection = Enum.FillDirection.Horizontal
rigSelectionLayout.VerticalAlignment = Enum.VerticalAlignment.Center
rigSelectionLayout.HorizontalAlignment = Enum.HorizontalAlignment.Center
rigSelectionLayout.Padding = UDim.new(0, 5)

local originalRadio = Instance.new("TextButton")
originalRadio.Name = "OriginalRadio"
originalRadio.Parent = rigSelectionFrame
originalRadio.Size = UDim2.new(0, 50, 0, 20)
originalRadio.Text = "Original"

local r6Radio = Instance.new("TextButton")
r6Radio.Name = "R6Radio"
r6Radio.Parent = rigSelectionFrame
r6Radio.Size = UDim2.new(0, 30, 0, 20)
r6Radio.Text = "R6"

local r15Radio = Instance.new("TextButton")
r15Radio.Name = "R15Radio"
r15Radio.Parent = rigSelectionFrame
r15Radio.Size = UDim2.new(0, 30, 0, 20)
r15Radio.Text = "R15"

local importButton = Instance.new("TextButton")
importButton.Name = "ImportButton"
importButton.Parent = importControlsSection
importButton.Size = UDim2.new(0, 80, 1, -10)
importButton.Position = UDim2.new(1, -85, 0, 5)
importButton.Text = "Import"

-- Error Message Label
local errorLabel = Instance.new("TextLabel")
errorLabel.Name = "ErrorLabel"
errorLabel.Parent = mainFrame
errorLabel.Size = UDim2.new(1, -20, 0, 20)
errorLabel.Position = UDim2.new(0, 10, 1, -25)
errorLabel.TextColor3 = Color3.fromRGB(255, 80, 80)
errorLabel.Text = ""
errorLabel.BackgroundTransparency = 1

local loadingLabel = Instance.new("TextLabel")
loadingLabel.Name = "LoadingLabel"
loadingLabel.Parent = mainFrame
loadingLabel.Size = UDim2.new(1, 0, 1, 0)
loadingLabel.Position = UDim2.new(0, 0, 0, 0)
loadingLabel.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
loadingLabel.BackgroundTransparency = 0.5
loadingLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
loadingLabel.Text = "Loading..."
loadingLabel.Visible = false

-- HttpService and API Configuration
local HttpService = game:GetService("HttpService")
local API_BASE_URL = "https://users.roblox.com/v1/users"
local API_OUTFITS_URL = "https://avatar.roblox.com/v1/users/%d/outfits"
local API_THUMBNAIL_URL = "https://thumbnails.roblox.com/v1/users/avatar-headshot?userIds=%d&size=150x150&format=Png&isCircular=false"
local API_AVATAR_TYPE_URL = "https://avatar.roblox.com/v1/users/%d/avatar"

-- State Variables
local history = plugin:GetSetting("history") or {}
local currentOutfits = {}
local currentOutfitIndex = 1
local previewCharacter = nil
local selectedRigType = "Original"
local originalRigType = "R15"

-- Functions
local function showError(errorMessage)
    errorLabel.Text = errorMessage
    delay(5, function()
        if errorLabel.Text == errorMessage then
            errorLabel.Text = ""
        end
    end)
end

if not HttpService.HttpEnabled then
    button.Enabled = false
    showError("HttpService is disabled. Please enable it in Game Settings > Security.")
    -- Optionally create a popup here as was in the original code
end

local function saveHistory()
    plugin:SetSetting("history", history)
end

local function addToHistory(userId, username, thumbnailUrl)
    for i, entry in ipairs(history) do
        if entry.userId == userId then
            table.remove(history, i)
            break
        end
    end
    table.insert(history, 1, {userId = userId, username = username, thumbnailUrl = thumbnailUrl})
    if #history > 20 then table.remove(history) end
    saveHistory()
end

local function populateHistory()
    for _, child in ipairs(historySection:GetChildren()) do
        if not child:IsA("UIGridLayout") then child:Destroy() end
    end
    for _, entry in ipairs(history) do
        local item = Instance.new("TextButton")
        item.Name = entry.username
        item.Parent = historySection
        item.Size = UDim2.new(0, 80, 0, 80)
        item.BackgroundColor3 = Color3.fromRGB(50, 50, 50)
        item.BorderSizePixel = 0

        local imageLabel = Instance.new("ImageLabel")
        imageLabel.Parent = item
        imageLabel.Size = UDim2.new(1, 0, 1, -20)
        imageLabel.Image = entry.thumbnailUrl or ""

        local textLabel = Instance.new("TextLabel")
        textLabel.Parent = item
        textLabel.Size = UDim2.new(1, 0, 0, 20)
        textLabel.Position = UDim2.new(0, 0, 1, -20)
        textLabel.Text = entry.username
        textLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
        textLabel.BackgroundTransparency = 1
        textLabel.TextSize = 14

        item.MouseButton1Click:Connect(function()
            userInputTextBox.Text = tostring(entry.userId)
            onSearchButtonClicked()
        end)
    end
end

local function getUserId(username)
    local url = string.format("https://users.roblox.com/v1/users/search?keyword=%s&limit=10", username)
    local success, response = pcall(function()
        return HttpService:GetAsync(url)
    end)
    if success and response then
        local data = HttpService:JSONDecode(response)
        if data and data.data and #data.data > 0 then
            for _, result in ipairs(data.data) do
                if result.hasExactMatch then
                    return result.id
                end
            end
            return data.data[1].id
        end
    else
        showError("Failed to get user ID. Please check the username and your internet connection.")
    end
    return nil
end

local function getUserOutfits(userId)
    local success, response = pcall(function()
        return HttpService:GetAsync(string.format(API_OUTFITS_URL, userId))
    end)
    if success and response then
        local data = HttpService:JSONDecode(response)
        return data and data.data
    else
        showError("Could not retrieve outfits. The user's inventory may be private or a network error occurred.")
    end
    return nil
end

local function getUsername(userId)
    local url = string.format("https://users.roblox.com/v1/users/%d", userId)
    local success, response = pcall(function()
        return HttpService:GetAsync(url)
    end)
    if success and response then
        local data = HttpService:JSONDecode(response)
        return data.name
    end
    return nil
end

local function getUserThumbnailUrl(userId)
    local url = string.format(API_THUMBNAIL_URL, userId)
    local success, response = pcall(function()
        return HttpService:GetAsync(url)
    end)
    if success and response then
        local data = HttpService:JSONDecode(response)
        if data and data.data and #data.data > 0 then
            return data.data[1].imageUrl
        end
    end
    return nil
end

local function getUserAvatarType(userId)
    local url = string.format(API_AVATAR_TYPE_URL, userId)
    local success, response = pcall(function()
        return HttpService:GetAsync(url)
    end)
    if success and response then
        local data = HttpService:JSONDecode(response)
        return data.playerAvatarType
    end
    return "R15" -- Default to R15 if the request fails
end

local function _getRigTypeEnum()
    local rigTypeEnum = Enum.HumanoidRigType.R15
    if selectedRigType == "R6" then
        rigTypeEnum = Enum.HumanoidRigType.R6
    elseif selectedRigType == "Original" then
        if originalRigType == "R6" then
            rigTypeEnum = Enum.HumanoidRigType.R6
        end
    end
    return rigTypeEnum
end

local function displayOutfit()
    if #currentOutfits == 0 then
        outfitInfo.Text = "No outfits found."
        return
    end

    if previewCharacter then
        previewCharacter:Destroy()
        previewCharacter = nil
    end

    local outfit = currentOutfits[currentOutfitIndex]
    local humanoidDescription = game:GetService("Players"):GetHumanoidDescriptionFromOutfitId(outfit.id)

    local rigTypeEnum = _getRigTypeEnum()

    previewCharacter = game:GetService("Players"):CreateHumanoidModelFromDescription(humanoidDescription, rigTypeEnum)
    previewCharacter.Name = "PreviewCharacter"
    previewCharacter.Parent = viewportFrame

    local camera = Instance.new("Camera")
    camera.Parent = viewportFrame
    viewportFrame.CurrentCamera = camera

    local cframe, size = previewCharacter:GetBoundingBox()
    local distance = math.max(size.X, size.Y, size.Z) * 1.5
    camera.CFrame = CFrame.new(cframe.Position + Vector3.new(0, 0, distance), cframe.Position)

    outfitInfo.Text = string.format("%s (%d/%d)", outfit.name, currentOutfitIndex, #currentOutfits)
end

local function updateRadioButtons()
    originalRadio.BackgroundColor3 = selectedRigType == "Original" and Color3.fromRGB(100, 100, 100) or Color3.fromRGB(50, 50, 50)
    r6Radio.BackgroundColor3 = selectedRigType == "R6" and Color3.fromRGB(100, 100, 100) or Color3.fromRGB(50, 50, 50)
    r15Radio.BackgroundColor3 = selectedRigType == "R15" and Color3.fromRGB(100, 100, 100) or Color3.fromRGB(50, 50, 50)
end

-- Event Handlers
local function onSearchButtonClicked()
    loadingLabel.Visible = true
    local text = userInputTextBox.Text
    if text == "" then
        loadingLabel.Visible = false
        return
    end

    local userId = tonumber(text)
    local username = text
    if not userId then
        userId = getUserId(text)
    else
        username = getUsername(userId)
        if not username then
            showError("Failed to get username from ID.")
            loadingLabel.Visible = false
            return
        end
    end

    if userId then
        originalRigType = getUserAvatarType(userId)
        local outfits = getUserOutfits(userId)
        if outfits then
            local thumbnailUrl = getUserThumbnailUrl(userId)
            currentOutfits = outfits
            currentOutfitIndex = 1
            displayOutfit()
            addToHistory(userId, username, thumbnailUrl)
            populateHistory()
        end
    end
    loadingLabel.Visible = false
end

local function onLeftArrowClicked()
    if #currentOutfits > 0 then
        currentOutfitIndex = (currentOutfitIndex - 2 + #currentOutfits) % #currentOutfits + 1
        displayOutfit()
    end
end

local function onRightArrowClicked()
    if #currentOutfits > 0 then
        currentOutfitIndex = currentOutfitIndex % #currentOutfits + 1
        displayOutfit()
    end
end

local function onRigSelectionChanged(rigType)
    selectedRigType = rigType
    updateRadioButtons()
    displayOutfit()
end

local function onImportButtonClicked()
    if #currentOutfits == 0 then
        showError("No outfit to import.")
        return
    end

    local outfit = currentOutfits[currentOutfitIndex]
    local humanoidDescription = game:GetService("Players"):GetHumanoidDescriptionFromOutfitId(outfit.id)

    local rigTypeEnum = _getRigTypeEnum()

    local character = game:GetService("Players"):CreateHumanoidModelFromDescription(humanoidDescription, rigTypeEnum)
    character.Name = outfit.name
    character:SetPrimaryPartCFrame(workspace.CurrentCamera.CFrame * CFrame.new(0, 0, -5))
    character.Parent = workspace
end

local function onToggleButtonClicked()
    widget.Enabled = not widget.Enabled
end

-- Connect Events
button.Click:Connect(onToggleButtonClicked)
searchButton.MouseButton1Click:Connect(onSearchButtonClicked)
leftArrow.MouseButton1Click:Connect(onLeftArrowClicked)
rightArrow.MouseButton1Click:Connect(onRightArrowClicked)
originalRadio.MouseButton1Click:Connect(function() onRigSelectionChanged("Original") end)
r6Radio.MouseButton1Click:Connect(function() onRigSelectionChanged("R6") end)
r15Radio.MouseButton1Click:Connect(function() onRigSelectionChanged("R15") end)
importButton.MouseButton1Click:Connect(onImportButtonClicked)

-- Dummy data for testing
--addToHistory(1, "Roblox", "rbxassetid://123456789")
--addToHistory(2, "Jules", "rbxassetid://987654321")

-- Initial State
populateHistory()
updateRadioButtons()
widget.Enabled = false
