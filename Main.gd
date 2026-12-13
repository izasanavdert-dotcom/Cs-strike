extends Node3D

# CS 2 Mobile — Complete 3D Self-Contained Godot 4 Project
# Features: CS2-style Menu (Play / Inventory / Settings), Skins for all guns + Butterfly & M9 Bayonet,
# Crosshair & Sensitivity settings, HUD Button Layout + Size + Opacity Editor,
# Specific Grenade Selector (HE, Flash, Smoke, Molly), 5v5 & 10v10, Dust 2 / Mirage / Inferno.

const MAP_SCALE := 0.04
const MAP_W := 96.0
const MAP_H := 80.0
const WIN_ROUNDS := 5
const BUY_DURATION := 40.0
const HUD_CFG_PATH := "user://hud_layout.cfg"
const SETTINGS_CFG_PATH := "user://settings.cfg"

const WEAPONS := {
	"gren_he":    {"name": "Осколочная (HE)",   "slot": "grenade", "price": 300,  "dmg": 0,   "rate": 0.5,  "mag": 0,  "res": 0,   "reload": 0.0, "spread": 0.0,   "range": 2.0,  "speed": 6.6, "pellets": 1, "auto": false},
	"gren_flash": {"name": "Световая (Flash)",   "slot": "grenade", "price": 200,  "dmg": 0,   "rate": 0.5,  "mag": 0,  "res": 0,   "reload": 0.0, "spread": 0.0,   "range": 2.0,  "speed": 6.6, "pellets": 1, "auto": false},
	"gren_smoke": {"name": "Дымовая (Smoke)",    "slot": "grenade", "price": 300,  "dmg": 0,   "rate": 0.5,  "mag": 0,  "res": 0,   "reload": 0.0, "spread": 0.0,   "range": 2.0,  "speed": 6.6, "pellets": 1, "auto": false},
	"gren_molly": {"name": "Молотов (Molly)",    "slot": "grenade", "price": 400,  "dmg": 0,   "rate": 0.5,  "mag": 0,  "res": 0,   "reload": 0.0, "spread": 0.0,   "range": 2.0,  "speed": 6.6, "pellets": 1, "auto": false},
	"knife":     {"name": "Нож (Стандарт)", "slot": "knife",   "price": 0,    "dmg": 45,  "rate": 0.45, "mag": 0,  "res": 0,   "reload": 0.0, "spread": 0.0,   "range": 2.6,  "speed": 6.8, "pellets": 1, "auto": false},
	"butterfly": {"name": "Нож-бабочка",    "slot": "knife",   "price": 0,    "dmg": 48,  "rate": 0.42, "mag": 0,  "res": 0,   "reload": 0.0, "spread": 0.0,   "range": 2.7,  "speed": 6.9, "pellets": 1, "auto": false},
	"bayonet":   {"name": "Штык-нож M9",    "slot": "knife",   "price": 0,    "dmg": 50,  "rate": 0.46, "mag": 0,  "res": 0,   "reload": 0.0, "spread": 0.0,   "range": 2.8,  "speed": 6.8, "pellets": 1, "auto": false},
	"karambit":  {"name": "Керамбит",       "slot": "knife",   "price": 0,    "dmg": 48,  "rate": 0.42, "mag": 0,  "res": 0,   "reload": 0.0, "spread": 0.0,   "range": 2.6,  "speed": 6.9, "pellets": 1, "auto": false},
	"talon":     {"name": "Коготь (Talon)", "slot": "knife",   "price": 0,    "dmg": 48,  "rate": 0.43, "mag": 0,  "res": 0,   "reload": 0.0, "spread": 0.0,   "range": 2.6,  "speed": 6.9, "pellets": 1, "auto": false},
	"ursus":     {"name": "Нож Ursus",      "slot": "knife",   "price": 0,    "dmg": 47,  "rate": 0.44, "mag": 0,  "res": 0,   "reload": 0.0, "spread": 0.0,   "range": 2.7,  "speed": 6.8, "pellets": 1, "auto": false},
	"skeleton":  {"name": "Скелетный нож",  "slot": "knife",   "price": 0,    "dmg": 46,  "rate": 0.42, "mag": 0,  "res": 0,   "reload": 0.0, "spread": 0.0,   "range": 2.6,  "speed": 6.9, "pellets": 1, "auto": false},
	"glock":     {"name": "Glock-18",       "slot": "pistol",  "price": 0,    "dmg": 22,  "rate": 0.18, "mag": 20, "res": 80,  "reload": 1.4, "spread": 0.03,  "range": 35.0, "speed": 6.0, "pellets": 1, "auto": false},
	"usps":      {"name": "USP-S",          "slot": "pistol",  "price": 0,    "dmg": 26,  "rate": 0.20, "mag": 12, "res": 48,  "reload": 1.4, "spread": 0.02,  "range": 38.0, "speed": 6.0, "pellets": 1, "auto": false},
	"p250":      {"name": "P250",           "slot": "pistol",  "price": 300,  "dmg": 32,  "rate": 0.21, "mag": 13, "res": 52,  "reload": 1.4, "spread": 0.022, "range": 38.0, "speed": 6.0, "pellets": 1, "auto": false},
	"deagle":    {"name": "Desert Eagle",   "slot": "pistol",  "price": 700,  "dmg": 56,  "rate": 0.36, "mag": 7,  "res": 35,  "reload": 1.7, "spread": 0.015, "range": 45.0, "speed": 5.8, "pellets": 1, "auto": false},
	"fiveseven": {"name": "Five-SeveN",     "slot": "pistol",  "price": 500,  "dmg": 34,  "rate": 0.17, "mag": 20, "res": 100, "reload": 1.5, "spread": 0.019, "range": 40.0, "speed": 6.0, "pellets": 1, "auto": false},
	"tec9":      {"name": "Tec-9",          "slot": "pistol",  "price": 500,  "dmg": 33,  "rate": 0.15, "mag": 18, "res": 90,  "reload": 1.6, "spread": 0.025, "range": 36.0, "speed": 6.2, "pellets": 1, "auto": false},
	"cz75":      {"name": "CZ75-Auto",      "slot": "pistol",  "price": 500,  "dmg": 28,  "rate": 0.10, "mag": 12, "res": 12,  "reload": 1.8, "spread": 0.032, "range": 32.0, "speed": 6.0, "pellets": 1, "auto": true},
	"dualies":   {"name": "Dual Berettas",  "slot": "pistol",  "price": 300,  "dmg": 27,  "rate": 0.12, "mag": 30, "res": 120, "reload": 1.9, "spread": 0.028, "range": 36.0, "speed": 6.0, "pellets": 1, "auto": false},
	"mac10":     {"name": "MAC-10",         "slot": "primary", "price": 1050, "dmg": 19,  "rate": 0.075,"mag": 30, "res": 120, "reload": 1.6, "spread": 0.055, "range": 26.0, "speed": 6.2, "pellets": 1, "auto": true},
	"mp9":       {"name": "MP9",            "slot": "primary", "price": 1250, "dmg": 21,  "rate": 0.08, "mag": 30, "res": 120, "reload": 1.6, "spread": 0.045, "range": 28.0, "speed": 6.1, "pellets": 1, "auto": true},
	"nova":      {"name": "Nova",           "slot": "primary", "price": 1050, "dmg": 24,  "rate": 0.88, "mag": 8,  "res": 32,  "reload": 2.2, "spread": 0.055, "range": 22.0, "speed": 5.8, "pellets": 7, "auto": false},
	"sawedoff":  {"name": "Sawed-Off",      "slot": "primary", "price": 1100, "dmg": 26,  "rate": 0.85, "mag": 7,  "res": 32,  "reload": 2.2, "spread": 0.095, "range": 15.0, "speed": 5.8, "pellets": 7, "auto": false},
	"mag7":      {"name": "MAG-7",          "slot": "primary", "price": 1300, "dmg": 28,  "rate": 0.85, "mag": 5,  "res": 32,  "reload": 2.1, "spread": 0.068, "range": 18.0, "speed": 5.8, "pellets": 7, "auto": false},
	"xm1014":    {"name": "XM1014",         "slot": "primary", "price": 2000, "dmg": 18,  "rate": 0.38, "mag": 7,  "res": 35,  "reload": 2.1, "spread": 0.085, "range": 18.0, "speed": 5.6, "pellets": 5, "auto": true},
	"galil":     {"name": "Galil AR",       "slot": "primary", "price": 1800, "dmg": 30,  "rate": 0.095,"mag": 35, "res": 105, "reload": 1.9, "spread": 0.03,  "range": 46.0, "speed": 5.6, "pellets": 1, "auto": true},
	"famas":     {"name": "FAMAS",          "slot": "primary", "price": 2050, "dmg": 30,  "rate": 0.09, "mag": 25, "res": 100, "reload": 1.9, "spread": 0.025, "range": 46.0, "speed": 5.7, "pellets": 1, "auto": true},
	"ak47":      {"name": "AK-47",          "slot": "primary", "price": 2700, "dmg": 36,  "rate": 0.10, "mag": 30, "res": 90,  "reload": 1.9, "spread": 0.025, "range": 50.0, "speed": 5.5, "pellets": 1, "auto": true},
	"m4a1s":     {"name": "M4A1-S",         "slot": "primary", "price": 2900, "dmg": 33,  "rate": 0.095,"mag": 25, "res": 75,  "reload": 1.8, "spread": 0.018, "range": 50.0, "speed": 5.7, "pellets": 1, "auto": true},
	"aug":       {"name": "AUG",            "slot": "primary", "price": 3300, "dmg": 34,  "rate": 0.095,"mag": 30, "res": 90,  "reload": 2.0, "spread": 0.016, "range": 55.0, "speed": 5.5, "pellets": 1, "auto": true},
	"ssg08":     {"name": "SSG 08 (Scout)", "slot": "primary", "price": 1700, "dmg": 78,  "rate": 1.15, "mag": 10, "res": 90,  "reload": 2.3, "spread": 0.002, "range": 135.0,"speed": 6.4, "pellets": 1, "auto": false},
	"awp":       {"name": "AWP",            "slot": "primary", "price": 4750, "dmg": 115, "rate": 1.25, "mag": 5,  "res": 20,  "reload": 2.3, "spread": 0.002, "range": 85.0, "speed": 4.9, "pellets": 1, "auto": false}
}

const SKINS := {
	"default":     {"name": "Стандарт",           "rarity": Color(0.65, 0.68, 0.74), "main": Color(0.22, 0.24, 0.28), "accent": Color(0.42, 0.30, 0.18), "metal": 0.35},
	"asiimov":     {"name": "Asiimov",            "rarity": Color(0.95, 0.35, 0.25), "main": Color(0.94, 0.94, 0.96), "accent": Color(0.96, 0.45, 0.06), "metal": 0.20},
	"redline":     {"name": "Redline",            "rarity": Color(0.85, 0.28, 0.65), "main": Color(0.11, 0.12, 0.14), "accent": Color(0.88, 0.12, 0.14), "metal": 0.45},
	"fade":        {"name": "Fade (Градиент)",    "rarity": Color(0.95, 0.65, 0.18), "main": Color(0.92, 0.36, 0.62), "accent": Color(0.98, 0.72, 0.16), "metal": 0.75},
	"doppler":     {"name": "Doppler (Волны)",    "rarity": Color(0.92, 0.25, 0.35), "main": Color(0.14, 0.22, 0.62), "accent": Color(0.55, 0.15, 0.68), "metal": 0.80},
	"slaughter":   {"name": "Slaughter",          "rarity": Color(0.90, 0.22, 0.22), "main": Color(0.72, 0.12, 0.14), "accent": Color(0.92, 0.28, 0.24), "metal": 0.65},
	"hyperbeast":  {"name": "Hyper Beast",        "rarity": Color(0.92, 0.30, 0.30), "main": Color(0.16, 0.56, 0.72), "accent": Color(0.92, 0.32, 0.48), "metal": 0.30},
	"dragonlore":  {"name": "Dragon Lore",        "rarity": Color(0.96, 0.72, 0.14), "main": Color(0.78, 0.62, 0.22), "accent": Color(0.16, 0.38, 0.24), "metal": 0.55},
	"casehard":    {"name": "Case Hardened",      "rarity": Color(0.55, 0.38, 0.92), "main": Color(0.24, 0.48, 0.85), "accent": Color(0.84, 0.66, 0.28), "metal": 0.82},
	"printstream": {"name": "Printstream",        "rarity": Color(0.95, 0.35, 0.30), "main": Color(0.95, 0.96, 0.98), "accent": Color(0.12, 0.13, 0.16), "metal": 0.25},
	"emerald":     {"name": "Gamma Emerald",      "rarity": Color(0.20, 0.88, 0.45), "main": Color(0.10, 0.65, 0.32), "accent": Color(0.28, 0.92, 0.52), "metal": 0.82},
	"blaze":       {"name": "Blaze (Пламя)",      "rarity": Color(0.96, 0.45, 0.10), "main": Color(0.12, 0.12, 0.14), "accent": Color(0.98, 0.48, 0.06), "metal": 0.55},
	"cobalt":      {"name": "Cobalt Disruption",  "rarity": Color(0.28, 0.46, 0.95), "main": Color(0.12, 0.24, 0.68), "accent": Color(0.45, 0.68, 0.98), "metal": 0.78},
	"codered":     {"name": "Code Red",           "rarity": Color(0.92, 0.18, 0.22), "main": Color(0.84, 0.12, 0.16), "accent": Color(0.94, 0.94, 0.96), "metal": 0.35},
	"killconf":    {"name": "Kill Confirmed",     "rarity": Color(0.92, 0.20, 0.24), "main": Color(0.76, 0.12, 0.16), "accent": Color(0.92, 0.88, 0.78), "metal": 0.30},
	"orion":       {"name": "Orion",              "rarity": Color(0.86, 0.35, 0.78), "main": Color(0.16, 0.17, 0.20), "accent": Color(0.96, 0.52, 0.08), "metal": 0.50},
	"cortex":      {"name": "Cortex",             "rarity": Color(0.92, 0.36, 0.68), "main": Color(0.22, 0.24, 0.28), "accent": Color(0.94, 0.42, 0.72), "metal": 0.40},
	"waterelem":   {"name": "Water Elemental",    "rarity": Color(0.88, 0.32, 0.52), "main": Color(0.12, 0.48, 0.84), "accent": Color(0.94, 0.28, 0.28), "metal": 0.32},
	"neonoir":     {"name": "Neo-Noir",           "rarity": Color(0.92, 0.28, 0.76), "main": Color(0.14, 0.13, 0.20), "accent": Color(0.86, 0.26, 0.74), "metal": 0.28},
	"fireserpent": {"name": "Fire Serpent",       "rarity": Color(0.94, 0.28, 0.28), "main": Color(0.20, 0.44, 0.28), "accent": Color(0.86, 0.68, 0.22), "metal": 0.42},
	"bloodsport":  {"name": "Bloodsport",         "rarity": Color(0.95, 0.22, 0.22), "main": Color(0.86, 0.14, 0.18), "accent": Color(0.95, 0.95, 0.96), "metal": 0.30},
	"vulcan":      {"name": "Vulcan",             "rarity": Color(0.92, 0.26, 0.26), "main": Color(0.92, 0.94, 0.96), "accent": Color(0.14, 0.64, 0.92), "metal": 0.30},
	"neonrider":   {"name": "Neon Rider",         "rarity": Color(0.92, 0.26, 0.82), "main": Color(0.86, 0.22, 0.68), "accent": Color(0.18, 0.86, 0.92), "metal": 0.38},
	"gungnir":     {"name": "Gungnir",            "rarity": Color(0.95, 0.25, 0.25), "main": Color(0.22, 0.56, 0.88), "accent": Color(0.86, 0.90, 0.96), "metal": 0.65},
	"medusa":      {"name": "Medusa",             "rarity": Color(0.92, 0.25, 0.25), "main": Color(0.10, 0.32, 0.38), "accent": Color(0.68, 0.78, 0.46), "metal": 0.45},
	"hotrod":      {"name": "Hot Rod",            "rarity": Color(0.86, 0.32, 0.76), "main": Color(0.82, 0.08, 0.12), "accent": Color(0.18, 0.18, 0.20), "metal": 0.88},
	"goldencoil":  {"name": "Golden Coil",        "rarity": Color(0.94, 0.28, 0.28), "main": Color(0.12, 0.12, 0.14), "accent": Color(0.88, 0.68, 0.16), "metal": 0.62},
	"tigertooth":  {"name": "Tiger Tooth",        "rarity": Color(0.96, 0.72, 0.14), "main": Color(0.94, 0.66, 0.10), "accent": Color(0.32, 0.20, 0.06), "metal": 0.85},
	"crimsonweb":  {"name": "Crimson Web",        "rarity": Color(0.92, 0.20, 0.22), "main": Color(0.62, 0.08, 0.10), "accent": Color(0.10, 0.10, 0.12), "metal": 0.52},
	"marblefade":  {"name": "Marble Fade",        "rarity": Color(0.96, 0.65, 0.18), "main": Color(0.84, 0.18, 0.22), "accent": Color(0.18, 0.46, 0.88), "metal": 0.82},
	"lore":        {"name": "Lore",               "rarity": Color(0.96, 0.72, 0.14), "main": Color(0.84, 0.66, 0.18), "accent": Color(0.16, 0.42, 0.22), "metal": 0.78},
	"mecha":       {"name": "Mecha Industries",   "rarity": Color(0.90, 0.32, 0.68), "main": Color(0.92, 0.93, 0.95), "accent": Color(0.86, 0.18, 0.18), "metal": 0.25},
	"cyrex":       {"name": "Cyrex",              "rarity": Color(0.92, 0.28, 0.28), "main": Color(0.14, 0.15, 0.18), "accent": Color(0.88, 0.16, 0.18), "metal": 0.32}
}

const WEAPON_SKINS := {
	"butterfly": ["default", "doppler", "fade", "tigertooth", "marblefade", "slaughter", "crimsonweb", "lore", "emerald"],
	"karambit":  ["default", "fade", "doppler", "tigertooth", "marblefade", "crimsonweb", "casehard", "lore", "emerald"],
	"bayonet":   ["default", "slaughter", "doppler", "fade", "marblefade", "tigertooth", "crimsonweb", "lore", "emerald"],
	"talon":     ["default", "casehard", "fade", "doppler", "tigertooth", "marblefade", "slaughter", "crimsonweb"],
	"skeleton":  ["default", "emerald", "fade", "casehard", "slaughter", "crimsonweb"],
	"ursus":     ["default", "slaughter", "fade", "doppler", "tigertooth", "marblefade", "casehard"],
	"knife":     ["default", "fade", "doppler", "crimsonweb", "emerald"],
	"ak47":      ["default", "redline", "fireserpent", "vulcan", "bloodsport", "neonrider", "casehard", "asiimov"],
	"m4a1s":     ["default", "printstream", "hyperbeast", "hotrod", "goldencoil", "cyrex", "mecha"],
	"awp":       ["default", "asiimov", "dragonlore", "gungnir", "medusa", "hyperbeast", "neonoir"],
	"ssg08":     ["default", "dragonlore", "bloodsport", "neonoir", "redline"],
	"aug":       ["default", "casehard", "hotrod", "mecha", "goldencoil"],
	"famas":     ["default", "asiimov", "mecha", "neonoir", "codered"],
	"galil":     ["default", "redline", "fireserpent", "orion", "crimsonweb"],
	"mac10":     ["default", "fade", "neonrider", "hotrod", "goldencoil"],
	"mp9":       ["default", "hyperbeast", "hotrod", "vulcan", "cobalt"],
	"nova":      ["default", "hyperbeast", "blaze", "casehard", "asiimov"],
	"sawedoff":  ["default", "crimsonweb", "orion", "slaughter", "blaze"],
	"mag7":      ["default", "cobalt", "hotrod", "mecha", "goldencoil"],
	"xm1014":    ["default", "redline", "blaze", "emerald", "asiimov"],
	"deagle":    ["default", "printstream", "blaze", "codered", "cobalt", "emerald"],
	"usps":      ["default", "printstream", "killconf", "orion", "cortex", "neonoir"],
	"glock":     ["default", "fade", "waterelem", "neonoir", "emerald", "vulcan"],
	"p250":      ["default", "asiimov", "redline", "cyrex", "cobalt"],
	"fiveseven": ["default", "casehard", "hyperbeast", "neonoir", "crimsonweb"],
	"tec9":      ["default", "asiimov", "blaze", "hotrod", "emerald"],
	"cz75":      ["default", "vulcan", "tigertooth", "redline", "cyrex"],
	"dualies":   ["default", "cobalt", "emerald", "codered", "marblefade"]
}

const GRENADES := {
	"he":    {"name": "Осколочная (HE)", "short": "HE",    "price": 300, "color": Color(0.92, 0.22, 0.22)},
	"flash": {"name": "Световая",        "short": "FLASH", "price": 200, "color": Color(0.95, 0.95, 0.98)},
	"smoke": {"name": "Дымовая",         "short": "SMOKE", "price": 300, "color": Color(0.58, 0.64, 0.70)},
	"molly": {"name": "Молотов",         "short": "MOLLY", "price": 400, "color": Color(0.98, 0.48, 0.10)}
}

const MAPS := {
	"dust2": {
		"title": "Dust 2",
		"floor_col": Color(0.81, 0.70, 0.52),
		"wall_col": Color(0.69, 0.57, 0.41),
		"trim_col": Color(0.55, 0.43, 0.29),
		"box_col": Color(0.54, 0.37, 0.21),
		"walls": [
			[0, 0, 2400, 40, 5.6, "wall"], [0, 1960, 2400, 40, 5.6, "wall"],
			[0, 0, 40, 2000, 5.6, "wall"], [2360, 0, 40, 2000, 5.6, "wall"],
			# T-Spawn & Suicide / Outside Long divider
			[560, 1360, 320, 240, 4.6, "wall"], [1180, 1320, 240, 280, 4.6, "wall"],
			# Outside Tunnels -> Upper Tunnels -> Lower Tunnels -> B Plat
			[40, 1080, 140, 480, 4.6, "wall"], [440, 1080, 240, 340, 4.6, "wall"],
			[440, 720, 240, 260, 4.6, "wall"], [40, 700, 130, 180, 4.6, "wall"],
			[620, 500, 130, 320, 4.6, "wall"], [620, 180, 130, 220, 4.6, "wall"],
			# B-Site (Back Plat, Window, Double Stack, Big Box, Car, Closet, B Doors)
			[180, 240, 95, 95, 2.2, "box"], [380, 230, 95, 85, 2.0, "box"],
			[320, 420, 105, 95, 1.9, "box"], [360, 620, 95, 75, 1.6, "box"],
			# Middle (Green Box, Xbox, Mid Doors) & CT-Mid (Scaffolding)
			[880, 980, 140, 320, 4.6, "wall"], [1360, 960, 160, 300, 4.6, "wall"],
			[960, 1140, 75, 75, 1.7, "box"], [1080, 820, 85, 85, 1.85, "box"],
			[980, 580, 110, 44, 4.0, "door"], [1170, 580, 110, 44, 4.0, "door"],
			[900, 220, 140, 130, 4.6, "wall"], [1440, 260, 160, 140, 4.6, "wall"], [1120, 160, 100, 75, 1.75, "box"],
			# Catwalk -> Cat -> Stairs -> Short A
			[1320, 680, 260, 120, 4.6, "wall"], [1620, 520, 110, 240, 4.6, "wall"],
			# Outside Long -> Pit -> Long A Doors -> Blue Box -> Car -> Cross -> A-Site
			[1660, 1220, 250, 200, 4.6, "wall"], [2120, 1220, 240, 200, 4.6, "wall"],
			[1925, 1320, 75, 36, 4.0, "door"], [1680, 840, 160, 240, 4.6, "wall"],
			[1820, 920, 95, 95, 1.9, "box"], [2160, 760, 95, 95, 1.9, "box"],
			[1880, 340, 95, 95, 2.2, "box"], [2060, 220, 85, 85, 1.9, "box"], [2190, 420, 80, 80, 1.65, "box"]
		],
		"sites": {"A": Rect2(1800, 160, 480, 380), "B": Rect2(140, 140, 480, 420)},
		"spawns": {"T": Rect2(560, 1680, 760, 240), "CT": Rect2(1260, 45, 360, 160)},
		"callouts": [
			["T-SPAWN", Vector2(940, 1800)], ["OUTSIDE TUNNELS", Vector2(280, 1480)],
			["UPPER TUNNELS", Vector2(260, 920)], ["LOWER TUNNELS", Vector2(680, 760)],
			["B-PLAT", Vector2(320, 300)], ["CT-MID", Vector2(880, 360)],
			["CT SPAWN", Vector2(1420, 120)], ["MIDDLE", Vector2(1140, 940)],
			["TOP MID", Vector2(1120, 1240)], ["CATWALK / SHORT A", Vector2(1580, 620)],
			["LONG A", Vector2(2040, 960)], ["PIT", Vector2(2080, 1460)],
			["A-SITE / GOOSE", Vector2(2020, 320)]
		],
		"waypoints": [
			Vector2(940, 1800), Vector2(1060, 1440), Vector2(360, 1520), Vector2(260, 1180),
			Vector2(260, 820), Vector2(340, 360), Vector2(1140, 980), Vector2(1120, 480),
			Vector2(1440, 880), Vector2(1660, 420), Vector2(1980, 1540), Vector2(2020, 1080),
			Vector2(2040, 640), Vector2(2020, 320), Vector2(1400, 120), Vector2(740, 420), Vector2(1620, 200)
		],
		"graph": {
			0:[1,2,10], 1:[0,2,6,10], 2:[0,1,3], 3:[2,4], 4:[3,5], 5:[4,15],
			6:[1,7,8], 7:[6,14,15,16], 8:[6,9], 9:[8,13,16], 10:[0,1,11],
			11:[10,12], 12:[11,13], 13:[9,12,16], 14:[7,15,16], 15:[5,7,14], 16:[7,9,13,14]
		},
		"lanes": {"A_LONG": 13, "A_SHORT": 9, "MID": 7, "B_TUN": 5}
	},
	"mirage": {
		"title": "Mirage",
		"floor_col": Color(0.79, 0.68, 0.54),
		"wall_col": Color(0.76, 0.56, 0.42),
		"trim_col": Color(0.58, 0.34, 0.22),
		"box_col": Color(0.49, 0.33, 0.21),
		"walls": [
			[0, 0, 2400, 40, 5.8, "wall"], [0, 1960, 2400, 40, 5.8, "wall"],
			[0, 0, 40, 2000, 5.8, "wall"], [2360, 0, 40, 2000, 5.8, "wall"],
			# Blueprint Mirage: T Spawn (Right), TV/House/T Apps (Top-Right), B Apps (Top-Left)
			[1820, 420, 180, 680, 4.8, "wall"], [1360, 320, 240, 380, 4.8, "wall"],
			[620, 140, 440, 140, 4.8, "wall"], [960, 400, 280, 120, 4.8, "wall"],
			# B Site (Top-Left: Car/Van, Bench, Default, Boost, S1mple, B Short)
			[120, 420, 75, 110, 1.6, "box"], [340, 280, 90, 90, 2.2, "box"], [500, 320, 85, 85, 1.9, "box"], [440, 520, 80, 80, 1.7, "box"],
			# Market (Left-Mid: Window, E-Box) & Ladder / Window / Vent
			[160, 740, 360, 140, 4.8, "wall"], [540, 720, 160, 260, 4.8, "wall"],
			[760, 580, 140, 420, 4.8, "wall"], [1020, 640, 140, 220, 4.8, "wall"],
			# Mid: Top Mid, Mid Boxes, Catwalk, Chair, Connector
			[1540, 820, 100, 110, 1.85, "box"], [1180, 1020, 280, 150, 4.8, "wall"],
			[940, 1040, 150, 240, 4.8, "wall"],
			# CT Spawn (Bottom-Left), Jungle, Ticket, A Site (Bottom-Center), Palace (Bottom-Right)
			[440, 1100, 220, 240, 4.8, "wall"], [760, 1380, 160, 260, 4.8, "wall"],
			[1240, 1220, 110, 110, 1.9, "box"], [1440, 1160, 120, 110, 2.0, "box"],
			[1080, 1540, 90, 90, 2.1, "box"], [1320, 1540, 90, 90, 2.1, "box"], [1420, 1680, 80, 80, 1.7, "box"],
			[1560, 1180, 240, 220, 4.8, "wall"], [1860, 1360, 260, 180, 4.8, "wall"]
		],
		"sites": {"A": Rect2(1020, 1340, 520, 420), "B": Rect2(180, 200, 580, 440)},
		"spawns": {"T": Rect2(2040, 520, 280, 620), "CT": Rect2(440, 1380, 300, 280)},
		"callouts": [
			["T SPAWN", Vector2(2160, 840)], ["TV / HOUSE / T APPS", Vector2(1460, 220)],
			["B APARTMENTS", Vector2(740, 240)], ["B SITE (DEFAULT / BENCH)", Vector2(420, 380)],
			["MARKET (WINDOW)", Vector2(440, 860)], ["CT SPAWN", Vector2(580, 1520)],
			["WINDOW / LADDER", Vector2(880, 800)], ["MID / CATWALK / CHAIR", Vector2(1320, 840)],
			["TOP MID / MID BOXES", Vector2(1660, 740)], ["CONNECTOR / JUNGLE", Vector2(1060, 1180)],
			["TETRIS / SANDWICH / STAIRS", Vector2(1380, 1260)], ["A SITE (FIRE BOX / DEFAULT)", Vector2(1240, 1560)],
			["RAMP / PALACE / BALCONY", Vector2(1780, 1580)], ["TICKET", Vector2(960, 1740)]
		],
		"waypoints": [
			Vector2(2160, 840), Vector2(1680, 720), Vector2(1320, 840), Vector2(980, 840),
			Vector2(1460, 220), Vector2(740, 240), Vector2(440, 380), Vector2(440, 860),
			Vector2(580, 1520), Vector2(960, 1540), Vector2(1140, 1240), Vector2(1260, 1520),
			Vector2(1680, 1240), Vector2(1820, 1620), Vector2(1020, 560), Vector2(820, 1180), Vector2(1980, 1200)
		],
		"graph": {
			0:[1,4,16], 1:[0,2,4,12], 2:[1,3,10,14], 3:[2,7,14,15], 4:[0,1,5],
			5:[4,6], 6:[5,7,14], 7:[3,6,8], 8:[7,9,15], 9:[8,11,15],
			10:[2,11,15], 11:[9,10,12,13], 12:[1,11,16], 13:[11,16], 14:[2,3,6], 15:[3,8,9,10], 16:[0,12,13]
		},
		"lanes": {"A_LONG": 11, "A_SHORT": 10, "MID": 2, "B_TUN": 6}
	},
	"inferno": {
		"title": "Inferno",
		"floor_col": Color(0.65, 0.62, 0.57),
		"wall_col": Color(0.77, 0.69, 0.56),
		"trim_col": Color(0.64, 0.28, 0.20),
		"box_col": Color(0.46, 0.31, 0.18),
		"walls": [
			[0, 0, 2400, 40, 5.6, "wall"], [0, 1960, 2400, 40, 5.6, "wall"],
			[0, 0, 40, 2000, 5.6, "wall"], [2360, 0, 40, 2000, 5.6, "wall"],
			# T Ramp & Mid split
			[760, 1540, 180, 180, 4.6, "wall"], [1400, 1540, 180, 180, 4.6, "wall"],
			# Banana & Coffins / Fountain on B
			[380, 1080, 180, 360, 4.6, "wall"], [40, 960, 160, 120, 4.6, "wall"],
			[380, 620, 180, 260, 4.6, "wall"], [680, 440, 160, 420, 4.6, "wall"],
			[220, 320, 95, 95, 2.0, "box"], [440, 240, 85, 85, 1.8, "box"],
			# Mid, Boiler & 2nd Mid
			[860, 1040, 220, 220, 4.6, "wall"], [1320, 1040, 200, 240, 4.6, "wall"],
			[1060, 620, 140, 140, 4.6, "wall"], [1320, 620, 180, 140, 4.6, "wall"],
			# Apartments & Pit / Graveyard on A
			[1720, 1160, 200, 240, 4.6, "wall"], [2140, 1160, 220, 240, 4.6, "wall"],
			[1720, 680, 160, 240, 4.6, "wall"],
			[1920, 360, 95, 95, 2.1, "box"], [2140, 280, 90, 80, 1.8, "box"],
			# CT Arch / Library
			[920, 240, 140, 140, 4.6, "wall"], [1440, 240, 160, 140, 4.6, "wall"]
		],
		"sites": {"A": Rect2(1800, 180, 480, 360), "B": Rect2(120, 160, 480, 380)},
		"spawns": {"T": Rect2(840, 1730, 640, 220), "CT": Rect2(940, 45, 540, 165)},
		"callouts": [
			["APARTMENTS A", Vector2(2040, 1040)], ["BOILER", Vector2(1560, 760)],
			["MID", Vector2(1180, 860)], ["BANANA", Vector2(240, 1020)]
		],
		"waypoints": [
			Vector2(1150, 1820), Vector2(1150, 1420), Vector2(580, 1440), Vector2(240, 1180),
			Vector2(240, 740), Vector2(360, 380), Vector2(1180, 920), Vector2(1220, 480),
			Vector2(1580, 860), Vector2(1660, 440), Vector2(2040, 1480), Vector2(2040, 1060),
			Vector2(2040, 660), Vector2(2040, 340), Vector2(1200, 120), Vector2(760, 340), Vector2(1620, 200)
		],
		"graph": {
			0:[1,2,10], 1:[0,2,6,10], 2:[0,1,3], 3:[2,4], 4:[3,5], 5:[4,15],
			6:[1,7,8], 7:[6,14,15,16], 8:[6,9], 9:[8,13,16], 10:[0,1,11],
			11:[10,12], 12:[11,13], 13:[9,12,16], 14:[7,15,16], 15:[5,7,14], 16:[7,9,13,14]
		},
		"lanes": {"A_LONG": 13, "A_SHORT": 9, "MID": 7, "B_TUN": 5}
	},
	"aim_map": {
		"title": "Aim Map",
		"floor_col": Color(0.56, 0.58, 0.62),
		"wall_col": Color(0.42, 0.45, 0.50),
		"trim_col": Color(0.86, 0.46, 0.14),
		"box_col": Color(0.52, 0.36, 0.22),
		"walls": [
			[0, 0, 2400, 40, 5.4, "wall"], [0, 1960, 2400, 40, 5.4, "wall"],
			[0, 0, 40, 2000, 5.4, "wall"], [2360, 0, 40, 2000, 5.4, "wall"],
			# Clean Open Center Aim Botz Range (side cover only, zero spawn obstruction)
			[360, 1340, 130, 110, 1.9, "box"], [1910, 1340, 130, 110, 1.9, "box"],
			[360, 540, 130, 110, 1.9, "box"],  [1910, 540, 130, 110, 1.9, "box"],
			[220, 920, 120, 160, 3.4, "wall"],  [2060, 920, 120, 160, 3.4, "wall"]
		],
		"sites": {"A": Rect2(1020, 820, 360, 360), "B": Rect2(1020, 820, 360, 360)},
		"spawns": {"T": Rect2(860, 1680, 680, 220), "CT": Rect2(860, 100, 680, 220)},
		"callouts": [
			["AIM ARENA", Vector2(1200, 1000)]
		],
		"waypoints": [
			Vector2(1200, 1780), Vector2(600, 1520), Vector2(1800, 1520),
			Vector2(600, 1000),  Vector2(1200, 1140), Vector2(1800, 1000),
			Vector2(600, 480),   Vector2(1800, 480),  Vector2(1200, 220)
		],
		"graph": {
			0:[1,2,4], 1:[0,3,4], 2:[0,4,5], 3:[1,4,6], 4:[0,1,2,3,5,6,7,8],
			5:[2,4,7], 6:[3,4,8], 7:[4,5,8], 8:[4,6,7]
		},
		"lanes": {"A_LONG": 5, "A_SHORT": 4, "MID": 4, "B_TUN": 3}
	},
	"nuke": {
		"title": "Nuke",
		"floor_col": Color(0.46, 0.49, 0.53),
		"wall_col": Color(0.26, 0.42, 0.58),
		"trim_col": Color(0.86, 0.68, 0.16),
		"box_col": Color(0.24, 0.48, 0.68),
		"walls": [
			[0, 0, 2400, 40, 6.0, "wall"], [0, 1960, 2400, 40, 6.0, "wall"],
			[0, 0, 40, 2000, 6.0, "wall"], [2360, 0, 40, 2000, 6.0, "wall"],
			[680, 1480, 220, 200, 4.8, "wall"], [1440, 1480, 220, 200, 4.8, "wall"],
			[360, 1040, 200, 340, 5.0, "wall"], [360, 580, 180, 300, 5.0, "wall"],
			[860, 960, 240, 260, 5.0, "wall"], [1340, 960, 220, 260, 5.0, "wall"],
			[1760, 1080, 220, 280, 5.0, "wall"], [1760, 600, 200, 280, 5.0, "wall"],
			[1920, 320, 110, 110, 2.4, "box"], [2140, 260, 95, 95, 2.0, "box"],
			[220, 300, 110, 110, 2.4, "box"], [460, 250, 95, 95, 2.0, "box"],
			[920, 260, 140, 140, 4.8, "wall"], [1440, 260, 160, 140, 4.8, "wall"]
		],
		"sites": {"A": Rect2(1780, 180, 480, 360), "B": Rect2(140, 160, 480, 380)},
		"spawns": {"T": Rect2(840, 1730, 640, 220), "CT": Rect2(940, 45, 540, 165)},
		"callouts": [["YARD", Vector2(2040, 1060)], ["HUT / A", Vector2(1820, 360)], ["RAMP", Vector2(360, 1020)], ["SECRET", Vector2(240, 420)]],
		"waypoints": [
			Vector2(1150, 1820), Vector2(1150, 1460), Vector2(580, 1420), Vector2(220, 1100),
			Vector2(220, 680), Vector2(360, 380), Vector2(1180, 1080), Vector2(1190, 620),
			Vector2(1580, 800), Vector2(1680, 440), Vector2(2040, 1480), Vector2(2040, 1060),
			Vector2(2040, 660), Vector2(2040, 340), Vector2(1200, 120), Vector2(760, 340), Vector2(1620, 200)
		],
		"graph": {0:[1,2,10], 1:[0,2,6,10], 2:[0,1,3], 3:[2,4], 4:[3,5], 5:[4,15], 6:[1,7,8], 7:[6,14,15,16], 8:[6,9], 9:[8,13,16], 10:[0,1,11], 11:[10,12], 12:[11,13], 13:[9,12,16], 14:[7,15,16], 15:[5,7,14], 16:[7,9,13,14]},
		"lanes": {"A_LONG": 13, "A_SHORT": 9, "MID": 7, "B_TUN": 5}
	},
	"overpass": {
		"title": "Overpass",
		"floor_col": Color(0.55, 0.56, 0.52),
		"wall_col": Color(0.62, 0.60, 0.54),
		"trim_col": Color(0.28, 0.44, 0.30),
		"box_col": Color(0.45, 0.34, 0.22),
		"walls": [
			[0, 0, 2400, 40, 5.6, "wall"], [0, 1960, 2400, 40, 5.6, "wall"],
			[0, 0, 40, 2000, 5.6, "wall"], [2360, 0, 40, 2000, 5.6, "wall"],
			[700, 1520, 200, 180, 4.6, "wall"], [1440, 1520, 200, 180, 4.6, "wall"],
			[340, 1080, 180, 340, 4.6, "wall"], [340, 640, 180, 280, 4.6, "wall"],
			[840, 1000, 220, 240, 4.6, "wall"], [1340, 1000, 220, 240, 4.6, "wall"],
			[1740, 1120, 220, 240, 4.6, "wall"], [1740, 660, 180, 260, 4.6, "wall"],
			[1920, 360, 100, 100, 2.2, "box"], [2140, 280, 90, 85, 1.9, "box"],
			[220, 320, 100, 100, 2.2, "box"], [460, 260, 90, 85, 1.9, "box"],
			[920, 240, 140, 140, 4.6, "wall"], [1440, 240, 160, 140, 4.6, "wall"]
		],
		"sites": {"A": Rect2(1780, 180, 480, 360), "B": Rect2(140, 160, 480, 380)},
		"spawns": {"T": Rect2(840, 1730, 640, 220), "CT": Rect2(940, 45, 540, 165)},
		"callouts": [["LONG A", Vector2(2040, 1060)], ["BATHROOMS", Vector2(1580, 740)], ["FOUNTAIN", Vector2(1180, 920)], ["MONSTER B", Vector2(240, 1020)]],
		"waypoints": [
			Vector2(1150, 1820), Vector2(1150, 1460), Vector2(580, 1420), Vector2(220, 1100),
			Vector2(220, 680), Vector2(360, 380), Vector2(1180, 1080), Vector2(1190, 620),
			Vector2(1580, 800), Vector2(1680, 440), Vector2(2040, 1480), Vector2(2040, 1060),
			Vector2(2040, 660), Vector2(2040, 340), Vector2(1200, 120), Vector2(760, 340), Vector2(1620, 200)
		],
		"graph": {0:[1,2,10], 1:[0,2,6,10], 2:[0,1,3], 3:[2,4], 4:[3,5], 5:[4,15], 6:[1,7,8], 7:[6,14,15,16], 8:[6,9], 9:[8,13,16], 10:[0,1,11], 11:[10,12], 12:[11,13], 13:[9,12,16], 14:[7,15,16], 15:[5,7,14], 16:[7,9,13,14]},
		"lanes": {"A_LONG": 13, "A_SHORT": 9, "MID": 7, "B_TUN": 5}
	},
	"ancient": {
		"title": "Ancient",
		"floor_col": Color(0.42, 0.45, 0.36),
		"wall_col": Color(0.36, 0.40, 0.33),
		"trim_col": Color(0.62, 0.52, 0.24),
		"box_col": Color(0.38, 0.35, 0.28),
		"walls": [
			[0, 0, 2400, 40, 5.8, "wall"], [0, 1960, 2400, 40, 5.8, "wall"],
			[0, 0, 40, 2000, 5.8, "wall"], [2360, 0, 40, 2000, 5.8, "wall"],
			[720, 1520, 190, 180, 4.8, "wall"], [1440, 1520, 190, 180, 4.8, "wall"],
			[360, 1080, 190, 340, 4.8, "wall"], [360, 640, 190, 280, 4.8, "wall"],
			[860, 980, 220, 240, 4.8, "wall"], [1340, 980, 220, 240, 4.8, "wall"],
			[1740, 1120, 200, 240, 4.8, "wall"], [1740, 660, 180, 260, 4.8, "wall"],
			[1920, 360, 100, 100, 2.2, "box"], [2140, 280, 90, 85, 1.9, "box"],
			[220, 320, 100, 100, 2.2, "box"], [460, 260, 90, 85, 1.9, "box"],
			[920, 240, 140, 140, 4.8, "wall"], [1440, 240, 160, 140, 4.8, "wall"]
		],
		"sites": {"A": Rect2(1780, 180, 480, 360), "B": Rect2(140, 160, 480, 380)},
		"spawns": {"T": Rect2(840, 1730, 640, 220), "CT": Rect2(940, 45, 540, 165)},
		"callouts": [["A MAIN", Vector2(2040, 1060)], ["DONUT", Vector2(1580, 740)], ["TEMPLE MID", Vector2(1180, 880)], ["B CAVE", Vector2(240, 1020)]],
		"waypoints": [
			Vector2(1150, 1820), Vector2(1150, 1460), Vector2(580, 1420), Vector2(220, 1100),
			Vector2(220, 680), Vector2(360, 380), Vector2(1180, 1080), Vector2(1190, 620),
			Vector2(1580, 800), Vector2(1680, 440), Vector2(2040, 1480), Vector2(2040, 1060),
			Vector2(2040, 660), Vector2(2040, 340), Vector2(1200, 120), Vector2(760, 340), Vector2(1620, 200)
		],
		"graph": {0:[1,2,10], 1:[0,2,6,10], 2:[0,1,3], 3:[2,4], 4:[3,5], 5:[4,15], 6:[1,7,8], 7:[6,14,15,16], 8:[6,9], 9:[8,13,16], 10:[0,1,11], 11:[10,12], 12:[11,13], 13:[9,12,16], 14:[7,15,16], 15:[5,7,14], 16:[7,9,13,14]},
		"lanes": {"A_LONG": 13, "A_SHORT": 9, "MID": 7, "B_TUN": 5}
	},
	"anubis": {
		"title": "Anubis",
		"floor_col": Color(0.84, 0.72, 0.50),
		"wall_col": Color(0.76, 0.62, 0.42),
		"trim_col": Color(0.18, 0.58, 0.62),
		"box_col": Color(0.54, 0.40, 0.24),
		"walls": [
			[0, 0, 2400, 40, 5.6, "wall"], [0, 1960, 2400, 40, 5.6, "wall"],
			[0, 0, 40, 2000, 5.6, "wall"], [2360, 0, 40, 2000, 5.6, "wall"],
			[700, 1520, 200, 180, 4.6, "wall"], [1440, 1520, 200, 180, 4.6, "wall"],
			[340, 1080, 180, 340, 4.6, "wall"], [340, 640, 180, 280, 4.6, "wall"],
			[840, 1000, 220, 240, 4.6, "wall"], [1340, 1000, 220, 240, 4.6, "wall"],
			[1740, 1120, 220, 240, 4.6, "wall"], [1740, 660, 180, 260, 4.6, "wall"],
			[1920, 360, 100, 100, 2.2, "box"], [2140, 280, 90, 85, 1.9, "box"],
			[220, 320, 100, 100, 2.2, "box"], [460, 260, 90, 85, 1.9, "box"],
			[920, 240, 140, 140, 4.6, "wall"], [1440, 240, 160, 140, 4.6, "wall"]
		],
		"sites": {"A": Rect2(1780, 180, 480, 360), "B": Rect2(140, 160, 480, 380)},
		"spawns": {"T": Rect2(840, 1730, 640, 220), "CT": Rect2(940, 45, 540, 165)},
		"callouts": [["A MAIN", Vector2(2040, 1060)], ["CANAL", Vector2(1580, 740)], ["BRIDGE MID", Vector2(1180, 880)], ["B TEMPLE", Vector2(240, 1020)]],
		"waypoints": [
			Vector2(1150, 1820), Vector2(1150, 1460), Vector2(580, 1420), Vector2(220, 1100),
			Vector2(220, 680), Vector2(360, 380), Vector2(1180, 1080), Vector2(1190, 620),
			Vector2(1580, 800), Vector2(1680, 440), Vector2(2040, 1480), Vector2(2040, 1060),
			Vector2(2040, 660), Vector2(2040, 340), Vector2(1200, 120), Vector2(760, 340), Vector2(1620, 200)
		],
		"graph": {0:[1,2,10], 1:[0,2,6,10], 2:[0,1,3], 3:[2,4], 4:[3,5], 5:[4,15], 6:[1,7,8], 7:[6,14,15,16], 8:[6,9], 9:[8,13,16], 10:[0,1,11], 11:[10,12], 12:[11,13], 13:[9,12,16], 14:[7,15,16], 15:[5,7,14], 16:[7,9,13,14]},
		"lanes": {"A_LONG": 13, "A_SHORT": 9, "MID": 7, "B_TUN": 5}
	},
	"vertigo": {
		"title": "Vertigo",
		"floor_col": Color(0.58, 0.59, 0.61),
		"wall_col": Color(0.45, 0.47, 0.50),
		"trim_col": Color(0.92, 0.48, 0.10),
		"box_col": Color(0.62, 0.46, 0.22),
		"walls": [
			[0, 0, 2400, 40, 4.4, "wall"], [0, 1960, 2400, 40, 4.4, "wall"],
			[0, 0, 40, 2000, 4.4, "wall"], [2360, 0, 40, 2000, 4.4, "wall"],
			[700, 1520, 200, 180, 4.4, "wall"], [1440, 1520, 200, 180, 4.4, "wall"],
			[340, 1080, 180, 340, 4.4, "wall"], [340, 640, 180, 280, 4.4, "wall"],
			[840, 1000, 220, 240, 4.4, "wall"], [1340, 1000, 220, 240, 4.4, "wall"],
			[1740, 1120, 220, 240, 4.4, "wall"], [1740, 660, 180, 260, 4.4, "wall"],
			[1920, 360, 100, 100, 2.2, "box"], [2140, 280, 90, 85, 1.9, "box"],
			[220, 320, 100, 100, 2.2, "box"], [460, 260, 90, 85, 1.9, "box"],
			[920, 240, 140, 140, 4.4, "wall"], [1440, 240, 160, 140, 4.4, "wall"]
		],
		"sites": {"A": Rect2(1780, 180, 480, 360), "B": Rect2(140, 160, 480, 380)},
		"spawns": {"T": Rect2(840, 1730, 640, 220), "CT": Rect2(940, 45, 540, 165)},
		"callouts": [["A RAMP", Vector2(2040, 1060)], ["ELEVATOR", Vector2(1580, 740)], ["MID", Vector2(1180, 880)], ["B STAIRS", Vector2(240, 1020)]],
		"waypoints": [
			Vector2(1150, 1820), Vector2(1150, 1460), Vector2(580, 1420), Vector2(220, 1100),
			Vector2(220, 680), Vector2(360, 380), Vector2(1180, 1080), Vector2(1190, 620),
			Vector2(1580, 800), Vector2(1680, 440), Vector2(2040, 1480), Vector2(2040, 1060),
			Vector2(2040, 660), Vector2(2040, 340), Vector2(1200, 120), Vector2(760, 340), Vector2(1620, 200)
		],
		"graph": {0:[1,2,10], 1:[0,2,6,10], 2:[0,1,3], 3:[2,4], 4:[3,5], 5:[4,15], 6:[1,7,8], 7:[6,14,15,16], 8:[6,9], 9:[8,13,16], 10:[0,1,11], 11:[10,12], 12:[11,13], 13:[9,12,16], 14:[7,15,16], 15:[5,7,14], 16:[7,9,13,14]},
		"lanes": {"A_LONG": 13, "A_SHORT": 9, "MID": 7, "B_TUN": 5}
	},
	"train": {
		"title": "Train",
		"floor_col": Color(0.46, 0.44, 0.42),
		"wall_col": Color(0.48, 0.34, 0.28),
		"trim_col": Color(0.28, 0.32, 0.36),
		"box_col": Color(0.62, 0.22, 0.18),
		"walls": [
			[0, 0, 2400, 40, 5.6, "wall"], [0, 1960, 2400, 40, 5.6, "wall"],
			[0, 0, 40, 2000, 5.6, "wall"], [2360, 0, 40, 2000, 5.6, "wall"],
			[700, 1520, 200, 180, 4.6, "wall"], [1440, 1520, 200, 180, 4.6, "wall"],
			[340, 1080, 180, 340, 4.6, "wall"], [340, 640, 180, 280, 4.6, "wall"],
			[840, 1000, 220, 240, 4.6, "wall"], [1340, 1000, 220, 240, 4.6, "wall"],
			[1740, 1120, 220, 240, 4.6, "wall"], [1740, 660, 180, 260, 4.6, "wall"],
			[1900, 320, 220, 90, 2.5, "box"], [1900, 460, 220, 90, 2.5, "box"],
			[220, 300, 220, 90, 2.5, "box"], [220, 440, 220, 90, 2.5, "box"],
			[920, 240, 140, 140, 4.6, "wall"], [1440, 240, 160, 140, 4.6, "wall"]
		],
		"sites": {"A": Rect2(1780, 180, 480, 360), "B": Rect2(140, 160, 480, 380)},
		"spawns": {"T": Rect2(840, 1730, 640, 220), "CT": Rect2(940, 45, 540, 165)},
		"callouts": [["IVY / A", Vector2(2040, 1060)], ["POPDOG", Vector2(1580, 740)], ["T MAIN", Vector2(1180, 880)], ["B HALLS", Vector2(240, 1020)]],
		"waypoints": [
			Vector2(1150, 1820), Vector2(1150, 1460), Vector2(580, 1420), Vector2(220, 1100),
			Vector2(220, 680), Vector2(360, 380), Vector2(1180, 1080), Vector2(1190, 620),
			Vector2(1580, 800), Vector2(1680, 440), Vector2(2040, 1480), Vector2(2040, 1060),
			Vector2(2040, 660), Vector2(2040, 340), Vector2(1200, 120), Vector2(760, 340), Vector2(1620, 200)
		],
		"graph": {0:[1,2,10], 1:[0,2,6,10], 2:[0,1,3], 3:[2,4], 4:[3,5], 5:[4,15], 6:[1,7,8], 7:[6,14,15,16], 8:[6,9], 9:[8,13,16], 10:[0,1,11], 11:[10,12], 12:[11,13], 13:[9,12,16], 14:[7,15,16], 15:[5,7,14], 16:[7,9,13,14]},
		"lanes": {"A_LONG": 13, "A_SHORT": 9, "MID": 7, "B_TUN": 5}
	},
	"cache": {
		"title": "Cache",
		"floor_col": Color(0.56, 0.57, 0.54),
		"wall_col": Color(0.50, 0.54, 0.48),
		"trim_col": Color(0.32, 0.42, 0.28),
		"box_col": Color(0.42, 0.45, 0.34),
		"walls": [
			[0, 0, 2400, 40, 5.6, "wall"], [0, 1960, 2400, 40, 5.6, "wall"],
			[0, 0, 40, 2000, 5.6, "wall"], [2360, 0, 40, 2000, 5.6, "wall"],
			[700, 1520, 200, 180, 4.6, "wall"], [1440, 1520, 200, 180, 4.6, "wall"],
			[340, 1080, 180, 340, 4.6, "wall"], [340, 640, 180, 280, 4.6, "wall"],
			[840, 1000, 220, 240, 4.6, "wall"], [1340, 1000, 220, 240, 4.6, "wall"],
			[1740, 1120, 220, 240, 4.6, "wall"], [1740, 660, 180, 260, 4.6, "wall"],
			[1920, 360, 100, 100, 2.2, "box"], [2140, 280, 90, 85, 1.9, "box"],
			[220, 320, 100, 100, 2.2, "box"], [460, 260, 90, 85, 1.9, "box"],
			[920, 240, 140, 140, 4.6, "wall"], [1440, 240, 160, 140, 4.6, "wall"]
		],
		"sites": {"A": Rect2(1780, 180, 480, 360), "B": Rect2(140, 160, 480, 380)},
		"spawns": {"T": Rect2(840, 1730, 640, 220), "CT": Rect2(940, 45, 540, 165)},
		"callouts": [["A MAIN / FORKLIFT", Vector2(2040, 1060)], ["HIGHWAY", Vector2(1580, 740)], ["MID GARAGE", Vector2(1180, 880)], ["B CHECKERS", Vector2(240, 1020)]],
		"waypoints": [
			Vector2(1150, 1820), Vector2(1150, 1460), Vector2(580, 1420), Vector2(220, 1100),
			Vector2(220, 680), Vector2(360, 380), Vector2(1180, 1080), Vector2(1190, 620),
			Vector2(1580, 800), Vector2(1680, 440), Vector2(2040, 1480), Vector2(2040, 1060),
			Vector2(2040, 660), Vector2(2040, 340), Vector2(1200, 120), Vector2(760, 340), Vector2(1620, 200)
		],
		"graph": {0:[1,2,10], 1:[0,2,6,10], 2:[0,1,3], 3:[2,4], 4:[3,5], 5:[4,15], 6:[1,7,8], 7:[6,14,15,16], 8:[6,9], 9:[8,13,16], 10:[0,1,11], 11:[10,12], 12:[11,13], 13:[9,12,16], 14:[7,15,16], 15:[5,7,14], 16:[7,9,13,14]},
		"lanes": {"A_LONG": 13, "A_SHORT": 9, "MID": 7, "B_TUN": 5}
	},
	"cobblestone": {
		"title": "Cobblestone",
		"floor_col": Color(0.50, 0.50, 0.48),
		"wall_col": Color(0.56, 0.54, 0.50),
		"trim_col": Color(0.38, 0.34, 0.28),
		"box_col": Color(0.45, 0.32, 0.20),
		"walls": [
			[0, 0, 2400, 40, 6.0, "wall"], [0, 1960, 2400, 40, 6.0, "wall"],
			[0, 0, 40, 2000, 6.0, "wall"], [2360, 0, 40, 2000, 6.0, "wall"],
			[700, 1520, 200, 180, 5.2, "wall"], [1440, 1520, 200, 180, 5.2, "wall"],
			[340, 1080, 180, 340, 5.2, "wall"], [340, 640, 180, 280, 5.2, "wall"],
			[840, 1000, 220, 240, 5.2, "wall"], [1340, 1000, 220, 240, 5.2, "wall"],
			[1740, 1120, 220, 240, 5.2, "wall"], [1740, 660, 180, 260, 5.2, "wall"],
			[1920, 360, 100, 100, 2.2, "box"], [2140, 280, 90, 85, 1.9, "box"],
			[220, 320, 100, 100, 2.2, "box"], [460, 260, 90, 85, 1.9, "box"],
			[920, 240, 140, 140, 5.2, "wall"], [1440, 240, 160, 140, 5.2, "wall"]
		],
		"sites": {"A": Rect2(1780, 180, 480, 360), "B": Rect2(140, 160, 480, 380)},
		"spawns": {"T": Rect2(840, 1730, 640, 220), "CT": Rect2(940, 45, 540, 165)},
		"callouts": [["LONG A", Vector2(2040, 1060)], ["COURTYARD", Vector2(1180, 880)], ["DROP ROOM", Vector2(580, 680)], ["B PLAT", Vector2(240, 360)]],
		"waypoints": [
			Vector2(1150, 1820), Vector2(1150, 1460), Vector2(580, 1420), Vector2(220, 1100),
			Vector2(220, 680), Vector2(360, 380), Vector2(1180, 1080), Vector2(1190, 620),
			Vector2(1580, 800), Vector2(1680, 440), Vector2(2040, 1480), Vector2(2040, 1060),
			Vector2(2040, 660), Vector2(2040, 340), Vector2(1200, 120), Vector2(760, 340), Vector2(1620, 200)
		],
		"graph": {0:[1,2,10], 1:[0,2,6,10], 2:[0,1,3], 3:[2,4], 4:[3,5], 5:[4,15], 6:[1,7,8], 7:[6,14,15,16], 8:[6,9], 9:[8,13,16], 10:[0,1,11], 11:[10,12], 12:[11,13], 13:[9,12,16], 14:[7,15,16], 15:[5,7,14], 16:[7,9,13,14]},
		"lanes": {"A_LONG": 13, "A_SHORT": 9, "MID": 7, "B_TUN": 5}
	},
	"office": {
		"title": "Office",
		"floor_col": Color(0.76, 0.78, 0.80),
		"wall_col": Color(0.84, 0.85, 0.88),
		"trim_col": Color(0.24, 0.34, 0.46),
		"box_col": Color(0.46, 0.36, 0.24),
		"walls": [
			[0, 0, 2400, 40, 4.6, "wall"], [0, 1960, 2400, 40, 4.6, "wall"],
			[0, 0, 40, 2000, 4.6, "wall"], [2360, 0, 40, 2000, 4.6, "wall"],
			[700, 1520, 200, 180, 4.2, "wall"], [1440, 1520, 200, 180, 4.2, "wall"],
			[340, 1080, 180, 340, 4.2, "wall"], [340, 640, 180, 280, 4.2, "wall"],
			[840, 1000, 220, 240, 4.2, "wall"], [1340, 1000, 220, 240, 4.2, "wall"],
			[1740, 1120, 220, 240, 4.2, "wall"], [1740, 660, 180, 260, 4.2, "wall"],
			[1920, 360, 100, 100, 1.6, "box"], [2140, 280, 90, 85, 1.5, "box"],
			[220, 320, 100, 100, 1.6, "box"], [460, 260, 90, 85, 1.5, "box"],
			[920, 240, 140, 140, 4.2, "wall"], [1440, 240, 160, 140, 4.2, "wall"]
		],
		"sites": {"A": Rect2(1780, 180, 480, 360), "B": Rect2(140, 160, 480, 380)},
		"spawns": {"T": Rect2(840, 1730, 640, 220), "CT": Rect2(940, 45, 540, 165)},
		"callouts": [["LONG HALL", Vector2(2040, 1060)], ["PROJECTOR", Vector2(1580, 740)], ["PAPER", Vector2(1180, 880)], ["GARAGE", Vector2(240, 1020)]],
		"waypoints": [
			Vector2(1150, 1820), Vector2(1150, 1460), Vector2(580, 1420), Vector2(220, 1100),
			Vector2(220, 680), Vector2(360, 380), Vector2(1180, 1080), Vector2(1190, 620),
			Vector2(1580, 800), Vector2(1680, 440), Vector2(2040, 1480), Vector2(2040, 1060),
			Vector2(2040, 660), Vector2(2040, 340), Vector2(1200, 120), Vector2(760, 340), Vector2(1620, 200)
		],
		"graph": {0:[1,2,10], 1:[0,2,6,10], 2:[0,1,3], 3:[2,4], 4:[3,5], 5:[4,15], 6:[1,7,8], 7:[6,14,15,16], 8:[6,9], 9:[8,13,16], 10:[0,1,11], 11:[10,12], 12:[11,13], 13:[9,12,16], 14:[7,15,16], 15:[5,7,14], 16:[7,9,13,14]},
		"lanes": {"A_LONG": 13, "A_SHORT": 9, "MID": 7, "B_TUN": 5}
	},
	"italy": {
		"title": "Italy",
		"floor_col": Color(0.68, 0.64, 0.56),
		"wall_col": Color(0.82, 0.72, 0.58),
		"trim_col": Color(0.72, 0.34, 0.22),
		"box_col": Color(0.48, 0.34, 0.20),
		"walls": [
			[0, 0, 2400, 40, 5.6, "wall"], [0, 1960, 2400, 40, 5.6, "wall"],
			[0, 0, 40, 2000, 5.6, "wall"], [2360, 0, 40, 2000, 5.6, "wall"],
			[700, 1520, 200, 180, 4.8, "wall"], [1440, 1520, 200, 180, 4.8, "wall"],
			[340, 1080, 180, 340, 4.8, "wall"], [340, 640, 180, 280, 4.8, "wall"],
			[840, 1000, 220, 240, 4.8, "wall"], [1340, 1000, 220, 240, 4.8, "wall"],
			[1740, 1120, 220, 240, 4.8, "wall"], [1740, 660, 180, 260, 4.8, "wall"],
			[1920, 360, 100, 100, 2.2, "box"], [2140, 280, 90, 85, 1.9, "box"],
			[220, 320, 100, 100, 2.2, "box"], [460, 260, 90, 85, 1.9, "box"],
			[920, 240, 140, 140, 4.8, "wall"], [1440, 240, 160, 140, 4.8, "wall"]
		],
		"sites": {"A": Rect2(1780, 180, 480, 360), "B": Rect2(140, 160, 480, 380)},
		"spawns": {"T": Rect2(840, 1730, 640, 220), "CT": Rect2(940, 45, 540, 165)},
		"callouts": [["MARKET", Vector2(2040, 1060)], ["APARTMENTS", Vector2(1580, 740)], ["BRIDGE MID", Vector2(1180, 880)], ["WINE CELLAR", Vector2(240, 1020)]],
		"waypoints": [
			Vector2(1150, 1820), Vector2(1150, 1460), Vector2(580, 1420), Vector2(220, 1100),
			Vector2(220, 680), Vector2(360, 380), Vector2(1180, 1080), Vector2(1190, 620),
			Vector2(1580, 800), Vector2(1680, 440), Vector2(2040, 1480), Vector2(2040, 1060),
			Vector2(2040, 660), Vector2(2040, 340), Vector2(1200, 120), Vector2(760, 340), Vector2(1620, 200)
		],
		"graph": {0:[1,2,10], 1:[0,2,6,10], 2:[0,1,3], 3:[2,4], 4:[3,5], 5:[4,15], 6:[1,7,8], 7:[6,14,15,16], 8:[6,9], 9:[8,13,16], 10:[0,1,11], 11:[10,12], 12:[11,13], 13:[9,12,16], 14:[7,15,16], 15:[5,7,14], 16:[7,9,13,14]},
		"lanes": {"A_LONG": 13, "A_SHORT": 9, "MID": 7, "B_TUN": 5}
	}
}

const CROSSHAIR_COLORS := [
	["Зелёный", Color(0.18, 1.0, 0.30)],
	["Голубой", Color(0.20, 0.90, 1.0)],
	["Жёлтый",  Color(1.0, 0.90, 0.20)],
	["Красный", Color(1.0, 0.25, 0.25)],
	["Белый",   Color(0.98, 0.98, 0.98)]
]

# Match & Player Settings
var current_map: String = "dust2"
var game_mode: String = "5v5"
var team_size: int = 5
var bhop_speed: float = 0.0
var bhop_grace: float = 0.0
var player_team: String = "T"
var difficulty: String = "normal"
var match_started: bool = false
var edit_hud_mode: bool = false

var look_sensitivity: float = 1.0
var sfx_vol: float = 0.85
var menu_music_vol: float = 0.35
var fov_val: float = 75.0
var invert_y: bool = false
var show_fps: bool = true
var crosshair_color_idx: int = 0
var crosshair_size: float = 9.0
var crosshair_gap: float = 4.0
var crosshair_dot: bool = true

var equipped_knife: String = "butterfly"
var equipped_skins: Dictionary = {
	"knife": "fade", "butterfly": "doppler", "bayonet": "slaughter", "karambit": "fade", "talon": "casehard", "ursus": "slaughter", "skeleton": "emerald",
	"glock": "fade", "usps": "printstream", "p250": "asiimov", "deagle": "blaze",
	"fiveseven": "casehard", "tec9": "asiimov", "cz75": "tigertooth", "dualies": "cobalt",
	"mac10": "fade", "mp9": "hyperbeast", "nova": "hyperbeast", "sawedoff": "crimsonweb", "mag7": "cobalt", "xm1014": "redline", "galil": "redline",
	"famas": "asiimov", "ak47": "redline", "m4a1s": "printstream", "aug": "casehard",
	"ssg08": "dragonlore", "awp": "asiimov"
}
var inv_selected_weapon: String = "ak47"

# Game State
var score_t: int = 0
var score_ct: int = 0
var round_num: int = 1
var phase: String = "MENU"
var freeze_timer: float = 0.0
var buy_timer: float = 40.0
var round_timer: float = 105.0
var round_end_timer: float = 0.0

var bomb_state: String = "CARRIED"
var bomb_carrier: Dictionary = {}
var bomb_pos: Vector3 = Vector3.ZERO
var bomb_site: String = ""
var bomb_timer: float = 40.0
var bomb_beep_acc: float = 0.0
var bomb_mesh: MeshInstance3D

var actors: Array = []
var grenades_active: Array = []
var smokes_active: Array = []
var fires_active: Array = []
var bullet_tracers: Array = []
var bullet_impacts: Array = []

var player_body: CharacterBody3D
var player_head: Node3D
var player_cam: Camera3D
var menu_cam: Camera3D
var menu_cam_angle: float = 0.0
var gun_pivot: Node3D
var muzzle_flash_mesh: MeshInstance3D
var muzzle_timer: float = 0.0
var gun_recoil: float = 0.0
var inspect_timer: float = 0.0
var draw_timer: float = 0.0
var draw_duration: float = 0.55
var draw_wid: String = ""
var bolt_timer: float = 0.0
var bolt_duration: float = 0.0
var rescoping_level: int = 0
var recoil_pitch: float = 0.0
var recoil_yaw: float = 0.0
var recoil_shot_idx: int = 0
var recoil_reset_timer: float = 0.0
var gun_recoil_rot: float = 0.0
var active_grenade_id: String = ""
var prev_weapon_slot: String = "knife"
var gren_charging: bool = false
var gren_charge_time: float = 0.0
var scope_level: int = 0
var plant_anim_mode: bool = false
var plant_beep_acc: float = 0.0
var bomb_led_mesh: MeshInstance3D
var step_timer: float = 0.0
var is_crouching: bool = false

var joy_touch_id: int = -1
var joy_start: Vector2 = Vector2.ZERO
var joy_vec: Vector2 = Vector2.ZERO
var look_touch_id: int = -1
var fire_held: bool = false
var jump_queued: bool = false
var plant_held: bool = false
var defuse_held: bool = false
var action_progress: float = 0.0
var flash_alpha: float = 0.0
var damage_alpha: float = 0.0
var death_timer: float = 0.0
var death_fade_alpha: float = 0.0
var spectate_cam: Camera3D
var spectate_id: String = ""
var spectate_idx: int = 0
var spectate_bar: PanelContainer
var spectate_lbl: Label

# UI & HUD
var ui_layer: CanvasLayer
var hud_root: Control
var lbl_fps: Label
var crosshair_root: Control
var lbl_score: Label
var lbl_timer: Label
var lbl_buy_timer: Label
var lbl_vitals: Label
var lbl_banner: Label
var prog_bar: ProgressBar
var btn_buy: Button
var btn_fire: Button
var btn_fire_left: Button
var btn_jump: Button
var btn_crouch: Button
var btn_reload: Button
var btn_scope: Button
var scope_overlay: Control
var btn_plant: Button
var btn_defuse: Button
var nade_bar: HBoxContainer
var nade_buttons: Dictionary = {}
var w_hbox: HBoxContainer
var slot_buttons: Dictionary = {}

# HUD Editor (Position + Scale + Opacity)
var movable_hud: Dictionary = {}
var hud_scales: Dictionary = {}
var hud_alphas: Dictionary = {}
var selected_hud_key: String = "fire"
var hud_edit_panel: PanelContainer
var lbl_hud_sel: Label

var flash_rect: ColorRect
var damage_rect: ColorRect
var death_fade_rect: ColorRect
var menu_panel: PanelContainer
var team_select_panel: PanelContainer
var menu_tab_btns: Dictionary = {}
var menu_tab_views: Dictionary = {}
var btn_resume: Button
var btn_pick_t: Button
var btn_pick_ct: Button
var map_btns: Dictionary = {}
var size_btns: Dictionary = {}
var diff_btns: Dictionary = {}

var inv_weapon_list: VBoxContainer
var inv_skin_grid: GridContainer
var inv_preview_lbl: Label
var cfg_sens_lbl: Label
var cfg_sens_slider: HSlider
var cfg_sfx_lbl: Label
var cfg_sfx_slider: HSlider
var cfg_music_lbl: Label
var cfg_music_slider: HSlider
var cfg_fov_lbl: Label
var cfg_fov_slider: HSlider
var cfg_invert_btn: Button
var cfg_fps_btn: Button
var cfg_ch_lbl: Label
var ch_preview_box: Control

var buy_panel: PanelContainer
var buy_money_lbl: Label
var buy_wheel_ctrl: Control
var buy_cat: String = "rifles" 
var joy_bg: ColorRect
var joy_knob: ColorRect
var map_root: Node3D
var world_root: Node3D

var sfx_player: AudioStreamPlayer
var sfx_pb: AudioStreamGeneratorPlayback
var beep_player: AudioStreamPlayer
var beep_pb: AudioStreamGeneratorPlayback
var music_player: AudioStreamPlayer
var music_pb: AudioStreamGeneratorPlayback
var music_phase: float = 0.0
var menu_agent_root: Node3D

func _ready() -> void:
	load_settings()
	build_audio()
	build_environment()
	rebuild_map(current_map)
	build_ui()
	load_hud_layout()
	rebuild_crosshair()
	show_menu()

func build_audio() -> void:
	sfx_player = AudioStreamPlayer.new()
	var g1 := AudioStreamGenerator.new()
	g1.mix_rate = 22050.0
	g1.buffer_length = 0.25
	sfx_player.stream = g1
	add_child(sfx_player)
	sfx_player.play()
	sfx_pb = sfx_player.get_stream_playback() as AudioStreamGeneratorPlayback

	beep_player = AudioStreamPlayer.new()
	var g2 := AudioStreamGenerator.new()
	g2.mix_rate = 22050.0
	g2.buffer_length = 0.25
	beep_player.stream = g2
	add_child(beep_player)
	beep_player.play()
	beep_pb = beep_player.get_stream_playback() as AudioStreamGeneratorPlayback

	music_player = AudioStreamPlayer.new()
	var g3 := AudioStreamGenerator.new()
	g3.mix_rate = 22050.0
	g3.buffer_length = 0.35
	music_player.stream = g3
	add_child(music_player)
	music_player.play()
	music_pb = music_player.get_stream_playback() as AudioStreamGeneratorPlayback

func play_tone(freq: float, dur: float, vol: float = 0.22, slide_to: float = 0.0, use_beep: bool = false) -> void:
	var pb := beep_pb if use_beep else sfx_pb
	if pb == null or sfx_vol <= 0.005:
		return
	vol *= sfx_vol
	var rate := 22050.0
	var count := int(minf(float(pb.get_frames_available()), dur * rate))
	if count <= 0:
		return
	var frames := PackedVector2Array()
	frames.resize(count)
	var ph := 0.0
	for i in count:
		var t := float(i) / float(count)
		var f := lerpf(freq, slide_to, t) if slide_to > 0.0 else freq
		ph += f / rate
		var env := (1.0 - t) * vol
		var s := sin(ph * TAU) * env
		frames[i] = Vector2(s, s)
	pb.push_buffer(frames)

func play_noise_burst(dur: float, vol: float = 0.3, tone_freq: float = 140.0) -> void:
	if sfx_pb == null or sfx_vol <= 0.005:
		return
	vol *= sfx_vol
	var rate := 22050.0
	var count := int(minf(float(sfx_pb.get_frames_available()), dur * rate))
	if count <= 0:
		return
	var frames := PackedVector2Array()
	frames.resize(count)
	var ph := 0.0
	for i in count:
		var t := float(i) / float(count)
		var env := pow(1.0 - t, 1.8) * vol
		ph += lerpf(tone_freq, 40.0, t) / rate
		var s := (randf_range(-1.0, 1.0) * 0.65 + sin(ph * TAU) * 0.35) * env
		frames[i] = Vector2(s, s)
	sfx_pb.push_buffer(frames)

func play_footstep(crouching: bool) -> void:
	var v: float = 0.032 if crouching else 0.075
	play_noise_burst(0.055, v, 115.0)
	play_tone(78.0, 0.035, v * 0.85, 42.0, false)

func play_c4_tick(urgent: bool) -> void:
	if beep_pb == null:
		return
	var rate := 22050.0
	var count := int(minf(float(beep_pb.get_frames_available()), 0.11 * rate))
	if count <= 0:
		return
	var frames := PackedVector2Array()
	frames.resize(count)
	var ph1 := 0.0
	var ph2 := 0.0
	var f1: float = 2850.0 if urgent else 2420.0
	var f2: float = 3420.0 if urgent else 2900.0
	for i in count:
		var t := float(i) / float(count)
		var p1 := exp(-t * 18.0) if t < 0.45 else 0.0
		var p2 := exp(-(t - 0.45) * 16.0) if t >= 0.45 else 0.0
		ph1 += f1 / rate
		ph2 += f2 / rate
		var s := (sin(ph1 * TAU) * p1 + sin(ph2 * TAU) * 0.75 * p2) * 0.24
		frames[i] = Vector2(s, s)
	beep_pb.push_buffer(frames)

func update_menu_music(delta: float) -> void:
	if music_pb == null or phase != "MENU" or menu_music_vol <= 0.01:
		return
	var avail: int = music_pb.get_frames_available()
	if avail <= 256:
		return
	var rate := 22050.0
	var n: int = mini(avail, 1024)
	var frames := PackedVector2Array()
	frames.resize(n)
	for i in n:
		music_phase += 1.0 / rate
		var bar: float = fmod(music_phase, 8.0)
		var root: float = 55.0 if bar < 4.0 else (65.41 if bar < 6.0 else 49.0)
		var sub := sin(music_phase * root * TAU) * 0.42
		var fifth := sin(music_phase * (root * 1.5) * TAU) * 0.24
		var pad := sin(music_phase * (root * 2.0) * TAU + sin(music_phase * 0.8) * 0.4) * 0.18
		var pulse := 0.65 + 0.35 * sin(music_phase * 2.1)
		var s := clampf((sub + fifth + pad) * pulse * menu_music_vol * 0.32, -0.45, 0.45)
		frames[i] = Vector2(s, s)
	music_pb.push_buffer(frames)

var bot_sfx_cd: float = 0.0

func play_gunshot_synth(dur: float, vol: float, punch_hz: float, crack_mix: float, suppressed: bool = false) -> void:
	if sfx_pb == null or vol <= 0.02:
		return
	var rate := 22050.0
	var count := int(minf(float(sfx_pb.get_frames_available()), dur * rate))
	if count <= 0:
		return
	var frames := PackedVector2Array()
	frames.resize(count)
	var ph_low := 0.0
	var ph_mid := 0.0
	var lp := 0.0
	for i in count:
		var t := float(i) / float(count)
		var trans := exp(-t * (28.0 if suppressed else 16.0))
		var tail := exp(-t * (14.0 if suppressed else 6.5))
		ph_low += lerpf(punch_hz, 38.0, minf(1.0, t * 3.5)) / rate
		ph_mid += lerpf(punch_hz * 2.4, 90.0, t) / rate
		var white := randf_range(-1.0, 1.0)
		lp = lerpf(lp, white, 0.22 if suppressed else 0.58)
		var snap := sin(ph_mid * 1.7 * TAU) * exp(-t * 42.0) * 0.45
		var body := (sin(ph_low * TAU) * 0.62 + sin(ph_mid * TAU) * 0.38 + snap) * trans
		var crack := lp * crack_mix * tail
		var s := clampf((body + crack) * vol, -0.92, 0.92)
		frames[i] = Vector2(s, s)
	sfx_pb.push_buffer(frames)

func sfx_shoot(wid: String, vol_scale: float = 1.0) -> void:
	if wid == "awp":
		play_gunshot_synth(0.28, 0.50 * vol_scale, 130.0, 0.95, false)
	elif wid == "ssg08":
		play_gunshot_synth(0.22, 0.42 * vol_scale, 150.0, 0.85, false)
	elif wid in ["nova", "sawedoff", "mag7", "xm1014"]:
		play_gunshot_synth(0.20, 0.44 * vol_scale, 125.0, 0.90, false)
	elif wid == "ak47" or wid == "galil":
		play_gunshot_synth(0.13, 0.34 * vol_scale, 175.0, 0.80, false)
	elif wid == "m4a1s":
		play_gunshot_synth(0.08, 0.20 * vol_scale, 240.0, 0.35, true)
	elif wid == "usps":
		play_gunshot_synth(0.07, 0.18 * vol_scale, 260.0, 0.30, true)
	elif wid == "deagle":
		play_gunshot_synth(0.18, 0.42 * vol_scale, 165.0, 0.88, false)
	elif wid == "knife" or wid == "butterfly" or wid == "bayonet":
		play_noise_burst(0.06, 0.10 * vol_scale, 520.0)
	else:
		play_gunshot_synth(0.10, 0.26 * vol_scale, 210.0, 0.65, false)

func to_3d(v2: Vector2, y: float = 0.0) -> Vector3:
	return Vector3((v2.x - 1200.0) * MAP_SCALE, y, (v2.y - 1000.0) * MAP_SCALE)

func to_2d(v3: Vector3) -> Vector2:
	return Vector2(v3.x / MAP_SCALE + 1200.0, v3.z / MAP_SCALE + 1000.0)

func build_environment() -> void:
	var env := Environment.new()
	env.background_mode = Environment.BG_COLOR
	env.background_color = Color(0.52, 0.64, 0.76)
	env.ambient_light_source = Environment.AMBIENT_SOURCE_COLOR
	env.ambient_light_color = Color(0.76, 0.72, 0.66)
	env.ambient_light_energy = 0.68
	env.fog_enabled = true
	env.fog_light_color = Color(0.68, 0.65, 0.60)
	env.fog_density = 0.0065

	var we := WorldEnvironment.new()
	we.environment = env
	add_child(we)

	var sun := DirectionalLight3D.new()
	sun.rotation_degrees = Vector3(-46, 38, 0)
	sun.light_energy = 0.88
	sun.light_color = Color(0.96, 0.92, 0.86)
	sun.shadow_enabled = false
	add_child(sun)

	menu_cam = Camera3D.new()
	menu_cam.position = Vector3(0, 22, 34)
	add_child(menu_cam)
	menu_cam.look_at(Vector3(0, 2, 0), Vector3.UP)
	menu_cam.current = true

	spectate_cam = Camera3D.new()
	add_child(spectate_cam)

	map_root = Node3D.new()
	add_child(map_root)

	world_root = Node3D.new()
	add_child(world_root)

func make_noise_tex(col_a: Color, col_b: Color, freq: float = 0.09, sz: int = 64, streak_x: float = 1.0) -> ImageTexture:
	var noise := FastNoiseLite.new()
	noise.seed = randi()
	noise.frequency = freq
	noise.fractal_octaves = 3
	var img := Image.create(sz, sz, false, Image.FORMAT_RGBA8)
	for y in sz:
		for x in sz:
			var n: float = clampf((noise.get_noise_2d(float(x) * streak_x, float(y)) + 1.0) * 0.5, 0.0, 1.0)
			img.set_pixel(x, y, col_a.lerp(col_b, n))
	return ImageTexture.create_from_image(img)

func make_tex_mat(col: Color, freq: float = 0.09, rough: float = 0.92, metal: float = 0.0, uv_scale: float = 0.35, streak_x: float = 1.0) -> StandardMaterial3D:
	var m := StandardMaterial3D.new()
	m.albedo_texture = make_noise_tex(col.darkened(0.14), col.lightened(0.06), freq, 64, streak_x)
	m.uv1_triplanar = true
	m.uv1_scale = Vector3(uv_scale, uv_scale, uv_scale)
	m.roughness = rough
	m.metallic = metal
	return m

func make_mat(col: Color, alpha: float = 1.0, rough: float = 0.85, metal: float = 0.0) -> StandardMaterial3D:
	var m := StandardMaterial3D.new()
	m.albedo_color = Color(col.r, col.g, col.b, alpha)
	m.roughness = rough
	m.metallic = metal
	if alpha < 1.0:
		m.transparency = BaseMaterial3D.TRANSPARENCY_ALPHA
	return m

func rebuild_map(map_id: String) -> void:
	for c in map_root.get_children():
		c.queue_free()

	var mdata: Dictionary = MAPS[map_id]
	var fcol_base: Color = Color(mdata["floor_col"]).darkened(0.16)

	var floor_body := StaticBody3D.new()
	floor_body.collision_layer = 1
	floor_body.collision_mask = 0
	var floor_mesh := MeshInstance3D.new()
	var fbox := BoxMesh.new()
	fbox.size = Vector3(MAP_W, 0.5, MAP_H)
	floor_mesh.mesh = fbox
	floor_mesh.material_override = make_tex_mat(fcol_base, 0.11, 0.95, 0.0, 0.28)
	floor_body.position = Vector3(0, -0.25, 0)
	var fcol := CollisionShape3D.new()
	var fshape := BoxShape3D.new()
	fshape.size = fbox.size
	fcol.shape = fshape
	floor_body.add_child(floor_mesh)
	floor_body.add_child(fcol)
	map_root.add_child(floor_body)

	var mat_tile := make_mat(fcol_base.darkened(0.08), 1.0, 0.95)
	for gx in range(-40, 44, 8):
		var strip := MeshInstance3D.new()
		var sbm := BoxMesh.new()
		sbm.size = Vector3(0.14, 0.015, MAP_H - 2.0)
		strip.mesh = sbm
		strip.position = Vector3(float(gx), 0.008, 0)
		strip.material_override = mat_tile
		map_root.add_child(strip)
	for gz in range(-32, 36, 8):
		var strip := MeshInstance3D.new()
		var sbm := BoxMesh.new()
		sbm.size = Vector3(MAP_W - 2.0, 0.015, 0.14)
		strip.mesh = sbm
		strip.position = Vector3(0, 0.008, float(gz))
		strip.material_override = mat_tile
		map_root.add_child(strip)

	var sites: Dictionary = mdata["sites"]
	for k in sites.keys():
		var r: Rect2 = sites[k]
		var sm := MeshInstance3D.new()
		var pmesh := BoxMesh.new()
		pmesh.size = Vector3(r.size.x * MAP_SCALE, 0.03, r.size.y * MAP_SCALE)
		sm.mesh = pmesh
		sm.material_override = make_mat(Color(0.88, 0.22, 0.16, 0.28), 0.28)
		sm.position = to_3d(r.position + r.size * 0.5, 0.018)
		map_root.add_child(sm)

		var lbl3d := Label3D.new()
		lbl3d.text = "SITE " + str(k)
		lbl3d.font_size = 96
		lbl3d.modulate = Color(1.0, 0.35, 0.25, 0.9)
		lbl3d.billboard = BaseMaterial3D.BILLBOARD_ENABLED
		lbl3d.position = to_3d(r.position + r.size * 0.5, 3.4)
		map_root.add_child(lbl3d)

	if mdata.has("callouts"):
		for co in mdata["callouts"]:
			var clbl := Label3D.new()
			clbl.text = str(co[0])
			clbl.font_size = 54
			clbl.modulate = Color(0.95, 0.95, 0.98, 0.65)
			clbl.billboard = BaseMaterial3D.BILLBOARD_ENABLED
			clbl.position = to_3d(co[1], 4.2)
			map_root.add_child(clbl)

	var spawns: Dictionary = mdata["spawns"]
	for k in spawns.keys():
		var r: Rect2 = spawns[k]
		var zm := MeshInstance3D.new()
		var pmesh := BoxMesh.new()
		pmesh.size = Vector3(r.size.x * MAP_SCALE, 0.025, r.size.y * MAP_SCALE)
		zm.mesh = pmesh
		zm.material_override = make_mat(Color(0.32, 0.35, 0.38, 0.38), 0.38)
		zm.position = to_3d(r.position + r.size * 0.5, 0.014)
		map_root.add_child(zm)

	var wcol_base: Color = Color(mdata["wall_col"]).darkened(0.12)
	var mat_wall := make_tex_mat(wcol_base, 0.10, 0.93, 0.0, 0.32)
	var mat_trim := make_tex_mat(Color(mdata["trim_col"]).darkened(0.12), 0.12, 0.90, 0.0, 0.4)
	var mat_plinth := make_tex_mat(wcol_base.darkened(0.26), 0.14, 0.95, 0.0, 0.45)
	var mat_box := make_tex_mat(Color(mdata["box_col"]).darkened(0.08), 0.14, 0.88, 0.0, 0.55, 0.25)
	var mat_box_strap := make_mat(Color(0.18, 0.14, 0.10), 1.0, 0.80)
	var mat_door := make_tex_mat(Color(0.22, 0.30, 0.38) if map_id == "dust2" else Color(0.34, 0.22, 0.14), 0.12, 0.70, 0.25, 0.45)
	var mat_barrel := make_tex_mat(Color(0.18, 0.32, 0.46) if map_id != "inferno" else Color(0.40, 0.22, 0.14), 0.15, 0.60, 0.35, 0.6)

	for w in mdata["walls"]:
		var wx: float = float(w[0]) * MAP_SCALE
		var wz: float = float(w[1]) * MAP_SCALE
		var ww: float = float(w[2]) * MAP_SCALE
		var wd: float = float(w[3]) * MAP_SCALE
		var wh: float = float(w[4])
		var wtype: String = str(w[5])

		var sb := StaticBody3D.new()
		sb.collision_layer = 1
		sb.collision_mask = 0
		sb.position = Vector3(wx - MAP_W * 0.5 + ww * 0.5, wh * 0.5, wz - MAP_H * 0.5 + wd * 0.5)

		var mi := MeshInstance3D.new()
		var bm := BoxMesh.new()
		bm.size = Vector3(ww, wh, wd)
		mi.mesh = bm
		mi.material_override = mat_wall if wtype == "wall" else (mat_box if wtype == "box" else mat_door)

		if wtype == "wall":
			var trim := MeshInstance3D.new()
			var tbm := BoxMesh.new()
			tbm.size = Vector3(ww + 0.18, 0.36, wd + 0.18)
			trim.mesh = tbm
			trim.position = Vector3(0, wh * 0.5 - 0.16, 0)
			trim.material_override = mat_trim
			sb.add_child(trim)

			var plinth := MeshInstance3D.new()
			var pbm := BoxMesh.new()
			pbm.size = Vector3(ww + 0.14, 0.45, wd + 0.14)
			plinth.mesh = pbm
			plinth.position = Vector3(0, -wh * 0.5 + 0.22, 0)
			plinth.material_override = mat_plinth
			sb.add_child(plinth)
		elif wtype == "box":
			var strap := MeshInstance3D.new()
			var sbm := BoxMesh.new()
			sbm.size = Vector3(ww + 0.05, 0.16, wd + 0.05)
			strap.mesh = sbm
			strap.position = Vector3(0, wh * 0.22, 0)
			strap.material_override = mat_box_strap
			sb.add_child(strap)

			var lid := MeshInstance3D.new()
			var lbm := BoxMesh.new()
			lbm.size = Vector3(ww + 0.06, 0.14, wd + 0.06)
			lid.mesh = lbm
			lid.position = Vector3(0, wh * 0.5 - 0.07, 0)
			lid.material_override = mat_box_strap
			sb.add_child(lid)

		var cs := CollisionShape3D.new()
		var bs := BoxShape3D.new()
		bs.size = bm.size
		cs.shape = bs

		sb.add_child(mi)
		sb.add_child(cs)
		map_root.add_child(sb)

	for bpos2 in [Vector2(1740, 320), Vector2(2150, 560), Vector2(360, 480), Vector2(1180, 740)]:
		var bbody := StaticBody3D.new()
		bbody.collision_layer = 1
		bbody.collision_mask = 0
		bbody.position = to_3d(bpos2, 0.6)
		var bmi := MeshInstance3D.new()
		var cyl := CylinderMesh.new()
		cyl.top_radius = 0.42
		cyl.bottom_radius = 0.42
		cyl.height = 1.2
		bmi.mesh = cyl
		bmi.material_override = mat_barrel
		var bcs := CollisionShape3D.new()
		var bcyl := CylinderShape3D.new()
		bcyl.radius = 0.42
		bcyl.height = 1.2
		bcs.shape = bcyl
		bbody.add_child(bmi)
		bbody.add_child(bcs)
		map_root.add_child(bbody)

	var mat_bg := make_tex_mat(wcol_base.darkened(0.14), 0.08, 0.92, 0.0, 0.25)
	var mat_roof := make_mat(Color(mdata["trim_col"]).darkened(0.28), 1.0, 0.85)
	var mat_win := make_mat(Color(0.12, 0.16, 0.22), 1.0, 0.25, 0.4)
	for bg in [
		[Vector3(-62, 9, -30), Vector3(16, 18, 22)],
		[Vector3(-60, 12, 18), Vector3(14, 24, 18)],
		[Vector3(-64, 7, -2), Vector3(12, 14, 14)],
		[Vector3(62, 10, -24), Vector3(18, 20, 22)],
		[Vector3(60, 13, 22), Vector3(15, 26, 18)],
		[Vector3(64, 8, 0), Vector3(12, 16, 16)],
		[Vector3(-26, 11, -54), Vector3(24, 22, 16)],
		[Vector3(26, 9, -54), Vector3(20, 18, 16)],
		[Vector3(0, 14, -58), Vector3(16, 28, 14)],
		[Vector3(-22, 9, 56), Vector3(22, 18, 16)],
		[Vector3(22, 11, 56), Vector3(22, 22, 16)]
	]:
		var bpos: Vector3 = bg[0]
		var bsz: Vector3 = bg[1]
		add_map_block(bpos, bsz, mat_bg, Vector3.ZERO, false)
		# Pitched / stepped roof cap & cornice
		add_map_block(bpos + Vector3(0, bsz.y * 0.5 + 0.35, 0), Vector3(bsz.x + 0.8, 0.7, bsz.z + 0.8), mat_roof, Vector3.ZERO, false)
		add_map_block(bpos + Vector3(0, bsz.y * 0.5 + 1.2, 0), Vector3(bsz.x * 0.55, 1.2, bsz.z * 0.55), mat_roof, Vector3.ZERO, false)
		# Multi-floor window strips on facades
		for fl in range(2, int(bsz.y) - 2, 4):
			add_map_block(Vector3(bpos.x, float(fl), bpos.z), Vector3(bsz.x + 0.15, 1.1, bsz.z * 0.72), mat_win, Vector3.ZERO, false)
			add_map_block(Vector3(bpos.x, float(fl), bpos.z), Vector3(bsz.x * 0.72, 1.1, bsz.z + 0.15), mat_win, Vector3.ZERO, false)

	# Walkable ramps, covered tunnels ("тёмка"), elevated bombsites, and map landmarks
	build_map_extras(map_id, mat_wall, mat_trim, mat_plinth, mat_box, mat_door)

	# Extra tactical concrete barriers on maps
	for jpos in [Vector2(1140, 1280), Vector2(1980, 920), Vector2(280, 740)]:
		var jb := StaticBody3D.new()
		jb.collision_layer = 1
		jb.collision_mask = 0
		jb.position = to_3d(jpos, 0.55)
		var jmi := MeshInstance3D.new()
		var jbm := BoxMesh.new()
		jbm.size = Vector3(2.4, 1.1, 0.65)
		jmi.mesh = jbm
		jmi.material_override = mat_plinth
		var jcs := CollisionShape3D.new()
		var jbs := BoxShape3D.new()
		jbs.size = jbm.size
		jcs.shape = jbs
		jb.add_child(jmi)
		jb.add_child(jcs)
		map_root.add_child(jb)

	bomb_mesh = build_c4_model()
	bomb_mesh.visible = false
	map_root.add_child(bomb_mesh)

func add_map_block(pos: Vector3, sz: Vector3, mat: Material, rot_deg: Vector3 = Vector3.ZERO, has_col: bool = true) -> void:
	var sb := StaticBody3D.new()
	sb.collision_layer = 1 if has_col else 0
	sb.collision_mask = 0
	sb.position = pos
	sb.rotation_degrees = rot_deg
	var mi := MeshInstance3D.new()
	var bm := BoxMesh.new()
	bm.size = sz
	mi.mesh = bm
	mi.material_override = mat
	sb.add_child(mi)
	if has_col:
		var cs := CollisionShape3D.new()
		var bs := BoxShape3D.new()
		bs.size = sz
		cs.shape = bs
		sb.add_child(cs)
	map_root.add_child(sb)

func build_map_extras(map_id: String, mat_wall: Material, mat_trim: Material, mat_plinth: Material, mat_box: Material, mat_door: Material) -> void:
	var mdata: Dictionary = MAPS[map_id]
	if map_id != "aim_map":
		# Elevated Bombsite A & B platforms + walkable ramps
		var site_a_c: Vector2 = mdata["sites"]["A"].position + mdata["sites"]["A"].size * 0.5
		var site_b_c: Vector2 = mdata["sites"]["B"].position + mdata["sites"]["B"].size * 0.5
		add_map_block(to_3d(site_a_c, 0.30), Vector3(14.0, 0.6, 10.5), mat_plinth)
		add_map_block(to_3d(site_b_c, 0.28), Vector3(14.0, 0.56, 10.5), mat_plinth)

	if map_id == "dust2":
		# Covered B Tunnels ("Тёмка") with roof & dim warm tunnel light
		add_map_block(to_3d(Vector2(220, 1020), 3.6), Vector3(13.0, 0.5, 28.0), mat_wall)
		add_map_block(to_3d(Vector2(220, 1020), 3.2), Vector3(13.0, 0.3, 28.0), mat_plinth, Vector3.ZERO, false)
		var tlight := OmniLight3D.new()
		tlight.position = to_3d(Vector2(240, 1020), 2.8)
		tlight.light_color = Color(1.0, 0.78, 0.45)
		tlight.light_energy = 1.6
		tlight.omni_range = 14.0
		map_root.add_child(tlight)
		# Short A Catwalk elevated deck + ramp from Mid
		add_map_block(to_3d(Vector2(1620, 560), 0.8), Vector3(5.2, 1.6, 11.0), mat_plinth)
		add_map_block(to_3d(Vector2(1420, 860), 0.4), Vector3(4.6, 0.5, 6.2), mat_plinth, Vector3(14, 0, 0))
		# Long A Car prop
		add_map_block(to_3d(Vector2(2220, 620), 0.55), Vector3(2.2, 1.1, 4.2), make_mat(Color(0.22, 0.32, 0.44), 1.0, 0.45, 0.4))
		add_map_block(to_3d(Vector2(2220, 620), 1.15), Vector3(1.9, 0.6, 2.2), make_mat(Color(0.16, 0.22, 0.30)), Vector3.ZERO, false)
	elif map_id == "mirage":
		# Blueprint Mirage 3D: B Apartments Roof, Van/Car, Market, Window, Connector, Palace & Pillars, Tetris
		add_map_block(to_3d(Vector2(740, 240), 3.9), Vector3(22.0, 0.5, 8.5), mat_wall)
		add_map_block(to_3d(Vector2(260, 260), 0.65), Vector3(4.2, 1.3, 2.2), make_mat(Color(0.76, 0.76, 0.78), 1.0, 0.55, 0.2)) # B Van/Car
		add_map_block(to_3d(Vector2(440, 860), 3.9), Vector3(13.0, 0.5, 9.5), mat_trim) # Market roof
		add_map_block(to_3d(Vector2(880, 800), 0.85), Vector3(4.6, 1.7, 5.8), mat_plinth) # Window elevated floor
		add_map_block(to_3d(Vector2(880, 800), 4.0), Vector3(5.6, 0.5, 7.0), mat_trim)
		add_map_block(to_3d(Vector2(1100, 1140), 3.9), Vector3(6.0, 0.5, 11.0), mat_wall) # Connector roof
		add_map_block(to_3d(Vector2(1820, 1620), 3.9), Vector3(24.0, 0.5, 9.5), mat_trim) # Palace roof
		for px in [1620, 1760, 1900, 2040]:
			add_map_block(to_3d(Vector2(px, 1600), 1.95), Vector3(0.8, 3.9, 0.8), mat_plinth) # Palace pillars
		add_map_block(to_3d(Vector2(1440, 1160), 2.3), Vector3(2.0, 0.9, 2.0), mat_box) # Tetris top crate
		add_map_block(to_3d(Vector2(960, 1740), 1.15), Vector3(2.8, 2.3, 2.8), mat_door) # Ticket Booth
	elif map_id == "inferno":
		# Sloped Banana & Logs
		add_map_block(to_3d(Vector2(240, 1120), 0.35), Vector3(5.6, 0.5, 12.0), mat_plinth, Vector3(8, 0, 0))
		add_map_block(to_3d(Vector2(180, 960), 0.45), Vector3(2.2, 0.9, 1.4), mat_box)
		# B Site Fountain
		var fnt := MeshInstance3D.new()
		var fcyl := CylinderMesh.new()
		fcyl.top_radius = 1.6; fcyl.bottom_radius = 1.8; fcyl.height = 0.9
		fnt.mesh = fcyl; fnt.position = to_3d(Vector2(340, 340), 0.9); fnt.material_override = mat_wall
		map_root.add_child(fnt)
		# Covered A Apartments ("Тёмка") & Library Arch
		add_map_block(to_3d(Vector2(2040, 960), 3.6), Vector3(11.0, 0.5, 20.0), mat_trim)
		add_map_block(to_3d(Vector2(1180, 280), 3.6), Vector3(12.0, 0.5, 4.0), mat_wall)
	elif map_id == "nuke":
		# Nuke Cooling Towers & Silo + Hut Roof
		for sx in [-38.0, 38.0]:
			var silo := MeshInstance3D.new()
			var scyl := CylinderMesh.new()
			scyl.top_radius = 4.5; scyl.bottom_radius = 6.2; scyl.height = 24.0
			silo.mesh = scyl; silo.position = Vector3(sx, 12.0, -48.0); silo.material_override = mat_wall
			map_root.add_child(silo)
		add_map_block(to_3d(Vector2(1900, 360), 3.8), Vector3(9.0, 0.5, 9.0), mat_trim)
		add_map_block(to_3d(Vector2(360, 1020), 3.6), Vector3(12.0, 0.5, 24.0), mat_wall)
	elif map_id in ["ancient", "anubis"]:
		# Temple Pyramid & Canal Bridge Roofs
		add_map_block(to_3d(Vector2(1180, 880), 3.6), Vector3(10.0, 0.5, 14.0), mat_trim)
		add_map_block(to_3d(Vector2(240, 1020), 3.6), Vector3(11.0, 0.5, 22.0), mat_wall)
		add_map_block(Vector3(0, 10, -56), Vector3(18, 16, 18), mat_trim, Vector3(0, 45, 0), false)
	elif map_id == "vertigo":
		# Skyscraper Construction Crane above A Site
		add_map_block(Vector3(34, 18, -36), Vector3(2.2, 36.0, 2.2), mat_trim, Vector3.ZERO, false)
		add_map_block(Vector3(22, 35, -36), Vector3(26.0, 1.8, 1.8), mat_trim, Vector3.ZERO, false)
	elif map_id == "train":
		# Train Yard Roofs & Overhead Gantry
		add_map_block(to_3d(Vector2(240, 980), 3.8), Vector3(12.0, 0.5, 24.0), mat_wall)
		add_map_block(to_3d(Vector2(1200, 500), 4.2), Vector3(48.0, 0.6, 3.0), mat_trim, Vector3.ZERO, false)
	elif map_id in ["overpass", "cache", "cobblestone", "office", "italy"]:
		# Covered Tunnels, Apartments & Castle/Town Roofs
		add_map_block(to_3d(Vector2(240, 1020), 3.6), Vector3(12.0, 0.5, 24.0), mat_wall)
		add_map_block(to_3d(Vector2(2040, 960), 3.6), Vector3(11.0, 0.5, 20.0), mat_trim)
		if map_id == "office":
			add_map_block(Vector3(0, 4.5, 0), Vector3(MAP_W, 0.4, MAP_H), mat_wall, Vector3.ZERO, false)

func build_character_model(parent: Node3D, team: String) -> void:
	var is_t := (team == "T")
	var jacket_col := Color(0.46, 0.35, 0.23) if is_t else Color(0.14, 0.21, 0.31)
	var vest_col := Color(0.18, 0.16, 0.14) if is_t else Color(0.10, 0.15, 0.22)
	var pants_col := Color(0.28, 0.25, 0.20) if is_t else Color(0.12, 0.16, 0.23)
	var boot_col := Color(0.09, 0.08, 0.08)
	var skin_col := Color(0.76, 0.60, 0.48)
	var gear_col := Color(0.62, 0.20, 0.14) if is_t else Color(0.11, 0.19, 0.29)

	var mat_jacket := make_tex_mat(jacket_col, 0.18, 0.86, 0.0, 2.2)
	var mat_pants := make_tex_mat(pants_col, 0.18, 0.88, 0.0, 2.2)
	var mat_vest := make_tex_mat(vest_col, 0.22, 0.78, 0.08, 2.5)
	var mat_boot := make_mat(boot_col, 1.0, 0.62)
	var mat_skin := make_mat(skin_col, 1.0, 0.74)
	var mat_glove := make_mat(Color(0.12, 0.12, 0.14), 1.0, 0.68)
	var mat_gear := make_mat(gear_col, 1.0, 0.72)

	# Articulated Legs (Thigh + Knee Pad + Shin + Tactical Boot)
	for i in 2:
		var lx: float = -0.13 if i == 0 else 0.13
		var leg_piv := Node3D.new()
		leg_piv.name = "LegL" if i == 0 else "LegR"
		leg_piv.position = Vector3(lx, -0.10, 0)
		parent.add_child(leg_piv)

		var thigh := MeshInstance3D.new()
		var thm := CapsuleMesh.new()
		thm.radius = 0.092; thm.height = 0.36
		thigh.mesh = thm; thigh.position = Vector3(0, -0.16, 0); thigh.material_override = mat_pants
		leg_piv.add_child(thigh)

		var shin := MeshInstance3D.new()
		var shm2 := CapsuleMesh.new()
		shm2.radius = 0.078; shm2.height = 0.34
		shin.mesh = shm2; shin.position = Vector3(0, -0.46, 0.01); shin.material_override = mat_pants
		leg_piv.add_child(shin)

		var knee := MeshInstance3D.new()
		var km := BoxMesh.new()
		km.size = Vector3(0.13, 0.12, 0.08)
		knee.mesh = km; knee.position = Vector3(0, -0.32, -0.075); knee.material_override = mat_vest
		leg_piv.add_child(knee)

		var boot := MeshInstance3D.new()
		var bm := BoxMesh.new()
		bm.size = Vector3(0.13, 0.12, 0.25)
		boot.mesh = bm; boot.position = Vector3(0, -0.66, -0.045); boot.material_override = mat_boot
		leg_piv.add_child(boot)

		if i == 1:
			var holster := MeshInstance3D.new()
			var hlm := BoxMesh.new(); hlm.size = Vector3(0.06, 0.16, 0.11)
			holster.mesh = hlm; holster.position = Vector3(0.09, -0.18, 0.0); holster.material_override = mat_vest
			leg_piv.add_child(holster)

	# Tactical Torso + Plate Carrier + Pouches + Belt
	var torso := MeshInstance3D.new()
	var tm := CapsuleMesh.new()
	tm.radius = 0.21; tm.height = 0.62
	torso.mesh = tm; torso.scale = Vector3(1.12, 1.0, 0.72); torso.position = Vector3(0, 0.17, 0); torso.material_override = mat_jacket
	parent.add_child(torso)

	var vest := MeshInstance3D.new()
	var vm := BoxMesh.new()
	vm.size = Vector3(0.42, 0.40, 0.28)
	vest.mesh = vm; vest.position = Vector3(0, 0.22, 0); vest.material_override = mat_vest
	parent.add_child(vest)

	for px in [-0.11, 0.0, 0.11]:
		var pouch := MeshInstance3D.new()
		var pm2 := BoxMesh.new(); pm2.size = Vector3(0.08, 0.12, 0.05)
		pouch.mesh = pm2; pouch.position = Vector3(px, 0.15, -0.155); pouch.material_override = mat_gear
		parent.add_child(pouch)

	var belt := MeshInstance3D.new()
	var blm := BoxMesh.new(); blm.size = Vector3(0.44, 0.06, 0.29)
	belt.mesh = blm; belt.position = Vector3(0, -0.02, 0); belt.material_override = mat_boot
	parent.add_child(belt)

	for sx in [-0.24, 0.24]:
		var sh := MeshInstance3D.new()
		var shm := SphereMesh.new()
		shm.radius = 0.10; shm.height = 0.18
		sh.mesh = shm; sh.position = Vector3(sx, 0.39, 0); sh.material_override = mat_vest if not is_t else mat_jacket
		parent.add_child(sh)

	# Articulated Arms + Forearms + Tactical Gloves
	for i in 2:
		var ax: float = -0.27 if i == 0 else 0.27
		var arm_piv := Node3D.new()
		arm_piv.name = "ArmL" if i == 0 else "ArmR"
		arm_piv.position = Vector3(ax, 0.37, 0)
		parent.add_child(arm_piv)

		var uarm := MeshInstance3D.new()
		var uam := CapsuleMesh.new(); uam.radius = 0.068; uam.height = 0.24
		uarm.mesh = uam; uarm.position = Vector3(0, -0.10, -0.04); uarm.rotation_degrees = Vector3(28, 0, 0); uarm.material_override = mat_jacket
		arm_piv.add_child(uarm)

		var farm := MeshInstance3D.new()
		var fam := CapsuleMesh.new(); fam.radius = 0.058; fam.height = 0.24
		farm.mesh = fam; farm.position = Vector3(-0.04 if i == 1 else 0.04, -0.21, -0.18); farm.rotation_degrees = Vector3(76, 0, 0); farm.material_override = mat_skin if is_t else mat_jacket
		arm_piv.add_child(farm)

		var glove := MeshInstance3D.new()
		var glm := SphereMesh.new(); glm.radius = 0.062; glm.height = 0.11
		glove.mesh = glm; glove.position = Vector3(-0.06 if i == 1 else 0.06, -0.23, -0.30); glove.material_override = mat_glove
		arm_piv.add_child(glove)

	# Neck, Head, Balaclava / Helmet + NVG + Eyes
	var neck := MeshInstance3D.new()
	var nm := CylinderMesh.new()
	nm.top_radius = 0.072; nm.bottom_radius = 0.082; nm.height = 0.12
	neck.mesh = nm; neck.position = Vector3(0, 0.49, 0); neck.material_override = mat_skin
	parent.add_child(neck)

	var head := MeshInstance3D.new()
	var hm := SphereMesh.new()
	hm.radius = 0.16; hm.height = 0.32
	head.mesh = hm; head.position = Vector3(0, 0.64, 0); head.material_override = mat_skin
	parent.add_child(head)

	if is_t:
		var mask := MeshInstance3D.new()
		var mkm := CylinderMesh.new()
		mkm.top_radius = 0.166; mkm.bottom_radius = 0.172; mkm.height = 0.15
		mask.mesh = mkm; mask.position = Vector3(0, 0.565, 0); mask.material_override = mat_gear
		parent.add_child(mask)
		var shades := MeshInstance3D.new()
		var sdm := BoxMesh.new(); sdm.size = Vector3(0.24, 0.055, 0.06)
		shades.mesh = sdm; shades.position = Vector3(0, 0.665, -0.145); shades.material_override = make_mat(Color(0.06, 0.07, 0.10), 1.0, 0.25, 0.4)
		parent.add_child(shades)
	else:
		var helm := MeshInstance3D.new()
		var hsm := SphereMesh.new()
		hsm.radius = 0.190; hsm.height = 0.23
		helm.mesh = hsm; helm.position = Vector3(0, 0.71, 0); helm.material_override = mat_gear
		parent.add_child(helm)
		var nvg := MeshInstance3D.new()
		var nvm := BoxMesh.new(); nvm.size = Vector3(0.18, 0.055, 0.08)
		nvg.mesh = nvm; nvg.position = Vector3(0, 0.74, -0.165); nvg.material_override = make_mat(Color(0.12, 0.34, 0.22), 1.0, 0.3, 0.6)
		parent.add_child(nvg)
		var resp := MeshInstance3D.new()
		var rpm := CylinderMesh.new(); rpm.top_radius = 0.158; rpm.bottom_radius = 0.165; rpm.height = 0.12
		resp.mesh = rpm; resp.position = Vector3(0, 0.56, 0); resp.material_override = mat_vest
		parent.add_child(resp)

	# Visible Facial Features on -Z front
	var mat_eye_w := make_mat(Color(0.96, 0.96, 0.98), 1.0, 0.3)
	var mat_pupil := make_mat(Color(0.06, 0.06, 0.08), 1.0, 0.2)
	for ex in [-0.052, 0.052]:
		var eye := MeshInstance3D.new()
		var em := SphereMesh.new(); em.radius = 0.022; em.height = 0.040
		eye.mesh = em; eye.position = Vector3(ex, 0.66, -0.145); eye.material_override = mat_eye_w
		parent.add_child(eye)
		var pup := MeshInstance3D.new()
		var pm := SphereMesh.new(); pm.radius = 0.012; pm.height = 0.022
		pup.mesh = pm; pup.position = Vector3(ex, 0.66, -0.164); pup.material_override = mat_pupil
		parent.add_child(pup)

	# Prominent Weapon Holder in bot's hands pointing straight along -Z look direction
	var wh := Node3D.new()
	wh.name = "WeaponHolder"
	wh.position = Vector3(0.18, 0.18, -0.44)
	wh.scale = Vector3(1.25, 1.25, 1.25)
	parent.add_child(wh)

func update_bot_weapon_mesh(bot: Dictionary) -> void:
	var body: CharacterBody3D = bot["node"]
	if body == null:
		return
	var wh: Node3D = body.get_node_or_null("WeaponHolder")
	if wh == null:
		return
	for c in wh.get_children():
		c.queue_free()
	var wid: String = str(get_active_weapon(bot)["id"])
	var dark := Color(0.13, 0.14, 0.16)
	var metal_c := Color(0.24, 0.26, 0.30)
	if wid in ["glock", "usps", "p250", "deagle", "fiveseven", "tec9", "cz75", "dualies"]:
		add_gun_part(wh, Vector3(0.04, 0.05, 0.22), Vector3(0, 0, -0.02), Color(0.7, 0.72, 0.76) if wid == "deagle" else dark, 0.6)
		add_gun_part(wh, Vector3(0.035, 0.09, 0.05), Vector3(0, -0.05, 0.04), dark, 0.3)
	elif wid in ["awp", "ssg08"]:
		add_gun_part(wh, Vector3(0.06, 0.08, 0.58), Vector3(0, 0, -0.05), Color(0.18, 0.36, 0.20) if wid == "awp" else Color(0.28, 0.34, 0.42), 0.3)
		add_gun_cyl(wh, 0.015, 0.45, Vector3(0, 0.02, -0.45), metal_c, 0.7)
		add_gun_cyl(wh, 0.024, 0.24, Vector3(0, 0.07, -0.05), dark, 0.5)
	elif wid in ["knife", "butterfly", "bayonet"]:
		add_gun_part(wh, Vector3(0.015, 0.04, 0.20), Vector3(0, 0, -0.06), Color(0.75, 0.78, 0.82), 0.85)
	else:
		var body_col := Color(0.48, 0.28, 0.12) if wid == "ak47" else dark
		add_gun_part(wh, Vector3(0.055, 0.08, 0.52), Vector3(0, 0, -0.04), body_col, 0.4)
		add_gun_part(wh, Vector3(0.038, 0.15, 0.06), Vector3(0, -0.09, -0.05), dark, 0.4, Vector3(-14, 0, 0))
		add_gun_cyl(wh, 0.015, 0.32, Vector3(0, 0.01, -0.38), metal_c, 0.65)

func build_c4_model() -> MeshInstance3D:
	var root := MeshInstance3D.new()
	var brick := BoxMesh.new()
	brick.size = Vector3(0.36, 0.12, 0.24)
	root.mesh = brick
	root.material_override = make_tex_mat(Color(0.34, 0.36, 0.26), 0.25, 0.85, 0.0, 2.0)

	var pad := MeshInstance3D.new()
	var pm := BoxMesh.new()
	pm.size = Vector3(0.18, 0.03, 0.16)
	pad.mesh = pm; pad.position = Vector3(-0.04, 0.065, 0.0)
	pad.material_override = make_mat(Color(0.14, 0.15, 0.17), 1.0, 0.5)
	root.add_child(pad)

	var scr := MeshInstance3D.new()
	var sm := BoxMesh.new()
	sm.size = Vector3(0.12, 0.015, 0.05)
	scr.mesh = sm; scr.position = Vector3(-0.04, 0.082, -0.045)
	var scr_m := make_mat(Color(0.15, 0.65, 0.25), 1.0, 0.2)
	scr_m.emission_enabled = true; scr_m.emission = Color(0.15, 0.7, 0.25); scr_m.emission_energy_multiplier = 1.2
	scr.material_override = scr_m
	root.add_child(scr)

	var wire_r := MeshInstance3D.new()
	var wrm := CylinderMesh.new()
	wrm.top_radius = 0.01; wrm.bottom_radius = 0.01; wrm.height = 0.20
	wire_r.mesh = wrm; wire_r.rotation_degrees = Vector3(0, 0, 90); wire_r.position = Vector3(0.08, 0.065, 0.04)
	wire_r.material_override = make_mat(Color(0.85, 0.15, 0.15))
	root.add_child(wire_r)

	bomb_led_mesh = MeshInstance3D.new()
	var lm := SphereMesh.new()
	lm.radius = 0.025; lm.height = 0.05
	bomb_led_mesh.mesh = lm; bomb_led_mesh.position = Vector3(0.11, 0.075, -0.06)
	var lmat := make_mat(Color(1.0, 0.1, 0.1))
	lmat.emission_enabled = true; lmat.emission = Color(1.0, 0.1, 0.1); lmat.emission_energy_multiplier = 3.0
	bomb_led_mesh.material_override = lmat
	root.add_child(bomb_led_mesh)
	return root

func add_gun_part(parent: Node3D, sz: Vector3, pos: Vector3, col: Color, metal: float = 0.2, rot_deg: Vector3 = Vector3.ZERO) -> void:
	var mi := MeshInstance3D.new()
	var bm := BoxMesh.new()
	bm.size = sz
	mi.mesh = bm
	mi.position = pos
	mi.rotation_degrees = rot_deg
	mi.material_override = make_mat(col, 1.0, 0.55 if metal > 0.4 else 0.78, metal)
	parent.add_child(mi)

func add_gun_cyl(parent: Node3D, r: float, h: float, pos: Vector3, col: Color, metal: float = 0.6, rot_deg: Vector3 = Vector3(90, 0, 0), r_bot: float = -1.0) -> void:
	var mi := MeshInstance3D.new()
	var cm := CylinderMesh.new()
	cm.top_radius = r
	cm.bottom_radius = r if r_bot < 0.0 else r_bot
	cm.height = h
	mi.mesh = cm
	mi.position = pos
	mi.rotation_degrees = rot_deg
	mi.material_override = make_mat(col, 1.0, 0.45 if metal > 0.4 else 0.75, metal)
	parent.add_child(mi)

func add_hand_fingers(parent: Node3D, palm_pos: Vector3, is_right: bool, finger_col: Color, pose: String = "rifle") -> void:
	var side_s: float = -1.0 if is_right else 1.0
	for fi in 4:
		var z_off: float = -0.024 + float(fi) * 0.015
		var f_pos: Vector3 = palm_pos + Vector3(side_s * 0.026, 0.012, z_off)
		var f_rot := Vector3(0, 0, 75 if is_right else -75)
		var f_len: float = 0.036
		if is_right and (pose == "rifle" or pose == "pistol") and fi == 0:
			# Index finger extended forward onto trigger
			f_pos = palm_pos + Vector3(side_s * 0.022, 0.014, -0.036)
			f_rot = Vector3(65, side_s * 14, 0)
			f_len = 0.042
		elif pose == "karambit" or pose == "talon":
			if fi == 3:
				# Ring-hooked pinky/index in reverse grip
				f_pos = palm_pos + Vector3(side_s * 0.018, 0.018, 0.034)
				f_rot = Vector3(-35, 0, 82 if is_right else -82)
			else:
				f_pos = palm_pos + Vector3(side_s * 0.024, 0.008, z_off)
				f_rot = Vector3(14, 0, 88 if is_right else -88)
		elif pose == "butterfly":
			f_pos = palm_pos + Vector3(-0.005, 0.012 - float(fi) * 0.002, z_off)
			f_rot = Vector3(4, 0, 92 if is_right else -92)
			f_len = 0.030
		elif pose == "pistol" and not is_right:
			# Support hand fingers cupping tightly around right hand on pistol grip
			f_pos = palm_pos + Vector3(0.016, 0.016, z_off + 0.004)
			f_rot = Vector3(16, 24, -84)
		var f_piv := Node3D.new()
		f_piv.name = ("R" if is_right else "L") + "Finger%d" % fi
		f_piv.position = f_pos
		f_piv.rotation_degrees = f_rot
		parent.add_child(f_piv)
		add_gun_cyl(f_piv, 0.0065, f_len, Vector3.ZERO, finger_col, 0.05, Vector3.ZERO)
		if pose == "butterfly":
			add_gun_cyl(f_piv, 0.0060, 0.020, Vector3(-0.009, -0.012, 0.0), finger_col.darkened(0.08), 0.05, Vector3(0, 0, -68 if is_right else 68))
	# Thumb
	var th_pos: Vector3 = palm_pos + Vector3(side_s * 0.016, 0.026, -0.026)
	var th_rot := Vector3(52, side_s * 28, 0)
	if pose == "karambit" or pose == "talon":
		th_pos = palm_pos + Vector3(side_s * 0.018, 0.022, -0.014)
		th_rot = Vector3(28, side_s * 38, 0)
	elif pose == "butterfly":
		th_pos = palm_pos + Vector3(-0.012, 0.022, -0.016)
		th_rot = Vector3(34, -22, -40)
	elif pose == "skeleton":
		th_pos = palm_pos + Vector3(side_s * 0.012, 0.028, -0.010)
		th_rot = Vector3(38, side_s * 18, 0)
	var th_piv := Node3D.new()
	th_piv.name = ("R" if is_right else "L") + "Thumb"
	th_piv.position = th_pos
	th_piv.rotation_degrees = th_rot
	parent.add_child(th_piv)
	add_gun_cyl(th_piv, 0.0075, 0.034, Vector3.ZERO, finger_col, 0.05, Vector3.ZERO)

func add_fps_arms(parent: Node3D, two_handed: bool, r_palm: Vector3, l_palm: Vector3, r_pose: String = "rifle", l_pose: String = "rifle", r_rot: Vector3 = Vector3.ZERO, l_rot: Vector3 = Vector3.ZERO) -> void:
	var sleeve_c := Color(0.42, 0.32, 0.22) if player_team == "T" else Color(0.16, 0.24, 0.34)
	var skin_c := Color(0.76, 0.60, 0.48)
	var glove_c := Color(0.15, 0.15, 0.17)
	var knuckle_c := Color(0.24, 0.24, 0.26)

	var arm_r := Node3D.new()
	arm_r.name = "ArmRight"
	arm_r.position = r_palm
	arm_r.rotation_degrees = r_rot
	arm_r.set_meta("rest_pos", r_palm)
	arm_r.set_meta("rest_rot", r_rot)
	parent.add_child(arm_r)
	# Palm side-wall + wrapped fingers so weapon/knife handles sit INSIDE the hand, never floating on top
	add_gun_part(arm_r, Vector3(0.030, 0.046, 0.074), Vector3(0.018, -0.004, 0.0), glove_c, 0.08)
	add_hand_fingers(arm_r, Vector3(0.0, -0.008, 0.0), true, knuckle_c, r_pose)
	add_gun_cyl(arm_r, 0.034, 0.065, Vector3(0.024, -0.026, 0.062), skin_c, 0.0, Vector3(68, -14, 0))
	add_gun_cyl(arm_r, 0.044, 0.44, Vector3(0.095, -0.115, 0.275), sleeve_c, 0.0, Vector3(68, -14, 0), 0.054)

	if two_handed:
		var arm_l := Node3D.new()
		arm_l.name = "ArmLeft"
		arm_l.position = l_palm
		arm_l.rotation_degrees = l_rot
		arm_l.set_meta("rest_pos", l_palm)
		arm_l.set_meta("rest_rot", l_rot)
		parent.add_child(arm_l)
		add_gun_part(arm_l, Vector3(0.034, 0.042, 0.076), Vector3(-0.016, -0.010, 0.0), glove_c, 0.08, Vector3(0, 14, 0))
		add_hand_fingers(arm_l, Vector3(0.0, -0.008, 0.0), false, knuckle_c, l_pose)
		add_gun_cyl(arm_l, 0.033, 0.065, Vector3(-0.032, -0.028, 0.055), skin_c, 0.0, Vector3(66, 30, 0))
		add_gun_cyl(arm_l, 0.043, 0.46, Vector3(-0.160, -0.132, 0.262), sleeve_c, 0.0, Vector3(66, 30, 0), 0.052)

func build_c4_hand_model() -> void:
	if gun_pivot == null:
		return
	for c in gun_pivot.get_children():
		c.queue_free()
	muzzle_flash_mesh = null
	add_fps_arms(gun_pivot, true, Vector3(0.05, -0.05, 0.01), Vector3(-0.08, -0.04, -0.08))
	var c4 := build_c4_model()
	c4.scale = Vector3(0.65, 0.65, 0.65)
	c4.position = Vector3(-0.02, -0.01, -0.13)
	c4.rotation_degrees = Vector3(38, 12, 0)
	gun_pivot.add_child(c4)

func build_weapon_model(wid: String) -> void:
	if gun_pivot == null:
		return
	for c in gun_pivot.get_children():
		c.queue_free()

	var skin_id: String = str(equipped_skins.get(wid, "default"))
	var sk: Dictionary = SKINS.get(skin_id, SKINS["default"])
	var main_c: Color = sk["main"]
	var acc_c: Color = sk["accent"]
	var met: float = float(sk["metal"])
	var dark := Color(0.12, 0.13, 0.16)
	var metal_c := Color(0.26, 0.28, 0.32)
	var grip_c := Color(0.15, 0.15, 0.17)

	var is_two_hand: bool = wid in ["ak47", "galil", "m4a1s", "famas", "aug", "awp", "ssg08", "nova", "sawedoff", "mag7", "xm1014", "mp9", "mac10", "glock", "usps", "p250", "deagle", "fiveseven", "tec9", "cz75", "dualies", "gren_he", "gren_flash", "gren_smoke", "gren_molly"]
	var r_palm := Vector3(0.0, -0.052, 0.072)
	var l_palm := Vector3(-0.012, -0.012, -0.20)
	var r_pose := "rifle"
	var l_pose := "rifle"
	var r_rot := Vector3.ZERO
	var l_rot := Vector3.ZERO

	if wid in ["glock", "usps", "p250", "deagle", "fiveseven", "tec9", "cz75", "dualies"]:
		r_palm = Vector3(0.004, -0.044, 0.040)
		l_palm = Vector3(-0.010, -0.052, 0.042)
		r_pose = "pistol"
		l_pose = "pistol"
		l_rot = Vector3(8, 28, -14)
	elif wid == "karambit":
		r_palm = Vector3(-0.014, 0.012, 0.018)
		r_pose = "karambit"
		r_rot = Vector3(18, -22, 34)
	elif wid == "talon":
		r_palm = Vector3(-0.020, 0.016, 0.022)
		r_pose = "talon"
		r_rot = Vector3(22, -28, 42)
	elif wid == "butterfly":
		r_palm = Vector3(0.0, 0.002, 0.030)
		r_pose = "butterfly"
		r_rot = Vector3(6, -8, 12)
	elif wid == "bayonet":
		r_palm = Vector3(0.010, -0.008, 0.036)
		r_pose = "m9"
		r_rot = Vector3(-8, 12, -12)
	elif wid == "skeleton":
		r_palm = Vector3(-0.006, 0.006, 0.028)
		r_pose = "skeleton"
		r_rot = Vector3(10, -14, 18)
	elif wid == "ursus":
		r_palm = Vector3(0.008, -0.004, 0.034)
		r_pose = "ursus"
		r_rot = Vector3(-4, 10, -16)
	elif wid == "knife":
		r_palm = Vector3(0.010, -0.008, 0.038)
		r_pose = "m9"
		r_rot = Vector3(-6, 10, -10)
	elif wid.begins_with("gren_"):
		r_palm = Vector3(0.012, -0.006, 0.020)
		l_palm = Vector3(-0.065, -0.028, -0.055)
		r_pose = "m9"
		l_pose = "pistol"
		l_rot = Vector3(18, 28, -16)
	elif wid in ["awp", "ssg08"]:
		l_palm = Vector3(-0.014, -0.016, -0.17)
	elif wid in ["aug", "famas"]:
		l_palm = Vector3(-0.012, -0.024, -0.14)
	elif wid in ["nova", "sawedoff", "mag7", "xm1014"]:
		l_palm = Vector3(-0.012, -0.018, -0.20)
	elif wid in ["mp9", "mac10"]:
		l_palm = Vector3(-0.010, -0.032, -0.11)

	add_fps_arms(gun_pivot, is_two_hand, r_palm, l_palm, r_pose, l_pose, r_rot, l_rot)

	if wid == "ak47":
		var wood_c: Color = acc_c if skin_id != "default" else Color(0.50, 0.28, 0.12)
		add_gun_part(gun_pivot, Vector3(0.044, 0.078, 0.19), Vector3(0, -0.015, 0.18), wood_c, met, Vector3(5, 0, 0)) # Stock
		add_gun_part(gun_pivot, Vector3(0.048, 0.082, 0.015), Vector3(0, -0.022, 0.275), dark, 0.5) # Buttpad
		add_gun_part(gun_pivot, Vector3(0.054, 0.064, 0.26), Vector3(0, 0.0, 0.0), main_c, met) # Receiver
		add_gun_cyl(gun_pivot, 0.024, 0.22, Vector3(0, 0.036, 0.0), main_c.darkened(0.1), met) # Dust cover
		var bh := Node3D.new(); bh.name = "BoltHandle"; bh.position = Vector3(0.024, 0.018, -0.02); gun_pivot.add_child(bh)
		add_gun_part(bh, Vector3(0.010, 0.016, 0.065), Vector3(0.004, 0.0, 0.0), Color(0.62, 0.64, 0.68), 0.88) # Bolt carrier
		add_gun_part(bh, Vector3(0.020, 0.010, 0.014), Vector3(0.016, 0.002, -0.022), metal_c, 0.85) # Charging handle
		add_gun_part(gun_pivot, Vector3(0.022, 0.014, 0.026), Vector3(0, 0.058, -0.10), dark, 0.6) # Rear tangent sight
		add_gun_part(gun_pivot, Vector3(0.038, 0.075, 0.046), Vector3(0, -0.055, 0.075), wood_c, 0.2, Vector3(-16, 0, 0)) # Grip
		add_gun_cyl(gun_pivot, 0.024, 0.18, Vector3(0, 0.0, -0.21), wood_c, met) # Handguard
		add_gun_cyl(gun_pivot, 0.012, 0.16, Vector3(0, 0.030, -0.21), metal_c, 0.72) # Gas tube
		add_gun_cyl(gun_pivot, 0.011, 0.30, Vector3(0, 0.012, -0.39), metal_c, 0.78) # Barrel
		add_gun_part(gun_pivot, Vector3(0.014, 0.034, 0.022), Vector3(0, 0.032, -0.45), metal_c, 0.75) # Front sight post
		add_gun_part(gun_pivot, Vector3(0.020, 0.022, 0.032), Vector3(0, 0.012, -0.54), dark, 0.75, Vector3(-12, 0, 0)) # Slanted brake
		add_gun_part(gun_pivot, Vector3(0.034, 0.075, 0.052), Vector3(0, -0.06, -0.05), acc_c, met, Vector3(-8, 0, 0))
		add_gun_part(gun_pivot, Vector3(0.034, 0.075, 0.052), Vector3(0, -0.12, -0.07), acc_c, met, Vector3(-24, 0, 0))
	elif wid == "galil":
		var gal_c: Color = main_c if skin_id != "default" else Color(0.32, 0.35, 0.30)
		add_gun_part(gun_pivot, Vector3(0.026, 0.068, 0.19), Vector3(0, -0.01, 0.19), dark, 0.5)
		add_gun_part(gun_pivot, Vector3(0.054, 0.068, 0.27), Vector3(0, 0.0, 0.0), gal_c, met)
		add_gun_part(gun_pivot, Vector3(0.044, 0.026, 0.24), Vector3(0, 0.042, 0.0), dark, 0.45)
		var bh := Node3D.new(); bh.name = "BoltHandle"; bh.position = Vector3(0.026, 0.022, -0.01); gun_pivot.add_child(bh)
		add_gun_part(bh, Vector3(0.016, 0.014, 0.042), Vector3(0.008, 0.006, 0.0), metal_c, 0.85, Vector3(0, 0, 25)) # Upturned Galil bolt
		add_gun_part(gun_pivot, Vector3(0.024, 0.016, 0.020), Vector3(0, 0.062, 0.06), dark, 0.6) # Rear sight
		add_gun_part(gun_pivot, Vector3(0.014, 0.026, 0.016), Vector3(0, 0.032, -0.44), dark, 0.7) # Front sight
		add_gun_part(gun_pivot, Vector3(0.038, 0.078, 0.046), Vector3(0, -0.055, 0.075), grip_c, 0.2, Vector3(-16, 0, 0))
		add_gun_part(gun_pivot, Vector3(0.050, 0.056, 0.19), Vector3(0, -0.004, -0.22), acc_c, met)
		add_gun_cyl(gun_pivot, 0.012, 0.30, Vector3(0, 0.014, -0.39), metal_c, 0.78)
		add_gun_part(gun_pivot, Vector3(0.024, 0.024, 0.045), Vector3(0, 0.014, -0.54), dark, 0.7)
		add_gun_part(gun_pivot, Vector3(0.034, 0.135, 0.052), Vector3(0, -0.088, -0.05), acc_c, met, Vector3(-14, 0, 0))
	elif wid == "m4a1s":
		add_gun_part(gun_pivot, Vector3(0.044, 0.080, 0.18), Vector3(0, -0.01, 0.19), main_c, met) # Telescopic stock
		add_gun_cyl(gun_pivot, 0.024, 0.26, Vector3(0, 0.014, -0.01), main_c, met) # Receiver + handguard
		add_gun_part(gun_pivot, Vector3(0.038, 0.018, 0.24), Vector3(0, 0.046, -0.01), dark, 0.50) # Top Picatinny rail
		add_gun_part(gun_pivot, Vector3(0.028, 0.024, 0.042), Vector3(0, 0.066, 0.03), dark, 0.60) # Rear iron sight
		add_gun_part(gun_pivot, Vector3(0.016, 0.034, 0.024), Vector3(0, 0.042, -0.17), dark, 0.65) # A-frame front sight
		var bh := Node3D.new(); bh.name = "BoltHandle"; bh.position = Vector3(0.0, 0.032, 0.10); gun_pivot.add_child(bh)
		add_gun_part(bh, Vector3(0.034, 0.012, 0.022), Vector3(0, 0.0, 0.0), metal_c, 0.85) # T-charging handle
		add_gun_part(gun_pivot, Vector3(0.038, 0.076, 0.046), Vector3(0, -0.055, 0.075), grip_c, 0.2, Vector3(-16, 0, 0))
		add_gun_cyl(gun_pivot, 0.020, 0.30, Vector3(0, 0.014, -0.34), acc_c, 0.72) # Silencer
		add_gun_part(gun_pivot, Vector3(0.036, 0.13, 0.050), Vector3(0, -0.082, -0.03), acc_c, met, Vector3(-6, 0, 0))
	elif wid == "famas":
		add_gun_part(gun_pivot, Vector3(0.052, 0.086, 0.34), Vector3(0, -0.004, 0.06), main_c, met) # Bullpup body
		add_gun_part(gun_pivot, Vector3(0.032, 0.028, 0.24), Vector3(0, 0.062, -0.02), dark, 0.50) # Carry handle
		add_gun_part(gun_pivot, Vector3(0.024, 0.024, 0.020), Vector3(0, 0.042, 0.08), dark, 0.5) # Rear post
		add_gun_part(gun_pivot, Vector3(0.024, 0.024, 0.020), Vector3(0, 0.042, -0.12), dark, 0.5) # Front post
		var bh := Node3D.new(); bh.name = "BoltHandle"; bh.position = Vector3(0.0, 0.044, -0.02); gun_pivot.add_child(bh)
		add_gun_part(bh, Vector3(0.018, 0.014, 0.036), Vector3(0, 0, 0), metal_c, 0.85) # FAMAS charging handle
		add_gun_part(gun_pivot, Vector3(0.036, 0.076, 0.046), Vector3(0, -0.055, 0.055), grip_c, 0.2, Vector3(-16, 0, 0))
		add_gun_cyl(gun_pivot, 0.012, 0.24, Vector3(0, 0.014, -0.24), metal_c, 0.78)
		add_gun_part(gun_pivot, Vector3(0.036, 0.12, 0.050), Vector3(0, -0.078, 0.16), acc_c, met, Vector3(-4, 0, 0)) # Rear mag
	elif wid == "aug":
		var aug_c: Color = main_c if skin_id != "default" else Color(0.24, 0.30, 0.20)
		add_gun_part(gun_pivot, Vector3(0.052, 0.084, 0.36), Vector3(0, -0.004, 0.05), aug_c, met) # Bullpup chassis
		# Integrated CS2 AUG Swarovski Optic Scope (functional zoom!)
		add_gun_part(gun_pivot, Vector3(0.026, 0.024, 0.12), Vector3(0, 0.050, -0.02), dark, 0.55)
		add_gun_cyl(gun_pivot, 0.021, 0.16, Vector3(0, 0.074, -0.02), dark, 0.65)
		add_gun_cyl(gun_pivot, 0.025, 0.028, Vector3(0, 0.074, -0.095), acc_c, 0.7)
		add_gun_cyl(gun_pivot, 0.023, 0.026, Vector3(0, 0.074, 0.055), acc_c, 0.7)
		var bh := Node3D.new(); bh.name = "BoltHandle"; bh.position = Vector3(-0.026, 0.022, -0.08); gun_pivot.add_child(bh)
		add_gun_part(bh, Vector3(0.022, 0.012, 0.026), Vector3(-0.008, 0, 0), metal_c, 0.85, Vector3(0, 0, -25))
		add_gun_part(gun_pivot, Vector3(0.036, 0.076, 0.046), Vector3(0, -0.055, 0.055), grip_c, 0.2, Vector3(-16, 0, 0))
		add_gun_cyl(gun_pivot, 0.018, 0.065, Vector3(0, -0.048, -0.13), grip_c, 0.25, Vector3(15, 0, 0)) # Foregrip
		add_gun_cyl(gun_pivot, 0.012, 0.26, Vector3(0, 0.014, -0.26), metal_c, 0.78)
		add_gun_part(gun_pivot, Vector3(0.036, 0.12, 0.050), Vector3(0, -0.078, 0.16), acc_c, met, Vector3(-4, 0, 0))
	elif wid == "awp":
		var body_c: Color = main_c if skin_id != "default" else Color(0.18, 0.35, 0.19)
		add_gun_part(gun_pivot, Vector3(0.056, 0.078, 0.52), Vector3(0, -0.01, 0.0), body_c, met)
		add_gun_part(gun_pivot, Vector3(0.048, 0.032, 0.15), Vector3(0, 0.034, 0.17), dark, 0.3)
		add_gun_part(gun_pivot, Vector3(0.038, 0.075, 0.048), Vector3(0, -0.055, 0.075), grip_c, 0.2, Vector3(-16, 0, 0))
		var bolt_n := Node3D.new(); bolt_n.name = "BoltHandle"; bolt_n.position = Vector3(0.026, 0.028, 0.02); gun_pivot.add_child(bolt_n)
		add_gun_cyl(bolt_n, 0.008, 0.045, Vector3(0.014, 0.0, 0.0), metal_c, 0.85, Vector3(0, 0, 90))
		add_gun_cyl(gun_pivot, 0.014, 0.50, Vector3(0, 0.018, -0.46), metal_c, 0.80)
		add_gun_part(gun_pivot, Vector3(0.034, 0.030, 0.056), Vector3(0, 0.018, -0.71), dark, 0.70)
		add_gun_cyl(gun_pivot, 0.024, 0.25, Vector3(0, 0.078, -0.04), acc_c, 0.55)
		add_gun_cyl(gun_pivot, 0.032, 0.050, Vector3(0, 0.078, -0.16), dark, 0.60)
		add_gun_cyl(gun_pivot, 0.029, 0.044, Vector3(0, 0.078, 0.08), dark, 0.60)
		add_gun_part(gun_pivot, Vector3(0.038, 0.088, 0.052), Vector3(0, -0.072, -0.04), dark, 0.4)
	elif wid == "ssg08":
		var ssg_c: Color = main_c if skin_id != "default" else Color(0.28, 0.32, 0.38)
		add_gun_part(gun_pivot, Vector3(0.040, 0.054, 0.32), Vector3(0, -0.004, -0.06), ssg_c, met)
		add_gun_part(gun_pivot, Vector3(0.036, 0.020, 0.16), Vector3(0, 0.020, 0.17), ssg_c, met)
		add_gun_part(gun_pivot, Vector3(0.034, 0.018, 0.15), Vector3(0, -0.026, 0.16), dark, 0.4, Vector3(10, 0, 0))
		add_gun_part(gun_pivot, Vector3(0.036, 0.068, 0.024), Vector3(0, -0.005, 0.245), dark, 0.3)
		add_gun_part(gun_pivot, Vector3(0.034, 0.072, 0.044), Vector3(0, -0.052, 0.070), grip_c, 0.2, Vector3(-18, 0, 0))
		var bolt_n := Node3D.new(); bolt_n.name = "BoltHandle"; bolt_n.position = Vector3(0.022, 0.024, 0.015); gun_pivot.add_child(bolt_n)
		add_gun_cyl(bolt_n, 0.0065, 0.038, Vector3(0.012, 0.0, 0.0), metal_c, 0.85, Vector3(0, 0, 90))
		add_gun_cyl(gun_pivot, 0.010, 0.40, Vector3(0, 0.016, -0.39), metal_c, 0.80)
		add_gun_cyl(gun_pivot, 0.012, 0.024, Vector3(0, 0.016, -0.59), dark, 0.70)
		add_gun_cyl(gun_pivot, 0.018, 0.18, Vector3(0, 0.060, -0.03), acc_c, 0.55)
		add_gun_cyl(gun_pivot, 0.024, 0.034, Vector3(0, 0.060, -0.11), dark, 0.60)
		add_gun_cyl(gun_pivot, 0.022, 0.030, Vector3(0, 0.060, 0.05), dark, 0.60)
	elif wid == "xm1014":
		add_gun_part(gun_pivot, Vector3(0.048, 0.076, 0.18), Vector3(0, -0.012, 0.18), dark, 0.35, Vector3(6, 0, 0))
		add_gun_part(gun_pivot, Vector3(0.056, 0.072, 0.26), Vector3(0, 0.0, -0.02), main_c, met)
		var bh := Node3D.new(); bh.name = "BoltHandle"; bh.position = Vector3(0.028, 0.012, -0.02); gun_pivot.add_child(bh)
		add_gun_part(bh, Vector3(0.012, 0.018, 0.052), Vector3(0.004, 0, 0), Color(0.68, 0.70, 0.74), 0.88) # Chrome bolt
		add_gun_part(gun_pivot, Vector3(0.024, 0.018, 0.024), Vector3(0, 0.044, 0.05), dark, 0.6) # Ghost ring sight
		add_gun_part(gun_pivot, Vector3(0.012, 0.018, 0.016), Vector3(0, 0.042, -0.48), Color(0.9, 0.2, 0.2), 0.3) # Red front bead
		add_gun_part(gun_pivot, Vector3(0.038, 0.075, 0.048), Vector3(0, -0.055, 0.075), grip_c, 0.2, Vector3(-16, 0, 0))
		var b_len: float = 0.24 if wid == "sawedoff" else (0.30 if wid == "mag7" else 0.40)
		add_gun_cyl(gun_pivot, 0.016, b_len, Vector3(0, 0.026, -0.15 - b_len * 0.45), metal_c, 0.75)
		add_gun_cyl(gun_pivot, 0.014, b_len * 0.88, Vector3(0, -0.006, -0.15 - b_len * 0.42), dark, 0.65)
		add_gun_cyl(gun_pivot, 0.024, 0.17, Vector3(0, -0.015, -0.22), acc_c, met)
		if wid == "mag7":
			add_gun_part(gun_pivot, Vector3(0.036, 0.11, 0.044), Vector3(0, -0.075, -0.04), dark, 0.45)
	elif wid == "mp9" or wid == "mac10":
		add_gun_part(gun_pivot, Vector3(0.052, 0.078, 0.24), Vector3(0, 0.0, 0.0), main_c, met)
		add_gun_part(gun_pivot, Vector3(0.036, 0.018, 0.16), Vector3(0, 0.046, -0.01), dark, 0.5)
		add_gun_part(gun_pivot, Vector3(0.020, 0.014, 0.016), Vector3(0, 0.058, 0.05), dark, 0.6) # Rear sight
		add_gun_part(gun_pivot, Vector3(0.012, 0.016, 0.014), Vector3(0, 0.058, -0.09), dark, 0.6) # Front sight
		var bh := Node3D.new(); bh.name = "BoltHandle"; bh.position = Vector3(-0.024, 0.026, -0.02); gun_pivot.add_child(bh)
		add_gun_part(bh, Vector3(0.018, 0.012, 0.024), Vector3(-0.008, 0, 0), metal_c, 0.85)
		add_gun_part(gun_pivot, Vector3(0.036, 0.075, 0.046), Vector3(0, -0.055, 0.065), grip_c, 0.2, Vector3(-14, 0, 0))
		add_gun_part(gun_pivot, Vector3(0.032, 0.145, 0.038), Vector3(0, -0.088, -0.02), acc_c, met)
		add_gun_cyl(gun_pivot, 0.014, 0.14, Vector3(0, 0.012, -0.18), metal_c, 0.70)
		add_gun_cyl(gun_pivot, 0.012, 0.06, Vector3(0, -0.055, -0.10), dark, 0.3, Vector3(0, 0, 0))
	elif wid == "deagle":
		var d_main: Color = main_c if skin_id != "default" else Color(0.76, 0.78, 0.82)
		var bh := Node3D.new(); bh.name = "BoltHandle"; bh.position = Vector3(0, 0, 0); gun_pivot.add_child(bh)
		add_gun_part(bh, Vector3(0.042, 0.044, 0.24), Vector3(0, 0.024, -0.06), d_main, 0.82)
		add_gun_part(bh, Vector3(0.028, 0.012, 0.22), Vector3(0, 0.048, -0.06), d_main.darkened(0.1), 0.85)
		add_gun_part(bh, Vector3(0.012, 0.014, 0.016), Vector3(0, 0.054, -0.16), dark, 0.6)
		add_gun_part(bh, Vector3(0.026, 0.012, 0.014), Vector3(0, 0.054, 0.04), dark, 0.6)
		add_gun_part(gun_pivot, Vector3(0.036, 0.022, 0.21), Vector3(0, -0.008, -0.04), metal_c, 0.65)
		add_gun_part(gun_pivot, Vector3(0.014, 0.016, 0.018), Vector3(0, 0.025, 0.065), metal_c, 0.8, Vector3(-25, 0, 0))
		add_gun_part(gun_pivot, Vector3(0.036, 0.092, 0.054), Vector3(0, -0.050, 0.038), acc_c, 0.25, Vector3(-14, 0, 0))
	elif wid == "dualies":
		for side_x in [0.0, -0.24]:
			var d_node := Node3D.new(); d_node.position = Vector3(side_x, 0, 0); gun_pivot.add_child(d_node)
			var bh := Node3D.new(); bh.name = "BoltHandle" if side_x == 0.0 else "BoltHandleL"; d_node.add_child(bh)
			add_gun_part(bh, Vector3(0.036, 0.036, 0.21), Vector3(0, 0.024, -0.05), main_c, met)
			add_gun_part(d_node, Vector3(0.032, 0.018, 0.18), Vector3(0, -0.004, -0.035), dark, 0.4)
			add_gun_part(d_node, Vector3(0.032, 0.086, 0.048), Vector3(0, -0.044, 0.038), acc_c, 0.25, Vector3(-13, 0, 0))
	elif wid in ["glock", "usps", "p250", "fiveseven", "tec9", "cz75"]:
		var bh := Node3D.new(); bh.name = "BoltHandle"; bh.position = Vector3(0, 0, 0); gun_pivot.add_child(bh)
		add_gun_part(bh, Vector3(0.036, 0.038, 0.20), Vector3(0, 0.024, -0.045), main_c, met)
		add_gun_part(bh, Vector3(0.010, 0.010, 0.014), Vector3(0, 0.046, -0.13), Color(0.9, 0.9, 0.9), 0.3)
		add_gun_part(bh, Vector3(0.022, 0.010, 0.012), Vector3(0, 0.046, 0.04), dark, 0.5)
		add_gun_part(gun_pivot, Vector3(0.032, 0.018, 0.18), Vector3(0, -0.004, -0.035), dark, 0.3)
		add_gun_part(gun_pivot, Vector3(0.032, 0.086, 0.050), Vector3(0, -0.044, 0.038), acc_c, 0.25, Vector3(-13, 0, 0))
		if wid == "usps":
			add_gun_cyl(gun_pivot, 0.016, 0.16, Vector3(0, 0.020, -0.21), dark, 0.62)
		elif wid == "tec9":
			add_gun_cyl(gun_pivot, 0.014, 0.12, Vector3(0, 0.022, -0.18), metal_c, 0.72)
			add_gun_part(gun_pivot, Vector3(0.028, 0.11, 0.036), Vector3(0, -0.065, -0.08), dark, 0.45, Vector3(8, 0, 0))
		elif wid == "cz75":
			add_gun_part(gun_pivot, Vector3(0.028, 0.075, 0.034), Vector3(0, -0.048, -0.095), acc_c, 0.4)
	elif wid == "butterfly":
		# Handle gripped firmly INSIDE closed palm & wrapped fingers (centered at r_palm)
		var b_root := Node3D.new(); b_root.name = "ButterflyRoot"; b_root.position = r_palm + Vector3(-0.002, -0.005, -0.032); b_root.rotation_degrees = r_rot; gun_pivot.add_child(b_root)
		var bh1 := Node3D.new(); bh1.name = "BHandle1"; bh1.position = Vector3(0, -0.006, 0.0); b_root.add_child(bh1)
		add_gun_part(bh1, Vector3(0.015, 0.019, 0.088), Vector3(0, 0.0, 0.034), dark, 0.55, Vector3(0, 0, 0))
		add_gun_cyl(bh1, 0.008, 0.022, Vector3(0, 0.002, 0.002), metal_c, 0.88, Vector3(0, 0, 90))
		var bh2 := Node3D.new(); bh2.name = "BHandle2"; bh2.position = Vector3(0, 0.008, 0.0); b_root.add_child(bh2)
		add_gun_part(bh2, Vector3(0.015, 0.019, 0.088), Vector3(0, 0.0, 0.034), acc_c, 0.55, Vector3(0, 0, 0))
		add_gun_cyl(bh2, 0.008, 0.022, Vector3(0, 0.0, 0.002), metal_c, 0.88, Vector3(0, 0, 90))
		add_gun_part(bh2, Vector3(0.016, 0.013, 0.018), Vector3(0, -0.010, 0.084), metal_c, 0.85, Vector3(-12, 0, 0))
		var bbl := Node3D.new(); bbl.name = "BBlade"; bbl.position = Vector3(0, 0.0, 0.0); b_root.add_child(bbl)
		add_gun_part(bbl, Vector3(0.008, 0.034, 0.085), Vector3(0, 0.004, -0.042), main_c, 0.90, Vector3(6, 0, 0))
		add_gun_part(bbl, Vector3(0.008, 0.032, 0.085), Vector3(0, 0.016, -0.118), main_c, 0.92, Vector3(14, 0, 0))
		add_gun_part(bbl, Vector3(0.006, 0.022, 0.068), Vector3(0, 0.032, -0.184), main_c.lightened(0.20), 0.95, Vector3(24, 0, 0))
		for hx in [-0.05, -0.09, -0.13]:
			add_gun_cyl(bbl, 0.0045, 0.011, Vector3(0, 0.012 + (-hx * 0.12), hx), dark, 0.4, Vector3(0, 0, 90))
	elif wid == "bayonet":
		# Ribbed handle passes directly through r_palm center!
		var m9_root := Node3D.new(); m9_root.name = "M9Root"; m9_root.position = r_palm + Vector3(-0.002, 0.0, -0.04); m9_root.rotation_degrees = Vector3(-6, 12, -12); gun_pivot.add_child(m9_root)
		add_gun_cyl(m9_root, 0.018, 0.13, Vector3(0, 0.0, 0.04), Color(0.22, 0.25, 0.20), 0.3)
		for rg in [0.005, 0.035, 0.065]:
			add_gun_cyl(m9_root, 0.021, 0.012, Vector3(0, 0.0, rg), dark, 0.4)
		add_gun_cyl(m9_root, 0.022, 0.018, Vector3(0, 0.0, 0.108), metal_c, 0.8)
		add_gun_part(m9_root, Vector3(0.024, 0.086, 0.018), Vector3(0, 0.014, -0.025), acc_c, 0.78)
		add_gun_cyl(m9_root, 0.016, 0.018, Vector3(0, 0.052, -0.025), metal_c, 0.85)
		add_gun_part(m9_root, Vector3(0.011, 0.044, 0.24), Vector3(0, 0.020, -0.145), main_c, 0.88)
		add_gun_part(m9_root, Vector3(0.014, 0.012, 0.18), Vector3(0, 0.024, -0.14), main_c.darkened(0.28), 0.85)
		add_gun_part(m9_root, Vector3(0.007, 0.024, 0.075), Vector3(0, 0.026, -0.275), main_c.lightened(0.18), 0.92, Vector3(-18, 0, 0))
	elif wid == "karambit":
		# Reverse grip: handle inside r_palm, index finger through ring!
		var k_root := Node3D.new(); k_root.name = "KarambitRoot"; k_root.position = r_palm + Vector3(-0.004, 0.0, -0.015); k_root.rotation_degrees = Vector3(20, 28, -38); gun_pivot.add_child(k_root)
		add_gun_cyl(k_root, 0.021, 0.016, Vector3(0, 0.0, 0.055), dark, 0.4, Vector3(0, 0, 90))
		add_gun_cyl(k_root, 0.012, 0.018, Vector3(0, 0.0, 0.055), Color(0.05, 0.05, 0.06), 0.1, Vector3(0, 0, 90))
		add_gun_part(k_root, Vector3(0.016, 0.028, 0.095), Vector3(0, 0.002, 0.0), dark, 0.35, Vector3(-10, 0, 0))
		add_gun_part(k_root, Vector3(0.008, 0.034, 0.070), Vector3(0, 0.012, -0.065), main_c, 0.90, Vector3(16, 0, 0))
		add_gun_part(k_root, Vector3(0.007, 0.028, 0.065), Vector3(0, 0.036, -0.120), main_c, 0.92, Vector3(36, 0, 0))
		add_gun_part(k_root, Vector3(0.005, 0.016, 0.050), Vector3(0, 0.066, -0.160), main_c.lightened(0.2), 0.95, Vector3(56, 0, 0))
	elif wid == "talon":
		var t_root := Node3D.new(); t_root.name = "TalonRoot"; t_root.position = r_palm + Vector3(-0.005, 0.0, -0.015); t_root.rotation_degrees = Vector3(24, 36, -46); gun_pivot.add_child(t_root)
		var ivory := Color(0.86, 0.83, 0.74)
		add_gun_cyl(t_root, 0.021, 0.016, Vector3(0, 0.0, 0.058), ivory, 0.35, Vector3(0, 0, 90))
		add_gun_cyl(t_root, 0.012, 0.018, Vector3(0, 0.0, 0.058), Color(0.05, 0.05, 0.06), 0.1, Vector3(0, 0, 90))
		add_gun_part(t_root, Vector3(0.017, 0.028, 0.095), Vector3(0, 0.002, 0.0), ivory, 0.30, Vector3(-10, 0, 0))
		add_gun_part(t_root, Vector3(0.008, 0.036, 0.075), Vector3(0, 0.012, -0.065), main_c, 0.90, Vector3(16, 0, 0))
		add_gun_part(t_root, Vector3(0.007, 0.030, 0.068), Vector3(0, 0.038, -0.122), main_c, 0.92, Vector3(36, 0, 0))
		add_gun_part(t_root, Vector3(0.005, 0.016, 0.054), Vector3(0, 0.070, -0.164), main_c.lightened(0.22), 0.95, Vector3(58, 0, 0))
		for n_i in 3:
			add_gun_part(t_root, Vector3(0.009, 0.008, 0.010), Vector3(0, 0.0 + float(n_i) * 0.015, -0.068 - float(n_i) * 0.032), dark, 0.5)
	elif wid == "ursus":
		var u_root := Node3D.new(); u_root.name = "UrsusRoot"; u_root.position = r_palm + Vector3(-0.002, 0.0, -0.03); u_root.rotation_degrees = Vector3(2, 12, -16); gun_pivot.add_child(u_root)
		add_gun_part(u_root, Vector3(0.022, 0.034, 0.125), Vector3(0, 0.0, 0.03), dark, 0.3)
		add_gun_part(u_root, Vector3(0.024, 0.042, 0.016), Vector3(0, 0.006, -0.033), acc_c, 0.7)
		add_gun_part(u_root, Vector3(0.009, 0.038, 0.195), Vector3(0, 0.012, -0.130), main_c, 0.88)
		add_gun_part(u_root, Vector3(0.007, 0.024, 0.065), Vector3(0, 0.018, -0.235), main_c.lightened(0.18), 0.92, Vector3(-22, 0, 0))
	elif wid == "skeleton":
		var s_root := Node3D.new(); s_root.name = "SkeletonRoot"; s_root.position = r_palm + Vector3(-0.003, 0.0, -0.025); s_root.rotation_degrees = Vector3(8, 20, -24); gun_pivot.add_child(s_root)
		add_gun_part(s_root, Vector3(0.010, 0.030, 0.110), Vector3(0, 0.0, 0.025), acc_c, 0.7)
		add_gun_cyl(s_root, 0.014, 0.012, Vector3(0, 0.0, 0.035), Color(0.05, 0.05, 0.06), 0.1, Vector3(0, 0, 90))
		add_gun_part(s_root, Vector3(0.008, 0.036, 0.175), Vector3(0, 0.008, -0.115), main_c, 0.90)
		add_gun_part(s_root, Vector3(0.006, 0.020, 0.060), Vector3(0, 0.012, -0.210), main_c.lightened(0.2), 0.94, Vector3(-18, 0, 0))
	elif wid == "gren_he":
		var gr := Node3D.new(); gr.name = "GrenadeRoot"; gr.position = r_palm + Vector3(-0.004, 0.012, -0.01); gun_pivot.add_child(gr)
		add_gun_cyl(gr, 0.030, 0.072, Vector3.ZERO, Color(0.22, 0.36, 0.18), 0.35, Vector3.ZERO)
		add_gun_cyl(gr, 0.014, 0.022, Vector3(0, 0.042, 0), metal_c, 0.8, Vector3.ZERO)
		add_gun_part(gr, Vector3(0.012, 0.048, 0.018), Vector3(0.024, 0.024, 0), dark, 0.7, Vector3(0, 0, -18)) # Spoon
		add_gun_cyl(gr, 0.012, 0.004, Vector3(-0.016, 0.045, 0), Color(0.85, 0.85, 0.88), 0.9, Vector3(90, 0, 0)) # Pin ring
	elif wid == "gren_flash":
		var gr := Node3D.new(); gr.name = "GrenadeRoot"; gr.position = r_palm + Vector3(-0.004, 0.012, -0.01); gun_pivot.add_child(gr)
		add_gun_cyl(gr, 0.024, 0.088, Vector3.ZERO, Color(0.58, 0.62, 0.66), 0.72, Vector3.ZERO)
		add_gun_cyl(gr, 0.025, 0.018, Vector3(0, 0.015, 0), Color(0.18, 0.45, 0.85), 0.4, Vector3.ZERO) # Blue band
		add_gun_part(gr, Vector3(0.010, 0.052, 0.016), Vector3(0.020, 0.028, 0), dark, 0.7, Vector3(0, 0, -14))
		add_gun_cyl(gr, 0.012, 0.004, Vector3(-0.014, 0.050, 0), Color(0.85, 0.85, 0.88), 0.9, Vector3(90, 0, 0))
	elif wid == "gren_smoke":
		var gr := Node3D.new(); gr.name = "GrenadeRoot"; gr.position = r_palm + Vector3(-0.004, 0.012, -0.01); gun_pivot.add_child(gr)
		add_gun_cyl(gr, 0.026, 0.095, Vector3.ZERO, Color(0.32, 0.38, 0.30), 0.4, Vector3.ZERO)
		add_gun_cyl(gr, 0.027, 0.016, Vector3(0, 0.022, 0), Color(0.85, 0.78, 0.20), 0.3, Vector3.ZERO)
		add_gun_part(gr, Vector3(0.010, 0.054, 0.016), Vector3(0.022, 0.030, 0), dark, 0.7, Vector3(0, 0, -14))
		add_gun_cyl(gr, 0.012, 0.004, Vector3(-0.014, 0.054, 0), Color(0.85, 0.85, 0.88), 0.9, Vector3(90, 0, 0))
	elif wid == "gren_molly":
		var gr := Node3D.new(); gr.name = "GrenadeRoot"; gr.position = r_palm + Vector3(-0.004, 0.014, -0.01); gun_pivot.add_child(gr)
		add_gun_cyl(gr, 0.026, 0.085, Vector3(0, -0.008, 0), Color(0.65, 0.36, 0.10), 0.2, Vector3.ZERO) # Bottle
		add_gun_cyl(gr, 0.012, 0.042, Vector3(0, 0.048, 0), Color(0.45, 0.62, 0.42), 0.15, Vector3.ZERO) # Neck
		add_gun_part(gr, Vector3(0.014, 0.038, 0.014), Vector3(0, 0.075, -0.006), Color(0.85, 0.80, 0.70), 0.0, Vector3(22, 0, 0)) # Wick
	else:
		# Standard knife inside r_palm
		var k_std := Node3D.new(); k_std.name = "StdKnifeRoot"; k_std.position = r_palm + Vector3(-0.002, 0.0, -0.03); k_std.rotation_degrees = Vector3(-4, 10, -10); gun_pivot.add_child(k_std)
		add_gun_cyl(k_std, 0.015, 0.12, Vector3(0, 0.0, 0.03), dark, 0.35)
		add_gun_part(k_std, Vector3(0.009, 0.036, 0.18), Vector3(0, 0.010, -0.10), main_c, 0.85)

	if not (wid in ["knife", "butterfly", "bayonet", "karambit", "talon", "ursus", "skeleton", "gren_he", "gren_flash", "gren_smoke", "gren_molly"]):
		# Trigger guard + visible curved trigger
		add_gun_part(gun_pivot, Vector3(0.014, 0.006, 0.052), Vector3(0, -0.050, 0.042), dark, 0.5)
		add_gun_part(gun_pivot, Vector3(0.014, 0.026, 0.007), Vector3(0, -0.036, 0.016), dark, 0.5)
		add_gun_part(gun_pivot, Vector3(0.007, 0.020, 0.008), Vector3(0, -0.034, 0.040), Color(0.68, 0.70, 0.75), 0.85, Vector3(22, 0, 0))

	muzzle_flash_mesh = MeshInstance3D.new()
	var msm := SphereMesh.new()
	msm.radius = 0.075
	msm.height = 0.15
	muzzle_flash_mesh.mesh = msm
	muzzle_flash_mesh.position = Vector3(0, 0.02, -0.54)
	var fm := StandardMaterial3D.new()
	fm.albedo_color = Color(1.0, 0.85, 0.2)
	fm.emission_enabled = true
	fm.emission = Color(1.0, 0.75, 0.15)
	fm.emission_energy_multiplier = 3.0
	muzzle_flash_mesh.material_override = fm
	muzzle_flash_mesh.visible = false
	gun_pivot.add_child(muzzle_flash_mesh)

func make_panel_style() -> StyleBoxFlat:
	var sb := StyleBoxFlat.new()
	sb.bg_color = Color(0.07, 0.09, 0.13, 0.94)
	sb.border_color = Color(0.95, 0.55, 0.15, 0.88)
	sb.set_border_width_all(2)
	sb.set_corner_radius_all(12)
	sb.set_content_margin_all(18)
	return sb

func style_hud_btn(btn: Button, bg: Color, border: Color, font_sz: int = 16) -> void:
	var normal := StyleBoxFlat.new()
	normal.bg_color = bg
	normal.border_color = border
	normal.set_border_width_all(2)
	normal.set_corner_radius_all(10)
	var pressed := StyleBoxFlat.new()
	pressed.bg_color = bg.lightened(0.22)
	pressed.border_color = Color(1, 1, 1, 0.95)
	pressed.set_border_width_all(2)
	pressed.set_corner_radius_all(10)
	btn.add_theme_stylebox_override("normal", normal)
	btn.add_theme_stylebox_override("hover", normal)
	btn.add_theme_stylebox_override("pressed", pressed)
	btn.add_theme_font_size_override("font_size", font_sz)

func register_movable(key: String, ctrl: Control) -> void:
	movable_hud[key] = ctrl
	hud_scales[key] = 1.0
	hud_alphas[key] = 1.0
	ctrl.gui_input.connect(func(ev: InputEvent):
		if not edit_hud_mode:
			return
		if ev is InputEventScreenTouch and ev.pressed:
			select_hud_edit_key(key)
		elif (not OS.has_feature("mobile")) and ev is InputEventMouseButton and ev.pressed:
			select_hud_edit_key(key)
		elif ev is InputEventScreenDrag:
			select_hud_edit_key(key)
			ctrl.position += ev.relative
		elif (not OS.has_feature("mobile")) and ev is InputEventMouseMotion and Input.is_mouse_button_pressed(MOUSE_BUTTON_LEFT):
			select_hud_edit_key(key)
			ctrl.position += ev.relative
	)

func select_hud_edit_key(key: String) -> void:
	selected_hud_key = key
	if lbl_hud_sel != null:
		var sc: float = float(hud_scales.get(key, 1.0))
		var al: float = float(hud_alphas.get(key, 1.0))
		lbl_hud_sel.text = "Кнопка: %s | Размер: %d%% | Прозрачность: %d%%" % [key.to_upper(), int(sc * 100), int(al * 100)]

func adjust_hud_scale(delta_s: float) -> void:
	if not movable_hud.has(selected_hud_key):
		return
	var ctrl: Control = movable_hud[selected_hud_key]
	var sc: float = clampf(float(hud_scales.get(selected_hud_key, 1.0)) + delta_s, 0.55, 1.85)
	hud_scales[selected_hud_key] = sc
	ctrl.pivot_offset = ctrl.size * 0.5
	ctrl.scale = Vector2(sc, sc)
	select_hud_edit_key(selected_hud_key)

func adjust_hud_alpha(delta_a: float) -> void:
	if not movable_hud.has(selected_hud_key):
		return
	var ctrl: Control = movable_hud[selected_hud_key]
	var al: float = clampf(float(hud_alphas.get(selected_hud_key, 1.0)) + delta_a, 0.2, 1.0)
	hud_alphas[selected_hud_key] = al
	ctrl.modulate.a = al
	select_hud_edit_key(selected_hud_key)

func save_hud_layout() -> void:
	var cfg := ConfigFile.new()
	for k in movable_hud.keys():
		var c: Control = movable_hud[k]
		cfg.set_value("pos", str(k), c.position)
		cfg.set_value("scale", str(k), float(hud_scales.get(k, 1.0)))
		cfg.set_value("alpha", str(k), float(hud_alphas.get(k, 1.0)))
	cfg.save(HUD_CFG_PATH)

func load_hud_layout() -> void:
	var cfg := ConfigFile.new()
	if cfg.load(HUD_CFG_PATH) != OK:
		return
	for k in movable_hud.keys():
		var c: Control = movable_hud[k]
		if cfg.has_section_key("pos", str(k)):
			var pos = cfg.get_value("pos", str(k))
			if pos is Vector2:
				c.position = pos
		if cfg.has_section_key("scale", str(k)):
			var sc: float = float(cfg.get_value("scale", str(k)))
			hud_scales[k] = sc
			c.pivot_offset = c.size * 0.5
			c.scale = Vector2(sc, sc)
		if cfg.has_section_key("alpha", str(k)):
			var al: float = float(cfg.get_value("alpha", str(k)))
			hud_alphas[k] = al
			c.modulate.a = al

func reset_hud_layout() -> void:
	var cfg := ConfigFile.new()
	cfg.save(HUD_CFG_PATH)
	get_tree().reload_current_scene()

func save_settings() -> void:
	var cfg := ConfigFile.new()
	cfg.set_value("game", "sensitivity", look_sensitivity)
	cfg.set_value("game", "sfx_vol", sfx_vol)
	cfg.set_value("game", "music_vol", menu_music_vol)
	cfg.set_value("game", "fov", fov_val)
	cfg.set_value("game", "invert_y", invert_y)
	cfg.set_value("game", "show_fps", show_fps)
	cfg.set_value("game", "ch_color", crosshair_color_idx)
	cfg.set_value("game", "ch_size", crosshair_size)
	cfg.set_value("game", "ch_gap", crosshair_gap)
	cfg.set_value("game", "ch_dot", crosshair_dot)
	cfg.set_value("inv", "knife", equipped_knife)
	cfg.set_value("inv", "skins", equipped_skins)
	cfg.save(SETTINGS_CFG_PATH)

func load_settings() -> void:
	var cfg := ConfigFile.new()
	if cfg.load(SETTINGS_CFG_PATH) != OK:
		return
	look_sensitivity = clampf(float(cfg.get_value("game", "sensitivity", 1.0)), 0.2, 3.0)
	sfx_vol = clampf(float(cfg.get_value("game", "sfx_vol", 0.85)), 0.0, 1.0)
	menu_music_vol = clampf(float(cfg.get_value("game", "music_vol", 0.35)), 0.0, 1.0)
	fov_val = clampf(float(cfg.get_value("game", "fov", 75.0)), 65.0, 105.0)
	invert_y = bool(cfg.get_value("game", "invert_y", false))
	show_fps = bool(cfg.get_value("game", "show_fps", true))
	crosshair_color_idx = int(cfg.get_value("game", "ch_color", 0))
	crosshair_size = float(cfg.get_value("game", "ch_size", 9.0))
	crosshair_gap = float(cfg.get_value("game", "ch_gap", 4.0))
	crosshair_dot = bool(cfg.get_value("game", "ch_dot", true))
	equipped_knife = str(cfg.get_value("inv", "knife", "butterfly"))
	if not WEAPONS.has(equipped_knife):
		equipped_knife = "butterfly"
	var saved_skins = cfg.get_value("inv", "skins", {})
	if saved_skins is Dictionary:
		for k in saved_skins.keys():
			var sk_name := str(saved_skins[k])
			if SKINS.has(sk_name):
				equipped_skins[str(k)] = sk_name

func rebuild_crosshair() -> void:
	if crosshair_root == null:
		return
	for c in crosshair_root.get_children():
		c.queue_free()
	var col: Color = CROSSHAIR_COLORS[crosshair_color_idx % CROSSHAIR_COLORS.size()][1]
	var th: float = 2.0
	var sz: float = crosshair_size
	var gp: float = crosshair_gap

	var rects := [
		Rect2(-th * 0.5, -gp - sz, th, sz), # Top
		Rect2(-th * 0.5, gp, th, sz),       # Bottom
		Rect2(-gp - sz, -th * 0.5, sz, th), # Left
		Rect2(gp, -th * 0.5, sz, th)        # Right
	]
	for r in rects:
		var tick := ColorRect.new()
		tick.color = col
		tick.position = r.position
		tick.size = r.size
		tick.mouse_filter = Control.MOUSE_FILTER_IGNORE
		crosshair_root.add_child(tick)

	if crosshair_dot:
		var dot := ColorRect.new()
		dot.color = col
		dot.position = Vector2(-1.5, -1.5)
		dot.size = Vector2(3, 3)
		dot.mouse_filter = Control.MOUSE_FILTER_IGNORE
		crosshair_root.add_child(dot)

func build_ui() -> void:
	ui_layer = CanvasLayer.new()
	add_child(ui_layer)

	hud_root = Control.new()
	hud_root.set_anchors_preset(Control.PRESET_FULL_RECT)
	hud_root.mouse_filter = Control.MOUSE_FILTER_IGNORE
	hud_root.visible = false
	ui_layer.add_child(hud_root)

	lbl_fps = Label.new()
	lbl_fps.offset_left = 18; lbl_fps.offset_top = 14
	lbl_fps.add_theme_font_size_override("font_size", 14)
	lbl_fps.modulate = Color(0.55, 0.98, 0.55, 0.92)
	hud_root.add_child(lbl_fps)

	crosshair_root = Control.new()
	crosshair_root.set_anchors_preset(Control.PRESET_CENTER)
	crosshair_root.mouse_filter = Control.MOUSE_FILTER_IGNORE
	hud_root.add_child(crosshair_root)

	flash_rect = ColorRect.new()
	flash_rect.set_anchors_preset(Control.PRESET_FULL_RECT)
	flash_rect.color = Color(1, 1, 1, 0)
	flash_rect.mouse_filter = Control.MOUSE_FILTER_IGNORE
	hud_root.add_child(flash_rect)

	damage_rect = ColorRect.new()
	damage_rect.set_anchors_preset(Control.PRESET_FULL_RECT)
	damage_rect.color = Color(0.85, 0.08, 0.08, 0)
	damage_rect.mouse_filter = Control.MOUSE_FILTER_IGNORE
	hud_root.add_child(damage_rect)

	death_fade_rect = ColorRect.new()
	death_fade_rect.set_anchors_preset(Control.PRESET_FULL_RECT)
	death_fade_rect.color = Color(0.0, 0.0, 0.0, 0.0)
	death_fade_rect.mouse_filter = Control.MOUSE_FILTER_IGNORE
	hud_root.add_child(death_fade_rect)

	lbl_score = Label.new()
	lbl_score.set_anchors_preset(Control.PRESET_TOP_WIDE)
	lbl_score.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	lbl_score.offset_top = 18
	lbl_score.add_theme_font_size_override("font_size", 24)
	hud_root.add_child(lbl_score)

	lbl_timer = Label.new()
	lbl_timer.set_anchors_preset(Control.PRESET_TOP_WIDE)
	lbl_timer.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	lbl_timer.offset_top = 48
	lbl_timer.add_theme_font_size_override("font_size", 18)
	hud_root.add_child(lbl_timer)

	lbl_buy_timer = Label.new()
	lbl_buy_timer.set_anchors_preset(Control.PRESET_TOP_RIGHT)
	lbl_buy_timer.horizontal_alignment = HORIZONTAL_ALIGNMENT_RIGHT
	lbl_buy_timer.offset_left = -280; lbl_buy_timer.offset_top = 74; lbl_buy_timer.offset_right = -28
	lbl_buy_timer.add_theme_font_size_override("font_size", 15)
	lbl_buy_timer.modulate = Color(0.95, 0.85, 0.35)
	hud_root.add_child(lbl_buy_timer)

	lbl_banner = Label.new()
	lbl_banner.set_anchors_preset(Control.PRESET_TOP_WIDE)
	lbl_banner.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	lbl_banner.offset_top = 96
	lbl_banner.add_theme_font_size_override("font_size", 20)
	lbl_banner.modulate = Color(1, 0.85, 0.3)
	hud_root.add_child(lbl_banner)

	prog_bar = ProgressBar.new()
	prog_bar.set_anchors_preset(Control.PRESET_CENTER)
	prog_bar.offset_left = -100; prog_bar.offset_right = 100
	prog_bar.offset_top = 45; prog_bar.offset_bottom = 68
	prog_bar.max_value = 100
	prog_bar.visible = false
	hud_root.add_child(prog_bar)

	lbl_vitals = Label.new()
	lbl_vitals.set_anchors_preset(Control.PRESET_BOTTOM_WIDE)
	lbl_vitals.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	lbl_vitals.offset_top = -72
	lbl_vitals.offset_bottom = -36
	lbl_vitals.add_theme_font_size_override("font_size", 20)
	hud_root.add_child(lbl_vitals)

	var top_hbox := HBoxContainer.new()
	top_hbox.set_anchors_preset(Control.PRESET_TOP_RIGHT)
	top_hbox.offset_left = -255; top_hbox.offset_top = 20; top_hbox.offset_right = -28
	top_hbox.add_theme_constant_override("separation", 10)
	hud_root.add_child(top_hbox)

	btn_buy = Button.new()
	btn_buy.text = "Магазин"
	btn_buy.custom_minimum_size = Vector2(124, 48)
	style_hud_btn(btn_buy, Color(0.12, 0.16, 0.22, 0.88), Color(0.95, 0.75, 0.2, 0.8), 16)
	btn_buy.pressed.connect(open_buy_menu)
	top_hbox.add_child(btn_buy)

	var btn_menu := Button.new()
	btn_menu.text = "Меню"
	btn_menu.custom_minimum_size = Vector2(88, 48)
	style_hud_btn(btn_menu, Color(0.12, 0.16, 0.22, 0.88), Color(0.6, 0.65, 0.75, 0.7), 16)
	btn_menu.pressed.connect(show_menu)
	top_hbox.add_child(btn_menu)

	btn_fire = Button.new()
	btn_fire.text = "ОГОНЬ"
	btn_fire.set_anchors_preset(Control.PRESET_BOTTOM_RIGHT)
	btn_fire.offset_left = -144; btn_fire.offset_top = -168
	btn_fire.offset_right = -32; btn_fire.offset_bottom = -56
	style_hud_btn(btn_fire, Color(0.78, 0.18, 0.18, 0.74), Color(1.0, 0.38, 0.35, 0.92), 17)
	btn_fire.gui_input.connect(func(ev: InputEvent):
		if edit_hud_mode:
			return
		if ev is InputEventScreenTouch:
			fire_held = ev.pressed
		elif ev is InputEventScreenDrag and fire_held and player_body != null and player_head != null:
			var sens: float = 0.005 * look_sensitivity
			player_body.rotate_y(-ev.relative.x * sens)
			player_head.rotate_x(-ev.relative.y * sens)
			player_head.rotation.x = clampf(player_head.rotation.x, -1.35, 1.35)
	)
	btn_fire.button_down.connect(func():
		if not edit_hud_mode: fire_held = true
	)
	btn_fire.button_up.connect(func(): fire_held = false)
	hud_root.add_child(btn_fire)
	register_movable("fire", btn_fire)

	# Standoff 2 Left-Side Secondary Fire Button (above joystick)
	btn_fire_left = Button.new()
	btn_fire_left.text = "ОГОНЬ"
	btn_fire_left.set_anchors_preset(Control.PRESET_BOTTOM_LEFT)
	btn_fire_left.offset_left = 36; btn_fire_left.offset_top = -345
	btn_fire_left.offset_right = 124; btn_fire_left.offset_bottom = -257
	style_hud_btn(btn_fire_left, Color(0.75, 0.18, 0.18, 0.72), Color(1.0, 0.42, 0.35, 0.90), 15)
	btn_fire_left.button_down.connect(func():
		if not edit_hud_mode: fire_held = true
	)
	btn_fire_left.button_up.connect(func(): fire_held = false)
	hud_root.add_child(btn_fire_left)
	register_movable("fire_left", btn_fire_left)

	btn_jump = Button.new()
	btn_jump.text = "ПРЫЖОК"
	btn_jump.set_anchors_preset(Control.PRESET_BOTTOM_RIGHT)
	btn_jump.offset_left = -134; btn_jump.offset_top = -236
	btn_jump.offset_right = -42; btn_jump.offset_bottom = -182
	style_hud_btn(btn_jump, Color(0.16, 0.22, 0.3, 0.82), Color(0.75, 0.82, 0.9, 0.85), 14)
	btn_jump.pressed.connect(func():
		if not edit_hud_mode: jump_queued = true
	)
	hud_root.add_child(btn_jump)
	register_movable("jump", btn_jump)

	btn_crouch = Button.new()
	btn_crouch.text = "ПРИСЕД"
	btn_crouch.set_anchors_preset(Control.PRESET_BOTTOM_RIGHT)
	btn_crouch.offset_left = -226; btn_crouch.offset_top = -114
	btn_crouch.offset_right = -154; btn_crouch.offset_bottom = -58
	style_hud_btn(btn_crouch, Color(0.16, 0.22, 0.3, 0.82), Color(0.75, 0.82, 0.9, 0.85), 13)
	btn_crouch.pressed.connect(func():
		if edit_hud_mode: return
		is_crouching = not is_crouching
		btn_crouch.modulate = Color(1.0, 0.85, 0.3, float(hud_alphas.get("crouch", 1.0))) if is_crouching else Color(1, 1, 1, float(hud_alphas.get("crouch", 1.0)))
	)
	hud_root.add_child(btn_crouch)
	register_movable("crouch", btn_crouch)

	btn_reload = Button.new()
	btn_reload.text = "ПЕРЕЗАР."
	btn_reload.set_anchors_preset(Control.PRESET_BOTTOM_RIGHT)
	btn_reload.offset_left = -226; btn_reload.offset_top = -182
	btn_reload.offset_right = -154; btn_reload.offset_bottom = -126
	style_hud_btn(btn_reload, Color(0.16, 0.22, 0.3, 0.82), Color(0.75, 0.82, 0.9, 0.85), 13)
	btn_reload.pressed.connect(func():
		if edit_hud_mode: return
		var p: Dictionary = get_player()
		if not p.is_empty() and p["alive"]: start_reload(p)
	)
	hud_root.add_child(btn_reload)
	register_movable("reload", btn_reload)

	btn_scope = Button.new()
	btn_scope.text = "ПРИЦЕЛ"
	btn_scope.set_anchors_preset(Control.PRESET_BOTTOM_RIGHT)
	btn_scope.offset_left = -306; btn_scope.offset_top = -182
	btn_scope.offset_right = -234; btn_scope.offset_bottom = -126
	style_hud_btn(btn_scope, Color(0.14, 0.34, 0.48, 0.88), Color(0.4, 0.85, 1.0, 0.9), 13)
	btn_scope.visible = false
	btn_scope.pressed.connect(func():
		if not edit_hud_mode: toggle_scope()
	)
	hud_root.add_child(btn_scope)
	register_movable("scope", btn_scope)

	# Sniper Scope Overlay
	scope_overlay = Control.new()
	scope_overlay.set_anchors_preset(Control.PRESET_FULL_RECT)
	scope_overlay.mouse_filter = Control.MOUSE_FILTER_IGNORE
	scope_overlay.visible = false
	hud_root.add_child(scope_overlay)
	ui_layer.move_child(scope_overlay, 0)

	var sh_line := ColorRect.new()
	sh_line.color = Color(0, 0, 0, 0.92)
	sh_line.set_anchors_preset(Control.PRESET_HCENTER_WIDE)
	sh_line.offset_top = -1; sh_line.offset_bottom = 1
	sh_line.mouse_filter = Control.MOUSE_FILTER_IGNORE
	scope_overlay.add_child(sh_line)

	var sv_line := ColorRect.new()
	sv_line.color = Color(0, 0, 0, 0.92)
	sv_line.set_anchors_preset(Control.PRESET_VCENTER_WIDE)
	sv_line.offset_left = -1; sv_line.offset_right = 1
	sv_line.mouse_filter = Control.MOUSE_FILTER_IGNORE
	scope_overlay.add_child(sv_line)

	for side_cfg in [
		[Control.PRESET_LEFT_WIDE, 0, 320, 0, 0],
		[Control.PRESET_RIGHT_WIDE, -320, 0, 0, 0],
		[Control.PRESET_TOP_WIDE, 0, 0, 0, 95],
		[Control.PRESET_BOTTOM_WIDE, 0, 0, -95, 0]
	]:
		var bar := ColorRect.new()
		bar.color = Color(0.02, 0.02, 0.03, 0.96)
		bar.set_anchors_preset(side_cfg[0])
		bar.offset_left = side_cfg[1]; bar.offset_right = side_cfg[2]
		bar.offset_top = side_cfg[3]; bar.offset_bottom = side_cfg[4]
		bar.mouse_filter = Control.MOUSE_FILTER_IGNORE
		scope_overlay.add_child(bar)

	# Individual Movable Grenade Buttons (HE, FLASH, SMOKE, MOLLY)
	var g_idx: int = 0
	for gid in ["he", "flash", "smoke", "molly"]:
		var gb := Button.new()
		gb.text = str(GRENADES[gid]["short"])
		gb.set_anchors_preset(Control.PRESET_BOTTOM_RIGHT)
		var rx: float = -326.0 + float(g_idx) * 74.0
		gb.offset_left = rx; gb.offset_top = -302
		gb.offset_right = rx + 68.0; gb.offset_bottom = -252
		var gcol: Color = GRENADES[gid]["color"]
		style_hud_btn(gb, Color(0.12, 0.16, 0.22, 0.85), gcol, 12)
		var g_copy: String = gid
		gb.pressed.connect(func():
			if edit_hud_mode: return
			var p: Dictionary = get_player()
			if not p.is_empty() and p["alive"]:
				equip_grenade(p, g_copy)
		)
		hud_root.add_child(gb)
		nade_buttons[gid] = gb
		register_movable("gren_" + gid, gb)
		g_idx += 1

	btn_plant = Button.new()
	btn_plant.text = "PLANT C4"
	btn_plant.set_anchors_preset(Control.PRESET_BOTTOM_RIGHT)
	btn_plant.offset_left = -152; btn_plant.offset_top = -320
	btn_plant.offset_right = -38; btn_plant.offset_bottom = -264
	style_hud_btn(btn_plant, Color(0.75, 0.48, 0.08, 0.92), Color(1.0, 0.8, 0.2, 1.0), 16)
	btn_plant.visible = false
	btn_plant.button_down.connect(func():
		if not edit_hud_mode: plant_held = true
	)
	btn_plant.button_up.connect(func(): plant_held = false)
	hud_root.add_child(btn_plant)
	register_movable("plant", btn_plant)

	btn_defuse = Button.new()
	btn_defuse.text = "DEFUSE"
	btn_defuse.set_anchors_preset(Control.PRESET_BOTTOM_RIGHT)
	btn_defuse.offset_left = -152; btn_defuse.offset_top = -320
	btn_defuse.offset_right = -38; btn_defuse.offset_bottom = -264
	style_hud_btn(btn_defuse, Color(0.12, 0.5, 0.78, 0.92), Color(0.4, 0.85, 1.0, 1.0), 16)
	btn_defuse.visible = false
	btn_defuse.button_down.connect(func():
		if not edit_hud_mode: defuse_held = true
	)
	btn_defuse.button_up.connect(func(): defuse_held = false)
	hud_root.add_child(btn_defuse)

	# Right-Edge Standoff-Style Weapon Cards (1-tap to take in hand, tap active to inspect)
	var slots := [["Осн.", "primary"], ["Пистолет", "pistol"], ["Нож", "knife"]]
	var s_idx: int = 0
	for s in slots:
		var b := Button.new()
		b.text = str(s[0])
		b.set_anchors_preset(Control.PRESET_TOP_RIGHT)
		var sy: float = 104.0 + float(s_idx) * 52.0
		b.offset_left = -168.0; b.offset_top = sy
		b.offset_right = -18.0; b.offset_bottom = sy + 46.0
		style_hud_btn(b, Color(0.10, 0.13, 0.18, 0.86), Color(0.55, 0.62, 0.72, 0.8), 12)
		var slot_name: String = str(s[1])
		slot_buttons[slot_name] = b
		b.pressed.connect(func():
			if edit_hud_mode: return
			var p: Dictionary = get_player()
			if not p.is_empty() and p["alive"] and (slot_name != "primary" or p["weapons"]["primary"] != null):
				if p["slot"] == slot_name:
					inspect_timer = 1.65
				else:
					p["slot"] = slot_name
					p["reload_timer"] = 0.0
					bolt_timer = 0.0
					rescoping_level = 0
					scope_level = 0
					apply_scope_state()
					update_gun_visual(p)
		)
		hud_root.add_child(b)
		register_movable("slot_" + slot_name, b)
		s_idx += 1

	# HUD Edit Panel (Drag + Size + Opacity)
	hud_edit_panel = PanelContainer.new()
	hud_edit_panel.add_theme_stylebox_override("panel", make_panel_style())
	hud_edit_panel.set_anchors_preset(Control.PRESET_TOP_WIDE)
	hud_edit_panel.offset_left = 40; hud_edit_panel.offset_right = -40
	hud_edit_panel.offset_top = 18; hud_edit_panel.offset_bottom = 148
	hud_edit_panel.visible = false
	ui_layer.add_child(hud_edit_panel)

	var evbox := VBoxContainer.new()
	evbox.add_theme_constant_override("separation", 8)
	hud_edit_panel.add_child(evbox)

	lbl_hud_sel = Label.new()
	lbl_hud_sel.text = "Нажми на кнопку и перетащи. Выбрано: FIRE"
	lbl_hud_sel.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	lbl_hud_sel.add_theme_font_size_override("font_size", 15)
	evbox.add_child(lbl_hud_sel)

	var e_row := HBoxContainer.new()
	e_row.alignment = BoxContainer.ALIGNMENT_CENTER
	e_row.add_theme_constant_override("separation", 8)
	evbox.add_child(e_row)

	var edit_btns := [
		["Размер -", func(): adjust_hud_scale(-0.12)],
		["Размер +", func(): adjust_hud_scale(0.12)],
		["Прозр. -", func(): adjust_hud_alpha(-0.15)],
		["Прозр. +", func(): adjust_hud_alpha(0.15)]
	]
	for eb in edit_btns:
		var b := Button.new()
		b.text = str(eb[0])
		b.custom_minimum_size = Vector2(96, 38)
		style_hud_btn(b, Color(0.16, 0.20, 0.28, 0.95), Color(0.45, 0.65, 0.88, 0.8), 13)
		b.pressed.connect(eb[1])
		e_row.add_child(b)

	var btn_save_hud := Button.new()
	btn_save_hud.text = "Сохранить"
	btn_save_hud.custom_minimum_size = Vector2(110, 38)
	style_hud_btn(btn_save_hud, Color(0.15, 0.55, 0.25, 0.95), Color(0.4, 0.95, 0.5, 1.0), 14)
	btn_save_hud.pressed.connect(func():
		edit_hud_mode = false
		hud_edit_panel.visible = false
		btn_plant.visible = false
		btn_defuse.position = btn_plant.position
		save_hud_layout()
		show_menu()
	)
	e_row.add_child(btn_save_hud)

	var btn_reset_hud := Button.new()
	btn_reset_hud.text = "Сброс"
	btn_reset_hud.custom_minimum_size = Vector2(88, 38)
	style_hud_btn(btn_reset_hud, Color(0.65, 0.2, 0.2, 0.95), Color(1.0, 0.4, 0.4, 1.0), 14)
	btn_reset_hud.pressed.connect(reset_hud_layout)
	e_row.add_child(btn_reset_hud)

	joy_bg = ColorRect.new()
	joy_bg.size = Vector2(110, 110)
	joy_bg.color = Color(1, 1, 1, 0.18)
	joy_bg.visible = false
	joy_bg.mouse_filter = Control.MOUSE_FILTER_IGNORE
	hud_root.add_child(joy_bg)

	joy_knob = ColorRect.new()
	joy_knob.size = Vector2(44, 44)
	joy_knob.color = Color(1, 1, 1, 0.5)
	joy_knob.position = Vector2(33, 33)
	joy_knob.mouse_filter = Control.MOUSE_FILTER_IGNORE
	joy_bg.add_child(joy_knob)

	# Spectator Switch Bar (Teammates + Enemies)
	spectate_bar = PanelContainer.new()
	spectate_bar.add_theme_stylebox_override("panel", make_panel_style())
	spectate_bar.set_anchors_preset(Control.PRESET_CENTER_BOTTOM)
	spectate_bar.offset_left = -220; spectate_bar.offset_right = 220
	spectate_bar.offset_top = -94; spectate_bar.offset_bottom = -38
	spectate_bar.visible = false
	ui_layer.add_child(spectate_bar)
	var sp_hb := HBoxContainer.new()
	sp_hb.add_theme_constant_override("separation", 8)
	spectate_bar.add_child(sp_hb)
	var btn_sp_prev := Button.new()
	btn_sp_prev.text = "< ПРЕД"
	btn_sp_prev.custom_minimum_size = Vector2(96, 40)
	style_hud_btn(btn_sp_prev, Color(0.16, 0.22, 0.32, 0.95), Color(0.45, 0.72, 1.0, 0.9), 13)
	btn_sp_prev.pressed.connect(func(): cycle_spectate(-1))
	sp_hb.add_child(btn_sp_prev)
	spectate_lbl = Label.new()
	spectate_lbl.text = "НАБЛЮДЕНИЕ"
	spectate_lbl.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	spectate_lbl.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
	spectate_lbl.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	spectate_lbl.add_theme_font_size_override("font_size", 14)
	sp_hb.add_child(spectate_lbl)
	var btn_sp_next := Button.new()
	btn_sp_next.text = "СЛЕД >"
	btn_sp_next.custom_minimum_size = Vector2(96, 40)
	style_hud_btn(btn_sp_next, Color(0.16, 0.22, 0.32, 0.95), Color(0.45, 0.72, 1.0, 0.9), 13)
	btn_sp_next.pressed.connect(func(): cycle_spectate(1))
	sp_hb.add_child(btn_sp_next)

	# CS2 Open Main Menu: Compact Left Panel + Top Bar (so 3D Agent & Map stay visible!)
	menu_panel = PanelContainer.new()
	var msb := StyleBoxFlat.new()
	msb.bg_color = Color(0.05, 0.07, 0.11, 0.78)
	msb.border_color = Color(0.95, 0.56, 0.12, 0.85)
	msb.set_border_width_all(2)
	msb.set_corner_radius_all(8)
	msb.set_content_margin_all(12)
	menu_panel.add_theme_stylebox_override("panel", msb)
	menu_panel.set_anchors_preset(Control.PRESET_LEFT_WIDE)
	menu_panel.offset_left = 18; menu_panel.offset_right = 460
	menu_panel.offset_top = 18; menu_panel.offset_bottom = -18
	ui_layer.add_child(menu_panel)

	var mv := VBoxContainer.new()
	mv.add_theme_constant_override("separation", 8)
	menu_panel.add_child(mv)

	# Top CS2 Navigation Bar
	var top_nav := HBoxContainer.new()
	top_nav.add_theme_constant_override("separation", 6)
	mv.add_child(top_nav)

	var logo := Label.new()
	logo.text = "CS2"
	logo.add_theme_font_size_override("font_size", 20)
	logo.modulate = Color(1.0, 0.68, 0.18)
	top_nav.add_child(logo)

	for tab_info in [["play", "ИГРАТЬ"], ["inv", "ИНВЕНТАРЬ"], ["ch", "ПРИЦЕЛ"], ["cfg", "НАСТРОЙКИ"]]:
		var tb := Button.new()
		tb.text = str(tab_info[1])
		tb.size_flags_horizontal = Control.SIZE_EXPAND_FILL
		tb.custom_minimum_size = Vector2(0, 36)
		var tkey: String = str(tab_info[0])
		menu_tab_btns[tkey] = tb
		tb.pressed.connect(func(): switch_menu_tab(tkey))
		top_nav.add_child(tb)

	# TAB 1: PLAY
	var play_view := VBoxContainer.new()
	play_view.add_theme_constant_override("separation", 10)
	mv.add_child(play_view)
	menu_tab_views["play"] = play_view

	var lbl_map := Label.new()
	lbl_map.text = "ВЫБОР КАРТЫ"
	lbl_map.add_theme_font_size_override("font_size", 12)
	lbl_map.modulate = Color(0.68, 0.74, 0.84)
	play_view.add_child(lbl_map)

	var map_scroll := ScrollContainer.new()
	map_scroll.custom_minimum_size = Vector2(0, 175)
	play_view.add_child(map_scroll)
	var map_row := GridContainer.new()
	map_row.columns = 2
	map_row.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	map_row.add_theme_constant_override("h_separation", 6)
	map_row.add_theme_constant_override("v_separation", 6)
	map_scroll.add_child(map_row)
	for mid in ["dust2", "mirage", "inferno", "nuke", "overpass", "ancient", "anubis", "vertigo", "train", "cache", "cobblestone", "office", "italy", "aim_map"]:
		var mb := Button.new()
		var pfx: String = "cs_" if (mid in ["office", "italy"]) else ("aim_" if mid == "aim_map" else "de_")
		mb.text = (pfx + ("botz" if mid == "aim_map" else mid)).to_upper()
		mb.size_flags_horizontal = Control.SIZE_EXPAND_FILL
		mb.custom_minimum_size = Vector2(180, 38)
		var mkey: String = mid
		map_btns[mkey] = mb
		mb.pressed.connect(func():
			current_map = mkey
			rebuild_map(current_map)
			refresh_menu_styles()
		)
		map_row.add_child(mb)

	var team_row := HBoxContainer.new()
	team_row.add_theme_constant_override("separation", 10)
	play_view.add_child(team_row)

	btn_pick_t = Button.new()
	btn_pick_t.text = "ТЕРРОРИСТЫ (T)"
	btn_pick_t.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	btn_pick_t.custom_minimum_size = Vector2(0, 44)
	btn_pick_t.pressed.connect(func():
		player_team = "T"
		refresh_menu_styles()
		rebuild_menu_agent()
	)
	team_row.add_child(btn_pick_t)

	btn_pick_ct = Button.new()
	btn_pick_ct.text = "СПЕЦНАЗ (CT)"
	btn_pick_ct.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	btn_pick_ct.custom_minimum_size = Vector2(0, 44)
	btn_pick_ct.pressed.connect(func():
		player_team = "CT"
		refresh_menu_styles()
		rebuild_menu_agent()
	)
	team_row.add_child(btn_pick_ct)

	var mode_row := HBoxContainer.new()
	mode_row.add_theme_constant_override("separation", 6)
	play_view.add_child(mode_row)
	for md in [
		["1v1", "1 на 1", 1],
		["2v2", "Напарники 2v2", 2],
		["5v5", "5 на 5", 5],
		["10v10", "10 на 10", 10],
		["train", "Тренировка/Бхоп", 1]
	]:
		var sb := Button.new()
		sb.text = str(md[1])
		sb.size_flags_horizontal = Control.SIZE_EXPAND_FILL
		sb.custom_minimum_size = Vector2(0, 42)
		var m_key: String = str(md[0])
		var s_val: int = int(md[2])
		size_btns[m_key] = sb
		sb.pressed.connect(func():
			game_mode = m_key
			team_size = s_val
			refresh_menu_styles()
		)
		mode_row.add_child(sb)

	var diff_row := HBoxContainer.new()
	diff_row.add_theme_constant_override("separation", 10)
	play_view.add_child(diff_row)
	for df in [["Боты: Лёгкие", "easy"], ["Боты: Средние", "normal"], ["Боты: Сложные", "hard"]]:
		var db := Button.new()
		db.text = str(df[0])
		db.size_flags_horizontal = Control.SIZE_EXPAND_FILL
		db.custom_minimum_size = Vector2(0, 38)
		var d_key: String = str(df[1])
		diff_btns[d_key] = db
		db.pressed.connect(func():
			difficulty = d_key
			refresh_menu_styles()
		)
		diff_row.add_child(db)

	var btn_start := Button.new()
	btn_start.text = "НАЧАТЬ МАТЧ"
	btn_start.custom_minimum_size = Vector2(0, 52)
	style_hud_btn(btn_start, Color(0.16, 0.56, 0.24, 0.96), Color(0.45, 0.95, 0.55, 1.0), 20)
	btn_start.pressed.connect(open_team_select)
	play_view.add_child(btn_start)

	btn_resume = Button.new()
	btn_resume.text = "ПРОДОЛЖИТЬ ТЕКУЩИЙ МАТЧ"
	btn_resume.custom_minimum_size = Vector2(0, 42)
	style_hud_btn(btn_resume, Color(0.85, 0.45, 0.1, 0.92), Color(1.0, 0.75, 0.3, 1.0), 15)
	btn_resume.visible = false
	btn_resume.pressed.connect(func():
		menu_panel.visible = false
		if hud_root != null:
			hud_root.visible = true
		phase = "LIVE"
		if player_cam != null:
			player_cam.current = true
		if not OS.has_feature("mobile"):
			Input.mouse_mode = Input.MOUSE_MODE_CAPTURED
	)
	play_view.add_child(btn_resume)

	# TAB 2: INVENTORY (CS2 Loadout & Skins)
	var inv_view := HBoxContainer.new()
	inv_view.add_theme_constant_override("separation", 12)
	inv_view.custom_minimum_size = Vector2(0, 420)
	inv_view.visible = false
	mv.add_child(inv_view)
	menu_tab_views["inv"] = inv_view

	var inv_scroll := ScrollContainer.new()
	inv_scroll.custom_minimum_size = Vector2(215, 410)
	inv_view.add_child(inv_scroll)

	inv_weapon_list = VBoxContainer.new()
	inv_weapon_list.add_theme_constant_override("separation", 6)
	inv_scroll.add_child(inv_weapon_list)

	var inv_right := VBoxContainer.new()
	inv_right.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	inv_right.add_theme_constant_override("separation", 8)
	inv_view.add_child(inv_right)

	inv_preview_lbl = Label.new()
	inv_preview_lbl.add_theme_font_size_override("font_size", 18)
	inv_preview_lbl.modulate = Color(1.0, 0.78, 0.3)
	inv_right.add_child(inv_preview_lbl)

	var skin_scroll := ScrollContainer.new()
	skin_scroll.custom_minimum_size = Vector2(0, 360)
	skin_scroll.size_flags_vertical = Control.SIZE_EXPAND_FILL
	inv_right.add_child(skin_scroll)

	inv_skin_grid = GridContainer.new()
	inv_skin_grid.columns = 2
	inv_skin_grid.add_theme_constant_override("h_separation", 8)
	inv_skin_grid.add_theme_constant_override("v_separation", 8)
	skin_scroll.add_child(inv_skin_grid)

	# TAB 3: CROSSHAIR (Dedicated CS2 Crosshair Tab with Live Preview & Sliders)
	var ch_view := VBoxContainer.new()
	ch_view.add_theme_constant_override("separation", 10)
	ch_view.visible = false
	mv.add_child(ch_view)
	menu_tab_views["ch"] = ch_view

	var ch_prev_panel := PanelContainer.new()
	ch_prev_panel.custom_minimum_size = Vector2(0, 120)
	ch_prev_panel.add_theme_stylebox_override("panel", make_panel_style())
	ch_view.add_child(ch_prev_panel)
	ch_preview_box = Control.new()
	ch_preview_box.set_anchors_preset(Control.PRESET_FULL_RECT)
	ch_prev_panel.add_child(ch_preview_box)

	cfg_ch_lbl = Label.new()
	cfg_ch_lbl.add_theme_font_size_override("font_size", 15)
	ch_view.add_child(cfg_ch_lbl)

	var ch_row1 := HBoxContainer.new()
	ch_row1.add_theme_constant_override("separation", 8)
	ch_view.add_child(ch_row1)
	for ci in range(CROSSHAIR_COLORS.size()):
		var cb := Button.new()
		cb.text = str(CROSSHAIR_COLORS[ci][0])
		cb.size_flags_horizontal = Control.SIZE_EXPAND_FILL
		cb.custom_minimum_size = Vector2(0, 38)
		var c_idx: int = ci
		style_hud_btn(cb, Color(0.14, 0.18, 0.24, 0.9), CROSSHAIR_COLORS[ci][1], 13)
		cb.pressed.connect(func():
			crosshair_color_idx = c_idx
			rebuild_crosshair()
			save_settings()
			refresh_settings_ui()
		)
		ch_row1.add_child(cb)

	var ch_sz_sl := HSlider.new()
	ch_sz_sl.min_value = 4.0; ch_sz_sl.max_value = 18.0; ch_sz_sl.step = 1.0
	ch_sz_sl.value = crosshair_size
	ch_sz_sl.custom_minimum_size = Vector2(0, 28)
	ch_sz_sl.value_changed.connect(func(v: float):
		crosshair_size = v
		rebuild_crosshair()
		save_settings()
		refresh_settings_ui()
	)
	ch_view.add_child(ch_sz_sl)

	var ch_gap_sl := HSlider.new()
	ch_gap_sl.min_value = 1.0; ch_gap_sl.max_value = 12.0; ch_gap_sl.step = 0.5
	ch_gap_sl.value = crosshair_gap
	ch_gap_sl.custom_minimum_size = Vector2(0, 28)
	ch_gap_sl.value_changed.connect(func(v: float):
		crosshair_gap = v
		rebuild_crosshair()
		save_settings()
		refresh_settings_ui()
	)
	ch_view.add_child(ch_gap_sl)

	var btn_ch_dot := Button.new()
	btn_ch_dot.text = "ЦЕНТРАЛЬНАЯ ТОЧКА (ВКЛ / ВЫКЛ)"
	btn_ch_dot.custom_minimum_size = Vector2(0, 40)
	style_hud_btn(btn_ch_dot, Color(0.14, 0.18, 0.24, 0.9), Color(0.55, 0.65, 0.78, 0.8), 14)
	btn_ch_dot.pressed.connect(func():
		crosshair_dot = not crosshair_dot
		rebuild_crosshair()
		save_settings()
		refresh_settings_ui()
	)
	ch_view.add_child(btn_ch_dot)

	# TAB 4: SETTINGS (Scrollable: Sensitivity, SFX, Music, FOV, Invert Y, FPS, Standoff HUD)
	var cfg_scroll := ScrollContainer.new()
	cfg_scroll.size_flags_vertical = Control.SIZE_EXPAND_FILL
	cfg_scroll.visible = false
	mv.add_child(cfg_scroll)
	menu_tab_views["cfg"] = cfg_scroll

	var cfg_view := VBoxContainer.new()
	cfg_view.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	cfg_view.add_theme_constant_override("separation", 8)
	cfg_scroll.add_child(cfg_view)

	cfg_sens_lbl = Label.new()
	cfg_sens_lbl.add_theme_font_size_override("font_size", 14)
	cfg_view.add_child(cfg_sens_lbl)

	cfg_sens_slider = HSlider.new()
	cfg_sens_slider.min_value = 0.2
	cfg_sens_slider.max_value = 3.0
	cfg_sens_slider.step = 0.05
	cfg_sens_slider.value = look_sensitivity
	cfg_sens_slider.custom_minimum_size = Vector2(0, 28)
	cfg_sens_slider.value_changed.connect(func(v: float):
		look_sensitivity = v
		save_settings()
		refresh_settings_ui()
	)
	cfg_view.add_child(cfg_sens_slider)

	cfg_sfx_lbl = Label.new()
	cfg_sfx_lbl.add_theme_font_size_override("font_size", 14)
	cfg_view.add_child(cfg_sfx_lbl)

	cfg_sfx_slider = HSlider.new()
	cfg_sfx_slider.min_value = 0.0
	cfg_sfx_slider.max_value = 1.0
	cfg_sfx_slider.step = 0.05
	cfg_sfx_slider.value = sfx_vol
	cfg_sfx_slider.custom_minimum_size = Vector2(0, 28)
	cfg_sfx_slider.value_changed.connect(func(v: float):
		sfx_vol = v
		save_settings()
		refresh_settings_ui()
	)
	cfg_view.add_child(cfg_sfx_slider)

	cfg_music_lbl = Label.new()
	cfg_music_lbl.add_theme_font_size_override("font_size", 14)
	cfg_view.add_child(cfg_music_lbl)

	cfg_music_slider = HSlider.new()
	cfg_music_slider.min_value = 0.0
	cfg_music_slider.max_value = 1.0
	cfg_music_slider.step = 0.05
	cfg_music_slider.value = menu_music_vol
	cfg_music_slider.custom_minimum_size = Vector2(0, 28)
	cfg_music_slider.value_changed.connect(func(v: float):
		menu_music_vol = v
		save_settings()
		refresh_settings_ui()
	)
	cfg_view.add_child(cfg_music_slider)

	cfg_fov_lbl = Label.new()
	cfg_fov_lbl.add_theme_font_size_override("font_size", 14)
	cfg_view.add_child(cfg_fov_lbl)

	cfg_fov_slider = HSlider.new()
	cfg_fov_slider.min_value = 65.0
	cfg_fov_slider.max_value = 105.0
	cfg_fov_slider.step = 1.0
	cfg_fov_slider.value = fov_val
	cfg_fov_slider.custom_minimum_size = Vector2(0, 28)
	cfg_fov_slider.value_changed.connect(func(v: float):
		fov_val = v
		apply_scope_state()
		save_settings()
		refresh_settings_ui()
	)
	cfg_view.add_child(cfg_fov_slider)

	var toggle_row := HBoxContainer.new()
	toggle_row.add_theme_constant_override("separation", 8)
	cfg_view.add_child(toggle_row)

	cfg_invert_btn = Button.new()
	cfg_invert_btn.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	cfg_invert_btn.custom_minimum_size = Vector2(0, 38)
	cfg_invert_btn.pressed.connect(func():
		invert_y = not invert_y
		save_settings()
		refresh_settings_ui()
	)
	toggle_row.add_child(cfg_invert_btn)

	cfg_fps_btn = Button.new()
	cfg_fps_btn.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	cfg_fps_btn.custom_minimum_size = Vector2(0, 38)
	cfg_fps_btn.pressed.connect(func():
		show_fps = not show_fps
		save_settings()
		refresh_settings_ui()
	)
	toggle_row.add_child(cfg_fps_btn)

	var btn_hud_edit := Button.new()
	btn_hud_edit.text = "НАСТРОИТЬ УПРАВЛЕНИЕ (STANDOFF HUD)"
	btn_hud_edit.custom_minimum_size = Vector2(0, 44)
	style_hud_btn(btn_hud_edit, Color(0.82, 0.42, 0.1, 0.95), Color(1.0, 0.75, 0.28, 1.0), 14)
	btn_hud_edit.pressed.connect(func():
		menu_panel.visible = false
		if hud_root != null:
			hud_root.visible = true
		edit_hud_mode = true
		hud_edit_panel.visible = true
		btn_plant.visible = true
		select_hud_edit_key("fire")
	)
	cfg_view.add_child(btn_hud_edit)

	switch_menu_tab("play")
	refresh_menu_styles()
	refresh_inventory_ui()
	refresh_settings_ui()

	# Standoff 2-style Radial Buy Wheel Panel
	buy_panel = PanelContainer.new()
	buy_panel.add_theme_stylebox_override("panel", make_panel_style())
	buy_panel.set_anchors_preset(Control.PRESET_CENTER)
	buy_panel.offset_left = -355; buy_panel.offset_right = 355
	buy_panel.offset_top = -255; buy_panel.offset_bottom = 255
	buy_panel.visible = false
	ui_layer.add_child(buy_panel)

	var bv := VBoxContainer.new()
	bv.add_theme_constant_override("separation", 8)
	buy_panel.add_child(bv)

	buy_money_lbl = Label.new()
	buy_money_lbl.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	buy_money_lbl.add_theme_font_size_override("font_size", 22)
	bv.add_child(buy_money_lbl)

	var cat_row := HBoxContainer.new()
	cat_row.alignment = BoxContainer.ALIGNMENT_CENTER
	cat_row.add_theme_constant_override("separation", 6)
	bv.add_child(cat_row)
	for cat_info in [["pistols", "ПИСТОЛЕТЫ"], ["smg", "ПП/ДРОБ"], ["rifles", "ВИНТОВКИ"], ["snipers", "СНАЙП."], ["nades", "ГРАНАТЫ"], ["gear", "БРОНЯ"]]:
		var cb := Button.new()
		cb.text = str(cat_info[1])
		cb.custom_minimum_size = Vector2(106, 38)
		style_hud_btn(cb, Color(0.14, 0.18, 0.25, 0.92), Color(1.0, 0.68, 0.18, 0.85), 14)
		var c_key: String = str(cat_info[0])
		cb.pressed.connect(func():
			buy_cat = c_key
			open_buy_menu()
		)
		cat_row.add_child(cb)

	buy_wheel_ctrl = Control.new()
	buy_wheel_ctrl.custom_minimum_size = Vector2(670, 360)
	bv.add_child(buy_wheel_ctrl)

	var btn_close_buy := Button.new()
	btn_close_buy.text = "ЗАКРЫТЬ МАГАЗИН"
	btn_close_buy.custom_minimum_size = Vector2(0, 42)
	style_hud_btn(btn_close_buy, Color(0.55, 0.18, 0.18, 0.92), Color(1.0, 0.45, 0.45, 0.9), 15)
	btn_close_buy.pressed.connect(close_buy_menu)
	bv.add_child(btn_close_buy)

	# Team Selection Overlay at the start of the match/round (CS2 / Standoff 2 style)
	team_select_panel = PanelContainer.new()
	team_select_panel.add_theme_stylebox_override("panel", msb)
	team_select_panel.set_anchors_preset(Control.PRESET_CENTER)
	team_select_panel.offset_left = -310; team_select_panel.offset_right = 310
	team_select_panel.offset_top = -170; team_select_panel.offset_bottom = 170
	team_select_panel.visible = false
	ui_layer.add_child(team_select_panel)

	var tsv := VBoxContainer.new()
	tsv.add_theme_constant_override("separation", 14)
	team_select_panel.add_child(tsv)

	var ts_title := Label.new()
	ts_title.text = "ВЫБЕРИТЕ СТОРОНУ"
	ts_title.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	ts_title.add_theme_font_size_override("font_size", 24)
	ts_title.modulate = Color(1.0, 0.72, 0.22)
	tsv.add_child(ts_title)

	var ts_row := HBoxContainer.new()
	ts_row.add_theme_constant_override("separation", 16)
	ts_row.size_flags_vertical = Control.SIZE_EXPAND_FILL
	tsv.add_child(ts_row)

	var ts_t := Button.new()
	ts_t.text = "ТЕРРОРИСТЫ (T)\nАтака · Установка C4"
	ts_t.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	ts_t.custom_minimum_size = Vector2(0, 170)
	style_hud_btn(ts_t, Color(0.55, 0.34, 0.08, 0.94), Color(1.0, 0.72, 0.2, 1.0), 19)
	ts_t.pressed.connect(func(): confirm_team_and_start("T"))
	ts_row.add_child(ts_t)

	var ts_ct := Button.new()
	ts_ct.text = "СПЕЦНАЗ (CT)\nЗащита · Обезвреживание"
	ts_ct.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	ts_ct.custom_minimum_size = Vector2(0, 170)
	style_hud_btn(ts_ct, Color(0.10, 0.35, 0.62, 0.94), Color(0.35, 0.80, 1.0, 1.0), 19)
	ts_ct.pressed.connect(func(): confirm_team_and_start("CT"))
	ts_row.add_child(ts_ct)

func switch_menu_tab(tab_key: String) -> void:
	for k in menu_tab_views.keys():
		menu_tab_views[k].visible = (str(k) == tab_key)
	for k in menu_tab_btns.keys():
		var sel: bool = (str(k) == tab_key)
		style_hud_btn(menu_tab_btns[k], Color(0.22, 0.28, 0.38, 0.95) if sel else Color(0.10, 0.13, 0.18, 0.85), Color(1.0, 0.68, 0.18, 1.0) if sel else Color(0.35, 0.4, 0.48, 0.5), 14)

func refresh_inventory_ui() -> void:
	if inv_weapon_list == null or inv_skin_grid == null:
		return
	for c in inv_weapon_list.get_children():
		c.queue_free()
	for c in inv_skin_grid.get_children():
		c.queue_free()

	var all_w := ["butterfly", "karambit", "bayonet", "talon", "skeleton", "ursus", "knife", "ak47", "m4a1s", "awp", "deagle", "usps", "glock", "p250", "fiveseven", "tec9", "cz75", "dualies", "nova", "sawedoff", "mag7", "xm1014", "mac10", "mp9", "galil", "famas", "aug", "ssg08"]
	for wid in all_w:
		var b := Button.new()
		var is_eq_knife: bool = (wid == equipped_knife)
		var tag: String = " [ЭКИП]" if is_eq_knife else ""
		b.text = str(WEAPONS[wid]["name"]) + tag
		b.custom_minimum_size = Vector2(195, 36)
		var sel: bool = (wid == inv_selected_weapon)
		style_hud_btn(b, Color(0.24, 0.30, 0.42, 0.95) if sel else Color(0.11, 0.14, 0.20, 0.88), Color(1.0, 0.68, 0.18, 1.0) if sel else Color(0.35, 0.42, 0.52, 0.55), 13)
		var w_copy: String = wid
		b.pressed.connect(func():
			inv_selected_weapon = w_copy
			if WEAPONS[w_copy]["slot"] == "knife":
				equipped_knife = w_copy
				var p: Dictionary = get_player()
				if not p.is_empty():
					p["weapons"]["knife"]["id"] = equipped_knife
					if p["slot"] == "knife":
						update_gun_visual(p)
				save_settings()
			refresh_inventory_ui()
			rebuild_menu_agent()
		)
		inv_weapon_list.add_child(b)

	var cur_skin: String = str(equipped_skins.get(inv_selected_weapon, "default"))
	inv_preview_lbl.text = "%s  |  Скин: %s" % [WEAPONS[inv_selected_weapon]["name"], SKINS[cur_skin]["name"]]

	var w_skins: Array = WEAPON_SKINS.get(inv_selected_weapon, ["default"])
	for sk_id in w_skins:
		var sk: Dictionary = SKINS[sk_id]
		var sb := Button.new()
		sb.text = str(sk["name"])
		sb.custom_minimum_size = Vector2(235, 44)
		var eq: bool = (str(sk_id) == cur_skin)
		var rcol: Color = sk["rarity"]
		style_hud_btn(sb, Color(0.22, 0.26, 0.34, 0.96) if eq else Color(0.11, 0.13, 0.18, 0.90), Color(1.0, 0.85, 0.25, 1.0) if eq else rcol, 14)
		var s_copy: String = str(sk_id)
		sb.pressed.connect(func():
			equipped_skins[inv_selected_weapon] = s_copy
			save_settings()
			var p: Dictionary = get_player()
			if not p.is_empty():
				update_gun_visual(p)
			play_tone(720.0, 0.05, 0.14, 0.0, true)
			refresh_inventory_ui()
			rebuild_menu_agent()
		)
		inv_skin_grid.add_child(sb)

func refresh_settings_ui() -> void:
	if cfg_sens_lbl != null:
		cfg_sens_lbl.text = "Чувствительность обзора: %.2fx" % look_sensitivity
	if cfg_sens_slider != null and absf(cfg_sens_slider.value - look_sensitivity) > 0.01:
		cfg_sens_slider.value = look_sensitivity
	if cfg_sfx_lbl != null:
		cfg_sfx_lbl.text = "Громкость звуков (SFX): %d%%" % int(round(sfx_vol * 100.0))
	if cfg_sfx_slider != null and absf(cfg_sfx_slider.value - sfx_vol) > 0.01:
		cfg_sfx_slider.value = sfx_vol
	if cfg_music_lbl != null:
		cfg_music_lbl.text = "Громкость музыки в меню: %d%%" % int(round(menu_music_vol * 100.0))
	if cfg_music_slider != null and absf(cfg_music_slider.value - menu_music_vol) > 0.01:
		cfg_music_slider.value = menu_music_vol
	if cfg_fov_lbl != null:
		cfg_fov_lbl.text = "Поле зрения (FOV): %d°" % int(round(fov_val))
	if cfg_fov_slider != null and absf(cfg_fov_slider.value - fov_val) > 0.5:
		cfg_fov_slider.value = fov_val
	if cfg_invert_btn != null:
		cfg_invert_btn.text = "Инверсия Y: %s" % ("ВКЛ" if invert_y else "ВЫКЛ")
		style_hud_btn(cfg_invert_btn, Color(0.18, 0.45, 0.72, 0.95) if invert_y else Color(0.12, 0.15, 0.20, 0.9), Color(0.4, 0.8, 1.0, 0.95) if invert_y else Color(0.4, 0.45, 0.5, 0.5), 13)
	if cfg_fps_btn != null:
		cfg_fps_btn.text = "Счётчик FPS: %s" % ("ВКЛ" if show_fps else "ВЫКЛ")
		style_hud_btn(cfg_fps_btn, Color(0.16, 0.52, 0.26, 0.95) if show_fps else Color(0.12, 0.15, 0.20, 0.9), Color(0.4, 0.95, 0.5, 0.95) if show_fps else Color(0.4, 0.45, 0.5, 0.5), 13)
	if cfg_ch_lbl != null:
		var cname: String = str(CROSSHAIR_COLORS[crosshair_color_idx % CROSSHAIR_COLORS.size()][0])
		cfg_ch_lbl.text = "Прицел: %s  |  Размер: %d  |  Зазор: %d  |  Точка: %s" % [cname, int(crosshair_size), int(crosshair_gap), "Да" if crosshair_dot else "Нет"]
	if ch_preview_box != null:
		for c in ch_preview_box.get_children():
			c.queue_free()
		var col: Color = CROSSHAIR_COLORS[crosshair_color_idx % CROSSHAIR_COLORS.size()][1]
		var sz := crosshair_size
		var gp := crosshair_gap
		var bars := [
			Rect2(-2 - sz - gp, -1.5, sz, 3),
			Rect2(2 + gp, -1.5, sz, 3),
			Rect2(-1.5, -2 - sz - gp, 3, sz),
			Rect2(-1.5, 2 + gp, 3, sz)
		]
		for br in bars:
			var r := ColorRect.new()
			r.color = col
			r.set_anchors_preset(Control.PRESET_CENTER)
			r.offset_left = br.position.x; r.offset_top = br.position.y
			r.offset_right = br.position.x + br.size.x; r.offset_bottom = br.position.y + br.size.y
			ch_preview_box.add_child(r)
		if crosshair_dot:
			var d := ColorRect.new()
			d.color = col
			d.set_anchors_preset(Control.PRESET_CENTER)
			d.offset_left = -2; d.offset_top = -2; d.offset_right = 2; d.offset_bottom = 2
			ch_preview_box.add_child(d)

func rebuild_menu_agent() -> void:
	if menu_agent_root == null:
		menu_agent_root = Node3D.new()
		menu_agent_root.name = "MenuAgentShowcase"
		add_child(menu_agent_root)
	for c in menu_agent_root.get_children():
		c.queue_free()
	var char_n := Node3D.new()
	build_character_model(char_n, player_team)
	menu_agent_root.add_child(char_n)
	var wid := inv_selected_weapon if inv_selected_weapon != "" else equipped_knife
	var sk: Dictionary = SKINS.get(str(equipped_skins.get(wid, "default")), SKINS["default"])
	var is_knife := (WEAPONS.has(wid) and str(WEAPONS[wid]["slot"]) == "knife")
	var arm_l := char_n.get_node_or_null("ArmL") as Node3D
	var arm_r := char_n.get_node_or_null("ArmR") as Node3D
	if arm_r != null:
		arm_r.rotation_degrees = Vector3(8, 10, -4)
	if arm_l != null and not is_knife and not (wid in ["glock", "usps", "p250", "deagle", "fiveseven", "tec9", "cz75", "dualies"]):
		arm_l.rotation_degrees = Vector3(12, -32, 8)
	var r_hand := Node3D.new()
	r_hand.position = Vector3(0.24, 0.13, -0.28)
	r_hand.rotation_degrees = Vector3(6, 28, -4) if not is_knife else Vector3(-8, 12, -10)
	menu_agent_root.add_child(r_hand)
	if is_knife:
		add_gun_cyl(r_hand, 0.018, 0.14, Vector3(0, 0, 0.04), Color(0.14, 0.15, 0.18), 0.3)
		add_gun_part(r_hand, Vector3(0.012, 0.042, 0.24), Vector3(0, 0.015, -0.13), sk["main"], 0.90)
	elif wid in ["awp", "ssg08"]:
		add_gun_part(r_hand, Vector3(0.055, 0.075, 0.56), Vector3(0, 0, -0.12), sk["main"], float(sk["metal"]))
		add_gun_cyl(r_hand, 0.015, 0.48, Vector3(0, 0.02, -0.58), Color(0.22, 0.24, 0.28), 0.85)
		add_gun_cyl(r_hand, 0.025, 0.24, Vector3(0, 0.075, -0.14), sk["accent"], 0.65)
	elif wid in ["glock", "usps", "p250", "deagle", "fiveseven", "tec9", "cz75", "dualies"]:
		add_gun_part(r_hand, Vector3(0.040, 0.044, 0.22), Vector3(0, 0.02, -0.08), sk["main"], float(sk["metal"]))
		add_gun_part(r_hand, Vector3(0.034, 0.09, 0.05), Vector3(0, -0.04, 0.01), sk["accent"], 0.3, Vector3(-14, 0, 0))
	else:
		add_gun_part(r_hand, Vector3(0.054, 0.068, 0.34), Vector3(0, 0, -0.10), sk["main"], float(sk["metal"]))
		add_gun_cyl(r_hand, 0.012, 0.32, Vector3(0, 0.014, -0.40), Color(0.24, 0.26, 0.30), 0.8)
		add_gun_part(r_hand, Vector3(0.036, 0.13, 0.052), Vector3(0, -0.085, -0.14), sk["accent"], float(sk["metal"]), Vector3(-14, 0, 0))

func refresh_menu_styles() -> void:
	for k in map_btns.keys():
		var sel := (str(k) == current_map)
		style_hud_btn(map_btns[k], Color(0.28, 0.34, 0.45, 0.95) if sel else Color(0.12, 0.15, 0.2, 0.85), Color(1.0, 0.72, 0.2, 1.0) if sel else Color(0.4, 0.45, 0.5, 0.5), 14)
	for mk in size_btns.keys():
		var sel := (str(mk) == game_mode)
		style_hud_btn(size_btns[mk], Color(0.28, 0.34, 0.45, 0.95) if sel else Color(0.12, 0.15, 0.2, 0.85), Color(1.0, 0.72, 0.2, 1.0) if sel else Color(0.4, 0.45, 0.5, 0.5), 12)
	style_hud_btn(btn_pick_t, Color(0.65, 0.4, 0.08, 0.9) if player_team == "T" else Color(0.14, 0.18, 0.24, 0.9), Color(1.0, 0.72, 0.2, 1.0) if player_team == "T" else Color(0.4, 0.45, 0.5, 0.6), 15)
	style_hud_btn(btn_pick_ct, Color(0.12, 0.42, 0.7, 0.9) if player_team == "CT" else Color(0.14, 0.18, 0.24, 0.9), Color(0.35, 0.8, 1.0, 1.0) if player_team == "CT" else Color(0.4, 0.45, 0.5, 0.6), 15)
	for k in diff_btns.keys():
		var sel := (str(k) == difficulty)
		style_hud_btn(diff_btns[k], Color(0.25, 0.3, 0.42, 0.95) if sel else Color(0.12, 0.15, 0.2, 0.85), Color(1.0, 0.65, 0.2, 0.95) if sel else Color(0.4, 0.45, 0.5, 0.5), 14)

func show_menu() -> void:
	phase = "MENU"
	menu_panel.visible = true
	buy_panel.visible = false
	if hud_root != null:
		hud_root.visible = false
	btn_resume.visible = match_started
	fire_held = false
	damage_alpha = 0.0
	if damage_rect != null: damage_rect.color.a = 0.0
	death_timer = 0.0
	death_fade_alpha = 0.0
	spectate_id = ""
	if spectate_bar != null: spectate_bar.visible = false
	if death_fade_rect != null: death_fade_rect.color.a = 0.0
	rebuild_menu_agent()
	if menu_cam != null:
		menu_cam.current = true
	Input.mouse_mode = Input.MOUSE_MODE_VISIBLE

func open_team_select() -> void:
	menu_panel.visible = false
	if hud_root != null:
		hud_root.visible = false
	if team_select_panel != null:
		team_select_panel.visible = true
	Input.mouse_mode = Input.MOUSE_MODE_VISIBLE

func confirm_team_and_start(team_choice: String) -> void:
	player_team = team_choice
	refresh_menu_styles()
	if team_select_panel != null:
		team_select_panel.visible = false
	start_match()

func start_match() -> void:
	rebuild_map(current_map)
	match_started = true
	menu_panel.visible = false
	if team_select_panel != null:
		team_select_panel.visible = false
	score_t = 0
	score_ct = 0
	round_num = 1
	actors.clear()

	if game_mode == "train" and current_map != "aim_map":
		actors.append(make_actor("PLAYER_0", player_team, true, 0))
	elif current_map == "aim_map":
		var bot_cnt: int = maxi(8, team_size) if game_mode == "train" else team_size
		var enemy_team: String = "CT" if player_team == "T" else "T"
		actors.append(make_actor("PLAYER_0", player_team, true, 0))
		if game_mode != "train":
			for i in range(1, team_size):
				actors.append(make_actor("%s_%d" % [player_team, i], player_team, false, i))
		for i in bot_cnt:
			actors.append(make_actor("%s_%d" % [enemy_team, i], enemy_team, false, i))
	else:
		for i in team_size:
			var is_p: bool = (player_team == "T" and i == 0)
			actors.append(make_actor("T_%d" % i, "T", is_p, i))
		for i in team_size:
			var is_p: bool = (player_team == "CT" and i == 0)
			actors.append(make_actor("CT_%d" % i, "CT", is_p, i))

	start_round()

func make_actor(id: String, team: String, is_player: bool, idx: int) -> Dictionary:
	var pistol: String = "glock" if team == "T" else "usps"
	var k_id: String = equipped_knife if is_player else "knife"
	var lanes := ["A_LONG", "A_SHORT", "MID", "B_TUN", "MID"]
	return {
		"id": id,
		"team": team,
		"is_player": is_player,
		"lane": lanes[idx % lanes.size()],
		"hp": 100,
		"armor": 0,
		"alive": true,
		"money": 800,
		"slot": "pistol",
		"weapons": {
			"knife": {"id": k_id, "mag": 0, "res": 0},
			"pistol": {"id": pistol, "mag": WEAPONS[pistol]["mag"], "res": WEAPONS[pistol]["res"]},
			"primary": null
		},
		"grenades": {"he": 0, "flash": 0, "smoke": 0, "molly": 0},
		"fire_cd": 0.0,
		"reload_timer": 0.0,
		"blind_timer": 0.0,
		"target_site": "A" if (idx % 2 == 0) else "B",
		"strafe_dir": 1.0,
		"strafe_timer": 0.0,
		"last_pos": Vector3.ZERO,
		"stuck_timer": 0.0,
		"wp_path": [],
		"wp_step": 0,
		"wp_goal_key": "",
		"wp_offset": Vector2(randf_range(-40.0, 40.0), randf_range(-40.0, 40.0)),
		"anim_t": randf_range(0.0, 6.28),
		"draw_t": 0.65,
		"fire_anim_t": 0.0,
		"node": null
	}

func start_round() -> void:
	if hud_root != null:
		hud_root.visible = true
	for c in world_root.get_children():
		c.queue_free()
	grenades_active.clear()
	smokes_active.clear()
	fires_active.clear()
	bullet_tracers.clear()
	bullet_impacts.clear()

	phase = "BUY"
	freeze_timer = 2.0
	buy_timer = BUY_DURATION
	round_timer = 105.0
	action_progress = 0.0
	bomb_state = "CARRIED"
	bomb_timer = 40.0
	bomb_beep_acc = 0.0
	bomb_mesh.visible = false
	fire_held = false
	is_crouching = false
	if btn_crouch != null:
		btn_crouch.modulate = Color(1, 1, 1, float(hud_alphas.get("crouch", 1.0)))

	var sp_zones: Dictionary = MAPS[current_map]["spawns"]
	var t_rect: Rect2 = sp_zones["T"]
	var ct_rect: Rect2 = sp_zones["CT"]

	var ti: int = 0
	var cti: int = 0

	var c4_holder: Dictionary = {}
	if game_mode != "train" and current_map != "aim_map":
		for a in actors:
			if a["team"] == "T" and (c4_holder.is_empty() or a["is_player"]):
				c4_holder = a
	else:
		bomb_state = "NONE" 

	for a in actors:
		a["alive"] = true
		a["hp"] = 100
		a["fire_cd"] = 0.0
		a["reload_timer"] = 0.0
		a["blind_timer"] = 0.0
		a["money"] = 16000 if game_mode == "train" else maxi(800, int(a["money"]))
		a["wp_path"] = []
		a["wp_step"] = 0
		a["wp_goal_key"] = ""

		if a["is_player"]:
			a["weapons"]["knife"]["id"] = equipped_knife

		for s in ["pistol", "primary"]:
			if a["weapons"][s] != null:
				var wd: Dictionary = WEAPONS[a["weapons"][s]["id"]]
				a["weapons"][s]["mag"] = wd["mag"]
				a["weapons"][s]["res"] = wd["res"]
		a["slot"] = "primary" if a["weapons"]["primary"] != null else "pistol"

		if not a["is_player"] and round_num > 1:
			bot_auto_buy(a)

		var idx_in_team: int = ti if a["team"] == "T" else cti
		var cols := 5
		var row: int = idx_in_team / cols
		var col_i: int = idx_in_team % cols
		var base_r: Rect2 = t_rect if a["team"] == "T" else ct_rect
		var sp2 := Vector2(
			base_r.position.x + 80.0 + float(col_i) * ((base_r.size.x - 160.0) / 4.0),
			base_r.position.y + 55.0 + float(row) * 75.0
		)
		if current_map == "aim_map" and game_mode == "train":
			if a["is_player"]:
				sp2 = Vector2(1200.0, 1560.0)
				a["money"] = 16000
			else:
				var col_b: int = idx_in_team % 4
				var row_b: int = idx_in_team / 4
				sp2 = Vector2(720.0 + float(col_b) * 320.0, 680.0 + float(row_b) * 220.0)
		if a["team"] == "T":
			ti += 1
		else:
			cti += 1

		var body := CharacterBody3D.new()
		body.collision_layer = 2
		body.collision_mask = 1
		body.position = to_3d(sp2, 1.0)
		var col := CollisionShape3D.new()
		var cap := CapsuleShape3D.new()
		cap.radius = 0.42
		cap.height = 1.75
		col.shape = cap
		body.add_child(col)

		if a["is_player"]:
			player_body = body
			player_head = Node3D.new()
			player_head.position = Vector3(0, 0.65, 0)
			body.add_child(player_head)

			player_cam = Camera3D.new()
			player_cam.current = true
			player_head.add_child(player_cam)

			gun_pivot = Node3D.new()
			gun_pivot.position = Vector3(0.17, -0.14, -0.40)
			player_cam.add_child(gun_pivot)
			scope_level = 0
			apply_scope_state()
			update_gun_visual(a)

			if not OS.has_feature("mobile"):
				Input.mouse_mode = Input.MOUSE_MODE_CAPTURED
		else:
			build_character_model(body, str(a["team"]))

		world_root.add_child(body)
		a["node"] = body
		if not a["is_player"]:
			update_bot_weapon_mesh(a)
		a["last_pos"] = body.position

	bomb_carrier = c4_holder
	if spectate_bar != null:
		spectate_bar.visible = false
	if menu_agent_root != null:
		menu_agent_root.visible = false
	var mtitle: String = str(MAPS[current_map]["title"])
	if game_mode == "train":
		lbl_banner.text = "%s · ТРЕНИРОВКА (%s)" % [mtitle, "AIM BOTZ" if current_map == "aim_map" else "BHOP"]
	elif current_map == "aim_map":
		lbl_banner.text = "%s · РАУНД %d (%dv%d)" % [mtitle, round_num, team_size, team_size]
	elif player_team == "T":
		lbl_banner.text = "%s · РАУНД %d (%dv%d) · У тебя C4!" % [mtitle, round_num, team_size, team_size]
	else:
		lbl_banner.text = "%s · РАУНД %d (%dv%d) · Защищай A и B!" % [mtitle, round_num, team_size, team_size]

func bot_auto_buy(a: Dictionary) -> void:
	if int(a["money"]) >= 3000 and a["weapons"]["primary"] == null:
		var wid: String = "ak47" if a["team"] == "T" else "m4a1s"
		a["money"] = int(a["money"]) - int(WEAPONS[wid]["price"])
		a["weapons"]["primary"] = {"id": wid, "mag": WEAPONS[wid]["mag"], "res": WEAPONS[wid]["res"]}
		a["slot"] = "primary"
	elif int(a["money"]) >= 1400 and a["weapons"]["primary"] == null:
		a["money"] = int(a["money"]) - int(WEAPONS["mp9"]["price"])
		a["weapons"]["primary"] = {"id": "mp9", "mag": WEAPONS["mp9"]["mag"], "res": WEAPONS["mp9"]["res"]}
		a["slot"] = "primary"
	if int(a["grenades"]["he"]) == 0 and int(a["money"]) >= 300:
		a["money"] = int(a["money"]) - 300
		a["grenades"]["he"] = 1

func get_player() -> Dictionary:
	for a in actors:
		if a["is_player"]:
			return a
	return {}

func get_active_weapon(a: Dictionary) -> Dictionary:
	if a["slot"] == "grenade" and active_grenade_id != "":
		return {"id": "gren_" + active_grenade_id, "mag": 0, "res": 0}
	if a["slot"] == "primary" and a["weapons"]["primary"] != null:
		return a["weapons"]["primary"]
	if a["slot"] == "pistol":
		return a["weapons"]["pistol"]
	return a["weapons"]["knife"]

func toggle_scope() -> void:
	var p: Dictionary = get_player()
	if p.is_empty() or not p["alive"]:
		return
	var wid: String = str(get_active_weapon(p)["id"])
	if wid == "awp" or wid == "ssg08":
		scope_level = (scope_level + 1) % 3
	elif wid == "aug":
		scope_level = (scope_level + 1) % 2
	else:
		scope_level = 0
	apply_scope_state()
	play_tone(920.0, 0.03, 0.12, 0.0, true)

func apply_scope_state() -> void:
	if player_cam == null:
		return
	var p: Dictionary = get_player()
	var wid: String = str(get_active_weapon(p)["id"]) if not p.is_empty() else ""
	if scope_level == 0 or not (wid in ["awp", "ssg08", "aug"]):
		scope_level = 0
		player_cam.fov = fov_val
		if scope_overlay != null: scope_overlay.visible = false
		if gun_pivot != null: gun_pivot.visible = true
		if crosshair_root != null: crosshair_root.visible = true
	elif wid == "aug":
		player_cam.fov = 45.0
		if scope_overlay != null: scope_overlay.visible = false
		if gun_pivot != null: gun_pivot.visible = true
		if crosshair_root != null: crosshair_root.visible = true
	else:
		player_cam.fov = 26.0 if scope_level == 1 else 13.0
		if scope_overlay != null: scope_overlay.visible = true
		if gun_pivot != null: gun_pivot.visible = false
		if crosshair_root != null: crosshair_root.visible = false

func update_gun_visual(a: Dictionary) -> void:
	var wid: String = get_active_weapon(a)["id"]
	build_weapon_model(wid)
	if a.get("is_player", false):
		draw_wid = wid
		if wid in ["awp", "ssg08"]:
			draw_duration = 0.72
		elif wid in ["ak47", "galil", "m4a1s", "famas", "aug", "nova", "sawedoff", "mag7", "xm1014", "mp9", "mac10"]:
			draw_duration = 0.56
		elif wid in ["deagle", "usps", "glock", "p250", "fiveseven", "tec9", "cz75", "dualies"]:
			draw_duration = 0.44
		else:
			draw_duration = 0.40
		draw_timer = draw_duration
		play_tone(320.0, 0.04, 0.09, 460.0, true)

func is_player_in_spawn(p: Dictionary) -> bool:
	if p.is_empty() or not p["alive"]:
		return false
	var body: CharacterBody3D = p["node"]
	var p2: Vector2 = to_2d(body.global_position)
	var sz: Rect2 = MAPS[current_map]["spawns"][p["team"]]
	return sz.has_point(p2)

func can_player_buy(p: Dictionary) -> bool:
	if game_mode == "train":
		return true
	return buy_timer > 0.0 and is_player_in_spawn(p)

func _input(event: InputEvent) -> void:
	if phase == "MENU" or buy_panel.visible or edit_hud_mode:
		return
	var p: Dictionary = get_player()
	if p.is_empty() or not p["alive"]:
		return

	if event is InputEventMouseMotion and Input.mouse_mode == Input.MOUSE_MODE_CAPTURED:
		var sens: float = 0.0025 * look_sensitivity
		var y_sign: float = -1.0 if invert_y else 1.0
		player_body.rotate_y(-event.relative.x * sens)
		player_head.rotate_x(-event.relative.y * sens * y_sign)
		player_head.rotation.x = clampf(player_head.rotation.x, -1.35, 1.35)

	if event is InputEventScreenTouch:
		var vrect := get_viewport().get_visible_rect().size
		var half_w: float = vrect.x * 0.45
		if event.pressed:
			if event.position.x < half_w and joy_touch_id == -1:
				joy_touch_id = event.index
				joy_start = event.position
				joy_vec = Vector2.ZERO
				joy_bg.position = event.position - Vector2(55, 55)
				joy_bg.visible = true
			elif event.position.x >= half_w and look_touch_id == -1:
				look_touch_id = event.index
		else:
			if event.index == joy_touch_id:
				joy_touch_id = -1
				joy_vec = Vector2.ZERO
				joy_bg.visible = false
			elif event.index == look_touch_id:
				look_touch_id = -1

	if event is InputEventScreenDrag:
		if event.index == joy_touch_id:
			var d: Vector2 = event.position - joy_start
			if d.length() > 45.0:
				d = d.normalized() * 45.0
			joy_vec = d / 45.0
			joy_knob.position = Vector2(33, 33) + d
		elif event.index == look_touch_id:
			var sens: float = 0.005 * look_sensitivity
			var y_sign: float = -1.0 if invert_y else 1.0
			player_body.rotate_y(-event.relative.x * sens)
			player_head.rotate_x(-event.relative.y * sens * y_sign)
			player_head.rotation.x = clampf(player_head.rotation.x, -1.35, 1.35)

	if event is InputEventMouseButton and event.pressed and event.button_index == MOUSE_BUTTON_RIGHT and Input.mouse_mode == Input.MOUSE_MODE_CAPTURED:
		toggle_scope()

	if event is InputEventKey and event.pressed:
		if event.keycode == KEY_R:
			start_reload(p)
		elif event.keycode == KEY_F:
			inspect_timer = 1.65
		elif event.keycode == KEY_G:
			equip_grenade(p, "he")
		elif event.keycode == KEY_B:
			open_buy_menu()
		elif event.keycode == KEY_SPACE:
			jump_queued = true
		elif event.keycode == KEY_C or event.keycode == KEY_CTRL:
			is_crouching = not is_crouching
		elif event.keycode == KEY_1 and p["weapons"]["primary"] != null:
			p["slot"] = "primary"
			update_gun_visual(p)
		elif event.keycode == KEY_2:
			p["slot"] = "pistol"
			update_gun_visual(p)
		elif event.keycode == KEY_3:
			p["slot"] = "knife"
			update_gun_visual(p)
		elif event.keycode == KEY_ESCAPE:
			show_menu()

func _physics_process(delta: float) -> void:
	if phase == "MENU":
		update_menu_music(delta)
		if menu_cam != null:
			menu_cam_angle += delta * 0.10
			menu_cam.position = Vector3(sin(menu_cam_angle) * 28.0, 16.0, cos(menu_cam_angle) * 28.0)
			menu_cam.look_at(Vector3(0, 2.0, 0), Vector3.UP)
			if menu_agent_root != null:
				menu_agent_root.visible = true
				var cam_fwd: Vector3 = -menu_cam.global_transform.basis.z
				var cam_right: Vector3 = menu_cam.global_transform.basis.x
				var cam_up: Vector3 = menu_cam.global_transform.basis.y
				menu_agent_root.global_position = menu_cam.global_position + cam_fwd * 2.20 + cam_right * 0.56 - cam_up * 0.16
				menu_agent_root.look_at(menu_agent_root.global_position - cam_fwd, cam_up)
				menu_agent_root.rotate_object_local(Vector3.UP, -0.32 + sin(Time.get_ticks_msec() * 0.0012) * 0.10)
		return
	if phase == "MATCH_END" or edit_hud_mode:
		return

	if bot_sfx_cd > 0.0:
		bot_sfx_cd = maxf(0.0, bot_sfx_cd - delta)
	if flash_alpha > 0.0:
		flash_alpha = maxf(0.0, flash_alpha - delta * 0.5)
		flash_rect.color.a = flash_alpha
	if damage_alpha > 0.0:
		damage_alpha = maxf(0.0, damage_alpha - delta * 1.4)
		damage_rect.color.a = damage_alpha

	if muzzle_timer > 0.0:
		muzzle_timer -= delta
		if muzzle_timer <= 0.0 and muzzle_flash_mesh != null:
			muzzle_flash_mesh.visible = false

	# Smooth recoil recovery when player stops firing
	if recoil_reset_timer > 0.0:
		recoil_reset_timer = maxf(0.0, recoil_reset_timer - delta)
	else:
		recoil_shot_idx = 0
		if player_head != null and absf(recoil_pitch) > 0.0005:
			var rec_p: float = recoil_pitch * minf(1.0, 8.5 * delta)
			player_head.rotation.x = clampf(player_head.rotation.x - rec_p, -1.35, 1.35)
			recoil_pitch -= rec_p
		if player_body != null and absf(recoil_yaw) > 0.0005:
			var rec_y: float = recoil_yaw * minf(1.0, 8.5 * delta)
			player_body.rotate_y(-rec_y)
			recoil_yaw -= rec_y

	# AWP / SSG08 post-shot bolt cycle & auto re-scope
	if bolt_timer > 0.0:
		bolt_timer = maxf(0.0, bolt_timer - delta)
		if bolt_timer <= 0.0 and rescoping_level > 0:
			var p_bs: Dictionary = get_player()
			var bs_wid: String = str(get_active_weapon(p_bs)["id"]) if not p_bs.is_empty() else ""
			if phase == "LIVE" and not p_bs.is_empty() and p_bs["alive"] and bs_wid in ["awp", "ssg08"]:
				scope_level = rescoping_level
				apply_scope_state()
			rescoping_level = 0

	if gun_pivot != null:
		gun_recoil = lerpf(gun_recoil, 0.0, 12.0 * delta)
		gun_recoil_rot = lerpf(gun_recoil_rot, 0.0, 12.0 * delta)
		gun_pivot.position.z = -0.40 + gun_recoil
		var bolt_node: Node3D = gun_pivot.get_node_or_null("BoltHandle")
		var arm_l_node: Node3D = gun_pivot.get_node_or_null("ArmLeft")
		var arm_r_node: Node3D = gun_pivot.get_node_or_null("ArmRight")
		var p_act: Dictionary = get_player()
		var act_wid: String = str(get_active_weapon(p_act)["id"]) if not p_act.is_empty() else "" 
		if plant_anim_mode:
			gun_pivot.position.x = lerpf(gun_pivot.position.x, 0.04, 10.0 * delta)
			gun_pivot.position.y = lerpf(gun_pivot.position.y, -0.15 + sin(Time.get_ticks_msec() * 0.025) * 0.018, 12.0 * delta)
			gun_pivot.rotation_degrees = Vector3(12.0, -8.0, sin(Time.get_ticks_msec() * 0.03) * 6.0)
		elif draw_timer > 0.0:
			draw_timer = maxf(0.0, draw_timer - delta)
			var d_prog: float = 1.0 - (draw_timer / maxf(0.01, draw_duration))
			var rise: float = sin(minf(1.0, d_prog * 1.4) * (PI * 0.5))
			gun_pivot.position.x = lerpf(0.24, 0.17, rise)
			gun_pivot.position.y = lerpf(-0.32, -0.14, rise)
			var cock_wave: float = sin(clampf((d_prog - 0.22) / 0.68, 0.0, 1.0) * PI)
			gun_pivot.rotation_degrees = Vector3(-18.0 * (1.0 - rise) + 6.0 * cock_wave, 12.0 * (1.0 - rise) - 10.0 * cock_wave, 14.0 * cock_wave)
			if act_wid in ["awp", "ssg08"]:
				if bolt_node != null:
					bolt_node.rotation_degrees.z = 55.0 * cock_wave
					bolt_node.position.z = 0.02 + 0.06 * cock_wave
				if arm_r_node != null:
					var rr: Vector3 = arm_r_node.get_meta("rest_pos", Vector3.ZERO)
					arm_r_node.position = rr.lerp(Vector3(0.038, 0.024, 0.02 + 0.06 * cock_wave), cock_wave)
					arm_r_node.rotation_degrees = Vector3(18.0 * cock_wave, -12.0 * cock_wave, -22.0 * cock_wave)
			elif act_wid in ["butterfly", "karambit", "talon", "ursus", "skeleton", "bayonet", "knife"]:
				if arm_r_node != null:
					var rr: Vector3 = arm_r_node.get_meta("rest_pos", Vector3.ZERO)
					var rrot: Vector3 = arm_r_node.get_meta("rest_rot", Vector3.ZERO)
					arm_r_node.position = rr + Vector3(0.0, 0.025 * cock_wave, -0.02 * cock_wave)
					arm_r_node.rotation_degrees = rrot + Vector3(16.0 * cock_wave, 22.0 * cock_wave, -28.0 * cock_wave)
					for fi in 4:
						var fn: Node3D = arm_r_node.get_node_or_null("RFinger%d" % fi)
						if fn != null:
							fn.rotation_degrees.z = 75.0 - 38.0 * cock_wave
				var broot_d: Node3D = gun_pivot.get_node_or_null("ButterflyRoot")
				if broot_d != null:
					broot_d.rotation_degrees = Vector3(8.0 + 360.0 * d_prog, 16.0, -18.0 + 360.0 * d_prog)
					var bh1_d: Node3D = broot_d.get_node_or_null("BHandle1")
					var bh2_d: Node3D = broot_d.get_node_or_null("BHandle2")
					if bh1_d != null: bh1_d.rotation_degrees.x = sin(d_prog * PI * 2.0) * 140.0
					if bh2_d != null: bh2_d.rotation_degrees.x = -sin(d_prog * PI * 2.0) * 140.0
				var kroot_d: Node3D = gun_pivot.get_node_or_null("KarambitRoot")
				if kroot_d != null:
					kroot_d.rotation_degrees = Vector3(20.0 + 360.0 * d_prog, 28.0, -38.0)
				var troot_d: Node3D = gun_pivot.get_node_or_null("TalonRoot")
				if troot_d != null:
					troot_d.rotation_degrees = Vector3(24.0, 36.0 - 360.0 * d_prog, -46.0 + 180.0 * cock_wave)
				var uroot_d: Node3D = gun_pivot.get_node_or_null("UrsusRoot")
				if uroot_d != null:
					uroot_d.position = Vector3(0.006, -0.004 + 0.045 * cock_wave, 0.004)
					uroot_d.rotation_degrees = Vector3(2.0 + 360.0 * d_prog, 12.0, -16.0)
				var sroot_d: Node3D = gun_pivot.get_node_or_null("SkeletonRoot")
				if sroot_d != null:
					sroot_d.rotation_degrees = Vector3(8.0, 20.0 + 360.0 * d_prog, -24.0)
				var mroot_d: Node3D = gun_pivot.get_node_or_null("M9Root")
				if mroot_d != null:
					mroot_d.rotation_degrees = Vector3(-6.0 + 35.0 * cock_wave, 12.0 - 45.0 * cock_wave, -12.0 + 25.0 * cock_wave)
				var std_d: Node3D = gun_pivot.get_node_or_null("StdKnifeRoot")
				if std_d != null:
					std_d.rotation_degrees = Vector3(-4.0 + 28.0 * cock_wave, 10.0 + 32.0 * cock_wave, -10.0)
			else:
				if bolt_node != null:
					bolt_node.rotation_degrees.z = 35.0 * cock_wave
					bolt_node.position.z = 0.02 + 0.055 * cock_wave
				if arm_l_node != null and d_prog > 0.15:
					var rl: Vector3 = arm_l_node.get_meta("rest_pos", Vector3(-0.012, -0.012, -0.20))
					var target_bolt: Vector3 = (bolt_node.position + Vector3(-0.015, -0.005, 0.02)) if bolt_node != null else (rl + Vector3(0.0, 0.04, 0.09))
					arm_l_node.position = rl.lerp(target_bolt, cock_wave)
					arm_l_node.rotation_degrees = Vector3(12.0 * cock_wave, 14.0 * cock_wave, -10.0 * cock_wave)
		elif bolt_timer > 0.0:
			var b_prog: float = 1.0 - (bolt_timer / maxf(0.01, bolt_duration))
			var b_wave: float = sin(b_prog * PI)
			gun_pivot.position.x = lerpf(gun_pivot.position.x, 0.15, 12.0 * delta)
			gun_pivot.position.y = lerpf(gun_pivot.position.y, -0.13 + 0.02 * b_wave, 12.0 * delta)
			gun_pivot.rotation_degrees = Vector3(10.0 * b_wave, -16.0 * b_wave, 12.0 * b_wave)
			if bolt_node != null:
				bolt_node.rotation_degrees.z = 65.0 * b_wave
				bolt_node.position.z = 0.02 + 0.065 * b_wave
			if arm_r_node != null:
				var rr: Vector3 = arm_r_node.get_meta("rest_pos", Vector3.ZERO)
				arm_r_node.position = rr.lerp(Vector3(0.040, 0.026, 0.02 + 0.065 * b_wave), b_wave)
				arm_r_node.rotation_degrees = Vector3(20.0 * b_wave, -14.0 * b_wave, -26.0 * b_wave)
		elif inspect_timer > 0.0:
			inspect_timer = maxf(0.0, inspect_timer - delta)
			var prog: float = (1.65 - inspect_timer) / 1.65
			var ip: float = sin(prog * PI)
			var p_cur: Dictionary = get_player()
			var cur_wid: String = str(get_active_weapon(p_cur)["id"]) if not p_cur.is_empty() else ""
			var broot: Node3D = gun_pivot.get_node_or_null("ButterflyRoot")
			var kroot: Node3D = gun_pivot.get_node_or_null("KarambitRoot")
			var troot: Node3D = gun_pivot.get_node_or_null("TalonRoot")
			var uroot: Node3D = gun_pivot.get_node_or_null("UrsusRoot")
			var sroot: Node3D = gun_pivot.get_node_or_null("SkeletonRoot")
			var mroot: Node3D = gun_pivot.get_node_or_null("M9Root")
			if cur_wid == "butterfly" and broot != null:
				gun_pivot.position.x = lerpf(gun_pivot.position.x, 0.14, 10.0 * delta)
				gun_pivot.rotation_degrees = Vector3(6.0 * ip, 8.0 * ip, -8.0 * ip)
				broot.position = Vector3(0.0, 0.002 + ip * 0.035, 0.005)
				broot.rotation_degrees = Vector3(12.0 + sin(prog * TAU) * 32.0, 22.0 + 360.0 * prog, -26.0 + 720.0 * prog)
				var bh1: Node3D = broot.get_node_or_null("BHandle1")
				var bh2: Node3D = broot.get_node_or_null("BHandle2")
				if bh1 != null: bh1.rotation_degrees.x = sin(prog * TAU * 2.0) * 145.0
				if bh2 != null: bh2.rotation_degrees.x = -sin(prog * TAU * 2.0) * 145.0
			elif cur_wid == "karambit" and kroot != null:
				# CS2 Karambit finger-ring spin around index finger
				gun_pivot.position.x = lerpf(gun_pivot.position.x, 0.13, 10.0 * delta)
				gun_pivot.rotation_degrees = Vector3(12.0 * ip, 18.0 * ip, -16.0 * ip)
				kroot.rotation_degrees = Vector3(24.0 + 1080.0 * prog, 34.0 + sin(prog * TAU) * 18.0, -46.0 + sin(prog * PI) * 28.0)
			elif cur_wid == "talon" and troot != null:
				# CS2 Talon outward flick + reverse double spin + crisp snap catch
				gun_pivot.position.x = lerpf(gun_pivot.position.x, 0.12, 10.0 * delta)
				gun_pivot.rotation_degrees = Vector3(8.0 * ip, 34.0 * ip, 22.0 * ip)
				troot.rotation_degrees = Vector3(28.0 + sin(prog * TAU) * 40.0, 42.0 - 720.0 * prog, -54.0 + 360.0 * prog)
			elif cur_wid == "ursus" and uroot != null:
				# CS2 Ursus end-over-end toss flip
				gun_pivot.position.x = lerpf(gun_pivot.position.x, 0.14, 10.0 * delta)
				gun_pivot.rotation_degrees = Vector3(10.0 * ip, 14.0 * ip, -12.0 * ip)
				uroot.position = Vector3(0.006, -0.004 + ip * 0.06, 0.004)
				uroot.rotation_degrees = Vector3(6.0 + 720.0 * prog, 14.0 + 45.0 * ip, -18.0)
			elif cur_wid == "skeleton" and sroot != null:
				# CS2 Skeleton horizontal finger-hole twirl
				gun_pivot.position.x = lerpf(gun_pivot.position.x, 0.13, 10.0 * delta)
				gun_pivot.rotation_degrees = Vector3(14.0 * ip, 20.0 * ip, -24.0 * ip)
				sroot.rotation_degrees = Vector3(10.0, 26.0 + 720.0 * prog, -30.0 + sin(prog * TAU) * 25.0)
			elif cur_wid == "bayonet" and mroot != null:
				# CS2 M9 tactical wrist turn showing both sides of sawback blade
				gun_pivot.position.x = lerpf(gun_pivot.position.x, 0.12, 8.0 * delta)
				gun_pivot.rotation_degrees = Vector3(18.0 * ip, 52.0 * ip, -32.0 * ip)
				mroot.rotation_degrees = Vector3(-4.0, 10.0 + sin(prog * TAU) * 55.0, -12.0 - sin(prog * PI) * 35.0)
			else:
				gun_pivot.position.x = lerpf(gun_pivot.position.x, 0.12, 8.0 * delta)
				gun_pivot.rotation_degrees = Vector3(22.0 * ip, 58.0 * ip, -44.0 * ip)
		else:
			gun_pivot.position.x = lerpf(gun_pivot.position.x, 0.17, 10.0 * delta)
			gun_pivot.position.y = lerpf(gun_pivot.position.y, -0.14, 10.0 * delta)
			gun_pivot.rotation_degrees = gun_pivot.rotation_degrees.lerp(Vector3(gun_recoil_rot, 0.0, 0.0), 12.0 * delta)
			if bolt_node != null:
				bolt_node.rotation_degrees.z = lerpf(bolt_node.rotation_degrees.z, 0.0, 14.0 * delta)
				bolt_node.position.z = lerpf(bolt_node.position.z, 0.02, 14.0 * delta)
			if arm_r_node != null:
				var rr: Vector3 = arm_r_node.get_meta("rest_pos", arm_r_node.position)
				var rrot: Vector3 = arm_r_node.get_meta("rest_rot", arm_r_node.rotation_degrees)
				arm_r_node.position = arm_r_node.position.lerp(rr, 14.0 * delta)
				arm_r_node.rotation_degrees = arm_r_node.rotation_degrees.lerp(rrot, 14.0 * delta)
			if arm_l_node != null:
				var rl: Vector3 = arm_l_node.get_meta("rest_pos", arm_l_node.position)
				var lrot: Vector3 = arm_l_node.get_meta("rest_rot", arm_l_node.rotation_degrees)
				arm_l_node.position = arm_l_node.position.lerp(rl, 14.0 * delta)
				arm_l_node.rotation_degrees = arm_l_node.rotation_degrees.lerp(lrot, 14.0 * delta)
			if gren_charging:
				var ch: float = clampf(gren_charge_time / 0.85, 0.0, 1.0)
				gun_pivot.position.x = lerpf(gun_pivot.position.x, 0.22 + ch * 0.05, 12.0 * delta)
				gun_pivot.position.y = lerpf(gun_pivot.position.y, -0.10 + ch * 0.06, 12.0 * delta)
				gun_pivot.rotation_degrees = gun_pivot.rotation_degrees.lerp(Vector3(-22.0 * ch, -18.0 * ch, 12.0 * ch), 12.0 * delta)
			var broot: Node3D = gun_pivot.get_node_or_null("ButterflyRoot")
			if broot != null:
				broot.position = broot.position.lerp(Vector3(0.0, 0.002, 0.005), 12.0 * delta)
				broot.rotation_degrees = broot.rotation_degrees.lerp(Vector3(8.0, 16.0, -18.0), 12.0 * delta)
				var bh1: Node3D = broot.get_node_or_null("BHandle1")
				var bh2: Node3D = broot.get_node_or_null("BHandle2")
				if bh1 != null: bh1.rotation_degrees.x = lerpf(bh1.rotation_degrees.x, 0.0, 12.0 * delta)
				if bh2 != null: bh2.rotation_degrees.x = lerpf(bh2.rotation_degrees.x, 0.0, 12.0 * delta)
			var kroot: Node3D = gun_pivot.get_node_or_null("KarambitRoot")
			if kroot != null: kroot.rotation_degrees = kroot.rotation_degrees.lerp(Vector3(20.0, 28.0, -38.0), 12.0 * delta)
			var troot: Node3D = gun_pivot.get_node_or_null("TalonRoot")
			if troot != null: troot.rotation_degrees = troot.rotation_degrees.lerp(Vector3(24.0, 36.0, -46.0), 12.0 * delta)
			var uroot: Node3D = gun_pivot.get_node_or_null("UrsusRoot")
			if uroot != null:
				uroot.position = uroot.position.lerp(Vector3(0.006, -0.004, 0.004), 12.0 * delta)
				uroot.rotation_degrees = uroot.rotation_degrees.lerp(Vector3(2.0, 12.0, -16.0), 12.0 * delta)
			var sroot: Node3D = gun_pivot.get_node_or_null("SkeletonRoot")
			if sroot != null: sroot.rotation_degrees = sroot.rotation_degrees.lerp(Vector3(8.0, 20.0, -24.0), 12.0 * delta)
			var mroot: Node3D = gun_pivot.get_node_or_null("M9Root")
			if mroot != null: mroot.rotation_degrees = mroot.rotation_degrees.lerp(Vector3(-6.0, 12.0, -12.0), 12.0 * delta)

	if buy_timer > 0.0 and (phase == "BUY" or phase == "LIVE"):
		buy_timer = maxf(0.0, buy_timer - delta)
		if buy_timer <= 0.0 and buy_panel.visible:
			close_buy_menu()

	if phase == "BUY":
		freeze_timer -= delta
		if freeze_timer <= 0.0:
			phase = "LIVE"
			lbl_banner.text = "РАУНД НАЧАЛСЯ!"
	elif phase == "LIVE":
		if bomb_state != "PLANTED":
			if game_mode != "train":
				round_timer -= delta
				if round_timer <= 0.0:
					end_round("CT", "Время вышло")
		elif bomb_state == "PLANTED":
			bomb_timer -= delta
			bomb_beep_acc += delta
			var beep_int := maxf(0.18, bomb_timer / 36.0)
			if bomb_led_mesh != null:
				bomb_led_mesh.visible = bomb_beep_acc < (beep_int * 0.35)
			if bomb_beep_acc >= beep_int:
				bomb_beep_acc = 0.0
				play_c4_tick(bomb_timer < 10.0)
			if bomb_timer <= 0.0:
				bomb_state = "EXPLODED"
				bomb_mesh.visible = false
				play_noise_burst(0.65, 0.5, 65.0)
				for a in actors:
					if a["alive"]:
						var body_a: CharacterBody3D = a["node"]
						if body_a.global_position.distance_to(bomb_pos) < 18.0:
							apply_damage(a, 200, {})
				end_round("T", "Бомба взорвалась")
	elif phase == "ROUND_END":
		round_end_timer -= delta
		if round_end_timer <= 0.0:
			if score_t >= WIN_ROUNDS or score_ct >= WIN_ROUNDS:
				phase = "MATCH_END"
				lbl_banner.text = "ПОБЕДА %s! (%d : %d)" % ["T" if score_t >= WIN_ROUNDS else "CT", score_t, score_ct]
				Input.mouse_mode = Input.MOUSE_MODE_VISIBLE
			else:
				round_num += 1
				start_round()

	for a in actors:
		if not a["alive"]:
			if current_map == "aim_map" and not a["is_player"] and phase == "LIVE":
				var rt: float = float(a.get("respawn_timer", 0.0))
				if rt > 0.0:
					rt -= delta
					a["respawn_timer"] = rt
					if rt <= 0.0:
						a["alive"] = true
						a["hp"] = 100
						a["blind_timer"] = 0.0
						var sp_rect: Rect2 = MAPS["aim_map"]["spawns"][a["team"]]
						var sp2 := Vector2(randf_range(640.0, 1760.0), randf_range(640.0, 960.0)) if game_mode == "train" else Vector2(randf_range(sp_rect.position.x + 60.0, sp_rect.position.x + sp_rect.size.x - 60.0), randf_range(sp_rect.position.y + 40.0, sp_rect.position.y + sp_rect.size.y - 40.0))
						var bnode: CharacterBody3D = a["node"]
						bnode.global_position = to_3d(sp2, 1.0)
						bnode.visible = true
						bnode.process_mode = Node.PROCESS_MODE_INHERIT
			continue
		if float(a["fire_cd"]) > 0.0:
			a["fire_cd"] = float(a["fire_cd"]) - delta
		if float(a["blind_timer"]) > 0.0:
			a["blind_timer"] = float(a["blind_timer"]) - delta
		if float(a["reload_timer"]) > 0.0:
			a["reload_timer"] = float(a["reload_timer"]) - delta
			if float(a["reload_timer"]) <= 0.0:
				var ws: Dictionary = get_active_weapon(a)
				var wd: Dictionary = WEAPONS[ws["id"]]
				var take: int = mini(int(wd["mag"]) - int(ws["mag"]), int(ws["res"]))
				ws["mag"] = int(ws["mag"]) + take
				ws["res"] = int(ws["res"]) - take

		if a["is_player"]:
			update_player(a, delta)
		else:
			update_bot(a, delta)

	update_death_spectate(delta)
	update_grenades(delta)
	update_hud()

func update_death_spectate(delta: float) -> void:
	var p: Dictionary = get_player()
	if p.is_empty() or p["alive"]:
		return
	if death_timer > 0.0:
		death_timer = maxf(0.0, death_timer - delta)
		if player_head != null:
			player_head.position.y = lerpf(player_head.position.y, -0.55, 6.0 * delta)
		if player_cam != null:
			player_cam.rotation_degrees.z = lerpf(player_cam.rotation_degrees.z, 34.0, 6.0 * delta)
		death_fade_alpha = lerpf(death_fade_alpha, 0.96, 3.5 * delta)
		if death_fade_rect != null:
			death_fade_rect.color.a = death_fade_alpha
	else:
		death_fade_alpha = lerpf(death_fade_alpha, 0.0, 6.0 * delta)
		if death_fade_rect != null:
			death_fade_rect.color.a = death_fade_alpha
		var alive_list: Array = []
		for a in actors:
			if a["alive"] and not a["is_player"]:
				alive_list.append(a)
		if alive_list.is_empty():
			if spectate_bar != null: spectate_bar.visible = false
			return
		var mate: Dictionary = {}
		for a in alive_list:
			if str(a["id"]) == spectate_id:
				mate = a
				break
		if mate.is_empty():
			spectate_idx = posmod(spectate_idx, alive_list.size())
			mate = alive_list[spectate_idx]
		if spectate_cam != null:
			spectate_id = str(mate["id"])
			var mbody: CharacterBody3D = mate["node"]
			var fwd: Vector3 = -mbody.global_transform.basis.z
			spectate_cam.global_position = mbody.global_position + Vector3(0, 0.62, 0) + fwd * 0.25
			spectate_cam.look_at(spectate_cam.global_position + fwd * 10.0, Vector3.UP)
			spectate_cam.current = true
			if spectate_bar != null: spectate_bar.visible = true
			var t_tag: String = "[%s]" % str(mate["team"])
			var sp_txt: String = "%s %s · HP %d" % [t_tag, spectate_id, int(mate["hp"])]
			if spectate_lbl != null: spectate_lbl.text = sp_txt
			lbl_banner.text = "НАБЛЮДЕНИЕ: " + sp_txt

func cycle_spectate(step: int) -> void:
	var alive_list: Array = []
	for a in actors:
		if a["alive"] and not a["is_player"]:
			alive_list.append(a)
	if alive_list.is_empty():
		return
	var cur_i: int = 0
	for i in range(alive_list.size()):
		if str(alive_list[i]["id"]) == spectate_id:
			cur_i = i
			break
	spectate_idx = posmod(cur_i + step, alive_list.size())
	spectate_id = str(alive_list[spectate_idx]["id"])
	play_tone(620.0, 0.03, 0.10, 0.0, true)

func update_player(p: Dictionary, delta: float) -> void:
	var body: CharacterBody3D = p["node"]
	var move_2d: Vector2 = joy_vec
	if move_2d.length() < 0.05:
		if Input.is_key_pressed(KEY_W): move_2d.y -= 1.0
		if Input.is_key_pressed(KEY_S): move_2d.y += 1.0
		if Input.is_key_pressed(KEY_A): move_2d.x -= 1.0
		if Input.is_key_pressed(KEY_D): move_2d.x += 1.0

	var target_cam_y := 0.15 if is_crouching else 0.65
	player_head.position.y = lerpf(player_head.position.y, target_cam_y, 12.0 * delta)

	var wd: Dictionary = WEAPONS[get_active_weapon(p)["id"]]
	var base_spd: float = float(wd["speed"]) * (0.55 if is_crouching else 1.0)
	var dir: Vector3 = (body.transform.basis * Vector3(move_2d.x, 0, move_2d.y)).normalized()
	if body.is_on_floor():
		bhop_grace = maxf(0.0, bhop_grace - delta)
		if bhop_grace <= 0.0:
			bhop_speed = lerpf(bhop_speed, base_spd, 14.0 * delta)
	var spd: float = maxf(base_spd, bhop_speed)
	body.velocity.x = dir.x * spd
	body.velocity.z = dir.z * spd
	var want_hop: bool = jump_queued or (game_mode == "train" and Input.is_key_pressed(KEY_SPACE))
	if not body.is_on_floor():
		body.velocity.y -= 14.0 * delta
		bhop_grace = 0.16
	elif want_hop:
		body.velocity.y = 5.6
		is_crouching = false
		if dir.length() > 0.1:
			bhop_speed = minf(10.8, maxf(base_spd, bhop_speed) + 0.85)
	jump_queued = false
	body.move_and_slide()

	if body.is_on_floor() and Vector2(body.velocity.x, body.velocity.z).length() > 0.8:
		step_timer -= delta
		if step_timer <= 0.0:
			play_footstep(is_crouching)
			step_timer = 0.52 if is_crouching else 0.34
	else:
		step_timer = 0.05

	if buy_panel.visible and not can_player_buy(p):
		close_buy_menu()

	var pc_fire: bool = (not OS.has_feature("mobile")) and Input.mouse_mode == Input.MOUSE_MODE_CAPTURED and Input.is_mouse_button_pressed(MOUSE_BUTTON_LEFT)
	var want_fire: bool = (fire_held or pc_fire) and not buy_panel.visible
	if p["slot"] == "grenade" and active_grenade_id != "" and phase == "LIVE":
		if want_fire:
			if not gren_charging:
				gren_charging = true
				gren_charge_time = 0.0
				play_tone(640.0, 0.03, 0.10, 820.0, true)
			gren_charge_time += delta
			prog_bar.visible = true
			prog_bar.value = clampf(gren_charge_time / 0.85, 0.0, 1.0) * 100.0
		elif gren_charging:
			gren_charging = false
			prog_bar.visible = false
			var g_to_throw: String = active_grenade_id
			if gren_charge_time < 0.22:
				throw_specific_grenade(p, g_to_throw, 9.2, 3.2)
			else:
				var pwr: float = clampf((gren_charge_time - 0.22) / 0.63, 0.0, 1.0)
				throw_specific_grenade(p, g_to_throw, lerpf(15.5, 25.0, pwr), 5.0)
			if int(p["grenades"].get(g_to_throw, 0)) <= 0:
				var nxt: String = prev_weapon_slot
				if nxt == "primary" and p["weapons"]["primary"] == null:
					nxt = "pistol"
				p["slot"] = nxt
				active_grenade_id = ""
				update_gun_visual(p)
	elif want_fire and phase == "LIVE":
		fire_weapon(p, player_cam.global_position, -player_cam.global_transform.basis.z)

	var p2: Vector2 = to_2d(body.global_position)
	var sites: Dictionary = MAPS[current_map]["sites"]
	var site: String = ""
	for k in sites.keys():
		var rect: Rect2 = sites[k]
		if rect.has_point(p2):
			site = str(k)

	var can_plant: bool = (phase == "LIVE" and p["team"] == "T" and bomb_state == "CARRIED" and bomb_carrier == p and site != "")
	var can_defuse: bool = (phase == "LIVE" and p["team"] == "CT" and bomb_state == "PLANTED" and body.global_position.distance_to(bomb_pos) < 3.2)
	btn_plant.visible = can_plant
	btn_defuse.visible = can_defuse

	if (plant_held or Input.is_key_pressed(KEY_E)) and can_plant:
		if not plant_anim_mode:
			plant_anim_mode = true
			plant_beep_acc = 0.0
			build_c4_hand_model()
		plant_beep_acc += delta
		if plant_beep_acc >= 0.35:
			plant_beep_acc = 0.0
			play_tone(1500.0 + randf_range(-120.0, 180.0), 0.04, 0.14, 0.0, true)
		action_progress += delta / 2.6
		prog_bar.visible = true
		prog_bar.value = action_progress * 100.0
		if action_progress >= 1.0:
			plant_anim_mode = false
			update_gun_visual(p)
			plant_bomb(body.global_position, site, p)
	elif (defuse_held or Input.is_key_pressed(KEY_E)) and can_defuse:
		action_progress += delta / 3.0
		prog_bar.visible = true
		prog_bar.value = action_progress * 100.0
		if action_progress >= 1.0:
			bomb_state = "DEFUSED"
			bomb_mesh.visible = false
			prog_bar.visible = false
			play_tone(1200.0, 0.25, 0.2, 1600.0, true)
			end_round("CT", "Бомба обезврежена")
	else:
		if plant_anim_mode:
			plant_anim_mode = false
			update_gun_visual(p)
		action_progress = 0.0
		prog_bar.visible = false

func plant_bomb(pos: Vector3, site: String, planter: Dictionary) -> void:
	bomb_state = "PLANTED"
	bomb_pos = Vector3(pos.x, 0.1, pos.z)
	bomb_site = site
	bomb_timer = 40.0
	bomb_beep_acc = 0.0
	bomb_mesh.position = bomb_pos
	bomb_mesh.visible = true
	planter["money"] = mini(16000, int(planter["money"]) + 300)
	prog_bar.visible = false
	play_tone(2200.0, 0.15, 0.25, 0.0, true)
	lbl_banner.text = "БОМБА УСТАНОВЛЕНА НА ТОЧКЕ %s!" % site

func nearest_wp_idx(pos2: Vector2, wps: Array) -> int:
	var best_i: int = 0
	var best_d: float = 999999.0
	for i in range(wps.size()):
		var d: float = pos2.distance_to(wps[i])
		if d < best_d:
			best_d = d
			best_i = i
	return best_i

func compute_wp_path(start_idx: int, goal_idx: int, graph: Dictionary) -> Array:
	if start_idx == goal_idx:
		return [goal_idx]
	var queue: Array = [start_idx]
	var parent: Dictionary = {start_idx: -1}
	while not queue.is_empty():
		var cur: int = int(queue.pop_front())
		if cur == goal_idx:
			break
		for nxt in graph[cur]:
			if not parent.has(nxt):
				parent[nxt] = cur
				queue.append(nxt)
	if not parent.has(goal_idx):
		return [goal_idx]
	var path: Array = []
	var step: int = goal_idx
	while step != -1:
		path.push_front(step)
		step = int(parent[step])
	return path

func animate_bot_limbs(body: CharacterBody3D, bot: Dictionary, speed: float, delta: float) -> void:
	var leg_l: Node3D = body.get_node_or_null("LegL")
	var leg_r: Node3D = body.get_node_or_null("LegR")
	var arm_l: Node3D = body.get_node_or_null("ArmL")
	var arm_r: Node3D = body.get_node_or_null("ArmR")
	var wh: Node3D = body.get_node_or_null("WeaponHolder")
	var draw_t: float = maxf(0.0, float(bot.get("draw_t", 0.0)) - delta)
	bot["draw_t"] = draw_t
	var fire_t: float = maxf(0.0, float(bot.get("fire_anim_t", 0.0)) - delta)
	bot["fire_anim_t"] = fire_t
	var draw_lift: float = sin((draw_t / 0.65) * PI) * 0.55 if draw_t > 0.0 else 0.0
	var fire_kick: float = (fire_t / 0.14) * 0.22 if fire_t > 0.0 else 0.0
	if speed > 0.4:
		bot["anim_t"] = float(bot["anim_t"]) + delta * (speed * 2.5)
		var sw: float = sin(float(bot["anim_t"])) * 0.64
		var bob: float = abs(cos(float(bot["anim_t"]))) * 0.045
		if leg_l != null: leg_l.rotation.x = sw
		if leg_r != null: leg_r.rotation.x = -sw
		if arm_l != null: arm_l.rotation.x = -sw * 0.30 + draw_lift * 0.65
		if arm_r != null: arm_r.rotation.x = sw * 0.18 - draw_lift + fire_kick
		if wh != null:
			wh.position.y = 0.18 + bob - draw_lift * 0.12
			wh.position.z = -0.44 + fire_kick * 0.18
			wh.rotation.x = -draw_lift * 0.55 + fire_kick * 0.35
	else:
		if leg_l != null: leg_l.rotation.x = lerpf(leg_l.rotation.x, 0.0, 10.0 * delta)
		if leg_r != null: leg_r.rotation.x = lerpf(leg_r.rotation.x, 0.0, 10.0 * delta)
		if arm_l != null: arm_l.rotation.x = lerpf(arm_l.rotation.x, draw_lift * 0.65, 12.0 * delta)
		if arm_r != null: arm_r.rotation.x = lerpf(arm_r.rotation.x, -draw_lift + fire_kick, 14.0 * delta)
		if wh != null:
			wh.position.y = lerpf(wh.position.y, 0.18 - draw_lift * 0.12, 12.0 * delta)
			wh.position.z = lerpf(wh.position.z, -0.44 + fire_kick * 0.18, 16.0 * delta)
			wh.rotation.x = lerpf(wh.rotation.x, -draw_lift * 0.55 + fire_kick * 0.35, 14.0 * delta)

func update_bot(bot: Dictionary, delta: float) -> void:
	if phase != "LIVE":
		return
	var body: CharacterBody3D = bot["node"]
	if not body.is_on_floor():
		body.velocity.y -= 14.0 * delta

	if float(bot["blind_timer"]) > 0.0:
		body.rotate_y(3.5 * delta)
		body.velocity.x = 0.0
		body.velocity.z = 0.0
		body.move_and_slide()
		return

	var sep := Vector3.ZERO
	for other in actors:
		if other == bot or not other["alive"]:
			continue
		var obody: CharacterBody3D = other["node"]
		var diff: Vector3 = body.global_position - obody.global_position
		diff.y = 0.0
		var dist: float = diff.length()
		if dist > 0.01 and dist < 2.1:
			sep += diff.normalized() * (2.1 - dist) * 2.4

	if current_map == "aim_map" and game_mode == "train":
		bot["strafe_timer"] = float(bot["strafe_timer"]) - delta
		if float(bot["strafe_timer"]) <= 0.0:
			bot["strafe_dir"] = -1.0 if randf() < 0.5 else 1.0
			bot["strafe_timer"] = randf_range(0.6, 1.4)
		var p_act: Dictionary = get_player()
		if not p_act.is_empty() and p_act["alive"]:
			var to_p: Vector3 = p_act["node"].global_position - body.global_position
			to_p.y = 0.0
			if to_p.length() > 0.1:
				body.rotation.y = lerp_angle(body.rotation.y, atan2(-to_p.x, -to_p.z), 8.0 * delta)
		var mv_x: float = float(bot["strafe_dir"]) * 2.2
		body.velocity.x = mv_x + sep.x
		body.velocity.z = sep.z
		body.move_and_slide()
		animate_bot_limbs(body, bot, absf(mv_x), delta)
		return

	var react_mult: float = 1.35 if difficulty == "easy" else (0.65 if difficulty == "hard" else 0.95)
	var target: Dictionary = {}
	var best_d: float = 70.0 if current_map == "aim_map" else 38.0
	for other in actors:
		if not other["alive"] or other["team"] == bot["team"]:
			continue
		var obody: CharacterBody3D = other["node"]
		var d: float = body.global_position.distance_to(obody.global_position)
		if d < best_d and has_los(body.global_position + Vector3(0, 1.30, 0), obody.global_position + Vector3(0, 1.30, 0), body):
			best_d = d
			target = other

	if not target.is_empty():
		var tbody: CharacterBody3D = target["node"]
		var tpos: Vector3 = tbody.global_position
		var to_enemy: Vector3 = tpos - body.global_position
		to_enemy.y = 0.0
		if to_enemy.length() > 0.05:
			var target_yaw: float = atan2(-to_enemy.x, -to_enemy.z)
			body.rotation.y = lerp_angle(body.rotation.y, target_yaw, 14.0 * delta)
		if float(bot["fire_cd"]) <= 0.0:
			var aim_dir: Vector3 = (tpos + Vector3(0, 1.15, 0) - (body.global_position + Vector3(0, 1.25, 0))).normalized()
			fire_weapon(bot, body.global_position + Vector3(0, 1.25, 0), aim_dir)
			bot["fire_cd"] = maxf(float(bot["fire_cd"]), 0.22 * react_mult)

		bot["strafe_timer"] = float(bot["strafe_timer"]) - delta
		if float(bot["strafe_timer"]) <= 0.0:
			bot["strafe_dir"] = -1.0 if randf() < 0.5 else 1.0
			bot["strafe_timer"] = randf_range(0.7, 1.4)
		var dir_e: Vector3 = to_enemy.normalized()
		var side: Vector3 = dir_e.cross(Vector3.UP) * float(bot["strafe_dir"])
		# Hold tactical distance instead of charging into a single pile
		var fwd_push: float = 0.3 if best_d > 14.0 else (-0.45 if best_d < 6.0 else 0.0)
		var move_v: Vector3 = (side * 0.65 + dir_e * fwd_push).normalized() * 3.1 + sep
		body.velocity.x = move_v.x
		body.velocity.z = move_v.z
		body.move_and_slide()
		animate_bot_limbs(body, bot, Vector2(move_v.x, move_v.z).length(), delta)
		return

	var mdata: Dictionary = MAPS[current_map]
	var wps: Array = mdata["waypoints"]
	var graph: Dictionary = mdata["graph"]
	var lanes: Dictionary = mdata["lanes"]
	var sites: Dictionary = mdata["sites"]

	var b2: Vector2 = to_2d(body.global_position)
	var g_idx: int = int(lanes[bot["lane"]])
	var goal_key: String = str(bot["lane"])
	var goal_2d: Vector2 = wps[g_idx]

	if bomb_state == "PLANTED":
		var b_2d: Vector2 = to_2d(bomb_pos)
		var b_ang: float = float(abs(hash(str(bot["id"]))) % 360) * 0.017453
		if bot["team"] == "CT":
			var is_closest_ct: bool = true
			var my_d: float = body.global_position.distance_to(bomb_pos)
			for other in actors:
				if other != bot and other["alive"] and other["team"] == "CT":
					if other["node"].global_position.distance_to(bomb_pos) < my_d - 0.5:
						is_closest_ct = false
						break
			if is_closest_ct:
				goal_2d = b_2d
				goal_key = "PLANTED_DEFUSE"
				if my_d < 2.6:
					bomb_state = "DEFUSED"
					bomb_mesh.visible = false
					end_round("CT", "Бот обезвредил C4")
					return
			else:
				goal_2d = b_2d + Vector2(cos(b_ang), sin(b_ang)) * 180.0
				goal_key = "PLANTED_COVER_CT"
		else:
			goal_2d = b_2d + Vector2(cos(b_ang), sin(b_ang)) * 165.0
			goal_key = "PLANTED_GUARD_T"
		g_idx = nearest_wp_idx(goal_2d, wps)
	elif bot["team"] == "T" and bomb_state == "CARRIED" and bomb_carrier == bot:
		var t_site_rect: Rect2 = sites[bot["target_site"]]
		goal_2d = t_site_rect.position + t_site_rect.size * 0.5
		g_idx = nearest_wp_idx(goal_2d, wps)
		goal_key = "CARRIER_" + str(bot["target_site"])
		if t_site_rect.has_point(b2):
			plant_bomb(body.global_position, str(bot["target_site"]), bot)
			return

	var wp_path: Array = bot["wp_path"]
	if str(bot["wp_goal_key"]) != goal_key or wp_path.is_empty():
		var s_idx: int = nearest_wp_idx(b2, wps)
		bot["wp_path"] = compute_wp_path(s_idx, g_idx, graph)
		bot["wp_step"] = 0
		bot["wp_goal_key"] = goal_key
		wp_path = bot["wp_path"]

	var step_i: int = int(bot["wp_step"])
	var nav_2d: Vector2 = goal_2d
	if step_i < wp_path.size():
		var wp_idx: int = int(wp_path[step_i])
		nav_2d = wps[wp_idx] + bot["wp_offset"]
		if b2.distance_to(nav_2d) < 55.0:
			bot["wp_step"] = step_i + 1

	var dir3: Vector3 = to_3d(nav_2d, body.global_position.y) - body.global_position
	dir3.y = 0.0
	if dir3.length() > 0.65:
		dir3 = (dir3.normalized() * 4.8 + sep)
		var move_dir: Vector3 = Vector3(dir3.x, 0, dir3.z)
		if move_dir.length() > 0.1:
			var target_yaw: float = atan2(-move_dir.x, -move_dir.z)
			body.rotation.y = lerp_angle(body.rotation.y, target_yaw, 8.0 * delta)
		body.velocity.x = dir3.x
		body.velocity.z = dir3.z
		bot["stuck_timer"] = float(bot["stuck_timer"]) + delta
		if float(bot["stuck_timer"]) > 1.2:
			var moved: float = body.global_position.distance_to(bot["last_pos"])
			bot["last_pos"] = body.global_position
			bot["stuck_timer"] = 0.0
			if moved < 0.4:
				bot["wp_step"] = mini(wp_path.size() - 1, int(bot["wp_step"]) + 1)
	else:
		body.velocity.x = 0.0
		body.velocity.z = 0.0
		body.rotate_y(sin(Time.get_ticks_msec() * 0.0018 + float(bot["anim_t"])) * 0.75 * delta)
		bot["stuck_timer"] = float(bot["stuck_timer"]) + delta
		# Hold angle / ambush for 3.5s before rotating to another site
		if float(bot["stuck_timer"]) > 3.5:
			bot["stuck_timer"] = 0.0
			var next_lanes := ["A_LONG", "A_SHORT", "MID", "B_TUN"]
			bot["lane"] = next_lanes[randi() % next_lanes.size()]
			bot["wp_goal_key"] = "" 
	body.move_and_slide()
	animate_bot_limbs(body, bot, Vector2(body.velocity.x, body.velocity.z).length(), delta)

func has_los(from: Vector3, to: Vector3, exclude_body: Node = null) -> bool:
	var q := PhysicsRayQueryParameters3D.create(from, to)
	q.collision_mask = 1
	if exclude_body != null:
		q.exclude = [exclude_body]
	var res: Dictionary = get_world_3d().direct_space_state.intersect_ray(q)
	return res.is_empty()

func fire_weapon(a: Dictionary, origin: Vector3, dir: Vector3) -> void:
	if float(a["fire_cd"]) > 0.0 or float(a["reload_timer"]) > 0.0:
		return
	var ws: Dictionary = get_active_weapon(a)
	var wd: Dictionary = WEAPONS[ws["id"]]
	if not a.get("is_player", false):
		a["fire_anim_t"] = 0.14
	if WEAPONS[ws["id"]]["slot"] != "knife" and int(ws["mag"]) <= 0:
		start_reload(a)
		return

	if WEAPONS[ws["id"]]["slot"] != "knife":
		ws["mag"] = int(ws["mag"]) - 1
	a["fire_cd"] = float(wd["rate"])

	if a["is_player"]:
		var fw_id: String = str(ws["id"])
		sfx_shoot(fw_id)
		gun_recoil = 0.075
		gun_recoil_rot = 8.5
		if WEAPONS[fw_id]["slot"] != "knife":
			recoil_shot_idx += 1
			recoil_reset_timer = 0.24
			var r_pitch: float = 0.018
			var r_yaw: float = sin(float(recoil_shot_idx) * 0.75) * 0.007
			if fw_id == "awp":
				r_pitch = 0.055; r_yaw = randf_range(-0.010, 0.010)
			elif fw_id == "ssg08":
				r_pitch = 0.036; r_yaw = randf_range(-0.007, 0.007)
			elif fw_id == "deagle":
				r_pitch = 0.044; r_yaw = randf_range(-0.009, 0.009)
			elif fw_id == "xm1014":
				r_pitch = 0.048; r_yaw = randf_range(-0.012, 0.012)
			elif fw_id == "ak47":
				r_pitch = 0.025; r_yaw = sin(float(recoil_shot_idx) * 0.68) * 0.011
			elif fw_id in ["galil", "famas", "aug"]:
				r_pitch = 0.019; r_yaw = sin(float(recoil_shot_idx) * 0.65) * 0.008
			elif fw_id == "m4a1s":
				r_pitch = 0.015; r_yaw = sin(float(recoil_shot_idx) * 0.60) * 0.006
			elif fw_id in ["mac10", "mp9"]:
				r_pitch = 0.013; r_yaw = sin(float(recoil_shot_idx) * 0.85) * 0.009
			if player_head != null and player_body != null:
				player_head.rotation.x = clampf(player_head.rotation.x + r_pitch, -1.35, 1.35)
				player_body.rotate_y(r_yaw)
				recoil_pitch = minf(0.22, recoil_pitch + r_pitch * 0.65)
				recoil_yaw = clampf(recoil_yaw + r_yaw * 0.65, -0.10, 0.10)
			if fw_id in ["awp", "ssg08"]:
				if scope_level > 0:
					rescoping_level = scope_level
					scope_level = 0
					apply_scope_state()
				bolt_duration = float(wd["rate"]) * 0.86
				bolt_timer = bolt_duration
		if muzzle_flash_mesh != null and WEAPONS[fw_id]["slot"] != "knife":
			muzzle_flash_mesh.visible = true
			muzzle_timer = 0.05
	else:
		var p: Dictionary = get_player()
		if not p.is_empty() and p["node"] != null and bot_sfx_cd <= 0.0:
			var d: float = p["node"].global_position.distance_to(a["node"].global_position)
			if d < 28.0:
				var atten: float = pow(clampf(1.0 - d / 28.0, 0.05, 1.0), 1.6) * 0.72
				sfx_shoot(str(ws["id"]), atten)
				bot_sfx_cd = 0.085

	var is_gun: bool = (WEAPONS[ws["id"]]["slot"] != "knife")
	var tracer_start: Vector3 = origin + dir * 0.45
	if a["is_player"] and player_cam != null:
		tracer_start = origin + player_cam.global_transform.basis.x * 0.13 - player_cam.global_transform.basis.y * 0.09 + dir * 0.45
	var pellets: int = int(wd["pellets"])
	var sp: float = float(wd["spread"]) * (0.6 if (a["is_player"] and is_crouching) else 1.0)
	for _i in pellets:
		var spread_dir: Vector3 = (dir + Vector3(randf_range(-sp, sp), randf_range(-sp, sp), randf_range(-sp, sp))).normalized()
		var end_pt: Vector3 = origin + spread_dir * float(wd["range"])
		var q := PhysicsRayQueryParameters3D.create(origin, end_pt)
		q.collision_mask = 1 | 2
		q.exclude = [a["node"]]
		var res: Dictionary = get_world_3d().direct_space_state.intersect_ray(q)
		var hit_actor: bool = false
		if not res.is_empty():
			end_pt = res["position"]
			var hit_node = res["collider"]
			for other in actors:
				if other["alive"] and other["node"] == hit_node and other["team"] != a["team"]:
					hit_actor = true
					apply_damage(other, int(wd["dmg"]), a)
					break
			if is_gun:
				spawn_bullet_impact(res["position"], res["normal"], hit_actor)
		#if is_gun:
			#spawn_bullet_tracer(tracer_start, end_pt)
func spawn_bullet_tracer(start_pos: Vector3, end_pos: Vector3) -> void:
	if world_root == null:
		return
	var diff: Vector3 = end_pos - start_pos
	var dist: float = diff.length()
	if dist < 0.25:
		return
	var mi := MeshInstance3D.new()
	var cm := CylinderMesh.new()
	cm.top_radius = 0.012
	cm.bottom_radius = 0.016
	cm.height = dist
	mi.mesh = cm
	var mat := StandardMaterial3D.new()
	mat.albedo_color = Color(1.0, 0.84, 0.35, 0.88)
	mat.emission_enabled = true
	mat.emission = Color(1.0, 0.72, 0.18)
	mat.emission_energy_multiplier = 2.6
	mat.transparency = BaseMaterial3D.TRANSPARENCY_ALPHA
	mat.shading_mode = BaseMaterial3D.SHADING_MODE_UNSHADED
	mi.material_override = mat
	var mid_pos: Vector3 = (start_pos + end_pos) * 0.5
	var up_dir: Vector3 = diff / dist
	var ref_up: Vector3 = Vector3.FORWARD if absf(up_dir.dot(Vector3.UP)) > 0.95 else Vector3.UP
	var side_x: Vector3 = ref_up.cross(up_dir).normalized()
	var ortho_z: Vector3 = side_x.cross(up_dir).normalized()
	world_root.add_child(mi)
	mi.global_transform = Transform3D(Basis(side_x, up_dir, ortho_z), mid_pos)
	bullet_tracers.append({"node": mi, "timer": 0.11})

func spawn_bullet_impact(pos: Vector3, normal: Vector3, is_flesh: bool) -> void:
	if world_root == null:
		return
	if is_flesh:
		var sp := MeshInstance3D.new()
		var sm := SphereMesh.new(); sm.radius = 0.055; sm.height = 0.11
		sp.mesh = sm
		var smat := StandardMaterial3D.new()
		smat.albedo_color = Color(0.92, 0.12, 0.12, 0.9)
		smat.emission_enabled = true
		smat.emission = Color(0.85, 0.10, 0.10)
		smat.transparency = BaseMaterial3D.TRANSPARENCY_ALPHA
		sp.material_override = smat
		world_root.add_child(sp)
		sp.global_position = pos + normal * 0.03
		bullet_tracers.append({"node": sp, "timer": 0.12})
		return
	var hole := MeshInstance3D.new()
	var hm := BoxMesh.new()
	hm.size = Vector3(0.095, 0.095, 0.018)
	hole.mesh = hm
	var hmat := StandardMaterial3D.new()
	hmat.albedo_color = Color(0.05, 0.05, 0.06)
	hmat.roughness = 0.95
	hole.material_override = hmat
	var n_dir: Vector3 = normal.normalized()
	var ref_v: Vector3 = Vector3.RIGHT if absf(n_dir.dot(Vector3.UP)) > 0.95 else Vector3.UP
	world_root.add_child(hole)
	hole.global_transform = Transform3D(Basis.looking_at(-n_dir, ref_v), pos + n_dir * 0.012)
	bullet_impacts.append(hole)
	if bullet_impacts.size() > 90:
		var old_h = bullet_impacts.pop_front()
		if old_h != null and is_instance_valid(old_h):
			old_h.queue_free()
	var spark := MeshInstance3D.new()
	var spm := SphereMesh.new(); spm.radius = 0.045; spm.height = 0.09
	spark.mesh = spm
	var spmat := StandardMaterial3D.new()
	spmat.albedo_color = Color(1.0, 0.85, 0.35, 0.9)
	spmat.emission_enabled = true
	spmat.emission = Color(1.0, 0.72, 0.22)
	spmat.emission_energy_multiplier = 2.2
	spmat.transparency = BaseMaterial3D.TRANSPARENCY_ALPHA
	spark.material_override = spmat
	world_root.add_child(spark)
	spark.global_position = pos + n_dir * 0.03
	bullet_tracers.append({"node": spark, "timer": 0.08})

func start_reload(a: Dictionary) -> void:
	if a.get("is_player", false):
		bolt_timer = 0.0
		rescoping_level = 0
		scope_level = 0
		apply_scope_state()
	var ws: Dictionary = get_active_weapon(a)
	var wd: Dictionary = WEAPONS[ws["id"]]
	if int(wd["mag"]) == 0 or int(ws["mag"]) >= int(wd["mag"]) or int(ws["res"]) <= 0:
		return
	a["reload_timer"] = float(wd["reload"])
	if a["is_player"]:
		play_tone(420.0, 0.08, 0.14, 280.0, true)

func apply_damage(victim: Dictionary, dmg: int, attacker: Dictionary) -> void:
	var arm: int = int(victim.get("armor", 0))
	if arm > 0:
		var absorbed: int = mini(arm, maxi(1, int(round(float(dmg) * 0.35))))
		victim["armor"] = arm - absorbed
		dmg = maxi(1, dmg - absorbed)
	victim["hp"] = int(victim["hp"]) - dmg
	if victim["is_player"] and int(victim["hp"]) > 0:
		damage_alpha = 0.42
		play_noise_burst(0.075, 0.28, 105.0)
		play_tone(190.0, 0.055, 0.18, 95.0, true)
	if not attacker.is_empty() and attacker["is_player"]:
		play_tone(1100.0, 0.04, 0.18, 600.0, true)
	if int(victim["hp"]) <= 0:
		victim["hp"] = 0
		victim["alive"] = false
		if victim["is_player"]:
			damage_alpha = 0.65
			death_timer = 1.6
			fire_held = false
			inspect_timer = 0.0
			scope_level = 0
			apply_scope_state()
			if gun_pivot != null: gun_pivot.visible = false
			play_noise_burst(0.24, 0.38, 70.0)
			play_tone(310.0, 0.36, 0.25, 105.0, true)
			lbl_banner.text = "ВЫ ПОГИБЛИ!"
		var vnode: CharacterBody3D = victim["node"]
		if not victim["is_player"]:
			vnode.visible = false
			vnode.process_mode = Node.PROCESS_MODE_DISABLED
			if current_map == "aim_map":
				victim["respawn_timer"] = 0.7 if game_mode == "train" else 1.8
		if not attacker.is_empty() and attacker["team"] != victim["team"]:
			attacker["money"] = mini(16000, int(attacker["money"]) + 300)
		check_elimination()

func check_elimination() -> void:
	if phase != "LIVE" or game_mode == "train":
		return
	var t_alive: bool = actors.any(func(a): return a["team"] == "T" and a["alive"])
	var ct_alive: bool = actors.any(func(a): return a["team"] == "CT" and a["alive"])
	if not ct_alive:
		end_round("T", "Все CT уничтожены")
	elif not t_alive and bomb_state != "PLANTED":
		end_round("CT", "Все T уничтожены")

func end_round(winner: String, reason: String) -> void:
	if phase == "ROUND_END" or phase == "MATCH_END":
		return
	phase = "ROUND_END"
	round_end_timer = 2.0
	if winner == "T":
		score_t += 1
	else:
		score_ct += 1
	for a in actors:
		a["money"] = mini(16000, int(a["money"]) + (3250 if a["team"] == winner else 1900))
		if not a["alive"]:
			a["weapons"]["primary"] = null
			a["grenades"] = {"he": 0, "flash": 0, "smoke": 0, "molly": 0}
	play_tone(523.0 if winner == player_team else 220.0, 0.25, 0.2, 784.0 if winner == player_team else 140.0, true)
	lbl_banner.text = "%s ПОБЕДИЛИ · %s" % ["ТЕРРОРИСТЫ" if winner == "T" else "СПЕЦНАЗ", reason]

func equip_grenade(p: Dictionary, gid: String) -> void:
	if p.is_empty() or not p["alive"] or int(p["grenades"].get(gid, 0)) <= 0:
		return
	if p["slot"] == "grenade" and active_grenade_id == gid:
		inspect_timer = 1.65
		return
	if p["slot"] != "grenade":
		prev_weapon_slot = str(p["slot"])
	p["slot"] = "grenade"
	active_grenade_id = gid
	p["reload_timer"] = 0.0
	bolt_timer = 0.0
	rescoping_level = 0
	scope_level = 0
	gren_charging = false
	gren_charge_time = 0.0
	apply_scope_state()
	update_gun_visual(p)

func throw_specific_grenade(a: Dictionary, gid: String, throw_speed: float = 18.0, up_boost: float = 4.5) -> void:
	if phase != "LIVE" or int(a["grenades"].get(gid, 0)) <= 0:
		return
	a["grenades"][gid] = int(a["grenades"][gid]) - 1
	var mi := MeshInstance3D.new()
	var sm := SphereMesh.new()
	sm.radius = 0.16
	sm.height = 0.32
	mi.mesh = sm
	mi.material_override = make_mat(GRENADES[gid]["color"])
	var body_a: CharacterBody3D = a["node"]
	var start_pos: Vector3 = player_cam.global_position if a["is_player"] else body_a.global_position + Vector3(0, 1.4, 0)
	var fwd: Vector3 = -player_cam.global_transform.basis.z if a["is_player"] else -body_a.global_transform.basis.z
	mi.position = start_pos + fwd * 0.8
	world_root.add_child(mi)
	if a["is_player"]:
		play_tone(500.0, 0.06, 0.14, 720.0, true)
	grenades_active.append({"id": gid, "node": mi, "vel": fwd * throw_speed + Vector3.UP * up_boost, "fuse": 1.35, "owner": a})

func update_grenades(delta: float) -> void:
	for i in range(grenades_active.size() - 1, -1, -1):
		var g: Dictionary = grenades_active[i]
		var gnode: MeshInstance3D = g["node"]
		var vel: Vector3 = g["vel"]
		vel.y -= 12.0 * delta
		gnode.position += vel * delta
		if gnode.position.y < 0.2:
			gnode.position.y = 0.2
			vel.y *= -0.4
			vel.x *= 0.6
			vel.z *= 0.6
		g["vel"] = vel
		g["fuse"] = float(g["fuse"]) - delta
		if float(g["fuse"]) <= 0.0:
			detonate_grenade(g)
			gnode.queue_free()
			grenades_active.remove_at(i)

	for i in range(smokes_active.size() - 1, -1, -1):
		smokes_active[i]["timer"] = float(smokes_active[i]["timer"]) - delta
		if float(smokes_active[i]["timer"]) <= 0.0:
			smokes_active[i]["node"].queue_free()
			smokes_active.remove_at(i)

	for i in range(bullet_tracers.size() - 1, -1, -1):
		var tr: Dictionary = bullet_tracers[i]
		tr["timer"] = float(tr["timer"]) - delta
		var tnode: MeshInstance3D = tr["node"]
		if float(tr["timer"]) <= 0.0 or tnode == null or not is_instance_valid(tnode):
			if tnode != null and is_instance_valid(tnode):
				tnode.queue_free()
			bullet_tracers.remove_at(i)
		else:
			var tmat := tnode.material_override as StandardMaterial3D
			if tmat != null:
				tmat.albedo_color.a = clampf(float(tr["timer"]) / 0.11, 0.0, 1.0) * 0.88

	for i in range(fires_active.size() - 1, -1, -1):
		var fz: Dictionary = fires_active[i]
		fz["timer"] = float(fz["timer"]) - delta
		fz["tick"] = float(fz["tick"]) + delta
		if float(fz["tick"]) >= 0.35:
			fz["tick"] = 0.0
			var fpos: Vector3 = fz["pos"]
			for a in actors:
				if a["alive"] and a["node"].global_position.distance_to(fpos) < 3.4:
					apply_damage(a, 12, fz["owner"])
		if float(fz["timer"]) <= 0.0:
			fz["node"].queue_free()
			fires_active.remove_at(i)

func detonate_grenade(g: Dictionary) -> void:
	var gnode: MeshInstance3D = g["node"]
	var pos: Vector3 = gnode.position
	if g["id"] == "he":
		play_noise_burst(0.45, 0.4, 85.0)
		for a in actors:
			if a["alive"]:
				var body_a: CharacterBody3D = a["node"]
				var d: float = body_a.global_position.distance_to(pos)
				if d < 7.0:
					apply_damage(a, int(85.0 * (1.0 - d / 7.0)), g["owner"])
	elif g["id"] == "flash":
		play_tone(1900.0, 0.22, 0.2, 1200.0, true)
		for a in actors:
			if a["alive"]:
				var body_a: CharacterBody3D = a["node"]
				if body_a.global_position.distance_to(pos) < 16.0:
					a["blind_timer"] = 2.8
					if a["is_player"]:
						flash_alpha = 0.92
	elif g["id"] == "smoke":
		play_noise_burst(0.3, 0.15, 320.0)
		var sm := MeshInstance3D.new()
		var sph := SphereMesh.new()
		sph.radius = 4.2
		sph.height = 4.5
		sm.mesh = sph
		sm.material_override = make_mat(Color(0.75, 0.78, 0.82, 0.75), 0.75)
		sm.position = pos + Vector3(0, 1.5, 0)
		world_root.add_child(sm)
		smokes_active.append({"node": sm, "timer": 11.0})
	elif g["id"] == "molly":
		play_noise_burst(0.35, 0.25, 220.0)
		var fm := MeshInstance3D.new()
		var cyl := CylinderMesh.new()
		cyl.top_radius = 3.2
		cyl.bottom_radius = 3.4
		cyl.height = 0.18
		fm.mesh = cyl
		var fmat := make_mat(Color(0.98, 0.42, 0.08, 0.78), 0.78)
		fmat.emission_enabled = true
		fmat.emission = Color(1.0, 0.35, 0.05)
		fmat.emission_energy_multiplier = 2.0
		fm.material_override = fmat
		fm.position = Vector3(pos.x, 0.09, pos.z)
		world_root.add_child(fm)
		fires_active.append({"node": fm, "pos": fm.position, "timer": 7.0, "tick": 0.0, "owner": g["owner"]})

func open_buy_menu() -> void:
	if phase == "MENU" or (menu_panel != null and menu_panel.visible):
		return
	var p: Dictionary = get_player()
	if p.is_empty():
		return
	if not can_player_buy(p):
		lbl_banner.text = "Магазин работает только на спавне в первые 40с!"
		return
	Input.mouse_mode = Input.MOUSE_MODE_VISIBLE
	buy_money_lbl.text = "МАГАЗИН (%dс) · $%d · Броня: %d" % [int(ceil(buy_timer)), int(p["money"]), int(p.get("armor", 0))]
	for c in buy_wheel_ctrl.get_children():
		c.queue_free()

	var center_x: float = 335.0
	var center_y: float = 180.0
	var hub := Button.new()
	hub.text = "$%d\nБроня: %d" % [int(p["money"]), int(p.get("armor", 0))]
	hub.size = Vector2(132, 74)
	hub.position = Vector2(center_x - 66.0, center_y - 37.0)
	style_hud_btn(hub, Color(0.10, 0.13, 0.18, 0.96), Color(1.0, 0.68, 0.18, 0.95), 16)
	hub.pressed.connect(close_buy_menu)
	buy_wheel_ctrl.add_child(hub)

	var cat_items: Dictionary = {
		"pistols": ["glock", "usps", "p250", "dualies", "fiveseven", "tec9", "cz75", "deagle"],
		"smg": ["mac10", "mp9", "nova", "sawedoff", "mag7", "xm1014"],
		"rifles": ["galil", "famas", "ak47", "m4a1s", "aug"],
		"snipers": ["ssg08", "awp"],
		"nades": ["he", "flash", "smoke", "molly"],
		"gear": ["kevlar", "helmet", "ammo"]
	}
	var items: Array = cat_items.get(buy_cat, cat_items["rifles"])
	var n: int = maxi(1, items.size())
	var rx: float = 235.0
	var ry: float = 128.0

	for idx in items.size():
		var ang: float = -PI * 0.5 + (TAU * float(idx) / float(n))
		var bx: float = center_x + cos(ang) * rx - 76.0
		var by: float = center_y + sin(ang) * ry - 30.0
		var key: String = str(items[idx])
		var b := Button.new()
		b.size = Vector2(152, 60)
		b.position = Vector2(bx, by)

		if buy_cat == "nades":
			var gd: Dictionary = GRENADES[key]
			var owned: int = int(p["grenades"].get(key, 0))
			var can_afford: bool = int(p["money"]) >= int(gd["price"])
			b.text = "%s (%d)\n$%d · %s" % [gd["short"], owned, int(gd["price"]), "Взять/Куп." if owned > 0 else "Купить"]
			style_hud_btn(b, Color(0.16, 0.24, 0.34, 0.95) if owned > 0 else Color(0.11, 0.14, 0.20, 0.92), gd["color"], 15)
			b.disabled = (not can_afford and owned <= 0)
			var g_copy: String = key
			b.pressed.connect(func():
				var cur_cnt: int = int(p["grenades"].get(g_copy, 0))
				var max_cnt: int = 2 if g_copy == "flash" else 1
				if cur_cnt < max_cnt and int(p["money"]) >= int(GRENADES[g_copy]["price"]):
					p["money"] = int(p["money"]) - int(GRENADES[g_copy]["price"])
					p["grenades"][g_copy] = cur_cnt + 1
					play_tone(640.0, 0.06, 0.15, 0.0, true)
				equip_grenade(p, g_copy)
				open_buy_menu()
			)
		elif buy_cat == "gear":
			if key == "kevlar":
				b.text = "Бронежилет\n$650"
				b.disabled = (int(p["money"]) < 650 or int(p.get("armor", 0)) >= 100)
				b.pressed.connect(func():
					p["money"] = int(p["money"]) - 650
					p["armor"] = 100
					play_tone(640.0, 0.06, 0.15, 0.0, true)
					open_buy_menu()
				)
			elif key == "helmet":
				b.text = "Броня + Шлем\n$1000"
				b.disabled = (int(p["money"]) < 1000 or int(p.get("armor", 0)) >= 100)
				b.pressed.connect(func():
					p["money"] = int(p["money"]) - 1000
					p["armor"] = 100
					play_tone(640.0, 0.06, 0.15, 0.0, true)
					open_buy_menu()
				)
			else:
				b.text = "Пополнить\nпатроны ($200)"
				b.disabled = (int(p["money"]) < 200)
				b.pressed.connect(func():
					p["money"] = int(p["money"]) - 200
					for s in ["pistol", "primary"]:
						if p["weapons"][s] != null:
							var wd: Dictionary = WEAPONS[p["weapons"][s]["id"]]
							p["weapons"][s]["mag"] = wd["mag"]
							p["weapons"][s]["res"] = wd["res"]
					play_tone(640.0, 0.06, 0.15, 0.0, true)
					open_buy_menu()
				)
			style_hud_btn(b, Color(0.12, 0.18, 0.26, 0.94), Color(0.45, 0.78, 1.0, 0.9), 15)
		else:
			var w: Dictionary = WEAPONS[key]
			var cur_slot: String = str(w["slot"])
			var is_eq: bool = (p["weapons"][cur_slot] != null and str(p["weapons"][cur_slot]["id"]) == key)
			b.text = "%s\n$%d" % [w["name"], int(w["price"])]
			b.disabled = (int(p["money"]) < int(w["price"]) and not is_eq)
			style_hud_btn(b, Color(0.22, 0.30, 0.42, 0.96) if is_eq else Color(0.11, 0.14, 0.20, 0.92), Color(1.0, 0.72, 0.2, 1.0) if is_eq else Color(0.42, 0.50, 0.62, 0.7), 15)
			var id_copy: String = key
			b.pressed.connect(func():
				var slot: String = str(WEAPONS[id_copy]["slot"])
				if p["weapons"][slot] == null or str(p["weapons"][slot]["id"]) != id_copy:
					p["money"] = int(p["money"]) - int(WEAPONS[id_copy]["price"])
					p["weapons"][slot] = {"id": id_copy, "mag": WEAPONS[id_copy]["mag"], "res": WEAPONS[id_copy]["res"]}
				p["slot"] = slot
				update_gun_visual(p)
				play_tone(640.0, 0.06, 0.15, 0.0, true)
				open_buy_menu()
			)
		buy_wheel_ctrl.add_child(b)

	buy_panel.visible = true

func close_buy_menu() -> void:
	buy_panel.visible = false
	if not OS.has_feature("mobile") and phase != "MENU":
		Input.mouse_mode = Input.MOUSE_MODE_CAPTURED

func update_hud() -> void:
	if lbl_fps != null:
		lbl_fps.visible = show_fps
		if show_fps:
			lbl_fps.text = "FPS: %d" % Engine.get_frames_per_second()
	lbl_score.text = "T  %d  :  %d  CT" % [score_t, score_ct]
	if bomb_state == "PLANTED":
		lbl_timer.text = "C4: %dс" % int(ceil(bomb_timer))
		lbl_timer.modulate = Color(1, 0.25, 0.25)
	else:
		lbl_timer.modulate = Color(1, 1, 1)
		var sec: int = int(ceil(freeze_timer if phase == "BUY" else round_timer))
		lbl_timer.text = "%d:%02d" % [sec / 60, sec % 60]

	var p: Dictionary = get_player()
	if not p.is_empty():
		var can_buy := can_player_buy(p)
		btn_buy.disabled = not can_buy
		if buy_timer > 0.0:
			lbl_buy_timer.text = ("Покупка: %dс" % int(ceil(buy_timer))) if is_player_in_spawn(p) else ("Вернись на спавн (%dс)" % int(ceil(buy_timer)))
		else:
			lbl_buy_timer.text = "Время закупки вышло"

		var ws: Dictionary = get_active_weapon(p)
		var is_knife: bool = (WEAPONS[ws["id"]]["slot"] in ["knife", "grenade"])
		var ammo_txt: String = ("ГРАНАТА" if WEAPONS[ws["id"]]["slot"] == "grenade" else "НОЖ") if is_knife else ("%d / %d" % [int(ws["mag"]), int(ws["res"])])
		if float(p["reload_timer"]) > 0.0:
			ammo_txt = "ПЕРЕЗАРЯДКА..."
		lbl_vitals.text = "HP %d  |  %s (%s)  |  $%d" % [int(p["hp"]), WEAPONS[ws["id"]]["name"], ammo_txt, int(p["money"])]

		if btn_scope != null:
			btn_scope.visible = (str(ws["id"]) in ["awp", "ssg08", "aug"])
		for gid in nade_buttons.keys():
			var cnt: int = int(p["grenades"].get(gid, 0))
			var gb: Button = nade_buttons[gid]
			gb.text = "%s (%d)" % [GRENADES[gid]["short"], cnt]
			gb.disabled = (cnt <= 0)

		for skey in ["primary", "pistol", "knife"]:
			if not slot_buttons.has(skey):
				continue
			var sb: Button = slot_buttons[skey]
			var w_entry = p["weapons"].get(skey, null)
			if w_entry == null:
				sb.disabled = true
				sb.text = "Осн. (пусто)"
				sb.modulate = Color(0.7, 0.7, 0.7, 0.5)
			else:
				sb.disabled = false
				var wn: String = str(WEAPONS[w_entry["id"]]["name"])
				sb.text = wn if skey == "knife" else "%s\n%d / %d" % [wn, int(w_entry["mag"]), int(w_entry["res"])]
				var is_act: bool = (p["slot"] == skey)
				sb.modulate = Color(1.0, 0.92, 0.55, 1.0) if is_act else Color(1.0, 1.0, 1.0, 0.85)
