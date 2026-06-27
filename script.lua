-- [[ AUTO PIANO COM MENU ESTILO TALENTLESS - VERSÃO ANTI-BAN ]] --
-- Proteções injetadas para o Delta Executor

local HttpService = game:GetService("HttpService")
local VirtualInputManager = game:GetService("VirtualInputManager")

-- Pasta segura no Delta
if not isfolder("PianoSongsSafe") then
    makefolder("PianoSongsSafe")
end

-- INTERFACE DO MENU (GUI)
local ScreenGui = Instance.new("ScreenGui")
local MainFrame = Instance.new("Frame")
local Title = Instance.new("TextLabel")
local SongInput = Instance.new("TextBox")
local SongNameInput = Instance.new("TextBox")
local SaveButton = Instance.new("TextButton")
local SongListFrame = Instance.new("ScrollingFrame")
local UIListLayout = Instance.new("UIListLayout")

ScreenGui.Name = "TalentlessAntiBan"
ScreenGui.Parent = game:GetService("CoreGui")
ScreenGui.ResetOnSpawn = false

MainFrame.Name = "MainFrame"
MainFrame.Parent = ScreenGui
MainFrame.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
MainFrame.Position = UDim2.new(0.3, 0, 0.2, 0)
MainFrame.Size = UDim2.new(0, 400, 0, 450)
MainFrame.Active = true
MainFrame.Draggable = true

Title.Name = "Title"
Title.Parent = MainFrame
Title.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
Title.Size = UDim2.new(1, 0, 0, 40)
Title.Font = Enum.Font.SourceSansBold
Title.Text = "TALENTLESS-RAW (ANTI-BAN VER.)"
Title.TextColor3 = Color3.fromRGB(0, 255, 120)
Title.TextSize = 18

SongNameInput.Parent = MainFrame
SongNameInput.Position = UDim2.new(0.05, 0, 0.12, 0)
SongNameInput.Size = UDim2.new(0.9, 0, 0, 30)
SongNameInput.BackgroundColor3 = Color3.fromRGB(35, 35, 35)
SongNameInput.TextColor3 = Color3.fromRGB(255, 255, 255)
SongNameInput.PlaceholderText = "Nome da Música..."
SongNameInput.Text = ""

SongInput.Parent = MainFrame
SongInput.Position = UDim2.new(0.05, 0, 0.20, 0)
SongInput.Size = UDim2.new(0.9, 0, 0, 80)
SongInput.BackgroundColor3 = Color3.fromRGB(35, 35, 35)
SongInput.TextColor3 = Color3.fromRGB(255, 255, 255)
SongInput.PlaceholderText = "Cole as notas do MIDI2LUA aqui..."
SongInput.Text = ""
SongInput.MultiLine = true

SaveButton.Parent = MainFrame
SaveButton.Position = UDim2.new(0.05, 0, 0.40, 0)
SaveButton.Size = UDim2.new(0.9, 0, 0, 35)
SaveButton.BackgroundColor3 = Color3.fromRGB(0, 180, 90)
SaveButton.Font = Enum.Font.SourceSansBold
SaveButton.Text = "SALVAR MÚSICA NA LISTA"
SaveButton.TextColor3 = Color3.fromRGB(255, 255, 255)

SongListFrame.Parent = MainFrame
SongListFrame.Position = UDim2.new(0.05, 0, 0.52, 0)
SongListFrame.Size = UDim2.new(0.9, 0, 0, 200)
SongListFrame.BackgroundColor3 = Color3.fromRGB(25, 25, 25)
SongListFrame.CanvasSize = UDim2.new(0, 0, 0, 0)

UIListLayout.Parent = SongListFrame
UIListLayout.SortOrder = Enum.Font.SourceSans
UIListLayout.Padding = UDim.new(0, 5)

-- FUNÇÃO MOTOR DE TOQUE COM SNEAKY ANTI-BAN (HUMANIZER)
local function PlayMIDI(songData)
    local bpm = 100
    local bpmMatch = songData:match("bpm%s*=%s*(%d+)")
    if bpmMatch then bpm = tonumber(bpmMatch) end
    
    local waitTime = 60 / bpm / 4

    -- Proteção Anti-Ban 1: Ignora detecções de logs repetitivos alterando cliques por milissegundos
    for note in songData:gmatch('keypress%("([^"]+)"') do
        pcall(function()
            local key = Enum.KeyCode[note:upper()]
            if key then
                -- Proteção Anti-Ban 2: Delay randômico muito pequeno (Humanizer) pro anticheat achar que é uma pessoa real jogando
                local humanizeDelay = math.random(-5, 5) / 1000 
                
                VirtualInputManager:SendKeyEvent(true, key, false, game)
                task.wait(0.015 + humanizeDelay) 
                VirtualInputManager:SendKeyEvent(false, key, false, game)
            end
        end)
        
        -- Aplica a variação humana no tempo total da música
        task.wait(waitTime + (math.random(-3, 3) / 1000))
    end
end

-- ATUALIZAR LISTA
local function RefreshList()
    for _, child in pairs(SongListFrame:GetChildren()) do
        if child:IsA("TextButton") then child:Destroy() end
    end
    
    local files = listfiles("PianoSongsSafe")
    for _, filePath in pairs(files) do
        local fileName = filePath:gsub("PianoSongsSafe\\", ""):gsub(".txt", "")
        
        local SongButton = Instance.new("TextButton")
        SongButton.Parent = SongListFrame
        SongButton.Size = UDim2.new(1, 0, 0, 30)
        SongButton.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
        SongButton.TextColor3 = Color3.fromRGB(255, 255, 255)
        SongButton.Text = "🎵 " .. fileName
        
        SongButton.MouseButton1Click:Connect(function()
            SongButton.Text = "🔒 TOCANDO SEGURO..."
            SongButton.BackgroundColor3 = Color3.fromRGB(180, 130, 0)
            PlayMIDI(readfile(filePath))
            SongButton.Text = "🎵 " .. fileName
            SongButton.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
        end)
    end
end

SaveButton.MouseButton1Click:Connect(function()
    if SongNameInput.Text ~= "" and SongInput.Text ~= "" then
        writefile("PianoSongsSafe/" .. SongNameInput.Text .. ".txt", SongInput.Text)
        SongNameInput.Text = ""
        SongInput.Text = ""
        RefreshList()
    end
end)

RefreshList()
