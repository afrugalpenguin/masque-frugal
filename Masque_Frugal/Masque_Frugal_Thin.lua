local Masque = LibStub("Masque", true)
if not Masque or not Masque:GetSkin("Frugal") then return end

-- Thin and Medium: Frugal with a thinner border. They inherit everything from "Frugal"
-- (Template) and only swap the border texture and enlarge the icon to fill the space.
local ADDON_PATH = [[Interface\AddOns\Masque_Frugal\Textures\]]

local function AddVariant(name, border, iconSize, description)
    local tex = ADDON_PATH .. border
    local function Edge(color)
        return {Texture = tex, Color = color or {1, 1, 1, 1}, Width = 36, Height = 36}
    end

    Masque:AddSkin(name, {
        Template = "Frugal",
        Shape = "Square",

        -- [ Info ]
        Author = "A Frugalpenguin",
        Description = description,
        Version = "1.2.0",
        Websites = {},

        -- [ Skin ]
        Icon = {
            TexCoords = {0.07, 0.93, 0.07, 0.93},
            Width = iconSize,
            Height = iconSize,
        },
        Normal = Edge(),
        Border = Edge(),
        NewItem = Edge(),
        Checked = Edge({0, 0.8, 0.9, 1}),
        Highlight = Edge({1, 1, 1, 0.5}),
        NewAction = Edge({1, 1, 0.8, 1}),
        AutoCastable = Edge({1, 1, 0, 1}),
        QuestBorder = {
            Border = tex,
            Texture = tex,
            Color = {1, 0.8, 0, 1},
            Width = 36,
            Height = 36,
        },
    })
end

AddVariant("Frugal Thin", "BorderThin", 35, "Frugal with a 1 pixel border.")
AddVariant("Frugal Medium", "BorderMedium", 34, "Frugal with a 1.5 pixel border.")
