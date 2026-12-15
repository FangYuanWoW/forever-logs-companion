-- Zones.lua
-- Default monitored zone list. User-editable via the settings window.
-- Case-insensitive match against GetInstanceInfo() / GetZoneText().
--
-- The Forever Logs dungeon and raid roster. Where the site splits or renames
-- an instance (Dire Maul - East, Temple of Ahn'Qiraj, Hyjal Summit), the
-- client's own map name is listed as well, because that is what
-- GetInstanceInfo() returns inside. Both forms coexist harmlessly.

local _, FLC = ...

FLC.DEFAULT_ZONES = {}
for _, name in ipairs({
  -- Raids
  "Molten Core",
  "Onyxia's Lair",
  "Blackwing Lair",
  "Zul'Gurub",
  "Ruins of Ahn'Qiraj",
  "Temple of Ahn'Qiraj", "Ahn'Qiraj Temple",
  "The Crystal Vale",
  "The Tainted Scar",
  "Hyjal Summit", "Hyjal Crater",
  "The Barrow Deeps",

  -- 5-man dungeons
  "Ragefire Chasm",
  "Deadmines",
  "Wailing Caverns",
  "Shadowfang Keep",
  "Blackfathom Deeps",
  "The Stockade", "Stormwind Stockade",
  "Gnomeregan",
  "Razorfen Kraul",
  "Scarlet Monastery",
  "Razorfen Downs",
  "Uldaman",
  "Zul'Farrak",
  "Maraudon",
  "Sunken Temple",
  "Blackrock Depths",
  "Blackrock Spire", "Lower Blackrock Spire", "Upper Blackrock Spire",
  "Dire Maul",
  "Scholomance",
  "Stratholme",

  -- WoW Forever dungeons
  "City of Dalaran",
  "Excavation Site: Wetlands",
  "Ruins of Lordaeron",
  "The Hall of Thanes",
}) do
  FLC.DEFAULT_ZONES[name] = true
end

-- Outdoor world-boss zones report instanceType "none", so the "Log raids and
-- world bosses" switch recognises them by name instead.
FLC.OUTDOOR_RAID_ZONES = {
  ["the tainted scar"] = true,
}

-- German instance names from Map, AreaTable and the dungeon finder. Require
-- an instance for these names because some also appear outside their portal.
FLC.GERMAN_INSTANCE_ZONES = {}
local isGermanClient = GetLocale() == "deDE"
for _, name in ipairs({
  -- Raids
  "Geschmolzener Kern",
  "Onyxias Hort",
  "Pechschwingenhort",
  "Ruinen von Ahn'Qiraj",
  "Tempel von Ahn'Qiraj",
  "Hyjalgipfel",
  "Die Tiefengrabhügel", "Tiefengrabhügel",

  -- 5-man dungeons
  "Ragefireabgrund", "Flammenschlund", "Der Flammenschlund",
  "Todesminen", "Die Todesminen",
  "Höhlen des Wehklagens", "Die Höhlen des Wehklagens",
  "Burg Shadowfang", "Burg Schattenfang",
  "Blackfathom-Tiefe",
  "Verlies von Stormwind", "Das Verlies",
  "Kral von Razorfen", "Der Kral von Razorfen",
  "Scharlachrotes Kloster", "Das Scharlachrote Kloster",
  "Hügel von Razorfen", "Die Hügel von Razorfen",
  "Versunkener Tempel", "Der Tempel von Atal'Hakkar",
  "Blackrocktiefen", "Schwarzfelstiefen",
  "Blackrockspitze", "Untere Blackrockspitze", "Obere Blackrockspitze",
  "Untere Schwarzfelsspitze", "Obere Schwarzfelsspitze",
  "Düsterbruch",

  -- WoW Forever dungeons
  "Dalaran", "Stadt Dalaran",
  "Ausgrabungsstätte: Sumpfland", "Ausgrabungsstätte",
  "Ruinen von Lordaeron", "Die Ruinen von Lordaeron",
  "Die Halle der Thanen", "Halle der Thanen",
}) do
  FLC.GERMAN_INSTANCE_ZONES[name:lower()] = true
  if isGermanClient then FLC.DEFAULT_ZONES[name] = true end
end

if isGermanClient then
  -- German names for the existing zones that can be reported outdoors.
  FLC.DEFAULT_ZONES["Kristalltal"] = true
  FLC.DEFAULT_ZONES["Das Kristalltal"] = true
  FLC.DEFAULT_ZONES["Faulende Narbe"] = true
  FLC.DEFAULT_ZONES["Die Faulende Narbe"] = true
  FLC.DEFAULT_ZONES["Hyjalkrater"] = true
  FLC.DEFAULT_ZONES["Der Hyjalkrater"] = true
end
FLC.OUTDOOR_RAID_ZONES["faulende narbe"] = true
FLC.OUTDOOR_RAID_ZONES["die faulende narbe"] = true
