-- SPDX-License-Identifier: MIT
---@diagnostic disable: undefined-global
local _G = _G or getfenv()

-- 1. Main Table and Database Initialization
local ElderCoin = {}
_G.ElderCoin = ElderCoin

-- Full 50-Elder Optimal Path Data
-- See if you've already completed this by typing in game where questId is a four digit number from the qID column:
--   /run print(C_QuestLog.IsQuestFlaggedCompleted(questID))
ElderCoin.Data = {
    -- KALIMDOR (North to South)
    {seq=7,  name="Stonespire",    zone="Winterspring",       loc="Everlook",            coords="61, 37",   qID=8672}, -- tested
    {seq=3,  name="Starweave",     zone="Darkshore",          loc="Auberdine",           coords="37, 46",   qID=8721},
    {seq=4,  name="Nightwind",     zone="Felwood",            loc="Jaedenar",            coords="38, 52",   qID=8723},
    {seq=21, name="Ragetotem",     zone="Tanaris",            loc="Southmoon Ruins",     coords="36, 80",   qID=8671},
    {seq=1,  name="Bladeswift",    zone="Darnassus",          loc="Cenarion Enclave",    coords="33, 14",   qID=8718},
    {seq=24, name="Primestone",    zone="Silithus",           loc="Crystal Vale",        coords="23, 11",   qID=8654},
    {seq=12, name="High Mountain", zone="Barrens - South",    loc="Elder High Mountain", coords="45, 57",   qID=8686},
    {seq=13, name="Bloodhoof",     zone="Mulgore",            loc="Bloodhoof Village",   coords="48, 53",   qID=8673},
    {seq=11, name="Windtotem",     zone="Barrens - North",    loc="Ratchet",             coords="62, 36",   qID=8680},
    {seq=48, name="Proudhorn",     zone="Thunder Bluff",      loc="Elder Rise",          coords="72, 23",   qID=8678},
    {seq=6,  name="Brightspear",   zone="Winterspring",       loc="Lake Kel'Theril",     coords="53, 56",   qID=8726},
    {seq=22, name="Thunderhorn",   zone="Un'Goro",            loc="Slithering Scar",     coords="50, 76",   qID=8681},
    {seq=9,  name="Runetotem",     zone="Durotar",            loc="Razor Hill",          coords="54, 44",   qID=8670},
    {seq=20, name="Dreamseer",     zone="Tanaris",            loc="Gadgetzan",           coords="51, 28",   qID=8684},
    {seq=17, name="Skyseer",       zone="Thousand Needles",   loc="Freewind Post",       coords="46, 51",   qID=8682},
    {seq=15, name="Grimtotem",     zone="Feralas",            loc="Lariss Pavilion",     coords="76, 37",   qID=8679},
    {seq=18, name="Morningdew",    zone="Thousand Needles",   loc="Mirage Raceway",      coords="77, 75",   qID=8724},
    {seq=2,  name="Bladeleaf",     zone="Teldrassil",         loc="Dolanaar",            coords="57, 53",   qID=8715},
    {seq=49, name="Darkhorn",      zone="Orgrimmar",          loc="Valley of Wisdom",    coords="41, 33",   qID=8677},
    {seq=5,  name="Riversong",     zone="Ashenvale",          loc="Astranaar",           coords="35, 48",   qID=8725},
    {seq=23, name="Bladesing",     zone="Silithus",           loc="Cenarion Hold",       coords="49, 38",   qID=8719},
    {seq=10, name="Moonwarden",    zone="Barrens - North",    loc="Crossroads",          coords="51, 30",   qID=8717},
    {seq=8,  name="Skygleam",      zone="Azshara",            loc="Ravencrest Monument", coords="72, 85",   qID=8720},
    {seq=14, name="Mistwalker",    zone="Feralas",            loc="Inside The Arena",    coords="43, 67",   qID=8685},

    -- EASTERN KINGDOMS (North to South)
    {seq=46, name="Bronzebeard",   zone="Ironforge",          loc="Mystic Ward",         coords="29, 17",   qID=8866}, -- tested
    {seq=26, name="Moonstrike",    zone="WPL",                loc="Caer Darrow",         coords="69, 73",   qID=8714},
    {seq=43, name="Starglade",     zone="Stranglethorn Vale", loc="Zul'Gurub Entrance",  coords="71, 34",   qID=8716},
    {seq=27, name="Meadowrun",     zone="WPL",                loc="Weeping Cave",        coords="65, 47",   qID=8722},
    {seq=44, name="Winterhoof",    zone="Stranglethorn",      loc="Booty Bay",           coords="27, 74",   qID=8674},
    {seq=45, name="Bellowrage",    zone="Blasted Lands",      loc="Dark Portal",         coords="58, 51",   qID=8647},
    {seq=50, name="Darkcore",      zone="Undercity",          loc="Ruins of Lordaeron",  coords="66, 38",   qID=8648},
    {seq=29, name="Windrun",       zone="EPL",                loc="Crown Guard Tower",   coords="39, 75",   qID=8688},
    {seq=33, name="Silvervein",    zone="Loch Modan",         loc="Thelsamar",           coords="33, 46",   qID=8642},
    {seq=34, name="Goldwell",      zone="Dun Morogh",         loc="Kharanos",            coords="46, 51",   qID=8653},
    {seq=40, name="Stormbrow",     zone="Elwynn",             loc="Goldshire",           coords="39, 63",   qID=8649},
    {seq=35, name="Ironband",      zone="Searing Gorge",      loc="Blackchar Cave",      coords="21, 79",   qID=8651},
    {seq=39, name="Rumblerock",    zone="Burning Steppes",    loc="Dreadmaul Rock",      coords="82, 46",   qID=8636},
    {seq=41, name="Skychaser",     zone="Westfall",           loc="Sentinel Hill",       coords="56, 47",   qID=8675},
    {seq=47, name="Hammershout",   zone="Stormwind",          loc="The Park",            coords="34, 50",   qID=8646},
    {seq=25, name="Graveborn",     zone="Tirisfal",           loc="Brill",               coords="61, 53",   qID=8652},
    {seq=31, name="Highpeak",      zone="Hinterlands",        loc="Creeping Ruin",       coords="50, 48",   qID=8643},
    {seq=32, name="Obsidian",      zone="Silverpine",         loc="The Sepulcher",       coords="44, 41",   qID=8645},
    {seq=28, name="Snowcrown",     zone="EPL",                loc="Light's Hope Chapel", coords="81, 60",   qID=8650},
    {seq=38, name="Dawnstrider",   zone="Burning Steppes",    loc="Flame Crest",         coords="64, 24",   qID=8683},

    -- DUNGEONS
    {seq=42, name="Starsong",      zone="Sunken Temple",      loc="Entrance Circle",      coords="Dungeon", qID=8713},
    {seq=37, name="Stonefort",     zone="LBRS",               loc="Hordemar City",        coords="Dungeon", qID=8644},
    {seq=16, name="Splitrock",     zone="Maraudon",           loc="Rotgrip Area",         coords="Dungeon", qID=8635},
    {seq=19, name="Wildmane",      zone="Zul'Farrak",         loc="Gahz'rilla Pool",      coords="Dungeon", qID=8676},
    {seq=30, name="Farwhisper",    zone="Stratholme (Live)",  loc="Festival Lane",        coords="Dungeon", qID=8727},
    {seq=36, name="Morndeep",      zone="BRD",                loc="Ring of Law",          coords="Dungeon", qID=8619},
}

-- 2. Create the Main Window
local Frame = CreateFrame("Frame", "ElderCoinFrame", UIParent, "BasicFrameTemplateWithInset")
Frame:SetSize(650, 480)
Frame:SetPoint("CENTER", UIParent, "CENTER")
Frame:Hide()
Frame:SetMovable(true)
Frame:EnableMouse(true)
Frame:RegisterForDrag("LeftButton")
Frame:SetScript("OnDragStart", Frame.StartMoving)
Frame:SetScript("OnDragStop", Frame.StopMovingOrSizing)

Frame.title = Frame:CreateFontString(nil, "OVERLAY", "GameFontHighlight")
Frame.title:SetPoint("LEFT", Frame.TitleBg, "LEFT", 5, 0)
Frame.title:SetText("ElderCoin Tracker")

Frame.countText = Frame:CreateFontString(nil, "OVERLAY", "GameFontNormalSmall")
Frame.countText:SetPoint("RIGHT", Frame.TitleBg, "RIGHT", -10, 0)
Frame.countText:SetText("Completed: 0/50")

table.insert(_G.UISpecialFrames, "ElderCoinFrame")

-- 3. Header and Scroll Frame Setup
local currentSort = { col = "seq", reverse = false }

function ElderCoin:SortData(columnKey, forceAscending)
    if forceAscending then
        currentSort.col = columnKey
        currentSort.reverse = false
    elseif currentSort.col == columnKey then
        currentSort.reverse = not currentSort.reverse
    else
        currentSort.col = columnKey
        currentSort.reverse = false
    end

    table.sort(self.Data, function(a, b)
        if not a or not b then return false end

        local valA, valB
        if columnKey == "status" then
            valA = C_QuestLog.IsQuestFlaggedCompleted(a.qID) and 1 or 0
            valB = C_QuestLog.IsQuestFlaggedCompleted(b.qID) and 1 or 0
        else
            valA = a[columnKey]
            valB = b[columnKey]
        end

        if valA == nil then return false end
        if valB == nil then return true end

        if type(valA) == "string" then 
            valA, valB = valA:lower(), valB:lower() 
        end

        if currentSort.reverse then
            return valA > valB
        else
            return valA < valB
        end
    end)
    self:RefreshList()
end

local function CreateHeader(text, width, xOffset, key)
    local h = CreateFrame("Button", nil, Frame, "UIPanelButtonTemplate")
    h:SetText(text)
    h:SetSize(width, 22)
    -- Hard Anchor to Frame to avoid drift to 0,0
    h:SetPoint("TOPLEFT", Frame, "TOPLEFT", 15 + xOffset, -35)
    h:SetScript("OnClick", function() ElderCoin:SortData(key, false) end)
end

CreateHeader("Seq", 40, 0, "seq")
CreateHeader("Name", 100, 40, "name")
CreateHeader("Zone", 110, 140, "zone")
CreateHeader("Location", 150, 250, "loc")
CreateHeader("Coords", 80, 400, "coords")
CreateHeader("Status", 70, 480, "status")

-- Scroll Frame anchored below headers
Frame.ScrollFrame = CreateFrame("ScrollFrame", "ElderCoinScrollFrame", Frame, "UIPanelScrollFrameTemplate")
Frame.ScrollFrame:SetPoint("TOPLEFT", Frame, "TOPLEFT", 10, -60)
Frame.ScrollFrame:SetPoint("BOTTOMRIGHT", Frame, "BOTTOMRIGHT", -30, 10)

-- Content Frame (The container for rows)
Frame.Content = CreateFrame("Frame", "ElderCoinContent", Frame.ScrollFrame)
Frame.Content:SetSize(600, 1050)
Frame.Content:SetPoint("TOPLEFT", Frame.ScrollFrame, "TOPLEFT", 0, 0)
Frame.ScrollFrame:SetScrollChild(Frame.Content)

-- 4. UI Row Generation
function ElderCoin:RefreshList()
    if not self.Rows then self.Rows = {} end
    for _, row in ipairs(self.Rows) do row:Hide() end
    local completedCount = 0

    for i, data in ipairs(self.Data) do
        local row = self.Rows[i]
        if not row then
            row = CreateFrame("Frame", "ElderCoinRow"..i, Frame.Content)
            row:SetSize(600, 20)
            row:SetPoint("TOPLEFT", Frame.Content, "TOPLEFT", 0, -(i-1)*20)
            self.Rows[i] = row

            row.fields = {}
            local function CreateField(x, w)
                local t = row:CreateFontString(nil, "OVERLAY", "GameFontNormalSmall")
                t:SetPoint("LEFT", row, "LEFT", x, 0) 
                t:SetWidth(w)
                t:SetJustifyH("LEFT")
                return t
            end
            row.fields.seq = CreateField(5, 40)
            row.fields.name = CreateField(45, 100)
            row.fields.zone = CreateField(145, 110)
            row.fields.loc = CreateField(255, 150)
            row.fields.coords = CreateField(405, 80)
            row.fields.status = CreateField(485, 70)
        end

        local isDone = C_QuestLog.IsQuestFlaggedCompleted(data.qID)
        if isDone then
            completedCount = completedCount + 1
        end
        row.fields.seq:SetText(data.seq)
        row.fields.name:SetText(data.name)
        row.fields.zone:SetText(data.zone)
        row.fields.loc:SetText(data.loc)
        row.fields.coords:SetText(data.coords)
        row.fields.status:SetText(isDone and "|cff00ff00Done|r" or "|cffff0000Open|r")
        row:Show()
    end

    local color = (completedCount == 50) and "|cff00ff00" or "|cffffffff"
    Frame.countText:SetText(string.format("Completed: %s%d/50|r", color, completedCount))
end

-- 5. Command and Initialization
---@class _G
_G.SLASH_ELDERCOIN1 = "/ec"
_G.SlashCmdList["ELDERCOIN"] = function()
    if ElderCoinFrame:IsShown() then
        ElderCoinFrame:Hide()
    else 
        ElderCoinFrame:Show()
        ElderCoin:RefreshList()
    end
end

-- Create an event listener for live updates
local EventFrame = CreateFrame("Frame")
EventFrame:RegisterEvent("PLAYER_ENTERING_WORLD")
EventFrame:RegisterEvent("QUEST_TURNED_IN") -- Fires when you get a coin

EventFrame:SetScript("OnEvent", function(self, event, ...)
    if event == "PLAYER_ENTERING_WORLD" then
        print("|cff00ff00ElderCoin:|r Ready. Type /ec to begin.")
        ElderCoin:SortData("seq", true) -- force Ascending order on load
    elseif event == "QUEST_TURNED_IN" then
        -- If the UI is open, refresh it immediately to show the new "Done" status
        if ElderCoinFrame:IsShown() then
            C_Timer.After(0.5, function() ElderCoin:RefreshList() end)
        end
    end
end)

-- Identify the real Quest ID when submitting the Elder quest.
local ElderDetector = CreateFrame("Frame")
ElderDetector:RegisterEvent("QUEST_DETAIL")   -- Fires when first looking at quest text
ElderDetector:SetScript("OnEvent", function(self, event)
    local questID = GetQuestID()
    local questName = GetTitleText()

    -- Filter to ensure we only care about Elders
    if questName and (questName:find("the Elder") or questName:find("Elder ")) then
        if questID and questID > 0 then
            print("|cffffff00[ElderCoin Data]|r Found: |cff00ff00" .. questName .. "|r (ID: |cff00ff00" .. questID .. "|r)")
        end
    end
end)

-- Separate event for the "Complete" button screen
local CompleteDetector = CreateFrame("Frame")
CompleteDetector:RegisterEvent("QUEST_COMPLETE")
CompleteDetector:SetScript("OnEvent", function()
    local questID = GetQuestID()
    local questName = GetTitleText()
    if questName and (questName:find("the Elder") or questName:find("Elder ")) then
        print("|cffffff00[ElderCoin Data]|r Finalizing: |cff00ff00" .. questName .. "|r (ID: |cff00ff00" .. questID .. "|r)")
    end
end)